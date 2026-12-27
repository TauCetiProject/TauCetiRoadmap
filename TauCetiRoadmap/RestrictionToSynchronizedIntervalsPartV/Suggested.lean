module

public import Mathlib.Order.ModularLattice

/-!
# Restriction to synchronized intervals, part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, those headline theorems of the roadmap that are
statable there, each with `sorry`. None of them is, so this file declares nothing.

Not statable at the pins:

* *Descent* (README 1.1(c) and 1.2(b)): for a relation presenting X′ as the subquotient U/L,
  dim r(D) = dim(D ⊓ U) − dim(D ⊓ L), and for a map descending along two such presentations, its
  kernel is the image of ker f and its rank is dim f(U) − dim f(L) when f(U) ⊓ K ≤ f(L). It lacks
  length categories at a scale with their objects, elements at a precision, relations, maps and
  dimensions with values in the residue field R_G (HyperfiniteLengthCategoriesPartIII, with the
  scales and R_G of HyperfiniteLengthCategoriesPartII).
* *Cold balance* (README 1.5(b)): for plates with dim V(x) = unit·res x on widths, evaluations
  commuting with the cold restrictions and with the inclusions of sections, and the joint
  evaluation of every G-small legal family of pairwise apart live slots onto at the widths whose
  residue is the residue sum of their fine lengths, the rank of the joint evaluation of every such
  family at every width x is unit·min(res x, Σ_i res μ_(s_i)). It lacks, beyond these, slots and
  their fine lengths (RestrictionSpacesOfStations), and station plates with their sections,
  evaluations and residue sums (RestrictionSpacesOfStationsPartII,
  HyperfiniteLengthCategoriesPartII).
* *Exact balance* (README 2.8(f)): for rooted plain plates, a synchronized cut U and
  0 ≤ x ≤ ledge, the arc projection maps the binding into itself, onto a subobject of dimension
  B·mass(U)·res x·res share(p, a, b). It lacks, beyond these, rolling actions and free bars
  (RestrictionSpacesOfStations), the pages, arcs and windows of plates
  (RestrictionSpacesOfStationsPartII), and synchronized cuts and rooted plates
  (RestrictionSpacesOfStationsPartIII).
* *Slot bindings* (README 2.9(c) and 2.10(d)): the slot bindings are free bars of mass
  mass(U)·res μ_s and form radial families along carved slots. It lacks the same carriers as the
  exact balance, with the radial views of RestrictionSpacesOfStations.

None of these carriers is in Mathlib or Tau Ceti at the pins, and this file imports no roadmap's
file. No weakened substitute, special case or data definition is stated in their place.
-/

namespace TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartV

end TauCetiRoadmap.RestrictionToSynchronizedIntervalsPartV
