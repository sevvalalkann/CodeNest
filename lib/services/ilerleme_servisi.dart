import 'package:shared_preferences/shared_preferences.dart';

class IlerlemeServisi {
  static const String _anahtar = 'tamamlanan_konular';

  // Tamamlanan konuları getirir.
  static Future<Set<String>> tamamlananlariGetir() async {
    final prefs = await SharedPreferences.getInstance();

    return (prefs.getStringList(_anahtar) ?? <String>[]).toSet();
  }

  // Bir konunun tamamlanıp tamamlanmadığını kontrol eder.
  static Future<bool> tamamlandiMi(String konuId) async {
    final tamamlananlar = await tamamlananlariGetir();

    return tamamlananlar.contains(konuId);
  }

  // Konuyu tamamlandı olarak işaretler veya işareti kaldırır.
  static Future<void> durumDegistir(
    String konuId,
    bool tamamlandi,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final tamamlananlar =
        (prefs.getStringList(_anahtar) ?? <String>[]).toSet();

    if (tamamlandi) {
      tamamlananlar.add(konuId);
    } else {
      tamamlananlar.remove(konuId);
    }

    await prefs.setStringList(_anahtar, tamamlananlar.toList());
  }
}