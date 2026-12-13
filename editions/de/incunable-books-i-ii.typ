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
