// Second layout proof: bolder period-inspired hierarchy; not a historically exact typeface.
#let ink = rgb("#211C16")
#let paper = rgb("#F4E5C7")
#let scarlet = rgb("#D92F24")
#let blue = rgb("#075A95")
#let gold = rgb("#F8C21D")
#let romans = ("I", "II", "III", "IV")

#let leaf(body) = {
  set page(width: 170mm, height: 235mm, margin: (top: 14mm, bottom: 16mm, x: 16mm), fill: paper)
  set text(font: "Libertinus Serif", size: 12.5pt, fill: ink)
  set par(justify: true, leading: 0.78em, spacing: 1.12em)
  body
}

#let rule() = line(length: 100%, stroke: 0.65pt + ink)
#let ornament() = align(center)[
  #text(fill: scarlet, size: 10pt)[◆] #h(2mm)
  #text(fill: blue, size: 10pt)[◆] #h(2mm)
  #text(fill: gold, size: 10pt)[◆]
]

#let proposition(p, plate, caption) = {
  align(center)[
    #text(size: 10pt, tracking: 0.8pt)[BOOK #romans.at(p.book - 1) · PROP. #numbering("I", p.seq)]
    #v(1.8mm)
    #rule()
    #v(0.8mm)
    #line(length: 100%, stroke: 1.3pt + ink)
    #v(3mm)
    #text(size: 18pt, weight: "bold")[#p.title]
    #v(1mm)
    #ornament()
  ]
  v(2mm)
  block(inset: (left: 3mm, right: 3mm, top: 1mm, bottom: 1mm))[
    #set text(size: 14pt, style: "italic")
    #box(inset: 2.5pt, fill: ink, stroke: 0.8pt + gold)[#text(fill: paper, size: 24pt, weight: "bold", style: "normal")[#p.claim.slice(0, 1)]]#h(1.5pt)#p.claim.slice(1)
  ]
  v(2mm)
  let paragraphs = p.body.split("\n\n")
  [#paragraphs.at(0)]
  v(2mm)
  align(center)[#image(plate, width: 100%)]
  v(1mm)
  align(center)[#text(size: 10.5pt, style: "italic")[#caption]]
  v(2mm)
  for paragraph in paragraphs.slice(1) {
    [#paragraph]
    parbreak()
  }
  v(1fr)
  rule()
  align(center)[#text(size: 8pt, tracking: 0.6pt)[#p.id]]
}
