<!--tauceti-status:v1 {"roadmap":"EffectiveCountsOfNumberFieldsAndClassGroupTorsion","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","remaining":"places with step normalisation, sizes, tangent spaces, log tangent norm, short families, rigid points, σ_X and growth scales; 2.4 and 2.8(v) are done","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.2, the classes of nearly equal real numbers","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"04b2e734f0a0188f9bc22e72bd72ab589be539f3bb2ea102f0fe58221d00f219","roadmap":"EffectiveCountsOfNumberFieldsAndClassGroupTorsion","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: EffectiveCountsOfNumberFieldsAndClassGroupTorsion

This file documents the status of the EffectiveCountsOfNumberFieldsAndClassGroupTorsion roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** One of the roadmap's two headline theorems is proved: small hypersurfaces cover no large grid (4.1). It rests on the relations of bounded degree and height of 2.4, which are also done. Most of the vocabulary layer, the short-tangent statement 𝒮, the second counting lemma, and the conditional count of rigid points in Layers 5 and 6 have not begun. The same goes for the counted objects of Layer 1.

### Named results

- **Small hypersurfaces cover no large grid** — Suppose every tuple of a set U ⊆ ℚ is a zero of a nonzero polynomial of total degree at most κ whose coefficients have height at most H ≥ 1. Then U is finite, and its size is bounded explicitly. This is the 4.1 headline, and Layer 6 needs it to count close rigid points ([`TauCeti.finite_and_ncard_le_of_small_hypersurfaces`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/SmallHypersurface.html#TauCeti.finite_and_ncard_le_of_small_hypersurfaces)).
- **Rationals of bounded height, counted** — There are at most (2⌊e^H⌋ + 1)² rationals of absolute logarithmic height at most H. This is the first step of the 4.1 route ([`TauCeti.finite_and_ncard_setOf_absLogHeight₁_rat_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/Counting.html#TauCeti.finite_and_ncard_setOf_absLogHeight₁_rat_le)).
- **Grid vanishing with a count** — Over an integral domain, a nonzero polynomial of degree at most D in each variable that vanishes on all of U^k forces U to be finite, with at most D elements ([`MvPolynomial.finite_and_ncard_le_of_eval_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Funext.html#MvPolynomial.finite_and_ncard_le_of_eval_eq_zero)).

### Notable definitions and infrastructure

- **Relations of bounded degree and height** — A point t ∈ F^τ has such a relation when it is a zero of a nonzero polynomial over F of total degree at most κ whose coefficients have height at most H. The API includes monotonicity, pulling back along injections of variables, and the empty tuple having no relation. This is the alternative (i) of 𝒮 and the hypothesis of 4.1 ([`TauCeti.HasRelationOfDegreeHeight`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Height/SmallHypersurface.html#TauCeti.HasRelationOfDegreeHeight)).
- **Counting polynomials with constrained coefficients** — The polynomials of total degree at most d with coefficients in a finite set Q number at most #Q^N, which bounds the set of small relations in 4.1 ([`MvPolynomial.finite_and_ncard_setOf_totalDegree_le_coeff_mem_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/RestrictTotalDegree.html#MvPolynomial.finite_and_ncard_setOf_totalDegree_le_coeff_mem_le)).
- **The tower inequality 2.8(v)** — Raising the top of a nonempty tower of twos by t absorbs a factor 2^t. This is the tower fact that the growth-scale arithmetic of 2.8 and 2.9 rests on, and it is already in the library ([`Nat.two_pow_mul_tower_le`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Tower.html#Nat.two_pow_mul_tower_le)).

### Roadmap coverage

Layer 4 is partial: 4.1 is done, and the classes of nearly equal real numbers (4.2) are still missing. Layer 2 is partial: 2.4 is done and 2.8(v) is present. I found nothing in the tree index for any of the following:
- the step-normalised places, their orders and steps (2.1);
- sizes and relations of size g (2.2);
- the tangent spaces 𝒯_g(y; S) (2.3);
- the log tangent norm and its lattice (2.5);
- short families (2.6);
- slow vectors and rigid points (2.7);
- σ_X (2.8);
- growth scales (2.9).

Layers 1, 3, 5 and 6 are untouched. Searches for the index of an automorphism on embeddings, the sets U(d, m), `ShortTangentStatement`, and the Layer 5 and 6 theorems found nothing.

## The frontier

- **Classes of nearly equal reals (4.2)** — This needs the map r ↦ (sign r, ⌊2R·log r⌋), its at most 18·Y·R values on abs(log r) ≤ Y, and the closeness bound within a class. It depends only on Mathlib, and it completes Layer 4.
- **Sizes, relations of size g and tangent spaces (2.2, 2.3)** — These are needed for `HasSizeOver`, `IsRelationOfSize` and `tangentSpaceOfRelations`, with the monotonicity, difference and restriction properties. Every later layer needs them, and they depend only on Mathlib's `MvPolynomial` and `pderiv`.
- **Places with the step normalisation and the log tangent norm (2.1, 2.5)** — These cover `placeOrd`, `placeStep` and `placeAbs` on Tau Ceti's places, then `logTangentNorm` with its simple-pole characterisation and lattice Λ_x. The absolute value at a prime and `Valuation.ord` that 2.1 uses are already in Tau Ceti.
- **Growth scales and σ_X (2.8, 2.9)** — These need the `GrowthScale` structure, the inequalities 2.8(i)–(iv) and the proof that σ_X is a scale. The tower fact 2.8(v) is already available, so this work is purely arithmetic.
- **The short-tangent statement as a proposition (3.1)** — `ShortTangentStatement` and its four elementary properties are needed. It needs short families (2.6) and tangent spaces (2.3). The roadmap itself plans no proof of 𝒮, so Layers 5 and 6 can only ever hold under it as a hypothesis.
