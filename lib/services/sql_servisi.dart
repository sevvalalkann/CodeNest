
import 'package:sqflite/sqflite.dart';

class SqlServisi {
  static Database? _veritabani;

  static Future<Database> get veritabani async {
    if (_veritabani != null) {
      return _veritabani!;
    }

    _veritabani = await openDatabase(
      inMemoryDatabasePath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE ogrenci (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            ad TEXT NOT NULL,
            soyad TEXT NOT NULL,
            bolum TEXT
          )
        ''');

        await db.insert('ogrenci', {
          'ad': 'Ali',
          'soyad': 'Yılmaz',
          'bolum': 'Bilgisayar',
        });

        await db.insert('ogrenci', {
          'ad': 'Ayşe',
          'soyad': 'Demir',
          'bolum': 'Yazılım',
        });
      },
    );

    return _veritabani!;
  }

  static Future<String> sorguCalistir(String sorgu) async {
    try {
      final db = await veritabani;
      final temizSorgu = sorgu.trim();

      if (temizSorgu.isEmpty) {
        return 'Lütfen bir SQL sorgusu yaz.';
      }

      final ilkKelime = temizSorgu
          .split(RegExp(r'\s+'))
          .first
          .toUpperCase();

      if ([
        'SELECT',
        'PRAGMA',
        'EXPLAIN',
      ].contains(ilkKelime)) {
        final sonuc = await db.rawQuery(temizSorgu);

        if (sonuc.isEmpty) {
          return 'Sorgu başarılı. Sonuç bulunamadı.';
        }

        return sonuc.map((satir) {
          return satir.entries
              .map((e) => '${e.key}: ${e.value}')
              .join(' | ');
        }).join('\n');
      }

      await db.execute(temizSorgu);

      return 'SQL sorgusu başarıyla çalıştırıldı!';
    } catch (e) {
      return 'SQL Hatası: $e';
    }
  }
}
