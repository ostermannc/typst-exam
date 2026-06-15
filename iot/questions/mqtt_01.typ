// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [MQTT],
  author: "Serge Ayer",
  [
    - Décrivez le modèle publisher/subscriber utilisé par MQTT.
    - Décrivez le rôle des topics, illustrez avec un exemple et décrivez les bonnes pratiques.
    - Expliquez le concept de wildcard concernant les topics.
  ],
  solution: [
    - Le _publisher_ publie des messages vers un _broker_ qui les duplique et les envoie à tous les _subscribers_. C'est surtout utile si l'on veut plusieurs _subscribers_.
    - Les _topics_ permettent de filtrer les communications. Un subscriber ne reçoit que les messages qui l'intéressent. Les topics sont structurés hiérarchiquement.
    - Bonne pratique : utiliser des topics courts et uniquement composés de lettres simples. Par exemple, pour un système de chat : `room/<id>` ou `user/<id>`.
    - Un topic ne commence pas avec un slash.
    - Les _wildcards_ permettent à un subscriber de s'abonner à plusieurs topics, en fonction des wildcard.
    - Le wildcard `+` peut être utilisé sur un seul niveau, alors que le wildcard `#` peut être utilisé sur plusieurs niveaux. Les wildcards doivent occuper tout un niveau et `#` doit être utilisé comme dernier niveau.
  ],
)
