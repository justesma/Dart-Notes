String durumBelirle(int puan) {
  if (puan >= 80) {
    print("Cok basarili");
  } else if (puan >= 50) {
    print("Basarili");
  } else {
    print("Basarisiz");
  }

  return "Durum belirlendi";
}

void main() {
  int id = 1001;
  String username = "coder42";
  final kayitTarihi = DateTime.now();
  double bakiye = 45.50;
  print(
    "Kullanici ID:$id, KUllanici Adi:$username,Kayit Tarihi:$kayitTarihi, Bakiye:$bakiye",
  );

  var favoriRenkler = ["Mavi", "Kirmizi", "Sari", "Beyaz"];
  for (var renk in favoriRenkler) {
    print("Favori Renklerimden biri:$renk");
  }
  Map<String, String> urunFiyatlari = {
    "kalem": "50 TL",
    "Defter": "100 TL",
    "Silgi": "20 TL",
  };
  if (favoriRenkler.contains("yesil")) {
    print("Yesil rengi var");
  } else {
    print("Yesil rengi yok");
  }

  String durum = durumBelirle(85);
}
