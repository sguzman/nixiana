#import "../../typesetting/incunable-de.typ": folio, book-opening, passage
#show: folio
#let one = json("../../volumes/v01/manuscript/de/book-i.json")
#let two = json("../../volumes/v01/manuscript/de/book-ii.json")
#assert.eq(one.propositions.len(), 8)
#assert.eq(two.propositions.len(), 8)
#book-opening("Von der kunst der wercke")
#for (i, p) in one.propositions.enumerate() {
  assert.eq(p.seq, i + 1)
  passage(p, "/typesetting/plates/incunable/de/p00" + str(p.seq) + ".svg", p.figure_key)
}
#pagebreak(weak: true)
#book-opening("Hie hebt sich an das ander buch, von den notigen dingen.")
#for (i, p) in two.propositions.enumerate() {
  assert.eq(p.seq, i + 9)
  let stem = if p.seq < 10 { "p00" } else { "p0" }
  passage(p, "/typesetting/plates/incunable/de/" + stem + str(p.seq) + ".svg", p.figure_key)
}
#let three = json("../../volumes/v01/manuscript/de/book-iii.json")
#let four = json("../../volumes/v01/manuscript/de/book-iv.json")
#assert.eq(three.propositions.len(), 8)
#assert.eq(four.propositions.len(), 8)
#pagebreak(weak: true)
#book-opening("Hie hebt sich an das dritt buch, von der reinigkeit vnd gleichheit.")
#for (i, p) in three.propositions.enumerate() {
  assert.eq(p.seq, i + 17)
  passage(p, "/typesetting/plates/incunable/de/p0" + str(p.seq) + ".svg", p.figure_key)
}
#pagebreak(weak: true)
#book-opening("Hie hebt sich an das vierd buch, von der behaltung vnd dem nemen an ir statt.")
#for (i, p) in four.propositions.slice(0, 7).enumerate() {
  assert.eq(p.seq, i + 25)
  passage(p, "/typesetting/plates/incunable/de/p0" + str(p.seq) + ".svg", p.figure_key)
}
#let last = four.propositions.last()
#assert.eq(last.seq, 32)
#pagebreak(weak: true)
#block(breakable: false)[
  #text(fill: rgb("#A72D21"))[XXXII.] #last.title.
  #linebreak()
  #last.claim
]
#for para in last.body.split("\n\n") {
  [#para]
  parbreak()
}
#page(width: 170mm, height: 235mm, margin: (x: 30mm, top: 14mm, bottom: 20mm), fill: rgb("#F7EBD2"))[
  #align(center)[
    #text(fill: rgb("#A72D21"), size: 14pt)[Die pildnus der gantzen kunst.]
    #v(4pt)
    #image("/typesetting/plates/incunable/de/p032.svg", width: 93mm)
    #v(4pt)
    #text(size: 9pt)[#last.figure_key]
  ]
]
