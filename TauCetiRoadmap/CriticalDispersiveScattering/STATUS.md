<!--tauceti-status:v1 {"roadmap":"CriticalDispersiveScattering","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"free Schrödinger, half-wave and wave groups on Ḣ¹ and Ḣ¹×L²; diamagnetic, radial, local compactness, exterior and ball Hardy bounds; §§1.3–1.5","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the sharp Sobolev inequality for complex Ḣ¹; energy trapping §§6.2–6.3; the cubic mass–energy threshold §6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"3478027f8c23c5eadf7623626f7114383effcde6cbe050214790a36fcf8354de","roadmap":"CriticalDispersiveScattering","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: CriticalDispersiveScattering

This file documents the status of the CriticalDispersiveScattering roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ground state `W` of §6.1 is done, with its equation and identities, except that the sharp Sobolev inequality is proved only for real functions. In Layer 1 the complex space `Ḣ¹` is built: it has its Hilbert structure, its Sobolev embedding, and both its weak-gradient and Fourier descriptions. The free groups on the energy spaces, most of the inequalities of §1.2, and §§1.3–1.5 are still missing. Layers 2–5 and 7–11 have not begun: the profile decompositions, the Cauchy theory, critical elements, rigidity, the threshold theorems, the Morawetz estimates and the I-method.

### Named results

- **The ground state equation**: `W(x) = (1 + |x|²/(d(d − 2)))^{−(d−2)/2}` solves `−ΔW = W^{(d+2)/(d−2)}` in every dimension `d ≥ 3` ([`neg_laplacian_groundStateW`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.neg_laplacian_groundStateW)).
- **The energy identities for `W`**: `‖∇W‖₂² = ∫W^{2*} = (d(d − 2)/4)^{d/2}|S^d|` ([`kineticEnergyW_eq_rpow_mul_roundSphereVolume`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.kineticEnergyW_eq_rpow_mul_roundSphereVolume)) and `E(W) = ‖∇W‖₂²/d` ([`energyW_eq_kineticEnergyW_div_finrank`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.energyW_eq_kineticEnergyW_div_finrank)). These numbers define every threshold on the roadmap.
- **The sharp Sobolev inequality normalised by `W`**: every real `u ∈ D^{1,2}` satisfies `‖u‖_{2*}²‖∇W‖₂² ≤ ‖W‖_{2*}²‖∇u‖₂²` ([`rpow_integral_sobolevEmbeddingL_mul_kineticEnergyW_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.rpow_integral_sobolevEmbeddingL_mul_kineticEnergyW_le)). The roadmap needs it for complex `f ∈ Ḣ¹`, so this is not yet its final form.
- **The Fourier characterization of `Ḣ¹`**: an `L^{2*}` function lies in `Ḣ¹` exactly when its Fourier transform is a locally integrable `F` with `2π|ξ|F ∈ L²` ([`mem_range_sobolevEmbeddingL_iff_exists_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Fourier.html#TauCeti.HomogeneousH1.mem_range_sobolevEmbeddingL_iff_exists_fourier)). Together with the Plancherel formula `‖∇f‖₂² = ∫(2π|ξ|)²|𝓕f|²` ([`norm_sq_eq_integral_fourierRep`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Fourier.html#TauCeti.HomogeneousH1.norm_sq_eq_integral_fourierRep)), it gives `Ḣ¹ ∩ L² = H¹` ([`exists_sobolevEmbeddingL_ae_eq_iff_memSobolev`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Fourier.html#TauCeti.HomogeneousH1.exists_sobolevEmbeddingL_ae_eq_iff_memSobolev)).
- **Hardy's inequality on a bounded interval, with its best constant**: for `p > 1` and `F(0) = 0`, `∫₀^a (|F|/x)^p ≤ (p/(p − 1))^p ∫₀^a |F′|^p`, and no smaller constant works ([`isLeast_hardy_deriv_Ioc_constant`](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Interval.html#TauCeti.isLeast_hardy_deriv_Ioc_constant)). The case `p = 2` gives the constant-`4` bound of §1.2.

### Notable definitions and infrastructure

- **The complex homogeneous space** [`HomogeneousH1`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/H1.html#TauCeti.HomogeneousH1) is built from two copies of the real space `D^{1,2}_0`. It is a Hilbert space with inner product `∫⟪∇f, ∇g⟫`, it embeds in `L^{2*}` (with a non-sharp constant), and it consists exactly of the `L^{2*}` functions whose real and imaginary parts have `L²` weak gradients. The Schrödinger threshold theorem is stated in this space.
- **The weighted Fourier isometry** [`sqrtNegLaplacianFourierEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Fourier.html#TauCeti.HomogeneousH1.sqrtNegLaplacianFourierEquiv) identifies `Ḣ¹` with `L²` by `f ↦ 2π|ξ|𝓕f`. Its inverse is [`D⁻¹`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Fourier.html#TauCeti.HomogeneousH1.invSqrtNegLaplacian), an isometry of `L²` onto `Ḣ¹`. This turns Fourier multipliers on `L²` into operators on `Ḣ¹`, which is how §1.1 defines the free groups.
- **The ground state** [`groundStateW`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.groundStateW) is identified with a rescaled Yamabe bubble. This brings Tau Ceti's bubble computations to `W`.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done except for the groups. The Hilbert structure, density, the Sobolev bound, the Fourier side, `Ḣ¹ ∩ L² = H¹` and `D⁻¹` are all in place. The Schrödinger and half-wave groups on `Ḣ¹` and the free wave group on `Ḣ¹ × L²` are not. §1.2 has only the interval Hardy bound. The diamagnetic inequality, the radial bound, local compactness, and the exterior and ball Hardy bounds are missing. §§1.3–1.5 (symmetries, frames, compactness modulo symmetries) are untouched.
- **Layer 6 is partial.** §6.1 is done except for the complex sharp inequality. §§6.2–6.4 are untouched.
- **Layers 2–5 and 7–11 are untouched.**

## The frontier

- **The free groups on the energy spaces** (§1.1). Extend `e^{itΔ}` and `e^{−itD}` to strongly continuous unitary groups on `Ḣ¹`, and the free wave to a group on `Ḣ¹ × L²`. Conjugating through the new Fourier isometry with `L²` should reduce these to unimodular multipliers there, and `D⁻¹` is now available.
- **The diamagnetic inequality** (§1.2). Show `|f| ∈ D^{1,2}` with `|∇|f|| ≤ |∇f|` for `f ∈ Ḣ¹`. This would complete §6.1 by carrying the real sharp Sobolev inequality to complex `Ḣ¹`.
- **The rest of §1.2.** The radial bound, local compactness via the local Rellich theorem, and the exterior and ball Hardy bounds. The interval bound is in place, and so is [Hardy's inequality on `ℝⁿ` for compactly supported `C¹` functions](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Hardy/Euclidean.html#TauCeti.ofReal_mul_lintegral_inv_enorm_sq_mul_sq_le). Neither is the exterior bound on `Ḣ¹`.
- **Energy trapping** (§§6.2–6.3). These follow from the sharp inequality and the identities. They need the complex inequality first, and the Schrödinger and wave energy functionals on `Ḣ¹`.
- **Symmetries and compactness modulo symmetries** (§§1.3–1.5). These come before the profile extraction of Layer 2 and the decompositions of Layer 3. The frames of §1.4 also need the free groups.
