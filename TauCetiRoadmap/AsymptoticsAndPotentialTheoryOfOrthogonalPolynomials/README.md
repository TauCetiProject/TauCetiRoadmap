# Roadmap: Asymptotics and potential theory of orthogonal polynomials

**Summary.** This roadmap builds logarithmic potential theory for compact subsets of the plane
and uses it to describe the `n`th-root behaviour and the zeros of orthogonal polynomials, and it
proves the classical asymptotic formulas of the Jacobi and Laguerre polynomials.

- *Equilibrium measures.* For a probability measure `μ` on `ℂ` the logarithmic potential is
  `U^μ(z) = ∫ log (1/|z − w|) dμ(w)` and the energy is `I(μ) = ∫ U^μ dμ`. Every nonempty compact
  set `K` carries a probability measure of minimal energy, and that minimum is `−log d(K)`, where
  `d(K)` is the transfinite diameter; when `d(K) > 0` the minimizer `ω_K` is unique, its potential
  is at most `−log d(K)` everywhere and equal to it on `K` up to a set no measure of finite energy
  charges (Frostman), and the counting measures of Fekete points converge to it. The equilibrium
  measure of `[−1, 1]` is the arcsine law `dx/(π √(1 − x²))`, of energy `log 2`, and that of a
  circle or a closed disc of radius `r > 0` is the normalized arc measure of the circle.
- *Green function.* For `d(K) > 0` the function `g(z) = −log d(K) − U^{ω_K}(z)` is harmonic off
  `K` and behaves like `log |z| − log d(K)` at infinity. For `K = [−1, 1]` it is
  `log |z + √(z − 1) √(z + 1)|`, and every complex polynomial `p` satisfies the Bernstein–Walsh
  inequality `|p(z)| ≤ ‖p‖_{[−1,1]} |z + √(z − 1) √(z + 1)|^{deg p}`.
- *`n`th-root bounds and regularity.* Let `μ` be a measure on `ℝ` with compact infinite support
  `S`, finite moments and monic orthogonal polynomials `Pₙ`. Then
  `c_μ ≤ liminf ‖Pₙ‖^{1/n} ≤ limsup ‖Pₙ‖^{1/n} ≤ d(S)`, with `c_μ` the minimal-carrier capacity.
  The measure is regular when `‖Pₙ‖^{1/n} → d(S)`. A measure whose density with respect to an
  equilibrium measure of `S` is positive almost everywhere is regular (Erdős–Turán). Real monic
  polynomials of degree `n` with `n` zeros in `[−1, 1]` and `limsup ‖pₙ‖^{1/n} ≤ 1/2` in the sup
  norm on `[−1, 1]` have zeros distributed in the limit by the arcsine law.
- *Classical asymptotics.* For all real `α, β`: the generating function of the Jacobi
  polynomials, Darboux's asymptotic formula for `Pₙ^{(α,β)}(cos θ)` on `0 < θ < π` and for
  `Pₙ^{(α,β)}(x)` off `(−∞, 1]`, and the Mehler–Heine limits
  `n^{−α} Pₙ^{(α,β)}(cos(z/n)) → (z/2)^{−α} J_α(z)` and `n^{−α} Lₙ^{(α)}(z/n) → z^{−α/2} J_α(2√z)`
  locally uniformly on `ℂ`; for `α, β > −1`, `n θ_{n,k} → j_{α,k}` for the `k`th largest zero
  `cos θ_{n,k}` of `Pₙ^{(α,β)}`.

The roadmap is a synthesis of Stahl and Totik (*General Orthogonal Polynomials*, Chapters 1–4
and the Appendix), Borodachov, Hardin and Saff (*Discrete Energy on Rectifiable Sets*, §§4.1,
4.2, 4.4, 4.6), Conway (*Functions of One Complex Variable II*, Chapters 19 and 21), Ismail
(*Classical and Quantum Orthogonal Polynomials in One Variable*, §§4.3, 4.8) and Andrews, Askey
and Roy (*Special Functions*, §§4.11, 4.14). The layers follow proof dependency, not the order
of any one source.

The nearest roadmaps are these. [ClassicalArithmeticCompletion][CAC] §§6.18 and 6.40 supply the
transfinite diameter, its value on discs and segments and its affine law; this roadmap adds the
energy problem on top of it. [SpecialFunctionsOrthogonalPolynomialsGeneral][SFOPG] §§2.1–2.3
supply the monic and orthonormal polynomials of a measure, which Layer 3 studies.
[ZerosOfOrthogonalPolynomials][ZOP] supplies the root-counting measure (§1.2) and the arcsine
law on `[−1, 1]` (§4.1); its arcsine limit for the Chebyshev zeros is a special case of 3.3, and
it leaves the potential-theoretic generalization outside its scope. [LaguerreJacobi][LJ] §§1.1
and 3.2 supply the Laguerre and Jacobi polynomials of Layer 4, and [AsymptoticExpansions][AE]
§13.6 supplies Darboux's method for their asymptotics. [RandomMatrices][RM] §10.2 owns the
logarithmic potential `∫ log |z − w| dμ(w)` with the opposite sign, its Laplacian and the
convergence theorem for potentials; `logPotential` here is the `EReal` extension of its
negative, with the external-field-free energy and the equilibrium problem that §10.2 does not
contain.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the README's other targets are supporting results and corollaries of the
stated headlines, given in prose with their locators or proof routes.

Suggested home: `TauCeti/Analysis/Complex/LogarithmicPotential/` for Layers 1–2 and
`TauCeti/Analysis/SpecialFunctions/OrthogonalPolynomials/Asymptotics/` for Layers 3–4.

## How to read the build

Layer 1 defines the logarithmic kernel, potential and energy of measures on `ℂ`, proves the
principle of descent, and develops the equilibrium measure of a compact set: existence, the
identification of the minimal energy with `−log d(K)`, uniqueness, Fekete points, Frostman's
theorem and its converse, and the segment and the circle. Layer 2 builds the Green function with
pole at infinity from the equilibrium measure and proves the Bernstein–Walsh inequality on
`[−1, 1]`. Layer 3 applies Layers 1–2 to the orthogonal polynomials of a measure with compact
support on the real line: the bounds for `‖Pₙ‖^{1/n}`, regularity and the Erdős–Turán criterion,
and the zeros of polynomials of asymptotically minimal norm on `[−1, 1]`. Layer 4 is independent
of Layers 1–3: it proves the Jacobi generating function and deduces Darboux's formulas, the
Mehler–Heine limits and the limits of the largest zeros. Each
subsection has bold headlines with a Lean name, a locator with its printed page or a proof route,
and a *Needs:* line; each layer ends with **Checks.**

## Conventions

- **Kernel, potential, energy.** `logKernel z w = −ENNReal.log ‖z − w‖ₑ` is the `EReal` value of
  `log (1/|z − w|)`, which is `⊤` at `z = w`. For a measure `μ` on `ℂ`, `logPotential μ z` is
  `∫⁻ (logKernel z w).toENNReal dμ(w) − ∫⁻ (−logKernel z w).toENNReal dμ(w)`, coerced to `EReal`,
  and `logEnergy μ` is the same difference on `μ.prod μ`. For finite measures of bounded support
  the second integral is finite, so the difference is meaningful and may be `⊤`; every statement
  of the roadmap is about such measures. Outside that class the convention `⊤ − ⊤ = ⊥` of `EReal`
  is a junk value. A probability measure of bounded support with an atom has energy `⊤`. Where
  `w ↦ log |z − w|` is `μ`-integrable, `logPotential μ z` is the negative of the logarithmic
  potential of [RandomMatrices][RM] §10.2.
- **Capacity.** The capacity of a compact set `K ⊆ ℂ` is the transfinite diameter
  `transfiniteDiameter K` of [ClassicalArithmeticCompletion][CAC] §6.18, written `d(K)`;
  `Suggested.lean` carries verbatim local copies of it and of `finiteFeketeDiameter`. It is used
  only for compact sets, where the suprema in its definition are of bounded sets. The minimal
  energy is `−ENNReal.log (ENNReal.ofReal (d(K)))`, which is `⊤` exactly when `d(K) = 0`; no
  second capacity is defined. Sets "of capacity zero" are never named: a property holds
  *quasi-everywhere* on `K` when it holds `ν`-almost everywhere for every probability measure `ν`
  on `K` with `logEnergy ν ≠ ⊤`.
- **Equilibrium measures.** `IsEquilibriumMeasure K μ` says that `μ` is a probability measure
  with `μ Kᶜ = 0` whose energy is at most that of every such measure. When `d(K) = 0` every
  probability measure on `K` qualifies, so statements that use uniqueness assume `0 < d(K)`.
  Statements take the equilibrium measure as an argument `ω` with this hypothesis, so that no
  choice is made.
- **Green function.** `greenFunction ω z = logEnergy ω − logPotential ω z`. For `0 < d(K)` and
  `ω` an equilibrium measure of `K` it is finite everywhere (2.1), and statements use its
  `toReal`.
- **Weak convergence.** Sequences of probability measures on `ℂ` converge in Mathlib's topology
  on `ProbabilityMeasure ℂ`. Limits of root-counting measures, all carried by one compact set,
  are stated against continuous test functions `f : ℝ → ℝ`, as in
  [ZerosOfOrthogonalPolynomials][ZOP].
