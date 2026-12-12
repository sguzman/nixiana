#import "../../typesetting/incunable-flow.typ": folio, incipit, passage
#show: folio
#let book = json("../../volumes/v01/manuscript/en/book-i.json")
#let keys = (
  "A descripcion. B werke.",
  "A and B in the Store; the line betokeneth a token.",
  "I A descripcion, M marke; II B substaunce, N marke. Other condicions also enter.",
  "A copye. B descripcion. C maker. D fruyt. The way of makyng alone.",
  "A and B fruytes; the broken line sheweth a possible token.",
  "A not altered; the broken line beneath sheweth taking away.",
  "C hath A; D hath B.",
  "I knowe. II have. III use. Actes distinct.",
)
#assert.eq(book.propositions.len(), keys.len())
#incipit()
#for (i, p) in book.propositions.enumerate() {
  assert.eq(p.seq, i + 1)
  passage(p, "/typesetting/plates/incunable/en/p00" + str(p.seq) + ".svg", keys.at(i))
}
