<!--tauceti-status:v1 {"roadmap":"MaassForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"L²(N, χ) with diamond projections and the Γ₁ comparison; the weight-k Laplacian comparison; the cusp-orbit count","state":"partial"},{"id":"Layer 1","remaining":"IsMaassForm, IsMaassCuspForm and their submodules; the spectral parameter","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"36d3981397fa08c5c7e34f5214922ec586428d5165122f382c98d33d7726c0b6","roadmap":"MaassForms","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: MaassForms

This file documents the status of the MaassForms roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the foundations, is mostly done. Automorphy with nebentypus, the cusp theory of Γ₀(N) with a character, the Petersson product and the energy identity for the Laplacian are all proved. The Hilbert space L²(N, χ) and two smaller items are still missing. Nothing from Layers 1–8 has landed: Maass forms are not yet defined, and there is no Fourier expansion, spectral theory, Hecke theory or L-function.

### Named results

- **The area of Γ₀(N)\ℍ**: the quotient has area [SL(2, ℤ) : Γ₀(N)]·π/3, which equals (π/3)·N·∏_{p ∣ N}(1 + 1/p) ([`quotientVolume_Gamma0_univ`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#CongruenceSubgroup.quotientVolume_Gamma0_univ), [`quotientVolume_Gamma0_univ_eq_mul_prod`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/QuotientMeasure.html#CongruenceSubgroup.quotientVolume_Gamma0_univ_eq_mul_prod)).
- **Independence of the Petersson product from the fundamental domain**: for automorphic f and g with the same nebentypus, ∫ f·ḡ dμ is the same over every measurable fundamental domain of the effective group ([`IsAutomorphic.petersson_eq_setIntegral`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Petersson.html#TauCeti.MaassForms.IsAutomorphic.petersson_eq_setIntegral)).
- **Cuspidality through the regular cusps**: the vanishing of every full-level cusp integral is equivalent to the vanishing of the constant term at every regular cusp. Irregular cusps contribute nothing, because their multiplier is a nontrivial root of unity ([`isCuspidal_iff_constantTerm_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/CuspIntegral.html#TauCeti.MaassForms.isCuspidal_iff_constantTerm_eq_zero)).
- **The parity lemma**: for an odd nebentypus, the only weight-zero automorphic function is 0 ([`IsAutomorphic.eq_zero_of_odd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Automorphic.html#TauCeti.MaassForms.IsAutomorphic.eq_zero_of_odd)).
- **The energy identity for the hyperbolic Laplacian**: for compactly supported functions, ∫ (Δf)·ḡ dμ is the Euclidean Dirichlet pairing of their gradients. This is the bridge to the Friedrichs form, and it also gives the symmetry of Δ ([`integral_hyperbolicLaplacian_mul_conj`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/UpperHalfPlane/Laplacian/Energy.html#TauCeti.UpperHalfPlane.integral_hyperbolicLaplacian_mul_conj)).

### Notable definitions and infrastructure

- **The effective group PΓ₀(N)** ([`gamma0PSL`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/ModularForms/CongruenceSubgroups/DirichletDomain.html#TauCeti.CongruenceSubgroup.gamma0PSL)) is the image of Γ₀(N) in PSL(2, ℝ). Fundamental domains only make sense for this group, because −I acts trivially. Its Dirichlet domain centred at 2i is proved to be a fundamental domain, and square-integrability and the [Petersson product](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/Petersson.html#TauCeti.MaassForms.petersson) are both built on it.
- **The cusp multiplier** ([`cuspMultiplier`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Cusp/Multiplier.html#TauCeti.cuspMultiplier)) is χ(1 + wac) at the cusp a/c of width w. Together with [regularity](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CongruenceSubgroups/Cusp/Multiplier.html#TauCeti.IsRegularCusp), it is the data every all-cusp Fourier expansion of Layer 2 will need.
- **The cuspidality predicate** ([`IsCuspidal`](https://taucetiproject.org/docs/TauCeti/NumberTheory/MaassForms/CuspIntegral.html#TauCeti.MaassForms.IsCuspidal)) needs no bookkeeping of cusp widths. It is the cusp condition that the Layer 1 carrier will use.

### Roadmap coverage

Layer 0 is partial:

- **0.2 and 0.3 are done.** This covers the reflection and the energy identity, and automorphy with its parity lemma and its stability under Δ, the reflection, the Fricke involution and dilation.
- **0.4 is done except the cusp-orbit count** Σ_{d ∣ N} φ(gcd(d, N/d)).
- **0.1 has the smoothness predicate but not the weight-k comparison** for the Laplacian.
- **0.5 has square-integrability, the Petersson product with sesquilinearity, positivity and normalizer invariance, and the covolume.** Its second half is missing: diamond operators on L²(Γ₁(N)\ℍ), the χ-isotypic Hilbert space L²(N, χ) with its projections and orthogonal decomposition, and the comparison with the Γ₁ inner product.

Layers 1–8 are untouched. Layer 4.3 will use some basic properties of the reflection: it is an involution, it preserves automorphy and it commutes with Δ. These are already proved as part of Layer 0, but none of the Hecke, Atkin–Lehner or newform theory exists.

## The frontier

- **Maass forms and Maass cusp forms (1.1)**: define `IsMaassForm` and `IsMaassCuspForm` with their submodules, and prove that odd characters give zero and that the forms embed under level raising. Smoothness, automorphy, square-integrability and cuspidality are all in place, so this is mainly assembly. The comparison with AutomorphicFormsOnReductiveGroups §4.5 depends on that roadmap's carrier.
- **The spectral parameter (1.2)**: define the real and exceptional parameters and `besselOrder`, prove the identities λ = 1/4 ± r², and set up the LMFDB `spectral_parameter` dictionary. This is elementary and independent of the rest.
- **L²(N, χ) (second half of 0.5)**: the diamond action, the χ-isotypic closed subspace, the projection formula, the orthogonal sum over characters, and the identity relating the Petersson product to the Γ₁ inner product divided by D. This consumes the quotient-measure results of CongruenceSpectralGap §0.1 for Γ₁(N).
- **Layer 0 leftovers**: the weight-k comparison for the Laplacian, Δ_k f = y^{-k/2}(Δ^{(u)}_k F + (k²/4 − k/2)F), and the count of the cusps of Γ₀(N).
- **The Fourier–Whittaker expansion (Layer 2)**: the K-Bessel supplements, the mode equation, and the expansion at every cusp. This is the first substantial analytic milestone, and Layers 3–6 depend on it.
