<!--tauceti-status:v1 {"roadmap":"AlmostPeriodicityAndBohrSets","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"mconvolution, Young's inequalities, energy of measures and the finite-set transfer","state":"untouched"},{"id":"Layer 1","remaining":"Khintchine for general even moments, Marcinkiewicz–Zygmund, and the sampling estimate 1.2","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"75103b87b73a3646f9f5e69b2a9a0fa5987d0f6dfe73f6fd6de25d19f7778281","roadmap":"AlmostPeriodicityAndBohrSets","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: AlmostPeriodicityAndBohrSets

This file documents the status of the AlmostPeriodicityAndBohrSets roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has barely begun. One identity from Layer 1's moment inequalities has landed. Nothing else is established from Layer 0's convolution through to the Freiman–Ruzsa theorem on the quantitative side, or in the almost periodic and weakly almost periodic theory on the qualitative side.

### Named results

- **The second-moment identity for Rademacher sums**: for pairwise independent random signs εᵢ and fixed vectors vᵢ, 𝔼‖Σ εᵢvᵢ‖² = Σ ‖vᵢ‖². This is the m = 1 case of Khintchine's inequality, where the bound holds with equality. It is proved under pairwise rather than full independence. ([`integral_norm_sum_smul_sq_eq_sum_norm_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Rademacher/SecondMoment.html#TauCeti.Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq))

### Roadmap coverage

Layer 1 is partial. Only the m = 1 equality case of Khintchine is in. Still missing are Khintchine for general even moments with constant mᵐ, the Marcinkiewicz–Zygmund inequality with constant (4m)ᵐ, and the sampling estimate of 1.2. Nothing has landed for Layer 0 (convolution and energy for a bi-invariant measure), Layers 2–3 (Croot–Sisask, Ruzsa calculus and Balog–Szemerédi–Gowers for measures), Layers 4–7 (Peter–Weyl Fourier analysis and Bohr sets, Chang's lemma and the quasi-polynomial Bogolyubov–Ruzsa lemma, regular Bohr sets, coset progressions and Freiman–Ruzsa), or Layers 8–11 (almost periodic and weakly almost periodic functions, the invariant mean, the compactifications and the general Bogolyubov theorem).

## The frontier

- **Khintchine's inequality for even moments.** The remaining step is 𝔼|Σ εᵢzᵢ|^{2m} ≤ mᵐ(Σ |zᵢ|²)ᵐ for independent signs and complex scalars, for every m ≥ 1. The README's route is to prove the real case first and pass to complex scalars by Minkowski's inequality in Lᵐ. The landed second-moment identity is its base case.
- **Marcinkiewicz–Zygmund.** This is 𝔼|Σ Xᵢ|^{2m} ≤ (4m)ᵐ 𝔼(Σ |Xᵢ|²)ᵐ for independent mean-zero complex variables, obtained by symmetrisation against an independent copy. It needs Khintchine for even moments.
- **Convolution on a bi-invariant measured group (Layer 0).** The definition `mconvolution`, Young's inequality in both forms, energy, and agreement with Mathlib's convolutions are all still to come. This layer does not depend on Layer 1 and can proceed in parallel. Layers 1.2 and 2 need it.
- **The Croot–Sisask lemma.** This is the first headline of the roadmap. It needs both Layer 0 and the sampling estimate of 1.2, which in turn needs Marcinkiewicz–Zygmund.
- **Almost periodic functions and the Bohr compactification (Layer 8).** This begins the qualitative side. It is largely independent of Layers 0–3, but it uses the unitary Bohr sets of Layer 4.
