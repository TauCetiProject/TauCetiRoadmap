# Progress log: ComparisonOfMarkovChains

An append-only record of what landed on the ComparisonOfMarkovChains roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"5e9ac3e5786b08a3ba86862e6e74638c73da8424","prs":[55164],"roadmap":"ComparisonOfMarkovChains","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
## ComparisonOfMarkovChains: 2026-12-08 to 2026-12-08 (`5e9ac3e` to `d5573ad`)

The comparison of logarithmic Sobolev constants between two chains on a finite state space has landed, which is item 3.2 of the roadmap (TauCeti#55164). Suppose `π` is a stationary probability for `κ`, `π` is absolutely continuous with respect to `π'`, and `E' ≤ a E`. Then [`logSobolevConstant_le_of_dirichletForm_le`](https://taucetiproject.org/docs/TauCeti/Probability/MarkovChain/LogSobolev/Comparison.html#ProbabilityTheory.Kernel.logSobolevConstant_le_of_dirichletForm_le) bounds the second log-Sobolev constant by the first, times `a`, times the largest ratio `π(x)/π'(x)`. The roadmap asks for `π'` to be positive everywhere, and absolute continuity is a weaker hypothesis. The entropy step has its own statement, the [comparison of entropies](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Finite/Comparison.html#MeasureTheory.Measure.entropy_le_iSup_measureReal_div_mul_entropy) `Ent_π(g) ≤ c · Ent_π'(g)`. It rests on the [variational formula for entropy](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Entropy/Duality.html#MeasureTheory.Measure.entropy_le_integral_mul_log_sub), which says that `Ent_μ(g)` is at most `∫ (g (log g − log u) − (g − u)) dμ` for every constant `u > 0`.

The rest of the work is support: comparing integrals on a finite space when one measure's point masses dominate the other's, and edge cases of Dirichlet forms. These include the fact that a negative comparison constant forces both forms to vanish. Nothing in this window touches paths and edge loads (Layer 1), walks on groups (Layer 2) or the eigenvalue-by-eigenvalue comparison (3.1).
