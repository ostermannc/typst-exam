// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Programmation en C++],
  author: "Serge Ayer",
  [
    Soit la classe `String` ci-dessous :

    #sourcecode[```cpp
class String {
public:
  String() {}
  String(const char* szArray) {
    len_ = strlen(szArray);
    szArray_ = new char[len_ + 1]{0};
    strncpy(szArray_, szArray, len_);
  }
  String(int size) {
    len_ = size;
    szArray_ = new char[len_ + 1];
  }
  operator char*() const {
    return szArray_;
  }
  uint32_t length() const {
    return len_;
  }

private:
  char* szArray_ = nullptr;
  size_t len_ = 0;
};
```]

    Ainsi que le main() suivant :

    #sourcecode[```cpp
int main() {
  String* s1 = new String("s1");
  printf("s1: %s\n", (const char*)(*s1));
  String s2 = "s2";
  printf("s2: %s\n", (const char*)(s2));
  String s3 = 10;
  printf("s3: %d\n", s3.length());
  String s4 = '2';
  printf("s4: %d\n", s4.length());
  return 0;
}
```]

    - Décrivez le comportement du programme.
    - Le comportement pour créer `s3` et `s4` est-il celui attendu ? Si non, que faudrait-il faire pour corriger ce problème ou éviter que ce programme ne compile sans erreur ?
    - Une fois la classe `String` modifiée, comment doit-on modifier le programme `main()` et quel est le résultat du programme modifié ?
  ],
  solution: [
    + Le programme affiche :

    #sourcecode[```text
s1: s1
s2: s2
s3: 10
s4: 50
```]

    + Il faut déclarer le constructeur qui prend un `int` en paramètre avec `explicit`. Il faut aussi créer un constructeur qui prend un `char` en paramètre.

    + Extrait de correction :

    #sourcecode[```cpp
class String {
public:
  explicit String(int size) {
    szArray_ = new char[size];
  }
  explicit String(char c) {
    len_ = 1;
    szArray_ = new char[len_ + 1];
    szArray_[0] = c;
  }
};
```]

    + Dans ce cas, pour compiler, le programme doit être réécrit ainsi :

    #sourcecode[```cpp
int main() {
  // create a string by calling explicitly the constructor
  String* s1 = new String("s1");
  printf("s1: %s\n", *s1);
  String s2 = "s2";
  printf("s2: %s\n", s2);
  String s3(10);
  printf("s3: %d\n", s3.length());
  String s4('2');
  printf("s4: %d\n", s4.length());
  return 0;
}
```]

#sourcecode[```text
s1: s1
s2: s2
s3: 10
s4: 1
```]
  ],
)
