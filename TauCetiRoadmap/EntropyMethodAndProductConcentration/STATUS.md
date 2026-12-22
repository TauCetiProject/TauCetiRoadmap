<!--tauceti-status:v1 {"roadmap":"EntropyMethodAndProductConcentration","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"the symmetrized modified log-Sobolev inequality and the exponential Efron–Stein inequality (4.5)","state":"partial"},{"id":"Layer 5","remaining":"maximal coupling, tensorization and Marton's inequality (5.2); Talagrand's convex distance inequality (5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Lévy's inequalities (7.2) and the Hoffmann-Jørgensen inequalities (7.3) for independent normed-space summands","state":"partial"}],"readme_sha":"3ba49b5695a63899053e7b1a31758b5ba2aa409ab6bdc2138fa9d01fd30b78ec","roadmap":"EntropyMethodAndProductConcentration","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: EntropyMethodAndProductConcentration

This file documents the status of the EntropyMethodAndProductConcentration roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 to 3 are done. The single-space theory and both product-space inequalities are proved: subadditivity of entropy and Han's inequality. Layer 4 is done except for the exponential Efron–Stein inequality. Layer 5 has the Bobkov–Götze theorem but no couplings or convex distance, and Layer 7 has Freedman's inequality only. Layer 6, suprema of empirical processes, has not begun.

### Named results

- **Han's inequality for relative entropies** — for `Q` on a product of `n` probability spaces, the relative entropies of the marginals that drop one coordinate sum to at most `(n - 1) D(Q ‖ P)`. The coordinate spaces are arbitrary, not countable as in the source ([`sum_klDiv_map_restrict_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Han.html#MeasureTheory.Measure.sum_klDiv_map_restrict_le)).
- **Concentration of self-bounding functions** — with `m = E f`, `E e^{t(f - m)} ≤ exp((eᵗ - t - 1) m)` for every real `t`. The upper and lower tails are bounded by `exp(-m h(±t/m))` with Bennett's `h` ([`IsSelfBounding.mgf_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/SelfBounding.html#TauCeti.IsSelfBounding.mgf_le), [`measureReal_ge_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/SelfBounding.html#TauCeti.IsSelfBounding.measureReal_ge_le)).
- **Weakly self-bounding functions are sub-gamma** — if `∑ᵢ (f - gᵢ)² ≤ a f + b`, then `f - E f` is sub-gamma with variance factor `a E f + b` and scale `a/2`. No truncation is needed, since such functions are bounded on a finite product ([`IsWeaklySelfBounding.hasSubgammaMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/WeaklySelfBounding.html#TauCeti.IsWeaklySelfBounding.hasSubgammaMGF)).
- **The Bobkov–Götze theorem** — on a standard Borel pseudometric space, a measure with finite first moment satisfies `T₁(C)` exactly when every 1-Lipschitz function is sub-Gaussian about its mean with variance proxy `C` ([`satisfiesT1_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/BobkovGotze.html#TauCeti.satisfiesT1_iff)).
- **Freedman's inequality** — for martingale differences bounded above by `b`, `P(M_n ≥ x, ⟨M⟩_n ≤ y) ≤ exp(-x²/(2(y + bx/3)))`, in the Bercu–Delyon–Rio form ([`freedman`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bernstein/Freedman.html#TauCeti.Probability.freedman)).

### Notable definitions and infrastructure

- **Sub-gamma variables** ([`HasSubgammaMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGamma.html#TauCeti.HasSubgammaMGF)) are the common target of every tail bound. Every Layer 4 consequence lands in them, and so do Bennett's and Bernstein's inequalities.
- **The modified logarithmic Sobolev inequality** ([`entropy_exp_le_sum_lintegral`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/ModifiedLogSobolev.html#TauCeti.entropy_exp_le_sum_lintegral)) combines [subadditivity of entropy](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Pi.html#TauCeti.entropy_pi_le_sum_integral) with the variational formula. Every Layer 4 result starts from it.
- **Herbst's comparison lemma** ([`le_mul_integral_of_differential_ineq`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ScalarComparison.html#TauCeti.le_mul_integral_of_differential_ineq)) solves the differential inequalities for the cumulant generating function. The exponential Efron–Stein inequality and Bousquet's inequality will reuse it.

### Roadmap coverage

Layers 1, 2 and 3 are done. That covers sub-gamma calculus, Bennett, Bernstein and Paley–Zygmund; entropy, duality, Herbst's argument and the transportation lemma; and subadditivity and Han's inequality. In Layer 4, sections 4.1 to 4.4 are done and the exponential Efron–Stein inequality (4.5) is absent. This includes its symmetrized logarithmic Sobolev step. In Layer 5, the Bobkov–Götze theorem (5.1) is done. The maximal coupling, the tensorization and Marton's inequality (5.2) are absent, and so is Talagrand's convex distance (5.3). In Layer 7, Freedman's inequality (7.1) is done. Lévy's and Hoffmann-Jørgensen's inequalities for independent summands (7.2, 7.3) are absent. Layer 6 is untouched.

## The frontier

- **The exponential Efron–Stein inequality** (4.5) — the symmetrized modified logarithmic Sobolev inequality, then decoupling through the duality formula and the comparison lemma. Every prerequisite is in place. It also unlocks the Bernstein-type inequality for bounded processes (6.2), which needs 4.3 and 4.5.
- **Bousquet's inequality** (6.1, 6.3) — the elementary inequality 6.1 is pure calculus. The main inequality needs only 2.3, 4.1 and 6.1, so it can start now.
- **Marton's inequality** (5.2) — the maximal coupling, tensorization by induction with the chain rule for relative entropy, and Pinsker's inequality. The hard part is measurably gluing near-optimal conditional couplings over standard Borel coordinates.
- **Talagrand's convex distance inequality** (5.3) — neither the convex distance nor its convex-hull form exists. The library's [Talagrand distance bound](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/Talagrand.html#TauCeti.Probability.measureReal_mul_integral_exp_infDist_sq_div_four_le) covers only real coordinates in intervals of length one. The general bound over arbitrary product spaces remains.
- **Lévy's and Hoffmann-Jørgensen's inequalities** (7.2, 7.3) — only the forms for Rademacher sums of fixed vectors exist, such as [this Hoffmann–Jørgensen inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/RademacherSum/Levy.html#TauCeti.ncard_two_mul_add_norm_toLp_top_lt_norm_sum_div_le). The forms for independent random summands in a normed space remain.
