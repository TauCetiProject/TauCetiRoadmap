<!--tauceti-status:v1 {"roadmap":"BernsteinKushnirenkoRootCounts","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Minkowski's theorem (1.2), multiadditivity and nonnegativity of the mixed volume (1.3), and the IsNonemptyPolytope predicate","state":"partial"},{"id":"Layer 2","remaining":"non-degeneracy and sparse-system definitions, curve selection and branches at infinity, update_mul and orders on a curve, 2.4–2.6","state":"partial"},{"id":"Layer 3","remaining":"all root counts: finiteness, genericity, Bernstein's bound and theorem, the non-degeneracy criterion, Kushnirenko","state":"untouched"}],"readme_sha":"841b8b6f9b38df52b650e54d233964d6ccec13a647a4e01d701aeb20fa5c63fc","roadmap":"BernsteinKushnirenkoRootCounts","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: BernsteinKushnirenkoRootCounts

This file documents the status of the BernsteinKushnirenkoRootCounts roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is about half done. The mixed volume has its diagonal value, its symmetry and polarization, but Minkowski's theorem, multiadditivity and nonnegativity are still open. Layer 2 has begun. It has the torus multiplicity and root counts, initial forms and branches, the initial-form lemma 2.1 and the first properties of multiplicities. None of Layer 3's root counts has begun.

### Named results

- **The diagonal of the mixed volume.** For a nonempty convex set `P`, `MV(P, …, P) = n! · vol P`, which is the normalization in which the root counts are the mixed volume itself. The statement uses `volume.real`, so it is the volume when `P` is bounded. ([`mixedVolume_const`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#TauCeti.mixedVolume_const))
- **Polarization.** Let a function be additive in each argument and invariant under permuting its family `h`, with values in any additive commutative group. Then `(#ι)!` times its value at `h` is the alternating sum of its diagonal values at the partial sums of `h`. This is the roadmap's 1.1 in greater generality. ([`factorial_nsmul_eq_sum_neg_one_pow_zsmul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Multilinear/Polarization.html#TauCeti.factorial_nsmul_eq_sum_neg_one_pow_zsmul))
- **The Nullstellensatz for Laurent rings.** Over an algebraically closed field, every maximal ideal of the Laurent ring in finitely many variables is the ideal of a point of the torus. ([`exists_eq_torusIdeal_of_isMaximal`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.exists_eq_torusIdeal_of_isMaximal))
- **Finiteness of multiplicities.** Over an algebraically closed field, a system with finitely many common zeros on the torus has finite multiplicity at every point. Its root count is then finite and equals the isolated count. ([`torusMultiplicity_ne_top_of_finite`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.torusMultiplicity_ne_top_of_finite), [`isolatedTorusRootCount_eq_torusRootCount_of_finite`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.isolatedTorusRootCount_eq_torusRootCount_of_finite))
- **Initial forms along a branch.** Suppose a branch kills a Laurent polynomial. Then the polynomial's initial form for the branch's weight vanishes at the branch's leading coefficients. Layer 3 uses this to turn zeros escaping to infinity into zeros of an initial system. ([`aeval_initialForm_eq_zero_of_branch`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Branch.html#TauCeti.LaurentRing.aeval_initialForm_eq_zero_of_branch))

### Notable definitions and infrastructure

- **The mixed volume.** It is the inclusion–exclusion sum over Minkowski sums of subfamilies, defined for all subsets of `Fin n → ℝ`, the same carrier as Newton polytopes. ([`mixedVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#TauCeti.mixedVolume))
- **Multiplicities and root counts on the torus.** The multiplicity is a length in `ℕ∞` of a local ring modulo the system. The root count sums multiplicities over the torus, and the isolated count drops the infinite ones. Bernstein's bound and theorem will be stated in these terms. ([`torusMultiplicity`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.torusMultiplicity), [`torusRootCount`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.torusRootCount), [`isolatedTorusRootCount`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/TorusMultiplicity.html#TauCeti.LaurentRing.isolatedTorusRootCount))
- **Initial forms and branch weights.** The initial form keeps the terms of least weight and is multiplicative over a domain. The weight of a branch is the vector of orders of the images of the variables. ([`initialForm`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/InitialForm.html#TauCeti.LaurentRing.initialForm), [`branchWeight`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Branch.html#TauCeti.LaurentRing.branchWeight))

### Roadmap coverage

- **Layer 1** is partial, unchanged from before.
  - 1.0 has the mixed volume but no `IsNonemptyPolytope`.
  - 1.1 is done.
  - 1.2 (Minkowski's theorem) is untouched.
  - 1.3 has the diagonal and [symmetry](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/MixedVolume.html#TauCeti.mixedVolume_comp_perm), but not multiadditivity or nonnegativity.
- **Layer 2** is partial.
  - 2.0 has the torus ideal (shown maximal), the multiplicity, both root counts, initial forms and branch weights. A search of the tree finds no `IsBKKNondegenerate`, `IsProperlyNondegenerate`, `sparseSystem`, `IsPrimitiveVector` or `latticeMap`.
  - 2.1 is done.
  - 2.2 has only [`branchWeight_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/MvPolynomial/Laurent/Branch.html#TauCeti.LaurentRing.branchWeight_eq_zero_iff).
  - 2.3 has the vanishing criterion, finiteness and automorphism invariance, but not additivity in products or orders on a curve.
  - 2.4–2.6 (one-parameter families and the two facet formulas) are untouched.
- **Layer 3** is untouched: none of its named theorems is in the tree.

## The frontier

- **The rest of 2.3.** Two results remain. One is additivity of multiplicities when an equation is replaced by a product (`torusMultiplicity_update_mul`), by the README's Cohen–Macaulay route. The other is the formula for lengths through orders at the places of a curve (`length_quotient_eq_finsum_mul_ord`).
- **The rest of 2.2.** Two results remain: curve selection and the existence of a branch at infinity of nonzero weight on an infinite zero set. Both pass from places of function fields to branches through the [Laurent expansion at a place](https://taucetiproject.org/docs/TauCeti/FieldTheory/FunctionField/Place/Expansion/Laurent/Basic.html#TauCeti.Place.laurentSeriesExpansion).
- **The remaining 2.0 definitions.** BKK and proper non-degeneracy, sparse systems, lower faces, primitive vectors and lattice maps are all still missing. Tau Ceti's existing `IsNewtonNondegenerate` is a different, single-polynomial condition on Euler derivatives along faces, and it cannot replace them.
- **Minkowski's theorem (1.2).** It needs the polynomiality of volume (Mondal, Theorem D.8). Polarization is already in place to identify the coefficients as mixed volumes. Multiadditivity and nonnegativity then follow, and with them Layer 1 is complete.
- **Layer 3 root counts.** Finiteness under non-degeneracy, genericity, Bernstein's bound and theorem, the non-degeneracy criterion and Kushnirenko's theorem all remain. They depend on 2.4–2.6 and on Minkowski's theorem.
