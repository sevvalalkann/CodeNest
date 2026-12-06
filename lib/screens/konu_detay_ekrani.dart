
import 'package:flutter/material.dart';
import '../models/ders.dart';
import '../services/ilerleme_servisi.dart';

class KonuDetayEkrani extends StatefulWidget {
  final Konu konu;
  final int konuNo;
  final String dersAdi;
  final String konuId;

  const KonuDetayEkrani({
    super.key,
    required this.konu,
    required this.konuNo,
    required this.dersAdi,
    required this.konuId,
  });

  @override
  State<KonuDetayEkrani> createState() => _KonuDetayEkraniState();
}

class _KonuDetayEkraniState extends State<KonuDetayEkrani> {
  bool konuTamamlandi = false;
bool ilerlemeYukleniyor = true;

@override
void initState() {
  super.initState();
  _ilerlemeyiYukle();
}

Future<void> _ilerlemeyiYukle() async {
  final durum = await IlerlemeServisi.tamamlandiMi(widget.konuId);

  if (!mounted) return;

  setState(() {
    konuTamamlandi = durum;
    ilerlemeYukleniyor = false;
  });
}

Future<void> _tamamlanmaDurumunuDegistir() async {
  final yeniDurum = !konuTamamlandi;

  await IlerlemeServisi.durumDegistir(widget.konuId, yeniDurum);

  if (!mounted) return;

  setState(() {
    konuTamamlandi = yeniDurum;
  });
}
  static const Color arkaPlan = Color(0xFF0B1426);
  static const Color kartRengi = Color(0xFF1B2B45);
  static const Color acikMavi = Color(0xFF8DBCE8);
  static const Color ikincilYazi = Color(0xFFB7C7DC);

  Konu get konu => widget.konu;
  int get konuNo => widget.konuNo;

