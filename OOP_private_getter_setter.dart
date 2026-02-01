import 'uyelik_islemleri(privSetGet).dart';

void main(List<String> args) {
  uyeIslemleri islemler = uyeIslemleri();
  if (islemler.uyeSil() == true) {
    print("Silindi");
  } else {
    print("Silinmedi");
  }
  islemler.kullaniciAdiGuncelle =
      "Esma"; //paramatreli olmasina ragmen deger atadik parantez kullanmadik(string Esma)gibi
  print(
    islemler.kullaniciAdinigoster,
  ); //getter bir metod olmasina ragmen parantez kullanmadik cagirirken
  islemler.kullaniciAdiGuncelle = "ESMARALDA";
  print(islemler.kullaniciAdinigoster);
}
