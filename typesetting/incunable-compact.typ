// Prototype B3: compact, bounded cuts; preserve B2 as comparator.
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
#let book-opening(name) = block(breakable: false, above: 0pt, below: 5pt)[
  #text(fill: rubric, size: 14pt)[#name]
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
    #align(center)[#image(plate, width: 32mm) #v(1pt) #text(size: 8pt)[#key]]
  ]
  context {
    let cut-height = measure(cut, width: 40mm).height
    let opening-height = measure(opening, width: 100mm).height
    // Only include extra prose if the cut would otherwise force a significant gap.
    let pack = paras.len() > 1 and cut-height > opening-height + 8pt
    let anchored = if pack {
      [#opening #parbreak() #paras.at(1)]
    } else { opening }
    let height = calc.max(measure(anchored, width: 100mm).height, cut-height)
    block(breakable: false, width: 100%)[
      #context {
        let odd = calc.odd(counter(page).get().first())
        block(width: 100%, height: height)[
          #place(top + left, dx: if odd { 104mm } else { -44mm }, cut)
          #anchored
        ]
      }
    ]
    for para in paras.slice(if pack { 2 } else { 1 }) {
      [#para]
      parbreak()
    }
  }
}
