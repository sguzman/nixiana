#import "../../typesetting/incunable-de.typ": folio, book-opening, passage
#show: folio
#let records = (
  json("../../volumes/v01/manuscript/de/pilot-p004.json").propositions.first(),
  json("../../volumes/v01/manuscript/de/pilot-p012.json").propositions.first(),
  json("../../volumes/v01/manuscript/de/pilot-p021.json").propositions.first(),
  json("../../volumes/v01/manuscript/de/pilot-p026.json").propositions.first(),
)
#let nums = ("004", "012", "021", "026")
#let keys = ("A abschrift. B beschreibung. C werckmeister. D gemacht werck. Hie allein die machung. B vnd D sein vnderschiden.",
  "B, C vnd D sein not; A nit mit gerechnet. D nur einmal. Die linien zeigen die notigen ding an.",
  "I bey erneuerung des lauffs: von A zu B. II bestimmt abschrift: A bleibt A.",
  "A gesucht werck. I schon da. II von einer zugelassenen statt. III machung. Ein yeder weg mag mißlingen.")
#book-opening("Von der kunst der wercke")
#for (i, p) in records.enumerate() {
  passage(p, "/typesetting/plates/incunable/de/p" + nums.at(i) + ".svg", keys.at(i))
}
