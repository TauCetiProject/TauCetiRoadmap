<!--tauceti-status:v1 {"roadmap":"OnlineLearningAndLittlestoneDimension","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"littlestoneDim, the split characterization, the VC and log₂|H| comparisons, and the thresholds on ℕ","state":"partial"},{"id":"Layer 2","remaining":"Littlestone's theorem (isLeast_mistakeBound), via the standard optimal learner","state":"partial"},{"id":"Layer 3","remaining":"the hinge-loss bound card_perceptronUpdates_le_hinge","state":"partial"}],"readme_sha":"f63b7318a3d616774b38162098ad87c56909c0ae142a357d9b9f8056ca4092d5","roadmap":"OnlineLearningAndLittlestoneDimension","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: OnlineLearningAndLittlestoneDimension

This file documents the status of the OnlineLearningAndLittlestoneDimension roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two concrete mistake bounds are proved: the halving bound for finite classes and Novikoff's bound for the perceptron. The Littlestone dimension, which the roadmap's main theorem is about, has not yet been defined. Only shattered mistake trees exist so far, so Littlestone's theorem and the comparison with the VC dimension have not begun.

### Named results

- **Novikoff's bound** — if the instances have norm at most `R`, the labels have absolute value at most `1` (the roadmap's `±1` labels included), and `u` separates the examples with margin `γ > 0`, then the perceptron updates at most `(R‖u‖/γ)²` times, regardless of the dimension of the space ([`card_perceptronUpdates_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron.html#TauCeti.card_perceptronUpdates_le); a [variant](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron.html#TauCeti.card_perceptronUpdates_le_of_forall_mem) assumes the hypotheses only on the update rounds).
- **The halving bound** — on a finite class, the learner that follows the majority of the consistent members, breaking ties towards `true`, makes at most `⌊log₂ |H|⌋` mistakes on every realizable sequence ([`mistakeBound_halvingLearner_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Halving.html#Set.mistakeBound_halvingLearner_le)). Its key step is that [every mistake at least halves the version space](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Halving.html#Set.two_mul_ncard_versionSpace_append_singleton_le).

### Notable definitions and infrastructure

- **Learners and mistake bounds.** A [learner](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/MistakeBound.html#TauCeti.Learner) is a map from history and instance to a label. Its [mistake bound](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/MistakeBound.html#TauCeti.mistakeBound) on a class is the supremum in `ℕ∞` over realizable sequences. The [version space](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/MistakeBound.html#Set.versionSpace) tracks the members of the class still consistent with the data. These are the objects that both halves of Littlestone's theorem will be stated in.
- **Shattered mistake trees.** [`IsShatteredTree`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Littlestone.html#Set.IsShatteredTree) uses the roadmap's tree convention, with nodes addressed by lists of answers. It is monotone in the class and downward closed in the depth. It is the input from which the Littlestone dimension will be defined as a supremum.
- **The perceptron's two estimates.** The perceptron weight is the [sum over update rounds](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron.html#TauCeti.perceptronWeight_eq_sum). Two estimates bound it: [its squared norm](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron.html#TauCeti.norm_perceptronWeight_sq_le) is at most `R²` per update, and [its inner product with `u`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron.html#TauCeti.mul_card_perceptronUpdates_le_inner) grows by at least `γ` per update. These are exactly the two inputs the hinge-loss bound needs.

### Roadmap coverage

All three layers are partial. In Layer 1, shattered trees and their basic monotonicity (part of 1.1) are in place. The Littlestone dimension, the split characterization, the bounds by the VC dimension and by `⌊log₂ |H|⌋` (1.2) and the thresholds on `ℕ` (1.3) are all absent. In Layer 2, the definitions (2.1) and the halving bound (2.2) are done, and Littlestone's theorem (2.3) is not. In Layer 3, the perceptron sequence (3.1) and Novikoff's bound (3.2) are done, and the hinge-loss bound (3.3) is not.

## The frontier

- **The Littlestone dimension and the split characterization.** Define `littlestoneDim` as the supremum of shattered depths in `ℕ∞`, and prove its monotonicity. Also prove the split characterization (a tree of depth `d + 1` is shattered exactly when some instance splits the class into two parts shattering depth `d`) and the criterion for dimension `0`. Everything else in Layers 1 and 2 waits on this.
- **The hinge-loss bound.** `M ≤ L + R‖u‖√L + R²‖u‖²` for an arbitrary `u`. Both estimates it needs are already proved. What remains is the quadratic inequality in `√M` and the edge case `T = 0`.
- **Littlestone's theorem.** The lower bound comes from an adversary walking down a shattered tree. The upper bound needs the standard optimal learner, which must rank an empty part below a one-member part, as the README warns. It depends on the split characterization and can reuse the existing version space.
- **Comparison with the VC dimension and the class size.** This needs `vcDimSet` copied in from MathematicalStatisticsAsymptotic. The `⌊log₂ |H|⌋` bound needs only the dimension's definition and an injectivity count.
- **Thresholds on `ℕ`.** The separating example: VC dimension `1` and infinite Littlestone dimension, through binary-search trees. It depends on the two items above.
