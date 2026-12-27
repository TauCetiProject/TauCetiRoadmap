<!--tauceti-status:v1 {"roadmap":"BorelSummabilityAndResurgence","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"composition of Gevrey series of order s ≥ 0 (Loday-Richaud, Proposition 1.2.4, via Faà di Bruno)","state":"partial"},{"id":"Layer 2","remaining":"IsGevreyAsymp.isGevrey, products and derivatives (2.2), Gevrey Borel–Ritt (2.4), Cauchy–Heine and Ramis–Sibuya (2.6), and the 2.1 prose targets","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"rayLaplace and convolution-Laplace (4.2), the Stokes jump (4.3), the Euler series (4.4), late terms (4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"convolution with an entire germ preserves Ω-continuability (isOmegaContinuable_borelConv_of_differentiable)","state":"partial"}],"readme_sha":"2c522357224a9ee45692167bc95e8778b4d73b05f58e9c68d45cfc51bf5eefdd","roadmap":"BorelSummabilityAndResurgence","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: BorelSummabilityAndResurgence

This file documents the status of the BorelSummabilityAndResurgence roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Gevrey series and the formal Borel transform) is done except for composition. Layer 2 (Gevrey asymptotics on sectors) has its definitions, flatness, optimal truncation and Watson's lemma, but its algebra, Borel–Ritt and Ramis–Sibuya are still missing. Layers 4 and 6 each have only their opening definitions, and `k`-summability (Layer 3) and multisummability (Layer 5) have not begun.

### Named results

- **Gevrey order and Borel radius**: a series is Gevrey of order `1/k` exactly when its level-`k` Borel transform has a positive radius of convergence ([`isGevrey_iff_radius_borelTransform_pos`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/BorelTransform.html#TauCeti.isGevrey_iff_radius_borelTransform_pos)).
- **Watson's lemma**: a function holomorphic on a sector of opening exactly `π/k` and bounded by `K exp(−A/|x|^k)`, `A > 0`, on the whole sector vanishes there ([`watson_lemma`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Watson.html#TauCeti.watson_lemma)).
- **Watson uniqueness**: on a sector of opening larger than `π/k`, a series has at most one Gevrey asymptotic function of order `1/k`. This is the uniqueness that makes `k`-sums well defined ([`isGevreyAsymp_unique`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Watson.html#TauCeti.isGevreyAsymp_unique)).
- **Flat equals exponentially flat**: for `s > 0`, being Gevrey asymptotic of order `s` to the zero series is the same as being exponentially flat of order `1/s`. Optimal truncation, which leaves a remainder `C exp(−(B|x|)^(−1/s))`, is proved alongside it ([`isGevreyAsymp_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Sector.html#TauCeti.isGevreyAsymp_zero_iff), [`IsGevreyAsymp.optimal_truncation`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Sector.html#TauCeti.IsGevreyAsymp.optimal_truncation)).
- **Minor of a product**: the minor of a Cauchy product is the Borel convolution of the minors plus the two constant-term corrections, on any common disc of convergence ([`hasSum_minor_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Summability/Convolution.html#TauCeti.hasSum_minor_mul)).

### Notable definitions and infrastructure

- **Gevrey series and the formal Borel transform** ([`IsGevrey`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Basic.html#TauCeti.IsGevrey), [`borelTransform`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/BorelTransform.html#TauCeti.borelTransform)): these give the coefficient-level side of the theory, closed under products and derivatives for every real order.
- **Gevrey asymptotics on sectors** ([`IsGevreyAsymp`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Sector.html#TauCeti.IsGevreyAsymp), on [`logSector`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Sector.html#TauCeti.logSector)): sectors are written as half-strips in `ζ = log x`, so openings beyond `2π` make sense. Ramis's definition of `k`-summability in Layer 3 will be phrased in these terms.
- **`Ω`-continuable germs** ([`IsOmegaContinuable`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Resurgence/Continuable.html#TauCeti.IsOmegaContinuable)): germs at `0` that continue along every path avoiding `Ω`, built on Tau Ceti's continuation along paths. Together with the [Borel convolution](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/Summability/Convolution.html#TauCeti.borelConv), this supplies both inputs that Layer 6's one theorem needs.

### Roadmap coverage

- **Layer 1** is partial. Every target is proved except composition of Gevrey series via Faà di Bruno; the tree index has no Gevrey composition result.
- **Layer 2** is partial. Done: the definitions of 2.1, all of 2.3, and both targets of 2.5. Not found in the tree: "Gevrey asymptotic series are Gevrey" (`IsGevreyAsymp.isGevrey`) and the two prose targets of 2.1; the products and derivatives of 2.2 (only differences exist); the Gevrey Borel–Ritt theorem (2.4); and Cauchy–Heine and Ramis–Sibuya (2.6).
- **Layer 4** is partial. Section 4.1 (minors, convolution and the minor of a product) is done. Ray Laplace integrals, the Stokes jump, the Euler series and late terms (4.2–4.5) are absent.
- **Layer 6** is partial: the definition of 6.1 is done, and 6.2 is not.
- **Layers 3 and 5** are untouched. The tree index has no `IsKSum`, `kLaplace`, `rayNbhd`, `ramify` or `IsMultisum`.

## The frontier

- **The algebra of Gevrey asymptotics (2.1–2.2)**: still to prove are that Gevrey asymptotic series are Gevrey, and that products and `x`-derivatives preserve Gevrey asymptotics for `s ≥ 0`. Both work directly from the bounds now in place. 2.2 is a prerequisite for Ramis–Sibuya and for the `k`-summability algebra.
- **Gevrey Borel–Ritt (2.4)**: for each Gevrey series of order `1/k`, construct a Gevrey asymptotic function on sectors of opening at most `π/k`. The construction uses a truncated Laplace integral of the Borel transform, whose convergence is the radius criterion already proved.
- **Entire germs act on continuable germs (6.2)**: convolution with an entire function preserves `Ω`-continuability. Its inputs, the Borel convolution, `IsOmegaContinuable` and [Cauchy's theorem on star-shaped domains](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/StarConvex.html#TauCeti.Contour.cauchyTheorem_starConvex), are all in the tree.
- **The level-one Laplace calculus and Borel–Laplace (4.2–4.4, 3.2)**: these are blocked on `rayLaplace` from the AsymptoticExpansions roadmap. The tree index still has no declaration of that name, and the Stokes jump, the Euler series and the gluing step of the Borel–Laplace theorem all consume it.
- **Composition of Gevrey series (1.1)**: the last Layer 1 target. For `s ≥ 0`, show that `f ∘ g` is Gevrey of order `s` when `g` has no constant term. The README's Bell-number check shows that the condition `s ≥ 0` is needed.
