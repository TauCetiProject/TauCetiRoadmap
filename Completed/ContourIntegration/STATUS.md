<!--tauceti-status:v1 {"roadmap":"ContourIntegration","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"only extensions beyond the pinned scope: accumulation-free singular sets, on-contour essential singularities, and general absolutely continuous curves","state":"done"}],"readme_sha":"ae796dd51cdfdf5aa6753022b6161f50013b7282f20a8dcf6e6371b4362ea0f1","roadmap":"ContourIntegration","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: ContourIntegration

This file documents the status of the ContourIntegration roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Hungerbühler–Wasem summit and all four layers beneath it are established, for single curves and for finite integral contour cycles. What remains is generalisation beyond the roadmap's pinned scope, of which two pieces have landed: off-curve singularities need not be poles, and curves may stop at finitely many points.

### Named results

- **[The Hungerbühler–Wasem generalized residue theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/HungerbuhlerWasem.html#TauCeti.Contour.hungerbuhlerWasem_residueTheorem)**: a null-homologous closed piecewise-`C¹` immersion may run through a finite singular set. Under conditions (A′) and (B), the principal value of the integral is `2πi` times the residue sum, weighted by generalized winding numbers. Meromorphy is needed only at the singularities on the curve. The theorem also holds [for cycles](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/HungerbuhlerWasem.html#TauCeti.Contour.Cycle.hungerbuhlerWasem_residueTheorem), and when every on-curve pole is simple it needs [no extra conditions](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/HungerbuhlerWasem.html#TauCeti.Contour.Cycle.hungerbuhlerWasem_residueTheorem_of_simple_poles). It extends to [cycles of piecewise-`C¹` curves whose derivative vanishes at finitely many points](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/HungerbuhlerWasem.html#TauCeti.Contour.Cycle.hungerbuhlerWasem_residueTheorem_of_isPiecewiseC1On), provided the unit tangent has one-sided limits there. With simple poles this form, too, [needs no further conditions](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/HungerbuhlerWasem.html#TauCeti.Contour.Cycle.hungerbuhlerWasem_residueTheorem_of_isPiecewiseC1On_of_simple_poles).

- **[Hungerbühler–Wasem Proposition 2.2](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Crossing/ImmersionDecomposition.html#TauCeti.Contour.IsPwC1ImmersionOn.exists_crossingDecomposition)**: a closed piecewise-`C¹` immersion splits into an avoiding curve and finitely many model sectors. Its winding number about a point is therefore an integer plus the crossing angles divided by `2π`.

- **[Hungerbühler–Wasem Proposition 2.3](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Analysis/Contour/Winding/RealIntegral/OnCurve.html#TauCeti.Contour.windingNumber_eq_real_integral_of_closed_interior_crossings)**: at interior crossings with one-sided `C^{1,1}` control, the real winding integrand is bounded and integrable in the ordinary sense, and it computes the generalized winding number.

- **[The homology Cauchy theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/HomologyCauchy.html#TauCeti.Contour.homologyCauchyTheorem)**: a holomorphic function integrates to zero along a closed absolutely continuous curve that is null-homologous in its domain. Proved by Dixon's argument, it comes with the [homology-form Cauchy integral formula](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/HomologyCauchy.html#TauCeti.Contour.cauchyIntegralFormula_nullHomologous).

- **[The classical residue theorem for cycles](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Residue/Cycle.html#TauCeti.Contour.Cycle.classicalResidueTheorem_nullHomologous)**: when a null-homologous cycle avoids a finite singular set, its integral is `2πi` times the residue sum weighted by integer winding numbers. The [argument principle](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Argument/Cycle.html#TauCeti.Contour.argumentPrinciple_nullHomologous) follows in the same generality.

### Notable definitions and infrastructure

- **[The generalized winding number](https://taucetiproject.github.io/TauCeti/docs/TauCeti/Analysis/Contour/Winding/Number/Basic.html#TauCeti.Contour.windingNumber)** is defined by a Cauchy principal value, so it also makes sense for points on the curve. This lets the summit weight on-contour residues by angles over `2π`.

- **[Contour cycles](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cycle/Basic.html#TauCeti.Contour.Cycle)** are finite `ℤ`-combinations of closed absolutely continuous curves. Integration, principal values, winding numbers and null-homology all extend additively to them, so curve-level theorems can be restated for cycles.

- **Reparametrization and arclength.** A monotone or antitone absolutely continuous change of parameter preserves [principal values](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/Cauchy/PrincipalValue/Reparam.html#TauCeti.Contour.HasCauchyPV.comp), contour integrals and winding numbers, and the summit [transfers along it](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/HungerbuhlerWasem.html#TauCeti.Contour.hungerbuhlerWasem_residueTheorem_comp). The [arclength factorization](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MetricDerivative/ConstantSpeed.html#AbsolutelyContinuousOnInterval.arclength_factorization) writes every absolutely continuous curve in this form, with its natural parameterization on the outside. For a planar curve that stops, that parameterization is [a piecewise-`C¹` immersion](https://taucetiproject.org/docs/TauCeti/Analysis/Contour/PwC1ImmersionOn/Arclength.html#TauCeti.IsPiecewiseC1On.isPwC1ImmersionOn_naturalParameterization).

### Roadmap coverage

Layers 0 and 1 are done. The winding number's off-curve properties, the model sector, the finite-crossing decomposition and the on-curve real-integral formula are all present. Layers 2 and 3 are done: residues (available at any isolated singularity, as a circle integral), the argument principle, and the classical residue and homology Cauchy theorems. These come in curve, cycle and star-shaped forms, for absolutely continuous curves. Layer 4 is done in the pinned form, for one curve and for cycles. It goes beyond that form in two ways: singularities off the curve may be of any isolated kind, and curves, alone or in cycles, may stop at finitely many points. The worked examples are realised, including the half-residue and the Dirichlet integral.

## The frontier

- **The summit on wider curves.** The classical backbone accepts absolutely continuous curves. The Hungerbühler–Wasem theorem accepts curves that factor through a piecewise-`C¹` immersion, which covers piecewise-`C¹` curves with finitely many stationary points. The arclength factorization exists for every absolutely continuous curve. What is missing is a proof that its outer factor is a piecewise-`C¹` immersion satisfying (A′) and (B) beyond the stopping-curve case.

- **Paper-level singularities.** The summit still treats a finite singular set and requires poles where the curve meets it. The paper's accumulation-free singular sets and its locally straight essential singularities on the contour lie beyond the current statement.

- **The valence formula.** The contour engine supplies the on-boundary winding weights, an argument principle, and a piecewise-`C¹` certificate for the fundamental-domain boundary. The formula itself belongs to the Modular Forms roadmap.

- **Cycle-level geometry.** Propositions 2.2 and 2.3 are stated for one closed immersion only. No cycle-level versions, and no versions for curves that stop, are established here.

- **Signed-curvature packaging.** The crossing value of the real integrand is given explicitly as `(ẋÿ − ẏẍ)/(2(ẋ² + ẏ²))`, under a `C²` hypothesis, as the roadmap intends. No general signed-curvature API is identified to express it through.
