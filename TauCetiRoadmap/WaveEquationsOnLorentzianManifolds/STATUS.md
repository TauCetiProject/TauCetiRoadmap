<!--tauceti-status:v1 {"roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the pointwise isLorentzian_dualForm; the manifold statements need differential operators on bundles","state":"untouched"},{"id":"Layer 2","remaining":"Laplace transform, Lorentz invariance, analytic continuation, value at zero, supports, fundamental solutions, Klein–Gordon series","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"bundle-valued T_m[u] on manifolds, divergence identities and commutators (§5.2), energy flux and divergence theorem (§5.3)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"the algebraic Proca factorization is a self-contained first target","state":"untouched"},{"id":"Layer 11","remaining":"the Penrose map on the (t, r) plane is a self-contained first target","state":"untouched"},{"id":"Layer 12","state":"untouched"}],"readme_sha":"d3b140fe8b37e07355a5bff548955a64dbfd3f875830fbb383587f63b8027224","roadmap":"WaveEquationsOnLorentzianManifolds","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: WaveEquationsOnLorentzianManifolds

This file documents the status of the WaveEquationsOnLorentzianManifolds roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Two layers have begun, both at the pointwise level the pin allows. Layer 2 has the Riesz functions on Minkowski space, but not yet their analytic continuation as distributions. Layer 5 has the energy–momentum tensor and the dominant energy condition at a single point. The other ten layers, and every statement about operators on manifolds, have not begun.

### Named results

- **The dominant energy condition** — for a Lorentzian form, the energy–momentum tensor `T(X, Y) = b(w, X)b(w, Y) − ½b(X, Y)(b(w, w) + s²)` of a real wave at a point is nonnegative on pairs of future causal vectors ([`stressForm_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/StressForm.html#LinearMap.BilinForm.IsLorentzian.stressForm_nonneg)).
- **Energy density in a timelike direction** — for unit timelike `X`, `T(X, X) = ½(h_X(w, w) + s²)` with `h_X = b + 2X^♭ ⊗ X^♭` ([`stressForm_self_of_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/StressForm.html#LinearMap.BilinForm.stressForm_self_of_eq_neg_one)). Since `h_X` is positive definite ([`posDef_add_two_smul_linMulLin`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.IsLorentzian.posDef_add_two_smul_linMulLin)), the density vanishes only when the gradient and the mass term do ([`stressForm_self_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/StressForm.html#LinearMap.BilinForm.IsLorentzian.stressForm_self_eq_zero_iff)).
- **Local integrability of the Riesz functions** — on `ℝ × E`, the future Riesz function is locally integrable for `Re α > n − 1` ([`locallyIntegrable_rieszFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.locallyIntegrable_rieszFunction)) and continuous for `Re α > n + 1`.
- **The Riesz recursion, pointwise** — `γR(α) = α(α − n + 1)R(α + 2)` holds for every `α ∈ ℂ`, where `γ = t² − |x|²` ([`mul_rieszFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.mul_rieszFunction)).
- **Zeros of the Riesz constant** — `C(α, n)` is entire, and it vanishes exactly at `α ∈ {0, −2, …}` and `α ∈ {n − 1, n − 3, …}` ([`rieszConst_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.rieszConst_eq_zero_iff)). These zeros will decide the supports of the continued family.

### Notable definitions and infrastructure

- **The Riesz function** ([`rieszFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Riesz/Basic.html#TauCeti.Minkowski.rieszFunction)) is `C(α, n)γ^{(α−n−1)/2}` on the open future cone and zero elsewhere. It is the object whose analytic continuation gives the fundamental solutions of the wave and Klein–Gordon operators in every dimension.
- **The pointwise energy–momentum tensor** ([`stressForm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/StressForm.html#LinearMap.BilinForm.stressForm)) is the algebra that §5.1 needs before any manifold version. On Minkowski space it already recovers the Klein–Gordon energy density.

### Roadmap coverage

- **Layer 2 is partial.** It has §2.1's definitions, local integrability, continuity and nonnegativity. It does not have the Laplace transform or Lorentz invariance. Nothing of §§2.2–2.3 is there apart from the pointwise recursion: no continuation, no value at zero, no supports, no fundamental solutions and no Klein–Gordon series.
- **Layer 5 is partial.** §5.1's pointwise statements and the Minkowski comparison are proved for a real scalar wave. The tensor of a bundle-valued section, and all of §§5.2–5.3, are absent.
- **Layer 1 is untouched.** Its one pointwise target, that the dual form of a Lorentzian form is Lorentzian, is not in the tree index.
- **Layers 3, 4 and 6–12 are untouched.** This includes the flat-algebra targets of §10.3 (the Proca factorization) and §11.2 (the Penrose map). Layers 1, 3, 4 and 6–9 are stated on manifolds, where the README notes the pin has no differential operators.

## The frontier

- **Riesz continuation on Minkowski space.** Prove `∫R(α + 2)□φ = ∫R(α)φ` for `Re α > n − 1`, then the entire extension of `α ↦ ∫R(α)φ` (`exists_entire_rieszPairing`). The wave operator needs a carrier. The README's `dAlembertian` is not in the index, but Tau Ceti's flat [`waveOp`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Wave/Operator.html#TauCeti.waveOp) is `∂ₜ²u − Δu` on `ℝ × E` and may serve.
- **The Laplace transform of `R(α)`.** Prove `∫R(α)e^{−σt+⟨ξ,x⟩} = (σ² − |ξ|²)^{−α/2}` by polar coordinates and Legendre duplication. This also gives the value at zero and the uniqueness arguments of §2.3.
- **Low-dimensional fundamental solutions.** For `n ≤ 2`, prove `∫R(2)□φ = φ(0)` and identify `R(2)(t) * g` with `TauCeti.waveSolution 0 g t`. After that come the Klein–Gordon series and `integral_kleinGordonRiesz_mul`.
- **The dual form is Lorentzian.** Prove `isLorentzian_dualForm`, the only pointwise item of Layer 1. It is pure linear algebra on top of `LinearMap.BilinForm.dualForm`.
- **Flat algebra of Layers 10 and 11.** Prove the Proca factorization `(δd + m²)(1 + m^{−2}dδ) = □_H + m²` in an algebra, and the Penrose map's pullback, conformal factor and bijectivity onto `{|T| + |R| < π}`. Both are self-contained and need nothing from the manifold layers.
