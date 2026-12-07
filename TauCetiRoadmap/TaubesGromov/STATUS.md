<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"orientation transport along the δ_ω–δ₀ path for manifold operators, Spinc conjugation and the convention comparison","state":"partial"},{"id":"Layer 1","remaining":"actual embedded normal operators, count-admissible J and geometric multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"four-twist determinant labels for actual curves and their cover comparisons","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter for Taubes windows, the geometric good-curve theorem and the fixed-J weighted count","state":"partial"},{"id":"Layer 4","remaining":"smooth quotient equivalence with Sym^m C and the comparison of smooth vortex orbits with the affine Sobolev model","state":"partial"},{"id":"Layer 5","remaining":"global canonical connection, anti-self-dual and derivative bounds, Hermitian curvature theorem and monotonicity on compact families","state":"partial"},{"id":"Layer 6","remaining":"curve reconstruction, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"physical graft, confinement, all-frequency compressed inverse, uniform estimates and finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"product Spinc support, smooth integral pullback, empty neighbourhoods and full wall application","state":"partial"},{"id":"Layer 11","remaining":"orbit-torus normal operators matched to return-map labels, canonical-to-Wang orientation and generic-to-block count localization","state":"partial"}],"readme_sha":"0744753e32eb7007baa54d3de40f6d393742de451aba57fd0552dcba1de0f5b3","roadmap":"TaubesGromov","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Taubes's plane-vortex classification and index theorem are proved. Taubes's coarse forward bounds, including the L¹ defect bound, hold for actual solutions. At a block structure, the weighted count of orbit tori is now the orbit zeta function. Layer 9, the equality SW = Gr, is untouched; every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors, and their quotient is homeomorphic to Sym^mℂ, including collisions ([`framedVortexModuliHomeomorph`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Moduli/Topology.html#TauCeti.Vortex.framedVortexModuliHomeomorph)).
- **Taubes's index theorem for plane vortices** — the gauge-fixed deformation operator is Fredholm and onto, with real index 2m ([`index_sobolevGaugeFixedOperator_eq_two_mul`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/Index.html#TauCeti.Vortex.index_sobolevGaugeFixedOperator_eq_two_mul)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r), the β and self-dual curvature bounds, and the L¹ defect bound r∫|1 − |χ|²| ≤ C. The constants come from stated geometric hypotheses ([`norm_sq_le_one_add_div_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/SolutionBounds.html#TauCeti.SeibergWitten.norm_sq_le_one_add_div_of_diracOperator_eq_zero), [`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero)).
- **The orbit-torus count is the orbit zeta function** — take a block J on the suspension of a surface diffeomorphism that is nondegenerate at every period. The weighted count of orbit-torus configurations, labelled by the linearized return maps, is the orbit zeta function, an integral Euler product ([`orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/OrbitTorusCount.html#TauCeti.SmoothMappingTorus.orbitZeta_eq_mapRingHom_configurationCountSeries_range_orbitTorus); https://git.taucetiproject.org/taucetiproject/tauceti/pulls/12430).
- **Taubes's area inequality** — if the cutoff current has area at most −a, there are no large-parameter solutions once r > 2K²/a² ([`le_two_mul_sq_div_sq_of_integral_inner_kahlerForm_le_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/CutoffArea.html#TauCeti.SeibergWitten.le_two_mul_sq_div_sq_of_integral_inner_kahlerForm_le_neg)).

### Notable definitions and infrastructure

- **Differentiated weighted vortex estimates** — right inverses, kernel projections and their adjoints obey exponentially weighted bounds for parameter derivatives of every order over compact divisor windows. Moving-vortex gluing needs them ([`exists_forall_norm_exp_mul_smul_iteratedDeriv_orthogonalRightInverse_le_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/ParameterDerivative/Divisor.html#TauCeti.Vortex.exists_forall_norm_exp_mul_smul_iteratedDeriv_orthogonalRightInverse_le_of_isCompact)).
- **Lyapunov–Schmidt reduction with Schur complements** — near a solution of the fast equation, zeros reduce to zeros of a section on parameters. The derivative of that section is a Schur complement with the same index, the framework for Layer 7's finite reduction ([`eventually_apply_eq_zero_iff_of_injective_prod`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/LyapunovSchmidt.html#TauCeti.eventually_apply_eq_zero_iff_of_injective_prod)).
- **Periodic operators with monodromy** — w′ − Mw on a flat bundle over the circle satisfies a Fredholm alternative, and its orientation sign is sign det(Q − Ψ(d)). These operators model the normal return operators of the orbit tori ([`sign_detLineEndEquiv_detLineMonodromyLinearOperatorEquiv`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Periodic/Monodromy.html#TauCeti.sign_detLineEndEquiv_detLineMonodromyLinearOperatorEquiv)).

### Roadmap coverage

- **Layers 0–8, 10 and 11 are partial.**
  - **Layer 0** has the symbol and orientation algebra. It also has ellipticity of the deformation path from δ₀ to δ_ω on sections, but no orientation transport for the manifold operators.
  - **Layers 1–3** have the weight and count algebra, the adjunction identity and [Gromov's finiteness](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/EmbeddedCurve/Finiteness.html#TauCeti.SmoothTwoForm.Tames.finite_setOf_embeddedCurveClass_abs_closedFormHomologyPeriod_le) of embedded-curve classes below an area bound. They lack actual normal operators, count-admissible J, the stable-map compactness adapter and the fixed-J count.
  - **Layer 4** lacks only the smooth equivalence with Sym^mℂ and the comparison with the affine model.
  - **Layer 5** has the coarse pointwise, L² and L¹ bounds, uniform zero localization under stated pointwise inequalities, and the defect monotonicity inequality and Hermitian curvature barrier in flat models only. It lacks the global canonical connection, the anti-self-dual and derivative bounds, and the Hermitian curvature theorem on compact families.
  - **Layer 6** has charge limits and the area inequality, but no curve reconstruction.
  - **Layers 7–8** have flat models, reduction tools, disc families and cone-defect estimates. They have no physical graft, uniform inverse or exhaustiveness.
  - **Layer 10** has the canonical class of the suspension and the intersection form, but no product support or wall application.
  - **Layer 11** has the block-J count. It lacks the actual normal operators of the orbit tori, the canonical-to-Wang orientation comparison and generic-to-block localization.
- **Layer 9 is untouched.**

This window's extract omits a few declarations.

## The frontier

- **Orbit-torus labels (Layers 2 and 11).** Identify the orbit tori's normal operators with the periodic monodromy models, so that the zeta identity holds for determinant labels rather than return-map labels; then compare the canonical and Wang orientations.
- **Smooth vortex moduli (Layer 4).** Assemble the smooth transitions between slice charts and prove the smooth equivalence of the quotient with Sym^mℂ.
- **Forward estimates on the actual geometry (Layer 5).** Construct A₀ and u₀ globally, move monotonicity and the Hermitian curvature barrier from flat models to compact families, and prove the anti-self-dual and derivative bounds.
- **Geometric curves and counts (Layers 1, 3 and 6).** Combine finiteness with stable-map compactness for §3.1, reconstruct curves with integral labels from the charge limits, and define the fixed-J count.
- **The physical inverse construction (Layers 7–8).** Build the vortex graft, prove confinement and the all-frequency compressed inverse, then use the Lyapunov–Schmidt framework for recovery and local degrees.
