import 'package:flutter/material.dart';

import 'data/ders_verileri.dart';
import 'data/sql_data.dart';
import 'screens/ders_detay_ekrani.dart';
import 'screens/kodlama_ekrani.dart';
import 'data/java_data.dart';
import 'data/python_data.dart';
import 'data/csharp_data.dart';
import 'data/html_css_data.dart';
import 'data/javascript_data.dart';
import 'services/ilerleme_servisi.dart';
import 'models/ders.dart';

void main() {
  runApp(const CodeNestApp());
}

const Color lacivert = Color(0xFF0B1426);
const Color koyuLacivert = Color(0xFF101D35);
const Color kartLacivert = Color(0xFF1B2B45);
const Color mavi = Color(0xFF397BB5);
const Color acikMavi = Color(0xFF8DBCE8);
const Color beyaz = Colors.white;

class CodeNestApp extends StatelessWidget {
  const CodeNestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CodeNest',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: lacivert,
        colorScheme: ColorScheme.fromSeed(
          seedColor: mavi,
          brightness: Brightness.dark,
        ),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}

class CodeNestLogo extends StatelessWidget {
  final double size;

  const CodeNestLogo({
    super.key,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: kartLacivert,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: mavi, width: 1.5),
      ),
      child: Icon(
        Icons.code_rounded,
        color: acikMavi,
        size: size * 0.55,
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _baslat();
  }

