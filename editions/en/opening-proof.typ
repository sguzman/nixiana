#let d = json("../../volumes/v01/frontmatter/en.json")
#set text(font: "Missaali", size: 11pt, fill: rgb("#211C16"), fallback: false)
#set par(justify: true, leading: 0.4em, spacing: 0.6em)
#let leaf(body) = page(width: 170mm, height: 235mm, margin: (x: 28mm, top: 20mm, bottom: 20mm), fill: rgb("#F7EBD2"))[ #body ]
#leaf([])
#leaf[
  #align(center + horizon)[
    #image("/typesetting/ornaments/frontispiece-art.svg", width: 100mm)
  ]
]
#leaf[
  #v(24mm)
  #align(left)[
    #text(size: 22pt)[#d.title.]
    #v(4mm)
    #text(size: 15pt, fill: rgb("#A72D21"))[#d.scope.]
  ]
]
#leaf[
  #text(size: 16pt, fill: rgb("#A72D21"))[#d.preface_heading.]
  #v(2mm)
  #for p in d.preface { [#p] ; parbreak() }
]
#let books = (
  json("../../volumes/v01/manuscript/en/book-i.json").propositions,
  json("../../volumes/v01/manuscript/en/book-ii.json").propositions,
  json("../../volumes/v01/manuscript/en/book-iii.json").propositions,
  json("../../volumes/v01/manuscript/en/book-iv.json").propositions,
)
#let rubric-table(start) = {
  text(size: 14pt, fill: rgb("#A72D21"))[Here folowe the rubrices.]
  v(2mm)
  for i in range(start, start + 2) {
    text(size: 12pt, fill: rgb("#A72D21"))[#d.books.at(i).]
    parbreak()
    for p in books.at(i) {
      block(above: 0pt, below: 2pt)[#numbering("i", p.seq). #p.title.]
    }
    v(3mm)
  }
}
#leaf[#rubric-table(0)]
#leaf[#rubric-table(2)]
