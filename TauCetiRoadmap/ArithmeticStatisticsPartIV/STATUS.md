<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartIV","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"Cohen–Lenstra mass and moments, moment convergence, p-adic cokernel laws, finite-field and symmetric kernel laws and their F2 limit, four-rank phases, Wood's theorem","state":"partial"}],"readme_sha":"c7343b07f54ca3692bb79c85f4e1db97632cff2d70e973396aa37270e5a9f91c","roadmap":"ArithmeticStatisticsPartIV","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ArithmeticStatisticsPartIV

This file documents the status of the ArithmeticStatisticsPartIV roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-field matrix counts are well advanced. The symmetric border-rank section (§3.8) is complete, and MacWilliams's formula and the general rank count have been proved. The rest of the single layer is open or unclear. The Cohen–Lenstra measure, its moments, the moment-convergence theorems, the p-adic cokernel laws and Wood's theorem do not appear in the evidence behind this report. This is the roadmap's first report, so only work recorded in this window can be assessed precisely.

### Named results

- **MacWilliams's formula** — over 𝔽_q, there are ∏_{i=1}^{⌊k/2⌋} q^{2i}/(q^{2i} − 1) · ∏_{i=0}^{k−1} (q^{s−i} − 1) symmetric s × s matrices of rank k. This holds in every characteristic, with nonzero diagonal allowed in characteristic 2 ([`Matrix.natCard_isSymm_rank_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/RankCount.html#Matrix.natCard_isSymm_rank_eq_prod)).
- **The rank count of matrices over a finite field** — there are [m r]_q · ∏_{i<r} (q^n − q^i) matrices of size m × n and rank r, and none when r exceeds min(m, n) ([`TauCeti.natCard_matrix_rank_eq_gaussianBinomial_mul_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/FiniteFieldCount.html#TauCeti.natCard_matrix_rank_eq_gaussianBinomial_mul_prod)).
- **The rank fibres of symmetric borders** — fix a symmetric S of rank r. The borders [[S, v], [vᵀ, a]] of rank r, r + 1 and r + 2 number q^r, (q − 1)q^r and q^{n+1} − q^{r+1}. This is the step that drives MacWilliams's recurrence ([`Matrix.IsSymm.natCard_rank_fromBlocks_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/RankCount.html#Matrix.IsSymm.natCard_rank_fromBlocks_eq)).
- **The Haar probability of invertible matrices over a local ring** — the invertible matrices have measure ∏_{i=1}^{n} (1 − q^{−i}). For ℤ_p, this is the probability that a square Haar-random matrix has trivial cokernel ([`Matrix.measureReal_setOf_isUnit`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Haar/Matrix/Units.html#Matrix.measureReal_setOf_isUnit)).
- **The subspace count** — a finite vector space over a field with q elements has [n k]_q subspaces of dimension k ([`TauCeti.card_submodule_finrank_eq_gaussianBinomial`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/CardFinrank.html#TauCeti.card_submodule_finrank_eq_gaussianBinomial)).

### Notable definitions and infrastructure

- **Surjection counts.** [`TauCeti.surjCard`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Hom/SurjectionCount.html#TauCeti.surjCard) counts the surjective additive homomorphisms X → A. It is invariant under isomorphism, and on X → X it counts automorphisms. Surjection moments will be stated in terms of this count. Its companion count of the automorphisms of ℤ/m by Euler's totient ([`ZMod.natCard_addEquiv`](https://taucetiproject.org/docs/TauCeti/Data/ZMod/Aut.html#ZMod.natCard_addEquiv)) is the first |Aut A| computation needed for the Cohen–Lenstra weights.
- **Symmetric bordering.** [`Matrix.isSymmSumUnitEquiv`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric.html#Matrix.isSymmSumUnitEquiv) splits a symmetric matrix on ι ⊕ Unit into a symmetric block, a border column and a corner. This reduces counts of symmetric (n + 1) × (n + 1) matrices to counts at size n.
- **The limiting symmetric kernel weights.** The weights ∏_{j odd} (1 − 2^{−j}) / ∏_{i=1}^{n} (2^i − 1) sum to one ([`TauCeti.hasSum_symmetricKernelLimit`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/KernelLimit.html#TauCeti.hasSum_symmetricKernelLimit)). This makes the limit a probability law before any convergence statement is proved.

### Roadmap coverage

The roadmap is a single layer, Layer 3, which is **partial**.

- **§3.8** (symmetric border-rank recurrences) is done.
- **§3.2** (Gaussian coefficients) has its subspace count in place.
- **§3.7** has the rank count but not the kernel-law definitions or the Koymans–Pagano rank identity.
- **§3.9** has MacWilliams's formula and the normalization of the limit, but not the convergence of the symmetric kernel law or its 2^{n+1−r} error bound.
- **§3.3 and §3.4** have only supporting counts: surjections and the automorphisms of cyclic groups.
- **§3.6** has the Haar measure of invertible matrices, but no cokernel moments.
- **§3.1, §3.5 and §3.10–§3.12** (field counts, moment convergence, four-rank phases, the analytic separation and the all-prime limits) have nothing in the supplied evidence.

## The frontier

- **The symmetric kernel limit over 𝔽₂.** Define the symmetric kernel law and prove that P_Sym(r, n) tends to the normalized weights, within 2^{n+1−r}. MacWilliams's formula and the normalization are in place. The Euler q-binomial sum of §3.9 is the remaining analytic input.
- **The finite-field kernel laws.** Define P_F(m, n, j) from the rank count and prove its support and total-mass properties. Then prove the Koymans–Pagano rank identity, a finite rational identity once the rank count is available.
- **The Cohen–Lenstra mass formula.** This needs the partition carrier for finite abelian p-groups, |Aut A| for every such group (only the cyclic case has been counted), and the statement that the weights c_{p,u}/(|A|^u |Aut A|) sum to 1.
- **Surjection moments and the Cohen–Lenstra moments.** Build the moment of a measure on classes from the surjection count, the extension-groupoid identity, and the moment formula |A|^{−u}. The last of these depends on the mass formula.
- **Random p-adic cokernels.** Prove the exact Haar moment |Sur(ℤ_p^n, A)| · |A|^{−(n+u)} and the Friedman–Washington limit. The invertible-matrix measure covers only the trivial-cokernel case, and the full limit also needs the moment-convergence theorem of §3.5.
