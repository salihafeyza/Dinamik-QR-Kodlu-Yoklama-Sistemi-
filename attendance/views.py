from django.http import HttpResponse
from django.shortcuts import get_object_or_404
import uuid
from .models import AttendanceSession
from .services import qr_token_olustur, qr_gorseli_olustur
from django.views.decorators.http import require_POST
from django.http import JsonResponse
from django.contrib.auth.decorators import login_required
from .models import Attendance,  QRToken

from rest_framework.decorators import api_view, authentication_classes, permission_classes
from rest_framework.authentication import TokenAuthentication
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework import status

from django.shortcuts import render 
from courses.models import Enrollment


@login_required
def qr_goster(request, session_id):
    oturum = get_object_or_404(
        AttendanceSession,
        id=session_id,
        teacher=request.user,
        is_active=True
    )

    token = qr_token_olustur(oturum)
    qr = qr_gorseli_olustur(token)

    response = HttpResponse(
        qr.getvalue(),
        content_type="image/png"
    )

    return response

@login_required
def yoklama_ekrani(request, session_id):
    oturum = get_object_or_404(
        AttendanceSession,
        id=session_id,
        teacher=request.user,
        is_active=True
    )

    return render(
        request,
        "attendance/yoklama.html",
        {"oturum": oturum}
    )


@login_required
def katilim_listesi(request, session_id):
    if request.user.role != "TEACHER":
        return JsonResponse(
            {"mesaj": "Bu işlem yalnızca öğretmenler içindir."},
            status=403
        )

    oturum = get_object_or_404(
        AttendanceSession,
        id=session_id,
        teacher=request.user
    )

    katilimlar = Attendance.objects.filter(
        session=oturum
    ).select_related("student")

    veriler = []

    for kayit in katilimlar:
        veriler.append({
            "ogrenci": kayit.student.username,
            "saat": kayit.attendance_time.strftime("%H:%M:%S")
        })

    return JsonResponse({
        "katilimlar": veriler,
        "toplam": len(veriler)
    })

@api_view(["POST"])
@authentication_classes([TokenAuthentication])
@permission_classes([IsAuthenticated])
def qr_dogrula(request):

    if request.user.role != "STUDENT":
        return Response({
            "basarili": False,
            "mesaj": "Bu işlem yalnızca öğrenciler içindir."
        }, status=status.HTTP_403_FORBIDDEN)

    token_degeri = request.data.get("token")

    try:
        token_degeri = uuid.UUID(token_degeri)
    except (ValueError, TypeError, AttributeError):
        return Response({
            "basarili": False,
            "mesaj": "Geçersiz QR kodu."
        }, status=status.HTTP_400_BAD_REQUEST)

    qr_token = QRToken.objects.select_related("sessions").filter(
        token=token_degeri
    ).first()

    if qr_token is None:
        return Response({
            "basarili": False,
            "mesaj": "QR kodu bulunamadı."
        }, status=status.HTTP_404_NOT_FOUND)

    if not qr_token.is_valid():
        return Response({
            "basarili": False,
            "mesaj": "QR kodunun süresi dolmuş."
        }, status=status.HTTP_400_BAD_REQUEST)

    oturum = qr_token.sessions

    if not oturum.course.enrollments.filter(student=request.user).exists():
        return Response({
            "basarili": False,
            "mesaj": "Bu derse kayıtlı değilsiniz."
        }, status=status.HTTP_403_FORBIDDEN)

    if Attendance.objects.filter(session=oturum, student=request.user).exists():
        return Response({
            "basarili": False,
            "mesaj": "Yoklamanız zaten alınmış."
        })

    Attendance.objects.create(session=oturum, student=request.user)

    return Response({
        "basarili": True,
        "mesaj": "Yoklamanız başarıyla alındı."
    })

@api_view(["GET"])
@authentication_classes([TokenAuthentication])
@permission_classes([IsAuthenticated])
def ogrenci_dersleri(request):

    if request.user.role != "STUDENT":
        return Response({
            "basarili": False,
            "mesaj": "Bu işlem yalnızca öğrenciler içindir."
        }, status=status.HTTP_403_FORBIDDEN)

    kayitlar = Enrollment.objects.filter(
        student=request.user
    ).select_related("course")

    dersler = []

    for kayit in kayitlar:
        ders = kayit.course

        toplam = AttendanceSession.objects.filter(
            course=ders
        ).count()

        katildigi = Attendance.objects.filter(
            session__course=ders,
            student=request.user
        ).count()

        devamsizlik = toplam - katildigi

        oran = (
            round((katildigi / toplam) * 100, 1)
            if toplam > 0 else 0
        )

        dersler.append({
            "ders_kodu": ders.course_code,
            "ders_adi": ders.course_name,
            "ogretmen": ders.teacher.username,
            "toplam_yoklama": toplam,
            "katildigi": katildigi,
            "devamsizlik": devamsizlik,
            "katilim_orani": oran
        })

    return Response({
        "basarili": True,
        "dersler": dersler
    })