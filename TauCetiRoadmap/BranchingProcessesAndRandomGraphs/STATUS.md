<!--tauceti-status:v1 {"roadmap":"BranchingProcessesAndRandomGraphs","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2","ts":"2026-12-14T21:30:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.3, the duality principle: a process conditioned to die out is Galton–Watson with offspring masses q^(k−1) ν{k}","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"5b1004550b42dca5b56826369d047d86d5af78371c1499f25fbee2a7078da32e","roadmap":"BranchingProcessesAndRandomGraphs","to_sha":"a1cd4412025a85f6b77e5ab9b98e126f199a10c2"}-->
# Status: BranchingProcessesAndRandomGraphs

This file documents the status of the BranchingProcessesAndRandomGraphs roadmap up until `a1cd441` (2026-12-14T21:30:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first headline theorem, the law of the total progeny, is proved, along with the hitting-time theorem it was meant to rest on. Layer 1 is done except for the duality principle (1.3). Layers 2–5 have not begun: the comparison of `G(n, p)` clusters with branching processes, the subcritical and supercritical phases, and percolation on the `b`-ary tree.

### Named results

- **The law of the total progeny (Dwass's formula)** — for a Galton–Watson process with offspring law `ν` and every `k ≥ 1`, `k P(T = k) = ν^{*k}{k − 1}`, the probability that `k` independent offspring numbers add up to `k − 1` (van der Hofstad, Theorem 3.13); [`IsGaltonWatson.natCast_mul_measure_totalProgeny_eq`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/TotalProgeny.html#MeasureTheory.Measure.IsGaltonWatson.natCast_mul_measure_totalProgeny_eq).
- **Borel's law** — with Poisson(`c`) offspring the total progeny equals `k` with probability `e^(−ck) (ck)^(k−1) / k!`; [`IsGaltonWatson.measure_totalProgeny_eq_of_poissonMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/TotalProgeny.html#MeasureTheory.Measure.IsGaltonWatson.measure_totalProgeny_eq_of_poissonMeasure).
- **The hitting-time theorem** — a walk with i.i.d. steps of size at least −1, started at `k`, first reaches `0` at time `t` with `t` times that probability equal to `k` times the probability of being at `0` at time `t` (van der Hofstad, Theorem 3.14); [`natCast_mul_measure_firstHit_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.natCast_mul_measure_firstHit_eq). It also exists in a [convolution-power form for product measures](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#MeasureTheory.Measure.natCast_mul_measure_pi_firstHit_eq_convolutionPower).
- **Kemperman's hitting-time theorem for exchangeable steps** — the same identity with independence weakened to exchangeability; [`ExchangeableAt.natCast_mul_measure_firstHit_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/HittingTime.html#TauCeti.Probability.ExchangeableAt.natCast_mul_measure_firstHit_eq).
- **The Dvoretzky–Motzkin cycle lemma** — counts the cyclic rotations of a finite walk with steps at least −1 whose partial sums all stay positive; [`card_filter_forall_pos_rotate_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/CycleLemma.html#TauCeti.card_filter_forall_pos_rotate_eq).

### Notable definitions and infrastructure

- **The total progeny** — [`totalProgeny`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/TotalProgeny.html#TauCeti.Probability.totalProgeny) is the sum of the generation sizes in `ℕ∞`, which is infinite exactly when infinitely many generations are nonempty. Layers 2–4 measure clusters against this quantity.
- **Size-biased convolution powers** — a Leibniz rule and the [exchangeability identity](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Convolution/Nat.html#MeasureTheory.Measure.natCast_mul_withDensity_convolutionPower_conv_apply) `k E[S_j ; S_k = n] = j n P(S_k = n)` for sums of i.i.d. variables on `ℕ`. Together they carry the induction behind Dwass's formula.
- **Poisson convolution powers** — [`Po(r)^{*k} = Po(kr)`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Poisson/ConvolutionPower.html#TauCeti.Probability.poissonMeasure_convolutionPower), which turns the progeny law into Borel's law and will be needed again for the binomial–Poisson comparison (2.4).

### Roadmap coverage

Layer 1 is partial. 1.1, the hitting-time theorem, and 1.2, the law of the total progeny, are done. 1.3, the duality principle for a process conditioned to die out, remains: a search of the tree finds no conditioned Galton–Watson statement. The extinction probability it needs is in place, including the fact that the chain started from `j` individuals dies out with probability `q^j`. Layers 2–5 are untouched. The tree has no `componentSize`, no cluster domination, no variance bound, no binomial–Poisson progeny comparison, no `kAryTree` and no tree-percolation measure. Mathlib's `binomialRandom` graph does have an API of its own in Tau Ceti, outside this roadmap.

## The frontier

- **The duality principle (1.3)** — show that, conditioned on extinction, a process with extinction probability `q > 0` is Galton–Watson with offspring masses `q^(k − 1) ν{k}`. The extinction probability and the `q^j` extinction law from `j` individuals already exist. What remains is the cylinder computation and the telescoping product. Layer 4 uses it.
- **Domination of a cluster (2.1)** — bound the cluster size of a vertex of `G(n, p)` by the total progeny of a `Bin(n, p)` branching process. Its first step, the walk form of the progeny tail, can now be assembled from Dwass's formula and the convolution-power hitting-time theorem. The exploration argument and `componentSize` still have to be built.
- **Percolation on the `b`-ary tree (Layer 5)** — define `kAryTree`, `treePercolation` and `treeGeneration`, and identify the root cluster's generations as a `Bin(b, p)` branching process. The extinction criterion [`extinctionProb_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Probability/GaltonWatson/Extinction.html#MeasureTheory.Measure.extinctionProb_eq_one_iff) then gives the critical value `b p = 1`. It depends on nothing else from this roadmap.
- **Binomial and Poisson total progeny (2.4)** — an explicit bound on the difference between the two progeny laws. Dwass's formula reduces it to comparing convolution powers.
- **The subcritical phase (Layer 3)** — the tail bound `n e^(−t I_λ)` for the largest cluster and the `log n / I_c` law. It waits on 2.1.
