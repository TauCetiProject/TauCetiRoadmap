<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"orientation transport along the δ_ω–δ₀ path for manifold operators, Spinc conjugation and the convention comparison","state":"partial"},{"id":"Layer 1","remaining":"actual embedded normal operators, count-admissible J and geometric multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"four-twist determinant labels for actual curves and their cover comparisons beyond the torus model","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, the good-curve theorem, the fixed-J count and the fold model applied to curve paths","state":"partial"},{"id":"Layer 4","remaining":"smooth quotient equivalence with Sym^m C and the comparison of smooth vortex orbits with the affine Sobolev model","state":"partial"},{"id":"Layer 5","remaining":"global canonical connection A₀, derivative bounds, and the Hermitian curvature theorem and monotonicity on compact families","state":"partial"},{"id":"Layer 6","remaining":"curve reconstruction, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"graft and confined-limit classification on the actual tube, all-frequency compressed inverse, uniform estimates and finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"product Spinc support, smooth integral pullback, empty neighbourhoods and full wall application","state":"partial"},{"id":"Layer 11","remaining":"orbit-torus normal operators matched to determinant labels, canonical-to-Wang orientation, block count localization, general degenerate return maps","state":"partial"}],"readme_sha":"0744753e32eb7007baa54d3de40f6d393742de451aba57fd0552dcba1de0f5b3","roadmap":"TaubesGromov","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Taubes's classification and index theorem for plane vortices are proved, as are his coarse bounds for actual solutions. At a block structure, the orbit-torus count is the orbit zeta function and survives a period-doubling bifurcation. Layer 9, the equality SW = Gr, is untouched. Every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors, and their quotient is homeomorphic to Sym^mℂ, collisions included ([`framedVortexModuliHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Moduli/Topology.html#TauCeti.Vortex.framedVortexModuliHomeomorph)).
- **Taubes's index theorem for plane vortices** — the gauge-fixed deformation operator is Fredholm and onto, with real index 2m ([`index_sobolevGaugeFixedOperator_eq_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Index.html#TauCeti.Vortex.index_sobolevGaugeFixedOperator_eq_two_mul)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r), the β and self-dual curvature bounds, the L¹ defect bound r∫|1 − |χ|²| ≤ C, and the scaled L² bounds, now including r⁻¹‖F‖₂² ≤ C. The constants come from stated geometric hypotheses ([`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero), [`inv_mul_integral_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/EnergyBound.html#TauCeti.SeibergWitten.inv_mul_integral_norm_sq_le_of_diracOperator_eq_zero)).
- **The orbit-torus count is the orbit zeta function** — for a block J on the suspension of a surface diffeomorphism that is nondegenerate at every period, the weighted count of orbit-torus configurations, labelled by linearized return maps, is the orbit zeta function ([`orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/OrbitTorusCount.html#TauCeti.SmoothMappingTorus.orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus)).
- **Invariance under period doubling** — when a fixed point of a family of plane maps passes through the eigenvalue −1 and sheds an orbit of period two, the weighted orbit-torus count, with return-map labels, is unchanged ([`configurationCount_insert_eq_insert_insert_of_isPeriodDoubling`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/OrbitTorus/PeriodDoubling.html#TauCeti.configurationCount_insert_eq_insert_insert_of_isPeriodDoubling)).

### Notable definitions and infrastructure

- **Fold bifurcations in Banach spaces** — at a fold point of a one-parameter family, a pair of zeros with opposite orientations is born or dies. This is the local model for the ordinary births and deaths of Layer 3 ([`exists_mem_nhds_setOf_apply_eq_zero_eq_pair_of_isDetLineCoherentOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Bifurcation/Fold.html#TauCeti.exists_mem_nhds_setOf_apply_eq_zero_eq_pair_of_isDetLineCoherentOn)).
- **Confined blow-ups are vortices** — rescaled limits of a family of large-parameter solutions near confined zeros are pulled-back plane vortices up to gauge. This is the classification step of Layer 7, so far for fields on flat ℂ × ℂ ([`exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ZeroSet/ConfinedBlowUp.html#TauCeti.SeibergWitten.exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family)).
- **The projected connection** — a field of orthogonal projections splits a connection into connections on its image and kernel. With it, a solution's two components satisfy Taubes's projected equations, the source of Layer 5's pointwise bounds ([`projected`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Projected.html#CovariantDerivative.projected)).

### Roadmap coverage

- **Layers 0–8, 10 and 11 are partial.**
  - **Layer 0** has the symbol algebra and an elliptic path of constant index from δ₀ to δ_ω, but no orientation transport.
  - **Layers 1–3** have the weight and count algebra, adjunction, Gromov's finiteness, regular point constraints, the real elliptic Fredholm alternative and the fold model. They lack actual normal operators, count-admissible J, the compactness adapter and the fixed-J count.
  - **Layer 4** lacks only the smooth equivalence with Sym^mℂ and the comparison with the affine model.
  - **Layer 5** has the coarse pointwise, L¹ and L² bounds, zero localization and the projected equations for an abstract projection field. Monotonicity and the Hermitian barrier hold only in flat models. Still missing are the canonical connection A₀, the derivative bounds and the Hermitian theorem on compact families.
  - **Layer 6** has charge limits and the area inequality, but no curve reconstruction or line recovery.
  - **Layers 7–8** have reduction tools, disc families, cone-defect estimates and root branches, and flat-model graft, coercivity and confined-limit results. They have no physical graft, uniform inverse or exhaustiveness.
  - **Layer 10** has the suspension's canonical class, isotropy of orbit tori and the intersection form, but no product support or wall application.
  - **Layer 11** has the block-J count, torsion labels and the period-doubling model. It lacks actual orbit-torus normal operators, the canonical-to-Wang comparison, generic-to-block localization and general degenerate return maps.
- **Layer 9 is untouched.**

## The frontier

- **The Hermitian curvature theorem (Layer 5).** Move the Hermitian barrier from flat limits to compact families, and build the canonical connection A₀ for the projected equations.
- **Smooth vortex moduli (Layer 4).** Assemble the smooth transitions between slice charts and prove that the quotient is smoothly equivalent to Sym^mℂ.
- **Orientation transport (Layer 0).** Transport the complex orientation of δ_ω along δ_t to δ₀, and on to the homology orientation.
- **Orbit-torus labels (Layers 2 and 11).** Identify the normal operators of orbit tori with the periodic monodromy models. The zeta identity and period-doubling invariance would then hold for determinant labels.
- **The physical inverse construction (Layers 7–8).** Carry the confined-limit, graft and coercivity results from the flat model to the actual tube, then prove the compressed inverse.
