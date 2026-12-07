<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29","ts":"2026-12-06T22:09:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"orientation transport along the δ_ω–δ₀ path for manifold operators, Spinc conjugation and the convention comparison","state":"partial"},{"id":"Layer 1","remaining":"actual embedded normal operators, count-admissible J and geometric multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"four-twist determinant labels for actual curves and their cover comparisons","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, the good-curve theorem, the fixed-J count and the fold model applied to curve paths","state":"partial"},{"id":"Layer 4","remaining":"smooth quotient equivalence with Sym^m C and the comparison of smooth vortex orbits with the affine Sobolev model","state":"partial"},{"id":"Layer 5","remaining":"global canonical connection, derivative bounds, and the Hermitian curvature theorem and monotonicity on compact families","state":"partial"},{"id":"Layer 6","remaining":"curve reconstruction, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"graft on the actual tube, confinement, all-frequency compressed inverse, uniform estimates and finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"product Spinc support, smooth integral pullback, empty neighbourhoods and full wall application","state":"partial"},{"id":"Layer 11","remaining":"orbit-torus normal operators matched to determinant labels, canonical-to-Wang orientation and generic-to-block count localization","state":"partial"}],"readme_sha":"0744753e32eb7007baa54d3de40f6d393742de451aba57fd0552dcba1de0f5b3","roadmap":"TaubesGromov","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `938c607` (2026-12-06T22:09:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Taubes's plane-vortex classification and index theorem are proved, his coarse forward bounds hold for actual solutions, and at a block structure the orbit-torus count is the orbit zeta function. Layer 9, the equality SW = Gr, is untouched; every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors, and their quotient is homeomorphic to Sym^mℂ, collisions included ([`framedVortexModuliHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Moduli/Topology.html#TauCeti.Vortex.framedVortexModuliHomeomorph)).
- **Taubes's index theorem for plane vortices** — the gauge-fixed deformation operator is Fredholm and onto, with real index 2m ([`index_sobolevGaugeFixedOperator_eq_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Index.html#TauCeti.Vortex.index_sobolevGaugeFixedOperator_eq_two_mul)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r), the β and self-dual curvature bounds, the L¹ defect bound r∫|1 − |χ|²| ≤ C and the scaled L² energy bound, with constants from stated geometric hypotheses ([`norm_sq_le_one_add_div_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/SolutionBounds.html#TauCeti.SeibergWitten.norm_sq_le_one_add_div_of_diracOperator_eq_zero), [`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero), [`integral_add_integral_add_mul_integral_add_mul_integral_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/EnergyBound.html#TauCeti.SeibergWitten.integral_add_integral_add_mul_integral_add_mul_integral_le_of_diracOperator_eq_zero)).
- **The orbit-torus count is the orbit zeta function** — for a block J on the suspension of a surface diffeomorphism nondegenerate at every period, the weighted count of orbit-torus configurations, labelled by linearized return maps, is the orbit zeta function ([`orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/OrbitTorusCount.html#TauCeti.SmoothMappingTorus.orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus)).
- **Taubes's area inequality** — if the cutoff current has area at most −a, there are no large-parameter solutions once r > 2K²/a² ([`le_two_mul_sq_div_sq_of_integral_inner_kahlerForm_le_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/CutoffArea.html#TauCeti.SeibergWitten.le_two_mul_sq_div_sq_of_integral_inner_kahlerForm_le_neg)).

### Notable definitions and infrastructure

- **Fold bifurcations in Banach spaces** — at a fold point of a one-parameter family, a pair of zeros with opposite orientations is born or dies: the local model for the ordinary births and deaths of Layer 3 ([`exists_mem_nhds_setOf_apply_eq_zero_eq_pair_of_isDetLineCoherentOn`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Bifurcation/Fold.html#TauCeti.exists_mem_nhds_setOf_apply_eq_zero_eq_pair_of_isDetLineCoherentOn)).
- **The incidence sign of point constraints** — the complex sign of a Cauchy–Riemann operator's canonical orientation relative to evaluation at points. On a line bundle of degree d with index at least 2(d + 1) the constraints are automatically regular, as Layer 1's point insertions need ([`incidenceSign`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/Sobolev/CauchyRiemann/Incidence.html#TauCeti.IsRealCauchyRiemannOperator.incidenceSign)).
- **Torsion labels of closed orbits** — H₁(Y_φ; ℤ) is the coinvariants of φ_* times ℤ, and closed orbits of the same period share a class exactly when their torsion labels agree, so Layer 11 can keep torsion labels separate ([`torsionLabel`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/Instances/MappingTorus/ClosedOrbit/TorsionLabel/Basic.html#TauCeti.SmoothMappingTorus.torsionLabel)).

### Roadmap coverage

- **Layers 0–8, 10 and 11 are partial.**
  - **Layer 0** has the symbol algebra and an elliptic path from δ₀ to δ_ω of constant index, but no orientation transport.
  - **Layers 1–3** have the weight and count algebra, adjunction, Gromov's finiteness, regular point constraints and the fold model. They lack actual normal operators, count-admissible J, the compactness adapter and the fixed-J count.
  - **Layer 4** lacks only the smooth equivalence with Sym^mℂ and the comparison with the affine model.
  - **Layer 5** has the coarse pointwise, L² and L¹ bounds and zero localization. Monotonicity and the Hermitian barrier, now including zeros of α, hold only in flat models. The global canonical connection, derivative bounds and the Hermitian theorem on compact families are missing.
  - **Layer 6** has charge limits, the area inequality and the Euler class as dual to a section's zero cycle, but no curve reconstruction or line recovery.
  - **Layers 7–8** have reduction tools, disc families, cone-defect estimates, and graft and coercivity estimates in the flat normal model, but no physical graft, uniform inverse or exhaustiveness.
  - **Layer 10** has the suspension's canonical class and the intersection form, but no product support or wall application.
  - **Layer 11** has the block-J count and torsion labels. It lacks actual orbit-torus normal operators, the canonical-to-Wang comparison and generic-to-block localization.
- **Layer 9 is untouched.**

## The frontier

- **The Hermitian curvature theorem (Layer 5).** Move the Hermitian barrier from flat limits to compact families; the refined anti-self-dual bound then follows from the general bound already proved, opening the current's mass bound.
- **Smooth vortex moduli (Layer 4).** Assemble the smooth transitions between slice charts and prove the smooth equivalence of the quotient with Sym^mℂ.
- **Orientation transport (Layer 0).** With the index constant along δ_t, transport the complex orientation of δ_ω to δ₀ and on to the homology orientation.
- **Orbit-torus labels (Layers 2 and 11).** Identify the orbit tori's normal operators with the periodic monodromy models, so that the zeta identity holds for determinant labels, then compare the canonical and Wang orientations.
- **The physical inverse construction (Layers 7–8).** Carry the graft and coercivity from the flat model to the actual tube, prove confinement and the compressed inverse, then use Lyapunov–Schmidt reduction for recovery.
