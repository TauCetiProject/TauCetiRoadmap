<!--tauceti-status:v1 {"roadmap":"EntropyMethodAndProductConcentration","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"Han's inequality for relative entropies (3.2)","state":"partial"},{"id":"Layer 4","remaining":"bounded differences in quadratic mean, self-bounding and weakly self-bounding functions, the exponential Efron–Stein inequality (4.2–4.5)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"Lévy's inequalities (7.2) and the Hoffmann-Jørgensen inequalities (7.3) for normed-space summands","state":"partial"}],"readme_sha":"3ba49b5695a63899053e7b1a31758b5ba2aa409ab6bdc2138fa9d01fd30b78ec","roadmap":"EntropyMethodAndProductConcentration","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: EntropyMethodAndProductConcentration

This file documents the status of the EntropyMethodAndProductConcentration roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The single-variable foundations (Layers 1 and 2) are complete. Subadditivity of entropy on products and the modified logarithmic Sobolev inequality are proved, so the entropy method can now run, but only its first step exists: Han's inequality and the consequences in Layer 4 are absent. Freedman's inequality opens Layer 7. The transport method (Layer 5) and suprema of empirical processes (Layer 6) have not begun.

### Named results

- **Subadditivity of entropy** — on a finite product of probability spaces, the entropy of a nonnegative function with integrable `g log g` is at most the sum of the mean entropies of its one-coordinate sections. Everything from Layer 4 on rests on it ([`entropy_pi_le_sum_integral`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Pi.html#TauCeti.entropy_pi_le_sum_integral); the lower-integral form of the roadmap is [`entropy_pi_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Pi.html#TauCeti.entropy_pi_le)).
- **The transportation lemma** — `Z - E Z` is sub-Gaussian on the right with variance factor `v` exactly when `E_ν Z - E_μ Z ≤ √(2v D(ν‖μ))` for every `ν` of finite relative entropy under which `Z` is integrable. This is the entry point to the transport method ([`hasSubgammaMGF_zero_iff_forall_klDiv`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/Transportation.html#TauCeti.hasSubgammaMGF_zero_iff_forall_klDiv)).
- **The modified logarithmic Sobolev inequality** — `Ent(e^{tf}) ≤ ∑ᵢ E[e^{tf} φ(-t(f - gᵢ))]` for any measurable `gᵢ` that do not depend on the `i`-th coordinate. Only `f e^{tf}` needs to be integrable ([`entropy_exp_le_sum_lintegral`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/ModifiedLogSobolev.html#TauCeti.entropy_exp_le_sum_lintegral)).
- **Freedman's inequality** — for martingale differences bounded above by `b`, `P(M_n ≥ x, ⟨M⟩_n ≤ y) ≤ exp(-x²/(2(y + bx/3)))`, in the Bercu–Delyon–Rio form ([`freedman`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bernstein/Freedman.html#TauCeti.Probability.freedman)).
- **Bennett's inequality** — for independent square-integrable summands bounded above by `b` with second moments summing to at most `v`, `P(S ≥ ε) ≤ exp(-(v/b²) h(bε/v))` ([`iIndepFun.measureReal_sum_sub_ge_le_bennett`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Bennett.html#ProbabilityTheory.iIndepFun.measureReal_sum_sub_ge_le_bennett)).

### Notable definitions and infrastructure

- **Sub-gamma variables** ([`HasSubgammaMGF`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/SubGamma.html#TauCeti.HasSubgammaMGF)) are the common target of every tail bound here. They come with tails, closure under independent sums, the expected-maximum bound and the gamma-law examples, and Bernstein's inequality under moment conditions lands in them.
- **Section entropy** ([`entropyAlong`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Pi.html#TauCeti.entropyAlong)) is the entropy of `f` as a function of one coordinate. Its mean is [the integral of `f log f` minus that of the averaged marginal](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Pi.html#TauCeti.integral_entropyAlong), which is the Fubini step of Han's inequality.
- **Herbst's argument** ([`hasSubgammaMGF_zero_of_entropy_le`](https://taucetiproject.org/docs/TauCeti/Probability/Concentration/EntropyMethod/Herbst.html#TauCeti.hasSubgammaMGF_zero_of_entropy_le)) turns an entropy bound into a sub-Gaussian moment bound. It is built on [a comparison lemma for differential inequalities](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/ScalarComparison.html#TauCeti.le_mul_integral_of_differential_ineq) that the self-bounding and exponential Efron–Stein arguments of Layer 4 will reuse.

### Roadmap coverage

Layers 1 and 2 are done. Bennett's inequality, Bernstein's inequality under moment conditions, the duality and variational formulas, Herbst's argument and the transportation lemma are all proved. Earlier reports listed the Paley–Zygmund inequality (1.4) and entropy nonnegativity (2.1) as missing, but both, including the variance form of Paley–Zygmund, are now in the published documentation. In Layer 3, subadditivity (3.1) is done and Han's inequality (3.2) is absent. In Layer 4, only the modified logarithmic Sobolev inequality (4.1) is proved; 4.2 to 4.5 are absent. In Layer 7, Freedman's inequality (7.1) is done; Lévy's (7.2) and Hoffmann-Jørgensen's (7.3) inequalities are absent. Layers 5 and 6 are untouched.

## The frontier

- **Han's inequality** (3.2) — `∑ᵢ D(Q⁽ⁱ⁾‖P⁽ⁱ⁾) ≤ (n - 1) D(Q‖P)`. Every ingredient of the roadmap's route is in place: subadditivity applied to `dQ/dP`, the mean-section-entropy identity, and entropy as relative entropy. What remains is identifying the averaged marginal as the density of `Q⁽ⁱ⁾`.
- **Bounded differences in quadratic mean** (4.2) and **weakly self-bounding functions** (4.4) — both are the modified logarithmic Sobolev inequality plus `φ(-u) ≤ u²/2` and the comparison lemma, together with truncation of `f` to handle integrability.
- **Self-bounding functions** (4.3) — the comparison lemma with `f(t) = e^t - 1`, on both sides of `0`. The definition `IsSelfBounding` itself has not landed.
- **The exponential Efron–Stein inequality** (4.5) — the symmetrized inequality needs subadditivity and a swap of the two copies of each coordinate. After that come decoupling through the duality formula and the comparison lemma. All of these prerequisites now exist.
- **Self-contained targets** — Lévy's and Hoffmann-Jørgensen's inequalities for normed-space summands (7.2, 7.3) and Bousquet's elementary inequality (6.1) do not depend on the entropy machinery. The Bobkov–Götze theorem (5.1) can now start from the transportation lemma, but it also needs the Wasserstein distance from OptimalTransport.
