<!--tauceti-status:v1 {"roadmap":"AnalyticToricGeometry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3G","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","state":"done"}],"readme_sha":"ca158a582024b65235df8d1bb67401fe0d05971789cd0ac8de8e7a6fefcf98fe","roadmap":"AnalyticToricGeometry","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: AnalyticToricGeometry

This file documents the status of the AnalyticToricGeometry roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every layer is done. A finite regular fan has a Hausdorff complex manifold with a holomorphic torus action, the orbit–cone correspondence, a normal-crossings boundary, holomorphic toric maps with a properness criterion, and a torus-equivariant biholomorphism with the complex points of its fan scheme. The last algebraic target the README listed, the fan scheme of a product, is now proved. What remains is refinement rather than milestones.

### Named results

- **The algebraic–analytic comparison** — the complex points of the fan scheme over Spec ℂ are biholomorphic to the analytic realization, by the identity on every affine chart and torus-equivariantly ([`Fan.algebraicAnalyticEquiv_smul`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Comparison/TorusAction.html#TauCeti.Toric.Fan.algebraicAnalyticEquiv_smul)). It is natural for toric maps, characters and products, and carries orbits and boundary components across.
- **Orbits are quotient tori** — the torus orbit of a cone σ is a complex manifold biholomorphic to the torus of N ⧸ N_σ ([`Fan.analyticConeOrbitTorusDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Orbit/Complex.html#TauCeti.Toric.Fan.analyticConeOrbitTorusDiffeomorph)), and its closure is an embedded complex submanifold of dimension rank N − dim σ.
- **The normal-crossings form of the toric boundary** — near every point there is a holomorphic chart in which each ray-indexed boundary component through the point is a coordinate hyperplane ([`Fan.exists_partialDiffeomorph_analyticBoundaryComponent_normalForm`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Boundary/NormalForm.html#TauCeti.Toric.Fan.exists_partialDiffeomorph_analyticBoundaryComponent_normalForm)).
- **The cone-by-cone properness criterion** — for regular fans with nonempty source, a toric map is proper exactly when the real preimage of every target cone is the union of the source cones mapped into it ([`FanHom.isProperMap_analyticMap_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Map/Proper.html#TauCeti.Toric.FanHom.isProperMap_analyticMap_iff)). Compactness of the realization is equivalent to completeness of the fan ([`Fan.compactSpace_analyticRealization_iff_isComplete`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/Compact.html#TauCeti.Toric.Fan.compactSpace_analyticRealization_iff_isComplete)).
- **Product fans give fibre products** — the toric scheme of a product fan is the fibre product of the two fan schemes over Spec ℂ ([`Fan.isIso_algebraicProdComparison`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Product/Isomorphism.html#TauCeti.Toric.Fan.isIso_algebraicProdComparison)), the algebraic counterpart of the product biholomorphism on the analytic side.

### Notable definitions and infrastructure

- **The complex manifold of a regular fan**: affine charts glued along face localizations into a Hausdorff, second-countable complex manifold modelled on ℂ^n (`Fan.isManifold_analyticRealization`). Every analytic statement above lives on it.
- **The torus action on the fan scheme**: the affine coactions glue to an internal action of the dense torus on the fan scheme over Spec ℂ ([`Fan.algebraicRealizationModObj`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/TorusAction/Action.html#TauCeti.Toric.Fan.algebraicRealizationModObj)), which is what lets the comparison be stated equivariantly.
- **The category of fans**: finite fans bundled with their lattices ([`FanCat`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Category/Basic.html#TauCeti.Toric.FanCat)) have binary products given by the product fan, and the toric scheme over Spec ℂ becomes a functor that preserves them ([`FanCat.preservesLimit_pair_overRealization`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Algebraic/Fan/Product/Isomorphism.html#TauCeti.Toric.FanCat.preservesLimit_pair_overRealization)), for fans whose lattice lives in `Type`.

### Roadmap coverage

All eight layers, 0, 1, 2, 3G, 3, 4, 5 and 6, are done. Layer 0's two remaining targets in the README, the glued torus action on the fan scheme and the fibre-product description of a product-fan scheme, are both proved, the second only now. The acceptance checks are covered: the √2 counterexample, the affine line and plane, the zero-cone torus, affine and projective space, whose realization is ℂℙⁿ with its homogeneous-ratio atlas ([`projectiveSpaceDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Fan/ProjectiveSpace/Manifold.html#TauCeti.Toric.projectiveSpaceDiffeomorph)), product fans, the empty subfan, and the plane blow-up, biholomorphic to the classical incidence locus in ℂ² × ℙ¹ ([`affinePlaneBlowUpIncidenceDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Toric/Analytic/Examples/AffinePlane/BlowUp/Incidence/Manifold.html#TauCeti.Toric.affinePlaneBlowUpIncidenceDiffeomorph)).

## The frontier

- **An intrinsic complex structure on algebraic complex points**: the comparison, and its restrictions to algebraic orbits and boundary components, use complex structures pulled back from the realization. The global structure is shown to agree with the affine-chart structures, so this would be a restatement rather than new mathematics.
- **Extending the categorical packaging**: the supplied material states the toric scheme, not the analytic realization or the comparison, as a functor on the category of fans, and the product-preserving functor over Spec ℂ is restricted to lattices in `Type`. Both are bookkeeping on top of results already proved.
- **Nothing else in the README is open.** Further work would leave the roadmap's stated scope, which excludes singular toric spaces, infinite fans, coherent sheaves and intersection theory.
