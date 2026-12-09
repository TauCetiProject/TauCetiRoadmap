<!--tauceti-status:v1 {"roadmap":"BranchingProcessesAndRandomGraphs","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29","ts":"2026-12-06T22:09:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2, the law of the total progeny, and 1.3, the duality principle","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"5b1004550b42dca5b56826369d047d86d5af78371c1499f25fbee2a7078da32e","roadmap":"BranchingProcessesAndRandomGraphs","to_sha":"938c60721c6ee6634b29adb1984d9e623ac4fb29"}-->
# Status: BranchingProcessesAndRandomGraphs

This file documents the status of the BranchingProcessesAndRandomGraphs roadmap up until `938c607` (2026-12-06T22:09:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The hitting-time theorem, the first milestone of Layer 1, is proved, together with an exchangeable-steps version and the cycle lemma. The rest of Layer 1 (the law of the total progeny and the duality principle) and all of Layers 2–5, from the comparison of `G(n, p)` clusters with branching processes to percolation on the `b`-ary tree, have not begun.

### Named results

- **The hitting-time theorem** — for a walk on the integers with independent, identically distributed steps of size at least −1, started at `k`, `t` times the probability that it first reaches `0` at time `t` equals `k` times the probability that it is at `0` at time `t` (van der Hofstad, Theorem 3.14); [`natCast_mul_measure_firstHit_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.natCast_mul_measure_firstHit_eq).
- **Kemperman's hitting-time theorem for exchangeable steps** — the same identity with independence weakened to exchangeability of the steps; [`ExchangeableAt.natCast_mul_measure_firstHit_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.ExchangeableAt.natCast_mul_measure_firstHit_eq).
- **The Dvoretzky–Motzkin cycle lemma** — for a finite walk with steps at least −1, it counts the cyclic rotations whose partial sums all stay positive; [`card_filter_forall_pos_rotate_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CycleLemma.html#TauCeti.card_filter_forall_pos_rotate_eq).

### Notable definitions and infrastructure

- **Invariance of sums under cyclic rotation** — rotating the first `l` terms of a sequence cyclically does not change their [sum](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Finset/Periodic.html#Finset.sum_range_add_mod) or [product](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Finset/Periodic.html#Finset.prod_range_add_mod), the bookkeeping that rotation arguments such as the cycle lemma need.

### Roadmap coverage

Layer 1 is partial: 1.1, the hitting-time theorem, is done, and 1.2 (the law of the total progeny, `k P(T = k) = ν^{*k}{k − 1}`) and 1.3 (the duality principle for a process conditioned to die out) remain. Layers 2 (cluster domination, the variance bound, the binomial–Poisson comparison), 3 (the subcritical phase), 4 (the giant component) and 5 (percolation on the `b`-ary tree) are untouched.

## The frontier

- **The law of the total progeny (1.2)** — prove `k P(T = k) = ν^{*k}{k − 1}` for a Galton–Watson process and `k ≥ 1`; the roadmap's route works with cylinder probabilities of generation sizes and exchangeability, and its consequence, the walk form of the progeny tail, is what Layers 2–4 consume.
- **The duality principle (1.3)** — show that a process with extinction probability `q > 0`, conditioned to die out, is Galton–Watson with offspring masses `q^(k − 1) ν{k}`; it needs the extinction probability of PopulationDynamics and is used by Layer 4.
- **Percolation on the `b`-ary tree (Layer 5)** — depends only on the Layer 1 definitions and PopulationDynamics, so it can start in parallel: identify the root cluster's generation sizes as a branching process with `Bin(b, p)` offspring and read off the critical value `b p = 1`.
- **Domination of a cluster (2.1)** — bound the cluster size of a vertex of `G(n, p)` by the total progeny of a `Bin(n, p)` branching process; the gateway to the subcritical and supercritical phases.
- **The subcritical bound (Layer 3)** — the tail bound `n e^(−t I_λ)` for the largest cluster and the `log n / I_c` law; waits on Layers 1 and 2.
