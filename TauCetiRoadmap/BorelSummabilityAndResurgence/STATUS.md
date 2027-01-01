<!--tauceti-status:v1 {"roadmap":"BorelSummabilityAndResurgence","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"composition of Gevrey series of order s ≥ 0 (Loday-Richaud, Proposition 1.2.4, via Faà di Bruno)","state":"partial"},{"id":"Layer 2","remaining":"the derivative criterion of 2.1 (Proposition 1.2.11), and Cauchy–Heine and Ramis–Sibuya (2.6)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"rayLaplace and convolution-Laplace (4.2), the Stokes jump (4.3), the Euler series (4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"convolution with an entire germ preserves Ω-continuability (isOmegaContinuable_borelConv_of_differentiable)","state":"partial"}],"readme_sha":"2c522357224a9ee45692167bc95e8778b4d73b05f58e9c68d45cfc51bf5eefdd","roadmap":"BorelSummabilityAndResurgence","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: BorelSummabilityAndResurgence

This file documents the status of the BorelSummabilityAndResurgence roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for composition. Layer 2 now has its algebra, Gevrey Borel–Ritt and Watson's lemma, and lacks only the derivative criterion, Cauchy–Heine and Ramis–Sibuya. Layer 4 has minors, convolution and late terms but nothing that needs a ray Laplace integral, Layer 6 has only its definition, and Layers 3 and 5 have not begun.

### Named results

- **Gevrey Borel–Ritt** — on a sector of opening at most `π/k`, every Gevrey series of order `1/k` in a complete space is the Gevrey asymptotic series of some holomorphic function ([`exists_isGevreyAsymp`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/BorelRitt.html#TauCeti.exists_isGevreyAsymp)).
- **Watson uniqueness** — on a sector of opening larger than `π/k`, a series has at most one Gevrey asymptotic function of order `1/k`. This is what makes `k`-sums well defined, and it rests on [Watson's lemma](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Watson.html#TauCeti.watson_lemma) ([`isGevreyAsymp_unique`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Watson.html#TauCeti.isGevreyAsymp_unique)).
- **Products and derivatives of Gevrey asymptotic functions** — the product of two such functions is asymptotic to the Cauchy product, and the `x`-derivative to the derived series, for every real order `s` ([`isGevreyAsymp_mul_deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Algebra.html#TauCeti.isGevreyAsymp_mul_deriv)). Alongside it, [Gevrey asymptotic series are Gevrey](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Algebra.html#TauCeti.IsGevreyAsymp.isGevrey).
- **Gevrey order and Borel radius** — a series is Gevrey of order `1/k` exactly when its level-`k` Borel transform has a positive radius of convergence ([`isGevrey_iff_radius_borelTransform_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/BorelTransform.html#TauCeti.isGevrey_iff_radius_borelTransform_pos)).
- **The late-terms law** — if the minor is `c/(ξ − ω)` plus a function holomorphic on a larger disc, the coefficients grow like `−c n! ω^(−(n+1))` up to a smaller error ([`DifferentiableOn.isBigO_lateTerms_remainder`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Summability/LateTerms.html#DifferentiableOn.isBigO_lateTerms_remainder)).

### Notable definitions and infrastructure

- **Gevrey asymptotics on logarithmic sectors** ([`IsGevreyAsymp`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Sector.html#TauCeti.IsGevreyAsymp) on [`logSector`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Sector.html#TauCeti.logSector)): sectors are half-strips in `ζ = log x`, so openings beyond `2π` make sense. The notion is now tied to Poincaré expansions, since a Gevrey asymptotic series [is a Poincaré expansion](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Poincare.html#TauCeti.IsGevreyAsymp.hasAsymptoticExpansion) on closed subsectors. Ramis's definition of `k`-summability will be phrased in these terms.
- **Laplace integrals of level `k` of monomials** ([`Complex.integral_rpow_inv_pow_mul_exp_neg_mul_Ioi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.html#Complex.integral_rpow_inv_pow_mul_exp_neg_mul_Ioi)): `∫₀^∞ (t^(1/k))ⁿ e^(−zt) dt = Γ(1 + n/k) z^(−(1 + n/k))` for `Re z > 0`. It inverts the level-`k` Borel transform term by term, the computation behind Borel–Ritt and, later, the Borel–Laplace method.
- **Minors, Borel convolution and `Ω`-continuable germs** ([`borelConv`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Summability/Convolution.html#TauCeti.borelConv), [`IsOmegaContinuable`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Resurgence/Continuable.html#TauCeti.IsOmegaContinuable)): these cover Layer 4.1, including the [minor of a product](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Summability/Convolution.html#TauCeti.hasSum_minor_mul), and supply both inputs to Layer 6's one theorem.

### Roadmap coverage

- **Layer 1** is partial: everything is proved except composition of Gevrey series. The tree index has no Gevrey composition result.
- **Layer 2** is partial. Done: sectors, Gevrey asymptotics and flatness (2.1, including agreement with Poincaré expansions), the algebra (2.2), flatness and optimal truncation (2.3), Borel–Ritt (2.4) and Watson (2.5). Not found in the tree: the derivative criterion of 2.1 (Proposition 1.2.11), and Cauchy–Heine and Ramis–Sibuya (2.6).
- **Layer 4** is partial: 4.1 and the late terms of 4.5 are done. The tree index has no `rayLaplace`, so convolution and Laplace (4.2), the Stokes jump (4.3) and the Euler series (4.4) are absent.
- **Layer 6** is partial: the definition of 6.1 is done, and the convolution theorem of 6.2 is not.
- **Layers 3 and 5** are untouched. The tree index has no `IsKSumOn`, `kLaplace`, `rayNbhd`, `ramify` or `IsMultisum`.

## The frontier

- **Cauchy–Heine and Ramis–Sibuya (2.6)**: the last major targets of Layer 2, and the inputs to the cochain side of multisummability. The algebra of 2.2 they need is now in place, and so are the Cauchy and residue theorems on star-shaped domains that they use.
- **Entire germs act on continuable germs (6.2)**: show that convolution with an entire function preserves `Ω`-continuability. All its inputs are in the tree: the Borel convolution, `IsOmegaContinuable` and [Cauchy's theorem on star-shaped domains](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/StarConvex.html#TauCeti.Contour.cauchyTheorem_starConvex).
- **Ramis's `k`-summability (3.1)**: define `IsKSumOn` and prove its differential-algebra structure. This needs only 2.1, 2.2 and 2.5, all of which are now done.
- **The ray Laplace calculus (3.2, 4.2–4.4)**: this is blocked on `rayLaplace` from the AsymptoticExpansions roadmap, which is still absent from the tree index. The Borel–Laplace theorem, the Stokes jump and the Euler series all depend on it. The monomial Laplace integrals above cover the termwise computation.
- **The derivative criterion and Gevrey composition (2.1, 1.1)**: two smaller leftover prose targets, Loday-Richaud's Propositions 1.2.11 and 1.2.4. Composition needs `s ≥ 0`.