  int soruIndex = 0;
  int? seciliCevap;
  int dogruSayisi = 0;
  bool cevaplandi = false;
  bool testTamamlandi = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: arkaPlan,
      appBar: AppBar(
        backgroundColor: arkaPlan,
        foregroundColor: Colors.white,
        title: Text('Konu $konuNo'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            konu.baslik,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          _bolumBasligi(Icons.menu_book, 'Konu Anlatımı'),
          _kart(
            child: Text(
              konu.anlatim,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                height: 1.7,
              ),
            ),
          ),

          const SizedBox(height: 24),

          _bolumBasligi(Icons.code, 'Örnek Kodlar'),
          ...konu.ornekKodlar.map((ornek) {
            return _kart(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ornek.baslik,
                    style: const TextStyle(
                      color: acikMavi,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    ornek.aciklama,
                    style: const TextStyle(
                      color: ikincilYazi,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: arkaPlan,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SelectableText(
                      ornek.kod,
                      style: const TextStyle(
                        color: Color(0xFF9ED6A5),
                        fontFamily: 'monospace',
                        fontSize: 13,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Beklenen Çıktı',
                    style: TextStyle(
                      color: acikMavi,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    ornek.cikti,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 24),

          _bolumBasligi(Icons.edit_note, 'Alıştırmalar'),
          _kart(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(
                konu.alistirmalar.length,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(
                    '${index + 1}. ${konu.alistirmalar[index]}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          _bolumBasligi(Icons.terminal, 'Kodlama Görevi'),
          Text('Görev sayısı: ${konu.kodlamaGorevleri.length}'),

          ...konu.kodlamaGorevleri.map((gorev) {
            return _kart(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gorev.baslik,
                    style: const TextStyle(
                      color: acikMavi,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    gorev.gorev,
                    style: const TextStyle(
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Kodunu Buraya Yaz',
                    style: TextStyle(
                      color: acikMavi,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _kodEditoru(gorev.baslangicKodu),
                  const SizedBox(height: 12),
                  Text(
                    'İpucu: ${gorev.ipucu}',
                    style: const TextStyle(
                      color: ikincilYazi,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Beklenen Çıktı',
                    style: TextStyle(
                      color: acikMavi,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    gorev.beklenenCikti,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'monospace',
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 24),

          _testBolumu(),
                    const SizedBox(height: 24),

          ElevatedButton.icon(
            onPressed: ilerlemeYukleniyor
                ? null
                : _tamamlanmaDurumunuDegistir,
            icon: Icon(
              konuTamamlandi
                  ? Icons.check_circle
                  : Icons.check_circle_outline,
            ),
            label: Text(
              ilerlemeYukleniyor
                  ? 'Yükleniyor...'
                  : konuTamamlandi
                      ? 'Tamamlandı'
                      : 'Konuyu Tamamladım',
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: konuTamamlandi
                  ? Colors.green
                  : const Color(0xFF397BB5),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.all(16),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bolumBasligi(IconData ikon, String baslik) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(ikon, color: acikMavi, size: 22),
          const SizedBox(width: 9),
          Text(
            baslik,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _kart({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kartRengi,
        borderRadius: BorderRadius.circular(14),
      ),
      child: child,
    );
  }

  Widget _kodEditoru(String baslangicKodu) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: arkaPlan,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: TextEditingController(text: baslangicKodu),
        maxLines: 10,
        style: const TextStyle(
          color: Color(0xFF9ED6A5),
          fontFamily: 'monospace',
          fontSize: 13,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: 'Kodunu buraya yaz...',
          hintStyle: TextStyle(color: ikincilYazi),
        ),
      ),
    );
  }

  Widget _testBolumu() {
    if (konu.sorular.isEmpty) {
      return const SizedBox.shrink();
    }

   if (testTamamlandi) {
  final yanlisSayisi = konu.sorular.length - dogruSayisi;

  return Column(
    children: [
      _bolumBasligi(Icons.quiz, 'Test Sonucu'),
      _kart(
        child: Column(
          children: [
            const Text(
              'Test tamamlandı!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${konu.sorular.length} sorudan $dogruSayisi doğru yaptın.',
              style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$yanlisSayisi yanlış yaptın.',
              style: const TextStyle(
                color: Colors.orangeAccent,
                fontSize: 17,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  soruIndex = 0;
                  seciliCevap = null;
                  dogruSayisi = 0;
                  cevaplandi = false;
                  testTamamlandi = false;
                });
              },
              child: const Text('Tekrar Çöz'),
            ),
          ],
        ),
      ),
    ],
  );
}

    final soru = konu.sorular[soruIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _bolumBasligi(Icons.quiz, 'Konu Testi'),
        _kart(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Soru ${soruIndex + 1} / ${konu.sorular.length}',
                style: const TextStyle(
                  color: acikMavi,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                soru.soruMetni,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(
                soru.secenekler.length,
                (index) => RadioListTile<int>(
                  value: index,
                  groupValue: seciliCevap,
                  activeColor: acikMavi,
                  title: Text(
                    soru.secenekler[index],
                    style: const TextStyle(color: Colors.white),
                  ),
                  onChanged: cevaplandi
                      ? null
                      : (value) {
                          setState(() {
                            seciliCevap = value;
                          });
                        },
                ),
              ),
              if (cevaplandi) ...[
                const SizedBox(height: 10),
                Text(
                  seciliCevap == soru.dogruCevap
                      ? 'Doğru cevap!'
                      : 'Yanlış cevap. Doğru seçenek: ${String.fromCharCode(65 + soru.dogruCevap)}',
                  style: TextStyle(
                    color: seciliCevap == soru.dogruCevap
                        ? Colors.greenAccent
                        : Colors.orangeAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  soru.aciklama,
                  style: const TextStyle(
                    color: ikincilYazi,
                    height: 1.5,
                  ),
                ),
              ],
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: seciliCevap == null
                      ? null
                      : () {
                          setState(() {
                            if (!cevaplandi) {
                              cevaplandi = true;
                              if (seciliCevap == soru.dogruCevap) {
                                dogruSayisi++;
                              }
                            } else if (soruIndex <
                                konu.sorular.length - 1) {
                              soruIndex++;
                              seciliCevap = null;
                              cevaplandi = false;
                            } else {
                              testTamamlandi = true;
                            }
                          });
                        },
                  child: Text(
                    !cevaplandi
                        ? 'Cevabı Kontrol Et'
                        : soruIndex == konu.sorular.length - 1
                            ? 'Sonucu Gör'
                            : 'Sonraki Soru',
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
