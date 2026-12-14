<!--tauceti-status:v1 {"roadmap":"EigenvalueIterations","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.2: the directed-gap tangent bound for subspace iteration with an orthonormal eigenbasis","state":"partial"},{"id":"Layer 3","state":"done"}],"readme_sha":"01f24895b2be8080d48e2f7ee6ebc88884626d8c92a8b6d0f0b7d1d116c66589","roadmap":"EigenvalueIterations","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: EigenvalueIterations

This file documents the status of the EigenvalueIterations roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline iterations are proved: power iteration and subspace iteration for a general complex operator, and, under an orthonormal eigenbasis, Rayleigh quotient iteration and the Kato–Temple bound. Layers 1 and 3 are complete. Layer 2 lacks only the exact tangent bound for subspace iteration.

### Named results

- **Power iteration**: let `λ ≠ 0` be semisimple, with every other eigenvalue of modulus below `r |λ|`. Then `λ⁻ᵏ Tᵏ v` is within `C rᵏ` of a vector `u` in the eigenspace of `λ`, and `u ≠ 0` exactly when `v` has a component outside the other generalized eigenspaces ([`Module.End.exists_norm_inv_pow_smul_pow_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerIteration.html#Module.End.exists_norm_inv_pow_smul_pow_apply_sub_le)).
- **Subspace iteration**: let `W` have the dimension of the dominant subspace `U` at level `α > 0` and meet the subdominant subspace only in `0`, and let the small eigenvalues have modulus below `rα`. Then the gap between `Tᵏ W` and `U` is at most `C rᵏ` ([`Module.End.exists_projectionGap_map_pow_dominantSubspace_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/SubspaceIteration.html#Module.End.exists_projectionGap_map_pow_dominantSubspace_le)).
- **Local cubic convergence of Rayleigh quotient iteration**: take an orthonormal eigenbasis, eigenvalues within `c` of `λ` and the others at distance at least `δ`, and a starting tangent with `2c t₀² < δ`. Then the tangents satisfy `t_{k+1} ≤ (2c/δ) t_k³` and tend to `0` ([`ContinuousLinearMap.tanToEigenspace_rqiSeq_succ_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/RayleighQuotientIteration.html#ContinuousLinearMap.tanToEigenspace_rqiSeq_succ_le), with the limit in [`ContinuousLinearMap.tendsto_tanToEigenspace_rqiSeq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/RayleighQuotientIteration.html#ContinuousLinearMap.tendsto_tanToEigenspace_rqiSeq)).
- **The Kato–Temple bound**: for a symmetric operator, let `(a, b)` contain the Rayleigh quotient `R` of `x ≠ 0` and exactly one eigenvalue `λ`. Then `−ε²/(R − a) ≤ R − λ ≤ ε²/(b − R)`, where `ε` is the normalized residual. Temple's inequality is the key step ([`ContinuousLinearMap.kato_temple`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Spectral/KatoTemple.html#ContinuousLinearMap.kato_temple)).
- **Quadratic accuracy of the Rayleigh quotient**: under an orthonormal eigenbasis with every eigenvalue within `c` of `λ`, `‖x‖² |R(x) − λ| ≤ c ‖x − P_λ x‖²`. So the quotient's error is at most `c sin² θ` ([`ContinuousLinearMap.sq_norm_mul_norm_rayleigh_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Spectral/RayleighQuotient.html#ContinuousLinearMap.sq_norm_mul_norm_rayleigh_sub_le)).

### Notable definitions and infrastructure

- **Dominant and subdominant subspaces** ([`Module.End.dominantSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Dominant.html#Module.End.dominantSubspace), [`Module.End.subdominantSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Dominant.html#Module.End.subdominantSubspace)): these split the space along the circle `|μ| = α` into complementary invariant pieces, and `T` is invertible on the dominant piece. Both subspace-iteration statements are set up on this decomposition.
- **The `𝕜`-valued Rayleigh quotient** ([`ContinuousLinearMap.rayleigh`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Spectral/RayleighQuotient.html#ContinuousLinearMap.rayleigh)): `⟪x, T x⟫ / ‖x‖²` is complex for a normal operator, so it sees the numerical range that the real-valued quotient misses. For symmetric operators it agrees with the real-valued quotient, which is what the Rayleigh shift needs.
- **Rayleigh quotient iterates and the tangent to an eigenspace** ([`ContinuousLinearMap.rqiSeq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/RayleighQuotientIteration.html#ContinuousLinearMap.rqiSeq), [`ContinuousLinearMap.tanToEigenspace`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/RayleighQuotientIteration.html#ContinuousLinearMap.tanToEigenspace)): the unnormalized iterates follow `Ring.inverse`, so a shift that hits an eigenvalue gives `0`. The tangent is invariant under scaling, which lets the convergence statements ignore normalization.

### Roadmap coverage

- **Layer 1 is done**: 1.1 (the dominant and subdominant subspaces), 1.2 (power iteration with its `O(rᵏ)` rate) and 1.3 (subspace iteration in the gap) are all proved.
- **Layer 2 is partial**: 2.1 (the power-iteration tangent bound) and 2.3 (one shifted inverse-iteration step) are done, but 2.2 (the subspace-iteration tangent bound through the directed gap) is not.
- **Layer 3 is done**: 3.1 (the Rayleigh quotient and its quadratic error), 3.2 (the Kato–Temple bound) and 3.3 (Rayleigh quotient iteration) are proved. 3.3 is stated as two theorems instead of the README's combined `_and_tendsto` form.

## The frontier

- **Subspace iteration tangent bound (2.2)**: for an operator with an orthonormal eigenbasis, prove the directed-gap inequality `s(Tᵏ W) √(1 − s(W)²) ≤ ρᵏ s(W) √(1 − s(Tᵏ W)²)`, with `s` the directed gap to the dominant subspace. A search of the current tree finds nothing that realises it. Its prerequisites are all present: the dominant subspace, Tau Ceti's [angular operators](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/GraphSubspace.html#Submodule.IsAngularOperator) and the [directed gap of a graph subspace](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Projection/GraphSubspace.html#Submodule.IsAngularOperator.directedProjectionGap_graphSubspace_left). What remains is the graph-subspace argument with `X_k = Tᵏ|_{U⊥} X (Tᵏ|_U)⁻¹`. This is the last open target on the roadmap.
