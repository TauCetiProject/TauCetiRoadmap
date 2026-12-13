<!--tauceti-status:v1 {"roadmap":"CompressedSensingRecovery","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the per-set robust null space property with its comparison inequality (1.5) and the noisy l1 error bound (1.6)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"0ef99360110c67343609e520e6630fd8f4df19af75abd2c8c4e2acf549d88f5c","roadmap":"CompressedSensingRecovery","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: CompressedSensingRecovery

This file documents the status of the CompressedSensingRecovery roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the null space properties, is mostly done: the 2s lower bound, the stable null space property with its comparison inequality, the ℓ¹ stability of basis pursuit and the passage from exact recovery to stability are all proved. The per-set robust null space property and the noisy error bound that depends on it are still missing. Nothing has begun on Layers 2–6, which cover the ℓᵖ bounds, restricted isometry constants, random matrices, coherence and Gelfand widths.

### Named results

- **At least 2s measurements**: if a matrix has the null space property for every set of at most s coordinates and 2s ≤ N, it has at least 2s rows ([`Matrix.two_mul_le_of_hasRestrictedNullspace`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.two_mul_le_of_hasRestrictedNullspace)).
- **The stable comparison inequality**: for −1 ≤ ρ < 1, the stable null space property on S is equivalent to ‖z − x‖₁ ≤ (1 + ρ)/(1 − ρ)(‖z‖₁ − ‖x‖₁ + 2‖x_(Sᶜ)‖₁) whenever Az = Ax. This is wider than the roadmap's range 0 ≤ ρ < 1 ([`Matrix.hasStableNullspace_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.hasStableNullspace_iff)).
- **Stability of basis pursuit**: under the stable property for every set of at most s coordinates, each basis pursuit solution is within 2(1 + ρ)/(1 − ρ) times the best s-term ℓ¹ error of the true signal ([`Matrix.restrictedL1Norm_sub_le_of_hasStableNullspace`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.restrictedL1Norm_sub_le_of_hasStableNullspace)).
- **Stability comes free**: the plain null space property on a set already gives the stable property there with some constant 0 ≤ ρ < 1 ([`Matrix.exists_hasStableNullspace`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.exists_hasStableNullspace)).

### Notable definitions and infrastructure

- **The stable null space property** bounds ‖v_S‖₁ by ρ‖v_(Sᶜ)‖₁ on the kernel. It is the quantitative form of exact recovery, and the robust and ℓᵖ versions of later layers are built on it ([`Matrix.HasStableNullspace`](https://taucetiproject.org/docs/TauCeti/Statistics/HighDimensional/SparseRecovery/StableNullspace.html#Matrix.HasStableNullspace)).

### Roadmap coverage

Layer 1 is partial: sections 1.1 through 1.4 are proved, and 1.5 (the robust null space property per set, `HasRobustNullspaceAt`, with its comparison inequality) and 1.6 (the ℓ¹ error of quadratically constrained basis pursuit) remain. Layers 2 (ℓᵖ norms, Stechkin's bound and the ℓᵖ error bounds), 3 (restricted isometry constants and the 4/√41 theorem), 4 (Gaussian singular value tails and restricted isometry for random matrices), 5 (coherence, the Welch bound and orthogonal matching pursuit) and 6 (Gelfand widths and the s log(N/s) lower bound) are untouched. The supplier material they build on, the ℓ²-robust null space property and the restricted isometry property from high-dimensional statistics, is already in the library.

## The frontier

- **The robust null space property per set (1.5–1.6)**: what remains is to define the property with the measurement term τ‖Av‖, prove its comparison inequality, and derive the ℓ¹ error bound for noisy measurements. The stable comparison inequality just proved is the template.
- **ℓᵖ norms and Stechkin's bound (2.1–2.2)**: the restricted ℓᵖ norm and the tail bound ‖x_(Sᶜ)‖_q ≤ s^(1/q − 1)‖x‖₁. These depend only on the conventions and unlock the ℓᵖ comparison inequality of 2.3, which also needs 1.5.
- **The restricted isometry constant (3.1–3.3)**: define δ_s as a maximum of Gram deviations, prove that it agrees with the existing restricted isometry property, and prove near-orthogonality of disjoint supports and square-root lifting. All three lead into the 4/√41 theorem.
- **Coherence and the Welch bound (5.1–5.3)**: these need only the column map and the relative bound of the equiangular-lines roadmap, so they can proceed alongside Layers 2–3.
- **Random matrices and widths (Layers 4 and 6)**: these come later. They need Layer 3, Gaussian concentration from the low-rank approximation roadmap, and the Gaussian-comparison and Johnson–Lindenstrauss suppliers, whose status is not established here.
