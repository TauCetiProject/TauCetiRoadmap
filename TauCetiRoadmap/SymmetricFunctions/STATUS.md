<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"s_(λ/μ) as tableau sum and Δ s_λ (§2.2); Bernstein operators (§2.1); skew Jacobi–Trudi, Giambelli, ribbons (§2.3); skew Cauchy (§2.4)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"specialness and universal property of Λ (§4.2); plethysm associativity (§4.3); X(1−t), X/(1−q) (§4.4); plethystic exponential (§4.5); internal product (§4.6)","state":"partial"},{"id":"Layer 5","remaining":"stable QSym with Hopf structure (§5.1); Gessel's expansion (§5.3); NSym ribbons, antipode and duality (§5.4); §5.5","state":"partial"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. Two of the five main theorems are proved in full: the Cauchy identity and the hook-content formula. The fourth, plethysm, has its uniqueness theorem and its rule for ω, but not the statement that Λ is the free special λ-ring. The coproduct formula for Schur functions (the second theorem) and Gessel's expansion (the fifth) are still open. Layers 2, 4 and 5 are partial, and neither the internal product nor the stable ring QSym has begun.

### Named results

- **The Cauchy identity** — the Cauchy element `Σ_(λ ⊢ n) s_λ ⊗ s_λ` equals `Σ_λ h_λ ⊗ m_λ` ([`stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm)). Two families sum to it exactly when they are dual for the Hall form ([`sum_tmul_eq_stableCauchy_iff_stableHallInner`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.sum_tmul_eq_stableCauchy_iff_stableHallInner)).
- **The hook-content formula** — `s_λ(1, q, …, q^(n−1))`, multiplied by the q-integers of the hook lengths, is `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)).
- **Uniqueness of plethysm** — over ℤ, plethysm is the only operation that is a ring homomorphism in f, a ring homomorphism in g on each `p_n`, and has `p_n[p_m] = p_(nm)` ([`eq_plethysm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/PowerSum.html#TauCeti.SymmetricFunction.eq_plethysm)).
- **ω and plethysm** — for g homogeneous of degree d, `ω(f[g])` is `f[ω g]` when d is even and `(ω f)[ω g]` when d is odd ([`omega_plethysm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Omega.html#TauCeti.SymmetricFunction.omega_plethysm)).
- **Stanley's theorem on P-partitions** — the generating function of the `(P, γ)`-partitions of a labelled poset, times `∏_(k=1)^n (1 − qᵏ)`, is the sum of `q^comaj` over its linear extensions ([`pPartitionGenFun_mul_prod_one_sub_X_pow`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/PPartition/GeneratingFunction.html#TauCeti.pPartitionGenFun_mul_prod_one_sub_X_pow)).

### Notable definitions and infrastructure

- **The λ-structure on Λ** [`PreLambdaStructure.symmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/LambdaRing.html#TauCeti.PreLambdaStructure.symmetricFunction) is computed in every finite alphabet from the line-monomial structure on polynomials, and it is unique. Proving it special is what the free-λ-ring theorem needs.
- **Plethysm** [`SymmetricFunction.plethysm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Basic.html#TauCeti.SymmetricFunction.plethysm) sends `e_n` to `λⁿ(g)`. A companion version takes integer combinations of monomials as the alphabet. Through it, `f[g]` is [computed in finite alphabets](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Specialization.html#TauCeti.SymmetricFunction.specialization_plethysm), which yields monomial positivity and the standard substitutions.
- **The fundamental quasisymmetric polynomial** [`fundamentalQuasisymmetric`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Fundamental.html#TauCeti.fundamentalQuasisymmetric) `F_α` is defined in finitely many variables. It has the signed expansion of `M_α`, ready to be stabilized into QSym.

### Roadmap coverage

**Layers 1 and 3 are done**, Layer 3 including [MacMahon's box formula](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/PlanePartition.html#TauCeti.sum_planePartition_mul_prod).

**Layer 2 is partial.**
- §2.1 lacks only the Bernstein operators.
- §2.2 has the adjoint property, the Littlewood–Richardson expansion of `s_(λ/μ)`, ω, and the adjoint Pieri and Murnaghan–Nakayama rules. It lacks four things: the link from `s_(λ/μ)` to the tableau sums, the coproduct formulas, the monomial expansion in Λ, and the shape symmetries in Λ.
- §2.3 lacks skew Jacobi–Trudi, Giambelli and ribbons.
- §2.4 is untouched.

**Layer 4 is partial.**
- §4.1 and §4.7 are done, the latter now with the set-partition character stated as `h_n[h_m]`.
- §4.2 has the line-monomial structure on `ℤ[M]`, which is special and has its universal property. It lacks specialness over a general special λ-ring, specialness of Λ, and the universal property of `ev_a`.
- §4.3 lacks only associativity.
- §4.4 lacks `f[X(1 − t)]` and `f[X/(1 − q)]`.
- §4.5 has only `Ω = exp(Σ p_k/k)` and the Pieri step of Littlewood's identities.
- §4.6 is untouched.

**Layer 5 is partial.** In finitely many variables it has quasisymmetric polynomials with `M_α` and `F_α`, and §5.2's P-partition theory. It also has NSym as a graded cocommutative bialgebra. It lacks the stable ring QSym and its Hopf structure, Gessel's expansion, the NSym ribbons, antipode and duality, and §5.5.

## The frontier

- **The coproduct of Schur functions (§2.2)** — prove that `s_(λ/μ)` specializes to the skew Schur polynomial, then prove `Δ s_λ = Σ_μ s_μ ⊗ s_(λ/μ)`. The link would also carry the shape symmetries into Λ.
- **Λ as the free special λ-ring (§4.2)** — prove that the structure on Λ is special, then prove the universal property of `ev_a`. The [universal property of the line-monomial structure](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Special.html#TauCeti.PreLambdaStructure.IsSpecial.lineMonomialHomEquiv) on `ℤ[M]` is the model for it. This completes the fourth main theorem.
- **Associativity and the remaining alphabets (§§4.3–4.4)** — prove `(f[g])[h] = f[g[h]]` and construct `f[X(1 − t)]` and `f[X/(1 − q)]`.
- **QSym and Gessel's expansion (§§5.1, 5.3)** — stabilize `F_α` and `M_α` into QSym with its Hopf structure. Then apply the P-partition expansion to skew shapes. Stanley's theorem already gives the comaj side of the major-index formula in finitely many variables.
- **The plethystic exponential and Littlewood's identities (§4.5)** — extend the λ-structure to the completion and define `Ω[g]`. The [count of symmetric matrices](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/SymmetricMatrix.html#TauCeti.mul_prod_one_sub_X_mul_prod_one_sub_X_mul_X_eq_one_iff_natCard_isSymm) is ready for the first identity, but the RSK symmetry step is not yet linked.
