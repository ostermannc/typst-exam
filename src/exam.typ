// Exam template for hes-so
// Author: Jacques Supcik
// Copyright (c) 2026 Haute école d'ingénierie et d'architecture de Fribourg
// SPDX-License-Identifier: CC0-1.0

#import "grid.typ": fill-grid as f-grid, fill-lines as f-lines, fill-mill as f-mill

#let question_no = counter("question_no")
#let show_solution = state("show_solution", false)
#let grade_table = state("grade_table", (sum: 0, q: ()))
#let labels = state("labels", (question: [Question], part: [Part], instructions: [Instructions], grades: [Barème]))


#let style = state("style", (
  question_block_fill: blue.lighten(70%),
  part_block_fill: gray.lighten(70%),
  grid_line_stroke: 0.15mm + blue.lighten(75%),
))

#let fill-grid(square_size: 5mm) = context (f-grid(square_size: square_size, stroke: style.get().grid_line_stroke))
#let fill-lines(spacing: 7mm) = context (f-lines(spacing: spacing, stroke: style.get().grid_line_stroke))
#let fill-mill(square_size: 10mm) = context (f-mill(square_size: square_size, stroke: style.get().grid_line_stroke))

// Legacy code for compatibility with existing exams, might be removed in the future
#let fillgrid(square_size: 5mm) = fill-grid(square_size: square_size)

// Insert the content if solutions are shown, otherwise the filler
#let if-solution-box(content, filler: block(height: 1fr, fill-grid())) = context {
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

// A question part, which can be used inside a question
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
  context (
    box(
      fill: style.get().part_block_fill,
      inset: 1em,
      width: 100%,
      text(
        weight: "bold",
        [#labels.get().part #numbering("1.a", ..question_no.get())
          #if points > 0 [
            (#points point#if (points > 1) { [s] })
          ]#if title != none [ : #title]],
      ),
    )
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

// Question body with optional multiple choice and parts.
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
  context (
    box(
      fill: style.get().question_block_fill,
      inset: 1em,
      width: 100%,
      text(
        weight: "bold",
        size: 1.2em,
        [#labels.get().question #numbering("1", ..question_no.get())
          #if points > 0 [
            (#points point#if (points > 1) { [s] })
          ]#if title != none [ : #title]],
      ),
    )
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

// Internationalization helper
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


// Main exam template
#let exam(
  logo: stack(dir: ttb, v(5mm), image("img/mse-logo.svg", width: 120mm), v(2mm)),
  school_name: [HES-SO #sym.bullet Haute Ecole spécialisée de Suisse occidentale],
  questions,
  program: none,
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
  question_block_fill: rgb("#00609c").lighten(70%),
  part_block_fill: rgb("#968b83").lighten(70%),
  grid_line_stroke: 0.15mm + rgb("#00609c").lighten(75%),
) = {
  style.update(s => {
    s.question_block_fill = question_block_fill
    s.part_block_fill = part_block_fill
    s.grid_line_stroke = grid_line_stroke
    return s
  })
  i18n(
    "question",
    question_label,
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
      school_name,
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

  logo
  program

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
    block(height: 1fr, fill-grid())
    pagebreak(weak: true)
  }
}
