void main(List<String> args) {
  normalUser nrmUser =
      normalUser(); //normalUser sinifindan nrmUser1 adinda nesne olusturduk
  nrmUser.Login(); //normalUser sinifindaki override edilmis login metodu cagirildi
  nrmUser.kayitOl();
  adminUser admUser = adminUser();
  admUser.Login();
}

class user {
  String mail = "";
  String password = "";
  void Login() {
    print("Kullanıcı giriş yaptı");
  }
}

class normalUser extends user {
  //user sinifindan miras alir extends ile
  void kayitOl() {
    print("Normal kullanıcı kayıt oldu");
  }

  @override //üst sınıftaki metodu gecersiz kılar
  void Login() {
    //normal user kendine göre login metodunu yeniden tanımladı
    // super.Login(); //üst sınıfın metodunu çağırır
    print(
      "Normal kullanıcı giriş yaptı",
    ); //bu login metodu cagrildginda calisacak olan yeni davranistir
  }
}

class adminUser extends user {
  @override
  void Login() {
    print("Admin kullanıcı giriş yaptı");
  }

  void KullaniciSayisiHesapla() {}
}
