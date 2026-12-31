# Progress log: HardyAndRellichInequalitiesInSeveralVariables

An append-only record of what landed on the HardyAndRellichInequalitiesInSeveralVariables roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"c6c35f48660baf6a9ff04da6fe367f27197ddd55","prs":["forgejo:https://git.taucetiproject.org/taucetiproject/tauceti@1#21052"],"roadmap":"HardyAndRellichInequalitiesInSeveralVariables","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
## HardyAndRellichInequalitiesInSeveralVariables: 2026-12-26 to 2026-12-26 (`c6c35f4` to `70bbc0d`)

Hardy's inequality with power weights now comes with both halves of its optimality statement (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/21052). [The best-constant theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Euclidean/Sharp.html#TauCeti.hardy_fderiv_rpow_weight_sharp) shows that `(p/|n + s − p|)^p` cannot be lowered: for every smaller constant there is a smooth real function, supported in a compact set away from the origin, that violates the inequality. [The critical-exponent theorem](https://taucetiproject.org/docs/TauCeti/Analysis/Inequalities/Hardy/Euclidean/Sharp.html#TauCeti.hardy_fderiv_rpow_weight_critical_unbounded) shows that when `p = n + s` no finite constant works, so in particular the plane has no inequality `∫ u²/|x|² ≤ C ∫ |∇u|²`. Both hold on any nontrivial finite-dimensional inner product space with any additive Haar measure, and for every `p > 0`, which is more than the roadmap's `p ≥ 1`.

The proofs use the roadmap's test family `|x|^(−a) ψ(log|x| / R)`. The window built the [radial logarithmic profile](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/Hardy/Radial/LogProfile.html#TauCeti.radialLogProfile) `r ↦ r^(−a) φ(log r)`, extended by zero, together with its derivative, smoothness and support lemmas. It also added [integration in logarithmic polar coordinates](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Radial/LogPolar.html#TauCeti.lintegral_norm_rpow_neg_finrank_mul_comp_log_norm), `∫ |x|^(−n) G(log|x|) = n μ(B₁) ∫ G`. Once the powers of `|x|` combine into the scale-invariant weight, this reduces both sides of Hardy's inequality to integrals on the line. The same pair is what the sharpness of the Rellich constant will need.

Strictness of Hardy's inequality in several variables is still not in the tree, and neither Rellich's inequality nor the convex-domain inequality has been started.
