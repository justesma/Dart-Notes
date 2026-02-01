//Fonksiyonlar Dart’ta birer nesnedir.
//İstersen parametre ver, istersen döndür, istersen sakla
void main(List<String> args) {
  //Yuksek dereceli fonksiyonlar (Higher Order Functions)
  List<int> sayilar = <int>[1, 2, 3];
  sayilar.forEach((int sayi) {
    //forEach + anonim fonksiyon
    print(sayi);
  });

  sayilar.forEach(
    callback,
  ); //Burada fonksiyonu çağırmıyoruz Sadece referansını veriyoruz
  yazdir("Esma");
  kendiForEachYapim(sayilar, (sayi) {
    //Listeyi ve callback fonksiyonu gönderiyoruz
    print(sayi);
  });
}

void yazdir(String isim) {
  print(isim);
}

void callback(int deger) {
  //forEach tarafından çağrılacak callback
  print("deger: $deger");
}

/* void kendiForEachYapim(List liste) {
  for (int i = 0; i < liste.length; i++) {
    print("Kendi for each yapim: ${liste[i]}");
  }
} */

void kendiForEachYapim(List liste, Function callback) {
  for (int i = 0; i < liste.length; i++) {
    callback(liste[i]); //Her elemanı callback fonksiyonuna gönderiyoruz
  }
}
