<!--tauceti-status:v1 {"roadmap":"RealVariableHarmonicAnalysis","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"|f| ≤ M_u f a.e. on X, existence of dyadic systems (net trees only), CZ decomposition and CZ operators on X","state":"partial"},{"id":"Layer 2","remaining":"atoms, atomic norm and the L¹ bound on atoms done; the Banach space H¹_q, independence of q, extension to H¹","state":"partial"},{"id":"Layer 3","remaining":"smooth, nontangential and grand maximal functions done; the four H¹ characterizations, Whitney decomposition, Riesz characterization, §3.3","state":"partial"},{"id":"Layer 4","remaining":"stopping-radius and covering steps only; John–Nirenberg on X, BMO_q, H¹–BMO duality, sharp maximal function on X","state":"partial"},{"id":"Layer 5","remaining":"§5.1 done; reverse Hölder, openness of A_p, Muckenhoupt's strong type, the A∞ equivalences","state":"partial"},{"id":"Layer 6","remaining":"Hölder half of Jones, A₁ majorant and abstract extrapolation done; converse factorization, extrapolation for A_p, weighted CZ bounds","state":"partial"},{"id":"Layer 7","remaining":"tent bound, Poisson test sufficiency and C(F) done; Carleson's embedding, Poisson test necessity, §7.2, tent-space duality and atoms","state":"partial"},{"id":"Layer 8","remaining":"weak boundedness, standard kernels, almost orthogonality, L² square function done; T1 ∈ BMO, BMO paraproducts, the T(1) theorem","state":"partial"},{"id":"Layer 9","remaining":"adapted square-function bound, accretive T(b), L² bound for the Cauchy integral and T_F, Calderón commutators, rotations L² bound","state":"partial"},{"id":"Layer 10","remaining":"div–curl for C¹ potentials done; general Lᵖ fields and E·G ∈ H¹, Jacobians in H¹, Wente's inequality","state":"partial"},{"id":"Layer 11","remaining":"§11.3 done; sectorial calculus, McIntosh's theorem, H∞ calculus of maximal accretive operators, square roots","state":"partial"},{"id":"Layer 12","remaining":"C_c^∞ density in W^{1,2}, the operator L from the representation theorem, off-diagonal estimates, §12.2 and §12.3","state":"partial"},{"id":"Layer 13","remaining":"§13.3 done and §13.2 in abstract form; test functions (§13.1) and Kato's estimate (§13.4)","state":"partial"}],"readme_sha":"7f092b3fbfc50924c63f8be21eec1608cdac5ee7120b587101895b182b52e565","roadmap":"RealVariableHarmonicAnalysis","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: RealVariableHarmonicAnalysis

This file documents the status of the RealVariableHarmonicAnalysis roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer is complete. §1.1, §5.1 (the `A_p` classes), the inequalities of §11.3 and §13.3 are fully proved, along with most of §1.2. Several pieces have not begun: the existence of dyadic systems on doubling spaces, the Banach space `H¹_q`, reverse Hölder and Muckenhoupt's strong type, Carleson's embedding, the sectorial calculus and the operator `−div A∇`.

### Named results

- **The maximal theorem on spaces of homogeneous type** — for a doubling measure with constant `D`, `‖M_u f‖_p ≤ D^{2/p} p/(p − 1) ‖f‖_p` for `1 < p < ∞`, with weak type `(1, 1)` constant `D²`. ([`TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Doubling/Strong.html#TauCeti.eLpNorm_uncenteredMaximalFunction_le_of_isDoubling))
- **The weak-type characterization of `A_p`** — on a doubling space, `w ∈ A_p` exactly when the maximal function is of weak type `(p, p)` on `Lᵖ(w)`. With the [doubling of `w dμ`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/Doubling.html#MeasureTheory.Measure.IsMuckenhouptAp.isDoubling_withDensity), this completes §5.1. ([`MeasureTheory.Measure.IsMuckenhouptAp.rpow_mul_meas_lt_uncenteredMaximalFunction_le`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/WeakType.html#MeasureTheory.Measure.IsMuckenhouptAp.rpow_mul_meas_lt_uncenteredMaximalFunction_le), [`MeasureTheory.Measure.muckenhouptApConst_le_of_weakType`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Muckenhoupt/Necessity.html#MeasureTheory.Measure.muckenhouptApConst_le_of_weakType))
- **The div–curl lemma of Coifman, Lions, Meyer and Semmes, smooth-maximal form** — for a solenoidal `V` and a `C¹` potential `π` on `ℝⁿ`, `n ≥ 2`, `∫ M_φ⟪V, ∇π⟫ ≤ C M ‖V‖_p ‖∇π‖_{p′}`. It does not yet give `E·G ∈ H¹` for general `Lᵖ` fields. ([`MeasureTheory.Measure.exists_forall_lintegral_smoothMaximalFunction_inner_gradient_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/CompensatedCompactness/DivCurl.html#MeasureTheory.Measure.exists_forall_lintegral_smoothMaximalFunction_inner_gradient_le))
- **Von Neumann's inequality for rational functions** — if `Re⟨Ax, x⟩ ≤ 0` and `|p/q| ≤ c` on the open left half-plane, then `‖p(A) q(A)⁻¹‖ ≤ c`. ([`ContinuousLinearMap.norm_aeval_mul_ringInverse_le_of_re_inner_nonpos`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Contraction/Rational.html#ContinuousLinearMap.norm_aeval_mul_ringInverse_le_of_re_inner_nonpos))
- **The John–Nirenberg lemma for Carleson measures** — if each dyadic cube has disjoint subcubes leaving a fraction `η` uncovered and a sawtooth of measure at most `C₁|Q|`, the dyadic Carleson norm is at most `C₁/η`. ([`MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Lebesgue/DyadicCube/Carleson.html#MeasureTheory.Measure.dyadicCarlesonNorm_le_div_of_sawtooth))

### Notable definitions and infrastructure

- **Dyadic systems on a metric measure space**, in the sense of Christ and Hytönen–Kairema. Their existence would carry §1.3–§1.4, §2.2 and reverse Hölder. ([`TauCeti.DyadicSystem`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/DyadicCubes/Basic.html#TauCeti.DyadicSystem))
- **The Rubio de Francia iteration** `Rh = Σ_k (2C)^{−k} M^k h`. It satisfies `‖Rh‖_p ≤ 2‖h‖_p`, and on a doubling space is an `A₁` weight with `[Rh]_{A₁} ≤ 2C`. ([`TauCeti.rubioDeFrancia`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/Algorithm.html#TauCeti.rubioDeFrancia))
- **The grand maximal function** `𝓜_N f`, the hub of the four `H¹` characterizations of §3.1. ([`TauCeti.grandMaximalFunction`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/Grand.html#TauCeti.grandMaximalFunction))

### Roadmap coverage

All thirteen layers are partial.
- **Furthest along: Layers 1, 5, 11 and 13.**
  - Layer 1 has §1.1 and §1.2 but not `|f| ≤ M_u f` a.e. on `X`, the existence of dyadic systems, or Calderón–Zygmund theory on `X`.
  - Layer 5 has all of §5.1, but none of §5.2–§5.3.
  - Layer 11 has §11.3 but no sectorial calculus.
  - Layer 13 has §13.3 and the abstract shape of §13.2 and §13.4.
- **Layers 7 and 10 have real theorems but large gaps.** Layer 7 has the tent bound, the sufficiency half of the Poisson test and the tent-space functional `C(F)`. Layer 10 has the Piola identity and the div–curl estimate for `C¹` potentials.
- **The rest have first pieces only.**
  - Layer 2: atoms, the atomic norm and the [uniform `L¹` bound of singular integrals on atoms](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/CalderonZygmund/HardySpace.html#ContinuousLinearMap.eLpNorm_one_le_of_isHardyAtom_of_hormander).
  - Layer 3: the smooth, nontangential and grand maximal functions.
  - Layer 4: stopping-radius steps.
  - Layer 6: Jones's easy direction and abstract extrapolation.
  - Layer 8: weak boundedness, standard kernels, far-pair almost orthogonality and the `L²` square-function bound.
  - Layer 9: the Cauchy kernel, adapted dyadic averages and the method-of-rotations identity.
  - Layer 12: `W^{1,2}`, elliptic coefficients, the Davies–Gaffney step and [Kato's representation theorem](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/LinearPMap/ClosedForm/Accretive.html#ContinuousLinearMap.existsUnique_maximalAccretive_of_closed_form) in abstract form.

## The frontier

- **Reverse Hölder and Muckenhoupt's theorem.** Reverse Hölder, openness and the strong type come next. The roadmap proves reverse Hölder on dyadic cubes first, so on `X` it waits on dyadic systems. The strong type would unlock extrapolation for `A_p` weights through the [abstract extrapolation theorem](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Extrapolation/RubioDeFrancia.html#TauCeti.lintegral_rpow_mul_le_of_extrapolation).
- **The div–curl lemma in `H¹`.** What remains is to reach general `E ∈ Lᵖ`, `G ∈ L^{p′}` by mollification and to conclude `E·G ∈ H¹`. The second step needs the smooth-maximal characterization of `H¹` from §3.1. Jacobians (§10.2) would then follow from the Piola identity.
- **Existence of dyadic systems on doubling spaces.** [Net trees](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Covering/DyadicCubes/NetTree.html#TauCeti.DyadicSystem.Construction.netTree) exist. The nested partitions with ball containments and small boundaries still have to be built. They block the Calderón–Zygmund decomposition on `X` and the independence of `q` for `H¹_q`.
- **Carleson's embedding.** The tent bound is in place. Still missing are `∫ |F| dν ≤ C‖ν‖_C ∫ NF` and the necessity half of the Poisson test.
- **The Kato operator.** Applying the representation theorem to `J(u, v) = ∫ A∇u·∇v̄` needs `C_c^∞` to be dense in `W^{1,2}(ℝⁿ)`. The off-diagonal estimates come next. Together they block §12.2, §13.1 and §13.4.
