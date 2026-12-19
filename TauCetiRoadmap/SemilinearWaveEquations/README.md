# Roadmap: semilinear wave and Klein–Gordon equations

**Summary.** Build the Cauchy theory of `∂_t²u − Δu + m²u + μ|u|^{p−1}u = 0` on a Euclidean space
`E` of dimension `d`, with `m ≥ 0` (the wave equation for `m = 0`, Klein–Gordon for `m > 0`),
`p > 1` and `μ = 1` (defocusing) or `μ = −1` (focusing). It covers energy solutions, finite speed of
propagation, well-posedness, the Morawetz estimate, decay at and above the conformal power, the
energy-critical theory, the small-data theory of classical solutions, the Strauss problem in every
dimension, and the one-dimensional equation.

The headline theorems are these.

- **Energy-space theory.** For `d ≥ 2` and `p < p* = (d + 2)/(d − 2)` (`p* = ∞` for `d = 2`), every
  `(f, g) ∈ H¹ × L²` has a unique maximal solution, which conserves the energy and blows up in
  `H¹ × L²` if it stops. It is global when `μ = 1`. At `p = p*` the existence time depends on the
  data themselves and the blow-up criterion is the space-time norm `‖u‖_{L^{2(d+1)/(d−2)}}`; for
  `m = 0`, small data give global solutions that scatter.
- **The defocusing energy-critical equation.** For `d ≥ 3` and `μ = 1`, every `(f, g) ∈ H¹ × L²`
  has a unique global solution, and the potential energy cannot concentrate in a backward light
  cone. Smooth data give smooth global solutions in `d = 3` for every `m ≥ 0` and in `d = 4` for
  `m = 0`, and for `m = 0` the solutions scatter in `d = 3`.
- **The Morawetz estimate, decay and scattering.** For `μ = 1`, `d ≥ 3` and `1 < p ≤ p*`,
  `∫∫|u|^{p+1}/|x| dx dt ≤ (4(p + 1)/((d − 1)(p − 1)))E`. For `m = 0` and
  `(d + 3)/(d − 1) ≤ p < p*` the conformal charge gives the decay
  `‖u(t)‖_l ≤ Ct^{−(d−1)(1/2−1/l)}`, `2 ≤ l ≤ 2*`, with `C` depending on the data, for data in a
  weighted space. Energy-space scattering holds for Ginibre and Velo's two-power interactions (wave
  operators for `d ≥ 3`, asymptotic completeness for `d ≥ 4`) and, for data in Morawetz and
  Strauss's space, for the cubic Klein–Gordon equation in `d = 3`.
- **Small data.** Klainerman's vector fields give global smooth solutions of `Pu = F(∂u)`, with `F`
  quadratic, for small smooth data in `d ≥ 4`; in `d = 3` they do the same for systems whose
  quadratic part satisfies the null condition. For `Pu = |u|^p` in `d = 3`, small data are global
  when `p > 1 + √2`, while every nonzero compactly supported datum blows up when `p < 1 + √2`
  (John). Kato's blow-up, for data with `∫ g > 0`, extends to every `d` up to `(d + 1)/(d − 1)`.
  Free Klein–Gordon waves decay like `|t|^{−d/2}`, and quadratic Klein–Gordon equations have
  global small solutions in `d = 3` (Klainerman, Shatah).
- **The Strauss exponent in every dimension.** For `Pu = |u|^p` in `d ≥ 2`, nonnegative data with
  compact support, not both zero, have no global energy solution when `1 < p < p₀(d)`, nor at
  `p = p₀(d)` when `d ≥ 4`; for `d = 2, 3` smooth compactly supported data with `∫ g > 0` have no
  global `C²` solution at `p = p₀(d)`. Above `p₀(d)` small data give global solutions: classical
  ones in `d = 2` (Glassey) and weak ones in every `d ≥ 3` up to the conformal power
  (Georgiev–Lindblad–Sogge). In `d = 1` the defocusing equation has unique global solutions in
  `H¹ × L²` for every `p > 1`, and `Pu = |u|^q` blows up for every `q > 1` when `∫ g > 0` (Kato).

The roadmap rests on **PDE** for the wave propagators, their Strichartz estimates, the Sobolev
spaces and the maximal function. It takes the finite propagation speed of linear systems from
**SymmetricHyperbolicSystems**, the Gagliardo–Nirenberg inequality from **IncompressibleFluids**,
the composition estimate from **CompressibleEulerEquations**, and the fractional chain rule and
the trace lemma for the sphere from **DispersiveHarmonicAnalysis**.

Layer 1 sets up solutions, classical finite speed of propagation, the symmetries and scattering.
Layer 2 builds the local theory, with Lindblad and Sogge's thresholds and classical solutions, and
Layer 3 energy conservation and global existence. Layer 4 is the Morawetz estimate and Layer 5 the
defocusing energy-critical equation. Layers 6–8 treat classical solutions with small data: vector
fields and the null condition, blow-up in three dimensions, and the Klein–Gordon equation. Layer 9
extends the Morawetz estimate to every dimension and treats decay at and above the conformal power
and scattering in the energy space. Layer 10 proves blow-up below and at the Strauss exponent in
every dimension and treats the one-dimensional equation, and Layer 11 proves small-data global
existence above the Strauss exponent.

## Conventions

- **Space and functions.** `E` is a finite-dimensional real inner product space of dimension
  `d ≥ 1` with Mathlib's Lebesgue measure `volume`; points of space-time `ℝ × E` are `(t, x)`.
  Energy solutions (§1.1, §9.3, §10.1) are complex valued, `L^r` is `Lᵖ(E, ℂ)`, and real solutions
  are those with real data. Classical solutions (§2.4), used in Layers 6–8, §9.4 and Layers 10–11,
  are real `C²` or smooth functions on `ℝ × E`, and weak solutions (§11.3) are real.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, unitary on `L²`; `f̂ = 𝓕f`.
  `D = (−Δ)^{1/2}` is the multiplier `2π|ξ|`, so `‖∇f‖₂² = ‖Df‖₂² = ∫ (2π|ξ|)²|f̂(ξ)|² dξ`.
- **Sobolev spaces.** The square of the `H¹` norm is `‖f‖₂² + ‖∇f‖₂²` (PDE §1.3 relates it to
  Mathlib's `TemperedDistribution.MemSobolev 1 2`); `Ḣ^s` carries `∫ (2π|ξ|)^{2s}|f̂(ξ)|² dξ`. The
  energy space is `H¹ × L²`.
- **The operator.** `P = ∂_t² − Δ`. Klainerman, Sogge, Hörmander, John, Ginibre–Velo,
  Ginibre–Soffer–Velo, Kapitanski, Glassey and Georgiev–Lindblad–Sogge write `□ = P`, and Kato
  writes `u_tt + Au` with `A = −Δ`; Tao, Shatah–Struwe's book, Christodoulou and Tataru write
  `□ = −∂_t² + Δ = −P`.
- **The equation.** `(NLW)` is `Pu + m²u + μ|u|^{p−1}u = 0` with `m ≥ 0`, `p > 1` and `μ ∈ ℝ`; the
  results are stated for `μ = 1` (defocusing) and `μ = −1` (focusing). Tao writes `□u = μ|u|^{p−1}u`
  with `□ = −P`, so Tao's `μ` is ours; two sentences, on pp. 109 and 113, state the opposite
  convention, against the rest of the book. Ginibre–Velo put the mass into the
  nonlinearity, `f(φ) = m²φ + μ|φ|^{p−1}φ`. Kapitanski writes `□u + u + f̃(u) = 0`, and Sogge's
  Chapter V writes `□u = −φ(u)` with `φ(u) = |u|^{κ−1}u` in the defocusing model.
- **Energy.** `E(f, g) = ½‖g‖₂² + ½‖∇f‖₂² + ½m²‖f‖₂² + (μ/(p + 1))∫|f|^{p+1}` for position `f` and
  velocity `g` (`energy`). Ginibre–Velo's and Ginibre–Soffer–Velo's energies are twice this one.
- **Exponents.** For `d ≥ 3`, `p* = (d + 2)/(d − 2)` (`criticalPower`) and
  `2* = p* + 1 = 2d/(d − 2)`; for `d ≤ 2`, `p* = ∞`. The critical regularity of the power `p` is
  `s_c = d/2 − 2/(p − 1)`: `p = p*` is the energy-critical power (`s_c = 1`) and
  `p_conf = 1 + 4/(d − 1) = (d + 3)/(d − 1)` the conformal power (`s_c = 1/2`). Tao's Lorentz
  regularity is `s_l = (d + 1)/4 − 1/(p − 1)`. For `d ≥ 2` the Strauss exponent
  `p₀(d) = (d + 1 + √(d² + 10d − 7))/(2(d − 1))` (`straussExponent`) is the positive root of
  `γ_d(p) = (d − 1)p² − (d + 1)p − 2`, with `p₀(2) = (3 + √17)/2`, `p₀(3) = 1 + √2` and `p₀(4) = 2`.
- **Strichartz estimates.** `(q, r)` is wave-admissible when `q, r ≥ 2`,
  `1/q + (d − 1)/(2r) ≤ (d − 1)/4` and `(q, r, d) ≠ (2, ∞, 3)`, at the regularity
  `s(q, r) = d/2 − d/r − 1/q` (PDE §8.3). The space-time norm of the energy class is
  `‖u‖_{L^{2(d+1)/(d−2)}(I × E)}`, at `s = 1`, with the exponent `2(d + 1)/(d − 2)`
  (`strichartzExponent`).
- **Propagators.** `cos(tD)` and `D⁻¹sin(tD)`, the multipliers `cos(2πt|ξ|)` and
  `sin(2πt|ξ|)/(2π|ξ|)`. For `Pu = F` with data `(f, g)`, Duhamel's formula is
  `u(t) = cos(tD)f + D⁻¹sin(tD)g + ∫_0^t D⁻¹sin((t − s)D)F(s) ds`.
- **Time.** Solutions are constructed forward in time on `[0, T)`; `(NLW)` is invariant under
  `t ↦ −t`, which gives the backward statements.
- **Constants.** `A ≲ B` means `A ≤ CB` with `C` depending only on `d`, `p`, `m`, `μ` and the
  exponents named.

## Layer 1: solutions, energy and finite speed of propagation

### 1.1 Energy-class solutions

The nonlinearity is `μ|z|^{p−1}z` (`powerNonlinearity`). For `f ∈ L²` define
`‖∇f‖₂² = ∫ (2π|ξ|)²|f̂(ξ)|² dξ ∈ [0, ∞]` (`gradientNormSq`), finite exactly
on `H¹`, the potential term `∫|f|^{p+1}` (`potentialEnergy`) and the energy `E` of the Conventions.
A **solution** of `(NLW)` on `[0, T)` (`IsNLWSolution`) is a pair `(u, v)` of curves in `L²` such
that:
- `u` is differentiable in `L²` with derivative `v`, `v` is continuous into `L²`, and `u` is
  continuous into `H¹` (finite `‖∇u(t)‖₂`, continuous in `t`, which with continuity into `L²` is
  continuity into `H¹`);
- for `d ≥ 3`, `u ∈ L^{2(d+1)/(d−2)}([0, T′) × E)` for every `T′ < T`;
- for every Schwartz `φ` and `t ∈ [0, T)`,
  `⟨φ, v(t)⟩ = ⟨φ, v(0)⟩ + ∫_0^t (⟨Δφ, u(s)⟩ − m²⟨φ, u(s)⟩ − μ∫ φ̄|u(s)|^{p−1}u(s) dx) ds`.

Prove, for `d ≥ 2` and `1 < p ≤ p*` (any `p > 1` when `d = 2`), that a pair `(u, v)` with the first
two properties is a solution exactly when `u` satisfies Duhamel's formula with forcing
`F = −m²u − μ|u|^{p−1}u`. The integral there is a Bochner integral in `H^{−k}` for large `k`. Below
the critical power, the space-time clause is automatic for curves continuous into `H¹` that satisfy
the equation.

Prove the equivalence first for continuous `L²`-valued forcing, from Duhamel's formula and the
energy uniqueness of PDE §8.3, and extend it to `F` by approximation, using the bound
`|F(u)| ≲ |u| + |u|^p` and Sobolev's embedding. See Ginibre–Velo, *Ann. Inst. H. Poincaré Anal. Non
Linéaire* 6 (1989), Corollary 2.1, p. 21: Duhamel's formula is equivalent to the equation in
distributions in their space-time classes. See also Ginibre–Velo, *Math. Z.* 189 (1985), Lemma 2.1
(3), (2.5), p. 489: solutions in `L^∞(I; H¹ ∩ L^{p+1})` with velocity in `L^∞(I; L²)` satisfy
Duhamel's formula in `H^{−k}`. Kapitanski, *Math. Res. Lett.* 1 (1994), Theorem 1, p. 212, has the
uniqueness class `C(H¹) ∩ C¹(L²) ∩ L^{2(d+1)/(d−2)}_{t,x}` used here. Tao, *Nonlinear Dispersive
Equations*, §3.2, pp. 124–126, defines strong `H¹ × L²` solutions and well-posedness (Definition
3.4, Remark 3.5). Tao's Duhamel formula (3.23), p. 124, prints `sin((t − t₀)√−Δ)` inside the
integral for `sin((t − t′)√−Δ)`; the correct kernel is in Exercise 2.22, (2.14), p. 67. For the
automatic space-time integrability below `p*` see Ginibre–Soffer–Velo, *J. Funct. Anal.* 110 (1992),
p. 110.

**Checks.**

- The factor `2π` in `‖∇f‖₂²`: `f = e^{−π|x|²}` has `f̂ = f` and `∇f = −2πxf`, so
  `∫ 4π²|ξ|²e^{−2π|ξ|²} dξ = ∫ 4π²|x|²e^{−2π|x|²} dx = ‖∇f‖₂²`; without the `2π` the two sides
  differ by `4π²`.
- `d = 3`: `2(d + 1)/(d − 2) = 8`, and `(8, 8)` has `s = 3/2 − 3/8 − 1/8 = 1` and
  `1/8 + 2/16 = 1/4 ≤ 1/2`, so free waves with energy data lie in `L⁸_{t,x}`.

Prove the API of the definitions:
- `‖∇f‖₂² < ∞` exactly when `f ∈ H¹`, and then `‖∇f‖₂² = Σ_j ‖∂_j f‖₂²`;
- for `p ≤ p*`, the potential term and the energy are finite and continuous on `H¹ × L²` (§3.1);
- for `p ≤ p*`, solutions restrict to subintervals, translate in time, and glue on overlapping
  intervals.

*Needs:* PDE §1.3–§1.4, §8.3; IncompressibleFluids §3.1, applied to real and imaginary parts.

### 1.2 Local energy and finite speed of propagation

For a classical solution and a point `(t₀, x₀)` with `t₀ > 0`, let `D(t) = {|x − x₀| < t₀ − t}` and
let `M_s^t` be the mantle of the truncated backward cone between the times `s < t`. Prove:
- the **local energy identity** `E(u; D(t)) + Flux(u; M_s^t) = E(u; D(s))`, where `E(u; D)` is the
  energy integral over `D` and the flux is the integral over `M_s^t` of
  `½|∇u − ((x − x₀)/|x − x₀|)∂_t u|² + ½m²|u|² + (μ/(p + 1))|u|^{p+1}`, up to the factor
  `1/√2` of the surface measure, so that the flux is nonnegative when `μ ≥ 0`;
- **finite speed of propagation**: if two `C²` solutions, of either sign of `μ`, have data agreeing
  on the ball `|x − x₀| ≤ R`, they agree on `{|x − x₀| ≤ R − t}`.

§3.2 extends finite speed of propagation to the solutions of §1.1.

See Tao, Proposition 3.3, p. 123, proved on pp. 123–124, for `C²` solutions of either sign, with the
linear stress-energy tensor and flux identity (2.45)–(2.50), pp. 89–90; Shatah–Struwe, *Geometric
Wave Equations*, (2.8), p. 14, for the identity on truncated cones; Sogge, Chapter I, Theorem 2.2
and Corollary 2.3, p. 16, after John, for the domain of dependence of classical solutions; and
Sogge, Chapter V, (3.4)–(3.5), pp. 174–175, and Struwe, *Ann. Sc. Norm. Super. Pisa* (4) 15 (1988),
Lemma 2.1, p. 498, for `p = 5`, `d = 3`. Tao, Exercise 3.41, p. 153, notes that finite speed
survives the loss of positivity of the flux in the focusing case. The mass term changes neither
argument.

Route (Tao): the difference `w = u′ − u` solves `Pw + m²w = G` with `|G| ≲ |w|` on the compact cone.
Integrate the energy density of `w` against smooth cut-offs of the truncated cone and integrate by
parts in `x`, as SymmetricHyperbolicSystems §2.2 does; the flux term has a sign because
`|T₀ⱼnⱼ| ≤ T₀₀`, and the cut-offs converge to the cone. Bound `‖w(t)‖_{L²(D(t))}` by integrating
`∂_t w` in time, and apply Grönwall's inequality. SymmetricHyperbolicSystems §2.2 is the same
argument for first-order linear systems, of which `(w, ∂_t w, ∇w)` is one with forcing `G`.

**Checks.**

- The flux density is nonnegative for `μ ≥ 0`. On the mantle `|x − x₀| = t₀ − t`, with unit
  normal `(1, (x − x₀)/|x − x₀|)/√2`, the energy current gives
  `(½|∂_t u|² + ½|∇u|² − Re(∂_t ū ∂_r u) + ½m²|u|² + μ|u|^{p+1}/(p + 1))/√2`, and the first three
  terms make `½|∇u − ((x − x₀)/|x − x₀|)∂_t u|²`.
- Sharpness of the speed: in `d = 1` the linear solution `u(t, x) = φ(x − t)` with `φ` supported in
  `(−2, −1)` reaches `x = 0` at time `t = 1`, as the cone `|x| ≤ R − t` predicts for data vanishing
  on `|x| < 1`.

*Needs:* SymmetricHyperbolicSystems §2.2; Mathlib's integration by parts on `E` and Grönwall's
inequality (`norm_le_gronwallBound_of_norm_deriv_right_le`).

### 1.3 Symmetries and scattering

Prove:
- **Scaling** (`m = 0`): `u_λ(t, x) = λ^{2/(p−1)}u(λt, λx)` maps solutions to solutions and acts on
  the data by `‖∇f_λ‖₂ = λ^{1−s_c}‖∇f‖₂`. So `Ḣ^{s_c} × Ḣ^{s_c−1}` is invariant and the energy is
  invariant exactly at `p = p*`.
- **Lorentz invariance**: let `|v| < 1` and `m ≥ 0`, and let `u` be `C²` on an open set
  `Ω ⊆ ℝ × E` and solve `(NLW)` there. Its boost, `u` composed with the Lorentz transformation of
  velocity `v`, is `C²` on the preimage of `Ω` and solves `(NLW)` there. Solving the equation for
  `t ≥ 0` alone, as the classical solutions of §2.4 do, is not enough (Checks): the boost uses `u`
  at negative times.
- **Scattering**: for `(f, g) ∈ Ḣ¹ × L²` define the two profiles `e^{±2πit|ξ|}(2π|ξ|f̂(ξ) ± iĝ(ξ))`
  (`waveProfile`). They are independent of `t` for a free wave, their squared `L²` norms add up to
  `2(‖∇f‖₂² + ‖g‖₂²)`, and a solution **scatters** in `Ḣ¹ × L²` as `t → ∞` when both profiles of
  `(u(t), v(t))` converge in `L²`.

See Tao, (3.12)–(3.14), pp. 114–115, with `s_c` and Principle 3.1, pp. 118–119, the energy-critical
case, p. 119, and `s_l`, p. 120; Tao, Exercise 2.6, p. 59, for the Lorentz invariance of the linear
wave and Klein–Gordon equations; and Shatah–Struwe, *Geometric Wave Equations*, §5.2–§5.3, pp.
58–59. Tao's scaling `λ^{−2/(p−1)}u(t/λ, x/λ)` is ours with `λ ↦ 1/λ`. Tao states the Lorentz
invariance (3.13) only for global solutions, since its effect on the data requires solving the
equation.

**Checks.**

- Scaling exponents: `‖∇u_λ(0)‖₂² = λ^{4/(p−1)+2−d}‖∇u(0)‖₂² = λ^{2(1−s_c)}‖∇u(0)‖₂²`, and
  `4/(p − 1) + 2 − d = 0` exactly when `p = (d + 2)/(d − 2)`.
- A free wave has `û(t) = cos(2πt|ξ|)f̂ + sin(2πt|ξ|)/(2π|ξ|) ĝ` and
  `v̂(t) = −2π|ξ| sin(2πt|ξ|)f̂ + cos(2πt|ξ|)ĝ`, so
  `2π|ξ|û(t) + iv̂(t) = e^{−2πit|ξ|}(2π|ξ|f̂ + iĝ)` and its profile is constant; the other sign is
  the same computation.
- The boost of `u = tx₁` (a solution of `Pu = 0`) with velocity `v` along `x₁` is
  `(t − vx₁)(x₁ − vt)/(1 − v²)`, again a solution, while the Galilean shift `t(x₁ − vt)` has
  `P = −2v`.
- The equation is needed at negative times. For `μ = 1` the function `u(t, x) = min(t, 0)⁴` is `C²`
  and solves `(NLW)` for `t ≥ 0`. Its boost `u_v` along `x₁` with `v ≠ 0` equals `s⁴` wherever
  `s = (t − vx₁)/√(1 − v²)` is negative. There
  `Pu_v + m²u_v + |u_v|^{p−1}u_v = 12s² + m²s⁴ + |s|^{4p} > 0`, also at the points with `t ≥ 0` and
  `vx₁ > t`.

*Needs:* §1.1; Mathlib's Fourier transform on `L²` (`MeasureTheory.Lp.fourierTransformₗᵢ`).

### Examples

The acceptance examples of this layer are the free waves and their constant profiles, the
three-dimensional space-time exponent `8`, the sign of the flux, and the scaling of the energy
data.

### Dependencies

PDE §1.3–§1.4 and §8.3; Tau Ceti's wave equation (contracts below); SymmetricHyperbolicSystems
§2.2; IncompressibleFluids §3.1. Layers 2–11 consume §1.1–§1.3 as their *Needs* lines state.

## Layer 2: local well-posedness

Throughout this layer `d ≥ 2`, `m ≥ 0` and `μ ∈ ℝ`.

### 2.1 Subcritical powers

Prove, for `1 < p < p*`, that every `(f, g) ∈ H¹ × L²` has a maximal solution `(u, v)` of §1.1 on
`[0, T_max)` (`exists_maximal_isNLWSolution_of_lt_criticalPower`), with these properties:
- `T_max` is bounded below in terms of `‖f‖_{H¹} + ‖g‖₂`;
- every solution with the same data agrees with `u` on its interval, which is unconditional: two
  solutions bounded in `H¹` with the same data coincide;
- the solution depends continuously on the data in `C([0, T]; H¹ × L²)` for every `T < T_max`;
- if `T_max < ∞`, then `‖u(t)‖_{H¹} + ‖v(t)‖₂ → ∞` as `t → T_max`.

See Ginibre–Velo 1989, Proposition 2.3, p. 27, with the contraction step Proposition 2.2, p. 24, for
existence on an interval depending only on the energy-space norm and uniqueness in their space-time
classes; and Ginibre–Velo 1985, Proposition 3.1, p. 496, for uniqueness among solutions in
`L^∞(I; H¹)`. Both are for `d ≥ 2`, with the mass inside the nonlinearity. See also Tao, Exercise
3.22, p. 142, for `d = 3` and `2 ≤ p < 5`, with the blow-up criterion on p. 150; and Shatah–Struwe,
*Geometric Wave Equations*, Theorem 6.3, p. 68, with Remark 6.1 (ii), p. 69, for uniqueness of
energy-class solutions. Kapitanski's Theorem 1 (1), p. 212, quoted from earlier papers, is a
forward-global theorem for nonnegative potentials, `d ≥ 3`; it belongs to §3.3. Tao's Exercise 3.22
asks for well-posedness in the sense of Definition 3.4, p. 125, which includes continuous
dependence; here it follows from the contraction. Tao's Exercise 3.22 refers to Exercise 5.1 for
`p = 5`, where Exercise 5.2 is meant.

Route: contraction for Duhamel's formula in `C([0, T]; H¹) ∩ L^q(0, T; L^{2p})`. Here `(q, 2p)` is
the wave-admissible pair with `s(q, 2p) = 1`, so `1/q = ((d − 2)p − d)/(2p)` when `p > d/(d − 2)`,
and `q = ∞` with Sobolev's embedding `H¹ ⊆ L^{2p}` otherwise. The forced Strichartz estimate of PDE
§8.3 bounds the free part. This pair is admissible when `d ≤ 6`. For `d ≥ 7` and
`d/(d − 3) < p < p*` the contraction runs in Ginibre–Velo 1989's Besov-valued spaces (Proposition
2.2, p. 24), with the fractional chain rule. The forcing `|u|^{p−1}u` lies in `L¹(0, T; L²)` with
norm at most `T^{1−p/q}‖u‖^p_{L^qL^{2p}}`, and the positive power of `T` makes the existence time
depend only on the norm. The blow-up alternative follows, and uniqueness in `L^∞H¹` follows from a
Strichartz estimate for the difference on short intervals (Ginibre–Velo 1985, (3.42), p. 496, and
Lemma 3.3, p. 493).

