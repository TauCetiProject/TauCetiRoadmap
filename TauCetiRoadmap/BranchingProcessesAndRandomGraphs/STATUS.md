<!--tauceti-status:v1 {"roadmap":"BranchingProcessesAndRandomGraphs","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.1 cluster domination by Bin(n, p) progeny, 2.2 lower bound, 2.3 variance bound, 2.4 binomial–Poisson progeny comparison","state":"untouched"},{"id":"Layer 3","remaining":"3.1 the n e^(−t I_λ) bound on the largest cluster and 3.2 the log n / I_c law; waits on Layer 2","state":"untouched"},{"id":"Layer 4","remaining":"4.1 the giant component ζ n and 4.2 uniqueness of large clusters; waits on Layers 2 and 3","state":"untouched"},{"id":"Layer 5","remaining":"kAryTree, treePercolation and the Bin(b, p) Galton–Watson identification of the root cluster with its b p \u003e 1 criterion","state":"untouched"}],"readme_sha":"5b1004550b42dca5b56826369d047d86d5af78371c1499f25fbee2a7078da32e","roadmap":"BranchingProcessesAndRandomGraphs","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: BranchingProcessesAndRandomGraphs

This file documents the status of the BranchingProcessesAndRandomGraphs roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the theory of a single branching process, is done: the hitting-time theorem, the law of the total progeny and the duality principle are all proved. Nothing has landed yet in Layers 2–5, which cover the comparison of `G(n, p)` clusters with branching processes, the subcritical and supercritical phases, and percolation on the `b`-ary tree.

### Named results

- **The law of the total progeny (Dwass's formula)** — for a Galton–Watson process and every `k ≥ 1`, `k P(T = k) = ν^{*k}{k − 1}`, the probability that `k` independent offspring numbers add up to `k − 1` (van der Hofstad, Theorem 3.13); [`IsGaltonWatson.natCast_mul_measure_totalProgeny_eq`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/TotalProgeny.html#MeasureTheory.Measure.IsGaltonWatson.natCast_mul_measure_totalProgeny_eq).
- **The duality principle** — a process with extinction probability `q > 0`, conditioned to die out, is Galton–Watson with offspring masses `q^(k − 1) ν{k}` (van der Hofstad, Theorem 3.7); [`IsGaltonWatson.cond_extinct`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Duality.html#MeasureTheory.Measure.IsGaltonWatson.cond_extinct). For Poisson(`c`) offspring the dual law is [Poisson of mean `c q`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Duality.html#MeasureTheory.Measure.IsGaltonWatson.cond_extinct_poissonMeasure).
- **The hitting-time theorem** — a walk with i.i.d. steps of size at least −1, started at `k`, first reaches `0` at time `t` with `t` times that probability equal to `k P(S_t = 0)` (van der Hofstad, Theorem 3.14); [`natCast_mul_measure_firstHit_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.natCast_mul_measure_firstHit_eq). Kemperman's [version for exchangeable steps](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.ExchangeableAt.natCast_mul_measure_firstHit_eq) is proved as well.
- **Borel's law** — with Poisson(`c`) offspring the total progeny equals `k` with probability `e^(−ck) (ck)^(k−1) / k!`; [`IsGaltonWatson.measure_totalProgeny_eq_of_poissonMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/TotalProgeny.html#MeasureTheory.Measure.IsGaltonWatson.measure_totalProgeny_eq_of_poissonMeasure).
- **The Dvoretzky–Motzkin cycle lemma** — counts the cyclic rotations of a finite walk with steps at least −1 whose partial sums all stay positive; [`card_filter_forall_pos_rotate_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CycleLemma.html#TauCeti.card_filter_forall_pos_rotate_eq).

### Notable definitions and infrastructure

- **The total progeny** — [`totalProgeny`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/TotalProgeny.html#TauCeti.Probability.totalProgeny) is the sum of the generation sizes in `ℕ∞`, infinite exactly when infinitely many generations are nonempty. Layers 2–4 measure clusters against it.
- **Tilted and size-biased convolution powers** — [exponential tilting commutes with convolution powers](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Convolution/Nat.html#MeasureTheory.Measure.pow_mul_convolutionPower_singleton) on `ℕ`, and an [exchangeability identity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Convolution/Nat.html#MeasureTheory.Measure.natCast_mul_withDensity_convolutionPower_conv_apply) holds for size-biased sums. The first drives the telescoping in the duality principle, the second the induction behind Dwass's formula.
- **The exploration walk of a graph** — Tau Ceti has a deterministic, vertex-by-vertex [exploration of a finite graph](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/Exploration/Basic.html#SimpleGraph.explorationWalk). Built outside this roadmap, it is the combinatorial half of the exploration that 2.1 needs.

### Roadmap coverage

Layer 1 is done: 1.1, 1.2 and 1.3 are all proved. Layers 2, 3, 4 and 5 are untouched. A search of the tree finds no `componentSize` or `maxComponentSize`, no cluster domination or variance bound for `G(n, p)`, and no binomial–Poisson comparison of progenies. Nor is there a `kAryTree`, `treePercolation` or `treeGeneration`; the bond percolation measure that does exist is on `ℤ^d`.

## The frontier

- **Domination of a cluster (2.1)** — bound the cluster size of a vertex of `G(n, p)` by the total progeny of a `Bin(n, p)` branching process. The walk form of the progeny tail can be assembled from Dwass's formula and the hitting-time theorem, and the graph exploration exists deterministically. What remains is `componentSize`, the conditional `Bin(N, p)` law of each exploration step under `G(n, p)`, and the coupling with `Bin(n, p)` steps.
- **Percolation on the `b`-ary tree (Layer 5)** — define `kAryTree`, `treePercolation` and `treeGeneration`, and identify the generations of the root cluster as a `Bin(b, p)` branching process. The extinction criterion [`extinctionProb_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.extinctionProb_eq_one_iff) then gives the threshold `b p = 1`.
- **Binomial and Poisson total progeny (2.4)** — couple `Bin(n, p)` and `Po(np)` offspring numbers so that they differ with probability at most `n p²`, and bound the difference of the progeny tails. It needs only the walk form of 2.1.
- **The subcritical phase (Layer 3)** — the bound `n e^(−t I_λ)` on the largest cluster and the `log n / I_c` law. 3.1 waits only on 2.1; the binomial moment generating function and [its comparison with the Poisson one](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Binomial/Chernoff.html#TauCeti.Probability.mgf_id_map_cast_binomial_le) are in place.
- **The giant component (Layer 4)** — its branching-process input, the duality principle, is now proved. It still waits on 2.1, 2.2, 2.4 and 3.1, and on the second-moment and gap estimates of its own route.
