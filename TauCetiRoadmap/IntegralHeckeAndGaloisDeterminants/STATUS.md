<!--tauceti-status:v1 {"roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"full Amitsur expansion, scalar extension, Vaccarino, χ law and Cayley–Hamilton, ℚ/(2d)! comparisons, descended C-valued law, mixed continuity, projective/Azumaya, §0.7","state":"partial"},{"id":"Layer 3a","state":"done"},{"id":"Layer 1","remaining":"Cayley–Hamilton ideal and algebras, semisimple and henselian reconstruction, determinant reducibility, coefficient descent, GL reconstruction","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3b","state":"untouched"},{"id":"Layer 4","remaining":"group-algebra coefficient change, compact and quotient-ideal gluing, compatible quotient data, inverse-limit determinant and the interpolation theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"91e7ff54acdac1020394734e9dc01c30cbe29cfa48838420a6d69b5b5d3bfd11","roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: IntegralHeckeAndGaloisDeterminants

This file documents the status of the IntegralHeckeAndGaloisDeterminants roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3a, the Hecke polynomial and multiplier conventions, is done. Layer 0 is well along, now including trace-is-pseudocharacter, but lacks scalar extension, Amitsur's full expansion, Vaccarino, Cayley–Hamilton and §0.7. Layer 4 has Frobenius uniqueness and quotient refinement. Layer 1 has only generalized-matrix-algebra infrastructure. Layers 2, 3b, 5 and 6 have not begun.

### Named results

- **The trace of a determinant is a pseudocharacter.** Over any commutative ring, with no hypothesis on `d!`, the trace of a `d`-dimensional determinant satisfies the `S_{d+1}` pseudocharacter identity (Chenevier, Lemma 1.12(iii); [`Determinant.isPseudocharacter_trace`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Pseudocharacter.html#TauCeti.Determinant.isPseudocharacter_trace)).
- **The multilinear Amitsur formula.** The coefficient of `X₀⋯Xₙ₋₁` in `D(1 + ∑ Xᵢrᵢ)` is the signed sum over `Sₙ` of products of traces along cycles ([`Determinant.coeff_rid_toFun_one_add_sum_X_tmul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Pseudocharacter.html#TauCeti.Determinant.coeff_rid_toFun_one_add_sum_X_tmul)).
- **Uniqueness from Frobenius density.** Two continuous determinants on a group, valued in a Hausdorff ring, are equal if their characteristic polynomials agree at every Frobenius element and the conjugates of those elements are dense. No compactness is assumed ([`Determinant.eq_of_charpoly_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Continuous.html#TauCeti.Determinant.eq_of_charpoly_frobenius)).
- **Continuity is openness of the kernel.** Over a discrete ring, a determinant on a compact group is continuous iff it is pulled back from a finite quotient `A[G ⧸ H]` (Chenevier, Lemma 2.33; [`Determinant.isContinuous_iff_exists_openNormalSubgroup_ker_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Group.html#TauCeti.Determinant.isContinuous_iff_exists_openNormalSubgroup_ker_le)).
- **Geometric-Frobenius dual-spin conversion.** If a four-dimensional determinant has the monic `GSp₄` spin polynomial at `g`, then its contragredient, suitably twisted, has the dual-spin polynomial there (BCGP, Lemma 1.8.28; [`Determinant.charpoly_twist_dual_eq_gsp4DualSpinPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GSp4/SpinPolynomial/Determinant.html#TauCeti.Determinant.charpoly_twist_dual_eq_gsp4DualSpinPolynomial)).

### Notable definitions and infrastructure

- **Chenevier determinants** ([`Determinant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant.html#TauCeti.Determinant)) are closed under products, restriction, twists and the contragredient. They push down to quotients through any ideal inside their [kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Kernel.html#TauCeti.Determinant.ker), which is the largest such ideal.
- **Refinement of the group quotient** ([`Determinant.refineQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Refine.html#TauCeti.Determinant.refineQuotient)) pulls a determinant on `A[G ⧸ U]` back to `A[G ⧸ V]` for normal `V ≤ U`. It is injective, and its image is the determinants whose characteristic polynomial is constant on cosets of `U`. This lets the finite levels of an interpolation system share one group quotient.
- **The determinant coordinate ring** ([`CoordinateRing.algHomEquivDeterminant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/CoordinateRing.html#TauCeti.Determinant.CoordinateRing.algHomEquivDeterminant)) represents `d`-dimensional determinants. It is the starting point for the universal determinant, Vaccarino's theorem and the inverse-limit construction of Layer 4.

### Roadmap coverage

- **Layer 3a is done.** This covers the `GLₙ` Hecke polynomial with its conventions, and the `GSp₄` spin and dual-spin polynomials with the full multiplier identity.
- **Layer 0 is partial.** The following are in: products, restriction and twists; kernels and factorization; the coordinate ring; Newton identities, reconstruction from group words, trace injectivity, open-kernel continuity and the contragredient. So are trace-is-pseudocharacter, multilinear Amitsur and [coefficient integrality](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/CoefficientSubring.html#TauCeti.Determinant.coeff_rid_toFun_sum_X_tmul_mem). Missing:
  - scalar extension and the two-dimensional classification;
  - kernel base change;
  - the universal determinant and Vaccarino's theorem;
  - Amitsur's full Lyndon-word expansion;
  - the `ℚ` and `(2d)!` comparisons with pseudocharacters;
  - the law `χ` and Cayley–Hamilton;
  - the descended `C`-valued determinant;
  - mixed-map continuity;
  - projective and Azumaya determinants;
  - all of §0.7.
- **Layer 1 is partial only in a thin sense.** GMA data and reducibility ideals exist, along with rank-two pseudocharacter realizations through GMA data. Nothing yet covers Cayley–Hamilton ideals, reconstruction or determinant reducibility. A [Ribet's lemma](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Continuous/RibetLattice.html#TauCeti.exists_stable_lattice_nonsplit_reduction) over a henselian local ring exists; whether it discharges the classical Ribet lattice target is unclear.
- **Layer 4 is partial.** It has uniqueness from Frobenius density and quotient refinement.
- **Layers 2, 3b, 5 and 6 are untouched.**

## The frontier

- **Amitsur's full formula.** The multilinear coefficient is in. What remains is the Lyndon-word expansion of every mixed coefficient and its compatibility with scalar extension. Mixed-map continuity and Cayley–Hamilton wait on it.
- **The descended coefficient determinant** (Corollary 1.14). Integrality of every `D(∑ Xⱼ gⱼ)` over `C` is proved. What remains is the unique `C`-valued determinant extending to `D`. Compact coefficient-ring gluing in Layer 4.1 needs it.
- **Scalar extension of determinants.** `D ⊗ S` on `S ⊗ R` is still missing, and so is its group-algebra specialization `Determinant.IsCoefficientChange`. Coordinate-ring base change and every Layer 4 gluing statement depend on them.
- **Compatible quotient data and the inverse-limit determinant** (Layer 4.2). Refinement and the open-kernel criterion are in place. What remains is the quotient-limit ring, the compatible level data and the determinant they assemble into. These lead to `Determinant.existsUnique_interpolation`.
- **The characteristic polynomial law and Cayley–Hamilton.** What remains is the law `χ : R → R` and the identity `D(1 + χ_α·r) = 1`. It needs the full Amitsur formula and Vaccarino's theorem, and it opens the determinant side of Layer 1.
