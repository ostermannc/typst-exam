// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "inc.typ": question

#question(
  title: [Traitement des interruptions],
  author: "Serge Ayer",
  [
    - Décrivez le concept d'interruptions.
    - Expliquez comment on peut traiter ces interruptions avec MbedOS.
    - Citez les contraintes que vous avez lorsque vous écrivez une routine de traitement d'interruption et expliquez les bonnes pratiques.
  ],
  solution: [
    - Une interruption est un évènement asynchrone déclenché par un composant (GPIO, timer, UART, etc.) ou par certaines exceptions/instructions.
    - Avec Mbed OS, le traitement se fait via callbacks/handlers associés à la source d'interruption.
    - Contraintes ISR:
      - Routine très courte.
      - Pas de blocage (pas de mutex bloquant, pas d'attente longue).
      - Éviter traitements lourds et allocations coûteuses.
    - Bonne pratique: déléguer le travail non critique à un contexte thread (par exemple EventQueue).
  ],
)
