// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Protocole MQTT],
  author: "Serge Ayer",
  [
    Expliquez à l'aide d'un diagramme comment deux clients se connectent à un broker MQTT, puis comment le client 1 souscrit au topic `a`, le client 2 publie une donnée sur ce topic, et comment le client 1 est notifié.
  ],
  solution: [
    Diagramme logique attendu:
    - Client 1 -> Broker: CONNECT, puis SUBSCRIBE sur topic `a`.
    - Broker -> Client 1: CONNACK puis SUBACK.
    - Client 2 -> Broker: CONNECT, puis PUBLISH sur topic `a`.
    - Broker -> Client 2: CONNACK (et PUBACK selon QoS).
    - Broker -> Client 1: message PUBLISH notifiant la mise à jour du topic `a`.

    #image("mqtt3_soluce.png", width: 85%)

    Le broker est l'élément central qui gère abonnements et routage des publications.
  ],
)
