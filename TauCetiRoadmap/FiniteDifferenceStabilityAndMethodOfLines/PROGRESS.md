# Progress log: FiniteDifferenceStabilityAndMethodOfLines

An append-only record of what landed on the FiniteDifferenceStabilityAndMethodOfLines roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"a362dabeacd99833463a81c0da75d205ff756c7e","prs":[53882],"roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
## FiniteDifferenceStabilityAndMethodOfLines: 2026-12-05 to 2026-12-05 (`a362dab` to `2b41f50`)

The first work on this roadmap is the positivity half of its time-stepping layer. [Unconditional positivity of backward Euler](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.backwardEuler_nonneg) says that if forward Euler steps keep a state nonnegative under a step restriction `ατ ≤ 1`, then a backward Euler step keeps it nonnegative for every step size, provided the implicit equation has a solution depending continuously on the step and the data; uniqueness is not needed. On top of it, [explicit Shu–Osher forms](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.shuOsher_explicit_nonneg) and [diagonally implicit Shu–Osher forms](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.shuOsher_nonneg) preserve positivity of every stage under the coefficient condition `ατ q_ij ≤ p_ij`, the implicit case additionally assuming the backward Euler solution is unique (TauCeti#53882). The fields may depend on time, evaluated at nonnegative stage offsets, and the source's `α > 0` is dropped: a small lemma shows that for `α ≤ 0` the hypothesis forces the field itself to be nonnegative on nonnegative states.

Still missing from the layer are strong stability preservation for convex functionals, the Jensen-inequality version of the explicit result, and the worked checks (SSPRK2, SSPRK3 and the negative controls). The other seven layers, from the five-point scheme through the Kreiss matrix theorem to Barles–Souganidis, have not started.
