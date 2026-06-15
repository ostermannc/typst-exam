// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Technologies de communication],
  author: "Serge Ayer",
  [
    - Citez trois technologies de communication sans fil.
    - Classez-les en fonction de leur portée.
    - Classez-les en fonction de leur débit.
    - De manière générale, si une technologie augmente la portée, quel est l'effet sur le débit (à puissance radio identique) ?
    - Quelles sont les deux topologies les plus utilisées dans les réseaux sans fil ?
  ],
  solution: [
    Classement typique (ordre indicatif):
    - Portée: BLE < Bluetooth < Wi-Fi < BLE Long Range < LoRa / LTE-M / NB-IoT.
    - Débit: LoRa < BLE < Bluetooth < Wi-Fi.

    Relation générale:
    - À puissance radio comparable, augmenter la portée tend à réduire le débit.

    Topologies fréquentes:
    - Étoile
    - Maille
  ],
)
