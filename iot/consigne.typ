// SPDX-FileCopyrightText: 2026 Christophe Ostermann
// SPDX-License-Identifier: MIT

#set page(margin: (x: 22mm, top: 20mm, bottom: 20mm), numbering: "i")
#set text(font: "Noto Sans", lang: "fr")
#set par(justify: true)

#let students = toml("students.toml").students

#let parse-time(value) = {
	let parts = value.split(":")
	(
		hours: int(parts.at(0)),
		minutes: int(parts.at(1)),
	)
}

#let pad2(n) = if n < 10 { "0" + str(n) } else { str(n) }

#let format-time(hours, minutes) = {
	let h = calc.rem-euclid(hours, 24)
	pad2(h) + ":" + pad2(minutes)
}

#let add-minutes(value, delta) = {
	let t = parse-time(value)
	let total = t.hours * 60 + t.minutes + delta
	let h = calc.floor(total / 60)
	let m = calc.rem-euclid(total, 60)
	format-time(h, m)
}

#let to-minutes(value) = {
	let t = parse-time(value)
	t.hours * 60 + t.minutes
}

#let schedule-rows(students) = {
	let rows = ()
	for (idx, s) in students.enumerate() {
		let exit-time = add-minutes(s.exam_time, 15)
		rows.push((
			name: s.name,
			preparation: s.arrival_time,
			passage: s.exam_time,
			sortie: exit-time,
			enveloppe: str(s.enveloppe),
			pause: false,
		))

		if idx < students.len() - 1 {
			let next-arrival = students.at(idx + 1).arrival_time
			if to-minutes(next-arrival) > to-minutes(exit-time) {
				rows.push((
					name: [*Pause*],
					preparation: exit-time,
					passage: "",
					sortie: next-arrival,
					enveloppe: "",
					pause: true,
				))
			}
		}
	}
	rows
}

#let rows = schedule-rows(students)

#align(center, image(width: 110mm, "img/logo_heiafr_color.svg"))
#v(3mm)
#align(center, text(size: 17pt, weight: "bold", [Cours: Internet des Objets]))
#v(2mm)
#align(center, text(size: 16pt, weight: "bold", [Consignes et Modalités de l'examen oral]))
#v(2mm)
#align(center, text(size: 16pt, weight: "bold", [Mardi 30 Juin 2026, Salle C30-22]))
#v(1.5mm)
#align(center, [Semestre de printemps 2026])
#v(1.5mm)
#align(center, [Christophe Ostermann])

#v(10mm)

= Consignes pour l'examen

- L'étudiant est tenu de se présenter à l'horaire indiqué pour la préparation surveillée de l'examen oral et pour l'examen oral.
- Il est possible qu'il y ait un retard dans le processus. L'étudiant est néanmoins tenu de venir à l'heure attendue et d'attendre qu'il/elle soit appelé(e) si la porte de la salle d'examen est encore fermée.
- L'étudiant recevra à son arrivée des questions qu'il pourra préparer dans la salle sous la surveillance des professeurs présents. L'utilisation du résumé de deux feuilles A4 recto/verso préparé pour les contrôles continus est autorisée, mais uniquement durant cette phase de préparation.
- Comme ces résumés ne peuvent pas être utilisés pendant le test oral, ils devront être remis aux professeurs au début de l'examen. Pendant l'examen, seule la feuille de réponses aux questions posées est autorisée.
- Le test oral aura lieu en salle C30-22, en présence des deux professeurs Christophe Ostermann et Serge Ayer.
- L'étudiant est tenu de répondre à toute question posée par les professeurs présents et liée à la matière enseignée, même si la question ne figure pas dans la liste des questions (non exhaustive) donnée au départ.
- La préparation et le test oral durent 15 minutes chacun pour chaque étudiant, hors exception accordée par la direction académique.

#pagebreak()

= Ordre de passage

#v(3mm)

#set table(stroke: (x: 0.4pt, y: 0.4pt), inset: 5pt)

#table(
	columns: (3.2fr, 1.35fr, 1.45fr, 1.35fr, 1.0fr),
	fill: (x, y) => if y == 0 { luma(235) },

	[*Nom de l'élève*],
	[*Préparation*],
	[*Heure de passage*],
	[*Heure de sortie*],
	[*Enveloppe*],

	..rows.map(r => (
		if r.pause { [#r.name] } else { [#r.name] },
		[#r.preparation],
		[#r.passage],
		[#r.sortie],
		[#r.enveloppe],
	)).flatten(),
)
