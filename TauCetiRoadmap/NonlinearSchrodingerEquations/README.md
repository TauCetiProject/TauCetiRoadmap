# Roadmap: nonlinear Schrödinger equations

**Summary.** Build the Cauchy theory of the nonlinear Schrödinger equation
`i∂ₜu + Δu = μ|u|^α u` on a Euclidean space `E` of dimension `d ≥ 1`, for the power nonlinearity
with `α > 0` and `μ = 1` (defocusing) or `μ = −1` (focusing): local well-posedness in `L²`, `H¹`
and `H^s` at subcritical and critical powers, the symmetries and conservation laws, global
existence, blow-up and scattering. Then carry the energy-space theory to an open set with the
Dirichlet condition, to equations with a potential, a Hartree term, a harmonic potential or a
constant magnetic field, and to the logarithmic equation and large defocusing powers.

The headline theorems are these.

- **Local well-posedness.** For `0 ≤ s < d/2` and `0 < α < 4/(d − 2s)`, with `⌈s⌉ − 1 < α` unless
  `α` is an even integer, every `u₀ ∈ H^s` has a maximal solution in `C([0, T_max); H^s)` that lies
  in the Strichartz spaces, and `‖u(t)‖_{H^s} → ∞` as `t → T_max` when `T_max < ∞`. In `L²` and
  `H¹` the solution is unique and depends continuously on `u₀`, and in `L²` it is global. At the
  mass-critical power `α = 4/d` every `u₀ ∈ L²` has a unique maximal solution whose existence time
  depends on `u₀` itself, and small data give global solutions that scatter.
- **Conservation and global existence.** For `0 < α < 4/(d − 2)`, solutions in `H¹` conserve the
  mass `‖u‖₂²`, the energy `E(u) = ½‖∇u‖₂² + μ/(α + 2)‖u‖_{α+2}^{α+2}` and the momentum
  `Im ∫ ū∇u`. Hence `H¹` solutions are global when `μ = 1`, and when `μ = −1` and `α < 4/d`; `L²`
  solutions are global when `α < 4/d`.
- **Glassey's blow-up theorem.** If `μ = −1`, `4/d ≤ α < 4/(d − 2)`, `u₀ ∈ H¹`, `|x|u₀ ∈ L²` and
  `E(u₀) < 0`, then `T_max < ∞`. The proof uses the virial identity for the variance
  `V(t) = ∫|x|²|u|²`, `V″ = 16E(u₀) + 4(dα − 4)μ/(α + 2) · ‖u‖_{α+2}^{α+2}`.
- **Scattering.** Small data scatter: in `L²` at `α = 4/d`, and in `H¹` for
  `4/d ≤ α < 4/(d − 2)`. When `μ = 1` and `α₀(d) < α < 4/(d − 2)`, every `u₀ ∈ Σ` scatters in `Σ`,
  where `α₀(d) = (2 − d + √(d² + 12d + 4))/(2d)` is the Strauss exponent.
- **Domains.** On an open `Ω ⊆ E` with the Dirichlet condition, every gauge-invariant
  nonlinearity with gradient structure that is `H¹`-subcritical has local weak solutions in
  `H¹₀(Ω)`, and the problem is well-posed wherever they are unique: for local nonlinearities on
  every `Ω` in dimension one, and in dimension two for growth `α ≤ 2`, by Trudinger's inequality.
  On a bounded plane domain with `C²` boundary the cubic equation has global `H²` solutions when
  `μ = 1`, and when `μ = −1` and `‖u₀‖₂² < 4` (Brezis–Gallouët).
- **Potentials and nonlocal terms.** For `i∂ₜu + Δu + Vu + f(x, u) + (W ⋆ |u|²)u = 0` with
  `V ∈ Lᵖ + L^∞`, `p ≥ 1`, `p > d/2`, an even `W ∈ L^q + L^∞`, `q ≥ 1`, `q > d/4`, and an
  `H¹`-subcritical `f`, the equation is well-posed in `H¹` with conservation of mass and energy;
  solutions are global under mass-subcritical bounds on `F` and `W⁺`. If `f = f(u)` satisfies
  `2(d + 2)F(s) ≤ dsf(s)`, and `x · ∇V` and `x · ∇W` lie in the classes of `V` and `W` with
  `V + ½x · ∇V ≤ 0` and `W + ½x · ∇W ≤ 0`, then every `u₀ ∈ H¹` with `|x|u₀ ∈ L²` and negative
  energy blows up in finite time. The well-posedness and global existence theory holds with `Δ`
  replaced by `Δ − U` for a harmonic potential `U`, or in `ℝ³` by the magnetic Laplacian
  `(∇ + ia)²` of a constant field; Mehler's formula gives their local dispersive estimates.
- **The logarithmic equation and large powers.** `i∂ₜu + Δu + Vu + u log|u|² = 0` is globally
  well-posed on every open set in `H¹₀ ∩ {|u|² log|u|² ∈ L¹}`. For `μ = 1` and every `α > 0`,
  every `u₀ ∈ H¹₀ ∩ L^{α+2}` has a global weak solution that conserves the mass and does not
  increase the energy.

The roadmap rests on **PDE** for the Schrödinger group, its Strichartz estimates and the Sobolev
spaces, and on Tau Ceti's realization of PDE Layer 8: the weak formulation of the inhomogeneous
equation and Duhamel's formula with forcing in dual Strichartz spaces. From
**DispersiveHarmonicAnalysis** it takes the fractional chain rule for `|u|^α u`, which the `H^s`
theory needs, and from **IncompressibleFluids** the Gagliardo–Nirenberg inequality and Young's
convolution inequality. For Layers 11–13 it takes `H¹₀` and the Dirichlet Laplacian of an open set
from **SchrodingerOperatorsAndSpectralTypes**, the Eberlein–Šmulian theorem from
**BanachSpaceTheory**, and Stone's theorem, Trudinger's inequality and the convex conjugate from
Tau Ceti.

Layer 1 sets up the equation, its conserved quantities, its solutions and the notions of
scattering. Layer 2 treats its symmetries, and Layer 3 its nonlinear estimates and the
conservation of mass and energy. Layers 4–6 build the local theory in `L²`, `H¹` and `H^s`.
Layer 7 proves the conservation of momentum and Layer 8 global existence. Layer 9 proves the
virial identity and blow-up, and Layer 10 scattering. Layer 11 solves the equation on an open set
with the Dirichlet condition by the energy method. Layer 12 adds potentials, Hartree terms,
harmonic potentials and a constant magnetic field, and Layer 13 treats the logarithmic equation
and global weak solutions for large defocusing powers.

## Conventions

- **Space and functions.** `E` is a finite-dimensional real inner product space of dimension
  `d ≥ 1` with Mathlib's Lebesgue measure `volume`. Functions are complex valued, and `L^r` is
  `Lᵖ(E, ℂ)` with `r ∈ [1, ∞]`.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, unitary on `L²`, with
  inverse `𝓕⁻`; `f̂ = 𝓕f`. So `∂_j` has symbol `2πiξ_j`, `Δ` has symbol `−4π²|ξ|²` and
  `‖∇f‖₂² = ∫ (2π|ξ|)²|f̂(ξ)|² dξ`.
- **Sobolev spaces.** `H^s` is Mathlib's `TemperedDistribution.MemSobolev s 2`, normed by
  `‖f‖²_{H^s} = ∫ (1 + |ξ|²)^s |f̂(ξ)|² dξ`. `H¹` is normed by `‖f‖₂² + ‖∇f‖₂²`, an equivalent norm;
  the two agree up to the factors `1` and `4π²` of PDE §1.3. The weighted space is
  `Σ = {f ∈ H¹ : |x|f ∈ L²}`, normed by `‖f‖²_Σ = ‖f‖²_{H¹} + ‖|x|f‖₂²`.
- **The equation.** `(NLS)` is `i∂ₜu + Δu = μ|u|^α u` with `α > 0` and `μ ∈ ℝ`. `μ > 0` is the
  defocusing (repulsive) case and `μ < 0` the focusing (attractive) case; the results are stated
  for `μ = ±1`, to which every `μ ≠ 0` reduces by `u ↦ |μ|^{1/α}u`. The nonlinearity is
  `g(u) = μ|u|^α u`. Cazenave writes `iu_t + Δu + λ|u|^α u = 0`, so his `λ` is `−μ` and his
  attractive case `λ > 0` is `μ < 0`. Glassey writes `iu_t = Δu + F(|u|²)u`, which becomes `(NLS)`
  with `μ|u|^α = −F(|u|²)` after `t ↦ −t`. Every source result is restated in the sign convention
  used here.
- **Time.** Solutions are constructed forward in time on `[0, T)`. `(NLS)` is invariant under
  `u(t, x) ↦ conj(u(−t, x))`, which carries every forward statement to `(−T, 0]`, so the two-sided
  statements of the sources follow.
- **Exponents.** `2* = 2d/(d − 2)` for `d ≥ 3` and `2* = ∞` for `d ≤ 2`; `4/(d − 2)` means `∞`
  for `d ≤ 2`. The pair `(q, r)` is **admissible** when `2 ≤ q, r ≤ ∞`, `2/q + d/r = d/2` and
  `(q, r, d) ≠ (2, ∞, 2)` (PDE §8.2). For `r = α + 2` with `α < 4/(d − 2)`, the admissible time
  exponent is `q = 4(α + 2)/(dα)`. The **critical regularity** of the power `α` is
  `s_c = d/2 − 2/α`: the power is `L²`-critical (mass-critical) at `α = 4/d`, `H¹`-critical
  (energy-critical) at `α = 4/(d − 2)`, and `H^s`-critical at `α = 4/(d − 2s)`.
- **The Schrödinger group.** `S(t) = e^{itΔ}` is PDE §8.1's propagator, the Fourier multiplier
  `e^{−4π²it|ξ|²}`, unitary on every `H^s`. Duhamel's formula for `i∂ₜu + Δu = F` is
  `u(t) = S(t)u(0) − i∫_0^t S(t − s)F(s) ds` (PDE §8.2).
- **Constants.** `A ≲ B` means `A ≤ CB` with `C` depending only on `d`, `α`, `μ` and the exponents
  named, and `A ≈ B` means `A ≲ B ≲ A`.
- **The general equation.** Layers 11–13 write equations as Cazenave does,
  `i∂ₜu + Δu + g(u) = 0`, so `(NLS)` is `g(u) = −μ|u|^α u`. The model nonlinearity is
  `g(u) = Vu + f(x, u) + (W ⋆ |u|²)u` with `V` and `W` real, `W` even, and
  `f(x, z) = (z/|z|)f(x, |z|)` for a real `f(x, s)`, `s ≥ 0`, with `f(x, 0) = 0`. Then
  `F(x, s) = ∫_0^s f(x, σ) dσ`, `G(u) = ∫(½V|u|² + F(x, |u|) + ¼(W ⋆ |u|²)|u|²)` and the energy is
  `E(u) = ½‖∇u‖₂² − G(u)`, which for `g(u) = −μ|u|^α u` is §1.1's energy. `V ∈ Lᵖ + L^∞` means
  `V = V₁ + V₂` with `V₁ ∈ Lᵖ` and `V₂ ∈ L^∞`. Since `g(ū)` is the conjugate of `g(u)`, the
  time-reversal symmetry above holds for these equations, except in §12.6, where conjugation
  reverses the magnetic field.
- **Domains.** `Ω ⊆ E` is open, with no boundedness or boundary regularity unless a statement
  names it. `H¹₀(Ω)` is the closure of `C_c^∞(Ω)` in `H¹(Ω)`, complex valued, and `H⁻¹(Ω)` is its
  dual; functions on `Ω` are extended by zero to `E`.

## Layer 1: the equation and its solutions

### 1.1 The nonlinearity and the conserved quantities

The nonlinearity of `(NLS)` is `g(z) = μ|z|^α z` (`powerNonlinearity`). For `f ∈ L²` define:
- the mass `M(f) = ‖f‖₂²` (`mass`);
- the kinetic energy `‖∇f‖₂² = ∫ (2π|ξ|)²|f̂(ξ)|² dξ ∈ [0, ∞]` (`kineticEnergy`);
- the potential term `∫|f|^{α+2}` (`potentialEnergy`);
- the energy `E(f) = ½‖∇f‖₂² + μ/(α + 2) ∫|f|^{α+2}` (`energy`);
- the momentum `P(f) = Im ∫ f̄∇f`, which in Fourier variables is `∫ 2π|f̂(ξ)|² ξ dξ ∈ E`
  (`momentum`);
- the variance `V(f) = ∫ |x|²|f(x)|² dx ∈ [0, ∞]` (`variance`);
- `‖f‖²_{H^s} = ∫ (1 + |ξ|²)^s |f̂(ξ)|² dξ` (`sobolevNormSq`);
- the squared `H¹` distance `‖f − h‖₂² + ‖∇(f − h)‖₂²` (`h1DistSq`).

Prove the following.
- `‖∇f‖₂² < ∞` exactly when `f ∈ H¹`, through Mathlib's Fourier characterization of `MemSobolev 1 2`.
- For `f ∈ H¹`, the two expressions of the momentum agree, by Plancherel, and
  `|P(f)| ≤ ‖f‖₂‖∇f‖₂`.
- `V(f) < ∞` exactly when `|x|f ∈ L²`, so `Σ = {f ∈ H¹ : V(f) < ∞}`.
- `M` is continuous on `L²`, and `‖∇·‖₂²` and `P` are continuous for the `H¹` distance.

The energy is the one of Cazenave, *Semilinear Schrödinger Equations*, Corollary 4.3.4, p. 93, in
the sign convention of the Conventions. Its continuity on `H¹` is part of §3.2.

**Checks.**

- The Gaussian `f = e^{−π|x|²}` on `ℝ^d`, with `f̂ = f`:
  - `M(f) = 2^{−d/2}`;
  - `‖∇f‖₂² = πd 2^{−d/2}`, both from `|∇f|² = 4π²|x|²e^{−2π|x|²}` and from the Fourier form;
  - `V(f) = d 2^{−d/2}/(4π)`;
  - `P(f) = 0`, as for every real `f`, since `|f̂|²` is then even.
- Modulation shifts the momentum by the mass: `f_v = e^{2πi⟨v, x⟩}f` has `f̂_v = f̂(· − v)` and
  `P(f_v) = P(f) + 2πv M(f)`, and in physical variables `Im(f̄_v∇f_v) = Im(f̄∇f) + 2πv|f|²`.
- Scaling: `f_λ = λ^{2/α}f(λ·)` has `M(f_λ) = λ^{4/α − d}M(f)` and
  `‖∇f_λ‖₂² = λ^{4/α + 2 − d}‖∇f‖₂²`. The mass is invariant exactly at `α = 4/d` and the kinetic
  energy exactly at `α = 4/(d − 2)`, which names the mass-critical and energy-critical powers.

*Needs:* Mathlib's `L²` Fourier transform, Plancherel and `MemSobolev`; PDE §1.3 for the factor
`4π²` between the two `H¹` norms.

### 1.2 Solutions

For `T > 0`, a function `u : [0, T) → L²` is a **solution** of `(NLS)` on `[0, T)`
(`IsNLSSolution`) when three conditions hold:
- `u` is continuous;
- `u ∈ L^q(0, T′; L^{α+2})` for every `T′ < T`, where `q = 4(α + 2)/(dα)` (`strichartzExponent`);
- for every Schwartz `φ` and `t ∈ [0, T)`,
  `⟪φ, u(t)⟫ = ⟪φ, u(0)⟫ + i(∫_0^t ⟪Δφ, u(s)⟫ ds − ∫_0^t ∫ φ̄ g(u(s)) dx ds)`.

The class contains the `L²` solutions of Cazenave's Theorem 4.6.1, p. 109, and his weak
`H¹`-solutions, which are continuous into `L²` (Cazenave, Definition 3.1.1, p. 56, and Remark 3.1.2,
p. 57; Tao, *Nonlinear Dispersive Equations*, §3.2, p. 125, for strong and weak `H^s` solutions).
Solutions continuous into `H¹` are solutions in this sense whenever `α < 4/(d − 2)` (§5.1).

Prove:
- **Duhamel's formula.** Let `u : [0, T) → L²` be continuous with `u ∈ L^q(0, T′; L^{α+2})` and
  `g(u) ∈ L^{q̃′}(0, T′; L^{r̃′})` for some admissible pair `(q̃, r̃)` and every `T′ < T`. Then `u`
  is a solution on `[0, T)` exactly when `u(t) = S(t)u(0) − i∫_0^t S(t − s)g(u(s)) ds` for
  `t ∈ [0, T)`. Here the integral is
  `TauCeti.schrodingerRetardedL` applied to `g(u)`, and the proof is
  `TauCeti.eqOn_schrodingerPropagator_sub_smul_schrodingerRetardedL_of_forall_inner_toLp_eq` with
  its converse. (Cazenave, Proposition 3.1.3, p. 57, for `H¹` solutions; Lemma 4.2.8, p. 88.) The
  condition on `g(u)` holds in the class when `dα ≤ 4` (§3.1) and for solutions bounded in `H¹`
  when `α < 4/(d − 2)` (§3.2).
- **Restarting and gluing.** If `u` is a solution on `[0, T)` and `t₀ ∈ [0, T)`, then `u(t₀ + ·)` is
  a solution on `[0, T − t₀)`. If moreover `v` is a solution on `[0, T′)` with `v(0) = u(t₀)`, then
  the curve equal to `u` on `[0, t₀]` and to `v(· − t₀)` on `[t₀, t₀ + T′)` is a solution on
  `[0, t₀ + T′)`.
- **Maximal solutions.** Whenever solutions from every datum in a space `X ⊆ L²` are unique, the
  solutions from `u₀ ∈ X` glue to a maximal solution on `[0, T_max(u₀))`. The problem is **locally
  well posed in `X`** when, in addition, the existence time is bounded below on bounded sets of
  `X`, the solution depends continuously on `u₀` in `C([0, T]; X)` for every `T < T_max(u₀)`, and
  the **blow-up alternative** holds: `T_max(u₀) < ∞` forces `‖u(t)‖_X → ∞` as `t → T_max(u₀)`
  (Cazenave, Definition 3.1.5, p. 57, and Remark 3.1.6, p. 58; Tao, Definition 3.4,
  pp. 125–126, for the subcritical and the critical sense). At critical powers the existence time is
  not bounded below on bounded sets, and the blow-up alternative is replaced by the criterion of
  §4.2 and §5.4.

**Checks.**

- `μ = 0` and `(d − 2)α ≤ 4`: `S(t)u₀` is a solution on every `[0, T)`. It is in
  `L^q(ℝ; L^{α+2})` by the Strichartz estimate of PDE §8.2 at the admissible pair `(q, α + 2)`, and
  the weak formulation with `g = 0` is `TauCeti.eqOn_schrodingerDuhamel_iff` with zero forcing.
- Exponents:
  - `(q, α + 2)` is admissible exactly when `(d − 2)α ≤ 4`, since `q ≥ 2` is `dα ≤ 2(α + 2)`;
  - `q > α + 2` exactly when `dα < 4`;
  - `q = α + 2 = 2 + 4/d` at `dα = 4`.

  This is the condition `α + 2 < q` of Cazenave's Theorem 4.6.1.
- The sign of the weak formulation: for smooth `u` it differentiates to
  `⟪φ, ∂ₜu⟫ = i⟪φ, Δu⟫ − i⟪φ, g(u)⟫`, that is `i∂ₜu = −Δu + g(u)`, which is `(NLS)`. With `−i` in
  place of `i` it would give the conjugate equation `i∂ₜu − Δu = −g(u)`.

*Needs:* Tau Ceti's realization of PDE §8.2 (the retarded integral with forcing in dual Strichartz
spaces and its weak formulation); Tau Ceti's mild solutions
`TauCeti.Semigroups.IsForcedMildSolution` for the semigroups of OneParameterSemigroups, Part A;
Mathlib's Schwartz Laplacian.

### 1.3 Scattering

For a solution `u` on `[0, ∞)`, the **profile** is `e^{−itΔ}u(t)`. Its Fourier transform is the
pointwise product `e^{4π²it|ξ|²}û(t, ξ)` (`fourierProfile`). The solution **scatters in `X`**
(`X = L²`, `H¹` or `Σ`) when there is `u₊ ∈ X` with
`‖e^{−itΔ}u(t) − u₊‖_X → 0` as `t → ∞`. For `X = L²` and `X = H¹`, where `S(t)` is unitary, this is
`‖u(t) − S(t)u₊‖_X → 0`. The **wave operator** assigns to `u₊ ∈ X` the value at `0` of the solution
that scatters to `u₊`, when it exists and is unique; **asymptotic completeness** in `X` is the
statement that every solution with data in `X` is global and scatters in `X` (Cazenave, §7.1,
(7.1.1)–(7.1.9), pp. 211–212; Tao, §3.6, p. 163).

