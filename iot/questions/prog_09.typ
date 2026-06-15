// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question
#import "@preview/codelst:2.0.2": sourcecode

#question(
  title: [Unité de temps],
  author: "Serge Ayer",
  [
    En C++, les versions récentes permettent de déclarer des valeurs temporelles typées (par exemple `ms`, `s`).

    - Décrivez le concept utilisé pour déclarer une variable représentant des millisecondes.
    - Mentionnez les avantages par rapport à des types primitifs comme `uint32_t`.
    - Initialisez la variable avec la valeur littérale `500 ms` et expliquez le mécanisme C++ utilisé.
  ],
  solution: [
    - `std::chrono::duration` permet de manipuler des durées typées (ex: `std::chrono::milliseconds`).
    - Le type est paramétré par une représentation et un ratio (par exemple `std::milli`).
    - Exemple de déclaration explicite: `std::chrono::milliseconds myDuration = 500ms;`.
    - Avantage: sécurité de type, conversions explicites, réduction des erreurs d'unités (on évite de mélanger des unités incompatibles).
    - Initialisation littérale:

    #sourcecode[```cpp
    using namespace std::chrono_literals;
    auto d = 500ms;
```]

    Le suffixe (`ms`, `s`, etc.) est géré par des user-defined literals C++ (surcharge d'opérateurs).
    exemple: 
    #sourcecode[```cpp
constexpr std::chrono::milliseconds operator ””ms(unsigned long long ms){
  return std::chrono::milliseconds(ms);
}
```]
  ],
)
