<!--tauceti-status:v1 {"roadmap":"LorentzianGeometry","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the orthochronous isometry subgroup of index two; the splitting V = ℝv ⊕ v^⊥ as a stated result","state":"partial"},{"id":"Layer 2","remaining":"one-point signature check; model spacetimes of §2.2; acoustical form as a C^k LorentzianMetric on {c \u003e 0}","state":"partial"},{"id":"Layer 3","remaining":"smooth representatives and double cover of §3.1; causal curves, length, I± and J±, conformal transport (§3.2–§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"1541275c907efc7d449e3969f4f6c5e3fd324503aa29788d3c830033334743f6","roadmap":"LorentzianGeometry","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: LorentzianGeometry

This file documents the status of the LorentzianGeometry roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, Lorentzian linear algebra, is done apart from the orthochronous isometry group. Three layers are partial. Layer 2 has the Lorentzian metric carrier and the pointwise algebra of acoustical forms, but no model spacetimes. Layer 3 has time orientations but no causal curves. Layers 4–8, from submanifolds through to the singularity theorems, have not begun.

### Named results

- **The reverse Cauchy–Schwarz inequality**: for a Lorentzian form and a timelike `v`, every `w` satisfies `b(v,v) b(w,w) ≤ b(v,w)²`, with equality exactly for multiples of `v`. For two timelike vectors in one cone this gives a [unique hyperbolic angle](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.IsLorentzian.exists_unique_neg_apply_eq_mul_cosh) ([`apply_mul_apply_le_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.IsLorentzian.apply_mul_apply_le_sq)).
- **The reverse triangle inequality**: for causal vectors in the closure of one time cone, `|v + w| ≥ |v| + |w|`, and for timelike vectors equality holds exactly when they are proportional ([`sqrt_add_sqrt_le_sqrt_neg_apply_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.IsLorentzian.sqrt_add_sqrt_le_sqrt_neg_apply_add)).
- **The normal form of a Lorentzian form**: a real form is Lorentzian exactly when some basis has Gram matrix `diag(−1, 1, …, 1)`. A determinant criterion gives the same characterisation ([`isLorentzian_iff_exists_basis_toMatrix_eq_diagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Basic.html#LinearMap.BilinForm.isLorentzian_iff_exists_basis_toMatrix_eq_diagonal)).
- **Exactly two time orientations**: a connected manifold carrying a time orientation `τ` has exactly the two, `τ` and `−τ`, and every causal vector is future-directed for exactly one of them ([`TimeOrientation.card_eq_two`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation.card_eq_two)).
- **The acoustical form is Lorentzian**: on `ℝ × V`, `−c² dt² + h(dx − v dt, dx − v dt)` is Lorentzian exactly when `c ≠ 0` and `h` is positive definite. Its sound cone is `|Y − v|_h ≤ |c|` ([`isLorentzian_acousticalForm_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Acoustical.html#LinearMap.BilinForm.isLorentzian_acousticalForm_iff)).

### Notable definitions and infrastructure

- [`IsLorentzian`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Basic.html#LinearMap.BilinForm.IsLorentzian) is the predicate for a symmetric, nondegenerate form of negative index one. All of Layer 1 is stated against it, together with the [time cones](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.timeCone), which are the two connected components of the timelike vectors.
- [`LorentzianMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Basic.html#TauCeti.Manifold.LorentzianMetric) is the index-one subtype of the shared nondegenerate metric carrier, and every later layer is stated on it.
- [`TimeOrientation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation) is the quotient of continuous timelike vector fields by negative pairing. It comes with future-directed causal and timelike vectors, the argument that the causal relations, curve classes and domains of dependence of later layers will take.

### Roadmap coverage

**Layer 1 is done except for orthochronous isometries.** §1.1 and §1.3 are complete, and so is §1.2 apart from the index-two subgroup of cone-preserving isometries; positive definiteness on `v^⊥` is proved, but the splitting `V = ℝv ⊕ v^⊥` is not stated separately. **Layer 2 is partial.** §2.1 has `LorentzianMetric` but not the one-point signature check on connected manifolds. §2.3 has its pointwise algebra: the Lorentzian criterion, the inverse form, the sound cone, spacelike slices, and the radical when `c = 0`. It lacks the manifold-level metric on `{c > 0}`, and §2.2's model spacetimes are absent. **Layer 3 is partial.** §3.1 has timelike fields, time orientations, their opposites, future-directed vectors and the count of two, but not smooth representatives, the double cover, or restriction and pullback. §3.2–§3.4 are untouched. **Layers 4–8 are untouched.**

## The frontier

- **Completing §3.1**: build smooth representatives of time orientations by a partition of unity on Hausdorff σ-compact manifolds. Construct the time-orientation double cover, modelled on `OrientationCover`, and identify orientations with its sections. Also add restriction to open subsets and pullback along local isometries.
- **Acoustical metrics on manifolds (§2.3)**: assemble the pointwise algebra into a `C^k` `LorentzianMetric` on the open set where `c > 0`, with `B = ∂ₜ + v` a continuous timelike vector field orienting it. Then formalise the constant-coefficient isometry onto Minkowski space and the periodic-`Σ` check.
- **Orthochronous isometries (§1.2)**: show that the isometries preserving each time cone form an index-two subgroup and that `−id` is not one of them. All the cone results this needs are in place.
- **Causal curves and length (§3.2)**: define the piecewise-`C¹` and locally Lipschitz future causal curves and the Lorentzian length, now that future-directed vectors exist. This needs SemiRiemannianFoundations' curve-domain API (§3.1) and Rademacher's theorem in charts.
- **Model spacetimes (§2.2)**: build Minkowski, Robertson–Walker, de Sitter, anti-de Sitter and the Schwarzschild exterior. These depend on SemiRiemannianFoundations' warped-product construction and curvature formulas (§2.4–§2.7).
