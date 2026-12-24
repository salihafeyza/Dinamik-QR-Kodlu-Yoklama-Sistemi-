# Yokla! – Dinamik QR Kodlu Yoklama Sistemi

## 📌 Proje Hakkında

Yokla!, geleneksel kağıt tabanlı yoklama sistemlerinin zaman kaybına yol açması ve suistimale açık olması problemlerini ele almak amacıyla geliştirilmiş web ve mobil tabanlı bir yoklama sistemidir.

Sistem, dinamik QR kod teknolojisini kullanarak öğrencilerin derslere katılım durumlarını dijital ortamda takip etmeyi amaçlamaktadır. Oluşturulan QR kodlar belirli aralıklarla yenilenir ve süreleri dolduğunda geçerliliklerini kaybeder. Böylece eski QR kodların tekrar kullanılması engellenir.

Proje kapsamında öğretmenler web arayüzü üzerinden yoklama oturumu oluşturabilirken öğrenciler mobil uygulama aracılığıyla QR kodlarını okutarak yoklamaya katılabilir.

## 🚀 Özellikler

### 🔐 Dinamik QR Kod Sistemi
- Belirli aralıklarla otomatik yenilenen QR kodlar.
- Süresi dolan QR kodların geçersiz sayılması.
- Tek kullanımlık QR doğrulama sistemi.
- Geçersiz veya süresi dolmuş QR kodların reddedilmesi.

### 👨‍🏫 Öğretmen Arayüzü
- Öğretmen girişi ve ders yönetimi.
- Ders bazında yoklama oturumu başlatma.
- Sınıf projeksiyonunda görüntülenebilen QR kod ekranı.
- Yoklamaya katılan öğrencilerin canlı olarak listelenmesi.
- Yoklama raporlarının görüntülenmesi.

### 📱 Öğrenci Mobil Uygulaması
- Öğrenci hesabıyla güvenli giriş.
- Kamera entegrasyonu ile QR kod okutma.
- Yoklamaya katılımın anında doğrulanması.
- Kayıtlı dersleri görüntüleme.
- Ders bazında katılım oranlarını takip etme.
- Devamsızlık sayılarını görüntüleme.
- Yoklama sonrasında bilgilerin otomatik güncellenmesi.

### 🛡️ Güvenlik ve Tekrarlı Kayıt Kontrolü
- Öğrenci ve öğretmen rollerine göre yetkilendirme.
- Öğrencinin yalnızca kayıtlı olduğu dersin yoklamasına katılabilmesi.
- Aynı öğrencinin aynı yoklama oturumuna birden fazla kayıt oluşturmasının engellenmesi.
- QR kod geçerlilik süresinin sunucu tarafında kontrol edilmesi.

### 📊 Raporlama
- Ders bazında toplam yoklama sayısı.
- Öğrencilerin katılım ve devamsızlık sayıları.
- Katılım yüzdesinin hesaplanması.
- Öğrenci bazında yoklama durumlarının görüntülenmesi.

## 🛠️ Kullanılan Teknolojiler

| Teknoloji | Kullanım Alanı |
|---|---|
| Python | Backend geliştirme |
| Django | Web uygulaması ve backend |
| Django REST Framework | API geliştirme |
| Flutter | Öğrenci mobil uygulaması |
| Dart | Mobil uygulama programlama dili |
| SQLite | Yerel geliştirme veritabanı |
| PostgreSQL | Yayındaki veritabanı |
| HTML / CSS / JavaScript | Web arayüzü |
| Git / GitHub | Sürüm kontrolü |
| Render | Backend ve veritabanı barındırma |

## ⚙️ Sistem Nasıl Çalışır?

1. Öğretmen sisteme giriş yapar ve ilgili ders için yoklama oturumu başlatır.
2. Sistem, oturuma özel dinamik bir QR kod oluşturur.
3. QR kod belirlenen süre sonunda yenilenir.
4. Öğrenci, Yokla! mobil uygulamasına giriş yaparak QR kodu okutur.
5. Backend, QR kodun geçerliliğini, öğrencinin ders kaydını ve daha önce yoklamaya katılıp katılmadığını kontrol eder.
6. Kontroller başarılıysa öğrencinin yoklama kaydı oluşturulur.
7. Öğretmen katılım durumunu, öğrenci ise ders ve devamsızlık bilgilerini görüntüleyebilir.

## 📂 Proje Yapısı

```text
dinamik_qr_yoklama/
│
├── accounts/          # Kullanıcı ve giriş işlemleri
├── attendance/        # QR ve yoklama işlemleri
├── courses/           # Ders ve öğrenci kayıt işlemleri
├── config/            # Django proje ayarları
├── ogrenci_mobil/     # Flutter öğrenci uygulaması
├── manage.py
└── README.md
```

## 💻 Kurulum

### Backend

Projeyi bilgisayarınıza indirin:


"git clone https://github.com/salihafeyza/Dinamik-QR-Kodlu-Yoklama-Sistemi-.git
cd Dinamik-QR-Kodlu-Yoklama-Sistemi-"


Sanal ortam oluşturun:


"python -m venv .venv"


Sanal ortamı etkinleştirin (Windows):


".venv\Scripts\activate"


Gerekli Python paketlerini yükleyin:


"pip install -r requirements.txt"


Veritabanı işlemlerini gerçekleştirin:


"python manage.py migrate"


Sunucuyu başlatın:


"python manage.py runserver"


### Öğrenci Mobil Uygulaması

Flutter proje klasörüne geçin:


"cd ogrenci_mobil"


Paketleri yükleyin:


"flutter pub get"


Uygulamayı çalıştırın:


"flutter run"


## 🔮 Gelecekte Geliştirilebilecek Özellikler

- Öğrenci kimliğinin cihaz doğrulaması ile güçlendirilmesi.
- Hesap paylaşımını önlemeye yönelik ek güvenlik mekanizmaları.
- Konum veya sınıf yakınlığı doğrulaması.
- Devamsızlık verileri üzerinden katılım analizi ve tahmin özellikleri.
- Daha kapsamlı raporlama ve istatistik ekranları.

## 👩‍💻 Geliştirici

**SalihaFeyzaBıyık**



*Yokla! – Akıllı, hızlı ve dinamik yoklama sistemi.*
