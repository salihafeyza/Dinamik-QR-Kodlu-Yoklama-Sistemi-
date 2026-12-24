
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';

const String baseUrl = 'https://yokla-api.onrender.com';

const Color mor = Color(0xFF8B5CF6);
const Color morKoyu = Color(0xFF5965E8);
const Color lacivert = Color(0xFF10152E);
const Color panel = Color(0xFF171B3B);
const Color turkuaz = Color(0xFF06B6D4);
const Color yazi = Color(0xFFE8EBF8);
const Color soluk = Color(0xFFADB7D1);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yokla!',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: lacivert,
        colorScheme: ColorScheme.fromSeed(
          seedColor: mor,
          brightness: Brightness.dark,
        ),
      ),
      home: const GirisEkrani(),
    );
  }
}

class ArkaPlan extends StatelessWidget {
  final Widget child;

  const ArkaPlan({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF10152E), Color(0xFF171B3B), Color(0xFF101B35)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -100,
            left: -100,
            child: _isik(260, mor.withValues(alpha: 0.20)),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: _isik(280, turkuaz.withValues(alpha: 0.16)),
          ),
          Positioned(
            top: 350,
            right: -150,
            child: _isik(220, morKoyu.withValues(alpha: 0.12)),
          ),
          child,
        ],
      ),
    );
  }

  Widget _isik(double boyut, Color renk) {
    return Container(
      width: boyut,
      height: boyut,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: renk,
        boxShadow: [
          BoxShadow(color: renk, blurRadius: 100, spreadRadius: 30),
        ],
      ),
    );
  }
}

class CamKart extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const CamKart({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(25),
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.075),
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.15),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.18),
                blurRadius: 30,
                offset: const Offset(0, 15),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

Widget logo({double size = 66}) {
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(21),
      boxShadow: [
        BoxShadow(
          color: mor.withValues(alpha: 0.35),
          blurRadius: 25,
          offset: const Offset(0, 9),
        ),
      ],
    ),
    clipBehavior: Clip.antiAlias,
    child: Image.asset(
      'assets/icon/yokla_icon.png',
      width: size,
      height: size,
      fit: BoxFit.cover,
    ),
  );
}

Widget baslik(
  String metin, {
  double boyut = 23,
  FontWeight kalinlik = FontWeight.w800,
}) {
  return Text(
    metin,
    style: TextStyle(
      color: yazi,
      fontSize: boyut,
      fontWeight: kalinlik,
      letterSpacing: -0.5,
    ),
  );
}

Widget aciklama(String metin) {
  return Text(
    metin,
    style: const TextStyle(
      color: soluk,
      fontSize: 13,
      height: 1.6,
    ),
  );
}

// GİRİŞ EKRANI

class GirisEkrani extends StatefulWidget {
  const GirisEkrani({super.key});

  @override
  State<GirisEkrani> createState() => _GirisEkraniState();
}

class _GirisEkraniState extends State<GirisEkrani> {
  final kullaniciAdiController = TextEditingController();
  final sifreController = TextEditingController();

  bool yukleniyor = false;
  bool sifreGorunur = false;

  Future<void> girisYap() async {
    if (kullaniciAdiController.text.trim().isEmpty ||
        sifreController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kullanıcı adı ve şifrenizi girin.')),
      );
      return;
    }

    setState(() => yukleniyor = true);

    try {
      final cevap = await http.post(
        Uri.parse('$baseUrl/accounts/api/giris/'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'username': kullaniciAdiController.text.trim(),
          'password': sifreController.text,
        }),
      ).timeout(const Duration(seconds: 25));

      final veri = jsonDecode(cevap.body);

      if (!mounted) return;