Prove: the profile of a solution is `u(0) − i∫_0^t S(−s)g(u(s)) ds`. If
`g(u) ∈ L^{q̃′}(0, ∞; L^{r̃′})` for an admissible pair `(q̃, r̃)`, the Strichartz estimate makes it
Cauchy in `L²`, so `u` scatters in `L²` to `u₊ = u(0) − i∫_0^∞ S(−s)g(u(s)) ds`. The same holds in
`H¹` with `∇g(u)` in the same space.

**Checks.**

- `μ = 0`: the profile is constant, equal to `u(0)`, and `u₊ = u(0)`.
- By Plancherel, `‖e^{−itΔ}u(t)‖₂ = ‖u(t)‖₂`. A solution that conserves mass and scatters in `L²`
  has `‖u₊‖₂² = M(u(0))`.

*Needs:* §1.2; PDE §8.1–§8.2.

### Examples

The acceptance examples of this layer are the Gaussian values of the mass, kinetic energy,
variance and momentum, the momentum shift under modulation, and the free solutions `S(t)u₀`.

### Dependencies

PDE §1.3 and §8.1–§8.2 and their Tau Ceti realization; Tau Ceti's mild solutions for the
semigroups of OneParameterSemigroups, Part A; Mathlib's Fourier transform on `L²`. Layers 2–10
consume this one.

## Layer 2: symmetries

### 2.1 Scaling, translations, phases and time reversal

Prove: if `u` is a solution on `[0, T)`, then so are the following.
- `λ^{2/α}u(λ²t, λx)` on `[0, T/λ²)`, for `λ > 0`.
- `u(t, x − x₀)` and `e^{iθ}u(t, x)`.

(Tao, §3.1, (3.9), p. 114; Cazenave, Remark 6.4.7, p. 177.) For `S(t)` the scaling is
`TauCeti.schrodingerPropagator_dilateLp`. The time reversal of the Conventions carries these to
negative times.

**Checks.**

- The homogeneous Sobolev norms scale like `λ^{s − s_c}`:
  `‖λ^{2/α}u₀(λ·)‖_{Ḣ^s} = λ^{2/α + s − d/2}‖u₀‖_{Ḣ^s}`, invariant exactly at `s = s_c = d/2 − 2/α`.
- The Strichartz norm of the class scales the same way: with `q = 4(α + 2)/(dα)`,
  `‖u_λ‖_{L^q L^{α+2}} = λ^{2/α − 2/q − d/(α+2)}‖u‖_{L^q L^{α+2}}`, and `2/q + d/(α + 2) = d/2` gives
  the power `λ^{−s_c}`.

*Needs:* §1.2.

### 2.2 The Galilean transformation

Prove: for `v ∈ E`, if `u` is a solution on `[0, T)`, so is
`u_v(t, x) = e^{i(⟨v, x⟩/2 − |v|²t/4)} u(t, x − vt)`, and the quantities transform by:
- `M(u_v(t)) = M(u(t))`;
- `P(u_v(t)) = P(u(t)) + (v/2)M(u(t))`;
- `E(u_v(t)) = E(u(t)) + ⟨v, P(u(t))⟩/2 + |v|²M(u(t))/8`.

Linares–Ponce, *Introduction to Nonlinear Dispersive Equations*, (5.10)–(5.11), pp. 94–95, and
Killip–Visan, *Nonlinear Schrödinger equations at critical regularity*, (2.6), p. 11, write the
transformation as `e^{i(c·x − |c|²t)}u(t, x − 2ct)`, which is `u_v` with `v = 2c`.

**Checks.**

- The phase is forced. With `θ = ⟨v, x⟩/2 − |v|²t/4` and `w = x − vt`:
  - `i∂ₜu_v = e^{iθ}(|v|²u/4 + i∂ₜu − iv·∇u)(t, w)`;
  - `Δu_v = e^{iθ}(Δu + iv·∇u − |v|²u/4)(t, w)`;
  - so `(i∂ₜ + Δ)u_v = e^{iθ}((i∂ₜ + Δ)u)(t, w) = g(u_v)`, because `|u_v| = |u(t, w)|`.

  The factors `1/2` and `1/4` belong to `Δ`; for Tao's equation with `½Δ` the phase is
  `x·v − |v|²t/2` (Tao, (3.10), p. 114).
- Fourier side: `u_v(0) = e^{i⟨v, x⟩/2}u(0)` is a modulation by the frequency `v/(4π)`, so §1.1's
  shift `2π(v/(4π))M = (v/2)M` matches the momentum law.

*Needs:* §1.1–§1.2.

### 2.3 The pseudo-conformal transformation

At the mass-critical power `α = 4/d`, prove: for `b ∈ ℝ` and `0 < S ≤ ∞`, if `u` is a solution on
`[0, S)`, then `u_b(t, x) = (1 + bt)^{−d/2} e^{ib|x|²/(4(1 + bt))} u(t/(1 + bt), x/(1 + bt))` is a
solution for the times `t ≥ 0` with `1 + bt > 0` and `t/(1 + bt) < S`. For finite `S` these times
form `[0, S/(1 − bS))` when `bS < 1` and `[0, ∞)` when `bS ≥ 1`; for `S = ∞` they form `[0, −1/b)`
when `b < 0` and `[0, ∞)` when `b ≥ 0`. The transformation preserves the mass and maps solutions
continuous into `Σ` to solutions continuous into `Σ`, but it does not preserve `H¹`. (Cazenave,
(6.7.5)–(6.7.6) and Theorem 6.7.1, pp. 204–205, with Remark 6.7.2, p. 206. Killip–Visan, (2.12),
p. 13, write the whole action of `SL(2, ℝ)` on mass-critical solutions, in which `u_b` is the
matrix with rows `(1, b)` and `(0, 1)`. Tao, (3.11), p. 114, writes the inversion `t ↦ 1/t`
composed with complex conjugation.)

For every `α > 0`, prove that the same `u_b` solves
`i∂ₜu_b + Δu_b = μ(1 + bt)^{dα/2 − 2}|u_b|^α u_b` for those times: an equation with a
time-dependent coefficient, which is constant exactly at `α = 4/d`. At `b = −1`, after the shift
`t ↦ t − 1`, the coefficient is `|t|^{dα/2 − 2}` for `t < 0`, the form §10.3 uses. (Cazenave,
(7.5.3) and (7.5.5), p. 224, at `b = −1`, where his `λ` is `−μ`.)

**Checks.**

- The power is forced. Applying `i∂ₜ + Δ` to `u_b` gives `(1 + bt)^{−d/2−2}` times `(i∂ₜ + Δ)u` at the
  transformed point, while `|u_b|^α u_b` carries `(1 + bt)^{−(α+1)d/2}`. The powers agree exactly
  when `αd/2 = 2`, that is `α = 4/d`.
- `b = 0` gives `u_b = u`, and the transformations form a one-parameter group, `(u_{b′})_b = u_{b+b′}`.
  With `D = 1 + (b + b′)t`, the time and space arguments compose to `t/D` and `x/D`, the
  amplitudes to `D^{−d/2}`, and the phases to `(b + b′)|x|²/(4D)`.
- On the linear equation: `ψ = (1 + bt)^{−d/2}e^{ib|x|²/(4(1 + bt))}`, the transform of the constant
  solution `1`, satisfies `(i∂ₜ + Δ)ψ = 0`. The two terms `±ibd/(2(1 + bt))ψ` cancel, and so do
  the two terms `±b²|x|²/(4(1 + bt)²)ψ`.

*Needs:* §1.2; §2.1.

### Examples

The acceptance examples of this layer are the scaling exponent `s_c`, the Galilean phase with its
momentum and energy laws, and the power `4/d` forced by the pseudo-conformal transformation.

### Dependencies

Layer 1. §2.3 feeds §10.3, and §2.1 the critical theory of §4.2, §5.4 and §6.2.

## Layer 3: nonlinear estimates and the conservation of mass and energy

### 3.1 The power nonlinearity in Lebesgue and Strichartz spaces

Prove, for `α > 0`:
- `g` is continuously differentiable as a map of the real plane, with `∂_z g(z) = μ(α + 2)|z|^α/2`
  and `∂_{z̄} g(z) = μα|z|^{α−2}z²/2`;
- `|g(z) − g(w)| ≤ |μ|(α + 1) max(|z|, |w|)^α |z − w|`;
- `Im(g(z) z̄) = 0`.

With `r = α + 2` and `r′ = (α + 2)/(α + 1)`, Hölder's inequality then gives
`‖g(u) − g(v)‖_{r′} ≤ |μ|(α + 1)(‖u‖_r + ‖v‖_r)^α ‖u − v‖_r`.

With the admissible exponent `q = 4(α + 2)/(dα)` of `r` and an interval `I` of length `T`, Hölder's
inequality in time gives
`‖g(u) − g(v)‖_{L^{q′}(I; L^{r′})} ≤ |μ|(α + 1) T^{1 − dα/4} (‖u‖_{L^q(I;L^r)} + ‖v‖_{L^q(I;L^r)})^α ‖u − v‖_{L^q(I;L^r)}`,
the contraction estimate of §4.1 when `dα < 4`.

For `u ∈ L^r` with weak gradient `∇u ∈ L^r`, prove the chain rule
`∇g(u) = ∂_z g(u)∇u + ∂_{z̄} g(u)∇ū` by approximating `u` with Schwartz functions. Then
`|∇g(u)| ≤ |μ|(α + 1)|u|^α|∇u|`, so `‖∇g(u)‖_{r′} ≤ |μ|(α + 1)‖u‖_r^α‖∇u‖_r`.

See Cazenave, *Semilinear Schrödinger Equations*, Proposition 3.2.5, p. 60, for the nonlinearity
from `L^r` to `L^{r′}` and from `H¹` to `H^{−1}` with `Im g(u)ū = 0`, and (4.6.6)–(4.6.7), p. 111, in
the proof of his Theorem 4.6.1, for the Strichartz-space estimate with its power of `T`.

**Checks.**

- Exponents: `(α + 2)/q = dα/4`, so the time factor is `T^{1 − dα/4}`, a positive power exactly when
  `dα < 4`. At `dα = 4` it is `T⁰ = 1`, and the contraction needs smallness of `‖u‖_{L^q(I;L^r)}`
  instead of `T` (§4.2).
- `α = 2` (the cubic nonlinearity `|z|²z = z²z̄`): `∂_z g = 2μ|z|²`, `∂_{z̄} g = μz²`, and
  `|∂_z g| + |∂_{z̄} g| = 3|μ||z|² = (α + 1)|μ||z|^α`, the operator norm of the real derivative.

*Needs:* Mathlib's `Lp` Hölder inequality and `fderiv`; the weak derivatives of PDE §1.1 for the
gradient bound.

### 3.2 Sobolev and Gagliardo–Nirenberg inequalities

Prove the homogeneous Sobolev embedding: for `0 < s < d/2` and Schwartz `f`,
`‖f‖_{2d/(d−2s)} ≤ C‖D^s f‖₂`, with `D^s` the Riesz derivative of DispersiveHarmonicAnalysis §1.1,
together with its extension by density to `H^s` (Tao, *Nonlinear Dispersive Equations*,
Appendix A, (A.11), p. 335). Route: for Schwartz `f`, `f = c_{d,s}|x|^{s−d} ∗ D^s f`, because the
Fourier transform of `|x|^{s−d}` is `c(2π|ξ|)^{−s}`. That identity follows from the Gaussian
subordination `(2π|ξ|)^{−s} = Γ(s/2)^{−1} ∫_0^∞ t^{s/2−1} e^{−4π²t|ξ|²} dt` and the Fourier transform
of Gaussians. Then apply the Hardy–Littlewood–Sobolev inequality (Tau Ceti; Tao, (A.10), p. 335)
at `p = 2`.

The Gagliardo–Nirenberg inequality `‖f‖_p ≤ C‖f‖₂^{1−θ}‖∇f‖₂^θ` on `H¹`, with `1/p = 1/2 − θ/d`, is
IncompressibleFluids §3.1 (N8) in dimension `d ≥ 2`: there `0 ≤ θ ≤ 1` for `d ≥ 3`, the endpoint
`p = 2*` included, and `0 ≤ θ < 1` for `d = 2`. Prove the case `d = 1`, `0 < θ ≤ 1/2`:
`‖f‖_∞ ≤ ‖f‖₂^{1/2}‖f′‖₂^{1/2}`, and by Hölder's inequality between `L²` and `L^∞`,
`‖f‖_p ≤ ‖f‖₂^{1/2 + 1/p}‖f′‖₂^{1/2 − 1/p}`. Together, for `0 < α < 4/(d − 2)` in every dimension,
`‖f‖_{α+2}^{α+2} ≤ C‖f‖₂^{α+2−dα/2}‖∇f‖₂^{dα/2}` (Cazenave, Theorem 1.3.7, p. 9, with `j = 0`,
`m = 1`, `q = r = 2`; Tao, Appendix A, Proposition A.3, p. 335). With Hölder's inequality for the
differences, it makes the potential term and the energy of §1.1 continuous on `H¹`.

**Checks.**

- Scaling forces the exponent relation. For `f_λ = f(λ·)`: `‖f_λ‖_p = λ^{−d/p}‖f‖_p`,
  `‖f_λ‖₂ = λ^{−d/2}‖f‖₂` and `‖∇f_λ‖₂ = λ^{1−d/2}‖∇f‖₂`. So the two sides scale alike exactly when
  `−d/p = −d/2 + θ`; a version with any other `p` fails as `λ → 0` or `λ → ∞`.
- `θ = 1` is excluded in `d = 2`, where it would give `‖f‖_∞ ≤ C‖∇f‖₂`. That fails for a cut-off of
  `log log(e/|x|)`, a function in `H¹(ℝ²)` unbounded near `0`.
- `d = 1`, `θ = 1/2`: the constant `1` is right, since
  `|f(x)|² = Re∫_{−∞}^x f̄f′ − Re∫_x^∞ f̄f′ ≤ ‖f‖₂‖f′‖₂`.
- The Gaussian `f = e^{−π|x|²}` on `ℝ^d`: `‖f‖₂² = 2^{−d/2}` and `‖∇f‖₂² = πd 2^{−d/2}`. The kinetic
  energy computed in Fourier variables, `∫ (2π|ξ|)² e^{−2π|ξ|²} dξ`, gives the same value, which ties
  the `2π` of `kineticEnergy` to the physical gradient.

*Needs:* DispersiveHarmonicAnalysis §1.1 (the Riesz derivative); Tau Ceti's Hardy–Littlewood–Sobolev
inequality; IncompressibleFluids §3.1 (N8).

### 3.3 The power nonlinearity in `H^s`

By DispersiveHarmonicAnalysis §4.3, the power-nonlinearity corollary of the fractional chain
rule, `‖D^s g(u)‖_p ≤ C(1 + α)|μ| ‖u‖^α_{αp₁} ‖D^s u‖_{p₂}` for `0 < s ≤ 1` and
`1 < p, p₁, p₂ < ∞` with `1/p = 1/p₁ + 1/p₂`, since `g(u) = μ|u|^α u`. Prove its form in the Besov
scale of PDE §7.2: for `0 < s < 1`, `1 ≤ q ≤ ∞`, `1 ≤ p ≤ r ≤ ∞` and `α/σ = 1/p − 1/r` (so
`σ = αpr/(r − p)`, and `σ = ∞` when `p = r`),
`‖g(u)‖_{Ḃ^s_{p,q}} ≤ C‖u‖^α_{σ}‖u‖_{Ḃ^s_{r,q}}`, and the same with `B^s_{p,q}`. (Cazenave,
Proposition 4.9.4, pp. 126–127, proves this for every `g` with `g(0) = 0` and
`|g(z) − g(w)| ≤ C(|z|^α + |w|^α)|z − w|`.)

For `0 < s < d/2` and `0 < α ≤ 4/(d − 2s)`, with `[s] < α` unless `α` is an even integer, and with
`ρ = (α + 2)/(1 + αs/d)`, prove the estimate `‖g(u)‖_{Ḃ^s_{ρ′,2}} ≤ C‖u‖^{α+1}_{Ḃ^s_{ρ,2}}`
(Cazenave–Weissler, *Nonlinear Anal.* 14 (1990), Theorem 3.1, p. 817). They prove it for every
`f` of class `C^{[s]+1}` with `|f^{(k)}(u)| ≤ C|u|^{α+1−k}` for `k ≤ [s] + 1` and, when `α` is an
even integer, `f^{(k)} = 0` for `α + 1 < k ≤ [s] + 1`. For integer `s` under the weaker condition
`s < α + 1`, prove the same estimate with the homogeneous Sobolev spaces `Ḣ^{s,ρ′}` and `Ḣ^{s,ρ}` in
place of the Besov spaces: the proof of their Theorem 1.2 needs this mapping property (p. 811).
Route: their proof in §3, pp. 817–823, with the Besov spaces of PDE §7.2.

**Checks.**

- `α = 2`, `s = 1`: `D¹(|u|²u)` has `L^p` norm comparable to that of `∇(|u|²u)`, which is pointwise at
  most `3|u|²|∇u|`. Hölder gives `‖u‖²_{2p₁}‖∇u‖_{p₂}`, the stated bound with `(1 + α) = 3`.
- Smoothness of the nonlinearity: unless `α` is an even integer, `z ↦ |z|^α z` is `C^k` as a map of
  the real plane exactly for `k < α + 1`, its `k`-th derivatives being homogeneous of degree
  `α + 1 − k`. For `α = 1`, `|z|z` is `C¹` and not `C²`. So `g ∈ C^{[s]+1}` is the condition
  `[s] < α`, and `g ∈ C^s` for integer `s` is `s < α + 1`.
- The Hölder relation behind the estimate: with `1/ρ* = 1/ρ − s/d` (their (1.11)), both `1/ρ′`
  and `α/ρ* + 1/ρ` equal `(α + 1 − αs/d)/(α + 2)` (Cazenave–Weissler, Proposition 1.5 (iv),
  p. 812).
- The range at `d = 5`, `s = 3/2`: the subcritical powers are `α < 4/(d − 2s) = 2`, and `[s] = 1`
  leaves `1 < α < 2` for powers that are not even integers.

*Needs:* DispersiveHarmonicAnalysis §4.3; PDE §7.2 (Besov spaces).

### 3.4 Conservation of mass and energy

Prove: a solution in the sense of §1.2 that satisfies §1.2's Duhamel formula conserves mass. For
`0 < α ≤ 4/(d − 2)`, a solution continuous into `H¹` that lies in `L^q_loc([0, T); W^{1,r})` for an
admissible pair `(q, r)` conserves energy. The proofs work from the integral equation, without
approximating the equation or the data (Ozawa, *Calc. Var. Partial Differential Equations* 25
(2006), Propositions 1 and 2, p. 3 of the Hokkaido University Preprint Series 706 (2005) version;
Machihara–Miyazaki–Ozawa, arXiv:2605.16691v2, Propositions 3.3 and 3.4, pp. 9–10). Both write
`i∂ₜu + ½Δu = f(u)`, which becomes `(NLS)` after `t ↦ 2t` with `f = g/2`. The classical proofs by
regularization are those of Cazenave, Corollary 4.3.4, p. 93, and of Ginibre–Velo, *J. Funct.
Anal.* 32 (1979), Proposition 3.4, p. 20.

Route (Ozawa): `‖u(t)‖₂² = ‖e^{−itΔ}u(t)‖₂²`. Expand the square of Duhamel's formula
`u(0) − i∫_0^t S(−s)g(u(s)) ds`, and exchange the order of the double integral by the Strichartz
duality. Then use `Im(g(u)ū) = 0` (§3.1) for the mass. For the energy use `g = 2∂_{z̄}G`, where
`G(z) = μ|z|^{α+2}/(α + 2)` is the potential density of `E`.

**Checks.**

- Formally, `d/dt M(u) = 2Re⟪u, ∂ₜu⟫ = 2Re⟪u, iΔu − ig(u)⟫ = 2Im⟪u, g(u)⟫ = 0` by `Im(ūg(u)) = 0`.
- Formally, `d/dt E(u) = Re⟪−Δu + g(u), ∂ₜu⟫ = Re⟪i∂ₜu, ∂ₜu⟫ = 0`, using `(NLS)` in the form
  `−Δu + g(u) = i∂ₜu`. The derivative of `∫G(u)` is `Re⟪2∂_{z̄}G(u), ∂ₜu⟫ = Re⟪g(u), ∂ₜu⟫`, which is
  why `E` carries `μ/(α + 2)`.

*Needs:* §1.2, §3.1–§3.2; PDE §8.2.

### Examples

The acceptance examples of this layer are the cubic nonlinearity with its derivative of operator
norm `3|μ||z|²`, the time factor `T^{1 − dα/4}` of the subcritical contraction, the Gaussian
values of `‖f‖₂` and `‖∇f‖₂`, and the formal derivatives of the mass and energy.

