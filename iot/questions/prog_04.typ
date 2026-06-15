// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Programmation en C],
  author: "Serge Ayer",
  [
    Implémentez une fonction `f(x)` qui retourne la moyenne entre la valeur de x et la valeur précédemment retournée par f. La première fois que nous appelons la fonction `f(x)`, elle retourne simplement l'argument x. L'exemple ci-dessous illustre le comportement souhaité:

    #sourcecode[```c
    int main() {
      double x;
      x = f(12); // x == 12 (premier appel)
      x = f(6);  // x == (12+6) / 2 == 9
      x = f(1);  // x == (9+1) / 2 == 5
      x = f(1);  // x == (5+1) / 2 == 3
    }
    ```]
  ],
  solution: [
    #sourcecode[```c
double f(double i) {
  static bool first_time = true;
  static double last_value = 0;

  if (first_time) {
    last_value = i;
    first_time = false;
  } else {
    last_value = (last_value + i) / 2;
  }

  return last_value;
}
```]
  ],
)