**Checks.**

- `d = 3`, `p = 3`: `p ≤ d/(d − 2) = 3`, so `q = ∞` and `H¹ ⊆ L⁶` suffices. This is Jörgens's
  method, which Tao says works only up to `p ≤ 3`.
- `d = 3`, `p = 4`: `1/q = (4 − 3)/8 = 1/8`, and `(8, 8)` is the pair of §1.1. Hölder gives
  `T^{1−4/8} = T^{1/2}`.
- Admissibility of `(q, 2p)` needs `q ≥ 2` and `1/q + (d − 1)/(4p) ≤ (d − 1)/4`. The second is
  `(d − 3)p ≤ d + 1`, true for `p < p*`; the first is `(d − 3)p ≤ d`, true for every `p < p*` only
  when `d ≤ 6`. In `d = 7`, `p = 1.79 < 9/5` gives `1/q ≈ 0.545 > 1/2`.

*Needs:* §1.1; PDE §7.2, §8.3; IncompressibleFluids §3.1; DispersiveHarmonicAnalysis §1.2, §4.1 and
§4.3 for `d ≥ 7`.

### 2.2 The energy-critical power

Let `d ≥ 3` and `p = p*`. Prove that every `(f, g) ∈ H¹ × L²` has a maximal solution of §1.1 on
`[0, T_max)` (`exists_maximal_isNLWSolution_of_criticalPower`), with these properties:
- it is unique among the solutions of §1.1;
- it exists on every `[0, T]` on which the free wave with data `(f, g)` has norm in
  `L^{2(d+1)/(d−2)}` below a constant depending on `‖f‖_{H¹} + ‖g‖₂`, so `T_max` depends on the data
  themselves and not only on their norm;
- if `T_max < ∞`, then `‖u‖_{L^{2(d+1)/(d−2)}([0, T_max) × E)} = ∞`.

See Ginibre–Soffer–Velo, Proposition 2.1, pp. 104–105, for `m = 0` and `μ > 0`, with Remark 2.1,
p. 105: the existence time is not determined by the energy alone. See also Lindblad–Sogge,
*J. Funct. Anal.* 130 (1995), Theorem 2.1, p. 366, at `κ = p*`, `γ = 1`, for either sign: a unique
solution in `C(Ḣ¹ × L²) ∩ L^{2(d+1)/(d−2)}_{t,x}`. Ginibre–Velo 1989, §4, pp. 32–34, cover the mass
term. Kapitanski's Theorem 1 (2), p. 212, has the local strong continuity and the same space-time
norm. Shatah–Struwe 1994, §2–§3, pp. 304–305, prove existence and uniqueness by a covering of small
energy cones. Tao, Proposition 5.1, p. 234, is the three-dimensional Strichartz estimate, and
Exercise 5.2, pp. 244–245, the local theory in the critical sense, with the blow-up criterion on
p. 235. Lindblad and Sogge's condition `|F(u)| ≤ C|u|^{p*}` excludes the mass term, which
Ginibre–Velo 1989 and Kapitanski include.

Route: for `3 ≤ d ≤ 6`, contraction in `C([0, T]; Ḣ¹) ∩ L^{p*}(0, T; L^{2p*})`, where `(p*, 2p*)`
has `s = 1` and is admissible (in `d = 6` with `q = 2`), and
`‖|u|^{p*−1}u‖_{L¹L²} = ‖u‖^{p*}_{L^{p*}L^{2p*}}`; the norm `‖u‖_{L^{2(d+1)/(d−2)}}` then follows
from the Strichartz estimate. For `d ≥ 7`, contraction in `L^q(I; Ḃ^{1/2}_{q,2})`,
`q = 2(d + 1)/(d − 1)`, as in Shatah–Struwe 1994, §2–§3, with the fractional chain rule. The norm
`L^{2(d+1)/(d−2)}_{t,x}` alone does not close the contraction: the forcing then lies in
`L^{2(d+1)/(d+2)}_{t,x}`, which is not a dual admissible space. The smallness comes from the free
wave on a short interval, not from a power of `T`. If the space-time norm stayed finite up to
`T_max`, the solution would be continued past `T_max`.

**Checks.**

- `d = 3`: `p* = 5`, and the space-time norm is `L⁸_{t,x}` (§1.1). Tao's three-dimensional route
  uses `L⁴_tL¹²_x` instead, also at `s = 1` (`3/2 − 3/12 − 1/4 = 1`) and admissible
  (`1/4 + 2/24 = 1/3 ≤ 1/2`). By Hölder's inequality,
  `‖|u|⁴u‖_{L¹_tL²_x} ≤ ‖u‖⁴_{L⁴_tL¹²_x}‖u‖_{L^∞_tL⁶_x}`, since `1/3 + 1/6 = 1/2`.
- Scaling: at `p = p*` the space-time norm `‖u‖_{L^{2(d+1)/(d−2)}}` is invariant under the scaling
  of §1.3, which is why no power of `T` can be gained.

*Needs:* §1.1, §1.3; PDE §7.2, §8.3; DispersiveHarmonicAnalysis §1.2, §4.1 and §4.3 for `d ≥ 7`.

### 2.3 Lindblad–Sogge's thresholds below the energy

Let `m = 0` and let `F` be a `C¹` nonlinearity with `|F(u)| ≤ C|u|^p` and
`C⁻¹|F(u)| ≤ |uF′(u)| ≤ C|F(u)|`, of either sign. Put `κ₀ = (d + 1)²/((d − 1)² + 4)` for `d ≥ 3`,
`κ₀ = 3` for `d = 2`, and
`γ(p) = (d + 1)/4 − 1/(p − 1)` for `κ₀ < p ≤ (d + 3)/(d − 1)`,
`γ(p) = d/2 − 2/(p − 1)` for `p ≥ (d + 3)/(d − 1)`,
so that `γ(p) = max(s_c, s_l)`. Prove, for `p > κ₀` (and `p ≤ (d + 1)/(d − 3)` when `d ≥ 4`):
- data in `Ḣ^{γ(p)} × Ḣ^{γ(p)−1}` give a unique solution on some `[0, T*]` with
  `(u, ∂_t u) ∈ C([0, T*]; Ḣ^γ × Ḣ^{γ−1})` and `u ∈ L^s_t L^q_x` for the exponents of their (2.2);
  `T*` depends only on the size of the data when `p < (d + 3)/(d − 1)`;
- for `p ≥ (d + 3)/(d − 1)`, small data give global solutions that scatter in `Ḣ^γ × Ḣ^{γ−1}`;
- for `Pu = u_+^p` the threshold is sharp: below `γ(p)` there are smooth data, small in
  `Ḣ^γ × Ḣ^{γ−1}`, whose lifespans tend to `0`.

See Lindblad–Sogge, Theorem 2.1, p. 366, with the exponents (2.2) and the form (2.1′), p. 367;
Theorem 2.2, pp. 366–367, for small data; and Theorems 6.2–6.3, p. 407, for the sharpness, with the
heuristics (1.4)–(1.6), pp. 358–360. In (2.1) the formula is printed `γ < γ(κ) =`; their text and
Theorem 2.2 show that `γ = γ(κ)` is meant. For `d ≥ 4` and `(d + 3)/d ≤ p < κ₀`, Theorem 2.3, pp.
368–369, gives a different threshold (2.5); whether it is sharp is open there (p. 360). In `d = 3`
see Sogge, Chapter IV, Theorem 3.1, p. 142, with `γ(κ) = max(3/2 − 2/(κ − 1), 1 − 1/(κ − 1))` for
`κ > 2`, and the Strichartz input, Theorem 3.2, pp. 143–144. A unified statement of the generalized
Strichartz inequalities is Ginibre–Velo, *J. Funct. Anal.* 133 (1995), Proposition 3.1, pp. 58–59.
Tao, p. 130 and p. 141, states the heuristic `s ≥ max(s_c, s_l, 0)`.

Route (Lindblad–Sogge): contraction in mixed norms with the Strichartz estimates at regularity `γ`.
In the superconformal range the estimate carries a fractional derivative, and the nonlinear term is
controlled by the fractional chain rule, DispersiveHarmonicAnalysis §4.1 with
`G(z) = C²|z|^{p−1}`: the two conditions on `F` give `|F′(u)| ≤ C²|u|^{p−1}`, and
`|τv + (1 − τ)w|^{p−1} ≤ |v|^{p−1} + |w|^{p−1}`. Sharpness comes from scaling for `γ < s_c` and, for
`γ < s_l`, from Lorentz boosts of the ordinary-differential-equation blow-up solution, which
concentrate along a light ray.

**Checks.**

- The two branches of `γ` meet at the conformal power `p = (d + 3)/(d − 1)`, where
  `s_c = s_l = 1/2`.
- `d = 3`: `κ₀ = 16/8 = 2`, and `γ(p) = 1 − 1/(p − 1)` for `2 < p ≤ 3`, `3/2 − 2/(p − 1)` for
  `p ≥ 3`, Sogge's formula. At `p = 5`, `γ = 1`, the energy.
- `s_l = s_c/2 + 1/4`, so `s_l ≥ s_c` exactly when `s_c ≤ 1/2`, at or below the conformal power.

*Needs:* §1.1, §1.3; PDE §7.2, §8.3; DispersiveHarmonicAnalysis §1.1, §4.1, §4.3.

### 2.4 Classical solutions

A **classical solution** of `∂_t²u − Δu + m²u = F(u, ∂_t u, ∇u)` is a real function
`u ∈ C²(ℝ × E)` that satisfies the equation at every `(t, x)` with `t ≥ 0`
(`IsClassicalSolution`). The small-data statements of Layers 6–8 give global classical solutions
for the data `(εf, εg)` for every small `ε > 0` (`HasSmallDataSolutions`). Prove:
- **Kirchhoff's formula** in `d = 3`: for `f ∈ C³` and `g ∈ C²` the unique `C²` solution of
  `Pu = 0` is `u(t) = ∂_t(tM_t f) + tM_t g`, with `M_t` the mean over the sphere of radius `t`. The
  solution of `Pu = F` with `F ∈ C²` and zero data is `∫_0^t (t − s)M_{t−s}F(s) ds`. In particular
  the forward fundamental solution is the positive measure `δ(t − |x|)/(4π|x|)`, and `|F₁| ≤ F₂`
  gives `|w₁| ≤ w₂` for the solutions with zero data.
- **Local existence in `d = 3`**: for `k ≥ 2`, `F ∈ C^k` with `F(0) = 0` and data `f ∈ C_c^{k+1}`,
  `g ∈ C_c^k`, `Pu = F(u)` has a unique `C^k` solution on some `[0, T]`, and if the maximal time
  `T*` is finite then `u` is unbounded on `[0, T*) × E`.
- **Local existence in every dimension**: smooth compactly supported data give smooth local
  solutions of `Pu = F(u, ∂u)` with `F` smooth and `F(0) = 0`, which continue as long as finitely
  many derivatives stay bounded.
- **Classical and energy solutions**: a `C²` solution of `(NLW)` on `[0, T) × E` with compactly
  supported data gives the solution `t ↦ (u(t), ∂_t u(t))` of §1.1.
- **Persistence of regularity**: let `p ≤ p*` (any `p > 1` when `d = 2`), and let `u` be a solution
  of §1.1 with real data. If the data are smooth with compact support and the power is smooth, `u`
  is smooth on its interval. In `d = 3`, for `2 < p ≤ 5` and data `f ∈ C_c³`, `g ∈ C_c²`, `u` is
  `C²` on its interval.

See Sogge, Chapter I, (1.5), p. 4, for Kirchhoff's formula and the uniqueness of `C²` solutions,
(1.8)–(1.9), p. 7, for Duhamel's principle, and (1.10), p. 8, for the fundamental solution and the
comparison theorem; Sogge, Chapter I, Theorem 5.1, p. 33, for the local theory in `ℝ^{1+3}` (it
also has `k = 1`, where the solution is only `C¹`), and Theorems 4.1, p. 26, and 4.3, p. 31, for
quasilinear equations in every dimension; Shatah–Struwe, *Geometric Wave Equations*, Theorem 6.4,
p. 69 (after Jörgens), and Remark 6.1 (ii), p. 69, for persistence of regularity when `p ≤ p*` and
`d ≤ 9`; Sogge, Chapter V, Proposition 1.2, pp. 168–170, for `d = 3` and `C²` nonlinearities of
either sign with `p ≤ 5`: a `C²` solution continues while its norm in `L⁴_tL¹²_x` stays finite;
Shatah–Struwe, *Ann. of Math.* 138 (1993), pp. 511–512, for the differentiated equation at the
critical power; Tao, Exercise 3.21, p. 142, the algebraic `H^s`
theory for `s > d/2`; and Jörgens 1961, Satz 1, p. 297. Sogge's Theorem 5.1 states that
`sup_x |u(t, x)| → ∞` as `t → T*`, where its proof gives unboundedness; Shatah–Struwe's Theorem 6.4
states the supremum form, which is the one used here.

Route: in `d = 3`, successive approximations with Kirchhoff's formula and Arzelà–Ascoli (Sogge). In
general, Picard iteration in `H^s` for an integer `s > d/2 + 1`: energy estimates for the
derivatives `∂^α u`, `|α| ≤ s`, the product and composition estimates of CompressibleEulerEquations
§4.3, applied to `(u, ∂u)`, and Sobolev's embedding. The bridge to §1.1 is the weak formulation of
the pointwise equation, obtained by integrating by parts against Schwartz functions; §1.2 keeps the
support bounded on bounded time intervals.

Route for persistence: let `w` be the local solution with the same data. In `d = 3` it comes from
the second bullet, with `k = 2`, or with every `k` when the data and the power are smooth. In
`d = 2` and `d = 4`, the other dimensions with smooth powers `p ≤ p*`, it comes from the third. By
the fourth bullet `w` is a solution of §1.1, so it equals `u` while both exist (§2.1–§2.2). Suppose
that `w` stops first, at time `S`. The contractions of §2.1–§2.2 give `|u|^{p−1}u ∈ L¹(0, S; L²)`,
that is `u ∈ L^p(0, S; L^{2p})`. So on short intervals `I ⊆ [0, S)` the first factor on the right of

    ‖|w|^{p−1}∂_j w‖_{L¹(I; L²)} ≤ ‖w‖^{p−1}_{L^p(I; L^{2p})} ‖∂_j w‖_{L^p(I; L^{2p})}

is small. The linear estimate behind those contractions, applied to `∂_j w`, then bounds `∂_j w` in
the energy space on `[0, S)`. In `d = 4`, where `p = 3`, the second derivatives are bounded in the
same way: their equation has the new terms `w ∂_i w ∂_j w`, which are in `L¹L²` because `w` and its
first derivatives are in `L³L⁶`. So `w` is bounded on `[0, S) × E`, by `H² ⊆ L^∞` for `d ≤ 3` and
`H³ ⊆ L^∞` for `d = 4`. In `d = 3` this contradicts the second bullet. In `d = 2` and `d = 4` the
composition estimate and Grönwall's inequality bound every `H^s` norm, which contradicts the third.

**Checks.**

- The power `|u|^{p−1}u` is `C^k` at `0` only for `k < p` unless `p` is an odd integer, which caps
  the smoothness of solutions with a non-polynomial power. The odd integers `p ≥ 3` with `p ≤ p*`
  are all of them in `d = 2`, `3` and `5` in `d = 3`, and `3` in `d = 4`. There are none in `d ≥ 5`,
  where `p* ≤ 7/3`, so the condition `d ≤ 9` of Shatah and Struwe excludes no smooth power.
- Beyond `p*` the uniqueness that persistence rests on is missing. In `d = 3` with `p = 7`, §1.1
  gives `u ∈ L⁸_{t,x}`, but the argument of §3.2 needs `|u|⁶ ∈ L²_{t,x}` on cones, that is
  `u ∈ L¹²_{t,x}`.
- Kirchhoff's formula at `f = 0`, `g = 1`: `tM_t 1 = t`, so `u = t`, the solution of `Pu = 0` with
  data `(0, 1)`.

*Needs:* §1.1–§1.2, §2.1–§2.2; PDE §1.4, §8.3; IncompressibleFluids §3.1 (`H¹ ⊆ L^{2p}`);
CompressibleEulerEquations §4.3 (products, composition); Mathlib's Grönwall inequality.

### Examples

The acceptance examples of this layer are the exponents of the subcritical contraction in `d = 3`,
the meeting point of the Lindblad–Sogge branches at the conformal power, and the scaling invariance
of the critical space-time norm.

### Dependencies

Layer 1; PDE §1.4, §7.2 and §8.3; IncompressibleFluids §3.1; CompressibleEulerEquations §4.3;
DispersiveHarmonicAnalysis §1.1–§1.2 and Layer 4.

## Layer 3: conservation of energy and global existence

### 3.1 Conservation of energy

Prove: for `d ≥ 2`, `1 < p ≤ p*`, `m ≥ 0` and `μ ∈ ℝ`, a solution on `[0, T)` has
`E(u(t), v(t)) = E(u(0), v(0))` for every `t ∈ [0, T)` (`energy_eq_of_isNLWSolution`).

See Ginibre–Velo 1985, Proposition 3.2, (3.53), p. 498, for `p < p*`, proved on pp. 498–502;
Ginibre–Velo 1989, Proposition 3.1, (3.10), p. 30, and §4, pp. 32–34, which extends it to `p = p*`
under extra assumptions; Ginibre–Soffer–Velo, Proposition 2.2, (2.14), p. 106, for `p = p*`; and
Tao, (3.32)–(3.35), p. 149, with the extension to `H¹`-well-posed solutions, p. 150, and for the
critical equation in `d = 3`, p. 233. See also Shatah–Struwe, *Int. Math. Res. Not.* 1994, §4,
p. 305, and Shatah–Struwe, *Geometric Wave Equations*, Theorem 6.6 (iii), pp. 77–78, at the
critical power; Sogge, *Lectures on Non-Linear Wave Equations*, 2nd ed., Chapter V,
Proposition 2.1, p. 171, for `C²` solutions in `d = 3`; and Jörgens, *Math. Z.* 77 (1961), Satz 4,
p. 307. Ginibre–Velo's hypothesis (H2) bounds the potential below by `−a²|z|²`, which the
defocusing power satisfies; for `μ < 0` and `p < p*` the same argument applies to the local
solutions of §2.1.

Route (Ginibre–Velo): solve the regularized equation with nonlinearity `h_j ∗ F(h_j ∗ u)`, for a
mollifier `h_j`, whose solutions are smooth and conserve the regularized energy. Pass to the limit
by the uniqueness estimates of §2.1, getting `E(t) ≤ E(0)` by weak lower semicontinuity. Time
reversal and uniqueness give equality, and norm continuity with weak continuity gives continuity
in `H¹ × L²`.

**Checks.**

- For the linear equation (`μ = 0`, `m = 0`) and data with `Δf ∈ L²`, the statement is the energy
  identity of the strong solutions of PDE §8.3.
- `E` is finite on `H¹ × L²` exactly when `∫|f|^{p+1} < ∞`, and for `p ≤ p*` Sobolev's embedding
  `H¹ ⊆ L^{p+1}` (IncompressibleFluids §3.1; PDE §1.4 at `p + 1 = 2*`) makes it finite and
  continuous on `H¹ × L²`.

*Needs:* §1.1, §2.1–§2.2; PDE §1.4, §8.3; IncompressibleFluids §3.1.

### 3.2 Finite speed of propagation for energy solutions

Let `d ≥ 2`, `m ≥ 0` and `1 < p ≤ p*`. Prove, for every `μ ∈ ℝ`: if two solutions of §1.1 on
`[0, T)` have data that agree almost everywhere on `B(x₀, R)`, then `u(t) = u′(t)` almost everywhere
on `B(x₀, R − t)` for every `t ∈ [0, T)` (`ae_eq_of_isNLWSolution_of_ae_eq`). For `μ = 1`, prove
also the local energy identity of §1.2 for these solutions, with the flux defined through the trace
of `u` on the mantle.

See Kapitanski, Theorem 3 and the localized Strichartz estimate of its proof, pp. 215–216, at
`p = p*`, for weak solutions bounded in `H¹ × L²` that lie in `L^{2(d+1)/(d−2)}` on the region. Its
hypotheses (1a)–(1d), pp. 211–212, include a nonnegative potential, which the route below does not
use. See also Shatah–Struwe 1994, (11), p. 305, for the local energy identity in their class;
Shatah–Struwe, *Ann. of Math.* 138 (1993), Lemma 1.1, p. 505, where weak solutions satisfy it as an
inequality; and Tao, footnote 6, p. 237, which obtains Proposition 3.3 for well-posed solutions by
regularization.

Route for finite speed (Kapitanski). The difference `w = u′ − u` solves `Pw = F` with
`|F| ≲ (m² + |u|^{p−1} + |u′|^{p−1})|w|`, and its data vanish on the ball. By the finite speed of
the linear equation (§1.2, by density), the Strichartz estimate `‖w‖_{L^q} ≲ ‖F‖_{L^{q′}}` for zero
data, `q = 2(d + 1)/(d − 1)`, which is PDE §8.3 in its square-function form at `s(q, q) = 1/2`,
holds on the cone with `F` restricted to it. Hölder's inequality bounds its right side by
`‖w‖_{L^q}` times the `L^{(d+1)/2}` norm of `m² + |u|^{p−1} + |u′|^{p−1}` on the cone. That norm is
finite, by the space-time clause of §1.1 for `d ≥ 3` and by `H¹ ⊆ L^r` for `d = 2`, and it is small
on a short time slab. So `w = 0` on one slab after another.

Route for the local energy identity (Shatah–Struwe 1994, §4, pp. 305–307): mollify `u` in `x`,
multiply the mollified equation by `∂_t` of the mollified function times a cut-off of the cone, and
pass to the limit, pairing the nonlinearity with `∂_t u` by duality.

**Checks.**

- For `t ≥ R` the ball `B(x₀, R − t)` is empty and the statement is vacuous; for `R = ∞` it is the
  uniqueness of §2.1–§2.2.

*Needs:* §1.1–§1.2, §2.1–§2.2; PDE §7.2, §8.3; IncompressibleFluids §3.1 (for `d = 2`).

### 3.3 Global existence below the critical power

Let `μ = 1`, `d ≥ 2`, `m ≥ 0` and `1 < p < p*`. Prove that the maximal solution of §2.1 is global
(`exists_global_isNLWSolution_of_lt_criticalPower`), with `‖∇u(t)‖₂² + ‖v(t)‖₂² ≤ 2E(f, g)` and
`‖u(t)‖₂ ≤ ‖f‖₂ + t(2E(f, g))^{1/2}`. In `d = 3`, prove that for `2 < p < 5` data `f ∈ C_c³`,
`g ∈ C_c²` give global `C²` solutions, and that for `p = 3` smooth compactly supported data give
global smooth solutions, in both cases for real data.

See Ginibre–Velo 1985, Proposition 3.2, p. 498, and Ginibre–Velo 1989, Proposition 3.2, p. 32, for
`d ≥ 2`; Kapitanski, Theorem 1 (1), p. 212, for `d ≥ 3` and nonnegative potentials, quoted from
earlier papers; and Tao, p. 150, for `d = 3`, `p = 3`, with the remark that the argument works for
every subcritical power. For classical solutions in `d = 3` see Sogge, Chapter V, Theorem 1.1, p.
167, which assumes `φ ∈ C²` and so covers `2 < p ≤ 5`; Tao, Exercise 3.38, p. 152, for smooth data
and `p = 3`; Shatah–Struwe, *Geometric Wave Equations*, Theorem 6.5, p. 72 (after Jörgens); and
Jörgens 1961, Satz 2, p. 298. Shatah and Struwe state global smooth solutions for every
`1 ≤ p < 5`, but `|u|^{p−1}u` is smooth only when `p` is an odd integer, which leaves `p = 3` and
the linear case `p = 1`. Jörgens treats `u_tt − Δu + F′(|u|²)u = 0` with
`F ∈ C³[0, ∞)` and `|F′(s)| ≤ a(A + F(s))^α`, `α < 2/3`, and gives global `C²` solutions; for the
power `F′(|u|²)u = |u|^{q−1}u` the growth condition is `q < 5`, and `F ∈ C³` holds only for `q = 3`
in that range.

Route: by §3.1 and `μ = 1` the energy bounds `‖∇u(t)‖₂² + ‖v(t)‖₂²`, and integrating `v` bounds
`‖u(t)‖₂`. Since the existence time of §2.1 depends only on the norm, the blow-up alternative cannot
occur in finite time. For classical data, persistence of regularity (§2.4) keeps the solution in
`C²`, and smooth when `p = 3`.

**Checks.**

- The focusing equation is not covered: for `μ = −1`, `u(t) = c(T − t)^{−2/(p−1)}` with
  `c^{p−1} = 2(p + 1)/(p − 1)²` solves `∂_t²u = u^p`. Truncated in space and continued by finite
  speed of propagation (§1.2), it gives smooth compactly supported data whose solutions blow up by
  time `T` (Tao, Exercise 3.9, p. 128, titled for the focusing equation; the text of the printed
  book says "defocusing", in the sign convention of p. 113).
- Jörgens's translation: `F(s) = 2s^{(q+1)/2}/(q + 1)` gives `F′(|u|²)u = |u|^{q−1}u`, and
  `|F′(s)| ≤ a(A + F(s))^α` holds with some `α < 2/3` exactly when `(q − 1)/(q + 1) < 2/3`, that is
  `q < 5`; this `F` lies in `C³[0, ∞)` only for `q = 1`, `q = 3` and `q ≥ 5`.

