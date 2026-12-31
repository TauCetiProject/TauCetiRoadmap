<!--tauceti-status:v1 {"roadmap":"SupportVectorMachines","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"784d35b372be55d2b7e5918557ca39b599f18e821483f27c5cfebda7e205494b","roadmap":"SupportVectorMachines","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: SupportVectorMachines

This file documents the status of the SupportVectorMachines roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone of the roadmap is proved, and all four layers are done: the hard margin, the support vectors and duality, the soft margin, and the leave-one-out bound. What remains is optional. Some of the README's numerical Checks, those for duality and for the leave-one-out bound, have no worked examples.

### Named results

- **Hard margin equals maximum margin**: for labels `±1` with both present, the problem is feasible exactly when the class hulls are a positive distance `δ` apart. It then has a unique solution, of norm `2/δ` and with a margin point in each class ([`existsUnique_isHardMarginSolution`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/HardMargin.html#TauCeti.existsUnique_isHardMarginSolution)). That solution, normalized, is [the only pair of norm at most one with margin `δ/2`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/HardMargin.html#TauCeti.IsHardMarginSolution.affineMargin_eq_iff).
- **The support-vector theorem and its converse**: for arbitrary real labels, a feasible pair is a solution exactly when `w = Σ αᵢ yᵢ xᵢ` for some nonnegative `α` with `Σ αᵢ yᵢ = 0` that vanishes off the margin ([`isHardMarginSolution_iff_exists_isMarginMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.isHardMarginSolution_iff_exists_isMarginMultiplier)). A [kernel form](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/KernelHardMargin.html#TauCeti.isHardMarginSolution_kerFun_iff) holds in a reproducing kernel Hilbert space.
- **Strong duality for the hard margin**: at every solution the dual objective `Σ αᵢ − ‖Σ αᵢ yᵢ xᵢ‖²/2` has greatest value `‖w‖²/2`, attained exactly at the multiplier vectors ([`IsHardMarginSolution.isGreatest_dualObjective`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Duality.html#TauCeti.IsHardMarginSolution.isGreatest_dualObjective)). The primal [is feasible exactly when the dual is bounded](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Duality.html#TauCeti.hardFeasible_nonempty_iff_bddAbove_dualObjective).
- **Weak regularization recovers the hard margin**: if a feasible pair has a multiplier vector `α` and `λ > 0` with `2λmαᵢ ≤ 1`, then the soft-margin minimizers are exactly the hard-margin solutions ([`isMinOn_softObjective_iff_isHardMarginSolution`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/SoftMargin.html#TauCeti.isMinOn_softObjective_iff_isHardMarginSolution)).
- **The leave-one-out bound**: for a hard-margin learning rule, the expected misclassification risk after training on `m` points is at most the expected number of margin points of `m + 1` points, divided by `m + 1` ([`lintegral_misclassRisk_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/LeaveOneOut.html#TauCeti.lintegral_misclassRisk_le)). Its deterministic core is [the leave-one-out count](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/LeaveOneOut.html#TauCeti.IsHardMarginSolution.card_filter_nonpos_le_card_marginSet).

### Notable definitions and infrastructure

- **Support vectors without a choice of multipliers**: the [margin set](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.marginSet) defines the support vectors from the solution alone. Multiplier vectors need not be unique, and [`IsMarginMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.IsMarginMultiplier) packages the optimality data that duality, the soft margin and the leave-one-out step all use.
- **A measurable hard-margin rule**: on a separable space, some measurable map sends every feasible sample with labels `±1` to a hard-margin solution ([`exists_measurable_isHardMarginSolution`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/MeasurableSelection.html#TauCeti.exists_measurable_isHardMarginSolution)). So the hypothesis of the leave-one-out bound can be met.
- **Misclassification risk**: [`misclassRisk`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/LeaveOneOut.html#TauCeti.misclassRisk) is the mass of the labelled points that an affine classifier gets wrong, ties included. It is valued in `ℝ≥0∞` and taken against an arbitrary measure, so the bound covers σ-finite laws and random labels.

### Roadmap coverage

All four layers are done. Layer 1 (1.1–1.3) is done, and so is its Examples entry on the homogeneous problem, through the [unique shortest direction of margin `1`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.existsUnique_isMinOn_norm_setOf_one_le_margin). Layer 2 (2.1, 2.2) is done, including its kernel example. Layer 3 is done: 3.1 is [the soft-margin theorem](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/SoftMargin.html#TauCeti.softObjective_minimizers), with existence and a unique weight for `λ > 0`, and 3.2 is weak-regularization recovery. Layer 4 is done: 4.1 is the measurable rule and 4.2 is the leave-one-out bound. The Checks of 1.1–1.3, 2.1 and 3.1 are worked examples.

## The frontier

- **Remaining Checks as examples**: the README's Checks for duality (2.2), for 3.2 (the sharp threshold `λ = 1/2`) and for the leave-one-out bound (4.2) have no worked examples. The last are the exact enumerations `4/9 ≤ 1` and `2/9 ≤ 25/27`, and the counterexamples showing that labels `±1`, separability and `m ≥ 1` are needed. None of these is a milestone.
- **The soft-margin dual with box constraints**: the README places it out of scope. The tree already has a [box-constrained dual with offset](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Offset.html#TauCeti.isMinOn_softObjective_iff) in the same directory. Whether it is stated for this roadmap's `softObjective` is not established here.
