import uuid
from datetime import timedelta


from django.utils import timezone
from .models import QRToken



import qrcode
from io import BytesIO



def qr_token_olustur(attendance_session):
    simdi = timezone.now()


    QRToken.objects.filter(
        sessions=attendance_session
    ).update(expires_at=simdi)


    yeni_token = QRToken.objects.create(
        sessions=attendance_session,
        token=uuid.uuid4(),
        expires_at=simdi + timedelta(seconds=10)
    )


    return yeni_token

def qr_gorseli_olustur(qr_token):
    qr = qrcode.make(str(qr_token.token))


    buffer = BytesIO()
    qr.save(buffer, format="PNG")
    buffer.seek(0)


    return buffer