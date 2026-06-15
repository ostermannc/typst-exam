// SPDX-FileCopyrightText: 2026 Jacques Supcik <jacques.supci@hes-so.ch>
//
// SPDX-License-Identifier: MIT

#import "@local/hesso-oral-exam:0.2.4": exam, exam-solution

#set page(margin: (x: 20mm, top: 15mm, bottom: 20mm))
#set text(font: "Noto Sans")
#set enum(numbering: "a)")
#set text(lang: "fr")
#set par(justify: true)

#let data = toml("questions.toml")
#let students = toml("students.toml").students
#let current-student = state("current-student", "")

#assert(
  students.len() == data.envelopes.len(),
  message: "Number of students (" + str(students.len()) + ") does not match number of envelopes (" + str(data.envelopes.len()) + ")",
)

#let student-for-envelope(no) = {
  let names = students
    .filter(s => int(s.enveloppe) == int(no))
    .map(s => s.name)
  if names.len() == 0 {
    ""
  } else {
    names.join(" / ")
  }
}

#show regex("Nom de l'étudiant-e :") : it => context {
  let name = current-student.get()
  if name == "" {
    [Nom de l'étudiant-e :]
  } else {
    [Nom de l'étudiant-e : *#name*]
  }
}

//#exam-solution.update(true)
#exam-solution.update(false)

#if sys.inputs.at("solution", default: "none") == "true" {
  exam-solution.update(true)
} else if sys.inputs.at("solution", default: "none") == "false" {
  exam-solution.update(false)
}

#exam(
  name: [Internet des Objets / 2025-26],
  date: [Examen oral du 30 juin 2026],
  logo: image(
    width: 110mm,
    "img/logo_heiafr_color.svg",
  ),
  envelopes: data.envelopes.map(l => (
    no: l.no,
    questions: l.questions.map(q => {
      let s = "questions/" + str(q) + ".typ"
      context current-student.update(student-for-envelope(l.no))
      include s
    }),
  )),
)
