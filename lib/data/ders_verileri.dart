import '../models/ders.dart';
import 'package:flutter/material.dart';

final List<Ders> cDersler = [
  Ders(
    ad: 'C Programlama',
    aciklama: 'Temel programlama ve algoritma geliştirme',
    ikon: Icons.terminal,
    konular: [
      Konu(
        baslik: 'Programlama Nedir?',
        anlatim: '''
Programlama, bilgisayara belirli görevleri
yaptırmak için komutlar yazma işlemidir.

Programlama sayesinde hesaplama yapabilir,
uygulamalar geliştirebilir ve problemleri
çözebiliriz.

Programlama dilleri, bilgisayar ile iletişim
kurmamızı sağlar.
''',
        
ornekKodlar: [
  OrnekKod(
    baslik: 'İlk C Programımız',
    kod: '''
#include <stdio.h>

int main() {
    printf("Merhaba Dünya!");
    return 0;
}
''',
    aciklama: '''
#include <stdio.h> : Ekrana yazı yazdırmak için gerekli kütüphaneyi ekler.

int main() : Programın çalışmaya başladığı ana fonksiyondur.

printf() : Ekrana yazı yazdırır.

return 0 : Programın başarıyla sona erdiğini belirtir.
''',
    cikti: 'Merhaba Dünya!',
  ),
  OrnekKod(
    baslik: 'Birden Fazla Satır Yazdırma',
    kod: '''
#include <stdio.h>

int main() {
    printf("CodeNest");
    printf("C Programlama");
    return 0;
}
''',
    aciklama: '''
İlk printf() ekrana CodeNest yazdırır.

İkinci printf() ekrana C Programlama yazdırır.

İki komutta da printf() kullanıldığı için metinler yan yana yazdırılır.
''',
    cikti: 'CodeNestC Programlama',
  ),
],

        alistirmalar: [
          'Programlamanın ne olduğunu kendi cümlelerinle açıkla.',
          'Günlük hayattan bir algoritma örneği yaz.',
          'Bir sayının karesini hesaplayan algoritmanın adımlarını oluştur.',
        ],
        
sorular: [
  Soru(
    soruMetni: 'Programlama nedir?',
    secenekler: [
      'Bilgisayara komut verme süreci',
      'Bilgisayarın fiziksel parçaları',
      'İnternette gezinme işlemi',
      'Dosya silme işlemi',
    ],
    dogruCevap: 0,
    aciklama: 'Programlama, bilgisayara belirli görevleri yaptırmak için komutlar yazma sürecidir.',
  ),
  Soru(
    soruMetni: 'Programlama dilleri ne için kullanılır?',
    secenekler: [
      'Bilgisayarın rengini değiştirmek',
      'Bilgisayara talimat vermek',
      'Ekranı temizlemek',
      'İnternet hızını artırmak',
    ],
    dogruCevap: 1,
    aciklama: 'Programlama dilleri, bilgisayara hangi işlemleri yapacağını anlatmak için kullanılır.',
  ),
  Soru(
    soruMetni: 'Aşağıdakilerden hangisi bir programlama dilidir?',
    secenekler: [
      'Windows',
      'Google Chrome',
      'C',
      'Microsoft Word',
    ],
    dogruCevap: 2,
    aciklama: 'C, yazılım geliştirmek için kullanılan bir programlama dilidir.',
  ),
  Soru(
    soruMetni: 'Programlama ile aşağıdakilerden hangisi yapılabilir?',
    secenekler: [
      'Hesaplama yapmak',
      'Uygulama geliştirmek',
      'Problemleri çözmek',
      'Hepsi',
    ],
    dogruCevap: 3,
    aciklama: 'Programlama ile hesaplama yapılabilir, uygulamalar geliştirilebilir ve problemler çözülebilir.',
  ),
  Soru(
    soruMetni: 'Bir problemi çözmek için izlenen sıralı adımlara ne denir?',
    secenekler: [
      'Algoritma',
      'Donanım',
      'Dosya',
      'Klasör',
    ],
    dogruCevap: 0,
    aciklama: 'Algoritma, bir problemi çözmek veya bir görevi tamamlamak için izlenen sıralı adımlardır.',
  ),
],

      ),

      // 2. KONU
      Konu(
        baslik: 'Algoritma ve Akış Şemaları',
        anlatim: '''
Algoritma, bir problemi çözmek veya bir işlemi
gerçekleştirmek için izlenen sıralı adımlardır.

Bilgisayar programlamasında algoritmalar,
kod yazmadan önce çözüm yolunu belirlememizi sağlar.

Bir algoritma hazırlanırken:
1. Problem belirlenir.
2. Girdiler belirlenir.
3. İşlem adımları oluşturulur.
4. Sonuç elde edilir.

Akış şeması ise algoritmanın şekillerle
gösterilmesidir.

Temel akış şeması sembolleri:

Oval: Başlangıç ve bitiş.
Paralelkenar: Veri girişi ve çıkışı.
Dikdörtgen: İşlem.
Eşkenar dörtgen: Karar.
Ok: İşlem yönü.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'İki Sayının Toplamı',
            kod: '''
#include <stdio.h>

int main() {
    int sayi1 = 10;
    int sayi2 = 20;
    int toplam = sayi1 + sayi2;

    printf("Toplam: %d", toplam);

    return 0;
}
''',
            aciklama: '''
Önce iki sayı tanımlanır.
Daha sonra sayılar toplanır.
Sonuç toplam değişkenine aktarılır.
printf() ile sonuç ekrana yazdırılır.
''',
            cikti: 'Toplam: 30',
          ),
          OrnekKod(
            baslik: 'Bir Sayının Karesi',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 5;
    int kare = sayi * sayi;

    printf("Kare: %d", kare);

    return 0;
}
''',
            aciklama: '''
Sayı değişkenine 5 değeri atanır.
Sayı kendisiyle çarpılır.
Elde edilen sonuç ekrana yazdırılır.
''',
            cikti: 'Kare: 25',
          ),
        ],
        alistirmalar: [
          'Günlük hayattan bir algoritma örneği oluştur.',
          'İki sayının toplamını bulan algoritmayı adım adım yaz.',
          'Bir sayının tek mi çift mi olduğunu bulan algoritmayı oluştur.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Toplama Programı',
            gorev: 'İki sayıyı toplayan bir C programı yaz.',
            ipucu: 'İki int değişkeni ve bir toplam değişkeni kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    
    return 0;
}
''',
            beklenenCikti: 'Toplam: 30',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Algoritma nedir?',
            secenekler: [
              'Sıralı çözüm adımları',
              'Bilgisayar parçası',
              'Programlama editörü',
              'İşletim sistemi',
            ],
            dogruCevap: 0,
            aciklama: 'Algoritma, bir problemi çözmek için izlenen sıralı adımlardır.',
          ),
          Soru(
            soruMetni: 'Akış şeması neyi gösterir?',
            secenekler: [
              'Bilgisayarın hızını',
              'Algoritmanın görsel gösterimini',
              'Dosya boyutunu',
              'İnternet bağlantısını',
            ],
            dogruCevap: 1,
            aciklama: 'Akış şeması algoritmayı şekiller kullanarak gösterir.',
          ),
          Soru(
            soruMetni: 'Akış şemasında karar sembolü hangisidir?',
            secenekler: [
              'Daire',
              'Dikdörtgen',
              'Eşkenar dörtgen',
              'Oval',
            ],
            dogruCevap: 2,
            aciklama: 'Karar işlemleri eşkenar dörtgen ile gösterilir.',
          ),
          Soru(
            soruMetni: 'Akış şemasında başlangıç ve bitiş hangi şekille gösterilir?',
            secenekler: [
              'Oval',
              'Dikdörtgen',
              'Ok',
              'Paralelkenar',
            ],
            dogruCevap: 0,
            aciklama: 'Başlangıç ve bitiş için oval sembolü kullanılır.',
          ),
          Soru(
            soruMetni: 'Algoritma ne zaman hazırlanmalıdır?',
            secenekler: [
              'Program bittikten sonra',
              'Kod yazmadan önce',
              'Bilgisayar kapandıktan sonra',
              'Sadece hata oluştuğunda',
            ],
            dogruCevap: 1,
            aciklama: 'Algoritma, kodlamadan önce çözüm yolunu planlamamızı sağlar.',
          ),
        ],
      ),

      // 3. KONU
      Konu(
        baslik: 'C Programının Yapısı',
        anlatim: '''
C dilinde yazılan programların belirli bir yapısı vardır.

Bir C programının temel bölümleri:

1. Kütüphaneler
2. main() fonksiyonu
3. Değişken tanımlamaları
4. Program komutları
5. return ifadesi

#include <stdio.h> ifadesi standart giriş
çıkış kütüphanesini programa ekler.

main() programın başlangıç noktasıdır.

Süslü parantezler { } fonksiyonun
başlangıç ve bitiş sınırlarını belirtir.

C dilinde komutların sonunda noktalı virgül
(;) kullanılır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'C Programının Temel Yapısı',
            kod: '''
#include <stdio.h>

int main() {
    printf("Merhaba!");

    return 0;
}
''',
            aciklama: '''
#include <stdio.h> kütüphaneyi ekler.
int main() ana fonksiyondur.
printf() ekrana yazı yazdırır.
return 0 programı sonlandırır.
''',
            cikti: 'Merhaba!',
          ),
          OrnekKod(
            baslik: 'Birden Fazla Komut',
            kod: '''
#include <stdio.h>

int main() {
    printf("Birinci satir\\n");
    printf("Ikinci satir\\n");

    return 0;
}
''',
            aciklama: '''
Her printf() ayrı bir komuttur.
\\n ifadesi yeni satıra geçilmesini sağlar.
''',
            cikti: 'Birinci satir\nIkinci satir',
          ),
        ],
        alistirmalar: [
          'Bir C programının temel bölümlerini yaz.',
          'main() fonksiyonunun görevini açıkla.',
          'Ekrana üç farklı satır yazdıran programın algoritmasını oluştur.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'İlk Programını Yaz',
            gorev: 'Ekrana adını ve CodeNest yazısını ayrı satırlarda yazdır.',
            ipucu: 'printf() ve \\n kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {

    return 0;
}
''',
            beklenenCikti: 'Adin\nCodeNest',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'C programının başlangıç noktası hangisidir?',
            secenekler: ['printf()', 'main()', '#include', 'return'],
            dogruCevap: 1,
            aciklama: 'C programının çalışması main() fonksiyonundan başlar.',
          ),
          Soru(
            soruMetni: 'stdio.h ne işe yarar?',
            secenekler: [
              'Giriş ve çıkış işlemlerini sağlar',
              'Bilgisayarı kapatır',
              'Değişkenleri siler',
              'Programı renklendirir',
            ],
            dogruCevap: 0,
            aciklama: 'stdio.h standart giriş ve çıkış fonksiyonlarını içerir.',
          ),
          Soru(
            soruMetni: 'C dilinde komutların sonunda genellikle ne kullanılır?',
            secenekler: ['Virgül', 'İki nokta', 'Noktalı virgül', 'Nokta'],
            dogruCevap: 2,
            aciklama: 'C dilinde ifadelerin sonunda noktalı virgül kullanılır.',
          ),
          Soru(
            soruMetni: 'return 0 ne anlama gelir?',
            secenekler: [
              'Program hata verdi',
              'Program başarıyla tamamlandı',
              'Ekran temizlendi',
              'Yeni değişken oluşturuldu',
            ],
            dogruCevap: 1,
            aciklama: 'return 0 genellikle programın başarılı şekilde tamamlandığını belirtir.',
          ),
          Soru(
            soruMetni: 'Fonksiyonun gövdesini hangi semboller sınırlar?',
            secenekler: [
              '( )',
              '[ ]',
              '< >',
              '{ }',
            ],
            dogruCevap: 3,
            aciklama: 'Süslü parantezler fonksiyonun gövdesini sınırlar.',
          ),
        ],
      ),

      // 4. KONU
      Konu(
        baslik: 'Değişkenler',
        anlatim: '''
Değişkenler, program içerisinde veri saklamak için kullanılan isimlendirilmiş alanlardır.

Bir değişken oluştururken önce veri tipini, sonra değişkenin adını yazarız.

Örneğin:
int yas = 20;

Burada int veri tipini, yas değişken adını, 20 ise başlangıç değerini belirtir.

Değişkenlerin değerleri program çalışırken değiştirilebilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Değişken Tanımlama',
            kod: '''
#include <stdio.h>

int main() {
    int yas = 20;
    printf("%d", yas);
    return 0;
}
''',
            aciklama: '''
int yas = 20; ifadesi yas adında bir tam sayı değişkeni oluşturur.
%d, tam sayı değerini yazdırmak için kullanılır.
''',
            cikti: '20',
          ),
          OrnekKod(
            baslik: 'Değişken Değerini Değiştirme',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 10;
    sayi = 25;
    printf("%d", sayi);
    return 0;
}
''',
            aciklama: '''
Önce sayi değişkenine 10 değeri verilir.
Daha sonra değeri 25 olarak değiştirilir.
Ekrana son değer yazdırılır.
''',
            cikti: '25',
          ),
        ],
        alistirmalar: [
          'Değişkenin ne olduğunu kendi cümlelerinle açıkla.',
          'yas adında 18 değerine sahip bir tam sayı değişkeni oluştur.',
          'Bir değişkenin değerini değiştiren algoritma yaz.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Kişisel Bilgiler',
            gorev: 'Adını bir metin değişkeninde, yaşını bir tam sayı değişkeninde tut ve ekrana yazdır.',
            ipucu: 'char dizi ve int veri tiplerini araştır.',
            baslangicKodu: '''
#include <stdio.h>

int main() {

    return 0;
}
''',
            beklenenCikti: 'Ad: Ayse\nYas: 20',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Değişkenler ne amaçla kullanılır?',
            secenekler: ['Veri saklamak', 'Bilgisayarı kapatmak', 'Ekranı temizlemek', 'Dosya silmek'],
            dogruCevap: 0,
            aciklama: 'Değişkenler programda veri saklamak için kullanılır.',
          ),
          Soru(
            soruMetni: 'Tam sayı değişkeni hangi anahtar kelimeyle tanımlanır?',
            secenekler: ['float', 'int', 'char', 'void'],
            dogruCevap: 1,
            aciklama: 'int tam sayı veri tipi için kullanılır.',
          ),
          Soru(
            soruMetni: 'int sayi = 15; ifadesinde değişkenin adı nedir?',
            secenekler: ['int', '15', 'sayi', '=',],
            dogruCevap: 2,
            aciklama: 'Değişkenin adı sayi olarak belirlenmiştir.',
          ),
          Soru(
            soruMetni: 'Bir değişkenin değeri sonradan değiştirilebilir mi?',
            secenekler: ['Hayır', 'Evet', 'Sadece metinlerde', 'Sadece döngülerde'],
            dogruCevap: 1,
            aciklama: 'Değişkenin değeri program çalışırken yeniden atanabilir.',
          ),
          Soru(
            soruMetni: 'int yas = 20; ifadesindeki 20 nedir?',
            secenekler: ['Değişken adı', 'Veri tipi', 'Değişkenin değeri', 'Fonksiyon'],
            dogruCevap: 2,
            aciklama: '20 değişkene atanan başlangıç değeridir.',
          ),
        ],
      ),

      // 5. KONU
      Konu(
        baslik: 'Veri Tipleri',
        anlatim: '''
Veri tipleri, değişkenlerde hangi türde verilerin saklanacağını belirler.

C dilinde sık kullanılan veri tipleri şunlardır:

int: Tam sayılar.
float: Ondalıklı sayılar.
double: Daha hassas ondalıklı sayılar.
char: Tek bir karakter.

Doğru veri tipini seçmek, programın doğru çalışmasına yardımcı olur.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Farklı Veri Tipleri',
            kod: '''
#include <stdio.h>

int main() {
    int yas = 20;
    float boy = 1.65;
    char harf = 'A';

    printf("%d\\n", yas);
    printf("%.2f\\n", boy);
    printf("%c", harf);

    return 0;
}
''',
            aciklama: '''
int tam sayı saklar.
float ondalıklı sayı saklar.
char tek karakter saklar.
%d, %f ve %c bu değerleri yazdırmak için kullanılır.
''',
            cikti: '20\n1.65\nA',
          ),
          OrnekKod(
            baslik: 'Double Veri Tipi',
            kod: '''
#include <stdio.h>

int main() {
    double pi = 3.141592;
    printf("%.4f", pi);
    return 0;
}
''',
            aciklama: '''
double ondalıklı sayıları daha yüksek hassasiyetle saklayabilir.
%.4f sayının virgülden sonra dört basamağını gösterir.
''',
            cikti: '3.1416',
          ),
        ],
        alistirmalar: [
          'int, float, double ve char veri tiplerini açıkla.',
          'Bir öğrencinin yaşı ve notu için uygun veri tiplerini seç.',
          'Dört farklı veri tipi kullanarak örnek değişkenler oluştur.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Veri Tiplerini Kullan',
            gorev: 'Bir tam sayı, bir ondalıklı sayı ve bir karakter değişkeni oluşturup ekrana yazdır.',
            ipucu: '%d, %f ve %c biçim belirteçlerini kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {

    return 0;
}
''',
            beklenenCikti: '25\n12.50\nB',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Tam sayılar için hangi veri tipi kullanılır?',
            secenekler: ['float', 'char', 'int', 'double'],
            dogruCevap: 2,
            aciklama: 'int tam sayıları saklar.',
          ),
          Soru(
            soruMetni: 'Tek karakter saklamak için hangisi kullanılır?',
            secenekler: ['char', 'int', 'double', 'float'],
            dogruCevap: 0,
            aciklama: 'char tek karakter saklamak için kullanılır.',
          ),
          Soru(
            soruMetni: 'Ondalıklı sayı saklayabilen veri tipi hangisidir?',
            secenekler: ['int', 'float', 'char', 'void'],
            dogruCevap: 1,
            aciklama: 'float ondalıklı sayıları saklar.',
          ),
          Soru(
            soruMetni: '%d hangi veri tipiyle ilişkilidir?',
            secenekler: ['char', 'float', 'int', 'string'],
            dogruCevap: 2,
            aciklama: '%d tam sayı değerlerini göstermek için kullanılır.',
          ),
          Soru(
            soruMetni: '3.14 değerini saklamak için hangisi uygundur?',
            secenekler: ['char', 'float', 'int', 'void'],
            dogruCevap: 1,
            aciklama: 'float ondalıklı sayılar için uygundur.',
          ),
        ],
      ),

      // 6. KONU
      Konu(
        baslik: 'Sabitler',
        anlatim: '''
Sabitler, program boyunca değerinin değiştirilmemesi gereken verilerdir.

