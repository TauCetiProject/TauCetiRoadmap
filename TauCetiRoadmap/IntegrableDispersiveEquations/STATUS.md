<!--tauceti-status:v1 {"roadmap":"IntegrableDispersiveEquations","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"isospectrality of −∂ₓ² + u(t) along Schwartz KdV solutions (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","remaining":"everything in §§9.1–9.4; only the pointwise focusing-NLS equation for the sech soliton exists","state":"untouched"}],"readme_sha":"a6215b3de6b5a56c53aee16337eb7fc0816bcaa4695617d6845398f2340f3b75","roadmap":"IntegrableDispersiveEquations","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: IntegrableDispersiveEquations

This file documents the status of the IntegrableDispersiveEquations roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for isospectrality. The Lax pair of KdV and the zero-curvature form of the NLS and mKdV systems are proved, together with the README's checks for both. None of the scattering theory, inverse scattering or conservation laws of Layers 2 to 9 exists yet. The only piece toward them is a pointwise computation that the sech soliton solves focusing NLS.

### Named results

- **The Lax pair commutator of KdV** — for `u ∈ C³` and `φ ∈ C⁵`, `[B_u, L_u]φ = (6uu_x − u_xxx)φ` at every point, so the commutator is a multiplication operator ([`laxB_laxL_sub_laxL_laxB`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxB_laxL_sub_laxL_laxB)). From it, `u` solves KdV exactly when `∂ₜL_u = [B_u, L_u]` ([`forall_hasDerivAt_laxL_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.forall_hasDerivAt_laxL_iff)).
- **The zero-curvature form of NLS** — for the Zakharov–Shabat matrix `U` and the NLS time part `V`, the curvature `Uₜ − Vₓ + [U, V]` vanishes for all `ζ` exactly when `(q, r)` solves the NLS system. Under `r = σq̄` this is the cubic Schrödinger equation `iqₜ + qₓₓ = 2σ|q|²q` ([`laxPairCurvature_nlsMatrix_conj_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ZakharovShabat/ZeroCurvature.html#TauCeti.ZakharovShabat.laxPairCurvature_nlsMatrix_conj_eq_zero_iff)).
- **The zero-curvature form of mKdV and KdV** — the mKdV choice of `V` gives zero curvature exactly for the mKdV system. The reduction `r = σq` gives mKdV, and `r = −1` gives KdV for `u = −q` ([`laxPairCurvature_mkdvMatrix_neg_one_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ZakharovShabat/ZeroCurvature.html#TauCeti.ZakharovShabat.laxPairCurvature_mkdvMatrix_neg_one_eq_zero_iff)).
- **The sech soliton of focusing NLS** — `q = 2η sech(2η(x − x₀ + 4ξt))e^{i(−2ξx + 4(η² − ξ²)t + φ₀)}` solves `iqₜ + qₓₓ = −2|q|²q` at every point ([`focusing_of_sechSoliton`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Soliton.html#TauCeti.NLS.focusing_of_sechSoliton)). So its Lax pair has zero curvature for `r = −q̄` ([`laxPairCurvature_nlsMatrix_sech_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ZakharovShabat/ZeroCurvature.html#TauCeti.ZakharovShabat.laxPairCurvature_nlsMatrix_sech_eq_zero)).
- **Skew-symmetry of `B_u`** — `∫(B_uφ)ψ = −∫φ(B_uψ)` on Schwartz functions, for bounded differentiable `u` with bounded derivative ([`integral_laxB_mul_eq_neg_integral_mul_laxB`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.integral_laxB_mul_eq_neg_integral_mul_laxB)). The isospectrality argument of §1.3 needs this together with the commutator.

### Notable definitions and infrastructure

- **The curvature of a Lax pair** [`laxPairCurvature`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ZakharovShabat/ZeroCurvature.html#TauCeti.laxPairCurvature) and the **Zakharov–Shabat matrix** [`ZakharovShabat.matrix`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/ZakharovShabat/ZeroCurvature.html#TauCeti.ZakharovShabat.matrix) `[[−iζ, q], [r, iζ]]`. The matrix is the spectral problem that Layer 8's Jost solutions will be built on.
- **Travelling-wave derivatives** such as [`focusing_of_travelingWave`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Schrodinger/Semilinear/Soliton.html#TauCeti.NLS.focusing_of_travelingWave) reduce the focusing equation for `p(x − x₀ + 4ξt)e^{iθ}` to the profile ODE `p″ = 4η²p − 2p³`. This is the computation behind §9.3.
- The Lax operators [`laxL`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxL) and [`laxB`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/KdV/LaxPair.html#TauCeti.KdV.laxB) act pointwise on functions `ℝ → ℂ`. Tau Ceti's [`wronskian_eq_of_hasDerivAt`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Wronskian.html#TauCeti.wronskian_eq_of_hasDerivAt) supplies the constant Wronskian that §1.3 uses to show bound states are simple.

### Roadmap coverage

Layer 1 is partial: §1.1 and §1.2 are done with their checks, and §1.3, isospectrality of `−∂ₓ² + u(t)` along Schwartz KdV solutions, is missing. Searches of the tree found no `IsL2Eigenvalue`, no Schwartz KdV or NLS solutions and no min–max values for the operator on the line. Layers 2 to 9 are untouched. The tree has no Jost solutions for `−f″ + qf = k²f`, no scattering coefficients, bound states, Marchenko equation, N-solitons or KdV conservation laws, and no Zakharov–Shabat Jost solutions or scattering data. For §9.3, only the pointwise equation for the sech soliton is proved. Its Schwartz-solution statement, its scattering data and its mass `4η` are not.

## The frontier

- **Isospectrality (§1.3)** — show that the min–max values of `−∂ₓ² + u(t)` do not depend on `t` along a Schwartz KdV solution. The commutator and skew-symmetry results it needs are in place. It also needs the self-adjoint operator and min–max principle of SchrodingerOperatorsAndSpectralTypes and the Schwartz solutions of FourierRestrictionSpacesAndKdV, which the tree does not yet appear to have.
- **Solutions for integrable potentials (§2.1)** — existence, uniqueness and holomorphy in `k` for `−f″ + qf = k²f` with locally integrable `q`, and the constant Wronskian. This draws on the linear-system results of DiracScatteringAndNonlinearFourierTransform, whose Dirac scattering functions are present in the tree.
- **The Jost solutions (§2.2)** — the half-line Volterra equation for `m₊`, with its weighted bound carrying the factor `1 + max(−x, 0)`, and the Pöschl–Teller check `q = −2 sech²x`. The bounds have to be uniform in `k ∈ ℂ̄₊`.
- **Zakharov–Shabat Jost solutions (§8.1)** — the Volterra equations for `M` and `N` with integrable `q, r`. The matrix `U` they use now exists.
- **The sech soliton as a Schwartz solution (§9.3)** — upgrade the pointwise solution to continuity into `𝓢(ℝ)` and prove `∫|q|² = 4η`. Neither needs scattering theory. The data statements of §9.3 need Layer 8.
