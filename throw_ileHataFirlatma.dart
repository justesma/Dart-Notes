import 'dart:math';

void main(List<String> args) {
  try {
    var sonuc = kareKokunuHesapla(
      -11,
    ); // -11 negatif olduğu için hata fırlatılacak
    print(sonuc);
  } on FormatException catch (e) {
    //Özellikle FormatException türündeki hataları yakala
    print(e.message);
    print(e); //Hatanın tamamını (exception nesnesini) yazdırır
  } catch (e) {
    // Yukarıdakiler dışında kalan tüm hataları yakalar
    print("Belirlenemeyen hata");
  }
}

double kareKokunuHesapla(int sayi) {
  try {
    if (sayi < 0) {
      // Manuel olarak FormatException fırlatıyoruz
      throw FormatException("Paramatre negatif olamaz");
    } else {
      return sqrt(sayi);
    }
  } catch (e) {
    //Fonksiyon içinde oluşan tüm hatalar burada yakalanır
    print("Hata metot icinde yakalandi");
    //throw FormatException("parametre negatif olamaz222 ");//yeni bir hata fırlatır
    rethrow; //yakalanan aynı hatayı üst metoda geri gönderir
  }
}