C dilinde sabit tanımlamak için const anahtar kelimesi kullanılabilir.

Örneğin:
const int yas = 20;

Bu değişkene daha sonra farklı bir değer atamaya çalışmak hataya neden olur.

Sabitler, programda değişmemesi gereken bilgileri korumaya yardımcı olur.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Const Kullanımı',
            kod: '''
#include <stdio.h>

int main() {
    const int gun = 7;
    printf("%d", gun);
    return 0;
}
''',
            aciklama: '''
const, değişkenin değerinin sonradan değiştirilmesini engeller.
gun değişkeninin değeri 7 olarak belirlenmiştir.
''',
            cikti: '7',
          ),
          OrnekKod(
            baslik: 'Pi Sabiti',
            kod: '''
#include <stdio.h>

int main() {
    const float pi = 3.14;
    float yaricap = 5;

    printf("%.2f", pi * yaricap * yaricap);
    return 0;
}
''',
            aciklama: '''
pi sabiti 3.14 değerini tutar.
Dairenin alanı pi çarpı yarıçapın karesi ile hesaplanır.
''',
            cikti: '78.50',
          ),
        ],
        alistirmalar: [
          'Sabit ve değişken arasındaki farkı açıkla.',
          'const kullanarak 100 değerinde bir sabit oluştur.',
          'Bir dairenin pi değerini sabit kullanarak tanımla.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Sabit ile Hesaplama',
            gorev: 'const kullanarak KDV oranı için bir sabit oluştur ve 1000 TL üzerinden örnek hesaplama yap.',
            ipucu: 'const float ve printf() kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {

    return 0;
}
''',
            beklenenCikti: 'KDV: 200',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'C dilinde sabit tanımlamak için hangi kelime kullanılır?',
            secenekler: ['int', 'const', 'printf', 'return'],
            dogruCevap: 1,
            aciklama: 'const sabit değer tanımlamak için kullanılır.',
          ),
          Soru(
            soruMetni: 'Sabitlerin temel özelliği nedir?',
            secenekler: ['Sürekli değişmeleri', 'Değerlerinin değişmemesi', 'Sadece metin tutmaları', 'Silinmeleri'],
            dogruCevap: 1,
            aciklama: 'Sabitlerin değeri program boyunca değiştirilmemelidir.',
          ),
          Soru(
            soruMetni: 'Hangisi doğru bir sabit tanımıdır?',
            secenekler: ['const int x = 5;', 'constant x = 5;', 'int const = x;', 'x const 5;'],
            dogruCevap: 0,
            aciklama: 'const int x = 5; geçerli bir sabit tanımıdır.',
          ),
          Soru(
            soruMetni: 'Sabitler neden kullanılır?',
            secenekler: ['Değişmemesi gereken değerleri korumak', 'Ekranı kapatmak', 'Döngü oluşturmak', 'Dosya açmak'],
            dogruCevap: 0,
            aciklama: 'Sabitler değişmemesi gereken bilgileri korur.',
          ),
          Soru(
            soruMetni: 'const int x = 10; tanımından sonra x değerini değiştirmek uygun mudur?',
            secenekler: ['Evet', 'Hayır', 'Sadece printf ile', 'Sadece scanf ile'],
            dogruCevap: 1,
            aciklama: 'const ile tanımlanan bir değere yeniden değer atanmamalıdır.',
          ),
        ],
      ),

      // 7. KONU
      Konu(
        baslik: 'Ekrana Çıktı Verme (printf)',
        anlatim: '''
printf() fonksiyonu, C dilinde ekrana metin ve değişken değerleri yazdırmak için kullanılır.

Metinler çift tırnak içinde yazılır.

Değişkenleri yazdırırken biçim belirteçlerinden yararlanılır.

%d tam sayı, %f ondalıklı sayı, %c karakter, %s karakter dizisi için kullanılır.

\\n ifadesi yeni satıra geçilmesini sağlar.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Metin Yazdırma',
            kod: '''
#include <stdio.h>

int main() {
    printf("Merhaba CodeNest!");
    return 0;
}
''',
            aciklama: 'printf() tırnak içindeki metni ekrana yazdırır.',
            cikti: 'Merhaba CodeNest!',
          ),
          OrnekKod(
            baslik: 'Değişken Yazdırma',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 15;
    float notu = 85.5;

    printf("Sayi: %d\\n", sayi);
    printf("Not: %.1f", notu);

    return 0;
}
''',
            aciklama: '''
%d tam sayı değerini yazdırır.
%.1f ondalıklı sayıyı bir basamakla gösterir.
\\n yeni satıra geçer.
''',
            cikti: 'Sayi: 15\nNot: 85.5',
          ),
        ],
        alistirmalar: [
          'printf() fonksiyonunun görevini açıkla.',
          'Ekrana üç ayrı satırda üç farklı metin yazdır.',
          'Bir değişkenin değerini printf() ile ekrana yazdır.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Bilgi Ekranı',
            gorev: 'Ekrana uygulama adını, ders adını ve konu numarasını ayrı satırlarda yazdır.',
            ipucu: 'Her satır için printf() ve \\n kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {

    return 0;
}
''',
            beklenenCikti: 'CodeNest\nC Programlama\nKonu: 7',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Ekrana yazı yazdırmak için hangi fonksiyon kullanılır?',
            secenekler: ['scanf()', 'printf()', 'main()', 'return'],
            dogruCevap: 1,
            aciklama: 'printf() ekrana çıktı verir.',
          ),
          Soru(
            soruMetni: '%d ne için kullanılır?',
            secenekler: ['Karakter', 'Metin', 'Tam sayı', 'Ondalıklı sayı'],
            dogruCevap: 2,
            aciklama: '%d tam sayı değerleri içindir.',
          ),
          Soru(
            soruMetni: '\\n ifadesinin görevi nedir?',
            secenekler: ['Yeni satıra geçmek', 'Programı bitirmek', 'Sayı toplamak', 'Değişken oluşturmak'],
            dogruCevap: 0,
            aciklama: '\\n yeni satır karakteridir.',
          ),
          Soru(
            soruMetni: '%c hangi veri tipini yazdırır?',
            secenekler: ['int', 'char', 'float', 'double'],
            dogruCevap: 1,
            aciklama: '%c tek karakter yazdırmak için kullanılır.',
          ),
          Soru(
            soruMetni: 'Metin yazdırırken metin hangi işaretlerin arasına yazılır?',
            secenekler: ['Parantez', 'Süslü parantez', 'Çift tırnak', 'Köşeli parantez'],
            dogruCevap: 2,
            aciklama: 'printf() içindeki metinler çift tırnak içinde yazılır.',
          ),
        ],
      ),

      // 8. KONU
      Konu(
        baslik: 'Klavyeden Veri Alma (scanf)',
        anlatim: '''
scanf() fonksiyonu, kullanıcıdan klavye aracılığıyla veri almak için kullanılır.

Alınan veri bir değişkende saklanır.

Örneğin:
scanf("%d", &yas);

Burada %d tam sayı alınacağını belirtir.
& işareti değişkenin bellek adresini ifade eder.

Veri tipine uygun biçim belirteci kullanmak önemlidir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Kullanıcıdan Sayı Alma',
            kod: '''
#include <stdio.h>

int main() {
    int sayi;

    printf("Bir sayi gir: ");
    scanf("%d", &sayi);

    printf("Girdigin sayi: %d", sayi);
    return 0;
}
''',
            aciklama: '''
scanf("%d", &sayi) kullanıcıdan tam sayı alır.
Girilen değer sayi değişkenine kaydedilir.
''',
            cikti: 'Bir sayi gir: 15\nGirdigin sayi: 15',
          ),
          OrnekKod(
            baslik: 'İki Sayıyı Toplama',
            kod: '''
#include <stdio.h>

int main() {
    int a, b;

    printf("Iki sayi gir: ");
    scanf("%d %d", &a, &b);

    printf("Toplam: %d", a + b);
    return 0;
}
''',
            aciklama: '''
scanf() ile iki sayı alınır.
a + b işlemi bu sayıları toplar.
''',
            cikti: 'Iki sayi gir: 10 20\nToplam: 30',
          ),
        ],
        alistirmalar: [
          'scanf() fonksiyonunun görevini açıkla.',
          'Kullanıcıdan yaşını isteyen bir algoritma yaz.',
          'Kullanıcıdan iki sayı alıp farkını hesapla.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Yaş Hesaplama',
            gorev: 'Kullanıcıdan doğum yılını al ve yaklaşık yaşını hesaplayıp ekrana yazdır.',
            ipucu: '2026 - dogumYili işlemini kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {

    return 0;
}
''',
            beklenenCikti: 'Dogum yili: 2006\nYasiniz: 20',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Kullanıcıdan veri almak için hangi fonksiyon kullanılır?',
            secenekler: ['printf()', 'scanf()', 'return', 'main()'],
            dogruCevap: 1,
            aciklama: 'scanf() klavyeden veri alır.',
          ),
          Soru(
            soruMetni: 'scanf() içinde & işareti neden kullanılır?',
            secenekler: ['Değişkenin adresini vermek', 'Sayıyı toplamak', 'Ekrana yazmak', 'Programı bitirmek'],
            dogruCevap: 0,
            aciklama: '& değişkenin bellek adresini belirtir.',
          ),
          Soru(
            soruMetni: 'Tam sayı almak için hangi biçim belirteci kullanılır?',
            secenekler: ['%c', '%f', '%d', '%s'],
            dogruCevap: 2,
            aciklama: '%d tam sayı değerleri içindir.',
          ),
          Soru(
            soruMetni: 'scanf("%d", &yas); komutunda alınan veri nereye kaydedilir?',
            secenekler: ['printf içine', 'yas değişkenine', 'main içine', 'stdio.h içine'],
            dogruCevap: 1,
            aciklama: 'Girilen tam sayı yas değişkenine kaydedilir.',
          ),
          Soru(
            soruMetni: 'scanf() hangi işlem için kullanılır?',
            secenekler: ['Çıktı verme', 'Kullanıcıdan giriş alma', 'Döngü kurma', 'Fonksiyon bitirme'],
            dogruCevap: 1,
            aciklama: 'scanf() kullanıcı girdilerini almak için kullanılır.',
          ),
        ],
      ),

      // 9. KONU
      Konu(
        baslik: 'Aritmetik Operatörler',
        anlatim: '''
Aritmetik operatörler matematiksel işlemler yapmak için kullanılır.

+ Toplama
- Çıkarma
* Çarpma
/ Bölme
% Mod alma (kalanı bulma)

Örneğin 10 % 3 işleminin sonucu 1 olur.
Çünkü 10 sayısı 3'e bölündüğünde kalan 1'dir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Temel Matematik İşlemleri',
            kod: '''
#include <stdio.h>

int main() {
    int a = 20, b = 5;

    printf("Toplam: %d\\n", a + b);
    printf("Fark: %d\\n", a - b);
    printf("Carpim: %d\\n", a * b);
    printf("Bolum: %d", a / b);

    return 0;
}
''',
            aciklama: '''
+ toplama, - çıkarma, * çarpma ve / bölme işlemi yapar.
İşlemlerin sonuçları printf() ile ekrana yazdırılır.
''',
            cikti: 'Toplam: 25\nFark: 15\nCarpim: 100\nBolum: 4',
          ),
          OrnekKod(
            baslik: 'Mod Alma İşlemi',
            kod: '''
#include <stdio.h>

int main() {
    int sonuc = 17 % 5;
    printf("Kalan: %d", sonuc);
    return 0;
}
''',
            aciklama: '''
% operatörü bölme işleminden kalanı bulur.
17 sayısının 5 ile bölümünden kalan 2'dir.
''',
            cikti: 'Kalan: 2',
          ),
        ],
        alistirmalar: [
          'C dilindeki beş temel aritmetik operatörü yaz.',
          '25 ve 4 sayılarıyla toplama, çıkarma ve çarpma işlemleri yap.',
          'Bir sayının 2 ile bölümünden kalanı bulan algoritma oluştur.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Hesap Makinesi',
            gorev: 'İki tam sayı tanımla ve bu sayılarla dört temel matematik işlemini gerçekleştir.',
            ipucu: '+, -, * ve / operatörlerini kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int a = 12;
    int b = 4;

    return 0;
}
''',
            beklenenCikti: 'Toplam: 16\nFark: 8\nCarpim: 48\nBolum: 3',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Toplama işlemi için hangi operatör kullanılır?',
            secenekler: ['-', '+', '*', '%'],
            dogruCevap: 1,
            aciklama: '+ operatörü toplama yapar.',
          ),
          Soru(
            soruMetni: '10 % 4 işleminin sonucu kaçtır?',
            secenekler: ['2', '4', '6', '2.5'],
            dogruCevap: 0,
            aciklama: '10 sayısının 4 ile bölümünden kalan 2 olur.',
          ),
          Soru(
            soruMetni: 'Çarpma işlemi hangi operatörle yapılır?',
            secenekler: ['/', '*', '+', '%'],
            dogruCevap: 1,
            aciklama: '* çarpma operatörüdür.',
          ),
          Soru(
            soruMetni: '20 / 5 işleminin sonucu kaçtır?',
            secenekler: ['2', '5', '4', '15'],
            dogruCevap: 2,
            aciklama: '20 bölü 5 işleminin sonucu 4 olur.',
          ),
          Soru(
            soruMetni: 'Çıkarma işlemi için hangi operatör kullanılır?',
            secenekler: ['+', '-', '*', '/'],
            dogruCevap: 1,
            aciklama: '- operatörü çıkarma yapar.',
          ),
        ],
      ),

      // 10. KONU
      Konu(
        baslik: 'Karşılaştırma Operatörleri',
        anlatim: '''
Karşılaştırma operatörleri iki değeri karşılaştırmak için kullanılır.

== Eşit mi?
!= Eşit değil mi?
> Büyük mü?
< Küçük mü?
>= Büyük veya eşit mi?
<= Küçük veya eşit mi?

Karşılaştırma işlemlerinin sonucu doğru veya yanlış olur.

C dilinde doğru sonuç 1, yanlış sonuç 0 olarak ifade edilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Sayıları Karşılaştırma',
            kod: '''
#include <stdio.h>

int main() {
    int a = 10;
    int b = 20;

    printf("%d", a < b);
    return 0;
}
''',
            aciklama: '''
a < b ifadesi 10 sayısının 20'den küçük olup olmadığını kontrol eder.
Sonuç doğru olduğu için 1 yazdırılır.
''',
            cikti: '1',
          ),
          OrnekKod(
            baslik: 'Eşitlik Kontrolü',
            kod: '''
#include <stdio.h>

int main() {
    int yas = 18;

    printf("%d", yas == 18);
    return 0;
}
''',
            aciklama: '''
== iki değerin eşit olup olmadığını kontrol eder.
yas değişkeni 18 olduğu için sonuç doğrudur.
''',
            cikti: '1',
          ),
        ],
        alistirmalar: [
          'Altı karşılaştırma operatörünü anlamlarıyla birlikte yaz.',
          'İki sayının eşit olup olmadığını kontrol eden ifade oluştur.',
          'Bir sayının 50 veya daha büyük olup olmadığını karşılaştır.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Karşılaştırma Yap',
            gorev: 'İki sayı tanımla ve ilk sayının ikinci sayıdan büyük olup olmadığını ekrana yazdır.',
            ipucu: '> operatörünü kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int a = 25;
    int b = 15;

    return 0;
}
''',
            beklenenCikti: '1',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Eşitlik kontrolü için hangi operatör kullanılır?',
            secenekler: ['=', '==', '!=', '>='],
            dogruCevap: 1,
            aciklama: '== iki değerin eşitliğini kontrol eder.',
          ),
          Soru(
            soruMetni: '10 > 5 ifadesinin sonucu nedir?',
            secenekler: ['0', '1', '10', '5'],
            dogruCevap: 1,
            aciklama: '10, 5 sayısından büyük olduğu için sonuç doğrudur.',
          ),
          Soru(
            soruMetni: 'Eşit değildir operatörü hangisidir?',
            secenekler: ['==', '>=', '!=', '<='],
            dogruCevap: 2,
            aciklama: '!= iki değerin eşit olmadığını kontrol eder.',
          ),
          Soru(
            soruMetni: 'Küçük veya eşit operatörü hangisidir?',
            secenekler: ['<', '<=', '>=', '=='],
            dogruCevap: 1,
            aciklama: '<= küçük veya eşit anlamına gelir.',
          ),
          Soru(
            soruMetni: '5 == 8 ifadesinin sonucu nedir?',
            secenekler: ['1', '8', '0', '5'],
            dogruCevap: 2,
            aciklama: '5 ve 8 eşit olmadığı için sonuç yanlıştır ve 0 olur.',
          ),
        ],
      ),

      // 11. KONU
      Konu(
        baslik: 'Mantıksal Operatörler',
        anlatim: '''
Mantıksal operatörler birden fazla koşulu birlikte değerlendirmek için kullanılır.

&& VE operatörüdür. İki koşul da doğruysa sonuç doğrudur.

|| VEYA operatörüdür. Koşullardan en az biri doğruysa sonuç doğrudur.

! DEĞİL operatörüdür. Bir koşulun sonucunu tersine çevirir.

Bu operatörler özellikle koşul yapılarında sık kullanılır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'VE Operatörü',
            kod: '''
#include <stdio.h>

int main() {
    int yas = 20;
    int izin = 1;

    printf("%d", yas >= 18 && izin == 1);
    return 0;
}
''',
            aciklama: '''
&& iki koşulun da doğru olmasını ister.
Yaş 18 veya daha büyük ve izin 1 olduğu için sonuç 1 olur.
''',
            cikti: '1',
          ),
          OrnekKod(
            baslik: 'VEYA Operatörü',
            kod: '''
#include <stdio.h>

int main() {
    int not = 45;
    int ekPuan = 1;

    printf("%d", not >= 50 || ekPuan == 1);
    return 0;
}
''',
            aciklama: '''
|| operatöründe koşullardan birinin doğru olması yeterlidir.
İlk koşul yanlış, ikinci koşul doğru olduğu için sonuç 1 olur.
''',
            cikti: '1',
          ),
        ],
        alistirmalar: [
          '&&, || ve ! operatörlerini açıkla.',
          'Bir sayının hem 10 dan büyük hem de 100 den küçük olduğunu kontrol et.',
          'İki koşuldan en az birinin doğru olmasını sağlayan ifade yaz.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Giriş Koşulu',
            gorev: 'Bir kişinin yaşının 18 veya üzerinde ve üyelik durumunun aktif olup olmadığını kontrol et.',
            ipucu: '&& operatörünü kullan. Aktif üyelik için 1 değerini kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int yas = 20;
    int uyelik = 1;

    return 0;
}
''',
            beklenenCikti: 'Giris izni: 1',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'VE operatörü hangisidir?',
            secenekler: ['||', '&&', '!', '=='],
            dogruCevap: 1,
            aciklama: '&& iki koşulun da doğru olmasını ister.',
          ),
          Soru(
            soruMetni: 'VEYA operatörü hangisidir?',
            secenekler: ['&&', '!=', '||', '!'],
            dogruCevap: 2,
            aciklama: '|| koşullardan en az birinin doğru olmasını yeterli görür.',
          ),
          Soru(
            soruMetni: '! operatörünün görevi nedir?',
            secenekler: ['Toplama yapmak', 'Sonucu tersine çevirmek', 'Çarpma yapmak', 'Değer atamak'],
            dogruCevap: 1,
            aciklama: '! mantıksal değeri tersine çevirir.',
          ),
          Soru(
            soruMetni: '1 && 0 ifadesinin sonucu nedir?',
            secenekler: ['1', '0', '2', '10'],
            dogruCevap: 1,
            aciklama: 'VE işleminde iki koşulun da doğru olması gerekir.',
          ),
          Soru(
            soruMetni: '1 || 0 ifadesinin sonucu nedir?',
            secenekler: ['0', '2', '1', '10'],
            dogruCevap: 2,
            aciklama: 'VEYA işleminde bir koşulun doğru olması yeterlidir.',
          ),
        ],
      ),

      // 12. KONU
      Konu(
        baslik: 'Atama ve Artırma Operatörleri',
        anlatim: '''
Atama operatörleri değişkenlere değer vermek ve mevcut değerleri güncellemek için kullanılır.

= Değer atar.
+= Mevcut değere ekleme yapar.
-= Mevcut değerden çıkarır.
*= Mevcut değerle çarpar.
/= Mevcut değeri böler.

++ değeri bir artırır.
-- değeri bir azaltır.

Bu işlemler kodu daha kısa yazmamızı sağlar.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Artırma ve Azaltma',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 5;

    sayi++;
    printf("%d\\n", sayi);

    sayi--;
    printf("%d", sayi);

    return 0;
}
''',
            aciklama: '''
sayi++ değeri bir artırır.
sayi-- değeri bir azaltır.
''',
            cikti: '6\n5',
          ),
          OrnekKod(
            baslik: 'Kısa Atama İşlemleri',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 10;

    sayi += 5;
    printf("%d", sayi);

    return 0;
}
''',
            aciklama: '''
