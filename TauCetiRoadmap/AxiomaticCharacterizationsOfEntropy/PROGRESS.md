# Progress log: AxiomaticCharacterizationsOfEntropy

An append-only record of what landed on the AxiomaticCharacterizationsOfEntropy roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f34e5fd4e3e88888bc47096cee3b431fd3651df2","prs":[60823],"roadmap":"AxiomaticCharacterizationsOfEntropy","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
## AxiomaticCharacterizationsOfEntropy: 2026-12-17 to 2026-12-17 (`f34e5fd` to `c30a3a6`)

The roadmap's first result is its first milestone, the measurable logarithm equation on the unit interval: a function measurable on `(0, 1]` with `f(xy) = f(x) + f(y)` there is [`c log x`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_mul_log_of_map_mul_Ioc) (TauCeti#60823). It is proved, as the roadmap suggests, by turning the equation into the Cauchy equation on the half-line and letting Mathlib's continuity of measurable additive maps do the work. The intermediate steps are stated in their own right: any function additive on `[0, ∞)` has an [odd extension to an additive map on all of ℝ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_addMonoidHom_eq_of_map_add_Ici), a [measurable additive function on the half-line is linear](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.apply_eq_smul_of_map_add_Ici), and the logarithm equation is also solved for [functions with values in a real normed space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_log_smul_of_map_mul_Ioc).

This is the input to the characterization of relative entropy in Layer 3. The rest of Layer 1 has not started: the Erdős–Kátai–Máté theorem that Faddeev's theorem rests on, the product formula of the q-logarithm, and the q-logarithm equation. No entropy has been defined yet.

<!--tauceti-progress:v1 {"from_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a","prs":[68387],"roadmap":"AxiomaticCharacterizationsOfEntropy","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
## AxiomaticCharacterizationsOfEntropy: 2026-12-17 to 2026-12-25 (`c30a3a6` to `f4d86a5`)

The second milestone of Layer 1 landed: the [Erdős–Kátai–Máté theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/ErdosKataiMate.html#TauCeti.exists_eq_mul_log_of_logarithmic) (TauCeti#68387). A real sequence with `f(mn) = f(m) + f(n)` for all positive `m` and `n`, whose increments `f(n + 1) − f(n)` are eventually at least `−ε` for every `ε > 0`, is `c log n`. It is stated exactly as the roadmap's milestone 1.2, and it is the only input to Faddeev's theorem that comes from outside Layer 2. The same file also has a [companion statement for functions additive only on coprime arguments](https://taucetiproject.org/docs/TauCeti/NumberTheory/ArithmeticFunction/ErdosKataiMate.html#ArithmeticFunction.IsAdditiveOnCoprime.exists_eq_smul_log), which likewise concludes that `f` is a multiple of `log`.

Layer 1 now lacks only the q-logarithm: its product formula and the q-logarithm equation. The entropy characterizations themselves have not started, and none of the roadmap's own definitions (composite distributions, dominated pairs, Hill numbers) exists yet.
