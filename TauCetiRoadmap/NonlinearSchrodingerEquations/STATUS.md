<!--tauceti-status:v1 {"roadmap":"NonlinearSchrodingerEquations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"mass, energy, H¹ characterisation of kinetic energy, Gaussian checks; the solution notion and Duhamel equivalence (§1.2); scattering (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","state":"untouched"},{"id":"Layer 13","state":"untouched"}],"readme_sha":"d0b0cce1604eb0a20aad9729e2eda1858a5bc8eb897455a5bf10a4430bb47567","roadmap":"NonlinearSchrodingerEquations","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: NonlinearSchrodingerEquations

This file documents the status of the NonlinearSchrodingerEquations roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap is just getting started. In Layer 1 the momentum and variance observables are defined and their basic theory is proved. The rest of Layer 1 has not landed, in particular the notion of solution, and neither has anything in Layers 2–13.

### Named results

- **Momentum in physical space** — for `f ∈ H¹`, the Fourier-side momentum `∫ 2π|f̂(ξ)|² ξ dξ` equals `Im ∫ f̄∇f`. In coordinates this is [`momentum_eq_sum_im_inner_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.momentum_eq_sum_im_inner_smul), and componentwise it is [`inner_momentum_eq_im_inner`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.inner_momentum_eq_im_inner).
- **The momentum bound** — `|P(f)| ≤ ‖f‖₂‖∇f‖₂` for `f ∈ H¹` ([`norm_momentum_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.norm_momentum_le)). Together with the difference estimate, this makes the momentum continuous for the `H¹` distance ([`tendsto_momentum`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.tendsto_momentum)).
- **The modulation shift of the momentum** — multiplying `f ∈ H¹` by `e^{2πi⟨v, x⟩}` adds `2π‖f‖₂² v` to the momentum ([`momentum_eq_add_smul_of_ae_eq_fourierChar_smul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.momentum_eq_add_smul_of_ae_eq_fourierChar_smul)). This is the Fourier-side form of the Galilean momentum law of Layer 2.
- **The variance on the Fourier side** — the variance of `f` is `(2π)⁻²` times the `Ḣ¹` seminorm squared of `𝓕⁻f` ([`eHomogeneousSobolevNorm_fourierInv_one_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.eHomogeneousSobolevNorm_fourierInv_one_sq)). So `V(f) < ∞` exactly when `|x|f ∈ L²`, and exactly when `𝓕⁻f ∈ H¹`.

### Notable definitions and infrastructure

- **The momentum** [`momentum`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.momentum) is defined for every `L²` function, vector-valued included, through the Fourier transform. Layer 7 is to prove that it is conserved, and Layer 2 is to prove how it transforms.
- **The variance** [`variance`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Observables.html#MeasureTheory.Lp.variance) takes values in `[0, ∞]`. Glassey's blow-up argument in Layer 9 rests on it, and it is the weight that defines the space `Σ` used in Layer 10.
- **Plancherel for `L²` representatives** [`eLpNorm_fourier_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/Fourier/LpSpace.html#MeasureTheory.Lp.eLpNorm_fourier_eq) is used together with the order-one formula for the homogeneous Sobolev seminorm. Together they let kinetic energy be handled as the `Ḣ¹` seminorm on the Fourier side.

### Roadmap coverage

Layer 1 is partial. In §1.1 the momentum and variance are done, with the momentum bound, the continuity of the momentum, the finiteness criterion for the variance and the modulation check. Still missing from §1.1 are the mass, the potential term and energy as named quantities, the `H¹` characterisation of finite kinetic energy, `Σ` as `{f ∈ H¹ : V(f) < ∞}`, and the Gaussian checks. The solution notion and Duhamel equivalence of §1.2 and the scattering notions of §1.3 have not landed. Layers 2–13 are untouched. This includes Layers 7 and 9: the quantities they track now exist, but nothing about solutions does.

## The frontier

- **The rest of §1.1** — define the mass, the potential term and the energy. Prove that finite kinetic energy is equivalent to membership in `H¹` through `MemSobolev 1 2`, and work out the Gaussian values of mass, kinetic energy, variance and momentum.
- **Solutions of NLS (§1.2)** — the weak solution class with the Strichartz-exponent integrability condition, its equivalence with Duhamel's formula through Tau Ceti's retarded integral, restarting and gluing, and maximal solutions. Every later layer depends on this.
- **Scattering notions (§1.3)** — the profile `e^{−itΔ}u(t)` and scattering in `L²`, `H¹` and `Σ`. These need §1.2.
- **Symmetries (Layer 2)** — scaling, translations, phases and the Galilean transformation of solutions. The momentum law `P(u_v) = P(u) + (v/2)M(u)` should follow from the modulation shift already proved, once §1.2 exists.
- **Nonlinear estimates (Layer 3)** — Lebesgue and Strichartz bounds for `|u|^α u` and Gagliardo–Nirenberg, which comes from the IncompressibleFluids roadmap. These lead to conservation of mass and energy.
