<!--tauceti-status:v1 {"roadmap":"MaassForms","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"L²(N, χ) with diamond projections and the Γ₁ comparison (0.5); the comparison of the weight-k Laplacian with the unitary convention (0.1)","state":"partial"},{"id":"Layer 1","remaining":"the comparison of S(N, 1, λ) with the MaassCuspForm carrier of AutomorphicFormsOnReductiveGroups §4.5","state":"partial"},{"id":"Layer 2","remaining":"positivity of the eigenvalue (2.5); K_{ir} (r ≠ 0) and K₀ near 0 (2.1 (iv)); the level-one comparison with §4.5 (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"c33d38814a9d07bb9f6b558951183977f0fa17373b2decabd0c5e69f29dc6e13","roadmap":"MaassForms","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: MaassForms

This file documents the status of the MaassForms roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0 and 1 are done except for a few comparisons: Maass forms and their spaces are defined, and the cusps and the Petersson product are in place. Layer 2 has the Fourier–Whittaker expansion at every cusp, its coefficients, decay and the trivial bound. Still missing there are the positivity of the eigenvalue and the small-argument behaviour of K. Layers 3–8 have not begun.

### Named results

- **The Fourier–Whittaker expansion at every cusp**: away from its constant term, a Maass form at the cusp σ∞ of width w is 2√y Σ a(ν + n) K_μ(2π|ν + n|y/w) e((ν + n)x/w), over the frequencies fixed by the cusp multiplier ([`IsMaassForm.hasSum_fourierCoefficientAt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Fourier/Whittaker.html#TauCeti.MaassForms.IsMaassForm.hasSum_fourierCoefficientAt)).
- **Maass forms above 1/4 are cusp forms**: for λ ≥ 1/4 square-integrability kills the constant term, so S(N, χ, λ) = M(N, χ, λ). For exceptional λ only βy^{1/2−t} can survive ([`maassCuspSpace_eq_maassFormSpace_of_one_quarter_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Fourier/ConstantTerm.html#TauCeti.MaassForms.maassCuspSpace_eq_maassFormSpace_of_one_quarter_le)).
- **The trivial bound**: the coefficients of a Maass cusp form satisfy |a(n)| ≤ C√|n|. It rests on the decay of a cusp form like e^{−2πy/w} at regular cusps and at a slower positive rate at irregular ones, which also puts the form in Lᵖ for every p ([`IsMaassCuspForm.exists_norm_fourierCoefficient_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Fourier/Decay.html#TauCeti.MaassForms.IsMaassCuspForm.exists_norm_fourierCoefficient_le), [`IsMaassCuspForm.memLp`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Fourier/Decay.html#TauCeti.MaassForms.IsMaassCuspForm.memLp)).
- **The decaying solutions of the Bessel equation**: on (0, ∞) every solution of the modified Bessel equation is αK_ν + βI_ν. In the form the modes need, a solution of g″ = (c² + (ν² − 1/4)/y²)g growing slower than e^{cy} is a multiple of √y K_ν(cy) ([`existsUnique_eqOn_mul_positiveAxisBesselK_add_mul_besselI_of_modified_bessel_ode`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/SolutionSpace.html#Complex.existsUnique_eqOn_mul_positiveAxisBesselK_add_mul_besselI_of_modified_bessel_ode), [`exists_eqOn_mul_sqrt_mul_positiveAxisBesselK_of_deriv_deriv_eq_of_isBigO`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/K/SolutionSpace.html#Complex.exists_eqOn_mul_sqrt_mul_positiveAxisBesselK_of_deriv_deriv_eq_of_isBigO)).
- **The Mellin transform of K_ν** (DLMF 10.43.19): ∫₀^∞ K_ν(y) y^{s−1} dy = 2^{s−2} Γ((s+ν)/2) Γ((s−ν)/2). Layer 6 will need it for the gamma factors ([`hasMellin_positiveAxisBesselK`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Bessel/PositiveAxisK.html#Complex.hasMellin_positiveAxisBesselK)).

### Notable definitions and infrastructure

- **The spaces M(N, χ, λ) and S(N, χ, λ)** ([`maassFormSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Basic.html#TauCeti.MaassForms.maassFormSpace), [`maassCuspSpace`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Basic.html#TauCeti.MaassForms.maassCuspSpace)) are the carrier on which Hecke operators, the reflection and newforms will act. They vanish for odd χ and grow under raising the level. The [Bessel order](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/SpectralParameter.html#TauCeti.MaassForms.besselOrder) lets one K-Bessel order cover the exceptional case too.
- **The Fourier coefficient at a cusp** ([`fourierCoefficientAt`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Fourier/Whittaker.html#TauCeti.MaassForms.fourierCoefficientAt)) is defined by the Bessel-free limit √(|ν|/w) e^{2π|ν|y/w} g_ν(y). It is additive, reverses under the reflection and picks up √d under dilation. On S(N, χ, λ) it is injective, which is what Hecke theory and newforms will act on.
- **The Petersson product** ([`petersson`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Petersson.html#TauCeti.MaassForms.petersson)) on Γ₀(N)\ℍ with nebentypus is [the same over every fundamental domain](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Petersson.html#TauCeti.MaassForms.IsAutomorphic.petersson_eq_setIntegral). It is positive definite and invariant under the normalizer.

### Roadmap coverage

**Layer 0 is partial.** Items 0.2–0.4 are done, including the count of cusps. Item 0.1 lacks the comparison with the unitary weight-k convention. Item 0.5 lacks L²(N, χ) with its diamond projections and the Γ₁ comparison. **Layer 1 is partial**: 1.2 is done, and 1.1 lacks only the comparison with the `MaassCuspForm` carrier of AutomorphicFormsOnReductiveGroups §4.5, which the tree does not contain.

**Layer 2 is partial.**
- 2.2–2.4 are done, except that 2.3's level-one comparison with §4.5 also waits on that carrier.
- 2.1 is done except (iv), the small-argument behaviour of K_{ir} for r ≠ 0 and of K₀.
- 2.5, positivity of the eigenvalue, has not begun.

**Layers 3–8 are untouched.**

## The frontier

- **Positivity of the eigenvalue (2.5)**: show that a nonzero Maass form has λ ≥ 0, with λ = 0 only for constants, so that a nonzero cusp form has λ > 0. The route is Green's formula on a truncated fundamental domain. The boundary inputs it needs, the decay of the nonconstant part and the shape of the constant term, are now proved.
- **L²(N, χ) (second half of 0.5)**: the diamond action on L²(Γ₁(N)\ℍ), the χ-isotypic subspaces with their projections, and petersson = D⁻¹·inner. All of Layer 3 starts from this.
- **Small-argument behaviour of K (2.1 (iv))**: show that K_{ir} is bounded on (0, 1] for r ≠ 0, and that K₀(u) = −log(u/2) − γ + o(1). The case Re ν > 0 is done.
- **The weight-k comparison (0.1)**: Δ_k f = y^{−k/2}(Δ^{(u)}_k F + (k²/4 − k/2)F) with F = y^{k/2} f. The unitary operator is not yet defined.
- **The level-one comparison with §4.5 (1.1, 2.3)**: identify S(1, 1, λ) and its coefficients with the `MaassCuspForm` carrier of AutomorphicFormsOnReductiveGroups. The tree index has no such carrier, so this is blocked on that roadmap.
