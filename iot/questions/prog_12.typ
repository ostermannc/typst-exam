// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Programmation en C++],
  author: "Serge Ayer",
  [
    Implémentez une classe `MyClass` avec une méthode `f(x)` qui retourne le delta par rapport à la valeur `x` passée à l'appel précédent de `f()`.

    Lors du premier appel à `f(x)`, la méthode retourne simplement `x`.

    L'exemple ci-dessous illustre le comportement souhaité:
     #sourcecode[```cpp
    int main() {
      MyClass c;
      int x;
      x = c.f(12);  // x == 12 (premier appel)
      x = c.f(15);  // x == 3
      x = c.f(9);   // x ==-6
      x = c.f(9);   // x == 0
    }
```]
  ],
  solution: [
    #sourcecode[```cpp
class MyClass {
public:
  int f(int i) {
    int delta = i - last_value_;
    last_value_ = i;
    return delta;
  }

private:
  int last_value_ = 0;
};
```]
  ],
)