sayi += 5 ifadesi sayi = sayi + 5 ile aynı işlemi yapar.
Sonuç 15 olur.
''',
            cikti: '15',
          ),
        ],
        alistirmalar: [
          '++, --, += ve -= operatörlerinin görevlerini yaz.',
          '10 değerindeki bir değişkeni iki artır.',
          'Bir değişkenin değerini 5 azaltan kod yaz.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Sayaç Oluştur',
            gorev: '10 dan başlayan bir değişkeni üç kez artır ve son değerini yazdır.',
            ipucu: '++ operatörünü üç kez kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int sayac = 10;

    return 0;
}
''',
            beklenenCikti: 'Sayac: 13',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Değer atamak için hangi operatör kullanılır?',
            secenekler: ['==', '=', '!=', '++'],
            dogruCevap: 1,
            aciklama: '= değişkene değer atar.',
          ),
          Soru(
            soruMetni: '++ operatörünün görevi nedir?',
            secenekler: ['Bir azaltmak', 'İki artırmak', 'Bir artırmak', 'Sıfırlamak'],
            dogruCevap: 2,
            aciklama: '++ değeri bir artırır.',
          ),
          Soru(
            soruMetni: '-- operatörü ne yapar?',
            secenekler: ['Bir artırır', 'Bir azaltır', 'İki artırır', 'Değer siler'],
            dogruCevap: 1,
            aciklama: '-- değeri bir azaltır.',
          ),
          Soru(
            soruMetni: 'x += 3 ifadesi hangisiyle aynıdır?',
            secenekler: ['x = 3', 'x = x + 3', 'x = x - 3', 'x = x * 3'],
            dogruCevap: 1,
            aciklama: '+= mevcut değere ekleme yapar.',
          ),
          Soru(
            soruMetni: 'int x = 8; x++; işleminden sonra x kaç olur?',
            secenekler: ['7', '8', '9', '10'],
            dogruCevap: 2,
            aciklama: 'Artırma operatörü değeri bir artırır.',
          ),
        ],
      ),

      // 13. KONU
      Konu(
        baslik: 'Tür Dönüşümleri',
        anlatim: '''
Tür dönüşümü, bir verinin bir veri tipinden başka bir veri tipine çevrilmesidir.

Örneğin int türündeki bir değeri float türüne dönüştürebiliriz.

Otomatik dönüşüm, C dilinin uygun gördüğü durumlarda kendiliğinden gerçekleşir.

Açık dönüşüm ise programcı tarafından parantez içinde hedef veri tipi yazılarak yapılır.

Örneğin:
float sonuc = (float) 5 / 2;

Bu işlemde 5 sayısı float türüne dönüştürülür.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Açık Tür Dönüşümü',
            kod: '''
#include <stdio.h>

int main() {
    int a = 5;
    int b = 2;

    float sonuc = (float) a / b;

    printf("%.2f", sonuc);
    return 0;
}
''',
            aciklama: '''
(float) a ifadesi a değişkenini float türüne dönüştürür.
Böylece bölme işleminde ondalıklı sonuç elde edilir.
''',
            cikti: '2.50',
          ),
          OrnekKod(
            baslik: 'Otomatik Tür Dönüşümü',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 10;
    float sonuc = sayi;

    printf("%.1f", sonuc);
    return 0;
}
''',
            aciklama: '''
Tam sayı olan sayi değişkeni float değişkenine aktarılır.
C dili uygun dönüşümü otomatik yapar.
''',
            cikti: '10.0',
          ),
        ],
        alistirmalar: [
          'Tür dönüşümünün ne olduğunu açıkla.',
          '5 ve 2 sayılarıyla ondalıklı bölme işlemi yap.',
          'int türündeki bir sayıyı float türüne dönüştür.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Ondalıklı Bölme',
            gorev: 'İki tam sayı değişkeni oluştur ve bunların bölümünü tür dönüşümü kullanarak ondalıklı yazdır.',
            ipucu: '(float) ifadesini kullan.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int a = 7;
    int b = 2;

    return 0;
}
''',
            beklenenCikti: 'Sonuc: 3.50',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Tür dönüşümü ne anlama gelir?',
            secenekler: ['Değişkeni silmek', 'Veri tipini değiştirmek', 'Programı kapatmak', 'Dosya açmak'],
            dogruCevap: 1,
            aciklama: 'Tür dönüşümü verinin bir tipten başka bir tipe çevrilmesidir.',
          ),
          Soru(
            soruMetni: 'Açık tür dönüşümünde hangi yazım kullanılır?',
            secenekler: ['[float]', '(float)', '{float}', '<float>'],
            dogruCevap: 1,
            aciklama: 'Hedef veri tipi parantez içinde yazılır.',
          ),
          Soru(
            soruMetni: '(float) 5 / 2 işleminin sonucu nedir?',
            secenekler: ['2', '2.5', '3', '7'],
            dogruCevap: 1,
            aciklama: 'Float dönüşümü sayesinde ondalıklı bölme yapılır.',
          ),
          Soru(
            soruMetni: 'int türü hangi veri türünü ifade eder?',
            secenekler: ['Karakter', 'Metin', 'Tam sayı', 'Ondalıklı sayı'],
            dogruCevap: 2,
            aciklama: 'int tam sayı veri tipidir.',
          ),
          Soru(
            soruMetni: 'C dilinde otomatik tür dönüşümü ne zaman gerçekleşir?',
            secenekler: ['Uygun veri tipi dönüşümü gerektiğinde', 'Her zaman kullanıcı isteyince', 'Sadece program bittiğinde', 'Hiçbir zaman'],
            dogruCevap: 0,
            aciklama: 'C, bazı uyumlu işlemlerde tür dönüşümünü otomatik yapar.',
          ),
        ],
      ),
      // 14. KOŞUL YAPILARI (IF-ELSE)
      Konu(
        baslik: 'Koşul Yapıları (if-else)',
        anlatim: '''
Koşul yapıları, programın belirli bir duruma göre
farklı işlemler yapmasını sağlar.

if komutu, koşul doğruysa çalışır.
else komutu, koşul yanlışsa çalışır.

Koşul ifadelerinde karşılaştırma operatörleri
kullanılır. Örneğin ==, !=, >, <, >= ve <=.

