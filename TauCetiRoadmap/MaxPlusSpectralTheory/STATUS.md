<!--tauceti-status:v1 {"roadmap":"MaxPlusSpectralTheory","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the cyclicity theorem A^(k+σ) = σλ + A^k (4.2): block decomposition of the max-plus power A^ρ and the blockwise conclusion","state":"partial"}],"readme_sha":"7e99fa71d364f7943c78fbe01b5b77c87c6fc12edcb773c827c348748e9a30ee","roadmap":"MaxPlusSpectralTheory","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: MaxPlusSpectralTheory

This file documents the status of the MaxPlusSpectralTheory roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done: the max-plus calculus and cycle means, the eigenvalue theorems, and the critical graph with the description of the eigenspace. Layer 4 is done except for its central result, the cyclicity theorem for irreducible matrices. Three of the four steps on its route are now in the tree, and the cyclic classes it borrows from the nonnegative-matrix side are also available.

### Named results

- **The eigenvalue of an irreducible matrix** — on a nonempty index set, the only eigenvalue of an irreducible max-plus matrix is its maximum cycle mean, and all its eigenvectors are finite everywhere ([`Matrix.eigenvalue_eq_maxCycleMean`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Eigenvalue.html#Matrix.eigenvalue_eq_maxCycleMean)).
- **The maximum cycle mean is the greatest eigenvalue** — every eigenvalue is a cycle mean, and when some closed walk has finite weight the cycle means have a greatest element, which is the greatest eigenvalue ([`Matrix.exists_isGreatest_cycleMeans_eigenvalues`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Eigenvalue.html#Matrix.exists_isGreatest_cycleMeans_eigenvalues)).
- **Eigenvectors are combinations of critical columns** — when the maximum cycle mean is zero, every eigenvector is a max-plus combination of the Kleene-plus columns at critical nodes. Those columns are themselves eigenvectors, and columns whose nodes are joined in the critical graph are proportional ([`Matrix.eq_sup_kleenePlus_of_isEigenpair`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.eq_sup_kleenePlus_of_isEigenpair)).
- **Every eventual period is a multiple of the critical cyclicity** — if `A^(k+p) = pμ + A^k` for all large `k`, then the critical cyclicity divides `p`. No irreducibility is assumed ([`Matrix.criticalCyclicity_dvd`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Cyclicity.html#Matrix.criticalCyclicity_dvd)).
- **The convergence criterion** — the powers of an irreducible matrix with maximum cycle mean zero are eventually equal to the spectral projector exactly when the critical cyclicity is one. It is stated over an Archimedean ordered field ([`Matrix.eventually_eq_spectralProjector_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Convergence.html#Matrix.eventually_eq_spectralProjector_iff)).

### Notable definitions and infrastructure

- **The critical graph** — [critical arcs](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.IsCriticalArc) are the arcs that lie on closed walks of maximal mean. Every closed walk built from them is critical, and once the matrix is normalized, walks built from them with the same endpoints have equal weight.
- **The spectral projector** — [`Matrix.spectralProjector`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Critical.html#Matrix.spectralProjector) assembles the Kleene plus through the critical nodes. It is the limit in the convergence criterion.
- **The critical cyclicity and its behaviour under powers** — [`Matrix.criticalCyclicity`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Cyclicity.html#Matrix.criticalCyclicity) is the lcm of the periods of the critical nodes in the 0/1 critical pattern. The critical arcs of `A^k` are the pairs joined by `k` critical arcs of `A`. As a result, [`A^σ` has critical cyclicity one](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MaxPlus/Power.html#Matrix.criticalCyclicity_mpPow_criticalCyclicity_eq_one), and the period of the finite-entry pattern divides `σ`.

### Roadmap coverage

Layers 1, 2 and 3 are done: every named target from the max-plus operations through the eigenvector formula is in the tree. Layer 4 is partial. The critical cyclicity (4.1), the divisibility of every eventual period (4.3) and the convergence criterion (4.4) are proved. The cyclicity theorem (4.2) is not in the tree index. Of its route, step 1 (the `σ = 1` case) is covered by the convergence argument, and step 3 (the critical graph of powers, `ρ ∣ σ`, and critical cyclicity one for `A^σ`) has landed. Step 2 and step 4 are missing: the block decomposition of the max-plus power `A^ρ`, and the blockwise conclusion. The README's worked examples for Layers 2–4 are not in the tree either. The only formal examples are the swap and a positive loop in Layer 1.

## The frontier

- **The cyclicity theorem (4.2)** — for irreducible `A` with maximum cycle mean `λ` and critical cyclicity `σ`, that `A^(k+σ) = σλ + A^k` for all large `k`. What remains is to show that `A^ρ`, and so `A^σ`, is block diagonal up to relabelling. Its blocks must be irreducible, with maximum cycle mean zero and critical cyclicity one. The `σ = 1` convergence argument then has to be applied to each block and multiplied back up by `A^j` for `j < σ`.
- **Max-plus blocks from cyclic classes** — the nonnegative-matrix inputs this step needs are now in the tree: [`Matrix.exists_cyclicClasses`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/CyclicClasses.html#Matrix.exists_cyclicClasses), [`Matrix.pow_period_block`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/CyclicClasses.html#Matrix.pow_period_block) and [`Matrix.isPrimitive_iff_period_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Irreducible/Period.html#Matrix.isPrimitive_iff_period_eq_one). What is missing is their transfer to the finite entries of the max-plus power `A^ρ`, which is step 2 of the route.
- **Eventual periods are exactly the multiples of `σ`** — once 4.2 lands, combining it with the divisibility theorem shows that the critical cyclicity is the least eventual period of an irreducible matrix.
- **Worked examples** — the README's checks for Layers 2–4 are not formalized. They include the irreducible `3 × 3` matrix with eigenvalue `1`, BCOQ Examples 3.95, 3.110 and 3.113, and `[[0, 1], [1, ε]]` with critical cyclicity `2`.
