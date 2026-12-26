<!--tauceti-status:v1 {"roadmap":"CriticalDispersiveScattering","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"radial bound, local compactness, exterior and ball Hardy bounds on Ḣ¹ (§1.2); symmetries, frames, compactness modulo symmetries (§§1.3–1.5)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"trapping for maximal solutions in §6.2 (needs §4.1); wave energy trapping §6.3; the cubic mass–energy threshold §6.4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"3478027f8c23c5eadf7623626f7114383effcde6cbe050214790a36fcf8354de","roadmap":"CriticalDispersiveScattering","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: CriticalDispersiveScattering

This file documents the status of the CriticalDispersiveScattering roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §6.1 (the ground state `W` and the sharp Sobolev inequality on complex `Ḣ¹`) is done, and so is §1.1 (the space `Ḣ¹` with its Fourier side and its free groups). §6.2 has its static estimates, and §1.2 has the diamagnetic inequality and the interval Hardy bound. The rest of Layer 1 has not started, and neither have Layers 2–5 and 7–11: the profile decompositions, the Cauchy theory, critical elements, rigidity, the threshold theorems, the Morawetz estimates and the I-method.

### Named results

- **The sharp Sobolev inequality on complex `Ḣ¹`**: every `f ∈ Ḣ¹` satisfies `‖f‖_{2*}²‖∇W‖₂² ≤ ‖W‖_{2*}²‖∇f‖₂²` ([`rpow_integral_norm_sobolevEmbeddingL_mul_kineticEnergyW_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.rpow_integral_norm_sobolevEmbeddingL_mul_kineticEnergyW_le)). Every energy threshold on the roadmap is measured against it.
- **The diamagnetic inequality**: for `f ∈ Ḣ¹`, `|f|` lies in the real space `D^{1,2}_0` and `|∇|f|| ≤ |∇f|` almost everywhere ([`exists_sobolevEmbeddingTopL_ae_eq_norm`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Diamagnetic.html#TauCeti.HomogeneousH1.exists_sobolevEmbeddingTopL_ae_eq_norm)). This is how the real sharp inequality reaches complex functions.
- **Energy trapping below `E(W)`**: no `f` with `‖∇f‖₂ = ‖∇W‖₂` has energy below `E(W)` ([`energyW_le_energy_of_norm_sq_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/Energy/Trapping.html#TauCeti.HomogeneousH1.energyW_le_energy_of_norm_sq_eq)). Below the threshold the kinetic and coercivity bounds hold with `δ₁ = (2δ₀/3)^{1/2}`, and above it they hold with `δ₂ = (2/3)δ₀^{1/2}`. In addition, a continuous curve with energy below `E(W)` stays on one side of the threshold ([`norm_sq_lt_kineticEnergyW_iff_of_isPreconnected`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/Energy/Trapping.html#TauCeti.HomogeneousH1.norm_sq_lt_kineticEnergyW_iff_of_isPreconnected)).
- **The ground state equation and identities**: `W` solves `−ΔW = W^{(d+2)/(d−2)}` ([`neg_laplacian_groundStateW`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Yamabe/Bubble/GroundState.html#TauCeti.Yamabe.neg_laplacian_groundStateW)), with `‖∇W‖₂² = ∫W^{2*} = (d(d − 2)/4)^{d/2}|S^d|` and `E(W) = ‖∇W‖₂²/d`.
- **The Fourier characterization of `Ḣ¹`**: an `L^{2*}` function lies in `Ḣ¹` exactly when its Fourier transform is a locally integrable `F` with `2π|ξ|F ∈ L²` ([`mem_range_sobolevEmbeddingL_iff_exists_fourier`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Fourier.html#TauCeti.HomogeneousH1.mem_range_sobolevEmbeddingL_iff_exists_fourier)). In particular `Ḣ¹ ∩ L² = H¹`.

### Notable definitions and infrastructure

- **The complex energy space** [`HomogeneousH1`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/H1/Basic.html#TauCeti.HomogeneousH1) is a Hilbert space with inner product `∫⟪∇f, ∇g⟫`. The weighted transform [`sqrtNegLaplacianFourierEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/Fourier.html#TauCeti.HomogeneousH1.sqrtNegLaplacianFourierEquiv), `f ↦ 2π|ξ|𝓕f`, identifies it isometrically with `L²`. Through this identification, Fourier multipliers on `L²` become operators on `Ḣ¹`.
- **The free groups.** [`phaseGroup`](https://taucetiproject.org/docs/TauCeti/Analysis/Sobolev/Homogeneous/PhaseGroup.html#TauCeti.HomogeneousH1.phaseGroup) makes `e^{itω(D)}` a strongly continuous unitary group on `Ḣ¹` for every continuous real phase `ω`, and the Schrödinger and half-wave groups are instances of it. [`waveGroup`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Sobolev/EnergyGroup.html#TauCeti.HomogeneousH1.waveGroup) is the unitary free wave group on `Ḣ¹ × L²`, diagonalized by the half-wave group. The frames of §1.4 and the decompositions of Layer 3 are built on these groups.
- **The energy** [`energy`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Semilinear/Energy/Basic.html#TauCeti.HomogeneousH1.energy), `E_μ(f) = ½‖∇f‖₂² + (μ/2*)∫|f|^{2*}` on `Ḣ¹`, is the functional that the Schrödinger threshold theorem and the trapping estimates are stated in.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done. §1.2 has the diamagnetic inequality and the interval Hardy bound. Still missing are the radial bound, local compactness, and the exterior and ball Hardy bounds. §§1.3–1.5 (symmetries, frames, compactness modulo symmetries) are untouched.
- **Layer 6 is partial.** §6.1 is done, and so are the static estimates and the gap of §6.2. Trapping for solutions is not done, because it needs the solutions of §4.1. §6.3 (the wave equation) and §6.4 (the cubic mass–energy threshold) are untouched.
- **Layers 2–5 and 7–11 are untouched.** Tau Ceti already has a notion of [scattering in `Ḣ¹ × L²`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Scattering.html#TauCeti.HomogeneousH1.ScattersInEnergySpace) for curves, built on the new wave group. Nothing in the index yet gives the solution theory of Layer 5.

## The frontier

- **Symmetries** (§1.3). Show that translations, the dilations `D_λ`, phases and conjugation are isometries of `Ḣ¹` and `L^{2*}`, and give their commutation relations with `e^{itΔ}` and `S(t)`. Now that the groups exist, nothing blocks this, and the frames of §1.4 depend on it.
- **The rest of §1.2.** This means the radial bound, local compactness via the local Rellich theorem, and the exterior and ball Hardy bounds. [Hardy's inequality on `ℝⁿ` for compactly supported `C¹` functions](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Euclidean.html#TauCeti.ofReal_mul_lintegral_inv_enorm_sq_mul_sq_le) is in place. The exterior bound on `Ḣ¹` is not.
- **Energy trapping for the wave equation** (§6.3). The static part follows from §6.2 because `E(f) ≤ E(f, g)`. What remains is to define the wave energy on `Ḣ¹ × L²` and derive the coercivity bounds. Trapping for solutions needs §5.3.
- **The `Ḣ¹` local theory for the energy-critical Schrödinger equation** (§4.1). This turns the trapping estimates for curves into statements about maximal solutions, and Layers 7–9 rest on it.
- **The cubic mass–energy threshold** (§6.4). This needs the Gagliardo–Nirenberg bound and the identities for `Q` from SolitaryWavesAndBlowUp.