Programlar koşul yapıları sayesinde karar verebilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Basit if kullanımı',
            kod: '''
#include <stdio.h>

int main() {
    int yas = 20;

    if (yas >= 18) {
        printf("Reşitsiniz.");
    }

    return 0;
}
''',
            aciklama: 'Yaş 18 veya daha büyükse mesaj ekrana yazdırılır.',
            cikti: 'Reşitsiniz.',
          ),
          OrnekKod(
            baslik: 'if-else kullanımı',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 7;

    if (sayi % 2 == 0) {
        printf("Çift sayı");
    } else {
        printf("Tek sayı");
    }

    return 0;
}
''',
            aciklama: 'Sayının 2 ile bölümünden kalan kontrol edilir.',
            cikti: 'Tek sayı',
          ),
        ],
        alistirmalar: [
          'Bir sayının pozitif olup olmadığını kontrol eden programı yazın.',
          'Bir kişinin yaşının 18 veya üzerinde olup olmadığını kontrol edin.',
          'Girilen sayının çift mi tek mi olduğunu bulun.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Not Kontrolü',
            gorev: 'Kullanıcının notunu alın. Not 50 veya üzerindeyse Geçti, değilse Kaldı yazdırın.',
            ipucu: 'if (not >= 50) koşulunu kullanabilirsiniz.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int not;

    printf("Notunuzu girin: ");
    scanf("%d", &not);

    // Koşul kontrolünü buraya yazın

    return 0;
}
''',
            beklenenCikti: 'Not 70 ise: Geçti',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'if komutunun görevi nedir?',
            secenekler: [
              'Döngü oluşturmak',
              'Koşul kontrol etmek',
              'Değişken silmek',
              'Programı bitirmek',
            ],
            dogruCevap: 1,
            aciklama: 'if, belirtilen koşulun doğru olup olmadığını kontrol eder.',
          ),
          Soru(
            soruMetni: 'else ne zaman çalışır?',
            secenekler: [
              'Koşul doğru olduğunda',
              'Her zaman',
              'Koşul yanlış olduğunda',
              'Program başlamadan önce',
            ],
            dogruCevap: 2,
            aciklama: 'else, if koşulu yanlış olduğunda çalışır.',
          ),
          Soru(
            soruMetni: 'Eşitlik kontrolü için hangi operatör kullanılır?',
            secenekler: ['=', '==', '!=', '>='],
            dogruCevap: 1,
            aciklama: '== iki değerin eşit olup olmadığını kontrol eder.',
          ),
          Soru(
            soruMetni: 'if yapısında koşul hangi parantez içine yazılır?',
            secenekler: ['{}', '[]', '()', '<>'],
            dogruCevap: 2,
            aciklama: 'Koşul normal parantez içinde yazılır.',
          ),
          Soru(
            soruMetni: 'if-else yapısı ne sağlar?',
            secenekler: [
              'Karar verme',
              'Dosya oluşturma',
              'Dizi tanımlama',
              'Bellek ayırma',
            ],
            dogruCevap: 0,
            aciklama: 'if-else, koşula göre farklı kodların çalışmasını sağlar.',
          ),
        ],
      ),

      // 15. İÇ İÇE KOŞULLAR
      Konu(
        baslik: 'İç İçe Koşullar',
        anlatim: '''
Bir if yapısının içinde başka bir if yapısı
kullanılmasına iç içe koşullar denir.

Birden fazla koşulun sıralı şekilde kontrol
edilmesi gerektiğinde kullanılır.

İlk koşul doğruysa ikinci koşul kontrol edilebilir.
Bu yöntemle daha ayrıntılı karar mekanizmaları
oluşturulabilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'İki koşul kontrolü',
            kod: '''
#include <stdio.h>

int main() {
    int yas = 20;
    int izin = 1;

    if (yas >= 18) {
        if (izin == 1) {
            printf("İşlem yapılabilir.");
        }
    }

    return 0;
}
''',
            aciklama: 'Önce yaş, ardından izin durumu kontrol edilir.',
            cikti: 'İşlem yapılabilir.',
          ),
          OrnekKod(
            baslik: 'Not ve devam kontrolü',
            kod: '''
#include <stdio.h>

int main() {
    int not = 75;
    int devam = 80;

    if (not >= 50) {
        if (devam >= 70) {
            printf("Dersi geçtiniz.");
        }
    }

    return 0;
}
''',
            aciklama: 'İki koşul da doğru olduğunda mesaj yazdırılır.',
            cikti: 'Dersi geçtiniz.',
          ),
        ],
        alistirmalar: [
          'Bir sayının hem pozitif hem de çift olup olmadığını kontrol edin.',
          'Yaşı 18 veya üzeri olan ve sınav notu 50 veya üzeri olan kişiyi başarılı kabul edin.',
          'Bir sayının 10 ile 100 arasında olup olmadığını iki koşulla kontrol edin.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Öğrenci Başarı Kontrolü',
            gorev: 'Öğrencinin notunu ve devam oranını alın. Notu 50, devamı 70 veya üzerindeyse başarılı yazdırın.',
            ipucu: 'Bir if bloğunun içine ikinci bir if bloğu yerleştirin.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int not, devam;

    printf("Not: ");
    scanf("%d", &not);

    printf("Devam oranı: ");
    scanf("%d", &devam);

    // İç içe koşulları buraya yazın

    return 0;
}
''',
            beklenenCikti: 'Not 75 ve devam 80 ise: Başarılı',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'İç içe koşul ne demektir?',
            secenekler: [
              'Bir if içinde başka bir if kullanmak',
              'Bir döngüyü bitirmek',
              'Değişken tanımlamak',
              'Fonksiyon silmek',
            ],
            dogruCevap: 0,
            aciklama: 'Bir koşul bloğunun içinde başka bir koşul bulunabilir.',
          ),
          Soru(
            soruMetni: 'İç içe if yapısı neden kullanılır?',
            secenekler: [
              'Ekranı temizlemek',
              'Birden fazla koşulu kontrol etmek',
              'Dosya açmak',
              'Dizi silmek',
            ],
            dogruCevap: 1,
            aciklama: 'Birden fazla koşulun sırayla değerlendirilmesini sağlar.',
          ),
          Soru(
            soruMetni: 'Dıştaki if koşulu yanlışsa içteki if çalışır mı?',
            secenekler: ['Evet', 'Hayır', 'Her zaman', 'Sadece bir kez'],
            dogruCevap: 1,
            aciklama: 'Dıştaki blok çalışmadığı için içindeki kodlara ulaşılmaz.',
          ),
          Soru(
            soruMetni: 'if koşulunun kod bloğu hangi karakterlerle belirtilir?',
            secenekler: ['()', '[]', '{}', '<>'],
            dogruCevap: 2,
            aciklama: 'Kod bloğu süslü parantezlerle belirtilir.',
          ),
          Soru(
            soruMetni: 'İç içe koşullarda kaç tane if kullanılabilir?',
            secenekler: [
              'Yalnızca bir',
              'En fazla iki',
              'Birden fazla',
              'Hiç kullanılamaz',
            ],
            dogruCevap: 2,
            aciklama: 'Gerektiğinde birden fazla iç içe koşul kullanılabilir.',
          ),
        ],
      ),

      // 16. SWITCH-CASE
      Konu(
        baslik: 'switch-case',
        anlatim: '''
switch-case, bir değişkenin değerine göre
farklı kodların çalıştırılmasını sağlar.

Birden fazla seçenek olduğunda if-else yerine
kullanılabilir.

case her bir seçeneği belirtir.
break, ilgili seçeneğin işlemi bittikten sonra
switch yapısından çıkılmasını sağlar.
default ise hiçbir seçenek eşleşmediğinde çalışır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Gün seçimi',
            kod: '''
#include <stdio.h>

int main() {
    int gun = 2;

    switch (gun) {
        case 1:
            printf("Pazartesi");
            break;
        case 2:
            printf("Salı");
            break;
        default:
            printf("Geçersiz gün");
    }

    return 0;
}
''',
            aciklama: 'gun değişkeninin değerine uygun case çalışır.',
            cikti: 'Salı',
          ),
          OrnekKod(
            baslik: 'İşlem seçimi',
            kod: '''
#include <stdio.h>

int main() {
    int secim = 1;

    switch (secim) {
        case 1:
            printf("Toplama");
            break;
        case 2:
            printf("Çıkarma");
            break;
        default:
            printf("Geçersiz seçim");
    }

    return 0;
}
''',
            aciklama: 'Kullanılan sayıya göre işlem adı yazdırılır.',
            cikti: 'Toplama',
          ),
        ],
        alistirmalar: [
          '1-7 arasında girilen sayıya göre haftanın gününü yazdırın.',
          '1, 2 ve 3 seçimlerine göre farklı mesajlar yazdırın.',
          'Bir harfe göre basit bir menü oluşturan switch yapısı yazın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Basit Menü',
            gorev: 'Kullanıcıdan 1, 2 veya 3 seçmesini isteyin. Seçime göre Toplama, Çıkarma veya Çarpma yazdırın.',
            ipucu: 'switch, case ve break komutlarını kullanın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int secim;

    printf("1- Toplama\\n");
    printf("2- Cikarma\\n");
    printf("3- Carpma\\n");
    scanf("%d", &secim);

    // switch yapısını buraya yazın

    return 0;
}
''',
            beklenenCikti: 'Seçim 1 ise: Toplama',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'switch yapısının amacı nedir?',
            secenekler: [
              'Çoklu seçim yapmak',
              'Döngü oluşturmak',
              'Dizi tanımlamak',
              'Değişken silmek',
            ],
            dogruCevap: 0,
            aciklama: 'switch, bir değere göre farklı seçenekleri çalıştırır.',
          ),
          Soru(
            soruMetni: 'case neyi belirtir?',
            secenekler: [
              'Döngü sayısını',
              'Bir seçeneği',
              'Fonksiyon adını',
              'Değişken türünü',
            ],
            dogruCevap: 1,
            aciklama: 'Her case, kontrol edilecek bir değeri belirtir.',
          ),
          Soru(
            soruMetni: 'break komutu ne işe yarar?',
            secenekler: [
              'Programı başlatır',
              'Değişken oluşturur',
              'switch yapısından çıkar',
              'Ekrana yazı yazar',
            ],
            dogruCevap: 2,
            aciklama: 'break, switch bloğundan çıkılmasını sağlar.',
          ),
          Soru(
            soruMetni: 'default ne zaman çalışır?',
            secenekler: [
              'Her zaman',
              'Hiçbir case eşleşmediğinde',
              'İlk case çalıştığında',
              'Program bittiğinde',
            ],
            dogruCevap: 1,
            aciklama: 'default, eşleşen bir case olmadığında çalışır.',
          ),
          Soru(
            soruMetni: 'switch yapısında seçenekler hangi kelimeyle yazılır?',
            secenekler: ['if', 'for', 'case', 'while'],
            dogruCevap: 2,
            aciklama: 'Seçenekler case anahtar kelimesiyle belirtilir.',
          ),
        ],
      ),

      // 17. FOR DÖNGÜSÜ
      Konu(
        baslik: 'for Döngüsü',
        anlatim: '''
for döngüsü, bir kod bloğunu belirli sayıda
tekrarlamak için kullanılır.

Üç temel bölümden oluşur:
1. Başlangıç değeri
2. Döngünün devam koşulu
3. Artırma veya azaltma işlemi

Döngü, koşul doğru olduğu sürece çalışmaya devam eder.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: '1’den 5’e kadar sayılar',
            kod: '''
#include <stdio.h>

int main() {
    int i;

    for (i = 1; i <= 5; i++) {
        printf("%d\\n", i);
    }

    return 0;
}
''',
            aciklama: 'i değişkeni 1’den başlar ve 5’e kadar artar.',
            cikti: '1\n2\n3\n4\n5',
          ),
          OrnekKod(
            baslik: 'Sayıların toplamı',
            kod: '''
#include <stdio.h>

int main() {
    int i, toplam = 0;

    for (i = 1; i <= 5; i++) {
        toplam += i;
    }

    printf("%d", toplam);

    return 0;
}
''',
            aciklama: '1’den 5’e kadar olan sayılar toplanır.',
            cikti: '15',
          ),
        ],
        alistirmalar: [
          '1’den 10’a kadar sayıları ekrana yazdırın.',
          '1’den 20’ye kadar çift sayıları yazdırın.',
          '1’den 10’a kadar olan sayıların toplamını bulun.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Çarpım Tablosu',
            gorev: 'Kullanıcıdan bir sayı alın ve bu sayının 1’den 10’a kadar çarpım tablosunu yazdırın.',
            ipucu: 'for döngüsü ve printf kullanın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int sayi, i;

    printf("Bir sayi girin: ");
    scanf("%d", &sayi);

    // for döngüsünü buraya yazın

    return 0;
}
''',
            beklenenCikti: 'Sayı 3 ise: 3 x 1 = 3 ... 3 x 10 = 30',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'for döngüsü ne için kullanılır?',
            secenekler: [
              'Tekrarlı işlemler',
              'Değişken silme',
              'Dosya açma',
              'Programı kapatma',
            ],
            dogruCevap: 0,
            aciklama: 'for, belirli koşullara göre kodları tekrarlar.',
          ),
          Soru(
            soruMetni: 'for döngüsünde başlangıç değeri nerede yazılır?',
            secenekler: [
              'İlk bölümde',
              'İkinci bölümde',
              'Üçüncü bölümde',
              'Döngü dışında zorunlu olarak',
            ],
            dogruCevap: 0,
            aciklama: 'Başlangıç değeri for parantezinin ilk bölümündedir.',
          ),
          Soru(
            soruMetni: 'i++ ne anlama gelir?',
            secenekler: [
              'i değerini azaltır',
              'i değerini bir artırır',
              'i değerini siler',
              'i değerini sıfırlar',
            ],
            dogruCevap: 1,
            aciklama: 'i++ değişkenin değerini bir artırır.',
          ),
          Soru(
            soruMetni: 'for döngüsünün devam etmesi için ne gerekir?',
            secenekler: [
              'Koşulun doğru olması',
              'Koşulun yanlış olması',
              'break yazılması',
              'return yazılması',
            ],
            dogruCevap: 0,
            aciklama: 'Döngü koşulu doğru olduğu sürece devam eder.',
          ),
          Soru(
            soruMetni: 'for döngüsünün bölümleri hangi parantez içindedir?',
            secenekler: ['{}', '[]', '()', '<>'],
            dogruCevap: 2,
            aciklama: 'for döngüsünün üç bölümü normal parantez içinde yazılır.',
          ),
        ],
      ),

      // 18. WHILE DÖNGÜSÜ
      Konu(
        baslik: 'while Döngüsü',
        anlatim: '''
while döngüsü, belirtilen koşul doğru olduğu
sürece kod bloğunu tekrar çalıştırır.

Koşul döngü başlamadan önce kontrol edilir.
Koşul başlangıçta yanlışsa döngü hiç çalışmayabilir.

Döngü içerisinde koşulu değiştiren bir işlem
yapılmalıdır. Aksi durumda sonsuz döngü oluşabilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: '1’den 5’e kadar sayılar',
            kod: '''
#include <stdio.h>

int main() {
    int i = 1;

    while (i <= 5) {
        printf("%d\\n", i);
        i++;
    }

    return 0;
}
''',
            aciklama: 'i değeri 5 olana kadar sayılar yazdırılır.',
            cikti: '1\n2\n3\n4\n5',
          ),
          OrnekKod(
            baslik: 'Sayıların toplamı',
            kod: '''
#include <stdio.h>

int main() {
    int i = 1;
    int toplam = 0;

    while (i <= 4) {
        toplam += i;
        i++;
    }

    printf("%d", toplam);

    return 0;
}
''',
            aciklama: '1’den 4’e kadar sayılar toplanır.',
            cikti: '10',
          ),
        ],
        alistirmalar: [
          'while kullanarak 1’den 10’a kadar sayıları yazdırın.',
          'while ile 1’den 20’ye kadar çift sayıları yazdırın.',
          'while kullanarak 1’den 5’e kadar sayıların toplamını bulun.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Geriye Sayma',
            gorev: '10’dan 1’e kadar sayıları while döngüsüyle ekrana yazdırın.',
            ipucu: 'Değişkeni 10’dan başlatıp her tekrarda bir azaltın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int sayi = 10;

    // while döngüsünü buraya yazın

    return 0;
}
''',
            beklenenCikti: '10 9 8 7 6 5 4 3 2 1',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'while döngüsü ne zaman çalışır?',
            secenekler: [
              'Koşul doğru olduğunda',
              'Koşul yanlış olduğunda',
              'Sadece bir kez',
              'Program bittiğinde',
            ],
            dogruCevap: 0,
            aciklama: 'while, koşul doğru olduğu sürece çalışır.',
          ),
          Soru(
            soruMetni: 'while döngüsünde koşul ne zaman kontrol edilir?',
            secenekler: [
              'Döngü bittikten sonra',
              'Döngü başlamadan önce',
              'Program kapanırken',
              'Her zaman en son',
            ],
            dogruCevap: 1,
            aciklama: 'while koşulu döngü gövdesinden önce kontrol edilir.',
          ),
          Soru(
            soruMetni: 'while döngüsünde sayaç artırılmazsa ne olabilir?',
            secenekler: [
              'Program hızlanır',
              'Sonsuz döngü oluşabilir',
              'Değişken silinir',
              'Kod otomatik düzelir',
            ],
            dogruCevap: 1,
            aciklama: 'Koşul değişmezse döngü sürekli çalışabilir.',
          ),
          Soru(
            soruMetni: 'while koşulu hangi parantez içine yazılır?',
            secenekler: ['{}', '[]', '()', '<>'],
            dogruCevap: 2,
            aciklama: 'while koşulu normal parantez içine yazılır.',
          ),
          Soru(
            soruMetni: 'while döngüsü başlangıçta yanlış koşulla karşılaşırsa ne olur?',
            secenekler: [
              'Bir kez çalışır',
              'İki kez çalışır',
              'Hiç çalışmaz',
              'Program hata verir',
            ],
            dogruCevap: 2,
            aciklama: 'Koşul ilk kontrolde yanlışsa döngüye girilmez.',
          ),
        ],
      ),

      // 19. DO-WHILE DÖNGÜSÜ
      Konu(
        baslik: 'do-while Döngüsü',
        anlatim: '''
do-while döngüsü, kod bloğunu önce çalıştırır,
ardından koşulu kontrol eder.

Bu nedenle koşul yanlış olsa bile döngü en az
bir kez çalışır.

while döngüsünden temel farkı koşulun
döngü sonunda kontrol edilmesidir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: '1’den 5’e kadar sayılar',
            kod: '''
#include <stdio.h>

int main() {
    int i = 1;

    do {
        printf("%d\\n", i);
        i++;
    } while (i <= 5);

    return 0;
}
''',
            aciklama: 'Önce sayı yazdırılır, sonra koşul kontrol edilir.',
            cikti: '1\n2\n3\n4\n5',
          ),
          OrnekKod(
            baslik: 'Koşul yanlış olsa bile bir kez çalışması',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 10;

    do {
        printf("%d", sayi);
    } while (sayi < 5);

    return 0;
}
''',
            aciklama: 'Koşul yanlış olmasına rağmen kod bir kez çalışır.',
            cikti: '10',
          ),
        ],
        alistirmalar: [
          'do-while ile 1’den 10’a kadar sayıları yazdırın.',
          'do-while kullanarak 5’ten 1’e kadar geriye sayın.',
          'Koşulu başlangıçta yanlış olan bir do-while örneği yazın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Sayı Tahmini Kontrolü',
            gorev: 'Bir sayaç oluşturun. do-while kullanarak 1’den 5’e kadar sayıları yazdırın.',
            ipucu: 'Önce do bloğunu, ardından while koşulunu yazın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int sayi = 1;

    // do-while yapısını buraya yazın

    return 0;
}
''',
            beklenenCikti: '1 2 3 4 5',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'do-while döngüsünün temel özelliği nedir?',
            secenekler: [
              'Koşulu önce kontrol eder',
              'En az bir kez çalışır',
              'Hiç çalışmaz',
              'Sadece dizilerde kullanılır',
            ],
            dogruCevap: 1,
            aciklama: 'Koşul sonda kontrol edildiği için kod en az bir kez çalışır.',
          ),
          Soru(
            soruMetni: 'do-while döngüsünde koşul nerede kontrol edilir?',
            secenekler: [
              'Başta',
              'Ortada',
              'Sonda',
              'Hiçbir yerde',
            ],
            dogruCevap: 2,
            aciklama: 'Koşul do bloğu tamamlandıktan sonra kontrol edilir.',
          ),
          Soru(
            soruMetni: 'do-while ile while arasındaki temel fark nedir?',
            secenekler: [
              'Değişken kullanımı',
              'Koşulun kontrol edildiği yer',
              'Ekrana çıktı verme',
              'Fonksiyon kullanımı',
            ],
            dogruCevap: 1,
            aciklama: 'while başta, do-while ise sonda koşul kontrolü yapar.',
          ),
          Soru(
            soruMetni: 'do-while yapısında do neyi belirtir?',
            secenekler: [
              'Çalıştırılacak kod bloğunu',
              'Değişken türünü',
              'Dizi boyutunu',
              'Fonksiyon sonucunu',
            ],
            dogruCevap: 0,
            aciklama: 'do, tekrar edilecek kod bloğunu başlatır.',
          ),
          Soru(
            soruMetni: 'do-while yapısının sonunda hangi karakter kullanılır?',
            secenekler: ['Virgül', 'İki nokta', 'Noktalı virgül', 'Soru işareti'],
            dogruCevap: 2,
            aciklama: 'while koşulunun sonunda noktalı virgül bulunur.',
          ),
        ],
      ),
            // 20. BREAK VE CONTINUE
      Konu(
        baslik: 'break ve continue',
        anlatim: '''
break ve continue, döngülerin çalışma şeklini
kontrol etmek için kullanılan komutlardır.

break, döngüyü tamamen sonlandırır.

continue ise döngünün o anki tekrarını atlar
ve sonraki tekrara geçer.

Bu komutlar for, while ve do-while
döngülerinde kullanılabilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'break kullanımı',
            kod: '''
#include <stdio.h>

int main() {
    int i;

    for (i = 1; i <= 10; i++) {
        if (i == 5) {
            break;
        }

        printf("%d ", i);
    }

    return 0;
}
''',
            aciklama: 'i değeri 5 olduğunda döngü tamamen sonlandırılır.',
            cikti: '1 2 3 4',
          ),
          OrnekKod(
            baslik: 'continue kullanımı',
            kod: '''
#include <stdio.h>

int main() {
    int i;

    for (i = 1; i <= 5; i++) {
        if (i == 3) {
            continue;
        }

        printf("%d ", i);
    }

    return 0;
}
''',
            aciklama: '3 sayısı atlanır, döngü devam eder.',
            cikti: '1 2 4 5',
          ),
        ],
        alistirmalar: [
          '1’den 10’a kadar sayıları yazdırın. 5 olduğunda döngüyü bitirin.',
          '1’den 10’a kadar sayıları yazdırın. 3 ve 7 sayılarını atlayın.',
          'Bir döngüde break ve continue komutlarının farkını gösteren örnek yazın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Sayıları Atla',
            gorev: '1’den 20’ye kadar sayıları yazdırın. 5’in katlarını continue kullanarak atlayın.',
            ipucu: 'i % 5 == 0 koşulunu kontrol edin.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int i;

    for (i = 1; i <= 20; i++) {
        // 5'in katlarını atlayın

        printf("%d ", i);
    }

    return 0;
}
''',
            beklenenCikti: '1 2 3 4 6 7 8 9 11 12 13 14 16 17 18 19',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'break komutunun görevi nedir?',
            secenekler: [
              'Döngüyü tamamen bitirmek',
              'Döngüyü başlatmak',
              'Değişken oluşturmak',
              'Sayı artırmak',
            ],
            dogruCevap: 0,
            aciklama: 'break, bulunduğu döngüyü sonlandırır.',
          ),
          Soru(
            soruMetni: 'continue komutu ne yapar?',
            secenekler: [
              'Programı kapatır',
              'Döngüyü tamamen bitirir',
              'O anki tekrarı atlar',
              'Değişkeni siler',
            ],
            dogruCevap: 2,
            aciklama: 'continue mevcut tekrarı atlayıp sonraki tekrara geçer.',
          ),
          Soru(
            soruMetni: 'break ve continue arasındaki fark nedir?',
            secenekler: [
              'İkisi de döngüyü bitirir',
              'break döngüyü bitirir, continue tekrarı atlar',
              'İkisi de değişken tanımlar',
              'continue programı kapatır',
            ],
            dogruCevap: 1,
            aciklama: 'break döngüden çıkar, continue sonraki tekrara geçer.',
          ),
          Soru(
            soruMetni: 'continue komutu kullanıldığında döngü ne yapar?',
            secenekler: [
              'Tamamen durur',
              'Sonraki tekrara geçer',
              'Programı kapatır',
              'Başa dönüp sıfırlanır',
            ],
            dogruCevap: 1,
            aciklama: 'Döngünün sonraki tekrarına geçilir.',
          ),
          Soru(
            soruMetni: 'break ve continue hangi yapılarda kullanılabilir?',
            secenekler: [
              'Sadece if',
              'Sadece fonksiyonlarda',
              'Döngülerde',
              'Sadece değişkenlerde',
            ],
            dogruCevap: 2,
            aciklama: 'Bu komutlar döngülerin akışını kontrol eder.',
          ),
        ],
      ),

      // 21. İÇ İÇE DÖNGÜLER
      Konu(
        baslik: 'İç İçe Döngüler',
        anlatim: '''
Bir döngünün içerisinde başka bir döngü
kullanılmasına iç içe döngü denir.

Dış döngü her çalıştığında iç döngü
kendi tekrarlarını tamamlar.

İç içe döngüler özellikle tablo oluşturma,
çarpım tablosu ve çok boyutlu dizilerde kullanılır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Yıldızlardan kare oluşturma',
            kod: '''
#include <stdio.h>

int main() {
    int i, j;

    for (i = 1; i <= 3; i++) {
        for (j = 1; j <= 3; j++) {
            printf("* ");
        }

        printf("\\n");
    }

    return 0;
}
''',
            aciklama: 'İç döngü her satırda üç yıldız yazdırır.',
            cikti: '* * *\n* * *\n* * *',
          ),
          OrnekKod(
            baslik: 'Çarpım tablosu',
            kod: '''
#include <stdio.h>

int main() {
    int i, j;

    for (i = 1; i <= 3; i++) {
        for (j = 1; j <= 3; j++) {
            printf("%d ", i * j);
        }

        printf("\\n");
    }

    return 0;
}
''',
            aciklama: 'İki döngü kullanılarak çarpım tablosu oluşturulur.',
            cikti: '1 2 3\n2 4 6\n3 6 9',
          ),
        ],
        alistirmalar: [
          'İç içe döngüler kullanarak 4 satır ve 4 sütundan oluşan yıldız tablosu yazdırın.',
          '1’den 5’e kadar sayıların çarpım tablosunu oluşturun.',
          'İç içe döngü kullanarak 3 satırlı sayı üçgeni oluşturun.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Yıldız Üçgeni',
            gorev: 'İç içe for döngüleri kullanarak 5 satırlı yıldız üçgeni oluşturun.',
            ipucu: 'Dış döngü satır sayısını, iç döngü ise yıldız sayısını kontrol etsin.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int i, j;

    // İç içe döngüleri buraya yazın

    return 0;
}
''',
            beklenenCikti: '*\n* *\n* * *\n* * * *\n* * * * *',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'İç içe döngü nedir?',
            secenekler: [
              'Bir döngünün içinde başka bir döngü olması',
              'Döngünün tamamen bitmesi',
              'Değişken tanımlama',
              'Fonksiyon çağırma',
            ],
            dogruCevap: 0,
            aciklama: 'Bir döngünün gövdesinde başka bir döngü bulunabilir.',
          ),
          Soru(
            soruMetni: 'Dış döngü her çalıştığında iç döngü ne yapar?',
            secenekler: [
              'Hiç çalışmaz',
              'Kendi tekrarlarını tamamlar',
              'Programı kapatır',
              'Dış döngüyü siler',
            ],
            dogruCevap: 1,
            aciklama: 'İç döngü, kendi koşulu tamamlanana kadar çalışır.',
          ),
          Soru(
            soruMetni: 'İç içe döngüler nerede kullanılabilir?',
            secenekler: [
              'Sadece değişkenlerde',
              'Tablo ve desen oluşturmada',
              'Sadece yorum satırlarında',
              'Yalnızca printf içinde',
            ],
            dogruCevap: 1,
            aciklama: 'Tablo, desen ve çok boyutlu dizi işlemlerinde kullanılır.',
          ),
          Soru(
            soruMetni: 'İki iç içe döngüde hangisi önce tamamlanır?',
            secenekler: [
              'Dış döngü',
              'İç döngü',
              'İkisi aynı anda',
              'Hiçbiri',
            ],
            dogruCevap: 1,
            aciklama: 'İç döngü, dış döngünün bir turu tamamlanmadan önce biter.',
          ),
          Soru(
            soruMetni: 'Dış döngü 3, iç döngü 4 kez çalışırsa iç döngü toplam kaç kez çalışır?',
            secenekler: ['4', '7', '12', '3'],
            dogruCevap: 2,
            aciklama: '3 × 4 = 12 kez çalışır.',
          ),
        ],
      ),

      // 22. FONKSİYONLARA GİRİŞ
      Konu(
        baslik: 'Fonksiyonlara Giriş',
        anlatim: '''
