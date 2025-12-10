#import "@local/heiafr-exam:0.1.0": *
#import "@preview/codelst:2.0.2": sourcecode
#import "@preview/gentle-clues:1.2.0": warning
#import "@preview/gentle-clues:1.2.0": question as gq
#import "@preview/finite:0.5.0": automaton
#import "@preview/fletcher:0.5.8" as fletcher: diagram, edge, node
#import fletcher.shapes: diamond

#let p1 = part(
  [
    #lorem(3) `main()`

    #warning[
      - #lorem(10)
    ]
    #gq[
      - #lorem(4)
    ]
    #columns(2, [#lorem(50)
      #colbreak()

      #align(center, diagram(
        node-stroke: 1pt,
        node((0, 0), [Start], corner-radius: 2pt, extrude: (0, 3)),
        edge("-|>"),
        node(
          (0, 1),
          align(center)[
            Hey, wait,\ this flowchart\ is a trap!
          ],
          shape: diamond,
        ),
        edge("d,r,u,l", "-|>", [Yes], label-pos: 0.1),
      ))])

    #block(height: 1fr, fillgrid())
    #pagebreak()
  ],
  title: [#lorem(3)],
  points: 6,
  filler: block(height: 1fr, fillgrid()),
)

#let p2 = part(
  [
    #lorem(5) ?
    #sourcecode[
      ```go
      func main() {
          Println("Hello, World!")
      }
      ```]
    #align(center, automaton((
      q0: (q1: 0, q0: "0,1"),
      q1: (q0: (0, 1), q2: "0"),
      q2: (),
    )))
  ],
  points: 2,
  filler: block(height: 2fr, fillgrid()),
)

#let p3 = part(
  [#import "@preview/cetz:0.4.2"

    #let dd = 2

    #cetz.canvas(length: 3cm, {
      import cetz.draw: *

      rect((-2, -1), (2, 1), fill: blue)

      line((-2, -1), (-2, -1.2), stroke: (dash: "densely-dashed"))
      line((2, -1), (2, -1.2), stroke: (dash: "densely-dashed"))
      line((-2, -1.1), (2, -1.1), mark: (symbol: ">"))

      content(
        (0, -1.2),

        padding: .0,
        anchor: "center",
        [50cm],
      )
    })
  ],
)



#question(
  [
    #sourcecode[
      ```go
      func main() {
          fmt.Println("Hello, World!")
      }
      ```
    ]
  ],
  title: [#lorem(5)],
  parts: (p1, p2, p3),
)
