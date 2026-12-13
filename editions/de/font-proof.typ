#let d = json("../../research/languages/de/glyph-specimen.json")
#set page(width: 170mm, height: 235mm, margin: 23mm, fill: rgb("#F7EBD2"))
#set text(font: sys.inputs.at("family"), size: 14pt, fallback: false, fill: rgb("#211C16"))
#text(size: 20pt, fill: rgb("#A72D21"))[#d.lines.first()]
#v(5mm)
#for s in d.lines.slice(1) {
  par(s)
  v(4mm)
}
