<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartIV","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"Aut count and Hall identity toward the Cohen–Lenstra mass formula and measure; surjection moments; moment convergence; p-adic cokernel laws; kernel laws; Wood's theorem","state":"partial"}],"readme_sha":"6fc9bd297c362d7f7e5eae726e391bedc030ecd75a16a01d399e5d158a3c84a8","roadmap":"ArithmeticStatisticsPartIV","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: ArithmeticStatisticsPartIV

This file documents the status of the ArithmeticStatisticsPartIV roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two strands of the single layer are well advanced: the matrix counts over finite fields, with the symmetric border-rank section (§3.8) complete and MacWilliams's formula proved, and the finite-group foundations of §3.3, where the partition carrier, the classification of finite abelian p-groups and the large-parts partition identity are in place. The Cohen–Lenstra measure, its moments, moment convergence, the p-adic cokernel laws and Wood's theorem have not begun in the evidence behind this report.

### Named results

- **MacWilliams's formula** — over 𝔽_q, there are ∏_{i=1}^{⌊k/2⌋} q^{2i}/(q^{2i} − 1) · ∏_{i=0}^{k−1} (q^{s−i} − 1) symmetric s × s matrices of rank k, in every characteristic, with nonzero diagonal allowed in characteristic 2 ([`Matrix.natCard_isSymm_rank_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/RankCount.html#Matrix.natCard_isSymm_rank_eq_prod)).
- **The rank count of matrices over a finite field** — there are [m r]_q · ∏_{i<r} (q^n − q^i) matrices of size m × n and rank r ([`TauCeti.natCard_matrix_rank_eq_gaussianBinomial_mul_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Rank/FiniteFieldCount.html#TauCeti.natCard_matrix_rank_eq_gaussianBinomial_mul_prod)).
- **The classification of finite abelian p-groups** — every finite abelian p-group is isomorphic to the standard representative ⊕ ℤ/p^{λᵢ} of exactly one partition class ([`TauCeti.FinAbPGroupClass.existsUnique_nonempty_addEquiv_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/PGroupClass.html#TauCeti.FinAbPGroupClass.existsUnique_nonempty_addEquiv_toGroup)).
- **Partitions with large parts by largest part** — as formal power series, ∏_{j ≥ u+1} (1 − X^j)^{−1} = Σ_n f_n(X) X^{un}, where f_n counts partitions by largest part. This is one of the two partition identities that give the Cohen–Lenstra mass formula ([`Nat.Partition.tprod_eq_tsum_powerSeriesMk_card_filter_sup_eq_mul_X_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/LargestPart.html#Nat.Partition.tprod_eq_tsum_powerSeriesMk_card_filter_sup_eq_mul_X_pow)).
- **The Haar probability of invertible matrices over a local ring** — the invertible matrices have measure ∏_{i=1}^{n} (1 − q^{−i}). For ℤ_p, this is the probability that a square Haar-random matrix has trivial cokernel ([`Matrix.measureReal_setOf_isUnit`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Haar/Matrix/Units.html#Matrix.measureReal_setOf_isUnit)).

### Notable definitions and infrastructure

- **The partition carrier.** [`TauCeti.FinAbPGroupClass`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/PGroupClass.html#TauCeti.FinAbPGroupClass) indexes isomorphism classes by pairs (n, λ), with representatives of order p^n whose torsion counts are known: p^{Σ min(k, λᵢ)} elements are killed by p^k ([`card_torsionBy_pow`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/PGroupClass.html#TauCeti.FinAbPGroupClass.card_torsionBy_pow)). The Cohen–Lenstra weights, measure and moments are to be stated on this type.
- **Surjection counts.** [`TauCeti.surjCard`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Hom/SurjectionCount.html#TauCeti.surjCard) counts surjective additive homomorphisms X → A, and is the quantity in which every moment of the roadmap is phrased.
- **The limiting symmetric kernel weights.** The weights ∏_{j odd} (1 − 2^{−j}) / ∏_{i=1}^{n} (2^i − 1) sum to one ([`TauCeti.hasSum_symmetricKernelLimit`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/KernelLimit.html#TauCeti.hasSum_symmetricKernelLimit)), so the 𝔽₂ limit is a probability law before any convergence is proved.

### Roadmap coverage

The roadmap is one layer, Layer 3, which is **partial**. §3.8 (symmetric border-rank recurrences) is done. §3.3 has the carrier, the classification, the torsion counts, the surjection count, positivity of |Aut A_λ|, the cyclic automorphism count and the large-parts identity. It lacks the general automorphism count, the exact surjection formula, Hall's partition identity, the weighted sum, the mass formula and the measure. §3.2 has the subspace count; the Cauchy q-binomial theorem is not established here. §3.7 has the rank count but not the kernel laws or the Koymans–Pagano identity. §3.9 has MacWilliams's formula and the normalization of the limit, but not the convergence or its 2^{n+1−r} bound. §3.6 has only the invertible-matrix measure. §3.1, §3.4, §3.5 and §3.10–§3.12 have nothing in the supplied evidence.

## The frontier

- **The automorphism count of finite abelian p-groups.** Prove |Aut A_λ| = p^{Σ(λ'_i)²} ∏_i ∏_{s=1}^{m_i} (1 − p^{−s}) on the new carrier. This needs the conjugate partition and the multiplicities, neither of which exists yet; only the cyclic case and positivity are known.
- **The Cohen–Lenstra mass formula.** The large-parts identity is done. What remains is Hall's partition identity (Σ_{λ⊢n} 1/|Aut A_λ| = f_n(1/p)), which depends on the automorphism count, then the weighted sum and the multiplication by c_{p,u}. The measure μ_{p,u} follows from it.
- **The symmetric kernel limit over 𝔽₂.** Define the symmetric kernel law and prove that it tends to the normalized weights within 2^{n+1−r}. MacWilliams's formula and the normalization are in place; the Euler q-binomial sum of §3.9 is the missing analytic input.
- **The finite-field kernel laws.** Define P_F(m, n, j) from the rank count, prove its support and mass properties, and prove the Koymans–Pagano rank identity.
- **Surjection moments and random p-adic cokernels.** The exact surjection formula, the extension-groupoid identity, the moment |A|^{−u} and the Haar moment |Sur(ℤ_p^n, A)| · |A|^{−(n+u)}. The Friedman–Washington limit also needs the moment-convergence theorem of §3.5.
