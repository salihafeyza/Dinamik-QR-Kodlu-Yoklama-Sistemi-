from django.contrib import admin
from .models import AttendanceSession, QRToken, Attendance

@admin.register(AttendanceSession)
class AttendanceSessionAdmin(admin.ModelAdmin):
    list_display = (
        "course",
        "teacher",
        "start_time",
        "end_time",
        "is_active"
    )

    list_filter = ("is_active", "course")


@admin.register(QRToken)
class QRTokenAdmin(admin.ModelAdmin):
    list_display = (
        "sessions",
        "token",
        "created_at",
        "expires_at"
    )


@admin.register(Attendance)
class AttendanceAdmin(admin.ModelAdmin):
    list_display = (
        "student",
        "session",
        "attendance_time"
    )

    list_filter = ("session",)