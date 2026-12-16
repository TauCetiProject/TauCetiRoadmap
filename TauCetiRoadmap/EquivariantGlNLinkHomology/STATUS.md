<!--tauceti-status:v1 {"roadmap":"EquivariantGlNLinkHomology","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 monic-polynomial bijection, §1.2 changes of variable, §1.3 trace/higher labels/repeated roots, §1.5 complexes over foam disk categories","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"88ff0750f92dfc8f644b8de20c83dd32fc15d35f47c1b8b872c1330a574080af","roadmap":"EquivariantGlNLinkHomology","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: EquivariantGlNLinkHomology

This file documents the status of the EquivariantGlNLinkHomology roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 1 has begun, and it is partial. The split separable case of the circle algebra decomposition is proved for `1`-labelled circles, and the Foams roadmap supplies the universal circle algebras and their specializations. Layers 2–7 have not begun: the colored tangle complexes, invariance, the split deformation theorem, the spectral sequences and the filtration invariants all need the foam 2-category and disk categories, which the tree does not yet hold.

### Named results

- **The split separable circle algebra**: if `P` is a product of distinct linear factors whose roots have unit differences, then evaluation at the roots is an `R`-algebra isomorphism `R[x]/(P) ≅ Rᴺ`. This holds over every commutative ring ([`IsSplitSeparable.evalAlgHom_bijective`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SplitSeparable.html#TauCeti.IsSplitSeparable.evalAlgHom_bijective), with the isomorphism [`IsSplitSeparable.equivPi`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SplitSeparable.html#TauCeti.IsSplitSeparable.equivPi)).
- **The Lagrange idempotents of a split separable circle**: the idempotents at the roots form a complete orthogonal system, and `x` acts on the idempotent at `λ` as the scalar `λ` ([`completeOrthogonalIdempotents_idempotent`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SplitSeparable.html#TauCeti.IsSplitSeparable.completeOrthogonalIdempotents_idempotent), [`root_mul_idempotent`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SplitSeparable.html#TauCeti.IsSplitSeparable.root_mul_idempotent)).
- **The Chinese remainder theorem for roots with unit gaps**: for any finite family of roots whose pairwise differences are units, the root algebra of `∏ (x − rᵢ)` is a product of copies of `R` ([`AdjoinRoot.equivPiOfPairwiseIsUnitSub`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/ChineseRemainder.html#AdjoinRoot.equivPiOfPairwiseIsUnitSub)). The companion decomposition for pairwise coprime moduli is [`AdjoinRoot.equivPiOfPairwiseCoprime`](https://taucetiproject.org/docs/TauCeti/RingTheory/AdjoinRoot/ChineseRemainder.html#AdjoinRoot.equivPiOfPairwiseCoprime), and it is the input the repeated-root case needs.

### Notable definitions and infrastructure

- **Specialization of the equivariant circle algebra**: Foams' [`CircleAlgebra.baseChangeEquiv`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/Specialization.html#TauCeti.CircleAlgebra.baseChangeEquiv) identifies the scalar extension of the universal circle algebra along any coefficient map with its specialized presentation. A graded, monoidal version is [`monoidalBaseChangeIso`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/GradedSpecialization.html#TauCeti.CircleAlgebra.Specialization.monoidalBaseChangeIso). On circles, this is the base-change principle of §1.1. The `1`-labelled circle is identified with the quotient by the monic characteristic polynomial through [`singleLabelEquiv`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/SingleLabel/Basic.html#TauCeti.CircleAlgebra.singleLabelEquiv).
- **The universal rank-two pair, in Foams' coordinates**: the relation [`x² = e₁x − e₂`](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/RankTwo.html#TauCeti.CircleAlgebra.RankTwo.x_sq), together with the basis `(1, x)`, a perfect sphere trace and the [coproduct](https://taucetiproject.org/docs/TauCeti/KnotTheory/Foam/CircleAlgebra/RankTwo.html#TauCeti.CircleAlgebra.RankTwo.comul_apply). This is the content of §1.4 before the change of variable to `h`, `t`.
- **Gaussian elimination**: Gaussian elimination exists as a contraction of a based differential module, [`LinearMap.gaussianEliminationContraction`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Contraction/Linear/GaussianElimination.html#LinearMap.gaussianEliminationContraction). It also exists for mapping cocones in an additive setting, as [`gaussianEliminationHomotopyEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/HomotopyCategory/MappingCocone/GaussianElimination.html#CochainComplex.mappingCocone.gaussianEliminationHomotopyEquiv). These are the ingredients for the general additive-category lemma of §1.5.

### Roadmap coverage

Layer 1 is partial:

- §1.3 is done only for the split separable `1`-labelled circle.
- §1.4 is present in Foams' `e₁, e₂` coordinates.
- §1.1 has base change of circle algebras but not the bijection between ring maps `Λ_N → R` and monic polynomials of degree `N`.
- §1.2 (changes of variable) has nothing.
- §1.5 has only the Gaussian elimination ingredients above.

Layers 2–7 (tangle complexes, invariance, symmetries and reduced homology, split specializations, spectral sequences, filtration invariants) are untouched. A search of the tree found no colored tangle complexes, no Gornik or Lee theorem, and no filtration invariants.

## The frontier

- **Finish §1.3**: three parts are still to prove.
  - The trace formula `ε(e_λ) = ∏_{μ≠λ} (λ − μ)⁻¹`.
  - The repeated-root decomposition `R[x]/(P) ≅ ∏_λ R[x]/((x − λ)^{N_λ})` under unit gaps. The coprime Chinese remainder theorem above is ready for this.
  - The decomposition of the higher circle algebras `A_(a,P) ≅ R^{binom(Σ, a)}` by symmetric Lagrange idempotents, which needs Foams' `A_(a,N)` specialized along `P`.
- **The universal ring theorem (§1.1)**: the correspondence between ring maps `Λ_N → R` and monic degree-`N` polynomials, through the circle polynomial and its specialization.
- **Changes of variable (§1.2)**: the substitution `x ↦ x + a`, which is trace-preserving, and the rescaling `x ↦ cx`. Neither is in the tree.
- **The `h, t` form of rank two (§1.4)**: re-express Foams' rank-two pair with `h = e₁`, `t = −e₂`, and derive the rank-two split case from §1.3.
- **Complexes over the foam disk categories (§1.5) and everything after it**: this is blocked on the Foams roadmap's gl(N) foam 2-category and disk categories. Layers 2–7 all wait on it.
