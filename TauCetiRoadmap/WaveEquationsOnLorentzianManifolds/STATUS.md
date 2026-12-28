<!--tauceti-status:v1 {"roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 local form in coordinates and bicharacteristics; §1.2 Weitzenböck connection; §1.3 adjoints, connection and Hodge d'Alembertians","state":"partial"},{"id":"Layer 2","remaining":"§2.2 entire continuation, identities for all α, R(0)=δ₀, unconditional supports, past-cone recursion; all of §2.3","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"bundle-valued T_m[u] on manifolds, divergence identities and commutators (§5.2), energy flux and divergence theorem (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"the algebraic Proca factorization is a self-contained first target","state":"untouched"},{"id":"Layer 11","remaining":"the Penrose map on the (t, r) plane is a self-contained first target","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"7b7867eb5845abc6d713cf1abbcbc25679df80774005e269a59ba44d708c0903","roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: WaveEquationsOnLorentzianManifolds

This file documents the status of the WaveEquationsOnLorentzianManifolds roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and three have begun. Layer 1 has normally hyperbolic operators on bundles and their characteristic hypersurfaces, but not the Weitzenböck connection. Layer 2 has the Riesz functions on Minkowski space with their Laplace transform and the weak recursion `□R(α + 2) = R(α)`, but not yet their analytic continuation as distributions. Layer 5 has the energy–momentum tensor at a single point. The other nine layers have not begun.

### Named results

- **Characteristic hypersurfaces are null hypersurfaces.** For a normally hyperbolic operator on a bundle of nonzero rank, a hypersurface through interior points is characteristic exactly when it is null ([`isCharacteristicHypersurface_iff_isNullHypersurface`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/NormallyHyperbolic/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsNormallyHyperbolic.isCharacteristicHypersurface_iff_isNullHypersurface)). The proof uses the fact that the inverse of a Lorentzian form [is Lorentzian](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Dual.html#LinearMap.BilinForm.IsLorentzian.dualForm).
- **The Riesz recursion.** For `Re α > n − 1` and a compactly supported `C²` function `φ`, `∫R(α + 2)□φ = ∫R(α)φ` ([`integral_rieszFunction_add_two_mul_waveOp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Recursion.html#TauCeti.Minkowski.integral_rieszFunction_add_two_mul_waveOp)). This is the identity from which Riesz's continuation `R(α)[φ] = R(α + 2k)[□^kφ]` is defined.
- **The Laplace transform of the Riesz functions.** For `Re α > n − 1` and future timelike `(σ, ξ)`, `∫R(α)e^{−σt+⟨ξ,x⟩} = (σ² − |ξ|²)^{−α/2}` ([`integral_rieszFunction_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Laplace.html#TauCeti.Minkowski.integral_rieszFunction_mul_exp)).
- **Zeros of the Riesz constant.** `C(α, n)` is entire and vanishes exactly at `α ∈ {0, −2, …}` and `α ∈ {n − 1, n − 3, …}` ([`rieszConst_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.rieszConst_eq_zero_iff)). So at these zeros any entire continuation of the pairing [kills test functions supported off the light cone](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Holomorphy.html#TauCeti.Minkowski.rieszPairing_eq_zero_of_disjoint).
- **The dominant energy condition.** At a point, the energy–momentum tensor of a real wave is nonnegative on pairs of future causal vectors ([`stressForm_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/StressForm.html#LinearMap.BilinForm.IsLorentzian.stressForm_nonneg)).

### Notable definitions and infrastructure

- **Normally hyperbolic operators** ([`IsNormallyHyperbolic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/NormallyHyperbolic/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsNormallyHyperbolic)) are defined for operators on sections of a bundle, with principal symbol `−g⁻¹(ξ, ξ) Id`. These are the objects every later layer works with.
- **The Riesz function** ([`rieszFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.rieszFunction)) is `C(α, n)γ^{(α−n−1)/2}` on the future cone. Its continuation will give the fundamental solutions of the wave and Klein–Gordon operators.
- **The wave operator** ([`waveOp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Operator.html#TauCeti.waveOp)) is `∂ₜ² − Δ` on functions on `ℝ × E`. It plays the role of the README's `dAlembertian`. It preserves `C^k` regularity and compact support, so `□^kφ` stays a test function, which is what the continuation needs.

### Roadmap coverage

- **Layer 1 is partial.** Most of §1.1 is proved: the dual form, characteristic covectors, characteristic, null, spacelike and optical-level hypersurfaces, rescaling, and the Minkowski checks. Still missing are §1.1's local form in coordinates and its bicharacteristics, §1.2's Weitzenböck connection, and all of §1.3.
- **Layer 2 is partial.** §2.1 is done, including [holomorphy of the pairing](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Holomorphy.html#TauCeti.Minkowski.analyticOnNhd_integral_rieszFunction_mul). From §2.2, the "recursion for functions" bullet is proved for the future function `R_+`: the weak identity on `Re α > n − 1`, `γR(α) = α(α − n + 1)R(α + 2)`, and the derivative identity in the cone. The past versions are not stated. There is no entire continuation, no distributional identity for all `α`, no value at zero and no unconditional support statement, and §2.3 has not begun.
- **Layer 5 is partial.** §5.1's pointwise statements are proved. The tensor of a bundle-valued section and all of §§5.2–5.3 are absent.
- **Layers 3, 4 and 6–12 are untouched.** Searches for the Weitzenböck connection, Hadamard coefficients, Green operators on spacetimes, the Proca factorization, the Penrose map and Gaussian beams find nothing.

## The frontier

- **Riesz continuation on Minkowski space.** Define `R(α)[φ] = R(α + 2k)[□^kφ]` and show it is the unique entire extension of `α ↦ ∫R(α)φ`. The recursion and the regularity of `□` on test functions are in place. The identities for all `α` and the unconditional support statements follow from it.
- **The value at zero.** Show `R(0) = δ₀`. This needs the continuation, plus injectivity of the Laplace transform on distributions supported in the future cone.
- **The Weitzenböck connection.** Show that a normally hyperbolic operator is `∇*∇ + B` for a unique connection `∇`. The README notes that PseudodifferentialOperators' `∇*∇` is Riemannian, so the Lorentzian trace has to be built here.
- **The rest of §1.1.** Two items remain: the coordinate form `−g^{μν}∂_μ∂_ν + A^μ∂_μ + B`, and the statement that null bicharacteristics project to null geodesics.
- **Flat algebra of Layers 10 and 11.** The Proca factorization in an algebra and the Penrose map on the `(t, r)` plane are self-contained first targets.
