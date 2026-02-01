void main(List<String> args) {
  Havlayabilenler messi = Kopek();
  Kosabilenler messi1 = Kopek();
  messi.havla();
  messi1.kos();

  Ucabilenler ucak = Ucak();
  Ucabilenler kus = Kus();
  List<Ucabilenler> ucabilenlerListesi = [];
  ucabilenlerListesi.add(ucak);
  ucabilenlerListesi.add(kus);
}

class Ucak implements Ucabilenler {
  @override
  void uc() {
    print("Uçak uçuyor");
  }
}

class Kus implements Ucabilenler {
  @override
  void uc() {
    print("Kuş uçuyor");
  }
}

abstract interface class Ucabilenler {
  //ayri dosyada da kullanilabilir
  void uc();
}

abstract interface class Kosabilenler {
  void kos();
}

abstract interface class Havlayabilenler {
  void havla();
}

abstract class Hayvan {}

class Kopek extends Hayvan implements Kosabilenler, Havlayabilenler {
  @override
  void havla() {
    print("Hav hav");
  }

  @override
  void kos() {
    print("Köpek koşuyor");
  }
}
