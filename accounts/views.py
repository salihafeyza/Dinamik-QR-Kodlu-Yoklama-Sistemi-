from django.shortcuts import render, redirect
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from courses.models import Course, Enrollment
from django.shortcuts import get_object_or_404
from attendance.models import AttendanceSession, Attendance
from django.utils import timezone

from rest_framework.decorators import api_view
from rest_framework.response import Response
from rest_framework.authtoken.models import Token
from rest_framework import status


def ogretmen_giris(request):
    hata = ""

    if request.method == "POST":
        print("KULLANICI:", repr(request.POST.get("username")))
        print("ŞİFRE UZUNLUĞU:", len(request.POST.get("password", "")))
        kullanici_adi = request.POST.get("username", "").strip()
        sifre = request.POST.get("password", "")

        from accounts.models import User

        try:
            kullanici = User.objects.get(username=kullanici_adi)

            if kullanici.check_password(sifre) and kullanici.role == "TEACHER":
                login(request, kullanici)
                return redirect("ogretmen_paneli")

        except User.DoesNotExist:
            pass

        hata = "Kullanıcı adı veya şifre hatalı."

    return render(request, "accounts/giris.html", {"hata": hata})


def ogretmen_cikis(request):
    logout(request)
    return redirect("ogretmen_giris")

@login_required
def ogretmen_paneli(request):
    if request.user.role != "TEACHER":
        return redirect("ogretmen_giris")

    dersler = Course.objects.filter(teacher=request.user)

    yoklamalar = AttendanceSession.objects.filter(
        teacher=request.user
    ).select_related("course").order_by("-start_time")

    return render(request, "accounts/panel.html", {
        "dersler": dersler,
        "yoklamalar": yoklamalar
    })


@login_required
def yoklama_baslat(request, ders_id):
    if request.user.role != "TEACHER":
        return redirect("ogretmen_giris")

    if request.method == "POST":
        ders = get_object_or_404(
            Course,
            id=ders_id,
            teacher=request.user
        )

        oturum = AttendanceSession.objects.create(
            course=ders,
            teacher=request.user,
            start_time=timezone.now(),
            is_active=True
        )

        return redirect("yoklama_ekrani", session_id=oturum.id)

    return redirect("ogretmen_paneli")


@login_required
def yoklama_bitir(request, session_id):
    if request.user.role != "TEACHER":
        return redirect("ogretmen_giris")

    if request.method == "POST":
        oturum = get_object_or_404(
            AttendanceSession,
            id=session_id,
            teacher=request.user
        )

        oturum.is_active = False
        oturum.end_time = timezone.now()
        oturum.save()

        return redirect("ogretmen_paneli")

    return redirect("ogretmen_paneli")

@api_view(["POST"])
def ogrenci_api_giris(request):
    kullanici_adi = request.data.get("username")
    sifre = request.data.get("password")


    kullanici = authenticate(
        request,
        username=kullanici_adi,
        password=sifre
    )


    if kullanici is None or kullanici.role != "STUDENT":
        return Response({
            "basarili": False,
            "mesaj": "Kullanici adı veya şifre hatalı."
        }, status=status.HTTP_401_UNAUTHORIZED)


    token, olusturuldu = Token.objects.get_or_create(
        user=kullanici
    )

    return Response({
        "basarili": True,
        "token": token.key,
        "kullanici": kullanici.username,
        "mesaj": "Giriş başarılı."
    })

@login_required
def yoklama_raporlari(request):
    if request.user.role != "TEACHER":
        return redirect("ogretmen_giris")

    dersler = Course.objects.filter(teacher=request.user)

    raporlar = []

    for ders in dersler:
        kayitli_ogrenciler = Enrollment.objects.filter(
            course=ders
        ).select_related("student")

        toplam_yoklama = AttendanceSession.objects.filter(
            course=ders
        ).count()

        ogrenci_raporlari = []

        for kayit in kayitli_ogrenciler:
            ogrenci = kayit.student

            katildigi = Attendance.objects.filter(
                session__course=ders,
                student=ogrenci
            ).count()

            devamsizlik = max(0, toplam_yoklama - katildigi)

            if toplam_yoklama > 0:
                yuzde = round((katildigi / toplam_yoklama) * 100, 1)
            else:
                yuzde = 0

            ogrenci_raporlari.append({
                "ogrenci": ogrenci,
                "katildigi": katildigi,
                "devamsizlik": devamsizlik,
                "yuzde": yuzde,
            })

        raporlar.append({
            "ders": ders,
            "ogrenci_sayisi": kayitli_ogrenciler.count(),
            "toplam_yoklama": toplam_yoklama,
            "ogrenciler": ogrenci_raporlari,
        })

    return render(request, "accounts/raporlar.html", {
        "raporlar": raporlar
    })