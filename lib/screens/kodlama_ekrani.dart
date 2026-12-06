
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:webview_flutter/webview_flutter.dart';
import '../services/sql_servisi.dart';

class KodlamaEkrani extends StatefulWidget {
  const KodlamaEkrani({super.key});

  @override
  State<KodlamaEkrani> createState() => _KodlamaEkraniState();
}

class _KodlamaEkraniState extends State<KodlamaEkrani> {
  String seciliDil = 'Python';

  final TextEditingController kodKontrol = TextEditingController();
  final TextEditingController gorevKontrol = TextEditingController();

  String cikti = 'Kodunun çıktısı burada görünecek.';
  bool calisiyor = false;
  bool onizlemeHazir = false;

  late final WebViewController _webViewController;

  final List<String> diller = [
    'C',
    'C#',
    'Java',
    'Python',
    'SQL',
    'HTML & CSS',
    'JavaScript',
  ];

  static const String supabaseUrl =
      'https://tqfgbjzkqkgcdrufasvq.supabase.co/functions/v1/kod-calistir';

  // Buraya kendi gerçek sb_publishable_ anahtarını yaz.
  static const String supabasePublishableKey =
      'sb_publishable_Ykuh_BTEt1A3Zi6c_t5imw_7R5JqA3a';

  @override
  void initState() {
    super.initState();

    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted);
  }

  // HTML kodunu önizlemeye uygun hale getirir.
  String htmlBelgesiOlustur(String kod) {
    final tamBelge = RegExp(
      r'<html|<!doctype',
      caseSensitive: false,
    ).hasMatch(kod);

    if (tamBelge) {
      return kod;
    }

    return '''
<!DOCTYPE html>
<html lang="tr">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
    body {
      font-family: Arial, sans-serif;
      padding: 16px;
      background: white;
      color: #222;
    }
    * {
      box-sizing: border-box;
    }
  </style>
</head>
<body>
  $kod
</body>
</html>
''';
  }

  // HTML ve CSS önizlemesini açar.
  Future<void> htmlOnizlemeCalistir() async {
    try {
      await _webViewController.loadHtmlString(
        htmlBelgesiOlustur(kodKontrol.text),
      );

      if (!mounted) return;

      setState(() {
        onizlemeHazir = true;
        cikti = 'HTML ve CSS önizlemesi güncellendi.';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        cikti = 'Önizleme hatası: $e';
      });
    }
  }

  Future<void> kodCalistir() async {
    if (kodKontrol.text.trim().isEmpty) {
      setState(() {
        cikti = 'Önce çalıştırmak istediğin kodu yazmalısın.';
      });
      return;
    }

    // SQL
    if (seciliDil == 'SQL') {
      setState(() {
        calisiyor = true;
        cikti = 'SQL sorgun çalıştırılıyor...';
      });

      try {
        final sonuc =
            await SqlServisi.sorguCalistir(kodKontrol.text);

        if (mounted) {
          setState(() {
            cikti = sonuc;
          });
        }
      } catch (e) {
        if (mounted) {
          setState(() {
            cikti = 'SQL hatası: $e';
          });
        }
      } finally {
        if (mounted) {
          setState(() {
            calisiyor = false;
          });
        }
      }

      return;
    }

    // HTML ve CSS
    if (seciliDil == 'HTML & CSS') {
      setState(() {
        calisiyor = true;
        cikti = 'Önizleme hazırlanıyor...';
      });

      try {
        await htmlOnizlemeCalistir();
      } finally {
        if (mounted) {
          setState(() {
            calisiyor = false;
          });
        }
      }

      return;
    }

    // Supabase anahtar kontrolü
    if (supabasePublishableKey ==
        'BURAYA_MEVCUT_SB_PUBLISHABLE_ANAHTARINI_YAZ') {
      setState(() {
        cikti = 'Supabase Publishable Key henüz eklenmedi.';
      });
      return;
    }

    // Diğer programlama dilleri
    setState(() {
      calisiyor = true;
      cikti = 'Kodun çalıştırılıyor...';
    });

    try {
      final response = await http
          .post(
            Uri.parse(supabaseUrl),
            headers: {
              'Content-Type': 'application/json',
              'apikey': supabasePublishableKey,
              'Authorization': 'Bearer $supabasePublishableKey',
            },
            body: jsonEncode({
              'language': seciliDil,
              'sourceCode': kodKontrol.text,
              'stdin': '',
            }),
          )
          .timeout(const Duration(seconds: 35));

      final String responseText =
          utf8.decode(response.bodyBytes);

      Map<String, dynamic> sonuc = {};

      try {
        final decoded = jsonDecode(responseText);
        if (decoded is Map<String, dynamic>) {
          sonuc = decoded;
        }
      } catch (_) {}

      if (response.statusCode == 200) {
        final bool basarili = sonuc['success'] == true;

        setState(() {
          cikti = sonuc['output']?.toString() ??
              (basarili
                  ? 'Kod başarıyla çalıştı.'
                  : 'Kod çalıştırılırken hata oluştu.');
        });
      } else if (response.statusCode == 401) {
        setState(() {
          cikti =
              '401 Yetkilendirme hatası. Publishable Key değerini kontrol et.';
        });
      } else {
        setState(() {
          cikti = sonuc['error']?.toString() ??
              'Sunucu hatası: ${response.statusCode}\n$responseText';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          cikti = 'Bağlantı hatası: $e';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          calisiyor = false;
        });
      }
    }
  }

  @override
  void dispose() {
    kodKontrol.dispose();
    gorevKontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B1426),
      appBar: AppBar(
        title: const Text('Kodlama Alanı'),
        backgroundColor: const Color(0xFF101D35),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text(
              'Programlama Dili',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            DropdownButtonFormField<String>(
              value: seciliDil,
              dropdownColor: const Color(0xFF1B2B45),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFF1B2B45),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: diller.map((dil) {
                return DropdownMenuItem(
                  value: dil,
                  child: Text(dil),
                );
              }).toList(),
              onChanged: calisiyor
                  ? null
                  : (yeniDil) {
                      if (yeniDil != null) {
                        setState(() {
                          seciliDil = yeniDil;
                          kodKontrol.clear();
                          cikti =
                              'Kodunun çıktısı burada görünecek.';
                          onizlemeHazir = false;
                        });
                      }
                    },
            ),

            const SizedBox(height: 24),

            const Text(
              'Görevin',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: gorevKontrol,
              style: const TextStyle(color: Colors.white),
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'Yapmak istediğin görevi yaz...',
                hintStyle:
                    const TextStyle(color: Colors.white54),
                filled: true,
                fillColor: const Color(0xFF1B2B45),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Kodunu Yaz',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            TextField(
              controller: kodKontrol,
              style: const TextStyle(
                color: Color(0xFF8DBCE8),
                fontFamily: 'monospace',
                fontSize: 14,
              ),
              maxLines: 12,
              minLines: 12,
              decoration: InputDecoration(
                hintText: 'Kodlarını buraya yaz...',
                hintStyle:
                    const TextStyle(color: Colors.white38),
                filled: true,
                fillColor: const Color(0xFF07101E),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: calisiyor ? null : kodCalistir,
                    icon: calisiyor
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.play_arrow),
                    label: Text(
                      calisiyor ? 'Çalışıyor...' : 'Çalıştır',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF397BB5),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(14),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: calisiyor
                        ? null
                        : () {
                            setState(() {
                              if (kodKontrol.text.trim().isEmpty) {
                                cikti = 'Önce kodunu yazmalısın.';
                              } else {
                                cikti =
                                    'Kodun kontrol edilmeye hazır.';
                              }
                            });
                          },
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Kontrol Et'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B2B45),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.all(14),
                    ),
                  ),
                ),
              ],
            ),

            // HTML/CSS seçildiğinde canlı önizleme alanı görünür.
            if (seciliDil == 'HTML & CSS') ...[
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1B2B45),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.language,
                          color: Color(0xFF8DBCE8),
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Canlı Önizleme',
                          style: TextStyle(
                            color: Color(0xFF8DBCE8),
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 350,
                      width: double.infinity,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: onizlemeHazir
                          ? WebViewWidget(
                              controller: _webViewController,
                            )
                          : const Center(
                              child: Text(
                                'HTML/CSS kodunu yazıp Çalıştır butonuna bas.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1B2B45),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Çıktı',
                    style: TextStyle(
                      color: Color(0xFF8DBCE8),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SelectableText(
                    cikti,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
