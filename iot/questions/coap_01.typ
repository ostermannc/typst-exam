// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Protocole CoAP],
  author: "Serge Ayer",
  [
    Expliquez à l'aide d'un diagramme un échange de messages entre un client CoAP et un serveur CoAP. Dans cet échange de messages, le client effectue une requête GET (message CON) et le serveur confirme d'abord la réception du message puis envoie une réponse à la requête GET. Vous devez inclure dans chaque message le code (méthode ou code de réponse), le MID et le token.
  ],
  solution: [
    #image("coap1_soluce.png", width: 85%)
  ],
)
