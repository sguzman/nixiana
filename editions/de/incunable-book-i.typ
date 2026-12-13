#import "../../typesetting/incunable-de.typ": folio, book-opening, passage
#show: folio
#let book = json("../../volumes/v01/manuscript/de/book-i.json")
#assert.eq(book.propositions.len(), 8)
#book-opening("Von der kunst der wercke")
#for (i, p) in book.propositions.enumerate() {
  assert.eq(p.seq, i + 1)
  passage(p, "/typesetting/plates/incunable/de/p00" + str(p.seq) + ".svg", p.figure_key)
}
