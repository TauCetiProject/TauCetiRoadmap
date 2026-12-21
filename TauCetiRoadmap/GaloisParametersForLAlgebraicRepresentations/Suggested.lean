module

import Mathlib.GroupTheory.SemidirectProduct
import TauCeti.GroupTheory.CrossedCocycle.Continuous
import TauCeti.GroupTheory.CrossedCocycle.Splitting
import TauCeti.RepresentationTheory.PeriodRing.FixedBasis

/-!
# Local conditions on Galois parameters for L-algebraic representations: target signatures

**This file is not the roadmap and is not exhaustive.** The roadmap is `README.md`.
This file is for headline statements that can be expressed using the pinned Mathlib
and Tau Ceti, with proofs left as `sorry`. None of the following five statements can
yet be expressed on those carriers.

* **§6.1, association of a Galois section to an automorphic representation.**
  The pin gives `SemidirectProduct`, `TauCeti.CrossedCocycle.semidirectHomEquiv`
  and `TauCeti.CrossedCocycle.continuousSubMulAction`. It lacks the pinned dual with
  its action for a given connected reductive group, hence the Galois-form L-group
  and its localizations of §§1.1–1.2. It also lacks the factored automorphic
  subquotient and the local L-algebraicity predicate of §§2.1–2.2. The conjunction
  needs the actual three relations of §§3.2, 4.2 and 5.2.
* **§7.1, independence of presentation.** The general space of automorphic forms
  with its commuting actions, its irreducible admissible subquotients and their
  restricted tensor presentations are missing. These are the two presentations
  compared by Flath factorization.
* **§7.2, normalized Satake comparison.** This requires the spherical representation
  of a reductive local group, the normalized Satake transform for its hyperspecial
  subgroup, the relative dual torus and the unramified L-parameter of §§3.1–3.2.
  A Hecke eigenvalue alone does not specify the comparison of Weil homomorphisms.
* **§7.3, real packet comparison.** The pin lacks the Harish-Chandra modules and
  real parabolic induction of the packet relation, and the real L-parameter of
  the group with its involution from the parameter dictionary.
* **§7.4, labelled Hodge–Tate comparison.** The pin supplies
  `Representation.periodComparison_surjective_iff_exists_basis` for a regular
  period ring. The comparison also needs the de Rham and Hodge–Tate realizations
  for the finite forms of §5.1, the Sen cocharacter in the algebraic image and
  the labelled infinitesimal class transported to the pinned dual of §1.3.

The global existence assertion of Buzzard–Gee, Conjecture 3.2.1, is outside these targets.
-/

namespace TauCetiRoadmap.GaloisParametersForLAlgebraicRepresentations

end TauCetiRoadmap.GaloisParametersForLAlgebraicRepresentations
