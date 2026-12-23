<!--tauceti-status:v1 {"roadmap":"GeometricCurrents","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
# Status: GeometricCurrents

This file documents the status of the GeometricCurrents roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Euclidean foundations are in place, from currents, mass and constancy through integral currents, slicing and now coarea on rectifiable sets. On M, currents match the Euclidean theory chart by chart, but the charts are not yet glued together. G3a is mostly done, and G6.1 and the analytic half of G6.4 are partial. Deformation, compactness, minimizers and geometric regularity are not reached.

### Named results

- **The constancy theorem, real and integral**: on a connected open subset of an oriented real vector space, a top-degree current with zero boundary is a unique real multiple of the integration current ([`existsUnique_eq_smul_integrationCurrent_of_comp_extDerivCLM_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Constancy/Current.html#Orientation.existsUnique_eq_smul_integrationCurrent_of_comp_extDerivCLM_eq_zero)). The multiple is an integer for [locally integral](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Rectifiable/Constancy.html#Distribution.IsLocallyIntegral.exists_eq_zsmul_integrationCurrent) currents.
- **The coarea formula on rectifiable sets**: for g locally Lipschitz on a countably k-rectifiable set of locally finite measure, the weighted integral of the tangential coarea Jacobian equals the integral of the weighted fibre measures ([`lintegral_tangentialCoareaJacobian_mul_eq_lintegral_setLIntegral_fiber`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Rectifiable/TangentialCoarea.html#LocallyLipschitzOn.lintegral_tangentialCoareaJacobian_mul_eq_lintegral_setLIntegral_fiber)).
- **The slicing inequality**: for a locally normal (k+1)-current T and smooth u, ∫ M(⟨T,u,t⟩) dt ≤ (k+1) ∫ ‖du‖ d‖T‖ ([`lintegral_mass_slice_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Mass/Slice/Basic.html#Distribution.lintegral_mass_slice_le)). There is an [iterated version](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Mass/Slice/Iterated.html#Distribution.lintegral_mass_iteratedSlice_le_mul_mass_of_lipschitzOnWith).
- **First variation of an immersed sheet**: on a Riemannian manifold, the first variation of the Grassmann-bundle measure of an immersion with constant multiplicity m is the derivative of m times its relative volume ([`hasDerivAt_relativeVolume_pullback_firstVariation_immersionMeasure`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Bundle/ImmersedSheet.html#Bundle.ContMDiffRiemannianMetric.hasDerivAt_relativeVolume_pullback_firstVariation_immersionMeasure)).
- **Lipschitz chains compute singular homology locally**: on a locally Lipschitz contractible space, Lipschitz chains include quasi-isomorphically into singular chains ([`quasiIso_lipschitzSingularChainInclusion_of_contraction`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Lipschitz/Contractible.html#TauCeti.TopCat.quasiIso_lipschitzSingularChainInclusion_of_contraction)).

### Notable definitions and infrastructure

- **Currents on a manifold, read in charts**: [`Current`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Current/TestForm.html#TauCeti.Current) on M has boundary, mass, a Radon mass measure and normal currents. [`euclideanEquiv`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Current/Euclidean.html#TauCeti.Current.euclideanEquiv) identifies these with distributional currents on Euclidean open sets. [`toChart`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Current/ChartPullback.html#TauCeti.Current.toChart) reads a current in its preferred chart, with matching mass for the pulled-back metric.
- **Integral currents and grid chains**: compactly supported integral currents form a [chain complex](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Rectifiable/ChainComplex.html#Distribution.compactlySupportedIntegralCurrentChainComplex) that contains the cubical grid chains. A current in a grid skeleton is [a combination of grid cubes](https://taucetiproject.org/docs/TauCeti/Analysis/Distribution/Constancy/CubicalGrid.html#TauCeti.mem_span_gridCubeCurrent_of_dsupport_subset_gridSkeleton), with integer coefficients when it is integer-rectifiable. This is the deformation theorem's final step.
- **The varifold of an integer-rectifiable current**: [`toVarifold`](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Current/Basic.html#Distribution.IsIntegerRectifiable.toVarifold) lets Euclidean first-variation theory apply to currents.

### Roadmap coverage

**G1** is partial: the Euclidean part is done, and on M there are currents, mass, normal currents, the Euclidean-open identification, preferred-chart coordinates and constancy on Euclidean open sets. M still lacks chart-change independence, polar representation, Borel restriction and glued constancy.

**G2** is partial and Euclidean only. It has integral currents, several integer-rectifiable sources, Lipschitz pushforward, top-degree integral constancy, real and iterated slicing, and weighted rectifiable coarea. It lacks the following:

- integral slices;
- the fibre tangent-plane identity;
- permutation signs for slicing;
- the slice–pushforward comparison;
- the Jacobian pushforward mass bound (only ∫ ‖f′‖ᵏ d‖T‖ is there);
- currents of compact smooth sources;
- products of integral currents;
- submanifold-supported constancy.

**G3** has chain groups and comparison tools but no homology isomorphism. **G3a** is done except the evaluation of Lipschitz chains as currents with ∂[α] = [∂α], known only for chart-contained simplices. **G4a** is partial: it has the flat norm, cone fillings, grid chains and skeleton constancy, but no deformation theorem. **G5** has only the point-current example.

**G6.1** is partial: it has Euclidean first variation, the barrier principle, immersed-sheet first variation and Euclidean varifolds of rectifiable sets and currents. **G6.2** has Euclidean groundwork, including [monotonicity for stationary varifolds](https://taucetiproject.org/docs/TauCeti/Geometry/MeasureTheory/Varifold/Density.html#Euclidean.IsStationary.monotoneOn_densityRatio), but none of its Riemannian milestones. **G6.4** has the [ABP principle](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/MaximumPrinciple/AleksandrovBakelmanPucci/UniformBall.html#TauCeti.PDE.strongSolution_abp_maximumPrinciple) and the W²,ᵖ upgrade, but not the Schauder upgrade. **G6.5** has the Codazzi Weitzenböck formula but not Simons' identity.

Nothing was found for **G3b–G3c, G4b–G4k, G6.3, G6.5a–G6.7 or G7**.

## The frontier

- **Integral slicing**: coarea is now in place. Still to prove: almost every slice of a locally integral current is integral, and Tan(S ∩ u⁻¹y) = Tan(S) ∩ ker D^S u.
- **The Euclidean deformation theorem**: what remains is projection onto the grid skeleton with remainder and filling estimates, and integral polyhedral approximation. Federer–Fleming compactness, and with it G5, depends on this.
- **Gluing across charts on M**: constancy has to be glued across chart overlaps. Lipschitz chains that cross charts have to be evaluated as currents. Polar decomposition and Borel restriction have to be carried over to M.
- **The rest of G6.1**: the varifold of an integral current on M's Grassmann bundle, first variation under general flows, the stationarity of local minimizers, and the comparison with mass.
- **Simons' identity and the Schauder upgrade**: `strongSolution_interiorSchauderUpgrade` is not in the tree and needs non-divergence Schauder theory.
