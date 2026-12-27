<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Lebesgue differentiation along cubes, |f| ≤ M_u f a.e. on X, the Calderón–Zygmund decomposition and Calderón–Zygmund operators on X (§1.4)","state":"partial"},{"id":"Layer 2","remaining":"§2.1 done and §2.3 in abstract form; independence of q (§2.2) and the H¹ → L¹ bound for Calderón–Zygmund operators on X","state":"partial"},{"id":"Layer 3","remaining":"the four H¹ characterizations (atomic decomposition, 1⇒2, 4⇒3, 3⇒2), Whitney decomposition, Riesz characterization, §3.3","state":"partial"},{"id":"Layer 4","remaining":"John–Nirenberg and BMO_q on X done; H¹–BMO duality (§4.2), sharp maximal inequality and interpolation on X (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"§5.1 done; reverse Hölder, openness of A_p, Muckenhoupt's strong type, the A∞ equivalences","state":"partial"},{"id":"Layer 6","remaining":"converse Jones factorization, extrapolation for A_p weights, weighted sharp-function and Calderón–Zygmund bounds","state":"partial"},{"id":"Layer 7","remaining":"Carleson's embedding, Poisson test necessity, §7.2, tent-space duality, T¹₂ atoms, area-integral characterization of H¹","state":"partial"},{"id":"Layer 8","remaining":"T1 ∈ BMO for L²-bounded T, BMO paraproducts (§8.2), Cotlar's inequality, the T(1) theorem","state":"partial"},{"id":"Layer 9","remaining":"accretive T(b), L² bound for the Cauchy integral and T_F, bounds for Calderón's commutators, rotations L² bound","state":"partial"},{"id":"Layer 10","remaining":"smooth estimates done; general Lᵖ fields and E·G ∈ H¹, det ∇u ∈ H¹ for W^{1,n} maps, Wente's inequality","state":"partial"},{"id":"Layer 11","remaining":"§11.3 done; sectorial calculus, McIntosh's theorem, H∞ calculus of maximal accretive operators, square roots","state":"partial"},{"id":"Layer 12","remaining":"C_c^∞ density in W^{1,2}, the operator L from the representation theorem, off-diagonal estimates, §12.2 and §12.3","state":"partial"},{"id":"Layer 13","remaining":"§13.3 done and §13.2 in abstract form; test functions (§13.1) and Kato's estimate (§13.4)","state":"partial"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. Fully proved so far: §1.1–§1.3 apart from differentiation along cubes, §2.1, the John–Nirenberg inequality of §4.1, §5.1, §11.3 and §13.3. None of the summits (the `H¹` characterizations, `H¹–BMO` duality, Muckenhoupt's theorem, `T(1)`, `T(b)`, Kato) has landed. The sectorial calculus and the operator `−div A∇` have not begun.

### Named results

- **The existence of dyadic systems on spaces of homogeneous type** (Christ; Hytönen–Kairema). Every doubling metric measure space carries nested partitions into cubes squeezed between comparable balls, and the constructed cubes have geometrically small boundary layers. ([`TauCeti.exists_dyadicSystem`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/DyadicCubes/Exists.html#TauCeti.exists_dyadicSystem))
- **The John–Nirenberg inequality on doubling spaces**: for `f ∈ BMO`, the measure of `{x ∈ B : |f − f_B| > s}` decays exponentially in `s/‖f‖_{BMO}`. With it, every `BMO^q` norm is comparable to the `BMO` norm. ([`TauCeti.IsDoubling.measure_lt_norm_sub_setAverage_ball_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/JohnNirenberg/Doubling/ExponentialAverage.html#TauCeti.IsDoubling.measure_lt_norm_sub_setAverage_ball_le))
- **The maximal theorem on spaces of homogeneous type**: `‖M_u f‖_p ≤ D^{2/p} p/(p − 1) ‖f‖_p` for `1 < p < ∞`, with weak type `(1, 1)` constant `D²`. ([`TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Doubling/Strong.html#TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling))
- **The weak-type characterization of `A_p`**: on a doubling space, `w ∈ A_p` exactly when the maximal function has weak type `(p, p)` on `Lᵖ(w)`. ([`MeasureTheory.Measure.IsMuckenhouptAp.rpow_mul_meas_lt_uncenteredMaximalFunction_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/WeakType.html#MeasureTheory.Measure.IsMuckenhouptAp.rpow_mul_meas_lt_uncenteredMaximalFunction_le))
- **The compensated-compactness estimates of Coifman, Lions, Meyer and Semmes**, in smooth-maximal form. They bound `∫ M_φ⟪V, ∇π⟫` for solenoidal `V` and `C¹` potentials, and [`∫ M_φ(det ∇u)`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompensatedCompactness/Jacobian.html#MeasureTheory.Measure.exists_forall_lintegral_smoothMaximalFunction_det_fderiv_le) for `C²` maps. ([`MeasureTheory.Measure.exists_forall_lintegral_smoothMaximalFunction_inner_gradient_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompensatedCompactness/DivCurl.html#MeasureTheory.Measure.exists_forall_lintegral_smoothMaximalFunction_inner_gradient_le))

### Notable definitions and infrastructure

- **The atomic Hardy space `H¹_q(X)`**, a Banach space embedded in `L¹`. Operators of weak type `(1, 1)` that are bounded on atoms are bounded on it, which is the passage §2.3 needs. ([`TauCeti.AtomicHardySpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/HardySpace/Space.html#TauCeti.AtomicHardySpace))
- **The Rubio de Francia iteration**: an `A₁` majorant with `‖Rh‖_p ≤ 2‖h‖_p`. It drives the abstract scalar and vector-valued extrapolation theorems. ([`TauCeti.rubioDeFrancia`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/Algorithm.html#TauCeti.rubioDeFrancia))
- **The pairing `⟨T1, g⟩`** for forms with a standard kernel. It is independent of the cutoff and comes with almost-orthogonality bounds for near and far pairs, the input to the `T(1)` reduction. ([`TauCeti.pairingOne`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/T1/Basic.html#TauCeti.pairingOne))

### Roadmap coverage

All thirteen layers are partial.
- **Layer 1** has §1.1–§1.3, but not differentiation along cubes, a stated `|f| ≤ M_u f` a.e. on `X`, or any of §1.4.
- **Layer 2** has §2.1 and both halves of §2.3 in abstract form, but not §2.2.
- **Layer 4** has John–Nirenberg and `BMO^q` on `X`, but neither duality (§4.2) nor the sharp maximal function on `X` (§4.3).
- **Layers 5, 11 and 13** have, respectively, §5.1, §11.3 ([von Neumann's inequality for rational functions](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/Rational.html#ContinuousLinearMap.norm_aeval_mul_ringInverse_le_of_re_inner_nonpos)), and §13.3 ([John–Nirenberg for Carleson measures](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth)) with §13.2 in abstract form.
- **First pieces only, elsewhere.**
  - Layer 3: the maximal functions, `M_φ ≤ C 𝓜_N`, and Fatou lemmas.
  - Layer 6: Jones's easy half and abstract extrapolation.
  - Layer 7: the tent bound, the Poisson-test sufficiency, `C(F)` and the area functional.
  - Layer 8: weak boundedness, `⟨T1, g⟩`, almost orthogonality and the square function.
  - Layer 9: the Cauchy kernel, adapted averages, the commutator series and the rotations identity.
  - Layer 10: the two smooth estimates above.
  - Layer 12: `W^{1,2}` and the abstract representation theorem.

## The frontier

- **The Calderón–Zygmund decomposition on `X`.** Dyadic systems now exist, so the maximal-cube decomposition and the weak type `(1, 1)` of Calderón–Zygmund operators on `X` (§1.4) are the next step. They feed §2.2, §2.3 on `X` and §4.3.
- **Independence of the exponent for `H¹_q`.** The Banach space and the inclusions are in place. What remains is writing a `(1, q)`-atom as a sum of `(1, ∞)`-atoms with bounded coefficients, which needs §1.4's decomposition.
- **Reverse Hölder and Muckenhoupt's strong type.** These no longer wait on dyadic cubes. They would unlock extrapolation for `A_p` weights through the abstract theorems.
- **Compensated compactness in `H¹`.** Both estimates still need mollification to reach `Lᵖ` fields and `W^{1,n}` maps. Concluding `E·G ∈ H¹` and `det ∇u ∈ H¹` needs the atomic decomposition (`𝓜_N f ∈ L¹ ⇒ f ∈ H¹`) of §3.1, and no Whitney decomposition was found for it.
- **The `T(1)` theorem.** Paraproducts and `T1 ∈ BMO` for `L²`-bounded operators are missing. The latter needs the duality of §4.2.
