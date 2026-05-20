// Grid templates for exams
// Author: Jacques Supcik
// Copyright (c) 2026 Haute école d'ingénierie et d'architecture de Fribourg
// SPDX-License-Identifier: CC0-1.0


#let line_style = 0.15mm + blue.lighten(75%)

// Fills the given area with a grid of squares
#let fill-grid(square_size: 5mm, stroke: line_style) = {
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

// Fills the given area with a grid of millimeter squares.
#let fill-mill(square_size: 10mm, stroke: line_style) = {
  layout(size => {
    let columns = int(size.width / square_size)
    let rows = int(size.height / square_size)
    // Small lines
    set line(stroke: (paint: stroke.paint.lighten(50%), thickness: stroke.thickness * 0.6))
    let c = 1
    while (c <= columns) {
      let i = 1
      while (i <= 4) {
        place(line(
          start: (c * square_size - square_size * i / 10, 0mm),
          end: (c * square_size - square_size * i / 10, rows * square_size),
        ))
        place(line(
          start: (c * square_size - square_size * (i + 5) / 10, 0mm),
          end: (c * square_size - square_size * (i + 5) / 10, rows * square_size),
        ))
        i = i + 1
      }
      c = c + 1
    }
    let r = 1
    while (r <= rows) {
      let i = 1
      while (i <= 4) {
        place(line(
          start: (0mm, r * square_size - square_size * i / 10),
          end: (columns * square_size, r * square_size - square_size * i / 10),
        ))
        place(line(
          start: (0mm, r * square_size - square_size * (i + 5) / 10),
          end: (columns * square_size, r * square_size - square_size * (i + 5) / 10),
        ))
        i = i + 1
      }

      r = r + 1
    }
    // medium lines
    set line(stroke: (paint: stroke.paint.lighten(20%), thickness: stroke.thickness * 0.8))
    let c = 1
    while (c <= columns) {
      place(line(
        start: (c * square_size - square_size / 2, 0mm),
        end: (c * square_size - square_size / 2, rows * square_size),
      ))
      c = c + 1
    }
    let r = 1
    while (r <= rows) {
      place(line(
        start: (0mm, r * square_size - square_size / 2),
        end: (columns * square_size, r * square_size - square_size / 2),
      ))
      r = r + 1
    }
    // big lines
    set line(stroke: (paint: stroke.paint, thickness: stroke.thickness * 1))
    let c = 0
    while (c <= columns) {
      place(line(
        start: (c * square_size, 0mm),
        end: (c * square_size, rows * square_size),
      ))
      c = c + 1
    }
    let r = 0
    while (r <= rows) {
      place(line(
        start: (0mm, r * square_size),
        end: (columns * square_size, r * square_size),
      ))
      r = r + 1
    }
  })
}


#let fill-lines(spacing: 7mm, stroke: line_style) = {
  layout(size => {
    let rows = int(size.height / spacing)
    set line(
      stroke: stroke,
    )
    let r = 0
    while (r <= rows) {
      place(line(start: (0mm, r * spacing), length: 100%))
      r = r + 1
    }
  })
}