- **Orthogonal polynomials.** For `μ : Measure ℝ` with `IsOrthogonalityMeasure μ` (finite
  moments, infinite support), `monic μ n` is the monic orthogonal polynomial `Pₙ`,
  `normSq μ (monic μ) n = ‖Pₙ‖²`, all from [SpecialFunctionsOrthogonalPolynomialsGeneral][SFOPG]
  §§2.1–2.3, with verbatim local copies; `pₙ = Pₙ/‖Pₙ‖` is the orthonormal polynomial, with
  leading coefficient `γₙ = 1/‖Pₙ‖`.
  Layer 3 assumes that `μ.support` is compact and writes `S = μ.support` and `S_ℂ` for its image
  under `Complex.ofReal`. The root-counting measure `rootMeasure` is that of
  [ZerosOfOrthogonalPolynomials][ZOP] §1.2.
- **`n`th roots.** `x ^ (1 / (n : ℝ))` is `Real.rpow`; at `n = 0` it is `x ^ 0 = 1`, which does
  not affect limits. Lower and upper limits of `n`th roots are taken in `ℝ≥0∞` after
  `ENNReal.ofReal`, so that no unbounded real `limsup` occurs.
- **Classical polynomials.** `Polynomial.jacobi α β n` and `Polynomial.laguerre α n` are those of
  [LaguerreJacobi][LJ] §§3.2 and 1.1, over `ℝ` or `ℂ` with the parameters cast; they are defined
  for all parameters. Complex powers `a ^ b` are Mathlib's principal `cpow`. `₀F̃₁(; b; z)` is
  Mathlib's `Complex.regularizedHGFun 0 {b} z`, so that `(z/2)^{−α} J_α(z) = ₀F̃₁(; α + 1; −z²/4)`
  holds for every complex `α` and needs no case split at negative integers. `j_{α,k}` is
  `Real.besselJZero α k` of [SpecialFunctionsBessel][BES] (defined in its Conventions; §10.1
  proves that the zeros exist, are simple and are enumerated increasingly), counted from `k = 1`.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials`.

## Layer 1: Logarithmic potentials, energy and equilibrium measures

### 1.1 Potentials, energy and the principle of descent

The definitions `logKernel`, `logPotential` and `logEnergy` are those of the conventions.

- **Descent for potentials** (`logPotential_le_liminf`): let `K` be compact, `μₙ, μ` probability
  measures on `ℂ` with `μₙ Kᶜ = 0` and `μₙ → μ` weakly, and `zₙ → z`. Then
  `U^μ(z) ≤ liminf U^{μₙ}(zₙ)` (Borodachov–Hardin–Saff, Theorem 4.1.2, (4.1.5), p. 130; Stahl–
  Totik, Appendix A.III, principle of descent, p. 222).
- **Descent for the energy** (`logEnergy_le_liminf`): under the same hypotheses,
  `I(μ) ≤ liminf I(μₙ)` (Borodachov–Hardin–Saff, Theorem 4.1.2, (4.1.6), p. 130).
- **Affine covariance** (`logEnergy_map_affine`): for a probability measure `μ` of bounded
  support and `a ≠ 0`, the image of `μ` under `z ↦ a z + b` has energy `I(μ) − log |a|`.
- Target in prose: for a finite measure `μ` of compact support, `U^μ` is lower semicontinuous
  on `ℂ`, harmonic off the support of `μ`, and `U^μ(z) + μ(ℂ) log |z| → 0` as `z → ∞`
  (Borodachov–Hardin–Saff, Proposition 4.1.1, p. 129; Conway, Chapter 19, Proposition 5.2,
  p. 229, and Theorem 5.3, p. 230).
- Target in prose: the maximum principle for potentials: if `μ` is a finite measure carried by a
  nonempty compact set `L` and `U^μ ≤ M` on `L`, then `U^μ ≤ M` on `ℂ` (Conway, Chapter 19,
  Proposition 5.10, p. 233). Its proof has two inputs: Conway's Lemma 5.9, p. 232, a continuity
  step: if `U^μ(a) < ∞` at `a ∈ L`, then for every `ε > 0` and `z` near `a`,
  `U^μ(z) ≤ ε + U^μ(κ)` for a point `κ ∈ L` nearest to `z`, so `U^μ ≤ M + ε` on a neighbourhood
  of `L`; and the maximum principle for harmonic functions on the bounded components of `ℂ ∖ L`
  and on the unbounded one, where `U^μ → −∞` when `μ ≠ 0`. For `μ = 0` the potential is `0`, and
  `M ≥ 0` because `L` is nonempty. Lemma 5.9 is a target of this subsection.

*Proof route.* Descent: the kernel is bounded below on `K × K` and is the increasing limit of the
continuous truncations `min(logKernel, m)`; weak convergence of `μₙ` and of `μₙ ⊗ μₙ` handles each
truncation, and monotone convergence finishes (Borodachov–Hardin–Saff, proof of Theorem 4.1.2,
p. 130). Affine covariance: `log (1/|(a z + b) − (a w + b)|) = log (1/|z − w|) − log |a|` and
`μ ⊗ μ` has mass `1`; both lower integrals are transported by the change of variables.

*Needs:* Mathlib `ProbabilityMeasure` and its topology, product measures,
`MeasureTheory.lintegral_iSup` (monotone convergence), `ENNReal.log`, `EReal.toENNReal`; for the
prose targets Mathlib `InnerProductSpace.HarmonicOnNhd`, and for the maximum principle
Conway's Lemma 5.9 (the continuity step, proved from the triangle inequality
`|w − κ| ≤ 2 |w − z|` and the absence of atoms where `U^μ < ∞`) with
`InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` (a harmonic function is
locally the real part of a holomorphic one) with `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`
applied to its exponential.

### 1.2 Equilibrium measures

- **Existence** (`exists_isEquilibriumMeasure`): every nonempty compact `K ⊆ ℂ` carries an
  equilibrium measure (Borodachov–Hardin–Saff, Lemma 4.1.3, p. 131; Conway, Chapter 21,
  Theorem 7.9, p. 336).
- **Minimal energy** (`IsEquilibriumMeasure.logEnergy_eq`): for compact `K`, an equilibrium
  measure has energy `−log d(K)`, which is `⊤` exactly when `d(K) = 0` (Borodachov–Hardin–Saff,
  Theorem 4.2.2, p. 132, `τ_K(A) = W_K(A)` for the logarithmic kernel; Conway, Chapter 21,
  Theorem 11.4, p. 357).
- **Uniqueness** (`IsEquilibriumMeasure.unique`): if `0 < d(K)`, two equilibrium measures of `K`
  are equal (Borodachov–Hardin–Saff, Theorem 4.2.7, p. 136, with Theorem 4.4.8, p. 158; Conway,
  Chapter 21, Theorem 10.2(b), p. 352).
- **Fekete points** (`tendsto_sum_fekete`): if `0 < d(K)`, `ω` is the equilibrium measure and
  `zₙ ∈ K^{n+2}` attains `finiteFeketeDiameter K (n + 2)`, then
  `(n + 2)⁻¹ ∑ᵢ f(zₙ,ᵢ) → ∫ f dω` for every continuous `f : ℂ → ℝ` (Borodachov–Hardin–Saff,
  Theorem 4.2.2, pp. 132–133, and Corollary 4.2.9, p. 137).

*Proof route.* Existence: when `K` is finite every probability measure on `K` has an atom and
energy `⊤`, and any Dirac mass at a point of `K` is an equilibrium measure; otherwise take a
minimizing sequence, extract a weakly convergent subsequence (Prokhorov on the compact set `K`)
and apply descent (1.1). Minimal energy: for the logarithmic kernel the discrete energy of an
`N`-point configuration is `−2 log ∏_{i<j} |zᵢ − zⱼ|`, so `τ_N = −log δ_N(K)` in the notation of
Borodachov–Hardin–Saff; integrating the discrete energy against `ω^{⊗N}` gives `τ_N ≤ W`. The
counting measures of maximizing tuples have energy `⊤`, so descent (1.1) says nothing about
them; instead, for each continuous truncation `min(logKernel, m)` the truncated energy of the
counting measure of an `N`-point maximizing tuple is at most `τ_N (1 − 1/N) + m/N`, weak
convergence passes this to a cluster point `λ`, and `m → ∞` with monotone convergence gives
`I(λ) ≤ lim τ_N`, hence `W ≤ lim τ_N` (Borodachov–Hardin–Saff, Lemma 4.2.1 and the proof of
Theorem 4.2.2 through the truncated kernels, pp. 132–133); with
`δ_N → d(K)` from ClassicalArithmeticCompletion §6.40 this is `W = −log d(K)`. Uniqueness: the
logarithmic kernel is conditionally strictly positive definite on a compact set of positive
capacity (Borodachov–Hardin–Saff, Theorem 4.4.8, p. 158), so for two minimizers the mutual energy
is strictly below the mean of the energies unless they agree (Lemma 4.2.6, p. 135), and their
average would have smaller energy. Fekete points: every weak cluster point of the counting
measures is an equilibrium measure by the same truncation argument, hence `ω` by uniqueness.

*Needs:* 1.1; ClassicalArithmeticCompletion §6.18 (the definitions) and §6.40 (`δ_n(K)`
decreases to `d(K)`); Mathlib's Prokhorov theorem
`isCompact_closure_of_isTightMeasureSet` (probability measures carried by one
compact set form a tight family), `IsCompact.exists_isMaxOn`.

### 1.3 Frostman's theorem and its converse

- **Upper bound** (`IsEquilibriumMeasure.logPotential_le`): for compact `K` and an equilibrium
  measure `ω`, `U^ω(z) ≤ I(ω)` for every `z ∈ ℂ` (Conway, Chapter 21, Theorem 7.12, p. 336;
  Stahl–Totik, (A.8)(a), p. 224; Borodachov–Hardin–Saff, Theorem 4.2.15, p. 140, on the
  support).
- **Equality quasi-everywhere** (`IsEquilibriumMeasure.ae_logPotential_eq`): for every
  probability measure `ν` on `K` with `I(ν) ≠ ⊤`, `U^ω = I(ω)` holds `ν`-almost everywhere
  (Borodachov–Hardin–Saff, Theorem 4.2.14, p. 140, with Lemma 4.2.13, p. 139; Conway, Chapter 21,
  Theorem 7.12, p. 336; Stahl–Totik, (A.8)(b), p. 224).
- **Characterization** (`isEquilibriumMeasure_of_logPotential`): a probability measure `μ` on
  compact `K` and a real `M` such that `U^μ ≥ M` quasi-everywhere on `K` and `U^μ ≤ M`
  `μ`-almost everywhere satisfy `IsEquilibriumMeasure K μ` and `I(μ) = M`
  (Borodachov–Hardin–Saff, Theorem 4.2.16, p. 141, and Theorem 4.2.11, p. 138).

*Proof route.* For `d(K) = 0` the energy of `ω` is `⊤`, no `ν` qualifies, and the first two
statements are trivial; assume `0 < d(K)`. The sets `{z ∈ K : U^ω(z) ≤ I(ω) − 1/n}` are compact
by lower semicontinuity (1.1); if one of them carried a probability measure `ν` of finite energy,
`(1 − ε) ω + ε ν` would have smaller energy for small `ε`, so each is null for every measure of
finite energy (Borodachov–Hardin–Saff, proof of Theorem 4.2.14, p. 140; Conway, proof of
Theorem 7.12, pp. 336–337). On the support of `ω` the reverse inequality follows from
`∫ U^ω dω = I(ω)` and lower semicontinuity (Theorem 4.2.15, pp. 140–141), so `U^ω ≤ I(ω)` on
the support of `ω`, and the maximum principle for potentials (prose target of 1.1, Conway,
Chapter 19, Proposition 5.10, p. 233) carries the bound to all of `ℂ`, as in Conway's proof of
Theorem 7.12, p. 337. For the characterization, `I(μ) = ∫ U^μ dμ ≤ M` is finite, so `μ` itself
has finite energy and `U^μ = M` holds `μ`-almost everywhere; the energy of the signed measure
`μ − ω` is nonnegative by conditional positive definiteness (Theorem 4.4.8, p. 158), and
expanding it gives `I(μ) ≤ I(ω)` (Theorem 4.2.16, proof, pp. 141–142).

*Needs:* 1.1 (lower semicontinuity and the maximum principle for potentials), 1.2.

### 1.4 The segment and the circle

- **The segment** (`isEquilibriumMeasure_arcsine`): `π⁻¹ · measureT`, carried to `ℂ`, is the
  equilibrium measure of `[−1, 1]` (Borodachov–Hardin–Saff, Proposition 4.6.1, p. 175).
- **Its potential** (`logPotential_arcsine`): for every `z ∈ ℂ`,
  `U(z) = log 2 − log |z + √(z − 1) √(z + 1)|`, which is `log 2` on `[−1, 1]`
  (Borodachov–Hardin–Saff, proof of Proposition 4.6.1, pp. 176–177, through the Joukowski map).
- **The circle and the disc** (`isEquilibriumMeasure_circleMeasure`): for `r > 0`, the normalized
  arc measure `circleMeasure c r` is the equilibrium measure of the circle `|z − c| = r` and of
  the closed disc `|z − c| ≤ r`, and its potential is `−log max(|z − c|, r)`
  (Borodachov–Hardin–Saff, Proposition 4.6.4, p. 180, for the circle `S¹`, and Theorem 4.6.7,
  p. 183, for the disc `B²`).
- Target in prose: the minimal energy of `[−1, 1]` is `log 2`, of a circle or a closed disc of
  radius `r > 0` is `−log r`, and the equilibrium measure of `[a, b]` is the image of the arcsine
  law under `x ↦ ((b − a) x + a + b)/2`; these follow from the headlines with 1.2 and the
  affine law of ClassicalArithmeticCompletion §6.18.

*Proof route.* The circle: Mathlib's `circleAverage_log_norm_sub_const_eq_posLog` gives
`(2π)⁻¹ ∫ log |a − e^{it}| dt = log⁺ |a|`, which after translation and scaling is the potential
formula, constant `−log r` on the disc; the characterization of 1.3 with `M = −log r` then gives
both equilibrium statements. The segment: with `x = cos θ` and the Joukowski map
`z = (ξ + ξ⁻¹)/2`, `|z − cos θ| = |ξ − e^{iθ}| |ξ⁻¹ − e^{iθ}|/2`, so the arcsine potential is
`log 2` plus two circle potentials, which the circle case evaluates (Borodachov–Hardin–Saff,
pp. 176–177); the branch `√(z − 1) √(z + 1)` of `√(z² − 1)` is the one asymptotic to `z` at
infinity, so that `|z + √(z − 1) √(z + 1)| ≥ 1`. The characterization of 1.3 with `M = log 2`
finishes.

*Needs:* 1.3; Mathlib `Polynomial.Chebyshev.measureT`,
`Polynomial.Chebyshev.integral_measureT_eq_integral_cos`,
`circleAverage_log_norm_sub_const_eq_posLog`, `circleMap`; ZerosOfOrthogonalPolynomials §4.1
(the total mass of Chebyshev's measure is `π`).

### Checks

- `logKernel 0 0 = ⊤`.
- `logKernel 0 1 = 0`.
- `logKernel 0 (1/2) = log 2`.
- A Dirac mass has energy `⊤`: the diagonal has full `δ ⊗ δ` measure.
- Where the kernel is integrable, `logPotential μ z` is the negative of the potential of
  RandomMatrices §10.2: for `μ = δ₀` and `z = 2`, `logPotential δ₀ 2 = −log 2`, while §10.2's
  check gives `U_{δ₀}(2) = log 2`.
- The arcsine potential at `z = 0` is `log 2 = 0.693147…`; at `z = 0.3` and `z = −0.9` it is the
  same (quadrature at 50 digits agrees to 30).
- The arcsine potential at `z = 2` is `log 2 − log(2 + √3) = −0.623810…`.
- The arcsine potential at `z = i` is `log 2 − log(1 + √2) = −0.188226…`.
- Branch control: at `z = −i` the principal `√(z² − 1)` gives `|z + √(z² − 1)| = √2 − 1 < 1`, the
  wrong branch; the product `√(z − 1) √(z + 1)` gives `√2 + 1`.
- Negative control for 1.4: the uniform law `dx/2` on `[−1, 1]` has energy
  `3/2 − log 2 = 0.806852… > log 2`, so it is not the equilibrium measure.
- Negative control for 1.4: the potential of the uniform law is not constant on `[−1, 1]`: it is
  `1` at `0` and `0.505368…` at `0.9`.
- `circleMeasure c 2` has potential `−log 2 = −0.693147…` at `z = c`.
- `circleMeasure 0 2` has potential `−log 2` at `z = 1`, inside the disc.
- `circleMeasure 0 2` has potential `−log 6 = −1.791759…` at `z = 6`.
- `circleMeasure c 2` has energy `−log 2`, the minimal energy of a circle of transfinite diameter
  `2`; a capacity defined as `exp(I)` rather than `exp(−I)` would give `1/2`.
- Affine covariance: the image of the arcsine law under `z ↦ 2z + 5` has energy
  `log 2 − log 2 = 0`, which is `−log d([3, 7])` with `d([3, 7]) = 4/4 = 1`.
- The Fekete diameters of `[−1, 1]` (Fekete points `±1` and the zeros of `P′_{n−1}`) are
  `δ₂ = 2` and `δ₃ = 2^{1/3}`.
- The Fekete diameters of `[−1, 1]` decrease to `1/2`: `δ₅ = 0.904486…`, `δ₂₀ = 0.608310…`,
  `δ₄₀ = 0.559785…`.

## Layer 2: The Green function and the Bernstein–Walsh inequality on `[−1, 1]`

### 2.1 The Green function with pole at infinity

The definition `greenFunction ω z = I(ω) − U^ω(z)` is that of the conventions; for an
equilibrium measure of `K` with `0 < d(K)` it is `−log d(K) − U^ω(z)`, Stahl–Totik's (A.10),
p. 228.

- **Harmonicity** (`harmonicOnNhd_greenFunction`): for compact `K` with `0 < d(K)` and `ω` its
  equilibrium measure, `z ↦ (greenFunction ω z).toReal` is harmonic on `Kᶜ` (Stahl–Totik,
  Appendix A.V, property (α) and (A.10), pp. 227–228).
- **Behaviour at infinity** (`tendsto_greenFunction_sub_log`): under the same hypotheses,
  `g(z) − log |z| → −log d(K)` as `z → ∞` (Stahl–Totik, Appendix A.V, p. 227).
- Target in prose: for `0 < d(K)` the Green function is finite and nonnegative everywhere, and it
  vanishes quasi-everywhere on `K`. Finiteness: `U^ω ≤ I(ω)` (1.3) and `U^ω` is bounded below on
  bounded sets; nonnegativity is the upper bound of 1.3 and vanishing is its equality
  quasi-everywhere.
- Target in prose: for `K = [−1, 1]`, `g(z) = log |z + √(z − 1) √(z + 1)|`, from 1.2 and the
  potential of the arcsine law in 1.4.

The two headlines are the one-step specializations, to the equilibrium measure, of the prose
target of 1.1 on general potentials; they carry Lean names because they are the form in which
the Green function is consumed, with the constant `−log d(K)` from 1.2.

*Proof route.* Off the support of `ω` the potential is harmonic (prose target of 1.1), and
`U^ω(z) + log |z| → 0` at infinity since `ω` is a probability measure (Conway, Chapter 19,
Theorem 5.3, p. 230); both headlines follow because `I(ω) = −log d(K)` is a finite constant
(1.2).

*Needs:* 1.1, 1.2, 1.3; Mathlib `InnerProductSpace.HarmonicOnNhd`, `Bornology.cobounded`.

### 2.2 The Bernstein–Walsh inequality on `[−1, 1]`

Bernstein's lemma on the Bernstein ellipses `E_ρ = {z : |z − 1| + |z + 1| < ρ + ρ⁻¹}`, `ρ > 1`
(a complex polynomial of degree at most `d` bounded by `M` on `[−1, 1]` is bounded by `ρ^d M` on
`E_ρ`), is owned by the roadmap ChebyshevSeriesAndRationalApproximation, §5.1, and consumed
here. This subsection owns only its pointwise form, which 3.3 consumes.

- **Bernstein–Walsh on the segment** (`norm_eval_le_mul_norm_joukowski_pow`): for every
  `p ∈ ℂ[X]` and `z ∈ ℂ`, `|p(z)| ≤ ‖p‖_{[−1,1]} |z + √(z − 1) √(z + 1)|^{deg p}`, where
  `‖p‖_{[−1,1]}` is the supremum of `|p|` on `[−1, 1]`. With 2.1 this is
  `|p(z)| ≤ ‖p‖_{[−1,1]} e^{deg(p) g(z)}`, the inequality that Borodachov–Hardin–Saff use as
  (4.6.4) in the proof of Theorem 4.6.2, p. 179.

*Proof route.* Put `w = z + √(z − 1) √(z + 1)`; then `|w| ≥ 1` and `(w + w⁻¹)/2 = z` (1.4), so
`|z − 1| + |z + 1| = |w| + |w|⁻¹`, and since `t ↦ t + t⁻¹` increases on `[1, ∞)`, `z ∈ E_ρ`
exactly when `|w| < ρ`. If `|w| = 1` then `z ∈ [−1, 1]` and the bound is trivial. Otherwise
`z ∈ E_ρ` for every `ρ > |w|`, Bernstein's lemma (ChebyshevSeriesAndRationalApproximation §5.1)
with `d = deg p` and `M = ‖p‖_{[−1,1]}` gives `|p(z)| ≤ ρ^{deg p} ‖p‖_{[−1,1]}`, and `ρ ↓ |w|`
finishes.

The Bernstein–Walsh inequality `|p(z)| ≤ ‖p‖_K e^{deg(p) g_K(z)}` for general compact `K` is in
*Beyond this roadmap*: its proof needs the extended maximum principle for subharmonic functions or
the domination principle for potentials, neither of which a supplier owns.

*Needs:* 1.4 (the branch `√(z − 1) √(z + 1)` and `|w| ≥ 1`); ChebyshevSeriesAndRationalApproximation
§5.1 (Bernstein's lemma on `E_ρ`).

### Checks

- For `K = [−1, 1]` at the real point `z = 10`, `g(z) − log |z| = log(1 + √(99/100))` is
  `0.690638…`.
- For `K = [−1, 1]` at `z = 1000`, `g(z) − log |z|` is `0.6931469306…`, approaching
  `log 2 = −log d([−1, 1]) = 0.6931471806…` from below.
- For `K = [−1, 1]` at `z = 10i`, `g(z) − log |z| = log(1 + √(101/100))` is `0.695638…`, above
  `log 2`: the limit is approached from both sides.
- For `K` the closed disc of radius `r` about `c`, `g(z) = log⁺ (|z − c|/r)`, by 1.4.
- Bernstein–Walsh for `T₅` at `z = 2`: `T₅(2) = 362 ≤ (2 + √3)⁵ = 723.998…`.
- Bernstein–Walsh for `T₅` at `z = i`: `|T₅(i)| = 41 ≤ (1 + √2)⁵ = 82.012…`.
- In the proof route, `|z − 1| + |z + 1| = |w| + |w|⁻¹`: at `z = 2`, both sides are `4`, with
  `|w| = 2 + √3`; at `z = i`, both are `2√2 = 2.828427…`, with `|w| = 1 + √2`.
- Negative control: with `log |z|` in place of `g`, the bound at `z = 2` would be
  `2⁵ = 32 < T₅(2) = 362`, so it fails.

## Layer 3: `n`th-root asymptotics of orthogonal polynomials

### 3.1 The minimal-carrier capacity and the general bounds

`minimalCarrierCapacity μ : ℝ≥0∞` is `c_μ`: the infimum, over Borel carriers `C ⊆ supp μ`
(`μ Cᶜ = 0`), of the inner capacity of `C`, the supremum of `d(L)` over compact `L ⊆ C`. This
is the inner-capacity form of Stahl–Totik's Definition 1.1.1, p. 2, which uses the outer
capacity of the carriers (p. 1); the two agree by capacitability (Stahl–Totik, Appendix,
p. 221), which this roadmap does not use: every statement here needs only the inner form.
Restricting carriers to subsets of the support changes no infimum, since `C ∩ supp μ` is again
a carrier.

- **Bounds** (`minimalCarrierCapacity_le_liminf_and_limsup_le`): for `IsOrthogonalityMeasure μ`
  with compact support, `c_μ ≤ liminf ‖Pₙ‖^{1/n}` and `limsup ‖Pₙ‖^{1/n} ≤ d(S)`, equivalently
  `1/d(S) ≤ liminf γₙ^{1/n} ≤ limsup γₙ^{1/n} ≤ 1/c_μ` for the leading coefficients `γₙ` of
  `pₙ` (Stahl–Totik, Corollary 1.1.7, p. 5; the `c_μ` half is the case `z → ∞` of (1.6) in
  Theorem 1.1.4, p. 4, which follows from Theorem 1.1.8, p. 5, proved on p. 13).

*Proof route.* The upper bound: `Pₙ` minimizes the `L²(μ)` norm among monic polynomials of degree
`n` (SpecialFunctionsOrthogonalPolynomialsGeneral §2.5), so `‖Pₙ‖ ≤ μ(ℝ)^{1/2} tₙ(S_ℂ)` for the
monic Chebyshev norm `tₙ` of ClassicalArithmeticCompletion §6.19, and `tₙ^{1/n} → d(S_ℂ)` by its
§6.40. The lower bound: Stahl–Totik's proof of Theorem 1.1.8 uses the lower envelope theorem,
which this roadmap does not own; the following route uses only 1.2. Suppose that
`‖Pₙ‖^{1/n} → s` along an infinite set `N` of indices and `s < r < c_μ`. The sets
`Fₘ = {x ∈ S : |Pₙ(x)| ≤ rⁿ for all n ∈ N with n ≥ m}` are compact and increase with `m`, and
Chebyshev's inequality gives `μ(S ∖ Fₘ) ≤ ∑_{n ∈ N, n ≥ m} ‖Pₙ‖²/r^{2n} → 0`, so `C = ⋃ₘ Fₘ` is
a Borel carrier and its inner capacity is at least `c_μ > r`: some compact `L ⊆ C` has
`d(L) > r`, hence `0 < d(L)`. On the other hand `tₙ(Fₘ) ≤ rⁿ` for `n ∈ N`, `n ≥ m`, so
`d(L ∩ Fₘ) ≤ d(Fₘ) ≤ r` by ClassicalArithmeticCompletion §6.40. Let `ω_L` be the equilibrium
measure of `L`; `ω_L(L ∩ Fₘ) → 1`, and since the kernel is bounded below on `L × L` and
`I(ω_L)` is finite, the energies of the normalized restrictions of `ω_L` to `L ∩ Fₘ` tend to
`I(ω_L)` by monotone convergence. By 1.2, `−log d(L ∩ Fₘ)` is at most those energies, so
`liminf d(L ∩ Fₘ) ≥ d(L) > r`, a contradiction.

*Needs:* 1.2; SpecialFunctionsOrthogonalPolynomialsGeneral §2.5 (the extremal property of
`monic μ n`); ClassicalArithmeticCompletion §§6.19, 6.40 (monic Chebyshev norms, `tₙ^{1/n}` and
`δₙ` tend to `d`, monotonicity of `d`).

### 3.2 Regularity and the Erdős–Turán criterion

`HasRegularNthRootAsymptotics μ` is `‖Pₙ‖^{1/n} → d(S_ℂ)`; we then call `μ` regular. It is
Stahl–Totik's `μ ∈ Reg` (Definition 3.1.2, p. 61, condition (i) of Theorem 3.1.1,
`γₙ^{1/n} → 1/cap(S)`, read through `‖Pₙ‖ = 1/γₙ`; the case `d(S) = 0` is included).

- **Erdős–Turán** (`hasRegularNthRootAsymptotics_of_ae_rnDeriv_pos`): for
  `IsOrthogonalityMeasure μ` with compact support and `ω` an equilibrium measure of `S_ℂ`, if the
  density of `μ` (carried to `ℂ`) with respect to `ω` is positive `ω`-almost everywhere, then `μ` is
  regular (Stahl–Totik, Theorem 4.1.1, p. 101, proof pp. 102–103). No hypothesis on `d(S)` is
  needed: when `d(S) = 0` every such `μ` is regular by 3.1.
- Target in prose: the Ullman criterion: `c_μ = d(S)` implies regularity (Stahl–Totik,
  Theorem 4.1.4, p. 102); it is the two bounds of 3.1.
- Target in prose: the original Erdős–Turán theorem: if `supp μ = [−1, 1]` and the density of
  `μ` with respect to Lebesgue measure is positive almost everywhere on `[−1, 1]`, then `μ` is
  regular (Stahl–Totik, Corollary 4.1.3, p. 102); the arcsine law of 1.4 and Lebesgue measure on
  `[−1, 1]` are mutually absolutely continuous. In particular every Jacobi measure with
  `α, β > −1` ([LaguerreJacobi][LJ] §4.1) is regular.

*Proof route* (Stahl–Totik, pp. 102–103). Assume `0 < d(S)` and let `C` be a Borel carrier of
`μ`. Since `μ(Cᶜ) = 0` and the density of `μ` with respect to `ω` is positive `ω`-almost
everywhere, `ω(Cᶜ) = 0`, so by inner regularity there are compact `Kₙ ⊆ C` with `ω(Kₙ) → 1`.
The energies of the normalized restrictions `ω|_{Kₙ}/ω(Kₙ)` tend to `I(ω)`, so
`liminf d(Kₙ) ≥ d(S)` by 1.2; hence `c_μ ≥ d(S)`, and the Ullman criterion applies.

*Needs:* 1.2, 3.1; Mathlib `MeasureTheory.Measure.rnDeriv`.

### 3.3 Polynomials of asymptotically minimal norm on `[−1, 1]`

- **Zero distribution** (`tendsto_integral_rootMeasure_of_limsup_le`): let `pₙ` be real monic
  polynomials of degree `n` with `n` real zeros in `[−1, 1]` (with multiplicity) and
  `limsup (sup_{[−1,1]} |pₙ|)^{1/n} ≤ 1/2`. Then
  `∫ f d(rootMeasure pₙ) → π⁻¹ ∫ f d(measureT)` for every continuous `f`
  (Borodachov–Hardin–Saff, Theorem 4.6.2, p. 178, proved on pp. 178–179 under exactly this
  assumption that all zeros lie in `[−1, 1]`).

*Proof route.* Let `ω` be the arcsine law, `Ω = ℂ ∖ [−1, 1]` and `λ` a weak cluster point of the
root-counting measures `νₙ`, along a subsequence; `λ` is a probability measure on `[−1, 1]`. For
`z ∈ Ω`, `U^{νₙ}(z) = −n⁻¹ log |pₙ(z)|`, and 2.2 with 2.1 gives
`U^{νₙ}(z) ≥ −n⁻¹ log ‖pₙ‖_{[−1,1]} − g(z)`; the kernel `w ↦ log (1/|z − w|)` is continuous on
`[−1, 1]`, so `U^{νₙ}(z) → U^λ(z)`, and the norm bound gives `U^λ ≥ log 2 − g = U^ω` on `Ω`
(this is (4.6.4) and its limit in Borodachov–Hardin–Saff, p. 179). The function
`h = U^λ − U^ω ≥ 0` is harmonic on `Ω` (1.1). For `R > 1` the circle averages of `U^λ` and of
`U^ω` over `|z| = R` both equal `−log R` (Mathlib's `circleAverage_log_norm_sub_const_eq_posLog`
and Fubini), so the continuous function `h ≥ 0` has average `0` on that circle and vanishes on
it. Hence `h = 0` on `|z| > 1`, and since `h` is real analytic on the connected open set `Ω`, the
identity theorem gives `U^λ = U^ω` on `Ω`; this replaces the minimum principle at infinity of
Borodachov–Hardin–Saff, p. 179. The rest is theirs: by lower semicontinuity (1.1),
`U^λ(x) ≤ liminf_{z → x, z ∈ Ω} U^ω(z) = log 2` for `x ∈ [−1, 1]`, so `I(λ) ≤ log 2`, `λ` is an
equilibrium measure of `[−1, 1]` (1.4), and `λ = ω` by uniqueness (1.2).

*Needs:* 1.1, 1.2, 1.4, 2.1, 2.2; ZerosOfOrthogonalPolynomials §§1.2, 4.1; Mathlib
`circleAverage_log_norm_sub_const_eq_posLog`, `HarmonicAt.analyticAt`,
`AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`.

### Checks

- Legendre (`μ = dx` on `[−1, 1]`): `‖Pₙ‖² = (2/(2n + 1)) (2ⁿ n!²/(2n)!)²`, so `‖P₂‖² = 8/45` for
  `P₂ = x² − 1/3`.
- Legendre: `‖Pₙ‖^{1/n}` is `0.528823…` at `n = 10`.
- Legendre: `‖Pₙ‖^{1/n}` is `0.502864…` at `n = 100` and `0.500286…` at `n = 1000`, tending to
  `d([−1, 1]) = 1/2`, as 3.2 predicts for Lebesgue measure.
- `c_μ = 1/2` for the arcsine law on `[−1, 1]`: the route of 3.2 gives `c_μ ≥ d([−1, 1])` and
  `c_μ ≤ d(S)` holds for every measure.
- `c_μ = 1` for Lebesgue measure on `[−1, 3]`, by the same argument and `d([−1, 3]) = 4/4 = 1`.
- Negative control for `minimalCarrierCapacity`: atoms of mass proportional to `e^{−k²}` at an
  enumeration of the rationals of `[−1, 1]` have the countable carrier `ℚ ∩ [−1, 1]`, whose
  compact subsets are countable and have `d = 0`, so `c_μ = 0`; a supremum over carriers, or the
  capacity of the support, would give `1/2`.
- Negative control for 3.2: for the same atomic measure, `supp μ = [−1, 1]` and `d(S) = 1/2`, but
  `‖Pₙ‖² ≤ 4ⁿ ∑_{k>n} e^{−k²}` (take the monic polynomial vanishing at the `n` heaviest atoms).
- That bound gives `‖Pₙ‖^{1/n} ≤ 0.0547` at `n = 5`.
- That bound gives `‖Pₙ‖^{1/n} ≤ 1.5 · 10⁻⁹` at `n = 40`, so the measure is not regular; its
  density with respect to the arcsine law is `0`, and Erdős–Turán does not apply.
- 3.3 at `pₙ = 2^{1−n} Tₙ`: the sup norm is `2^{1−n}`, whose `n`th root is `0.535887…` at
  `n = 10` and tends to `1/2`; this recovers ZerosOfOrthogonalPolynomials §4.2.
- Negative control for 3.3: `pₙ = xⁿ` has all zeros in `[−1, 1]` and sup norm `1`, so the
  `limsup` is `1 > 1/2`.
- For `pₙ = xⁿ` the root-counting measure is `δ₀`, with `∫ x² = 0`, not the arcsine value `1/2`.

## Layer 4: Classical asymptotics of Jacobi and Laguerre polynomials

### 4.1 The generating function

- **Generating function** (`hasSum_jacobi_generatingFunction`): for complex `α, β, x` there is
  `ε > 0` such that for `|t| < ε`,
  `∑ Pₙ^{(α,β)}(x) tⁿ = 2^{α+β} R⁻¹ (1 − t + R)^{−α} (1 + t + R)^{−β}`,
  `R = (1 − 2xt + t²)^{1/2}` (Ismail, (4.3.11), p. 90).

*Proof route.* Both sides are holomorphic in `t` near `0` (`R` is near `1`), and the identity is
polynomial in `α, β` coefficientwise; Ismail refers to Pólya–Szegő's proof by Lagrange inversion
and to Rainville's through Appell's `F₄`. A self-contained route: the coefficients of the right
side satisfy the three-term recurrence of [LaguerreJacobi][LJ] §3.3, checked by differentiating
the closed form, with the same first two coefficients.

*Needs:* LaguerreJacobi §§3.2–3.3 (the definition and the three-term recurrence); Mathlib's
power series of analytic functions and principal complex powers.

### 4.2 Darboux's formulas

- **Inside the interval** (`tendsto_jacobi_cos_darboux`): for real `α, β` and `0 < θ < π`,
  `√n Pₙ^{(α,β)}(cos θ) − k(θ) cos(Nθ + γ) → 0` with `N = n + (α + β + 1)/2`,
  `γ = −(α + 1/2)π/2` and `k(θ) = π^{−1/2} sin(θ/2)^{−α−1/2} cos(θ/2)^{−β−1/2}` (Ismail,
  Theorem 4.3.1, p. 90, which states the error `O(n^{−3/2})` uniformly on `[ε, π − ε]`; the
  target is the pointwise `o(n^{−1/2})` form).
- **Off the interval** (`tendsto_jacobi_div_darboux`): for real `α, β` and `x ∉ (−∞, 1]`,
  `Pₙ^{(α,β)}(x)` divided by
  `(x − 1)^{−α/2} (x + 1)^{−β/2} ((x + 1)^{1/2} + (x − 1)^{1/2})^{α+β} (x² − 1)^{−1/4} w^{n+1/2}`
  `/ √(2πn)` tends to `1`, where `w = x + (x − 1)^{1/2} (x + 1)^{1/2}` and
  `(x² − 1)^{−1/4} = (x − 1)^{−1/4} (x + 1)^{−1/4}` (Ismail, Theorem 4.8.6, (4.8.10), p. 117;
  the printed factor `(x − 1)^{α/2}` is a misprint for `(x − 1)^{−α/2}`).
- Target in prose: for `x < −1` the same asymptotics follow from
  `Pₙ^{(α,β)}(−x) = (−1)ⁿ Pₙ^{(β,α)}(x)` ([LaguerreJacobi][LJ] §3.3, the reflection formula).

*Proof route* (Ismail, proof of Theorem 4.3.1, pp. 90–91). Apply Darboux's method,
[AsymptoticExpansions][AE] §13.6, to the generating function of 4.1, continued analytically to
the disc `|t| < ρ` bounded by its singularities of least modulus, which are branch points of
`R`. Inside the interval `ρ = 1` and the singularities are `e^{±iθ}`; the comparison function is
the sum of the two terms
`2^{α+β} (1 − e^{±iθ})^{−α} (1 + e^{±iθ})^{−β} ((1 − e^{±2iθ}) (1 − t e^{∓iθ}))^{−1/2}`,
`f − g` and its derivative satisfy the hypotheses of 2.10.31–2.10.32 there with `m = 1`, which
gives `f_n = g_n + o(n^{−1})`; the coefficients `(1/2)ₙ/n! = (πn)^{−1/2}(1 + O(n^{−1}))` of
`(1 − s)^{−1/2}` produce the main term. Off the interval the only singularity of least modulus
is `t₀ = x − √(x − 1) √(x + 1) = 1/w`, with `|w| > 1`, and the same comparison gives the
formula. For the misprint, the factor `(x − 1)^{α/2}` fails numerically at `α = 1/2`,
`β = −3/10`, `x = 3` (ratio `0.7071 = 2^{−1/2} = 2^{−α}`) while `(x − 1)^{−α/2}` gives ratio
`0.99998` at `n = 10⁴`.

*Needs:* 4.1; AsymptoticExpansions §13.6 (Darboux's method, 2.10.29–2.10.32, through Tau Ceti's
circle Laurent coefficients); Mathlib `Complex.slitPlane`.

### 4.3 The Mehler–Heine limits

- **Jacobi** (`tendstoLocallyUniformly_jacobi_mehlerHeine`): for real `α, β`,
  `n^{−α} Pₙ^{(α,β)}(cos(z/n)) → ₀F̃₁(; α + 1; −z²/4) = (z/2)^{−α} J_α(z)` locally uniformly on
  `ℂ` (Ismail, Theorem 4.8.3, (4.8.7), pp. 116–117; Andrews–Askey–Roy, Theorem 4.11.6, p. 220,
  for real `α, β`, pointwise, with a dominated-convergence proof). The case of complex `α, β` is
  in *Beyond this roadmap*.
- **Laguerre** (`tendstoLocallyUniformly_laguerre_mehlerHeine`): for real `α`,
  `n^{−α} Lₙ^{(α)}(z/n) → ₀F̃₁(; α + 1; −z) = z^{−α/2} J_α(2√z)` locally uniformly on `ℂ`
  (Ismail, Theorem 4.8.5, (4.8.9), p. 117, where `J_ν(2√2)` is a misprint for `J_α(2√z)`).

*Proof route.* Jacobi (Ismail, p. 117): by the explicit sum of LaguerreJacobi §3.2 in powers of
`(x − 1)/2 = −sin²(z/2n)`, the left side is
`∑_{k ≤ n} n^{−α} (α + β + n + 1)_k Γ(α + n + 1)/(k! Γ(α + k + 1) Γ(n − k + 1)) (−sin²(z/2n))^k`,
whose `k`th term tends to `(−z²/4)^k/(k! Γ(α + k + 1))`; a bound `C(R)^k/k!` uniform in `n` on
`|z| ≤ R` gives locally uniform convergence by dominated convergence for series. Laguerre: the
same argument on the explicit sum of LaguerreJacobi §1.1,
`n^{−α} (α + k + 1)_{n−k}/((n − k)! k!) (−z/n)^k → (−z)^k/(k! Γ(α + k + 1))`. In Mathlib's
normalization `₀F̃₁(; b; w) = ∑ wᵏ/(k! Γ(b + k))` with `1/Γ` at the poles equal to `0`, the
right sides are the regularized functions for every real `α`, and equal `(z/2)^{−α} J_α(z)` and
`z^{−α/2} J_α(2√z)` by `Complex.besselJ_def` where those are defined.

*Needs:* LaguerreJacobi §§1.1, 3.2; Mathlib `Complex.regularizedHGFun`, `Complex.besselJ_def`,
`tendsto_tsum_of_dominated_convergence`, `TendstoLocallyUniformly`.

### 4.4 The largest zeros

- **Largest zeros** (`tendsto_mul_arccos_jacobi_root`): for `α, β > −1` and `k ≥ 1`, with
  `x_{n,k} = cos θ_{n,k}` the `k`th largest zero of `Pₙ^{(α,β)}` (index `n − k` of the
  increasingly sorted roots), `n θ_{n,k} → j_{α,k}` (Ismail, Theorem 4.8.4, (4.8.8), p. 117;
  Andrews–Askey–Roy, Theorem 4.14.1, p. 226, stated as a consequence of their Theorem 4.11.6).

*Proof route.* Both sources state this as a consequence of 4.3 without details; the route is
this. For `α, β > −1` the `n` zeros of `Pₙ^{(α,β)}` are real, simple and in `(−1, 1)`
(ZerosOfOrthogonalPolynomials §1.3, which identifies `jacobi α β n` with a multiple of the monic
orthogonal polynomial of the Jacobi measure and gives its `n` simple zeros). Put
`Fₙ(z) = n^{−α} Pₙ^{(α,β)}(cos(z/n))` and `F(z) = ₀F̃₁(; α + 1; −z²/4)`, real on `ℝ`;
`F(0) = 1/Γ(α + 1) ≠ 0`, and the positive zeros of `F` are the `j_{α,m}`, simple
(SpecialFunctionsBessel §10.1). By 4.3 and Weierstrass,
`Fₙ → F` and `Fₙ′ → F′` uniformly on `[0, j_{α,k} + 1]`; near each `j_{α,m}`, `m ≤ k`, `Fₙ`
changes sign and is strictly monotone for large `n`, so it has exactly one zero there, and it has
none on the rest of the interval. Zeros of `Fₙ` in `(0, nπ)` are exactly `n θ_{n,·}`.

*Needs:* 4.3; SpecialFunctionsBessel §10.1 (`Real.besselJZero`, the simplicity and ordering of
the positive zeros of `J_α`); ZerosOfOrthogonalPolynomials §1.3; Mathlib
`TendstoLocallyUniformlyOn.deriv`, `intermediate_value_Icc`.

### Checks

- 4.1 at `α = 1/2`, `β = −3/10`, `x = 0.3`, `t = 0.2`: both sides `1.13748182145209604110…`; at
  `α = −1`, `β = 0`, `x = 0.3`, `t = 0.2`: both sides `0.91702882811414952535…`.
- 4.2 inside, `α = β = 0`, `θ = 1`: the difference is `0.0189…` at `n = 10`, `−0.00199…` at
  `n = 100`, `−0.000124…` at `n = 1000` and `2.2 · 10⁻⁵` at `n = 10⁴`.
- 4.2 off the interval: the ratio is `0.999921…` at `α = 1`, `β = 0`, `x = 2`, `n = 10⁴`, and
  `0.99972 + 0.00005i` at `α = 2`, `β = 1`, `x = i`, `n = 10⁴`.
- Branch control for 4.2: at `x = −i` the principal `√(x² − 1)` gives `|w| = √2 − 1 < 1`; the
  form `(x − 1)^{1/2} (x + 1)^{1/2}` gives `|w| = √2 + 1` and the ratio `0.99972 − 0.00005i`.
- 4.3 Jacobi at `α = 1/2`, `β = −3/10`, `z = 2 + i`: the limit is `0.522932… − 0.537386…i`,
  which equals `(z/2)^{−1/2} J_{1/2}(z)`; the value at `n = 10⁴` is `0.522877… − 0.537447…i`.
- 4.3 at the negative integer `α = −1`, `β = 1/2`, `z = 1 − i`: the limit
  `₀F̃₁(; 0; −z²/4) = −0.124566… + 0.489594…i` is approached (`−0.124690… + 0.489829…i` at
  `n = 1000`), with no case split; `(z/2)^{1} J_{−1}(z)` has the same value.
- 4.3 Laguerre at `α = 0`, `z = 3`: the limit `J₀(2√3) = −0.374926…`; the value at `n = 800` is
  `−0.375795…`.
- 4.4 at `α = β = 0`: `n θ_{n,1}` is `2.2894…`, `2.3929…`, `2.40362…` at `n = 10, 100, 1000`,
  tending to `j_{0,1} = 2.404826…`; at `α = 1/2` the limit is `j_{1/2,1} = π`.
- 4.4 indexing at `n = 2`, `α = β = 0`: the roots of `(3x² − 1)/2` sorted increasingly are
  `∓1/√3`, the largest has index `n − 1 = 1`, and `2 arccos(1/√3) = 1.910633…`.

## Downstream consumers

- [DiophantineApproximationAndTranscendencePartII][DAT2] names an energy and equilibrium
  extension of ClassicalArithmeticCompletion §§6.18 and 6.40: energy with diagonal value `+∞`,
  weak lower semicontinuity and a minimizer, `exp(−inf I) = d(K)`, uniqueness for positive
  capacity, and the equilibrium measures of circles and discs compatibly with affine maps.
  Layer 1 states these (1.1, 1.2, 1.4).
- [SpecialFunctionsBessel][BES] places the Mehler–Heine limits with the orthogonal-polynomial
  roadmaps; they are 4.3 here.
- [SpecialFunctionsMotionGroupsBessel][MGB] §7.1 proves the Mehler–Heine limit for Jacobi
  polynomials of fixed integer parameters as a route step, and leaves the general formula to the
  orthogonal-polynomial roadmaps; 4.3 here gives it for all real parameters.
- [ZerosOfOrthogonalPolynomials][ZOP] lists the potential theory of the interval, Fekete points,
  the Blatt–Saff–Simkani theorem and Erdős–Turán-type theorems outside its scope; they are 1.4,
  1.2, 3.3 and 3.2 here.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- **Strong and ratio asymptotics** on the unit circle and the interval: Rakhmanov's theorem
  (`w > 0` almost everywhere on `[−1, 1]` implies ratio asymptotics) and Denisov's extension,
  the Killip–Simon sum rules characterizing Hilbert–Schmidt perturbations of the free Jacobi
  matrix, and Szegő asymptotics outside the support under the Szegő condition (Borwein–Erdélyi,
  §2.3, E.16d, p. 78; Khrushchev, *Orthogonal Polynomials and Continued Fractions*, for the
  circle). They need orthogonal polynomials on the unit circle, Verblunsky coefficients
  and the Szegő function, which belong to a roadmap on orthogonal polynomials on the circle.
- **Blumenthal's theorem and essential spectra**: for recurrence coefficients converging to
  `a > 0` and `b`, the derived set of the support is `[b − 2a, b + 2a]` (Borwein–Erdélyi, §2.3,
  E.16c, p. 78), through Weyl's theorem on compact perturbations of Jacobi operators on `ℓ²`.
  The Jacobi operator belongs to JacobiOperatorsAndIndeterminateMomentProblems.
- **Christoffel functions in the bulk** (Máté–Nevai–Totik: `n λₙ(x) → π w(x) √(1 − x²)` almost
  everywhere for regular measures with `log w ∈ L¹`), which consumes the Christoffel function of
  SpecialFunctionsOrthogonalPolynomialsGeneral §4.3.
- **Exponential weights**: the Mhaskar–Rakhmanov–Saff numbers, Freud's conjecture on the
  recurrence coefficients of `exp(−|x|^α)` (Ismail, (3.2.21), pp. 57–58) and the potential theory
  with external fields on unbounded sets, which extends RandomMatrices §§9.2–9.4.
- **Bochner's classification** of second-order differential operators with polynomial
  eigenfunctions of every degree (Ismail, Lemma 20.1.1 and Theorem 20.1.2, pp. 509–510), which
  belongs with the classical families; over `ℝ` the printed list of normal forms needs the
  first-order case `f = 0` and the sign of the coefficient of `y′` in the Hermite case.
- **Exterior `n`th-root asymptotics and the zeros of regular measures**: for a measure `μ` on `ℝ`
  with compact support `S`, `0 < d(S)` and equilibrium measure `ω`, the lower bound
  `liminf |pₙ(zₙ)|^{1/n} ≥ e^{g(z)}` off the convex hull of `S` (Stahl–Totik, Theorem 1.1.4,
  (1.7), p. 4), the equivalence of regularity with `|pₙ|^{1/n} → e^{g}` locally uniformly off the
  convex hull (Theorem 3.1.1, pp. 60–61), the convergence of the zero distributions of regular
  measures to `ω` and its converse under `c_μ > 0` (Theorem 3.1.4, p. 62). Stahl–Totik's proofs
  (pp. 17–20, 63–65 and 42–46) use the lower envelope theorem, Kellogg's lemma on irregular
  boundary points and the Green functions of Borel carriers. A roadmap for them owns these tools
  first, or works with the uniqueness of potentials of RandomMatrices §10.2 for real supports.
- **The lower envelope theorem** (Stahl–Totik, Appendix, p. 223, which states it without proof
  and refers to Landkof) and the theory of quasi-everywhere statements for arbitrary sets.
- **The Bernstein–Walsh inequality for general compact sets**, `|p(z)| ≤ ‖p‖_K e^{deg(p) g_K(z)}`,
  and the extended maximum principle for subharmonic functions behind it (Conway, Chapter 21,
  8.2, the maximum principle, p. 339). It needs upper-semicontinuous subharmonic functions,
  which Mathlib does not define at the pinned revision, or the domination principle for potentials;
  2.2 here is the case `K = [−1, 1]`.
- **The Mehler–Heine limit for complex parameters** `α, β`, for which the dominated-convergence
  route of 4.3 is unchanged but the branch of `n^{−α}` and the bound on the terms need checking.
- **The characterizations of regularity through general polynomials** (Stahl–Totik, §§3.2–3.4:
  `L²` and `Lᵖ` Bernstein–Walsh inequalities, Dirichlet-regular supports), regularity criteria for
  arcs and curves (Corollary 4.1.2), measures with non-real support, the uniform forms of
  Darboux's and Hilb's asymptotics (Ismail, Theorem 4.8.7), and the Blatt–Saff–Simkani theorem
  for polynomials whose zeros are not confined to `[−1, 1]`.

## Scope and ownership

The roadmap is complete when every target above is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the logarithmic kernel, potential and energy of measures on `ℂ`, the principle of descent,
  affine covariance, lower semicontinuity, harmonicity off the support, the behaviour at
  infinity and the maximum principle for potentials (1.1);
- equilibrium measures of compact sets: existence, the minimal energy `−log d(K)`, uniqueness,
  Fekete points, Frostman's theorem and the characterization, and the segment, circle and disc
  (1.2–1.4);
- the Green function with pole at infinity built from the equilibrium measure and the
  Bernstein–Walsh inequality on `[−1, 1]` (Layer 2);
- the minimal-carrier capacity, regularity of measures on `ℝ` with compact support, the bounds of
  3.1, the Ullman and Erdős–Turán criteria, and the zeros of polynomials of asymptotically minimal
  norm on `[−1, 1]` (Layer 3);
- the Jacobi generating function, Darboux's formulas, the Mehler–Heine limits for Jacobi and
  Laguerre polynomials and the limits of the largest Jacobi zeros (Layer 4).

**Not owned here.**

- [ClassicalArithmeticCompletion][CAC] owns the finite Fekete diameters, the transfinite diameter,
  its affine law (§6.18) and the monic Chebyshev norms (§6.19), and their common limit and the
  disc and segment values (§6.40); this roadmap defines no capacity of its own.
- The roadmap ChebyshevSeriesAndRationalApproximation owns Bernstein's lemma on the
  Bernstein ellipses (§5.1); 2.2 here is its pointwise form, with the identification of `E_ρ` as
  `{z : |z + √(z − 1) √(z + 1)| < ρ}` as its only addition.
- [DiophantineApproximationAndTranscendencePartII][DAT2] §3.7 states that every probability
  measure on the unit circle has energy at least `0`, with equality exactly for normalized Haar
  measure. That is the case `c = 0`, `r = 1` of 1.4 with the uniqueness and minimal energy of
  1.2; that roadmap owns the statement on the unit circle as a consumer of 1.2 and 1.4.
- [RandomMatrices][RM] owns the logarithmic energy with a confining external field on `ℝ`, its
  minimizer, the variational characterization and the logarithmic capacity of real sets in the
  random-matrix normalization (§§9.2, 9.4). The energy here has no external field and lives on
  compact subsets of `ℂ`; for compact real sets the two capacities agree by 1.2.
- [RandomMatrices][RM] §10.2 owns the logarithmic potential `U_μ(z) = ∫ log |z − w| dμ(w)` where
  it is integrable, its distributional Laplacian and the convergence theorem for potentials. Its
  sign is opposite to that of the sources used here: `logPotential μ z = −U_μ(z)` wherever the
  integral exists (Checks of Layer 1), and `logPotential` extends it to `EReal`, with value `⊤`
  at atoms, so that the energy of 1.1 is defined for every finite measure of bounded support.
  This roadmap does not consume §10.2.
- [ZerosOfOrthogonalPolynomials][ZOP] owns the root-counting measure, the arcsine law on
  `[−1, 1]` as a measure, Weyl's criterion in Chebyshev form, and the arcsine limits of the zeros
  of the Chebyshev and Jacobi polynomials and of convergent recurrences (§§1.2, 4.1–4.5); 3.3
  implies its §4.2 but does not replace it.
- [SpecialFunctionsOrthogonalPolynomialsGeneral][SFOPG] owns the monic and orthonormal
  polynomials of a measure, their extremal property, the Christoffel function and the reality of
  zeros; [LaguerreJacobi][LJ] owns the Jacobi and Laguerre polynomials, their recurrences and
  measures; [SpecialFunctionsBessel][BES] owns the Bessel functions and their real zeros;
  [AsymptoticExpansions][AE] owns Darboux's method.
- Formalized in Tau Ceti, outside the pinned revision, and named here only: the real-valued
  logarithmic potential `∫ log ‖z − w‖ dμ(w)` of a finite measure on `ℂ` (the negative of
  `logPotential` where both are finite), its distributional Laplacian `2πμ`, and the continuity
  theorem that almost-everywhere convergence of potentials implies weak convergence of
  probability measures, which with a constant sequence is the uniqueness of potentials (the
  directory `TauCeti/MeasureTheory/Measure/LogarithmicPotential/`); and the logarithmic
  energy with a continuous confining field on `ℝ` with its minimizer (the Tau Ceti file
  `LogarithmicEnergy.lean` of the beta gases). These are not targets.
- Related libraries: lean-DLMF (`github.com/bjbraams/lean-DLMF`, Apache-2.0) proves, without
  `sorry`, the Jacobi generating function for complex `α, β, x` (4.1), the
  locally uniform Mehler–Heine limit for Jacobi polynomials with real `α, β` in the same
  `₀F̃₁` normalization (4.3), the pointwise Laguerre Mehler–Heine limit for `α > −1`, and the
  limit `n θ_{n,k} → j_{α,k}` of the Jacobi zeros (4.4), in the files `JacobiContinuation.lean`,
  `PolynomialContinuation.lean`, `Limits.lean` and `JacobiBesselZeroLimit.lean` of its
  `DLMF/OrthogonalPolynomials/` directory. These targets can be ports of those proofs to the
  definitions of LaguerreJacobi. Its Darboux file is not a proof.
- Formalized in Mathlib and consumed: Chebyshev's measure `measureT`, the circle averages of
  `log ‖· − a‖`, `Complex.besselJ` and `Complex.regularizedHGFun`, harmonic functions, the weak
  topology on probability measures.

## Exact supplier contracts

### From Mathlib

- `ProbabilityMeasure` and its topology of weak convergence
  (`Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean`). Used in §§1.1–1.2.
- `ENNReal.log`, `EReal.toENNReal` (`Mathlib/Analysis/SpecialFunctions/Log/ENNRealLog.lean`,
  `Mathlib/Data/EReal/Basic.lean`): the `EReal` kernel. Used throughout Layer 1.
- `Polynomial.Chebyshev.measureT`, `integral_measureT_eq_integral_cos`
  (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Chebyshev/Orthogonality.lean`). Used in
  §§1.4, 3.3.
