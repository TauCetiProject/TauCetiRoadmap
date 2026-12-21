<!--tauceti-status:v1 {"roadmap":"OnlineLearningAndLittlestoneDimension","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"vcDimSet and vcDimSet_le_littlestoneDim (1.2), and the thresholds on ℕ with VC dimension 1 and infinite Littlestone dimension (1.3)","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"f63b7318a3d616774b38162098ad87c56909c0ae142a357d9b9f8056ca4092d5","roadmap":"OnlineLearningAndLittlestoneDimension","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: OnlineLearningAndLittlestoneDimension

This file documents the status of the OnlineLearningAndLittlestoneDimension roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's summit, Littlestone's theorem, is proved, and Layers 2 and 3 are complete: the halving bound, the perceptron's Novikoff and hinge-loss bounds, and the identification of the optimal mistake bound with the Littlestone dimension. Only part of Layer 1 is still open: the comparison with the VC dimension and the thresholds on `ℕ` that separate the two dimensions.

### Named results

- **Littlestone's theorem**: for every class, finite or infinite, the Littlestone dimension is the least mistake bound a deterministic learner can achieve on realizable sequences, and the standard optimal learner attains it ([`isLeast_mistakeBound`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/StandardOptimalLearner.html#Set.isLeast_mistakeBound)). Its corollary, [online learnability](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/StandardOptimalLearner.html#Set.exists_mistakeBound_lt_top_iff), says some learner has a finite mistake bound exactly when the dimension is finite.
- **The halving bound**: on a finite class, the majority vote of the consistent members, with ties broken towards `true`, makes at most `⌊log₂ |H|⌋` mistakes on every realizable sequence ([`mistakeBound_halvingLearner_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Halving.html#Set.mistakeBound_halvingLearner_le)).
- **Novikoff's bound**: if the instances have norm at most `R` and `u` separates the examples with margin `γ > 0`, the perceptron updates at most `(R‖u‖/γ)²` times, independently of the dimension ([`card_perceptronUpdates_le`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron/Basic.html#TauCeti.card_perceptronUpdates_le)). The stated hypothesis is labels of absolute value at most `1`, which covers the roadmap's `±1`.
- **The perceptron hinge-loss bound**: with no separability assumption, the number of updates is at most `L + R‖u‖√L + R²‖u‖²` for any `u`, where `L` is the hinge loss of `u` on the update rounds ([`card_perceptronUpdates_le_hinge`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/Perceptron/HingeLoss.html#TauCeti.card_perceptronUpdates_le_hinge)).
- **The size bound for the Littlestone dimension**: a finite class has dimension at most `⌊log₂ |H|⌋` ([`littlestoneDim_le_log_ncard`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/LittlestoneDim.html#Set.littlestoneDim_le_log_ncard)), with equality for [the class of all classifiers](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/LittlestoneDim.html#Set.littlestoneDim_univ_eq_log_ncard) on a finite type.

### Notable definitions and infrastructure

- **The Littlestone dimension and the split characterization.** The [Littlestone dimension](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/LittlestoneDim.html#Set.littlestoneDim) is the supremum in `ℕ∞` of the depths of the shattered mistake trees. Under [the split characterization](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/LittlestoneDim.html#Set.exists_isShatteredTree_succ_iff), a tree of depth `d + 1` is shattered exactly when some instance splits the class into two parts that each shatter depth `d`. This is the step that makes the standard optimal learner's mistakes lower the dimension of the version space.
- **The standard optimal learner.** The [learner](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/StandardOptimalLearner.html#Set.standardOptimalLearner) predicts the label whose part of the version space shatters the deeper trees. Comparing parts by shattered trees rather than by dimension ranks an empty part below a one-member part, which avoids the failure the README warns about.
- **Learners, mistake bounds and version spaces.** A [learner](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/MistakeBound.html#TauCeti.Learner) maps a history and an instance to a label. Its [mistake bound](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/MistakeBound.html#TauCeti.mistakeBound) is a supremum in `ℕ∞` over realizable sequences, and the [version space](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/MistakeBound.html#Set.versionSpace) is shared by the halving and standard optimal learners.

### Roadmap coverage

Layers 2 and 3 are done. That covers learners and mistake bounds (2.1), the halving bound (2.2), Littlestone's theorem with its learnability corollary (2.3), the perceptron sequence (3.1), Novikoff's bound (3.2) and the hinge-loss bound (3.3). Layer 1 is partial. Section 1.1 is done, including its checks on the pair `{h, not ∘ h}`, the point indicators and the class of all classifiers. The `⌊log₂ |H|⌋` half of 1.2 is done. Still missing are the other half of 1.2 (copying `vcDimSet` and proving `vcDimSet_le_littlestoneDim`) and all of 1.3. A search of the tree finds no VC dimension and no thresholds class anywhere in the project.

## The frontier

- **The VC dimension and its comparison with the Littlestone dimension.** Copy `vcDimSet` from MathematicalStatisticsAsymptotic 3.5. Then prove that the VC dimension of a class is at most its Littlestone dimension, by turning a shattered set into a tree whose nodes at depth `i` all carry the same instance.
- **Thresholds on `ℕ`.** Prove that the class `x ↦ (x < a)` has VC dimension `1` and infinite Littlestone dimension. The infinite part needs binary-search trees, which [`littlestoneDim_eq_top_iff`](https://taucetiproject.org/docs/TauCeti/Statistics/Learning/Online/LittlestoneDim.html#Set.littlestoneDim_eq_top_iff) reduces to shattering at every depth. The VC half waits on the item above. Once this lands, Littlestone's theorem gives every learner on this class an infinite mistake bound.
