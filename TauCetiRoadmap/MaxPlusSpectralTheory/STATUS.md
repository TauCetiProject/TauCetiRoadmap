<!--tauceti-status:v1 {"roadmap":"MaxPlusSpectralTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"only worked examples: BCOQ Examples 3.113 and 3.110 (third item), the block matrix of 4.3, [[ε, 0], [ε, ε]]","state":"done"}],"readme_sha":"7e99fa71d364f7943c78fbe01b5b77c87c6fc12edcb773c827c348748e9a30ee","roadmap":"MaxPlusSpectralTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: MaxPlusSpectralTheory

This file documents the status of the MaxPlusSpectralTheory roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every headline target of the roadmap is in the tree, in all four layers: the max-plus calculus and cycle means, the eigenvalue theorems, the critical graph and the eigenspace, and the cyclicity theorem with its divisibility and convergence companions. All that remains is a handful of the README's worked examples.

### Named results

- **The cyclicity theorem** — if `A` is irreducible with maximum cycle mean `μ` and critical cyclicity `σ`, then `A^(k+σ) = σμ + A^k` entrywise for all large `k`. It follows van der Woude and Olsder, so it has no connectivity hypothesis on `A^σ`, and it is stated over an Archimedean ordered field ([`Matrix.eventually_mpPow_add_criticalCyclicity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Periodicity.html#Matrix.eventually_mpPow_add_criticalCyclicity)).
- **The eventual periods are exactly the multiples of the critical cyclicity** — for an irreducible matrix, `p` is an eventual period exactly when `σ` divides `p`, so `σ` is the least eventual period ([`Matrix.criticalCyclicity_dvd_iff_eventually_mpPow_add_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Periodicity.html#Matrix.criticalCyclicity_dvd_iff_eventually_mpPow_add_eq)). The divisibility half holds for every matrix, irreducible or not ([`Matrix.criticalCyclicity_dvd`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Cyclicity.html#Matrix.criticalCyclicity_dvd)).
- **The convergence criterion** — the powers of an irreducible matrix with maximum cycle mean zero are eventually equal to the spectral projector exactly when the critical cyclicity is one ([`Matrix.eventually_eq_spectralProjector_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Convergence.html#Matrix.eventually_eq_spectralProjector_iff)).
- **The eigenvalue of an irreducible matrix** — on a nonempty index set, the only eigenvalue of an irreducible max-plus matrix is its maximum cycle mean, and its eigenvectors are finite everywhere ([`Matrix.eigenvalue_eq_maxCycleMean`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Eigenvalue.html#Matrix.eigenvalue_eq_maxCycleMean)). Without irreducibility, the maximum cycle mean is still the greatest eigenvalue.
- **Eigenvectors are combinations of critical columns** — when the maximum cycle mean is zero, every eigenvector is a max-plus combination of the Kleene-plus columns at critical nodes. Those columns are eigenvectors themselves, and they are proportional along the critical graph ([`Matrix.eq_sup_kleenePlus_of_isEigenpair`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.eq_sup_kleenePlus_of_isEigenpair)).

### Notable definitions and infrastructure

- **The critical graph** — [critical arcs](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.IsCriticalArc) are those that lie on closed walks of maximal mean. Every closed walk built from them is critical, and after normalization, walks built from them with the same endpoints have equal weight. This is what carries the eigenspace description and the cyclicity argument.
- **The spectral projector** — [`Matrix.spectralProjector`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.spectralProjector) routes the Kleene plus through the critical nodes. It is the limit of the powers in the convergence criterion, and the engine of the `σ = 1` case of the cyclicity theorem.
- **The critical cyclicity and its behaviour under powers** — [`Matrix.criticalCyclicity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Cyclicity.html#Matrix.criticalCyclicity) is the lcm of the critical periods. The critical arcs of `A^k` are the pairs joined by `k` critical arcs of `A`, and `A^σ` has critical cyclicity one. This is how the general cyclicity theorem reduces to the convergence case.

### Roadmap coverage

All four layers are done. Layer 1 has the operations, walks, cycle means and the Kleene plus. Layer 2 has eigenvalues as cycle means and the eigenvalue of an irreducible matrix. Layer 3 has critical cycles, critical walks, critical columns and the eigenvector formula. Layer 4 has the critical cyclicity (4.1), the cyclicity theorem (4.2), the divisibility of eventual periods (4.3) and the convergence criterion (4.4). Most of the README's checks are formalized in the examples modules, for instance the van der Woude-Olsder matrix with [critical cyclicity two](https://taucetiproject.org/docs/TauCeti/Examples/LinearAlgebra/Matrix/MaxPlus/Cyclicity.html#TauCeti.MaxPlus.Examples.criticalCyclicity_vanDerWoudeOlsder) and BCOQ Example 3.95. A few are not: BCOQ Example 3.113, the third item of BCOQ Example 3.110, the block matrix of 4.3, and the degenerate `[[ε, 0], [ε, ε]]`.

## The frontier

- **The remaining worked examples** — the ones still missing are BCOQ Example 3.113, where `σ = 2` and reducibility breaks periodicity, and BCOQ Example 3.110 with `η = 1/4`, where the powers reach the spectral projector exactly from `k = 4`. Also missing are the block matrix of 4.3 (the swap beside a zero loop), whose powers have period two but not one, and `[[ε, 0], [ε, ε]]`, which satisfies every eventual period. The convergence check for the normalized irreducible `3 × 3` matrix from `k = 4` on is not formalized either. None of these is blocked; they only need computation.
- **The rest of BCOQ Theorem 3.101** — the independence of critical columns from different components of the critical graph (item 3) is explicitly out of scope in the README. It is the natural next statement about the eigenspace if the roadmap is extended.
