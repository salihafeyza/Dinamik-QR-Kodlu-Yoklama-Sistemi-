from django.db import models
from django.conf import settings
from django.utils import timezone   


class AttendanceSession(models.Model):
    course = models.ForeignKey(
        "courses.Course",
        on_delete=models.CASCADE,
        related_name="attendance_sessions"
    )

    teacher = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="created_sessions"
    )

    start_time = models.DateTimeField(default=timezone.now)
    end_time = models.DateTimeField(null=True, blank=True)
    is_active = models.BooleanField(default=True)


    def __str__(self):
        return f"{self.course.course_name} - {self.start_time}"


class QRToken(models.Model):
    sessions = models.ForeignKey(
        AttendanceSession,
        on_delete=models.CASCADE,
        related_name="qr_tokens"
    )

    token = models.UUIDField(unique=True, editable=False)

    created_at = models.DateTimeField(auto_now_add=True)
    expires_at = models.DateTimeField()

    def is_valid(self):
        return (
            self.sessions.is_active and timezone.now() < self.expires_at
        )    

    def __str__(self):
        return str(self.token)



class Attendance(models.Model):
    session = models.ForeignKey(
        AttendanceSession,
        on_delete=models.CASCADE,
        related_name="attendance_records"
    )

    student = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="attendance_records"
    )


    attendance_time = models.DateTimeField(auto_now_add=True)


    class Meta:
        constraints = [
            models.UniqueConstraint(
                fields=["session", "student"],
                name="unique_student_attendance_per_session"
            )
        ]

    def __str__(self):
        return f"{self.student.username} - {self.session.course.course_name}"