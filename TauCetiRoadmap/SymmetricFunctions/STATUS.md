<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea","ts":"2026-12-07T03:28:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.3 e_λ = Σ M_λμ m_μ; §1.4 completion and generating series; §1.5 product form ∏(1 + x_i y_j) = Σ s_λ(x) s_λᵗ(y)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"268e28a4cce8667d4dcb4929416c9293537510ea"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `268e28a` (2026-12-07T03:28:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is nearly complete, and with it the first of the roadmap's five main theorems: the Cauchy identity with its criterion for dual bases is proved in Λ. Layer 1 still needs one transition matrix, the product form of the dual Cauchy identity and the completion of §1.4. Layers 2–5 have not begun.

### Named results

- **The Cauchy identity** — the Cauchy element `C_n = Σ_(λ ⊢ n) s_λ ⊗ s_λ` equals `Σ_λ h_λ ⊗ m_λ` ([`stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm)). Over a ℚ-algebra it also equals `Σ_λ z_λ⁻¹ p_λ ⊗ p_λ`. In two alphabets it specializes to `h_n` evaluated at the products `x_i y_j`, which is the degree-n part of `∏_(i,j) (1 − x_i y_j)⁻¹`.
- **The dual-basis criterion** — two families `u_λ`, `v_λ` in `Λⁿ` satisfy `Σ_λ u_λ ⊗ v_λ = C_n` exactly when `⟨u_λ, v_μ⟩ = δ_λμ`, with no basis hypothesis assumed ([`sum_tmul_eq_stableCauchy_iff_stableHallInner`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.sum_tmul_eq_stableCauchy_iff_stableHallInner)). From it, `h_λ` is dual to `m_λ`, and `e_λ` is dual to the forgotten function `f_λ`.
- **The dual Cauchy identity** — over any commutative semiring, `Σ_(λ ⊢ n) s_λ(x) s_(λᵗ)(y) = e_n(x_i y_j)` ([`sum_aeval_schurPoly_mul_aeval_schurPoly_conjugate`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.sum_aeval_schurPoly_mul_aeval_schurPoly_conjugate)). This is one degree at a time.
- **The Gale–Ryser theorem** — a 0-1 matrix with row sums the parts of μ and column sums the parts of ν exists exactly when `μᵗ` dominates ν ([`exists_zeroOne_matrix_iff_conjugate_dominates`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Partition/GaleRyser.html#Nat.Partition.exists_zeroOne_matrix_iff_conjugate_dominates)).
- **Norm-one symmetric functions** — over ℤ, the elements of `Λⁿ` with `⟨f, f⟩ = 1` are exactly the `± s_λ` ([`stableHallInner_self_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/HallInner.html#TauCeti.stableHallInner_self_eq_one_iff)). The Hall form is positive definite over any linearly ordered ring.

### Notable definitions and infrastructure

- **The power-series embedding** [`SymmetricFunction.toMvPowerSeries`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/MvPowerSeries.html#TauCeti.SymmetricFunction.toMvPowerSeries) is injective. Its image is [exactly the symmetric power series of bounded degree](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/MvPowerSeries.html#TauCeti.SymmetricFunction.mem_range_toMvPowerSeries_iff). The completion of §1.4 is meant to extend this map to all symmetric series.
- **The multiplicative and forgotten bases** of Λ: [`esymmPartBasis`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/MultiplicativeBasis.html#TauCeti.SymmetricFunction.esymmPartBasis) and `hsymmPartBasis` over every ring, `psumPartBasis` over ℚ-algebras, and the forgotten basis `f_μ = ω(m_μ)`. Together with `ω(e_μ) = h_μ`, `ω(p_μ) = ε_μ p_μ` and the fact that ω is an isometry, these let identities move between bases through ω. The `e ⊗ m`, `h ⊗ f` and signed power-sum forms of the dual Cauchy element come from the Cauchy identity in exactly this way.
- **The Cauchy element** [`stableCauchy`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy) is the unique tensor that reproduces the Hall form. §4.6 is meant to define the internal coproduct through `δ(h_n) = C_n`.

### Roadmap coverage

Layer 1 is partial. §1.1 (the monomial basis, the product rule and the power-series embedding) and §1.2 (the multiplicative and forgotten bases and ω) are done. §1.3 is done except for `e_λ = Σ_μ M_λμ m_μ`. That section's other results are proved: the stable Kostka expansions of `s_λ`, `h_μ` and `e_μ`; the merge-count expansion of `p_λ` with its dominance and diagonal properties; the symmetry of `N` and `M`, and the positivity of `N`; and Gale–Ryser. The expansion `h_λ = Σ_μ N_λμ m_μ` is proved in finite alphabets but not stated in Λ. §1.5 is done except for the assembled product identity `∏(1 + x_i y_j) = Σ_λ s_λ(x) s_(λᵗ)(y)`. §1.4 (the completion and generating series) is untouched. Layers 2 (adjoints, skew functions, determinants), 3 (specializations), 4 (plethysm, internal product, cycle index) and 5 (quasisymmetric and noncommutative symmetric functions) are untouched.

## The frontier

- **The 0-1 matrix expansion (§1.3)** — `e_λ = Σ_μ M_λμ m_μ` is the last expansion §1.3 needs. Its counting function, the symmetry `M_λμ = M_μλ` and Gale–Ryser are already in place. The analogous `h_λ = Σ_μ N_λμ m_μ` is [proved in finite alphabets](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Complete/Monomial.html#TauCeti.hsymmPart_eq_sum_natMatrixCount_smul_msymm) and should lift to Λ the same way.
- **The product form of the dual Cauchy identity (§1.5)** — summing the degree-n identity over n gives `∏(1 + x_i y_j) = Σ_λ s_λ(x) s_(λᵗ)(y)` in two alphabets, the sum running over the diagrams with at most d rows and e columns.
- **The completion and generating series (§1.4)** — define `Λ̂`, extend the power-series embedding to all symmetric series, and prove `H(t) E(−t) = 1`, Newton's relations `H′ = P H` and the exponential formulas over ℚ. Nothing for this section has landed. The plethystic exponential of §4.5 is built on it.
- **Self-duality and skew Schur functions (§§2.1–2.2)** — the opening of Layer 2 asks for `⟨f g, h⟩ = ⟨f ⊗ g, Δ h⟩`, `S f = (−1)ⁿ ω f` and `s_(λ/μ) = s_μ^⊥ s_λ`. Besides Layer 1, it uses the Hopf structure of SchurWeyl §7.7.
