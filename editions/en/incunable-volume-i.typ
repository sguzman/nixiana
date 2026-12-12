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
#let three = json("../../volumes/v01/manuscript/en/book-iii.json")
#let keys-three = ("A and B named; C without, yf admitted.", "A and B admitted; C withheld; D yf permitted.", "One descripcion; two houres, diverse fruytes.", "A and B examined by measure M.", "I cours renewed. II copye fixed.", "A the copye; R revision; S marke reckened of the copye.", "A fixed; B and C may vary; fruytes may differ.", "M the measure; accorde, difference, or failed examination.",)
#assert.eq(three.propositions.len(), keys-three.len())
#pagebreak(weak: true)
#book-opening("Here begynneth the thirde boke, of purite and accorde.")
#for (i, p) in three.propositions.enumerate() {
  assert.eq(p.seq, i + 17)
  passage(p, "/typesetting/plates/incunable/en/p0" + str(p.seq) + ".svg", keys-three.at(i))
}
#let four = json("../../volumes/v01/manuscript/en/book-iv.json")
#let keys-four = ("I had. II may be had. III no way knowen.", "I in Store. II another Store. III makyng. Every way may faile.", "R testimony admitted; S not admitted; M another permitted measure.", "R and S tokens of kepyng. A, B, C kept; D without.", "I before purgation. II afterward, yf D be unkept.", "I former ordynaunce. II present ordynaunce. C comyn.", "R appointment; A former; B present; recovery uncertain.",)
#assert.eq(four.propositions.len(), 8)
#pagebreak(weak: true)
#book-opening("Here begynneth the fourth boke, of kepyng and takynge in stede.")
#for (i, p) in four.propositions.slice(0, 7).enumerate() {
  assert.eq(p.seq, i + 25)
  passage(p, "/typesetting/plates/incunable/en/p0" + str(p.seq) + ".svg", keys-four.at(i))
}
#let last = four.propositions.last()
#assert.eq(last.seq, 32)
#pagebreak(weak: true)
#block(breakable: false)[
  #text(fill: rgb("#A72D21"))[¶ xxxii.] #last.title.
  #linebreak()
  #last.claim
]
#for para in last.body.split("\n\n") {
  [#para]
  parbreak()
}
#page(width: 170mm, height: 235mm, margin: (x: 35mm, top: 14mm, bottom: 20mm), fill: rgb("#F7EBD2"))[
#align(center)[
  #text(fill: rgb("#A72D21"), size: 13pt)[The figure of the whole art.]
  #v(4pt)
  #image("/typesetting/plates/incunable/en/p032.svg", width: 93mm)
  #v(4pt)
  #text(size: 8pt)[I B requireth A and C. II The fruyt G had in the Store, made by E yf possible, or brought from another Store. III R a token of kepyng; G hath tokens of H and I. IV G, H and I kept; M taken away yf unkept. V G and another fruyt G′ examined by N. These figures ben diverse considerations of the art, not an assured order of alle actes.]
]
]
