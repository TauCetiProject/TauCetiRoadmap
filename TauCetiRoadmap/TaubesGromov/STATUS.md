<!--tauceti-status:v1 {"roadmap":"TaubesGromov","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883","ts":"2026-12-09T17:58:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"orientation transport along δ_t for non-Kähler forms and to the harmonic model, Spinc conjugation and the convention comparison","state":"partial"},{"id":"Layer 1","remaining":"actual embedded normal operators beyond the trivial line over a torus, count-admissible J and geometric multiplicity restrictions","state":"partial"},{"id":"Layer 2","remaining":"four-twist determinant labels for actual curves, including twisted normal operators of orbit tori","state":"partial"},{"id":"Layer 3","remaining":"stable-map compactness adapter, generic inputs to the good-curve theorem, the fixed-J count and curve-path bifurcations","state":"partial"},{"id":"Layer 4","remaining":"comparison of smooth framed vortex orbits with the affine Sobolev model","state":"partial"},{"id":"Layer 5","remaining":"global canonical connection A₀, derivative bounds, the barrier remainder bound and the Hermitian theorem on compact families","state":"partial"},{"id":"Layer 6","remaining":"curve reconstruction, integral line recovery, bad-class vanishing and point cutdowns","state":"partial"},{"id":"Layer 7","remaining":"graft and confined-limit classification on the actual tube, all-frequency compressed inverse, uniform estimates and finite reduction","state":"partial"},{"id":"Layer 8","remaining":"exhaustiveness, constrained count, determinant comparison and universal divisor line","state":"partial"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","remaining":"product Spinc support, smooth integral pullback, empty neighbourhoods and full wall application","state":"partial"},{"id":"Layer 11","remaining":"actual orbit-torus normal operators, canonical-to-Wang orientation, block localization, deformation comparison for degenerate return maps","state":"partial"}],"readme_sha":"0744753e32eb7007baa54d3de40f6d393742de451aba57fd0552dcba1de0f5b3","roadmap":"TaubesGromov","to_sha":"2843bb3f0450e701334fe1dddc734c847d207883"}-->
# Status: TaubesGromov

