# Progress log: AxiomaticCharacterizationsOfEntropy

An append-only record of what landed on the AxiomaticCharacterizationsOfEntropy roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"f34e5fd4e3e88888bc47096cee3b431fd3651df2","prs":[60823],"roadmap":"AxiomaticCharacterizationsOfEntropy","to_sha":"c30a3a6b07ddb65b179720eec14e38e17bef8f4a"}-->
## AxiomaticCharacterizationsOfEntropy: 2026-12-17 to 2026-12-17 (`f34e5fd` to `c30a3a6`)

The roadmap's first result is its first milestone, the measurable logarithm equation on the unit interval: a function measurable on `(0, 1]` with `f(xy) = f(x) + f(y)` there is [`c log x`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_mul_log_of_map_mul_Ioc) (TauCeti#60823). It is proved, as the roadmap suggests, by turning the equation into the Cauchy equation on the half-line and letting Mathlib's continuity of measurable additive maps do the work. The intermediate steps are stated in their own right: any function additive on `[0, ∞)` has an [odd extension to an additive map on all of ℝ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_addMonoidHom_eq_of_map_add_Ici), a [measurable additive function on the half-line is linear](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.apply_eq_smul_of_map_add_Ici), and the logarithm equation is also solved for [functions with values in a real normed space](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/MeasurableLogarithm.html#TauCeti.exists_eq_log_smul_of_map_mul_Ioc).

This is the input to the characterization of relative entropy in Layer 3. The rest of Layer 1 has not started: the Erdős–Kátai–Máté theorem that Faddeev's theorem rests on, the product formula of the q-logarithm, and the q-logarithm equation. No entropy has been defined yet.
