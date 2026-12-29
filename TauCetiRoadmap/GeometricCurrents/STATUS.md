<!--tauceti-status:v1 {"roadmap":"GeometricCurrents","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
# Status: GeometricCurrents

This file documents the status of the GeometricCurrents roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Euclidean foundations are in place: currents, mass and constancy, integral currents, rectifiable coarea and now integral slicing. G3a is done, since Lipschitz chains on M are now currents with ∂[α] = [∂α] and M([α]) ≤ mass(α). Currents on M are still read chart by chart and have not been glued, and the deformation theorem has groundwork but has not been proved. Compactness, minimizers and geometric regularity have not been reached.

### Named results

- **The constancy theorem, real and integral**: on a connected open subset of an oriented real vector space, a top-degree current with zero boundary is a unique real multiple of the integration current ([`existsUnique_eq_smul_integrationCurrent_of_comp_extDerivCLM_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Constancy/Current.html#Orientation.existsUnique_eq_smul_integrationCurrent_of_comp_extDerivCLM_eq_zero)). The multiple is an integer for [locally integral](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Rectifiable/Constancy.html#Distribution.IsLocallyIntegral.exists_eq_zsmul_integrationCurrent) currents.
- **The coarea formula on rectifiable sets**: for g locally Lipschitz on a countably k-rectifiable set of locally finite measure, the weighted integral of the tangential coarea Jacobian equals the integral of the weighted fibre measures ([`lintegral_tangentialCoareaJacobian_mul_eq_lintegral_setLIntegral_fiber`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Rectifiable/TangentialCoarea.html#LocallyLipschitzOn.lintegral_tangentialCoareaJacobian_mul_eq_lintegral_setLIntegral_fiber)).
- **Integral slicing**: almost every slice of an integral current by a Lipschitz function is an integral current ([`ae_isIntegralCurrent_slice`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Rectifiable/Slice/Basic.html#Distribution.IsIntegralCurrent.ae_isIntegralCurrent_slice)). It comes with the [slicing inequality](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Mass/Slice/Basic.html#Distribution.lintegral_mass_slice_le) ∫ M(⟨T,u,t⟩) dt ≤ (k+1) ∫ ‖du‖ d‖T‖.
- **Lipschitz chains as currents**: on a smooth Riemannian manifold without boundary, integral Lipschitz chains map to currents by a chain map, with [∂[α] = [∂α]](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Lipschitz/Current/Boundary.html#TauCeti.TopCat.boundaryCLM_lipschitzSingularChainCurrent) and [M([α]) ≤ mass(α)](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Lipschitz/Current/Mass.html#TauCeti.TopCat.mass_lipschitzSingularChainCurrent_le).
- **First variation of an immersed sheet**: on a Riemannian manifold, the first variation of the Grassmann-bundle measure of an immersion with constant multiplicity m is the derivative of m times its relative volume ([`hasDerivAt_relativeVolume_pullback_firstVariation_immersionMeasure`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Bundle/ImmersedSheet.html#Bundle.ContMDiffRiemannianMetric.hasDerivAt_relativeVolume_pullback_firstVariation_immersionMeasure)).

### Notable definitions and infrastructure

- **Currents on a manifold, read in charts**: [`Current`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Current/TestForm.html#TauCeti.Current) on M has boundary, mass, a Radon mass measure and normal currents. [`euclideanEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Current/Euclidean.html#TauCeti.Current.euclideanEquiv) identifies these with distributional currents on Euclidean open sets, and [`toChart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Current/ChartPullback.html#TauCeti.Current.toChart) reads a current in its preferred chart.
- **The cubical grid for deformation**: a current in a grid skeleton is [a combination of grid cubes](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Constancy/CubicalGrid.html#TauCeti.mem_span_gridCubeCurrent_of_dsupport_subset_gridSkeleton). The grid also has a Lipschitz [retraction onto its j-skeleton](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/CubicalGrid/SkeletonRetraction.html#TauCeti.gridRetraction) away from the dual skeleton, and finitely many measures admit [a common good translation](https://taucetiproject.org/docs/TauCeti/Geometry/Euclidean/CubicalGrid/Averaging.html#TauCeti.exists_translate_lintegral_div_gridDualDist_rpow_le).
- **The varifold of an integer-rectifiable current**: [`toVarifold`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Current/Basic.html#Distribution.IsIntegerRectifiable.toVarifold) lets Euclidean first-variation theory apply to currents.

### Roadmap coverage

**G1** is partial. The Euclidean part is done. On M there are currents, mass, normal currents, the Euclidean-open identification, chart coordinates and constancy on Euclidean open sets. M still lacks chart-change independence, polar representation, Borel restriction and glued constancy.

**G2** is partial and Euclidean only. It now has integral slicing and [tangent planes of almost every fibre](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Rectifiable/FibreTangent.html#LocallyLipschitzOn.ae_isTangentPlaneField_inter_preimage), on top of integral currents, Lipschitz pushforward, integral constancy, iterated real slicing and rectifiable coarea. It lacks the following:

- integrality of iterated slices;
- permutation signs for slicing;
- the slice–pushforward comparison;
- the Jacobian mass bound for general pushforwards (only simplex currents have it);
- currents of compact smooth sources;
- products of integral currents;
- submanifold-supported constancy;
- the manifold version of coarea.

**G3a** is done, including filling volumes. **G3** has chain groups and a local quasi-isomorphism between Lipschitz and singular chains, but no homology isomorphism. **G4a** is partial: it has the flat norm, cone fillings, grid chains, skeleton constancy, and the grid retraction and averaging, but no deformation theorem. **G5** has only the point-current example.

**G6.1** is partial: it has Euclidean first variation, the barrier principle, immersed-sheet first variation and Euclidean varifolds. **G6.2** has Euclidean groundwork, including monotonicity, but none of its Riemannian milestones. **G6.4** has the ABP principle and the W²,ᵖ upgrade but not the Schauder upgrade. **G6.5** has the Codazzi Weitzenböck formula but not Simons' identity.

Nothing was found for **G3b–G3c, G4b–G4k, G6.3, G6.5a–G6.7 or G7**.

## The frontier

- **The Euclidean deformation theorem**: what remains is pushing a current through the grid retraction at a good translation, with mass, remainder and filling estimates, and integral polyhedral approximation. Federer–Fleming compactness, and with it G5, depends on it.
- **Gluing currents across charts on M**: chart-change independence, polar decomposition, Borel restriction and glued constancy.
- **The rest of G2 slicing**: integrality of iterated slices, permutation signs, and ⟨f#T,u,t⟩ = f#⟨T,u∘f,t⟩.
- **The rest of G6.1**: the varifold of an integral current on M's Grassmann bundle, first variation under general flows, stationarity of local minimizers, and the comparison with mass.
- **Simons' identity and the Schauder upgrade**: the interior Schauder upgrade is not in the tree and needs non-divergence Schauder theory.
