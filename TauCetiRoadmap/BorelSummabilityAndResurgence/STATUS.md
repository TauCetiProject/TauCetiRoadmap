<!--tauceti-status:v1 {"roadmap":"BorelSummabilityAndResurgence","to_sha":"51781f97055ac92adb859626970950eefba37125","ts":"2026-12-13T05:56:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"composition of Gevrey series of order s ≥ 0 (Loday-Richaud, Proposition 1.2.4, via Faà di Bruno)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"2c522357224a9ee45692167bc95e8778b4d73b05f58e9c68d45cfc51bf5eefdd","roadmap":"BorelSummabilityAndResurgence","to_sha":"51781f97055ac92adb859626970950eefba37125"}-->
# Status: BorelSummabilityAndResurgence

This file documents the status of the BorelSummabilityAndResurgence roadmap up until `51781f9` (2026-12-13T05:56:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, on Gevrey series and the formal Borel transform, is done except for the composition target. Nothing from the sectorial theory has begun: sectors, Gevrey asymptotics, `k`-summability, the level-one Borel–Laplace calculus, multisummability and resurgence are all still to come.

### Named results

- **Gevrey order and Borel radius** — a series is Gevrey of order `1/k` exactly when its level-`k` Borel transform has a positive radius of convergence. The statement holds over any nontrivially normed field that is a real normed space ([`isGevrey_iff_radius_borelTransform_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/BorelTransform.html#TauCeti.isGevrey_iff_radius_borelTransform_pos)).
- **The Borel transform lowers the Gevrey order by `1/k`** — the level-`k` transform of `a` is Gevrey of order `s` exactly when `a` is Gevrey of order `s + 1/k`. This is the sharp form behind the radius criterion ([`isGevrey_borelTransform_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/BorelTransform.html#TauCeti.isGevrey_borelTransform_iff)).
- **Products and derivatives of Gevrey series** — for every real `s`, Cauchy products and formal derivatives of Gevrey series of order `s` are again of order `s` (Loday-Richaud, Proposition 1.2.4) ([`isGevrey_mul_deriv`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Basic.html#TauCeti.isGevrey_mul_deriv)).
- **Stirling-type bounds for Gamma** — two-sided bounds `(x/e)^x ≤ Γ(x + 1) ≤ 2 (2x/e)^x` for `x ≥ 0`. They yield the comparison of `Γ(1 + n/k)` with `(n!)^(1/k)` up to geometric factors that drives the radius theorem ([`Real.rpow_mul_exp_neg_le_Gamma_add_one`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Growth.html#Real.rpow_mul_exp_neg_le_Gamma_add_one), [`Real.Gamma_add_one_le_two_mul_rpow_mul_exp_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Gamma/Growth.html#Real.Gamma_add_one_le_two_mul_rpow_mul_exp_neg)).

### Notable definitions and infrastructure

- **Gevrey series** ([`IsGevrey`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Basic.html#TauCeti.IsGevrey)) — coefficients bounded by `C Aⁿ (n!)^s` for a real order `s`. Its closure properties (sums, scalar and termwise products, shifts, monotonicity in `s`) are what the Gevrey asymptotics of Layer 2 will consume.
- **The formal Borel transform of level `k`** ([`borelTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/BorelTransform.html#TauCeti.borelTransform)) — `xⁿ ↦ ξⁿ / Γ(1 + n/k)` in the roadmap's normalization. At level one it reduces to division by `n!`. This is the object that the Borel–Laplace theorem of Layer 3 will continue and integrate.

### Roadmap coverage

Layer 1 is partial. Both definitions and both named headlines (products and derivatives, Gevrey order and Borel radius) are proved. The prose target on composition (`f ∘ g` Gevrey of order `s ≥ 0` when `g` has no constant term) has no counterpart in the tree. Layers 2 through 6 are untouched: the tree index holds no `logSector`, Gevrey asymptotics, exponential flatness, `k`-summability, minor or convolution, Euler series, multisum or continuable-germ declarations.

## The frontier

- **Composition of Gevrey series** — the last Layer 1 target. For `s ≥ 0`, show that `f ∘ g` is Gevrey of order `s` when `f` and `g` are and `g` has no constant term, via Faà di Bruno's formula. The README's Bell-number check shows the sign condition on `s` is necessary.
- **Sectors and Gevrey asymptotics (Layer 2.1–2.3)** — define `logSector`, `IsGevreyAsymp` and `IsExpFlat`. Then prove that Gevrey asymptotic series are Gevrey, the algebra of Gevrey asymptotics, flat equals exponentially flat, and optimal truncation. All of these build directly on Layer 1.
- **Gevrey Borel–Ritt and Watson's lemma (Layer 2.4–2.5)** — the Borel–Ritt theorem uses the radius criterion just proved through a truncated Laplace integral. Watson's lemma and Watson uniqueness go through Jensen's formula, which the README locates in Mathlib.
- **Ramis–Sibuya (Layer 2.6)** — needs the Cauchy–Heine integral first. The required Cauchy and residue theorems on star-shaped domains are already in the tree ([`TauCeti.Contour.classicalResidueTheorem_starConvex`](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/StarConvex.html#TauCeti.Contour.classicalResidueTheorem_starConvex)).
- **The level-one calculus (Layer 4)** — minors, Borel convolution and the Euler series can start in parallel with Layer 2. The lateral sums and the Stokes jump, however, consume the `rayLaplace` integral of the AsymptoticExpansions roadmap, and the tree index holds no declaration of that name yet.
