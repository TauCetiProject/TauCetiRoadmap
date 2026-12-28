<!--tauceti-status:v1 {"roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"§§4.4–4.6a: vector and maximal exponents, quasi-periodic and Schrödinger cocycles, acceleration, the three regimes","state":"partial"},{"id":"Layer 5","remaining":"the one-sided and two-sided Oseledets theorems (5.2–5.3) and the Lyapunov-regular and coarse Lyapunov theory of 5.4–5.7","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.2 prose targets: L¹ convergence, properties of μ(x) in every direction, and the moment condition via 2d copies","state":"partial"}],"readme_sha":"38237ff0a5ae08c168ca3771ca2bcda7b8d14a11b3b07ef5921a3f59b75b0463","roadmap":"SubadditiveAndMultiplicativeErgodicTheorems","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SubadditiveAndMultiplicativeErgodicTheorems

This file documents the status of the SubadditiveAndMultiplicativeErgodicTheorems roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The additive half is done: Fekete's lemma, Kingman's theorem in its almost-everywhere, `L¹` and ergodic forms, and the volume-growth identities of Layer 3. The multiplicative half now runs through the Furstenberg–Kesten theorem and the order, invariance and sum of the Lyapunov exponents. Oseledets' theorem, the later sections of Layer 4 and all of Layer 6 have not begun. Layer 7 has all three of its limit theorems, and some of the finer first-passage statements are still missing.

### Named results

- **Kingman's subadditive ergodic theorem** — for a subadditive process over a measure-preserving map, `f_n / n` converges almost everywhere in `EReal` ([`exists_ae_tendsto`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.exists_ae_tendsto)). When `γ > −∞` it also converges in `L¹`, and for ergodic `T` the limit is the constant `γ` ([`ae_tendsto_subadditiveRate_of_ergodic`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/Kingman.html#TauCeti.IsSubadditiveProcess.ae_tendsto_subadditiveRate_of_ergodic)).
- **The Furstenberg–Kesten theorem for every exterior power** — for an almost everywhere invertible cocycle with `log⁺ ‖A‖` and `log⁺ ‖A⁻¹‖` integrable, `(1/n) log ‖⋀ᵏ A_n‖` converges almost everywhere and in `L¹` to an integrable invariant limit ([`tendsto_lyapunovSum`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/FurstenbergKesten.html#MeasureTheory.MeasurePreserving.tendsto_lyapunovSum)). The extremal exponents give the growth rates of the norm and the conorm ([`tendsto_log_norm_cocycle`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/FurstenbergKesten.html#MeasureTheory.MeasurePreserving.tendsto_log_norm_cocycle)).
- **The sum of the Lyapunov exponents** — almost everywhere, `∑ λ_i` is the conditional expectation of `log |det A|` on the invariant σ-algebra ([`sum_range_lyapunovExponent_ae_eq_condExp`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/Determinant.html#MeasureTheory.MeasurePreserving.sum_range_lyapunovExponent_ae_eq_condExp)). The exponents are also [decreasing](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/FurstenbergKesten.html#MeasureTheory.MeasurePreserving.ae_antitoneOn_lyapunovExponent) and invariant, and they are constant for ergodic `T`.
- **The Kesten–Spitzer–Whitman theorem** — the range `R_n` of a random walk with i.i.d. increments satisfies `R_n / n → P(never return)` almost surely ([`tendsto_rangeCard_div_iid`](https://taucetiproject.org/docs/TauCeti/Probability/RandomWalk/Range.html#MeasureTheory.Measure.tendsto_rangeCard_div_iid)). It also holds in stationary and ergodic forms, and the recurrence criterion follows.
- **The time constant of first-passage percolation** — for i.i.d. edge weights with `E T(0, e₀) < ∞`, `T(0, n e₀)/n` converges almost surely to a finite constant ([`tendsto_passageTime_div`](https://taucetiproject.org/docs/TauCeti/Probability/Percolation/TimeConstant.html#TauCeti.FirstPassage.tendsto_passageTime_div)). The Chvátal–Sankoff limit for longest common subsequences is the third Layer 7 theorem.

### Notable definitions and infrastructure

- **Subadditive processes and their growth constant** — almost-everywhere subadditivity with `γ = inf (1/n) ∫ f_n` in `EReal` ([`IsSubadditiveProcess`](https://taucetiproject.org/docs/TauCeti/Probability/Ergodic/SubadditiveProcess.html#TauCeti.IsSubadditiveProcess)). Cocycle volume growth, the range of a walk and passage times all enter Kingman's theorem through this interface.
- **Linear cocycles and Lyapunov exponents** — [`lyapunovSum`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/LyapunovExponent.html#TauCeti.lyapunovSum) is the growth rate of `k`-volumes, and [`lyapunovExponent`](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/LyapunovExponent.html#TauCeti.lyapunovExponent) is its increment in `k`. The Furstenberg–Kesten theorem shows that these are genuine almost-everywhere limits.
- **Slow subspaces** — `V_t(x)`, the vectors of forward growth rate at most `t`, are monotone in `t` and [carried onto each other by the generator](https://taucetiproject.org/docs/TauCeti/Dynamics/Cocycle/SlowSubspace.html#TauCeti.map_slowSubspace). They make up the flag that Oseledets' theorem will describe.

### Roadmap coverage

- **Layers 1, 2 and 3 are done.**
- **Layer 4 is partial.** §§4.1–4.3 are done. None of §§4.4–4.6a appears in the tree: vector and maximal exponents, quasi-periodic and Schrödinger cocycles, acceleration, and the three regimes.
- **Layer 5 is partial.** Only §5.1, the slow subspaces, is done. The tree has no one-sided or two-sided Oseledets theorem, no singular-value limits along cocycles, and nothing from §§5.4–5.7.
- **Layer 6 is untouched.**
- **Layer 7 is partial.** §7.1 and §7.3 are done. §7.2 has the triangle inequality, translation covariance, the time constant, the first-moment condition and convergence along every lattice direction. Three of its prose targets remain: convergence in `L¹`, the properties of `μ(x)` (homogeneity, subadditivity, symmetry, the bound `‖x‖₁ E τ`), and the moment condition through `2d` copies with its converse.

## The frontier

- **Singular values and Oseledets, one-sided** (5.2): prove `(1/n) log σ_i(A_n(x)) → λ_i(x)`, then the dimension formula for `V_t(x)` through Raghunathan's lemma. Its prerequisites from 4.2–4.3 are now in place.
- **Constant exponents for i.i.d. products** (6.1): over the Bernoulli shift, combine the Furstenberg–Kesten theorem with ergodic constancy to get constants `c_i` and `(1/n) E log ‖A_n‖ → c_0`. Positive matrices come after that.
- **The rest of first-passage percolation** (7.2): convergence in `L¹`, the limit `μ(x)` in every direction with its homogeneity, subadditivity and symmetry, and the moment condition through `2d` edge-disjoint paths.
- **Exponents of vectors and the maximal exponent** (4.4): these are upper limits defined at every point. They lead on to the quasi-periodic and Schrödinger material of §§4.5–4.6a.
- **Two-sided Oseledets and Lyapunov regular points** (5.3–5.7): these wait on 5.2.
