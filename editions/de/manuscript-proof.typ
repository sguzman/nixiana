#let family = sys.inputs.at("family")
#set page(width: 170mm, height: 235mm, margin: 23mm, fill: rgb("#F7EBD2"))
#set text(font: family, size: 13pt, fallback: false, fill: rgb("#211C16"), lang: "de")
#set par(justify: true, leading: 0.65em)
#let records = (
  json("../../volumes/v01/manuscript/de/pilot-p004.json").propositions.first(),
  json("../../volumes/v01/manuscript/de/pilot-p012.json").propositions.first(),
  json("../../volumes/v01/manuscript/de/pilot-p021.json").propositions.first(),
  json("../../volumes/v01/manuscript/de/pilot-p026.json").propositions.first(),
)
#let nums = ("004", "012", "021", "026")
#let roman = ("IV", "XII", "XXI", "XXVI")
#let keys = ("A abschrift. B beschreibung. C werckmeister. D gemacht werck. Hie allein die machung. B vnd D sein vnderschiden.",
  "B, C vnd D sein not; A nit mit gerechnet. D nur einmal. Die linien zeigen die notigen ding an.",
  "I bey erneuerung des lauffs: von A zu B. II bestimmt abschrift: A bleibt A.",
  "A gesucht werck. I schon da. II von einer zugelassenen statt. III machung. Ein yeder weg mag mißlingen.")
#for (i, p) in records.enumerate() {
  if i > 0 { pagebreak() }
  text(size: 11pt, fill: rgb("#A72D21"), roman.at(i))
  v(2mm)
  text(size: 17pt, fill: rgb("#A72D21"), p.title)
  v(2mm)
  par(p.claim)
  v(2mm)
  for paragraph in p.body.split("\n\n") {
    par(paragraph)
    v(1mm)
  }
  align(center, image("/typesetting/plates/incunable/de/p" + nums.at(i) + ".svg", width: 40mm))
  align(center, text(size: 10pt, keys.at(i)))
}
