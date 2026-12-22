module

import Mathlib

/-!
# Igusa varieties and torsion concentration, Part II: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that can be stated against the pinned Mathlib and Tau Ceti and that the pins do
not prove, each with `sorry`. There are none, so it declares nothing.

The roadmap's end theorems are those of Caraiani–Scholze, *On the generic part of the cohomology
of compact unitary Shimura varieties* (Ann. of Math. 186 (2017)), with a form of them for the
unitary groups `U(V)` due to Liu–Tian–Xiao–Zhang–Zhu. Most of them are not statable at the pins:

* Galois representations attached to torsion Hecke eigensystems (CS17 Theorem 6.3.1(1)), middle
  degree concentration of the generic part (Theorem 6.3.1(2)), the main theorem (Theorem 1.1), and
  its integral and twisted-coefficient forms (Remarks 1.3 and 1.7.1) (README Layer 11). They need
  compact unitary PEL Shimura varieties `S_K` over the reflex field, their étale cohomology with
  torsion coefficients, and the action of the abstract spherical Hecke algebra `𝕋^S` on it. None
  of these carriers exists in Mathlib or Tau Ceti at the pins.
* Genericity forces the `μ`-ordinary Newton stratum (CS17 Theorem 5.5.7, Corollary 5.6.3), the
  Igusa trace identities and spectral expansions (Theorem 5.3.2, Lemma 5.5.1, Proposition 5.6.1,
  Corollary 5.6.2) (README Layers 9–10). They need Mantovan's Igusa varieties, the Kottwitz
  set `B(G, μ⁻¹)` of a reductive group over `ℚ_p`, Grothendieck groups of admissible
  representations of `J_b(ℚ_p)` and of adelic groups, and base change to `GL_n`. These are absent.
* Vanishing off the middle degree for the Shimura varieties `Sh(V, K)` of the unitary groups
  `Res_{F⁺/ℚ}U(V)` at an eigensystem decomposed generic at one split place, and the criterion
  for cohomological genericity that follows from it (Liu–Tian–Xiao–Zhang–Zhu, Invent. Math. 228
  (2022), Proposition D.1.3 and Corollary D.1.4; README §11.9). They need the Shimura varieties
  `Sh(V, K)`, their étale cohomology with torsion coefficients, and the abstract unitary Hecke
  algebra `𝕋^{Σ⁺}_N` acting on it. None of these exists at the pins.
* The auxiliary-pair condition (README §8.7), which needs the signature of a compact unitary
  PEL datum and the sets `S_i` of complex embeddings attached to `ι_p : ℚ̄_p ≅ ℂ` and to a place
  `u` of the imaginary quadratic subfield above `p`. The PEL datum is absent, and this file does
  not encode it ad hoc.

What is statable is the arithmetic input that turns the hypotheses of Theorem 1.1 into the
auxiliary-prime hypothesis of Theorem 6.3.1(2): existence of infinitely many decomposed generic
primes in the strong sense of CS17 Definition 1.9 (README §8.8, CS17 Remarks 6.3.2–6.3.3). The
pinned Tau Ceti proves both theorems of §8.8 for a representation of the Galois group of a finite
Galois extension `L/F` over any coefficient field, on its predicates
`MonoidHom.IsCompletelySplitStronglyGenericPrime` and `MonoidHom.IsStronglyGenericPrime`, the two
conditions of README §8.7. Part (a) is
`MonoidHom.IsCompletelySplitStronglyGenericPrime.infinite_setOf_isCompletelySplitStronglyGenericPrime`
and part (b) is `MonoidHom.IsStronglyGenericPrime.infinite_setOf_isStronglyGenericPrime_degree_one`.
A continuous representation `Gal(F̄/F) → GL_n(𝔽̄_ℓ)` has finite image in some `GL_n(k)` with `k`
finite and factors through such a `Gal(L/F)`, so these statements lose no generality. They are not
restated here.
-/

namespace TauCetiRoadmap.IgusaVarietiesAndTorsionConcentrationPartII

end TauCetiRoadmap.IgusaVarietiesAndTorsionConcentrationPartII
