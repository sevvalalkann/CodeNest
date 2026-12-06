import 'package:flutter/material.dart';
import '../models/ders.dart';

final Ders sqlDersi = Ders(
  ad: 'SQL',
  aciklama: 'Veritabanı ve SQL sorgulama dili',
  ikon: Icons.storage,
  konular: [
    Konu(
      baslik: '1. Veritabanı Nedir?',
      anlatim: '''
Veritabanı, bilgilerin düzenli bir şekilde saklandığı sistemdir.

Örneğin bir okulun öğrenci bilgileri, notları ve ders kayıtları veritabanında tutulabilir.

Veritabanı sayesinde bilgilere kolayca ulaşabilir, yeni bilgiler ekleyebilir ve mevcut bilgileri değiştirebiliriz.

SQL, veritabanlarıyla iletişim kurmamızı sağlayan bir dildir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Örnek öğrenci tablosu',
          kod: '''
Ogrenci
----------------
No    Ad       Yas
1     Ayşe     20
2     Mehmet   21
3     Zeynep   19
''',
          aciklama: 'Bu örnekte öğrencilerin numara, ad ve yaş bilgileri bir tabloda saklanmaktadır.',
          cikti: '3 öğrenci kaydı bulunan bir tablo.',
        ),
      ],
      alistirmalar: [
        'Veritabanı hangi amaçla kullanılır?',
        'Okul sisteminde hangi bilgiler saklanabilir?',
      ],
      sorular: [
        Soru(
          soruMetni: 'Veritabanının temel amacı nedir?',
          secenekler: [
            'Oyun geliştirmek',
            'Bilgileri düzenli saklamak',
            'Bilgisayarı kapatmak',
            'Resim çizmek',
          ],
          dogruCevap: 1,
          aciklama: 'Veritabanları bilgileri düzenli saklamak ve yönetmek için kullanılır.',
          
        ),
        Soru(
          soruMetni: 'SQL hangi amaçla kullanılır?',
          secenekler: [
            'Veritabanlarıyla iletişim kurmak',
            'Video düzenlemek',
            'İşletim sistemi kurmak',
            'Web tasarımı yapmak',
          ],
          dogruCevap: 0,
          aciklama: 'SQL, veritabanlarında veri sorgulamak ve yönetmek için kullanılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Veritabanı Kavramı',
          gorev: 'Bir okul veritabanında Ogrenci tablosunun ne işe yaradığını açıklayan bir SQL yorumu yaz.',
          ipucu: 'SQL yorumları -- işaretiyle başlar.',
          baslangicKodu: '-- Buraya açıklamanı yaz',
          beklenenCikti: '-- Ogrenci tablosu okulun öğrenci bilgilerini saklar.',
        ),
      ],
    ),

    Konu(
      baslik: '2. Veritabanı Türleri',
      anlatim: '''
Veritabanları farklı türlerde olabilir.

İlişkisel veritabanlarında bilgiler tablolar içerisinde tutulur. Tablolar arasında ilişkiler kurulabilir.

MySQL, PostgreSQL, Microsoft SQL Server ve SQLite ilişkisel veritabanı sistemlerine örnektir.

Bu derste ağırlıklı olarak ilişkisel veritabanlarını öğreneceğiz.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Veritabanı sistemleri',
          kod: '''
MySQL
PostgreSQL
SQL Server
SQLite
''',
          aciklama: 'Bunlar farklı ilişkisel veritabanı yönetim sistemleridir.',
          cikti: 'Dört farklı veritabanı sistemi.',
        ),
      ],
      alistirmalar: [
        'İlişkisel veritabanı ne demektir?',
        'İki veritabanı sistemi örneği veriniz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'Hangisi bir veritabanı yönetim sistemidir?',
          secenekler: ['Photoshop', 'MySQL', 'PowerPoint', 'Paint'],
          dogruCevap: 1,
          aciklama: 'MySQL ilişkisel veritabanı yönetim sistemidir.',
        ),
        Soru(
          soruMetni: 'İlişkisel veritabanlarında veriler genellikle nerede tutulur?',
          secenekler: ['Tablolarda', 'Slaytlarda', 'Videolarda', 'Klasör resimlerinde'],
          dogruCevap: 0,
          aciklama: 'İlişkisel veritabanlarında veriler satır ve sütunlardan oluşan tablolarda tutulur.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Veritabanı Sistemleri',
          gorev: 'MySQL ve PostgreSQL isimlerini SQL yorum satırında yaz.',
          ipucu: 'Yorum satırı -- ile başlar.',
          baslangicKodu: '-- Veritabanı sistemlerini yaz',
          beklenenCikti: '-- MySQL ve PostgreSQL',
        ),
      ],
    ),

    Konu(
      baslik: '3. Tablo, Satır ve Sütun',
      anlatim: '''
İlişkisel veritabanlarında bilgiler tablolarda saklanır.

Tablo: Bilgilerin tutulduğu yapıdır.

Satır: Bir kaydı temsil eder. Örneğin bir öğrenciye ait bilgiler.

Sütun: Bilginin türünü belirtir. Örneğin öğrenci adı veya yaşı.

Bir öğrenci tablosunda her öğrenci ayrı bir satırda bulunur.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Öğrenci tablosu',
          kod: '''
No | Ad     | Bolum
1  | Ayşe   | BST
2  | Mehmet | Yazılım
3  | Zeynep | Bilgisayar
''',
          aciklama: 'Her satır bir öğrenciyi, her sütun ise öğrencinin bir özelliğini gösterir.',
          cikti: '3 satır ve 3 sütundan oluşan tablo.',
        ),
      ],
      alistirmalar: [
        'Tablodaki bir satır neyi temsil eder?',
        'Öğrenci tablosuna eklenebilecek iki sütun yazınız.',
      ],
      sorular: [
        Soru(
          soruMetni: 'Tablodaki her bir kayıt ne ile gösterilir?',
          secenekler: ['Sütun', 'Satır', 'Veritabanı', 'Sorgu'],
          dogruCevap: 1,
          aciklama: 'Her satır tablodaki bir kaydı temsil eder.',
        ),
        Soru(
          soruMetni: 'Öğrenci tablosunda Ad bilgisi nedir?',
          secenekler: ['Satır', 'Tablo', 'Sütun', 'Veritabanı'],
          dogruCevap: 2,
          aciklama: 'Ad, tablodaki bir sütundur.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Öğrenci Tablosu',
          gorev: 'Ogrenci adında No ve Ad sütunlarından oluşan bir tablo oluştur.',
          ipucu: 'CREATE TABLE komutunu kullan.',
          baslangicKodu: 'CREATE TABLE Ogrenci (\n  \n);',
          beklenenCikti: 'Ogrenci tablosu oluşturulur.',
        ),
      ],
    ),

    Konu(
      baslik: '4. SQL Nedir?',
      anlatim: '''
SQL, Structured Query Language ifadesinin kısaltmasıdır.

Türkçede Yapılandırılmış Sorgulama Dili olarak bilinir.

SQL ile veritabanına yeni kayıt ekleyebilir, kayıtları listeleyebilir, güncelleyebilir ve silebiliriz.

SQL bir programlama dilinden ziyade veritabanı sorgulama dilidir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Basit SQL sorgusu',
          kod: '''
SELECT * FROM Ogrenci;
''',
          aciklama: 'SELECT komutu Ogrenci tablosundaki kayıtları görüntüler.',
          cikti: 'Ogrenci tablosundaki bütün kayıtlar.',
        ),
      ],
      alistirmalar: [
        'SQL açılımını yazınız.',
        'SQL ile yapılabilecek üç işlem belirtiniz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'SQL ifadesinin açılımı nedir?',
          secenekler: [
            'Simple Question Language',
            'Structured Query Language',
            'System Quick Language',
            'Standard Quality List',
          ],
          dogruCevap: 1,
          aciklama: 'SQL, Structured Query Language ifadesinin kısaltmasıdır.',
        ),
        Soru(
          soruMetni: 'SQL en çok hangi alanda kullanılır?',
          secenekler: [
            'Veritabanı işlemlerinde',
            'Video montajında',
            'Fotoğraf düzenlemede',
            'Ses kaydında',
          ],
          dogruCevap: 0,
          aciklama: 'SQL veritabanı işlemlerinde kullanılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'İlk SQL Sorgun',
          gorev: 'Ogrenci tablosundaki bütün kayıtları listele.',
          ipucu: 'SELECT * FROM tablo_adi;',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Ogrenci tablosundaki bütün kayıtlar listelenir.',
        ),
      ],
    ),

    Konu(
      baslik: '5. SQL Komut Grupları',
      anlatim: '''
SQL komutları kullanım amaçlarına göre gruplara ayrılır.

DDL: Veritabanı yapısını oluşturur ve değiştirir.
Örnek: CREATE, ALTER, DROP.

DML: Veriler üzerinde işlem yapar.
Örnek: INSERT, UPDATE, DELETE.

DQL: Verileri sorgular.
Örnek: SELECT.

DCL: Yetkilendirme işlemlerinde kullanılır.
Örnek: GRANT, REVOKE.

TCL: İşlemlerin yönetilmesini sağlar.
Örnek: COMMIT, ROLLBACK.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'CREATE örneği',
          kod: '''
CREATE TABLE Ogrenci (
  No INT,
  Ad VARCHAR(50)
);
''',
          aciklama: 'CREATE TABLE komutu yeni bir tablo oluşturur.',
          cikti: 'Ogrenci adında yeni bir tablo oluşturulur.',
        ),
      ],
      alistirmalar: [
        'DDL komutlarından iki tane yazınız.',
        'SELECT hangi komut grubunda değerlendirilir?',
      ],
      sorular: [
        Soru(
          soruMetni: 'CREATE komutu hangi gruptadır?',
          secenekler: ['DML', 'DQL', 'DDL', 'TCL'],
          dogruCevap: 2,
          aciklama: 'CREATE, veritabanı nesneleri oluşturduğu için DDL grubundadır.',
        ),
        Soru(
          soruMetni: 'SELECT komutunun amacı nedir?',
          secenekler: [
            'Tablo silmek',
            'Verileri sorgulamak',
            'Kullanıcı oluşturmak',
            'Veritabanını kapatmak',
          ],
          dogruCevap: 1,
          aciklama: 'SELECT, tablolardaki verileri sorgulamak için kullanılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Tablo Oluşturma',
          gorev: 'Kitap adında bir tablo oluştur. Tablo içerisinde KitapNo ve KitapAdi sütunları olsun.',
          ipucu: 'CREATE TABLE ve VARCHAR komutlarını kullan.',
          baslangicKodu: 'CREATE TABLE ',
          beklenenCikti: 'Kitap tablosu oluşturulur.',
        ),
      ],
    ),

    // 6. KONU: SELECT KOMUTU
    Konu(
      baslik: 'SELECT Komutu',
      anlatim: '''
SELECT komutu, veritabanındaki tablolardan veri görüntülemek için kullanılır.

Bir tablodaki bütün sütunları görüntülemek için yıldız (*) işareti kullanılır.

Temel yazımı:
SELECT * FROM tablo_adi;

SELECT verileri görüntüler.
FROM ise verilerin hangi tablodan alınacağını belirtir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Bütün sütunları görüntüleme',
          kod: '''
SELECT * FROM Ogrenci;
''',
          aciklama: 'Ogrenci tablosundaki bütün sütunları ve kayıtları getirir.',
          cikti: '''
OgrenciNo | Ad | Bolum
1         | Ali | BST
2         | Ayşe | Yazılım
3         | Mehmet | Bilgisayar
''',
        ),
        OrnekKod(
          baslik: 'Ders tablosunu görüntüleme',
          kod: '''
SELECT * FROM Ders;
''',
          aciklama: 'Ders tablosundaki bütün kayıtları listeler.',
          cikti: '''
DersNo | DersAdi
1      | SQL
2      | C Programlama
3      | Web Tasarımı
''',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundaki bütün verileri görüntüleyen SQL sorgusunu yaz.',
        'Kitap tablosundaki bütün kayıtları listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'Bir tablodaki bütün sütunları görüntülemek için hangi işaret kullanılır?',
          secenekler: ['#', '*', '&', '%'],
          dogruCevap: 1,
          aciklama: 'Yıldız (*) işareti tablodaki bütün sütunları seçer.',
        ),
        Soru(
          soruMetni: 'SELECT komutunun temel amacı nedir?',
          secenekler: [
            'Tablo silmek',
            'Veri görüntülemek',
            'Veritabanı oluşturmak',
            'Tablo adını değiştirmek',
          ],
          dogruCevap: 1,
          aciklama: 'SELECT, tablolardaki verileri sorgulamak ve görüntülemek için kullanılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'SELECT ile Listeleme',
          gorev: 'Ogrenci tablosundaki bütün kayıtları listele.',
          ipucu: 'SELECT * FROM kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Ogrenci tablosundaki bütün kayıtlar listelenir.',
        ),
      ],
    ),

    // 7. KONU: BELİRLİ SÜTUNLARI SEÇME
    Konu(
      baslik: 'Belirli Sütunları Seçme',
      anlatim: '''
Bir tablodaki bütün sütunları görüntülemek zorunda değiliz. İhtiyacımız olan sütunları ayrı ayrı seçebiliriz.

Bunun için SELECT komutundan sonra sütun adlarını yazarız.

Birden fazla sütun seçerken sütun adlarının arasına virgül koyarız.

Örnek:
SELECT Ad, Soyad FROM Ogrenci;

Bu sorgu yalnızca Ad ve Soyad sütunlarını getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'İki sütun seçme',
          kod: '''
SELECT Ad, Soyad
FROM Ogrenci;
''',
          aciklama: 'Ogrenci tablosundan yalnızca Ad ve Soyad sütunlarını getirir.',
          cikti: '''
Ad      | Soyad
Ali     | Yılmaz
Ayşe    | Demir
Mehmet  | Kaya
''',
        ),
        OrnekKod(
          baslik: 'Tek sütun seçme',
          kod: '''
SELECT DersAdi
FROM Ders;
''',
          aciklama: 'Ders tablosundan yalnızca DersAdi sütununu görüntüler.',
          cikti: '''
DersAdi
SQL
C Programlama
Web Tasarımı
''',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundan yalnızca Ad sütununu görüntüleyen sorguyu yaz.',
        'Personel tablosundan Ad, Soyad ve Maas sütunlarını seçen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'Birden fazla sütun seçerken sütun adları arasına ne konur?',
          secenekler: ['Nokta', 'Virgül', 'İki nokta', 'Tire'],
          dogruCevap: 1,
          aciklama: 'Birden fazla sütun adı virgül ile birbirinden ayrılır.',
        ),
        Soru(
          soruMetni: 'SELECT Ad, Soyad FROM Ogrenci sorgusu ne yapar?',
          secenekler: [
            'Bütün sütunları siler',
            'Yalnızca Ad ve Soyad sütunlarını getirir',
            'Yeni öğrenci ekler',
            'Ogrenci tablosunu siler',
          ],
          dogruCevap: 1,
          aciklama: 'Sorgu yalnızca belirtilen iki sütunu görüntüler.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Sütun Seçme',
          gorev: 'Ogrenci tablosundan sadece Ad ve Yas sütunlarını getir.',
          ipucu: 'Sütun isimlerini SELECT kelimesinden sonra yaz.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Ad ve Yas sütunları görüntülenir.',
        ),
      ],
    ),

    // 8. KONU: WHERE İLE KOŞUL BELİRTME
    Konu(
      baslik: 'WHERE ile Koşul Belirtme',
      anlatim: '''
WHERE komutu, sorgulanan veriler arasından belirli bir koşulu sağlayan kayıtları seçmek için kullanılır.

Örneğin yalnızca BST bölümünde okuyan öğrencileri listelemek isteyebiliriz.

Temel yazımı:
SELECT * FROM Ogrenci
WHERE Bolum = 'BST';

Bu sorgu yalnızca Bolum değeri BST olan öğrencileri getirir.

Metin değerleri tek tırnak içine yazılır. Sayısal değerlerde genellikle tırnak kullanılmaz.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Bölüme göre öğrenci seçme',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Bolum = 'BST';
''',
          aciklama: 'Yalnızca BST bölümündeki öğrencileri listeler.',
          cikti: '''
OgrenciNo | Ad | Bolum
1         | Ali | BST
4         | Elif | BST
''',
        ),
        OrnekKod(
          baslik: 'Numaraya göre öğrenci seçme',
          kod: '''
SELECT *
FROM Ogrenci
WHERE OgrenciNo = 2;
''',
          aciklama: 'Öğrenci numarası 2 olan kaydı getirir.',
          cikti: '''
OgrenciNo | Ad | Bolum
2         | Ayşe | Yazılım
''',
        ),
      ],
      alistirmalar: [
        'Bolum değeri Yazılım olan öğrencileri listeleyen sorguyu yaz.',
        'OgrenciNo değeri 5 olan öğrenciyi bulan sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'WHERE komutu ne için kullanılır?',
          secenekler: [
            'Koşul belirlemek',
            'Tablo oluşturmak',
            'Veri silmek',
            'Sütun eklemek',
          ],
          dogruCevap: 0,
          aciklama: 'WHERE, sorguda hangi kayıtların seçileceğini belirleyen koşulu yazar.',
        ),
        Soru(
          soruMetni: "Metin türündeki BST değeri SQL sorgusunda nasıl yazılır?",
          secenekler: [
            'BST',
            '(BST)',
            "'BST'",
            '[BST]',
          ],
          dogruCevap: 2,
          aciklama: 'Metin değerleri SQL sorgularında tek tırnak içinde yazılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Koşullu Sorgulama',
          gorev: 'Ogrenci tablosunda yaşı 20 olan öğrencileri listele.',
          ipucu: 'WHERE Yas = 20 koşulunu kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Yaşı 20 olan öğrenciler listelenir.',
        ),
      ],
    ),

    // 9. KONU: KARŞILAŞTIRMA OPERATÖRLERİ
    Konu(
      baslik: 'Karşılaştırma Operatörleri',
      anlatim: '''
WHERE koşullarında değerleri karşılaştırmak için operatörler kullanılır.

Temel karşılaştırma operatörleri:

=  Eşittir
<> Eşit değildir
>  Büyüktür
<  Küçüktür
>= Büyük veya eşittir
<= Küçük veya eşittir

Örneğin:
SELECT * FROM Ogrenci
WHERE Yas >= 20;

Bu sorgu yaşı 20 veya daha büyük olan öğrencileri getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Büyüktür operatörü',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Yas > 20;
''',
          aciklama: 'Yaşı 20 değerinden büyük olan öğrencileri getirir. 20 yaşındaki öğrenciler dahil edilmez.',
          cikti: '''
Ad      | Yas
Mehmet  | 22
Elif    | 24
''',
        ),
        OrnekKod(
          baslik: 'Büyük veya eşittir operatörü',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Yas >= 20;
''',
          aciklama: 'Yaşı 20 veya daha büyük olan öğrencileri getirir.',
          cikti: '''
Ad      | Yas
Ayşe    | 20
Mehmet  | 22
Elif    | 24
''',
        ),
      ],
      alistirmalar: [
        'Maasi 30000 değerinden büyük olan personelleri listeleyen sorguyu yaz.',
        'Yasi 18 veya daha küçük olan öğrencileri listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'SQL dilinde eşit değildir anlamına gelen operatör hangisidir?',
          secenekler: ['=', '<>', '>', '<'],
          dogruCevap: 1,
          aciklama: '<> operatörü iki değerin birbirine eşit olmadığını belirtir.',
        ),
        Soru(
          soruMetni: '20 veya daha büyük değerleri seçmek için hangi operatör kullanılır?',
          secenekler: ['>', '<', '>=', '<='],
          dogruCevap: 2,
          aciklama: '>= operatörü hem 20 değerini hem de 20 üzerindeki değerleri kapsar.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Karşılaştırma',
          gorev: 'Notu 70 ve üzeri olan öğrencileri listele.',
          ipucu: 'Büyüktür veya eşittir operatörü >= kullanılır.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Notu 70 ve üzeri olan öğrenciler listelenir.',
        ),
      ],
    ),

    // 10. KONU: AND, OR VE NOT OPERATÖRLERİ
    Konu(
      baslik: 'AND, OR ve NOT Operatörleri',
      anlatim: '''
Bir sorguda birden fazla koşul kullanmak için AND, OR ve NOT operatörlerinden yararlanırız.

AND:
Bütün koşulların doğru olmasını ister.

OR:
Koşullardan en az birinin doğru olması yeterlidir.

NOT:
Belirtilen koşulun tersini seçer.

Örneğin:
WHERE Bolum = 'BST' AND Yas >= 20

Bu sorgu hem BST bölümünde olan hem de yaşı 20 veya daha büyük olan öğrencileri getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'AND operatörü',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Bolum = 'BST' AND Yas >= 20;
''',
          aciklama: 'Hem BST bölümünde olan hem de yaşı en az 20 olan öğrencileri getirir.',
          cikti: '''
Ad      | Bolum | Yas
Ali     | BST   | 21
Elif    | BST   | 24
''',
        ),
        OrnekKod(
          baslik: 'OR ve NOT operatörleri',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Bolum = 'BST' OR Bolum = 'Yazilim';

SELECT *
FROM Ogrenci
WHERE NOT Bolum = 'BST';
''',
          aciklama: 'İlk sorgu BST veya Yazılım bölümündeki öğrencileri, ikinci sorgu ise BST bölümünde olmayan öğrencileri getirir.',
          cikti: '''
İlk sorgu:
Ali - BST
Ayşe - Yazılım

İkinci sorgu:
Ayşe - Yazılım
Mehmet - Bilgisayar
''',
        ),
      ],
      alistirmalar: [
        'Hem BST bölümünde olan hem de yaşı 20 veya üzeri olan öğrencileri listeleyen sorguyu yaz.',
        'Bölümü BST veya Yazılım olan öğrencileri listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'AND operatöründe sonuç alınması için koşullar nasıl olmalıdır?',
          secenekler: [
            'Bütün koşullar doğru olmalıdır',
            'En az bir koşul doğru olmalıdır',
            'Bütün koşullar yanlış olmalıdır',
            'Koşul bulunmamalıdır',
          ],
          dogruCevap: 0,
          aciklama: 'AND operatöründe tüm koşulların doğru olması gerekir.',
        ),
        Soru(
          soruMetni: 'OR operatöründe sonuç alınması için ne yeterlidir?',
          secenekler: [
            'Bütün koşulların yanlış olması',
            'En az bir koşulun doğru olması',
            'Bütün koşulların doğru olması',
            'Hiçbir koşulun bulunmaması',
          ],
          dogruCevap: 1,
          aciklama: 'OR operatöründe koşullardan en az birinin doğru olması yeterlidir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'İki Koşullu Sorgu',
          gorev: 'Bölümü BST ve yaşı 20 olan öğrencileri listele.',
          ipucu: 'İki koşulu AND ile birleştir.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Bölümü BST ve yaşı 20 olan öğrenciler listelenir.',
        ),
      ],
    ),

    // 11. KONU: BETWEEN OPERATÖRÜ
    Konu(
      baslik: 'BETWEEN Operatörü',
      anlatim: '''
BETWEEN, belirli iki değer arasındaki kayıtları seçmek için kullanılır.

Başlangıç ve bitiş değerleri de sonuca dahildir.

Örnek:
SELECT * FROM Ogrenci
WHERE Yas BETWEEN 18 AND 25;

Bu sorgu yaşı 18 ile 25 arasında olan öğrencileri getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Yaş aralığına göre seçim',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Yas BETWEEN 18 AND 25;
''',
          aciklama: 'Yaşı 18 ile 25 arasında olan öğrencileri listeler.',
          cikti: '''
Ad      | Yas
Ali     | 18
Ayşe    | 21
Mehmet  | 25
''',
        ),
        OrnekKod(
          baslik: 'Maaş aralığına göre seçim',
          kod: '''
SELECT *
FROM Personel
WHERE Maas BETWEEN 20000 AND 40000;
''',
          aciklama: 'Maaşı 20000 ile 40000 arasında olan personelleri getirir.',
          cikti: '''
Ad      | Maas
Zeynep  | 25000
Mert    | 35000
''',
        ),
      ],
      alistirmalar: [
        'Yaşı 20 ile 30 arasında olan öğrencileri listeleyen sorguyu yaz.',
        'Fiyatı 100 ile 500 arasında olan ürünleri listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'BETWEEN operatörü ne işe yarar?',
          secenekler: [
            'Verileri siler',
            'İki değer arasındaki kayıtları seçer',
            'Tablo oluşturur',
            'Verileri sıralar',
          ],
          dogruCevap: 1,
          aciklama: 'BETWEEN belirlenen iki sınır arasındaki değerleri seçer.',
        ),
        Soru(
          soruMetni: 'BETWEEN 10 AND 20 koşulunda 10 ve 20 değerleri dahil midir?',
          secenekler: ['Hayır', 'Yalnızca 10 dahil', 'Yalnızca 20 dahil', 'Evet, ikisi de dahil'],
          dogruCevap: 3,
          aciklama: 'BETWEEN başlangıç ve bitiş değerlerini de kapsar.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'OR ile Sorgulama',
          gorev: 'Bölümü BST veya Yazılım olan öğrencileri listele.',
          ipucu: 'İki koşulu OR ile birleştir.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'BST veya Yazılım bölümündeki öğrenciler listelenir.',
        ),
      ],
    ),

    // 12. KONU: IN OPERATÖRÜ
    Konu(
      baslik: 'IN Operatörü',
      anlatim: '''
IN operatörü, bir sütunun birden fazla belirtilen değerden biri olup olmadığını kontrol eder.

Birden fazla OR koşulu yazmak yerine IN kullanabiliriz.

Örnek:
SELECT * FROM Ogrenci
WHERE Bolum IN ('BST', 'Yazilim');

Bu sorgu BST veya Yazılım bölümündeki öğrencileri getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Birden fazla bölüm seçme',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Bolum IN ('BST', 'Yazilim');
''',
          aciklama: 'Bölümü BST veya Yazılım olan öğrencileri listeler.',
          cikti: '''
Ad      | Bolum
Ali     | BST
Ayşe    | Yazilim
Elif    | BST
''',
        ),
        OrnekKod(
          baslik: 'Belirli numaraları seçme',
          kod: '''
SELECT *
FROM Ogrenci
WHERE OgrenciNo IN (1, 3, 5);
''',
          aciklama: 'Öğrenci numarası 1, 3 veya 5 olan kayıtları getirir.',
          cikti: '''
OgrenciNo | Ad
1         | Ali
3         | Mehmet
5         | Elif
''',
        ),
      ],
      alistirmalar: [
        'Bölümü BST, Yazılım veya Bilgisayar olan öğrencileri IN ile listele.',
        'Ürün numarası 2, 4 veya 6 olan ürünleri listele.',
      ],
      sorular: [
        Soru(
          soruMetni: 'IN operatörünün temel amacı nedir?',
          secenekler: [
            'Birden fazla olası değeri kontrol etmek',
            'Tablo silmek',
            'Verileri sıralamak',
            'Yeni sütun eklemek',
          ],
          dogruCevap: 0,
          aciklama: 'IN, bir sütunun verilen değerlerden biri olup olmadığını kontrol eder.',
        ),
        Soru(
          soruMetni: "WHERE Yas IN (18, 20, 22) koşulu ne anlama gelir?",
          secenekler: [
            'Yaşı 18 ile 22 arasındaki herkes',
            'Yaşı yalnızca 18, 20 veya 22 olanlar',
            'Yaşı 22 den büyük olanlar',
            'Yaşı 18 den küçük olanlar',
          ],
          dogruCevap: 1,
          aciklama: 'IN yalnızca parantez içinde belirtilen değerlerle eşleşen kayıtları seçer.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'NOT ile Sorgulama',
          gorev: 'Bölümü BST olmayan öğrencileri listele.',
          ipucu: 'WHERE NOT ifadesini kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'BST bölümünde olmayan öğrenciler listelenir.',
        ),
      ],
    ),

    // 13. KONU: LIKE OPERATÖRÜ
    Konu(
      baslik: 'LIKE Operatörü',
      anlatim: '''
LIKE operatörü metinlerde belirli bir desene göre arama yapar.

İki önemli joker karakter vardır:

% : Sıfır veya daha fazla karakteri temsil eder.
_ : Tek bir karakteri temsil eder.

Örnek:
WHERE Ad LIKE 'A%'

Adı A harfiyle başlayan kayıtları getirir.

WHERE Ad LIKE '%a'

Adı a harfiyle biten kayıtları getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'A harfiyle başlayan isimler',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Ad LIKE 'A%';
''',
          aciklama: 'Adı A harfiyle başlayan öğrencileri getirir.',
          cikti: '''
Ad
Ali
Ayşe
Ahmet
''',
        ),
        OrnekKod(
          baslik: 'İçinde aranan harf bulunan isimler',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Ad LIKE '%e%';
''',
          aciklama: 'Adında e harfi geçen öğrencileri getirir.',
          cikti: '''
Ad
Mehmet
Elif
Zeynep
''',
        ),
      ],
      alistirmalar: [
        'Adı M harfiyle başlayan öğrencileri LIKE kullanarak listele.',
        'Adında "an" ifadesi geçen öğrencileri listele.',
      ],
      sorular: [
        Soru(
          soruMetni: 'LIKE operatörü ne için kullanılır?',
          secenekler: [
            'Metinlerde desen aramak',
            'Tablo oluşturmak',
            'Verileri silmek',
            'Sütunları sıralamak',
          ],
          dogruCevap: 0,
          aciklama: 'LIKE, metin değerlerinde belirli karakter desenlerini arar.',
        ),
        Soru(
          soruMetni: "LIKE 'A%' ifadesi ne anlama gelir?",
          secenekler: [
            'A harfiyle bitenler',
            'A harfiyle başlayanlar',
            'İçinde A olmayanlar',
            'Yalnızca A harfi olanlar',
          ],
          dogruCevap: 1,
          aciklama: 'A% ifadesinde A başlangıçtır, yüzde işareti devamında herhangi bir uzunlukta metin olabileceğini gösterir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Aralık Sorgulama',
          gorev: 'Yaşı 18 ile 25 arasında olan öğrencileri listele.',
          ipucu: 'BETWEEN 18 AND 25 kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Yaşı 18 ile 25 arasındaki öğrenciler listelenir.',
        ),
      ],
    ),

    // 14. KONU: ORDER BY İLE SIRALAMA
    Konu(
      baslik: 'ORDER BY ile Sıralama',
      anlatim: '''
ORDER BY, sorgu sonucundaki kayıtları sıralamak için kullanılır.

ASC: Küçükten büyüğe veya A'dan Z'ye sıralar. Varsayılan sıralama türüdür.

DESC: Büyükten küçüğe veya Z'den A'ya sıralar.

Örnek:
SELECT * FROM Ogrenci
ORDER BY Ad ASC;

Öğrencileri ada göre alfabetik sıralar.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Artan sıralama',
          kod: '''
SELECT *
FROM Ogrenci
ORDER BY Yas ASC;
''',
          aciklama: 'Öğrencileri yaşlarına göre küçükten büyüğe sıralar.',
          cikti: '''
Ad      | Yas
Ali     | 18
Ayşe    | 20
Mehmet  | 23
''',
        ),
        OrnekKod(
          baslik: 'Azalan sıralama',
          kod: '''
SELECT *
FROM Ogrenci
ORDER BY Yas DESC;
''',
          aciklama: 'Öğrencileri yaşlarına göre büyükten küçüğe sıralar.',
          cikti: '''
Ad      | Yas
Mehmet  | 23
Ayşe    | 20
Ali     | 18
''',
        ),
      ],
      alistirmalar: [
        'Öğrencileri numaralarına göre artan sırada listele.',
        'Personelleri maaşlarına göre azalan sırada listele.',
      ],
      sorular: [
        Soru(
          soruMetni: 'ORDER BY komutu ne işe yarar?',
          secenekler: [
            'Verileri sıralar',
            'Verileri siler',
            'Tablo oluşturur',
            'Yeni kayıt ekler',
          ],
          dogruCevap: 0,
          aciklama: 'ORDER BY, sorgu sonucundaki kayıtların sıralanmasını sağlar.',
        ),
        Soru(
          soruMetni: 'Büyükten küçüğe sıralama için hangisi kullanılır?',
          secenekler: ['ASC', 'DESC', 'WHERE', 'LIKE'],
          dogruCevap: 1,
          aciklama: 'DESC azalan sıralama anlamına gelir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'IN ile Sorgulama',
          gorev: 'Bölümü BST, Yazılım veya Bilgisayar olan öğrencileri listele.',
          ipucu: 'IN (' 'BST' ', ' 'Yazılım' ', ' 'Bilgisayar' ') kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Belirtilen üç bölümdeki öğrenciler listelenir.',
        ),
      ],
    ),

    // 15. KONU: DISTINCT İLE TEKRARSIZ KAYITLAR
    Konu(
      baslik: 'DISTINCT ile Tekrarsız Kayıtlar',
      anlatim: '''
DISTINCT, sorgu sonucunda tekrar eden değerleri kaldırarak benzersiz sonuçları gösterir.

Örneğin tabloda birçok öğrenci aynı bölümde olabilir. Bölüm isimlerini tekrar etmeden görmek için DISTINCT kullanırız.

Örnek:
SELECT DISTINCT Bolum
FROM Ogrenci;
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Tekrarsız bölüm listesi',
          kod: '''
SELECT DISTINCT Bolum
FROM Ogrenci;
''',
          aciklama: 'Öğrencilerin bölümlerini tekrar etmeden listeler.',
          cikti: '''
Bolum
BST
Yazilim
Bilgisayar
''',
        ),
        OrnekKod(
          baslik: 'Birden fazla sütunda DISTINCT',
          kod: '''
SELECT DISTINCT Bolum, Sinif
FROM Ogrenci;
''',
          aciklama: 'Bölüm ve sınıf sütunlarının birlikte oluşturduğu tekrar etmeyen kombinasyonları getirir.',
          cikti: '''
Bolum       | Sinif
BST         | 1
BST         | 2
Yazilim     | 1
''',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundaki tekrar etmeyen bölüm isimlerini listele.',
        'Personel tablosundaki farklı departmanları listele.',
      ],
      sorular: [
        Soru(
          soruMetni: 'DISTINCT komutunun amacı nedir?',
          secenekler: [
            'Tekrar eden sonuçları kaldırmak',
            'Verileri silmek',
            'Tabloyu sıralamak',
            'Yeni kayıt eklemek',
          ],
          dogruCevap: 0,
          aciklama: 'DISTINCT sorgu sonucunda benzersiz değerleri gösterir.',
        ),
        Soru(
          soruMetni: 'SELECT DISTINCT Bolum FROM Ogrenci sorgusu ne yapar?',
          secenekler: [
            'Bütün öğrencileri siler',
            'Bölüm isimlerini tekrarsız listeler',
            'Yeni bölüm oluşturur',
            'Öğrencileri numaraya göre sıralar',
          ],
          dogruCevap: 1,
          aciklama: 'DISTINCT, aynı bölüm adının sonuçta tekrar görünmesini engeller.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'LIKE ile Arama',
          gorev: 'Adı A harfiyle başlayan öğrencileri listele.',
          ipucu: 'LIKE ve A% desenini kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Adı A harfiyle başlayan öğrenciler listelenir.',
        ),
      ],
    ),

    // 16. KONU: NULL NEDİR?
    Konu(
      baslik: 'NULL Nedir?',
      anlatim: '''
NULL, veritabanında bir değerin bilinmediğini veya girilmediğini belirtir.

NULL, sıfır (0) veya boş metin ('') ile aynı şey değildir.

Örneğin bir öğrencinin telefon numarası girilmemişse bu alan NULL olabilir.

Önemli: NULL değerini kontrol etmek için = NULL kullanılmaz. IS NULL kullanılır.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'NULL değer örneği',
          kod: '''
-- Telefon numarası girilmemiş öğrenci
OgrenciNo | Ad    | Telefon
1         | Ali   | 5551112233
2         | Ayşe  | NULL
3         | Mehmet| 5554445566
''',
          aciklama: 'Ayşe isimli öğrencinin telefon bilgisi henüz girilmemiştir.',
          cikti: '''
Telefon bilgisi:
Ali: 5551112233
Ayşe: NULL
Mehmet: 5554445566
''',
        ),
        OrnekKod(
          baslik: 'NULL ve sıfır farkı',
          kod: '''
-- Maas değeri 0 olan kayıt: Maaş bilgisi sıfırdır.
-- Maas değeri NULL olan kayıt: Maaş bilgisi bilinmiyor veya girilmemiştir.
''',
          aciklama: 'NULL bir eksik veya bilinmeyen değeri, 0 ise gerçek bir sayısal değeri ifade eder.',
          cikti: '''
Maas
0
NULL
25000
''',
        ),
      ],
      alistirmalar: [
        'NULL değerinin neden sıfırdan farklı olduğunu kendi cümlenle açıkla.',
        'Telefon bilgisi girilmemiş bir öğrenci için hangi değer kullanılır?',
      ],
      sorular: [
        Soru(
          soruMetni: 'NULL neyi ifade eder?',
          secenekler: [
            'Sıfır değerini',
            'Bilinmeyen veya girilmemiş değeri',
            'Boş tabloyu',
            'Negatif sayıyı',
          ],
          dogruCevap: 1,
          aciklama: 'NULL, bir alanın değerinin bilinmediğini veya girilmediğini belirtir.',
        ),
        Soru(
          soruMetni: 'NULL ile 0 arasındaki fark nedir?',
          secenekler: [
            'Hiçbir fark yoktur',
            'NULL metin, 0 tarihtir',
            'NULL bilinmeyen değerdir, 0 sayısal bir değerdir',
            '0 her zaman NULL anlamına gelir',
          ],
          dogruCevap: 2,
          aciklama: '0 gerçek bir sayısal değerdir. NULL ise bilinmeyen veya girilmemiş değeri ifade eder.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Sıralama',
          gorev: 'Öğrencileri yaşlarına göre küçükten büyüğe sırala.',
          ipucu: 'ORDER BY Yas ASC kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Öğrenciler yaşlarına göre artan sırada listelenir.',
        ),
      ],
    ),

    // 17. KONU: IS NULL VE IS NOT NULL
    Konu(
      baslik: 'IS NULL ve IS NOT NULL',
      anlatim: '''
Bir sütundaki NULL değerleri bulmak için IS NULL kullanılır.

NULL olmayan değerleri bulmak için IS NOT NULL kullanılır.

Örnek:
SELECT * FROM Ogrenci
WHERE Telefon IS NULL;

Telefon bilgisi girilmemiş öğrencileri getirir.

SELECT * FROM Ogrenci
WHERE Telefon IS NOT NULL;

Telefon bilgisi bulunan öğrencileri getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'NULL olan kayıtları bulma',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Telefon IS NULL;
''',
          aciklama: 'Telefon bilgisi bulunmayan öğrencileri listeler.',
          cikti: '''
OgrenciNo | Ad
2         | Ayşe
5         | Elif
''',
        ),
        OrnekKod(
          baslik: 'NULL olmayan kayıtları bulma',
          kod: '''
SELECT *
FROM Ogrenci
WHERE Telefon IS NOT NULL;
''',
          aciklama: 'Telefon bilgisi girilmiş öğrencileri listeler.',
          cikti: '''
OgrenciNo | Ad
1         | Ali
3         | Mehmet
''',
        ),
      ],
      alistirmalar: [
        'E-posta bilgisi NULL olan öğrencileri listeleyen sorguyu yaz.',
        'Maaş bilgisi NULL olmayan personelleri listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'NULL olan kayıtları bulmak için hangi ifade kullanılır?',
          secenekler: ['= NULL', 'IS NULL', 'IS EMPTY', 'NOT NULL'],
          dogruCevap: 1,
          aciklama: 'IS NULL, belirtilen sütundaki NULL değerleri bulur.',
        ),
        Soru(
          soruMetni: 'IS NOT NULL ne işe yarar?',
          secenekler: [
            'NULL değerleri siler',
            'Tabloyu boşaltır',
            'NULL olmayan değerleri getirir',
            'Yeni sütun oluşturur',
          ],
          dogruCevap: 2,
          aciklama: 'IS NOT NULL, değeri NULL olmayan kayıtları seçer.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Azalan Sıralama',
          gorev: 'Öğrencileri notlarına göre büyükten küçüğe sırala.',
          ipucu: 'ORDER BY Not DESC kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Öğrenciler notlarına göre azalan sırada listelenir.',
        ),
      ],
    ),

    // 18. KONU: COUNT FONKSİYONU
    Konu(
      baslik: 'COUNT Fonksiyonu',
      anlatim: '''
COUNT, sorgu sonucunda kaç kayıt bulunduğunu saymak için kullanılır.

COUNT(*) tablodaki satırları sayar.

COUNT(SutunAdi) ise belirtilen sütundaki NULL olmayan değerleri sayar.

Örnek:
SELECT COUNT(*) FROM Ogrenci;

Ogrenci tablosundaki toplam satır sayısını verir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Toplam kayıt sayısını bulma',
          kod: '''
SELECT COUNT(*)
FROM Ogrenci;
''',
          aciklama: 'Ogrenci tablosundaki toplam satır sayısını getirir.',
          cikti: '4',
        ),
        OrnekKod(
          baslik: 'NULL olmayan değerleri sayma',
          kod: '''
SELECT COUNT(Telefon)
FROM Ogrenci;
''',
          aciklama: 'Telefon sütununda değeri dolu olan kayıtların sayısını verir.',
          cikti: '3',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundaki toplam kayıt sayısını bulan sorguyu yaz.',
        'Telefon sütununda dolu olan kayıt sayısını bulan sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'Tablodaki toplam satır sayısını saymak için hangisi kullanılır?',
          secenekler: ['COUNT(*)', 'SUM(*)', 'AVG(*)', 'MAX(*)'],
          dogruCevap: 0,
          aciklama: 'COUNT(*) sorgu sonucundaki toplam satır sayısını döndürür.',
        ),
        Soru(
          soruMetni: 'COUNT(SutunAdi) hangi kayıtları sayar?',
          secenekler: [
            'Yalnızca NULL olanları',
            'NULL olmayan değerleri',
            'Sadece metinleri',
            'Sadece sıfırları',
          ],
          dogruCevap: 1,
          aciklama: 'COUNT(SutunAdi) belirtilen sütundaki NULL olmayan kayıtları sayar.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Tekrarsız Kayıtlar',
          gorev: 'Ogrenci tablosundaki tekrarsız bölüm isimlerini listele.',
          ipucu: 'SELECT DISTINCT kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Tekrarsız bölüm isimleri listelenir.',
        ),
      ],
      
    ),
        // 19. KONU: SUM FONKSİYONU
    Konu(
      baslik: 'SUM Fonksiyonu',
      anlatim: '''
SUM, sayısal bir sütundaki değerlerin toplamını hesaplamak için kullanılır.

Örnek:
SELECT SUM(Notu) FROM Ogrenci;

Ogrenci tablosundaki Notu değerlerini toplar.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Notların toplamını bulma',
          kod: '''
SELECT SUM(Notu)
FROM Ogrenci;
''',
          aciklama: 'Bütün öğrencilerin notlarını toplar.',
          cikti: '350',
        ),
        OrnekKod(
          baslik: 'Koşullu toplam hesaplama',
          kod: '''
SELECT SUM(Notu)
FROM Ogrenci
WHERE Bolum = 'Bilgisayar';
''',
          aciklama: 'Bilgisayar bölümündeki öğrencilerin notlarını toplar.',
          cikti: '180',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundaki bütün notların toplamını bulan sorguyu yaz.',
        'Bilgisayar bölümündeki öğrencilerin notlarının toplamını bulan sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'SUM fonksiyonu ne işe yarar?',
          secenekler: [
            'Kayıtları sayar',
            'Değerleri toplar',
            'En büyük değeri bulur',
            'Ortalama hesaplar',
          ],
          dogruCevap: 1,
          aciklama: 'SUM sayısal sütundaki değerlerin toplamını hesaplar.',
        ),
        Soru(
          soruMetni: 'SUM fonksiyonu hangi veri türleri için kullanılır?',
          secenekler: [
            'Sayısal değerler',
            'Sadece metinler',
            'Sadece tarihler',
            'Bütün tablo adları',
          ],
          dogruCevap: 0,
          aciklama: 'SUM sayısal değerlerin toplamını hesaplamak için kullanılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Kayıt Sayısı',
          gorev: 'Ogrenci tablosundaki toplam öğrenci sayısını bul.',
          ipucu: 'COUNT(*) fonksiyonunu kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Öğrenci sayısını gösteren bir sonuç döner.',
        ),
      ],
    ),

    // 20. KONU: AVG FONKSİYONU
    Konu(
      baslik: 'AVG Fonksiyonu',
      anlatim: '''
AVG, sayısal sütundaki değerlerin ortalamasını hesaplar.

Örnek:
SELECT AVG(Notu) FROM Ogrenci;

Öğrencilerin not ortalamasını getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Not ortalamasını bulma',
          kod: '''
SELECT AVG(Notu)
FROM Ogrenci;
''',
          aciklama: 'Öğrencilerin not ortalamasını hesaplar.',
          cikti: '87.5',
        ),
        OrnekKod(
          baslik: 'Koşullu ortalama',
          kod: '''
SELECT AVG(Notu)
FROM Ogrenci
WHERE Bolum = 'Bilgisayar';
''',
          aciklama: 'Bilgisayar bölümündeki öğrencilerin not ortalamasını bulur.',
          cikti: '90',
        ),
      ],
      alistirmalar: [
        'Öğrencilerin not ortalamasını bulan sorguyu yaz.',
        'Bilgisayar bölümündeki öğrencilerin not ortalamasını bulan sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'AVG fonksiyonu neyi hesaplar?',
          secenekler: [
            'Toplamı',
            'Ortalama değeri',
            'En küçük değeri',
            'Kayıt sayısını',
          ],
          dogruCevap: 1,
          aciklama: 'AVG sayısal değerlerin aritmetik ortalamasını hesaplar.',
        ),
        Soru(
          soruMetni: 'AVG(Notu) ifadesi ne anlama gelir?',
          secenekler: [
            'Notların toplamı',
            'Notların ortalaması',
            'En yüksek not',
            'Not sayısı',
          ],
          dogruCevap: 1,
          aciklama: 'AVG(Notu), Notu sütunundaki değerlerin ortalamasını verir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Toplam Hesaplama',
          gorev: 'Ogrenci tablosundaki Not sütununun toplamını hesapla.',
          ipucu: 'SUM(Not) fonksiyonunu kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Not sütunundaki değerlerin toplamı gösterilir.',
        ),
      ],
    ),

    // 21. KONU: MIN FONKSİYONU
    Konu(
      baslik: 'MIN Fonksiyonu',
      anlatim: '''
MIN, bir sütundaki en küçük değeri bulmak için kullanılır.

Örnek:
SELECT MIN(Notu) FROM Ogrenci;

Ogrenci tablosundaki en düşük notu getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'En düşük notu bulma',
          kod: '''
SELECT MIN(Notu)
FROM Ogrenci;
''',
          aciklama: 'Notu sütunundaki en küçük değeri bulur.',
          cikti: '65',
        ),
        OrnekKod(
          baslik: 'En küçük yaşı bulma',
          kod: '''
SELECT MIN(Yas)
FROM Ogrenci;
''',
          aciklama: 'Öğrenciler arasındaki en küçük yaşı getirir.',
          cikti: '18',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundaki en düşük notu bulan sorguyu yaz.',
        'Ogrenci tablosundaki en küçük yaşı bulan sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'MIN fonksiyonu ne işe yarar?',
          secenekler: [
            'En büyük değeri bulur',
            'Toplam hesaplar',
            'En küçük değeri bulur',
            'Ortalama hesaplar',
          ],
          dogruCevap: 2,
          aciklama: 'MIN bir sütundaki en küçük değeri döndürür.',
        ),
        Soru(
          soruMetni: 'MIN(Notu) hangi sonucu verir?',
          secenekler: [
            'En yüksek notu',
            'En düşük notu',
            'Notların toplamını',
            'Notların ortalamasını',
          ],
          dogruCevap: 1,
          aciklama: 'MIN(Notu), Notu sütunundaki en küçük değeri getirir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Ortalama Hesaplama',
          gorev: 'Ogrenci tablosundaki Not sütununun ortalamasını hesapla.',
          ipucu: 'AVG(Not) fonksiyonunu kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Not ortalaması görüntülenir.',
        ),
      ],
    ),

    // 22. KONU: MAX FONKSİYONU
    Konu(
      baslik: 'MAX Fonksiyonu',
      anlatim: '''
MAX, bir sütundaki en büyük değeri bulmak için kullanılır.

Örnek:
SELECT MAX(Notu) FROM Ogrenci;

Ogrenci tablosundaki en yüksek notu getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'En yüksek notu bulma',
          kod: '''
SELECT MAX(Notu)
FROM Ogrenci;
''',
          aciklama: 'Notu sütunundaki en büyük değeri bulur.',
          cikti: '100',
        ),
        OrnekKod(
          baslik: 'En büyük yaşı bulma',
          kod: '''
SELECT MAX(Yas)
FROM Ogrenci;
''',
          aciklama: 'Öğrenciler arasındaki en büyük yaşı getirir.',
          cikti: '25',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundaki en yüksek notu bulan sorguyu yaz.',
        'Ogrenci tablosundaki en büyük yaşı bulan sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'MAX fonksiyonu ne işe yarar?',
          secenekler: [
            'En küçük değeri bulur',
            'Kayıtları siler',
            'En büyük değeri bulur',
            'Ortalama hesaplar',
          ],
          dogruCevap: 2,
          aciklama: 'MAX bir sütundaki en büyük değeri döndürür.',
        ),
        Soru(
          soruMetni: 'MAX(Notu) hangi sonucu verir?',
          secenekler: [
            'En düşük notu',
            'En yüksek notu',
            'Notların toplamını',
            'Not sayısını',
          ],
          dogruCevap: 1,
          aciklama: 'MAX(Notu), Notu sütunundaki en büyük değeri getirir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'En Küçük Değer',
          gorev: 'Ogrenci tablosundaki en düşük notu bul.',
          ipucu: 'MIN(Not) fonksiyonunu kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'En düşük not görüntülenir.',
        ),
      ],
    ),
        // 23. KONU: GROUP BY
    Konu(
      baslik: 'GROUP BY',
      anlatim: '''
GROUP BY, aynı değerlere sahip kayıtları gruplandırmak için kullanılır.

Genellikle COUNT, SUM ve AVG gibi fonksiyonlarla birlikte kullanılır.

Örnek:
SELECT Bolum, COUNT(*)
FROM Ogrenci
GROUP BY Bolum;

Öğrencileri bölümlerine göre gruplandırır ve her bölümde kaç öğrenci olduğunu gösterir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Bölümlere göre öğrenci sayısı',
          kod: '''
SELECT Bolum, COUNT(*)
FROM Ogrenci
GROUP BY Bolum;
''',
          aciklama: 'Her bölümde kaç öğrenci olduğunu gösterir.',
          cikti: 'Bilgisayar - 3',
        ),
        OrnekKod(
          baslik: 'Bölümlere göre not ortalaması',
          kod: '''
SELECT Bolum, AVG(Notu)
FROM Ogrenci
GROUP BY Bolum;
''',
          aciklama: 'Her bölümün not ortalamasını hesaplar.',
          cikti: 'Bilgisayar - 85',
        ),
      ],
      alistirmalar: [
        'Öğrencileri bölümlerine göre gruplandıran sorguyu yaz.',
        'Her bölümdeki öğrenci sayısını bulan sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'GROUP BY ne için kullanılır?',
          secenekler: [
            'Kayıt silmek için',
            'Kayıtları gruplandırmak için',
            'Tablo oluşturmak için',
            'Veri güncellemek için',
          ],
          dogruCevap: 1,
          aciklama: 'GROUP BY aynı değerlere sahip kayıtları gruplandırır.',
        ),
        Soru(
          soruMetni: 'GROUP BY genellikle hangi fonksiyonlarla kullanılır?',
          secenekler: [
            'COUNT ve SUM',
            'DELETE ve UPDATE',
            'CREATE ve DROP',
            'INSERT ve ALTER',
          ],
          dogruCevap: 0,
          aciklama: 'COUNT, SUM ve AVG gibi toplama fonksiyonlarıyla sık kullanılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'En Büyük Değer',
          gorev: 'Ogrenci tablosundaki en yüksek notu bul.',
          ipucu: 'MAX(Not) fonksiyonunu kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'En yüksek not görüntülenir.',
        ),
      ],
    ),

    // 24. KONU: HAVING
    Konu(
      baslik: 'HAVING',
      anlatim: '''
HAVING, GROUP BY ile oluşturulan gruplara koşul koymak için kullanılır.

WHERE tek tek kayıtları filtreler.
HAVING ise grupları filtreler.

Örnek:
SELECT Bolum, COUNT(*)
FROM Ogrenci
GROUP BY Bolum
HAVING COUNT(*) > 2;

İçinde ikiden fazla öğrenci bulunan bölümleri gösterir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Öğrenci sayısı ikiden fazla olan bölümler',
          kod: '''
SELECT Bolum, COUNT(*)
FROM Ogrenci
GROUP BY Bolum
HAVING COUNT(*) > 2;
''',
          aciklama: 'Öğrenci sayısı ikiden fazla olan bölümleri listeler.',
          cikti: 'Bilgisayar - 3',
        ),
        OrnekKod(
          baslik: 'Ortalaması 70 üzeri olan bölümler',
          kod: '''
SELECT Bolum, AVG(Notu)
FROM Ogrenci
GROUP BY Bolum
HAVING AVG(Notu) > 70;
''',
          aciklama: 'Not ortalaması 70 üzerindeki bölümleri gösterir.',
          cikti: 'Bilgisayar - 85',
        ),
      ],
      alistirmalar: [
        'Öğrenci sayısı 2’den fazla olan bölümleri listeleyen sorguyu yaz.',
        'Not ortalaması 70’ten yüksek olan bölümleri listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'HAVING ne için kullanılır?',
          secenekler: [
            'Tablo silmek için',
            'Gruplara koşul koymak için',
            'Yeni kayıt eklemek için',
            'Sütun oluşturmak için',
          ],
          dogruCevap: 1,
          aciklama: 'HAVING, GROUP BY sonucunda oluşan grupları filtreler.',
        ),
        Soru(
          soruMetni: 'WHERE ile HAVING arasındaki temel fark nedir?',
          secenekler: [
            'İkisi tamamen aynıdır',
            'WHERE grupları, HAVING kayıtları filtreler',
            'WHERE kayıtları, HAVING grupları filtreler',
            'İkisi de tablo oluşturur',
          ],
          dogruCevap: 2,
          aciklama: 'WHERE kayıtları, HAVING ise grupları filtrelemek için kullanılır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Gruplama',
          gorev: 'Öğrencileri bölümlerine göre grupla ve her bölümdeki öğrenci sayısını bul.',
          ipucu: 'GROUP BY Bolum ve COUNT(*) kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Her bölümdeki öğrenci sayısı listelenir.',
        ),
      ],
    ),

    // 25. KONU: AS
    Konu(
      baslik: 'AS (Takma Ad)',
      anlatim: '''
AS, tablo veya sütunlara geçici bir isim vermek için kullanılır.

Bu isimlendirmeye alias (takma ad) denir.

Örnek:
SELECT Ad AS OgrenciAdi
FROM Ogrenci;

Sonuç ekranında Ad sütunu OgrenciAdi adıyla görünür.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Sütuna takma ad verme',
          kod: '''
SELECT Ad AS OgrenciAdi
FROM Ogrenci;
''',
          aciklama: 'Ad sütununu sonuç ekranında OgrenciAdi olarak gösterir.',
          cikti: 'OgrenciAdi',
        ),
        OrnekKod(
          baslik: 'Tabloya takma ad verme',
          kod: '''
SELECT o.Ad
FROM Ogrenci AS o;
''',
          aciklama: 'Ogrenci tablosuna o takma adını verir.',
          cikti: 'Ad sütunundaki değerler',
        ),
      ],
      alistirmalar: [
        'Ad sütununa OgrenciAdi takma adını veren sorguyu yaz.',
        'Ogrenci tablosuna o takma adını vererek Ad sütununu listele.',
      ],
      sorular: [
        Soru(
          soruMetni: 'AS komutu ne işe yarar?',
          secenekler: [
            'Kayıt siler',
            'Geçici takma ad verir',
            'Tabloyu siler',
            'Verileri sıralar',
          ],
          dogruCevap: 1,
          aciklama: 'AS, sütunlara veya tablolara geçici isim vermek için kullanılır.',
        ),
        Soru(
          soruMetni: 'SELECT Ad AS Isim sorgusunda sonuç sütununun adı ne olur?',
          secenekler: [
            'Ad',
            'Ogrenci',
            'Isim',
            'SELECT',
          ],
          dogruCevap: 2,
          aciklama: 'AS Isim ifadesi sütunun sonuçtaki görünen adını Isim yapar.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Gruplara Koşul Ekleme',
          gorev: 'En az 3 öğrencisi bulunan bölümleri listele.',
          ipucu: 'GROUP BY ve HAVING COUNT(*) >= 3 kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'En az 3 öğrencisi bulunan bölümler listelenir.',
        ),
      ],
    ),

    // 26. KONU: INSERT INTO
    Konu(
      baslik: 'INSERT INTO',
      anlatim: '''
INSERT INTO, tabloya yeni kayıt eklemek için kullanılır.

Genel kullanım:
INSERT INTO tablo_adi (sutun1, sutun2)
VALUES (deger1, deger2);

Metin değerleri tek tırnak içinde yazılır.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Yeni öğrenci ekleme',
          kod: '''
INSERT INTO Ogrenci (Ad, Bolum)
VALUES ('Ayşe', 'Bilgisayar');
''',
          aciklama: 'Ogrenci tablosuna yeni bir öğrenci kaydı ekler.',
          cikti: '1 satır eklendi',
        ),
        OrnekKod(
          baslik: 'Birden fazla kayıt ekleme',
          kod: '''
INSERT INTO Ogrenci (Ad, Bolum)
VALUES
('Ali', 'Yazılım'),
('Zeynep', 'Bilgisayar');
''',
          aciklama: 'Tek sorguyla iki öğrenci kaydı ekler.',
          cikti: '2 satır eklendi',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosuna Ad değeri Mehmet, Bolum değeri Yazılım olan bir kayıt ekle.',
        'Tek sorguyla iki öğrenci kaydı ekleyen INSERT INTO sorgusunu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'INSERT INTO komutu ne için kullanılır?',
          secenekler: [
            'Kayıt eklemek için',
            'Kayıt silmek için',
            'Kayıt güncellemek için',
            'Tabloyu silmek için',
          ],
          dogruCevap: 0,
          aciklama: 'INSERT INTO tabloya yeni kayıt ekler.',
        ),
        Soru(
          soruMetni: 'INSERT INTO sorgusunda VALUES ne işe yarar?',
          secenekler: [
            'Tabloyu siler',
            'Eklenecek değerleri belirtir',
            'Kayıtları sıralar',
            'Sütunları siler',
          ],
          dogruCevap: 1,
          aciklama: 'VALUES, tabloya eklenecek değerleri belirtir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Sütunlara Takma Ad Verme',
          gorev: 'Ogrenci tablosundaki Ad sütununu OgrenciAdi takma adıyla görüntüle.',
          ipucu: 'AS kelimesini kullan.',
          baslangicKodu: 'SELECT ',
          beklenenCikti: 'Ad sütunu OgrenciAdi adıyla görüntülenir.',
        ),
      ],
    ),
        // 27. KONU: UPDATE
    Konu(
      baslik: 'UPDATE',
      anlatim: '''
UPDATE, tabloda bulunan kayıtları güncellemek için kullanılır.

Genel kullanım:
UPDATE tablo_adi
SET sutun = yeni_deger
WHERE kosul;

WHERE kullanılmazsa tablodaki bütün kayıtlar güncellenebilir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Öğrenci adını güncelleme',
          kod: '''
UPDATE Ogrenci
SET Ad = 'Mehmet'
WHERE OgrenciID = 1;
''',
          aciklama: 'ID değeri 1 olan öğrencinin adını Mehmet yapar.',
          cikti: '1 kayıt güncellendi',
        ),
        OrnekKod(
          baslik: 'Öğrenci notunu güncelleme',
          kod: '''
UPDATE Ogrenci
SET Notu = 90
WHERE OgrenciID = 2;
''',
          aciklama: 'ID değeri 2 olan öğrencinin notunu 90 yapar.',
          cikti: '1 kayıt güncellendi',
        ),
      ],
      alistirmalar: [
        'ID değeri 1 olan öğrencinin adını Ali olarak güncelle.',
        'ID değeri 3 olan öğrencinin notunu 85 olarak güncelle.',
      ],
      sorular: [
        Soru(
          soruMetni: 'UPDATE komutu ne işe yarar?',
          secenekler: [
            'Yeni tablo oluşturur',
            'Mevcut kayıtları günceller',
            'Kayıtları listeler',
            'Tabloyu siler',
          ],
          dogruCevap: 1,
          aciklama: 'UPDATE, tablodaki mevcut kayıtların değerlerini değiştirir.',
        ),
        Soru(
          soruMetni: 'UPDATE sorgusunda WHERE kullanılmazsa ne olabilir?',
          secenekler: [
            'Hiçbir kayıt değişmez',
            'Sadece ilk kayıt değişir',
            'Bütün kayıtlar güncellenebilir',
            'Tablo otomatik silinir',
          ],
          dogruCevap: 2,
          aciklama: 'WHERE kullanılmazsa sorgu tablodaki bütün kayıtları güncelleyebilir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Yeni Öğrenci Ekleme',
          gorev: 'Ogrenci tablosuna 4 numaralı Ali isimli öğrenciyi ekle.',
          ipucu: 'INSERT INTO ve VALUES kullan.',
          baslangicKodu: 'INSERT INTO Ogrenci ',
          beklenenCikti: 'Yeni öğrenci kaydı eklenir.',
        ),
      ],
    ),

    // 28. KONU: DELETE
    Konu(
      baslik: 'DELETE',
      anlatim: '''
DELETE, tablodaki kayıtları silmek için kullanılır.

Genel kullanım:
DELETE FROM tablo_adi
WHERE kosul;

WHERE ile hangi kayıtların silineceği belirlenir.

Dikkat: WHERE kullanılmazsa tablodaki bütün kayıtlar silinebilir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Bir öğrenciyi silme',
          kod: '''
DELETE FROM Ogrenci
WHERE OgrenciID = 1;
''',
          aciklama: 'ID değeri 1 olan öğrenciyi siler.',
          cikti: '1 kayıt silindi',
        ),
        OrnekKod(
          baslik: 'Belirli bölümdeki öğrencileri silme',
          kod: '''
DELETE FROM Ogrenci
WHERE Bolum = 'Yazılım';
''',
          aciklama: 'Bölümü Yazılım olan kayıtları siler.',
          cikti: 'Eşleşen kayıtlar silindi',
        ),
      ],
      alistirmalar: [
        'ID değeri 2 olan öğrenciyi silen sorguyu yaz.',
        'Bölümü Bilgisayar olan öğrencileri silen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'DELETE komutu ne işe yarar?',
          secenekler: [
            'Kayıt siler',
            'Kayıt ekler',
            'Ortalama hesaplar',
            'Sütun oluşturur',
          ],
          dogruCevap: 0,
          aciklama: 'DELETE, tablodaki kayıtları silmek için kullanılır.',
        ),
        Soru(
          soruMetni: 'DELETE sorgusunda WHERE kullanılmazsa ne olur?',
          secenekler: [
            'Sadece ilk kayıt silinir',
            'Bütün kayıtlar silinebilir',
            'Tabloya kayıt eklenir',
            'Hiçbir işlem gerçekleşmez',
          ],
          dogruCevap: 1,
          aciklama: 'WHERE olmadan DELETE çalıştırılırsa tablodaki tüm kayıtlar silinebilir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Öğrenci Bilgisi Güncelleme',
          gorev: 'Numarası 4 olan öğrencinin yaşını 21 olarak güncelle.',
          ipucu: 'UPDATE, SET ve WHERE kullan.',
          baslangicKodu: 'UPDATE Ogrenci ',
          beklenenCikti: '4 numaralı öğrencinin yaşı güncellenir.',
        ),
      ],
    ),

    // 29. KONU: CREATE TABLE
    Konu(
      baslik: 'CREATE TABLE',
      anlatim: '''
CREATE TABLE, veritabanında yeni bir tablo oluşturmak için kullanılır.

Genel kullanım:
CREATE TABLE tablo_adi (
  sutun1 veri_tipi,
  sutun2 veri_tipi
);

Her sütunun bir adı ve veri tipi bulunur.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Öğrenci tablosu oluşturma',
          kod: '''
CREATE TABLE Ogrenci (
  OgrenciID INT,
  Ad VARCHAR(50),
  Yas INT
);
''',
          aciklama: 'Ogrenci adında üç sütunlu yeni bir tablo oluşturur.',
          cikti: 'Tablo oluşturuldu',
        ),
        OrnekKod(
          baslik: 'Ders tablosu oluşturma',
          kod: '''
CREATE TABLE Ders (
  DersID INT,
  DersAdi VARCHAR(100),
  Kredi INT
);
''',
          aciklama: 'Ders bilgilerini saklamak için yeni bir tablo oluşturur.',
          cikti: 'Tablo oluşturuldu',
        ),
      ],
      alistirmalar: [
        'KitapID, KitapAdi ve SayfaSayisi sütunlarından oluşan Kitap tablosunu oluştur.',
        'UyeID ve Ad sütunlarından oluşan Uye tablosunu oluştur.',
      ],
      sorular: [
        Soru(
          soruMetni: 'CREATE TABLE komutu ne işe yarar?',
          secenekler: [
            'Tablo oluşturur',
            'Kayıt siler',
            'Verileri günceller',
            'Kayıtları sayar',
          ],
          dogruCevap: 0,
          aciklama: 'CREATE TABLE veritabanında yeni bir tablo oluşturur.',
        ),
        Soru(
          soruMetni: 'VARCHAR(50) neyi ifade eder?',
          secenekler: [
            '50 tam sayı',
            'En fazla 50 karakterlik metin',
            '50 tablo',
            '50 kayıt',
          ],
          dogruCevap: 1,
          aciklama: 'VARCHAR(50), en fazla 50 karakter uzunluğunda değişken metin tutar.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Öğrenci Silme',
          gorev: 'Numarası 4 olan öğrenciyi tablodan sil.',
          ipucu: 'DELETE FROM ve WHERE kullan.',
          baslangicKodu: 'DELETE FROM Ogrenci ',
          beklenenCikti: '4 numaralı öğrenci kaydı silinir.',
        ),
      ],
    ),

    // 30. KONU: ALTER TABLE
    Konu(
      baslik: 'ALTER TABLE',
      anlatim: '''
ALTER TABLE, mevcut bir tablonun yapısını değiştirmek için kullanılır.

Yeni sütun eklemek, sütun silmek veya sütunun veri tipini değiştirmek için kullanılabilir.

Örnek:
ALTER TABLE Ogrenci
ADD Telefon VARCHAR(15);

Ogrenci tablosuna Telefon sütunu ekler.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Yeni sütun ekleme',
          kod: '''
ALTER TABLE Ogrenci
ADD Telefon VARCHAR(15);
''',
          aciklama: 'Ogrenci tablosuna Telefon sütunu ekler.',
          cikti: 'Sütun eklendi',
        ),
        OrnekKod(
          baslik: 'Sütun silme',
          kod: '''
ALTER TABLE Ogrenci
DROP COLUMN Telefon;
''',
          aciklama: 'Ogrenci tablosundaki Telefon sütununu siler.',
          cikti: 'Sütun silindi',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosuna Email adında VARCHAR(100) türünde sütun ekle.',
        'Ogrenci tablosundaki Email sütununu sil.',
      ],
      sorular: [
        Soru(
          soruMetni: 'ALTER TABLE ne için kullanılır?',
          secenekler: [
            'Tablo yapısını değiştirmek için',
            'Kayıtları sıralamak için',
            'Ortalama hesaplamak için',
            'Kayıt eklemek için',
          ],
          dogruCevap: 0,
          aciklama: 'ALTER TABLE mevcut tablonun yapısını değiştirmek için kullanılır.',
        ),
        Soru(
          soruMetni: 'ALTER TABLE ile hangi işlem yapılabilir?',
          secenekler: [
            'Yeni sütun eklemek',
            'Sadece kayıt saymak',
            'Sadece veri listelemek',
            'Ortalama hesaplamak',
          ],
          dogruCevap: 0,
          aciklama: 'ALTER TABLE kullanılarak tabloya yeni sütun eklenebilir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Yeni Tablo Oluşturma',
          gorev: 'Kitap adında, KitapNo ve KitapAdi sütunlarından oluşan bir tablo oluştur.',
          ipucu: 'CREATE TABLE, INT ve VARCHAR kullan.',
          baslangicKodu: 'CREATE TABLE ',
          beklenenCikti: 'Kitap tablosu oluşturulur.',
        ),
      ],
    ),
        // 31. KONU: DROP TABLE
    Konu(
      baslik: 'DROP TABLE',
      anlatim: '''
DROP TABLE, veritabanındaki bir tabloyu tamamen silmek için kullanılır.

Genel kullanım:
DROP TABLE tablo_adi;

Bu komut tabloyu ve içerisindeki bütün kayıtları siler.

Dikkat: Silinen tabloyu geri getirmek mümkün olmayabilir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Öğrenci tablosunu silme',
          kod: '''
DROP TABLE Ogrenci;
''',
          aciklama: 'Ogrenci tablosunu tamamen siler.',
          cikti: 'Tablo silindi',
        ),
        OrnekKod(
          baslik: 'Ders tablosunu silme',
          kod: '''
DROP TABLE Ders;
''',
          aciklama: 'Ders tablosunu veritabanından kaldırır.',
          cikti: 'Tablo silindi',
        ),
      ],
      alistirmalar: [
        'Kitap tablosunu tamamen silen sorguyu yaz.',
        'Uye tablosunu silen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'DROP TABLE komutu ne işe yarar?',
          secenekler: [
            'Tablo oluşturur',
            'Tabloyu tamamen siler',
            'Yeni kayıt ekler',
            'Kayıtları sıralar',
          ],
          dogruCevap: 1,
          aciklama: 'DROP TABLE tabloyu ve içindeki verileri tamamen siler.',
        ),
        Soru(
          soruMetni: 'DROP TABLE Ogrenci sorgusu ne yapar?',
          secenekler: [
            'Ogrenci tablosunu listeler',
            'Ogrenci tablosuna kayıt ekler',
            'Ogrenci tablosunu siler',
            'Ogrenci tablosunu günceller',
          ],
          dogruCevap: 2,
          aciklama: 'Belirtilen Ogrenci tablosunu veritabanından kaldırır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Tabloya Sütun Ekleme',
          gorev: 'Ogrenci tablosuna Email adında VARCHAR(100) türünde yeni bir sütun ekle.',
          ipucu: 'ALTER TABLE ve ADD kullan.',
          baslangicKodu: 'ALTER TABLE Ogrenci ',
          beklenenCikti: 'Ogrenci tablosuna Email sütunu eklenir.',
        ),
      ],
    ),

    // 32. KONU: PRIMARY KEY
    Konu(
      baslik: 'PRIMARY KEY',
      anlatim: '''
PRIMARY KEY, tablodaki her kaydı benzersiz şekilde tanımlayan anahtardır.

Bir tabloda PRIMARY KEY olan sütunda:
- Aynı değer tekrar edemez.
- NULL değer bulunamaz.

Genellikle ID sütunlarında kullanılır.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Primary Key oluşturma',
          kod: '''
CREATE TABLE Ogrenci (
  OgrenciID INT PRIMARY KEY,
  Ad VARCHAR(50)
);
''',
          aciklama: 'OgrenciID sütununu birincil anahtar yapar.',
          cikti: 'Tablo oluşturuldu',
        ),
        OrnekKod(
          baslik: 'Birincil anahtar ile kayıt ekleme',
          kod: '''
INSERT INTO Ogrenci (OgrenciID, Ad)
VALUES (1, 'Ali');
''',
          aciklama: 'Benzersiz ID değeriyle öğrenci kaydı ekler.',
          cikti: '1 satır eklendi',
        ),
      ],
      alistirmalar: [
        'Uye tablosunda UyeID sütununu PRIMARY KEY olarak tanımla.',
        'KitapID sütunu birincil anahtar olacak şekilde Kitap tablosu oluştur.',
      ],
      sorular: [
        Soru(
          soruMetni: 'PRIMARY KEY ne işe yarar?',
          secenekler: [
            'Kayıtları siler',
            'Her kaydı benzersiz tanımlar',
            'Verileri sıralar',
            'Ortalama hesaplar',
          ],
          dogruCevap: 1,
          aciklama: 'PRIMARY KEY her satırın benzersiz şekilde tanımlanmasını sağlar.',
        ),
        Soru(
          soruMetni: 'PRIMARY KEY sütununda hangi değer bulunamaz?',
          secenekler: [
            'Pozitif sayı',
            'Metin',
            'NULL',
            'Benzersiz sayı',
          ],
          dogruCevap: 2,
          aciklama: 'PRIMARY KEY sütunu NULL değer kabul etmez.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Tablo Silme',
          gorev: 'Gecici adındaki tabloyu sil.',
          ipucu: 'DROP TABLE komutunu kullan.',
          baslangicKodu: 'DROP TABLE ',
          beklenenCikti: 'Gecici tablosu silinir.',
        ),
      ],
    ),

    // 33. KONU: FOREIGN KEY
    Konu(
      baslik: 'FOREIGN KEY',
      anlatim: '''
FOREIGN KEY, iki tablo arasında ilişki kurmak için kullanılan yabancı anahtardır.

Bir tablodaki FOREIGN KEY, başka bir tablonun PRIMARY KEY alanına bağlanabilir.

Bu sayede tablolar arasında ilişki oluşturulur.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Foreign Key oluşturma',
          kod: '''
CREATE TABLE Bolum (
  BolumID INT PRIMARY KEY,
  BolumAdi VARCHAR(50)
);

CREATE TABLE Ogrenci (
  OgrenciID INT PRIMARY KEY,
  Ad VARCHAR(50),
  BolumID INT,
  FOREIGN KEY (BolumID)
  REFERENCES Bolum(BolumID)
);
''',
          aciklama: 'Ogrenci tablosundaki BolumID alanını Bolum tablosuna bağlar.',
          cikti: 'Tablolar arasında ilişki kuruldu',
        ),
        OrnekKod(
          baslik: 'İlişkili tabloya kayıt ekleme',
          kod: '''
INSERT INTO Bolum (BolumID, BolumAdi)
VALUES (1, 'Bilgisayar');

INSERT INTO Ogrenci (OgrenciID, Ad, BolumID)
VALUES (1, 'Ali', 1);
''',
          aciklama: 'Öğrenciyi mevcut bir bölüm kaydıyla ilişkilendirir.',
          cikti: 'Kayıtlar eklendi',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosundaki BolumID alanını Bolum tablosundaki BolumID alanına bağla.',
        'Foreign Key kullanarak iki tablo arasında ilişki oluştur.',
      ],
      sorular: [
        Soru(
          soruMetni: 'FOREIGN KEY ne işe yarar?',
          secenekler: [
            'Tabloyu siler',
            'Tablolar arasında ilişki kurar',
            'Kayıtları sıralar',
            'Ortalama hesaplar',
          ],
          dogruCevap: 1,
          aciklama: 'FOREIGN KEY tablolar arasında bağlantı kurulmasını sağlar.',
        ),
        Soru(
          soruMetni: 'FOREIGN KEY genellikle hangi anahtara bağlanır?',
          secenekler: [
            'PRIMARY KEY',
            'ORDER BY',
            'GROUP BY',
            'COUNT',
          ],
          dogruCevap: 0,
          aciklama: 'FOREIGN KEY genellikle başka tablonun PRIMARY KEY alanına bağlanır.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Birincil Anahtar',
          gorev: 'Ogrenci tablosunu oluştur. No sütununu PRIMARY KEY olarak tanımla.',
          ipucu: 'CREATE TABLE ve PRIMARY KEY kullan.',
          baslangicKodu: 'CREATE TABLE Ogrenci (\n  ',
          beklenenCikti: 'No sütunu birincil anahtar olan Ogrenci tablosu oluşturulur.',
        ),
      ],
    ),

    // 34. KONU: INNER JOIN
    Konu(
      baslik: 'INNER JOIN',
      anlatim: '''
INNER JOIN, iki veya daha fazla tablodaki ilişkili kayıtları birleştirerek listelemek için kullanılır.

Yalnızca eşleşen kayıtları getirir.

Örnek:
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
INNER JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Öğrenci ve bölüm bilgilerini birleştirme',
          kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
INNER JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Öğrenci adlarını ve bağlı oldukları bölümlerin adlarını birlikte gösterir.',
          cikti: 'Ali - Bilgisayar',
        ),
        OrnekKod(
          baslik: 'İki tabloyu ID üzerinden birleştirme',
          kod: '''
SELECT *
FROM Ogrenci
INNER JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Eşleşen öğrenci ve bölüm kayıtlarını birlikte listeler.',
          cikti: 'Eşleşen kayıtlar',
        ),
      ],
      alistirmalar: [
        'Ogrenci ve Bolum tablolarını BolumID üzerinden birleştir.',
        'INNER JOIN kullanarak öğrenci adı ve bölüm adını listele.',
      ],
      sorular: [
        Soru(
          soruMetni: 'INNER JOIN ne işe yarar?',
          secenekler: [
            'Tablo siler',
            'Eşleşen kayıtları birleştirir',
            'Kayıt ekler',
            'Sütun siler',
          ],
          dogruCevap: 1,
          aciklama: 'INNER JOIN iki tabloda eşleşen kayıtları getirir.',
        ),
        Soru(
          soruMetni: 'INNER JOIN hangi kayıtları sonuçta gösterir?',
          secenekler: [
            'Sadece eşleşen kayıtları',
            'Hiçbir kaydı',
            'Sadece eşleşmeyen kayıtları',
            'Bütün tabloları siler',
          ],
          dogruCevap: 0,
          aciklama: 'INNER JOIN yalnızca bağlantı koşulunu sağlayan kayıtları getirir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Yabancı Anahtar',
          gorev: 'Notlar tablosunda OgrenciNo sütununu Ogrenci tablosunun No sütununa bağla.',
          ipucu: 'FOREIGN KEY ve REFERENCES kullan.',
          baslangicKodu: 'CREATE TABLE Notlar (\n  OgrenciNo INT,\n  ',
          beklenenCikti: 'Notlar tablosunda Ogrenci tablosuna bağlı yabancı anahtar oluşturulur.',
        ),
      ],
    ),
        // 35. KONU: LEFT JOIN
    Konu(
      baslik: 'LEFT JOIN',
      anlatim: '''
LEFT JOIN, sol tablodaki bütün kayıtları ve sağ tablodaki eşleşen kayıtları getirir.

Sağ tabloda eşleşme bulunmazsa ilgili alanlarda NULL değeri görünür.

Örnek:
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
LEFT JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Bütün öğrencileri listeleme',
          kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
LEFT JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Bütün öğrencileri, eşleşen bölüm bilgileriyle birlikte getirir.',
          cikti: 'Ali - Bilgisayar',
        ),
        OrnekKod(
          baslik: 'Eşleşmeyen kayıtları da gösterme',
          kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
LEFT JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Bölümü eşleşmeyen öğrenciler de sonuçlarda görünür.',
          cikti: 'Ayşe - NULL',
        ),
      ],
      alistirmalar: [
        'Ogrenci ve Bolum tablolarını LEFT JOIN ile birleştir.',
        'Bütün öğrencileri ve bölüm adlarını listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'LEFT JOIN hangi kayıtları getirir?',
          secenekler: [
            'Sadece sağ tablodaki kayıtları',
            'Sol tablodaki bütün kayıtları ve eşleşen sağ kayıtları',
            'Sadece eşleşen kayıtları',
            'Hiçbir kaydı',
          ],
          dogruCevap: 1,
          aciklama: 'LEFT JOIN sol tablodaki bütün kayıtları korur.',
        ),
        Soru(
          soruMetni: 'LEFT JOIN işleminde eşleşme bulunmazsa ne görülür?',
          secenekler: [
            '0',
            'Hata',
            'NULL',
            'TRUE',
          ],
          dogruCevap: 2,
          aciklama: 'Eşleşmeyen sağ tablo alanlarında NULL değeri bulunur.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Tabloları Birleştirme',
          gorev: 'Ogrenci ve Notlar tablolarını OgrenciNo üzerinden birleştir.',
          ipucu: 'INNER JOIN ve ON kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'İki tabloda eşleşen öğrenci kayıtları listelenir.',
        ),
      ],
    ),

    // 36. KONU: RIGHT JOIN
    Konu(
      baslik: 'RIGHT JOIN',
      anlatim: '''
RIGHT JOIN, sağ tablodaki bütün kayıtları ve sol tablodaki eşleşen kayıtları getirir.

Sol tabloda eşleşme bulunmazsa ilgili alanlarda NULL değeri görünür.

Örnek:
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
RIGHT JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Bütün bölümleri listeleme',
          kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
RIGHT JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Bütün bölümleri ve eşleşen öğrenci bilgilerini getirir.',
          cikti: 'Ali - Bilgisayar',
        ),
        OrnekKod(
          baslik: 'Öğrencisi olmayan bölümleri gösterme',
          kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
RIGHT JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Öğrencisi olmayan bölümler de sonuçlarda görünür.',
          cikti: 'NULL - Yazılım',
        ),
      ],
      alistirmalar: [
        'Ogrenci ve Bolum tablolarını RIGHT JOIN ile birleştir.',
        'Bütün bölümleri ve öğrenci adlarını listeleyen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'RIGHT JOIN hangi kayıtları getirir?',
          secenekler: [
            'Sadece sol tablodaki kayıtları',
            'Sağ tablodaki bütün kayıtları ve eşleşen sol kayıtları',
            'Sadece eşleşen kayıtları',
            'Tablodaki hiçbir kaydı',
          ],
          dogruCevap: 1,
          aciklama: 'RIGHT JOIN sağ tablodaki bütün kayıtları sonuçta gösterir.',
        ),
        Soru(
          soruMetni: 'RIGHT JOIN işleminde eşleşmeyen sol tablo alanları ne olur?',
          secenekler: [
            'NULL olur',
            'Silinir',
            '100 olur',
            'Otomatik doldurulur',
          ],
          dogruCevap: 0,
          aciklama: 'Eşleşmeyen sol tablo alanlarında NULL değeri bulunur.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'LEFT JOIN Kullanımı',
          gorev: 'Bütün öğrencileri ve varsa notlarını listele.',
          ipucu: 'LEFT JOIN kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Bütün öğrenciler ve eşleşen not kayıtları listelenir.',
        ),
      ],
    ),

    // 37. KONU: FULL OUTER JOIN
    Konu(
      baslik: 'FULL OUTER JOIN',
      anlatim: '''
FULL OUTER JOIN, iki tablodaki eşleşen ve eşleşmeyen bütün kayıtları getirir.

Eşleşme bulunmayan alanlarda NULL değeri görünür.

SQL Server gibi sistemlerde FULL OUTER JOIN kullanılabilir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'İki tablodaki bütün kayıtları birleştirme',
          kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
FULL OUTER JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Eşleşen ve eşleşmeyen bütün öğrenci ve bölüm kayıtlarını getirir.',
          cikti: 'Ali - Bilgisayar',
        ),
        OrnekKod(
          baslik: 'Eşleşmeyen kayıtları da gösterme',
          kod: '''
SELECT Ogrenci.Ad, Bolum.BolumAdi
FROM Ogrenci
FULL OUTER JOIN Bolum
ON Ogrenci.BolumID = Bolum.BolumID;
''',
          aciklama: 'Her iki tablodaki eşleşmeyen kayıtları da sonuçlara dahil eder.',
          cikti: 'NULL - Yazılım',
        ),
      ],
      alistirmalar: [
        'Ogrenci ve Bolum tablolarını FULL OUTER JOIN ile birleştir.',
        'İki tablodaki eşleşen ve eşleşmeyen kayıtları listele.',
      ],
      sorular: [
        Soru(
          soruMetni: 'FULL OUTER JOIN ne işe yarar?',
          secenekler: [
            'Sadece sol tabloyu getirir',
            'Sadece sağ tabloyu getirir',
            'Her iki tablodaki bütün kayıtları getirir',
            'Tabloları siler',
          ],
          dogruCevap: 2,
          aciklama: 'FULL OUTER JOIN her iki tablodaki eşleşen ve eşleşmeyen kayıtları getirir.',
        ),
        Soru(
          soruMetni: 'FULL OUTER JOIN hangi durumlarda NULL gösterebilir?',
          secenekler: [
            'Eşleşme bulunmadığında',
            'Her zaman',
            'Tablo oluşturulduğunda',
            'Kayıt silindiğinde',
          ],
          dogruCevap: 0,
          aciklama: 'Eşleşmeyen kayıtların karşı tabloya ait alanlarında NULL bulunur.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'RIGHT JOIN Kullanımı',
          gorev: 'Notlar tablosundaki bütün kayıtları ve eşleşen öğrenci bilgilerini listele.',
          ipucu: 'RIGHT JOIN kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Notlar tablosundaki bütün kayıtlar ve eşleşen öğrenciler listelenir.',
        ),
      ],
    ),

    // 38. KONU: SUBQUERY
    Konu(
      baslik: 'Subquery (Alt Sorgu)',
      anlatim: '''
Subquery, başka bir SQL sorgusunun içinde kullanılan sorgudur.

Alt sorgular genellikle SELECT, WHERE veya FROM ifadeleriyle birlikte kullanılır.

Örnek:
SELECT Ad
FROM Ogrenci
WHERE Notu > (
  SELECT AVG(Notu)
  FROM Ogrenci
);

Notu, sınıf ortalamasından yüksek olan öğrencileri getirir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Ortalamanın üzerindeki notları bulma',
          kod: '''
SELECT Ad, Notu
FROM Ogrenci
WHERE Notu > (
  SELECT AVG(Notu)
  FROM Ogrenci
);
''',
          aciklama: 'Notu genel ortalamanın üzerinde olan öğrencileri listeler.',
          cikti: 'Ali - 95',
        ),
        OrnekKod(
          baslik: 'En yüksek notu alan öğrenciyi bulma',
          kod: '''
SELECT Ad, Notu
FROM Ogrenci
WHERE Notu = (
  SELECT MAX(Notu)
  FROM Ogrenci
);
''',
          aciklama: 'En yüksek nota sahip öğrenciyi getirir.',
          cikti: 'Zeynep - 100',
        ),
      ],
      alistirmalar: [
        'Notu ortalama nottan yüksek olan öğrencileri alt sorgu kullanarak listele.',
        'En düşük notu alan öğrenciyi alt sorgu ile bul.',
      ],
      sorular: [
        Soru(
          soruMetni: 'Subquery ne anlama gelir?',
          secenekler: [
            'Tablo silme',
            'Alt sorgu',
            'Veri güncelleme',
            'Sütun ekleme',
          ],
          dogruCevap: 1,
          aciklama: 'Subquery, başka bir sorgunun içerisinde çalışan alt sorgudur.',
        ),
        Soru(
          soruMetni: 'Alt sorgu hangi bölümde kullanılabilir?',
          secenekler: [
            'WHERE',
            'Sadece DELETE',
            'Sadece CREATE',
            'Sadece DROP',
          ],
          dogruCevap: 0,
          aciklama: 'Alt sorgular WHERE gibi farklı sorgu bölümlerinde kullanılabilir.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'FULL OUTER JOIN Kullanımı',
          gorev: 'Ogrenci ve Notlar tablolarındaki eşleşen ve eşleşmeyen bütün kayıtları listele.',
          ipucu: 'FULL OUTER JOIN kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci ',
          beklenenCikti: 'Her iki tablodaki bütün kayıtlar listelenir.',
        ),
      ],
    ),

    // 39. KONU: UNION
    Konu(
      baslik: 'UNION',
      anlatim: '''
UNION, iki veya daha fazla SELECT sorgusunun sonuçlarını birleştirir.

UNION tekrar eden satırları kaldırır.

Birleştirilen sorgularda:
- Sütun sayıları aynı olmalıdır.
- Sütunların veri tipleri uyumlu olmalıdır.

Tekrar eden kayıtları korumak için UNION ALL kullanılır.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'İki tablonun sonuçlarını birleştirme',
          kod: '''
SELECT Ad FROM Ogrenci
UNION
SELECT Ad FROM Ogretmen;
''',
          aciklama: 'Öğrenci ve öğretmen adlarını tek sonuç listesinde birleştirir.',
          cikti: 'Ali, Ayşe, Mehmet',
        ),
        OrnekKod(
          baslik: 'Tekrarlanan kayıtları koruma',
          kod: '''
SELECT Ad FROM Ogrenci
UNION ALL
SELECT Ad FROM Ogretmen;
''',
          aciklama: 'İki sorgunun sonuçlarını tekrar eden kayıtları da koruyarak birleştirir.',
          cikti: 'Ali, Ayşe, Ali, Mehmet',
        ),
      ],
      alistirmalar: [
        'Ogrenci ve Ogretmen tablolarındaki adları UNION ile birleştir.',
        'Aynı işlemi UNION ALL kullanarak yap.',
      ],
      sorular: [
        Soru(
          soruMetni: 'UNION ne işe yarar?',
          secenekler: [
            'Sorgu sonuçlarını birleştirir',
            'Tablo siler',
            'Kayıt günceller',
            'Sütun oluşturur',
          ],
          dogruCevap: 0,
          aciklama: 'UNION birden fazla SELECT sorgusunun sonuçlarını birleştirir.',
        ),
        Soru(
          soruMetni: 'UNION ile UNION ALL arasındaki fark nedir?',
          secenekler: [
            'İkisi tamamen aynıdır',
            'UNION tekrarları kaldırır, UNION ALL tekrarları korur',
            'UNION tablo siler',
            'UNION ALL tablo oluşturur',
          ],
          dogruCevap: 1,
          aciklama: 'UNION tekrar eden satırları kaldırırken UNION ALL korur.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'Alt Sorgu',
          gorev: 'Not ortalamasından yüksek not alan öğrencileri listele.',
          ipucu: 'WHERE ve AVG(Not) içeren bir alt sorgu kullan.',
          baslangicKodu: 'SELECT * FROM Ogrenci WHERE ',
          beklenenCikti: 'Ortalamanın üzerinde not alan öğrenciler listelenir.',
        ),
      ],
    ),

    // 40. KONU: INDEX
    Konu(
      baslik: 'INDEX',
      anlatim: '''
INDEX, tablodaki verilere daha hızlı ulaşmaya yardımcı olan bir veritabanı yapısıdır.

Özellikle büyük tablolarda arama işlemlerini hızlandırabilir.

INDEX oluşturmak için CREATE INDEX kullanılır.

Çok fazla indeks oluşturmak veri ekleme ve güncelleme işlemlerini yavaşlatabilir.
''',
      ornekKodlar: [
        OrnekKod(
          baslik: 'Ad sütununa indeks oluşturma',
          kod: '''
CREATE INDEX IX_Ogrenci_Ad
ON Ogrenci(Ad);
''',
          aciklama: 'Ogrenci tablosunun Ad sütununa indeks oluşturur.',
          cikti: 'İndeks oluşturuldu',
        ),
        OrnekKod(
          baslik: 'İndeksi silme',
          kod: '''
DROP INDEX IX_Ogrenci_Ad
ON Ogrenci;
''',
          aciklama: 'Ogrenci tablosundaki IX_Ogrenci_Ad indeksini siler. Bu örnek SQL Server sözdizimidir.',
          cikti: 'İndeks silindi',
        ),
      ],
      alistirmalar: [
        'Ogrenci tablosunun Ad sütununa IX_Ogrenci_Ad adında indeks oluştur.',
        'Oluşturduğun indeksi silen sorguyu yaz.',
      ],
      sorular: [
        Soru(
          soruMetni: 'INDEX ne işe yarar?',
          secenekler: [
            'Tabloyu siler',
            'Verilere erişimi hızlandırmaya yardımcı olur',
            'Kayıtları günceller',
            'Yeni öğrenci ekler',
          ],
          dogruCevap: 1,
          aciklama: 'INDEX, özellikle arama işlemlerinde verilere daha hızlı erişilmesini sağlar.',
        ),
        Soru(
          soruMetni: 'CREATE INDEX komutu ne için kullanılır?',
          secenekler: [
            'İndeks oluşturmak için',
            'Tablo silmek için',
            'Kayıt eklemek için',
            'Ortalama hesaplamak için',
          ],
          dogruCevap: 0,
          aciklama: 'CREATE INDEX bir tabloya indeks ekler.',
        ),
      ],
            kodlamaGorevleri: [
        KodlamaGorevi(
          baslik: 'İndeks Oluşturma',
          gorev: 'Ogrenci tablosunun Ad sütunu için IX_Ogrenci_Ad adında indeks oluştur.',
          ipucu: 'CREATE INDEX ve ON kullan.',
          baslangicKodu: 'CREATE INDEX ',
          beklenenCikti: 'Ad sütunu için indeks oluşturulur.',
        ),
      ],
    ),
    
  ],
);