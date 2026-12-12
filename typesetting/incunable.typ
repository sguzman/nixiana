// Prototype B: provisional textura and continuous proposition blocks.
// Page parity is evaluated in context; inspect placement after pagination.
#let ink = rgb("#211C16")
#let rubric = rgb("#A72D21")
#let folio(body) = {
  set page(width: 170mm, height: 235mm, margin: (x: 13mm, top: 14mm, bottom: 20mm), fill: rgb("#F7EBD2"))
  set text(font: "Missaali", size: 10.5pt, fill: ink, fallback: false)
  set par(justify: true, leading: 0.4em, spacing: 0.35em)
  set block(spacing: 0.6em)
  body
}
#let incipit(name) = block(above: 0pt, below: 5pt)[
  #text(fill: rubric, size: 14pt)[#name]
]
#let passage(p, plate, key) = context {
  let odd = calc.odd(counter(page).get().first())
  let prose = [
    #text(fill: rubric)[¶ #numbering("i", p.seq).] #text(fill: ink)[#p.title.]
    #linebreak()
    #text(fill: rubric, size: 13pt)[#p.claim.slice(0, 1)]#p.claim.slice(1)
    #parbreak()
    #for para in p.body.split("\n\n") {
      [#para]
      parbreak()
    }
  ]
  let figure = align(center)[
    #image(plate, width: 100%)
    #v(2pt)
    #text(size: 8pt)[#key]
  ]
  block(breakable: false, below: 5pt)[
    #if odd {
      grid(columns: (100mm, 40mm), column-gutter: 4mm, align: top, prose, figure)
    } else {
      grid(columns: (40mm, 100mm), column-gutter: 4mm, align: top, figure, prose)
    }
  ]
}
