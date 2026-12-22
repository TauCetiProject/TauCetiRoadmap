<!--tauceti-status:v1 {"roadmap":"HoffsteinLockhart","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9","ts":"2026-12-16T17:34:19+11:00"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 unitary Satake roots via Ramanujan, |λ(n)| ≤ d(n), non-CM; §1.3 the finite adjoint function A₁ and its continuation","state":"partial"},{"id":"Layer 2","remaining":"level-one specialization of the Rankin–Selberg residue, Mellin evaluation and the exact identity with A₁(1)","state":"untouched"},{"id":"Layer 3","remaining":"uniform bounds for A₁ and A₂, specialized log-derivative estimate, and the zero-free disc of radius c/log(3k)","state":"untouched"},{"id":"Layer 4","remaining":"combine §2.2 with the lower bound at one from ModularityAndLanglandsExtensions §4.41","state":"untouched"}],"readme_sha":"ad662116e630f97f65c5a3fc1ef833d8a123632d469587b6dfb8f5479da0e3f1","roadmap":"HoffsteinLockhart","to_sha":"26520af7be1ec35e02113003d384b1b82e7e73b9"}-->
# Status: HoffsteinLockhart

This file documents the status of the HoffsteinLockhart roadmap up until `26520af` (2026-12-16T17:34:19+11:00). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first stage of Layer 1, the prime equations and the unitary Hecke product formula, is done, and so is reality of the unitary coefficients. The rest of Layer 1 is open: the unitary local parameters, the divisor bound, the exclusion of CM and the adjoint function. Layers 2, 3 and 4 have not begun, although the general-level Rankin–Selberg residue and the Jensen-type estimates they will specialize already exist.

### Named results

- **The unitary Hecke product formula** — for a level-one eigenform, λ(m)λ(n) = ∑_{d ∣ gcd(m,n)} λ(mn/d²) for all m, n ≥ 1. This is the identity that Layer 2's Euler-factor computation relies on ([`CuspForm.unitaryHeckeCoeff_mul_eq_sum_divisors_gcd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.unitaryHeckeCoeff_mul_eq_sum_divisors_gcd)).
- **Eigenvectors are scaled newforms** — a nonzero simultaneous eigenvector of the prime Hecke operators has a(1) ≠ 0 and becomes a unique level-one newform after division by a(1) ([`CuspForm.existsUnique_inv_smul_eq_levelOneNewformBasis`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/Eigenbasis.html#CuspForm.existsUnique_inv_smul_eq_levelOneNewformBasis)). Every Tₙ then acts by a(n)/a(1) ([`CuspForm.heckeTCuspLevelOne_eq_div_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/Eigenbasis.html#CuspForm.heckeTCuspLevelOne_eq_div_smul)).
- **The unitary coefficients are a Hecke eigensequence** — λ is a normalized Hecke eigensequence with trivial second Euler coefficient, so it is multiplicative with λ(p^(j+2)) = λ(p)λ(p^(j+1)) − λ(p^j), and λ(p²) = λ(p)² − 1 ([`CuspForm.isHeckeEigensequence_unitaryHeckeCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.isHeckeEigensequence_unitaryHeckeCoeff), [`CuspForm.unitaryHeckeCoeff_prime_sq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.unitaryHeckeCoeff_prime_sq)).
- **Reality of the unitary coefficients** — λ(n) is real even after the form has been scaled by a nonreal constant ([`CuspForm.conj_unitaryHeckeCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.conj_unitaryHeckeCoeff)).

### Notable definitions and infrastructure

- **Unitary Hecke coefficients** — λ(n) = a(n) n^(−(k−1)/2) / a(1), unchanged by nonzero scaling. This is the normalization that every later layer uses ([`CuspForm.unitaryHeckeCoeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/UnitaryCoefficients.html#CuspForm.unitaryHeckeCoeff)).
- **The general-level Rankin–Selberg residue** — the limit of (s−1) times the unfolded strip integral of |f|² yᵏ⁺ˢ, for cusp forms with nebentypus. Layer 2.1 needs to specialize it to level one ([`CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Petersson/RankinSelberg.html#CuspForm.tendsto_sub_one_mul_setIntegral_norm_sq_mul_im)).
- **Jensen and local logarithmic-derivative estimates** — these count zeros in a disc and approximate H′/H by its nearby zeros. They are the inputs that §3.2 specializes ([`AnalyticOnNhd.sum_divisor_le_log_div_log`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/JensenFormula.html#AnalyticOnNhd.sum_divisor_le_log_div_log), [`TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/LocalLogDeriv.html#TauCeti.exists_norm_logDeriv_sub_finsum_divisor_le)).

### Roadmap coverage

Layer 1 is partial. §1.1 is done (TauCeti#60712). From §1.2 only reality of λ(n) is in place. The identification with a unitary representation, the unitary Satake roots of modulus one, the bound |λ(n)| ≤ d(n) and the non-CM argument are absent. The tree has algebraic [Satake parameters](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/Satake.html#HeckeRing.GL2.Newform.satakeParameters) for newforms, but uses the Ramanujan–Deligne bound only as a hypothesis. §1.3, the finite adjoint function A₁, is absent. Layers 2, 3 and 4 are untouched: the tree holds no level-one specialization of the residue, no Mellin evaluation, no degree-five function A₂, no zero-free disc and no first-coefficient bound.

## The frontier

- **The level-one Rankin–Selberg residue (§2.1)** — specialize the general-level residue at N = 1 with trivial character and reduce the coset pairing to `CuspForm.peterssonInnerFd`. No Hecke hypothesis is needed, so this can proceed in parallel with the rest of Layer 1.
- **Unitary local parameters (§1.2)** — match the Satake roots with λ(p) = αₚ + αₚ⁻¹, prove |αₚ| = 1, deduce |λ(n)| ≤ d(n), and rule out CM. This is blocked on finite-place Ramanujan from AutomorphicGaloisRepresentations §4.2 and the primitive correspondence of GL2AutomorphicRepresentationsAndTransfer §R16.6.1.
- **The Mellin evaluation and local Euler factor identity (§2.2)** — prove (1−X)(1−αₚ²X)(1−αₚ⁻²X) ∑ λ(pʲ)² Xʲ = 1+X and the exact identity |a(1)|² Γ(k)(4π)^(−k) A₁(1) = (π/2) N(f)². This needs §1.2's divisor bound and §1.3's A₁.
- **The adjoint function A₁ (§1.3)** — build it as the standard function of Sym²π, with continuation from AutomorphicLFunctionsAndLocalFactors §AL.3.9. This depends on the symmetric-square lift from ModularityAndLanglandsExtensions §1.15.
- **The final bound (§4.1)** — this combines §2.2 with the lower bound A₁(1) ≫ 1/L, which is owned by ModularityAndLanglandsExtensions §4.41. The zero-free disc of Layer 3 is independent of this bound and is not needed for it.
