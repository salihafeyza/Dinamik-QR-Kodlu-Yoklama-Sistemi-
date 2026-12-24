from django.urls import path
from . import views

urlpatterns = [
    path("giris/", views.ogretmen_giris, name="ogretmen_giris"),
    path("cikis/", views.ogretmen_cikis, name="ogretmen_cikis"),
    path("panel/", views.ogretmen_paneli, name="ogretmen_paneli"),
    path("yoklama-baslat/<int:ders_id>/", views.yoklama_baslat, name="yoklama_baslat"),
    path("yoklama-bitir/<int:session_id>/", views.yoklama_bitir, name="yoklama_bitir"),
    path("api/giris/", views.ogrenci_api_giris, name="ogrenci_api_giris"),
    path("raporlar/", views.yoklama_raporlari, name="yoklama_raporlari"),
]