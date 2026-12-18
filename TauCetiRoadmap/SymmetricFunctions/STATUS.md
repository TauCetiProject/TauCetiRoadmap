<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"s_(λ/μ) as tableau sum and its consequences (§2.2); Bernstein operators (§2.1); ribbon functions r_α in Λ with ω r_α and the product rule (§2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"plethystic exponential on the completion (§4.5); associativity of ∗ and the Frobenius-characteristic link for Kronecker coefficients (§4.6)","state":"partial"},{"id":"Layer 5","remaining":"Hopf structure, κ and product rules on stable QSym (§5.1); Gessel's expansion and ps_q (§5.3); NSym–QSym pairing (§5.4); Ψ into QSym (§5.5)","state":"partial"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done. Four of the five main theorems are proved: the Cauchy identity, the hook-content formula, plethysm with Λ as the free special λ-ring, and the skew Jacobi–Trudi half of the second. What remains of the second is the identification of `s_(λ/μ)` with its tableau sum, and Gessel's expansion has not landed. Layers 2, 4 and 5 are partial. Layer 4 lacks only the plethystic exponential and the character side of the Kronecker coefficients.

### Named results

- **The Cauchy identity** — the Cauchy element `Σ_(λ ⊢ n) s_λ ⊗ s_λ` equals `Σ_λ h_λ ⊗ m_λ` ([`stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm)).
- **The hook-content formula** — `s_λ(1, q, …, q^(n−1))`, multiplied by the q-integers of the hook lengths, is `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)).
- **Λ is the free special λ-ring** — over ℤ, each element a of a special λ-ring is the image of `e_1` under exactly one λ-ring morphism, naturally in the target ([`symmetricFunctionHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.symmetricFunctionHomEquiv)). Plethysm is also [unique](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/PowerSum.html#TauCeti.SymmetricFunction.eq_plethysm) and [associative](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.SymmetricFunction.plethysm_plethysm_int).
- **The skew Jacobi–Trudi identity** — `s_(λ/μ) = det(h_(λ_i − μ_j − i + j))` for every determinant size at least the number of rows of λ, with its dual in the `e_n` ([`skewSchur_eq_det_hsymmInt`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/JacobiTrudi.html#TauCeti.SymmetricFunction.skewSchur_eq_det_hsymmInt)). Giambelli's formula is [also proved](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Giambelli.html#TauCeti.SymmetricFunction.of_stableSchur_shapePartition_eq_det_hookDiagram).
- **The major-index formula** — over the standard tableaux of shape λ, `(Σ_T q^maj(T)) · ∏_u [h(u)]_q = q^(n(λ)) [n]_q!` ([`sum_pow_majorIndex_mul_prod_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/MajorIndex.html#YoungDiagram.sum_pow_majorIndex_mul_prod_hookLength)). It comes through P-partitions, not Gessel's expansion.

### Notable definitions and infrastructure

- **The internal product** ([`internalMul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Kronecker.html#TauCeti.SymmetricFunction.internalMul)) is defined as the dual of the internal coproduct. With it the [Kronecker coefficients](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Kronecker.html#Nat.Partition.kroneckerCoeff) come with their symmetries and their values at `(n)` and `(1ⁿ)`. The comparison with characters is still to be built on it.
- **The fundamental basis of QSym** ([`fundamentalBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Fundamental.html#TauCeti.QuasisymmetricFunction.fundamentalBasis)) gives the stable `F_α` that Gessel's expansion and the NSym–QSym pairing are stated in.
- **The ribbon basis of NSym** ([`basisRibbon`](https://taucetiproject.org/docs/TauCeti/RingTheory/NoncommSymmetricFunction/Ribbon.html#TauCeti.NoncommSymmetricFunction.basisRibbon)) has the product rule `R_α R_β = R_(α · β) + R_(α ⊙ β)`, which is one side of the duality `⟨R_α, F_β⟩ = δ_(αβ)`.

### Roadmap coverage

**Layers 1 and 3 are done.**

**Layer 2 is partial.** §2.4 is done. §2.1 lacks only the Bernstein operators. §2.2 has the adjoint and Littlewood–Richardson expansions, ω, the adjoint Pieri and Murnaghan–Nakayama rules and the coproduct in Schur coordinates. It lacks the specialization of `s_(λ/μ)` to the skew Schur polynomial, and with it the monomial expansion, the shape symmetries in Λ (they hold for the polynomials) and `Δ s_(λ/μ)`. §2.3 has both Jacobi–Trudi identities, the Frobenius coordinates and Giambelli's formula. Ribbon Schur functions exist, with their expansion in the `h_β`, only in finitely many variables. `r_α` in Λ, `ω r_α` and their product rule are missing.

**Layer 4 is partial.** §§4.1–4.4 and §4.7 are done. §4.5 has `Ω = exp(Σ p_k/k)`, the Pieri step and Littlewood's three identities in d variables. It lacks the λ-structure on the completion, `Ω[g]`, the plethystic logarithm and the identities as `Ω[h_1 + e_2]`, `Ω[h_2]`, `Ω[e_2]`. §4.6 has δ, `∗` and the Kronecker coefficients with their identities. It lacks associativity of `∗` and the Frobenius-characteristic comparison.

**Layer 5 is partial.** §5.1 has QSym, ι, the `M_α` and `F_α` bases and ρ. It lacks the Hopf structure, κ, the power-series embedding, the stable product rules and `ι(m_λ)`. §5.2 is in place in finitely many variables. §5.3 has the maj and comaj formulas but not Gessel's expansion or `ps_q` on QSym. §5.4 has the NSym Hopf algebra, π, the ribbon basis and its product rule. It lacks the pairing and `π(R_α) = r_α`. The descent count has landed only in its `⟨h_α, h_β⟩` form. §5.5 has the maps `Ψ_d` in each finite alphabet only.

## The frontier

- **Skew Schur functions as tableau sums (§2.2)**: prove that `s_(λ/μ)` specializes to the skew Schur polynomial. This finishes the second main theorem.
- **Gessel's expansion (§5.3)**: prove `ι(s_(λ/μ)) = Σ_T F_(comp(T))`. The stable `F_α` basis is in place; it waits on the item above.
- **The Hopf algebra QSym (§5.1)**: build the coproduct, the antipode and κ, and the stable product rules. The NSym–QSym pairing (§5.4) and the morphism `Ψ` into QSym (§5.5) depend on it.
- **Kronecker coefficients from characters (§4.6)**: prove that `∗` is associative and that `ch(φ φ′) = ch(φ) ∗ ch(φ′)`, which makes `g(λ, μ, ν)` a multiplicity.
- **The plethystic exponential (§4.5)**: extend the λ-structure to the completion, define `Ω[g]` and its logarithm, and restate Littlewood's identities as plethystic exponentials.
