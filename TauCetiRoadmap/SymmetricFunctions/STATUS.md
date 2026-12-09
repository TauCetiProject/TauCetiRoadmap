<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4: ω and coefficient change on Λ̂, maps to d variables, Ω, H(t)E(−t) = 1, Newton's relations and the exponential formulas","state":"partial"},{"id":"Layer 2","remaining":"Bernstein operators and commutation rules (§2.1); skew Schur functions (§2.2); Giambelli, skew Jacobi–Trudi, ribbons (§2.3); §2.4","state":"partial"},{"id":"Layer 3","remaining":"ps_(n,q) on e_r, h_r, p_r (§3.2); stable principal specialization (§3.3); MacMahon's box formula (§3.5)","state":"partial"},{"id":"Layer 4","remaining":"adjoint V_n (§4.1); λ-ring structure, plethysm, plethystic exponential, internal product (§§4.2–4.6); h_n[h_m] (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"stable QSym with F_α, ι and Hopf structure (§5.1); Gessel's expansion (§5.3); NSym (§5.4); universal property (§5.5)","state":"partial"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the roadmap's five main theorems are proved: the Cauchy identity with its dual-basis criterion, and the hook-content formula. Layer 1 is complete except for the generating series of §1.4. Layers 2–5 have all started, but each is partial. Skew Schur functions, plethysm, the stable ring QSym and Gessel's expansion have not begun.

### Named results

- **The Cauchy identity** — the Cauchy element `C_n = Σ_(λ ⊢ n) s_λ ⊗ s_λ` equals `Σ_λ h_λ ⊗ m_λ` ([`stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm)). A pair of families gives `C_n` exactly when they are dual for the Hall form ([`sum_tmul_eq_stableCauchy_iff_stableHallInner`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.sum_tmul_eq_stableCauchy_iff_stableHallInner)).
- **The hook-content formula** — `s_λ(1, q, …, q^(n−1))`, multiplied by the product of the q-integers of the hook lengths of λ, equals `q^(n(λ)) ∏_((i,j) ∈ λ) [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)).
- **Pólya's theorem** — the cycle index of a permutation group, evaluated at `x_0, …, x_(d−1)`, sums the colouring monomials over one representative of each orbit ([`aeval_stableSymmetricProj_cycleIndex`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/CycleIndex.html#TauCeti.aeval_stableSymmetricProj_cycleIndex)).
- **The fundamental theorem of P-partitions** — every `(P, γ)`-partition is a partition of the chain of exactly one linear extension of P ([`existsUnique_isPPartition_comp`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition.html#TauCeti.existsUnique_isPPartition_comp)).
- **The Gale–Ryser theorem** — a 0-1 matrix with row sums μ and column sums ν exists exactly when `μᵗ` dominates ν ([`exists_zeroOne_matrix_iff_conjugate_dominates`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/GaleRyser.html#Nat.Partition.exists_zeroOne_matrix_iff_conjugate_dominates)).

### Notable definitions and infrastructure

- **The skewing operators** [`SymmetricFunction.skew`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew.html#TauCeti.SymmetricFunction.skew), `f ↦ f^⊥`, are the adjoints of multiplication. The skew Schur function `s_(λ/μ) = s_μ^⊥ s_λ` of §2.2, and with it the second main theorem, is defined through them.
- **The completion** [`CompletedSymmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion.html#TauCeti.CompletedSymmetricFunction) embeds in power series, with image [exactly the symmetric series](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion.html#TauCeti.CompletedSymmetricFunction.range_toMvPowerSeries). Ω and the generating series of §1.4 will live there.
- **The Adams operations** [`SymmetricFunction.adams`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Adams/Basic.html#TauCeti.SymmetricFunction.adams) are Hopf morphisms with `ψ_n(p_m) = p_(nm)`, and over ℤ they [lift Frobenius](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Adams/Frobenius.html#TauCeti.SymmetricFunction.natCast_dvd_adams_sub_pow). The λ-ring structure and plethysm of §§4.2–4.3 are built on them.

### Roadmap coverage

- **Layer 1** is partial. §§1.1–1.3 and §1.5 are done. §1.4 has the completion, its identification with the symmetric series, and the unit criterion. It does not yet have ω or change of coefficients on `Λ̂`, the maps to d variables, Ω, `H(t)E(−t) = 1`, Newton's relations, or the exponential formulas.
- **Layer 2** is partial. Within §2.1, self-duality, `S f = (−1)ⁿ ω f`, the skewing operators and the straightening rule for `s_α` are done. Still missing are `h_k^⊥ m_μ`, the commutation rules and the Bernstein operators. In §2.3, the Frobenius coordinates and the hook formula `s_((a|b))` are done; Giambelli, skew Jacobi–Trudi and ribbons are not. §2.2 and §2.4 are untouched.
- **Layer 3** is partial. §3.1 and §3.4 are done. §3.2 has the hook-content formula but not the closed values of `ps_(n,q)` on `e_r`, `h_r` and `p_r`. §3.5 has the bijection with tableaux and the rectangle specialization, but MacMahon's formula is not stated. §3.3 is untouched.
- **Layer 4** is partial. §4.1 is done except for the adjoint `V_n`. §4.7 has the cycle index, Burnside's formula and Pólya's theorem. It does not have the Frobenius characteristic of permutation characters or `h_n[h_m]`. §§4.2–4.6 are untouched.
- **Layer 5** is partial, and only in finitely many variables. The quasisymmetric polynomials, the polynomials `M_α` with their basis, and the P-partition results of §5.2 are done there. The stable QSym, `F_α`, the Hopf structure and §§5.3–5.5 are untouched.

## The frontier

- **Generating series (§1.4)** — Ω, `H(t)E(−t) = 1`, `H′ = PH` and the exponential formulas over ℚ, together with ω and change of coefficients on `Λ̂`. The plethystic exponential of §4.5 depends on them.
- **Bernstein operators (§2.1)** — the straightening rule for `s_α` and the skewing operators exist. Defining `B_m` and proving `B_(α_0) ⋯ B_(α_(l−1))(1) = s_α` would finish §2.1, together with `h_k^⊥ m_μ` and the commutation rules.
- **Skew Schur functions (§2.2)** — define `s_(λ/μ) = s_μ^⊥ s_λ`, identify its specialization with the tableau sum, and prove `Δ s_λ = Σ_μ s_μ ⊗ s_(λ/μ)`. This is the second main theorem. Giambelli, skew Jacobi–Trudi, §2.4 and Gessel's expansion wait on it.
- **MacMahon's box formula and the principal values (§§3.2, 3.5)** — the formula should follow from the rectangle specialization, the rectangle's hook lengths and the hook-content formula. The values `ps_(n,q)(e_r)` and `ps_(n,q)(h_r)` need the Gaussian binomials of ArithmeticStatisticsPartIV.
- **The stable ring QSym (§5.1)** — lift the finite-alphabet theory to compatible families, define `F_α` and ι, and build the Hopf structure. Then rewrite the P-partition expansion as `K_(P,γ) = Σ_w F_(comp(γ ∘ w))`.
