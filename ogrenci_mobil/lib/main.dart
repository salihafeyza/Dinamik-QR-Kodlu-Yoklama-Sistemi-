
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';

const String baseUrl = 'https://yokla-api.onrender.com';

const Color lacivert = Color(0xFF14213D);
const Color turkuaz = Color(0xFF16B8A6);
const Color arkaPlan = Color(0xFFF4F7FB);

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
        scaffoldBackgroundColor: arkaPlan,
        colorScheme: ColorScheme.fromSeed(
          seedColor: turkuaz,
          primary: lacivert,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF5F7FA),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE5EAF0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: turkuaz, width: 1.5),
          ),
        ),
      ),
      home: const GirisEkrani(),
    );
  }
}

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
        const SnackBar(content: Text('Lütfen kullanıcı adı ve şifrenizi girin.')),
      );
      return;
    }

    setState(() => yukleniyor = true);

    try {
      final cevap = await http
          .post(
            Uri.parse('$baseUrl/accounts/api/giris/'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'username': kullaniciAdiController.text.trim(),
              'password': sifreController.text,
            }),
          )
          .timeout(const Duration(seconds: 25));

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
    } } catch (e) {
        debugPrint('GİRİŞ HATASI: $e');

          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Hata: $e'),
                backgroundColor: Colors.red,
                duration: const Duration(seconds: 10),
              ),
          );
        }

  @override
  void dispose() {
    kullaniciAdiController.dispose();
    sifreController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 24),
            child: Column(
              children: [
                const SizedBox(height: 25),
                Container(
                  width: 88,
                  height: 88,
                  decoration: BoxDecoration(
                    color: lacivert,
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [
                      BoxShadow(
                        color: lacivert.withOpacity(0.18),
                        blurRadius: 22,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.qr_code_scanner_rounded,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Yokla!',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    color: lacivert,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Akıllı Yoklama Sistemi',
                  style: TextStyle(
                    color: Colors.blueGrey,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 42),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: lacivert.withOpacity(0.06),
                        blurRadius: 25,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Hoş geldin!',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: lacivert,
                        ),
                      ),
                      const SizedBox(height: 7),
                      const Text(
                        'Devam etmek için öğrenci hesabına giriş yap.',
                        style: TextStyle(color: Colors.blueGrey, height: 1.5),
                      ),
                      const SizedBox(height: 28),
                      const Text(
                        'Kullanıcı adı',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: lacivert,
                        ),
                      ),
                      const SizedBox(height: 9),
                      TextField(
                        controller: kullaniciAdiController,
                        decoration: const InputDecoration(
                          hintText: 'Kullanıcı adınızı girin',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Şifre',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: lacivert,
                        ),
                      ),
                      const SizedBox(height: 9),
                      TextField(
                        controller: sifreController,
                        obscureText: !sifreGorunur,
                        onSubmitted: (_) => girisYap(),
                        decoration: InputDecoration(
                          hintText: 'Şifrenizi girin',
                          prefixIcon: const Icon(Icons.lock_outline),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() => sifreGorunur = !sifreGorunur);
                            },
                            icon: Icon(
                              sifreGorunur
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: yukleniyor ? null : girisYap,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: lacivert,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                            elevation: 0,
                          ),
                          child: yukleniyor
                              ? const SizedBox(
                                  height: 23,
                                  width: 23,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Giriş Yap',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Icon(Icons.arrow_forward_rounded),
                                  ],
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.verified_user_outlined,
                        size: 16, color: Colors.blueGrey),
                    SizedBox(width: 7),
                    Text(
                      'Güvenli ve hızlı yoklama deneyimi',
                      style: TextStyle(color: Colors.blueGrey, fontSize: 12),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AnaSayfa extends StatefulWidget {
  final String ogrenciToken;

  const AnaSayfa({super.key, required this.ogrenciToken});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  bool qrOkundu = false;
  bool gonderiliyor = false;

  Future<void> yoklamayiGonder(String qrToken) async {
    setState(() => gonderiliyor = true);

    try {
      final cevap = await http
          .post(
            Uri.parse('$baseUrl/attendance/qr-dogrula/'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Token ${widget.ogrenciToken}',
            },
            body: jsonEncode({'token': qrToken}),
          )
          .timeout(const Duration(seconds: 25));

      final veri = jsonDecode(cevap.body);

      if (!mounted) return;

      final bool basarili = veri['basarili'] == true;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(veri['mesaj'] ?? 'İşlem tamamlandı.'),
          backgroundColor: basarili ? Colors.green.shade700 : Colors.red.shade700,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sunucuya ulaşılamadı. Tekrar deneyin.'),
        ),
      );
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
        setState(() => qrOkundu = true);
        yoklamayiGonder(qrToken);
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: lacivert,
        foregroundColor: Colors.white,
        title: const Text(
          'Yokla!',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Çıkış yap',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const GirisEkrani()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout_rounded),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Yoklamaya Katıl',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: lacivert,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Öğretmeninin ekranındaki QR kodunu taratarak yoklamanı tamamlayabilirsin.',
                style: TextStyle(color: Colors.blueGrey, height: 1.5),
              ),
              const SizedBox(height: 22),
              Expanded(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: lacivert.withOpacity(0.12),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      MobileScanner(
                        onDetect: qrOkutuldu,
                      ),
                      Center(
                        child: Container(
                          width: 230,
                          height: 230,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: turkuaz,
                              width: 4,
                            ),
                            borderRadius: BorderRadius.circular(22),
                          ),
                        ),
                      ),
                      if (gonderiliyor)
                        Container(
                          color: Colors.black54,
                          child: const Center(
                            child: CircularProgressIndicator(color: turkuaz),
                          ),
                        ),
                      if (qrOkundu && !gonderiliyor)
                        Container(
                          color: Colors.black54,
                          child: const Center(
                            child: Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 65,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.qr_code_2, color: turkuaz, size: 32),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Text(
                        'QR kodunu çerçevenin içine hizala.',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: lacivert,
                        ),
                      ),
                    ),
                    if (qrOkundu && !gonderiliyor)
                      TextButton(
                        onPressed: () {
                          setState(() => qrOkundu = false);
                        },
                        child: const Text('Tekrar Tara'),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
