<!--tauceti-status:v1 {"roadmap":"KLRAlgebras","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rank-n! basis of polynomials over symmetric ones, graded dimension, nilHecke faithfulness and matrix-algebra isomorphism, L(n), Kato's theorem","state":"partial"},{"id":"Layer 1","remaining":"the algebra R(nu) by generators and relations, its grading, anti-involution, symmetries, base change and rescaling in Q","state":"partial"},{"id":"Layer 2","remaining":"the action of R(nu) on Pol(nu), faithfulness, the basis theorem, straightening and the centre","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"e22bb87db5f9caea2474f0aad3d651b151cb543979e46b98935040d6f84e43a1","roadmap":"KLRAlgebras","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: KLRAlgebras

This file documents the status of the KLRAlgebras roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 (Demazure operators and the nilHecke algebra) is mostly built. Still missing are the freeness of polynomials over symmetric polynomials and the faithfulness and matrix-algebra description of the nilHecke algebra. Layers 1 and 2 have their parameters and polynomial crossing operators, but the KLR algebra itself is not yet defined. Nothing has landed for Layers 3–6.

### Named results

- **Demazure operators indexed by permutations** — the divided difference computed along a reduced word [depends only on the permutation](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Perm.html#TauCeti.demazurePerm_wordProd), these operators [multiply by the nilCoxeter rule](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Perm.html#TauCeti.demazurePerm_mul), and [non-reduced words act by zero](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Demazure/Perm.html#TauCeti.prod_map_demazureSymmetric_eq_zero), over any commutative ring.
- **Spanning for the nilHecke algebra** — the products of crossings along reduced words [span the nilHecke algebra over its dot subalgebra](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Spanning.html#TauCeti.NilHeckeAlgebra.span_range_dPerm). This is the spanning half of the basis theorem `{x^a ∂_w}`.
- **The nilCoxeter algebra has rank the order of the group** — for any Coxeter group, the nilCoxeter algebra is free with basis `T_w`, and its [rank is the order of the group](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/NilCoxeter/Algebra.html#CoxeterSystem.finrank_nilCoxeterAlgebra). This is the algebra `NCₙ` that appears in Layer 2's associated graded.
- **Surjectivity of the polynomial symmetrizer** — antisymmetrization divided exactly by the Vandermonde product [maps onto the symmetric polynomials](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Symmetrizer.html#TauCeti.symmetrizerLinear_surjective) over every commutative ring, and the [Vandermonde product divides antisymmetrization](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Symmetrizer.html#MvPolynomial.vandermonde_dvd_antisymmetrization) even when 2 is a zero divisor.
- **The braid defect in the polynomial representation** — the coloured crossing operators satisfy the [three-strand braid relation up to the defect](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/PolynomialBraid.html#TauCeti.KLR.polynomialCrossing_braid) given by the divided difference of `Q`, and [equal-colour crossings act by minus the divided difference](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/PolynomialBraid.html#TauCeti.KLR.polynomialCrossing_self).

### Notable definitions and infrastructure

- The [nilHecke algebra](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Basic.html#TauCeti.NilHeckeAlgebra), presented by dots and crossings with a universal property. It carries its [integer grading](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Grading.html#TauCeti.NilHeckeAlgebra.instGradedAlgebra) and a [polynomial representation](https://taucetiproject.org/docs/TauCeti/Algebra/NilHecke/Polynomial.html#TauCeti.NilHeckeAlgebra.polynomialRepresentation) into endomorphisms over symmetric polynomials. The faithfulness and matrix-algebra theorems will be stated against this representation.
- Rouquier's [KLR parameters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Parameters/Basic.html#TauCeti.KLR.Parameters) `tᵢⱼ`, `sᵢⱼ^(pq)`, with `Q`, its [braid polynomial](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/BraidPolynomial.html#TauCeti.KLR.Parameters.braidPolynomial) and a [homogeneous part](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Parameters/Homogeneous.html#TauCeti.KLR.Parameters.homogeneousPart) that deletes coefficients of the wrong weight. Together these supply every term in the relations of §1.1.
- The [universal coefficient ring](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/UniversalCoefficients.html#TauCeti.KLR.UniversalCoefficients) `ℤ[tᵢⱼ^(±1), sᵢⱼ^(pq)]`, of which every admissible parameter family is a [unique specialization](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/UniversalCoefficients.html#TauCeti.KLR.UniversalCoefficients.existsUnique_specialize). This is the base-change device the roadmap uses to work over arbitrary rings.

### Roadmap coverage

- **Layer 0 is partial.**
  - §0.1 is done except one item: `∂_(w₀)` equals the symmetrizer only in the three-variable check, though the symmetrizer itself is defined.
  - §0.2 has only first steps: adjoining one variable to `Λₙ` gives a [power basis of rank n](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/AdjoinVariable.html#TauCeti.symmetricVariablePowerBasis). The rank-`n!` basis, the graded dimension and the perfect pairing are absent.
  - §0.3 has the presentation, grading, polynomial representation and spanning. It lacks faithfulness, the isomorphism `NHₙ ≅ End_(Λₙ)(Polₙ)`, the centre, the idempotent decomposition, `L(n)` and Kato's theorem.
- **Layer 1 is partial.** The parameter data and universal coefficients exist. `R(ν)`, its grading, anti-involution, symmetries, base change and rescaling do not.
- **Layer 2 is partial.** Only ingredients have landed: the crossing operators with their braid defect, the nilCoxeter algebra, and the [linear independence of variable permutations](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/IndependentRenaming.html#TauCeti.linearIndependent_renameEquiv) over polynomial rings. There is no action of `R(ν)`, no faithfulness and no basis theorem.
- **Layers 3–6 are untouched.**

## The frontier

- **The nilHecke basis theorem** — spanning is proved. What remains is linear independence of `x^a ∂_w`, through the polynomial representation; the independence of permutation operators is already available. That gives faithfulness and then `NHₙ ≅ End_(Λₙ)(Polₙ)`.
- **`Polₙ` free of rank `n!` over `Λₙ`** — the one-variable power basis and the description of the stabilizer invariants have landed. The staircase-monomial basis still needs the induction along the tower of partial symmetric algebras.
- **`∂_(w₀)` is the symmetrizer** — both sides are defined. Only the `n = 3` instance is proved.
- **The KLR algebra `R(ν)`** — parameters, `Q`, the braid polynomial and universal coefficients are ready. The presentation by idempotents, dots and crossings is the next definition, followed by its grading for homogeneous parameters.
- **The polynomial representation of `R(ν)`** — the crossing operators and their braid defect are proved at the operator level. Assembling them into an action needs `R(ν)` first.
