<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"s_(λ/μ) as tableau sum and Δ s_λ (§2.2); Bernstein operators (§2.1); skew Jacobi–Trudi, Giambelli, ribbons (§2.3); skew Cauchy (§2.4)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"specialness and universal property of Λ (§4.2); plethysm associativity and ω (§4.3); plethystic exponential (§4.5); internal product (§4.6)","state":"partial"},{"id":"Layer 5","remaining":"stable QSym with F_α and Hopf structure (§5.1); Gessel's expansion (§5.3); NSym ribbons, antipode and duality (§5.4); §5.5","state":"partial"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. Two of the five main theorems are proved, the Cauchy identity and the hook-content formula. The fourth, plethysm, has its uniqueness characterization but not yet the statement that Λ is the free special λ-ring. The coproduct formula for Schur functions (the second theorem) and Gessel's expansion (the fifth) are still open. Layers 2, 4 and 5 are partial; the internal product and stable QSym have not begun.

### Named results

- **The Cauchy identity** — the Cauchy element `Σ_(λ ⊢ n) s_λ ⊗ s_λ` equals `Σ_λ h_λ ⊗ m_λ` ([`stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm)), and two families sum to it exactly when they are dual for the Hall form ([`sum_tmul_eq_stableCauchy_iff_stableHallInner`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.sum_tmul_eq_stableCauchy_iff_stableHallInner)).
- **The hook-content formula** — `s_λ(1, q, …, q^(n−1))`, multiplied by the q-integers of the hook lengths, is `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)). Its stable form `ps_q(s_λ) · ∏ (1 − q^(h(u))) = q^(n(λ))` is also proved ([`stablePrincipalSpecialization_of_stableSchur_mul_prod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/PrincipalSpecialization.html#TauCeti.SymmetricFunction.stablePrincipalSpecialization_of_stableSchur_mul_prod)).
- **Uniqueness of plethysm** — over ℤ, plethysm is the only operation that is a ring homomorphism in f, a ring homomorphism in g on each `p_n`, and has `p_n[p_m] = p_(nm)` ([`eq_plethysm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/PowerSum.html#TauCeti.SymmetricFunction.eq_plethysm)).
- **MacMahon's box formula** — the generating function of plane partitions in an `a × b × c` box, times `∏ [i + j + 1]_q`, is `∏ [i + j + c + 1]_q` ([`sum_planePartition_mul_prod`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/PlanePartition.html#TauCeti.sum_planePartition_mul_prod)).
- **The Littlewood–Richardson expansion of skew Schur functions** — `s_(λ/μ) = Σ_ν c^λ_(μν) s_ν`, with coefficients counting Littlewood–Richardson tableaux ([`skewSchur_eq_sum_natCard_lrTableau`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/Schur.html#TauCeti.SymmetricFunction.skewSchur_eq_sum_natCard_lrTableau)).

### Notable definitions and infrastructure

- **The λ-structure on Λ** [`PreLambdaStructure.symmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/LambdaRing.html#TauCeti.PreLambdaStructure.symmetricFunction) is computed in every finite alphabet from the line-monomial structure on polynomials. It has `λⁿ(e₁) = e_n`, its Adams operations are the `ψ_n`, and it is unique.
- **Plethysm** [`SymmetricFunction.plethysm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Basic.html#TauCeti.SymmetricFunction.plethysm) sends `e_n` to `λⁿ(g)` for g in any algebra with a pre-λ structure. A companion version takes integer combinations of monomials as the alphabet. That version gives the substitutions of §4.4: `Δ f = f[X + Y]`, `f[k]`, and the principal specializations as `f[1 + q + ⋯]`.
- **The completion** [`CompletedSymmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Completion.html#TauCeti.CompletedSymmetricFunction) holds `Ω = exp(Σ p_k/k)` and the first step of Littlewood's identities. The plethystic exponential of §4.5 belongs there.

### Roadmap coverage

**Layers 1 and 3 are done.**

**Layer 2 is partial.** §2.1 lacks only the Bernstein operators. §2.2 has the adjoint property, the Littlewood–Richardson expansion, ω, the adjoint Pieri and Murnaghan–Nakayama rules and the standard-tableau count. It lacks four things: the link from `s_(λ/μ)` to the tableau sums, both coproduct formulas, the monomial expansion in Λ, and the shape symmetries in Λ, which are proved only for skew Schur polynomials. §2.3 lacks skew Jacobi–Trudi, Giambelli and ribbons. §2.4 is untouched.

**Layer 4 is partial.** §4.1 is done with the Verschiebung. §4.2 lacks specialness of the structure on Λ, coefficients in a general special λ-ring, and the universal property. §4.3 lacks associativity and the ω rule. §4.4 lacks `f[X/(1 − q)]`, `f[X(1 − t)]` and the positivity and specialization statements for `f[g]`. §4.5 has only `Ω = exp(Σ p_k/k)` and the Pieri step of Littlewood's identities. §4.6 is untouched. §4.7 is done, except that the set-partition character is proved equal to `h_n` evaluated at the degree-m monomials, not stated as `h_n[h_m]`.

**Layer 5 is partial.** It has quasisymmetric polynomials in finitely many variables, P-partitions, and NSym as a bialgebra. Stable QSym, `F_α`, Gessel's expansion, ribbons, the duality and §5.5 are untouched.

## The frontier

- **The coproduct of Schur functions (§2.2)** — prove that `s_(λ/μ)` specializes to the skew Schur polynomial, then `Δ s_λ = Σ_μ s_μ ⊗ s_(λ/μ)`. The link would also carry the shape symmetries and monomial expansion into Λ.
- **Λ as the free special λ-ring (§4.2)** — prove the structure on Λ is special and prove the universal property of `ev_a`. The line-monomial structure on `ℤ[M]` is already [special](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Special.html#TauCeti.PreLambdaStructure.isSpecial_lineMonomial). This completes the fourth main theorem.
- **The rest of plethysm (§§4.3–4.4)** — associativity `(f[g])[h] = f[g[h]]`, `ω(f[g])`, `f[X/(1 − q)]`, and restating the set-partition character as `h_n[h_m]`.
- **The plethystic exponential and Littlewood's identities (§4.5)** — extend the λ-structure to the completion, define `Ω[g]`, and finish the three identities from the Pieri step already proved.
- **Skew Jacobi–Trudi and the stable ring QSym (§§2.3, 5.1)** — the skew h-determinant identity is open. QSym, `F_α` and Gessel's expansion have not begun beyond finite alphabets.
