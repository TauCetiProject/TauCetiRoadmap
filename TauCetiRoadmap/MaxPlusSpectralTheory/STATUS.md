<!--tauceti-status:v1 {"roadmap":"MaxPlusSpectralTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"eigenpairs, eigenvalues as cycle means, the maximum cycle mean as greatest eigenvalue, and the irreducible case","state":"untouched"},{"id":"Layer 3","remaining":"critical cycles and graph, spectral projector, and eigenvectors as combinations of critical columns of the Kleene plus","state":"untouched"},{"id":"Layer 4","remaining":"critical cyclicity, the cyclicity theorem, divisibility of periods by the cyclicity, and the convergence criterion","state":"untouched"}],"readme_sha":"7e99fa71d364f7943c78fbe01b5b77c87c6fc12edcb773c827c348748e9a30ee","roadmap":"MaxPlusSpectralTheory","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: MaxPlusSpectralTheory

This file documents the status of the MaxPlusSpectralTheory roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the max-plus product, powers and action, the heaviest-walk reading of powers, the pattern matrix, cycle means with the existence of the maximum cycle mean, and the Kleene plus. None of the spectral theory proper has begun. That covers the eigenvalue theorems (Layer 2), the critical graph and the eigenspace (Layer 3), and cyclicity and convergence (Layer 4).

### Named results

- **Existence of the maximum cycle mean** — if any closed walk has finite weight, the cycle means have a greatest element, attained on a cycle without repeated vertices and of length at most the number of indices ([`Matrix.exists_isGreatest_cycleMeans`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/MaximumCycleMean.html#Matrix.exists_isGreatest_cycleMeans)).
- **The maximum cycle mean as a diagonal formula** — the maximum cycle mean is the greatest of the normalized diagonal entries `(Aᵏ)ᵢᵢ / k` with `1 ≤ k ≤ n` ([`Matrix.isGreatest_normalized_mpPow_diagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/MaximumCycleMean.html#Matrix.isGreatest_normalized_mpPow_diagonal)).
- **Powers are heaviest walks** — entry `(i, j)` of the `k`-th max-plus power is the largest weight of a walk of length `k` from `i` to `j`, or `⊥` if there is none ([`Matrix.mpPow_apply`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Walk.html#Matrix.mpPow_apply)).
- **The Kleene plus is the heaviest positive walk** — when no closed walk has positive weight, the entries of `A⁺ = A ⊕ ⋯ ⊕ Aⁿ` are the greatest weights of positive-length walks, including closed ones ([`Matrix.isGreatest_walkWeight_kleenePlus`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/KleenePlus.html#Matrix.isGreatest_walkWeight_kleenePlus)), and `A⁺ ⊗ A⁺ ≤ A⁺` ([`Matrix.mpMul_kleenePlus_self_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/KleenePlus.html#Matrix.mpMul_kleenePlus_self_le)).

### Notable definitions and infrastructure

- **Max-plus matrix calculus on `WithBot ℝ`** — the [product](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Basic.html#Matrix.mpMul), [powers](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Basic.html#Matrix.mpPow) and [action on vectors](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Basic.html#Matrix.mpMulVec) are defined directly, so they do not need a semiring structure on the tropical type. They come with associativity, the identity laws, exponent laws and the shift of powers under adding a constant, which is what the normalization step of Layers 3 and 4 will use.
- **The pattern matrix** — the real `0/1` [pattern](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Walk.html#Matrix.mpPattern) of finite entries. A power entry is finite exactly when the matching pattern power is positive ([`Matrix.mpPow_ne_bot_iff_pow_mpPattern_pos`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Walk.html#Matrix.mpPow_ne_bot_iff_pow_mpPattern_pos)). This lets irreducibility and periods be read off Mathlib's nonnegative-matrix notions.
- **The Kleene plus** — [`Matrix.kleenePlus`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/KleenePlus.html#Matrix.kleenePlus) is the source of the eigenvectors in 2.2 and of the critical columns and spectral projector in Layer 3. Loop-erasure lemmas for weighted quiver paths stand behind it ([`Quiver.Path.exists_pos_length_le_card_addWeight_ge`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Quiver/Path/LoopErasure.html#Quiver.Path.exists_pos_length_le_card_addWeight_ge)).

### Roadmap coverage

Layer 1 is done: 1.1 through 1.5 are proved, along with the README's Kleene-plus checks for the swap and for a loop of weight three. Part of one contribution's declaration list was truncated in the supplied evidence, so the definitions of cycle weight and cycle means are inferred from the theorems that use them, and whether the `[[0, 1], [1, ε]]` worked examples of 1.1 and 1.3 landed is not established here. Layers 2, 3 and 4 are untouched.

## The frontier

- **Eigenvalues are cycle means (2.1–2.2)** — define eigenpairs, show every real eigenvalue lies in the set of cycle means, and show the maximum cycle mean is the greatest eigenvalue, with an eigenvector taken from a column of the normalized Kleene plus. All of Layer 1 that this needs is now in place.
- **The eigenvalue of an irreducible matrix (2.3)** — uniqueness of the eigenvalue and finiteness of eigenvectors for irreducible matrices on a nonempty index type. This follows 2.2 and uses the pattern matrix.
- **Critical graph and spectral projector (3.1–3.3)** — critical cycles, arcs and nodes, the projector `Q` built from `A⁺`, and the facts that closed walks of the critical graph are critical and that critical walks with the same endpoints have the same weight.
- **The eigenspace (3.4–3.5)** — eigenvectors for eigenvalue `0` as max-plus combinations of critical columns of `A⁺`, and proportionality of columns joined in the critical graph. This needs Layer 2 and 3.1–3.3.
- **Cyclicity and convergence (Layer 4)** — the critical cyclicity, the cyclicity theorem `A^(k+σ) = σλ + A^k`, divisibility of every eventual period by `σ`, and the convergence criterion. This waits on Layer 3 and on the period API that the roadmap takes from PeriodicNonnegativeMatrices.
