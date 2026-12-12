#import "../../typesetting/incunable-compact.typ": folio, incipit, book-opening, passage
#show: folio
#let one = json("../../volumes/v01/manuscript/en/book-i.json")
#let two = json("../../volumes/v01/manuscript/en/book-ii.json")
#let keys-one = ("A descripcion. B werke.", "A and B in the Store; the line betokeneth a token.", "I A descripcion, M marke; II B substaunce, N marke. Other condicions also enter.", "A copye. B descripcion. C maker. D fruyt. The way of makyng alone.", "A and B fruytes; the broken line sheweth a possible token.", "A not altered; the broken line beneath sheweth taking away.", "C hath A; D hath B.", "I knowe. II have. III use. Actes distinct.",)
#let keys-two = ("A requireth B and C.", "Read from left unto right: two orders of makyng; B and C may also be made togeder.", "D serveth unto A and B.", "B, C, and D ben requysyte.", "I whole lines: thynges requysyte. II broken line: token that abideth.", "A, B and C within the compasse; D without.", "I A wantynge; B had; C wantynge. II A may be brought from another Store.", "A and B have C and D in comyn.",)
#assert.eq(one.propositions.len(), keys-one.len())
#assert.eq(two.propositions.len(), keys-two.len())
#incipit()
#for (i, p) in one.propositions.enumerate() {
  assert.eq(p.seq, i + 1)
  passage(p, "/typesetting/plates/incunable/en/p00" + str(p.seq) + ".svg", keys-one.at(i))
}
#pagebreak(weak: true)
#book-opening("Here begynneth the seconde boke, of thynges requysyte.")
#for (i, p) in two.propositions.enumerate() {
  assert.eq(p.seq, i + 9)
  let stem = if p.seq < 10 { "p00" } else { "p0" }
  passage(p, "/typesetting/plates/incunable/en/" + stem + str(p.seq) + ".svg", keys-two.at(i))
}
