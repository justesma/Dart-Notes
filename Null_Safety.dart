//Nullable, non-nullable, assertions operators !
int? nullOlabilirAmaDegil = 5;
void main(List<String> args) {
  int? a; //nullable
  a = null;
  a = 2; //non-nullable
  a = null;
  print(a); //print(a + 2); //print(a + 2); //hata verir çünkü a null olabilir

  List<int?> Liste = [1, 2, null, 4]; //liste elemanları nullable olabilir
  print(Liste);
  List<String>? isimler = ["e"];
  print(isimler);

  //Nullable olan bir degeri non-nullable bir degiskene atayamazsin

  int b = nullOlabilirAmaDegil!; // ! işareti ile eminim null değil diyorsun
  print(b + 2);
  List<int?> nullDegerdeOlanListe = [1, 2, null];
  int c = nullDegerdeOlanListe.first!;
  print(c);

  int? d =
      nullDondurebilenAmaDondurmeyecekFonk()!
          .abs(); // abs() → mutlak degerini alır
  print(d);

  var toplam = ucSayiyiTopla(sayi1: 10, sayi2: 20, sayi3: 30);
  print(toplam);
  var toplam2 = ucSayiyiTopla(sayi2: 15, sayi1: 25, sayi3: 35);
  print(toplam2);

  //TYPE PROMOTION
  String? mesaj;
  if (DateTime.now().hour < 12) {
    mesaj = "Günaydin";
  } else {
    mesaj = "Iyi günler"; //mesaja deger atadik bu yuzden length hata vermez
  }
  print(mesaj.length);

  int karakterSayisiNull(String? metin) {
    if (metin == null) {
      return 0;
    }
    return metin.length;
  }

  //LATE ornegi
  Ogrenci esma = Ogrenci();
  esma.setIsim("Esma");
  print(esma.isim);

  //??
  int? e = null;
  print(e ?? 10);
  //?.
  List<String?> Meyve = ["deniz", null, "elma"];
  print(Meyve.first?.length);
  print(Meyve.first?.length ?? 2); //bu sekilde ikisini yazabiliriz
}

int? nullDondurebilenAmaDondurmeyecekFonk() {
  return -5;
}

/* int ucSayiyiTopla({int sayi1 = 0, int sayi2 = 0, int sayi3 = 0}) {//named parameters
  return sayi1 + sayi2 + sayi3;
} */

//REQUIRED
int ucSayiyiTopla({
  required int sayi1,
  required int sayi2,
  required int sayi3,
}) {
  // required-> Kesinlikle kullanici bunu kullancak demek
  return sayi1 + sayi2 + sayi3;
}

//LATE
class Ogrenci {
  late String isim;
  void setIsim(String i) {
    this.isim = i;
  }
}
