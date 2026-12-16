<!--tauceti-status:v1 {"roadmap":"MaassForms","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe","ts":"2026-12-15T06:40:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"L²(N, χ) with diamond projections and the Γ₁ comparison; the comparison of the weight-k Laplacian with the unitary convention","state":"partial"},{"id":"Layer 1","remaining":"IsMaassForm, IsMaassCuspForm and their submodules; the spectral parameter and besselOrder","state":"untouched"},{"id":"Layer 2","remaining":"small-argument bounds for K_ir and K_0, the K/I dichotomy (2.1); modes, the Fourier–Whittaker expansion, decay and positivity (2.2–2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4205d0c07b16d070196a752264bd9fe051116e874ed66a73484d6ff9c3615410","roadmap":"MaassForms","to_sha":"46823f4f3d63688b79a29b2ea7f40ec858f0d2fe"}-->
# Status: MaassForms

This file documents the status of the MaassForms roadmap up until `46823f4` (2026-12-15T06:40:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is mostly done: automorphy with nebentypus, the cusps of Γ₀(N), the Petersson product and the energy identity are proved, but L²(N, χ) and the weight-k comparison are still missing. Layer 2 has begun with the K-Bessel supplements, most of which are now proved. Maass forms are not yet defined, so Layer 1 and Layers 3–8 have not begun.

### Named results

- **The Mellin transform of K_ν** (DLMF 10.43.19): ∫₀^∞ K_ν(y) y^{s−1} dy = 2^{s−2} Γ((s+ν)/2) Γ((s−ν)/2). This is the identity Layer 6 needs for the gamma factors of a Maass `L`-function ([`hasMellin_positiveAxisBesselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.html#Complex.hasMellin_positiveAxisBesselK)).
- **The area of Γ₀(N)\ℍ**: [SL(2, ℤ) : Γ₀(N)]·π/3 = (π/3)·N·∏_{p ∣ N}(1 + 1/p) ([`quotientVolume_Gamma0_univ_eq_mul_prod`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#CongruenceSubgroup.quotientVolume_Gamma0_univ_eq_mul_prod)).
- **Independence of the Petersson product from the fundamental domain**: for automorphic f and g with the same nebentypus, ∫ f·ḡ dμ is the same over every measurable fundamental domain of the effective group ([`IsAutomorphic.petersson_eq_setIntegral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Petersson.html#TauCeti.MaassForms.IsAutomorphic.petersson_eq_setIntegral)).
- **Cuspidality through the regular cusps**: all the full-level cusp integrals vanish exactly when the constant term vanishes at every regular cusp. Irregular cusps contribute nothing ([`isCuspidal_iff_constantTerm_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/CuspIntegral.html#TauCeti.MaassForms.isCuspidal_iff_constantTerm_eq_zero)).
- **The energy identity for the hyperbolic Laplacian**: for compactly supported functions, ∫ (Δf)·ḡ dμ is the Euclidean Dirichlet pairing of their gradients. This gives the symmetry of Δ and is the bridge to the Friedrichs form ([`integral_hyperbolicLaplacian_mul_conj`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/Energy.html#TauCeti.UpperHalfPlane.integral_hyperbolicLaplacian_mul_conj)).

### Notable definitions and infrastructure

- **The effective group PΓ₀(N)** ([`gamma0PSL`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/DirichletDomain.html#TauCeti.CongruenceSubgroup.gamma0PSL)) is the image of Γ₀(N) in PSL(2, ℝ). Fundamental domains, square-integrability and the [Petersson product](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Petersson.html#TauCeti.MaassForms.petersson) are all built on it.
- **The cusp multiplier** ([`cuspMultiplier`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Cusp/Multiplier.html#TauCeti.cuspMultiplier)) is χ(1 + wac) at the cusp a/c of width w. It fixes the shifted frequencies that every all-cusp Fourier expansion will need.
- **The positive-axis K-Bessel kernel** ([`positiveAxisBesselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.html#Complex.positiveAxisBesselK)) is defined for every complex order. It comes with Schläfli's and Macdonald's integral forms, the Bessel equation, evenness in the order, and uniform exponential decay on vertical strips. It is the function the Fourier–Whittaker expansion will be written in.

### Roadmap coverage

**Layer 0 is partial.**
- **0.2, 0.3 and 0.4 are done.** The cusp count Σ_{d ∣ N} φ(gcd(d, N/d)), which the last report listed as open, is in the tree as [`card_cuspOrbit_Gamma0`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Cusp/Count.html#TauCeti.card_cuspOrbit_Gamma0).
- **0.1 is missing only the comparison with the unitary convention.** The smoothness predicate and a weight-k Laplacian are in place.
- **0.5 is missing its second half**: the diamond operators, L²(N, χ) and the Γ₁ comparison.

**Layer 2 is partial.** In 2.1, items (i), (ii), (iii) and (v) are proved, and (iv) is proved for Re ν > 0. The rest of 2.1 and all of 2.2–2.5 remain.

**Layers 1 and 3–8 are untouched.**

## The frontier

- **Maass forms and Maass cusp forms (1.1)**: define `IsMaassForm` and `IsMaassCuspForm` with their submodules, prove the parity vanishing, and prove the embedding under level raising. Smoothness, automorphy, square-integrability and cuspidality are all in place, so this is mainly assembly.
- **The spectral parameter (1.2)**: the real and exceptional parameters, `besselOrder`, the identities λ = 1/4 ± r², and the LMFDB `spectral_parameter` dictionary. This is elementary and independent of the rest.
- **The rest of the K-Bessel supplements (2.1)**: the bound on K_{ir} near 0 for r ≠ 0, the logarithmic behaviour of K₀, and the dichotomy that a decaying solution of the Bessel equation is a multiple of K_ν. The [K–I Wronskian](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/Equation.html#Complex.besselK_mul_deriv_besselI_sub) exists for the slit-plane `Complex.besselK`. No identification of that function with the positive-axis kernel was found. After these come the modes and the mode equation (2.2), and then the Fourier–Whittaker expansion (2.3).
- **L²(N, χ) (second half of 0.5)**: the diamond action on L²(Γ₁(N)\ℍ), the χ-isotypic subspaces with their projections and orthogonal sum, and the relation petersson = D⁻¹·inner. This uses CongruenceSpectralGap §0.1 at Γ₁(N).
- **The weight-k comparison (0.1)**: Δ_k f = y^{−k/2}(Δ^{(u)}_k F + (k²/4 − k/2)F) with F = y^{k/2} f. A weight-k Laplacian exists in the holomorphic convention ([`weightLaplacian`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/Basic.html#TauCeti.UpperHalfPlane.weightLaplacian)), but the unitary operator and the identity do not.
