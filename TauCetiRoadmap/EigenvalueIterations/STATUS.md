<!--tauceti-status:v1 {"roadmap":"EigenvalueIterations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3: subspace iteration, the O(rᵏ) bound on the gap between Tᵏ W and the dominant subspace","state":"partial"},{"id":"Layer 2","remaining":"2.2: the directed-gap tangent bound for subspace iteration with an orthonormal eigenbasis","state":"partial"},{"id":"Layer 3","remaining":"the 𝕜-valued Rayleigh quotient and its quadratic error, the Kato–Temple bound, Rayleigh quotient iteration","state":"untouched"}],"readme_sha":"01f24895b2be8080d48e2f7ee6ebc88884626d8c92a8b6d0f0b7d1d116c66589","roadmap":"EigenvalueIterations","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EigenvalueIterations

This file documents the status of the EigenvalueIterations roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The vector iterations are in place: power iteration for a general complex operator, with its `O(rᵏ)` rate, and the exact tangent bounds for power iteration and one shifted inverse step under an orthonormal eigenbasis. Subspace iteration is missing in both its forms, and Layer 3 (Rayleigh quotients, Kato–Temple, Rayleigh quotient iteration) has not begun.

### Named results

- **Power iteration** — if `λ ≠ 0` is semisimple and every other eigenvalue has modulus below `r |λ|`, then `λ⁻ᵏ Tᵏ v` is within `C rᵏ` of a vector `u` in the eigenspace of `λ`, with `u ≠ 0` exactly when `v` has a component outside the other generalized eigenspaces ([`Module.End.exists_norm_inv_pow_smul_pow_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerIteration.html#Module.End.exists_norm_inv_pow_smul_pow_apply_sub_le); the plain convergence statement is [`Module.End.exists_tendsto_inv_pow_smul_pow_apply`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/PowerIteration.html#Module.End.exists_tendsto_inv_pow_smul_pow_apply)).
- **The tangent bound for power iteration** — with an orthonormal eigenbasis and every other eigenvalue of modulus at most `ρ |λ|`, the tangent of the angle between `Tᵏ v` and the eigenspace of `λ` is at most `ρᵏ` times that for `v`. The bound is stated multiplied out, so it needs no hypothesis that the projections are nonzero ([`LinearMap.norm_starProjection_mul_norm_pow_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/PowerIteration.html#LinearMap.norm_starProjection_mul_norm_pow_apply_sub_le)).
- **One step of shifted inverse iteration** — if the other eigenvalues lie at distance at least `δ` from `λ` and `|λ − σ| < δ`, then applying `(T − σ)⁻¹` multiplies that tangent by at most `|λ − σ| / (δ − |λ − σ|)`, with the junk-value convention when `σ` is an eigenvalue ([`ContinuousLinearMap.sub_mul_norm_starProjection_mul_norm_inverse_apply_sub_le`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/InverseIteration.html#ContinuousLinearMap.sub_mul_norm_starProjection_mul_norm_inverse_apply_sub_le)).

### Notable definitions and infrastructure

- **Dominant and subdominant subspaces** ([`Module.End.dominantSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Dominant.html#Module.End.dominantSubspace), [`Module.End.subdominantSubspace`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Dominant.html#Module.End.subdominantSubspace)) — these split the space along the circle `|μ| = α` into invariant, [complementary](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Dominant.html#Module.End.isCompl_dominantSubspace_subdominantSubspace) pieces, with `T` [invertible on the dominant piece](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Dominant.html#Module.End.isUnit_restrict_dominantSubspace) when `α > 0`. Both subspace-iteration targets are set up on this decomposition.
- **Spectral power bound** ([`LinearMap.exists_norm_pow_apply_le_of_hasEigenvalue`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/SpectralPower.html#LinearMap.exists_norm_pow_apply_le_of_hasEigenvalue)) — if every eigenvalue has modulus below `r`, then `‖Tᵏ x‖ ≤ C rᵏ ‖x‖`. This is the Gelfand-formula step that both rate theorems of Layer 1 use.

### Roadmap coverage

Layer 1 is partial: 1.1 (the dominant and subdominant subspaces with invariance, complementarity and invertibility) and 1.2 (power iteration, including the characterisation of when the limit is nonzero) are done, and 1.3 (subspace iteration in the gap) is not. Layer 2 is partial: 2.1 and 2.3 are done, and 2.2 (the subspace-iteration tangent bound through the directed gap) is not. Layer 3 is untouched: neither the `𝕜`-valued Rayleigh quotient, the Kato–Temple bound nor Rayleigh quotient iteration has landed.

## The frontier

- **Subspace iteration in the gap (1.3)** — prove `‖P_{Tᵏ W} − P_U‖ ≤ C rᵏ` for `U` the dominant subspace and `W` of the same dimension, disjoint from the subdominant one. The decomposition, the invertible restriction and the power bound are now available. What remains is the graph-subspace argument and the estimate of the gap between `U` and `(1 + Y) U` for small `Y`.
- **Subspace iteration tangent bound (2.2)** — the directed-gap inequality `s(Tᵏ W) √(1 − s(W)²) ≤ ρᵏ s(W) √(1 − s(Tᵏ W)²)` for an operator with an orthonormal eigenbasis. It relies on 1.1, which is done, and on Tau Ceti's angular operators and the exact directed gap of a graph subspace.
- **The Rayleigh quotient and its quadratic error (3.1)** — define the `𝕜`-valued `rayleigh T x` and prove `‖x‖² |rayleigh T x − λ| ≤ c ‖x − P_λ x‖²`. It uses only Mathlib, and it unblocks 3.3.
- **The Kato–Temple bound (3.2)** — independent of everything else here; Temple's lemma in an orthonormal eigenbasis is the whole route.
- **Rayleigh quotient iteration (3.3)** — the cubic local bound `t_{k+1} ≤ (2c/δ) t_k³`. The inverse-iteration step it needs (2.3) is done, so it waits only on 3.1.
