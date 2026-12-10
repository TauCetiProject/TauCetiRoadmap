<!--tauceti-status:v1 {"roadmap":"CriticalDispersiveScattering","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Fourier side and free groups on Ḣ¹; diamagnetic, radial, local compactness, exterior and ball Hardy bounds; §§1.3–1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the sharp Sobolev inequality for complex Ḣ¹; energy trapping §§6.2–6.3; the cubic mass–energy threshold §6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"bc3ed8eb10140146bf3b702f1d2a3d413cae36ff45f5c290c14610530fd9602f","roadmap":"CriticalDispersiveScattering","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: CriticalDispersiveScattering

This file documents the status of the CriticalDispersiveScattering roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ground state `W` of §6.1 is done, with its equation and identities, except that the sharp Sobolev inequality is proved for real functions only. Layer 1 has begun: the complex space `Ḣ¹` exists with its Hilbert structure and Sobolev embedding, and Hardy's inequality is proved on an interval. The profile decompositions, the Cauchy theory, critical elements, rigidity, the threshold theorems and the Morawetz estimates (Layers 2–5 and 7–10) have not begun.

### Named results

- **The ground state equation** — `W(x) = (1 + |x|²/(d(d − 2)))^{−(d−2)/2}` solves `−ΔW = W^{(d+2)/(d−2)}` in every dimension `d ≥ 3` ([`neg_laplacian_groundStateW`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.neg_laplacian_groundStateW)).
- **The energy identities for `W`** — `‖∇W‖₂² = ∫W^{2*} = (d(d − 2)/4)^{d/2}|S^d|` ([`kineticEnergyW_eq_rpow_mul_roundSphereVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.kineticEnergyW_eq_rpow_mul_roundSphereVolume)) and `E(W) = ‖∇W‖₂²/d` ([`energyW_eq_kineticEnergyW_div_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.energyW_eq_kineticEnergyW_div_finrank)). These are the numbers that define every threshold on the roadmap.
- **The sharp Sobolev inequality normalised by `W`** — every real `u ∈ D^{1,2}` satisfies `‖u‖_{2*}²‖∇W‖₂² ≤ ‖W‖_{2*}²‖∇u‖₂²`. The roadmap needs this for complex `f ∈ Ḣ¹`, so it is not yet in its final form ([`rpow_integral_sobolevEmbeddingL_mul_kineticEnergyW_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.rpow_integral_sobolevEmbeddingL_mul_kineticEnergyW_le)).
- **Hardy's inequality on a bounded interval, with its best constant** — for `p > 1` and `F(0) = 0`, `∫₀^a (|F|/x)^p ≤ (p/(p − 1))^p ∫₀^a |F′|^p`, and no smaller constant works ([`isLeast_hardy_deriv_Ioc_constant`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Interval.html#TauCeti.isLeast_hardy_deriv_Ioc_constant)). The case `p = 2` gives the constant-`4` bound of §1.2.
- **The weak-gradient description of `Ḣ¹`** — an `L^{2*}` function lies in `Ḣ¹` exactly when its real and imaginary parts have `L²` weak gradients ([`mem_range_sobolevEmbeddingL_iff_hasWeakFDerivOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/H1.html#TauCeti.HomogeneousH1.mem_range_sobolevEmbeddingL_iff_hasWeakFDerivOn)).

### Notable definitions and infrastructure

- **The complex homogeneous space** [`HomogeneousH1`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/H1.html#TauCeti.HomogeneousH1) is built from two copies of the real space `D^{1,2}_0`. It is a Hilbert space with inner product `∫⟪∇f, ∇g⟫` and a dense image of complex test functions, and it embeds in `L^{2*}`. It is the space in which the Schrödinger threshold theorem is stated. Its Sobolev constant carries an extra factor `√2` and is not the sharp one.
- **The ground state** [`groundStateW`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.groundStateW) is identified with a rescaled Yamabe bubble. This identification transfers Tau Ceti's bubble computations to `W` and will feed the energy-trapping estimates of §6.2–§6.3.
- **`Lᵖ(μ; ℂ)` as a complexification** [`Lp.complexificationEquiv`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/Complexification.html#MeasureTheory.Lp.complexificationEquiv) lets real Sobolev results be applied to the real and imaginary parts of complex functions separately.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 has the Hilbert structure, the density of test functions and the Sobolev bound. It lacks the Fourier description of `Ḣ¹` (and with it `Ḣ¹ ∩ L² = H¹`) and the free Schrödinger, half-wave and wave groups on the energy spaces. §1.2 has only the interval Hardy bound. The diamagnetic inequality, the radial bound, local compactness and the exterior and ball Hardy bounds are missing. §§1.3–1.5 (symmetries, frames, compactness modulo symmetries) are untouched.
- **Layer 6 is partial.** §6.1 is done except for the complex sharp inequality. §§6.2–6.4 are untouched.
- **Layers 2–5 and 7–10 are untouched.**

## The frontier

- **The diamagnetic inequality** (§1.2). Prove that `|f| ∈ D^{1,2}` with `|∇|f|| ≤ |∇f|` for `f ∈ Ḣ¹`. This closes §6.1 by carrying the real sharp Sobolev inequality to complex `Ḣ¹`. The roadmap's route uses Tau Ceti's existing weak chain rule.
- **The Fourier side and the free groups on `Ḣ¹`** (§1.1). Prove `‖∇f‖₂² = ∫(2π|ξ|)²|𝓕f|²` and the converse, then extend the Schrödinger and wave propagators to strongly continuous groups on `Ḣ¹` and `Ḣ¹ × L²`. The roadmap says Tau Ceti's main branch already supplies the propagators and the Hardy–Littlewood–Sobolev inequality needed for `D⁻¹`.
- **The rest of §1.2.** The radial bound, local compactness through the local Rellich theorem, and the exterior and ball Hardy bounds, which build on the interval Hardy inequality now in place.
- **Energy trapping** (§6.2–§6.3). The variational estimates below `W` follow from the sharp inequality and the identities. They need the complex inequality first, plus the Schrödinger and wave energy functionals on `Ḣ¹`.
- **Symmetries and compactness modulo symmetries** (§§1.3–1.5). These are the prerequisites for the profile extraction of Layer 2 and the decompositions of Layer 3.
