//Dart da fonksiyonlar degisken olabilir
void main(List<String> args) {
  //bu fonksoiyon bir degiskene atanmis yani adi yok
  Function fonksiyon = (int a, int b) {
    int toplam = a + b;
    print(toplam);
  };
  fonksiyon(5, 2);

  //Immediately Invoked Function Expression (IIFE)
  (int a, int b) {
    int toplam = a + b;
    print(toplam);
  }(7, 8);

  //klasik anonim fonksiyon(LAMBDA func)
  var f2 = (int sayi) {
    return sayi * 2;
  };

  var f3 = (int sayi) => sayi * 2; //FAT ARROW SYNTAX
  print(f2(5));
  var sayi = f3(10); // su sekilde de cagirabiliriz(fat`in uzun hali)
  print(sayi);
}

//normal fonksiyon
void topla(int a, int b) {
  int toplam = a + b;
  print(toplam);
}