- `circleAverage_log_norm_sub_const_eq_posLog`
  (`Mathlib/Analysis/SpecialFunctions/Integrals/PosLog.lean`) and `circleMap`. Used in §§1.4, 3.3.
- `InnerProductSpace.HarmonicOnNhd` (`Mathlib/Analysis/InnerProductSpace/Harmonic/Basic.lean`),
  `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` and `HarmonicAt.analyticAt`
  (`Mathlib/Analysis/Complex/Harmonic/Analytic.lean`), with
  `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`. Used in §§1.1, 2.1, 3.3.
- `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm` (maximum modulus). Used in §1.1.
- `Complex.besselJ`, `Complex.besselJ_def` (`Mathlib/Analysis/SpecialFunctions/Bessel.lean`) and
  `Complex.regularizedHGFun` (`Mathlib/Analysis/SpecialFunctions/RegularizedHypergeometric.lean`).
  Used in §§4.3–4.4.
- `TendstoLocallyUniformly`, `TendstoLocallyUniformlyOn`, `TendstoLocallyUniformlyOn.deriv`.
  Used in §§4.3–4.4.

### From Tau Ceti

- None. The logarithmic-potential results of Tau Ceti named under *Scope and ownership* are not
  in the pinned revision and are not a contract.

### From other roadmaps

