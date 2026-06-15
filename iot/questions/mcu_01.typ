// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Les périphériques des micro-contrôleurs],
  author: "Serge Ayer",
  [
    - Décrivez trois techniques utilisées par les micro-contrôleurs pour dialoguer avec des périphériques (capteurs de température, accéléromètres, GPS, etc.).
    - Pour chaque technique, illustrez l'utilisation de plusieurs capteurs de température dans un même système.
  ],
  solution: [
    Techniques classiques citées:
    - I2C
    - SPI
    - UART

    Illustration multi-capteurs température:
    - I2C: plusieurs capteurs sur le même bus via adresses distinctes.
    - SPI: plusieurs capteurs sur MOSI/MISO/SCK communs avec une ligne CS par capteur.
    - UART: liaisons point-à-point multiples (ou multiplexage/bus adapté selon architecture).
  ],
)
