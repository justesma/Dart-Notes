void main(List<String> args) {
  print("program basladi");
  try {
    //Eğer hata oluşmasaydı sonucu ekrana yazdırırdı
    int sayi = 100 ~/ int.parse("ESMA");
    print(sayi);
  } on UnsupportedError catch (e) {
    //Desteklenmeyen bir işlem hatası yakalanırsa çalışır
    print(e.message);
  } on FormatException catch (e) {
    //String bir değer sayı formatına çevrilemediğinde oluşan hata
    print(e.message);
    print(e);
    print("sayilardan biri tam sayi degil");
  } catch (e) {
    //Yukarıdaki hatalar dışında herhangi bir hata oluşursa çalışır
    print("Hata cikti");
  } finally {
    //Hata olsa da olmasa da her zaman çalışan blok
    print("Finally calisti");
  }
  print("Program bitti");
}
