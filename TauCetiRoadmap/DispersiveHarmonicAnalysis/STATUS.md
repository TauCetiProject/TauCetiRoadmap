<!--tauceti-status:v1 {"roadmap":"DispersiveHarmonicAnalysis","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Bessel side J^s, symmetries and scaling, the J^s comparison, Grafakos–Oh decay of D^s f for non-even orders, Littlewood–Paley (§1.2) and Bernstein (§1.3)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"Fourier decay of the sphere (§5.2) and the Kenig–Ponce–Vega bound for admissible one-dimensional phases (§5.3)","state":"partial"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"7d0fec910a4cb191cbd6a2adcd30eb4d9b6025a106c9dda2a561fd2085226527","roadmap":"DispersiveHarmonicAnalysis","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: DispersiveHarmonicAnalysis

This file documents the status of the DispersiveHarmonicAnalysis roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Van der Corput's lemma (§5.1) is done, and Layer 1 has the `L²` theory of the Riesz derivative and its identification with powers of `−Δ` at even orders; both layers are otherwise partial. The evidence available does not establish the state of Layers 2–4 and 6–10, and none of the README's headline theorems (Coifman–Meyer, Kato–Ponce, Stein–Tomas, stationary phase, the smoothing and maximal estimates, the bilinear refinement of Strichartz) appears in it.

### Named results

- **Van der Corput's lemma** — if the phase's `k`-th derivative is at least `μ` in absolute value on `[a, b]`, then `∫_a^b e^{itφ}` is bounded by a constant times `(|t|μ)^{−1/k}`, independent of the interval; proved for the [first derivative](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/VanDerCorput.html#TauCeti.norm_integral_cexp_le_of_le_abs_deriv) and for [order `k ≥ 2`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/VanDerCorput.html#TauCeti.norm_integral_cexp_le_of_le_abs_iteratedDerivWithin), and [with an amplitude](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/VanDerCorput.html#TauCeti.norm_integral_mul_cexp_le_of_le_abs_iteratedDerivWithin) at the cost `‖ψ(b)‖ + ∫‖ψ′‖` and the explicit constant `2^{k+1} − 2`, which at `k = 2` is 6, below the 10 the roadmap quotes from Kenig–Ponce–Vega.
- **Plancherel for Riesz derivatives** — `‖D^s f‖₂ = ‖(2π|ξ|)^s f̂‖₂`, for Schwartz inputs ([`eLpNorm_rieszDeriv_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#SchwartzMap.eLpNorm_rieszDeriv_two)) and on the whole `L²` domain ([`IsRieszDerivOf.eNorm_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf.eNorm_eq)).
- **The domain of `D^s` on `L²` is `H^{s,2}`** — for `s ≥ 0`, an `L²` Riesz derivative exists exactly for functions in the Bessel-potential space ([`exists_isRieszDerivOf_iff_memSobolev`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.exists_isRieszDerivOf_iff_memSobolev)); at every real order it exists exactly where the homogeneous Sobolev seminorm is finite.
- **The composition law `D^s D^t = D^{s+t}`** — on `L²`, in positive dimension, whenever both successive derivatives exist ([`IsRieszDerivOf.comp`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf.comp)).
- **Even-order Riesz derivatives are powers of the Laplacian** — on Schwartz functions `D^{2n} = (−Δ)^n` ([`rieszDeriv_even`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/Even.html#SchwartzMap.rieszDeriv_even)), and in particular [`D² = −Δ`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/Even.html#SchwartzMap.rieszDeriv_two), which pins the `2π` normalization of the symbol.

### Notable definitions and infrastructure

- **The `L²` Riesz derivative** [`IsRieszDerivOf`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#MeasureTheory.Lp.IsRieszDerivOf) is the relation `ĝ = (2π|ξ|)^s f̂` almost everywhere. Being a relation, it expresses `D^s` on its natural domain rather than only on Schwartz functions, and for `s > −d/2` it [agrees with the Schwartz-level Riesz derivative](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/RieszDerivative/L2.html#SchwartzMap.isRieszDerivOf_toLp).
- **Integration by parts against the primitive** — [a bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/IntervalIntegral/IntegrationByParts.html#TauCeti.intervalIntegral.norm_integral_smul_le_of_forall_norm_integral_le) controlling `∫ψf` by uniform control of the partial integrals of `f`. It turns the van der Corput bounds into amplitude versions, the form §5.3's weighted integrals need.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 has uniqueness, linearity, `D⁰ = 1`, the composition law, Plancherel and the domain identification on `L²`, and `D² = −Δ` with its even-order generalization on Schwartz functions. Not established: the Bessel side `J^s`; commutation with translations, rotations and dilations; the comparison `‖D^s h‖₂ ≤ (2π)^s‖J^s h‖₂`; the Grafakos–Oh decay of `D^s f` for orders that are not even integers; all of §1.2 and §1.3.
- **Layer 5 is partial.** §5.1 is done; it is not shown whether the first-derivative case assumes `φ′` monotone, as the README's statement does. Neither §5.2 (the sphere's Fourier decay, leading term and ball growth) nor §5.3 (admissible dispersive phases) appears.
- **Layers 2–4 and 6–10 are unassessed.** Nothing for them appears in this window or in earlier reports. Layer 10 (stationary phase and curved hypersurfaces) is new to the README.

## The frontier

- **Admissible dispersive phases (§5.3).** The second-order van der Corput lemma with an amplitude is available. What remains is to split `Ω` into intervals where `φ″` is monotone and of one sign and absorb the weight `|φ″|^{1/2+iβ}`, giving the Kenig–Ponce–Vega bound `c_φ(1 + |β|)|t|^{−1/2}`.
- **The rest of §1.1.** The Bessel derivative on Schwartz functions; the symmetries and scaling of `D^s`; and the comparison with `J^s`, which should follow quickly from the `H^{s,2}` domain identification. The Grafakos–Oh decay and lower bound for non-even orders are the hard item, and Layer 3's sharpness statements need them.
- **Quadratic phases and stationary phase (§10.1–§10.2).** The README routes these through Mathlib's Gaussian Fourier transform and Tau Ceti's Morse lemma and non-stationary phase; their current state is not established here. They feed the decay of curved hypersurfaces in §10.3.
- **The Fourier decay of the sphere (§5.2).** This needs SpecialFunctionsHigherSpheres §1.2 for the polar-angle formula and AsymptoticExpansions §6.1's Fourier form of Watson's lemma for the endpoint pieces. It is the input to Stein–Tomas.
- **The Coifman–Meyer theorem (§2.2).** This is the gate to the Kato–Ponce inequality and the fractional chain rules; its current state is not established by these reports. The Littlewood–Paley characterization (§1.2) separately waits on PDE §7.1 and §2.3.
