void main(List<String> args) {
  veriTabani vt = oracleVeriTabani(); //istedigim veri tabanini kullanabilirim
  vt.userDelete();
  vt.userSave();
  dbTest(vt);
}

void dbTest(veriTabani veri) {
  veri.userDelete();
  veri.userSave();
  veri.veriTabaniKontrol();
}

abstract class veriTabani {
  //abstract, nesnesi olusturulmayan alt siniflara sablon cizen siniftir
  //tek basina anllamssiz oldugu icin soyutlanir
  void userSave(); //gövdesiz
  void userDelete();
  void veriTabaniKontrol();
}

//veriTabani soyut bunlarda somut siniflar
class sqlVeriTabani extends veriTabani {
  @override
  void userDelete() {
    print("SQL veri tabanından silindi");
  }

  @override
  void userSave() {
    print("SQL veri tabanına kaydedildi");
  }

  @override
  void veriTabaniKontrol() {
    print("SQL veri tabanı kontrol edildi");
  }
}

class oracleVeriTabani extends veriTabani {
  @override
  void userDelete() {
    print("Oracle veri tabanından silindi");
  }

  @override
  void userSave() {
    print("Oracle veri tabanına kaydedildi");
  }

  @override
  void veriTabaniKontrol() {
    print("Oracle veri tabanı kontrol edildi");
  }
}
