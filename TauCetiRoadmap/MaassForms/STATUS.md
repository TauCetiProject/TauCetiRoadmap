<!--tauceti-status:v1 {"roadmap":"MaassForms","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"L²(N, χ) with diamond projections and the Γ₁ comparison (0.5); the comparison of the weight-k Laplacian with the unitary convention (0.1)","state":"partial"},{"id":"Layer 1","remaining":"the comparison of S(N, 1, λ) with the MaassCuspForm carrier of AutomorphicFormsOnReductiveGroups §4.5","state":"partial"},{"id":"Layer 2","remaining":"K_{ir} near 0 for r ≠ 0 and K₀ asymptotics; modes as Bessel combinations; coefficients, decay and positivity (2.3–2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4205d0c07b16d070196a752264bd9fe051116e874ed66a73484d6ff9c3615410","roadmap":"MaassForms","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: MaassForms

This file documents the status of the MaassForms roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly done. Layer 1 is done except for one comparison: Maass forms, Maass cusp forms and the spectral parameter are all defined. Layer 2 has its Bessel-equation dichotomy and the Fourier expansion with the mode equation at every cusp, but not yet the Fourier–Whittaker coefficients, decay or positivity. Layers 3–8 have not begun.

### Named results

- **The solution space of the modified Bessel equation**: on (0, ∞) every solution is a unique combination αK_ν + βI_ν. Since I_ν grows, a solution that is O(e^{au}) for some a < 1 is a multiple of K_ν. This is the dichotomy the Fourier–Whittaker expansion needs ([`existsUnique_eqOn_mul_positiveAxisBesselK_add_mul_besselI_of_modified_bessel_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/SolutionSpace.html#Complex.existsUnique_eqOn_mul_positiveAxisBesselK_add_mul_besselI_of_modified_bessel_ode), [`exists_eqOn_mul_positiveAxisBesselK_of_modified_bessel_ode_of_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/SolutionSpace.html#Complex.exists_eqOn_mul_positiveAxisBesselK_of_modified_bessel_ode_of_isBigO)).
- **The Fourier expansion of a Maass form at every cusp**: the expansion runs over the shifted frequencies ν + ℤ fixed by the cusp multiplier, and each mode satisfies −y²g″ + (2πν/w)²y²g = λg ([`IsMaassForm.hasSum_fourierModeAt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/FourierMode.html#TauCeti.MaassForms.IsMaassForm.hasSum_fourierModeAt), [`IsMaassForm.deriv_deriv_fourierModeAt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/FourierMode.html#TauCeti.MaassForms.IsMaassForm.deriv_deriv_fourierModeAt)).
- **The Mellin transform of K_ν** (DLMF 10.43.19): ∫₀^∞ K_ν(y) y^{s−1} dy = 2^{s−2} Γ((s+ν)/2) Γ((s−ν)/2). Layer 6 needs this for the gamma factors ([`hasMellin_positiveAxisBesselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.html#Complex.hasMellin_positiveAxisBesselK)).
- **Independence of the Petersson product from the fundamental domain**: for automorphic f and g with the same nebentypus, ∫ f·ḡ dμ is the same over every measurable fundamental domain of PΓ₀(N) ([`IsAutomorphic.petersson_eq_setIntegral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Petersson.html#TauCeti.MaassForms.IsAutomorphic.petersson_eq_setIntegral)).
- **Cuspidality through the regular cusps**: all full-level cusp integrals vanish exactly when the constant term vanishes at every regular cusp ([`isCuspidal_iff_constantTerm_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/CuspIntegral.html#TauCeti.MaassForms.isCuspidal_iff_constantTerm_eq_zero)).

### Notable definitions and infrastructure

- **The spaces M(N, χ, λ) and S(N, χ, λ)** ([`maassFormSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Basic.html#TauCeti.MaassForms.maassFormSpace), [`maassCuspSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Basic.html#TauCeti.MaassForms.maassCuspSpace)) are complex subspaces of the functions on ℍ. They vanish for odd χ and embed under raising the level, and they are the carrier on which Hecke operators, the reflection and newforms will act.
- **The Bessel order** ([`besselOrder`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/SpectralParameter.html#TauCeti.MaassForms.besselOrder)) is ir for λ ≥ 1/4 and the real t = √(1/4 − λ) for exceptional λ. Its square is 1/4 − λ in both branches, so a single K-Bessel order covers the exceptional case too. The LMFDB title line R = 9.53369526 is [checked](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/SpectralParameter.html#TauCeti.MaassForms.spectralParameter_mem_Ioo_of_mem_Icc).
- **The positive-axis K-Bessel kernel** ([`positiveAxisBesselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.html#Complex.positiveAxisBesselK)) is defined for every complex order. It has the integral forms, the Bessel equation and exponential decay of the kernel and its derivative, and it [agrees with the slit-plane `K_ν`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Schlafli.html#Complex.besselK_ofReal_eq_positiveAxisBesselK) on x > 0.

### Roadmap coverage

**Layer 0 is partial.** Items 0.2–0.4 are done. Item 0.1 lacks the comparison with the unitary weight-k convention: only the holomorphic-convention [`weightLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/Basic.html#TauCeti.UpperHalfPlane.weightLaplacian) exists. Item 0.5 lacks L²(N, χ) with the diamond operators and the Γ₁ comparison.

**Layer 1 is partial.** Item 1.2 is done. Item 1.1 is done except for its comparison with the `MaassCuspForm` carrier of AutomorphicFormsOnReductiveGroups §4.5. A search of the tree did not find that carrier.

**Layer 2 is partial.**
- 2.1 is done except (iv) for K_{ir} with r ≠ 0 and for K₀; (iv) is proved for Re ν > 0.
- 2.2 has the modes, the expansion and the mode equation, but not the reduction of the modes to Bessel functions.
- 2.3–2.5 have not begun.

**Layers 3–8 are untouched.**

## The frontier

- **Modes as Bessel functions (end of 2.2)**: substitute g(y) = √y h(2π|ν|y/w) into the mode equation, so that the solution-space theorem gives g = α√y K + β√y I for ν ≠ 0. For ν = 0, show g = αy^s + βy^{1−s}, or α√y + β√y log y at s = 1/2. Both halves are now in place.
- **The Fourier–Whittaker coefficients (2.3)**: show that square-integrability forces β = 0, then define `fourierCoefficient` and `fourierCoefficientAt` and prove the limit characterization. This needs the item above.
- **Small-argument behaviour of K (2.1 (iv))**: show that K_{ir} is bounded on (0, 1] for r ≠ 0, and that K₀(u) = −log(u/2) − γ + o(1).
- **L²(N, χ) (second half of 0.5)**: the diamond action on L²(Γ₁(N)\ℍ), the χ-isotypic subspaces with their projections, and the relation petersson = D⁻¹·inner.
- **The weight-k comparison (0.1)**: Δ_k f = y^{−k/2}(Δ^{(u)}_k F + (k²/4 − k/2)F) with F = y^{k/2} f. The unitary operator itself is not yet defined.
