//#import "@local/hessofr-exam:0.1.0": *
#import "../../src/exam.typ": *

#import "@preview/codelst:2.0.2": sourcecode

#let p1 = part(
  [
    #lorem(5) ?
  ],
  points: 1,
  choices: (
    choice([#lorem(7)]),
    choice([#lorem(4)], correct: true),
    choice([#lorem(6)]),
    choice([#lorem(21)]),
  ),
)

#let p2 = part(
  [
    #lorem(9) :
    #sourcecode(
      numbering: none,
    )[
      ```go
      func main() {
          fmt.Println("Hello World")
      }
      ```]
    #lorem(3) ?
  ],
  points: 1,
  choices: (
    choice([#lorem(2)]),
    choice([#lorem(3)]),
    choice([#lorem(4)]),
    choice([#lorem(5)], correct: true),
  ),
)

#let p3 = part(
  [
    #lorem(10) :
  ],
  points: 1,
  solution: lorem(20),
  filler: block(height: 1fr, fill-mill()),
)

#question([], title: [#lorem(3)], points: 0, parts: (
  p1,
  p2,
  p3,
))
