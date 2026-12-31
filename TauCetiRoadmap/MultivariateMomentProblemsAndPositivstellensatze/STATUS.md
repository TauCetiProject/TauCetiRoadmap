<!--tauceti-status:v1 {"roadmap":"MultivariateMomentProblemsAndPositivstellensatze","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c","ts":"2026-12-30T13:39:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"support in K(g) for compactly carried measures nonnegative on Q(g) (Schmüdgen, Proposition 12.18, §2.4)","state":"partial"},{"id":"Layer 3","remaining":"the bounded density criterion exists_bounded_density_iff (§3.5)","state":"partial"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"flat extension and Curto–Fialkow (§5.6), the truncated K(g)-moment problem with flat data (§5.7)","state":"partial"}],"readme_sha":"0d9525432b88ea9c578549946066747dc284e10a77ed9de7f93a6a7efbe71c66","roadmap":"MultivariateMomentProblemsAndPositivstellensatze","to_sha":"addc90d241877d5c6b91cbe09b4d502bc85bd91c"}-->
# Status: MultivariateMomentProblemsAndPositivstellensatze

This file documents the status of the MultivariateMomentProblemsAndPositivstellensatze roadmap up until `addc90d` (2026-12-30T13:39:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's centre is done. Haviland's theorem, the representation theorem, and Putinar's and Handelman's Positivstellensätze with their moment forms are all proved, and Layer 1 is complete. Layers 2, 3 and 5 each lack a few named results: support in `K(g)`, the bounded density criterion, and the flat extension theorems. Layer 4 has not begun.

### Named results

- **Putinar's Positivstellensatz** — if `Q(g)` is Archimedean, every polynomial positive on `K(g)` lies in `Q(g)`, and a functional is a `K(g)`-moment functional exactly when it is nonnegative on `Q(g)` (Schmüdgen, Theorem 12.36); [`putinar`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/Positivstellensatz.html#TauCeti.putinar). An [explicit example](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/Positivstellensatz.html#TauCeti.exists_isArchimedeanCone_forall_eval_nonneg_notMem_quadraticModuleOf) shows that positivity cannot be weakened to nonnegativity.
- **Handelman's theorem** — if some generators are affine and cut out a nonempty compact polyhedron, `P(g)` contains every polynomial positive on `K(g)`, and moment functionals on `K(g)` are detected on products of powers of the generators (Theorems 12.44–12.45); [`handelman`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/Positivstellensatz.html#TauCeti.handelman). Its special case on the cube is [the Hausdorff moment problem on `[0, 1]^d`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/Positivstellensatz.html#TauCeti.exists_measure_Icc_integral_prod_pow_eq_iff).
- **Haviland's theorem** — for closed `K`, a functional on polynomials is a `K`-moment functional exactly when it is nonnegative on polynomials nonnegative on `K` (Theorem 1.12); [`haviland`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/Haviland.html#TauCeti.haviland). It is built on [the representation theorem on adapted spaces](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/Adapted.html#TauCeti.nonneg_iff_exists_measure_of_isAdapted).
- **The representation theorem** — for an Archimedean quadratic module or preprime of a commutative real algebra, an element positive under every character nonnegative on it lies in it (Theorem 12.35); [`mem_of_forall_charactersOn_pos`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/Representation.html#TauCeti.mem_of_forall_charactersOn_pos). It is proved from the fact that pure states are characters.
- **Positive functionals of finite rank** — a functional nonnegative on squares whose Hankel ranks are eventually `r` has exactly one representing measure, a positive combination of `r` point masses (Theorem 17.29); [`exists_finset_forall_measure_iff_eq_sum_dirac_of_eventually_hankelRank_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/FiniteRank.html#TauCeti.exists_finset_forall_measure_iff_eq_sum_dirac_of_eventually_hankelRank_eq).

### Notable definitions and infrastructure

- **Moment functionals** [`IsMomentFunctional`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/Haviland.html#TauCeti.IsMomentFunctional): a measure carried by `K` integrates every polynomial to the value of the functional. Haviland's, Putinar's, Handelman's and Stochel's theorems are all stated in these terms.
- **Adapted spaces** [`IsAdapted`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/RieszMarkovKakutani/Adapted.html#TauCeti.IsAdapted): these are subspaces of `C(X, ℝ)` on which positive functionals are integrals. Restricted polynomials [form one on every closed set](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/Haviland.html#TauCeti.isAdapted_range_toContinuousMapOnAlgHom), and Haviland's theorem rests on that fact.
- **Characters as points** [`charactersOn_eq_image_aeval`](https://taucetiproject.org/docs/TauCeti/Algebra/Order/Ring/Ordering/QuadraticModule/Positivstellensatz.html#TauCeti.charactersOn_eq_image_aeval): the characters of the polynomial ring nonnegative on a cone are the evaluations at the points where the cone is nonnegative. It turns the abstract representation theorem into Positivstellensätze on `K(g)`.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. Adapted spaces, Haviland's theorem and supports from moment growth (§§2.1–2.3) are done, as is support in a zero set. Support in `K(g)` for compactly carried measures (Proposition 12.18) is not in the index.
- **Layer 3** is partial. §§3.1–3.4 are done, including the unit-ball and Hausdorff corollaries. The bounded density criterion (§3.5) is absent.
- **Layer 4** is untouched. There is no multivariate determinacy predicate, no Petersen's theorem and no positive functional without a representing measure.
- **Layer 5** is partial. Richter–Tchakaloff, the [truncated `K`-moment problem on compact `K`](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/TruncatedCompact.html#IsCompact.truncated_nonneg_iff_exists_finset_sum_eval), [Stochel's theorem](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/Haviland.html#IsClosed.stochel), Hankel ranks of atomic functionals and finite rank (§§5.1–5.5) are in the index. Earlier reports missed the second and third of these. Whether Tchakaloff's cubature corollary is stated separately is unclear. Flat extension, Curto–Fialkow and flat data on `K(g)` (§§5.6–5.7) are absent.

## The frontier

- **The bounded density criterion (§3.5)** — every ingredient is in place: the moment form of Putinar's theorem, [determinacy of compactly carried measures](https://taucetiproject.org/docs/TauCeti/Analysis/MomentProblem/SupportFromMoments.html#TauCeti.Measure.ext_of_forall_integral_eval_eq_of_support), and Mathlib's Radon–Nikodym derivative. What remains is to show `ν ≤ c μ` and bound the density.
- **Support in `K(g)` (§2.4)** — show that a compactly carried measure whose functional is nonnegative on `Q(g)` lives on `K(g)`, by Stone–Weierstrass approximation of tents. It is needed without any Archimedean hypothesis, so Putinar's theorem does not supply it.
- **The flat extension theorem and Curto–Fialkow (§5.6)** — the Hankel rank and the finite-rank theorem are in place. What remains is the unique flat extension of a positive truncated functional, and its atomic representation.
- **Flat data on `K(g)` (§5.7)** — this needs `degreeBound` and waits on §5.6.
- **Petersen's theorem (§4.1) and §4.2** — Layer 4 has not begun. A one-variable [`IsMomentDeterminate`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Determinacy.html#MeasureTheory.Measure.IsMomentDeterminate) exists in the tree. Petersen's theorem also consumes the Riesz density criterion from the one-variable determinacy roadmap.
