// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Programmation en C++],
  author: "Serge Ayer",
  [
    En C++, quelle est l'utilité des qualifiers `const`, `volatile` et `static` ? Quelles sont les similitudes et différences des "qualifiers" `const` et `constexpr` pour les variables ?
  ],
  solution: [
    Qualifiers :
    
    - `const`: données jamais écrites par le programme, restées dans la flash (rom)
    - `volatile`: données peuvent être modifiées à l'extérieur du flux du programme (ISR, H register), plus d'optimisation du compilateur
    - `static`: (C function/method) données globales, mais le scope est limité à la fonction, (C++) données de classe: instanciées une seule fois pour toutes les classes (singleton)
    
    `const` vs `constexpr`:
    
    - Une erreur de compilation est générée si le code tente de modifier la valeur d'une variable `const` ou `constexpr`.
    - L'initialisation d'une variable `const` peut être retardée au moment de l'exécution alors qu'une variable `constexpr` est nécessairement initialisée au moment de la compilation

  ],
)
