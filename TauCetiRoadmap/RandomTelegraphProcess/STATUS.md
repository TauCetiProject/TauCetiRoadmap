<!--tauceti-status:v1 {"roadmap":"RandomTelegraphProcess","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the two-state process and its laws (2.1), the telegraph position and its moments (2.2), the atom/absolutely continuous decomposition of its law (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"Kac's first-switch equation, first-order system and telegraph equation, the characteristic function, and the diffusive limit","state":"untouched"}],"readme_sha":"56e3518484b89ab6d164670c21ddfb4cf1dfedb6e34a84fea1074786421445ac","roadmap":"RandomTelegraphProcess","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: RandomTelegraphProcess

This file documents the status of the RandomTelegraphProcess roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the exponential of the two-state rate matrix, is done. Nothing probabilistic has landed: the two-state process, the telegraph velocity and position, and everything in Kac's layer are untouched.

### Named results

- **The two-state transition formula**: for real rates `a`, `b` with `a + b ≠ 0`, the exponential of `tQ`, where `Q = !![−a, a; b, −b]`, is `1 + ((1 − e^(−(a+b)t))/(a + b)) Q`. For nonnegative rates this is Durrett's transition matrix of the two-state chain. Each entry is also stated on its own, for example [the probability of staying in the first state](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/TwoStateGenerator.html#TauCeti.exp_smul_twoStateGenerator_apply_zero_zero). ([`exp_smul_twoStateGenerator`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/TwoStateGenerator.html#TauCeti.exp_smul_twoStateGenerator))
- **The degenerate case**: when `a + b = 0` the generator squares to zero and the exponential is `1 + tQ`. This is the case where the general formula, read with `x / 0 = 0`, would give the wrong answer. ([`exp_smul_twoStateGenerator_of_add_eq_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Exponential/TwoStateGenerator.html#TauCeti.exp_smul_twoStateGenerator_of_add_eq_zero))

### Notable definitions and infrastructure

- **The two-state generator**: [`twoStateGenerator`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/TwoStateGenerator.html#TauCeti.twoStateGenerator) is the matrix every later layer reads its transition probabilities from. It is also identified with [the birth-death generator on two states](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BirthDeath.html#TauCeti.twoStateGenerator_eq_birthDeathGenerator), which connects it to the library's existing Q-matrix theory.
- **Exponentials of elements with `x² = c x`**: in any normed algebra, [if `x² = c x` with `c ≠ 0`, then `exp(z x) = 1 + ((e^(cz) − 1)/c) x`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Algebra/Exponential.html#NormedSpace.exp_smul_of_mul_self_eq_smul). This general lemma is what the two-state formula specialises, so the matrix series never has to be summed entry by entry.

### Roadmap coverage

Layer 1 (1.1) is done, including its required check that `a + b ≠ 0` cannot be dropped. Layers 2 and 3 are untouched. A search of the library finds no two-state process, no telegraph velocity or position, and no declaration connected with the telegraph equation, its characteristic function or its diffusive limit. The renewal results that Layers 2 and 3 cite are all in place: the characterisation of the renewal count, arrivals tending to infinity, the Poisson law of the count, and the gamma law of the arrivals.

## The frontier

- **Telegraph velocity and position, with their moments (2.2)**: define the velocity `c σ (−1)^(N_t)` and the position as its integral. Then prove joint measurability, the Lipschitz bound `|X_t − X_s| ≤ |c||t − s|`, and the mean and second-moment formulas. The definitions and the measurability can start now from the renewal count. The moment formulas use 2.1 with `a = b` and one later time.
- **Finite-dimensional laws of the two-state process (2.1)**: define the parity process, then prove that its finite-dimensional laws are products of entries of the two-state transition formula. The restart and semigroup steps rest on renewal results that already exist. The identification step needs ContinuousTimeMarkovChains 2.2, the characterisation of stochastic semigroups as `exp(tQ')`. A search of the library found no such result, so that step is blocked until it lands.
- **Law of the position (2.3)**: atoms of mass `P(σ = ±1) e^(−at)` at `±ct` and an absolutely continuous remainder on `(−|c|t, |c|t)`. It needs only 2.2 and the renewal results already in the library.
- **Kac's first-switch equation and first-order system (3.1, 3.2)**: these need the position from 2.2 and `arrival_add`, which is present. They are the gateway to the telegraph equation (3.3).
- **Characteristic function and diffusive limit (3.4, 3.5)**: these come after Kac's theorem. Both reduce to an ordinary differential equation and Lévy's continuity theorem, which the roadmap takes from Mathlib.