*Needs:* §2.1, §2.4, §3.1.

### 3.4 Small data at the critical power

Let `d ≥ 3`, `p = p*`, `m = 0` and `μ ∈ ℝ`. Prove: there is `ε > 0` such that data with
`‖∇f‖₂² + ‖g‖₂² < ε²` have a global solution of §1.1 in `L^{2(d+1)/(d−2)}([0, ∞) × E)` that scatters
in `Ḣ¹ × L²` in the sense of §1.3 (`exists_tendsto_waveProfile_of_small`).

See Lindblad–Sogge, Theorem 2.2, pp. 366–367, at `κ = p*`, `γ = 1`, for either sign, with scattering
and the existence of the scattering operator near `0`; Tao, pp. 234–235, for global existence with
small energy in `d = 3`, in either sign; Sogge, Chapter IV, Theorem 3.1, p. 142, for `d = 3`; and
Shatah–Struwe, *Geometric Wave Equations*, Corollary 6.2, p. 72, after Rauch, for classical
solutions with small energy in `d = 3`. Neither Ginibre–Soffer–Velo nor Shatah–Struwe 1994 states a
small-data result.

Route: the free wave's space-time norm on `[0, ∞)` is bounded by its energy (Strichartz), so for
small data the contraction of §2.2 closes on `[0, ∞)`. The forcing `|u|^{p*−1}u` then lies in
`L¹(0, ∞; L²)` by Hölder when `d ≤ 6`, and in the dual Besov space of Shatah–Struwe 1994 when
`d ≥ 7`, so Duhamel's formula makes the profiles of §1.3 Cauchy in `L²` as `t → ∞`.

**Checks.**

- Lindblad–Sogge's range `κ ≥ (d + 3)/(d − 1)` contains `p*`: `(d + 2)/(d − 2) ≥ (d + 3)/(d − 1)` is
  `d² + d − 2 ≥ d² + d − 6`.
- The smallness is on `‖∇f‖₂² + ‖g‖₂²`, not on the energy: for `μ = −1` the energy can be small, or
  negative, while `‖∇f‖₂` is large. The potential energy is controlled through Sobolev's embedding
  `∫|f|^{2*} ≲ ‖∇f‖₂^{2*}` (PDE §1.4).

*Needs:* §1.3, §2.2, §3.1; PDE §1.4, §7.2, §8.3.

### Examples

The acceptance examples of this layer are the ODE blow-up of the focusing equation, the translation
of Jörgens's exponent, and the inclusion of `p*` in Lindblad and Sogge's range.

### Dependencies

Layers 1–2; PDE §1.4, §7.2 and §8.3; IncompressibleFluids §3.1. Layers 4–5 consume §3.1–§3.2,
Layer 9 consumes §3.1–§3.4, and Layer 10 consumes §3.1–§3.3.

## Layer 4: the Morawetz estimate

### 4.1 The Morawetz estimate

Let `μ = 1`. Prove, for `d = 3`, every `1 < p ≤ 5` and every `m ≥ 0`, that a solution of `(NLW)` on
`[0, T)` in the class of §1.1 satisfies

    ∫_0^T ∫_E (|∇u|² − |∂_r u|²)/|x| dx dt + ((p − 1)/(p + 1)) ∫_0^T ∫_E |u|^{p+1}/|x| dx dt ≤ 2E(u),

where `∂_r = (x/|x|)·∇` is the radial derivative, so `|∇u|² − |∂_r u|² ≥ 0` is the angular part of
the gradient. In particular `∫_0^T ∫_E |u|^{p+1}/|x| ≤ (2(p + 1)/(p − 1))E(u)`
(`lintegral_rpow_div_norm_le_of_isNLWSolution`). For every `p > 1` the same holds for classical
solutions with compactly supported data. §9.1 proves the estimate in every dimension `d ≥ 3`
for `1 < p ≤ p*`, with the constant `4(p + 1)/((d − 1)(p − 1))`.

See Morawetz, *Proc. R. Soc. Lond. A* 306 (1968): the equation `u_tt − Δu + mu + P′(u) = 0` and
its hypotheses (1), (5), p. 291; the multiplier identity (6) with (7), p. 292; its integral (8),
the bound of the time-boundary terms and the positivity of `uQ′ − 2Q`, p. 293. In Morawetz's
notation `m` is our `m²`, `P(u)` is `|u|^{p+1}/(p + 1)`, and `u` is real. The integral (8) prints
the space-time and time-boundary terms without the factor `2` of (6), and the bound after it keeps
that factor: its `4E` bounds twice the space-time integral, which is the `2E` above. Morawetz
assumes `m > 0`, but with `Q = ½mu² + P` the mass cancels from `uQ′ − 2Q`, so the estimate holds
for `m ≥ 0`. Tao,
*Nonlinear Dispersive Equations*, Exercise 3.46, p. 161, is the massless complex version for
classical solutions, with `∫_0^T |u(t, 0)|² dt` also on the left, and Exercise 2.64, p. 96, is
the linear one. For `d ≥ 3` at the critical power see Ginibre–Soffer–Velo, *J. Funct. Anal.* 110
(1992), Proposition 4.1, p. 125, and Corollary 4.1, (4.11), p. 127, whose right side, the
energy-space norms at the two end times, is at most a multiple of `E(u)` by §3.1.

Route (Morawetz): for a classical solution with compactly supported data, multiply the equation by
`2|x|⁻¹(x·∇u + u)` and write the product as a time derivative plus a divergence plus the bulk terms
`2|x|⁻¹(|∇u|² − |∂_r u|²) + 2|x|⁻¹(uQ′ − 2Q)`. Integrate over `[0, T] × {|x| > δ}` and let `δ → 0`;
the cylinder produces `4π∫_0^T |u(t, 0)|² dt ≥ 0`. Each of the two time-boundary terms
`2∫_E |x|⁻¹(x·∇u + u)∂_t u dx` is at most `‖∂_r u‖₂² + ‖∂_t u‖₂² ≤ 2E(u)` in absolute value, because
`∫_E |x|⁻²(x·∇u + u)² dx = ∫_E |∂_r u|² dx` in three dimensions. So twice the left side of the
estimate is at most `4E(u)`; here §1.2 gives the conservation of energy. For a solution of §1.1 in
`d = 3`, mollify `u` in `x` as in §3.2, apply the multiplier to the mollified equation with a
cut-off at infinity, and remove the cut-off and the mollifier. By the last identity the multiplier
is bounded from `H¹` to `L²`, and `|u|^p ∈ L¹(0, T′; L²)` for every `T′ < T` (§2.1–§2.2). So the
nonlinear term converges to `∫_0^{T′}∫_E 2|x|⁻¹Re((x·∇ū + ū)|u|^{p−1}u) dx dt`. For almost every `t`
the function `h = |u(t)|^{p+1}` is in `W^{1,1}`, so `∫_E ∂_r h dx = −2∫_E h/|x| dx`, and the inner
integral is `2((p − 1)/(p + 1))∫_E h/|x| dx`. The angular term passes to the limit by Fatou's lemma
and the energy is conserved by §3.1. Then let `T′ ↑ T`.

**Checks.**

- The bulk term does not see the mass: with `Q(u) = ½m²u² + |u|^{p+1}/(p + 1)`,
  `uQ′(u) − 2Q(u) = ((p − 1)/(p + 1))|u|^{p+1}`, positive for `p > 1` and zero for the linear
  equation `p = 1`.
- Tao's Exercise 3.46 prints the coefficient `p/(p + 1)` in the identity and `pδ_{jk}/(2(p + 1))`
  in `T^{jk}`. From the stress-energy tensor of Tao's (3.32),
  `T^{jk} = Re(∂_j u ∂_k ū) − (δ_{jk}/2)(|∇u|² − |∂_t u|² + 2μ|u|^{p+1}/(p + 1))`, together with
  `□|u|² = 2(|∇u|² − |∂_t u|²) + 2μ|u|^{p+1}`, the coefficients are `(p − 1)/(p + 1)` and
  `(p − 1)δ_{jk}/(2(p + 1))`, in agreement with the previous check. The final bound `≲_p E` is
  unaffected.
- Scaling in `d = 3`: under `u_λ(t, x) = λ^{2/(p−1)}u(λt, λx)` both `∫∫|u|^{p+1}/|x|` and
  `∫|∇u|² + |∂_t u|²` acquire the factor `λ^{(5−p)/(p−1)}`, so the estimate is consistent with
  scaling at every power.
- The constant `2E` is what the identity gives. For the radial free wave
  `u = (f(t + r) − f(t − r))/r` with real `f ∈ C_c^∞(ℝ)` the space-time terms vanish,
  `u(t, 0) = 2f′(t)` and `E(u) = 4π∫|f′|²`. Over all times, half the identity of the route is
  `2π∫_ℝ |u(t, 0)|² dt = 8π∫|f′|² = 2E(u)`, so the two time-boundary terms together give exactly
  `2E(u)`, not `4E(u)`.
- The three-dimensional identity behind the boundary terms: for `u ∈ C_c^∞(ℝ³)`,
  `∫(∂_r u + u/|x|)² dx − ∫(∂_r u)² dx = ∫_{S²}∫_0^∞ ∂_r(r u²) dr dω = 0`.

*Needs:* §1.1–§1.2, §2.1–§2.2, §2.4, §3.1–§3.2; Mathlib's integration by parts on `E`
(`integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`) and polar coordinates
(`MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`).

### Examples

The acceptance examples of this layer are the computation of `uQ′ − 2Q`, the correction of the
coefficient in Tao's Exercise 3.46, and the three-dimensional identity for the boundary terms.

### Dependencies

Layers 1–3. Layer 5 does not depend on this layer: its non-concentration comes from the dilation
identity, not from the `1/|x|` weight. §9.1 and §9.4 consume §4.1.

## Layer 5: the defocusing energy-critical equation

Throughout this layer `d ≥ 3`, `μ = 1` and `p = p* = (d + 2)/(d − 2)`; the mass is `m = 0` unless
stated.

### 5.1 Non-concentration in backward cones

For `t₀ > 0` let `K(t₀, x₀) = {(t, x) : 0 ≤ t < t₀, |x − x₀| ≤ t₀ − t}` be the backward cone of
`(t₀, x₀)` and `D(t) = {x : |x − x₀| < t₀ − t}` its section at time `t`. Prove, for every `m ≥ 0`:
if `u` solves `(NLW)` on `K(t₀, x₀)`, classically, or in the class of §1.1 on `[0, t₀)`, then

    ∫_{D(t)} |u(t, x)|^{2*} dx → 0 as t ↑ t₀.

See Shatah–Struwe, *Ann. of Math.* 138 (1993), Lemma 1.2, p. 506, for every `d` and regular
solutions on the punctured cone, proved on pp. 506–507; Shatah–Struwe, *Geometric Wave Equations*,
Lemma 6.1, p. 72, for classical solutions and every power `p ≥ 2* − 1`, with the weak-solution
form (6.12), p. 79; Shatah–Struwe, *Int. Math. Res. Not.* 1994, (24), p. 308, for solutions in the
energy space; and Tao, Proposition 5.9, p. 240, proved on pp. 241–244, and Sogge, *Lectures on
Non-Linear Wave Equations*, Chapter V, (3.10), p. 178, for `d = 3`. The three-dimensional
predecessors are Struwe, *Ann. Sc. Norm. Super. Pisa* (4) 15 (1988), Lemma 2.2, p. 498, and
Grillakis, *Ann. of Math.* 132 (1990), (2.14b), p. 494, and (2.16), p. 495; Grillakis,
*Comm. Pure Appl. Math.* 45 (1992), Theorem 1.5, p. 763, covers every `d ≥ 3`.

Route (Shatah–Struwe): by the flux identity of §1.2 (for solutions of §1.1, of §3.2), the energy
flux through the mantle of the cone between times `s` and `t₀` tends to `0` as `s ↑ t₀`. Multiply
the equation by the dilation multiplier `(t − t₀)∂_t u + (x − x₀)·∇u + ((d − 1)/2)u`. At `p = p*`
its bulk term is a positive multiple of `|u|^{2*}`; the mass term is of lower order in this
identity. Integrate the resulting identity over the truncated cone, write the mantle term through
the trace of `u` on the mantle and integrate it by parts, and divide by `t₀ − s`. The mantle terms
are controlled by the flux, which gives the claim.

**Checks.**

- The sign `μ = 1` is needed. For `μ = −1` the spatially constant function
  `u(t) = c(t₀ − t)^{−(d−2)/2}` with `c^{4/(d−2)} = d(d − 2)/4` solves `∂_t²u = u^{p*}`, hence the
  focusing equation, classically on the cone, and `∫_{D(t)} |u|^{2*} = c^{2*}ω_d` is a positive
  constant (`ω_d` the volume of the unit ball): `|u|^{2*} = c^{2*}(t₀ − t)^{−d}`.
- For energy solutions on `[0, t₀)` the statement is `tendsto_lintegral_ball_of_isNLWSolution`; if
  the solution continues past `t₀`, the balls shrink to a point and the limit `0` is automatic.
- Scale invariance: for `λ ≥ 1`, `u_λ(t, x) = λ^{(d−2)/2}u(t₀ + λ(t − t₀), x₀ + λ(x − x₀))` is again
  a solution near the vertex, and `∫_{D(t)} |u_λ(t)|^{2*}` equals
  `∫_{D(t₀ + λ(t − t₀))} |u(t₀ + λ(t − t₀))|^{2*}`. So the statement carries no scale, and the decay
  cannot come from dimensional analysis alone.

*Needs:* §1.1–§1.2, §3.2; Mathlib's integration by parts on `E`.

### 5.2 Global regularity for smooth data

Prove: for `d = 3`, every `m ≥ 0` and smooth compactly supported data `(f, g)`, the equation
`∂_t²u − Δu + m²u + u⁵ = 0` with real `u` has a global smooth solution. Prove also the following;
the first bullet and this statement are `exists_isClassicalSolution_of_critical`.
- `d = 4`: the same for `∂_t²u − Δu + u³ = 0`;
- `3 ≤ d ≤ 7`: the same for `∂_t²u − Δu + g(u) = 0` with `g` smooth, `g(0) = 0` and
  `g(u) = |u|^{4/(d−2)}u` for large `|u|`.

For `5 ≤ d ≤ 7` the pure power `|u|^{4/(d−2)}u` is not smooth at `u = 0`, which is why the statement
there is for a smoothed `g`.

See Grillakis 1990, Theorem (R), p. 487, for `d = 3` and general data, after Struwe 1988,
Theorem 1.1, p. 496, for radial data; Tao, Theorem 5.2, p. 234, for `d = 3`; Sogge, Chapter V,
Theorem 1.1, p. 167, for `d = 3`, whose hypotheses (1.2)–(1.5), p. 166, admit `φ(u) = m²u + u⁵`;
Grillakis 1992, Theorem, p. 750, for `3 ≤ d ≤ 5`, with radial data `3 ≤ d ≤ 7`; and Shatah–Struwe
1993, Theorem 1.6, p. 511, for `d ≤ 7`, with the smoothness of regular solutions on p. 505.
Grillakis and Shatah–Struwe assume a smooth nonlinearity that is the exact power for large `|u|`;
their energies normalise `F` differently, which the homogeneity of the power absorbs by
`u ↦ cu`.

Route: suppose the maximal solution of §2.4 stops at `t₀ < ∞`. By §2.2 and finite speed of
propagation the energy concentrates in a backward cone with vertex at a point `(t₀, x₀)` (Tao,
Propositions 5.3 and 5.5–5.7, pp. 236–239). Non-concentration (§5.1) makes the critical Strichartz
norm of `u` on the cone small near its vertex, and the local theory of §2.2 then continues `u`
past `t₀`. Higher regularity follows from persistence of regularity (§2.4) for `u⁵` and `u³`, and
from Shatah–Struwe 1993, pp. 511–512, for `g`.

**Checks.**

- `d = 3`: `p* = 5`, `2* = 6`, and `|u|^{4/(d−2)}u = |u|⁴u = u⁵` for real `u`; `d = 4`: `p* = 3` and
  `|u|²u = u³`. Both powers are polynomials, hence smooth. For `d = 5` the power `|u|^{4/3}u` has a
  second derivative of order `|u|^{1/3}` at `0`, so it is `C²` but not `C³`.
- Sogge's condition (1.5), `uφ(u) − 4Φ(u) ≥ 0` for large `|u|`, holds for `φ(u) = m²u + u⁵`:
  `uφ − 4Φ = u⁶/3 − m²u²`.

*Needs:* §1.2, §2.2, §2.4, §5.1.

### 5.3 Global well-posedness in the energy space

Prove: for `d ≥ 3` and every `m ≥ 0`, every `(f, g) ∈ H¹ × L²` has a unique global solution in the
class of §1.1, it conserves the energy, and it depends continuously on `(f, g)` in
`C([0, T]; H¹ × L²)` for every `T` (`existsUnique_global_isNLWSolution_of_critical`).

See Kapitanski, *Math. Res. Lett.* 1 (1994), Theorem 7, p. 220, for
`□u + u + f̃(u) = 0` ((4a), p. 213) with `f̃ = f − h` as in (1a)–(1d), pp. 211–212, `h` globally
Lipschitz, and the growth condition (16), p. 220: taking `f(u) = |u|^{p*−1}u` and
`h(u) = (1 − m²)u` covers every `m ≥ 0`. Continuous dependence is Theorem 8 (1), p. 221.
Kapitanski's Theorem 1 (2), p. 212, quoted from earlier papers, has a weaker class that allows
the energy to jump. For `m = 0` and data in `Ḣ¹ × L²` see Shatah–Struwe 1994, Theorem, p. 303, with
uniqueness among the solutions satisfying (4)–(5), p. 304,
`(u, ∂_t u) ∈ L^q_loc(Ḃ^{1/2}_q × Ḃ^{−1/2}_q)`, `q = 2(d + 1)/(d − 1)`; Shatah–Struwe, *Geometric
Wave Equations*, Theorem 6.6, p. 77; and Tao, Theorem 5.2, p. 234, for `d = 3`.

Route: the local theory of §2.2 gives a maximal solution in the class of §1.1. Suppose its time
`t₀` is finite. Kapitanski's Proposition 4, p. 218, turns the non-concentration of the potential
energy on the paraboloids `δ|x − x₀|² ≤ t₀ − t` (Proposition 6, p. 220, the weak form of
§5.1) into a bound for `‖u‖_{L^{2(d+1)/(d−2)}}` on them. With finite speed of propagation (§3.2)
and the local theory of §2.2, that bound continues `u` past `t₀`. Energy conservation is §3.1.

**Checks.**

- Kapitanski's condition (16), `F(z) ≥ c|z|^{2*}` and `Re(z̄f(z)) − F(z) ≥ c|z|^{2*}` for large
  `|z|`, holds for the power: with `f(z) = |z|^{p*−1}z = ∂F/∂z̄` one has `F(z) = (2/2*)|z|^{2*}`,
  `Re(z̄f) = |z|^{2*}`, and `Re(z̄f) − F = (1 − 2/2*)|z|^{2*} = (2/d)|z|^{2*}`.
- The two classes: Kapitanski's space-time norm `L^{2(d+1)/(d−2)}_{t,x}` and Shatah–Struwe's
  `L^q Ḃ^{1/2}_q` with `q = 2(d + 1)/(d − 1)` are both at the regularity of the energy. The pair
  `(q, r) = (2(d + 1)/(d − 2), 2(d + 1)/(d − 2))` has `s(q, r) = d/2 − (d + 1)/r = 1` and
  `1/q + (d − 1)/(2r) = (d − 2)/4 ≤ (d − 1)/4`, so it is wave-admissible (PDE §8.3).

*Needs:* §2.2, §3.1–§3.2, §5.1.

### 5.4 Scattering in three dimensions

Let `d = 3` and `m = 0`. Prove: every solution of §5.3 has potential energy
`∫|u(t)|⁶ → 0` as `t → ∞`, lies in `L⁴(0, ∞; Ḃ^{1/2}_4)` and in every Strichartz space of the
energy, and scatters in `Ḣ¹ × L²`: there is a free solution `w` with
`‖∇(u(t) − w(t))‖₂ + ‖∂_t u(t) − ∂_t w(t)‖₂ → 0` (`exists_tendsto_waveProfile_of_critical`).

See Bahouri–Shatah, *Ann. Inst. H. Poincaré Anal. Non Linéaire* 15 (1998), Lemma 2.1, p. 784,
for the decay of `∫|u(t)|⁶`, and Theorem 3.1, p. 788, for the global bound in
`L⁴(ℝ; Ḃ^{1/2}_4 × Ḃ^{−1/2}_4)`; and Tao, Exercise 5.7, p. 246, for the deduction of scattering.
Bahouri–Shatah do not prove scattering themselves; they credit it to Bahouri and Gérard. Their
Remark 3.1, p. 788, asserts the same result in every dimension without proof, so higher dimensions
are outside this roadmap.

Route: (Bahouri–Shatah) the dilation multiplier on truncated forward cones `{|x| ≤ t}`, with the
exterior energy made small by finite speed of propagation (§3.2), gives the decay of `∫|u|⁶`. The
Strichartz bootstrap of §2.2 on `[T₀, ∞)` with `sup_t ‖u(t)‖₆` small then bounds the global
Strichartz norm. With that bound, Duhamel's formula shows that the profiles of §1.3 converge as
`t → ∞`.

**Checks.**

- `L⁴_t Ḃ^{1/2}_4` is at the energy level in `d = 3`: the pair `(q, r) = (4, 4)` has
  `s = 3/2 − 3/4 − 1/4 = 1/2` and `1/4 + 2/8 = 1/2 = (d − 1)/4`, so it is admissible on the sharp
  line, and half a derivative in `L⁴_{t,x}` costs `1/2 + 1/2 = 1` derivative of the data.
- For a free solution the profiles of §1.3 are constant in time, so scattering is their
  convergence.

*Needs:* §1.3, §2.2, §3.2, §5.3; PDE §7.2.

### Examples

The acceptance examples of this layer are the focusing ODE solution, which concentrates, the
smoothness check of the powers in `d = 3, 4, 5`, Kapitanski's condition (16) for the power, and
the admissibility of the energy-level Strichartz pairs.

### Dependencies

Layers 1–3; PDE §7.2 and §8.3. Layer 4 is not used.

## Layer 6: vector fields, small data and the null condition

The solutions of this layer and the next two are the classical solutions of §2.4.

### 6.1 Commuting vector fields

On `ℝ × E` with coordinates `x⁰ = t` and `x¹, …, x^d` of an orthonormal basis, take the
translations `∂_a` (`0 ≤ a ≤ d`), the rotations `Ω_jk = x_j∂_k − x_k∂_j` (`1 ≤ j < k ≤ d`), the
Lorentz boosts `Ω_0j = t∂_j + x_j∂_t`, and the scaling field `S = t∂_t + x·∇`. Write `Γ` for this
family of `(d + 1)(d + 2)/2 + 1` fields and `‖u(t)‖_{Γ,k}² = Σ_{|α|≤k} ‖Γ^α u(t)‖₂²`. Prove:
- `[P, ∂_a] = [P, Ω_jk] = [P, Ω_0j] = 0` and `[P, S] = 2P`, so every `Γ^α` maps solutions of
  `Pu = 0` to solutions;
- the commutator of two fields of `Γ` is a constant-coefficient combination of fields of `Γ`, and
  `[Z, ∂_a]` is a constant-coefficient combination of the `∂_b`;
- for `m > 0` the translations, rotations and boosts commute with `P + m²`, while
  `[P + m², S] = 2P`, so the scaling field is not available for the Klein–Gordon equation.

See Klainerman, *Comm. Pure Appl. Math.* 38 (1985) 321–332, (3b)–(3j), p. 323, and the norms (3k),
p. 324; Sogge, Chapter II, (1.1)–(1.10), pp. 40–41; Hörmander, *Lectures on Nonlinear Hyperbolic
Differential Equations*, (6.2.8)–(6.2.9), p. 93; Klainerman, *Comm. Pure Appl. Math.* 40 (1987),
pp. 111–112, for the conformal Lie algebras; and Tao, §2.5, p. 93. For the Klein–Gordon equation
see Klainerman, *Comm. Pure Appl. Math.* 38 (1985) 631–641, (1.2), p. 632, and Hörmander,
(7.3.3)–(7.3.4), p. 155. The sources write the rotations with either sign, which changes neither
the span nor the norms.

**Checks.**

- `[P, S] = 2P` on test functions: for `u = t²`, `PSu − SPu = P(2t²) − S(2) = 4 = 2P(t²)`; for
  `u = |x|²`, `PSu − SPu = P(2|x|²) − S(−2d) = −4d = 2P(|x|²)`.
- A boost preserves the free equation: `u = t x₁` has `Pu = 0`, and `Ω_01 u = t² + x₁²` has
  `P(t² + x₁²) = 2 − 2 = 0`.
- Count: in `d = 3`, `Γ` has `4` translations, `3` rotations, `3` boosts and `S`, `11` fields; the
  Klein–Gordon family has `10`.

*Needs:* Mathlib's `fderiv` and `iteratedFDeriv`.

### 6.2 The Klainerman–Sobolev inequality

