from django.urls import path
from .import views


urlpatterns = [
    path(
        "qr/<int:session_id>/",
        views.qr_goster,
        name="qr_goster"
    ),


    path(
        "ekran/<int:session_id>/",
        views.yoklama_ekrani,
        name="yoklama_ekrani"
    ),
]