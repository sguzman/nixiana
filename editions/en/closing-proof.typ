#let d = json("../../volumes/v01/frontmatter/en-closing.json")
#set text(font: "Missaali", size: 11pt, fill: rgb("#211C16"), fallback: false)
#set par(justify: false, leading: 0.4em, spacing: 0.7em)
#page(width: 170mm, height: 235mm, margin: (x: 32mm, top: 25mm, bottom: 25mm), fill: rgb("#F7EBD2"))[
  #align(center)[
    #text(size: 15pt, fill: rgb("#A72D21"))[#d.explicit]
    #v(7mm)
    #for p in d.colophon { [#p] ; parbreak() }
    #v(13mm)
    #image("/typesetting/ornaments/printer-device.svg", width: 48mm)
    #v(3mm)
    #text(size: 10pt)[#d.final_line]
  ]
]