Prove: for `u ∈ C^∞(ℝ × E)` with `u(t, ·)` compactly supported and `t > 0`,

    (1 + t + |x|)^{(d−1)/2} (1 + |t − |x||)^{1/2} |u(t, x)| ≤ C Σ_{|α| ≤ (d+2)/2} ‖Γ^α u(t, ·)‖₂.

See Sogge, Chapter II, Theorem 1.3, (1.19), p. 43, proved on pp. 43–45; Klainerman 1987,
Corollary 1, p. 113, with `p = 2`; Hörmander, Proposition 6.5.1, (6.5.3), p. 118, squared and on a
time slab; and Klainerman 1985, Proposition 3, p. 329, the first, weaker form, with the weight
`(1 + t)^{(d−1)/2}` alone. Tao, Exercise 3.48, p. 162, is a three-dimensional version without the
scaling field and with the weaker weight.

Route (Sogge): the identities `(t − r)∂_r = a₀S + Σ_j a_jΩ_0j` with coefficients homogeneous of
degree `0`, and the bound of `(t − r)²|∂u|²` by `|Su|² + Σ|Ω_ab u|²` ((1.11)–(1.12), p. 42), trade
the distance to the light cone for vector fields. Away from the cone (`|x| ∉ [t/2, 3t/2]`) a
rescaled local Sobolev inequality on balls of radius comparable to `t + |x|` gives the bound. Near
the cone, polar coordinates, Sobolev's inequality in angular coordinates on coordinate patches of
the sphere, and a cut-off at the scale of `|t − |x||` give the factor `(1 + |t − |x||)^{1/2}`.

**Checks.**

- Free waves: the fields `Γ^α u` of a free wave are free waves (§6.1). So the inequality applied to
  `∂u`, whose `Γ`-norms are energies, gives `|∂u(t, x)| ≲ (1 + t)^{−(d−1)/2}`, the dispersive
  rate of the wave equation.
- `d = 3` uses at most two fields of `Γ`, since `(d + 2)/2 = 5/2`; Klainerman's 1985 form uses
  `d + 2 = 5`.

*Needs:* §6.1; PDE §1.4 (the iterated embeddings and Morrey's inequality on balls, with the
extension of §1.6); Mathlib's polar coordinates and integration by parts on `E`.

### 6.3 Small data in higher dimensions

Let `F(∂u, ∂²u)` be smooth and vanish to second order at `0`, and let `f, g ∈ C_c^∞(E)` be fixed.
Prove, for the data `u(0) = εf`, `∂_t u(0) = εg`:
- `d ≥ 4`: `Pu = F(∂u, ∂²u)`, with `F` linear in `∂²u`, has a global smooth solution for every
  small `ε > 0`. For the semilinear case `Pu = F(∂u)` this is
  `exists_isClassicalSolution_of_four_le_finrank`.
- `d = 3`: the solution exists at least up to time `e^{A/ε}` (almost global existence), and it is
  global when `F` vanishes to third order.

Nonlinearities depending on `u` itself are excluded: small-data global existence fails for
`Pu = u²` in `d = 4` (Sogge, p. 57, after Sideris and Zhou).

See Klainerman 1985, Theorem, p. 322, (A) for `d > 3` and (B) for the lifespan `e^{A/ε}` in
`d = 3`, proved on pp. 329–331; Sogge, Chapter II, Theorem 2.1, p. 51 (`d ≥ 4`, quasilinear in
`∂u`), Theorem 2.2, p. 55 (the lifespans `e^{c/ε}`, `(c/ε)²` and `c/ε` in `d = 3, 2, 1`) and
Theorem 2.3, p. 57 (cubic terms in `d = 3`); and Hörmander, Theorems 6.5.2, p. 120, and 6.5.3,
p. 122. Sogge, p. 57, and Hörmander, Remark 2, p. 130, survey the nonlinearities that depend on
`u`, among them `u²`, with no small-data global existence in `d = 4` and global existence in
`d ≥ 5`.

Route (Sogge): a continuity argument for `A(t) = Σ_{|α|≤s} ‖∂Γ^α u(t)‖₂` with `s ≥ d + 4`.
Commute `Γ^α` through the equation (§6.1), bound the quadratic terms in `L²` by the
Klainerman–Sobolev decay `(1 + t)^{−(d−1)/2}` of the lower-order factor (§6.2), and close the
energy inequality with Grönwall's inequality.

**Checks.**

- The dimension threshold: `∫_0^∞ (1 + τ)^{−(d−1)/2} dτ` is finite exactly when `d ≥ 4`; in `d = 3`
  it grows like `log(1 + t)`, which yields the lifespan `e^{A/ε}`.
- Cubic terms gain the factor `(1 + τ)^{−(d−1)}`, integrable already in `d = 3`.

*Needs:* §6.1–§6.2, §2.4.

### 6.4 The null condition in three dimensions

A real bilinear form `B` on `ℝ × E*` satisfies the **null condition** when `B(ζ, ζ) = 0` for every
null covector `ζ = (τ, ξ)`, `τ² = |ξ|²` (`IsNullForm`). These are the combinations of
`Q₀(ζ, η) = τη₀ − ξ·η′` and the antisymmetric forms `Q_ab`. For one unknown only the multiples of
`Q₀` act on `(∂u, ∂u)`, and Nirenberg's transformation (Checks) solves that case explicitly, so the
theorem is stated for systems. Prove: in `d = 3`, for `N ≥ 1` and bilinear forms `B^I_{JK}` that
satisfy the null condition, the system `Pu^I = Σ_{J,K} B^I_{JK}(∂u^J, ∂u^K)` (`1 ≤ I ≤ N`) with data
`(εf, εg)`, `f, g ∈ C_c^∞(E; ℝ^N)`, has a global smooth solution for every small `ε > 0`
(`IsClassicalSystemSolution`, `exists_isClassicalSystemSolution_of_isNullForm`). Prove the same for
Hörmander's scalar quasilinear equation (6.6.1) under Definition 6.6.1, with the constant term
`g^{jk}(0, 0)` restored.

See Sogge, Chapter II, Theorem 5.1, p. 73, for systems with data in `C_c^∞(ℝ³; ℝ^N)`, with the null
conditions (5.4)–(5.5), p. 72, and the forms `Q₀`, `Q_ab`, p. 73; Hörmander, Definition 6.6.1 and
Theorem 6.6.2, p. 131, for the scalar quasilinear equation; and Christodoulou, *Comm. Pure Appl.
Math.* 39 (1986), Theorem, p. 269, with the definition on p. 268. Christodoulou's theorem is for
quasilinear, quasidiagonal systems in odd dimension `n ≥ 3`, with data small in the weighted spaces
`H_{k,k−1} × H_{k−1,k}`; there `□` is `−P`, and in odd `n ≥ 5` no condition is needed. Hörmander's
Definition 6.6.1 omits the constant term `g^{jk}(0, 0)` on the left of its expansion of `g^{jk}`.
Hörmander, Theorem 6.7.2, p. 143, gives the fully nonlinear version; for the decay rate of the
solution cite Christodoulou's exponent `−(n − 1)/4`, p. 269, since the exponent printed in Theorem
6.7.2 is not consistent with linear decay. The condition is due to Klainerman (Christodoulou,
p. 267).

Route (Hörmander, §6.6): near the light cone null forms decay faster than generic quadratic forms,
and the gain survives commutation with `Γ` (Lemmas 6.6.3–6.6.5). Combined with the energy estimate
with the multiplier of Lemma 6.3.4, p. 101 (Proposition 6.6.6) and the `L¹–L^∞` estimate of Lemma
6.6.8, it closes the continuity argument of §6.3 in `d = 3`. Christodoulou's proof is different:
Penrose's conformal compactification maps the problem to a local one on `ℝ × S³`, where the null
condition makes the transformed nonlinearity regular.

**Checks.**

- One unknown: a real quadratic form on `ℝ × ℝ³` vanishing on the light cone is a multiple of
  `τ² − |ξ|²`. Writing `q(τ, ξ) = aτ² + 2τb·ξ + ξᵀCξ`, the conditions `q(1, ω) = q(1, −ω) = 0` for
  `|ω| = 1` give `b = 0` and `C = −aI`.
- Nirenberg's example: `u` solves `Pu = (∂_t u)² − |∇u|² = Q₀(∂u, ∂u)` exactly when `v = e^{−u}`
  solves `Pv = 0`, since `Pv = e^{−u}(−Pu + (∂_t u)² − |∇u|²)`. For small data `v` stays close to
  `1`, so `u = −log v` is global.
- John's counterexample: `Pu = (∂_t u)²` blows up for suitable small data (Sogge, (5.1), p. 71). Its
  form `Q(τ, ξ) = τ²` is not null: `Q(1, ξ) = 1` for `|ξ| = 1`.

*Needs:* §6.1–§6.3.

### Examples

The acceptance examples of this layer are the commutator computations, Nirenberg's example and
John's counterexample, and the dimension threshold `∫(1 + τ)^{−(d−1)/2} dτ < ∞`.

### Dependencies

§2.4 for the classical solutions and their local theory. Layer 7 uses §1.2 and §2.4; Layer 8 uses
§2.4 and §6.1.

## Layer 7: blow-up for small data and the Strauss exponent

The nonlinearity of this layer is the nonnegative power `|u|^p`, not `μ|u|^{p−1}u`. The blow-up
proofs need `Pu ≥ A|u|^p`, which the odd power does not satisfy.

### 7.1 John's theorem in three dimensions

Let `d = 3` and `p₀(3) = 1 + √2`. Prove:
- **Blow-up.** If `1 < p < 1 + √2`, `Φ(s) ≥ A|s|^p` with `A > 0`, `Φ(0) = 0` and
  `limsup_{s→0} Φ(s)/|s| < ∞`, then every global `C²` solution of `Pu = Φ(u)` on `[0, ∞) × E`
  with compactly supported data vanishes identically. For `Φ = |u|^p`: no nonzero compactly
  supported data, of any sign, have a global `C²` solution
  (`not_exists_isClassicalSolution_of_lt_one_add_sqrt_two`).
- **Global existence.** If `p > 1 + √2`, then for `f, g ∈ C_c^∞(E)` the equation `Pu = |u|^p` with
  data `(εf, εg)` has a global `C²` solution for every small `ε > 0`
  (`exists_isClassicalSolution_of_one_add_sqrt_two_lt`), and so has `Pu = ±|u|^{p−1}u`.

See John, *Manuscripta Math.* 28 (1979), Theorem I, pp. 236–237, the inequality `Pu ≥ A|u|^p`
with nonnegative free part; Corollary II, p. 238, the blow-up above; Theorem II, p. 239, the
global existence, whose hypotheses on `Φ` (a `C²` function with `Φ(0) = Φ′(0) = Φ″(0) = 0`
and `Φ″` Hölder continuous of order `> √2 − 1` near `0`) include `A|s|^p` for `p > 1 + √2`, whatever
the sign of the data; and Corollary III, p. 240: `1 + √2` cannot be enlarged. See also Sogge,
Chapter III, Theorem 2.1, p. 108, for the existence, and §3, pp. 114–119, for the blow-up with
data `(0, εg)`, `g ≥ 0`. Sogge's bibliography prints John's pages as 235–265;
the paper runs to p. 268. The critical case `p = 1 + √2` is §10.3.

Route. Blow-up (John): the fundamental solution of `P` in `ℝ³` is positive, so spherical means
about a point turn the equation into the integral inequality `u ≥ u⁰ + L(A|u|^p)` on a
characteristic region, where `u⁰` is the free wave and `L` the positive solution operator. Iterated
lower bounds then diverge when `p < 1 + √2` (John, p. 249). Existence (Sogge): Strichartz-type
estimates with the weights `(t² − |x|²)^a` (Sogge, Theorem 2.2, (2.4), p. 109) close a contraction
exactly when `p² − 2p − 1 > 0` (Sogge, (2.3′), p. 110).

**Checks.**

- The Strauss exponent `p₀(d)` is the positive root of `(d − 1)p² − (d + 1)p − 2 = 0` (Sogge, (2.3),
  p. 108). In `d = 3` this is `2p² − 4p − 2 = 0`, that is `p² − 2p − 1 = 0`, with root `1 + √2`.
- `|s|^p` is `C²` with `Φ″(s) = p(p − 1)|s|^{p−2}`, Hölder of order `min(p − 2, 1)` near `0`; and
  `min(p − 2, 1) > √2 − 1` exactly when `p > 1 + √2`, which matches John's hypothesis in Theorem II.

*Needs:* §1.2, §2.4.

### 7.2 Kato's blow-up theorem

Let `d ≥ 2` and `1 < q ≤ (d + 1)/(d − 1)`. Prove: a `C²` solution of `Pu = |u|^q` on `[0, T)`, or a
generalized solution in Kato's sense (Remark (a), p. 502), that vanishes outside the cone
`{|x| ≤ t + R}`, with `∫ ∂_t u(0, x) dx > 0`, or with `∫ ∂_t u(0, x) dx = 0` and `∫ u(0, x) dx ≠ 0`,
has `T < ∞`. For classical solutions with data supported in the ball of radius `R`, finite speed of
propagation (§1.2) gives the support condition (`not_exists_isClassicalSolution_of_integral_pos`).
For `d = 1` see §10.4; for nonnegative data §10.2 extends the range to `q < p₀(d)`.

See Kato, *Comm. Pure Appl. Math.* 33 (1980), the Theorem, p. 502, with the condition above as (3).
It treats `u_tt + Au = f(t, x, u)` with `A` elliptic (p. 501) and `A*1 = 0` (p. 502), and
`f(t, x, s) ≥ b|s|^{p₀}` for `|s| ≤ 1`, `f ≥ b|s|^p` for `|s| ≥ 1`, `1 < p ≤ p₀ = (n + 1)/(n − 1)`
((1)–(2), p. 502). Its solutions are generalized: `u` and `f(u)` continuous in time with values in
`L¹_loc`, satisfying the equation against test functions (Remark (a), p. 502). The endpoint
`q = (d + 1)/(d − 1)` is included. John, p. 241, describes the result as the analogue of
Corollary II in `m` dimensions, for data whose two integrals are nonnegative and not both zero.

Route (Kato): for `w(t) = ∫u(t, x) dx`, testing the equation with `1` on the support gives
`w″ ≥ ∫|u|^q`. Jensen's inequality on the ball `|x| ≤ t + R` gives `w″ ≥ c t^{−d(q−1)}|w|^q` for
large `t`, and `t^{−d(q−1)} ≥ t^{−1−q}` for `t ≥ 1` exactly when `(d − 1)(q − 1) ≤ 2`. Once
`w′ ≥ a > 0`, so that `w ≥ at`, the inequality `w″ ≥ c t^{−1−q}w^q` has no global solution (Kato's
Lemma 2, pp. 504–505).

**Checks.**

- At `q = (d + 1)/(d − 1)` the Strauss polynomial is `(d − 1)q² − (d + 1)q − 2 = −2 < 0`, so Kato's
  range lies strictly below `p₀(d)` in every dimension; in `d = 3` it is `q ≤ 2 < 1 + √2`, as Kato
  remarks (p. 502).
- `(d − 1)(q − 1) ≤ 2` is the same as `q ≤ (d + 1)/(d − 1)`.

*Needs:* §1.2, §2.4; Mathlib's Jensen inequality (`ConvexOn.map_integral_le`).

### Examples

The acceptance examples of this layer are the Strauss exponent `1 + √2` in `d = 3`, the Hölder
order of `|s|^p`, and the comparison of Kato's endpoint with the Strauss exponent.

### Dependencies

§1.2 and §2.4. Layers 10–11 continue this layer in every dimension, and §10.4 consumes §7.2.

## Layer 8: Klein–Gordon equations

### 8.1 Decay of free Klein–Gordon waves

For Schwartz data `(f, g)`, the free Klein–Gordon solution with mass `1` is
`û(t, ξ) = cos(t⟨ξ⟩)f̂(ξ) + ⟨ξ⟩⁻¹sin(t⟨ξ⟩)ĝ(ξ)`, with `⟨ξ⟩ = (1 + 4π²|ξ|²)^{1/2}`
(`japaneseBracket`, `kleinGordonSolution`).

Prove first the **kernel bound**. Let `a` be a symbol of order `N < −(d + 1)/2`, that is
`|∂^α a(ξ)| ≤ C_α(1 + |ξ|)^{N−|α|}` for every `α`. Let `K` be the solution of `∂_t K = i⟨D⟩K` whose
initial value has Fourier transform `a`, the oscillatory integral
`K(t, x) = ∫ e^{2πi⟨x, ξ⟩ + it⟨ξ⟩}a(ξ) dξ`. For `|t| + |x| ≥ 1` and every `M ≥ 0`, with
`κ = max(0, −d/2 − N − 1)`,

    |K(t, x)| ≤ C(|t| + |x|)^{N+1} (1 + (t² − |x|²)₊)^{κ/2} (1 + (|x|² − t²)₊)^{−M},

which for `N ≤ −(d + 2)/2` is at most `C(|t| + |x|)^{−d/2}`. Then prove the decay: for `|t| ≥ 1`,

    |u(t, x)| ≤ C|t|^{−d/2} (Σ_{|α| ≤ (d+3)/2} ‖∂^α f‖₁ + Σ_{|α| ≤ (d+1)/2} ‖∂^α g‖₁)

(`norm_kleinGordonSolution_le`), where the sums run over integer orders and are `W^{k,1}` norms
(`l1SobolevNorm`), so for even `d` they stop at `(d + 2)/2` and `d/2`. For `|t| < 1` the same holds
without the factor `|t|^{−d/2}` and with derivatives up to order `d`. Prove the API:
`kleinGordonSolution` is smooth, solves `(P + 1)u = 0` with data `(f, g)` and agrees with
`cos(t⟨D⟩)f + ⟨D⟩⁻¹sin(t⟨D⟩)g` on `L²`, and `l1SobolevNorm k f` is equivalent to
`Σ_{|α|≤k} ‖∂^α f‖₁`. The solution with mass `m > 0` is `u(mt, mx)`. Prove also the inhomogeneous
form: the solution of `(P + 1)u = F` with zero data is bounded at time `t` by
`∫_0^t (1 + t − s)^{−d/2} Σ_{|α|≤d} ‖∂^α F(s)‖₁ ds`.

See Hörmander, Theorem 7.2.1, (7.2.4)–(7.2.5), p. 146, for the kernel bound, where `κ` is `M₊`
and `−M` the arbitrary exponent `M₋`; Corollary 7.2.4, (7.2.11)–(7.2.12), p. 151, for the decay,
with the decomposition of the fundamental solution in Corollary 7.2.3, p. 151; and Lemma 7.8.1,
(7.8.2), p. 176, for the inhomogeneous form. The proof of (7.2.11) uses Corollary 7.2.3 with the
smallest integer `ν ≥ d/2`, the integer part of `(d + 1)/2`, which gives the orders above for even
`d` too. In `d = 3` see Klainerman, *Comm. Pure Appl. Math.* 38 (1985) 631–641, p. 633,
with `W^{3,1} × W^{2,1}` data; and Shatah, *Comm. Pure Appl. Math.* 38 (1985), p. 693, with the
spaces of p. 692.

Route (Hörmander): split the solution into the half-waves `e^{±it⟨D⟩}`. The phase `t⟨ξ⟩ + ⟨x, ξ⟩`
has a nondegenerate Hessian in all `d` directions, because the hyperboloid `τ = ⟨ξ⟩` has
nonvanishing Gaussian curvature. Symbol-type stationary-phase bounds, reduced to one variable by
Proposition 7.2.2, p. 150, give the kernel bound. The identity
`⟨ξ⟩⁻¹ = Σ_{|α| ≤ ν} c_α⟨ξ⟩^{−1−2ν}ξ^{2α}` puts `ν` derivatives on `g` and leaves symbols of order
at most `−1 − ν`; multiplied by `⟨ξ⟩` and used with `ν + 1`, it does the same for `f` (Corollary
7.2.3).

**Checks.**

- `d = 3`: the derivative counts are `(d + 3)/2 = 3` on `f` and `(d + 1)/2 = 2` on `g`, Klainerman's
  `W^{3,1} × W^{2,1}`. For even `d`, `ν = d/2` uses the kernel bound at `N = −(d + 2)/2`, where
  `κ = 0` and the bound is exactly `C(|t| + |x|)^{−d/2}`.
- As `N` increases to the excluded value `−(d + 1)/2`, the exponent `N + 1` tends to `−(d − 1)/2`,
  the decay rate of the wave equation.
- Mass scaling: if `(P + 1)u = 0`, then `u_m(t, x) = u(mt, mx)` has `Pu_m = m²(Pu)(mt, mx)`, so
  `(P + m²)u_m = 0`.
- The rate `|t|^{−d/2}` beats the wave rate `|t|^{−(d−1)/2}` by `|t|^{−1/2}`, the gain from the
  curvature of the hyperboloid in the radial direction, where the light cone is flat.

*Needs:* Mathlib's Fourier transform of functions and `iteratedFDeriv`.

### 8.2 Quadratic nonlinearities in three dimensions

Let `d = 3` and let `F(u, ∂u, ∂²u)` be smooth, vanish to second order at `0`, and be linear in
`∂²u`. Prove: for `f, g ∈ C_c^∞(E)` the equation `(P + 1)u = F(u, ∂u, ∂²u)` with data `(εf, εg)`
has a global smooth solution for every small `ε > 0`. The semilinear case `F(u, ∂u)` is
`exists_isClassicalSolution_one_of_quadratic`. The proof works for every `d ≥ 3`, and by
normal forms also for Schwartz data.

See Klainerman, *Comm. Pure Appl. Math.* 38 (1985) 631–641, Theorem, p. 631, with the precise
smallness (I.V.P.′), (1.5), p. 632, and decay `t^{−5/4}`; Shatah, Theorem 1, p. 693, for `d ≥ 3`
and data in `X ∩ Z` (p. 692), not necessarily compactly supported; and Hörmander, Theorem 7.7.1,
p. 175 (compactly supported data, `d ≥ 3`) and Theorem 7.8.7, p. 183 (Shatah's method, Schwartz
data). Klainerman's proof is written for nonlinearities linear in `∂²u` with lower-order part
`Σ f^a(u, ∂u)∂_a u` ((3.1), p. 638); Hörmander's Theorems 7.7.1 and 7.8.7 cover general `F(u, ∂u)`.
Shatah prints `Z = W^{n+a+2,1} ⊕ W^{n+a+1,a}` (p. 692), where the second space is `W^{n+a+1,1}`.

Route. Vector fields (Klainerman): only the translations and the `Ω_ab` commute with `P + 1`
(§6.1). In hyperbolic coordinates inside the light cone, `v = ρ^{3/2}u` solves an ordinary
differential equation in the hyperbolic time `ρ`, which gives the decay of §8.1 for the
inhomogeneous problem. Normal forms (Shatah): a quadratic change of unknown `v = u + B(u, u)`
removes the quadratic terms, which is possible because the Klein–Gordon equation has no quadratic
resonances. The remainder is cubic, and the decay `(1 + t)^{−3/2}` of §8.1 is integrable.

**Checks.**

- No quadratic resonances: with the scale-free bracket `⟨ξ⟩ = (1 + |ξ|²)^{1/2}`, whose value at
  `2πξ` is the bracket of §8.1 at `ξ`,
  `(⟨ξ⟩ + ⟨η⟩)² − ⟨ξ + η⟩² = 1 + 2(⟨ξ⟩⟨η⟩ − ξ·η) ≥ 1`, so `⟨ξ + η⟩ ≠ ⟨ξ⟩ + ⟨η⟩`, and the same
  inequality excludes the other combinations of signs. For the wave equation `|ξ + η| = |ξ| + |η|`
  for parallel `ξ, η`, the resonance that §6.4 compensates by the null condition.
- `∫_0^∞ (1 + t)^{−3/2} dt = 2 < ∞`, the integrability that closes the normal-form argument in
  `d = 3`.

*Needs:* §6.1, §8.1, §2.4.

### Examples

The acceptance examples of this layer are the derivative counts in `d = 3`, the mass scaling, and
the absence of quadratic resonances.

### Dependencies

§2.4 and §6.1. §9.4 consumes §8.1.

## Layer 9: the Morawetz estimate in every dimension, decay and scattering

Throughout this layer `μ = 1` and `d ≥ 3`, and `p_conf = (d + 3)/(d − 1)` is the conformal power
(Conventions).

### 9.1 The Morawetz estimate in every dimension

Let `1 < p ≤ p*` and `m ≥ 0`. Prove that a solution of §1.1 on `[0, T)` satisfies

    ∫_0^T ∫_E |u|^{p+1}/|x| dx dt ≤ (4(p + 1)/((d − 1)(p − 1))) E(u)

(`lintegral_rpow_div_norm_le_of_three_le_finrank`). In `d = 3` the constant is `2(p + 1)/(p − 1)`,
the bound of §4.1.

