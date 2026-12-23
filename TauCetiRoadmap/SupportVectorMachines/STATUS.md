<!--tauceti-status:v1 {"roadmap":"SupportVectorMachines","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3 existsUnique_isHardMarginSolution: feasibility iff classDistance \u003e 0, unique solution with norm 2/δ, equivalence with the maximum affine margin","state":"partial"},{"id":"Layer 2","remaining":"2.2 Lagrangian duality: dualObjective, dualFeasible and isGreatest_dualObjective","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"784d35b372be55d2b7e5918557ca39b599f18e821483f27c5cfebda7e205494b","roadmap":"SupportVectorMachines","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: SupportVectorMachines

This file documents the status of the SupportVectorMachines roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The support-vector theorem and its converse are proved, along with all the definitions of the hard-margin problem. Layers 1 and 2 are each missing one milestone: the equivalence with the maximum margin and Lagrangian duality. The soft margin and the leave-one-out bound have not begun.

### Named results

- **The support-vector theorem and its converse**: a feasible pair `(w, b)` is a hard-margin solution exactly when `w = Σ αᵢ yᵢ xᵢ` for some nonnegative `α` that vanishes off the margin and satisfies `Σ αᵢ yᵢ = 0` ([`isHardMarginSolution_iff_exists_isMarginMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.isHardMarginSolution_iff_exists_isMarginMultiplier)). The forward direction is also available on its own as [`IsHardMarginSolution.exists_isMarginMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.IsHardMarginSolution.exists_isMarginMultiplier).

### Notable definitions and infrastructure

- **Hard-margin solutions and the class distance**: the hard-margin problem is stated as minimizing `‖w‖` over the [feasible set](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.hardFeasible) ([`IsHardMarginSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.IsHardMarginSolution)). The [class distance](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.classDistance) between the two hulls is the quantity that the maximum-margin equivalence will relate to feasibility.
- **Support vectors and multiplier vectors**: the [margin set](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.marginSet) defines the support vectors from the solution alone, and [`IsMarginMultiplier`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/HardMargin.html#TauCeti.IsMarginMultiplier) packages the KKT data. Duality, the soft-margin exactness and the leave-one-out bound will all use the multiplier vectors.

### Roadmap coverage

Layer 1 is partial. Its definitions (1.1, 1.2) are done, but 1.3, the existence and uniqueness of the hard-margin solution with `‖w⋆‖ = 2/δ` and the equivalence with the maximum affine margin, is absent. Layer 2 is partial: 2.1 is done, and 2.2, Lagrangian duality with `dualObjective`, is absent. Layers 3 (the soft margin) and 4 (the measurable choice and the leave-one-out bound) are untouched. The tree index has no soft-margin objective, slack form, misclassification risk or leave-one-out statement.

## The frontier

- **Equivalence with the maximum margin (1.3)**: prove `existsUnique_isHardMarginSolution`. The suppliers are in the tree: [`affineMargin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AffineMargin.html#TauCeti.affineMargin) and [`isGreatest_affineMargin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/AffineMargin.html#TauCeti.isGreatest_affineMargin) from ThresholdFunctionsAndMargins.
- **Lagrangian duality (2.2)**: define `dualObjective` and `dualFeasible` and prove `isGreatest_dualObjective`, meaning feasibility exactly when the dual is bounded, a dual optimum of `‖w‖²/2`, and maximizers that are exactly the multiplier vectors. It uses 2.1 together with [`isGreatest_margin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Margin.html#TauCeti.isGreatest_margin), which is present.
- **Soft margin (3.1, 3.2)**: existence of a minimizer of the regularized hinge loss and uniqueness of its `w`, then the recovery of the hard-margin solutions when `2λmαᵢ ≤ 1`. Step 3.1 needs nothing from this roadmap, and step 3.2 needs only 2.1, which is done.
- **Measurable hard-margin rule (4.1)**: this waits on 1.3 and 2.2.
- **Leave-one-out bound (4.2)**: this waits on 1.3. Its deterministic step uses the converse of 2.1, which is already available.
