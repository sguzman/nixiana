#let ink = rgb("#211C16")
#let paper = rgb("#F4E5C7")
#let scarlet = rgb("#D92F24")
#let blue = rgb("#075A95")
#let gold = rgb("#F8C21D")

#let leaf(body) = {
  set page(width: 170mm, height: 235mm, margin: (x: 19mm, y: 18mm), fill: paper)
  set text(font: "Libertinus Serif", size: 12pt, fill: ink)
  set par(justify: true, leading: 0.72em)
  body
}

#let node(label, hue, foreground: ink) = rect(
  width: 30mm, height: 13mm, fill: hue, stroke: 0.9pt + ink,
  align(center + horizon, text(fill: foreground, weight: "bold")[#label]),
)

#let process-diagram = block(
  width: 100%, stroke: 1pt + ink, inset: 5mm,
  align(center, [
    #node("Source", scarlet, foreground: white) #h(2mm) → #h(2mm)
    #node("Derivation", gold)
    #v(2mm)
    ↓
    #v(2mm)
    #node("Build", blue, foreground: white)
    #v(2mm)
    ↓
    #v(2mm)
    #node("Store", ink, foreground: white)
  ]),
)