- [ClassicalArithmeticCompletion][CAC] §6.18: `SmallHeight.finiteFeketeDiameter` and
  `SmallHeight.transfiniteDiameter` (verbatim local copies), meaningful for compact sets;
  §6.19: the monic Chebyshev norms `tₙ(K)` and the sup norm `‖p‖_K`; §6.40: for nonempty compact
  `K`, `δₙ(K)` decreases to `d(K)` and `tₙ(K)^{1/n} → d(K)`, `d(closedBall b R) = R`,
  `d([a, b]) = |b − a|/4`, and `d(aK + b) = |a| d(K)` (§6.18). Used in §§1.2, 1.4, 3.1.
- [SpecialFunctionsOrthogonalPolynomialsGeneral][SFOPG] §§2.1–2.3: `IsOrthogonalityMeasure`,
  `pairing`, `monic`, `normSq` (verbatim local copies); §2.5: the extremal property
  of `monic μ n` among monic polynomials of degree `n`. Used in Layer 3.
- [ZerosOfOrthogonalPolynomials][ZOP] §1.2: `Polynomial.rootMeasure` (verbatim local copy), its
  integral as the average over the roots and its probability property when there are real
  roots; §1.3: for `α, β > −1`, the identification of `jacobi α β n` with a multiple of the monic
  orthogonal polynomial of the Jacobi measure, and its `n` simple zeros in `(−1, 1)`; §4.1:
  Chebyshev's measure has total mass `π`. Used in §§1.4, 3.3, 4.4.