      if (cevap.statusCode == 200 && veri['basarili'] == true) {
        final String? token = veri['token'];

        if (token == null || token.isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Giriş anahtarı alınamadı.')),
          );
          return;
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => AnaSayfa(ogrenciToken: token),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(veri['mesaj'] ?? 'Giriş başarısız.'),
            backgroundColor: Colors.red.shade700,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Sunucuya bağlanılamadı.')),
      );
    } finally {
      if (mounted) setState(() => yukleniyor = false);
    }
  }

  @override
  void dispose() {
    kullaniciAdiController.dispose();
    sifreController.dispose();
    super.dispose();
  }

  InputDecoration alanDekorasyonu(String ipucu, IconData ikon,
      {Widget? sonIkon}) {
    return InputDecoration(
      hintText: ipucu,
      hintStyle: const TextStyle(color: Color(0xFF8993B0), fontSize: 13),
      prefixIcon: Icon(ikon, color: soluk, size: 21),
      suffixIcon: sonIkon,
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.055),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 17,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.13)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.13)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: mor, width: 1.5),
      ),
    );
  }

  Widget alanBasligi(String metin) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        metin,
        style: const TextStyle(
          color: Color(0xFFDCE2F5),
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ArkaPlan(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 23, vertical: 25),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    logo(size: 76),
                    const SizedBox(height: 18),
                    const Text(
                      'Yokla!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1.2,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Akıllı ve Dinamik Yoklama Sistemi',
                      style: TextStyle(color: soluk, fontSize: 13),
                    ),
                    const SizedBox(height: 38),
                    CamKart(
                      padding: const EdgeInsets.all(25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          baslik('Hoş geldin!'),
                          const SizedBox(height: 8),
                          aciklama(
                            'Yoklamaya katılmak için öğrenci hesabına giriş yap.',
                          ),
                          const SizedBox(height: 27),
                          alanBasligi('Kullanıcı adı'),
                          TextField(
                            controller: kullaniciAdiController,
                            style: const TextStyle(color: Colors.white),
                            decoration: alanDekorasyonu(
                              'Kullanıcı adınızı girin',
                              Icons.person_outline_rounded,
                            ),
                          ),
                          const SizedBox(height: 21),
                          alanBasligi('Şifre'),
                          TextField(
                            controller: sifreController,
                            obscureText: !sifreGorunur,
                            onSubmitted: (_) => girisYap(),
                            style: const TextStyle(color: Colors.white),
                            decoration: alanDekorasyonu(
                              'Şifrenizi girin',
                              Icons.lock_outline_rounded,
                              sonIkon: IconButton(
                                onPressed: () => setState(
                                  () => sifreGorunur = !sifreGorunur,
                                ),
                                icon: Icon(
                                  sifreGorunur
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: soluk,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          SizedBox(
                            width: double.infinity,
                            height: 54,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [mor, morKoyu],
                                ),
                                borderRadius: BorderRadius.circular(13),
                                boxShadow: [
                                  BoxShadow(
                                    color: mor.withValues(alpha: 0.28),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: yukleniyor ? null : girisYap,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  disabledBackgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                ),
                                child: yukleniyor
                                    ? const CircularProgressIndicator(
                                        color: Colors.white,
                                      )
                                    : const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Giriş Yap',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(width: 10),
                                          Icon(
                                            Icons.arrow_forward_rounded,
                                            color: Colors.white,
                                            size: 20,
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 25),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.verified_user_outlined,
                            color: turkuaz, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'Güvenli ve hızlı yoklama deneyimi',
                          style: TextStyle(color: soluk, fontSize: 11),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      '© 2026 Yokla! · Öğrenci Uygulaması',
                      style: TextStyle(color: Color(0xFF8791AF), fontSize: 10),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// QR YOKLAMA EKRANI


class AnaSayfa extends StatefulWidget {
  final String ogrenciToken;

  const AnaSayfa({super.key, required this.ogrenciToken});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  bool qrOkundu = false;
  bool gonderiliyor = false;
  String? sonucMesaji;
  bool? sonucBasarili;

  int seciliSayfa = 0;

  bool derslerYukleniyor = true;
  String? dersHata;
  List<Map<String, dynamic>> dersler = [];

  @override
  void initState() {
    super.initState();
    dersleriGetir();
  }

  Future<void> dersleriGetir() async {
    if (mounted) {
      setState(() {
        derslerYukleniyor = true;
        dersHata = null;
      });
    }

    try {
      final cevap = await http.get(
        Uri.parse('$baseUrl/attendance/ogrenci-dersleri/'),
        headers: {
          'Authorization': 'Token ${widget.ogrenciToken}',
        },
      ).timeout(const Duration(seconds: 25));

      final veri = jsonDecode(cevap.body);

      if (!mounted) return;

      if (cevap.statusCode == 200 && veri['basarili'] == true) {
        final liste = veri['dersler'] as List;

        setState(() {
          dersler = liste
              .map((ders) => Map<String, dynamic>.from(ders))
              .toList();
        });
      } else {
        setState(() {
          dersHata = veri['mesaj'] ?? 'Ders bilgileri alınamadı.';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        dersHata = 'Sunucuya ulaşılamadı. Tekrar deneyin.';
      });
    } finally {
      if (mounted) {
        setState(() => derslerYukleniyor = false);
      }
    }
  }

  int sayi(dynamic deger) {
    if (deger is num) return deger.toInt();
    return int.tryParse('$deger') ?? 0;
  }

  double oran(dynamic deger) {
    if (deger is num) return deger.toDouble();
    return double.tryParse('$deger') ?? 0;
  }

  Future<void> yoklamayiGonder(String qrToken) async {
    setState(() {
      gonderiliyor = true;
      sonucMesaji = null;
    });

    try {
      final cevap = await http.post(
        Uri.parse('$baseUrl/attendance/qr-dogrula/'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Token ${widget.ogrenciToken}',
        },
        body: jsonEncode({'token': qrToken}),
      ).timeout(const Duration(seconds: 25));

      final veri = jsonDecode(cevap.body);

      if (!mounted) return;

      setState(() {
        sonucBasarili = veri['basarili'] == true;
        sonucMesaji = veri['mesaj'] ?? 'İşlem tamamlandı.';
      });

      if (sonucBasarili == true) {
        await dersleriGetir();
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        sonucBasarili = false;
        sonucMesaji = 'Sunucuya ulaşılamadı. Tekrar deneyin.';
      });
    } finally {
      if (mounted) {
        setState(() => gonderiliyor = false);
      }
    }
  }

  void qrOkutuldu(BarcodeCapture capture) {
    if (qrOkundu || gonderiliyor) return;

    for (final barkod in capture.barcodes) {
      final qrToken = barkod.rawValue;

      if (qrToken != null && qrToken.isNotEmpty) {
        setState(() {
          qrOkundu = true;
          sonucMesaji = null;
        });

        yoklamayiGonder(qrToken);
        break;
      }
    }
  }

  void tekrarTara() {
    setState(() {
      qrOkundu = false;
      sonucMesaji = null;
      sonucBasarili = null;
    });
  }

  Widget qrEkrani() {
    return ArkaPlan(
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CamKart(
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [mor, morKoyu],
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.waving_hand_rounded,
                        color: Colors.white,
                        size: 27,
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          baslik('Merhaba!', boyut: 20),
                          const SizedBox(height: 5),
                          aciklama('Yoklama zamanı. Hazır mısın?'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 29),
              baslik('Yoklamaya Katıl'),
              const SizedBox(height: 7),
              aciklama(
                'Öğretmeninin ekranındaki QR kodunu tarayarak yoklamaya katıl.',
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.13),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    height: 330,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        MobileScanner(onDetect: qrOkutuldu),
                        IgnorePointer(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black.withValues(alpha: 0.25),
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.25),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ),
                        Center(
                          child: Container(
                            width: 235,
                            height: 235,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: mor,
                                width: 3.5,
                              ),
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: [
                                BoxShadow(
                                  color: mor.withValues(alpha: 0.35),
                                  blurRadius: 18,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (gonderiliyor || qrOkundu)
                          Container(
                            color: lacivert.withValues(alpha: 0.82),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    gonderiliyor
                                        ? Icons.qr_code_scanner_rounded
                                        : sonucBasarili == true
                                            ? Icons.check_circle_rounded
                                            : Icons.info_rounded,
                                    color: gonderiliyor
                                        ? mor
                                        : sonucBasarili == true
                                            ? Colors.greenAccent
                                            : Colors.orangeAccent,
                                    size: 65,
                                  ),
                                  const SizedBox(height: 15),
                                  if (gonderiliyor)
                                    const CircularProgressIndicator(
                                      color: mor,
                                    ),
                                  const SizedBox(height: 12),
                                  Text(
                                    gonderiliyor
                                        ? 'Yoklama kontrol ediliyor...'
                                        : sonucBasarili == true
                                            ? 'Yoklama başarılı!'
                                            : 'QR kod okundu',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        if (!qrOkundu && !gonderiliyor)
                          const Positioned(
                            bottom: 15,
                            left: 0,
                            right: 0,
                            child: Center(
                              child: Text(
                                'QR kodunu çerçevenin içine hizala',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black,
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 19),
              if (sonucMesaji != null)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(17),
                  decoration: BoxDecoration(
                    color: (sonucBasarili == true
                            ? Colors.green
                            : Colors.red)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(17),
                    border: Border.all(
                      color: (sonucBasarili == true
                              ? Colors.greenAccent
                              : Colors.redAccent)
                          .withValues(alpha: 0.35),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        sonucBasarili == true
                            ? Icons.check_circle_rounded
                            : Icons.error_outline_rounded,
                        color: sonucBasarili == true
                            ? Colors.greenAccent
                            : Colors.redAccent,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          sonucMesaji!,
                          style: const TextStyle(
                            color: yazi,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              else
                CamKart(
                  padding: const EdgeInsets.all(17),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.tips_and_updates_outlined,
                        color: turkuaz,
                        size: 25,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Kameranı QR koduna doğrult. Yoklaman otomatik olarak kontrol edilecek.',
                          style: TextStyle(
                            color: soluk,
                            fontSize: 12,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              if (qrOkundu && !gonderiliyor) ...[
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 53,
                  child: ElevatedButton.icon(
                    onPressed: tekrarTara,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Tekrar Tara'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mor,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 28),
              const Center(
                child: Text(
                  '© 2026 Yokla! · Akıllı Yoklama Sistemi',
                  style: TextStyle(
                    color: Color(0xFF8791AF),
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget dersKarti(Map<String, dynamic> ders, {bool devamsizlik = false}) {
    final dersAdi = ders['ders_adi']?.toString() ?? 'İsimsiz ders';
    final dersKodu = ders['ders_kodu']?.toString() ?? '';
    final ogretmen = ders['ogretmen']?.toString() ?? '';
    final toplam = sayi(ders['toplam_yoklama']);
    final katildigi = sayi(ders['katildigi']);
    final devamsizlikSayisi = sayi(ders['devamsizlik']);
    final katilimOrani = oran(ders['katilim_orani']);

    return CamKart(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: mor.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: mor,
                  size: 23,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dersAdi,
                      style: const TextStyle(
                        color: yazi,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$dersKodu${ogretmen.isNotEmpty ? ' · $ogretmen' : ''}',
                      style: const TextStyle(
                        color: soluk,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 19),
          Row(
            children: [
              Expanded(
                child: _istatistik(
                  'Katıldığı',
                  '$katildigi',
                  Icons.check_circle_outline,
                  Colors.greenAccent,
                ),
              ),
              Expanded(
                child: _istatistik(
                  'Devamsızlık',
                  '$devamsizlikSayisi',
                  Icons.event_busy_rounded,
                  Colors.orangeAccent,
                ),
              ),
              Expanded(
                child: _istatistik(
                  'Toplam',
                  '$toplam',
                  Icons.calendar_month_rounded,
                  turkuaz,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Katılım oranı',
                style: TextStyle(color: soluk, fontSize: 12),
              ),
              Text(
                '%${katilimOrani.toStringAsFixed(1)}',
                style: const TextStyle(
                  color: yazi,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: (katilimOrani / 100).clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.10),
              valueColor: AlwaysStoppedAnimation<Color>(
                katilimOrani >= 70
                    ? Colors.greenAccent
                    : Colors.orangeAccent,
              ),
            ),
          ),
          if (devamsizlik && devamsizlikSayisi == 0) ...[
            const SizedBox(height: 12),
            const Text(
              'Henüz devamsızlığın bulunmuyor.',
              style: TextStyle(
                color: Colors.greenAccent,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _istatistik(
    String baslik,
    String deger,
    IconData ikon,
    Color renk,
  ) {
    return Column(
      children: [
        Icon(ikon, color: renk, size: 20),
        const SizedBox(height: 7),
        Text(
          deger,
          style: const TextStyle(
            color: yazi,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          baslik,
          style: const TextStyle(
            color: soluk,
            fontSize: 10,
          ),
        ),
      ],
    );
  }

  Widget dersListesi({required bool devamsizlik}) {
    if (derslerYukleniyor) {
      return const Center(
        child: CircularProgressIndicator(color: mor),
      );
    }

    if (dersHata != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.cloud_off_rounded,
                color: Colors.orangeAccent,
                size: 45,
              ),
              const SizedBox(height: 15),
              Text(
                dersHata!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: yazi),
              ),
              const SizedBox(height: 15),
              ElevatedButton.icon(
                onPressed: dersleriGetir,
                icon: const Icon(Icons.refresh),
                label: const Text('Tekrar Dene'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: mor,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (dersler.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.menu_book_outlined,
              color: soluk,
              size: 55,
            ),
            const SizedBox(height: 15),
            const Text(
              'Henüz kayıtlı dersin bulunmuyor.',
              style: TextStyle(color: yazi),
            ),
            const SizedBox(height: 15),
            TextButton.icon(
              onPressed: dersleriGetir,
              icon: const Icon(Icons.refresh, color: mor),
              label: const Text(
                'Yenile',
                style: TextStyle(color: mor),
              ),
            ),
          ],
        ),
      );
    }

    final gosterilecekDersler = devamsizlik
        ? dersler.where((ders) => sayi(ders['devamsizlik']) > 0).toList()
        : dersler;

    if (gosterilecekDersler.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle_outline,
                color: Colors.greenAccent,
                size: 55,
              ),
              SizedBox(height: 15),
              Text(
                'Harika! Şu anda devamsızlığın görünmüyor.',
                textAlign: TextAlign.center,
                style: TextStyle(color: yazi),
              ),
            ],
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: mor,
      onRefresh: dersleriGetir,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 25),
        children: [
          Text(
            devamsizlik ? 'Devamsızlıklarım' : 'Derslerim',
            style: const TextStyle(
              color: yazi,
              fontSize: 23,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            devamsizlik
                ? 'Devamsızlık durumunu ders bazında takip et.'
                : 'Kayıtlı derslerini ve katılım durumunu görüntüle.',
            style: const TextStyle(color: soluk, fontSize: 12),
          ),
          const SizedBox(height: 20),
          ...gosterilecekDersler.map(
            (ders) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: dersKarti(ders, devamsizlik: devamsizlik),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lacivert,
      appBar: AppBar(
        backgroundColor: panel,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            logo(size: 39),
            const SizedBox(width: 11),
            const Text(
              'Yokla!',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Çıkış yap',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const GirisEkrani(),
                ),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout_rounded, color: soluk),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: seciliSayfa == 0
          ? qrEkrani()
          : dersListesi(devamsizlik: seciliSayfa == 2),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: panel,
        currentIndex: seciliSayfa,
        onTap: (index) {
          setState(() {
            seciliSayfa = index;
          });

          if (index != 0) {
            dersleriGetir();
          }
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: mor,
        unselectedItemColor: soluk,
        selectedFontSize: 11,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner_rounded),
            label: 'Ana Sayfa',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book_rounded),
            label: 'Derslerim',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_busy_rounded),
            label: 'Devamsızlıklarım',
          ),
        ],
      ),
    );
  }
}
