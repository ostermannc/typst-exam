// #import "@local/hessofr-exam:0.1.0": *
#import "../../src/exam.typ": *
#import "@preview/codelst:2.0.2": sourcecode
#import "@preview/gentle-clues:1.2.0": warning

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
  points: 10,
  solution: [
    #sourcecode[
      ```go
      func main() {
          fmt.Println("Salut!")
      }
      ```
    ]
  ],
  filler: block(height: 1fr, fill-lines()),
)