- [LaguerreJacobi][LJ] §1.1: `Polynomial.laguerre`; §3.2: `Polynomial.jacobi` (verbatim local
  copies), defined for all parameters; §3.3: the three-term recurrence and the reflection
  formula; §4.1: the Jacobi measure. Used in Layer 4 and §3.2.
- [SpecialFunctionsBessel][BES] Conventions: `Real.besselJ`, `Real.positiveZero`,
  `Real.besselJZero` (verbatim local copies); §10.1: the characterization, simplicity and
  increasing order of the positive zeros of `J_ν` for `ν > −1`. Used in §4.4.
- [AsymptoticExpansions][AE] §13.6: Darboux's method, 2.10.29–2.10.32, for functions
  holomorphic on a punctured disc, through Tau Ceti's circle Laurent coefficients. Used in §4.2.

[CAC]: ../ClassicalArithmeticCompletion/README.md
[SFOPG]: ../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md
[ZOP]: ../ZerosOfOrthogonalPolynomials/README.md
[LJ]: ../LaguerreJacobi/README.md
[AE]: ../AsymptoticExpansions/README.md
[BES]: ../SpecialFunctionsBessel/README.md
[RM]: ../RandomMatrices/README.md
[DAT2]: ../DiophantineApproximationAndTranscendencePartII/README.md
[MGB]: ../SpecialFunctionsMotionGroupsBessel/README.md

