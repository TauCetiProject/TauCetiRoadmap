<!--tauceti-status:v1 {"roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"§1.2 t-graded relative DG algebras, §1.3 relative divided-power forms on a simplex, §1.4 their pullbacks","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"}],"readme_sha":"16e25e8e3ba45fabca6e9f3938954221d294dd393595e3f9f8563cf2843ecc62","roadmap":"EllAdicHomotopyTypesAndWeights","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: EllAdicHomotopyTypesAndWeights

This file documents the status of the EllAdicHomotopyTypesAndWeights roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first target is established: §1.1, the rank-one divided-power coordinate, is in place, with its integral lattice, basis and rational comparison. The rest of Layer 1 (the t-grading, forms on a simplex and their pullbacks) has not appeared. Nothing in the material available to this first report shows work on Layers 2–8, and none of the four main theorems is close.

### Named results

- **The integral model of the rank-one divided power algebra** — over ℤ, the rank-one divided power algebra is the subring of ℚ[X] spanned by the polynomials Xⁿ/n!, with γₙ going to Xⁿ/n! ([`intEquivIntegralForm`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.intEquivIntegralForm)).
- **Base change of the coordinate lattice** — over any commutative ring R, the rank-one divided power algebra is R tensored with that integral lattice, so the integral picture carries over to every coefficient ring ([`integralFormEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.integralFormEquiv)).
- **The rational comparison** — over a ℚ-algebra the rank-one divided power algebra is the polynomial ring, with γₙ going to Xⁿ/n! ([`polynomialEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.polynomialEquiv)).
- **Independence of the divided powers in every characteristic** — the γₙ are linearly independent over every commutative ring, including rings where n! vanishes, so no basis element dies after base change to 𝔽ₚ ([`linearIndependent_dp_at_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.linearIndependent_dp_at_one)).
- **Maps out are determined by all the divided powers** — two algebra maps out of the rank-one algebra agreeing on every γₙ are equal ([`algHom_ext_dp_at_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.algHom_ext_dp_at_one)). The roadmap notes that agreement on γ₁ alone is not enough over general rings.

### Notable definitions and infrastructure

- **The divided-power basis** [`basisDpAtOne`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.basisDpAtOne) gives the free basis γₙ that later layers need to read off t-degrees and to state the triangular cohomology theorem.
- **The lifting map** [`liftRankOne`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.liftRankOne) builds an algebra map out of the rank-one algebra from any sequence satisfying the divided-power relations s₀ = 1 and sₘsₙ = C(m+n, m)·sₘ₊ₙ. This is the tool for writing down coordinate maps such as the pullbacks of §1.4.
- **The t-multiplication rule** tγₙ = (n+1)γₙ₊₁, proved in any divided power algebra ([`dp_one_mul_dp`](https://taucetiproject.org/docs/TauCeti/RingTheory/DividedPowerAlgebra/RankOne.html#DividedPowerAlgebra.dp_one_mul_dp)), governs the t-stabilization of Layers 2 and 3.

### Roadmap coverage

Layer 1 is partial: §1.1 meets every law the roadmap lists for it, and §§1.2–1.4 have not appeared. These are the bigraded commutative DG algebras, the relative forms Γ_R(L)⊗Λ_R(L/R·diag) on a simplex, and their pullbacks. Layer 0 mostly fixes interfaces supplied by other roadmaps (the commutative DG predicates and Sullivan models), and its state is not established here. Layers 2–8 show no work in the available evidence. Layers 2 and 3 rest directly on the unfinished parts of Layer 1, so they very likely have not begun, but this first report cannot confirm it for any layer beyond Layer 1.

## The frontier

- **§1.2, t-graded relative DG algebras** — the bigraded direct sum of modules Ω_n^p, with a differential of bidegree (+1,0), Koszul-signed products adding both degrees, and an R{t}-action matching the coordinate just built. It needs Layer 0's commutative DG interface.
- **§1.3, relative forms on a simplex** — Γ_R(L)⊗Λ_R(L/R·diag) with the divided-power derivation dγ_r(x) = γ_{r−1}(x)·dx. Only dt is killed, never t − 1, and the target is the base-change isomorphism Ω(σ,ℤ)⊗R ≃ Ω(σ,R). For one vertex this is exactly the algebra R{t} now in place.
- **§1.4, pullback along arbitrary maps of finite sets** — this includes non-injective maps, which need the divided-power addition formula γ₂(x₀+x₁) = γ₂(x₀) + x₀x₁ + γ₂(x₁). Together with §1.3 it yields the simplicial algebra of forms.
- **Layer 2, the triangular integral cohomology theorem** — forms on a simplicial set, with cohomology H^p(X,R)·γₙ in t-degree n ≥ p and zero below. It is blocked on all of Layer 1.
