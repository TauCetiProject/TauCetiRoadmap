<!--tauceti-status:v1 {"roadmap":"RBoundedness","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"diagonal-map norm identity and diagonal_lift; closure algebra, absolute convex hulls, family_series and union_geometry","state":"partial"},{"id":"Layer 2","remaining":"rank-one sharpness and translations (2.1); gamma-versus-R comparison (2.2); square functions (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"weighted extrapolation and radial_family; weight-selection equivalences built on the minimax theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"43e55a03cfd334ffe7634a5011e8d6b4f05f66117b4af4a85eabfd5e52abd1c0","roadmap":"RBoundedness","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: RBoundedness

This file documents the status of the RBoundedness roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite-test foundations of Layer 1 are mostly in place: a definition of the R-bound for every coefficient law and pair of moments, with its basic comparisons and weak-limit stability. Layer 2 has its easy upper estimate and Layer 4 its two analytic tools. Layers 3, 5, 6 and 7 have not begun.

### Named results

- **Moment change for family bounds** — changing the output and input moments costs the corresponding moment-comparison factors, so for real signs finiteness of the R-bound does not depend on either moment ([`familyBound_le_mul_of_momentBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Moment.html#TauCeti.RBounded.familyBound_le_mul_of_momentBound), [`familyBound_rademacherMeasure_lt_top_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Moment.html#TauCeti.RBounded.familyBound_rademacherMeasure_lt_top_iff)).
- **The weak operator limit theorem** — if stage-wise families have a common eventual bound and converge pointwise in the weak operator topology, the limit family has the same bound. No bound on the union of the stages is needed ([`familyBound_range_le_of_tendsto`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/WeakLimit.html#TauCeti.RBounded.familyBound_range_le_of_tendsto)).
- **The type–cotype bound** — type of the target and cotype of the source at a common exponent bound the R-bound by their product times the uniform bound. Between inner product spaces the R-bound equals the uniform bound ([`familyBound_le_tau_mul_cot`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/TypeCotype.html#TauCeti.RBounded.familyBound_le_tau_mul_cot), [`familyBound_two_eq_iSup_eNorm`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/TypeCotype.html#TauCeti.RBounded.familyBound_two_eq_iSup_eNorm)).
- **Kneser's minimax theorem** — supremum and minimum can be interchanged, with attainment, for functions valued in (−∞, ∞] that are concave in one variable and convex and lower semicontinuous on a compact convex set in the other ([`Kneser.exists_iSup₂_eq_iSup₂_iInf₂`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Minimax.html#TauCeti.Kneser.exists_iSup₂_eq_iSup₂_iInf₂)).
- **Radial envelope domination** — convolution with a kernel is bounded pointwise by the mass of its least radially decreasing majorant times the maximal function ([`eNorm_convolution_le_lintegral_radialEnvelope_mul_maximalFunction`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/MaximalFunction/RadialKernel.html#TauCeti.eNorm_convolution_le_lintegral_radialEnvelope_mul_maximalFunction)).

### Notable definitions and infrastructure

- **The family bound** ([`familyBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Basic.html#TauCeti.RBounded.familyBound)) is the supremum of finite test ratios for any coefficient law and pair of moments. One definition therefore covers R-, γ- and phase bounds. A finite value is an admissible constant in every test, and Rademacher and phase bounds are identified with the existing `rademacherMoment` tests and, through [`familyBound_phaseLaw_le_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Phase.html#TauCeti.RBounded.familyBound_phaseLaw_le_iff), with `RadBound`. That bridge lets the phase-law rules from the Hilbert transform roadmap be reused here.
- **Reduction to distinct operators** ([`familyBound_eq_iSup_injective`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Basic.html#TauCeti.RBounded.familyBound_eq_iSup_injective)): for unimodular symmetric laws, testing distinct operators or initial segments of an enumeration suffices. This rests on conditioning on symmetric coefficients and on weak lower semicontinuity of the random norm.

### Roadmap coverage

Layer 1 is partial. §1.1 is essentially done: the definition, monotonicity, singleton, the uniform-bound and Gaussian-versus-sign comparisons, moment change, and the phase and Rademacher identifications. In §1.2, testing distinct operators is done, but the identification of the bound with norms of finite diagonal maps and `diagonal_lift` are not. In §1.3 only the weak-limit and weak-closure results exist. The closure rules under unions, sums, composition and scalars, absolute convex hulls, `family_series` and `union_geometry` are absent. Layer 2 is partial: §2.1 has the upper bound but not the rank-one sharpness or the translation example, and §§2.2–2.3 are untouched. Layer 4 is partial: the extended minimax theorem and the radial envelope domination are proved, but weighted extrapolation, `radial_family` and the weight-selection equivalences are not. Layers 3, 5, 6 and 7 are untouched.

## The frontier

- **Algebra of family bounds (§1.3)** — subadditivity under unions and sums, submultiplicativity, scalar homogeneity and the absolute-convex-hull rule for general laws. Phase-law versions already exist via `RadBound`, but the sign and Gaussian versions remain. Most later layers depend on this.
- **Diagonal maps and `diagonal_lift` (§1.2)** — identify the bound with the norms of finite diagonal maps on the coordinate model of RandomSums §4.1, then bound arrays of diagonals with α⁺α⁻.
- **Rank-one sharpness (§2.1)** — show that rank-one families attain the type and cotype constants, giving the Hilbert-space characterisation, and treat translations on Lᵖ(ℝ;X).
- **Weight selection (§4.2)** — apply Kneser's minimax theorem and the positive-weight separation to produce the two weighted equivalences for simultaneous ℓᵃ tests.
- **Radial kernel families (§4.1)** — combine the radial envelope domination with weighted Fefferman–Stein and extrapolation to obtain `radial_family`. This also needs the square-function comparison of §2.3, which has not been started.
