<!--tauceti-status:v1 {"roadmap":"LorentzianGeometry","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the splitting V = ℝv ⊕ v^⊥ stated as an IsCompl result","state":"partial"},{"id":"Layer 2","remaining":"curvature checks of the §2.2 models and Milne geodesic incompleteness; the acoustical form as a C^k LorentzianMetric on {c \u003e 0} (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"time-orientation double cover (§3.1); Lorentzian length, arc-length normalization, inextendibility (§3.2); I± and J± (§3.3); conformal transport (§3.4)","state":"partial"},{"id":"Layer 4","remaining":"spacelike hypersurfaces and constraints (§4.1), corner-compatible foliations (§4.2), null generators (§4.3), null expansion and trapped surfaces (§4.4)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"1541275c907efc7d449e3969f4f6c5e3fd324503aa29788d3c830033334743f6","roadmap":"LorentzianGeometry","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: LorentzianGeometry

This file documents the status of the LorentzianGeometry roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Lorentzian linear algebra is complete except for one small statement. The model spacetimes, time orientations and the classes of causal curves are in place. Lorentzian length, the causal relations I± and J± and conformal transport are not. Layer 4 has its null hypersurface theory, and Layers 5–8 have not begun.

### Named results

- **The reverse triangle inequality**: for causal vectors in the closure of one time cone, |v + w| ≥ |v| + |w|, with equality for timelike vectors exactly when they are proportional ([`sqrt_add_sqrt_le_sqrt_neg_apply_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.IsLorentzian.sqrt_add_sqrt_le_sqrt_neg_apply_add)).
- **Exactly two time orientations**: a connected time-orientable manifold has exactly the orientations τ and −τ ([`TimeOrientation.card_eq_two`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation.card_eq_two)). On a preconnected manifold, an orientation is fixed by its restriction to any nonempty open set ([`restrict_injective`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Pullback.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation.restrict_injective)).
- **Rademacher's theorem for curves**: a locally Lipschitz curve in a finite-dimensional manifold is differentiable almost everywhere. This is what gives Lipschitz causal curves a velocity ([`ae_mdifferentiableWithinAt`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/LipschitzCurve.html#TauCeti.Manifold.IsLocallyLipschitzCurveOn.ae_mdifferentiableWithinAt)).
- **The screen form of a null hypersurface**: in signature (p, q), the form induced on a null hypersurface has a radical. Modulo that radical it has signature (p − 1, q − 1), so it is positive definite in Lorentzian signature ([`sigPos_sigNeg_lift_radical`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Null/Hypersurface.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsNullHypersurface.sigPos_sigNeg_lift_radical)).
- **The Milne region inside Minkowski space**: (t, x) ↦ (t cosh x, t sinh x) is an isometric immersion whose image is the future of the origin, |X| < T ([`range_milneToMinkowski`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Milne.html#TauCeti.Manifold.range_milneToMinkowski)). The region is therefore [extendible](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Milne.html#TauCeti.Manifold.not_isInextendible_milneMetric).

### Notable definitions and infrastructure

- [`IsFutureCausalCurve`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Curve/Lipschitz/Basic.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation.IsFutureCausalCurve) and the timelike Lipschitz class sit alongside the piecewise-C¹ [`IsFutureTimelikeCurve`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Curve/Piecewise.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation.IsFutureTimelikeCurve) and its causal counterpart. Each class is closed under restriction and concatenation, and each is invariant under its admissible reparametrizations. The two endpoint sets I± and J± will be defined from these classes.
- The [Lorentzian warped product](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/WarpedProd.html#TauCeti.Manifold.LorentzianMetric.warpedProdTangentSpace) of a Lorentzian base with a Riemannian fibre lifts time orientations from the base. Robertson–Walker, static, [de Sitter](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/DeSitter.html#TauCeti.Manifold.deSitterMetric), anti-de Sitter and [Schwarzschild exterior](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Model/Schwarzschild.html#TauCeti.Manifold.schwarzschildExteriorMetric) spacetimes are all built from it, each with its signature and the orientation [∂ₜ].
- The [metric gradient](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Gradient.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.gradient) underlies [optical functions](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Null/OpticalFunction.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsOpticalFunctionOn) and [double null foliations](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Null/DoubleFoliation.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.IsDoubleNullFoliationOn). Their null normals −grad u are what §4.3's null generators will flow along.

### Roadmap coverage

- **Layer 1 is done except for one item:** the splitting V = ℝv ⊕ v^⊥ is not stated as an `IsCompl`. [Positive definiteness on v^⊥](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Orthogonal.html#LinearMap.BilinForm.IsLorentzian.posDef_restrict_orthogonal_span_singleton) is proved.
- **Layer 2 is partial.**
  - §2.1 is done.
  - §2.2 has all five models and the Milne region, as metrics with signatures and time orientations. De Sitter space is also shown to be isometrically embedded in Minkowski space. None of the curvature checks is formalised, and neither is the Milne region's geodesic incompleteness.
  - §2.3 has the pointwise algebra and regularity of the acoustical form. It is not yet a `LorentzianMetric` on {c > 0}.
- **Layer 3 is partial.**
  - §3.1 is done except for the time-orientation double cover. Restriction and pullback have landed.
  - §3.2 has all four curve classes, chart independence, the comparison with a Riemannian distance, and the passage from piecewise-C¹ to Lipschitz curves. Lorentzian length, arc-length normalization and inextendible curves are missing.
  - §3.3 and §3.4 are untouched.
- **Layer 4 is partial.**
  - §4.2 is done on manifolds without boundary: null normals, optical functions, double null foliations and the Minkowski checks. The corner-compatible submersion theorem is not there.
  - §4.1, §4.3 and §4.4 are untouched.
- **Layers 5–8 are untouched.** A search finds no time separation, achronal sets, Cauchy surfaces or global hyperbolicity.

## The frontier

- **Lorentzian length and the causal relations (§3.2–§3.3)**: define `lorentzianLength` and prove additivity, reparametrization invariance and arc-length normalization. Then define I±(p) and J±(p) from the existing curve classes and prove openness of I⁺ for continuous metrics.
- **The time-orientation double cover (§3.1)**: build it on the pattern of `OrientationCover` and identify time orientations with its continuous sections. This is the last item of §3.1.
- **Acoustical metrics on manifolds (§2.3)**: package the acoustical form as a C^k `LorentzianMetric` on {c > 0}, time-oriented by B = ∂ₜ + v.
- **Curvature of the model spacetimes (§2.2)**: constant curvature ±1 for de Sitter and anti-de Sitter, and Ricci-flatness of the Schwarzschild exterior. The README routes these through SemiRiemannianFoundations' curvature formulas (§2.4–§2.7).
- **The splitting V = ℝv ⊕ v^⊥ (§1.2(c))**: state it as an `IsCompl`. Every ingredient is in place.