  Future<void> _baslat() async {
    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const WelcomeScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lacivert,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CodeNestLogo(size: 105),
            const SizedBox(height: 24),
            const Text(
              'CodeNest',
              style: TextStyle(
                color: beyaz,
                fontSize: 34,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Kodlamayı keşfet, geleceğini oluştur.',
              style: TextStyle(
                color: acikMavi,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 40),
            const SizedBox(
              width: 30,
              height: 30,
              child: CircularProgressIndicator(
                color: acikMavi,
                strokeWidth: 2.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lacivert,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CodeNestLogo(size: 110),
              const SizedBox(height: 28),
              const Text(
                'CodeNest',
                style: TextStyle(
                  color: beyaz,
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Programlama öğrenmenin\nkolay ve keyifli yolu.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: acikMavi,
                  fontSize: 17,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 55),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mavi,
                    foregroundColor: beyaz,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AuthScreen(
                          kayit: false,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Giriş Yap',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: beyaz,
                    side: const BorderSide(color: acikMavi),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AuthScreen(
                          kayit: true,
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    'Kayıt Ol',
                    style: TextStyle(fontSize: 16),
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

class AuthScreen extends StatelessWidget {
  final bool kayit;

  const AuthScreen({
    super.key,
    required this.kayit,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: lacivert,
        foregroundColor: beyaz,
        title: Text(kayit ? 'Hesap Oluştur' : 'Giriş Yap'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: CodeNestLogo(size: 85),
              ),
              const SizedBox(height: 35),
              Text(
                kayit ? 'Aramıza Hoş Geldin!' : 'Tekrar Hoş Geldin!',
                style: const TextStyle(
                  color: beyaz,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                kayit
                    ? 'CodeNest hesabını oluştur.'
                    : 'Hesabına giriş yap.',
                style: const TextStyle(color: acikMavi),
              ),
              const SizedBox(height: 30),
              if (kayit) ...[
                _alan('Ad Soyad', Icons.person_outline),
                const SizedBox(height: 18),
              ],
              _alan('E-posta', Icons.email_outlined),
              const SizedBox(height: 18),
              _alan('Şifre', Icons.lock_outline, gizli: true),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mavi,
                    foregroundColor: beyaz,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomePage(),
                      ),
                      (route) => false,
                    );
                  },
                  child: Text(
                    kayit ? 'Kayıt Ol' : 'Giriş Yap',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _alan(String baslik, IconData ikon, {bool gizli = false}) {
    return TextField(
      obscureText: gizli,
      style: const TextStyle(color: beyaz),
      decoration: InputDecoration(
        labelText: baslik,
        labelStyle: const TextStyle(color: acikMavi),
        prefixIcon: Icon(ikon, color: acikMavi),
        filled: true,
        fillColor: kartLacivert,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Set<String> tamamlananKonular = {};

  @override
  void initState() {
    super.initState();
    _ilerlemeyiYukle();
  }

  Future<void> _ilerlemeyiYukle() async {
    final veriler = await IlerlemeServisi.tamamlananlariGetir();

    if (!mounted) return;

    setState(() {
      tamamlananKonular = veriler;
    });
  }

  int seciliIndex = 0;

  final List<Map<String, dynamic>> dersler = [
    {
      'ad': 'C Programlama',
      'aciklama': 'Temel programlama',
      'ikon': Icons.terminal,
    },
    {
      'ad': 'C#',
      'aciklama': 'Nesne yönelimli programlama',
      'ikon': Icons.code,
    },
    {
      'ad': 'Java',
      'aciklama': 'Uygulama geliştirme',
      'ikon': Icons.coffee,
    },
    {
      'ad': 'Python',
      'aciklama': 'Kolay ve güçlü programlama',
      'ikon': Icons.pets,
    },
    {
      'ad': 'SQL',
      'aciklama': 'Veritabanı yönetimi',
      'ikon': Icons.storage,
    },
    {
      'ad': 'HTML & CSS',
      'aciklama': 'Web tasarım temelleri',
      'ikon': Icons.web,
    },
    {
      'ad': 'JavaScript',
      'aciklama': 'Web programlama',
      'ikon': Icons.javascript,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lacivert,
      body: SafeArea(
        child: seciliIndex == 0
            ? _anaSayfa()
            : seciliIndex == 1
                ? _dersSayfasi()
                : seciliIndex == 2
                    ? _ilerlemeSayfasi()
                    : seciliIndex == 3
                        ? const KodlamaEkrani()
                        : _profilSayfasi(),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: koyuLacivert,
        indicatorColor: mavi.withValues(alpha: 0.3),
        selectedIndex: seciliIndex,
        onDestinationSelected: (index) {
          setState(() {
            seciliIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Dersler',
          ),
          NavigationDestination(
            icon: Icon(Icons.bar_chart_outlined),
            selectedIcon: Icon(Icons.bar_chart),
            label: 'İlerleme',
          ),
          NavigationDestination(
            icon: Icon(Icons.code_outlined),
            selectedIcon: Icon(Icons.code),
            label: 'Kodlama',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget _anaSayfa() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CodeNestLogo(size: 48),
              const SizedBox(width: 12),
              const Text(
                'CodeNest',
                style: TextStyle(
                  color: beyaz,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: const Icon(
                  Icons.notifications_none,
                  color: beyaz,
                  size: 27,
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),
          const Text(
            'Merhaba! 👋',
            style: TextStyle(
              color: beyaz,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Bugün yeni bir şeyler öğrenmeye hazır mısın?',
            style: TextStyle(color: acikMavi, fontSize: 14),
          ),
          const SizedBox(height: 28),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF244E78), Color(0xFF142B49)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Öğrenmeye Başla',
                  style: TextStyle(
                    color: beyaz,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Kendi hızında ilerle, bilgini geliştir.',
                  style: TextStyle(color: acikMavi),
                ),
                SizedBox(height: 15),
                Icon(Icons.laptop_mac, color: beyaz, size: 45),
              ],
            ),
          ),
          const SizedBox(height: 22),

          // KODLAMA ALANI KARTI
          InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              setState(() {
                seciliIndex = 3;
              });
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: kartLacivert,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: mavi.withValues(alpha: 0.5),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 55,
                    height: 55,
                    decoration: BoxDecoration(
                      color: mavi.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.code,
                      color: acikMavi,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kodlama Alanı',
                          style: TextStyle(
                            color: beyaz,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Kendi kodunu yaz ve geliştir.',
                          style: TextStyle(
                            color: acikMavi,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_ios,
                    color: acikMavi,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Derslerim',
                style: TextStyle(
                  color: beyaz,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    seciliIndex = 1;
                  });
                },
                child: const Text(
                  'Tümünü Gör',
                  style: TextStyle(color: acikMavi),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...dersler.take(4).map((ders) => _dersKarti(ders)),
        ],
      ),
    );
  }

  Widget _dersSayfasi() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Dersler',
            style: TextStyle(
              color: beyaz,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Öğrenmek istediğin dersi seç.',
            style: TextStyle(color: acikMavi),
          ),
          const SizedBox(height: 25),
          ...dersler.map((ders) => _dersKarti(ders)),
        ],
      ),
    );
  }

  Widget _dersKarti(Map<String, dynamic> ders) {
    return Container(
      margin: const EdgeInsets.only(bottom: 13),
      child: Material(
        color: kartLacivert,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 17,
            vertical: 9,
          ),
          leading: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: mavi.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(
              ders['ikon'] as IconData,
              color: acikMavi,
            ),
          ),
          title: Text(
            ders['ad'] as String,
            style: const TextStyle(
              color: beyaz,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            ders['aciklama'] as String,
            style: const TextStyle(
              color: acikMavi,
              fontSize: 12,
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios,
            color: acikMavi,
            size: 17,
          ),
          onTap: () async {
            if (ders['ad'] == 'C Programlama') {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DersDetayEkrani(ders: cDersler[0]),
                ),
              );
            } else if (ders['ad'] == 'SQL') {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DersDetayEkrani(ders: sqlDersi),
                ),
              );
            } else if (ders['ad'] == 'Java') {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DersDetayEkrani(ders: javaDersi),
                ),
              );
            } else if (ders['ad'] == 'Python') {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DersDetayEkrani(ders: pythonDersi),
                ),
              );
            } else if (ders['ad'] == 'C#') {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DersDetayEkrani(ders: csharpDersi),
                ),
              );
            } else if (ders['ad'] == 'HTML & CSS') {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DersDetayEkrani(ders: htmlCssDersi),
                ),
              );
            } else if (ders['ad'] == 'JavaScript') {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      DersDetayEkrani(ders: javascriptDersi),
                ),
              );
            }

            await _ilerlemeyiYukle();
          },
        ),
      ),
    );
  }

  Widget _ilerlemeSayfasi() {
    final List<Ders> tumDersler = [
      cDersler[0],
      csharpDersi,
      javaDersi,
      pythonDersi,
      sqlDersi,
      htmlCssDersi,
      javascriptDersi,
    ];

    int toplamKonu = 0;
    int tamamlananToplam = 0;

    for (final ders in tumDersler) {
      toplamKonu += ders.konular.length;

      for (int i = 0; i < ders.konular.length; i++) {
        if (tamamlananKonular.contains('${ders.ad}_$i')) {
          tamamlananToplam++;
        }
      }
    }

    double genelYuzde =
        toplamKonu == 0 ? 0 : tamamlananToplam / toplamKonu;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Öğrenme İlerlemen',
          style: TextStyle(
            color: beyaz,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: kartLacivert,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Genel İlerleme',
                style: TextStyle(
                  color: beyaz,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                '%${(genelYuzde * 100).toStringAsFixed(0)}',
                style: const TextStyle(
                  color: acikMavi,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              LinearProgressIndicator(
                value: genelYuzde,
                minHeight: 10,
                backgroundColor: lacivert,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(acikMavi),
              ),
              const SizedBox(height: 12),
              Text(
                '$tamamlananToplam / $toplamKonu konu tamamlandı',
                style: const TextStyle(color: beyaz),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'Derslere Göre İlerleme',
          style: TextStyle(
            color: beyaz,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        ...tumDersler.map((ders) {
          int tamamlanan = 0;

          for (int i = 0; i < ders.konular.length; i++) {
            if (tamamlananKonular.contains('${ders.ad}_$i')) {
              tamamlanan++;
            }
          }

          int toplam = ders.konular.length;
          double yuzde = toplam == 0 ? 0 : tamamlanan / toplam;

          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kartLacivert,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  ders.ad,
                  style: const TextStyle(
                    color: beyaz,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: yuzde,
                  minHeight: 8,
                  backgroundColor: lacivert,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(acikMavi),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '$tamamlanan / $toplam konu',
                      style: const TextStyle(color: acikMavi),
                    ),
                    Text(
                      '%${(yuzde * 100).toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: beyaz,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _profilSayfasi() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: kartLacivert,
            child: Icon(
              Icons.person,
              color: acikMavi,
              size: 45,
            ),
          ),
          SizedBox(height: 20),
          Text(
            'Profilim',
            style: TextStyle(
              color: beyaz,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Profil bilgilerin burada yer alacak.',
            style: TextStyle(color: acikMavi),
          ),
        ],
      ),
    );
  }
}