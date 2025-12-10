#import "@local/heiafr-exam:0.1.0": *
#import "@preview/codelst:2.0.2": sourcecode

#let p1 = part(
  [
    #lorem(5) ?
  ],
  points: 1,
  choices: (
    choice([
      #lorem(7)
    ]),
    choice([
      #lorem(4)
    ]),
    choice([
      #lorem(6)
    ]),
    choice([
      #lorem(21)
    ]),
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
    choice([
      #lorem(2)
    ]),
    choice([
      #lorem(3)
    ]),
    choice([
      #lorem(4)
    ]),
    choice([
      #lorem(5)
    ]),
  ),
)

#question([], title: [#lorem(3)], points: 0, parts: (
  p1,
  p2,
  include "q1.3.typ",
))
