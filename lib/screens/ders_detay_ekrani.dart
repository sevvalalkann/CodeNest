
import 'package:flutter/material.dart';
import '../models/ders.dart';
import 'konu_detay_ekrani.dart';

class DersDetayEkrani extends StatelessWidget {
  final Ders ders;

  const DersDetayEkrani({
    super.key,
    required this.ders,
  });

  static const Color arkaPlan = Color(0xFF0B1426);
  static const Color kartRengi = Color(0xFF1B2B45);
  static const Color acikMavi = Color(0xFF8DBCE8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: arkaPlan,
      appBar: AppBar(
        backgroundColor: arkaPlan,
        foregroundColor: Colors.white,
        title: Text(ders.ad),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            ders.aciklama,
            style: const TextStyle(
              color: acikMavi,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'Ders Konuları',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          ...List.generate(ders.konular.length, (index) {
            final konu = ders.konular[index];

            return Card(
              color: kartRengi,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                onTap: () {
 Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => KonuDetayEkrani(
      konu: konu,
      konuNo: index + 1,
      dersAdi: ders.ad,
      konuId: '${ders.ad}_$index',
    ),
  ),
);
},
                leading: CircleAvatar(
                  backgroundColor: acikMavi,
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: arkaPlan,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                title: Text(
                  konu.baslik,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                  color: acikMavi,
                  size: 16,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
