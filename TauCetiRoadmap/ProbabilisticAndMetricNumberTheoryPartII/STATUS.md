<!--tauceti-status:v1 {"roadmap":"ProbabilisticAndMetricNumberTheoryPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the C1 pullback bound with the chain rule for jets, and the Leibniz rule (0.5)","state":"partial"},{"id":"Layer 1","remaining":"the ten derivative bounds (1.2), eventual_contraction (1.3) and the closed coding attractor (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"operator chi(T) and r_chi (3.4), Schauder-Tychonoff, eigenprobabilities, Hilbert cones, Hennion bound and Ruelle-Perron-Frobenius","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7ea46e171f2ae3d40d7660172cb3193194e229c51fc2c825afc60c7411470b9d","roadmap":"ProbabilisticAndMetricNumberTheoryPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: ProbabilisticAndMetricNumberTheoryPartII

This file documents the status of the ProbabilisticAndMetricNumberTheoryPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete except for the C¹ pullback and Leibniz rule. That covers the simplex, the branches and their complex weights, the words with the renewal count, and the C¹ jet spaces. Layers 1 and 3 have only begun: the core/cusp decomposition and the set-level measure of noncompactness. Transfer operators, contraction, Ruelle–Perron–Frobenius and everything after them have not started.

### Named results

- **The renewal equation**: `N(w, r) = 1{r ≥ 0} + Σ_a N(F_a w, r − τ_a(w))` on the simplex, a finite sum at each time. This is the identity that the uniform counting theorem of Layer 6 will invert ([`wordCount_eq_add_finsum`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordCount_eq_add_finsum)).
- **Freeness of `Γ′`**: the accelerated generators `γ_{n−1}^A γ_j` freely generate their semigroup, so counting words is the same as counting semigroup elements ([`wordMove_injective`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordMove_injective)).
- **The homogeneous identity for words**: `γ_u (w, 1) = e^{T_u(w)} (F_u(w), 1)`. Each word map is therefore the projective action of its linear map, and its delay is the logarithmic growth of the last coordinate ([`wordMove_simplexLift`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordMove_simplexLift)).
- **The uniform delay estimates**: every delay `τ_a = log q_a` is at least `log(3/2)`, and its derivative has norm below `2`, uniformly in the letter. Together these make the count finite and drive the later C¹ bounds ([`norm_fderiv_branchDelay_lt_two`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Branch.html#TauCeti.norm_fderiv_branchDelay_lt_two)).
- **Compactness of the C¹ value inclusion**: on a compact convex set, sending a jet to its values is a compact operator when the values lie in a proper space, by Arzelà–Ascoli ([`isCompactOperator_valueCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/C1Jet/Compact.html#TauCeti.C1Jet.isCompactOperator_valueCLM)).

### Notable definitions and infrastructure

- **The renewal count `N(w, r)`**: the number of words, the empty word included, whose delay at `w` is at most `r` ([`wordCount`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordCount)). It is the object of the roadmap's third main theorem. It already has monotonicity, right-continuity, measurability and its small-time values.
- **C¹ jets** on a convex set: value–derivative pairs satisfying the segment identity, normed by `‖f‖_∞ + ‖D‖_∞` ([`C1Jet`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/C1Jet/Basic.html#TauCeti.C1Jet)). They form a Banach space that agrees with `ContDiffOn` functions, and the simplex predicate [`C1BoundedOn`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/C1Bounded.html#TauCeti.C1BoundedOn) matches the norm up to a factor of two. This is the space on which the transfer operators will act.
- **The ball-cover measure of noncompactness** `χ(A)` of a set ([`ballMeasureNoncompactness`](https://taucetiproject.org/docs/TauCeti/Topology/MetricSpace/MeasureNoncompactness.html#Set.ballMeasureNoncompactness)). It is finite exactly on bounded sets, monotone, subadditive and homogeneous, and unchanged by adding a totally bounded set. In a complete space it vanishes exactly on relatively compact sets. It is the input to Hennion's essential-radius bound.

### Roadmap coverage

**Layer 0** is partial: §§0.1–0.4 are done. Of §0.5, only the compact value inclusion has landed; the C¹ pullback bound with its chain rule and the Leibniz rule remain. **Layer 1** is partial: §1.1 (core, cusp, `Δ₀`, the mapping properties of the branches and the coordinate bounds) is done. §§1.2–1.4 are untouched: the ten derivative bounds, `eventual_contraction` and the coding attractor. **Layer 3** is partial: only the set-level half of §3.4 has landed. The operator quantities `χ(T)` and `r_χ(T)` and their comparison with the spectral radius are missing, as are Schauder–Tychonoff, eigenprobabilities, Hilbert cones, Hennion's bound and Ruelle–Perron–Frobenius. **Layers 2, 4, 5, 6 and 7** are untouched.

## The frontier

- **C¹ pullback and Leibniz (§0.5)**: the bound `‖f ∘ Φ‖_{C¹} ≤ max(1, ‖DΦ‖_∞) ‖f‖_{C¹}` with the chain rule for jets, and `‖fg‖_{C¹} ≤ ‖f‖_{C¹} ‖g‖_{C¹}`. The jet space and its segment identity are in place.
- **Ten derivative bounds (§1.2)**: the short-block estimates (5.1)–(5.10) on `Δ₀`, core and cusp. The coordinate bounds of §1.1 and the branch derivatives are already proved.
- **Uniform contraction (§1.3)**: `eventual_contraction`, `‖dF_u‖ ≤ D ρ^{|u|}`. This needs §1.2 and §0.5. The case `n = 3` also needs the Gauss inverse branches of ProbabilisticAndMetricNumberTheory §4.4.
- **The operator measure of noncompactness (§3.4)**: `χ(T)`, submultiplicativity, the limit `r_χ(T)` and the bound by `spectralRadius`. This depends on nothing outside the set-level theory that has landed, and it opens Hennion's bound (§3.5).
- **Hilbert cones (§3.3)**: the Hilbert distance and the derivative cones `C_a` in `C¹(Δ; ℝ)`. The C¹ jets it needs are now available. It also draws on a Tau Ceti Hilbert-distance lemma for matrices and on OptimalTransport Layer 13B.
