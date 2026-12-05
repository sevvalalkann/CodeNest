import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const QuarlLab());
}

// --------------------------------------------------
// RENKLER
// --------------------------------------------------

const mor = Color(0xFF9B87FF);
const arkaPlan = Color(0xFF101225);
const kartRengi = Color(0xFF1D2038);
const acikYazi = Color(0xFFE8E7F2);

// --------------------------------------------------
// VERİ MODELLERİ
// --------------------------------------------------

class Soru {
  final String soru;
  final List<String> secenekler;
  final int dogruCevap;
  final String aciklama;

  const Soru({
    required this.soru,
    required this.secenekler,
    required this.dogruCevap,
    required this.aciklama,
  });
}

class Konu {
  final String baslik;
  final String anlatim;
  final String kod;
  final List<String> kodAciklamalari;
  final String alistirma;
  final String alistirmaCevabi;
  final List<Soru> sorular;

  const Konu({
    required this.baslik,
    required this.anlatim,
    required this.kod,
    required this.kodAciklamalari,
    required this.alistirma,
    required this.alistirmaCevabi,
    required this.sorular,
  });
}

class Ders {
  final String ad;
  final String aciklama;
  final IconData ikon;
  final List<Konu> konular;

  const Ders({
    required this.ad,
    required this.aciklama,
    required this.ikon,
    required this.konular,
  });
}

// --------------------------------------------------
// SORU OLUŞTURMA YARDIMCISI
// --------------------------------------------------

Soru soru(
  String metin,
  List<String> secenekler,
  int cevap,
  String aciklama,
) {
  return Soru(
    soru: metin,
    secenekler: secenekler,
    dogruCevap: cevap,
    aciklama: aciklama,
  );
}

// --------------------------------------------------
// DERS İÇERİKLERİ
// --------------------------------------------------

final List<Ders> dersler = [

  // ================= SQL =================

  Ders(
    ad: 'SQL',
    aciklama: 'Veritabanı ve sorgulama dili',
    ikon: Icons.storage,
    konular: [
      Konu(
        baslik: 'SQL\'e Giriş',
        anlatim: '''
SQL, ilişkisel veritabanlarında bulunan verileri yönetmek için kullanılan bir dildir.

SQL ile:
• Veri ekleyebiliriz.
• Verileri listeleyebiliriz.
• Verileri güncelleyebiliriz.
• Verileri silebiliriz.
• Tablolar oluşturabiliriz.

Veritabanı, bilgilerin düzenli şekilde saklandığı yapıdır.

Tablo ise verilerin satır ve sütunlar hâlinde tutulduğu yapıdır.
''',
        kod: '''
CREATE TABLE Ogrenci (
    ID INT,
    Ad VARCHAR(50),
    Yas INT
);

INSERT INTO Ogrenci
VALUES (1, 'Ayşe', 20);

SELECT * FROM Ogrenci;
''',
        kodAciklamalari: [
          'CREATE TABLE: Yeni tablo oluşturur.',
          'Ogrenci: Tablo adıdır.',
          'ID INT: Sayısal bir alan oluşturur.',
          'Ad VARCHAR(50): En fazla 50 karakterlik metin tutar.',
          'INSERT INTO: Tabloya veri ekler.',
          'VALUES: Eklenecek değerleri belirtir.',
          'SELECT: Verileri sorgular.',
          '*: Tüm sütunları seçer.',
        ],
        alistirma: 'Ogrenci tablosundaki bütün kayıtları listeleyen sorguyu yaz.',
        alistirmaCevabi: 'SELECT * FROM Ogrenci;',
        sorular: [
          soru('SQL ne için kullanılır?', [
            'Resim çizmek',
            'Veritabanı yönetmek',
            'Video düzenlemek',
            'İşletim sistemi kurmak',
          ], 1, 'SQL, veritabanlarındaki verileri yönetmek ve sorgulamak için kullanılır.'),

          soru('Tablodaki bütün sütunları seçmek için hangi sembol kullanılır?', [
            '#', '*', '&', '@',
          ], 1, '* sembolü bütün sütunları seçer.'),

          soru('Yeni tablo oluşturmak için hangi komut kullanılır?', [
            'CREATE TABLE', 'DELETE', 'UPDATE', 'SELECT',
          ], 0, 'CREATE TABLE yeni bir tablo oluşturur.'),

          soru('Veri eklemek için hangi komut kullanılır?', [
            'SELECT', 'INSERT INTO', 'DROP', 'ORDER BY',
          ], 1, 'INSERT INTO tabloya yeni kayıt ekler.'),

          soru('SELECT * FROM Ogrenci sorgusu ne yapar?', [
            'Tabloyu siler',
            'Tabloyu günceller',
            'Tablodaki bütün verileri listeler',
            'Yeni tablo oluşturur',
          ], 2, 'SELECT * FROM Ogrenci tablodaki tüm sütunları ve kayıtları getirir.'),
        ],
      ),

      Konu(
        baslik: 'WHERE ile Filtreleme',
        anlatim: '''
WHERE, sorgularda belirli koşullara uyan kayıtları seçmek için kullanılır.

Örneğin yalnızca yaşı 20 olan öğrencileri listeleyebiliriz.

Karşılaştırma operatörleri:
= eşittir
> büyüktür
< küçüktür
>= büyük veya eşittir
<= küçük veya eşittir
<> eşit değildir
''',
        kod: '''
SELECT *
FROM Ogrenci
WHERE Yas > 18;
''',
        kodAciklamalari: [
          'SELECT *: Bütün sütunları seçer.',
          'FROM Ogrenci: Ogrenci tablosunu kullanır.',
          'WHERE: Koşul belirler.',
          'Yas > 18: Yaşı 18’den büyük kayıtları getirir.',
        ],
        alistirma: 'Yaşı 20 olan öğrencileri listeleyen sorguyu yaz.',
        alistirmaCevabi: 'SELECT * FROM Ogrenci WHERE Yas = 20;',
        sorular: [
          soru('WHERE ne işe yarar?', [
            'Tablo oluşturur',
            'Verileri filtreler',
            'Verileri siler',
            'Sütun ekler',
          ], 1, 'WHERE belirli koşullara uyan kayıtları getirir.'),

          soru('Yaşı 18’den büyük öğrenciler nasıl seçilir?', [
            'WHERE Yas < 18',
            'WHERE Yas = 18',
            'WHERE Yas > 18',
            'WHERE Yas <> 18',
          ], 2, 'Büyüktür operatörü > şeklindedir.'),

          soru('Eşit değildir operatörü hangisidir?', [
            '=', '<>', '>', '<',
          ], 1, 'SQL’de eşit değildir operatörü <> şeklinde kullanılır.'),

          soru('WHERE Yas = 20 koşulu ne anlama gelir?', [
            'Yaşı 20’den küçük',
            'Yaşı 20’den büyük',
            'Yaşı 20 olan',
            'Yaşı bilinmeyen',
          ], 2, 'Eşittir operatörü yalnızca yaşı 20 olan kayıtları seçer.'),

          soru('Aşağıdaki sorguda hangi tablo kullanılır? SELECT * FROM Ogrenci WHERE Yas > 18;', [
            'Ders',
            'Ogrenci',
            'Kitap',
            'Öğretmen',
          ], 1, 'FROM ifadesinden sonra tablo adı yazılır.'),
        ],
      ),
            Konu(
        baslik: 'INSERT INTO ile Veri Ekleme',
        anlatim: '''
INSERT INTO komutu tabloya yeni kayıt eklemek için kullanılır.

Belirli sütunlara veri ekleyebiliriz.
VALUES ile eklenecek değerleri belirtiriz.
''',
        kod: '''
INSERT INTO Ogrenci (ID, Ad, Yas)
VALUES (2, 'Mehmet', 21);
''',
        kodAciklamalari: [
          'INSERT INTO: Tabloya veri ekler.',
          'Ogrenci: Veri eklenecek tablodur.',
          '(ID, Ad, Yas): Veri eklenecek sütunlardır.',
          'VALUES: Eklenecek değerleri belirtir.',
          '(2, Mehmet, 21): Yeni öğrenci kaydıdır.',
        ],
        alistirma: 'ID değeri 3, adı Zeynep ve yaşı 19 olan öğrenciyi ekle.',
        alistirmaCevabi: "INSERT INTO Ogrenci (ID, Ad, Yas) VALUES (3, 'Zeynep', 19);",
        sorular: [
          soru('INSERT INTO ne işe yarar?', [
            'Veri ekler', 'Veri siler', 'Tablo siler', 'Veri sıralar',
          ], 0, 'INSERT INTO tabloya yeni kayıt ekler.'),
          soru('VALUES neyi belirtir?', [
            'Tablo adını', 'Eklenecek değerleri', 'Sütun türlerini', 'Koşulları',
          ], 1, 'VALUES eklenecek değerleri belirtir.'),
        ],
      ),

      Konu(
        baslik: 'UPDATE ile Veri Güncelleme',
        anlatim: '''
UPDATE mevcut kayıtları değiştirmek için kullanılır.

SET ile değiştirilecek sütun ve yeni değer belirtilir.
WHERE ile hangi kaydın değişeceği seçilir.
''',
        kod: '''
UPDATE Ogrenci
SET Yas = 22
WHERE ID = 1;
''',
        kodAciklamalari: [
          'UPDATE: Kayıtları günceller.',
          'SET: Yeni değeri belirler.',
          'Yas = 22: Yaşı 22 yapar.',
          'WHERE ID = 1: Yalnızca ID değeri 1 olan kaydı seçer.',
        ],
        alistirma: 'ID değeri 2 olan öğrencinin yaşını 23 yap.',
        alistirmaCevabi: 'UPDATE Ogrenci SET Yas = 23 WHERE ID = 2;',
        sorular: [
          soru('UPDATE ne işe yarar?', [
            'Tablo oluşturur', 'Veri günceller', 'Veri listeler', 'Veri ekler',
          ], 1, 'UPDATE mevcut kayıtları değiştirir.'),
          soru('SET ne için kullanılır?', [
            'Yeni değeri belirlemek', 'Tablo silmek', 'Veri sıralamak', 'Tablo oluşturmak',
          ], 0, 'SET değiştirilecek sütunun yeni değerini belirtir.'),
        ],
      ),

      Konu(
        baslik: 'DELETE ile Veri Silme',
        anlatim: '''
DELETE tablodaki kayıtları silmek için kullanılır.

WHERE ile belirli kayıtları silebiliriz.
WHERE kullanılmazsa tablodaki bütün kayıtlar silinir.
''',
        kod: '''
DELETE FROM Ogrenci
WHERE ID = 2;
''',
        kodAciklamalari: [
          'DELETE FROM: Kayıt siler.',
          'Ogrenci: İşlem yapılacak tablodur.',
          'WHERE: Silinecek kaydı belirler.',
          'ID = 2: ID değeri 2 olan kaydı seçer.',
        ],
        alistirma: 'ID değeri 3 olan öğrenciyi sil.',
        alistirmaCevabi: 'DELETE FROM Ogrenci WHERE ID = 3;',
        sorular: [
          soru('DELETE ne işe yarar?', [
            'Veri siler', 'Veri ekler', 'Veri sıralar', 'Tablo oluşturur',
          ], 0, 'DELETE tablodaki kayıtları siler.'),
          soru('DELETE komutunda WHERE kullanılmazsa ne olur?', [
            'Hiçbir şey olmaz', 'Bütün kayıtlar silinir', 'Yeni tablo oluşur', 'Sadece ilk kayıt silinir',
          ], 1, 'WHERE olmadan DELETE tablodaki bütün kayıtları siler.'),
        ],
      ),

      Konu(
        baslik: 'ORDER BY ile Sıralama',
        anlatim: '''
ORDER BY sorgu sonuçlarını sıralamak için kullanılır.

ASC küçükten büyüğe sıralar.
DESC büyükten küçüğe sıralar.

Varsayılan sıralama ASC şeklindedir.
''',
        kod: '''
SELECT *
FROM Ogrenci
ORDER BY Yas ASC;
''',
        kodAciklamalari: [
          'SELECT *: Bütün sütunları seçer.',
          'FROM Ogrenci: Ogrenci tablosunu kullanır.',
          'ORDER BY: Sonuçları sıralar.',
          'Yas: Yaş sütununa göre sıralar.',
          'ASC: Küçükten büyüğe sıralar.',
        ],
        alistirma: 'Öğrencileri yaşlarına göre büyükten küçüğe sırala.',
        alistirmaCevabi: 'SELECT * FROM Ogrenci ORDER BY Yas DESC;',
        sorular: [
          soru('ORDER BY ne işe yarar?', [
            'Veri siler', 'Veri sıralar', 'Veri ekler', 'Tablo oluşturur',
          ], 1, 'ORDER BY sorgu sonuçlarını sıralar.'),
          soru('DESC ne anlama gelir?', [
            'Artan sıralama', 'Azalan sıralama', 'Veri silme', 'Veri ekleme',
          ], 1, 'DESC büyükten küçüğe sıralar.'),
        ],
      ),

      Konu(
        baslik: 'AND, OR ve NOT Operatörleri',
        anlatim: '''
AND, OR ve NOT koşulları birleştirmek veya tersine çevirmek için kullanılır.

AND: İki koşul da doğru olmalıdır.
OR: Koşullardan en az biri doğru olmalıdır.
NOT: Koşulu tersine çevirir.
''',
        kod: '''
SELECT *
FROM Ogrenci
WHERE Yas > 18 AND Yas < 25;
''',
        kodAciklamalari: [
          'SELECT *: Bütün sütunları seçer.',
          'WHERE: Koşul belirtir.',
          'Yas > 18: Yaş 18’den büyük olmalıdır.',
          'AND: İki koşulun da doğru olmasını ister.',
          'Yas < 25: Yaş 25’ten küçük olmalıdır.',
        ],
        alistirma: 'Yaşı 18’den büyük VE ID değeri 2 olan öğrencileri listele.',
        alistirmaCevabi: 'SELECT * FROM Ogrenci WHERE Yas > 18 AND ID = 2;',
        sorular: [
          soru('AND ne anlama gelir?', [
            'Veya', 'Ve', 'Değil', 'Eşittir',
          ], 1, 'AND iki koşulun da doğru olmasını ister.'),
          soru('OR ne işe yarar?', [
            'Koşullardan en az birinin doğru olmasını ister.',
            'Bütün kayıtları siler.',
            'Tablo oluşturur.',
            'Verileri sıralar.',
          ], 0, 'OR koşullardan en az biri doğruysa sonuç getirir.'),
        ],
      ),
            Konu(
        baslik: 'GROUP BY ile Gruplandırma',
        anlatim: '''
GROUP BY, aynı değerlere sahip kayıtları gruplandırmak için kullanılır.

Örneğin öğrencileri yaşlarına göre gruplayabiliriz.

Genellikle COUNT, SUM ve AVG gibi fonksiyonlarla birlikte kullanılır.
''',
        kod: '''
SELECT Yas, COUNT(*) AS OgrenciSayisi
FROM Ogrenci
GROUP BY Yas;
''',
        kodAciklamalari: [
          'SELECT Yas: Yaş sütununu seçer.',
          'COUNT(*): Her gruptaki kayıt sayısını hesaplar.',
          'AS OgrenciSayisi: Sonuç sütununa isim verir.',
          'FROM Ogrenci: Ogrenci tablosunu kullanır.',
          'GROUP BY Yas: Kayıtları yaşlarına göre gruplar.',
        ],
        alistirma: 'Öğrencileri yaşlarına göre gruplayan ve her yaş grubundaki öğrenci sayısını gösteren sorguyu yaz.',
        alistirmaCevabi: 'SELECT Yas, COUNT(*) FROM Ogrenci GROUP BY Yas;',
        sorular: [
          soru('GROUP BY ne işe yarar?', [
            'Kayıtları gruplandırır',
            'Tabloyu siler',
            'Veri ekler',
            'Sütun oluşturur',
          ], 0, 'GROUP BY aynı değerlere sahip kayıtları gruplar.'),
          soru('GROUP BY genellikle hangi fonksiyonlarla kullanılır?', [
            'COUNT ve AVG',
            'DELETE ve DROP',
            'INSERT ve UPDATE',
            'CREATE ve ALTER',
          ], 0, 'COUNT ve AVG gibi fonksiyonlar gruplarla birlikte kullanılabilir.'),
        ],
      ),

      Konu(
        baslik: 'HAVING ile Grup Filtreleme',
        anlatim: '''
HAVING, GROUP BY ile oluşturulan gruplara koşul uygulamak için kullanılır.

WHERE kayıtları gruplandırmadan önce filtreler.
HAVING ise gruplandırmadan sonra grupları filtreler.
''',
        kod: '''
SELECT Yas, COUNT(*) AS Sayisi
FROM Ogrenci
GROUP BY Yas
HAVING COUNT(*) > 1;
''',
        kodAciklamalari: [
          'SELECT Yas: Yaş bilgisini seçer.',
          'COUNT(*): Her gruptaki kayıt sayısını bulur.',
          'GROUP BY Yas: Yaşa göre gruplandırır.',
          'HAVING COUNT(*) > 1: Birden fazla öğrencisi olan yaş gruplarını getirir.',
        ],
        alistirma: 'Öğrenci sayısı 2’den fazla olan yaş gruplarını listele.',
        alistirmaCevabi: 'SELECT Yas, COUNT(*) FROM Ogrenci GROUP BY Yas HAVING COUNT(*) > 2;',
        sorular: [
          soru('HAVING ne için kullanılır?', [
            'Grupları filtrelemek',
            'Tablo oluşturmak',
            'Veri eklemek',
            'Kayıt silmek',
          ], 0, 'HAVING gruplandırılmış sonuçlara koşul uygular.'),
          soru('WHERE ile HAVING arasındaki fark nedir?', [
            'İkisi tamamen aynıdır.',
            'WHERE kayıtları, HAVING grupları filtreler.',
            'HAVING tablo oluşturur.',
            'WHERE sadece silme işleminde kullanılır.',
          ], 1, 'WHERE gruplandırmadan önce, HAVING gruplandırmadan sonra filtreleme yapar.'),
        ],
      ),

      Konu(
        baslik: 'SQL Toplama Fonksiyonları',
        anlatim: '''
SQL'de veriler üzerinde hesaplama yapmak için toplama fonksiyonları kullanılır.

COUNT(): Kayıt sayısını bulur.
SUM(): Sayısal değerleri toplar.
AVG(): Ortalama hesaplar.
MIN(): En küçük değeri bulur.
MAX(): En büyük değeri bulur.
''',
        kod: '''
SELECT
    COUNT(*) AS OgrenciSayisi,
    AVG(Yas) AS OrtalamaYas,
    MIN(Yas) AS EnKucukYas,
    MAX(Yas) AS EnBuyukYas,
    SUM(Yas) AS YaslarinToplami
FROM Ogrenci;
''',
        kodAciklamalari: [
          'COUNT(*): Toplam kayıt sayısını bulur.',
          'AVG(Yas): Yaşların ortalamasını hesaplar.',
          'MIN(Yas): En küçük yaşı bulur.',
          'MAX(Yas): En büyük yaşı bulur.',
          'SUM(Yas): Yaş değerlerini toplar.',
          'AS: Sonuç sütununa takma ad verir.',
        ],
        alistirma: 'Öğrencilerin yaş ortalamasını hesaplayan sorguyu yaz.',
        alistirmaCevabi: 'SELECT AVG(Yas) FROM Ogrenci;',
        sorular: [
          soru('COUNT() ne işe yarar?', [
            'Toplama yapar',
            'Kayıt sayısını bulur',
            'Ortalama bulur',
            'En küçük değeri bulur',
          ], 1, 'COUNT kayıt sayısını hesaplar.'),
          soru('Ortalama hesaplamak için hangisi kullanılır?', [
            'SUM()', 'MAX()', 'AVG()', 'MIN()',
          ], 2, 'AVG ortalama hesaplar.'),
          soru('En büyük değeri hangi fonksiyon bulur?', [
            'MIN()', 'MAX()', 'COUNT()', 'AVG()',
          ], 1, 'MAX en büyük değeri döndürür.'),
        ],
      ),

      Konu(
        baslik: 'JOIN ile Tabloları Birleştirme',
        anlatim: '''
JOIN, ilişkili iki veya daha fazla tablodaki verileri birleştirmek için kullanılır.

Örneğin Ogrenci ve Bolum tablolarındaki bilgileri birlikte görüntüleyebiliriz.

INNER JOIN: Eşleşen kayıtları getirir.
LEFT JOIN: Sol tablodaki bütün kayıtları ve eşleşen sağ tablo kayıtlarını getirir.
RIGHT JOIN: Sağ tablodaki bütün kayıtları ve eşleşen sol tablo kayıtlarını getirir.
FULL OUTER JOIN: Her iki tablodaki bütün kayıtları eşleşme durumuna göre getirir.
''',
        kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
INNER JOIN Bolum
ON Ogrenci.BolumID = Bolum.ID;
''',
        kodAciklamalari: [
          'SELECT: Gösterilecek sütunları seçer.',
          'Ogrenci.Ad: Öğrenci tablosundaki ad bilgisidir.',
          'Bolum.BolumAdi: Bölüm tablosundaki bölüm adıdır.',
          'INNER JOIN: Eşleşen kayıtları birleştirir.',
          'ON: Tabloların hangi alan üzerinden eşleşeceğini belirtir.',
          'Ogrenci.BolumID = Bolum.ID: İki tablodaki ilişkiyi kurar.',
        ],
        alistirma: 'Ogrenci ve Bolum tablolarını BolumID ve ID alanları üzerinden INNER JOIN ile birleştir.',
        alistirmaCevabi: 'SELECT * FROM Ogrenci INNER JOIN Bolum ON Ogrenci.BolumID = Bolum.ID;',
        sorular: [
          soru('JOIN ne işe yarar?', [
            'Tabloları birleştirir',
            'Tabloyu siler',
            'Veri günceller',
            'Veri sıralar',
          ], 0, 'JOIN ilişkili tablolardaki verileri birleştirir.'),
          soru('INNER JOIN hangi kayıtları getirir?', [
            'Sadece sol tabloyu',
            'Eşleşen kayıtları',
            'Bütün kayıtları koşulsuz',
            'Hiçbir kaydı',
          ], 1, 'INNER JOIN iki tabloda eşleşen kayıtları getirir.'),
        ],
      ),

      Konu(
        baslik: 'Alt Sorgular (Subqueries)',
        anlatim: '''
Alt sorgu, başka bir SQL sorgusunun içerisinde çalışan sorgudur.

Bir sorgunun sonucunu başka bir sorguda kullanmamızı sağlar.

Alt sorgular genellikle WHERE, FROM ve SELECT bölümlerinde kullanılabilir.
''',
        kod: '''
SELECT *
FROM Ogrenci
WHERE Yas > (
    SELECT AVG(Yas)
    FROM Ogrenci
);
''',
        kodAciklamalari: [
          'SELECT *: Bütün sütunları seçer.',
          'FROM Ogrenci: Öğrenci tablosunu kullanır.',
          'WHERE Yas >: Yaşın belirli bir değerden büyük olmasını ister.',
          'SELECT AVG(Yas): Önce yaş ortalamasını hesaplar.',
          'Alt sorgu: Ortalama yaşın üzerindeki öğrencileri bulmak için kullanılır.',
        ],
        alistirma: 'Yaşı, öğrencilerin yaş ortalamasından küçük olan öğrencileri listele.',
        alistirmaCevabi: 'SELECT * FROM Ogrenci WHERE Yas < (SELECT AVG(Yas) FROM Ogrenci);',
        sorular: [
          soru('Subquery ne anlama gelir?', [
            'Alt sorgu',
            'Tablo silme',
            'Veri ekleme',
            'Sütun oluşturma',
          ], 0, 'Subquery başka bir sorgunun içinde çalışan sorgudur.'),
          soru('Alt sorgu hangi bölümde kullanılabilir?', [
            'Sadece DELETE bölümünde',
            'WHERE bölümünde',
            'Sadece CREATE bölümünde',
            'Hiçbir yerde',
          ], 1, 'Alt sorgular WHERE gibi bölümlerde kullanılabilir.'),
        ],
      ),
            Konu(
        baslik: 'PRIMARY KEY (Birincil Anahtar)',
        anlatim: '''
PRIMARY KEY, tablodaki her kaydı benzersiz şekilde tanımlar.

Bir tabloda her satırın farklı bir kimliği olmasını sağlar.

PRIMARY KEY:
• Tekrarlanan değer kabul etmez.
• NULL değer kabul etmez.
• Bir tabloda bir tane birincil anahtar tanımlanır.
''',
        kod: '''
CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Ad VARCHAR(50),
    Yas INT
);
''',
        kodAciklamalari: [
          'CREATE TABLE: Yeni tablo oluşturur.',
          'ID INT: Sayısal bir sütun oluşturur.',
          'PRIMARY KEY: ID sütununu birincil anahtar yapar.',
          'Her öğrencinin farklı bir ID değeri olmasını sağlar.',
        ],
        alistirma: 'ID sütununu PRIMARY KEY olarak tanımlayan Ogrenci tablosunu oluştur.',
        alistirmaCevabi: 'CREATE TABLE Ogrenci (ID INT PRIMARY KEY, Ad VARCHAR(50));',
        sorular: [
          soru('PRIMARY KEY ne işe yarar?', [
            'Kayıtları benzersiz tanımlar',
            'Tabloyu siler',
            'Verileri sıralar',
            'Ortalama hesaplar',
          ], 0, 'PRIMARY KEY her kaydı benzersiz şekilde tanımlar.'),
          soru('PRIMARY KEY NULL değer kabul eder mi?', [
            'Evet', 'Hayır', 'Bazen', 'Sadece metinlerde',
          ], 1, 'PRIMARY KEY NULL değer kabul etmez.'),
        ],
      ),

      Konu(
        baslik: 'FOREIGN KEY (Yabancı Anahtar)',
        anlatim: '''
FOREIGN KEY, iki tablo arasında ilişki kurmak için kullanılır.

Bir tablodaki sütunun başka bir tablonun PRIMARY KEY alanına bağlanmasını sağlar.

Örneğin bir öğrencinin hangi bölüme ait olduğunu tutabiliriz.
''',
        kod: '''
CREATE TABLE Bolum (
    ID INT PRIMARY KEY,
    BolumAdi VARCHAR(50)
);

CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Ad VARCHAR(50),
    BolumID INT,
    FOREIGN KEY (BolumID) REFERENCES Bolum(ID)
);
''',
        kodAciklamalari: [
          'Bolum: Bölüm bilgilerinin tutulduğu tablodur.',
          'ID INT PRIMARY KEY: Bölümün benzersiz kimliğidir.',
          'BolumID INT: Öğrencinin bölüm numarasını tutar.',
          'FOREIGN KEY: İki tablo arasında ilişki kurar.',
          'REFERENCES Bolum(ID): Bolum tablosundaki ID alanına bağlanır.',
        ],
        alistirma: 'Kitap tablosundaki YazarID sütununu Yazar tablosunun ID sütununa bağlayan FOREIGN KEY tanımla.',
        alistirmaCevabi: 'FOREIGN KEY (YazarID) REFERENCES Yazar(ID)',
        sorular: [
          soru('FOREIGN KEY ne işe yarar?', [
            'Tablolar arasında ilişki kurar',
            'Veri siler',
            'Tabloyu sıralar',
            'Ortalama hesaplar',
          ], 0, 'FOREIGN KEY tablolar arasında bağlantı kurar.'),
          soru('REFERENCES neyi belirtir?', [
            'Bağlantı kurulacak tablo ve sütunu',
            'Silinecek kaydı',
            'Yeni tabloyu',
            'Ortalama değerini',
          ], 0, 'REFERENCES referans verilen tabloyu ve sütunu belirtir.'),
        ],
      ),

      Konu(
        baslik: 'UNIQUE, NOT NULL ve DEFAULT',
        anlatim: '''
Bu kısıtlamalar sütunlardaki verilerin kurallarını belirler.

UNIQUE: Aynı değerin tekrar edilmesini engeller.
NOT NULL: Boş değer girilmesini engeller.
DEFAULT: Değer belirtilmezse varsayılan değer atar.
''',
        kod: '''
CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Eposta VARCHAR(100) UNIQUE,
    Ad VARCHAR(50) NOT NULL,
    Durum VARCHAR(20) DEFAULT 'Aktif'
);
''',
        kodAciklamalari: [
          'UNIQUE: E-posta değerlerinin tekrar etmesini engeller.',
          'NOT NULL: Ad alanının boş bırakılmasını engeller.',
          'DEFAULT: Varsayılan değer belirler.',
          "'Aktif': Durum belirtilmezse kullanılacak değerdir.",
        ],
        alistirma: 'Telefon sütununu UNIQUE, Ad sütununu NOT NULL olarak tanımla.',
        alistirmaCevabi: 'Telefon VARCHAR(20) UNIQUE, Ad VARCHAR(50) NOT NULL',
        sorular: [
          soru('UNIQUE ne işe yarar?', [
            'Tekrarlı değerleri engeller',
            'Tabloyu siler',
            'Verileri toplar',
            'Kayıtları sıralar',
          ], 0, 'UNIQUE aynı değerin tekrar kullanılmasını engeller.'),
          soru('NOT NULL ne anlama gelir?', [
            'Boş değer girilebilir',
            'Boş değer girilemez',
            'Tablo silinir',
            'Veri sıralanır',
          ], 1, 'NOT NULL sütunun boş bırakılmasını engeller.'),
          soru('DEFAULT ne işe yarar?', [
            'Varsayılan değer belirler',
            'Tabloyu siler',
            'Verileri gruplar',
            'Sütunu kaldırır',
          ], 0, 'DEFAULT varsayılan değer atar.'),
        ],
      ),

      Konu(
        baslik: 'ALTER TABLE ile Tablo Değiştirme',
        anlatim: '''
ALTER TABLE mevcut bir tablonun yapısını değiştirmek için kullanılır.

Yeni sütun ekleyebilir, sütun silebilir veya sütun özelliklerini değiştirebiliriz.
''',
        kod: '''
ALTER TABLE Ogrenci
ADD Email VARCHAR(100);
''',
        kodAciklamalari: [
          'ALTER TABLE: Mevcut tabloyu değiştirir.',
          'Ogrenci: Değiştirilecek tablodur.',
          'ADD: Yeni sütun ekler.',
          'Email VARCHAR(100): Email isimli metin sütunu oluşturur.',
        ],
        alistirma: 'Ogrenci tablosuna Telefon isimli VARCHAR(20) sütunu ekle.',
        alistirmaCevabi: 'ALTER TABLE Ogrenci ADD Telefon VARCHAR(20);',
        sorular: [
          soru('ALTER TABLE ne işe yarar?', [
            'Tablonun yapısını değiştirir',
            'Veri listeler',
            'Veri sıralar',
            'Ortalama hesaplar',
          ], 0, 'ALTER TABLE mevcut tablonun yapısını değiştirir.'),
          soru('ADD ne işe yarar?', [
            'Sütun ekler',
            'Tablo siler',
            'Kayıt günceller',
            'Veri sıralar',
          ], 0, 'ADD tabloya yeni sütun ekler.'),
        ],
      ),

      Konu(
        baslik: 'VIEW (Görünüm)',
        anlatim: '''
VIEW, bir SQL sorgusuna dayalı sanal tablo görünümüdür.

Verileri doğrudan ayrı bir tabloda saklamak yerine bir sorgunun sonucunu görünüm olarak sunar.

CREATE VIEW ile oluşturulur.
SELECT ile görüntülenir.
''',
        kod: '''
CREATE VIEW YetiskinOgrenciler AS
SELECT *
FROM Ogrenci
WHERE Yas >= 18;

SELECT * FROM YetiskinOgrenciler;
''',
        kodAciklamalari: [
          'CREATE VIEW: Yeni görünüm oluşturur.',
          'YetiskinOgrenciler: Görünümün adıdır.',
          'AS: Görünümün sorgusunu belirtir.',
          'WHERE Yas >= 18: Yaşı 18 veya üzerindeki öğrencileri seçer.',
          'SELECT * FROM YetiskinOgrenciler: Görünümdeki verileri listeler.',
        ],
        alistirma: 'Yaşı 20 ve üzerindeki öğrencileri gösteren YetirmisOgrenciler isimli VIEW oluştur.',
        alistirmaCevabi: 'CREATE VIEW YetirmisOgrenciler AS SELECT * FROM Ogrenci WHERE Yas >= 20;',
        sorular: [
          soru('VIEW nedir?', [
            'Sanal tablo görünümüdür',
            'Veri silme komutudur',
            'Programlama dilidir',
            'Veri türüdür',
          ], 0, 'VIEW bir sorguya dayalı sanal tablo görünümüdür.'),
          soru('VIEW oluşturmak için hangi komut kullanılır?', [
            'CREATE VIEW',
            'DELETE VIEW',
            'UPDATE VIEW',
            'DROP ROW',
          ], 0, 'CREATE VIEW görünüm oluşturur.'),
        ],
      ),
            Konu(
        baslik: 'PRIMARY KEY (Birincil Anahtar)',
        anlatim: '''
PRIMARY KEY, tablodaki her kaydı benzersiz şekilde tanımlar.

Bir tabloda her satırın farklı bir kimliği olmasını sağlar.

PRIMARY KEY:
• Tekrarlanan değer kabul etmez.
• NULL değer kabul etmez.
• Bir tabloda bir tane birincil anahtar tanımlanır.
''',
        kod: '''
CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Ad VARCHAR(50),
    Yas INT
);
''',
        kodAciklamalari: [
          'CREATE TABLE: Yeni tablo oluşturur.',
          'ID INT: Sayısal bir sütun oluşturur.',
          'PRIMARY KEY: ID sütununu birincil anahtar yapar.',
          'Her öğrencinin farklı bir ID değeri olmasını sağlar.',
        ],
        alistirma: 'ID sütununu PRIMARY KEY olarak tanımlayan Ogrenci tablosunu oluştur.',
        alistirmaCevabi: 'CREATE TABLE Ogrenci (ID INT PRIMARY KEY, Ad VARCHAR(50));',
        sorular: [
          soru('PRIMARY KEY ne işe yarar?', [
            'Kayıtları benzersiz tanımlar',
            'Tabloyu siler',
            'Verileri sıralar',
            'Ortalama hesaplar',
          ], 0, 'PRIMARY KEY her kaydı benzersiz şekilde tanımlar.'),
          soru('PRIMARY KEY NULL değer kabul eder mi?', [
            'Evet', 'Hayır', 'Bazen', 'Sadece metinlerde',
          ], 1, 'PRIMARY KEY NULL değer kabul etmez.'),
        ],
      ),

      Konu(
        baslik: 'FOREIGN KEY (Yabancı Anahtar)',
        anlatim: '''
FOREIGN KEY, iki tablo arasında ilişki kurmak için kullanılır.

Bir tablodaki sütunun başka bir tablonun PRIMARY KEY alanına bağlanmasını sağlar.

Örneğin bir öğrencinin hangi bölüme ait olduğunu tutabiliriz.
''',
        kod: '''
CREATE TABLE Bolum (
    ID INT PRIMARY KEY,
    BolumAdi VARCHAR(50)
);

CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Ad VARCHAR(50),
    BolumID INT,
    FOREIGN KEY (BolumID) REFERENCES Bolum(ID)
);
''',
        kodAciklamalari: [
          'Bolum: Bölüm bilgilerinin tutulduğu tablodur.',
          'ID INT PRIMARY KEY: Bölümün benzersiz kimliğidir.',
          'BolumID INT: Öğrencinin bölüm numarasını tutar.',
          'FOREIGN KEY: İki tablo arasında ilişki kurar.',
          'REFERENCES Bolum(ID): Bolum tablosundaki ID alanına bağlanır.',
        ],
        alistirma: 'Kitap tablosundaki YazarID sütununu Yazar tablosunun ID sütununa bağlayan FOREIGN KEY tanımla.',
        alistirmaCevabi: 'FOREIGN KEY (YazarID) REFERENCES Yazar(ID)',
        sorular: [
          soru('FOREIGN KEY ne işe yarar?', [
            'Tablolar arasında ilişki kurar',
            'Veri siler',
            'Tabloyu sıralar',
            'Ortalama hesaplar',
          ], 0, 'FOREIGN KEY tablolar arasında bağlantı kurar.'),
          soru('REFERENCES neyi belirtir?', [
            'Bağlantı kurulacak tablo ve sütunu',
            'Silinecek kaydı',
            'Yeni tabloyu',
            'Ortalama değerini',
          ], 0, 'REFERENCES referans verilen tabloyu ve sütunu belirtir.'),
        ],
      ),

      Konu(
        baslik: 'UNIQUE, NOT NULL ve DEFAULT',
        anlatim: '''
Bu kısıtlamalar sütunlardaki verilerin kurallarını belirler.

UNIQUE: Aynı değerin tekrar edilmesini engeller.
NOT NULL: Boş değer girilmesini engeller.
DEFAULT: Değer belirtilmezse varsayılan değer atar.
''',
        kod: '''
CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Eposta VARCHAR(100) UNIQUE,
    Ad VARCHAR(50) NOT NULL,
    Durum VARCHAR(20) DEFAULT 'Aktif'
);
''',
        kodAciklamalari: [
          'UNIQUE: E-posta değerlerinin tekrar etmesini engeller.',
          'NOT NULL: Ad alanının boş bırakılmasını engeller.',
          'DEFAULT: Varsayılan değer belirler.',
          "'Aktif': Durum belirtilmezse kullanılacak değerdir.",
        ],
        alistirma: 'Telefon sütununu UNIQUE, Ad sütununu NOT NULL olarak tanımla.',
        alistirmaCevabi: 'Telefon VARCHAR(20) UNIQUE, Ad VARCHAR(50) NOT NULL',
        sorular: [
          soru('UNIQUE ne işe yarar?', [
            'Tekrarlı değerleri engeller',
            'Tabloyu siler',
            'Verileri toplar',
            'Kayıtları sıralar',
          ], 0, 'UNIQUE aynı değerin tekrar kullanılmasını engeller.'),
          soru('NOT NULL ne anlama gelir?', [
            'Boş değer girilebilir',
            'Boş değer girilemez',
            'Tablo silinir',
            'Veri sıralanır',
          ], 1, 'NOT NULL sütunun boş bırakılmasını engeller.'),
          soru('DEFAULT ne işe yarar?', [
            'Varsayılan değer belirler',
            'Tabloyu siler',
            'Verileri gruplar',
            'Sütunu kaldırır',
          ], 0, 'DEFAULT varsayılan değer atar.'),
        ],
      ),

      Konu(
        baslik: 'ALTER TABLE ile Tablo Değiştirme',
        anlatim: '''
ALTER TABLE mevcut bir tablonun yapısını değiştirmek için kullanılır.

Yeni sütun ekleyebilir, sütun silebilir veya sütun özelliklerini değiştirebiliriz.
''',
        kod: '''
ALTER TABLE Ogrenci
ADD Email VARCHAR(100);
''',
        kodAciklamalari: [
          'ALTER TABLE: Mevcut tabloyu değiştirir.',
          'Ogrenci: Değiştirilecek tablodur.',
          'ADD: Yeni sütun ekler.',
          'Email VARCHAR(100): Email isimli metin sütunu oluşturur.',
        ],
        alistirma: 'Ogrenci tablosuna Telefon isimli VARCHAR(20) sütunu ekle.',
        alistirmaCevabi: 'ALTER TABLE Ogrenci ADD Telefon VARCHAR(20);',
        sorular: [
          soru('ALTER TABLE ne işe yarar?', [
            'Tablonun yapısını değiştirir',
            'Veri listeler',
            'Veri sıralar',
            'Ortalama hesaplar',
          ], 0, 'ALTER TABLE mevcut tablonun yapısını değiştirir.'),
          soru('ADD ne işe yarar?', [
            'Sütun ekler',
            'Tablo siler',
            'Kayıt günceller',
            'Veri sıralar',
          ], 0, 'ADD tabloya yeni sütun ekler.'),
        ],
      ),

      Konu(
        baslik: 'VIEW (Görünüm)',
        anlatim: '''
VIEW, bir SQL sorgusuna dayalı sanal tablo görünümüdür.

Verileri doğrudan ayrı bir tabloda saklamak yerine bir sorgunun sonucunu görünüm olarak sunar.

CREATE VIEW ile oluşturulur.
SELECT ile görüntülenir.
''',
        kod: '''
CREATE VIEW YetiskinOgrenciler AS
SELECT *
FROM Ogrenci
WHERE Yas >= 18;

SELECT * FROM YetiskinOgrenciler;
''',
        kodAciklamalari: [
          'CREATE VIEW: Yeni görünüm oluşturur.',
          'YetiskinOgrenciler: Görünümün adıdır.',
          'AS: Görünümün sorgusunu belirtir.',
          'WHERE Yas >= 18: Yaşı 18 veya üzerindeki öğrencileri seçer.',
          'SELECT * FROM YetiskinOgrenciler: Görünümdeki verileri listeler.',
        ],
        alistirma: 'Yaşı 20 ve üzerindeki öğrencileri gösteren YetirmisOgrenciler isimli VIEW oluştur.',
        alistirmaCevabi: 'CREATE VIEW YetirmisOgrenciler AS SELECT * FROM Ogrenci WHERE Yas >= 20;',
        sorular: [
          soru('VIEW nedir?', [
            'Sanal tablo görünümüdür',
            'Veri silme komutudur',
            'Programlama dilidir',
            'Veri türüdür',
          ], 0, 'VIEW bir sorguya dayalı sanal tablo görünümüdür.'),
          soru('VIEW oluşturmak için hangi komut kullanılır?', [
            'CREATE VIEW',
            'DELETE VIEW',
            'UPDATE VIEW',
            'DROP ROW',
          ], 0, 'CREATE VIEW görünüm oluşturur.'),
        ],
      ),
            Konu(
        baslik: 'PRIMARY KEY (Birincil Anahtar)',
        anlatim: '''
PRIMARY KEY, tablodaki her kaydı benzersiz şekilde tanımlar.

Bir tabloda her satırın farklı bir kimliği olmasını sağlar.

PRIMARY KEY:
• Tekrarlanan değer kabul etmez.
• NULL değer kabul etmez.
• Bir tabloda bir tane birincil anahtar tanımlanır.
''',
        kod: '''
CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Ad VARCHAR(50),
    Yas INT
);
''',
        kodAciklamalari: [
          'CREATE TABLE: Yeni tablo oluşturur.',
          'ID INT: Sayısal bir sütun oluşturur.',
          'PRIMARY KEY: ID sütununu birincil anahtar yapar.',
          'Her öğrencinin farklı bir ID değeri olmasını sağlar.',
        ],
        alistirma: 'ID sütununu PRIMARY KEY olarak tanımlayan Ogrenci tablosunu oluştur.',
        alistirmaCevabi: 'CREATE TABLE Ogrenci (ID INT PRIMARY KEY, Ad VARCHAR(50));',
        sorular: [
          soru('PRIMARY KEY ne işe yarar?', [
            'Kayıtları benzersiz tanımlar',
            'Tabloyu siler',
            'Verileri sıralar',
            'Ortalama hesaplar',
          ], 0, 'PRIMARY KEY her kaydı benzersiz şekilde tanımlar.'),
          soru('PRIMARY KEY NULL değer kabul eder mi?', [
            'Evet', 'Hayır', 'Bazen', 'Sadece metinlerde',
          ], 1, 'PRIMARY KEY NULL değer kabul etmez.'),
        ],
      ),

      Konu(
        baslik: 'FOREIGN KEY (Yabancı Anahtar)',
        anlatim: '''
FOREIGN KEY, iki tablo arasında ilişki kurmak için kullanılır.

Bir tablodaki sütunun başka bir tablonun PRIMARY KEY alanına bağlanmasını sağlar.

Örneğin bir öğrencinin hangi bölüme ait olduğunu tutabiliriz.
''',
        kod: '''
CREATE TABLE Bolum (
    ID INT PRIMARY KEY,
    BolumAdi VARCHAR(50)
);

CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Ad VARCHAR(50),
    BolumID INT,
    FOREIGN KEY (BolumID) REFERENCES Bolum(ID)
);
''',
        kodAciklamalari: [
          'Bolum: Bölüm bilgilerinin tutulduğu tablodur.',
          'ID INT PRIMARY KEY: Bölümün benzersiz kimliğidir.',
          'BolumID INT: Öğrencinin bölüm numarasını tutar.',
          'FOREIGN KEY: İki tablo arasında ilişki kurar.',
          'REFERENCES Bolum(ID): Bolum tablosundaki ID alanına bağlanır.',
        ],
        alistirma: 'Kitap tablosundaki YazarID sütununu Yazar tablosunun ID sütununa bağlayan FOREIGN KEY tanımla.',
        alistirmaCevabi: 'FOREIGN KEY (YazarID) REFERENCES Yazar(ID)',
        sorular: [
          soru('FOREIGN KEY ne işe yarar?', [
            'Tablolar arasında ilişki kurar',
            'Veri siler',
            'Tabloyu sıralar',
            'Ortalama hesaplar',
          ], 0, 'FOREIGN KEY tablolar arasında bağlantı kurar.'),
          soru('REFERENCES neyi belirtir?', [
            'Bağlantı kurulacak tablo ve sütunu',
            'Silinecek kaydı',
            'Yeni tabloyu',
            'Ortalama değerini',
          ], 0, 'REFERENCES referans verilen tabloyu ve sütunu belirtir.'),
        ],
      ),

      Konu(
        baslik: 'UNIQUE, NOT NULL ve DEFAULT',
        anlatim: '''
Bu kısıtlamalar sütunlardaki verilerin kurallarını belirler.

UNIQUE: Aynı değerin tekrar edilmesini engeller.
NOT NULL: Boş değer girilmesini engeller.
DEFAULT: Değer belirtilmezse varsayılan değer atar.
''',
        kod: '''
CREATE TABLE Ogrenci (
    ID INT PRIMARY KEY,
    Eposta VARCHAR(100) UNIQUE,
    Ad VARCHAR(50) NOT NULL,
    Durum VARCHAR(20) DEFAULT 'Aktif'
);
''',
        kodAciklamalari: [
          'UNIQUE: E-posta değerlerinin tekrar etmesini engeller.',
          'NOT NULL: Ad alanının boş bırakılmasını engeller.',
          'DEFAULT: Varsayılan değer belirler.',
          "'Aktif': Durum belirtilmezse kullanılacak değerdir.",
        ],
        alistirma: 'Telefon sütununu UNIQUE, Ad sütununu NOT NULL olarak tanımla.',
        alistirmaCevabi: 'Telefon VARCHAR(20) UNIQUE, Ad VARCHAR(50) NOT NULL',
        sorular: [
          soru('UNIQUE ne işe yarar?', [
            'Tekrarlı değerleri engeller',
            'Tabloyu siler',
            'Verileri toplar',
            'Kayıtları sıralar',
          ], 0, 'UNIQUE aynı değerin tekrar kullanılmasını engeller.'),
          soru('NOT NULL ne anlama gelir?', [
            'Boş değer girilebilir',
            'Boş değer girilemez',
            'Tablo silinir',
            'Veri sıralanır',
          ], 1, 'NOT NULL sütunun boş bırakılmasını engeller.'),
          soru('DEFAULT ne işe yarar?', [
            'Varsayılan değer belirler',
            'Tabloyu siler',
            'Verileri gruplar',
            'Sütunu kaldırır',
          ], 0, 'DEFAULT varsayılan değer atar.'),
        ],
      ),

      Konu(
        baslik: 'ALTER TABLE ile Tablo Değiştirme',
        anlatim: '''
ALTER TABLE mevcut bir tablonun yapısını değiştirmek için kullanılır.

Yeni sütun ekleyebilir, sütun silebilir veya sütun özelliklerini değiştirebiliriz.
''',
        kod: '''
ALTER TABLE Ogrenci
ADD Email VARCHAR(100);
''',
        kodAciklamalari: [
          'ALTER TABLE: Mevcut tabloyu değiştirir.',
          'Ogrenci: Değiştirilecek tablodur.',
          'ADD: Yeni sütun ekler.',
          'Email VARCHAR(100): Email isimli metin sütunu oluşturur.',
        ],
        alistirma: 'Ogrenci tablosuna Telefon isimli VARCHAR(20) sütunu ekle.',
        alistirmaCevabi: 'ALTER TABLE Ogrenci ADD Telefon VARCHAR(20);',
        sorular: [
          soru('ALTER TABLE ne işe yarar?', [
            'Tablonun yapısını değiştirir',
            'Veri listeler',
            'Veri sıralar',
            'Ortalama hesaplar',
          ], 0, 'ALTER TABLE mevcut tablonun yapısını değiştirir.'),
          soru('ADD ne işe yarar?', [
            'Sütun ekler',
            'Tablo siler',
            'Kayıt günceller',
            'Veri sıralar',
          ], 0, 'ADD tabloya yeni sütun ekler.'),
        ],
      ),

      Konu(
        baslik: 'VIEW (Görünüm)',
        anlatim: '''
VIEW, bir SQL sorgusuna dayalı sanal tablo görünümüdür.

Verileri doğrudan ayrı bir tabloda saklamak yerine bir sorgunun sonucunu görünüm olarak sunar.

CREATE VIEW ile oluşturulur.
SELECT ile görüntülenir.
''',
        kod: '''
CREATE VIEW YetiskinOgrenciler AS
SELECT *
FROM Ogrenci
WHERE Yas >= 18;

SELECT * FROM YetiskinOgrenciler;
''',
        kodAciklamalari: [
          'CREATE VIEW: Yeni görünüm oluşturur.',
          'YetiskinOgrenciler: Görünümün adıdır.',
          'AS: Görünümün sorgusunu belirtir.',
          'WHERE Yas >= 18: Yaşı 18 veya üzerindeki öğrencileri seçer.',
          'SELECT * FROM YetiskinOgrenciler: Görünümdeki verileri listeler.',
        ],
        alistirma: 'Yaşı 20 ve üzerindeki öğrencileri gösteren YetirmisOgrenciler isimli VIEW oluştur.',
        alistirmaCevabi: 'CREATE VIEW YetirmisOgrenciler AS SELECT * FROM Ogrenci WHERE Yas >= 20;',
        sorular: [
          soru('VIEW nedir?', [
            'Sanal tablo görünümüdür',
            'Veri silme komutudur',
            'Programlama dilidir',
            'Veri türüdür',
          ], 0, 'VIEW bir sorguya dayalı sanal tablo görünümüdür.'),
          soru('VIEW oluşturmak için hangi komut kullanılır?', [
            'CREATE VIEW',
            'DELETE VIEW',
            'UPDATE VIEW',
            'DROP ROW',
          ], 0, 'CREATE VIEW görünüm oluşturur.'),
        ],
      ),
    ],
  ),

  // ================= PYTHON =================

  Ders(
    ad: 'Python',
    aciklama: 'Temel programlama ve otomasyon',
    ikon: Icons.code,
    konular: [
      Konu(
        baslik: 'Python\'a Giriş',
        anlatim: '''
Python, okunması kolay ve farklı alanlarda kullanılan bir programlama dilidir.

Python ile:
• Web uygulamaları geliştirilebilir.
• Veri analizi yapılabilir.
• Yapay zekâ çalışmaları gerçekleştirilebilir.
• Otomasyon programları yazılabilir.

Python'da ekrana yazı yazdırmak için print() kullanılır.
''',
        kod: '''
print("Merhaba Dünya")

print(5 + 3)

print("Python öğreniyorum")
''',
        kodAciklamalari: [
          'print(): Ekrana çıktı verir.',
          '"Merhaba Dünya": Ekrana yazdırılacak metindir.',
          '5 + 3: İki sayıyı toplar.',
          'Python öğreniyorum: Ekranda gösterilecek metindir.',
        ],
        alistirma: 'Ekrana Merhaba Python yazdıran kodu oluştur.',
        alistirmaCevabi: 'print("Merhaba Python")',
        sorular: [
          soru('Python hangi tür bir dildir?', [
            'Programlama dili',
            'İşletim sistemi',
            'Veritabanı',
            'Tarayıcı',
          ], 0, 'Python genel amaçlı bir programlama dilidir.'),

          soru('Ekrana çıktı vermek için hangi komut kullanılır?', [
            'input()',
            'print()',
            'int()',
            'str()',
          ], 1, 'print() ekrana çıktı verir.'),

          soru('print(4 + 6) sonucu nedir?', [
            '46',
            '10',
            '4 + 6',
            'Hata',
          ], 1, 'Python toplama işlemini gerçekleştirir ve 10 sonucunu verir.'),

          soru('Python metinleri genellikle nasıl yazılır?', [
            'Tırnak içinde',
            'Sadece köşeli parantezle',
            'Sadece süslü parantezle',
            'Tırnaksız ve boşluksuz',
          ], 0, 'Metin değerleri tek veya çift tırnak içerisinde yazılır.'),

          soru('Kullanıcıdan veri almak için hangi fonksiyon kullanılır?', [
            'print()',
            'input()',
            'range()',
            'type()',
          ], 1, 'input() kullanıcıdan veri alır.'),
        ],
      ),

      Konu(
        baslik: 'Değişkenler ve Veri Tipleri',
        anlatim: '''
Değişkenler, program içerisinde bilgileri saklamak için kullanılır.

Örnek:
isim = "Ayşe"
yas = 20

Temel veri tipleri:

str: Metin
int: Tam sayı
float: Ondalıklı sayı
bool: Doğru veya yanlış
''',
        kod: '''
isim = "Ayşe"
yas = 20
ortalama = 85.5
ogrenci_mi = True

print(isim)
print(yas)
print(ortalama)
print(ogrenci_mi)
''',
        kodAciklamalari: [
          'isim: Değişken adıdır.',
          '"Ayşe": str türünde metindir.',
          'yas: Değişken adıdır.',
          '20: int türünde tam sayıdır.',
          '85.5: float türünde ondalıklı sayıdır.',
          'True: bool türünde mantıksal değerdir.',
        ],
        alistirma: '20 değerini yas isimli değişkende sakla.',
        alistirmaCevabi: 'yas = 20',
        sorular: [
          soru('Değişken ne için kullanılır?', [
            'Bilgi saklamak',
            'Bilgisayarı kapatmak',
            'Dosya silmek',
            'İnternet açmak',
          ], 0, 'Değişkenler verileri saklamak için kullanılır.'),

          soru('20 sayısının veri tipi hangisidir?', [
            'str',
            'int',
            'bool',
            'list',
          ], 1, '20 bir tam sayıdır ve int türündedir.'),

          soru('"Merhaba" hangi veri tipidir?', [
            'int',
            'float',
            'str',
            'bool',
          ], 2, 'Tırnak içerisindeki metin str türündedir.'),

          soru('True hangi veri tipidir?', [
            'bool',
            'int',
            'str',
            'float',
          ], 0, 'True ve False mantıksal değerlerdir.'),

          soru('ortalama = 75.5 ifadesinde veri tipi nedir?', [
            'int',
            'float',
            'str',
            'bool',
          ], 1, 'Ondalıklı sayılar float türündedir.'),
        ],
      ),

      Konu(
        baslik: 'Aritmetik Operatörler',
        anlatim: '''
Python'da matematiksel işlemler yapmak için aritmetik operatörler kullanılır.

+ : Toplama
- : Çıkarma
* : Çarpma
/ : Bölme
// : Tam sayı bölmesi
% : Mod alma (kalanı bulma)
** : Üs alma
''',
        kod: '''
a = 10
b = 3

print(a + b)
print(a - b)
print(a * b)
print(a / b)
print(a // b)
print(a % b)
print(a ** b)
''',
        kodAciklamalari: [
          'a = 10: İlk değişkene 10 değerini atar.',
          'b = 3: İkinci değişkene 3 değerini atar.',
          'a + b: Toplama işlemi yapar ve 13 verir.',
          'a - b: Çıkarma işlemi yapar ve 7 verir.',
          'a * b: Çarpma işlemi yapar ve 30 verir.',
          'a / b: Bölme işlemi yapar.',
          'a // b: Tam sayı bölmesi yapar ve 3 verir.',
          'a % b: Bölme işleminden kalanı verir ve 1 sonucunu üretir.',
          'a ** b: 10 üzeri 3 işlemini yapar ve 1000 verir.',
        ],
        alistirma: '12 ve 5 sayılarını kullanarak toplama ve çarpma işlemlerini yazdır.',
        alistirmaCevabi: 'a = 12\\nb = 5\\nprint(a + b)\\nprint(a * b)',
        sorular: [
          soru('10 + 5 işleminin sonucu nedir?', ['15', '5', '50', '105'], 0, 'Toplama işleminin sonucu 15 olur.'),
          soru('8 * 3 işleminin sonucu nedir?', ['11', '24', '5', '83'], 1, 'Çarpma işleminin sonucu 24 olur.'),
          soru('10 % 3 işlemi kaçtır?', ['3', '10', '1', '0'], 2, '% kalan bulur. Kalan 1 olur.'),
          soru('2 ** 3 işleminin sonucu nedir?', ['6', '8', '9', '5'], 1, '** üs alma işlemidir.'),
          soru('17 // 5 işleminin sonucu nedir?', ['3', '3.4', '2', '5'], 0, '// tam sayı bölmesi yapar.'),
        ],
      ),

      Konu(
        baslik: 'Karşılaştırma Operatörleri',
        anlatim: '''
Karşılaştırma operatörleri iki değeri karşılaştırmak için kullanılır.

== : Eşit mi?
!= : Eşit değil mi?
> : Büyük mü?
< : Küçük mü?
>= : Büyük veya eşit mi?
<= : Küçük veya eşit mi?

Karşılaştırma sonuçları True veya False olur.
''',
        kod: '''
yas = 20

print(yas == 20)
print(yas != 18)
print(yas > 18)
print(yas < 18)
print(yas >= 20)
print(yas <= 15)
''',
        kodAciklamalari: [
          'yas = 20: Değişkene 20 değerini atar.',
          'yas == 20: Eşitliği kontrol eder ve True verir.',
          'yas != 18: Eşit olmadığını kontrol eder ve True verir.',
          'yas > 18: Büyük olup olmadığını kontrol eder.',
          'yas < 18: Küçük olup olmadığını kontrol eder.',
          'yas >= 20: Büyük veya eşit olduğunu kontrol eder.',
          'yas <= 15: Küçük veya eşit olduğunu kontrol eder.',
        ],
        alistirma: 'not isimli değişkene 75 değerini ata ve 50\'den büyük olup olmadığını kontrol et.',
        alistirmaCevabi: 'not = 75\\nprint(not > 50)',
        sorular: [
          soru('5 == 5 sonucu nedir?', ['True', 'False', '5', 'Hata'], 0, 'İki değer eşit olduğu için True döner.'),
          soru('8 > 10 sonucu nedir?', ['True', 'False', '18', 'Hata'], 1, '8, 10 dan büyük olmadığı için False döner.'),
          soru('!= operatörü ne anlama gelir?', ['Eşittir', 'Büyüktür', 'Eşit değildir', 'Küçüktür'], 2, '!= eşit değildir anlamına gelir.'),
          soru('7 <= 7 sonucu nedir?', ['False', 'True', '14', 'Hata'], 1, '<= küçük veya eşit anlamına gelir.'),
          soru('Karşılaştırma işlemlerinin sonucu hangi türdedir?', ['str', 'int', 'float', 'bool'], 3, 'Karşılaştırmalar True veya False üretir.'),
        ],
      ),

      Konu(
        baslik: 'Mantıksal Operatörler',
        anlatim: '''
Mantıksal operatörler birden fazla koşulu birleştirmek için kullanılır.

and: İki koşul da doğruysa True verir.
or: Koşullardan en az biri doğruysa True verir.
not: Sonucu tersine çevirir.
''',
        kod: '''
yas = 20
ogrenci = True

print(yas > 18 and ogrenci)
print(yas < 18 or ogrenci)
print(not ogrenci)
''',
        kodAciklamalari: [
          'yas = 20: Yaş değişkenini oluşturur.',
          'ogrenci = True: Öğrenci durumunu doğru olarak belirler.',
          'and: İki koşulun da doğru olmasını ister.',
          'or: Koşullardan birinin doğru olmasını yeterli görür.',
          'not: True değerini False yapar.',
        ],
        alistirma: 'yas = 22 ve ehliyet = True değişkenlerini kullanarak yaşın 18\'den büyük ve ehliyetin doğru olduğunu kontrol et.',
        alistirmaCevabi: 'yas = 22\\nehliyet = True\\nprint(yas > 18 and ehliyet)',
        sorular: [
          soru('True and True sonucu nedir?', ['True', 'False', 'None', 'Hata'], 0, 'and için iki koşul da doğru olmalıdır.'),
          soru('True or False sonucu nedir?', ['False', 'True', 'None', 'Hata'], 1, 'or için bir koşulun doğru olması yeterlidir.'),
          soru('not True sonucu nedir?', ['True', 'False', '1', '0'], 1, 'not sonucu tersine çevirir.'),
          soru('and operatörü ne yapar?', ['Toplama', 'Çarpma', 'İki koşulu birleştirir', 'Metin birleştirir'], 2, 'and iki koşulun da doğru olmasını kontrol eder.'),
          soru('False or False sonucu nedir?', ['True', 'False', '1', 'Hata'], 1, 'İki koşul da yanlış olduğu için sonuç False olur.'),
        ],
      ),

      Konu(
        baslik: 'Kullanıcıdan Veri Alma',
        anlatim: '''
input() fonksiyonu kullanıcıdan bilgi almak için kullanılır.

Kullanıcının girdiği değer varsayılan olarak metin (str) türündedir.

Alınan bilgiyi bir değişkende saklayabiliriz.
''',
        kod: '''
isim = input("Adınızı girin: ")
print("Merhaba", isim)

yas = input("Yaşınızı girin: ")
print("Yaşınız:", yas)
''',
        kodAciklamalari: [
          'input(): Kullanıcıdan veri alır.',
          '"Adınızı girin: ": Kullanıcıya gösterilen mesajdır.',
          'isim: Girilen bilgiyi saklayan değişkendir.',
          'print(): Girilen ismi ekranda gösterir.',
          'yas: Kullanıcının yaşını saklar.',
        ],
        alistirma: 'Kullanıcıdan şehir bilgisini al ve ekrana yazdır.',
        alistirmaCevabi: 'sehir = input("Şehrinizi girin: ")\\nprint(sehir)',
        sorular: [
          soru('Kullanıcıdan veri almak için ne kullanılır?', ['print()', 'input()', 'type()', 'range()'], 1, 'input() kullanıcıdan veri alır.'),
          soru('input() ile alınan veri varsayılan olarak hangi türdedir?', ['int', 'float', 'str', 'bool'], 2, 'input() metin türünde veri döndürür.'),
          soru('Girilen bilgiyi saklamak için ne kullanılır?', ['Değişken', 'Döngü', 'Yorum', 'Operatör'], 0, 'Değişkenler bilgileri saklar.'),
          soru('print("Merhaba") ne yapar?', ['Veri alır', 'Ekrana yazı yazdırır', 'Sayı toplar', 'Programı kapatır'], 1, 'print() ekrana çıktı verir.'),
          soru('input() fonksiyonunun görevi nedir?', ['Veri silmek', 'Veri sıralamak', 'Kullanıcıdan veri almak', 'Çarpma yapmak'], 2, 'input() kullanıcıdan giriş alır.'),
        ],
      ),

      Konu(
        baslik: 'Tür Dönüşümleri',
        anlatim: '''
Bir veri türünü başka bir veri türüne çevirmeye tür dönüşümü denir.

int(): Tam sayıya dönüştürür.
float(): Ondalıklı sayıya dönüştürür.
str(): Metne dönüştürür.
bool(): Mantıksal değere dönüştürür.

input() ile alınan sayısal verileri işlem yapmadan önce dönüştürmek gerekir.
''',
        kod: '''
yas = int(input("Yaşınızı girin: "))
boy = float(input("Boyunuzu girin: "))

print(yas)
print(boy)

sayi = 25
metin = str(sayi)
print(metin)
''',
        kodAciklamalari: [
          'int(): Girilen değeri tam sayıya dönüştürür.',
          'float(): Girilen değeri ondalıklı sayıya dönüştürür.',
          'print(yas): Yaş değerini ekrana yazdırır.',
          'sayi = 25: Tam sayı değişkeni oluşturur.',
          'str(sayi): Sayıyı metne dönüştürür.',
          'print(metin): Dönüştürülen metni yazdırır.',
        ],
        alistirma: 'Kullanıcıdan bir sayı al, int() ile tam sayıya dönüştür ve ekrana yazdır.',
        alistirmaCevabi: 'sayi = int(input("Bir sayı girin: "))\\nprint(sayi)',
        sorular: [
          soru('int() ne işe yarar?', ['Metne dönüştürür', 'Tam sayıya dönüştürür', 'Ondalıklı sayıya dönüştürür', 'Veri siler'], 1, 'int() tam sayı dönüşümü yapar.'),
          soru('float() ne işe yarar?', ['Ondalıklı sayıya dönüştürür', 'Metne dönüştürür', 'Mantıksal değere dönüştürür', 'Veri alır'], 0, 'float() ondalıklı sayı türüne dönüştürür.'),
          soru('str(25) sonucu hangi türdedir?', ['int', 'float', 'str', 'bool'], 2, 'str() sayıyı metne dönüştürür.'),
          soru('input() ile alınan "20" değerini sayıya çevirmek için ne kullanılır?', ['print()', 'str()', 'int()', 'input()'], 2, 'int() metin olarak alınan sayıyı tam sayıya dönüştürür.'),
          soru('Tür dönüşümü ne demektir?', ['Değişken silmek', 'Veri türünü değiştirmek', 'Ekranı temizlemek', 'Döngü başlatmak'], 1, 'Tür dönüşümü bir değerin veri türünü değiştirmektir.'),
        ],
      ),

      Konu(
        baslik: 'if - else Koşul Yapısı',
        anlatim: '''
if ve else, programda koşullara göre farklı işlemler yapılmasını sağlar.

if: Koşul doğruysa çalışır.
else: Koşul yanlışsa çalışır.

Koşulun sonuna iki nokta (:) konur.
Koşulun içindeki kodlar girintili yazılır.
''',
        kod: '''
yas = 20

if yas >= 18:
    print("Reşitsiniz.")
else:
    print("Reşit değilsiniz.")
''',
        kodAciklamalari: [
          'yas = 20: Yaş değişkenini oluşturur.',
          'if: Koşulu kontrol eder.',
          'yas >= 18: Yaşın 18 veya daha büyük olup olmadığını kontrol eder.',
          'print(): Koşul doğruysa mesajı yazdırır.',
          'else: if koşulu yanlışsa çalışır.',
          'Girinti: Koşula ait kodları belirtir.',
        ],
        alistirma: 'sayi değişkenine 10 değerini ver. Sayı pozitifse Pozitif, değilse Pozitif değil yazdır.',
        alistirmaCevabi: 'sayi = 10\\nif sayi > 0:\\n    print("Pozitif")\\nelse:\\n    print("Pozitif değil")',
        sorular: [
          soru('if ne işe yarar?', ['Koşul kontrol eder', 'Döngü oluşturur', 'Veri siler', 'Metin birleştirir'], 0, 'if bir koşulun doğru olup olmadığını kontrol eder.'),
          soru('else ne zaman çalışır?', ['Her zaman', 'if koşulu yanlışsa', 'Program başlamadan', 'Sadece döngüde'], 1, 'else, if koşulu yanlış olduğunda çalışır.'),
          soru('if 5 > 3 koşulu doğru mudur?', ['Hayır', 'True', 'False', 'Hata'], 1, '5, 3 ten büyük olduğu için koşul doğrudur.'),
          soru('Python koşullarında iki nokta ne işe yarar?', ['Satırı bitirir', 'Koşul bloğunu başlatır', 'Değişken oluşturur', 'Sayı toplar'], 1, 'İki nokta koşula ait kod bloğunu başlatır.'),
          soru('Koşul içindeki kodlar nasıl yazılır?', ['Girintili', 'Tamamen büyük harfle', 'Tırnak içinde', 'Yorum olarak'], 0, 'Python girintileri kod bloklarını belirlemek için kullanır.'),
        ],
      ),

      Konu(
        baslik: 'elif Kullanımı',
        anlatim: '''
Birden fazla koşulu kontrol etmek istediğimizde elif kullanılır.

if: İlk koşulu kontrol eder.
elif: Diğer koşulları kontrol eder.
else: Hiçbir koşul doğru değilse çalışır.

Birden fazla elif kullanılabilir.
''',
        kod: '''
notu = 75

if notu >= 85:
    print("Çok iyi")
elif notu >= 50:
    print("Geçti")
else:
    print("Kaldı")
''',
        kodAciklamalari: [
          'notu = 75: Not değişkenine 75 değerini atar.',
          'if notu >= 85: Notun 85 veya üzeri olup olmadığını kontrol eder.',
          'elif notu >= 50: İlk koşul yanlışsa notun 50 veya üzeri olup olmadığını kontrol eder.',
          'print("Geçti"): İkinci koşul doğruysa çalışır.',
          'else: Diğer koşulların hiçbiri doğru değilse çalışır.',
        ],
        alistirma: 'notu = 40 için 50 ve üzeriyse Geçti, değilse Kaldı yazdır.',
        alistirmaCevabi: 'notu = 40\\nif notu >= 50:\\n    print("Geçti")\\nelse:\\n    print("Kaldı")',
        sorular: [
          soru('elif ne zaman kullanılır?', ['Birden fazla koşul kontrolünde', 'Sadece toplamada', 'Değişken silmede', 'Metin yazdırmada'], 0, 'elif başka bir koşulu kontrol etmek için kullanılır.'),
          soru('elif hangi iki yapı arasında kullanılabilir?', ['for ve while', 'if ve else', 'print ve input', 'try ve import'], 1, 'elif, if ile else arasında yer alır.'),
          soru('Bir yapıda birden fazla elif kullanılabilir mi?', ['Hayır', 'Evet', 'Sadece iki tane', 'Sadece döngüde'], 1, 'İhtiyaca göre birden fazla elif kullanılabilir.'),
          soru('notu = 90 için notu >= 85 koşulu nedir?', ['False', 'True', 'None', 'Hata'], 1, '90, 85 ten büyük olduğu için koşul doğrudur.'),
          soru('Hiçbir koşul doğru değilse hangi bölüm çalışır?', ['if', 'elif', 'else', 'input'], 2, 'else diğer koşullar başarısız olduğunda çalışır.'),
        ],
      ),

      Konu(
        baslik: 'for Döngüsü',
        anlatim: '''
for döngüsü, bir işlem grubunu tekrar tekrar çalıştırmak için kullanılır.

range() belirli bir sayı aralığı oluşturur.

range(5) sırasıyla 0, 1, 2, 3, 4 değerlerini üretir.

Döngü değişkeni her tekrarda yeni bir değer alır.
''',
        kod: '''
for i in range(5):
    print(i)

for sayi in range(1, 4):
    print("Merhaba", sayi)
''',
        kodAciklamalari: [
          'for: Döngüyü başlatır.',
          'i: Her tekrarda yeni değer alan değişkendir.',
          'range(5): 0 ile 4 arasındaki sayıları üretir.',
          'print(i): Her sayıyı ekrana yazdırır.',
          'range(1, 4): 1, 2 ve 3 sayılarını üretir.',
          'print("Merhaba", sayi): Mesajı ve döngü değerini yazdırır.',
        ],
        alistirma: 'for döngüsü kullanarak 1 den 5 e kadar sayıları ekrana yazdır.',
        alistirmaCevabi: 'for i in range(1, 6):\\n    print(i)',
        sorular: [
          soru('for döngüsü ne için kullanılır?', ['Tekrarlı işlemler', 'Bilgisayarı kapatma', 'Veri silme', 'Dosya açma'], 0, 'for belirli bir koleksiyon veya aralık üzerinde tekrar yapar.'),
          soru('range(5) hangi sayıları üretir?', ['1,2,3,4,5', '0,1,2,3,4', '0,1,2,3,4,5', '5'], 1, 'range(5), 0 dan başlayarak 5 hariç değerler üretir.'),
          soru('range(1, 4) kaç değer üretir?', ['2', '4', '3', '1'], 2, '1, 2 ve 3 olmak üzere üç değer üretir.'),
          soru('for döngüsündeki i nedir?', ['Bir değişken', 'Bir operatör', 'Bir veri tabanı', 'Bir fonksiyon'], 0, 'i döngü sırasında değer alan değişkendir.'),
          soru('range(3) kaç tekrar oluşturur?', ['2', '3', '4', '5'], 1, '0, 1 ve 2 olmak üzere üç tekrar gerçekleşir.'),
        ],
      ),

      Konu(
        baslik: 'while Döngüsü',
        anlatim: '''
while döngüsü, verilen koşul doğru olduğu sürece çalışır.

Koşul yanlış olduğunda döngü sona erer.

Döngü içinde koşulu değiştiren bir işlem yapılmazsa sonsuz döngü oluşabilir.
''',
        kod: '''
sayac = 1

while sayac <= 5:
    print(sayac)
    sayac += 1
''',
        kodAciklamalari: [
          'sayac = 1: Sayaç değişkenini oluşturur.',
          'while: Koşul doğru olduğu sürece çalışır.',
          'sayac <= 5: Sayacın 5 veya daha küçük olup olmadığını kontrol eder.',
          'print(sayac): Sayacı ekrana yazdırır.',
          'sayac += 1: Sayacı bir artırır.',
        ],
        alistirma: 'while döngüsü kullanarak 1 den 3 e kadar sayıları yazdır.',
        alistirmaCevabi: 'sayac = 1\\nwhile sayac <= 3:\\n    print(sayac)\\n    sayac += 1',
        sorular: [
          soru('while neye göre çalışır?', ['Koşula', 'Sadece sayıya', 'Dosyaya', 'Renge'], 0, 'while koşul doğru olduğu sürece çalışır.'),
          soru('while sayac < 3 koşulunda sayac 5 ise sonuç nedir?', ['True', 'False', '5', 'Hata'], 1, '5, 3 ten küçük değildir.'),
          soru('sayac += 1 ne yapar?', ['Bir azaltır', 'Bir artırır', 'Siler', 'Metne çevirir'], 1, 'sayac += 1 sayacı bir artırır.'),
          soru('Sonsuz döngü ne zaman oluşabilir?', ['Koşul hiç değişmiyorsa', 'Program bittiğinde', 'Değişken silindiğinde', 'print kullanıldığında'], 0, 'Koşul sürekli doğru kalırsa döngü sona ermeyebilir.'),
          soru('while döngüsü ne zaman sona erer?', ['Koşul yanlış olduğunda', 'Her zaman ilk satırda', 'Değişken oluşturulunca', 'print çalışınca'], 0, 'Koşul False olduğunda döngü biter.'),
        ],
      ),

      Konu(
        baslik: 'break ve continue',
        anlatim: '''
break ve continue döngülerin çalışma şeklini değiştirir.

break: Döngüyü tamamen bitirir.

continue: O anki tekrarı atlar ve sonraki tekrara geçer.
''',
        kod: '''
for i in range(1, 6):
    if i == 3:
        break
    print(i)

for i in range(1, 6):
    if i == 3:
        continue
    print(i)
''',
        kodAciklamalari: [
          'for: Döngüyü başlatır.',
          'if i == 3: i değerinin 3 olup olmadığını kontrol eder.',
          'break: İlk döngüyü tamamen bitirir.',
          'print(i): Döngü değerini yazdırır.',
          'continue: İkinci döngüde 3 değerini atlar.',
          'Sonraki tekrar: Döngü çalışmaya devam eder.',
        ],
        alistirma: '1 den 5 e kadar sayıları yazdır ancak 3 sayısını atla.',
        alistirmaCevabi: 'for i in range(1, 6):\\n    if i == 3:\\n        continue\\n    print(i)',
        sorular: [
          soru('break ne yapar?', ['Döngüyü bitirir', 'Bir sayı ekler', 'Döngüyü başlatır', 'Değişken oluşturur'], 0, 'break döngüyü tamamen sonlandırır.'),
          soru('continue ne yapar?', ['Programı kapatır', 'O anki tekrarı atlar', 'Döngüyü tamamen bitirir', 'Toplama yapar'], 1, 'continue sonraki tekrara geçer.'),
          soru('break ve continue hangi yapılarda kullanılabilir?', ['Döngülerde', 'Sadece değişkenlerde', 'Sadece print içinde', 'Sadece metinlerde'], 0, 'Bu ifadeler döngülerin akışını kontrol eder.'),
          soru('i == 3 koşulu neyi kontrol eder?', ['i değerinin 3 e eşit olmasını', 'i değerinin 3 ten büyük olmasını', 'i değerini silmeyi', 'i değerini artırmayı'], 0, '== eşitlik kontrolü yapar.'),
          soru('continue çalışınca döngü ne yapar?', ['Tamamen biter', 'Sonraki tekrara geçer', 'Program kapanır', 'Değer sıfırlanır'], 1, 'continue mevcut tekrarı atlayıp devam eder.'),
        ],
      ),

      // 13. LİSTELER
      Konu(
        baslik: 'Listeler (Lists)',
        anlatim: '''
Listeler birden fazla veriyi tek değişkende saklamamızı sağlar.

Köşeli parantez [] kullanılır.
Bir listede metin, sayı ve farklı veri türleri bulunabilir.
Liste elemanları sıralıdır ve değiştirilebilir.
''',
        kod: '''
meyveler = ["Elma", "Armut", "Muz"]
sayilar = [10, 20, 30, 40]

print(meyveler)
print(sayilar)
print(len(meyveler))
''',
        kodAciklamalari: [
          'meyveler: Liste değişkenidir.',
          '[]: Liste oluşturmak için kullanılır.',
          '"Elma", "Armut", "Muz": Listenin elemanlarıdır.',
          'sayilar: Sayılardan oluşan ikinci listedir.',
          'len(): Listenin eleman sayısını verir.',
        ],
        alistirma: 'Üç şehirden oluşan bir liste oluştur ve ekrana yazdır.',
        alistirmaCevabi: 'sehirler = ["Muş", "Eskişehir", "Ankara"]\\nprint(sehirler)',
        sorular: [
          soru('Python listeleri hangi parantezle oluşturulur?', ['()', '[]', '{}', '<>'], 1, 'Listeler köşeli parantezle oluşturulur.'),
          soru('Listede kaç eleman olduğunu ne gösterir?', ['len()', 'int()', 'str()', 'type()'], 0, 'len() eleman sayısını verir.'),
          soru('meyveler = ["Elma", "Armut"] kaç elemanlıdır?', ['1', '2', '3', '0'], 1, 'Listede iki eleman vardır.'),
          soru('Python listeleri değiştirilebilir mi?', ['Evet', 'Hayır', 'Sadece metinler değişir', 'Sadece sayılar değişir'], 0, 'Listeler değiştirilebilir veri yapılarıdır.'),
          soru('Birden fazla veriyi tek değişkende saklamak için ne kullanılır?', ['Liste', 'Yorum', 'Operatör', 'Koşul'], 0, 'Listeler birden fazla elemanı bir arada tutar.'),
        ],
      ),

      // 14. LİSTE İNDEKSLEME VE DİLİMLEME
      Konu(
        baslik: 'Liste Elemanlarına Erişim',
        anlatim: '''
Listedeki elemanlara indeks numarasıyla ulaşılır.

İlk elemanın indeksi 0'dır.
Negatif indeksler sondan başlayarak erişim sağlar.
Dilimleme ile listenin belirli bir bölümü alınabilir.
''',
        kod: '''
renkler = ["Kırmızı", "Mavi", "Yeşil", "Sarı"]

print(renkler[0])
print(renkler[2])
print(renkler[-1])
print(renkler[1:3])
''',
        kodAciklamalari: [
          'renkler: Dört elemanlı liste oluşturur.',
          'renkler[0]: İlk elemanı verir.',
          'renkler[2]: Üçüncü elemanı verir.',
          'renkler[-1]: Son elemanı verir.',
          'renkler[1:3]: 1. indeksten başlar, 3. indeksi dahil etmez.',
        ],
        alistirma: '["Java", "Python", "C#"] listesinin ikinci elemanını yazdır.',
        alistirmaCevabi: 'diller = ["Java", "Python", "C#"]\\nprint(diller[1])',
        sorular: [
          soru('Listelerin ilk indeks numarası kaçtır?', ['1', '0', '-1', '2'], 1, 'Python listelerinde indeks 0 dan başlar.'),
          soru('liste[-1] neyi verir?', ['İlk elemanı', 'İkinci elemanı', 'Son elemanı', 'Listeyi siler'], 2, 'Negatif 1 son elemanı gösterir.'),
          soru('liste[0] hangi elemanı verir?', ['İlk', 'İkinci', 'Son', 'Hiçbirini'], 0, '0 indeksi ilk elemandır.'),
          soru('liste[1:3] hangi indeksleri alır?', ['1 ve 2', '1, 2 ve 3', '0 ve 1', 'Sadece 3'], 0, 'Bitiş indeksi olan 3 dahil edilmez.'),
          soru('İndeks neyi belirtir?', ['Elemanın konumunu', 'Elemanın rengini', 'Liste uzunluğunu', 'Veri türünü'], 0, 'İndeks elemanın listedeki konumudur.'),
        ],
      ),

      // 15. LİSTE METOTLARI
      Konu(
        baslik: 'Liste Metotları',
        anlatim: '''
Liste metotları liste üzerinde işlem yapmamızı sağlar.

append(): Sona eleman ekler.
insert(): Belirtilen konuma eleman ekler.
remove(): Belirtilen değeri siler.
pop(): Belirtilen indeksteki elemanı çıkarır.
sort(): Elemanları sıralar.
reverse(): Elemanların sırasını tersine çevirir.
''',
        kod: '''
sayilar = [30, 10, 20]

sayilar.append(40)
sayilar.insert(1, 15)
sayilar.remove(30)
sayilar.sort()

print(sayilar)
''',
        kodAciklamalari: [
          'sayilar: Başlangıç listesi oluşturulur.',
          'append(40): Listenin sonuna 40 ekler.',
          'insert(1, 15): 1. indekse 15 ekler.',
          'remove(30): 30 değerini siler.',
          'sort(): Sayıları küçükten büyüğe sıralar.',
          'print(): Son listeyi gösterir.',
        ],
        alistirma: 'Bir liste oluştur, sonuna 50 ekle ve listeyi yazdır.',
        alistirmaCevabi: 'sayilar = [10, 20, 30]\\nsayilar.append(50)\\nprint(sayilar)',
        sorular: [
          soru('append() ne yapar?', ['Eleman ekler', 'Listeyi siler', 'Sıralar', 'Eleman arar'], 0, 'append() sona eleman ekler.'),
          soru('remove(20) ne yapar?', ['20 ekler', '20 değerini siler', 'Listeyi sıralar', 'Listeyi kopyalar'], 1, 'remove() belirtilen değeri kaldırır.'),
          soru('sort() ne işe yarar?', ['Sıralama', 'Silme', 'Ekleme', 'Kopyalama'], 0, 'sort() listeyi sıralar.'),
          soru('insert(0, 5) ne yapar?', ['5 değerini ilk konuma ekler', '5 değerini siler', 'Listeyi ters çevirir', 'Listeyi boşaltır'], 0, 'insert() belirtilen indekse eleman ekler.'),
          soru('reverse() ne yapar?', ['Listeyi ters çevirir', 'Listeyi siler', 'Eleman sayısını verir', 'Toplama yapar'], 0, 'reverse() elemanların sırasını tersine çevirir.'),
        ],
      ),

      // 16. DEMETLER
      Konu(
        baslik: 'Demetler (Tuples)',
        anlatim: '''
Demetler birden fazla veriyi bir arada tutar.

Normal parantez () kullanılır.
Demetler oluşturulduktan sonra elemanları değiştirilemez.
İndeks kullanılarak elemanlara ulaşılabilir.
''',
        kod: '''
renkler = ("Mavi", "Yeşil", "Kırmızı")

print(renkler)
print(renkler[0])
print(len(renkler))
''',
        kodAciklamalari: [
          'renkler: Demet değişkenidir.',
          '(): Demet oluşturmak için kullanılır.',
          'renkler[0]: İlk elemanı verir.',
          'len(): Demetin eleman sayısını verir.',
          'Demetler: Oluşturulduktan sonra elemanları değiştirilemez.',
        ],
        alistirma: 'Üç meyveden oluşan bir demet oluştur ve ilk elemanını yazdır.',
        alistirmaCevabi: 'meyveler = ("Elma", "Armut", "Muz")\\nprint(meyveler[0])',
        sorular: [
          soru('Demetler hangi parantezle oluşturulur?', ['[]', '{}', '()', '<>'], 2, 'Demetler normal parantezle oluşturulur.'),
          soru('Demetler oluşturulduktan sonra değiştirilebilir mi?', ['Evet', 'Hayır', 'Sadece sayılar değişir', 'Sadece metinler değişir'], 1, 'Demetler değiştirilemez veri yapılarıdır.'),
          soru('Demet elemanına nasıl erişilir?', ['İndeksle', 'Sadece input ile', 'Sadece döngüyle', 'Erişilemez'], 0, 'Demetlerde indeks kullanılır.'),
          soru('len(demet) ne verir?', ['Eleman sayısını', 'İlk elemanı', 'Son elemanı', 'Veri türünü'], 0, 'len() eleman sayısını verir.'),
          soru('Tuple Türkçede hangi yapıdır?', ['Liste', 'Demet', 'Sözlük', 'Küme'], 1, 'Tuple demet anlamına gelir.'),
        ],
      ),

      // 17. SÖZLÜKLER
      Konu(
        baslik: 'Sözlükler (Dictionaries)',
        anlatim: '''
Sözlükler verileri anahtar ve değer şeklinde saklar.

Süslü parantez {} kullanılır.
Her anahtar bir değere karşılık gelir.
Anahtarlar benzersiz olmalıdır.
''',
        kod: '''
ogrenci = {
    "isim": "Ayşe",
    "yas": 20,
    "bolum": "Yazılım"
}

print(ogrenci["isim"])
print(ogrenci["yas"])
''',
        kodAciklamalari: [
          'ogrenci: Sözlük değişkenidir.',
          '{}: Sözlük oluşturmak için kullanılır.',
          '"isim": "Ayşe": Anahtar ve değer eşleşmesidir.',
          '"yas": 20: Yaş anahtarına 20 değeri atanır.',
          'ogrenci["isim"]: İsim anahtarının değerini verir.',
        ],
        alistirma: 'kitap isimli sözlük oluştur. Kitabın adı ve yazarını sakla.',
        alistirmaCevabi: 'kitap = {"ad": "Kürk Mantolu Madonna", "yazar": "Sabahattin Ali"}\\nprint(kitap)',
        sorular: [
          soru('Sözlükler hangi parantezle oluşturulur?', ['[]', '()', '{}', '<>'], 2, 'Sözlükler süslü parantezle oluşturulur.'),
          soru('Sözlükler verileri nasıl saklar?', ['Anahtar-değer', 'Sadece indeks', 'Sadece sayı', 'Rastgele'], 0, 'Sözlüklerde her anahtar bir değere karşılık gelir.'),
          soru('ogrenci["isim"] ne verir?', ['Anahtarın değerini', 'Listenin uzunluğunu', 'Sözlüğü siler', 'Hata verir'], 0, 'isim anahtarının karşılığındaki değeri verir.'),
          soru('Sözlükte anahtarlar benzersiz olmalı mıdır?', ['Evet', 'Hayır', 'Sadece sayılar', 'Sadece metinler'], 0, 'Sözlükte anahtarlar benzersizdir.'),
          soru('Dictionary Türkçede ne demektir?', ['Liste', 'Demet', 'Sözlük', 'Küme'], 2, 'Dictionary sözlük anlamına gelir.'),
        ],
      ),

      // 18. KÜMELER
      Konu(
        baslik: 'Kümeler (Sets)',
        anlatim: '''
Kümeler birden fazla veriyi saklar ancak aynı elemanı tekrar etmez.

Süslü parantez {} ile oluşturulur.
Küme elemanları sıralı değildir.
add(): Eleman ekler.
remove(): Eleman siler.
''',
        kod: '''
sayilar = {1, 2, 3, 3, 4}

sayilar.add(5)
sayilar.remove(2)

print(sayilar)
print(len(sayilar))
''',
        kodAciklamalari: [
          'sayilar: Küme oluşturur.',
          '3 değeri iki kez yazılsa da kümede bir kez bulunur.',
          'add(5): Kümeye 5 ekler.',
          'remove(2): 2 değerini siler.',
          'len(): Kümenin eleman sayısını verir.',
        ],
        alistirma: '1, 2, 2, 3 değerlerinden bir küme oluştur ve yazdır.',
        alistirmaCevabi: 'sayilar = {1, 2, 2, 3}\\nprint(sayilar)',
        sorular: [
          soru('Kümeler aynı elemanı tekrar saklar mı?', ['Evet', 'Hayır', 'Sadece metinleri', 'Sadece sayıları'], 1, 'Kümelerde tekrar eden elemanlar tek kez tutulur.'),
          soru('Kümeye eleman eklemek için ne kullanılır?', ['append()', 'add()', 'insert()', 'push()'], 1, 'add() kümeye eleman ekler.'),
          soru('remove() ne yapar?', ['Eleman siler', 'Eleman ekler', 'Sıralar', 'Kopyalar'], 0, 'remove() belirtilen elemanı siler.'),
          soru('Set Türkçede ne demektir?', ['Liste', 'Demet', 'Küme', 'Sözlük'], 2, 'Set küme anlamına gelir.'),
          soru('Kümeler sıralı mıdır?', ['Evet', 'Hayır', 'Her zaman küçükten büyüğe', 'Her zaman alfabetik'], 1, 'Kümeler sıralı bir veri yapısı değildir.'),
        ],
      ),

      // 19. FONKSİYON TANIMLAMA
      Konu(
        baslik: 'Fonksiyonlar',
        anlatim: '''
Fonksiyonlar belirli bir işi yapan kod bloklarıdır.

def anahtar kelimesiyle tanımlanır.
Fonksiyonun içindeki kodlar girintili yazılır.
Fonksiyon çağrıldığında çalışır.
''',
        kod: '''
def selamla():
    print("Merhaba!")

selamla()
selamla()
''',
        kodAciklamalari: [
          'def: Fonksiyon tanımlar.',
          'selamla: Fonksiyonun adıdır.',
          '(): Fonksiyon parantezleridir.',
          'print(): Fonksiyon çalışınca mesajı gösterir.',
          'selamla(): Fonksiyonu çağırır.',
        ],
        alistirma: 'merhaba isimli fonksiyon oluştur ve ekrana Python öğreniyorum yazdır.',
        alistirmaCevabi: 'def merhaba():\\n    print("Python öğreniyorum")\\n\\nmerhaba()',
        sorular: [
          soru('Fonksiyon tanımlamak için hangi kelime kullanılır?', ['class', 'def', 'for', 'if'], 1, 'def fonksiyon tanımlamak için kullanılır.'),
          soru('Fonksiyon nasıl çalıştırılır?', ['Adı çağrılarak', 'Silinerek', 'Yorum yapılarak', 'Sadece kaydedilerek'], 0, 'Fonksiyon adı ve parantezleriyle çağrılır.'),
          soru('Fonksiyonlar ne sağlar?', ['Kodları tekrar kullanmayı', 'Bilgisayarı kapatmayı', 'İnternet açmayı', 'Dosya silmeyi'], 0, 'Fonksiyonlar kod tekrarını azaltır.'),
          soru('Fonksiyon içindeki kodlar nasıl yazılır?', ['Girintili', 'Tırnak içinde', 'Tamamen büyük harfle', 'Girintisiz olmak zorunda'], 0, 'Fonksiyon gövdesi girintili yazılır.'),
          soru('selamla() ifadesi ne yapar?', ['Fonksiyonu çağırır', 'Fonksiyonu siler', 'Değişken oluşturur', 'Liste oluşturur'], 0, 'Parantezle fonksiyon çağrılır.'),
        ],
      ),

      // 20. FONKSİYON PARAMETRELERİ
      Konu(
        baslik: 'Fonksiyon Parametreleri',
        anlatim: '''
Parametreler fonksiyonlara dışarıdan bilgi göndermemizi sağlar.

Fonksiyon tanımlanırken parametre yazılır.
Fonksiyon çağrılırken gönderilen gerçek değere argüman denir.
''',
        kod: '''
def selamla(isim):
    print("Merhaba", isim)

selamla("Ayşe")
selamla("Mehmet")
''',
        kodAciklamalari: [
          'def: Fonksiyon tanımlar.',
          'isim: Fonksiyonun parametresidir.',
          'print(): Parametreyi ekrana yazdırır.',
          'selamla("Ayşe"): Ayşe argümanıyla fonksiyonu çağırır.',
          'Fonksiyon: Farklı değerlerle tekrar kullanılabilir.',
        ],
        alistirma: 'iki sayıyı parametre olarak alan ve toplamını yazdıran fonksiyon oluştur.',
        alistirmaCevabi: 'def topla(a, b):\\n    print(a + b)\\n\\ntopla(5, 3)',
        sorular: [
          soru('Parametre ne işe yarar?', ['Fonksiyona bilgi gönderir', 'Programı kapatır', 'Listeyi siler', 'Ekranı temizler'], 0, 'Parametre fonksiyona veri aktarır.'),
          soru('def topla(a, b) ifadesinde parametreler hangileridir?', ['topla', 'a ve b', 'def', 'print'], 1, 'a ve b fonksiyon parametreleridir.'),
          soru('topla(5, 3) çağrısında argümanlar nelerdir?', ['a ve b', '5 ve 3', 'topla', 'def'], 1, '5 ve 3 fonksiyona gönderilen değerlerdir.'),
          soru('Bir fonksiyon birden fazla parametre alabilir mi?', ['Evet', 'Hayır', 'Sadece bir tane', 'Sadece metin'], 0, 'Fonksiyonlar birden fazla parametre alabilir.'),
          soru('Parametreler nerede belirtilir?', ['Fonksiyon tanımında', 'Sadece print içinde', 'Dosya sonunda', 'Yorum satırında'], 0, 'Parametreler fonksiyon tanımlanırken parantez içinde yazılır.'),
        ],
      ),

      // 21. RETURN
      Konu(
        baslik: 'return Kullanımı',
        anlatim: '''
return, fonksiyonun sonucunu geri döndürür.

Fonksiyonun ürettiği değeri başka bir değişkende saklayabiliriz.
return çalıştığında fonksiyonun o anki çalışması sona erer.
''',
        kod: '''
def topla(a, b):
    sonuc = a + b
    return sonuc

toplam = topla(10, 5)
print(toplam)
''',
        kodAciklamalari: [
          'def topla(a, b): İki parametreli fonksiyon oluşturur.',
          'sonuc = a + b: Sayıları toplar.',
          'return sonuc: Sonucu fonksiyon dışına gönderir.',
          'toplam: Dönen değeri saklar.',
          'print(toplam): Sonucu ekrana yazdırır.',
        ],
        alistirma: 'Bir sayının karesini hesaplayıp return ile döndüren fonksiyon oluştur.',
        alistirmaCevabi: 'def kare(sayi):\\n    return sayi * sayi\\n\\nprint(kare(4))',
        sorular: [
          soru('return ne işe yarar?', ['Değer döndürür', 'Liste siler', 'Döngü başlatır', 'Veri alır'], 0, 'return fonksiyondan değer döndürür.'),
          soru('return çalışınca ne olur?', ['Fonksiyonun çalışması sona erer', 'Yeni döngü başlar', 'Program yeniden açılır', 'Liste oluşur'], 0, 'return fonksiyonun o anki çalışmasını bitirir.'),
          soru('return ile dönen değer saklanabilir mi?', ['Evet', 'Hayır', 'Sadece metin saklanır', 'Sadece sayı saklanır'], 0, 'Dönen değer bir değişkene atanabilir.'),
          soru('return 10 ifadesi ne döndürür?', ['10', '0', 'None', 'Hata'], 0, 'Fonksiyon 10 değerini döndürür.'),
          soru('print() ile return aynı şey midir?', ['Evet', 'Hayır', 'Sadece sayılarda', 'Sadece metinlerde'], 1, 'print ekrana yazdırır, return değer döndürür.'),
        ],
      ),

      // 22. VARSAYILAN PARAMETRELER
      Konu(
        baslik: 'Varsayılan Parametreler',
        anlatim: '''
Fonksiyon parametrelerine varsayılan değer verilebilir.

Fonksiyon çağrılırken değer gönderilmezse varsayılan değer kullanılır.
İstenirse varsayılan değer çağrılırken değiştirilebilir.
''',
        kod: '''
def selamla(isim="Misafir"):
    print("Merhaba", isim)

selamla()
selamla("Ayşe")
''',
        kodAciklamalari: [
          'isim="Misafir": Varsayılan parametre değeridir.',
          'selamla(): Değer gönderilmediği için Misafir kullanılır.',
          'selamla("Ayşe"): Varsayılan değer yerine Ayşe kullanılır.',
          'print(): Selamlama mesajını yazdırır.',
        ],
        alistirma: 'Varsayılan olarak 18 yaşını kullanan bir bilgi fonksiyonu oluştur.',
        alistirmaCevabi: 'def bilgi(yas=18):\\n    print(yas)\\n\\nbilgi()',
        sorular: [
          soru('Varsayılan parametre nedir?', ['Önceden belirlenmiş değer', 'Döngü', 'Liste', 'Hata mesajı'], 0, 'Varsayılan parametreye önceden değer verilir.'),
          soru('selamla() çağrısında isim gönderilmezse ne olur?', ['Varsayılan değer kullanılır', 'Program kapanır', 'Liste oluşur', 'Her zaman hata verir'], 0, 'Değer gönderilmezse varsayılan değer kullanılır.'),
          soru('Varsayılan değer çağrılırken değiştirilebilir mi?', ['Evet', 'Hayır', 'Sadece sayılar', 'Sadece metinler'], 0, 'Fonksiyona yeni değer gönderilebilir.'),
          soru('def bilgi(yas=18) ifadesinde 18 nedir?', ['Parametre adı', 'Varsayılan değer', 'Fonksiyon adı', 'Döngü sayısı'], 1, '18 parametrenin varsayılan değeridir.'),
          soru('Varsayılan parametreler ne sağlar?', ['Fonksiyonu esnek kullanmayı', 'Programı silmeyi', 'Döngüyü durdurmayı', 'Veri tabanı oluşturmayı'], 0, 'Fonksiyonun farklı çağrılarda kullanılmasını kolaylaştırır.'),
        ],
      ),

      // 23. DEĞİŞKEN KAPSAMI
      Konu(
        baslik: 'Yerel ve Global Değişkenler',
        anlatim: '''
Global değişkenler fonksiyonların dışında tanımlanır.
Yerel değişkenler fonksiyonların içinde tanımlanır.

Yerel değişken genellikle yalnızca tanımlandığı fonksiyon içinde kullanılabilir.
''',
        kod: '''
isim = "Ayşe"

def yazdir():
    yas = 20
    print(isim)
    print(yas)

yazdir()
''',
        kodAciklamalari: [
          'isim: Fonksiyon dışında tanımlandığı için global değişkendir.',
          'def yazdir(): Fonksiyon oluşturur.',
          'yas = 20: Fonksiyon içinde tanımlanan yerel değişkendir.',
          'print(isim): Global değişkene erişir.',
          'print(yas): Fonksiyon içindeki yerel değişkene erişir.',
          'yazdir(): Fonksiyonu çalıştırır.',
        ],
        alistirma: 'Fonksiyon dışında sehir değişkeni oluştur ve bir fonksiyon içinde yazdır.',
        alistirmaCevabi: 'sehir = "Muş"\\ndef goster():\\n    print(sehir)\\n\\ngoster()',
        sorular: [
          soru('Global değişken nerede tanımlanır?', ['Fonksiyon dışında', 'Sadece döngüde', 'Sadece if içinde', 'Yalnızca sınıfta'], 0, 'Global değişken fonksiyonların dışında tanımlanır.'),
          soru('Yerel değişken nerede tanımlanır?', ['Fonksiyon içinde', 'Her zaman dosya başında', 'Sadece yorumda', 'Sadece listede'], 0, 'Yerel değişken fonksiyon içinde tanımlanır.'),
          soru('yas = 20 fonksiyon içinde tanımlanmışsa ne tür değişkendir?', ['Global', 'Yerel', 'Sabit', 'Liste'], 1, 'Fonksiyon içindeki değişken yereldir.'),
          soru('Global değişken fonksiyon içinde okunabilir mi?', ['Evet', 'Hayır', 'Sadece sayılar', 'Sadece metinler'], 0, 'Global değişken fonksiyon içinden okunabilir.'),
          soru('Yerel değişken genellikle nerede kullanılabilir?', ['Tanımlandığı fonksiyonda', 'Her dosyada', 'İnternette', 'Her programda'], 0, 'Yerel değişkenin kapsamı tanımlandığı fonksiyondur.'),
        ],
      ),

      // 24. LAMBDA FONKSİYONLARI
      Konu(
        baslik: 'Lambda Fonksiyonları',
        anlatim: '''
Lambda, kısa ve tek ifadeli fonksiyonlar oluşturmak için kullanılır.

lambda anahtar kelimesiyle yazılır.
Birden fazla parametre alabilir.
Sonucu otomatik olarak ifade üzerinden döndürür.
''',
        kod: '''
topla = lambda a, b: a + b
kare = lambda sayi: sayi * sayi

print(topla(4, 6))
print(kare(5))
''',
        kodAciklamalari: [
          'lambda: Kısa fonksiyon oluşturur.',
          'a, b: Fonksiyonun parametreleridir.',
          'a + b: Fonksiyonun hesapladığı ifadedir.',
          'topla(4, 6): Fonksiyona 4 ve 6 gönderir.',
          'kare(5): 5 sayısının karesini hesaplar.',
        ],
        alistirma: 'Bir sayının iki katını hesaplayan lambda fonksiyonu oluştur.',
        alistirmaCevabi: 'iki_kat = lambda sayi: sayi * 2\\nprint(iki_kat(5))',
        sorular: [
          soru('Lambda ne için kullanılır?', ['Kısa fonksiyonlar', 'Liste silme', 'Dosya açma', 'Döngü bitirme'], 0, 'Lambda kısa fonksiyonlar oluşturur.'),
          soru('Lambda hangi kelimeyle yazılır?', ['def', 'lambda', 'class', 'return'], 1, 'lambda anahtar kelimesi kullanılır.'),
          soru('lambda x: x * 2 ifadesi ne hesaplar?', ['x in iki katını', 'x in karesini', 'x i siler', 'x i metne çevirir'], 0, 'x değerini 2 ile çarpar.'),
          soru('Lambda birden fazla parametre alabilir mi?', ['Evet', 'Hayır', 'Sadece iki tane', 'Sadece metin'], 0, 'Birden fazla parametre alabilir.'),
          soru('Lambda fonksiyonları genellikle nasıldır?', ['Kısa ve tek ifadeli', 'Her zaman yüzlerce satır', 'Sadece döngü', 'Sadece sınıf'], 0, 'Lambda kısa ifadeli fonksiyonlar için kullanılır.'),
        ],
      ),

      // 25. STRING İŞLEMLERİ
      Konu(
        baslik: 'String İndeksleme ve Dilimleme',
        anlatim: '''
String, metinleri temsil eder.

Metinlerde de indeks kullanılır.
İlk karakterin indeksi 0'dır.
Negatif indeksler sondan erişim sağlar.
Dilimleme ile metnin bir bölümü alınabilir.
''',
        kod: '''
metin = "Python"

print(metin[0])
print(metin[2])
print(metin[-1])
print(metin[0:3])
''',
        kodAciklamalari: [
          'metin: String değişkenidir.',
          'metin[0]: İlk karakteri verir.',
          'metin[2]: Üçüncü karakteri verir.',
          'metin[-1]: Son karakteri verir.',
          'metin[0:3]: 0, 1 ve 2 indekslerindeki karakterleri alır.',
        ],
        alistirma: 'Programlama metninin ilk üç karakterini yazdır.',
        alistirmaCevabi: 'metin = "Programlama"\\nprint(metin[0:3])',
        sorular: [
          soru('"Python"[0] sonucu nedir?', ['P', 'y', 't', 'n'], 0, 'İlk karakter P harfidir.'),
          soru('"Python"[-1] sonucu nedir?', ['P', 'y', 'n', 'o'], 2, 'Negatif 1 son karakteri verir.'),
          soru('"Python"[0:2] sonucu nedir?', ['Pyt', 'Py', 'yth', 'Python'], 1, 'Bitiş indeksi dahil edilmez.'),
          soru('String neyi temsil eder?', ['Metni', 'Sadece tam sayıyı', 'Kümeyi', 'Sözlüğü'], 0, 'String metin veri türüdür.'),
          soru('String indeksleri kaçtan başlar?', ['1', '0', '-1', '2'], 1, 'İlk karakterin indeksi 0 dır.'),
        ],
      ),

      // 26. STRING METOTLARI VE FORMATLAMA
      Konu(
        baslik: 'String Metotları ve Formatlama',
        anlatim: '''
String metotları metinler üzerinde işlem yapar.

upper(): Harfleri büyütür.
lower(): Harfleri küçültür.
strip(): Baş ve sondaki boşlukları temizler.
replace(): Metindeki bir ifadeyi değiştirir.
split(): Metni parçalara ayırır.
f-string: Değişkenleri metin içinde kullanmayı sağlar.
''',
        kod: '''
metin = "  Python Öğreniyorum  "

print(metin.strip())
print(metin.upper())
print(metin.lower())
print(metin.replace("Python", "Java"))

isim = "Ayşe"
print(f"Merhaba {isim}")
''',
        kodAciklamalari: [
          'metin: Boşluk içeren metin değişkenidir.',
          'strip(): Baş ve sondaki boşlukları kaldırır.',
          'upper(): Harfleri büyük yapar.',
          'lower(): Harfleri küçük yapar.',
          'replace(): Belirtilen metni başka metinle değiştirir.',
          'f-string: Değişkeni metin içine yerleştirir.',
        ],
        alistirma: 'isim değişkenine bir isim yaz ve f-string kullanarak Merhaba mesajı oluştur.',
        alistirmaCevabi: 'isim = "Ayşe"\\nprint(f"Merhaba {isim}")',
        sorular: [
          soru('upper() ne yapar?', ['Büyük harfe çevirir', 'Küçük harfe çevirir', 'Siler', 'Böler'], 0, 'upper() metni büyük harfe çevirir.'),
          soru('lower() ne yapar?', ['Büyük harfe çevirir', 'Küçük harfe çevirir', 'Sayıya çevirir', 'Sıralar'], 1, 'lower() metni küçük harfe çevirir.'),
          soru('strip() ne işe yarar?', ['Baş ve sondaki boşlukları kaldırır', 'Metni siler', 'Metni büyütür', 'Sayı toplar'], 0, 'strip() baştaki ve sondaki boşlukları temizler.'),
          soru('replace() ne yapar?', ['Metni değiştirir', 'Metni siler', 'Liste oluşturur', 'Sayı böler'], 0, 'replace() metindeki bir ifadeyi değiştirir.'),
          soru('f-string hangi amaçla kullanılır?', ['Değişkenleri metin içine yerleştirmek', 'Liste silmek', 'Döngü oluşturmak', 'Dosya kapatmak'], 0, 'f-string metin içinde değişken kullanmayı sağlar.'),
        ],
      ),

      // 27. İÇ İÇE LİSTELER
      Konu(
        baslik: 'İç İçe Listeler',
        anlatim: '''
Bir listenin içinde başka listeler bulunabilir.
Bu yapılara iç içe listeler denir.
Tablo benzeri verileri saklamak için kullanılabilir.
Elemanlara ulaşırken birden fazla indeks kullanılır.
''',
        kod: '''
ogrenciler = [
    ["Ayşe", 85],
    ["Mehmet", 90],
    ["Zeynep", 75]
]

print(ogrenciler[0])
print(ogrenciler[0][0])
print(ogrenciler[1][1])
''',
        kodAciklamalari: [
          'ogrenciler: İç içe liste oluşturur.',
          'Her iç liste bir öğrencinin bilgilerini tutar.',
          'ogrenciler[0]: İlk öğrencinin bilgilerini verir.',
          'ogrenciler[0][0]: İlk öğrencinin ismini verir.',
          'ogrenciler[1][1]: İkinci öğrencinin notunu verir.',
        ],
        alistirma: 'İki öğrencinin isim ve notlarını içeren iç içe liste oluştur.',
        alistirmaCevabi: 'ogrenciler = [["Ali", 80], ["Ece", 95]]\\nprint(ogrenciler)',
        sorular: [
          soru('İç içe liste nedir?', ['Liste içinde liste', 'Sadece sayı', 'Bir fonksiyon', 'Bir döngü'], 0, 'Bir listenin içinde başka listeler bulunabilir.'),
          soru('ogrenciler[0][0] neyi verir?', ['İlk listenin ilk elemanını', 'İkinci listenin ilk elemanını', 'Son elemanı', 'Listenin tamamını'], 0, 'İlk indeks iç listeyi, ikinci indeks elemanı seçer.'),
          soru('İç içe listeler hangi amaçla kullanılabilir?', ['Tablo benzeri veriler', 'Sadece metin silme', 'Program kapatma', 'İnternet bağlantısı'], 0, 'Satır ve sütun benzeri verileri saklayabilir.'),
          soru('ogrenciler[1] hangi listeyi verir?', ['İlk', 'İkinci', 'Üçüncü', 'Hiçbirini'], 1, 'İndeks 1 ikinci elemanı gösterir.'),
          soru('İç içe listelerde kaç indeks kullanılabilir?', ['Birden fazla', 'Sadece bir', 'Hiç', 'Her zaman sıfır'], 0, 'İç içe yapılarda birden fazla indeks kullanılabilir.'),
        ],
      ),

      // 28. LİSTE ÜRETİMİ
      Konu(
        baslik: 'List Comprehension',
        anlatim: '''
List comprehension, kısa yoldan yeni liste oluşturmamızı sağlar.

Bir döngü kullanarak liste elemanları üretilebilir.
İstenirse koşul da eklenebilir.
''',
        kod: '''
sayilar = [1, 2, 3, 4, 5]

kareler = [sayi * sayi for sayi in sayilar]
ciftler = [sayi for sayi in sayilar if sayi % 2 == 0]

print(kareler)
print(ciftler)
''',
        kodAciklamalari: [
          'sayilar: Kaynak listeyi oluşturur.',
          'kareler: Her sayının karesini içeren yeni listedir.',
          'for sayi in sayilar: Listedeki elemanları sırayla alır.',
          'sayi * sayi: Sayının karesini hesaplar.',
          'if sayi % 2 == 0: Sadece çift sayıları seçer.',
          'ciftler: Koşula uyan elemanlardan oluşur.',
        ],
        alistirma: '1 ile 5 arasındaki sayıların iki katını içeren liste oluştur.',
        alistirmaCevabi: 'sonuclar = [sayi * 2 for sayi in range(1, 6)]\\nprint(sonuclar)',
        sorular: [
          soru('List comprehension ne sağlar?', ['Kısa liste oluşturma', 'Dosya silme', 'Program kapatma', 'Veri tabanı kurma'], 0, 'List comprehension kısa yoldan liste üretir.'),
          soru('for sayi in sayilar ne yapar?', ['Elemanları sırayla alır', 'Listeyi siler', 'Listeyi kapatır', 'Sayıları toplar'], 0, 'Döngü elemanları sırayla işler.'),
          soru('sayi % 2 == 0 koşulu neyi seçer?', ['Çift sayıları', 'Tek sayıları', 'Negatifleri', 'Metinleri'], 0, '2 ile bölümünden kalan 0 olan sayılar çifttir.'),
          soru('[x * 2 for x in [1, 2]] sonucu nedir?', ['[1, 2]', '[2, 4]', '[2, 2]', '[1, 4]'], 1, 'Her eleman 2 ile çarpılır.'),
          soru('List comprehension içinde koşul kullanılabilir mi?', ['Evet', 'Hayır', 'Sadece metinde', 'Sadece sözlükte'], 0, 'Liste üretirken if koşulu eklenebilir.'),
        ],
      ),

      // 29. ENUMERATE VE ZIP
      Konu(
        baslik: 'enumerate ve zip',
        anlatim: '''
enumerate() döngü sırasında elemanla birlikte indeksini verir.

zip() birden fazla listeyi eşleştirerek birlikte dolaşmayı sağlar.
''',
        kod: '''
isimler = ["Ayşe", "Mehmet", "Ece"]
notlar = [85, 90, 95]

for indeks, isim in enumerate(isimler):
    print(indeks, isim)

for isim, notu in zip(isimler, notlar):
    print(isim, notu)
''',
        kodAciklamalari: [
          'isimler: İsimleri tutan listedir.',
          'notlar: Notları tutan listedir.',
          'enumerate(): Elemanla birlikte indeksini verir.',
          'indeks: Elemanın sıra numarasını tutar.',
          'zip(): İki listenin elemanlarını eşleştirir.',
          'isim ve notu: Eşleşen değerleri tutar.',
        ],
        alistirma: 'İki isimden oluşan listeyi enumerate() ile indeksleriyle yazdır.',
        alistirmaCevabi: 'isimler = ["Ali", "Ece"]\\nfor indeks, isim in enumerate(isimler):\\n    print(indeks, isim)',
        sorular: [
          soru('enumerate() ne sağlar?', ['İndeks ve eleman', 'Sadece toplam', 'Dosya açma', 'Sıralama'], 0, 'enumerate elemanla birlikte indeksini verir.'),
          soru('zip() ne işe yarar?', ['Listeleri eşleştirir', 'Listeyi siler', 'Sayıları böler', 'Metni büyütür'], 0, 'zip birden fazla diziyi birlikte dolaşmayı sağlar.'),
          soru('enumerate() varsayılan olarak hangi indeksten başlar?', ['0', '1', '2', '-1'], 0, 'Varsayılan başlangıç indeksi 0 dır.'),
          soru('zip() iki listeyi nasıl işler?', ['Karşılıklı elemanları eşleştirir', 'Hepsini siler', 'Sadece ilk listeyi alır', 'Rastgele sıralar'], 0, 'Listelerin aynı sıradaki elemanlarını eşleştirir.'),
          soru('for i, isim in enumerate(isimler) ifadesinde i nedir?', ['İndeks', 'Metin', 'Liste', 'Fonksiyon'], 0, 'i elemanın indeksini tutar.'),
        ],
      ),

      // 30. MODÜLLER
      Konu(
        baslik: 'Modüller ve import',
        anlatim: '''
Modüller, Python kodlarını farklı dosyalarda veya hazır paketlerde düzenlememizi sağlar.

import komutuyla modül projeye dahil edilir.
Modüller hazır fonksiyon ve araçlar sunabilir.
''',
        kod: '''
import math

print(math.sqrt(25))
print(math.pi)

import random

print(random.randint(1, 10))
''',
        kodAciklamalari: [
          'import: Modülü programa dahil eder.',
          'math: Matematik işlemleri için hazır modüldür.',
          'math.sqrt(25): 25 sayısının karekökünü hesaplar.',
          'math.pi: Pi sayısını verir.',
          'random: Rastgele değer üretmek için kullanılır.',
          'randint(1, 10): 1 ile 10 arasında tam sayı üretir.',
        ],
        alistirma: 'math modülünü kullanarak 36 sayısının karekökünü yazdır.',
        alistirmaCevabi: 'import math\\nprint(math.sqrt(36))',
        sorular: [
          soru('import ne işe yarar?', ['Modülü dahil eder', 'Dosyayı siler', 'Döngü oluşturur', 'Sayı toplar'], 0, 'import modülü programa dahil eder.'),
          soru('math modülü hangi işlemler için kullanılır?', ['Matematik', 'Resim çizme', 'Dosya silme', 'İnternet tarama'], 0, 'math matematiksel araçlar sağlar.'),
          soru('math.sqrt(25) sonucu nedir?', ['25', '10', '5', '2'], 2, '25 sayısının karekökü 5 tir.'),
          soru('random modülü ne işe yarar?', ['Rastgele değer üretir', 'Metin siler', 'Dosya kapatır', 'Liste oluşturmayı engeller'], 0, 'random rastgele değerler üretir.'),
          soru('randint(1, 10) ne üretir?', ['1 ile 10 arasında tam sayı', 'Sadece 1', 'Sadece 10', 'Ondalıklı sayı zorunlu'], 0, 'randint belirtilen sınırlar dahilinde tam sayı üretir.'),
        ],
      ),

      // 31. HAZIR MODÜLLER
      Konu(
        baslik: 'math, random ve datetime',
        anlatim: '''
Python bazı hazır modüllerle birlikte gelir.

math: Matematik işlemleri.
random: Rastgele değerler.
datetime: Tarih ve saat işlemleri.

Bu modüller import ile kullanılabilir.
''',
        kod: '''
import math
import random
from datetime import date

print(math.ceil(4.2))
print(random.choice(["Kırmızı", "Mavi", "Yeşil"]))
print(date.today())
''',
        kodAciklamalari: [
          'import math: Matematik modülünü ekler.',
          'import random: Rastgele seçim modülünü ekler.',
          'from datetime import date: datetime içinden date aracını alır.',
          'math.ceil(4.2): Sayıyı yukarı yuvarlar.',
          'random.choice(): Listeden rastgele eleman seçer.',
          'date.today(): Bugünün tarihini verir.',
        ],
        alistirma: 'random modülünü kullanarak 1 ile 6 arasında rastgele sayı üret.',
        alistirmaCevabi: 'import random\\nprint(random.randint(1, 6))',
        sorular: [
          soru('math.ceil(4.2) sonucu nedir?', ['4', '5', '4.2', '6'], 1, 'ceil sayıyı yukarı yuvarlar.'),
          soru('random.choice() ne yapar?', ['Rastgele eleman seçer', 'Listeyi siler', 'Sayıları toplar', 'Tarihi verir'], 0, 'choice verilen koleksiyondan rastgele eleman seçer.'),
          soru('date.today() ne verir?', ['Bugünün tarihi', 'Yarının tarihi', 'Saat', 'Rastgele sayı'], 0, 'today bugünün tarihini verir.'),
          soru('datetime hangi işlemlerde kullanılır?', ['Tarih ve saat', 'Sadece toplama', 'Dosya silme', 'Resim düzenleme'], 0, 'datetime tarih ve saat işlemlerini sağlar.'),
          soru('random.randint(1, 6) kaç değer aralığındadır?', ['1 ile 6 dahil', 'Sadece 1', '0 ile 1', 'Sadece 6'], 0, 'randint başlangıç ve bitiş değerlerini dahil eder.'),
        ],
      ),

      // 32. HATA YÖNETİMİ
      Konu(
        baslik: 'try ve except',
        anlatim: '''
Program çalışırken beklenmeyen hatalar oluşabilir.

try: Hata oluşabilecek kodu içerir.
except: Hata oluşursa çalışır.
else: Hata oluşmazsa çalışır.
finally: Hata olsa da olmasa da çalışır.
''',
        kod: '''
try:
    sayi = int(input("Bir sayı girin: "))
    print(10 / sayi)
except ValueError:
    print("Lütfen sayı girin.")
except ZeroDivisionError:
    print("Sıfıra bölme yapılamaz.")
finally:
    print("İşlem tamamlandı.")
''',
        kodAciklamalari: [
          'try: Hata oluşabilecek kodu çalıştırır.',
          'int(): Girilen değeri tam sayıya dönüştürür.',
          'except ValueError: Sayıya dönüştürülemeyen girişte çalışır.',
          'except ZeroDivisionError: Sıfıra bölme hatasında çalışır.',
          'finally: İşlem sonunda çalışır.',
        ],
        alistirma: 'Bir metni int() ile dönüştürmeyi try-except içinde dene.',
        alistirmaCevabi: 'try:\\n    sayi = int("abc")\\nexcept ValueError:\\n    print("Geçersiz sayı")',
        sorular: [
          soru('try ne işe yarar?', ['Hata oluşabilecek kodu çalıştırır', 'Programı siler', 'Liste oluşturur', 'Sayı sıralar'], 0, 'try hata ihtimali bulunan kodu içerir.'),
          soru('except ne yapar?', ['Hatayı yakalar', 'Döngü oluşturur', 'Dosya açar', 'Sayı toplar'], 0, 'except belirli hataları yakalamak için kullanılır.'),
          soru('ValueError ne zaman oluşabilir?', ['Uygun olmayan tür dönüşümünde', 'Sayı toplandığında', 'print kullanıldığında', 'Liste oluşturulduğunda'], 0, 'Örneğin abc metnini int yapmaya çalışmak ValueError oluşturur.'),
          soru('finally ne zaman çalışır?', ['İşlem sonunda', 'Sadece hata varsa', 'Sadece hata yoksa', 'Hiçbir zaman'], 0, 'finally normalde her durumda çalışır.'),
          soru('Sıfıra bölme hatasının adı nedir?', ['ValueError', 'ZeroDivisionError', 'NameError', 'TypeError'], 1, 'Sıfıra bölme ZeroDivisionError oluşturur.'),
        ],
      ),

      // 33. RAISE VE ÖZEL HATALAR
      Konu(
        baslik: 'raise ile Hata Oluşturma',
        anlatim: '''
raise komutu programcı tarafından hata oluşturmak için kullanılır.

Belirli koşullar sağlanmadığında işlemi durdurabilir.
Hata mesajı açıklayıcı olmalıdır.
''',
        kod: '''
def yas_kontrol(yas):
    if yas < 0:
        raise ValueError("Yaş negatif olamaz.")
    return yas

try:
    print(yas_kontrol(-5))
except ValueError as hata:
    print(hata)
''',
        kodAciklamalari: [
          'def yas_kontrol(yas): Fonksiyon oluşturur.',
          'if yas < 0: Yaşın negatif olup olmadığını kontrol eder.',
          'raise ValueError: Belirlenen koşulda hata oluşturur.',
          'return yas: Geçerli değeri geri döndürür.',
          'except: Oluşturulan hatayı yakalar.',
          'print(hata): Hata mesajını gösterir.',
        ],
        alistirma: 'Sayı negatifse ValueError oluşturan bir fonksiyon yaz.',
        alistirmaCevabi: 'def kontrol(sayi):\\n    if sayi < 0:\\n        raise ValueError("Sayı negatif olamaz.")',
        sorular: [
          soru('raise ne işe yarar?', ['Hata oluşturur', 'Liste sıralar', 'Dosya açar', 'Sayı toplar'], 0, 'raise programcı tarafından hata oluşturur.'),
          soru('ValueError hangi tür hatadır?', ['Değer hatası', 'Dosya hatası', 'Bağlantı hatası', 'Sözdizimi hatası'], 0, 'ValueError uygun olmayan değer kullanıldığında oluşabilir.'),
          soru('raise neden kullanılır?', ['Geçersiz durumları bildirmek', 'Programı güzelleştirmek', 'Liste oluşturmak', 'Metin büyütmek'], 0, 'Beklenmeyen veya geçersiz durumları bildirmek için kullanılır.'),
          soru('except ValueError as hata ifadesinde hata nedir?', ['Hata nesnesini tutan değişken', 'Fonksiyon adı', 'Liste adı', 'Modül adı'], 0, 'Hata değişkeni yakalanan hata bilgisini tutar.'),
          soru('Bir fonksiyonda raise kullanılabilir mi?', ['Evet', 'Hayır', 'Sadece döngüde', 'Sadece listede'], 0, 'raise fonksiyon içinde de kullanılabilir.'),
        ],
      ),

      // 34. DOSYADAN OKUMA
      Konu(
        baslik: 'Dosya Okuma',
        anlatim: '''
Python ile dosyalardaki bilgileri okuyabiliriz.

open(): Dosyayı açar.
read(): Dosyanın içeriğini okur.
readline(): Bir satır okur.
readlines(): Satırları liste olarak verir.

Dosya okuma modunda r kullanılır.
''',
        kod: '''
dosya = open("notlar.txt", "r", encoding="utf-8")

icerik = dosya.read()
print(icerik)

dosya.close()
''',
        kodAciklamalari: [
          'open(): Dosyayı açar.',
          '"notlar.txt": Açılacak dosyanın adıdır.',
          '"r": Okuma modudur.',
          'encoding="utf-8": Türkçe karakterlerin doğru okunmasına yardımcı olur.',
          'read(): Dosyanın içeriğini okur.',
          'close(): Dosyayı kapatır.',
        ],
        alistirma: 'notlar.txt dosyasını okuyan ve içeriğini yazdıran kod oluştur.',
        alistirmaCevabi: 'dosya = open("notlar.txt", "r", encoding="utf-8")\\nprint(dosya.read())\\ndosya.close()',
        sorular: [
          soru('open() ne işe yarar?', ['Dosya açar', 'Dosya siler', 'Sayı toplar', 'Liste sıralar'], 0, 'open dosyayı açmak için kullanılır.'),
          soru('r modu ne anlama gelir?', ['Okuma', 'Yazma', 'Ekleme', 'Silme'], 0, 'r dosyayı okuma modunda açar.'),
          soru('read() ne yapar?', ['Dosya içeriğini okur', 'Dosyayı siler', 'Dosyaya sayı ekler', 'Programı kapatır'], 0, 'read dosyanın içeriğini okur.'),
          soru('close() neden kullanılır?', ['Dosyayı kapatmak', 'Dosyayı açmak', 'Metni büyütmek', 'Sayı üretmek'], 0, 'close dosya işlemini bitirir.'),
          soru('encoding="utf-8" neye yardımcı olur?', ['Karakterlerin doğru okunmasına', 'Dosyanın silinmesine', 'Sayıların sıralanmasına', 'Döngünün bitmesine'], 0, 'UTF-8 Türkçe karakterler dahil metinleri doğru kodlamaya yardımcı olur.'),
        ],
      ),

      // 35. DOSYAYA YAZMA
      Konu(
        baslik: 'Dosyaya Yazma ve Ekleme',
        anlatim: '''
Python ile dosyalara veri yazabiliriz.

w: Dosyaya yazma modudur. Var olan içeriği silebilir.
a: Dosyanın sonuna yeni içerik ekler.
write(): Dosyaya metin yazar.
''',
        kod: '''
dosya = open("notlar.txt", "w", encoding="utf-8")
dosya.write("Python öğreniyorum.\\n")
dosya.close()

dosya = open("notlar.txt", "a", encoding="utf-8")
dosya.write("Dosya işlemleri çalışıyorum.")
dosya.close()
''',
        kodAciklamalari: [
          'open(): Dosyayı açar.',
          '"w": Yazma modudur ve eski içeriği silebilir.',
          'write(): Dosyaya metin yazar.',
          '\\n: Yeni satıra geçer.',
          '"a": Dosyanın sonuna ekleme yapar.',
          'close(): Dosyayı kapatır.',
        ],
        alistirma: 'ornek.txt dosyasına Merhaba Python yazısını kaydet.',
        alistirmaCevabi: 'dosya = open("ornek.txt", "w", encoding="utf-8")\\ndosya.write("Merhaba Python")\\ndosya.close()',
        sorular: [
          soru('w modu ne işe yarar?', ['Dosyaya yazma', 'Dosya okuma', 'Dosya arama', 'Dosya sıralama'], 0, 'w dosyayı yazma modunda açar.'),
          soru('a modu ne işe yarar?', ['Dosyanın sonuna ekleme', 'Dosyayı silme', 'Sadece okuma', 'Dosyayı kapatma'], 0, 'a var olan içeriğin sonuna ekleme yapar.'),
          soru('write() ne yapar?', ['Dosyaya yazar', 'Dosyayı okur', 'Dosyayı kapatır', 'Liste oluşturur'], 0, 'write dosyaya metin yazar.'),
          soru('w modu var olan dosyanın içeriğini nasıl etkileyebilir?', ['Eski içeriği silebilir', 'Her zaman korur', 'Dosyayı okur', 'Hiçbir şey yapmaz'], 0, 'w modu dosyanın eski içeriğini temizleyebilir.'),
          soru('a modu hangi amaçla tercih edilir?', ['Yeni içeriği sona eklemek', 'Eski içeriği okumak', 'Dosyayı kapatmak', 'Dosya adını değiştirmek'], 0, 'a modu mevcut içeriği koruyarak sona ekleme yapar.'),
        ],
      ),

      // 36. WITH KULLANIMI
      Konu(
        baslik: 'with ile Dosya Yönetimi',
        anlatim: '''
with yapısı dosyaları güvenli ve düzenli kullanmamızı sağlar.

Dosya işlemi tamamlandığında dosya otomatik olarak kapatılır.
Bu nedenle ayrıca close() yazmak gerekmez.
''',
        kod: '''
with open("notlar.txt", "w", encoding="utf-8") as dosya:
    dosya.write("Python dosya işlemleri")

with open("notlar.txt", "r", encoding="utf-8") as dosya:
    icerik = dosya.read()
    print(icerik)
''',
        kodAciklamalari: [
          'with: Kaynak yönetimini kolaylaştırır.',
          'open(): Dosyayı açar.',
          'as dosya: Açılan dosyayı dosya değişkenine bağlar.',
          'write(): Dosyaya metin yazar.',
          'read(): Dosyanın içeriğini okur.',
          'with bloğu bittiğinde dosya otomatik kapanır.',
        ],
        alistirma: 'with kullanarak metin.txt dosyasına Merhaba yaz.',
        alistirmaCevabi: 'with open("metin.txt", "w", encoding="utf-8") as dosya:\\n    dosya.write("Merhaba")',
        sorular: [
          soru('with ne işe yarar?', ['Kaynak yönetimini kolaylaştırır', 'Sayı toplar', 'Liste siler', 'Koşul oluşturur'], 0, 'with dosya gibi kaynakların yönetimini kolaylaştırır.'),
          soru('with bloğu bitince dosyaya ne olur?', ['Otomatik kapanır', 'Silinir', 'Yeniden açılır', 'Adı değişir'], 0, 'Dosya otomatik olarak kapatılır.'),
          soru('as dosya ne yapar?', ['Dosyayı değişkene bağlar', 'Dosyayı siler', 'Metni büyütür', 'Liste oluşturur'], 0, 'Dosya nesnesini dosya değişkenine bağlar.'),
          soru('with kullanıldığında close() gerekli midir?', ['Genellikle hayır', 'Her zaman evet', 'Sadece sayılarda', 'Sadece metinlerde'], 0, 'with bloğu sonunda dosyayı otomatik kapatır.'),
          soru('with hangi işlemlerde kullanılabilir?', ['Dosya yönetiminde', 'Sadece toplamada', 'Sadece karşılaştırmada', 'Sadece listelerde'], 0, 'Dosya gibi kaynakların yönetiminde kullanılır.'),
        ],
      ),

      // 37. SINIFLAR VE NESNELER
      Konu(
        baslik: 'Sınıflar ve Nesneler',
        anlatim: '''
Nesne yönelimli programlama, programı sınıflar ve nesneler üzerinden düzenler.

class: Sınıf tanımlar.
Nesne: Sınıftan oluşturulan örnektir.
Sınıflar özellikleri ve metotları bir arada tutabilir.
''',
        kod: '''
class Araba:
    marka = "Toyota"
    renk = "Beyaz"

araba1 = Araba()

print(araba1.marka)
print(araba1.renk)
''',
        kodAciklamalari: [
          'class: Yeni bir sınıf tanımlar.',
          'Araba: Sınıfın adıdır.',
          'marka ve renk: Sınıfın özellikleridir.',
          'araba1 = Araba(): Sınıftan nesne oluşturur.',
          'araba1.marka: Nesnenin marka özelliğine erişir.',
        ],
        alistirma: 'Ogrenci isimli sınıf oluştur ve bolum özelliği ekle.',
        alistirmaCevabi: 'class Ogrenci:\\n    bolum = "Yazılım"\\n\\nogrenci1 = Ogrenci()\\nprint(ogrenci1.bolum)',
        sorular: [
          soru('class ne işe yarar?', ['Sınıf tanımlar', 'Dosya açar', 'Döngü oluşturur', 'Sayı toplar'], 0, 'class sınıf tanımlamak için kullanılır.'),
          soru('Nesne nedir?', ['Sınıftan oluşturulan örnek', 'Bir yorum satırı', 'Bir döngü', 'Bir operatör'], 0, 'Nesne bir sınıfın örneğidir.'),
          soru('Araba() ne yapar?', ['Araba sınıfından nesne oluşturur', 'Sınıfı siler', 'Dosya açar', 'Sayı üretir'], 0, 'Sınıf parantezle çağrılarak nesne oluşturulur.'),
          soru('Sınıf özellikleri neyi tutar?', ['Nesneye ait bilgileri', 'Sadece hata mesajlarını', 'Dosya adlarını', 'Döngü sayılarını'], 0, 'Özellikler nesneyle ilgili bilgileri tutar.'),
          soru('Nesnenin özelliğine nasıl erişilir?', ['Nokta ile', 'Virgülle', 'Sadece parantezle', 'Yüzde işaretiyle'], 0, 'Nesne özelliğine nokta kullanılarak erişilir.'),
        ],
      ),

      // 38. INIT VE SELF
      Konu(
        baslik: '__init__ ve self',
        anlatim: '''
__init__ bir nesne oluşturulduğunda otomatik çalışan özel metottur.

self, o an kullanılan nesneyi temsil eder.
Nesneye özel özellikler oluşturmak için kullanılır.
''',
        kod: '''
class Ogrenci:
    def __init__(self, isim, yas):
        self.isim = isim
        self.yas = yas

ogrenci1 = Ogrenci("Ayşe", 20)

print(ogrenci1.isim)
print(ogrenci1.yas)
''',
        kodAciklamalari: [
          'class Ogrenci: Sınıf oluşturur.',
          '__init__: Nesne oluşturulunca otomatik çalışır.',
          'self: Oluşturulan nesneyi temsil eder.',
          'isim ve yas: Parametrelerdir.',
          'self.isim: Nesnenin isim özelliğini oluşturur.',
          'Ogrenci("Ayşe", 20): Bilgilerle yeni nesne oluşturur.',
        ],
        alistirma: 'Kitap sınıfında __init__ kullanarak ad özelliği oluştur.',
        alistirmaCevabi: 'class Kitap:\\n    def __init__(self, ad):\\n        self.ad = ad\\n\\nkitap1 = Kitap("Python")\\nprint(kitap1.ad)',
        sorular: [
          soru('__init__ ne zaman çalışır?', ['Nesne oluşturulunca', 'Dosya silinince', 'Döngü bitince', 'Program kapanınca'], 0, '__init__ nesne oluşturulurken otomatik çalışır.'),
          soru('self neyi temsil eder?', ['Mevcut nesneyi', 'Sınıf dosyasını', 'Bir listeyi', 'Bir modülü'], 0, 'self o an kullanılan nesneyi temsil eder.'),
          soru('self.isim neyi oluşturur?', ['Nesne özelliğini', 'Döngüyü', 'Dosyayı', 'Modülü'], 0, 'Nesneye ait isim özelliğini oluşturur.'),
          soru('__init__ özel bir metot mudur?', ['Evet', 'Hayır', 'Sadece değişken', 'Sadece modül'], 0, '__init__ Pythonun özel metotlarından biridir.'),
          soru('Ogrenci("Ayşe", 20) ne yapar?', ['Yeni öğrenci nesnesi oluşturur', 'Sınıfı siler', 'Dosya okur', 'Liste sıralar'], 0, 'Sınıftan verilen bilgilerle nesne oluşturur.'),
        ],
      ),

      // 39. KALITIM
      Konu(
        baslik: 'Kalıtım (Inheritance)',
        anlatim: '''
Kalıtım, bir sınıfın başka bir sınıfın özelliklerini ve metotlarını devralmasıdır.

Üst sınıfa parent, alt sınıfa child denir.
Kod tekrarını azaltmaya yardımcı olur.
''',
        kod: '''
class Hayvan:
    def ses_cikar(self):
        print("Ses çıkarıyor")

class Kedi(Hayvan):
    def miyavla(self):
        print("Miyav")

kedi1 = Kedi()
kedi1.ses_cikar()
kedi1.miyavla()
''',
        kodAciklamalari: [
          'Hayvan: Üst sınıftır.',
          'ses_cikar(): Üst sınıfın metodudur.',
          'Kedi(Hayvan): Kedi sınıfı Hayvan sınıfından kalıtım alır.',
          'miyavla(): Kedi sınıfına özel metottur.',
          'Kedi(): Yeni kedi nesnesi oluşturur.',
          'kedi1.ses_cikar(): Üst sınıftan alınan metodu kullanır.',
        ],
        alistirma: 'Canli sınıfı oluştur. Kopek sınıfının Canli sınıfından kalıtım almasını sağla.',
        alistirmaCevabi: 'class Canli:\\n    def yasiyor(self):\\n        print("Canlı")\\n\\nclass Kopek(Canli):\\n    pass',
        sorular: [
          soru('Kalıtım ne demektir?', ['Bir sınıfın başka sınıftan özellik alması', 'Dosya silmek', 'Sayı toplamak', 'Liste sıralamak'], 0, 'Kalıtım sınıflar arasında özellik ve metot aktarımı sağlar.'),
          soru('Üst sınıfa ne denir?', ['Parent', 'Child', 'Object adı', 'Loop'], 0, 'Parent üst sınıftır.'),
          soru('class Kedi(Hayvan) ne anlama gelir?', ['Kedi, Hayvan sınıfından kalıtım alır', 'Hayvan, Kedi sınıfını siler', 'Kedi liste oluşturur', 'Hata verir'], 0, 'Parantez içindeki sınıftan kalıtım alınır.'),
          soru('Kalıtım neyi azaltmaya yardımcı olur?', ['Kod tekrarını', 'Belleği her zaman', 'Ekran boyutunu', 'İnternet kullanımını'], 0, 'Ortak özelliklerin tekrar yazılmasını azaltır.'),
          soru('Alt sınıf üst sınıfın metodunu kullanabilir mi?', ['Evet', 'Hayır', 'Sadece değişkenleri', 'Sadece metinleri'], 0, 'Alt sınıf devraldığı metotları kullanabilir.'),
        ],
      ),

      // 40. ÇOK BİÇİMLİLİK
      Konu(
        baslik: 'Çok Biçimlilik (Polymorphism)',
        anlatim: '''
Polymorphism, farklı sınıflardaki nesnelerin aynı isimli metotları farklı şekilde kullanabilmesidir.

Aynı metot adı farklı sınıflarda farklı davranışlar gösterebilir.
Bu yaklaşım esnek programlar geliştirmeyi sağlar.
''',
        kod: '''
class Kedi:
    def ses(self):
        print("Miyav")

class Kopek:
    def ses(self):
        print("Hav")

hayvanlar = [Kedi(), Kopek()]

for hayvan in hayvanlar:
    hayvan.ses()
''',
        kodAciklamalari: [
          'Kedi: İlk sınıftır.',
          'ses(): Kedi sınıfında Miyav yazdırır.',
          'Kopek: İkinci sınıftır.',
          'ses(): Köpek sınıfında Hav yazdırır.',
          'hayvanlar: İki farklı nesneyi aynı listede tutar.',
          'for: Nesneleri sırayla dolaşır.',
          'hayvan.ses(): Her nesnenin kendi ses metodunu çalıştırır.',
        ],
        alistirma: 'Kuş ve Balik isimli iki sınıf oluştur. İkisinde de hareket et isimli metot bulunsun ve farklı mesajlar yazdırsın.',
        alistirmaCevabi: 'class Kus:\\n    def hareket_et(self):\\n        print("Uçuyor")\\n\\nclass Balik:\\n    def hareket_et(self):\\n        print("Yüzüyor")',
        sorular: [
          soru('Polymorphism Türkçede ne anlama gelir?', ['Çok biçimlilik', 'Kalıtım', 'Değişken', 'Döngü'], 0, 'Polymorphism çok biçimlilik anlamına gelir.'),
          soru('Çok biçimlilikte aynı isimli metotlar nasıl davranabilir?', ['Farklı davranabilir', 'Her zaman silinir', 'Sadece hata verir', 'Çalışmaz'], 0, 'Farklı sınıflar aynı metodu farklı şekilde uygulayabilir.'),
          soru('Kedi ve Köpek sınıflarında ses() metodu bulunabilir mi?', ['Evet', 'Hayır', 'Sadece birinde', 'Sadece listede'], 0, 'Farklı sınıflar aynı isimli metoda sahip olabilir.'),
          soru('Polymorphism ne sağlar?', ['Esneklik', 'Dosya silme', 'Sadece sayı saklama', 'Programı kapatma'], 0, 'Farklı nesnelerle ortak arayüz üzerinden çalışmayı sağlar.'),
          soru('hayvan.ses() ifadesinde hangi metot çalışır?', ['Nesnenin kendi ses metodu', 'Her zaman Kedi metodu', 'Hiçbiri', 'Sadece ilk satır'], 0, 'Nesnenin sınıfında tanımlanan uygun metot çalışır.'),
        ],
      ),

    ],
  ),

  // ================= JAVA =================

  Ders(
    ad: 'Java',
    aciklama: 'Nesne yönelimli programlama',
    ikon: Icons.coffee,
    konular: [
      Konu(
        baslik: 'Java\'ya Giriş',
        anlatim: '''
Java, nesne yönelimli bir programlama dilidir.

Java programlarında kodlar genellikle sınıflar içerisinde yazılır.

main metodu programın başlangıç noktasıdır.

System.out.println() ekrana çıktı verir.
''',
        kod: '''
public class Main {
    public static void main(String[] args) {
        System.out.println("Merhaba Java");
    }
}
''',
        kodAciklamalari: [
          'public class Main: Main isimli sınıfı oluşturur.',
          'public static void main: Programın başlangıç metodudur.',
          'String[] args: Komut satırı parametrelerini alabilir.',
          'System.out.println(): Ekrana çıktı verir.',
          'Noktalı virgül: Java komutlarının sonunda kullanılır.',
        ],
        alistirma: 'Ekrana Merhaba Dünya yazdıran Java komutunu yaz.',
        alistirmaCevabi: 'System.out.println("Merhaba Dünya");',
        sorular: [
          soru('Java hangi programlama yaklaşımını destekler?', [
            'Nesne yönelimli',
            'Sadece görsel tasarım',
            'Sadece sorgulama',
            'Sadece işaretleme',
          ], 0, 'Java nesne yönelimli programlama yaklaşımını destekler.'),

          soru('Java programının başlangıç metodu hangisidir?', [
            'start()',
            'main()',
            'runCode()',
            'begin()',
          ], 1, 'Java uygulamalarında başlangıç noktası main metodudur.'),

          soru('Ekrana çıktı vermek için hangisi kullanılır?', [
            'System.out.println()',
            'Scanner()',
            'Integer()',
            'class()',
          ], 0, 'System.out.println() ekrana çıktı verir.'),

          soru('Java komutlarının sonunda genellikle ne bulunur?', [
            ':',
            ',',
            ';',
            '#',
          ], 2, 'Java komutlarının sonunda noktalı virgül kullanılır.'),

          soru('class Main ifadesi ne oluşturur?', [
            'Döngü',
            'Sınıf',
            'Değişken',
            'Dizi',
          ], 1, 'class anahtar kelimesi sınıf tanımlar.'),
        ],
      ),

      Konu(
        baslik: 'Değişkenler ve Veri Tipleri',
        anlatim: '''
Java'da değişkenler veri saklamak için kullanılır.

Değişken tanımlarken veri tipini belirtiriz.

int: Tam sayı
double: Ondalıklı sayı
String: Metin
boolean: Mantıksal değer
char: Tek karakter
''',
        kod: '''
int yas = 20;
double ortalama = 85.5;
String isim = "Ayşe";
boolean aktif = true;
char harf = 'A';
''',
        kodAciklamalari: [
          'int: Tam sayı saklar.',
          'double: Ondalıklı sayı saklar.',
          'String: Metin saklar.',
          'boolean: true veya false değerini saklar.',
          'char: Tek karakter saklar.',
        ],
        alistirma: '25 değerini yas isimli int değişkenine ata.',
        alistirmaCevabi: 'int yas = 25;',
        sorular: [
          soru('Java’da tam sayı veri tipi hangisidir?', [
            'String',
            'int',
            'boolean',
            'char',
          ], 1, 'int tam sayılar için kullanılır.'),

          soru('Metin saklamak için hangi tür kullanılır?', [
            'double',
            'int',
            'String',
            'boolean',
          ], 2, 'String metin değerlerini tutar.'),

          soru('true ve false hangi veri tipidir?', [
            'boolean',
            'char',
            'int',
            'String',
          ], 0, 'boolean iki mantıksal değer alır.'),

          soru('Tek karakter için hangisi kullanılır?', [
            'String',
            'double',
            'char',
            'int',
          ], 2, 'char tek karakter saklar.'),

          soru('85.5 için uygun veri tipi hangisidir?', [
            'int',
            'double',
            'char',
            'boolean',
          ], 1, 'double ondalıklı sayılar için kullanılır.'),
        ],
      ),
            Konu(
        baslik: 'Aritmetik Operatörler',
        anlatim: '''
Java'da matematiksel işlemler için operatörler kullanılır.

+ toplama
- çıkarma
* çarpma
/ bölme
% kalan bulma
''',
        kod: '''
int a = 10;
int b = 3;

System.out.println(a + b);
System.out.println(a - b);
System.out.println(a * b);
System.out.println(a / b);
System.out.println(a % b);
''',
        kodAciklamalari: [
          'a ve b isimli iki tam sayı değişkeni oluşturulur.',
          '+ toplama işlemi yapar.',
          '- çıkarma işlemi yapar.',
          '* çarpma işlemi yapar.',
          '/ bölme işlemi yapar.',
          '% bölme işleminden kalanı bulur.',
        ],
        alistirma: '15 ve 4 sayısının toplamını ve kalanını ekrana yazdır.',
        alistirmaCevabi: 'System.out.println(15 + 4); System.out.println(15 % 4);',
        sorular: [
          soru('Toplama operatörü hangisidir?', ['+', '-', '*', '/'], 0, '+ toplama yapar.'),
          soru('Çarpma operatörü hangisidir?', ['/', '%', '*', '-'], 2, '* çarpma yapar.'),
          soru('Kalan bulmak için hangisi kullanılır?', ['+', '/', '%', '*'], 2, '% kalanı bulur.'),
          soru('10 / 2 sonucu kaçtır?', ['2', '5', '8', '12'], 1, '10 sayısının 2’ye bölümü 5’tir.'),
          soru('Çıkarma operatörü hangisidir?', ['+', '-', '*', '%'], 1, '- çıkarma yapar.'),
        ],
      ),

      Konu(
        baslik: 'Karşılaştırma Operatörleri',
        anlatim: '''
Karşılaştırma operatörleri iki değeri karşılaştırır.

== eşit mi?
!= eşit değil mi?
> büyük mü?
< küçük mü?
>= büyük veya eşit mi?
<= küçük veya eşit mi?

Sonuç boolean olur.
''',
        kod: '''
int yas = 20;

System.out.println(yas > 18);
System.out.println(yas == 20);
System.out.println(yas != 15);
''',
        kodAciklamalari: [
          'yas değişkenine 20 atanır.',
          '> büyüklük karşılaştırması yapar.',
          '== eşitlik kontrolü yapar.',
          '!= eşit olmama kontrolü yapar.',
          'Karşılaştırmalar true veya false üretir.',
        ],
        alistirma: '10 sayısının 5 sayısından büyük olup olmadığını kontrol et.',
        alistirmaCevabi: 'System.out.println(10 > 5);',
        sorular: [
          soru('Eşitlik kontrolü hangisidir?', ['=', '==', '!=', '>'], 1, '== iki değerin eşitliğini kontrol eder.'),
          soru('Eşit değil operatörü hangisidir?', ['!=', '==', '<', '='], 0, '!= eşit olmama kontrolüdür.'),
          soru('Büyüktür operatörü hangisidir?', ['<', '=', '>', '!'], 2, '> büyüklük karşılaştırması yapar.'),
          soru('Karşılaştırma sonucu hangi türdedir?', ['int', 'String', 'boolean', 'char'], 2, 'Karşılaştırmalar boolean üretir.'),
          soru('5 <= 5 sonucu nedir?', ['true', 'false', '5', 'Hata'], 0, '5, 5’e eşit olduğu için sonuç true olur.'),
        ],
      ),

      Konu(
        baslik: 'Mantıksal Operatörler',
        anlatim: '''
Mantıksal operatörler birden fazla koşulu birleştirir.

&& VE anlamına gelir.
|| VEYA anlamına gelir.
! DEĞİL anlamına gelir.
''',
        kod: '''
int yas = 20;
boolean ogrenci = true;

System.out.println(yas > 18 && ogrenci);
System.out.println(yas < 18 || ogrenci);
System.out.println(!ogrenci);
''',
        kodAciklamalari: [
          'yas değişkeni oluşturulur.',
          'ogrenci değişkeni true değerini alır.',
          '&& iki koşulun da doğru olmasını ister.',
          '|| koşullardan en az birinin doğru olmasını yeterli görür.',
          '! mantıksal değeri tersine çevirir.',
        ],
        alistirma: 'Yaşın 18’den büyük ve öğrenci olma durumunu && ile kontrol et.',
        alistirmaCevabi: 'yas > 18 && ogrenci',
        sorular: [
          soru('VE operatörü hangisidir?', ['||', '&&', '!', '=='], 1, '&& VE operatörüdür.'),
          soru('VEYA operatörü hangisidir?', ['&&', '!', '||', '!='], 2, '|| VEYA operatörüdür.'),
          soru('DEĞİL operatörü hangisidir?', ['!', '&&', '||', '='], 0, '! değeri tersine çevirir.'),
          soru('true && false sonucu nedir?', ['true', 'false', '1', 'Hata'], 1, 'VE işleminde iki koşul da doğru olmalıdır.'),
          soru('true || false sonucu nedir?', ['false', 'true', '0', 'Hata'], 1, 'VEYA işleminde bir koşulun doğru olması yeterlidir.'),
        ],
      ),

      Konu(
        baslik: 'Kullanıcıdan Veri Alma',
        anlatim: '''
Java'da kullanıcıdan veri almak için Scanner sınıfı kullanılır.

Scanner kullanmadan önce import java.util.Scanner; yazılır.

nextInt() tam sayı alır.
nextDouble() ondalıklı sayı alır.
nextLine() metin alır.
next() tek kelime alır.
''',
        kod: '''
import java.util.Scanner;

Scanner input = new Scanner(System.in);

System.out.print("Yaşınızı girin: ");
int yas = input.nextInt();

System.out.println("Yaşınız: " + yas);
''',
        kodAciklamalari: [
          'Scanner sınıfı programa eklenir.',
          'Scanner nesnesi oluşturulur.',
          'print kullanıcıya mesaj gösterir.',
          'nextInt kullanıcıdan tam sayı alır.',
          'Girilen yaş ekrana yazdırılır.',
        ],
        alistirma: 'Kullanıcıdan bir tam sayı alıp ekrana yazdır.',
        alistirmaCevabi: 'int sayi = input.nextInt(); System.out.println(sayi);',
        sorular: [
          soru('Kullanıcıdan veri almak için hangi sınıf kullanılır?', ['Scanner', 'System', 'String', 'Math'], 0, 'Scanner kullanıcı girdisi almak için kullanılır.'),
          soru('Tam sayı almak için hangisi kullanılır?', ['nextLine()', 'nextInt()', 'next()', 'print()'], 1, 'nextInt tam sayı alır.'),
          soru('Metin satırı almak için hangisi kullanılır?', ['nextInt()', 'nextDouble()', 'nextLine()', 'println()'], 2, 'nextLine metin satırını alır.'),
          soru('Scanner hangi pakettedir?', ['java.io', 'java.util', 'java.lang', 'java.awt'], 1, 'Scanner java.util paketindedir.'),
          soru('Scanner nesnesi genellikle ne üzerinden veri alır?', ['System.in', 'System.out', 'Math', 'String'], 0, 'System.in klavyeden giriş sağlar.'),
        ],
      ),

      Konu(
        baslik: 'if Koşul Yapısı',
        anlatim: '''
if belirli bir koşul doğruysa kod çalıştırır.

Koşul parantez içinde yazılır.
Koşul doğruysa süslü parantez içindeki kod çalışır.
''',
        kod: '''
int yas = 20;

if (yas >= 18) {
    System.out.println("Reşitsiniz");
}
''',
        kodAciklamalari: [
          'yas değişkeni oluşturulur.',
          'if koşul kontrolünü başlatır.',
          'yas >= 18 koşulu kontrol edilir.',
          'Koşul doğruysa mesaj ekrana yazdırılır.',
        ],
        alistirma: 'Sayı 0’dan büyükse Pozitif yazdır.',
        alistirmaCevabi: 'if (sayi > 0) { System.out.println("Pozitif"); }',
        sorular: [
          soru('Koşul oluşturmak için hangisi kullanılır?', ['for', 'if', 'class', 'import'], 1, 'if koşul kontrolü yapar.'),
          soru('if içindeki koşul nereye yazılır?', ['Köşeli parantez', 'Süslü parantez', 'Normal parantez', 'Tırnak'], 2, 'Koşul normal parantez içine yazılır.'),
          soru('Koşul doğruysa ne olur?', ['Kod çalışır', 'Program silinir', 'Kod atlanır', 'Hata oluşur'], 0, 'Doğru koşulun kod bloğu çalışır.'),
          soru('if koşulu ne üretir?', ['Metin', 'boolean', 'Dizi', 'Sınıf'], 1, 'if koşulu boolean değerle değerlendirilir.'),
          soru('18 >= 18 sonucu nedir?', ['false', 'true', '18', 'Hata'], 1, '18, 18’e eşit olduğu için koşul doğrudur.'),
        ],
      ),

      Konu(
        baslik: 'if-else Yapısı',
        anlatim: '''
if-else iki farklı durum için kullanılır.

if koşul doğruysa ilk blok çalışır.
else koşul yanlışsa diğer blok çalışır.
''',
        kod: '''
int not = 65;

if (not >= 50) {
    System.out.println("Geçti");
} else {
    System.out.println("Kaldı");
}
''',
        kodAciklamalari: [
          'not değişkeni oluşturulur.',
          'if notun 50 veya daha büyük olup olmadığını kontrol eder.',
          'Koşul doğruysa Geçti yazdırılır.',
          'Koşul yanlışsa else bloğu çalışır.',
        ],
        alistirma: 'Sıcaklık 20 veya daha fazlaysa Sıcak, değilse Soğuk yazdır.',
        alistirmaCevabi: 'if (sicaklik >= 20) { System.out.println("Sıcak"); } else { System.out.println("Soğuk"); }',
        sorular: [
          soru('else hangi durumda çalışır?', ['Koşul doğruysa', 'Koşul yanlışsa', 'Her zaman', 'Hiçbir zaman'], 1, 'else koşul yanlış olduğunda çalışır.'),
          soru('if-else kaç temel seçenek sunar?', ['1', '2', '3', '4'], 1, 'if ve else iki farklı yol sunar.'),
          soru('65 >= 50 sonucu nedir?', ['true', 'false', '65', 'Hata'], 0, '65, 50’den büyüktür.'),
          soru('else if ne için kullanılır?', ['Yeni koşul kontrolü', 'Döngü başlatma', 'Sınıf oluşturma', 'Veri alma'], 0, 'else if başka bir koşulu kontrol eder.'),
          soru('if-else hangi yapıdır?', ['Koşul', 'Dizi', 'Sınıf', 'Paket'], 0, 'if-else koşul yapısıdır.'),
        ],
      ),

      Konu(
        baslik: 'switch-case Yapısı',
        anlatim: '''
switch bir değişkenin farklı değerlerine göre işlem yapar.

case olası değerleri belirtir.
break ilgili durumdan çıkar.
default eşleşme olmadığında çalışır.
''',
        kod: '''
int gun = 2;

switch (gun) {
    case 1:
        System.out.println("Pazartesi");
        break;
    case 2:
        System.out.println("Salı");
        break;
    default:
        System.out.println("Bilinmeyen gün");
}
''',
        kodAciklamalari: [
          'gun değişkeni 2 değerini alır.',
          'switch değişkenin değerini kontrol eder.',
          'case 1 birinci durumu belirtir.',
          'case 2 ikinci durumu belirtir.',
          'break switch yapısından çıkar.',
          'default eşleşme yoksa çalışır.',
        ],
        alistirma: '1 değeri için Pazartesi, diğer değerler için Bilinmeyen yazdır.',
        alistirmaCevabi: 'switch (gun) { case 1: System.out.println("Pazartesi"); break; default: System.out.println("Bilinmeyen"); }',
        sorular: [
          soru('switch ne için kullanılır?', ['Değer seçimi', 'Döngü', 'Sınıf', 'Dosya'], 0, 'switch farklı değerleri kontrol eder.'),
          soru('case neyi belirtir?', ['Olası değeri', 'Sınıfı', 'Metodu', 'Değişken tipini'], 0, 'case bir durumu belirtir.'),
          soru('break ne yapar?', ['Döngü oluşturur', 'Yapıdan çıkar', 'Veri alır', 'Ekrana yazar'], 1, 'break switch yapısından çıkar.'),
          soru('default ne zaman çalışır?', ['Her zaman', 'Eşleşme yoksa', 'İlk durumda', 'Son durumda daima'], 1, 'Hiçbir case eşleşmezse default çalışır.'),
          soru('switch içinde durumlar hangi kelimeyle başlar?', ['if', 'case', 'for', 'new'], 1, 'Durumlar case ile belirtilir.'),
        ],
      ),

      Konu(
        baslik: 'for Döngüsü',
        anlatim: '''
for döngüsü belirli sayıda tekrar yapmak için kullanılır.

Başlangıç değeri, koşul ve artış miktarı belirtilir.
''',
        kod: '''
for (int i = 1; i <= 5; i++) {
    System.out.println(i);
}
''',
        kodAciklamalari: [
          'int i = 1 döngüyü 1 değerinden başlatır.',
          'i <= 5 koşulu devam edip etmeyeceğini belirler.',
          'i++ her tekrarda i değerini 1 artırır.',
          'println(i) mevcut değeri yazdırır.',
        ],
        alistirma: '1’den 10’a kadar sayıları yazdıran for döngüsü oluştur.',
        alistirmaCevabi: 'for (int i = 1; i <= 10; i++) { System.out.println(i); }',
        sorular: [
          soru('for ne için kullanılır?', ['Döngü', 'Sınıf', 'Paket', 'Metin'], 0, 'for tekrar işlemleri yapar.'),
          soru('i++ ne yapar?', ['1 azaltır', '1 artırır', 'Silinir', 'Çarpar'], 1, 'i++ değeri bir artırır.'),
          soru('i <= 5 neyi belirtir?', ['Başlangıcı', 'Koşulu', 'Artışı', 'Çıktıyı'], 1, 'Döngünün devam koşuludur.'),
          soru('for döngüsü hangi parantezi kullanır?', ['Normal', 'Köşeli', 'Süslü', 'Açılı'], 0, 'for başlığında normal parantez kullanılır.'),
          soru('1’den 3’e kadar kaç sayı yazdırılır?', ['2', '3', '4', '1'], 1, '1, 2 ve 3 olmak üzere üç sayı yazdırılır.'),
        ],
      ),

      Konu(
        baslik: 'while Döngüsü',
        anlatim: '''
while döngüsü koşul doğru olduğu sürece çalışır.

Koşul döngü başlamadan önce kontrol edilir.
''',
        kod: '''
int i = 1;

while (i <= 5) {
    System.out.println(i);
    i++;
}
''',
        kodAciklamalari: [
          'i değişkeni 1 değerinden başlar.',
          'while koşulu kontrol eder.',
          'Koşul doğruysa ekrana değer yazdırılır.',
          'i++ değişkeni artırır.',
          'Koşul yanlış olduğunda döngü biter.',
        ],
        alistirma: '1’den 5’e kadar sayıları while ile yazdır.',
        alistirmaCevabi: 'int i = 1; while (i <= 5) { System.out.println(i); i++; }',
        sorular: [
          soru('while ne tür bir yapıdır?', ['Koşullu döngü', 'Sınıf', 'Metin', 'Paket'], 0, 'while koşul doğru oldukça çalışır.'),
          soru('while koşulu ne zaman kontrol edilir?', ['Döngü başında', 'Döngü sonunda', 'Hiçbir zaman', 'Program sonunda'], 0, 'Koşul her tekrarın başında kontrol edilir.'),
          soru('Koşul false olursa ne olur?', ['Döngü biter', 'Sonsuza gider', 'Değer artar', 'Sınıf oluşur'], 0, 'Koşul yanlışsa döngü sona erer.'),
          soru('Döngü değişkenini artırmak için hangisi kullanılır?', ['i++', 'i--', 'i==', 'i!='], 0, 'i++ değeri artırır.'),
          soru('while hangi parantezi kullanır?', ['Normal', 'Köşeli', 'Açılı', 'Tırnak'], 0, 'while koşulu normal parantez içinde yazılır.'),
        ],
      ),

      Konu(
        baslik: 'do-while Döngüsü',
        anlatim: '''
do-while döngüsünde kod bloğu önce çalışır, koşul sonra kontrol edilir.

Bu nedenle en az bir kez çalışır.
''',
        kod: '''
int i = 1;

do {
    System.out.println(i);
    i++;
} while (i <= 5);
''',
        kodAciklamalari: [
          'i değişkeni başlangıç değerini alır.',
          'do kod bloğunun başlayacağını belirtir.',
          'Kod bloğu bir kez çalışır.',
          'i++ değeri artırır.',
          'while koşulu kontrol eder.',
        ],
        alistirma: 'do-while kullanarak Merhaba yazısını en az bir kez yazdır.',
        alistirmaCevabi: 'do { System.out.println("Merhaba"); } while (false);',
        sorular: [
          soru('do-while döngüsünün özelliği nedir?', ['En az bir kez çalışır', 'Hiç çalışmaz', 'Sadece iki kez çalışır', 'Sınıf oluşturur'], 0, 'Koşul sonda kontrol edildiği için en az bir kez çalışır.'),
          soru('do-while koşulu nerede kontrol edilir?', ['Başta', 'Sonda', 'Ortada', 'Hiçbir yerde'], 1, 'Koşul döngü bloğunun sonunda kontrol edilir.'),
          soru('do hangi bölümü başlatır?', ['Döngü bloğunu', 'Sınıfı', 'Paketi', 'Değişkeni'], 0, 'do çalışacak kod bloğunu başlatır.'),
          soru('while(false) olduğunda do bloğu kaç kez çalışır?', ['0', '1', '2', '5'], 1, 'Koşul sonradan kontrol edildiği için bir kez çalışır.'),
          soru('do-while hangi tür yapıdır?', ['Döngü', 'Dizi', 'Sınıf', 'Metot'], 0, 'do-while bir döngü yapısıdır.'),
        ],
      ),

      Konu(
        baslik: 'break ve continue',
        anlatim: '''
break döngüyü tamamen bitirir.

continue o anki tekrarı atlar ve sonraki tekrara geçer.
''',
        kod: '''
for (int i = 1; i <= 5; i++) {
    if (i == 3) {
        continue;
    }
    System.out.println(i);
}
''',
        kodAciklamalari: [
          'for döngüsü 1’den 5’e kadar ilerler.',
          'if i değerinin 3 olup olmadığını kontrol eder.',
          'continue 3 değerini yazdırmadan sonraki tekrara geçer.',
          'Diğer değerler ekrana yazdırılır.',
          'break kullanılsaydı döngü tamamen biterdi.',
        ],
        alistirma: '1’den 10’a kadar sayarken 5’e gelince döngüyü bitir.',
        alistirmaCevabi: 'for (int i = 1; i <= 10; i++) { if (i == 5) break; System.out.println(i); }',
        sorular: [
          soru('break ne yapar?', ['Döngüyü bitirir', 'Tekrarı atlar', 'Artırır', 'Yazdırır'], 0, 'break döngüyü tamamen bitirir.'),
          soru('continue ne yapar?', ['Programı kapatır', 'Mevcut tekrarı atlar', 'Döngüyü tamamen bitirir', 'Sayıyı siler'], 1, 'continue sonraki tekrara geçer.'),
          soru('continue kullanılırsa döngü devam eder mi?', ['Evet', 'Hayır', 'Program kapanır', 'Hata olur'], 0, 'Döngü sonraki tekrarlarla devam eder.'),
          soru('break hangi yapılarda kullanılabilir?', ['Döngülerde', 'Sadece String içinde', 'Sadece değişkende', 'Sadece importta'], 0, 'break döngülerde ve switch yapısında kullanılabilir.'),
          soru('i == 3 olduğunda continue varsa ne olur?', ['3 atlanır', 'Döngü biter', '3 iki kez yazılır', 'Hata oluşur'], 0, 'continue o tekrarın kalanını atlar.'),
        ],
      ),

      Konu(
        baslik: 'Diziler (Arrays)',
        anlatim: '''
Diziler aynı veri tipindeki birden fazla değeri saklar.

Dizi elemanlarına indeks numarasıyla ulaşılır.
'İndeksler sıfırdan başlar.',
''',
        kod: '''
int[] sayilar = {10, 20, 30, 40};

System.out.println(sayilar[0]);
System.out.println(sayilar.length);
''',
        kodAciklamalari: [
          'int[] tam sayı dizisi tanımlar.',
          'Süslü parantez içinde dizi elemanları bulunur.',
          'sayilar[0] ilk elemanı verir.',
          'length dizinin eleman sayısını verir.',
        ],
        alistirma: '3 elemanlı bir isim dizisi oluştur.',
        alistirmaCevabi: 'String[] isimler = {"Ali", "Ayşe", "Mehmet"};',
        sorular: [
          soru('Dizi hangi veri tipindeki elemanları tutar?', ['Aynı türden', 'Sadece metin', 'Her zaman farklı', 'Hiçbirini'], 0, 'Bir dizi aynı türden elemanları saklar.'),
          soru('Dizinin ilk indeksi kaçtır?', ['1', '0', '-1', '2'], 1, 'Java dizileri 0 indeksinden başlar.'),
          soru('Dizinin uzunluğu nasıl öğrenilir?', ['size()', 'length', 'count()', 'total()'], 1, 'length dizinin eleman sayısını verir.'),
          soru('int[] ne tanımlar?', ['Tam sayı dizisi', 'Metot', 'Sınıf', 'Döngü'], 0, 'int[] tam sayı dizisidir.'),
          soru('sayilar[1] hangi elemanı gösterir?', ['İlk', 'İkinci', 'Üçüncü', 'Son'], 1, 'İndeks 1 ikinci elemandır.'),
        ],
      ),

      Konu(
        baslik: 'Çok Boyutlu Diziler',
        anlatim: '''
Çok boyutlu diziler satır ve sütunlardan oluşabilir.

İki boyutlu diziler tablo gibi düşünülebilir.
''',
        kod: '''
int[][] matris = {
    {1, 2, 3},
    {4, 5, 6}
};

System.out.println(matris[0][1]);
''',
        kodAciklamalari: [
          'int[][] iki boyutlu tam sayı dizisi tanımlar.',
          'İlk iç dizi birinci satırı oluşturur.',
          'İkinci iç dizi ikinci satırı oluşturur.',
          'matris[0][1] birinci satırın ikinci elemanıdır.',
        ],
        alistirma: '2 satır ve 2 sütunlu bir sayı matrisi oluştur.',
        alistirmaCevabi: 'int[][] matris = {{1, 2}, {3, 4}};',
        sorular: [
          soru('int[][] ne tanımlar?', ['Tek değişken', 'İki boyutlu dizi', 'Metot', 'Sınıf'], 1, 'İki köşeli parantez iki boyutlu diziyi belirtir.'),
          soru('matris[0][0] hangi elemandır?', ['İlk satır ilk sütun', 'İlk satır ikinci sütun', 'İkinci satır ilk sütun', 'Son eleman'], 0, 'Her iki indeks de 0 olduğu için ilk elemandır.'),
          soru('İki boyutlu dizi neye benzer?', ['Tabloya', 'Metne', 'Tek sayıya', 'Dosyaya'], 0, 'Satır ve sütun yapısı tabloya benzer.'),
          soru('Dizi indeksleri kaçtan başlar?', ['1', '0', '2', '-1'], 1, 'Java dizileri 0’dan başlar.'),
          soru('matris[1][0] hangi elemandır?', ['İlk satır ilk sütun', 'İkinci satır ilk sütun', 'İlk satır ikinci sütun', 'Son eleman'], 1, 'İlk indeks satırı, ikinci indeks sütunu belirtir.'),
        ],
      ),

      Konu(
        baslik: 'Metotlar (Methods)',
        anlatim: '''
Metotlar belirli bir işi yapan kod bloklarıdır.

Kod tekrarını azaltır.
Bir metot çağrılarak çalıştırılır.
''',
        kod: '''
public static void selamla() {
    System.out.println("Merhaba");
}

selamla();
''',
        kodAciklamalari: [
          'public metot erişimini belirtir.',
          'static nesne oluşturmadan çağırmayı sağlar.',
          'void geriye değer döndürülmediğini belirtir.',
          'selamla metot adıdır.',
          'selamla() metodu çağırır.',
        ],
        alistirma: 'ekrana Merhaba yazdıran mesaj metodu oluştur ve çağır.',
        alistirmaCevabi: 'public static void mesaj() { System.out.println("Merhaba"); } mesaj();',
        sorular: [
          soru('Metot ne işe yarar?', ['Kod bloğu oluşturur', 'Sadece veri saklar', 'Dizi siler', 'Paket indirir'], 0, 'Metot belirli bir işi yapan kod bloğudur.'),
          soru('void ne anlama gelir?', ['Tam sayı', 'Değer döndürmez', 'Metin', 'Dizi'], 1, 'void metot geriye değer döndürmez.'),
          soru('Metot nasıl çalıştırılır?', ['Çağrılarak', 'Silinerek', 'Yorum yapılarak', 'Import edilerek'], 0, 'Metot adıyla çağrılır.'),
          soru('Metotlar neyi azaltır?', ['Kod tekrarını', 'Belleği daima', 'Değişkenleri', 'Sınıfları'], 0, 'Metotlar tekrar eden kodları azaltır.'),
          soru('selamla() neyi ifade eder?', ['Metot çağrısını', 'Sınıfı', 'Diziyi', 'Paketi'], 0, 'Parantezli kullanım metot çağrısını gösterir.'),
        ],
      ),

      Konu(
        baslik: 'Parametreli Metotlar',
        anlatim: '''
Metotlara parametre göndererek farklı verilerle çalışmasını sağlayabiliriz.

Parametreler metot tanımında belirtilir.
''',
        kod: '''
public static void selamla(String isim) {
    System.out.println("Merhaba " + isim);
}

selamla("Ayşe");
''',
        kodAciklamalari: [
          'String isim metot parametresidir.',
          'Parametre metot içinde kullanılabilir.',
          'Ayşe metot çağrısında gönderilen değerdir.',
          'Metot gönderilen ismi ekrana yazdırır.',
        ],
        alistirma: 'İki tam sayı alan ve toplamlarını yazdıran metot oluştur.',
        alistirmaCevabi: 'public static void topla(int a, int b) { System.out.println(a + b); } topla(5, 3);',
        sorular: [
          soru('Parametre nerede tanımlanır?', ['Metot tanımında', 'Sadece main dışında', 'Yorum satırında', 'Import içinde'], 0, 'Parametreler metot parantezinde tanımlanır.'),
          soru('String isim neyi temsil eder?', ['Parametreyi', 'Döngüyü', 'Sınıfı', 'Paketi'], 0, 'String isim metot parametresidir.'),
          soru('Metoda kaç parametre gönderilebilir?', ['Sadece bir', 'Sadece iki', 'Bir veya daha fazla', 'Hiçbir zaman'], 2, 'Metotlar birden fazla parametre alabilir.'),
          soru('Parametreli metot ne sağlar?', ['Farklı verilerle çalışmayı', 'Programı kapatmayı', 'Dizi oluşturmayı', 'Dosya silmeyi'], 0, 'Parametreler metodu farklı değerlerle kullanmayı sağlar.'),
          soru('topla(5, 3) çağrısında kaç değer gönderilir?', ['1', '2', '3', '5'], 1, 'İki parametreye iki değer gönderilir.'),
        ],
      ),

      Konu(
        baslik: 'return ile Değer Döndürme',
        anlatim: '''
return metottan geriye değer döndürür.

void yerine döndürülecek veri tipi yazılır.
''',
        kod: '''
public static int topla(int a, int b) {
    return a + b;
}

int sonuc = topla(5, 3);
System.out.println(sonuc);
''',
        kodAciklamalari: [
          'int metodun tam sayı döndüreceğini belirtir.',
          'a ve b parametrelerdir.',
          'return toplamı geri gönderir.',
          'Dönen değer sonuc değişkenine atanır.',
          'Sonuç ekrana yazdırılır.',
        ],
        alistirma: 'İki sayının çarpımını döndüren metot yaz.',
        alistirmaCevabi: 'public static int carp(int a, int b) { return a * b; }',
        sorular: [
          soru('return ne yapar?', ['Değer döndürür', 'Döngü başlatır', 'Sınıf oluşturur', 'Veri siler'], 0, 'return metottan değer döndürür.'),
          soru('int topla ne anlama gelir?', ['Metot tam sayı döndürür', 'Metot metin döndürür', 'Metot döndürmez', 'Dizi oluşturur'], 0, 'int döndürülecek değerin türüdür.'),
          soru('void metot değer döndürür mü?', ['Evet', 'Hayır', 'Sadece metin', 'Sadece sayı'], 1, 'void değer döndürmez.'),
          soru('return a + b ne yapar?', ['Toplamı döndürür', 'Çarpımı döndürür', 'Sayıları siler', 'Yazdırır'], 0, 'İki değerin toplamını geri gönderir.'),
          soru('Dönen değer bir değişkene atanabilir mi?', ['Evet', 'Hayır', 'Sadece String', 'Sadece boolean'], 0, 'Uygun veri tipindeki değişkene atanabilir.'),
        ],
      ),

      Konu(
        baslik: 'String Metotları',
        anlatim: '''
String metinlerle çalışmak için hazır metotlar sunar.

length() uzunluğu verir.
toUpperCase() büyük harfe çevirir.
toLowerCase() küçük harfe çevirir.
charAt() karakter alır.
equals() metinleri karşılaştırır.
''',
        kod: '''
String metin = "Java";

System.out.println(metin.length());
System.out.println(metin.toUpperCase());
System.out.println(metin.toLowerCase());
System.out.println(metin.charAt(0));
''',
        kodAciklamalari: [
          'metin değişkeni Java değerini saklar.',
          'length metnin uzunluğunu verir.',
          'toUpperCase büyük harfe dönüştürür.',
          'toLowerCase küçük harfe dönüştürür.',
          'charAt(0) ilk karakteri verir.',
        ],
        alistirma: 'Java metnini büyük harfle yazdır.',
        alistirmaCevabi: 'System.out.println("Java".toUpperCase());',
        sorular: [
          soru('Metnin uzunluğunu hangi metot verir?', ['size()', 'length()', 'count()', 'total()'], 1, 'length metin uzunluğunu verir.'),
          soru('Büyük harfe dönüştüren metot hangisidir?', ['toLowerCase()', 'toUpperCase()', 'charAt()', 'equals()'], 1, 'toUpperCase büyük harfe dönüştürür.'),
          soru('Küçük harfe dönüştüren metot hangisidir?', ['toLowerCase()', 'toUpperCase()', 'length()', 'trim()'], 0, 'toLowerCase küçük harfe dönüştürür.'),
          soru('charAt(0) ne verir?', ['İlk karakter', 'Son karakter', 'Uzunluk', 'Metnin tamamı'], 0, '0 indeksi ilk karakterdir.'),
          soru('equals() ne için kullanılır?', ['Metin karşılaştırma', 'Toplama', 'Bölme', 'Döngü'], 0, 'equals metinlerin eşitliğini kontrol eder.'),
        ],
      ),

      Konu(
        baslik: 'ArrayList',
        anlatim: '''
ArrayList boyutu gerektiğinde değişebilen bir listedir.

ArrayList kullanmak için java.util.ArrayList paketi eklenir.

add() eleman ekler.
get() eleman getirir.
remove() eleman siler.
size() eleman sayısını verir.
''',
        kod: '''
import java.util.ArrayList;

ArrayList<String> isimler = new ArrayList<>();

isimler.add("Ali");
isimler.add("Ayşe");

System.out.println(isimler.get(0));
System.out.println(isimler.size());
''',
        kodAciklamalari: [
          'ArrayList sınıfı içe aktarılır.',
          'String türünde liste oluşturulur.',
          'add eleman ekler.',
          'get indeksle eleman getirir.',
          'size eleman sayısını verir.',
        ],
        alistirma: '3 isim ekleyebileceğin bir ArrayList oluştur.',
        alistirmaCevabi: 'ArrayList<String> isimler = new ArrayList<>(); isimler.add("Ali"); isimler.add("Ayşe"); isimler.add("Mehmet");',
        sorular: [
          soru('ArrayList hangi pakettedir?', ['java.io', 'java.util', 'java.awt', 'java.sql'], 1, 'ArrayList java.util paketindedir.'),
          soru('Eleman eklemek için hangisi kullanılır?', ['get()', 'add()', 'size()', 'clear()'], 1, 'add eleman ekler.'),
          soru('Eleman getirmek için hangisi kullanılır?', ['remove()', 'get()', 'add()', 'sort()'], 1, 'get indeksle eleman getirir.'),
          soru('Eleman sayısı nasıl bulunur?', ['length', 'size()', 'count()', 'total()'], 1, 'ArrayList eleman sayısı size() ile bulunur.'),
          soru('ArrayList boyutu değişebilir mi?', ['Evet', 'Hayır', 'Sadece bir kez', 'Sadece boşken'], 0, 'ArrayList gerektiğinde büyüyüp küçülebilir.'),
        ],
      ),

      Konu(
        baslik: 'ArrayList İşlemleri',
        anlatim: '''
ArrayList üzerinde eleman ekleme, silme ve güncelleme yapılabilir.

set() mevcut elemanı değiştirir.
contains() elemanın bulunup bulunmadığını kontrol eder.
clear() tüm elemanları siler.
''',
        kod: '''
ArrayList<Integer> sayilar = new ArrayList<>();

sayilar.add(10);
sayilar.add(20);
sayilar.set(0, 15);

System.out.println(sayilar.contains(20));
sayilar.remove(1);
''',
        kodAciklamalari: [
          'Integer türünde liste oluşturulur.',
          'add listeye sayı ekler.',
          'set ilk elemanı 15 yapar.',
          'contains 20 değerinin bulunup bulunmadığını kontrol eder.',
          'remove belirtilen indeksteki elemanı siler.',
        ],
        alistirma: 'Bir ArrayList oluştur, içine 10 ekle ve bu değeri 20 olarak güncelle.',
        alistirmaCevabi: 'ArrayList<Integer> sayilar = new ArrayList<>(); sayilar.add(10); sayilar.set(0, 20);',
        sorular: [
          soru('set() ne yapar?', ['Eleman günceller', 'Listeyi siler', 'Eleman sayar', 'Metin alır'], 0, 'set belirli indeksteki elemanı değiştirir.'),
          soru('contains() ne yapar?', ['Eleman arar', 'Eleman ekler', 'Listeyi siler', 'Sayı toplar'], 0, 'contains elemanın bulunup bulunmadığını kontrol eder.'),
          soru('clear() ne yapar?', ['Tüm elemanları siler', 'Bir eleman ekler', 'Sıralar', 'Yazdırır'], 0, 'clear listedeki tüm elemanları temizler.'),
          soru('remove(1) neyi siler?', ['İlk elemanı', 'İkinci indeksteki elemanı', 'Son elemanı daima', 'Listeyi'], 1, 'İndeks 1 ikinci elemandır.'),
          soru('ArrayList<Integer> ne saklar?', ['Tam sayı nesneleri', 'Metinler', 'Karakterler', 'Dosyalar'], 0, 'Integer tam sayı nesnelerini temsil eder.'),
        ],
      ),

      Konu(
        baslik: 'Sınıflar (Classes)',
        anlatim: '''
Sınıflar nesnelerin özelliklerini ve davranışlarını tanımlar.

Bir sınıf içinde değişkenler ve metotlar bulunabilir.
''',
        kod: '''
class Ogrenci {
    String isim;
    int yas;

    void tanit() {
        System.out.println(isim + " " + yas);
    }
}
''',
        kodAciklamalari: [
          'class Ogrenci sınıf oluşturur.',
          'isim sınıfın özelliğidir.',
          'yas sınıfın başka bir özelliğidir.',
          'tanit sınıfın metodudur.',
          'Metot öğrencinin bilgilerini yazdırır.',
        ],
        alistirma: 'Araba adında ve renk özelliği bulunan bir sınıf oluştur.',
        alistirmaCevabi: 'class Araba { String renk; }',
        sorular: [
          soru('Sınıf oluşturmak için hangi kelime kullanılır?', ['new', 'class', 'void', 'return'], 1, 'class sınıf tanımlar.'),
          soru('Sınıf neyi tanımlar?', ['Nesnelerin özellik ve davranışlarını', 'Sadece sayıları', 'Sadece döngüleri', 'Paketleri'], 0, 'Sınıf nesnelerin yapısını tanımlar.'),
          soru('isim değişkeni neyi temsil eder?', ['Özelliği', 'Döngüyü', 'Paketi', 'Metodu'], 0, 'isim sınıfın özelliğidir.'),
          soru('Sınıf içinde metot bulunabilir mi?', ['Evet', 'Hayır', 'Sadece bir tane', 'Sadece main'], 0, 'Sınıflar metot içerebilir.'),
          soru('Ogrenci bir sınıf adı olabilir mi?', ['Evet', 'Hayır', 'Sadece küçük harfle', 'Sadece sayı ile'], 0, 'Ogrenci geçerli bir sınıf adıdır.'),
        ],
      ),

      Konu(
        baslik: 'Nesneler (Objects)',
        anlatim: '''
Nesne, bir sınıftan oluşturulan örnektir.

new anahtar kelimesi nesne oluşturmak için kullanılır.
''',
        kod: '''
class Araba {
    String renk;
}

Araba araba1 = new Araba();
araba1.renk = "Kırmızı";

System.out.println(araba1.renk);
''',
        kodAciklamalari: [
          'Araba sınıfı tanımlanır.',
          'String renk sınıfın özelliğidir.',
          'new Araba() yeni nesne oluşturur.',
          'araba1.renk nesnenin özelliğine erişir.',
          'Renk ekrana yazdırılır.',
        ],
        alistirma: 'Ogrenci sınıfından ogrenci1 adında bir nesne oluştur.',
        alistirmaCevabi: 'Ogrenci ogrenci1 = new Ogrenci();',
        sorular: [
          soru('Nesne nedir?', ['Sınıfın örneği', 'Paket', 'Döngü', 'Değişken tipi'], 0, 'Nesne sınıftan oluşturulan örnektir.'),
          soru('Nesne oluşturmak için hangi kelime kullanılır?', ['class', 'new', 'void', 'return'], 1, 'new yeni nesne oluşturur.'),
          soru('Araba araba1 neyi tanımlar?', ['Nesne değişkenini', 'Döngüyü', 'Paketi', 'Metodu'], 0, 'araba1 nesne referansını tutar.'),
          soru('Nesnenin özelliğine nasıl erişilir?', ['Nokta ile', 'Virgül ile', 'İki nokta ile', 'Tırnak ile'], 0, 'Nokta operatörüyle özelliğe erişilir.'),
          soru('new Araba() ne yapar?', ['Yeni nesne oluşturur', 'Sınıfı siler', 'Döngü başlatır', 'Metin döndürür'], 0, 'Araba sınıfından yeni nesne oluşturur.'),
        ],
      ),

      Konu(
        baslik: 'Yapıcı Metotlar (Constructor)',
        anlatim: '''
Constructor, nesne oluşturulduğunda otomatik çalışan özel bir metottur.

Sınıfla aynı isme sahiptir.
Geri dönüş tipi yazılmaz.
Genellikle nesne özelliklerine başlangıç değeri verir.
''',
        kod: '''
class Ogrenci {
    String isim;

    Ogrenci() {
        isim = "Ayşe";
    }
}
''',
        kodAciklamalari: [
          'class Ogrenci bir sınıf oluşturur.',
          'String isim öğrencinin adını tutar.',
          'Ogrenci() yapıcı metottur.',
          'Constructor nesne oluşturulunca otomatik çalışır.',
          'isim değişkenine Ayşe değeri atanır.',
        ],
        alistirma: 'Araba sınıfında marka özelliğine başlangıçta Toyota değerini veren constructor yaz.',
        alistirmaCevabi: 'class Araba { String marka; Araba() { marka = "Toyota"; } }',
        sorular: [
          soru('Constructor ne zaman çalışır?', ['Nesne oluşturulunca', 'Program silinince', 'Döngü bitince', 'Her satırda'], 0, 'Constructor nesne oluşturulurken otomatik çalışır.'),
          soru('Constructor adı neyle aynı olmalıdır?', ['Değişkenle', 'Sınıfla', 'Paketle', 'Metot türüyle'], 1, 'Constructor sınıfla aynı adı taşır.'),
          soru('Constructor için dönüş tipi yazılır mı?', ['Evet', 'Hayır', 'Sadece int', 'Sadece void'], 1, 'Constructor için dönüş tipi yazılmaz.'),
          soru('Constructor ne için kullanılır?', ['Başlangıç değerleri vermek', 'Dosya silmek', 'Döngü başlatmak', 'Paket yüklemek'], 0, 'Nesne özelliklerine başlangıç değeri verebilir.'),
          soru('Ogrenci() hangi yapıdır?', ['Constructor', 'Döngü', 'Dizi', 'Paket'], 0, 'Sınıfla aynı isimdeki bu özel yapı constructor’dır.'),
        ],
      ),

      Konu(
        baslik: 'this Anahtar Kelimesi',
        anlatim: '''
this, içinde bulunulan nesneyi temsil eder.

Özellikle sınıf değişkeni ile metot parametresi aynı isimdeyse kullanılır.
''',
        kod: '''
class Ogrenci {
    String isim;

    Ogrenci(String isim) {
        this.isim = isim;
    }
}
''',
        kodAciklamalari: [
          'Ogrenci sınıfı oluşturulur.',
          'isim sınıfın özelliğidir.',
          'Constructor aynı isimde bir parametre alır.',
          'this.isim sınıfın değişkenini belirtir.',
          'Sağdaki isim parametreden gelen değerdir.',
        ],
        alistirma: 'Araba sınıfında this kullanarak marka değerini parametreden ata.',
        alistirmaCevabi: 'this.marka = marka;',
        sorular: [
          soru('this neyi temsil eder?', ['İçinde bulunulan nesneyi', 'Başka sınıfı', 'Paketi', 'Döngüyü'], 0, 'this mevcut nesneyi temsil eder.'),
          soru('this.isim neyi belirtir?', ['Sınıf değişkenini', 'Metot adını', 'Paket adını', 'Döngüyü'], 0, 'this sınıfın isim değişkenini belirtir.'),
          soru('this ne zaman kullanışlıdır?', ['İsimler çakıştığında', 'Program kapanırken', 'Dosya silerken', 'Dizi sıralarken'], 0, 'Aynı isimli alan ve parametreleri ayırır.'),
          soru('this hangi yapıda kullanılabilir?', ['Nesneye ait metotlarda', 'Sadece yorumlarda', 'Sadece importta', 'HTML içinde'], 0, 'this nesne bağlamında kullanılır.'),
          soru('this.isim = isim ifadesinde sağdaki isim nedir?', ['Parametre', 'Sınıf', 'Paket', 'Döngü'], 0, 'Sağdaki isim metoda gelen parametredir.'),
        ],
      ),

      Konu(
        baslik: 'Kapsülleme (Encapsulation)',
        anlatim: '''
Kapsülleme, sınıf verilerini doğrudan erişime kapatıp kontrollü erişim sağlamaktır.

Genellikle private değişkenler ve public metotlar kullanılır.
''',
        kod: '''
class Ogrenci {
    private int yas;

    public void yasAyarla(int yeniYas) {
        if (yeniYas > 0) {
            yas = yeniYas;
        }
    }
}
''',
        kodAciklamalari: [
          'Ogrenci sınıfı tanımlanır.',
          'private yas değişkenine dışarıdan doğrudan erişimi sınırlar.',
          'public metot dışarıdan çağrılabilir.',
          'yeniYas parametresi yeni değeri alır.',
          'if geçerli bir yaş olup olmadığını kontrol eder.',
        ],
        alistirma: 'private bir bakiye değişkeni oluştur.',
        alistirmaCevabi: 'private double bakiye;',
        sorular: [
          soru('Kapsülleme ne sağlar?', ['Kontrollü veri erişimi', 'Sınırsız erişim', 'Döngü oluşturma', 'Paket silme'], 0, 'Kapsülleme veriye kontrollü erişim sağlar.'),
          soru('private ne işe yarar?', ['Erişimi sınırlar', 'Ekrana yazdırır', 'Döngü başlatır', 'Nesne oluşturur'], 0, 'private üyeye doğrudan erişimi sınırlar.'),
          soru('Kapsüllemede hangi metotlar sık kullanılır?', ['Getter ve Setter', 'main ve run', 'for ve while', 'print ve scan'], 0, 'Getter ve Setter kontrollü erişim sağlar.'),
          soru('public ne anlama gelir?', ['Genel erişime açık', 'Sadece gizli', 'Sadece sayısal', 'Döngüsel'], 0, 'public üyeye erişimi açık hale getirir.'),
          soru('Kapsülleme hangi yapıyla ilişkilidir?', ['Nesne yönelimli programlama', 'Sadece HTML', 'Sadece SQL', 'İşletim sistemi'], 0, 'Kapsülleme nesne yönelimli programlama ilkesidir.'),
        ],
      ),

      Konu(
        baslik: 'Getter ve Setter',
        anlatim: '''
Getter bir değişkenin değerini okumak için kullanılır.
Setter bir değişkenin değerini değiştirmek için kullanılır.

Bu metotlar private değişkenlere kontrollü erişim sağlar.
''',
        kod: '''
class Ogrenci {
    private String isim;

    public String getIsim() {
        return isim;
    }

    public void setIsim(String isim) {
        this.isim = isim;
    }
}
''',
        kodAciklamalari: [
          'private isim değişkeni dışarıdan doğrudan erişime kapalıdır.',
          'getIsim mevcut ismi döndürür.',
          'return isim değeri geri gönderir.',
          'setIsim yeni bir isim alır.',
          'this.isim sınıf değişkenini belirtir.',
        ],
        alistirma: 'private int yas değişkeni için getter metodu yaz.',
        alistirmaCevabi: 'public int getYas() { return yas; }',
        sorular: [
          soru('Getter ne yapar?', ['Değer okur', 'Değer siler', 'Döngü oluşturur', 'Sınıf siler'], 0, 'Getter değişkenin değerini döndürür.'),
          soru('Setter ne yapar?', ['Değer değiştirir', 'Değer okur', 'Program kapatır', 'Paket açar'], 0, 'Setter değişkene yeni değer atar.'),
          soru('Getter genellikle hangi komutu kullanır?', ['return', 'break', 'continue', 'import'], 0, 'Getter değeri return ile döndürür.'),
          soru('setIsim(String isim) ne alır?', ['String parametre', 'int parametre', 'Dizi', 'Dosya'], 0, 'Metot String türünde parametre alır.'),
          soru('Getter ve Setter hangi kavramla ilişkilidir?', ['Kapsülleme', 'Döngü', 'Dizi', 'Paket'], 0, 'Kapsülleme içinde kontrollü erişim sağlarlar.'),
        ],
      ),

      Konu(
        baslik: 'Kalıtım (Inheritance)',
        anlatim: '''
Kalıtım, bir sınıfın başka bir sınıfın özelliklerini ve metotlarını devralmasıdır.

extends anahtar kelimesi kullanılır.
''',
        kod: '''
class Hayvan {
    void sesCikar() {
        System.out.println("Ses çıkarıyor");
    }
}

class Kedi extends Hayvan {
}
''',
        kodAciklamalari: [
          'Hayvan üst sınıftır.',
          'sesCikar üst sınıfın metodudur.',
          'Kedi alt sınıftır.',
          'extends Kedi sınıfının Hayvan sınıfından kalıtım aldığını belirtir.',
          'Kedi sınıfı üst sınıfın erişilebilir metodunu kullanabilir.',
        ],
        alistirma: 'Calisan sınıfından kalıtım alan Yazilimci sınıfı oluştur.',
        alistirmaCevabi: 'class Yazilimci extends Calisan { }',
        sorular: [
          soru('Kalıtım için hangi kelime kullanılır?', ['extends', 'implements', 'import', 'return'], 0, 'extends kalıtım belirtir.'),
          soru('Kalıtım ne sağlar?', ['Kodun yeniden kullanılmasını', 'Kodun silinmesini', 'Dosya indirmeyi', 'Ekranı temizlemeyi'], 0, 'Alt sınıf üst sınıfın özelliklerini kullanabilir.'),
          soru('Üst sınıftan türeyen sınıfa ne denir?', ['Alt sınıf', 'Paket', 'Metot', 'Dizi'], 0, 'Kalıtım alan sınıf alt sınıftır.'),
          soru('Kedi extends Hayvan ne demektir?', ['Kedi Hayvan sınıfından kalıtım alır', 'Hayvan Kedi olur', 'Kedi silinir', 'Yeni paket açılır'], 0, 'Kedi sınıfı Hayvan sınıfını genişletir.'),
          soru('Java sınıfları doğrudan kaç sınıftan kalıtım alabilir?', ['Bir', 'İki', 'Üç', 'Sınırsız'], 0, 'Java sınıfları doğrudan tek bir sınıftan kalıtım alır.'),
        ],
      ),

      Konu(
        baslik: 'super Anahtar Kelimesi',
        anlatim: '''
super, üst sınıfın üyelerine erişmek için kullanılır.

Üst sınıfın constructor metodunu çağırmak için super() yazılır.
''',
        kod: '''
class Hayvan {
    String isim = "Hayvan";
}

class Kedi extends Hayvan {
    void bilgi() {
        System.out.println(super.isim);
    }
}
''',
        kodAciklamalari: [
          'Hayvan üst sınıftır.',
          'isim üst sınıfta tanımlanmıştır.',
          'Kedi sınıfı Hayvan sınıfından kalıtım alır.',
          'super.isim üst sınıftaki isim değişkenini belirtir.',
          'Bilgi metodu bu değeri ekrana yazdırır.',
        ],
        alistirma: 'Alt sınıf constructor içinde üst sınıf constructor metodunu çağır.',
        alistirmaCevabi: 'super();',
        sorular: [
          soru('super neyi temsil eder?', ['Üst sınıfı', 'Alt sınıfı', 'Diziyi', 'Paketi'], 0, 'super üst sınıfı belirtir.'),
          soru('super.isim neye erişir?', ['Üst sınıftaki isim alanına', 'Alt sınıfın main metoduna', 'Pakete', 'Döngüye'], 0, 'Üst sınıftaki isim değişkenine erişir.'),
          soru('super() ne yapar?', ['Üst sınıf constructor metodunu çağırır', 'Nesne siler', 'Dizi oluşturur', 'Dosya açar'], 0, 'super() üst sınıfın constructor metodunu çağırır.'),
          soru('super hangi yapıyla ilişkilidir?', ['Kalıtım', 'Döngü', 'Dizi', 'String'], 0, 'super kalıtımda kullanılır.'),
          soru('super kullanımı hangi sınıfta görülür?', ['Alt sınıfta', 'Sadece üst sınıfta', 'Paket içinde', 'Yorum satırında'], 0, 'Alt sınıf üst sınıf üyelerine super ile erişebilir.'),
        ],
      ),

      Konu(
        baslik: 'Çok Biçimlilik (Polymorphism)',
        anlatim: '''
Polymorphism çok biçimlilik anlamına gelir.

Aynı üst sınıf türündeki referans farklı alt sınıf nesnelerini gösterebilir.
''',
        kod: '''
class Hayvan {
    void ses() {
        System.out.println("Hayvan sesi");
    }
}

class Kedi extends Hayvan {
    void ses() {
        System.out.println("Miyav");
    }
}

Hayvan h = new Kedi();
h.ses();
''',
        kodAciklamalari: [
          'Hayvan üst sınıfı tanımlanır.',
          'ses metodu üst sınıfta bulunur.',
          'Kedi sınıfı Hayvan sınıfından kalıtım alır.',
          'Kedi ses metodunu yeniden tanımlar.',
          'Hayvan türündeki h değişkeni Kedi nesnesini tutar.',
          'Çağrıda nesnenin Kedi sürümü çalışır.',
        ],
        alistirma: 'Hayvan türündeki değişkenle bir Kedi nesnesi oluştur.',
        alistirmaCevabi: 'Hayvan h = new Kedi();',
        sorular: [
          soru('Polymorphism ne demektir?', ['Çok biçimlilik', 'Kapsülleme', 'Kalıtım', 'Döngü'], 0, 'Polymorphism çok biçimlilik anlamına gelir.'),
          soru('Aynı üst tür farklı nesneleri gösterebilir mi?', ['Evet', 'Hayır', 'Sadece metinleri', 'Sadece sayıları'], 0, 'Üst sınıf referansı alt sınıf nesnesini tutabilir.'),
          soru('Metot yeniden tanımlama neyle ilişkilidir?', ['Polymorphism', 'Dizi', 'Paket', 'Dosya'], 0, 'Override çok biçimlilikte kullanılır.'),
          soru('Hayvan h = new Kedi() ifadesinde nesne türü nedir?', ['Kedi', 'Hayvan', 'String', 'int'], 0, 'Oluşturulan gerçek nesne Kedi türündedir.'),
          soru('Çok biçimlilik hangi programlama yaklaşımının ilkesidir?', ['Nesne yönelimli', 'Prosedürel olmayan tek yaklaşım', 'İşaretleme', 'Sorgulama'], 0, 'Polymorphism nesne yönelimli programlama ilkesidir.'),
        ],
      ),

      Konu(
        baslik: 'Method Overloading',
        anlatim: '''
Overloading aynı isimde birden fazla metot tanımlamaktır.

Metotların parametre sayısı veya parametre türleri farklı olmalıdır.
''',
        kod: '''
class Hesap {
    int topla(int a, int b) {
        return a + b;
    }

    int topla(int a, int b, int c) {
        return a + b + c;
    }
}
''',
        kodAciklamalari: [
          'Hesap sınıfı tanımlanır.',
          'İlk topla metodu iki parametre alır.',
          'İkinci topla metodu üç parametre alır.',
          'İki metodun adı aynıdır.',
          'Parametre sayıları farklı olduğu için overloading oluşur.',
        ],
        alistirma: 'iki int parametre alan ve toplayan metot ile üç int parametre alan başka bir topla metodu oluştur.',
        alistirmaCevabi: 'int topla(int a, int b) { return a + b; } int topla(int a, int b, int c) { return a + b + c; }',
        sorular: [
          soru('Overloading ne demektir?', ['Aynı isimli farklı parametreli metotlar', 'Sınıf silme', 'Dizi oluşturma', 'Dosya açma'], 0, 'Overloading metotların farklı parametrelerle aynı adı taşımasıdır.'),
          soru('Overloading için ne farklı olmalıdır?', ['Parametre listesi', 'Sadece metot adı', 'Sınıf adı', 'Paket adı'], 0, 'Parametre sayısı veya türü farklı olmalıdır.'),
          soru('Sadece dönüş tipini değiştirmek yeterli midir?', ['Evet', 'Hayır', 'Sadece int ise', 'Sadece void ise'], 1, 'Yalnızca dönüş tipinin değişmesi overloading için yeterli değildir.'),
          soru('İki topla metodu farklı sayıda parametre alabilir mi?', ['Evet', 'Hayır', 'Sadece static ise', 'Sadece private ise'], 0, 'Parametre sayıları farklı olabilir.'),
          soru('Overloading hangi sınıfta bulunabilir?', ['Aynı sınıfta', 'Sadece başka pakette', 'Sadece arayüzde', 'Sadece dosyada'], 0, 'Aynı sınıfta birden fazla aynı isimli metot tanımlanabilir.'),
        ],
      ),

      Konu(
        baslik: 'Method Overriding',
        anlatim: '''
Overriding, alt sınıfın üst sınıftan gelen metodu yeniden tanımlamasıdır.

Metot adı ve parametre listesi aynı olmalıdır.
@Override açıklama etiketi olarak kullanılır.
''',
        kod: '''
class Hayvan {
    void ses() {
        System.out.println("Ses");
    }
}

class Kedi extends Hayvan {
    @Override
    void ses() {
        System.out.println("Miyav");
    }
}
''',
        kodAciklamalari: [
          'Hayvan üst sınıftır.',
          'ses üst sınıfta tanımlanır.',
          'Kedi Hayvan sınıfından kalıtım alır.',
          '@Override metot yeniden tanımlamasını belirtir.',
          'Kedi kendi ses metodunu kullanır.',
        ],
        alistirma: 'Hayvan sınıfındaki ses metodunu Köpek sınıfında yeniden tanımla.',
        alistirmaCevabi: '@Override void ses() { System.out.println("Hav"); }',
        sorular: [
          soru('Overriding ne demektir?', ['Metodu yeniden tanımlama', 'Metot silme', 'Dizi sıralama', 'Paket ekleme'], 0, 'Alt sınıf üst sınıftaki metodu yeniden tanımlar.'),
          soru('@Override neyi belirtir?', ['Yeniden tanımlamayı', 'Yeni paket eklemeyi', 'Döngüyü', 'Değişkeni'], 0, '@Override metot ezmeyi belirtir.'),
          soru('Overriding hangi yapıyla ilişkilidir?', ['Kalıtım', 'Dosya', 'Dizi', 'Scanner'], 0, 'Alt sınıf üst sınıf metodunu yeniden tanımlar.'),
          soru('Overriding için metot adı aynı olmalı mı?', ['Evet', 'Hayır', 'Sadece sayıysa', 'Sadece private ise'], 0, 'Metot adı aynı olmalıdır.'),
          soru('Overriding ve Overloading aynı şey midir?', ['Evet', 'Hayır', 'Her zaman', 'Sadece static ise'], 1, 'Overriding yeniden tanımlama, overloading farklı parametreli aynı isimli metotlardır.'),
        ],
      ),

      Konu(
        baslik: 'Soyut Sınıflar (Abstract)',
        anlatim: '''
abstract anahtar kelimesi soyut sınıf ve metot tanımlamak için kullanılır.

Soyut sınıftan doğrudan nesne oluşturulamaz.
Alt sınıflar soyut metotları tamamlayabilir.
''',
        kod: '''
abstract class Sekil {
    abstract void ciz();
}

class Kare extends Sekil {
    @Override
    void ciz() {
        System.out.println("Kare çizildi");
    }
}
''',
        kodAciklamalari: [
          'abstract class soyut sınıf oluşturur.',
          'abstract void ciz() gövdesiz soyut metottur.',
          'Kare sınıfı Sekil sınıfından kalıtım alır.',
          '@Override metodu yeniden tanımlar.',
          'Kare kendi ciz metodunu uygular.',
        ],
        alistirma: 'abstract class Hayvan ve abstract void ses() tanımla.',
        alistirmaCevabi: 'abstract class Hayvan { abstract void ses(); }',
        sorular: [
          soru('Soyut sınıf hangi kelimeyle tanımlanır?', ['abstract', 'static', 'final', 'private'], 0, 'abstract soyut sınıf tanımlar.'),
          soru('Soyut sınıftan doğrudan nesne oluşturulabilir mi?', ['Evet', 'Hayır', 'Sadece int ile', 'Sadece static ile'], 1, 'Soyut sınıftan doğrudan nesne oluşturulamaz.'),
          soru('Soyut metot nasıl tanımlanır?', ['Gövdesiz', 'Mutlaka döngülü', 'Sadece private', 'Sadece main'], 0, 'Soyut metot gövde içermez.'),
          soru('Alt sınıf soyut metodu ne yapabilir?', ['Uygulayabilir', 'Silemez', 'Paket yapar', 'Diziye çevirir'], 0, 'Alt sınıf soyut metodu uygulayabilir.'),
          soru('abstract hangi konuyla ilgilidir?', ['Soyutlama', 'Dosya', 'Döngü', 'Girdi'], 0, 'abstract soyutlama için kullanılır.'),
        ],
      ),

      Konu(
        baslik: 'Interface',
        anlatim: '''
Interface, sınıfların uygulayacağı metotları tanımlayan bir yapıdır.

implements anahtar kelimesiyle bir sınıf interface'i uygular.
''',
        kod: '''
interface Ucabilir {
    void uc();
}

class Kus implements Ucabilir {
    public void uc() {
        System.out.println("Kuş uçuyor");
    }
}
''',
        kodAciklamalari: [
          'interface Ucabilir arayüz oluşturur.',
          'void uc() uygulanması gereken metodu belirtir.',
          'Kus sınıfı arayüzü uygular.',
          'implements arayüz uygulandığını belirtir.',
          'Kus sınıfı uc metodunu tanımlar.',
        ],
        alistirma: 'Calisabilir adında bir interface ve calis() metodu tanımla.',
        alistirmaCevabi: 'interface Calisabilir { void calis(); }',
        sorular: [
          soru('Interface ne demektir?', ['Arayüz', 'Döngü', 'Dizi', 'Dosya'], 0, 'Interface arayüz anlamına gelir.'),
          soru('Interface uygulamak için hangi kelime kullanılır?', ['extends', 'implements', 'super', 'this'], 1, 'implements arayüz uygulamak için kullanılır.'),
          soru('Interface nasıl tanımlanır?', ['interface', 'class', 'void', 'new'], 0, 'interface anahtar kelimesi kullanılır.'),
          soru('Bir sınıf birden fazla interface uygulayabilir mi?', ['Evet', 'Hayır', 'Sadece bir', 'Sadece iki'], 0, 'Bir sınıf birden fazla interface uygulayabilir.'),
          soru('Kus implements Ucabilir ne demektir?', ['Kus arayüzü uygular', 'Kus arayüzü siler', 'Kus üst sınıftır', 'Kus paket açar'], 0, 'Kus sınıfı Ucabilir arayüzünü uygular.'),
        ],
      ),

      Konu(
        baslik: 'static Anahtar Kelimesi',
        anlatim: '''
static sınıfa ait üyeleri tanımlar.

static değişken sınıfın ortak değişkenidir.
static metot nesne oluşturmadan çağrılabilir.
''',
        kod: '''
class Matematik {
    static double PI = 3.14;

    static int kare(int sayi) {
        return sayi * sayi;
    }
}

System.out.println(Matematik.PI);
System.out.println(Matematik.kare(5));
''',
        kodAciklamalari: [
          'Matematik sınıfı oluşturulur.',
          'static PI sınıfa ait ortak değişkendir.',
          'static kare sınıf metodudur.',
          'return sayının karesini döndürür.',
          'Sınıf adı üzerinden üyeler çağrılır.',
        ],
        alistirma: 'static int topla(int a, int b) metodunu oluştur.',
        alistirmaCevabi: 'static int topla(int a, int b) { return a + b; }',
        sorular: [
          soru('static neyi belirtir?', ['Sınıfa ait üyeyi', 'Sadece nesneye ait üyeyi', 'Döngüyü', 'Dosyayı'], 0, 'static sınıfa ait üyeleri belirtir.'),
          soru('static metoda nesne oluşturmadan erişilebilir mi?', ['Evet', 'Hayır', 'Sadece private ise', 'Sadece void ise'], 0, 'Sınıf adı üzerinden çağrılabilir.'),
          soru('static değişken kaç ortak kopya mantığıyla çalışır?', ['Sınıfa ait bir', 'Her nesneye ayrı', 'Hiçbir', 'Her metoda ayrı'], 0, 'static alan sınıf düzeyinde bulunur.'),
          soru('Matematik.kare(5) neyi çağırır?', ['Sınıf metodunu', 'Constructor', 'Diziyi', 'Paketi'], 0, 'Sınıf adı üzerinden static metot çağrılır.'),
          soru('static hangi üyelerde kullanılabilir?', ['Değişken ve metotlarda', 'Sadece yorumlarda', 'Sadece dizilerde', 'Sadece importta'], 0, 'static değişken ve metotlarda kullanılabilir.'),
        ],
      ),

      Konu(
        baslik: 'final Anahtar Kelimesi',
        anlatim: '''
final değişkenin yeniden atanmasını engeller.

final metot alt sınıfta override edilemez.
final sınıftan kalıtım alınamaz.
''',
        kod: '''
final int yas = 20;

// yas = 25; // Hata verir

final class GuvenliSinif {
}
''',
        kodAciklamalari: [
          'final int yas sabit bir değişken tanımlar.',
          'yas değişkenine ilk değeri atanır.',
          'Tekrar değer atamak derleme hatasına neden olur.',
          'final class kalıtım alınmasını engeller.',
        ],
        alistirma: 'PI adında 3.14 değerli final double değişkeni oluştur.',
        alistirmaCevabi: 'final double PI = 3.14;',
        sorular: [
          soru('final değişkenin özelliği nedir?', ['Yeniden atanamaz', 'Her zaman değişir', 'Metot oluşturur', 'Dizi siler'], 0, 'final değişkene bir kez değer atanır.'),
          soru('final metot override edilebilir mi?', ['Evet', 'Hayır', 'Sadece static ise', 'Sadece public ise'], 1, 'final metot alt sınıfta yeniden tanımlanamaz.'),
          soru('final sınıftan kalıtım alınabilir mi?', ['Evet', 'Hayır', 'Sadece bir kez', 'Sadece interface ile'], 1, 'final sınıf genişletilemez.'),
          soru('final double PI = 3.14 ne tanımlar?', ['Sabit ondalıklı değer', 'Metot', 'Döngü', 'Paket'], 0, 'final değişken yeniden atanamaz.'),
          soru('final hangi amaçla kullanılır?', ['Değişmezlik sağlamak', 'Kullanıcıdan veri almak', 'Dosya okumak', 'Döngü kurmak'], 0, 'final yeniden atamayı engeller.'),
        ],
      ),

      Konu(
        baslik: 'Paketler (Packages)',
        anlatim: '''
Paketler sınıfları düzenli gruplar halinde tutar.

package ifadesi paketi belirtir.
import başka paketteki sınıfları kullanmayı sağlar.
''',
        kod: '''
package okul;

import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
    }
}
''',
        kodAciklamalari: [
          'package okul sınıfın paketini belirtir.',
          'import Scanner sınıfını programa ekler.',
          'public class Main sınıf oluşturur.',
          'main programın başlangıç metodudur.',
          'Scanner nesnesi oluşturulur.',
        ],
        alistirma: 'java.util paketinden ArrayList sınıfını içe aktar.',
        alistirmaCevabi: 'import java.util.ArrayList;',
        sorular: [
          soru('Paket tanımlamak için hangisi kullanılır?', ['package', 'import', 'class', 'new'], 0, 'package paket adını belirtir.'),
          soru('Başka paketten sınıf kullanmak için ne yazılır?', ['import', 'return', 'extends', 'break'], 0, 'import sınıfı içe aktarır.'),
          soru('java.util.Scanner hangi pakettedir?', ['java.io', 'java.util', 'java.sql', 'java.awt'], 1, 'Scanner java.util paketindedir.'),
          soru('Paketler ne sağlar?', ['Kodları düzenler', 'Programı siler', 'Döngü kurar', 'Değişkeni artırır'], 0, 'Paketler sınıfları gruplandırır.'),
          soru('package ifadesi genellikle dosyanın neresinde bulunur?', ['En başında', 'En sonunda', 'main içinde', 'Döngü içinde'], 0, 'Paket bildirimi importlardan önce dosyanın başında bulunur.'),
        ],
      ),

      Konu(
        baslik: 'Erişim Belirleyicileri',
        anlatim: '''
Erişim belirleyicileri sınıf üyelerine nereden erişilebileceğini belirler.

public: Her yerden erişim.
private: Sadece tanımlandığı sınıf içinden erişim.
protected: Paket içinden ve alt sınıflardan erişim.
Varsayılan erişim: Aynı paket içinden erişim.
''',
        kod: '''
class Ogrenci {
    public String isim;
    private int yas;
    protected String bolum;
    String okul;
}
''',
        kodAciklamalari: [
          'public isim her yerden erişilebilir.',
          'private yas sadece sınıf içinde erişilebilir.',
          'protected bolum paket ve alt sınıf kurallarına göre erişilir.',
          'okul varsayılan erişim düzeyindedir.',
          'Varsayılan erişim aynı paketle sınırlıdır.',
        ],
        alistirma: 'Sadece sınıf içinde erişilebilen private String sifre değişkeni tanımla.',
        alistirmaCevabi: 'private String sifre;',
        sorular: [
          soru('Her yerden erişim sağlayan belirleyici hangisidir?', ['private', 'public', 'protected', 'default'], 1, 'public genel erişim sağlar.'),
          soru('Sadece sınıf içinde erişilebilen hangisidir?', ['public', 'private', 'protected', 'static'], 1, 'private sınıf içi erişim sağlar.'),
          soru('protected hangi erişimi destekler?', ['Paket ve alt sınıf', 'Sadece aynı metot', 'Hiçbir yer', 'Sadece main'], 0, 'protected paket ve alt sınıflara erişim sağlar.'),
          soru('Belirleyici yazılmazsa hangi erişim uygulanır?', ['public', 'private', 'Varsayılan', 'final'], 2, 'Belirleyici yoksa paket düzeyinde varsayılan erişim olur.'),
          soru('Erişim belirleyicileri neyi kontrol eder?', ['Erişimi', 'Döngüyü', 'Sayıyı', 'Dosya boyutunu'], 0, 'Sınıf üyelerine erişimi belirler.'),
        ],
      ),

      Konu(
        baslik: 'Exception Handling',
        anlatim: '''
Exception, program çalışırken ortaya çıkan istisnai durumdur.

Hata yönetimi programın beklenmeyen durumlarda kontrollü davranmasını sağlar.
''',
        kod: '''
int sayi = 10;
int bolen = 0;

try {
    int sonuc = sayi / bolen;
} catch (ArithmeticException hata) {
    System.out.println("Sıfıra bölme yapılamaz");
}
''',
        kodAciklamalari: [
          'sayi değişkeni 10 değerini alır.',
          'bolen değişkeni 0 değerini alır.',
          'try hata oluşabilecek kodu içerir.',
          'catch oluşan istisnayı yakalar.',
          'Hata mesajı ekrana yazdırılır.',
        ],
        alistirma: 'Sıfıra bölme işlemini try-catch ile kontrol et.',
        alistirmaCevabi: 'try { int sonuc = 10 / 0; } catch (ArithmeticException hata) { System.out.println("Hata"); }',
        sorular: [
          soru('Exception ne demektir?', ['İstisnai durum', 'Dizi', 'Paket', 'Sınıf'], 0, 'Exception çalışma sırasında oluşan istisnai durumdur.'),
          soru('Hata oluşabilecek kod hangi blokta bulunur?', ['try', 'catch', 'finally', 'import'], 0, 'try hata oluşabilecek kodu içerir.'),
          soru('Hata hangi blokta yakalanır?', ['try', 'catch', 'class', 'main'], 1, 'catch istisnayı yakalar.'),
          soru('Sıfıra tam sayı bölme hangi hataya yol açar?', ['ArithmeticException', 'IOException', 'NullPointerException', 'ClassNotFoundException'], 0, 'Tam sayıyı sıfıra bölmek ArithmeticException oluşturur.'),
          soru('Hata yönetimi ne sağlar?', ['Kontrollü hata yönetimi', 'Sınıf silme', 'Dizi oluşturma', 'Paket indirme'], 0, 'Beklenmeyen durumların kontrollü ele alınmasını sağlar.'),
        ],
      ),

      Konu(
        baslik: 'try-catch-finally',
        anlatim: '''
try hata oluşabilecek kodu çalıştırır.
catch oluşan hatayı yakalar.
finally genellikle hata olsa da olmasa da çalışır.
''',
        kod: '''
try {
    System.out.println("İşlem başladı");
} catch (Exception hata) {
    System.out.println("Hata oluştu");
} finally {
    System.out.println("İşlem tamamlandı");
}
''',
        kodAciklamalari: [
          'try işlem yapılacak kodu içerir.',
          'catch hata oluşursa çalışır.',
          'Exception genel istisna sınıfıdır.',
          'finally temizlik işlemleri için kullanılabilir.',
          'finally normal akışta da hata durumunda da çalışır.',
        ],
        alistirma: 'try ve finally kullanarak iki mesaj yazdır.',
        alistirmaCevabi: 'try { System.out.println("Başladı"); } finally { System.out.println("Bitti"); }',
        sorular: [
          soru('finally ne zaman çalışır?', ['Genellikle her durumda', 'Sadece hata varsa', 'Sadece hata yoksa', 'Hiçbir zaman'], 0, 'finally normal akışta ve çoğu hata durumunda çalışır.'),
          soru('catch ne yapar?', ['Hatayı yakalar', 'Döngü kurar', 'Sınıf oluşturur', 'Değer döndürür'], 0, 'catch istisnayı yakalar.'),
          soru('try bloğu ne içerir?', ['Hata oluşabilecek kodu', 'Sadece yorumları', 'Paket adını', 'Sınıf adını'], 0, 'try kontrol edilmek istenen kodu içerir.'),
          soru('finally hangi amaçla kullanılabilir?', ['Temizlik işlemleri', 'Dizi oluşturma', 'Kalıtım', 'Toplama'], 0, 'Kaynak kapatma gibi işlemlerde kullanılabilir.'),
          soru('try-catch-finally hangi konuyla ilgilidir?', ['Hata yönetimi', 'Döngü', 'Dizi', 'Kalıtım'], 0, 'Bu yapı istisna yönetimi sağlar.'),
        ],
      ),

      Konu(
        baslik: 'Dosya İşlemleri',
        anlatim: '''
Java'da dosya işlemleri için java.io ve java.nio paketleri kullanılabilir.

Files sınıfı dosya okuma ve yazma işlemlerini kolaylaştırır.
''',
        kod: '''
import java.nio.file.Files;
import java.nio.file.Path;

Path dosya = Path.of("notlar.txt");

try {
    Files.writeString(dosya, "Merhaba Java");
    String icerik = Files.readString(dosya);
    System.out.println(icerik);
} catch (Exception hata) {
    System.out.println("Dosya işlemi başarısız");
}
''',
        kodAciklamalari: [
          'Files dosya işlemlerinde kullanılır.',
          'Path dosyanın konumunu temsil eder.',
          'Path.of dosya yolunu oluşturur.',
          'writeString dosyaya metin yazar.',
          'readString dosyanın içeriğini okur.',
          'catch dosya işlemi hatalarını yakalar.',
        ],
        alistirma: 'Files.writeString kullanarak mesaj.txt dosyasına Merhaba yaz.',
        alistirmaCevabi: 'Files.writeString(Path.of("mesaj.txt"), "Merhaba");',
        sorular: [
          soru('Path neyi temsil eder?', ['Dosya yolunu', 'Döngüyü', 'Sınıfı', 'Metodu'], 0, 'Path dosya veya klasör yolunu temsil eder.'),
          soru('Dosyaya metin yazmak için hangisi kullanılır?', ['readString', 'writeString', 'length', 'contains'], 1, 'writeString dosyaya metin yazar.'),
          soru('Dosyadan metin okumak için hangisi kullanılır?', ['writeString', 'readString', 'add', 'remove'], 1, 'readString dosya içeriğini okur.'),
          soru('Files hangi paket içindedir?', ['java.nio.file', 'java.util', 'java.awt', 'java.sql'], 0, 'Files java.nio.file paketindedir.'),
          soru('Dosya işlemlerinde hata yönetimi neden önemlidir?', ['Dosya bulunamayabilir', 'Sayılar artar', 'Döngü gerekir', 'Metot silinir'], 0, 'Dosya bulunamaması gibi durumlar istisna oluşturabilir.'),
        ],
      ),

      Konu(
        baslik: 'HashMap',
        anlatim: '''
HashMap anahtar-değer çiftleri saklar.

put() eleman ekler.
get() anahtara karşılık gelen değeri getirir.
remove() eleman siler.
containsKey() anahtarın varlığını kontrol eder.
''',
        kod: '''
import java.util.HashMap;

HashMap<String, Integer> notlar = new HashMap<>();

notlar.put("Ali", 85);
notlar.put("Ayşe", 90);

System.out.println(notlar.get("Ali"));
System.out.println(notlar.containsKey("Ayşe"));
''',
        kodAciklamalari: [
          'HashMap sınıfı içe aktarılır.',
          'String anahtar, Integer değer türünü belirtir.',
          'put anahtar ve değer ekler.',
          'get verilen anahtarın değerini getirir.',
          'containsKey anahtarın bulunup bulunmadığını kontrol eder.',
        ],
        alistirma: 'ogrenci adında String-Integer türünde HashMap oluştur ve Ali için 80 notunu ekle.',
        alistirmaCevabi: 'HashMap<String, Integer> ogrenci = new HashMap<>(); ogrenci.put("Ali", 80);',
        sorular: [
          soru('HashMap ne saklar?', ['Anahtar-değer çiftleri', 'Sadece tek sayı', 'Sadece metot', 'Dosya yolları'], 0, 'HashMap anahtar-değer çiftleri tutar.'),
          soru('Eleman eklemek için hangisi kullanılır?', ['get()', 'put()', 'remove()', 'size()'], 1, 'put anahtar ve değer ekler.'),
          soru('Anahtara ait değeri getirmek için hangisi kullanılır?', ['put()', 'get()', 'clear()', 'add()'], 1, 'get anahtarın değerini getirir.'),
          soru('containsKey neyi kontrol eder?', ['Anahtarın varlığını', 'Değerin uzunluğunu', 'Dosya boyutunu', 'Döngüyü'], 0, 'containsKey anahtarın bulunup bulunmadığını kontrol eder.'),
          soru('HashMap anahtarları benzersiz midir?', ['Evet', 'Hayır', 'Sadece sayılar', 'Sadece metinler'], 0, 'Her anahtar benzersizdir; aynı anahtar eklenirse değeri güncellenir.'),
        ],
      ),

      Konu(
        baslik: 'Lambda İfadeleri',
        anlatim: '''
Lambda ifadeleri kısa fonksiyon benzeri ifadeler yazmayı sağlar.

Özellikle fonksiyonel arayüzlerle kullanılır.
-> işareti parametre ile işlem gövdesini ayırır.
''',
        kod: '''
interface Selam {
    void mesaj(String isim);
}

Selam selam = (isim) -> {
    System.out.println("Merhaba " + isim);
};

selam.mesaj("Ayşe");
''',
        kodAciklamalari: [
          'Selam arayüzü tanımlanır.',
          'mesaj metodu bir String parametre alır.',
          'Lambda ifadesi arayüz metodunun davranışını tanımlar.',
          '-> parametre ve işlem gövdesini ayırır.',
          'selam.mesaj metodu çağırır.',
        ],
        alistirma: 'Bir sayı alıp karesini ekrana yazdıran IntConsumer lambda ifadesi oluştur.',
        alistirmaCevabi: 'IntConsumer kare = sayi -> System.out.println(sayi * sayi);',
        sorular: [
          soru('Lambda ifadesinde hangi işaret kullanılır?', ['->', '==', '!=', '&&'], 0, 'Lambda ifadesinde ok işareti kullanılır.'),
          soru('Lambda ifadeleri ne sağlar?', ['Kısa fonksiyonel ifadeler', 'Dosya silme', 'Dizi boyutu', 'Paket oluşturma'], 0, 'Lambda ifadeleri davranışları kısa biçimde ifade eder.'),
          soru('Lambda ifadeleri genellikle neyle kullanılır?', ['Fonksiyonel arayüzlerle', 'Sadece dizilerle', 'Sadece dosyalarla', 'Sadece sınıf değişkenleriyle'], 0, 'Lambda ifadeleri fonksiyonel arayüzleri uygulayabilir.'),
          soru('(isim) -> neyi belirtir?', ['Lambda parametresini ve gövde başlangıcını', 'Döngü bitişini', 'Sınıf adını', 'Dosya yolunu'], 0, 'Ok işareti parametre ile işlem gövdesini ayırır.'),
          soru('Lambda ifadeleri hangi Java özelliğiyle ilişkilidir?', ['Fonksiyonel programlama', 'Sadece kalıtım', 'Dosya yönetimi', 'Dizi indeksi'], 0, 'Lambda ifadeleri fonksiyonel programlama yaklaşımını destekler.'),
        ],
      ),

    ],
  ),

  // ================= C =================

  Ders(
    ad: 'C',
    aciklama: 'Temel ve sistem programlama',
    ikon: Icons.terminal,
    konular: [
      Konu(
        baslik: 'C Programlamaya Giriş',
        anlatim: '''
C, sistem programlama ve genel amaçlı yazılım geliştirme alanlarında kullanılan bir dildir.

C programlarında genellikle stdio.h kütüphanesi kullanılır.

main() fonksiyonu programın başlangıç noktasıdır.

printf() ekrana çıktı verir.
''',
        kod: '''
#include <stdio.h>

int main() {
    printf("Merhaba C");
    return 0;
}
''',
        kodAciklamalari: [
          '#include <stdio.h>: Giriş-çıkış kütüphanesini ekler.',
          'int main(): Programın başlangıç fonksiyonudur.',
          'printf(): Ekrana çıktı verir.',
          'return 0: Programın başarıyla tamamlandığını belirtir.',
        ],
        alistirma: 'Ekrana Merhaba C yazdıran printf komutunu yaz.',
        alistirmaCevabi: 'printf("Merhaba C");',
        sorular: [
          soru('C dilinde ekrana çıktı vermek için hangisi kullanılır?', [
            'print()',
            'printf()',
            'echo()',
            'display()',
          ], 1, 'C dilinde printf() kullanılır.'),

          soru('stdio.h ne tür bir kütüphanedir?', [
            'Giriş-çıkış',
            'Grafik',
            'Ses',
            'Veritabanı',
          ], 0, 'stdio.h standart giriş-çıkış işlemlerini sağlar.'),

          soru('C programının başlangıç fonksiyonu hangisidir?', [
            'start()',
            'main()',
            'begin()',
            'open()',
          ], 1, 'C programı main fonksiyonundan başlar.'),

          soru('return 0 genellikle neyi belirtir?', [
            'Hata oluştuğunu',
            'Programın başarılı bittiğini',
            'Döngü başladığını',
            'Değişken oluşturulduğunu',
          ], 1, 'return 0 genellikle başarılı sonlanmayı ifade eder.'),

          soru('C dilinde komutların sonunda genellikle ne kullanılır?', [
            ';',
            ':',
            '#',
            '.',
          ], 0, 'C komutlarının sonunda noktalı virgül bulunur.'),
        ],
      ),

      Konu(
        baslik: 'Değişkenler ve Veri Tipleri',
        anlatim: '''
C dilinde değişkenler veri saklamak için kullanılır.

int: Tam sayı
float: Ondalıklı sayı
double: Daha hassas ondalıklı sayı
char: Karakter

Değişken oluştururken önce veri tipi, sonra değişken adı yazılır.
''',
        kod: '''
int yas = 20;
float ortalama = 85.5;
double fiyat = 125.75;
char harf = 'A';
''',
        kodAciklamalari: [
          'int yas: Tam sayı değişkenidir.',
          'float ortalama: Ondalıklı sayı değişkenidir.',
          'double fiyat: Ondalıklı sayı değişkenidir.',
          'char harf: Tek karakter tutar.',
        ],
        alistirma: '10 değerini sayi isimli int değişkenine ata.',
        alistirmaCevabi: 'int sayi = 10;',
        sorular: [
          soru('C dilinde tam sayı türü hangisidir?', [
            'int',
            'char',
            'float',
            'double',
          ], 0, 'int tam sayılar için kullanılır.'),

          soru('Tek karakter için hangisi kullanılır?', [
            'int',
            'char',
            'float',
            'double',
          ], 1, 'char tek karakter saklar.'),

          soru('Ondalıklı sayılar için hangisi kullanılabilir?', [
            'float',
            'char',
            'void',
            'int',
          ], 0, 'float ondalıklı sayı saklayabilir.'),

          soru('int sayi = 10; ifadesinde değişkenin adı nedir?', [
            'int',
            '10',
            'sayi',
            '=',
          ], 2, 'Değişkenin adı sayi olarak belirlenmiştir.'),

          soru('C dilinde karakter değeri genellikle nasıl yazılır?', [
            '"A"',
            '\'A\'',
            '[A]',
            '{A}',
          ], 1, 'char karakterleri tek tırnak içerisinde yazılır.'),
        ],
      ),

      Konu(
        baslik: 'Sabitler ve const Kullanımı',
        anlatim: '''
C dilinde sabitler, program boyunca değeri değişmemesi gereken verilerdir.

const anahtar kelimesi sabit tanımlamak için kullanılır.

#define ile de sabit değer tanımlanabilir.
''',
        kod: '''
const int yas = 20;
#define PI 3.14
''',
        kodAciklamalari: [
          'const: Değişkenin değerinin değiştirilmesini engeller.',
          'int yas = 20: Tam sayı sabiti tanımlar.',
          '#define PI 3.14: PI isimli sabit tanımlar.',
        ],
        alistirma: '10 değerinde sabit bir tam sayı oluştur.',
        alistirmaCevabi: 'const int sayi = 10;',
        sorular: [
          soru('Sabit tanımlamak için hangisi kullanılır?', [
            'const', 'change', 'var', 'static',
          ], 0, 'const sabit tanımlamak için kullanılır.'),
          soru('const ne işe yarar?', [
            'Değeri değiştirmeyi engeller',
            'Döngü oluşturur',
            'Ekrana yazdırır',
            'Programı kapatır',
          ], 0, 'const ile tanımlanan değer değiştirilemez.'),
          soru('#define ne işe yarar?', [
            'Sabit tanımlar',
            'Dizi oluşturur',
            'Dosya açar',
            'Döngü başlatır',
          ], 0, '#define önişlemci ile sabit tanımlar.'),
          soru('const int sayi = 5; ifadesinde veri tipi nedir?', [
            'float', 'int', 'char', 'double',
          ], 1, 'Değişkenin veri tipi inttir.'),
          soru('Sabitlerin temel özelliği nedir?', [
            'Değerleri değişmez',
            'Her zaman silinir',
            'Döngü oluşturur',
            'Dosya açar',
          ], 0, 'Sabitler değişmeyen değerleri temsil eder.'),
        ],
      ),

      Konu(
        baslik: 'Operatörlere Giriş',
        anlatim: '''
Operatörler değişkenler ve değerler üzerinde işlem yapmamızı sağlar.

C dilinde matematiksel, karşılaştırma ve mantıksal operatörler bulunur.
''',
        kod: '''
int a = 10;
int b = 5;
int toplam = a + b;
''',
        kodAciklamalari: [
          'int a = 10: İlk değişkeni oluşturur.',
          'int b = 5: İkinci değişkeni oluşturur.',
          'a + b: İki sayıyı toplar.',
        ],
        alistirma: 'İki sayıyı çarpan bir ifade yaz.',
        alistirmaCevabi: 'int sonuc = a * b;',
        sorular: [
          soru('Operatörler ne işe yarar?', [
            'İşlem yapar',
            'Dosya siler',
            'Programı kapatır',
            'Kütüphane yükler',
          ], 0, 'Operatörler değerler üzerinde işlem yapar.'),
          soru('Toplama operatörü hangisidir?', [
            '-', '+', '*', '/',
          ], 1, '+ toplama operatörüdür.'),
          soru('Çarpma operatörü hangisidir?', [
            '+', '/', '*', '%',
          ], 2, '* çarpma işlemini yapar.'),
          soru('a - b hangi işlemi yapar?', [
            'Toplama', 'Çıkarma', 'Çarpma', 'Bölme',
          ], 1, 'Eksi işareti çıkarma yapar.'),
          soru('Operatörler hangi amaçla kullanılır?', [
            'İşlem yapmak',
            'Yorum yazmak',
            'Programı yüklemek',
            'Dosya oluşturmak',
          ], 0, 'Operatörler işlem gerçekleştirmek için kullanılır.'),
        ],
      ),

      Konu(
        baslik: 'Aritmetik Operatörler',
        anlatim: '''
Aritmetik operatörler matematiksel işlemler yapar.

+ toplama
- çıkarma
* çarpma
/ bölme
% mod alma
''',
        kod: '''
int a = 10;
int b = 3;

printf("%d", a % b);
''',
        kodAciklamalari: [
          'a ve b: İki tam sayı değişkenidir.',
          '%: Kalanı bulur.',
          'printf: Sonucu ekrana yazdırır.',
        ],
        alistirma: '10 ile 2 sayısını toplayan kod yaz.',
        alistirmaCevabi: 'int sonuc = 10 + 2;',
        sorular: [
          soru('Bölme operatörü hangisidir?', [
            '+', '/', '*', '%',
          ], 1, '/ bölme operatörüdür.'),
          soru('Mod operatörü neyi verir?', [
            'Bölüm', 'Kalan', 'Toplam', 'Çarpım',
          ], 1, '% bölme işleminden kalanı verir.'),
          soru('5 * 4 işleminin sonucu nedir?', [
            '9', '20', '1', '54',
          ], 1, '5 çarpı 4 eşittir 20.'),
          soru('10 / 2 işleminin sonucu nedir?', [
            '5', '8', '12', '2',
          ], 0, '10 bölü 2 eşittir 5.'),
          soru('Toplama operatörü hangisidir?', [
            '%', '-', '+', '/',
          ], 2, '+ toplama yapar.'),
        ],
      ),

      Konu(
        baslik: 'Karşılaştırma Operatörleri',
        anlatim: '''
Karşılaştırma operatörleri iki değeri karşılaştırır.

== eşittir
!= eşit değildir
> büyüktür
< küçüktür
>= büyük veya eşittir
<= küçük veya eşittir

Sonuç doğruysa 1, yanlışsa 0 elde edilir.
''',
        kod: '''
int a = 10;
int b = 5;

printf("%d", a > b);
''',
        kodAciklamalari: [
          'a ve b: Karşılaştırılacak değerlerdir.',
          '>: Büyüktür operatörüdür.',
          'printf: Karşılaştırma sonucunu yazdırır.',
        ],
        alistirma: '10 sayısının 5 sayısından büyük olup olmadığını kontrol et.',
        alistirmaCevabi: '10 > 5',
        sorular: [
          soru('Eşitlik karşılaştırması hangisidir?', [
            '=', '==', '!=', '>',
          ], 1, '== eşitlik karşılaştırması yapar.'),
          soru('Eşit değildir operatörü hangisidir?', [
            '!=', '==', '<', '=',
          ], 0, '!= eşit olmama durumunu kontrol eder.'),
          soru('Büyüktür operatörü hangisidir?', [
            '<', '>', '=', '!',
          ], 1, '> büyüktür anlamına gelir.'),
          soru('10 > 5 sonucu nedir?', [
            '0', '1', '10', '5',
          ], 1, '10, 5 ten büyük olduğu için sonuç 1 dir.'),
          soru('Küçük veya eşittir hangisidir?', [
            '>=', '<=', '!=', '==',
          ], 1, '<= küçük veya eşittir anlamındadır.'),
        ],
      ),

      Konu(
        baslik: 'Mantıksal Operatörler',
        anlatim: '''
Mantıksal operatörler birden fazla koşulu birleştirmek için kullanılır.

&& VE
|| VEYA
! DEĞİL
''',
        kod: '''
int yas = 20;

if (yas >= 18 && yas <= 30) {
    printf("Uygun");
}
''',
        kodAciklamalari: [
          'yas = 20: Yaş değişkenini tanımlar.',
          '&&: İki koşulun da doğru olmasını ister.',
          'if: Koşulu kontrol eder.',
          'printf: Mesajı ekrana yazdırır.',
        ],
        alistirma: 'İki koşulu VE operatörüyle birleştir.',
        alistirmaCevabi: 'a > 5 && b < 10',
        sorular: [
          soru('VE operatörü hangisidir?', [
            '||', '&&', '!', '==',
          ], 1, '&& VE operatörüdür.'),
          soru('VEYA operatörü hangisidir?', [
            '&&', '||', '!', '!=',
          ], 1, '|| VEYA operatörüdür.'),
          soru('DEĞİL operatörü hangisidir?', [
            '!', '&&', '||', '=',
          ], 0, '! mantıksal değeri tersine çevirir.'),
          soru('VE operatöründe iki koşul da doğruysa sonuç nedir?', [
            '0', '1', '-1', 'Hata',
          ], 1, 'İki koşul da doğruysa sonuç 1 olur.'),
          soru('Mantıksal operatörler ne için kullanılır?', [
            'Koşulları birleştirmek',
            'Dosya açmak',
            'Değişken silmek',
            'Ekran temizlemek',
          ], 0, 'Mantıksal operatörler koşulları birleştirir.'),
        ],
      ),

      Konu(
        baslik: 'Atama Operatörleri',
        anlatim: '''
Atama operatörleri değişkenlere değer vermek veya mevcut değerleri güncellemek için kullanılır.

= değer atar
+= toplama ve atama yapar
-= çıkarma ve atama yapar
*= çarpma ve atama yapar
/= bölme ve atama yapar
''',
        kod: '''
int sayi = 10;
sayi += 5;

printf("%d", sayi);
''',
        kodAciklamalari: [
          'int sayi = 10: Değişkene 10 değerini atar.',
          'sayi += 5: Değişkenin değerine 5 ekler.',
          'printf: Yeni değeri yazdırır.',
        ],
        alistirma: 'Bir değişkene 10 ekleyen kısa atama kullan.',
        alistirmaCevabi: 'sayi += 10;',
        sorular: [
          soru('Temel atama operatörü hangisidir?', [
            '==', '=', '!=', '>',
          ], 1, '= değer atamak için kullanılır.'),
          soru('+= operatörü ne yapar?', [
            'Toplar ve atar',
            'Siler',
            'Karşılaştırır',
            'Böler',
          ], 0, '+= mevcut değere ekleme yapar.'),
          soru('sayi = 5; sayi += 3; sonuc kaçtır?', [
            '2', '5', '8', '15',
          ], 2, '5 üzerine 3 eklenir ve sonuç 8 olur.'),
          soru('-= operatörü ne yapar?', [
            'Çıkarır ve atar',
            'Toplar',
            'Çarpar',
            'Karşılaştırır',
          ], 0, '-= çıkarma ve atama yapar.'),
          soru('*= operatörü hangi işlemi yapar?', [
            'Bölme',
            'Çarpma ve atama',
            'Toplama',
            'Karşılaştırma',
          ], 1, '*= çarpma ve atama yapar.'),
        ],
      ),

      Konu(
        baslik: 'printf() Fonksiyonunun Kullanımı',
        anlatim: '''
printf() ekrana bilgi yazdırmak için kullanılır.

%d tam sayı
%f ondalıklı sayı
%c karakter
%s metin yazdırır.
''',
        kod: '''
int yas = 20;
float not = 85.5;

printf("Yas: %d", yas);
printf("Not: %.1f", not);
''',
        kodAciklamalari: [
          '%d: Tam sayı yazdırır.',
          '%f: Ondalıklı sayı yazdırır.',
          '%.1f: Virgülden sonra bir basamak gösterir.',
          'printf: Ekrana çıktı verir.',
        ],
        alistirma: 'Ad değişkenini printf ile ekrana yazdır.',
        alistirmaCevabi: 'printf("%s", ad);',
        sorular: [
          soru('printf() ne işe yarar?', [
            'Ekrana çıktı verir',
            'Kullanıcıdan veri alır',
            'Döngü oluşturur',
            'Dosya siler',
          ], 0, 'printf ekrana çıktı verir.'),
          soru('Tam sayı için hangi biçim belirteci kullanılır?', [
            '%f', '%c', '%d', '%s',
          ], 2, '%d tam sayı içindir.'),
          soru('Karakter için hangisi kullanılır?', [
            '%c', '%d', '%f', '%s',
          ], 0, '%c karakter yazdırır.'),
          soru('Metin için hangisi kullanılır?', [
            '%d', '%s', '%c', '%f',
          ], 1, '%s metin yazdırır.'),
          soru('Ondalıklı sayı için hangisi kullanılır?', [
            '%d', '%f', '%c', '%s',
          ], 1, '%f ondalıklı sayı içindir.'),
        ],
      ),

      Konu(
        baslik: 'scanf() Fonksiyonunun Kullanımı',
        anlatim: '''
scanf() kullanıcıdan klavye aracılığıyla veri almak için kullanılır.

%d tam sayı
%f ondalıklı sayı
%c karakter
%s metin almak için kullanılır.

Değişkenin adresini belirtmek için & işareti kullanılır.
''',
        kod: '''
int yas;

printf("Yasinizi girin: ");
scanf("%d", &yas);
''',
        kodAciklamalari: [
          'int yas: Tam sayı değişkeni oluşturur.',
          'printf: Kullanıcıya mesaj gösterir.',
          'scanf: Kullanıcıdan veri alır.',
          '&yas: Değişkenin bellek adresini belirtir.',
        ],
        alistirma: 'Kullanıcıdan bir tam sayı alan kod yaz.',
        alistirmaCevabi: 'scanf("%d", &sayi);',
        sorular: [
          soru('scanf() ne işe yarar?', [
            'Ekrana yazdırır',
            'Kullanıcıdan veri alır',
            'Döngü oluşturur',
            'Programı kapatır',
          ], 1, 'scanf kullanıcıdan veri almak için kullanılır.'),
          soru('Tam sayı almak için hangisi kullanılır?', [
            '%f', '%d', '%c', '%s',
          ], 1, '%d tam sayı içindir.'),
          soru('Değişken adresini belirtmek için hangisi kullanılır?', [
            '#', '&', '%', '@',
          ], 1, '& değişkenin adresini belirtir.'),
          soru('Ondalıklı sayı almak için hangisi kullanılır?', [
            '%d', '%c', '%f', '%s',
          ], 2, '%f ondalıklı sayılar içindir.'),
          soru('scanf() hangi veri kaynağından bilgi alır?', [
            'Klavye',
            'Yazıcı',
            'Monitör',
            'Hoparlör',
          ], 0, 'scanf standart giriş üzerinden veri alır.'),
        ],
      ),

      Konu(
        baslik: 'Koşul İfadeleri (if-else)',
        anlatim: '''
if ifadesi bir koşulu kontrol eder.

Koşul doğruysa if bloğu çalışır.

else koşul yanlış olduğunda çalışır.
''',
        kod: '''
int sayi = 10;

if (sayi > 0) {
    printf("Pozitif");
} else {
    printf("Pozitif degil");
}
''',
        kodAciklamalari: [
          'int sayi = 10: Değişken oluşturur.',
          'if: Koşulu kontrol eder.',
          'sayi > 0: Sayının sıfırdan büyük olup olmadığını kontrol eder.',
          'else: Koşul yanlışsa çalışır.',
        ],
        alistirma: 'Bir sayının 18 veya daha büyük olduğunu kontrol et.',
        alistirmaCevabi: 'if (sayi >= 18) { printf("Buyuk veya esit"); }',
        sorular: [
          soru('if ne işe yarar?', [
            'Koşul kontrol eder',
            'Dizi oluşturur',
            'Dosya açar',
            'Veri siler',
          ], 0, 'if koşul kontrolü yapar.'),
          soru('else ne zaman çalışır?', [
            'Koşul doğruysa',
            'Koşul yanlışsa',
            'Her zaman',
            'Program başlamadan',
          ], 1, 'else if koşulu yanlış olduğunda çalışır.'),
          soru('Koşul kontrolünde hangisi kullanılır?', [
            'if', 'printf', 'scanf', 'return',
          ], 0, 'if koşul kontrolü yapar.'),
          soru('if bloğu hangi karakterle başlar?', [
            '[', '{', '<', '(',
          ], 1, 'Kod bloğu süslü parantezle açılır.'),
          soru('if ve else birlikte ne sağlar?', [
            'Koşula göre seçim',
            'Dosya işlemi',
            'Bellek temizleme',
            'Dizi sıralama',
          ], 0, 'Koşulun sonucuna göre farklı kodlar çalıştırılır.'),
        ],
      ),

      Konu(
        baslik: 'İç İçe if Kullanımı',
        anlatim: '''
Bir if bloğunun içerisinde başka bir if kullanılmasıdır.

Birden fazla koşulun sırayla kontrol edilmesini sağlar.
''',
        kod: '''
int yas = 20;
int izin = 1;

if (yas >= 18) {
    if (izin == 1) {
        printf("Giris yapabilirsiniz");
    }
}
''',
        kodAciklamalari: [
          'yas: Yaş bilgisini tutar.',
          'izin: İzin durumunu tutar.',
          'İlk if: Yaş koşulunu kontrol eder.',
          'İkinci if: İzin durumunu kontrol eder.',
        ],
        alistirma: 'Bir sayının pozitif ve 10 dan büyük olduğunu iç içe if ile kontrol et.',
        alistirmaCevabi: 'if (sayi > 0) { if (sayi > 10) { printf("Uygun"); } }',
        sorular: [
          soru('İç içe if ne demektir?', [
            'Bir if içinde başka if kullanılması',
            'Döngü oluşturulması',
            'Fonksiyon silinmesi',
            'Değişken tanımlanması',
          ], 0, 'Bir if bloğunun içinde başka bir if bulunur.'),
          soru('İç içe if ne için kullanılır?', [
            'Birden fazla koşulu kontrol etmek',
            'Dosya kapatmak',
            'Ekranı temizlemek',
            'Dizi oluşturmak',
          ], 0, 'Birden fazla koşul kontrol edilebilir.'),
          soru('İç içe if yapısında kaç koşul bulunabilir?', [
            'Sadece bir',
            'Birden fazla',
            'Hiçbir zaman iki',
            'Sadece üç',
          ], 1, 'Birden fazla if ifadesi kullanılabilir.'),
          soru('if bloğu hangi işaretle açılır?', [
            '{', '[', '<', '/',
          ], 0, 'Kod bloğu { işaretiyle açılır.'),
          soru('İç içe if yapısında içteki if ne zaman kontrol edilir?', [
            'Dıştaki if çalıştığında',
            'Program kapanınca',
            'Her zaman önce',
            'Hiçbir zaman',
          ], 0, 'İçteki if dış koşul sağlandığında çalıştırılır.'),
        ],
      ),

      Konu(
        baslik: 'switch-case Yapısı',
        anlatim: '''
switch-case bir değişkenin farklı değerlerine göre işlem yapmayı sağlar.

case seçenekleri temsil eder.

break ilgili seçeneğin çalışmasını bitirir.

default hiçbir seçenek eşleşmediğinde çalışır.
''',
        kod: '''
int secim = 2;

switch (secim) {
    case 1:
        printf("Bir");
        break;
    case 2:
        printf("Iki");
        break;
    default:
        printf("Gecersiz");
}
''',
        kodAciklamalari: [
          'switch: Değişkeni kontrol eder.',
          'case 1: Değer 1 olduğunda çalışır.',
          'case 2: Değer 2 olduğunda çalışır.',
          'break: switch yapısından çıkar.',
          'default: Eşleşme olmadığında çalışır.',
        ],
        alistirma: '1 seçildiğinde Merhaba yazdıran switch oluştur.',
        alistirmaCevabi: 'switch(secim) { case 1: printf("Merhaba"); break; }',
        sorular: [
          soru('switch ne için kullanılır?', [
            'Çoklu seçim yapmak',
            'Dizi oluşturmak',
            'Dosya okumak',
            'Veri silmek',
          ], 0, 'switch farklı seçenekleri kontrol eder.'),
          soru('case neyi temsil eder?', [
            'Bir seçeneği',
            'Bir döngüyü',
            'Bir dosyayı',
            'Bir fonksiyonu',
          ], 0, 'case belirli bir değeri temsil eder.'),
          soru('break ne işe yarar?', [
            'Yapıdan çıkar',
            'Değişken oluşturur',
            'Ekrana yazar',
            'Veri alır',
          ], 0, 'break switch yapısından çıkmayı sağlar.'),
          soru('default ne zaman çalışır?', [
            'Hiçbir case eşleşmediğinde',
            'Her zaman',
            'İlk case öncesinde',
            'Program başlamadan',
          ], 0, 'default eşleşmeyen durumları karşılar.'),
          soru('switch değişkeni hangi amaçla kontrol eder?', [
            'Değerine göre',
            'Bellek adresine göre',
            'Dosya adına göre',
            'Satır sayısına göre',
          ], 0, 'switch değişkenin değerine göre seçim yapar.'),
        ],
      ),

      Konu(
        baslik: 'for Döngüsü',
        anlatim: '''
for döngüsü belirli sayıda tekrar yapmak için kullanılır.

Üç bölümden oluşur:
Başlangıç
Koşul
Artış veya azalış
''',
        kod: '''
for (int i = 1; i <= 5; i++) {
    printf("%d\\n", i);
}
''',
        kodAciklamalari: [
          'int i = 1: Başlangıç değeridir.',
          'i <= 5: Döngünün devam koşuludur.',
          'i++: Sayacı bir artırır.',
          'printf: Sayacı ekrana yazdırır.',
        ],
        alistirma: '1 den 10 a kadar sayıları yazdıran for döngüsü yaz.',
        alistirmaCevabi: 'for (int i = 1; i <= 10; i++) { printf("%d", i); }',
        sorular: [
          soru('for döngüsü ne için kullanılır?', [
            'Tekrarlama',
            'Dosya açma',
            'Veri silme',
            'Değişken türü belirleme',
          ], 0, 'for tekrar eden işlemleri gerçekleştirir.'),
          soru('i++ ne anlama gelir?', [
            'Bir artır',
            'Bir azalt',
            'Sıfırla',
            'Çarp',
          ], 0, 'i++ değişkeni bir artırır.'),
          soru('for döngüsünde koşul nerede bulunur?', [
            'İkinci bölümde',
            'Son bölümde',
            'Parantez dışında',
            'Süslü parantezde',
          ], 0, 'for yapısının ikinci bölümü koşuldur.'),
          soru('for döngüsü hangi parantezle yazılır?', [
            '()', '{}', '[]', '<>',
          ], 0, 'for ifadesinin bölümleri normal parantez içindedir.'),
          soru('i = 1 den i <= 3 koşuluna kadar kaç kez çalışır?', [
            '2', '3', '4', '1',
          ], 1, '1, 2 ve 3 değerlerinde toplam üç kez çalışır.'),
        ],
      ),

      Konu(
        baslik: 'while Döngüsü',
        anlatim: '''
while döngüsü verilen koşul doğru olduğu sürece çalışır.

Koşul döngü başlamadan önce kontrol edilir.
''',
        kod: '''
int i = 1;

while (i <= 5) {
    printf("%d\\n", i);
    i++;
}
''',
        kodAciklamalari: [
          'int i = 1: Sayaç oluşturur.',
          'while: Koşulu kontrol eder.',
          'i <= 5: Döngünün devam koşuludur.',
          'i++: Sayacı artırır.',
        ],
        alistirma: '1 den 5 e kadar sayıları while ile yazdır.',
        alistirmaCevabi: 'int i=1; while(i<=5) { printf("%d",i); i++; }',
        sorular: [
          soru('while ne işe yarar?', [
            'Koşul doğruyken tekrar eder',
            'Dosya siler',
            'Sabit oluşturur',
            'Programı derler',
          ], 0, 'while koşul doğru olduğu sürece çalışır.'),
          soru('while koşulu ne zaman kontrol edilir?', [
            'Döngü başlamadan önce',
            'Program bitince',
            'Her zaman en son',
            'Derleme sırasında',
          ], 0, 'while önce koşulu kontrol eder.'),
          soru('while döngüsünde sayaç artırılmazsa ne olabilir?', [
            'Sonsuz döngü',
            'Otomatik kapanma',
            'Dosya açılması',
            'Değişken silinmesi',
          ], 0, 'Koşul değişmezse döngü sonsuza kadar sürebilir.'),
          soru('while hangi parantezle kullanılır?', [
            '()', '{}', '[]', '<>',
          ], 0, 'while koşulu normal parantez içinde yazılır.'),
          soru('while döngüsü ne zaman sona erer?', [
            'Koşul yanlış olduğunda',
            'Koşul doğru olduğunda',
            'Her saniye',
            'Program başlarken',
          ], 0, 'Koşul yanlış olduğunda döngü sona erer.'),
        ],
      ),

      Konu(
        baslik: 'do-while Döngüsü',
        anlatim: '''
do-while döngüsü kod bloğunu önce çalıştırır, sonra koşulu kontrol eder.

Bu nedenle koşul yanlış olsa bile döngü en az bir kez çalışır.
''',
        kod: '''
int i = 1;

do {
    printf("%d\\n", i);
    i++;
} while (i <= 5);
''',
        kodAciklamalari: [
          'do: Döngü bloğunu başlatır.',
          'printf: Sayıyı yazdırır.',
          'i++: Sayacı artırır.',
          'while: Koşulu kontrol eder.',
          'Son noktalı virgül: do-while yapısını bitirir.',
        ],
        alistirma: 'Bir kez Merhaba yazdıran do-while oluştur.',
        alistirmaCevabi: 'do { printf("Merhaba"); } while (0);',
        sorular: [
          soru('do-while döngüsünün özelliği nedir?', [
            'En az bir kez çalışır',
            'Hiç çalışmaz',
            'Sadece iki kez çalışır',
            'Dosya açar',
          ], 0, 'Koşul sonradan kontrol edildiği için en az bir kez çalışır.'),
          soru('do-while koşulu ne zaman kontrol edilir?', [
            'Kod çalıştıktan sonra',
            'Kod çalışmadan önce',
            'Program başlamadan',
            'Derleme sırasında',
          ], 0, 'Koşul döngü bloğundan sonra kontrol edilir.'),
          soru('do-while hangi kelimeyle başlar?', [
            'do', 'for', 'switch', 'case',
          ], 0, 'do-while yapısı do kelimesiyle başlar.'),
          soru('do-while yapısının sonunda ne bulunur?', [
            ';', ':', '#', ',',
          ], 0, 'while koşulunun sonunda noktalı virgül bulunur.'),
          soru('Koşul başlangıçta yanlışsa kaç kez çalışır?', [
            '0', '1', '2', 'Sonsuz',
          ], 1, 'Koşul sonradan kontrol edildiği için bir kez çalışır.'),
        ],
      ),

      Konu(
        baslik: 'break ve continue Kullanımı',
        anlatim: '''
break döngüyü tamamen sonlandırır.

continue mevcut turu atlayarak döngünün sonraki turuna geçer.
''',
        kod: '''
for (int i = 1; i <= 5; i++) {
    if (i == 3) {
        continue;
    }

    printf("%d\\n", i);
}
''',
        kodAciklamalari: [
          'for: Döngüyü başlatır.',
          'if: i değerini kontrol eder.',
          'continue: 3 değerinin yazdırılmasını atlar.',
          'printf: Diğer sayıları yazdırır.',
        ],
        alistirma: '5 değerine ulaşıldığında döngüyü bitiren break kullan.',
        alistirmaCevabi: 'if (i == 5) { break; }',
        sorular: [
          soru('break ne yapar?', [
            'Döngüyü bitirir',
            'Bir tur atlar',
            'Sayı artırır',
            'Değer atar',
          ], 0, 'break döngüyü sonlandırır.'),
          soru('continue ne yapar?', [
            'Mevcut turu atlar',
            'Döngüyü tamamen bitirir',
            'Programı kapatır',
            'Değişken siler',
          ], 0, 'continue sonraki döngü turuna geçer.'),
          soru('Hangi komut döngüyü tamamen sonlandırır?', [
            'continue', 'break', 'printf', 'scanf',
          ], 1, 'break döngüyü tamamen bitirir.'),
          soru('continue hangi amaçla kullanılır?', [
            'Bir turu atlamak',
            'Programı kapatmak',
            'Dizi oluşturmak',
            'Dosya açmak',
          ], 0, 'continue mevcut turu atlar.'),
          soru('break hangi yapılarda kullanılabilir?', [
            'Döngüler ve switch',
            'Sadece printf',
            'Sadece değişkenler',
            'Sadece yorum satırları',
          ], 0, 'break döngülerden ve switch yapısından çıkabilir.'),
        ],
      ),

      Konu(
        baslik: 'İç İçe Döngüler',
        anlatim: '''
Bir döngünün içerisinde başka bir döngünün kullanılmasıdır.

İç döngü, dış döngünün her tekrarında yeniden çalışır.

Tablo ve desen oluşturmak için kullanılır.
''',
        kod: '''
for (int i = 1; i <= 3; i++) {
    for (int j = 1; j <= 2; j++) {
        printf("* ");
    }
    printf("\\n");
}
''',
        kodAciklamalari: [
          'İlk for: Dış döngüdür.',
          'İkinci for: İç döngüdür.',
          'printf("* "): Yıldız yazdırır.',
          'printf("\\\\n"): Alt satıra geçer.',
        ],
        alistirma: 'İç içe iki döngü kullanarak 2 satır ve 2 sütun oluştur.',
        alistirmaCevabi: 'for(int i=1;i<=2;i++){ for(int j=1;j<=2;j++){ printf("*"); } }',
        sorular: [
          soru('İç içe döngü nedir?', [
            'Bir döngü içinde başka döngü',
            'Bir değişken',
            'Bir fonksiyon',
            'Bir kütüphane',
          ], 0, 'Bir döngünün içinde başka döngü bulunur.'),
          soru('İç döngü ne zaman çalışır?', [
            'Dış döngünün her tekrarında',
            'Program kapanınca',
            'Sadece bir kez',
            'Hiçbir zaman',
          ], 0, 'İç döngü dış döngünün her turunda çalışır.'),
          soru('İç içe döngüler ne için kullanılabilir?', [
            'Tablo oluşturmak',
            'Sadece değişken silmek',
            'Program kapatmak',
            'Dosya silmek',
          ], 0, 'Tablo ve desen oluşturmak için kullanılabilir.'),
          soru('Dış döngü kaç kez çalışırsa iç döngü de ne olur?', [
            'Her dış turda yeniden çalışır',
            'Hiç çalışmaz',
            'Programı bitirir',
            'Sadece bir kez çalışır',
          ], 0, 'İç döngü her dış döngü turunda tekrar eder.'),
          soru('İki döngü kullanıldığında toplam işlem sayısı neye bağlıdır?', [
            'Her iki döngünün tekrar sayısına',
            'Sadece değişken adına',
            'Ekran boyutuna',
            'Kütüphane adına',
          ], 0, 'İşlem sayısı döngülerin tekrar sayılarına bağlıdır.'),
        ],
      ),

      Konu(
        baslik: 'Dizilere Giriş',
        anlatim: '''
Diziler aynı veri tipindeki birden fazla değeri tek isim altında saklar.

Dizi elemanlarına indeks numarasıyla ulaşılır.

C dilinde indeksler 0 dan başlar.
''',
        kod: '''
int sayilar[5] = {10, 20, 30, 40, 50};

printf("%d", sayilar[0]);
''',
        kodAciklamalari: [
          'int sayilar[5]: Beş elemanlı tam sayı dizisi oluşturur.',
          '{10,20,30,40,50}: Dizi değerleridir.',
          'sayilar[0]: İlk elemana erişir.',
          'printf: İlk elemanı yazdırır.',
        ],
        alistirma: '3 elemanlı bir tam sayı dizisi oluştur.',
        alistirmaCevabi: 'int sayilar[3] = {1, 2, 3};',
        sorular: [
          soru('Dizi ne için kullanılır?', [
            'Birden fazla değeri saklamak',
            'Programı kapatmak',
            'Dosya açmak',
            'Hata silmek',
          ], 0, 'Diziler birden fazla değeri saklar.'),
          soru('C dilinde dizi indeksi kaçtan başlar?', [
            '0', '1', '2', '-1',
          ], 0, 'Dizi indeksleri 0 dan başlar.'),
          soru('int sayilar[5] kaç eleman tutar?', [
            '4', '5', '6', '1',
          ], 1, 'Dizi boyutu 5 olarak belirlenmiştir.'),
          soru('sayilar[0] hangi elemana erişir?', [
            'İlk', 'İkinci', 'Üçüncü', 'Son',
          ], 0, 'İlk elemanın indeksi 0 dır.'),
          soru('Bir dizi genellikle hangi türde değer tutar?', [
            'Aynı veri tipinde',
            'Sadece metin',
            'Sadece karakter',
            'Her zaman farklı',
          ], 0, 'C dizileri belirli bir veri tipiyle tanımlanır.'),
        ],
      ),

      Konu(
        baslik: 'Dizilerde Elemanlara Erişim',
        anlatim: '''
Dizilerin elemanlarına indeks numarası kullanılarak erişilir.

Dizi elemanları değiştirilebilir ve okunabilir.

İndeks numarası dizi sınırlarının dışına çıkmamalıdır.
''',
        kod: '''
int sayilar[3] = {10, 20, 30};

sayilar[1] = 50;

printf("%d", sayilar[1]);
''',
        kodAciklamalari: [
          'sayilar[3]: Üç elemanlı dizi oluşturur.',
          'sayilar[1] = 50: İkinci elemanı değiştirir.',
          'printf: Güncel değeri yazdırır.',
        ],
        alistirma: 'Bir dizinin ilk elemanına 100 değerini ata.',
        alistirmaCevabi: 'sayilar[0] = 100;',
        sorular: [
          soru('Dizinin ikinci elemanının indeksi nedir?', [
            '0', '1', '2', '3',
          ], 1, 'İndeksler 0 dan başladığı için ikinci eleman 1 dir.'),
          soru('sayilar[2] hangi elemanı gösterir?', [
            'Birinci', 'İkinci', 'Üçüncü', 'Dördüncü',
          ], 2, 'İndeks 2 üçüncü elemanı gösterir.'),
          soru('Dizi elemanı nasıl değiştirilir?', [
            'İndeks üzerinden atama yaparak',
            'Diziyi silerek',
            'Programı kapatarak',
            'Kütüphane ekleyerek',
          ], 0, 'İndeks üzerinden yeni değer atanabilir.'),
          soru('3 elemanlı dizinin son indeksi kaçtır?', [
            '3', '2', '1', '0',
          ], 1, 'Son indeks 2 dir.'),
          soru('Dizi sınırlarının dışına çıkmak neye neden olabilir?', [
            'Hatalı bellek erişimine',
            'Otomatik sıralamaya',
            'Yeni dizi oluşmasına',
            'Programın hızlanmasına',
          ], 0, 'Dizi sınırları dışında erişim tanımsız davranış oluşturabilir.'),
        ],
      ),

      Konu(
        baslik: 'Çok Boyutlu Diziler',
        anlatim: '''
Çok boyutlu diziler birden fazla indeks kullanır.

İki boyutlu diziler satır ve sütunlardan oluşur.

Tablo ve matris işlemlerinde kullanılır.
''',
        kod: '''
int matris[2][2] = {
    {1, 2},
    {3, 4}
};

printf("%d", matris[0][1]);
''',
        kodAciklamalari: [
          'matris[2][2]: İki satır ve iki sütun oluşturur.',
          '{1,2}: İlk satırdır.',
          '{3,4}: İkinci satırdır.',
          'matris[0][1]: İlk satırın ikinci elemanını gösterir.',
        ],
        alistirma: '2 satır ve 2 sütundan oluşan bir matris oluştur.',
        alistirmaCevabi: 'int matris[2][2] = {{1,2},{3,4}};',
        sorular: [
          soru('İki boyutlu dizi neye benzer?', [
            'Tabloya',
            'Tek sayıya',
            'Metne',
            'Fonksiyona',
          ], 0, 'İki boyutlu diziler satır ve sütunlardan oluşur.'),
          soru('matris[2][3] kaç satır ve sütun belirtir?', [
            '2 satır 3 sütun',
            '3 satır 2 sütun',
            '2 satır 2 sütun',
            '3 satır 3 sütun',
          ], 0, 'İlk değer satırı, ikinci değer sütunu belirtir.'),
          soru('matris[0][0] hangi elemandır?', [
            'İlk satır ilk sütun',
            'İkinci satır ilk sütun',
            'İlk satır ikinci sütun',
            'Son eleman',
          ], 0, 'Her iki indeks de sıfırdır.'),
          soru('Çok boyutlu diziler nerede kullanılır?', [
            'Matris işlemlerinde',
            'Sadece ses işlemlerinde',
            'Program kapatmada',
            'Yorum yazmada',
          ], 0, 'Matris işlemlerinde yaygın olarak kullanılır.'),
          soru('İki boyutlu dizide kaç indeks kullanılır?', [
            '1', '2', '3', '4',
          ], 1, 'İki boyutlu diziler iki indeks kullanır.'),
        ],
      ),

      Konu(
        baslik: 'Karakter Dizileri (String)',
        anlatim: '''
C dilinde metinler karakter dizileriyle tutulur.

Karakter dizisinin sonunda \\0 sonlandırma karakteri bulunur.

Metinler çift tırnakla tanımlanır.
''',
        kod: '''
char isim[20] = "Ahmet";

printf("%s", isim);
''',
        kodAciklamalari: [
          'char: Karakter veri tipidir.',
          'isim[20]: 20 karakterlik alan ayırır.',
          '"Ahmet": Metin değeridir.',
          '%s: Metni yazdırır.',
        ],
        alistirma: 'isim adında Ali değerini tutan karakter dizisi oluştur.',
        alistirmaCevabi: 'char isim[10] = "Ali";',
        sorular: [
          soru('C dilinde metinler hangi veri tipiyle tutulur?', [
            'char dizisi',
            'int',
            'float',
            'double',
          ], 0, 'Metinler char dizileriyle tutulur.'),
          soru('Metin yazdırmak için hangi belirteç kullanılır?', [
            '%d', '%f', '%s', '%c',
          ], 2, '%s metin yazdırır.'),
          soru('Metinler hangi tırnakla tanımlanır?', [
            'Çift tırnak',
            'Tek tırnak',
            'Köşeli parantez',
            'Süslü parantez',
          ], 0, 'Karakter dizileri çift tırnakla tanımlanır.'),
          soru('C dilinde string sonunda hangi karakter bulunur?', [
            '\\0', '\\n', '\\t', '\\b',
          ], 0, '\\0 metnin sonunu belirtir.'),
          soru('Tek karakter hangi tırnakla yazılır?', [
            'Tek tırnak',
            'Çift tırnak',
            'Süslü parantez',
            'Köşeli parantez',
          ], 0, 'Tek karakterler tek tırnakla yazılır.'),
        ],
      ),

      Konu(
        baslik: 'String Fonksiyonları',
        anlatim: '''
String fonksiyonları karakter dizileri üzerinde işlem yapar.

Bu fonksiyonlar için string.h kütüphanesi kullanılır.

strlen(): Metin uzunluğunu bulur.
strcpy(): Metin kopyalar.
strcat(): Metinleri birleştirir.
strcmp(): Metinleri karşılaştırır.
''',
        kod: '''
#include <stdio.h>
#include <string.h>

int main() {
    char isim[] = "Ali";
    printf("%lu", (unsigned long)strlen(isim));
    return 0;
}
''',
        kodAciklamalari: [
          '#include <string.h>: String kütüphanesini ekler.',
          'strlen(): Metnin uzunluğunu hesaplar.',
          'isim: Ali metnini tutar.',
          'printf: Uzunluğu ekrana yazdırır.',
        ],
        alistirma: 'Bir metnin uzunluğunu bulan strlen kullan.',
        alistirmaCevabi: 'strlen(metin);',
        sorular: [
          soru('String fonksiyonları için hangi kütüphane gerekir?', [
            'string.h',
            'math.h',
            'stdlib.h',
            'time.h',
          ], 0, 'String işlemleri için string.h kullanılır.'),
          soru('strlen() ne yapar?', [
            'Uzunluk bulur',
            'Metin siler',
            'Sayı toplar',
            'Dosya açar',
          ], 0, 'strlen metnin uzunluğunu hesaplar.'),
          soru('strcpy() ne işe yarar?', [
            'Metin kopyalar',
            'Metin uzunluğu bulur',
            'Sayı böler',
            'Dosya kapatır',
          ], 0, 'strcpy bir metni başka bir karakter dizisine kopyalar.'),
          soru('strcat() ne yapar?', [
            'Metinleri birleştirir',
            'Metni siler',
            'Sayı çarpar',
            'Döngü oluşturur',
          ], 0, 'strcat iki karakter dizisini birleştirir.'),
          soru('strcmp() ne işe yarar?', [
            'Metin karşılaştırır',
            'Metin yazdırır',
            'Metin kopyalar',
            'Uzunluk hesaplar',
          ], 0, 'strcmp karakter dizilerini karşılaştırır.'),
        ],
      ),

      Konu(
        baslik: 'Fonksiyonlara Giriş',
        anlatim: '''
Fonksiyonlar belirli bir görevi yerine getiren kod bloklarıdır.

Kod tekrarını azaltır ve programın daha düzenli olmasını sağlar.

Fonksiyonlar çağrıldığında çalışır.
''',
        kod: '''
#include <stdio.h>

void selamla() {
    printf("Merhaba");
}

int main() {
    selamla();
    return 0;
}
''',
        kodAciklamalari: [
          'void: Geriye değer döndürmeyen fonksiyondur.',
          'selamla(): Fonksiyonun adıdır.',
          'printf: Ekrana mesaj yazdırır.',
          'selamla(): Fonksiyonu çağırır.',
        ],
        alistirma: 'Merhaba yazdıran selamla isimli fonksiyon oluştur.',
        alistirmaCevabi: 'void selamla() { printf("Merhaba"); }',
        sorular: [
          soru('Fonksiyon nedir?', [
            'Belirli görevi yapan kod bloğu',
            'Sadece değişken',
            'Bir operatör',
            'Bir dizi elemanı',
          ], 0, 'Fonksiyon belirli bir görevi yerine getirir.'),
          soru('Fonksiyonlar ne sağlar?', [
            'Kod tekrarını azaltır',
            'Programı siler',
            'Belleği tamamen kapatır',
            'Değişkenleri yok eder',
          ], 0, 'Fonksiyonlar kodun tekrar kullanılmasını sağlar.'),
          soru('void ne anlama gelir?', [
            'Değer döndürmez',
            'Tam sayı döndürür',
            'Metin döndürür',
            'Dizi oluşturur',
          ], 0, 'void geriye değer döndürmeyen fonksiyonlarda kullanılır.'),
          soru('Fonksiyon nasıl çalıştırılır?', [
            'Çağrılarak',
            'Silinerek',
            'Yorum yapılarak',
            'Dosya kapatılarak',
          ], 0, 'Fonksiyon çağrıldığında çalışır.'),
          soru('C programının başlangıç fonksiyonu hangisidir?', [
            'main()',
            'start()',
            'open()',
            'printf()',
          ], 0, 'C programı main fonksiyonundan başlar.'),
        ],
      ),

      Konu(
        baslik: 'Parametreli Fonksiyonlar',
        anlatim: '''
Parametreli fonksiyonlar dışarıdan değer alabilir.

Parametreler fonksiyonun parantezleri içerisinde tanımlanır.

Bu sayede farklı değerlerle aynı fonksiyon kullanılabilir.
''',
        kod: '''
#include <stdio.h>

void topla(int a, int b) {
    printf("%d", a + b);
}

int main() {
    topla(5, 3);
    return 0;
}
''',
        kodAciklamalari: [
          'int a, int b: Fonksiyon parametreleridir.',
          'topla(): İki değer alır.',
          'a + b: İki sayıyı toplar.',
          'topla(5, 3): Fonksiyona 5 ve 3 değerlerini gönderir.',
        ],
        alistirma: 'İki tam sayı parametresi alan fonksiyon oluştur.',
        alistirmaCevabi: 'void hesapla(int a, int b) { printf("%d", a+b); }',
        sorular: [
          soru('Parametre nedir?', [
            'Fonksiyona gönderilen veri',
            'Döngü komutu',
            'Kütüphane',
            'Dosya adı',
          ], 0, 'Parametre fonksiyona veri aktarılmasını sağlar.'),
          soru('Parametreler nerede tanımlanır?', [
            'Fonksiyon parantezinde',
            'Yorum satırında',
            'Dosya sonunda',
            'Kütüphane içerisinde',
          ], 0, 'Parametreler fonksiyonun parantezlerinde tanımlanır.'),
          soru('void topla(int a, int b) kaç parametre alır?', [
            '1', '2', '3', '0',
          ], 1, 'a ve b olmak üzere iki parametre vardır.'),
          soru('topla(5, 3) çağrısında ilk parametre kaçtır?', [
            '3', '5', '8', '0',
          ], 1, 'İlk gönderilen değer 5 tir.'),
          soru('Parametreli fonksiyonların avantajı nedir?', [
            'Farklı değerlerle kullanılabilmesi',
            'Sadece bir kez çalışması',
            'Programı kapatması',
            'Değişkenleri silmesi',
          ], 0, 'Aynı fonksiyon farklı değerlerle çağrılabilir.'),
        ],
      ),

      Konu(
        baslik: 'Geriye Değer Döndüren Fonksiyonlar',
        anlatim: '''
Fonksiyonlar yaptıkları işlemin sonucunu geri döndürebilir.

return komutu sonucu çağıran yere gönderir.

Fonksiyonun dönüş tipi, döndürülen veriyle uyumlu olmalıdır.
''',
        kod: '''
#include <stdio.h>

int topla(int a, int b) {
    return a + b;
}

int main() {
    int sonuc = topla(4, 6);
    printf("%d", sonuc);
    return 0;
}
''',
        kodAciklamalari: [
          'int: Fonksiyonun tam sayı döndüreceğini belirtir.',
          'topla: İki parametre alır.',
          'return a + b: Toplamı geri döndürür.',
          'sonuc: Dönen değeri saklar.',
          'printf: Sonucu ekrana yazdırır.',
        ],
        alistirma: 'İki sayının çarpımını döndüren fonksiyon yaz.',
        alistirmaCevabi: 'int carp(int a, int b) { return a * b; }',
        sorular: [
          soru('return ne işe yarar?', [
            'Değer döndürür',
            'Döngü başlatır',
            'Dosya açar',
            'Metin kopyalar',
          ], 0, 'return fonksiyondan değer döndürür.'),
          soru('int dönüş tipi neyi belirtir?', [
            'Tam sayı döndürür',
            'Metin döndürür',
            'Karakter döndürür',
            'Değer döndürmez',
          ], 0, 'int fonksiyonun tam sayı döndürdüğünü belirtir.'),
          soru('return a + b ne yapar?', [
            'Toplamı döndürür',
            'Sayıları siler',
            'Döngü başlatır',
            'Dosya açar',
          ], 0, 'a ve b değerlerinin toplamını döndürür.'),
          soru('void fonksiyon için hangisi doğrudur?', [
            'Değer döndürmez',
            'Her zaman metin döndürür',
            'Her zaman sayı döndürür',
            'Sadece dizi döndürür',
          ], 0, 'void fonksiyon geriye değer döndürmez.'),
          soru('Dönen değer nerede saklanabilir?', [
            'Bir değişkende',
            'Sadece yorumda',
            'Sadece kütüphanede',
            'Hiçbir yerde',
          ], 0, 'Fonksiyon sonucu uygun türde bir değişkende saklanabilir.'),
        ],
      ),

      Konu(
        baslik: 'Fonksiyonlarda Özyineleme (Recursion)',
        anlatim: '''
Özyineleme, bir fonksiyonun kendisini tekrar çağırmasıdır.

Her özyinelemeli fonksiyonda işlemin durmasını sağlayan bir temel durum bulunmalıdır.

Faktöriyel hesaplamalarında kullanılabilir.
''',
        kod: '''
#include <stdio.h>

int faktoriyel(int n) {
    if (n <= 1) {
        return 1;
    }
    return n * faktoriyel(n - 1);
}

int main() {
    printf("%d", faktoriyel(5));
    return 0;
}
''',
        kodAciklamalari: [
          'faktoriyel: Özyinelemeli fonksiyondur.',
          'if (n <= 1): Temel durumu kontrol eder.',
          'return 1: İşlemin durmasını sağlar.',
          'faktoriyel(n - 1): Fonksiyon kendisini çağırır.',
          'faktoriyel(5): 5 faktöriyelini hesaplar.',
        ],
        alistirma: 'Kendini çağıran basit bir geri sayım fonksiyonu oluştur.',
        alistirmaCevabi: 'void say(int n) { if(n > 0) { printf("%d", n); say(n-1); } }',
        sorular: [
          soru('Özyineleme nedir?', [
            'Fonksiyonun kendisini çağırması',
            'Dizi oluşturması',
            'Dosya açması',
            'Değişken silmesi',
          ], 0, 'Özyineleme fonksiyonun kendisini çağırmasıdır.'),
          soru('Özyinelemeli fonksiyonda temel durum ne sağlar?', [
            'Tekrarın durmasını',
            'Programın hızlanmasını',
            'Dosya açılmasını',
            'Dizi oluşturulmasını',
          ], 0, 'Temel durum sonsuz çağrıyı önler.'),
          soru('Faktöriyel hesaplamasında 5! sonucu kaçtır?', [
            '25', '100', '120', '60',
          ], 2, '5! = 5 × 4 × 3 × 2 × 1 = 120.'),
          soru('Bir fonksiyon kendisini çağırıyorsa hangi yöntem kullanılır?', [
            'Özyineleme',
            'Karşılaştırma',
            'Atama',
            'Sıralama',
          ], 0, 'Fonksiyonun kendisini çağırmasına özyineleme denir.'),
          soru('Temel durum olmazsa ne yaşanabilir?', [
            'Sonsuz çağrı',
            'Otomatik sıralama',
            'Dosya kapanması',
            'Değişken oluşturulması',
          ], 0, 'Durdurma koşulu olmazsa çağrılar devam edebilir.'),
        ],
      ),

      Konu(
        baslik: 'Yerel ve Global Değişkenler',
        anlatim: '''
Yerel değişkenler bir fonksiyon veya blok içerisinde tanımlanır.

Global değişkenler fonksiyonların dışında tanımlanır ve uygun kapsamda farklı fonksiyonlardan erişilebilir.

Değişkenlerin kapsamı nerede kullanılabileceklerini belirler.
''',
        kod: '''
#include <stdio.h>

int sayi = 10;

void yazdir() {
    int yerel = 5;
    printf("%d %d", sayi, yerel);
}

int main() {
    yazdir();
    return 0;
}
''',
        kodAciklamalari: [
          'int sayi = 10: Global değişkendir.',
          'int yerel = 5: Yerel değişkendir.',
          'yazdir(): Değişkenleri kullanır.',
          'printf: Değerleri ekrana yazdırır.',
        ],
        alistirma: 'Fonksiyon dışında 20 değerinde global değişken oluştur.',
        alistirmaCevabi: 'int sayi = 20;',
        sorular: [
          soru('Yerel değişken nerede tanımlanır?', [
            'Fonksiyon veya blok içerisinde',
            'Sadece dosya sonunda',
            'Kütüphane içerisinde',
            'Her zaman main dışında',
          ], 0, 'Yerel değişken belirli bir blok içerisinde tanımlanır.'),
          soru('Global değişken nerede tanımlanır?', [
            'Fonksiyonların dışında',
            'Sadece döngü içerisinde',
            'Sadece if içerisinde',
            'Yorum satırında',
          ], 0, 'Global değişken fonksiyonların dışında tanımlanır.'),
          soru('Yerel değişkenin kapsamı nasıldır?', [
            'Tanımlandığı blokla sınırlıdır',
            'Her yerde kullanılabilir',
            'Sadece başka programlarda',
            'Tüm bilgisayarda',
          ], 0, 'Yerel değişken tanımlandığı blokta kullanılabilir.'),
          soru('Global değişken hangi amaçla kullanılır?', [
            'Birden fazla fonksiyondan erişim',
            'Sadece döngü oluşturmak',
            'Dosya silmek',
            'Programı kapatmak',
          ], 0, 'Global değişken uygun kapsamda farklı fonksiyonlardan erişilebilir.'),
          soru('Değişken kapsamı neyi belirler?', [
            'Nerede kullanılabileceğini',
            'Ekran rengini',
            'Program boyutunu',
            'Dosya türünü',
          ], 0, 'Kapsam değişkenin erişilebilir olduğu alanı belirler.'),
        ],
      ),

      Konu(
        baslik: 'Pointer (İşaretçiler)',
        anlatim: '''
Pointer değişkenler başka değişkenlerin bellek adreslerini saklar.

& operatörü bir değişkenin adresini verir.

* operatörü pointer üzerinden adresteki değere erişmeyi sağlar.
''',
        kod: '''
#include <stdio.h>

int main() {
    int sayi = 10;
    int *ptr = &sayi;

    printf("%d", *ptr);
    return 0;
}
''',
        kodAciklamalari: [
          'int sayi = 10: Tam sayı değişkeni oluşturur.',
          'int *ptr: Tam sayı işaretçisi tanımlar.',
          '&sayi: Değişkenin adresini alır.',
          '*ptr: Adresteki değere erişir.',
        ],
        alistirma: 'Bir tam sayı değişkeninin adresini tutan pointer oluştur.',
        alistirmaCevabi: 'int *ptr = &sayi;',
        sorular: [
          soru('Pointer nedir?', [
            'Bellek adresi tutan değişken',
            'Sadece metin',
            'Döngü komutu',
            'Dosya türü',
          ], 0, 'Pointer başka bir değişkenin adresini tutar.'),
          soru('Adres almak için hangi operatör kullanılır?', [
            '&', '*', '+', '%',
          ], 0, '& adres operatörüdür.'),
          soru('Pointer tanımlarken hangi işaret kullanılır?', [
            '*', '&', '#', '!',
          ], 0, '* pointer tanımlamada kullanılır.'),
          soru('*ptr neyi ifade eder?', [
            'Adresteki değeri',
            'Değişkenin adını',
            'Dosya konumunu',
            'Dizi uzunluğunu',
          ], 0, '*ptr işaret edilen adresteki değere erişir.'),
          soru('Pointer hangi bilgiyle ilgilidir?', [
            'Bellek adresleri',
            'Ekran çözünürlüğü',
            'Ses seviyesi',
            'Dosya uzantısı',
          ], 0, 'Pointer bellek adresleriyle çalışır.'),
        ],
      ),

      Konu(
        baslik: 'Pointer ve Diziler',
        anlatim: '''
C dilinde diziler ve pointerlar birbiriyle yakından ilişkilidir.

Dizi adı çoğu ifade içinde ilk elemana işaret eden pointer gibi davranır.

Pointer aritmetiği ile dizi elemanlarına erişilebilir.
''',
        kod: '''
#include <stdio.h>

int main() {
    int sayilar[3] = {10, 20, 30};
    int *ptr = sayilar;

    printf("%d", *(ptr + 1));
    return 0;
}
''',
        kodAciklamalari: [
          'sayilar[3]: Üç elemanlı dizi oluşturur.',
          'int *ptr = sayilar: İlk elemana işaret eder.',
          'ptr + 1: Sonraki elemana ilerler.',
          '*(ptr + 1): İkinci elemanın değerini verir.',
        ],
        alistirma: 'Bir dizinin ilk elemanına işaret eden pointer oluştur.',
        alistirmaCevabi: 'int *ptr = sayilar;',
        sorular: [
          soru('Pointer ve diziler arasında nasıl bir ilişki vardır?', [
            'Dizi adı çoğu ifadede ilk elemana işaret eder',
            'Birbirinden tamamen bağımsızdır',
            'Diziler sadece metin tutar',
            'Pointer döngüdür',
          ], 0, 'Dizi adı çoğu ifadede ilk elemanın adresi gibi davranır.'),
          soru('ptr + 1 ne anlama gelir?', [
            'Sonraki elemana ilerlemek',
            'Değeri silmek',
            'Diziyi kapatmak',
            'Programı bitirmek',
          ], 0, 'Pointer bir sonraki elemana ilerler.'),
          soru('*(ptr + 1) neyi verir?', [
            'İkinci elemanın değerini',
            'İlk elemanın adresini',
            'Dizi uzunluğunu',
            'Son elemanın adresini',
          ], 0, 'İlk elemandan sonraki elemanın değerini verir.'),
          soru('Dizi adı çoğu ifadede neyi temsil eder?', [
            'İlk elemanın adresini',
            'Son elemanın değerini',
            'Dizi uzunluğunu',
            'Bir fonksiyonu',
          ], 0, 'Dizi adı çoğu ifadede ilk elemanın adresine dönüşür.'),
          soru('Pointer aritmetiği ne sağlar?', [
            'Bellekte elemanlar arasında ilerlemeyi',
            'Dosya açmayı',
            'Metin silmeyi',
            'Programı kapatmayı',
          ], 0, 'Pointer aritmetiği dizi elemanları arasında ilerlemeyi sağlar.'),
        ],
      ),

      Konu(
        baslik: 'Pointer ve Fonksiyonlar',
        anlatim: '''
Pointerlar fonksiyonlara adres göndermek için kullanılabilir.

Bu yöntem sayesinde fonksiyon bir değişkenin değerini doğrudan değiştirebilir.

Bu işleme adres üzerinden erişim denir.
''',
        kod: '''
#include <stdio.h>

void arttir(int *sayi) {
    (*sayi)++;
}

int main() {
    int x = 5;
    arttir(&x);
    printf("%d", x);
    return 0;
}
''',
        kodAciklamalari: [
          'int *sayi: Pointer parametresidir.',
          '(*sayi)++: İşaret edilen değeri artırır.',
          '&x: x değişkeninin adresini gönderir.',
          'arttir(&x): Fonksiyonu çağırır.',
          'printf: Güncel değeri yazdırır.',
        ],
        alistirma: 'Pointer parametresiyle bir sayıyı 1 artıran fonksiyon oluştur.',
        alistirmaCevabi: 'void arttir(int *x) { (*x)++; }',
        sorular: [
          soru('Fonksiyona pointer göndermek ne sağlar?', [
            'Değişkenin adresini iletmeyi',
            'Dosya açmayı',
            'Dizi silmeyi',
            'Programı kapatmayı',
          ], 0, 'Pointer parametresi adres aktarılmasını sağlar.'),
          soru('&x neyi ifade eder?', [
            'x değişkeninin adresini',
            'x değişkeninin türünü',
            'x değişkeninin uzunluğunu',
            'x değişkenini silmeyi',
          ], 0, '& adres operatörüdür.'),
          soru('(*sayi)++ ne yapar?', [
            'İşaret edilen değeri artırır',
            'Pointerı siler',
            'Dosya açar',
            'Döngü oluşturur',
          ], 0, 'İşaret edilen değerin değerini bir artırır.'),
          soru('Pointer parametresi hangi işaretle tanımlanır?', [
            '*', '&', '#', '%',
          ], 0, '* pointer tanımlamak için kullanılır.'),
          soru('Adres gönderilen değişken üzerinde ne yapılabilir?', [
            'Değerini değiştirmek',
            'Ekran rengini değiştirmek',
            'Dosya uzantısını değiştirmek',
            'Kütüphaneyi silmek',
          ], 0, 'Fonksiyon adres üzerinden değişkenin değerini değiştirebilir.'),
        ],
      ),

      Konu(
        baslik: 'Dinamik Bellek Yönetimi',
        anlatim: '''
Dinamik bellek yönetimi program çalışırken bellek ayırmayı sağlar.

C dilinde bu işlemler için stdlib.h kütüphanesi kullanılır.

Bellek ayırma ve serbest bırakma işlemleri dikkatli yapılmalıdır.
''',
        kod: '''
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *ptr = malloc(sizeof(int));

    if (ptr != NULL) {
        *ptr = 25;
        printf("%d", *ptr);
        free(ptr);
    }

    return 0;
}
''',
        kodAciklamalari: [
          'stdlib.h: Bellek yönetimi fonksiyonlarını içerir.',
          'malloc: Bellek alanı ayırır.',
          'sizeof(int): Bir int için gereken boyutu verir.',
          'ptr != NULL: Bellek ayırmanın başarılı olup olmadığını kontrol eder.',
          'free(ptr): Ayrılan belleği serbest bırakır.',
        ],
        alistirma: 'Bir tam sayı için dinamik bellek alanı ayır.',
        alistirmaCevabi: 'int *ptr = malloc(sizeof(int));',
        sorular: [
          soru('Dinamik bellek yönetimi ne sağlar?', [
            'Çalışma sırasında bellek ayırmayı',
            'Ekrana yazı yazmayı',
            'Döngü oluşturmayı',
            'Metin karşılaştırmayı',
          ], 0, 'Program çalışırken bellek ayrılmasını sağlar.'),
          soru('Bellek yönetimi fonksiyonları hangi kütüphanededir?', [
            'stdlib.h',
            'stdio.h',
            'string.h',
            'math.h',
          ], 0, 'malloc ve free gibi fonksiyonlar stdlib.h içindedir.'),
          soru('malloc ne yapar?', [
            'Bellek ayırır',
            'Bellek serbest bırakır',
            'Dosya açar',
            'Metin yazdırır',
          ], 0, 'malloc dinamik bellek ayırır.'),
          soru('free ne işe yarar?', [
            'Belleği serbest bırakır',
            'Bellek ayırır',
            'Dizi oluşturur',
            'Sayı toplar',
          ], 0, 'free ayrılmış belleği serbest bırakır.'),
          soru('malloc başarısız olduğunda ne döndürebilir?', [
            'NULL',
            '100',
            '1',
            '10',
          ], 0, 'Bellek ayrılamazsa malloc NULL döndürebilir.'),
        ],
      ),

      Konu(
        baslik: 'malloc() ve calloc() Fonksiyonları',
        anlatim: '''
malloc() ve calloc() dinamik bellek ayırmak için kullanılır.

malloc() belirtilen boyutta bellek ayırır. Ayrılan alanın başlangıç değerleri belirsizdir.

calloc() birden fazla eleman için bellek ayırır ve alanı sıfırlarla başlatır.
''',
        kod: '''
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *sayilar = calloc(5, sizeof(int));

    if (sayilar != NULL) {
        printf("%d", sayilar[0]);
        free(sayilar);
    }

    return 0;
}
''',
        kodAciklamalari: [
          'calloc(5, sizeof(int)): Beş tam sayı için bellek ayırır.',
          'sayilar: Ayrılan belleğin adresini tutar.',
          'sayilar[0]: İlk elemana erişir.',
          'free: Ayrılan belleği serbest bırakır.',
        ],
        alistirma: 'Üç tam sayı için malloc kullanarak bellek ayır.',
        alistirmaCevabi: 'int *sayilar = malloc(3 * sizeof(int));',
        sorular: [
          soru('malloc ne işe yarar?', [
            'Dinamik bellek ayırır',
            'Belleği sıfırlar',
            'Dosya okur',
            'Sayı toplar',
          ], 0, 'malloc dinamik bellek alanı ayırır.'),
          soru('calloc ne yapar?', [
            'Bellek ayırır ve sıfırlarla başlatır',
            'Belleği serbest bırakır',
            'Dosya açar',
            'Metin birleştirir',
          ], 0, 'calloc ayırdığı alanı sıfırlarla başlatır.'),
          soru('calloc kaç temel parametre alır?', [
            '1', '2', '3', '4',
          ], 1, 'Eleman sayısı ve eleman boyutu olmak üzere iki parametre alır.'),
          soru('malloc ile ayrılan alanın başlangıç değerleri nasıldır?', [
            'Belirsizdir',
            'Her zaman sıfırdır',
            'Her zaman birdir',
            'Her zaman ondur',
          ], 0, 'malloc ayrılan alanı otomatik olarak sıfırlamaz.'),
          soru('Bellek ayırma işleminden sonra ne kontrol edilmelidir?', [
            'NULL olup olmadığı',
            'Ekran rengi',
            'Dosya adı',
            'Döngü sayısı',
          ], 0, 'Bellek ayırma başarısız olabilir, NULL kontrolü yapılmalıdır.'),
        ],
      ),

      Konu(
        baslik: 'free() Fonksiyonu',
        anlatim: '''
free() daha önce dinamik olarak ayrılmış belleği serbest bırakır.

Bellek artık kullanılmayacaksa serbest bırakılmalıdır.

Serbest bırakılan bellek alanına tekrar erişilmemelidir.
''',
        kod: '''
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *ptr = malloc(sizeof(int));

    if (ptr != NULL) {
        *ptr = 50;
        printf("%d", *ptr);
        free(ptr);
        ptr = NULL;
    }

    return 0;
}
''',
        kodAciklamalari: [
          'malloc: Bellek alanı ayırır.',
          '*ptr = 50: Ayrılan alana değer yazar.',
          'printf: Değeri ekrana yazdırır.',
          'free(ptr): Belleği serbest bırakır.',
          'ptr = NULL: Pointerı boş duruma getirir.',
        ],
        alistirma: 'ptr isimli pointerın gösterdiği belleği serbest bırak.',
        alistirmaCevabi: 'free(ptr);',
        sorular: [
          soru('free() ne işe yarar?', [
            'Belleği serbest bırakır',
            'Bellek ayırır',
            'Sayı toplar',
            'Metin yazdırır',
          ], 0, 'free dinamik belleği serbest bırakır.'),
          soru('free hangi bellek için kullanılır?', [
            'Dinamik olarak ayrılan bellek',
            'Her değişken',
            'Sadece global değişken',
            'Sadece sabitler',
          ], 0, 'free dinamik olarak ayrılan bellek için kullanılır.'),
          soru('Serbest bırakılan belleğe tekrar erişmek doğru mudur?', [
            'Hayır',
            'Evet, her zaman',
            'Sadece döngüde',
            'Sadece printf ile',
          ], 0, 'Serbest bırakılmış belleğe erişmek tanımsız davranıştır.'),
          soru('free işleminden sonra pointerı NULL yapmak ne sağlar?', [
            'Yanlışlıkla tekrar kullanılmasını önlemeye yardımcı olur',
            'Belleği yeniden ayırır',
            'Programı kapatır',
            'Dizi oluşturur',
          ], 0, 'NULL ataması pointerın artık geçerli bir adres göstermediğini belirtir.'),
          soru('Belleği serbest bırakmak neden önemlidir?', [
            'Gereksiz bellek kullanımını önlemek',
            'Ekranı büyütmek',
            'Kod rengini değiştirmek',
            'Döngü oluşturmak',
          ], 0, 'Kullanılmayan dinamik belleğin serbest bırakılması bellek yönetimini iyileştirir.'),
        ],
      ),

      Konu(
        baslik: 'struct (Yapılar)',
        anlatim: '''
struct, farklı veri tiplerini tek bir yapı altında toplamamızı sağlar.

Örneğin bir öğrencinin adı, numarası ve notu aynı yapı içerisinde tutulabilir.

Yapı içerisindeki verilere nokta (.) operatörüyle erişilir.
''',
        kod: '''
#include <stdio.h>

struct Ogrenci {
    int numara;
    char isim[30];
    float notu;
};

int main() {
    struct Ogrenci ogrenci = {10, "Ali", 85.5};

    printf("%s", ogrenci.isim);
    return 0;
}
''',
        kodAciklamalari: [
          'struct Ogrenci: Ogrenci isimli yapı oluşturur.',
          'int numara: Tam sayı alanıdır.',
          'char isim[30]: İsim bilgisini tutar.',
          'float notu: Ondalıklı not bilgisini tutar.',
          'ogrenci.isim: Yapı içerisindeki isme erişir.',
        ],
        alistirma: 'Kitap adı ve sayfa sayısını tutan bir struct oluştur.',
        alistirmaCevabi: 'struct Kitap { char ad[30]; int sayfa; };',
        sorular: [
          soru('struct ne için kullanılır?', [
            'Farklı veri tiplerini bir arada tutmak',
            'Döngü oluşturmak',
            'Dosya silmek',
            'Sayı toplamak',
          ], 0, 'struct farklı veri tiplerini tek yapı altında toplar.'),
          soru('Yapı içerisindeki alana erişmek için hangisi kullanılır?', [
            '.', '*', '+', '%',
          ], 0, 'Nokta operatörü yapı üyelerine erişir.'),
          soru('struct ile oluşturulan yapı neyi temsil eder?', [
            'Birden fazla alanı olan veri yapısını',
            'Sadece bir döngüyü',
            'Bir kütüphaneyi',
            'Bir operatörü',
          ], 0, 'Yapılar birden fazla alanı bir araya getirir.'),
          soru('struct içerisinde hangi veri tipleri bulunabilir?', [
            'Farklı veri tipleri',
            'Sadece int',
            'Sadece char',
            'Sadece float',
          ], 0, 'Yapı içerisinde farklı veri tipleri kullanılabilir.'),
          soru('ogrenci.isim ifadesi ne yapar?', [
            'İsim alanına erişir',
            'Öğrenciyi siler',
            'Dizi oluşturur',
            'Programı kapatır',
          ], 0, 'Nokta operatörüyle isim alanına erişilir.'),
        ],
      ),

      Konu(
        baslik: 'enum ve typedef',
        anlatim: '''
enum, isimlendirilmiş sabit değerler oluşturmak için kullanılır.

typedef ise mevcut bir veri tipine yeni bir isim vermemizi sağlar.

Kodun daha okunabilir olmasına yardımcı olurlar.
''',
        kod: '''
#include <stdio.h>

typedef unsigned int Sayi;

enum Durum {
    PASIF,
    AKTIF
};

int main() {
    Sayi yas = 20;
    enum Durum durum = AKTIF;

    printf("%u", yas);
    return 0;
}
''',
        kodAciklamalari: [
          'typedef: Veri tipine yeni isim verir.',
          'unsigned int Sayi: Sayi isimli yeni tür adını tanımlar.',
          'enum Durum: Durum isimli sabit değerler oluşturur.',
          'PASIF ve AKTIF: Enum değerleridir.',
          'Sayi yas = 20: Yeni tür adıyla değişken oluşturur.',
        ],
        alistirma: 'Renkler için Kirmizi ve Mavi değerlerini içeren enum oluştur.',
        alistirmaCevabi: 'enum Renk { Kirmizi, Mavi };',
        sorular: [
          soru('enum ne işe yarar?', [
            'İsimlendirilmiş sabit değerler oluşturur',
            'Dosya açar',
            'Döngü oluşturur',
            'Bellek siler',
          ], 0, 'enum isimlendirilmiş sabit değerler tanımlar.'),
          soru('typedef ne işe yarar?', [
            'Yeni bir tür adı oluşturur',
            'Sayı toplar',
            'Dizi siler',
            'Dosya okur',
          ], 0, 'typedef mevcut bir veri tipine yeni isim verir.'),
          soru('enum içerisinde hangi değerler bulunur?', [
            'İsimlendirilmiş sabitler',
            'Sadece metinler',
            'Dosya isimleri',
            'Fonksiyon adresleri',
          ], 0, 'enum isimlendirilmiş sabit değerlerden oluşur.'),
          soru('typedef unsigned int Sayi; ifadesi ne yapar?', [
            'Yeni tür adı tanımlar',
            'Sayıyı siler',
            'Döngü başlatır',
            'Dosya açar',
          ], 0, 'Sayi, unsigned int türünün yeni adı olur.'),
          soru('enum değerleri varsayılan olarak kaçtan başlar?', [
            '0', '1', '-1', '10',
          ], 0, 'Enum değerleri varsayılan olarak 0 dan başlar.'),
        ],
      ),

      Konu(
        baslik: 'Dosya İşlemlerine Giriş',
        anlatim: '''
C dilinde dosyalarla çalışmak için stdio.h kütüphanesi kullanılır.

fopen() dosya açar.

fclose() açık dosyayı kapatır.

Dosya işlemlerinde FILE türü kullanılır.
''',
        kod: '''
#include <stdio.h>

int main() {
    FILE *dosya;

    dosya = fopen("bilgi.txt", "w");

    if (dosya != NULL) {
        printf("Dosya acildi");
        fclose(dosya);
    }

    return 0;
}
''',
        kodAciklamalari: [
          'FILE *dosya: Dosya işaretçisi oluşturur.',
          'fopen(): Dosyayı açar.',
          '"bilgi.txt": Dosyanın adıdır.',
          '"w": Yazma modudur.',
          'fclose(): Dosyayı kapatır.',
        ],
        alistirma: 'bilgi.txt isimli dosyayı yazma modunda aç.',
        alistirmaCevabi: 'FILE *dosya = fopen("bilgi.txt", "w");',
        sorular: [
          soru('Dosya işlemleri için hangi kütüphane kullanılır?', [
            'stdio.h',
            'string.h',
            'math.h',
            'time.h',
          ], 0, 'Dosya fonksiyonları stdio.h içerisinde bulunur.'),
          soru('fopen() ne işe yarar?', [
            'Dosya açar',
            'Dosya kapatır',
            'Sayı toplar',
            'Dizi oluşturur',
          ], 0, 'fopen dosya açmak için kullanılır.'),
          soru('fclose() ne yapar?', [
            'Dosyayı kapatır',
            'Dosyayı açar',
            'Dosyayı sıralar',
            'Dosyayı kopyalar',
          ], 0, 'fclose açık dosyayı kapatır.'),
          soru('FILE türü ne için kullanılır?', [
            'Dosya işaretçisi oluşturmak',
            'Sayı saklamak',
            'Karakter karşılaştırmak',
            'Döngü başlatmak',
          ], 0, 'FILE dosya işlemlerinde kullanılan veri tipidir.'),
          soru('fopen başarısız olduğunda ne döndürebilir?', [
            'NULL',
            '100',
            '1',
            '10',
          ], 0, 'Dosya açılamazsa NULL döndürebilir.'),
        ],
      ),

      Konu(
        baslik: 'Dosya Okuma ve Yazma',
        anlatim: '''
C dilinde dosyalara veri yazmak ve dosyalardan veri okumak mümkündür.

fprintf() dosyaya biçimlendirilmiş veri yazar.

fscanf() dosyadan biçimlendirilmiş veri okur.

fgetc() tek karakter okur.

fputc() tek karakter yazar.
''',
        kod: '''
#include <stdio.h>

int main() {
    FILE *dosya = fopen("bilgi.txt", "w");

    if (dosya != NULL) {
        fprintf(dosya, "Merhaba C");
        fclose(dosya);
    }

    return 0;
}
''',
        kodAciklamalari: [
          'fopen(): Dosyayı açar.',
          '"w": Yazma modunu belirtir.',
          'fprintf(): Dosyaya metin yazar.',
          'fclose(): Dosyayı kapatır.',
        ],
        alistirma: 'Dosyaya Merhaba yazan fprintf komutunu yaz.',
        alistirmaCevabi: 'fprintf(dosya, "Merhaba");',
        sorular: [
          soru('fprintf() ne işe yarar?', [
            'Dosyaya veri yazar',
            'Dosyayı siler',
            'Döngü oluşturur',
            'Bellek ayırır',
          ], 0, 'fprintf dosyaya biçimlendirilmiş veri yazar.'),
          soru('fscanf() ne yapar?', [
            'Dosyadan veri okur',
            'Dosyaya veri yazar',
            'Dosyayı kapatır',
            'Dizi oluşturur',
          ], 0, 'fscanf dosyadan biçimlendirilmiş veri okur.'),
          soru('fgetc() ne okur?', [
            'Tek karakter',
            'Tam dosya',
            'Sadece sayı',
            'Dizi',
          ], 0, 'fgetc dosyadan tek karakter okur.'),
          soru('fputc() ne işe yarar?', [
            'Tek karakter yazar',
            'Karakter siler',
            'Dosya okur',
            'Sayı toplar',
          ], 0, 'fputc dosyaya tek karakter yazar.'),
          soru('Dosya yazma modu hangisidir?', [
            '"w"',
            '"r"',
            '"a"',
            '"x"',
          ], 0, 'w yazma modudur.'),
        ],
      ),

      Konu(
        baslik: 'Önişlemci Komutları',
        anlatim: '''
Önişlemci komutları program derlenmeden önce işlenir.

Bu komutlar # işaretiyle başlar.

#include kütüphane ekler.

#define sabit veya makro tanımlar.

#ifdef ve #ifndef koşullu derleme sağlar.

#if ve #endif koşullu derleme bloklarında kullanılır.
''',
        kod: '''
#include <stdio.h>

#define PI 3.14

int main() {
    printf("%.2f", PI);
    return 0;
}
''',
        kodAciklamalari: [
          '#include: Kütüphane ekler.',
          '#define: Makro veya sabit tanımlar.',
          'PI: Tanımlanan sabitin adıdır.',
          '3.14: Sabitin değeridir.',
          'printf: Sabit değerini yazdırır.',
        ],
        alistirma: 'PI isimli 3.14 değerinde bir makro tanımla.',
        alistirmaCevabi: '#define PI 3.14',
        sorular: [
          soru('Önişlemci komutları hangi işaretle başlar?', [
            '#', '&', '*', '%',
          ], 0, 'Önişlemci komutları # ile başlar.'),
          soru('#include ne işe yarar?', [
            'Kütüphane ekler',
            'Dosya siler',
            'Sayı toplar',
            'Döngü başlatır',
          ], 0, '#include kütüphane eklemek için kullanılır.'),
          soru('#define ne yapar?', [
            'Makro tanımlar',
            'Dosya okur',
            'Bellek serbest bırakır',
            'Programı kapatır',
          ], 0, '#define makro tanımlamak için kullanılır.'),
          soru('#ifdef ne için kullanılır?', [
            'Makro tanımlı mı kontrol eder',
            'Dosya açar',
            'Dizi oluşturur',
            'Sayı çarpar',
          ], 0, '#ifdef belirtilen makronun tanımlı olup olmadığını kontrol eder.'),
          soru('#endif ne işe yarar?', [
            'Koşullu derleme bloğunu bitirir',
            'Programı çalıştırır',
            'Dosya açar',
            'Sayı yazdırır',
          ], 0, '#endif koşullu derleme bloğunun sonunu belirtir.'),
        ],
      ),

      Konu(
        baslik: 'Hata Ayıklama ve Hata Türleri',
        anlatim: '''
C programlarında farklı hata türleri bulunur.

Sözdizimi hataları kodun yazım kurallarına uymamasından kaynaklanır.

Çalışma zamanı hataları program çalışırken ortaya çıkar.

Mantıksal hatalarda program çalışır ancak yanlış sonuç üretir.

Hata ayıklama, hataların bulunup düzeltilmesi işlemidir.
''',
        kod: '''
#include <stdio.h>

int main() {
    int a = 10;
    int b = 5;

    int toplam = a + b;

    printf("%d", toplam);

    return 0;
}
''',
        kodAciklamalari: [
          'int a = 10: İlk değişkeni tanımlar.',
          'int b = 5: İkinci değişkeni tanımlar.',
          'a + b: Toplama işlemini gerçekleştirir.',
          'printf: Sonucu yazdırır.',
          'return 0: Programı başarılı şekilde sonlandırır.',
        ],
        alistirma: '10 ve 20 sayılarını toplayıp sonucu ekrana yazdır.',
        alistirmaCevabi: 'int sonuc = 10 + 20; printf("%d", sonuc);',
        sorular: [
          soru('Sözdizimi hatası nedir?', [
            'Kod yazım kurallarının ihlali',
            'Yanlış matematiksel sonuç',
            'Bilgisayarın kapanması',
            'Dosya açılması',
          ], 0, 'Sözdizimi hataları dilin yazım kurallarına uyulmamasından kaynaklanır.'),
          soru('Çalışma zamanı hatası ne zaman oluşur?', [
            'Program çalışırken',
            'Kod yazılmadan önce',
            'Bilgisayar kapalıyken',
            'Dosya kaydedilirken',
          ], 0, 'Çalışma zamanı hataları program çalışırken oluşur.'),
          soru('Mantıksal hata ne demektir?', [
            'Programın yanlış sonuç üretmesi',
            'Kütüphane eklenmesi',
            'Değişken oluşturulması',
            'Kodun yorumlanması',
          ], 0, 'Mantıksal hatada program çalışabilir ama yanlış sonuç verir.'),
          soru('Hata ayıklama nedir?', [
            'Hataları bulup düzeltme',
            'Dosya silme',
            'Programı kapatma',
            'Değişken oluşturma',
          ], 0, 'Hata ayıklama kod içerisindeki sorunları bulup düzeltmektir.'),
          soru('C dilinde derleme işlemi ne yapar?', [
            'Kaynak kodu makine koduna dönüştürür',
            'Dosyaları siler',
            'Ekranı temizler',
            'Değişkenleri sıralar',
          ], 0, 'Derleyici kaynak kodu çalıştırılabilir programa dönüştürür.'),
        ],
      ),

      Konu(
        baslik: 'C Uygulama Örnekleri',
        anlatim: '''
Bu konuda öğrendiğimiz C konularını bir arada kullanacağız.

Değişkenler, koşullar, döngüler ve fonksiyonlar birlikte kullanılabilir.

Uygulama geliştirmek öğrendiklerimizi pekiştirmemizi sağlar.
''',
        kod: '''
#include <stdio.h>

int main() {
    int sayi;

    printf("Bir sayi girin: ");
    scanf("%d", &sayi);

    if (sayi % 2 == 0) {
        printf("Cift sayi");
    } else {
        printf("Tek sayi");
    }

    return 0;
}
''',
        kodAciklamalari: [
          'int sayi: Tam sayı değişkeni oluşturur.',
          'printf: Kullanıcıya mesaj gösterir.',
          'scanf: Kullanıcıdan sayı alır.',
          'sayi % 2: Sayının 2 ile bölümünden kalanı bulur.',
          'if: Sayının çift olup olmadığını kontrol eder.',
          'else: Sayı tek olduğunda çalışır.',
        ],
        alistirma: 'Kullanıcıdan alınan sayının pozitif veya negatif olduğunu kontrol eden program yaz.',
        alistirmaCevabi: 'if (sayi > 0) { printf("Pozitif"); } else if (sayi < 0) { printf("Negatif"); } else { printf("Sifir"); }',
        sorular: [
          soru('C programlama dili hangi amaçla kullanılabilir?', [
            'Yazılım geliştirmek',
            'Sadece resim çizmek',
            'Sadece müzik dinlemek',
            'Sadece belge yazmak',
          ], 0, 'C genel amaçlı yazılım geliştirmede kullanılır.'),
          soru('Kullanıcıdan sayı almak için hangisi kullanılır?', [
            'scanf()',
            'printf()',
            'strlen()',
            'fclose()',
          ], 0, 'scanf kullanıcıdan veri alır.'),
          soru('Bir sayının çift olduğunu nasıl kontrol edebiliriz?', [
            'sayi % 2 == 0',
            'sayi + 2',
            'sayi * 2',
            'sayi / 2',
          ], 0, '2 ile bölümünden kalan sıfırsa sayı çifttir.'),
          soru('Tekrar eden işlemler için hangisi kullanılır?', [
            'Döngüler',
            'Sabitler',
            'Yorum satırları',
            'Kütüphaneler',
          ], 0, 'Döngüler tekrar eden işlemleri gerçekleştirir.'),
          soru('C programında başlangıç noktası hangisidir?', [
            'main()',
            'printf()',
            'scanf()',
            'return',
          ], 0, 'C programının başlangıç fonksiyonu main() fonksiyonudur.'),
        ],
      ),

    ],
  ),

  // ================= C# =================

  Ders(
    ad: 'C#',
    aciklama: 'Uygulama ve yazılım geliştirme',
    ikon: Icons.developer_mode,
    konular: [
      Konu(
        baslik: 'C#\'a Giriş',
        anlatim: '''
C#, Microsoft tarafından geliştirilen modern bir programlama dilidir.

C# ile masaüstü, web ve mobil uygulamalar geliştirilebilir.

Console.WriteLine() ekrana çıktı verir.
''',
        kod: '''
using System;

class Program
{
    static void Main()
    {
        Console.WriteLine("Merhaba C#");
    }
}
''',
        kodAciklamalari: [
          'using System: System kütüphanesini kullanır.',
          'class Program: Program sınıfını oluşturur.',
          'static void Main(): Başlangıç metodudur.',
          'Console.WriteLine(): Ekrana çıktı verir.',
        ],
        alistirma: 'Ekrana Merhaba Dünya yazdıran komutu yaz.',
        alistirmaCevabi: 'Console.WriteLine("Merhaba Dünya");',
        sorular: [
          soru('C# hangi şirket tarafından geliştirilmiştir?', [
            'Apple',
            'Microsoft',
            'Google',
            'IBM',
          ], 1, 'C# Microsoft tarafından geliştirilmiştir.'),

          soru('Ekrana çıktı vermek için hangisi kullanılır?', [
            'Console.WriteLine()',
            'print()',
            'printf()',
            'echo()',
          ], 0, 'Console.WriteLine() ekrana çıktı verir.'),

          soru('C# dosyalarının uzantısı genellikle hangisidir?', [
            '.html',
            '.css',
            '.cs',
            '.sql',
          ], 2, 'C# kaynak dosyaları .cs uzantısını kullanır.'),

          soru('C# hangi programlama yaklaşımını destekler?', [
            'Nesne yönelimli',
            'Sadece işaretleme',
            'Sadece sorgulama',
            'Sadece tasarım',
          ], 0, 'C# nesne yönelimli programlamayı destekler.'),

          soru('Main metodu ne işe yarar?', [
            'Programın başlangıç noktasıdır',
            'Tablo oluşturur',
            'Dosya siler',
            'Renk değiştirir',
          ], 0, 'Main metodu uygulamanın başlangıç noktasıdır.'),
        ],
      ),

      Konu(
        baslik: 'Değişkenler ve Veri Tipleri',
        anlatim: '''
C# dilinde değişkenler veri saklamak için kullanılır.

int: Tam sayı
double: Ondalıklı sayı
string: Metin
bool: Mantıksal değer
char: Tek karakter
''',
        kod: '''
int yas = 20;
double ortalama = 85.5;
string isim = "Ayşe";
bool aktif = true;
char harf = 'A';
''',
        kodAciklamalari: [
          'int: Tam sayı saklar.',
          'double: Ondalıklı sayı saklar.',
          'string: Metin saklar.',
          'bool: true veya false saklar.',
          'char: Tek karakter saklar.',
        ],
        alistirma: '30 değerini yas isimli int değişkenine ata.',
        alistirmaCevabi: 'int yas = 30;',
        sorular: [
          soru('C# dilinde metin türü hangisidir?', [
            'int',
            'string',
            'bool',
            'char',
          ], 1, 'string metin saklamak için kullanılır.'),

          soru('Mantıksal veri tipi hangisidir?', [
            'double',
            'char',
            'bool',
            'string',
          ], 2, 'bool true veya false değerlerini tutar.'),

          soru('Tam sayı için hangisi kullanılır?', [
            'int',
            'string',
            'bool',
            'char',
          ], 0, 'int tam sayı türüdür.'),

          soru('Tek karakter için hangisi kullanılır?', [
            'char',
            'double',
            'string',
            'bool',
          ], 0, 'char tek karakter tutar.'),

          soru('85.5 için uygun tür hangisidir?', [
            'int',
            'double',
            'bool',
            'char',
          ], 1, 'double ondalıklı sayılar için uygundur.'),
        ],
      ),

      Konu(
        baslik: 'Ekrana Çıktı Verme',
        anlatim: '''
C# dilinde ekrana yazı veya değişken değeri yazdırmak için Console.WriteLine() ve Console.Write() kullanılır.

WriteLine() yazdıktan sonra alt satıra geçer.
Write() aynı satırda devam eder.
''',
        kod: '''
Console.WriteLine("Merhaba");
Console.Write("C# ");
Console.Write("Öğreniyorum");
''',
        kodAciklamalari: [
          'Console.WriteLine(): Yazıyı yazdırır ve alt satıra geçer.',
          'Console.Write(): Yazıyı yazdırır, aynı satırda kalır.',
        ],
        alistirma: 'Ekrana Quarl Lab yazdır.',
        alistirmaCevabi: 'Console.WriteLine("Quarl Lab");',
        sorular: [
          soru('Alt satıra geçerek çıktı veren komut hangisidir?', ['Write()', 'WriteLine()', 'ReadLine()', 'Main()'], 1, 'WriteLine() çıktıdan sonra alt satıra geçer.'),
          soru('Aynı satırda çıktı veren komut hangisidir?', ['Write()', 'WriteLine()', 'Read()', 'int'], 0, 'Write() aynı satırda kalır.'),
          soru('Console hangi amaçla kullanılır?', ['Çıktı ve giriş işlemleri', 'Sınıf silme', 'Veri tabanı kurma', 'Renk seçme'], 0, 'Console konsol giriş ve çıkış işlemlerini sağlar.'),
          soru('Metin hangi işaretler arasında yazılır?', ['()', '{}', '""', '[]'], 2, 'Metinler çift tırnak içinde yazılır.'),
          soru('Console.WriteLine("Merhaba"); ne yapar?', ['Hata verir', 'Merhaba yazdırır', 'Değişken siler', 'Programı kapatır'], 1, 'Komut ekrana Merhaba yazdırır.')
        ],
      ),

      Konu(
        baslik: 'Klavyeden Veri Alma',
        anlatim: '''
Console.ReadLine() kullanıcıdan klavyeyle veri almak için kullanılır.

ReadLine() veriyi metin (string) olarak alır.
Sayıya dönüştürmek için int.Parse() kullanılabilir.
''',
        kod: '''
Console.Write("Adınızı girin: ");
string ad = Console.ReadLine();

Console.WriteLine("Merhaba " + ad);
''',
        kodAciklamalari: [
          'Console.ReadLine(): Kullanıcıdan veri alır.',
          'string ad: Girilen metni saklar.',
          '+: Metinleri birleştirir.',
        ],
        alistirma: 'Kullanıcıdan şehir bilgisini alan bir komut yaz.',
        alistirmaCevabi: 'string sehir = Console.ReadLine();',
        sorular: [
          soru('Klavyeden satır olarak veri alan komut hangisidir?', ['WriteLine()', 'ReadLine()', 'Main()', 'Parse()'], 1, 'ReadLine() kullanıcıdan veri alır.'),
          soru('ReadLine() hangi türde veri döndürür?', ['int', 'double', 'string', 'bool'], 2, 'ReadLine() metin döndürür.'),
          soru('Metinleri birleştirmek için hangi operatör kullanılır?', ['+', '-', '*', '/'], 0, '+ metinleri birleştirebilir.'),
          soru('Kullanıcıdan ad almak için hangisi uygundur?', ['Console.ReadLine()', 'Console.WriteLine()', 'int.Parse()', 'Math.Pow()'], 0, 'ReadLine() giriş almak için kullanılır.'),
          soru('ReadLine() kullanıcıdan ne alır?', ['Veri', 'Sadece resim', 'Sadece ses', 'Sadece renk'], 0, 'ReadLine() klavyeden veri alır.')
        ],
      ),

      Konu(
        baslik: 'Tür Dönüşümleri',
        anlatim: '''
C# dilinde bir veri türünü başka bir türe dönüştürebiliriz.

int.Parse(): Metni tam sayıya dönüştürür.
double.Parse(): Metni ondalıklı sayıya dönüştürür.
Convert.ToInt32(): Tam sayıya dönüştürür.
''',
        kod: '''
string metin = "25";
int sayi = int.Parse(metin);

Console.WriteLine(sayi);
''',
        kodAciklamalari: [
          'string metin: 25 değerini metin olarak saklar.',
          'int.Parse(): Metni tam sayıya dönüştürür.',
          'Console.WriteLine(): Sonucu yazdırır.',
        ],
        alistirma: '"50" metnini tam sayıya dönüştür.',
        alistirmaCevabi: 'int sayi = int.Parse("50");',
        sorular: [
          soru('Metni tam sayıya dönüştüren hangisidir?', ['int.Parse()', 'WriteLine()', 'ReadLine()', 'ToString()'], 0, 'int.Parse() metni tam sayıya dönüştürür.'),
          soru('Ondalıklı sayı dönüşümü için hangisi kullanılır?', ['int.Parse()', 'double.Parse()', 'bool.Parse()', 'char.Parse()'], 1, 'double.Parse() double türüne dönüştürür.'),
          soru('25 değeri metin olarak nasıl yazılır?', ['25', '"25"', '\'25\'', 'true'], 1, 'Çift tırnak metin belirtir.'),
          soru('Convert.ToInt32() ne yapar?', ['Tam sayıya dönüştürür', 'Metin siler', 'Ekranı temizler', 'Döngü başlatır'], 0, 'Convert.ToInt32() tam sayı dönüşümü yapar.'),
          soru('Tür dönüşümü neden kullanılır?', ['Farklı veri türleriyle çalışmak', 'Ekran rengini değiştirmek', 'Dosya silmek', 'Sınıf kapatmak'], 0, 'Verileri ihtiyaç duyulan türe dönüştürür.')
        ],
      ),

      Konu(
        baslik: 'Aritmetik Operatörler',
        anlatim: '''
Aritmetik operatörler matematiksel işlemler yapmak için kullanılır.

+ toplama
- çıkarma
* çarpma
/ bölme
% kalan bulma
''',
        kod: '''
int a = 10;
int b = 3;

Console.WriteLine(a + b);
Console.WriteLine(a % b);
''',
        kodAciklamalari: [
          '+: Toplama yapar.',
          '-: Çıkarma yapar.',
          '*: Çarpma yapar.',
          '/: Bölme yapar.',
          '%: Bölme işleminden kalanı verir.',
        ],
        alistirma: '8 ile 4 sayısını çarpan ifadeyi yaz.',
        alistirmaCevabi: '8 * 4',
        sorular: [
          soru('Toplama operatörü hangisidir?', ['+', '-', '*', '/'], 0, '+ toplama yapar.'),
          soru('Çarpma operatörü hangisidir?', ['+', '-', '*', '%'], 2, '* çarpma yapar.'),
          soru('Kalan bulma operatörü hangisidir?', ['/', '%', '+', '-'], 1, '% kalan bulur.'),
          soru('10 / 2 sonucu kaçtır?', ['2', '5', '8', '12'], 1, '10 bölü 2 eşittir 5.'),
          soru('Çıkarma operatörü hangisidir?', ['*', '+', '-', '%'], 2, '- çıkarma yapar.')
        ],
      ),

      Konu(
        baslik: 'Karşılaştırma Operatörleri',
        anlatim: '''
Karşılaştırma operatörleri iki değeri karşılaştırır ve bool sonuç üretir.

== eşittir
!= eşit değildir
> büyüktür
< küçüktür
>= büyük veya eşittir
<= küçük veya eşittir
''',
        kod: '''
int yas = 20;

Console.WriteLine(yas >= 18);
Console.WriteLine(yas == 20);
''',
        kodAciklamalari: [
          '>=: Büyük veya eşit kontrolü yapar.',
          '==: İki değerin eşitliğini kontrol eder.',
          'Sonuçlar true veya false olur.',
        ],
        alistirma: '10 sayısının 5\'ten büyük olup olmadığını kontrol et.',
        alistirmaCevabi: '10 > 5',
        sorular: [
          soru('Eşitlik kontrolü hangisidir?', ['=', '==', '!=', '>='], 1, '== eşitliği kontrol eder.'),
          soru('Eşit değildir operatörü hangisidir?', ['!=', '==', '<', '>'], 0, '!= eşit olmadığını kontrol eder.'),
          soru('Büyüktür operatörü hangisidir?', ['<', '>', '==', '='], 1, '> büyüklük kontrolü yapar.'),
          soru('Karşılaştırma sonucu hangi türdür?', ['string', 'bool', 'char', 'void'], 1, 'Karşılaştırmalar bool sonuç üretir.'),
          soru('5 <= 5 sonucu nedir?', ['true', 'false', '5', 'Hata'], 0, '5, 5\'e eşit olduğu için sonuç true olur.')
        ],
      ),

      Konu(
        baslik: 'Mantıksal Operatörler',
        anlatim: '''
Mantıksal operatörler birden fazla koşulu birleştirir.

&& VE
|| VEYA
! DEĞİL
''',
        kod: '''
int yas = 20;
bool ogrenci = true;

Console.WriteLine(yas >= 18 && ogrenci);
''',
        kodAciklamalari: [
          '&&: İki koşul da doğruysa true üretir.',
          '||: Koşullardan en az biri doğruysa true üretir.',
          '!: Mantıksal sonucu tersine çevirir.',
        ],
        alistirma: '10 sayısının 5\'ten büyük ve 20\'den küçük olduğunu kontrol et.',
        alistirmaCevabi: '10 > 5 && 10 < 20',
        sorular: [
          soru('VE operatörü hangisidir?', ['||', '&&', '!', '=='], 1, '&& VE operatörüdür.'),
          soru('VEYA operatörü hangisidir?', ['&&', '||', '!', '!='], 1, '|| VEYA operatörüdür.'),
          soru('DEĞİL operatörü hangisidir?', ['!', '&&', '||', '=='], 0, '! sonucu tersine çevirir.'),
          soru('true && true sonucu nedir?', ['true', 'false', '0', 'Hata'], 0, 'İki koşul da doğru olduğu için true olur.'),
          soru('false || true sonucu nedir?', ['false', 'true', '0', 'Hata'], 1, 'Koşullardan biri doğru olduğu için true olur.')
        ],
      ),

      Konu(
        baslik: 'if Koşul Yapısı',
        anlatim: '''
if yapısı bir koşul doğru olduğunda belirli kodların çalışmasını sağlar.
Koşul parantez içinde yazılır.
''',
        kod: '''
int yas = 20;

if (yas >= 18)
{
    Console.WriteLine("Yetişkin");
}
''',
        kodAciklamalari: [
          'if: Koşul yapısını başlatır.',
          'yas >= 18: Kontrol edilen koşuldur.',
          '{ }: Koşul doğruysa çalışacak kodları içerir.',
        ],
        alistirma: 'Not 50 veya daha büyükse Geçti yazdıran if yapısını yaz.',
        alistirmaCevabi: 'if (not >= 50) { Console.WriteLine("Geçti"); }',
        sorular: [
          soru('Koşul yapısını başlatan kelime hangisidir?', ['for', 'if', 'class', 'using'], 1, 'if koşul kontrolü yapar.'),
          soru('if koşulu ne zaman çalışır?', ['Her zaman', 'Koşul doğruysa', 'Koşul yanlışsa', 'Hiçbir zaman'], 1, 'if bloğu koşul true olduğunda çalışır.'),
          soru('Koşul hangi işaretler arasında yazılır?', ['{}', '[]', '()', '<>'], 2, 'Koşul parantez içinde yazılır.'),
          soru('if yapısında blok hangi işaretlerle belirtilir?', ['{}', '()', '[]', '""'], 0, 'Kod bloğu süslü parantezlerle belirtilir.'),
          soru('if (5 > 2) koşulu doğru mudur?', ['Evet', 'Hayır', 'Belirsiz', 'Hata'], 0, '5, 2\'den büyük olduğu için koşul doğrudur.')
        ],
      ),

      Konu(
        baslik: 'if-else Yapısı',
        anlatim: '''
if-else yapısı iki farklı duruma göre işlem yapar.

if koşulu doğruysa ilk blok,
yanlışsa else bloğu çalışır.
''',
        kod: '''
int not = 45;

if (not >= 50)
{
    Console.WriteLine("Geçti");
}
else
{
    Console.WriteLine("Kaldı");
}
''',
        kodAciklamalari: [
          'if: İlk koşulu kontrol eder.',
          'else: if koşulu yanlışsa çalışır.',
          'not >= 50: Geçme koşuludur.',
        ],
        alistirma: 'Sayı 0 veya daha büyükse Pozitif, değilse Negatif yazdır.',
        alistirmaCevabi: 'if (sayi >= 0) { Console.WriteLine("Pozitif"); } else { Console.WriteLine("Negatif"); }',
        sorular: [
          soru('else ne zaman çalışır?', ['if doğruysa', 'if yanlışsa', 'Her zaman', 'Program başında'], 1, 'else if koşulu yanlış olduğunda çalışır.'),
          soru('if-else kaç temel yol sunar?', ['1', '2', '3', '4'], 1, 'İki farklı durum için kullanılır.'),
          soru('Geçme notu 50 ise hangi koşul yazılır?', ['not < 50', 'not >= 50', 'not == 0', 'not != 50'], 1, '50 ve üzeri için >= 50 kullanılır.'),
          soru('else if koşul gerektirir mi?', ['Evet', 'Hayır', 'Sadece string', 'Sadece bool'], 0, 'else if yeni bir koşul kontrol eder.'),
          soru('if-else ne için kullanılır?', ['Karar verme', 'Dosya açma', 'Sınıf oluşturma', 'Metin birleştirme'], 0, 'Koşula göre farklı kodlar çalıştırır.')
        ],
      ),
        
      Konu(
        baslik: 'switch-case Yapısı',
        anlatim: '''
switch-case bir değişkenin değerine göre farklı işlemler yapar.

case: Kontrol edilecek değeri belirtir.
break: İlgili case bölümünü bitirir.
default: Hiçbir case eşleşmezse çalışır.
''',
        kod: '''
int gun = 2;

switch (gun)
{
    case 1:
        Console.WriteLine("Pazartesi");
        break;

    case 2:
        Console.WriteLine("Salı");
        break;

    default:
        Console.WriteLine("Geçersiz gün");
        break;
}
''',
        kodAciklamalari: [
          'switch: Kontrol edilecek değişkeni belirtir.',
          'case: Eşleşecek değeri belirtir.',
          'break: Case bölümünü sonlandırır.',
          'default: Eşleşme olmadığında çalışır.',
        ],
        alistirma: 'gun değişkeni 1 ise Pazartesi yazdıran case oluştur.',
        alistirmaCevabi: 'case 1: Console.WriteLine("Pazartesi"); break;',
        sorular: [
          soru('switch ne için kullanılır?', ['Çoklu seçim', 'Döngü', 'Dosya silme', 'Değişken tanımlama'], 0, 'switch farklı değerleri kontrol eder.'),
          soru('case neyi belirtir?', ['Koşul değerini', 'Sınıfı', 'Metodu', 'Döngüyü'], 0, 'case kontrol edilecek değeri belirtir.'),
          soru('break ne işe yarar?', ['Bölümü bitirir', 'Ekrana yazdırır', 'Değişken oluşturur', 'Sayı toplar'], 0, 'break ilgili case bölümünden çıkar.'),
          soru('default ne zaman çalışır?', ['Her zaman', 'Eşleşme olmadığında', 'İlk sırada', 'Döngü bitince'], 1, 'Hiçbir case eşleşmezse default çalışır.'),
          soru('switch parantezinde ne bulunur?', ['Kontrol edilecek ifade', 'Sadece metin', 'Sadece sayı 0', 'Kod bloğu'], 0, 'switch kontrol edilecek ifadeyi alır.')
        ],
      ),

      Konu(
        baslik: 'for Döngüsü',
        anlatim: '''
for döngüsü belirli sayıda tekrar yapmak için kullanılır.
Başlangıç değeri, koşul ve artış miktarı belirlenir.
''',
        kod: '''
for (int i = 1; i <= 5; i++)
{
    Console.WriteLine(i);
}
''',
        kodAciklamalari: [
          'int i = 1: Sayaç 1 değerinden başlar.',
          'i <= 5: Döngü 5 olana kadar devam eder.',
          'i++: Sayacı bir artırır.',
          'Console.WriteLine(i): Sayacı ekrana yazdırır.',
        ],
        alistirma: '1 ile 10 arasındaki sayıları yazdıran for döngüsü yaz.',
        alistirmaCevabi: 'for (int i = 1; i <= 10; i++) { Console.WriteLine(i); }',
        sorular: [
          soru('for ne için kullanılır?', ['Tekrarlama', 'Sınıf oluşturma', 'Dosya açma', 'Değişken silme'], 0, 'for belirli tekrarlar için kullanılır.'),
          soru('i++ ne yapar?', ['Bir artırır', 'Bir azaltır', 'Sıfırlar', 'Siler'], 0, 'i++ değeri bir artırır.'),
          soru('Döngü koşulu nerede yazılır?', ['Parantez içinde', 'Tırnak içinde', 'Yorum satırında', 'Süslü parantez dışında'], 0, 'for koşulları parantez içinde yazılır.'),
          soru('for döngüsünde sayaç hangisidir?', ['i', 'class', 'using', 'void'], 0, 'i genellikle sayaç değişkeni olarak kullanılır.'),
          soru('for döngüsü ne zaman biter?', ['Koşul yanlış olduğunda', 'Her zaman', 'Program açılınca', 'Değişken tanımlanınca'], 0, 'Koşul false olduğunda döngü sona erer.')
        ],
      ),

      Konu(
        baslik: 'while Döngüsü',
        anlatim: '''
while döngüsü koşul doğru olduğu sürece çalışır.
Koşul döngü başlamadan önce kontrol edilir.
''',
        kod: '''
int sayi = 1;

while (sayi <= 5)
{
    Console.WriteLine(sayi);
    sayi++;
}
''',
        kodAciklamalari: [
          'int sayi = 1: Sayaç oluşturur.',
          'while: Koşulu kontrol eder.',
          'sayi <= 5: Döngünün devam etme şartıdır.',
          'sayi++: Sayacı artırır.',
        ],
        alistirma: '1 ile 5 arasındaki sayıları while ile yazdır.',
        alistirmaCevabi: 'int i = 1; while (i <= 5) { Console.WriteLine(i); i++; }',
        sorular: [
          soru('while ne zaman çalışır?', ['Koşul doğruysa', 'Koşul yanlışsa', 'Sadece bir kez', 'Hiçbir zaman'], 0, 'while koşul doğru olduğu sürece çalışır.'),
          soru('while koşulu ne zaman kontrol edilir?', ['Başta', 'Sonda', 'Ortada', 'Hiçbir zaman'], 0, 'Koşul döngünün başında kontrol edilir.'),
          soru('Sayaç artırılmazsa ne olabilir?', ['Sonsuz döngü', 'Dosya açılır', 'Program silinir', 'Değişken değişmez'], 0, 'Koşul sürekli doğru kalırsa sonsuz döngü oluşabilir.'),
          soru('while hangi kelimeyle başlar?', ['while', 'for', 'if', 'switch'], 0, 'while döngü anahtar kelimesidir.'),
          soru('while (false) bloğu çalışır mı?', ['Evet', 'Hayır', 'Beş kez', 'Sonsuza kadar'], 1, 'Koşul false olduğu için çalışmaz.')
        ],
      ),

      Konu(
        baslik: 'do-while Döngüsü',
        anlatim: '''
do-while döngüsü önce kodları çalıştırır, sonra koşulu kontrol eder.
Bu nedenle en az bir kez çalışır.
''',
        kod: '''
int sayi = 1;

do
{
    Console.WriteLine(sayi);
    sayi++;
}
while (sayi <= 5);
''',
        kodAciklamalari: [
          'do: Döngü bloğunu başlatır.',
          'Console.WriteLine(): Sayıyı yazdırır.',
          'sayi++: Sayacı artırır.',
          'while: Döngü koşulunu kontrol eder.',
        ],
        alistirma: 'do-while ile Merhaba yazısını bir kez yazdır.',
        alistirmaCevabi: 'do { Console.WriteLine("Merhaba"); } while (false);',
        sorular: [
          soru('do-while en az kaç kez çalışır?', ['0', '1', '2', '5'], 1, 'Koşuldan önce çalıştığı için en az bir kez çalışır.'),
          soru('do-while koşulu ne zaman kontrol edilir?', ['Sonda', 'Başta', 'Ortada', 'Hiçbir zaman'], 0, 'Koşul döngü bloğundan sonra kontrol edilir.'),
          soru('do ne işe yarar?', ['Döngü bloğunu başlatır', 'Sayı siler', 'Sınıf oluşturur', 'Dosya açar'], 0, 'do döngünün çalışacak bölümünü başlatır.'),
          soru('while koşulundan sonra ne kullanılır?', [';', '{}', '[]', ','], 0, 'do-while yapısında koşuldan sonra noktalı virgül kullanılır.'),
          soru('do-while hangi durumda kullanışlıdır?', ['En az bir kez çalışması gereken işlemlerde', 'Sadece sınıflarda', 'Sadece metinlerde', 'Dosya silerken'], 0, 'İşlemin en az bir kez yapılması gerektiğinde kullanılır.')
        ],
      ),

      Konu(
        baslik: 'break ve continue',
        anlatim: '''
break döngüyü tamamen bitirir.
continue o anki tekrarı atlayıp sonraki tekrara geçer.
''',
        kod: '''
for (int i = 1; i <= 5; i++)
{
    if (i == 3)
        continue;

    if (i == 5)
        break;

    Console.WriteLine(i);
}
''',
        kodAciklamalari: [
          'continue: 3 değerini yazdırmadan sonraki tekrara geçer.',
          'break: 5 değerinde döngüyü bitirir.',
          'Console.WriteLine(): Uygun değerleri yazdırır.',
        ],
        alistirma: '10 değerine ulaşıldığında döngüyü bitiren break komutu yaz.',
        alistirmaCevabi: 'if (i == 10) { break; }',
        sorular: [
          soru('break ne yapar?', ['Döngüyü bitirir', 'Tekrarı atlar', 'Sayı artırır', 'Yazdırır'], 0, 'break döngüyü sonlandırır.'),
          soru('continue ne yapar?', ['Tekrarı atlar', 'Döngüyü tamamen bitirir', 'Programı siler', 'Değişken oluşturur'], 0, 'continue sonraki tekrara geçer.'),
          soru('Hangisi döngüyü tamamen bitirir?', ['continue', 'break', 'if', 'else'], 1, 'break döngüden çıkar.'),
          soru('continue hangi durumda kullanılır?', ['Bir tekrarı atlamak için', 'Sınıf oluşturmak için', 'Metin almak için', 'Dosya açmak için'], 0, 'continue mevcut tekrarı atlar.'),
          soru('break hangi yapılarda kullanılabilir?', ['Döngülerde ve switch içinde', 'Sadece string içinde', 'Sadece değişkende', 'Sadece yorumda'], 0, 'break döngü ve switch yapılarından çıkabilir.')
        ],
      ),

      Konu(
        baslik: 'Dizilere Giriş',
        anlatim: '''
Diziler aynı türden birden fazla veriyi tek değişken altında saklar.
Dizilerde indeksler 0'dan başlar.
''',
        kod: '''
int[] sayilar = {10, 20, 30, 40};

Console.WriteLine(sayilar[0]);
''',
        kodAciklamalari: [
          'int[]: Tam sayı dizisi tanımlar.',
          'sayilar: Dizinin adıdır.',
          '{10, 20, 30, 40}: Dizi elemanlarıdır.',
          'sayilar[0]: İlk elemana erişir.',
        ],
        alistirma: '3 elemanlı bir tam sayı dizisi oluştur.',
        alistirmaCevabi: 'int[] sayilar = {1, 2, 3};',
        sorular: [
          soru('Dizi hangi verileri saklar?', ['Aynı türden birden fazla veri', 'Sadece tek veri', 'Sadece resim', 'Sadece sınıf'], 0, 'Diziler aynı türden birden fazla eleman tutar.'),
          soru('Dizi indeksleri kaçtan başlar?', ['0', '1', '2', '10'], 0, 'C# dizilerinde indeks 0 ile başlar.'),
          soru('Tam sayı dizisi nasıl tanımlanır?', ['int[]', 'string', 'bool', 'double'], 0, 'int[] tam sayı dizisi tanımlar.'),
          soru('sayilar[0] neyi gösterir?', ['İlk elemanı', 'İkinci elemanı', 'Son elemanı', 'Dizi uzunluğunu'], 0, 'İndeks 0 ilk elemandır.'),
          soru('Dizi elemanları nasıl ayrılır?', ['Virgülle', 'Noktayla', 'İki noktayla', 'Tireyle'], 0, 'Dizi elemanları virgülle ayrılır.')
        ],
      ),

      Konu(
        baslik: 'Dizi Elemanlarına Erişim',
        anlatim: '''
Dizinin elemanlarına indeks numarasıyla ulaşılır.
Length özelliği dizinin eleman sayısını verir.
''',
        kod: '''
string[] isimler = {"Ali", "Ayşe", "Mehmet"};

Console.WriteLine(isimler[1]);
Console.WriteLine(isimler.Length);
''',
        kodAciklamalari: [
          'isimler[1]: İkinci elemanı verir.',
          'Length: Dizinin eleman sayısını verir.',
          'İndeksler sıfırdan başlar.',
        ],
        alistirma: 'sayilar dizisinin eleman sayısını ekrana yazdır.',
        alistirmaCevabi: 'Console.WriteLine(sayilar.Length);',
        sorular: [
          soru('Dizinin uzunluğu hangi özellik ile bulunur?', ['Length', 'CountText', 'Size', 'Total'], 0, 'Length eleman sayısını verir.'),
          soru('isimler[1] kaçıncı elemandır?', ['Birinci', 'İkinci', 'Üçüncü', 'Dördüncü'], 1, 'İndeks 1 ikinci elemandır.'),
          soru('Dizi indeksleri nereden başlar?', ['0', '1', '2', '3'], 0, 'İlk indeks 0 değeridir.'),
          soru('isimler[2] hangi elemana erişir?', ['Birinci', 'İkinci', 'Üçüncü', 'Dördüncü'], 2, 'İndeks 2 üçüncü elemandır.'),
          soru('Length neyi döndürür?', ['Eleman sayısını', 'İlk elemanı', 'Son elemanı', 'Dizi türünü'], 0, 'Length dizinin uzunluğunu verir.')
        ],
      ),

      Konu(
        baslik: 'foreach Döngüsü',
        anlatim: '''
foreach diziler ve koleksiyonlar üzerinde elemanları sırayla dolaşmak için kullanılır.
Sayaç tanımlamaya gerek kalmaz.
''',
        kod: '''
string[] meyveler = {"Elma", "Armut", "Muz"};

foreach (string meyve in meyveler)
{
    Console.WriteLine(meyve);
}
''',
        kodAciklamalari: [
          'foreach: Elemanları sırayla dolaşır.',
          'string meyve: Her elemanı geçici olarak tutar.',
          'in meyveler: Hangi dizi üzerinde dolaşılacağını belirtir.',
          'Console.WriteLine(): Elemanı yazdırır.',
        ],
        alistirma: 'sayilar dizisindeki tüm elemanları foreach ile yazdır.',
        alistirmaCevabi: 'foreach (int sayi in sayilar) { Console.WriteLine(sayi); }',
        sorular: [
          soru('foreach ne için kullanılır?', ['Elemanları dolaşmak', 'Sınıf silmek', 'Dosya açmak', 'Sayı toplamak'], 0, 'foreach koleksiyon elemanlarını sırayla dolaşır.'),
          soru('foreach içinde in neyi belirtir?', ['Üzerinde dolaşılan koleksiyonu', 'Sınıf adını', 'Metot türünü', 'Dosya yolunu'], 0, 'in koleksiyonun adını belirtir.'),
          soru('foreach kullanırken sayaç zorunlu mudur?', ['Evet', 'Hayır', 'Sadece int için', 'Sadece string için'], 1, 'foreach sayaç tanımlamayı gerektirmez.'),
          soru('foreach hangi yapılarda kullanılabilir?', ['Dizi ve koleksiyonlarda', 'Sadece if içinde', 'Sadece sınıf adında', 'Sadece yorumlarda'], 0, 'foreach koleksiyonları dolaşmak için kullanılır.'),
          soru('foreach her tekrarda ne alır?', ['Bir eleman', 'Tüm programı', 'Bir sınıf', 'Bir dosya'], 0, 'Her tekrarda sıradaki elemanı alır.')
        ],
      ),

      Konu(
        baslik: 'Çok Boyutlu Diziler',
        anlatim: '''
Çok boyutlu diziler satır ve sütun şeklinde veri saklar.
İki boyutlu diziler tablo gibi düşünülebilir.
''',
        kod: '''
int[,] tablo = {
    {1, 2, 3},
    {4, 5, 6}
};

Console.WriteLine(tablo[1, 2]);
''',
        kodAciklamalari: [
          'int[,]: İki boyutlu tam sayı dizisi tanımlar.',
          'tablo[1, 2]: İkinci satırın üçüncü elemanına erişir.',
          'İndeksler sıfırdan başlar.',
        ],
        alistirma: '2 satır ve 2 sütunlu bir tam sayı dizisi oluştur.',
        alistirmaCevabi: 'int[,] tablo = { {1, 2}, {3, 4} };',
        sorular: [
          soru('int[,] ne tanımlar?', ['İki boyutlu dizi', 'Metin', 'Tek sayı', 'Mantıksal değer'], 0, 'int[,] iki boyutlu dizi tanımlar.'),
          soru('İki boyutlu dizi neye benzer?', ['Tabloya', 'Tek satır metne', 'Resme', 'Metoda'], 0, 'Satır ve sütunlardan oluşur.'),
          soru('tablo[0,0] hangi elemana erişir?', ['İlk satır ilk sütun', 'İkinci satır', 'Son eleman', 'Dizi uzunluğu'], 0, 'Her iki indeks de 0 olduğu için ilk elemana erişir.'),
          soru('Çok boyutlu diziler ne saklar?', ['Satır ve sütun verilerini', 'Sadece metin', 'Sadece sınıf', 'Sadece metot'], 0, 'Verileri birden fazla boyutta saklar.'),
          soru('İki boyutlu dizide kaç indeks kullanılır?', ['1', '2', '3', '4'], 1, 'Satır ve sütun için iki indeks kullanılır.')
        ],
      ),

      Konu(
        baslik: 'Metotlara Giriş',
        anlatim: '''
Metotlar belirli bir işlemi gerçekleştiren kod bloklarıdır.
Kod tekrarını azaltır ve programı düzenli hale getirir.
''',
        kod: '''
static void SelamVer()
{
    Console.WriteLine("Merhaba");
}

SelamVer();
''',
        kodAciklamalari: [
          'static: Metodun sınıf üzerinden kullanılmasını sağlar.',
          'void: Metodun değer döndürmediğini belirtir.',
          'SelamVer(): Metodun adıdır.',
          'SelamVer(): Metodu çağırır.',
        ],
        alistirma: 'Merhaba yazdıran Yazdir isimli bir metot oluştur.',
        alistirmaCevabi: 'static void Yazdir() { Console.WriteLine("Merhaba"); }',
        sorular: [
          soru('Metotlar ne işe yarar?', ['Kodları düzenler ve tekrar kullanımını sağlar', 'Bilgisayarı kapatır', 'Dosya siler', 'Renk değiştirir'], 0, 'Metotlar kod tekrarını azaltır.'),
          soru('void ne anlama gelir?', ['Değer döndürmez', 'Tam sayı döndürür', 'Metin döndürür', 'Dizi oluşturur'], 0, 'void değer döndürmeyen metotlarda kullanılır.'),
          soru('Metot nasıl çağrılır?', ['Adı ve paranteziyle', 'Sadece noktalı virgülle', 'Tırnakla', 'Köşeli parantezle'], 0, 'Metot adı ve parantezi yazılarak çağrılır.'),
          soru('Metotların amacı nedir?', ['Kodları parçalara ayırmak', 'Sadece sayı saklamak', 'Ekranı kapatmak', 'Dosya uzantısı değiştirmek'], 0, 'Metotlar programı daha düzenli hale getirir.'),
          soru('Metot tanımında hangi kelime değer döndürülmediğini belirtir?', ['void', 'int', 'string', 'bool'], 0, 'void değer döndürülmediğini belirtir.')
        ],
      ),

      Konu(
        baslik: 'Parametreli Metotlar',
        anlatim: '''
Parametreli metotlar dışarıdan değer alabilir.
Parametreler metot parantezi içinde tanımlanır.
''',
        kod: '''
static void SelamVer(string isim)
{
    Console.WriteLine("Merhaba " + isim);
}

SelamVer("Ayşe");
''',
        kodAciklamalari: [
          'string isim: Metoda metin parametresi ekler.',
          'SelamVer("Ayşe"): Metodu Ayşe değeriyle çağırır.',
          'isim: Gönderilen değeri tutar.',
        ],
        alistirma: 'İsim parametresi alan ve ismi yazdıran metot oluştur.',
        alistirmaCevabi: 'static void Yazdir(string isim) { Console.WriteLine(isim); }',
        sorular: [
          soru('Parametre nedir?', ['Metoda gönderilen bilgi', 'Döngü', 'Sınıf adı', 'Dosya türü'], 0, 'Parametre metot tarafından alınan bilgidir.'),
          soru('Parametre nerede tanımlanır?', ['Metot parantezinde', 'Yorum satırında', 'Dosya sonunda', 'Tırnak içinde'], 0, 'Parametreler metot parantezinde tanımlanır.'),
          soru('string isim ne tanımlar?', ['Metin parametresi', 'Tam sayı', 'Döngü', 'Sınıf'], 0, 'string isim metin türünde parametredir.'),
          soru('SelamVer("Ali") ne yapar?', ['Metodu Ali değeriyle çağırır', 'Sınıf siler', 'Döngü başlatır', 'Dosya açar'], 0, 'Ali değeri metoda gönderilir.'),
          soru('Parametreli metotların avantajı nedir?', ['Farklı verilerle çalışabilmek', 'Programı kapatmak', 'Değişken silmek', 'Ekranı temizlemek'], 0, 'Aynı metot farklı değerlerle kullanılabilir.')
        ],
      ),

      Konu(
        baslik: 'Değer Döndüren Metotlar',
        anlatim: '''
Değer döndüren metotlar return komutuyla sonuç verir.
Metot tanımında dönüş türü belirtilir.
''',
        kod: '''
static int Topla(int a, int b)
{
    return a + b;
}

int sonuc = Topla(5, 3);
Console.WriteLine(sonuc);
''',
        kodAciklamalari: [
          'int: Metodun tam sayı döndürdüğünü belirtir.',
          'return: Sonucu geri gönderir.',
          'Topla(5, 3): Metodu iki değerle çağırır.',
          'sonuc: Dönen değeri saklar.',
        ],
        alistirma: 'İki sayıyı çarpıp sonucu döndüren metot yaz.',
        alistirmaCevabi: 'static int Carp(int a, int b) { return a * b; }',
        sorular: [
          soru('return ne işe yarar?', ['Değer döndürür', 'Döngü başlatır', 'Sınıf siler', 'Metin okur'], 0, 'return metottan değer döndürür.'),
          soru('int Topla neyi belirtir?', ['Tam sayı döndürür', 'Metin döndürür', 'Değer döndürmez', 'Dizi oluşturur'], 0, 'int dönüş türünü belirtir.'),
          soru('void ile int arasındaki fark nedir?', ['int değer döndürür, void döndürmez', 'İkisi aynıdır', 'void sayı saklar', 'int metin saklar'], 0, 'int sonuç döndürürken void döndürmez.'),
          soru('Topla(5,3) sonucu kaçtır?', ['5', '8', '15', '2'], 1, '5 + 3 işleminin sonucu 8 olur.'),
          soru('Dönen değer nereye atanabilir?', ['Bir değişkene', 'Sadece yoruma', 'Sadece sınıfa', 'Hiçbir yere'], 0, 'Dönen sonuç bir değişkende saklanabilir.')
        ],
      ),

      Konu(
        baslik: 'Metotlarda Aşırı Yükleme',
        anlatim: '''
Metot aşırı yükleme (overloading), aynı isimde farklı parametre listelerine sahip metotlar oluşturmaktır.

Parametre sayısı veya türü farklı olabilir.
''',
        kod: '''
static int Topla(int a, int b)
{
    return a + b;
}

static int Topla(int a, int b, int c)
{
    return a + b + c;
}
''',
        kodAciklamalari: [
          'İki metot da Topla adını kullanır.',
          'İlk metot iki parametre alır.',
          'İkinci metot üç parametre alır.',
          'C# uygun metodu parametrelere göre seçer.',
        ],
        alistirma: 'Aynı isimde biri iki, diğeri üç sayı alan iki metot oluştur.',
        alistirmaCevabi: 'static int Topla(int a, int b) { return a + b; } static int Topla(int a, int b, int c) { return a + b + c; }',
        sorular: [
          soru('Overloading ne anlama gelir?', ['Metot aşırı yükleme', 'Döngü', 'Dizi', 'Değişken'], 0, 'Overloading aynı isimli farklı parametreli metotlardır.'),
          soru('Aşırı yüklemede metot isimleri nasıl olmalıdır?', ['Aynı', 'Her zaman farklı', 'Boş', 'Sayı olmalı'], 0, 'Metot adları aynı olabilir.'),
          soru('Metotlar hangi açıdan farklı olabilir?', ['Parametre sayısı veya türü', 'Sadece rengi', 'Dosya adı', 'Ekran boyutu'], 0, 'Parametre listeleri farklı olmalıdır.'),
          soru('İki Topla metodu oluşturulabilir mi?', ['Evet', 'Hayır', 'Sadece void ise', 'Sadece string ise'], 0, 'Farklı parametre listeleriyle oluşturulabilir.'),
          soru('C# hangi metodu seçeceğini neye göre belirler?', ['Parametrelere', 'Renge', 'Dosya adına', 'Yorumlara'], 0, 'Gönderilen argümanlara uygun metot seçilir.')
        ],
      ),

      Konu(
        baslik: 'Yerel ve Global Değişkenler',
        anlatim: '''
Yerel değişkenler bir metot veya blok içinde tanımlanır.
Sınıf seviyesinde tanımlanan değişkenlere alan (field) denir.
''',
        kod: '''
class Program
{
    static int toplam = 10;

    static void Main()
    {
        int sayi = 5;
        Console.WriteLine(toplam + sayi);
    }
}
''',
        kodAciklamalari: [
          'toplam: Sınıf seviyesinde tanımlanan alandır.',
          'sayi: Main metodu içinde tanımlanan yerel değişkendir.',
          'toplam + sayi: İki değeri toplar.',
        ],
        alistirma: 'Bir metot içinde 10 değerini tutan yerel değişken oluştur.',
        alistirmaCevabi: 'int sayi = 10;',
        sorular: [
          soru('Yerel değişken nerede tanımlanır?', ['Metot veya blok içinde', 'Sadece sınıf dışında', 'HTML içinde', 'Dosya adında'], 0, 'Yerel değişken bir blok veya metot içinde tanımlanır.'),
          soru('Sınıf seviyesinde tanımlanan değişkene ne denir?', ['Alan (field)', 'Döngü', 'Parametre', 'Operatör'], 0, 'Sınıf seviyesindeki değişken alan olarak adlandırılır.'),
          soru('Yerel değişkenin erişim alanı nasıldır?', ['Tanımlandığı blokla sınırlıdır', 'Her yerden erişilir', 'Sadece başka bilgisayardan', 'Hiçbir yerden'], 0, 'Yerel değişken tanımlandığı kapsamda kullanılabilir.'),
          soru('int sayi = 5; nerede tanımlanmışsa yerel olabilir?', ['Bir metodun içinde', 'Sınıfın adında', 'Dosya uzantısında', 'Yorum satırında'], 0, 'Metot içindeki değişken yereldir.'),
          soru('Alanlar nerede tanımlanır?', ['Sınıf gövdesinde', 'Sadece döngüde', 'Tırnak içinde', 'Metot çağrısında'], 0, 'Alanlar sınıf gövdesinde tanımlanır.')
        ],
      ),

      Konu(
        baslik: 'Sınıflara Giriş',
        anlatim: '''
Sınıflar nesne oluşturmak için kullanılan şablonlardır.
İçlerinde alanlar, özellikler ve metotlar bulunabilir.
''',
        kod: '''
class Araba
{
    public string Marka;

    public void Calistir()
    {
        Console.WriteLine("Araba çalıştı");
    }
}
''',
        kodAciklamalari: [
          'class: Yeni sınıf tanımlar.',
          'Araba: Sınıfın adıdır.',
          'Marka: Sınıfın alanıdır.',
          'Calistir(): Sınıfın metodudur.',
        ],
        alistirma: 'Ogrenci isimli boş bir sınıf oluştur.',
        alistirmaCevabi: 'class Ogrenci { }',
        sorular: [
          soru('class ne için kullanılır?', ['Sınıf oluşturmak', 'Sayı toplamak', 'Ekranı temizlemek', 'Döngü başlatmak'], 0, 'class sınıf tanımlar.'),
          soru('Sınıf neyin şablonudur?', ['Nesnenin', 'Dosyanın', 'Döngünün', 'Operatörün'], 0, 'Sınıflar nesneler için şablondur.'),
          soru('Sınıf içinde neler bulunabilir?', ['Alan ve metotlar', 'Sadece sayılar', 'Sadece yorumlar', 'Sadece dosyalar'], 0, 'Sınıflar veri ve davranışları bir arada tutabilir.'),
          soru('Araba bir sınıf adı olabilir mi?', ['Evet', 'Hayır', 'Sadece sayıysa', 'Sadece küçük harfse'], 0, 'Araba geçerli bir sınıf adıdır.'),
          soru('Sınıf tanımlamak için hangi kelime kullanılır?', ['class', 'void', 'return', 'break'], 0, 'class anahtar kelimesi kullanılır.')
        ],
      ),

      Konu(
        baslik: 'Nesne Oluşturma',
        anlatim: '''
Nesne, bir sınıftan oluşturulan örnektir.
new anahtar kelimesiyle nesne oluşturulur.
''',
        kod: '''
class Araba
{
    public string Marka;
}

Araba araba1 = new Araba();
araba1.Marka = "Toyota";

Console.WriteLine(araba1.Marka);
''',
        kodAciklamalari: [
          'new: Yeni nesne oluşturur.',
          'Araba araba1: Nesne değişkenini tanımlar.',
          'araba1.Marka: Nesnenin alanına erişir.',
          'Toyota: Marka değeridir.',
        ],
        alistirma: 'Ogrenci sınıfından ogrenci1 isimli nesne oluştur.',
        alistirmaCevabi: 'Ogrenci ogrenci1 = new Ogrenci();',
        sorular: [
          soru('Nesne oluşturmak için hangi kelime kullanılır?', ['new', 'class', 'void', 'return'], 0, 'new yeni nesne oluşturur.'),
          soru('Nesne nedir?', ['Sınıfın örneği', 'Döngü', 'Operatör', 'Dosya uzantısı'], 0, 'Nesne bir sınıftan oluşturulur.'),
          soru('Araba araba1 = new Araba(); ne yapar?', ['Araba nesnesi oluşturur', 'Döngü başlatır', 'Dosya siler', 'Sayı toplar'], 0, 'Araba sınıfından yeni nesne oluşturur.'),
          soru('Nesnenin alanına nasıl erişilir?', ['Nokta operatörüyle', 'Virgülle', 'Tırnakla', 'Yüzdeyle'], 0, 'Nokta operatörü üyelere erişmek için kullanılır.'),
          soru('Bir sınıftan birden fazla nesne oluşturulabilir mi?', ['Evet', 'Hayır', 'Sadece bir kez', 'Sadece static ise'], 0, 'Aynı sınıftan birçok nesne oluşturulabilir.')
        ],
      ),

      Konu(
        baslik: 'Yapıcı Metotlar (Constructor)',
        anlatim: '''
Yapıcı metotlar nesne oluşturulurken otomatik çalışır.
Sınıfla aynı isme sahiptir ve dönüş türü yazılmaz.
''',
        kod: '''
class Ogrenci
{
    public string Ad;

    public Ogrenci(string ad)
    {
        Ad = ad;
    }
}

Ogrenci ogrenci1 = new Ogrenci("Ayşe");
''',
        kodAciklamalari: [
          'Ogrenci: Yapıcı metodun adı sınıfla aynıdır.',
          'string ad: Yapıcı metoda gönderilen parametredir.',
          'Ad = ad: Gelen değeri alana atar.',
          'new Ogrenci("Ayşe"): Yapıcı metodu çalıştırır.',
        ],
        alistirma: 'Araba sınıfına parametresiz bir yapıcı metot ekle.',
        alistirmaCevabi: 'public Araba() { }',
        sorular: [
          soru('Constructor ne zaman çalışır?', ['Nesne oluşturulurken', 'Döngü biterken', 'Dosya silinirken', 'Program kapatılırken'], 0, 'Yapıcı metot nesne oluşturulurken çağrılır.'),
          soru('Constructor adı neyle aynı olmalıdır?', ['Sınıf adıyla', 'Değişken adıyla', 'Dosya uzantısıyla', 'Metot türüyle'], 0, 'Constructor sınıfla aynı adı taşır.'),
          soru('Constructor dönüş türü alır mı?', ['Hayır', 'Evet, int', 'Evet, void', 'Evet, string'], 0, 'Yapıcı metotlarda dönüş türü yazılmaz.'),
          soru('new Ogrenci("Ayşe") ne yapar?', ['Nesne oluşturur ve yapıcı metodu çağırır', 'Dizi siler', 'Sadece yazdırır', 'Döngü başlatır'], 0, 'new nesne oluşturur ve constructor çalışır.'),
          soru('Constructor hangi amaçla kullanılır?', ['Başlangıç değerlerini ayarlamak', 'Programı silmek', 'Ekranı boyamak', 'Döngüyü durdurmak'], 0, 'Nesne ilk oluşturulurken başlangıç ayarları yapılabilir.')
        ],
      ),

      Konu(
        baslik: 'Encapsulation (Kapsülleme)',
        anlatim: '''
Kapsülleme, sınıf içindeki verileri kontrollü şekilde erişilebilir hale getirmektir.

private dışarıdan doğrudan erişimi engeller.
public dışarıdan erişime izin verir.
''',
        kod: '''
class Ogrenci
{
    private int yas;

    public void YasAyarla(int deger)
    {
        if (deger > 0)
        {
            yas = deger;
        }
    }

    public int YasGetir()
    {
        return yas;
    }
}
''',
        kodAciklamalari: [
          'private: Değişkene sınıf dışından doğrudan erişimi engeller.',
          'YasAyarla(): Yaş değerini kontrol ederek atar.',
          'if: Gelen değerin pozitif olup olmadığını kontrol eder.',
          'YasGetir(): Yaş değerini döndürür.',
        ],
        alistirma: 'private erişim belirleyicisiyle puan isimli tam sayı değişkeni oluştur.',
        alistirmaCevabi: 'private int puan;',
        sorular: [
          soru('Kapsülleme ne sağlar?', ['Kontrollü erişim', 'Döngü oluşturma', 'Dosya silme', 'Ekran temizleme'], 0, 'Kapsülleme verilere kontrollü erişim sağlar.'),
          soru('private ne işe yarar?', ['Sınıf dışından doğrudan erişimi sınırlar', 'Herkese açar', 'Döngü başlatır', 'Metin yazdırır'], 0, 'private erişimi sınırlar.'),
          soru('public ne anlama gelir?', ['Genel erişim', 'Gizli erişim', 'Sadece sayı', 'Döngü'], 0, 'public üyeye dışarıdan erişilebilir.'),
          soru('YasGetir() ne yapar?', ['Yaş değerini döndürür', 'Yaşı siler', 'Sınıf oluşturur', 'Döngü başlatır'], 0, 'Metot yaş değerini geri verir.'),
          soru('Kapsülleme hangi programlama yaklaşımının parçasıdır?', ['Nesne yönelimli programlama', 'İşaretleme', 'Sorgulama', 'Tasarım'], 0, 'Kapsülleme nesne yönelimli programlamanın temel ilkelerindendir.')
        ],
      ),

      Konu(
        baslik: 'Property (Özellikler)',
        anlatim: '''
Property, sınıf içindeki verilere kontrollü erişim sağlar.

get değeri okumak için,
set değeri değiştirmek için kullanılır.
''',
        kod: '''
class Ogrenci
{
    public string Ad { get; set; }
}

Ogrenci ogrenci = new Ogrenci();
ogrenci.Ad = "Ayşe";

Console.WriteLine(ogrenci.Ad);
''',
        kodAciklamalari: [
          'public string Ad: Ad isimli özellik oluşturur.',
          'get: Özelliğin okunmasını sağlar.',
          'set: Özelliğe değer atanmasını sağlar.',
          'ogrenci.Ad: Özelliğe erişir.',
        ],
        alistirma: 'Araba sınıfına Marka isimli string property ekle.',
        alistirmaCevabi: 'public string Marka { get; set; }',
        sorular: [
          soru('get ne işe yarar?', ['Değer okumak', 'Değer silmek', 'Döngü kurmak', 'Sınıf oluşturmak'], 0, 'get özelliğin değerini okumayı sağlar.'),
          soru('set ne işe yarar?', ['Değer atamak', 'Değer yazdırmak', 'Döngüyü bitirmek', 'Dosya açmak'], 0, 'set özelliğe değer atanmasını sağlar.'),
          soru('Property nedir?', ['Sınıf özelliği', 'Döngü', 'Dosya', 'Operatör'], 0, 'Property sınıfın verilerine erişim sağlar.'),
          soru('public string Ad ne tanımlar?', ['Metin türünde özellik', 'Tam sayı döngüsü', 'Dosya', 'Sınıf metodu'], 0, 'string türünde Ad isimli özellik tanımlar.'),
          soru('Ad { get; set; } ne sağlar?', ['Okuma ve yazma', 'Sadece silme', 'Sadece döngü', 'Programı kapatma'], 0, 'get ve set okuma ve yazma imkanı verir.')
        ],
      ),

      Konu(
        baslik: 'Kalıtım (Inheritance)',
        anlatim: '''
Kalıtım, bir sınıfın başka bir sınıfın özelliklerini ve metotlarını kullanabilmesini sağlar.

Türetilen sınıf iki nokta üst üste ile temel sınıfı belirtir.
''',
        kod: '''
class Hayvan
{
    public void SesCikar()
    {
        Console.WriteLine("Ses çıkarıyor");
    }
}

class Kedi : Hayvan
{
}
''',
        kodAciklamalari: [
          'Hayvan: Temel sınıftır.',
          'Kedi: Türetilmiş sınıftır.',
          ': Hayvan: Kedi sınıfının Hayvan sınıfından kalıtım aldığını gösterir.',
          'SesCikar(): Kedi nesnesi tarafından da kullanılabilir.',
        ],
        alistirma: 'Tasiti temel sınıfından kalıtım alan Araba sınıfı tanımla.',
        alistirmaCevabi: 'class Araba : Tasit { }',
        sorular: [
          soru('Kalıtım ne sağlar?', ['Sınıflar arasında özellik paylaşımı', 'Ekran temizleme', 'Dosya silme', 'Sayı toplama'], 0, 'Kalıtım sınıflar arasında özellik ve metot paylaşımı sağlar.'),
          soru('Temel sınıfa ne denir?', ['Base class', 'Loop', 'Property', 'Array'], 0, 'Kalıtım alınan sınıf temel sınıftır.'),
          soru('Kalıtım hangi işaretle belirtilir?', [':', ';', '%', '#'], 0, 'İki nokta üst üste kullanılır.'),
          soru('Kedi : Hayvan ne anlama gelir?', ['Kedi Hayvan sınıfından kalıtım alır', 'Hayvan Kedi olur', 'İki değişken toplanır', 'Döngü başlar'], 0, 'Kedi türetilmiş sınıftır.'),
          soru('Kalıtım hangi programlama yaklaşımında kullanılır?', ['Nesne yönelimli', 'Sadece sorgulama', 'Sadece işaretleme', 'Sadece tasarım'], 0, 'Kalıtım nesne yönelimli programlamanın temel özelliklerindendir.')
        ],
      ),

      Konu(
        baslik: 'Çok Biçimlilik (Polymorphism)',
        anlatim: '''
Polymorphism, farklı sınıfların aynı metot çağrısına farklı davranışlar vermesidir.

virtual temel sınıfta,
override türetilmiş sınıfta kullanılır.
''',
        kod: '''
class Hayvan
{
    public virtual void SesCikar()
    {
        Console.WriteLine("Hayvan sesi");
    }
}

class Kedi : Hayvan
{
    public override void SesCikar()
    {
        Console.WriteLine("Miyav");
    }
}
''',
        kodAciklamalari: [
          'virtual: Metodun türetilmiş sınıfta değiştirilebilmesini sağlar.',
          'override: Temel sınıftaki metodu yeniden tanımlar.',
          'Kedi: Hayvan sınıfından kalıtım alır.',
          'SesCikar(): Kedi için farklı davranış gösterir.',
        ],
        alistirma: 'virtual bir metodu override eden örnek metot oluştur.',
        alistirmaCevabi: 'public override void SesCikar() { Console.WriteLine("Merhaba"); }',
        sorular: [
          soru('Polymorphism ne anlama gelir?', ['Çok biçimlilik', 'Kapsülleme', 'Dizi', 'Döngü'], 0, 'Polymorphism çok biçimlilik anlamına gelir.'),
          soru('virtual ne için kullanılır?', ['Metodun yeniden yazılabilmesine izin vermek', 'Dosya silmek', 'Döngü başlatmak', 'Sayı toplamak'], 0, 'virtual metodu override edilebilir yapar.'),
          soru('override ne işe yarar?', ['Metodu yeniden tanımlar', 'Sınıfı siler', 'Değişken oluşturur', 'Dosya açar'], 0, 'override temel sınıftaki metodu yeniden tanımlar.'),
          soru('Polymorphism hangi yaklaşımın özelliğidir?', ['Nesne yönelimli programlama', 'İşaretleme', 'Sorgulama', 'Tasarım'], 0, 'Çok biçimlilik nesne yönelimli programlamada kullanılır.'),
          soru('Aynı metot farklı sınıflarda farklı davranabilir mi?', ['Evet', 'Hayır', 'Sadece int ise', 'Sadece void ise'], 0, 'Çok biçimlilik farklı davranışlara izin verir.')
        ],
      ),

      Konu(
        baslik: 'Soyut Sınıflar (Abstract)',
        anlatim: '''
Abstract sınıflar doğrudan nesne oluşturmak için kullanılmaz.
Diğer sınıflara temel oluştururlar.
Abstract metotlar türetilmiş sınıflarda uygulanır.
''',
        kod: '''
abstract class Sekil
{
    public abstract double AlanHesapla();
}

class Kare : Sekil
{
    public double Kenar { get; set; }

    public override double AlanHesapla()
    {
        return Kenar * Kenar;
    }
}
''',
        kodAciklamalari: [
          'abstract class: Soyut sınıf tanımlar.',
          'abstract double: Uygulaması türetilmiş sınıfa bırakılan metottur.',
          'override: Soyut metodu uygular.',
          'Kenar * Kenar: Karenin alanını hesaplar.',
        ],
        alistirma: 'Sekil isimli soyut sınıf oluştur.',
        alistirmaCevabi: 'abstract class Sekil { }',
        sorular: [
          soru('abstract ne anlama gelir?', ['Soyut', 'Genel', 'Gizli', 'Döngü'], 0, 'abstract soyut yapıları tanımlar.'),
          soru('Abstract sınıftan doğrudan nesne oluşturulur mu?', ['Hayır', 'Evet', 'Her zaman', 'Sadece string ile'], 0, 'Soyut sınıflar doğrudan örneklenemez.'),
          soru('Abstract metot nerede uygulanır?', ['Türetilmiş sınıfta', 'Yorum satırında', 'Dosya adında', 'Döngü dışında'], 0, 'Türetilmiş sınıf abstract metodu uygular.'),
          soru('Kare : Sekil ne ifade eder?', ['Kare, Sekil sınıfından kalıtım alır', 'Sekil, Kare olur', 'İki sayı toplanır', 'Metot çağrılır'], 0, 'Kare, Sekil sınıfından türetilmiştir.'),
          soru('Soyut sınıflar ne amaçla kullanılır?', ['Ortak temel oluşturmak', 'Dosya silmek', 'Ekranı temizlemek', 'Sayı saklamak'], 0, 'Ortak özellik ve davranışları tanımlamak için kullanılır.')
        ],
      ),

      Konu(
        baslik: 'Interface (Arayüz)',
        anlatim: '''
Interface, sınıfların uygulaması gereken üyeleri tanımlar.
Bir sınıf birden fazla interface uygulayabilir.
''',
        kod: '''
interface IYazdir
{
    void Yazdir();
}

class Rapor : IYazdir
{
    public void Yazdir()
    {
        Console.WriteLine("Rapor yazdırıldı");
    }
}
''',
        kodAciklamalari: [
          'interface: Arayüz tanımlar.',
          'IYazdir: Arayüzün adıdır.',
          'Rapor : IYazdir: Rapor sınıfı arayüzü uygular.',
          'Yazdir(): Arayüzde tanımlanan metodu uygular.',
        ],
        alistirma: 'IKaydet isimli boş bir interface tanımla.',
        alistirmaCevabi: 'interface IKaydet { }',
        sorular: [
          soru('Interface ne anlama gelir?', ['Arayüz', 'Dizi', 'Döngü', 'Değişken'], 0, 'Interface arayüz anlamına gelir.'),
          soru('Interface hangi amaçla kullanılır?', ['Uygulanması gereken üyeleri tanımlamak', 'Dosya silmek', 'Sayı toplamak', 'Ekranı boyamak'], 0, 'Arayüz sınıflara bir sözleşme sunar.'),
          soru('Bir sınıf birden fazla interface uygulayabilir mi?', ['Evet', 'Hayır', 'Sadece bir kez', 'Sadece abstract ise'], 0, 'C# bir sınıfın birden fazla arayüz uygulamasına izin verir.'),
          soru('interface anahtar kelimesi ne yapar?', ['Arayüz oluşturur', 'Döngü oluşturur', 'Değişken siler', 'Programı kapatır'], 0, 'interface arayüz tanımlar.'),
          soru('Rapor : IYazdir ne ifade eder?', ['Rapor arayüzü uygular', 'Rapor silinir', 'Döngü başlar', 'Dosya açılır'], 0, 'İki nokta üst üste arayüz uygulandığını gösterir.')
        ],
      ),

      Konu(
        baslik: 'Static Üyeler',
        anlatim: '''
static üyeler sınıfın kendisine aittir.
Nesne oluşturmadan sınıf adı üzerinden kullanılabilir.
''',
        kod: '''
class Matematik
{
    public static int Topla(int a, int b)
    {
        return a + b;
    }
}

int sonuc = Matematik.Topla(4, 6);
''',
        kodAciklamalari: [
          'static: Üyenin sınıfa ait olduğunu belirtir.',
          'Matematik.Topla(): Sınıf adı üzerinden metodu çağırır.',
          'return: Toplamı geri döndürür.',
        ],
        alistirma: 'Merhaba yazdıran static bir metot tanımla.',
        alistirmaCevabi: 'public static void Merhaba() { Console.WriteLine("Merhaba"); }',
        sorular: [
          soru('static ne anlama gelir?', ['Sınıfa ait', 'Sadece nesneye ait', 'Gizli', 'Soyut'], 0, 'static üyeler sınıfa aittir.'),
          soru('Static metoda nasıl erişilir?', ['Sınıf adıyla', 'Sadece nesne adıyla', 'Dosya adıyla', 'Yorumla'], 0, 'Static metot sınıf adı üzerinden çağrılabilir.'),
          soru('Static metot için nesne oluşturmak gerekir mi?', ['Hayır', 'Evet', 'Her zaman', 'Sadece string için'], 0, 'Static üyeler nesne oluşturmadan kullanılabilir.'),
          soru('Matematik.Topla(4,6) ne yapar?', ['Toplama metodunu çağırır', 'Sınıf siler', 'Döngü başlatır', 'Dosya açar'], 0, 'Sınıf üzerinden static metot çağrılır.'),
          soru('static hangi üyelere eklenebilir?', ['Alan ve metotlara', 'Sadece yorumlara', 'Sadece dosyalara', 'Sadece operatörlere'], 0, 'Static alanlar ve metotlar tanımlanabilir.')
        ],
      ),

      Konu(
        baslik: 'Enum (Sabit Değerler)',
        anlatim: '''
enum, isimlendirilmiş sabit değerler oluşturmak için kullanılır.
Özellikle seçenekleri anlamlı isimlerle ifade etmeyi sağlar.
''',
        kod: '''
enum Renk
{
    Kirmizi,
    Mavi,
    Yesil
}

Renk secim = Renk.Mavi;
Console.WriteLine(secim);
''',
        kodAciklamalari: [
          'enum: Sabit değer kümesi tanımlar.',
          'Renk: Enum adıdır.',
          'Kirmizi, Mavi, Yesil: Enum üyeleridir.',
          'Renk.Mavi: Mavi değerini seçer.',
        ],
        alistirma: 'Pazartesi, Sali ve Carsamba değerlerini içeren Gunler enumu oluştur.',
        alistirmaCevabi: 'enum Gunler { Pazartesi, Sali, Carsamba }',
        sorular: [
          soru('enum ne için kullanılır?', ['Sabit değerler tanımlamak', 'Döngü kurmak', 'Dosya silmek', 'Metin okumak'], 0, 'enum isimlendirilmiş sabit değerler tanımlar.'),
          soru('Enum üyeleri varsayılan olarak hangi türün değerlerini alır?', ['int', 'string', 'bool', 'double'], 0, 'Enum üyelerinin varsayılan temel türü int değeridir.'),
          soru('Renk.Mavi neyi ifade eder?', ['Enum içindeki Mavi değerini', 'Yeni sınıfı', 'Döngüyü', 'Dosyayı'], 0, 'Renk enumunun Mavi üyesini seçer.'),
          soru('enum anahtar kelimesi ne yapar?', ['Enum tanımlar', 'Metot çağırır', 'Döngüyü bitirir', 'Metin okur'], 0, 'enum sabit değer kümesi oluşturur.'),
          soru('Enum kullanmanın avantajı nedir?', ['Anlamlı sabit isimleri kullanmak', 'Dosya boyutunu artırmak', 'Programı kapatmak', 'Döngüleri silmek'], 0, 'Kodun daha anlaşılır olmasını sağlar.')
        ],
      ),

      Konu(
        baslik: 'List Koleksiyonu',
        anlatim: '''
List, birden fazla veriyi tek bir değişkende saklamamızı sağlar.

Dizilerden farklı olarak eleman sayısı değiştirilebilir.
Add() eleman ekler, Remove() eleman siler.
''',
        kod: '''
List<string> isimler = new List<string>();

isimler.Add("Ali");
isimler.Add("Ayşe");

Console.WriteLine(isimler[0]);
''',
        kodAciklamalari: [
          'List<string>: Metin türünde liste oluşturur.',
          'Add(): Listeye eleman ekler.',
          'isimler[0]: İlk elemana erişir.',
          'Console.WriteLine(): Ekrana yazdırır.',
        ],
        alistirma: 'Sayilar isimli bir tam sayı listesi oluştur ve içine 10 ekle.',
        alistirmaCevabi: 'List<int> Sayilar = new List<int>(); Sayilar.Add(10);',
        sorular: [
          soru('List ne işe yarar?', ['Birden fazla veri saklar', 'Programı kapatır', 'Dosya siler', 'Sadece metot oluşturur'], 0, 'List birden fazla veriyi saklar.'),
          soru('Add() ne yapar?', ['Eleman ekler', 'Eleman siler', 'Listeyi temizler', 'Programı bitirir'], 0, 'Add listeye yeni eleman ekler.'),
          soru('Remove() ne yapar?', ['Eleman siler', 'Eleman ekler', 'Ekrana yazdırır', 'Sayı toplar'], 0, 'Remove belirtilen elemanı listeden kaldırır.'),
          soru('isimler[0] hangi elemana erişir?', ['İlk elemana', 'İkinci elemana', 'Son elemana', 'Listeye erişmez'], 0, 'Liste indeksleri sıfırdan başlar.'),
          soru('List dizilerden hangi açıdan farklıdır?', ['Boyutu değiştirilebilir', 'Sadece tek veri tutar', 'Hiç eleman tutmaz', 'Sadece metin tutar'], 0, 'List eleman sayısını değiştirebilir.')
        ],
      ),

      Konu(
        baslik: 'Dictionary Koleksiyonu',
        anlatim: '''
Dictionary verileri anahtar ve değer şeklinde saklar.

Her anahtar benzersiz olmalıdır.
Anahtar kullanılarak ilgili değere ulaşılır.
''',
        kod: '''
Dictionary<int, string> ogrenciler =
    new Dictionary<int, string>();

ogrenciler.Add(1, "Ali");
ogrenciler.Add(2, "Ayşe");

Console.WriteLine(ogrenciler[1]);
''',
        kodAciklamalari: [
          'Dictionary<int, string>: Tam sayı anahtar ve metin değer saklar.',
          'Add(): Anahtar ve değer ekler.',
          'ogrenciler[1]: 1 anahtarına karşılık gelen değeri getirir.',
          'Anahtarlar benzersiz olmalıdır.',
        ],
        alistirma: 'Anahtarı string, değeri int olan bir Dictionary oluştur.',
        alistirmaCevabi: 'Dictionary<string, int> bilgiler = new Dictionary<string, int>();',
        sorular: [
          soru('Dictionary verileri nasıl saklar?', ['Anahtar-değer', 'Sadece sıralı sayı', 'Sadece metin', 'Rastgele'], 0, 'Dictionary anahtar ve değer çiftleri kullanır.'),
          soru('Dictionary anahtarları nasıl olmalıdır?', ['Benzersiz', 'Her zaman aynı', 'Boş', 'Sadece ondalıklı'], 0, 'Her anahtar benzersiz olmalıdır.'),
          soru('Add() ne işe yarar?', ['Yeni çift ekler', 'Programı kapatır', 'Dosya siler', 'Ekranı temizler'], 0, 'Add yeni anahtar-değer çifti ekler.'),
          soru('ogrenciler[1] neyi getirir?', ['1 anahtarının değerini', 'İkinci metodu', 'Listenin tamamını', 'Sınıf adını'], 0, 'Belirtilen anahtara karşılık gelen değer döner.'),
          soru('Dictionary hangi yapıyı kullanır?', ['Anahtar ve değer', 'Sadece indeks', 'Döngü ve koşul', 'Metot ve sınıf'], 0, 'Dictionary anahtar-değer yapısına sahiptir.')
        ],
      ),

      Konu(
        baslik: 'Exception Handling (Hata Yönetimi)',
        anlatim: '''
Exception Handling, program çalışırken oluşabilecek hataları yönetmemizi sağlar.

try hata oluşabilecek kodları içerir.
catch oluşan hatayı yakalar.
finally ise hata oluşsa da oluşmasa da çalışır.
''',
        kod: '''
try
{
    int sayi = int.Parse("abc");
}
catch (Exception hata)
{
    Console.WriteLine("Bir hata oluştu.");
}
finally
{
    Console.WriteLine("İşlem tamamlandı.");
}
''',
        kodAciklamalari: [
          'try: Hata oluşabilecek kodu içerir.',
          'catch: Oluşan hatayı yakalar.',
          'Exception: Hata türlerinin temel sınıfıdır.',
          'finally: İşlem sonunda çalışır.',
        ],
        alistirma: 'try ve catch kullanarak basit bir hata yönetimi örneği oluştur.',
        alistirmaCevabi: 'try { int sayi = int.Parse("10"); } catch (Exception) { Console.WriteLine("Hata"); }',
        sorular: [
          soru('try ne işe yarar?', ['Hata oluşabilecek kodu çalıştırır', 'Hata siler', 'Döngü kurar', 'Sınıf oluşturur'], 0, 'try hata oluşabilecek kodları içerir.'),
          soru('catch ne yapar?', ['Hatayı yakalar', 'Liste oluşturur', 'Dosya açar', 'Sayı toplar'], 0, 'catch oluşan hatayı yakalar.'),
          soru('finally ne zaman çalışır?', ['İşlem sonunda', 'Sadece hata olunca', 'Hiçbir zaman', 'Sadece döngüde'], 0, 'finally normalde hata olsa da olmasa da çalışır.'),
          soru('Exception nedir?', ['Hata durumu', 'Döngü', 'Dizi', 'Değişken'], 0, 'Exception programda oluşan hata durumlarını temsil eder.'),
          soru('Hata yönetimi neden kullanılır?', ['Programın beklenmedik hataları yönetmesi için', 'Ekranı boyamak için', 'Sınıf silmek için', 'Liste sıralamak için'], 0, 'Hataları kontrollü şekilde ele almaya yardımcı olur.')
        ],
      ),

      Konu(
        baslik: 'Dosya İşlemleri',
        anlatim: '''
C# ile dosya oluşturabilir, dosyaya yazabilir ve dosyadan veri okuyabiliriz.

File sınıfı dosya işlemlerinde kullanılır.
System.IO isim alanı dosya işlemleri için gerekli sınıfları içerir.
''',
        kod: '''
using System.IO;

File.WriteAllText("bilgi.txt", "Merhaba C#");

string metin = File.ReadAllText("bilgi.txt");

Console.WriteLine(metin);
''',
        kodAciklamalari: [
          'System.IO: Dosya işlemleri için kullanılan isim alanıdır.',
          'WriteAllText(): Dosyaya metin yazar.',
          'ReadAllText(): Dosyanın içeriğini okur.',
          'metin: Okunan içeriği saklar.',
        ],
        alistirma: 'notlar.txt dosyasına Merhaba yazan kodu oluştur.',
        alistirmaCevabi: 'File.WriteAllText("notlar.txt", "Merhaba");',
        sorular: [
          soru('Dosya işlemleri için hangi isim alanı kullanılır?', ['System.IO', 'System.Web', 'System.Math', 'System.Text.Json'], 0, 'System.IO dosya işlemleri için kullanılır.'),
          soru('WriteAllText() ne yapar?', ['Dosyaya yazar', 'Dosyayı okur', 'Dosyayı sıralar', 'Programı kapatır'], 0, 'WriteAllText dosyaya metin yazar.'),
          soru('ReadAllText() ne yapar?', ['Dosyayı okur', 'Dosyaya yazar', 'Liste oluşturur', 'Sayı toplar'], 0, 'ReadAllText dosya içeriğini okur.'),
          soru('File sınıfı ne için kullanılır?', ['Dosya işlemleri', 'Matematik işlemleri', 'Döngüler', 'Arayüz tasarımı'], 0, 'File sınıfı dosya işlemlerini kolaylaştırır.'),
          soru('bilgi.txt bir dosya adı mıdır?', ['Evet', 'Hayır', 'Bir metot', 'Bir sınıf'], 0, 'bilgi.txt metin dosyasının adıdır.')
        ],
      ),

      Konu(
        baslik: 'LINQ Temelleri',
        anlatim: '''
LINQ, koleksiyonlar ve veriler üzerinde sorgulama yapmamızı sağlar.

Where belirli koşula uyan elemanları seçer.
Select elemanları dönüştürür.
''',
        kod: '''
using System.Linq;

List<int> sayilar = new List<int>
{
    5, 10, 15, 20
};

var sonuc = sayilar.Where(x => x > 10);

foreach (var sayi in sonuc)
{
    Console.WriteLine(sayi);
}
''',
        kodAciklamalari: [
          'System.Linq: LINQ özelliklerini kullanmamızı sağlar.',
          'Where(): Koşula uyan elemanları seçer.',
          'x => x > 10: 10 değerinden büyük elemanları belirtir.',
          'foreach: Sonuçları tek tek dolaşır.',
        ],
        alistirma: 'Bir sayı listesinde 5 değerinden büyük elemanları Where ile seç.',
        alistirmaCevabi: 'var sonuc = sayilar.Where(x => x > 5);',
        sorular: [
          soru('LINQ ne için kullanılır?', ['Verileri sorgulamak', 'Programı kapatmak', 'Dosya silmek', 'Ekranı boyamak'], 0, 'LINQ koleksiyonlar ve veriler üzerinde sorgulama yapar.'),
          soru('Where() ne işe yarar?', ['Koşula uyanları seçer', 'Dosya oluşturur', 'Eleman ekler', 'Sınıf siler'], 0, 'Where koşula uyan elemanları seçer.'),
          soru('Select() ne işe yarar?', ['Verileri dönüştürür', 'Programı kapatır', 'Dosya siler', 'Döngü bitirir'], 0, 'Select elemanları farklı bir biçime dönüştürebilir.'),
          soru('LINQ hangi yapılarla kullanılabilir?', ['Koleksiyonlarla', 'Sadece ekranlarla', 'Sadece dosya adlarıyla', 'Sadece yorumlarla'], 0, 'LINQ koleksiyonlar üzerinde sorgulama yapabilir.'),
          soru('x => x > 10 ifadesi neyi belirtir?', ['10 değerinden büyük olma koşulunu', 'Sayıları toplama işlemini', 'Dosya açmayı', 'Metin yazdırmayı'], 0, 'Lambda ifadesi koşulu belirtir.')
        ],
      ),

      Konu(
        baslik: 'Async ve Await',
        anlatim: '''
async ve await, zaman alabilen işlemleri asenkron şekilde yönetmemizi sağlar.

async metodu asenkron olarak tanımlar.
await bir işlemin tamamlanmasını beklerken uygulamanın diğer işlerine devam edebilmesine yardımcı olur.
''',
        kod: '''
async Task VeriGetir()
{
    await Task.Delay(2000);

    Console.WriteLine("İşlem tamamlandı.");
}
''',
        kodAciklamalari: [
          'async: Metodun asenkron çalışabileceğini belirtir.',
          'Task: Asenkron işlemi temsil eder.',
          'await: Asenkron işlemin sonucunu bekler.',
          'Task.Delay(2000): İki saniyelik gecikme oluşturur.',
        ],
        alistirma: 'Bir saniye bekleyen async metot oluştur.',
        alistirmaCevabi: 'async Task Bekle() { await Task.Delay(1000); }',
        sorular: [
          soru('async ne işe yarar?', ['Asenkron metot tanımlar', 'Döngü oluşturur', 'Dosya siler', 'Sayı toplar'], 0, 'async metodu asenkron işlemler için hazırlar.'),
          soru('await ne yapar?', ['Asenkron işlemi bekler', 'Sınıf oluşturur', 'Dosya siler', 'Liste sıralar'], 0, 'await işlemin tamamlanmasını bekler.'),
          soru('Task neyi temsil eder?', ['Asenkron işlemi', 'Sadece metni', 'Diziyi', 'Koşulu'], 0, 'Task bir asenkron işlemi temsil eder.'),
          soru('Task.Delay(1000) ne kadar bekler?', ['1 saniye', '10 saniye', '1 dakika', 'Beklemez'], 0, '1000 milisaniye bir saniyedir.'),
          soru('Asenkron programlama neye yardımcı olur?', ['Uzun işlemleri daha verimli yönetmeye', 'Dosyaları otomatik silmeye', 'Değişkenleri gizlemeye', 'Döngüleri kaldırmaya'], 0, 'Asenkron programlama bekleme sürelerini daha iyi yönetmeye yardımcı olur.')
        ],
      ),

    ],
  ),

 
// ================= WEB =================

Ders(
  ad: 'Web',
  aciklama: 'HTML, CSS ve JavaScript',
  ikon: Icons.web,
  konular: [
    // ================= HTML =================

    Konu(
      baslik: 'HTML\'e Giriş',
      anlatim: '''
HTML, web sayfalarının yapısını oluşturmak için kullanılır.

HTML bir işaretleme dilidir.

Temel etiketler:

html: HTML belgesinin ana yapısı
head: Sayfa hakkında bilgiler
title: Tarayıcı sekmesinin başlığı
body: Sayfada görünen içerik
h1: Başlık
p: Paragraf
''',
      kod: '''
<!DOCTYPE html>
<html>
<head>
    <title>İlk Web Sayfam</title>
</head>
<body>
    <h1>Merhaba Dünya</h1>
    <p>İlk web sayfamı oluşturdum.</p>
</body>
</html>
''',
      kodAciklamalari: [
        '<!DOCTYPE html>: HTML5 belgesini belirtir.',
        '<html>: HTML belgesini başlatır.',
        '<head>: Sayfa bilgilerini içerir.',
        '<title>: Tarayıcı sekmesindeki başlığı belirler.',
        '<body>: Görünen içeriği içerir.',
        '<h1>: Ana başlık oluşturur.',
        '<p>: Paragraf oluşturur.',
        '</html>: HTML belgesini bitirir.',
      ],
      alistirma: 'Merhaba HTML yazısını h1 etiketi içerisinde göster.',
      alistirmaCevabi: '<h1>Merhaba HTML</h1>',
      sorular: [
        soru('HTML ne için kullanılır?', [
          'Web sayfasının yapısını oluşturmak',
          'Veritabanı yönetmek',
          'Sunucu kurmak',
          'Sadece renk değiştirmek',
        ], 0, 'HTML web sayfasının yapısını oluşturur.'),

        soru('Başlık oluşturmak için hangisi kullanılır?', [
          '<p>',
          '<h1>',
          '<body>',
          '<title>',
        ], 1, 'h1 ana başlık oluşturmak için kullanılır.'),

        soru('Paragraf etiketi hangisidir?', [
          '<div>',
          '<h1>',
          '<p>',
          '<img>',
        ], 2, 'p paragraf etiketidir.'),

        soru('Sayfada görünen içerik hangi etikettedir?', [
          '<head>',
          '<body>',
          '<title>',
          '<meta>',
        ], 1, 'body sayfada görünen içeriği kapsar.'),

        soru('Tarayıcı sekmesinin başlığını hangi etiket belirler?', [
          '<title>',
          '<h1>',
          '<p>',
          '<footer>',
        ], 0, 'title tarayıcı sekmesindeki başlığı belirler.'),
      ],
    ),

    // ================= CSS =================

    Konu(
      baslik: 'CSS\'e Giriş',
      anlatim: '''
CSS, HTML ile oluşturulan web sayfalarının görünümünü düzenler.

CSS ile:
• Renk değiştirebiliriz.
• Yazı boyutunu ayarlayabiliriz.
• Kenar boşlukları verebiliriz.
• Elemanları hizalayabiliriz.
• Sayfa düzeni oluşturabiliriz.

CSS kuralı seçici ve özelliklerden oluşur.
''',
      kod: '''
h1 {
    color: purple;
    font-size: 30px;
}

p {
    background-color: lightgray;
}
''',
      kodAciklamalari: [
        'h1: Başlık etiketini seçer.',
        'color: Yazı rengini belirler.',
        'purple: Mor renk değeridir.',
        'font-size: Yazı boyutunu belirler.',
        '30px: Yazı boyutudur.',
        'p: Paragraf etiketini seçer.',
        'background-color: Arka plan rengini belirler.',
      ],
      alistirma: 'Paragrafların yazı rengini mavi yapacak CSS kuralını yaz.',
      alistirmaCevabi: 'p { color: blue; }',
      sorular: [
        soru('CSS ne için kullanılır?', [
          'Web sayfasının görünümünü düzenlemek',
          'Veritabanı oluşturmak',
          'Sunucu yönetmek',
          'SQL sorgulamak',
        ], 0, 'CSS web sayfasının görünümünü düzenler.'),

        soru('Yazı rengini değiştiren özellik hangisidir?', [
          'font-size',
          'color',
          'margin',
          'padding',
        ], 1, 'color yazı rengini belirler.'),

        soru('Yazı boyutunu hangi özellik belirler?', [
          'background',
          'color',
          'font-size',
          'border',
        ], 2, 'font-size yazı boyutunu belirler.'),

        soru('Arka plan rengini hangi özellik belirler?', [
          'background-color',
          'font-size',
          'padding',
          'width',
        ], 0, 'background-color arka plan rengini belirler.'),

        soru('CSS seçicisi h1 neyi seçer?', [
          'Paragrafları',
          'Başlık etiketlerini',
          'Resimleri',
          'Bağlantıları',
        ], 1, 'h1 seçicisi h1 etiketlerini hedefler.'),
      ],
    ),

    // ================= JAVASCRIPT =================

    Konu(
      baslik: 'JavaScript\'e Giriş',
      anlatim: '''
JavaScript, web sayfalarına etkileşim kazandırmak için kullanılan bir programlama dilidir.

JavaScript ile:
• Butonlara işlev kazandırabiliriz.
• Kullanıcıdan veri alabiliriz.
• Sayfa içeriğini değiştirebiliriz.
• Hesaplamalar yapabiliriz.

console.log() geliştirici konsoluna çıktı verir.
''',
      kod: '''
let isim = "Ayşe";

console.log("Merhaba " + isim);
''',
      kodAciklamalari: [
        'let: Değişken oluşturur.',
        'isim: Değişkenin adıdır.',
        '"Ayşe": Metin değeridir.',
        'console.log(): Konsola çıktı verir.',
        '+: Metinleri birleştirebilir.',
      ],
      alistirma: 'console.log() ile Merhaba JavaScript yazdır.',
      alistirmaCevabi: 'console.log("Merhaba JavaScript");',
      sorular: [
        soru('JavaScript ne için kullanılır?', [
          'Web sayfalarına etkileşim kazandırmak',
          'Sadece tablo oluşturmak',
          'Sadece renk belirlemek',
          'İşletim sistemi kurmak',
        ], 0, 'JavaScript web sayfalarına etkileşim kazandırır.'),

        soru('Değişken oluşturmak için hangisi kullanılabilir?', [
          'let',
          'style',
          'body',
          'table',
        ], 0, 'let JavaScript değişkeni oluşturur.'),

        soru('Konsola çıktı vermek için hangisi kullanılır?', [
          'print()',
          'console.log()',
          'printf()',
          'SELECT',
        ], 1, 'console.log() konsola çıktı verir.'),

        soru('JavaScript hangi tür dildir?', [
          'Programlama dili',
          'Veritabanı',
          'İşletim sistemi',
          'Tarayıcı',
        ], 0, 'JavaScript bir programlama dilidir.'),

        soru('let isim = "Ayşe"; ifadesinde değişkenin adı nedir?', [
          'let',
          'Ayşe',
          'isim',
          '=',
        ], 2, 'Değişkenin adı isimdir.'),
      ],
    ),
  ],
),


      // ================= HTML =================

      Konu(
        baslik: 'HTML Başlık ve Paragraf Etiketleri',
        anlatim: '''
HTML'de başlıklar h1 ile h6 arasında tanımlanır.

h1 en büyük, h6 en küçük başlık seviyesidir.

p etiketi paragraf oluşturur.
br etiketi alt satıra geçer.
hr etiketi yatay çizgi oluşturur.
''',
        kod: '''
<h1>Ana Başlık</h1>
<h2>Alt Başlık</h2>
<p>Bu bir paragraftır.</p>
<br>
<hr>
''',
        kodAciklamalari: [
          'h1: En büyük başlık seviyesidir.',
          'h2: İkinci seviye başlıktır.',
          'p: Paragraf oluşturur.',
          'br: Alt satıra geçer.',
          'hr: Yatay çizgi oluşturur.',
        ],
        alistirma: 'Derslerim başlığını h1, açıklamasını p etiketiyle yaz.',
        alistirmaCevabi: '<h1>Derslerim</h1><p>Ders açıklaması</p>',
        sorular: [
          soru('HTML kaç başlık seviyesine sahiptir?', ['3', '4', '6', '8'], 2, 'h1 ile h6 arasında altı başlık seviyesi vardır.'),
          soru('En büyük başlık hangisidir?', ['h1', 'h3', 'h5', 'h6'], 0, 'h1 en büyük başlık seviyesidir.'),
          soru('Paragraf etiketi hangisidir?', ['h1', 'p', 'br', 'hr'], 1, 'p paragraf oluşturur.'),
          soru('br etiketi ne yapar?', ['Alt satıra geçer', 'Resim ekler', 'Başlık oluşturur', 'Tablo oluşturur'], 0, 'br satır sonu oluşturur.'),
          soru('hr etiketi ne oluşturur?', ['Yatay çizgi', 'Bağlantı', 'Paragraf', 'Resim'], 0, 'hr yatay çizgi oluşturur.')
        ],
      ),

      Konu(
        baslik: 'Metin Biçimlendirme Etiketleri',
        anlatim: '''
HTML'de metinlerin görünümünü değiştirmek için çeşitli etiketler kullanılır.

strong: Önemli metin oluşturur.
em: Vurgulu metin oluşturur.
b: Kalın yazı oluşturur.
i: İtalik yazı oluşturur.
u: Altı çizili yazı oluşturur.
mark: Metni vurgular.
del: Silinmiş metin gösterir.
''',
        kod: '''
<p><strong>Önemli metin</strong></p>
<p><em>Vurgulu metin</em></p>
<p><b>Kalın yazı</b></p>
<p><i>İtalik yazı</i></p>
<p><u>Altı çizili</u></p>
<p><mark>İşaretli metin</mark></p>
<p><del>Silinmiş metin</del></p>
''',
        kodAciklamalari: [
          'strong: Metnin önemli olduğunu belirtir.',
          'em: Metne vurgu kazandırır.',
          'b: Yazıyı kalın gösterir.',
          'i: Yazıyı italik gösterir.',
          'u: Metnin altını çizer.',
          'mark: Metni işaretler.',
          'del: Silinmiş metin gösterir.',
        ],
        alistirma: 'Quarl Lab yazısını kalın ve italik göster.',
        alistirmaCevabi: '<b><i>Quarl Lab</i></b>',
        sorular: [
          soru('strong etiketi ne işe yarar?', ['Önemli metin belirtir', 'Resim ekler', 'Tablo oluşturur', 'Bağlantı verir'], 0, 'strong önemli metni belirtir.'),
          soru('i etiketi ne yapar?', ['İtalik yazar', 'Kalın yazar', 'Altını çizer', 'Resim ekler'], 0, 'i etiketi italik yazı oluşturur.'),
          soru('u etiketi ne yapar?', ['Altını çizer', 'Yazıyı siler', 'Tablo oluşturur', 'Renk belirler'], 0, 'u metnin altını çizer.'),
          soru('mark etiketi ne işe yarar?', ['Metni vurgular', 'Sayfayı kapatır', 'Liste oluşturur', 'Bağlantı verir'], 0, 'mark metni işaretler.'),
          soru('del etiketi neyi gösterir?', ['Silinmiş metni', 'Yeni başlığı', 'Resmi', 'Paragrafı'], 0, 'del silinmiş metni gösterir.')
        ],
      ),

      Konu(
        baslik: 'HTML Bağlantılar (a)',
        anlatim: '''
HTML'de başka sayfalara veya internet sitelerine bağlantı vermek için a etiketi kullanılır.

href özelliği bağlantının adresini belirtir.

target="_blank" bağlantıyı yeni sekmede açar.
''',
        kod: '''
<a href="https://www.google.com">Google</a>

<a href="https://www.google.com" target="_blank">
    Yeni sekmede aç
</a>
''',
        kodAciklamalari: [
          'a: Bağlantı oluşturur.',
          'href: Bağlantının adresini belirtir.',
          'Google: Kullanıcının gördüğü bağlantı metnidir.',
          'target="_blank": Bağlantıyı yeni sekmede açar.',
        ],
        alistirma: 'YouTube adresine giden bir bağlantı oluştur.',
        alistirmaCevabi: '<a href="https://www.youtube.com">YouTube</a>',
        sorular: [
          soru('Bağlantı oluşturmak için hangi etiket kullanılır?', ['a', 'p', 'h1', 'img'], 0, 'a etiketi bağlantı oluşturur.'),
          soru('href neyi belirtir?', ['Bağlantı adresini', 'Yazı rengini', 'Resim boyutunu', 'Başlık seviyesini'], 0, 'href bağlantının hedef adresini belirtir.'),
          soru('target="_blank" ne yapar?', ['Yeni sekmede açar', 'Sayfayı siler', 'Yazıyı kalın yapar', 'Resim ekler'], 0, 'Bağlantıyı yeni sekmede açar.'),
          soru('Bağlantı metni nedir?', ['Kullanıcının gördüğü yazı', 'Gizli kod', 'Dosya adı', 'Renk değeri'], 0, 'Bağlantı etiketi arasındaki metin kullanıcıya görünür.'),
          soru('a etiketi hangi amaçla kullanılır?', ['Sayfalar arasında bağlantı kurmak', 'Tablo oluşturmak', 'Resim boyutlandırmak', 'Paragraf yazmak'], 0, 'a etiketi bağlantı kurmak için kullanılır.')
        ],
      ),

      Konu(
        baslik: 'HTML Resim Ekleme (img)',
        anlatim: '''
HTML'de sayfaya resim eklemek için img etiketi kullanılır.

src resmin adresini belirtir.
alt resim görüntülenemezse açıklama gösterir.
width genişliği belirler.
height yüksekliği belirler.

img etiketi kapanış etiketi gerektirmez.
''',
        kod: '''
<img src="resim.jpg" alt="Manzara resmi">

<img src="resim.jpg"
     alt="Manzara"
     width="300"
     height="200">
''',
        kodAciklamalari: [
          'img: Resim ekler.',
          'src: Resmin dosya yolunu belirtir.',
          'alt: Resmi açıklayan metindir.',
          'width: Resmin genişliğini belirler.',
          'height: Resmin yüksekliğini belirler.',
        ],
        alistirma: 'foto.jpg isimli resmi 200 piksel genişlikle ekle.',
        alistirmaCevabi: '<img src="foto.jpg" alt="Fotoğraf" width="200">',
        sorular: [
          soru('Resim eklemek için hangi etiket kullanılır?', ['img', 'a', 'p', 'table'], 0, 'img resim eklemek için kullanılır.'),
          soru('src ne işe yarar?', ['Resim adresini belirtir', 'Yazı rengini değiştirir', 'Tablo oluşturur', 'Bağlantıyı siler'], 0, 'src resmin kaynağını belirtir.'),
          soru('alt özelliği ne sağlar?', ['Resim açıklaması', 'Resim rengi', 'Sayfa başlığı', 'Bağlantı adresi'], 0, 'alt resim için açıklama metni sağlar.'),
          soru('width neyi belirler?', ['Genişliği', 'Yüksekliği', 'Rengi', 'Yazı tipini'], 0, 'width genişliği belirler.'),
          soru('img etiketi kapanış etiketi gerektirir mi?', ['Hayır', 'Evet', 'Sadece CSS ile', 'Sadece JavaScript ile'], 0, 'img boş bir HTML etiketidir.')
        ],
      ),

      Konu(
        baslik: 'HTML Sırasız ve Sıralı Listeler',
        anlatim: '''
HTML'de liste oluşturmak için ul, ol ve li etiketleri kullanılır.

ul sırasız liste oluşturur.
ol numaralı liste oluşturur.
li liste elemanını belirtir.
''',
        kod: '''
<ul>
    <li>HTML</li>
    <li>CSS</li>
    <li>JavaScript</li>
</ul>

<ol>
    <li>Birinci adım</li>
    <li>İkinci adım</li>
</ol>
''',
        kodAciklamalari: [
          'ul: Sırasız liste oluşturur.',
          'ol: Sıralı liste oluşturur.',
          'li: Liste elemanı oluşturur.',
          'İç içe li etiketleri liste maddelerini belirtir.',
        ],
        alistirma: 'Python, Java ve C# dillerini içeren sırasız liste oluştur.',
        alistirmaCevabi: '<ul><li>Python</li><li>Java</li><li>C#</li></ul>',
        sorular: [
          soru('Sırasız liste etiketi hangisidir?', ['ul', 'ol', 'li', 'tr'], 0, 'ul sırasız liste oluşturur.'),
          soru('Numaralı liste hangisidir?', ['ol', 'ul', 'li', 'td'], 0, 'ol sıralı liste oluşturur.'),
          soru('Liste elemanı hangi etiketle belirtilir?', ['li', 'ul', 'ol', 'p'], 0, 'li liste elemanını belirtir.'),
          soru('ul ile ol arasındaki fark nedir?', ['Biri sırasız, diğeri sıralıdır', 'İkisi de resim ekler', 'Biri tablo oluşturur', 'Hiç fark yoktur'], 0, 'ul sırasız, ol sıralı liste oluşturur.'),
          soru('Bir listede birden fazla li kullanılabilir mi?', ['Evet', 'Hayır', 'Sadece bir tane', 'Sadece ol içinde'], 0, 'Her liste elemanı için li kullanılabilir.')
        ],
      ),

      Konu(
        baslik: 'HTML Tablo Oluşturma',
        anlatim: '''
HTML tabloları verileri satır ve sütun şeklinde göstermek için kullanılır.

table tabloyu oluşturur.
tr satır oluşturur.
th başlık hücresi oluşturur.
td normal hücre oluşturur.
''',
        kod: '''
<table border="1">
    <tr>
        <th>Ad</th>
        <th>Soyad</th>
    </tr>
    <tr>
        <td>Ali</td>
        <td>Yılmaz</td>
    </tr>
</table>
''',
        kodAciklamalari: [
          'table: Tablo oluşturur.',
          'tr: Tablo satırı oluşturur.',
          'th: Başlık hücresi oluşturur.',
          'td: Normal veri hücresi oluşturur.',
          'border: Tablo kenarlığını belirtir.',
        ],
        alistirma: 'İki sütunlu, Ad ve Bölüm başlıklı tablo oluştur.',
        alistirmaCevabi: '<table><tr><th>Ad</th><th>Bölüm</th></tr></table>',
        sorular: [
          soru('Tablo oluşturmak için hangisi kullanılır?', ['table', 'ul', 'img', 'a'], 0, 'table tablo oluşturur.'),
          soru('tr neyi ifade eder?', ['Tablo satırını', 'Tablo başlığını', 'Resmi', 'Bağlantıyı'], 0, 'tr tablo satırını belirtir.'),
          soru('th ne oluşturur?', ['Başlık hücresi', 'Normal paragraf', 'Resim', 'Liste'], 0, 'th tablo başlık hücresidir.'),
          soru('td ne oluşturur?', ['Veri hücresi', 'Başlık etiketi', 'Bağlantı', 'Satır sonu'], 0, 'td normal tablo hücresidir.'),
          soru('Bir tablo birden fazla tr içerebilir mi?', ['Evet', 'Hayır', 'Sadece iki tane', 'Sadece CSS ile'], 0, 'Her satır için ayrı tr kullanılabilir.')
        ],
      ),

      Konu(
        baslik: 'HTML Formlara Giriş',
        anlatim: '''
Formlar kullanıcıdan bilgi almak için kullanılır.

form form alanını oluşturur.
input veri giriş alanı oluşturur.
label giriş alanının açıklamasını belirtir.
button buton oluşturur.
''',
        kod: '''
<form>
    <label>Adınız:</label>
    <input type="text">

    <button type="submit">Gönder</button>
</form>
''',
        kodAciklamalari: [
          'form: Form alanını oluşturur.',
          'label: Giriş alanının açıklamasını gösterir.',
          'input: Kullanıcıdan veri alır.',
          'type="text": Metin giriş alanı oluşturur.',
          'button: Buton oluşturur.',
          'type="submit": Formu göndermeyi sağlar.',
        ],
        alistirma: 'Kullanıcının e-posta girebileceği input oluştur.',
        alistirmaCevabi: '<input type="email">',
        sorular: [
          soru('Form ne için kullanılır?', ['Kullanıcıdan bilgi almak', 'Resim çizmek', 'Tablo renklendirmek', 'Sayfa kapatmak'], 0, 'Form kullanıcıdan bilgi almak için kullanılır.'),
          soru('input ne oluşturur?', ['Veri giriş alanı', 'Başlık', 'Tablo', 'Liste'], 0, 'input veri giriş alanı oluşturur.'),
          soru('label ne işe yarar?', ['Alanı açıklamak', 'Resim eklemek', 'Renk değiştirmek', 'Satır oluşturmak'], 0, 'label giriş alanını açıklar.'),
          soru('button ne oluşturur?', ['Buton', 'Paragraf', 'Resim', 'Tablo'], 0, 'button tıklanabilir buton oluşturur.'),
          soru('type="submit" ne işe yarar?', ['Formu gönderir', 'Metni siler', 'Resim ekler', 'Liste oluşturur'], 0, 'submit formu göndermek için kullanılır.')
        ],
      ),

      Konu(
        baslik: 'HTML Input Türleri',
        anlatim: '''
input etiketi kullanıcıdan farklı türlerde veri almak için kullanılır.

type özelliği giriş alanının türünü belirler.

text: Metin
password: Şifre
email: E-posta
number: Sayı
date: Tarih
''',
        kod: '''
<input type="text" placeholder="Adınız">
<input type="password" placeholder="Şifre">
<input type="email" placeholder="E-posta">
<input type="number">
<input type="date">
''',
        kodAciklamalari: [
          'input: Veri giriş alanı oluşturur.',
          'type="text": Metin girişi sağlar.',
          'type="password": Şifre girişi sağlar.',
          'type="email": E-posta girişi sağlar.',
          'type="number": Sayısal giriş sağlar.',
          'type="date": Tarih seçimi sağlar.',
          'placeholder: Giriş alanında ipucu gösterir.',
        ],
        alistirma: 'Kullanıcının yaşını girebileceği bir input oluştur.',
        alistirmaCevabi: '<input type="number" placeholder="Yaşınız">',
        sorular: [
          soru('Şifre girişi için hangi type kullanılır?', ['text', 'password', 'email', 'date'], 1, 'password şifre giriş alanı oluşturur.'),
          soru('E-posta girişi için hangisi kullanılır?', ['email', 'number', 'date', 'text'], 0, 'email e-posta girişi için kullanılır.'),
          soru('Sayı girişi için hangisi kullanılır?', ['date', 'text', 'number', 'password'], 2, 'number sayısal giriş sağlar.'),
          soru('placeholder ne işe yarar?', ['İpucu metni gösterir', 'Formu gönderir', 'Resim ekler', 'Tablo oluşturur'], 0, 'placeholder giriş alanında ipucu gösterir.'),
          soru('Tarih seçimi için hangisi kullanılır?', ['date', 'email', 'password', 'text'], 0, 'date tarih seçimi sağlar.')
        ],
      ),

      Konu(
        baslik: 'HTML Checkbox ve Radio',
        anlatim: '''
Checkbox ve radio kullanıcıya seçenek sunmak için kullanılır.

checkbox birden fazla seçeneğin işaretlenmesine izin verir.
radio aynı name değerine sahip seçeneklerden birinin seçilmesini sağlar.
''',
        kod: '''
<p>Hobileriniz:</p>

<input type="checkbox" name="hobi" value="kitap">
<label>Kitap okumak</label>

<input type="checkbox" name="hobi" value="muzik">
<label>Müzik dinlemek</label>

<p>Cinsiyet seçimi:</p>

<input type="radio" name="secim" value="a">
<label>Seçenek A</label>

<input type="radio" name="secim" value="b">
<label>Seçenek B</label>
''',
        kodAciklamalari: [
          'checkbox: Birden fazla seçenek işaretlenebilir.',
          'radio: Aynı gruptan tek seçenek seçilir.',
          'name: Form elemanının grup adını belirtir.',
          'value: Seçeneğin gönderilecek değeridir.',
          'label: Seçeneğin açıklamasını gösterir.',
        ],
        alistirma: 'Python ve Java seçenekleri için iki checkbox oluştur.',
        alistirmaCevabi: '<input type="checkbox" name="ders" value="Python"> Python <input type="checkbox" name="ders" value="Java"> Java',
        sorular: [
          soru('checkbox ne işe yarar?', ['Birden fazla seçim yapmayı sağlar', 'Sadece tarih seçer', 'Şifre gizler', 'Tablo oluşturur'], 0, 'Checkbox ile birden fazla seçenek işaretlenebilir.'),
          soru('radio ne için kullanılır?', ['Tek seçenek seçmek', 'Dosya silmek', 'Metin yazdırmak', 'Resim eklemek'], 0, 'Aynı gruptaki radio seçeneklerinden biri seçilir.'),
          soru('Radio seçeneklerinin aynı grupta olması için hangi özellik aynı olmalıdır?', ['name', 'color', 'width', 'height'], 0, 'Aynı name değerine sahip radio elemanları grup oluşturur.'),
          soru('value neyi belirtir?', ['Seçeneğin değerini', 'Yazı rengini', 'Sayfa başlığını', 'Resim boyutunu'], 0, 'value seçeneğin değerini belirtir.'),
          soru('label ne işe yarar?', ['Seçeneği açıklar', 'Formu siler', 'Sayfayı kapatır', 'Tablo oluşturur'], 0, 'label kullanıcıya açıklama sunar.')
        ],
      ),

      Konu(
        baslik: 'HTML Select ve Option',
        anlatim: '''
select etiketi açılır seçim listesi oluşturur.

option listenin seçeneklerini belirtir.

Kullanıcı listeden bir seçenek seçebilir.
''',
        kod: '''
<label>Programlama dili:</label>

<select name="dil">
    <option value="c">C</option>
    <option value="python">Python</option>
    <option value="java">Java</option>
</select>
''',
        kodAciklamalari: [
          'select: Açılır liste oluşturur.',
          'name: Form elemanının adını belirtir.',
          'option: Listede bir seçenek oluşturur.',
          'value: Seçeneğin gönderilecek değeridir.',
        ],
        alistirma: 'HTML ve CSS seçeneklerini içeren bir açılır liste oluştur.',
        alistirmaCevabi: '<select><option>HTML</option><option>CSS</option></select>',
        sorular: [
          soru('Açılır liste oluşturmak için hangisi kullanılır?', ['select', 'input', 'table', 'img'], 0, 'select açılır liste oluşturur.'),
          soru('option ne işe yarar?', ['Seçenek oluşturur', 'Paragraf oluşturur', 'Resim ekler', 'Tablo siler'], 0, 'option listede seçenek oluşturur.'),
          soru('select içinde birden fazla option olabilir mi?', ['Evet', 'Hayır', 'Sadece iki tane', 'Sadece CSS ile'], 0, 'Bir select içinde birden fazla seçenek bulunabilir.'),
          soru('value neyi belirtir?', ['Seçenek değerini', 'Yazı boyutunu', 'Sayfa rengini', 'Tablo satırını'], 0, 'value seçeneğin değerini belirtir.'),
          soru('select hangi amaçla kullanılır?', ['Listeden seçim yapmak', 'Resim çizmek', 'Başlık oluşturmak', 'Dosya silmek'], 0, 'select kullanıcıya açılır listeden seçim yaptırır.')
        ],
      ),

      Konu(
        baslik: 'HTML Textarea',
        anlatim: '''
textarea, kullanıcının birden fazla satırdan oluşan metin girmesini sağlar.

rows satır sayısını belirler.
cols sütun genişliğini belirler.
placeholder açıklama metni gösterir.
''',
        kod: '''
<label>Açıklamanız:</label>

<textarea
    rows="5"
    cols="30"
    placeholder="Mesajınızı yazın">
</textarea>
''',
        kodAciklamalari: [
          'textarea: Çok satırlı metin alanı oluşturur.',
          'rows: Görünen satır sayısını belirler.',
          'cols: Görünen sütun genişliğini belirler.',
          'placeholder: İpucu metni gösterir.',
        ],
        alistirma: '4 satır yüksekliğinde bir mesaj alanı oluştur.',
        alistirmaCevabi: '<textarea rows="4"></textarea>',
        sorular: [
          soru('textarea ne oluşturur?', ['Çok satırlı metin alanı', 'Resim', 'Tablo', 'Bağlantı'], 0, 'textarea çok satırlı metin girişi sağlar.'),
          soru('rows neyi belirler?', ['Satır sayısını', 'Yazı rengini', 'Bağlantıyı', 'Resim adresini'], 0, 'rows görünen satır sayısını belirler.'),
          soru('cols neyi belirler?', ['Sütun genişliğini', 'Satır rengini', 'Başlık seviyesini', 'Dosya adını'], 0, 'cols metin alanının sütun genişliğini belirler.'),
          soru('textarea hangi amaçla kullanılır?', ['Uzun metin almak', 'Sayı toplamak', 'Resim göstermek', 'Liste sıralamak'], 0, 'textarea açıklama ve mesaj gibi uzun metinler için kullanılır.'),
          soru('textarea içinde placeholder kullanılabilir mi?', ['Evet', 'Hayır', 'Sadece JavaScript ile', 'Sadece CSS ile'], 0, 'placeholder textarea içinde de kullanılabilir.')
        ],
      ),

      Konu(
        baslik: 'HTML Form Özellikleri',
        anlatim: '''
form etiketi kullanıcıdan alınan bilgileri göndermek için kullanılır.

action bilgilerin gönderileceği adresi belirtir.
method gönderim yöntemini belirtir.

GET verileri URL üzerinden gönderir.
POST verileri istek gövdesinde gönderir.
''',
        kod: '''
<form action="/kaydet" method="post">
    <label>Adınız:</label>
    <input type="text" name="ad">

    <button type="submit">Gönder</button>
</form>
''',
        kodAciklamalari: [
          'form: Form alanını oluşturur.',
          'action: Formun gönderileceği adresi belirtir.',
          'method: Gönderim yöntemini belirler.',
          'post: Verileri istek gövdesinde gönderir.',
          'name: Form verisinin alan adını belirtir.',
          'submit: Formu gönderir.',
        ],
        alistirma: 'bilgiler adresine GET yöntemiyle gönderilen bir form oluştur.',
        alistirmaCevabi: '<form action="bilgiler" method="get"></form>',
        sorular: [
          soru('action neyi belirtir?', ['Gönderim adresini', 'Yazı rengini', 'Resim boyutunu', 'Başlık seviyesini'], 0, 'action formun gönderileceği adresi belirtir.'),
          soru('method neyi belirler?', ['Gönderim yöntemini', 'Sayfa rengini', 'Yazı boyutunu', 'Tablo şeklini'], 0, 'method formun gönderim yöntemidir.'),
          soru('GET verileri nerede gönderir?', ['URL üzerinden', 'Resim içinde', 'CSS dosyasında', 'HTML başlığında'], 0, 'GET verileri URL parametreleri üzerinden gönderir.'),
          soru('POST verileri nerede gönderir?', ['İstek gövdesinde', 'Sayfa başlığında', 'CSS dosyasında', 'Resim adresinde'], 0, 'POST verileri isteğin gövdesinde gönderir.'),
          soru('submit ne işe yarar?', ['Formu gönderir', 'Formu renklendirir', 'Resim ekler', 'Liste oluşturur'], 0, 'submit formun gönderilmesini sağlar.')
        ],
      ),

      // ================= CSS =================

      Konu(
        baslik: 'CSS Seçiciler',
        anlatim: '''
CSS seçiciler, hangi HTML elemanlarının biçimlendirileceğini belirler.

Etiket seçici: HTML etiketlerini seçer.
Class seçici: Belirli class değerine sahip elemanları seçer.
ID seçici: Belirli id değerine sahip elemanı seçer.

Class için nokta, ID için # işareti kullanılır.
''',
        kod: '''
p {
    color: blue;
}

.baslik {
    color: purple;
}

#ozel {
    font-size: 24px;
}
''',
        kodAciklamalari: [
          'p: Bütün paragraf etiketlerini seçer.',
          '.baslik: baslik class değerine sahip elemanları seçer.',
          '#ozel: ozel id değerine sahip elemanı seçer.',
          'color: Yazı rengini belirler.',
          'font-size: Yazı boyutunu belirler.',
        ],
        alistirma: 'kutu isimli class için arka planı sarı yapan CSS yaz.',
        alistirmaCevabi: '.kutu { background-color: yellow; }',
        sorular: [
          soru('Class seçicisi hangi işaretle başlar?', ['.', '#', '@', '&'], 0, 'Class seçicisi nokta ile başlar.'),
          soru('ID seçicisi hangi işaretle başlar?', ['#', '.', '@', '&'], 0, 'ID seçicisi # işaretiyle başlar.'),
          soru('p seçicisi neyi seçer?', ['Paragrafları', 'Resimleri', 'Bağlantıları', 'Tabloları'], 0, 'p seçicisi paragraf etiketlerini hedefler.'),
          soru('.baslik neyi seçer?', ['baslik class değerine sahip elemanları', 'Bütün başlık etiketlerini', 'Bütün resimleri', 'Bütün bağlantıları'], 0, 'Nokta class seçicisini belirtir.'),
          soru('#ozel neyi seçer?', ['ozel id değerine sahip elemanı', 'Bütün paragrafları', 'Bütün listeleri', 'Bütün resimleri'], 0, 'Kare işareti ID seçicisini belirtir.')
        ],
      ),

      Konu(
        baslik: 'CSS Renkler ve Arka Plan',
        anlatim: '''
CSS ile metin ve elemanların renklerini değiştirebiliriz.

color yazı rengini belirler.
background-color arka plan rengini belirler.

Renkler isimlerle, HEX veya RGB değerleriyle belirtilebilir.
''',
        kod: '''
h1 {
    color: purple;
}

body {
    background-color: lightgray;
}

p {
    color: #333333;
    background-color: rgb(230, 230, 250);
}
''',
        kodAciklamalari: [
          'color: Yazı rengini belirler.',
          'background-color: Arka plan rengini belirler.',
          'purple: Mor renk değeridir.',
          '#333333: HEX renk gösterimidir.',
          'rgb(): Kırmızı, yeşil ve mavi değerleriyle renk oluşturur.',
        ],
        alistirma: 'h1 başlığını kırmızı, arka planını sarı yap.',
        alistirmaCevabi: 'h1 { color: red; background-color: yellow; }',
        sorular: [
          soru('Yazı rengini hangi özellik belirler?', ['color', 'margin', 'padding', 'width'], 0, 'color yazı rengini belirler.'),
          soru('Arka plan rengini hangi özellik belirler?', ['background-color', 'font-size', 'height', 'border'], 0, 'background-color arka plan rengini belirler.'),
          soru('HEX renk kodu hangisine örnektir?', ['#FF0000', 'red()', 'color-red', 'font-size'], 0, '#FF0000 HEX renk gösterimidir.'),
          soru('RGB hangi renkleri kullanır?', ['Kırmızı, yeşil, mavi', 'Siyah, beyaz, gri', 'Sarı, pembe, mor', 'Turuncu, kahverengi, beyaz'], 0, 'RGB kırmızı, yeşil ve mavi renk kanallarını kullanır.'),
          soru('purple hangi renk anlamına gelir?', ['Mor', 'Mavi', 'Yeşil', 'Sarı'], 0, 'purple mor renktir.')
        ],
      ),

      Konu(
        baslik: 'CSS Yazı Özellikleri',
        anlatim: '''
CSS ile yazıların görünümünü değiştirebiliriz.

font-size: Yazı boyutu
font-family: Yazı tipi
font-weight: Yazı kalınlığı
font-style: Yazı stili
text-align: Yazı hizalama
text-decoration: Yazı süslemesi
''',
        kod: '''
h1 {
    font-size: 32px;
    font-family: Arial;
    font-weight: bold;
    text-align: center;
}

p {
    font-style: italic;
    text-decoration: underline;
}
''',
        kodAciklamalari: [
          'font-size: Yazı boyutunu belirler.',
          'font-family: Yazı tipini belirler.',
          'font-weight: Yazı kalınlığını belirler.',
          'text-align: Yazıyı hizalar.',
          'font-style: Yazı stilini belirler.',
          'text-decoration: Yazıya çizgi gibi süslemeler ekler.',
        ],
        alistirma: 'Paragrafı 20 piksel ve ortalanmış yap.',
        alistirmaCevabi: 'p { font-size: 20px; text-align: center; }',
        sorular: [
          soru('Yazı boyutunu hangi özellik belirler?', ['font-size', 'color', 'margin', 'border'], 0, 'font-size yazı boyutunu belirler.'),
          soru('Yazı tipini hangi özellik belirler?', ['font-family', 'font-weight', 'padding', 'width'], 0, 'font-family yazı tipini belirler.'),
          soru('bold ne anlama gelir?', ['Kalın', 'İtalik', 'Altı çizili', 'Ortalanmış'], 0, 'bold kalın yazı anlamına gelir.'),
          soru('text-align: center ne yapar?', ['Yazıyı ortalar', 'Yazıyı siler', 'Rengi değiştirir', 'Boyutu küçültür'], 0, 'center içeriği ortalar.'),
          soru('text-decoration ne için kullanılır?', ['Yazı süslemesi', 'Arka plan', 'Genişlik', 'Kenar boşluğu'], 0, 'Metne alt çizgi gibi süslemeler ekler.')
        ],
      ),

      Konu(
        baslik: 'CSS Genişlik ve Yükseklik',
        anlatim: '''
CSS ile HTML elemanlarının genişliğini ve yüksekliğini ayarlayabiliriz.

width genişliği belirler.
height yüksekliği belirler.
max-width maksimum genişliği belirler.
min-height minimum yüksekliği belirler.
''',
        kod: '''
.kutu {
    width: 300px;
    height: 200px;
    max-width: 100%;
    min-height: 100px;
    background-color: lightblue;
}
''',
        kodAciklamalari: [
          'width: Elemanın genişliğini belirler.',
          'height: Elemanın yüksekliğini belirler.',
          'max-width: Alabileceği en büyük genişliği belirler.',
          'min-height: Sahip olması gereken en düşük yüksekliği belirler.',
          'background-color: Arka plan rengini belirler.',
        ],
        alistirma: 'kutu isimli class için 250 piksel genişlik ve 150 piksel yükseklik belirle.',
        alistirmaCevabi: '.kutu { width: 250px; height: 150px; }',
        sorular: [
          soru('width neyi belirler?', ['Genişliği', 'Yüksekliği', 'Rengi', 'Yazı tipini'], 0, 'width genişliği belirler.'),
          soru('height neyi belirler?', ['Yüksekliği', 'Genişliği', 'Yazı rengini', 'Kenar rengini'], 0, 'height yüksekliği belirler.'),
          soru('max-width ne anlama gelir?', ['Maksimum genişlik', 'Minimum genişlik', 'Maksimum yükseklik', 'Yazı boyutu'], 0, 'max-width en büyük genişlik sınırıdır.'),
          soru('min-height ne işe yarar?', ['Minimum yükseklik belirler', 'Maksimum genişlik belirler', 'Renk değiştirir', 'Yazıyı ortalar'], 0, 'min-height minimum yüksekliği belirler.'),
          soru('300px neyi ifade eder?', ['300 piksel', '300 renk', '300 saniye', '300 dosya'], 0, 'px piksel birimidir.')
        ],
      ),

      Konu(
        baslik: 'CSS Margin',
        anlatim: '''
margin, bir HTML elemanının dış boşluğunu belirler.

Eleman ile çevresindeki diğer elemanlar arasında mesafe oluşturur.

margin-top üst,
margin-right sağ,
margin-bottom alt,
margin-left sol boşluğu ayarlar.
''',
        kod: '''
.kutu {
    margin: 20px;
}

.baslik {
    margin-top: 10px;
    margin-bottom: 30px;
}
''',
        kodAciklamalari: [
          'margin: Dış boşluğu belirler.',
          'margin-top: Üst boşluğu belirler.',
          'margin-right: Sağ boşluğu belirler.',
          'margin-bottom: Alt boşluğu belirler.',
          'margin-left: Sol boşluğu belirler.',
        ],
        alistirma: 'Bir kutunun bütün dış boşluklarını 15 piksel yap.',
        alistirmaCevabi: '.kutu { margin: 15px; }',
        sorular: [
          soru('margin neyi belirler?', ['Dış boşluğu', 'İç boşluğu', 'Yazı rengini', 'Genişliği'], 0, 'margin elemanın dış boşluğunu belirler.'),
          soru('margin-top ne işe yarar?', ['Üst boşluğu belirler', 'Alt boşluğu belirler', 'Renk değiştirir', 'Yazı büyütür'], 0, 'margin-top üst dış boşluğu belirler.'),
          soru('margin-bottom neyi belirler?', ['Alt boşluğu', 'Üst boşluğu', 'Sağ boşluğu', 'Genişliği'], 0, 'margin-bottom alt dış boşluğu belirler.'),
          soru('margin-left hangi yöndedir?', ['Sol', 'Sağ', 'Üst', 'Alt'], 0, 'left sol anlamına gelir.'),
          soru('margin: 20px ne yapar?', ['Dört yönde 20px dış boşluk verir', 'Yazıyı büyütür', 'Arka planı değiştirir', 'Elemanı gizler'], 0, 'Tek değer dört yönde de uygulanır.')
        ],
      ),

      Konu(
        baslik: 'CSS Padding',
        anlatim: '''
padding, bir HTML elemanının iç boşluğunu belirler.

İçerik ile elemanın kenarlığı arasında mesafe oluşturur.

padding-top üst,
padding-right sağ,
padding-bottom alt,
padding-left sol iç boşluğu ayarlar.
''',
        kod: '''
.kutu {
    padding: 20px;
    background-color: lightblue;
}

.bilgi {
    padding-left: 15px;
}
''',
        kodAciklamalari: [
          'padding: İç boşluğu belirler.',
          'padding-top: Üst iç boşluğu belirler.',
          'padding-right: Sağ iç boşluğu belirler.',
          'padding-bottom: Alt iç boşluğu belirler.',
          'padding-left: Sol iç boşluğu belirler.',
        ],
        alistirma: 'kutu isimli class için 10 piksel iç boşluk oluştur.',
        alistirmaCevabi: '.kutu { padding: 10px; }',
        sorular: [
          soru('padding neyi belirler?', ['İç boşluğu', 'Dış boşluğu', 'Yazı rengini', 'Yazı tipini'], 0, 'padding elemanın iç boşluğunu belirler.'),
          soru('padding-top hangi boşluğu belirler?', ['Üst iç boşluğu', 'Alt iç boşluğu', 'Sol iç boşluğu', 'Sağ iç boşluğu'], 0, 'top üst anlamına gelir.'),
          soru('padding-left ne anlama gelir?', ['Sol iç boşluk', 'Sağ dış boşluk', 'Üst boşluk', 'Alt boşluk'], 0, 'left sol anlamına gelir.'),
          soru('padding: 20px ne yapar?', ['Dört yönde iç boşluk verir', 'Elemanı siler', 'Yazıyı kalın yapar', 'Rengi değiştirir'], 0, 'Tek değer dört yönde uygulanır.'),
          soru('margin ile padding arasındaki fark nedir?', ['Biri dış, diğeri iç boşluktur', 'İkisi de yazı rengidir', 'İkisi de genişliktir', 'Hiçbir fark yoktur'], 0, 'margin dış, padding iç boşluğu belirler.')
        ],
      ),

      Konu(
        baslik: 'CSS Border',
        anlatim: '''
border, HTML elemanlarının kenarlığını belirler.

border-width kenarlık kalınlığıdır.
border-style kenarlık stilidir.
border-color kenarlık rengidir.
border-radius köşeleri yuvarlatır.
''',
        kod: '''
.kutu {
    border: 2px solid purple;
    border-radius: 10px;
}

.resim {
    border-width: 3px;
    border-style: dashed;
    border-color: blue;
}
''',
        kodAciklamalari: [
          'border: Kenarlık oluşturur.',
          '2px: Kenarlık kalınlığıdır.',
          'solid: Düz çizgi stilidir.',
          'purple: Kenarlık rengidir.',
          'border-radius: Köşeleri yuvarlatır.',
          'dashed: Kesikli çizgi stilidir.',
        ],
        alistirma: 'Bir kutuya 1 piksel kalınlığında siyah düz kenarlık ekle.',
        alistirmaCevabi: '.kutu { border: 1px solid black; }',
        sorular: [
          soru('border ne işe yarar?', ['Kenarlık oluşturur', 'İç boşluk verir', 'Yazıyı ortalar', 'Resim ekler'], 0, 'border elemanın kenarlığını oluşturur.'),
          soru('solid ne anlama gelir?', ['Düz çizgi', 'Kesikli çizgi', 'Noktalı çizgi', 'Şeffaf'], 0, 'solid düz çizgi stilidir.'),
          soru('border-radius ne yapar?', ['Köşeleri yuvarlatır', 'Yazıyı büyütür', 'Boşluk verir', 'Renk siler'], 0, 'border-radius köşeleri yuvarlatır.'),
          soru('border-color neyi belirler?', ['Kenarlık rengini', 'Yazı boyutunu', 'Genişliği', 'İç boşluğu'], 0, 'border-color kenarlık rengini belirler.'),
          soru('dashed ne anlama gelir?', ['Kesikli çizgi', 'Düz çizgi', 'Yuvarlak köşe', 'Kalın yazı'], 0, 'dashed kesikli çizgi stilidir.')
        ],
      ),

      Konu(
        baslik: 'CSS Box Model',
        anlatim: '''
CSS Box Model, her HTML elemanının kutu şeklinde değerlendirildiğini açıklar.

Content: İçerik
Padding: İç boşluk
Border: Kenarlık
Margin: Dış boşluk

Bu yapı elemanın sayfadaki kapladığı alanı anlamamızı sağlar.
''',
        kod: '''
.kutu {
    width: 200px;
    padding: 20px;
    border: 5px solid black;
    margin: 10px;
    box-sizing: border-box;
}
''',
        kodAciklamalari: [
          'Content: Elemanın içerik alanıdır.',
          'Padding: İçerik ile kenarlık arasındaki boşluktur.',
          'Border: Kenarlık alanıdır.',
          'Margin: Elemanın dış boşluğudur.',
          'box-sizing: border-box: Padding ve border değerlerini belirtilen genişliğe dahil eder.',
        ],
        alistirma: 'Bir elemana border-box özelliği uygula.',
        alistirmaCevabi: '.kutu { box-sizing: border-box; }',
        sorular: [
          soru('Box Model kaç temel bölümden oluşur?', ['4', '2', '3', '5'], 0, 'Content, padding, border ve margin olmak üzere dört bölüm vardır.'),
          soru('Content ne anlama gelir?', ['İçerik', 'Dış boşluk', 'Kenarlık', 'Arka plan'], 0, 'Content elemanın içerik alanıdır.'),
          soru('Padding hangi iki bölüm arasındadır?', ['İçerik ve kenarlık', 'Kenarlık ve dış boşluk', 'İki farklı eleman', 'Sayfa ve tarayıcı'], 0, 'Padding içerik ile kenarlık arasındadır.'),
          soru('Margin hangi alanı ifade eder?', ['Dış boşluk', 'İçerik', 'Kenarlık', 'Yazı tipi'], 0, 'Margin elemanın dış boşluğudur.'),
          soru('box-sizing: border-box ne sağlar?', ['Padding ve border genişliğe dahil edilir', 'Eleman gizlenir', 'Yazı silinir', 'Renk değişir'], 0, 'border-box toplam genişliği kontrol etmeyi kolaylaştırır.')
        ],
      ),

      Konu(
        baslik: 'CSS Display',
        anlatim: '''
display, HTML elemanlarının sayfada nasıl yer alacağını belirler.

block: Yeni satırdan başlar ve kullanılabilir genişliği kaplar.
inline: İçeriği kadar yer kaplar.
inline-block: Inline gibi yan yana durur, genişlik ve yükseklik alabilir.
none: Elemanı görünmez yapar ve yerini de kaldırır.
''',
        kod: '''
.blok {
    display: block;
}

.satir {
    display: inline;
}

.kutu {
    display: inline-block;
}

.gizli {
    display: none;
}
''',
        kodAciklamalari: [
          'display: Elemanın görüntülenme biçimini belirler.',
          'block: Yeni satırdan başlar.',
          'inline: İçeriği kadar alan kaplar.',
          'inline-block: Yan yana durabilir ve boyut alabilir.',
          'none: Elemanı görünümden kaldırır.',
        ],
        alistirma: 'menu isimli class elemanlarını yan yana göstermek için inline-block kullan.',
        alistirmaCevabi: '.menu { display: inline-block; }',
        sorular: [
          soru('display neyi belirler?', ['Elemanın görüntülenme biçimini', 'Yazı rengini', 'Dosya adını', 'Bağlantı adresini'], 0, 'display elemanın sayfadaki davranışını belirler.'),
          soru('block nasıl davranır?', ['Yeni satırdan başlar', 'Her zaman gizlenir', 'Sadece yazı kadar yer kaplar', 'Resim oluşturur'], 0, 'block elemanlar yeni satırdan başlar.'),
          soru('inline nasıl davranır?', ['İçeriği kadar yer kaplar', 'Her zaman yeni satırdan başlar', 'Elemanı siler', 'Tablo oluşturur'], 0, 'inline elemanlar içerikleri kadar alan kaplar.'),
          soru('display: none ne yapar?', ['Elemanı gizler ve yerini kaldırır', 'Elemanı büyütür', 'Yazıyı kalın yapar', 'Rengi değiştirir'], 0, 'none elemanı sayfa düzeninden kaldırır.'),
          soru('inline-block özelliğinin avantajı nedir?', ['Yan yana durabilir ve boyut alabilir', 'Sadece gizler', 'Dosya açar', 'Metin siler'], 0, 'inline-block hem satır içi davranış hem boyut ayarlama imkanı sunar.')
        ],
      ),

      Konu(
        baslik: 'CSS Position',
        anlatim: '''
position, HTML elemanlarının sayfadaki konumunu belirler.

static: Varsayılan konumlandırmadır.
relative: Normal konumuna göre hareket eder.
absolute: Konumlandırılmış en yakın üst elemana göre yerleşir.
fixed: Ekrana göre sabit kalır.
sticky: Kaydırma durumuna göre yapışkan davranır.
''',
        kod: '''
.kutu1 {
    position: relative;
    top: 10px;
    left: 20px;
}

.kutu2 {
    position: fixed;
    bottom: 10px;
    right: 10px;
}
''',
        kodAciklamalari: [
          'position: Konumlandırma türünü belirler.',
          'relative: Elemanı normal konumuna göre hareket ettirir.',
          'top: Üst yöndeki konumu belirler.',
          'left: Sol yöndeki konumu belirler.',
          'fixed: Elemanı ekrana göre sabitler.',
          'bottom: Alt konumu belirler.',
          'right: Sağ konumu belirler.',
        ],
        alistirma: 'bir elemanı relative konumlandır ve 15 piksel aşağı kaydır.',
        alistirmaCevabi: '.kutu { position: relative; top: 15px; }',
        sorular: [
          soru('position ne işe yarar?', ['Elemanın konumunu belirler', 'Yazı rengini değiştirir', 'Tablo oluşturur', 'Resim ekler'], 0, 'position elemanın sayfadaki konumunu belirler.'),
          soru('Varsayılan position değeri hangisidir?', ['static', 'fixed', 'absolute', 'sticky'], 0, 'static varsayılan konumlandırmadır.'),
          soru('fixed nasıl davranır?', ['Ekrana göre sabit kalır', 'Her zaman gizlenir', 'Yeni satır oluşturur', 'Yazıyı büyütür'], 0, 'fixed elemanı ekran konumuna sabitler.'),
          soru('top özelliği neyi belirler?', ['Üst konumu', 'Yazı rengini', 'Genişliği', 'Kenarlık rengini'], 0, 'top üst yöndeki konumu belirler.'),
          soru('sticky nasıl davranır?', ['Kaydırma sırasında belirli noktada yapışır', 'Her zaman gizlenir', 'Dosya oluşturur', 'Resim ekler'], 0, 'sticky kaydırma sırasında yapışkan konumlandırma sağlar.')
        ],
      ),

      Konu(
        baslik: 'CSS Flexbox',
        anlatim: '''
Flexbox, elemanları satır veya sütun şeklinde düzenlemek için kullanılır.

display: flex; ile etkinleştirilir.

justify-content: Yatay yönde hizalama yapar.
align-items: Dikey yönde hizalama yapar.
flex-direction: Elemanların yönünü belirler.
gap: Elemanlar arasındaki boşluğu ayarlar.
''',
        kod: '''
.kapsayici {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 20px;
}
''',
        kodAciklamalari: [
          'display: flex: Flexbox düzenini etkinleştirir.',
          'justify-content: Elemanları ana eksende hizalar.',
          'align-items: Elemanları çapraz eksende hizalar.',
          'gap: Elemanlar arasındaki boşluğu belirler.',
        ],
        alistirma: 'Bir kapsayıcıdaki elemanları yatayda ortala.',
        alistirmaCevabi: '.kapsayici { display: flex; justify-content: center; }',
        sorular: [
          soru('Flexbox hangi amaçla kullanılır?', ['Elemanları düzenlemek', 'Veritabanı oluşturmak', 'Resim yüklemek', 'Dosya silmek'], 0, 'Flexbox sayfadaki elemanları esnek biçimde düzenler.'),
          soru('Flexbox nasıl etkinleştirilir?', ['display: flex', 'display: none', 'position: fixed', 'font-size: flex'], 0, 'display: flex Flexbox düzenini etkinleştirir.'),
          soru('justify-content ne işe yarar?', ['Ana eksende hizalama yapar', 'Yazı rengini değiştirir', 'Kenarlık oluşturur', 'Elemanı siler'], 0, 'justify-content ana eksende hizalama sağlar.'),
          soru('align-items ne işe yarar?', ['Çapraz eksende hizalama yapar', 'Arka planı değiştirir', 'Yazıyı kalınlaştırır', 'Bağlantı oluşturur'], 0, 'align-items çapraz eksende hizalama yapar.'),
          soru('gap neyi belirler?', ['Elemanlar arasındaki boşluğu', 'Yazı boyutunu', 'Arka plan rengini', 'Kenarlık kalınlığını'], 0, 'gap elemanlar arasındaki mesafeyi belirler.')
        ],
      ),

      Konu(
        baslik: 'CSS Flex Direction',
        anlatim: '''
flex-direction, Flexbox içindeki elemanların hangi yönde sıralanacağını belirler.

row: Yatay sıralama yapar.
column: Dikey sıralama yapar.
row-reverse: Yatay sıralamayı ters çevirir.
column-reverse: Dikey sıralamayı ters çevirir.
''',
        kod: '''
.kapsayici {
    display: flex;
    flex-direction: column;
}

.ters {
    display: flex;
    flex-direction: row-reverse;
}
''',
        kodAciklamalari: [
          'flex-direction: Elemanların sıralanma yönünü belirler.',
          'row: Soldan sağa yatay sıralar.',
          'column: Yukarıdan aşağıya dikey sıralar.',
          'row-reverse: Yatay sırayı ters çevirir.',
          'column-reverse: Dikey sırayı ters çevirir.',
        ],
        alistirma: 'Elemanları dikey sıralamak için gerekli CSS kodunu yaz.',
        alistirmaCevabi: '.kapsayici { display: flex; flex-direction: column; }',
        sorular: [
          soru('flex-direction neyi belirler?', ['Sıralanma yönünü', 'Yazı rengini', 'Kenarlık türünü', 'Arka planı'], 0, 'flex-direction elemanların sıralanma yönünü belirler.'),
          soru('row ne anlama gelir?', ['Yatay', 'Dikey', 'Gizli', 'Sabit'], 0, 'row yatay sıralama yapar.'),
          soru('column ne anlama gelir?', ['Dikey', 'Yatay', 'Ters yatay', 'Gizli'], 0, 'column dikey sıralama yapar.'),
          soru('row-reverse ne yapar?', ['Yatay sıralamayı ters çevirir', 'Elemanları gizler', 'Yazıyı büyütür', 'Arka planı değiştirir'], 0, 'row-reverse yatay sırayı tersine çevirir.'),
          soru('Flexbox hangi değerle etkinleştirilir?', ['display: flex', 'display: block', 'position: relative', 'float: left'], 0, 'Flexbox için display: flex kullanılır.')
        ],
      ),

      Konu(
        baslik: 'CSS Grid',
        anlatim: '''
CSS Grid, web sayfalarını satır ve sütunlardan oluşan bir ızgara düzeninde tasarlamayı sağlar.

display: grid; ile etkinleştirilir.

grid-template-columns: Sütun sayısını ve genişliklerini belirler.
grid-template-rows: Satır yüksekliklerini belirler.
gap: Satır ve sütunlar arasındaki boşluğu ayarlar.
''',
        kod: '''
.kapsayici {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 10px;
}
''',
        kodAciklamalari: [
          'display: grid: Grid düzenini etkinleştirir.',
          'grid-template-columns: Sütunları belirler.',
          'repeat(3, 1fr): Eşit genişlikte üç sütun oluşturur.',
          'gap: Hücreler arasındaki boşluğu ayarlar.',
        ],
        alistirma: 'Üç eşit sütundan oluşan bir Grid düzeni oluştur.',
        alistirmaCevabi: '.kapsayici { display: grid; grid-template-columns: repeat(3, 1fr); }',
        sorular: [
          soru('CSS Grid ne için kullanılır?', ['Satır ve sütun düzeni oluşturmak', 'Veri silmek', 'Ses oynatmak', 'Şifre oluşturmak'], 0, 'Grid iki boyutlu sayfa düzenleri oluşturur.'),
          soru('Grid nasıl etkinleştirilir?', ['display: grid', 'display: flex', 'position: fixed', 'font-size: grid'], 0, 'display: grid Grid düzenini etkinleştirir.'),
          soru('grid-template-columns neyi belirler?', ['Sütunları', 'Yazı tipini', 'Arka planı', 'Kenarlığı'], 0, 'Bu özellik sütun sayısını ve genişliklerini belirler.'),
          soru('repeat(3, 1fr) ne oluşturur?', ['Üç eşit sütun', 'Üç farklı renk', 'Üç satır yazı', 'Üç bağlantı'], 0, 'repeat üç kez aynı sütun ölçüsünü tekrarlar.'),
          soru('gap ne işe yarar?', ['Hücreler arasındaki boşluğu ayarlar', 'Sütunları siler', 'Yazıyı kalınlaştırır', 'Resim ekler'], 0, 'gap Grid hücreleri arasındaki mesafeyi ayarlar.')
        ],
      ),

      Konu(
        baslik: 'CSS Responsive Tasarım',
        anlatim: '''
Responsive tasarım, web sayfalarının farklı ekran boyutlarına uyum sağlamasıdır.

Telefon, tablet ve bilgisayarlarda sayfanın düzgün görünmesine yardımcı olur.

Media Query ile ekran genişliğine göre farklı CSS kuralları yazabiliriz.
''',
        kod: '''
.kutu {
    width: 50%;
}

@media (max-width: 600px) {
    .kutu {
        width: 100%;
    }
}
''',
        kodAciklamalari: [
          'Responsive: Farklı ekranlara uyumlu tasarımdır.',
          '@media: Ekran koşullarına göre CSS uygular.',
          'max-width: 600px: Genişliği 600 piksel veya daha az olan ekranları hedefler.',
          'width: 100%: Bulunduğu alanın tamamını kaplar.',
        ],
        alistirma: 'Ekran genişliği 600 piksel veya daha az olduğunda kutunun genişliğini yüzde 100 yap.',
        alistirmaCevabi: '@media (max-width: 600px) { .kutu { width: 100%; } }',
        sorular: [
          soru('Responsive tasarım ne demektir?', ['Farklı ekranlara uyumlu tasarım', 'Sadece bilgisayarda çalışan tasarım', 'Veritabanı tasarımı', 'Programlama hatası'], 0, 'Responsive tasarım farklı ekran boyutlarına uyum sağlar.'),
          soru('Media Query hangi amaçla kullanılır?', ['Ekran koşullarına göre CSS uygulamak', 'HTML dosyasını silmek', 'Veri tabanı açmak', 'Resim indirmek'], 0, '@media ekran özelliklerine göre CSS kuralları uygular.'),
          soru('max-width: 600px neyi ifade eder?', ['En fazla 600 piksel genişlik', 'En az 600 piksel genişlik', '600 piksel yükseklik', '600 renk'], 0, 'max-width maksimum genişlik sınırını belirtir.'),
          soru('width: 100% ne anlama gelir?', ['Bulunduğu alanın tamamı', '100 piksel', 'Ekranın yarısı', 'Sıfır genişlik'], 0, 'Yüzde 100 bulunduğu alanın tamamını kaplar.'),
          soru('Responsive tasarım hangi cihazlarda önemlidir?', ['Telefon, tablet ve bilgisayarda', 'Sadece yazıcılarda', 'Sadece sunucularda', 'Sadece klavyelerde'], 0, 'Responsive tasarım farklı ekran boyutlarında önemlidir.')
        ],
      ),

      Konu(
        baslik: 'JavaScript Değişkenler',
        anlatim: '''
JavaScript, web sayfalarına etkileşim kazandıran bir programlama dilidir.

Değişkenler veri saklamak için kullanılır.

let: Değeri değiştirilebilen değişken oluşturur.
const: Yeniden değer ataması yapılamayan değişken oluşturur.
var: Eski değişken tanımlama yöntemidir.
''',
        kod: '''
let isim = "Ali";
let yas = 20;

const okul = "Üniversite";

console.log(isim);
console.log(yas);
console.log(okul);
''',
        kodAciklamalari: [
          'let: Değişken tanımlar.',
          'const: Yeniden değer atanamayan değişken tanımlar.',
          'isim: Değişken adıdır.',
          'console.log(): Konsola çıktı verir.',
        ],
        alistirma: 'sehir adında bir değişken oluştur ve içine İstanbul değerini ata.',
        alistirmaCevabi: 'let sehir = "İstanbul";',
        sorular: [
          soru('JavaScript ne için kullanılır?', ['Web sayfalarına etkileşim kazandırmak', 'Sadece tablo çizmek', 'Bilgisayarı temizlemek', 'İşletim sistemi kurmak'], 0, 'JavaScript web sayfalarına etkileşim ve davranış kazandırır.'),
          soru('let ne için kullanılır?', ['Değişken tanımlamak', 'HTML etiketi oluşturmak', 'Resim eklemek', 'CSS seçmek'], 0, 'let değişken tanımlamak için kullanılır.'),
          soru('const ile tanımlanan değişkene yeniden değer atanabilir mi?', ['Hayır', 'Her zaman', 'Sadece CSS ile', 'Sadece HTML ile'], 0, 'const değişkenine yeniden değer atanamaz.'),
          soru('console.log() ne işe yarar?', ['Konsola çıktı verir', 'Sayfayı siler', 'Renk değiştirir', 'Dosya oluşturur'], 0, 'console.log konsola bilgi yazdırır.'),
          soru('var nedir?', ['Eski değişken tanımlama yöntemi', 'Bir CSS rengi', 'HTML başlığı', 'Döngü türü'], 0, 'var JavaScriptte kullanılan eski değişken tanımlama yöntemidir.')
        ],
      ),

      Konu(
        baslik: 'JavaScript Veri Türleri',
        anlatim: '''
JavaScript değişkenleri farklı veri türlerinde değerler saklayabilir.

String: Metin verisi
Number: Sayısal veri
Boolean: true veya false
Undefined: Değer atanmamış değişken
Null: Bilerek boş bırakılmış değer
''',
        kod: '''
let isim = "Ayşe";
let yas = 21;
let aktif = true;
let sonuc;
let bosDeger = null;

console.log(typeof isim);
console.log(typeof yas);
console.log(typeof aktif);
''',
        kodAciklamalari: [
          'String: Metin türüdür.',
          'Number: Sayı türüdür.',
          'Boolean: Doğru veya yanlış değeridir.',
          'Undefined: Değer atanmamış değişkendir.',
          'Null: Bilerek boş bırakılan değerdir.',
          'typeof: Bir değerin veri türünü kontrol eder.',
        ],
        alistirma: 'puan adında 85 değerine sahip bir sayı değişkeni oluştur.',
        alistirmaCevabi: 'let puan = 85;',
        sorular: [
          soru('String hangi veri türüdür?', ['Metin', 'Sayı', 'Mantıksal', 'Boş'], 0, 'String metin verilerini tutar.'),
          soru('Number ne için kullanılır?', ['Sayısal veriler', 'Metinler', 'Resimler', 'Bağlantılar'], 0, 'Number sayısal verileri temsil eder.'),
          soru('Boolean hangi değerleri alır?', ['true ve false', '1 ve 2', 'Ali ve Ayşe', 'null ve undefined'], 0, 'Boolean true veya false değerini alır.'),
          soru('typeof ne işe yarar?', ['Veri türünü kontrol eder', 'Değişkeni siler', 'Sayfayı yeniler', 'CSS ekler'], 0, 'typeof bir değerin türünü öğrenmek için kullanılır.'),
          soru('null ne anlama gelir?', ['Bilerek boş bırakılmış değer', 'Metin', 'Ondalıklı sayı', 'Doğru değer'], 0, 'null bilerek boş bir değer belirtir.')
        ],
      ),

      Konu(
        baslik: 'JavaScript Operatörler',
        anlatim: '''
Operatörler, değişkenler ve değerler üzerinde işlem yapmamızı sağlar.

Aritmetik operatörler:
+ Toplama
- Çıkarma
* Çarpma
/ Bölme
% Mod alma

Karşılaştırma operatörleri:
== Eşitlik kontrolü
=== Değer ve tür eşitliği
!= Eşit değil
> Büyük
< Küçük
''',
        kod: '''
let a = 10;
let b = 3;

console.log(a + b);
console.log(a - b);
console.log(a * b);
console.log(a / b);
console.log(a % b);

console.log(a > b);
console.log(a === b);
''',
        kodAciklamalari: [
          '+: Toplama yapar.',
          '-: Çıkarma yapar.',
          '*: Çarpma yapar.',
          '/: Bölme yapar.',
          '%: Bölme işleminden kalanı verir.',
          '>: Büyük mü diye kontrol eder.',
          '===: Değer ve veri türünü karşılaştırır.',
        ],
        alistirma: 'iki sayı değişkenini çarpıp sonucu console.log ile ekrana yazdır.',
        alistirmaCevabi: 'let a = 5; let b = 4; console.log(a * b);',
        sorular: [
          soru('Toplama operatörü hangisidir?', ['+', '-', '*', '/'], 0, '+ toplama operatörüdür.'),
          soru('Çarpma operatörü hangisidir?', ['*', '+', '/', '%'], 0, '* çarpma operatörüdür.'),
          soru('Mod alma operatörü hangisidir?', ['%', '/', '+', '-'], 0, '% bölümden kalanı verir.'),
          soru('=== operatörü neyi kontrol eder?', ['Değer ve tür eşitliğini', 'Sadece büyüklüğü', 'Sadece metin uzunluğunu', 'Toplamı'], 0, '=== hem değer hem veri türünü karşılaştırır.'),
          soru('10 % 3 işleminin sonucu kaçtır?', ['1', '3', '0', '10'], 0, '10 sayısı 3e bölündüğünde kalan 1 olur.')
        ],
      ),

      Konu(
        baslik: 'JavaScript Koşul İfadeleri',
        anlatim: '''
Koşul ifadeleri, belirli bir duruma göre farklı kodların çalışmasını sağlar.

if: Koşul doğruysa çalışır.
else: Koşul yanlışsa çalışır.
else if: Birden fazla koşul kontrol eder.

Karşılaştırma operatörleri koşullarda sık kullanılır.
''',
        kod: '''
let yas = 20;

if (yas >= 18) {
    console.log("Yetişkin");
} else {
    console.log("Çocuk");
}
''',
        kodAciklamalari: [
          'if: Koşulu kontrol eder.',
          'yas >= 18: Yaşın 18 veya daha büyük olup olmadığını kontrol eder.',
          'console.log: Konsola çıktı verir.',
          'else: if koşulu yanlış olduğunda çalışır.',
        ],
        alistirma: 'puan 50 veya daha büyükse Başarılı, değilse Başarısız yazdır.',
        alistirmaCevabi: '''
let puan = 70;

if (puan >= 50) {
    console.log("Başarılı");
} else {
    console.log("Başarısız");
}
''',
        sorular: [
          soru('if ne için kullanılır?', ['Koşul kontrolü', 'Döngü oluşturma', 'Resim ekleme', 'Değişken silme'], 0, 'if belirli bir koşulun doğru olup olmadığını kontrol eder.'),
          soru('else ne zaman çalışır?', ['if koşulu yanlış olduğunda', 'if koşulu doğru olduğunda', 'Her zaman önce', 'Hiçbir zaman'], 0, 'else if koşulu sağlanmadığında çalışır.'),
          soru('else if ne işe yarar?', ['Birden fazla koşul kontrol eder', 'Değişken oluşturur', 'Sayfayı yeniler', 'Metin siler'], 0, 'else if ek koşulları kontrol etmeyi sağlar.'),
          soru('10 >= 10 sonucu nedir?', ['true', 'false', 'null', 'undefined'], 0, 'Büyük veya eşit karşılaştırması doğrudur.'),
          soru('Koşul doğruysa hangi bölüm çalışır?', ['if', 'else', 'null', 'break'], 0, 'Koşul doğru olduğunda if bloğu çalışır.')
        ],
      ),

      Konu(
        baslik: 'JavaScript Döngüler',
        anlatim: '''
Döngüler, belirli kodların tekrar tekrar çalışmasını sağlar.

for: Tekrar sayısı genellikle belli olduğunda kullanılır.
while: Koşul doğru olduğu sürece çalışır.
do-while: Koşulu kontrol etmeden önce en az bir kez çalışır.
''',
        kod: '''
for (let i = 1; i <= 5; i++) {
    console.log(i);
}

let sayi = 1;

while (sayi <= 3) {
    console.log(sayi);
    sayi++;
}
''',
        kodAciklamalari: [
          'for: Tekrarlı işlem oluşturur.',
          'let i = 1: Sayaç değişkenini başlatır.',
          'i <= 5: Döngünün devam etme koşuludur.',
          'i++: Sayacı bir artırır.',
          'while: Koşul doğru olduğu sürece çalışır.',
          'sayi++: Sayı değişkenini bir artırır.',
        ],
        alistirma: 'for döngüsü kullanarak 1 ile 5 arasındaki sayıları yazdır.',
        alistirmaCevabi: '''
for (let i = 1; i <= 5; i++) {
    console.log(i);
}
''',
        sorular: [
          soru('Döngüler ne işe yarar?', ['Kodları tekrar çalıştırır', 'Dosya siler', 'Renk değiştirir', 'Resim oluşturur'], 0, 'Döngüler aynı işlemleri tekrar etmek için kullanılır.'),
          soru('for döngüsü hangi amaçla kullanılır?', ['Tekrarlı işlemler', 'Sadece renk değiştirme', 'HTML başlığı', 'Dosya indirme'], 0, 'for döngüsü belirli tekrar işlemlerinde kullanılır.'),
          soru('while ne zaman çalışır?', ['Koşul doğru olduğu sürece', 'Sadece bir kez', 'Koşul yanlışken', 'Hiçbir zaman'], 0, 'while koşul doğru olduğu sürece çalışır.'),
          soru('i++ ne anlama gelir?', ['Bir artırma', 'Bir azaltma', 'Çarpma', 'Bölme'], 0, '++ değişkenin değerini bir artırır.'),
          soru('do-while döngüsü en az kaç kez çalışır?', ['1', '0', '2', '5'], 0, 'do-while koşulu kontrol etmeden önce bir kez çalışır.')
        ],
      ),

      Konu(
        baslik: 'JavaScript Fonksiyonlar',
        anlatim: '''
Fonksiyonlar, belirli bir işi yapan kod bloklarıdır.

function anahtar kelimesiyle tanımlanırlar.

Fonksiyonlar çağrıldığında içindeki kodlar çalışır.

return, fonksiyondan değer döndürmek için kullanılır.
''',
        kod: '''
function selamVer() {
    console.log("Merhaba!");
}

selamVer();

function topla(a, b) {
    return a + b;
}

let sonuc = topla(5, 3);
console.log(sonuc);
''',
        kodAciklamalari: [
          'function: Fonksiyon tanımlar.',
          'selamVer: Fonksiyonun adıdır.',
          'selamVer(): Fonksiyonu çağırır.',
          'a ve b: Parametrelerdir.',
          'return: Sonucu geri döndürür.',
          'topla(5, 3): Fonksiyona değer gönderir.',
        ],
        alistirma: 'iki sayıyı toplayan ve sonucu döndüren bir fonksiyon yaz.',
        alistirmaCevabi: '''
function topla(a, b) {
    return a + b;
}

console.log(topla(4, 6));
''',
        sorular: [
          soru('Fonksiyon tanımlamak için hangi kelime kullanılır?', ['function', 'if', 'for', 'while'], 0, 'function fonksiyon tanımlamak için kullanılır.'),
          soru('Fonksiyon nasıl çalıştırılır?', ['Çağrılarak', 'Silinerek', 'Yorum satırı yapılarak', 'Dosya kapatılarak'], 0, 'Fonksiyon adı ve parantez kullanılarak çağrılır.'),
          soru('return ne işe yarar?', ['Değer döndürür', 'Döngü başlatır', 'Renk değiştirir', 'Sayfayı gizler'], 0, 'return fonksiyondan değer döndürür.'),
          soru('Fonksiyona gönderilen değerlere ne denir?', ['Argüman', 'Başlık', 'Etiket', 'Stil'], 0, 'Fonksiyon çağrılırken gönderilen değerlere argüman denir.'),
          soru('topla(5, 3) sonucu kaçtır?', ['8', '2', '15', '53'], 0, '5 ile 3 toplandığında sonuç 8 olur.')
        ],
      ),

      Konu(
        baslik: 'JavaScript Olaylar (Events)',
        anlatim: '''
JavaScript olayları, kullanıcının yaptığı işlemlere tepki vermemizi sağlar.

click: Tıklama olayı
mouseover: Fare elemanın üzerine geldiğinde
mouseout: Fare elemandan ayrıldığında
keydown: Klavyede tuşa basıldığında
submit: Form gönderildiğinde

addEventListener() ile olayları dinleyebiliriz.
''',
        kod: '''
let buton = document.querySelector("#buton");

buton.addEventListener("click", function() {
    alert("Butona tıklandı!");
});
''',
        kodAciklamalari: [
          'querySelector: HTML içinden eleman seçer.',
          '#buton: id değeri buton olan elemanı seçer.',
          'addEventListener: Bir olayı dinler.',
          'click: Tıklama olayıdır.',
          'alert: Ekranda uyarı penceresi gösterir.',
        ],
        alistirma: 'Bir butona tıklandığında konsola Merhaba yazdır.',
        alistirmaCevabi: '''
let buton = document.querySelector("#buton");

buton.addEventListener("click", function() {
    console.log("Merhaba");
});
''',
        sorular: [
          soru('click hangi olayı ifade eder?', ['Tıklama', 'Fareyi uzaklaştırma', 'Sayfa kapatma', 'Yazı yazma'], 0, 'click tıklama olayıdır.'),
          soru('addEventListener ne işe yarar?', ['Olayları dinler', 'Değişken siler', 'Resim ekler', 'CSS dosyası oluşturur'], 0, 'addEventListener belirli olayları dinlemeyi sağlar.'),
          soru('mouseover ne zaman gerçekleşir?', ['Fare elemanın üzerine geldiğinde', 'Butona basıldığında', 'Sayfa kapandığında', 'Form gönderildiğinde'], 0, 'mouseover fare elemanın üzerine geldiğinde gerçekleşir.'),
          soru('alert ne işe yarar?', ['Uyarı penceresi gösterir', 'Döngü oluşturur', 'Değişken tanımlar', 'Renk seçer'], 0, 'alert kullanıcıya uyarı penceresi gösterir.'),
          soru('querySelector ne yapar?', ['HTML elemanı seçer', 'Dosya siler', 'Veritabanı açar', 'Döngüyü durdurur'], 0, 'querySelector CSS seçicisiyle HTML elemanı bulur.')
        ],
      ),

      Konu(
        baslik: 'JavaScript DOM',
        anlatim: '''
DOM, HTML belgesinin JavaScript tarafından erişilebilir bir nesne yapısına dönüştürülmüş halidir.

JavaScript ile HTML elemanlarını seçebilir, içeriklerini ve stillerini değiştirebiliriz.

document.getElementById(): id değerine göre eleman seçer.
document.querySelector(): CSS seçicisiyle eleman seçer.
textContent: Elemanın metnini değiştirir.
innerHTML: Elemanın HTML içeriğini değiştirir.
style: CSS özelliklerini JavaScript ile değiştirmeyi sağlar.
''',
        kod: '''
let baslik = document.getElementById("baslik");

baslik.textContent = "Yeni Başlık";

baslik.style.color = "purple";

let kutu = document.querySelector(".kutu");
kutu.innerHTML = "<strong>Merhaba!</strong>";
''',
        kodAciklamalari: [
          'document: HTML belgesini temsil eder.',
          'getElementById: id değerine göre eleman seçer.',
          'textContent: Metin içeriğini değiştirir.',
          'style.color: Yazı rengini değiştirir.',
          'querySelector: CSS seçicisiyle eleman bulur.',
          'innerHTML: HTML içeriğini değiştirir.',
        ],
        alistirma: 'id değeri mesaj olan elemanın metnini Merhaba Dünya olarak değiştir.',
        alistirmaCevabi: '''
let mesaj = document.getElementById("mesaj");
mesaj.textContent = "Merhaba Dünya";
''',
        sorular: [
          soru('DOM neyi ifade eder?', ['Belge Nesne Modeli', 'Veritabanı Modeli', 'Dosya Yönetim Sistemi', 'CSS Tasarım Modeli'], 0, 'DOM, Document Object Model ifadesinin kısaltmasıdır.'),
          soru('getElementById ne işe yarar?', ['id değerine göre eleman seçer', 'Renk değiştirir', 'Döngü oluşturur', 'Dosya açar'], 0, 'Bu yöntem id değeri verilen HTML elemanını seçer.'),
          soru('textContent neyi değiştirir?', ['Metin içeriğini', 'Kenarlık kalınlığını', 'Dosya adını', 'Sayfa genişliğini'], 0, 'textContent elemanın metnini değiştirir.'),
          soru('style.color ne işe yarar?', ['Yazı rengini değiştirir', 'Yazıyı siler', 'Elemanı gizler', 'Resim ekler'], 0, 'style.color yazı rengini JavaScript ile değiştirir.'),
          soru('querySelector hangi seçicileri kullanabilir?', ['CSS seçicilerini', 'Sadece dosya adlarını', 'Sadece sayıları', 'Sadece renkleri'], 0, 'querySelector CSS seçicileriyle eleman bulabilir.')
           
          
        ],
     ),
    ],
  ),
];





// --------------------------------------------------
// KALICI İLERLEME SİSTEMİ
// --------------------------------------------------

class IlerlemeServisi {
  static const String tamamlananAnahtari = 'tamamlanan_konular';
  static const String puanAnahtari = 'test_puanlari';

  static Future<Set<String>> tamamlananlariGetir() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(tamamlananAnahtari) ?? []).toSet();
  }

  static Future<void> konuTamamla(String anahtar) async {
    final prefs = await SharedPreferences.getInstance();
    final liste = prefs.getStringList(tamamlananAnahtari) ?? [];

    if (!liste.contains(anahtar)) {
      liste.add(anahtar);
      await prefs.setStringList(tamamlananAnahtari, liste);
    }
  }

  static Future<Map<String, int>> puanlariGetir() async {
    final prefs = await SharedPreferences.getInstance();
    final kayit = prefs.getStringList(puanAnahtari) ?? [];

    final Map<String, int> sonuc = {};

    for (final eleman in kayit) {
      final parcalar = eleman.split('|');
      if (parcalar.length == 2) {
        sonuc[parcalar[0]] = int.tryParse(parcalar[1]) ?? 0;
      }
    }

    return sonuc;
  }

  static Future<void> puanKaydet(String anahtar, int puan) async {
    final prefs = await SharedPreferences.getInstance();
    final kayit = prefs.getStringList(puanAnahtari) ?? [];

    kayit.removeWhere((e) => e.startsWith('$anahtar|'));
    kayit.add('$anahtar|$puan');

    await prefs.setStringList(puanAnahtari, kayit);
  }
}

// --------------------------------------------------
// UYGULAMA
// --------------------------------------------------

class QuarlLab extends StatelessWidget {
  const QuarlLab({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quarl Lab',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: arkaPlan,
        colorScheme: ColorScheme.fromSeed(
          seedColor: mor,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: arkaPlan,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        cardColor: kartRengi,
      ),
      home: const AnaSayfa(),
    );
  }
}


// --------------------------------------------------
// ANA SAYFA
// --------------------------------------------------

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  Set<String> tamamlananlar = {};
  Map<String, int> puanlar = {};
  bool yukleniyor = true;

  @override
  void initState() {
    super.initState();
    verileriYukle();
  }

  Future<void> verileriYukle() async {
    final tamamlanan = await IlerlemeServisi.tamamlananlariGetir();
    final puan = await IlerlemeServisi.puanlariGetir();

    if (!mounted) return;

    setState(() {
      tamamlananlar = tamamlanan;
      puanlar = puan;
      yukleniyor = false;
    });
  }

  String konuAnahtari(Ders ders, Konu konu) {
    return '${ders.ad}_${konu.baslik}';
  }

  @override
  Widget build(BuildContext context) {
    if (yukleniyor) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Quarl Lab',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            tooltip: 'İlerlemem',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => IlerlemeSayfasi(
                    tamamlananlar: tamamlananlar,
                    puanlar: puanlar,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: verileriYukle,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'Kodlamayı öğrenmeye başla.',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Konu anlatımlarını incele, alıştırmaları çöz ve kendini test et.',
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 24),

            const Text(
              'Eğitim Alanları',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            ...dersler.map((ders) {
              final toplam = ders.konular.length;
              final biten = ders.konular.where((konu) {
                return tamamlananlar.contains(konuAnahtari(ders, konu));
              }).length;

              return Card(
                color: kartRengi,
                margin: const EdgeInsets.only(bottom: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(15),
                  leading: CircleAvatar(
                    backgroundColor: mor.withValues(alpha: 0.18),
                    child: Icon(ders.ikon, color: mor),
                  ),
                  title: Text(
                    ders.ad,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 5),
                      Text(ders.aciklama),
                      const SizedBox(height: 10),
                      LinearProgressIndicator(
                        value: toplam == 0 ? 0 : biten / toplam,
                        backgroundColor: Colors.white12,
                        color: mor,
                      ),
                      const SizedBox(height: 5),
                      Text('$biten / $toplam konu tamamlandı'),
                    ],
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: mor,
                    size: 17,
                  ),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DersSayfasi(
                          ders: ders,
                          tamamlananlar: tamamlananlar,
                          puanlar: puanlar,
                        ),
                      ),
                    );
                    verileriYukle();
                  },
                ),
              );
            }),

            const SizedBox(height: 20),
            const Text(
              'Öğrenme sırası',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            bilgiKarti(
              Icons.menu_book,
              '1. Konu anlatımı',
              'Önce konuyu öğren ve örnekleri incele.',
            ),
            bilgiKarti(
              Icons.edit_note,
              '2. Alıştırma',
              'Öğrendiğin bilgileri kendin uygula.',
            ),
            bilgiKarti(
              Icons.quiz,
              '3. Test',
              'Soruları çöz ve sonuçlarını değerlendir.',
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------------------------------------
// DERS SAYFASI
// --------------------------------------------------

class DersSayfasi extends StatelessWidget {
  final Ders ders;
  final Set<String> tamamlananlar;
  final Map<String, int> puanlar;

  const DersSayfasi({
    super.key,
    required this.ders,
    required this.tamamlananlar,
    required this.puanlar,
  });

  String anahtar(Konu konu) => '${ders.ad}_${konu.baslik}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ders.ad)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            ders.aciklama,
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 20),

          ...List.generate(ders.konular.length, (index) {
            final konu = ders.konular[index];
            final key = anahtar(konu);
            final tamamlandi = tamamlananlar.contains(key);

            return Card(
              color: kartRengi,
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: mor.withValues(alpha: 0.18),
                  child: Text('${index + 1}'),
                ),
                title: Text(konu.baslik),
                subtitle: Text(
                  tamamlandi ? 'Konu tamamlandı' : 'Öğrenmeye başla',
                ),
                trailing: Icon(
                  tamamlandi ? Icons.check_circle : Icons.arrow_forward_ios,
                  color: tamamlandi ? Colors.greenAccent : mor,
                  size: 18,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => KonuSayfasi(
                        ders: ders,
                        konu: konu,
                        tamamlananlar: tamamlananlar,
                        puanlar: puanlar,
                      ),
                    ),
                  );
                },
              ),
            );
          }),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// KONU SAYFASI
// --------------------------------------------------

class KonuSayfasi extends StatelessWidget {
  final Ders ders;
  final Konu konu;
  final Set<String> tamamlananlar;
  final Map<String, int> puanlar;

  const KonuSayfasi({
    super.key,
    required this.ders,
    required this.konu,
    required this.tamamlananlar,
    required this.puanlar,
  });

  String get anahtar => '${ders.ad}_${konu.baslik}';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(konu.baslik)),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          bilgiKarti(
            Icons.menu_book,
            'Konu Anlatımı',
            konu.anlatim,
          ),
          const SizedBox(height: 15),

          const Text(
            'Örnek Kod',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          kodKarti(konu.kod),
          const SizedBox(height: 15),

          const Text(
            'Satırların Açıklaması',
            style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          ...konu.kodAciklamalari.map((aciklama) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle, color: mor, size: 18),
                  const SizedBox(width: 9),
                  Expanded(child: Text(aciklama)),
                ],
              ),
            );
          }),

          const SizedBox(height: 20),

          Card(
            color: kartRengi,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Alıştırma',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(konu.alistirma),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: mor,
                      foregroundColor: Colors.black,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AlistirmaSayfasi(konu: konu),
                        ),
                      );
                    },
                    icon: const Icon(Icons.edit),
                    label: const Text('Alıştırmayı çöz'),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          Card(
            color: kartRengi,
            child: ListTile(
              leading: const Icon(Icons.quiz, color: mor),
              title: const Text('Konu Testi'),
              subtitle: Text('${konu.sorular.length} örnek soru'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TestSayfasi(
                      ders: ders,
                      konu: konu,
                      anahtar: anahtar,
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 15),

          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: mor,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.all(15),
            ),
            onPressed: () async {
              await IlerlemeServisi.konuTamamla(anahtar);
              tamamlananlar.add(anahtar);

              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Konu tamamlandı olarak kaydedildi.'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.check),
            label: const Text('Konuyu tamamlandı olarak işaretle'),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// ALIŞTIRMA SAYFASI
// --------------------------------------------------

class AlistirmaSayfasi extends StatefulWidget {
  final Konu konu;

  const AlistirmaSayfasi({
    super.key,
    required this.konu,
  });

  @override
  State<AlistirmaSayfasi> createState() => _AlistirmaSayfasiState();
}

class _AlistirmaSayfasiState extends State<AlistirmaSayfasi> {
  final TextEditingController cevapController = TextEditingController();
  bool kontrolEdildi = false;
  bool dogru = false;

  @override
  void dispose() {
    cevapController.dispose();
    super.dispose();
  }

  String duzenle(String metin) {
    return metin
        .replaceAll(' ', '')
        .replaceAll('\n', '')
        .replaceAll('\r', '')
        .replaceAll(';', '')
        .toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Alıştırma')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Text(
            widget.konu.alistirma,
            style: const TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: cevapController,
            maxLines: 6,
            decoration: InputDecoration(
              hintText: 'Cevabını buraya yaz...',
              filled: true,
              fillColor: kartRengi,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: mor,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.all(15),
            ),
            onPressed: () {
              setState(() {
                dogru = duzenle(cevapController.text) ==
                    duzenle(widget.konu.alistirmaCevabi);
                kontrolEdildi = true;
              });
            },
            child: const Text('Cevabımı kontrol et'),
          ),
          if (kontrolEdildi) ...[
            const SizedBox(height: 20),
            Card(
              color: kartRengi,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dogru ? 'Doğru cevap!' : 'Tekrar incele.',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: dogru ? Colors.greenAccent : Colors.orangeAccent,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text('Örnek cevap:'),
                    const SizedBox(height: 5),
                    SelectableText(widget.konu.alistirmaCevabi),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// --------------------------------------------------
// TEST SAYFASI
// --------------------------------------------------

class TestSayfasi extends StatefulWidget {
  final Ders ders;
  final Konu konu;
  final String anahtar;

  const TestSayfasi({
    super.key,
    required this.ders,
    required this.konu,
    required this.anahtar,
  });

  @override
  State<TestSayfasi> createState() => _TestSayfasiState();
}

class _TestSayfasiState extends State<TestSayfasi> {
  int soruIndex = 0;
  int dogruSayisi = 0;
  int? secilenCevap;
  bool cevapKontrolEdildi = false;
  bool testBitti = false;

  void cevabiKontrolEt() {
    if (secilenCevap == null) return;

    final mevcutSoru = widget.konu.sorular[soruIndex];

    setState(() {
      cevapKontrolEdildi = true;

      if (secilenCevap == mevcutSoru.dogruCevap) {
        dogruSayisi++;
      }
    });
  }

  Future<void> sonrakiSoru() async {
    if (soruIndex < widget.konu.sorular.length - 1) {
      setState(() {
        soruIndex++;
        secilenCevap = null;
        cevapKontrolEdildi = false;
      });
    } else {
      final puan = ((dogruSayisi / widget.konu.sorular.length) * 100).round();

      await IlerlemeServisi.puanKaydet(widget.anahtar, puan);

      setState(() {
        testBitti = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (testBitti) {
      final yanlis = widget.konu.sorular.length - dogruSayisi;
      final yuzde =
          ((dogruSayisi / widget.konu.sorular.length) * 100).round();

      return Scaffold(
        appBar: AppBar(title: const Text('Test Sonucu')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.emoji_events,
                  color: mor,
                  size: 75,
                ),
                const SizedBox(height: 18),
                const Text(
                  'Test Tamamlandı!',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '$yuzde%',
                  style: const TextStyle(
                    color: mor,
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('Başarı yüzdesi'),
                const SizedBox(height: 20),
                sonucSatiri('Doğru cevap', '$dogruSayisi'),
                sonucSatiri('Yanlış cevap', '$yanlis'),
                sonucSatiri('Toplam soru', '${widget.konu.sorular.length}'),
                const SizedBox(height: 25),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mor,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Konuya dön'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final mevcutSoru = widget.konu.sorular[soruIndex];

    return Scaffold(
      appBar: AppBar(title: const Text('Konu Testi')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          LinearProgressIndicator(
            value: (soruIndex + 1) / widget.konu.sorular.length,
            color: mor,
            backgroundColor: Colors.white12,
          ),
          const SizedBox(height: 15),
          Text(
            'Soru ${soruIndex + 1} / ${widget.konu.sorular.length}',
            style: const TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 20),
          Text(
            mevcutSoru.soru,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          ...List.generate(mevcutSoru.secenekler.length, (index) {
            final secili = secilenCevap == index;
            final dogruSecenek = mevcutSoru.dogruCevap == index;

            Color renk = kartRengi;

            if (cevapKontrolEdildi && dogruSecenek) {
              renk = Colors.green.withValues(alpha: 0.3);
            } else if (cevapKontrolEdildi && secili && !dogruSecenek) {
              renk = Colors.red.withValues(alpha: 0.3);
            } else if (secili) {
              renk = mor.withValues(alpha: 0.3);
            }

            return Card(
              color: renk,
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                title: Text(mevcutSoru.secenekler[index]),
                leading: Radio<int>(
                  value: index,
                  groupValue: secilenCevap,
                  activeColor: mor,
                  onChanged: cevapKontrolEdildi
                      ? null
                      : (value) {
                          setState(() {
                            secilenCevap = value;
                          });
                        },
                ),
                onTap: cevapKontrolEdildi
                    ? null
                    : () {
                        setState(() {
                          secilenCevap = index;
                        });
                      },
              ),
            );
          }),

          if (cevapKontrolEdildi) ...[
            const SizedBox(height: 12),
            Card(
              color: kartRengi,
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      secilenCevap == mevcutSoru.dogruCevap
                          ? 'Doğru cevap!'
                          : 'Yanlış cevap.',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: secilenCevap == mevcutSoru.dogruCevap
                            ? Colors.greenAccent
                            : Colors.orangeAccent,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(mevcutSoru.aciklama),
                  ],
                ),
              ),
            ),
          ],

          const SizedBox(height: 15),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: mor,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.all(15),
            ),
            onPressed: cevapKontrolEdildi
                ? sonrakiSoru
                : secilenCevap == null
                    ? null
                    : cevabiKontrolEt,
            child: Text(
              cevapKontrolEdildi
                  ? soruIndex == widget.konu.sorular.length - 1
                      ? 'Sonuçları gör'
                      : 'Sonraki soru'
                  : 'Cevabı kontrol et',
            ),
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// İLERLEME SAYFASI
// --------------------------------------------------

class IlerlemeSayfasi extends StatelessWidget {
  final Set<String> tamamlananlar;
  final Map<String, int> puanlar;

  const IlerlemeSayfasi({
    super.key,
    required this.tamamlananlar,
    required this.puanlar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('İlerlemem')),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          Card(
            color: kartRengi,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  const Icon(Icons.school, color: mor, size: 45),
                  const SizedBox(height: 10),
                  const Text(
                    'Tamamlanan Konular',
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${tamamlananlar.length}',
                    style: const TextStyle(
                      color: mor,
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Test Sonuçların',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          if (puanlar.isEmpty)
            const Text(
              'Henüz tamamlanmış bir test bulunmuyor.',
              style: TextStyle(color: Colors.white70),
            ),

          ...puanlar.entries.map((entry) {
            return Card(
              color: kartRengi,
              child: ListTile(
                title: Text(entry.key.replaceAll('_', ' - ')),
                trailing: Text(
                  '%${entry.value}',
                  style: const TextStyle(
                    color: mor,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// ORTAK TASARIM BİLEŞENLERİ
// --------------------------------------------------

Widget bilgiKarti(IconData ikon, String baslik, String aciklama) {
  return Card(
    color: kartRengi,
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(ikon, color: mor),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  baslik,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            aciklama,
            style: const TextStyle(
              color: acikYazi,
              height: 1.5,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget kodKarti(String kod) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: const Color(0xFF090B18),
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: mor.withValues(alpha: 0.3)),
    ),
    child: SelectableText(
      kod,
      style: const TextStyle(
        fontFamily: 'monospace',
        fontSize: 13,
        height: 1.6,
        color: Color(0xFFD6CBFF),
      ),
    ),
  );
}

Widget sonucSatiri(String baslik, String deger) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(baslik),
        Text(
          deger,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}