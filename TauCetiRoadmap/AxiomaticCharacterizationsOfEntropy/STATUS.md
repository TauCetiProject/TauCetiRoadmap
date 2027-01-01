<!--tauceti-status:v1 {"roadmap":"AxiomaticCharacterizationsOfEntropy","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the q-logarithm and its product formula (1.3), and the q-logarithm equation (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9bd41927d7c374ca8230db5ff8c8b71e3868c31be6cc3f91b91a1b4b5fa5cef6","roadmap":"AxiomaticCharacterizationsOfEntropy","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: AxiomaticCharacterizationsOfEntropy

This file documents the status of the AxiomaticCharacterizationsOfEntropy roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the four functional equations of Layer 1 are proved: measurable logarithms on `(0, 1]` and the Erdős–Kátai–Máté theorem. The q-logarithm is still to come, and none of the entropy characterizations in Layers 2–4 has begun.

### Named results

- **The Erdős–Kátai–Máté theorem** — a real sequence that is additive on all positive products, `f(mn) = f(m) + f(n)`, and whose increments `f(n + 1) − f(n)` are eventually at least `−ε` for every `ε > 0`, is `c log n` ([`exists_eq_mul_log_of_logarithmic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/ErdosKataiMate.html#TauCeti.exists_eq_mul_log_of_logarithmic)). This is milestone 1.2, the number-theoretic step in Faddeev's theorem. A companion statement treats functions additive only on coprime arguments ([`IsAdditiveOnCoprime.exists_eq_smul_log`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/ErdosKataiMate.html#ArithmeticFunction.IsAdditiveOnCoprime.exists_eq_smul_log)).
- **Measurable logarithms on the unit interval** — if `f` is measurable on `(0, 1]` and `f(xy) = f(x) + f(y)` there, then `f = c log` on `(0, 1]` ([`exists_eq_mul_log_of_map_mul_Ioc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_mul_log_of_map_mul_Ioc)). This is milestone 1.1, the regularity input for the characterization of relative entropy. A version for functions valued in a real normed space is also proved ([`exists_eq_log_smul_of_map_mul_Ioc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_log_smul_of_map_mul_Ioc)).

### Notable definitions and infrastructure

- **Cauchy's equation on a half-line** — a function additive on `[0, ∞)` extends to an additive map on ℝ ([`exists_addMonoidHom_eq_of_map_add_Ici`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_addMonoidHom_eq_of_map_add_Ici)), and when it is measurable it is linear there ([`apply_eq_smul_of_map_add_Ici`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.apply_eq_smul_of_map_add_Ici)). The logarithm equation reduces to these through `u ↦ f(e^(−u))`, and the q-logarithm equation (1.4) needs the same argument on all of `(0, ∞)`.
- **Entropy and power means from the neighbouring roadmap** — the library now holds Shannon entropy of a real vector ([`TauCeti.entropy`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Majorization/Entropy.html#TauCeti.entropy)) and the weighted power mean with the geometric mean at exponent zero ([`TauCeti.powerMean`](https://taucetiproject.org/docs/TauCeti/Analysis/MeanInequalities/PowerMean.html#TauCeti.powerMean)). These are the two definitions this roadmap takes from MeansMajorizationAndDiscreteInequalities, so Layers 2 and 4 can build on them directly rather than on copies.

### Roadmap coverage

Layer 1 is partial: 1.1 and 1.2 are done; the q-logarithm with its product formula (1.3) and the q-logarithm equation (1.4) are missing. The tree index has no Tsallis-type q-logarithm; the only `TauCeti.qLog` is the unrelated theta-function q-logarithm. Layers 2, 3 and 4 are untouched. A search of the index finds no composite distributions or chain rule for the entropy of composites, no density of positive-rational distributions, no Faddeev or information-loss theorem, no finite-vector relative entropy on dominated pairs, and no q-logarithmic entropy, escort distribution or Hill number.

## The frontier

- **The q-logarithm product formula (1.3)** — define `qLog q x = (x^(1−q) − 1)/(1 − q)`, with `log x` at `q = 1`, and prove `qLog q (xy) = qLog q x + x^(1−q) qLog q y` for `x, y > 0`. It is a short computation that unblocks 1.4 and all of Layer 4. The new definition needs a namespace that keeps it apart from the existing theta-function `TauCeti.qLog`.
- **The chain rule and rational density (2.1, 2.2)** — define `composite` and prove `entropy (composite w p) = entropy w + ∑ wᵢ entropy pⁱ`, and prove that distributions with positive rational entries are dense in the closed simplex. With 1.2 now in place, these are the last prerequisites for Faddeev's theorem (2.3).
- **Faddeev's theorem, chain-rule form (2.3)** — waits only on 2.1 and 2.2. The Erdős–Kátai–Máté theorem supplies the step from `I(uₙ)` to `c log n`.
- **Characterization of relative entropy (3.1)** — its functional-equation input, 1.1, is done. What remains is the definitions `IsDominatedPair` and `relEntropy` and Leinster's reduction to the function `L(α) = I((1,0),(α,1−α))`.
- **The q-logarithm equation (1.4)** — waits on 1.3. It also needs the additive and multiplicative equations on all of `(0, ∞)`, which are the argument of 1.1 without the extension step.
