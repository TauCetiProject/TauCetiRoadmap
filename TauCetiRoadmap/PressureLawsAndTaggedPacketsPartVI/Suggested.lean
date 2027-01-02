module

import Mathlib.Analysis.SpecialFunctions.Exp

/-!
# Pressure laws and tagged packets, part VI: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with only the definitions
they need. None of the headline theorems is statable at the pins, so the file declares nothing.
Its one import provides the real exponential, in which the grid `e^(kη/8)` of a knife, the
budgets `e^(−g)` of a game and the bounds `e^w` of sizes and widths are written. Every headline
is about a stage over a field, and neither pinned library has stages, the actions of a scene on
an algebra from which they are built, or the games and modes of Layer 3.

Not statable at the pins:

* *Locating a rate* (README 1.3(c)): if some element of slice `i` of a stage is nonzero and lies
  in `Ge(a) ∩ Le(b)`, then slice `i` is at some rate `r` with `a ≤ r ≤ b`. It needs stages with
  their slices, admissible sums and high cuts (PressureLawsAndTaggedPacketsPartV 2.3(d)), which
  rest on scenes, frames and cells (PressureLawsAndTaggedPackets 1.1), tripods datums and actions
  of a scene with cuts and ceilings (PressureLawsAndTaggedPacketsPartV 2.3(a)–(c)), and the ports
  `Ge` and `Le` with rates (PressureLawsAndTaggedPacketsPartV 2.3(e)).
* *The three regimes of the selector* (README 2.7(c)): for a knife `(t, η)` and a point `p` of
  rate `r`, the selector of `(x, y)` is `s_p(xy)` when `x ∈ Gt((t + η)r)`, `0` when
  `x ∈ Lt((t − η)r)`, and `s_p(scan_N(x, y))` in between. Besides the carriers above it needs
  points and markers (PressureLawsAndTaggedPacketsPartV 2.3(e)); the selector itself is built
  from boxes and high cuts on the spindle axis of a stage.
* *Recipes realise the selector* (README 2.8(b)): for positive `x, y` and a recipe of scatters
  and ranges on the spindle axis, the sum of the high cuts of the products of bins at the
  thresholds of their pairs realises the selector for all large `N`. It needs the carriers of
  2.7(c) and the rooted elements and slopes of PressureLawsAndTaggedPacketsPartV 2.3(e).
* *The selector move* (README 3.12(c)): in a live game over a field `K`, for a mode `z` with fuel
  `C`, a knife `(t, η)`, `g ≥ 32` with `e^(−g) ≤ η` and signals of widths `a` and `b` in `z`, one
  buys at budget `e^(−g)` a signal of width `a + b + Cg` that realises their selector at every
  watch. Besides the carriers of 2.7(c) it needs watches, games, `Win`, `Get` and live games
  (PressureLawsAndTaggedPacketsPartV 2.4), and the modes, admissible values and digit expansions
  of a field, which README 3.11 states for every field and which for a number field are those of
  PressureLawsAndTaggedPacketsPartV 4.8(b).

No weakened or bounded substitute is stated in their place. The arithmetic of knives (the grid
and the thresholds, README 2.7(a)) and of the selector on small integer signals (README 3.10) are
lemmas of the README, not headline theorems.
-/

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI
