import Mathlib

/-!
# Automorphic forms on reductive groups: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the
roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`. It
states none: the pinned Tau Ceti proves the headline of §2.1, and the others are not statable.

README §2.1's locally convex compact-finite density is proved at the pinned Tau Ceti as
`ContRepresentation.dense_gFiniteSubmodule_of_locallyConvexSpace`, for real or complex scalars,
any compact group and continuous orbit maps, and is not restated here. The pin also has the
orbit-span predicate `Representation.IsGFinite`, its submodule `Representation.gFiniteSubmodule`
and the Banach case `ContRepresentation.dense_gFiniteSubmodule`.
Local convexity is expressed on the underlying real space. The topology-free orbit-span
predicate, its submodule and the Banach density theorem that this extends are a
CompactGroups Layer 5 gap and are not restated here.

README §2.2 consumes the reductive centre and Harish-Chandra isomorphisms recorded as a
LieHighestWeight Layer 9 gap, with Layer 7's raw/dot and translated/ordinary invariant
conventions; they are not restated here.

The following headline theorems are not statable at the pins, because the named carriers
are absent:
* Layer 0's smoothing theorem needs the smooth adelic function and group Schwartz spaces.
* Layer 1's van Est isomorphism needs compatible Lie/group pairs and their all-degree
  relative cochain complex, together with smooth group cochains.
* The embedding, Langlands and archimedean GLₙ classifications and Casselman–Wallach
  equivalence in Layer 2 need Harish-Chandra modules, normalized smooth induction,
  real Weil parameters and smooth Fréchet representation categories. The general
  Dixmier–Malliavin theorem also needs Lie-group test functions and their integrated action.
* Layer 3's automorphic induction criterion and Flath factorization need the automorphic
  carrier, archimedean Hecke distribution algebra and restricted tensor products.
* Layer 4's cuspidal realization, GLₙ Whittaker theorem, SL₂ Fourier vanishing and Maass
  dictionary need the arithmetic quotient, cusp-form and Fourier/Hecke carriers.
* Layer 5's tempered cohomology range, Vogan–Zuckerman formula, Clozel purity, rationality
  and Galois conjugation need the compatible relative complex, cohomologically induced
  modules and cuspidal representations with their finite parts and algebraic coefficients.
* Layer 6's coherent discrete-series, limit, large-weight and Siegel-packet theorems need
  the Hermitian group datum, coherent cohomology and actual discrete occurrences.
* Layer 7's GL₁, GL₂ and definite-group dictionaries and transport theorems need the
  automorphic carrier and the common coefficient-valued level-form carrier.
-/

namespace TauCetiRoadmap.AutomorphicFormsOnReductiveGroups

end TauCetiRoadmap.AutomorphicFormsOnReductiveGroups
