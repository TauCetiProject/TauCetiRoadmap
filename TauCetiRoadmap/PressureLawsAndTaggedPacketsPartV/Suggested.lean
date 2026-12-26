module

import Mathlib.Order.Filter.Germ.Basic

/-!
# Pressure laws and tagged packets, part V: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions they need. None of the three headline theorems is statable at
the pins, so nothing is stated here; each remains a target of the README:

* the Ruzsa inequality for decks (README 1.2(e), with its form for a joint deck 1.2(g) and the
  bounds on the doubling defect 1.2(f)): for a flow satisfying the flow laws, decks `x`, `z` over
  an abelian group `A`, a deck `b` over an abelian group `B` and a homomorphism `φ : A → B`,
  `ent(x) + ent(φ(z) + b) ≤ ent(x + z) + ent(b − φ(x))`. It lacks flows, contexts with their
  costs and entropies, tests and the flow laws (PressureLawsAndTaggedPackets §§1.6–1.8), on which
  decks, their sums and their entropy are built (README 1.1 and 1.2(a)); neither pinned library has
  a flow.
* the germ stage (README 2.5(c)): for every action of a scene over a field `K` on a commutative
  `K`-algebra `A`, every tripods datum with line apartments and every family of partitions, the
  germs along an ultrafilter finer than the filter of large pairs form a stage over `K` into which
  `A` embeds. Mathlib has the germs (`Filter.Germ`) and the ultrafilters (`Ultrafilter.of`), and
  Tau Ceti the algebra structure on germs (`Filter.Germ.algebra`), but neither library has scenes,
  frames and cells (PressureLawsAndTaggedPackets §1.1), the actions of a scene, whose
  laws are those of the signal models of PressureLawsAndTaggedPackets §1.3, the tripods datum
  (ArithmeticTensorProductFormulaPartX §4.3) and the stages with their slices and high cuts
  (README 2.3); stating them here would be a long encoding of the README's definitions, not a
  carrier of the pinned libraries.
* the gate step from its premises (README 4.9(b)): the prism statement, Local, DigitSupply and
  Layouts give a constant `C ≥ 1` with engines of constant `C` for every setup with the pressure
  laws over a number field Galois over `ℚ`, on a scene with a tripods datum on seven axes. It lacks
  setups and desks, the pressure laws and engines (PressureLawsAndTaggedPackets §§1.9, 2.5 and
  2.10), the designs on which layouts are built (its §2.10), the prism statement
  (PressureLawsAndTaggedPacketsPartIII §3.7) and the layer structures of Local (its §4.10).

The budget rules of games (README 2.4(c)) are lemmas of the calculus, not headline theorems; a game
also needs stages, through its watches.
-/

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartV
