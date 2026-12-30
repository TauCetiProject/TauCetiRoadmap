<!--tauceti-status:v1 {"roadmap":"ContourIntegration","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac","ts":"2026-12-26T16:54:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"only extensions: Props 2.2 and 2.3 for cycles and for curves that stop","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"only extensions beyond the pinned scope: accumulation-free singular sets, on-contour essential singularities, and general absolutely continuous curves","state":"done"}],"readme_sha":"ae796dd51cdfdf5aa6753022b6161f50013b7282f20a8dcf6e6371b4362ea0f1","roadmap":"ContourIntegration","to_sha":"7e5df5431275b4b4a2ed2abb835344a65ddb57ac"}-->
# Status: ContourIntegration

This file documents the status of the ContourIntegration roadmap up until `7e5df54` (2026-12-26T16:54:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Hungerbühler–Wasem summit and all four layers beneath it are established, for single curves and for finite integral contour cycles. What remains is generalisation beyond the pinned scope, some of which has already landed.

### Named results

- **[The Hungerbühler–Wasem generalized residue theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/HungerbuhlerWasem.html#TauCeti.Contour.hungerbuhlerWasem_residueTheorem)** — a null-homologous closed piecewise-`C¹` immersion may run through a finite singular set, and under conditions (A′) and (B) the principal value of the integral is `2πi` times the residue sum, weighted by generalized winding numbers. It holds [for cycles](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/HungerbuhlerWasem.html#TauCeti.Contour.Cycle.hungerbuhlerWasem_residueTheorem), and for [cycles of curves whose derivative vanishes at finitely many points](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/HungerbuhlerWasem.html#TauCeti.Contour.Cycle.hungerbuhlerWasem_residueTheorem_of_isPiecewiseC1On), provided the unit tangent has one-sided limits there.

- **[Hungerbühler–Wasem Proposition 2.2](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Crossing/ImmersionDecomposition.html#TauCeti.Contour.IsPwC1ImmersionOn.exists_crossingDecomposition)** — a closed piecewise-`C¹` immersion splits into a curve that avoids the point and finitely many model sectors. Its winding number about the point is therefore an integer plus the crossing angles divided by `2π`.

- **[Hungerbühler–Wasem Proposition 2.3](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Winding/RealIntegral/OnCurve.html#TauCeti.Contour.windingNumber_eq_real_integral_of_closed_interior_crossings)** — at interior crossings with one-sided `C^{1,1}` control, the real winding integrand is bounded and integrable in the ordinary sense, and it computes the generalized winding number. At a crossing it [tends to half the signed curvature times the speed](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Winding/CrossingValue/Curvature.html#TauCeti.Contour.tendsto_realWindingIntegrand_at_crossing_of_hasDerivAt_deriv) once the curve has a second derivative there and its velocity is nonzero.

- **[The homology Cauchy theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/HomologyCauchy.html#TauCeti.Contour.homologyCauchyTheorem)** — a holomorphic function integrates to zero along a closed absolutely continuous curve that is null-homologous in its domain. The proof is Dixon's argument, which also gives the homology form of the Cauchy integral formula.

- **[The argument principle for null-homologous cycles](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Argument/Cycle.html#TauCeti.Contour.argumentPrinciple_nullHomologous)** — `(2πi)⁻¹ ∮ f'/f` counts zeros minus poles, with multiplicity and winding number. It rests on the [classical residue theorem for cycles](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Residue/Cycle.html#TauCeti.Contour.Cycle.classicalResidueTheorem_nullHomologous). When zeros lie on the contour, the principal-value form weights them by generalized winding numbers, and it holds [for cycles of curves that stop](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/Argument.html#TauCeti.Contour.Cycle.hasCauchyPV_logDeriv_nullHomologous_of_isPiecewiseC1On).

### Notable definitions and infrastructure

- **[The generalized winding number](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Winding/Number/Basic.html#TauCeti.Contour.windingNumber)** is defined by a Cauchy principal value, so it makes sense for points on the curve as well. Off the curve it is [invariant under continuous homotopies avoiding the point](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Winding/Number/Homotopy.html#TauCeti.Contour.windingNumber_eq_of_homotopy) and equals the degree of the direction loop.

- **[Contour cycles](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/Basic.html#TauCeti.Contour.Cycle)** are finite `ℤ`-combinations of closed absolutely continuous curves. Integrals, principal values and winding numbers extend additively to them.

- **Evaluating index integrals.** A [slit-plane logarithmic FTC](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/LogDerivFTC.html#TauCeti.Contour.integral_index_eq_log_sub_log) evaluates `∫ γ'/(γ − s)` as a difference of principal logarithms, by comparison with a curve that avoids the cut. The explicit winding computations, including the modular boundary values, are built on it.

### Roadmap coverage

All five layers are done. Layers 0 and 1 cover the winding number off the curve, including integrality, homotopy invariance and the degree description, then the model sector, the finite-crossing decomposition, and the on-curve real-integral formula with its crossing value. Layers 2 and 3 cover residues at any isolated singularity, the argument principle, and the classical residue and homology Cauchy theorems, in curve, cycle and star-shaped forms for absolutely continuous curves. Layer 4 is done in the pinned form, for one curve and for cycles, and goes beyond it in two directions: singularities off the curve may be of any isolated kind, and curves may stop at finitely many points. The worked examples, including the Dirichlet integral, are realised.

## The frontier

- **The summit on wider curves.** The classical backbone accepts absolutely continuous curves. The summit accepts curves that factor through a piecewise-`C¹` immersion, which covers piecewise-`C¹` curves with finitely many stationary points. Going further would need a proof that the arclength parametrisation of a more general curve is such an immersion and satisfies (A′) and (B).

- **Paper-level singularities.** The summit treats a finite singular set and requires poles where the curve meets it. The current statement does not cover the paper's accumulation-free singular sets or its locally straight essential singularities on the contour.

- **Cycle-level geometry.** Propositions 2.2 and 2.3 are stated only for one closed immersion. A search of the current library finds no versions for cycles or for curves that stop.

- **The valence formula.** The contour engine supplies the on-boundary winding weights and an on-contour argument principle. The formula itself belongs to the Modular Forms roadmap.

- **Signed-curvature packaging.** As the roadmap intends, the crossing value is given by the explicit formula `(ẋÿ − ẏẍ)/(2(ẋ² + ẏ²))`, under a `C²` hypothesis or a second derivative at the crossing. No signed-curvature API has been identified to express it through.
