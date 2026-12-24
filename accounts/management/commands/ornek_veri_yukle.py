import csv
from pathlib import Path
from datetime import datetime

from django.core.management.base import BaseCommand
from django.db import transaction
from django.utils import timezone

from accounts.models import User
from courses.models import Course, Enrollment
from attendance.models import AttendanceSession, Attendance


class Command(BaseCommand):
    help = "Yokla örnek veri setini veritabanına aktarır."

    def handle(self, *args, **kwargs):
        veri_klasoru = Path("yokla_ornek_veri_seti")

        if not veri_klasoru.exists():
            self.stdout.write(self.style.ERROR("Veri klasörü bulunamadı!"))
            return

        def csv_oku(dosya):
            with open(veri_klasoru / dosya, encoding="utf-8-sig") as f:
                return list(csv.DictReader(f))

        with transaction.atomic():
            kullanicilar = {}

            for dosya in ["ogretmenler.csv", "ogrenciler.csv"]:
                for satir in csv_oku(dosya):
                    kullanici, olusturuldu = User.objects.get_or_create(
                        username=satir["username"]
                    )

                    kullanici.first_name = satir["first_name"]
                    kullanici.last_name = satir["last_name"]
                    kullanici.email = satir["email"]
                    kullanici.role = satir["role"]

                    if olusturuldu:
                        kullanici.set_password(satir["password"])

                    kullanici.save()
                    kullanicilar[kullanici.username] = kullanici

            dersler = {}

            for satir in csv_oku("dersler.csv"):
                ogretmen = kullanicilar[satir["teacher_username"]]

                ders, _ = Course.objects.update_or_create(
                    course_code=satir["course_code"],
                    defaults={
                        "course_name": satir["course_name"],
                        "teacher": ogretmen,
                    },
                )
                dersler[ders.course_code] = ders

            for satir in csv_oku("ders_kayitlari.csv"):
                Enrollment.objects.get_or_create(
                    student=kullanicilar[satir["student_username"]],
                    course=dersler[satir["course_code"]],
                )

            oturumlar = {}

            for satir in csv_oku("yoklama_oturumlari.csv"):
                baslangic = datetime.fromisoformat(satir["start_time"])
                bitis = datetime.fromisoformat(satir["end_time"])

                oturum, _ = AttendanceSession.objects.get_or_create(
                    course=dersler[satir["course_code"]],
                    teacher=kullanicilar[satir["teacher_username"]],
                    start_time=baslangic,
                    defaults={
                        "end_time": bitis,
                        "is_active": False,
                    },
                )

                oturumlar[satir["session_code"]] = oturum

            for satir in csv_oku("yoklama_kayitlari.csv"):
                oturum = oturumlar[satir["session_code"]]
                ogrenci = kullanicilar[satir["student_username"]]

                kayit, olusturuldu = Attendance.objects.get_or_create(
                    session=oturum,
                    student=ogrenci,
                )

                if olusturuldu:
                    zaman = datetime.fromisoformat(satir["attendance_time"])
                    if timezone.is_naive(zaman):
                        zaman = timezone.make_aware(zaman)

                    Attendance.objects.filter(pk=kayit.pk).update(
                        attendance_time=zaman
                    )

        self.stdout.write(self.style.SUCCESS(
            "Örnek veri seti başarıyla aktarıldı!"
        ))