## References

- S. V. Borodachov, D. P. Hardin and E. B. Saff, *Discrete Energy on Rectifiable Sets*, Springer
  Monographs in Mathematics, Springer, New York, 2019. Used: §4.1, (4.1.1)–(4.1.4), pp. 128–129,
  Proposition 4.1.1, p. 129, Theorem 4.1.2, p. 130, Lemma 4.1.3, p. 131; §4.2, Lemma 4.2.1 and
  Theorem 4.2.2, pp. 132–133, Lemma 4.2.6, p. 135, Theorem 4.2.7, p. 136, Corollary 4.2.9,
  p. 137, Theorem 4.2.11, p. 138, Lemma 4.2.13, p. 139, Theorems 4.2.14–4.2.15, p. 140,
  Theorem 4.2.16, pp. 141–142; Theorem 4.4.8, p. 158; §4.6, Proposition 4.6.1, pp. 175–177,
  Theorem 4.6.2, pp. 178–179, Proposition 4.6.4, p. 180, Theorem 4.6.7, p. 183.
- J. B. Conway, *Functions of One Complex Variable II*, Graduate Texts in Mathematics 159,
  Springer, New York, 1995. Used: Chapter 19, Proposition 5.2, p. 229, Theorem 5.3, p. 230,
  Lemma 5.9, p. 232, Proposition 5.10, p. 233; Chapter 21, Theorems 7.9 and 7.12, pp. 336–337,
  8.2, the maximum principle, p. 339 (Beyond), Theorem 10.2, p. 352, Theorem 11.4, p. 357.
