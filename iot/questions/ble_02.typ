// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Bluetooth],
  author: "Serge Ayer",
  [
    Les paquets d'advertising BLE peuvent posséder trois propriétés différentes.

    - Nommez et décrivez ces propriétés.
    - Choisissez un type de paquet d'advertising et décrivez ses propriétés.
    - Décrivez le concept de _scanning actif_ et de _scanning passif_.
  ],
  solution: [
    - Propriétés d'un paquet advertising BLE:
      - Connectable: l'appareil peut accepter une connexion.
      - Scannable: l'appareil peut répondre à une requête de scan (SCAN_REQ).
      - Directed: le paquet cible un appareil spécifique.

    - Types classiques:
      - ADV_IND: connectable, scannable, non directed.
      - ADV_DIRECT_IND: connectable, non scannable, directed.
      - ADV_NONCONN_IND: non connectable, non scannable, non directed.
      - ADV_SCAN_IND: non connectable, scannable, non directed.

    - Types scan:
      - Scanning actif: le scanner envoie SCAN_REQ pour obtenir des données supplémentaires (SCAN_RSP).
      - Scanning passif: le scanner écoute uniquement les paquets d'advertising.
  ],
)
