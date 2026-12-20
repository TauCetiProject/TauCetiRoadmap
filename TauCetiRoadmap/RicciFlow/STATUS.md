<!--tauceti-status:v1 {"roadmap":"RicciFlow","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Sym²T*M subbundle with rank and frames, volume-normalized flow, pullback-variation formula for time-dependent metrics and diffeomorphisms","state":"partial"},{"id":"Layer 2","remaining":"parabolic section spaces, Schauder and quasilinear theory, DeTurck principal part, short-time existence and uniqueness","state":"partial"},{"id":"Layer 3","remaining":"maximal flow, Shi derivative estimates, continuation and blow-up of |Rm|","state":"untouched"},{"id":"Layer 4","remaining":"Q-equation for the moving-frame curvature operator, convex-bundle tensor maximum principle, strict-inward improvement","state":"partial"},{"id":"Layer 5","remaining":"Q-invariance of the 2-nonnegative cone, transversality of C(s), D_b and E_u pieces of the pinching path, PIC preservation, deformed PIC2 family","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"normalized surface flow, potential, Harnack and entropy, uniform bounds, convergence, global quarter-pinched sphere theorem","state":"partial"}],"readme_sha":"4233bf972d18877983f6ec80e19fd6cc63a7a9c86ddd6153a97b73a2ff0a2592","roadmap":"RicciFlow","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: RicciFlow

This file documents the status of the RicciFlow roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's algebra is the most developed part. It has the curvature cones, the reaction tensor `Q`, Böhm–Wilking's Proposition 3.2 and the endpoint of the first pinching piece, and the quarter-pinching-to-PIC2 step. Layers 1, 2, 4 and 8 are partial: explicit flows, evolution equations, the Ricci–DeTurck operator, surface identities and the rigidity of closed shrinking surface solitons. The analytic core has not begun: no short-time existence, no tensor maximum principle, no Shi estimate, no sphere theorem.

### Named results

- **Strict quarter pinching gives interior PIC2.** If the sectional curvatures lie in `[a, b]` with `0 < a` and `b < 4a`, the curvature tensor is strictly inside PIC2, with a uniform margin on compact manifolds ([`pic2Expression_pos_of_strict_quarterPinching`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/QuarterPinching.html#TauCeti.FourTensor.IsAlgebraicCurvature.pic2Expression_pos_of_strict_quarterPinching)).
- **Böhm–Wilking, Proposition 3.2.** Deforming a `Q`-invariant, Ricci-nonnegative cone that contains the plane curvatures by `ℓ_(a,b)` gives a cone that is again `Q`-invariant ([`isReactionInvariant_image_boehmWilkingDeformation`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Reaction/DeformedCone.html#TauCeti.FourTensor.isReactionInvariant_image_boehmWilkingDeformation)).
- **The endpoint of the first Böhm–Wilking piece.** At the endpoint parameters, `ℓ_(a,b)` maps the 2-nonnegative cone into the nonnegative-operator cone, `A_(b_*) ⊆ {R ≥ 0}` ([`image_boehmWilkingDeformation_subset_nonnegCurvatureOperatorCone`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Deformation.html#TauCeti.FourTensor.image_boehmWilkingDeformation_subset_nonnegCurvatureOperatorCone)).
- **Closed shrinking surface solitons are round.** A compact connected gradient shrinking soliton surface has constant positive curvature equal to its shrinking rate ([`hasSectionalCurvatureAt_of_compact_surface_soliton`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Soliton/Surface/Rigidity.html#TauCeti.Manifold.hasSectionalCurvatureAt_of_compact_surface_soliton)).
- **Scalar curvature evolution.** Under Ricci flow, `∂ₜ Scal = Δ Scal + 2|Ric|²` ([`hasDerivAt_scalarCurvature_of_ricciFlow`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/Scalar/Evolution.html#TauCeti.Manifold.ContMDiffNondegenerateMetricFamily.hasDerivAt_scalarCurvature_of_ricciFlow)).

### Notable definitions and infrastructure

- **The reaction ODE and its invariance test.** `Q` is basis independent and has operator form `2(R² + R#)`. [Nagumo's criterion](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Reaction/ODE.html#TauCeti.FourTensor.isReactionInvariant_iff_forall_mem_posTangentConeAt) reduces invariance of a closed convex set under `R' = Q(R)` to a tangent-cone condition, which is the test every cone in Layers 5–6 must pass ([`reactionTensor`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Reaction/Basic.html#TauCeti.FourTensor.reactionTensor)).
- **The curvature cones.** The operator, 2-nonnegative, sectional, Ricci, PIC and PIC2 cones come with their inclusions, salience and interiors. PIC2 contains the nonnegative operators and implies nonnegative sectional curvature, and its nonzero members have positive scalar curvature ([`pic2Cone`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/Isotropic/Cone.html#TauCeti.FourTensor.pic2Cone)).
- **The Ricci–DeTurck tensor.** `−2 Ric + L_W g` is built from the new metric Lie derivative. It is the gauge-fixed operator for short-time existence, and an Einstein family solves it exactly when the initial metric is Einstein ([`ricciDeTurckTensor`](https://taucetiproject.org/docs/TauCeti/Geometry/RicciFlow/DeTurck/Tensor.html#Bundle.ContMDiffRiemannianMetric.ricciDeTurckTensor)).

### Roadmap coverage

- **Layer 5 is partial.** 5.1, 5.2 and 5.6 are done. 5.3 lacks the `Q`-invariance of the 2-nonnegative cone (in dimension three, the Ricci cone) and the strict transversality of `C(s)`. 5.4 has the discrepancy formula, Proposition 3.2 and the `A_(b_*)` endpoint inclusion, but not the `D_b` and `E_u` pieces or the concatenated path. 5.5 has the cone inclusions and Proposition 12's properties, and it lacks PIC preservation and the deformed PIC2 family.
- **Layer 1 is partial.** It has metric families, the 1.2 variations, the metric Lie derivative with its flow formula, parabolic rescaling and time translation, and the 1.4 examples with `L_(grad f) g = 2 Hess f`. It lacks the `Sym²T*M` subbundle, the volume-normalized flow, and the pullback-variation formula for time-dependent metrics and diffeomorphisms.
- **Layer 4 is partial.** It has all the evolution equations, Ricci moving-frame transport and the 4.3 ODE API, but not the `Q`-equation, the tensor maximum principle or strict-inward improvement.
- **Layer 2 is partial.** It has only the DeTurck field and the Ricci–DeTurck tensor.
- **Layer 8 is partial.** It has the surface identity `Ric = (Scal/2) g`, conservation of `∫ Scal` with linear area decay under the unnormalized flow, and soliton rigidity. It lacks the normalized surface flow, the potential, Harnack, the entropy, the uniform bounds and convergence, and the global theorem.
- **Layers 3, 6 and 7 are untouched.**

## The frontier

- **`Q`-invariance of the 2-nonnegative cone (5.3).** This is the missing input that lets Proposition 3.2 make `A_b` invariant. In dimension three it is the Ricci cone, where [Hamilton's inequality](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AlgebraicCurvature/ThreeDimensional.html#TauCeti.FourTensor.IsAlgebraicCurvature.ricci_reactionTensor_apply_self_nonneg_of_ricci_apply_self_eq_zero) and Nagumo's criterion only need combining. Strict transversality of `C(s)` then remains.
- **The rest of the Böhm–Wilking path (5.4).** The `D_b` and `E_u` families still need Lemmas 3.4–3.5, followed by the concatenation from the 2-nonnegative cone to the round ray.
- **PIC preservation (5.5).** This needs the Brendle–Schoen boundary inequality for `Q`. The step from PIC preservation to PIC2 preservation already exists.
- **The `Q`-equation and the tensor maximum principle (4.1–4.2).** What remains is `D_t Rop = Δ Rop + Q(Rop)` in the moving frame, and the theorem that ODE invariance of a closed convex fibre set implies preservation under the heat system.
- **Short-time existence (2.1–2.4).** The Ricci–DeTurck tensor exists, but its principal part, the parabolic section spaces, and the Schauder and quasilinear theory are missing. They depend on PDE Lane F and PseudodifferentialOperators P5.
