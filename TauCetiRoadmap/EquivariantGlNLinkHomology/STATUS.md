<!--tauceti-status:v1 {"roadmap":"EquivariantGlNLinkHomology","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 changes of variable; §1.3 trace formula, repeated roots, higher labels; §1.4 h,t form; §1.5 complexes over foam disk categories","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"0aa149010f3b5652007cca17af375cebf3f725214664b072e5c0c179c03eded8","roadmap":"EquivariantGlNLinkHomology","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: EquivariantGlNLinkHomology

This file documents the status of the EquivariantGlNLinkHomology roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has begun, and it is partial. The universal ring theorem (§1.1) is now proved, and so is the split separable decomposition of the `1`-labelled circle (§1.3). Layers 2–7 have not begun. The colored tangle complexes, invariance, the split deformation theorem, the spectral sequences and the filtration invariants all need the foam 2-category and its disk categories, and the tree does not yet hold them.

### Named results

- **The universal coefficient ring** — algebra maps `R[e₁, …, e_N] → S` correspond to monic polynomials of degree `N` over `S`, by taking the image of the circle polynomial. The inverse is `e_k ↦ (−1)ᵏ p_k` ([`coefficientSpecializationEquiv`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/Specialization.html#TauCeti.CircleAlgebra.coefficientSpecializationEquiv)). Specialization is compatible with further algebra maps ([`coefficientSpecialization_map`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/Specialization.html#TauCeti.CircleAlgebra.coefficientSpecialization_map)), and it is homogeneous exactly when each `p_k` has the degree of `e_k` ([`forall_map_mem_coefficientGrading_iff`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/Specialization.html#TauCeti.CircleAlgebra.forall_map_mem_coefficientGrading_iff)).
- **The split separable circle algebra** — if `P` is a product of distinct linear factors whose roots have unit differences, evaluation at the roots is an `R`-algebra isomorphism `R[x]/(P) ≅ Rᴺ`, over every commutative ring ([`IsSplitSeparable.evalAlgHom_bijective`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SplitSeparable.html#TauCeti.IsSplitSeparable.evalAlgHom_bijective)).
- **The Lagrange idempotents of a split separable circle** — the idempotents at the roots form a complete orthogonal system, and `x` acts on the idempotent at `λ` as the scalar `λ` ([`completeOrthogonalIdempotents_idempotent`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SplitSeparable.html#TauCeti.IsSplitSeparable.completeOrthogonalIdempotents_idempotent), [`root_mul_idempotent`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SplitSeparable.html#TauCeti.IsSplitSeparable.root_mul_idempotent)).
- **Vieta's formulas for coefficient systems** — specializing along a split polynomial `∏ (x − r_j)` sends `e_k` to the elementary symmetric function of the roots. This realizes the `U(1)ᴺ`-equivariant row of the table in §1.1 ([`coefficientSpecialization_prod_X_sub_C`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/Specialization.html#TauCeti.CircleAlgebra.coefficientSpecialization_prod_X_sub_C)).
- **The Chinese remainder theorem for roots with unit gaps** — for any finite family of roots whose pairwise differences are units, the root algebra of `∏ (x − rᵢ)` is a product of copies of `R` ([`AdjoinRoot.equivPiOfPairwiseIsUnitSub`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/ChineseRemainder.html#AdjoinRoot.equivPiOfPairwiseIsUnitSub)). The coprime-moduli version, [`AdjoinRoot.equivPiOfPairwiseCoprime`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/ChineseRemainder.html#AdjoinRoot.equivPiOfPairwiseCoprime), is the input the repeated-root case needs.

### Notable definitions and infrastructure

- **Specialization of the equivariant circle algebra**: Foams' [`CircleAlgebra.baseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/Specialization.html#TauCeti.CircleAlgebra.baseChangeEquiv) identifies the scalar extension of the universal circle algebra with its specialized presentation. Combined with the universal coefficient ring above, this makes every circle algebra in the roadmap's table a base change of the universal one.
- **The universal rank-two pair, in Foams' coordinates**: the relation [`x² = e₁x − e₂`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/RankTwo.html#TauCeti.CircleAlgebra.RankTwo.x_sq), with the basis `(1, x)`, a perfect sphere trace and the [coproduct](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/RankTwo.html#TauCeti.CircleAlgebra.RankTwo.comul_apply). This is the content of §1.4 before the change to `h`, `t`.
- **Gaussian elimination**: it exists for based differential modules ([`LinearMap.gaussianEliminationContraction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Contraction/Linear/GaussianElimination.html#LinearMap.gaussianEliminationContraction)) and, in an additive setting, for mapping cones ([`CochainComplex.mappingCone.gaussianEliminationContraction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/GaussianElimination.html#CochainComplex.mappingCone.gaussianEliminationContraction)). These are ingredients for the general lemma of §1.5; that lemma itself is not stated.

### Roadmap coverage

Layer 1 is partial:

- **§1.1 is done.** It is stated for `R`-algebra maps out of `R[e₁, …, e_N]`, with Foams' foam-degree grading instead of quantum degree.
- **§1.3 is done only for the split separable `1`-labelled circle.**
- **§1.4 is present only in Foams' `e₁, e₂` coordinates.**
- **§1.2 has nothing.**
- **§1.5 has only the Gaussian elimination ingredients.**

Layers 2–7 are untouched. A search of the tree found no colored tangle complexes, no foam disk categories, no Gornik or Lee theorem and no filtration invariants.

## The frontier

- **Finish §1.3**: three parts remain.
  - The trace formula `ε(e_λ) = ∏_{μ≠λ} (λ − μ)⁻¹`.
  - The repeated-root decomposition under unit gaps. The coprime Chinese remainder theorem is ready for it.
  - The decomposition `A_(a,P) ≅ R^{binom(Σ, a)}` of the higher circle algebras by symmetric Lagrange idempotents.
- **Changes of variable (§1.2)**: the substitution `x ↦ x + a`, with its automorphism of the coefficient ring and trace preservation, and the rescaling `x ↦ cx`. The universal coefficient ring now gives the language to state the induced automorphism.
- **The `h, t` form of rank two (§1.4)**: re-express Foams' rank-two pair with `h = e₁`, `t = −e₂`, and derive the rank-two cases of §§1.1–1.3 as corollaries.
- **The general Gaussian elimination lemma (§1.5)**: elimination of an isomorphism summand in a complex over any additive category, as a contraction, natural under additive functors.
- **Complexes over the foam disk categories (§1.5) and everything after it**: blocked on the Foams roadmap's gl(N) foam 2-category and disk categories. Layers 2–7 all wait on it.