Fonksiyonlar, belirli bir işi gerçekleştiren
kod bloklarıdır.

Bir fonksiyon oluşturularak aynı kodların
tekrar tekrar yazılması önlenebilir.

Fonksiyonlar programı daha düzenli,
anlaşılır ve yönetilebilir hâle getirir.

C dilinde main fonksiyonu programın
başlangıç noktasıdır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Basit fonksiyon',
            kod: '''
#include <stdio.h>

void selamla() {
    printf("Merhaba!");
}

int main() {
    selamla();

    return 0;
}
''',
            aciklama: 'selamla fonksiyonu çağrıldığında mesaj yazdırılır.',
            cikti: 'Merhaba!',
          ),
          OrnekKod(
            baslik: 'Birden fazla fonksiyon çağırma',
            kod: '''
#include <stdio.h>

void birinci() {
    printf("Birinci fonksiyon\\n");
}

void ikinci() {
    printf("İkinci fonksiyon");
}

int main() {
    birinci();
    ikinci();

    return 0;
}
''',
            aciklama: 'İki farklı fonksiyon sırayla çağrılır.',
            cikti: 'Birinci fonksiyon\nİkinci fonksiyon',
          ),
        ],
        alistirmalar: [
          'Ekrana adınızı yazdıran bir fonksiyon oluşturun.',
          'İki farklı mesaj yazdıran iki fonksiyon oluşturun.',
          'Bir fonksiyonu main içerisinde iki kez çağırın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Karşılama Fonksiyonu',
            gorev: 'karsilama isimli bir fonksiyon oluşturun ve ekrana CodeNest\'e hos geldin! yazdırın.',
            ipucu: 'Geriye değer döndürmeyen fonksiyonlar için void kullanılır.',
            baslangicKodu: '''
#include <stdio.h>

// Fonksiyonunuzu buraya yazın

int main() {
    // Fonksiyonu çağırın

    return 0;
}
''',
            beklenenCikti: 'CodeNest\'e hos geldin!',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Fonksiyon nedir?',
            secenekler: [
              'Belirli bir işi yapan kod bloğu',
              'Sadece sayı tutan yapı',
              'Bir operatör',
              'Yorum satırı',
            ],
            dogruCevap: 0,
            aciklama: 'Fonksiyonlar belirli görevleri gerçekleştiren kod bloklarıdır.',
          ),
          Soru(
            soruMetni: 'C programının başlangıç fonksiyonu hangisidir?',
            secenekler: ['printf', 'scanf', 'main', 'return'],
            dogruCevap: 2,
            aciklama: 'C programı main fonksiyonundan çalışmaya başlar.',
          ),
          Soru(
            soruMetni: 'Geriye değer döndürmeyen fonksiyonlarda hangi tür kullanılır?',
            secenekler: ['int', 'float', 'void', 'char'],
            dogruCevap: 2,
            aciklama: 'void, fonksiyonun geriye değer döndürmediğini belirtir.',
          ),
          Soru(
            soruMetni: 'Fonksiyon nasıl çağrılır?',
            secenekler: [
              'Adı ve parantezleri yazılarak',
              'Sadece süslü parantezle',
              'Yorum satırıyla',
              'Noktalı virgül olmadan',
            ],
            dogruCevap: 0,
            aciklama: 'Fonksiyon adı ve parantezleri kullanılarak çağrılır.',
          ),
          Soru(
            soruMetni: 'Fonksiyon kullanmanın faydası nedir?',
            secenekler: [
              'Kod tekrarını artırmak',
              'Programı düzenli hâle getirmek',
              'Değişkenleri silmek',
              'Programı yavaşlatmak',
            ],
            dogruCevap: 1,
            aciklama: 'Fonksiyonlar kod tekrarını azaltır ve düzen sağlar.',
          ),
        ],
      ),

      // 23. PARAMETRELER VE ARGÜMANLAR
      Konu(
        baslik: 'Parametreler ve Argümanlar',
        anlatim: '''
Parametreler, fonksiyonun dışarıdan veri
almasını sağlayan değişkenlerdir.

Argümanlar ise fonksiyon çağrılırken
parametrelere gönderilen gerçek değerlerdir.

Bu sayede aynı fonksiyon farklı değerlerle
birden fazla kez kullanılabilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Parametre alan fonksiyon',
            kod: '''
#include <stdio.h>

void selamla(char isim[]) {
    printf("Merhaba %s", isim);
}

int main() {
    selamla("Ali");

    return 0;
}
''',
            aciklama: 'Fonksiyona gönderilen isim ekrana yazdırılır.',
            cikti: 'Merhaba Ali',
          ),
          OrnekKod(
            baslik: 'İki parametre kullanımı',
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
            aciklama: 'İki sayı fonksiyona gönderilir ve toplanır.',
            cikti: '8',
          ),
        ],
        alistirmalar: [
          'Bir isim parametresi alan ve kişiyi selamlayan fonksiyon yazın.',
          'İki sayı parametresi alan ve çarpımlarını yazdıran fonksiyon oluşturun.',
          'Üç sayı parametresi alan ve toplamlarını hesaplayan fonksiyon yazın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Dikdörtgen Alanı',
            gorev: 'Kısa ve uzun kenar parametrelerini alan bir fonksiyon oluşturun. Dikdörtgenin alanını hesaplayıp yazdırın.',
            ipucu: 'Alan = kısa kenar * uzun kenar.',
            baslangicKodu: '''
#include <stdio.h>

void alanHesapla(int kisa, int uzun) {
    // Alanı hesaplayıp yazdırın
}

int main() {
    alanHesapla(5, 8);

    return 0;
}
''',
            beklenenCikti: '40',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Parametre nedir?',
            secenekler: [
              'Fonksiyonun aldığı veriyi temsil eden değişken',
              'Programın sonu',
              'Yorum satırı',
              'Döngü komutu',
            ],
            dogruCevap: 0,
            aciklama: 'Parametre, fonksiyona veri aktarılmasını sağlar.',
          ),
          Soru(
            soruMetni: 'Argüman nedir?',
            secenekler: [
              'Fonksiyonun adı',
              'Fonksiyon çağrısında gönderilen değer',
              'Değişken türü',
              'Döngü koşulu',
            ],
            dogruCevap: 1,
            aciklama: 'Argüman, fonksiyon çağrılırken gönderilen gerçek değerdir.',
          ),
          Soru(
            soruMetni: 'void topla(int a, int b) fonksiyonunda kaç parametre vardır?',
            secenekler: ['1', '2', '3', '0'],
            dogruCevap: 1,
            aciklama: 'a ve b olmak üzere iki parametre vardır.',
          ),
          Soru(
            soruMetni: 'topla(5, 3) çağrısındaki argümanlar nelerdir?',
            secenekler: [
              'a ve b',
              'topla',
              '5 ve 3',
              'void ve int',
            ],
            dogruCevap: 2,
            aciklama: 'Fonksiyona gönderilen gerçek değerler 5 ve 3’tür.',
          ),
          Soru(
            soruMetni: 'Parametre kullanmanın faydası nedir?',
            secenekler: [
              'Fonksiyonu farklı verilerle kullanabilmek',
              'Programı kapatmak',
              'Döngüyü silmek',
              'Değişkenleri gizlemek',
            ],
            dogruCevap: 0,
            aciklama: 'Parametreler fonksiyonun farklı verilerle çalışmasını sağlar.',
          ),
        ],
      ),

      // 24. GERİYE DEĞER DÖNDÜREN FONKSİYONLAR
      Konu(
        baslik: 'Geriye Değer Döndüren Fonksiyonlar',
        anlatim: '''
Bazı fonksiyonlar işlemlerini tamamladıktan
sonra bir sonuç döndürür.

Fonksiyonun başında belirtilen int, float
veya char gibi türler döndürülecek değerin
türünü belirtir.

return komutu, sonucu fonksiyonu çağıran
yere gönderir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Toplama fonksiyonu',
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
            aciklama: 'Fonksiyon iki sayının toplamını döndürür.',
            cikti: '10',
          ),
          OrnekKod(
            baslik: 'Kare hesaplama',
            kod: '''
#include <stdio.h>

int kare(int sayi) {
    return sayi * sayi;
}

int main() {
    printf("%d", kare(5));

    return 0;
}
''',
            aciklama: 'Fonksiyon gönderilen sayının karesini döndürür.',
            cikti: '25',
          ),
        ],
        alistirmalar: [
          'İki sayının farkını döndüren fonksiyon yazın.',
          'Bir sayının küpünü hesaplayıp döndüren fonksiyon oluşturun.',
          'İki sayıdan büyük olanı döndüren fonksiyon yazın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Ortalama Hesaplama',
            gorev: 'Üç sınav notu alan ve bu notların ortalamasını döndüren bir fonksiyon oluşturun.',
            ipucu: 'Üç notu toplayıp 3.0 değerine bölebilirsiniz.',
            baslangicKodu: '''
#include <stdio.h>

float ortalama(int a, int b, int c) {
    // Ortalama hesaplamasını yapın
}

int main() {
    float sonuc = ortalama(70, 80, 90);

    printf("%.2f", sonuc);

    return 0;
}
''',
            beklenenCikti: '80.00',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'return komutunun görevi nedir?',
            secenekler: [
              'Döngü başlatmak',
              'Fonksiyondan değer döndürmek',
              'Ekranı temizlemek',
              'Değişken tanımlamak',
            ],
            dogruCevap: 1,
            aciklama: 'return, fonksiyon sonucunu çağrıldığı yere gönderir.',
          ),
          Soru(
            soruMetni: 'int türünde bir fonksiyon hangi türde değer döndürür?',
            secenekler: ['Metin', 'Ondalıklı sayı', 'Tam sayı', 'Karakter dizisi'],
            dogruCevap: 2,
            aciklama: 'int, tam sayı türünü belirtir.',
          ),
          Soru(
            soruMetni: 'Geriye değer döndüren fonksiyonun başında ne belirtilir?',
            secenekler: [
              'Döndürülecek değerin türü',
              'Döngü sayısı',
              'Dosya adı',
              'Yorum satırı',
            ],
            dogruCevap: 0,
            aciklama: 'Fonksiyonun dönüş türü başında belirtilir.',
          ),
          Soru(
            soruMetni: 'return 25; komutu ne yapar?',
            secenekler: [
              '25 sayısını ekrana yazdırır',
              '25 değerini döndürür',
              '25 değişkeni oluşturur',
              'Programı tekrar başlatır',
            ],
            dogruCevap: 1,
            aciklama: 'return 25, fonksiyondan 25 değerini döndürür.',
          ),
          Soru(
            soruMetni: 'Geriye değer döndürmeyen fonksiyonun dönüş türü nedir?',
            secenekler: ['int', 'float', 'char', 'void'],
            dogruCevap: 3,
            aciklama: 'void, geriye değer döndürülmediğini belirtir.',
          ),
        ],
      ),

      // 25. DEĞİŞKENLERİN KAPSAMI
      Konu(
        baslik: 'Değişkenlerin Kapsamı',
        anlatim: '''
Değişken kapsamı, bir değişkenin programın
hangi bölümlerinde kullanılabileceğini belirtir.

Yerel değişkenler bir fonksiyon veya kod bloğu
içerisinde tanımlanır. Genellikle yalnızca
tanımlandıkları blokta kullanılabilir.

Global değişkenler ise fonksiyonların dışında
tanımlanır ve tanımlandıkları noktadan sonra
programın farklı fonksiyonlarında kullanılabilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Yerel değişken',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 10;

    printf("%d", sayi);

    return 0;
}
''',
            aciklama: 'sayi değişkeni main fonksiyonu içerisinde tanımlanmıştır.',
            cikti: '10',
          ),
          OrnekKod(
            baslik: 'Global değişken',
            kod: '''
#include <stdio.h>

int sayi = 25;

void yazdir() {
    printf("%d", sayi);
}

int main() {
    yazdir();

    return 0;
}
''',
            aciklama: 'sayi global tanımlandığı için farklı fonksiyonlarda kullanılabilir.',
            cikti: '25',
          ),
        ],
        alistirmalar: [
          'Bir fonksiyon içerisinde yerel değişken oluşturun.',
          'Global bir değişken tanımlayıp iki farklı fonksiyonda kullanın.',
          'Yerel ve global değişkenlerin farklarını açıklayın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Global Sayaç',
            gorev: 'Global bir sayac değişkeni oluşturun. İki farklı fonksiyonda bu değişkeni kullanarak ekrana yazdırın.',
            ipucu: 'Değişkeni main fonksiyonunun dışında tanımlayın.',
            baslangicKodu: '''
#include <stdio.h>

// Global değişkeni buraya tanımlayın

void birinci() {
    // Değişkeni yazdırın
}

void ikinci() {
    // Değişkeni yazdırın
}

int main() {
    birinci();
    ikinci();

    return 0;
}
''',
            beklenenCikti: '10\n10',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Yerel değişken nedir?',
            secenekler: [
              'Fonksiyon veya blok içerisinde tanımlanan değişken',
              'Her yerde kullanılan değişken',
              'Sabit değer',
              'Döngü komutu',
            ],
            dogruCevap: 0,
            aciklama: 'Yerel değişken yalnızca tanımlandığı kapsamda kullanılabilir.',
          ),
          Soru(
            soruMetni: 'Global değişken nerede tanımlanır?',
            secenekler: [
              'Sadece for içinde',
              'Fonksiyonların dışında',
              'Sadece if içinde',
              'Yalnızca main içinde',
            ],
            dogruCevap: 1,
            aciklama: 'Global değişkenler fonksiyonların dışında tanımlanır.',
          ),
          Soru(
            soruMetni: 'Yerel değişken nerede kullanılabilir?',
            secenekler: [
              'Her dosyada',
              'Sadece tanımlandığı kapsamda',
              'Bütün fonksiyonlarda',
              'Sadece global alanda',
            ],
            dogruCevap: 1,
            aciklama: 'Yerel değişken tanımlandığı blokla sınırlıdır.',
          ),
          Soru(
            soruMetni: 'Global değişkenler hangi fonksiyonlarda kullanılabilir?',
            secenekler: [
              'Yalnızca main',
              'Hiçbirinde',
              'Tanımlandıkları noktadan sonra kapsam dahilindeki fonksiyonlarda',
              'Sadece for',
            ],
            dogruCevap: 2,
            aciklama: 'Global değişkenler uygun kapsamda birden fazla fonksiyonda kullanılabilir.',
          ),
          Soru(
            soruMetni: 'Değişken kapsamı neyi belirler?',
            secenekler: [
              'Değişkenin rengini',
              'Değişkenin hangi bölümlerde kullanılabileceğini',
              'Programın hızını',
              'Ekran boyutunu',
            ],
            dogruCevap: 1,
            aciklama: 'Kapsam, değişkenin erişilebilir olduğu alanı belirtir.',
          ),
        ],
      ),
            // 26. DİZİLERE GİRİŞ
      Konu(
        baslik: 'Dizilere Giriş',
        anlatim: '''
Diziler, aynı veri türündeki birden fazla
değeri tek bir isim altında saklamamızı sağlar.

Bir dizinin elemanlarına indeks numarasıyla
ulaşılır. C dilinde indeksler 0'dan başlar.

Örneğin 5 elemanlı bir dizinin indeksleri
0, 1, 2, 3 ve 4 şeklindedir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Dizi tanımlama',
            kod: '''
#include <stdio.h>

int main() {
    int sayilar[5] = {10, 20, 30, 40, 50};

    printf("%d", sayilar[0]);

    return 0;
}
''',
            aciklama: 'Dizinin ilk elemanına 0 indeksiyle ulaşılır.',
            cikti: '10',
          ),
          OrnekKod(
            baslik: 'Dizi elemanlarını yazdırma',
            kod: '''
#include <stdio.h>

int main() {
    int sayilar[4] = {5, 10, 15, 20};

    printf("%d\\n", sayilar[0]);
    printf("%d\\n", sayilar[1]);
    printf("%d\\n", sayilar[2]);
    printf("%d", sayilar[3]);

    return 0;
}
''',
            aciklama: 'Dizinin elemanlarına indeksleriyle ulaşılır.',
            cikti: '5\n10\n15\n20',
          ),
        ],
        alistirmalar: [
          '5 elemanlı bir tam sayı dizisi oluşturun.',
          'Bir dizinin üçüncü elemanını ekrana yazdırın.',
          '4 elemanlı bir dizinin tüm elemanlarını tek tek yazdırın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Not Dizisi',
            gorev: '5 öğrencinin notunu bir dizi içerisinde tutun ve ilk öğrencinin notunu ekrana yazdırın.',
            ipucu: 'int notlar[5] şeklinde bir dizi oluşturabilirsiniz.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int notlar[5] = {70, 80, 90, 60, 85};

    // İlk elemanı yazdırın

    return 0;
}
''',
            beklenenCikti: '70',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Dizi nedir?',
            secenekler: [
              'Aynı türde birden fazla değeri saklayan yapı',
              'Sadece tek değer tutan komut',
              'Döngü çeşidi',
              'Fonksiyon türü',
            ],
            dogruCevap: 0,
            aciklama: 'Diziler aynı türde birden fazla veriyi saklar.',
          ),
          Soru(
            soruMetni: 'C dilinde dizilerin ilk indeksi kaçtır?',
            secenekler: ['1', '-1', '0', '2'],
            dogruCevap: 2,
            aciklama: 'C dilinde dizi indeksleri 0’dan başlar.',
          ),
          Soru(
            soruMetni: 'int sayilar[5] ifadesi kaç elemanlı dizi oluşturur?',
            secenekler: ['4', '5', '6', '10'],
            dogruCevap: 1,
            aciklama: 'Köşeli parantez içindeki 5, eleman sayısını belirtir.',
          ),
          Soru(
            soruMetni: 'sayilar[2] hangi elemanı gösterir?',
            secenekler: [
              'Birinci eleman',
              'İkinci eleman',
              'Üçüncü eleman',
              'Dördüncü eleman',
            ],
            dogruCevap: 2,
            aciklama: 'İndeks 2, üçüncü elemana karşılık gelir.',
          ),
          Soru(
            soruMetni: 'Dizi tanımlarken hangi parantez kullanılır?',
            secenekler: ['()', '{}', '[]', '<>'],
            dogruCevap: 2,
            aciklama: 'Dizi boyutu köşeli parantez içinde belirtilir.',
          ),
        ],
      ),

      // 27. DİZİLERDE İŞLEMLER
      Konu(
        baslik: 'Dizilerde İşlemler',
        anlatim: '''
Diziler üzerinde toplama, arama, sıralama
ve eleman değiştirme gibi işlemler yapılabilir.

Dizilerde işlem yaparken genellikle for
döngüsü kullanılır.

Dizinin elemanlarına indeksleri üzerinden
ulaşılır ve değerleri değiştirilebilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Dizi elemanlarının toplamı',
            kod: '''
#include <stdio.h>

int main() {
    int sayilar[4] = {10, 20, 30, 40};
    int toplam = 0;
    int i;

    for (i = 0; i < 4; i++) {
        toplam += sayilar[i];
    }

    printf("%d", toplam);

    return 0;
}
''',
            aciklama: 'Döngüyle bütün elemanlar toplanır.',
            cikti: '100',
          ),
          OrnekKod(
            baslik: 'Dizi elemanını değiştirme',
            kod: '''
#include <stdio.h>

int main() {
    int sayilar[3] = {10, 20, 30};

    sayilar[1] = 50;

    printf("%d", sayilar[1]);

    return 0;
}
''',
            aciklama: 'İkinci elemanın değeri 50 olarak değiştirilir.',
            cikti: '50',
          ),
        ],
        alistirmalar: [
          'Bir dizideki tüm sayıların toplamını bulun.',
          'Dizideki en büyük elemanı bulun.',
          'Dizinin elemanlarını tersten yazdırın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'En Büyük Sayıyı Bul',
            gorev: '5 elemanlı bir dizideki en büyük sayıyı bulan programı yazın.',
            ipucu: 'İlk elemanı en büyük kabul edip diğerleriyle karşılaştırın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int sayilar[5] = {12, 45, 8, 67, 23};
    int enBuyuk = sayilar[0];
    int i;

    // Diziyi kontrol edin

    printf("%d", enBuyuk);

    return 0;
}
''',
            beklenenCikti: '67',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Diziler üzerinde işlem yapmak için hangi yapı sık kullanılır?',
            secenekler: ['for döngüsü', 'switch', 'return', 'break'],
            dogruCevap: 0,
            aciklama: 'for döngüsü dizinin elemanlarını sırayla gezmek için kullanılır.',
          ),
          Soru(
            soruMetni: 'Dizinin bir elemanının değerini değiştirmek için ne yapılır?',
            secenekler: [
              'İndekse yeni değer atanır',
              'Dizi silinir',
              'Program kapatılır',
              'Fonksiyon kaldırılır',
            ],
            dogruCevap: 0,
            aciklama: 'Örneğin sayilar[0] = 15; ilk elemana yeni değer atar.',
          ),
          Soru(
            soruMetni: 'Dört elemanlı dizide tüm elemanları gezmek için döngü koşulu hangisidir?',
            secenekler: ['i < 4', 'i <= 4', 'i < 5', 'i > 4'],
            dogruCevap: 0,
            aciklama: 'İndeksler 0, 1, 2 ve 3 olduğu için i < 4 kullanılır.',
          ),
          Soru(
            soruMetni: 'toplam += sayilar[i] ifadesi ne yapar?',
            secenekler: [
              'Elemanı siler',
              'Elemanı toplama ekler',
              'Diziyi sıralar',
              'Döngüyü bitirir',
            ],
            dogruCevap: 1,
            aciklama: 'Mevcut dizi elemanını toplam değişkenine ekler.',
          ),
          Soru(
            soruMetni: 'Bir dizideki en büyük elemanı bulmak için ne yapılır?',
            secenekler: [
              'Elemanlar karşılaştırılır',
              'Elemanlar silinir',
              'Sadece ilk eleman yazdırılır',
              'Dizi boşaltılır',
            ],
            dogruCevap: 0,
            aciklama: 'Elemanlar karşılaştırılarak en büyük değer bulunur.',
          ),
        ],
      ),

      // 28. ÇOK BOYUTLU DİZİLER
      Konu(
        baslik: 'Çok Boyutlu Diziler',
        anlatim: '''
Çok boyutlu diziler, verileri satır ve sütun
şeklinde saklamamızı sağlar.

En sık kullanılan çok boyutlu dizi türü
iki boyutlu dizilerdir.

İki boyutlu diziler tablo veya matris
yapısına benzer.

Elemanlara satır ve sütun indeksleriyle ulaşılır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'İki boyutlu dizi',
            kod: '''
#include <stdio.h>

int main() {
    int matris[2][2] = {
        {1, 2},
        {3, 4}
    };

    printf("%d", matris[1][0]);

    return 0;
}
''',
            aciklama: 'İkinci satırın ilk elemanı ekrana yazdırılır.',
            cikti: '3',
          ),
          OrnekKod(
            baslik: 'Matris elemanlarını yazdırma',
            kod: '''
#include <stdio.h>

int main() {
    int matris[2][3] = {
        {1, 2, 3},
        {4, 5, 6}
    };

    int i, j;

    for (i = 0; i < 2; i++) {
        for (j = 0; j < 3; j++) {
            printf("%d ", matris[i][j]);
        }

        printf("\\n");
    }

    return 0;
}
''',
            aciklama: 'İç içe döngülerle matris elemanları yazdırılır.',
            cikti: '1 2 3\n4 5 6',
          ),
        ],
        alistirmalar: [
          '2 satır ve 2 sütundan oluşan bir matris oluşturun.',
          'Bir matrisin bütün elemanlarını ekrana yazdırın.',
          '2x2 matrisin elemanlarının toplamını bulun.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Matris Toplamı',
            gorev: '2x2 boyutundaki bir matrisin bütün elemanlarını toplayın.',
            ipucu: 'İki for döngüsü ve toplam değişkeni kullanın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int matris[2][2] = {
        {1, 2},
        {3, 4}
    };

    int toplam = 0;
    int i, j;

    // İç içe döngüyle elemanları toplayın

    printf("%d", toplam);

    return 0;
}
''',
            beklenenCikti: '10',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'İki boyutlu dizi hangi yapıya benzer?',
            secenekler: ['Tablo', 'Tek sayı', 'Metin', 'Fonksiyon'],
            dogruCevap: 0,
            aciklama: 'İki boyutlu diziler satır ve sütunlardan oluşur.',
          ),
          Soru(
            soruMetni: 'int matris[3][4] kaç satır ve sütun içerir?',
            secenekler: [
              '3 satır, 4 sütun',
              '4 satır, 3 sütun',
              '3 satır, 3 sütun',
              '4 satır, 4 sütun',
            ],
            dogruCevap: 0,
            aciklama: 'İlk sayı satır, ikinci sayı sütun sayısını belirtir.',
          ),
          Soru(
            soruMetni: 'İki boyutlu dizide elemanlara nasıl ulaşılır?',
            secenekler: [
              'Tek indeksle',
              'Satır ve sütun indeksleriyle',
              'Sadece değişken adıyla',
              'Fonksiyon adıyla',
            ],
            dogruCevap: 1,
            aciklama: 'İki indeks kullanılarak elemana ulaşılır.',
          ),
          Soru(
            soruMetni: 'Matrisin bütün elemanlarını gezmek için hangi yapı uygundur?',
            secenekler: [
              'İç içe döngüler',
              'Sadece if',
              'Sadece switch',
              'return',
            ],
            dogruCevap: 0,
            aciklama: 'Satır ve sütunları dolaşmak için iç içe döngüler kullanılır.',
          ),
          Soru(
            soruMetni: 'matris[0][1] ifadesinde 0 neyi belirtir?',
            secenekler: ['Sütunu', 'Satırı', 'Dizi boyutunu', 'Değeri'],
            dogruCevap: 1,
            aciklama: 'İlk indeks satır numarasını belirtir.',
          ),
        ],
      ),

      // 29. KARAKTER DİZİLERİ VE METİNLER
      Konu(
        baslik: 'Karakter Dizileri ve Metinler',
        anlatim: '''
C dilinde metinler karakter dizileriyle
saklanır.

char veri türü tek bir karakter tutabilir.
Birden fazla karakteri saklamak için char dizisi
kullanılır.

C dilinde metinlerin sonunda özel bir
sonlandırma karakteri bulunur: \\0

Bu karakter metnin nerede bittiğini belirtir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Karakter dizisi tanımlama',
            kod: '''
#include <stdio.h>

int main() {
    char isim[] = "Ali";

    printf("%s", isim);

    return 0;
}
''',
            aciklama: 'Karakter dizisi %s ile ekrana yazdırılır.',
            cikti: 'Ali',
          ),
          OrnekKod(
            baslik: 'Metni karakter karakter yazdırma',
            kod: '''
#include <stdio.h>

int main() {
    char isim[] = "Ece";
    int i;

    for (i = 0; isim[i] != '\\0'; i++) {
        printf("%c\\n", isim[i]);
    }

    return 0;
}
''',
            aciklama: 'Metin, sonlandırma karakterine kadar okunur.',
            cikti: 'E\nc\ne',
          ),
        ],
        alistirmalar: [
          'Adınızı saklayan bir karakter dizisi oluşturun.',
          'Bir metnin ilk karakterini ekrana yazdırın.',
          'Bir metni karakter karakter ekrana yazdırın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'İsim Yazdırma',
            gorev: 'Bir isim karakter dizisi oluşturun ve her karakterini ayrı satırda yazdırın.',
            ipucu: 'for döngüsü ve isim[i] ifadesini kullanın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    char isim[] = "CodeNest";
    int i;

    // Karakterleri tek tek yazdırın

    return 0;
}
''',
            beklenenCikti: 'C\n o değil, her karakter ayrı satırda: C, o, d, e, N, e, s, t',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'C dilinde metinler hangi veri türüyle saklanır?',
            secenekler: ['int', 'float', 'char dizisi', 'double'],
            dogruCevap: 2,
            aciklama: 'Metinler char dizileri içinde saklanır.',
          ),
          Soru(
            soruMetni: 'char veri türü ne tutar?',
            secenekler: [
              'Tek karakter',
              'Sadece tam sayı',
              'Birden fazla ondalıklı sayı',
              'Fonksiyon',
            ],
            dogruCevap: 0,
            aciklama: 'char tek bir karakter saklamak için kullanılır.',
          ),
          Soru(
            soruMetni: 'C dilinde metnin sonunu hangi karakter belirtir?',
            secenekler: ['\\n', '\\0', '\\t', '\\b'],
            dogruCevap: 1,
            aciklama: 'Null karakteri metnin sonunu belirtir.',
          ),
          Soru(
            soruMetni: 'Karakter dizisini printf ile yazdırmak için hangi format kullanılır?',
            secenekler: ['%d', '%f', '%c', '%s'],
            dogruCevap: 3,
            aciklama: '%s karakter dizilerini yazdırmak için kullanılır.',
          ),
          Soru(
            soruMetni: 'Metnin üçüncü karakterine ulaşmak için hangi indeks kullanılır?',
            secenekler: ['0', '1', '2', '3'],
            dogruCevap: 2,
            aciklama: 'Diziler 0’dan başladığı için üçüncü karakterin indeksi 2’dir.',
          ),
        ],
      ),

      // 30. STRING FONKSİYONLARI
      Konu(
        baslik: 'String Fonksiyonları',
        anlatim: '''
C dilinde karakter dizileriyle işlem yapmak
için string.h kütüphanesi kullanılır.

strlen fonksiyonu metnin uzunluğunu bulur.
strcpy bir metni başka bir diziye kopyalar.
strcat iki metni birleştirir.
strcmp iki metni karşılaştırır.

Bu fonksiyonları kullanmak için programın
başında string.h eklenmelidir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'strlen ile metin uzunluğu',
            kod: '''
#include <stdio.h>
#include <string.h>

int main() {
    char metin[] = "Merhaba";

    printf("%d", (int)strlen(metin));

    return 0;
}
''',
            aciklama: 'strlen metindeki karakter sayısını bulur.',
            cikti: '7',
          ),
          OrnekKod(
            baslik: 'strcat ile metin birleştirme',
            kod: '''
#include <stdio.h>
#include <string.h>

int main() {
    char isim[30] = "Code";
    strcat(isim, "Nest");

    printf("%s", isim);

    return 0;
}
''',
            aciklama: 'İkinci metin ilk metnin sonuna eklenir.',
            cikti: 'CodeNest',
          ),
        ],
        alistirmalar: [
          'strlen kullanarak bir metnin uzunluğunu bulun.',
          'strcpy ile bir metni başka bir karakter dizisine kopyalayın.',
          'strcat kullanarak ad ve soyadı birleştirin.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Metin Birleştirme',
            gorev: 'İki karakter dizisini strcat kullanarak birleştirin ve sonucu ekrana yazdırın.',
            ipucu: 'Birinci dizinin yeterli büyüklükte olduğundan emin olun.',
            baslangicKodu: '''
#include <stdio.h>
#include <string.h>

int main() {
    char metin1[50] = "Merhaba ";
    char metin2[] = "Dunya";

    // İki metni birleştirin

    printf("%s", metin1);

    return 0;
}
''',
            beklenenCikti: 'Merhaba Dunya',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'String fonksiyonları için hangi kütüphane eklenir?',
            secenekler: [
              'stdio.h',
              'string.h',
              'math.h',
              'stdlib.h',
            ],
            dogruCevap: 1,
            aciklama: 'Karakter dizisi fonksiyonları string.h içinde bulunur.',
          ),
          Soru(
            soruMetni: 'strlen fonksiyonu ne yapar?',
            secenekler: [
              'Metni siler',
              'Metni kopyalar',
              'Metnin uzunluğunu bulur',
              'Metinleri birleştirir',
            ],
            dogruCevap: 2,
            aciklama: 'strlen karakter dizisinin uzunluğunu döndürür.',
          ),
          Soru(
            soruMetni: 'strcpy fonksiyonunun görevi nedir?',
            secenekler: [
              'Metin kopyalamak',
              'Metin karşılaştırmak',
              'Metin uzunluğunu bulmak',
              'Sayı toplamak',
            ],
            dogruCevap: 0,
            aciklama: 'strcpy bir karakter dizisini başka bir diziye kopyalar.',
          ),
          Soru(
            soruMetni: 'strcat fonksiyonu ne işe yarar?',
            secenekler: [
              'Metni siler',
              'Metinleri birleştirir',
              'Metnin uzunluğunu bulur',
              'Sayıları karşılaştırır',
            ],
            dogruCevap: 1,
            aciklama: 'strcat bir metni diğerinin sonuna ekler.',
          ),
          Soru(
            soruMetni: 'strcmp fonksiyonu ne için kullanılır?',
            secenekler: [
              'Metinleri karşılaştırmak',
              'Metinleri yazdırmak',
              'Sayıları toplamak',
              'Dizi oluşturmak',
            ],
            dogruCevap: 0,
            aciklama: 'strcmp iki karakter dizisini karşılaştırır.',
          ),
        ],
      ),
            // 31. İŞARETÇİLERE (POINTER) GİRİŞ
      Konu(
        baslik: 'İşaretçilere (Pointer) Giriş',
        anlatim: '''
Pointer, başka bir değişkenin bellekteki adresini
saklayan özel bir değişken türüdür.

Normal değişkenler değer saklarken pointer
değişkenler bellek adresi saklar.

& operatörü bir değişkenin adresini alır.
* operatörü pointer üzerinden adresteki değere
ulaşmayı sağlar.

Pointer kullanımı bellek yönetimi ve gelişmiş
programlama işlemlerinde önemlidir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Pointer tanımlama',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 10;
    int *ptr = &sayi;

    printf("%d", *ptr);

    return 0;
}
''',
            aciklama: 'ptr, sayi değişkeninin adresini tutar. *ptr ile değer okunur.',
            cikti: '10',
          ),
          OrnekKod(
            baslik: 'Değişkenin adresini yazdırma',
            kod: '''
