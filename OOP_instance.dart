void main(List<String> args) {
  //instance (nesne) olusturma

  Araba benimArabam = Araba();
  benimArabam.modelAdi = "Range Rover";
  benimArabam.modelYili = 2025;
  benimArabam.renk = "Beyaz";
  benimArabam.calisiyorMu = true;
  benimArabam.motorHacmi = 3.14;

  benimArabam.bilgileriGoster();

  var benimIkinciArabam = Araba();
  benimIkinciArabam.modelAdi = "Rolls Royce";
}

class Araba {
  String? modelAdi;
  int? modelYili;
  String? renk;
  final sahibiKim = "Esma";
  bool? calisiyorMu;
  num? motorHacmi;

  void bilgileriGoster() {
    print(
      "Arabamin özellikleri: Model Adi: $modelAdi, Model Yili: $modelYili, Rengi:$renk, Calisiyor mu: $calisiyorMu, Motor hacmi ne: $motorHacmi",
    );
  }
}
