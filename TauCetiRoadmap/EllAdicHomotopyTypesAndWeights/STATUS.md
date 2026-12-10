<!--tauceti-status:v1 {"roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"§1.2 t-graded relative DG algebras; §1.3 exterior factor, Leibniz extension, d²=0 and base change of simplex forms; §1.4 pullbacks","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"c7a298d89f474a3225edc90d9fcc1e33c649c71c0ae949d3b5df2a28fcca5e92","roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: EllAdicHomotopyTypesAndWeights

This file documents the status of the EllAdicHomotopyTypesAndWeights roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. §1.1, the rank-one divided-power coordinate R{t}, is complete. The divided-power derivation that §1.3 uses as its differential is now in place, but the simplex forms themselves, their t-grading (§1.2) and their pullbacks (§1.4) have not appeared. The available evidence shows no work on Layers 2–8, and none of the four main theorems is close.

### Named results

- **The integral model of the rank-one divided power algebra** — over ℤ, the rank-one divided power algebra is the subring of ℚ[X] spanned by the Xⁿ/n!, with γₙ going to Xⁿ/n! ([`intEquivIntegralForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.intEquivIntegralForm)).
- **Base change of the coordinate lattice** — over any commutative ring R, the rank-one algebra is R tensored with that integral lattice ([`integralFormEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.integralFormEquiv)).
- **The rational comparison** — over a ℚ-algebra the rank-one divided power algebra is the polynomial ring, with γₙ going to Xⁿ/n! ([`polynomialEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.polynomialEquiv)).
- **Independence of the divided powers in every characteristic** — the γₙ are linearly independent over every commutative ring, including rings where n! vanishes ([`linearIndependent_dp_at_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.linearIndependent_dp_at_one)).
- **The universal divided-power derivation** — every derivation of Γ_R(M) of the form γₙ₊₁(m) ↦ γₙ(m)·f(m) factors through the universal one d: Γ_R(M) → Γ_R(M)⊗M ([`liftBaseChange_compDer_dpDifferential`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Derivation.html#LinearMap.liftBaseChange_compDer_dpDifferential)).

### Notable definitions and infrastructure

- **The divided-power basis** [`basisDpAtOne`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.basisDpAtOne) gives the free basis γₙ that later layers need for reading off t-degrees and stating the triangular cohomology theorem.
- **The lifting map** [`liftRankOne`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.liftRankOne) turns any sequence satisfying the divided-power relations into an algebra map out of R{t}. It is the tool for writing down coordinate maps.
- **The divided-power derivation** [`dpDerivation`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/Derivation.html#DividedPowerAlgebra.dpDerivation) realizes dγ_r(x) = γ_(r−1)(x)·f(x) along any linear map f. Along a map that kills a submodule, it vanishes on that submodule's divided powers and is linear over them. Taking f to be the quotient L → L/R·diag kills dt while keeping t, which is the shape the §1.3 differential needs.

### Roadmap coverage

Layer 1 is partial. §1.1 meets every law the roadmap lists for it. In §1.3 only the degree-one differential on the divided-power factor exists: there is no exterior factor yet, no graded-Leibniz extension, no d² = 0, no quotient-by-dt comparison and no base-change isomorphism. §1.2 (t-graded relative DG algebras) and §1.4 (pullbacks) have not appeared. Layer 0 mainly fixes interfaces supplied by other roadmaps, and its state is not established here. Layers 2–8 show no work in the available evidence, and Layers 2 and 3 rest directly on the unfinished part of Layer 1.

## The frontier

- **§1.3, relative forms on a simplex** — form Γ_R(L)⊗Λ_R(L/R·diag) and extend the existing derivation by d(bar x) = 0 and the graded Leibniz rule. Then prove d² = 0, identify the result with the coordinate quotient by dt, and prove Ω(σ,ℤ)⊗R ≃ Ω(σ,R).
- **§1.2, t-graded relative DG algebras** — the bigraded direct sum of modules Ω_n^p, with a differential of bidegree (+1,0), Koszul-signed products adding both degrees, and an R{t}-action matching §1.1. It needs Layer 0's commutative DG interface.
- **§1.4, pullback along arbitrary maps of finite sets** — this includes non-injective maps, which need the addition formula γ₂(x₀+x₁) = γ₂(x₀) + x₀x₁ + γ₂(x₁). Together with §1.3 it yields the simplicial algebra of forms.
- **Layer 2, the triangular integral cohomology theorem** — forms on a simplicial set, with cohomology H^p(X,R)·γₙ in t-degree n ≥ p and zero below. It is blocked on the rest of Layer 1.
