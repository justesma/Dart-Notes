/* class GenericStack {
  List _listem = [];
  push(yeniEleman) {
    _listem.add(yeniEleman);
  }

  pop() {
    return _listem.removeLast();
  }
}
 */
class GenericStack<T> {
  //Bu sınıf HER TÜR ile çalışabilir
  List<T> _listem = []; //T tipinde elemanlar tutan liste
  void push(T yeniEleman) {
    _listem.add(yeniEleman);
  }

  T pop() {
    return _listem.removeLast();
  }
}

class IntegerGenericStack {
  // Parametre tipi yazılmamış ama
  // liste int olduğu için Dart otomatik kısıtlar
  List<int> _listem = [];
  void push(yeniEleman) {
    _listem.add(yeniEleman);
  }

  int pop() {
    return _listem.removeLast();
  }
}
