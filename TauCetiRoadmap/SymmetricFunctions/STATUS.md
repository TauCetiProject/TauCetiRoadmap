<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ω = exp(Σ p_k/k) in the completion (§1.4), not established in the supplied material","state":"partial"},{"id":"Layer 2","remaining":"Δ s_λ and specialization of s_(λ/μ) (§2.2); Bernstein operators (§2.1); skew Jacobi–Trudi, Giambelli, ribbons (§2.3); §2.4","state":"partial"},{"id":"Layer 3","remaining":"ps_q(s_λ) (§3.3); MacMahon's box formula (§3.5)","state":"partial"},{"id":"Layer 4","remaining":"adjoint V_n (§4.1); λ-ring structure, plethysm, plethystic exponential, internal product (§§4.2–4.6); h_n[h_m] (§4.7)","state":"partial"},{"id":"Layer 5","remaining":"stable QSym with F_α, ι and Hopf structure (§5.1); Gessel's expansion (§5.3); NSym ribbons, antipode and duality (§5.4); §5.5","state":"partial"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the five main theorems are proved: the Cauchy identity with its dual-basis criterion, and the hook-content formula. Skew Schur functions now exist with their Littlewood–Richardson expansion, but the coproduct formula that makes up the second main theorem is not yet proved. Plethysm, the stable ring QSym and Gessel's expansion have not begun. Every layer is partial.

### Named results

- **The Cauchy identity** — the Cauchy element `C_n = Σ_(λ ⊢ n) s_λ ⊗ s_λ` equals `Σ_λ h_λ ⊗ m_λ` ([`stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm)), and a pair of families sums to `C_n` exactly when they are dual for the Hall form ([`sum_tmul_eq_stableCauchy_iff_stableHallInner`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.sum_tmul_eq_stableCauchy_iff_stableHallInner)).
- **The hook-content formula** — `s_λ(1, q, …, q^(n−1))`, multiplied by the q-integers of the hook lengths of λ, is `q^(n(λ)) ∏_((i,j) ∈ λ) [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)).
- **The Littlewood–Richardson expansion of skew Schur functions** — `s_(λ/μ) = Σ_ν c^λ_(μν) s_ν`, with the coefficient counting Littlewood–Richardson tableaux ([`skewSchur_eq_sum_natCard_lrTableau`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.skewSchur_eq_sum_natCard_lrTableau)).
- **Frobenius's formula** — the Hall pairing `⟨p_ρ, s_μ⟩` is the value of the irreducible character `χ^μ` of `Sₙ` on cycle type ρ, over every commutative ring ([`stableHallInner_stablePsumPart_stableSchur`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/HallInner.html#TauCeti.stableHallInner_stablePsumPart_stableSchur)).
- **Pólya's theorem** — the cycle index of a permutation group, evaluated at `x_0, …, x_(d−1)`, sums the colouring monomials over one representative of each orbit ([`aeval_stableSymmetricProj_cycleIndex`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/CycleIndex.html#TauCeti.aeval_stableSymmetricProj_cycleIndex)).

### Notable definitions and infrastructure

- **The completion** [`CompletedSymmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion.html#TauCeti.CompletedSymmetricFunction) is the algebra of all symmetric power series, and now carries ω, change of coefficients, the maps to d variables and `Ω = Σ_n h_n`. The plethystic exponential of §4.5 is meant to live there.
- **The noncommutative symmetric functions** [`NoncommSymmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/NoncommSymmetricFunction/Basic.html#TauCeti.NoncommSymmetricFunction), the free algebra on `H_1, H_2, …`, have the basis `H_α` and a graded cocommutative bialgebra structure. This is the side of the NSym–QSym duality of §5.4 that exists so far.
- **The Adams operations** [`SymmetricFunction.adams`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Adams/Basic.html#TauCeti.SymmetricFunction.adams) are Hopf morphisms with `ψ_n(p_m) = p_(nm)`. Plethysm (§§4.2–4.3) is to be built on them.

### Roadmap coverage

- **Layer 1** is partial, but only because `Ω = exp(Σ_k p_k/k)` in the completion is not established here. The rest of §1.4 is in: `Ω · Σ (−1)ⁿ e_n = 1`, `H(t) E(−t) = 1`, the logarithmic derivatives, and over ℚ the exponential formulas and the power-sum expansions of `h_n` and `e_n`.
- **Layer 2** is partial. §2.1 lacks `h_k^⊥ m_μ`, the commutation rules and the Bernstein operators. §2.2 has the definition, vanishing, homogeneity, the adjoint property, ω, the Littlewood–Richardson expansion and the adjoint Pieri and Murnaghan–Nakayama rules. It lacks the specialization to tableau sums, both coproduct formulas, the monomial expansion, the shape symmetries and the standard-tableau count. §2.3 has the hook formula, the Frobenius coordinates and the equality of the skew h- and e-determinants, but not skew Jacobi–Trudi, Giambelli or ribbons. §2.4 is untouched.
- **Layer 3** is partial. §§3.1, 3.2 and 3.4 are done. §3.3 lacks the value `ps_q(s_λ)`, and §3.5 lacks MacMahon's formula.
- **Layer 4** is partial. §4.1 lacks the adjoint `V_n`, §4.7 lacks the permutation characters and `h_n[h_m]`, and §§4.2–4.6 are untouched.
- **Layer 5** is partial. In finitely many variables §5.1 has the `M_α` basis, the quasi-shuffle product rule, the splitting of `M_α` over an ordered union of alphabets and `m_μ = Σ M_α`, and §5.2 has the fundamental theorem of P-partitions. §5.4 has NSym as a bialgebra with the `H_α` basis. The stable QSym, `F_α`, §5.3 and §5.5 are untouched.

## The frontier

- **The coproduct of Schur functions (§2.2)** — show that `s_(λ/μ)` specializes to the tableau sum and prove `Δ s_λ = Σ_μ s_μ ⊗ s_(λ/μ)`. The two-alphabet splitting of skew Schur polynomials is ready for this; it completes the second main theorem.
- **Skew Jacobi–Trudi and the rest of Layer 2 (§§2.1, 2.3)** — the skew h-determinant identity is open. Since the h- and e-determinants are already equal, the dual identity will follow from it. Giambelli, ribbons and the Bernstein operators remain.
- **The q-hook formula and MacMahon's box formula (§§3.3, 3.5)** — `ps_q(s_λ)` should follow from the hook-content formula and the comparison of `ps_q` with `ps_(n,q)`. MacMahon's formula should follow from the rectangle specialization.
- **The stable ring QSym (§5.1)** — lift the finite-alphabet theory to compatible families, define `F_α` and ι, and build the Hopf structure. Gessel's expansion and the NSym–QSym pairing wait on it.
- **Plethysm and the λ-ring structure (§§4.2–4.3)** — the fourth main theorem, not yet begun. It needs special λ-rings from SchemeKTheoryOperations and builds on the Adams operations.
