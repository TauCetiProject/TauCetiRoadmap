<!--tauceti-status:v1 {"roadmap":"ProbabilisticAndMetricNumberTheoryPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the C1 Leibniz rule ‖fg‖ ≤ ‖f‖‖g‖ for complex jets (0.5)","state":"partial"},{"id":"Layer 1","remaining":"the ten derivative bounds (1.2), eventual_contraction (1.3) and the closed coding attractor (1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Schauder-Tychonoff, eigenprobabilities, Hilbert cones, Hennion bound, cone convergence and Ruelle-Perron-Frobenius (3.1-3.3, 3.5-3.7)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"69dba671739203045ed115fc9c14efc9cc0100292bb882f09e5ac94f13c8c04d","roadmap":"ProbabilisticAndMetricNumberTheoryPartII","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: ProbabilisticAndMetricNumberTheoryPartII

This file documents the status of the ProbabilisticAndMetricNumberTheoryPartII roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is complete except for the C¹ Leibniz rule: the simplex, the branches and their weights, the words with the renewal count, and the C¹ jet spaces with pullback and compact inclusion are all in place. Layers 1 and 3 have one section each: the core/cusp decomposition (§1.1) and the measure of noncompactness for sets and operators (§3.4). Transfer operators, contraction, Ruelle–Perron–Frobenius and everything after them have not started.

### Named results

- **The renewal equation**: `N(w, r) = 1{r ≥ 0} + Σ_a N(F_a w, r − τ_a(w))` on the simplex, a finite sum at each time. This is the identity that the uniform counting theorem of Layer 6 will invert ([`wordCount_eq_add_finsum`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordCount_eq_add_finsum)).
- **Freeness of `Γ′`**: the accelerated generators `γ_{n−1}^A γ_j` freely generate their semigroup, so counting words is the same as counting semigroup elements ([`wordMove_injective`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordMove_injective)).
- **The uniform delay estimates**: every delay `τ_a = log q_a` is at least `log(3/2)`, and its derivative has norm below `2`, uniformly in the letter. These make the count finite and drive the later C¹ bounds ([`norm_fderiv_branchDelay_lt_two`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Branch.html#TauCeti.norm_fderiv_branchDelay_lt_two)).
- **The C¹ pullback bound**: composing with a C¹ map `Φ` is a bounded operator on jets, with derivative `(Df ∘ Φ) DΦ` and norm at most `max(1, ‖DΦ‖_∞)` ([`norm_compCLM_le`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/C1Jet/Comp.html#TauCeti.C1Jet.norm_compCLM_le)).
- **The noncompactness radius is at most the spectral radius**: on a complex Banach space, `r_χ(T) = lim χ(T^n)^{1/n}` (the limit exists by Fekete's lemma) is bounded by `spectralRadius ℂ T` ([`ballNoncompactnessRadius_le_spectralRadius`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/MeasureNoncompactness.html#ContinuousLinearMap.ballNoncompactnessRadius_le_spectralRadius)).

### Notable definitions and infrastructure

- **The renewal count `N(w, r)`**: the number of words, the empty word included, whose delay at `w` is at most `r` ([`wordCount`](https://taucetiproject.org/docs/TauCeti/Dynamics/OrderedSimplex/Word.html#TauCeti.wordCount)). It is the object of the roadmap's third main theorem, and it is already known to be monotone, right-continuous and measurable.
- **C¹ jets** on a convex set: value–derivative pairs satisfying the segment identity, normed by `‖f‖_∞ + ‖D‖_∞` ([`C1Jet`](https://taucetiproject.org/docs/TauCeti/Analysis/FunctionalSpaces/C1Jet/Basic.html#TauCeti.C1Jet)). They form a Banach space that agrees with `ContDiffOn` functions, the value inclusion is compact by Arzelà–Ascoli, and pullback is now available. This is the space on which the transfer operators will act.
- **The measure of noncompactness of an operator**: `χ(T)` is the ball-cover measure of the image of the unit ball ([`ballMeasureNoncompactness`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/MeasureNoncompactness.html#ContinuousLinearMap.ballMeasureNoncompactness)). It is submultiplicative and bounded by the norm, vanishes exactly on compact operators, and is unchanged by compact perturbation. It is what Hennion's bound estimates.

### Roadmap coverage

**Layer 0** is partial: §§0.1–0.4 are done, and of §0.5 only the Leibniz rule for products of jets remains. **Layer 1** is partial: §1.1 is done, but the ten derivative bounds (§1.2), `eventual_contraction` (§1.3) and the coding attractor (§1.4) are untouched. **Layer 3** is partial: §3.4 is done. Schauder–Tychonoff, eigenprobabilities, Hilbert cones, Hennion's bound, cone convergence and Ruelle–Perron–Frobenius remain. Tau Ceti has Schauder's theorem for compact convex sets in normed spaces ([`schauderFixedPoint_compactConvex`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/SchauderFixedPoint.html#TauCeti.schauderFixedPoint_compactConvex)), but not the locally convex form that §3.1 asks for. **Layers 2, 4, 5, 6 and 7** are untouched.

## The frontier

- **The Leibniz rule (§0.5)**: `‖fg‖_{C¹} ≤ ‖f‖_{C¹} ‖g‖_{C¹}` for complex jets. It is the last piece of Layer 0, and the C¹ boundedness of the transfer operator (§2.1) needs it together with the pullback that has landed.
- **Ten derivative bounds (§1.2)**: the short-block estimates (5.1)–(5.10) on `Δ₀`, core and cusp. The coordinate bounds of §1.1 are proved. These bounds are what `eventual_contraction` (§1.3) is built from. For `n = 3`, §1.3 also needs the Gauss inverse branches of ProbabilisticAndMetricNumberTheory §4.4.
- **Hennion's essential-radius bound (§3.5)**: spectral values beyond the constant `r` of a two-norm inequality `‖T^k f‖ ≤ R p(f) + r^k ‖f‖` are isolated eigenvalues with finite-dimensional generalised eigenspaces. §3.4 now supplies `χ(T)`, `r_χ` and the spectral-radius comparison. What remains is the Fredholm argument and the BanachAlgebras A2 Riesz idempotent.
- **The countable transfer operator (§2.1)**: `L_s f(w) = Σ_a q_a(w)^{−s} f(F_a w)` as a bounded operator on `C(Δ)` and `C¹(Δ)` for `Re s > 1`. The C⁰ part needs only Layer 0. The C¹ part waits on the Leibniz rule and §1.3.
- **Schauder–Tychonoff (§3.1)**: the fixed-point theorem in Hausdorff locally convex spaces, needed for eigenprobabilities (§3.2). Brouwer's theorem for compact convex sets ([`brouwerFixedPoint_compactConvex_continuousOn`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/BrouwerFixedPoint.html#TauCeti.brouwerFixedPoint_compactConvex_continuousOn)) is already in Tau Ceti, so its main input is available.
