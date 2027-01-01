<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"weak type (1, 1) and Lᵖ bounds for Calderón–Zygmund operators on X (§1.4)","state":"partial"},{"id":"Layer 2","remaining":"independence of q (§2.2) and the H¹ → L¹ bound for Calderón–Zygmund operators on X","state":"partial"},{"id":"Layer 3","remaining":"the four H¹ characterizations (atomic decomposition, 1⇒2, 4⇒3, 3⇒2), Whitney decomposition, Riesz characterization, §3.3","state":"partial"},{"id":"Layer 4","remaining":"the Lipschitz-composition bound of §4.1, H¹–BMO duality (§4.2), sharp maximal inequality and interpolation on X (§4.3)","state":"partial"},{"id":"Layer 5","remaining":"the rest of §5.3: the remaining A∞ equivalences, log w ∈ BMO and its converse, Coifman–Rochberg","state":"partial"},{"id":"Layer 6","remaining":"converse Jones factorization, weighted sharp-function and Calderón–Zygmund bounds (§6.1–§6.2), weighted vector-valued inequalities","state":"partial"},{"id":"Layer 7","remaining":"§7.2, T¹₂ atomic decomposition and duality with T^∞₂, maps π_ψ, area-integral characterization of H¹, converse of §7.2","state":"partial"},{"id":"Layer 8","remaining":"Cotlar's inequality for maximal truncations; reading T1 ∈ BMO via H¹ duality; H¹ → L¹ and weighted consequences of T(1)","state":"partial"},{"id":"Layer 9","remaining":"accretive T(b), L² bound for the Cauchy integral and T_F, bounds for Calderón's commutators, rotations L² bound","state":"partial"},{"id":"Layer 10","remaining":"general Lᵖ fields and E·G ∈ H¹, det ∇u ∈ H¹ for W^{1,n} maps, Wente's inequality","state":"partial"},{"id":"Layer 11","remaining":"§11.3 done; sectorial calculus, McIntosh's theorem, H∞ calculus of maximal accretive operators, square roots","state":"partial"},{"id":"Layer 12","remaining":"C_c^∞ density in W^{1,2}, the square-function form of ‖√L u‖ (§12.2, needs Layer 11) and §12.3","state":"partial"},{"id":"Layer 13","remaining":"§13.3 done and §13.2 in abstract form; test functions (§13.1) and Kato's estimate (§13.4)","state":"partial"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. The `T(1)` theorem (§8.3), Muckenhoupt's theorem (§5.2) and Rubio de Francia extrapolation for `A_p` weights are now proved. Fully proved sections include §1.1–§1.3, §2.1, §5.1, §5.2 and §11.3. The `H¹` characterizations, `H¹–BMO` duality, `T(b)` and Kato's estimate have not landed, and the sectorial calculus of Layer 11 has not begun.

### Named results

- **The `T(1)` theorem of David and Journé** — a bilinear form on Schwartz functions with a standard kernel is bounded on `L²` exactly when it is weakly bounded and `T1, T*1 ∈ BMO`. Here `T1 ∈ BMO` is an `L²`-normalised condition on mean-zero functions in balls, not the `H¹` pairing. ([`TauCeti.exists_norm_apply_le_mul_eLpNorm_two_iff`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/T1/Necessity.html#TauCeti.exists_norm_apply_le_mul_eLpNorm_two_iff))
- **Muckenhoupt's theorem on spaces of homogeneous type** — for a doubling measure and `1 < p`, the maximal function is bounded on `Lᵖ(w dμ)` exactly when `w ∈ A_p`. Reverse Hölder and the openness of `A_p` are proved along the way. ([`MeasureTheory.Measure.isMuckenhouptAp_iff_exists_lintegral_rpow_uncenteredMaximalFunction_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/StrongType.html#MeasureTheory.Measure.isMuckenhouptAp_iff_exists_lintegral_rpow_uncenteredMaximalFunction_le))
- **Rubio de Francia's extrapolation theorem for Muckenhoupt weights** — on a doubling space, an inequality in `L^{p₀}(W)` for all `W ∈ A_{p₀}` holds in `Lᵖ(w)` for all `w ∈ A_p`, `1 < p < ∞`. It comes with an `A₁` version and a vector-valued version. ([`TauCeti.exists_lintegral_rpow_mul_le_of_forall_isMuckenhouptAp`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/ApWeights.html#TauCeti.exists_lintegral_rpow_mul_le_of_forall_isMuckenhouptAp))
- **The existence of dyadic systems** (Christ; Hytönen–Kairema) — every doubling metric measure space has nested partitions into cubes squeezed between comparable balls, and the cubes have small boundaries. ([`TauCeti.exists_dyadicSystem`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/DyadicCubes/Exists.html#TauCeti.exists_dyadicSystem))
- **Von Neumann's inequality for operators with nonpositive numerical range** — `‖p(A)q(A)⁻¹‖` is bounded by the supremum of `|p/q|` on the left half-plane. With the disc-algebra calculus for contractions, this completes §11.3. ([`ContinuousLinearMap.norm_aeval_mul_ringInverse_le_of_re_inner_nonpos`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/Rational.html#ContinuousLinearMap.norm_aeval_mul_ringInverse_le_of_re_inner_nonpos))

### Notable definitions and infrastructure

- **The Calderón–Zygmund decomposition on a dyadic system** — the good part is bounded by a multiple of the height, and the bad parts have mean zero and controlled size. This is the input for weak type bounds of Calderón–Zygmund operators on `X` and for independence of `q` in `H¹_q`. ([`TauCeti.DyadicSystem.calderonZygmundGood`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/DyadicSystem.html#TauCeti.DyadicSystem.calderonZygmundGood))
- **The atomic Hardy space `H¹_q(X)`** — a Banach space inside `L¹`. Operators of weak type `(1, 1)` that are bounded on atoms are bounded on it. ([`TauCeti.AtomicHardySpace`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/HardySpace/Space.html#TauCeti.AtomicHardySpace))
- **The operator `−div A∇` and the family `θ_t`** — `L` is maximal accretive, sectorial and injective on `ℝⁿ`. Its resolvent and `θ_t = −(1 + t²L)⁻¹ t div A` are bounded, with Davies–Gaffney off-diagonal decay, and `θ_t∇u = t(1 + t²L)⁻¹Lu`. ([`TauCeti.PDE.IsUniformlyEllipticComplex.neumannThetaComplex`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/Kato/Resolvent/Operator.html#TauCeti.PDE.IsUniformlyEllipticComplex.neumannThetaComplex))

### Roadmap coverage

All thirteen layers are partial.
- **Nearly complete.**
  - Layer 1 lacks only Calderón–Zygmund operators on `X` and their weak type and `Lᵖ` bounds.
  - Layer 8 has §8.3 and the paraproduct it needs, but not Cotlar's inequality or the `H¹` and weighted consequences.
  - Layer 5 has §5.1–§5.2, and §5.3 only as far as `A_p ⇒ A∞ condition ⇒ reverse Hölder`.
  - Layer 4 has §4.1 apart from the Lipschitz-composition bound.
  - Layer 11 has §11.3, and Layer 13 has §13.3 with §13.2 in abstract form.
- **Substantial pieces.**
  - Layer 2 has §2.1 and the atom-by-atom half of §2.3.
  - Layer 6 has extrapolation and the easy half of Jones's factorization.
  - Layer 7 has §7.1 in full and the tent-space duality inequality.
  - Layer 12 has §12.1 apart from `C_c^∞` density, plus the `θ_t` identity of §12.2.
- **First pieces.**
  - Layer 3 has maximal functions and `N(φ_t * f) ≤ C Mf`.
  - Layer 9 has the Cauchy kernel, the commutator series and the adapted square function.
  - Layer 10 has the smooth div–curl and Jacobian estimates.

## The frontier

- **Calderón–Zygmund operators on `X`.** The decomposition and the adjoint's kernel are in place. The weak type `(1, 1)` bound and the Marcinkiewicz and duality steps to `Lᵖ` remain, and they unlock the `H¹ → L¹` bound of §2.3.
- **Independence of `q` for `H¹_q` (§2.2).** This now has its Calderón–Zygmund decomposition, and it feeds `H¹–BMO` duality (§4.2). The Lean `T1 ∈ BMO` condition needs §4.2 before it can be read as the `H¹` pairing.
- **Weighted Calderón–Zygmund theory (§6.1–§6.2).** Extrapolation is ready to spread weighted bounds once the sharp-function estimate and `Lᵖ(w)` bounds exist. The converse of Jones's factorization is still missing.
- **Tent spaces and the area integral.** The atomic decomposition of `T¹₂`, `T^∞₂` as its dual, the maps `π_ψ` and §7.2 remain. They lead to the area-integral characterization of `H¹`.
- **Kato's reduction (§12.2–§12.3).** `C_c^∞` density in `W^{1,2}` was not found. The square-function form of `‖√L u‖` needs the sectorial calculus of Layer 11, which has not begun.
