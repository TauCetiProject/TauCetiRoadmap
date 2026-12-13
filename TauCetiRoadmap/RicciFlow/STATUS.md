<!--tauceti-status:v1 {"roadmap":"RicciFlow","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1","ts":"2026-12-12T21:15:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Lie derivative of two-tensors and the pullback-variation formula, volume-normalized flow, Sym² subbundle with rank and frames","state":"partial"},{"id":"Layer 2","remaining":"parabolic section spaces, Schauder and quasilinear theory, gauge-fixed equation, short-time existence and uniqueness","state":"partial"},{"id":"Layer 3","remaining":"maximal flow, Shi derivative estimates, continuation and blow-up of |Rm|","state":"untouched"},{"id":"Layer 4","remaining":"Q-equation for the moving-frame curvature operator, convex-bundle tensor maximum principle, strict-inward improvement","state":"partial"},{"id":"Layer 5","remaining":"Q-invariance of the n = 3 Ricci cone and transversality of C(s), the Böhm–Wilking pinching path, PIC preservation, deformed PIC2 family","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"4233bf972d18877983f6ec80e19fd6cc63a7a9c86ddd6153a97b73a2ff0a2592","roadmap":"RicciFlow","to_sha":"73bedd1e65d124ebe1d7c604c8c39b36bbcce7d1"}-->
# Status: RicciFlow

This file documents the status of the RicciFlow roadmap up until `73bedd1` (2026-12-12T21:15:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's algebra is far along. The curvature four-tensor, the reaction tensor `Q` with its ordered eigenvalues, the basic cones, the dimension-three pinching family, the Böhm–Wilking deformation and the quarter-pinching-to-PIC2 step are all proved. Layers 1 and 4 have explicit Ricci flows and the scalar, Ricci, Riemann and volume evolution equations. The analytic core has not begun: there is no short-time existence, no tensor maximum principle, no Shi estimate and no sphere theorem.

### Named results

- **Strict quarter pinching gives interior PIC2.** If the sectional curvatures lie in `[a, b]` with `0 < a` and `b < 4a`, then the curvature tensor lies strictly inside PIC2, and on compact manifolds this holds with a uniform margin. This is milestone 5.6 ([`pic2Expression_pos_of_strict_quarterPinching`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/QuarterPinching.html#TauCeti.FourTensor.IsAlgebraicCurvature.pic2Expression_pos_of_strict_quarterPinching)).
- **Böhm–Wilking, Proposition 3.2.** Applying the deformation `ℓ_(a,b)` to a `Q`-invariant, Ricci-nonnegative cone that contains the plane curvatures gives a cone that is again `Q`-invariant ([`isReactionInvariant_image_boehmWilkingDeformation`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Reaction/DeformedCone.html#TauCeti.FourTensor.isReactionInvariant_image_boehmWilkingDeformation)).
- **Nagumo's criterion for the reaction ODE.** A closed convex set of four-tensors is invariant under `R' = Q(R)` exactly when `Q` lies in its positive tangent cone at each of its points. This is the test every cone in Layers 5–6 must pass ([`isReactionInvariant_iff_forall_mem_posTangentConeAt`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Reaction/ODE.html#TauCeti.FourTensor.isReactionInvariant_iff_forall_mem_posTangentConeAt)).
- **The round-ray limit of the Ricci pinching cones.** In dimension at most three, the tensors lying in every `C(s) = {Ric ≥ (s/n) Scal}` with `s < 1` are exactly the nonnegative multiples of the constant-curvature tensor ([`forall_mem_ricciPinchingCone_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/RicciPinching.html#TauCeti.FourTensor.forall_mem_ricciPinchingCone_iff)).
- **Scalar curvature evolution.** Under Ricci flow, `∂ₜ Scal = Δ Scal + 2|Ric|²`. ([`hasDerivAt_scalarCurvature_of_ricciFlow`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Evolution.html#TauCeti.Manifold.ContMDiffNondegenerateMetricFamily.hasDerivAt_scalarCurvature_of_ricciFlow)).

### Notable definitions and infrastructure

- **The curvature four-tensor of a metric.** It is proved algebraic for metric-compatible, torsion-free connections, so pointwise cone conditions can speak about manifolds ([`curvatureFourTensor`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/FourTensor/Basic.html#CovariantDerivative.curvatureFourTensor)).
- **The reaction tensor.** `Q` is basis independent and preserves the Bianchi submodule. In operator form it equals `2(R² + R#)`, the form the Böhm–Wilking computations use ([`reactionTensor`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Reaction/Basic.html#TauCeti.FourTensor.reactionTensor)).
- **The curvature cones.** The nonnegative and 2-nonnegative curvature-operator, sectional, Ricci, scalar, PIC and PIC2 cones come with their inclusions, salience where it holds, and nonempty interior. In dimension three, the 2-nonnegative cone is shown to equal the Ricci-nonnegative cone. Membership can also be read off the [ordered eigenvalues](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Eigenvalues.html#TauCeti.FourTensor.curvatureOperatorEigenvalues) of the curvature operator ([`pic2Cone`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Isotropic/Cone.html#TauCeti.FourTensor.pic2Cone)).

### Roadmap coverage

- **Layer 5** is the most advanced. 5.1, 5.2 and 5.6 are done. 5.3 has its cones, salience, interiors, inclusions, the dimension-three equality and the family `C(s)` with its round-ray endpoint. It lacks `Q`-invariance of the dimension-three cone and the strict transversality of `C(s)`. 5.4 has the discrepancy formula and Proposition 3.2, but not the concatenated pinching path. 5.5 lacks PIC preservation itself and the deformed PIC2 family.
- **Layer 4** has the scalar, Ricci, Riemann and volume evolution equations, a Ricci moving-frame transport, scalar comparison on closed manifolds and all of the 4.3 ODE API. It lacks the `Q`-equation for the transported curvature, the convex-bundle tensor maximum principle and strict-inward improvement.
- **Layer 1** is partial. It has smooth metric families and the 1.2 variations, including differentiation of integrals with the volume term. It also has the scaling laws and the 1.4 examples. It lacks the Lie derivative of two-tensors with the pullback-variation formula, the volume-normalized flow, and the `Sym²T*M` subbundle.
- **Layer 2** has only the DeTurck vector field. **Layers 3, 6, 7 and 8** are untouched. Layer 3 has chart bounds on curvature derivatives from metric jets, but no Shi estimate.

## The frontier

- **`Q`-invariance of the dimension-three Ricci cone (5.3).** [Hamilton's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/ThreeDimensional.html#TauCeti.FourTensor.IsAlgebraicCurvature.ricci_reactionTensor_apply_self_nonneg_of_ricci_apply_self_eq_zero) at Ricci-null vectors and Nagumo's criterion are both in place. What remains is to combine them, and then to prove strict transversality of `C(s)` for `0 < s < 1` from its eigenvalue polynomial.
- **PIC preservation (5.5).** This needs the Brendle–Schoen boundary inequality for `Q` on PIC. The step from PIC preservation to PIC2 preservation already exists.
- **The curvature-operator evolution in a moving frame (4.1).** The frame transport exists. What remains is to show that the transported curvature satisfies `D_t Rop = Δ Rop + Q(Rop)`.
- **The tensor maximum principle (4.2).** It must show that ODE invariance of a closed convex, transport-invariant fibre set implies preservation under the heat system.
- **Short-time existence (Layer 2).** The parabolic section spaces on bundles, together with the Schauder and quasilinear theory, have not begun. They depend on PDE Lane F and PseudodifferentialOperators P5.
