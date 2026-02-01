void main(List<String> args) {
  //list<String> args komutu kullanici girisi sağlar
  Ogrenci esma = Ogrenci(165, "Bilgisayar Mühendisligi", true);
  print(
    "Esmanin Bilgileri : ogrenci no: ${esma.no},bölüm: ${esma.bolum}, mezun mu: ${esma.mezunMu}",
  );
  Ogrenci deniz = Ogrenci.bolumsuz("okumuyor");
  deniz.bilgileriGoster();
  var ali = Ogrenci.mezunsuz(false); //istersek "var" da kullanabiliriz
  ali.bilgileriGoster();
  var esmaralda = Ogrenci.factoryConstructor(11, "Yapper", false);
  esmaralda.bilgileriGoster();
}

class Ogrenci {
  //Sinifin özellikleri
  int? no;
  String? bolum;
  bool? mezunMu;

  // construcktor
  //this anahtar kelimesi ile özelliklere değer ataması yaparız
  Ogrenci(int no, String bolum, bool mezunMu) {
    this.no = no;
    this.bolum = bolum;
    this.mezunMu = mezunMu;

    //Ya da yeni isimlendirme yapabiliriz -> this.no = ogrNo;
    /* 
  Ogrenci(int ogrno, String ogrbolum, bool ogrmezunMu) {
    this.no = ogrno;
    this.bolum = ogrbolum;
    this.mezunMu = ogrmezunMu;
  } */
  }

  // factory constructor
  factory Ogrenci.factoryConstructor(int? no, String? bolum, bool? mezunMu) {
    if (bolum == null) {
      return Ogrenci.bolumsuz(bolum);
    }
    if (mezunMu == null) {
      return Ogrenci.mezunsuz(mezunMu);
    }
    if (no == null) {
      return Ogrenci.factoryConstructor(no, bolum, mezunMu);
    }
    return Ogrenci(0, "Bilinmiyor", false);

    // belirli koşullara göre farklı constructor'lar çağırmak için kullanılır
    // genellikle null kontrolü veya özel durumlar için kullanılır
    // factory constructor bir nesne döndürür
    // örneğin, eğer bolum null ise bolumsuz constructor'ını çağırır
  }

  // NAMED constructor(isimlendirilmiş)
  Ogrenci.bolumsuz(this.bolum) {
    // Diğer özelliklere varsayılan değer ataması yapabiliriz
    this.no = 123;
    this.mezunMu = true;
  }
  Ogrenci.mezunsuz(this.mezunMu) {
    this.no = 456;
    this.bolum = "Makine Mühendisligi"; // varsayılan değer ataması
  }
  void bilgileriGoster() {
    print("Öğrenci Bilgileri: No: $no, Bölüm: $bolum, Mezun mu: $mezunMu");
  }

  //Shorthand constructor(kısa yol)
  /* Ogrenci(this.no, this.bolum, this.mezunMu); */
}
