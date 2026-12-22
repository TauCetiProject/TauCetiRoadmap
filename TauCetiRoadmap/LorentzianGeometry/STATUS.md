<!--tauceti-status:v1 {"roadmap":"LorentzianGeometry","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70","ts":"2026-12-16T08:48:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the splitting V = ℝv ⊕ v^⊥ stated as an IsCompl result","state":"partial"},{"id":"Layer 2","remaining":"model spacetimes other than Minkowski (§2.2); the acoustical form as a C^k LorentzianMetric on {c \u003e 0} oriented by B (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"time-orientation double cover, restriction and pullback (§3.1); causal curves, length, I± and J±, conformal transport (§3.2–§3.4)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"1541275c907efc7d449e3969f4f6c5e3fd324503aa29788d3c830033334743f6","roadmap":"LorentzianGeometry","to_sha":"b1f62893dc0edf54f08fcd82ee0a71ad9ed3fd70"}-->
# Status: LorentzianGeometry

This file documents the status of the LorentzianGeometry roadmap up until `b1f6289` (2026-12-16T08:48:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Lorentzian linear algebra) is done except for one small item: the splitting `V = ℝv ⊕ v^⊥` is not stated as its own result. Layers 2 and 3 are partial. Minkowski space is the only model spacetime, and §3.1 still lacks the time-orientation double cover. There are no causal curves yet, and Layers 4–8 have not begun.

### Named results

- **The reverse triangle inequality**: for causal vectors in the closure of one time cone, `|v + w| ≥ |v| + |w|`. For timelike vectors, equality holds exactly when they are proportional. It sits on the reverse Cauchy–Schwarz inequality and its hyperbolic angle ([`sqrt_add_sqrt_le_sqrt_neg_apply_add`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.IsLorentzian.sqrt_add_sqrt_le_sqrt_neg_apply_add)).
- **The normal form of a Lorentzian form**: a real form is Lorentzian exactly when some basis has Gram matrix `diag(−1, 1, …, 1)` ([`isLorentzian_iff_exists_basis_toMatrix_eq_diagonal`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Basic.html#LinearMap.BilinForm.isLorentzian_iff_exists_basis_toMatrix_eq_diagonal)).
- **Orthochronous isometries have index two**: the isometries that preserve a time cone form a subgroup of index two, the same subgroup for every causal vector, and `−id` is not in it ([`index_orthochronousSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Orthochronous.html#LinearMap.BilinForm.IsLorentzian.index_orthochronousSubgroup)).
- **Exactly two time orientations**: a connected time-orientable manifold has exactly the two time orientations `τ` and `−τ`, and every causal vector is future-directed for exactly one of them ([`TimeOrientation.card_eq_two`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation.card_eq_two)).
- **Smooth representatives of time orientations**: on a Hausdorff σ-compact manifold, every time orientation of a continuous Lorentzian metric is the class of a `C^∞` timelike vector field ([`TimeOrientation.exists_contMDiff_mk_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation.exists_contMDiff_mk_eq)).

### Notable definitions and infrastructure

- [`IsLorentzian`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Basic.html#LinearMap.BilinForm.IsLorentzian) is the predicate for a symmetric, nondegenerate form of negative index one. Together with the [time cones](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lorentzian/TimeCone.html#LinearMap.BilinForm.timeCone), it carries all of Layer 1 and the pointwise arguments of every later layer.
- [`TimeOrientation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/TimeOrientation.html#TauCeti.Manifold.LorentzianMetric.TimeOrientation) is the quotient of continuous timelike vector fields by negative pairing. It comes with future-directed causal and timelike vectors, which are what causal curves and the relations `I^±` and `J^±` will be stated against.
- The [Minkowski metric](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Minkowski.html#TauCeti.Manifold.minkowskiMetric) on `ℝ × E` has signature `(dim E, 1)` and the time orientation [`[∂ₜ]`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Minkowski.html#TauCeti.Manifold.minkowskiTimeOrientation), with explicit descriptions of its future causal and future timelike vectors. It is the concrete spacetime against which the checks of later layers can be run.

### Roadmap coverage

**Layer 1 is done except for one item.** §1.1 and §1.3 are complete. §1.2 now includes the orthochronous subgroup. Positive definiteness on `v^⊥` is proved, but the complement `V = ℝv ⊕ v^⊥` is not stated as its own result.

**Layer 2 is partial.** §2.1 is in place. [`LorentzianMetric`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Basic.html#TauCeti.Manifold.LorentzianMetric) is characterised by its [signature](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Lorentzian/Basic.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.isLorentzian_iff_signature). The shared carrier's theorem that a metric on a preconnected manifold has [one fixed signature](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/NondegenerateMetric/Signature.html#TauCeti.Manifold.ContMDiffNondegenerateMetric.signature_eq) gives the one-point check, though no Lorentzian corollary is stated. §2.2 has only Minkowski space. §2.3 has the full pointwise algebra and the `Cⁿ` regularity of the [acoustical form](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/ContDiff/Bilinear/Acoustical.html#ContDiffOn.acousticalForm) as a field of bilinear forms. It is not yet packaged as a `LorentzianMetric` on `{c > 0}`.

**Layer 3 is partial.** §3.1 has time orientations, their opposites, future-directed vectors, the count of two, smooth representatives and the Minkowski orientation checks. It does not have the double cover or the restriction and pullback of orientations. §3.2–§3.4 are untouched.

**Layers 4–8 are untouched:** a search finds no causal curves, achronal sets, time separation or global hyperbolicity.

## The frontier

- **Completing §3.1**: build the time-orientation double cover on the pattern of `OrientationCover`, identify time orientations with its continuous sections, and add restriction to open subsets and pullback along local isometries.
- **Acoustical metrics on manifolds (§2.3)**: assemble the pointwise algebra and the `Cⁿ` regularity into a `LorentzianMetric` on `{c > 0}`, time-oriented by `B = ∂ₜ + v`. With the Minkowski metric now available, the constant-coefficient isometry onto Minkowski space carrying `[B]` to `[∂ₜ]` can also be stated.
- **The splitting `V = ℝv ⊕ v^⊥` (§1.2(c))**: state it as an `IsCompl`. Every ingredient is in place.
- **Causal curves and Lorentzian length (§3.2)**: define piecewise-`C¹` and locally Lipschitz future causal curves and `lorentzianLength`. This needs SemiRiemannianFoundations' curve-domain API (§3.1) and Rademacher's theorem in charts, and it gates `I^±` and `J^±` in §3.3.
- **The remaining model spacetimes (§2.2)**: Robertson–Walker, de Sitter, anti-de Sitter, the Schwarzschild exterior and the Milne region. These wait on SemiRiemannianFoundations' warped-product construction and curvature formulas (§2.4–§2.7).
