Future<List<String>> alisverisListesiniGetir() async {
  // async:
  // Bu fonksiyon içinde await kullanılacağını söyler

  // await:
  // Aşağıdaki Future bitene kadar BURAYI bekler
  // Ama ana program (main) donmaz
  await Future.delayed(Duration(seconds: 3));

  // 3 saniye sonra liste geri döner
  return ["ekmek", "sut", "yumurta"];

  // Hata senaryosu
  throw Exception("Market kapali");
}

void main() async {
  // main async yapıldı
  // Çünkü await sadece async fonksiyon içinde kullanılabilir

  /*   print("Anne listeyi istiyor");

  // await:
  // Liste gelene kadar bu satır BEKLER
  // Ama program kilitlenmez
  List<String> liste = await alisverisListesiniGetir();

  // Liste geldikten SONRA bu satırlar çalışır
  print("Liste geldi:");
  print(liste);

  print("Alisveris basliyor"); */

  try {
    // await edilen Future hata verirse
    // kontrol catch'e düşer
    List<String> liste = await alisverisListesiniGetir();
    print(liste);
  } catch (e) {
    print("Hata alindi: $e");
  } finally {
    // Hata olsa da olmasa da burası çalışır
    print("Alisveris denemesi bitti");
  }
}
