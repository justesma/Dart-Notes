import 'dart:math';

//private-> _ ile başlar(diger dosyalaradan erisim saglanamaz)
class uyeIslemleri {
  String _kullaniciAdi = " ";

  void set kullaniciAdiGuncelle(String ad) {
    //setter (deger atamak icin kullanilir) parametreli omali
    _kullaniciAdi = ad;
    //istersem burda gerekli kontrolleri yapabilirim
    //örneğin, kullanıcı adının uzunluğunu kontrol edebilirim
    //veya özel karakterler içerip içermediğini kontrol edebilirim
    //veya veritabanında zaten var mı diye kontrol edebilirim
  }

  String get kullaniciAdinigoster {
    //getter (deger okumak icin kullanilir) parametresiz olmalidir
    return "Kullanıcı Adı: $_kullaniciAdi "; //bu siniftan yani dosyadan erisilebilir
  }

  bool? uyeSil() {
    if (_uyeVarmi()) {
      //private method cagrildi
      print("üye var ve silindi");
      return true;
    } else {
      print("üye yok silinmedi");
      return false;
    }
  }

  bool _uyeVarmi() {
    //private method
    if (Random().nextBool()) {
      return true;
    } else {
      return false;
    }
  }
}
