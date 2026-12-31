<!--tauceti-status:v1 {"roadmap":"SmallRamificationAndAbelianVarietyBaseCases","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.0 explicit formula; I₁ bounds and P ≤ log|d_K| in §1.7; §1.1 upper-jump formula; §1.2 Borel form and cubic maps; §1.3; §§1.8–1.10","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"c013c582776721a1d6ecfd067fc05c91b2c822d02a8ce67b2809ba519c15b9bd","roadmap":"SmallRamificationAndAbelianVarietyBaseCases","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: SmallRamificationAndAbelianVarietyBaseCases

This file documents the status of the SmallRamificationAndAbelianVarietyBaseCases roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is partial. The Minkowski thresholds (§1.4), the Odlyzko kernel (§1.5) and positivity across the critical strip (§1.6) are complete. So is the normalised local different (§1.1), apart from its upper-jump formula. Poitou's test function and lower bound (§1.7) are defined and have their integral API, but the bound has not been proved. The explicit formula, the small-characteristic different bounds and the finite-flat material are missing. Layers 2 through 6 have not begun.

### Named results

- **The Minkowski thresholds for root discriminants**: a number field of degree at least 3, 6 or 12 has root discriminant greater than 2, 3 or 4 respectively. Equivalently, root discriminant at most 4 forces degree at most 11 ([`four_lt_rootDiscr`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.four_lt_rootDiscr), [`finrank_le_eleven_of_rootDiscr_le_four`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/RootDiscr.html#TauCeti.NumberField.finrank_le_eleven_of_rootDiscr_le_four)).
- **The local-to-global formula for Galois discriminants**: for Galois L, the exponent of p in |d_L| is [L:ℚ] times the normalised different of any completion above p. When only p ramifies, this gives rd(L) = p^δ ([`padicValNat_natAbs_discr_eq_finrank_mul_localRootDiscrExp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/LocalGlobal/RootDiscr.html#TauCeti.NumberField.padicValNat_natAbs_discr_eq_finrank_mul_localRootDiscrExp)).
- **The Odlyzko kernel as a convolution square**: g(x) = (1−|x|) cos(πx) + sin(π|x|)/π on [−1, 1] is twice the convolution square of a truncated cosine, so it is positive definite ([`odlyzkoKernel_eq_two_mul_convolution`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/OdlyzkoKernel.html#TauCeti.odlyzkoKernel_eq_two_mul_convolution)).
- **Odlyzko's strip criterion**: cosh(ax)/cosh(bx) is positive definite exactly when |a| ≤ |b| ([`isPositiveDefiniteSub_cosh_mul_div_cosh_mul_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Cosh.html#TauCeti.isPositiveDefiniteSub_cosh_mul_div_cosh_mul_iff)). Consequently, dividing a positive-definite function by cosh(x/2) gives a transform with nonnegative real part on the closed strip ([`re_integral_div_cosh_mul_exp_nonneg_of_re_mem_Icc`](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Strip.html#TauCeti.IsPositiveDefiniteSub.re_integral_div_cosh_mul_exp_nonneg_of_re_mem_Icc)).
- **Strip positivity for Poitou's test function**: the transform of F_b has nonnegative real part for 0 ≤ Re s ≤ 1. It is what lets the zero sum be dropped ([`re_integral_poitouTestFunction_mul_exp_nonneg`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/PoitouBound.html#TauCeti.re_integral_poitouTestFunction_mul_exp_nonneg)).

### Notable definitions and infrastructure

- **The normalised local different δ(E) = d(E)/e(E)** ([`localRootDiscrExp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/LocalField/Discriminant/Normalized.html#TauCeti.localRootDiscrExp)) is what every later wild-ramification estimate bounds. It is zero exactly when unramified and 1 − 1/e exactly when tame.
- **Poitou's lower bound P(n, r₁, b)** ([`poitouLowerBound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/PoitouBound.html#TauCeti.poitouLowerBound)) is the right side of the explicit formula tested against F_b, with the zero and prime terms removed. Its tails and pole term are evaluated in closed form. For totally complex signature, P/n is monotone in the degree ([`poitouLowerBound_zero_div_le_div`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Discriminant/PoitouBound.html#TauCeti.poitouLowerBound_zero_div_le_div)), so each threshold of §1.9 needs only one check.
- **Closed forms for the hyperbolic tails**, such as ∫ₐ^∞ dx/cosh x = π − 2 arctan(eᵃ) ([`integral_Ioi_inv_cosh`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Cosh.html#TauCeti.integral_Ioi_inv_cosh)), are the starting point for exact estimates of I₁ and I₂.

### Roadmap coverage

**Layer 1** is partial. §§1.4–1.6 are done; §1.6 is in the tree, though earlier snapshots called it missing. §1.1 is done except for δ as a sum over upper jumps. In §1.2 only the tame inertia-character bound is present. The Borel form of local images and the cubic power maps on units are absent. §1.7 has its definitions, integrability, tail identities, pole integral and degree monotonicity. It lacks the integral bounds I₁(13/2) < 1.04 and I₁(8) < 0.94, the inequality P ≤ log |d_K| and the totally complex thresholds. §1.0 is absent: the index has a Riesz-mean explicit formula for Dedekind zeta, but not the test-function explicit formula of §1.0. §1.3, §1.8, §1.9 and §1.10 have not started. **Layers 2 through 6** are untouched. The index has no Tate–Serre residual carriers, Schoof field criteria or GL₂-type realisation.

## The frontier

- **The integral bounds for I₁ (§1.7)**: prove I₁(13/2) < 1.04 and I₁(8) < 0.94 as exact real inequalities. The tail identities are in place, so what remains is an elementary bound on [0, b] that handles the removable singularity, plus the rational bound γ > 0.5722.
- **The Dedekind-zeta explicit formula (§1.0)**: the test-function form with grouped zero sum, for even compactly supported C¹ test functions. It is the one input still missing for P(n, r₁, b) ≤ log |d_K|. Nonnegativity of the prime terms and of the zero terms on the strip is already proved for F_b.
- **Poitou's inequality and the totally complex thresholds (§§1.7, 1.9)**: once §1.0 is available, deduce rd > 10 in degree ≥ 24 and rd > 12 in degree ≥ 36, then the thirteen rows of Schoof's degree table by monotonicity.
- **The tame case of Tate–Serre (§2.2)**: the degree bounds, the tame value 1 − 1/e and the one-prime root-discriminant formula are available. It still needs the residual carriers of §§2.0–2.1 and the abelian-image argument.
- **Sharp two- and three-adic different bounds (§1.3)**: δ ≤ 2 and δ ≤ 13/6 − 1/|P|. These wait on the Borel form and cubic power maps of §1.2.
