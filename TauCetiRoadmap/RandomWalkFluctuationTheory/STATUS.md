<!--tauceti-status:v1 {"roadmap":"RandomWalkFluctuationTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the arcsine limit (2.3): lastZero and timePositive over 2n converge in distribution to arcsineMeasure","state":"partial"},{"id":"Layer 3","remaining":"Pólya's theorem: recurrence in ℤ² (3.3) and transience in ℤ^d for d ≥ 3 (3.4)","state":"partial"}],"readme_sha":"1feb0dfeddc227755a25c7eca31ae0a8ab506eda1602f92d2a570567a7782bf5","roadmap":"RandomWalkFluctuationTheory","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: RandomWalkFluctuationTheory

This file documents the status of the RandomWalkFluctuationTheory roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the simple random walk on the integers, is done. Layer 2 has both exact arcsine laws but not their limit in distribution. Layer 3 has the lattice walk and the general return criterion, but neither half of Pólya's theorem.

### Named results

- **The reflection principle** — the walk reaches level `a` by time `n` and ends at `b ≤ a` with the same probability as it ends at `2a − b` (Durrett, Theorem 4.9.1). It also gives the law of the maximum: [`measure_exists_le_partialSum_and_partialSum_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Reflection.html#TauCeti.Probability.IsSimpleRandomWalk.measure_exists_le_partialSum_and_partialSum_eq).
- **The ballot theorem** — `n · P(S_j > 0 for j ≤ n, Sₙ = k) = k · P(Sₙ = k)` (Durrett, Theorem 4.9.2). It is the route to avoiding zero and the law of the first return: [`natCast_mul_measure_forall_pos_and_partialSum_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Ballot.html#TauCeti.Probability.IsSimpleRandomWalk.natCast_mul_measure_forall_pos_and_partialSum_eq).
- **The law of the last zero** — the last zero up to time `2n` is `2k` with probability `u₂ₖ u₂ₙ₋₂ₖ`, and this law is symmetric about `n` (Durrett, Lemma 4.9.4): [`measure_lastZero_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/LastZero.html#TauCeti.Probability.IsSimpleRandomWalk.measure_lastZero_eq).
- **The law of the time spent positive** — the number of steps up to time `2n` spent above the axis has the same law as the last zero (Durrett, Theorem 4.9.6): [`measure_timePositive_eq`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/TimePositive.html#TauCeti.Probability.IsSimpleRandomWalk.measure_timePositive_eq).
- **The return criterion for random walks** — for independent steps with any common law, the walk returns to `0` almost surely exactly when `∑ₙ P(Sₙ = 0) = ∞` (Durrett, Theorem 5.4.3). It comes with the [Green function identity](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Return.html#TauCeti.Probability.tsum_measure_partialSum_eq_zero_eq_inv) `∑ₙ P(Sₙ = 0) = (1 − ρ)⁻¹`: [`measure_exists_partialSum_eq_zero_eq_one_iff`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Return.html#TauCeti.Probability.measure_exists_partialSum_eq_zero_eq_one_iff).

### Notable definitions and infrastructure

- **The simple random walk and reduction to counting** — [`IsSimpleRandomWalk`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Simple.html#TauCeti.Probability.IsSimpleRandomWalk) asks for independent fair-sign steps. Under it [every finite path event has its sign-counting probability](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Endpoints.html#TauCeti.Probability.IsSimpleRandomWalk.measure_steps_mem_eq_card), which turns every statement of Layers 1 and 2 into a count.
- **The walk on the lattice** — [`IsLatticeWalk`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Lattice.html#TauCeti.Probability.IsLatticeWalk) has steps uniform on the `2d` unit vectors. It comes with the [closed-path formula](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Lattice.html#TauCeti.Probability.IsLatticeWalk.measure_partialSum_two_mul_eq_zero_eq_centralBinom_mul_sum_div) `P(S₂ₙ = 0) = (2d)⁻²ⁿ C(2n, n) ∑ₘ multinomial(m)²`, the input to both halves of Pólya's theorem.
- **Splitting the walk at a time** — a prefix of an independent sequence is [independent of the shifted remainder](https://taucetiproject.org/docs/TauCeti/Probability/Independence/DisjointBlocks.html#ProbabilityTheory.iIndepFun.indepFun_prefix_shift), even for steps that are only almost everywhere measurable. This is what lets the arcsine-law proofs restart the walk at a zero.

### Roadmap coverage

Layer 1 is done, including sections 1.1 to 1.4. The nonnegative form of avoiding zero and the law of the first return time `R`, which were the last gaps, are both proved: `P(R > 2n) = u₂ₙ` and `P(R = 2n) = u₂ₙ₋₂ − u₂ₙ`. Layer 2 is partial: 2.1 and 2.2 are done. The tree has no convergence in distribution of `lastZero ξ (2n)/(2n)` or `timePositive ξ (2n)/(2n)` to the arcsine law, so 2.3 is open. Layer 3 is partial. 3.1 is done, including the odd-time vanishing and the reduction of the one-dimensional coordinate to a simple random walk. 3.2 is done as well: the path law through `markovChainLaw`, the return criterion and infinitely many returns. Recurrence in `ℤ²` (3.3) and transience in `ℤ^d` for `d ≥ 3` (3.4) are not in the tree.

## The frontier

- **The arcsine limit (2.3)** — prove that `lastZero ξ (2n)/(2n)` and `timePositive ξ (2n)/(2n)` converge in distribution to Tau Ceti's [`arcsineMeasure`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Arcsine/Basic.html#TauCeti.Probability.arcsineMeasure). The exact laws are in place, so what remains is analysis: `√(πm) u₂ₘ → 1` from Stirling's formula, local convergence of `n u₂ₖ u₂ₙ₋₂ₖ` on compact subsets of `(0, 1)`, and the π-system form of the portmanteau theorem.
- **Recurrence in dimension two (3.3)** — specialise the closed-path formula to `d = 2` to get `P(S₂ₙ = 0) = u₂ₙ²` by Vandermonde's identity. Then show that the Green sum diverges by Stirling's formula and apply the return criterion and infinitely many returns, which are both proved.
- **Transience for `d = 3` (3.4)** — bound the largest trinomial weight `3⁻ⁿ n!/(i! j! l!)` by `C/n`. Together with Tau Ceti's [`Nat.centralBinom_mul_sqrt_le_four_pow`](https://taucetiproject.org/docs/TauCeti/Data/Nat/Choose/Central.html#Nat.centralBinom_mul_sqrt_le_four_pow), this gives a summable `P(S₂ₙ = 0)` and hence return probability below one.
- **Transience for `d > 3` (3.4)** — compare Green sums with the walk on `ℤ³` obtained by watching the first three coordinates at the times one of them moves. This is the least mechanical remaining step: it needs the independence of the waiting times from the embedded walk, and none of that is yet in the tree.
