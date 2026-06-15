// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Programmation en C++],
  author: "Serge Ayer",
  [
    Implémentez une classe `MyClass` avec une méthode `f(x)` qui retourne la moyenne entre la valeur de `x` et la valeur précédemment retournée par `f`.

    Lors du premier appel à `f(x)`, la méthode retourne simplement `x`.

    L'exemple ci-dessous illustre le comportement souhaité:

    #sourcecode[```cpp
    int main() {
      MyClass c;
      double x;
      x = c.f(12); // x == 12 (premier appel)
      x = c.f(6);  // x == (12+6) / 2 == 9
      x = c.f(1);  // x == (9+1) / 2 == 5
      x = c.f(1);  // x == (5+1) / 2 == 3
    }
```]
  ],
  solution: [
    #sourcecode[```cpp
class MyClass {
public:
  double f(double i) {
    if (first_time_) {
      first_time_ = false;
      last_value_ = i;
    } else {
      last_value_ = (last_value_ + i) / 2.0;
    }
    return last_value_;
  }

private:
  bool first_time_ = true;
  double last_value_ = 0.0;
};
```]
  ],
)
