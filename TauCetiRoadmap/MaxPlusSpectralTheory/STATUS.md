<!--tauceti-status:v1 {"roadmap":"MaxPlusSpectralTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the cyclicity theorem A^(k+σ) = σλ + A^k for irreducible A (4.2), needing the cyclic-class block decomposition of A^ρ","state":"partial"}],"readme_sha":"7e99fa71d364f7943c78fbe01b5b77c87c6fc12edcb773c827c348748e9a30ee","roadmap":"MaxPlusSpectralTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: MaxPlusSpectralTheory

This file documents the status of the MaxPlusSpectralTheory roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done: the max-plus calculus and cycle means, the eigenvalue theorems, and the critical graph with the description of the eigenspace. Layer 4 is done except for its central result, the cyclicity theorem for irreducible matrices. The critical cyclicity, the divisibility of eventual periods by it, and the convergence criterion are all proved.

### Named results

- **The eigenvalue of an irreducible matrix** — on a nonempty index set, an irreducible max-plus matrix has the maximum cycle mean as its unique eigenvalue, and all its eigenvectors are finite everywhere ([`Matrix.eigenvalue_eq_maxCycleMean`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Eigenvalue.html#Matrix.eigenvalue_eq_maxCycleMean)).
- **The maximum cycle mean is the greatest eigenvalue** — for any matrix with a closed walk of finite weight, the cycle means have a greatest element and it is the greatest eigenvalue; every eigenvalue is a cycle mean ([`Matrix.exists_isGreatest_cycleMeans_eigenvalues`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Eigenvalue.html#Matrix.exists_isGreatest_cycleMeans_eigenvalues)).
- **Eigenvectors are combinations of critical columns** — when the maximum cycle mean is zero, every eigenvector is the max-plus combination of the Kleene-plus columns at critical nodes. Those columns are themselves eigenvectors, and columns joined in the critical graph are proportional ([`Matrix.eq_sup_kleenePlus_of_isEigenpair`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.eq_sup_kleenePlus_of_isEigenpair)).
- **Every eventual period is a multiple of the critical cyclicity** — if `A^(k+p) = pμ + A^k` for all large `k`, then the critical cyclicity divides `p`, with no irreducibility assumed ([`Matrix.criticalCyclicity_dvd`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Cyclicity.html#Matrix.criticalCyclicity_dvd)).
- **The convergence criterion** — the powers of an irreducible matrix with maximum cycle mean zero are eventually equal to the spectral projector exactly when the critical cyclicity is one. The statement is over an Archimedean ordered field ([`Matrix.eventually_eq_spectralProjector_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Convergence.html#Matrix.eventually_eq_spectralProjector_iff)).

### Notable definitions and infrastructure

- **The critical graph** — [critical arcs](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.IsCriticalArc) are the arcs that lie on closed walks of maximal mean. Every closed walk built from them is critical, and once the matrix is normalized, walks built from them with the same endpoints have equal weight. Every Layer 3 and Layer 4 statement is phrased through this graph.
- **The spectral projector** — [`Matrix.spectralProjector`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.spectralProjector) assembles the Kleene plus through the critical nodes. It is the limit in the convergence criterion, and it is finite everywhere for irreducible matrices.
- **The critical cyclicity** — [`Matrix.criticalCyclicity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Cyclicity.html#Matrix.criticalCyclicity) is the lcm of the periods of the critical nodes in the 0/1 critical pattern, which reuses the period theory of nonnegative matrices. The period is constant on components of the critical graph, and the cyclicity is unchanged when the matrix is normalized.

### Roadmap coverage

Layer 1 (operations, walks, cycle means, pattern, Kleene plus) is done, as previously reported. Layer 2 (2.1–2.3) is done. Layer 3 (3.1–3.5) is done. Every named target is in the tree: critical cycles, arcs and nodes, the spectral projector, closed walks and walks of the critical graph, the eigenvector formula and the two statements about critical columns. Layer 4 is partial. The critical cyclicity (4.1), the divisibility of every eventual period (4.3) and the convergence criterion (4.4) are proved. The cyclicity theorem (4.2) is not in the tree index. The README's worked examples for Layers 2–4, such as BCOQ Example 3.95, are not in the tree either. The only formal examples are those for the swap and a positive loop in Layer 1.

## The frontier

- **The cyclicity theorem (4.2)** — for irreducible `A` with maximum cycle mean `λ` and critical cyclicity `σ`, that `A^(k+σ) = σλ + A^k` for all large `k`. Some inputs are already in the tree: the maximum cycle mean of a power ([`Matrix.isGreatest_cycleMeans_mpPow_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/MaximumCycleMean.html#Matrix.isGreatest_cycleMeans_mpPow_iff)), the class invariance of the period ([`Matrix.period_eq_period_of_isIrreducible`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.period_eq_period_of_isIrreducible)) and the eventual-convergence argument for `σ = 1`. Still missing are the description of the critical arcs of `A^k` and the block decomposition of `A^ρ` into primitive blocks.
- **Cyclic classes from PeriodicNonnegativeMatrices** — searching the tree index found nothing for `exists_cyclicClasses` or `pow_period_block`, the block structure that step 2 of the 4.2 route takes from that roadmap. This is the real prerequisite for 4.2.
- **Eventual periods are exactly the multiples of `σ`** — once 4.2 lands, combining it with the divisibility theorem shows that the critical cyclicity is the least eventual period of an irreducible matrix.
- **Worked examples** — the README's checks for Layers 2–4 are not formalized. They include the irreducible `3 × 3` matrix with eigenvalue `1`, BCOQ Examples 3.95, 3.102 and 3.110, and `[[0, 1], [1, ε]]` with critical cyclicity `2`.
