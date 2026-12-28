<!--tauceti-status:v1 {"roadmap":"RandomMatrices","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"reassociation of products and repeated extensions, not found stated in Tau Ceti","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Jacobi Gram-ratio law, Mehta-Selberg constant beyond beta = 2, tridiagonal and bidiagonal beta models, HCIZ rank-one formula","state":"partial"},{"id":"Layer 6","remaining":"asymptotic freeness of Wigner matrices jointly with deterministic matrices","state":"partial"},{"id":"Layer 7","remaining":"finitely many spikes through spectral projectors, Ledoit-Peche nonlinear shrinkage limit","state":"partial"},{"id":"Layer 8","remaining":"GOE Pfaffians, GOE bulk and edge limits, F1 and its Painleve II relation (section 8.5)","state":"partial"},{"id":"Layer 9","remaining":"empirical-measure principle under the README's weaker growth condition on V","state":"partial"},{"id":"Layer 10","state":"done"}],"readme_sha":"0df7ee80cda51ff216747f27e586142026be9f16e50fe346f908e3a447816e19","roadmap":"RandomMatrices","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: RandomMatrices

This file documents the status of the RandomMatrices roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All four headline laws are proved: Wigner's semicircle law, the Marchenko–Pastur law, the [circular law](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/CircularLaw/IID.html#ProbabilityTheory.iIndepFun.circular_law_ae) and the GUE Tracy–Widom limit. The last now comes with its Painlevé II formula. Layers 1–4 and 10 are done. Layers 5–8 are each partial with a short, named list left. Layers 0 and 9 are each partial over a single point.

### Named results

- **The Tracy–Widom limit for the GUE**: `N^(2/3)(λ_max − 2)` converges in distribution to the law with distribution function `F₂ = det(I − K_Ai)`, and the soft-edge joint count laws converge to those of the Airy kernel ([`tendstoInDistribution_mul_iSup_eigenvalues_gaussianEnsemble_sub_tracyWidomTwoMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/LargestEigenvalue/TracyWidom.html#TauCeti.Probability.tendstoInDistribution_mul_iSup_eigenvalues_gaussianEnsemble_sub_tracyWidomTwoMeasure)).
- **The Tracy–Widom formula**: `F₂(s) = exp(−∫ₛ^∞ (x − s) q(x)² dx)`, where `q` is the unique solution of `q'' = sq + 2q³` with `q ~ Ai` at `+∞` ([`tracyWidomTwo_eq_exp`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/TracyWidom.html#TauCeti.tracyWidomTwo_eq_exp), with uniqueness in [`existsUnique_painleveII_isEquivalent_airyAi`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/HastingsMcLeod/Uniqueness.html#TauCeti.existsUnique_painleveII_isEquivalent_airyAi)).
- **The Harish-Chandra–Itzykson–Zuber formula**: for Hermitian `A` and `B` with simple spectra and `t ≠ 0`, the unitary orbital integral `∫ exp(t tr(AUBU*)) dU` is `(∏_{k<n} k!) det[exp(t aᵢbⱼ)] / (t^{n(n−1)/2} Δ(a)Δ(b))`, and it extends continuously to repeated eigenvalues and to `t = 0` ([`IsHermitian.integral_exp_mul_trace_eq_div`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/CircularUnitary/OrbitalIntegral/HarishChandraItzyksonZuber.html#Matrix.IsHermitian.integral_exp_mul_trace_eq_div)).
- **The deformed Wigner law**: if `Dₙ` has limiting spectral law `ν` and `Hₙ` is GOE or GUE, the spectral law of `Dₙ + √t Hₙ` tends almost surely to `ν ⊞ SC_t` ([`ae_tendsto_spectralMeasure_add_smul_gaussianEnsemble_freeConv`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrices/GaussianEnsemble/Deformed/SpectralLimit.html#TauCeti.Probability.ae_tendsto_spectralMeasure_add_smul_gaussianEnsemble_freeConv)).
- **Sample covariances with a general population covariance**: for i.i.d. entries of finite variance and `p/n → y > 0`, the spectral law of `T^{1/2}XX*T^{1/2}/n` tends almost surely to the generalized Marchenko–Pastur law, which equals `MP_y ⊠ ν` when `ν` is compactly supported ([`ae_tendsto_spectralMeasure_sqrt_mul_sampleCovariance_mul_sqrt`](https://taucetiproject.org/docs/TauCeti/Probability/RandomMatrix/SampleCovariance/PopulationCovariance/LimitingLaw.html#TauCeti.Probability.ae_tendsto_spectralMeasure_sqrt_mul_sampleCovariance_mul_sqrt)).

### Notable definitions and infrastructure

- **Joint count laws** ([`IsJointCountLaw`](https://taucetiproject.org/docs/TauCeti/Probability/Determinantal/JointCountLaw.html#TauCeti.IsJointCountLaw)) are Soshnikov's laws on `ℕᵐ`, determined by Fredholm determinants. Both the sine-kernel and Airy-kernel limits are stated through them.
- **The Hastings–McLeod function** ([`hastingsMcLeod`](https://taucetiproject.org/docs/TauCeti/Analysis/SpecialFunctions/Airy/HastingsMcLeod/Basic.html#TauCeti.hastingsMcLeod)) is defined operator-theoretically as `((1 − K_s)⁻¹ Ai)(s)`. It is smooth on the whole line, ready to serve as the Painlevé input for `F₁`.
- **The generalized Marchenko–Pastur law** ([`generalizedMarchenkoPastur`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/MarchenkoPastur/Generalized.html#TauCeti.Probability.generalizedMarchenkoPastur)) is characterised by Silverstein's equation, depends continuously on `(ν, y)` and has an explicit atom at zero. A trace deterministic equivalent against bounded test matrices comes with it, the input nonlinear shrinkage needs.

### Roadmap coverage

Layers 1, 2, 3, 4 and 10 are done. The rest stand as follows:

- **Layer 0** has the product extensions and the §0.1 checks. No Tau Ceti statement of reassociation or of repeated extension was found.
- **Layer 5** has Weyl integration, the CUE law, the complex Ginibre density, the Laguerre ensemble, the Gaussian Gram law and now HCIZ. Still missing: the Jacobi law as a Gram-ratio pushforward (only the Jacobi unitary kernel ensemble exists), the Mehta–Selberg constant beyond `β = 2` (matched only for one or two particles), the tridiagonal and bidiagonal beta models, and HCIZ's separate rank-one formula.
- **Layer 6** is done except for asymptotic freeness of Wigner matrices jointly with deterministic matrices.
- **Layer 7** now has the deformed Wigner and population-covariance laws of §§7.1–7.2, with their deterministic equivalents, plus the oracle identity, the GOE/GUE spike theorem and the single-spike Wishart theorem. Still missing: several spikes and the nonlinear-shrinkage limit.
- **Layer 8** is done for §§8.1–8.4 and §8.6. In §8.5, the Hastings–McLeod solution and the `F₂` formula are proved. The GOE side is untouched: Pfaffians, the GOE bulk and edge limits, `F₁` and its Painlevé relation.
- **Layer 9** is done except that §§9.1–9.4 assume a confinement condition stronger than the README's growth condition.

## The frontier

- **GOE Pfaffians and `F₁` (§8.5).** Now that Hastings–McLeod exists, the relation `F₁² = F₂ exp(−∫ₛ^∞ q)` needs only the GOE side. The only Pfaffian results found are skew normal-form lemmas: no Fredholm Pfaffians, de Bruijn integration or skew-orthogonal Hermite kernels.
- **Nonlinear shrinkage (§7.4).** The population-covariance law and its trace deterministic equivalent are in place. What remains is the Ledoit–Péché limit of the weighted distribution function `p⁻¹ ∑_{λᵢ ≤ x} uᵢ*Tuᵢ`, via Stieltjes inversion.
- **Several spikes (§7.3).** The Wishart upper-spike theorem holds for one spike. Finitely many distinct supercritical spikes through spectral projectors remain.
- **Wigner freeness with deterministic matrices (§6.5).** Independent Wigner matrices are asymptotically free, but not yet jointly with a deterministic family.
- **Exact integration (§§5.3–5.4).** Remaining are the Dumitriu–Edelman tridiagonal and bidiagonal models, the Jacobi Gram-ratio law, the general-`β` Mehta–Selberg constant and HCIZ's rank-one formula.
