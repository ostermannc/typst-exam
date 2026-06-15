// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Protocoles IP],
  author: "Serge Ayer",
  [
    - Citez trois protocoles IP utilisés dans le domaine IoT et expliquez les différences principales entre ces protocoles.
    - Donnez les avantages et les inconvénients de chacun d'entre eux.
    - Choisissez un cas d'utilisation et expliquez comment choisir le meilleur protocole pour ce cas d'utilisation. Expliquez pourquoi le protocole est un choix approprié.
  ],
  solution: [
    - HTTP: TCP/IP, standard et interop robuste, mais overhead important.
    - WebSocket: basé sur HTTP, canal bidirectionnel persistant.
    - MQTT: publisher/subscriber, léger, mais dépend de TCP/IP et d'un broker.
    - CoAP: basé sur UDP, très léger, adapté aux objets contraints.
    - gRPC: basé sur HTTP/2, performant et structuré, mais plus lourd.

    Le choix dépend du matériel (mémoire/CPU), de la topologie (request/response vs pub/sub), du serveur disponible et du volume/fréquence des données.
  ],
)
