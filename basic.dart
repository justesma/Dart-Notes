// void main -> entry point kodlar burda baslayip calisir
void main() {
  //variables

  int age = 22;
  double height = 1.70;
  num weight = 63.5; // num hem int hem de double deger alabilir
  String name = "ESMA";
  bool isStudent = false;

  //Degisken Tanimlama

  var city = "Batman"; //Otomatik String algiladi
  dynamic mixed = "metin";
  mixed = 100; // dynamic ile farkli tipte degerler atanabilir

  //Sabitler

  final PI = 3.14; //Degeri sonradan degistirilemez
  final bugununTarihi = DateTime.now(); //Degeri runtime'da belirlenir
  const MAX_LIMIT = 1000; //Degeri compile-time'da belirlenir
  // const yarininTarihi = DateTime.now(); // Hata verir, cunku const degerleri compile-time'da belirlenmelidir
}
