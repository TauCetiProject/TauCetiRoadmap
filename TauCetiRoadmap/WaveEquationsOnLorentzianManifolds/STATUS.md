<!--tauceti-status:v1 {"roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 local form in coordinates and bicharacteristics; §1.2 Weitzenböck connection; §1.3 adjoints, connection and Hodge d'Alembertians","state":"partial"},{"id":"Layer 2","remaining":"§2.2 continuation and □R(α+2)=R(α), value at zero, unconditional supports; all of §2.3 fundamental solutions and Klein–Gordon","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"bundle-valued T_m[u] on manifolds, divergence identities and commutators (§5.2), energy flux and divergence theorem (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"the algebraic Proca factorization is a self-contained first target","state":"untouched"},{"id":"Layer 11","remaining":"the Penrose map on the (t, r) plane is a self-contained first target","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"d3b140fe8b37e07355a5bff548955a64dbfd3f875830fbb383587f63b8027224","roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: WaveEquationsOnLorentzianManifolds

This file documents the status of the WaveEquationsOnLorentzianManifolds roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, and three have begun. Layer 1 has normally hyperbolic operators on bundles and their characteristic hypersurfaces, but not the Weitzenböck connection. Layer 2 has the Riesz functions on Minkowski space together with their Laplace transform, but not their analytic continuation as distributions. Layer 5 has the energy–momentum tensor at a single point. The other nine layers have not begun.

### Named results

- **Characteristic hypersurfaces are null hypersurfaces.** For a normally hyperbolic operator on a bundle of nonzero rank, a hypersurface through interior points is characteristic exactly when it is null ([`isCharacteristicHypersurface_iff_isNullHypersurface`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/NormallyHyperbolic/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsNormallyHyperbolic.isCharacteristicHypersurface_iff_isNullHypersurface)). It rests on two facts: the symbol at `ξ` is invertible exactly when `g⁻¹(ξ, ξ) ≠ 0`, and the inverse of a Lorentzian form [is Lorentzian](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Dual.html#LinearMap.BilinForm.IsLorentzian.dualForm).
- **The Laplace transform of the Riesz functions.** For `Re α > n − 1` and future timelike `(σ, ξ)`, `∫R(α)e^{−σt+⟨ξ,x⟩} = (σ² − |ξ|²)^{−α/2}` ([`integral_rieszFunction_mul_exp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Laplace.html#TauCeti.Minkowski.integral_rieszFunction_mul_exp)). A Lorentz boost reduces it to the rest frame.
- **Holomorphy of the Riesz pairing.** The map `α ↦ ∫R(α)φ` is holomorphic on the half-plane `Re α > n − 1` where `R(α)` is [locally integrable](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.locallyIntegrable_rieszFunction) ([`analyticOnNhd_integral_rieszFunction_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Holomorphy.html#TauCeti.Minkowski.analyticOnNhd_integral_rieszFunction_mul)).
- **Zeros of the Riesz constant.** `C(α, n)` is entire and vanishes exactly at `α ∈ {0, −2, …}` and `α ∈ {n − 1, n − 3, …}` ([`rieszConst_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.rieszConst_eq_zero_iff)). It follows that at these zeros any entire continuation of the pairing kills test functions supported off the light cone ([`rieszPairing_eq_zero_of_disjoint`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Holomorphy.html#TauCeti.Minkowski.rieszPairing_eq_zero_of_disjoint)).
- **The dominant energy condition.** At a point, the energy–momentum tensor of a real wave is nonnegative on pairs of future causal vectors ([`stressForm_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/StressForm.html#LinearMap.BilinForm.IsLorentzian.stressForm_nonneg)).

### Notable definitions and infrastructure

- **Normally hyperbolic operators** ([`IsNormallyHyperbolic`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/NormallyHyperbolic/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsNormallyHyperbolic)) are stated for operators on sections of a bundle, with principal symbol `−g⁻¹(ξ, ξ) Id`. Lower-order terms do not affect the condition, and multiplying by a nonvanishing `f` turns an operator normally hyperbolic for `g` into one normally hyperbolic for `f⁻¹g`.
- **Characteristic hypersurfaces** ([`IsCharacteristicHypersurface`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DifferentialOperator/Characteristic.html#TauCeti.IsCharacteristicHypersurface)) are codimension-one immersions along which the symbol at the conormal is nowhere invertible. They are defined for operators of any order.
- **The Riesz function** ([`rieszFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.rieszFunction)) is `C(α, n)γ^{(α−n−1)/2}` on the future cone. Its continuation will give the fundamental solutions of the wave and Klein–Gordon operators.

### Roadmap coverage

- **Layer 1 is partial.** Most of §1.1 is proved:
  - the dual form;
  - characteristic covectors;
  - characteristic, null, spacelike and optical-level hypersurfaces;
  - rescaling by `f`;
  - the Minkowski checks.

  Still missing are §1.1's local form in coordinates and its bicharacteristics, §1.2's Weitzenböck connection, and all of §1.3.
- **Layer 2 is partial.** §2.1 is done: local integrability, continuity, holomorphy of the pairing, nonnegativity, Lorentz invariance, the past pairing by time reversal, and the Laplace transform. Of §2.2 there are only:
  - the pointwise recursion;
  - the conditional support statement at zeros of `C(α, n)`;
  - in odd `n ≥ 3`, an entire pairing that vanishes at `2` for test functions supported off the cone.

  There is no general continuation, no identity `□R(α + 2) = R(α)` and no value at zero, and nothing at all of §2.3.
- **Layer 5 is partial.** §5.1's pointwise statements are proved. The tensor of a bundle-valued section and all of §§5.2–5.3 are absent.
- **Layers 3, 4 and 6–12 are untouched.** A search for the Weitzenböck connection, Green operators, the Proca factorization, the Penrose map and Gaussian beams finds nothing.

## The frontier

- **Riesz continuation on Minkowski space.** Two steps remain:
  - prove `∫R(α + 2)□φ = ∫R(α)φ` for `Re α > n − 1`;
  - extend `α ↦ ∫R(α)φ` to an entire function.

  The support statement at zeros of `C(α, n)` then becomes unconditional. The README's `dAlembertian` is not in the index.
- **The value at zero.** Show `R(0) = δ₀`. The Laplace transform is now available, so what remains is the continuation and injectivity of the Laplace transform on distributions supported in the future cone.
- **The Weitzenböck connection.** Prove that a normally hyperbolic operator is `∇*∇ + B` for a unique connection `∇`. The README notes that PseudodifferentialOperators' `∇*∇` is Riemannian, so the Lorentzian trace has to be built here.
- **The rest of §1.1.** Two items remain:
  - the coordinate form `−g^{μν}∂_μ∂_ν + A^μ∂_μ + B`;
  - the bicharacteristic statement, that the null Hamiltonian curves of `½g⁻¹` project to null geodesics.
- **Flat algebra of Layers 10 and 11.** The Proca factorization in an algebra and the Penrose map on the `(t, r)` plane are self-contained.
