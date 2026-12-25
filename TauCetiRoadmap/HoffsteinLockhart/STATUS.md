<!--tauceti-status:v1 {"roadmap":"HoffsteinLockhart","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 unitary Satake roots via Ramanujan, |λ(n)| ≤ d(n), non-CM; §1.3 the finite adjoint function A₁ and its continuation","state":"partial"},{"id":"Layer 2","remaining":"§2.2 Euler-factor identity ∑λ(n)²n^(−s) = ζ(s)A₁(s)/ζ(2s), the exact formula with A₁(1), and positivity of A₁(1)","state":"partial"},{"id":"Layer 3","remaining":"uniform bounds for A₁ and A₂, the specialized log-derivative estimate, and the zero-free disc of radius c/log(3k)","state":"untouched"},{"id":"Layer 4","remaining":"combine the §2.2 exact formula with the lower bound at one from ModularityAndLanglandsExtensions §4.41","state":"untouched"}],"readme_sha":"ad662116e630f97f65c5a3fc1ef833d8a123632d469587b6dfb8f5479da0e3f1","roadmap":"HoffsteinLockhart","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: HoffsteinLockhart

This file documents the status of the HoffsteinLockhart roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The prime-equation stage of Layer 1 is done, and so is reality of the unitary coefficients. In Layer 2 the level-one Rankin–Selberg residue is done, and so is the Mellin evaluation of the strip integral. Still open are the unitary local parameters, the adjoint function A₁, the Euler-factor identity that brings A₁ into Layer 2, and all of Layers 3 and 4.

### Named results

- **The level-one Rankin–Selberg residue** — for every f ∈ S_k(SL₂(ℤ)), (s−1) ∫_{0≤x<1} |f|² y^(k+s) dμ tends to (3/π) N(f)² as s → 1⁺. This is §2.1 in full, and it needs no Hecke hypothesis ([`CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im_levelOne`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/RankinSelberg.html#CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im_levelOne)).
- **The Mellin evaluation in unitary normalization** — for a level-one form with a(1) ≠ 0, the strip integral equals Γ(k+s−1) |a(1)|² (4π)^(−(k+s−1)) ∑ |λ(n)|² n^(−s). This is the first identity of §2.2 ([`CuspForm.setIntegral_norm_sq_mul_im_eq_tsum_unitaryHeckeCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/RankinSelberg.html#CuspForm.setIntegral_norm_sq_mul_im_eq_tsum_unitaryHeckeCoeff)).
- **The unitary Hecke product formula** — for a level-one eigenform, λ(m)λ(n) = ∑_{d ∣ gcd(m,n)} λ(mn/d²) for all m, n ≥ 1 ([`CuspForm.unitaryHeckeCoeff_mul_eq_sum_divisors_gcd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.unitaryHeckeCoeff_mul_eq_sum_divisors_gcd)).
- **Eigenvectors are scaled newforms** — a nonzero simultaneous eigenvector of the prime Hecke operators has a(1) ≠ 0. Divided by a(1), it becomes a unique level-one newform ([`CuspForm.existsUnique_inv_smul_eq_levelOneNewformBasis`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/Eigenbasis.html#CuspForm.existsUnique_inv_smul_eq_levelOneNewformBasis)).
- **The unitary coefficients are a Hecke eigensequence** — λ is multiplicative and satisfies λ(p^(j+2)) = λ(p)λ(p^(j+1)) − λ(p^j). It is also real, even after scaling by a nonreal constant ([`CuspForm.isHeckeEigensequence_unitaryHeckeCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.isHeckeEigensequence_unitaryHeckeCoeff), [`CuspForm.conj_unitaryHeckeCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.conj_unitaryHeckeCoeff)).

### Notable definitions and infrastructure

- **Unitary Hecke coefficients** — λ(n) = a(n) n^(−(k−1)/2) / a(1), unchanged by nonzero scaling. This is the normalization every later layer uses ([`CuspForm.unitaryHeckeCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.unitaryHeckeCoeff)).
- **The general-level Mellin evaluation** — for any f ∈ S_k(Γ₁(N)), the strip integral is Γ(k+s−1)(4π)^(−(k+s−1)) ∑ |a(n)|²/n^(k+s−1). The level-one statement above is a rewriting of it ([`CuspForm.setLIntegral_norm_sq_mul_im_eq_tsum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Petersson/RankinSelberg.html#CuspForm.setLIntegral_norm_sq_mul_im_eq_tsum)).
- **Jensen and local logarithmic-derivative estimates** — they count the zeros in a disc and approximate H′/H by its nearby zeros. These are the inputs that §3.2 specializes ([`AnalyticOnNhd.sum_divisor_le_log_div_log`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/JensenFormula.html#AnalyticOnNhd.sum_divisor_le_log_div_log), [`TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocalLogDeriv.html#TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le)).

### Roadmap coverage

Layer 1 is partial. §1.1 is done. From §1.2 only reality of λ(n) is in place. Still absent are the identification with a unitary representation, Satake roots of modulus one, the bound |λ(n)| ≤ d(n) and the non-CM argument. The tree's [Satake parameters](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/Satake.html#HeckeRing.GL2.Newform.satakeParameters) for newforms take the Ramanujan–Deligne bound only as a hypothesis. §1.3, the finite adjoint function A₁, is absent. Layer 2 is partial. §2.1 is done. In §2.2 the Mellin evaluation is done. Not yet proved are the local identity, ∑ λ(n)² n^(−s) = ζ(s)A₁(s)/ζ(2s), the exact formula with A₁(1) and positivity of A₁(1). Layers 3 and 4 are untouched: the tree holds no degree-five function A₂, no uniform bounds, no zero-free disc and no first-coefficient bound.

## The frontier

- **The local Euler-factor identity (§2.2)** — prove (1−X)(1−αₚ²X)(1−αₚ⁻²X) ∑ λ(pʲ)² Xʲ = 1+X. Since αₚ² + αₚ⁻² = λ(p)² − 2, the identity can be stated through λ(p) and should follow from the prime-power recurrence already in the tree. Assembling the global identity ζ(s)A₁(s)/ζ(2s) also needs the divisor bound of §1.2 and A₁ of §1.3.
- **Unitary local parameters (§1.2)** — match the Satake roots with λ(p) = αₚ + αₚ⁻¹, prove |αₚ| = 1, deduce |λ(n)| ≤ d(n), and rule out CM. This is blocked on finite-place Ramanujan from AutomorphicGaloisRepresentations §4.2 and on the primitive correspondence of GL2AutomorphicRepresentationsAndTransfer §R16.6.1.
- **The adjoint function A₁ (§1.3)** — build it as the standard function of Sym²π, with continuation from AutomorphicLFunctionsAndLocalFactors §AL.3.9. It depends on the symmetric-square lift from ModularityAndLanglandsExtensions §1.15.
- **The specialized log-derivative estimate (§3.2)** — this is pure complex analysis on the disc |s−2| ≤ 3/2, built from the Jensen and local log-derivative estimates above. It does not wait on any supplier roadmap.
- **The final bound (§4.1)** — combine the exact formula of §2.2 with A₁(1) ≫ 1/L, which ModularityAndLanglandsExtensions §4.41 owns. Layer 3 is not needed for this bound.
