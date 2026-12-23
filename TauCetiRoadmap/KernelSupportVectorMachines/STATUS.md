<!--tauceti-status:v1 {"roadmap":"KernelSupportVectorMachines","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the dual with offset and interval of optimal offsets (isMinOn_softObjective_iff); the Jaakkola–Haussler leave-one-out inequality","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"3f96353bd47c02641209b294a1a1bca095b7bed2acabcd4697ad51da9509bca1","roadmap":"KernelSupportVectorMachines","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: KernelSupportVectorMachines

This file documents the status of the KernelSupportVectorMachines roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The machine without offset and its box-constrained dual are done, and that is most of Layer 1. The dual with an offset and the Jaakkola–Haussler leave-one-out inequality, the rest of Layer 1, are still to come. The statistical part (continuity and measurability, the oracle inequality, calibration and consistency, the uniform margin bound) has not begun.

### Named results

- **The box-constrained dual without offset**: for `λ > 0` and `C = (2λn)⁻¹`, the dual objective has a maximizer on `[0, C]ⁿ`. A box point is a maximizer exactly when the margins of its kernel expansion satisfy the complementary-slackness conditions, and for every maximizer the machine equals that expansion and its objective value is `2λ` times the dual value ([`isMaxOn_kernelDual_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.isMaxOn_kernelDual_iff)).
- **The duality identity**: the gap between the training objective at `h` and `2λ` times the dual at `α` is `λ‖h − h_α‖²` plus slack terms that are nonnegative on the box ([`svmObjective_sub_two_mul_kernelDual`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.svmObjective_sub_two_mul_kernelDual)). This gives weak duality ([`two_mul_kernelDual_le_svmObjective`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.two_mul_kernelDual_le_svmObjective)).
- **Uniqueness of the machine**: for `λ > 0`, the machine is the unique minimizer of its objective ([`isMinOn_svmObjective_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.isMinOn_svmObjective_iff)).

### Notable definitions and infrastructure

- **The machine and its objective**: [`svm`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.svm) minimizes [`svmObjective`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.svmObjective), the averaged hinge loss plus `λ‖h‖²` on a reproducing-kernel Hilbert space. All later layers are stated for this machine.
- **The dual and the kernel expansion**: [`kernelDual`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.kernelDual) and [`kernelExpansion`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/SupportVectorMachine/Basic.html#TauCeti.kernelExpansion), the latter linear in `α`. The dual comes with an exact concave-quadratic expansion and a one-coordinate update formula. The leave-one-out argument of 1.3 needs this update formula.

### Roadmap coverage

Layer 1 is partial. Section 1.1 (the machine and its uniqueness) and the without-offset half of 1.2 are proved. Two parts remain: the with-offset half of 1.2 (`isMinOn_softObjective_iff`) and 1.3 (`labelSign_mul_sum_le_loo`). The index also has no `hingeLoss` or `signClassifier` for this roadmap. Layers 2, 3 and 4 are untouched: the index has none of their targets, from `measurable_svm_apply` and the oracle inequality to hinge calibration, universal consistency, universality of the Gaussian kernel and the uniform margin bound. Some supplier material is already present: the Gaussian kernel and its [strict positive definiteness](https://taucetiproject.org/docs/TauCeti/Analysis/PositiveDefinite/Kernel/Gaussian.html#TauCeti.posDef_gaussianKernel), the predicate `IsUniversalKernel`, and the risk vocabulary `labelSign` and `classificationError`.

## The frontier

- **The dual with offset** (1.2, `isMinOn_softObjective_iff`): attainment on the box cut by `Σ αᵢyᵢ = 0`, characterization of the optimal pairs `(h, b)`, and the closed interval of optimal offsets. The README's route uses the Slater-form KKT theorem `exists_kkt_of_slater` and the objective `softObjective`, and the index has neither. Tau Ceti does have KKT multipliers under constraint qualifications, and they may serve instead.
- **The Jaakkola–Haussler inequality** (1.3): the lower bound on the leave-one-out margin read off any dual maximizer. Its route needs only the without-offset dual, which is now in place, together with the one-coordinate update of the dual.
- **Continuity and measurability of the machine** (2.1): the Hölder bound in the sample points and joint measurability of `(S, x) ↦ svm S x`. This opens the statistical layers.
- **The oracle inequality** (2.2): the expected hinge risk of the machine is at most `R(h) + λ‖h‖² + r²/(λn)`. It depends on 2.1 and on uniform stability from StatisticalLearningTheory.
- **Gaussian universality** (3.3): the Gaussian kernel is universal on compact subsets of `ℝᵈ`. The index has the kernel and the universality predicate, but not this theorem.
