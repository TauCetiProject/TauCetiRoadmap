<!--tauceti-status:v1 {"roadmap":"AxiomaticCharacterizationsOfEntropy","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","ts":"2026-12-17T03:03:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the Erdős–Kátai–Máté theorem (1.2), the q-logarithm and its product formula (1.3), and the q-logarithm equation (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"9bd41927d7c374ca8230db5ff8c8b71e3868c31be6cc3f91b91a1b4b5fa5cef6","roadmap":"AxiomaticCharacterizationsOfEntropy","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
# Status: AxiomaticCharacterizationsOfEntropy

This file documents the status of the AxiomaticCharacterizationsOfEntropy roadmap up until `c30a3a6` (2026-12-17T03:03:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first functional equation is proved: measurable solutions of the logarithm equation on `(0, 1]`. The rest of Layer 1 is open, and none of the entropy characterizations in Layers 2–4 has begun. None of the roadmap's definitions (distributions, composites, the q-logarithm, Hill numbers) exists yet.

### Named results

- **Measurable logarithms on the unit interval** — if `f` is measurable on `(0, 1]` and `f(xy) = f(x) + f(y)` there, then `f = c log` on `(0, 1]` ([`exists_eq_mul_log_of_map_mul_Ioc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_mul_log_of_map_mul_Ioc)). This is milestone 1.1, the regularity input for the characterization of relative entropy. A version for functions valued in a real normed space is also proved ([`exists_eq_log_smul_of_map_mul_Ioc`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_log_smul_of_map_mul_Ioc)).

### Notable definitions and infrastructure

- **Cauchy's equation on a half-line** — a function additive on `[0, ∞)` extends to an additive map on ℝ ([`exists_addMonoidHom_eq_of_map_add_Ici`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_addMonoidHom_eq_of_map_add_Ici)), and when it is measurable it is linear there ([`apply_eq_smul_of_map_add_Ici`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.apply_eq_smul_of_map_add_Ici)). These are what the logarithm equation reduces to through `u ↦ f(e^(−u))`.

### Roadmap coverage

Layer 1 is partial. Milestone 1.1 is done. The Erdős–Kátai–Máté theorem (1.2), the product formula of the q-logarithm (1.3) and the q-logarithm equation (1.4) are missing: the tree index has no theorem on logarithmic sequences `f(mn) = f(m) + f(n)` with a liminf bound on increments, and no Tsallis-type `qLog`. The only `TauCeti.qLog` in the tree is an unrelated theta-function q-logarithm. Layers 2, 3 and 4 are untouched. The index has no composite distributions, no chain rule for entropy of composites, no density of rational distributions, no Faddeev or information-loss theorem, no finite-vector `relEntropy` on dominated pairs, and no q-logarithmic entropy or Hill numbers.

## The frontier

- **The q-logarithm product formula (1.3)** — define `qLog q x = (x^(1−q) − 1)/(1 − q)` (and `log x` at `q = 1`) and prove `qLog q (xy) = qLog q x + x^(1−q) qLog q y` for `x, y > 0`. This is a short computation that unblocks 1.4 and all of Layer 4. The name `TauCeti.qLog` is already taken by the theta-function q-logarithm, so the new definition needs a namespace that keeps them apart.
- **The Erdős–Kátai–Máté theorem (1.2)** — a completely additive `f : ℕ → ℝ` whose increments satisfy `liminf (f(n+1) − f(n)) ≥ 0` is `c log n`. It needs only real arithmetic, and it is the one prerequisite for Faddeev's theorem that comes from outside Layer 2.
- **The chain rule and rational density (2.1, 2.2)** — define `composite` and prove `entropy (composite w p) = entropy w + ∑ wᵢ entropy pⁱ`, plus density of the positive-rational distributions in the closed simplex. Both are independent of Layer 1 and can start now.
- **Characterization of relative entropy (3.1)** — its functional-equation input, 1.1, is done. What remains is the definitions `IsDominatedPair` and `relEntropy` and Leinster's reduction to the function `L(α) = I((1,0),(α,1−α))`.
- **The q-logarithm equation (1.4)** — waits on 1.3. It also needs the multiplicative and additive equations on all of `(0, ∞)`, which are the argument of 1.1 without the extension step.
