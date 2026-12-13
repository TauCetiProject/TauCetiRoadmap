<!--tauceti-status:v1 {"roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","remaining":"§7.3: strong stability preservation of explicit Shu–Osher forms for convex functionals (shuOsher_explicit_le), and the SSPRK checks","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"7877a3a6cbcdb641d18ee00126aca64f4e8e63cf448b883fc1c5429a2abca9a5","roadmap":"FiniteDifferenceStabilityAndMethodOfLines","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: FiniteDifferenceStabilityAndMethodOfLines

This file documents the status of the FiniteDifferenceStabilityAndMethodOfLines roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 7, on positivity and strong stability preserving time stepping, has begun: its positivity results for backward Euler and for explicit and diagonally implicit Shu–Osher forms are proved, and its convex-functional theorem is not. Layers 1–6 and 8, including the discrete Laplacian, pseudospectra, the Kreiss matrix theorem and the Barles–Souganidis theorem, have not begun.

### Named results

- **Unconditional positivity of backward Euler** — if forward Euler steps preserve nonnegativity for `t ≥ 0` and `ατ ≤ 1`, and the implicit equation `u = v + τF(t, u)` has a solution depending continuously on `(τ, v)`, then the backward Euler step from a nonnegative state is nonnegative for every `τ ≥ 0`, with no uniqueness assumed ([`backwardEuler_nonneg`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.backwardEuler_nonneg)).
- **Positivity of explicit Shu–Osher forms** — every stage of an explicit Shu–Osher form with nonnegative coefficients and `ατ q_ij ≤ p_ij` is nonnegative when the initial state is, for time-dependent fields evaluated at nonnegative stage offsets and without the consistency condition `∑ p_ij = 1` ([`shuOsher_explicit_nonneg`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.shuOsher_explicit_nonneg)).
- **Positivity of diagonally implicit Shu–Osher forms** — the same conclusion with an implicit diagonal term `τ q_i F(t + c_i τ, v_i)`, `q_i ≥ 0`, when the backward Euler equation has a unique continuous solution; each stage is a backward Euler step from the explicit part ([`shuOsher_nonneg`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.shuOsher_nonneg)).

### Notable definitions and infrastructure

- **The case `α ≤ 0`** — the roadmap drops the source's assumption `α > 0`; [`nonneg_of_forwardEuler_of_nonpos`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.nonneg_of_forwardEuler_of_nonpos) shows that the forward Euler hypothesis then forces the field to be nonnegative at nonnegative states, which is what lets the Shu–Osher results admit terms with `p_ij = 0`.
- **Positivity at the boundary of the cone** — [`apply_nonneg_of_forwardEuler_of_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumericalAnalysis/TimeStepping/Positivity.html#TauCeti.apply_nonneg_of_forwardEuler_of_eq_zero) gives `F_i(t, w) ≥ 0` at a nonnegative state with `w_i = 0`, the first-exit step in the backward Euler proof.

### Roadmap coverage

Layer 7 is partial: §7.1 (backward Euler) and §7.2 (explicit and diagonally implicit Shu–Osher forms) are done, while §7.3, strong stability preservation for convex functionals with time-dependent fields, is not proved, and the worked checks (SSPRK2, SSPRK3, the `p_ij = 0` negative control) are not recorded here as landed. Layers 1 through 6 and Layer 8 are untouched: no declarations for the tridiagonal Toeplitz and five-point matrices, pseudospectra, the Kreiss constants, logarithmic norms, normal-matrix and von Neumann stability, local schemes and the CFL condition, or viscosity solutions appear in the evidence.

## The frontier

- **Strong stability preservation for convex functionals** (`shuOsher_explicit_le`, §7.3) — the last headline of Layer 7: an explicit Shu–Osher form under `ατ q_ij ≤ p_ij` does not increase a convex `Φ` that forward Euler steps do not increase. The route is that of the explicit positivity result with Jensen's inequality in place of positivity, now using `∑ p_ij = 1`; the case `α ≤ 0` needs the extra argument that a direction along which `Φ` does not increase from one point does not increase it from any.
- **The CFL condition is necessary** (Layer 6) — local schemes, their numerical domain of dependence under iteration, and the theorem that convergence of a local scheme of radius `r` forces `|a|μ ≤ r`. The layer stands alone.
- **The discrete Laplacian** (Layer 1) — eigenpairs of tridiagonal Toeplitz matrices first, since the five-point matrix, its M-matrix property, the discrete maximum principle and the `h²/96` convergence bound all build on them; §1.3 draws irreducible diagonal dominance from the regular splittings roadmap.
- **Pseudospectra and logarithmic norms** (Layers 2 and 4) — independent operator theory on a finite-dimensional complex normed space; the three equivalent definitions of the pseudospectrum and the existence of the logarithmic norm as a limit are the entry points.
- **The Kreiss matrix theorem with Spijker's constant `eN`** (Layer 3) — the roadmap's deepest target; the easy half and the spectral characterisation of power-bounded operators come first, and the hard half waits on Spijker's arc-length lemma for rational functions.
