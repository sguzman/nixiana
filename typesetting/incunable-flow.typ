// Prototype B2: mirrored page margins, anchored cuts, independently flowing paragraphs.
#let ink = rgb("#211C16")
#let rubric = rgb("#A72D21")
#let folio(body) = {
  set page(width: 170mm, height: 235mm, binding: left, margin: (inside: 13mm, outside: 57mm, top: 14mm, bottom: 20mm), fill: rgb("#F7EBD2"))
  set text(font: "Missaali", size: 10.5pt, fill: ink, fallback: false)
  set par(justify: true, leading: 0.4em, spacing: 0.35em)
  set block(spacing: 0.6em)
  body
}
#let incipit() = block(breakable: false, above: 0pt, below: 5pt)[
  #box(baseline: 30%, image("/typesetting/ornaments/initial-h.svg", width: 12mm))#h(2pt)#text(fill: rubric, size: 14pt)[ere begynneth the first boke.]
]
#let passage(p, plate, key) = {
  let paras = p.body.split("\n\n")
  let opening = [
    #text(fill: rubric)[¶ #numbering("i", p.seq).] #p.title.
    #linebreak()
    #text(fill: rubric, size: 13pt)[#p.claim.slice(0, 1)]#p.claim.slice(1)
    #parbreak()
    #paras.first()
  ]
  let cut = block(width: 40mm)[
    #align(center)[#image(plate, width: 100%) #v(2pt) #text(size: 8pt)[#key]]
  ]
  block(breakable: false, width: 100%)[
    #context {
      let odd = calc.odd(counter(page).get().first())
      let height = calc.max(measure(opening, width: 100mm).height, measure(cut, width: 40mm).height)
      block(width: 100%, height: height)[
        #place(top + left, dx: if odd { 104mm } else { -44mm }, cut)
        #opening
      ]
    }
  ]
  for para in paras.slice(1) {
    [#para]
    parbreak()
  }
}
