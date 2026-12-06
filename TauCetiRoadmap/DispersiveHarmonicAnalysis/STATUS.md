<!--tauceti-status:v1 {"roadmap":"DispersiveHarmonicAnalysis","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Bessel side J^s, D² = −Δ, symmetries and scaling, Grafakos–Oh decay of D^s f, the Littlewood–Paley characterization (§1.2) and Bernstein (§1.3)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"Fourier decay of the sphere (§5.2) and the Kenig–Ponce–Vega bound for admissible one-dimensional phases (§5.3)","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"}],"readme_sha":"cc900076a1a0b9e35836800edecac645de0c0ae94b20403192f76bc09ec833a2","roadmap":"DispersiveHarmonicAnalysis","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: DispersiveHarmonicAnalysis

This file documents the status of the DispersiveHarmonicAnalysis roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Van der Corput's lemma (§5.1) is done, and the `L²` theory of the Riesz derivative has begun Layer 1. Both of those layers are otherwise partial. This is the roadmap's first report and the material covers only the latest work, so it does not establish the state of Layers 2–4 and 6–9. None of the README's headline theorems (Coifman–Meyer, Kato–Ponce, Stein–Tomas, the smoothing and maximal estimates, the bilinear refinement of Strichartz) appears in it.

### Named results

- **Van der Corput's lemma** — if the phase's `k`-th derivative is at least `μ` in absolute value on `[a, b]`, then `∫_a^b e^{itφ}` is bounded by a constant times `(|t|μ)^{−1/k}`, independent of the interval. This is proved for the [first derivative](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/VanDerCorput.html#TauCeti.norm_integral_cexp_le_of_le_abs_deriv) and for [order `k ≥ 2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/VanDerCorput.html#TauCeti.norm_integral_cexp_le_of_le_abs_iteratedDerivWithin).
- **Van der Corput's lemma with an amplitude** — the same bound with a weight `ψ`, paying `‖ψ(b)‖ + ∫‖ψ′‖`, with the explicit constant `2^{k+1} − 2` ([`norm_integral_mul_cexp_le_of_le_abs_iteratedDerivWithin`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/VanDerCorput.html#TauCeti.norm_integral_mul_cexp_le_of_le_abs_iteratedDerivWithin)). At `k = 2` this gives 6, better than the 10 the roadmap quotes from Kenig–Ponce–Vega.
- **Plancherel for Riesz derivatives** — `‖D^s f‖₂ = ‖(2π|ξ|)^s f̂‖₂`, for Schwartz inputs ([`eLpNorm_rieszDeriv_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#SchwartzMap.eLpNorm_rieszDeriv_two)) and on the whole `L²` domain ([`IsRieszDerivOf.eNorm_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf.eNorm_eq)).
- **The domain of `D^s` on `L²` is `H^{s,2}`** — for `s ≥ 0`, an `L²` Riesz derivative exists exactly for functions in the Bessel-potential space ([`exists_isRieszDerivOf_iff_memSobolev`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.exists_isRieszDerivOf_iff_memSobolev)). At every real order, it exists exactly where the homogeneous Sobolev seminorm is finite.
- **The composition law `D^s D^t = D^{s+t}`** — on `L²`, in positive dimension, whenever both successive derivatives exist ([`IsRieszDerivOf.comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf.comp)).

### Notable definitions and infrastructure

- **The `L²` Riesz derivative** [`IsRieszDerivOf`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf) is the relation `ĝ = (2π|ξ|)^s f̂` almost everywhere. Being a relation, it can express `D^s` on its natural domain rather than only on Schwartz functions. For `s > −d/2` it [agrees with the Schwartz-level Riesz derivative](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#SchwartzMap.isRieszDerivOf_toLp), which existed before this report's window.
- **Integration by parts against the primitive** — [a bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/IntegrationByParts.html#TauCeti.intervalIntegral.norm_integral_smul_le_of_forall_norm_integral_le) that controls `∫ψf` by uniform control of the partial integrals of `f`. This is what turns the van der Corput bounds into amplitude versions, and it is the form §5.3's weighted integrals need.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 has its `L²` Riesz-derivative theory: uniqueness, linearity, `D⁰ = 1`, the composition law, Plancherel, and the identification of the domain. Not established here:
  - the Bessel side `J^s`;
  - `D² = −Δ`;
  - commutation with translations, rotations and dilations;
  - the comparison `‖D^s h‖₂ ≤ (2π)^s‖J^s h‖₂`;
  - the Grafakos–Oh decay of `D^s f`;
  - all of §1.2 and §1.3.
- **Layer 5 is partial.** §5.1 is done. The material does not show whether the first-derivative case assumes `φ′` monotone, as the README's statement does. Neither §5.2 (the Fourier decay of the sphere) nor §5.3 (admissible dispersive phases) appears.
- **Layers 2–4 and 6–9 are unassessed.** Nothing for them landed in this window, and there is no earlier report to go by.

## The frontier

- **Admissible dispersive phases (§5.3).** The second-order van der Corput lemma with an amplitude is now available. What remains is to split `Ω` into intervals where `φ″` is monotone and of one sign, and to absorb the weight `|φ″|^{1/2+iβ}`, which gives the Kenig–Ponce–Vega bound `c_φ(1 + |β|)|t|^{−1/2}`.
- **The rest of §1.1.** The Bessel derivative on Schwartz functions; `D² = −Δ`; the symmetries and scaling of `D^s`; and the comparison with `J^s`, which should follow quickly from the `H^{s,2}` domain identification. The Grafakos–Oh decay and lower bound for `D^s f` are the hard item, and Layer 3's sharpness statements need them.
- **The Fourier decay of the sphere (§5.2).** This needs SpecialFunctionsHigherSpheres §1.2 for the polar-angle formula and AsymptoticExpansions §6.1's Fourier form of Watson's lemma for the endpoint pieces. It is the input to Stein–Tomas.
- **The Littlewood–Paley characterization (§1.2).** This waits on PDE §7.1's square-function theorem and PDE §2.3's vector-valued Calderón–Zygmund theory.
- **The Coifman–Meyer theorem (§2.2).** This is the gate to the Kato–Ponce inequality and the fractional chain rules. Its current state is not established by this report.