#include <stdio.h>

int main() {
    int sayi = 25;
    int *ptr = &sayi;

    printf("%p", (void*)ptr);

    return 0;
}
''',
            aciklama: '%p bellek adresini göstermek için kullanılır. Adres çalıştırmaya göre değişir.',
            cikti: 'Değişkenin bellek adresi',
          ),
        ],
        alistirmalar: [
          'Bir tam sayı değişkeni ve onu gösteren pointer oluşturun.',
          'Pointer kullanarak bir değişkenin değerini ekrana yazdırın.',
          '& ve * operatörlerinin görevlerini açıklayın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Pointer ile Değer Yazdırma',
            gorev: 'Bir sayı değişkeni oluşturun. Pointer kullanarak bu sayının değerini ekrana yazdırın.',
            ipucu: 'int *ptr = &sayi; ifadesini kullanabilirsiniz.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int sayi = 50;

    // Pointer oluşturun

    // Pointer üzerinden değeri yazdırın

    return 0;
}
''',
            beklenenCikti: '50',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Pointer nedir?',
            secenekler: [
              'Başka bir değişkenin adresini tutan değişken',
              'Sadece metin tutan değişken',
              'Döngü komutu',
              'Fonksiyon türü',
            ],
            dogruCevap: 0,
            aciklama: 'Pointer değişkenler bellek adreslerini saklar.',
          ),
          Soru(
            soruMetni: 'Bir değişkenin adresini almak için hangi operatör kullanılır?',
            secenekler: ['*', '&', '%', '#'],
            dogruCevap: 1,
            aciklama: '& operatörü değişkenin adresini verir.',
          ),
          Soru(
            soruMetni: 'Pointer üzerinden adresteki değere ulaşmak için hangi operatör kullanılır?',
            secenekler: ['&', '+', '*', '/'],
            dogruCevap: 2,
            aciklama: '* operatörü pointer adresindeki değere ulaşır.',
          ),
          Soru(
            soruMetni: 'int *ptr ifadesi neyi belirtir?',
            secenekler: [
              'Tam sayı pointer değişkenini',
              'Ondalıklı değişkeni',
              'Karakter dizisini',
              'Döngüyü',
            ],
            dogruCevap: 0,
            aciklama: 'ptr, int türünde bir değerin adresini tutabilecek pointerdır.',
          ),
          Soru(
            soruMetni: 'Pointer değişkeni ne saklar?',
            secenekler: ['Sadece metin', 'Bellek adresi', 'Döngü sayısı', 'Fonksiyon adı'],
            dogruCevap: 1,
            aciklama: 'Pointer değişkenler bellek adresi saklar.',
          ),
        ],
      ),

      // 32. POINTER VE DİZİLER
      Konu(
        baslik: 'Pointer ve Diziler',
        anlatim: '''
C dilinde diziler ve pointerlar birbiriyle
yakından ilişkilidir.

Bir dizinin adı çoğu ifade içinde ilk
elemanının adresini temsil eder.

Pointer kullanarak dizi elemanlarına
indeks kullanmadan da ulaşılabilir.

Dizi elemanlarına pointer aritmetiğiyle
erişilebilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Pointer ile dizi elemanına ulaşma',
            kod: '''
#include <stdio.h>

int main() {
    int sayilar[3] = {10, 20, 30};
    int *ptr = sayilar;

    printf("%d", *ptr);

    return 0;
}
''',
            aciklama: 'ptr dizinin ilk elemanını gösterir.',
            cikti: '10',
          ),
          OrnekKod(
            baslik: 'Pointer ile sonraki elemana ulaşma',
            kod: '''
#include <stdio.h>

int main() {
    int sayilar[3] = {10, 20, 30};
    int *ptr = sayilar;

    printf("%d", *(ptr + 1));

    return 0;
}
''',
            aciklama: 'ptr + 1 ikinci elemanın adresini gösterir.',
            cikti: '20',
          ),
        ],
        alistirmalar: [
          'Bir dizi oluşturup ilk elemanını pointer ile yazdırın.',
          'Pointer kullanarak dizinin ikinci elemanına ulaşın.',
          'Pointer kullanarak dizinin bütün elemanlarını yazdırın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Diziyi Pointer ile Yazdır',
            gorev: '5 elemanlı bir dizinin tüm elemanlarını pointer kullanarak ekrana yazdırın.',
            ipucu: 'Bir for döngüsü ve *(ptr + i) ifadesini kullanın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    int sayilar[5] = {2, 4, 6, 8, 10};
    int *ptr = sayilar;
    int i;

    // Döngüyü buraya yazın

    return 0;
}
''',
            beklenenCikti: '2 4 6 8 10',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Dizi adı çoğu ifadede neyi temsil eder?',
            secenekler: [
              'İlk elemanın adresini',
              'Son elemanın değerini',
              'Dizinin toplamını',
              'Dizi uzunluğunu',
            ],
            dogruCevap: 0,
            aciklama: 'Dizi adı çoğu ifadede ilk elemanın adresine dönüşür.',
          ),
          Soru(
            soruMetni: '*(ptr + 1) neyi ifade eder?',
            secenekler: [
              'İlk elemanı',
              'İkinci elemanı',
              'Üçüncü elemanı',
              'Dizinin uzunluğunu',
            ],
            dogruCevap: 1,
            aciklama: 'ptr + 1 sonraki elemana ilerler.',
          ),
          Soru(
            soruMetni: 'Pointer ile dizi elemanlarına nasıl ulaşılabilir?',
            secenekler: [
              'Pointer aritmetiğiyle',
              'Sadece switch ile',
              'Yorum satırıyla',
              'return ile',
            ],
            dogruCevap: 0,
            aciklama: 'Pointer aritmetiği dizi elemanlarına erişmeyi sağlar.',
          ),
          Soru(
            soruMetni: 'int *ptr = sayilar; ifadesinde ptr neyi gösterir?',
            secenekler: [
              'Dizinin ilk elemanını',
              'Dizinin son elemanını',
              'Dizinin boyutunu',
              'Dizinin toplamını',
            ],
            dogruCevap: 0,
            aciklama: 'Dizi adı ilk elemanın adresini temsil eder.',
          ),
          Soru(
            soruMetni: 'Pointer aritmetiğinde ptr + 1 ne yapar?',
            secenekler: [
              'Pointerı sonraki elemana ilerletir',
              'Diziyi siler',
              'Programı bitirir',
              'Pointerı sıfırlar',
            ],
            dogruCevap: 0,
            aciklama: 'Pointer bir sonraki uygun veri elemanının adresine ilerler.',
          ),
        ],
      ),

      // 33. POINTER VE FONKSİYONLAR
      Konu(
        baslik: 'Pointer ve Fonksiyonlar',
        anlatim: '''
Pointerlar fonksiyonlara veri adresi göndermek
için kullanılabilir.

Bu yöntem sayesinde fonksiyon, gönderilen
değişkenin kendisi üzerinde değişiklik yapabilir.

Normal parametre gönderiminde değişkenin
değeri kopyalanır. Pointer gönderiminde ise
değişkenin adresi aktarılır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Pointer parametresi',
            kod: '''
#include <stdio.h>

void yazdir(int *ptr) {
    printf("%d", *ptr);
}

int main() {
    int sayi = 40;

    yazdir(&sayi);

    return 0;
}
''',
            aciklama: 'Fonksiyona sayının adresi gönderilir.',
            cikti: '40',
          ),
          OrnekKod(
            baslik: 'Fonksiyonla değişken değerini değiştirme',
            kod: '''
#include <stdio.h>

void ikiKat(int *ptr) {
    *ptr = *ptr * 2;
}

int main() {
    int sayi = 5;

    ikiKat(&sayi);

    printf("%d", sayi);

    return 0;
}
''',
            aciklama: 'Fonksiyon pointer aracılığıyla orijinal değişkeni değiştirir.',
            cikti: '10',
          ),
        ],
        alistirmalar: [
          'Pointer parametresi alan ve bir sayıyı yazdıran fonksiyon oluşturun.',
          'Pointer kullanan fonksiyonla bir sayıyı 2 artırın.',
          'İki değişkenin değerlerini pointer kullanarak değiştiren fonksiyon yazın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Sayıyı Değiştir',
            gorev: 'Pointer alan bir fonksiyon oluşturun. Fonksiyon gönderilen sayının değerini 100 yapmalıdır.',
            ipucu: '*ptr = 100; ifadesini kullanın.',
            baslangicKodu: '''
#include <stdio.h>

void degistir(int *ptr) {
    // Değeri değiştirin
}

int main() {
    int sayi = 20;

    degistir(&sayi);

    printf("%d", sayi);

    return 0;
}
''',
            beklenenCikti: '100',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Pointer fonksiyona ne aktarır?',
            secenekler: [
              'Değişkenin adresini',
              'Sadece değişken adını',
              'Döngü sayısını',
              'Ekran çıktısını',
            ],
            dogruCevap: 0,
            aciklama: 'Pointer parametresiyle değişkenin adresi aktarılır.',
          ),
          Soru(
            soruMetni: 'Fonksiyonun orijinal değişkeni değiştirmesi için ne gönderilir?',
            secenekler: [
              'Değişkenin adresi',
              'Yorum satırı',
              'Sadece sabit metin',
              'Dizi boyutu',
            ],
            dogruCevap: 0,
            aciklama: 'Adres gönderildiğinde fonksiyon orijinal değişkene erişebilir.',
          ),
          Soru(
            soruMetni: 'void ikiKat(int *ptr) ifadesinde ptr nedir?',
            secenekler: [
              'Pointer parametresi',
              'Dizi boyutu',
              'Fonksiyon dönüş türü',
              'Sabit sayı',
            ],
            dogruCevap: 0,
            aciklama: 'int *ptr, int türünde veriyi gösteren pointer parametresidir.',
          ),
          Soru(
            soruMetni: 'Fonksiyona değişkenin adresini göndermek için hangi operatör kullanılır?',
            secenekler: ['*', '&', '%', '/'],
            dogruCevap: 1,
            aciklama: '& operatörü değişkenin adresini alır.',
          ),
          Soru(
            soruMetni: 'Pointer parametresi kullanmanın faydası nedir?',
            secenekler: [
              'Orijinal değişken üzerinde işlem yapabilmek',
              'Programı kapatmak',
              'Diziyi silmek',
              'Döngü oluşturmak',
            ],
            dogruCevap: 0,
            aciklama: 'Pointer aracılığıyla fonksiyon dışındaki değişken değiştirilebilir.',
          ),
        ],
      ),

      // 34. DİNAMİK BELLEK YÖNETİMİ
      Konu(
        baslik: 'Dinamik Bellek Yönetimi',
        anlatim: '''
Dinamik bellek yönetimi, program çalışırken
ihtiyaç duyulan belleğin ayrılmasını sağlar.

C dilinde bu işlemler için stdlib.h kütüphanesi
kullanılır.

malloc bellek ayırır.
calloc bellek ayırır ve başlangıçta sıfırlar.
realloc ayrılmış belleğin boyutunu değiştirir.
free ayrılan belleği serbest bırakır.

Bellek ayırma işlemlerinden sonra pointerın
NULL olup olmadığı kontrol edilmelidir.
Kullanılmayan bellek de free ile bırakılmalıdır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'malloc ile bellek ayırma',
            kod: '''
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *ptr = malloc(sizeof(int));

    if (ptr == NULL) {
        return 1;
    }

    *ptr = 25;

    printf("%d", *ptr);

    free(ptr);

    return 0;
}
''',
            aciklama: 'Bir tam sayı için dinamik bellek ayrılır ve işlem bitince serbest bırakılır.',
            cikti: '25',
          ),
          OrnekKod(
            baslik: 'calloc ile dizi oluşturma',
            kod: '''
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *sayilar = calloc(3, sizeof(int));

    if (sayilar == NULL) {
        return 1;
    }

    printf("%d", sayilar[0]);

    free(sayilar);

    return 0;
}
''',
            aciklama: 'Üç tam sayılık bellek alanı ayrılır ve başlangıç değerleri sıfır olur.',
            cikti: '0',
          ),
        ],
        alistirmalar: [
          'malloc kullanarak bir tam sayı için bellek ayırın.',
          'calloc ile 5 elemanlı bir dizi oluşturun.',
          'Bellek ayırdıktan sonra free kullanmanın neden önemli olduğunu açıklayın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Dinamik Dizi',
            gorev: 'malloc kullanarak 3 elemanlı bir tam sayı dizisi oluşturun. Elemanlara değer verin, yazdırın ve belleği serbest bırakın.',
            ipucu: 'malloc(3 * sizeof(int)) ifadesini kullanabilirsiniz.',
            baslangicKodu: '''
#include <stdio.h>
#include <stdlib.h>

int main() {
    int *sayilar = malloc(3 * sizeof(int));
    int i;

    if (sayilar == NULL) {
        return 1;
    }

    // Elemanlara değer verin

    // Elemanları yazdırın

    free(sayilar);

    return 0;
}
''',
            beklenenCikti: '10 20 30',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Dinamik bellek yönetimi için hangi kütüphane kullanılır?',
            secenekler: [
              'stdio.h',
              'stdlib.h',
              'string.h',
              'math.h',
            ],
            dogruCevap: 1,
            aciklama: 'malloc, calloc, realloc ve free stdlib.h içinde tanımlıdır.',
          ),
          Soru(
            soruMetni: 'malloc fonksiyonunun görevi nedir?',
            secenekler: [
              'Bellek ayırmak',
              'Metin birleştirmek',
              'Ekrana yazı yazmak',
              'Döngü başlatmak',
            ],
            dogruCevap: 0,
            aciklama: 'malloc istenen boyutta bellek alanı ayırır.',
          ),
          Soru(
            soruMetni: 'free fonksiyonu ne işe yarar?',
            secenekler: [
              'Belleği serbest bırakır',
              'Belleği büyütür',
              'Sayıları toplar',
              'Metin kopyalar',
            ],
            dogruCevap: 0,
            aciklama: 'free daha önce ayrılmış dinamik belleği serbest bırakır.',
          ),
          Soru(
            soruMetni: 'calloc fonksiyonunun malloc fonksiyonundan temel farkı nedir?',
            secenekler: [
              'Belleği başlangıçta sıfırlar',
              'Bellek ayırmaz',
              'Sadece metin saklar',
              'Programı kapatır',
            ],
            dogruCevap: 0,
            aciklama: 'calloc ayırdığı belleği sıfırlarla başlatır.',
          ),
          Soru(
            soruMetni: 'Bellek ayırma başarısız olursa hangi değer kontrol edilir?',
            secenekler: ['0', 'NULL', '100', 'EOF'],
            dogruCevap: 1,
            aciklama: 'Başarısız bellek ayırma işlemi NULL döndürebilir.',
          ),
        ],
      ),

      // 35. YAPILAR (STRUCT)
      Konu(
        baslik: 'Yapılar (struct)',
        anlatim: '''
struct, farklı veri türlerine ait değişkenleri
tek bir yapı altında toplamamızı sağlar.

Örneğin bir öğrencinin adı, numarası ve notu
farklı veri türlerinde olabilir.

Bu bilgileri ayrı ayrı değişkenler yerine
tek bir struct içerisinde saklayabiliriz.

Yapı üyelerine nokta operatörü ile ulaşılır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Struct tanımlama',
            kod: '''
#include <stdio.h>

struct Ogrenci {
    int numara;
    int notu;
};

int main() {
    struct Ogrenci ogrenci1;

    ogrenci1.numara = 101;
    ogrenci1.notu = 85;

    printf("%d", ogrenci1.notu);

    return 0;
}
''',
            aciklama: 'Ogrenci yapısı numara ve not bilgilerini saklar.',
            cikti: '85',
          ),
          OrnekKod(
            baslik: 'Struct ile birden fazla bilgi',
            kod: '''
#include <stdio.h>

struct Ogrenci {
    int numara;
    char isim[20];
};

int main() {
    struct Ogrenci ogrenci1 = {101, "Ali"};

    printf("%s", ogrenci1.isim);

    return 0;
}
''',
            aciklama: 'Bir yapı içerisinde tam sayı ve karakter dizisi saklanır.',
            cikti: 'Ali',
          ),
        ],
        alistirmalar: [
          'Kitap adı ve sayfa sayısını tutan bir struct oluşturun.',
          'Bir öğrenci yapısı oluşturup numarasını yazdırın.',
          'Birden fazla öğrenci bilgisi tutan bir struct dizisi oluşturun.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Öğrenci Bilgi Sistemi',
            gorev: 'Ogrenci adında bir struct oluşturun. Öğrencinin numarasını, adını ve notunu tanımlayın. Bilgileri ekrana yazdırın.',
            ipucu: 'struct içerisinde int, char ve float türlerini kullanabilirsiniz.',
            baslangicKodu: '''
#include <stdio.h>

struct Ogrenci {
    int numara;
    char isim[30];
    float notu;
};

int main() {
    struct Ogrenci ogrenci1 = {101, "Ali", 85.5};

    // Öğrenci bilgilerini yazdırın

    return 0;
}
''',
            beklenenCikti: '101 Ali 85.5',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'struct ne için kullanılır?',
            secenekler: [
              'Farklı veri türlerini bir arada tutmak',
              'Sadece döngü oluşturmak',
              'Programı bitirmek',
              'Metin silmek',
            ],
            dogruCevap: 0,
            aciklama: 'struct farklı türdeki verileri tek bir yapı altında toplar.',
          ),
          Soru(
            soruMetni: 'Struct üyelerine ulaşmak için hangi operatör kullanılır?',
            secenekler: ['&', '*', '.', '%'],
            dogruCevap: 2,
            aciklama: 'Nokta operatörü yapı üyelerine erişmek için kullanılır.',
          ),
          Soru(
            soruMetni: 'struct Ogrenci ifadesindeki Ogrenci nedir?',
            secenekler: [
              'Yapının adı',
              'Döngü adı',
              'Kütüphane adı',
              'Pointer operatörü',
            ],
            dogruCevap: 0,
            aciklama: 'Ogrenci, tanımlanan yapının adıdır.',
          ),
          Soru(
            soruMetni: 'Bir struct içinde hangi veri türleri bulunabilir?',
            secenekler: [
              'Sadece int',
              'Sadece char',
              'Farklı veri türleri',
              'Sadece float',
            ],
            dogruCevap: 2,
            aciklama: 'Struct farklı veri türlerini aynı yapıda saklayabilir.',
          ),
          Soru(
            soruMetni: 'ogrenci1.notu ifadesi neyi belirtir?',
            secenekler: [
              'Yapının not üyesini',
              'Yapının adresini',
              'Döngü sayısını',
              'Fonksiyon sonucunu',
            ],
            dogruCevap: 0,
            aciklama: 'Nokta operatörüyle ogrenci1 yapısının not üyesine ulaşılır.',
          ),
        ],
      ),
            // 36. TYPEDEF KULLANIMI
      Konu(
        baslik: 'typedef Kullanımı',
        anlatim: '''
typedef, mevcut bir veri türüne veya yapı türüne
yeni bir isim vermemizi sağlar.

Kodların daha kısa ve okunabilir olmasına yardımcı olur.

Örneğin unsigned int yerine yeni bir isim
tanımlayabiliriz.

Struct yapılarıyla birlikte de sık kullanılır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Temel typedef kullanımı',
            kod: '''
#include <stdio.h>

typedef unsigned int Sayi;

int main() {
    Sayi yas = 20;

    printf("%u", yas);

    return 0;
}
''',
            aciklama: 'unsigned int türüne Sayi adında yeni bir isim verilir.',
            cikti: '20',
          ),
          OrnekKod(
            baslik: 'Struct ile typedef',
            kod: '''
#include <stdio.h>

typedef struct {
    int numara;
    float notu;
} Ogrenci;

int main() {
    Ogrenci ogrenci1 = {101, 85.5};

    printf("%d", ogrenci1.numara);

    return 0;
}
''',
            aciklama: 'Ogrenci adıyla doğrudan yapı değişkeni oluşturulabilir.',
            cikti: '101',
          ),
        ],
        alistirmalar: [
          'int türüne TamSayi adında yeni bir isim verin.',
          'typedef kullanarak bir float türü için yeni isim oluşturun.',
          'typedef ile Ogrenci adında bir struct tanımlayın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Yeni Veri Türü Oluştur',
            gorev: 'typedef kullanarak int türüne Puan adını verin. Bir puan değişkeni oluşturup ekrana yazdırın.',
            ipucu: 'typedef int Puan; ifadesini kullanın.',
            baslangicKodu: '''
#include <stdio.h>

// Yeni türü tanımlayın

int main() {
    // Puan değişkeni oluşturun

    // Değeri yazdırın

    return 0;
}
''',
            beklenenCikti: '90',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'typedef ne işe yarar?',
            secenekler: [
              'Bir veri türüne yeni isim verir',
              'Belleği siler',
              'Döngü oluşturur',
              'Programı bitirir',
            ],
            dogruCevap: 0,
            aciklama: 'typedef mevcut veri türlerine yeni isimler tanımlamayı sağlar.',
          ),
          Soru(
            soruMetni: 'typedef int Puan; ifadesinden sonra hangi tür adı kullanılabilir?',
            secenekler: ['Sayi', 'Puan', 'Dizi', 'Fonksiyon'],
            dogruCevap: 1,
            aciklama: 'int türü artık Puan adıyla da kullanılabilir.',
          ),
          Soru(
            soruMetni: 'typedef kullanmanın faydası nedir?',
            secenekler: [
              'Kodun okunabilirliğini artırmak',
              'Programı otomatik kapatmak',
              'Belleği tamamen silmek',
              'Döngüleri kaldırmak',
            ],
            dogruCevap: 0,
            aciklama: 'Yeni tür isimleri kodun daha anlaşılır olmasına yardımcı olur.',
          ),
          Soru(
            soruMetni: 'typedef struct ile ne yapılabilir?',
            secenekler: [
              'Yapı için yeni bir tür adı oluşturulabilir',
              'Dosya silinebilir',
              'Döngü başlatılabilir',
              'Ekran temizlenebilir',
            ],
            dogruCevap: 0,
            aciklama: 'typedef struct yapısına daha kısa bir isim verilmesini sağlar.',
          ),
          Soru(
            soruMetni: 'typedef int Yas; ifadesinde Yas nedir?',
            secenekler: [
              'Yeni tür adı',
              'Fonksiyon adı',
              'Döngü komutu',
              'Kütüphane adı',
            ],
            dogruCevap: 0,
            aciklama: 'Yas, int türü için tanımlanan yeni isimdir.',
          ),
        ],
      ),

      // 37. ENUM YAPILARI
      Konu(
        baslik: 'Enum Yapıları',
        anlatim: '''
enum, programda belirli sabit değerleri
isimlendirmek için kullanılır.

Örneğin haftanın günleri, mevsimler veya
oyun durumları enum ile tanımlanabilir.

Enum içerisindeki ilk değer varsayılan olarak
0 değerinden başlar ve sonraki değerler
birer birer artar.

İstenirse değerlere özel sayılar da verilebilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Enum tanımlama',
            kod: '''
#include <stdio.h>

enum Gun {
    PAZARTESI,
    SALI,
    CARSAMBA
};

int main() {
    enum Gun bugun = SALI;

    printf("%d", bugun);

    return 0;
}
''',
            aciklama: 'PAZARTESI 0, SALI 1, CARSAMBA 2 değerini alır.',
            cikti: '1',
          ),
          OrnekKod(
            baslik: 'Enum değerlerini belirleme',
            kod: '''
#include <stdio.h>

enum Durum {
    BEKLEME = 1,
    DEVAM = 2,
    TAMAMLANDI = 3
};

int main() {
    enum Durum durum = TAMAMLANDI;

    printf("%d", durum);

    return 0;
}
''',
            aciklama: 'Enum elemanlarına özel sayısal değerler atanabilir.',
            cikti: '3',
          ),
        ],
        alistirmalar: [
          'Haftanın günlerini içeren bir enum oluşturun.',
          'Kendi değerlerinizi verdiğiniz bir enum tanımlayın.',
          'Enum değişkenini printf ile ekrana yazdırın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Sipariş Durumu',
            gorev: 'BEKLIYOR, HAZIRLANIYOR ve TESLIM_EDILDI değerlerinden oluşan bir enum oluşturun. TESLIM_EDILDI değerini ekrana yazdırın.',
            ipucu: 'Enum değerleri varsayılan olarak 0, 1 ve 2 olur.',
            baslangicKodu: '''
#include <stdio.h>

enum Siparis {
    // Değerleri tanımlayın
};

int main() {
    // TESLIM_EDILDI değerini değişkene atayın

    // Değeri yazdırın

    return 0;
}
''',
            beklenenCikti: '2',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'enum ne için kullanılır?',
            secenekler: [
              'İsimlendirilmiş sabit değerler oluşturmak',
              'Dosya açmak',
              'Bellek ayırmak',
              'Metin birleştirmek',
            ],
            dogruCevap: 0,
            aciklama: 'enum belirli sabit değerleri isimlerle temsil eder.',
          ),
          Soru(
            soruMetni: 'Enum içerisindeki ilk değerin varsayılan sayısal değeri kaçtır?',
            secenekler: ['1', '0', '10', '-1'],
            dogruCevap: 1,
            aciklama: 'Varsayılan olarak ilk eleman 0 değerinden başlar.',
          ),
          Soru(
            soruMetni: 'Enum değerlerine özel sayılar atanabilir mi?',
            secenekler: ['Evet', 'Hayır', 'Sadece metin atanır', 'Sadece negatif değer atanır'],
            dogruCevap: 0,
            aciklama: 'Enum elemanlarına tanımlama sırasında özel sayılar verilebilir.',
          ),
          Soru(
            soruMetni: 'enum Renk { KIRMIZI, MAVI }; tanımında MAVI kaç değerindedir?',
            secenekler: ['0', '1', '2', '3'],
            dogruCevap: 1,
            aciklama: 'KIRMIZI 0, MAVI ise 1 değerini alır.',
          ),
          Soru(
            soruMetni: 'Enum kullanmanın avantajı nedir?',
            secenekler: [
              'Kodun daha anlaşılır olması',
              'Programın otomatik silinmesi',
              'Belleğin sıfırlanması',
              'Dizilerin kaldırılması',
            ],
            dogruCevap: 0,
            aciklama: 'Anlamlı isimler kullanarak sabit değerleri daha anlaşılır hale getirir.',
          ),
        ],
      ),

      // 38. DOSYA İŞLEMLERİ - DOSYA AÇMA VE OKUMA
      Konu(
        baslik: 'Dosya İşlemleri: Dosya Açma ve Okuma',
        anlatim: '''
C dilinde dosya işlemleri sayesinde bilgiler
dosyalara kaydedilebilir ve daha sonra okunabilir.

Dosya işlemleri için stdio.h kütüphanesi kullanılır.

FILE * dosya işaretçisi dosyayı temsil eder.
fopen dosyayı açar.
fscanf ve fgets dosyadan veri okumak için kullanılabilir.
fclose dosyayı kapatır.

Dosya açma işleminin başarılı olup olmadığı
NULL kontrolüyle kontrol edilmelidir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Dosya açma ve okuma',
            kod: '''
#include <stdio.h>

int main() {
    FILE *dosya;
    char metin[100];

    dosya = fopen("bilgi.txt", "r");

    if (dosya == NULL) {
        printf("Dosya acilamadi");
        return 1;
    }

    if (fgets(metin, sizeof(metin), dosya) != NULL) {
        printf("%s", metin);
    }

    fclose(dosya);

    return 0;
}
''',
            aciklama: 'bilgi.txt dosyası okuma modunda açılır ve ilk satırı okunur.',
            cikti: 'Dosyadaki ilk satır',
          ),
          OrnekKod(
            baslik: 'Dosyadan sayı okuma',
            kod: '''
#include <stdio.h>

int main() {
    FILE *dosya;
    int sayi;

    dosya = fopen("sayi.txt", "r");

    if (dosya == NULL) {
        return 1;
    }

    if (fscanf(dosya, "%d", &sayi) == 1) {
        printf("%d", sayi);
    }

    fclose(dosya);

    return 0;
}
''',
            aciklama: 'Dosyadaki ilk tam sayı fscanf ile okunur.',
            cikti: 'Dosyada bulunan sayı',
          ),
        ],
        alistirmalar: [
          'FILE * kullanarak bir dosya işaretçisi tanımlayın.',
          'Bir metin dosyasını r modunda açın.',
          'fgets kullanarak dosyadan bir satır okuyun.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Dosyadan Metin Oku',
            gorev: 'metin.txt adlı dosyayı okuma modunda açın. İçeriğini fgets ile okuyup ekrana yazdırın.',
            ipucu: 'fopen, fgets ve fclose fonksiyonlarını kullanın.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    FILE *dosya;
    char metin[100];

    // Dosyayı açın

    // NULL kontrolü yapın

    // Metni okuyup yazdırın

    // Dosyayı kapatın

    return 0;
}
''',
            beklenenCikti: 'Dosyada bulunan metin',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'C dilinde dosya işlemleri için hangi kütüphane kullanılır?',
            secenekler: ['stdlib.h', 'stdio.h', 'string.h', 'math.h'],
            dogruCevap: 1,
            aciklama: 'Dosya fonksiyonları stdio.h kütüphanesinde bulunur.',
          ),
          Soru(
            soruMetni: 'fopen fonksiyonunun görevi nedir?',
            secenekler: [
              'Dosya açmak',
              'Dosya silmek',
              'Sayı toplamak',
              'Döngü oluşturmak',
            ],
            dogruCevap: 0,
            aciklama: 'fopen belirtilen dosyayı istenen modda açar.',
          ),
          Soru(
            soruMetni: 'Dosyayı yalnızca okumak için hangi mod kullanılır?',
            secenekler: ['w', 'a', 'r', 'x'],
            dogruCevap: 2,
            aciklama: 'r modu dosyayı okuma amacıyla açar.',
          ),
          Soru(
            soruMetni: 'FILE *dosya ifadesi neyi tanımlar?',
            secenekler: [
              'Dosya işaretçisini',
              'Tam sayı dizisini',
              'Karakter değişkenini',
              'Döngü sayacını',
            ],
            dogruCevap: 0,
            aciklama: 'FILE türü dosya işlemlerini temsil eden işaretçi için kullanılır.',
          ),
          Soru(
            soruMetni: 'Dosya açma başarısız olduğunda hangi değer kontrol edilir?',
            secenekler: ['EOF', 'NULL', '100', '10'],
            dogruCevap: 1,
            aciklama: 'fopen başarısız olduğunda NULL döndürür.',
          ),
        ],
      ),

      // 39. DOSYAYA YAZMA VE DOSYA KAPATMA
      Konu(
        baslik: 'Dosyaya Yazma ve Dosya Kapatma',
        anlatim: '''
