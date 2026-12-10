<!--tauceti-status:v1 {"roadmap":"ComplexManifolds","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone 1","remaining":"explicit statement that realification commutes with restriction to open subspaces","state":"partial"},{"id":"Milestone 2","state":"done"},{"id":"Milestone 3","state":"done"},{"id":"Milestone 4","remaining":"descent commuting with pullback, dual, tensor product and determinant (4.3)","state":"partial"},{"id":"Milestone 5","state":"done"},{"id":"Milestone 6","remaining":"invariance of the four criteria under isomorphisms of gluing data (6.5)","state":"partial"},{"id":"Milestone 7","remaining":"holomorphic normal line bundle of a complex hypersurface vs cocycle model (7.4); comparison with SmoothBundlesConnections B2 carriers (7.2)","state":"partial"}],"readme_sha":"eccb9aaa6c440917199e9985d28eeecbdf9eca3ada00e3552bec82e46171c17c","roadmap":"ComplexManifolds","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ComplexManifolds

This file documents the status of the ComplexManifolds roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Riemann sphere, the canonical orientation and compatible open gluing are done. So is the deck-character application, including its order bound. Several pieces are still partial: bundle descent for operations, the normal bundle of a hypersurface, comparison with the SmoothBundlesConnections carriers, and some invariance and realification comparisons. Every milestone has begun.

### Named results

- **The canonical orientation of a complex manifold** — the holomorphic atlas orients the underlying real manifold with no choices made, and every biholomorphism preserves this orientation ([`complexManifoldOrientation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Orientation.html#TauCeti.complexManifoldOrientation)).
- **Compatible open gluing** — if both maps out of each overlap are local diffeomorphisms, the glued space has a unique smooth or complex manifold structure in which the pieces are open submanifolds ([`IsCompatible.isManifold`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/GlueData.html#TopCat.GlueData.IsCompatible.isManifold)).
- **The exact order of deck-character line bundles** — the order of `[L_χ]` in the holomorphic Picard group divides the order of `χ`, and equals it when the covering manifold is compact, connected and complex ([`orderOf_characterPicardHom_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quotient/Picard.html#IsQuotientCoveringMap.orderOf_characterPicardHom_eq)). In that case the character-to-Picard homomorphism is injective.
- **The canonical bundle as a determinant** — the top exterior power of the cotangent bundle is the bundle of top-degree forms, with `dz₁ ∧ ⋯ ∧ dzₙ` going to `v ↦ det (dzⱼ (vᵢ))` ([`detCotangentDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Cotangent/Canonical/Determinant.html#TauCeti.CanonicalBundle.detCotangentDiffeomorph)).
- **Sections of 𝒪(n) on the Riemann sphere** — the holomorphic sections of 𝒪(n) are the polynomials of degree at most `n`, of dimension `n + 1`, and 𝒪(k) has none for `k < 0` ([`finrank_holomorphicTwistSections`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/OnePoint/LineBundle/Sections.html#OnePoint.finrank_holomorphicTwistSections)).

### Notable definitions and infrastructure

- **The holomorphic Picard group.** [`ContMDiffPicardGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/FiniteRank/Picard.html#TauCeti.ContMDiffPicardGroup) is the group of isomorphism classes of tensor-invertible `C^n` finite-rank cores. It turns the bundle-isomorphism statements of 7.6 into statements about the order of a group element.
- **The transition-cocycle model of the normal bundle.** [`DefiningFunctions.core`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothEmbedding/NormalSpace/VectorBundle/DefiningFunctions.html#TauCeti.SmoothEmbedding.DefiningFunctions.core) glues the differentials of local defining functions. It is diffeomorphic to the intrinsic normal bundle, and complex-analytic for complex submanifolds. Most of 7.4 rests on it.
- **Isomorphisms of gluing data.** [`TopCat.GlueData.Iso`](https://taucetiproject.org/docs/TauCeti/Topology/Category/TopCat/GlueData/Iso.html#TopCat.GlueData.Iso) consists of homeomorphisms of pieces and overlaps that commute with the gluing maps. It preserves and reflects identifications, and is the setting for the invariance statements of 6.5.

### Roadmap coverage

Milestones 2, 3 and 5 are done. Milestone 5 gained star gluings, maps and isomorphisms of glued manifolds, and transport along homeomorphisms of the pieces. Milestone 1 is partial. Realification now covers vector bundles and holomorphic actions, but no explicit statement for open subspaces is recorded. Milestone 4 is partial. Maps, sections and bundle maps descend, and 4.5 now has holomorphic actions staying smooth after realification. Descent does not yet commute with pullback, dual, tensor or determinant. Milestone 6 is partial. Gluing isomorphisms now transfer the identification relation, closedness of chart relations and overlap-graph connectivity. Invariance of all four criteria is not established here. Milestone 7 is partial. Items 7.1, 7.3, 7.5 and 7.6 are done. Item 7.2 lacks comparison with the SmoothBundlesConnections B2 carriers. Item 7.4 has the cocycle model, its holomorphy, the tangent subbundle and holomorphic local equations, but no assembled statement for complex hypersurfaces.

## The frontier

- **The normal bundle of a complex hypersurface (7.4).** For a closed complex hypersurface, `i* TM / TZ` should be stated to be a holomorphic line bundle, isomorphic as such to the cocycle model. The ingredients are in place, and the `ℙ²` line check is not yet recorded.
- **Descent of bundle operations (4.3).** Section and bundle-map descent should commute with pullback, dual, tensor and determinant. Pullback of cores is now strictly braided monoidal and commutes with exterior powers and determinants, so only the descent side remains.
- **Comparison with the B2 carriers (7.2).** Tensor, exterior-power and determinant operations on holomorphic cores still need to be identified with the SmoothBundlesConnections §B2.1 carriers after realification. This depends on those carriers.
- **Invariance under gluing isomorphisms (6.5).** Using `TopCat.GlueData.Iso`, the second-countability, Hausdorff, connectedness and properness criteria should be shown to transfer.
- **Realification on open subspaces (1.4).** The README now says this holds by definition, but no declaration recording it is listed.
