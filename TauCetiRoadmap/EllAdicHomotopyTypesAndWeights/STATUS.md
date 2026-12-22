<!--tauceti-status:v1 {"roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the full subcategory of commutative DG algebras and its localization at quasi-isomorphisms; supplied commutativity predicates not found","state":"partial"},{"id":"Layer 1","remaining":"§1.2 t-graded relative DG algebras; §1.3 exterior factor, Leibniz extension, d²=0 and base change of simplex forms; §1.4 pullbacks","state":"partial"},{"id":"Layer 2","remaining":"forms on simplicial sets, coefficient homotopy, the triangular cohomology theorem and rational stabilization","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"fca33af16e5d47f5539a68dbb3d08064d3167fd221009678b31630995875f4ce","roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: EllAdicHomotopyTypesAndWeights

This file documents the status of the EllAdicHomotopyTypesAndWeights roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two layers are partial. In Layer 0 the connectedness condition is done, but the localized category of commutative DG algebras is not. In Layer 1 the rank-one divided-power coordinate (§1.1) and the divided-power derivation are done, but the simplex forms are not. Nothing has begun on Layers 2–4, which rest on those forms, and the index does not show enough to judge Layers 5–8. None of the four main theorems is close.

### Named results

- **The integral model of the rank-one divided power algebra**: over ℤ the rank-one divided power algebra is the subring of ℚ[X] spanned by the Xⁿ/n!, with γₙ going to Xⁿ/n!. Over a ℚ-algebra it is just the polynomial ring ([`intEquivIntegralForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.intEquivIntegralForm), [`polynomialEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.polynomialEquiv)).
- **Independence of the divided powers in every characteristic**: the γₙ are linearly independent over every commutative ring, including rings where n! vanishes ([`linearIndependent_dp_at_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.linearIndependent_dp_at_one)).
- **The universal divided-power derivation**: every derivation of Γ_R(M) of the form γₙ₊₁(m) ↦ γₙ(m)·f(m) factors through the universal one, d: Γ_R(M) → Γ_R(M)⊗M ([`liftBaseChange_compDer_dpDifferential`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Derivation.html#LinearMap.liftBaseChange_compDer_dpDifferential)).
- **Quasi-isomorphism invariance of connectedness**: a DG map that is bijective on H⁰, in particular any quasi-isomorphism, preserves and reflects connectedness ([`isCohomologicallyConnected_iff_of_bijective_cohomologyMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/Connected.html#TauCeti.DGAlgHom.isCohomologicallyConnected_iff_of_bijective_cohomologyMap)).
- **Free algebras on positive generators are connected**: every DG algebra that is free graded-commutative on generators of positive degree is connected, so every Sullivan algebra is ([`isCohomologicallyConnected`](https://taucetiproject.org/docs/TauCeti/RingTheory/GradedAlgebra/FreeGradedCommutative/DG.html#TauCeti.IsFreeGradedCommutative.isCohomologicallyConnected)).

### Notable definitions and infrastructure

- **Cohomological connectedness**: [`IsCohomologicallyConnected`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/DG/Algebra/Connected.html#TauCeti.IsDGAlgebra.IsCohomologicallyConnected) requires R → H⁰(A) to be bijective and puts no condition on A⁰. This is the hypothesis a single minimal model needs. It is stated over any commutative ring, so it applies to the integral and ℓ-adic algebras too. It also identifies the polynomial interval as connected exactly in characteristic zero.
- **The divided-power derivation**: [`dpDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Derivation.html#DividedPowerAlgebra.dpDerivation) realizes dγ_r(x) = γ_(r−1)(x)·f(x) along any linear map f. It vanishes on the divided powers of a submodule that f kills, so taking f to be L → L/R·diag kills dt and keeps t. That is the differential §1.3 needs.
- **The rank-one lift**: [`liftRankOne`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.liftRankOne) turns any sequence satisfying the divided-power relations into an algebra map out of R{t}. Together with the basis of γₙ, it is the tool for writing down coordinate maps.

### Roadmap coverage

Layer 0 is partial. Connectedness is done. The supplied Sullivan carriers ([`IsMinimalSullivanAlgebra`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/RationalHomotopy/SullivanAlgebra.html#TauCeti.IsMinimalSullivanAlgebra)) are in the index. The index shows neither the full subcategory of commutative DG algebras nor its localization at quasi-isomorphisms, and the strict graded-commutativity and odd-square predicates that are to be supplied could not be found under recognizable names. Layer 1 is partial. §1.1 meets every listed law. §1.3 has only its degree-one differential on the divided-power factor: there is no exterior factor, Leibniz extension, d² = 0 or base-change isomorphism. §1.2 and §1.4 have not appeared. Layers 2, 3 and 4 are untouched. Their basic objects, forms on simplicial and pro-simplicial sets and A_ℓ(X), are built from the missing simplex forms, and searching the index finds none of them. For Layers 5–8, on Frobenius weights, model filtrations, rational descent, formality and fundamental groups, the index searched showed no roadmap work, and their state is not established here.

## The frontier

- **§1.3, relative forms on a simplex**: form Γ_R(L)⊗Λ_R(L/R·diag) and extend the existing derivation by d(bar x) = 0 and the graded Leibniz rule. Then prove d² = 0, identify the result with the coordinate quotient by dt, and prove Ω(σ,ℤ)⊗R ≃ Ω(σ,R).
- **§1.2, t-graded relative DG algebras**: the bigraded direct sum of Ω_n^p, with a differential of bidegree (+1,0), Koszul-signed products adding both degrees, and an R{t}-action matching §1.1.
- **§1.4, pullback along arbitrary maps of finite sets**: this includes collapses, which need γ₂(x₀+x₁) = γ₂(x₀) + x₀x₁ + γ₂(x₁). Together with §1.3 it yields the simplicial algebra of forms.
- **The rest of Layer 0**: the full subcategory of nonnegative commutative DG algebras and its localization at cohomology isomorphisms. This depends on the commutativity predicates promised by DerivedDeRhamCohomology §2.21.
- **Layer 2, the triangular integral cohomology theorem**: H^p of the forms in t-degree n is H^p(X,R)·γₙ for n ≥ p and zero below. It is blocked on the rest of Layer 1.
