# Roadmap: Fourier restriction spaces and the Korteweg–de Vries equation

**Summary.** Build Bourgain's Fourier restriction norm spaces `X^{s,b}`. Use them to solve the
Korteweg–de Vries equation (KdV) `∂ₜu + ∂ₓ³u = 6u∂ₓu`, the modified equation (mKdV)
`∂ₜv + ∂ₓ³v = 6μv²∂ₓv`, and the cubic Schrödinger equation `i∂ₜu + ∂ₓ²u = μ|u|²u`, with `μ = 1`
(defocusing) or `μ = −1` (focusing), for data of low regularity on the line and on the circle
`𝕋 = ℝ/ℤ`. The data are real for KdV and mKdV. The norm of `X^{s,b}` is the `L²` norm of the
space-time Fourier transform with the weight `⟨ξ⟩^s⟨τ − h(ξ)⟩^b`, where `τ = h(ξ)` is the dispersion
relation and `⟨x⟩ = (1 + x²)^{1/2}`.

Schwartz data on the line and smooth data on `𝕋` have unique global solutions of the same kind. The
headline theorems are:

- **The bilinear estimate.** On the line, for the Airy equation `∂ₜu + ∂ₓ³u = 0` and every
  `s > −3/4`, there are `b > 1/2` and `b′ > b − 1` with
  `‖∂ₓ(uv)‖_{X^{s,b′}} ≤ C‖u‖_{X^{s,b}}‖v‖_{X^{s,b}}`. For `s ≤ −3/4` and every real `b`, the
  estimate with `b′ = b − 1` fails.
- **Global well-posedness.** For all `T` and `R` there is a constant `C` such that two solutions
  whose data have `H^s` norm at most `R` satisfy `‖u(t) − v(t)‖_{H^s} ≤ C‖u(0) − v(0)‖_{H^s}` for
  `|t| ≤ T`. So the flow extends to rough data. This holds
  - for KdV, if `s ≥ −3/4` on the line, and if `s ≥ −1/2` on `𝕋`, for data with the same mean;
  - for mKdV with either sign, if `s ≥ 1/4` on the line, and if `s ≥ 1/2` on `𝕋`, for data with the
    same `L²` norm;
  - for the cubic Schrödinger equation on `𝕋`, if `s ≥ 0`.
- **Failure of uniform continuity.** For all `T, R > 0`, the flow from the ball of radius `R` in
  `H^s` to `C([0, T]; H^s)` is not uniformly continuous
  - for KdV, if `−1 ≤ s < −3/4` on the line, and if `−2 ≤ s < −1/2` on `𝕋`, for data with mean zero;
  - for mKdV with either sign, if `−1/2 < s < 1/4` on the line, and if `−1 ≤ s < 1/2` on `𝕋`, for
    pairs of data with equal `L²` norms;
  - for the cubic Schrödinger equation with either sign, if `s < 0`, on the line and on `𝕋`.
- **Unconditional uniqueness.** On `𝕋`, a weak solution of KdV in `C(I; L²)`, or of mKdV in
  `C(I; H^s)` for `s ≥ 1/2`, is determined by its value at one time, and it is the solution above.
- **Nonlinear smoothing.** On `𝕋`, for `s > −1/2` and `0 ≤ a < min(2s + 1, 1)`, a solution of KdV
  with mean zero differs from the free solution `W(t)u(0)` by a function that is bounded in
  `H^{s+a}` on bounded sets of data in `H^s` and bounded time intervals.
- **The global attractor.** For `γ > 0` and a real `f ∈ L²(𝕋)` with mean zero, the weakly damped,
  forced equation `∂ₜu + ∂ₓ³u + γu = 6u∂ₓu + f` has a global attractor in the real functions in
  `L²(𝕋)` with mean zero. It is a compact subset of `H^s` for every `s < 1`, and it is a single
  stationary solution if `γ^{3/2} > 11‖f‖₂`.

The roadmap uses **DispersiveHarmonicAnalysis** for the dispersive, Strichartz, smoothing and
maximal estimates of the Airy equation, **NonlinearSchrodingerEquations** for the cubic Schrödinger
equation on the line, and **AnalyticNumberTheoryPartI** for the divisor bound.
**ComplexCurveModuli** owns the Sobolev spaces of a fixed circle. The bounds here are uniform in its
length. **FormalConnectionsOpers** owns the formal algebra of KdV and of Miura's transformation.

Layer 1 builds the spaces. Layers 2 and 3 prove the bilinear and multilinear estimates, and Layer 4
solves the equations locally. Layer 5 has the conservation laws, the global solutions they give, and
Miura's transformation. Layers 6 and 7 prove the global theorems by modified energies (the
I-method), for KdV on the line and on `𝕋`, and for mKdV through Miura's transformation. Layer 8
proves the failure of uniform continuity. Layer 9 reaches the endpoints `−3/4` and `1/4` on the line
with resolution spaces and a second correction term. Layer 10 proves unconditional uniqueness and
nonlinear smoothing on `𝕋` by differentiation by parts (normal forms). Layer 11 constructs the
global attractor of the weakly damped, forced equation.

## Conventions

- **Domains.** For `1 ≤ λ < ∞`, `𝕋_λ` is the circle `ℝ/λℤ` (Mathlib's `AddCircle`) with Lebesgue
  measure, which has total mass `λ`. Put `𝕋 = 𝕋_1` and `𝕋_∞ = ℝ`. The frequencies of `𝕋_λ` form
  the set `Ξ_λ = λ^{−1}ℤ`, where each point has mass `1/λ`. `Ξ_∞` is `ℝ` with Lebesgue measure. In
  both cases `dξ` is this measure, and `1/∞ = 0`. An interval of length `K` has measure at most
  `K + 1/λ` in `Ξ_λ`. A statement about `𝕋_λ` for `1 ≤ λ ≤ ∞` includes the line, and its constants
  do not depend on `λ` unless the statement says how they do.
- **Fourier transform.** `f̂(ξ) = ∫_{𝕋_λ} f(x)e^{−2πixξ} dx` for `ξ ∈ Ξ_λ`. On the line this is
  Mathlib's `𝓕`. On `𝕋_λ`, `f̂(n/λ)` is `λ` times Mathlib's `fourierCoeff f n`. In both cases
  `f(x) = ∫ f̂(ξ)e^{2πixξ} dξ`, `‖f‖₂ = ‖f̂‖_{L²(Ξ_λ)}` and `(fg)^ = f̂ ∗ ĝ`. The transform of a
  function of `(t, x) ∈ ℝ × 𝕋_λ` is `ũ(τ, ξ) = ∫∫ u(t, x)e^{−2πi(tτ + xξ)} dx dt`. The derivative
  `∂ₓ` has symbol `2πiξ`.
- **Sobolev spaces.** `‖f‖²_{H^s} = ∫ ⟨ξ⟩^{2s}|f̂(ξ)|² dξ` for real `s` (§1.1), and `H^∞` is the
  intersection of all `H^s`. On the line this is the norm of Mathlib's `BesselPotentialSpace`, whose
  weight has no factor `2π`. The square of the norm is `sobolevNormSq` for Schwartz functions, and
  `periodicSobolevNormSq` for smooth functions of period `1`. On a circle, `f` has
  **mean zero** when `f̂(0) = 0`.
- **Dispersion relations.** A dispersion relation is a measurable function `h : Ξ_λ → ℝ`, and
  `U_h(t)` is the unitary group `(U_h(t)f)^(ξ) = e^{2πith(ξ)}f̂(ξ)`. The solutions `U_h(t)f` are the
  **free solutions**, and `σ = τ − h(ξ)` is the **modulation** of `(τ, ξ)`.
  - **Airy:** `h(ξ) = 4π²ξ³` (`airyRelation`). The group is `W(t) = e^{−t∂ₓ³}`, and `W(t)f` solves
    `∂ₜu + ∂ₓ³u = 0`.
  - **Schrödinger:** `h(ξ) = −2πξ²`. The group is `e^{it∂ₓ²}`.

  `X^{s,b}` means the space for the Airy relation, except in statements about the Schrödinger
  equation.
- **Equations.** The equations are
  - (KdV) `∂ₜu + ∂ₓ³u = 6u∂ₓu`;
  - (mKdV) `∂ₜv + ∂ₓ³v = 6μv²∂ₓv`;
  - (NLS) `i∂ₜu + ∂ₓ²u = μ|u|²u`;
  - (DKdV) `∂ₜu + ∂ₓ³u + γu = 6u∂ₓu + f` on `𝕋`, with `γ > 0` and `f` independent of time (Layer
    11),

  with `μ ∈ {1, −1}` in (mKdV) and (NLS). Solutions of (KdV), (mKdV) and (DKdV) are real valued
  unless a statement allows complex values. Those of (NLS) are complex valued. In `Suggested.lean`,
  `IsSchwartzSolution k μ` and `IsPeriodicSolution k μ` concern `∂ₜu + ∂ₓ³u = 6μu^k∂ₓu`. So (KdV) is
  the case `k = 1`, `μ = 1`, and (mKdV) is the case `k = 2`. For (NLS), `IsSchwartzNLSSolution μ`
  and `IsPeriodicNLSSolution μ` are used. The weak solutions of Layer 10 are
  `IsPeriodicWeakSolution k μ s T`, and the smooth solutions of (DKdV) are
  `IsDampedForcedSolution γ f`.
- **Symmetries.** (KdV), (mKdV) and (NLS) are invariant under translations, and (DKdV) under
  translations in time. (KdV) and (mKdV) are invariant under `u(t, x) ↦ u(−t, −x)`, and (NLS) under
  `u(t, x) ↦ ū(−t, x)`. The scalings map solutions on `𝕋_κ` to solutions on `𝕋_{λκ}`. For (KdV) they
  are `u_λ(t, x) = λ^{−2}u(λ^{−3}t, λ^{−1}x)`, for (mKdV) `v_λ(t, x) = λ^{−1}v(λ^{−3}t, λ^{−1}x)`,
  and for (NLS) `u_λ(t, x) = λ^{−1}u(λ^{−2}t, λ^{−1}x)`. Two changes of variables apply on circles:
  - **Removing the mean (KdV).** If `w` solves (KdV) and `c ∈ ℝ`, then `u(t, x) = w(t, x + 6ct) + c`
    solves (KdV).
  - **Renormalization (mKdV).** Let `v` solve (mKdV) on `𝕋`, and let `A = ∫_𝕋 v²`, which does not
    depend on `t` (§5.1). Then `w(t, x) = v(t, x − 6μAt)` solves the renormalized equation
    `∂ₜw + ∂ₓ³w = 6μ(w² − ∫_𝕋 w²)∂ₓw`.
- **Resonance.** If `ξ₁ + ξ₂ + ξ₃ = 0`, then `ξ₁³ + ξ₂³ + ξ₃³ = 3ξ₁ξ₂ξ₃`. If
  `ξ₁ + ξ₂ + ξ₃ + ξ₄ = 0`, then
  `ξ₁³ + ξ₂³ + ξ₃³ + ξ₄³ = 3(ξ₁ + ξ₂)(ξ₁ + ξ₃)(ξ₁ + ξ₄)`. So for points `(τⱼ, ξⱼ)` whose sum is `0`,
  the Airy modulations satisfy `σ₁ + σ₂ + σ₃ = −12π²ξ₁ξ₂ξ₃`, and
  `σ₁ + σ₂ + σ₃ + σ₄ = −12π²(ξ₁ + ξ₂)(ξ₁ + ξ₃)(ξ₁ + ξ₄)`. (Colliander, Keel, Staffilani, Takaoka
  and Tao, *Sharp global well-posedness for KdV and modified KdV on ℝ and 𝕋*, (4.1)–(4.2), p. 10.
  Tao, *Nonlinear Dispersive Equations*, p. 216, prints both identities with the wrong sign.)
- **Blocks.** Sizes `N` and `L` are powers of `2`. The frequency block `N ≥ 2` is `N/2 < |ξ| ≤ N`,
  and the block `N = 1` is `|ξ| ≤ 1`. When low frequencies need their own sizes, the blocks
  `N/2 < |ξ| ≤ N` are used for all `N ∈ 2^ℤ`, and the text says so. Modulations use the blocks
  `L ≥ 1` in the same way. `P_N` and `Q_L` are the sharp projections to a block, which act on the
  Fourier side. `a ~ b` means that `a/b` lies between two positive constants, and `a ≪ b` means
  `a ≤ cb` for a small constant `c`.
- **Flows.** For data in a set `𝒜 ⊆ H^s` whose solutions are unique, the flow on `𝒜` **is not
  uniformly continuous in `H^s`** when, for all `T, R > 0`, the map from the data in `𝒜` with
  `‖u(0)‖_{H^s} ≤ R` to `C([0, T]; H^s)` is not uniformly continuous. This says nothing about
  continuity.
- **Sources.** Sources with other normalizations are restated in these conventions. For arXiv
  versions, the page is the page of the version listed in the References, and remarks on gaps and
  misprints are about that version.
- **Constants.** `A ≲ B` means `A ≤ CB`, where `C` depends only on the exponents, the dispersion
  relation, fixed cut-off functions and the quantities named.

## Layer 1: Fourier restriction norm spaces

### 1.1 Sobolev spaces on 𝕋_λ

For real `s`, `H^s(𝕋_λ)` is the completion of the trigonometric polynomials (`λ < ∞`) or of the
Schwartz functions (`λ = ∞`) in the norm of the Conventions. So `f ↦ f̂` is an isometry onto
`L²(Ξ_λ, ⟨ξ⟩^{2s}dξ)`. Prove the following for `1 ≤ λ ≤ ∞`.
- **Comparison.** `H^s(ℝ)` is Mathlib's `BesselPotentialSpace ℝ ℂ s 2`. For `λ < ∞`, the map from
  `f` to the sequence `n ↦ λ^{−1}f̂(n/λ)` is a linear homeomorphism from `H^s(𝕋_λ)` onto
  `TauCeti.CircleSobolev s ℂ`. The bounds for it and its inverse depend on `λ`, since the norm of
  `TauCeti.CircleSobolev` does not involve the period.
- **Duality and conjugation.** The pairing `∫ f̂ · conj(ĝ) dξ` identifies `H^{−s}` with the
  antilinear dual of `H^s`. Complex conjugation acts by `f̂(ξ) ↦ conj(f̂(−ξ))` and is an isometry of
  `H^s`. Its fixed points are the **real** elements of `H^s`. They form a closed real subspace, also
  when `s < 0`.
- **Bounds for the maximum.** For `s > 1/2`, `‖f‖_∞ ≤ C_s‖f‖_{H^s}`. If `f ∈ L²` and `f̂` vanishes
  outside an interval of length `K`, then `‖f‖_∞ ≤ (K + 1/λ)^{1/2}‖f‖₂` (Bernstein's inequality).
  For `f ∈ H¹`, `‖f‖²_∞ ≤ ‖f‖₂‖f′‖₂ + λ^{−1}‖f‖₂²`.
- **Products and integrable functions.** For `s < −1/2` and `g ∈ L¹`, `‖g‖_{H^s} ≤ C_s‖g‖₁`. For
  `s ≥ 0` and `f, g ∈ H^s`, `‖fg‖_{H^{s−1}} ≤ C_s(‖f‖_{H^s}‖g‖₂ + ‖f‖₂‖g‖_{H^s})`. For
  `0 < θ ≤ 1` and `v ∈ H^{1/2}`, `‖v²‖_{H^{−1/2}} ≤ C_θ‖v‖₂^{2−θ/2}‖v‖_{H^{1/2}}^{θ/2}`.

Colliander, Keel, Staffilani, Takaoka and Tao (*Sharp global well-posedness*, (7.3)–(7.9),
pp. 22–23) use the same transform and, up to equivalence of norms, the same spaces on `𝕋_λ`.

Route:
- *Maximum.* The first two bounds are the Cauchy–Schwarz inequality for `f = ∫ f̂(ξ)e^{2πixξ} dξ`.
  On the line the third is the inequality of NonlinearSchrodingerEquations §3.2. On a circle, choose
  a point where `|f|²` equals its mean. From there, integrate `(|f|²)′` along both arcs to a point
  `x`, and average the two results.
- *Products.* The first bound follows from `|ĝ| ≤ ‖g‖₁`. For the second,
  `⟨ξ⟩^s ≤ C_s(⟨ξ₁⟩^s + ⟨ξ − ξ₁⟩^s)`. With the Cauchy–Schwarz inequality, `⟨ξ⟩^s|(fg)^(ξ)|` is at
  most a constant times the right side, and `⟨ξ⟩^{−1}` is in `L²(Ξ_λ)`, uniformly in `λ`. For the
  third, `|(v²)^(ξ)| ≤ ‖v‖₂²`. As before, also `|(v²)^(ξ)| ≤ C⟨ξ⟩^{−1/2}‖v‖₂‖v‖_{H^{1/2}}`. Raise
  the first of these two bounds to the power `2 − θ` and the second to the power `θ`, multiply them,
  and integrate with the weight `⟨ξ⟩^{−1}`.

**Checks.**

- The term `λ^{−1}‖f‖₂²` is needed: for a constant `f = c`, both sides equal `|c|²`.
- `L¹` is not contained in `H^{−1/2}`: on the line, approximate identities are bounded in `L¹` but
  not in `H^{−1/2}`. So the last bound needs a little regularity of `v`.
- In the second bound, `s ≥ 0` is needed. For `s < 0` the functions `v_n = n^{−s}cos(2πnx)` are
  bounded in `H^s(𝕋)`, but the mean of `v_n²` is `n^{−2s}/2`.
- For `f = e^{2πinx/λ}`, `‖f‖²_{H^s} = λ⟨n/λ⟩^{2s}`, while `λ^{−1}f̂` is the unit sequence at `n`,
  whose norm in `TauCeti.CircleSobolev s ℂ` is `(1 + |n|)^s`. Normalize the two norms so that they
  agree at `n = 0`. For `s ≠ 0` their ratio at `n = λ → ∞` then tends to `0` or to infinity, so they
  are not equivalent uniformly in `λ`.

*Needs:* Mathlib's Fourier transform and Plancherel's theorem on `L²(ℝ)`, `BesselPotentialSpace`,
`fourierCoeff` and Parseval's identity on `AddCircle`, and `integrable_rpow_neg_one_add_norm_sq`;
`TauCeti.CircleSobolev`; ComplexKahlerGeometry §5.4 for duality and conjugation on the line;
NonlinearSchrodingerEquations §3.2.

### 1.2 The spaces

Let `(Ξ, m)` be a σ-finite measure space, `h : Ξ → ℝ` measurable, and `w : Ξ → (0, ∞)` measurable.
For real `b`, `X^{w,b}_h` is the space of classes of measurable functions `F` on `ℝ × Ξ` with
`‖F‖² = ∫∫ w(ξ)²⟨τ − h(ξ)⟩^{2b}|F(τ, ξ)|² dτ dm(ξ) < ∞`. For `Ξ = Ξ_λ` and `w = ⟨ξ⟩^s` it is
`X^{s,b}_h(𝕋_λ)`, its elements are written `u`, and `ũ` is the function `F`. For a Schwartz function
`u` on the line, the square of its norm is `restrictionNormSq h s b u`. Let `H = L²(Ξ, w²m)`. Prove
the following.
- **Basic properties.** `X^{w,b}_h` is a Hilbert space, and it decreases as `b` or `w` increases.
  The bounded functions `F` that vanish outside a set of finite measure on which `h` and
  `w^{±1}` are bounded and `τ` is bounded are dense. If `h` is a polynomial, `𝓢(ℝ²)` is a dense
  subspace of every `X^{s,b}_h(ℝ)`, and every `u ∈ X^{s,b}_h(ℝ)` is a tempered distribution.
- **Duality.** The pairing `∫∫ F·conj(G) dτ dm` identifies `X^{1/w,−b}_h` with the antilinear dual
  of `X^{w,b}_h`.
- **Interpolation.** If `w = w₀^{1−θ}w₁^θ` and `b = (1 − θ)b₀ + θb₁` with `0 ≤ θ ≤ 1`, then
  `‖F‖_{X^{w,b}} ≤ ‖F‖_{X^{w₀,b₀}}^{1−θ}‖F‖_{X^{w₁,b₁}}^θ`.
- **Symmetries.** Translations in time act isometrically, by modulation of `F`, and for `Ξ = Ξ_λ` so
  do translations in space. `U_h(t)` acts isometrically, and multiplication by `e^{2πitτ₀}` has norm
  at most `C_b⟨τ₀⟩^{|b|}`. For `Ξ = Ξ_λ`, complex conjugation is an isometry from `X^{s,b}_h` onto
  `X^{s,b}_{h*}` with `h*(ξ) = −h(−ξ)`. So `h* = h` for the Airy relation, and `h* = −h` for the
  Schrödinger relation.
- **Comparison with `H^b(ℝ; H)`.** The map `F ↦ ((τ, ξ) ↦ F(τ + h(ξ), ξ))` is an isometry onto
  `X^{w,b}_0`. Under the identification of `L²(ℝ × Ξ, w²dτ dm)` with `L²(ℝ; H)`, `X^{w,b}_0` is
  Mathlib's `BesselPotentialSpace ℝ H b 2`. For a function `u` of time with values in `H`, this
  isometry is `u ↦ (t ↦ U_h(−t)u(t))`.

Bourgain introduced these spaces for the Schrödinger equation and for KdV (*Geom. Funct. Anal.* 3
(1993), 107–156, (5.76)–(5.77), pp. 151–152, and 209–262, (7.14), p. 211), with `b = 1/2`. For all
real `s` and `b`, see Kenig, Ponce and Vega (*J. Amer. Math. Soc.* 9 (1996), Definition 1.1,
p. 575), and Tao, *Nonlinear Dispersive Equations*, Definition 2.7, Lemma 2.8 and the remarks after
them, pp. 99–100. For the comparison with `H^b(ℝ; H)`, see Ginibre (*Séminaire Bourbaki* 796,
(3.7)–(3.9), p. 169).

**Checks.**

- For `b = 0` and `w = 1` the norm is the `L²` norm of `F`, whatever `h` is. On the line it is the
  `L²` norm of `u` on `ℝ²`.
- Functions of `t` times free solutions: if `ũ(τ, ξ) = η̂(τ − h(ξ))f̂(ξ)`, that is
  `u = η(t)U_h(t)f`, then `‖u‖_{X^{s,b}_h} = ‖η‖_{H^b}‖f‖_{H^s}`.
- A nonzero free solution is in no space `X^{s,b}_h`: its transform is a measure on the graph of
  `h`. So the spaces are used on bounded time intervals.

*Needs:* §1.1; Mathlib's `Lp` spaces with respect to measures with density, the Fourier transform on
`L²` with values in a Hilbert space, `BesselPotentialSpace`, Hölder's inequality
`ENNReal.lintegral_mul_norm_pow_le`, and, for `restrictionNormSq`, the inner product and the measure
of `WithLp 2 (ℝ × ℝ)`; BochnerSpaces §4.2.

### 1.3 Free solutions as building blocks

Let `b > 1/2`, and put `C_b = (∫⟨τ⟩^{−2b} dτ)^{1/2}`. Prove the following.
- **Continuity in time.** Let `F ∈ X^{w,b}_h`. For almost every `ξ` the function `F(·, ξ)` is
  integrable. Put `u(t)(ξ) = ∫ e^{2πitτ}F(τ, ξ) dτ` for `t ∈ ℝ`. Then `u : ℝ → H` is continuous and
  tends to `0` at infinity, and `sup_t ‖u(t)‖_H ≤ C_b‖F‖_{X^{w,b}}`.
- **Transfer.** Let `h` be continuous and `1 ≤ q, r < ∞`, let `J ⊆ ℝ` be an interval, and let
  `B ⊆ Ξ_λ` be open. Suppose that `‖U_h(t)f‖_{L^q(J; L^r(𝕋_λ))} ≤ A‖f‖_{H^s}` for every
  `f ∈ H^s(𝕋_λ)` whose transform vanishes outside `B`. Then
  `‖u‖_{L^q(J; L^r(𝕋_λ))} ≤ C_bA‖u‖_{X^{s,b}_h}` for every `u ∈ X^{s,b}_h(𝕋_λ)` whose transform
  vanishes outside `ℝ × B`.

Sources: Tao, Lemma 2.9, pp. 100–101, and Corollary 2.10, p. 101; Ginibre, *Séminaire Bourbaki* 796,
Lemma 3.3, p. 172; Erdoğan and Tzirakis, Lemma 3.9, pp. 65–66.

Route: for almost every `σ`, let `f_σ(ξ) = F(σ + h(ξ), ξ)`. The Cauchy–Schwarz inequality in `σ`
gives `∫‖f_σ‖_H dσ ≤ C_b‖F‖_{X^{w,b}}`. So `u(t) = ∫ e^{2πitσ}U_h(t)f_σ dσ`, and this integral
converges absolutely in `H`. Continuity is dominated convergence, and the limit at infinity follows
from the density of nice functions. For transfer, first let `ũ` be in `C_c^∞(ℝ × B)`, or let `u` be
a finite sum of functions `η(t)e^{2πixξ}` with `ξ ∈ B` and `η̂ ∈ C_c^∞(ℝ)`. Then the integral over
`σ` is continuous in all variables, and Minkowski's integral inequality applies, because
multiplication by `e^{2πitσ}` does not change the norm of `L^q(J; L^r(𝕋_λ))`. The general case
follows by density. Let such functions converge to `u` in `X^{s,b}_h`. By the bound just proved,
they also converge in `L^q(J; L^r(𝕋_λ))`. Since they converge to `u` in `C(ℝ; H^s)`, the two limits
are the same distribution.

**Checks.**

- The bound fails for `b = 1/2`. For `h = 0` and a one-point space `Ξ`, it would say that
  `H^{1/2}(ℝ)` is contained in `L^∞(ℝ)`.
- The integral over `τ` need not converge absolutely in `H`. For the Airy relation on the line, let
  `F(τ, ξ) = 1/ξ` for `ξ ≥ 1` and `0 ≤ τ − h(ξ) ≤ 1`, and let `F = 0` elsewhere. Then `F ∈ X^{0,b}`
  for every `b`. But `‖F(τ, ·)‖₂` is comparable to `τ^{−2/3}` for large `τ`, so it is not
  integrable. The integral over `σ` in the route does converge absolutely in `H`.
- On a circle, the assumption of transfer fails for `J = ℝ` and nonempty `B`, because
  `|U_h(t)e^{2πixξ}| = 1`. So there `J` must be bounded.

*Needs:* §1.2; Mathlib's Bochner integral, dominated convergence and
`integrable_rpow_neg_one_add_norm_sq`; Tau Ceti's Minkowski inequality
`TauCeti.lintegral_Lp_lintegral_le`. Tau Ceti's
`TemperedDistribution.MemSobolev.exists_zeroAtInftyContinuousMap_ae_eq` gives the continuity without
the bound.

### 1.4 Time cut-offs

Let `η ∈ 𝓢(ℝ)`, and put `η_T(t) = η(t/T)` for `0 < T ≤ 1`. Multiplication by a function of `t` is
convolution in `τ` on the Fourier side, so it acts on every `X^{w,b}_h`. Prove the following, with
constants that depend only on `η` and the exponents.
- **Fixed cut-offs.** For every real `b`, `‖ηu‖_{X^{w,b}} ≲ ‖u‖_{X^{w,b}}`.
- **Short cut-offs.** For `−1/2 < b′ ≤ b < 1/2`, `‖η_T u‖_{X^{w,b′}} ≲ T^{b−b′}‖u‖_{X^{w,b}}`.

Sources: Tao, Lemma 2.11, p. 101, with its proof on pp. 101–102, and, for `b′ < b`, Erdoğan and
Tzirakis, Lemma 3.11, pp. 66–67. Tao calls the case `b′ = b` of the second bound trivial. But the
proof of the first bound, applied to `η_T`, gives a constant that grows as `T → 0`. So the uniform
bound needs an argument such as the one below. Linares and Ponce, (7.83)–(7.89), pp. 172–174, prove
it for `1/8 < b < 1/2` with a fractional Leibniz rule.

Route: for fixed `ξ`, after a translation in `τ`, both bounds are bounds for functions `f(t)` in the
spaces `H^b(ℝ)`.
- *Fixed cut-offs.* Use `⟨τ⟩^b ≤ 2^{|b|}⟨τ − ρ⟩^{|b|}⟨ρ⟩^b` and Young's inequality.
- *Short cut-offs, `0 ≤ b′ ≤ b`.* Split `f = f₁ + f₂`, where `f̂₁` is supported in `|ρ| ≤ 1/T` and
  `f̂₂` in `|ρ| > 1/T`. Since `b < 1/2`, the Cauchy–Schwarz inequality gives
  `‖f̂₁‖₁ ≲ T^{b−1/2}‖f‖_{H^b}`.
  - *The case `b′ = b`.* For `f₂`, use `⟨τ⟩^b ≲ ⟨ρ⟩^b(1 + (T|τ − ρ|)^b)` for `|ρ| > 1/T`, and
    Young's inequality with the bound `≲ 1` for the `L¹` norm of `(1 + (T|τ|)^b)η̂_T(τ)`. For `f₁`,
    use `⟨τ⟩^b ≲ ⟨τ − ρ⟩^b + |ρ|^b`. The `L²` norm of `⟨τ⟩^b η̂_T(τ)` is `≲ T^{1/2−b}`, and
    `|ρ|^b ≤ T^{−b}` and `‖η̂_T‖₂ ≲ T^{1/2}`.
  - *The case `b′ = 0`.* `‖η_T f₁‖₂ ≤ ‖η_T‖₂‖f̂₁‖₁ ≲ T^b‖f‖_{H^b}`, and
    `‖η_T f₂‖₂ ≲ ‖f₂‖₂ ≤ T^b‖f‖_{H^b}`.
  - *In between*, use the interpolation inequality of §1.2.
- *Short cut-offs, `b′ ≤ b ≤ 0`.* This is dual to the previous case.
- *Short cut-offs, `b′ ≤ 0 ≤ b`.* Test against `g` with `‖g‖_{H^{−b′}} ≤ 1`, and split both `f` and
  `g` at `1/T`. In each of the four terms of `∫ η_T f ḡ dt`, use the `L^∞` norm of `f₁` and `g₁`,
  the `L²` norm of `f₂` and `g₂`, and the matching norm of `η_T`.

**Checks.**

- The second bound fails for `b′ = b > 1/2`. Let `h = 0`, let `Ξ` be a single point, let
  `f ∈ H^b(ℝ)` equal `1` near `0`, and let `η ∈ C_c^∞`, `η ≠ 0`. For small `T`, `η_T f = η_T`, whose
  norm in `H^b` is about `T^{1/2−b}`.
- The power of `T` is sharp for `b′ = 0 < b < 1/2`. Take `f = ψ_T` with `ψ ∈ 𝓢(ℝ)` and `ηψ ≠ 0`.
  Then `‖f‖_{H^b} ≲ T^{1/2−b}` and `‖η_T f‖₂ = T^{1/2}‖ηψ‖₂`.

*Needs:* §1.2; Young's inequality for convolutions on `ℝ` (Tau Ceti's
`TauCeti.lintegral_rpow_lintegral_mul_le_of_inv_add_inv_eq`).

### 1.5 Duhamel's formula

Let `η ∈ 𝓢(ℝ)`. By the Check of §1.2, `‖ηU_h f‖_{X^{w,b}} = ‖η‖_{H^b}‖f‖_H` for `f ∈ H` and every
real `b`. Let `b > 1/2` and `F ∈ X^{w,b−1}_h`. The **Duhamel integral** of `F` is
`(𝒟F)(t)(ξ) = ∫ q_t(τ, ξ)F(τ, ξ) dτ`, where
`q_t(τ, ξ) = (e^{2πitτ} − e^{2πith(ξ)})/(2πi(τ − h(ξ)))`, and `q_t(τ, ξ) = te^{2πitτ}` for
`τ = h(ξ)`. Prove the following.
- **The integral.** It converges absolutely for almost every `ξ`. The function `𝒟F : ℝ → H` is
  continuous, and `(𝒟F)(0) = 0`. If `F ∈ X^{w,0}_h` is the transform of `f ∈ L²(ℝ; H)`, then
  `(𝒟F)(t) = ∫₀ᵗ U_h(t − t′)f(t′) dt′`.
- **The estimate.** `‖η𝒟F‖_{X^{w,b}} ≲ ‖F‖_{X^{w,b−1}}`.
- **Short times.** If `b − 1 ≤ b′ < 1/2` and `0 < T ≤ 1`, then
  `‖η𝒟(η_T F)‖_{X^{w,b}} ≲ T^{1−b+b′}‖F‖_{X^{w,b′}}`.

Sources: Tao, Proposition 2.12, pp. 103–104, for the estimate; Ginibre, *Séminaire Bourbaki* 796,
Lemmas 3.1–3.2, pp. 170–171, with the cut-off outside the integral; Erdoğan and Tzirakis,
Lemmas 3.10 and 3.12, pp. 66–68.

Route: `|q_t| ≲ (1 + |t|)⟨τ − h(ξ)⟩^{−1}`, and the Cauchy–Schwarz inequality applies because
`⟨·⟩^{−b}` is in `L²`. After a translation in `τ`, the estimate is a bound for `ηg` with
`g(t) = ∫ f̂(τ)(e^{2πitτ} − 1)/(2πiτ) dτ` and `f ∈ H^{b−1}(ℝ)`.
- The part `|τ| ≤ 1` of the integral is a smooth function of `t`. It grows at most linearly, all its
  derivatives are bounded, and all these bounds are multiples of
  `∫_{|τ|≤1}|f̂| dτ ≲ ‖f‖_{H^{b−1}}`. So its product with `η` is in every `H^k(ℝ)`.
- The part `|τ| > 1` is the difference of two terms. The first has transform `f̂(τ)/(2πiτ)` and is
  in `H^b(ℝ)`, so §1.4 applies. The second is a constant, at most
  `∫_{|τ|>1}|f̂(τ)||τ|^{−1} dτ ≲ ‖f‖_{H^{b−1}}`.

For short times, combine the estimate with §1.4, with exponents `b − 1` and `b′`.

**Checks.**

- The estimate fails for `b = 1/2`. Let `h = 0` and let `Ξ` be a single point. The functions with
  transform `1/log τ` for `2 < τ < n`, and `0` elsewhere, are bounded in `H^{−1/2}(ℝ)`. In the
  second bullet of the route, the first term stays bounded in `H^{1/2}(ℝ)`. But the constant is a
  multiple of `∫₂ⁿ dτ/(τ log τ) = log log n − log log 2`, which is unbounded.

*Needs:* §§1.2–1.4.

### 1.6 The endpoint b = 1/2

For (KdV) on the circle only `b = 1/2` is possible (§3.6), and for this `b` the continuity in §1.3
and the estimate of §1.5 fail. Put
- `‖F‖_{Y^w} = ‖F‖_{X^{w,1/2}} + ‖wF‖_{L²_ξL¹_τ}`;
- `‖F‖_{Z^w} = ‖F‖_{X^{w,−1/2}} + ‖w⟨τ − h(ξ)⟩^{−1}F‖_{L²_ξL¹_τ}`,

where `‖G‖²_{L²_ξL¹_τ} = ∫(∫|G(τ, ξ)| dτ)² dm(ξ)`. For `w = ⟨ξ⟩^s` on `Ξ_λ`, write `Y^s` and `Z^s`.
Prove the following.
- **Comparison.** `Y^w` and `Z^w` are Banach spaces. For `b > 1/2`, `X^{w,b} ⊆ Y^w` and
  `X^{w,b−1} ⊆ Z^w`, with continuous inclusions.
- **Continuity in time.** For `F ∈ Y^w`, the formula for `u(t)(ξ)` in §1.3 defines a continuous
  function `u : ℝ → H` with `sup_t ‖u(t)‖_H ≤ ‖F‖_{Y^w}`.
- **Free solutions and Duhamel's formula.** For `f ∈ H` and `F ∈ Z^w`, `‖ηU_h f‖_{Y^w} ≲ ‖f‖_H`. The
  Duhamel integral of §1.5 converges absolutely for almost every `ξ`, is continuous in `t` with
  values in `H`, and satisfies `‖η𝒟F‖_{Y^w} ≲ ‖F‖_{Z^w}`.
- **Cut-offs.** `‖ηu‖_{Y^w} ≲ ‖u‖_{Y^w}` and `‖ηF‖_{Z^w} ≲ ‖F‖_{Z^w}`. Moreover
  `‖η_T u‖_{Y^w} ≲ ‖u‖_{Y^w}`, uniformly in `0 < T ≤ 1`.

Sources, for the Airy relation: Colliander, Keel, Staffilani, Takaoka and Tao, *Sharp global
well-posedness*, (7.19)–(7.20) and Lemma 7.1, p. 24, and Lemma 7.2, p. 25, on `𝕋_λ`; the same
authors, *Multilinear estimates for periodic KdV equations, and applications*, (1.2)–(1.3), p. 3,
and Lemma 3.1, pp. 8–9; Erdoğan and Tzirakis, pp. 71–73. The last bound is proved below.

Route: continuity is dominated convergence. The Duhamel estimate and the fixed cut-offs follow the
routes of §1.4 and §1.5. For the short cut-offs, fix `ξ` and translate in `τ`. Then
`⟨τ⟩^{1/2} ≲ ⟨ρ⟩^{1/2} + |τ − ρ|^{1/2}`, `‖η̂_T‖₁ = ‖η̂‖₁`, and the `L²` norm of
`|τ|^{1/2}η̂_T(τ)` does not depend on `T`. Young's inequality now gives
`‖η_T f‖_{H^{1/2}} + ‖(η_T f)^‖₁ ≲ ‖f‖_{H^{1/2}} + ‖f̂‖₁`.

**Checks.**

- The `L²_ξL¹_τ` part of `Y^w` is needed for the short cut-offs. Let `h = 0`, let `Ξ` be a single
  point, and let `η(0) ≠ 0`. Choose smooth functions `f_n`, bounded in `H^{1/2}(ℝ)`, with
  `f_n(0) → ∞`, such as smoothed truncations of `log log(1/|t|)` near `0`. For fixed `n`, `η_T f_n`
  is close to `f_n(0)η_T` as `T → 0`. The `L²` norm of `|τ|^{1/2}η̂_T(τ)` does not depend on `T`, so
  the limit inferior of `‖η_T f_n‖_{H^{1/2}}` is at least `c|f_n(0)|` with `c > 0`.

*Needs:* §§1.2–1.5; Young's inequality as in §1.4; Mathlib's dominated convergence.

### 1.7 Time intervals

Let `I` be a compact interval with nonempty interior, and let `𝒳` be `X^{w,b}_h` with `b > 1/2`, or
`Y^w`. Then `𝒳_I` is the space of the restrictions to `I` of the functions `u` of §1.3 or §1.6, with
`‖u‖_{𝒳_I} = inf ‖U‖_𝒳` over all `U ∈ 𝒳` that extend `u`. Prove the following.
- **Basic properties.** `𝒳_I` is a Banach space, and it is continuously included in `C(I; H)`.
  Restriction to a smaller interval does not increase the norm, and translation in time is an
  isometry.
- **Gluing.** Let `I = I₁ ∪ I₂`, where `I₁ ∩ I₂` has nonempty interior. If the restrictions of `u`
  to `I₁` and `I₂` are in `𝒳_{I₁}` and `𝒳_{I₂}`, then `u ∈ 𝒳_I`, and its norm is at most `C` times
  the sum of these two norms, where `C` depends only on `I₁`, `I₂` and `b`.
- **Differentiable functions.** If `v(t) = U_h(−t)u(t)` is continuously differentiable from `I` to
  `H`, then `u ∈ X^{w,b}_I` for `1/2 < b ≤ 1`, and `u ∈ Y^w_I`.

Such quotient norms are used by Colliander, Keel, Staffilani, Takaoka and Tao, *Sharp global
well-posedness*, p. 7, and by Erdoğan and Tzirakis, p. 65.

Route:
- *Gluing.* Choose `χ₁, χ₂ ∈ C_c^∞(ℝ)` with `χ₁ + χ₂ = 1` on `I`, such that `χ_j` vanishes on
  `I ∖ I_j`. If `U₁` and `U₂` extend the two restrictions, then `χ₁U₁ + χ₂U₂` extends `u`. Use the
  fixed cut-offs of §1.4 and §1.6.
- *Differentiable functions.* Extend `v` to a compactly supported `C¹` function on `ℝ`. It is in
  `H¹(ℝ; H)`, and so in `H^b(ℝ; H)`. Use the comparisons of §1.2 and §1.6.

**Checks.**

- The overlap is needed for `b ≥ 3/2`. Let `h = 0`, let `Ξ` be a single point, and let
  `u(t) = |t|χ(t)`, where `χ ∈ C_c^∞(ℝ)` equals `1` near `0`. The restrictions of `u` to `t ≤ 0` and
  to `t ≥ 0` are smooth, but `u` is not in `H^b(ℝ)`.

*Needs:* §§1.2–1.6.

### Examples

The acceptance examples of this layer are the constant function in the bound for the maximum, the
norm of `η(t)U_h(t)f`, the failure of the short cut-offs for `b > 1/2`, and the failure of the
Duhamel estimate at `b = 1/2`.

### Dependencies

BochnerSpaces §4.2; ComplexKahlerGeometry §5.4; NonlinearSchrodingerEquations §3.2. From Mathlib,
`BesselPotentialSpace`, the Fourier transform and Fourier series. From Tau Ceti,
`TauCeti.CircleSobolev`, and Minkowski's integral inequality and Young's inequality.

## Layer 2: bilinear estimates in L²

### 2.1 Three counting bounds

Let `1 ≤ λ ≤ ∞`, and let `h` be a dispersion relation. Let `A₁, A₂, B ⊆ ℝ` be measurable, let
`L₁, L₂ ≥ 1`, and put `L_min = min(L₁, L₂)` and `L_max = max(L₁, L₂)`. Let `u₁, u₂ ∈ L²(ℝ × 𝕋_λ)`,
where `ũ_j` vanishes outside the set where `ξ ∈ A_j` and `|τ − h(ξ)| ≤ L_j`. Let `P_B` be the
projection to the frequencies `ξ ∈ B`. For `(τ, ξ) ∈ ℝ × Ξ_λ`, let `V(τ, ξ)` be the measure in
`Ξ_λ` of the set of all `ξ₁ ∈ A₁` with `ξ − ξ₁ ∈ A₂` and
`|τ − h(ξ₁) − h(ξ − ξ₁)| ≤ L₁ + L₂`. Prove the following.
- **Counting.** If `V(τ, ξ) ≤ V` for all `τ` and all `ξ ∈ B`, then
  `‖P_B(u₁u₂)‖₂ ≤ (2L_min V)^{1/2}‖u₁‖₂‖u₂‖₂`.
- **(E1) Transversal supports.** Let `h ∈ C¹(ℝ)`, let `A₁` and `A₂` be unions of at most `k`
  intervals, and let `|h′(ξ₁) − h′(ξ₂)| ≥ D > 0` whenever `ξ₁ ∈ A₁`, `ξ₂ ∈ A₂` and `ξ₁ + ξ₂ ∈ B`.
  Then `‖P_B(u₁u₂)‖₂ ≲ k^{1/2}L_min^{1/2}(L_max/D + 1/λ)^{1/2}‖u₁‖₂‖u₂‖₂`. For the Airy relation,
  `h′(ξ₁) − h′(ξ₂) = 12π²(ξ₁² − ξ₂²)`.
- **(E2) Curvature.** For the Airy relation, let `|ξ| ≥ K > 0` for all `ξ ∈ B`. Then
  `‖P_B(u₁u₂)‖₂ ≲ L_min^{1/2}((L_max/K)^{1/2} + 1/λ)^{1/2}‖u₁‖₂‖u₂‖₂`. For the Schrödinger relation
  and every `B`, the same bound holds with `L_max^{1/2}` in place of `(L_max/K)^{1/2}`.
- **(E3) Short intervals.** If `A₁`, `A₂` or `B` is contained in an interval of length `K`, then
  `‖P_B(u₁u₂)‖₂ ≤ (2L_min)^{1/2}(K + 1/λ)^{1/2}‖u₁‖₂‖u₂‖₂`.

The constants in (E1) and (E2) are absolute. For the Airy and the Schrödinger relation, `A₁` and
`A₂` can be arbitrary measurable sets in (E1), and the factor `k^{1/2}` is not needed. For these two
relations and nonnegative `ũ₁` and `ũ₂`, the bound without this factor also holds for the part of
`ũ₁ ∗ ũ₂` in which `|h′(ξ₁) − h′(ξ₂)| ≥ D`, for arbitrary `A₁`, `A₂` and `B`. For counting, and for
such bounds on the line and on `𝕋`, see Tao, *Multilinear weighted convolution of L² functions*,
Lemma 4.1, p. 22, and Proposition 6.1, pp. 25–28. The bounds on `𝕋_λ` are uniform in `λ`.

Route: for `ξ ∈ B`, `(ũ₁ ∗ ũ₂)(τ, ξ)` is an integral over the pairs `(τ₁, ξ₁)` for which
`(τ₁, ξ₁)` is in the support of `ũ₁` and `(τ − τ₁, ξ − ξ₁)` in the support of `ũ₂`. These pairs form
a set of measure at most `2L_min V(τ, ξ)`. Apply the Cauchy–Schwarz inequality, and integrate.
- *(E1).* For fixed `ξ ∈ B`, the set of all `ξ₁ ∈ A₁` with `ξ − ξ₁ ∈ A₂` is a union of at most `2k`
  intervals. On each of them the derivative of `ξ₁ ↦ h(ξ₁) + h(ξ − ξ₁)` has constant sign and size
  at least `D`. For the Airy and the Schrödinger relation this function is a quadratic polynomial.
  So the size of its derivative is at least `D` only on two half-lines, and it is monotone on each.
- *(E2).* `h(ξ₁) + h(ξ − ξ₁)` is `4π²(ξ³/4 + 3ξ(ξ₁ − ξ/2)²)` for the Airy relation, and
  `−2π(ξ²/2 + 2(ξ₁ − ξ/2)²)` for the Schrödinger relation. So `ξ₁` lies in two intervals whose
  lengths are at most a constant times `(L_max/K)^{1/2}` or `L_max^{1/2}`.
- *(E3).* The case of `A₁` or `A₂` follows from counting. For `B`, let `j` be an index with
  `L_j = L_min`, and let `i` be the other index. For every `ξ`, the `L²_τ` norm of
  `(ũ₁ ∗ ũ₂)(·, ξ)` is at most
  `∫ ‖ũ_j(·, ξ₁)‖_{L¹_τ}‖ũ_i(·, ξ − ξ₁)‖_{L²_τ} dξ₁ ≤ (2L_min)^{1/2}‖u₁‖₂‖u₂‖₂`. Integrate over
  `ξ ∈ B`.

**Checks.**

- The power `D^{−1/2}` is sharp on the line. Suppose that
  `(ξ₁, ξ₂) ↦ (ξ₁ + ξ₂, ξ₁³ + ξ₂³)` is injective on the product of the supports of `f̂` and `ĝ`.
  Changing variables gives the exact identity
  `‖W(t)f · W(t)g‖²_{L²(ℝ²)} = (12π²)^{−1}∫∫|f̂(ξ₁)|²|ĝ(ξ₂)|²|ξ₁² − ξ₂²|^{−1} dξ₁ dξ₂`.
- The term `1/λ` cannot be dropped. Let `η ≠ 0` with `η̂ ∈ C_c^∞(ℝ)`. On `𝕋`, the product of
  `η(t)e^{2πi(kx + h(k)t)}` and `η(t)` has the `L²` norm `‖η²‖₂` for every `k`, although
  `|h′(k) − h′(0)| = 12π²k²` tends to infinity.

*Needs:* §1.1; Mathlib's Tonelli theorem; Tau Ceti's `MeasureTheory.MemLp.hasSum_fourierCoeff_mul`
for the transform of a product on circles; for (E3), its `TauCeti.lintegral_Lp_lintegral_le` and
`TauCeti.lintegral_rpow_lintegral_mul_le_of_inv_add_inv_eq`.

### 2.2 The L⁴ estimates

Prove, for `1 ≤ λ ≤ ∞` and with constants that do not depend on `λ`:
- **Airy:** `‖u‖_{L⁴(ℝ × 𝕋_λ)} ≲ ‖u‖_{X^{0,1/3}}` (on the line, `exists_eLpNorm_four_sq_le`);
- **Schrödinger:** `‖u‖_{L⁴(ℝ × 𝕋_λ)} ≲ ‖u‖_{X^{0,3/8}}`.

For the Airy relation on `𝕋` see Erdoğan and Tzirakis, *Dispersive Partial Differential Equations*,
Theorem 3.18, p. 74 (proof on pp. 74–76, which is the route below for `λ = 1`). The estimate is due
to Bourgain (*Geom. Funct. Anal.* 3 (1993), 209–262, Proposition 7.15, p. 211). For `λ ≥ 1` it
follows by scaling: Colliander, Keel, Staffilani, Takaoka and Tao, *Multilinear estimates for
periodic KdV equations, and applications*, (11.1), pp. 26–27. For the Schrödinger relation on `𝕋`
see Tao, *Nonlinear Dispersive Equations*, Proposition 2.13, p. 104, and Bourgain (*Geom. Funct.
Anal.* 3 (1993), 107–156, Proposition 2.6, p. 112). On the line, Ginibre (*Séminaire Bourbaki*
796, (4.18), p. 177) has `b > 1/3` and `b > 3/8`.

Route: `‖u‖²_{L⁴} = ‖u²‖₂ ≤ Σ‖Q_{L₁}u · Q_{L₂}u‖₂`, summed over all pairs of modulation blocks. Let
`L₁ ≤ L₂`.
- *Airy.* For the output frequencies `|ξ| ≥ L₂^{1/3}`, use (E2), and for `|ξ| ≤ L₂^{1/3}` use (E3).
  Since `L₂^{1/3} ≥ 1 ≥ 1/λ`, the product is
  `≲ L₁^{1/2}L₂^{1/6}‖Q_{L₁}u‖₂‖Q_{L₂}u‖₂ = (L₁/L₂)^{1/6}·L₁^{1/3}‖Q_{L₁}u‖₂·L₂^{1/3}‖Q_{L₂}u‖₂`.
- *Schrödinger.* (E2) gives in the same way
  `(L₁/L₂)^{1/8}·L₁^{3/8}‖Q_{L₁}u‖₂·L₂^{3/8}‖Q_{L₂}u‖₂`.

Both double sums are bounded by Schur's test, so the exponents `1/3` and `3/8` are reached without
any loss.

**Checks.**

- **Free solutions of period `1`.** For finitely many coefficients `a_k` (`k ∈ ℤ`),
  `∫₀¹∫₀¹ |Σ a_k e^{2πi(kx + k²t)}|⁴ dx dt = 2(Σ|a_k|²)² − Σ|a_k|⁴`. Indeed, `k₁ + k₂ = k₃ + k₄` and
  `k₁² + k₂² = k₃² + k₄²` hold only if `{k₁, k₂} = {k₃, k₄}`. These sums are the free solutions of
  period `1` in `x`, in a time variable in which they also have period `1`. So over one period in
  this variable, their `L⁴` norm is at most `2^{1/4}‖f‖₂`. Compare Bourgain (*Geom. Funct. Anal.* 3
  (1993), 107–156, Proposition 2.1, p. 112).
- The exponents cannot be lowered. Let `φ ∈ C_c^∞(ℝ²)`, `φ ≠ 0`, and let `K → ∞`. For
  `u = φ(K³t, Kx)` and `0 ≤ b`, `‖u‖_{L⁴} = K^{−1}‖φ‖_{L⁴}`, and the Airy norm `‖u‖_{X^{0,b}}` is
  `≲ K^{3b−2}`. So `b ≥ 1/3`. For `u = φ(K²t, Kx)`, the corresponding powers are `K^{−3/4}` and
  `K^{2b−3/2}`, so `b ≥ 3/8`. For large `K` these functions also live on `ℝ × 𝕋_λ`, with the same
  powers of `K`.

*Needs:* §1.2 and §2.1; Tau Ceti's Schur test `TauCeti.lintegral_rpow_lintegral_mul_le`.

### 2.3 A bilinear estimate on the line

For the Airy relation on the line, prove for all `b₁ > 1/4` and `b₂ > 1/2`, and for Schwartz
functions `u` and `v`, that `‖uv‖_{L²(ℝ²)} ≲ ‖u‖_{X^{−1/2,b₁}}‖v‖_{X^{1/4,b₂}}`. By density this
defines the product `uv` for all `u` and `v` in these spaces.

Tao (*Multilinear weighted convolution of L² functions*, Proposition 6.2, pp. 28–30) proves this
for `b₁ = 1/2 − ε` and `b₂ = 1/2 + ε` with small `ε`. The full range also follows from Hölder's
inequality, with `u` in `L⁴_xL²_t` and `v` in `L⁴_xL^∞_t`: Bourgain (*Geom. Funct. Anal.* 3 (1993),
209–262, §10, Lemma 1, p. 254), and Kenig, Ponce and Vega (*Comm. Pure Appl. Math.* 46 (1993),
Theorem 3.7, p. 556). The route below needs no estimate for maximal functions.

Route: since the norm of `X^{−1/2,b₁}` increases with `b₁`, we may assume `1/4 < b₁ < 1/2`. Let `u`
and `v` have frequencies in the blocks `N₁` and `N₂`, and modulations in the blocks `L₁` and `L₂`.
Fix `1 − 2b₁ < θ < 1/2`. By (E1) and (E3), with `D` and `K` as in each case below, the product is
bounded by `(L₁L₂)^{(1−θ)/2}D^{−(1−θ)/2}·(L₂K)^{θ/2} = L₁^{(1−θ)/2}L₂^{1/2}D^{−(1−θ)/2}K^{θ/2}`. The
sums over `L₁` and `L₂` converge, because `(1 − θ)/2 < b₁` and `1/2 < b₂`.
- *`N₁ ≥ 8N₂`.* Take `D ~ N₁²` and `K = 2N₂`. The product is `≲ N₁^{−1+θ}N₂^{θ/2}`, while the
  weights contribute `N₁^{−1/2}N₂^{1/4}`. The quotient is at most `N₂^{θ/2−1/4}`, which sums over
  `N₂`. The sum over `N₁` is orthogonal, because the output has size about `N₁`.
- *`N₂ ≥ 8N₁`.* Take `D ~ N₂²` and `K = 2N₁`. The quotient of the two powers is
  `N₂^{−5/4+θ}N₁^{1/2+θ/2} ≤ N₂^{−3/4+3θ/2}`, which sums, because `θ < 1/2`.
- *`N₁` and `N₂` comparable, and at most `8`.* Use (E3) for the output, with `K ~ 1`. The modulation
  factor is `L_min^{1/2}`. The sum of `L_min^{1/2}L₁^{−b₁}L₂^{−b₂}` converges, because `b₁ > 0`,
  `b₂ > 1/2` and `b₁ + b₂ > 1/2`.
- *`N₁` and `N₂` comparable to `M ≥ 8`, with output `|ξ| ≥ cM`.* (E2) gives
  `L_min^{1/2}L_max^{1/4}M^{−1/4}`. The weights contribute the same power `M^{−1/2+1/4} = M^{−1/4}`,
  and the Cauchy–Schwarz inequality sums over `M`. The sum of
  `L_min^{1/2}L_max^{1/4}L₁^{−b₁}L₂^{−b₂}` converges, because `b₁ > 1/4`, `b₂ > 1/2` and
  `b₁ + b₂ > 3/4`.
- *`N₁` and `N₂` comparable to `M ≥ 8`, with output in a block `N/2 < |ξ| ≤ N ≤ cM`, where
  `N ∈ 2^ℤ`.* Here `ξ₁ + ξ₂` is small, so `|ξ₁² − ξ₂²| ~ MN`. Put `κ = NM^{1/2}`. For `κ ≤ 1`, (E3)
  for the output gives `L_min^{1/2}N^{1/2} = L_min^{1/2}M^{−1/4}κ^{1/2}`. For `κ > 1`, (E1) with
  `D ~ MN` and (E3) with `K = N` give `L₁^{(1−θ)/2}L₂^{1/2}M^{−1/4}κ^{−1/2+θ}`. Both sum over `N`,
  and the sum over `M` is as in the previous case.

**Checks.**

- The powers `−1/2` and `1/4` match, and `b₁ ≥ 1/4` is necessary. For `1 ≤ L ≤ M³`, put
  `δ = c(L/M)^{1/2}` with a small constant `c`. Let `ũ` be the indicator function of
  `|ξ − M| ≤ δ`, `|σ| ≤ L`, and let `ṽ` be that of `|ξ − M| ≤ δ`, `|σ| ≤ 1`. Then `‖uv‖₂` is
  comparable to `δ^{1/2}‖u‖₂‖v‖₂`. So the estimate requires `L^{1/4}M^{−1/4} ≲ L^{b₁}M^{−1/2+1/4}`.
  For `L = 1`, both sides are comparable.

*Needs:* §1.2 and §2.1.

### 2.4 The L⁶ estimate on the line

Let `b > 1/2`. For the Airy relation on the line, prove `‖u‖_{L⁶(ℝ²)} ≲ ‖u‖_{X^{−1/6,b}}` for every
`u ∈ X^{−1/6,b}` whose transform vanishes for `|ξ| < 1`.

Route: apply §1.3 with `q = r = 6`, `s = −1/6`, `J = ℝ` and `B = {ξ : |ξ| > 1}` to the Strichartz
estimate `‖D^{1/6}W(t)f‖_{L⁶(ℝ²)} ≲ ‖f‖₂` of DispersiveHarmonicAnalysis §8.2 (the case `θ = 2/3`).
Here `D` has symbol `2π|ξ|`, and for `|ξ| ≥ 1` the sizes of `⟨ξ⟩` and `2π|ξ|` are comparable.

**Checks.**

- The gain of `1/6` derivative is sharp. Let `f ∈ 𝓢(ℝ)`, and let `f̂` vanish near `0` and not be
  `0`. For `f_K(x) = f(Kx)` and `K ≥ 1`, `W(t)f_K = (W(K³t)f)(K·)`, so its `L⁶` norm is `K^{−2/3}`
  times that of `W(t)f`, and `‖f_K‖_{H^s}` is about `K^{s−1/2}`. The bound by `‖f_K‖_{H^s}` as
  `K → ∞` requires `s ≥ −1/6`.

*Needs:* §1.3; DispersiveHarmonicAnalysis §8.1 and §8.2.

### Examples

The acceptance examples of this layer are the exact identity for products of free solutions of the
Airy equation, the exact `L⁴` norm of free solutions of the Schrödinger equation of period `1`, and
the scaling examples that show that `1/3`, `3/8` and the gain `1/6` are sharp.

### Dependencies

Layer 1; DispersiveHarmonicAnalysis §8.1 and §8.2. From Mathlib, Tonelli's theorem. From Tau Ceti,
Schur's test, the Fourier coefficients of a product, and the inequalities of Minkowski and Young.

## Layer 3: multilinear estimates

In §3.1–§3.4 the dispersion relation is that of Airy. The estimates are stated for Schwartz
functions on the line, and for finite sums of functions `η(t)e^{2πixξ}` with `η ∈ 𝓢(ℝ)` on a
circle. They extend by density, and the extensions define the products that appear in them.

They are proved by duality. The dual function has the conjugate relation (§1.2), which for Airy is
the Airy relation itself. So one has to bound `∫∫ v₁v₂v₃ dx dt` with weights, or `∫∫ v₁v₂v₃v₄ dx dt`
in §3.3, where the points `(τ_j, ξ_j)` sum to `0`. §3.4 reduces to §3.2. In these integrals the last
function is the dual one, and all transforms `ṽ_j` may be taken nonnegative. The index `a` is always
that of the largest modulation. `L_j` is the block of the modulation of `v_j`.

### 3.1 KdV on the line

Let `s₀ > −3/4`. Prove that there is `ε₀ > 0`, depending on `s₀`, such that for `0 < ε ≤ ε₀`,
`b = 1/2 + ε`, `b′ = −1/2 + 2ε` and every `s ≥ s₀`,
`‖∂ₓ(uv)‖_{X^{s,b′}} ≲ ‖u‖_{X^{s,b}}‖v‖_{X^{s₀,b}} + ‖u‖_{X^{s₀,b}}‖v‖_{X^{s,b}}`. For `s = s₀` this
is the bilinear estimate `‖∂ₓ(uv)‖_{X^{s,b′}} ≲ ‖u‖_{X^{s,b}}‖v‖_{X^{s,b}}`, where `b′ > b − 1`
(`exists_restrictionNormSq_spaceDeriv_mul_le`). There `spaceDeriv` is the derivative `∂ₓ` of
functions of `(t, x)`.

The bilinear estimate is due to Kenig, Ponce and Vega (*J. Amer. Math. Soc.* 9 (1996), Theorem 1.1,
p. 576). Their proof (Theorem 2.2, p. 579, and Corollary 2.7, p. 586) covers `−3/4 < s < −1/2` and
`s = 0`. Since `⟨ξ₁ + ξ₂⟩ ≲ ⟨ξ₁⟩⟨ξ₂⟩`, the estimate for one `s` implies it for every larger `s`
(Ginibre, *Séminaire Bourbaki* 796, p. 182). See also Tao, *Nonlinear Dispersive Equations*, (4.19),
p. 209. Linares and Ponce, *Introduction to Nonlinear Dispersive Equations*, Corollary 7.4, p. 177,
states the estimate with `b′ = b − 1` for all `1/2 < b ≤ 3/4` and `s > −3/4`. For `s < 0` this is
false for `b > 3/4 + s/3`, by §3.6.

Route: since `⟨ξ⟩^{s−s₀} ≲ ⟨ξ₁⟩^{s−s₀} + ⟨ξ₂⟩^{s−s₀}`, it is enough to treat `s = s₀`. The estimate
for `s = 0` implies, in the same way, the one for `s > 0`. So let `−3/4 < s ≤ 0` and put `p = −s`.
Use frequency blocks `N_j ∈ 2^ℤ`, where `N₃` is the block of the dual function. The weight is
`≲ N₃⟨N₃⟩^{−p}⟨N₁⟩^p⟨N₂⟩^p·L₁^{−1/2−ε}L₂^{−1/2−ε}L₃^{−1/2+2ε}`. By the resonance identity
`L_a ≳ max(1, N₁N₂N₃)`. Let `j` and `k` be the other two indices. Bound the integral by the `L²`
norm of `v_a` and that of the projection of `v_jv_k` to the block `N_a`, by (E1)–(E3). (E3) gives
the factor `min(L_j, L_k)^{1/2} ≤ (L_jL_k)^{1/4}`, and (E1) gives `(L_jL_k)^{1/2}`. Whenever the
dual function is not `v_a` and (E1) is used, the sum over `L₃ ≤ L_a` costs the factor `L_a^{2ε}`. If
`ε` is small, the sums over the modulations leave the bounds below. In each case the two largest
frequency blocks are comparable to some `N`, and the Cauchy–Schwarz inequality sums over `N`.
- *All blocks comparable to `N`.* For `N ≤ 1`, (E3) gives `N·N^{1/2}`. For `N ≥ 1`, (E2) gives
  `min(L_j, L_k)^{1/2}max(L_j, L_k)^{1/4}N^{−1/4} ≤ (L_jL_k)^{3/8}N^{−1/4}`, and `L_a ≳ N³`. The
  total is `N^{1+p−1/4−3/2+6ε} = N^{p−3/4+6ε}`. **This case requires `s > −3/4`.**
- *Low output: `N₃ ≪ N`, with `N₁` and `N₂` comparable to `N`.* For `N ≤ 1`, (E3) with `K = N₃`
  gives `N₃^{3/2}`. Let `N ≥ 1`. Let `A = max(1, N²N₃)` be the lower bound for `L_a`.
  - `a = 3`: (E1) with `D ~ NN₃`. The total is
    `N₃⟨N₃⟩^{−p}N^{2p}A^{−1/2+2ε}(NN₃)^{−1/2}`.
  - `a ∈ {1, 2}`: (E1) with `D ~ N²`. The total is `N₃⟨N₃⟩^{−p}N^{2p}A^{−1/2+ε}N^{−1}`.

  Both sum over `N₃`, and the sum is bounded in `N`, since `2p < 3/2`. For `N₃ ≤ N^{−2}` they are at
  most `N₃^{1/2}N^{2p−1/2}` and `N₃N^{2p−1}`.
- *Low input: `N₂ ≪ N`, with `N₁` and `N₃` comparable to `N`, or the same with `N₁` and `N₂`
  exchanged.* The weight in the frequencies is `≲ N⟨N₂⟩^p`. For `N ≤ 1`, (E3) with `K = N₂` gives
  `NN₂^{1/2}`. Let `N ≥ 1`. For `N₂ ≤ N^{−2}`, (E3) gives `NN₂^{1/2}`, which sums over `N₂`. Let
  `N₂ ≥ N^{−2}`, so that `L_a ≳ N²N₂`.
  - `a ≠ 2`: (E1) with `D ~ N²` gives `N⟨N₂⟩^pN^{−1}(N²N₂)^{−1/2+2ε}`. This sums over `N₂ ≤ 1`, and
    for `N₂ > 1` it is `N₂^{p−1/2+2ε}N^{−1+4ε}`.
  - `a = 2` and `N₂ ≥ 1`: (E1) with `D ~ NN₂` gives
    `NN₂^p(N²N₂)^{−1/2+ε}(NN₂)^{−1/2} = N₂^{p−1+ε}N^{−1/2+2ε}`.
  - `a = 2` and `N^{−1/2} ≤ N₂ ≤ 1`: use (E1) with `D ~ NN₂` for `L₃ ≤ NN₂²`, and (E3) with `K = N₂`
    and `min(L₁, L₃) ≤ L₁` for `L₃ > NN₂²`. The sum over `L₃` is `≲ (NN₂²)^{2ε}(NN₂)^{−1/2}`, and
    the sum over `L₂` is `≲ (N²N₂)^{−1/2−ε}`. The total is `N^{−1/2}N₂^{−1+3ε}`, which sums over
    `N₂ ≥ N^{−1/2}` to at most a constant times `N^{−3ε/2}`.
  - `a = 2` and `N^{−2} ≤ N₂ ≤ N^{−1/2}`: (E3) with `K = N₂` gives
    `N(N²N₂)^{−1/2−ε}N₂^{1/2} = (N²N₂)^{−ε}`, which sums over `N₂ ≥ N^{−2}`. **This case requires
    `b > 1/2`.**

**Checks.**

- The first case is sharp. By §3.6, the estimate requires `s ≥ 3b′ + 3/4`. For `b′ = −1/2 + 2ε` this
  is `p − 3/4 + 6ε ≤ 0`, the condition that the first case gives.
- The last case is sharp. By §3.6, the estimate requires `b > 1/2` for every `s`. For `ε = 0` the
  last case has about `log N` terms of size `1`.

*Needs:* §1.2 and §2.1.

### 3.2 KdV on circles

Let `s ≥ −1/2`, and let `u` and `v` have mean zero at every time. Prove the following.
- **Long circles.** For `1 ≤ λ < ∞`, `‖∂ₓ(uv)‖_{Z^s}` is at most a constant times
  `(1 + log λ)^{1/2}(‖u‖_{Y^s}‖v‖_{Y^{−1/2}} + ‖u‖_{Y^{−1/2}}‖v‖_{Y^s})`. The constant depends on
  `s` but not on `λ`.
- **The unit circle.** For `λ = 1`, `‖∂ₓ(uv)‖_{Z^s}` is at most a constant times the sum of
  `‖u‖_{X^{s,β}}‖v‖_{X^{−1/2,γ}} + ‖u‖_{X^{−1/2,β}}‖v‖_{X^{s,γ}}` over `(β, γ) = (1/2, 1/3)` and
  `(β, γ) = (1/3, 1/2)`. So one of the two factors always needs only `1/3`.

For `λ = 1` and the norm of `X^{s,−1/2}`, see Kenig, Ponce and Vega (1996), Lemmas 5.2 and 5.3, pp.
595–596, which include `s = −1/2` although their Theorem 1.2, p. 576, does not, and Tao,
*Multilinear weighted convolution of L² functions*, Corollary 6.5, p. 32. For the norm of
`L²_ξL¹_τ`, see Colliander, Keel, Staffilani, Takaoka and Tao, *Multilinear estimates for periodic
KdV equations, and applications*, (9.2), pp. 22–24. Erdoğan and Tzirakis, Theorem 3.19, p. 76, prove
the second bound for `s > −1/2` with all norms of order `s`. The exponent `1/3` gives the factor
`T^θ` of §4.4. Bourgain (*Geom. Funct. Anal.* 3 (1993), 209–262, (7.91)–(7.94), p. 221) gains
`T^{1/12}` in this way for integers `s ≥ 0`. But Tao, *Nonlinear Dispersive Equations*, p. 211, says
that no power of `T` is gained on the circle.

For `λ > 1`, Colliander, Keel, Staffilani, Takaoka and Tao, *Sharp global well-posedness*,
Proposition 3, p. 27, has `λ^{0+}` in place of the logarithm. The proof there is incomplete when
some frequency is less than `1`. In Case 3 on p. 28, the constant `C(N, λ)` of (7.27), p. 25, is at
most a multiple of `λ^{−1/4}` only for `N ≳ λ²`. On pp. 29–30, (7.46) does not allow the weight
`(⟨ξ⟩⟨ξ₁⟩⟨ξ₂⟩)^{1/2}` to be cancelled. The route below treats these frequencies separately. Its
third step has the cases of pp. 29–32 there and the same set `Ω(ξ)`, with a different bound for it.

Route: as in §3.1, it is enough to treat `s = −1/2`. Let `ξ = ξ₁ + ξ₂` be the output frequency. No
frequency is `0`, so on `𝕋_λ` all of them have size at least `1/λ`. Let `ω = ω(ξ₁, ξ₂)` be the
weight `|ξ|⟨ξ⟩^{−1/2}⟨ξ₁⟩^{1/2}⟨ξ₂⟩^{1/2}`, and put `M = |ξξ₁ξ₂|`. By the resonance identity
`⟨σ_a⟩ ≳ 1 + M`. The bounds are for the norm of `X^{s,−1/2}` in the first two steps, and for that of
`L²_ξL¹_τ` in the last one.
1. *`ω ≲ (1 + M)^{1/2}`.* This holds when `|ξ₁|` and `|ξ₂|` are at least `1`, whatever `ξ` is,
   because then `⟨ξ_j⟩ ≲ |ξ_j|`, and `|ξ|⟨ξ⟩^{−1/2} ≤ |ξ|^{1/2}`. It also holds when all the
   frequencies are bounded, because then `ω ≲ 1`. In these regions put the function with the largest
   modulation, multiplied by `⟨σ_a⟩^{1/2}`, in `L²`, and the two others in `L⁴`, by §2.2. For
   `λ = 1` these are all the regions.
2. *One low input.* Otherwise one input, say the second, has `|ξ₂| < 1`, and the other two
   frequencies have size comparable to some `N ≥ 2`. Here `ω ≲ N`. Use blocks `1/λ ≤ N₂ ≤ 1` for
   `ξ₂`. Let `L` be the larger of the two modulations other than `L_a`. The sum over the smaller one
   costs at most `1 + log L`, and the sum over `L_a` gives `(1 + N²N₂)^{−1/2}`. For
   `N₂ ≤ N^{−2}`, (E3) with `K = N₂` gives `NN₂^{1/2}`, which sums. Let `N₂ > N^{−2}`.
   - If `a ≠ 2`, (E1) with `D ~ N²` and (E3) with `K = N₂` bound the sum over the modulations by
     `N₂^{−1/2}Σ_L (1 + log L)L^{−1/2}min(L/N² + 1/λ, N₂)^{1/2}`. This is at most a constant times
     `(N²N₂)^{−1/2}(1 + log(N²N₂))² + (λN₂)^{−1/2}`, and the sum over `N₂` is bounded.
   - If `a = 2`, (E3) with `K = N₂` gives a bounded factor for each `N₂`. There are `≲ 1 + log λ`
     sizes `N₂`, and the Cauchy–Schwarz inequality for the corresponding parts of the second input
     gives `(1 + log λ)^{1/2}`. This is the only place where the norm of `X^{s,−1/2}` needs the
     logarithm.
3. *The norm of `L²_ξL¹_τ`.* Let `σ` be the modulation of the output.
   - Where it is not the largest, write `⟨σ⟩^{−1} = ⟨σ⟩^{−3/5}⟨σ⟩^{−2/5}` and use the Cauchy–Schwarz
     inequality in `τ`. Then repeat the first two steps with the weight `⟨σ⟩^{−2/5}` for the dual
     function. Since `1/3 < 2/5`, the first step does not change. In the second step, the powers of
     `L` and `N²N₂` change, but all sums still converge.
   - Let it be the largest, and let `δ > 0` be a small constant. Where
     `⟨σ₁⟩ ≥ (1 + M)^δ`, use
     `⟨σ⟩^{−1} ≲ ⟨σ⟩^{−1/2−δ²}(1 + M)^{−1/2}⟨σ₁⟩^δ` and the Cauchy–Schwarz inequality in `τ`. Then
     repeat the first two steps for `a = 3`, with the first input in `X^{s,1/2−δ}`. Where
     `⟨σ₂⟩ ≥ (1 + M)^δ`, exchange the two inputs.
   - In the rest of this region, `σ` is in the set `Ω(ξ)` of all `σ` with
     `|σ + 12π²ξξ₁ξ₂| ≤ C(1 + |ξξ₁ξ₂|)^δ` for some nonzero `ξ₁, ξ₂ ∈ Ξ_λ` with sum `ξ`. For `Q ≥ 1`
     the numbers `ξ₁` for which `|ξξ₁ξ₂|` is comparable to `Q` lie in boundedly many intervals of
     total length `≲ (Q/|ξ|)^{1/2} ≤ (λQ)^{1/2}`. So there are `≲ 1 + λ^{3/2}Q^{1/2}` of them, and
     `∫_{Ω(ξ)}⟨σ⟩^{−1} dσ ≲ Σ_Q min(1, (1 + λ^{3/2}Q^{1/2})Q^{δ−1}) ≲ 1 + log λ`. The Cauchy–Schwarz
     inequality in `τ` leaves the part of the norm of `X^{s,−1/2}` with `a = 3`, which needs no
     logarithm.

**Checks.**

- For `s = −1/2`, `ω` and `M^{1/2}` are comparable when all frequencies are at least `1`. So the
  derivative uses up the whole gain from the largest modulation, and the estimate rests on the
  exponent `1/3 < 1/2` of §2.2.
- The power `1/2` of `1 + log λ` is sharp, by an example in §3.6. The bound `ω ≲ (1 + M)^{1/2}`
  fails for one low input: for `ξ₂ = 1/λ` and `ξ₁ = N`, where `1 ≤ N² ≤ λ`, `M` is bounded, but `ω`
  is comparable to `N`.

*Needs:* §1.2, §1.6, §2.1, §2.2 and §3.1 (its reduction in `s`).

### 3.3 mKdV on the line

Let `s ≥ 1/4`, `b > 1/2` and `b′ < −1/4`. Prove that `‖∂ₓ(u₁u₂u₃)‖_{X^{s,b′}}` is at most a
constant times the sum of `‖u_j‖_{X^{s,b}}∏_{k≠j}‖u_k‖_{X^{1/4,b}}` over `j ∈ {1, 2, 3}`.

Tao, *Multilinear weighted convolution of L² functions*, Corollary 6.3, p. 30, has the case
`s = 1/4`, `b = 1/2 + ε` and `b′ = −1/2 + ε`. Kenig, Ponce and Vega solved the equation for
`s ≥ 1/4` without these spaces (*Comm. Pure Appl. Math.* 46 (1993), Theorem 2.4, pp. 538–539).

Route: we may assume that `|ξ₁|` is the largest of the three input frequencies. The output frequency
`ξ` then satisfies `|ξ| ≤ 3|ξ₁|`, so `|ξ|⟨ξ⟩^s⟨ξ₁⟩^{−s} ≲ ⟨ξ⟩^{1/2}⟨ξ₁⟩^{1/2}`. So the weight
`⟨ξ⟩^s⟨ξ₁⟩^{−s}` of the norms and the derivative leave `⟨ξ⟩^{1/2}` on the dual function `v₄` and
`⟨ξ₁⟩^{1/2}` on `v₁`. The integral is at most `‖v₄v₂‖₂‖v₁v₃‖₂`. Apply §2.3 to both products, with
`v₂` and `v₃` in `X^{1/4,b}`. For the first product take `b₁ = −b′ > 1/4`, and for the second
`b₁ = b`.

**Checks.**

- Let all frequencies be comparable to `N`. Each application of §2.3 gains `N^{−1/4}`, the
  derivative costs `N`, and the weights of `v₂` and `v₃` give `N^{−2s}`. The product `N^{1/2−2s}` is
  bounded exactly for `s ≥ 1/4`. In the example of §3.6, too, all frequencies have size about `N`.

*Needs:* §1.2 and §2.3.

### 3.4 Renormalized mKdV on the circle

For functions on `𝕋` or `ℝ × 𝕋`, let `P_{≠0}` be the projection to the nonzero frequencies, so
`P_{≠0}u = u − ∫_𝕋 u dx`. Put `ℛ(w₁, w₂, w₃) = P_{≠0}(P_{≠0}(w₁w₂)·∂ₓw₃)`. For smooth `w` the
function `(w² − ∫_𝕋 w²)∂ₓw` has mean zero, so it is `ℛ(w, w, w)`, and the nonlinearity of the
renormalized equation is `6μℛ(w, w, w)`. Let `s ≥ 1/2`. Prove the following.
- **Products.** `‖w₁w₂‖_{X^{s−1,1/2}} ≲ ‖w₁‖_{Y^s}‖w₂‖_{Y^{1/2}} + ‖w₁‖_{Y^{1/2}}‖w₂‖_{Y^s}`.
- **The estimate.** `‖ℛ(w₁, w₂, w₃)‖_{Z^s}` is at most a constant times the sum of
  `‖w_j‖_{Y^s}∏_{i≠j}‖w_i‖_{Y^{1/2}}` over `j ∈ {1, 2, 3}`.
- **Short times.** Let `η ∈ C_c^∞(ℝ)` and `0 < T ≤ 1`. Then `‖ℛ(η_T w₁, η_T w₂, η_T w₃)‖_{Z^s}` is
  at most `T^{1/12}` times such a bound, with a constant that also depends on `η`.

Colliander, Keel, Staffilani, Takaoka and Tao, *Multilinear estimates for periodic KdV equations,
and applications*, Theorem 1, (1.4), and Proposition 1, (1.5), p. 3, for `k = 2`, with the proofs on
pp. 10–12, 15 and 21–24. For the renormalized equation, see Bourgain (*Geom. Funct. Anal.* 3 (1993),
209–262, (8.11), p. 224) and Tao, *Nonlinear Dispersive Equations*, (4.20), p. 209, for `μ = 1`.
Bourgain sketches the local theory for `s ≥ 1/2` (Proposition 8.45, p. 228).

Route:
- *Products.* As in §3.1, it is enough to treat `s = 1/2`. For the output,
  `σ = σ₁ + σ₂ − 12π²ξξ₁ξ₂`, so `⟨σ⟩^{1/2} ≲ ⟨σ₁⟩^{1/2} + ⟨σ₂⟩^{1/2} + |ξξ₁ξ₂|^{1/2}`. Let
  `ṽ_j = |w̃_j|`. For the last term, `⟨ξ⟩^{−1/2}|ξξ₁ξ₂|^{1/2} ≤ ⟨ξ₁⟩^{1/2}⟨ξ₂⟩^{1/2}`. Put both
  factors in `L⁴`, by §2.2. For the first term, the function with transform `⟨σ₁⟩^{1/2}ṽ₁` is in
  `L²_tH^{1/2}`, and `v₂` is in `L^∞_tH^{1/2}` (§1.6). Use
  `‖fg‖_{H^{−1/2}} ≲ ‖f‖_{H^{1/2}}‖g‖_{H^{1/2}}` (§1.1). The second term is the same.
- *The estimate.* At nonzero frequencies `⟨ξ⟩^s ≲ |ξ|⟨ξ⟩^{s−1}`. So the norm of `ℛ(w₁, w₂, w₃)` in
  `Z^s` is at most a constant times that of `∂ₓ(uv)` in `Z^{s−1}`, where `u = P_{≠0}(w₁w₂)` and
  `v = ∂ₓw₃` have mean zero. Apply the second bound of §3.2 with `s − 1` in place of `s`. For the
  norms of `u` in `X^{s−1,1/2}` and `X^{−1/2,1/2}` use the bound for products, for `s` and for
  `1/2`. For those of `v` use `‖∂ₓw₃‖_{X^{r−1,b}} ≤ 2π‖w₃‖_{X^{r,b}}`. **This step requires
  `s − 1 ≥ −1/2`.**
- *Short times.* Let `ζ ∈ C_c^∞(ℝ)` equal `1` on the support of `η`. With `η_T w_j` in place of
  `w_j`, `u = ζ_T u` and `v = ζ_T v`. In each term of the second bound of §3.2, one of the two norms
  has `b = 1/3`. If it is that of `u`, §1.4 gives `‖ζ_T u‖_{X^{r,1/3}} ≲ T^{1/12}‖u‖_{X^{r,5/12}}`
  for `r ∈ {s − 1, −1/2}`, and the same holds for `v`. By §1.6, `‖η_T w_j‖_{Y^r} ≲ ‖w_j‖_{Y^r}` for
  `r ∈ {s, 1/2}`. Here `s` cannot be reduced to `1/2` as in §3.1. That reduction replaces the
  transforms by their absolute values, and the functions then no longer vanish outside a short time
  interval.

**Checks.**

- For `w = a·cos(2πNx)`, `w² − ∫_𝕋 w² = (a²/2)cos(4πNx)`, and `(w² − ∫_𝕋 w²)∂ₓw` is
  `(πNa³/2)(sin(2πNx) − sin(6πNx))`. The first term has the frequency of `w`, and the
  renormalization does not cancel it. It is the reason for the condition `s ≥ 1/2` (§3.6 and §8.6).
- Without the renormalization, the nonlinearity contains `6μ(∫_𝕋 w²)∂ₓw`. For a function of fixed
  `L²` norm, this term loses a whole derivative. By §3.6, no estimate of this kind holds for it, for
  any `s`.

*Needs:* §§1.1, 1.4 and 1.6, §2.2, §3.1 (its reduction in `s`) and §3.2.

### 3.5 The cubic Schrödinger nonlinearity

Let `1 ≤ λ ≤ ∞` and `s ≥ 0`, and let `X^{s,b}` be the spaces for the Schrödinger relation. Prove
that `‖u₁ū₂u₃‖_{X^{s,−3/8}}` is at most a constant, independent of `λ`, times the sum of
`‖u_j‖_{X^{s,3/8}}∏_{k≠j}‖u_k‖_{X^{0,3/8}}` over `j ∈ {1, 2, 3}`.

Erdoğan and Tzirakis, Proposition 3.26, pp. 91–92, on `𝕋`. Ginibre, *Séminaire Bourbaki* 796,
(5.1), p. 178, for `s = 0` on `𝕋`.

Route: `⟨ξ⟩^s ≲ Σ_j ⟨ξ_j⟩^s`. So it is enough to treat `s = 0`, where the estimate follows by
duality from Hölder's inequality and §2.2. The complex conjugate `ū₂` has the same `L⁴` norm as
`u₂`.

*Needs:* §1.2 and §2.2.

### 3.6 Failure below the thresholds

Prove the following for all real `s`, `b` and `b′`. Each estimate is understood to hold with one
constant for all Schwartz functions on the line, and on circles for all finite sums of functions
`η(t)e^{2πixξ}` with `η ∈ 𝓢(ℝ)`.
- **KdV on the line.** If `‖∂ₓ(uv)‖_{X^{s,b′}} ≲ ‖u‖_{X^{s,b}}‖v‖_{X^{s,b}}`, then `b > 1/2` and
  `s ≥ 3b′ + 3/4`. So for `s ≤ −3/4` and every `b`, the estimate with `b′ = b − 1` fails
  (`exists_lt_restrictionNormSq_spaceDeriv_mul`).
- **KdV on circles.** If `‖∂ₓ(uv)‖_{X^{s,b′}} ≲ ‖u‖_{X^{s,b}}‖v‖_{X^{s,b}}` on `ℝ × 𝕋` for functions
  with mean zero, then `b ≥ 1/2`, `b′ ≤ −1/2` and `s ≥ b′`. So for `b′ = b − 1` one must have
  `b = 1/2` and `s ≥ −1/2`. Without the condition on the mean, the estimate fails for all `s`, `b`
  and `b′`. In §3.2, the factor `(1 + log λ)^{1/2}` cannot be replaced by a smaller power of
  `1 + log λ`.
- **mKdV.** If `‖∂ₓ(u₁u₂u₃)‖_{X^{s,b′}} ≲ ∏‖u_j‖_{X^{s,b}}` on the line, then `s ≥ 1/4`. If
  `‖ℛ(w₁, w₂, w₃)‖_{X^{s,b′}} ≲ ∏‖w_j‖_{X^{s,b}}` on `ℝ × 𝕋`, then `s ≥ 1/2`. With `∂ₓ(w₁w₂w₃)` in
  place of `ℛ(w₁, w₂, w₃)`, the estimate on `ℝ × 𝕋` fails for all `s`, `b` and `b′`.
- **NLS.** If `‖u₁ū₂u₃‖_{X^{s,b′}} ≲ ∏‖u_j‖_{X^{s,b}}` on `ℝ²` or on `ℝ × 𝕋`, then `s ≥ 0`.

The failure of the estimates for KdV is due to Kenig, Ponce and Vega (1996): Theorem 1.3, p. 576,
with its proof on pp. 591–592, for `s < −3/4` on the line, and Lemma 6.1, pp. 598–599, and Theorem
1.4, p. 576, with its proof on pp. 599–600, on the circle. Nakanishi, Takaoka and Tsutsumi, Theorem
1 (i), p. 571, treat `s = −3/4`. The first example below is different from theirs, and covers all
`b ≤ 1/2` at once. For mKdV, see Kenig, Ponce and Vega (1996), Theorem 1.7, p. 577, with its proof
on pp. 592–593, on the line. Their Theorem 1.8, p. 577, with its proof on pp. 600–601, concerns
`∂ₓ(w₁w₂w₃)` on the circle, without the renormalization.

Route: let `N → ∞`. Let `ψ ∈ C_c^∞(ℝ)` be even with `0 ≤ ψ ≤ 1`, with `ψ = 1` on `[−1, 1]` and
`ψ = 0` outside `[−2, 2]`. Let `ℓ_N(ξ) = h(N) + h′(N)(ξ − N)` be the tangent line at `N`. The
function `u` with `ũ(τ, ξ) = ψ(N^{1/2}(ξ − N))ψ(τ − ℓ_N(ξ))` is the **block** at `N`. Since
`h − ℓ_N = O(1)` for `|ξ − N| ≤ 2N^{−1/2}`, its modulations are bounded, and its norm in `X^{s,b}`
is comparable to `N^{s−1/4}` for every `b`.
- *KdV on the line, `b > 1/2`.* Suppose that the estimate holds with `b ≤ 1/2`. Let `u` be the block
  at `N`, and let `ṽ(τ, ξ) = g(ξ)ψ(τ − h′(N)ξ)`. Here `g` is smooth and supported in
  `[N^{−2}, N^{−1/2}/2]`, with `0 ≤ g ≤ ξ^{−2b}`, and `g = ξ^{−2b}` on `[2N^{−2}, N^{−1/2}/4]`. Put
  `P = ∫g dξ`. On the support of `ṽ`, `⟨σ⟩` is comparable to `N²ξ`. So
  `‖v‖²_{X^{s,b}} ≲ N^{4b}∫g²ξ^{2b} dξ ≤ N^{4b}P`. The convolution `(ũ ∗ ṽ)(τ, ξ)` is
  `(ψ ∗ ψ)(τ − ℓ_N(ξ))` times `∫ψ(N^{1/2}(ξ − N − ζ))g(ζ) dζ`, and this integral is `P` for
  `|ξ − N| ≤ N^{−1/2}/2`. So the norm of `∂ₓ(uv)` in `X^{s,b′}` is `≳ N^{1+s−1/4}P` for every `b′`,
  and the estimate gives `N^{2−4b}P ≲ 1`. But `N^{2−4b}P` is at least the integral of `y^{−2b}` over
  `[2, N^{3/2}/4]`, which is unbounded for `b ≤ 1/2`.
- *KdV on the line, `s ≥ 3b′ + 3/4`.* Let `u = v` be the block at `N`. Then `ũ ∗ ũ ≳ N^{−1/2}` for
  `|ξ − 2N| ≤ N^{−1/2}/2` and `|τ − 2h(N) − h′(N)(ξ − 2N)| ≤ 1`. There `|σ|` is comparable to
  `|2h(N) − h(2N)| = 24π²N³`. So the estimate gives `N^{1+s+3b′}N^{−1/2}N^{−1/4} ≲ N^{2s−1/2}`.
- *The logarithm on long circles.* Let `b = 1/2`, `b′ = −1/2` and `λ = 4N²`, and restrict the
  transforms in the first example to `ξ ∈ Ξ_λ`. The functions have mean zero, the estimates above do
  not change, and `P` is comparable to `log N`. The norms of `u` and `v` in `Y^s` are
  `≲ N^{s−1/4}` and `≲ N(log N)^{1/2}`. So the constant in §3.2 is
  `≳ N^{s+3/4}log N/(N^{s+3/4}(log N)^{1/2}) = (log N)^{1/2}`.
- *KdV on `𝕋`.* Use functions `η(t)e^{2πi(kx + ωt)}` with a fixed `η ∈ 𝓢(ℝ)`, `η ≠ 0`. Their norm in
  `X^{s,b}` is comparable to `⟨k⟩^s⟨ω − h(k)⟩^b`.
  - Let both functions have `ω = h(k)`, for `k = N + 1` and `k = −N`. Their product has `k = 1` and
    modulation of size about `N²`. So `N^{2b′} ≲ N^{2s}`.
  - Let the first function have `k = 1` and `ω = h(N + 1) − h(N)`, and let the second have `k = N`
    and `ω = h(N)`. The modulation of the first has size about `N²`, and that of the product is
    bounded. So `N^{1+s} ≲ N^{2b+s}`.
  - Let both functions have `ω = h(k)`, for `k = 1` and `k = N`. Their product has `k = N + 1` and
    modulation of size about `N²`. So `N^{1+s+2b′} ≲ N^s`.
  - Without the condition on the mean, take `k = 0` and `k = N`, both with `ω = h(k)`. This gives
    `N^{1+s} ≲ N^s`.
- *mKdV on the line.* Take the block at `N` for `u₁` and `u₂`, and for `u₃` the function whose
  transform is that of the block at `N`, reflected at the origin. Since `h′` is even, the
  convolution of the three transforms is `≳ N^{−1}` on a set near `ξ = N` of width about
  `N^{−1/2}` in `ξ` and `1` in `τ`, where the modulations are bounded. So
  `N^{1+s}N^{−1}N^{−1/4} ≲ N^{3s−3/4}`, that is, `s ≥ 1/4`.
- *mKdV on `𝕋`.* Take `w₁ = w₂ = η(t)e^{2πi(Nx + h(N)t)}` and `w₃ = w̄₁`. Then `ℛ(w₁, w₂, w₃)` is
  `−2πiN·η|η|²·e^{2πi(Nx + h(N)t)}`, so `N^{1+s} ≲ N^{3s}`. For `∂ₓ(w₁w₂w₃)`, take such functions at
  the frequencies `N`, `1` and `−1`. This gives `N^{1+s} ≲ N^s`.
- *NLS.* On `𝕋`, take `η(t)e^{2πi(Nx − 2πN²t)}` for all three functions. On the line, take for all
  three a fixed function in `𝓢(ℝ²)`, boosted to frequency `N` by the Galilean transformation. This
  preserves modulations. Both give `N^s ≲ N^{3s}`.

**Checks.**

- The two conditions for KdV on the line are compatible with §3.1. There `b = 1/2 + ε` and
  `b′ = −1/2 + 2ε`, and `s ≥ 3b′ + 3/4` is `s ≥ −3/4 + 6ε`. If `b > 1/2` and `b′ ≥ b − 1`, the
  second condition forces `s > −3/4`.

*Needs:* §1.2, §1.6, §3.2 (its statement) and §3.4 (the map `ℛ`); NonlinearSchrodingerEquations §2.2
for the Galilean transformation; the resonance identities in the Conventions.

### Examples

The acceptance examples of this layer are the two examples of §3.6 for KdV on the line, the one on
long circles that shows that the logarithm of §3.2 is needed, and the renormalized nonlinearity of a
single cosine.

### Dependencies

Layers 1 and 2; NonlinearSchrodingerEquations §2.2.

## Layer 4: local well-posedness

### 4.1 A multilinear fixed-point theorem

Let `D` and `X` be Banach spaces over `ℝ`. Let `S : D → X` be linear with `‖Sf‖ ≤ A‖f‖`, where
`A > 0`. Let `k ≥ 2`, and let `Φ : X^k → X` be `k`-linear over `ℝ` with
`‖Φ(x₁, …, x_k)‖ ≤ B‖x₁‖⋯‖x_k‖`. Let `r > 0` satisfy `kB(2Ar)^{k−1} ≤ 1/2`. Prove the following.
- **Existence.** For `‖f‖ ≤ r` there is exactly one `x ∈ X` with `‖x‖ ≤ 2Ar` and
  `x = Sf + Φ(x, …, x)`. If `y` is the solution for `g`, then `‖x − y‖ ≤ 2A‖f − g‖`. In particular
  `‖x‖ ≤ 2A‖f‖`.
- **Analytic dependence.** The map `f ↦ x` is analytic on the open ball `‖f‖ < r`.
- **Persistence.** Let `X′` be a Banach space that is continuously included in `X`. Suppose that `Φ`
  maps `(X′)^k` to `X′`, and that for `x₁, …, x_k ∈ X′` the norm of `Φ(x₁, …, x_k)` in `X′` is at
  most `B′` times the sum of `‖x_j‖_{X′}∏_{i≠j}‖x_i‖_X` over `j`. If `Sf ∈ X′` and
  `kB′(2Ar)^{k−1} ≤ 1/2`, then `x ∈ X′` and `‖x‖_{X′} ≤ 2‖Sf‖_{X′}`.

See Tao, *Nonlinear Dispersive Equations*, Proposition 1.38, p. 45, and Exercise 1.51, p. 48, where
the radius `ε` should be `(2kC₀C₁)^{−1/(k−1)}`. The radius printed there, `(2kC₀C₁)^{−1}`, is too
large if `k ≥ 3` and `2kC₀C₁ < 1`. Linares and Ponce use the implicit function theorem in this way
in Corollary 5.6, pp. 109–110. IncompressibleFluids §5.1 (M16) is the existence part for a bilinear
`Φ` with a sharper smallness condition.

Route: the map `x ↦ Sf + Φ(x, …, x)` sends the closed ball of radius `2Ar` into itself, since
`B(2Ar)^k ≤ Ar/k`. Replace the arguments of `Φ` one at a time. This shows that the map is a
contraction with constant `1/2`.
- *Analytic dependence.* Let `F(f, x) = x − Sf − Φ(x, …, x)`. At a solution, its derivative in `x`
  differs from the identity by an operator of norm at most `1/2`. So it is invertible, and the
  analytic implicit function theorem gives an analytic solution near it. For `‖f‖ < r` the solution
  `x` has norm less than `2Ar`. So near `f` the analytic solution stays in the ball, and it is the
  one above.
- *Persistence.* Iterate from `x₀ = 0`. Induction gives `‖x_n‖_{X′} ≤ 2‖Sf‖_{X′}`. The differences
  `d_n = x_{n+1} − x_n` satisfy `‖d_n‖_X ≤ 2^{−n}‖Sf‖_X` and
  `‖d_n‖_{X′} ≤ ½‖d_{n−1}‖_{X′} + C‖d_{n−1}‖_X`, so `Σ‖d_n‖_{X′}` converges.

**Checks.**

- For `D = X = ℝ`, `S` the identity and `Φ(x, y) = Bxy`, the equation `x = f + Bx²` has the solution
  `x = (1 − (1 − 4Bf)^{1/2})/(2B)` for `f ≤ 1/(4B)`. The theorem applies for `|f| ≤ 1/(8B)`. At
  `f = 1/(4B)` the solution is not differentiable in `f`, so some smallness is needed.

*Needs:* Mathlib's `ContractingWith` and continuous multilinear maps
(`ContinuousMultilinearMap.norm_image_sub_le`, `ContinuousMultilinearMap.analyticOnNhd`); Tau Ceti's
`HasStrictFDerivAt.analyticAt_implicitFunctionOfProdDomain`.

### 4.2 Nonlinear equations in restriction spaces

Let `h`, `w` and `H` be as in §1.2. Let `𝒳 = X^{w,b}_h` and `𝒵 = X^{w,b−1}_h` with `b > 1/2`, or let
`𝒳 = Y^w` and `𝒵 = Z^w`. In both cases `η𝒟` maps `𝒵` to `𝒳` for `η ∈ 𝓢(ℝ)` (§1.5 and §1.6). For
`F ∈ 𝒵` put `(𝒟_{t₀}F)(t) = (𝒟F)(t) − U_h(t − t₀)(𝒟F)(t₀)`, which is the integral
`∫ U_h(t − t′)F(t′) dt′` from `t₀` to `t` when `F ∈ X^{w,0}_h`. Let `k ≥ 2`, and let
`𝒩 : 𝒳^k → 𝒵` be bounded and `k`-linear over `ℝ`, with two properties.
- **(N1)** `𝒩` commutes with translations in time. If one argument is multiplied by a real function
  `χ(t)` with `χ ∈ C_c^∞(ℝ)`, then so is the value of `𝒩`.
- **(N2)** There is `θ > 0` such that for every real `η ∈ C_c^∞(ℝ)` and `0 < T ≤ 1`,
  `‖𝒩(η_T u₁, …, η_T u_k)‖_𝒵 ≤ CT^θ‖u₁‖_𝒳⋯‖u_k‖_𝒳`, where `C` depends on `η` but not on `T`.

Write `𝒩(u) = 𝒩(u, …, u)`. Let `I` be an interval with nonempty interior. A function `u : I → H` is
a **solution** on `I` of the equation with the group `U_h` and the nonlinearity `𝒩` if the following
holds for every compact interval `J ⊆ I` with nonempty interior and every `t₀ ∈ J`. The restriction
`u|_J` is in `𝒳_J`, and `u(t) = U_h(t − t₀)u(t₀) + (𝒟_{t₀}𝒩(U))(t)` for all `t ∈ J` and all
extensions `U ∈ 𝒳` of `u|_J`. Prove the following.
- **Locality.** If `U_j ∈ 𝒳` and `V_j ∈ 𝒳` agree on a compact interval `J` for every `j`, and
  `t₀ ∈ J`, then `𝒟_{t₀}𝒩(U₁, …, U_k)` and `𝒟_{t₀}𝒩(V₁, …, V_k)` agree on `J`. So one extension
  `U` and one time `t₀` are enough in the definition. Restrictions and translates in time of
  solutions are solutions. If `I = I₁ ∪ I₂` and `I₁ ∩ I₂` has nonempty interior, then a function
  that is a solution on `I₁` and on `I₂` is a solution on `I`.
- **Uniqueness.** Two solutions on `I` that agree at one time are equal.
- **Local existence.** For every `R` there are `T ∈ (0, 1]` and `C` such that every `f ∈ H` with
  `‖f‖_H ≤ R` has a solution `u` on `[−T, T]` with `u(0) = f`. The map from `f` to
  `u ∈ 𝒳_{[−T,T]}` is Lipschitz with constant `C`, and it is analytic for `‖f‖_H < R`. The same
  then holds for the map to `C([−T, T]; H)`.
- **Maximal solutions.** For each `f ∈ H` there is a solution with `u(0) = f` on an open interval
  `I(f)` that contains the interval of every other solution with this value at `0`. If `I(f)` is
  bounded above, then `‖u(t)‖_H → ∞` as `t` increases to its right end. The same holds at the left
  end.
- **Dependence on the data.** Let `J` be a compact interval with `0 ∈ J`. If `J ⊆ I(f)`, then
  `J ⊆ I(g)` for all `g` near `f`, and the map from `g` to the solution in `C(J; H)` is analytic
  near `f`. If `u` and `v` are solutions on `J` whose norms in `H` are at most `M` on `J`, then
  `‖u(t) − v(t)‖_H ≤ C‖u(0) − v(0)‖_H` for `t ∈ J`, where `C` depends only on `M` and the length of
  `J`.
- **Persistence of regularity.** Let `w₀ ≤ w`, let `𝒳₀`, `𝒵₀` and `H₀` be the corresponding spaces,
  and let `𝒩 : 𝒳₀^k → 𝒵₀` be as above. Suppose that `𝒩` also maps `𝒳^k` to `𝒵` and is bounded there,
  and that `‖𝒩(η_T u₁, …, η_T u_k)‖_𝒵` is at most `CT^θ` times the sum of `‖u_j‖_𝒳∏_{i≠j}‖u_i‖_{𝒳₀}`
  over `j`, as in (N2). Then `𝒩` also satisfies (N1) and (N2) for `𝒳` and `𝒵`. Let `u` be a solution
  on `I` for `𝒳₀`, and let `0 ∈ I` and `u(0) ∈ H`. Then `u` is a solution on `I` for `𝒳`. For every
  compact interval `J ⊆ I` with `0 ∈ J`, the supremum of `‖u(t)‖_H` over `J` is at most `C‖u(0)‖_H`,
  where `C` depends only on the length of `J` and on the supremum of `‖u(t)‖_{H₀}` over `J`.

On p. 590, Kenig, Ponce and Vega (1996) extend uniqueness for (KdV) from a ball to all of `X^{s,b}`,
by a contraction with the factor `δ^{1−2b+(b−b′)/4}`. By their (3.36) this exponent is negative, so
the factor is not small for small `δ`. The route below has no short cut-off outside the Duhamel
integral, because it compares the two solutions in the norm of a short interval.

Route: choose a real `η ∈ C_c^∞(ℝ)` with `η = 1` on `[−1, 1]`, and let `0 < T ≤ 1`. Apply §4.1 with
`Sf = ηU_h f` and `Φ(u₁, …, u_k) = η𝒟𝒩(η_T u₁, …, η_T u_k)`. By (N2), the norm of `Φ` is
`≲ T^θ`.
- *Locality.* Replace the arguments one at a time. So let `U₁ = 0` on `J`, and let
  `F = 𝒩(U₁, …, U_k)`. For a real `χ ∈ C_c^∞(ℝ)` supported in the interior of `J`, (N1) gives
  `χF = 𝒩(χU₁, U₂, …, U_k) = 0`. The derivative of `U_h(−t)(𝒟F)(t)` in the sense of distributions is
  `U_h(−t)F(t)`. It vanishes in the interior of `J`, so `𝒟_{t₀}F = 0` on `J`. The other statements
  follow, with §1.7 for the union of two intervals.
- *Local existence.* The fixed point for a small `T` is a solution on `[−T, T]`, since `η` and `η_T`
  equal `1` there.
- *Uniqueness.* Let `u` and `v` be solutions on `I` that agree at `t₀`. Suppose that they differ at
  some time `t > t₀`, and let `t₁ ≥ t₀` be the last time up to which they agree. We may assume that
  `t₁ = 0`. Let `U, V ∈ 𝒳` extend `u` and `v` from some interval `[0, δ] ⊆ I`. Let `0 < T ≤ δ`, and
  let `E ∈ 𝒳` extend `u − v` from `[0, T]`. By locality, `u − v` is on `[0, T]` the Duhamel
  integral of a sum of `k` terms. Each of them is `𝒩` with one argument `η_T E` and the others
  `η_T U` or `η_T V`. So `‖u − v‖ ≤ C′T^θ‖E‖`, with the norm of `𝒳_{[0,T]}` on the left, and `C′`
  does not depend on `T` or `E`. Take the infimum over `E`. For small `T` this gives `u = v` on
  `[0, T]`, a contradiction. Earlier times are treated in the same way.
- *Maximal solutions and dependence on the data.* By uniqueness and locality, all solutions with the
  same value at `0` glue to one. The time `T` of local existence depends only on `R`, so a solution
  that is bounded along a sequence of times near the right end of `I(f)` could be extended beyond
  it. For the last statement, compose finitely many local solution maps.
- *Persistence.* Apply the persistence part of §4.1 on steps of a fixed length.

**Checks.**

- Let `Ξ` be a single point, `h = 0`, `w = 1`, `𝒳 = H^b(ℝ)` with `1/2 < b < 1`, and
  `𝒩(u₁, u₂) = u₁u₂`. Then (N2) follows from §1.4, because `H^b(ℝ)` is an algebra. The equation is
  `u′ = u²`, and the solution with `u(0) = f > 0` is `f/(1 − ft)`, with `I(f) = (−∞, 1/f)`. So the
  existence time in terms of the norm of the data, and the blow-up at the right end, are as stated.

*Needs:* §§1.2–1.7 and §4.1.

### 4.3 KdV and mKdV on the line

For complex-valued functions, put `𝒩(u₁, u₂) = 3∂ₓ(u₁u₂)` for (KdV), and
`𝒩(v₁, v₂, v₃) = 2μ∂ₓ(v₁v₂v₃)` for (mKdV). Prove that the following spaces satisfy the hypotheses of
§4.2, with persistence of regularity from `s₀` to every `s ≥ s₀`:
- for (KdV), `𝒳 = X^{s,b}(ℝ)` with `s₀ > −3/4`, `b = 1/2 + ε` and `0 < ε ≤ ε₀(s₀)`, as in §3.1;
- for (mKdV), `𝒳 = X^{s,b}(ℝ)` with `s₀ ≥ 1/4` and `1/2 < b < 3/4`.

So all the results of §4.2 hold for (KdV) in `H^s(ℝ)` with `s > −3/4`, and for (mKdV) in `H^s(ℝ)`
with `s ≥ 1/4`. Prove also that neither the solutions nor their maximal intervals depend on the
choice of `b`, or on the choice of `s` when the data are in several of these spaces. If the data are
real, so is the solution.

For (KdV) see Kenig, Ponce and Vega (1996), Theorem 1.5, p. 576, with the proof on pp. 586–590, and
Linares and Ponce, Theorem 7.8, p. 177. The results there also hold for complex-valued functions
(Linares and Ponce, p. 153). For (mKdV) see Kenig, Ponce and Vega (1993), Theorem 2.4, pp. 538–539,
and Linares and Ponce, Theorem 7.1, pp. 158–161.

Route: (N1) holds for Schwartz functions, and so in general. For (N2), `𝒩(η_T u₁, …)` is
`(η_T)^k𝒩(u₁, …)`. Use §3.1 or §3.3 and the short cut-offs of §1.4, with exponents `b − 1` and `b′`.
For (KdV), `b′ − (b − 1) = ε`. For (mKdV), choose `b − 1 < b′ < −1/4`. A solution for one `b` is a
solution for every smaller `b`. By the blow-up at the ends of maximal intervals, its maximal
interval is the same. The same argument with persistence of regularity applies to `s`. Complex
conjugation is an isometry of `𝒳` (§1.2) and commutes with `𝒩`, so uniqueness shows that real data
have real solutions.

**Checks.**

- The scaling of the Conventions maps solutions to solutions, and it preserves `‖u(0)‖` in the
  homogeneous space of order `−3/2` for (KdV) and `−1/2` for (mKdV). Both thresholds `−3/4` and
  `1/4` are above these numbers, so scaling alone does not explain them.

*Needs:* §1.2, §1.4, §3.1, §3.3 and §4.2.

### 4.4 KdV and mKdV on the circle

Prove the following.
- **KdV with mean zero.** Let `s ≥ s₀ ≥ −1/2`. Let `𝒳` be the space `Y^s` for `Ξ = ℤ ∖ {0}`, whose
  elements are the functions on `ℝ × 𝕋` with mean zero at every time. Then
  `𝒩(u₁, u₂) = 3∂ₓ(u₁u₂)` satisfies the hypotheses of §4.2, with persistence of regularity from
  `s₀` to `s`. So the results of §4.2 hold for (KdV) in the space of all complex `f ∈ H^s(𝕋)` with
  mean zero.
- **KdV with any mean.** For `f ∈ H^s(𝕋)` with mean `c ∈ ℝ`, let `w` be the maximal solution with
  mean zero and `w(0) = f − c`. The **solution** of (KdV) with data `f` is
  `u(t, x) = w(t, x + 6ct) + c`. It restarts at every time: for `t₀` in its interval, `u(t₀ + ·)`
  is the solution with data `u(t₀)`. It depends continuously on `f`. On the data with a fixed mean,
  it has the dependence on the data stated in §4.2.
- **Renormalized mKdV.** Let `s ≥ s₀ ≥ 1/2` and `𝒳 = Y^s(𝕋)`. Then
  `𝒩(w₁, w₂, w₃) = 6μℛ(w₁, w₂, w₃)`, with `ℛ` as in §3.4, satisfies the hypotheses of §4.2, with
  persistence of regularity from `s₀` to `s`. So the results of §4.2 hold for the renormalized
  equation in `H^s(𝕋)`. For real data the solution `w` is real, and `∫_𝕋 w(t)²` is constant.
- **mKdV.** For real `f ∈ H^s(𝕋)`, let `A = ∫_𝕋 f²`, and let `w` be the solution of the renormalized
  equation with `w(0) = f`. The **solution** of (mKdV) with data `f` is
  `v(t, x) = w(t, x + 6μAt)`. It restarts at every time, and it depends continuously on `f`. On the
  data with a fixed `L²` norm, it has the Lipschitz dependence of §4.2.

As in §4.3, the solutions and their maximal intervals do not depend on `s`, and real data have real
solutions. By scaling, all of this also holds on the circles `𝕋_λ` with `1 < λ < ∞`, with constants
that depend on `λ`, and with the mean of `v²` in place of `∫_𝕋 v²`.

For (KdV) with mean zero, see Colliander, Keel, Staffilani, Takaoka and Tao, *Sharp global
well-posedness*, §7.5, pp. 32–33, for `s ≥ −1/2`, Erdoğan and Tzirakis, pp. 70–79, for `s > −1/2`,
and Bourgain (*Geom. Funct. Anal.* 3 (1993), 209–262, pp. 209–222) for `s ≥ 0`. The first of these
scales large data to small data on a long circle, and so relies on the estimate for `λ > 1` (§3.2).
The route below needs only `λ = 1`. For (mKdV), Bourgain sketches the case `s ≥ 1/2` (Proposition
8.45, p. 228). Colliander, Keel, Staffilani, Takaoka and Tao, *Multilinear estimates for periodic
KdV equations, and applications*, treat small data in Theorem 2, p. 4, and §10, pp. 24–25, and
sketch large data in Remark 10.1, p. 25. All these sources remove the mean, or renormalize, by
changing the equation or the solution in an equivalent way.

Route: (N1) holds for finite sums of functions `η(t)e^{2πikx}`, and so in general. For (KdV), (N2)
uses that one factor in §3.2 needs only the exponent `1/3`. By §1.4,
`‖η_T u‖_{X^{s,1/3}} ≲ T^{1/12}‖u‖_{X^{s,5/12}}`. For the other factor, use the uniform bound for
`η_T` on `Y^s` (§1.6). So `θ = 1/12`. For (mKdV), this is the last part of §3.4.
- *Any mean.* Translations act continuously on `H^s`. So `(g, y) ↦ g(· + y)` is continuous from
  `H^s(𝕋) × ℝ` to `H^s(𝕋)`, and for a fixed mean the translation by `6ct` is an isometry that does
  not depend on the data. The mean of `w(t₀)` is `0`, so the solution restarts with the same `c`.
- *The `L²` norm.* For real data in `H^∞`, the solution `w` is in `C(I; H^∞)` by persistence of
  regularity. There `ℛ` is the usual product, so `U_h(−t)w(t)` is continuously differentiable, and
  `w` solves the renormalized equation at every point. Multiply the equation by `w` and integrate.
  For general data use continuous dependence. So `A` is the same for the data `v(t₀)`.

**Checks.**

- The signs of the translations agree with the linearized equations at constants. At the constant
  `c`, that of (KdV) is `∂ₜu + ∂ₓ³u = 6c∂ₓu`. One solution is `cos(2π(x + (4π² + 6c)t))`, which is
  the free solution `cos(2π(x + 4π²t))` translated by `6ct`. At the constant `a`, where `A = a²`,
  that of (mKdV) is `∂ₜv + ∂ₓ³v = 6μa²∂ₓv`, and that of the renormalized equation is the free
  equation.
- The time-dependent translations are not uniformly continuous in `H^s(𝕋)`: for the function
  `⟨k⟩^{−s}e^{2πikx}`, a translation by `1/(2k)` is a multiplication by `−1`. This is why the flows
  on all of `H^s(𝕋)` are continuous, but not uniformly continuous on bounded sets (Checks of §7.2
  and §7.4).

*Needs:* §§1.2, 1.4 and 1.6, §3.2, §3.4, §4.2 and §4.3; Tau Ceti's `TauCeti.CircleSobolev.supported`
for functions with mean zero.

### 4.5 The cubic Schrödinger equation in L²

Let `1 ≤ λ ≤ ∞` and `s ≥ 0`, let `X^{s,b}` be the spaces for the Schrödinger relation, and put
`𝒩(u₁, u₂, u₃) = −iμu₁ū₂u₃`. Prove the following.
- **Local theory.** `𝒳 = X^{s,9/16}(𝕋_λ)` satisfies the hypotheses of §4.2 with `θ = 1/16`, with
  persistence of regularity from `0` to `s`, and with constants that do not depend on `λ`. So the
  results of §4.2 hold for (NLS) in `H^s(𝕋_λ)`, and the time of existence is bounded below in
  terms of `‖u(0)‖₂` alone.
- **Uniqueness.** For `F ∈ L^{4/3}(ℝ × 𝕋_λ)`, `‖F‖_{X^{0,−3/8}} ≲ ‖F‖_{L^{4/3}}`. So `𝒟_{t₀}F` is
  defined by §1.5 with `b = 5/8`. Let `I` be an interval with nonempty interior. For
  `j ∈ {1, 2}` let `u_j ∈ C(I; L²(𝕋_λ))` be in `L⁴(J × 𝕋_λ)` for every compact interval `J ⊆ I`, and
  let `u_j(t) = U_h(t − t₀)u_j(t₀) − iμ(𝒟_{t₀}(1_J|u_j|²u_j))(t)` for all such `J` and all
  `t, t₀ ∈ J`. If `u₁` and `u₂` agree at one time, they are equal. The solutions of the first part
  have these properties.
- **Agreement on the line.** For data in `L²(ℝ)` and `t ≥ 0`, the solution is that of
  NonlinearSchrodingerEquations §4.1 for the cubic power in dimension one.

On `𝕋`, see Erdoğan and Tzirakis, Theorems 3.27 and 3.28, pp. 92–93, and Ginibre, *Séminaire
Bourbaki* 796, Theorem 5.1, p. 178. The case `s = 0` is due to Bourgain (*Geom. Funct. Anal.* 3
(1993), 107–156, Theorem 4.45, p. 141), who uses `L⁴` directly. On the line, see Linares and Ponce,
Theorem 5.2, p. 96.

Route:
- *Local theory.* By §3.5, `𝒩` maps `𝒳³` to `X^{s,−3/8}`, with persistence of regularity. Its value
  at `η_T u₁`, `η_T u₂`, `η_T u₃` is the product with `η_T³`. Use the short cut-offs of §1.4 with
  the exponents `−7/16` and `−3/8`.
- *Uniqueness.* The first bound is dual to §2.2. Since `9/16 > 3/8`, the solutions of the first part
  are in `L⁴(J × 𝕋_λ)`, by §2.2. By §1.5 and §2.2, for `|J| ≤ 1` the norm of `𝒟_{t₀}(1_JF)` in
  `L⁴(J × 𝕋_λ)` is at most a constant times that of `F` in `L^{4/3}(J × 𝕋_λ)`. So if `u₁` and `u₂`
  agree at `t₀ ∈ J`, the norm of `u₁ − u₂` in `L⁴(J × 𝕋_λ)` is at most a constant times
  `(‖u₁‖ + ‖u₂‖)²‖u₁ − u₂‖`, with the same norm on `J`. If `J` is short, then `‖u₁‖` and `‖u₂‖` are
  small, so `u₁ = u₂` on `J`. Continue as in §4.2.
- *Agreement.* The solutions of NonlinearSchrodingerEquations §4.1 are in `C([0, ∞); L²(ℝ))` and in
  `L⁸([0, T]; L⁴(ℝ))` for every `T`. This is contained in `L⁴([0, T] × ℝ)`. Let
  `F ∈ L^{4/3}([0, T] × ℝ)`, which is contained in `L^{8/7}([0, T]; L^{4/3}(ℝ))`. Both Duhamel
  integrals of `F` are in `C([0, T]; L²)` and depend continuously on `F`. For the one in
  NonlinearSchrodingerEquations §1.2 this is the Strichartz estimate of PDE §8.2, with the forcing
  in the dual space of the pair `(8, 4)`. For the one in §1.5 it is the bound for
  `‖F‖_{X^{0,−3/8}}`. The two integrals agree for `F ∈ L^{4/3} ∩ L²`, and so for all `F`. Let `u` be
  the solution of NonlinearSchrodingerEquations §4.1, and take `F = |u|²u`. The integral from `t₀`
  to `t` only involves `F` between these times. So `u` has the properties in the uniqueness part,
  and it equals the solution of the first part.

**Checks.**

- **Plane waves.** For `a ∈ ℂ` and `k ∈ ℤ`,
  `u(t, x) = a·exp(i(2πkx − (4π²k² + μ|a|²)t))` is a solution on `𝕋`. Its modulus is constant, so it
  is global.
- The class of uniqueness is invariant under the Galilean transformation of
  NonlinearSchrodingerEquations §2.2, on the line for all velocities, and on `𝕋_λ` for the
  velocities `4πk/λ` with `k ∈ ℤ`. The spaces `X^{s,b}` with `s ≠ 0` are not invariant with a
  uniform bound.

*Needs:* §1.2, §1.4, §1.5, §2.2, §3.5 and §4.2; NonlinearSchrodingerEquations §1.2, §2.2 and §4.1;
PDE §8.2.

### 4.6 Smooth solutions and Schwartz solutions

Let `1 ≤ λ ≤ ∞`, and consider (KdV) for complex data, with real mean on circles, (mKdV) for real
data, and (NLS) for complex data. Prove the following.
- **Smooth solutions.** For data in `H^∞(𝕋_λ)`, the solution `u` of §§4.3–4.5 is in `C(I; H^∞(𝕋_λ))`
  on its maximal interval `I`, which is the same for all `s`. It is a smooth function of `(t, x)`
  and satisfies the equation at every point. Its derivatives are bounded on `J × 𝕋_λ` for every
  compact interval `J ⊆ I`.
- **Uniqueness.** Let `I` be an interval with nonempty interior, and let `u ∈ C(I; H²(𝕋_λ))` satisfy
  the equation in the sense of distributions, with the conditions on values and means above. Then
  `u` is a solution in the sense of §§4.3–4.5. So two such functions are equal if they agree at one
  time.
- **The Schwartz class.** Let `λ = ∞`, and let `u ∈ C(I; H^∞(ℝ))` be a real solution of (KdV) or
  (mKdV), or a complex solution of (NLS). If `u(t₀) ∈ 𝓢(ℝ)` for some `t₀ ∈ I`, then `u(t) ∈ 𝓢(ℝ)`
  for all `t ∈ I`, and `u : I → 𝓢(ℝ)` is continuous.

For real solutions on the line, see Kato (*Studies in Applied Mathematics*, Adv. Math. Suppl. Stud.
8 (1983)). That paper treats `u_t + u_xxx + a(u)u_x = 0`, which is (KdV) for `a(u) = −6u` and (mKdV)
for `a(u) = −6μu²`. Solutions in `H^s` for `s > 3/2` are in Theorem 4.1, p. 100, which is quoted
there from an earlier paper. Weighted spaces and the Schwartz class are in Theorems 8.1–8.3, p. 109,
with the proofs on pp. 109–111. For (KdV) on the circle, see Erdoğan and Tzirakis, §3.1, pp. 50–60,
with Remark 3.5, p. 58.

Route:
- *Smooth solutions.* Persistence of regularity gives `u ∈ C(I; H^s)` for every `s`. For `s ≥ 1` the
  space `𝒳` is included in `C(ℝ; H^s)`, and `H^s` is an algebra, so `𝒩` is the usual product. The
  derivative in time of `U_h(−t)u(t)` is then continuous with values in every `H^s`. So `∂ₜu` exists
  and the equation holds. Differentiate it repeatedly.
- *Uniqueness.* On a circle, the mean of a solution of (KdV) is constant. So is `∫v²` for a solution
  of (mKdV), because `∂ₜv ∈ C(I; H^{−1})`. Hence the changes of variables of the Conventions apply.
  For a solution `u` with mean zero, or `w` of the renormalized equation, the nonlinearity is
  continuous with values in `H¹`, and by the equation `U_h(−t)u(t)` is continuously differentiable
  with values in `H¹`. By §1.7, `u` is in the space `𝒳_J` with `s = 1` for every compact `J ⊆ I`, so
  it is a solution in the sense of §4.2. For (NLS) it is also in `L⁴(J × 𝕋_λ)`.
- *The Schwartz class.* For `k ≥ 0` and `0 < δ ≤ 1` put
  `ρ_k = (⟨x⟩²/(1 + δ²⟨x⟩²))^{k/2}`. These weights are bounded and smooth, and for `k ≥ 1` the
  derivatives `ρ_k′` and `ρ_k‴` are `≲ ρ_{k−1}`, uniformly in `δ`. Let `E_{k,j}(t)` be the sum of
  `∫ρ_k|∂ₓ^i u|² dx` over `i ≤ j`.
  - For (KdV) and (mKdV), integrate by parts:
    `−2∫ρ_k·∂ₓ^i u·∂ₓ^{i+3}u dx = ∫ρ_k‴(∂ₓ^i u)² dx − 3∫ρ_k′(∂ₓ^{i+1}u)² dx`.
  - For (NLS), the corresponding term is `2Im∫ρ_k′·conj(∂ₓ^i u)·∂ₓ^{i+1}u dx`.
  - In the nonlinear term, the derivative of order `i + 1` of `u` occurs only for (KdV) and (mKdV),
    in a multiple of `∫ρ_k·u^l·∂ₓ^i u·∂ₓ^{i+1}u dx`, where `l` is `1` or `2`. Integrate by parts
    there. In the other terms, all factors but two are bounded.

  So on a compact interval, the derivative of `E_{k,j}` is at most `C(E_{k,j} + E_{k−1,j+1})` in
  absolute value, where `C` does not depend on `δ`. By Grönwall's inequality and induction on `k`,
  all `E_{k,j}` are bounded, uniformly in `δ`. Let `δ → 0`. Then every `⟨x⟩^{k/2}∂ₓ^j u(t)` is
  bounded in `L²`. Continuity follows, because
  `‖⟨x⟩^{k/2}g‖₂² ≤ ‖⟨x⟩^k g‖₂‖g‖₂` for `g = ∂ₓ^j(u(t) − u(t′))`.

**Checks.**

- Each step gains only half a power of `x`, because the bound for `E_{k,j}` uses one more derivative
  with the weight `ρ_{k−1}`. So a power of `x` costs two derivatives. This is natural for the Airy
  equation: `x` does not commute with `∂ₜ + ∂ₓ³`, but `x − 3t∂ₓ²` does. For the Schrödinger
  equation, `x + 2it∂ₓ` commutes with `i∂ₜ + ∂ₓ²`, so there one derivative would be enough.
- For complex-valued solutions of (KdV) the energy estimate for the difference of two solutions
  fails. It contains `∫Im(u + v)·Im(d̄∂ₓd) dx` for `d = u − v`, which is not bounded by `‖d‖₂²`. So
  uniqueness is proved in restriction spaces.

*Needs:* §1.1, §1.7 and §§4.2–4.5; IncompressibleFluids §3.3 (N10) for products in `H^s(ℝ)`, and Tau
Ceti's `TauCeti.CircleSobolev.norm_mul_le` for those on circles; Mathlib's Grönwall inequality,
Schwartz space, and `MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable` for integration by
parts.

### Examples

The acceptance examples of this layer are the equations `x = f + Bx²` and `u′ = u²`, the constant
solutions of (KdV) and (mKdV), the plane waves of (NLS), and the operators `x − 3t∂ₓ²` and
`x + 2it∂ₓ`.

### Dependencies

Layers 1–3; IncompressibleFluids §3.3 (N10); NonlinearSchrodingerEquations §1.2, §2.2 and §4.1; PDE
§8.2. From Mathlib, contractions, continuous multilinear maps and Grönwall's inequality. From Tau
Ceti, the analytic implicit function theorem and `TauCeti.CircleSobolev`.

## Layer 5: conservation laws, global solutions and Miura's transformation

### 5.1 Conservation laws

Let `1 ≤ λ ≤ ∞`, let `I` be an interval, and let `u ∈ C(I; H^∞(𝕋_λ))` be a solution. Prove that the
following do not depend on time.
- (KdV): `∫u²`, and on circles `∫u`, also for complex-valued `u` and without absolute values. For
  real `u`, also `∫(u_x² + 2u³)`.
- (mKdV): `∫v²` and `∫(v_x² + μv⁴)`.
- (NLS): `∫|u|²` and `∫(|u_x|² + (μ/2)|u|⁴)`.

For (KdV) and (mKdV), see Miura, Gardner and Kruskal (*J. Math. Phys.* 9 (1968), 1204–1209, (5a),
(6a) and (7a), p. 1205, and, for `μ = −1`, (16a) and (17a), p. 1206), in other units, for solutions
that are periodic or decay. Kato (1983), Theorem 4.2, p. 101, treats real solutions on the line. See
also Tao, *Nonlinear Dispersive Equations*, (4.6), p. 199. For (NLS), see Linares and Ponce,
(5.2)–(5.3), p. 93.

Route: differentiate under the integral sign and integrate by parts. On the line, a product of two
or more functions in `H^∞` is integrable with all its derivatives, so the integral of its derivative
is `0`. For the energies of (KdV) and (mKdV), write the equation as `u_t = ∂ₓV` with
`V = −u_xx + 3u²` or `V = −v_xx + 2μv³`. The derivative of the energy is then
`2∫V∂ₓV = 0`. For the energy of (NLS), write `iu_t = −u_xx + μ|u|²u`, multiply by `ū_t`, and take
the real part.

**Checks.**

- The sign of the cubic term matters. For real solutions of (KdV), the derivative of
  `∫(u_x² − 2u³)` is `−12∫u²u_t = 12∫u²u_xxx = 12∫u_x³`, which is not `0` in general.
- With `u = v_x + v²`, `∫u² = ∫(v_x² + v⁴)`, because `∫v²v_x = 0`. So for `μ = 1`, Miura's
  transformation (§5.3) turns the first conservation law of (KdV) into the second one of (mKdV).

*Needs:* §4.6; Mathlib's `MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable` on the line,
`intervalIntegral.integral_eq_sub_of_hasDerivAt` over one period on circles, and
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

### 5.2 Global solutions

Let `μ ∈ {1, −1}`. Prove the following for `1 ≤ λ ≤ ∞`.
- **Smooth solutions.** Real data in `H^∞(𝕋_λ)` have unique solutions of (KdV) and of (mKdV) in
  `C(ℝ; H^∞(𝕋_λ))`, and complex data in `H^∞(𝕋_λ)` have unique solutions of (NLS) there. On `𝕋`
  these are the smooth solutions of period `1` of `IsPeriodicSolution` and `IsPeriodicNLSSolution`
  (`existsUnique_isPeriodicSolution`, `existsUnique_isPeriodicNLSSolution`). On the line, real
  Schwartz data give solutions of (KdV) and (mKdV), and complex Schwartz data give solutions of
  (NLS), that are continuous in time with values in `𝓢(ℝ)`. They are the solutions of
  `IsSchwartzSolution` and `IsSchwartzNLSSolution` (`existsUnique_isSchwartzSolution`,
  `existsUnique_isSchwartzNLSSolution`).
- **KdV.** For `s ≥ 0`, the solutions of §4.3 and §4.4 with real data in `H^s(𝕋_λ)` are global.
- **mKdV.** For `s ≥ 1`, the solutions of §4.3 and §4.4 with real data in `H^s(𝕋_λ)` are global.
- **NLS.** For `s ≥ 0`, the solutions of §4.5 in `H^s(𝕋_λ)` are global, and `‖u(t)‖₂ = ‖u(0)‖₂`.

In these three statements, `‖u(t)‖_{H^s}` is bounded on bounded time intervals in terms of the `H^s`
norm of the data (and of `λ`). For every `T`, the map from the data to solutions in
`C([−T, T]; H^s(𝕋_λ))` is Lipschitz on bounded sets. On circles this holds for real data with a
fixed mean for (KdV), and with a fixed `L²` norm for (mKdV). In particular
(`exists_periodicSobolevNormSq_sub_le_nls`), for `s ≥ 0` and all `T` and `R` there is a constant `C`
such that any two smooth solutions of (NLS) of period `1` whose data have `H^s` norm at most `R`
satisfy `‖u(t) − v(t)‖_{H^s} ≤ C‖u(0) − v(0)‖_{H^s}` for `|t| ≤ T`.

On the line, see Linares and Ponce, Theorem 8.2, p. 192, for (KdV) and Theorem 8.1, p. 192, for
(mKdV) with `μ = −1`, and Tao, *Nonlinear Dispersive Equations*, Proposition 3.23, p. 145, for
(NLS). On `𝕋`, see Bourgain for (KdV) (*Geom. Funct. Anal.* 3 (1993), 107–156, Theorem 5, p. 110, in
`L²`, and 209–262, Theorem 5, p. 221, for integers `s ≥ 0`) and for (mKdV) with `μ = −1` and `s ≥ 1`
(209–262, Proposition 8.37, p. 227, for a fixed `L²` norm). For (NLS) on `𝕋`, see Erdoğan and
Tzirakis, Theorem 3.28, p. 92.

Route:
- *Smooth solutions and the cases at low regularity.* A solution stays in `H^s` as long as its norm
  in the space of lower regularity used below stays bounded, by the persistence of regularity in
  §§4.3–4.5. So it is enough to bound `‖u(t)‖₂` for (KdV) and (NLS), and `‖v(t)‖_{H¹}` for (mKdV).
  For smooth solutions these bounds come from §5.1. They pass to rough solutions by continuous
  dependence on the data. Uniqueness and the Schwartz class are in §4.6.
- *mKdV.* By §5.1, `∫v²` and `∫(v_x² + μv⁴)` are constant. For `μ = 1` the second bounds `‖v_x‖₂`.
  For `μ = −1`, the bound for the maximum in §1.1 gives
  `∫v⁴ ≤ ‖v‖²_∞‖v‖₂² ≤ ‖v‖₂³‖v_x‖₂ + λ^{−1}‖v‖₂⁴`, and `‖v_x‖₂` enters only to the first power.

**Checks.**

- For `μ = −1`, `∫v⁴ ≤ C‖v‖₂³‖v_x‖₂` without the term `λ^{−1}‖v‖₂⁴` fails for constant `v` on a
  circle.

*Needs:* §1.1, §§4.3–4.6 and §5.1; Tau Ceti's `TauCeti.fourierCoeffOn_iteratedDeriv`, which shows
that smooth functions of period `1` are in `H^∞(𝕋)`.

### 5.3 Miura's transformation

For real `v` put `M₊v = v_x + v²` and `M₋v = −v² + iv_x`. Prove the following for `1 ≤ λ ≤ ∞`.
- **Solutions.** Let `v ∈ C(I; H^∞(𝕋_λ))` be a real solution of (mKdV). If `μ = 1`, then `M₊v` is a
  real solution of (KdV). If `μ = −1`, then `M₋v` is a complex-valued solution of (KdV). So is its
  complex conjugate, which is `M₋(−v)`.
- **Boundedness.** For every `s ≥ 0`, `M₊` and `M₋` map `H^s(𝕋_λ)` to `H^{s−1}(𝕋_λ)`, and they are
  Lipschitz on bounded sets, uniformly in `λ`.

The transformation is due to Miura (*J. Math. Phys.* 9 (1968), 1202–1204, (4)–(5), pp. 1202–1203),
for the focusing equation in other units. For `μ = 1` see Tao, *Nonlinear Dispersive Equations*,
(4.9), p. 200. For both signs see Colliander, Keel, Staffilani, Takaoka and Tao, *Sharp global
well-posedness*, (9.2)–(9.3), p. 37, and (9.10)–(9.11), p. 39. Christ, Colliander and Tao
(*Asymptotics, frequency modulation, and low regularity ill-posedness for canonical defocusing
equations*, Lemma 9.1, p. 36) prove the bound for `M₊` on the line and `0 ≤ s < 1/2`.

Route: for `u = v_x + v²`, a direct computation gives
`u_t + u_xxx − 6uu_x = (∂ₓ + 2v)(v_t + v_xxx − 6v²v_x)`. For `u = −v² + iv_x`, replace `v` by `iv`
to get `u_t + u_xxx − 6uu_x = (i∂ₓ − 2v)(v_t + v_xxx + 6v²v_x)`. The bounds follow from
`v² − w² = (v − w)(v + w)` and the bound for products in §1.1.

**Checks.**

- A constant `v = a` is a solution of (mKdV), and `M₊v = a²` and `M₋v = −a²` are constant solutions
  of (KdV).
- The condition `s ≥ 0` is needed, by the example for products in §1.1.
- For `μ = −1` the transformation must be complex. Let `v` be a solution of (mKdV) with `μ = −1`.
  For the real function `w = v_x − v²`, `w_t + w_xxx − 6ww_x = −12v_xv_xx`, which is not `0` in
  general.

*Needs:* §1.1.

### Examples

The acceptance examples of this layer are the identity `∫(v_x + v²)² = ∫(v_x² + v⁴)`, the constant
solutions under `M₊` and `M₋`, and the constant function in the bound for `∫v⁴`.

### Dependencies

Layers 1 and 4. From Mathlib, integrals of derivatives, and differentiation under the integral sign.
From Tau Ceti, the Fourier coefficients of derivatives.

## Layer 6: modified energies, and KdV on the line

This layer and the next bound the smooth solutions of (KdV) in `H^s` for `s < 0`, on every bounded
time interval and in terms of the `H^s` norm of their data. With the local theory of Layer 4, this
is global well-posedness. Throughout, `p` is a number with `1/2 ≤ p < 3/4`, and the operator `I`
below is adapted to `H^{−p}`.

The method is that of Colliander, Keel, Staffilani, Takaoka and Tao, *Sharp global well-posedness
for KdV and modified KdV on ℝ and 𝕋*. They use two correction terms. Here one correction term is
enough, for two reasons: §6.4 gives a stronger bound for the multiplier `S` below, and §6.6 uses
the modulations together with averages over time. The quintilinear estimates of that paper, and its
smoothing and maximal function estimates, are not used.

### 6.1 The operator I and rescaling

Fix a smooth nonincreasing function `ϑ : [0, ∞) → (0, 1]` with `ϑ = 1` on `[0, 1]` and
`ϑ(r) = r^{−p}` for `r ≥ 2`. For `N ≥ 1` put `m(ξ) = ϑ(|ξ|/N)`, and let `I` be the operator
`(If)^(ξ) = m(ξ)f̂(ξ)`. Put `f(ξ) = m(ξ)²` and `g(ξ) = ξf(ξ)`. All constants are independent of `N`
and of the period. Prove the following.
- **The multiplier.** `f` is even, and it is nonincreasing in `|ξ|`. For `ξ ≠ 0`,
  `|f′(ξ)| ≲ f(ξ)/|ξ|` and `|f″(ξ)| ≲ f(ξ)/ξ²`. If `|ξ|` and `|ζ|` are comparable, then so are
  `f(ξ)` and `f(ζ)`.
- **Rescaling.** Let `u` solve (KdV) on `𝕋` or on `ℝ`, let `λ ≥ 1`, and let
  `u_λ(t, x) = λ^{−2}u(λ^{−3}t, λ^{−1}x)`. Then
  `‖Iu_λ(0)‖₂ ≲ λ^{p−3/2}N^p‖u(0)‖_{H^{−p}}` and `‖u(t)‖_{H^{−p}} ≲ λ^{3/2}‖Iu_λ(λ³t)‖₂`.
- **The bilinear estimate for `I`.** If `ξ = ξ₁ + ξ₂`, then
  `m(ξ)/(m(ξ₁)m(ξ₂)) ≲ ⟨ξ₁⟩^p⟨ξ₂⟩^p⟨ξ⟩^{−p}`.

For the definition of `m`, see the paper, (4.7), p. 11, and for the choice of `λ`, §6.2, p. 18. Its
(6.18), p. 21, replaces `λ^{3/2}` by `λ^{3/2−p}`, which overlooks low frequencies. The weaker power
is enough here.

Route: `û_λ(η) = λ^{−1}û(λη)`, so `‖Iu_λ(0)‖₂² = λ^{−3}∫ m(ξ/λ)²|û(ξ)|² dξ`. The first bound follows
from `m(ξ/λ) ≲ (Nλ)^p⟨ξ⟩^{−p}`. Going back, the weight is `λ³⟨λη⟩^{−2p}`, and
`m(η)^{−2} ≲ ⟨λη⟩^{2p}`. For the bilinear estimate, `m(x)⟨x⟩^p` is nondecreasing in `|x|` up to a
constant factor and bounded below, and the larger of `|ξ₁|` and `|ξ₂|` is at least `|ξ|/2`.

**Checks.**

- The power `λ^{3/2}` cannot be replaced by `λ^{3/2−p}`. On the line, let `û_λ` be supported in
  `|η| ≤ 1/λ`. Then `û` is supported in `|ξ| ≤ 1`, and `‖u‖_{H^{−p}}` is comparable to
  `λ^{3/2}‖u_λ‖₂ = λ^{3/2}‖Iu_λ‖₂`.

*Needs:* §1.1, and the scaling of (KdV) in the Conventions.

### 6.2 Local bounds for Iu

Let `t₀ ∈ ℝ` and `J = [t₀ − 3, t₀ + 3]`. Prove that there are constants `c > 0` and `C` with the
following properties. They do not depend on `N`, on the period or on `t₀`.
- **Line.** Let `1/2 ≤ p < 3/4`, and let `b = 1/2 + ε` with `ε` small, depending on `p` (§3.1). If
  `u` is a solution of (KdV) in `C(J; H^∞(ℝ))`, possibly complex valued, with `‖Iu(t₀)‖₂ ≤ c`, then
  `‖Iu‖_{X^{0,b}_J} ≤ C‖Iu(t₀)‖₂`.
- **Circles.** Let `p = 1/2` and `1 ≤ λ < ∞`. If `u` is a solution of (KdV) in `C(J; H^∞(𝕋_λ))` with
  mean zero, possibly complex valued, with `‖Iu(t₀)‖₂ ≤ c(1 + log λ)^{−1/2}`, then
  `‖Iu‖_{Y⁰_J} ≤ C‖Iu(t₀)‖₂`.

Compare the paper, Proposition 2, pp. 17–18, and Proposition 4, p. 33.

Route: by §6.1, the bilinear forms `I∂ₓ(I^{−1}v₁ · I^{−1}v₂)` have weights that are, up to a
constant, at most those of `H^{−p}`. So the estimates of §3.1 and §3.2 hold for them, uniformly in
`N`. With a cut-off that equals `1` on `J`, §4.1 gives a solution `v` of the equation for `Iu`, with
`‖v‖ ≤ C‖Iu(t₀)‖₂` in `X^{0,b}` or `Y⁰`. For fixed `N`, the norm of `Iu` in `L²` is equivalent to
that of `u` in `H^{−p}`. So `I^{−1}v` is a solution of (KdV) in the sense of §4.2 for the regularity
`−p`, and by §4.6 so is `u`. By uniqueness they agree on `J`. On `𝕋_λ`, use the scaling to `𝕋` for
this last step.

*Needs:* §§1.4–1.7, §3.1, §3.2, §§4.1–4.4, §4.6 and §6.1.

### 6.3 Multilinear forms and the modified energy

For a bounded measurable function `M` on the hyperplane `ξ₁ + … + ξ_n = 0` in `Ξ_λ^n`, and
`u ∈ H^∞(𝕋_λ)`, possibly complex valued, let
`Λ_n(M; u) = ∫ M(ξ₁, …, ξ_n)û(ξ₁)⋯û(ξ_n)`, integrated over the hyperplane with the measure
`dξ₁⋯dξ_{n−1}`. There are no complex conjugates. `Λ_n(M; u)` does not change when `M` is replaced by
its average over all permutations of the variables. For functions `M` of polynomial growth it is
defined in the same way. Prove the following.
- **Differentiation.** Let `u` be a solution of (KdV) in `C(J; H^∞)`, possibly complex valued, and
  let `M` be symmetric and of polynomial growth. Then `Λ_n(M; u(t))` is continuously differentiable
  on `J`, with derivative `Λ_n(M₁; u(t)) + Λ_{n+1}(M₂; u(t))`, where `M₁ = 8π³i(ξ₁³ + … + ξ_n³)M`
  and `M₂ = 6πi·n·(ξ_n + ξ_{n+1})M(ξ₁, …, ξ_{n−1}, ξ_n + ξ_{n+1})`.
- **The energies.** For nonzero real `x` and `y`, put `Γ(x, y) = (g(x) + g(y) − g(x + y))/(xy)`. For
  nonzero frequencies whose sum is `0`, put `σ₃ = Γ(ξ₁, ξ₂)/(6π²ξ₃)`. This function is symmetric,
  because it equals `(g(ξ₁) + g(ξ₂) + g(ξ₃))/(6π²ξ₁ξ₂ξ₃)`. Let `E²(u) = Λ₂(m(ξ₁)m(ξ₂); u)` and
  `E³(u) = E²(u) + Λ₃(σ₃; u)`. On circles, `u` has mean zero, so only nonzero frequencies occur. If
  `u` is real valued, then `E²(u) = ‖Iu‖₂²`, and `E³(u)` is real.
- **The derivative of `E³`.** If `u` solves (KdV), then `(d/dt)E³(u) = (i/2π)Λ₄(S; u)`, where
  `S = Σ_{a<b} Γ(ξ_a, ξ_b)` is the sum over the six pairs from `{1, 2, 3, 4}`.

See the paper, Proposition 1, p. 8, and (3.5)–(3.6), pp. 8–9, and, for another form of `S` up to a
constant, (4.16), p. 12.

Route: (KdV) says `∂ₜû(ξ) = 8π³iξ³û(ξ) + 6πiξ(û ∗ û)(ξ)`. Differentiate under the integral sign, and
use symmetry. For `n = 2` and `M = m(ξ₁)m(ξ₂)`, `M₁ = 0`. The symmetric form of `M₂` is
`−4πi(g(ξ₁) + g(ξ₂) + g(ξ₃))`, and `σ₃` is chosen so that it cancels with
`8π³i(ξ₁³ + ξ₂³ + ξ₃³)σ₃ = 24π³iξ₁ξ₂ξ₃σ₃`. What remains is the second term for `σ₃`. Since `g` is
odd, its symmetric form is `(i/2π)S`.

**Checks.**

- For the multiplier `m(ξ) = |ξ|` (the paper, p. 9), with `f(ξ) = ξ²` and `g(ξ) = ξ³`, the same
  formulas give `Γ(x, y) = −3(x + y)`, `σ₃ = 1/(2π²)` and `S = 0`. So
  `E³(u) = (4π²)^{−1}∫(u_x² + 2u³)` is conserved for real solutions, in agreement with §5.1.
- For `m = 1`, `g(x) = x` and `Γ = 0`, and the conservation of `∫u²` follows, also for complex
  solutions.

*Needs:* §1.1 and §4.6; Mathlib's `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

### 6.4 Bounds for the multipliers

Let `ξ₁ + ξ₂ + ξ₃ + ξ₄ = 0`, with no `ξ_i = 0`. Number the frequencies so that
`|ξ₁| ≥ |ξ₂| ≥ |ξ₃| ≥ |ξ₄|`, and put `α = (ξ₁ + ξ₂)(ξ₁ + ξ₃)(ξ₁ + ξ₄)`. Let `ρ` be the smallest of
the numbers `|ξ_i|` and `|ξ_i + ξ_j|` with `i ≠ j`. Prove the following.
- **(Γ)** For nonzero `x` and `y`,
  `|Γ(x, y)| ≲ |x + y|·f(min(|x|, |y|, |x + y|))/(N + |x| + |y|)²`, and `Γ(x, y) = 0` if
  `|x| + |y| ≤ N`.
- **The trilinear multiplier.** Let `ξ₁ + ξ₂ + ξ₃ = 0` with `|ξ₁| ≥ |ξ₂| ≥ |ξ₃| > 0`. Then
  `|σ₃| ≲ f(ξ₃)/(N + |ξ₁|)²`, and `σ₃ = 0` if `|ξ₁| ≤ N/2`.
- **(S)** `|S| ≲ |α|f(ρ)/((N + |ξ₁|)²(N + |ξ₃|)²)`, and `S = 0` if `|ξ₁| ≤ N/2`. If a sum
  `ξ_i + ξ_j` with `i ≠ j` is `0`, then `S = 0`.

The bound in Lemma 4.4 of the paper, p. 11, has `(N + |ξ₃|)(N + |ξ₄|)` in place of `(N + |ξ₃|)²`.
When all the frequencies are comparable, the two bounds agree, and the route below follows Case 1 of
its proof, p. 13.

Route:
- *(Γ).* `Γ(x, y) = (f(x) − f(x + y))/y + (f(y) − f(x + y))/x`. By symmetry, let `|x| ≥ |y|`, and
  let `|x| + |y| > N`, so that `|x| ≥ N/2`.
  - If `|y| ≤ |x|/4`, the first term is `O(f(x)/|x|)` by the mean value theorem. The second is at
    most `f(y)/|x|` in absolute value: `0 < f(x + y) ≤ f(y)`, because `|x + y| ≥ |y|`.
  - If `|x|/4 < |y|` and `|x + y| ≥ |x|/4`, the bound says `|Γ| ≲ f(min(|x|, |y|, |x + y|))/|x|`,
    which is clear.
  - If `|x|/4 < |y|` and `|x + y| < |x|/4`, then
    `g(x) + g(y) = g(x) − g(x − (x + y)) = O(|x + y|f(x))`, and `g(x + y) = (x + y)f(x + y)`.
- *The trilinear multiplier.* Use (Γ) for `Γ(ξ₁, ξ₂)`, with `ξ₁ + ξ₂ = −ξ₃`.
- *(S).* Let `|ξ₁| > N/2`. Then `|ξ₁| ~ |ξ₂|`, and
  `S = Σ_b ξ_b^{−1}Σ_{a≠b}(f(ξ_a) − f(ξ_a + ξ_b))`. Fix a small constant `c > 0`, and then a
  second one `c′ > 0` that is small compared with `c`.
  - **`|ξ₃| ≤ c|ξ₁|`.** Put `e = ξ₃ + ξ₄ = −(ξ₁ + ξ₂)` and `φ(x) = f(ξ₁ + x)`. Since `f` is even,
    `f(ξ₂) = φ(e)`, `f(ξ₂ + ξ₃) = φ(ξ₄)` and `f(ξ₂ + ξ₄) = φ(ξ₃)`. So `S` is the sum of
    - `Γ(ξ₃, ξ₄)`;
    - `(1/ξ₃ + 1/ξ₄)(φ(0) − φ(ξ₃) − φ(ξ₄) + φ(e))`, where `1/ξ₃ + 1/ξ₄ = e/(ξ₃ξ₄)`, and the second
      difference is `O(|ξ₃ξ₄|f(ξ₁)/ξ₁²)`;
    - `(1/ξ₁ + 1/ξ₂)(f(ξ₃) + f(ξ₄) − f(e) − φ(ξ₃) − φ(ξ₄) + φ(0))`, where
      `1/ξ₁ + 1/ξ₂ = −e/(ξ₁ξ₂)`;
    - `(φ(e) − φ(0))/ξ₁ = O(|e|f(ξ₁)/ξ₁²)`.

    So `S = Γ(ξ₃, ξ₄) + O(|e|f(ρ)/ξ₁²)`. Since `|α| ~ ξ₁²|e|`, (Γ) gives the bound.
  - **`|ξ₃| > c|ξ₁|` and `|ξ₄| ≤ c′|ξ₁|`.** Here `|α| ~ |ξ₁|³`. All pair sums are comparable to
    `|ξ₁|`, so `f(ρ)` is comparable to `f(ξ₄)`. The terms with `b = 4` are `O(f(ξ₁)/|ξ₁|)` by the
    mean value theorem, and the others are `O(f(ξ₄)/|ξ₁|)`.
  - **All `|ξ_i|` comparable to `K = |ξ₁|`.** Put `P = ξ₁ξ₂ξ₃ξ₄`. Since `f` is even and
    `1/ξ₁ + 1/ξ₂ + 1/ξ₃ + 1/ξ₄ = α/P`, the formula above gives
    `S = (α/P)(Σ_a f(ξ_a) − f(ξ₁ + ξ₂) − f(ξ₁ + ξ₃) − f(ξ₁ + ξ₄)) − Σ_a f(ξ_a)/ξ_a`. The first term
    is `O(|α|f(ρ)/K⁴)`. Put `ψ(x) = f(x)/x`, which is odd. For `|x|` comparable to `K`, its
    derivatives of order `j ≤ 2` are `O(f(K)/K^{1+j})`, and `f(K) ≲ f(ρ)`. The pair sums
    `a = ξ₁ + ξ₂`, `b = ξ₁ + ξ₃` and `d = ξ₁ + ξ₄` satisfy `a + b + d = 2ξ₁`, so at most two of them
    are small compared with `K`.
    - If none is small, then `Σψ(ξ_i) = O(f(K)/K)`, and `|α|` is comparable to `K³`.
    - If exactly one is small, rename the frequencies so that it is `a`. Then
      `ψ(ξ₁) + ψ(ξ₂) = ψ(ξ₁) − ψ(ξ₁ − a)` and `ψ(ξ₃) + ψ(ξ₄) = ψ(ξ₃) − ψ(ξ₃ + a)` are
      `O(|a|f(K)/K²)`, and `|α|` is comparable to `K²|a|`.
    - If two are small, rename the frequencies so that they are `a` and `b`, and put `x = ξ₁`. Then
      `Σψ(ξ_i) = ψ(x) − ψ(x − a) − ψ(x − b) + ψ(x − a − b) = O(|ab|f(K)/K³)`, and `|α|` is
      comparable to `K|ab|`.

    So `|S| ≲ |α|f(ρ)/K⁴` in each case.
  - If one pair sum is `0`, then `S = 0`: if `ξ₁ + ξ₂ = 0`, then `ξ₃ + ξ₄ = 0` as well, the pairs
    `{1, 2}` and `{3, 4}` contribute `0`, and the other four cancel because `Γ` is odd. Any other
    pair sum is the same after renaming the frequencies.

**Checks.**

- The factor `(N + |ξ₃|)²` cannot be replaced by a higher power of `N + |ξ₃|`. Let `ξ₁` be much
  larger than `ξ₃`, `ξ₃` much larger than `N`, and `|ξ₄| ≤ N/2`. Then `S` is comparable to
  `Γ(ξ₃, ξ₄)`, which is comparable to `1/|ξ₃|`, and so is the right side.
- At high frequencies `S` is not small. Let the frequencies be `K, K, K, −3K` with `K ≥ 2N`. Then
  `S = (5 − 8·4^{−p} + 3·9^{−p})f(K)/K`, which is positive for `p ≥ 1/2`. Here all the pair sums are
  `±2K`, and (S) gives the same size.

*Needs:* §6.1 and §6.3; Mathlib's mean value theorem and Taylor's formula.

### 6.5 The modified energy at a fixed time

Prove, for `1/2 ≤ p < 3/4`, uniformly in `1 ≤ λ ≤ ∞`, that `|E³(u) − E²(u)| ≲ N^{−3/2}‖Iu‖₂³` for
every `u ∈ H^∞(𝕋_λ)`. The function `u` may be complex valued, and it has mean zero when `λ < ∞`.

Compare the paper, Lemma 6.1, p. 18, for two correction terms.

Route: put `v = Iu`, and split `v` into frequency blocks. Let `N₁ ≥ N₂ ≥ N₃` be the sizes of the
three blocks. By §6.4 we may assume that `N₁ > N/2`, and `N₁` and `N₂` are comparable. The
multiplier of `v̂v̂v̂` is then `O(f(N₃)/(N₁²m(N₁)²m(N₃))) = O(m(N₃)/(N₁²m(N₁)²))`. By the
Cauchy–Schwarz inequality in the largest two frequencies, and Bernstein's inequality of §1.1 for the
third, the three blocks contribute at most this factor times `N₃^{1/2}‖v‖₂³`. Since
`N₁²m(N₁)² = N^{2p}N₁^{2−2p}` for `N₁ ≥ 2N`, and `m(x)x^{1/2} ≲ N^{1/2}` for `x ≥ 1`, the sum over
`N₃ ≤ N₁` is `≲ N^{1/2}(1 + log(N₁/N))N^{−2p}N₁^{2p−2}`, and its sum over `N₁ ≥ N/2` is
`≲ N^{1/2−2}`.

*Needs:* §1.1, §6.3 and §6.4.

### 6.6 Almost conservation on the line

Let `1/2 ≤ p < 3/4` and `b > 1/2`. Let `Ω ∈ C_c^∞(ℝ)` be supported in `[−2, 2]`. Prove
that for all `t₀ ∈ ℝ`, with `J = [t₀ − 3, t₀ + 3]`, and all `u ∈ C(J; H^∞(ℝ))` with
`Iu ∈ X^{0,b}_J`,
`|∫ Ω(t − t₀)Λ₄(S; u(t)) dt| ≲ N^{−3}(1 + log N)‖Iu‖⁴_{X^{0,b}_J}`.
The constant depends on `Ω`, and it is uniform when `Ω` runs through a bounded subset of
`C_c^∞([−2, 2])`. Neither the equation nor real values are needed.

The paper estimates the change of its energy `E⁴`, with two correction terms, in Lemma 5.1, p. 15,
and Lemma 5.2, p. 16. Tao, *Nonlinear Dispersive Equations*, p. 215, mentions an unpublished
estimate for one correction term with the bound `O(N^{−3/2+ε})`, and says that `s > −3/4` needs a
second one. For frequencies comparable to `N`, `N^{−3/2}` is the bound that one gets without the
modulations (see the Checks below). The rate `N^{−3}` agrees with the paper. For `s` near `−3/4`,
`E⁴ − E³` is `O(N^{−3+ε})` at every time ((6.14)–(6.15), p. 20), and by Lemma 5.2 `E⁴` changes by
`O(N^{−15/4+ε})` in unit time.

Route:
1. *Reduction.* Let `v` be an extension of `Iu` to `ℝ` with `‖v‖_{X^{0,b}} ≤ 2‖Iu‖_{X^{0,b}_J}`, and
   multiply one of the four factors `v` by `Ω(· − t₀)` (§1.4). Replacing all space-time transforms
   by their absolute values does not change the norms. Split each factor into frequency blocks. Let
   `N₁ ≥ N₂ ≥ N₃ ≥ N₄` be the block sizes, and let `v₁, …, v₄` be the corresponding factors. By §6.4
   we may assume that `N₁ > N/2` and that `N₁` and `N₂` are comparable.
2. *Modulations.* The modulations of the four factors satisfy `σ₁ + σ₂ + σ₃ + σ₄ = −12π²α`. So for
   some `a`, `⟨σ_a⟩ ≳ |α|`, and the integrand can be multiplied by a constant multiple of
   `|α|^{−1/2}⟨σ_a⟩^{1/2}`. Let `F_a` have the transform `⟨σ_a⟩^{1/2}ṽ_a`. Then
   `‖F_a‖₂ ≤ ‖v_a‖_{X^{0,1/2}}`. By (S), what remains is the integral of `F_a` and of the other
   three factors, with a weight that is at most a constant times
   `|α|^{1/2}f(ρ)/(N₁²m(N₁)²(N + N₃)²m(N₃)m(N₄))`.
3. *The integral.* On these blocks,
   `∫∫ F_a ∏_{j≠a} v_j dx dt ≲ κ‖F_a‖₂ ∏_{j≠a}‖v_j‖_{X^{0,b}}`, where `κ = N₁^{−1}N₃^{1/2}` if
   `N₃ ≤ cN₁`, and `κ = N₁^{−1/2}` otherwise. Since `b > 1/2`, (E1) can be summed over the
   modulations. So if `|ξ_i² − ξ_j²| ≳ N₁²` on the supports, then
   `‖v_iv_j‖₂ ≲ N₁^{−1}‖v_i‖_{X^{0,b}}‖v_j‖_{X^{0,b}}`. By Bernstein's inequality, a factor of block
   size `M` can be put in `L^∞` in `x` at the cost of `M^{1/2}`, both for `v_j ∈ L^∞_tL²_x` and for
   `F_a ∈ L²_tL²_x`.
   - **`N₃ ≤ cN₁`.** Pair one of the two high factors with a low one by (E1). If `a ∈ {1, 2}`, take
     the other high factor and `v₃`, and put `v₄` in `L^∞`. If `a = 4`, take `v₁v₃`, and put `F₄` in
     `L²_tL^∞_x` and `v₂` in `L^∞_tL²_x`. If `a = 3`, take `v₁v₄`, and put `F₃` in `L²_tL^∞_x` and
     `v₂` in `L^∞_tL²_x`.
   - **`N₃ > cN₁` and `N₄ ≤ c′N₁`**, where `c′` is small compared with `c`. If `a ≠ 4`, choose
     `i ∈ {1, 2, 3}` with `i ≠ a`. Apply (E1) to `v_iv₄`, and put the third of these factors in
     `L^∞`, at the cost of `N₁^{1/2}`. If `a = 4`, then `ξ₁ + ξ₂ + ξ₃ = −ξ₄` is small compared with
     `N₁`. If the numbers `|ξ₁|`, `|ξ₂|` and `|ξ₃|` were all nearly equal, then the sum would not be
     small. So at every point some pair satisfies `|ξ_i² − ξ_j²| ≳ N₁²`. Divide the integral into
     three parts, according to this pair, and apply (E1) to the corresponding part of the product
     `v_iv_j`. Put `F₄` in `L²_tL^∞_x` and the third factor in `L^∞_tL²_x`.
   - **All block sizes comparable.** If `N₄ ≥ 2`, use Hölder's inequality with `F_a ∈ L²` and the
     other three factors in `L⁶`, and §2.4. Each `L⁶` norm gains `N₁^{−1/6}`. If `N₄ = 1`, all the
     sizes are bounded, and Bernstein's inequality is enough.
4. *Sums.* Use `x^{1/2}f(x) ≲ N^{1/2}` for `x > 0`, and that `N₁²m(N₁)²` is comparable to
   `N^{2p}N₁^{2−2p}` for `N₁ > N/2`. In each case below, the bound is for the product of the weight
   and `κ`.
   - **`N₃ ≤ cN₁` and `N₃ ≤ N`.** Here `|α| ≲ N₁²N₃`, so the product is
     `≲ N₃N^{−2−2p}N₁^{2p−2}`. There are at most `1 + log₂ N₃` sizes `N₄`.
   - **`N₃ ≤ cN₁`, `N₃ > N` and `N₄ ≤ cN₃`.** Here `|α|` is comparable to `N₁²N₃`, and `f(ρ)` to
     `m(N₄)²`. The product is
     `≲ N₃^{−1}m(N₃)^{−1}N^{−2p}N₁^{2p−2}`, and `m(N₃)^{−1} ≲ (N₃/N)^p`. The sum over `N₁ ≥ N₃` is
     `≲ N^{−3p}N₃^{3p−3}`, and there are at most `1 + log₂ N₃` sizes `N₄`.
   - **`N₃ ≤ cN₁`, `N₃ > N` and `N₄ > cN₃`.** Put `e = ξ₃ + ξ₄`. Then `|α|` is comparable to
     `N₁²|e|`, and `|e|^{1/2}f(ρ) ≲ N^{1/2}`, both for `ρ = |e|` and when `ρ` and `|e|` are
     comparable to `N₃`. The product is `≲ N^{1/2−4p}N₃^{2p−3/2}N₁^{2p−2}`, and its sum over
     `N₁ ≥ N₃` is `≲ N^{1/2−4p}N₃^{4p−7/2}`.
   - **`N₃ > cN₁` and `N₄ ≤ c′N₁`.** Here `|α|` is comparable to `N₁³`, and `f(ρ)` to `m(N₄)²`. The
     product is `≲ N₁^{−3}m(N₁)^{−3}`, which is comparable to `N^{−3p}N₁^{3p−3}`. There are at most
     `1 + log₂ N₁` sizes `N₄`.
   - **All block sizes comparable.** `|α|^{1/2}f(ρ) ≲ N₁N^{1/2}`: the pair sums are `≲ N₁`, and if
     the smallest is small compared with `N₁`, it is `ρ`. The product is `≲ N^{1/2−4p}N₁^{4p−7/2}`.

   Since `p < 3/4`, the exponents `2p − 2`, `3p − 3` and `4p − 7/2` are negative. So each sum over
   the sizes that remain is `≲ N^{−3}(1 + log N)`.

**Checks.**

- Let all frequencies and pair sums be comparable to `N`. Then `S` is of size `N^{−1}` (Check of
  §6.4) and `α` of size `N³`. With the modulations, the weight is `N^{−1−3/2}`, and the three `L⁶`
  norms give `N^{−1/2}`, so the total is `N^{−3}`. Without the second step, the `L⁴` Strichartz
  estimate, which gains `1/8` derivative in each of the four factors, gives `N^{−1−1/2} = N^{−3/2}`.
- The bound (S) is needed. With Lemma 4.4 of the paper, p. 11, in its place, the product in the
  fourth case, for `N₄ ≤ N`, is `N^{−1−3p}N₁^{3p−2}`. Its sum over `N₁` converges only for
  `p < 2/3`.

*Needs:* §1.1, §§1.3–1.4, §1.7, §2.1, §2.4, §6.1, §6.3 and §6.4.

### 6.7 KdV on the line

Prove the following.
- **A priori bound.** Let `s > −3/4` and `T, R > 0`. There is a constant `C` such that every real
  solution `u ∈ C(ℝ; H^∞(ℝ))` of (KdV) with `‖u(0)‖_{H^s} ≤ R` satisfies `‖u(t)‖_{H^s} ≤ C` for
  `|t| ≤ T`.
- **Global well-posedness.** For real data in `H^s(ℝ)`, `s > −3/4`, the solutions of §4.3 are
  global. For every `T` the map from real data in `H^s(ℝ)` to solutions in `C([−T, T]; H^s(ℝ))` is
  real analytic, and it is Lipschitz on bounded sets. In particular
  (`exists_sobolevNormSq_sub_le_kdv`), for all `T` and `R` there is a constant `C` such that any two
  Schwartz solutions whose data have `H^s` norm at most `R` satisfy
  `‖u(t) − v(t)‖_{H^s} ≤ C‖u(0) − v(0)‖_{H^s}` for `|t| ≤ T`.

See the paper, Theorem 1, p. 6, with its proof in §6, pp. 17–22, and Linares and Ponce, Theorem 8.5,
p. 197, for `s > −3/10` with the energy `E²`.

Route:
1. *Reductions.* For `s ≥ 0` this is §5.2. Let `−3/4 < s < 0`, and choose `p` with
   `max(1/2, −s) ≤ p < 3/4`. By the persistence of regularity in §4.3, it is enough to bound
   `‖u(t)‖_{H^{−p}}` for `0 ≤ t ≤ T`. Negative times follow by `u(t, x) ↦ u(−t, −x)`. We may
   assume that `R, T ≥ 1`.
2. *Constants.* By §6.2 and §1.7 there are `c > 0` and `C₀ ≥ 1`, independent of `N`, with this
   property: if `‖Iu(t₀)‖₂ ≤ c`, then `‖Iu‖_{X^{0,b}_J} ≤ C₀‖Iu(t₀)‖₂`, and
   `‖Iu(t)‖₂ ≤ C₀‖Iu(t₀)‖₂` for `|t − t₀| ≤ 3`. Choose a small `ε₀` with `2C₀ε₀ ≤ c`. Let `N` be
   large, and let `λ` be a multiple of `(N^pR/ε₀)^{2/(3−2p)}` for which
   `‖Iu_λ(0)‖₂ ≤ ε₀`, by the rescaling of §6.1.
3. *Averages.* Let `ω ≥ 0` be a smooth function supported in `(0, 1)` with integral `1`. Let
   `A_n = ∫ ω(t − n)E³(u_λ(t)) dt` for integers `n ≥ 0`, and let
   `Ω(t) = ∫_{−∞}^t (ω(r − 1) − ω(r)) dr`, which is smooth and supported in `[0, 2]`. By §6.3,
   `A_{n+1} − A_n = −(i/2π)∫ Ω(t − n)Λ₄(S; u_λ(t)) dt`. Only these averages over smooth windows are
   compared, and no sharp cut-off in time is used.
4. *Induction.* Suppose that for every `j ≤ n` there is `t_j ∈ [j, j + 1]` with
   `‖Iu_λ(t_j)‖₂ ≤ 2C₀ε₀`. For `n = 0`, take `t₀ = 0`.
   - By the second step with `t₀ = 0`, §6.5 and the definition of `A₀`,
     `A₀ ≤ C₀²ε₀² + Cε₀³`.
   - Apply §6.6 with `t₀ = t_j` and the window `Ω(· + t_j − j)`, whose support lies in `[−1, 2]`.
     This gives `|A_{j+1} − A_j| ≤ CN^{−3}(1 + log N)ε₀⁴` for `j ≤ n`. So if
     `n + 1 ≤ cN³/((1 + log N)ε₀²)` with a small `c`, then `A_{n+1} ≤ 2C₀²ε₀² + Cε₀³`.
   - Since `ω ≥ 0` has integral `1`, some `t_{n+1} ∈ [n + 1, n + 2]` satisfies
     `E³(u_λ(t_{n+1})) ≤ A_{n+1}`. There `‖Iu_λ‖₂ ≤ 2C₀²ε₀`, by the second step with `t₀ = t_n`. So
     §6.5 gives `‖Iu_λ(t_{n+1})‖₂² ≤ 2C₀²ε₀² + Cε₀³ ≤ 4C₀²ε₀²` if `ε₀` is small. The constant `C₀`
     does not grow with `n`.
5. *Conclusion.* The induction must reach `n ≥ λ³T`. Since `λ³` is a multiple of
   `(N^pR/ε₀)^{6/(3−2p)}`, and `6p/(3 − 2p) < 3` for `p < 3/4`, this holds when `N` is large in
   terms of `R`, `T` and `p`. Then `‖Iu_λ(λ³t)‖₂ ≤ 2C₀²ε₀` for `0 ≤ t ≤ T`, and the rescaling of
   §6.1 gives the a priori bound.
6. *Global well-posedness.* The local theory covers `[−T, T]` by a number of time steps that depends
   only on the bound. On each step the solution map is analytic and Lipschitz on bounded sets.
   Approximate the data in `H^s` by real data in `H^∞`.

**Checks.**

- At `p = 3/4` the exponent `6p/(3 − 2p)` is exactly `3`, and the number of steps in the fourth step
  is too small by the factor `1 + log N`. So this argument stops at `s > −3/4`, even without the
  restriction of §3.1.

*Needs:* §1.7, §4.3, §5.2, and §§6.1–6.6.

### Examples

The acceptance examples of this layer are `m(ξ) = |ξ|`, for which `S = 0` and `E³` is the conserved
energy, the frequencies `K, K, K, −3K`, and the configuration that shows that (S) is sharp.

### Dependencies

Layers 1–5. From Mathlib, the mean value inequality, Taylor's formula, and differentiation under the
integral sign.

## Layer 7: KdV on the circle, and mKdV

### 7.1 Almost conservation on circles

Let `p = 1/2`, and let `Ω ∈ C_c^∞(ℝ)` be supported in `[−2, 2]`. Prove that for all `1 ≤ λ < ∞` and
`t₀ ∈ ℝ`, with `J = [t₀ − 3, t₀ + 3]`, and all `u ∈ C(J; H^∞(𝕋_λ))` with mean zero and `Iu ∈ Y⁰_J`,
`|∫ Ω(t − t₀)Λ₄(S; u(t)) dt| ≲ N^{−2}‖Iu‖⁴_{Y⁰_J}`.
The constant depends on `Ω` as in §6.6, and it does not depend on `λ`. Neither the equation nor real
values are needed.

The paper bounds the change of its energy `E⁴`, with two correction terms, by `λ^{0+}N^{−5/2+}`
(Lemma 8.2, p. 36). Its proof uses the quintilinear estimate of Lemma 8.1, p. 34. As stated, that
lemma fails when `w₁w₂w₃` has nonzero mean: let `w₄` and `w₅` be cut-off free solutions at the
frequencies `K` and `−K`, and let `K → ∞`. Corollary 1, p. 28, of the authors' *Multilinear
estimates for periodic KdV equations, and applications* has the projection of `w₁w₂w₃` to the
nonzero frequencies, which is needed. The route below uses neither.

Route: the first two steps are those of §6.6, with `Y⁰` in place of `X^{0,b}` and the fixed cut-off
of §1.6. The component of the extension `v` at frequency `0` is set to `0`, because (S) needs
nonzero frequencies. This does not increase its norm.

3. *The integral.* On blocks of sizes `N₁ ≥ N₂ ≥ N₃ ≥ N₄`,
   `∫∫ F_a ∏_{j≠a} v_j dx dt ≲ N₄^{1/2}‖F_a‖₂ ∏_{j≠a}‖v_j‖_{Y⁰}`. Indeed, put the factor with the
   lowest frequencies in `L^∞_x` by Bernstein's inequality. Put two of the others in `L⁴`, by §2.2
   and `‖·‖_{X^{0,1/3}} ≤ ‖·‖_{Y⁰}`. If `a = 4`, then `F₄` is in `L²_tL^∞_x`, and the remaining
   factor is in `L^∞_tL²_x` by §1.6. If `a ≠ 4`, then `v₄` is in `L^∞_tL^∞_x`, and the remaining
   factor is `F_a ∈ L²`.
4. *Sums.* The weight is that of §6.6. For `p = 1/2`, `N₁²m(N₁)²` is comparable to `NN₁`, and
   `x^{1/2}m(x) ≲ N^{1/2}` and `x^{1/2}f(x) ≲ N^{1/2}`. In each case, the bound is for the product
   of the weight and `N₄^{1/2}`.
   - **`N₃ ≤ cN₁` and `N₃ ≤ N`.** Put `e = ξ₃ + ξ₄`. Then `|α| ~ N₁²|e|`, and the product is
     `≲ |e|^{1/2}N^{−3}N₄^{1/2} ≲ N^{−3}N₃^{1/2}N₄^{1/2}`.
   - **`N₃ ≤ cN₁`, `N₃ > N` and `N₄ ≤ cN₃`.** Here `|e|` is comparable to `N₃`, and `f(ρ)` to
     `m(N₄)²`. The product is
     `≲ N^{−1}N₃^{−3/2}m(N₃)^{−1}·m(N₄)N₄^{1/2}`, which is `≲ N^{−3/2}N₃^{−1}·m(N₄)N₄^{1/2}`.
   - **`N₃ ≤ cN₁`, `N₃ > N` and `N₄ > cN₃`.** As in §6.6, `|e|^{1/2}f(ρ) ≲ N^{1/2}`. The product is
     `≲ N^{−1}·N^{1/2}·N₃^{−2}m(N₃)^{−2}·N₃^{1/2} ≲ N^{−3/2}N₃^{−1/2}`.
   - **`N₃ > cN₁` and `N₄ ≤ c′N₁`.** Here `|α|` is comparable to `N₁³`, and `f(ρ)` to `m(N₄)²`. The
     product is `≲ N₁^{−5/2}m(N₁)^{−3}·m(N₄)N₄^{1/2}`, which is
     `≲ N^{−3/2}N₁^{−1}·m(N₄)N₄^{1/2}`.
   - **All block sizes comparable.** As in §6.6, `|α|^{1/2}f(ρ) ≲ N₁N^{1/2}`. The product is
     `≲ N₁N^{1/2}·N₁^{−4}m(N₁)^{−4}·N₁^{1/2} ≲ N^{−3/2}N₁^{−1/2}`.

   In the first three cases nothing decays in `N₁`, but `N₁` and `N₂` are comparable. So the sum
   over `N₁` follows from the Cauchy–Schwarz inequality, without a logarithm. In the second and
   fourth cases, the sum over `N₄` gives `N^{1/2}(1 + log(N₃/N))` and `N^{1/2}(1 + log(N₁/N))`. The
   sums over the remaining sizes are then `≲ N^{−2}`.

**Checks.**

- Smooth windows matter here. A sharp cut-off in time is bounded on `X^{0,b}` only for `b < 1/2`. It
  would give at most the factor `|α|^{−1/2+ε}` in the second step, and so a factor `N₁^{2ε}` in the
  first three cases, where nothing decays in `N₁`.
- If all frequencies and pair sums are comparable to `N`, the weight is `N^{−5/2}`, as in the Check
  of §6.6. The third step costs `N^{1/2}`, while on the line it gains `N^{−1/2}`. So the total here
  is `N^{−2}`.

*Needs:* §§1.1, 1.4, 1.6 and 1.7, §2.2, and §§6.1–6.6.

### 7.2 KdV on the circle

Prove the following.
- **A priori bound.** Let `s ≥ −1/2` and `T, R > 0`. There is a constant `C` such that every real
  solution `u ∈ C(ℝ; H^∞(𝕋))` of (KdV) with `‖u(0)‖_{H^s} ≤ R` satisfies `‖u(t)‖_{H^s} ≤ C` for
  `|t| ≤ T`.
- **Global well-posedness.** For real data in `H^s(𝕋)`, `s ≥ −1/2`, the solutions of §4.4 are
  global. For every `T` and every mean value `c`, the map from real data in `H^s(𝕋)` with mean `c`
  to solutions in `C([−T, T]; H^s(𝕋))` is Lipschitz on bounded sets. In particular
  (`exists_periodicSobolevNormSq_sub_le_kdv`), for all `T` and `R` there is a constant `C` such that
  any two smooth solutions of period `1` whose data have the same mean and `H^s` norm at most `R`
  satisfy `‖u(t) − v(t)‖_{H^s} ≤ C‖u(0) − v(0)‖_{H^s}` for `|t| ≤ T`.

See the paper, Theorem 2, p. 6, with its proof in §8.3, p. 36.

Route: by the change of variables that removes the mean, we may assume mean zero: the mean `c` is at
most `R` in absolute value, and the change of variables translates by `6ct` and subtracts `c`. By
persistence (§4.4) and §5.2, only `s = −1/2` has to be treated. Argue as in §6.7, with these
changes:
- `p = 1/2`, and `X^{0,b}` is replaced by `Y⁰`. The constants of the second step are uniform in `λ`,
  with `ε₀ = ε₁(1 + log λ)^{−1/2}` for a small `ε₁ > 0`.
- `λ = C₁N^{1/2}(1 + log N)^{1/2}`, where `C₁ ≥ 1` is large in terms of `R`, and `N ≥ C₁²`. Then
  `1 + log λ ≲ 1 + log N` with an absolute constant, and
  `‖Iu_λ(0)‖₂ ≲ λ^{−1}N^{1/2}R = C₁^{−1}R(1 + log N)^{−1/2}`. So `‖Iu_λ(0)‖₂ ≤ ε₀` if `C₁` is large.
- By §7.1, `|A_{j+1} − A_j| ≲ N^{−2}ε₀⁴`. So the induction reaches every `n ≤ cN²`. It must reach
  `λ³T = C₁³N^{3/2}(1 + log N)^{3/2}T`, which is smaller than `cN²` for large `N`.

**Checks.**

- The means must agree. Let `T, R > 0`, fix `t ∈ (0, T]`, and let `0 < r ≤ 1`. For `k ≥ 1`, let `u`
  be the solution that equals `r⟨k⟩^{−s}cos(2πkx)` at time `t`. Apply the Lipschitz bound above to
  `u` and the solution `0`, backwards from time `t`. It gives `‖u(0)‖_{H^s} ≤ Cr`, where `C` does
  not depend on `k` or `r`. Choose `r` with `Cr < R`, and let `k → ∞`. The solution with data
  `u(0) + c` is `u(·, x + 6c·) + c`. For `c = 1/(12kt)`, the translation `6ct` at time `t` is half a
  wavelength, so there the two solutions are far apart in `H^s`, although their data differ only by
  the constant `c → 0`. So the flow on all of `H^s(𝕋)` is not uniformly continuous in `H^s`, for any
  `s ≥ −1/2`.

*Needs:* §4.4, §5.2, §§6.1–6.5, §6.7 and §7.1.

### 7.3 A bound for mKdV from a bound for KdV

Let `v ∈ C(ℝ; H^∞)` be a real solution of (mKdV) on `ℝ` or on `𝕋`, and let `u = v_x + v²` if
`μ = 1`, and `u = −v² + iv_x` if `μ = −1` (§5.3). Let `1/4 < s < 1/2` on the line, and let `s = 1/2`
on the circle. Prove that for all `T, R > 0` there is a constant `C` such that `‖v(0)‖_{H^s} ≤ R`
implies `‖v(t)‖_{H^s} ≤ C` for `|t| ≤ T`.

See the paper, Lemmas 9.1–9.2, pp. 37–38, for `μ = 1`, and §9.2, pp. 39–41, for `μ = −1`, on the
line. Its §9.3, p. 41, says that Lemmas 9.2 and 9.3 extend to circles of length `λ`. It does not
discuss the mean of `u`.

Route: by §5.1, `‖v(t)‖₂` is constant, and `‖v‖_{H^s} ≲ ‖v‖₂ + ‖v_x‖_{H^{s−1}}`.
- **`μ = 1`.** Here `u` is real, and `‖u(0)‖_{H^{s−1}}` is bounded in terms of `R` (§5.3). So §6.7
  or §7.2 bounds `‖u(t)‖_{H^{s−1}}` for `|t| ≤ T`. On the line, `s − 1 < −1/2`, and
  `‖v²‖_{H^{s−1}} ≲ ‖v‖₂²` by §1.1. On the circle, the last bound for products in §1.1 with `θ = 1`
  gives `‖v²‖_{H^{−1/2}} ≲ ‖v‖₂^{3/2}‖v‖_{H^{1/2}}^{1/2}`, and the last factor can be absorbed.
- **`μ = −1`.** Here `v_x` is the imaginary part of `u`, so it is enough to bound `u` in `H^{s−1}`.
  Since `u` is complex, `E²(u)` is not `‖Iu‖₂²`. But `I(v²)` and `Iv_x` are real, so
  `Re E²(u) = ‖I(v²)‖₂² − ‖Iv_x‖₂²` and `‖Iu‖₂² = 2‖I(v²)‖₂² − Re E²(u)`. Run the arguments of §6.7
  and §7.2 with `p = 1 − s`. §§6.2–6.6 and §7.1 hold for complex solutions. The averages `A_n` are
  now complex. Choose `t_{n+1}` so that `−Re E³(u_λ(t_{n+1})) ≤ −Re A_{n+1} ≤ |A_{n+1}|`. By §6.5,
  the number `−Re E²` at this time is then at most `|A_{n+1}| + CN^{−3/2}‖Iu_λ‖₂³`. The only new
  point is a bound for `2‖I(v_λ²)‖₂²` by `ε₀²/4 + ‖Iu_λ‖₂²/4`, where
  `v_λ(t, x) = λ^{−1}v(λ^{−3}t, λ^{−1}x)`, so that `u_λ = −v_λ² + i∂ₓv_λ` and
  `‖v_λ‖₂² = λ^{−1}‖v‖₂²`.
  - *Line.* `‖I(v_λ²)‖₂ ≤ ‖m‖_{L²(ℝ)}‖v_λ²‖₁ ≲ N^{1/2}λ^{−1}‖v‖₂²`. This tends to `0` as `N → ∞`,
    because `λ` is a multiple of `N^{2p/(3−2p)}`, and `2p/(3 − 2p) > 1/2` for `p > 1/2`.
  - *Circle.* Here `p = 1/2`. The mean of `u_λ` is `c = −λ^{−2}‖v‖₂²`, which is real and does not
    depend on time. So `w(t, x) = u_λ(t, x − 6ct) − c` solves (KdV) and has mean zero. Since `I`
    commutes with translations and fixes constants, `‖Iw‖₂² = ‖Iu_λ‖₂² − λc²` and
    `E²(w) = E²(u_λ) − λc²`. Hence `‖Iw‖₂² = 2‖I(v_λ² + c)‖₂² − Re E²(w)`, where `v_λ² + c` has mean
    zero. Put `q = v_λ²`. Then `|q̂(ξ)| ≤ ‖v_λ‖₂²` for all `ξ`. Since one of two frequencies with
    sum `ξ` has size at least `|ξ|/2`, for `|ξ| ≥ 4N` also `|q̂(ξ)| ≲ ‖v_λ‖₂(N|ξ|)^{−1/2}‖I∂ₓv_λ‖₂`.
    Use the first bound for `|ξ| ≤ 4N` and the second for `|ξ| > 4N`, where `m(ξ)² = N/|ξ|`. Since
    `‖I∂ₓv_λ‖₂ ≤ ‖Iw‖₂`, this gives `‖I(q + c)‖₂² ≲ Nλ^{−2}‖v‖₂⁴ + N^{−1}λ^{−1}‖v‖₂²‖Iw‖₂²`. Let
    `λ = C₁N^{1/2}(1 + log N)^{1/2}` and `N ≥ C₁²`, as in §7.2. Then the first term is
    `C₁^{−2}(1 + log N)^{−1}‖v‖₂⁴`, which is at most a constant times `C₁^{−2}‖v‖₂⁴·ε₀²/ε₁²`. The
    factor of `‖Iw‖₂²` in the second term is at most `C₁^{−1}‖v‖₂²`. So both have the required size
    if `C₁` is large in terms of `R`. Run the induction for `w`. Its constants again do not grow
    with `n`.

**Checks.**

- The conserved mass is needed for `μ = −1`. For a constant `v ≠ 0` on `𝕋`, `u = −v²` and
  `v_x = 0`, so `Re E²(u)` is positive. Without the term `2‖I(v²)‖₂²`, the bound for `‖Iu‖₂²` would
  be negative.

*Needs:* §1.1, §5.1, §5.3, §§6.1–6.7, §7.1 and §7.2.

### 7.4 Global well-posedness of mKdV

Let `μ ∈ {1, −1}`. Prove the following.
- **The line.** For `s > 1/4`, the solutions of §4.3 with real data in `H^s(ℝ)` are global. For
  every `T` the map from real data in `H^s(ℝ)` to solutions in `C([−T, T]; H^s(ℝ))` is real
  analytic, and it is Lipschitz on bounded sets. In particular (`exists_sobolevNormSq_sub_le_mkdv`),
  for all `T` and `R` there is a constant `C` such that any two Schwartz solutions whose data have
  `H^s` norm at most `R` satisfy `‖u(t) − v(t)‖_{H^s} ≤ C‖u(0) − v(0)‖_{H^s}` for `|t| ≤ T`.
- **The circle.** For `s ≥ 1/2`, the solutions of §4.4 with real data in `H^s(𝕋)` are global. For
  every `T` and every `A ≥ 0`, the map from real data in `H^s(𝕋)` with `‖v(0)‖₂² = A` to solutions
  in `C([−T, T]; H^s(𝕋))` is Lipschitz on bounded sets. In particular
  (`exists_periodicSobolevNormSq_sub_le_mkdv`), the same bound holds for any two smooth solutions of
  period `1` whose data have the same `L²` norm, and `H^s` norm at most `R`.

See the paper, Theorems 3 and 4, p. 6.

Route: for `1/4 < s < 1/2` on the line and for `s = 1/2` on the circle, combine §7.3 with the local
theory, as in the last step of §6.7. The other values of `s` follow by the persistence of regularity
in §4.3 and §4.4.

**Checks.**

- The `L²` norms must agree on the circle. The renormalized equation is cubic, and its flow is
  Lipschitz on bounded sets of data with any `L²` norms (§4.4). But undoing the renormalization
  translates `w` by `6μAt`, where `A = ‖v(0)‖₂²`. Changing `A` by `1/(12kt)` moves a wave of
  frequency `k` by half a wavelength at time `t`, as in the Check of §7.2.

*Needs:* §4.3, §4.4, §5.2, §6.7 (its last step) and §7.3.

### Examples

The acceptance examples of this layer are the two solutions of (KdV) whose data differ by a small
constant, and the bound of `‖I(v²)‖₂` by the conserved mass of `v`.

### Dependencies

Layers 1–6.

## Layer 8: failure of uniform continuity below the thresholds

Each statement in §§8.2–8.5 concerns a flow on smooth or Schwartz data, which is defined by §5.2. It
says that this flow is not uniformly continuous in `H^s`, in the sense of the Conventions. It says
nothing about continuity. Since the statements hold for all `R > 0`, it is enough to prove them for
small `R`.

### 8.1 Small travelling waves on the circle

Let `C_k(x) = cos(2πkx)`. Prove that there is `ε₁ > 0` with the following properties.
- **KdV.** For `|ε| ≤ ε₁` there are a smooth even function `U_ε` of period `1` with mean zero and a
  number `c(ε)` such that `U_ε(x − c(ε)t)` solves (KdV). Moreover `U_ε = ε(C₁ + ψ_ε)`, where `ψ_ε`
  is orthogonal to `1` and `C₁` in `L²(𝕋)`. The map `ε ↦ ψ_ε ∈ H²(𝕋)` is analytic, and
  `ψ_ε = −(ε/(8π²))C₂ + O(ε²)`. The number `c(ε)` is an analytic function of `ε²`, and
  `c(ε) = −4π² + (3/(8π²))ε² + O(ε⁴)`.
- **mKdV.** For `|ε| ≤ ε₁` and `|m| ≤ ε₁` there are a smooth even function `U_{ε,m}` of period `1`
  with mean `m` and a number `c(ε, m)` such that `U_{ε,m}(x − c(ε, m)t)` solves (mKdV). Moreover
  `U_{ε,m} = m + ε(C₁ + ψ_{ε,m})`, where `ψ_{ε,m}` is orthogonal to `1` and `C₁`. It is analytic in
  `(ε, m)` with values in `H²(𝕋)`, where its norm is `O(|ε|(|ε| + |m|))`. The numbers `c(ε, m)` and
  `‖U_{ε,m}‖₂²` are analytic functions of `(ε², m²)`. They satisfy
  `c(ε, m) = −4π² − 6μm² − (3/2)με² + O(ε²(ε² + m²))` and
  `‖U_{ε,m}‖₂² = m² + ε²/2 + O(ε⁴(ε² + m²))`.

Compare Christ, Colliander and Tao, *Asymptotics, frequency modulation, and low regularity
ill-posedness for canonical defocusing equations*, (11.1)–(11.4), p. 42, for `μ = 1` and `m = 0`.
There the existence is left to the reader, and both factors `6N` in (11.4) should be `2N`.

Route: integrate the equation for `U` once. The constant is determined by the mean, so for (KdV)
`U″ − cU = 3P_{≠0}(U²)`, and for (mKdV) and `V = U − m`, `V″ − cV = 2μP_{≠0}((m + V)³)`. Put
`c = −4π² + γ`, or `c = −4π² − 6μm² + γ`, and `ε(C₁ + ψ)` in place of `U`, or of `V`. Then divide by
`ε`. The equations become
`(∂ₓ² + 4π²)ψ − γ(C₁ + ψ) − 3εP_{≠0}((C₁ + ψ)²) = 0` and
`(∂ₓ² + 4π²)ψ − γ(C₁ + ψ) − 6μmεP_{≠0}((C₁ + ψ)²) − 2με²P_{≠0}((C₁ + ψ)³) = 0`.
- *Existence.* The left sides are polynomial maps from pairs `(ψ, γ)`, where `ψ` runs through the
  even functions in `H²(𝕋)` that are orthogonal to `1` and `C₁`, to the even functions in `L²(𝕋)`
  with mean zero. They depend analytically on the parameters. At `ψ = 0`, `γ = 0` and `ε = 0` they
  vanish, and their derivative `(ψ̇, γ̇) ↦ (∂ₓ² + 4π²)ψ̇ − γ̇C₁` is an isomorphism, because
  `∂ₓ² + 4π²` multiplies `C_k` by `−4π²(k² − 1)`. Use the analytic implicit function theorem. By the
  equation, the waves are smooth.
- *Symmetries.* The translation by half a period maps `C₁` to `−C₁`, and for (mKdV) the map `U ↦ −U`
  also preserves the equation. By uniqueness, `γ` and `‖ψ‖₂` are even in `ε`, and in `m`.
- *Expansions.* Use `P_{≠0}(C₁²) = C₂/2` and `C₁³ = (3C₁ + C₃)/4`, and compare the coefficients of
  `C₁`, `C₂` and `C₃`.

**Checks.**

- At `ε = 0` and `m = 0` the speed `−4π²` is that of the free solution
  `W(t)C₁ = cos(2π(x + 4π²t))`.
- The renormalized equation for `m = 0`: since `‖U_{ε,0}‖₂² = ε²/2 + O(ε⁶)`, the renormalization
  changes the speed to `−4π² + (3/2)με² + O(ε⁴)`. So it reverses the sign of the correction of order
  `ε²`, but does not remove it.
- Before the division by `ε`, the linearized equation at `ε = 0` is not invertible: there `U = 0` is
  a solution for every `c`.

*Needs:* §1.1 and §3.4 (the projection `P_{≠0}`); Tau Ceti's
`HasStrictFDerivAt.analyticAt_implicitFunctionOfProdDomain`.

### 8.2 The circle

Prove that the following flows are not uniformly continuous in `H^s`.
- (KdV) for `−2 ≤ s < −1/2`, on smooth real data of period `1` with mean zero
  (`exists_le_periodicSobolevNormSq_sub_kdv`).
- (mKdV) for `−1 ≤ s < 1/2` and `μ ∈ {1, −1}`, on smooth real data of period `1`. Moreover, for
  given `T` and `R` the pairs of data that violate uniform continuity can be chosen with equal `L²`
  norms (`exists_le_periodicSobolevNormSq_sub_mkdv`). The same holds for the renormalized equation.
- (NLS) for `s < 0` and `μ ∈ {1, −1}`, on smooth data of period `1`
  (`exists_le_periodicSobolevNormSq_sub_nls`).

For (NLS), see Erdoğan and Tzirakis, Theorem 3.32, pp. 97–98, and Burq, Gérard and Tzvetkov (*Math.
Res. Lett.* 9 (2002), 323–335, Theorem 1, p. 324). For `μ = 1`, Christ, Colliander and Tao,
*Asymptotics, frequency modulation*, Theorem 8, p. 7, with the proof on pp. 41–42, treat (mKdV) for
`−1 < s < 1/2` and (KdV) for `−2 < s < −1/2`. Their two solutions of (mKdV) have different `L²`
norms. They get (KdV) from (mKdV) by `M₊`, so the two solutions of (KdV) have different means, which
are unbounded for `s < −1`. The proof below gives equal means and equal norms. When the means
differ, the flow of (KdV) is not uniformly continuous even for larger `s` (Check of §7.2, and
Kappeler and Topalov, *Duke Math. J.* 135 (2006), Lemma A.1, p. 354).

Route: fix `T` and `R`, and let `κ > 0` be small. Let `N → ∞`. In each case there are two solutions
whose main parts are `κN^{−s}` and `κ′N^{−s}` times a wave at frequency `N`, with `0 < κ′ < κ`.
Choose `κ′ = κ′(N)` so that at time `T` the two waves have opposite phases, and show that `κ′ → κ`.
Then the distance of the data tends to `0`, and the distance at time `T` is at least a positive
constant times `κ`.
- *KdV.* Let `ε = κN^{−2−s}` and `u(t, x) = N²U_ε(N(x − N²c(ε)t))`, which solves (KdV) by scaling.
  Let `u′` be the same function for `ε′ = κ′N^{−2−s}`. Since `s ≥ −2`, `ε ≤ κ ≤ ε₁`. The coefficient
  of `u` at frequency `N` is `½κN^{−s}e^{−2πiN³c(ε)t}`. By §8.1 the difference of the phases of `u`
  and `u′` at time `T` is comparable to `N³(ε² − ε′²)T = N^{−1−2s}(κ² − κ′²)T`. Since `s < −1/2`,
  for large `N` one can choose `κ′ < κ` so that it is `π`, and then `κ² − κ′²` is comparable to
  `N^{1+2s}/T → 0`. For `s ≤ 0` and a function `f` of period `1` with mean zero,
  `‖f(N·)‖_{H^s} ≤ N^s‖f‖₂`. So the norms of the data are `≲ κ`, and their distance is
  `≲ N^{2+s}|ε − ε′| = κ − κ′`. At time `T` the coefficients at `±N` differ by `½(κ + κ′)N^{−s}`.
- *mKdV.* Let `ε = κN^{−1−s}`, which is at most `κ`, and let `0 < ε′ ≤ ε`. By §8.1 there is a number
  `m ≥ 0` with `‖U_{ε′,m}‖₂ = ‖U_{ε,0}‖₂` and `m² = ½(ε² − ε′²)(1 + O(ε²))`. So
  `c(ε, 0) − c(ε′, m) = 6μm² − (3/2)μ(ε² − ε′²) + O(ε²(ε² − ε′²))`, which is
  `(3/2)μ(ε² − ε′²)(1 + O(ε²))`. Let `v(t, x) = NU_{ε,0}(N(x − N²c(ε, 0)t))` and
  `v′(t, x) = NU_{ε′,m}(N(x − N²c(ε′, m)t))`. These solutions have equal `L²` norms, and the mean of
  `v′` is `Nm`. The phases at frequency `N` are opposite at time `T` if
  `3πN³(ε² − ε′²)T(1 + O(ε²)) = π`. For large `N` such an `ε′ < ε` exists, because
  `N³ε² = κ²N^{1−2s}` and `s < 1/2`. Then `κ² − κ′² = N^{2+2s}(ε² − ε′²)` is comparable to
  `N^{2s−1}/T → 0`, and `Nm` is comparable to `(NT)^{−1/2} → 0`. The norm of the constant `Nm` in
  `H^s` is `Nm`. For functions `f` with mean zero, `‖f(N·)‖_{H^s}` is at most `N^s‖f‖₂` if `s ≤ 0`,
  and `N^s‖f‖_{H^s}` if `s ≥ 0`. So the distance of the data is `≲ Nm + N^{1+s}(|ε − ε′| + ε²m)`,
  which tends to `0`. For the renormalized equation, both solutions are translated in the same way,
  because their `L²` norms are equal.
- *NLS.* Let `u(t, x) = a·exp(i(2πNx − (4π²N² + μa²)t))` with `a = R⟨N⟩^{−s}`, and let `u′` be the
  same function for `a′ = (a² − π/T)^{1/2}`. Since `s < 0`, `a → ∞`. The distance of the data is
  `⟨N⟩^s(a − a′) ≤ ⟨N⟩^sπ/(Ta) → 0`, and the distance at time `T` is `⟨N⟩^s(a + a′) ≥ R`.

**Checks.**

- The choice of `κ′` shows where the thresholds come from. For (KdV) with `s = −1/2`, `κ² − κ′²`
  would be comparable to `1/T`, and for (mKdV) with `s = 1/2` likewise. This agrees with §7.2 and
  §7.4.
- For (mKdV) the condition of equal `L²` norms makes the statement stronger. Without it, uniform
  continuity also fails for `s ≥ 1/2`, as in the Check of §7.4.

*Needs:* §5.2 and §8.1.

### 8.3 NLS on the line

Let `s < 0` and `μ ∈ {1, −1}`. Prove that the flow of (NLS) on `𝓢(ℝ)` is not uniformly continuous in
`H^s` (`exists_le_sobolevNormSq_sub_nls`). Prove first the following. Let `χ ∈ C_c^∞(ℝ)` be real
with `0 ≤ χ ≤ 1` and `χ = 1` on `[−1, 1]`. For `0 < a ≤ 1` and `0 < ν ≤ 1`, let `φ_{a,ν}` be the
solution of `i∂ₜφ + ν²∂ₓ²φ = μ|φ|²φ` with `φ(0) = aχ`, and let `φ_{a,0}(t) = aχ·exp(−iμa²χ²t)`.
- **Small dispersion.** For every `T₀ > 0` and every integer `k ≥ 1` there are `C` and `ν₀ > 0` such
  that `‖φ_{a,ν}(t) − φ_{a,0}(t)‖_{H^k} ≤ Cν²` for `0 ≤ t ≤ T₀`, `0 < a ≤ 1` and `0 < ν ≤ ν₀`.

See Christ, Colliander and Tao, *Ill-posedness for nonlinear Schrödinger and wave equations*,
Theorem 1, p. 4, Lemma 2.1, p. 10, and the proof on pp. 10–15, for both signs and all `s < 0`.
Linares and Ponce, Theorem 5.12, p. 116, prove the case `μ = −1` and `−1/2 < s < 0` with solitons.
Tao, *Nonlinear Dispersive Equations*, sketches the case `μ = 1` on p. 184, from Proposition 3.35,
p. 175. In this sketch `ελ` should be comparable to `|v|^{2s}`, and `ε` small compared with
`|v|^{s + 1/2}`. For large `|v|`, a fixed `ε` satisfies this if `s > −1/2`, but not if `s < −1/2`.

Route:
- *Small dispersion.* `φ_{a,0}` solves the equation without the term `ν²∂ₓ²φ`. So the difference `d`
  solves the equation with the cubic terms `μ(|φ_{a,0} + d|²(φ_{a,0} + d) − |φ_{a,0}|²φ_{a,0})`, and
  with the forcing term `−ν²∂ₓ²φ_{a,0}`. The linear group is unitary on `H^k`, which is an algebra.
  Use Grönwall's inequality as long as `‖d‖_{H^k} ≤ 1`, and continue. The sign of `μ` plays no role.
- *The solutions.* Let `N → ∞`, put `σ = −s` and `ν = N^{−σ}`, and let
  `u_a(t, x) = N^σ·exp(i(2πNx − 4π²N²t))·φ_{a,ν}(N^{2σ}t, x − 4πNt)`. This solves (NLS), by scaling
  and the Galilean transformation.
- *Norms.* Let `‖f‖_{(N)}` be the norm of `N^σe^{2πiNx}f` in `H^s`. Its square is
  `∫(N/⟨N + ξ⟩)^{2σ}|f̂(ξ)|² dξ`. So `‖f‖_{(N)} ≤ N^σ‖f‖₂`. Since `N ≤ √2⟨N + ξ⟩⟨ξ⟩`, dominated
  convergence gives `‖f‖_{(N)} → ‖f‖₂` for every fixed `f ∈ H^σ`.
- *Conclusion.* Let `R > 0` and `0 < δ < 1`. Let `a = min(1, R/(2‖χ‖₂))` and `a′ = (1 − δ)a`, and
  let `T₀ = π/(a² − a′²)`. The norms of the data tend to `a‖χ‖₂` and `a′‖χ‖₂`, and their distance to
  `δa‖χ‖₂`. At time `T₀N^{−2σ}`, which tends to `0`, the distance of the two solutions is
  `‖φ_{a,ν}(T₀) − φ_{a′,ν}(T₀)‖_{(N)}`. Replacing `φ_{a,ν}` and `φ_{a′,ν}` by `φ_{a,0}` and
  `φ_{a′,0}` changes it by at most `N^σ·2Cν² = 2CN^{−σ}`. So it tends to
  `‖φ_{a,0}(T₀) − φ_{a′,0}(T₀)‖₂`. On `[−1, 1]` these two functions have opposite phases, so this is
  at least `√2(a + a′) ≥ √2a`, which does not depend on `δ`.

**Checks.**

- The power `ν²` matters: the norm `‖·‖_{(N)}` is only bounded by `N^σ` times the `L²` norm, and
  `ν = N^{−σ}`. So an error `O(ν)` would not be enough without a separate treatment of frequencies
  near `−N`.
- For `s = 0` the same solutions have `ν = 1`, and nothing tends to `0`. This agrees with §4.5.

*Needs:* §4.5, §4.6 and §5.2; NonlinearSchrodingerEquations §2.2; IncompressibleFluids §3.3 (N10)
for products in `H^k(ℝ)`; Mathlib's Grönwall inequality and dominated convergence.

### 8.4 mKdV on the line

Let `−1/2 < s < 1/4` and `μ ∈ {1, −1}`. Prove that the flow of (mKdV) on real Schwartz data is not
uniformly continuous in `H^s` (`exists_le_sobolevNormSq_sub_mkdv`).

For `μ = 1` and `−1/4 < s < 1/4`, see Christ, Colliander and Tao, *Asymptotics, frequency
modulation*, Theorem 4, p. 5, with the proof on pp. 19–24. For `s < 0`, (6.5)–(6.6), p. 24, bound
the error after scaling by `λ^{1/2}` times its norm in `H^{1/4}` before scaling, where `λ` is the
parameter of the scaling. This leads to the condition `s > −1/4`. Other solutions are constructed by
energy estimates on pp. 24–35. Page 35 says that a symmetry makes their low frequencies small, which
matters near `s = −1/2`. It omits the details, and how Theorem 4 follows. The fourth step below
treats the low frequencies with Duhamel's formula. For `μ = −1` see Linares and Ponce, pp. 179–180,
who sketch the argument of Kenig, Ponce and Vega (*Duke Math. J.* 106 (2001), 617–633) with
breathers.

Route:
1. *Approximate solutions.* Let `φ = φ_{a,ν}` be as in §8.3, with a fixed `ν`, and let
   `w(t, z) = φ(t, νz)`, which solves (NLS) with the same `μ`. For `N ≥ 1` put `θ = Nx + N³t`,
   `y = x + 3N²t` and `Z(t, y) = (6N)^{−1/2}w(t, (3N)^{−1/2}y)`. Let `v₁ = 2Re(e^{−iθ}Z)`,
   `Z₃ = −(μ/4)N^{−2}Z³`, `v₃ = 2Re(e^{−3iθ}Z₃)` and `v₀ = v₁ + v₃`, where `Z` and `Z₃` are
   evaluated at `(t, y)`. Then `(∂ₜ + ∂ₓ³)v₀ − 2μ∂ₓ(v₀³)` is the sum `r` of
   - `2Re(e^{−iθ}(∂_y³Z − 6μ∂_y(|Z|²Z)))`;
   - `2Re(e^{−3iθ}(4μ∂_y(Z³) + ∂ₜZ₃ − 9iN∂_y²Z₃ + ∂_y³Z₃))`;
   - `−2μ∂ₓ(3v₁²v₃ + 3v₁v₃² + v₃³)`.

   Here (NLS) removes the terms of size `N^{−1/2}` with the factor `e^{−iθ}`, and `24iN³Z₃` removes
   those with the factor `e^{−3iθ}`. The terms that are left have size `O(N^{−2})`, and they live on
   the scale `N^{1/2}`. Each derivative costs a factor `N`. So on `[0, T₀]` and for every `j`,
   `‖∂ₓ^j r‖₂ ≲ N^{j−7/4}` and `‖∂ₓ^j v₀‖_∞ ≲ N^{j−1/2}`.
2. *The error.* Let `v` be the solution of (mKdV) with `v(0) = v₀(0)`, let `e = v − v₀`, and put
   `G = 2μ(3v₀²e + 3v₀e² + e³)`. Then `e(0) = 0` and `∂ₜe + ∂ₓ³e = ∂ₓG − r`. Let `Y(t)²` be the sum
   of `N^{−2j}‖∂ₓ^j e(t)‖₂²` over `j ≤ 2`. Then `‖∂ₓ^j e‖_∞ ≤ N^{j+1/2}Y` for `j ≤ 1`. Differentiate
   `‖∂ₓ^j e‖₂²` for `j ≤ 2`, and integrate by parts in the terms that contain `∂ₓ^{j+1}e`. With the
   bounds of the first step, such as `‖∂ₓ(v₀²)‖_∞ ≲ 1`, this gives
   `|(d/dt)Y²| ≲ Y² + NY³ + N²Y⁴ + N^{−7/4}Y`. So `Y ≲ N^{−7/4}` as long as `NY ≤ 1`, and for large
   `N` this holds on `[0, T₀]`. Hence `‖e(t)‖_{H^σ} ≲ N^{σ−7/4}` for `0 ≤ σ ≤ 2` and `0 ≤ t ≤ T₀`.
3. *Scaling.* For `ρ ≥ 1` and a function `f` of `x`, let `f^ρ(x) = ρf(ρx)`. If `v` solves (mKdV),
   then so does `ρv(ρ³t, ρx)`. The square of the norm of `f^ρ` in `H^s` is `ρ∫⟨ρη⟩^{2s}|f̂(η)|² dη`.
   Let `b > 0`, and choose `ρ` so that `3^{−1/2}(2π)^{−2s}N^{2s−1/2}ρ^{1+2s} = b²`. Since
   `−1/2 < s < 1/4`, `ρ → ∞`. The transform of `v₁(t)` is concentrated near `±N/2π` at the scale
   `N^{−1/2}`. So for `0 ≤ t ≤ T₀` the norm of `v₁(t)^ρ` in `H^s` is `b(‖w(t)‖₂ + o(1))`, and that
   of `v₃(t)^ρ` tends to `0`. The first statement also holds for the difference of two such
   functions with the same `N`, and with the difference of the two functions `w`.
4. *The error after scaling.* The norm of `e(t)^ρ` in `H^s` tends to `0`, uniformly in
   `0 ≤ t ≤ T₀`.
   - For `s ≥ 0` it is at most `ρ^{1/2+s}‖e‖_{H^s} ≲ ρ^{1/2+s}N^{s−7/4}`, and this is comparable to
     `bN^{−3/2}`. For `s < 0`, the same bound holds for the part of `e` with `|η| ≥ N/(8π)`.
   - Let `s < 0` and `|η| ≤ N/(8π)`. By Duhamel's formula, `|ê(t, η)|` is at most the integral of
     `2π|η||Ĝ(t′, η)| + |r̂(t′, η)|` over `0 ≤ t′ ≤ t`. Here `‖G‖₂ ≲ N^{−1}‖e‖₂ ≲ N^{−11/4}`. Since
     `−1 < s < 0`, `⟨ρη⟩^s|η| ≤ ρ^s|η|^{1+s} ≲ ρ^sN^{1+s}`. So the contribution of `G` is
     `≲ ρ^{1/2+s}N^{s−7/4}`, as before. All terms of `r` are of the form `e^{−ijθ}f(t, N^{−1/2}y)`
     with odd `j`. Here `f(t, ·)` is in `𝓢(ℝ)`, and its seminorms are bounded by powers of `N`,
     uniformly in `t`. So at these frequencies `r̂` is `O(N^{−K})` in `L²` for every `K`, and the
     scaling costs at most `ρ^{1/2}`.
5. *Conclusion.* Let `R > 0` and `0 < δ < 1/2`. Choose `a = 1`, `a′ = 1 − δ` and
   `T₀ = π/(a² − a′²)`. Choose `ν` so small that at time `T₀` the functions `φ_{a,ν}` and `φ_{a′,ν}`
   are within `1/4` of `φ_{a,0}` and `φ_{a′,0}` in `L²`. Put `b = κν^{1/2}` with `κ = R/(2‖χ‖₂)`.
   Since `‖w‖₂ = ν^{−1/2}‖φ‖₂`, as `N → ∞` the norms of the two data tend to at most `R/2`, and
   their distance to `δR/2`. At time `T₀ρ^{−3}`, which tends to `0`, the distance of the two
   solutions tends to `κ‖φ_{a,ν}(T₀) − φ_{a′,ν}(T₀)‖₂`. This is at least `κ(√2(a + a′) − 1/2) ≥ κ`,
   as in §8.3, and `κ` does not depend on `δ`.

**Checks.**

- The limits `−1/2` and `1/4` come from the third step, where `ρ^{1+2s}` is a multiple of
  `N^{1/2−2s}`. For `s ≥ 1/4` the time `T₀ρ^{−3}` does not tend to `0`. The scaling preserves the
  homogeneous norm of order `−1/2`.
- With only `‖e(t)^ρ‖_{H^s} ≤ ρ^{1/2}‖e(t)‖₂` for `s < 0`, one would need `ρ^{1/2}N^{−7/4} → 0`,
  which means `s > −1/3`. So the bound for low frequencies in the fourth step is needed. It uses
  that the nonlinearity is a derivative.

*Needs:* §1.1, §4.6, §5.2 and §8.3; Mathlib's Grönwall inequality and dominated convergence.

### 8.5 KdV on the line

Let `−1 ≤ s < −3/4`. Prove that the flow of (KdV) on real Schwartz data is not uniformly continuous
in `H^s` (`exists_le_sobolevNormSq_sub_kdv`).

See Christ, Colliander and Tao, *Asymptotics, frequency modulation*, Theorem 7, p. 7, and §9,
pp. 35–37.

Route: let `σ = s + 1`, so that `0 ≤ σ < 1/4`. Apply `M₊` (§5.3) to the solutions of §8.4 with
`μ = 1` and with `σ` in place of `s`. This gives real Schwartz solutions of (KdV). Since `M₊` is
Lipschitz on bounded sets from `H^σ` to `H^s`, the norms of the new data are bounded by any given
`R` if `κ` is small, and their distance tends to `0` with `δ`. Let `P` be the projection to the
frequencies `ξ` with `||ξ| − ρN/(2π)| ≤ ρN/(4π)`. It is enough to bound from below the part under
`P` of the difference of the two solutions of (KdV), at time `T₀ρ^{−3}`.
- *The linear term.* On these frequencies `|2πξ|⟨ξ⟩^s` is comparable to `⟨ξ⟩^σ`. The scaled
  functions `v₁` have almost all of their norm there. So the part of the scaled `∂ₓ(v₁ − v₁′)` under
  `P` has norm at least a positive constant times `κ` in `H^s`. By §8.4, the corresponding parts of
  `v₃` and `e` tend to `0`.
- *The squares.* The square of `v₀` is a sum of terms `e^{−ijθ}f(t, N^{−1/2}y)` with even `j` and
  with `f` as in the fourth step of §8.4. So the part of its scaled version under `P` tends to `0`.
  The other part of `v²` is `e(2v₀ + e)`. Since `s < −1/2`, §1.1 bounds the norm of its scaled
  version in `H^s` by that of `e^ρ` in `L²`, times a bounded factor. This tends to `0`, because
  `σ ≥ 0`.

**Checks.**

- The squares are not small compared with the linear term in general: for `s = −1`, the norms of the
  scaled functions `v` in `L²` do not tend to `0`. What matters is that the square of `v₀` has no
  component near the frequency of `v₀`.
- The argument needs `σ ≥ 0`, that is `s ≥ −1`. For smaller `s`, see §8.6.

*Needs:* §1.1, §5.2, §5.3 and §8.4.

### 8.6 Failure of smoothness for lower regularity

Let `t₀ > 0` and `k ≥ 2`. For smooth or Schwartz data `f`, let `S(f)` be the solution on `[0, t₀]`.
By analytic dependence in `H^σ` for large `σ` (§4.2), `S(εf)` has an expansion `εu₁ + ε²u₂ + …` in
powers of `ε` near `ε = 0`. If there is a map of class `C^k` from a ball around `0` in `H^s` to
`C([0, t₀]; H^s)` that agrees with `S` on smooth data, then the norm of `u_k` in `C([0, t₀]; H^s)`
is at most a constant times `‖f‖_{H^s}^k`. Prove that this bound fails, and so that there is no such
map, in the following cases.
- **KdV**, `k = 2`: for `s < −1`, on the line, and on the circle for data with mean zero.
- **mKdV**, `k = 3`, `μ ∈ {1, −1}`: for `s < 1/4` on the line, and for `s < 1/2` for the
  renormalized equation on the circle.

Together with §§8.2, 8.4 and 8.5, this covers all `s` below the thresholds `−3/4` and `−1/2` of
(KdV) and `1/4` and `1/2` of (mKdV). Indeed, a map of class `C¹` is Lipschitz on a small ball. So
for every such `s` there is no map of class `C³` as above.

Bourgain (*Selecta Math.* 3 (1997), 115–159, §6, pp. 155–158) studies the third iterates. Tzvetkov
(*C. R. Acad. Sci. Paris* 329 (1999), 1043–1047, Theorem 2, p. 1044) studies the second iterate of
(KdV) for `s < −3/4`, but in the homogeneous space `Ḣ^s(ℝ)`, where low frequencies have large
weights. In `H^s(ℝ)` the second iterate only gives `s < −1`.

Route: let `N → ∞`, and let `ϕ ∈ C_c^∞(ℝ)` be even and nonnegative, and positive exactly on
`(−1, 1)`.
- *The second iterate for KdV.* If `f = ∂ₓF`, then `u₂(t) = (W(t)F)² − W(t)(F²)`, because
  `(∂ₜ + ∂ₓ³)(g²) = 3∂ₓ((∂ₓg)²)` for `g = W(t)F`.
  - *Circle.* Let `f = N^{−s}(cos(2πNx) + cos(2π(N + 1)x))`. The component of `u₂(t)` at the
    frequencies `±1` is `N^{−2s}/(4π²N(N + 1))` times
    `cos(2πx + 8π³((N + 1)³ − N³)t) − cos(2πx + 8π³t)`. At `t = 1/(24π²N(N + 1))` the two cosines
    have opposite signs. So the norm of `u₂(t)` there is `≳ N^{−2s−2}`, while that of `f` is
    bounded.
  - *Line.* Let `F̂(ξ) = N^{−s−1}(ϕ(ξ − N) + ϕ(ξ + N))`. The norm of `f` is bounded. For
    `1/2 ≤ ξ ≤ 1` and large `N`, `|û₂(t, ξ)|` is `2N^{−2s−2}` times the absolute value of
    `∫ϕ(η)ϕ(ξ − η)(e^{iΘ} − 1) dη`, where `Θ = 24π³ξ(N + η)(N + η − ξ)t`. At
    `t = 1/(24π²N²)`, `Θ = πξ(1 + O(1/N))`, so the real part of `1 − e^{iΘ}` is at least `1/2`. So
    `‖u₂(t)‖_{H^s} ≳ N^{−2s−2}`.
- *The third iterate for mKdV.* Here `u₂ = 0` and `u₁ = W(t)f`, and `u₃` is the Duhamel integral of
  the nonlinearity at `u₁`.
  - *Circle.* Let `f = N^{−s}cos(2πNx)` and `θ = 2πNx + 8π³N³t`. By the Check of §3.4, the
    nonlinearity is `3πμN^{1−3s}(sin θ − sin 3θ)`. The first term is a free solution, so it
    contributes `3πμN^{1−3s}t·sin θ` to `u₃(t)`. The second term only contributes at the frequencies
    `±3N`. So `‖u₃(t)‖_{H^s} ≳ tN^{1−2s}`, while the norm of `f` is bounded.
  - *Line.* Let `γ = c₀N^{−1/2}` with a small constant `c₀`, and let `f̂(ξ)` be `N^{−s}γ^{−1/2}`
    times `ϕ((ξ − N)/γ) + ϕ((ξ + N)/γ)`. The norm of `f` is bounded. Let `|ξ − N| ≤ γ/2`. Then two
    of the three input frequencies are near `N` and one is near `−N`. So
    `|ξ³ − ξ₁³ − ξ₂³ − ξ₃³| = 3|(ξ₁ + ξ₂)(ξ₂ + ξ₃)(ξ₃ + ξ₁)| ≲ c₀²`. If `c₀` is small in terms of
    `t₀`, the phases in Duhamel's formula are at most `π/3` for `t ≤ t₀`. Since `ϕ ≥ 0`, there is no
    cancellation. So `|û₃(t, ξ)| ≳ t·N·(N^{−s}γ^{−1/2})³γ²`, and `‖u₃(t)‖_{H^s} ≳ tN^{1/2−2s}`,
    where the constant depends on `c₀`.

**Checks.**

- A single cosine does not work for KdV and `−2 ≤ s < −1`: for `F = N^{−s−1}cos(2πNx)`, the
  components of `(W(t)F)²` and `W(t)(F²)` at frequency `0` are equal, and the rest of `u₂` is at
  `±2N` with norm `≲ N^{−s−2}`.
- The powers agree with the thresholds. In the two examples for mKdV, `N^{1−2s}` and `N^{1/2−2s}`
  are bounded exactly for `s ≥ 1/2` and `s ≥ 1/4`.

*Needs:* §3.4, §§4.2–4.4, §4.6, §5.2, and §§8.2, 8.4 and 8.5 (for all `s` below the thresholds).

### Examples

The acceptance examples of this layer are the speeds of the small travelling waves, the plane waves
of (NLS), and the component of the second iterate of (KdV) at the frequencies `±1`.

### Dependencies

Layers 1 and 3–5; NonlinearSchrodingerEquations §2.2; IncompressibleFluids §3.3 (N10). From Tau
Ceti, the analytic implicit function theorem. From Mathlib, Grönwall's inequality and dominated
convergence.

## Layer 9: the endpoints s = −3/4 for KdV and s = 1/4 for mKdV on the line

At `s = −3/4` the bilinear estimate fails in every space `X^{s,b}` (§3.6), and the argument of §6.7
stops (its Check). This layer reaches the endpoint on the line, following Guo, *Global
well-posedness of Korteweg–de Vries equation in H^{−3/4}(ℝ)*. Two changes are needed. The local
theory uses resolution spaces: in each frequency block the norm is an `ℓ¹` sum over the modulations,
and the low frequencies are measured in `L²_xL^∞_t`. The global theory uses the modified energy
`E⁴`, with two correction terms, and a quintilinear estimate that gains `N^{−15/4}`. Throughout,
`p = 3/4` in §6.1, so `m(ξ) = N^{3/4}|ξ|^{−3/4}` for `|ξ| ≥ 2N`. The statements and proofs of §6.1,
§6.3, §6.4 and §6.5 hold for `p = 3/4` without change.

Kishimoto proved the same results in another space (*Differential Integral Equations* 22 (2009)
447–464, as described in Kishimoto's survey). The survey, in *RIMS Kôkyûroku* 1693 (2010), states
them in Theorem 1, p. 5, and Corollary 1, p. 6, and compares the two spaces on p. 15. Guo's paper is
cited in the numbering and pages of arXiv:0810.3445v2. Its Fourier transform has no factor `2π`, so
its frequency `ξ` is `2πξ` here and its block `2^k` is the block `N ~ 2^k/(2π)`. Its scaling
parameter `λ ≤ 1` is `1/λ` in §6.1, and its (4.3), p. 12, and the constants of its §4, pp. 11–16,
are in the normalization of Colliander, Keel, Staffilani, Takaoka and Tao, whose equation is solved
by `−6u` when `u` solves (KdV).

### 9.1 Resolution spaces

In this layer `P_N` is smooth: fix `χ ∈ C_c^∞(−2, 2)` with `χ = 1` on `[−1, 1]`, let `P₁` have the
symbol `χ(ξ)` and `P_N` for `N ≥ 2` the symbol `χ(ξ/N) − χ(2ξ/N)`. The projections `Q_L` stay sharp.
For `N ≥ 2` and `u` whose transform vanishes outside `N/2 < |ξ| < 2N`, put
`‖u‖_{X_N} = Σ_L L^{1/2}‖Q_Lu‖₂`, summed over the modulation blocks `L ≥ 1`. For `−3/4 ≤ s ≤ 0` let
`F^s` be the space of `u` on `ℝ × ℝ` with
`‖u‖²_{F^s} = ‖P₁u‖²_{L²_xL^∞_t} + Σ_{N≥2} N^{2s}‖P_Nu‖²_{X_N} < ∞`, and for `0 < T ≤ 1` let
`‖u‖_{F^s_T}` be the infimum of `‖P₁u‖_{L²_xL^∞_{|t|≤T}} + ‖P_{≥2}U‖_{F^s}` over all `U` that equal
`u` for `|t| ≤ T`, where `P_{≥2} = 1 − P₁`. Prove the following, with `ψ ∈ C_c^∞(ℝ)` equal to `1` on
`[−1, 1]`.
- **Embeddings.** `‖u‖_{L^∞_tH^s} ≲ ‖u‖_{F^s}`, and `P_{≥2}u ∈ C(ℝ; H^s)`. A multiplication in time
  by a function of `t` with `‖g‖_∞ ≤ 1` does not increase `‖·‖_{L²_xL^∞_t}`, and the cut-offs
  `η(t/T)` act on `X_N` with a bound that does not depend on `T`.
- **Free solutions.** For every block `N` and every `φ` whose transform vanishes outside the support
  of the symbol of `P_N`, `‖sup_{|t|≤1}|W(t)φ|‖_{L²_x} ≲ N^{3/4}‖φ‖₂` (the local maximal estimate),
  and for `N ≥ 2`, `‖W(t)φ‖_{L^∞_xL²_t} ≲ N^{−1}‖φ‖₂`, from the smoothing identity of
  DispersiveHarmonicAnalysis §8.3 applied to `∂ₓ^{−1}φ`. Together with
  `‖sup_t|W(t)φ|‖_{L⁴_x} ≲ ‖D^{1/4}φ‖₂` (DispersiveHarmonicAnalysis §8.4), these are the three
  bounds for free solutions.
- **Transfer.** Let `ũ` vanish outside `ℝ` times the support of the symbol of `P_N`. For `N ≥ 2`,
  the three bounds hold for `u` in place of `W(t)φ`, with `‖u‖_{X_N}` in place of `‖φ‖₂`, and with
  `N^{1/4}‖u‖_{X_N}` in place of `‖D^{1/4}φ‖₂`. For `N = 1` and `b > 1/2`, the local maximal
  estimate holds for `u` with `‖u‖_{X^{0,b}}` in place of `‖φ‖₂`.
- **Linear estimates.** `‖ψ(t)W(t)φ‖_{F^s} ≲ ‖φ‖_{H^s}`. On each block `N ≥ 2`, the Duhamel integral
  satisfies `‖ψ𝒟F‖_{X_N} ≲ ‖⟨τ − h(ξ)⟩^{−1}F̃‖_{X_N}`.

See Guo, (2.2)–(2.8), pp. 4–5, Lemma 3.1, p. 5, Lemma 3.2, pp. 5–6, Proposition 3.3, p. 6, and
Proposition 4.1, p. 12. Guo quotes the local maximal estimate from Kenig, Ponce and Vega without a
theorem number.

Route:
- *The local maximal estimate.* Fix `P̃_N` with a smooth symbol that equals `1` on the support of
  the symbol of `P_N` and vanishes outside `N/4 < |ξ| < 4N`, or outside `|ξ| < 4` for `N = 1`, so
  that `φ = P̃_Nφ`. For `N = 1` the kernel of `W(t)P̃₁` is bounded by `C⟨x⟩^{−2}` for `|t| ≤ 1`, so
  the bound follows from Young's inequality. For `N ≥ 2` write `W(t)P̃_N²φ = K_t ∗ φ`. Integration
  by parts in `ξ` gives `|K_t(x)| ≲ N⟨Nx⟩^{−2}` when `|x| ≥ CN²|t|`, and the dispersive estimate of
  DispersiveHarmonicAnalysis §8.2 with `θ = 1` gives `|K_t(x)| ≲ (N|t|)^{−1/2}`. So
  `sup_{|t|≤2}|K_t(x)| ≲ min(N, N^{1/2}|x|^{−1/2})` for `|x| ≤ CN²`, and `≲ N⟨Nx⟩^{−2}` otherwise.
  This majorant has integral `≲ N^{3/2}`, so by the `TT*` argument the square of the norm is
  `≲ N^{3/2}`.
- *Transfer.* As in §1.3, `u = ∫ e^{2πitθ}W(t)f_θ dθ` with `f_θ(ξ) = ũ(θ + h(ξ), ξ)`, and on each
  modulation block the Cauchy–Schwarz inequality gives `∫_{|θ|~L}‖f_θ‖₂ dθ ≤ L^{1/2}‖Q_Lu‖₂`. For
  `N = 1`, the Cauchy–Schwarz inequality in `θ` gives `∫‖f_θ‖₂ dθ ≤ C_b‖u‖_{X^{0,b}}` instead. The
  three norms do not change under multiplication by `e^{2πitθ}`.
- *Linear estimates.* The first is the Check of §1.2 on each block. For the second, the Duhamel
  integral of `F` with modulation in a block `L` is the sum of a free solution and a function with
  modulation `~L`, as in §1.5.

**Checks.**

- The power `N^{3/4}` is sharp. Let `φ̂` be the indicator function of `[N, N + N^{−1/2}]`. Then
  `|W(t)φ(x)| ≳ N^{−1/2}` when `|x + 12π²N²t| ≤ cN^{1/2}`. As `t` runs through `[−1, 1]`, this
  covers an interval of length `~N²`, so the left side is `≳ N^{−1/2}·N = N^{1/2}`, while
  `‖φ‖₂ = N^{−1/4}`.

*Needs:* §1.1, §§1.2–1.6; DispersiveHarmonicAnalysis §8.2, §8.3 and §8.4.

### 9.2 The bilinear estimate at −3/4

Let `B(u, v) = ψ(t/4)𝒟(3∂ₓ(ψ(t)²uv))`. Prove that for `−3/4 ≤ s ≤ 0`,
`‖B(u, v)‖_{F^s} ≲ ‖u‖_{F^s}‖v‖_{F^{−3/4}} + ‖u‖_{F^{−3/4}}‖v‖_{F^s}`.

See Guo, Propositions 3.4–3.9, pp. 7–11, and Proposition 4.2, p. 12, with the proof on pp. 12–13.
Proposition 3.4 is Tao's estimate (*Multilinear weighted convolution of L² functions*,
Proposition 6.1, pp. 25–28), which §2.1 states in bilinear form. The output at low frequencies is
the difficulty. Measured in the norm of `X_N` taken at the block `1`, the interaction of two inputs
at the same high frequency `N` costs `(1 + log N)N^{−3/2}` (Proposition 3.8(a), (3.25), p. 9), and
the logarithm is not summable after the weights of `H^{−3/4}`. Measured in `L²_xL^∞_t`,
Proposition 3.9 removes it.

Prove in particular the following estimate (Proposition 3.9). Let `N₁ ≥ 2^{10}`, let `ũ` vanish
outside `N₁/2 < |ξ| < 2N₁` and `ṽ` outside `N₂/2 < |ξ| < 2N₂`, with `N₁/N₂ ∈ [2^{−5}, 2^5]`, and put
`N = N₁`. Then `‖ψ(t)P₁𝒟(∂ₓ(uv))‖_{L²_xL^∞_t} ≲ N^{−3/2}‖u‖_{X_{N₁}}‖v‖_{X_{N₂}}`.

Guo proves it for free solutions, and deduces the general case by Lemma 3.2 of the paper. That lemma
applies to operators that act at a fixed time, and the Duhamel integral is not one: for inputs
`e^{2πitθ_j}W(t)f_j`, the time integral has the phase `12π²ξξ₁ξ₂ − θ₁ − θ₂` in place of `12π²ξξ₁ξ₂`.
The route below closes this step. It is not in the sources.

Route:
- *The other blocks.* Use Propositions 3.5–3.8 of the paper, which follow from §2.1, the bounds of
  §9.1 and the Cauchy–Schwarz inequality, and sum them as on pp. 12–13. The weights of `H^{−3/4}`
  make each sum converge, except for the high-high to low interaction of the next item.
- *Proposition 3.9, free solutions.* For `u = W(t)u₀` and `v = W(t)v₀` the time integral is
  explicit. The result is the free solution with the transform `ξ(u₀ ∗ v₀)/(12π²ξξ₁ξ₂)` at time `0`,
  which §9.1 bounds at the low frequency, minus `P₁` of a product of two free solutions with one
  factor `ξ_j^{−1}` each, which the bound in `L⁴_xL^∞_t` of §9.1 bounds.
- *Proposition 3.9, inputs in `X_N`.* Split the output frequencies by a smooth partition into blocks
  `|ξ| ~ M` with `M ≤ 1`, and split the inputs at the modulation `cN²M`, with `c` small.
  - If an input has modulation above `cN²M`, use no cancellation. For `|t| ≤ 4` the kernel of
    `W(t)P_M∂ₓ` is bounded by `CM²⟨Mx⟩^{−2}`, so the part is bounded in `L²_xL^∞_t` by
    `M‖uv‖_{L²_xL¹_t}`. Put the input of high modulation in `L²` and the other in `L^∞_xL²_t` by
    §9.1. This gives `M^{1/2}N^{−2}` times the norms, which can be summed over `M ≤ L/(cN²)` for
    each modulation block `L`.
  - If both inputs have modulation at most `cN²M`, decompose them as in the transfer of §9.1 into
    pairs with `|θ₁|, |θ₂| ≤ cN²M`. Then `|θ₁ + θ₂| ≤ |12π²ξξ₁ξ₂|/2`, so expand
    `(12π²ξξ₁ξ₂ − θ₁ − θ₂)^{−1}` in powers of `(θ₁ + θ₂)/(12π²ξξ₁ξ₂)`. The term of order `j` is the
    free case with output multiplier `ξ^{−j}` on the block `M`, input multipliers `ξ₁^{−j}` and
    `ξ₂^{−j}`, and size `(2c)^j`. A fixed pair occurs in the blocks `M ≥ max|θ_i|/(cN²)`. Summed
    over these blocks, its terms of order `0` give the free case with a smooth output cut-off, and
    those of order `j ≥ 1` decay geometrically in `M`. Integrate over the pairs.

**Checks.**

- The phase of the free case. For `ξ = ξ₁ + ξ₂`,
  `h(ξ) − h(ξ₁) − h(ξ₂) = 4π²(ξ³ − ξ₁³ − ξ₂³) = 12π²ξξ₁ξ₂`, which vanishes at `ξ = 0` together with
  the factor `ξ` of `∂ₓ`. With modulated inputs, it vanishes at `ξ = (θ₁ + θ₂)/(12π²ξ₁ξ₂)`, where
  `∂ₓ` gives no factor `0`.
- The weights at the critical interaction: for the output block `1` and inputs at `N`, the weight of
  `H^{−3/4}` is `N^{3/2}`, so a bound `(1 + log N)N^{−3/2}` diverges after the sum over `N`, and
  `N^{−3/2}` does not.

*Needs:* §1.5, §2.1, §3.1 and §9.1.

### 9.3 KdV at s = −3/4

Prove the following.
- **Local theory.** For every `R` there are `T ∈ (0, 1]` and `C` such that every `φ ∈ H^{−3/4}(ℝ)`,
  real or complex, with `‖φ‖_{H^{−3/4}} ≤ R` has a solution `u ∈ C([−T, T]; H^{−3/4})` of
  `u(t) = W(t)φ + 𝒟(3∂ₓ(u²))(t)` on `[−T, T]`. After the rescaling of the route, `u` is the
  restriction to `[−1, 1]` of the unique fixed point of §4.1 in a small ball of `F^{−3/4}`. Here
  `T ≳ ⟨R⟩^{−4}`. The map from `φ` to `u ∈ C([−T, T]; H^{−3/4})` is Lipschitz with constant `C`.
- **Agreement.** If `φ ∈ H^s` with `s > −3/4`, this is the solution of §4.3. So it is the unique
  extension of the flow on smooth data, it persists in `H^s`, and it is real for real data.
- **Maximal solutions.** The local solutions glue to maximal ones, and the norm in `H^{−3/4}` tends
  to infinity at a finite end of the maximal interval.

See Guo, Theorem 1.1, p. 2, with the local existence on pp. 11–13, and Kishimoto's survey,
Theorem 1, p. 5. Guo states the uniqueness, the Lipschitz dependence and the persistence without
proof (p. 13). The paper's scaling bound in the display after (4.1), p. 11, has the extra term
`λ^{3/2}`, which is not needed.

Route:
- *Small data.* By the rescaling of the Conventions with `λ ≥ 1`,
  `‖u_λ(0)‖_{H^{−3/4}} ≤ λ^{−3/4}‖u(0)‖_{H^{−3/4}}`. So data of norm `R` become data of norm `ε` for
  `λ = (R/ε)^{4/3}`, and the time `1` becomes `λ^{−3} = (ε/R)⁴`.
- *The fixed point.* Apply §4.1 with `k = 2` in `F^{−3/4}`, with `Sf = ψ(t/4)W(t)f` and `Φ = B` of
  §9.2. The solution solves the equation on `[−1, 1]`, where `ψ(t/4) = ψ(t) = 1`.
- *Uniqueness and agreement.* Uniqueness in the ball is part of §4.1. The argument of §4.2 does not
  apply here, because at the endpoint §9.2 gives no factor `T^θ`. Work after the rescaling, with
  `‖φ‖_{H^{−3/4}} ≤ ε`, and let `x` be the fixed point. For an interval `J ⊆ [−1, 1]`, let
  `‖v‖_{F(J)}` be the infimum of `‖V‖_{F^{−3/4}}` over all `V` equal to `v` on `J`. If two solutions
  on `J` agree at `t₁ ∈ J`, their difference is on `J` the Duhamel integral from `t₁` of `3∂ₓ` of
  the difference times the sum, which depends only on the values on `J`. By §9.2 and §9.1 its norm
  in `F(J)` is at most `C` times the sum of the norms of the two solutions in `F(J)` times its own
  norm, so the solutions agree on `J` if those norms are small. Now let `φ ∈ H^s` with `s > −3/4`,
  fix `s′` with `−3/4 < s′ ≤ min(s, 0)`, and let `u` be the solution of §4.3, with `b > 1/2`. Its
  product and that of §9.2 agree, by density. If `u = x` at `t₁`, then near `t₁`, `u` is the free
  solution of `x(t₁)`, of norm at most `Cε` in `F(J)`, plus a Duhamel term whose norm in
  `X^{s′,b}_J` tends to `0` with the length of `J`. For `V ∈ X^{s′,b}` and a cut-off `ψ̃` that
  equals `1` on `[−1, 1]` and vanishes outside `[−2, 2]`, the Cauchy–Schwarz inequality in each
  block gives `‖P_N(ψ̃V)‖_{X_N} ≲ ‖P_NV‖_{X^{0,b}}`, and the transfer of §9.1 on `[−2, 2]` bounds
  `P₁(ψ̃V)` in `L²_xL^∞_t`. So `‖v‖_{F(J)} ≲ ‖v‖_{X^{s′,b}_J}`, and the set of times up to which
  `u = x` is open and closed in the interval of existence of `u`. The persistence part of §4.1, with
  §9.2 at `s′`, gives `x ∈ F^{s′}`; the constant of §9.2 can be taken independent of `s`, by letting
  the higher input of each pair of blocks carry `F^s`. So `‖u(t)‖_{H^{s′}}` stays bounded, `u`
  exists on `[−1, 1]`, and `u = x` there.
- *Maximal solutions.* By agreement and the Lipschitz bound, the solution on `[−T, T]` is the limit
  in `C([−T, T]; H^{−3/4})` of the solutions of §4.3 whose data in `H^∞` tend to `φ`. These restart
  at every time, so local solutions started at different times agree where both are defined. Glue
  them as in §4.2. Since `T` depends only on `R`, the norm in `H^{−3/4}` tends to infinity at a
  finite end of the maximal interval.

**Checks.**

- The scaling bound is sharp. For `λ ≥ 1`, `‖u_λ(0)‖²_{H^{−3/4}}/‖u(0)‖²_{H^{−3/4}}` is a weighted
  average of `λ^{−3}((1 + λ²η²)/(1 + η²))^{3/4}`, which increases in `|η|` to `λ^{−3/2}`.

*Needs:* §1.3, §1.6, §4.1, §4.2, §4.3, §9.1 and §9.2.

### 9.4 The second correction term

Let `p = 3/4`. With `S` and `α` as in §6.3 and §6.4, put `σ₄ = −S/(48π⁴α)` on the hyperplane
`ξ₁ + ξ₂ + ξ₃ + ξ₄ = 0`, and `σ₄ = 0` where `α = 0`. Let `E⁴(u) = E³(u) + Λ₄(σ₄; u)`. Prove the
following for `u ∈ H^∞(ℝ)` and solutions `u ∈ C(J; H^∞(ℝ))` of (KdV), possibly complex valued.
- **Well defined.** `σ₄` is symmetric, and `|σ₄| ≲ f(ρ)/((N + |ξ₁|)²(N + |ξ₃|)²)` with the numbering
  of §6.4.
- **The derivative.** `(d/dt)E⁴(u) = Λ₅(M₅; u)`, where `M₅` is the symmetric form of
  `24πi(ξ₄ + ξ₅)σ₄(ξ₁, ξ₂, ξ₃, ξ₄ + ξ₅)`, and
  `|M₅| ≲ [m(N*)²N₄₅/((N + N₁)(N + N₂)(N + N₃)(N + N₄₅))]_sym`. Here `N_j` and `N₄₅` are the sizes
  of `|ξ_j|` and `|ξ₄ + ξ₅|`, and `N*` is the smallest of `N₁`, `N₂`, `N₃`, `N₄₅` and the sizes of
  the pair sums of the first three frequencies.
- **Fixed times.** `|E³(u) − E²(u)| ≲ N^{−3/2}‖Iu‖₂³` and `|E⁴(u) − E³(u)| ≲ N^{−3}‖Iu‖₂⁴`.
- **Symbols.** Cut the frequencies smoothly into blocks, and the sums of two frequencies smoothly by
  their dyadic sizes `K ≥ N`, with one piece for the sizes below `N`. On each piece, a derivative of
  `σ₄` or of `M₅` in a frequency of block size `N_j` multiplies the bound by at most a constant
  times `N_j^{−1}`, and one in a sum of size `K` by at most a constant times `K^{−1}`. The terms
  that vary in a sum of size `K ≥ 2N` on a scale below the block sizes carry the factor `f(K)`.

See Colliander, Keel, Staffilani, Takaoka and Tao, *Sharp global well-posedness*, (3.7)–(3.9),
pp. 8–9, Lemma 4.6, p. 15, and (6.14)–(6.15), p. 20, for `s > −3/4`, and Guo, (4.19)–(4.21) and
Proposition 4.4, p. 14, who says that their argument works at `s = −3/4`. In the normalization of
Colliander, Keel, Staffilani, Takaoka and Tao, `S` is `−36` times the multiplier `M₄` of their
(4.16), p. 12. Their (4.5), p. 10, has the wrong sign: on the hyperplane their `M₃` is
`+(i/3)Σm(ξ_j)²ξ_j`.

Route: by §6.3, `(d/dt)Λ₄(σ₄) = Λ₄(24π³iασ₄) + Λ₅(M₅)`, using `Σξ_j³ = 3α`, and
`24π³iασ₄ = −(i/2π)S` cancels the derivative of `E³`. The bound for `σ₄` is (S) of §6.4. If a pair
sum is `0`, then `S = 0`, so `σ₄` is bounded near `α = 0`. For `M₅`, apply the bound for `σ₄` with
`ξ₄ + ξ₅` in place of `ξ₄`. For the fixed times, §6.5 holds at `p = 3/4` as written, since its last
sum is `≲ N^{1/2}N^{−3/2}N^{−1/2}`. For `E⁴ − E³`, put `v = Iu` and split into blocks; the bound for
`σ₄` divided by `m` at the four frequencies, Bernstein's inequality for the two lowest blocks and
the Cauchy–Schwarz inequality for the two highest give the bound. For the symbols, write each
difference in the formulas for `S` in the route of §6.4 as an integral of a derivative, so that the
factors of `α` cancel explicitly; for instance, with `ψ(x) = f(x)/x` as there,
`ψ(x) − ψ(x − a) − ψ(x − b) + ψ(x − a − b) = ab∫₀¹∫₀¹ψ″(x − ya − zb) dy dz`. When all four
frequencies are comparable to `K` and two pair sums `a` and `b` are small, the only term that varies
in `b` on a scale below `K` is a multiple of `f(b)/P`, with `P = ξ₁ξ₂ξ₃ξ₄` as there.

**Checks.**

- The cancellation is exact: `24π³iα·(−S/(48π⁴α)) + (i/2π)S = 0`.
- At `(ξ₁, ξ₂, ξ₃, ξ₄) = (a, −a, b, −b)` the sums `ξ₁ + ξ₂` and `ξ₃ + ξ₄` vanish, and so do `α` and
  `S`.

*Needs:* §1.1, §§6.3–6.5.

### 9.5 Almost conservation at −3/4

Prove the following, with `p = 3/4`.
- **Local bounds for `Iu`.** There are `c > 0` and `C` such that every solution `u ∈ C(J; H^∞(ℝ))`
  of (KdV), possibly complex valued, with `J = [t₀ − 1, t₀ + 1]` and `‖Iu(t₀)‖₂ ≤ c`, satisfies
  `‖Iu‖_{F⁰_J} ≤ C‖Iu(t₀)‖₂`, with `F⁰_J` defined as `F⁰_T` for the interval `J`.
- **Five factors.** Let `N₁ ≥ N₂ ≥ … ≥ N₅` be blocks with `N₂ ≥ 2^{10}`, and let `w_j` have
  transforms in the block `N_j`. Then for every measurable `g` with `|g| ≤ 1`,
  `|∫_J∫ g(t)w₁⋯w₅ dx dt| ≲ (N₃N₄N₅)^{5/12}(N₁N₂)^{−1}∏‖w_j‖`, with the norm of `X_{N_j}`, or of
  `L²_xL^∞_t` if `N_j = 1`.
- **Almost conservation.** For `0 < δ ≤ 1`, `|∫₀^δ Λ₅(M₅; u(t)) dt| ≲ N^{−15/4}‖Iu‖⁵_{F⁰_{[0,δ]}}`.

See Guo, Proposition 4.3, p. 14, and Propositions 4.5 and 4.6, p. 15, and Colliander, Keel,
Staffilani, Takaoka and Tao, Lemma 5.2, p. 16, for `s > −3/4`. Guo states Proposition 4.3 without
proof. In the proof of Proposition 4.6, the bound `1/(m(N₄)m(N₅)) ≲ N^{−3/2}N₄^{3/4}N₅^{3/4}` fails
when `N₄` or `N₅` is less than `N`, and only one ordering of the frequencies is treated. The
statement holds; the route below gives a proof.

Route:
- *Local bounds.* By §6.1, `m(ξ)/(m(ξ₁)m(ξ₂)) ≲ ⟨ξ₁⟩^{3/4}⟨ξ₂⟩^{3/4}⟨ξ⟩^{−3/4}`, so the estimate of
  §9.2 for `−3/4` holds for the bilinear form `I∂ₓ(I^{−1}v₁·I^{−1}v₂)` at `s = 0`, uniformly in `N`.
  `I` is the identity on `P₁`. Argue as in §6.2, with §9.3 in place of §4.2.
- *Five factors.* Put the three lowest factors in `L³_xL^∞_t`, interpolating the local maximal
  estimate and the bound in `L⁴_xL^∞_t` of §9.1 with weights `1/3` and `2/3`, which gives the
  constant `N_j^{1/4+1/6} = N_j^{5/12}`, and the two highest in `L^∞_xL²_t`.
- *Almost conservation.* With `a(x) = 1/((N + x)m(x))` and `b(x) = 1/m(x)`, the bound for `M₅` in
  §9.4 divided by `∏m(N_j)` is at most a sum of products of three factors `a` and two factors `b`.
  Since `b/a = N + x` increases, the worst case puts `b` on the two largest frequencies, which are
  comparable. Then `a(x) ≲ N^{−3/4}x^{−1/4}` for all `x` and the five-factor bound give
  `N^{−15/4}(N₁N₂)^{−1/4}(N₃N₄N₅)^{1/6}`, up to a constant. This is summable over `N₃, N₄, N₅ ≤ N₂`,
  and the sum over `N₁ ~ N₂` follows from the Cauchy–Schwarz inequality.
- *Separating `M₅`.* The last step needs more than a bound for `|M₅|`. Colliander, Keel, Staffilani,
  Takaoka and Tao replace the transforms by their absolute values (Lemma 5.2, p. 16). That keeps the
  norms of `X_N`, but not the norm in `L²_xL^∞_t` of the factors at the block `1`, and the cut-off
  `1_{[0,δ]}(t)` does not act on `X_N`. Instead, separate the variables. On each piece of the symbol
  bounds of §9.4, rescale each variable by its block size or by the size `K` of its sum, and expand
  `M₅` in a Fourier series; the sum of the coefficients is bounded by the supremum of the piece.
  These suprema decay geometrically in `K/N`, through `f(K) = (N/K)^{3/2}`. This is needed: at
  `s = −3/4` the sum over `N₁ ~ N₂` leaves no room for a factor `log(N₁/N)`, and the bound of §9.4
  for `|M₅|` does not decrease in the sizes of the pair sums other than the smallest. Each term of
  the expansion is a product of translates in `x` of the factors, which have the same norms, and the
  cut-off `1_{[0,δ]}(t)` is the factor `g` of the five-factor bound. This step is not written out in
  the sources.

**Checks.**

- The exponents. Interpolating `N^{3/4}` (in `L²`) and `N^{1/4}` (in `L⁴`) with weights `1/3` and
  `2/3` gives `N^{1/4+1/6} = N^{5/12}` for `L³_xL^∞_t`. In the worst case the weight is
  `N^{−15/4}(N₁N₂)^{3/4−1}` for the two largest frequencies, and the three others give
  `N_j^{−1/4+5/12} = N_j^{1/6}`.
- The local maximal estimate is needed. With the bound in `L⁴_xL^∞_t` for three factors and
  `L⁸_xL²_t` for two, as in Lemma 5.1 of Colliander, Keel, Staffilani, Takaoka and Tao, p. 15, the
  sum over `N₃, N₄, N₅` grows like `(log(N₁/N))³` at exactly `s = −3/4`.

*Needs:* §6.1, §6.2, §9.1, §9.2, §9.3 and §9.4.

### 9.6 Global solutions at the endpoints

Prove the following.
- **KdV.** For real data in `H^{−3/4}(ℝ)` the solutions of §9.3 are global, and bounded on bounded
  time intervals in terms of the norm of the data. For every `T` the map from real data in
  `H^{−3/4}(ℝ)` to solutions in `C([−T, T]; H^{−3/4}(ℝ))` is Lipschitz on bounded sets
  (`exists_sobolevNormSq_sub_le_kdv_endpoint`, for Schwartz solutions).
- **mKdV.** For `μ ∈ {1, −1}` and real data in `H^{1/4}(ℝ)`, the solutions of §4.3 are global, and
  the map to `C([−T, T]; H^{1/4}(ℝ))` is Lipschitz on bounded sets
  (`exists_sobolevNormSq_sub_le_mkdv_endpoint`, for Schwartz solutions).

See Guo, Theorem 1.2, p. 2, with the proof on pp. 13–16, and Kishimoto's survey, Corollary 1, p. 6.
Guo's bound (4.27), p. 16, `‖u(t)‖_{H^{−3/4}} ≲ (1 + |t|)‖u(0)‖_{H^{−3/4}}`, is not what the
argument gives. The route below gives a bound by a power of `‖u(0)‖_{H^{−3/4}}` and `T`, and only
the existence of a bound is claimed.

Route:
- *KdV.* Argue as in §6.7 with `p = 3/4`, `E⁴` in place of `E³`, §9.5 in place of §6.6, and steps of
  length `δ` in place of the averages over windows. By §9.4, `E⁴(u_λ(t))` differs from `‖Iu_λ(t)‖₂²`
  by `O(N^{−3/2}ε₀³)`. Here `λ` is a multiple of `N`, and each step changes `E⁴` by
  `O(N^{−15/4}ε₀⁵)`. The number of steps needed is a multiple of `λ³ ~ N³`, so the total change is
  `O(N^{−3/4}ε₀⁵)`, which is small for large `N`. By the rescaling of §6.1, the a priori bound
  follows, and global well-posedness as in the last step of §6.7.
- *mKdV.* Argue as in §7.3 and §7.4 on the line with `s = 1/4` and `p = 3/4`. For `μ = 1`, the bound
  for (KdV) above replaces §6.7, and `‖v²‖_{H^{−3/4}} ≲ ‖v‖₂²` by §1.1. For `μ = −1`, run the
  argument of the first item for the complex solution `u = −v² + iv_x`, with `Re E⁴` in place of
  `Re E³`, and the bound `‖I(v_λ²)‖₂ ≲ N^{1/2}λ^{−1}‖v‖₂²` of §7.3, which tends to `0` because
  `λ ~ N`. The local theory of §4.3 at `s = 1/4` gives the Lipschitz bound.

**Checks.**

- The counting at the endpoint. With `p = 3/4`, `λ` is a multiple of `N^{2p/(3−2p)} = N`, and
  `λ³ = N³` steps are needed. The decay `N^{−3}(1 + log N)` of §6.6 is not enough, and `N^{−15/4}`
  is: `N³·N^{−15/4} = N^{−3/4}`.

*Needs:* §1.1, §4.3, §6.1, §6.7, §7.3, §7.4, §9.3, §9.4 and §9.5.

### Examples

The acceptance examples of this layer are the free solution that shows that the local maximal
estimate is sharp, the scaling bound at `−3/4`, and the cancellation that defines `σ₄`.

### Dependencies

Layers 1–7; DispersiveHarmonicAnalysis §8.2, §8.3 and §8.4.

## Layer 10: normal forms on the circle

The uniqueness of §4.2 holds among functions in restriction spaces, and §4.6 removes that condition
only for solutions in `C(I; H²)`. This layer proves uniqueness among all real solutions in
`C(I; L²(𝕋))` for (KdV), and in `C(I; H^s(𝕋))` with `s ≥ 1/2` for (mKdV), with no other condition
(unconditional uniqueness). The method is differentiation by parts: in the variables of the free
group, the equation becomes a system of ordinary differential equations for the Fourier
coefficients, and integrating by parts in time on the nonresonant frequencies gains derivatives. The
same identity gives nonlinear smoothing: `u(t) − W(t)u(0)` is smoother than `u(0)`. Solutions in
this layer are real.

The sources are Babin, Ilyin and Titi, *On the regularization mechanism for the periodic Korteweg–de
Vries equation*, cited in the numbering and pages of arXiv:0910.1389v2, Kwon and Oh, *On
unconditional well-posedness of modified KdV*, cited in those of arXiv:1007.0270v2, and Erdoğan and
Tzirakis, *Dispersive Partial Differential Equations*, §3.4, pp. 82–90, and §4.1, pp. 117–129. The
first and third write (KdV) as `U_T + U_YYY + UU_Y = 0` on `ℝ/2πℤ`, up to the direction of time, and
the second writes (mKdV) as `∂_Tw = ∂_Y³w ± w²∂_Yw`. The changes of variables
`u(t, x) = −(2π²/3)U(8π³t, 2πx)` and `v(t, x) = π(2/3)^{1/2}w(−8π³t, 2πx)` turn them into (KdV) and
(mKdV), where the sign `+` of the second gives `μ = −1`. All identities below are stated in the
normalization of this roadmap. Those printed in the sources contain errors (§10.2), and are not to
be copied.

### 10.1 Interaction variables and weak solutions

Let `I` be an interval with nonempty interior. A real `u ∈ C(I; L²(𝕋))` is a **weak solution** of
(KdV) on `I` (`IsPeriodicWeakSolution`) if `∂ₜu + ∂ₓ³u = 3∂ₓ(u²)` holds in the sense of
distributions on the interior of `I` times `𝕋`. A real `v ∈ C(I; H^s(𝕋))` with `s ≥ 1/2` is a weak
solution of (mKdV) if `∂ₜv + ∂ₓ³v = 2μ∂ₓ(v³)` holds in the same sense. Here `u² ∈ C(I; L¹)`, and
`v³ ∈ C(I; L¹)` because `‖v³‖₁ ≤ ‖v‖₂‖v‖₄²` and
`‖v‖₄² = ‖v̂ ∗ v̂‖_{ℓ²} ≤ ‖v̂‖²_{ℓ^{4/3}} ≲ ‖v‖²_{H^{1/2}}`, by Young's and Hölder's inequalities
for the coefficients. For `u : I → L²(𝕋)` put `a_n(t) = e^{−8π³in³t}û(t, n)`, which is the transform
of `W(−t)u(t)`. Prove the following.
- **The equation for the coefficients.** A real `u ∈ C(I; L²(𝕋))` with mean zero is a weak solution
  of (KdV) if and only if every `a_n` is absolutely continuous and
  `∂ₜa_n = 6πin Σ_{n₁+n₂=n} e^{−24π³inn₁n₂t}a_{n₁}a_{n₂}` (K) almost everywhere, the sum over
  nonzero `n₁` and `n₂`. The series converges absolutely, and its sum is at most `6π|n|‖u‖₂²`.
- **The mean.** The mean of a weak solution of (KdV) is constant. The change of variables that
  removes the mean (Conventions) maps weak solutions to weak solutions.
- **Renormalization.** Let `v` be a weak solution of (mKdV) on `I`, let `t₀ ∈ I`, let
  `A(t) = ∫_𝕋 v(t)²`, and let `w(t, x) = v(t, x − 6μ∫_{t₀}^t A)`. Then `w ∈ C(I; H^s)`,
  `∫_𝕋 w(t)² = A(t)`, and `w` is a weak solution of the renormalized equation
  `∂ₜw + ∂ₓ³w = 6μ(w² − ∫_𝕋 w²)∂ₓw`. Conversely, a weak solution of the renormalized equation gives
  one of (mKdV) by the opposite translation. The function `A` need not be constant here.
- **Agreement.** The solutions of §4.4 with real data are weak solutions: of (KdV) for `s ≥ 0`, and
  of (mKdV) and the renormalized equation for `s ≥ 1/2`, on their maximal intervals.

Erdoğan and Tzirakis define the solutions of §3.4 by the integrated form of (K) (p. 88), and Babin,
Ilyin and Titi by the same form in `L^∞([0, T]; L²)` (Definition 3.1, p. 6, with Remark 3.1). The
renormalization with a time-dependent `A` is Remark 1.2 of Kwon and Oh, (1.4), pp. 2–3. The first
and last items are not proved in the sources, which construct their own solutions.

Route:
- *The coefficients.* Test the equation against `φ(t)e^{−2πinx}` with `φ ∈ C_c^∞`. This gives
  `∂ₜû(t, n) = 8π³in³û + 6πin(û ∗ û)(n)` in the sense of distributions on `I`. The right side is
  continuous in `t`, because `(û ∗ û)(n)` is the coefficient of `u²` and `u² ∈ C(I; L¹)`. So
  `û(·, n)` is continuously differentiable, and (K) holds at every time. Conversely, (K) for every
  `n` gives the equation against trigonometric polynomials in `x`, which are dense in the test
  functions.
- *The mean.* For `n = 0`, the right side of the equation for `û(t, 0)` is `0`.
- *Renormalization.* For `v ∈ C(I; H^{1/2})`, `A` is continuous. Write the equation for
  `ŵ(t, n) = e^{−12πiμn∫_{t₀}^tA}v̂(t, n)` as in the first item. The translation adds
  `−12πiμnA(t)ŵ(t, n)`, which is the coefficient of `−6μA(t)∂ₓw`.
- *Agreement.* By §1.6, `Y^s` is contained in `C(ℝ; H^s)`. The bilinear map `3∂ₓ(u₁u₂)` from
  `Y⁰ × Y⁰` to `Z⁰` of §3.2 and the map to distributions given by the pointwise product agree on
  trigonometric polynomials, and both are continuous into distributions. So they agree on `Y⁰`. In
  the Duhamel formula of §4.2, the derivative of `W(−t)u(t)` in the sense of distributions is then
  `W(−t)` applied to the nonlinearity. For the renormalized equation, use `ℛ` of §3.4 in the same
  way.

**Checks.**

- The resonance identity. For `n = n₁ + n₂`, `n³ − n₁³ − n₂³ = 3nn₁n₂`, and the phase in (K) is
  `8π³·3nn₁n₂ = 24π³nn₁n₂`. For `n = n₁ + n₂ + n₃`,
  `n³ − n₁³ − n₂³ − n₃³ = 3(n₁ + n₂)(n₂ + n₃)(n₃ + n₁)`. If `P = (n₁ + n₂)(n₂ + n₃)(n₃ + n₁)` is not
  `0`, then `|P| ≥ max_j|n_j|`: with `p, q, r` the three pair sums, `2n₁ = p − q + r` and so on, and
  `p + q + r` is even. If the two smaller of `|p|`, `|q|`, `|r|` are `1`, the largest is even, and
  otherwise the product is at least twice the largest. Either way `|p| + |q| + |r| ≤ 2|pqr|`.
  Equality `|P| = max|n_j|` holds for `(1, 1, −2)`, where `P = 2`.

*Needs:* §1.1, §1.6, §3.2, §3.4, §4.2 and §4.4.

### 10.2 Differentiation by parts for KdV

For sequences `f, g, h` on `ℤ ∖ {0}` and `n ≠ 0`, put
- `B₂(f, g)_n = (1/4π²)Σ_{n₁+n₂=n} e^{−24π³inn₁n₂t}f_{n₁}g_{n₂}/(n₁n₂)`;
- `ρ(f)_n = −(3i/(πn))|f_n|²f_n`;
- `D₃(f, g, h)_n = (3i/π)Σ e^{−24π³iPt}f_{n₁}g_{n₂}h_{n₃}/n₁` and
  `B₃(f, g, h)_n = −(1/8π⁴)Σ e^{−24π³iPt}f_{n₁}g_{n₂}h_{n₃}/(n₁P)`, both summed over
  `n₁ + n₂ + n₃ = n` with `P = (n₁ + n₂)(n₂ + n₃)(n₃ + n₁) ≠ 0`;
- `B₄(f)_n = (3i/4π³)Σ e^{−iψt}(n₁ + 2n₃ + 2n₄)f_{n₁}f_{n₂}f_{n₃}f_{n₄}/Q`, summed over
  `n₁ + n₂ + n₃ + n₄ = n` with `n₃ + n₄ ≠ 0` and `Q ≠ 0`, where
  `Q = n₁(n₁ + n₂)(n₁ + n₃ + n₄)(n₂ + n₃ + n₄)` and
  `ψ = 24π³((n₁ + n₂)(n₁ + n₃ + n₄)(n₂ + n₃ + n₄) + (n₃ + n₄)n₃n₄)`.

The variables `n_j` are nonzero. Prove the following for the coefficients `a = (a_n)` of a real weak
solution of (KdV) with mean zero, and every `N ≥ 1`.
- **(DP1)** `∂ₜ(a_n + B₂(a, a)_n) = ρ(a)_n + D₃(a, a, a)_n`.
- **(DP2)** `∂ₜ(a_n + B₂(a, a)_n − B₃(a, a, a)_n) = ρ(a)_n + B₄(a)_n`.
- **Bounds.** With `ℓ²` norms over `|n| > N`, and `‖a‖ = ‖u‖₂`:
  `‖B₂(a, a)‖ + ‖B₃(a, a, a)‖ ≲ N^{−1/4}(‖a‖² + ‖a‖³)`, `‖B₄(a)‖ ≲ ‖a‖⁴` and `‖ρ(a)‖ ≲ N^{−1}‖a‖³`.
  For `|n| ≤ N`, the right side of (K) is at most `CN^{3/2}‖a‖²` in `ℓ²`. All these maps are
  Lipschitz on bounded sets of `ℓ²`, with the same factors.

See Erdoğan and Tzirakis, pp. 83–87, with the bounds in Proposition 3.23, p. 87, proved on
pp. 89–90, and Babin, Ilyin and Titi, (3.13)–(3.31), pp. 7–10, with the bounds in Lemmas 7.2, 7.6,
7.11 and 7.14, pp. 28–40. The identities printed there are not correct. With their own definitions,
(3.37), p. 86, of the first source lacks a factor `2` on the right side, and (3.38) should read
`∂ₜ(v + B₂ − 2B₃) = 2ρ + 2B₄`. Its sums for `B₃(v_t, v, v)` and `B₄` must exclude `k₃ + k₄ = 0`,
where `(v_t)₀ = 0`. In the second source, (3.15), p. 7, has the wrong sign and needs `k₂ + k₃ ≠ 0`,
and (3.21) and (3.31) contain the terms with `k₂ + k₃ = 0`. The bounds hold, since they concern
absolute values.

Route:
- *(DP1).* The time derivative of the phase of `B₂(a, a)_n` is `−24π³inn₁n₂`, so that part of
  `∂ₜB₂(a, a)_n` is `−∂ₜa_n`. The rest is `2B₂(a, ∂ₜa)_n`. Insert (K) for `∂ₜa_{n₂}`. The factor
  `n₂` cancels, and the phases combine by the second identity of §10.1. The terms with `P = 0` give
  `ρ`, because the sum over `n₁` of `|a_{n₁}|²/n₁` is `0` for real `u`.
- *(DP2).* The derivative of the phase of `B₃` gives `D₃`. The terms in which (K) is inserted into
  one argument of `B₃` give `−B₄`. Their phases combine by
  `(n₁ + n₂ + n₃ + n₄)³ − Σn_j³ = 3((n₁ + n₂)(n₁ + n₃ + n₄)(n₂ + n₃ + n₄) + (n₃ + n₄)n₃n₄)`, which
  gives `ψ`.
- *Exchanging the sums with the derivative.* The sums converge absolutely, and by (K)
  `|∂ₜa_n| ≤ 6π|n|‖a‖²`. So the partial sums are uniformly Lipschitz in `t`, and the identities hold
  for the sums.
- *Bounds.* Use `|n|/|n₁n₂| ≤ 1/|n₁| + 1/|n₂|`, the lower bound `|P| ≥ max|n_j|` of §10.1, and on
  the nonresonant set `|P| ≳ |n₂|^{3/4}|n|^{1/4}` with the Cauchy–Schwarz inequality, as on
  pp. 89–90 of the first source.

**Checks.**

- At an instant where `a` vanishes outside `{1, −1}`, take `n = 1`. Then `∂ₜa₁ = 0`,
  `B₂(a, a)₁ = −(1/4π²)e^{48π³it}a₂a_{−1}`, and `∂ₜa₂ = 12πie^{−48π³it}a₁²`. So the left side of
  (DP1) is `−(3i/π)|a₁|²a₁ = ρ(a)₁`. Here `D₃(a, a, a)₁ = 0`, since every arrangement of
  `(1, 1, −1)` has `P = 0`. In the variables of the first source, the same computation gives twice
  its `ρ`.
- The boundary term gains a derivative: `(Σ n²|B₂(a, a)_n|²)^{1/2} ≤ ‖a‖²/(2·3^{1/2}π)`, by
  `|n|/|n₁n₂| ≤ 1/|n₁| + 1/|n₂|`, Young's inequality and `Σ_{n≠0}n^{−2} = π²/3`.
- `Re(conj(a_n)ρ(a)_n) = 0`. So the resonant part `∂ₜa_n = ρ(a)_n` rotates each coefficient:
  `a_n(t) = e^{−3i|a_n(0)|²t/(πn)}a_n(0)`.

*Needs:* §10.1.

### 10.3 Unconditional uniqueness for KdV

Prove the following.
- **Uniqueness.** Two real weak solutions of (KdV) in `C(I; L²(𝕋))` that agree at one time are equal
  (`periodicSobolevNormSq_sub_eq_zero_of_isPeriodicWeakSolution`, with `k = 1`, for solutions on
  `[0, T]` that agree at `0`).
- **Agreement.** A real weak solution in `C(I; L²(𝕋))` is the restriction to `I` of the solution of
  §4.4 with the same value at one time. So it is global, and `∫_𝕋 u(t)²` is constant.

See Erdoğan and Tzirakis, pp. 87–89, with Remark 3.24, p. 89, which calls this unconditional
uniqueness, and Babin, Ilyin and Titi, Theorems 6.3–6.4, pp. 27–28. The second source proves
uniqueness for the solution that it constructs, and says in Remark 3.5, p. 10, that every solution
satisfies its normal form. The first source justifies this step by the bound for `∂ₜv_k`, (3.46),
p. 88.

Route: by §10.1 we may assume mean zero. Let `δ > 0` and `N ≥ 1`, and let `Θ_N` be the map that
sends `a ∈ C([t₀, t₀ + δ]; ℓ²)` to the right side of (K) integrated from `t₀` for `|n| ≤ N`, and to
the integrated form of (DP2) for `|n| > N`, with the value of `a` at `t₀`.
- *Every weak solution is a fixed point.* By §10.2, `a = Θ_N(a)` for every `N`.
- *Contraction.* By the bounds of §10.2, choose first `N` large in terms of `‖a(t₀)‖`, and then `δ`
  small in terms of `N` and `‖a(t₀)‖`. Then `Θ_N` is a contraction on the set where
  `‖a(t)‖ ≤ 2‖a(t₀)‖`. A weak solution stays in this set for some time, so two weak solutions agree
  on an interval after `t₀`.
- *Uniqueness.* Let `t₁` be the supremum of the times up to which two weak solutions agree, and
  restart there, as in §4.2. Earlier times follow from `u(t, x) ↦ u(−t, −x)`.
- *Agreement.* By §10.1 the solution of §4.4 is a weak solution with the same value at `t₀`. By §5.1
  and continuous dependence, it conserves `∫u²`.

**Checks.**

- Uniqueness without conditions is a statement about all of `C(I; L²)`. The solutions of §4.4 for
  `s ≥ 0` are in `Y⁰_J`, and the condition `u ∈ Y⁰_J` is not assumed here.

*Needs:* §4.2, §4.4, §5.1, §10.1 and §10.2; Mathlib's `ContractingWith`.

### 10.4 Unconditional uniqueness for mKdV

Let `s ≥ 1/2`. Prove the following.
- **Uniqueness.** Two real weak solutions of (mKdV) in `C(I; H^s(𝕋))` that agree at one time are
  equal (`periodicSobolevNormSq_sub_eq_zero_of_isPeriodicWeakSolution`, with `k = 2`, for solutions
  on `[0, T]` that agree at `0`). The same holds for the renormalized equation.
- **Agreement.** A real weak solution of (mKdV) in `C(I; H^s(𝕋))` is the restriction to `I` of the
  solution of §4.4 with the same value at one time. So `∫_𝕋 v(t)²` is constant.

See Kwon and Oh, Theorem 1.1, p. 2, and Corollary 1.4, p. 3. Their proof treats the renormalized
equation (Remark 1.2, pp. 2–3), and the sign `+` of their equation, which gives `μ = −1`. They note
(footnote 3, p. 4) that the sign plays no role.

Route:
- *Reduction.* By §10.1, two weak solutions of (mKdV) with the same value at `t₀` give weak
  solutions `w₁` and `w₂` of the renormalized equation with the same value at `t₀`. If `w₁ = w₂`,
  then their `L²` norms agree, so the translations agree, and `v₁ = v₂`.
- *The coefficients.* For the renormalized equation, `a_n(t) = e^{−8π³in³t}ŵ(t, n)` satisfies
  `∂ₜa_n = 4πiμn Σ e^{−24π³iPt}a_{n₁}a_{n₂}a_{n₃} − 12πiμn|a_n|²a_n`, summed over `n₁ + n₂ + n₃ = n`
  with `P = (n₁ + n₂)(n₂ + n₃)(n₃ + n₁) ≠ 0`. This is (1.7) of the source, p. 4.
- *One differentiation by parts.* Split the nonresonant sum into the part where all `|n_j| ≤ K` and
  the rest, and differentiate the rest by parts, as in §10.2. The bounds are Lemmas 2.1–2.4,
  pp. 6–9, of the source, in `H^s`. For `s > 1/2` the argument of §10.3 then applies (§3 of the
  source, pp. 9–11). For `s = 1/2`, a part of the quintic term is differentiated by parts once more
  (§4 of the source, pp. 11–17).
- *Agreement.* As in §10.3, with the solution `w` of §4.4.

**Checks.**

- The resonant term only rotates: `Re(conj(a_n)·(−12πiμn|a_n|²a_n)) = 0`.
- The translation is needed. Without it, the coefficients of a solution of (mKdV) satisfy an
  equation with the extra term `12πiμnA(t)a_n`, which is not small at high frequencies.

*Needs:* §4.4, §10.1, §10.2 and §10.3.

### 10.5 The L⁶ estimate on the circle

Prove that for every `ε > 0` and every bounded interval `J`, `‖W(t)f‖_{L⁶(J × 𝕋)} ≲ ‖f‖_{H^ε}`, and
that `‖u‖_{L⁶(J × 𝕋)} ≲ ‖u‖_{X^{ε,b}}` for `b > 1/2`.

See Erdoğan and Tzirakis, Theorem 2.9(ii), pp. 24–25, and Corollary 3.17(ii), p. 73. The estimate is
due to Bourgain (Part II of the paper in the References), as Erdoğan and Tzirakis note before their
Theorem 2.9. The counting claim in the proof on p. 24, that `k₁ + k₂ + k₃ = p` and
`k₁³ + k₂³ + k₃³ = q` have `O(N^ε)` solutions in `[−N, N]³`, fails for `q = p³`, where `(k, −k, p)`
is a solution for every `k`.

Route: `W(t)` has period `1/(4π²)` in `t`, so let `J` be one period. Expand `|W(t)f|⁶` for `f` with
coefficients in `[−K, K]`. By Parseval's identity in `(t, x)`, the sixth power of the norm is a
constant times `Σ_{p,q}|Σ f̂(k₁)f̂(k₂)f̂(k₃)|²`, over `k₁ + k₂ + k₃ = p` and `k₁³ + k₂³ + k₃³ = q`.
For `q ≠ p³`, `p³ − q = 3(k₁ + k₂)(k₂ + k₃)(k₃ + k₁)` is a nonzero integer of size `≲ K³`. By the
divisor bound, it has `O(K^ε)` divisors, and the pair sums determine the `k_j`. So the
Cauchy–Schwarz inequality gives `O(K^ε‖f‖₂⁶)`. For `q = p³`, a pair sum is `0`, and these terms are
at most a constant times `Σ_p|f̂(p)|²(Σ_k|f̂(k)f̂(−k)|)² ≤ ‖f‖₂⁶`. Sum over dyadic blocks with `ε`
to spare. The second bound follows by §1.3.

**Checks.**

- The case `q = p³` needs its own treatment. For `f̂ = 1` on `[−K, K]` and a fixed `p`, about `6K`
  triples have `q = p³`. The Cauchy–Schwarz inequality with the number of triples would give
  `K‖f‖₂⁶` for these terms, and the factored form gives `‖f‖₂⁶`.

*Needs:* §1.3; AnalyticNumberTheoryPartI §3.1 (the divisor bound); Mathlib's Parseval identity
`tsum_sq_fourierCoeff`, in `x` and in `t`.

### 10.6 Nonlinear smoothing

Let `s > −1/2` and `0 ≤ a < min(2s + 1, 1)`. Let `γ ≥ 0`, let `V ∈ H^{s+3}(𝕋)` and
`f ∈ H^{s+3/2}(𝕋)` be real, with mean zero, and independent of time, and consider
`∂ₜu + ∂ₓ³u + γu = 3∂ₓ(u²) + 6∂ₓ(Vu) + f` (KdV_V) with real data of mean zero. Let
`W_γ(t) = e^{−γt}W(t)`. Prove the following, with constants that depend on `s`, `a`, `γ`,
`‖V‖_{H^{s+3}}` and `‖f‖_{H^{s+3/2}}`.
- **Local theory.** With `𝒳 = Y^s` for `Ξ = ℤ ∖ {0}`, the nonlinearity `3∂ₓ(u²) + 6∂ₓ(Vu) − γu + f`
  has the properties of §4.2 with the affine terms included. So the local results of §4.2 hold, with
  a time of existence that depends on `‖u(0)‖_{H^s}`.
- **One step.** For every `R` there are `δ > 0` and `C` such that every solution with
  `‖u(0)‖_{H^s} ≤ R` exists on `[0, δ]`, and `u(t) − W_γ(t)u(0)` is continuous on `[0, δ]` with
  values in `H^{s+a}` and at most `C` there.
- **Bounded intervals.** If a solution satisfies `‖u(t)‖_{H^s} ≤ R` for `0 ≤ t ≤ T`, then
  `‖u(t) − W_γ(t)u(0)‖_{H^{s+a}} ≤ C(R, T)` there.
- **KdV.** For (KdV), real data with mean zero and `‖u(0)‖_{H^s} ≤ R`,
  `‖u(t) − W(t)u(0)‖_{H^{s+a}} ≤ C(R, T)` for `|t| ≤ T`
  (`exists_tsum_fourierCoeff_sub_le_of_isPeriodicSolution`, for smooth solutions).

See Erdoğan and Tzirakis, Theorem 4.3, p. 118, with the proof in their §§4.1.2–4.1.3, pp. 119–129,
and Theorem 3.21 and Lemma 3.22, p. 81, for the local theory. Their bound in Theorem 4.3 uses a time
`δ` that the statement does not define; in the proof it is the time of the local theory,
`δ ≈ T(t)^{−6−}` (p. 126). The constants there grow with `T`, and only bounded intervals are claimed
here.

Route:
- *Local theory.* For `−γu + f`, `‖η_Tu‖_{Z^s} ≲ T^{1/2}‖u‖_{Y^s}` and
  `‖η_Tf‖_{Z^s} ≲ T^{1/2}‖f‖_{H^s}`, since both are bounded by the norm in `L²_tH^s_x`, by the
  Cauchy–Schwarz inequality in `τ` for the part of `Z^s` in `L²_ξL¹_τ`. For `6∂ₓ(Vu)`, `V` has mean
  zero, and for `m ≠ 0`, `h(n) − h(n − m) = 4π²m(3n(n − m) + m²)`, whose size is at least `π²|m|³`
  and comparable to `|m|n²` for `|n| ≥ 2|m|`. So one of the modulations of `V̂(m)ũ(τ, n − m)` and of
  the output is large, and pays for the factor `n` of `∂ₓ`; for `|n| < 2|m|` the regularity of `V`
  pays.
- *One differentiation by parts.* In the variables `a_n = (e^{γt}W(−t)u(t))^(n)`, insert the
  equation into `B₂` as in (DP1). The result is `u(t) − W_γ(t)u(0)` written as boundary terms, the
  Duhamel integral of a resonant cubic term `ρ̃`, and that of a nonresonant cubic term `D̃`,
  together with the terms that contain `V` and `f` (pp. 120–122). At `V = f = γ = 0` this is (DP1).
- *Boundary and resonant terms.* `‖B₂(u, v)‖_{H^{s+a}} ≲ ‖u‖_{H^s}‖v‖_{H^s}` for `a ≤ 1`, and the
  resonant term is bounded in `H^{s+a}` by `‖u‖_{H^s}(‖V‖²_{H^{s+a}} + ‖u‖²_{H^s})` for `a ≤ 2s + 1`
  (Lemma 4.5, p. 123). The second condition is the source of `a < 2s + 1`.
- *The nonresonant term.* `‖D̃(u, v, w)‖_{X^{s+a,b−1}_δ} ≲ ‖u‖_{Y^s_δ}‖v‖_{Y^s_δ}‖w‖_{Y^s_δ}` for
  some `b > 1/2` (Proposition 4.7, p. 126, proved on pp. 127–129). By duality it is a bound for an
  integral of four factors. Use the lower bound `|P| ≥ max|n_j|` of §10.1, the bound `|P| ≳ |n|`
  where an argument is small, §10.5 for three factors and `L²` for the fourth, and §2.2 where
  `−1/2 < s ≤ −1/3`. The inputs have `b = 1/2` and the dual function `b = 1/2 − ε`, and §10.5 needs
  `b > 1/2`. The largest of the four modulations is `≳ |P|`, and `∏_j⟨σ_j⟩^{1/2−ε} ≳ |P|^{1/2−7ε}`
  times the product of `⟨σ_j⟩^{1/2+ε}` over the other three (Erdoğan and Tzirakis, (4.23), p. 128).
  So those three factors have `b = 1/2 + ε`, and the strict inequality `a < min(2s + 1, 1)` leaves
  room for the loss `|P|^{−7ε}` and for the `ε` derivatives of §10.5 ((4.24), p. 128).
- *Steps.* By §1.5, the Duhamel integrals are in `C([0, δ]; H^{s+a})`. On `[0, T]`, write
  `u(t) − W_γ(t)u(0)` as the sum of `W_γ(t − jδ)(u(jδ) − W_γ(δ)u((j − 1)δ))` over the steps, which
  has at most `T/δ + 1` terms. For (KdV), the bound of §7.2 gives `R` on `[−T, T]`, and negative
  times follow from `u(t, x) ↦ u(−t, −x)`.

**Checks.**

- The first iterate shows the gain. For `u = W(t)g` the quadratic term of the Duhamel formula has
  the coefficients `6πin Σ e^{8π³in³t}(e^{−24π³inn₁n₂t} − 1)ĝ(n₁)ĝ(n₂)/(−24π³inn₁n₂)`, whose size is
  at most `(1/2π²)Σ|ĝ(n₁)ĝ(n₂)|/|n₁n₂|`. By the second Check of §10.2 this is in `H¹`.

*Needs:* §1.5, §1.6, §2.2, §4.2, §4.4, §7.2, §10.1, §10.2 and §10.5.

### Examples

The acceptance examples of this layer are the hand computation of (DP1) on the frequencies `±1`, the
bound for the boundary term, the rotation of a single coefficient by the resonant term, and the
solutions `(k, −k, p)` of the counting problem.

### Dependencies

Layers 1–5 and §7.2; AnalyticNumberTheoryPartI §3.1. From Mathlib, the Banach fixed-point theorem
and Parseval's identity.

## Layer 11: the weakly damped, forced equation and its global attractor

This layer treats (DKdV) `∂ₜu + ∂ₓ³u + γu = 6u∂ₓu + f` on `𝕋` for `t ≥ 0`, where `γ > 0` and `f` is
real, does not depend on time, and lies in `L̇²(𝕋)`, the space of real functions in `L²(𝕋)` with
mean zero. `Ḣ^s(𝕋)` is the space of real functions in `H^s(𝕋)` with mean zero. The damping makes the
flow dissipative: all solutions enter a fixed ball of `L̇²(𝕋)`, and their behaviour for large times
is described by a compact invariant set, the global attractor. Integrating the equation gives
`(d/dt)∫_𝕋 u = −γ∫_𝕋 u`, so the mean of a solution stays `0`. Unlike for (KdV), no change of
variables turns a nonzero mean into `0`, because it would turn `f` into a forcing that depends on
time. So the phase space is `L̇²(𝕋)`.

The sources write the equation as `U_T + U_XXX + γ′U + UU_X = F` on `ℝ/2πℤ`. The change of variables
`u(t, x) = −(2π²/3)U(8π³t, 2πx)`, `γ = 8π³γ′` and `f(x) = −(16π⁵/3)F(2πx)` turns it into (DKdV), and
`‖f‖₂/γ` and `‖u‖₂` are the same multiple, `(2π²/3)(2π)^{−1/2}`, of the sources' `‖F‖/γ′` and `‖U‖`,
the norms taken over a period. So bounds of the form `‖u‖₂ ≤ c‖f‖₂/γ` carry over unchanged.

### 11.1 Global attractors

Let `X` be a metric space, and let `S(t) : X → X` for `t ≥ 0` be continuous maps with `S(0) = id`
and `S(t + t′) = S(t)S(t′)`. Continuity in `(t, x)` jointly is not assumed; Mathlib's `Flow` assumes
it, so `S` is a family of maps. Define the following.
- A set `B ⊆ X` is **absorbing** (`IsAbsorbing`) if for every bounded `D ⊆ X` there is `T` with
  `S(t)D ⊆ B` for all `t ≥ T`.
- `S` is **asymptotically compact** on `B` (`IsAsymptoticallyCompact`) if for all `x_n ∈ B` and all
  `t_n → ∞` the sequence `S(t_n)x_n` has a convergent subsequence.
- A **global attractor** (`IsGlobalAttractor`) is a compact set `𝒜 ⊆ X` with `S(t)𝒜 = 𝒜` for all `t`
  that attracts every bounded set `D`: for every `ε > 0`, `S(t)D` lies in the `ε`-neighbourhood of
  `𝒜` for all large `t`.
- The **ω-limit set** of `B` is `ω(B) = ⋂_{s≥0} cl(⋃_{t≥s} S(t)B)`, which is Mathlib's
  `omegaLimit atTop S B`.

Prove the following.
- **Existence** (`isGlobalAttractor_omegaLimit`). If `B` is bounded and absorbing and `S` is
  asymptotically compact on `B`, then `ω(B)` is a global attractor. It is contained in the closure
  of `B`, and it is nonempty if `X` is. A point `y` is in `ω(B)` if and only if `y = lim S(t_n)x_n`
  for some `x_n ∈ B` and `t_n → ∞`.
- **Uniqueness.** A global attractor contains every bounded set `Y` with `S(t)Y = Y` for all `t`,
  and it is contained in every closed set that attracts the bounded sets. So there is at most one,
  and `ω(B′) = ω(B)` for every other bounded absorbing set `B′`.

Erdoğan and Tzirakis state this criterion as Theorem 5.16, p. 165, after Temam's
*Infinite-Dimensional Dynamical Systems in Mechanics and Physics*, with the definitions on
pp. 164–165. There (Definitions 5.13 and 5.14) an attractor need only attract each point, and with
that definition the uniqueness claimed in Theorem 5.16 fails (Checks). Erdoğan and Tzirakis, *Long
time dynamics for forced and weakly damped KdV on the torus*, Theorem A, p. 5, state the criterion
with maximality in place of uniqueness.

Route:
- *The characterization.* `X` is first countable. A point of the intersection is a limit of points
  `S(t_n)x_n` with `t_n ≥ n`.
- *Compactness and nonemptiness.* `ω(B)` is closed. A sequence `y_k = lim_n S(t_{k,n})x_{k,n}` in it
  is close to `S(t_{k,n_k})x_{k,n_k}` with `t_{k,n_k} ≥ k`, and these have a convergent subsequence.
  If `X` is nonempty, so is `B`, since it absorbs a point, and a cluster point of `S(n)x` with
  `x ∈ B` lies in `ω(B)`.
- *Invariance.* `S(t)ω(B) ⊆ ω(B)` because `S(t)` is continuous. For `y = lim S(t_n)x_n`, a cluster
  point `z` of `S(t_n − t)x_n` lies in `ω(B)`, and `S(t)z = y`.
- *Attraction.* Otherwise there are `ε > 0`, `x_n ∈ B` and `t_n → ∞` with
  `dist(S(t_n)x_n, ω(B)) ≥ ε`, and a cluster point of `S(t_n)x_n` contradicts the characterization.
  A bounded `D` satisfies `S(t + T)D ⊆ S(t)B` for `T = T(D)`.
- *Uniqueness.* If `Y` is bounded and invariant, then `Y = S(t)Y` lies within any distance of `𝒜`
  for large `t`, and `𝒜` is closed. If `C` is closed and attracts bounded sets, apply this to
  `𝒜 = S(t)𝒜`. Since `S(t)B ⊆ B` for large `t`, `ω(B)` lies in the closure of `B`.

**Checks.**

- Attraction of bounded sets is needed for uniqueness. For `x′ = x − x³` on `ℝ`, the global
  attractor is `[−1, 1]`. The set `{−1, 0, 1}` is also compact and invariant, and every orbit
  converges to one of its points. But it does not attract `[0, 1]`: `S(t)` maps `[0, 1]` onto
  itself, so `S(t)[0, 1]` contains `1/2` for every `t`.
- For `S(t)x = e^{−t}x` on an infinite-dimensional Hilbert space, the unit ball `B` is absorbing and
  not compact, `S` is asymptotically compact on it, and `ω(B) = {0}`.
- The empty set is compact and invariant, but it attracts no nonempty set. So a global attractor of
  a nonempty space is nonempty.

*Needs:* Mathlib's `omegaLimit`, `isClosed_omegaLimit`, `mem_omegaLimit_iff_frequently`,
`Metric.thickening` and `isCompact_iff_isSeqCompact`.

### 11.2 The equation in L̇²

Prove the following.
- **Well-posedness.** For `g, f ∈ L̇²(𝕋)` there is a unique `u ∈ C([0, ∞); L̇²(𝕋))` with `u(0) = g`
  that is a solution in the sense of §4.2 for `𝒳 = Y⁰` with mean zero, with the nonlinearity
  `3∂ₓ(u²) − γu + f` in the Duhamel term. For every `T`, the map from `(g, f)` to `u` in
  `C([0, T]; L²)` is Lipschitz on bounded sets. So for fixed `f` the maps `S(t)g = u(t)` are
  continuous on `L̇²(𝕋)`, and `S(t + t′) = S(t)S(t′)`.
- **Smooth solutions.** If `g, f ∈ H^∞`, then `u` is smooth on `[0, ∞) × 𝕋` and solves (DKdV) at
  every point (`IsDampedForcedSolution`).
- **Energy.** `(d/dt)‖u‖₂² = −2γ‖u‖₂² + 2∫_𝕋 fu`, and so
  `‖u(t)‖₂ ≤ e^{−γt}‖g‖₂ + (1 − e^{−γt})‖f‖₂/γ` and
  `‖u(t)‖₂² ≤ e^{−γt}‖g‖₂² + (1 − e^{−γt})‖f‖₂²/γ²` for `t ≥ 0`
  (`integral_sq_le_of_isDampedForcedSolution`, for smooth solutions).
- **Absorbing balls.** For every `r > ‖f‖₂/γ`, the ball `B_r` of radius `r` in `L̇²(𝕋)` is
  absorbing: `‖g‖₂ ≤ R` implies `S(t)g ∈ B_r` for `t ≥ γ^{−1}log(R/(r − ‖f‖₂/γ))`. The ball of
  radius `‖f‖₂/γ` is mapped into itself.

Erdoğan and Tzirakis treat the local theory in §3.3.3, pp. 80–82: the equation (3.31), the energy
bound (3.33), p. 80, and Theorem 3.21 with Lemma 3.22, p. 81. They derive the absorbing ball from
(5.7), p. 166. Their paper does the same in Theorem 2.1, p. 7, and (2), pp. 2–3. The bound
`‖u‖_{Y^s_δ} ≤ C‖g‖_{H^s}` in Theorem 3.21 and in Theorem 2.1 omits the forcing: for `g = 0` and
`f ≠ 0` the solution is not `0`. Theorem 3.21 assumes `f ∈ C²_tH^{s+3/2}_x`, more than the `f ∈ L²`
of the book's §5.4, and the ball of radius `2‖f‖₂/γ` on p. 166 is `{0}` when `f = 0`, which is not
absorbing.

Route:
- *Local theory.* For `u ∈ Y⁰` and a time-independent `f`, `‖η_Tu‖_{Z⁰} ≲ T^{1/2}‖u‖_{Y⁰}` and
  `‖η_Tf‖_{Z⁰} ≲ T^{1/2}‖f‖₂`: both are bounded by the norm in `L²_{t,x}`, by the Cauchy–Schwarz
  inequality in `τ` for the part of `Z⁰` in `L²_ξL¹_τ`. Together with (N2) for `3∂ₓ(u₁u₂)` (§4.4),
  the proof of §4.1 applies to the map `x ↦ ηW(t)g + η𝒟(3∂ₓ((η_Tx)²) − γη_Tx + η_Tf)`. Its linear
  and constant terms are small for small `T`, and `T` depends on `‖g‖₂`, `γ` and `‖f‖₂`. Uniqueness,
  maximal solutions and Lipschitz dependence follow as in §4.2, and the dependence on `f` is
  Lipschitz as well.
- *Smooth solutions.* The same argument in `Y^s` gives persistence of regularity from `s₀ = 0` to
  every `s ≥ 0` when `f ∈ H^s`. For `g, f ∈ H^∞`, the Duhamel formula then holds in
  `C¹([0, T]; H^s)`, as in §4.6.
- *Energy.* For smooth solutions, multiply by `u` and integrate: `∫u∂ₓ³u = 0` and `∫u²∂ₓu = 0` on
  `𝕋`. Pass to general `(g, f)` by the Lipschitz dependence. For the first bound, apply Grönwall's
  inequality to `(‖u‖₂² + ε²)^{1/2}` and let `ε → 0`. For the second, use `2∫fu ≤ γ‖u‖₂² + ‖f‖₂²/γ`.
  Global existence follows from the bound and the local theory.

**Checks.**

- The change of variables to the sources' normalization is exact: substituting
  `u(t, x) = −(2π²/3)U(8π³t, 2πx)` and `f(x) = −(16π⁵/3)F(2πx)` gives `−(16π⁵/3)` times
  `U_T + U_XXX + γ′U + UU_X − F` at `(8π³t, 2πx)`. The `L²` norms on `𝕋` of `u` and of `f/(8π³)`
  carry the same factor, so `‖f‖₂/γ` keeps its form.
- Stationary solutions with a given profile. For smooth `v` with mean zero, `v` is a stationary
  solution for `f = ∂ₓ³v + γv − 6v∂ₓv`, and `∫fv = γ‖v‖₂²`. So `‖v‖₂ ≤ ‖f‖₂/γ`, in agreement with
  the invariant ball. For `v = a cos 2πx`, `f = 8π³a sin 2πx + γa cos 2πx + 6πa² sin 4πx`.

*Needs:* §1.6, §4.1, §4.2, §4.4, §4.6 and §11.1; Mathlib's Grönwall inequality.

### 11.3 Asymptotic smoothing

Let `W_γ(t) = e^{−γt}W(t)`, the group of the linear damped equation. Prove, for `0 < s < 1` and data
`g ∈ L̇²(𝕋)`:
- **Smoothing.** `u(t) − W_γ(t)g ∈ C([0, ∞); H^s)`, and
  `sup_{t≥0}‖u(t) − W_γ(t)g‖_{H^s} ≤ C(s, γ, ‖g‖₂, ‖f‖₂)`.
- **After absorption.** There is `T = T(γ, ‖g‖₂, ‖f‖₂)` with
  `‖u(t) − W_γ(t − T)u(T)‖_{H^s} ≤ C(s, γ, ‖f‖₂)` for all `t ≥ T`
  (`exists_tsum_fourierCoeff_sub_le_of_isDampedForcedSolution`, for smooth solutions).

See Erdoğan and Tzirakis, Theorem 5.18 and Corollary 5.19, pp. 167–168, and their paper, Theorem 1.1
and Corollary 1.2, p. 3. Both state the smoothing on `𝕋 × ℝ`, but the proofs use the energy bound of
§11.2, which holds for `t ≥ 0` only.

Route (the book, pp. 167–168):
1. *Removing the forcing.* Let `v = ∂ₓ^{−3}f`, the function with mean zero and transform
   `f̂(ξ)/(2πiξ)³`, so that `v ∈ Ḣ³` and `‖v‖_{H³} ≲ ‖f‖₂`. Then `w = u − v` solves
   `∂ₜw + ∂ₓ³w + γw = 3∂ₓ(w²) + 6∂ₓ(vw) + f_v` with `f_v = 6v∂ₓv − γv ∈ Ḣ²`. This is (KdV_V) of
   §10.6 with the potential `v ∈ H³`, damping `γ` and forcing `f_v ∈ H²`. The function `v` does not
   depend on time, so it satisfies the Duhamel formula of `∂ₜv + ∂ₓ³v + γv = f + γv`, and `ηv ∈ Y⁰`
   for a cut-off `η` in time, since `v ∈ H³`. Subtracting this formula from that of `u` gives the
   Duhamel formula of (KdV_V) for `w`, so `w` is the solution of §10.6, by its uniqueness.
2. *One step.* By §10.6 with `0` in place of `s` and with `a = s`, there are `δ > 0` and `C`,
   depending on `R`, `γ` and `‖f‖₂`, such that `‖w(t) − W_γ(t)w(0)‖_{H^s} ≤ C` for `0 ≤ t ≤ δ` when
   `‖w(0)‖₂ ≤ R`. Also `‖v − W_γ(t)v‖_{H^s} ≤ 2‖v‖_{H³}`. So the same holds for `u`.
3. *All times.* By §11.2, `‖u(jδ)‖₂ ≤ ‖g‖₂ + ‖f‖₂/γ` for all `j`. Write
   `u(t) − W_γ(t)g = Σ_j W_γ(t − jδ)[u(jδ) − W_γ(δ)u((j − 1)δ)]` plus the last partial step.
   `W_γ(t)` has norm `e^{−γt}` on `H^s`, so the sum is at most `C/(1 − e^{−γδ})`.
4. *After absorption.* Take `T` with `u(T) ∈ B_r` for `r = 1 + ‖f‖₂/γ` (§11.2), and apply the first
   statement to the data `u(T)`.

**Checks.**

- Without the nonlinearity there is no limit on `s`. The solution of the linear equation
  `∂ₜu + ∂ₓ³u + γu = f` has
  `û(t, ξ) = e^{(8π³iξ³−γ)t}ĝ(ξ) + f̂(ξ)(1 − e^{(8π³iξ³−γ)t})/(γ − 8π³iξ³)`, and
  `|γ − 8π³iξ³| ≳ ⟨ξ⟩³` for `ξ ≠ 0`, so `u(t) − W_γ(t)g` is bounded in `H³`. The restriction `s < 1`
  comes from `6u∂ₓu`.

*Needs:* §1.1, §10.6 and §11.2.

### 11.4 The global attractor

Prove that the maps `S(t)` of §11.2 on `X = L̇²(𝕋)` have a global attractor `𝒜` in the sense of
§11.1, that `‖a‖₂ ≤ ‖f‖₂/γ` for `a ∈ 𝒜`, and that for every `0 < s < 1`, `𝒜` is a compact subset of
`H^s`, bounded in `H^s` by a constant that depends only on `s`, `γ` and `‖f‖₂`.

See Erdoğan and Tzirakis, Theorem 5.17, p. 167, with the proof on pp. 167–169, and their paper,
Theorem 1.6, p. 6. The paper's §5 shows that each orbit is precompact, and calls this stronger than
asymptotic compactness. It is weaker, but the bound there is uniform on bounded sets of data, which
is what the book's proof uses. Ghidaglia (*J. Differential Equations* 74 (1988)) found a global
attractor in `H²` for the weak topology, of finite Hausdorff dimension in `H¹`, Goubet (*Discrete
Contin. Dyn. Syst.* 6 (2000)) a global attractor in `L̇²` that is a compact subset of `H³`, and
Tsugawa (*Commun. Pure Appl. Anal.* 3 (2004)) one in `Ḣ^s` for `s > −3/8`, as described by Erdoğan
and Tzirakis, pp. 166–167, and by Li and Wu, p. 2.

Route:
- *Absorbing set.* `B_r` with `r = 1 + ‖f‖₂/γ` (§11.2).
- *Asymptotic compactness.* For `x_n ∈ B_r` and `t_n → ∞`, write
  `S(t_n)x_n = W_γ(t_n)x_n + (S(t_n)x_n − W_γ(t_n)x_n)`. The first term has norm at most
  `e^{−γt_n}r`. By §11.3 the second lies in a ball of `H^s` for some `s > 0`, which is compact in
  `L²(𝕋)`: on it the frequencies `|ξ| > K` carry at most `⟨K⟩^{−2s}` times the square of the radius,
  uniformly.
- *Bounds.* For every `r > ‖f‖₂/γ`, `ω(B_r) = 𝒜` (§11.1), and it lies in the closed ball of radius
  `r`. By §11.3, the sets `cl ⋃_{t≥τ}S(t)B_r` lie, for large `τ`, in a `δ_τ`-neighbourhood in `L²`
  of the closed ball of radius `C(s, γ, ‖f‖₂)` in `H^s`, with `δ_τ → 0`. That ball is closed in
  `L²`, because the norm of `H^s` is lower semicontinuous for convergence in `L²`, so it contains
  `𝒜`. Compactness in `H^s` follows from the bound in `H^{s′}` for some `s < s′ < 1`.

**Checks.**

- For `f = 0` every solution satisfies `‖u(t)‖₂ ≤ e^{−γt}‖g‖₂`, and `𝒜 = {0}`.

*Needs:* §11.1, §11.2 and §11.3.

### 11.5 Large damping

Let `c₀ = 24σ_*^{1/2}`, where `σ_*` is the supremum over `γ > 0` of
`γΣ_{ξ∈ℤ∖{0}} 4π²ξ²/(γ² + 64π⁶ξ⁶)`. Then `σ_* < 0.19`, so `c₀ < 11`. Prove that if
`γ^{3/2} > c₀‖f‖₂`, then:
- there is a unique `v ∈ Ḣ³(𝕋)` with `∂ₓ³v + γv − 6v∂ₓv = f` and `‖∂ₓv‖_∞ ≤ γ/12`, and `v` is smooth
  if `f` is;
- every solution satisfies `‖u(t) − v‖₂ ≤ e^{−3γt/4}‖u(0) − v‖₂`
  (`exists_stationary_of_isDampedForcedSolution`, for smooth `f` and smooth solutions, with `11` in
  place of `c₀`);
- so `𝒜 = {v}`.

See Erdoğan and Tzirakis, §5.4.1, pp. 169–171, Lemma 5.20 and the convergence argument on p. 171,
after Cabral and Rosa (*Physica D* 192 (2004)). In the hypothesis of Lemma 5.20, `min` should be
`max`. For every value of its constant `C` and `0 < ‖f‖₂ < 4/C⁴`, `C²‖f‖₂ < (2C‖f‖₂)^{2/3}`. Every
`γ` with `C²‖f‖₂ ≤ γ < (2C‖f‖₂)^{2/3}` satisfies the printed condition, but then
`Cγ^{−1/2}‖f‖₂ > γ/2`, and the set `X` of the lemma is empty. The map `T` of the proof does not
preserve the condition `v(0) = 0`. The route below iterates on `∂ₓv` instead.

Route:
- *The stationary solution.* Let `A = ∂ₓ³ + γ`, with symbol `γ − 8π³iξ³`, so `‖A^{−1}‖ ≤ γ^{−1}` on
  `L²(𝕋)`, and `‖∂ₓA^{−1}h‖_∞ ≤ G(γ)^{1/2}‖h‖₂` with `G(γ) = Σ_{ξ≠0}4π²ξ²/(γ² + 64π⁶ξ⁶)`, by the
  Cauchy–Schwarz inequality for the Fourier series. For a real continuous `p` with `‖p‖_∞ ≤ γ/12`,
  `‖6pA^{−1}‖ ≤ 1/2`, so `A − 6p` is invertible with `‖(A − 6p)^{−1}‖ ≤ 2γ^{−1}`. Let
  `Φ(p) = ∂ₓ(A − 6p)^{−1}f`. Then `‖Φ(p)‖_∞ ≤ 2G(γ)^{1/2}‖f‖₂ ≤ γ/12`, and
  `‖Φ(p) − Φ(q)‖_∞ ≤ 24G(γ)^{1/2}γ^{−1}‖f‖₂‖p − q‖_∞`, which is a contraction factor less than `1`.
  At the fixed point `p`, `v = (A − 6p)^{−1}f` has `∂ₓv = p` and solves the equation. Its mean is
  `0`: integrating gives `γ∫v = ∫f = 0`. If `f ∈ H^k`, the equation gives `v ∈ H^{k+3}`.
- *Convergence.* `w = u − v` satisfies `(d/dt)‖w‖₂² = −2γ‖w‖₂² + 6∫(∂ₓv)w²`, so
  `‖w(t)‖₂ ≤ e^{−(γ−3‖∂ₓv‖_∞)t}‖w(0)‖₂`. This also gives the uniqueness of `v` among stationary
  solutions in `L̇²`.

**Checks.**

- `γG(γ) → 1/6` as `γ → ∞`, since the sum approaches `∫ 4π²ξ²/(γ² + 64π⁶ξ⁶) dξ = 1/(6γ)`, and
  `γG(γ) → 0` as `γ → 0`. Numerically the supremum `σ_* ≈ 0.1875` is attained near `γ = 300`.
- The condition is sufficient, not necessary. For `v = a cos 2πx` (§11.2), `‖∂ₓv‖_∞ = 2πa`, so the
  convergence argument gives `𝒜 = {v}` when `6πa < γ`, for instance for `γ = 1` and `a = 0.02`,
  where `γ^{3/2} = 1` is far below `c₀‖f‖₂ ≈ 36`.

*Needs:* §11.2 and §11.4; Mathlib's Banach fixed-point theorem (`ContractingWith`).

### Examples

The acceptance examples of this layer are the flow of `x′ = x − x³`, for which the global attractor
is `[−1, 1]` and not `{−1, 0, 1}`; the stationary solution `a cos 2πx` with its forcing; and the
constant `c₀` of the large damping condition.

### Dependencies

§1.1, §1.6, Layer 4 (§4.1, §4.2, §4.4 and §4.6) and Layer 10 (§10.6). From Mathlib, ω-limit sets,
`Metric.thickening`, sequential compactness, Grönwall's inequality and the Banach fixed-point
theorem.

## Downstream consumers

- The theory of Strichartz estimates on tori by decoupling, and of nonlinear Schrödinger equations
  on tori in higher dimension, uses the spaces of Layer 1 and the local theory of §4.2.
- The construction of invariant measures for the periodic equations uses the local theory of §4.4
  and §4.5 and the conservation laws of §5.1.
- The low-regularity theory of other dispersive equations, such as the Benjamin–Ono equation and the
  generalized KdV equations, uses Layer 1, the counting bounds of §2.1 and the fixed-point theorem
  of §4.1.
- The theory of KdV and mKdV by complete integrability uses the smooth and Schwartz solutions of
  §4.6 and §5.2 and Miura's transformation (§5.3).
- Unconditional uniqueness and nonlinear smoothing for other periodic dispersive equations, such as
  the cubic Schrödinger equation on `𝕋`, use the differentiation by parts of §10.2 and §10.4.
- The long-time dynamics of damped, forced dispersive equations use the criterion of §11.1 and the
  smoothing of §10.6.

## Scope and ownership

This roadmap owns:
- Sobolev spaces on circles of any period `λ ≥ 1` and on the line, with norms, duality and
  inequalities that are uniform in `λ`;
- Fourier restriction norm spaces, with the endpoint spaces `Y^w` and `Z^w`, their linear estimates,
  time cut-offs, Duhamel's formula and restriction to time intervals;
- bilinear `L²` estimates by counting for the Airy and the Schrödinger relation, and the resulting
  `L⁴` estimates on the line and on circles;
- the multilinear estimates for KdV, mKdV and the cubic Schrödinger equation in these spaces, and
  their failure below the thresholds;
- the multilinear fixed-point theorem with analytic dependence and persistence, and the abstract
  local theory of §4.2;
- the notions of solution of KdV, mKdV and the cubic Schrödinger equation in these spaces, on the
  line and on circles; their local theory, and smooth and Schwartz solutions;
- the conservation laws of §5.1 and Miura's transformation as a map between Sobolev spaces;
- modified energies and almost conservation for KdV, and global well-posedness of KdV and mKdV;
- the failure of uniform continuity and of smoothness of the flows in Layer 8, with the small
  travelling waves;
- the resolution spaces of Layer 9 with the local maximal estimate for the Airy group on frequency
  blocks (§9.1), the second modified energy `E⁴`, and global well-posedness of KdV at `s = −3/4` and
  of mKdV at `s = 1/4` on the line;
- weak solutions of KdV and mKdV on `𝕋`, differentiation by parts, unconditional uniqueness, the
  `L⁶` estimate for the Airy group on `𝕋`, and nonlinear smoothing for KdV with a potential, damping
  and forcing;
- global attractors of semigroups of continuous maps on metric spaces (§11.1), and the global
  attractor of (DKdV).

The neighbouring roadmaps own the following, and nothing of it is restated here.
- **DispersiveHarmonicAnalysis** owns the Airy group on `L²(ℝ)`, its dispersive, Strichartz,
  smoothing and maximal estimates (Layer 8), the bilinear refinement for the Schrödinger equation
  (§9.1), and the fractional Leibniz rules (Layer 3). Only §§8.1–8.4 are used here. It excludes the
  restriction norm spaces and local-in-time maximal estimates in `L²_xL^∞_T`, and it has no bilinear
  estimate for the Airy equation. §9.1 here proves the local maximal estimate for the Airy group on
  frequency blocks.
- **NonlinearSchrodingerEquations** owns the Cauchy theory of the nonlinear Schrödinger equation on
  `ℝ^d`. Its scope excludes Fourier restriction norm spaces, the equation on tori and ill-posedness.
  Its notion of solution (§1.2) uses the Euclidean Strichartz spaces, so §4.5 defines solutions on
  circles, and proves that on the line the two notions give the same solutions.
- **PDE** owns the Schrödinger group and its Strichartz estimates on `ℝ^n` (Layer 8), and Besov
  spaces (Layer 7). Only §8.2 is used here, in §4.5.
- **ComplexCurveModuli** §3.1 owns the spaces `TauCeti.CircleSobolev`, whose norm does not involve
  the period. The norms of §1.1 are equivalent to it on each circle, but not uniformly in the
  period.
- **CompressibleEulerEquations** (Layer 4) owns Sobolev spaces of integer order on circles of any
  period, with real values. The orders here are real, and mostly fractional or negative.
- **ClassicalApproximationSpaces** owns Besov spaces on the torus of period `1` and their
  embeddings.
- **ComplexKahlerGeometry** §5.4 owns duality and conjugation for `H^s(ℝ^n)` of real order.
- **BochnerSpaces** owns Fubini's theorem for `Lᵖ` spaces of vector-valued functions.
- **IncompressibleFluids** owns the product estimates in `H^s(E)` for `s > 0` (§3.3), and a bilinear
  fixed-point lemma (§5.1). §4.1 differs from this lemma in three ways: the map is multilinear, the
  solution depends analytically on the data, and it contains a statement on persistence.
- **OneParameterSemigroups** and **OperatorTheory/SelfAdjointSpectralTheory** own semigroups,
  Stone's theorem and multiplication operators. The groups here are given by explicit multipliers.
  The semigroups of §11.1 are families of nonlinear maps, without generators.
- **PoincareBendixson**, **LyapunovStabilityOfODEs** and **ConesOfRankKAndMonotoneFlows** own
  ω-limit sets of flows and semiflows in finite dimension. §11.1 uses Mathlib's `omegaLimit` for
  sets of initial data in a metric space, with no compactness of the space.
- **AnalyticNumberTheoryPartI** §3.1 owns the divisor bound: the number `d(n)` of divisors of `n`
  satisfies `d(n) ≤ C_εn^ε`. It is used in §10.5.
- **FormalConnectionsOpers** owns the formal theory: KdV as a flow on differential polynomials
  (§7.3), and Miura's transformation for opers (§7.5). The equation in §7.3 there is (KdV), and the
  transformation in §7.5 there, `q = u² − u′`, is `M₊` after a change of sign. Here §5.3 treats the
  transformation of solutions in Sobolev spaces.
- **SolitaryWavesAndBlowUp** owns the solitary waves of nonlinear Schrödinger equations and their
  stability. The travelling waves of §8.1 are small and periodic, and nothing is proved about their
  stability.
- **SemilinearWaveEquations** owns the Cauchy theory of semilinear wave equations. Restriction norm
  spaces for the wave equation are in neither roadmap.
- **DiracScatteringAndNonlinearFourierTransform** and **SchrodingerOperatorsAndSpectralTypes** own
  the scattering and spectral theory of the operators that appear in the integrable theory of these
  equations. No spectral or scattering theory is used here.

Not part of this roadmap:
- uniqueness of the solutions at `s = −3/4` outside the small balls of §9.3; unconditional
  uniqueness and nonlinear smoothing on the line; and unconditional uniqueness of KdV below `L²(𝕋)`
  and of mKdV below `H^{1/2}(𝕋)`;
- maximal estimates in `L²_xL^∞_T` for groups other than the Airy group, and in other mixed norms,
  and the mixed-norm Leibniz and chain rules;
- the theory below the thresholds of uniform continuity, where the flows of KdV on the line and on
  the circle are still continuous in `H^{−1}`, and norm inflation and discontinuity of flows;
- growth rates of Sobolev norms;
- inverse scattering, Lax pairs, conservation laws in negative Sobolev spaces, and Birkhoff normal
  forms;
- decoupling, Strichartz estimates on tori of dimension at least two, and the `L⁶` estimate for the
  Schrödinger equation on `𝕋`;
- invariant measures and random data;
- the global attractor of (DKdV) below `L²`, its finite dimension and its regularity in `H^s` for
  `s ≥ 1`, and the long-time dynamics of forced or damped equations other than (DKdV);
- the stability of solitary and travelling waves, and the Benjamin–Ono and generalized KdV
  equations.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- The Fourier transform on `L²` with values in a Hilbert space,
  `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean:51`), and
  Plancherel's theorem for Schwartz functions, `SchwartzMap.integral_norm_sq_fourier`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean:308`). Used in §1.1 and §1.2.
- `BesselPotentialSpace` (`Mathlib/Analysis/FunctionalSpaces/BesselPotentialSpace.lean:47`), with
  `BesselPotentialSpace.norm_fourier_toLp_eq` (`:276`) for values in a Hilbert space. Used in §1.1
  and §1.2.
- The inner product of `WithLp 2 (ℝ × ℝ)`, `WithLp.prod_inner_apply`
  (`Mathlib/Analysis/InnerProductSpace/ProdL2.lean:46`), and its Lebesgue measure,
  `WithLp.volume_preserving_toLp`
  (`Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean:211`). They identify
  `restrictionNormSq` with the norm of §1.2. Used in §1.2.
- Circles and Fourier series: `AddCircle` (`Mathlib/Topology/Instances/AddCircle/Defs.lean:190`),
  with total mass `AddCircle.measure_univ`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Periodic.lean:69`). The coefficients
  `fourierCoeff` (`Mathlib/Analysis/Fourier/AddCircle.lean:297`) and `fourierCoeffOn` (`:352`),
  Parseval's identity `tsum_sq_fourierCoeff` (`:452`), and the convergence theorem
  `has_pointwise_sum_fourier_series_of_summable` (`:503`). Used in the Conventions and §1.1, and
  `tsum_sq_fourierCoeff` also in §10.5.
- `integrable_rpow_neg_one_add_norm_sq`
  (`Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:145`): `⟨x⟩^{−r}` is integrable on `ℝ`
  for `r > 1`. Used in §1.1 and §1.3.
- Hölder's inequality for weights, `ENNReal.lintegral_mul_norm_pow_le`
  (`Mathlib/MeasureTheory/Integral/MeanInequalities.lean:222`), and the Cauchy–Schwarz inequality
  `ENNReal.lintegral_mul_le_Lp_mul_Lq` (`:202`). Used in §1.2, §1.3 and Layers 2 and 3.
- Tonelli's theorem, `MeasureTheory.lintegral_lintegral_swap`
  (`Mathlib/MeasureTheory/Measure/Prod.lean:1102`). Used in §2.1.
- Dominated convergence, `MeasureTheory.tendsto_integral_of_dominated_convergence`
  (`Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:58`). Used in §1.3, §1.6, §8.3 and
  §8.4. Differentiation under the integral sign, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`
  (`Mathlib/Analysis/Calculus/ParametricIntegral.lean:569`). Used in §5.1 and §6.3.
- The integral of a derivative: it is `0` on the line, if the function and its derivative are
  integrable, by `MeasureTheory.integral_eq_zero_of_hasDerivAt_of_integrable`
  (`Mathlib/MeasureTheory/Integral/IntegralEqImproper.lean:1065`). Over one period, use
  `intervalIntegral.integral_eq_sub_of_hasDerivAt`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/FundThmCalculus.lean:1148`). Used in §4.6 and
  §5.1.
- `ContractingWith.fixedPoint` (`Mathlib/Topology/MetricSpace/Contracting.lean:276`) with
  `ContractingWith.fixedPoint_unique` (`:283`). For continuous multilinear maps,
  `ContinuousMultilinearMap.norm_image_sub_le`
  (`Mathlib/Analysis/Normed/Module/Multilinear/Basic.lean:666`) and
  `ContinuousMultilinearMap.analyticOnNhd` (`Mathlib/Analysis/Analytic/CPolynomial.lean:166`). Used
  in §4.1, and `ContractingWith` also in §10.3 and §11.5.
- Grönwall's inequality, `norm_le_gronwallBound_of_norm_deriv_right_le`
  (`Mathlib/Analysis/ODE/Gronwall.lean:134`). Used in §4.6, §8.3, §8.4 and §11.2.
- The mean value inequality, `Convex.norm_image_sub_le_of_norm_deriv_le`
  (`Mathlib/Analysis/Calculus/MeanValue.lean:728`), and Taylor's formula,
  `taylor_mean_remainder_bound` (`Mathlib/Analysis/Calculus/Taylor.lean:390`). Used in §6.4.
- `SchwartzMap` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean:75`),
  `MeasureTheory.eLpNorm` (`Mathlib/MeasureTheory/Function/LpSeminorm/Defs.lean:92`), `lineDeriv`
  (`Mathlib/Analysis/Calculus/LineDeriv/Basic.lean:109`) and `iteratedDeriv`
  (`Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean:55`). Used in `Suggested.lean`, and
  `SchwartzMap` also in §4.6.
- ω-limit sets, `omegaLimit` (`Mathlib/Dynamics/OmegaLimit.lean:50`), with `isClosed_omegaLimit`
  (`:84`) and `mem_omegaLimit_iff_frequently` (`:120`); `Metric.thickening`
  (`Mathlib/Topology/MetricSpace/Thickening.lean:53`) with `Metric.mem_thickening_iff` (`:143`); and
  `isCompact_iff_isSeqCompact` (`Mathlib/Topology/Sequences.lean:415`). Used in §11.1 and
  `Suggested.lean`.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`). `Suggested.lean` imports no Tau Ceti module.

- `TauCeti.CircleSobolev` (`Analysis/Sobolev/Circle/Basic.lean:197`), with norm
  `‖a‖² = Σ(1 + |n|)^{2s}‖a_n‖²` for every real `s`; the closed subspaces of sequences with given
  support, `TauCeti.CircleSobolev.supported` (`Analysis/Sobolev/Circle/Laurent.lean:79`), which
  include the functions with mean zero; and the algebra property for `s > 1/2`,
  `TauCeti.CircleSobolev.norm_mul_le` (`Analysis/Sobolev/Circle/Algebra.lean:288`). Used in §1.1,
  §4.4 and §4.6.
- `TauCeti.fourierCoeffOn_iteratedDeriv` (`Analysis/Fourier/FourierCoeffOn.lean:184`): the Fourier
  coefficients of the derivatives of a periodic function. Used in §5.2.
- `MeasureTheory.MemLp.hasSum_fourierCoeff_mul` (`Analysis/Fourier/Uniqueness.lean:139`): the
  Fourier coefficients of a product of two functions in `L²`. Used in §2.1.
- `TauCeti.lintegral_Lp_lintegral_le` (`MeasureTheory/Integral/MinkowskiIntegral.lean:199`):
  Minkowski's integral inequality. Used in §1.3 and §2.1.
- `TauCeti.lintegral_rpow_lintegral_mul_le_of_inv_add_inv_eq`
  (`MeasureTheory/Integral/SchurTest.lean:74`) and `TauCeti.lintegral_rpow_lintegral_mul_le`
  (`:132`): Young's inequality for kernels and Schur's test. Used in §1.4, §1.6, §2.1 and §2.2.
- `TemperedDistribution.MemSobolev.exists_zeroAtInftyContinuousMap_ae_eq`
  (`Analysis/Sobolev/BesselPotential/Embedding.lean:81`): for `s > 1/2`, functions in `H^s(ℝ)` with
  values in a Hilbert space are continuous and tend to `0` at infinity. Used in §1.3.
- `HasStrictFDerivAt.analyticAt_implicitFunctionOfProdDomain`
  (`Analysis/Analytic/Inverse.lean:148`): the analytic implicit function theorem in Banach spaces.
  Used in §4.1 and §8.1.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

- §8.1: the Airy group `W(t)` on `L²(ℝ)`, consumed in §2.4.
- §8.2: the Strichartz estimate `‖D^{θ/4}W(t)f‖_{L^{4/θ}_tL^{2/(1−θ)}_x} ≲ ‖f‖₂` for `θ = 2/3`,
  which is `‖D^{1/6}W(t)f‖_{L⁶(ℝ²)} ≲ ‖f‖₂`, consumed in §2.4; and the dispersive estimate for
  `θ = 1`, `‖D^{1/2}W(t)f‖_∞ ≲ |t|^{−1/2}‖f‖₁`, consumed in §9.1.
- §8.3: the smoothing identity `∫_ℝ|∂ₓW(t)f(x)|² dt = ‖f‖₂²/3` for every `x`, consumed in §9.1.
- §8.4: the maximal estimate `‖sup_t|W(t)f|‖_{L⁴(ℝ)} ≲ ‖D^{1/4}f‖₂`, consumed in §9.1.

### From TauCetiRoadmap.AnalyticNumberTheoryPartI

- §3.1: for every `ε > 0` the number `d(n)` of divisors of `n` satisfies `d(n) ≤ C_εn^ε` for all
  `n ≥ 1`, consumed in §10.5.

### From TauCetiRoadmap.NonlinearSchrodingerEquations

- §1.2: the notion of solution on the line and Duhamel's formula for it, consumed in §4.5.
- §2.2: the Galilean transformation, consumed in §3.6, §4.5 and §8.3.
- §3.2: `‖f‖_∞ ≤ ‖f‖₂^{1/2}‖f′‖₂^{1/2}` on the line, consumed in §1.1.
- §4.1: for the cubic power in dimension one, the global solution for each datum in `L²`, which is
  in `C([0, ∞); L²)` and in `L⁸([0, T]; L⁴)` for every `T`, consumed in §4.5.

### From TauCetiRoadmap.PDE

- §8.2 (X1.2): in dimension one, for forcing in the dual space `L^{8/7}([0, T]; L^{4/3})` of the
  admissible pair `(8, 4)`, Duhamel's integral is in `C([0, T]; L²)`, and the maximum of its `L²`
  norm over `[0, T]` is at most a constant times the norm of the forcing. Consumed in §4.5.

### From TauCetiRoadmap.BochnerSpaces

- §4.2: the isometry `L²(ℝ; L²(Ξ)) ≅ L²(ℝ × Ξ)` for σ-finite measures, consumed in §1.2.

### From TauCetiRoadmap.ComplexKahlerGeometry

- §5.4 (K5a): the pairing between `H^s(ℝ^n)` and `H^{−s}(ℝ^n)`, and complex conjugation as an
  isometry of `H^s(ℝ^n)`, for every real `s`, consumed in §1.1.

### From TauCetiRoadmap.IncompressibleFluids

- §3.3 (N10): `H^s(ℝ)` is an algebra for `s > 1/2`, consumed in §4.6 and §8.3.
- §5.1 (M16): the bilinear fixed-point lemma, compared with §4.1.

## References

Page numbers of arXiv versions are those of the version named.

- A. V. Babin, A. A. Ilyin, E. S. Titi, *On the regularization mechanism for the periodic
  Korteweg–de Vries equation*, Comm. Pure Appl. Math. 64 (2011), 591–648, numbering and pages of
  arXiv:0910.1389v2: Definition 3.1 with Remark 3.1 (p. 6) (§10.1); (3.13)–(3.31) (pp. 7–10) and
  Lemmas 7.2, 7.6, 7.11 and 7.14 (pp. 28–40) (§10.2); Remark 3.5 (p. 10) and Theorems 6.3–6.4
  (pp. 27–28) (§10.3).
- J. Bourgain, *Fourier transform restriction phenomena for certain lattice subsets and applications
  to nonlinear evolution equations*:
  - Part I, *Schrödinger equations*, Geom. Funct. Anal. 3 (1993), 107–156: Theorem 5 (p. 110)
    (§5.2); Propositions 2.1 and 2.6 (p. 112) (§2.2); Theorem 4.45 (p. 141) (§4.5); (5.76)–(5.77)
    (pp. 151–152) (§1.2).
  - Part II, *The KdV-equation*, Geom. Funct. Anal. 3 (1993), 209–262: (7.14) (p. 211) (§1.2);
    Proposition 7.15 (p. 211) (§2.2); (7.91)–(7.94) (p. 221) (§3.2); pp. 209–222 (§4.4); Theorem 5
    (p. 221) and Proposition 8.37 (p. 227) (§5.2); (8.11) (p. 224) (§3.4); Proposition 8.45 (p. 228)
    (§3.4, §4.4); §10, Lemma 1 (p. 254) (§2.3).
- J. Bourgain, *Periodic Korteweg de Vries equation with measures as initial data*, Selecta Math.
  (N.S.) 3 (1997), 115–159: §6 (pp. 155–158) (§8.6).
- N. Burq, P. Gérard, N. Tzvetkov, *An instability property of the nonlinear Schrödinger equation on
  S^d*, Math. Res. Lett. 9 (2002), 323–335: Theorem 1 (p. 324) (§8.2).
- M. Cabral, R. Rosa, *Chaos for a damped and forced KdV equation*, Physica D 192 (2004), 265–278,
  as described by Erdoğan and Tzirakis, §5.4.1 (pp. 169–171) (§11.5).
- M. Christ, J. Colliander, T. Tao, *Asymptotics, frequency modulation, and low regularity
  ill-posedness for canonical defocusing equations*, Amer. J. Math. 125 (2003), 1235–1293, numbering
  and pages of arXiv:math/0203044v3: Lemma 9.1 (p. 36) (§5.3); (11.1)–(11.4) (p. 42) (§8.1); Theorem
  8 (p. 7) and pp. 41–42 (§8.2); Theorem 4 (p. 5) with its proof (pp. 19–24), (6.5)–(6.6) (p. 24),
  and pp. 24–35 (§8.4); Theorem 7 (p. 7) and §9 (pp. 35–37) (§8.5).
- M. Christ, J. Colliander, T. Tao, *Ill-posedness for nonlinear Schrödinger and wave equations*,
  arXiv:math/0311048v1, 2003: Theorem 1 (p. 4), Lemma 2.1 (p. 10) and the proof (pp. 10–15) (§8.3).
- J. Colliander, M. Keel, G. Staffilani, H. Takaoka, T. Tao, *Sharp global well-posedness for KdV
  and modified KdV on ℝ and 𝕋*, J. Amer. Math. Soc. 16 (2003), 705–749, numbering and pages of
  arXiv:math/0110045v2:
  - (4.1)–(4.2) (p. 10) (Conventions); (7.3)–(7.9) (pp. 22–23) (§1.1); (7.19)–(7.20) and Lemma 7.1
    (p. 24) and Lemma 7.2 (p. 25) (§1.6); p. 7 (§1.7);
  - Proposition 3 (p. 27), (7.27) (p. 25), Case 3 (p. 28), (7.46) (p. 29, used on pp. 29–30) and the
    cases on pp. 29–32 (§3.2); §7.5 (pp. 32–33) (§4.4);
  - (9.2)–(9.3) (p. 37) and (9.10)–(9.11) (p. 39) (§5.3);
  - (4.7) (p. 11), §6.2 (p. 18) and (6.18) (p. 21) (§6.1); Proposition 2 (pp. 17–18) and Proposition
    4 (p. 33) (§6.2); Proposition 1 (p. 8), (3.5)–(3.6) (pp. 8–9), the example on p. 9, and (4.16)
    (p. 12) (§6.3); Lemma 4.4 (p. 11) and its proof (p. 13) (§6.4); Lemma 6.1 (p. 18) (§6.5); Lemmas
    5.1 and 5.2 (pp. 15–16), Lemma 4.4 (p. 11) and (6.14)–(6.15) (p. 20) (§6.6); Theorem 1 (p. 6)
    and §6 (pp. 17–22) (§6.7);
  - Lemma 8.1 (p. 34) and Lemma 8.2 (p. 36) (§7.1); Theorem 2 (p. 6) and §8.3 (p. 36) (§7.2); Lemmas
    9.1 and 9.2 (pp. 37–38), §9.2 with Lemma 9.3 (pp. 39–41), and §9.3 (p. 41) (§7.3); Theorems 3
    and 4 (p. 6) (§7.4);
  - (3.7)–(3.9) (pp. 8–9), (4.5) (p. 10), (4.16) (p. 12), Lemma 4.6 (p. 15) and (6.14)–(6.15)
    (p. 20) (§9.4); Lemmas 5.1 and 5.2 (pp. 15–16) (§9.5).
- J. Colliander, M. Keel, G. Staffilani, H. Takaoka, T. Tao, *Multilinear estimates for periodic KdV
  equations, and applications*, J. Funct. Anal. 211 (2004), 173–218, numbering and pages of
  arXiv:math/0110049v3: (1.2)–(1.3) (p. 3) and Lemma 3.1 (pp. 8–9) (§1.6); (11.1) (pp. 26–27)
  (§2.2); (9.2) (pp. 22–24) (§3.2); Theorem 1 and Proposition 1 (p. 3) with the proofs on pp. 10–12,
  15 and 21–24 (§3.4); Theorem 2 (p. 4), §10 (pp. 24–25) and Remark 10.1 (p. 25) (§4.4); Corollary 1
  (p. 28) (§7.1).
- M. B. Erdoğan, N. Tzirakis, *Dispersive Partial Differential Equations: Wellposedness and
  Applications*, London Mathematical Society Student Texts 86, Cambridge University Press, 2016:
  Lemma 3.9 (pp. 65–66) (§1.3); Lemma 3.11 (pp. 66–67) (§1.4); Lemmas 3.10 and 3.12 (pp. 66–68)
  (§1.5); pp. 71–73 (§1.6); p. 65 (§1.7); Theorem 3.18 (pp. 74–76) (§2.2); Theorem 3.19 (p. 76)
  (§3.2); Proposition 3.26 (pp. 91–92) (§3.5); pp. 70–79 (§4.4); Theorems 3.27 and 3.28 (pp. 92–93)
  (§4.5); Theorem 3.28 (p. 92) (§5.2); §3.1 (pp. 50–60) with Remark 3.5 (p. 58) (§4.6); Theorem 3.32
  (pp. 97–98) (§8.2); §3.4 (pp. 82–90) and §4.1 (pp. 117–129) (Layer 10); p. 88 (§10.1); pp. 83–87
  with Proposition 3.23 (p. 87) and pp. 89–90 (§10.2); pp. 87–89 with (3.46) (p. 88) and Remark 3.24
  (p. 89) (§10.3); Theorem 2.9(ii) (pp. 24–25) and Corollary 3.17(ii) (p. 73) (§10.5); Theorem 4.3
  (p. 118), §§4.1.2–4.1.3 (pp. 119–129) with Lemma 4.5 (p. 123), Proposition 4.7 (p. 126) and
  (4.23)–(4.24) (p. 128), and Theorem 3.21 with Lemma 3.22 (p. 81) (§10.6); Definitions 5.13 and
  5.14 and Theorem 5.16 (pp. 164–165) (§11.1); §3.3.3 (pp. 80–82) with (3.31) and (3.33) (p. 80) and
  Theorem 3.21 with Lemma 3.22 (p. 81), §5.4 and (5.7) (p. 166) (§11.2); Theorem 5.18 and
  Corollary 5.19 (pp. 167–168) (§11.3); Theorem 5.17 (pp. 167–169) and pp. 166–167 (§11.4); §5.4.1
  with Lemma 5.20 (pp. 169–171) (§11.5).
- M. B. Erdoğan, N. Tzirakis, *Long time dynamics for forced and weakly damped KdV on the torus*,
  Commun. Pure Appl. Anal. 12 (2013), numbering and pages of arXiv:1108.3358v1: Theorem A (p. 5)
  (§11.1); Theorem 2.1 (p. 7) and (2) (pp. 2–3) (§11.2); Theorem 1.1 and Corollary 1.2 (p. 3)
  (§11.3); Theorem 1.6 (p. 6) and §5 (§11.4).
- J.-M. Ghidaglia, *Weakly damped forced Korteweg–de Vries equations behave as a finite dimensional
  dynamical system in the long time*, J. Differential Equations 74 (1988), 369–390, as described by
  Erdoğan and Tzirakis, pp. 166–167 (§11.4).
- J. Ginibre, *Le problème de Cauchy pour des EDP semi-linéaires périodiques en variables d'espace
  (d'après Bourgain)*, Séminaire Bourbaki 1994/95, exposé 796, Astérisque 237 (1996), 163–187:
  (3.7)–(3.9) (p. 169) (§1.2); Lemma 3.3 (p. 172) (§1.3); Lemmas 3.1 and 3.2 (pp. 170–171) (§1.5);
  (4.18) (p. 177) (§2.2); p. 182 (§3.1); (5.1) (p. 178) (§3.5); Theorem 5.1 (p. 178) (§4.5).
- O. Goubet, *Asymptotic smoothing effect for weakly damped forced Korteweg–de Vries equations*,
  Discrete Contin. Dyn. Syst. 6 (2000), 625–644, as described by Erdoğan and Tzirakis, pp. 166–167
  (§11.4).
- Z. Guo, *Global well-posedness of Korteweg–de Vries equation in H^{−3/4}(ℝ)*, J. Math. Pures Appl.
  91 (2009), 583–597, numbering and pages of arXiv:0810.3445v2: (4.3) (p. 12) and §4 (pp. 11–16)
  (Layer 9); (2.2)–(2.8) (pp. 4–5), Lemma 3.1 (p. 5), Lemma 3.2 (pp. 5–6), Proposition 3.3 (p. 6)
  and Proposition 4.1 (p. 12) (§9.1); Propositions 3.4–3.9 (pp. 7–11), (3.25) (p. 9), Lemma 3.2
  (pp. 5–6) and Proposition 4.2 (pp. 12–13) (§9.2); Theorem 1.1 (p. 2) and pp. 11–13 with (4.1)
  (p. 11) (§9.3); (4.19)–(4.21) and Proposition 4.4 (p. 14) (§9.4); Proposition 4.3 (p. 14) and
  Propositions 4.5 and 4.6 (p. 15) (§9.5); Theorem 1.2 (p. 2) and pp. 13–16 with (4.27) (p. 16)
  (§9.6).
- T. Kappeler, P. Topalov, *Global wellposedness of KdV in H^{−1}(𝕋, ℝ)*, Duke Math. J. 135 (2006),
  327–360: Lemma A.1 (p. 354) (§8.2).
- T. Kato, *On the Cauchy problem for the (generalized) Korteweg–de Vries equation*, Studies in
  Applied Mathematics, Adv. Math. Suppl. Stud. 8, Academic Press, 1983, 93–128: Theorem 4.1
  (p. 100) and Theorems 8.1–8.3 (p. 109) with their proofs (pp. 109–111) (§4.6); Theorem 4.2
  (p. 101) (§5.1).
- C. E. Kenig, G. Ponce, L. Vega, *Well-posedness and scattering results for the generalized
  Korteweg–de Vries equation via the contraction principle*, Comm. Pure Appl. Math. 46 (1993),
  527–620: Theorem 3.7 (p. 556) (§2.3); Theorem 2.4 (pp. 538–539) (§3.3, §4.3).
- C. E. Kenig, G. Ponce, L. Vega, *A bilinear estimate with applications to the KdV equation*,
  J. Amer. Math. Soc. 9 (1996), 573–603: Definition 1.1 (p. 575) (§1.2); Theorem 1.1 (p. 576),
  Theorem 2.2 (p. 579) and Corollary 2.7 (p. 586) (§3.1); Theorem 1.2 (p. 576) and Lemmas 5.2 and
  5.3 (pp. 595–596) (§3.2); Theorem 1.3 (p. 576; proof pp. 591–592), Lemma 6.1 (pp. 598–599),
  Theorem 1.4 (p. 576; proof pp. 599–600), and Theorems 1.7 and 1.8 (p. 577; proofs pp. 592–593 and
  600–601) (§3.6); (3.36) (p. 590) (§4.2); Theorem 1.5 (p. 576; proof pp. 586–590) (§4.3).
- C. E. Kenig, G. Ponce, L. Vega, *On the ill-posedness of some canonical dispersive equations*,
  Duke Math. J. 106 (2001), 617–633, as described by Linares and Ponce, pp. 179–180 (§8.4).
- N. Kishimoto, *Well-posedness of the Cauchy problem for the Korteweg–de Vries equation at the
  critical regularity*, Differential Integral Equations 22 (2009), 447–464, as described in the
  survey below (Layer 9).
- N. Kishimoto, *Well-posedness of the Cauchy problem for the KdV equation at the critical
  regularity*, RIMS Kôkyûroku 1693 (2010), pages of the survey's own numbering: Theorem 1 (p. 5)
  (Layer 9, §9.3); Corollary 1 (p. 6) (Layer 9, §9.6); p. 15 (Layer 9).
- S. Kwon, T. Oh, *On unconditional well-posedness of modified KdV*, Int. Math. Res. Not. IMRN 2012,
  3509–3534, numbering and pages of arXiv:1007.0270v2: Remark 1.2 and (1.4) (pp. 2–3) (§10.1);
  Theorem 1.1 (p. 2), Remark 1.2 (pp. 2–3), Corollary 1.4 (p. 3), (1.7) and footnote 3 (p. 4),
  Lemmas 2.1–2.4 (pp. 6–9), §3 (pp. 9–11) and §4 (pp. 11–17) (§10.4).
- Y. Li, Y. Wu, *Global attractor for weakly damped forced KdV equation in low regularity on 𝕋*,
  arXiv:0910.4652v1, 2009: p. 2 (§11.4).
- F. Linares, G. Ponce, *Introduction to Nonlinear Dispersive Equations*, 2nd ed., Universitext,
  Springer, 2015: (7.83)–(7.89) (pp. 172–174) (§1.4); Corollary 7.4 (p. 177) (§3.1); Corollary 5.6
  (pp. 109–110) (§4.1); Theorem 7.8 (p. 177), p. 153 and Theorem 7.1 (pp. 158–161) (§4.3);
  Theorem 5.2 (p. 96) (§4.5); (5.2)–(5.3) (p. 93) (§5.1); Theorems 8.1 and 8.2 (p. 192) (§5.2);
  Theorem 8.5 (p. 197) (§6.7); Theorem 5.12 (p. 116) (§8.3); pp. 179–180 (§8.4).
- R. M. Miura, *Korteweg–de Vries equation and generalizations. I. A remarkable explicit nonlinear
  transformation*, J. Math. Phys. 9 (1968), 1202–1204: (4)–(5) (pp. 1202–1203) (§5.3).
- R. M. Miura, C. S. Gardner, M. D. Kruskal, *Korteweg–de Vries equation and generalizations. II.
  Existence of conservation laws and constants of motion*, J. Math. Phys. 9 (1968), 1204–1209:
  (5a), (6a) and (7a) (p. 1205), (16a) and (17a) (p. 1206) (§5.1).
- K. Nakanishi, H. Takaoka, Y. Tsutsumi, *Counterexamples to bilinear estimates related with the KdV
  equation and the nonlinear Schrödinger equation*, Methods Appl. Anal. 8 (2001), 569–578:
  Theorem 1 (i) (p. 571) (§3.6).
- T. Tao, *Multilinear weighted convolution of L² functions, and applications to nonlinear
  dispersive equations*, Amer. J. Math. 123 (2001), 839–908, numbering and pages of
  arXiv:math/0005001v6: Lemma 4.1 (p. 22) and Proposition 6.1 (pp. 25–28) (§2.1); Proposition 6.1
  (pp. 25–28) (§9.2); Proposition 6.2 (pp. 28–30) (§2.3); Corollary 6.5 (p. 32) (§3.2);
  Corollary 6.3 (p. 30) (§3.3).
- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, American Mathematical Society, 2006:
  - p. 216 (Conventions); Definition 2.7, Lemma 2.8 and the remarks after them (pp. 99–100) (§1.2);
    Lemma 2.9 (pp. 100–101) and Corollary 2.10 (p. 101) (§1.3); Lemma 2.11 (pp. 101–102) (§1.4);
    Proposition 2.12 (pp. 103–104) (§1.5); Proposition 2.13 (p. 104) (§2.2);
  - (4.19) (p. 209) (§3.1); p. 211 (§3.2); (4.20) (p. 209) (§3.4); Proposition 1.38 (p. 45) and
    Exercise 1.51 (p. 48) (§4.1);
  - (4.6) (p. 199) (§5.1); Proposition 3.23 (p. 145) (§5.2); (4.9) (p. 200) (§5.3); p. 215 (§6.6);
    Proposition 3.35 (p. 175) and p. 184 (§8.3).
- R. Temam, *Infinite-Dimensional Dynamical Systems in Mechanics and Physics*, Applied Mathematical
  Sciences 68, Springer, 1997, as cited by Erdoğan and Tzirakis, p. 165 (§11.1).
- K. Tsugawa, *Existence of the global attractor for weakly damped forced KdV equation on Sobolev
  spaces of negative index*, Commun. Pure Appl. Anal. 3 (2004), 301–318, as described by Erdoğan and
  Tzirakis, pp. 166–167, and by Li and Wu, p. 2 (§11.4).
- N. Tzvetkov, *Remark on the local ill-posedness for KdV equation*, C. R. Acad. Sci. Paris Sér. I
  Math. 329 (1999), 1043–1047: Theorem 2 (p. 1044) (§8.6).
