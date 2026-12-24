<!--tauceti-status:v1 {"roadmap":"ArithmeticStatisticsPartIV","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 3","remaining":"Hall's identity, Cohen–Lenstra mass and measure; exact surjection count; moments and convergence; p-adic cokernel laws; matrix kernel law; field counts; FK; Wood's theorem","state":"partial"}],"readme_sha":"6fc9bd297c362d7f7e5eae726e391bedc030ecd75a16a01d399e5d158a3c84a8","roadmap":"ArithmeticStatisticsPartIV","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ArithmeticStatisticsPartIV

This file documents the status of the ArithmeticStatisticsPartIV roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-field matrix strand is the most advanced: the Gaussian coefficients, MacWilliams's symmetric rank count and the limit of the symmetric kernel law, with its rate, are all proved. The finite-group foundations of §3.3 now reach the automorphism count of finite abelian p-groups. The Cohen–Lenstra mass formula and measure, surjection moments, moment convergence, the p-adic cokernel laws, the field counts and Wood's theorem have not begun.

### Named results

- **The automorphism count of finite abelian p-groups** — the representative A_λ of a partition λ has p^{Σᵢ(λ'ᵢ)²} times a product of q-Pochhammer factors as automorphisms, the conjugate-partition form the roadmap asks for ([`natCard_addEquiv_toGroup_eq_pow_mul_prod_qPochhammer`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/AutCount.html#TauCeti.FinAbPGroupClass.natCard_addEquiv_toGroup_eq_pow_mul_prod_qPochhammer)). A product form, ∏ₖ (p^{Σⱼ min(λₖ, λⱼ)} − p^{k + Σⱼ min(λₖ − 1, λⱼ)}), is also proved; it comes from a count of injective homomorphisms A_λ → X into any finite abelian group ([`natCard_addEquiv_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/AutCount.html#TauCeti.FinAbPGroupClass.natCard_addEquiv_toGroup), [`natCard_injective_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/AutCount.html#TauCeti.FinAbPGroupClass.natCard_injective_toGroup)).
- **The limit of the symmetric kernel law** — the probability that a uniformly random symmetric r × r matrix over a finite field has kernel of dimension n converges as r → ∞ ([`tendsto_symmetricKernelLaw`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/KernelLimit.html#TauCeti.tendsto_symmetricKernelLaw)). The rate of convergence is explicit ([`abs_symmetricKernelLaw_sub_le`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/KernelLimit.html#TauCeti.abs_symmetricKernelLaw_sub_le)). Over 𝔽₂ the limits ∏_{j odd}(1 − 2^{−j}) / ∏_{i=1}^{n}(2^i − 1) sum to one ([`hasSum_symmetricKernelLimit`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/KernelLimit.html#TauCeti.hasSum_symmetricKernelLimit)). At n = 0 this gives Stevenhagen's constant.
- **MacWilliams's formula** — over 𝔽_q there are ∏_{i=1}^{⌊k/2⌋} q^{2i}/(q^{2i} − 1) · ∏_{i=0}^{k−1}(q^{s−i} − 1) symmetric s × s matrices of rank k, in every characteristic ([`Matrix.natCard_isSymm_rank_eq_prod`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Symmetric/RankCount.html#Matrix.natCard_isSymm_rank_eq_prod)).
- **The classification of finite abelian p-groups** — every finite abelian p-group is isomorphic to the representative ⊕ ℤ/p^{λᵢ} of exactly one partition class ([`existsUnique_nonempty_addEquiv_toGroup`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/PGroupClass.html#TauCeti.FinAbPGroupClass.existsUnique_nonempty_addEquiv_toGroup)).
- **Cauchy's q-binomial theorem** — ∏_{i<n}(1 + tⁱz) = Σ_{k≤n} t^{k(k−1)/2} [n k]_t z^k over every commutative semiring ([`prod_one_add_pow_mul_eq_sum_gaussianBinomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.html#TauCeti.prod_one_add_pow_mul_eq_sum_gaussianBinomial)).

### Notable definitions and infrastructure

- **The partition carrier.** [`TauCeti.FinAbPGroupClass`](https://taucetiproject.org/docs/TauCeti/GroupTheory/FiniteAbelian/PGroupClass.html#TauCeti.FinAbPGroupClass) indexes isomorphism classes by pairs (n, λ), and its representatives have known torsion counts. It now also has the automorphism count, so the Cohen–Lenstra weights c_{p,u}/(|A|^u·|Aut A|) can be written down on it.
- **Gaussian binomial coefficients.** [`TauCeti.gaussianBinomial`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.html#TauCeti.gaussianBinomial) is evaluated from the Gaussian polynomial and comes with the product formula, symmetry and the subspace count over 𝔽_q ([`card_submodule_finrank_eq_gaussianBinomial`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Submodule/CardFinrank.html#TauCeti.card_submodule_finrank_eq_gaussianBinomial)). It feeds the rank counts and, through ψ_{a,b}, Hall's identity.
- **Surjection counts.** [`TauCeti.surjCard`](https://taucetiproject.org/docs/TauCeti/Algebra/Group/Hom/SurjectionCount.html#TauCeti.surjCard) counts surjective additive homomorphisms, the quantity in which every moment of the roadmap is phrased.

### Roadmap coverage

The roadmap is one layer, Layer 3, which is **partial**. §3.2, §3.8 and §3.9 are done. In §3.9 the limit and rate are stated over any finite field; the index does not show the 𝔽₂ bound 2^{n+1−r} written out. §3.3 has the carrier, the classification, the torsion and surjection counts, the automorphism count in both forms and the large-parts identity. It lacks the exact surjection formula, Hall's partition identity, the weighted inverse-automorphism sum, the mass formula and the measure. §3.7 has the rank count and the symmetric kernel law, but not the general matrix kernel law or the Koymans–Pagano identity. §3.6 has only the Haar measure of the invertible matrices. §3.1, §3.4, §3.5 and §3.10–§3.12 have nothing in the tree index.

## The frontier

- **Hall's partition identity.** The automorphism count in conjugate-partition form, the Gaussian coefficients and the large-parts identity are all in place. What remains is the Durfee-square bijection showing Σ_{λ⊢n} 1/|Aut A_λ| = f_n(1/p).
- **The Cohen–Lenstra mass formula and measure.** These follow from Hall's identity: the weighted sum Σ 1/(|A|^u·|Aut A|) = ∏_{j≥u+1}(1 − p^{−j})^{−1}, then multiplying by c_{p,u} and building the probability mass function μ_{p,u}.
- **The exact surjection count.** The injection count A_λ → X is proved. The dual bijection Sur(X, A) ≃ Inj(A, X), and the conversion to the roadmap's flag formula in conjugate partitions, remain.
- **The finite-field kernel laws.** Define P_F(m, n, j) from the rank count, prove its support and mass properties, and prove the Koymans–Pagano rank identity.
- **Surjection moments and random p-adic cokernels.** These need the Cohen–Lenstra moments |A|^{−u}, the Haar cokernel moment and the moment-convergence theorem of §3.5. Only the measure of the invertible matrices exists so far.
