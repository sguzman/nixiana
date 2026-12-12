#import "../../typesetting/style.typ": leaf, proposition
#show: leaf
#let data = json("../../volumes/v01/proofs/en/drafts.json")
#let book-i = json("../../volumes/v01/manuscript/en/book-i.json")
#let plates = (
  (path: "/typesetting/plates/en/p004.svg", caption: "Fig. IV. — Of the makyng of a werke."),
  (path: "/typesetting/plates/en/p012.svg", caption: "Fig. XII. — Of the thynges requysyte."),
  (path: "/typesetting/plates/en/p021.svg", caption: "Fig. XXI. — The copye fixed and the copye varyenge."),
  (path: "/typesetting/plates/en/p026.svg", caption: "Fig. XXVI. — The wayes by whiche a fruyt may be had."),
)
#assert.eq(data.proofs.len(), plates.len())
#for (i, p) in data.proofs.enumerate() {
  if i > 0 { pagebreak() }
  let entry = if p.seq == 4 { book-i.propositions.at(3) } else { p }
  assert.eq(entry.id, p.id)
  proposition(entry, plates.at(i).path, plates.at(i).caption)
}