See Ginibre–Velo, *Comm. Math. Phys.* 123 (1989), Lemma 4.3, (4.30)–(4.31), p. 564. For `n ≥ 3`,
under their (A1b) with `2/(n − 2) < p − 1 < 4/(n − 2)` ((3.30), p. 554) and (A2) (p. 556),
finite-energy solutions satisfy
`∫_s^t dτ ∫ g₁W₁(φ) dx ≤ Re{⟨φ̇(s), (xg·∇ + ∇·xg)φ(s)⟩ − ⟨φ̇(t), (xg·∇ + ∇·xg)φ(t)⟩}`, with the
bounded weight `g = (1 + |x|²)^{−1/2}`, `g₁ = ∇·(xg)`, `(n − 1)g ≤ g₁ ≤ ng`, and
`W₁(z) = z̄f(z) − V(z)`. Ginibre and Velo treat the massless equation, with `f′(0) = 0` in (A1), p.
545; for `f(z) = |z|^{p−1}z` their potential is `V(z) = 2|z|^{p+1}/(p + 1)`, twice ours, and
`W₁(z) = ((p − 1)/(p + 1))|z|^{p+1}`. Adding `m²z` to `f` adds `m²|z|²` to `V` and leaves `W₁`
unchanged, so the identity extends to `m ≥ 0`. Ginibre–Soffer–Velo, Proposition 4.1, p. 125, proved
on pp. 125–127, is the same inequality at `p = p*`, and Morawetz–Strauss, Lemma 2, p. 4, is the case
`d = 3`, `p = 3`, `m > 0` (§9.4). The weight `1/|x|`, the powers `1 < p ≤ d/(d − 2)`, the mass and
the constant are this roadmap's own.

