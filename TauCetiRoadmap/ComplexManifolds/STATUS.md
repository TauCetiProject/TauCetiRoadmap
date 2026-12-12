<!--tauceti-status:v1 {"roadmap":"ComplexManifolds","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51","ts":"2026-12-10T15:31:02Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Milestone 1","remaining":"explicit statement that realification commutes with restriction to open subspaces","state":"partial"},{"id":"Milestone 2","state":"done"},{"id":"Milestone 3","state":"done"},{"id":"Milestone 4","remaining":"descent commuting with pullback, dual, tensor product and determinant (4.3)","state":"partial"},{"id":"Milestone 5","state":"done"},{"id":"Milestone 6","remaining":"invariance of the four criteria under isomorphisms of gluing data (6.5)","state":"partial"},{"id":"Milestone 7","remaining":"assembled 7.4 statement for closed complex hypersurfaces and the P^2 line check; comparison with SmoothBundlesConnections B2 carriers (7.2)","state":"partial"}],"readme_sha":"eccb9aaa6c440917199e9985d28eeecbdf9eca3ada00e3552bec82e46171c17c","roadmap":"ComplexManifolds","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51"}-->
# Status: ComplexManifolds

This file documents the status of the ComplexManifolds roadmap up until `4b0afec` (2026-12-10T15:31:02Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The canonical orientation, the Riemann sphere and compatible open gluing are done, and so is the deck-character application with its exact order. The normal bundle of a hypersurface is now identified with the restriction of the hypersurface's line bundle. Still partial: bundle descent for operations, the comparison with the SmoothBundlesConnections carriers, invariance under gluing isomorphisms and one realification statement. Every milestone has begun.

### Named results

- **The canonical orientation of a complex manifold** — the holomorphic atlas orients the underlying real manifold with no choices made, and every biholomorphism preserves this orientation ([`complexManifoldOrientation`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Complex/Orientation.html#TauCeti.complexManifoldOrientation)).
- **Compatible open gluing** — if both maps out of each overlap are local diffeomorphisms, the glued space has a unique smooth or complex manifold structure in which the pieces are open submanifolds ([`IsCompatible.isManifold`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Gluing/GlueData.html#TopCat.GlueData.IsCompatible.isManifold)).
- **The exact order of deck-character line bundles** — the order of `[L_χ]` in the holomorphic Picard group divides the order of `χ`. The two orders are equal when the covering manifold is compact, connected and complex ([`orderOf_characterPicardHom_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Quotient/Picard.html#IsQuotientCoveringMap.orderOf_characterPicardHom_eq)).
- **The normal bundle of a hypersurface as the restriction of 𝒪(S)** — for an embedding whose image `S` has analytic local equations, the differential of the canonical section identifies `i* TM / TZ` with the pullback of the line bundle 𝒪(S), losing one degree of smoothness ([`normalBundleDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/SmoothEmbedding/NormalSpace/VectorBundle/HypersurfaceLineBundle.html#TauCeti.LocalEquations.normalBundleDiffeomorph)).
- **Sections of 𝒪(n) on the Riemann sphere** — the holomorphic sections of 𝒪(n) are the polynomials of degree at most `n`, of dimension `n + 1`, and 𝒪(k) has none for `k < 0` ([`finrank_holomorphicTwistSections`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/OnePoint/LineBundle/Sections.html#OnePoint.finrank_holomorphicTwistSections)).

### Notable definitions and infrastructure

- **The holomorphic Picard group.** [`ContMDiffPicardGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/FiniteRank/Picard.html#TauCeti.ContMDiffPicardGroup) is the group of isomorphism classes of tensor-invertible `C^n` finite-rank cores. It turns the bundle-isomorphism statements of 7.6 into statements about the order of a group element.
- **The line bundle of a hypersurface.** [`LocalEquations.core`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/HypersurfaceLineBundle.html#TauCeti.LocalEquations.core) glues 𝒪(S) from ratios of local equations. Its canonical section vanishes exactly on `S`. Its transitions restrict along `S` to those of the earlier cocycle model of the normal bundle, which ties that model to the intrinsic one.
- **Natural determinant lines.** [`congrModelDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Determinant/Naturality.html#TauCeti.DetBundle.congrModelDiffeomorph) sends a `C^n` bundle isomorphism to a diffeomorphism of determinant lines. Determinants also commute with pullback, and the determinant of a line bundle is the bundle itself.

### Roadmap coverage

Milestones 2, 3 and 5 are done. Milestone 1 is partial: realification covers manifolds, maps, vector bundles and holomorphic actions, but no declaration records that it commutes with restriction to open subspaces. Milestone 4 is partial: maps, sections and bundle maps descend, but descent is not yet shown to commute with pullback, dual, tensor or determinant. Milestone 6 is partial: gluing isomorphisms transfer the identification relation, closedness of chart relations and overlap-graph connectivity, but invariance of all four criteria is not established here. Milestone 7 is partial. Items 7.1, 7.3, 7.5 and 7.6 are done. Item 7.4 now has its central identification with 𝒪(S), but it is stated for embeddings with chosen local equations, and the `ℙ²` check is missing. Item 7.2 has tensor cores identified with fibrewise tensor products, but no comparison with the SmoothBundlesConnections §B2.1 carriers.

## The frontier

- **Closing the normal bundle (7.4).** For a closed complex hypersurface, combine the existing holomorphic local equations with the 𝒪(S) identification. That gives one statement that `i* TM / TZ` is a holomorphic line bundle isomorphic to the cocycle model. Then check that the line in `ℙ²` has normal bundle `O(1)`.
- **Descent of bundle operations (4.3).** Descent of sections and bundle maps should commute with pullback, dual, tensor and determinant. Pullback and determinant naturality on the core side are now in place, so what remains is the descent side.
- **Comparison with the B2 carriers (7.2).** Tensor, exterior-power and determinant operations on holomorphic cores need to be identified with the SmoothBundlesConnections §B2.1 carriers after realification. This depends on those carriers.
- **Invariance under gluing isomorphisms (6.5).** Use `TopCat.GlueData.Iso` to show that the second-countability, Hausdorff, connectedness and properness criteria transfer.
- **Realification on open subspaces (1.4).** The README says this holds by definition, but no declaration records it.
