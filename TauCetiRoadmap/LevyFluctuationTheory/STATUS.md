<!--tauceti-status:v1 {"roadmap":"LevyFluctuationTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"diffuseTime_iff for finite Lévy measure with nonzero drift; the splitting at an exponential time (§1.2); the analytic factors K(q,b) (§1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"}],"readme_sha":"d0840420d4712f09e45730c90f8208f80a3dfc90ee885bb5b28a79cc42721bcb","roadmap":"LevyFluctuationTheory","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: LevyFluctuationTheory

This file documents the status of the LevyFluctuationTheory roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 has begun, and §1.1 (record times and ties) is almost finished: the supremum time is measurable and, when the process spends no time at zero, almost surely unique. The space-time Wiener–Hopf splitting (§1.2) and the analytic factors (§1.3) have not been started. Nothing has landed yet for Layer 2 (local times and the ladder process) or Layer 3 (renewal).

### Named results

- **Uniqueness of the supremum time** — a Lévy process in law that spends no time at zero reaches its supremum over the horizon at exactly one time, counting left-limit maxima, for almost every horizon and almost surely ([`ae_ae_apply_eq_runningSup_or_leftLim_eq_runningSup_iff`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/UniqueSupremum.html#TauCeti.IsLevyProcessInLaw.ae_ae_apply_eq_runningSup_or_leftLim_eq_runningSup_iff)).
- **The supremum time as last record** — under the same hypothesis, the supremum time is the last point up to the horizon of the closure of the record set ([`ae_ae_isGreatest_supTime`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/UniqueSupremum.html#TauCeti.IsLevyProcessInLaw.ae_ae_isGreatest_supTime)).
- **Doeblin's criterion, diffuse direction** — a Lévy process with a Gaussian part or an infinite Lévy measure spends no time at zero ([`diffuseTime_of_triplet`](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/DiffuseTime.html#TauCeti.IsLevyProcessInLaw.diffuseTime_of_triplet)).
- **Independence of past and future increments** — for any random càdlàg path with independent increments starting at zero, the path stopped at a fixed time is independent of the path restarted there ([`indepFun_cadlag_stop_restart`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Filtration.html#ProbabilityTheory.HasIndepIncrements.indepFun_cadlag_stop_restart)).

### Notable definitions and infrastructure

- **Spending no time at zero** ([`DiffuseTime`](https://taucetiproject.org/docs/TauCeti/Probability/Process/Occupation/DiffuseTime.html#TauCeti.DiffuseTime)) is the standing hypothesis of the whole roadmap. It is stable under negation, and for Lévy processes it extends to [every level](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/DiffuseTime.html#TauCeti.IsLevyProcessInLaw.ae_ae_ne_of_diffuseTime), so the dual process is covered automatically.
- **The supremum time** $G_t$ of a real càdlàg path ([`Cadlag.supTime`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/SupremumTime.html#TauCeti.Cadlag.supTime)) is [jointly Borel](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/SupremumTime.html#TauCeti.Cadlag.measurable_supTime₂) in path and time and is characterised as the least maximizing time. Together with interval suprema and their behaviour under restart, it is the path-level input the splitting of §1.2 will read.
- **A Fubini theorem for independent variables** ([`IndepFun.ae_prodMk_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Independence/Fubini.html#ProbabilityTheory.IndepFun.ae_prodMk_iff)) converts almost-sure statements about a pair of independent variables into almost-sure statements about one of them with the other frozen. This is the conditioning step in the three-exponential-lengths argument.

### Roadmap coverage

Layer 1 is partial. §1.1 is done apart from one case of the marginal criterion `diffuseTime_iff`. The proved parts are the joint measurability of $(G_t,S_t)$ (with [`measurable_runningSup₂`](https://taucetiproject.org/docs/TauCeti/Probability/Process/SkorokhodSpace/Extrema.html#TauCeti.Cadlag.measurable_runningSup₂)), the pathwise dual properties, the preservation of both hypotheses under negation, uniqueness of the epoch, and the last-record property. For the criterion, the Gaussian and infinite-measure directions are proved, and the tree also records the [atom at zero of a compound Poisson process with zero drift](https://taucetiproject.org/docs/TauCeti/Probability/LevyProcesses/Jump/Summable.html#TauCeti.IsLevyProcessInLaw.expNeg_le_measure_eq_zero). Still missing is the finite-Lévy-measure case with nonzero linear drift, beyond [deterministic drift](https://taucetiproject.org/docs/TauCeti/Probability/Process/Occupation/DiffuseTime.html#TauCeti.diffuseTime_drift). I found nothing in the tree for §1.2 (`split`, `fourier_factors`) or §1.3 (the kernel $K(q,b)$, `transform`, `product`). Layers 2 and 3 are untouched. The tree has no regularity criterion, return-time restart, clock, ladder pair, Fristedt formula or height potential for this roadmap. The occupation approximation to the local time at the supremum that exists in the tree belongs to other work and is not this roadmap's clock.

## The frontier

- **The diffuse-time criterion for finite Lévy measure** — show that a nonzero linear drift plus a compound Poisson part spends no time at zero, because the drift meets the countable atom set only at countably many times. This closes `diffuseTime_iff` and finishes §1.1.
- **The two pairs at an exponential time (`split`)** — nothing yet. The route is the grid-walk splitting of §1.2, with its reversal and negation symmetries and the passage from grid maxima to $(G_{e_q},S_{e_q})$, which uses uniqueness from §1.1. `fourier_factors` follows from it.
- **The analytic factors (§1.3)** — the integrability estimate $\mathbb E(1\wedge|X_t|)=O(\sqrt t)$, the discrete recurrence $nP_n=\sum_k(\mu^{*k}|_{(0,\infty)})*P_{n-k}$ and the limit giving $K(q,0)/K(q+a,b)$. All of it waits on §1.2's deterministic-length split.
- **Regularity and returns (§2.1)** — `regular_iff` holds for every Lévy process and needs §1.3. The return-time restart needs only §1.1 and the strong Markov property on the Skorokhod space, which the tree already has, so it could start now.
