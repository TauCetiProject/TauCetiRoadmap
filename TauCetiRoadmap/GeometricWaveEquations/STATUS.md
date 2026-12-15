<!--tauceti-status:v1 {"roadmap":"GeometricWaveEquations","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Q_{αβ} and Lorentz invariance in §1.1; the Foschi–Klainerman theorem, the Klainerman–Machedon estimate and its failure for ∂ₜ(φψ), and forcing terms (§§1.2–1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"everything; generic sequence-level frequency envelopes (frequencyEnvelopeOf) exist and await application to data","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"e446bd192a83e5f1dc0f41d17b2c7ebecbf1db51a821111f26d9e095aa904785","roadmap":"GeometricWaveEquations","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GeometricWaveEquations

This file documents the status of the GeometricWaveEquations roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the opening of Layer 1 exists: the null form `Q₀`, its Leibniz-rule identity, and the symbol identities and angle bounds on the cone (§1.1). None of the analysis has begun. That covers the bilinear estimates for free waves, the wave Sobolev spaces `H^{s,θ}`, wave maps, the gauge theories and the Zakharov system.

### Named results

- **The Leibniz rule for the wave operator** — for `C²` functions, `2Q₀(φ, ψ) = P(φψ) − φPψ − ψPφ`, so `Q₀ = ½P(φψ)` on free waves. This is the route from §1.2 to the null-form estimates. It is proved assuming `C²` time and space sections ([`two_mul_nullFormQ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/NullForm.html#TauCeti.two_mul_nullFormQ₀)) and, separately, joint `C²` regularity ([`two_mul_nullFormQ₀_of_contDiffAt`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/NullForm.html#TauCeti.two_mul_nullFormQ₀_of_contDiffAt)).
- **The symbol identities on the cone** — `2(|η||ζ| ∓ η·ζ)` factor through `|η| + |ζ| − |η + ζ|` and `|η + ζ| − ||η| − |ζ||`. Also `||η|ζ − |ζ|η|² = |η||ζ|(|η| + |ζ| + |η + ζ|)(|η| + |ζ| − |η + ζ|)` ([`two_mul_norm_mul_norm_sub_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CauchySchwarzDefect.html#TauCeti.two_mul_norm_mul_norm_sub_inner), [`norm_norm_smul_sub_norm_smul_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CauchySchwarzDefect.html#TauCeti.norm_norm_smul_sub_norm_smul_sq)).
- **The angle bounds for `|η ∧ ζ|²`** — the Gram defect `|η|²|ζ|² − (η·ζ)²` is at most `4|η||ζ||η + ζ|(|η| + |ζ| − |η + ζ|)` and at most `2|η||ζ||η + ζ|(|η + ζ| − ||η| − |ζ||)`. These are the roadmap's two bounds, with explicit constants ([`norm_sq_mul_norm_sq_sub_inner_sq_le_four_mul_norm_add_norm_sub_norm_add`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CauchySchwarzDefect.html#TauCeti.norm_sq_mul_norm_sq_sub_inner_sq_le_four_mul_norm_add_norm_sub_norm_add), [`norm_sq_mul_norm_sq_sub_inner_sq_le_two_mul_norm_add_sub_abs`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CauchySchwarzDefect.html#TauCeti.norm_sq_mul_norm_sq_sub_inner_sq_le_two_mul_norm_add_sub_abs)). They rest on a Heron-type factorisation of four times the Gram defect ([`four_mul_norm_sq_mul_norm_sq_sub_inner_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/CauchySchwarzDefect.html#TauCeti.four_mul_norm_sq_mul_norm_sq_sub_inner_sq)).

### Notable definitions and infrastructure

- **The wave operator and time derivative on `ℝ × E`.** These are [`waveOp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Operator.html#TauCeti.waveOp) and [`timeDeriv`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Operator.html#TauCeti.timeDeriv), the pointwise `P` and `∂ₜ` of the roadmap's `Suggested.lean`. Every later equation in the roadmap is stated through them.
- **The null form `Q₀`.** [`nullFormQ₀`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/NullForm.html#TauCeti.nullFormQ₀) is defined for real functions, with symmetry and its diagonal `(∂ₜφ)² − |∇φ|²`. The estimates of §§1.3–1.4 will be stated for it.
- **Frequency envelopes, from elsewhere in Tau Ceti.** The sequence-level envelope [`frequencyEnvelopeOf`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecificLimits/FrequencyEnvelope.html#TauCeti.frequencyEnvelopeOf) already exists, with its `ℓ²` identity and slow variation. It was not written for this roadmap, but Layer 6.1 can apply it to Littlewood–Paley pieces of the data.

### Roadmap coverage

Layer 1 is partial. §1.1 has the definition of `Q₀`, the identity, the symbol identities and the `|η ∧ ζ|²` bounds. Within §1.1, the forms `Q_{αβ}`, Lorentz invariance and the plane-wave and Nirenberg checks are still missing. §§1.2–1.4 have not started: the Foschi–Klainerman bilinear theorem, the Klainerman–Machedon estimate, the failure of `∂ₜ(φψ) ∈ L²` and the forcing estimates. Layers 2 through 12 are untouched. A search of the tree index finds no wave Sobolev norm, no wave-map, Yang–Mills–Higgs, Maxwell–Klein–Gordon or Zakharov definitions, and none of the `Suggested.lean` names beyond the three above.

## The frontier

- **Finish §1.1.** Remaining are the forms `Q_{αβ}(φ, ψ) = ∂_αφ∂_βψ − ∂_βφ∂_αψ`, the Lorentz invariance of `Q₀` and of the span of the `Q_{αβ}`, and the plane-wave and Nirenberg checks. The pieces needed for these are already in place.
- **The one-dimensional Klainerman–Machedon estimate (§1.3, `d = 1`).** Free waves are `F(t + x) + G(t − x)` (d'Alembert's formula is already in Tau Ceti), and `Q₀` pairs only `F′G′`. Because of this, it needs no Fourier analysis.
- **The failure of `∂ₜ(φψ) ∈ L²` in `d = 3` (§1.3).** This is the counterexample `not_exists_lintegral_timeDeriv_mul_sq_le` that shows why null structure is needed. It needs a free-wave predicate (`IsFreeWave`), which has not been defined yet.
- **The Foschi–Klainerman bilinear theorem (§1.2).** This is the analytic core of Layer 1. It needs the half-wave decomposition, cone–cone intersection measures and Plancherel on `ℝ × E`, and the Klainerman–Machedon estimate for `d ≥ 2` follows from it through the Leibniz rule.
- **The wave Sobolev spaces `H^{s,θ}` (Layer 2).** Nothing has been done yet, beginning with the norm `waveSobolevSq` and its half-wave splitting against the restriction spaces of FourierRestrictionSpacesAndKdV.
