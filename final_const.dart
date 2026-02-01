void main(List<String> args) {
  //final cost immutable

  var isimi = "Esma"; //// var → değeri sonradan değiştirilebilir(mutable)
  isimi = "Medeniyet";

  final okulIsmi = "ABC Koleji"; // // final → sadece 1 kere atanır (runtime)
  //okulIsmi = "XYZ Koleji"; // hata verir, final degistirilemez
  const pi = 3.14; //  // const → compile-time sabit
  //pi = 3.15; // hata verir, const degistirilemez

  final tarih = DateTime.now(); //Degeri runtime'da belirlenir
  //const tarih2 = DateTime.now(); // hata verir, const degerleri compile-time'da belirlenmelidir

  final liste1 = [1, 2];
  //liste1 = [];// hata verir, liste degistirilemez(bellekten dolayi)
  liste1.add(3); // liste degistirilemez ama icerigi degistirilebilir
  final liste2 = [1, 2];

  const liste3 = [1, 2, 3];
  //liste3.add(4,); // hata verir, const liste degistirilemez ve icerigi degistirilemez(hatali gözükmüyor ama derlemede hata verir)
  const liste4 = [1, 2, 3];

  if (liste1 == liste2) {
    //// Listelerde == adresler karşılaştırır
    print("Esitler");
  } else {
    print(
      "Esit degiller",
    ); // bellekteki adresleri farkli oldugu icin esit degiller
  }

  // const constructor ile oluşturulan nesneler bellekte tek bir adresi paylaşır
  final esma = const Ogrenci(165, "esma");
  final esma1 = const Ogrenci(165, "esma");
  if (esma == esma1) {
    print("Esitler");
  } else {
    print("Esit degiller");
  }
}

class Ogrenci {
  // final alanlar → değiştirilemez
  final int id;
  final String ad;
  // const constructor → compile-time nesne üretir
  const Ogrenci(this.id, this.ad);
}
//canonicalization
//Dart der ki: “Bu nesne zaten var, yenisini üretmiyorum”