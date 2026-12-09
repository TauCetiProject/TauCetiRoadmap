<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"orientation transport along δ_t to δ₀ and the harmonic model, Spinc conjugation and the convention comparison","state":"partial"},{"id":"Layer 1","remaining":"actual embedded normal operators, count-admissible J and geometric multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"four-twist determinant labels for actual curves and their cover comparisons beyond the torus model","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, generic inputs to the good-curve theorem, the fixed-J count and curve-path bifurcations","state":"partial"},{"id":"Layer 4","remaining":"comparison of smooth framed vortex orbits with the affine Sobolev model","state":"partial"},{"id":"Layer 5","remaining":"global canonical connection A₀, derivative bounds, the barrier remainder bound and the Hermitian theorem and monotonicity on compact families","state":"partial"},{"id":"Layer 6","remaining":"curve reconstruction, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"graft and confined-limit classification on the actual tube, all-frequency compressed inverse, uniform estimates and finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"product Spinc support, smooth integral pullback, empty neighbourhoods and full wall application","state":"partial"},{"id":"Layer 11","remaining":"actual orbit-torus normal operators, canonical-to-Wang orientation, block localization, deformation comparison for degenerate return maps","state":"partial"}],"readme_sha":"0744753e32eb7007baa54d3de40f6d393742de451aba57fd0552dcba1de0f5b3","roadmap":"TaubesGromov","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Taubes's vortex theory is proved: classification, smooth moduli space and index theorem. So are his coarse bounds for solutions, the good-curve theorem under regularity hypotheses, and the block-J orbit-torus zeta identity. Layer 9, SW = Gr, is untouched. Every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors, and their moduli space is diffeomorphic to Sym^mℂ, collisions included ([`vortexModuliDiffeomorphSym`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/SmoothDivisor.html#TauCeti.Vortex.SobolevFieldSpace.vortexModuliDiffeomorphSym)).
- **Taubes's index theorem for plane vortices** — the gauge-fixed deformation operator is Fredholm and onto, with real index 2m ([`index_sobolevGaugeFixedOperator_eq_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Index.html#TauCeti.Vortex.index_sobolevGaugeFixedOperator_eq_two_mul)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r) and Taubes's curvature, L¹ defect and scaled L² bounds, under stated geometric hypotheses ([`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero)).
- **The good-curve structure theorem** — a positive cycle in a good class through d(e)/2 points consists of embedded curves, and only tori repeat. This assumes that the curves are regular, meet nonnegatively and carry the right number of points ([`isGoodCycle_of_linearCombination_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/RawCycle.html#TauCeti.isGoodCycle_of_linearCombination_eq)).
- **The orbit-torus count is the orbit zeta function** — for a block J on the suspension of a surface diffeomorphism nondegenerate at every period, the weighted count with return-map labels is the orbit zeta function ([`orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/OrbitTorusCount.html#TauCeti.SmoothMappingTorus.orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus)).

### Notable definitions and infrastructure

- **The deformation path of Layer 0** — every δ_t from δ₀ to δ_ω has index b₁ − b₀ − b₂⁺ and a Hodge decomposition. That is the setting where the complex orientation of δ_ω is to be transported ([`index_deformationHomotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ComplexDeformation/Index.html#TauCeti.SeibergWitten.index_deformationHomotopy)).
- **Confined blow-ups are vortices** — rescaled limits of large-parameter solutions near confined zeros are pulled-back plane vortices up to gauge. This is Layer 7's classification step, so far on flat ℂ × ℂ ([`exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ZeroSet/ConfinedBlowUp.html#TauCeti.SeibergWitten.exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family)).
- **Weak compactness of currents** — mass-bounded closed currents have weak limits. Layer 6 needs this to extract limiting cycles from curvature currents ([`isCompact_image_coe_mass_le_boundaryCLM_eq_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Current/Mass/Compactness.html#TauCeti.Current.isCompact_image_coe_mass_le_boundaryCLM_eq_zero)).

### Roadmap coverage

- **Layers 0–8, 10 and 11 are partial.**
  - **Layer 0** has the symbol algebra, the index and Hodge decomposition along the whole path δ_t, the Kähler calibration of δ_ω's complex orientation and the abstract transport across a regular crossing. The transport along δ_t is still missing.
  - **Layers 1–3** have the weight and count algebra, adjunction, self-intersection as an Euler number and Gromov's finiteness. They also have the fold model, torus-model twist signs and the good-curve theorem from hypotheses. Missing are actual normal operators, count-admissible J, the compactness adapter and the fixed-J count.
  - **Layer 4** lacks only the comparison of smooth vortex orbits with the affine Sobolev model.
  - **Layer 5** has the coarse pointwise, L¹ and L² bounds, zero localization for solutions, the projected equations and the barrier identity at Dirac solutions. Still missing are the canonical connection A₀, the derivative bounds and the Hermitian theorem on compact families.
  - **Layer 6** has charge limits, the area inequality, disc charges and current compactness, but no curve reconstruction.
  - **Layers 7–8** have reduction tools, cone-defect estimates, the corrected moving-vortex model and flat-model graft and confined-limit results. They lack the physical graft, the uniform inverse and exhaustiveness.
  - **Layer 10** has the suspension's canonical class, isotropic orbit tori and the intersection form, but no product support or wall application.
  - **Layer 11** has the block-J count and invariance under [period doubling](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/OrbitTorus/PeriodDoubling.html#TauCeti.configurationCount_insert_eq_insert_insert_of_isPeriodDoubling) and, with a sign hypothesis, [saddle-node births](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/OrbitTorus/SaddleNode.html#TauCeti.configurationCount_insert_insert_of_isSaddleNode). It also has local nondegenerate perturbation and the perturbed zeta identity when H₁(Y_φ) ≅ ℤ. It lacks actual orbit-torus normal operators, the canonical-to-Wang comparison, block localization and the deformation argument for degenerate maps.
- **Layer 9 is untouched.**

## The frontier

- **Vortex orbits in the affine model (Layer 4).** Put every smooth framed vortex orbit into the affine Sobolev model after a smooth gauge, handling the 1/|z| phase tail.
- **Orientation transport (Layer 0).** Transport the complex orientation of δ_ω along δ_t to δ₀, and from there to the homology orientation. The index, the decompositions and the regular-crossing formula are in place.
- **The fixed-J count (Layer 3).** Derive the good-curve hypotheses from a count-admissible J and generic points, prove the compactness adapter and define Gr_J.
- **The Hermitian curvature theorem (Layer 5).** Bound the barrier remainder, run the barrier argument on compact families and build A₀.
- **Orbit-torus labels (Layers 2 and 11).** Identify actual orbit-torus normal operators with the torus model. The zeta identity and both bifurcation invariances would then hold for determinant labels rather than return-map labels.