C dilinde dosyaya bilgi yazmak için fprintf
ve fputs gibi fonksiyonlar kullanılır.

Dosya açma modları:
w: Dosyaya yazmak için açar. Eski içerik silinir.
a: Dosyanın sonuna yeni içerik ekler.
r: Dosyayı okumak için açar.

fprintf biçimlendirilmiş veri yazabilir.
fputs metin yazmak için kullanılabilir.
fclose dosyayı kapatır.

Dosya işlemi tamamlandığında dosya kapatılmalıdır.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Dosyaya metin yazma',
            kod: '''
#include <stdio.h>

int main() {
    FILE *dosya;

    dosya = fopen("notlar.txt", "w");

    if (dosya == NULL) {
        return 1;
    }

    fprintf(dosya, "CodeNest");

    fclose(dosya);

    return 0;
}
''',
            aciklama: 'notlar.txt dosyası oluşturulur veya içeriği yenilenir.',
            cikti: 'Dosyaya CodeNest yazılır.',
          ),
          OrnekKod(
            baslik: 'Dosyanın sonuna bilgi ekleme',
            kod: '''
#include <stdio.h>

int main() {
    FILE *dosya;

    dosya = fopen("notlar.txt", "a");

    if (dosya == NULL) {
        return 1;
    }

    fputs("\\nYeni konu eklendi", dosya);

    fclose(dosya);

    return 0;
}
''',
            aciklama: 'a modu mevcut içeriği silmeden dosyanın sonuna metin ekler.',
            cikti: 'Dosyanın sonuna Yeni konu eklendi yazılır.',
          ),
        ],
        alistirmalar: [
          'w moduyla bir dosyaya metin yazın.',
          'a modunu kullanarak dosyanın sonuna yeni bilgi ekleyin.',
          'fprintf ve fputs arasındaki farkı açıklayın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Dosyaya Öğrenci Bilgisi Yaz',
            gorev: 'ogrenci.txt adlı dosyayı açın. Öğrenci adını ve numarasını fprintf ile dosyaya yazın.',
            ipucu: 'fprintf(dosya, "%s %d", isim, numara); kullanabilirsiniz.',
            baslangicKodu: '''
#include <stdio.h>

int main() {
    FILE *dosya;
    char isim[] = "Ali";
    int numara = 101;

    // Dosyayı açın

    // NULL kontrolü yapın

    // Bilgileri dosyaya yazın

    // Dosyayı kapatın

    return 0;
}
''',
            beklenenCikti: 'Dosyada: Ali 101',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Dosyaya yazmak için hangi mod kullanılır?',
            secenekler: ['r', 'w', 'x', 'd'],
            dogruCevap: 1,
            aciklama: 'w modu dosyaya yazmak için kullanılır.',
          ),
          Soru(
            soruMetni: 'Dosyanın sonuna içerik eklemek için hangi mod kullanılır?',
            secenekler: ['r', 'w', 'a', 'b'],
            dogruCevap: 2,
            aciklama: 'a modu mevcut içeriği koruyarak sona ekleme yapar.',
          ),
          Soru(
            soruMetni: 'fprintf fonksiyonu ne işe yarar?',
            secenekler: [
              'Dosyaya biçimlendirilmiş veri yazar',
              'Dosyayı kapatır',
              'Bellek ayırır',
              'Dizi oluşturur',
            ],
            dogruCevap: 0,
            aciklama: 'fprintf dosyaya biçimlendirilmiş veri yazmak için kullanılır.',
          ),
          Soru(
            soruMetni: 'fclose fonksiyonunun görevi nedir?',
            secenekler: [
              'Dosyayı kapatmak',
              'Dosyayı açmak',
              'Dosyaya metin eklemek',
              'Sayı okumak',
            ],
            dogruCevap: 0,
            aciklama: 'fclose açık olan dosyayı kapatır.',
          ),
          Soru(
            soruMetni: 'w modunda açılan mevcut dosyanın eski içeriğine ne olur?',
            secenekler: [
              'Eski içerik silinir',
              'İçerik değişmeden kalır',
              'Dosya sadece okunur',
              'İçerik otomatik kopyalanır',
            ],
            dogruCevap: 0,
            aciklama: 'w modu mevcut dosyanın içeriğini sıfırlayarak yazmaya başlar.',
          ),
        ],
      ),

      // 40. ÖZYİNELEMELİ FONKSİYONLAR (RECURSION)
      Konu(
        baslik: 'Özyinelemeli Fonksiyonlar (Recursion)',
        anlatim: '''
Özyineleme, bir fonksiyonun kendisini tekrar
çağırmasıdır.

Bu yöntemde problem daha küçük parçalara
bölünerek çözülür.

Özyinelemeli fonksiyonlarda iki önemli bölüm vardır:

Temel durum: Fonksiyonun tekrar çağrılmasını
durduran koşuldur.

Özyinelemeli çağrı: Fonksiyonun kendisini
yeniden çağırdığı bölümdür.

Temel durum olmazsa fonksiyon sürekli
kendini çağırabilir.
''',
        ornekKodlar: [
          OrnekKod(
            baslik: 'Geri sayım',
            kod: '''
#include <stdio.h>

void geriSay(int sayi) {
    if (sayi == 0) {
        return;
    }

    printf("%d ", sayi);

    geriSay(sayi - 1);
}

int main() {
    geriSay(5);

    return 0;
}
''',
            aciklama: 'Fonksiyon her çağrıldığında sayıyı bir azaltır. Sıfıra ulaşınca durur.',
            cikti: '5 4 3 2 1',
          ),
          OrnekKod(
            baslik: 'Faktöriyel hesaplama',
            kod: '''
#include <stdio.h>

int faktoriyel(int sayi) {
    if (sayi <= 1) {
        return 1;
    }

    return sayi * faktoriyel(sayi - 1);
}

int main() {
    printf("%d", faktoriyel(5));

    return 0;
}
''',
            aciklama: 'Faktöriyel fonksiyonu kendisini çağırarak sonucu hesaplar.',
            cikti: '120',
          ),
        ],
        alistirmalar: [
          'Kendisini çağırarak 5 den 1 e kadar geri sayan fonksiyon yazın.',
          'Recursion kullanarak 1 den N e kadar sayıların toplamını hesaplayın.',
          'Bir özyinelemeli fonksiyonda temel durumun görevini açıklayın.',
        ],
        kodlamaGorevleri: [
          KodlamaGorevi(
            baslik: 'Özyinelemeli Toplam',
            gorev: 'Recursion kullanarak 1 den verilen sayıya kadar olan sayıların toplamını hesaplayın. Örneğin 5 için sonuç 15 olmalıdır.',
            ipucu: 'Sayi 0 olduğunda 0 döndürün. Diğer durumlarda sayi + toplam(sayi - 1) kullanın.',
            baslangicKodu: '''
#include <stdio.h>

int toplam(int sayi) {
    // Temel durumu yazın

    // Özyinelemeli çağrıyı yazın
}

int main() {
    printf("%d", toplam(5));

    return 0;
}
''',
            beklenenCikti: '15',
          ),
        ],
        sorular: [
          Soru(
            soruMetni: 'Recursion nedir?',
            secenekler: [
              'Fonksiyonun kendisini çağırması',
              'Bir değişken tanımlamak',
              'Dosya açmak',
              'Dizi silmek',
            ],
            dogruCevap: 0,
            aciklama: 'Özyineleme, fonksiyonun kendi içerisinden tekrar çağrılmasıdır.',
          ),
          Soru(
            soruMetni: 'Temel durumun (base case) görevi nedir?',
            secenekler: [
              'Tekrar çağrılmayı durdurmak',
              'Yeni dosya açmak',
              'Bellek ayırmak',
              'Diziyi büyütmek',
            ],
            dogruCevap: 0,
            aciklama: 'Temel durum fonksiyonun duracağı koşulu belirler.',
          ),
          Soru(
            soruMetni: 'Temel durum olmazsa ne yaşanabilir?',
            secenekler: [
              'Fonksiyon sürekli kendini çağırabilir',
              'Program daha hızlı çalışır',
              'Dosya otomatik kapanır',
              'Değişkenler silinir',
            ],
            dogruCevap: 0,
            aciklama: 'Durdurma koşulu bulunmazsa çağrılar devam edebilir ve yığın belleği tükenebilir.',
          ),
          Soru(
            soruMetni: 'faktoriyel(4) işleminin sonucu kaçtır?',
            secenekler: ['10', '16', '24', '120'],
            dogruCevap: 2,
            aciklama: '4! = 4 × 3 × 2 × 1 = 24 olur.',
          ),
          Soru(
            soruMetni: 'Özyinelemeli fonksiyonda hangi iki bölüm önemlidir?',
            secenekler: [
              'Temel durum ve özyinelemeli çağrı',
              'Dizi ve pointer',
              'Dosya ve klasör',
              'Yorum ve değişken',
            ],
            dogruCevap: 0,
            aciklama: 'Fonksiyonun doğru çalışması için durdurma koşulu ve tekrar çağrı bölümü gerekir.',
          ),
        ],
      ),
    ],
  ),
];
