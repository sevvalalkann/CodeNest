
import '../models/ders.dart';
import 'package:flutter/material.dart';

Konu _javaKonu({
  required String baslik,
  required String anlatim,
  required String kod,
  required String cikti,
  required String alistirma,
  required String gorev,
  required String baslangic,
  required String ipucu,
  required String beklenen,
  required String soru,
  required List<String> secenekler,
  required int dogruCevap,
  required String aciklama,
}) {
  return Konu(
    baslik: baslik,
    anlatim: anlatim,
    ornekKodlar: [
      OrnekKod(
        baslik: 'Java Örneği',
        kod: kod,
        aciklama: 'Bu örnekte $baslik konusu gösterilmiştir.',
        cikti: cikti,
      ),
    ],
    alistirmalar: [alistirma],
    sorular: [
      Soru(
        soruMetni: soru,
        secenekler: secenekler,
        dogruCevap: dogruCevap,
        aciklama: aciklama,
      ),
    ],
    kodlamaGorevleri: [
      KodlamaGorevi(
        baslik: '$baslik Kodlama Görevi',
        gorev: gorev,
        ipucu: ipucu,
        baslangicKodu: baslangic,
        beklenenCikti: beklenen,
      ),
    ],
  );
}

final Ders javaDersi = Ders(
  ad: 'Java Programlama',
  aciklama: 'Java programlama dilini temelden öğren.',
  ikon: Icons.coffee,
  konular: [
    _javaKonu(
      baslik: '1. Java Nedir?',
      anlatim: 'Java, nesne yönelimli ve platform bağımsız bir programlama dilidir. Masaüstü, web ve mobil uygulamalarda kullanılabilir.',
      kod: '''public class Main {
    public static void main(String[] args) {
        System.out.println("Merhaba Java!");
    }
}''',
      cikti: 'Merhaba Java!',
      alistirma: 'Java dilinin kullanım alanlarını araştır.',
      gorev: 'Ekrana Merhaba Java! yazdır.',
      baslangic: 'public class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'System.out.println() kullan.',
      beklenen: 'Merhaba Java!',
      soru: 'Java nasıl bir programlama dilidir?',
      secenekler: ['Sadece web dili', 'Nesne yönelimli dil', 'İşletim sistemi', 'Veritabanı'],
      dogruCevap: 1,
      aciklama: 'Java nesne yönelimli bir programlama dilidir.',
    ),
    _javaKonu(
      baslik: '2. Java Programının Yapısı',
      anlatim: 'Java kodları class adı verilen sınıflar içerisinde yazılır. Programın başlangıç noktası main metodudur.',
      kod: '''public class Main {
    public static void main(String[] args) {
        System.out.println("Program başladı");
    }
}''',
      cikti: 'Program başladı',
      alistirma: 'main metodunun görevini açıkla.',
      gorev: 'Main sınıfı oluştur ve ekrana Başladım yazdır.',
      baslangic: 'public class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'Kodlarını main metodunun içine yaz.',
      beklenen: 'Başladım',
      soru: 'Java programının başlangıç metodu hangisidir?',
      secenekler: ['start()', 'run()', 'main()', 'begin()'],
      dogruCevap: 2,
      aciklama: 'Java uygulaması main metodundan çalışmaya başlar.',
    ),
    _javaKonu(
      baslik: '3. Ekrana Yazı Yazdırma',
      anlatim: 'System.out.println() ekrana yazı yazdırır ve alt satıra geçer. System.out.print() ise aynı satırda yazdırır.',
      kod: '''System.out.print("Merhaba ");
System.out.println("Dünya");''',
      cikti: 'Merhaba Dünya',
      alistirma: 'İsmini ve bölümünü ekrana yazdır.',
      gorev: 'Ekrana iki farklı satırda adını ve bölümünü yazdır.',
      baslangic: 'public class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'İki tane println kullanabilirsin.',
      beklenen: 'İsim ve bölüm iki ayrı satırda görünür.',
      soru: 'println() metodunun özelliği nedir?',
      secenekler: ['Programı kapatır', 'Alt satıra geçer', 'Değişken siler', 'Sayı toplar'],
      dogruCevap: 1,
      aciklama: 'println yazdırma işleminden sonra alt satıra geçer.',
    ),
    _javaKonu(
      baslik: '4. Değişkenler',
      anlatim: 'Değişkenler verileri bellekte saklamak için kullanılır. Her değişkenin bir veri tipi ve adı bulunur.',
      kod: '''String isim = "Ali";
int yas = 20;
System.out.println(isim);
System.out.println(yas);''',
      cikti: 'Ali\n20',
      alistirma: 'Bir şehir ve ülke değişkeni oluştur.',
      gorev: 'İsim ve yaş değişkenleri oluşturup ekrana yazdır.',
      baslangic: 'public class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'String ve int veri tiplerini kullan.',
      beklenen: 'İsim ve yaş ekrana yazdırılır.',
      soru: 'Değişkenler ne için kullanılır?',
      secenekler: ['Veri saklamak', 'Bilgisayarı kapatmak', 'Dosya silmek', 'Ekranı temizlemek'],
      dogruCevap: 0,
      aciklama: 'Değişkenler program içerisinde veri saklar.',
    ),
    _javaKonu(
      baslik: '5. Veri Tipleri',
      anlatim: 'Java temel veri tipleri arasında int, double, float, char ve boolean bulunur. String metin saklamak için kullanılır.',
      kod: '''int sayi = 10;
double fiyat = 25.5;
char harf = 'A';
boolean aktif = true;
String metin = "Java";''',
      cikti: 'Değişkenler oluşturuldu.',
      alistirma: 'Bir tam sayı, ondalıklı sayı ve metin değişkeni oluştur.',
      gorev: 'Farklı veri tipleriyle beş değişken oluştur.',
      baslangic: 'public class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'int, double, char, boolean ve String kullan.',
      beklenen: 'Beş farklı değişken tanımlanır.',
      soru: 'Doğru/yanlış değer tutan veri tipi hangisidir?',
      secenekler: ['int', 'String', 'boolean', 'double'],
      dogruCevap: 2,
      aciklama: 'boolean true veya false değerlerini tutar.',
    ),
    _javaKonu(
      baslik: '6. Sabitler',
      anlatim: 'final anahtar kelimesi değişkenin değerinin sonradan değiştirilmesini engeller.',
      kod: '''final double PI = 3.14;
System.out.println(PI);''',
      cikti: '3.14',
      alistirma: 'Final kullanarak sabit bir okul adı oluştur.',
      gorev: 'PI adında sabit oluştur ve değerini yazdır.',
      baslangic: 'public class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'final double kullan.',
      beklenen: '3.14',
      soru: 'Java dilinde sabit tanımlamak için hangisi kullanılır?',
      secenekler: ['static', 'final', 'new', 'void'],
      dogruCevap: 1,
      aciklama: 'final değişkenin yeniden atanmasını engeller.',
    ),
    _javaKonu(
      baslik: '7. Aritmetik Operatörler',
      anlatim: 'Aritmetik operatörler toplama (+), çıkarma (-), çarpma (*), bölme (/) ve mod (%) işlemlerini yapar.',
      kod: '''int a = 10;
int b = 3;
System.out.println(a + b);
System.out.println(a % b);''',
      cikti: '13\n1',
      alistirma: 'İki sayı üzerinde çıkarma ve çarpma işlemi yap.',
      gorev: 'İki sayının toplamını, farkını ve çarpımını yazdır.',
      baslangic: 'int a = 12;\nint b = 4;\n',
      ipucu: '+, - ve * operatörlerini kullan.',
      beklenen: '16\n8\n48',
      soru: 'Mod (%) operatörü ne yapar?',
      secenekler: ['Bölüm sonucu verir', 'Kalanı verir', 'Toplama yapar', 'Çarpma yapar'],
      dogruCevap: 1,
      aciklama: 'Mod operatörü bölme işleminden kalanı verir.',
    ),
    _javaKonu(
      baslik: '8. Karşılaştırma Operatörleri',
      anlatim: 'Karşılaştırma operatörleri iki değeri karşılaştırır. Sonuç boolean türündedir.',
      kod: '''int a = 10;
int b = 5;
System.out.println(a > b);
System.out.println(a == b);''',
      cikti: 'true\nfalse',
      alistirma: 'İki sayının eşit olup olmadığını kontrol et.',
      gorev: 'Bir sayının 50 den büyük olup olmadığını kontrol et.',
      baslangic: 'int sayi = 75;\n',
      ipucu: '> operatörünü kullan.',
      beklenen: 'true',
      soru: 'Eşitlik kontrolü için hangi operatör kullanılır?',
      secenekler: ['=', '==', '!=', '>='],
      dogruCevap: 1,
      aciklama: '== iki değerin eşit olup olmadığını kontrol eder.',
    ),
    _javaKonu(
      baslik: '9. Mantıksal Operatörler',
      anlatim: '&& VE, || VEYA, ! DEĞİL işlemi yapar. Birden fazla koşulu kontrol etmek için kullanılır.',
      kod: '''int yas = 20;
System.out.println(yas >= 18 && yas <= 25);''',
      cikti: 'true',
      alistirma: 'Bir sayının 10 ile 20 arasında olup olmadığını kontrol et.',
      gorev: 'Yaşın 18 veya üzerinde ve 30 veya altında olup olmadığını kontrol et.',
      baslangic: 'int yas = 22;\n',
      ipucu: '&& operatörünü kullan.',
      beklenen: 'true',
      soru: 'VE operatörü hangisidir?',
      secenekler: ['||', '!', '&&', '=='],
      dogruCevap: 2,
      aciklama: '&& iki koşulun da doğru olmasını ister.',
    ),
    _javaKonu(
      baslik: '10. Kullanıcıdan Veri Alma',
      anlatim: 'Scanner sınıfı kullanıcıdan veri almak için kullanılır. nextLine metin, nextInt tam sayı alır.',
      kod: '''import java.util.Scanner;

Scanner input = new Scanner(System.in);
System.out.print("Adın: ");
String isim = input.nextLine();
System.out.println("Merhaba " + isim);''',
      cikti: 'Kullanıcıdan isim alınır.',
      alistirma: 'Kullanıcıdan yaş bilgisi al.',
      gorev: 'Kullanıcıdan isim alıp ekrana selam ver.',
      baslangic: 'import java.util.Scanner;\n\npublic class Main {\n    public static void main(String[] args) {\n        Scanner input = new Scanner(System.in);\n        \n    }\n}',
      ipucu: 'nextLine() metodunu kullan.',
      beklenen: 'Merhaba ve kullanıcının girdiği isim görünür.',
      soru: 'Kullanıcıdan tam sayı almak için hangisi kullanılır?',
      secenekler: ['nextLine()', 'nextInt()', 'print()', 'close()'],
      dogruCevap: 1,
      aciklama: 'nextInt() Scanner ile tam sayı alır.',
    ),
    _javaKonu(
      baslik: '11. if Koşulu',
      anlatim: 'if belirli bir koşul doğru olduğunda kodların çalışmasını sağlar.',
      kod: '''int yas = 20;
if (yas >= 18) {
    System.out.println("Reşit");
}''',
      cikti: 'Reşit',
      alistirma: 'Bir sayının pozitif olup olmadığını kontrol et.',
      gorev: 'Not 50 veya üzerindeyse Geçti yazdır.',
      baslangic: 'int not = 75;\n',
      ipucu: 'if (not >= 50) koşulunu kullan.',
      beklenen: 'Geçti',
      soru: 'if ne için kullanılır?',
      secenekler: ['Döngü kurmak', 'Koşul kontrol etmek', 'Sınıf oluşturmak', 'Veri silmek'],
      dogruCevap: 1,
      aciklama: 'if koşul doğruysa ilgili kodu çalıştırır.',
    ),
    _javaKonu(
      baslik: '12. if-else',
      anlatim: 'if koşulu yanlış olduğunda else bloğu çalışır.',
      kod: '''int not = 40;
if (not >= 50) {
    System.out.println("Geçti");
} else {
    System.out.println("Kaldı");
}''',
      cikti: 'Kaldı',
      alistirma: 'Bir sayının tek veya çift olduğunu kontrol et.',
      gorev: 'Not 50 ve üzerindeyse Geçti, değilse Kaldı yazdır.',
      baslangic: 'int not = 65;\n',
      ipucu: 'if ve else bloklarını kullan.',
      beklenen: 'Geçti',
      soru: 'if koşulu yanlışsa hangi blok çalışır?',
      secenekler: ['for', 'else', 'class', 'main'],
      dogruCevap: 1,
      aciklama: 'else, if koşulu yanlış olduğunda çalışır.',
    ),
    _javaKonu(
      baslik: '13. else if',
      anlatim: 'else if birden fazla koşulu sırayla kontrol etmek için kullanılır.',
      kod: '''int not = 85;
if (not >= 90) {
    System.out.println("AA");
} else if (not >= 70) {
    System.out.println("BB");
} else {
    System.out.println("CC");
}''',
      cikti: 'BB',
      alistirma: 'Bir sayının pozitif, negatif veya sıfır olduğunu belirle.',
      gorev: 'Not 90 üzerindeyse A, 70 üzerindeyse B, diğer durumlarda C yazdır.',
      baslangic: 'int not = 80;\n',
      ipucu: 'else if ile ikinci koşulu kontrol et.',
      beklenen: 'B',
      soru: 'else if ne zaman kullanılır?',
      secenekler: ['Birden fazla koşulda', 'Sadece döngülerde', 'Sınıf oluştururken', 'Yorum yazarken'],
      dogruCevap: 0,
      aciklama: 'else if alternatif koşulları kontrol eder.',
    ),
    _javaKonu(
      baslik: '14. switch-case',
      anlatim: 'switch bir değişkenin değerine göre farklı kod bloklarını çalıştırır. break ilgili case işlemini bitirir.',
      kod: '''int gun = 2;
switch (gun) {
    case 1:
        System.out.println("Pazartesi");
        break;
    case 2:
        System.out.println("Salı");
        break;
    default:
        System.out.println("Bilinmeyen gün");
}''',
      cikti: 'Salı',
      alistirma: '1 ile 3 arasındaki sayılara göre mevsim yazdır.',
      gorev: '1 girildiğinde Pazartesi, 2 girildiğinde Salı yazdır.',
      baslangic: 'int gun = 1;\n',
      ipucu: 'switch, case ve break kullan.',
      beklenen: 'Pazartesi',
      soru: 'switch içerisinde varsayılan durum hangisidir?',
      secenekler: ['case', 'break', 'default', 'if'],
      dogruCevap: 2,
      aciklama: 'default hiçbir case eşleşmediğinde çalışır.',
    ),
    _javaKonu(
      baslik: '15. for Döngüsü',
      anlatim: 'for döngüsü belirli sayıda tekrar yapılacak işlemlerde kullanılır.',
      kod: '''for (int i = 1; i <= 5; i++) {
    System.out.println(i);
}''',
      cikti: '1\n2\n3\n4\n5',
      alistirma: '1 den 10 a kadar sayıları yazdır.',
      gorev: '1 den 10 a kadar sayıları ekrana yazdır.',
      baslangic: 'for (int i = 1; i <= 10; i++) {\n    \n}',
      ipucu: 'System.out.println(i) kullan.',
      beklenen: '1 den 10 a kadar sayılar.',
      soru: 'for döngüsü hangi amaçla kullanılır?',
      secenekler: ['Tekrar yapmak', 'Veritabanı kurmak', 'Sınıf silmek', 'Metin birleştirmek'],
      dogruCevap: 0,
      aciklama: 'for belirli tekrar sayısı olan işlemlerde kullanılır.',
    ),
    _javaKonu(
      baslik: '16. while Döngüsü',
      anlatim: 'while döngüsü koşul doğru olduğu sürece çalışır.',
      kod: '''int i = 1;
while (i <= 3) {
    System.out.println(i);
    i++;
}''',
      cikti: '1\n2\n3',
      alistirma: 'while ile 1 den 5 e kadar sayıları yazdır.',
      gorev: 'while kullanarak 1 den 5 e kadar sayıları yazdır.',
      baslangic: 'int i = 1;\nwhile (i <= 5) {\n    \n    i++;\n}',
      ipucu: 'Koşul içinde i <= 5 kullan.',
      beklenen: '1\n2\n3\n4\n5',
      soru: 'while döngüsü ne zaman çalışır?',
      secenekler: ['Koşul doğruyken', 'Her zaman bir kez', 'Sadece koşul yanlışken', 'Hiçbir zaman'],
      dogruCevap: 0,
      aciklama: 'while koşul doğru olduğu sürece devam eder.',
    ),
    _javaKonu(
      baslik: '17. do-while Döngüsü',
      anlatim: 'do-while döngüsü koşul kontrol edilmeden önce kod bloğunu bir kez çalıştırır.',
      kod: '''int i = 1;
do {
    System.out.println(i);
    i++;
} while (i <= 3);''',
      cikti: '1\n2\n3',
      alistirma: 'do-while ile 1 den 5 e kadar sayıları yazdır.',
      gorev: 'do-while ile ekrana Merhaba yazısını üç kez yazdır.',
      baslangic: 'int i = 1;\ndo {\n    \n    i++;\n} while (i <= 3);',
      ipucu: 'Koşulu while satırında yaz.',
      beklenen: 'Merhaba üç kez yazdırılır.',
      soru: 'do-while döngüsü en az kaç kez çalışır?',
      secenekler: ['0', '1', '2', 'Koşula bağlı olarak hiç'],
      dogruCevap: 1,
      aciklama: 'Koşul sonda kontrol edildiği için en az bir kez çalışır.',
    ),
    _javaKonu(
      baslik: '18. break ve continue',
      anlatim: 'break döngüyü tamamen bitirir. continue ise o turu atlayarak sonraki tekrara geçer.',
      kod: '''for (int i = 1; i <= 5; i++) {
    if (i == 3) continue;
    System.out.println(i);
}''',
      cikti: '1\n2\n4\n5',
      alistirma: 'break kullanarak 4 sayısında döngüyü bitir.',
      gorev: '1 den 5 e kadar sayıları yazdır ancak 3 ü atla.',
      baslangic: 'for (int i = 1; i <= 5; i++) {\n    \n    System.out.println(i);\n}',
      ipucu: 'if (i == 3) continue; kullan.',
      beklenen: '1\n2\n4\n5',
      soru: 'continue ne yapar?',
      secenekler: ['Döngüyü bitirir', 'O turu atlar', 'Programı kapatır', 'Değişken oluşturur'],
      dogruCevap: 1,
      aciklama: 'continue mevcut tekrarı atlar.',
    ),
    _javaKonu(
      baslik: '19. Diziler',
      anlatim: 'Diziler aynı veri tipindeki birden fazla değeri tek değişken altında saklar. İndeksler sıfırdan başlar.',
      kod: '''int[] sayilar = {10, 20, 30};
System.out.println(sayilar[0]);''',
      cikti: '10',
      alistirma: 'Beş elemanlı bir sayı dizisi oluştur.',
      gorev: 'Üç elemanlı dizi oluştur ve ikinci elemanını yazdır.',
      baslangic: 'int[] sayilar = {10, 20, 30};\n',
      ipucu: 'İkinci eleman için sayilar[1] kullan.',
      beklenen: '20',
      soru: 'Dizilerin ilk elemanının indeksi kaçtır?',
      secenekler: ['1', '0', '-1', '2'],
      dogruCevap: 1,
      aciklama: 'Java dizilerinde indeks sıfırdan başlar.',
    ),
    _javaKonu(
      baslik: '20. Dizilerde Döngüler',
      anlatim: 'Dizilerin elemanlarına döngüler kullanılarak sırayla erişilebilir.',
      kod: '''int[] sayilar = {5, 10, 15};
for (int i = 0; i < sayilar.length; i++) {
    System.out.println(sayilar[i]);
}''',
      cikti: '5\n10\n15',
      alistirma: 'Bir dizinin tüm elemanlarını ekrana yazdır.',
      gorev: 'Dizideki sayıların toplamını hesapla.',
      baslangic: 'int[] sayilar = {2, 4, 6};\nint toplam = 0;\n',
      ipucu: 'for döngüsü ve toplam += sayilar[i] kullan.',
      beklenen: '12',
      soru: 'Dizinin eleman sayısını hangi özellik verir?',
      secenekler: ['size', 'length', 'count', 'index'],
      dogruCevap: 1,
      aciklama: 'length dizinin uzunluğunu verir.',
    ),
    _javaKonu(
      baslik: '21. String İşlemleri',
      anlatim: 'String metinleri saklar. length(), toUpperCase(), toLowerCase() gibi metotlarla metinler üzerinde işlem yapılabilir.',
      kod: '''String metin = "Java";
System.out.println(metin.length());
System.out.println(metin.toUpperCase());''',
      cikti: '4\nJAVA',
      alistirma: 'Bir metni küçük harflere dönüştür.',
      gorev: 'Bir metnin uzunluğunu ve büyük harfli hâlini yazdır.',
      baslangic: 'String metin = "Merhaba";\n',
      ipucu: 'length() ve toUpperCase() kullan.',
      beklenen: '7\nMERHABA',
      soru: 'Metni büyük harfe çevirmek için hangisi kullanılır?',
      secenekler: ['toLowerCase()', 'toUpperCase()', 'length()', 'charAt()'],
      dogruCevap: 1,
      aciklama: 'toUpperCase() metni büyük harfe dönüştürür.',
    ),
    _javaKonu(
      baslik: '22. Metotlar',
      anlatim: 'Metotlar belirli bir işi yapan kod bloklarıdır. Kod tekrarını azaltır ve programı düzenler.',
      kod: '''static void selamla() {
    System.out.println("Merhaba");
}

public static void main(String[] args) {
    selamla();
}''',
      cikti: 'Merhaba',
      alistirma: 'Toplama işlemi yapan bir metot oluştur.',
      gorev: 'selamla adında metot oluştur ve çağır.',
      baslangic: 'static void selamla() {\n    \n}\n\npublic static void main(String[] args) {\n    \n}',
      ipucu: 'Metot adını parantez ile çağır.',
      beklenen: 'Merhaba',
      soru: 'Metotların temel amacı nedir?',
      secenekler: ['Kodları düzenlemek ve tekrar kullanmak', 'Bilgisayarı kapatmak', 'Dosya oluşturmak', 'İnternet açmak'],
      dogruCevap: 0,
      aciklama: 'Metotlar kodların tekrar kullanılmasını sağlar.',
    ),
    _javaKonu(
      baslik: '23. Parametreli Metotlar',
      anlatim: 'Parametreler metotlara dışarıdan değer gönderilmesini sağlar.',
      kod: '''static void selamla(String isim) {
    System.out.println("Merhaba " + isim);
}

selamla("Ayşe");''',
      cikti: 'Merhaba Ayşe',
      alistirma: 'İsim parametresi alan metot oluştur.',
      gorev: 'İki sayı alan ve toplamlarını yazdıran metot oluştur.',
      baslangic: 'static void topla(int a, int b) {\n    \n}',
      ipucu: 'a + b işlemini yazdır.',
      beklenen: 'İki sayının toplamı görünür.',
      soru: 'Parametre ne işe yarar?',
      secenekler: ['Metoda veri gönderir', 'Döngüyü bitirir', 'Sınıfı siler', 'Programı kapatır'],
      dogruCevap: 0,
      aciklama: 'Parametreler metoda dışarıdan değer aktarır.',
    ),
    _javaKonu(
      baslik: '24. return ve Değer Döndüren Metotlar',
      anlatim: 'return metottan değer döndürür. void metotlar değer döndürmez.',
      kod: '''static int topla(int a, int b) {
    return a + b;
}

System.out.println(topla(3, 4));''',
      cikti: '7',
      alistirma: 'İki sayının çarpımını döndüren metot oluştur.',
      gorev: 'İki sayıyı toplayan ve sonucu döndüren metot yaz.',
      baslangic: 'static int topla(int a, int b) {\n    \n}',
      ipucu: 'return a + b; kullan.',
      beklenen: '7',
      soru: 'return ne işe yarar?',
      secenekler: ['Değer döndürür', 'Döngü başlatır', 'Sınıf oluşturur', 'Metin yazdırır'],
      dogruCevap: 0,
      aciklama: 'return metottan sonuç döndürür.',
    ),
    _javaKonu(
      baslik: '25. Sınıflar ve Nesneler',
      anlatim: 'Sınıflar nesnelerin özelliklerini ve davranışlarını tanımlar. Nesneler sınıflardan oluşturulur.',
      kod: '''class Araba {
    String marka = "Toyota";
}

public class Main {
    public static void main(String[] args) {
        Araba araba = new Araba();
        System.out.println(araba.marka);
    }
}''',
      cikti: 'Toyota',
      alistirma: 'Ogrenci adında bir sınıf oluştur.',
      gorev: 'Araba sınıfı oluştur ve nesnesinden marka bilgisini yazdır.',
      baslangic: 'class Araba {\n    String marka = "BMW";\n}\n\npublic class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'new Araba() ile nesne oluştur.',
      beklenen: 'BMW',
      soru: 'Nesne hangi yapıdan oluşturulur?',
      secenekler: ['Metot', 'Sınıf', 'Döngü', 'Dizi'],
      dogruCevap: 1,
      aciklama: 'Nesneler sınıflardan üretilir.',
    ),
    _javaKonu(
      baslik: '26. Constructor (Yapıcı Metot)',
      anlatim: 'Constructor nesne oluşturulurken otomatik çalışan özel yapıdır. Sınıfla aynı isme sahiptir.',
      kod: '''class Ogrenci {
    Ogrenci() {
        System.out.println("Öğrenci oluşturuldu");
    }
}''',
      cikti: 'Öğrenci oluşturuldu',
      alistirma: 'Bir constructor oluştur ve ekrana mesaj yazdır.',
      gorev: 'Kitap sınıfına constructor ekle.',
      baslangic: 'class Kitap {\n    Kitap() {\n        \n    }\n}',
      ipucu: 'Constructor adı sınıf adıyla aynı olmalı.',
      beklenen: 'Kitap nesnesi oluşturulduğunda mesaj görünür.',
      soru: 'Constructor ne zaman çalışır?',
      secenekler: ['Döngü bitince', 'Nesne oluşturulunca', 'Program kapanınca', 'Metot silinince'],
      dogruCevap: 1,
      aciklama: 'Constructor nesne oluşturulurken çağrılır.',
    ),
    _javaKonu(
      baslik: '27. Encapsulation (Kapsülleme)',
      anlatim: 'Kapsülleme sınıf verilerini private yaparak kontrollü erişim sağlamaktır. Getter ve setter metotları kullanılabilir.',
      kod: '''class Ogrenci {
    private String isim;

    public void setIsim(String isim) {
        this.isim = isim;
    }

    public String getIsim() {
        return isim;
    }
}''',
      cikti: 'Getter ve setter ile erişim sağlanır.',
      alistirma: 'private bir yaş değişkeni ve getter metodu oluştur.',
      gorev: 'Urun sınıfında private fiyat alanı ve getter-setter oluştur.',
      baslangic: 'class Urun {\n    private double fiyat;\n    \n}',
      ipucu: 'getFiyat ve setFiyat metotlarını yaz.',
      beklenen: 'Fiyat bilgisine metotlar üzerinden erişilir.',
      soru: 'private ne sağlar?',
      secenekler: ['Kontrollü erişim', 'Döngü oluşturma', 'Veri yazdırma', 'Programı başlatma'],
      dogruCevap: 0,
      aciklama: 'private üyeye doğrudan sınıf dışından erişimi sınırlar.',
    ),
    _javaKonu(
      baslik: '28. Kalıtım (Inheritance)',
      anlatim: 'Kalıtım bir sınıfın başka bir sınıfın özelliklerini ve metotlarını devralmasını sağlar. extends kullanılır.',
      kod: '''class Hayvan {
    void ses() {
        System.out.println("Ses çıkarıyor");
    }
}

class Kedi extends Hayvan {
}''',
      cikti: 'Kedi sınıfı Hayvan sınıfından özellik alır.',
      alistirma: 'Arac ve Otomobil sınıfları oluştur.',
      gorev: 'Hayvan sınıfından kalıtım alan Kedi sınıfı oluştur.',
      baslangic: 'class Hayvan {\n    void ses() {\n        System.out.println("Ses");\n    }\n}\n\nclass Kedi extends Hayvan {\n    \n}',
      ipucu: 'extends Hayvan kullan.',
      beklenen: 'Kedi nesnesi ses() metodunu kullanabilir.',
      soru: 'Java dilinde kalıtım için hangisi kullanılır?',
      secenekler: ['implements', 'extends', 'inherits', 'superclass'],
      dogruCevap: 1,
      aciklama: 'extends bir sınıftan kalıtım almak için kullanılır.',
    ),
    _javaKonu(
      baslik: '29. Polymorphism (Çok Biçimlilik)',
      anlatim: 'Çok biçimlilik aynı metot çağrısının farklı sınıflarda farklı davranış göstermesidir.',
      kod: '''class Hayvan {
    void ses() {
        System.out.println("Hayvan sesi");
    }
}

class Kedi extends Hayvan {
    void ses() {
        System.out.println("Miyav");
    }
}''',
      cikti: 'Miyav',
      alistirma: 'Hayvan ve Köpek sınıflarında ses metodunu farklı yaz.',
      gorev: 'Kedi sınıfında üst sınıfın ses metodunu yeniden tanımla.',
      baslangic: 'class Hayvan {\n    void ses() {\n        System.out.println("Ses");\n    }\n}\n\nclass Kedi extends Hayvan {\n    \n}',
      ipucu: '@Override kullanabilirsin.',
      beklenen: 'Kedi sınıfının kendi ses metodu çalışır.',
      soru: 'Polymorphism ne anlama gelir?',
      secenekler: ['Çok biçimlilik', 'Kapsülleme', 'Kalıtım', 'Değişken'],
      dogruCevap: 0,
      aciklama: 'Polymorphism çok biçimlilik anlamına gelir.',
    ),
    _javaKonu(
      baslik: '30. Abstraction (Soyutlama)',
      anlatim: 'Soyutlama gereksiz ayrıntıları gizleyerek önemli özellikleri gösterir. abstract sınıflar ve metotlar kullanılabilir.',
      kod: '''abstract class Hayvan {
    abstract void ses();
}

class Kedi extends Hayvan {
    void ses() {
        System.out.println("Miyav");
    }
}''',
      cikti: 'Miyav',
      alistirma: 'abstract bir şekil sınıfı oluştur.',
      gorev: 'abstract Metot sınıfı ve ondan türeyen bir sınıf oluştur.',
      baslangic: 'abstract class Sekil {\n    abstract void ciz();\n}\n\nclass Kare extends Sekil {\n    \n}',
      ipucu: 'ciz() metodunu alt sınıfta tanımla.',
      beklenen: 'Alt sınıf soyut metodu gerçekleştirir.',
      soru: 'Soyut sınıf tanımlamak için hangisi kullanılır?',
      secenekler: ['static', 'abstract', 'private', 'final'],
      dogruCevap: 1,
      aciklama: 'abstract soyut sınıf ve metot tanımlar.',
    ),
    _javaKonu(
      baslik: '31. Interface (Arayüz)',
      anlatim: 'Interface sınıfların uygulaması gereken metotları tanımlar. Bir sınıf implements ile arayüzü uygular.',
      kod: '''interface Ucan {
    void uc();
}

class Kus implements Ucan {
    public void uc() {
        System.out.println("Kuş uçuyor");
    }
}''',
      cikti: 'Kuş uçuyor',
      alistirma: 'Yazdirilabilir adında bir interface oluştur.',
      gorev: 'Ucan interface oluştur ve Kus sınıfında uygula.',
      baslangic: 'interface Ucan {\n    void uc();\n}\n\nclass Kus implements Ucan {\n    \n}',
      ipucu: 'implements kullan ve uc metodunu tanımla.',
      beklenen: 'Kuş uçuyor',
      soru: 'Interface uygulamak için hangisi kullanılır?',
      secenekler: ['extends', 'implements', 'import', 'new'],
      dogruCevap: 1,
      aciklama: 'implements bir sınıfın interface uygulamasını sağlar.',
    ),
    _javaKonu(
      baslik: '32. static Anahtar Kelimesi',
      anlatim: 'static üyeler nesneye değil sınıfa aittir. Nesne oluşturmadan sınıf adı üzerinden erişilebilir.',
      kod: '''class Matematik {
    static int topla(int a, int b) {
        return a + b;
    }
}

System.out.println(Matematik.topla(2, 3));''',
      cikti: '5',
      alistirma: 'static bir metot oluştur.',
      gorev: 'Matematik sınıfında static kare metodu oluştur.',
      baslangic: 'class Matematik {\n    static int kare(int sayi) {\n        \n    }\n}',
      ipucu: 'return sayi * sayi; kullan.',
      beklenen: '5 sayısı için 25 döner.',
      soru: 'static üyeler neye aittir?',
      secenekler: ['Nesneye', 'Sınıfa', 'Döngüye', 'Diziye'],
      dogruCevap: 1,
      aciklama: 'static üyeler sınıfa aittir.',
    ),
    _javaKonu(
      baslik: '33. ArrayList',
      anlatim: 'ArrayList boyutu dinamik olarak değişebilen bir liste yapısıdır. Eleman ekleme ve silme işlemleri yapılabilir.',
      kod: '''import java.util.ArrayList;

ArrayList<String> isimler = new ArrayList<>();
isimler.add("Ali");
isimler.add("Ayşe");
System.out.println(isimler);''',
      cikti: '[Ali, Ayşe]',
      alistirma: 'Bir ArrayList oluşturup üç şehir ekle.',
      gorev: 'İsim listesi oluştur ve iki isim ekleyip yazdır.',
      baslangic: 'import java.util.ArrayList;\n\nArrayList<String> isimler = new ArrayList<>();\n',
      ipucu: 'add() metodunu kullan.',
      beklenen: 'İki isim listede görünür.',
      soru: 'ArrayList hangi özelliğe sahiptir?',
      secenekler: ['Boyutu değişemez', 'Boyutu dinamik değişir', 'Sadece sayı tutar', 'Sadece tek eleman tutar'],
      dogruCevap: 1,
      aciklama: 'ArrayList eleman sayısına göre büyüyüp küçülebilir.',
    ),
    _javaKonu(
      baslik: '34. HashMap',
      anlatim: 'HashMap anahtar-değer çiftleri saklar. Her anahtar bir değere karşılık gelir.',
      kod: '''import java.util.HashMap;

HashMap<String, Integer> notlar = new HashMap<>();
notlar.put("Ali", 85);
System.out.println(notlar.get("Ali"));''',
      cikti: '85',
      alistirma: 'İsim ve yaş bilgilerini HashMap içinde sakla.',
      gorev: 'Ürün adlarını ve fiyatlarını HashMap içinde tut.',
      baslangic: 'import java.util.HashMap;\n\nHashMap<String, Integer> fiyatlar = new HashMap<>();\n',
      ipucu: 'put() ile anahtar ve değer ekle.',
      beklenen: 'Eklenen ürünün fiyatı görüntülenir.',
      soru: 'HashMap hangi yapıda veri saklar?',
      secenekler: ['Anahtar-değer', 'Sadece liste', 'Sadece metin', 'Sıralı dizi'],
      dogruCevap: 0,
      aciklama: 'HashMap anahtar ve değer çiftleri tutar.',
    ),
    _javaKonu(
      baslik: '35. Exception Handling',
      anlatim: 'Hata yönetimi programın beklenmeyen durumlarda kontrollü çalışmasını sağlar. try, catch ve finally kullanılır.',
      kod: '''try {
    int sonuc = 10 / 0;
} catch (Exception e) {
    System.out.println("Bir hata oluştu");
}''',
      cikti: 'Bir hata oluştu',
      alistirma: 'Hatalı bir sayı dönüşümünü catch ile yakala.',
      gorev: 'Sıfıra bölme işlemini try-catch ile kontrol et.',
      baslangic: 'try {\n    int sonuc = 10 / 0;\n} catch (Exception e) {\n    \n}',
      ipucu: 'catch bloğunda hata mesajı yazdır.',
      beklenen: 'Hata kontrollü şekilde yakalanır.',
      soru: 'Hataları yakalamak için hangisi kullanılır?',
      secenekler: ['try-catch', 'if-else', 'for-while', 'class-object'],
      dogruCevap: 0,
      aciklama: 'try-catch çalışma zamanı hatalarını yakalamaya yardımcı olur.',
    ),
    _javaKonu(
      baslik: '36. Dosya İşlemleri',
      anlatim: 'Java dosya oluşturma, okuma ve yazma işlemleri için çeşitli sınıflar sunar.',
      kod: '''import java.io.File;
import java.io.IOException;

File dosya = new File("ornek.txt");
try {
    if (dosya.createNewFile()) {
        System.out.println("Dosya oluşturuldu");
    }
} catch (IOException e) {
    System.out.println("Hata oluştu");
}''',
      cikti: 'Dosya oluşturuldu (dosya daha önce yoksa).',
      alistirma: 'File sınıfının görevini araştır.',
      gorev: 'ornek.txt adında dosya oluşturan kod yaz.',
      baslangic: 'import java.io.File;\nimport java.io.IOException;\n\nFile dosya = new File("ornek.txt");\n',
      ipucu: 'createNewFile() metodunu kullan.',
      beklenen: 'Dosya mevcut değilse oluşturulur.',
      soru: 'Java dosya işlemlerinde kullanılan sınıf hangisidir?',
      secenekler: ['Scanner', 'File', 'String', 'Math'],
      dogruCevap: 1,
      aciklama: 'File sınıfı dosya ve dizin işlemlerinde kullanılır.',
    ),
    _javaKonu(
      baslik: '37. Paketler ve import',
      anlatim: 'Paketler sınıfları düzenli gruplara ayırır. import başka paketlerdeki sınıfları kullanmayı sağlar.',
      kod: '''import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
    }
}''',
      cikti: 'Scanner sınıfı kullanılabilir.',
      alistirma: 'ArrayList sınıfını import et.',
      gorev: 'Scanner sınıfını import ederek kullanıcıdan veri al.',
      baslangic: 'import java.util.Scanner;\n\npublic class Main {\n    public static void main(String[] args) {\n        \n    }\n}',
      ipucu: 'Scanner nesnesi oluştur.',
      beklenen: 'Kullanıcıdan veri alınabilir.',
      soru: 'import ne işe yarar?',
      secenekler: ['Başka paketlerdeki sınıfları kullanmayı sağlar', 'Programı kapatır', 'Döngü başlatır', 'Değişken siler'],
      dogruCevap: 0,
      aciklama: 'import başka paketlerdeki sınıflara erişim sağlar.',
    ),
    _javaKonu(
      baslik: '38. Enum',
      anlatim: 'enum sabit değerlerden oluşan özel bir veri tipidir. Günler veya durumlar gibi sınırlı seçeneklerde kullanılır.',
      kod: '''enum Gun {
    PAZARTESI, SALI, CARSAMBA
}

Gun bugun = Gun.SALI;
System.out.println(bugun);''',
      cikti: 'SALI',
      alistirma: 'Mevsimleri tutan bir enum oluştur.',
      gorev: 'Haftanın günlerini içeren Gun enum yapısı oluştur.',
      baslangic: 'enum Gun {\n    \n}',
      ipucu: 'PAZARTESI, SALI ve CARSAMBA değerlerini ekle.',
      beklenen: 'Enum içinde gün değerleri bulunur.',
      soru: 'enum ne için kullanılır?',
      secenekler: ['Sabit seçenekler tanımlamak', 'Dosya okumak', 'Döngü kurmak', 'Metot çağırmak'],
      dogruCevap: 0,
      aciklama: 'enum sınırlı ve sabit değerleri tanımlar.',
    ),
    _javaKonu(
      baslik: '39. Lambda İfadeleri',
      anlatim: 'Lambda ifadeleri fonksiyonel arayüzlerin kısa şekilde uygulanmasını sağlar. -> işareti kullanılır.',
      kod: '''interface Mesaj {
    void yaz();
}

Mesaj mesaj = () -> System.out.println("Merhaba");
mesaj.yaz();''',
      cikti: 'Merhaba',
      alistirma: 'Bir lambda ifadesiyle ekrana mesaj yazdır.',
      gorev: 'Runnable arayüzünü lambda ile kullan.',
      baslangic: 'Runnable gorev = () -> {\n    \n};',
      ipucu: 'Kod bloğunda System.out.println() kullan.',
      beklenen: 'Lambda bloğundaki mesaj yazdırılır.',
      soru: 'Lambda ifadesinde hangi işaret kullanılır?',
      secenekler: ['=>', '->', '==', '::'],
      dogruCevap: 1,
      aciklama: 'Java lambda ifadelerinde -> işareti kullanılır.',
    ),
    _javaKonu(
      baslik: '40. Java Genel Tekrar',
      anlatim: 'Bu bölümde değişkenler, koşullar, döngüler, diziler, metotlar ve nesne yönelimli programlama konuları birlikte kullanılır.',
      kod: '''public class Main {
    public static void main(String[] args) {
        int[] notlar = {70, 80, 90};
        int toplam = 0;

        for (int not : notlar) {
            toplam += not;
        }

        double ortalama = toplam / 3.0;
        System.out.println(ortalama);
    }
}''',
      cikti: '80.0',
      alistirma: 'Bir sayı dizisinin ortalamasını hesapla.',
      gorev: 'Üç öğrencinin notlarını bir dizide tut ve ortalamalarını hesaplayıp yazdır.',
      baslangic: 'int[] notlar = {60, 80, 100};\nint toplam = 0;\n',
      ipucu: 'for döngüsüyle toplamı bul, sonra üçe böl.',
      beklenen: '80.0',
      soru: 'Java programlarının başlangıç metodu hangisidir?',
      secenekler: ['start()', 'main()', 'run()', 'open()'],
      dogruCevap: 1,
      aciklama: 'Java uygulamasının başlangıç noktası main metodudur.',
    ),
  ],
);
