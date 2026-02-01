import 'OOP_Inheritance(Kalitim).dart';

//Polimorfizm: bir nesnenin farkli formlarda olabilmesi demektir
//baska bir dosyada tanimlanan siniflarin farkli sekillerde kullanilmasi
//ek bilgi; en üst sinif aslinda object sinifidir, tum siniflar object sinifindan turetilir
void main(List<String> args) {
  user user1 = user();
  normalUser user2 = normalUser();
  adminUser user3 = adminUser();

  user user4 = normalUser(); //up casting
  user user5 = adminUser();

  List<user> TumUserlar = [];
  TumUserlar.add(user1);
  TumUserlar.add(user2);
  TumUserlar.add(user3);
  TumUserlar.add(user4);
  TumUserlar.add(user5);

  userGiris(user1);
  userGiris(user2);
  userGiris(user3);
}

void userGiris(user User) {
  User.Login();
  if (User is normalUser) {
    //is operatörü tür kontrolü yapar
    User.kayitOl();
  }
  if (User is adminUser) {
    User.KullaniciSayisiHesapla();
  }
}
