import 'generic_stack.dart';

void main(List<String> args) {
  /* Generic kullanılmadığı için aynı stack içine
    hem int hem String atılabiliyor.
    Bu type-safety (tip güvenliği) açısından KÖTÜ.*/

  /*GenericStack stack = GenericStack();
  stack.push(10);
  stack.push("Esma");
  stack.push("Selma");
  stack.push("Deniz");
  print("${stack.pop()} cikarildi"); */
  GenericStack<String> genericStack =
      GenericStack(); // GenericStack'i String tipi ile sınırlandırıyoruz
  genericStack.push("Elon");
  genericStack.push("Musk");
  genericStack.push("Esma");
  print(
    genericStack.pop(),
  ); //Stack LIFO mantığıyla çalışır → son giren ilk çıkar

  IntegerGenericStack integerGenericStack =
      IntegerGenericStack(); // Sadece int için yazılmış özel stack sınıfı
  integerGenericStack.push(33);
  integerGenericStack.push(34);
  integerGenericStack.push(35);
  print("${integerGenericStack.pop()} cikarildi");
}
