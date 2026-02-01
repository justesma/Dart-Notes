void main(List<String> args) {
  try {
    Ogrenci esma = Ogrenci(
      -22,
    ); // -22 negatif olduğu için constructor içinde hata fırlatılacak
    print(esma.yas);
  } catch (e) {
    print(e); // Burada YasException'ın toString metodu çalışır
  }
}

class YasException implements Exception {
  //Kendi tanımladığımız özel Exception sınıfı
  String mesaj;
  YasException({
    this.mesaj = "Age Exception oldu",
  }); //Constructor; Mesaj verilmezse varsayılan değer atanır
  @override // Exception ekrana yazdırıldığında çalışan metot
  String toString() {
    return "Yas exception to string calisti";
  }
}

class Ogrenci {
  int yas = 0;
  Ogrenci(int yas) {
    if (yas < 0) {
      throw YasException(
        mesaj: "kendi mesajim YasException",
      ); // Kendi yazdığımız YasException fırlatılır
      //throw FormatException("Yas degeri negatif olamaz"); // Alternatif olarak hazır FormatException da fırlatılabilirdi
      //print("Yas degeri negatif olamaz");
    } else {
      this.yas = yas;
    }
  }
}
