from django.urls import path
from .import views


urlpatterns = [
    path("qr/<int:session_id>/", views.qr_goster, name="qr_goster"),

    path("ekran/<int:session_id>/", views.yoklama_ekrani, name="yoklama_ekrani"),

    path("katilim/<int:session_id>/", views.katilim_listesi, name="katilim_listesi"),
    
    path("qr-dogrula/", views.qr_dogrula, name="qr_dogrula"),
]