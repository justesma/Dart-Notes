void main(List<String> args) {
  //Matematik sinifindan nesne olusturduk
  // Constructor çalışır ve birinciSayi=30, ikinciSayi=20 olur
  Matematik m1 = Matematik(30, 20);
  Matematik m2 = Matematik(50, 10);

  m1.topla(); // m1 nesnesine ait topla metodu çağrılır, Instance method → nesneye aittir
  m1.cikar();
  m2.topla();
  m2.cikar();

  // Static method çağrılır
  // Nesneye ihtiyaç yoktur, sınıf adıyla çağrılır
  Matematik.test();

  // Static değişken olan PI değeri okunur
  // Sınıfa aittir, tüm nesneler için ortaktır
  print(Matematik.PI);

  // Static sayaç ekrana yazdırılır
  print("Toplam Islem Sayisi: ${Matematik.toplamIslemSayisi}");
}

class Matematik {
  int birinciSayi = 0;
  int ikinciSayi = 0;
  // Static sayaç
  // Tüm Matematik nesneleri tarafından ortak kullanılır
  static int toplamIslemSayisi = 0;

  static double PI = 3.14; //static degiskenler sinifa ait olur, nesneye degil

  // Static method
  // Nesneye ait değişkenlere erişemez
  static void test() {
    print("Matematik sinifindasiniz ve bu bir statik method'dur.");
  }

  // Constructor
  // Nesne oluşturulurken çalışır
  // Dışarıdan gelen değerleri nesne değişkenlerine atar
  Matematik(this.birinciSayi, this.ikinciSayi);

  // Instance method
  // Nesneye aittir
  // Nesnenin kendi sayılarıyla işlem yapar
  void topla() {
    // Static sayaç artırılır
    // Hangi nesne çağırırsa çağırsın, aynı sayaç artar
    toplamIslemSayisi++;
    print("iki sayinin toplami: ${birinciSayi + ikinciSayi}");
  }

  void cikar() {
    toplamIslemSayisi++;
    print("iki sayinin farki: ${birinciSayi - ikinciSayi}");
  }
}
//Nesne işlemi yapar, static sınıf genelini temsil eder.