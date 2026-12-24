<!--tauceti-status:v1 {"roadmap":"SurfacesInFourManifolds","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"orientation, product collar, stacking, disc products and ball/shell of 1.1; neat embeddings (1.2); collared neat embeddings (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"0c3146a7145985d8c39f1f18a53f64ede75c1f2b74436bbef6e2f21ebc94d051","roadmap":"SurfacesInFourManifolds","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: SurfacesInFourManifolds

This file documents the status of the SurfacesInFourManifolds roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the start of Layer 1 exists. The cylinder `Y × [a, b]` now has the smooth structure of an ambient manifold with boundary, with both of its boundary faces identified. Neat embeddings themselves, the remaining ambient models, and everything from Layer 2 on have not begun.

### Notable definitions and infrastructure

- **The half-space atlas on a cylinder.** Every value of the [second projection](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/RegularValue.html#TauCeti.isRegularValue_snd) is regular, so `Y × [a, b]` is a regular band. Its atlas, [transported to `Y × Set.Icc a b`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/Icc/Product.html#ModelWithCorners.prodIccBandChartedSpace), has its boundary-defining coordinate in the slot Mathlib's half-space constrains. This gives the ambient manifolds that link cobordisms and the Morse position of Layer 7 live in.
- **The two boundary faces.** The boundary of the cylinder is [exactly the two ends](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/Icc/Product.html#ModelWithCorners.boundary_prodIccBand), and two copies of `Y` are [diffeomorphic to it](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/Icc/Product.html#ModelWithCorners.prodIccBandBoundaryDiffeomorph). This is how a surface in a cylinder will have its boundary read as a link at each end.
- **Rescaling the interval.** The [affine diffeomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/Icc/Rescale.html#TauCeti.iccDiffeomorph) `[a, b] ≅ [c, d]` lets later statements normalise heights to `[0, 1]`.

### Roadmap coverage

Layer 1 is partial. In 1.1, the product structure on `Y × [a, b]` is in place. That covers the regular band, the comparison [diffeomorphism](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/Icc/Product.html#ModelWithCorners.prodIccBandDiffeomorph) that is the identity on points, the boundary faces and the affine rescaling. Still missing from 1.1 are the interval-first orientation of the cylinder, the product collar, stacking of cylinders, the disc products `Σ × D²`, and the ball and shell models of `D⁴`. Sections 1.2 and 1.3 have not begun: the tree index has no neat embedding between manifolds with boundary in the roadmap's sense, and no collared neat embedding. Layers 2 through 7 are untouched. A search of the tree index found nothing for neat tubes, codimension-two framings, normal Euler numbers, parallel copies, neat isotopies rel boundary, gluing of pairs or Morse position for the height.

## The frontier

- **The rest of the cylinder model (1.1).** Three statements remain: the interval-first orientation, under which `Y × {a}` gets `−Y` and `Y × {b}` gets `Y`; the product collar; and stacking `Y × [a, b]` with `Y × [b, c]`. Stacking needs GeometricTopology's gluing along collars.
- **Disc products and the four-ball (1.1).** Still needed: `Σ × D²` as a sublevel of `‖z‖²` with boundary `Σ × S¹`, and the shell `{r ≤ ‖x‖ ≤ 1}` diffeomorphic to `S³ × [r, 1]`. The regular sublevel and band structures these rest on already exist in Tau Ceti.
- **Neat embeddings (1.2).** The roadmap's general neat embedding is not defined yet. It needs transversality to the boundary, restriction of a neat embedding to a link in the boundary, and neatening. The existing neat embedding along a collar, [`TauCeti.SmoothCollar.IsNeatEmbedding`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Boundary/Collar/NeatEmbedding.html#TauCeti.SmoothCollar.IsNeatEmbedding), only covers targets `ℝ^N × ℝ`. It is the TangentialBordism case the roadmap reuses and does not replace.
- **Collared neat embeddings (1.3).** Existence, change of collar and cylindrical ends. Layer 2's tubes are built from these, so they gate everything after Layer 1.
- **Isotopy extension rel boundary (5.2).** Tau Ceti has [isotopy extension for compact sets in boundaryless manifolds](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothIsotopy/Extension.html#TauCeti.SmoothIsotopy.exists_diffeotopy_apply_eq). The relative, neat form is still needed, and it depends on 1.2 and on the neat tubes of 2.2.