- M. E. H. Ismail, *Classical and Quantum Orthogonal Polynomials in One Variable*, Encyclopedia of
  Mathematics and its Applications 98, Cambridge University Press, Cambridge, 2005. Used: (3.2.21),
  pp. 57–58; (4.3.11) and Theorem 4.3.1, pp. 90–91; Theorems 4.8.3–4.8.7, pp. 116–117; Lemma 20.1.1
  and Theorem 20.1.2, pp. 509–510.
- H. Stahl and V. Totik, *General Orthogonal Polynomials*, Encyclopedia of Mathematics and its
  Applications 43, Cambridge University Press, Cambridge, 1992. Used: p. 1 (outer capacity);
  Definition 1.1.1, p. 2; Theorem 1.1.4, p. 4; Corollary 1.1.7 and Theorem 1.1.8, p. 5, with the
  proof of Theorem 1.1.8, p. 13; Theorem 3.1.1 and Definition 3.1.2, pp. 60–61; Theorem 3.1.4,
  p. 62; Theorem 4.1.1, p. 101; Corollary 4.1.3 and Theorem 4.1.4, p. 102, proof pp. 102–103;
  Appendix, capacitability, p. 221; A.III, pp. 222–224; A.IV, (A.8), p. 224; A.V, (A.10),
  pp. 227–228. Proof pages named in Beyond: pp. 17–20, 42–46, 63–65.
- G. E. Andrews, R. Askey and R. Roy, *Special Functions*, Encyclopedia of Mathematics and its
  Applications 71, Cambridge University Press, Cambridge, 1999. Used: Theorem 4.11.6, p. 220;
  Theorem 4.14.1, p. 226.
- P. Borwein and T. Erdélyi, *Polynomials and Polynomial Inequalities*, Graduate Texts in
  Mathematics 161, Springer, New York, 1995. Used: §2.3, E.16c–E.16d, p. 78 (Beyond only).
- S. Khrushchev, *Orthogonal Polynomials and Continued Fractions*, Encyclopedia of Mathematics
  and its Applications 122, Cambridge University Press, Cambridge, 2008. Cited by title in Beyond.
- Attributions made in prose without a locator: O. Frostman (1.3, 1935); M. Fekete and G. Szegő
  (1.2); S. N. Bernstein and J. L. Walsh (2.2); J. L. Ullman (3.2); P. Erdős and P. Turán (3.2,
  1940); H.-P. Blatt, E. B. Saff and M. Simkani (3.3); G. Darboux (4.2); F. G. Mehler and
  E. Heine (4.3).
