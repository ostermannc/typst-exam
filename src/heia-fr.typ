// Exam template for heia-fr
// Author: Jacques Supcik
// Copyright (c) 2025 Haute école d'ingénierie et d'architecture de Fribourg
// SPDX-License-Identifier: CC0-1.0


#let question_no = counter("question_no")
#let show_solution = state("show_solution", false)
#let grade_table = state("grade_table", (sum: 0, q: ()))
#let labels = state("labels", (question: [Question], part: [Part], instructions: [Instructions], grades: [Barème]))

#let heia_blue = rgb("#007CB7")
#let heia_grey = rgb("#ACA39A")

// Fills the given area with a grid of squares
#let fillgrid(square_size: 4mm, stroke: 0.15mm + heia_blue.lighten(75%)) = {
  layout(size => {
    let columns = int(size.width / square_size)
    let rows = int(size.height / square_size)
    set line(
      stroke: stroke,
    )
    let c = 0
    while (c <= columns) {
      place(line(start: (c * square_size, 0mm), end: (c * square_size, rows * square_size)))
      c = c + 1
    }
    let r = 0
    while (r <= rows) {
      place(line(start: (0mm, r * square_size), end: (columns * square_size, r * square_size)))
      r = r + 1
    }
  })
}

// Insert the content if solutions are shown, otherwise the filler
#let if-solution-box(content, filler: block(height: 1fr, fillgrid())) = context {
  let show_sol = show_solution.get()
  if show_sol {
    parbreak()
    box(inset: 1em, width: 100%, stroke: olive, fill: olive.lighten(80%), text(content))
    parbreak()
  } else {
    filler
  }
}

#let if-solution(content, otherwise: none) = context {
  let show_sol = show_solution.get()
  if show_sol {
    content
  } else if otherwise != none {
    otherwise
  }
}

#let if-not-solution(content, otherwise: none) = context {
  let show_sol = show_solution.get()
  if not show_sol {
    content
  } else if otherwise != none {
    otherwise
  }
}

#let choice(correct: false, content) = context {
  let show_sol = show_solution.get()
  let cor = correct and show_sol
  grid(
    columns: (3em, auto),
    align: (right + top, top),
    grid.cell(
      inset: (right: .7em, top: -.15em),
      box(width: 1em, height: 1em, [#place(center + horizon, circle(radius: 0.5em, stroke: 0.07em))
        #if cor { place(center + horizon, circle(radius: 0.3em, fill: olive)) }]),
    ),
    text(weight: if cor { "bold" } else { "regular" }, content),
  )
}

// questiion/part body
#let qbody(
  points: 0,
  solution: [],
  filler: [],
  choices: (),
  parts: (),
) = {
  for c in choices {
    c
  }

  context {
    let show_sol = show_solution.get()
    if show_sol and solution != [] {
      parbreak()
      box(inset: 1em, width: 100%, stroke: olive, fill: olive.lighten(80%), text(solution))
    } else if filler != [] {
      parbreak()
      filler
    }
  }

  // Update the grade table
  context {
    let no = question_no.get().first()
    let idx = no - 1
    grade_table.update(gt => {
      gt.sum = gt.sum + points
      let pt = gt.q.at(idx, default: 0) + points
      if gt.q.len() <= idx {
        gt.q.push(pt)
      } else {
        gt.q.at(idx) = pt
      }
      return gt
    })
  }

  for p in parts {
    p
  }
}

