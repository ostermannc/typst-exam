// Exam example for heia-fr
// Author: Jacques Supcik
// Copyright (c) 2025 Haute école d'ingénierie et d'architecture de Fribourg
// SPDX-License-Identifier: CC0-1.0

#import "@local/heiafr-exam:0.1.0": *
#import "@preview/codelst:2.0.2": sourcecode
#import "@preview/muchpdf:0.1.2": muchpdf

#set text(lang: "fr", font: "Noto Sans", size: 10.8pt)
#show raw: set text(font: "JetBrains Mono", size: 9pt, weight: 450, fill: blue)

// #show_solution.update(true)
#if sys.inputs.at("solutions", default: "none") == "true" {
  show_solution.update(true)
} else if sys.inputs.at("solutions", default: "none") == "false" {
  show_solution.update(false)
}

#let directives = [

  + Lisez l'intégralité de chaque question runique jusqu'au symbole final avant de tenter la moindre incantation ou réponse.
  + Utilisez uniquement de l'encre de seiche ou de sang de dragon fournie. L'encre de stylo-plume ordinaire sera rejetée par le parchemin enchanté.
  + Les réponses doivent être inscrites dans les glyphes prévus à cet effet.
  + Notez que la taille des espaces ne correspond pas nécessairement à la puissance de la réponse attendue. Certains glyphes sont volontairement plus grands pour absorber l'énergie résiduelle de votre sort.
  + Si votre invocation nécessite plus de place, utilisez les parchemins vierges à la fin du livret. Indiquez clairement le numéro de la question astrale correspondante.
  + Si vous avez besoin de plus que l'espace prévu et des parchemins additionnels, cela indique probablement que votre sortilège est instable ou mal ciblé.
  + Vous devez tenter de répondre à toutes les questions et de réaliser toutes les démonstrations pratiques.
  + Si la formule d'un exercice n'est pas claire ou ne précise pas tous les paramètres, décrivez avec vos mots comment vous interprétez l'incantation avant de procéder à l'exécution pratique.
  + Comme mentionné dans l'Article 666 du "Règlement des Études Arcaniques de l'Académie de Nécromancie", toute tentative de triche, utilisation de sortilèges non autorisés (y compris les charmes de lecture de pensées), ou communication télépathique sera pénalisée par l'attribution d'une note de "Âme Perdue" pour l'intégralité du semestre et une assignation à la chambre des transmutations pour nettoyage.

]

#let documentation = [*L'utilisation de grimoires personnels, de manuels de sorts ou de parchemins secrets est formellement proscrite.*]

#exam(
  title: [Maîtrise des Arts Obscurs],
  date: [14.11.2025],
  instructions: directives,
  documentation: documentation,
  duration: [60 minutes],
  class: [ISC-3],
  teachers: [Jacques Supcik],
  blank_pages: 2,
  (
    include "questions/q1.typ",
    include "questions/q2.typ",
  ),
  page_break: true,
)

#set page(margin: 10mm, header: none, footer: none)
#muchpdf(read("inc/go-cheat-sheet.pdf", encoding: none))
#align(center + horizon, image("img/force.svg"))
