from django.http import HttpResponse
from django.shortcuts import get_object_or_404

from .models import AttendanceSession
from .services import qr_token_olustur, qr_gorseli_olustur

from django.shortcuts import render 

def qr_goster(request, session_id):
    oturum = get_object_or_404(
        AttendanceSession,
        id=session_id,
        is_active=True
    )

    token = qr_token_olustur(oturum)
    qr = qr_gorseli_olustur(token)

    response = HttpResponse(
        qr.getvalue(),
        content_type="image/png"
    )

    return response


def yoklama_ekrani(request, session_id):
    oturum = get_object_or_404(
        AttendanceSession,
        id=session_id,
        is_active=True
    )

    return render(
        request,
        "attendance/yoklama.html",
        {"oturum": oturum}
    )
