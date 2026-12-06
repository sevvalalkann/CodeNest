
class Ilerleme {
  final String dersAdi;
  final List<String> tamamlananKonular;
  final int dogruSayisi;
  final int yanlisSayisi;
  final int cozulenSoruSayisi;

  const Ilerleme({
    required this.dersAdi,
    required this.tamamlananKonular,
    required this.dogruSayisi,
    required this.yanlisSayisi,
    required this.cozulenSoruSayisi,
  });

  double ilerlemeYuzdesi(int toplamKonuSayisi) {
    if (toplamKonuSayisi == 0) {
      return 0;
    }

    return (tamamlananKonular.length / toplamKonuSayisi) * 100;
  }
}
