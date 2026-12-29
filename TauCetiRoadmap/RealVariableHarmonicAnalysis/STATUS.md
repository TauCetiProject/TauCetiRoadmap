<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Lebesgue differentiation along cubes and all of §1.4: the Calderón–Zygmund decomposition and Calderón–Zygmund operators on X","state":"partial"},{"id":"Layer 2","remaining":"independence of q (§2.2) and the H¹ → L¹ bound for Calderón–Zygmund operators on X","state":"partial"},{"id":"Layer 3","remaining":"the four H¹ characterizations (atomic decomposition, 1⇒2, 4⇒3, 3⇒2), Whitney decomposition, Riesz characterization, §3.3","state":"partial"},{"id":"Layer 4","remaining":"the Lipschitz-composition bound of §4.1, H¹–BMO duality (§4.2), sharp maximal inequality and interpolation on X (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"the rest of §5.3: the remaining A∞ equivalences, log w ∈ BMO and its converse, Coifman–Rochberg","state":"partial"},{"id":"Layer 6","remaining":"converse Jones factorization, extrapolation for A_p weights, weighted sharp-function and Calderón–Zygmund bounds","state":"partial"},{"id":"Layer 7","remaining":"Poisson test necessity, §7.2, T¹₂ atomic decomposition and duality with T^∞₂, maps π_ψ, area-integral characterization of H¹","state":"partial"},{"id":"Layer 8","remaining":"Π_b 1 = b and Π_b* 1 = 0, T1 ∈ BMO for L²-bounded T, Cotlar's inequality, the general T(1) theorem","state":"partial"},{"id":"Layer 9","remaining":"accretive T(b), L² bound for the Cauchy integral and T_F, bounds for Calderón's commutators, rotations L² bound","state":"partial"},{"id":"Layer 10","remaining":"general Lᵖ fields and E·G ∈ H¹, det ∇u ∈ H¹ for W^{1,n} maps, Wente's inequality","state":"partial"},{"id":"Layer 11","remaining":"§11.3 done; sectorial calculus, McIntosh's theorem, H∞ calculus of maximal accretive operators, square roots","state":"partial"},{"id":"Layer 12","remaining":"C_c^∞ density in W^{1,2}, injectivity of L, the quadratic-estimate reduction (§12.2) and §12.3","state":"partial"},{"id":"Layer 13","remaining":"§13.3 done and §13.2 in abstract form; test functions (§13.1) and Kato's estimate (§13.4)","state":"partial"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete, but Muckenhoupt's theorem is now proved and §5.2 is done. Also fully proved are §1.1–§1.3 apart from differentiation along cubes, §2.1, John–Nirenberg (§4.1), §5.1, §11.3 and §13.3. `T(1)` holds only when `T1 = T*1 = 0`. The `H¹` characterizations, `H¹–BMO` duality, `T(b)` and Kato's estimate have not landed, and the sectorial calculus of Layer 11 has not begun.

### Named results

- **Muckenhoupt's theorem on spaces of homogeneous type**: for a doubling measure and `1 < p`, the maximal function is bounded on `Lᵖ(w dμ)` exactly when `w ∈ A_p`, with reverse Hölder and the openness of `A_p` proved along the way. ([`MeasureTheory.Measure.isMuckenhouptAp_iff_exists_lintegral_rpow_uncenteredMaximalFunction_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/StrongType.html#MeasureTheory.Measure.isMuckenhouptAp_iff_exists_lintegral_rpow_uncenteredMaximalFunction_le))
- **The `T(1)` theorem in the cancellative case**: a form with a standard kernel and the weak boundedness property is bounded on `L²` when `T1 = T*1 = 0`. ([`TauCeti.exists_norm_apply_le_mul_eLpNorm_two_of_hasPairingOneBMO_zero`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/T1/Cancellative.html#TauCeti.exists_norm_apply_le_mul_eLpNorm_two_of_hasPairingOneBMO_zero))
- **The existence of dyadic systems** (Christ; Hytönen–Kairema): every doubling metric measure space has nested partitions into cubes squeezed between comparable balls, and their boundary layers are small. ([`TauCeti.exists_dyadicSystem`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/DyadicCubes/Exists.html#TauCeti.exists_dyadicSystem))
- **The John–Nirenberg inequality on doubling spaces**: `|f − f_B|` has an exponentially decaying distribution on every ball, so all `BMO^q` norms are comparable. ([`TauCeti.IsDoubling.measure_lt_norm_sub_setAverage_ball_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/JohnNirenberg/Doubling/ExponentialAverage.html#TauCeti.IsDoubling.measure_lt_norm_sub_setAverage_ball_le))
- **Carleson's embedding on doubling spaces**: `∫ |F| dν ≤ C‖ν‖_C ∫ NF`. Alongside it stands the Coifman–Meyer–Stein duality inequality for tent spaces. ([`TauCeti.IsDoubling.setLIntegral_le_carlesonNorm_mul_lintegral_biSup_coneAt`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Carleson/Embedding.html#TauCeti.IsDoubling.setLIntegral_le_carlesonNorm_mul_lintegral_biSup_coneAt))

### Notable definitions and infrastructure

- **The atomic Hardy space `H¹_q(X)`**: a Banach space inside `L¹`. Operators of weak type `(1, 1)` that are bounded on atoms are bounded on it. ([`TauCeti.AtomicHardySpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/HardySpace/Space.html#TauCeti.AtomicHardySpace))
- **The operator `−div A∇` in `L²(Ω; ℂ)`**: it comes from the complex `W^{1,2}` form and is maximal accretive and sectorial, with adjoint the operator of `Aᴴ`. Its resolvent has Davies–Gaffney off-diagonal decay, which is what §12.2–§13.1 consume. ([`TauCeti.PDE.neumannOperatorComplex`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Kato/Operator.html#TauCeti.PDE.neumannOperatorComplex))
- **The Rubio de Francia iteration**: an `A₁` majorant that drives the abstract scalar and vector-valued extrapolation theorems. With Muckenhoupt's theorem in place, these can now be specialised to `A_p` weights. ([`TauCeti.rubioDeFrancia`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/Algorithm.html#TauCeti.rubioDeFrancia))

### Roadmap coverage

All thirteen layers are partial.
- **Nearly complete sections.**
  - Layer 1 has §1.1–§1.3, but not differentiation along cubes or any of §1.4.
  - Layer 2 has §2.1 and §2.3 in abstract form, but not §2.2.
  - Layer 4 has §4.1 apart from the Lipschitz-composition bound, but neither §4.2 nor §4.3 on `X`.
  - Layer 5 has §5.1 and §5.2, and §5.3 only as far as `A_p ⇒ A∞ condition ⇒ reverse Hölder`.
  - Layers 11 and 13 have §11.3, and §13.3 with §13.2 in abstract form.
- **Substantial pieces.**
  - Layer 7 has the tent bound, Carleson's embedding, the Poisson-test sufficiency, the tent-space duality inequality and `T¹₂`-atoms.
  - Layer 8 has weak boundedness, `⟨T1, g⟩`, the cancellative `T(1)` theorem, and the `L²` bounds and kernels of dyadic paraproducts.
  - Layer 12 has complex `W^{1,2}`, the operator `L` with its sector and adjoint, and off-diagonal estimates.
- **First pieces.**
  - Layer 3: maximal functions, `M_φ ≤ C𝓜_N` and `N(φ_t * f) ≤ C Mf`.
  - Layer 6: Jones's easy half and abstract extrapolation.
  - Layer 9: the Cauchy kernel, the commutator series and the adapted dyadic square function bound.
  - Layer 10: the smooth div–curl and Jacobian estimates.

## The frontier

- **The general `T(1)` theorem.** Show that the dyadic paraproduct `Π_b` has `Π_b 1 = b` and `Π_b* 1 = 0`, then subtract paraproducts to reduce to the cancellative case. `T1 ∈ BMO` for `L²`-bounded `T`, and identifying the `L²`-normalised condition with `BMO`, both need §4.2.
- **Extrapolation for `A_p` weights.** Muckenhoupt's theorem and the abstract Rubio de Francia theorems are both in place, and they only need combining. The remaining `A∞` equivalences, `log w ∈ BMO` and Coifman–Rochberg finish §5.3.
- **Tent spaces and the area integral.** What remains is the atomic decomposition of `T¹₂`, `T^∞₂` as its dual, and the maps `π_ψ` to `H¹`. These lead to the area-integral characterization of `H¹`, which also needs §2.3 and §3.1.
- **Kato's reduction (§12.2–§12.3).** The operator and its off-diagonal bounds exist, and `C_c^∞` density in `W^{1,2}` was not found. The square-function reduction needs square roots of maximal accretive operators, which the sectorial calculus of Layer 11 has not supplied.
- **The Calderón–Zygmund decomposition on `X`.** It is still missing and blocks §1.4, independence of `q` for `H¹_q` (§2.2), the sharp maximal inequality on `X`, and through these `H¹–BMO` duality.
