void main() {
  //LISTELER

  List<String> meyveler = ["Elma", "Muz", "Cilek"];

  meyveler.add("Portakal");
  meyveler.insert(0, "Karpuz");
  meyveler.first;
  meyveler.last;
  meyveler.length;

  var dynamicList = [1, "iki", 3.0, true];

  dynamicList.remove(1); //degere göre silme
  dynamicList.removeAt(2); //indekse göre silme
  dynamicList.removeLast(); //son elemani silme
  dynamicList.clear(); //tum elemanlari silme
  dynamicList.isEmpty; //tanimli mi kontrolu
  dynamicList.isNotEmpty; //tanimli mi kontrolu
  dynamicList[0] = 100; //indekse gore deger atama
  dynamicList.contains(5); //iceriyor mu kontrolu
  dynamicList.indexOf("iki"); //indeks bulma

  var sayilar = [1, 5, 2, 9, 3, 10, 4];

  var ciftler =
      sayilar
          .where((x) => x % 2 == 0)
          .toList(); //filtreleme(ciftleri getirecek ekrana)
  sayilar.sort(); //kücükten büyüge siralar
  sayilar.reversed; //ters cevirir
  var yeni =
      sayilar
          .map((x) => x * 2)
          .toList(); //her elemani 2 ile carpip yeni liste olusturur

  //SET(Kümeler)

  Set<int> sayiKumesi = {1, 2, 3, 4, 5, 5, 4};
  sayiKumesi.add(5); //var olan elemani eklemez
  sayiKumesi.add(6); // yeni eleman ekler
  //eleman kontrölü
  bool varMi = sayiKumesi.contains(3); //true

  //HARITALAR(Map)

  Map<String, String> ulkeBaskentleri = {
    "Turkiye": "Ankara",
    "Fransa": "Paris",
    "Almanya": "Berlin",
  };

  //Eleman Ekleme
  ulkeBaskentleri["italya"] = "Roma";
  ulkeBaskentleri.addAll({"ispanya": "Madrid", "Portekiz": "Lizbon"});
  //Degere key ile erisme
  String fransaBaskenti = ulkeBaskentleri["Paris"]!;
  //Deger Gunceleme
  ulkeBaskentleri["Turkiye"] = "istanbul";
  print("Güncellenmis Türkiye Baskenti:${ulkeBaskentleri["Turkiye"]}");

  //KOSULLU IFADELER

  int not = 75;

  if (not >= 90) {
    print("Notunuz AA");
  } else if (not >= 70) {
    print("Notunuz BB");
  } else {
    print("Basarisiz");
  }

  //Switch-case

  String havaDurumu = "Günesli";
  switch (havaDurumu) {
    case "yagmurlu":
      print("Semsiyeni almayi unutma");
      break; //break ile case sonlandirilir
    case "gunesli":
    case "bulutlu":
      print("Disari cikabilirsin");
      break;
    default:
      print("Hava durumunu kontrol et");
  }

  //DONGULER

  for (int i = 0; i < 3; i++) {
    print("sayilar:$i"); //Standart for döngüsü
  }

  List<String> sehirler = ["istanbul", "ankara", "Batman"];
  for (var sehir in sehirler) {
    print("gezilen Sehir:$sehir"); //for-in döngüsü
  }

  int sayac = 0;
  while (sayac < 3) {
    print("while sayaci:$sayac"); //while döngüsü
    sayac++;
  }

  int x = 0;
  do {
    print("do-while x degeri:$x"); //do-while döngüsü
    x++;
  } while (x < 0); //kosul false olsa bile en az bir kez calisir (x=0 gibi)

  //FONKSIYONLAR(METOTLAR)

  int topla(int a, int b) {
    return a + b; //geriye int tipinde deger döndüren fonksiyon
  }

  void selamlama(String ad) {
    print("Merhaba $ad"); //geriye deger döndürmeyen fonksiyon
  }

  void main() {
    int sonuc = topla(10, 5);
    print("toplam:$sonuc");
    selamlama("ESMA");

    //Tek ifadeli fonksiyonlar(lisa notasyon)
    int cikar(int a, int b) => a - b;
    print("fark:${cikar(20, 8)}");
  }
}
