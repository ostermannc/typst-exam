// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [CoAP Sub-Layers],
  author: "Serge Ayer",
  [
    - Nommez les deux sous-couches du protocole CoAP.
    - Expliquez le rôle et le fonctionnement de chaque sous-couche.
    - Expliquez les éléments des messages CoAP utilisés par chaque sous-couche.
    - Expliquez les différences principales de ces fonctions de sous-couches par rapport à HTTP.
  ],
  solution: [
    CoAP est structuré en deux sous-couches:
    - Message layer: gère la qualité de service avec `Type` et `MID`.
    - Request/Response layer: gère la sémantique REST avec `Code`, `Token`, `Options` et `Payload`.

    Message layer:
    - `CON`: retransmis jusqu'à `ACK` ou timeout.
    - `ACK`: confirme un `CON` et réutilise le même `MID`.
    - `RST`: message reçu mais non traité.
    - `NON`: envoi sans acquittement.

    Request/Response layer:
    - Le champ `Code` identifie requêtes et réponses (`Code = Class * 32 + Detail`).
    - Requête: `Class = 0` (`GET`, `POST`, etc.).
    - Réponse: `Class = 2`, `4` ou `5` avec le détail associé.
    - Le `Token` associe chaque réponse à la requête correspondante.

    Par rapport à HTTP, la sous-couche message reprend une partie du rôle assuré par TCP, tandis que la sous-couche Request/Response encode les éléments REST de manière compacte.
  ],
)
