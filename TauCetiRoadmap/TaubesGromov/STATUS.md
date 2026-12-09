<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668","ts":"2026-12-07T16:53:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"orientation transport along the δ_ω–δ₀ path and to the harmonic model, Spinc conjugation and the convention comparison","state":"partial"},{"id":"Layer 1","remaining":"actual embedded normal operators, count-admissible J and geometric multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"four-twist determinant labels for actual curves and their cover comparisons beyond the torus model","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, the good-curve theorem, the fixed-J count and the fold model applied to curve paths","state":"partial"},{"id":"Layer 4","remaining":"smooth quotient equivalence with Sym^m C and the comparison of smooth vortex orbits with the affine Sobolev model","state":"partial"},{"id":"Layer 5","remaining":"global canonical connection A₀, derivative bounds, the barrier remainder bound and the Hermitian theorem and monotonicity on compact families","state":"partial"},{"id":"Layer 6","remaining":"curve reconstruction, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"graft and confined-limit classification on the actual tube, all-frequency compressed inverse, uniform estimates and finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"product Spinc support, smooth integral pullback, empty neighbourhoods and full wall application","state":"partial"},{"id":"Layer 11","remaining":"actual orbit-torus normal operators matched to the torus model, canonical-to-Wang orientation, block count localization, general degenerate return maps","state":"partial"}],"readme_sha":"0744753e32eb7007baa54d3de40f6d393742de451aba57fd0552dcba1de0f5b3","roadmap":"TaubesGromov","to_sha":"9f054df51455d7b0a652fe5bf3172a739ebc3668"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `9f054df` (2026-12-07T16:53:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Taubes's vortex classification and index theorem and his coarse bounds for solutions are proved. For a block J, the orbit-torus count is the orbit zeta function and survives period doubling. Layer 9, SW = Gr, is untouched; every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors, and their quotient is homeomorphic to Sym^mℂ, collisions included ([`framedVortexModuliHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Moduli/Topology.html#TauCeti.Vortex.framedVortexModuliHomeomorph)).
- **Taubes's index theorem for plane vortices** — the gauge-fixed deformation operator is Fredholm and onto, with real index 2m ([`index_sobolevGaugeFixedOperator_eq_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Index.html#TauCeti.Vortex.index_sobolevGaugeFixedOperator_eq_two_mul)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r), the β and self-dual curvature bounds, the L¹ defect bound and the scaled L² bounds, under stated geometric hypotheses ([`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero)).
- **The orbit-torus count is the orbit zeta function** — for a block J on the suspension of a surface diffeomorphism nondegenerate at every period, the weighted orbit-torus count, with return-map labels, is the orbit zeta function ([`orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/OrbitTorusCount.html#TauCeti.SmoothMappingTorus.orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus)).
- **Invariance under period doubling** — when a fixed point of a family of plane maps passes through the eigenvalue −1 and sheds an orbit of period two, the weighted orbit-torus count, with return-map labels, is unchanged ([`configurationCount_insert_eq_insert_insert_of_isPeriodDoubling`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/OrbitTorus/PeriodDoubling.html#TauCeti.configurationCount_insert_eq_insert_insert_of_isPeriodDoubling)).

### Notable definitions and infrastructure

- **Determinant labels in the torus model** — for a complex-linear orbit torus, the twisted determinant signs of the model normal operator are those its return map prescribes, and this persists along segments of loops where those signs never vanish: a first bridge from return-map labels to Layer 2's determinant labels ([`torusTwistSign_eq_orbitTorusTwistSign_of_forall_ne_zero`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/OrbitTorus/TwistSign.html#TauCeti.torusTwistSign_eq_orbitTorusTwistSign_of_forall_ne_zero)).
- **Confined blow-ups are vortices** — rescaled limits of large-parameter solutions near confined zeros are pulled-back plane vortices up to gauge: Layer 7's classification step, so far on flat ℂ × ℂ ([`exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ZeroSet/ConfinedBlowUp.html#TauCeti.SeibergWitten.exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family)).
- **The projected connection** — a field of orthogonal projections splits a connection along its image and kernel, with curvature given by the Gauss equation; a solution's components then satisfy Taubes's projected equations, the source of Layer 5's pointwise bounds ([`projected`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Projected.html#CovariantDerivative.projected)).

### Roadmap coverage

- **Layers 0–8, 10 and 11 are partial.**
  - **Layer 0** has the symbol algebra, an elliptic path of constant index from δ₀ to δ_ω, and a harmonic complement to δ₀'s range, but no orientation transport.
  - **Layers 1–3** have the weight and count algebra, adjunction, Gromov's finiteness, regular point constraints, the fold model and torus-model twist signs, but lack actual normal operators, count-admissible J, the compactness adapter and the fixed-J count.
  - **Layer 4** lacks only the smooth equivalence with Sym^mℂ and the comparison with the affine model.
  - **Layer 5** has the coarse pointwise, L¹ and L² bounds, zero localization and the projected equations. Monotonicity holds only in flat models, and the Hermitian barrier, now with the β component, only locally under a remainder bound. Still missing are the canonical connection A₀, the derivative bounds and the Hermitian theorem on compact families.
  - **Layer 6** has charge limits and the area inequality, but no curve reconstruction.
  - **Layers 7–8** have reduction tools, disc families, cone-defect estimates and root branches whose collisions are isolated. They have flat-model graft, coercivity and confined-limit results, but no physical graft, uniform inverse or exhaustiveness.
  - **Layer 10** has the suspension's canonical class, isotropic orbit tori and the intersection form, but no product support or wall application.
  - **Layer 11** has the block-J count, torsion labels, the period-doubling model and the model twist-sign identification. It lacks the actual orbit-torus normal operators, the canonical-to-Wang comparison, the generic-to-block localization and general degenerate return maps.
- **Layer 9 is untouched.**

## The frontier

- **The Hermitian curvature theorem (Layer 5).** Bound the barrier remainder, now carrying the β terms, and run the eigenvalue-barrier argument on compact families; build the canonical connection A₀.
- **Orbit-torus labels (Layers 2 and 11).** Identify actual orbit-torus normal operators with the torus model, and cover loops no nondegenerate segment joins to a complex-linear one; the zeta identity and period doubling would then hold for determinant labels.
- **Orientation transport (Layer 0).** With the harmonic model of δ₀ in place, transport the complex orientation of δ_ω along δ_t to δ₀, and from there to the homology orientation.
- **Smooth vortex moduli (Layer 4).** Prove the quotient smoothly equivalent to Sym^mℂ by assembling smooth slice-chart transitions.
- **The physical inverse construction (Layers 7–8).** Move the confined-limit, graft and coercivity results from the flat model to the actual tube, then prove the compressed inverse.
