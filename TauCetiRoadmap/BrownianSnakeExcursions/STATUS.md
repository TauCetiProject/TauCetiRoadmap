<!--tauceti-status:v1 {"roadmap":"BrownianSnakeExcursions","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the realization rule of §1.1 and all of §1.2: the restart kernel P_w, its weak continuity and strong Markov property","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6b74264a57d49b1891c96e7e6367a4e2eeb21cd5bc4a77991ee3c725957876e6","roadmap":"BrownianSnakeExcursions","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: BrownianSnakeExcursions

This file documents the status of the BrownianSnakeExcursions roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the deterministic foundation exists so far. This is §1.1 of Layer 1: the space of runs, coherence, and the measurable times read off the lifetime. Its realization rule is still missing. Nothing probabilistic has begun: the restart Markov family, the excursion measure $\mathbb N_x$, grafts, first passage, half-line exits and the minimum and conditioning results all have nothing in the tree.

### Named results

- **Closedness of the snake property** — the set of coherent runs in a Hausdorff space is closed, proved by testing at the spatial parameter cut at the minimal lifetime, as the roadmap prescribes ([`Run.isClosed_setOf_coherent`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianSnake/Run.html#TauCeti.BrownianSnake.Run.isClosed_setOf_coherent)).
- **Joint continuity of evaluation** — the point $W_s(u)$ is jointly continuous in the run, the exploration time and the spatial parameter ([`Run.continuous_eval_eval`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianSnake/Run.html#TauCeti.BrownianSnake.Run.continuous_eval_eval)).
- **Measurability of duration and first zeros** — the last active time and the first zero of the lifetime are Borel functions of the run. The first zero is infinite on a miss, and the finite-valued erasure time is defined alongside it ([`Run.measurable_duration`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianSnake/Run.html#TauCeti.BrownianSnake.Run.measurable_duration), [`Run.measurable_firstZero`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianSnake/Run.html#TauCeti.BrownianSnake.Run.measurable_firstZero), [`Run.measurable_erasure`](https://taucetiproject.org/docs/TauCeti/Probability/BrownianSnake/Run.html#TauCeti.BrownianSnake.Run.measurable_erasure)).
- **Continuity of the minimum between two times** — the infimum of a continuous map between two times varies continuously with the map and with both endpoints ([`Continuous.uIccInf`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/RunningInf.html#Continuous.uIccInf)).

### Notable definitions and infrastructure

- **Runs and coherence** — a [run](https://taucetiproject.org/docs/TauCeti/Probability/BrownianSnake/Run.html#TauCeti.BrownianSnake.Run) is a continuous family of Moore paths over exploration time, with the compact-open topology. [Coherence](https://taucetiproject.org/docs/TauCeti/Probability/BrownianSnake/Run.html#TauCeti.BrownianSnake.Run.Coherent) is stable under shifting, freezing and continuous time changes, which is what the restart and excursion constructions will need.
- **The interval infimum** — [`ContinuousMap.uIccInf`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/RunningInf.html#ContinuousMap.uIccInf) is the roadmap's $m(s,t)$. It splits at intermediate times and is compatible with stopping and reparametrization. The existing coding minimum of coded trees is identified with it, so snake runs and tree codings share one notion of minimum.

### Roadmap coverage

Layer 1 is partial. §1.1 is done except the realization rule: a valid array of lengths and samples should give a unique run, depending continuously on the array. Polishness of run space has no statement of its own. The tree has the general instances it should follow from: continuous maps from a locally compact second-countable space into a Polish space ([`ContinuousMap.instPolishSpace`](https://taucetiproject.org/docs/TauCeti/Topology/ContinuousMap/Polish.html#ContinuousMap.instPolishSpace)), and [Polish Moore paths](https://taucetiproject.org/docs/TauCeti/Topology/PathSpace/Moore/Metric.html#TauCeti.MoorePath.instPolishSpace). §1.2, the path-valued Markov family $P_w$, is untouched. Layers 2 through 6 are untouched: searching the tree for the excursion measure, the grafts, hitting times of negative labels and exit masses turns up nothing.

## The frontier

- **The realization rule** — construct the run determined by jointly continuous spatial samples and continuous lengths, then prove uniqueness and continuity in the array. This closes §1.1 and is what the later transformations of runs (grafts, dilations, truncations) are built from.
- **Polishness of run space** — state it for runs directly. The general instances above appear to give it, provided the Moore-path topology is the uniform one after constant extension that the README specifies.
- **The restart kernel $P_w$** — the erase-and-grow construction on finite grids, the Kolmogorov modification, the Borel kernel in $(w,\zeta)$, weak continuity and the strong Markov property. This needs Wiener measure and Kolmogorov continuity from the main tree and BrownianSnake §2.4.
- **The excursion measure $\mathbb N_x$** — Layer 2 starts from the duration-one history law of the BrownianSnake roadmap. The tree has no snake history law or code yet, so that supplier is a real prerequisite alongside §1.2.
