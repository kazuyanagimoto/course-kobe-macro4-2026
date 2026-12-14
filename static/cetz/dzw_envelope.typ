#import "@preview/cetz:0.3.4"
#import "lib.typ": *
#set page(width: auto, height: auto, margin: .5cm)
#show: fig-style

// Envelope-theorem intuition behind the Daly-Zachary-Williams theorem.
// d is a man's utility from type y minus that from his best other option.
// Raising U_xy by h shifts every d up by h: men with d > 0 gain h, men with
// -h < d <= 0 switch to type y and gain d + h, the rest gain nothing.
// The switchers fill a band of width h, so their mass vanishes with h.

#let h = 0.7
#let xmin = -3.0
#let xmax = 3.0

// Schematic density of d (logistic shape; only the shape matters here).
#let loc = -0.4
#let spread = 0.8
#let dens(d) = {
  let z = calc.exp(-(d - loc) / spread)
  z / (spread * calc.pow(1 + z, 2))
}

#let gain(d) = clamp(d + h, 0, h)

#let panel-size = (2.0, 0.7)
#let panel-gap = 0.95

#cetz.canvas(length: 4.7cm, {
  import cetz.draw: *

  // ---- bottom panel: distribution of d across type-x men -----------------
  let lo = plot-ctx(x-range: (xmin, xmax), y-range: (0, 0.38), size: panel-size)
  fill-between(lo, dens, (0, xmax - 0.15), color: color-base.transparentize(70%))
  fill-between(lo, dens, (-h, 0), color: color-accent.transparentize(50%))
  draw-curve(lo, dens, (xmin, xmax - 0.15), stroke: (paint: black, thickness: 1pt))
  draw-axes(lo, style: "left")
  label(lo, -h, -0.02, [$-h$], anchor: "north")
  label(lo, 0, -0.02, [$0$], anchor: "north")
  label(lo, xmax, -0.02, [$d$], anchor: "north-east")
  label(lo, xmin - 0.08, 0.36, [$f(d)$], anchor: "east")

  // ---- top panel: change in each man's maximum utility -------------------
  group({
    translate((0, panel-gap))
    let up = plot-ctx(x-range: (xmin, xmax), y-range: (0, 1.0), size: panel-size)
    draw-vline(up, -h, 0, h, stroke: stroke-dashed)
    draw-vline(up, 0, 0, h, stroke: stroke-dashed)
    draw-hline(up, h, xmin, 0, stroke: stroke-dashed)
    draw-axes(up, style: "left")
    // gain 0: men who keep another type
    draw-hline(up, 0, xmin, -h, stroke: (paint: black, thickness: 1.4pt))
    // gain d + h: men who switch to type y
    line((up.pt)(-h, 0), (up.pt)(0, h),
      stroke: (paint: color-accent, thickness: 1.4pt))
    // gain h: men who already chose type y
    draw-hline(up, h, 0, xmax - 0.1, stroke: (paint: color-base, thickness: 1.4pt))
    label(up, -h, -0.03, [$-h$], anchor: "north")
    label(up, 0, -0.03, [$0$], anchor: "north")
    label(up, xmax, -0.03, [$d$], anchor: "north-east")
    label(up, xmin - 0.08, h, [$h$], anchor: "east")
    label(up, xmin - 0.08, 0.95, [$Delta u$], anchor: "east")
  })
})
