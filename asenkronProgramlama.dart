import 'dart:io';

//future,then,catch,when
void main(List<String> args) {
  // Program başlar
  print("Anne cocugu ekmek almaya yollar");

  // ekmekAlmayaGit() bir Future döndürür
  // Bu yüzden then / catchError / whenComplete bağlayabiliyoruz
  ekmekAlmayaGit()
      // Future BAŞARILI şekilde biterse burası çalışır
      .then((_) {
        print("Anne: Ekmek alindi diye sevindi");
      })
      // Future hata verirse (exception fırlatılırsa) burası çalışır
      .catchError((hata) {
        print("Anne sinirlendi: $hata");
      })
      // Future nasıl biterse bitsin (başarılı ya da hatalı)
      // EN SON burası mutlaka çalışır
      .whenComplete(() {
        print("Anne beklemeyi birakti (is bitti)");
      });

  // Ana program akışı ASENKRON işlemi BEKLEMEDEN devam eder
  print("Anne peynir, zeytin falan hazirlar");
  print("Kahvalti sofrasi hazir");
}

// Bu fonksiyon ASENKRON bir iş yapar ve Future<void> döndürür
Future<void> ekmekAlmayaGit() {
  // Fonksiyon çağrılır çağrılmaz çalışır
  print("Cocuk ekmek icin evden cikar");

  // Future = "ileride tamamlanacak bir iş"
  // Future.delayed:
  // → 5 saniyelik asenkron gecikme oluşturur
  // → Programı durdurmaz (non-blocking)
  return Future.delayed(Duration(seconds: 5), () {
    // 5 saniye SONRA bu kod çalışır
    print("Cocuk ekmekle eve girdi");

    // Eğer aşağıdaki satır açılırsa:
    // Future HATA ile biter ve then çalışmaz
    // catchError çalışır
    // throw Exception("Market kapali!");
  });
}