This file documents the status of the TaubesGromov roadmap up until `2843bb3` (2026-12-09T17:58:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Taubes's vortex theory is proved: classification, smooth moduli space and index theorem. So are his coarse bounds, the good-curve theorem under regularity hypotheses, and the block-J orbit-torus zeta identity. Layer 9, SW = Gr, is untouched. Every other layer is partial.

### Named results

- **Taubes's classification of plane vortices** — framed degree-m vortices are classified by their zero divisors, and their moduli space is diffeomorphic to Sym^mℂ, collisions included. The deformation operator is onto with index 2m ([`vortexModuliDiffeomorphSym`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Vortex/FramedGauge/SmoothDivisor.html#TauCeti.Vortex.SobolevFieldSpace.vortexModuliDiffeomorphSym)).
- **Taubes's coarse bounds for solutions** — on a closed manifold, solutions satisfy |χ|² ≤ 1 + O(1/r) and Taubes's curvature, L¹ and L² bounds ([`mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/LargeParameter/DefectBound.html#TauCeti.SeibergWitten.mul_integral_abs_one_sub_norm_sq_le_of_diracOperator_eq_zero)).
- **The good-curve structure theorem** — a positive cycle in a good class through d(e)/2 points consists of embedded curves, and only tori repeat. Regularity, nonnegative intersections and the point count on each curve are assumed ([`isGoodCycle_of_linearCombination_eq`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/RawCycle.html#TauCeti.isGoodCycle_of_linearCombination_eq)).
- **The orbit-torus count is the orbit zeta function** — for a block J on the suspension of a surface diffeomorphism nondegenerate at every period, the count of orbit tori with return-map labels is the orbit zeta function, pushed forward from H₁(Y_φ) ([`mapRingHom_configurationCountSeries_range_orbitTorus_eq_mapRingHom_orbitZeta`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/Manifold/Suspension/Cross/Zeta.html#TauCeti.SmoothMappingTorus.mapRingHom_configurationCountSeries_range_orbitTorus_eq_mapRingHom_orbitZeta)).
- **Taubes's operator on a Kähler surface** — when ω is Kähler, δ_ω equals the Atiyah–Hitchin–Singer operator δ₀. Its kernel is H¹, and b₁ is even and b₂⁺ odd ([`complexDeformationOperator_eq_asdDeformationOperator`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ComplexDeformation/Kahler.html#TauCeti.SeibergWitten.complexDeformationOperator_eq_asdDeformationOperator)).

### Notable definitions and infrastructure

- **The deformation path of Layer 0** — every δ_t from δ₀ to δ_ω has index b₁ − b₀ − b₂⁺ and a Hodge decomposition. The complex orientation of δ_ω is to be transported along it ([`index_deformationHomotopy`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ComplexDeformation/Index.html#TauCeti.SeibergWitten.index_deformationHomotopy)).
- **Normal operators on a torus in coefficient form** — every real Cauchy–Riemann operator on the trivial line over a torus is ∂̄ + ν + μ conj. Its determinant sign is therefore the torus model's ([`apply_eq_torusCauchyRiemannOperator`](https://taucetiproject.org/docs/TauCeti/Geometry/Symplectic/JHolomorphic/Normal/Torus/Coefficient.html#TauCeti.IsRealCauchyRiemannOperator.apply_eq_torusCauchyRiemannOperator)).
- **Confined blow-ups are vortices** — rescaled limits of large-parameter solutions near confined zeros are pulled-back plane vortices up to gauge. So far proved only on flat ℂ × ℂ ([`exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/SeibergWitten/ZeroSet/ConfinedBlowUp.html#TauCeti.SeibergWitten.exists_strictMono_vortex_tendstoLocallyUniformly_radialGauge_rescale_of_family)).

### Roadmap coverage

- **Layers 0–8, 10 and 11 are partial.**
  - **Layer 0** has the symbol algebra, the index and Hodge decomposition along δ_t (constant on a Kähler surface) and the transport across a regular crossing. Missing are the transport along δ_t for general ω, charge conjugation and the convention comparison.
  - **Layers 1–3** have the weight and count algebra, adjunction, self-intersection as an Euler number and Gromov's finiteness. They also have the torus-model twist signs and the good-curve theorem from hypotheses. Missing are actual normal operators beyond the trivial line over a torus, count-admissible J, the compactness adapter and the fixed-J count.
  - **Layer 4** lacks only the comparison of smooth vortex orbits with the affine model.
  - **Layer 5** has the coarse bounds, zero localization, the projected equations and the barrier identity with its refined F⁻ bound. It lacks A₀, the remainder bound and the Hermitian theorem on compact families.
  - **Layer 6** has charge limits and compactness and positivity of currents, but no curve reconstruction.
  - **Layers 7–8** have reduction tools, the slow equation along a moving divisor, and flat-model graft and confined-limit results. They lack the physical graft, the uniform inverse and exhaustiveness.
  - **Layer 10** has the suspension's canonical class, isotropic orbit tori, the intersection form and a complex positive frame for ker δ_ω under a block J. Product support and the wall application are missing.
  - **Layer 11** has the zeta identity over H₁(Y_φ), and count invariance under period doubling, resonant and transcritical bifurcations and, with a sign hypothesis, saddle-node births. It lacks actual orbit-torus normal operators, the canonical-to-Wang comparison and the deformation argument for degenerate maps.
- **Layer 9 is untouched.**

## The frontier

- **Orbit-torus labels (Layers 2 and 11).** Identify the normal operators of orbit tori in a suspension, twisted ones included, with ∂̄ + ν + μ conj. The zeta identity and the bifurcation invariances would then hold for determinant labels.
- **Orientation transport (Layer 0).** Transport the complex orientation of δ_ω along δ_t to δ₀ for a non-Kähler symplectic form, then on to the homology orientation.
- **Vortex orbits in the affine model (Layer 4).** Put every smooth framed vortex orbit into the affine Sobolev model, handling the 1/|z| phase tail.
- **The Hermitian curvature theorem (Layer 5).** Bound the barrier remainder, run the maximum-principle argument on compact families and build A₀.
- **The fixed-J count (Layer 3).** Derive the good-curve hypotheses from a count-admissible J, prove the compactness adapter and define Gr_J.