#let part(
  content,
  title: none,
  solution: [],
  points: 0,
  preamble: [],
  epilogue: [],
  filler: [],
  choices: (),
) = {
  question_no.step(level: 2)
  preamble

  box(
    fill: heia_grey.lighten(70%),
    inset: 1em,
    width: 100%,
    context (
      text(
        weight: "bold",
        [#labels.get().part #numbering("1.a", ..question_no.get())
          #if points > 0 [
            (#points point#if (points > 1) { [s] })
          ]#if title != none [ : #title]],
      )
    ),
  )
  parbreak()
  content
  qbody(
    points: points,
    solution: solution,
    filler: filler,
    choices: choices,
  )
}

#let question(
  content,
  title: none,
  solution: [],
  points: 0,
  preamble: [],
  epilogue: [#parbreak()],
  filler: [],
  choices: (),
  parts: (),
) = {
  question_no.step()
  preamble
  box(
    fill: heia_blue.lighten(70%),
    inset: 1em,
    width: 100%,
    context (
      text(
        weight: "bold",
        size: 1.2em,
        [#labels.get().question #numbering("1", ..question_no.get())
          #if points > 0 [
            (#points point#if (points > 1) { [s] })
          ]#if title != none [ : #title]],
      )
    ),
  )
  parbreak()
  content

  qbody(
    points: points,
    solution: solution,
    filler: filler,
    choices: choices,
    parts: parts,
  )
  epilogue
}

#let i18n(
  label,
  value,
  fr: none,
  de: none,
  en: none,
) = context {
  if value != none {
    labels.update(l => {
      l.insert(label, value)
      return l
    })
  } else if text.lang == "fr" {
    labels.update(l => {
      l.insert(label, fr)
      return l
    })
  } else if text.lang == "de" {
    labels.update(l => {
      l.insert(label, de)
      return l
    })
  } else if text.lang == "en" {
    labels.update(l => {
      l.insert(label, en)
      return l
    })
  }
}


#let exam(
  questions,
  program: [Informatique et Systèmes de Communication],
  title: text(fill: red, [Titre de l'examen]),
  type: [Travail écrit],
  date: text(fill: red, [date de l'examen]),
  documentation: [],
  instructions: [],
  duration: [95 minutes],
  class: text(fill: red, [classe]),
  teachers: text(fill: red, [Enseignant]),
  version: [Version 1.0],
  blank_pages: 2, // number of blank pages at the end
  question_label: none, // e.g., [Question]
  part_label: none, // e.g., [Partie]
  instructions_label: none, // e.g., [Directives]
  grades_label: none, // e.g., [Barème]
  solution_label: none, // e.g., [CORRIGÉ]
  solution_label_size: 80pt,
  page_break: false, // weak page break before each question
) = {
  i18n(
    "question",
    part_label,
    fr: [Question],
    de: [Frage],
    en: [Question],
  )
  i18n(
    "part",
    part_label,
    fr: [Partie],
    de: [Teil],
    en: [Part],
  )
  i18n(
    "instructions",
    instructions_label,
    fr: [Directives],
    de: [Anweisungen],
    en: [Instructions],
  )
  i18n(
    "grades",
    grades_label,
    fr: [Barème],
    de: [Bewertungstabelle],
    en: [Grading],
  )

  set line(stroke: 0.7pt + black)
  set table(stroke: 0.7pt + black)
  set page(
    margin: (top: 10mm, bottom: 30mm),
    footer-descent: 1.5em,
    header-ascent: 1.5em,
    footer: stack(dir: ttb, line(length: 100%), v(3mm), stack(
      dir: ltr,
      context {
        if text.lang == "de" {
          [Hochschule für Technik und Architektur Freiburg]
        } else if text.lang == "en" {
          [School of Engineering and Architecture of Fribourg]
        } else {
          [Haute école d'ingénierie et d'architecture de Fribourg]
        }
      },
      h(1fr),
      context {
        if text.lang == "de" {
          [Seite #context (counter(page).display("1 von 1", both: true))]
        } else if text.lang == "en" {
          [Page #context (counter(page).display("1 of 1", both: true))]
        } else {
          [Page #context (counter(page).display("1 de 1", both: true))]
        }
      },
    )),
  )

  context {
    let show_sol = show_solution.get()
    if show_sol {
      place(center + horizon, rotate(-20deg, box(inset: 3em, stroke: 2mm + red, text(
        size: solution_label_size,
        weight: "bold",
        fill: red.lighten(20%),
        if solution_label != none {
          solution_label
        } else if text.lang == "de" {
          [LÖSUNG]
        } else if text.lang == "en" {
          [SOLUTION]
        } else {
          [CORRIGÉ]
        },
      ))))
    }
  }

  image("img/heia-fr-logo.svg", width: 140mm)
  context {
    let program_label = if text.lang == "de" {
      [Studiengang]
    } else if text.lang == "en" {
      [Study Program]
    } else {
      [Filière]
    }
    box(inset: (bottom: 1em), [#program_label : #program])
  }

  context {
    let gt = grade_table.final()
    if text.lang == "de" {
      stack(dir: ltr, text(weight: "bold", title), h(1fr), text(weight: "bold", [#type von #date]))
    } else if text.lang == "en" {
      stack(dir: ltr, text(weight: "bold", title), h(1fr), text(weight: "bold", [#type of #date]))
    } else {
      stack(dir: ltr, text(weight: "bold", title), h(1fr), text(weight: "bold", [#type du #date]))
    }

    context {
      let class_label = if text.lang == "de" {
        [Klasse]
      } else if text.lang == "en" {
        [Class]
      } else {
        [Classe]
      }

      let student_label = if text.lang == "de" {
        [Name des Studierenden]
      } else if text.lang == "en" {
        [Name of the Student]
      } else {
        [Nom de l'étudiant-e]
      }

      let instructor_label = if text.lang == "de" {
        [Lehrende]
      } else if text.lang == "en" {
        [Instructor-s]
      } else {
        [Enseignant-e-s]
      }

      let time_label = if text.lang == "de" {
        [Dauer]
      } else if text.lang == "en" {
        [Duration]
      } else {
        [Durée]
      }

      let points_obtained_label = if text.lang == "de" {
        [Erhaltene Punkte]
      } else if text.lang == "en" {
        [Points Obtained]
      } else {
        [Points obtenus]
      }

      let note_label = if text.lang == "de" {
        [Note]
      } else if text.lang == "en" {
        [Grade]
      } else {
        [Note]
      }

      table(
        columns: (auto, auto, auto, auto, auto, 1fr),
        inset: (x: .8em, y: 1em),
        class_label, [#class], student_label, table.cell(colspan: 3, []),
        instructor_label, table.cell(colspan: 5, [#teachers]),
        time_label, [#duration], points_obtained_label, [#h(3em)/#gt.sum], note_label,
        [],
      )
    }

    align(center, text(size: 13pt, [#documentation]))

    line(length: 100%)

    columns(2, [
      #align(center, [== #labels.get().instructions])

      #[
        #set par(justify: true)
        #instructions
      ]
      #context {
        let question_label = if text.lang == "de" {
          [Frage]
        } else if text.lang == "en" {
          [Question]
        } else {
          [Question]
        }

        let points_label = if text.lang == "de" {
          [Punkte]
        } else if text.lang == "en" {
          [Points]
        } else {
          [Points]
        }

        let score_label = if text.lang == "de" {
          [Ergebnis]
        } else if text.lang == "en" {
          [Score]
        } else {
          [Score]
        }

        let total_label = if text.lang == "de" {
          [Total]
        } else if text.lang == "en" {
          [Total]
        } else {
          [Total]
        }


        align(center, [
          == #labels.get().grades
          #table(
            columns: (auto, auto, auto),
            align: center + horizon,
            inset: (y: .6em),
            table.header[*#question_label*][*#points_label*][*#score_label*],
            ..for (i, q) in gt.q.enumerate() {
              ([#(i + 1)], [#gt.q.at(i)], [])
            },
            [*#total_label*], [*#gt.sum*], [],
          )
        ])
      }

      #v(1fr)
      #align(right, version)

    ])
  }

  pagebreak(weak: true)

  set page(
    margin: (top: 30mm),
    header: stack(
      dir: ttb,
      stack(
        dir: ltr,
        [#type],
        h(1fr),
        context [
          #title /
          #if text.lang == "de" {
            [Klasse]
          } else if text.lang == "en" {
            [Class]
          } else {
            [Classe]
          }
          #class
        ],
      ),
      v(2mm),
      line(length: 100%),
    ),
  )


  for q in questions [
    #if page_break {
      pagebreak(weak: true)
    }
    #q
  ]

  pagebreak(weak: true)

  for i in range(blank_pages) {
    block(height: 1fr, fillgrid())
    pagebreak(weak: true)
  }
}