### Dependencies

Layer 1; DispersiveHarmonicAnalysis §1.1 and §4.3; IncompressibleFluids §3.1; PDE §1.1, §7.2 and
§8.2; Tau Ceti's Hardy–Littlewood–Sobolev inequality. Layers 4–10 consume this layer.

## Layer 4: the `L²` theory

### 4.1 Subcritical powers

Prove **Tsutsumi's theorem**: for `0 < α < 4/d` and `μ ∈ ℝ`, every `u₀ ∈ L²` has a global solution
`u` on `[0, ∞)` in the sense of §1.2. The solution is unique among solutions on any `[0, T)` with the
same initial value, and it conserves mass (`existsUnique_isNLSSolution_of_mul_lt_four`). The
contraction runs on an interval whose length is bounded below in terms of `‖u₀‖₂` alone, and the
solution depends continuously on `u₀` in `C([0, T]; L²) ∩ L^q(0, T; L^{α+2})` for every `T > 0`
(`tendsto_iSup_enorm_sub_of_mul_lt_four`, for the part in `C([0, T]; L²)`). See Tsutsumi,
*Funkcial. Ekvac.* 30 (1987), Theorem 1.1, p. 116, with continuous dependence at each fixed time,
(1.6); Cazenave, Theorem 4.6.1 (iii)–(iv), pp. 109–110, and Corollary 4.6.5, p. 114;
Linares–Ponce, Theorem 5.2, p. 96; and Tao, Proposition 3.15, p. 135.

Route: run a contraction for Duhamel's formula (§1.2) in `L^∞(0, T; L²) ∩ L^q(0, T; L^{α+2})`,
using the Strichartz estimates of PDE §8.2 and the estimate of §3.1 with its factor
`T^{1 − dα/4}`. Uniqueness in the class comes from the same estimate on the difference of two
solutions. Mass conservation (§3.4) makes the solution global, since the existence time depends
on `‖u₀‖₂` only.

**Checks.**

- `d = 1`, cubic `α = 2 < 4`: `q = 4(α + 2)/(dα) = 8`, so the class is `L⁸_t L⁴_x`. The pair `(8, 4)`
  is admissible in `d = 1` (`2/8 + 1/4 = 1/2`), and the time factor is `T^{1/2}`. The cubic power in
  `d = 2` is `α = 2 = 4/d`, the critical case of §4.2.
- Scaling fixes the power of `‖u₀‖₂` in the existence time. For `dα < 4`, the scaling of §2.1
  multiplies `‖u₀‖₂` by `λ^{2/α − d/2}` and the existence time by `λ^{−2}`. So a lower bound
  `T ≥ c‖u₀‖₂^{−β}` valid for all data must have `β = 2/(2/α − d/2) = 4α/(4 − dα)`, the exponent the
  contraction produces from `T^{1 − dα/4}‖u₀‖₂^α ≲ 1`.

*Needs:* §1.2, §3.1, §3.4; PDE §8.2.

### 4.2 The mass-critical power

At `α = 4/d`, prove the following for every `u₀ ∈ L²` (`exists_maximal_isNLSSolution_of_mul_eq_four`):
- `u₀` has a maximal solution on `[0, T_max)` in the sense of §1.2, so `q = α + 2 = 2 + 4/d`;
- it is unique among solutions on `[0, T)` with `T ≤ T_max`, and it conserves mass;
- if `T_max < ∞`, then `‖u‖_{L^{2+4/d}((0, T_max) × E)} = ∞`;
- the existence time is at least every `T` with `‖S(·)u₀‖_{L^{2+4/d}((0, T) × E)} ≤ ε(d, μ)`, which
  depends on `u₀` itself and not only on `‖u₀‖₂`.

Prove also: there is `ε > 0` such that `‖u₀‖₂² < ε` gives a global solution with
`‖u‖_{L^{2+4/d}((0, ∞) × E)} < ∞`, which scatters in `L²` (`exists_isNLSSolution_tendsto_of_mass_lt`).

See Cazenave, Theorem 4.7.1 (i), (iv) and (v), p. 115, with the existence time in Step 1 of its
proof, p. 116, and Remark 4.7.5, p. 119, for small data; Cazenave–Weissler, *Nonlinear Anal.* 14
(1990), Theorem 1.2, p. 809, at `s = 0`, with the existence time in its proof on p. 825;
Killip–Visan, Theorem 3.4, p. 17, and Corollary 3.5, pp. 19–20, which include the scattering of
solutions that do not blow up; Linares–Ponce, Theorem 5.3, p. 101, and Corollary 5.2, p. 103; and
Tao, Proposition 3.17, p. 137.

Route: the contraction of §4.1 at the exponent `q = α + 2`, where the factor
`T^{1 − dα/4} = 1` is replaced by the smallness of the free evolution's norm on short intervals
(dominated convergence) or on `(0, ∞)` for small data (Strichartz). Scattering is §1.3's criterion
with `g(u) ∈ L^{q′}(0, ∞; L^{q′})`.

**Checks.**

- The existence time is not a function of `‖u₀‖₂`. The scaling `λ^{d/2}u₀(λ·)` of §2.1 preserves
  `‖u₀‖₂` at `α = 4/d` and divides the existence time by `λ²`. So the times of a fixed `L²` norm
  range over `(0, ∞)` or are all infinite, and a positive lower bound in terms of the norm forces
  global existence.
- `d = 1`, `α = 4` (the quintic power): `q = α + 2 = 6`, and `(6, 6)` is admissible in `d = 1`
  (`2/6 + 1/6 = 1/2`).

*Needs:* §1.2–§1.3, §3.1, §3.4; PDE §8.2.

### Examples

The acceptance examples of this layer are the one-dimensional cubic equation with its class
`L⁸_t L⁴_x`, the exponent `4α/(4 − dα)` of the existence time, and the quintic equation on the line
at the mass-critical power.

### Dependencies

Layers 1–3; PDE §8.2.

## Layer 5: the `H¹` theory

### 5.1 Subcritical powers

For `0 < α < 4/(d − 2)` and `μ ∈ ℝ`, prove that every `u₀ ∈ H¹` has a maximal solution `u` on
`[0, T_max)` (`exists_maximal_isNLSSolution_of_kineticEnergy_ne_top`) with these properties:
- `u` is continuous into `H¹` and lies in `L^q_loc([0, T_max); W^{1,α+2})`;
- `T_max(u₀)` is bounded below in terms of `‖u₀‖_{H¹}`;
- `u` conserves mass and energy;
- if `T_max < ∞`, then `‖∇u(t)‖₂ → ∞` as `t → T_max`.

