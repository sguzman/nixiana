// Binding face samples, not printed-block leaves.
#let d = json("../../volumes/v01/binding/en.json")
#for face in d.faces {
  page(width: 170mm, height: 235mm, margin: 0mm, fill: rgb(d.palette.at(face.tone)))[]
}
