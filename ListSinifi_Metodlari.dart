void main(List<String> args) {
  List<Ogrenci> ogrenciler = [];
  Ogrenci esma = Ogrenci("ESMA", 17, true);
  var ali = Ogrenci("Ali", 2, false);
  Ogrenci selma = Ogrenci("Selma", 39, true);
  var veli = Ogrenci("Veli", 41, false);

  //Liste sinifi metodlari

  ogrenciler.add(esma);
  ogrenciler.add(ali);
  ogrenciler.addAll([selma, veli]);
  ogrenciler.addAll([Ogrenci("Deniz", 5, true)]);
  var sonucAny = ogrenciler.any(
    (Ogrenci ogr) => ogr.id > 1,
  ); //any → listede EN AZ BİR eleman şartı sağlıyor mu?
  print(sonucAny);
  var asMapsonuc =
      ogrenciler
          .asMap(); //listeyi Map yapısına çevirir, key → index, value → listedeki eleman
  print(asMapsonuc);
  var sonucContains = ogrenciler.contains(
    Ogrenci("Ali", 2, false),
  ); //contains → listede bu NESNE var mı diye bakar
  print(
    sonucContains,
  ); //false cunku adresler (equals (==) override edilmediği için)
  var bulunanOgrenci = ogrenciler.elementAt(
    2,
  ); // elementAt → verilen index’teki elemanı döndürür
  print(bulunanOgrenci);
  var everysonuc = ogrenciler.every(
    (ogr) => ogr.ad.length >= 3,
  ); // every → TÜM elemanlar şartı sağlıyor mu?
  print(everysonuc);
  var iterableMap =
      ogrenciler
          .map((ogr) => ogr.ad)
          .toList(); // map → listedeki her eleman için işlem yapar, yeni bir Iterable döner
  print(iterableMap);
  ogrenciler.sort((Ogrenci ogr1, Ogrenci ogr2) {
    // sort → sıralama işlemi
    if (ogr1.id > ogr2.id) {
      return -1;
    } else if (ogr1.id < ogr2.id) {
      return 1;
    } else {
      return 0;
    }
  });
  ogrenciler.sort(
    (a, b) => a.ad.compareTo(b.ad),
  ); //// toString override edildiği için düzenli çıktı verir
  print(ogrenciler);
}

class Ogrenci {
  String ad = "";
  int id = 1;
  bool aktifMi = false;

  // toString override → print edildiğinde nasıl görüneceğini belirler
  Ogrenci(this.ad, this.id, this.aktifMi);
  @override
  String toString() {
    return "ad:$ad, id:$id, aktif mi: $aktifMi\n";
  }
}
