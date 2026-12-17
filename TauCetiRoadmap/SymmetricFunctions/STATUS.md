<!--tauceti-status:v1 {"roadmap":"SymmetricFunctions","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"s_(λ/μ) as tableau sum (with monomial expansion, shape symmetries in Λ, Δ s_(λ/μ)) (§2.2); Bernstein operators (§2.1); Giambelli and ribbons (§2.3)","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"specialness of Λ and ev_a (§4.2); plethysm associativity (§4.3); X(1−t), X/(1−q) (§4.4); plethystic exponential (§4.5); internal product and Kronecker coefficients (§4.6)","state":"partial"},{"id":"Layer 5","remaining":"bases, F_α and Hopf structure on stable QSym (§5.1); Gessel's expansion (§5.3); NSym ribbons and duality (§5.4); Ψ into stable QSym (§5.5)","state":"partial"}],"readme_sha":"9872a8ec70845f6ea84e7bde657cc55d39a9e813f9a92798b1c5548ccbbf9ea0","roadmap":"SymmetricFunctions","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: SymmetricFunctions

This file documents the status of the SymmetricFunctions roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 3 are done, and the Cauchy identity and the hook-content formula are proved. The Schur coproduct theorem lacks only the identification of `s_(λ/μ)` with the tableau sum. Plethysm has uniqueness but not the free special λ-ring statement. Gessel's expansion is open, but its major-index corollary is proved. Layers 2, 4 and 5 are partial.

### Named results

- **The Cauchy identity**: the Cauchy element `Σ_(λ ⊢ n) s_λ ⊗ s_λ` equals `Σ_λ h_λ ⊗ m_λ` ([`stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Cauchy.html#TauCeti.stableCauchy_eq_sum_stableHsymmPart_tmul_stableMsymm)).
- **The hook-content formula**: `s_λ(1, q, …, q^(n−1))`, multiplied by the q-integers of the hook lengths, is `q^(n(λ)) ∏ [n + j − i]_q` ([`aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/HookContent.html#TauCeti.aeval_pow_diagramSchurPoly_mul_prod_qInteger_hookLength)).
- **The skew Jacobi–Trudi identity**: `s_(λ/μ) = det(h_(λ_i − μ_j − i + j))` for every determinant size at least the number of rows of λ, with the dual identity in the `e_n` ([`skewSchur_eq_det_hsymmInt`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Skew/JacobiTrudi.html#TauCeti.SymmetricFunction.skewSchur_eq_det_hsymmInt)).
- **The major-index formula**: over the standard tableaux of shape λ, `(Σ_T q^maj(T)) · ∏_u [h(u)]_q = q^(n(λ)) [n]_q!` ([`sum_pow_majorIndex_mul_prod_hookLength`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/MajorIndex.html#YoungDiagram.sum_pow_majorIndex_mul_prod_hookLength)).
- **Uniqueness of plethysm**: over ℤ, plethysm is the only operation that is a ring homomorphism in f, a ring homomorphism in g on each `p_n`, and has `p_n[p_m] = p_(nm)` ([`eq_plethysm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/PowerSum.html#TauCeti.SymmetricFunction.eq_plethysm)).

### Notable definitions and infrastructure

- **The λ-structure on Λ over a pre-λ ring** ([`PreLambdaStructure.symmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/LambdaRing.html#TauCeti.PreLambdaStructure.symmetricFunction)) is computed in every finite alphabet from the line-monomial structure. It is unique, with `λⁿ(e_1) = e_n`. The free-λ-ring theorem still needs it to be special.
- **The internal coproduct** ([`internalComul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/InternalComul.html#TauCeti.SymmetricFunction.internalComul)) δ has every property §4.6 asks of it. The internal product is to be defined from it.
- **The stable ring QSym** ([`QuasisymmetricFunction`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Algebra.html#TauCeti.QuasisymmetricFunction)) is a graded algebra, and it receives an [injective map ι from Λ](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Quasisymmetric/Stable/Algebra.html#TauCeti.SymmetricFunction.toQuasisymmetricFunction_injective). Most of Layer 5 needs it as a target.

### Roadmap coverage

**Layers 1 and 3 are done.**

**Layer 2 is partial.**
- §2.4 is done: the skew Cauchy identity and its dual.
- §2.1 has everything except the Bernstein operators. The straightening rule for `s_α` is there.
- §2.2 has the adjoint property, the Littlewood–Richardson expansion, ω, the adjoint Pieri and Murnaghan–Nakayama rules, and `Δ x = Σ s_μ ⊗ s_μ^⊥ x`, the coproduct formula for `s_λ` in substance. It lacks the link from `s_(λ/μ)` to the tableau sums, and with it the monomial expansion, the shape symmetries in Λ and `Δ s_(λ/μ)`.
- §2.3 has both skew Jacobi–Trudi identities, the Frobenius coordinates and the formula for `s_((a|b))`. It lacks Giambelli's formula and the ribbon functions.

**Layer 4 is partial.**
- §4.1 and §4.7 are done.
- §4.2 has the structure on Λ over any pre-λ ring and its uniqueness. It lacks specialness, both of Λ and of the line-monomial structure over a general special ring, and the universal property of `ev_a`.
- §4.3 lacks only associativity.
- §4.4 lacks `f[X(1 − t)]` and `f[X/(1 − q)]`.
- §4.5 has only `Ω = exp(Σ p_k/k)` and the Pieri step of Littlewood's identities.
- §4.6 has the internal coproduct but not the internal product or Kronecker coefficients.

**Layer 5 is partial.**
- §5.1 has QSym and ι, with `F_α` and the `M_α` product rule only in finitely many variables. It lacks bases, the power-series embedding, the Hopf structure, ρ and κ.
- §5.2 is in place in finitely many variables.
- §5.3 has the maj and comaj formulas but not Gessel's expansion or `ps_q` on QSym.
- §5.4 has the NSym Hopf algebra, its antipode and the surjection to Λ. It lacks ribbons and duality.
- §5.5 has the unique maps `Ψ_d` in each finite alphabet, but not the morphism into QSym.

## The frontier

- **Skew Schur functions as tableau sums (§2.2)**: prove that `s_(λ/μ)` specializes to the skew Schur polynomial. This closes the second main theorem and is needed for Gessel's expansion.
- **Λ as the free special λ-ring (§4.2)**: prove that the structure on Λ is special, then prove the universal property of `ev_a`. This completes the fourth main theorem.
- **The Hopf algebra QSym (§5.1)**: stabilize `F_α`, prove that the `M_α` and `F_α` are bases, and build the coproduct and antipode. Gessel's expansion (§5.3), the NSym–QSym pairing (§5.4) and the assembly of `Ψ_d` into a morphism into QSym (§5.5) all wait on this.
- **The internal product and Kronecker coefficients (§4.6)**: define `∗` from δ, then `g(λ, μ, ν)` and its link to the Frobenius characteristic.
- **Associativity and the remaining plethystic alphabets (§§4.3–4.5)**: prove `(f[g])[h] = f[g[h]]`, construct `f[X(1 − t)]` and `f[X/(1 − q)]`, and define the plethystic exponential.
