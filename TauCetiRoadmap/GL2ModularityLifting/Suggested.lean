module

public import Mathlib

/-!
# GL₂ modularity lifting: target signatures

`README.md` is the roadmap; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti.

No headline result is stated here. The odd-involution field descent of §0.1 is proved at the
pinned Tau Ceti, existence by
`TauCeti.exists_continuous_isSemisimpleRepresentation_character_eq_of_odd_involution` and
uniqueness by `Representation.nonempty_equiv_of_character_eq_of_odd_involution`, so it is not
restated. The soluble prescribed-completion lemma of §1.7 (Clozel–Harris–Taylor, Lemma 4.1.2)
is imported from ClassicalSerreModularity, which states it, and is not restated here.

The other headline results require arithmetic objects absent from the pins:
* Layer 0's completion and trace/deformation comparisons use the supplied Cayley–Hamilton
  algebra, generalized matrix algebra and representing pseudodeformation-ring carriers.
* Layers 1–4's arithmetic patching, support, finiteness and integral or generic-fibre `R = T`
  use global and local deformation rings, definite quaternionic Hecke modules and their
  Hecke–Galois datum.
* Layers 5–6's Khare–Wintenberger, Kisin and Fontaine–Laffaille lifting theorems over
  totally real fields, and the potentially semistable weight-two case of KW I Theorem 4.1(2),
  need p-adic Hodge conditions and the Galois representations attached to classical and
  Hilbert eigenforms.
* Layers 7–11's regular de Rham, dyadic, residually reducible and ordinary-three lifting
  results additionally use the Breuil–Mézard cycles, completed cohomology and Pan's
  pseudodeformation spaces needed to express their LL/CC hypotheses.
* Layer 12's congruence and family transfer results need those lifting predicates, the
  automorphic Galois attachment and the shared raw compatible-system carrier with its
  rank-two family view and good Frobenius polynomials.
* The Galois-rank and reducible-locus consequences of §10.7a need the pro-p
  class-field and pseudodeformation objects.
These results have no signatures here.
-/

@[expose] public section

namespace TauCetiRoadmap.GL2ModularityLifting

end TauCetiRoadmap.GL2ModularityLifting
