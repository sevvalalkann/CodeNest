
import 'package:flutter/material.dart';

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

class Konu {
  final String baslik;
  final String anlatim;
  final List<OrnekKod> ornekKodlar;
  final List<String> alistirmalar;
  final List<Soru> sorular;
  final List<KodlamaGorevi> kodlamaGorevleri;

  const Konu({
    required this.baslik,
    required this.anlatim,
    required this.ornekKodlar,
    required this.alistirmalar,
    this.sorular = const [],
    this.kodlamaGorevleri = const [],
  });
}

class Soru {
  final String soruMetni;
  final List<String> secenekler;
  final int dogruCevap;
  final String aciklama;

  const Soru({
    required this.soruMetni,
    required this.secenekler,
    required this.dogruCevap,
    required this.aciklama,
  });
}

class OrnekKod {
  final String baslik;
  final String kod;
  final String aciklama;
  final String cikti;

  const OrnekKod({
    required this.baslik,
    required this.kod,
    required this.aciklama,
    required this.cikti,
  });
}

class KodlamaGorevi {
  final String baslik;
  final String gorev;
  final String ipucu;
  final String baslangicKodu;
  final String beklenenCikti;

  const KodlamaGorevi({
    required this.baslik,
    required this.gorev,
    required this.ipucu,
    required this.baslangicKodu,
    required this.beklenenCikti,
  });
}
