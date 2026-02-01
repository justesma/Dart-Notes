void main(List<String> args) {
  var sayilar = [12, 27, 30, 44];
  var isimler = ['Esma', 'Ali', 'Veli', 'Ayse'];

  // Map.fromIterable
  // Tek bir listeyi kullanarak Map oluşturur
  // Burada sayilar listesi üzerinden Map üretiyoruz
  // key  → listedeki eleman
  // value → o elemana karşılık gelen değer

  var myMap = Map<int, String>.fromIterable(
    sayilar,
    key: (sayi) => sayi,
    value: (sayi) => (sayi * sayi).toString(),
  );

  // Map.fromIterables
  // İki farklı listeyi eşleştirerek Map oluşturur
  // 1. liste → key
  // 2. liste → value
  var myMap2 = Map<int, String>.fromIterables(sayilar, isimler);
  print(myMap2);

  //putIfAbsent Eğer key yoksa ekler
  // Eğer key varsa HİÇBİR ŞEY yapmaz
  myMap.putIfAbsent(
    10,
    () => "70",
  ); //() => "70",value → fonksiyon olmak zorunda
  // Var olan bir key'in value'sunu günceller
  myMap.update(
    12,
    (value) => "453",
  ); //(value) => "453", // eski value alınır ama burada kullanılmıyor
  print(myMap);
  myMap.updateAll((key, value) => "Guncellendi");
  print(myMap);
}
