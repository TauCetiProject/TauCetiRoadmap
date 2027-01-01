<!--tauceti-status:v1 {"roadmap":"BernsteinKushnirenkoRootCounts","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"curve selection, orders on a curve, sparseSystem/IsPrimitiveVector/latticeMap/minWeight/latticePolytope, and 2.4–2.6","state":"partial"},{"id":"Layer 3","remaining":"everything after 3.1: genericity, Bernstein's bound and theorem, the non-degeneracy criterion, Kushnirenko, positive-dimensional components","state":"partial"}],"readme_sha":"841b8b6f9b38df52b650e54d233964d6ccec13a647a4e01d701aeb20fa5c63fc","roadmap":"BernsteinKushnirenkoRootCounts","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: BernsteinKushnirenkoRootCounts

This file documents the status of the BernsteinKushnirenkoRootCounts roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. Minkowski's theorem and every listed property of the mixed volume are proved, for nonempty bounded convex sets. Layer 2 is mostly done. It still lacks curve selection, orders on a curve, a few definitions, and all of 2.4–2.6. Layer 3 has finiteness under non-degeneracy and nothing else. Bernstein's bound and theorem, the non-degeneracy criterion and Kushnirenko's theorem have not begun.

### Named results

- **Minkowski's theorem** — `n!` times the volume of `∑ cᵢPᵢ` with `cᵢ ≥ 0` is the sum, over ordered `n`-tuples of indices, of the products of the coefficients times the mixed volumes. It is proved for nonempty bounded convex sets. ([`factorial_mul_volume_sum_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume/Minkowski.html#TauCeti.factorial_mul_volume_sum_smul))
- **The mixed volume as an integral of mixed discriminants** — the mixed volume is the integral of the mixed discriminant of Hessians of convex functions at bounded distance from the support functions. This is the route Minkowski's theorem, [multiadditivity](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume/Minkowski.html#TauCeti.mixedVolume_update_add_smul) and [nonnegativity](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume/Minkowski.html#TauCeti.mixedVolume_nonneg) take, in place of Mondal's polynomiality of volume. ([`mixedVolume_eq_integral_mixedDiscriminant`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume/Minkowski.html#TauCeti.mixedVolume_eq_integral_mixedDiscriminant))
- **Finiteness under non-degeneracy** — over an algebraically closed field, a system satisfying Bernstein's non-degeneracy condition has finitely many common zeros on the torus. This is the roadmap's 3.1. ([`IsBKKNondegenerate.finite_setOf_aeval_eq_zero`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Zeros.html#TauCeti.LaurentRing.IsBKKNondegenerate.finite_setOf_aeval_eq_zero))
- **Initial forms along a branch** — when a branch kills a Laurent polynomial, the initial form for the branch's weight vanishes at the branch's leading coefficients. Combined with [branches at infinity](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Zeros.html#TauCeti.LaurentRing.exists_branchWeight_ne_zero_of_infinite), this is what turns escaping zeros into zeros of an initial system. ([`aeval_initialForm_eq_zero_of_branch`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Branch.html#TauCeti.LaurentRing.aeval_initialForm_eq_zero_of_branch))
- **Additivity of multiplicities in products** — for at most as many equations as variables, replacing one equation by a product adds the multiplicities at every point of the torus. ([`torusMultiplicity_update_mul`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.torusMultiplicity_update_mul))

### Notable definitions and infrastructure

- **The mixed volume** — inclusion–exclusion over Minkowski sums of subfamilies on `Fin n → ℝ`, normalized so that its [diagonal](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume/Basic.html#TauCeti.mixedVolume_const) is `n! vol P`. The root counts will be stated against it. ([`mixedVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume/Basic.html#TauCeti.mixedVolume))
- **Multiplicities and root counts on the torus** — the multiplicity is a length in `ℕ∞`, and the root counts sum it with or without the infinite points. Bernstein's bound and theorem will compare these counts with mixed volumes. ([`torusMultiplicity`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.torusMultiplicity))
- **Non-degeneracy and lower faces** — Bernstein's condition and proper non-degeneracy, with proper non-degeneracy [implying the former](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/BKKNondegenerate.html#TauCeti.LaurentRing.IsProperlyNondegenerate.isBKKNondegenerate) when there are enough equations. Lower faces of Newton polytopes are [the Newton polytopes of initial forms](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Newton/LowerFace.html#TauCeti.LaurentRing.lowerFace_newtonPolytope). These are the hypotheses of 3.2–3.6. ([`IsBKKNondegenerate`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/BKKNondegenerate.html#TauCeti.LaurentRing.IsBKKNondegenerate))

### Roadmap coverage

- **Layer 1** is done.
  - 1.1–1.3 are proved, on bounded convex sets rather than polytopes.
  - No `IsNonemptyPolytope` predicate was introduced; the general statements make it unnecessary.
- **Layer 2** is partial.
  - 2.0 has everything except `sparseSystem`, `IsPrimitiveVector`, the integer `latticeMap`, `minWeight` and `latticePolytope`. [`realLatticeMap`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Integer.html#TauCeti.realLatticeMap) exists.
  - 2.1 is done.
  - 2.2 lacks only curve selection.
  - 2.3 lacks only the formula for lengths through orders at the places of a curve.
  - 2.4–2.6 are untouched, apart from groundwork for 2.6: [volumes of cones in unimodular coordinates](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/Cone/Unimodular.html#MeasureTheory.Measure.volume_convexJoin_singleton_eq_of_isUnit_det).
- **Layer 3** is partial.
  - 3.1 is done.
  - 3.2–3.7 are not in the tree.

## The frontier

- **Curve selection (2.2).** What remains is `exists_branch_of_mem_zeroLocus_vanishingIdeal`: a parameter in the Zariski closure of the solvable parameters admits a branch killing the system. The route needs Chevalley's theorem and a place of a function field over the generic point of a curve. 3.2 and 2.4 depend on it.
- **Orders on a curve (2.3).** What remains is `length_quotient_eq_finsum_mul_ord`, which expresses a length as a sum of orders at the places of a curve centred at the point. It feeds 2.4 and 2.5.
- **The remaining 2.0 definitions.** Sparse systems and generic coefficients, primitive vectors, the integer lattice map, `minWeight` and `latticePolytope` are all still needed to state 2.5, 2.6 and 3.2.
- **The lattice facet formula for the volume (2.6).** The pyramid and cone volume lemmas are in place, but the formula `(n + 1) vol P = −∑ minWeight · vol(lowerFace)` is not. The README routes it through the Minkowski–Weyl theorem.
- **Bernstein's bound and theorem (3.3–3.5).** These wait on genericity of non-degeneracy (3.2), the one-parameter families of 2.4 and the facet formulas of 2.5–2.6. Minkowski's theorem, their Layer 1 input, is now available.