Route (Ginibre–Velo). For `a > 0` put `g_a = (|x|² + a²)^{−1/2}`; Ginibre and Velo's computation is
unchanged with `g_a` in place of `g`. Mollify `u` in `x` by `h_j ∗`, as in §3.2. The mollified
functions satisfy the identity of Ginibre–Soffer–Velo, (4.4), p. 125: the left side above, the two
boundary terms, a term with a sign, which is dropped (p. 126), and the commutator
`∫∫ Re⟨|h_j ∗ u|^{p−1}(h_j ∗ u) − h_j ∗ (|u|^{p−1}u), (xg_a·∇ + ∇·xg_a)(h_j ∗ u)⟩`. As `j → ∞` the
commutator tends to `0`. For `p ≤ d/(d − 2)` this holds because `|u|^p ∈ L^∞(0, T′; L²)` by
`H¹ ⊆ L^{2p}` (IncompressibleFluids §3.1). Above `d/(d − 2)` it holds by the space-time
integrability of the contraction spaces of §2.1–§2.2, which contain every solution of §1.1 by
uniqueness (Ginibre–Soffer–Velo, p. 126, and the proof of Ginibre–Velo's Lemma 4.3). For `d ≥ 7` and
`p > d/(d − 3)`, `|u|^p` need not lie in `L¹L²`, and the commutator is paired in the dual Besov
norms of §2.1 (Ginibre–Velo, *Comm. Math. Phys.* 123, (4.34), p. 565). Then let `a → 0`. On the left
`g₁ → (d − 1)/|x|`, and Fatou's lemma applies. On the right `xg_a·∇u → ∂_r u` and
`g₁u → (d − 1)u/|x|` in `L²`, dominated by `|∇u|` and `d|u|/|x|` (Hardy's inequality, Checks). The
right side becomes `Re{⟨v(0), 2Mu(0)⟩ − ⟨v(T′), 2Mu(T′)⟩}` with `M = ∂_r + (d − 1)/(2|x|)`. Each of
its terms is at most `‖v‖₂² + ‖Mu‖₂² ≤ ‖v‖₂² + ‖∂_r u‖₂² ≤ 2E(u)`, by the identity in the Checks,
the conservation of energy (§3.1) and `m ≥ 0`. So
`(d − 1)((p − 1)/(p + 1))∫_0^{T′}∫_E |u|^{p+1}/|x| ≤ 4E(u)`; let `T′ ↑ T`.

**Checks.**

- `d = 3`: `4(p + 1)/(2(p − 1)) = 2(p + 1)/(p − 1)`, the constant of §4.1, whose multiplier
  `2|x|⁻¹(x·∇u + u)` is `2Mu`.
- The boundary terms: for `u ∈ C_c^∞(E)`, polar coordinates give
  `∫ Re(ū ∂_r u)/|x| dx = −((d − 2)/2)∫|u|²/|x|² dx`, from
  `∫_0^∞ ∂_r(|u|²) r^{d−2} dr = −(d − 2)∫_0^∞ |u|² r^{d−3} dr`. Hence
  `‖Mu‖₂² = ‖∂_r u‖₂² − ((d − 1)(d − 3)/4)∫|u|²/|x|² ≤ ‖∂_r u‖₂²`, which is §4.1's identity at
  `d = 3`. With the Cauchy–Schwarz inequality the same formula gives Hardy's inequality
  `∫|u|²/|x|² ≤ (4/(d − 2)²)‖∂_r u‖₂²`.
- The weight: `g₁ = ((d − 1)|x|² + da²)/(|x|² + a²)^{3/2}` lies between `(d − 1)g_a` and `d·g_a` and
  tends to `(d − 1)/|x|` as `a → 0`.
- Scaling (`m = 0`): under `u_λ(t, x) = λ^{2/(p−1)}u(λt, λx)` both sides acquire the factor
  `λ^{2+4/(p−1)−d}`, which is `λ^{(5−p)/(p−1)}` in `d = 3`, as in §4.1.

*Needs:* §1.1, §2.1–§2.2, §3.1–§3.2, §4.1; IncompressibleFluids §3.1; Mathlib's polar
coordinates, integration by parts on `E` and Fatou's lemma (`MeasureTheory.lintegral_liminf_le`).

### 9.2 The conformal charge and decay

Let `m = 0` and `p_conf ≤ p < p*`. Data `(f, g)` lie in `Σ` when `f ∈ H¹`, `|x|∇f ∈ L²`, `g ∈ L²`
and `|x|g ∈ L²`; Schwartz data do. With `x̂ = x/|x|`, `u = u(t)` and `v = v(t)`, the **conformal
charge** of a solution is

    Q(t) = ‖xv + t∇u‖₂² + ‖t x̂v + |x|∇u + (d − 1)x̂u‖₂² + (2/(p + 1)) ∫_E (t² + |x|²)|u|^{p+1} dx.

Prove, for data in `Σ` and the global solution of §3.3:
- the **conformal law**: `Q(t) = Q(0) + 2∫_0^t s ∫_E W(u(s)) dx ds` with
  `W(z) = ((d + 3 − (d − 1)p)/(p + 1))|z|^{p+1}`, so that `Q` is nonincreasing, and constant at
  `p = p_conf`;
- the **decay**: `‖u(t)‖_l ≤ C t^{−(d−1)(1/2−1/l)}` for `t ≥ 1` and `2 ≤ l ≤ 2*`, with `C`
  depending on the data (`eLpNorm_le_of_conformalPower_le`, for Schwartz data).

See Ginibre–Velo, *Ann. Inst. H. Poincaré Phys. Théor.* 47 (1987) 221–261 (I): the conservation law
(2.3)–(2.7), p. 228, with `W = (n + 1)V − (n − 1)Re(φ̄f(φ))` in (2.5); the charge `Q = Q₀ + Q₁`,
(2.8)–(2.9), its form (2.14) and the space `Σ`, (2.10)–(2.13), p. 229; Proposition 2.3,
(2.31)–(2.32), p. 234, for their solutions; Proposition 3.3, (3.41), p. 246, the weighted bounds;
and Proposition 4.1, p. 249. That proposition takes `n ≥ 2`, (A.1), (A.2) and (A.4) with
`p₁ ≥ 1 + 4/(n − 1)`, and data in `Σ`: then `Q₀` is bounded, and for `n ≥ 3` the weighted bound
(4.2) holds for `2 ≤ l ≤ 2*`; the decay follows from it. The abstract, p. 221, states the decay for
the power `λ|φ|^{p−1}φ`, `λ > 0`, `4/(n − 1) ≤ p − 1 < 4/(n − 2)`. Their `Q₁ = ∫(t² + |x|²)V`
carries their potential `V = 2|z|^{p+1}/(p + 1)`, which gives the last term of `Q` above. On pp.
223–224 they explain how such decay bears on asymptotic completeness in the energy space; they state
no scattering theorem for a single power, and neither do Ginibre and Velo in *Comm. Math. Phys.* 123
(§9.3). Part II, ibid. 263–276, abstract, p. 263, has the decay below the conformal power for
`n = 3, 4` and `p₂(n) < p`, with `p₂(3) ≈ 2.686` and `p₂(4) ≈ 2.165`.

Route (Ginibre–Velo). Regularize the interaction as in §3.1, together with a spatial cut-off
((2.15), p. 229), which finite speed of propagation (§3.2) makes harmless. The regularized solutions
satisfy the law, by the current identity `∂_μJ^μ = 2a^λx_λW` of (2.3)–(2.4) with `a = (1, 0, …, 0)`;
then remove the regularizations. For `p ≥ p_conf`, `W ≤ 0`, so `Q(t) ≤ Q(0)`. The first two terms
of `Q` are then weighted `L²` bounds on `∇u` and `v`, and Proposition 3.3 turns them, with the
energy, into the decay.

**Checks.**

- `W` for the power: with `V = 2|z|^{p+1}/(p + 1)` and `f(z) = |z|^{p−1}z`,
  `(d + 1)V − (d − 1)Re(z̄f(z)) = (2(d + 1)/(p + 1) − (d − 1))|z|^{p+1}`, which is
  `((d + 3 − (d − 1)p)/(p + 1))|z|^{p+1}`, nonpositive exactly when `p ≥ p_conf`.
- (2.14) is (2.8): expanding the second square, `2(d − 1)Re⟨|x|∇u, x̂u⟩ = (d − 1)∫x·∇|u|²` equals
  `−d(d − 1)‖u‖₂²`, which with `(d − 1)²‖u‖₂²` leaves `−(d − 1)‖u‖₂²`.
- The coefficient of `t²` in `Q(t)` is `‖v‖₂² + ‖∇u‖₂² + (2/(p + 1))∫|u|^{p+1} = 2E(u)`.
- The rate is `(d − 1)/d` at `l = 2*` and `0` at `l = 2`: `‖u(t)‖₂` stays bounded.
- `p_conf < p*`: `(d + 3)(d − 2) < (d + 2)(d − 1)` is `−6 < −2`.

*Needs:* §1.1, §3.1–§3.3; PDE §1.4.

### 9.3 Scattering in the energy space for two-power interactions

Let `m = 0` and replace the power by Ginibre and Velo's interaction `f(z) = z h(|z|)`, where
`h ≥ 0` is continuous on `[0, ∞)` and smooth on `(0, ∞)`, `h(s) = λ₁s^{p₁−1}` for `0 ≤ s ≤ a` and
`h(s) = λ₂s^{p₂−1}` for `s ≥ 1/a`, with `0 < a < 1`; let `V(z) = 2∫_0^{|z|} s h(s) ds`. The energy
space is `Ḣ¹ × L²`, realized as Ginibre–Velo's `X_e = (L^{2*} ∩ Ḣ¹) ⊕ L²`. A solution on an
interval `I` is, as for Ginibre and Velo, a solution of their integral equation (2.33), p. 546,
Duhamel's formula from a time `t₀ ∈ I` or `t₀ = ±∞` with a free wave of finite energy, in their
space `𝒳₀(I)` of (3.11), p. 551; it is continuous into `X_e` (Proposition 2.3, p. 547). Prove:
- for `d ≥ 3` and `0 ≤ p₂ − 1 < 4/(d − 2) ≤ p₁ − 1`: data small in `X_e` have unique global
  solutions, as at the critical power in §3.4, and the wave operators are bijections between
  neighbourhoods of `0`; for all data the wave operators `Ω_±`, which send the scattering data of
  §1.3 to the solution, exist on `X_e` and are injective and bounded, with bounded inverses;
- for `d ≥ 4`, `0 ≤ p₂ − 1 < 4/(d − 2) < p₁ − 1`, and
  `|z|²h(|z|) − V(z) ≥ C min(|z|^{p₄+1}, |z|^{p₅+1})` for some `C > 0` and `1 < p₄ ≤ p₅`: every
  finite-energy solution scatters, that is, `Ω_±` are onto `X_e` (asymptotic completeness).

See Ginibre–Velo, *Comm. Math. Phys.* 123 (1989): the abstract, p. 535; the model (1.5)–(1.6)
with (1.7) and (1.8), p. 537; `X_e`, (2.1), p. 539; (A1), p. 545, which the model satisfies for
`p₁` and for `p₂`; Proposition 3.3, p. 553, small data at `p − 1 = 4/(n − 2)`; (A2), p. 556;
Proposition 3.7, p. 558, the wave operators for `n ≥ 3` under (A1b) at `p − 1 = 4/(n − 2)` and at
some `p₂` below it, with (A2) and `V ≥ 0`; (A3), (4.42), p. 566, the last hypothesis above; and
Proposition 4.2, p. 568, asymptotic completeness for `n ≥ 4` under (A1b) at `p₁` and `p₂` with
(4.48), p. 567, (A2) with `V ≥ 0` and (A3). The paper says on p. 537 that its argument does not
cover a single power: the construction at infinity needs the critical behaviour at small
amplitudes, and the continuation to all times needs a subcritical one at large amplitudes.

Route (Ginibre–Velo). A contraction near `t = ±∞` at the critical value of `p` solves the problem
there for data of finite energy (Proposition 3.1, and Proposition 3.3 for small data). Energy
conservation with `V ≥ 0` continues the solutions to all times on intervals of fixed length
(Proposition 3.7). For asymptotic completeness, the Morawetz inequality of Lemma 4.3 (§9.1) with
(A3), and a norm in which free waves decay integrably in time, which exists only for `d ≥ 4`
(p. 537), give the space-time bounds that make every finite-energy solution dispersive (Lemma
4.7, Proposition 4.2).

**Checks.**

- (A1)(a) at `p − 1 = 4/(d − 2)`, `|f′(z)| ≤ C|z|^{4/(d−2)}`, holds for the model when
  `p₂ − 1 ≤ 4/(d − 2) ≤ p₁ − 1`: `|z|^{p₁−1} ≤ |z|^{4/(d−2)}` for `|z| ≤ 1` and
  `|z|^{p₂−1} ≤ |z|^{4/(d−2)}` for `|z| ≥ 1`.
- For a pure power `h(s) = λs^{p−1}`, `V(z) = 2λ|z|^{p+1}/(p + 1)` and
  `|z|²h(|z|) − V(z) = λ((p − 1)/(p + 1))|z|^{p+1}`, the `W₁` of §9.1.

*Needs:* §1.3, §3.4, §9.1; PDE §7.2, §8.3.

### 9.4 The cubic Klein–Gordon equation in three dimensions

Let `d = 3`, `m > 0` and `p = 3`, with real solutions; for smooth data they are the classical
solutions of §2.4. With the energy norm `‖u(t)‖_e² = ∫(u_t² + |∇u|² + m²u²) dx`, the `F`-norm of
a function of space-time is
`‖u‖_F² = sup_t ‖u(t)‖_e² + sup_{t,x} |u(t, x)|² + ∫_{−∞}^{∞} sup_x |u(t, x)|² dt`. Let `𝔉₁` be
the space of free Klein–Gordon solutions whose data `(f, g)` have `∂^αf ∈ L¹` for `|α| = 3`,
`∂^αf ∈ L²` for `|α| = 2`, `∂^αg ∈ L¹` for `|α| = 2` and `∂^αg ∈ L²` for `|α| = 1`, and let `𝔉` be
its completion in the `F`-norm. Let `u` be the global solution of §3.3 (`p = 3 < p* = 5`),
extended to `t < 0` by time reversal (Conventions), whose data agree at `t = 0` with those of a
free solution `u₀ ∈ 𝔉`. Prove:
- `u(t) → 0` uniformly as `|t| → ∞`, `u` has finite `F`-norm, and there are free solutions `u_±`
  with `u − u_± → 0` in the energy norm as `t → ±∞`;
- the scattering operator `S: u_− ↦ u_+` is defined on all of `𝔉` and is a homeomorphism of `𝔉`
  onto `𝔉`;
- if `u₀ ∈ 𝔉₁`, then `|u(t, x)| ≤ C|t|^{−3/2}` for `|t| ≥ 1`.

See Morawetz–Strauss, *Comm. Pure Appl. Math.* 25 (1972): the equation
`u_tt − Δu + m²u + gu³ = 0` with `m > 0`, `g > 0`, (1), p. 1; the norms (3)–(4), `𝔉₁`, `𝔉` and
Theorems 1–3, p. 2; the integral equation (5) with the Riemann function, p. 2; Lemmas 1–2, p. 4.
Morawetz and Strauss credit `m = 0` to Strauss (their ref. [13], p. 1).

Route (Morawetz–Strauss). For data of compact support, which by §1.2 stay supported in a cone, the
Morawetz estimate (§4.1; their Lemma 2) makes `u⁴/|x|` integrable over space-time. It is improved to
`liminf ∫_{t−T}^{t}∫u⁴ dx ds = 0` as `|t| → ∞` (Lemma 3), and then to the uniform smallness of `u`
on long intervals (Lemma 4). With the uniform decay `t^{−3/2}` of free waves (Lemma 5; §8.1) and the
uniform boundedness of solutions (Lemma 6), the integral equation gives Theorem 1. Segal's iteration
constructs `u` from `u_−` (Lemma 11, p. 21), Lemma 10 (p. 19) puts `u_+` in `𝔉`, and the estimates
give the continuity of `S`. Theorem 3 follows from the uniform bound on the second derivatives of
`u` in `L²` (Lemma 12, p. 26).

**Checks.**

- Scaling: if `u` solves the equation with coupling `g > 0`, then `w = g^{1/2}u` solves it with
  `g = 1`, the case `μ = 1`, `p = 3` of `(NLW)`.
- Schwartz data give free solutions in `𝔉₁`.
- The rate `|t|^{−3/2}` is the free rate `|t|^{−d/2}` of §8.1 at `d = 3`.

*Needs:* §1.1–§1.2, §2.4, §3.3, §4.1, §8.1.

### Examples

The acceptance examples of this layer are the coefficient `W` of the conformal law and its sign,
the boundary identity behind the Morawetz estimate in every dimension, and the reduction of the
coupling `g` to `1` in §9.4.

### Dependencies

Layers 1–4 and §8.1; PDE §1.4, §7.2 and §8.3; IncompressibleFluids §3.1.

## Layer 10: blow-up below and at the Strauss exponent, and one space dimension

As in Layer 7, the nonlinearity of §10.1–§10.3 is the nonnegative power `|u|^p`, and
`γ_d(p) = (d − 1)p² − (d + 1)p − 2`, whose positive root is the Strauss exponent `p₀(d)` for
`d ≥ 2` (Conventions).

### 10.1 Energy solutions of `Pu = |u|^p`, test functions and representation formulas

A **solution of `Pu = |u|^p`** on `[0, T)` (`IsSourceSolution`) is a pair `(u, v)` with the first
property of §1.1 such that, for every Schwartz `φ` and `t ∈ [0, T)`,
`⟨φ, v(t)⟩ = ⟨φ, v(0)⟩ + ∫_0^t (⟨Δφ, u(s)⟩ + ∫ φ̄|u(s)|^p dx) ds`. Let `d ≥ 2` and `1 < p < p*`.
Prove:
- **local existence**: data in `H¹ × L²` have a maximal solution, unique among the solutions with
  the same data, with the blow-up alternative of §2.1; if the data vanish outside `B(0, R)`, then
  `u(t)` vanishes outside `B(0, R + t)`; real data give real solutions;
- **the functionals**: for such a solution with data vanishing outside `B(0, R)`,
  `F₀(t) = ∫u(t) dx` is `C²` with `F₀″(t) = ∫|u(t)|^p dx`; with `φ₁(x) = ∫_{S^{d−1}} e^{⟨x, ω⟩} dω`
  and `ψ₁(t, x) = e^{−t}φ₁(x)`, the function `F₁(t) = ∫u(t)ψ₁(t) dx` is `C²` with
  `F₁″ + 2F₁′ = ∫|u(t)|^pψ₁(t) dx`;
- **the test function**: `φ₁` is smooth, radial and positive, `Δφ₁ = φ₁`, so `Pψ₁ = 0`,
  `φ₁(x) = |S^{d−1}|c_d∫_{−1}^{1} e^{|x|s}(1 − s²)^{(d−3)/2} ds` with
  `c_d = Γ(d/2)/(√πΓ((d − 1)/2))`, and `c ≤ φ₁(x)(1 + |x|)^{(d−1)/2}e^{−|x|} ≤ C` with `c, C > 0`;
- **the ODE lemma**: if `F ∈ C²[a, b)`, `F(t) ≥ C₀(k + t)^r` and `F″(t) ≥ C₁(k + t)^{−q}F(t)^p`
  with `C₀, C₁, k > 0`, `p > 1`, `r ≥ 1` and `(p − 1)r > q − 2`, then `b < ∞`;
- **spherical means**: the spherical mean `f̃(x) = ⨍_{S^{d−1}} f(|x|ω) dω` is the average of
  `f ∘ R` over the rotations `R` of `E`, so it maps `C_c^∞(E)` and `C²(E)` to themselves and
  commutes with `Δ` (Darboux's identity); hence the spherical mean `ũ` of a real solution of
  `Pu = |u|^p`, of this section or classical, satisfies `Pũ ≥ |ũ|^p`, in distributions or
  pointwise, by Jensen's inequality;
- **the Radon transform**: for a unit vector `ω` and `f ∈ C_c²(E)`,
  `R(f)(ρ) = ∫_{⟨x, ω⟩ = ρ} f dS` satisfies `R(Δf) = ∂_ρ²R(f)`; for radial `f`,
  `R(f)(ρ) = |S^{d−2}|∫_{|ρ|}^∞ f(r)(r² − ρ²)^{(d−3)/2} r dr`, which does not depend on `ω`; hence a
  real radial `ũ` with `Pũ ≥ |ũ|^p` in distributions, vanishing outside `B(0, R + t)`, has
  `∂_t²R(ũ) − ∂_ρ²R(ũ) ≥ R(|ũ|^p)` in distributions on `(0, T) × ℝ`;
- **the fundamental solution**: for `F` smooth with compact support in `(0, ∞) × E` and a point
  `(t, x)` with `t > 0` near whose backward cone `{(s, y) : t − s = |x − y|}` the forcing `F`
  vanishes, the solution of `Pw = F` with zero data at `t = 0` has
  `w(t, x) = κ_d∫∫_{|x−y|<t−s} ((t − s)² − |x − y|²)^{−(d−1)/2}F(s, y) dy ds` with
  `κ_d = π^{(1−d)/2}/(2Γ((3 − d)/2))`, which is `0` for odd `d`. For `d = 2` this holds for every
  such `F`, without the condition near the cone (Poisson's formula, `κ₂ = 1/(2π)`), so `w ≥ 0` when
  `F ≥ 0`.

See Sideris, *J. Differential Equations* 52 (1984): Theorem 1, p. 381, for `n ≥ 2`, `f ∈ H¹` and
`g ∈ L²` vanishing outside `|x| < k`, and `1 ≤ p ≤ (n + 3)/(n − 1)`, a unique solution of the
integral equation in `C([0, T]; L^q)`, `q = 2(n + 1)/(n − 1)` (p. 380), vanishing for `|x| > k + t`;
(14)–(15), pp. 384–385, for `F₀`; and Lemma 4, p. 386, the ODE lemma, which Sideris says appeared
implicitly in Glassey, *Math. Z.* 177. Zhou, *Chin. Ann. Math. Ser. B* 28 (2007), Proposition 2.1,
p. 206, is Theorem 1 for `n ≥ 4`. Yordanov–Zhang, *J. Funct. Anal.* 231 (2006), introduce `φ₁`, `ψ₁`
and `F₁`, (2.2), p. 364, with the asymptotics of `φ₁` on p. 365, and assume solutions in
`C([0, T), H¹ × L²)`, whose local existence they take from Sideris (p. 363). They reduce to radial
solutions by Darboux's identity (p. 367) and use the Radon transform, (2.9)–(2.11), pp. 367–368.
Georgiev–Lindblad–Sogge, p. 1299, give the fundamental solution as
`(π^{(1−n)/2}/2)χ_+^{−(n−1)/2}(t² − |x|²)` with `χ_+^a(s) = s_+^a/Γ(a + 1)`, citing Hörmander's *The
Analysis of Linear Partial Differential Operators I*, Theorem 6.2.1; Glassey, *Math. Z.* 178, uses
Poisson's formula in the integral equation (5), p. 235.

Route. §2.1's contraction applies to the source `|u|^p`, which has the bounds of `|u|^{p−1}u` used
there; this is the roadmap's own route to the class `C(H¹) ∩ C¹(L²)` that Yordanov and Zhang assume.
The support follows from §3.2's argument applied to `u` and the zero solution. Real data give real
solutions by uniqueness, since `(ū, v̄)` solves the same equation with the conjugate data. For the
functionals, test the equation with functions equal to `1`, respectively `ψ₁`, near the support, and
integrate in time. For `φ₁`, differentiate under the integral, `Δe^{⟨x, ω⟩} = e^{⟨x, ω⟩}` for
`|ω| = 1`. The ODE lemma is Sideris's proof, p. 386. The formula for `φ₁` follows from the
polar-angle density of the sphere measure (SpecialFunctionsHigherSpheres §1.2), and substituting
`s = 1 − τ` gives the bounds from elementary bounds on `∫_0^2 e^{−|x|τ}(τ(2 − τ))^{(d−3)/2} dτ`. The
spherical mean is the rotation average by the image of the Haar measure of the rotation group on the
sphere (SpecialFunctionsHigherSpheres §1.2); `Δ` commutes with rotations, and Jensen's inequality
applies to the convex `s ↦ |s|^p`. For the Radon transform, `∂_ρ²R(f)` is the integral of the second
derivative of `f` along `ω`, and the tangential Laplacian integrates to `0` on each hyperplane; the
radial formula is the substitution `r² = ρ² + |z|²` on the hyperplane. The fundamental solution, by
a route that is the roadmap's own: the kernel `K(t, x) = (2π)^{−d}∫ e^{i⟨x, ξ⟩}sin(t|ξ|)/|ξ| dξ` of
`D⁻¹sin(tD)` vanishes for `|x| > t` (§1.2) and is smooth on `{|x| < t}`, where its phase has no
critical point; there it is radial, homogeneous of degree `1 − d` and solves `PK = 0`. The function
`(t² − |x|²)^{−(d−1)/2}` has the same properties, and the radial equation has, up to a factor, one
solution of this homogeneity bounded at `x = 0`. The factor is
`K(1, 0) = (2π)^{−d}|S^{d−1}|lim_{ε→0}∫_0^∞ e^{−εr}r^{d−2}sin r dr`, which is
`(2π)^{−d}|S^{d−1}|Γ(d − 1)sin((d − 1)π/2)` and equals `κ_d`. For `d = 2` Hadamard's descent from
Kirchhoff's formula (§2.4) gives Poisson's formula for every `F`.

**Checks.**

- `d = 3`: `φ₁(x) = 2π∫_{−1}^{1} e^{|x|s} ds = 4π sinh|x|/|x|`, and `Δφ₁ = |x|⁻¹∂_r²(|x|φ₁) = φ₁`.
  `d = 1`, where `S⁰ = {±1}` with counting measure: `φ₁(x) = 2cosh x`.
- The source has the bound `||a|^p − |b|^p| ≤ p(|a|^{p−1} + |b|^{p−1})|a − b|` of §2.1, by the mean
  value theorem applied to `s ↦ s^p` between `|a|` and `|b|`.
- `p₀(d) < (d + 3)/(d − 1) ≤ p*` for `d ≥ 3` (`< ∞ = p*` for `d = 2`), since
  `γ_d((d + 3)/(d − 1)) = 8/(d − 1) > 0` (Sideris, p. 384): the range of §10.2–§10.3 is
  energy-subcritical.
- With `r = 1` and `q = d(p − 1)` the lemma needs `(d − 1)(p − 1) < 2`: Kato's range without its
  endpoint `p = (d + 1)/(d − 1)`, which Kato's Lemma 2 (§7.2) includes.
- The Radon transform in `d = 3`: `|S¹| = 2π`, so `f = 1_{B(0,1)}` gives
  `R(f)(ρ) = 2π∫_{|ρ|}^1 r dr = π(1 − ρ²)`, the area of the slice.
- `P(t² − |x|²)^a = 2a(2a + d − 1)(t² − |x|²)^{a−1}`, which vanishes for `a = −(d − 1)/2`.
- The two values of `κ_d` agree: `κ₂ = 1/(2π)`; `κ₃ = 0`, Huygens' principle and the fundamental
  solution of §2.4 supported on the cone; `κ₄ = −1/(4π²)`, from `Γ(−1/2) = −2√π` and from
  `(2π)^{−4}·2π²·Γ(3)·sin(3π/2)`; `κ₆ = 3/(8π³)` both ways.

*Needs:* §1.1–§1.2, §2.1, §2.4, §3.2; SpecialFunctionsHigherSpheres §1.2; Mathlib's sphere measure
(`MeasureTheory.Measure.toSphere`).

### 10.2 Blow-up below the Strauss exponent

Let `d ≥ 2` and `1 < p < p₀(d)`. Prove: if `(f, g) ∈ H¹ × L²` are real, nonnegative, vanish outside
`B(0, R)` and are not both zero, then no solution of §10.1 with these data, vanishing outside the
cone `{|x| ≤ R + t}`, exists on `[0, ∞)` (`not_exists_isSourceSolution_of_lt_straussExponent`). By
§10.1 the maximal solution stops at a finite time.

See Sideris, Theorem 2, p. 384: for `n > 3` and Sideris's solutions (§10.1), smooth compactly
supported data with `∫|x|^{η−1}f > 0` and `∫|x|^η g > 0`, where `η = 0` for odd `n` and `η = 1/2`
for even `n`, blow up when `1 < p < p₀(n)`. See also Glassey, *Math. Z.* 177 (1981), Theorem 1, p.
324, for `n ≤ 3`, `C²` solutions and `∫f > 0`, `∫g > 0`, with Remarks 1–3, pp. 324–325, and John's
theorem (§7.1) for `d = 3`. These data conditions differ from the one here, which is Yordanov and
Zhang's (Theorem 1.1, p. 362). The route is their critical argument run below `p₀(d)`; they remark
(p. 363) that a lower bound with constant `K(t) ≥ 1` suffices in the subcritical case. Their
Lemma 2.2 holds for `t ≥ t₀ > 0` (p. 365), but (2.5′)–(2.6), p. 366, keep `t ≥ 0` with
`L₂ ≥ C(∫u₀φ₁)^p`, which is `0` when `f = 0`; starting at `t = 1`, as below, uses
`∫(f + g)φ₁ > 0` instead.

Route (Yordanov–Zhang, run from `t = 1`; this start is the roadmap's own). By §10.1 the solution is
real. `F₀″ ≥ 0` gives `F₀′(t) ≥ ∫g ≥ 0`. From `F₁″ + 2F₁′ ≥ 0`,
`F₁(t) ≥ ½(1 − e^{−2t})∫(f + g)φ₁ + e^{−2t}∫fφ₁`, so `F₁(t) ≥ ½(1 − e^{−2})∫(f + g)φ₁ > 0` for
`t ≥ 1`. Hölder's inequality on `B(0, t + R)`, with `p′ = p/(p − 1)` and
`∫_{|x|≤t+R} ψ₁(t)^{p′} dx ≤ Ce^{p′R}(t + R)^{(d−1)(1−p′/2)}`, gives
`F₀″(t) ≥ |F₁(t)|^p(∫ψ₁^{p′})^{1−p} ≥ c(t + R)^{a−2}` for `t ≥ 1`, with `a = d + 1 − (d − 1)p/2`.
Since `a > 1`, integrating twice gives `F₀(t) ≥ c′(t + R)^a` for `t ≥ T₁`. Jensen's inequality on
the ball gives `F₀″ ≥ K₁(t + R)^{−q}F₀^p` with `q = d(p − 1)`. The ODE lemma of §10.1 with `r = a`
then applies on `[T₁, ∞)`, because `(p − 1)a − (q − 2) = −γ_d(p)/2 > 0`.

**Checks.**

- `(p − 1)a − (q − 2) = −γ_d(p)/2`. In `d = 3`, `a = 4 − p` and `q − 2 = 3p − 5`, and
  `(p − 1)(4 − p) − (3p − 5) = −p² + 2p + 1`, positive exactly below `1 + √2`.
- `a > 1` exactly when `p < 2d/(d − 1)`, and `γ_d(2d/(d − 1)) = 2(d − 1) > 0` puts `2d/(d − 1)`
  above `p₀(d)`.
- `p₀(2) = (3 + √17)/2`, `p₀(3) = 1 + √2` and `p₀(4) = 2`; `γ_d(2) = 2(d − 4)`, so `p₀(d) < 2` for
  `d ≥ 5`.
- Kato's endpoint has `γ_d((d + 1)/(d − 1)) = −2 < 0` (§7.2): for nonnegative data §10.2 contains
  Kato's range.

*Needs:* §10.1; Mathlib's Hölder inequality (`MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`)
and Jensen's inequality (`ConvexOn.map_integral_le`).

### 10.3 Blow-up at the Strauss exponent

Let `p = p₀(d)`. Prove:
- for `d = 2` and `d = 3`: smooth compactly supported data with `∫g > 0` have no global `C²`
  solution of `Pu = |u|^p` (`not_exists_isClassicalSolution_of_straussExponent`);
- for `d ≥ 4`: the conclusion of §10.2 (`not_exists_isSourceSolution_of_straussExponent`).

See Schaeffer, *Proc. Roy. Soc. Edinburgh Sect. A* 101 (1985), Theorem 1, p. 32: for `d = 3` and
`p = 1 + √2`, no `u ∈ C²(ℝ³ × [0, ∞))` vanishing for `|x| ≥ t + k`, with `∫ ∂_t u(0, x) dx > 0`,
satisfies `Pu ≥ B₀|u|^p` on `ℝ³ × (0, ∞)`, for any `B₀ > 0`; and Theorem 2, p. 39, the same for
`d = 2` and `p = (3 + √17)/2`. Finite speed of propagation (§1.2) gives the support. See
Yordanov–Zhang, Theorem 1.1, p. 362, for nonnegative data, not both zero, and solutions in
`C([0, T), H¹ × L²)` vanishing outside `{|x| ≤ t + R}`; they prove it for `n ≥ 4` (p. 363) and
credit `n = 2, 3` to Schaeffer. Zhou 2007, Theorem 2.1, p. 206, is the case `n ≥ 4` for Sideris's
solutions and data condition (§10.2), with the lifespan bounded in terms of the data.

Route for `d ≥ 4` (Yordanov–Zhang). §10.2's steps give `F₀ ≥ K₀(t + R)^a` and
`F₀″ ≥ K₁(t + R)^{−q}F₀^p`. At `p = p₀(d)`, `(p − 1)a = q − 2`, and their Lemma 2.1 (p. 363, proved
on pp. 363–364 by rescaling and Sideris's lemma, the ODE lemma of §10.1) needs `K₀` above a constant
depending on `K₁`. Steps 3–4 (pp. 367–372) supply a factor `ln t`. The spherical mean of §10.1
reduces to radial `u`, and its Radon transform (§10.1; (2.9)–(2.11), pp. 367–368) satisfies a
one-dimensional wave inequality, which with d'Alembert's formula gives the lower bound (2.15) (p.
369). The operator `T` of (2.16) is bounded on `L^p(ℝ)` because `|Tf| ≤ 2M|f|` with the
Hardy–Littlewood maximal function `M` (2.17), p. 369; this is PDE §2.1 on `ℝ`, and Marcinkiewicz's
theorem is the alternative they mention on p. 370. The resulting lower bound for `∫|u|^p` carries
`ln t`, so `F₀ ≥ K(t)(t + R)^a` with `K(t) → ∞`, and Lemma 2.1 applies from a large time on.

Route for `d = 2, 3` (Schaeffer). The spherical mean of §10.1 reduces to radial `u`, and Duhamel's
formula with the positive fundamental solution (Kirchhoff's formula of §2.4 in `d = 3`, Poisson's
formula of §10.1 in `d = 2`) gives the integral inequalities (1.1)–(1.2) (Part A, p. 32). Lower
bounds on thin shells near the light cone, iterated, show that `∫|u(t)|^p dx` exceeds any multiple
of `t^{a−2}` for large `t` (`t^{2−p}` in `d = 3`). `G = ∫u` then satisfies the critical inequality
with an arbitrarily large constant (Parts B–E, pp. 32–36).

**Checks.**

- At `p = p₀(d)`, `(p − 1)a = q − 2`, the identity of §10.2 with `γ_d = 0`. In `d = 4`: `p = 2`,
  `a = 2`, `q = 4`.
- `|s|^{p₀(d)}` is `C²` for `d ≤ 4`, where `p₀(4) = 2` gives `s²`, and not `C²` for `d ≥ 5`, where
  `p₀(d) < 2`; so the targets for `d ≥ 5` must use the energy class, and `d = 4` uses it as
  Yordanov–Zhang and Zhou do.
- Step 3 uses `p ≤ 2`, true for `d ≥ 4`: `(d − 1) − (d − 1)p/2 ≥ 0` (p. 369).

*Needs:* §1.2, §2.4, §10.1–§10.2; PDE §2.1; Mathlib's Jensen inequality and sphere measure.

### 10.4 One space dimension

Let `d = 1`. Prove:
- **global theory**: for `μ = 1`, `m ≥ 0` and every `p > 1`, data in `H¹ × L²` have a unique global
  solution of §1.1, which conserves the energy, as in §3.1
  (`existsUnique_global_isNLWSolution_of_finrank_eq_one`);
- **blow-up for every power**: for every `q > 1`, a `C²` solution of `Pu = |u|^q` on `[0, T)` that
  vanishes outside `{|x| ≤ t + R}`, with `∫ ∂_t u(0, x) dx > 0`, or with `∫ ∂_t u(0, x) dx = 0` and
  `∫ u(0, x) dx ≠ 0`, has `T < ∞`. For the classical solutions of §2.4 with data supported in
  `[−R, R]`, finite speed of propagation (§1.2) gives the support condition, so smooth compactly
  supported data with `∫g > 0` have no global `C²` solution
  (`not_exists_isClassicalSolution_of_finrank_eq_one`).

See Cazenave–Haraux, *An Introduction to Semilinear Evolution Equations*, Chapter 6. They treat real
solutions of `u_tt − Δu + mu = g(u)` on an open `Ω ⊆ ℝ^N`, with (6.2)–(6.3) and (6.8), pp. 79–80, in
the setting of their Section 6.2, p. 82: `m > −λ` with `λ` the first eigenvalue (`0` on `ℝ^N`), and
`(N − 2)α < 2`, which holds for every `α` when `N = 1`. See Theorem 6.2.2 (local existence,
uniqueness, blow-up alternative) and Proposition 6.2.3 (conservation of energy, (6.19)), p. 83;
Remark 6.2.5, p. 83, for negative times; and Proposition 6.3.1, p. 84: `G(x) ≤ C|x|²` gives global
solutions. Their `m` is our `m²`. For the blow-up see Kato, the Theorem, p. 502: "If `n = 1`, `p₀`
may be any number greater than or equal to `p`". Glassey, *Math. Z.* 177, credits `n = 1` to Kato
(Remark 1, p. 324) and to Sideris's thesis (introduction, p. 324; ref. [8], p. 340).

Route for the global theory. Write the equation as `u_tt − u_xx + u = (1 − m²)u − |u|^{p−1}u`,
Cazenave and Haraux's form with mass `1` and `G(x) = (1 − m²)x²/2 − |x|^{p+1}/(p + 1) ≤ x²/2`;
Proposition 6.3.1 then applies for every `m ≥ 0`. For complex data run their argument, the
contraction of Theorem 6.2.2 in `C([0, T]; H¹ × L²)`, with `‖f‖_∞² ≤ ‖f‖₂‖f′‖₂`, which makes
`u ↦ |u|^{p−1}u` locally Lipschitz on `H¹(ℝ)`; the energy bounds `‖u(t)‖_{H¹} + ‖v(t)‖₂` on bounded
time intervals, as in §3.3. For uniqueness in the class of §1.1, the difference `w` of two
solutions solves `Pw = F` with `‖F(t)‖₂ ≤ C‖w(t)‖₂`, and the energy identity of PDE §8.3 with
Grönwall's inequality gives `w = 0`; §1.1's equivalence with Duhamel's formula holds in `d = 1`
with the same proof, the forcing being continuous into `L²`. This route for complex data and for
`m = 0` is the roadmap's own.

Route for the blow-up (Kato, as in §7.2): Jensen's inequality on the interval `|x| ≤ t + R` gives
`w″ ≥ (2(t + R))^{1−q}|w|^q` for `w(t) = ∫u(t, x) dx`, and `(d − 1)(q − 1) = 0 ≤ 2`, so Kato's
Lemma 2 applies for every `q > 1`.

**Checks.**

- Kato's condition `(d − 1)(q − 1) ≤ 2` holds for every `q` when `d = 1`.
- One-dimensional free waves do not decay: for data `(0, g)` with `g ≥ 0`, d'Alembert's formula
  gives `u(t, 0) = ½∫_{−t}^{t} g → ½∫g`.
- `G(x) = (1 − m²)x²/2 − |x|^{p+1}/(p + 1) ≤ x²/2` for every `m ≥ 0`.
- `‖f‖_∞² ≤ ‖f‖₂‖f′‖₂`: `|f(x)|² ≤ 2∫_{−∞}^{x}|ff′|` and `|f(x)|² ≤ 2∫_{x}^{∞}|ff′|`; adding,
  `|f(x)|² ≤ ∫|ff′| ≤ ‖f‖₂‖f′‖₂`.

*Needs:* §1.1–§1.2, §2.4, §3.1, §3.3, §7.2; PDE §8.3; Mathlib's Grönwall inequality and Jensen's
inequality.

### Examples

The acceptance examples of this layer are the Strauss exponents `(3 + √17)/2`, `1 + √2` and `2`
in dimensions 2–4, the identity `(p − 1)a − (q − 2) = −γ_d(p)/2`, the test function
`4π sinh|x|/|x|` in three dimensions, and the absence of decay of one-dimensional free waves.

### Dependencies

§1.1–§1.2, §2.1, §2.4, §3.1–§3.3 and §7.2; PDE §2.1 and §8.3; SpecialFunctionsHigherSpheres §1.2.

## Layer 11: small-data global existence above the Strauss exponent

The nonlinearity is `|u|^p` again. Layer 7 treats `d = 3` for classical solutions; this layer
treats `d = 2` and every `d ≥ 3` up to the conformal power. Above it, §2.3 gives global solutions
for data small in `Ḣ^{γ(p)} × Ḣ^{γ(p)−1}`, with `p ≤ (d + 1)/(d − 3)` when `d ≥ 4`.

### 11.1 Two dimensions

Let `d = 2` and `p > p₀(2) = (3 + √17)/2`. Prove: for `f, g ∈ C_c^∞(E)` the equation `Pu = |u|^p`
with data `(εf, εg)` has a global `C²` solution for every small `ε > 0`
(`exists_isClassicalSolution_of_straussExponent_lt`).

See Glassey, *Math. Z.* 178 (1981), (H1)–(H2), p. 235, and the Theorem, pp. 235–236. (H1) asks
`|F^{(j)}(s)| ≤ c|s|^{p−j}` for `|s| ≤ 1` and `j ≤ 3`, and (H2) data `f ∈ C₀⁵`, `g ∈ C₀⁴` vanishing
for `|x| > k`. For `p > (3 + √17)/2` there is `δ > 0`, depending only on `p` and `k`, such that
`‖g‖_{W^{1,1}} + ‖f‖_{W^{2,1}} < δ` gives a unique global `u ∈ C²(ℝ² × [0, ∞))` of
`u_tt − Δu = F(u)`.

Route (Glassey). Iterate the integral equation (5), p. 235, with the two-dimensional solution
operator of Poisson's formula (§10.1), whose iterates vanish outside the cone `{|x| ≤ t + k}`
(§1.2), in the weighted norm (11) with the weight `N` of (10), p. 236, which has a logarithm at
`p = 4`; Lemma 1, p. 236, bounds the free solution in that norm. The solution is needed on `ℝ × E`,
and this continuation is the roadmap's own: for `t < 0` put `u(t) = w(−t)`, with `w` Glassey's
solution for the data `(εf, −εg)`. The two pieces have the same `u`, `∂_t u` and
`∂_t²u = Δu + |u|^p` at `t = 0`, so `u` is `C²`, a classical solution in the sense of §2.4.

**Checks.**

- `p₀(2) = (3 + √17)/2 ≈ 3.56` is the positive root of `p² − 3p − 2`.
- `F(s) = |s|^p` satisfies (H1) for `p > 3`: `F^{(j)}(s) = p(p − 1)⋯(p − j + 1)|s|^{p−j}(sgn s)^j`
  is continuous for `j ≤ 3`.

*Needs:* §1.2, §2.4, §10.1.

### 11.2 Weighted Strichartz estimates

Let `d ≥ 2`, `2 ≤ q ≤ 2(d + 1)/(d − 1)`, `γ₁ < d(1/2 − 1/q) − 1/2` and `γ₂ > 1/q`. Prove: if `F` is
smooth with compact support in `[0, ∞) × E` and vanishes for `t − |x| ≤ 1`, the solution `w` of
`Pw = F` on `[0, ∞) × E` with zero data satisfies

    ‖(t² − |x|²)^{γ₁} w‖_{L^q([0, ∞) × E)} ≤ C ‖(t² − |x|²)^{γ₂} F‖_{L^{q/(q−1)}([0, ∞) × E)},

with `C` depending on `d`, `q`, `γ₁` and `γ₂`; `w` vanishes where `t − |x| < 1` (§1.2), so the
weights are positive on its support. By density, `F ↦ w` extends to every `F` that vanishes for
`t − |x| ≤ 1` with `(t² − |x|²)^{γ₂}F ∈ L^{q/(q−1)}`, and the extension satisfies
`∫∫_{t≥0} w(∂_t²φ − Δφ) dx dt = ∫∫_{t≥0} Fφ dx dt` for every smooth compactly supported `φ` on
`ℝ × E`, as the limit of the smooth solutions in `L¹_loc`.

Prove first four analytic inputs. In them, as in Georgiev–Lindblad–Sogge, the Fourier variable
`ξ` enters as `e^{i⟨x, ξ⟩}`, without the factor `2π` of the Conventions.
- **stationary phase on the sphere**: let `c(λ, θ)` be smooth on `[1, ∞) × S^{d−1}` with
  `|∂_λ^j∂_θ^β c| ≤ C_{jβ}λ^{−j}` in local coordinates `θ` of the sphere. Then for
  `1/2 ≤ |x| ≤ 3/2` and `λ ≥ 1`,
  `∫_{S^{d−1}} e^{iλ⟨x, θ⟩}c(λ, θ) dθ = λ^{−(d−1)/2}Σ_± e^{±iλ|x|}b_±(x, λ)` with
  `|∂_λ^j b_±(x, λ)| ≤ C_j λ^{−j}`, where `C_j` depends on `d` and finitely many `C_{jβ}`; if `c`
  does not depend on `λ`, moreover `|∂_λ^j b_±(x, λ)| ≤ C_j λ^{−j−1}` for `j ≥ 1`;
- **the kernel bound** (a stronger form of (2.3′), p. 1300): for `t > 0`, `|x| ≠ t` and real `y`,
  with `χ` smooth, radial, compactly supported and equal to `1` near `0`, the limit
  `K_y(t, x) = lim_{k→∞} ∫ e^{i⟨x, ξ⟩ + it|ξ|}|ξ|^{−(d+1)/2+iy}χ(2^{−k}ξ) dξ` exists, does not
  depend on `χ`, and `|y e^{−y²}K_y(t, x)| ≤ C(t + |x|)^{−(d−1)/2}` with `C` depending only on `d`;
- **the nondegenerate `L²` bound**: let `ψ(y, ξ)` be real and smooth on `U × (E ∖ {0})` for an
  open `U ⊆ E` and homogeneous of degree `1` in `ξ`, and let `a(y, ξ)` be smooth on
  `E × (E ∖ {0})`, vanish for `y` outside a compact `K ⊂ U`, and satisfy
  `|∂_y^α∂_ξ^β a| ≤ C_{αβ}|ξ|^{−|β|}`. If `|det(∂²ψ/∂y_j∂ξ_k)| ≥ c > 0` on the support of `a`, then
  `∫|∫ e^{iψ(y, ξ)}a(y, ξ)f(y) dy|² dξ ≤ C‖f‖₂²`, with `C` depending only on `d`, `c`, `K`, finitely
  many derivatives of `ψ` on `K × S^{d−1}` and finitely many `C_{αβ}`;
- **the degenerate `L²` bound** (Proposition 3.6, (3.9), p. 1312): there are `c₀, C > 0` such that
  for a unit vector `e`, `0 < δ < 1` and `f` vanishing where `|y| ∉ [1, 2]` or
  `|y/|y| − e| ≥ c₀δ^{1/2}`,
  `∫_{|ξ/|ξ| − e| ≥ δ^{1/2}} |∫ e^{i⟨y, ξ⟩ − i|y||ξ|}f(y) dy|² dξ ≤ Cδ^{−1}‖f‖₂²`.

See Georgiev–Lindblad–Sogge, *Amer. J. Math.* 119 (1997), Theorem 1.2, (1.7)–(1.8), p. 1293, with
Strichartz's estimate (1.9), p. 1293, and the time-shifted form (1.7′), p. 1294; the reduction to
(1.12)–(1.13), p. 1296; §2 (small times, Lorentz invariance), pp. 1298–1304, §3 (large times), pp.
1304–1315, and §4 (`L²` estimates), pp. 1315–1318; and Theorem 1.4, p. 1297, with a larger range
for radial forcing in odd `n`. They call (2.3′) a well-known stationary phase estimate (p. 1300),
take stationary phase on the sphere from Sogge's *Fourier Integrals in Classical Analysis*,
Theorem 1.2.1 (p. 1309), and take the nondegenerate bound from Hörmander's `L²` theorem for
Fourier integral operators, *Acta Math.* 127 (1971) (pp. 1301 and 1315). The proofs of these three
inputs below are the roadmap's own. Tataru, *Trans. Amer. Math. Soc.* 353 (2001), Theorem 5,
(38)–(39), p. 805, proves for `Pu = f` supported in the forward light cone
`‖(t² − |x|²)^a u‖_{L^p} ≲ ‖(t² − |x|²)^b f‖_{L^{p′}}` for `2 ≤ p ≤ 2(n + 1)/(n − 1)`, `b < 1/p`
and `a = b − 1 + ((n + 1)/2)(1/p′ − 1/p)`, except the two endpoints `(p, a, b) = (2, −1/2, 1/2)` and
`(2(n + 1)/(n − 1), 1/p, 1/p)`. Tataru derives it from the Strichartz estimate (23), p. 801, on
hyperbolic space.

Route (Georgiev–Lindblad–Sogge). By Stein's interpolation theorem for analytic families
(PseudodifferentialOperators §5.3; p. 1296) it suffices to prove the extreme cases (1.12), at
`q = 2(d + 1)/(d − 1)` with `γ₁ < (d − 1)/(2(d + 1)) < γ₂`, and (1.13), at `q = 2` with
`γ₁ = −γ₂`, `γ₂ > 1/2`. For (1.12) it suffices to bound `w` on dyadic strips `T/2 ≤ t ≤ T`, since
`t² − |x|² ≥ t` on the supports, and there to split `F = F¹ + F⁰`, with `F¹ = F` for `t ≥ T/10`
and `0` otherwise (p. 1301).

Near the axis, `|x| ≤ t/2`, the bound for any such forcing is Proposition 2.1, p. 1299, proved
after rescaling the strip to `1/2 ≤ t ≤ 1`. The fundamental solution of §10.1 with Hölder's
inequality removes the forcing at times `s ≤ 1/16`, where `t − s − |x − y| ≥ t/2 − 2s ≥ 1/8`.
Strichartz's estimate (PDE §8.3 in its square-function form, with the Littlewood–Paley
characterization of DispersiveHarmonicAnalysis §1.2) removes the forcing where
`s − |y| ≥ 1/32`, where the weights are bounded above and below. On the rest
`t − s + |x − y| ≥ 1/16`, and Stein's theorem interpolates between (2.3), from the kernel bound,
and (2.4′), p. 1301. Georgiev, Lindblad and Sogge cut at `s ≤ 1/8` and `s − |y| ≥ 1/8`. There
`t − s − |x − y|` can be as small as `O(T^{−2})`, so the fundamental solution is not bounded
uniformly in `T` as p. 1299 says, and on the rest `t − s` is not bounded below as p. 1300 says.
These cuts and the kernel bound in `t + |x|` are the roadmap's own.

For `w¹`, the dyadic decomposition in `t − |x|` ((2.5′)–(2.5″), p. 1302), Lemmas 2.2–2.3, p. 1302,
and the Lorentz invariance of `P` and of `t² − |x|²` (§1.3) reduce (2.5) to Proposition 2.1
(pp. 1302–1303). For `w⁰`, dyadic decompositions in `t − |x|` and in the time of the forcing,
rescaling and Hölder's inequality in time reduce (3.1) to (3.2) (pp. 1304–1306). The extreme cases
of (3.2) follow (p. 1306) from the fixed-time estimate `‖D⁻¹sin(tD)g‖_q ≤ C|t|^{−2/q}‖g‖_{q′}`,
which is Stein's theorem at `z = 1` between the kernel bound and Plancherel's theorem, and from
the size of the fundamental solution of §10.1 away from the cone. The remaining case is
Proposition 3.1, p. 1307, which interpolates between (3.4), from the kernel bound, and (3.5).
In (3.5) the low frequencies are bounded by Lemma 3.2, p. 1308, whose trace bound follows from
the trace lemma for the sphere (DispersiveHarmonicAnalysis §6.1) applied to each dyadic block of
frequencies; this use of the trace lemma is the roadmap's own, where Georgiev, Lindblad and Sogge
cite the Sobolev trace theorem. The high frequencies are bounded by Lemmas 3.3–3.5, pp.
1309–1311, with stationary phase on the sphere in Lemma 3.3, and by the degenerate bound for
small `δ` and the nondegenerate bound for `δ ≥ δ₁` (p. 1315). The `L²` estimate (1.13) follows
from (4.1), p. 1315, with Lemma 3.2 again (pp. 1315–1317).

Proofs of the inputs. Stationary phase on the sphere: away from `θ = ±x/|x|` the phase has no
critical point, and integration by parts on the sphere gives `O(λ^{−N})` with all `λ`-derivatives;
near `±x/|x|`, coordinates `u` in which `⟨x, θ⟩ = ±|x|(1 − |u|²/2)` turn the integral into
`∫ e^{∓iλ|x||u|²/2}A(λ, u) du` with `A` compactly supported in `u`, and Parseval's identity with the
Fourier transform of the Gaussian `e^{−b|u|²}`, `Re b > 0`, in the limit `Re b → 0`, writes it as a
constant times `(λ|x|)^{−(d−1)/2}∫ e^{±i|η|²/(2λ|x|)}Â(λ, η) dη`, whose `λ`-derivatives have the
bounds claimed. If `c` does not depend on `λ`, neither does `A`, and each `λ`-derivative falls on
`e^{±i|η|²/(2λ|x|)}` and brings a factor `|η|²/(2λ²|x|)`, which gives the extra `λ^{−1}`. The kernel
bound: for `|x| ≤ t/2` the gradient `x + tξ/|ξ|` of the phase has length at least `t/2`, and
integration by parts on each dyadic block `|ξ| ∼ 2^k` gives
`C_M(1 + |y|)^M 2^{k(d−1)/2}min(1, (2^k t)^{−M})`, whose sum over `k` is at most
`C(1 + |y|)^M t^{−(d−1)/2}`, and `t + |x| ≤ 3t/2`. For `|x| ≥ t/2`, where `t + |x| ≤ 3|x|`, polar
coordinates give `∫_0^∞ e^{itr}r^{(d−3)/2+iy}χ(2^{−k}r)(∫_{S^{d−1}} e^{ir⟨x, θ⟩} dθ) dr`; the part
`r|x| ≤ 1` is at most `C|x|^{−(d−1)/2}`, and on the rest stationary phase on the sphere with `c = 1`
leaves terms `|x|^{−(d−1)/2}∫_{1/|x|}^∞ e^{irμ}r^{−1+iy}χ(2^{−k}r)b(r|x|) dr` with `μ = t ± |x| ≠ 0`
and `|b′(λ)| ≤ Cλ^{−2}`. These are at most `C(1 + |y|)²/|y|` uniformly in `μ` and `k`: split at
`r = 1/|μ|`, integrate `r^{−1+iy} = ∂_r(r^{iy})/(iy)` by parts below it, where
`∫|∂_r(b(r|x|))| dr ≤ C`, and `e^{irμ}` above it. The factor `y e^{−y²}` absorbs the powers of
`1 + |y|` and `1/|y|`. The limit does not depend on `χ`: where two cut-offs differ, `|ξ| ∼ 2^k`, the
gradient `x + tξ/|ξ|` has length at least `||x| − t|`, and integration by parts makes the difference
`O(2^{−k})`. The nondegenerate bound: cut `ξ` into narrow cones; on each,
`|∇_y(ψ(y, ξ) − ψ(y, η))| ≥ c′|ξ − η|`, because `∂_ξ∇_yψ` is homogeneous of degree `0` and
invertible; integration by parts in `y` bounds the kernel of `TT*` by `C_N(1 + |ξ − η|)^{−N}`, and
Schur's test concludes. For (2.4′), with the phases `φ_±(y, ξ) = ⟨x − y, ξ⟩ ± (t − τ − |y|)|ξ|` (p.
1301) and the cuts above, which give `τ ≤ 1/32` and `|y| ≥ 1/32`, cut the symbol where `ξ/|ξ|` is
near `∓y/|y|`, where `det ∂²φ_±/∂y_j∂ξ_k = (−1)^d(1 ± ⟨y/|y|, ξ/|ξ|⟩)` vanishes: there `|∇_ξφ_±|` is
at least about `t − τ − |x| ≥ 1/4 − 1/32` for `|x| ≤ t/2`, and integration by parts in `ξ` leaves a
bounded kernel of compact support; on the rest Plancherel's theorem in `x` reduces (2.4′) to the
nondegenerate bound.

**Checks.**

- The extreme exponents: at `q = 2(d + 1)/(d − 1)`, `d(1/2 − 1/q) − 1/2 = (d − 1)/(2(d + 1)) = 1/q`,
  so (1.12) is (1.7)–(1.8) at that `q`; at `q = 2` the bounds are `γ₁ < −1/2` and `γ₂ > 1/2`.
- Tataru's exponents at `p = 2(n + 1)/(n − 1)`: `1/p′ − 1/p = 2/(n + 1)`, so `a = b`, and the
  excluded endpoint is `a = b = 1/p`.

*Needs:* §1.2–§1.3, §10.1; PseudodifferentialOperators §5.3; DispersiveHarmonicAnalysis §1.2,
§6.1; PDE §8.3; Mathlib's Fourier transform of the Gaussian
(`fourier_gaussian_innerProductSpace`).

### 11.3 Global weak solutions in every dimension `d ≥ 3`

A **weak solution** of `Pu = F(u)` on `[0, T)` with data `(f, g)` (`IsWeakSolution`) is a real
function `u` on `[0, T) × E` such that `u` and `F(u)` are locally integrable there and

    ∫∫_{t≥0} u (∂_t²φ − Δφ) dx dt = ∫∫_{t≥0} F(u) φ dx dt + ∫ g φ(0, ·) dx − ∫ f ∂_tφ(0, ·) dx

for every smooth compactly supported `φ` on `ℝ × E` whose support lies in `{t < T}`.

Let `d ≥ 3` and `p₀(d) < p ≤ (d + 3)/(d − 1)`, and let `F` be `C¹` with
`|F(u)| ≤ C|u|^p` and `|F′(u)| ≤ C|u|^{p−1}`; the model is `F(u) = |u|^p`. Prove: for real
`f, g ∈ C_c^∞(E)` there is `ε₀ > 0` such that for `0 < ε < ε₀` the equation `Pu = F(u)` with data
`(εf, εg)` has a global weak solution with `(1 + |t² − |x|²|)^γ u ∈ L^{p+1}([0, ∞) × E)` for some
`γ` with `1/(p(p + 1)) < γ < ((d − 1)p − (d + 1))/(2(p + 1))`, and no other weak solution that
vanishes outside `{|x| ≤ t + R}`, where `f` and `g` vanish outside `B(0, R)`, has this property for
that `γ`. In particular `u ∈ L^{p+1}([0, ∞) × E)`
(`exists_isWeakSolution_of_straussExponent_lt`, for the model).

See Georgiev–Lindblad–Sogge: the class (1.1) and the problem (1.2), p. 1291; Theorem 1.1,
(1.4)–(1.5), p. 1292; and the proof from Theorem 1.2 through the iteration Lemma 1.3, (1.10)–(1.11),
pp. 1294–1295. On p. 1292 they credit `d = 4` to Zhou (their ref. [26], p. 1319) and the cases
`d ≤ 8` and radial data to Lindblad–Sogge, *Amer. J. Math.* 118 (1996): Theorems 5.2–5.3, pp.
1097–1098, for `d = 3, 4` and `5 ≤ d ≤ 8` with `p < p_h = 1 + 4d/((d + 1)(d − 1))` ((5.8), p. 1097),
and at `p = p_h` existence in a weaker class (p. 1097), Theorem 5.9, p. 1104, for
`p_h < p ≤ p_conf`, and Theorem 5.1, pp. 1095–1096, for radial data in every `d ≥ 3`. Tataru,
Theorem 4 (a), p. 804, gives global solutions of `□u = u^α` ((33), p. 803; Tataru's `□` is `−P`, p.
795) for small compactly supported data in `H¹ × L²` when `α₀ < α ≤ (n + 3)/(n − 1)`, with `α₀` the
positive root of `ρα(α − 1) = α + 1`, `ρ = (n − 1)/2`. Tataru's Theorem 4 (b) gives at `α = α₀` a
lifespan of at least `exp(cε^{−(α−1)(α+1)/(3α+1)})`. For `p ≥ p_conf` see §2.3.

Route (Georgiev–Lindblad–Sogge). Put `u_{−1} = 0` and let `u_m` solve `Pu_m = F(u_{m−1})` with data
`(εf, εg)`; by §1.2 every `u_m` vanishes outside the cone `{|x| ≤ t + R}` when the data vanish
outside `B(0, R)`, so after a shift in time the forcing vanishes where `t − |x| ≤ 1`. Use the
estimate of §11.2 in its time-shifted form, with `q = p + 1`, `γ₁ = γ` and `γ₂ = pγ`, and Hölder's
inequality `‖W^{pγ}|u|^p‖_{L^{(p+1)/p}} = ‖W^γ u‖^p_{L^{p+1}}`, where `W` is the shifted weight. For
small `ε` they bound the weighted norms `A_m` of `u_m` by `2A₀` and halve the norms `B_m` of the
differences at each step (1.10). So `u_m` converges in `L^{p+1}` and `F(u_m)` in `L^{(p+1)/p}`,
and the limit is a weak solution with the weighted bound. Their difference estimate (p. 1295) gives
uniqueness among solutions with small weighted norms.

Uniqueness among all weak solutions vanishing outside the cone, by an argument that is the roadmap's
own. A weak solution `w` of `Pw = G` with zero data, with `w` and `G` locally integrable and
vanishing outside the cone, is the solution given by §11.2 in the shifted variables: pair it with
the solution `ψ` of `Pψ = φ` with zero data at a time beyond the support of `φ`, which is smooth
and, by §1.2, compactly supported in `x`. Given two weak solutions `u` and `v` with the data
`(εf, εg)`, both vanishing outside the cone and with finite weighted norms, choose
`0 = T₀ < … < T_N = ∞` so that their weighted norms on each `[T_k, T_{k+1}] × E` are at most `η`,
with `η` so small that §11.2 and Hölder's inequality give the factor `1/2` below. If `u = v` on
`[0, T_k]`, then on `[0, T_{k+1}]` the difference `u − v` is the solution with forcing
`1_{[T_k, T_{k+1}]}(F(u) − F(v))`, so its weighted norm `B_k` on `[T_k, T_{k+1}] × E` is at most
`B_k/2`; since `B_k < ∞`, `u = v` on `[0, T_{k+1}]`.

**Checks.**

- The range of `γ` is nonempty exactly when `p > p₀(d)`:
  `1/(p(p + 1)) < ((d − 1)p − (d + 1))/(2(p + 1))` is `2 < p((d − 1)p − (d + 1))`, that is
  `γ_d(p) > 0` (p. 1292).
- The exponents of §11.2: `q = p + 1 ≤ 2(d + 1)/(d − 1)` exactly when `p ≤ (d + 3)/(d − 1)`;
  `γ₂ = pγ > 1/q` is `γ > 1/(p(p + 1))`; and
  `γ₁ = γ < d(1/2 − 1/(p + 1)) − 1/2 = ((d − 1)p − (d + 1))/(2(p + 1))`.
- Tataru's `α₀`: `((n − 1)/2)α(α − 1) = α + 1` is `γ_n(α) = 0`.
- Since `γ > 0` and `1 + |t² − |x|²| ≥ 1`, the weighted bound gives `u ∈ L^{p+1}`. The zero function
  is not a weak solution for nonzero data, because the data terms stay in the identity.

*Needs:* §1.2, §11.2.

### Examples

The acceptance examples of this layer are the Strauss exponent `(3 + √17)/2` and the `C³`
regularity of `|s|^p` above it, the range of the weight exponent, nonempty exactly above `p₀(d)`,
and the match of Tataru's exponent with the Strauss polynomial.

### Dependencies

§1.2–§1.3, §2.4 and §10.1; PseudodifferentialOperators §5.3; DispersiveHarmonicAnalysis §1.2 and
§6.1; PDE §8.3.

## Downstream consumers

The roadmap is the Cauchy theory that the large-data and geometric theory of wave equations
starts from.

- The theory of the focusing energy-critical equation (profile decompositions, the Kenig–Merle
  method, ground states) uses the critical local theory of §2.2, the small-data theory of §3.4,
  finite speed of propagation (§1.2, §3.2) and the scattering notion of §1.3.
- Wave maps, the Maxwell–Klein–Gordon and Yang–Mills equations use the vector fields and the
  Klainerman–Sobolev inequality of §6.1–§6.2 and the null condition of §6.4.
- Quasilinear wave equations and the stability of Minkowski space start from the small-data
  theory of Layer 6.
- The large-data theory between the conformal and the energy-critical powers starts from the
  Morawetz estimate and the conformal charge of §9.1–§9.2.
- Lifespan estimates and the Strauss problem in exterior domains and on curved backgrounds use the
  test functions and the ordinary differential inequality of §10.1 and the weighted estimates of
  §11.2.

## Scope and ownership

This roadmap owns:
- the energy solutions of `(NLW)`, maximal solutions and the blow-up alternative;
- the energy, its conservation, the local energy identity on cones and finite speed of propagation
  for the nonlinear equation;
- scaling, Lorentz invariance and the scattering profiles;
- local well-posedness in the energy space at subcritical and critical powers, Lindblad and
  Sogge's low-regularity theory, and classical local existence;
- global existence below the critical power and for small critical data;
- the Morawetz estimate, in every dimension `d ≥ 3` for `1 < p ≤ p*`;
- decay from the conformal charge at and above the conformal power, energy-space scattering for
  two-power interactions, and scattering for the cubic Klein–Gordon equation in `d = 3` for data
  in Morawetz and Strauss's space;
- the defocusing energy-critical theory: non-concentration, global regularity, global
  well-posedness and scattering in three dimensions;
- Klainerman's vector fields, the Klainerman–Sobolev inequality, small-data global existence in
  `d ≥ 4`, almost global existence in `d = 3`, and the null condition;
- John's and Kato's blow-up theorems and John's global existence above the Strauss exponent;
- the Strauss problem in every dimension `d ≥ 2`: blow-up below and at `p₀(d)`, with the spherical
  means, the Radon transform and the fundamental solution of §10.1; the weighted Strichartz
  estimates, with stationary phase on the sphere and the `L²` bounds for Fourier integral operators
  of §11.2; and small-data global existence above `p₀(d)`, classical in `d = 2` and weak in `d ≥ 3`
  up to the conformal power;
- the one-dimensional equation: unique global solutions of the defocusing equation in `H¹ × L²`
  and blow-up of `Pu = |u|^q` for every `q > 1`;
- the decay of free Klein–Gordon waves and small-data global existence for quadratic Klein–Gordon
  equations in `d = 3`.

- **PDE** owns the wave propagators with their dispersive and Strichartz estimates (§8.3), the
  Sobolev spaces (§1.3) and embeddings (§1.4), the Besov spaces (§7.2) and the Hardy–Littlewood
  maximal function (§2.1). Nothing of these is restated here. Layers 1–3, 5 and 9–11 consume them;
  §10.3 consumes the maximal function on `ℝ`.
- **SymmetricHyperbolicSystems** owns linear symmetric hyperbolic systems with classical solutions,
  their energy identity (§2.1) and finite propagation speed with the local energy inequality (§2.2),
  whose argument §1.2 applies to the difference of two solutions. Nonlinear systems and energy-class
  solutions are outside it.
- **DispersiveHarmonicAnalysis** owns the fractional derivatives (Layer 1) and the fractional chain
  rules (Layer 4) that §2.3 consumes, and oscillatory integrals with one-dimensional phases (Layer
  5). The Klein–Gordon decay of §8.1 needs an oscillatory-integral bound in `d` variables, which no
  roadmap supplies; the kernel bound of §8.1 is that target. It owns the Littlewood–Paley
  characterization (§1.2) and the trace lemma for the sphere (§6.1), which §11.2 consumes. No
  roadmap supplies the expansion on the sphere for amplitudes depending on the frequency, with
  symbol bounds on its coefficients, or the `L²` bounds for the Fourier integral operators of §11.2,
  nondegenerate (Hörmander) and degenerate; §11.2 states them as targets.
- **PseudodifferentialOperators** owns Stein's interpolation theorem for analytic families of
  operators (§5.3), which §11.2 consumes.
- **SpecialFunctionsHigherSpheres** owns the normalized sphere measure, the image of the Haar
  measure of the rotation group on the sphere and the polar-angle density (§1.2), which §10.1
  consumes.
- **IncompressibleFluids** owns the Gagliardo–Nirenberg inequality on `H¹` (§3.1, N8), consumed in
  §1.1, §2.1, §2.4, §3.1–§3.2 and §9.1.
- **CompressibleEulerEquations** owns the product and composition (Moser) estimates in the Sobolev
  spaces of integer order (§4.3), consumed in §2.4; none is restated here.
- **RelativisticQuantumFieldTheory** owns the causal Green operators of the linear Klein–Gordon
  equation (§1.1), and the local energy identity and finite propagation speed of the forced linear
  equation (§1.2). §1.2 here is the nonlinear statement for `C²` solutions. Its forcing depends on
  the difference of two solutions, so it does not consume the linear one.
- **LocalVariationalFieldTheory** owns the Lagrangian of the linear Klein–Gordon equation, which
  is not used here.
- **LorentzianGeometry** owns causal geometry on Lorentzian manifolds and leaves wave equations on
  them to other roadmaps. Every equation here is on Minkowski space, where §1.3 and §6.4 use only
  Lorentz boosts and null covectors.
- **NonlinearSchrodingerEquations** treats the Schrödinger equation; the two roadmaps share no
  declaration.
- Not part of this roadmap:
  - the focusing energy-critical theory: ground states, the Kenig–Merle threshold and profile
    decompositions;
  - large-data scattering for the defocusing power nonlinearity in `d ≥ 4`, and in every dimension
    below the energy-critical power (§9.3 treats two-power interactions); decay below the conformal
    power; and Klein–Gordon scattering beyond the cubic equation in `d = 3` (§9.4);
  - quasilinear equations beyond the small-data theory of Layer 6, wave maps, Yang–Mills and the
    Einstein equations;
  - null-form bilinear estimates and Fourier restriction norm spaces;
  - wave equations on curved backgrounds, in exterior domains and on tori;
  - lifespan estimates for small data at and below the Strauss exponent, and small-data global
    existence for `d ≥ 4` and `p > (d + 1)/(d − 3)`, outside the range of §2.3;
  - in one dimension, the focusing equation and the asymptotic behaviour of global solutions.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- The Fourier transform on `L²`, `MeasureTheory.Lp.fourierTransformₗᵢ`
  (`Mathlib/Analysis/Fourier/LpSpace.lean:51`), a linear isometric equivalence written `𝓕`. Used in
  §1.1 and §1.3.
- `TemperedDistribution.MemSobolev` (`Mathlib/Analysis/Distribution/Sobolev.lean:153`) with
  `TemperedDistribution.memSobolev_iff_exists_smulLeftCLM_fourier` (`:222`), the spaces `H^{s,2}`
  through the Fourier transform. Used in the Conventions.
- The Laplacian on Schwartz space, the instance `Laplacian 𝓢(E, F) 𝓢(E, F)`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean:191`) with the notation `Δ`
  (`Mathlib/Analysis/Distribution/DerivNotation.lean:270`), and `SchwartzMap.toLp`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean:1312`). Used in §1.1.
- The Laplacian of functions on `E`, `InnerProductSpace.instLaplacian`
  (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean:138`), with
  `InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis` (`:171`). Used in Layers 6–8.
- Grönwall's inequality `norm_le_gronwallBound_of_norm_deriv_right_le`
  (`Mathlib/Analysis/ODE/Gronwall.lean:134`). Used in §1.2, §2.4 and §10.4. Mathlib's divergence
  theorem, `MeasureTheory.integral_divergence_of_hasFDerivAt_off_countable`
  (`Mathlib/MeasureTheory/Integral/DivergenceTheorem.lean:267`), is for boxes; §1.2 uses smooth
  cut-offs of the cone with integration by parts instead.
- Integration by parts on `E`, `integral_bilinear_hasFDerivAt_right_eq_neg_left_of_integrable`
  (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean:179`), and polar coordinates,
  `MeasureTheory.Measure.measurePreserving_homeomorphUnitSphereProd`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:143`). Used in §1.2, §4.1, §5.1, §6.2 and
  §9.1.
- The measure on the unit sphere, `MeasureTheory.Measure.toSphere`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:52`). Used in §10.1 and §10.3.
- Jensen's inequality `ConvexOn.map_integral_le` (`Mathlib/Analysis/Convex/Integral.lean:196`).
  Used in §7.2 and §10.2–§10.4.
- Hölder's inequality `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`
  (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean:1232`). Used in §10.2.
- Fatou's lemma `MeasureTheory.lintegral_liminf_le`
  (`Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean:237`). Used in §9.1.
- The Fourier transform of the Gaussian on an inner product space,
  `fourier_gaussian_innerProductSpace`
  (`Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean:353`), for `Re b > 0`. Used in
  §11.2.
- `ContDiff`, `fderiv`, `iteratedFDeriv`, `HasCompactSupport`, the Fourier transform of
  functions, `MeasureTheory.eLpNorm`, and the Bochner and lower Lebesgue integrals.
- Mathlib has no wave propagator, no Strichartz estimate and no nonlinear evolution equation.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json`, Tau Ceti has no
wave equation and `Suggested.lean` imports no Tau Ceti module; the layers consume PDE §8.3 as a
roadmap target. On Tau Ceti `main` (revision `34bc930`) PDE §8.3 is realized by the declarations
below. The files are under `TauCeti/Analysis/PDE/Wave/`, and a name without a file is in the same
file as the name before it.

- `TauCeti.waveCosPropagator` (`Propagator.lean`) and `TauCeti.waveSinPropagator`:
  `cos(tD)` and `D⁻¹sin(tD)` on `L²(E, F)`, the Fourier multipliers `cos(2πt‖ξ‖)` and
  `sin(2πt‖ξ‖)/(2π‖ξ‖)`. Used in the Conventions, §1.3 and Layers 2–3.
- `TauCeti.waveDuhamelSolution` (`WeakSolution.lean`): Duhamel's formula on `L²`. It comes with
  the weak formulation for continuous forcing, `TauCeti.inner_waveDuhamelSolution`; the
  weak formulation for integrable forcing against `C²` cut-offs in time,
  `TauCeti.integral_deriv_deriv_mul_inner_waveDuhamelSolution_of_integrableOn`; and the
  characterization of Duhamel's formula by the weak formulation for continuous forcing,
  `TauCeti.eqOn_waveDuhamelSolution_iff` (`Uniqueness.lean`). Used in §1.1.
- `TauCeti.IsWaveSolutionOn` (`Energy.lean`), strong `L²` solutions of `Pu = G`, with energy
  conservation `TauCeti.IsWaveSolutionOn.norm_sq_sub_re_inner_eq`, energy uniqueness
  `TauCeti.IsWaveSolutionOn.eq_zero` and Duhamel's formula
  `TauCeti.IsWaveSolutionOn.eq_waveCosPropagator_add_waveSinPropagator_add_integral`. Used
  in §1.1, §3.1 and §10.4.
- `ContDiffBump.exists_eLpNorm_eLpNorm_waveDuhamelSolution_le_tsum_sq_rpow`
  (`DuhamelStrichartz.lean`): the forced Strichartz estimate on `[0, T]` at every
  wave-admissible pair with `2 < q < ∞`, `r < ∞`, in square-sum form, with forcing in a dual
  admissible space; and the homogeneous estimate
  `ContDiffBump.exists_eLpNorm_eLpNorm_waveCosPropagator_add_waveSinPropagator_le_tsum_sq_rpow`
  (`SobolevStrichartz.lean`). Used in §2.1–§2.2, §2.4, §3.4, Layer 5, §9.3 and §11.2.
- `TauCeti.waveCosPropagator_add_waveSinPropagator_dilateLp` (`Scaling.lean`): free waves
  conjugated by dilations. Used in §1.3.

At the pinned revision `2fd255d` Tau Ceti has the Hardy–Littlewood maximal function of PDE §2.1:
`TauCeti.maximalFunction` (`TauCeti/MeasureTheory/Integral/MaximalFunction.lean:125`), the centred
maximal function on a pseudometric space with a measure, and its strong-type bounds for an
additive Haar measure on a finite-dimensional space, `TauCeti.lintegral_rpow_maximalFunction_le`
(`:439`) and `TauCeti.eLpNorm_maximalFunction_le` (`:475`). Used in §10.3.

### From TauCetiRoadmap.PDE

- §1.3 (A3): `W^{k,2} = H^{k,2}`, consumed in the Conventions and applied to real and imaginary
  parts.
- §1.4 (A4): the Sobolev embeddings. `W^{1,2} ⊆ L^{2*}` for `d ≥ 3` is consumed in §1.1, §3.1, §3.4
  and §9.2; the iterated embeddings and Morrey's inequality in §2.4 and, on balls with the extension
  of §1.6, in §6.2.
- §2.1 (B8): the Hardy–Littlewood maximal function and its strong-type `(p, p)` bound, consumed
  in §10.3 on `ℝ`.
- §7.2 (X0.2): Besov spaces, consumed in §2.1–§2.3, §3.2, §3.4, §5.4 and §9.3.
- §8.3 (X1.3): the wave Strichartz estimates. They comprise the homogeneous `Ḣ^s` bounds at every
  admissible pair with `r < ∞` and the retarded bound with Littlewood–Paley summed forcing, with
  energy uniqueness and agreement with classical solutions. They are consumed in the Conventions,
  §1.1, Layers 2–3, Layer 5, §9.3, §10.4 and §11.2, through Tau Ceti.

### From TauCetiRoadmap.SymmetricHyperbolicSystems

- §2.2: finite propagation speed and the local energy inequality for classical solutions of linear
  symmetric hyperbolic systems, consumed in §1.2.

### From TauCetiRoadmap.IncompressibleFluids

- §3.1 (N8): the Gagliardo–Nirenberg inequality `‖u‖_q ≤ C(d, q)‖u‖₂^{1−θ}‖∇u‖₂^θ` on `H¹`, with
  `θ = d(1/2 − 1/q)`, for `2 ≤ q ≤ 2d/(d − 2)` when `d ≥ 3` and `2 ≤ q < ∞` when `d = 2`, consumed
  in §1.1, §2.1, §2.4, §3.1–§3.2 and §9.1, applied to real and imaginary parts.

### From TauCetiRoadmap.CompressibleEulerEquations

- §4.3, at `Λ = 0`, for integer `k`: the product estimate
  `‖∂^α(fg)‖₂ ≤ C(‖f‖_∞‖g‖_{Hᵏ} + ‖f‖_{Hᵏ}‖g‖_∞)` for `|α| ≤ k`, and the composition estimate
  `‖Φ(u) − Φ(Ū)‖_{Hᵏ} ≤ C(Φ, K, k)‖u − Ū‖_{Hᵏ}` for smooth `Φ` and `u` with values in a compact
  `K ∋ Ū`. Both are consumed in §2.4, with `Ū = 0`.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

- §1.1: the Riesz derivative `D^s`, consumed in §2.3; §1.2: the Littlewood–Paley characterization,
  consumed in §2.1–§2.2 for `d ≥ 7`, and in §11.2 with the square-function form of PDE §8.3.
- §4.1 and §4.3: the fractional chain rule `‖D^s F(u)‖_p ≤ C‖G(u)‖_{p₁}‖D^s u‖_{p₂}` for `C¹`
  functions `F` with `F(0) = 0` and any `G` with `|F′(τv + (1 − τ)w)| ≤ G(v) + G(w)`, and its
  power-nonlinearity corollary, consumed in §2.3, and in §2.1–§2.2 for `d ≥ 7`.
- §6.1: the trace lemma, which for the sphere reads `∫_{B(x₀, R)} |E_σ g|² ≤ CR‖g‖²_{L²(σ)}`;
  consumed in §11.2 in the dual form `‖f̂‖_{L²(σ)}² ≤ CR‖f‖₂²` for `f` vanishing outside a ball of
  radius `R`.

### From TauCetiRoadmap.PseudodifferentialOperators

- §5.3: Stein's interpolation theorem for analytic families of operators, consumed in §11.2
  between `L¹ → L^∞` and `L² → L²` bounds on `[0, ∞) × E`, as DispersiveHarmonicAnalysis §8.2
  consumes it between a dispersive bound and an `L²` bound.

### From TauCetiRoadmap.SpecialFunctionsHigherSpheres

- §1.2: the normalized sphere measure, the image of the Haar probability measure of `SO(n)` under
  `g ↦ gη`, which is that measure, and the polar-angle density
  `∫ f(⟨η, x⟩) dσ(x) = c_n∫_{−1}^{1} f(t)(1 − t²)^{(n−3)/2} dt`, `c_n = Γ(n/2)/(√πΓ((n − 1)/2))`, on
  `ℝⁿ`, consumed in §10.1 on `E` through a linear isometry.

## References

- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, American Mathematical Society, 2006:
  - Exercise 2.6 (p. 59), §3.1, (3.12)–(3.14) and Principle 3.1 (pp. 114–120) (§1.3);
  - Exercise 2.22, (2.14) (p. 67), §3.2, (3.23), Definition 3.4 and Remark 3.5 (pp. 124–126) (§1.1);
  - (2.45)–(2.50) (pp. 89–90), Proposition 3.3 (pp. 123–124), Exercise 3.41 (p. 153) (§1.2);
  - §2.5 (p. 93) and Exercise 3.48 (p. 162) (§6.1–§6.2);
  - Exercise 2.64 (p. 96) and Exercise 3.46 (p. 161) (§4.1);
  - pp. 109 and 113 (Conventions); Exercise 3.9 (p. 128), p. 150 and Exercise 3.38 (p. 152) (§3.3);
    Exercise 3.21 and Exercise 3.22 (p. 142) (§2.1, §2.4);
  - pp. 130 and 141 (§2.3); (3.32)–(3.35) (pp. 149–150) and p. 233 (§3.1); footnote 6 (p. 237)
    (§3.2);
  - Proposition 5.1 and Theorem 5.2 (p. 234), pp. 234–235, Exercise 5.2 (pp. 244–245) (§2.2, §3.4,
    §5.2–§5.3); Propositions 5.3 and 5.5–5.7 (pp. 236–239), Proposition 5.9 (pp. 240–244)
    (§5.1–§5.2); Exercise 5.7 (p. 246) (§5.4).
- C. D. Sogge, *Lectures on Non-Linear Wave Equations*, 2nd edition, International Press, 2008:
  - Chapter I: Theorem 2.2 and Corollary 2.3 (p. 16) (§1.2); (1.5) (p. 4), (1.8)–(1.10) (pp. 7–8),
    Theorems 4.1 (p. 26), 4.3 (p. 31) and 5.1 (p. 33) (§2.4);
  - Chapter II: (1.1)–(1.10) (pp. 40–41) (§6.1); (1.11)–(1.12) (p. 42) and Theorem 1.3, (1.19)
    (pp. 43–45) (§6.2); Theorems 2.1 (p. 51), 2.2 (p. 55) and 2.3 (p. 57), and p. 57 (§6.3); (5.1)
    (p. 71), (5.4)–(5.5) (p. 72) and Theorem 5.1 (p. 73) (§6.4);
  - Chapter III: (2.3) and Theorem 2.1 (p. 108), Theorem 2.2, (2.4) (p. 109), (2.3′) (p. 110) and §3
    (pp. 114–119) (§7.1);
  - Chapter IV: Theorem 3.1 (p. 142) and Theorem 3.2 (pp. 143–144) (§2.3, §3.4);
  - Chapter V: (1.2)–(1.5) (p. 166) and Theorem 1.1 (p. 167) (§3.3, §5.2); Proposition 1.2 (pp.
    168–170) (§2.4); Proposition 2.1 (p. 171) (§3.1); (3.4)–(3.5) (pp. 174–175) (§1.2); (3.10)
    (p. 178) (§5.1).
- J. Shatah and M. Struwe, *Geometric Wave Equations*, Courant Lecture Notes in Mathematics 2,
  Courant Institute and American Mathematical Society, 1998:
  - (2.8) (p. 14) (§1.2); §5.2–§5.3 (pp. 58–59) (§1.3);
  - Theorem 6.3 (p. 68), Theorem 6.4 and Remark 6.1 (ii) (p. 69) (§2.1, §2.4);
  - Lemma 6.1, Corollary 6.2 and Theorem 6.5 (p. 72) (§3.3, §3.4, §5.1); Theorem 6.6 (p. 77) and its
    proof (iii) (pp. 77–78) (§3.1, §5.3); (6.12) (p. 79) (§5.1).
- L. Hörmander, *Lectures on Nonlinear Hyperbolic Differential Equations*, Mathématiques &
  Applications 26, Springer, 1997:
  - (6.2.8)–(6.2.9) (p. 93) and (7.3.3)–(7.3.4) (p. 155) (§6.1); Proposition 6.5.1, (6.5.3)
    (p. 118) (§6.2);
  - Theorems 6.5.2 (p. 120) and 6.5.3 (p. 122), Remark 2 (p. 130) (§6.3);
  - Lemma 6.3.4 (p. 101), Definition 6.6.1 and Theorem 6.6.2 (p. 131), Lemmas 6.6.3–6.6.8 and
    Proposition 6.6.6 (pp. 131–141), Theorem 6.7.2 (p. 143) (§6.4);
  - Theorem 7.2.1 (p. 146), Proposition 7.2.2 (p. 150), Corollaries 7.2.3–7.2.4 (p. 151), Lemma
    7.8.1 (p. 176) (§8.1);
  - Theorem 7.7.1 (p. 175) and Theorem 7.8.7 (p. 183) (§8.2).
- K. Jörgens, Das Anfangswertproblem im Großen für eine Klasse nichtlinearer Wellengleichungen,
  *Math. Z.* 77 (1961), 295–308: Satz 1 (p. 297), Satz 2 (p. 298) and Satz 4 (p. 307) (§2.4, §3.1,
  §3.3).
- J. Ginibre and G. Velo, The global Cauchy problem for the non linear Klein-Gordon equation,
  *Math. Z.* 189 (1985), 487–505: Lemma 2.1 (p. 489), Lemma 3.3 (p. 493), Proposition 3.1 and
  (3.42) (p. 496), Proposition 3.2, (3.53) (pp. 498–502) (§1.1, §2.1, §3.1, §3.3).
- J. Ginibre and G. Velo, The global Cauchy problem for the non linear Klein-Gordon equation – II,
  *Ann. Inst. H. Poincaré Anal. Non Linéaire* 6 (1989), 15–35: Corollary 2.1 (p. 21), Propositions
  2.2 (p. 24), 2.3 (p. 27), 3.1 (p. 30) and 3.2 (p. 32), §4 (pp. 32–34) (§1.1, §2.1–§2.2, §3.1,
  §3.3).
- J. Ginibre, A. Soffer and G. Velo, The global Cauchy problem for the critical non-linear wave
  equation, *J. Funct. Anal.* 110 (1992), 96–130: Propositions 2.1 (pp. 104–105) and 2.2 (p. 106),
  Remark 2.1 (p. 105), p. 110, Proposition 4.1 and (4.4) (p. 125), pp. 126–127 and Corollary 4.1
  (p. 127) (§1.1, §2.2, §3.1, §4.1, §9.1).
- J. Ginibre and G. Velo, Generalized Strichartz inequalities for the wave equation,
  *J. Funct. Anal.* 133 (1995), 50–68: Proposition 3.1 (pp. 58–59) (§2.3).
- H. Lindblad and C. D. Sogge, On existence and scattering with minimal regularity for semilinear
  wave equations, *J. Funct. Anal.* 130 (1995), 357–426: (1.4)–(1.6) (pp. 358–360), Theorems 2.1
  and 2.2 (pp. 366–367), (2.1′) (p. 367), Theorem 2.3 (pp. 368–369), Theorems 6.2–6.3 (p. 407)
  (§2.2–§2.3, §3.4).
- L. Kapitanski, Global and unique weak solutions of nonlinear wave equations, *Math. Res. Lett.* 1
  (1994), 211–223: (1a)–(1d) (pp. 211–212), Theorem 1 (p. 212), (4a) (p. 213), Theorem 3 (pp.
  215–216), Proposition 4 (p. 218), Proposition 6, (16) and Theorem 7 (p. 220), Theorem 8 (p. 221)
  (§1.1, §2.1–§2.2, §3.2–§3.3, §5.3).
- J. Shatah and M. Struwe, Well-posedness in the energy space for semilinear wave equations with
  critical growth, *Int. Math. Res. Not.* 1994, no. 7, 303–309: Theorem (p. 303), (4)–(5) (p. 304),
  §2–§4 and (11) (pp. 304–307), (24) (p. 308) (§2.2, §3.1–§3.2, §5.1, §5.3).
- J. Shatah and M. Struwe, Regularity results for nonlinear wave equations, *Ann. of Math.* 138
  (1993), 503–518: p. 505, Lemma 1.1 (p. 505), Lemma 1.2 (pp. 506–507), Theorem 1.6 (pp. 511–512)
  (§2.4, §3.2, §5.1–§5.2).
- M. Struwe, Globally regular solutions to the u⁵ Klein-Gordon equation, *Ann. Sc. Norm. Super.
  Pisa Cl. Sci.* (4) 15 (1988), 495–513: Theorem 1.1 (p. 496), Lemmas 2.1–2.2 (p. 498) (§1.2,
  §5.1–§5.2).
- M. G. Grillakis, Regularity and asymptotic behaviour of the wave equation with a critical
  nonlinearity, *Ann. of Math.* 132 (1990), 485–509: Theorem (R) (p. 487), (2.14b) (p. 494), (2.16)
  (p. 495) (§5.1–§5.2).
- M. G. Grillakis, Regularity for the wave equation with a critical nonlinearity, *Comm. Pure Appl.
  Math.* 45 (1992), 749–774: Theorem (p. 750), Theorem 1.5 (p. 763) (§5.1–§5.2).
- H. Bahouri and J. Shatah, Decay estimates for the critical semilinear wave equation, *Ann. Inst.
  H. Poincaré Anal. Non Linéaire* 15 (1998), 783–789: Lemma 2.1 (p. 784), Theorem 3.1 and Remark 3.1
  (p. 788) (§5.4).
- C. S. Morawetz, Time decay for the nonlinear Klein-Gordon equation, *Proc. R. Soc. Lond. A* 306
  (1968), 291–296: (1) and (5) (p. 291), (6)–(7) (p. 292), (8) (p. 293) (§4.1).
- S. Klainerman, Uniform decay estimates and the Lorentz invariance of the classical wave equation,
  *Comm. Pure Appl. Math.* 38 (1985), 321–332: Theorem (p. 322), (3b)–(3j) (p. 323), (3k) (p. 324),
  Proposition 3 (p. 329) (§6.1–§6.3).
- S. Klainerman, Global existence of small amplitude solutions to nonlinear Klein-Gordon equations
  in four space-time dimensions, *Comm. Pure Appl. Math.* 38 (1985), 631–641: Theorem (p. 631),
  (1.2) and (1.5) (p. 632), p. 633, (3.1) (p. 638) (§6.1, §8.1–§8.2).
- S. Klainerman, Remarks on the global Sobolev inequalities in the Minkowski space `ℝ^{n+1}`,
  *Comm. Pure Appl. Math.* 40 (1987), 111–117: pp. 111–112 and Corollary 1 (p. 113) (§6.1–§6.2).
- D. Christodoulou, Global solutions of nonlinear hyperbolic equations for small initial data,
  *Comm. Pure Appl. Math.* 39 (1986), 267–282: pp. 267–268 and Theorem (p. 269) (§6.4).
- F. John, Blow-up of solutions of nonlinear wave equations in three space dimensions,
  *Manuscripta Math.* 28 (1979), 235–268: Theorem I (pp. 236–237), Corollary II (p. 238), Theorem II
  (p. 239), Corollary III (p. 240), pp. 241 and 249 (§7.1–§7.2).
- T. Kato, Blow-up of solutions of some nonlinear hyperbolic equations, *Comm. Pure Appl. Math.* 33
  (1980), 501–505: p. 501, (1)–(3), the Theorem and Remark (a) (p. 502), Lemma 2 (pp. 504–505)
  (§7.2, §10.4).
- J. Shatah, Normal forms and quadratic nonlinear Klein-Gordon equations, *Comm. Pure Appl. Math.*
  38 (1985), 685–696: p. 692 and Theorem 1 (p. 693) (§8.1–§8.2).
- J. Ginibre and G. Velo, Conformal invariance and time decay for non linear wave equations. I,
  *Ann. Inst. H. Poincaré Phys. Théor.* 47 (1987), 221–261: abstract (p. 221), pp. 223–224,
  (2.3)–(2.7) (p. 228), (2.8)–(2.15) (p. 229), Proposition 2.3 (p. 234), Proposition 3.3 (p. 246),
  Proposition 4.1 (p. 249) (§9.2).
- J. Ginibre and G. Velo, Conformal invariance and time decay for non linear wave equations. II,
  *Ann. Inst. H. Poincaré Phys. Théor.* 47 (1987), 263–276: abstract (p. 263) (§9.2).
- J. Ginibre and G. Velo, Scattering theory in the energy space for a class of non-linear wave
  equations, *Comm. Math. Phys.* 123 (1989), 535–573: abstract (p. 535), (1.5)–(1.8) (p. 537), (2.1)
  (p. 539), (A1) (p. 545), (2.33) (p. 546), Proposition 2.3 (p. 547), (3.11) and Proposition 3.1
  (p. 551), Proposition 3.3 (p. 553), (3.30) (p. 554), (A2) (p. 556), Proposition 3.7 (p. 558),
  Lemma 4.3 and (4.30)–(4.31) (p. 564), (4.34) (p. 565), (A3) and (4.42) (p. 566), (4.48) and
  Lemma 4.7 (p. 567), Proposition 4.2 (p. 568) (§9.1–§9.3).
- C. S. Morawetz and W. A. Strauss, Decay and scattering of solutions of a nonlinear relativistic
  wave equation, *Comm. Pure Appl. Math.* 25 (1972), 1–31: (1) and ref. [13] (p. 1), (3)–(4),
  Theorems 1–3 and (5) (p. 2),
  Lemmas 1–2 (p. 4), Lemmas 3–4 (p. 5), Lemmas 5–6 (p. 6), Lemma 10 (p. 19), Lemma 11 (p. 21),
  Lemma 12 (p. 26) (§9.1, §9.4).
- R. T. Glassey, Finite-time blow-up for solutions of nonlinear wave equations, *Math. Z.* 177
  (1981), 323–340: the introduction, Theorem 1 and Remark 1 (p. 324), Remarks 2–3 (pp. 324–325),
  p. 340 (§10.1–§10.2, §10.4).
- R. T. Glassey, Existence in the large for `□u = F(u)` in two space dimensions, *Math. Z.* 178
  (1981), 233–261: (H1)–(H2) and (5) (p. 235), the Theorem (pp. 235–236), (10)–(11) and Lemma 1
  (p. 236) (§10.1, §11.1).
- T. C. Sideris, Nonexistence of global solutions to semilinear wave equations in high dimensions,
  *J. Differential Equations* 52 (1984), 378–406: p. 380, Theorem 1 (p. 381), Theorem 2 and p. 384,
  (14)–(15) (pp. 384–385), Lemma 4 (p. 386) (§10.1–§10.3).
- J. Schaeffer, The equation `u_tt − Δu = |u|^p` for the critical value of `p`, *Proc. Roy. Soc.
  Edinburgh Sect. A* 101 (1985), 31–44: Theorem 1 and Part A (p. 32), Parts B–E (pp. 32–36),
  Theorem 2 (p. 39) (§10.3).
- B. T. Yordanov and Q. S. Zhang, Finite time blow up for critical wave equations in high
  dimensions, *J. Funct. Anal.* 231 (2006), 361–374: Theorem 1.1 (p. 362), p. 363, Lemma 2.1 (pp.
  363–364), (2.2) (p. 364), Lemma 2.2 and p. 365, (2.5′)–(2.6) (p. 366), Steps 3–4 (pp. 367–372), p.
  367 and (2.9) (p. 367), (2.10)–(2.11) (p. 368), (2.15)–(2.17) (p. 369), p. 370 (§10.1–§10.3).
- Y. Zhou, Blow up of solutions to semilinear wave equations with critical exponent in high
  dimensions, *Chin. Ann. Math. Ser. B* 28 (2007), 205–212: Proposition 2.1 and Theorem 2.1
  (p. 206) (§10.1, §10.3).
- T. Cazenave and A. Haraux, *An Introduction to Semilinear Evolution Equations*, revised edition,
  translated by Y. Martel, Clarendon Press, Oxford, 1998: Chapter 6, (6.2)–(6.3) and (6.8)
  (pp. 79–80), §6.2 (p. 82), Theorem 6.2.2, Proposition 6.2.3, (6.19) and Remark 6.2.5 (p. 83),
  Proposition 6.3.1 (p. 84) (§10.4).
- V. Georgiev, H. Lindblad and C. D. Sogge, Weighted Strichartz estimates and global existence for
  semilinear wave equations, *Amer. J. Math.* 119 (1997), 1291–1319: (1.1)–(1.2) (p. 1291),
  Theorem 1.1, (1.4)–(1.5) (p. 1292), Theorem 1.2, (1.7)–(1.9) (p. 1293), (1.7′), Lemma 1.3 and
  (1.10)–(1.11) (pp. 1294–1295), (1.12)–(1.13) (p. 1296), Theorem 1.4 (p. 1297), §2 (pp. 1298–1304)
  with Proposition 2.1 (p. 1299), (2.3′) (p. 1300), (2.4′) (p. 1301), (2.5)–(2.5″) and
  Lemmas 2.2–2.3 (p. 1302), §3 (pp. 1304–1315) with (3.1)–(3.2) (pp. 1304–1305), the extreme
  cases (p. 1306), Proposition 3.1 (p. 1307), Lemma 3.2 (p. 1308), Lemma 3.3 (p. 1309),
  Lemmas 3.4–3.5 (pp. 1310–1311) and Proposition 3.6 (p. 1312), §4 (pp. 1315–1318) with (4.1)
  (p. 1315), and ref. [26] (p. 1319) (§10.1, §11.2–§11.3).
- H. Lindblad and C. D. Sogge, Long-time existence for small amplitude semilinear wave equations,
  *Amer. J. Math.* 118 (1996), 1047–1135: Theorem 5.1 (pp. 1095–1096), Theorems 5.2–5.3 and (5.8)
  (pp. 1097–1098), Theorem 5.9 (p. 1104) (§11.3).
- D. Tataru, Strichartz estimates in the hyperbolic space and global existence for the semilinear
  wave equation, *Trans. Amer. Math. Soc.* 353 (2001), 795–807: the operator `□` (p. 795), (23)
  (p. 801), (33) (p. 803),
  Theorem 4 (p. 804), Theorem 5, (38)–(39) (p. 805) (§11.2–§11.3).
