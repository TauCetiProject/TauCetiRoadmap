<!--tauceti-status:v1 {"roadmap":"MultivariateMomentProblemsAndPositivstellensatze","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"adapted spaces and Haviland's theorem (§§2.1–2.2); support in K(g) for functionals nonnegative on Q(g) (§2.4)","state":"partial"},{"id":"Layer 3","remaining":"Putinar's and Handelman's theorems with their moment forms, and the bounded density criterion (§§3.3–3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"truncated compact problem, Stochel, finite rank, flat extension and Curto–Fialkow, flat K(g) data (§§5.2–5.3, 5.5–5.7)","state":"partial"}],"readme_sha":"0d9525432b88ea9c578549946066747dc284e10a77ed9de7f93a6a7efbe71c66","roadmap":"MultivariateMomentProblemsAndPositivstellensatze","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: MultivariateMomentProblemsAndPositivstellensatze

This file documents the status of the MultivariateMomentProblemsAndPositivstellensatze roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done. This covers bounded elements, the Archimedean criterion, states with separation, and localizing matrices. The abstract half of Layer 3 is also done: pure states, and the representation theorem of Stone, Kadison, Krivine and Jacobi. Putinar's and Handelman's Positivstellensätze, Haviland's theorem and all of Layer 4 have not begun. In Layer 2 the support criteria are done, and in Layer 5 the Richter–Tchakaloff theorem and the Hankel ranks of atomic functionals are done.

### Named results

- **The representation theorem** — for an Archimedean quadratic module or preprime `Q` of a commutative real algebra, an element positive under every character nonnegative on `Q` lies in `Q` (Schmüdgen, Theorem 12.35); [`mem_of_forall_charactersOn_pos`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/Representation.html#TauCeti.mem_of_forall_charactersOn_pos).
- **Pure states are characters** — an extreme point of the states of an Archimedean quadratic module or preprime is multiplicative (Proposition 12.33); [`map_mul_of_mem_extremePoints_states`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/Representation.html#TauCeti.map_mul_of_mem_extremePoints_states). Together with the fact that [pure states separate](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/State.html#TauCeti.exists_mem_extremePoints_states_nonpos) (Proposition 12.32), this is what the representation theorem is built from.
- **The Archimedean criterion** — a quadratic module of `ℝ[x₁, …, x_d]` is Archimedean exactly when it contains `N − ∑ xᵢ²` for some `N` (Corollary 12.8); [`IsQuadraticModule.isArchimedeanCone_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/MvPolynomial.html#TauCeti.IsQuadraticModule.isArchimedeanCone_iff). It follows that `K(g)` is [compact](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/MvPolynomial.html#TauCeti.isCompact_basicClosedSet) whenever `Q(g)` is Archimedean.
- **Supports from moment growth** — a measure with all polynomial moments is carried by `{|gⱼ| ≤ cⱼ}` exactly when its even moments of the `gⱼ` grow at most like `cⱼ^{2n}` (Proposition 12.15); [`measure_compl_eq_zero_iff_integral_pow_le`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/SupportFromMoments.html#TauCeti.measure_compl_eq_zero_iff_integral_pow_le).
- **The Richter–Tchakaloff theorem** — integration against a measure, on a finite-dimensional space of integrable functions, is a positive combination of at most that many point evaluations (Schmüdgen, Theorem 1.24 and Corollary 1.25); [`Measure.exists_finset_integral_eq_sum`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/RichterTchakaloff.html#MeasureTheory.Measure.exists_finset_integral_eq_sum).

### Notable definitions and infrastructure

- **States and characters** [`states`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/State.html#TauCeti.states) and [`charactersOn`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/State.html#TauCeti.charactersOn). The states form a convex set that is compact under pointwise convergence. This is the setting in which Krein–Milman produces pure states.
- **The localizing matrix** [`localizingMatrix`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/LocalizingMatrix.html#TauCeti.localizingMatrix). By [Proposition 12.14](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/LocalizingMatrix.html#TauCeti.nonneg_on_quadraticModuleOf_iff), positivity on `Q(g)` is a semidefiniteness condition on the moment and localizing matrices. This is the form in which the moment side of Putinar's theorem will be used.
- **The Hankel form and its rank** [`hankelRank`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/HankelRank.html#TauCeti.hankelRank), in every dimension. It comes with the [rank bound for atomic functionals](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/HankelRank.html#TauCeti.hankelRank_le_card_and_eq_iff) and its equality case (Proposition 17.21). The finite-rank and flat-extension theorems are stated in terms of it.

### Roadmap coverage

- **Layer 1** is done: §§1.1–1.4 are all in the index.
- **Layer 2** is partial. §2.3 is done, and so is the zero-set half of §2.4. There are no adapted spaces, no `IsMomentFunctional`, no Haviland's theorem, and no support in `K(g)` for functionals nonnegative on `Q(g)`.
- **Layer 3** is partial. §§3.1–3.2 are done. Putinar's theorem, Handelman's theorem and the bounded density criterion (§§3.3–3.5) are absent.
- **Layer 4** is untouched. There is no multivariate determinacy predicate, no Petersen's theorem and no positive functional without a representing measure.
- **Layer 5** is partial. §5.1, Richter–Tchakaloff, is done; whether Tchakaloff's cubature corollary is stated separately is unclear from the index. §5.4 is done. The truncated problem on a compact set, Stochel's theorem, finite rank, flat extension with Curto–Fialkow, and flat data on `K(g)` are absent.

## The frontier

- **Putinar's Positivstellensatz (§3.3)** — identify the characters of `MvPolynomial ι ℝ` nonnegative on `Q(g)` with the points of `K(g)`. Only the direction that [elements of `Q(g)` are nonnegative on `K(g)`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/MvPolynomial.html#TauCeti.eval_nonneg_of_mem_quadraticModuleOf) is present. With that identification, the positivity half follows from the representation theorem; the moment half needs Haviland's theorem.
- **Haviland's theorem (§§2.1–2.2)** — adapted spaces and their representation theorem from `riesz_extension` and the Riesz–Markov–Kakutani measure, then Haviland's theorem itself, with `IsMomentFunctional`. The moment forms of Putinar and Handelman, Stochel's theorem and the bounded density criterion all wait on it.
- **Handelman's theorem (§3.4)** — the representation theorem is already stated for preprimes. What remains is to show that `P(g)` is Archimedean, using Farkas' lemma from ConvexAnalysisAndDuality §1.4, and to identify its characters with `K(g)`.
- **The truncated problem on a compact set (§5.2)** — combine Richter–Tchakaloff, now in place, with the Riesz extension on polynomials of degree at most `2n` restricted to `K`.
- **Support in `K(g)` (§2.4, first half)** — a compactly carried measure whose functional is nonnegative on `Q(g)` lives on `K(g)`, by Stone–Weierstrass tents. The neighbouring results of §2.3 are already done.