See Cazenave, Corollary 4.3.4, p. 93, for the pure power: local well-posedness in the sense of his
Definition 3.1.5, with conservation of charge and energy. See also Cazenave, Theorem 4.4.1, p. 93
(Kato's method, the existence time depending only on `‖u₀‖_{H¹}` in its proof, p. 96), and
Theorem 4.4.6, p. 98; Kato, *Ann. Inst. H. Poincaré Phys. Théor.* 46 (1987), Theorem I, p. 114,
with the uniqueness class of Theorem 0, p. 114; Ginibre–Velo, *Ann. Inst. H. Poincaré Anal. Non
Linéaire* 2 (1985), Proposition 3.2, p. 326, for `d ≥ 2`, global under the sign conditions of
§8.1; Linares–Ponce, Theorem 5.4, p. 103; and Tao, Proposition 3.19, p. 138, for `d = 3` and
`α ≥ 1` (his `2 ≤ p < 5`, with `p = α + 1`).

By §3.2, `H¹ ⊆ L^{α+2}`, so a solution continuous into `H¹` lies in `L^∞_loc L^{α+2}` and in the
class of §1.2. Route (Kato's method): run a contraction for Duhamel's formula in
`L^∞(0, T; H¹) ∩ L^q(0, T; W^{1,α+2})` for the metric of `L^∞(0, T; L²) ∩ L^q(0, T; L^{α+2})`,
with §3.1's derivative bound and the Sobolev embedding of §3.2. Energy conservation (§3.4) and the
`H¹` bound on the existence time give the blow-up alternative.

**Checks.**

- `d = 3`, cubic `α = 2 < 4`: `q = 16/6 = 8/3`, and `(8/3, 4)` is admissible in `d = 3`
  (`3/4 + 3/4 = 3/2`). In `d = 3` the quintic power `α = 4 = 4/(d − 2)` is the energy-critical case
  of §5.4. In `d ≤ 2` every `α > 0` is subcritical here.
- The blow-up alternative is in `‖∇u‖₂`, not in `‖u‖₂`: mass is conserved, so `‖u(t)‖₂ = ‖u₀‖₂` stays
  bounded up to `T_max(u₀)`.

*Needs:* §1.2, §3.1–§3.2, §3.4; PDE §8.2.

### 5.2 Unconditional uniqueness

Prove: for `0 < α < 4/(d − 2)`, two solutions on `[0, T)` with the same initial value coincide when
both are bounded in `H¹` on every `[0, T′]` with `T′ < T`
(`eqOn_of_isNLSSolution_of_kineticEnergy_le`). See Cazenave, Proposition 4.2.1, p. 84, for weak
`H¹`-solutions; Kato 1987, Theorem 0, p. 114, in `L^∞(0, T; L² ∩ L^{α+2})`; and Ginibre–Velo 1985,
Proposition 3.1, p. 325, in `L^∞(I; H¹)` for `d ≥ 2`.

By §3.2 the integrability condition of §1.2 holds automatically for functions bounded in `H¹`, so
no auxiliary space enters the hypothesis. Route: Strichartz estimates for the difference at an
admissible pair chosen from the `H¹` bound (Kato's argument).

**Checks.**

- In `d = 1` the bound `‖u(t)‖_∞ ≤ ‖u(t)‖₂^{1/2}‖∂ₓu(t)‖₂^{1/2}` of §3.2 makes the nonlinearity
  locally Lipschitz in `L²` on `H¹`-bounded sets, and Gronwall's inequality in `L²` gives uniqueness
  without Strichartz estimates.

*Needs:* §1.2, §3.1–§3.2; PDE §8.2.

### 5.3 Continuous dependence

Prove (`exists_tendsto_h1DistSq_of_tendsto`): let `0 < α < 4/(d − 2)`, let `u` be a solution on
`[0, T)` continuous into `H¹`, and let `T₁ < T`. If `u₀ₙ → u(0)` in `H¹`, then for large `n` the
solutions `uₙ` from `u₀ₙ` exist on `[0, T₁)`, and `sup_{t < T₁} ‖uₙ(t) − u(t)‖_{H¹} → 0`. So `T_max(·)`
is lower semicontinuous on `H¹`.

See Kato 1987, Theorem I′, p. 114; Cazenave, Corollary 4.3.4, p. 93, through Definition 3.1.5 (iv),
p. 57, and Corollary 4.4.7, p. 102, where the conservation of energy upgrades the convergence of
Theorem 4.4.6 (ii), p. 98, to `C([0, T]; H¹)`; and Cazenave–Weissler 1990, Theorem 1.2, p. 809, at
`s = 1`.

Route: Strichartz estimates give convergence in `L^∞L² ∩ L^qL^{α+2}` on `[0, T₁)`. Convergence of
the gradients follows from the conservation of energy and mass, which give convergence of the
`H¹` norms, together with the weak convergence in `H¹`.

**Checks.**

- `μ = 0`: `‖S(t)u₀ₙ − S(t)u₀‖_{H¹} = ‖u₀ₙ − u₀‖_{H¹}` for every `t`, the unitarity of `S(t)` on `H¹`;
  continuous dependence holds with constant `1` on every interval.

*Needs:* §3.4, §5.1–§5.2; PDE §8.2.

### 5.4 The energy-critical power

For `d ≥ 3` and `α = 4/(d − 2)`, prove that every `u₀ ∈ H¹` has a maximal solution on `[0, T_max)`
with these properties:
- it is continuous into `H¹`, unique among solutions continuous into `H¹`, and conserves mass and
  energy;
- it exists on every `[0, T]` with `‖∇S(·)u₀‖_{L^γ(0, T; L^ρ)} ≤ δ(d, μ)`, where
  `(γ, ρ) = (2d/(d − 2), 2d²/(d² − 2d + 4))`, so its existence time depends on `u₀` itself;
- if `T_max < ∞`, then `‖∇u‖_{L^q((0, T_max); L^r)} = ∞` for every admissible pair `(q, r)` with
  `2 < r < d`;
- `‖∇u₀‖₂ ≤ ε(d, μ)` gives `T_max = ∞`.

See Cazenave, Theorem 4.5.1, p. 103, with uniqueness among strong `H¹`-solutions in
Proposition 4.2.5, p. 87, the existence time in (4.5.18), p. 106, and small data in
Remark 4.5.4 (i), pp. 108–109; Cazenave–Weissler 1990, Theorems 1.1 (v) and 1.2, p. 809, at
`s = 1`; Linares–Ponce, Theorem 5.5, p. 105, and Corollary 5.4, p. 107; and Tao,
Proposition 3.21, pp. 139–140, for `d = 3`.

Their continuous dependence holds in `C([0, T]; H¹)` except in the focusing case, where they obtain
it in `L^p(0, T; H¹)` for `p < ∞`.

**Checks.**

- `d = 3`: `α = 4` and `2* = 6 = α + 2`, so the potential energy is controlled by the
  Gagliardo–Nirenberg–Sobolev endpoint `‖f‖₆ ≲ ‖∇f‖₂` of PDE §1.4 and not by a power of `T`.

*Needs:* §1.2, §3.1–§3.2; PDE §1.4, §8.2.

### Examples

The acceptance examples of this layer are the three-dimensional cubic equation with its pair
`(8/3, 4)`, the one-dimensional uniqueness argument by Gronwall's inequality, and the free flow,
whose continuous dependence has constant `1`.

### Dependencies

Layers 1–3; PDE §1.4 and §8.2. Layers 7–10 consume this layer.

## Layer 6: the `H^s` theory

### 6.1 Subcritical powers

For `0 < s < d/2` and `0 < α < 4/(d − 2s)`, with `⌈s⌉ − 1 < α` when `α` is not an even integer,
prove that every `u₀ ∈ H^s` has a maximal solution `u` on `[0, T_max)`
(`exists_maximal_isNLSSolution_of_sobolevNormSq_ne_top`). Its properties:
- `u` is continuous into `H^s`, lies in the Strichartz spaces at regularity `s`, and is a solution
  in the sense of §1.2;
- `T_max(u₀)` is bounded below in terms of `‖u₀‖_{H^s}`;
- if `T_max < ∞`, then `‖u(t)‖_{H^s} → ∞` as `t → T_max`;
- `u` is unique in the auxiliary space `L^γ_loc([0, T_max); B^s_{ρ,2})`, with `ρ = (α + 2)/(1 + αs/d)` and
  `γ = 4(α + 2)/(α(d − 2s))`.

For non-integer `s` the condition `⌈s⌉ − 1 < α` is `[s] < α`; for integer `s` it is `s < α + 1`.
See Cazenave–Weissler 1990, Theorem 1.1, p. 809, with (1.4)–(1.7), p. 808, for non-integer `s`,
and Theorem 1.2, p. 809, with (1.9), for integer `s`; Cazenave, Theorem 4.9.1, pp. 125–126, for
`0 < s < min(1, d/2)`, and Theorem 4.9.9, p. 133, for `1 < s < d/2` with `[s] < α`; and Kato,
*J. Anal. Math.* 67 (1995), Theorem 4.1, p. 291, and Corollary 4.3, p. 292, with unconditional
uniqueness in `C([0, T); H^s)` under the conditions of its Corollary 2.3, p. 285.

Route: a contraction in `L^∞(0, T; H^s) ∩ L^γ(0, T; B^s_{ρ,2})`, with the Strichartz estimates of
PDE §8.2 shifted to regularity `s` and the estimates of §3.3.

**Checks.**

- `s = 1` recovers §5.1: `4/(d − 2s) = 4/(d − 2)`, and `⌈1⌉ − 1 = 0 < α` always.
- `s → 0` recovers the range `α < 4/d` of §4.1, which is the limit of `4/(d − 2s)`.
- `d = 5`, `s = 3/2`: the range is `α < 2`, with `1 < α` unless `α` is an even integer, as in §3.3.

*Needs:* §1.2, §3.3; PDE §7.2 and §8.2.

### 6.2 Critical powers

At `α = 4/(d − 2s)`, for `0 < s < d/2` and the smoothness condition of §6.1, prove the following:
- `u₀ ∈ H^s` has a maximal solution continuous into `H^s`, whose existence time depends on `u₀`
  itself;
- there is `ε(d, s, μ) > 0` such that `‖D^s u₀‖₂ ≤ ε` gives `T_max = ∞`.

See Cazenave–Weissler 1990, Theorem 1.1 (i) and (v), p. 809, with the time of existence in its
proof on p. 825; and Cazenave, Theorem 4.9.7, p. 130, and Theorem 4.9.10, p. 133, with
Remark 4.9.8, pp. 132–133, for small data. Route: §4.2's argument at regularity `s`, with the
homogeneous Strichartz norms of the free evolution as the small quantity.

**Checks.**

- The critical scaling: `‖λ^{2/α}u₀(λ·)‖_{Ḣ^s} = λ^{s − s_c}‖u₀‖_{Ḣ^s}`, and `s = s_c` exactly when
  `α = 4/(d − 2s)`. So a lower bound on the existence time in terms of `‖u₀‖_{H^s}` fails as in §4.2.

*Needs:* §6.1, §2.1; PDE §8.2.

### 6.3 Continuous dependence in `H^s`

For `0 < s < min(1, d/2)` and `0 < α ≤ 4/(d − 2s)`, prove: if `u₀ₙ → u₀` in `H^s`, then
`T_max(u₀) ≤ lim inf T_max(u₀ₙ)`, and the solutions converge in `C([0, T]; H^s)` for every
`T < T_max(u₀)`. The convergence also holds in every Strichartz space at regularity `s`.
(Cazenave–Fang–Han, *Ann. Inst. H. Poincaré Anal. Non Linéaire* 28 (2011), Theorem 1.2, p. 2 of
arXiv:1006.2745v2. The pure power satisfies its condition (1.7) at the critical power.)

Cazenave–Weissler's Theorem 1.1 (viii) and Cazenave's Theorem 4.9.1 (iii) obtain convergence only in
`C([0, T]; H^{s−ε})`, and Cazenave's Remark 4.9.6 (iv), p. 130, leaves the lower semicontinuity of
`T_max(·)` unsettled there. Route (Cazenave–Fang–Han, §2): Kato's argument with the Besov estimates of
the difference `g(u) − g(v)`, Lemmas 2.1–2.2, pp. 4–7.

**Checks.**

- At `α ≥ 1` the flow is locally Lipschitz in `H^s` (Cazenave–Fang–Han, Corollary 1.3, p. 3). For
  `0 < α < 1` the derivative of `g` is only `α`-Hölder near `0`, and the statement is continuity
  only.

*Needs:* §6.1, §3.3; PDE §7.2.

### 6.4 Smooth solutions

For an integer `m > d/2`, prove the following when `α` is an even integer or `m < α + 1`, so that
`g` is `C^m` as a map of the real plane:
- every `u₀ ∈ H^m` has a maximal solution continuous into `H^m`;
- if `T_max < ∞`, then `‖u(t)‖_{H^m} → ∞`;
- `u` conserves mass and energy.

(Cazenave, Theorem 4.10.1, p. 134, which also gives `lim sup ‖u(t)‖_∞ = ∞` at a finite `T_max(u₀)`.)
Route: `H^m` is an algebra for `m > d/2` (DispersiveHarmonicAnalysis §3.1 with `p₁ = q₂ = 2`), and
`g` maps bounded sets of `H^m` to bounded sets continuously (Cazenave, Lemma 4.10.2, p. 134).

**Checks.**

- `d = 1`, `m = 1`: `H¹(ℝ) ⊆ L^∞`, and the cubic equation is locally well posed in `H¹` by a
  contraction in `C([0, T]; H¹)` alone, without Strichartz estimates.

*Needs:* §1.2; DispersiveHarmonicAnalysis §3.1; Mathlib's
`TemperedDistribution.MemSobolev.fourier_memL1` for `H^m ⊆ L^∞`.

### Examples

The acceptance examples of this layer are the range `1 < α < 2` at `d = 5`, `s = 3/2`, the limits
`s = 1` and `s → 0`, and the one-dimensional cubic equation in `H¹` as an `H^m` theory.

### Dependencies

Layers 1–3; PDE §7.2 and §8.2; DispersiveHarmonicAnalysis §1.1 and §3.1.

## Layer 7: conservation of momentum

### 7.1 Momentum

Prove: for `0 < α < 4/(d − 2)`, every solution continuous into `H¹` conserves the momentum
`P(u) = Im∫ū∇u` (`momentum_eq_of_isNLSSolution`). (Machihara–Miyazaki–Ozawa, Proposition 3.5,
p. 10; Cazenave states the law formally, (3.1.5), p. 56.) Route: Ozawa's argument of §3.4 for the
integral equation, applied to `∇u`.

**Checks.**

- Galilean consistency: by §2.2, `P(u_v(t)) = P(u(t)) + (v/2)M(u(t))`. Their difference `(v/2)M`
  is constant by mass conservation, so conservation for `u` and for `u_v` are equivalent.
- Real data: if `u₀` is real, `conj(u(−t))` and `u(t)` solve `(NLS)` from the same data. Uniqueness
  (§5.2) makes them equal, and `P(conj f) = −P(f)` then gives `P(u(t)) = −P(u(−t))`. With
  conservation this forces `P ≡ 0 = P(u₀)`.

*Needs:* §1.1, §3.4, §5.1.

### Examples

The acceptance examples of this layer are the Galilean shift `(v/2)M` of the momentum and the
momentum of real data.

### Dependencies

Layers 1, 3 and 5; PDE §8.2.

## Layer 8: global existence

### 8.1 Energy bounds

Prove the following for `0 < α < 4/(d − 2)` and `u₀ ∈ H¹`:
- **Defocusing.** If `μ = 1`, then `T_max = ∞` and `‖∇u(t)‖₂² ≤ 2E(u₀)` for all `t ≥ 0`
  (`exists_global_isNLSSolution_of_defocusing`).
- **Focusing below the mass-critical power.** If `μ = −1` and `α < 4/d`, then `T_max = ∞` and
  `sup_t ‖u(t)‖_{H¹} < ∞` (`exists_global_isNLSSolution_of_focusing`).

See Cazenave, Theorem 6.1.1, pp. 163–164, Corollary 6.1.2, p. 164, and Remark 6.8.1 (i)–(ii),
p. 208; Linares–Ponce, Theorem 6.2 (i)–(ii), p. 128; and, for `d ≥ 2`, Ginibre–Velo 1979, I,
Theorem 3.1, p. 23, and Ginibre–Velo 1985, Proposition 3.2, p. 326.

Route: the conservation laws (§3.4) and the blow-up alternative (§5.1). In the focusing case the
Gagliardo–Nirenberg inequality of §3.2 gives
`½‖∇u‖₂² ≤ E(u₀) + C M(u₀)^{(α+2)/2 − dα/4}‖∇u‖₂^{dα/2}`, and `dα/2 < 2` bounds `‖∇u‖₂`.

**Checks.**

- The threshold is `dα/2 < 2`, that is `α < 4/d`. At `α = 4/d` the same inequality reads
  `½‖∇u‖₂²(1 − CM(u₀)^{2/d}) ≤ E(u₀)` and bounds `‖∇u‖₂` only for small mass. The sharp mass is that
  of the ground state, which is not part of this roadmap.
- Defocusing: `E(u₀) = ½‖∇u₀‖₂² + (1/(α + 2))∫|u₀|^{α+2} ≥ ½‖∇u(t)‖₂²` by conservation, which is
  the bound `2E(u₀)` with no constant.

*Needs:* §3.2, §3.4, §5.1.

### 8.2 Small data

For `4/d ≤ α < 4/(d − 2)` and `μ ∈ ℝ`, prove that there is `ε > 0` such that `‖u₀‖_{H¹} ≤ ε` gives
`T_max = ∞` and `u ∈ L^q(0, ∞; W^{1,r})` for every admissible pair `(q, r)`. (Cazenave,
Theorem 6.2.1, pp. 165–166; Strauss, *J. Funct. Anal.* 41 (1981), Theorem 8 (b), pp. 124–125, at
`α = 4/d`. Linares–Ponce, Theorem 6.2 (iv), p. 128, gives the global existence for `α > 4/d`.) The
small-data theory at the critical powers is §4.2, §5.4 and §6.2.

Route: the contraction of §5.1 on `(0, ∞)`, whose nonlinear term is bounded by a power `α ≥ 4/d`
of the Strichartz norms. The lower bound `α ≥ 4/d` makes Hölder's inequality close on `(0, ∞)`
without a factor of `T`.

**Checks.**

- A lower bound on `α` cannot be dropped. In `d = 1` with `μ = −1` and `0 < α < 4 = 4/d`,
  `φ₁(x) = ((α + 2)/2)^{1/α} sech^{2/α}(αx/2)` solves `−φ₁″ + φ₁ = |φ₁|^α φ₁`, and for `ω > 0` the
  standing waves `u(t) = e^{iωt}φ_ω`, `φ_ω(x) = ω^{1/α}φ₁(√ω x)`, are global solutions with
  `‖φ_ω‖₂² = ω^{2/α − 1/2}‖φ₁‖₂²` and `‖φ_ω′‖₂² = ω^{2/α + 1/2}‖φ₁′‖₂²`, both tending to `0` as
  `ω → 0`. Their `L^r` norms do not depend on `t`, so they lie in no `L^q(0, ∞; L^r)` with `q < ∞`.
- For `μ = 1` and data in `Σ` the lower bound is not sharp: §10.2 puts those solutions in every
  `L^q(0, ∞; W^{1,r})` for `α > α₀(d)`, and `α₀(d) < 4/d`. At and below `2/d` nothing scatters: for
  `α ≤ 2/d` (for `α ≤ 1` when `d = 1`) no nonzero solution with data in `Σ` scatters even in `L²`
  (Cazenave, Theorem 7.5.2, p. 226).

*Needs:* §3.1–§3.2, §5.1; PDE §8.2.

### Examples

The acceptance examples of this layer are the defocusing bound `‖∇u‖₂² ≤ 2E(u₀)` and the
Gagliardo–Nirenberg exponent `dα/2` with its threshold `4/d`.

### Dependencies

Layers 3 and 5; PDE §8.2. Layer 10 consumes this layer.

## Layer 9: the virial identity and blow-up

### 9.1 The virial identity

Prove (`exists_hasDerivAt_variance`): let `0 < α < 4/(d − 2)` and let `u` be a solution on `[0, T)`
continuous into `H¹` with `|x|u(0) ∈ L²`. Then:
- `|x|u(t) ∈ L²` for every `t ∈ [0, T)`;
- `V(t) = ∫|x|²|u(t)|²` is twice differentiable on `(0, T)`, with `V′(t) = 4 Im∫ ū x·∇u`;
- `V″(t) = 8‖∇u(t)‖₂² + (4dα/(α + 2)) μ ∫|u(t)|^{α+2}`, that is
  `V″ = 16E(u(0)) + (4(dα − 4)/(α + 2)) μ ∫|u|^{α+2}`.

See Cazenave, Proposition 6.5.1, p. 179, with (6.5.5)–(6.5.6), and Remark 6.5.9, p. 188, for the
pure power; Linares–Ponce, Proposition 6.1, pp. 131–132; Glassey, *J. Math. Phys.* 18 (1977),
Lemma (iii)–(iv), p. 1794, for classical solutions; Ikeda–Machihara–Miyazaki–Ozawa,
arXiv:2510.18168, Corollary 6, p. 4, in integrated form for Σ-solutions without a weight; and
Machihara–Miyazaki–Ozawa, Proposition 3.10, p. 12.

The last two write `i∂ₜu + ½Δu = f(u)`, and their identities become these after `t ↦ 2t`. Route:
either Cazenave's, which multiplies by the weights `e^{−ε|x|²}|x|²` and lets `ε → 0`, or the
integral-equation route of Ikeda–Machihara–Miyazaki–Ozawa, through the pseudo-conformal law in
the form of Machihara–Miyazaki–Ozawa, Proposition 3.7, p. 11.

**Checks.**

- Free solutions, `μ = 0`: `V″ = 8‖∇u₀‖₂²` is constant, so `V(t) = V(0) + tV′(0) + 4t²‖∇u₀‖₂²`. For the
  Gaussian `u₀ = e^{−πx²}` on `ℝ`, `V′(0) = 0`, and the formula gives `V(t) = V(0)(1 + 16π²t²)`, with
  `V(0) = 1/(4√2 π)`. The explicit evolution gives the same: `𝓕(S(t)u₀) = e^{−(π + 4π²it)ξ²}` and
  `‖xS(t)u₀‖₂² = (2π)^{−2}‖∂_ξ 𝓕(S(t)u₀)‖₂²`.
- The sign of the second term: in the focusing case `μ = −1` with `dα ≥ 4` it is `≤ 0`, so
  `V″ ≤ 16E(u(0))`. In the defocusing case `μ = 1` every term of `V″` is nonnegative, and `V` is
  convex.

*Needs:* §1.1, §3.4, §5.1.

### 9.2 Glassey's theorem

Prove (`exists_forall_isNLSSolution_le_of_energy_neg`): let `μ = −1`, `4/d ≤ α < 4/(d − 2)`, and
`u₀ ∈ H¹` with `|x|u₀ ∈ L²` and `E(u₀) < 0`. Then there is a finite time `T₀` beyond which no
solution from `u₀` continuous into `H¹` exists. So `T_max(u₀) ≤ T₀`, and `‖∇u(t)‖₂ → ∞` as
`t → T_max(u₀)` (§5.1).

See Glassey, *J. Math. Phys.* 18 (1977), the Theorem, p. 1795, and Corollary 3, p. 1796, for
Schwartz data with `E(u₀) ≤ 0` and his sign condition on `Im∫ r φ̄ ∂_r φ`, at `α > 4/d`; Cazenave,
Theorem 6.5.4, p. 185, following Glassey's method (p. 178), whose condition (6.5.24) holds for the
pure power in the focusing case exactly when `dα ≥ 4`; Linares–Ponce, Theorem 6.3, p. 134, for
`4/d < α < 4/(d − 2)`, and Theorem 6.4, p. 137, at `α = 4/d`; and Kavian, *Trans. Amer. Math.
Soc.* 299 (1987), p. 193, which restates Glassey's theorem, and Proposition 1.2, p. 194, with its
proof in §3, pp. 199–200.

Route: by §9.1, `V″ ≤ 16E(u₀) < 0`. Integrate twice: `0 ≤ V(t) ≤ V(0) + tV′(0) + 8t²E(u₀)`. The
right side is negative beyond its positive root
`T₀ = (V′(0) + √(V′(0)² + 32|E(u₀)|V(0)))/(16|E(u₀)|)`.

**Checks.**

- The time `T₀` is the positive root of `8E(u₀)t² + V′(0)t + V(0) = 0`. For `E(u₀) < 0` it exists
  for every `V′(0)`, so no condition on the sign of `V′(0)` is needed when `E(u₀) < 0`.
- At `dα < 4` the term `(4(dα − 4)/(α + 2))μ∫|u|^{α+2}` is positive for `μ = −1`, the bound
  `V″ ≤ 16E` fails, and §8.1 gives global existence instead.

*Needs:* §5.1, §9.1.

### Examples

The acceptance examples of this layer are the free Gaussian, whose variance grows like
`1 + 16π²t²`, and the explicit blow-up time `T₀`.

### Dependencies

Layers 1, 3 and 5. Layer 10 consumes §9.1.

## Layer 10: scattering

### 10.1 Small-data scattering

Prove (`exists_isNLSSolution_tendsto_of_h1_small`): for `4/d ≤ α < 4/(d − 2)` and `μ ∈ ℝ`, there is
`ε > 0` such that every `u₀` with `‖u₀‖²_{H¹} < ε` has a global solution, bounded in `H¹`, that
scatters in `H¹`. See Cazenave, Theorem 6.2.1, pp. 165–166, with Remark 7.9.6, p. 253, which
derives the scattering; and Strauss 1981, Theorem 8 (b), pp. 124–125, at `α = 4/d`, and Theorem 9
(b)–(d), p. 127, above the Strauss exponent with data also in `L^{1+1/(α+1)}`. Route: §8.2 puts `u`
in `L^q(0, ∞; W^{1,r})`, so `g(u)` and `∇g(u)` lie in dual Strichartz spaces on `(0, ∞)`, and §1.3
applies. The mass-critical small-data scattering in `L²` is §4.2.

Prove also: for `μ ∈ ℝ` and `4/(d + 2) < α < 4/(d − 2)` when `d ≥ 2`, or `α > 2` when `d = 1`,
small data in `Σ` give global solutions that scatter in `Σ` (Cazenave–Weissler, *Comm. Math.
Phys.* 147 (1992), Corollary 4.3, p. 96).

**Checks.**

- The exponents at `α = 4/d`: `g(u) ∈ L^{q′}(0, ∞; L^{q′})` with `q = 2 + 4/d`, because
  `|g(u)| = |u|^{1+4/d}` and `(1 + 4/d)q′ = q`.

*Needs:* §1.3, §8.2; PDE §8.2.

### 10.2 The pseudo-conformal conservation law and decay

Prove: for `0 < α < 4/(d − 2)` and a solution on `[0, T)` continuous into `Σ`,
`‖(x + 2it∇)u(t)‖₂² + (8μt²/(α + 2))∫|u(t)|^{α+2} = ‖xu(0)‖₂² + (4(4 − dα)μ/(α + 2))∫_0^t s∫|u(s)|^{α+2} ds`.

See Cazenave, Theorem 7.2.1, p. 213, with (7.2.3), and, for the defocusing pure power, (7.3.4),
p. 215; Cazenave–Weissler 1992, (1.6), p. 76, in this sign convention; Ginibre–Velo, *J. Funct.
Anal.* 32 (1979), 33–71, Proposition 3.5, p. 57, with `‖xU(−t)u(t)‖`, where
`xS(−t) = S(−t)(x + 2it∇)` (their Lemma 1.2, (1.7), p. 37); and Machihara–Miyazaki–Ozawa,
Proposition 3.7, p. 11.

Prove the decay for `μ = 1`. For `4/d ≤ α < 4/(d − 2)`, `‖u(t)‖_r ≤ C t^{−d(1/2 − 1/r)}` for
`2 ≤ r < 2*` and `t ≥ 1` (Cazenave, Theorem 7.3.1 (i), p. 215). For `0 < α < 4/d` the exponent is
multiplied by `1 − θ(r)`, where `θ(r) = 0` for `r ≤ α + 2` and
`θ(r) = (r − α − 2)(4 − dα)/((r − 2)(2α + 4 − dα))` for `r > α + 2` (Theorem 7.3.1 (ii), p. 216).
For `α > α₀(d)` it follows that `u ∈ L^q(0, ∞; W^{1,r})` and `(x + 2it∇)u ∈ L^q(0, ∞; L^r)` for
every admissible pair `(q, r)` (Corollary 7.3.4, p. 217). Route: at `μ = 1` and `dα ≥ 4` the law
bounds `‖(x + 2it∇)u(t)‖₂` by `‖xu(0)‖₂`. The Gagliardo–Nirenberg inequality of §3.2 applied to
`e^{−i|x|²/(4t)}u(t)`, whose gradient is `(x + 2it∇)u(t)/(2it)` up to a unimodular factor, gives
the decay.

**Checks.**

- The law at `α = 4/d` has no integral term: it is the exact conservation law conjugate to the
  pseudo-conformal symmetry of §2.3.
- It follows from §9.1 and energy conservation. With `V′ = 4Im∫ūx·∇u`:
  - `‖(x + 2it∇)u‖₂² = V − tV′ + 4t²‖∇u‖₂²`;
  - so the left side is `V − tV′ + 8t²E(u(0))`;
  - its derivative is `t(16E − V″) = 4(4 − dα)μ t ∫|u|^{α+2}/(α + 2)` by §9.1.
- Free solutions: `(x + 2it∇)S(t)u₀ = S(t)(xu₀)`, so `‖(x + 2it∇)S(t)u₀‖₂ = ‖xu₀‖₂`.

*Needs:* §1.1, §3.2, §3.4, §5.1, §9.1.

### 10.3 Scattering in `Σ`

Prove (`exists_tendsto_sigma_of_defocusing`): for `μ = 1` and `α₀(d) < α < 4/(d − 2)`, every
`u₀ ∈ Σ` gives a global solution continuous into `Σ` that scatters in `Σ`. Here
`α₀(d) = (2 − d + √(d² + 12d + 4))/(2d)` is the Strauss exponent, the positive root of
`dα² + (d − 2)α − 4 = 0` (Cazenave, (6.3.3), p. 167). Prove also that the wave operators are
defined on all of `Σ` and are bijections, so that the scattering operator is a bijection of `Σ`.

See Tsutsumi, *Ann. Inst. H. Poincaré Phys. Théor.* 43 (1985), Theorems 1.1 and 1.2 and
Corollary 1.3, p. 323, in terms of `p = α + 1` with `γ(n) = α₀(n) + 1`; Ginibre–Velo 1979, II,
Theorem 6.1, p. 70, for `α > 4/d` and `d ≥ 2`; Cazenave–Weissler 1992, Theorems 4.9 and 4.10,
p. 97, which reach `α = α₀(d)` for `d ≥ 3`, and Remark 4.11; and Cazenave, Theorem 7.4.1, p. 220,
Theorem 7.4.4, p. 221, and Theorem 7.5.10, p. 231, with Theorem 7.5.11, p. 231, at `α = α₀(d)`
for `d = 1` and `d ≥ 3`.

Route: for `α ≥ 4/d`, §10.2's decay puts `g(u)` in dual Strichartz spaces at infinity. For
`α₀(d) < α < 4/d`, Tsutsumi transforms the solution by the pseudo-conformal transformation of §2.3,
in its form for general `α`, into a solution of `i∂ₜv + Δv = |t|^{dα/2 − 2}|v|^α v`, which is
singular at `t = 0`, and solves it near `0` in `Σ`.

**Checks.**

- `d = 3`: `α₀(3) = (−1 + 7)/6 = 1`, so in `d = 3` every defocusing power `1 < α < 4` scatters in
  `Σ`, the cubic power `α = 2` included.
- `d = 1`: `α₀(1) = (1 + √17)/2 ≈ 2.56`, so the one-dimensional cubic equation `α = 2` is not
  covered. No nonzero solution of it with data in `Σ` scatters in `Σ` (Cazenave, Remark 7.5.3,
  p. 227). For `α ≤ 1` in `d = 1`, and `α ≤ 2/d` in `d ≥ 2`, none scatters even in `L²`
  (Theorem 7.5.2, p. 226).
- The defining equation: `dα₀² + (d − 2)α₀ − 4 = 0`. At `d = 3`, `3 + 1 − 4 = 0`.

*Needs:* §1.3, §2.3, §5.1, §8.1, §9.1, §10.2; PDE §8.2.

### Examples

The acceptance examples of this layer are the Strauss exponent `α₀(3) = 1`, the identity of the
pseudo-conformal law with the virial identity, and the free solutions, for which
`‖(x + 2it∇)S(t)u₀‖₂` is constant.

### Dependencies

Layers 1–3, 5, 8 and 9; PDE §8.2.

## Layer 11: the Cauchy problem in a domain

`Ω ⊆ E` is open, with the Dirichlet condition built into `H¹₀(Ω)`, and the equation is
`i∂ₜu + Δu + g(u) = 0`. On a bounded domain the Strichartz estimates fail (Cazenave, Remark 2.7.3,
p. 53), so this layer runs the energy method: compactness gives weak solutions for every
gauge-invariant nonlinearity with gradient structure, and well-posedness follows whenever weak
solutions are unique. Uniqueness is proved separately for local nonlinearities in dimensions one and
two.

### 11.1 The Dirichlet Laplacian and solutions in `H¹₀(Ω)`

Take the Dirichlet Laplacian `Δ_Ω` from SchrodingerOperatorsAndSpectralTypes §3.4, applied to `Ω`
with the Euclidean metric: the operator of the form `∫ ∇u · conj(∇v)` on `H¹₀(Ω)` is the
Friedrichs extension `Δ_F ≥ 0` there, and `Δ_Ω = −Δ_F`. Prove:
- the predicate `MemH10` holds for `f ∈ L²` exactly when `f` vanishes outside `Ω` and its
  restriction lies in `H¹₀(Ω)`; extension by zero maps `H¹₀(Ω)` isometrically into `H¹`, with the
  gradient extended by zero, so `kineticEnergy f = ‖∇f‖₂²`, and `H¹₀(E) = H¹`;
- `S_Ω(t) = e^{itΔ_Ω}` is a unitary group on `L²(Ω)` (Stone's theorem) that restricts to an
  isometry group of `H¹₀(Ω)` and extends to one of `H⁻¹(Ω)`, the dual of `H¹₀(Ω)` (Cazenave,
  Theorem 3.3.1, pp. 63–64, for this triple of groups);
- for `m ≥ 1` the resolvent `J_m = (I − Δ_Ω/m)⁻¹` maps `H⁻¹(Ω)` to `H¹₀(Ω)`, is a contraction of
  `Lᵖ(Ω)` for `1 ≤ p < ∞`, and `J_m f → f` as `m → ∞` for `f` in `H¹₀(Ω)`, `L²(Ω)` or `H⁻¹(Ω)`, in
  that space (Cazenave, (3.3.15)–(3.3.19), p. 68), and for `f ∈ Lᵖ(Ω)`, `1 < p < ∞`, in `Lᵖ(Ω)`
  (Proposition 1.5.2, p. 16).

A **weak `H¹₀` solution** on an interval `I ∋ 0` is a `u ∈ L^∞(I, H¹₀(Ω)) ∩ W^{1,∞}(I, H⁻¹(Ω))` with
`i∂ₜu + Δu + g(u) = 0` in `H⁻¹(Ω)` for almost every `t` and `u(0) = u₀`; a **strong** one is
moreover in `C(I, H¹₀(Ω)) ∩ C¹(I, H⁻¹(Ω))`. Local well-posedness in `H¹₀(Ω)` means uniqueness of
weak solutions, a maximal strong solution with the blow-up alternative in `‖u‖_{H¹}` and continuous
dependence (Cazenave, Definitions 3.1.1, 3.1.4 and 3.1.5 with Remark 3.1.6, pp. 56–58). Prove that
weak solutions are continuous into `L²(Ω)` and weakly continuous into `H¹₀(Ω)` (Remark 3.1.2(ii), p.
57, and property (iii) of Cazenave's Section 1.1, p. 1), that they satisfy Duhamel's formula
`u(t) = S_Ω(t)u₀ + i∫_0^t S_Ω(t − s)g(u(s)) ds` in `H⁻¹(Ω)` (Proposition 3.1.3, p. 57), and that,
for `g` with the hypotheses of §11.3, a curve is an `IsDomainSolution` on `[0, T)` exactly when it
is a weak solution on every `[0, T′]`, `T′ < T`.

**Checks.**

- `Ω = (0, π)`, `d = 1`: `sin(kx)` is an eigenfunction of `Δ_Ω` with eigenvalue `−k²`, so
  `S_Ω(t) sin(kx) = e^{−ik²t} sin(kx)`. Its sup norm does not decay, so no dispersive estimate
  holds on a bounded domain, as Remark 2.7.2 (p. 52) says.
- `Ω = E`: `H¹₀(E) = H¹` by density of `C_c^∞`, `Δ_E` is PDE §8.1's Laplacian and `S_E = S`. For
  `g(u) = −μ|u|^α u` with `α < 4/(d − 2)`, a weak solution on `[0, T)` lies in
  `L^∞_loc(L^{α+2})` by §3.2, so it is a solution in the sense of §1.2.

*Needs:* §1.2, §3.2; SchrodingerOperatorsAndSpectralTypes §3.4 (`H¹₀` and the Friedrichs Laplacian
of an open set); PDE §4.2 (`H⁻¹` and Lax–Milgram for `J_m`), §6.1 (the Gelfand triple
`H¹₀ ⊆ L² ⊆ H⁻¹`); Tau Ceti `IsSelfAdjoint.exists_isUnitary_complexGenerator_eq_I_smul` (Stone's
theorem).

### 11.2 Potentials and local nonlinearities on a domain

Prove, for every open `Ω` (Cazenave, Example 3.2.1, Proposition 3.2.2 and Remark 3.2.3,
pp. 58–59):
- for real `V ∈ Lᵖ(Ω)` with `p ≥ 1`, `p > d/2`, the map `g(u) = Vu` is the gradient of
  `G(u) = ½∫V|u|²` on `H¹₀(Ω)`, satisfies `‖Vu‖_{r′} ≤ ‖V‖_p‖u‖_r` with `r = 2p/(p − 1)`, which lies
  in `[2, 2*)` (`r = ∞` when `d = p = 1`), and `Im(g(u)ū) = 0`; `V ∈ Lᵖ + L^∞` splits into two such
  terms.

And for a local nonlinearity (Example 3.2.4, Proposition 3.2.5 and Remarks 3.2.6–3.2.7,
pp. 59–61): let `f(x, s)`, `s ≥ 0`, be real, measurable in `x`, with `f(x, 0) = 0` and
`|f(x, s) − f(x, s′)| ≤ L(K)|s − s′|` for `s, s′ ≤ K`, extended by `f(x, z) = (z/|z|)f(x, |z|)`.
- If `L` is continuous when `d = 1`, and `L(K) ≤ CK^α` with `0 ≤ α < 4/(d − 2)` when `d ≥ 2`, then
  `g(u) = f(x, u)` is the gradient of `G(u) = ∫F(x, |u|)` on `H¹₀(Ω)`, maps `H¹₀`-bounded sets
  Lipschitz from `L^r` to `L^{r′}` with `r = α + 2` (`r = 2` when `d = 1`), and
  `Im(g(u)ū) = 0`.
- If only `L(K) ≤ C(1 + K^α)`, then `g = g₁ + g₂` with `g₁` from `f` cut off at `s = 1` (the
  case `α = 0`) and `g₂` with exponent `α`.

**Checks.**

- `g(u) = −μ|u|^α u` is `f(x, s) = −μs^{α+1}` with `L(K) = |μ|(α + 1)K^α`,
  `F(x, s) = −μs^{α+2}/(α + 2)` and `G(u) = −μ/(α + 2)∫|u|^{α+2}`, so `E = ½‖∇u‖₂² − G` is §1.1's
  energy.
- `r = 2p/(p − 1) < 2* = 2d/(d − 2)` is `p > d/2`; at `p = d/2` the term `Vu` is critical and
  `r = 2*`, excluded. `V ∈ L^∞` is `p = ∞`, `r = 2`.
- `f(x, s) = −μ(s + s^{α+1})` has `L(K) ≤ C(1 + K^α)` but not `L(K) ≤ CK^α`; the split takes
  `f₁ = −μ(s + s^{α+1})` for `s ≤ 1` and `f₁ = −2μ` beyond, with `L₁ ≤ |μ|(α + 2)`, and `f₂ = 0` on
  `[0, 1]`.

*Needs:* §3.1–§3.2, §11.1.

### 11.3 The energy method

Let `g = g₁ + … + g_k`, each `g_j` with Cazenave's hypotheses (3.3.5)–(3.3.8) (pp. 65–66):
`g_j = G_j′` with `G_j ∈ C¹(H¹₀(Ω), ℝ)`; `g_j ∈ C(H¹₀(Ω), L^{ρ_j′}(Ω))` and
`‖g_j(v) − g_j(u)‖_{ρ_j′} ≤ C(M)‖v − u‖_{r_j}` when `‖u‖_{H¹} + ‖v‖_{H¹} ≤ M`, with
`r_j, ρ_j ∈ [2, 2*)` (`[2, ∞]` when `d = 1`); and `Im(g_j(u)ū) = 0`. Set `E(u) = ½‖∇u‖₂² − G(u)`.
Prove:
- **Segal's theorem** (Cazenave, Theorem 3.3.1, pp. 63–65): for `g : L²(Ω) → L²(Ω)` Lipschitz on
  bounded sets, with gradient structure and `Im ∫ g(u)ū = 0` for every `u ∈ L²(Ω)` (Cazenave's
  (3.3.1); `g_m` below satisfies only this integrated form), every `u₀ ∈ L²(Ω)` has a unique global
  solution, which conserves the mass, and conserves the energy when `u₀ ∈ H¹₀(Ω)`. Cazenave quotes
  the local step from Segal; prove it by the contraction principle for Duhamel's formula in
  `C([0, T], L²(Ω))` and the regularity for `u₀ ∈ D(Δ_Ω)` by Grönwall's inequality for the
  difference quotients `(u(t + h) − u(t))/h`.
- **Local weak solutions** (Theorem 3.3.5, p. 66): for every `M` there is `T(M) > 0` such that
  every `u₀ ∈ H¹₀(Ω)` with `‖u₀‖_{H¹} ≤ M` has a weak solution on `(−T(M), T(M))` with
  `‖u‖_{L^∞H¹} ≤ 2M`, `‖u(t)‖₂ = ‖u₀‖₂` and `E(u(t)) ≤ E(u₀)` (for the power nonlinearity,
  `exists_isDomainSolution_of_memH10`). Route (pp. 67–71): solve with `g_m = J_m g(J_m ·)` by
  Segal's theorem; bound the solutions in
  `L^∞(H¹₀) ∩ W^{1,∞}(H⁻¹)` by mass and energy uniformly in `m` (Lemmas 3.3.6–3.3.7, p. 67); pass
  to the limit by weak compactness and the convergence in `C([−T, T], L²)` of Cazenave's
  Proposition 1.3.14 (p. 12), the limit conserving mass by Lemma 3.3.8 (p. 70).
- **Uniqueness gives well-posedness** (Theorem 3.3.9, pp. 71–73): if weak solutions are unique,
  the problem is locally well-posed in `H¹₀(Ω)` and conserves mass and energy.
- **A criterion** (Corollary 3.3.11, p. 73): if `g(0) ∈ L²(Ω)` and `g` is Lipschitz from `L²` to
  `L²` on `H¹₀`-bounded sets, weak solutions are unique, by Duhamel's formula and Grönwall's
  inequality.
- **Global weak solutions** (Theorem 3.4.1, p. 74; Corollary 3.4.2, p. 75; Theorem 3.4.3,
  p. 76): if `G(u) ≤ ½(1 − δ)‖u‖²_{H¹} + C(A)` for `‖u‖₂ ≤ A`, every `u₀` with `‖u₀‖₂ ≤ A` has a
  global weak solution bounded in `H¹`; if the bound holds for every `A`, all are global; if
  `G(u) ≤ ½(1 − δ)‖u‖²_{H¹} + θ(‖u‖₂)` near `0` with `θ(0) = 0` and `G(0) = 0`, small data are
  global.

**Checks.**

- For `g(u) = −μ|u|^α u`, `α < 4/(d − 2)`, (3.3.5)–(3.3.8) hold with `r = ρ = α + 2` by §11.2. For
  `α > 4/(d − 2)`, `α + 2 > 2*` and (3.3.6) fails: those powers are §13.3's.
- Theorem 3.3.5 gives only `E(u(t)) ≤ E(u₀)`: the energy can drop in the weak limit, and equality
  comes with uniqueness in Theorem 3.3.9.
- In the defocusing case `μ = 1`, `G ≤ 0`, so (3.4.1) holds with `δ = 1/2` for every `A`, and
  weak solutions are global on every `Ω`.

*Needs:* §3.2, §11.1–§11.2; Tau Ceti `IsSelfAdjoint.exists_isUnitary_complexGenerator_eq_I_smul`
(Stone's theorem); Mathlib `norm_le_gronwallBound_of_norm_deriv_right_le` (Grönwall's inequality).

### 11.4 Dimensions one and two

Prove:
- **Dimension one** (Cazenave, Theorem 3.5.1 and Corollaries 3.5.2–3.5.3, pp. 77–78): for every
  open `Ω ⊆ E` with `d = 1` and `f` as in §11.2, `H¹₀(Ω) ⊆ L^∞` makes `g` Lipschitz on
  `H¹₀`-bounded sets of `L²`, so weak solutions are unique (for the power nonlinearity with any
  `α > 0`, `eqOn_of_isDomainSolution_of_finrank_eq_one`) and Corollary 3.3.11 gives local
  well-posedness in `H¹₀(Ω)` with conservation of mass and energy. If `F(x, s) ≤ C(1 + s^ν)s²` with
  `ν < 4`, all solutions are global and bounded in `H¹`; for `ν = 4` this holds when `‖u₀‖₂` is
  small; small data in `H¹` are always global. For the power nonlinearity all solutions are global
  when `μ ≥ 0` or `α < 4` (Remark 3.5.4, p. 78;
  `exists_global_isDomainSolution_of_finrank_eq_one`).
- **Dimension two** (Theorem 3.6.1, pp. 78–79, which Cazenave attributes to Vladimirov, citing also
  Ogawa and Ogawa–Ozawa): for every open `Ω ⊆ E` with `d = 2` and `f` with `L(K) ≤ C(1 + K^α)`,
  `α ≤ 2`, weak solutions are unique (for the power nonlinearity with `0 < α ≤ 2`,
  `eqOn_of_isDomainSolution_of_finrank_eq_two`), so the problem is locally well-posed in `H¹₀(Ω)`
  with conservation of mass and energy. Solutions with small `‖u₀‖₂` are global, and all are global
  when `F(x, s) ≤ C(1 + s^ν)s²` with `ν < 2` (Corollary 3.6.2, p. 80); for the power nonlinearity,
  when `μ ≥ 0` or `α < 2` (Remark 3.6.4, p. 80;
  `exists_global_isDomainSolution_of_finrank_eq_two`).

The uniqueness proof estimates `w = v − u` by `½ d/dt‖w‖₂² ≤ C∫(1 + h²)|w|²` with `h = |u| + |v|` in
the `H¹₀`–`H⁻¹` duality, bounds `∫h²|w|²` by `Cp‖w‖₂^{2(p − 2)/p}` for every `p > 2`, and integrates
the resulting differential inequality, letting `p → ∞` (pp. 78–79). The bound rests on Trudinger's
inequality in the form of Remark 1.3.6 (p. 9): for every `M` there are `γ > 0` and `K` with
`∫(e^{γ|u|²} − 1) ≤ K` for all `u ∈ H¹₀(Ω)` with `‖u‖_{H¹} ≤ M`, for every open `Ω ⊆ E`, `d = 2`.
Prove it from Tau Ceti's Trudinger inequality on `W^{1,2}_0` of a set of finite measure,
`TauCeti.W1p.setLIntegral_exp_abs_value_div_rpow_le`: for a test function `φ`, `v = (|φ| − 1)⁺` lies
in `W^{1,2}_0({|φ| > 1/2})`, a set of measure at most `4‖φ‖₂²`, with `‖∇v‖₂ ≤ ‖∇φ‖₂`; bound
`e^{γ|φ|²} − 1` by `C|φ|²` where `|φ| ≤ 2` and by `e^{4γv²}` where `|φ| > 2`, and pass to `u` by
density and Fatou's lemma.

**Checks.**

- `d = 1`, `α = 4` is the mass-critical power of §4.2: the threshold `ν = 4` of Corollary 3.5.2
  is the same.
- `d = 2`, `α = 2`: the cubic equation, mass-critical in `d = 2`. For `μ < 0` Theorem 3.6.1 still
  gives uniqueness, and globality needs small mass, as for the whole plane in §4.2 and §8.1.
- On a bounded `Ω ⊆ ℝ²`, Tau Ceti's Trudinger inequality applies to `|u|`, which lies in
  `W^{1,2}_0(Ω)` with `‖∇|u|‖₂ ≤ ‖∇u‖₂`; the cut-off
  argument is what removes the finite measure.

*Needs:* §3.2, §11.1, §11.2, §11.3; Tau Ceti `TauCeti.W1p.setLIntegral_exp_abs_value_div_rpow_le`
(Trudinger's inequality).

### 11.5 The Brezis–Gallouët theorem

Let `Ω ⊆ E`, `d = 2`, be bounded with `C²` boundary. Brezis and Gallouët allow every domain with
compact smooth boundary, exterior domains included; the bounded case is the one where PDE §5.1
supplies the global `H²` estimate. Prove (Brezis–Gallouët, Theorem 1, p. 677):
for `μ ∈ {1, −1}`, `α = 2` and `u₀ ∈ H²(Ω) ∩ H¹₀(Ω)`, if `μ = 1`, or `μ = −1` and `‖u₀‖₂² < 4`,
then the cubic equation `i∂ₜu + Δu = μ|u|²u` has a unique solution in
`C([0, ∞), H²(Ω) ∩ H¹₀(Ω)) ∩ C¹([0, ∞), L²(Ω))`. Brezis and Gallouët write
`iu_t − Δu + k|u|²u = 0`; the conjugate `conj u` solves the equation here with `μ = k`.

Route (pp. 677–680):
- **The Brezis–Gallouët inequality** (Lemma 2, p. 677, proof p. 678):
  `‖u‖_∞ ≤ C(1 + (log(1 + ‖u‖_{H²}))^{1/2})` for `u ∈ H²(Ω)` with `‖u‖_{H¹} ≤ 1`. Extend `u` to
  `ℝ²` with a bounded extension operator for `H¹` and `H²`, and split `‖û‖₁` at `|ξ| = R` with the
  Cauchy–Schwarz inequality against `(1 + |ξ|)` and `(1 + |ξ|²)`; then take `R = ‖u‖_{H²}`. On
  `E` itself no extension is needed (`exists_eLpNorm_top_le_of_finrank_eq_two`).
- **The product bound** (Lemma 3, p. 678): `‖|u|²u‖_{H²} ≤ C‖u‖²_∞‖u‖_{H²}`, from the
  Gagliardo–Nirenberg inequality `‖∇u‖₄² ≤ C‖u‖_∞‖u‖_{H²}`, proved here for the extension of `u` to
  `ℝ²` by integrating `∫|∇u|⁴` by parts.
- **Local existence** (Lemma 4, pp. 678–679): the contraction principle for Duhamel's formula in
  `C([0, T], D(Δ_Ω))`, `D(Δ_Ω) = H² ∩ H¹₀`, as in the local step of §11.3, gives a maximal solution
  in `C([0, T_max), H² ∩ H¹₀) ∩ C¹([0, T_max), L²)` with `‖u‖_{H²} → ∞` if `T_max < ∞`; `|u|²u`
  maps `H² ∩ H¹₀` to itself, Lipschitz on bounded sets by Lemma 3's bounds applied to
  `|u|²u − |v|²v`.
- **The bounds** (pp. 679–680): mass and energy conservation bound `‖u‖_{H¹}`, through the
  inequality `‖u‖₄⁴ ≤ ½‖u‖₂²‖∇u‖₂²` (the footnote on p. 679) when `μ = −1`; then Duhamel's formula
  for `Δ_Ω u` and Lemmas 2–3 give `y(t) ≤ C + C∫_0^t y(1 + log(1 + y))` for `y = ‖u‖_{H²}`, whence
  `y(t) ≤ e^{c₁e^{c₂t}}`.

The `H²` extension operator is the higher-order reflection across `C²` boundary charts (PDE §1.6's
charts, whose graph functions are `C²` here), which Brezis and Gallouët take as known
(pp. 677–678). The norm equivalence
`‖u‖_{H²} ≈ ‖Δu‖₂ + ‖u‖₂` on `H² ∩ H¹₀` is PDE §5.1's global `H²` estimate.

**Checks.**

- The threshold `‖u₀‖₂² < 4` comes from `‖u‖₄⁴ ≤ ½‖u‖₂²‖∇u‖₂²` and the energy: it is below the
  sharp threshold `‖Q‖₂² ≈ 11.70` of the whole plane, where `Q` solves `ΔQ − Q + Q³ = 0`.
- The bound `e^{c₁e^{c₂t}}` is double exponential; it only shows `T_max = ∞`.
- On `E = ℝ²` the inequality of Lemma 2 fails without the logarithm: `log log(1/|x|)` near `0`
  is in `H¹` and unbounded, so `H¹ ⊄ L^∞`.

*Needs:* §3.2, §11.1, §11.3; PDE §1.6 (boundary charts), §5.1 (global `H²` regularity).

### Examples

- Defocusing NLS on a bounded interval: §11.4 gives global well-posedness in `H¹₀` for every
  `α > 0`.
- Cubic NLS on a disc: §11.4 gives `H¹₀` solutions and §11.5 global `H²` solutions.

### Dependencies

Layer 11 uses Layers 1 and 3, SchrodingerOperatorsAndSpectralTypes §3.4, PDE §4.2 and §6.1, and
Tau Ceti's Stone theorem and Trudinger inequality, and Mathlib's Grönwall inequality; §11.5 uses
PDE §1.6 and §5.1.

## Layer 12: potentials, Hartree terms and confinement

The equation is `i∂ₜu + Δu + g(u) = 0` on `E` with `g(u) = Vu + f(x, u) + (W ⋆ |u|²)u` (Cazenave,
Example 3.2.11, p. 63), and in §12.4–§12.6 with `Δ` replaced by a self-adjoint operator `A ≤ 0`.

### 12.1 The Hartree term and the model nonlinearity

Prove (Cazenave, Example 3.2.8 and Proposition 3.2.9, pp. 61–63, and Remark 3.2.10, p. 63): for
real, even `W ∈ Lᵖ(E)` with `p ≥ 1`, `p > d/4`, the Hartree term `g(u) = (W ⋆ |u|²)u` is the
gradient of `G(u) = ¼∫(W ⋆ |u|²)|u|²` on `H¹`, satisfies
`‖(W ⋆ (uv))w‖_{r′} ≤ ‖W‖_p‖u‖_r‖v‖_r‖w‖_r` with `r = 4p/(2p − 1) ∈ [2, 2*)`, and
`Im(g(u)ū) = 0`; `W ∈ Lᵖ + L^∞` splits into two such terms. Hence `g` of Example 3.2.11, with
`V ∈ Lᵖ + L^∞` (`p ≥ 1`, `p > d/2`), `f` as in §11.2 and `W ∈ L^q + L^∞` even (`q ≥ 1`,
`q > d/4`), is a sum `g₁ + … + g₆` of terms with the hypotheses of §11.3, and
`G(u) = ∫(½V|u|² + F(x, |u|) + ¼(W ⋆ |u|²)|u|²)`. For `f(x, u) = −μ|u|^α u` this `g` is
`potentialNonlinearity`.

**Checks.**

- Evenness gives `∫(W ⋆ (uv̄))|w|² = ∫(W ⋆ |w|²)uv̄`, which makes `G′ = g`; for odd `W`, `G = 0`.
- `d = 3`, `W = |x|^{−1}`: `W1_{B₁} ∈ Lᵖ` exactly for `p < 3`, so `p = 2 > 3/4` applies with
  `W1_{B₁ᶜ} ∈ L^∞`. `W = δ` is excluded, though it formally gives the cubic term `|u|²u`.
- Cazenave's statement of Proposition 3.2.9 (v) reads "for all `u ∈ ℝᴺ`" and (3.2.21) takes
  `u : ℝᴺ → ℝ`; both mean complex `u ∈ H¹`.

*Needs:* §3.2, §11.2–§11.3; IncompressibleFluids §2.1 (Young's convolution inequality).

### 12.2 Well-posedness in `H¹` and in `L²`

Prove:
- **`H¹`** (Cazenave, Theorem 4.3.1 and Corollary 4.3.3, p. 92): for `g` as in §12.1 the equation is
  locally well-posed in `H¹` and conserves the mass and `E(u) = ½‖∇u‖₂² − G(u)`, which is
  `potentialNLSEnergy` for a power `f` (`exists_maximal_isDomainSolution_univ_of_potential`). By
  §11.3 only uniqueness is needed, and it holds because two weak `H¹` solutions satisfy Duhamel's
  formula and the Strichartz estimates of PDE §8.2 bound their difference (Proposition 4.2.3, p.
  85).
- **`L²`** (Theorem 4.6.4, p. 113, and Corollary 4.6.5, p. 114): for `V ∈ L^ρ + L^∞` with
  `ρ ≥ 1`, `ρ > d/2`, `W ∈ L^ν + L^∞` with `ν ≥ 1`, `ν > d/2`, and `f(x, ·)` with `f(x, 0) = 0`
  and `|f(x, z₁) − f(x, z₂)| ≤ C(1 + |z₁|^α + |z₂|^α)|z₁ − z₂|`, `0 ≤ α < 4/d`, every `u₀ ∈ L²`
  has a unique solution in `C([0, T], L²) ∩ L^q(0, T; L^r)` with the conclusions of §4.1; when
  `V`, `W` are real and `f(x, z)z̄` is real, the mass is conserved and the solution is global. The
  proof is §4.1's contraction, with each term in its own dual Strichartz space.

**Checks.**

- `V = W = 0`, `f = −μ|u|^α u`: the `H¹` statement is §5.1 and the `L²` statement is §4.1.
- `d = 3`, Coulomb `V = c|x|^{−1}`: `V1_{B₁} ∈ Lᵖ` exactly for `p < 3`, so `p = 2 > 3/2` applies.
  For `V = c|x|^{−2}`, `V1_{B₁} ∈ Lᵖ` needs `p < 3/2`, which collides with `p > 3/2`: the
  inverse-square potential is critical and excluded.
- For the `L²` theory `W ∈ L^ν`, `ν > d/2`, is stronger than the `H¹` condition `q > d/4`: the
  Hartree term must be controlled without derivatives.

*Needs:* §3.1, §4.1, §11.3, §12.1; PDE §8.2.

### 12.3 Global existence and blow-up

Prove:
- **Global existence** (Cazenave, Theorem 6.1.1 and Corollary 6.1.2, pp. 163–164): if
  `F(x, s) ≤ As²(1 + s^ν)` with `0 ≤ ν < 4/d` and `W⁺ ∈ L^σ + L^∞` with `σ ≥ 1`, `σ ≥ d/2`
  (`σ > 1` if `d = 2`), every `H¹` solution of §12.2 is global and bounded in `H¹` (for a power
  `f`, `exists_global_isDomainSolution_univ_of_potential`).
- **The virial identity** (Proposition 6.5.1, p. 179): if moreover `x · ∇V ∈ L^σ + L^∞` with
  `σ ≥ 1`, `σ > d/2`, `f` does not depend on `x`, and `x · ∇W ∈ L^δ + L^∞` with `δ ≥ 1`,
  `δ > d/4`, then for `|x|u₀ ∈ L²` the variance `v(t) = ∫|x|²|u|²` is `C²` with
  `v′ = 4 Im ∫ ū x · ∇u` and `v″ = 16E(u₀) + I₁ + I₂ + I₃`, where
  `I₁ = ∫(8(d + 2)F(|u|) − 4d Re(f(u)ū))`, `I₂ = 8∫(V + ½x · ∇V)|u|²` and
  `I₃ = 4∫((W + ½x · ∇W) ⋆ |u|²)|u|²`.
- **Blow-up** (Theorem 6.5.4, p. 185): if also `2(d + 2)F(s) ≤ dsf(s)`, `V + ½x · ∇V ≤ 0` and
  `W + ½x · ∇W ≤ 0`, then `E(u₀) < 0` forces `T_max < ∞`, since `v(t)` lies below a quadratic
  polynomial with leading coefficient `8E(u₀)`.

**Checks.**

- `V = W = 0`, `f = −μ|u|^α u`: `∫(8(d + 2)F − 4d Re(fū)) = 4μ(dα − 4)/(α + 2) · ‖u‖_{α+2}^{α+2}`,
  the identity of §9.1, and `2(d + 2)F ≤ dsf` is `μ(dα − 4) ≤ 0`; with `E(u₀) < 0` it is `μ = −1`,
  `dα ≥ 4`, Glassey's case of §9.2.
- `V = c|x|^{−a}` with `0 < a < 2`: `V + ½x · ∇V = c(1 − a/2)|x|^{−a} ≤ 0` exactly when `c ≤ 0`.
  In this sign convention `E` contains `−½∫V|u|²`, so `c ≤ 0` is a repulsive potential.
- The Hartree term with `W = c|x|^{−2}` gives `W + ½x · ∇W = 0`: the inverse-square interaction
  scales like the mass-critical power and drops out of the virial identity.

*Needs:* §3.2, §9.1, §12.2.

### 12.4 Generators with a local dispersive estimate

Let `A ≤ 0` be self-adjoint on `L²(Ω)`, `X_A` its form domain normed by `‖u‖₂² − (Au, u)`, and
`T(t) = e^{itA}`. Prove:
- **Local Strichartz estimates** (Cazenave, Theorem 2.7.1, pp. 51–52): if
  `‖T(t)‖_{L¹ → L^∞} ≤ K|t|^{−d/2}` for `0 < |t| < t₀`, then `T` and its Duhamel integral satisfy
  the Strichartz estimates on every bounded interval, at admissible pairs with `q > 2`, with
  constants depending on `K` and `1 + T/t₀`.
- **The abstract theorem** (Theorems 3.7.1 and 4.12.1, pp. 80–81 and 143–144): if `X_A ⊆ Lᵖ(Ω)` for
  `2 ≤ p < 2*`, the resolvents satisfy `‖(I − λA)⁻¹f‖_p ≤ C‖f‖_p` for `f ∈ L² ∩ Lᵖ`, with `C`
  independent of `λ > 0`, for `(2*)′ ≤ p ≤ 2*` (`2d/(d + 2) ≤ p ≤ 2d/(d − 2)` when `d ≥ 3`,
  `1 ≤ p ≤ ∞` when `d ≤ 2`), `T` has the local dispersive estimate above, and `g = g₁ + … + g_k`
  satisfies (3.7.3)–(3.7.6), the hypotheses of §11.3 with `H¹₀` replaced by `X_A`, then the equation
  `i∂ₜu + Au + g(u) = 0` is locally well-posed in `X_A` and conserves the mass and
  `E(u) = ½(‖u‖²_{X_A} − ‖u‖₂²) − G(u)`. If for every `M > 0` there are `K(M)` and `ε(M) > 0` with
  `G(u) ≤ K(M) + ½(1 − ε(M))‖u‖²_{X_A}` on `‖u‖₂ ≤ M`, all solutions are global (Remark 4.12.2, p.
  144).
- **`D(A)` solutions** (Theorem 5.7.1, p. 160): if a Banach space `D(A) ⊆ Y ⊆ L²` has
  `‖u‖_Y ≤ ε‖u‖_{D(A)} + C_ε‖u‖₂` for every `ε > 0`, and each `g_j` satisfies the hypotheses of
  Theorem 4.12.3 (p. 144) on `Y` (`g_j ∈ C(Y, L²)` bounded on bounded sets, and Lipschitz from
  `L^{r_j}` to `L^{ρ_j′}` on bounded sets of `Y`), then for `u₀ ∈ D(A)` the solution lies in
  `C([0, T_max), D(A)) ∩ C¹([0, T_max), L²)`.

Cazenave writes the dispersive estimate (4.12.2) for all `t ≠ 0`, but the estimates of
§12.5–§12.6 hold only for small `|t|`; Theorem 2.7.1's local hypothesis is what the proofs use.

**Checks.**

- `A = Δ`, `Ω = E`: `X_A = H¹`, the estimate holds for all `t` with `K = (4π)^{−d/2}`, and the
  theorem is §12.2.
- `A = Δ_Ω` on a bounded `Ω`: the local dispersive estimate fails at every `t ≠ 0` (Cazenave,
  Remark 2.7.2, p. 52: `e^{itΔ_Ω}` would map `L²(Ω) ⊆ L¹(Ω)` onto `L²(Ω)` inside `L^∞`), so this
  section does
  not apply, and Layer 11's energy method is what remains.

*Needs:* §11.3, §12.2; PDE §8.1 (the time-pairing argument for Strichartz estimates); Tau Ceti
`IsSelfAdjoint.exists_isUnitary_complexGenerator_eq_I_smul` (Stone's theorem).

### 12.5 Harmonic potentials

Let `U(x) = ¼ Σ_j ω_j² ⟪x, e_j⟫²` for an orthonormal basis `(e_j)` of `E` and `ω_j ≥ 0`, and
`A_U = Δ − U` with `D(A_U) = {u ∈ H¹ : U|u|² ∈ L¹, Δu − Uu ∈ L²}`. Prove (Cazenave, §9.2,
pp. 287–291):
- `A_U` is self-adjoint and `≤ 0` with form domain `X = {u ∈ H¹ : U|u|² ∈ L¹}`
  (Lemmas 9.2.1–9.2.2, pp. 288–289), and `‖(I − λA_U)⁻¹f‖_p ≤ ‖f‖_p` for `f ∈ L² ∩ Lᵖ`, `λ > 0`
  and `1 ≤ p < ∞` (Lemma 9.2.3, p. 289), hence also for `p = ∞`, letting `p → ∞`;
- **Mehler's formula**: in one dimension, for `0 < |t| < π/ω`, `e^{it(∂² − ω²x²/4)}` has the kernel
  `(ω/(4πi sin(ωt)))^{1/2} exp(iω((x² + y²) cos(ωt) − 2xy)/(4 sin(ωt)))`, and `e^{itA_U}` is the
  tensor product of these over the coordinates `⟪x, e_j⟫` (Remark 9.2.5, p. 289). Route: for
  `u ∈ C_c^∞` the integral against this kernel solves `i∂ₜv + A_U v = 0` classically, lies in
  `D(A_U)`, and tends to `u` in `L²` as `t → 0`, as the free kernel does (PDE §8.1), so it is
  `e^{itA_U}u`;
- hence the local dispersive estimate
  `‖e^{itA_U}‖_{L¹ → L^∞} = Π_j (ω_j/(4π|sin(ω_j t)|))^{1/2} ≤ C|t|^{−d/2}` for `0 < |t| ≤ δ`,
  `δ < π/(2 max_j ω_j)`, where a factor with `ω_j = 0` reads `(4π|t|)^{−1/2}` and every `δ > 0`
  works when all `ω_j` vanish (Lemma 9.2.4, p. 289, for this `U`).

Then §12.4 gives (Theorem 9.2.6, p. 290): for `g` as in §12.1, local well-posedness in `X` with
conservation of mass and of `E(u) = ½‖∇u‖₂² + ½∫U|u|² − G(u)`, and `D(A_U)` regularity; global
solutions for small data in `X` (Remark 9.2.7) and for every datum when `W⁺ ∈ L^q + L^∞`,
`q > d/2`, and `F(x, s) ≤ C(1 + s^ν)s²`, `ν < 4/d` (Remark 9.2.8, p. 290); and unique global `L²`
solutions when `α < 4/d` and `W ∈ L^q + L^∞`, `q > d/2` (Theorem 9.2.9, pp. 290–291).

Cazenave states Lemma 9.2.4 for every `U ∈ C^∞` with `U ≥ 0` and `∂^βU ∈ L^∞` for `|β| ≥ 2`, and
cites "Oh [277], proposition 2.2" for it. The book's reference [277] is Oh's paper in *Comm.
Partial Differential Equations* 13 (1988), which has no such proposition and no dispersive
estimate: its Definition 2.1 (p. 1501) defines the class `(V)_a`, Remark 2.2 comments on it, and
its Cauchy problem is referred to another paper of Oh (p. 1518), which the book does not list.
This roadmap proves the estimate only for the harmonic potentials above, where Mehler's formula
gives it.

**Checks.**

- `ω_j → 0`: the kernel tends to `(4πit)^{−1/2}e^{i(x − y)²/(4t)}`, the free kernel, and the bound
  to `(4π|t|)^{−d/2}`.
- At `t = π/ω` (all `ω_j = ω`) the bound is infinite: `e^{iπA_U/ω}` is `u ↦ u(−x)` up to a
  constant phase, which is not bounded from `L¹` to `L^∞`; the estimate is only local, as §12.4
  allows.
- `U = 0` is the free equation, and the theorem is §12.2.

*Needs:* §12.1, §12.3–§12.4; PDE §4.2 (Lax–Milgram), §8.1 (the free kernel).

### 12.6 A constant magnetic field

In `E = ℝ³` let `a(x) = (b/2)(−x₂, x₁, 0)`, the potential of the field `(0, 0, b)`, and
`A_b u = (∇ + ia)²u = Δu + 2ia · ∇u − |a|²u`. Prove (Cazenave, §9.1, pp. 283–287):
- `A_b` is self-adjoint and `≤ 0` with form domain `X = {u ∈ L² : ∇u + iau ∈ L²}`, by
  Lax–Milgram (Lemma 9.1.1, p. 283);
- the diamagnetic inequality `|∇|u|| ≤ |∇u + iau|` a.e., hence `X ⊆ Lᵖ` for `2 ≤ p ≤ 6`, and
  `D(A_b) ⊆ Lᵖ` for `2 ≤ p ≤ ∞` (Lemma 9.1.2, p. 284);
- `(I − λA_b)⁻¹` is a contraction of `Lᵖ` (Lemma 9.1.3, pp. 284–285);
- the local dispersive estimate
  `‖e^{itA_b}‖_{L¹ → L^∞} ≤ |b|/(4π(4π|t|)^{1/2}|sin(bt)|)` for `0 < |t| < π/|b|`
  (Lemma 9.1.4, pp. 285–286).

Route for the last item: `A_b = ∂₃² + (Δ′ − b²|x′|²/4) + ibR` with `x′ = (x₁, x₂)`, `Δ′` the
Laplacian in `x′` and `R = x₁∂₂ − x₂∂₁` the generator of rotations about the `x₃`-axis. The three
parts commute, so `e^{itA_b}` is the free group in `x₃`, the harmonic group of §12.5 in `x′` with
`ω = |b|`, and a rotation by the angle `bt`, which is an isometry of `L¹` and `L^∞`. The bound is
the product `(4π|t|)^{−1/2} · |b|/(4π|sin(bt)|)`. Cazenave derives the lemma instead from a kernel
formula that the book attributes to Avron–Herbst–Simon; their (3.5) (p. 860) is the kernel of the
heat semigroup `e^{−tH₀(a)}`, which they credit to Feynman and Hibbs, and the book's real-time
kernel is its continuation `t ↦ −it`, which has the phase of `e^{−itA_b}`. The modulus, hence the
estimate, is the same.

Then §12.4 gives (Theorem 9.1.5, p. 286, which Cazenave attributes to Cazenave and Esteban): for `g`
as in §12.1 with `d = 3`, `V ∈ Lᵖ + L^∞` with `p > 3/2`, `W ∈ L¹ + L^∞` real and even, and `f` with
`|f(x, u) − f(x, v)| ≤ C(1 + |u|^α + |v|^α)|u − v|`, `0 ≤ α < 4`, local well-posedness in `X` with
conservation of mass and of `E(u) = ½‖∇u + iau‖₂² − G(u)`; global solutions when `W⁺ ∈ L^q + L^∞`,
`q > 3/2`, and `F(x, s) ≤ C(1 + s^ν)s²`, `ν < 4/3` (Remark 9.1.7, p. 287); and unique global `L²`
solutions when `α < 4/3` and `W ∈ L^q + L^∞`, `q > 3/2` (Theorem 9.1.8, p. 287).

**Checks.**

- `b → 0`: the bound tends to `(4π|t|)^{−3/2}`, the free one.
- At `t = π/|b|` the bound is infinite: the transverse motion is periodic (the harmonic group of
  §12.5 with `ω = |b|` returns to a reflection), as §12.4's local hypothesis allows.
- `curl a = (0, 0, b)` and `div a = 0`, which is why `(∇ + ia)²` has no `(div a)u` term, and
  `|a|² = b²|x′|²/4`, `2ia · ∇ = ibR`.

*Needs:* §12.1, §12.3, §12.4, §12.5; PDE §1.4 (Sobolev embeddings), §4.2 (Lax–Milgram).

### Examples

- The Hartree equation `i∂ₜu + Δu + (|x|^{−1} ⋆ |u|²)u = 0` in `d = 3`: §12.2–§12.3 give global
  well-posedness in `H¹`, as `|x|^{−1}1_{B₁} ∈ L²`, `|x|^{−1}1_{B₁ᶜ} ∈ L^∞`, and `W⁺ = W` satisfies
  §12.3's condition with `σ = 2`.
- The Gross–Pitaevskii equation `i∂ₜu + Δu − |x|²u − μ|u|²u = 0` in `d ≤ 3`: §12.5 with all
  `ω_j = 2`.

### Dependencies

Layer 12 uses Layer 11, Layers 3–5 and 9, PDE §1.4, §4.2 and §8, IncompressibleFluids §2.1 and Tau
Ceti's Stone theorem.

## Layer 13: the logarithmic equation and large nonlinearities

### 13.1 The Orlicz space of the logarithm

Let `F(z) = |z|² log|z|²` and, as in Cazenave (§9.3, p. 292), `A(s) = −s² log s²` for
`0 ≤ s ≤ e^{−3}` and `A(s) = 3s² + 4e^{−3}s − e^{−6}` for `s ≥ e^{−3}`, `B = F + A`,
`a(z) = zA(|z|)/|z|²`, `b(z) = zB(|z|)/|z|²`. Prove:
- `A` is convex, `C¹`, `C²` and positive away from `0`, and its convex conjugate `A*` is convex,
  `C¹` and positive away from `0`;
- (Lemma 9.3.1, p. 292; Cazenave 1983, Lemma 2.1, p. 1130) the Orlicz spaces
  `X = {u : A(|u|) ∈ L¹(Ω)}` and `X′ = {u : A*(|u|) ∈ L¹(Ω)}` with the Luxemburg norms
  `‖u‖_X = inf{k > 0 : ∫A(|u|/k) ≤ 1}` are reflexive Banach spaces with `X′ = X*`; if `uₘ → u` in
  `X` then `A(|uₘ|) → A(|u|)` in `L¹`; and if `uₘ → u` a.e. and `∫A(|uₘ|) → ∫A(|u|) < ∞`, then
  `uₘ → u` in `X`;
- (Lemma 9.3.2, p. 292; Cazenave 1983, Lemma 2.5, p. 1131) `u ↦ a(u)` is continuous `X → X′` and
  bounded on bounded sets; and with `W = H¹₀(Ω) ∩ X`, `W* = H⁻¹(Ω) + X′`, the map
  `u ↦ Δu + Vu + u log|u|²` is continuous and bounded `W → W*` for `V ∈ Lᵖ + L^∞`, `p ≥ 1`,
  `p > d/2` (Lemma 9.3.3, p. 293).

**Checks.**

- At `s = e^{−3}`, `−s² log s² = 6e^{−6}` and `3s² + 4e^{−3}s − e^{−6} = 6e^{−6}`, and both
  derivatives are `10e^{−3}`. Cazenave's book prints the constant as `−e^{−3}`, which makes `A`
  discontinuous; Cazenave 1983 (p. 1127) has `−e^{−6}`.
- `B(s) = s² log s² + A(s)` is `0` for `s ≤ e^{−3}` and `2s² log s + 3s² + 4e^{−3}s − e^{−6}` above,
  of growth `s² log s`: the logarithm splits into the convex part `A`, which controls small
  values, and the part `B`, which grows slower than any `s^{2+ε}` and is handled in `H¹`.
- `u ∈ L²` with `|u| = e^{−|x|²}` lies in `X`, while `|u|² log|u|² = −2|x|²e^{−2|x|²}` is
  integrable; `|u|(x) = (1 + |x|)^{−d/2}(log(2 + |x|))^{−1}` is in `L²` for `d ≥ 1` but not in `X`.
- Cazenave calls `(X, ‖·‖_X)` an inner product space; it is a normed space.

*Needs:* §3.2, §11.1–§11.2; Tau Ceti `TauCeti.fenchelConjugate` (the convex conjugate).

### 13.2 The logarithmic Schrödinger equation

The equation is `i∂ₜu + Δu + Vu + u log|u|² = 0` on an open `Ω` with real `V ∈ Lᵖ + L^∞`, `p ≥ 1`,
`p > d/2`, and `E(u) = ½‖∇u‖₂² − ½∫V|u|² − ½∫|u|² log|u|²` on `W`; for `V = 0` these are
`logNonlinearity` and `logEnergy`. Prove (Cazenave, Theorem 9.3.4, pp. 293–294): every `u₀ ∈ W` has
a unique global solution `u ∈ C(ℝ, W) ∩ C¹(ℝ, W*)`, bounded in `W`, which conserves the mass and the
energy and depends continuously on `u₀` in `W`, uniformly on bounded time intervals
(`existsUnique_global_isDomainSolution_log`, with `V = 0`). Cazenave and Haraux prove it on `ℝᴺ`,
`N ≥ 3`, with `k = 1` in their notation, for `V⁺ ∈ L^N + L^∞` and `V⁻ ∈ L^{N/2} + L^∞` (Théorème
2.1, pp. 28–29); the book proves it on every open set.

Route (pp. 294–298):
- **Uniqueness** by Lemma 9.3.5 (p. 294): `|Im((v log|v|² − u log|u|²)(v̄ − ū))| ≤ 4|v − u|²`
  (Cazenave and Haraux's Lemme 1.1.1, p. 24, states it for `z Log|z|` with the constant `1`, that is
  `2` here; the identity in the book's proof is off by the factor `−2`, and `4` remains a valid
  constant).
  The real `V` drops out of `d/dt‖v − u‖₂²`, so `d/dt‖v − u‖₂² ≤ 8‖v − u‖₂²` along two solutions
  (p. 298), and Grönwall's inequality applies, although `z ↦ z log|z|²` is not Lipschitz at `0`.
- **Existence** by compactness: truncate `V` at height `m`, replace `a` by its linearization on
  `|z| ≤ 1/m` and `b` by its cut-off at `|z| = m`, which makes the nonlinearity globally Lipschitz,
  and solve by Corollary 3.3.11 (Step 1, p. 295); bound the solutions in `L^∞(ℝ, H¹₀(Ω))`, and on
  each `Ω ∩ {|x| < k}` in `W^{1,∞}(ℝ, H⁻¹)`, by mass and energy (Step 2, p. 296); pass to the limit
  with Lemma 9.3.6 (pp. 294–295), which gives convergence almost everywhere from boundedness in
  `H¹₀` on the bounded pieces `Ω ∩ {|x| < k}`, and Lemma 9.3.1.

**Checks.**

- Gaussian standing waves, `V = 0`: for `u = e^{iωt}φ` with `φ = ce^{−|x|²/2}`,
  `Δφ = (|x|² − d)φ` and `φ log φ² = (log c² − |x|²)φ`, so `−ωφ + Δφ + φ log φ² = 0` exactly when
  `ω = log c² − d`: every `c > 0` gives a standing wave, the Gausson of Cazenave's Remark 9.3.8
  (p. 298). Its orbital stability under radial perturbations is Cazenave 1983, Theorem 4.8
  (p. 1138), and is not part of this roadmap.
- `u ↦ ku` maps solutions to solutions of the equation with `Vu` replaced by `(V − log k²)u`: the
  logarithm turns scaling of the amplitude into a constant potential, so the mass is not a small
  parameter.
- Lemma 9.3.5 at `v = 0`: the left side is `0`, as `Im(u log|u|² ū) = 0`.

*Needs:* §11.1, §11.3, §13.1; PDE §1.6 (Rellich's theorem); Mathlib
`norm_le_gronwallBound_of_norm_deriv_right_le` (Grönwall's
inequality).

### 13.3 Weak solutions for large defocusing powers

For an open `Ω`, `μ > 0` and every `α > 0`, let `V = H¹₀(Ω) ∩ L^{α+2}(Ω)`, with dual
`V* = H⁻¹(Ω) + L^{(α+2)/(α+1)}(Ω)`, and `E(u) = ½‖∇u‖₂² + μ/(α + 2)∫|u|^{α+2}`. Prove (Cazenave,
Theorem 9.4.1, p. 299, which Cazenave attributes to Strauss): every `u₀ ∈ V` has a global solution
`u ∈ L^∞(ℝ, V) ∩ W^{1,∞}(ℝ, V*)` of `i∂ₜu + Δu = μ|u|^α u` with `‖u(t)‖₂ = ‖u₀‖₂` and
`E(u(t)) ≤ E(u₀)` (`exists_global_isDomainSolution_of_defocusing`). It is weakly continuous into `V`
(Remark 9.4.2, p. 299), hence continuous into `L²` (last check).

Route (pp. 300–302): `V` and `V*` are reflexive (Lemma 9.4.5, p. 300, by Eberlein–Šmulian); solve
with the truncations `f_m(z) = −μ|z|^α z` for `|z| ≤ m` and `−μm^α z` for `|z| ≥ m`, which are
globally Lipschitz, by Corollary 3.3.11; bound the solutions in `L^∞(ℝ, H¹₀) ∩ W^{1,∞}(ℝ, V*)` by
mass and energy; extract a limit converging weakly in `H¹₀` at every `t` and almost everywhere in
`(t, x)` (Lemma 9.4.6, p. 300), and pass to the limit in `|u|^α u` with this convergence and the
bound in `L^{α+2}`. Cazenave heads the proof "Proof of Theorem 9.4.2" (p. 301); it is the proof of
Theorem 9.4.1.

**Checks.**

- For `α < 4/(d − 2)` the theorem is §11.3's (Remark 9.4.4, p. 300), with uniqueness on `E`
  (§5.2), in `d = 1` (§11.4) and in `d = 2` for `α ≤ 2` (§11.4).
- For `α > 4/(d − 2)` neither uniqueness nor energy conservation is known (Remark 9.4.7, p. 303),
  which is why the conclusion is the inequality `E(u(t)) ≤ E(u₀)` and why no well-posedness is
  claimed.
- The focusing case `μ < 0` is not covered (Remark 9.4.8, p. 303): the energy no longer bounds
  `‖u‖_{H¹}`.
- Mass conservation and weak continuity give continuity into `L²`: a weakly continuous curve of
  constant norm in a Hilbert space is norm continuous.

*Needs:* §11.3; PDE §1.4 (Sobolev embeddings), §1.6 (Rellich's theorem); BanachSpaceTheory §2.1
(the Eberlein–Šmulian theorem, Tau Ceti `TauCeti.isCompact_toWeakSpace_iff_isSeqCompact`), §2.3
(reflexivity and weakly compact balls).

### Examples

- The logarithmic equation on `E` with `V = 0`: global well-posedness in `W`, and the Gaussian
  standing waves of §13.2.
- The defocusing septic equation `α = 6` in `d = 3`, energy-supercritical: §13.3 gives global
  weak solutions.

### Dependencies

Layer 13 uses Layer 11, §3.2, PDE §1.4 and §1.6, BanachSpaceTheory §2.1 (through Tau Ceti's
Eberlein–Šmulian theorem) and §2.3,
Tau Ceti's convex conjugate and Mathlib's Grönwall inequality.

## Downstream consumers

The roadmap is the Cauchy theory that the nonlinear analysis of the Schrödinger equation starts
from.

- The theory of ground states, orbital stability and blow-up for the focusing equation uses the
  `H¹` theory of Layer 5, the conservation laws of §3.4 and Layer 7, the pseudo-conformal
  transformation of §2.3 and the virial identity of §9.1.
- The large-data scattering theory at critical regularity starts from the critical local theory
  of §4.2, §5.4 and §6.2 and the scattering notions of §1.3.
- The theory on tori and in Fourier restriction norm spaces uses the notion of solution of §1.2
  and the nonlinear estimates of Layer 3.
- The stability and asymptotic stability of solitary waves of equations with a potential use the
  `H¹` theory with a potential of §12.2 and its conservation laws.
- The theory on bounded domains and manifolds with boundary starts from Layer 11, and the theory
  of the Gross–Pitaevskii equation from §12.5.

## Scope and ownership

This roadmap owns:
- the notion of solution of `(NLS)`, maximal solutions and the blow-up alternative;
- the mass, energy, momentum, variance and the weighted space `Σ`;
- the scaling, Galilean and pseudo-conformal symmetries;
- the pointwise, Strichartz-space and fractional estimates of power nonlinearities, with the
  homogeneous Sobolev embedding of `Ḣ^s` and the Gagliardo–Nirenberg inequality in dimension one;
- local well-posedness in `L²`, `H¹`, `H^s` (`0 < s < d/2`) and `H^m` (`m > d/2`), at subcritical
  and critical powers, with uniqueness and continuous dependence;
- the conservation laws, proved for the solutions constructed here;
- global existence, the virial identity and Glassey's blow-up theorem;
- the pseudo-conformal conservation law, small-data scattering, and scattering in `Σ`;
- the Cauchy problem on an open set with the Dirichlet condition: weak and strong `H¹₀` solutions,
  the energy method, uniqueness in dimensions one and two, and the Brezis–Gallouët theorem;
- the equation with a potential `V ∈ Lᵖ + L^∞` and a Hartree term in `H¹` and `L²`, its global
  existence and blow-up, and the theory for self-adjoint generators with a local dispersive
  estimate, applied to harmonic potentials and a constant magnetic field;
- the Orlicz space of the logarithm, the logarithmic equation, and global weak solutions for
  large defocusing powers.

- **PDE** owns the Schrödinger propagator, its dispersive estimate (§8.1) and the Strichartz
  estimates with Duhamel's formula for forcing in dual Strichartz spaces (§8.2). It also owns
  weak derivatives (§1.1), the Sobolev spaces `W^{k,p}` with their agreement with the
  Bessel-potential scale (§1.3), the Sobolev embeddings (§1.4) and Besov spaces (§7.2). Nothing
  of these is restated here. Layer 1 consumes them through Tau Ceti's realization of PDE Layer 8.
  Layers 11–13 also take from PDE `H⁻¹` and Lax–Milgram (§4.2, in §11.1 and §12.5–§12.6), the
  Gelfand triple (§6.1), boundary charts and Rellich's theorem (§1.6) and global `H²` regularity
  (§5.1).
- **OneParameterSemigroups**, Part A, owns strongly continuous semigroups; Tau Ceti implements it.
  Tau Ceti's mild solutions of inhomogeneous Cauchy problems,
  `TauCeti.Semigroups.IsForcedMildSolution`, connect Duhamel's formula to them, and §1.2 cites
  that declaration directly.
- **DispersiveHarmonicAnalysis** owns the Riesz and Bessel derivatives on `Lᵖ` (Layer 1), the
  fractional Leibniz rules (Layer 3), which §6.4 consumes, and the fractional chain rules with
  their power-nonlinearity corollary (Layer 4), which §3.3 consumes. It also owns local
  smoothing, the maximal estimates and the bilinear refinement of the Strichartz estimate. This
  roadmap uses none of those and states no smoothing estimate.
- **IncompressibleFluids** owns the Ladyzhenskaya and Gagliardo–Nirenberg inequalities on `H¹` in
  dimension `d ≥ 2` (§3.1, N8), which §3.2 consumes. It also states the tame product estimate on
  `Hˢ` in §3.3 (N10); this roadmap takes its product estimates from DispersiveHarmonicAnalysis
  §3.1 instead. Its Young convolution inequality (§2.1, L5) is what §12.1 uses for the Hartree
  term.
- **BanachSpaceTheory** owns the Eberlein–Šmulian theorem (§2.1), which Tau Ceti implements, and
  the characterization of reflexivity by weakly compact balls (§2.3); §13.3 uses both.
- **SchrodingerOperatorsAndSpectralTypes** treats the spectral theory of `−Δ + V` and builds
  `H¹₀` and the Friedrichs Laplacian of an open set (§3.4), which §11.1 consumes. This roadmap
  proves only what the nonlinear theory uses about `Δ + V`, `Δ − U` and `(∇ + ia)²`: the Hölder
  bounds of the potential terms, self-adjointness of the harmonic and magnetic operators, and
  their local dispersive estimates (§12.5–§12.6). Their spectra, and dispersive and Strichartz
  estimates for decaying potentials, are not part of it.
- Not part of this roadmap:
  - ground states, the sharp Gagliardo–Nirenberg constant and the mass threshold of the
    mass-critical equation;
  - orbital stability and instability, minimal-mass and log-log blow-up;
  - Morawetz estimates, energy-space scattering for large data, profile decompositions and the
    Kenig–Merle method;
  - Fourier restriction norm spaces, the equation on tori, Strichartz estimates on domains, and
    the Brezis–Gallouët theorem on exterior domains;
  - modified scattering below the Strauss exponent;
  - the derivative and coupled nonlinear Schrödinger equations;
  - dispersive estimates for potentials of quadratic growth other than the harmonic potentials of
    §12.5, magnetic fields other than constant ones, and blow-up with a harmonic potential or a
    magnetic field;
  - stationary states and their stability for the equations of Layers 12–13, the Gausson
    included;
  - uniqueness and energy conservation for the weak solutions of §13.3;
  - ill-posedness below the critical regularity.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `TemperedDistribution.MemSobolev` (`Mathlib/Analysis/Distribution/Sobolev.lean:153`), the spaces
  `H^{s,p}`, with `TemperedDistribution.memSobolev_iff_exists_smulLeftCLM_fourier` (`:222`): a
  tempered distribution is in `H^{s,2}` exactly when `(1 + ‖ξ‖²)^{s/2}` times its Fourier
  transform is in `L²`; and `TemperedDistribution.MemSobolev.fourier_memL1` (`:245`): for
  `d < 2s`, the Fourier transform of an `H^{s,2}` distribution is an `L¹` function, which gives
  `H^m ⊆ L^∞` in §6.4. `MeasureTheory.Lp.toTemperedDistribution`
  (`Mathlib/Analysis/Distribution/TemperedDistribution.lean:160`) attaches a tempered distribution
  to an `Lᵖ` function. Used in the Conventions, §1.1 and §6.4.
- The Fourier transform on `L²`, `MeasureTheory.Lp.fourierTransformₗᵢ`
  (`Mathlib/Analysis/Fourier/LpSpace.lean:51`), a linear isometric equivalence, written `𝓕` with
  inverse `𝓕⁻`. Used in §1.1 and §1.3.
- The Laplacian on Schwartz space, the instance `Laplacian 𝓢(E, F) 𝓢(E, F)`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean:191`) with the notation `Δ`
  (`Mathlib/Analysis/Distribution/DerivNotation.lean:270`), and `SchwartzMap.toLp`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean:1312`). Used in §1.2.
- `MeasureTheory.eLpNorm`, the Bochner and lower Lebesgue integrals, `HasDerivAt` and `Filter.Tendsto`.
- `MeasureTheory.convolution` (`Mathlib/Analysis/Convolution.lean:401`) with
  `ContinuousLinearMap.lsmul` (`Mathlib/Analysis/Normed/Operator/Mul.lean:187`), and
  `HasCompactSupport`, `tsupport`, `MeasureTheory.MemLp` and `Real.log`. Used in `Suggested.lean`
  for §11.1, §12.1–§12.2 and §13.2–§13.3.
- Grönwall's inequality `norm_le_gronwallBound_of_norm_deriv_right_le`
  (`Mathlib/Analysis/ODE/Gronwall.lean:134`). Used in §11.3 and §13.2.
- Mathlib has no Schrödinger group, no Strichartz estimate, no nonlinear evolution equation, no
  Orlicz space, no magnetic Laplacian and no Mehler kernel.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json`, Tau Ceti has no
Schrödinger group and `Suggested.lean` imports no Tau Ceti module. Tau Ceti `main` at revision
`34bc930` realizes PDE Layer 8, the mild solutions of inhomogeneous Cauchy problems for the
semigroups of OneParameterSemigroups Part A, and the Hardy–Littlewood–Sobolev inequality by the
declarations below (file paths under `TauCeti/`). The layers above cite these declarations at
`34bc930`.

- `TauCeti.schrodingerPropagator` (`Analysis/PDE/Schrodinger/Basic.lean:58`): `S(t) = e^{itΔ}` on
  `L²(E, F)`, the Fourier multiplier `e^{−4π²it‖ξ‖²}`; its dispersive estimate
  `TauCeti.eLpNorm_schrodingerPropagator_le` (`Analysis/PDE/Schrodinger/Dispersive.lean:283`); its
  `H^s` form `BesselPotentialSpace.schrodingerPropagator` (`Analysis/PDE/Schrodinger/Sobolev.lean:88`);
  and its action on `H^{s,2}` tempered distributions, `TemperedDistribution.MemSobolev.schrodingerPropagator`
  (`Analysis/PDE/Schrodinger/TemperedDistribution.lean:171`). Used in §1.2, §1.3 and Layers 4–6.
- `TauCeti.schrodingerDuhamel` (`Analysis/PDE/Schrodinger/Duhamel.lean:82`): Duhamel's formula
  `u(t) = S(t)f − i∫_0^t S(t − s)G(s) ds` for `L²`-valued forcing `G`, which is a mild solution of the
  inhomogeneous equation, `TauCeti.isForcedMildSolution_schrodingerDuhamel` (`:188`), and the only
  one, `TauCeti.Semigroups.IsForcedMildSolution.eq_schrodingerDuhamel` (`:199`), for the predicate
  `TauCeti.Semigroups.IsForcedMildSolution` (`Analysis/Semigroups/CauchyProblem/Inhomogeneous.lean:95`).
  Used in §1.2.
- `TauCeti.eqOn_schrodingerDuhamel_iff` (`Analysis/PDE/Schrodinger/WeakSolution.lean:170`): a
  continuous `L²`-valued curve is Duhamel's formula exactly when it satisfies the weak formulation
  `⟪ψ, u(t)⟫ = ⟪ψ, f⟫ + i(∫_0^t ⟪Δψ, u(s)⟫ ds − ∫_0^t ⟪ψ, G(s)⟫ ds)`; and the uniqueness of weak
  solutions with values in tempered distributions,
  `TauCeti.eqOn_zero_of_forall_apply_eq_I_smul_setIntegral_apply_laplacian`
  (`Analysis/PDE/Schrodinger/Uniqueness.lean:136`). Used in §1.2.
- `TauCeti.schrodingerRetardedL` (`Analysis/PDE/Schrodinger/DualForcing.lean:252`): the retarded
  Duhamel integral as a bounded operator from `L^p(I; L^{r'})` to bounded continuous `L²`-valued
  functions, for `p, r'` the Hölder conjugates of an admissible pair. It comes with:
  - its Strichartz estimate
    `TauCeti.exists_eLpNorm_eLpNorm_schrodingerPropagator_sub_smul_schrodingerRetardedL_le`
    (`:499`);
  - its agreement with Duhamel's formula for `L²`-valued forcing,
    `TauCeti.schrodingerDuhamel_eq_sub_smul_schrodingerRetardedL` (`:474`);
  - the weak-formulation characterization
    `TauCeti.eqOn_schrodingerPropagator_sub_smul_schrodingerRetardedL_of_forall_inner_toLp_eq`
    (`:664`), against Schwartz test functions, with the forcing paired pointwise.

  Used in §1.2, §3.4 and Layers 4–5.
- `TauCeti.exists_eLpNorm_eLpNorm_schrodingerPropagator_le`
  (`Analysis/PDE/Schrodinger/MixedNorm.lean:78`) and `TauCeti.exists_eLpNorm_eLpNorm_schrodingerDuhamel_le`
  (`:166`): the homogeneous and inhomogeneous Strichartz estimates at every admissible pair with a
  finite time exponent. Their `H^s` forms are
  `BesselPotentialSpace.exists_eLpNorm_eLpNorm_toLp_schrodingerPropagator_le`
  (`Analysis/PDE/Schrodinger/Sobolev.lean:198`) and
  `BesselPotentialSpace.exists_eLpNorm_eLpNorm_toLp_schrodingerDuhamel_le` (`:218`), for the
  Duhamel formula `BesselPotentialSpace.schrodingerDuhamel` (`:142`). Used in §3.4 and Layers 4–6,
  8 and 10.
- `TauCeti.schrodingerPropagator_dilateLp` (`Analysis/PDE/Schrodinger/Scaling.lean:67`): `S(t)`
  conjugated by dilations. Used in §2.1.
- `TauCeti.exists_eLpNorm_rieszPotential_le` (`MeasureTheory/Integral/RieszPotential/Basic.lean:829`):
  the Hardy–Littlewood–Sobolev inequality. Used in §3.2.

Layers 11–13 use these declarations, present at the pinned `2fd255d` (paths under `TauCeti/`):

- `IsSelfAdjoint.exists_isUnitary_complexGenerator_eq_I_smul`
  (`Analysis/Semigroups/Group/Stone/Unbounded.lean:69`): Stone's theorem, a self-adjoint operator
  is the generator of a unitary group up to the factor `i`. Used in §11.1, §11.3 and §12.4.
- `TauCeti.W1p.setLIntegral_exp_abs_value_div_rpow_le` (`Analysis/Sobolev/Trudinger.lean:438`):
  Trudinger's inequality for `u ∈ W^{1,n}_0(Ω)`, the closure of test functions in the real space
  `TauCeti.W1p0` (`Analysis/Sobolev/W1p/Zero.lean:158`), with the bound `e(nⁿ + 5)μ(Ω)` and no
  regularity of `Ω`. Used in §11.4.
- `TauCeti.fenchelConjugate` (`Analysis/Convex/Conjugate.lean:119`): the convex conjugate for a
  pairing, applied with the product pairing on `ℝ` to `s ↦ A(|s|)`. Used in §13.1.
- `TauCeti.isCompact_toWeakSpace_iff_isSeqCompact`
  (`Analysis/Normed/Module/WeakSpace/EberleinSmulian.lean:153`): the Eberlein–Šmulian theorem.
  Used in §13.3.

### From TauCetiRoadmap.PDE

- §1.1 (A1): weak derivatives and the Sobolev classes `W^{1,p}`, carried by Tau Ceti's pinned
  declarations, consumed in §3.1 for the gradient of `g(u)`.
- §1.3 (A3): `W^{k,2} = H^{k,2}`, with the factor `4π²` between the two `H¹` norms, consumed in the
  Conventions.
- §1.4 (A4): the Gagliardo–Nirenberg–Sobolev embedding `W^{1,2} ⊆ L^{2*}` for `d ≥ 3`, consumed in
  §5.4 at the endpoint `p = 2*`; Morrey's embedding `W^{1,6}(ℝ³) ⊆ L^∞`, consumed in §12.6, and the
  iterated embedding `H^q_0 ⊆ L^∞` for `q > d/2`, consumed in §13.3.
- §1.6 (A6): boundary charts of Lipschitz and `C¹` domains and the extension operator, consumed in
  §11.5 for the `H²` extension of a `C²` domain, and Rellich's theorem, consumed in §13.2–§13.3 on
  the bounded pieces `Ω ∩ {|x| < k}`.
- §4.2 (D17): `H⁻¹(Ω)` and existence by Lax–Milgram, consumed in §11.1 for `J_m` and in
  §12.5–§12.6.
- §5.1 (E20): the global `H²` estimate for the Dirichlet problem on a `C²` domain, consumed in
  §11.5.
- §6.1 (F24): Bochner spaces and the Gelfand triple `H¹₀ ⊆ L² ⊆ H⁻¹`, consumed in §11.1.
- §7.2 (X0.2): Besov spaces, consumed in §3.3, §6.1 and §6.3.
- §8.1 (X1.1): the Schrödinger propagator `S(t)` with symbol `e^{−4π²it|ξ|²}` and its dispersive
  estimate, consumed in the Conventions, §1.3, §10.2 and §12.4–§12.5.
- §8.2 (X1.2): the Strichartz estimates at every admissible pair, including the endpoint
  `(2, 2d/(d − 2))` for `d ≥ 3` and the pair `(4, ∞)` for `d = 1`, the mild solution with forcing in
  dual Strichartz spaces, and the regularity-shifted estimates, consumed in §1.2, §3.4,
  Layers 4–6, 8 and 10, and §12.2.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

- §1.1: the Riesz derivative `D^s` with symbol `(2π|ξ|)^s` and the Bessel derivative `J^s`,
  consumed in §3.2 and Layer 6.
- §3.1: the Kato–Ponce inequality, consumed in §6.4.
- §4.3: the power-nonlinearity corollary `‖D^s(|u|^α u)‖_p ≤ C(1 + α)‖u‖^α_{αp₁}‖D^s u‖_{p₂}`,
  `0 < s ≤ 1`, of the fractional chain rule of §4.1, which bounds `‖D^s F(u)‖_p` by
  `C‖G(u)‖_{p₁}‖D^s u‖_{p₂}` for `C¹` functions `F` with `F(0) = 0` and any `G` with
  `|F′(τv + (1 − τ)w)| ≤ G(v) + G(w)`; consumed in §3.3.

### From TauCetiRoadmap.SchrodingerOperatorsAndSpectralTypes

- §3.4: `H¹₀(X)`, the closure of `C_c^∞(X; ℂ)` in `H¹(X)`, and the Friedrichs Laplacian `Δ_F ≥ 0`,
  the operator of the form `⟪du, dv⟫` on `H¹₀(X)`, for a Riemannian manifold `X`; consumed in
  §11.1 for `X = Ω` with the Euclidean metric, where `Δ_Ω = −Δ_F`.

### From TauCetiRoadmap.IncompressibleFluids

- §2.1 (L5): Young's convolution inequality `‖k ⋆ f‖_q ≤ ‖k‖_r‖f‖_p` for `1 + 1/q = 1/r + 1/p`,
  consumed in §12.1.
- §3.1 (N8): the Gagliardo–Nirenberg inequality `‖u‖_q ≤ C(d, q)‖u‖₂^{1−θ}‖∇u‖₂^θ` on `H¹` with
  `θ = d(1/2 − 1/q)`, for `2 ≤ q ≤ 2d/(d − 2)` when `d ≥ 3` and `2 ≤ q < ∞` when `d = 2`, consumed
  in §3.2.

### From TauCetiRoadmap.BanachSpaceTheory

- §2.1: the Eberlein–Šmulian theorem, through the Tau Ceti declaration above, consumed in §13.3.
- §2.3: a normed space is reflexive exactly when its closed unit ball is weakly compact, consumed
  in §13.3.

### From TauCetiRoadmap.OneParameterSemigroups

Part A, strongly continuous semigroups, through the Tau Ceti declarations above. It has no part on
inhomogeneous Cauchy problems, and §1.2 cites Tau Ceti's `TauCeti.Semigroups.IsForcedMildSolution`
for them directly.

## References

- J. Avron, I. Herbst, B. Simon, *Schrödinger operators with magnetic fields. I. General
  interactions*, Duke Math. J. 45 (1978), 847–883: (3.5) (p. 860) (§12.6).
- H. Brezis, T. Gallouët, *Nonlinear Schrödinger evolution equations*, Nonlinear Anal. 4 (1980),
  677–681: Theorem 1 and Lemma 2 (p. 677), Lemmas 3–4 (pp. 678–679), and the proof of Theorem 1
  with its footnote (pp. 679–680) (§11.5).
- T. Cazenave, *Semilinear Schrödinger Equations*, Courant Lecture Notes in Mathematics 10,
  American Mathematical Society, 2003:
  - Theorem 1.3.7 (p. 9) (§3.2);
  - Definition 3.1.1, Remark 3.1.2, Proposition 3.1.3, Definition 3.1.5 and Remark 3.1.6
    (pp. 56–58), and Lemma 4.2.8 (p. 88) (§1.2), with Definition 3.1.4 (p. 57), Theorem 3.3.1
    (pp. 63–65) and (3.3.15)–(3.3.19) (p. 68) (§11.1, §11.3);
  - Proposition 3.2.5 (p. 60) and (4.6.6)–(4.6.7) (p. 111) (§3.1); Proposition 4.9.4 (pp. 126–127)
    (§3.3);
  - Theorem 4.6.1 (pp. 109–110), Corollary 4.6.5 (p. 114), Theorem 4.7.1 (pp. 115–116) and
    Remark 4.7.5 (p. 119) (Layer 4);
  - Proposition 4.2.1 (p. 84), Proposition 4.2.5 (p. 87), Corollary 4.3.4 and Theorem 4.4.1 (p. 93),
    Theorem 4.4.6 (p. 98), Corollary 4.4.7 (p. 102), Theorem 4.5.1 (p. 103) with (4.5.18) (p. 106),
    and Remark 4.5.4 (pp. 108–109) (Layer 5);
  - Theorem 4.9.1 (pp. 125–126), Remark 4.9.6 and Theorem 4.9.7 (p. 130), Remark 4.9.8
    (pp. 132–133), Theorems 4.9.9 and 4.9.10 (p. 133), and Theorem 4.10.1 and Lemma 4.10.2 (p. 134)
    (Layer 6);
  - (3.1.5) (p. 56) (§7.1);
  - Theorem 6.1.1 and Corollary 6.1.2 (pp. 163–164), Theorem 6.2.1 (pp. 165–166) and Remark 6.8.1
    (p. 208) (Layer 8, §12.3);
  - Proposition 6.5.1 (p. 179), Theorem 6.5.4 (p. 185) and Remark 6.5.9 (p. 188) (Layer 9, §12.3);
  - Remark 6.4.7 (p. 177), (6.7.5)–(6.7.6), Theorem 6.7.1 and Remark 6.7.2 (pp. 204–206), and
    (7.5.3) and (7.5.5) (p. 224) (Layer 2);
  - (6.3.3) (p. 167), §7.1 (pp. 211–212), Theorem 7.2.1 (p. 213), (7.3.4), Theorem 7.3.1 and
    Corollary 7.3.4 (pp. 215–217), Theorems 7.4.1 (p. 220) and 7.4.4 (p. 221), Theorem 7.5.2 and
    Remark 7.5.3 (pp. 226–227), Theorems 7.5.10 and 7.5.11 (p. 231), and Remark 7.9.6 (p. 253)
    (Layer 10);
  - property (iii) of Section 1.1 (p. 1), Remark 1.3.6 (p. 9), Proposition 1.3.14 (p. 12) and
    Proposition 1.5.2 (p. 16) (§11.1, §11.3–§11.4); Theorem 2.7.1 (pp. 51–52) and Remarks
    2.7.2–2.7.3 (pp. 52–53) (§11.1, §12.4);
  - Examples 3.2.1 and 3.2.4, Propositions 3.2.2 and 3.2.5, and Remarks 3.2.3 and 3.2.6–3.2.7
    (pp. 58–61) (§11.2);
  - (3.3.5)–(3.3.8) (pp. 65–66), Theorem 3.3.5 (p. 66), Lemmas 3.3.6–3.3.7 (p. 67), Lemma 3.3.8
    (p. 70), Theorem 3.3.9 (pp. 71–73), Corollary 3.3.11 (p. 73), Theorem 3.4.1 (p. 74),
    Corollary 3.4.2 (p. 75) and Theorem 3.4.3 (p. 76) (§11.3);
  - Theorem 3.5.1 and Corollaries 3.5.2–3.5.3 (pp. 77–78), Theorem 3.6.1 (pp. 78–79), and
    Corollary 3.6.2 and Remark 3.6.4 (p. 80) (§11.4);
  - Example 3.2.8, Proposition 3.2.9, Remark 3.2.10 and Example 3.2.11 (pp. 61–63) (§12.1);
  - Proposition 4.2.3 (p. 85), Theorem 4.3.1 and Corollary 4.3.3 (p. 92), Theorem 4.6.4 (p. 113)
    and Corollary 4.6.5 (p. 114) (§12.2);
  - Theorem 3.7.1 (pp. 80–81), Theorem 4.12.1 and Remark 4.12.2 (pp. 143–144) and Theorem 5.7.1
    (p. 160) (§12.4);
  - Lemmas 9.2.1–9.2.4 and Remark 9.2.5 (pp. 288–289), Theorem 9.2.6 and Remarks 9.2.7–9.2.8
    (p. 290), and Theorem 9.2.9 (pp. 290–291) (§12.5);
  - Lemmas 9.1.1–9.1.4 (pp. 283–286), Theorem 9.1.5 (p. 286), and Remark 9.1.7 and Theorem 9.1.8
    (p. 287) (§12.6);
  - Lemmas 9.3.1–9.3.2 (p. 292), Lemma 9.3.3 and Theorem 9.3.4 (pp. 293–294), Lemmas 9.3.5–9.3.6
    (pp. 294–295), the proof of Theorem 9.3.4 (pp. 295–298) and Remark 9.3.8 (p. 298)
    (§13.1–§13.2);
  - Theorem 9.4.1 and Remark 9.4.2 (p. 299), Remark 9.4.4 and Lemmas 9.4.5–9.4.6 (p. 300), the
    proof (pp. 301–302) and Remarks 9.4.7–9.4.8 (p. 303) (§13.3).
- T. Cazenave, *Stable solutions of the logarithmic Schrödinger equation*, Nonlinear Anal. 7
  (1983), 1127–1140: the function `A` (p. 1127), Lemma 2.1 (p. 1130), Lemma 2.5 (p. 1131) and
  Theorem 4.8 (p. 1138) (§13.1–§13.2).
- T. Cazenave, D. Fang, Z. Han, *Continuous dependence for NLS in fractional order spaces*,
  Ann. Inst. H. Poincaré Anal. Non Linéaire 28 (2011), 135–147, arXiv:1006.2745, numbering and
  pages of arXiv version 2: Theorem 1.2 (p. 2), Corollary 1.3 (p. 3), Lemmas 2.1–2.2 (pp. 4–7) (§6.3).
- T. Cazenave, A. Haraux, *Équations d'évolution avec non linéarité logarithmique*, Ann. Fac. Sci.
  Toulouse Math. (5) 2 (1980), 21–51: Lemme 1.1.1 (p. 24) and Théorème 2.1 (pp. 28–29) (§13.2).
- T. Cazenave, F. B. Weissler, *The Cauchy problem for the critical nonlinear Schrödinger equation
  in H^s*, Nonlinear Anal. 14 (1990), 807–836: conditions (1.4)–(1.7) and (1.9) (p. 808),
  Theorems 1.1 and 1.2 (p. 809), the remark on (1.6) and (1.9) (p. 811), (1.11) and
  Proposition 1.5 (iv) (p. 812), Theorem 3.1 (p. 817) with its proof in §3 (pp. 817–823), and the
  existence time in the proof on p. 825 (§3.3, §4.2, Layers 5–6).
- T. Cazenave, F. B. Weissler, *Rapidly decaying solutions of the nonlinear Schrödinger equation*,
  Comm. Math. Phys. 147 (1992), 75–100: (1.6) (p. 76), Corollary 4.3 (p. 96), Theorems 4.9 and 4.10
  and Remark 4.11 (p. 97) (Layer 10).
- J. Ginibre, G. Velo, *On a class of nonlinear Schrödinger equations. I. The Cauchy problem,
  general case*, J. Funct. Anal. 32 (1979), 1–32: Proposition 3.4 (p. 20), Theorem 3.1 (p. 23)
  (§3.4, §8.1).
- J. Ginibre, G. Velo, *On a class of nonlinear Schrödinger equations. II. Scattering theory,
  general case*, J. Funct. Anal. 32 (1979), 33–71: Lemma 1.2 with (1.7) (p. 37), Proposition 3.5
  (p. 57), Theorem 6.1 (p. 70) (§10.2–§10.3).
- J. Ginibre, G. Velo, *The global Cauchy problem for the non linear Schrödinger equation
  revisited*, Ann. Inst. H. Poincaré Anal. Non Linéaire 2 (1985), 309–327: Proposition 3.1
  (p. 325), Proposition 3.2 (p. 326) (§5.1–§5.2, §8.1).
- R. T. Glassey, *On the blowing up of solutions to the Cauchy problem for nonlinear Schrödinger
  equations*, J. Math. Phys. 18 (1977), 1794–1797: the Lemma (p. 1794), the Theorem (p. 1795),
  Corollary 3 (p. 1796) (§9.1–§9.2).
- T. Ikeda, S. Machihara, H. Miyazaki, T. Ozawa, *Remarks on the derivation of the virial identity
  for nonlinear Schrödinger equations*, arXiv:2510.18168, 2025: Corollary 6 (p. 4) (§9.1).
- T. Kato, *On nonlinear Schrödinger equations*, Ann. Inst. H. Poincaré Phys. Théor. 46 (1987),
  113–129: Theorems 0, I and I′ (p. 114) (Layer 5).
- T. Kato, *On nonlinear Schrödinger equations. II. H^s-solutions and unconditional
  well-posedness*, J. Anal. Math. 67 (1995), 281–306: Corollary 2.3 (p. 285), Theorem 4.1
  (p. 291), Corollary 4.3 (p. 292) (§6.1).
- O. Kavian, *A remark on the blowing-up of solutions to the Cauchy problem for nonlinear
  Schrödinger equations*, Trans. Amer. Math. Soc. 299 (1987), 193–203: p. 193, Proposition 1.2
  (p. 194), §3 (pp. 199–200) (§9.2).
- R. Killip, M. Visan, *Nonlinear Schrödinger equations at critical regularity*, in Evolution
  Equations, Clay Math. Proc. 17 (2013), 325–437, page numbers of the authors' copy: (2.6)
  (p. 11), (2.12) (p. 13), Theorem 3.4 (p. 17), Corollary 3.5 (pp. 19–20) (Layer 2, §4.2).
- F. Linares, G. Ponce, *Introduction to Nonlinear Dispersive Equations*, 2nd ed., Universitext,
  Springer, 2015:
  - (5.10)–(5.11) (pp. 94–95) (§2.2);
  - Theorem 5.2 (p. 96), Theorem 5.3 (p. 101) and Corollary 5.2 (p. 103) (Layer 4);
  - Theorem 5.4 (p. 103), Theorem 5.5 (p. 105) and Corollary 5.4 (p. 107) (Layer 5);
  - Theorem 6.2 (p. 128) (Layer 8);
  - Proposition 6.1 (pp. 131–132), Theorem 6.3 (p. 134) and Theorem 6.4 (p. 137) (Layer 9).
- S. Machihara, H. Miyazaki, T. Ozawa, *A unified integral equation approach to conservation laws
  for nonlinear Schrödinger equations*, arXiv:2605.16691, version 2, 2026: Propositions 3.3–3.5
  (pp. 9–10), Proposition 3.7 (p. 11), Proposition 3.10 (p. 12) (§3.4, §7.1, §9.1, §10.2).
- Y.-G. Oh, *Existence of semiclassical bound states of nonlinear Schrödinger equations with
  potentials of the class (V)_a*, Comm. Partial Differential Equations 13 (1988), 1499–1519:
  Definition 2.1 and Remark 2.2 (p. 1501), and p. 1518 (§12.5).
- T. Ozawa, *Remarks on proofs of conservation laws for nonlinear Schrödinger equations*, Calc.
  Var. Partial Differential Equations 25 (2006), 403–408, numbering and pages of the Hokkaido
  University Preprint Series in Mathematics 706 (2005): Propositions 1 and 2 (p. 3) (§3.4).
- W. A. Strauss, *Nonlinear scattering theory at low energy*, J. Funct. Anal. 41 (1981), 110–133:
  Theorem 8 (pp. 124–125), Theorem 9 (p. 127) (§8.2, §10.1).
- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, American Mathematical Society, 2006:
  - (3.9)–(3.11) (p. 114) (Layer 2);
  - §3.2 (p. 125), Definition 3.4 (pp. 125–126) and §3.6 (p. 163) (Layer 1);
  - Propositions 3.15 (p. 135), 3.17 (p. 137), 3.19 (p. 138) and 3.21 (pp. 139–140) (Layers 4–5);
  - Appendix A, (A.10)–(A.12) and Proposition A.3 (p. 335) (§3.2).
- Y. Tsutsumi, *Scattering problem for nonlinear Schrödinger equations*, Ann. Inst. H. Poincaré
  Phys. Théor. 43 (1985), 321–347: Theorems 1.1 and 1.2, Corollary 1.3 (p. 323) (§10.3).
- Y. Tsutsumi, *L²-solutions for nonlinear Schrödinger equations and nonlinear groups*,
  Funkcial. Ekvac. 30 (1987), 115–125: Theorem 1.1 (p. 116) (§4.1).
