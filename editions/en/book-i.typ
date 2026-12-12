#import "../../typesetting/style.typ": leaf, proposition
#show: leaf
#let data = json("../../volumes/v01/manuscript/en/book-i.json")
#let captions = (
  "Of the descripcion and the werke.",
  "Of the werkes and their tokens.",
  "Of two maners of markes.",
  "Of the makyng of a werke.",
  "Of the several fruytes.",
  "Of constancy and taking away.",
  "Of werkes abiding togeder.",
  "Of the three diverse actes.",
)
#assert.eq(data.propositions.len(), captions.len())
#for (i, p) in data.propositions.enumerate() {
  assert.eq(p.seq, i + 1)
  if i > 0 { pagebreak() }
  let plate = "/typesetting/plates/en/p00" + str(p.seq) + ".svg"
  let caption = "Fig. " + numbering("I", p.seq) + ". — " + captions.at(i)
  proposition(p, plate, caption)
}
