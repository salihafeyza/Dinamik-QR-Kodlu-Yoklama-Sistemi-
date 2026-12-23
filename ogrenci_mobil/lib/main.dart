
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:mobile_scanner/mobile_scanner.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QR Yoklama',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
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

  String? ogrenciToken;

  Future<void> girisYap() async {
    setState(() {
      yukleniyor = true;
    });

    try {
      final cevap = await http.post(
        Uri.parse('https://pixels-mandate-alternate-bidding.trycloudflare.com/accounts/api/giris/'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'username': kullaniciAdiController.text,
          'password': sifreController.text,
        }),
      );

      final veri = jsonDecode(cevap.body);

      if (!mounted) return;

      if (cevap.statusCode == 200 && veri['basarili'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Giriş başarılı!'),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => AnaSayfa(ogrenciToken: ogrenciToken!,),
          ),
        );

        ogrenciToken = veri['token'];
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(veri['mesaj'] ?? 'Giriş başarısız.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bağlantı hatası: $e')),
      );
    }

    if (mounted) {
      setState(() {
        yukleniyor = false;
      });
    }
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
      backgroundColor: const Color(0xFFF4F6FA),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.qr_code_scanner,
                size: 85,
                color: Colors.indigo,
              ),
              const SizedBox(height: 20),
              const Text(
                'QR Yoklama Sistemi',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Öğrenci Girişi',
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 35),
              TextField(
                controller: kullaniciAdiController,
                decoration: InputDecoration(
                  labelText: 'Kullanıcı Adı',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: sifreController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Şifre',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: yukleniyor ? null : girisYap,
                  child: yukleniyor
                      ? const CircularProgressIndicator()
                      : const Text(
                          'Giriş Yap',
                          style: TextStyle(fontSize: 17),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnaSayfa extends StatefulWidget {
  final String ogrenciToken;

  const AnaSayfa({
    super.key,
    required this.ogrenciToken,
  });

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  
  bool qrOkundu = false;

  Future<void> yoklamayiGonder(String qrToken) async {
  try {
    final cevap = await http.post(
      Uri.parse('https://pixels-mandate-alternate-bidding.trycloudflare.com/attendance/qr-dogrula/'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Token ${widget.ogrenciToken}',
      },
      body: jsonEncode({
        'token': qrToken,
      }),
    );

    final veri = jsonDecode(cevap.body);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(veri['mesaj'] ?? 'İşlem tamamlandı.'),
        backgroundColor:
            veri['basarili'] == true ? Colors.green : Colors.red,
      ),
    );
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Bağlantı hatası: $e')),
    );
  }
}

  void qrOkutuldu(BarcodeCapture capture) {
    if (qrOkundu) return;

    final kodlar = capture.barcodes;

    if (kodlar.isNotEmpty) {
      final qrToken = kodlar.first.rawValue;

      if (qrToken != null) {
        setState(() {
          qrOkundu = true;
        });

        yoklamayiGonder(qrToken);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Yoklama'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const Text(
            'Yoklama için QR kodunu okut.',
            style: TextStyle(fontSize: 20),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: MobileScanner(
              onDetect: qrOkutuldu,
            ),
          ),
          const SizedBox(height: 20),
          if (qrOkundu)
            ElevatedButton(
              onPressed: () {
                setState(() {
                  qrOkundu = false;
                });
              },
              child: const Text('Tekrar Tara'),
            ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}