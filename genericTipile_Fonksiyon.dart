void main(List<String> args) {
  // ortalamaHesapla fonksiyonunu int tipinde çağırıyoruz
  // <int> → T artık int demek
  double ortalama = ortalamaHesapla<int>(4, 8);
  print(ortalama);
  // Aynı fonksiyon bu sefer double ile çalışıyor
  // <double> → T artık double demek
  double doubleOrtalama = ortalamaHesapla<double>(3.7, 7.6);
  print(doubleOrtalama);
}

// T → generic tip
// extends num → T SADECE num, int veya double olabilir
double ortalamaHesapla<T extends num>(T s1, T s2) {
  return (s1 + s2) / 2;
}
