#import "../../typesetting/incunable.typ": folio, incipit, passage
#show: folio
#let book = json("../../volumes/v01/manuscript/en/book-i.json")
#let samples = json("../../volumes/v01/proofs/en/drafts.json")
#incipit("Here begynneth the first boke.")
#let keys = (
  "A descripcion. B werke.",
  "A and B in the Store.",
  "I A descripcion, M marke; II B substaunce, N marke. Other condicions also enter.",
  "A copye. B descripcion. C maker. D fruyt. The way of makyng alone.",
)
#for (i, p) in book.propositions.slice(0, 4).enumerate() {
  passage(p, "/typesetting/plates/incunable/en/p00" + str(p.seq) + ".svg", keys.at(i))
}
#pagebreak(weak: true)
#incipit("Of thynges requysyte: the seconde boke.")
#let p = samples.proofs.filter(p => p.seq == 12).first()
#passage(p, "/typesetting/plates/incunable/en/p012.svg", "B, C, and D ben requysyte.")
