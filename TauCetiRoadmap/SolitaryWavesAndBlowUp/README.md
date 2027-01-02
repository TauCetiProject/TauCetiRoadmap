# Roadmap: solitary waves and blow-up for the nonlinear Schrödinger and Klein–Gordon equations

**Summary.** Build the theory of standing waves and of blow-up for the focusing nonlinear
Schrödinger equation `i∂ₜu + Δu + |u|^α u = 0` on a Euclidean space `E` of dimension `d ≥ 1`, for
the powers `0 < α < 4/(d − 2)` (every `α > 0` when `d ≤ 2`). A standing wave `e^{iωt}φ` with
`φ ∈ H¹` is a solution exactly when `−Δφ + ωφ = |φ|^α φ`. The nonzero `φ` are the bound states, and
the bound states of least action are the ground states. For the focusing Klein–Gordon equation
`∂ₜ²u − Δu + u = |u|^α u`, `e^{iωt}φ` is a solution exactly when `φ` solves the same equation with
`1 − ω²` in place of `ω`.

The headline theorems are these.

- **Ground states.** For every `ω > 0` there is exactly one positive radial solution `Q_ω` that
  tends to `0` at infinity. The ground states are the functions `e^{iθ}Q_ω(x − y)`, every
  nonnegative bound state is a translate of `Q_ω`, and the kernel of the linearized operator
  `L₊ = −Δ + ω − (α + 1)Q_ω^α` is spanned by the partial derivatives of `Q_ω`.
- **The sharp Gagliardo–Nirenberg inequality and the mass threshold.** Every `f ∈ H¹` satisfies
  `‖f‖_{α+2}^{α+2} ≤ C‖∇f‖₂^{dα/2}‖f‖₂^{α+2−dα/2}`. The best constant is an explicit multiple of
  `‖Q₁‖₂^{−α}`, and for `f ≠ 0` equality holds exactly when `f(x) = cQ₁(λ(x − y))` with `c ∈ ℂ`,
  `λ > 0` and `y ∈ E`. At the mass-critical power `α = 4/d`, data in `H¹` with `‖u₀‖₂ < ‖Q₁‖₂` have
  global solutions that stay bounded in `H¹`.
- **Stability and instability.** If `α < 4/d`, the orbit `{e^{iθ}Q_ω(x − y)}` is stable in `H¹`. If
  `4/d ≤ α < 4/(d − 2)`, every `H¹` neighbourhood of a ground state contains data whose solutions
  blow up in finite time.
- **Merle's theorem.** At `α = 4/d`, let `u₀ ∈ H¹` have `‖u₀‖₂ = ‖Q₁‖₂`, and let its solution blow
  up at a finite time. Then the solution is the image of `e^{it}Q₁` under the scalings,
  translations, phases, Galilean boosts and pseudo-conformal transformations of the equation.
- **Klein–Gordon standing waves.** Let `d ≥ 2` and `|ω| < 1`. The orbit of the standing wave
  `e^{iωt}Q_{1−ω²}` is stable in `H¹ × L²` exactly when `dα < 4` and `ω_c < |ω| < 1`, where
  `ω_c² = α/(4 − (d − 1)α)`. Otherwise every neighbourhood of it contains data from which no
  solution is global and bounded.
- **Excited states.** For `d ≥ 2` there are infinitely many real radial bound states, with action
  tending to infinity. Every real radial bound state is linearly unstable for the Schrödinger
  equation when `dα > 4`, and for the Klein–Gordon equation when `(4 − (d − 1)α)ω² < α`.

The roadmap rests on **NonlinearSchrodingerEquations** for the `H¹` Cauchy theory, the conservation
laws, the symmetries, the virial identity and the Gagliardo–Nirenberg inequality without its best
constant. **SchrodingerOperatorsAndSpectralTypes** and **OperatorTheory/UnboundedOperators** supply
the spectral theory of `−Δ + V`. **PDE** supplies the Sobolev spaces, elliptic regularity and the
Strichartz estimates, and **SobolevMapsBetweenManifolds** a chain rule. **RiemannianGeometry**
supplies the spherical harmonics, **Isoperimetry** the rearrangement inequality for the gradients
of Lipschitz functions, and **VariationalMethods** the reflexivity of Hilbert spaces.
**SemilinearWaveEquations** supplies the Cauchy theory of the Klein–Gordon equation and the
conservation of its energy, **DispersiveHarmonicAnalysis** the fractional chain rule, and
**TopologicalCombinatorics** the Borsuk–Ulam theorem.

Layer 1 proves the compactness theorems for bounded sequences in `H¹` and the basic properties of
solutions that are continuous into `H¹`. Layer 2 studies the stationary equation, including the
existence theorem of Berestycki and Lions for general nonlinearities. Layer 3 proves the sharp
inequality and characterizes ground states through it. Layer 4 proves symmetry and uniqueness, and
Layer 5 analyses the linearization. Layer 6 proves stability, and defines the stability of a set
for a general evolution equation, and Layer 7 proves instability and the lower bound on the blow-up
rate. Layer 8 treats the mass-critical equation. Layer 9 treats the standing waves of the
Klein–Gordon equation, and Layer 10 the excited states.

## Conventions

- **Space and functions.** `E` is a finite-dimensional real inner product space of dimension
  `d ≥ 1` with Mathlib's Lebesgue measure `volume`. Functions are complex valued unless they are
  said to be real. `L^r` is `Lᵖ(E, ℂ)` with `r ∈ [1, ∞]`, and `⟨f, g⟩ = Re ∫ f ḡ` is the real inner
  product of `L²`. `B(x, r)` is the open ball, and `|S^{d−1}|` the surface measure of the unit
  sphere, with `|S⁰| = 2`.
- **Fourier transform and Sobolev spaces.** As in NonlinearSchrodingerEquations: Mathlib's
  `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, so `‖∇f‖₂² = ∫ (2π|ξ|)²|𝓕f(ξ)|² dξ`. `H¹` is normed by
  `‖f‖²_{H¹} = ‖f‖₂² + ‖∇f‖₂²` and is a real Hilbert space for the inner product
  `⟨f, g⟩ + ⟨∇f, ∇g⟩`. Its dual is `H⁻¹`, on which `f ∈ L²` acts through `h ↦ ⟨f, h⟩`.
- **Exponents.** `2* = 2d/(d − 2)` for `d ≥ 3` and `2* = ∞` for `d ≤ 2`; `4/(d − 2)` means `∞` for
  `d ≤ 2`. Unless a statement says otherwise, `0 < α < 4/(d − 2)`. Put `k = 4 − (d − 2)α`, which is
  then positive. The power `α = 4/d` is mass-critical.
- **The equation.** `(NLS)` is `i∂ₜu + Δu + |u|^α u = 0`, the equation of
  NonlinearSchrodingerEquations with `μ = −1`. Solutions are taken forward in time on `[0, T)`, in
  the sense of that roadmap (§1.2, `IsNLSSolution`). An **`H¹` solution** on `[0, T)` is a solution
  that is continuous into `H¹` (`IsFocusingH1Solution`, by §1.6). For `u₀ ∈ H¹`, `T_max(u₀)` is the
  maximal existence time of NonlinearSchrodingerEquations §5.1, and the solution **blows up in
  finite time** when `T_max(u₀) < ∞`. Time reversal `u(t) ↦ conj(u(−t))` gives the statements for
  negative times.
- **Functionals.** For `f ∈ H¹`:
  - `M(f) = ‖f‖₂²` (`mass`), `D(f) = ‖∇f‖₂²` (`kineticEnergy`) and `N(f) = ∫|f|^{α+2}`
    (`potentialEnergy`);
  - the energy `E(f) = ½D(f) − N(f)/(α + 2)` (`energy`, with `μ = −1`);
  - the action `S_ω(f) = E(f) + (ω/2)M(f)` (`action`);
  - `I_ω(f) = D(f) + ωM(f) − N(f)`, and `K(f) = D(f) − (dα/(2(α + 2)))N(f)`;
  - the variance `V(f) = ∫|x|²|f(x)|² dx ∈ [0, ∞]`.

  The letter `E` stands for the energy when it is applied to a function or appears together with
  these functionals, and for the space otherwise.
- **The stationary equation.** For `ω ∈ ℝ`, `(S_ω)` is `−Δφ + ωφ = |φ|^α φ` with `φ ∈ H¹`.
  `Q_ω` is the positive radial solution of §4.5, and `Q = Q₁`. Its **orbit** is
  `𝒪_ω = {e^{iθ}Q_ω(· − y) : θ ∈ ℝ, y ∈ E}` (`IsOnOrbit`). For `f ∈ H¹`, `dist(f, 𝒪_ω)` is the
  distance in `H¹` (`h1DistSq` is the squared distance of two functions).
- **The Klein–Gordon equation.** `(NLKG)` is `∂ₜ²u − Δu + u = |u|^α u`, the equation of
  SemilinearWaveEquations with `m = 1`, `μ = −1` and `p = α + 1`. Its solutions on `[0, T)` are
  pairs `(u, v)` with `v = ∂ₜu`, in the sense of that roadmap (§1.1, `IsKleinGordonSolution`). For
  `d ≥ 2`, the maximal solution with data `(f, g) ∈ H¹ × L²` and its existence time `T_max` are
  those of its §2.1. On `H¹ × L²` the energy is `𝓔(f, g) = ½‖g‖₂² + S₁(f)`, the charge is
  `𝓠(f, g) = Im∫f̄g` (`charge`), and `energyDistSq` is the squared distance. In Layers 9–10, for
  `|ω| < 1`, `c = 1 − ω²` and `Φ_ω = (Q_c, iωQ_c)`, whose orbit is the set of the
  `(e^{iθ}Q_c(· − y), iωe^{iθ}Q_c(· − y))` with `θ ∈ ℝ` and `y ∈ E`; and for `dα < 4`,
  `ω_c = (α/(4 − (d − 1)α))^{1/2}`. In §6.2 and §7.4, `𝓔` and `𝓠` are the abstract functionals of
  those sections.
- **Sources.** Sources with other normalizations are restated in these conventions. Weinstein's
  `σ` is `α/2`, and the equation `2iφ_t + Δφ + |φ|^{2σ}φ = 0` of Weinstein 1983 is `(NLS)` after
  `t ↦ 2t`. Shatah and Ohta–Todorova write `p = α + 1`, and `n = d` and `N = d` respectively. The
  abstract theorems of §6.2 and §7.4 have their own notation, which §6.2 compares with this one.
- **Constants.** `A ≲ B` means `A ≤ CB` with `C` depending only on `d`, `α` and the quantities
  named. The best constant in the Gagliardo–Nirenberg inequality is `C_α` (§3.2).

## Layer 1: compactness and solutions in H¹

### 1.1 Radial functions

A function in `H¹` is radial when it agrees almost everywhere with a function that is radial in the
sense of Mathlib's `Function.IsRadial`. Prove the following.
- **Density.** The radial functions in `C_c^∞(E)` are dense in the set of radial functions in `H¹`.
- **Strauss's lemma.** A radial `f ∈ H¹` has a representative that is continuous on `E ∖ {0}` and
  satisfies `|x|^{(d−1)/2}|f(x)| ≤ (2/|S^{d−1}|)^{1/2}‖f‖₂^{1/2}‖∇f‖₂^{1/2}` for `x ≠ 0`.
- **Compactness.** For `d ≥ 2` and `2 < p < 2*`, every sequence of radial functions that is bounded
  in `H¹` has a subsequence that converges in `Lᵖ`.

See Cazenave, *Semilinear Schrödinger Equations*, Proposition 1.7.1 and Lemmas 1.7.2–1.7.3,
pp. 20–21; Strauss, *Comm. Math. Phys.* 55 (1977), Radial Lemma 1, p. 155, and Compactness Lemma 2,
p. 156, with the `H¹` norm and for `|x| ≥ 1`; and Berestycki–Lions, *Arch. Rational Mech. Anal.* 82
(1983), Radial Lemma A.II, p. 339, and Theorem A.I′, p. 341.

Route:
- *Density.* Multiply by radial cut-offs, and convolve with radial mollifiers.
- *Strauss's lemma.* For a radial test function,
  `r^{d−1}|f(r)|² = −∫_r^∞ (s^{d−1}|f(s)|²)′ ds ≤ 2∫_r^∞ s^{d−1}|f||f′| ds`. Polar coordinates and
  the Cauchy–Schwarz inequality give the bound. If radial test functions `f_n` tend to `f` in `H¹`,
  the bound for `f_n − f_m` shows that the `f_n` converge uniformly outside every ball around `0`.
- *Compactness.* Take a subsequence that converges weakly in `H¹`. By local compactness it converges
  in `L²` on balls, and by Hölder's inequality with an `L^q` bound, `p < q < 2*`, also in `Lᵖ`.
  Outside a large ball the `Lᵖ` norms are uniformly small, by Strauss's lemma and Hölder's
  inequality between `L²` and `L^∞`.

**Checks.**

- The constant for `d = 1` is `(2/|S⁰|)^{1/2} = 1`, and `f = e^{−|x|}` gives equality in the limit
  `x → 0`: `‖f‖₂² = ‖f′‖₂² = 1` and `|f(0)| = 1`.
- For `d = 1` compactness fails: for a nonzero even `h ∈ C_c^∞`, the even functions
  `h(· − n) + h(· + n)` converge weakly to `0` with constant `Lᵖ` norm for large `n`.
- The endpoints are excluded. For a radial `h ∈ C_c^∞`, `h ≠ 0`:
  - `n^{−d/2}h(x/n)` is bounded in `H¹`, tends weakly to `0`, and has constant `L²` norm;
  - for `d ≥ 3`, `n^{(d−2)/2}h(nx)` is bounded in `H¹`, tends weakly to `0`, and has constant
    `L^{2*}` norm.

*Needs:* Mathlib's `Function.IsRadial` and `MeasureTheory.integral_fun_norm_addHaar`; PDE §1.2
(mollification); NonlinearSchrodingerEquations §3.2 (the `L^q` bounds); Tau Ceti's local
compactness `TauCeti.W1p.isCompactOperator_value_restrictL`; and the weak compactness of bounded
sequences in `H¹`, from Tau Ceti and VariationalMethods §1.1 (supplier contracts).

### 1.2 The Brezis–Lieb lemma

Prove (`tendsto_integral_abs_norm_rpow_sub_sub`): let `0 < p < ∞`, and let `(f_n)` be bounded in
`Lᵖ(X, ν; ℂ)` for a measure space `(X, ν)`. If `f_n → f` almost everywhere, then
`∫ ||f_n|^p − |f_n − f|^p − |f|^p| dν → 0`. So `‖f_n‖_p^p − ‖f_n − f‖_p^p → ‖f‖_p^p`. (Frank,
*Ground states of semi-linear PDEs*, Lemma 3.1, p. 11; Killip–Visan, *Nonlinear Schrödinger
equations at critical regularity*, Lemma A.5, p. 105, for `Lᵖ(ℝᵈ)`.)

Route: for every `ε > 0` there is `C_ε` with `||a + b|^p − |b|^p| ≤ ε|b|^p + C_ε|a|^p` for complex
`a` and `b`. With `g_n = f_n − f`, the positive part of
`||f_n|^p − |g_n|^p − |f|^p| − ε|g_n|^p` is at most `(1 + C_ε)|f|^p` and tends to `0` almost
everywhere. Apply dominated convergence, and then let `ε → 0`.

**Checks.**

- The bound on `‖f_n‖_p` is needed. On `(0, 1)` with `p = 2`, take `f = 1` and
  `f_n = 1 + n·1_{(0, 1/n)}`. Then `f_n → f` almost everywhere, but
  `∫ ||f_n|² − |f_n − f|² − |f|²| = ∫ 2n·1_{(0, 1/n)} = 2` for every `n`.

*Needs:* Mathlib's dominated convergence and Fatou's lemma.

### 1.3 Vanishing and nonvanishing

Prove the following.
- **A localized inequality.** There is a constant `c_d` such that, for `f ∈ H¹` and `r > 0`,
  `∫|f|^{2+4/d} ≤ c_d (sup_y ∫_{B(y, r)}|f|²)^{2/d}(‖∇f‖₂² + r^{−2}‖f‖₂²)`.
- **Vanishing.** If `(f_n)` is bounded in `H¹` and `sup_y ∫_{B(y, r)}|f_n|² → 0` for some `r > 0`,
  then `f_n → 0` in `Lᵖ` for every `2 < p < 2*`.
- **Nonvanishing.** Let `(f_n)` be bounded in `H¹`, and suppose that it does not tend to `0` in
  `Lᵖ` for some `2 < p < 2*`. Then there are a subsequence, points `y_n` and a nonzero `f ∈ H¹`
  such that `f_n(· + y_n)` converges to `f` weakly in `H¹`, almost everywhere, and in `L^q` on
  every ball for `2 ≤ q < 2*`.

See Cazenave, Lemma 1.7.7, p. 24, for the inequality; Lions, *Ann. Inst. H. Poincaré Anal. Non
Linéaire* 1 (1984), part 2, Lemma I.1, p. 231, for vanishing; and Frank, Theorem 3.3, pp. 12–13,
for nonvanishing, which rests there on Lemma 3.2, p. 12, and Lieb's translation lemma, Lemma 3.4,
p. 13.

Route: let `χ ∈ C_c^∞` be `1` on a unit cube. Apply the Gagliardo–Nirenberg inequality with power
`4/d` to the functions `χ(· − j)f`, where `j` runs over the integer lattice of an orthonormal
basis, and sum over `j`. The supports of the `χ(· − j)` overlap boundedly, and each is covered by a
fixed number of unit balls. This is the inequality for `r = 1`, and scaling gives every `r`. It
makes the `L^{2+4/d}` norm of a vanishing sequence tend to `0`, and Hölder's inequality with the
`L²` and `L^q` bounds (`q < 2*`) gives the other exponents. If `(f_n)` does not tend to `0` in some
`Lᵖ`, then by vanishing there are points `y_n` along a subsequence with `∫_{B(y_n, 1)}|f_n|²`
bounded below. Local compactness keeps this mass in the weak limit of `f_n(· + y_n)`.

**Checks.**

- The inequality is scale invariant. Replace `f` by `f(λ·)` and `r` by `r/λ`. Both sides are then
  multiplied by `λ^{−d}`, the right side because `(λ^{−d})^{2/d}λ^{2−d} = λ^{−d}`.
- The exponent `p = 2` is excluded: for `h ∈ C_c^∞`, `h ≠ 0`, the functions `n^{−d/2}h(x/n)` vanish
  in the sense above, and their `L²` norm is constant.

*Needs:* NonlinearSchrodingerEquations §3.2 (the Gagliardo–Nirenberg inequality); the local and
weak compactness theorems of §1.1.

### 1.4 Concentration-compactness

For `f ∈ L²` and `t > 0`, put `ρ(f, t) = sup_y ∫_{B(y, t)}|f|²`. Let `(f_n)` be a bounded sequence
in `H¹` with `‖f_n‖₂² = a > 0`, and put `μ = lim_{t→∞} liminf_n ρ(f_n, t) ∈ [0, a]`. Prove that
after passing to a subsequence:
- `ρ(f_n, t)` converges to some `γ(t)` for every `t > 0`, and `γ(t) → μ` as `t → ∞`, so every
  further subsequence has the same number `μ`;
- if `μ = a`, there are `y_n ∈ E` and `f ∈ H¹` with `f_n(· + y_n) → f` in `Lᵖ` for `2 ≤ p < 2*`;
- if `μ = 0`, then `f_n → 0` in `Lᵖ` for `2 < p < 2*`;
- in every case there are `v_n, w_n ∈ H¹` with disjoint supports such that:
  - `|v_n| + |w_n| ≤ |f_n|` and `‖v_n‖_{H¹} + ‖w_n‖_{H¹} ≲ ‖f_n‖_{H¹}`;
  - `‖v_n‖₂² → μ` and `‖w_n‖₂² → a − μ`;
  - `liminf (D(f_n) − D(v_n) − D(w_n)) ≥ 0`;
  - `∫|f_n|^p − ∫|v_n|^p − ∫|w_n|^p → 0` for `2 ≤ p < 2*`.

See Cazenave, Lemmas 1.7.4–1.7.5, pp. 21–23, where the normalization `‖u‖_{L²} = a` must read
`‖u‖²_{L²} = a`, and Proposition 1.7.6, pp. 23–24, with its proof on pp. 25–27; and Lions, part 1,
Lemma I.1, p. 115, for nonnegative functions in `L¹`.

Route: the functions `ρ(f_n, ·)` are nondecreasing. Hölder's inequality with an `L^r` bound,
`r > 2`, makes them Hölder continuous on bounded sets of `t`, uniformly in `n`. For every integer
`j ≥ 1` choose `n_j > n_{j−1}` with `ρ(f_{n_j}, j) ≤ μ + 1/j`. By the Arzelà–Ascoli theorem, the
functions `ρ(f_{n_j}, ·)` converge locally uniformly to some `γ` along a subsequence. For every `t`,
`liminf_n ρ(f_n, t) ≤ γ(t) ≤ μ`, so `γ(t) → μ` as `t → ∞`. Write `(f_n)` for this subsequence and
`t_n → ∞` for the corresponding radii `j`. Then `ρ(f_n, t_n)` and `ρ(f_n, t_n/2)` tend to `μ`.
- *The splitting.* Choose `y_n` such that `∫_{B(y_n, t_n/2)}|f_n|²` tends to `μ`. Multiply `f_n` by
  two smooth cut-offs with disjoint supports and gradients of size `1/t_n`. One is `1` on
  `B(y_n, t_n/2)` and gives `v_n`, and the other is `1` outside `B(y_n, t_n)` and gives `w_n`. Both
  vary only between these two spheres, where the mass of `f_n` tends to `0`. With the `L^q` bounds,
  `q < 2*`, the `Lᵖ` norm of `f_n` there also tends to `0`.
- *`μ = 0`.* Here `γ = 0`, and §1.3 applies.
- *`μ = a`.* Choose `T` with `γ(T) > a/2`, and for large `n` choose `y_n` with
  `∫_{B(y_n, T)}|f_n|² > a/2`. Let `0 < ε < a/2`, and choose `t` with `γ(t) > a − ε`. For large `n`
  some ball of radius `t` carries more than `a − ε` of the mass. It meets `B(y_n, T)`, because the
  total mass is `a`, so it lies in `B(y_n, T + 2t)`. So little mass of `f_n(· + y_n)` lies outside
  large balls, uniformly in `n`. Local compactness now gives convergence in `L²` along a
  subsequence, and the `L^q` bounds give convergence in `Lᵖ`.

**Checks.**

- The normalization matters. With `‖f_n‖₂ = a` in place of `‖f_n‖₂² = a`, `ρ(f_n, t) → a²` as
  `t → ∞`. A sequence constant in `n` then has `μ = a²`, so for `a ≠ 1` the criterion `μ = a`
  misses the compact case.
- Splitting: for `h ∈ C_c^∞`, `h ≠ 0` and a unit vector `e`, the sequence
  `h(· − ne) + h(· + ne)` has `a = 2‖h‖₂²` and `μ = ‖h‖₂²` for large `n`, with the two bumps as
  `v_n` and `w_n`.

*Needs:* §1.3 and the local and weak compactness theorems of §1.1; NonlinearSchrodingerEquations
§3.2 (the `L^q` bounds); Mathlib's Arzelà–Ascoli theorem.

### 1.5 The functionals on H¹

Prove that `M`, `D` and `N` are twice continuously differentiable on the real Hilbert space `H¹`,
for every `0 < α < 4/(d − 2)`, with the following derivatives:
- `N′(f)h = (α + 2) Re ∫ |f|^α f h̄`;
- `N″(f)(h, g) = (α + 2) ∫ (|f|^α Re(h ḡ) + α|f|^{α−2} Re(f̄h) Re(f̄g))`, where the second term is
  `0` at the zeros of `f`.

So the energy, `S_ω`, `I_ω` and `K` are twice continuously differentiable on `H¹`, and `f` solves
`(S_ω)` exactly when `S_ω′(f) = 0`. (Cazenave, p. 258, for continuous differentiability.)

Route: `z ↦ |z|^α z` is a `C¹` map of the plane, with derivative of size at most `C|z|^α`. By
Hölder's inequality and dominated convergence, `f ↦ |f|^α f` is then a `C¹` map from `L^{α+2}` to
its dual. Compose it with the embedding `H¹ ⊆ L^{α+2}`.

**Checks.**

- The regularity is sharp. Since `N(sf) = |s|^{α+2}N(f)` for real `s`, the functional `N` is not
  three times differentiable at `0` when `0 < α < 1`.
- For `α = 2`, `N(f) = ∫|f|⁴`, and the formula gives
  `N″(f)(h, h) = 4∫(|f|²|h|² + 2(Re f̄h)²)`. This is the second derivative at `0` of
  `s ↦ ∫(|f|² + 2s Re(f̄h) + s²|h|²)²`.

*Needs:* NonlinearSchrodingerEquations §3.1 (the `C¹` power nonlinearity) and §3.2 (the embedding);
Mathlib's dominated convergence.

### 1.6 Solutions that are continuous into H¹

Let `u` be an `H¹` solution on `[0, T)`. Prove the following.
- **The definition.** A solution `w` on `[0, T)` is continuous into `H¹` exactly when `D(w(t))` is
  finite and continuous in `t`, which is the condition in `IsFocusingH1Solution`.
- **Maximality.** `T ≤ T_max(u(0))`, and `u` is the restriction of the maximal solution to `[0, T)`.
  So `M(u(t))` and `E(u(t))` are constant, and `u ∈ L^q_loc([0, T); W^{1,α+2})` with
  `q = 4(α + 2)/(dα)`. If `T < ∞` and `‖∇u(t)‖₂ → ∞` as `t → T`, then `T = T_max(u(0))`.
- **Symmetries.** The scalings, translations, phases and Galilean transformations of
  NonlinearSchrodingerEquations §2.1–§2.2 map `H¹` solutions to `H¹` solutions, and so do the
  restarting and gluing of its §1.2. For `0 < S < T`, the function `t ↦ conj(u(S − t))` is an `H¹`
  solution on `[0, S)`.
- **The equation in `H⁻¹`.** `u ∈ C¹([0, T); H⁻¹)`, and `(d/dt)⟨u(t), h⟩ = E′(u(t))(ih)` for every
  `h ∈ H¹`, where `E′(f)h = ⟨∇f, ∇h⟩ − ⟨|f|^α f, h⟩`.
- **The localized variance law.** For real `ψ ∈ C_c^∞(E)`, `∫ψ|u(t)|²` is continuously
  differentiable on `[0, T)`, with derivative `2∫∇ψ · Im(ū∇u)`.
- **The variance.** If `|x|u(0) ∈ L²`, then `V(u(t))` is twice continuously differentiable on
  `[0, T)`, and the formulas of NonlinearSchrodingerEquations §9.1 for its two derivatives hold on
  `[0, T)`, including `t = 0`.

See Cazenave, Definition 3.1.1 and Remark 3.1.2 (iii), pp. 56–57, for the equation in `H⁻¹`, and
Remark 3.1.6 (i), p. 58, for maximality. In Lemma 6.5.2, pp. 179–181, Cazenave pairs the equation
with `ie^{−2ε|x|²}|x|²u`, as the route below does with `iψu`. Proposition 6.5.1, p. 179, covers
`t = 0`. Hmidi–Keraani, *Int. Math. Res. Not.* 2005, (2.27), p. 2821, use the localized law.

Route:
- *The definition.* Let `t_n → t`, and suppose that `D(w(t_n)) → D(w(t)) < ∞`. Then `(w(t_n))` is
  bounded in `H¹` and tends to `w(t)` in `L²`, so it tends to `w(t)` weakly in `H¹`. The norms
  converge too, so it converges in `H¹`.
- *Maximality.* By NonlinearSchrodingerEquations §5.2, `u` agrees with the maximal solution where
  both are defined. If `T > T_max`, the blow-up alternative contradicts the continuity of
  `‖∇u(t)‖₂` at `T_max`. The rest is NonlinearSchrodingerEquations §5.1.
- *Symmetries.* Dilations, translations, phases and the multiplications by `e^{i⟨v, x⟩/2}` act
  continuously on `H¹`. For the reversal, subtract the weak formulation at time `S − t` from that at
  time `S`, and take complex conjugates. This gives the weak formulation of the reversed function
  for `0 ≤ t ≤ S`.
- *The equation.* For Schwartz `h`, the real part of the weak formulation is
  `⟨u(t), h⟩ = ⟨u(0), h⟩ + ∫_0^t E′(u(s))(ih) ds`. By §1.5, `s ↦ E′(u(s))` is continuous into
  `H⁻¹`. Since Schwartz functions are dense in `H¹`, the formula holds for every `h ∈ H¹`.
- *The localized law.* Divide
  `∫ψ|u(t)|² − ∫ψ|u(s)|² = ⟨u(t) − u(s), ψ(u(t) + u(s))⟩` by `t − s`, and let `s → t`. The limit
  is `2E′(u)(iψu)`. Since `⟨∇u, iψ∇u⟩` and `⟨|u|^α u, iψu⟩` vanish, it equals
  `2⟨∇u, iu∇ψ⟩ = 2∫∇ψ · Im(ū∇u)`.
- *The variance.* Let `w` be the maximal solution with `w(0) = conj(u(0))`, and let `0 < S < ∞` be
  less than its maximal time. Put `ũ(t) = conj(w(S − t))` for `0 ≤ t ≤ S`, and `ũ(S + t) = u(t)` for
  `0 ≤ t < T`. As above, `ũ` satisfies the weak formulation up to `t = S`. Adding that of `u` gives
  it on `[0, S + T)`, so `ũ` is an `H¹` solution there. By NonlinearSchrodingerEquations §9.1 for
  `w`, `|x|ũ(0) ∈ L²`. Apply the same section to `ũ`, for which `S` is an interior time. By its
  formula, the second derivative is continuous.

**Checks.**

- If `S_ω′(φ) = 0` and `u = e^{iωt}φ`, then `E′(u) = −ω⟨u, ·⟩`. So the equation reads
  `(d/dt)⟨u, h⟩ = −ω⟨u, ih⟩ = ⟨iωu, h⟩`, as it should.
- Let `φ` be real with `S_ω′(φ) = 0`. The Galilean transformation with velocity `v` maps `e^{iωt}φ`
  to a solution `u` with `Im(ū∇u) = ½|u|²v`. So `(d/dt)∫ψ|u|² = ∫⟨∇ψ, v⟩|u|²`. This is right,
  because `|u|²` moves with velocity `v`.
- A finite `D(w(t))` is not enough for continuity into `H¹`. For a nonzero `h ∈ C_c^∞` and `ξ ≠ 0`
  in `E`, put `w(0) = h`, and `w(t) = h + te^{i⟨ξ, x⟩/t}h` for `t > 0`. As `t → 0`, `w(t) → h` in
  `L²`, but `D(w(t)) → D(h) + |ξ|²M(h)`.

*Needs:* §1.5; NonlinearSchrodingerEquations §1.2, §2.1–§2.2, §5.1–§5.2 and §9.1; PDE §1.2 (the
density of test functions).

### Examples

The acceptance examples of this layer are the equality case `e^{−|x|}` of Strauss's lemma for
`d = 1`, the failures of radial compactness at `d = 1`, `p = 2` and `p = 2*`, the unbounded sequence
of §1.2, the two separating bumps of §1.4, and the boosted profile and the oscillating curve of
§1.6.

### Dependencies

NonlinearSchrodingerEquations §1.2, §2.1–§2.2, §3.1–§3.2, §5.1–§5.2 and §9.1; PDE §1.2;
VariationalMethods §1.1; Tau Ceti's local and weak compactness theorems; Mathlib's measure theory.
Layers 2, 3 and 5–10 consume this one.

## Layer 2: the stationary equation

### 2.1 Bound states, regularity and decay

A **bound state** of frequency `ω` is a nonzero `φ ∈ H¹` that solves `(S_ω)`, tested against
Schwartz functions (`IsNLSBoundState`). Prove the following.
- **Local regularity.** Let `Ω ⊆ E` be open, and let `m ≥ 0` be an integer. If `v ∈ H¹_loc(Ω)` and
  `Δv ∈ W^{m,p}_loc(Ω)` for every `p < ∞`, then `v ∈ W^{m+2,p}_loc(Ω)` for every `p < ∞`.
- **Standing waves.** For `φ ∈ H¹`, `e^{iωt}φ` is an `H¹` solution of `(NLS)` exactly when `φ`
  solves `(S_ω)`. Then for `v ∈ E` the boosted function
  `e^{i(⟨v, x⟩/2 − |v|²t/4 + ωt)}φ(x − vt)` is an `H¹` solution too.
- **Regularity.** If `φ ∈ H¹` solves `(S_ω)` for some `ω ∈ ℝ`, then `φ ∈ W^{3,p}` for
  `2 ≤ p < ∞`. So `φ ∈ C²`, and its derivatives of order at most `2` tend to `0` at infinity.
- **Decay.** If moreover `ω > 0`, then `φ` and its derivatives of order at most `2` decay
  exponentially: they are bounded by `Ce^{−ε|x|}` for some `C, ε > 0`.
- **Positivity.** If `φ ≥ 0` is a bound state, then `φ > 0` everywhere and `φ ∈ C^∞`.

See Cazenave, Theorem 8.1.1, pp. 256–257, for `ω > 0`: the regularity, and the decay of `φ` and
`∇φ`. See Tao, *Nonlinear Dispersive Equations*, Proposition B.7, p. 353, for nonnegative
solutions.

Route:
- *Local regularity.* For `χ ∈ C_c^∞(Ω)`,
  `(1 − (2π)⁻²Δ)(χv) = χv − (2π)⁻²(χΔv + 2∇χ · ∇v + vΔχ)`. The operator `1 − (2π)⁻²Δ` has the
  symbol `1 + |ξ|²`. By PDE §1.3, applied to real and imaginary parts, its inverse maps `W^{j,p}` to
  `W^{j+2,p}` for `1 < p < ∞`. For `m = 0`, start from `p = 2`, and raise the exponent step by step
  with the Sobolev embeddings of `∇v`. Then use induction on `m`.
- *Standing waves.* Insert `e^{iωt}φ` into the weak formulation. For the boost, use
  NonlinearSchrodingerEquations §2.2 and §1.6.
- *Regularity.* Here `(1 − (2π)⁻²Δ)φ = φ + (2π)⁻²(|φ|^α φ − ωφ)`. Apply the inverse separately to
  `|φ|^α φ` and to the multiple of `φ`. Iterate with the Sobolev embeddings until `φ` is bounded,
  and then differentiate the equation once.
- *Decay of `φ`.* Where `|φ|^α ≤ ω/2`, `Δ|φ|² ≥ 2(ω − |φ|^α)|φ|² ≥ ω|φ|²`. Apply Tau Ceti's decay
  lemma to `|φ|²`.
- *Decay of the derivatives.* Since `φ ∈ W^{3,p}` for `2 ≤ p < ∞`, its second derivatives are
  bounded and Hölder continuous of some exponent `γ > 0`. Let `m` be the supremum of `|φ|` on
  `B(x, 1)`. Taylor's formula bounds `|∇φ(x)|` by a multiple of `m/h + h` for `0 < h ≤ 1`. Where
  `m ≤ 1`, take `h = m^{1/2}`. In the same way, with the supremum `m` of `|∇φ|`, the second
  derivatives are bounded by a multiple of `m/h + h^γ`.
- *Positivity.* Since `Δφ ≤ ωφ`, also `Δφ ≤ max(ω, 0)φ`, and a zero of `φ` would be a nonpositive
  minimum. The strong minimum principle then gives `φ = 0`. So `φ` is positive, and `φ ∈ C²`. If
  `φ ∈ C^m` with `m ≥ 2`, then `φ^{α+1} ∈ C^m`, so `φ ∈ W^{m+2,p}_loc` for every `p < ∞` by local
  regularity, and `φ ∈ C^{m+1}` by Morrey's inequality. By induction, `φ ∈ C^∞`.

**Checks.**

- `p = ∞` is excluded in the local regularity. For `d = 2` let `v = x₁x₂ log|x|`. Then
  `Δv = 4x₁x₂/|x|²` is bounded, but
  `∂₁∂₂v = log|x| + 1 − 2x₁²x₂²/|x|⁴` is not bounded near `0`.
- For `d = 1`, `Q_ω(x) = (ω(α + 2)/2)^{1/α} sech^{2/α}(α√ω x/2)` (§2.3) is asymptotic to a multiple
  of `e^{−√ω|x|}`, so no rate above `√ω` can hold in general.
- The sign of the frequency: `u = e^{iωt}φ` gives `i∂ₜu = −ωu`, so `(NLS)` becomes
  `−ωφ + Δφ + |φ|^α φ = 0`, which is `(S_ω)`. With `e^{−iωt}φ` the frequency in `(S_ω)` would be
  `−ω`.

*Needs:* §1.6; NonlinearSchrodingerEquations §1.2, §2.2 and §3.1–§3.2; PDE §1.1, §1.3 and §1.4; Tau
Ceti's decay lemma `TauCeti.le_mul_exp_of_sq_mul_le_laplacian` and strong minimum principle
`TauCeti.eqOn_const_of_laplacian_add_fderiv_le_mul_of_isMinOn`.

### 2.2 The Pohozaev identity and nonexistence

**General nonlinearities.** Let `g : ℝ → ℝ` be continuous with `g(0) = 0`, and let
`G(s) = ∫_0^s g`. Let `u ∈ L^∞_loc` be real with `−Δu = g(u)`, `∇u ∈ L²` and `G(u) ∈ L¹`. Prove
that `(d − 2)‖∇u‖₂² = 2d∫G(u)`.

**The power nonlinearity.** Let `α > 0` be arbitrary, let `ω ∈ ℝ`, and let
`φ ∈ H¹ ∩ L^{α+2} ∩ L^∞_loc` solve `(S_ω)`. Prove:
- `D(φ) + ωM(φ) = N(φ)` and `(d − 2)D(φ) + dωM(φ) = (2d/(α + 2))N(φ)`;
- hence `K(φ) = 0` and `kD(φ) = dαωM(φ)`.

When `0 < α < 4/(d − 2)`, §2.1 gives the integrability hypotheses. For a bound state the identities
then give:
- `ω > 0`, so there is no bound state with `ω ≤ 0`;
- `D(φ) = (dαω/k)M(φ)` and `N(φ) = (2(α + 2)ω/k)M(φ)`;
- `S_ω(φ) = D(φ)/d = (αω/k)M(φ)` and `E(φ) = ((dα − 4)/(2dα))D(φ)`.

When `d ≥ 3`, `α ≥ 4/(d − 2)` and `ω > 0`, they give `φ = 0`.

See Berestycki–Lions, Proposition 1, p. 320, with its proof on pp. 320–321, for general `g` and
`d ≥ 3`; and Cazenave, Lemma 8.1.2, pp. 257–258, and Corollary 8.1.3, p. 259, for the power
nonlinearity with `ω > 0`.

Route: by the local regularity of §2.1, `u` and `φ` are in `W^{2,p}_loc` for every `p < ∞`. Let
`χ ∈ C_c^∞(E)` be `1` on `B(0, 1)` and `0` outside `B(0, 2)`, and put `χ_R = χ(·/R)`. For general
`g`, multiply the equation by `χ_R x · ∇u` and integrate by parts, with
`∇u · ∇(x · ∇u) = |∇u|² + ½x · ∇|∇u|²`. As `R → ∞`, the terms without derivatives of `χ_R` give the
identity. The other terms are at most `C∫_{R≤|x|≤2R}(|∇u|² + |G(u)|)`, which tends to `0`. For
`(S_ω)`, multiply by `χ_R φ̄` and by `χ_R x · ∇φ̄`, and take real parts. For `R ≥ 1` the error terms
are at most `C∫_{R≤|x|≤2R}(|∇φ|² + |φ|² + |φ|^{α+2})`. No division by `d − 2` is needed, so every
`d ≥ 1` is covered. Berestycki–Lions integrate over balls instead.

**Checks.**

- `d = 1`, `α = 2`, `ω = 1`, `Q = √2 sech x`: `M(Q) = 4`, `D(Q) = 4/3` and `N(Q) = 16/3`. Then
  `D + M = N`, and `(d − 2)D + dM = −4/3 + 4 = 8/3 = (2d/(α + 2))N`.
- `ω > 0` cannot be weakened to `ω ≥ 0` in the last statement. For `d ≥ 3`, at `α = 4/(d − 2)` and
  `ω = 0`, the function `U(x) = (1 + |x|²/(d(d − 2)))^{−(d−2)/2}` solves `−ΔU = U^{α+1}`. It lies in
  `H¹` exactly when `d ≥ 5`, and `kD = dαωM` then reads `0 = 0`.

*Needs:* §2.1; PDE §1.1 and §1.4.

### 2.3 One space dimension

Let `d = 1`, `α > 0` and `ω > 0`. Prove that the bound states of frequency `ω` are exactly the
functions `e^{iθ}Q_ω(· − y)`, with
`Q_ω(x) = (ω(α + 2)/2)^{1/α} sech^{2/α}(α√ω x/2)`, and that
`M(Q_ω) = ω^{2/α−1/2}(2/α)((α + 2)/2)^{2/α}Β(1/2, 2/α)` with Euler's beta function `Β`. (Cazenave,
Theorem 8.1.6, p. 259, with its proof on pp. 260–261; Berestycki–Lions, Theorem 5, pp. 335–336, for
general real nonlinearities.)

Route: a bound state satisfies `½|φ′|² − (ω/2)|φ|² + |φ|^{α+2}/(α + 2) = 0`, since the left side is
constant and tends to `0` at infinity. So `φ` has no zeros, and we can write `φ = ρe^{iθ}`. The
equation makes `ρ²θ′` constant, and boundedness of `|φ′|` makes the constant `0`, so `θ` is
constant. At a maximum point of `ρ` the identity fixes the value of `ρ`, and uniqueness for the
initial value problem identifies `φ`. For the mass, substitute `s = sinh(α√ω x/2)`.

**Checks.**

- The profile. Take `ω = 1` and write `Q = As^{2/α}` with `s = sech(αx/2)` and
  `A^α = (α + 2)/2`. Then `Q″ = Q − (1 + α/2)s²Q = Q − Q^{α+1}`.
- The masses for `ω = 1`: `‖Q‖₂²` is `6` for `α = 1`, `4` for `α = 2`, and `√3π/2` for the
  mass-critical power `α = 4`, since `Β(1/2, 2) = 4/3`, `Β(1/2, 1) = 2` and `Β(1/2, 1/2) = π`.
  Cazenave, Remark 6.6.3, p. 197, prints `π√3` for the last, which is twice the correct value.

*Needs:* §2.1; Mathlib's uniqueness theorem for ordinary differential equations; Tau Ceti's
`TauCeti.integral_one_add_sq_rpow`.

### 2.4 General nonlinearities

**The rearrangement inequality.** Let `d ≥ 2`, and let `f ∈ H¹` be nonnegative. Prove that its
Schwarz rearrangement `f*` is in `H¹` with `‖∇f*‖₂ ≤ ‖∇f‖₂`.

**The Brezis–Kato theorem.** Let `d ≥ 3`, let `Ω ⊆ E` be open, and let `v ∈ H¹_loc(Ω)` be real with
`−Δv = qv` for some real `q ∈ L^{d/2}_loc(Ω)`. Prove that `v ∈ Lᵖ_loc(Ω)` for every `p < ∞`.

Let `d ≥ 3`, and let `g : ℝ → ℝ` be continuous and odd, with `G(s) = ∫_0^s g`. Assume:
- `−∞ < liminf_{s→0⁺} g(s)/s ≤ limsup_{s→0⁺} g(s)/s < 0`;
- `limsup_{s→∞} g(s)/s^{(d+2)/(d−2)} ≤ 0`, where `−∞` is allowed;
- `G(ζ) > 0` for some `ζ > 0`.

Prove the following.
- **The Berestycki–Lions theorem** (`exists_radial_solution_of_berestyckiLions`). The equation
  `−Δu = g(u)` has a solution `u ∈ C²(E)` that is positive, radial and nonincreasing in `|x|`. This
  `u` and its derivatives of order at most `2` decay exponentially.
- **Least action.** Assume also that `g(s)/s^{(d+2)/(d−2)} → 0` as `s → ∞`. Then `u` can be chosen
  to minimize `½∫|∇v|² − ∫G(v)` among all nonzero real solutions `v ∈ H¹` of `−Δv = g(v)`.

See Berestycki–Lions: (1.1)–(1.3) and Theorem 1, p. 317; Theorem 2, p. 324, with its proof on
pp. 324–327; Lemmas 1 and 2, pp. 328–329; Theorem 3, p. 331; and (III.3), p. 342, for the
rearrangement inequality. Their proof of Lemma 1 cites the Brezis–Kato theorem. The extra
assumption for least action is (1.2 bis), p. 324. Their Theorem 3 compares the solutions of the
equation for a truncated `g` (pp. 323–324), and under (1.2 bis) no truncation is needed.

Route:
- *The rearrangement inequality.* Take test functions `g_n → f` in `H¹`. Their positive parts
  `f_n = g_n⁺` are Lipschitz with compact support, with `f_n → f` in `L²` and
  `‖∇f_n‖₂ ≤ ‖∇g_n‖₂`. Isoperimetry §5.2 with `Φ(s) = s²` gives `‖∇f_n*‖₂ ≤ ‖∇f_n‖₂`.
  Rearrangement is a contraction in `L²`, so `f_n* → f*` in `L²`. Now use the weak lower
  semicontinuity of `‖∇·‖₂`.
- *The Brezis–Kato theorem.* Let `s ≥ 0` with `v ∈ L^{2s+2}_loc(Ω)`, let `η ∈ C_c^∞(Ω)` be real and
  `L > 0`, and put `v_L = min(|v|, L)` and `w = ηv·v_L^s`. Testing the equation with `η²v·v_L^{2s}`
  gives `‖∇w‖₂² ≤ C_s∫(|∇η|² + |q|η²)v²v_L^{2s}`. On the support of `η`, write `q` as a bounded
  function plus a function whose norm in `L^{d/2}` is small. By the Sobolev inequality, the second
  function contributes at most `½‖∇w‖₂²`. So `‖∇w‖₂` is bounded independently of `L`. As `L → ∞`,
  the Sobolev inequality gives `v ∈ L^{2*(s+1)}_loc(Ω)`. Start with `s = 0`, and iterate.
- *Truncation.* Since `G(0) = 0` and `G` is positive somewhere, there is `ζ > 0` with `G(ζ) > 0`
  and `g(ζ) > 0`. If `g` has a zero above `ζ`, let `s₀` be the first one. Set `g` to `0` on
  `[s₀, ∞)` and extend it as an odd function. If `g` has no zero above `ζ`, leave it unchanged. The
  result satisfies the three conditions and (1.2 bis). In the first case, test its equation with
  `(u − s₀)⁺` and `(−u − s₀)⁺`. This gives `|u| ≤ s₀`, so `u` solves the original equation. From
  here on `g` satisfies (1.2 bis), so `|g(s)| ≤ C(|s| + |s|^{(d+2)/(d−2)})`.
- *Minimization.* Minimize `‖∇w‖₂²` over the real `w ∈ H¹` with `∫G(w) = 1`. The constraint set is
  not empty: a function that is `ζ` on a large ball and falls to `0` in a layer of thickness `1` has
  `∫G(w) > 0`, and a dilation gives the value `1`. Replacing `w` by `|w|*` keeps `∫G(w)`, because
  `G` is even and rearrangement preserves the distribution function, and it does not increase
  `‖∇w‖₂`. So some minimizing sequence consists of radial nonincreasing functions. Choose `m > 0`
  with `g(s) ≤ −ms` for small `s > 0`. Then `G(s) ≤ −(m/2)s² + C|s|^{2*}`, so `∫G(w) = 1` gives
  `(m/2)‖w‖₂² ≤ C‖w‖_{2*}^{2*} − 1`. With the Sobolev inequality, this bounds the sequence in `H¹`
  (compare pp. 325–326). On `[0, ∞)` write `g = g₁ − g₂` with `g₁(s) = (g(s) + ms)⁺`, so that
  `g₂(s) ≥ ms`. Then `g₁ = 0` near `0` and `g₁(s) = o(s^{(d+2)/(d−2)})` at infinity. Let `G₁` and
  `G₂` be their integrals. The compactness theorem of §1.1 gives the convergence of `∫G₁` along a
  subsequence, and Fatou's lemma treats `∫G₂`. (Berestycki–Lions use Theorem A.I, p. 338, for
  `∫G₁`.) So the weak limit `u` has `∫G(u) ≥ 1`, and `‖∇u‖₂²` is at most the infimum. If `∫G(u)`
  were greater than `1`, a dilation would lower `‖∇u‖₂` further. So `u` is a minimizer.
- *The equation.* By dilation, `‖∇w‖₂²(∫G(w))^{−(d−2)/d}` is least at `w = u` among the real
  `w ∈ H¹` with `∫G(w) > 0`. Let `h ∈ C_c^∞(E)` be real. By dominated convergence on the support of
  `h`, `∫G(u + th)` has the derivative `∫g(u)h` at `t = 0`. So `−Δu = θg(u)` with
  `θ = ((d − 2)/(2d))‖∇u‖₂² > 0`, and a dilation makes `θ = 1`. Berestycki–Lions use a Lagrange
  multiplier instead (p. 327).
- *Regularity and decay.* Put `q = g(u)/u` where `u ≠ 0`, and `q = 0` elsewhere. Then
  `|q| ≤ C(1 + |u|^{4/(d−2)})`, so `q ∈ L^{d/2}_loc`. By the Brezis–Kato theorem, `u` and `g(u)` are
  in `Lᵖ_loc` for every `p < ∞`, and §2.1 gives `u ∈ W^{2,p}_loc`. So `u ∈ C¹`, and the radial
  equation makes it `C²`. For `0 ≤ s ≤ sup u`, `g(s) ≥ −Cs`, so `u > 0` by the strong minimum
  principle. Since `g(s) ≤ −ms` for small `s > 0`, Tau Ceti's decay lemma gives the decay of `u`.
  That of its derivatives follows from the radial equation (p. 330).
- *Least action.* As above, every real solution `v ∈ H¹` is locally bounded, so §2.2 gives
  `(d − 2)‖∇v‖₂² = 2d∫G(v)`. If `v ≠ 0`, then `∫G(v) > 0`, and the action of `v` is `‖∇v‖₂²/d`.
  Compare the values of `‖∇w‖₂²(∫G(w))^{−(d−2)/d}` at `u` and `v`. This gives `‖∇u‖₂ ≤ ‖∇v‖₂`.

**Checks.**

- The Brezis–Kato theorem does not give bounded functions. For `d ≥ 3`, the function
  `v = log(1/|x|)` on `B(0, 1/2)` satisfies `−Δv = qv` with `q = (d − 2)/(|x|² log(1/|x|))`. Here
  `q ∈ L^{d/2}`, because `∫_0^{1/2} r^{−1}(log(1/r))^{−d/2} dr < ∞`.
- The condition on `q` cannot be weakened to `|q| ≤ C|x|^{−2}`. For `d ≥ 3` and
  `0 < a < (d − 2)/2`, the function `v = |x|^{−a}` is in `H¹_loc` with
  `−Δv = a(d − 2 − a)|x|^{−2}v`, but `v ∉ Lᵖ_loc` for `p ≥ d/a`.
- For `g(s) = |s|^α s − ωs`, the three conditions hold exactly when `ω > 0` and `α < 4/(d − 2)`. At
  `α = 4/(d − 2)`, `g(s)/s^{(d+2)/(d−2)} → 1`. This matches the nonexistence results of §2.2.
- For `d = 3` and `g(s) = −ωs + s³ − s⁵`, the second condition holds because `g(s)/s⁵ → −1`. The
  third says that `s²/4 − s⁴/6 > ω/2` for some `s`, that is `ω < 3/16`, since the maximum is `3/32`,
  at `s² = 3/4`. This `g` does not satisfy (1.2 bis), because its negative part has critical growth.
- The choice of `ζ` in the truncation matters. For `g(s) = −ωs + s³ − s⁵` with `0 < ω < 3/16`, take
  a `ζ` above the largest zero of `g` with `G(ζ) > 0`. Then `g` has no zero above `ζ`, and without
  truncation (1.2 bis) fails.

*Needs:* §1.1, §2.1 and §2.2; Isoperimetry §5.2; PDE §1.1, §1.2 and §1.4; VariationalMethods
§§1.1–1.2; Tau Ceti's `TauCeti.schwarzRearrangement`, with its equimeasurability and `L²`
contraction, chain rules `TauCeti.W1p.hasWeakFDerivOn_comp` and `TauCeti.W1p.posPartAbove`, weak
compactness, decay lemma and strong minimum principle; Mathlib's dominated convergence and Fatou's
lemma.

### 2.5 Two competing powers

Let `β, γ > 0` and `0 < α < α′`, with `α′` arbitrary. This section treats
`−Δφ + ωφ = β|φ|^α φ − γ|φ|^{α′}φ`, whose cubic–quintic case `α = 2`, `α′ = 4` is the last example of
§2.4. For `f ∈ H¹ ∩ L^{α′+2}` put
`E(f) = ½D(f) − (β/(α + 2))∫|f|^{α+2} + (γ/(α′ + 2))∫|f|^{α′+2}`, and let
`κ = (1 − α/α′)A(αA/(α′B))^{α/(α′−α)}` with `A = β/(α + 2)` and `B = γ/(α′ + 2)`.

Prove the following.
- **The sharp bound** (`mul_rpow_sub_mul_rpow_le`, `mul_rpow_sub_mul_rpow_eq_iff`). For
  `0 < p < r`, `A ≥ 0`, `B > 0` and `q ≥ 0`,
  `Aq^p − Bq^r ≤ (1 − p/r)A(pA/(rB))^{p/(r−p)}`. For `A > 0` equality holds exactly at
  `q = (pA/(rB))^{1/(r−p)}`.
- **The mass bound** (`integral_mul_rpow_sub_mul_rpow_le`). On any measure space, for `q ≥ 0` almost
  everywhere with `q`, `q^{p+1}` and `q^{r+1}` integrable, `∫(Aq^{p+1} − Bq^{r+1})` is at most this
  constant times `∫q`. So `E(f) ≥ ½D(f) − κM(f)` and
  `E(f) + (ω/2)M(f) ≥ ½D(f) + (ω/2 − κ)M(f)` for `f ∈ H¹ ∩ L^{α′+2}`.
- **The cubic–quintic case** (`cubic_quintic_eq`, `neg_mul_integral_le_cubic_quintic`). For real `β`
  and `γ ≠ 0`,
  `(γ/3)q³ − (β/2)q² + (3β²/(16γ))q = (γ/3)q(q − 3β/(4γ))²`. So `κ = 3β²/(32γ)` for `β > 0`, and the
  mass bound with this constant holds for every real `β` and `γ > 0`.
- **The threshold.** If `ω ≥ 2κ`, the only real solution `φ ∈ H¹ ∩ L^{α′+2} ∩ L^∞_loc` is `φ = 0`,
  for every `d ≥ 1`. If `d ≥ 3` and `ω > 0`, a nonzero real solution in this class exists exactly
  when `ω < 2κ`, and then there is one that is positive, radial and nonincreasing in `|x|`.

See Killip–Oh–Pocovnicu–Vişan for the cubic–quintic case `β = γ = 1` in dimension `d = 3`, with the
same normalization: Lemma 2.1, p. 13, gives `0 < ω < 3/16` for every nonzero solution in `H¹`, by
the Pohozaev identity and the sign of the polynomial; Theorem 2.2, p. 13, gives a positive
decreasing radial solution for each such `ω`; and the identity (4.4), p. 29, is the mass bound
`E(f) + (3/32)M(f) ≥ ½D(f)` with its completed square. Carles–Sparber, Proposition 3.1, p. 12, has
the same threshold for `d ≤ 3`. No source is claimed for general powers and coefficients, where the
argument is the same with Bernoulli's inequality in place of the completed square.

Route:
- *The bounds.* With `Q = (pA/(rB))^{1/(r−p)}` and `z = q/Q`,
  `Aq^p − Bq^r = AQ^p(z^p − (p/r)z^r)`, and Bernoulli's inequality for `(z^p)^{r/p}` gives
  `z^p − (p/r)z^r ≤ 1 − p/r`, with equality only for `z = 1`. Multiply by `q` and integrate. For the
  energy take `q = |f|²`, `p = α/2` and `r = α′/2`.
- *Nonexistence.* Let `G(s) = A|s|^{α+2} − B|s|^{α′+2} − (ω/2)s²`. For `ω ≥ 2κ`, `G ≤ 0`, and `G(s) = 0`
  only for `s = 0` and, when `ω = 2κ`, for `|s| = s₀ = (αA/(α′B))^{1/(α′−α)}`. By §2.1 `φ` is
  continuous, and by §2.2 `(d − 2)D(φ) = 2d∫G(φ)`. For `d ≥ 3` this gives `D(φ) = 0`. For `d = 2` it
  gives `G(φ) = 0`, so `|φ|` takes only the values `0` and `s₀`; it is continuous and in `L²`, so it
  is `0`. For `d = 1`, `½φ′² + G(φ)` is constant and integrable, so it is `0`. At a maximum point of
  `|φ|`, `G(φ) = 0`. If `φ ≠ 0`, then `|φ| = s₀` there. Since `G` has a maximum at `s₀`, the constant
  `±s₀` is a solution with the same data, and by uniqueness `φ` is constant, which contradicts
  `φ ∈ L²`.
- *Existence.* Apply the Berestycki–Lions theorem (§2.4) with
  `g(s) = β|s|^α s − γ|s|^{α′}s − ωs`. For `ω > 0` its first two conditions hold, and `G(ζ) > 0` for
  some `ζ > 0` exactly when `ω < 2κ`.

**Checks.**

- `α = 2`, `α′ = 4`, `β = γ = 1`: `A = 1/4`, `B = 1/6`, `κ = 3/32`, attained at `s² = 3/4`, and
  `2κ = 3/16`. This is the threshold of the last example of §2.4.
- `d = 1` with the same coefficients: for `0 < ω < 3/16` the function
  `φ² = 4ω/(1 + √(1 − 16ω/3) cosh(2√ω x))` defines a solution `φ > 0`. As `ω → 3/16` it tends to
  `3/4` at every point.
- The order of the powers matters. For `p = 2`, `r = 1` and `A = B = 1`, `q² − q` is unbounded.
- For `β < 0` the cubic–quintic bound still holds but is not sharp: at `β = −1`, `γ = 1` the energy
  density `q³/3 + q²/2` is nonnegative, and the bound is `−(3/16)q`.
- The hypothesis `φ ∈ L²` is needed: for `ω = 2κ` the constant `s₀` is a solution.

*Needs:* §2.1, §2.2 and §2.4; Mathlib's `one_add_mul_self_lt_rpow_one_add`,
`MeasureTheory.integral_mono_ae` and uniqueness theorem for ordinary differential equations.

### Examples

The acceptance examples of this layer are the function `x₁x₂ log|x|` of §2.1, the explicit profiles
and masses for `d = 1`, the function `U` at the energy-critical power, the functions `log(1/|x|)`
and `|x|^{−a}` of §2.4, and the cubic–quintic nonlinearity with its threshold `ω = 3/16`.

### Dependencies

Layer 1; NonlinearSchrodingerEquations §1.2, §2.2 and §3.1–§3.2; PDE §1.1–§1.4; Isoperimetry §5.2;
VariationalMethods §§1.1–1.2; Tau Ceti's chain rules, weak compactness, decay lemma, strong minimum
principle, Schwarz rearrangement and beta integral; Mathlib's ordinary differential equations.
Layers 3–5 and 7–10 consume §§2.1–2.2. §4.5 uses §2.3, and so do the Checks of §8.1, §9.1, §9.2
and §10.3.

## Layer 3: the sharp inequality and ground states

This layer uses no rearrangement.

### 3.1 The modulus

Let `f ∈ H¹`. Prove the following.
- `|f| ∈ H¹`, with gradient `Re(f̄∇f)/|f|` where `f ≠ 0` and `0` where `f = 0`. So
  `|∇|f|| ≤ |∇f|` and `D(|f|) ≤ D(f)`. Where `f ≠ 0`, `|∇f|² = |∇|f||² + |Im(f̄∇f)|²/|f|²`.
- If `D(|f|) = D(f)` and `|f|` has a continuous representative without zeros, then
  `f = e^{iθ}|f|` for some `θ ∈ ℝ`.

See Tao, Lemma B.2, p. 349, for the inequality.

Route: by the chain rule, the gradient of `(ε² + |f|²)^{1/2} − ε` is
`Re(f̄∇f)/(ε² + |f|²)^{1/2}`; let `ε → 0`. The identity is
`|f̄∇f|² = |Re(f̄∇f)|² + |Im(f̄∇f)|²`. In the second statement, equality gives `Im(f̄∇f) = 0`. Since
`|f|` is locally bounded below, `f/|f|` is locally in `H¹`, by the chain rule for a smooth function
with bounded derivative that equals `z/|z|` away from `0`. Its gradient is
`i f Im(f̄∇f)/|f|³ = 0`, and `E` is connected.

**Checks.**

- `f = e^{iσx}e^{−x²}` on `ℝ` with `σ ∈ ℝ`: here `Im(f̄f′) = σe^{−2x²}`, and both sides of the
  identity are `(4x² + σ²)e^{−2x²}`.
- The condition on zeros cannot be dropped. The function `f = xe^{−x²}` on `ℝ` is real, so
  `D(|f|) = D(f)`, but it is not a constant multiple of `|f|`.

*Needs:* SobolevMapsBetweenManifolds §2.1 (the chain rule for `C¹` maps with bounded derivative).

### 3.2 Optimizers

For nonzero `f ∈ H¹` put `W(f) = N(f)/(D(f)^{dα/4}M(f)^{k/4})`, and let `C_α` be the supremum of
`W`. By the Gagliardo–Nirenberg inequality `C_α` is finite, and `W(f) = W(cf(λ(· − y)))` for
`c ≠ 0`, `λ > 0` and `y ∈ E`. A nonzero `f` with `W(f) = C_α` is an **optimizer**. Prove:
- optimizers exist;
- if `M(f_n) = D(f_n) = 1` and `W(f_n) → C_α`, then there are `y_n ∈ E` such that a subsequence of
  `f_n(· + y_n)` converges in `H¹` to an optimizer.

See Frank, Theorem 3.5, p. 15, with its proof on pp. 15–17; and, for existence, Weinstein, *Comm.
Math. Phys.* 87 (1983), Theorem B, p. 569, and Tao, Theorem B.5, p. 351.

Route: scaling reduces existence to the second statement. Since `N(f_n) → C_α > 0`, §1.3 gives
translates that converge weakly in `H¹` and almost everywhere to some `f ≠ 0`. Put
`r_n = f_n(· + y_n) − f`, `a = M(f)` and `b = D(f)`, so that `M(r_n) → 1 − a` and
`D(r_n) → 1 − b`. By §1.2, `C_α = N(f) + lim N(r_n)`, so
`1 ≤ b^{dα/4}a^{k/4} + (1 − b)^{dα/4}(1 − a)^{k/4}`. The exponents add up to `1 + α/2`. By the
weighted inequality of the means, the right side is at most `m^{1+α/2} + (1 − m)^{1+α/2}` with
`m = (dαb + ka)/(dα + k)`. That is less than `1` unless `m ∈ {0, 1}`. Since `a, b ∈ (0, 1]`, this
forces `a = b = 1`, and the convergence is strong.

**Checks.**

- Invariance under dilations: for `f(λ·)`, `D`, `M` and `N` are multiplied by `λ^{2−d}`, `λ^{−d}`
  and `λ^{−d}`, and `(2 − d)dα/4 − dk/4 = −d`.
- Neither the normalization nor the translations can be dropped. If `f` is an optimizer with
  `M(f) = D(f) = 1` and `e` a unit vector, then `n^{d/2}f(n·)` is an optimizing sequence that is
  unbounded in `H¹`. The optimizing sequence `f(· − ne)` tends weakly to `0`.
- The strict inequality needs `α > 0`. For `α = 0` the exponents are `0` and `1`, and both sides
  equal `1` for every `a`.

*Needs:* §1.2 and §1.3; NonlinearSchrodingerEquations §3.2.

### 3.3 The best constant

Prove the following.
- **The Euler–Lagrange equation.** An optimizer `f` satisfies
  `−Δf + (kD/(dαM))f = (2(α + 2)D/(dαN))|f|^α f`, where `D`, `M` and `N` are those of `f`. So it
  solves `(S_ω)` exactly when `ω = kD(f)/(dαM(f))` and `K(f) = 0`. For every `ω > 0` there are
  unique `c, λ > 0` such that `cf(λ·)` solves `(S_ω)`.
- **Bound states.** Every bound state `φ` of frequency `ω` satisfies
  `W(φ) = (2(α + 2)/k)(k/(dα))^{dα/4}ω^{1−dα/4}M(φ)^{−α/2}` and `S_ω(φ) = (αω/k)M(φ)`. So among the
  bound states of frequency `ω`, the largest `W`, the least mass and the least action are the same
  condition.
- **The constant** (`gagliardoNirenbergConst`). If the optimizer `φ` solves `(S₁)`, then
  `C_α = (2(α + 2)/k)(k/(dα))^{dα/4}‖φ‖₂^{−α}`.

With §4.5 this is the sharp Gagliardo–Nirenberg inequality
(`potentialEnergy_le_gagliardoNirenbergConst_mul`). See Weinstein 1983, Theorem B and
Corollary 2.1, p. 569; Killip–Visan, Theorem 4.1, pp. 31–32; and Tao, Lemma B.1, p. 348, and
Corollary B.6, p. 353.

Route: the equation says that the derivative of `log W` vanishes at `f`. Since `D/M` is multiplied
by `λ²` and `N/D` by `c^αλ^{−2}` when `f` is replaced by `cf(λ·)`, the two conditions determine `λ`
and `c`. The formulas for bound states are those of §2.2.

**Checks.**

- `d = 1`, `α = 2`, where `k = 6`: for `Q = √2 sech x` the formula gives
  `C_α = (4/3)·√3·(1/4) = 1/√3`. Directly, `W(Q) = (16/3)/((4/3)^{1/2}·4^{3/2}) = 1/√3`. The
  Gaussian `e^{−x²/2}` gives `W = 1/√π ≈ 0.564`, which is less than `1/√3 ≈ 0.577`.
- At `α = 4/d`, `k = 8/d` and `C_α = ((α + 2)/2)‖Q‖₂^{−α}`. So every `f ∈ H¹` satisfies
  `E(f) ≥ ½D(f)(1 − (M(f)/M(Q))^{2/d})`, with `Q` from §4.5.

*Needs:* §1.5, §2.2 and §3.2.

### 3.4 Ground states

Let `ω > 0`. A **ground state** of frequency `ω` is a bound state of frequency `ω` whose action is
least among the bound states of frequency `ω` (`IsNLSGroundState`). Prove that ground states exist,
and that they all have the same mass, which we denote by `m_ω`. Prove that
`m_ω = ω^{2/α−d/2}m₁`, and that the following conditions on a nonzero `φ ∈ H¹` are equivalent:
- (a) `φ` is a ground state of frequency `ω`;
- (b) `φ` is a bound state of frequency `ω` with `W(φ) = C_α`;
- (c) `φ` minimizes `S_ω` on `{f ≠ 0 : I_ω(f) = 0}`;
- (d) (for `α > 4/d` only) `φ` minimizes `S_ω` on `{f ≠ 0 : K(f) = 0}`;
- (e) (for `α < 4/d` only) `φ` minimizes the energy on `{f ∈ H¹ : M(f) = m_ω}`.

See Cazenave: (8.1.17)–(8.1.18), p. 258; Theorems 8.1.4–8.1.6, p. 259, for existence;
Proposition 8.2.4, p. 270, for (d); and Corollary 8.3.8, p. 277, for (e).

Route: (a) and (b) are equivalent by §3.3, because some optimizer solves `(S_ω)`. For the others,
express the functional on its constraint set:
- if `I_ω = 0`, then `S_ω = (α/(2(α + 2)))N` and `N = D + ωM`;
- if `K = 0`, then `S_ω = ((dα − 4)/(2dα))D + (ω/2)M`;
- if `M(f) = m`, then `E(f) ≥ ½D(f) − (C_α/(α + 2))D(f)^{dα/4}m^{k/4}`.

With `N ≤ C_αD^{dα/4}M^{k/4}`, the weighted inequality of the means finds the minimum in (c) and
(d). It is attained exactly by the optimizers with `D = (dα/k)ωM` and `N = (2(α + 2)/k)ωM`, which
are the optimizers that solve `(S_ω)`. In (e), the right side has a unique minimum over `D > 0`,
because `dα/4 < 1`. The minimizers of the energy are the optimizers of mass `m` with this value of
`D`, and they satisfy `K = 0`. So each solves `(S_{ω′})` for some `ω′`, and then `m_{ω′} = m_ω`.
Since `2/α − d/2 > 0`, this gives `ω′ = ω`.

**Checks.**

- `d = 1`, `α = 2`, `ω = 1`: `S₁(Q) = D(Q)/d = 4/3`, and `(α/(2(α + 2)))N(Q) = (1/4)(16/3) = 4/3`.
- (d) and (e) fail at `α = 4/d`. There `K = 2E` and `S_ω = K/2 + (ω/2)M`. By §3.3 and §4.5, the
  minimizers in (d) and in (e) are both all the functions `e^{iθ}λ^{d/2}Q(λ(x − y))` with `λ > 0`.
  These are ground states of frequency `λ²`, not only of frequency `ω`.
- For `α > 4/d`, the energy has no minimum at any mass: for `f_λ = λ^{d/2}f(λ·)` with `f ≠ 0`,
  `E(f_λ) = (λ²/2)D(f) − (λ^{dα/2}/(α + 2))N(f) → −∞` as `λ → ∞`.

*Needs:* §2.2, §3.2 and §3.3.

### Examples

The acceptance examples of this layer are the constant `1/√3` with the soliton `√2 sech x` and the
Gaussian as a strict inequality, and the failure of (d) and (e) at the mass-critical power.

### Dependencies

Layers 1–2; NonlinearSchrodingerEquations §3.2; SobolevMapsBetweenManifolds §2.1. Layers 4–9
consume this one.

## Layer 4: symmetry and uniqueness

For `d ≥ 2` there are also radial bound states that change sign (Raphaël, *On the singularity
formation for the nonlinear Schrödinger equation*, Proposition 1.2 (ii), p. 272). So least action
cannot be dropped in §4.1, nor positivity in §4.4 and §4.5. §10.3 constructs such bound states, and
§10.4 studies their linearization; Layers 5–8 do not use them.

### 4.1 The phase of a ground state

Let `φ` be a ground state of frequency `ω`. Prove that `φ = e^{iθ}|φ|` for some `θ ∈ ℝ`, and that
`|φ|` is a positive ground state of frequency `ω`. (Cazenave, in the proof of Theorem 8.1.4,
p. 266, through Lemma 8.1.11, pp. 264–266.)

Route: by §3.1, `D(|φ|) ≤ D(φ)`, and `φ` and `|φ|` have the same `M` and `N`. Since `W(φ) = C_α`,
this forces `D(|φ|) = D(φ)`. So `|φ|` is an optimizer, and by §3.3 it solves `(S_ω)`. By §2.1 it is
positive and continuous. Now apply the second statement of §3.1. Cazenave instead writes `φ` through
two nonnegative eigenfunctions of `−Δ − |φ|^α`, which are proportional.

**Checks.**

- A phase that is not constant raises `D`. For `v ≠ 0` in `E`, put `f = e^{i⟨v, x⟩/2}|φ|`. Then `f`
  has the same `M` and `N` as `φ`, but `D(f) = D(φ) + ¼|v|²M(φ)`. So `W(f) < C_α`, and `f` is not a
  ground state.

*Needs:* §2.1, §3.1, §3.3 and §3.4.

### 4.2 Moving planes

Let `d ≥ 2`, and let `φ` be a nonnegative bound state of frequency `ω`. Prove that there are
`x₀ ∈ E` and `F ∈ C²([0, ∞))` with `F′ < 0` on `(0, ∞)` such that `φ(x) = F(|x − x₀|)`. See Frank,
Theorem 4.1, p. 17, with Example 4.2, p. 18; and Tao, Proposition B.8 and Corollary B.9,
pp. 354–355.

Route: by §2.1–§2.2, `ω > 0`, `φ` is smooth and positive, and `φ → 0` at infinity. For a unit vector
`ξ` and `t ∈ ℝ`, let `x^t = x + 2(t − ⟨x, ξ⟩)ξ` be the reflection in the hyperplane
`H_t = {⟨x, ξ⟩ = t}`. Put `Σ_t = {⟨x, ξ⟩ > t}` and `u_t(x) = φ(x^t) − φ(x)`. Then `Δu_t = c_t u_t`
with `c_t` continuous and bounded. Moreover, `u_t = 0` on `H_t`, and `u_t → 0` at infinity.
1. At a negative minimum `x` of `u_t` on `Σ_t`, `φ(x^t) < φ(x)` and `Δu_t(x) ≥ 0`. So
   `0 ≥ c_t(x) ≥ ω − (α + 1)φ(x)^α`, and `x` lies in the compact set `{(α + 1)φ^α ≥ ω}`. For
   large `t` this set does not meet `Σ_t`, so `u_t ≥ 0` on `Σ_t`.
2. Let `t₀` be the infimum of the `τ` such that `u_t ≥ 0` on `Σ_t` for every `t ≥ τ`. It is finite,
   because `u_t(x) → −φ(x)` as `t → −∞`. Suppose that `u_{t₀}` is not `0`. Then `u_{t₀} > 0` on
   `Σ_{t₀}` by the strong comparison principle with `0`, for any sign of `c_{t₀}`. Since
   `u_{t₀} ≥ 0`, also `Δu_{t₀} ≤ max(c_{t₀}, 0)u_{t₀}`, and Hopf's lemma gives `∂_ξ u_{t₀} > 0` on
   `H_{t₀}`. For some `t_n ↑ t₀`, the functions `u_{t_n}` have negative minima at points `x_n` of
   `Σ_{t_n}`, which by step 1 stay in a compact set. At a limit point `x̄` of the `x_n`,
   `u_{t₀}(x̄) ≤ 0` and `∇u_{t₀}(x̄) = 0`, which contradicts one of these two inequalities.
3. So `φ` is symmetric about `H_{t₀}`. For `t > t₀`, `φ` is not symmetric about `H_t`, since two
   parallel hyperplanes of symmetry would make `φ` periodic. So `u_t > 0` on `Σ_t`, and Hopf's
   lemma gives `−2∂_ξφ = ∂_ξ u_t > 0` on `H_t`.
4. By Frank, Lemma 4.5, p. 20, these hyperplanes, one for each `ξ`, have a common point `x₀`, and
   `φ` is radial about `x₀`. Step 3 gives `F′ < 0`.

**Checks.**

- The reflection must be in a hyperplane. The map `x ↦ x^t` fixes every point of `H_t`, so
  `u_t = 0` there. The point reflection `x ↦ 2tξ − x` fixes only `tξ`, and the corresponding
  difference need not vanish on `H_t`. Tao's `u_t(x) = Q(tξ − x) − Q(tξ + x)` (p. 354) uses the
  point reflection, and the argument there needs the hyperplane reflection instead.
- Decay is needed. For `d = 2`, the function of `x₁` alone that equals the profile of §2.3 is
  positive and bounded and satisfies the equation, but it is not radial. It is not in `H¹(ℝ²)`.

*Needs:* §2.1 and §2.2; Tau Ceti's strong comparison principle
`TauCeti.eqOn_of_laplacian_add_fderiv_sub_mul_le_of_le_of_eq` and Hopf lemma
`TauCeti.fderiv_neg_of_laplacian_add_fderiv_le_mul_of_gt_ball_of_ge_sphere`.

### 4.3 The radial initial value problem

Let `ν ≥ 1` and `α > 0` be real. For `y ∈ ℝ` consider `u″ + ((ν − 1)/r)u′ = u − |u|^α u` on
`(0, ∞)` with `u(0) = y` and `u′(0) = 0`. Prove:
- there is exactly one solution `u(·, y) ∈ C²([0, ∞))`;
- `u` and `u′` are continuously differentiable in `(r, y)`, and `v = ∂_y u` is the only solution of
  `v″ + ((ν − 1)/r)v′ = v − (α + 1)|u|^α v` in `C²([0, ∞))` with `v(0) = 1` and `v′(0) = 0`;
- `e = ½u′² − ½u² + |u|^{α+2}/(α + 2)` satisfies `e′ = −((ν − 1)/r)u′²`.

See Tao, (B.14)–(B.15), p. 355, and Exercise B.8, p. 360; Frank, (5.3), p. 24, and (5.19), p. 29.

Route: a solution satisfies `u(r) = y + ∫_0^r b(r, s)(u − |u|^α u)(s) ds`, where
`b(r, s) = s(1 − (s/r)^{ν−2})/(ν − 2)` for `ν ≠ 2` and `b(r, s) = s log(r/s)` for `ν = 2`. Since
`b ≥ 0` and `∫_0^r b(r, s) ds = r²/(2ν)`, this is a contraction on a short interval. By the implicit
function theorem in the space of continuous functions, the fixed point is continuously
differentiable in `y`. Away from `0` the equation is a system for `(r, u, u′)` with a `C¹` vector
field, to which Mathlib's and Tau Ceti's theorems apply. The energy `e` bounds `u` and `u′`, so the
solution is global.

**Checks.**

- The kernel: if the right side is replaced by `1`, the formula gives `u = y + r²/(2ν)`, and indeed
  `u″ + ((ν − 1)/r)u′ = 1/ν + (ν − 1)/ν = 1`. For `ν = 1`, `b(r, s) = r − s`.
- For `y ∈ {−1, 0, 1}` the solution is constant. For `y = 0`, `v″ + ((ν − 1)/r)v′ = v`.

*Needs:* Mathlib's contraction principle, implicit function theorem and Picard–Lindelöf theorem;
Tau Ceti's `ODE.exists_contDiffOn_localFlow`.

### 4.4 Uniqueness of the radial profile

Let `ν ≥ 1` and `α > 0` be real. Prove that there is at most one `y > 0` for which `u(·, y)` is
positive on `[0, ∞)` and tends to `0` at infinity. Prove that for this `y`, `∂_y u(r, y) → −∞` as
`r → ∞`.

See McLeod, *Trans. Amer. Math. Soc.* 339 (1993), Theorem 1, p. 496, with Lemma 3, p. 498, and
Lemmas 8–10, pp. 501–502, for real `ν > 1`; Kwong, *Arch. Rational Mech. Anal.* 105 (1989), the
main theorem, p. 265, for `ν ≥ 1` with `(ν − 2)α < 4`; Frank, Theorem 5.1, p. 23, for real
`ν > 1`, with Proposition 5.3, p. 25, Lemma 5.5 and Proposition 5.6, p. 27, Lemmas 5.7–5.9, p. 28,
and Lemma 5.10, p. 30, with their proofs on pp. 28–34; and Tao, pp. 355–359, in integer dimension,
with Lemma B.10 and Corollary B.11, pp. 356–357, for step 1.

Route (McLeod's argument, in the form of Frank and Tao): write `u = u(·, y)`, `v = ∂_y u` and
`L = ∂_r² + ((ν − 1)/r)∂_r + (α + 1)|u|^α − 1`. Then `Lv = 0`, and where `u > 0`
`Lu = αu^{α+1}` and `L(ru′) = 2(u − u^{α+1})`. So `p = u + cru′` satisfies
`Lp = 2cu + (α − 2c)u^{α+1}` for every constant `c`. Let `Y₊`, `Y₀` and `Y₋` be the sets of `y > 0`
for which `inf u` is positive, zero and negative. Let `R(y)` be the first zero of `u(·, y)` for
`y ∈ Y₋`, and `R(y) = ∞` for `y ∈ Y₀`. The energy `e = e(r, y)` is the one of §4.3.
1. Suppose that `e ≥ 0` as long as `u > 0`. At a critical point with `u > 0`, also at `r = 0`, this
   gives `u^α ≥ (α + 2)/2 > 1`, so `u″ < 0`. So `u` is strictly decreasing as long as it is
   positive.
   - This applies to `y ∈ Y₀ ∪ Y₋`, since `e` is nonincreasing and its limit at `R(y)` is not
     negative. So the `y` of the theorem are the elements of `Y₀`. For these `y` and large `r`,
     `u″ ≥ ½u`. So `u′² − ½u²` is nonincreasing and tends to `0`, and `u′ ≤ −u/√2`. Hence `u`, `u′`
     and `u″` decay exponentially.
   - If `y ∈ Y₊`, then `e(r, y) < 0` for some `r`. Otherwise `u` would decrease to some `L` with
     `L^α ≥ (α + 2)/2`, and `u′ → 0`. But then `u″ → L − L^{α+1} < 0`, a contradiction. Beyond this
     `r`, `u² ≥ −2e(r, y) > 0`. By continuity there are a neighbourhood of `y` and a constant
     `δ > 0` such that `u(·, y′) ≥ δ` for every `y′` in the neighbourhood.
   - So `Y₊` is open, and so is `Y₋`. Since `e(0, y) = −½y² + y^{α+2}/(α + 2)`, `Y₊` contains
     `(0, ((α + 2)/2)^{1/α})`. If `ν > 1` it also contains the right endpoint of this interval,
     because `e` is not constant there. Assume that `Y₀` is not empty, and let `y₀` be its least
     element. Then `(0, y₀) ⊆ Y₊`, because `(0, y₀)` is connected.
2. If `y ∈ Y₀ ∪ Y₋`, then `v` has a zero in `(0, R(y))`. Otherwise
   `(r^{ν−1}(uv′ − vu′))′ = −αr^{ν−1}u^{α+1}v < 0` there, and `v/u` is decreasing. If `R(y) < ∞`,
   then `v(R(y)) = 0`, so `uv′ − vu′` vanishes at `R(y)`, which is impossible. If `R(y) = ∞`, then
   `v` is bounded by a multiple of `u`. So `r^{ν−1}uv′` is eventually less than a negative constant,
   and `v → −∞`, which is also impossible.
3. For `1 ≤ y < y₀`, `u(·, y) − u(·, y₀)` has exactly one zero. This holds for `y = 1`. As `y`
   varies, all zeros are simple, and `r = 0` is not a zero. By step 1 there are none near infinity,
   locally uniformly in `y`. So `v(·, y₀)` has at most one zero, and by step 2 exactly one.
4. Suppose that `v` has exactly one zero `r₁` in `(0, R(y))`. Then `v(R(y)) < 0` if `R(y) < ∞`, and
   `v → −∞` if `R(y) = ∞`. To see this, choose `c > 0` with `p(r₁) = 0`. The function
   `w = r^{ν−1}(pv′ − vp′)` vanishes at `0` and `r₁`, and
   `w′ = −r^{ν−1}(2c + (α − 2c)u^α)uv`. Since `uv > 0` on `(0, r₁)`, `2c + (α − 2c)u^α` has a zero
   there. So `α < 2c`, and since `u` is decreasing, `2c + (α − 2c)u^α` is positive on
   `(r₁, R(y))`. There `v < 0`, so `w` is positive and increasing.
   - If `R = R(y) < ∞` and `v(R) = 0`, then `v′(R) ≥ 0` and `p(R) = cRu′(R) < 0`, so `w(R) ≤ 0`, a
     contradiction.
   - If `R(y) = ∞`, consider `r` so large that `(α + 1)u^α < ½`. There
     `(r^{ν−1}v′)′ = r^{ν−1}(1 − (α + 1)u^α)v < 0`. If `v′` is negative somewhere, it stays
     negative, so `v ≤ −η` for some `η > 0` from there on. Then `(r^{ν−1}v′)′ ≤ −½ηr^{ν−1}`, and
     `v → −∞`. Otherwise `v` and `r^{ν−1}v′` are bounded. Since `p` and `p′` decay exponentially,
     `w → 0`, a contradiction.
5. Choose `r₂` with `v(r₂, y₀) < 0`, `v′(r₂, y₀) < 0` and `(α + 1)u(r₂, y₀)^α < 1`. Let `y > y₀` be
   close to `y₀`. Then `u(r₂, y) < u(r₂, y₀)` and `u′(r₂, y) < u′(r₂, y₀)`. While `u(·, y) > 0`, the
   difference `u(·, y₀) − u(·, y)` is increasing beyond `r₂`. So `y ∈ Y₋`, and
   `0 < u(·, y) < u(·, y₀)` on `[r₂, R(y))`. There `(r^{ν−1}v′)′ < 0` as long as `v(·, y) < 0`.
   Since `v(r₂, y) < 0` and `v′(r₂, y) < 0`, `v(·, y)` stays negative. So it has exactly one zero
   before `R(y)`.

   Where this last property holds, `v(R) < 0` by step 4, so `R′ = −v(R)/u′(R) < 0`. Since the zeros
   of `v` are simple and `v(R) < 0`, the property holds on an open set. It also passes to limits in
   `Y₋`. There `v` has at most one zero, because simple zeros persist, and at least one by step 2.
   So it holds as `y` increases from `y₀` through `Y₋`. If `Y₋` did not contain `(y₀, ∞)`, the first
   `y > y₀` outside `Y₋` would lie in `Y₀`, since `Y₊` is open, and `R` would tend to `∞` there. But
   `R` is decreasing. Hence `Y₀ = {y₀}`.

At the point that corresponds to `r₂`, Tao asks only for `u(T) < 1` (p. 359). The argument needs
`(α + 1)u(T)^α < 1`.

**Checks.**

- `ν = 1`: the energy is constant, so `y₀ = ((α + 2)/2)^{1/α}`, the maximum of the profile of §2.3
  with `ω = 1`. For `ν > 1` this value lies in `Y₊` by step 1, so `y₀` is larger.
- `ν = 1`, `α = 2`: `u = √2 sech r`, and
  `v = (1 − (3/2)tanh² r) cosh r − (3/2)r sech r tanh r` solves `v″ = (1 − 6 sech² r)v` with
  `v(0) = 1` and `v′(0) = 0`. It tends to `−∞`.
- The constant solution `y = 1` is in `Y₊`, with `e = −α/(2(α + 2)) < 0`.

*Needs:* §4.3.

### 4.5 The ground state

Let `ω > 0`. Prove the following.
- **Existence and uniqueness** (`existsUnique_isPositiveRadialSolution`). There is exactly one
  positive radial `Q_ω ∈ C²(E)` with `−ΔQ_ω + ωQ_ω = Q_ω^{α+1}` that tends to `0` at infinity
  (`IsPositiveRadialSolution`).
- **Regularity and decay** (`IsPositiveRadialSolution.contDiff_and_decay`). `Q_ω` is smooth, its
  radial derivative is negative for `x ≠ 0`, and its derivatives of order at most `2` decay
  exponentially.
- **Ground states** (`isNLSGroundState_iff`). The ground states of frequency `ω` are the elements of
  the orbit `𝒪_ω` (`IsOnOrbit`).
- **Nonnegative bound states** (`exists_ae_eq_translate_of_nonneg`). They are the translates of
  `Q_ω`.
- **The orbit.** `𝒪_ω` is closed in `H¹`, and phases and translations map it onto itself. If
  `dist(f, 𝒪_ω) < ‖Q_ω‖_{H¹}`, then `dist(f, 𝒪_ω) = ‖f − e^{iθ}Q_ω(· − y)‖_{H¹}` for some `θ ∈ ℝ`
  and `y ∈ E`.
- **Scaling.** With `Q = Q₁`, `Q_ω = ω^{1/α}Q(√ω·)` and `M(Q_ω) = ω^{2/α−d/2}M(Q)`. The map
  `ω ↦ Q_ω` is continuously differentiable into `H¹`, and its derivative is
  `∂_ωQ_ω = ω^{−1}(Q_ω/α + ½x · ∇Q_ω)`, which lies in `H²`.
- **The sharp inequality** (`potentialEnergy_le_gagliardoNirenbergConst_mul`). The best constant is
  `C_α = (2(α + 2)/k)(k/(dα))^{dα/4}‖Q‖₂^{−α}`. The optimizers are the functions
  `f(x) = cQ(λ(x − y))` with `c ∈ ℂ ∖ {0}`, `λ > 0` and `y ∈ E`.

See Frank, Theorems 1.1 and 1.2, p. 2; Cazenave, Theorems 8.1.4–8.1.6, p. 259, and Remark 8.1.17,
p. 269; and Killip–Visan, Theorem 4.1, pp. 31–32.

Route:
- *Existence, uniqueness and ground states.* By §3.4 and §4.1 there is a positive ground state. By
  §4.2 for `d ≥ 2`, and by §2.3 for `d = 1`, a translate of it is radial, with negative radial
  derivative. A function that satisfies `IsPositiveRadialSolution` decays exponentially by Tau
  Ceti's decay lemma. Multiplying its equation by `χ_R` times the function, with the cut-offs of
  §2.2, shows that its gradient is in `L²`. So it is a bound state, and §2.1 applies to it. Its
  profile solves the problem of §4.3 after scaling to `ω = 1`, so it is unique by §4.4. Nonnegative
  bound states are radial about some point by §4.2 or §2.3, and then unique. This proves the
  statements on ground states by §3.4 and §4.1, and those on optimizers by §3.3.
- *The orbit.* As `|y| → ∞`, `‖f − e^{iθ}Q_ω(· − y)‖²_{H¹}` tends to `‖f‖²_{H¹} + ‖Q_ω‖²_{H¹}`,
  uniformly in `θ`. So if `dist(f, 𝒪_ω) < ‖Q_ω‖_{H¹}`, the infimum is one over a compact set of
  `(θ, y)`. For `dist(f, 𝒪_ω) = 0` this shows that `𝒪_ω` is closed.
- *Scaling.* The functions `Q`, `∇Q`, `ΔQ = Q − Q^{α+1}` and `∇ΔQ = (1 − (α + 1)Q^α)∇Q` decay
  exponentially. So `Q`, `ΔQ`, `x · ∇Q` and `Δ(x · ∇Q) = x · ∇ΔQ + 2ΔQ` are in `L²`, and hence `Q`
  and `x · ∇Q` are in `H²`. At each point, the formula for `∂_ωQ_ω` is the chain rule. As a function
  of `ω` with values in `H¹`, its right side is continuous, because dilations are strongly
  continuous. So `Q_ω` is an integral of this function in `H¹`, and it is continuously
  differentiable.

**Checks.**

- The scaling: `−ΔQ_ω + ωQ_ω = ω^{1/α+1}(−ΔQ + Q)(√ω·) = ω^{1/α+1}Q(√ω·)^{α+1} = Q_ω^{α+1}`. At
  `α = 4/d` all `Q_ω` have the same mass.
- For `d = 1` this is §2.3: `Q_ω(0) = ω^{1/α}((α + 2)/2)^{1/α}`.
- For `c > 0`, `dist(cQ_ω, 𝒪_ω) = |c − 1|‖Q_ω‖_{H¹}`, by the Cauchy–Schwarz inequality, and the
  distance is attained only at `Q_ω`.

*Needs:* §§2.1–2.3, §3.3, §3.4 and §§4.1–4.4; Tau Ceti's decay lemma
`TauCeti.le_mul_exp_of_sq_mul_le_laplacian`, and `ContDiffAt.laplacian_comp_norm` for the radial
Laplacian.

### Examples

The acceptance examples of this layer are the explicit solution `v` for `ν = 1` and `α = 2`, the
value `y₀ = ((α + 2)/2)^{1/α}` for `ν = 1`, and the failure of the point reflection in §4.2.

### Dependencies

Layers 2–3; Mathlib's ordinary differential equations; Tau Ceti's comparison principle, Hopf lemma,
decay lemma and local flows. Layers 5–10 consume §4.5, §5.4 also uses §§4.3–4.4, and §10.4 uses
§4.3.

## Layer 5: the linearization

### 5.1 The linearized operators

For `ω > 0` let `L₊ = −Δ + ω − (α + 1)Q_ω^α` and `L₋ = −Δ + ω − Q_ω^α`. Prove the following.
- Both are self-adjoint on `L²` with domain `H²`, their form domain is `H¹`, and their essential
  spectrum is `[ω, ∞)`. They map real functions to real functions. For `f ∈ H¹`, `⟨L₊f, f⟩` denotes
  the form `D(f) + ωM(f) − (α + 1)∫Q_ω^α|f|²`, and `⟨L₋f, f⟩` the form
  `D(f) + ωM(f) − ∫Q_ω^α|f|²`.
- `S_ω″(Q_ω)(w, w) = ⟨L₊ Re w, Re w⟩ + ⟨L₋ Im w, Im w⟩` for `w ∈ H¹`.
- `L₋Q_ω = 0` and `L₊∂_jQ_ω = 0`, where `∂_j` is the derivative along the `j`-th vector of an
  orthonormal basis.
- `L₋(x_jQ_ω) = −2∂_jQ_ω`, `L₊Q_ω = −αQ_ω^{α+1}` and `L₊∂_ωQ_ω = −Q_ω`.

See Weinstein, *SIAM J. Math. Anal.* 16 (1985), (2.3), p. 476, and Proposition B.1, p. 484; and
Chang–Gustafson–Nakanishi–Tsai, *SIAM J. Math. Anal.* 39 (2007), (2.1)–(2.2), p. 10 of the arXiv
version.

Route: the potentials are bounded and tend to `0` at infinity, so the first statement is
SchrodingerOperatorsAndSpectralTypes §4.4, shifted by `ω`. A bounded potential does not change the
form domain of `−Δ`, which is `H¹`. The second statement follows from §1.5. For the others,
differentiate `(S_ω)` in `x_j` and in `ω`.

**Checks.**

- `S_ω″(Q_ω)(Q_ω, Q_ω) = −αN(Q_ω)` by the fourth item. Directly, `D + ωM = N` gives
  `S_ω(sQ_ω) = (s²/2)N − s^{α+2}N/(α + 2)`, whose second derivative at `s = 1` is
  `N − (α + 1)N = −αN`.
- `d = 1`, `α = 2`, `ω = 1`: `L₋ = −∂² + 1 − 2sech² x` and `L₊ = −∂² + 1 − 6sech² x`. So
  `L₋ sech x = 0` and `L₊(sech x tanh x) = 0`.

*Needs:* §1.5, §2.1 and §4.5; SchrodingerOperatorsAndSpectralTypes §4.4.

### 5.2 The ground-state substitution

Let `Ω ⊆ E` be open, let `w ∈ C²(Ω)` be positive, and let `q : Ω → ℝ` be continuous with
`−Δw + qw = 0`. Prove:
- `∫(|∇f|² + q|f|²) = ∫w²|∇(f/w)|²` for `f ∈ C_c¹(Ω)`;
- the same identity for every `f ∈ H¹` when `Ω = E` and `q` is bounded.

Deduce that `L₋ ≥ 0` and that its kernel is spanned by `Q_ω`. Deduce also that there is `c > 0` with
`⟨L₋f, f⟩ ≥ c‖f‖²_{H¹}` for every `f ∈ H¹` with `∫fQ_ω = 0`. (Weinstein 1985, Proposition 2.8 (a),
p. 478, for the kernel. Cazenave, Lemma 8.1.11, pp. 264–266, gives the sign and the kernel by
another route.)

Route: for `f = wh`, `|∇f|² = w²|∇h|² + div(|h|²w∇w) − |h|²wΔw`, and the last term is `−q|f|²`.
For `f ∈ H¹` take test functions `f_n → f`. The identity for `f_n − f_m` shows that the
`w∇(f_n/w)` converge in `L²`, and their limit is `w∇(f/w)`. For `L₋` take `w = Q_ω`. The spectrum
below the essential spectrum consists of isolated eigenvalues of finite multiplicity
(SchrodingerOperatorsAndSpectralTypes §1.6), and `0` is the lowest. So `⟨L₋f, f⟩ ≥ c′‖f‖₂²` for some
`c′ > 0` on the orthogonal complement of `Q_ω`. Combine this with
`⟨L₋f, f⟩ ≥ ‖∇f‖₂² − C‖f‖₂²`.

**Checks.**

- `d ≥ 3`, `Ω = E ∖ {0}`, `w = |x|^{−(d−2)/2}`: `q = −((d − 2)²/4)|x|^{−2}`, so the identity implies
  Hardy's inequality `((d − 2)²/4)∫|x|^{−2}|f|² ≤ ∫|∇f|²` for `f ∈ C_c¹(E ∖ {0})`.
- `d = 1`, `w = sech x`: `w″ = (1 − 2sech² x)w`, so `q = 1 − 2sech² x`, as in §5.1.

*Needs:* §4.5 and §5.1; SchrodingerOperatorsAndSpectralTypes §1.6; PDE §1.2 (the density of test
functions).

### 5.3 The negative eigenvalue of `L₊`

Prove that `L₊` has exactly one negative eigenvalue `−λ₀`, and that this eigenvalue is simple. Prove
that it has a positive radial eigenfunction, and that `⟨L₊f, f⟩ ≥ 0` for every real `f ∈ H¹` with
`∫fQ_ω^{α+1} = 0`. (Chang–Gustafson–Nakanishi–Tsai, Lemma 2.2, (2.7), p. 12, for the sign of `L₊`.)

Route: by §5.1, `⟨L₊Q_ω, Q_ω⟩ = −αN(Q_ω) < 0`. The essential spectrum starts at `ω > 0`, so there is
a negative eigenvalue, and the spectrum below `0` consists of finitely many eigenvalues of finite
multiplicity (SchrodingerOperatorsAndSpectralTypes §1.6). By §3.4 (c), `Q_ω` minimizes `S_ω` on
`I_ω = 0`, and `I_ω′(Q_ω)f = −α∫fQ_ω^{α+1}` for real `f`. Since `S_ω′(Q_ω) = 0`, the second
variation `⟨L₊f, f⟩` is nonnegative for real `f` in the kernel of `I_ω′(Q_ω)`. So `L₊` cannot be
negative on a real space of dimension `2`. If `f` is a real eigenfunction for `−λ₀`, so is `|f|`,
because by §3.1 it gives the form the same value. Since `Q_ω^α` is smooth, `|f|` is smooth (PDE
§5.1), and `Δ|f| ≤ (ω + λ₀)|f|`. So `|f| > 0` by the strong minimum principle. The rotations of
`|f|` are positive eigenfunctions of the same norm, so they equal `|f|`.

**Checks.**

- `d = 1`, `ω = 1`: `Q^{α/2+1}` is an eigenfunction of `L₊` with eigenvalue `−α(α + 4)/4`. Put
  `s = sech(αx/2)`, so that `Q^{α/2+1}` is a multiple of `s^{1+2/α}`. Then
  `(s^{1+2/α})″ = ((α + 2)²/4)s^{1+2/α} − ((α + 1)(α + 2)/2)s^{3+2/α}`, and
  `1 − (α + 2)²/4 = −α(α + 4)/4`. For `α = 2` this is `−3`, with eigenfunction `sech² x`.
- The derivative of the constraint: `I_ω′(Q_ω)f = 2∫(−ΔQ_ω + ωQ_ω)f − (α + 2)∫Q_ω^{α+1}f`, and
  `2 − (α + 2) = −α`.

*Needs:* §1.5, §3.1, §3.4, §4.5 and §5.1; SchrodingerOperatorsAndSpectralTypes §1.6; PDE §5.1; Tau
Ceti's strong minimum principle.

### 5.4 The kernel of `L₊`

Prove (`exists_ae_eq_fderiv_of_linearized`) that the kernel of `L₊` is spanned over `ℂ` by the
partial derivatives of `Q_ω`, for every `d ≥ 1` and `0 < α < 4/(d − 2)`. See
Chang–Gustafson–Nakanishi–Tsai, Lemma 2.1, pp. 11–12; Frank, §5.6, pp. 34–35, for `d ≥ 2`; and
Weinstein 1985, Proposition 2.8 (b), p. 478, whose proof covers `d = 1`, and `d = 3` with `α ≤ 2`.

Route: by scaling take `ω = 1`, and let `f` be real. It is smooth, because `Q^α` is (PDE §5.1).
- *`d = 1`.* The Wronskian of `f` and `Q′` is constant. Since `f, f′ ∈ L²`, it tends to `0` along
  some sequence, so it is `0`, and `f` is a multiple of `Q′`.
- *`d ≥ 2`.* For a spherical harmonic `Y` of degree `j`, put
  `f_Y(r) = ∫_{S^{d−1}} f(rσ)Y(σ) dσ`. By RiemannianGeometry R8.1–R8.2, `A_j f_Y = 0` with
  `A_j = −∂_r² − ((d − 1)/r)∂_r + j(j + d − 2)/r² + 1 − (α + 1)Q^α`, and `f` is determined by the
  `f_Y`. Here `f_Y` is bounded near `0` together with its derivative, `f_Y(0) = 0` for `j ≥ 1`, and
  `f_Y, f_Y′ ∈ L²(r^{d−1} dr)`.
  - *Degree `0`.* `f_Y′(0) = 0`, so by §4.3 `f_Y` is a multiple of the function `∂_y u` of §4.4 for
    `ν = d`. That function tends to `−∞`, so `f_Y = 0`.
  - *Degree `1`.* `A₁Q′ = 0`, and `Q′ < 0` on `(0, ∞)` by §4.5. So `r^{d−1}(f_Y′Q′ − f_YQ″)` is
    constant. It tends to `0` as `r → 0`, so `f_Y` is a multiple of `Q′`.
  - *Degree `j ≥ 2`.* `A_j = A₁ + c_j/r²` with `c_j = j(j + d − 2) − (d − 1) > 0`. Apply §5.2 on
    `E ∖ {0}` with `w = −Q′(|x|)`, which solves the equation with the potential
    `(d − 1)/|x|² + 1 − (α + 1)Q^α`. Cut off near `0` and at infinity to get
    `0 ≥ c_j∫_0^∞ f_Y² r^{d−3} dr`. So `f_Y = 0`.

  The functions of degree `1` are the `Q′(r)x_j/r = ∂_jQ`.

Chang–Gustafson–Nakanishi–Tsai treat degree `0` by Sturm oscillation theory instead.

**Checks.**

- The cut-off near `0` in degree `j ≥ 2` costs nothing in the limit. There `|f_Y| ≤ Cr`, so the
  gradient of a cut-off at scale `ε` contributes at most `C∫_ε^{2ε} ε^{−2}r²r^{d−1} dr ≲ ε^d`.
- `c₂ = d + 1`, and `c_j = 0` for `j = 1`.
- `d = 1`, `α = 2`: the solutions of `L₊f = 0` are spanned by `sech x tanh x` and the function `v`
  of §4.4, which is unbounded.

*Needs:* §4.3, §4.4, §4.5, §5.1 and §5.2; PDE §5.1; RiemannianGeometry R8.1–R8.2; Tau Ceti's
`TauCeti.integral_eq_integral_toSphere_integral_Ioi` (polar coordinates) and
`ContDiffAt.laplacian_comp_norm`.

### 5.5 Coercivity under constraints

**An algebraic lemma.** Let `B` be a symmetric bilinear form on a real vector space `X`, with
radical `Z = {z : B(z, ·) = 0}`. Suppose that some `e ∈ X` has `B(e, e) < 0`, and that
`B(p, p) ≥ 0` for every `p` with `B(e, p) = 0`. Let `h ∈ X ∖ Z` and `ℓ = B(h, ·)`. Prove:
- if `B(h, h) < 0`, then `B(f, f) ≥ 0` on `ker ℓ`, with equality only for `f ∈ Z`;
- if `B(h, h) = 0`, then `B(f, f) ≥ 0` on `ker ℓ`, with equality only for `f ∈ Z + ℝh`;
- if `B(h, h) > 0`, then `B(f, f) < 0` for some `f ∈ ker ℓ`.

**Application.** Let `B` be the form of `L₊` on real `H¹` and `h = −∂_ωQ_ω`, so that `ℓ(f) = ∫fQ_ω`
and `B(h, h) = −½(d/dω)M(Q_ω)`. Prove the following.
- If `α < 4/d`, there is `c > 0` with `⟨L₊f, f⟩ ≥ c‖f‖²_{H¹}` for every real `f ∈ H¹` with
  `∫fQ_ω = 0` and `∫f∂_jQ_ω = 0` for every `j`.
- If `α = 4/d`, `⟨L₊f, f⟩ ≥ 0` for every real `f ∈ H¹` with `∫fQ_ω = 0`. Equality holds exactly when
  `f` is a combination of the `∂_jQ_ω` and `∂_ωQ_ω`.
- If `α > 4/d`, some real radial `f ∈ H²` satisfies `∫fQ_ω = 0` and `⟨L₊f, f⟩ < 0`.
- **Other conditions.** In the first statement, the conditions `∫f∂_jQ_ω = 0` can be replaced by
  `ℓ_j(f) = 0` for any bounded linear functionals `ℓ₁, …, ℓ_d` on real `H¹` that are linearly
  independent on the span of the `∂_jQ_ω`. In §5.2, for real `f`, the condition `∫fQ_ω = 0` can be
  replaced by `ℓ(f) = 0` for any bounded linear functional `ℓ` with `ℓ(Q_ω) ≠ 0`.

See Weinstein 1985, Proposition 2.7, p. 477, Propositions 2.8–2.10, p. 478, and Lemma E.1,
pp. 488–489; and Chang–Gustafson–Nakanishi–Tsai, Lemma 2.2, (2.6)–(2.10), p. 12. They state the
positivity with the `L²` norm or without a constant, and partly under other conditions, such as
`∫fx_jQ_ω = 0` instead of `∫f∂_jQ_ω = 0`. The statement on other conditions covers these.

Route: in the lemma, suppose that `B(e, p) = 0` and `B(p, p) = 0`. The Cauchy–Schwarz inequality for
the form `B ≥ 0` on `{q : B(e, q) = 0}` gives `B(p, q) = 0` for these `q`. Together with `e` they
span `X`, so `p ∈ Z`. Now let `f ∈ ker ℓ` with `B(f, f) ≤ 0`. If `f` is not a multiple of `h`, some
nonzero `p = sh + tf` has `B(e, p) = 0`. Then `0 ≤ B(p, p) = s²B(h, h) + t²B(f, f) ≤ 0` in the
first two cases. So `p ∈ Z`, and the two terms vanish, which gives the claims. If
`B(h, h) > 0`, take `f = e − (B(h, e)/B(h, h))h`. Then `ℓ(f) = 0` and
`B(f, f) = B(e, e) − B(h, e)²/B(h, h) < 0`. In the application, `e` is the radial eigenfunction of
§5.3 and `Z` is the real span of the `∂_jQ_ω`. The sign of `B(h, h)` is that of `dα − 4`, by §4.5.
For coercivity, suppose that `f_n` satisfy the conditions, `‖f_n‖_{H¹} = 1`, and
`limsup ⟨L₊f_n, f_n⟩ ≤ 0`. After passing to a subsequence, `f_n` tends weakly to some `f`. Since
`Q_ω^α → 0` at infinity, `∫Q_ω^αf_n²` converges to `∫Q_ω^αf²`. So `f = 0` is impossible, and `f ≠ 0`
contradicts the positivity. For the last statement, subtract from `f` a combination of kernel
elements.

**Checks.**

- Why the lemma needs `B(h, h)`: on `ℝ²` let `B((a, b), (a, b)) = −a² + b²` and `e = (1, 0)`. For
  `h = (1, 0)`, `(1, 1)` and `(0, 1)`, `B(h, h)` is `−1`, `0` and `1`, and `ker ℓ` is spanned by
  `(0, 1)`, `(1, 1)` and `(1, 0)`. On `ker ℓ` the form is positive, zero and negative.
- `B(h, h) = ⟨Q_ω, −∂_ωQ_ω⟩ = −½(2/α − d/2)ω^{2/α−d/2−1}M(Q)`, which is negative exactly when
  `α < 4/d`.
- At `α = 4/d` the form vanishes at `∂_ωQ_ω`, which is not in the kernel of `L₊`:
  `⟨L₊∂_ωQ_ω, ∂_ωQ_ω⟩ = −⟨Q_ω, ∂_ωQ_ω⟩ = 0`.

*Needs:* §4.5, §5.1, §5.2, §5.3 and §5.4; the local and weak compactness theorems of §1.1;
VariationalMethods §1.2 (weak lower semicontinuity).

### 5.6 The generalized kernel

Take `ω = 1`. The linearization of `(NLS)` at `e^{it}Q`, for perturbations `e^{it}(a + ib)` with `a`
and `b` real, is `∂ₜ(a, b) = 𝓛(a, b)` with `𝓛(a, b) = (L₋b, −L₊a)`. Let
`Q̇ = ∂_ωQ_ω|_{ω=1} = Q/α + ½x · ∇Q`. Prove the following.
- For `α ≠ 4/d`, the generalized kernel `⋃_n ker 𝓛ⁿ` has dimension `2d + 2`. A basis consists of
  `(0, Q)` and `(Q̇, 0)`, with `(∂_jQ, 0)` and `(0, x_jQ)` for every `j`.
- For `α = 4/d`, put `ΛQ = (d/2)Q + x · ∇Q = 2Q̇`. Then `L₊ΛQ = −2Q` and
  `L₋(|x|²Q) = −4ΛQ`, and there is a unique radial `ρ ∈ H²` with `L₊ρ = |x|²Q`. It satisfies
  `∫ρQ = ½‖|x|Q‖₂²`. The generalized kernel has dimension `2d + 4`, with `(0, |x|²Q)` and `(ρ, 0)`
  as two more basis elements.

See Weinstein 1985, Theorem B.2, p. 485, and Theorem B.3, p. 486, with their proof on
pp. 484–486, whose `ρ` is the negative of this one; and Chang–Gustafson–Nakanishi–Tsai,
(2.1)–(2.5), pp. 10–11.

Route: solve `L₋b = a′` and `−L₊a = b′` step by step. Since `0` is not in their essential spectra,
`L₊` and `L₋` have closed ranges (OperatorTheory/UnboundedOperators §3.2), which are the orthogonal
complements of their kernels. So `L₋b = a′` can be solved exactly when `∫a′Q = 0`, and `L₊a = b′`
exactly when `∫b′∂_jQ = 0` for every `j`. The identities of §5.1 give the listed elements, and the
pairings below decide where the process stops. Since no nonzero radial function is in the kernel of
`L₊`, `ρ` exists and is unique.

**Checks.**

- The pairings that stop the process are nonzero: `∫(∂_jQ)x_iQ = −½δ_{ij}M(Q)`, and
  `∫Q̇Q = ½(2/α − d/2)M(Q)` for `α ≠ 4/d`. At `α = 4/d`, `∫(ΛQ)Q = 0`, and the process goes on to
  `|x|²Q` and `ρ`. It stops there, because `∫ρQ ≠ 0`.
- `∫(ΛQ)|x|²Q = −‖|x|Q‖₂²`, since `∫|x|²(x · ∇Q)Q = −((d + 2)/2)‖|x|Q‖₂²`. So
  `∫ρQ = −½∫ρL₊ΛQ = −½∫|x|²QΛQ = ½‖|x|Q‖₂²`.

*Needs:* §4.5 and §§5.1–5.4; OperatorTheory/UnboundedOperators §3.2.

### Examples

The acceptance examples of this layer are the operators `−∂² + 1 − 2sech² x` and
`−∂² + 1 − 6sech² x` with their kernels, the eigenvalue `−α(α + 4)/4` for `d = 1`, Hardy's
inequality from §5.2, and the `2 × 2` form in §5.5.

### Dependencies

Layers 1–4; SchrodingerOperatorsAndSpectralTypes §1.6 and §4.4; OperatorTheory/UnboundedOperators
§3.2; PDE §1.2 and §5.1; RiemannianGeometry R8.1–R8.2; VariationalMethods §§1.1–1.2; Tau Ceti's
polar coordinates, strong minimum principle and weak compactness. Layer 6 consumes §§5.2–5.5, §7.4
the algebraic lemma of §5.5, Layer 9 §§5.1–5.5, and §10.4 §5.1, §§5.5–5.6 and, for a Check,
§§5.2–5.3.

## Layer 6: orbital stability

### 6.1 The theorem of Cazenave and Lions

Let `0 < α < 4/d`. Prove the following.
- **Minimizing sequences.** For `m > 0` let `e(m)` be the infimum of `E(f)` over the `f ∈ H¹` with
  `M(f) = m`. Then `−∞ < e(m) < 0`. If `M(f_n) → m` and `E(f_n) → e(m)`, there are `y_n ∈ E` such
  that a subsequence of `f_n(· + y_n)` converges in `H¹` to a minimizer of the energy at mass `m`.
- **Stability** (`exists_h1DistSq_orbit_lt_of_mul_lt_four`). For every `ω > 0` and `ε > 0` there is
  `δ > 0` with the following property. If `u(0) ∈ H¹` and `dist(u(0), 𝒪_ω) < δ`, then the solution
  `u` is global, and `dist(u(t), 𝒪_ω) < ε` for every `t ≥ 0`.

See Cazenave, Proposition 8.3.6, p. 275, and Theorem 8.3.1, p. 274, with its proof on p. 279;
Cazenave–Lions, *Comm. Math. Phys.* 85 (1982), Theorem II.2, p. 556, for the set of all minimizers;
and Raphaël, Theorem 1.4, p. 273.

Route: by §3.2, `E(f) ≥ ½D(f) − (C_α/(α + 2))D(f)^{dα/4}M(f)^{k/4}`. At mass `m`, the right side as
a function of `D > 0` has a unique minimum point `D*`, and its minimum is `e(m) < 0` by §3.4. So
along the sequence `D(f_n) → D*` and `W(f_n) → C_α`. After the scaling that makes `M = D = 1`, §3.2
applies. (Cazenave uses §1.4 here.) For stability, the solutions are those of
NonlinearSchrodingerEquations §5.1, by the uniqueness in `L²` of its §4.1, and they are global by
its §8.1. If stability fails for some `ε`, there are solutions `u_n` and times `t_n` such that
`dist(u_n(0), 𝒪_ω) → 0` and `dist(u_n(t_n), 𝒪_ω) ≥ ε`. Mass and energy are conserved, so
`M(u_n(t_n)) → m_ω` and `E(u_n(t_n)) → e(m_ω)`. So translates of the `u_n(t_n)` converge along a
subsequence to a minimizer, which lies in `𝒪_ω` by §3.4 (e) and §4.5. This is a contradiction.

**Checks.**

- The phase cannot be prescribed. For `ω′ ≠ ω` close to `ω`, the solution `e^{iω′t}Q_{ω′}` starts
  close to `Q_ω`. At `t = π/|ω′ − ω|` it equals `−e^{iωt}Q_{ω′}`. Since the profiles are positive,
  its `L²` distance to every translate of `e^{iωt}Q_ω` is at least `‖Q_ω‖₂`. (Cazenave,
  Remark 8.3.4, p. 274.)
- The translations cannot be dropped. For a small `v ≠ 0`, the solution
  `e^{i(⟨v, x⟩/2 − |v|²t/4 + ωt)}Q_ω(x − vt)` starts close to `Q_ω`. As `t → ∞`, its distance in
  `H¹` to `{e^{iθ}Q_ω}` tends to `(2‖Q_ω‖²_{H¹} + |v|²M(Q_ω)/4)^{1/2}`. This is the example of
  Cazenave, Remark 8.3.3, p. 274, which prints `2‖φ‖_{H¹}` for the supremum of the distance.

*Needs:* §§3.2–3.4 and §4.5; NonlinearSchrodingerEquations §3.4, §4.1, §5.1 and §8.1.

### 6.2 The abstract stability theorem

**The setting** (Ohta, *Instability of bound states for abstract nonlinear Schrödinger equations*,
arXiv:1010.1511, §2, pp. 3–4).
- `X` and `H` are real Hilbert spaces, `X` is continuously and densely embedded in `H`, and
  `I : H → X*` is given by `⟨Iu, v⟩ = (u, v)_H`.
- `J` is a bounded bijective operator on `X` that is skew for both inner products. It is extended to
  `X*` by `⟨Jf, u⟩ = −⟨f, Ju⟩`. The group `T(s) = e^{sJ}` is `2π`-periodic.
- `𝓔 : X → ℝ` is twice continuously differentiable, with `𝓔(T(s)u) = 𝓔(u)`. Put
  `𝓠(u) = ½‖u‖_H²` and `𝓢_ω = 𝓔 − ω𝓠`.
- The equation is `u′ = J𝓔′(u)`. For every `R > 0` there is `t₀ > 0` such that every `u₀ ∈ X` with
  `‖u₀‖_X ≤ R` is the initial value of a unique solution in `C([0, t₀); X) ∩ C¹([0, t₀); X*)`. This
  solution conserves `𝓔` and `𝓠`.

If `φ ∈ X` and `𝓢_ω′(φ) = 0`, then `T(ωt)φ` is a solution, a **bound state** of the abstract
equation. It is **stable** when for every `ε > 0` there is `δ > 0` such that every solution with
`‖u(0) − φ‖_X < δ` exists for all `t ≥ 0` and stays within distance `ε` of `{T(s)φ : s ∈ ℝ}` in
`X`. Otherwise it is **unstable**. The `T(s)` are isometries of `X` (Ohta, §2, p. 3) and, by
Ohta's (2.4), p. 4, map solutions to solutions, so by the statement on symmetries of §6.4 this is
the stability of §6.4 of the orbit `{T(s)φ : s ∈ ℝ}`, with `𝕋 = [0, ∞)`, `X₀ = X` and
`dist₀ = dist` the distance of `X`.

**The assumptions** (Ohta, p. 6), for every `ω` in an open interval around a given `ω₀`:
- (B1) `φ_ω ∈ X` depends on `ω` in a continuously differentiable way, with derivative `φ_ω′`.
  Moreover, `φ_ω ≠ 0` and `𝓢_ω′(φ_ω) = 0`, and the functional `(φ_ω, ·)_X` equals `(z, ·)_H` for
  some `z ∈ X`. Finally, `(Jφ_ω, φ_ω′)_H = (Jφ_ω, φ_ω′)_X = 0`.
- (B2a) There are `λ_ω < 0` and `χ_ω ∈ X` with `‖χ_ω‖_H = 1` and
  `𝓢_ω″(φ_ω)χ_ω = λ_ω Iχ_ω`. If `p ∈ X` is nonzero and orthogonal in `H` to `χ_ω` and `Jφ_ω`, then
  `⟨𝓢_ω″(φ_ω)p, p⟩ > 0`.
- (B3) The form `⟨𝓢_ω″(φ_ω)p, p⟩` is weakly lower semicontinuous on `X`. There are
  `C₁, C₂ > 0` with `C₁‖p‖_X² ≤ ⟨𝓢_ω″(φ_ω)p, p⟩ + C₂‖p‖_H²`. If `‖p_n‖_X = 1` and `p_n → 0` weakly
  in `X`, then `liminf ⟨𝓢_ω″(φ_ω)p_n, p_n⟩ > 0`.

Put `𝔞(ω) = 𝓢_ω(φ_ω)`. Prove that `𝔞′(ω) = −𝓠(φ_ω)` and `𝔞″(ω) = −(φ_ω, φ_ω′)_H`. Prove that if
(B1), (B2a) and (B3) hold and `𝔞″(ω₀) > 0`, then `T(ω₀t)φ_{ω₀}` is stable. See Ohta, (7.2), p. 14,
and Remark 3, p. 7; and Grillakis–Shatah–Strauss, *J. Funct. Anal.* 74 (1987), Theorems 3.3–3.5,
pp. 170–172.

Route: write `φ = φ_{ω₀}`, `φ′ = φ_{ω₀}′`, `χ = χ_{ω₀}` and `𝓢 = 𝓢_{ω₀}`.
1. Differentiating `𝓢_ω′(φ_ω) = 0` in `ω` gives `𝓢″(φ)φ′ = Iφ`. So
   `⟨𝓢″(φ)φ′, φ′⟩ = (φ, φ′)_H = −𝔞″(ω₀) < 0`. The invariance of `𝓔` gives `𝓢″(φ)Jφ = 0`, so
   `(χ, Jφ)_H = 0`. Apply the lemma of §5.5 on `{p ∈ X : (Jφ, p)_H = 0}` with `e = χ` and
   `h = φ′`. By (B2a) the radical is `0` there, so `⟨𝓢″(φ)p, p⟩ > 0` for every nonzero `p` that is
   orthogonal in `H` to `φ` and `Jφ`. As in §5.5, (B3) then gives
   `⟨𝓢″(φ)p, p⟩ ≥ c‖p‖_X²` for these `p`.
2. Let `u` be close to the orbit with `𝓠(u) = 𝓠(φ)`. Choose `s` such that `v = T(s)u − φ` has the
   least norm in `X`. Then `(v, Jφ)_X = 0`. Write `v = aφ + bJφ + p` with `p` orthogonal in `H` to
   `φ` and `Jφ`. Equality of the charges gives `a = −𝓠(v)/‖φ‖_H²`, and `(v, Jφ)_X = 0` gives
   `|b|‖Jφ‖_X ≤ ‖p‖_X`. By Taylor's formula and step 1,
   `𝓔(u) − 𝓔(φ) = 𝓢(T(s)u) − 𝓢(φ) ≥ c′‖v‖_X²` once `‖v‖_X` is small.
3. Let `u` be a solution that starts close to `φ`. Its charge can differ from `𝓠(φ)`. Since
   `𝓠(φ) > 0`, the functions `ũ(t) = (𝓠(φ)/𝓠(u(0)))^{1/2}u(t)` have the charge of `φ`. The
   functional `𝓔` is Lipschitz on a ball around `φ`. By invariance it is Lipschitz with the same
   constant on the balls of the same radius around every `T(s)φ`. So, as long as `u(t)` stays
   close to the orbit, `𝓔(ũ(t)) − 𝓔(φ)` is small, uniformly in `t`. By step 2, so is the
   distance of `ũ(t)`, and hence of `u(t)`, to the orbit. By continuity in `t`, `u(t)` never
   leaves the neighbourhood, so it stays bounded in `X` and exists for all `t ≥ 0`.

Grillakis–Shatah–Strauss correct the charge in the proof of their Theorem 3.5 (p. 172) by elements
`v_n` with the charge of `φ` that are close to the solutions. De Bièvre–Genoud–Rota Nodari,
arXiv:1407.5951, p. 51, who cite this theorem as Theorem 5.3, point out that the argument uses two
conditions that are not stated there: the uniform continuity of the Lyapunov function on bounded
sets, and their Hypothesis F (p. 49) on the charge. In the setting above, step 3 proves what is
needed.

**Checks.**

- Radial solutions of `(NLS)`: let `X` and `H` be the radial functions in `H¹` and `L²`, let
  `J = −i`, and let `𝓔` be the energy. Then `T(s) = e^{−is}`, and the frequency `−ω` corresponds to
  `ω`: `𝓢_{−ω} = S_ω`, `φ_{−ω} = Q_ω` and `𝔞(−ω) = S_ω(Q_ω)`.
  - NonlinearSchrodingerEquations §5.1–§5.2 and §1.6 give the solutions that the setting requires,
    with `u′ = J𝓔′(u)` as in §1.6. For radial data they are radial, by uniqueness.
  - (B1) follows from §4.5. Here `z = (1 − Δ)Q_ω`, and `Jφ_{−ω}` is imaginary while `φ_{−ω}′` is
    real.
  - (B2a) follows from §5.2–§5.4, since the kernel of `L₊` contains no nonzero radial function.
  - (B3) holds because `Q_ω^α → 0` at infinity.
  - `𝔞″(−ω) = ½(d/dω)M(Q_ω)`, which is positive exactly when `α < 4/d`.
- A negative direction does not exclude stability. Let `X = H = ℂ`, `J = i` and
  `𝓔(u) = G(½|u|²)` with `G″ < 0`. The bound states are `e^{iωt}φ` with `φ > 0` and
  `G′(φ²/2) = ω`. The form `𝓢_ω″(φ)` is negative at `φ` and zero at `iφ`, and
  `𝔞″(ω) = −1/G″(φ²/2) > 0`. The orbits are the level sets of `𝓠`, so the bound states are stable.

*Needs:* §5.5 and §6.4; §1.6, §4.5, §§5.2–5.4 and NonlinearSchrodingerEquations §5.1–§5.2 (for
the Check on radial solutions); Tau Ceti's weak compactness; VariationalMethods §1.1.

### 6.3 The Lyapunov estimate

Let `0 < α < 4/d` and `ω > 0`. Prove:
- there are `c, ε > 0` such that `S_ω(f) − S_ω(Q_ω) ≥ c dist(f, 𝒪_ω)²` for every `f ∈ H¹` with
  `M(f) = M(Q_ω)` and `dist(f, 𝒪_ω) < ε`;
- there are `C, δ > 0` such that every solution with `u(0) ∈ H¹` and `dist(u(0), 𝒪_ω) < δ` satisfies
  `dist(u(t), 𝒪_ω) ≤ C dist(u(0), 𝒪_ω)` for every `t ≥ 0`.

See Weinstein, *Comm. Pure Appl. Math.* 39 (1986), Theorem 2, p. 55, with its outline on pp. 55–57,
which proves stability this way for `d = 1` and `d = 3`; and Tao, Exercises B.9–B.14, pp. 360–362,
for the estimate.

Route: if `f` is close to `𝒪_ω`, some `θ` and `y` minimize `‖e^{−iθ}f(· + y) − Q_ω‖_{H¹}` (§4.5).
Let `v = a + ib` be the difference at the minimum, with `a` and `b` real. Then `b` is orthogonal in
`H¹` to `Q_ω`, and `a` to every `∂_jQ_ω`. Since `M(f) = M(Q_ω)`, `∫aQ_ω = −½‖v‖₂²`. So
`a = −(‖v‖₂²/(2M(Q_ω)))Q_ω + a₁` with `∫a₁Q_ω = 0`, and `a₁` is still orthogonal in `H¹` to every
`∂_jQ_ω`. By §1.5, `S_ω(f) − S_ω(Q_ω) = ½⟨L₊a₁, a₁⟩ + ½⟨L₋b, b⟩ + o(‖v‖²_{H¹})`, and the last part
of the application in §5.5 bounds both forms from below. For the second statement, choose `ω′` with
`M(Q_{ω′}) = M(u(0))`. Since `(d/dω)M(Q_ω) ≠ 0`, `|ω′ − ω| ≲ dist(u(0), 𝒪_ω)`. By scaling, the first
estimate holds at `ω′` with uniform constants. Now `S_{ω′}(u(t)) − S_{ω′}(Q_{ω′})` is conserved, and
at `t = 0` it is at most a multiple of `dist(u(0), 𝒪_{ω′})²`, because `S_{ω′}′(Q_{ω′}) = 0`. By
continuity in `t`, `u(t)` stays in the neighbourhood of `𝒪_{ω′}` where the first estimate applies.

**Checks.**

- The mass condition cannot be dropped. Since `S_ω″(Q_ω)(Q_ω, Q_ω) = −αN(Q_ω) < 0`,
  `S_ω(sQ_ω) < S_ω(Q_ω)` for real `s ≠ 1` close to `1`.
- The estimate fails at `α = 4/d`. The functions `f_λ = λ^{d/2}Q(λ·)` have the mass of `Q` and
  `S₁(f_λ) = S₁(Q)`, because their energy is `0`. For `λ ≠ 1` they are not in `𝒪₁`, and they tend
  to `Q` as `λ → 1`.

*Needs:* §1.5, §4.5, §5.2 and §5.5; NonlinearSchrodingerEquations §3.4, §4.1, §5.1 and §8.1.

### 6.4 Stability of invariant sets

This section defines the stability of a set for a general evolution equation.

**The setting.** `X` is a set with two functions `dist₀, dist : X × X → [0, ∞]`, called
distances: `dist₀` measures the size of a perturbation of the data, and `dist` measures distances
along solutions. The only condition is `dist₀(x, x) = 0` for every `x`. Neither function is
assumed symmetric or to satisfy the triangle inequality, and `dist` need not vanish on the
diagonal: every statement and Check of this section holds in this generality. Often `dist₀` and
`dist` are one pseudometric. For `x ∈ X` and a nonempty `𝒜 ⊆ X`, `dist(x, 𝒜)` is the infimum of
the `dist(x, a)` over `a ∈ 𝒜`, which is Mathlib's `Metric.infDist` when `dist` is a
pseudometric, and `dist₀(x, 𝒜)` is defined in the same way. The time range `𝕋` is `[0, ∞)` or
`ℝ`. The evolution is a predicate on pairs of an interval `I ⊆ 𝕋` with `0 ∈ I` and a map
`u : I → X`, read as "`u` is a solution on `I`"; such a `u` *starts at* `u(0)`. Solutions need
not be unique, and need not exist on all of `𝕋`. Data are taken from a set `X₀ ⊆ X` of
*admissible data*, such as a level set of conserved quantities or a class of functions with a
symmetry, and `𝒜 ⊆ X₀` is nonempty.

**Stability** (`IsLyapunovStableSet`). The set `𝒜` is **stable** when for every `ε > 0` there is
`δ > 0` such that every `x ∈ X₀` with `dist₀(x, 𝒜) < δ` satisfies two conditions:
- some solution on `𝕋` starts at `x`;
- every solution `u` on an interval `I ⊆ 𝕋` that starts at `x` satisfies `dist(u(t), 𝒜) < ε` for
  every `t ∈ I`.

Otherwise `𝒜` is **unstable**. For `𝕋 = [0, ∞)` this is stability forward in time, and for
`𝕋 = ℝ` stability for all real times. When `𝒜` is the orbit of a point, or of a set of special
solutions, under a group of symmetries of the equation, its stability is called **orbital
stability**. Two further forms are used. The first is stronger than stability, and so is the
second when `ℬ = 𝒜`; for a larger `ℬ` the second bounds the distance to `ℬ` only, and need not
make `𝒜` stable.
- `𝒜` is **Lipschitz stable** when there are `C, δ > 0` such that every `x ∈ X₀` with
  `dist₀(x, 𝒜) < δ` is the start of some solution on `𝕋`, and every solution `u` that starts at
  `x` satisfies `dist(u(t), 𝒜) ≤ C dist₀(x, 𝒜)` for every `t` in its interval.
- For a set `ℬ ⊇ 𝒜`, `𝒜` is **stable with comparison solutions in `ℬ`** when there are
  `C, δ > 0` with the following property. Every `x ∈ X₀` with `dist₀(x, 𝒜) < δ` is the start of
  some solution on `𝕋`, and some solution `U` on `𝕋` with values in `ℬ` satisfies
  `dist(u(t), U(t)) ≤ C dist₀(x, 𝒜)` for every solution `u` that starts at `x` and every `t` in
  its interval.

The stability of §6.1, §6.2 and §9.3 is that of the orbit, with `𝕋 = [0, ∞)`, `X₀ = X`, and
`dist₀ = dist` the distance of `H¹`, of the space `X` of §6.2 and of `H¹ × L²`, for the solutions
of those sections; for §6.2 see the statement on symmetries below. The second statement of §6.3,
with the global existence of NonlinearSchrodingerEquations §8.1, is the Lipschitz stability of
`𝒪_ω` in the setting of §6.1. LyapunovStabilityOfODEs §1.2 is the case of one point,
`𝒜 = {x₀}`, with `X₀ = X = E`, `dist₀ = dist`, `𝕋 = [0, ∞)`, and the forward solutions of that
roadmap as the solutions, all of them on `𝕋`.

Prove the following.
- **The three forms.** Stability with comparison solutions in `𝒜` implies Lipschitz stability,
  and Lipschitz stability implies stability. For `𝒜 ⊆ ℬ ⊆ ℬ′`, stability with comparison
  solutions in `ℬ` implies it in `ℬ′`, and gives `dist(u(t), ℬ) ≤ C dist₀(x, 𝒜)` for every
  `x ∈ X₀` with `dist₀(x, 𝒜) < δ`, every solution `u` that starts at `x` and every `t` in its
  interval. When `dist` is a pseudometric and `ℬ` lies in the closure of `𝒜`, it implies
  Lipschitz stability. For other `ℬ` it need not imply that `𝒜` is stable (Checks).
- **Invariance.** If `𝒜` is stable, some solution on `𝕋` starts at each point of `𝒜`, and every
  solution `u` that starts in `𝒜` has `dist(u(t), 𝒜) = 0` for every `t` in its interval; when
  `dist` is a pseudometric, `u` takes its values in the closure of `𝒜` for `dist`.
- **Symmetries.** Let a group act on `X` by maps that preserve `X₀`, are isometries for `dist₀`
  and for `dist`, and map every solution on an interval `I` to a solution on `I`. Let `𝒜` be the
  orbit of a point `φ ∈ X₀`. Then `𝒜` is stable exactly when for every `ε > 0` there is `δ > 0`
  such that every `x ∈ X₀` with `dist₀(x, φ) < δ` is the start of some solution on `𝕋`, and every
  solution `u` on an interval `I ⊆ 𝕋` that starts at `x` satisfies `dist(u(t), 𝒜) < ε` for
  `t ∈ I`.

Route: for the first statement take `U` with values in `𝒜`, so that
`dist(u(t), 𝒜) ≤ dist(u(t), U(t))`, and for the second take `δ ≤ ε/(2C)`. For a larger `ℬ`,
`dist(u(t), ℬ) ≤ dist(u(t), U(t))` in the same way, and for `ℬ` in the closure of `𝒜` the
distances to `𝒜` and to `ℬ` agree, since an infimum over a larger set is smaller and the distance
to the closure is the distance to `𝒜` (Mathlib's `Metric.infDist_closure`). For invariance,
`dist₀(x, 𝒜) ≤ dist₀(x, x) = 0` for `x ∈ 𝒜`, so `dist(u(t), 𝒜) < ε` for every `ε > 0`, and for
a pseudometric Mathlib's `Metric.mem_closure_iff_infDist_zero` applies. For the symmetries,
given `x` with `dist₀(x, 𝒜) < δ`, choose `g` in the group with `dist₀(x, gφ) < δ`.
Then `g⁻¹x` lies within `δ` of `φ`, the solutions that start at `x` are the images under `g` of
those that start at `g⁻¹x`, and `g` maps `𝒜` onto itself.

**Checks.**

In these Checks `X₀ = X` unless stated otherwise, and `dist₀ = dist` is the usual distance.

- Forward and backward times. On `X = ℝ` let the solutions be the restrictions of
  `t ↦ e^{−t}x` to intervals. The set `{0}` is Lipschitz stable for `𝕋 = [0, ∞)`, with `C = 1`,
  and unstable for `𝕋 = ℝ`, since `|e^{−t}x| → ∞` as `t → −∞` when `x ≠ 0`.
- Stability of a set is weaker than closeness to one solution. On `X = ℂ` let the solutions be the
  restrictions of `t ↦ re^{i(θ + rt)}` with `r ≥ 0` and `θ ∈ ℝ`, a twist. Each circle
  `𝒜 = {|z| = r}` with `r > 0` is Lipschitz stable for both time ranges, with `C = 1`, since
  `dist(u(t), 𝒜) = ||u(0)| − r|` is constant. It is not stable with comparison solutions in `𝒜`.
  If `|u(0)| = r + η` with `0 < |η| < r`, then for every solution `U` with values in `𝒜` the angle
  between `u(t)` and `U(t)` runs through all values, so the supremum of `|u(t) − U(t)|` over
  `t ≥ 0` is `2r + η`, which is not at most `C|η|` for small `η`. For the rotation
  `t ↦ e^{it}x`, the same circles are stable with comparison solutions in `𝒜`, with
  `U(t) = e^{it}rx/|x|` and `C = 1`. For both, a single point `z₀ ≠ 0` is unstable: by the
  statement on invariance, the solution that starts at `z₀` would stay at `z₀`.
- Admissible data matter. On `X = ℝ²` with `𝕋 = [0, ∞)`, let the solutions be the restrictions of
  `t ↦ (e^{−t}a, e^{t}b)`. The set `{0}` is unstable for `X₀ = ℝ²` and Lipschitz stable for
  `X₀ = ℝ × {0}`.
- Comparison solutions in a larger set. On `X = ℝ` with `𝕋 = [0, ∞)`, let the solutions be the
  restrictions of `t ↦ e^{t}x` to intervals. The set `{0}` is unstable, since `|e^{t}x| → ∞` as
  `t → ∞` when `x ≠ 0`. It is stable with comparison solutions in `ℬ = ℝ`, with any `C, δ > 0`:
  for each `x` take `U(t) = e^{t}x` on `𝕋`; every solution `u` that starts at `x` is a
  restriction of `U`, so `dist(u(t), U(t)) = 0`.
- Agreement with the library's notion. For a vector field `f` on a real normed space `E`, take
  `X = E`, `𝕋 = [0, ∞)`, and as the solutions the restrictions to `[0, ∞)` of the members of Tau
  Ceti's `TauCeti.forwardSolutions f x`, all of them on `𝕋`. Then `{x₀}` is stable exactly when
  `TauCeti.IsLyapunovStable f x₀`: both ask, for every `ε > 0`, for a `δ > 0` such that every `x`
  with `dist x x₀ < δ` has a forward solution and every forward solution `γ` from `x` has
  `dist (γ t) x₀ < ε` for all `t ≥ 0`.

*Needs:* Mathlib's `Metric.infDist`, `Metric.infDist_closure` and
`Metric.mem_closure_iff_infDist_zero`; Tau Ceti's `TauCeti.forwardSolutions` and
`TauCeti.IsLyapunovStable` (for the Check on the library's notion).

### 6.5 Stability from conserved quantities

This section isolates the metric part of the argument of §6.1, in the form in which it applies to
any conserved quantity and any nonincreasing one. Let `X` be a pseudometric space, `S ⊆ X`,
`Q, 𝓔 : X → ℝ` and `m, e ∈ ℝ`. Write `S_r = {x : dist(x, a) < r for some a ∈ S}` (Mathlib's
`Metric.thickening r S`); for nonempty `S` it is `{x : dist(x, S) < r}`. The two estimates are:
- (A) for every `δ > 0` there is `s > 0` such that `|Q(x) − m| < δ` and `𝓔(x) < e + δ` for
  `x ∈ S_s`;
- (B) for every `r > 0` there is `δ > 0` such that `|Q(x) − m| < δ` and `𝓔(x) < e + δ` imply
  `x ∈ S_r`.

Prove the following.
- **Stability** (`exists_thickening_forall_mem_thickening`). Assume (A) and (B). For every `r > 0`
  there is `s > 0` with the following property. If `u : 𝕋 → X`, `I ⊆ 𝕋` and `u(t₀) ∈ S_s`, and if
  `Q(u(t)) = Q(u(t₀))` and `𝓔(u(t)) ≤ 𝓔(u(t₀))` for `t ∈ I`, then `u(t) ∈ S_r` for `t ∈ I`. The
  number `s` depends on `r` alone, and nothing is assumed about continuity of `u`. So a nonempty `S`
  is stable in the sense of §6.4 for every evolution whose solutions conserve `Q` and do not
  increase `𝓔`, provided that some solution on `𝕋` starts at every admissible datum near `S`.
- **The first estimate** (`near_of_uniformContinuousOn`). If `Q = m` and `𝓔 ≤ e` on `S`, and `Q` and
  `𝓔` are uniformly continuous on `S_ρ` for some `ρ > 0`, then (A) holds. This applies when `S` is
  bounded and `Q` and `𝓔` are Lipschitz on bounded sets, as the mass and the energy are on `H¹`.
- **The second estimate** (`forall_exists_mem_thickening_iff_seq`). (B) holds exactly when every
  sequence `(x_n)` with `Q(x_n) → m` and `limsup 𝓔(x_n) ≤ e` is eventually in `S_r`, for every
  `r > 0`.

See Cazenave–Lions, Theorem II.2, p. 556, and Carles–Sparber, Definition 1.5, p. 3, and §5.1,
pp. 17–19, where this argument proves the stability of the set of minimizers of the energy at fixed
mass, for one power and for the cubic–quintic nonlinearity. There the energy is conserved. The
metric form, which separates (A) and (B) from the function spaces and allows a nonincreasing `𝓔`, is
an elementary abstraction of it, for which no source is claimed.

For `X = H¹`, `Q = M`, `𝓔 = E` and `S = 𝒪_ω`, the first statement of §6.1 is the condition on
sequences, and the second statement of §6.1 follows. The set `S` need not be one orbit: for a
nonlinearity for which the uniqueness of minimizers is not known, `S` is the set of all minimizers
of the energy at mass `m`.

Route: choose `δ` for `r` by (B) and then `s` for `δ` by (A). For the second estimate, if (B) fails
for `r`, choose `x_n ∉ S_r` with `|Q(x_n) − m| < 1/(n + 1)` and `𝓔(x_n) < e + 1/(n + 1)`.

**Checks.**

- On `X = ℝ` with `S = {0}`, `Q = 0`, `𝓔 = x²` and `m = e = 0`, (A) and (B) hold. The solutions
  `e^{−t}x` do not increase `𝓔` for `t ≥ 0`, and `{0}` is stable. They do not conserve `𝓔`, so a
  statement for conserved energies would not apply. The solutions `e^{t}x` increase `𝓔`, and `{0}`
  is unstable.
- (B) cannot be dropped. On `X = ℝ²` with `S = {0}`, `Q = 0`, `𝓔(x, y) = x²` and `m = e = 0`, the
  solutions `(x, y + tx)` conserve `𝓔`, and (A) holds. (B) fails at the points `(0, y)`. The
  solution that starts at `(δ, 0)` is unbounded for `δ ≠ 0`.
- For `S = ∅`, (B) says that for some `δ > 0` no `x` has `|Q(x) − m| < δ` and `𝓔(x) < e + δ`, and
  the statement on stability is vacuous. §6.4 requires a nonempty set.

*Needs:* §6.4 for the notion of stability; Mathlib's `Metric.thickening`,
`Metric.mem_thickening_iff_infDist_lt` and `UniformContinuousOn`.

### 6.6 Strict subadditivity

In the concentration-compactness method, strict subadditivity of the infimum of the energy as a
function of the mass excludes the splitting `0 < μ < a` of §1.4. This section derives it from the
energy per unit mass, for the power nonlinearity and for the two-power energy of §2.5, whose
infimum is not a power of the mass.

**The criterion.** Let `I : ℝ → ℝ`. Prove the following.
- (`map_sum_lt_sum_of_div_le`) Let `u₁, …, u_n > 0` with sum `m`. If `I(m)/m ≤ I(u_i)/u_i` for every
  `i`, with strict inequality for one `i`, then `I(m) < I(u₁) + … + I(u_n)`.
- (`map_add_lt_add_of_strictAntiOn_div`) If `I(x)/x` is strictly decreasing on `(0, M]`, then
  `I(a + b) < I(a) + I(b)` for `a, b > 0` with `a + b ≤ M`.
- (`strictAntiOn_div_iff`) `I(x)/x` is strictly decreasing on `(0, ∞)` exactly when
  `I(θx) < θI(x)` for all `x > 0` and `θ > 1`.

**The power nonlinearity.** Let `0 < α < 4/d`, and let `e(m)` be the infimum of §6.1. Prove that
`e(m) = m^{1+2α/(4−dα)}e(1)`. So `e(m)/m` is strictly decreasing
(`strictAntiOn_const_mul_rpow_div`), and `e(a + b) < e(a) + e(b)` for `a, b > 0`.

**Two powers.** Let `β, γ > 0`, `0 < α < α′` and `α < 4/(d − 2)`. For `m > 0` let `e(m)` be the
infimum of the energy `E` of §2.5 over the `f ∈ H¹ ∩ L^{α′+2}` with `M(f) = m`. Prove that `e(m)` is
finite, and that if `e(m) < 0`, then
- `e(θm) < θe(m)` for every `θ > 1`, so `e` is negative on `[m, ∞)`;
- `e(m) < e(u) + e(m − u)` for `0 < u < m`.

See Lions, part 1, for the role of strict subadditivity (§1.4), and Carles–Sparber, §5.1, pp. 17–19,
for the dilation `f(θ^{−1/d}·)`, which excludes the splitting of minimizing sequences in the
cubic–quintic case. For `d = 3` and that case, Killip–Oh–Pocovnicu–Vişan, Theorem 4.1, p. 28, proves
more: `e` is concave and nonincreasing, vanishes up to a critical mass and is negative beyond it.
The two statements above for `e(m) < 0` follow from this. No source is claimed for them for general
powers.

Route: for the criterion, multiply `I(m)/m ≤ I(u_i)/u_i` by `u_i` and add. For the power
nonlinearity, `f ↦ λ^{2/α}f(λ·)` multiplies the mass by `λ^{4/α−d}` and the energy by
`λ^{4/α−d+2}`, and `e(1) < 0` by §6.1. For two powers, `e(m) ≥ −κm` by §2.5. The function
`f_θ = f(θ^{−1/d}·)` has `M(f_θ) = θM(f)` and
`E(f_θ) = θE(f) − (θ/2)(1 − θ^{−2/d})D(f)`. Let `M(f_n) = m` and `E(f_n) → e(m) < 0`. Then
`liminf D(f_n) > 0`, since `E(f) ≥ −(β/(α + 2))N(f)` and `N(f) ≤ C_αD(f)^{dα/4}M(f)^{k/4}` by §3.2.
This gives the first statement. For the second, `e(m)/m < e(u)/u` for `0 < u < m`: if `e(u) < 0`,
take `θ = m/u` in the first statement, and if `e(u) ≥ 0`, the left side is negative. Apply the
criterion.

**Checks.**

- `d = 1`, `α = 2`: `M(Q_ω) = 4√ω` and `E(Q_ω) = −(2/3)ω^{3/2}`, so `e(m) = −m³/96`, in agreement
  with the exponent `1 + 2α/(4 − dα) = 3`. Then `e(a) + e(b) − e(a + b) = ab(a + b)/32 > 0`.
- One strict inequality is needed: for `I(x) = −x` all the quotients are equal, and
  `I(a + b) = I(a) + I(b)`.
- The sign of `e(1)` matters: `I(x) = x²` has `I(θx) > θI(x)` and `I(a + b) > I(a) + I(b)`.
- `e(m) < 0` is needed for two powers. For `d = 3`, `α = 2` and `α′ = 4`, Hölder's and Sobolev's
  inequalities give `∫|f|⁴ ≤ M(f)^{1/2}(∫|f|⁶)^{1/2} ≤ C M(f)^{1/2}(D(f) + ∫|f|⁶)`, so `E ≥ 0` at small
  mass. Since `E(λ^{3/2}f(λ·)) → 0` as `λ → 0`, `e(m) = 0` for small `m`, and `e` is additive there.

*Needs:* §1.4, §2.5, §3.2 and §6.1; NonlinearSchrodingerEquations §3.2.

### Examples

The acceptance examples of this layer are the two solutions of §6.1, which show that the phase and
the translations are needed, the radial problem and the planar system of §6.2, the family
`λ^{d/2}Q(λ·)` at the mass-critical power, and the twist of §6.4, whose circles are Lipschitz
stable but not stable with comparison solutions in the circle itself.

### Dependencies

Layers 1 and 3–5; NonlinearSchrodingerEquations §3.4, §4.1, §5.1–§5.2 and §8.1; VariationalMethods
§1.1; Tau Ceti's weak compactness and its Lyapunov stability of equilibria; Mathlib's
`Metric.infDist`. §7.4 consumes the setting of §6.2, and §9.3 the routes of §6.2 and §6.3.

## Layer 7: blow-up and instability

In §7.1–§7.3, `4/d ≤ α < 4/(d − 2)`.

### 7.1 Two invariant regions

Let `ω > 0`, let `u₀ ∈ H¹` satisfy `S_ω(u₀) < S_ω(Q_ω)`, and let `u` be its maximal `H¹` solution.
Prove:
- if `K(u₀) ≥ 0`, then `T_max = ∞` and `u` is bounded in `H¹`;
- if `K(u₀) < 0`, then `K(u(t)) < 0` on `[0, T_max)`, and if moreover `|x|u₀ ∈ L²`, then
  `T_max < ∞`.

For `α > 4/d`, prove that `K(f) ≤ S_ω(f) − S_ω(Q_ω)` for every `f ∈ H¹` with `K(f) < 0`. See
Cazenave, Lemma 8.2.5, p. 270, Corollary 8.2.6, p. 271, and the proof of Theorem 8.2.2, p. 273, for
this estimate and the second region.

Route for `α > 4/d`: for `f ≠ 0` put `f_λ = λ^{d/2}f(λ·)` and `s(λ) = S_ω(f_λ)`, so that
`λs′(λ) = K(f_λ)`. If `K(f) < 0`, then `K(f_{λ*}) = 0` for some `λ* ∈ (0, 1)`, and `s` is concave on
`[λ*, 1]`. So `s(1) ≥ s(λ*) + (1 − λ*)s′(1) ≥ S_ω(Q_ω) + K(f)` by §3.4 (d). Also by §3.4 (d), `K`
has no zero among the nonzero `f` with `S_ω(f) < S_ω(Q_ω)`, so the sign of `K(u(t))` does not
change. If `K ≥ 0`, the identity `S_ω = ((dα − 4)/(2dα))D + (2/(dα))K + (ω/2)M` bounds `D`, and the
blow-up alternative gives `T_max = ∞`. If `K < 0` and `|x|u₀ ∈ L²`, then by
NonlinearSchrodingerEquations §9.1 the variance `V(t) = V(u(t))` satisfies
`V″ = 8K(u(t)) ≤ 8(S_ω(u₀) − S_ω(Q_ω)) < 0` on `(0, T_max)`. Since `V ≥ 0`, this bounds `T_max`.

Route for `α = 4/d`: here `K = 2E` is conserved, and `S_ω(Q_ω) = (ω/2)M(Q)`. If `K(u₀) ≥ 0`, then
`M(u₀) < M(Q)`, and the lower bound on `E` in §3.3 bounds `D(u(t))`. If `K(u₀) < 0` and
`|x|u₀ ∈ L²`, apply NonlinearSchrodingerEquations §9.2.

**Checks.**

- NonlinearSchrodingerEquations §9.1 with `μ = −1` gives `V″ = 8D − (4dα/(α + 2))N = 8K`.
- Both regions come arbitrarily close to `Q_ω` when `α > 4/d`. For `f = Q_ω`, `s` has a strict
  maximum at `λ = 1`, so `S_ω(f_λ) < S_ω(Q_ω)` for `λ ≠ 1`. Moreover, `K(f_λ)` is positive for
  `λ < 1` and negative for `λ > 1`.

*Needs:* §3.3, §3.4 and §4.5; NonlinearSchrodingerEquations §3.4, §5.1, §9.1 and §9.2.

### 7.2 The lower bound on the blow-up rate

Let `u` be an `H¹` solution on `[0, T)` with `0 < T < ∞` and `‖∇u(t)‖₂ → ∞` as `t → T`. Prove the
following.
- (`exists_mul_rpow_le_kineticEnergy`) There is `δ > 0` with
  `‖∇u(t)‖₂ ≥ δ(T − t)^{−(1/α−(d−2)/4)}` for every `t ∈ [0, T)`. Here `δ` depends on `u`.
- If `d ≥ 3`, then `δ` can be chosen to depend only on `d` and `α`.

For the first statement see Cazenave, Theorem 6.5.13, p. 192, with its proof on pp. 192–193;
Raphaël, Proposition 2.2, pp. 278–279, proved there for `α = 4/d`; and, for `α = 4/d`,
Hmidi–Keraani, Remark 2.2, p. 2817. Linares–Ponce, *Introduction to Nonlinear Dispersive Equations*,
Corollary 6.1, p. 138, is proved on p. 139 from the estimates for their Theorem 5.4. These are
given for `d ≥ 3` (pp. 104–105), with the pair `(r, ρ)` below and the full norm of `W^{1,ρ}`. The
second statement needs only the norm of the gradient.

Route for the first statement: let `q = 4(α + 2)/(dα)`, so that `(q, α + 2)` is admissible. For
`t < τ < T` put `F(τ) = 1 + ‖∇u‖_{L^∞((t, τ); L²)} + ‖∇u‖_{L^q((t, τ); L^{α+2})}`, which is finite
by §1.6. By conservation of energy, `‖u‖^α_{L^∞((t, τ); L^{α+2})} ≲ F(τ)^{2α/(α+2)}`, with a
constant that depends on the energy. Apply the Strichartz estimates to the gradient of Duhamel's
formula for `u(t + ·)` (NonlinearSchrodingerEquations §1.2). With the bound on `∇(|u|^α u)` of its
§3.1 and Hölder's inequality in time, this gives
`F(τ) ≤ C(1 + ‖∇u(t)‖₂) + C(τ − t)^{k/(2(α+2))}F(τ)^{1+2α/(α+2)}`. Moreover, `F` is continuous,
tends to `1 + ‖∇u(t)‖₂` as `τ → t`, and tends to `∞` as `τ → T`. With `C ≥ 1`, apply the estimate
where `F(τ) = (C + 1)(1 + ‖∇u(t)‖₂)`. This gives `1 + ‖∇u(t)‖₂ ≥ c(T − t)^{−k/(4α)}`. Since
`‖∇u(t)‖₂` is continuous and positive on `[0, T)` and tends to `∞`, the `1` can be absorbed.

Route for the second statement: let `ρ = d(α + 2)/(d + α)` and `r = 4(α + 2)/((d − 2)α)`. The pair
`(r, ρ)` is admissible, and `ρ < d`. By NonlinearSchrodingerEquations §3.1, Hölder's inequality and
the Sobolev inequality for the exponent `ρ`, `‖∇(|u|^α u)‖_{ρ′} ≲ ‖∇u‖_ρ^{α+1}`. For `t < τ < T` put
`Φ(τ) = ‖∇u‖_{L^∞((t, τ); L²)} + ‖∇u‖_{L^r((t, τ); L^ρ)}`. The gradient of Duhamel's formula and the
Strichartz estimates show that `Φ(τ)` is finite, because `∇(|u|^α u)` is in
`L^{q′}((t, τ); L^{(α+2)′})` by the first route. They also give
`Φ(τ) ≤ A‖∇u(t)‖₂ + A(τ − t)^{k/4}Φ(τ)^{α+1}`, where `A ≥ 1` depends only on `d` and `α`. As above,
apply this where `Φ(τ) = 2A‖∇u(t)‖₂`. This gives `‖∇u(t)‖₂ ≥ (2A)^{−(α+1)/α}(T − t)^{−k/(4α)}`.

**Checks.**

- The exponents: `1 − 2/q = k/(2(α + 2))`, and `(k/(2(α + 2)))(α + 2)/(2α) = k/(4α)`, which equals
  `1/α − (d − 2)/4`. At `α = 4/d` it is `1/2`. In the second statement, `2/r + d/ρ = d/2`,
  `1/ρ′ = 1/ρ + α(1/ρ − 1/d)` and `1 − (α + 2)/r = k/4`.
- For `d = 1` and `α > 4`, `δ` cannot depend on `α` alone. Take the data `Rf` for a real nonzero
  `f ∈ C_c^∞` and `R → ∞`. Then `E(Rf) ≤ −cR^{α+2}` for some `c > 0` and large `R`, and the
  variance has derivative `0` at `t = 0`. So the time `T₀` of NonlinearSchrodingerEquations §9.2 is
  at most a multiple of `R^{−α/2}`. With such a `δ`, the bound at `t = 0` would make `T` at least a
  multiple of `R^{−4α/(4+α)}`. But `α/2 > 4α/(4 + α)`.
- For `α = 4/d`, scaling and the existence time in `H¹` also prove the first statement (Raphaël,
  p. 279). For larger `α` the scaling that makes `‖∇u(t)‖₂ = 1` multiplies the mass by
  `λ^{4/α−d}` with `λ → 0`. The mass then tends to `∞`, and this argument fails.
- A solution can blow up faster than this bound. The solutions of §8.2 blow up at the rate
  `(T − t)^{−1}`, and for them the bound is `(T − t)^{−1/2}`.

*Needs:* §1.6; NonlinearSchrodingerEquations §1.2 (Duhamel's formula), §3.1 and §9.2; PDE §1.4 and
§8.2.

### 7.3 Instability by blow-up

Prove that each of the following functions `φ` has data `u₀` arbitrarily close in `H¹` for which no
`H¹` solution exists beyond some finite time, so that `T_max(u₀) < ∞`:
- for `α = 4/d`, every bound state (`exists_h1DistSq_lt_forall_le_of_isNLSBoundState`);
- for `4/d ≤ α < 4/(d − 2)`, every ground state (`exists_h1DistSq_lt_forall_le_of_four_le_mul`).

See Cazenave, Theorem 8.2.1, p. 269, and Theorem 8.2.2, p. 270, with its proof on p. 273; and
Weinstein 1983, Instability Theorem C, p. 574, which states the first with data close in `L²`.

Route: by §2.2 the frequency is positive, so `|x|φ ∈ L²` by §2.1. If `α = 4/d`, then `E(φ) = 0` by
§2.2. So `E(λφ) = ½(λ² − λ^{α+2})D(φ) < 0` for `λ > 1`, and NonlinearSchrodingerEquations §9.2
applies to the data `λφ` as `λ → 1`. If `α > 4/d` and `φ` is a ground state, use the data
`λ^{d/2}φ(λ·)` with `λ > 1` close to `1`. By the second Check of §7.1, these lie in its second
region.

**Checks.**

- `d = 1`, `α = 4`, `Q = 3^{1/4}sech^{1/2}(2x)`: `M = √3π/2`, `D = √3π/4` and `N = 3√3π/4`. So
  `E(Q) = D/2 − N/6 = 0` and `E(λQ) = (λ² − λ⁶)√3π/8`.
- The range of `α` matters: for `α < 4/d` every `H¹` solution is global, and §6.1 gives stability.

*Needs:* §1.6, §2.1, §2.2 and §7.1; NonlinearSchrodingerEquations §9.2.

### 7.4 The abstract instability theorem

In the setting of §6.2, prove the following.
- **A criterion.** Let `φ ≠ 0` satisfy `𝓢_ω′(φ) = 0`, and let `(φ, ·)_X = (z, ·)_H` for some
  `z ∈ X`. Suppose that some `ψ ∈ X` with `‖ψ‖_H = 1` is orthogonal in `H` to `φ` and `Jφ` and
  satisfies `⟨𝓢_ω″(φ)ψ, ψ⟩ < 0`. Suppose also that there is `k₀ > 0` with
  `⟨𝓢_ω″(φ)p, p⟩ ≥ k₀‖p‖_X²` whenever `p ∈ X` is orthogonal in `H` to `φ`, `Jφ` and `ψ`. Then
  `T(ωt)φ` is unstable.
- **The sign of `𝔞″`.** If (B1), (B2a) and (B3) hold and `𝔞″(ω₀) < 0`, then `T(ω₀t)φ_{ω₀}` is
  unstable.

See Ohta, Theorem 1, p. 5, with conditions (A1), (A2a) and (A3), and Corollary 3, p. 7; for the
second statement, Grillakis–Shatah–Strauss, Theorem 3, p. 167, and Theorem 4.7, p. 178; and, for
`(NLS)` in radial functions, Shatah–Strauss, *Comm. Math. Phys.* 100 (1985), Theorem 17, p. 187,
for `d ≥ 2` (p. 174) and, for simplicity, smooth nonlinearities (p. 183).

Route (Ohta, Lemmas 1–4, pp. 7–10, the proof of Theorem 1, pp. 10–11, and Lemmas 7–8, pp. 14–15):
for `u` close to the orbit, choose the phase `θ(u)` with `(T(θ(u))u, Jφ)_X = 0`. Put
`A(u) = (T(θ(u))u, J^{−1}ψ)_H` and `Λ(u) = (T(θ(u))u, ψ)_H`. Along solutions, `A(u(t))` has
derivative `−P(u(t))`, where `P(u) = ⟨𝓔′(u), JI^{−1}A′(u)⟩`. Taylor's formula gives
`𝓔(u) ≥ 𝓔(φ) + Λ(u)P(u)` near the orbit when `𝓠(u) = 𝓠(φ)`. There are such `u` arbitrarily close to
`φ` with `𝓔(u) < 𝓔(φ)` and `P(u) < 0`. Suppose that the solution from such a `u` stayed close to the
orbit. Then `Λ` would be bounded, so `P` would stay below a negative constant, and `A` would be
unbounded. But `A` is bounded near the orbit. For the second statement, put `φ = φ_{ω₀}` and
`𝓢 = 𝓢_{ω₀}`. Then `⟨𝓢″(φ)φ_{ω₀}′, φ_{ω₀}′⟩ = −𝔞″(ω₀) > 0`. By the third case of the lemma of §5.5,
the form is negative somewhere on `{p : (φ, p)_H = 0}`. By (B3) it has a finite infimum `λ < 0` over
the `p` in this space with `‖p‖_H = 1`, and a minimizing sequence is bounded in `X`. Let `ψ` be a
weak limit in `X` of a subsequence. Then `‖ψ‖_H ≤ 1`, and `⟨𝓢″(φ)ψ, ψ⟩ ≤ λ < 0` by (B3). Since also
`⟨𝓢″(φ)ψ, ψ⟩ ≥ λ‖ψ‖_H²`, `‖ψ‖_H = 1`, and `ψ` is a minimizer. So `𝓢″(φ)ψ = λIψ + cIφ` for some
`c ∈ ℝ`. Since `𝓢″(φ)Jφ = 0` and `(φ, Jφ)_H = 0`, pairing with `Jφ` gives `(ψ, Jφ)_H = 0`. Let
`p ≠ 0` be orthogonal in `H` to `φ`, `Jφ` and `ψ`. Then `⟨𝓢″(φ)ψ, p⟩ = 0`. If `⟨𝓢″(φ)p, p⟩ ≤ 0`, the
form would not be positive anywhere on the plane spanned by `ψ` and `p`. But this plane is
orthogonal in `H` to `Jφ`, so it contains a nonzero element orthogonal to `χ_{ω₀}`, against (B2a).
So the form is positive for these `p`, and (B3) gives the bound below.

**Checks.**

- Radial solutions of `(NLS)`, as in §6.2: `𝔞″(−ω) = ½(d/dω)M(Q_ω)` is negative exactly when
  `α > 4/d`. At `α = 4/d`, `𝔞` is affine, and neither §6.2 nor the second statement applies. The
  data `λQ` of §7.3 are radial, so `Q` is unstable. So convexity of `𝔞` does not give stability,
  although Grillakis–Shatah–Strauss, Theorem 2, p. 167, says so. Their Theorem 5.4, p. 181, fails
  here too: the functions `λ^{d/2}Q(λ·)` have the charge and the energy of `Q`, and for `λ ≠ 1` they
  are not in its orbit.
- The bound below cannot be dropped. For `i∂ₜu − ∂ₓ²u = 0` on `(0, π)` with zero boundary values,
  let `ψ` and `φ` be the normalized eigenfunctions with eigenvalues `1` and `ω = 4`. Then `𝓢_ω″(φ)`
  is negative at `ψ`, but every bound state is stable. The bound below fails at `iψ`. (Ohta, §8.1,
  p. 17.)

*Needs:* §5.5, §6.2 and §7.3 (for the first Check); Tau Ceti's weak compactness;
VariationalMethods §1.1.

### Examples

The acceptance examples of this layer are the second Check of §7.1, the data `Rf` of §7.2, the
mass-critical soliton in `d = 1` with `E(λQ) < 0`, the functions `λ^{d/2}Q(λ·)` in §7.4, and the
linear equation on `(0, π)`.

### Dependencies

Layers 1–6; NonlinearSchrodingerEquations §1.2, §3.1, §3.4, §5.1, §9.1 and §9.2; PDE §1.4 and §8.2;
VariationalMethods §1.1; Tau Ceti's weak compactness. Layer 8 consumes §7.2.

## Layer 8: the mass-critical equation

In this layer `α = 4/d` and `Q = Q₁`. Then `K = 2E`, and
`E(f) ≥ ½D(f)(1 − (M(f)/M(Q))^{2/d})` for every `f ∈ H¹` (§3.3). In particular, `E(f) ≥ 0` when
`M(f) ≤ M(Q)`. By §4.5, if `M(f) = M(Q)` and `E(f) = 0`, then
`f(x) = e^{iθ}λ^{d/2}Q(λ(x − y))` for some `θ ∈ ℝ`, `λ > 0` and `y ∈ E`.

### 8.1 The mass threshold

Prove (`exists_global_isNLSSolution_of_mass_lt`): if `u₀ ∈ H¹` and `M(u₀) < M(Q)`, then
`T_max = ∞` and the solution is bounded in `H¹`. Prove that the threshold is sharp: for every
`m > M(Q)` some `u₀ ∈ H¹` with `M(u₀) = m` has `T_max < ∞`. (Weinstein 1983, Theorem A,
pp. 568–569; Cazenave, Theorem 6.6.1, p. 196; Killip–Visan, Corollary 4.3, p. 33.)

Route: conservation of mass and energy bounds `D(u(t))`, and the blow-up alternative gives
`T_max = ∞`. For the sharpness take `u₀ = cQ` with `c > 1`. Then `E(cQ) = ½(c² − c^{α+2})D(Q) < 0`,
and NonlinearSchrodingerEquations §9.2 applies. §8.2 treats data of mass exactly `M(Q)`.

**Checks.**

- `d = 1`: `M(Q) = √3π/2` by §2.3. The data `cQ` with `1 < c² < 2` have mass less than `√3π`, and
  their solutions blow up. So `√3π`, the threshold in Cazenave, Remark 6.6.3, p. 197, is too large.

*Needs:* §3.3 and §4.5, and §2.3 for the Check; NonlinearSchrodingerEquations §3.4, §5.1 and §9.2.

### 8.2 Minimal-mass blow-up solutions

For `T > 0`, `r > 0`, `θ ∈ ℝ` and `x₀, x₁ ∈ E`, put `κ = r/(T − t)` and, for `t < T`
(`minimalMassProfile`),
`u(t, x) = κ^{d/2} e^{i(θ − |x − x₁|²/(4(T − t)) + r²/(T − t))} Q(κ(x − x₁ − (T − t)x₀))`. Prove the
following (`exists_isFocusingH1Solution_minimalMassProfile`, for `t ∈ [0, T)`).
- For every `t₀ < T`, `u(t₀ + ·)` is an `H¹` solution on `[0, T − t₀)`, and `M(u(t)) = M(Q)`.
- `∫|x − x₁|²|u(t, x)|² dx = (T − t)²(‖|x|Q‖₂²/r² + |x₀|²M(Q)) = 8E(u)(T − t)²`.
- `(T − t)²D(u(t)) = r²D(Q) + ¼∫|x − x₁|²|u(t, x)|² dx`, so `(T − t)‖∇u(t)‖₂ → r‖∇Q‖₂` as `t → T`.
- `T_max(u(0)) = T`. So the condition `M(u₀) < M(Q)` of §8.1 cannot be replaced by
  `M(u₀) ≤ M(Q)`.

See Cazenave, Remark 6.7.3, p. 206, and (6.7.19), p. 208; and Merle, *Duke Math. J.* 69 (1993), the
formula for `u(t, x)` in Theorem 1, p. 431.

Route: for `η = r/T` and `y₀ = Tx₀`, the function `η^{d/2}e^{i(γ + η²s)}Q(η(y − y₀))` of `(s, y)` is
a solution for every `γ ∈ ℝ`. By the decay in §2.1, it is continuous into the weighted space `Σ` of
NonlinearSchrodingerEquations. Apply the pseudo-conformal transformation of its §2.3 with
`b = −1/T`, which preserves this continuity, and translate by `x₁`. This gives the formula with
`θ = γ − η²T`, for `t ≥ 0`. Since `u(t₀ + ·)` is the same formula with `T − t₀` in place of `T`,
this covers every `t < T`. For the second item, substitute `z = κ(x − x₁ − (T − t)x₀)` and use that
`Q` is radial. By NonlinearSchrodingerEquations §9.1, the second derivative of this variance about
`x₁` is `16E(u)`, which gives the second equality. For the third item, differentiate the formula.
The two terms of `(T − t)∇u` are orthogonal, because `Q` is real. The last item follows from §1.6.

**Checks.**

- The phase: if the phase of a solution of `(NLS)` is `ψ`, its mass moves with velocity `2∇ψ`. Here
  that velocity is `−(x − x₁)/(T − t)`, and the points that follow it reach `x₁` at time `T`. The
  formula (1.8) of Hmidi–Keraani, p. 2816, has no factor `1/4` in the phase, so its velocity would
  be `−4(x − x₁)/(T − t)`. The formula for the initial datum in Merle's Theorem 1 omits the square
  on `|x − x₁|`.
- The energy can be computed directly. For `x₀ = x₁ = 0` and `T = r = 1`,
  `u(0) = e^{i(θ + 1)}e^{−i|x|²/4}Q`. So `E(u(0)) = E(Q) + ½∫|x/2|²Q² = ‖|x|Q‖₂²/8`, as the second
  item says.

*Needs:* §1.6, §2.1 and §4.5; NonlinearSchrodingerEquations §2.1, §2.3 and §9.1.

### 8.3 Mass concentration

Let `u` be an `H¹` solution on `[0, T)` with `0 < T < ∞` and `‖∇u(t)‖₂ → ∞` as `t → T`. Prove:
- (`integral_sq_le_liminf_iSup_lintegral_ball`) if `r(t)/√(T − t) → ∞` as `t → T`, then
  `liminf_{t→T} sup_y ∫_{B(y, r(t))}|u(t)|² ≥ M(Q)`;
- if `t_n → T` and `u(t_n) → w` weakly in `L²`, then `M(w) ≤ M(u(0)) − M(Q)`.

See Hmidi–Keraani, Theorem 2.1, p. 2817, with its proof on pp. 2818–2819, through their
Theorem 1.1, pp. 2816–2817; Raphaël, Theorem 2.4, p. 279, for a fixed radius; and, for the second
statement and the route below, Cazenave, Theorem 6.6.10, Proposition 6.6.11 and Lemma 6.6.12,
p. 201, with their proofs on pp. 201–204.

Route: first prove a statement on sequences. Let `M(f_n) = a > 0`, let `D(f_n)` be bounded above and
bounded below by a positive constant, and let `limsup E(f_n) ≤ 0`. Then the number `μ` of §1.4
satisfies `μ ≥ M(Q)`. Suppose that `μ < M(Q)`.
- By the bound on the energy above, `a > μ`. By the localized inequality of §1.3, `μ ≥ δ` for a
  constant `δ > 0` that depends only on `d`.
- Apply §1.4 to `(f_n)`, and let `v_n` and `w_n` be the two pieces, with `M(v_n) → μ` and
  `M(w_n) → a − μ`. Since `μ < M(Q)`, `E(v_n) ≥ cD(v_n)` for some `c > 0` and large `n`, so
  `limsup E(w_n) ≤ 0`. If `D(w_n) → 0` along a subsequence, then `N(w_n) → 0`, `D(v_n) → 0` and
  `N(f_n) → 0` along it. This contradicts `limsup E(f_n) ≤ 0`.
- So, after multiplication by scalars that tend to `1` and make the mass equal to `a − μ ≤ a − δ`,
  the functions `w_n` satisfy the same hypotheses. Since `|w_n| ≤ |f_n|`, `ρ(w_n, t) ≤ ρ(f_n, t)`,
  and by the first item of §1.4 the limit of `ρ(f_n, t)` is at most `μ`. So the number of the `w_n`
  is at most `μ`. Repeat the argument. After finitely many steps the mass is less than `δ`, a
  contradiction.

Now let `t_n → T`, and put `λ_n = D(u(t_n))^{−1/2}` and `f_n = λ_n^{d/2}u(t_n, λ_n·)`. Then
`M(f_n) = M(u(0))`, `D(f_n) = 1`, and `E(f_n) = λ_n²E(u(0)) → 0`. By §7.2, `λ_n ≲ √(T − t_n)`, so
`r(t_n)/λ_n → ∞`, and the first statement follows. For the second, take `r(t) = (T − t)^{1/4}`. The
balls that carry the mass `M(Q)` have radii that tend to `0`. Their centres converge along a
subsequence or tend to infinity. In both cases the weak limit does not see this mass.

**Checks.**

- The constant is optimal. The solutions of §8.2 have mass `M(Q)` and tend weakly to `0` as `t → T`,
  so they give equality in both statements.
- The centres cannot be fixed. For the solutions of §8.2 with `x₁ ≠ 0` and any `r(t) → 0`, the mass
  in `B(0, r(t))` tends to `0`.
- The scaling `λ^{d/2}u(λ·)` preserves the mass. The proof of Proposition 6.6.11 in Cazenave
  (p. 201) prints the exponent `2/N` in place of `N/2`.

*Needs:* §1.3, §1.4, §1.6, §3.3, §4.5 and §7.2.

### 8.4 Merle's theorem

Prove the following.
- **Banica's inequality.** Let `f ∈ H¹` with `M(f) ≤ M(Q)`, and let `ψ ∈ C¹(E, ℝ)` have bounded
  gradient. Then `|∫∇ψ · Im(f̄∇f)| ≤ (2E(f)∫|∇ψ|²|f|²)^{1/2}`.
- **Merle's theorem** (`exists_ae_eq_minimalMassProfile_of_mass_eq`). Let `u` be an `H¹` solution on
  `[0, T)` with `0 < T < ∞` and `M(u(0)) = M(Q)`, and let `‖∇u(t)‖₂ → ∞` as `t → T`. Then `u` is
  one of the functions of §8.2.
- **One time direction.** If `u₀ ∈ H¹` and `M(u₀) = M(Q)`, then `T_max(u₀) = ∞` or
  `T_max(conj(u₀)) = ∞`. So no solution of mass `M(Q)` blows up in finite time in both time
  directions.

See Merle 1993, Theorem 1, p. 431, proved there for `d ≥ 2`, with a reference for `d = 1` (p. 432);
Hmidi–Keraani, Theorems 2.3 and 2.4, p. 2820, with their proofs on pp. 2819–2822, which the route
follows; and Raphaël, Theorem 4.1, pp. 290–291, with its proof on pp. 291–293. For the first
statement, see Banica, *Ann. Sc. Norm. Super. Pisa Cl. Sci. (5)* 3 (2004), Lemma 2.1, p. 147, for
`d = 2`. Raphaël's form (4.2) of it, p. 291, has a square on the left side that should not be there.

Route for Banica's inequality: for real `s`, the function `e^{isψ}f` has the mass of `f`. So
`0 ≤ E(e^{isψ}f) = E(f) + s∫∇ψ · Im(f̄∇f) + (s²/2)∫|∇ψ|²|f|²`, and the discriminant of this
polynomial in `s` is at most `0`.

Route for Merle's theorem:
1. *Compactness.* Let `t_n → T`, and put `λ_n = (D(Q)/D(u(t_n)))^{1/2}`, so that `λ_n → 0`, and
   `f_n = λ_n^{d/2}u(t_n, λ_n·)`. Then `M(f_n) = M(Q)`, `D(f_n) = D(Q)` and `E(f_n) → 0`, so
   `W(f_n) → C_α`. By §3.2 and §4.5, after passing to a subsequence there are `y_n ∈ E` and `θ ∈ ℝ`
   such that `f_n(· + y_n) → e^{iθ}Q` in `H¹`. With `z_n = λ_ny_n`, the measures
   `|u(t_n, z_n + x)|² dx` converge to `M(Q)δ₀`.
2. *Finite variance.* Pass to a subsequence such that `z_n` converges or `|z_n| → ∞`. In the first
   case, translate so that the limit is `0`. Let `ψ ∈ C_c^∞` be nonnegative and equal to `|x|²` on
   `B(0, 1)`. Then `|∇ψ|² ≤ 2 sup‖∇²ψ‖ ψ`. Put `ψ_R = R²ψ(·/R)`, which satisfies this with the same
   constant, and `g_R(t) = ∫ψ_R|u(t)|²`. In both cases `g_R(t_n) → 0`. By Banica's inequality and
   the localized variance law of §1.6, `|g_R′| ≤ C(E(u)g_R)^{1/2}` with `C` independent of `R`. So
   for `ε > 0` the derivative of `(g_R + ε)^{1/2}` is at most `½CE(u)^{1/2}` in absolute value.
   Integrate from `t` to `t_n`, and let `n → ∞` and `ε → 0`. This gives `g_R(t) ≲ E(u)(T − t)²`. As
   `R → ∞`, `V(u(t)) ≲ E(u)(T − t)²` for every `t ∈ [0, T)`. At `t = t_n` this excludes `|z_n| → ∞`.
3. *The pseudo-conformal identity.* By §1.6, `V(u(t))` is a polynomial in `t` with second derivative
   `16E(u)`. It follows that `V(u(t)) = 8t²E(e^{i|x|²/(4t)}u(0))` for `0 < t < T`. As `t → T`, the
   left side tends to `0`, so `E(e^{i|x|²/(4T)}u(0)) = 0`. This function has the mass of `Q`, so it
   equals `e^{iγ}λ^{d/2}Q(λ(x − y))` for some `γ ∈ ℝ`, `λ > 0` and `y ∈ E`. Hence `u(0)` is the
   value at `t = 0` of the function of §8.2 with `r = λT`, `x₀ = y/T`, `θ = γ − r²/T`, and `x₁ = 0`
   before the translation of step 2. By the uniqueness in §1.6, the two solutions agree on `[0, T)`.
   In the corresponding step of Raphaël (p. 293), the factor `1/8` must be `1/(8T²)`.

Route for the last statement: suppose that `T = T_max(u₀) < ∞`. By the blow-up alternative and
Merle's theorem, the solution from `u₀` is one of the functions of §8.2. They are solutions for all
`t < T`, so by time reversal `T_max(conj(u₀)) = ∞`. Cazenave, Remark 6.7.6, p. 208, draws the same
conclusion. It contradicts the statement in parentheses in Cazenave, Remark 6.6.2, p. 196, on data
of mass exactly `M(Q)`.

**Checks.**

- Banica's inequality is sharp. For `f = e^{iψ}Q`, `Im(f̄∇f) = Q²∇ψ` and
  `E(f) = ½∫|∇ψ|²Q²`, and both sides equal `∫|∇ψ|²Q²`.
- The left side of Banica's inequality is not squared. Replacing `ψ` by `cψ` with `c > 0` multiplies
  both sides by `c`, but it would multiply a squared left side by `c²`.
- The bound on the mass is needed in Banica's inequality. Let `f = ce^{i⟨v, x⟩}Q` with `c > 1` and
  `|v|²M(Q) = (c^α − 1)D(Q)`, and let `ψ = ⟨v, x⟩`. Then `E(f) = 0`, but the left side is
  `c²|v|²M(Q) > 0`.
- Step 3: the polynomial is `V(u(0)) + 4t∫x · Im(ū(0)∇u(0)) + 8t²E(u)`. The expansion above with
  `s = 1` and `ψ = |x|²/(4t)` gives the same for `8t²E(e^{i|x|²/(4t)}u(0))`. For the solutions of
  §8.2 with `x₁ = 0`, the identity gives `E(e^{i|x|²/(4t)}u(0)) = E(u)(T − t)²/t²`, which tends to
  `0` as `t → T`.

*Needs:* §1.6, §3.2, §3.3, §4.5 and §8.2; NonlinearSchrodingerEquations §2.1 and §5.1, and its
Conventions (time reversal).

### Examples

The acceptance examples of this layer are the threshold `√3π/2` for `d = 1`, the velocity
`−(x − x₁)/(T − t)` with the energy `‖|x|Q‖₂²/8`, the optimality of the constant in §8.3, and the
functions `e^{iψ}Q` and `ce^{i⟨v, x⟩}Q` in Banica's inequality.

### Dependencies

Layers 1–4, and §7.2; NonlinearSchrodingerEquations §2.1, §2.3, §3.4, §5.1, §9.1 and §9.2, and its
Conventions.

## Layer 9: standing waves of the Klein–Gordon equation

In this layer `ω` is real, and `c = 1 − ω²` when `|ω| < 1`. §9.3 and §9.4 assume `d ≥ 2`, as
SemilinearWaveEquations §2.1 and §3.1 do.

### 9.1 Charge and standing waves

Prove the following.
- **Conservation of charge** (`charge_eq_of_isKleinGordonSolution`). Every solution of `(NLKG)` on
  `[0, T)` satisfies `𝓠(u(t), v(t)) = 𝓠(u(0), v(0))` for `t ∈ [0, T)`, for every `d ≥ 1`.
- **The Lyapunov identity.** `𝓔(f, g) − ω𝓠(f, g) = S_{1−ω²}(f) + ½‖g − iωf‖₂²` for
  `(f, g) ∈ H¹ × L²`.
- **Standing waves** (`isKleinGordonSolution_standingWave_iff`). For `φ ∈ H¹`, the pair
  `(e^{iωt}φ, iωe^{iωt}φ)` solves `(NLKG)` on every `[0, T)` exactly when `φ` solves `(S_{1−ω²})`.
  So there is a standing wave with `φ ≠ 0` exactly when `|ω| < 1`. Along it `𝓠 = ωM(φ)` and
  `𝓔 − ω𝓠 = S_c(φ)`.

See Ohta–Todorova, *SIAM J. Math. Anal.* 38 (2007), (1.5)–(1.6), p. 1913, for the energy and the
charge, which they state are conserved by the solutions of Ginibre and Velo, and (2.13), p. 1919,
for the identity; and Shatah, *Comm. Math. Phys.* 91 (1983), Definition 1.1, p. 315, whose `J_ω` is
`S_{1−ω²}` for the power nonlinearity.

Route (own):
- *Charge.* By §1.5, `f ↦ |f|^α f` is continuous from `H¹` into `L^{(α+2)′} ⊆ H⁻¹`, so
  `s ↦ Δu(s) − u(s) + |u(s)|^α u(s)` is continuous into `H⁻¹`. Since Schwartz functions are dense in
  `H¹`, the weak formulation of SemilinearWaveEquations §1.1 gives `v ∈ C¹([0, T); H⁻¹)` with this
  derivative, as in §1.6. Since `u ∈ C¹([0, T); L²)` and `u` is continuous into `H¹`, the function
  `t ↦ ∫ū(t)v(t)` is differentiable, with derivative `‖v‖₂² − D(u) − M(u) + N(u)`. This is real, so
  the charge is constant.
- *Identity.* `‖g − iωf‖₂² = ‖g‖₂² − 2ω𝓠(f, g) + ω²M(f)`, and `𝓔(f, g) = ½‖g‖₂² + S₁(f)`.
- *Standing waves.* Insert the pair into the weak formulation. The frequency is `1 − ω²` because
  `∂ₜ²e^{iωt} = −ω²e^{iωt}`. For `d ≥ 3` the space-time condition holds, because `φ ∈ L^r` for
  `2 ≤ r < ∞` by §2.1. By §2.2 there is no bound state of frequency `c ≤ 0`, and `Q_c` exists for
  `c > 0` by §4.5.

**Checks.**

- The sign of the charge. Along a standing wave, `𝓠 = Im∫φ̄ · iωφ = ωM(φ)`. With `Im∫fḡ` instead,
  the sign would change, and the formula `𝔞′(ω) = −𝓠(Φ_ω)` of §9.2 would fail. Ohta–Todorova's (1.6)
  is `Im∫ūv`.
- `d = 1`, `α = 2`: `Q_c = (2c)^{1/2} sech(c^{1/2}x)` (§2.3), so `(e^{iωt}Q_c, iωe^{iωt}Q_c)` is a
  standing wave, with charge `ωM(Q_c) = 4ω(1 − ω²)^{1/2}`.

*Needs:* §1.5, §1.6, §2.1, §2.2 and §4.5, and §2.3 for the Check; SemilinearWaveEquations §1.1 and
its Conventions; PDE §1.2 (the density of test functions).

### 9.2 The action of the standing waves and the second variation

Let `|ω| < 1`. Put `𝔞(ω) = 𝓔(Φ_ω) − ω𝓠(Φ_ω) = S_c(Q_c)` and `q = k/(2α)`. Prove the following.
- **The function `𝔞`.** `𝔞(ω) = (α/k)M(Q)c^q`, `𝔞′(ω) = −ωM(Q_c) = −𝓠(Φ_ω)` and
  `𝔞″(ω) = M(Q)c^{q−2}((2q − 1)ω² − 1)`. If `dα < 4`, then `ω_c < 1`, `𝔞″(ω) > 0` exactly when
  `ω_c < |ω| < 1`, and `𝔞″(±ω_c) = 0`. If `dα ≥ 4`, then `𝔞″ < 0` on `(−1, 1)`.
- **The second variation.** For `w = (f, g) ∈ H¹ × L²` write `f = a + ib` with `a` and `b` real, and
  `η = g − iωf`. Then `(𝓔 − ω𝓠)(Φ_ω + w) = 𝔞(ω) + ½B(w, w) + o(‖w‖²_{H¹×L²})` with
  `B(w, w) = ⟨L₊a, a⟩ + ⟨L₋b, b⟩ + ‖η‖₂²`, where `L₊` and `L₋` are the operators of §5.1 for the
  frequency `c`. The derivative of the charge at `Φ_ω` is `ℓ(w) = 2ω∫aQ_c + ∫Q_c Im η`. The radical
  of `B` is spanned by the tangent vectors `(iQ_c, −ωQ_c)` and `(∂_jQ_c, iω∂_jQ_c)` of the orbit of
  `Φ_ω`. The derivative `h = ∂_ωΦ_ω` has `a = −2ω∂_cQ_c`, `b = 0` and `η = iQ_c`, and it satisfies
  `B(h, ·) = ℓ` and `B(h, h) = −𝔞″(ω)`.
- **Coercivity.** If `𝔞″(ω) > 0`, there is `ε₁ > 0` with `B(w, w) ≥ ε₁‖w‖²_{H¹×L²}` for every `w`
  with `ℓ(w) = 0` that is orthogonal in `H¹ × L²` to the tangent vectors of the orbit.

See Shatah 1983, (4.6)–(4.7), p. 325; Shatah–Strauss, pp. 184–185; and Ohta–Todorova, (1.7),
p. 1913, for `ω_c`. Grillakis–Shatah–Strauss, Section 6 B, p. 188, state that the ground states
of the Klein–Gordon equation satisfy their Assumptions 1–3, citing Shatah–Strauss for the third.
Their Assumption 3, p. 167, holds only in radial functions, since otherwise the tangent vectors of
the translations lie in the kernel. Their abstract theorems allow an indefinite charge.

Route: by §2.2, `S_c(Q_c) = (αc/k)M(Q_c)`, and by §4.5, `M(Q_c) = c^{2/α−d/2}M(Q)`, where
`1 + 2/α − d/2 = q`. Differentiate, with `dc/dω = −2ω`. Here `2q − 1 = (4 − (d − 1)α)/α`, so
`(2q − 1)ω² > 1` exactly when `(4 − (d − 1)α)ω² > α`. For the second variation, the identity of §9.1
writes `𝓔 − ω𝓠` as `S_c(f) + ½‖g − iωf‖₂²`. The second part vanishes at `Φ_ω` and is quadratic in
`w`, and the first is §5.1. Also `𝓠(Φ_ω + w) = 𝓠(Φ_ω) + ℓ(w) + 𝓠(w)`. In the variables `(a, b, η)`
the radical is `ker L₊ × ker L₋ × {0}`, which §5.2 and §5.4 give. Since `∂_ωQ_c = −2ω∂_cQ_c` and
`L₊∂_cQ_c = −Q_c` (§5.1), `B(h, w) = 2ω⟨Q_c, a⟩ + ⟨Q_c, Im η⟩` and
`B(h, h) = −2ω²(d/dc)M(Q_c) + M(Q_c) = −𝔞″(ω)`. For coercivity (own; the sources are radial), the
form, `ℓ` and the orthogonality conditions split into a part in `(a, Im η)` and a part in
`(b, Re η)`. On the first, apply the lemma of §5.5 with `e = (χ, 0)` for the eigenfunction `χ` of
§5.3, and with `h`. The radical of this part is spanned by the `(∂_jQ_c, 0)`, and `B(h, h) < 0`. The
second part is nonnegative by §5.2, and its radical is spanned by `(Q_c, 0)`, on which the
orthogonality condition does not vanish. The compactness argument of §5.5, with its other
conditions, gives `ε₁`.

**Checks.**

- `d = 1`, `α = 2`: `k = 6`, `q = 3/2` and `M(Q) = 4`. So `𝔞(ω) = (4/3)c^{3/2}`,
  `𝔞′(ω) = −4ωc^{1/2} = −ωM(Q_c)` and `𝔞″(ω) = 4c^{−1/2}(2ω² − 1)`, and `ω_c² = 1/2`, which is
  `α/(4 − (d − 1)α)`.
- Shatah's `d(ω) = (1 − ω²)^a d(0)` (Shatah 1983, (4.6)) is `𝔞(ω)`, with
  `a = (4 − (n − 2)(p − 1))/(2(p − 1))`, which is `q` for `p = α + 1` and `n = d`, and
  `2a d(0) = M(Q)`. So Shatah's (4.7) is the formula above. Shatah–Strauss's exponent
  `a = 4/(p − 1) − n + 2` (p. 184) is `2q`, and their `ω_c = (a − 1)^{−1/2}` is the `ω_c` of the
  Conventions.
- The tangent vector `(iQ_c, −ωQ_c)` has `a = 0`, `b = Q_c` and `η = −ωQ_c − iω(iQ_c) = 0`, so `B`
  vanishes on it by §5.2.
- The abstract theorem of §6.2 does not apply, although `𝔞` is its function for these `𝓔` and `𝓠`.
  It needs `𝓠 = ½‖·‖_H²`, but `𝓠(f, if) = M(f)` and `𝓠(f, −if) = −M(f)`.

*Needs:* §2.2, §4.5, §§5.1–5.5 and §9.1, and §2.3 for the Check; Tau Ceti's weak compactness;
VariationalMethods §1.1.

### 9.3 Orbital stability

Let `d ≥ 2`. The orbit of a standing wave `(e^{iωt}φ, iωe^{iωt}φ)` is the set of the
`(e^{iθ}φ(· − y), iωe^{iθ}φ(· − y))` with `θ ∈ ℝ` and `y ∈ E`. It is **stable** if for every `ε > 0`
there is `δ > 0` such that, if `(f, g) ∈ H¹ × L²` lies within distance `δ` of the orbit, then the
maximal solution of SemilinearWaveEquations §2.1 with data `(f, g)` is global, and every solution
with these data stays within distance `ε` of the orbit for all `t ≥ 0`. Otherwise it is
**unstable**. This is the stability of §6.4 of the orbit, with `𝕋 = [0, ∞)`, `X₀ = X = H¹ × L²`
and `dist₀ = dist` its distance; by the uniqueness of SemilinearWaveEquations §2.1, some solution
on `[0, ∞)` starts at `(f, g)` exactly when the maximal solution is global. Let `dα < 4` and
`ω_c < |ω| < 1`, and let `𝒪` be the orbit of `Φ_ω`. Prove that `𝒪` is stable
(`exists_energyDistSq_orbit_lt_of_lt_mul_sq`).

See Shatah 1983, Theorem 3.1, p. 324, and Theorem 4.1, p. 324, proved on p. 325. Shatah works in
radial functions for `n ≥ 3` (pp. 313–314), with weak solutions that satisfy the energy inequality
(Section 3, p. 322). Shatah's Remark 1.1, p. 318, sketches the nonradial case by
concentration-compactness. The proof of Theorem 4.1 says that `ω² > 1` is needed for a solution,
where `ω² < 1` is meant. Ohta–Todorova, p. 1913, state the theorem in `H¹ × L²` modulo phases and
translations, and attribute it to Shatah. Grillakis–Shatah–Strauss, Section 6 B, p. 188, state that
it follows from their abstract theorems, in radial functions; for stability these are their
Theorem 3.5 with Theorems 3.3–3.4, pp. 170–172.

Route (own; it covers `d = 2` and nonradial data), as in §6.2 and §6.3, with §9.2 in place of §5.5:
1. *The Lyapunov estimate.* There are `ε₀, ε₂ > 0` such that `(𝓔 − ω𝓠)(w) − 𝔞(ω) ≥ ε₂ dist(w, 𝒪)²`
   for every `w ∈ H¹ × L²` with `𝓠(w) = 𝓠(Φ_ω)` and `dist(w, 𝒪) < ε₀`. As in §4.5, some phase and
   translation of `w` is nearest to `Φ_ω`. Their difference `z` is orthogonal to the tangent vectors
   of `𝒪`, and `ℓ(z) = −𝓠(z)`. Since `ℓ(h) ≠ 0` and `ℓ` vanishes on the tangent vectors, some `p`
   orthogonal to them has `ℓ(p) = 1`. Apply §9.2 to `z − ℓ(z)p`, and use Taylor's formula with §1.5.
2. *The charge.* Since `|ω| > ω_c > 0`, `𝓠(Φ_ω) = ωM(Q_c) ≠ 0`, and near `𝒪` the charge has the sign
   of `𝓠(Φ_ω)`. For a solution `(u, v)` with data `(f, g)` near `𝒪`, put
   `σ = (𝓠(Φ_ω)/𝓠(f, g))^{1/2}`. By §9.1, `σ(u(t), v(t))` has the charge of `Φ_ω`. By
   SemilinearWaveEquations §3.1 and §9.1, `𝓔 − ω𝓠` is constant along `(u, v)`. It is Lipschitz on a
   ball around `Φ_ω`, and by invariance with the same constant on the balls of the same radius
   around `𝒪`. As in step 3 of §6.2, step 1 bounds `dist(σ(u(t), v(t)), 𝒪)`, and hence
   `dist((u(t), v(t)), 𝒪)`, as long as the solution stays near `𝒪`. By continuity in `t`, it does.
3. *Global existence.* Near `𝒪` the norm in `H¹ × L²` is bounded. So the blow-up alternative of
   SemilinearWaveEquations §2.1 gives `T_max = ∞`, and by its uniqueness every solution with the
   same data is a restriction of the maximal one.

**Checks.**

- `d = 3`, `α = 1`: `ω_c² = 1/(4 − 2) = 1/2`, which is Shatah's bound `(p − 1)/(4 − (n − 1)(p − 1))`
  for `p = 2` and `n = 3`.
- The phase cannot be prescribed. For `ω′ ≠ ω` close to `ω`, `Φ_{ω′}` is close to `Φ_ω`. At
  `t = π/|ω′ − ω|` the first component of its standing wave is `−e^{iωt}Q_{c′}` with `c′ = 1 − ω′²`.
  Its `L²` distance to every translate of `e^{iωt}Q_c` is at least `‖Q_{c′}‖₂`, as in §6.1.
- Step 2 needs `ω ≠ 0`. At `ω = 0`, `𝔞″(0) = −M(Q) < 0`, and §9.4 gives instability.

*Needs:* §1.5, §4.5, §5.5, §6.2, §6.3, §6.4, §9.1 and §9.2, and §6.1 for the Check;
SemilinearWaveEquations §1.1, §2.1 and §3.1.

### 9.4 Strong instability

Let `d ≥ 2` and `|ω| < 1`. A standing wave `(e^{iωt}φ, iωe^{iωt}φ)` is **strongly unstable** when
every neighbourhood of `(φ, iωφ)` in `H¹ × L²` contains data from which no global solution is
bounded in `H¹ × L²`: either `T_max < ∞`, or the solution is global and unbounded. Prove the
following.
- **Ground states** (`exists_lt_energyDistSq_of_mul_sq_le`). If `𝔞″(ω) ≤ 0`, that is if `dα ≥ 4`, or
  if `dα < 4` and `|ω| ≤ ω_c`, then the standing wave of every ground state `φ` of frequency `c` is
  strongly unstable: for every `λ > 1`, no global solution with the data `λ(φ, iωφ)` is bounded.
- **Radial bound states at `±ω_c`** (`exists_lt_energyDistSq_of_isNLSBoundState`). If `dα < 4` and
  `|ω| = ω_c`, the same holds for every radial bound state `φ` of frequency `c`, with the same data.
- **Orbital instability.** The orbit of a strongly unstable standing wave is unstable (§9.3). A
  solution that stays within distance `1` of the orbit is bounded, so it is global by
  SemilinearWaveEquations §2.1.

With §9.3, the orbit of the ground state is stable exactly when `𝔞″(ω) > 0`.

See Ohta–Todorova, Definitions 1–2, p. 1913, and Theorem 1, p. 1914. For the second statement see
their Theorem 4, p. 1915, whose proof on pp. 1923–1924 proves strong instability before it applies
their Lemma 2. Their Lemma 2, Corollary 3 and Theorem A, p. 1914, upgrade strong instability to
blow-up in finite time with a bound for global solutions from another paper, which no roadmap
supplies. For radial perturbations, Shatah–Strauss, Theorem 16, p. 183, prove orbital instability
when `𝔞″(ω) < 0`, with the power case on pp. 184–185; and Shatah, *Trans. Amer. Math. Soc.* 290
(1985), Theorem 2.3, p. 707, proves strong instability for `ω = 0` and `d ≥ 3`.

Route (Ohta–Todorova, Section 2): put `κ = 4/α − d`, which is Ohta–Todorova's `α`. Then
`κ + 2 = k/α`, and for `dα < 4`, `κ > 0` and `κ + 1 = ω_c^{−2}`. The equation is invariant under
translations and phases, so a ground state may be taken to be `Q_c` (§4.5). Let `Φ = (φ, iωφ)` and
`λ > 1`. The data `λΦ` are radial, so the solution is radial, by the uniqueness of
SemilinearWaveEquations §2.1. Suppose that it is global and bounded in `H¹ × L²`.
1. *Localized virial identities* (Ohta–Todorova, Lemma 8, p. 1918, with the weights `Ψ_m` and `Θ_m`
   of Lemma 7, p. 1917, where `Θ_m` is their `Φ_m`). For radial solutions,
   `I¹_m(t) = 2Re∫Ψ_m ∂_r u ∂ₜū + Re∫Θ_m u ∂ₜū` and `I²_m(t) = I¹_m(t) + κRe∫u ∂ₜū` satisfy
   `−(d/dt)I¹_m ≤ 2K(u) + ρ_m` and `−(d/dt)I²_m ≤ 𝒦(u, v) + ρ_m`. Here
   `ρ_m = (dα/(α + 2))∫_{|x|≥m}|u|^{α+2} + C₀m^{−2}M(u)` with `C₀` independent of `m`, and
   `𝒦(u, v) = −κ‖v‖₂² + κM(u) + (κ + 2)(D(u) − (2/(α + 2))N(u))`, which equals
   `−2(κ + 1)‖v − iωu‖₂² + 2(κ + 2)(𝓔 − ω𝓠)(u, v) − 2κω𝓠(u, v) − 2(1 − (κ + 1)ω²)M(u)` (their
   (1.17)–(1.18), p. 1916). For bounded radial solutions, Strauss's lemma (§1.1) makes `ρ_m`
   uniformly small for large `m`, while `|I¹_m|` and `|I²_m|` are at most a multiple of
   `m‖u(t)‖_{H¹}‖v(t)‖₂` and stay bounded. Ohta–Todorova compute formally. Own step: prove the
   inequalities in integrated form for the solutions of SemilinearWaveEquations §2.1. Let `h_j` be
   radial mollifiers (PDE §1.2). Prove, by the contraction argument of SemilinearWaveEquations §2.1,
   with the estimates it uses and with constants independent of `j`, that for `t < T_max` the
   equation `∂ₜ²w − Δw + w = h_j ∗ (|h_j ∗ w|^α h_j ∗ w)` with the data `(h_j ∗ u(0), h_j ∗ v(0))`
   has a solution `(u_j, v_j)` on `[0, t]` for large `j`, that it is smooth in `x` and radial, and
   that it tends to `(u, v)` in `C([0, t]; H¹ × L²)`, and so in `C([0, t]; L^{α+2})`. For
   `(u_j, v_j)` the formal computation holds, with the nonlinear terms taken at `h_j ∗ u_j`, up to
   the commutators of `h_j ∗` with `X · ∇`, where `X = Ψ_m x/|x|` is Lipschitz by Lemma 7, and with
   the multiplication by `Θ_m`. Own lemma (Friedrichs): these commutators are bounded on `L^{α+2}`
   uniformly in `j` and tend to `0` strongly. So every term converges, and the inequalities pass to
   the limit.
2. *`dα ≥ 4`* (Lemmas 9–10, pp. 1919–1920). By §3.4 (d), and for `dα = 4` by the second Check of
   §3.3, `S_c ≥ S_c(Q_c)` on `{f ≠ 0 : K(f) = 0}`. If `K(f) < 0`, then `K(sf) = 0` for some
   `s ∈ (0, 1)`. Since `S_c − (2/(dα))K = (½ − 2/(dα))D + (c/2)M` increases along `s ↦ sf`, this
   gives `S_c(f) − (2/(dα))K(f) > S_c(Q_c)`. The region `{𝓔 − ω𝓠 < S_c(Q_c), K < 0}` contains `λΦ`
   for `λ > 1`, because `s ↦ S_c(sφ)` has its maximum at `s = 1` by §2.2. It is invariant, by §9.1
   and SemilinearWaveEquations §3.1, and on it `−K(u(t)) > (dα/2)(S_c(Q_c) − (𝓔 − ω𝓠)(λΦ)) > 0`. So
   `I¹_m` increases at a positive rate, which contradicts its boundedness.
3. *`dα < 4` and `|ω| ≤ ω_c`* (Lemmas 11–12, pp. 1921–1923). Put
   `K⁰(f) = (κ + 2)D(f) + κcM(f) − (2(κ + 2)/(α + 2))N(f)`, twice the derivative of
   `S_c(s^{2/α}f(s·))` at `s = 1`. Prove that `cM(f)/(κ + 2) ≥ S_c(Q_c)` whenever `f ≠ 0` and
   `K⁰(f) = 0`. Own route, as in §3.4: by §3.3, `K⁰(f) = 0` gives
   `(κ + 2)D + κcM ≤ (2(κ + 2)/(α + 2))C_αD^{dα/4}M^{k/4}`. The weighted inequality of the means,
   with the weights `dα/4` and `1 − dα/4`, bounds the left side below by a multiple of
   `D^{dα/4}M^{1−dα/4}`. This bounds `M` below. `Q_c` attains the bound: `K⁰(Q_c) = 0`, `Q_c` is an
   optimizer (§3.4), and `D(Q_c) = (dα/k)cM(Q_c)` (§2.2) is the equality case of the means. Since
   `S_c(Q_c) = cM(Q_c)/(κ + 2)`, this is the claim. (Ohta–Todorova, Lemma 11 (ii), p. 1921, minimize
   with Schwarz symmetrization and the compactness of §1.1 instead.) As in step 2, the region
   `{𝓔 − ω𝓠 < S_c(Q_c), K⁰ < 0}` contains `λΦ` for `λ > 1` and is invariant, and on it
   `cM(u(t))/(κ + 2) > S_c(Q_c)`. Since `κ + 1 > 0` and `1 − (κ + 1)ω² ≥ 0`, the second form of `𝒦`
   and the conservation laws give `−𝒦(u(t)) ≥ 2δ`, with Ohta–Todorova's
   `δ = (κ + 2)(S_c(Q_c) − (𝓔 − ω𝓠)(λΦ)) + κω²(λ² − 1)M(Q_c) > 0` (p. 1923). So `I²_m` increases at
   a positive rate.
4. *Radial bound states at `±ω_c`* (the proof of Theorem 4, pp. 1923–1924). There
   `1 − (κ + 1)ω² = 0`, so the mass term of `𝒦` drops out, and no variational characterization is
   needed. By §2.2, `D + cM = N` and `N = (2(α + 2)c/k)M` for `φ`, and `ω²/c = 1/κ`. These give
   `(κ + 2)(𝓔 − ω𝓠)(λΦ) − κω𝓠(λΦ) = (k/(α(α + 2)))(λ² − λ^{α+2})N(φ)`, which is negative for
   `λ > 1`. So `I²_m` increases at a positive rate, as in step 3.

**Checks.**

- Ohta–Todorova's (1.18). Expand `‖v − iωu‖₂² = ‖v‖₂² − 2ω𝓠 + ω²M` (§9.1) and
  `𝓔 = ½‖v‖₂² + ½D + ½M − N/(α + 2)`. In the second form of `𝒦`, the coefficient of `‖v‖₂²` is
  `−2(κ + 1) + (κ + 2) = −κ`, that of `𝓠` is `4(κ + 1)ω − 2(κ + 2)ω − 2κω = 0`, and that of `M` is
  `−2(κ + 1)ω² + (κ + 2) − 2 + 2(κ + 1)ω² = κ`.
- Ohta–Todorova write on p. 1916 that `1 − (κ + 1)ω² > 0` if `|ω| > ω_c`. Since `κ + 1 = ω_c^{−2}`,
  it is positive exactly when `|ω| < ω_c`, which is what their proof on p. 1923 uses.
- Step 4: with `κ + 2 = k/α`, `κω_c² = c` and `S_c(λφ) = N(λ²/2 − λ^{α+2}/(α + 2))`,
  `(κ + 2)S_c(λφ) − κω_c𝓠(λΦ) = (k/α)N(λ²/2 − λ^{α+2}/(α + 2)) − λ²kN/(2(α + 2))`, which is
  `(kN/(α(α + 2)))(λ² − λ^{α+2})`.

*Needs:* §1.1, §2.2, §3.3, §3.4, §4.5 and §§9.1–9.3; SemilinearWaveEquations §1.1, §2.1 and §3.1;
PDE §1.2, §1.4, §7.2 and §8.3; DispersiveHarmonicAnalysis §1.2, §4.1 and §4.3 for `d ≥ 7`; Mathlib's
`Function.IsRadial`.

### Examples

The acceptance examples of this layer are the standing wave with `Q_c = (2c)^{1/2} sech(c^{1/2}x)`
and its charge, the function `𝔞` for `d = 1` and `α = 2` with `ω_c² = 1/2`, the indefinite charge of
§9.2, the threshold `ω_c² = 1/2` for `d = 3` and `α = 1`, and the computation of §9.4 at `±ω_c`.

### Dependencies

Layers 1–6; SemilinearWaveEquations §1.1, §2.1 and §3.1, and its Conventions; PDE §1.2, §1.4, §7.2
and §8.3; DispersiveHarmonicAnalysis §1.2, §4.1 and §4.3 (for `d ≥ 7`); VariationalMethods §1.1; Tau
Ceti's weak compactness; Mathlib's `Function.IsRadial`. §10.4 consumes §9.2 and §9.4.

## Layer 10: excited states

A bound state that is not a ground state is an **excited state**. This layer constructs infinitely
many radial bound states for `d ≥ 2`, and proves that the real radial bound states are linearly
unstable when the action along their scaling family has a negative second derivative in the
frequency. The genus and a minimax theorem on spheres come first.

### 10.1 The genus

Let `X` be a real normed space. The **genus** `γ(A) ∈ {0, 1, 2, …, ∞}` of `A ⊆ X` is the least
`n ≥ 0` for which some continuous `h : A → ℝⁿ` is odd and has no zero on `A`, and `∞` if there is
none (`genus`). Here odd means that `h(−x) = −h(x)` whenever `x` and `−x` are in `A`. So `γ(∅) = 0`,
and `γ(A) = ∞` when `0 ∈ A`. Let `A` and `A′` be closed subsets of `X` with `A = −A` and `A′ = −A′`.
Prove the following.
- **Odd maps.** If `Y` is a real normed space, `g : A → Y` is continuous and odd, and `g(A) ⊆ C`
  with `C = −C ⊆ Y`, then `γ(A) ≤ γ(C)`. So `γ` is monotone, and odd homeomorphisms preserve it.
- **Subadditivity.** `γ(A ∪ A′) ≤ γ(A) + γ(A′)`, and `γ(closure(A ∖ A′)) ≥ γ(A) − γ(A′)` if
  `γ(A′) < ∞`.
- **Compact sets.** If `A` is compact and `0 ∉ A`, then `γ(A) < ∞`, and
  `γ({x : dist(x, A) ≤ ρ}) = γ(A)` for some `ρ > 0`. A nonempty finite `A` with `0 ∉ A` has genus
  `1`, so a set of genus at least `2` that does not contain `0` is infinite.
- **Spheres** (`genus_sphere_inter`, `genus_sphere_inter_eq_top`). If `V ⊆ X` is a subspace of
  finite dimension `n` and `r > 0`, then `{x ∈ V : ‖x‖ = r}` has genus `n`. If `V` has infinite
  dimension, its spheres have genus `∞`.

See Rabinowitz, *Rocky Mountain J. Math.* 3 (1973), Section 3, p. 180, for the definition, after
Coffman and Krasnosel'skii; Lemma 3.1, p. 180, with its proof on p. 181 from Borsuk's theorem, for
sets that are oddly homeomorphic to spheres; and Lemma 3.5, pp. 181–182, for the properties.

Route:
- *Odd maps.* Compose.
- *Subadditivity.* An odd continuous map on a closed symmetric set extends to an odd continuous map
  on `X`: extend each coordinate by Tietze's theorem, and replace the extension `H` by
  `x ↦ (H(x) − H(−x))/2`. If `h₁` and `h₂` extend maps without zeros on `A` and on `A′`, then
  `(h₁, h₂)` has no zero on `A ∪ A′`. The second inequality follows, because
  `A ⊆ closure(A ∖ A′) ∪ A′`.
- *Compact sets.* Each `x ∈ A` is the centre of the open ball `U_x` of radius `‖x‖`, which does not
  meet `−U_x`. Cover `A` by finitely many of them, `U₁, …, U_m`. With `φ_i(x) = dist(x, X ∖ U_i)`,
  the map with coordinates `φ_i(x) − φ_i(−x)` is odd and continuous, and has no zero on `A`. Extend
  an odd map without zeros on `A` to `X` as above. By compactness it has no zero on
  `{dist(·, A) ≤ ρ}` for some `ρ > 0`, and monotonicity gives the equality. For a finite set, choose
  one point of each pair `±x` and send it to `1`.
- *Spheres.* A linear isomorphism `V → ℝⁿ` restricts to an odd map without zeros, so the genus is at
  most `n`. If an odd continuous map `h` from the sphere into `ℝ^m ∖ {0}` had `m < n`,
  TopologicalCombinatorics §4.1 (`borsuk_ulam`, for the normed space `V`) would give `x` with
  `h(−x) = h(x)`, so that `h(x) = 0`. For infinite dimension, use monotonicity.

**Checks.**

- The unit circle in `ℝ²` has genus `2`. An odd continuous map from it into `ℝ ∖ {0}` would take
  both signs on a connected set.
- `A = {e, −e}` with `e ≠ 0` has genus `1`. Its closed `ρ`-neighbourhood has genus `1` for
  `ρ < ‖e‖`, and genus `∞` for `ρ ≥ ‖e‖`, when it contains `0`.

*Needs:* TopologicalCombinatorics §4.1; Mathlib's Tietze extension theorem.

### 10.2 Even functionals on spheres

Let `X` be an infinite-dimensional separable real Hilbert space, and let `f : X → ℝ` be even and
continuously differentiable, with gradient `T`. Suppose that `f(0) = 0`, that `f(u) > 0` and
`T(u) ≠ 0` for `u ≠ 0`, and that `T` maps weakly convergent sequences to convergent sequences. Let
`r > 0`, let `S` be the sphere of radius `r`, and for `j ≥ 1` put
`c_j = sup{min_A f : A ⊆ S compact, A = −A, γ(A) ≥ j}` (`sphereMinimax`). Prove
(`critical_sphereMinimax_of_even`):
- `c_j > 0`, `c_j ≥ c_{j+1}` and `c_j → 0`;
- each `c_j` is a critical value of `f` on `S`: some `u ∈ S` has `f(u) = c_j` and `T(u) = νu`, with
  `ν = (T(u), u)/r²`;
- if `c_{i+1} = … = c_{i+p} = c₀` for some `i ≥ 0`, the set of these `u` with `f(u) = c₀` is compact
  and has genus at least `p`.

So `f` has infinitely many pairs `±u` of critical points on `S`.

See Rabinowitz, Theorem 5.1, p. 189, with (5.8), p. 190, Lemmas 5.9 and 5.12–5.13, pp. 190–192, the
step (D), pp. 192–193, and Lemma 5.20, p. 193. Rabinowitz assumes that `T` is compact and that `f`
is uniformly differentiable on bounded sets, and notes (p. 189) that these imply the condition on
weakly convergent sequences; the first Check gives the converse. Berestycki–Lions, *Nonlinear scalar
field equations, II*, Theorems 7 and 9, pp. 352 and 357, prove the corresponding statement for even
functionals on a reflexive space `Y` restricted to the unit sphere of a Hilbert space `H ⊇ Y`.

Route (Rabinowitz): let `(e_n)` be an orthonormal basis of `X`. On the sphere of `span{e₁, …, e_n}`,
`f` has the critical values `c_{n,j}` for `j ≤ n`, defined by the same formula (Theorem 4.1, p. 184,
proved on pp. 185–189 by a deformation along the gradient on the sphere). As `n → ∞`, `c_{n,j}`
increases to `c_j` (Lemma 5.9), by the neighbourhoods of compact sets in §10.1. Every set of genus
at least `j` meets the sphere of the orthogonal complement of `span{e₁, …, e_{j−1}}`, by §10.1. On
these spheres `f` tends uniformly to `0` as `j → ∞`, because `f` is weakly continuous and
`f(0) = 0`, so `c_j → 0` (Lemmas 5.12–5.13). The approximate critical points have weakly convergent
subsequences. Since `T` maps these to convergent sequences and `T(u) ≠ 0` for `u ≠ 0`, the limits
are critical points on `S` with the values `c_j` (step (D)). The multiplicity follows from §10.1 and
a deformation near the compact critical set (Lemma 5.20).

**Checks.**

- If `T` maps weakly convergent sequences to convergent ones, then `T` is uniformly continuous on
  bounded sets. Otherwise there are bounded `u_n` and `w_n` with `‖u_n − w_n‖ → 0` and
  `‖T(u_n) − T(w_n)‖ ≥ ε`, and along a subsequence both tend weakly to the same limit. So
  `f(u + v) − f(u) − (T(u), v) = ∫_0^1 (T(u + sv) − T(u), v) ds` is `o(‖v‖)` uniformly for `u` in
  bounded sets, which is Rabinowitz's uniform differentiability.
- On `ℓ²`, let `f(u) = Σ a_iu_i²` with `a_i > 0` decreasing strictly to `0`. Then
  `T(u) = (2a_iu_i)`, the critical points on the unit sphere are the `±e_i`, and `c_j = a_j`. The
  sphere of `span{e₁, …, e_j}` gives `c_j ≥ a_j`. Every set of genus at least `j` meets the sphere
  of the closed span of `e_j, e_{j+1}, …`, where `f ≤ a_j`, so `c_j ≤ a_j`.

*Needs:* §10.1; VariationalMethods §1.1 and Tau Ceti's weak compactness; Mathlib's gradient and
Hilbert bases.

### 10.3 Infinitely many radial bound states

Let `d ≥ 2` and `ω > 0`. Prove (`exists_isNLSBoundState_tendsto_action`) that there are real radial
bound states `φ_j` (`IsRealRadial`) of frequency `ω` with `S_ω(φ_j) → ∞`. By §4.5, all of them
except `±Q_ω` change sign.

See Berestycki–Lions II, Theorem 6, p. 348, for `d ≥ 3` and odd nonlinearities with the hypotheses
of their first part, where (7.3) says that the action tends to `∞`; and Strauss 1977, Theorem 4,
p. 161, under the standing assumption `n ≥ 3` (p. 150), for solutions with a prescribed value of
`(Lu, u)`. Berestycki and Lions conjecture that the `j`-th solution has exactly `j − 1` nodes
(Remark 9.2, p. 368, and their Section 10.2, p. 369).

Route (own for `d = 2`): let `X` be the space of real radial functions in `H¹`, with the inner
product `⟨u, w⟩_ω = ∫∇u · ∇w + ω∫uw`. It is a separable real Hilbert space of infinite dimension.
Let `f = N/(α + 2)` on `X`, which is even and continuously differentiable by §1.5, with `f(0) = 0`
and `f(u) > 0` for `u ≠ 0`. Its gradient `T` satisfies `⟨T(u), w⟩_ω = ∫|u|^α uw`, so
`⟨T(u), u⟩_ω = N(u)` and `T(u) ≠ 0` for `u ≠ 0`. Since `d ≥ 2`, weakly convergent sequences in `X`
converge in `L^{α+2}` by §1.1, and `u ↦ |u|^α u` is continuous from `L^{α+2}` into `L^{(α+2)′} ⊆ X*`
(§1.5). So `T` maps weakly convergent sequences to convergent sequences. §10.2 with `r = 1` gives
`u_j` with `‖u_j‖_ω = 1`, `f(u_j) = c_j → 0` and `T(u_j) = ν_ju_j`, where
`ν_j = N(u_j) = (α + 2)c_j`. Then `φ_j = ν_j^{−1/α}u_j` satisfies `⟨φ_j, w⟩_ω = ∫|φ_j|^α φ_jw` for
every `w ∈ X`, and `S_ω(φ_j) = (α/(2(α + 2)))‖φ_j‖²_ω = (α/(2(α + 2)))ν_j^{−2/α} → ∞`. For a
Schwartz function `w`, let `w̄` be the average of the `w ∘ R⁻¹` over the group
`G = unitary (E →L[ℝ] E)` with its Haar probability measure. Own steps: `G` is the group of the
linear isometries of `E`, it acts transitively on each sphere, and it is compact, since it is closed
and bounded in a space of finite dimension. So `w̄` is radial, by the left invariance of the
measure. The equation tested with `w ∘ R⁻¹` does not depend on `R`, because `φ_j` is radial. So it
holds for `w` because it holds for `w̄`, by taking real and imaginary parts.

**Checks.**

- `d ≥ 2` is needed. For `d = 1` every bound state of frequency `ω` is some `e^{iθ}Q_ω(· − y)`
  (§2.3), so there are no excited states, and the compactness of §1.1 fails.
- For a bound state, `D + ωM = N` (§2.2), so `S_ω = (α/(2(α + 2)))N`. For `d = 1`, `α = 2` and
  `ω = 1` this is `(1/4)(16/3) = 4/3`, as in the first Check of §3.4.

*Needs:* §1.1, §1.5, §4.5 and §10.2, and §2.2, §2.3 and §3.4 for the Checks; Mathlib's gradient,
`Function.IsRadial`, unitary elements and Haar measure.

### 10.4 Linear instability of radial bound states

Let `φ` be a real radial bound state of frequency `β > 0`. On the real radial functions in `L²`, let
`L₊ = −Δ + β − (α + 1)|φ|^α` and `L₋ = −Δ + β − |φ|^α`, with domain the real radial functions in
`H²`; `linearizedPairing` tests them against Schwartz functions. For a self-adjoint operator `A`
that is bounded below with essential spectrum in `(0, ∞)`, `n(A)` is the number of its negative
eigenvalues, with multiplicity. Prove the following.
- **The count.** The kernel of `L₋` is `ℝφ`, and `n(L₊) ≥ n(L₋) + 1`.
- **The Schrödinger equation** (`exists_pos_eigenvalue_linearized_nls`). Let `β = ω` and `dα > 4`.
  There are `λ > 0` and real radial `a, b ∈ H²`, not both `0`, with `λa = L₋b` and `λb = −L₊a`. So
  the linearization `∂ₜ(a, b) = (L₋b, −L₊a)` of `(NLS)` at `e^{iωt}φ` (§5.6) has the solution
  `e^{λt}(a, b)`.
- **The Klein–Gordon equation** (`exists_pos_eigenvalue_linearized_kleinGordon`). Let `|ω| < 1` with
  `(4 − (d − 1)α)ω² < α`, which is `𝔞″(ω) < 0` (§9.2), and let `β = c`. There are `λ > 0` and real
  radial `a, b ∈ H²`, not both `0`, with `λ²a − 2ωλb + L₊a = 0` and `λ²b + 2ωλa + L₋b = 0`. So the
  linearization of `(NLKG)` at `e^{iωt}φ`, for perturbations `e^{iωt}(a + ib)`, has the solution
  `e^{λt}(a, b)`.

For `d ≥ 2`, `dα < 4` and `ω = ±ω_c`, every radial bound state of frequency `c` is strongly unstable
for `(NLKG)`, by §9.4.

See Grillakis, *Comm. Pure Appl. Math.* 41 (1988): Theorem 1.2, p. 751, under (A1)–(A2), p. 750,
proved on pp. 752–756; Theorem 3.2, p. 757, for the Schrödinger equation; and Theorems 4.1–4.2,
p. 765, under the (A1)–(A2) of p. 764, and Theorem 5.2, p. 770, with (5.12)–(5.13), p. 771, for the
Klein–Gordon equation. Grillakis assumes on p. 757 that the bound states depend on the frequency in
a continuously differentiable way ((3.6)), and that they have the properties 1–5 listed there, among
them `n(L₋) = n` and `n(L₊) ≥ n + 1` for a bound state with `n` nodes. The scaling below gives the
first, and the count replaces the second. Grillakis's appendix, pp. 772–773, derives nonlinear
instability from linear instability without stating the hypotheses on the nonlinear part, so only
linear instability is stated here.

Route:
- *The count* (own). Let `b ∈ H¹` be real and radial with `L₋b = 0`. Since `|φ|^α` is bounded,
  `b ∈ L^p_loc` for every `p < ∞` (for `d ≥ 3` by the Brezis–Kato theorem of §2.4), so the local
  regularity of §2.1 gives `b ∈ W^{2,p}_loc`, and `b` is `C¹`. In the radial variable `b` solves a
  linear equation, so it is `C²` on `(0, ∞)`, and at `0` by the integral form of §4.3, with
  `b′(0) = 0`. As in the route of §4.3, it is determined by `b(0)`. After scaling to frequency `1`,
  §4.3 shows that `φ(0) ≠ 0`, so `b` is a multiple of `φ`. Let `V` be the span of the eigenfunctions
  of `L₋` with eigenvalues at most `0`, of dimension `n(L₋) + 1`. For `f ∈ V`,
  `⟨L₊f, f⟩ = ⟨L₋f, f⟩ − α∫|φ|^α f² ≤ −α∫|φ|^α f²`. In the radial variable the zeros of `φ` in
  `(0, ∞)` are isolated, since at a double zero `φ` would vanish by Mathlib's uniqueness theorem for
  ordinary differential equations. So `{φ = 0}` is a null set, and `⟨L₊f, f⟩ < 0` for `f ∈ V ∖ {0}`.
  The min–max principle of SchrodingerOperatorsAndSpectralTypes §1.6 gives `n(L₊) ≥ n(L₋) + 1`.
- *A lemma.* Let `B` be a symmetric form on a real vector space that is negative definite on a
  subspace `W` of dimension `m`, and let `B(h, h) > 0`. Then `B` is negative definite on a subspace
  of dimension `m` of `ker B(h, ·)`, the image of `W` under `f ↦ f − (B(h, f)/B(h, h))h`. This map
  changes `B(f, f)` by `−B(h, f)²/B(h, h)`, and it is injective on `W`. This complements §5.5.
- *Scaling* (own). `φ_s = (s/β)^{1/α}φ((s/β)^{1/2}·)` is a real radial bound state of frequency `s`,
  with `M(φ_s) = (s/β)^{2/α−d/2}M(φ)`. Since `φ` decays exponentially with its derivatives (§2.1),
  `h = ∂_sφ_s` at `s = β` lies in `H²`, and differentiating the equation gives `L₊h = −φ`, as in
  §5.1.
- *Schrödinger.* `⟨L₊h, h⟩ = −⟨φ, h⟩ = −½(d/ds)M(φ_s)` at `s = β`, which is positive when `dα > 4`.
  Since `⟨L₊h, ·⟩ = −⟨φ, ·⟩`, the lemma shows that the compression `R` of `L₊` to the orthogonal
  complement of `φ` has `n(R) ≥ n(L₊) ≥ n(L₋) + 1`. Grillakis's Theorem 1.2, with `𝓛 = L₊`, `𝓜 = L₋`
  and `H = −Δ + ω`, gives a pair `±λ` of real eigenvalues. Grillakis's (A2) holds because `|φ|^α` is
  bounded and tends to `0` at infinity (§2.1).
- *Klein–Gordon.* Use the form `B(a, η) = ⟨L₊a, a⟩ + ‖η‖₂²` on real radial `H¹ × L²`, the block of
  §9.2 in the variables `a` and `Im η`, and `h = (−2ω∂_sφ_s, φ)` at `s = c`. Then
  `B(h, ·) = 2ω⟨φ, a⟩ + ⟨φ, η⟩` is the linearized charge. The computation of §9.2 with `M(φ_s)` in
  place of `M(Q_s)` gives `B(h, h) = −(M(φ)/M(Q_c))𝔞″(ω) > 0`. On `ker B(h, ·)`, the least value of
  `‖η‖₂²` for a given `a` is `4ω²⟨a, φ⟩²/M(φ)`. So the lemma gives
  `n(L₊ + 4ω²P_φ) = n(L₊) ≥ n(L₋) + 1`, where `P_φ` is the orthogonal projection onto `ℝφ`.
  Grillakis's Theorem 4.2, with `R = L₊` and `S = L₋`, whose (A1)–(A2) hold as for the Schrödinger
  equation, then gives a pair `±λ` of real eigenvalues of the linearized operator, and an
  eigenfunction for `λ > 0` gives `(a, b)`.

**Checks.**

- The linearizations. Inserting `e^{iωt}(φ + a + ib)` into `(NLKG)` and keeping the terms of first
  order gives `∂ₜ²a − 2ω∂ₜb + L₊a = 0` and `∂ₜ²b + 2ω∂ₜa + L₋b = 0` with `β = 1 − ω²`. The factor
  `e^{iωt}` turns `∂ₜ²` into `∂ₜ² + 2iω∂ₜ − ω²`, and the derivative of `z ↦ |z|^α z` at a real `φ`
  is `(α + 1)|φ|^α` in real directions and `|φ|^α` in imaginary ones.
- For a ground state, `n(L₋) = 0` and `n(L₊) = 1` (§§5.2–5.3), so the count is an equality.
- The lemma needs `B(h, h) > 0`. For `B((a, b), (a, b)) = −a² + b²` and `h = (1, 0)`, `B` is
  negative on `ℝh` but not on `ker B(h, ·) = ℝ(0, 1)`.

*Needs:* §2.1, §2.4, §4.3, §5.1, §§5.5–5.6, §9.2 and §9.4, and §§5.2–5.3 for the Check;
SchrodingerOperatorsAndSpectralTypes §1.6 and §4.4; Mathlib's `Function.IsRadial` and uniqueness
theorem for ordinary differential equations.

### Examples

The acceptance examples of this layer are the circle and the pair `{±e}` of §10.1, the quadratic
functional on `ℓ²` of §10.2, the case `d = 1` of §10.3, and the linearizations and the planar form
of §10.4.

### Dependencies

Layers 1–5 and 9; TopologicalCombinatorics §4.1; SchrodingerOperatorsAndSpectralTypes §1.6 and §4.4;
VariationalMethods §1.1; Tau Ceti's weak compactness; Mathlib's Tietze extension theorem, gradient,
Hilbert bases, `Function.IsRadial`, unitary elements, Haar measure and uniqueness theorem for
ordinary differential equations.

## Downstream consumers

- The theory of log-log blow-up at the mass-critical power uses the sharp inequality of §3.3, the
  coercivity of §5.5, the generalized kernel of §5.6 and the localized variance law of §1.6.
- The asymptotic stability of solitary waves combines the spectral results of Layer 5 with
  dispersive estimates for `−Δ + V`.
- The scattering theory of the focusing equation below the ground state uses §3.3–§3.4 and the
  invariant regions of §7.1, and §8.1 at the mass-critical power.
- Bounds for the lowest eigenvalue of `−Δ + V` in terms of an `Lᵖ` norm of `V` use the sharp
  inequality and its optimizers (§3.3, §4.5).
- Bifurcation and stability problems for nonlinear Schrödinger equations with potentials start from
  the uniqueness and nondegeneracy of `Q_ω` (§4.5, §5.4).
- The stability of the standing waves of the Klein–Gordon–Zakharov system and of coupled
  Klein–Gordon equations starts from the charge, the function `𝔞` and the second variation of
  §§9.1–9.2.
- Multiplicity theorems for other even functionals use the genus and the minimax theorem on spheres
  of §§10.1–10.2.

## Scope and ownership

This roadmap owns:
- for sequences bounded in `H¹(E)`: Strauss's radial lemma and compactness theorem, the Brezis–Lieb
  lemma, vanishing and nonvanishing, and concentration-compactness; and the `C²` regularity of the
  functionals of §1.5;
- the properties in §1.6 of solutions that are continuous into `H¹`: the equation in `H⁻¹`, the
  localized variance law and the variance at the initial time;
- the local regularity theorem of §2.1 and the Brezis–Kato theorem; the regularity, decay,
  positivity and Pohozaev identity of the solutions of `−Δφ + ωφ = |φ|^α φ`; the classification for
  `d = 1`; the Berestycki–Lions theorem; the mass bound and the threshold for two competing powers
  (§2.5); and the extension to nonnegative functions in `H¹` of the
  rearrangement inequality for gradients;
- the sharp Gagliardo–Nirenberg inequality on `H¹` with its optimizers, and the variational
  characterizations of ground states;
- moving planes for positive bound states, the radial initial value problem, and the uniqueness of
  the positive radial solution;
- the ground-state substitution of §5.2, and the spectrum, kernel, coercivity and generalized
  kernel of `L₊` and `L₋`;
- the stability of a set for a general evolution equation, with possibly nonunique or local
  solutions, admissible data and two distances, with its Lipschitz form and its form with
  comparison solutions (§6.4), its derivation from a conserved and a nonincreasing quantity (§6.5),
  and strict subadditivity from the energy per unit mass (§6.6);
- orbital stability (Cazenave–Lions, the abstract theorem and the Lyapunov estimate), the invariant
  regions, the lower bound on the blow-up rate, instability by blow-up and the abstract
  instability theorem;
- at the mass-critical power: the mass threshold, the minimal-mass solutions, mass concentration,
  Banica's inequality and Merle's theorem;
- for the Klein–Gordon equation: the charge and its conservation, the standing waves, the function
  `𝔞` and the second variation, orbital stability, and strong instability;
- the genus, the minimax theorem for even functionals on spheres, infinitely many radial bound
  states, and the linear instability of real radial bound states.

The neighbouring roadmaps own the following. Nothing of it is restated here, except that
`Suggested.lean` repeats the definitions of NonlinearSchrodingerEquations and
SemilinearWaveEquations that its statements need.
- **NonlinearSchrodingerEquations** owns the notion of solution, the Cauchy theory, the
  conservation laws, the symmetries, the virial identity, Glassey's theorem, and the
  Gagliardo–Nirenberg inequality without its best constant for `d = 1`. Its scope excludes ground
  states, the sharp constant, the mass threshold, orbital stability and instability, and
  minimal-mass blow-up, which are the subject of this roadmap.
- **SemilinearWaveEquations** owns the notion of solution of `(NLKG)`, the maximal solutions with
  their uniqueness, continuous dependence and blow-up alternative, and the conservation of energy,
  for `d ≥ 2`. The charge and its conservation, the standing waves and their stability and
  instability are owned here.
- **IncompressibleFluids** §3.1 (N8) owns the Gagliardo–Nirenberg inequality without its best
  constant for `d ≥ 2`. NonlinearSchrodingerEquations §3.2 combines the two cases.
- **PDE** owns weak derivatives, the Sobolev spaces and their embeddings, the maximum principles
  (§3.2), elliptic regularity and the Strichartz estimates. Layers 2, 4 and 5 use the strong
  minimum and comparison principles and the Hopf lemma that Tau Ceti has at the pinned revision.
- **SobolevMapsBetweenManifolds** owns the chain rule for Sobolev functions with values in a Banach
  space and `C¹` maps with bounded derivative.
- **SchrodingerOperatorsAndSpectralTypes** owns the self-adjointness of `−Δ + V` for bounded `V`,
  its essential spectrum when `V` vanishes at infinity, and the min–max principle.
- **OperatorTheory/UnboundedOperators** owns the essential spectrum of a self-adjoint operator and
  its characterization by the Fredholm property.
- **RiemannianGeometry** (R8.1–R8.2) owns the spherical harmonics. Its part
  **RiemannianGeometry/MinimalSurfaces** proves the identity `∫h²|∇(φ/h)|² = Q(φ)` for the Jacobi
  operator of a minimal hypersurface (§7.1). §5.2 is the corresponding identity for `−Δ + q` on open
  sets of `E`, with its extension to `H¹`.
- **Isoperimetry** owns the rearrangement inequality for the gradients of Lipschitz functions
  (§5.2), and Tau Ceti has the Schwarz rearrangement.
- **Yamabe** Y2 owns the sharp Sobolev inequality and its extremals, one of which is a multiple of
  the function `U` of §2.2. Its §2.2 extends the rearrangement inequality of Isoperimetry §5.2 to
  the homogeneous Sobolev space in dimension `n ≥ 3`, as one of two routes to the equality cases.
  Since that route need not be taken, and since §2.4 states the inequality for every `d ≥ 2`, §2.4
  proves the extension to `H¹` directly from Isoperimetry §5.2.
- **VariationalMethods** owns the reflexivity of Hilbert spaces and the weak lower semicontinuity of
  convex functionals. Its direct methods use compact maps on bounded sets. On `E` the embeddings of
  `H¹` are not compact, and Layers 1 and 3 treat the loss of compactness by translations. Its
  min–max values are those of quadratic forms, and it has no genus or Lusternik–Schnirelmann theory,
  so the genus and the minimax theorem of §§10.1–10.2 are owned here.
- **TopologicalCombinatorics** owns the Borsuk–Ulam theorem (§4.1), which §10.1 applies to the
  genus of spheres. Its scope excludes the Lusternik–Schnirelmann–Borsuk covering theorem.
- **LorentzianGeometry** (§1.1–§1.3) treats Lorentzian forms in finite dimension. For a
  nondegenerate form they include the algebraic lemma of §5.5, which allows any dimension and any
  radical.
- **LyapunovStabilityOfODEs** owns the stability theory of equilibria of `C¹` vector fields on
  finite-dimensional spaces. Its Lyapunov stability (§1.2) is the case of one point of the notion
  of §6.4.

Not part of this roadmap:
- log-log blow-up, and the asymptotic stability of solitary waves;
- scattering below the ground state, the energy-critical equation, and multi-solitons;
- the nodal structure of excited states, and the uniqueness of radial bound states with a given
  number of nodes;
- the nonlinear instability of excited states, apart from §7.3 and §9.4, and their linear
  instability when `dα ≤ 4` (Schrödinger) or `(4 − (d − 1)α)ω² ≥ α` (Klein–Gordon);
- blow-up in finite time near the standing waves of the Klein–Gordon equation, and the orbital
  stability and the nonlinear instability of its standing waves for `d = 1`;
- solitary waves of the Korteweg–de Vries and coupled equations;
- nonlinear Schrödinger equations with potentials, on domains or on manifolds.

## Exact supplier contracts

### From Mathlib

At the revision `9a422c5` pinned by the content repository's `lake-manifest.json`:

- The Fourier transform on `L²`, `MeasureTheory.Lp.fourierTransformₗᵢ`
  (`Mathlib/Analysis/Fourier/LpSpace.lean:49`), with Plancherel's theorem
  `MeasureTheory.Lp.norm_fourier_eq` (`:88`). Used in the Conventions.
- `SchwartzMap.toLp` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean:1339`), the Laplacian
  on Schwartz functions (`Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean:204`) and the
  Laplacian of a function (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean:138`). Used in §2.1,
  §2.4, §4.5 and §5.4.
- `Function.IsRadial` (`Mathlib/Analysis/Normed/Group/RadialFunction.lean:36`), and integration in
  polar coordinates for radial functions, `MeasureTheory.integral_fun_norm_addHaar`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:299`). Used in §1.1, §4.5, §9.4, §10.3
  and §10.4.
- Dominated convergence, `MeasureTheory.tendsto_integral_of_dominated_convergence`
  (`Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:58`), and Fatou's lemma,
  `MeasureTheory.lintegral_liminf_le` (`Mathlib/MeasureTheory/Integral/Lebesgue/Add.lean:238`). Used
  in §1.2, §1.5 and §2.4.
- The Arzelà–Ascoli theorem, `BoundedContinuousFunction.arzela_ascoli`
  (`Mathlib/Topology/ContinuousMap/Bounded/ArzelaAscoli.lean:113`). Used in §1.4.
- Ordinary differential equations: uniqueness for a right side that is Lipschitz on sets that
  contain the solutions, `ODE_solution_unique_of_mem_Icc_right`
  (`Mathlib/Analysis/ODE/ExistUnique.lean:194`) and `ODE_solution_unique_of_mem_Icc` (`:252`), and
  existence, `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt` (`:57`). Used in §2.3,
  §2.5, §4.3 and §10.4.
- The fixed point of a contraction, `ContractingWith.fixedPoint`
  (`Mathlib/Topology/MetricSpace/Contracting.lean:276`), and the implicit function theorem in Banach
  spaces, `ContDiffAt.implicitFunction`
  (`Mathlib/Analysis/Calculus/ImplicitContDiff.lean:55`) with
  `ContDiffAt.contDiffAt_implicitFunction` (`:91`). Used in §4.3.
- The distance to a set, `Metric.infDist`, with `Metric.infDist_closure` and
  `Metric.mem_closure_iff_infDist_zero`
  (`Mathlib/Topology/MetricSpace/HausdorffDistance.lean:466`, `:568` and `:578` at the revision
  `9a422c5`, all in `namespace Metric` for a `PseudoMetricSpace`). Used in §6.4.
- The thickening of a set, `Metric.thickening`, with `Metric.mem_thickening_iff_infDist_lt`. Used in
  §6.5. Bernoulli's inequality for real exponents, `one_add_mul_self_lt_rpow_one_add`
  (`Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:97`). Used in §2.5.
- The Tietze extension theorem, `ContinuousMap.exists_restrict_eq`
  (`Mathlib/Topology/TietzeExtension.lean:69`). Used in §10.1.
- The gradient, `gradient` (`Mathlib/Analysis/Calculus/Gradient/Basic.lean:83`), and Hilbert bases,
  `exists_hilbertBasis` (`Mathlib/Analysis/InnerProductSpace/l2Space.lean:640`). Used in §10.2 and
  §10.3.
- The unitary elements of a topological star monoid form a topological group
  (`Mathlib/Topology/Algebra/Star/Unitary.lean:28`), which is closed, `isClosed_unitary` (`:30`).
  The Haar measure, `MeasureTheory.Measure.haarMeasure`
  (`Mathlib/MeasureTheory/Measure/Haar/Basic.lean:522`), and the invariance of `volume` under linear
  isometries, `LinearIsometryEquiv.measurePreserving`
  (`Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean:154`). Used in §10.3.

### From Tau Ceti

At the revision `9843f4f` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`). `Suggested.lean` imports no Tau Ceti module. The Sobolev spaces `TauCeti.W1p` consist
of real functions. The results on them are applied to real and imaginary parts.

- `TauCeti.hasWeakLineDerivOn_iff_lineDerivOp_toTemperedDistribution_eq`
  (`Analysis/Sobolev/WeakDeriv/TemperedDistribution.lean:140`): weak directional derivatives are the
  derivatives of tempered distributions. With Plancherel's theorem, this identifies `kineticEnergy`
  with `‖∇f‖₂²`. `TauCeti.W1p.norm_sq_eq_norm_value_sq_add_norm_gradient_sq`
  (`Analysis/Sobolev/W1p/Basic.lean:692`): for `p = 2` the norm of `TauCeti.W1p` is the `H¹` norm of
  the Conventions. Used in the Conventions and Layer 1.
- `TauCeti.W1p.isCompactOperator_value_restrictL`
  (`Analysis/Sobolev/W1p/LocalCompactness.lean:181`): for `p < ∞`, the restriction from `W^{1,p}(Ω)`
  to `Lᵖ(V)` is compact when `V` has compact closure in `Ω`. Used in §1.1, §1.3, §1.4 and §5.5.
- `TauCeti.isCompact_closure_toWeakSpace_of_isBounded`
  (`Analysis/Normed/Module/DoubleDual.lean:87`) and
  `TauCeti.tendsto_subseq_toWeakSpace_of_isCompact_closure`
  (`Analysis/Normed/Module/WeakSpace/SeqCompact.lean:104`): in a reflexive space, every bounded
  sequence has a weakly convergent subsequence. VariationalMethods §1.1 gives the reflexivity of
  Hilbert spaces. Used in §1.1, §1.3, §1.4, §2.4, §5.5, §6.2, §7.4, §9.2 and §10.2.
- `TauCeti.W1p.hasWeakFDerivOn_comp` (`Analysis/Sobolev/W1p/ChainRule.lean:277`): the chain rule for
  `C¹` functions `ℝ → ℝ` with bounded derivative. `TauCeti.W1p.posPartAbove` (`:796`): for `k ≥ 0`,
  `(u − k)⁺` is in `W^{1,p}` with gradient `1_{u>k}∇u`. Used in §2.4.
- `TauCeti.integral_eq_integral_toSphere_integral_Ioi`
  (`MeasureTheory/Constructions/HaarToSphere.lean:271`): integration in polar coordinates. Used in
  §5.4.
- `TauCeti.eqOn_const_of_laplacian_add_fderiv_le_mul_of_isMinOn`
  (`Analysis/InnerProductSpace/Laplacian/StrongMaximumPrinciple.lean:175`): the strong minimum
  principle for `Δu + ⟨b, ∇u⟩ ≤ cu` with `c ≥ 0`, at a nonpositive interior minimum. Used in §2.1,
  §2.4 and §5.3.
- `TauCeti.eqOn_of_laplacian_add_fderiv_sub_mul_le_of_le_of_eq`
  (`Analysis/InnerProductSpace/Laplacian/StrongMaximumPrinciple.lean:197`): the strong comparison
  principle, for `c` of any sign. Used in §4.2.
- `TauCeti.fderiv_neg_of_laplacian_add_fderiv_le_mul_of_gt_ball_of_ge_sphere`
  (`Analysis/InnerProductSpace/Laplacian/HopfLemma.lean:391`): Hopf's lemma at a minimum on the
  boundary of a ball, for `0 ≤ c ≤ γ`. Used in §4.2.
- `TauCeti.le_mul_exp_of_sq_mul_le_laplacian`
  (`Analysis/InnerProductSpace/Laplacian/ExponentialDecay.lean:215`): a function that satisfies
  `c²u ≤ Δu` outside a ball and tends to `0` at infinity is at most a multiple of `e^{−c|x|}`. Used
  in §2.1, §2.4 and §4.5.
- `ContDiffAt.laplacian_comp_norm` (`Analysis/InnerProductSpace/NormPow.lean:1105`): the Laplacian
  of a radial function away from `0`. Used in §4.5 and §5.4.
- `TauCeti.schwarzRearrangement` (`MeasureTheory/Function/SchwarzRearrangement.lean:163`), with
  equimeasurability `TauCeti.addHaar_setOf_lt_schwarzRearrangement` (`:373`), its `Lᵖ` norms
  `TauCeti.lintegral_rpow_schwarzRearrangement` (`:441`) and its contraction property
  `TauCeti.eLpNorm_edist_schwarzRearrangement_le` (`:787`). Used in §2.4.
- `TauCeti.integral_one_add_sq_rpow` (`Analysis/SpecialFunctions/Beta/Basic.lean:693`): for
  `s > 1/2`, `∫(1 + x²)^{−s} dx = Β(1/2, s − 1/2)`. Used in §2.3.
- `ODE.exists_contDiffOn_localFlow` (`Analysis/ODE/LocalFlow.lean:42`): the local flow of a
  `C^{n+1}` vector field is a `C^{n+1}` function of the initial value and the time. Used in §4.3
  with `n = 0`.
- `TauCeti.forwardSolutions` (`Analysis/ODE/LyapunovStability/Basic.lean:52`, at the revision
  `f98bd9c`) and `TauCeti.IsLyapunovStable` (`:110`): the forward solutions of a vector field on
  a real normed space, and the Lyapunov stability of an equilibrium. Used in a Check of §6.4.

### From TauCetiRoadmap.NonlinearSchrodingerEquations

`Suggested.lean` repeats the definitions of its §1.1–§1.2 that the statements need:
`powerNonlinearity`, `strichartzExponent`, `IsNLSSolution`, `mass`, `kineticEnergy`,
`potentialEnergy`, `energy` and `h1DistSq`.

- Conventions: the equation is invariant under the time reversal `u(t) ↦ conj(u(−t))`, consumed in
  the Conventions and §8.4.
- §1.1: the mass, the kinetic energy, the potential term, the energy, the variance and the squared
  `H¹` distance, consumed throughout.
- §1.2: the notion of solution, Duhamel's formula, restarting and gluing, and maximal solutions,
  consumed in the Conventions, §1.6, §2.1 and §7.2.
- §2.1–§2.2: the scaling, the translations, the phases and the Galilean transformation, consumed in
  §1.6, §2.1, §8.2 and §8.4.
- §2.3: the pseudo-conformal transformation, consumed in §8.2.
- §3.1: the power nonlinearity is `C¹` on the plane, with `|∇(|u|^α u)| ≤ (α + 1)|u|^α|∇u|` and the
  resulting estimate in Lebesgue spaces, consumed in §1.5, §2.1 and §7.2.
- §3.2: for `0 < α < 4/(d − 2)`,
  `‖f‖_{α+2}^{α+2} ≤ C‖f‖₂^{α+2−dα/2}‖∇f‖₂^{dα/2}`. So `H¹ ⊆ L^q` for `2 ≤ q < 2*`. Consumed in
  §1.1, §1.3, §1.4, §1.5, §2.1 and §3.2.
- §3.4: conservation of mass and energy, consumed in Layers 6–8.
- §4.1: for `α < 4/d`, uniqueness among all solutions with the same initial value in `L²`, consumed
  in §6.1 and §6.3.
- §5.1: for `0 < α < 4/(d − 2)`, the maximal `H¹` solution, which lies in
  `L^q_loc([0, T_max); W^{1,α+2})`, the lower bound on `T_max` on bounded sets of `H¹`, and the
  blow-up alternative in `‖∇u(t)‖₂`, consumed in §1.6 and Layers 6–8.
- §5.2: unconditional uniqueness in `H¹`, consumed in §1.6 and §6.2.
- §8.1: global existence for `α < 4/d`, consumed in §6.1 and §6.3.
- §9.1: for a solution on `[0, T)` that is continuous into `H¹` with `|x|u(0) ∈ L²`, the variance is
  finite on `[0, T)` and twice differentiable on `(0, T)`, with `V′ = 4 Im∫ū x · ∇u` and
  `V″ = 16E − (4(dα − 4)/(α + 2))∫|u|^{α+2}` when `μ = −1`. Consumed in §1.6, §7.1 and §8.2.
- §9.2: Glassey's theorem for `4/d ≤ α < 4/(d − 2)`, with its explicit time `T₀`, consumed in §7.1,
  §7.2, §7.3 and §8.1.

### From TauCetiRoadmap.SemilinearWaveEquations

`Suggested.lean` repeats the definition of its §1.1 for `m = 1`, `μ = −1` and `p = α + 1` as
`IsKleinGordonSolution`, with its `gradientNormSq` written as `kineticEnergy`, its
`strichartzExponent` as `waveStrichartzExponent`, and its `powerNonlinearity μ p` as
`powerNonlinearity μ α`. The two agree after `1 ^ 2 = 1` and `α + 1 − 1 = α`.

- Conventions: the equation `(NLW)` with the mass `m` and the sign `μ`, the energy, and the energy
  space `H¹ × L²`, consumed in the Conventions and §9.1.
- §1.1: the notion of solution, a pair `(u, v)` with `v = ∂ₜu` tested against Schwartz functions,
  consumed in the Conventions, §9.1, §9.3 and §9.4.
- §2.1: for `d ≥ 2` and `1 < p < p*`, the maximal solution with data in `H¹ × L²`, the lower bound
  on `T_max` on bounded sets, uniqueness among all solutions with the same data, continuous
  dependence, and the blow-up alternative, consumed in the Conventions, §9.3 and §9.4.
- §3.1: for `d ≥ 2` and `1 < p ≤ p*`, conservation of energy, consumed in §9.3 and §9.4.

### From TauCetiRoadmap.PDE

- §1.1 (A1): weak derivatives and the Sobolev spaces `W^{k,p}`, consumed in §2.1, §2.2 and §2.4.
- §1.2 (A2): mollification, and the density of `C_c^∞(ℝⁿ)` in `W^{1,2}(ℝⁿ)`, which Tau Ceti has as
  `TauCeti.W1p.denseRange_ofTestFunctionₗ_top` (`Analysis/Sobolev/W1p/Density.lean:303`). Consumed
  in §1.1, §1.6, §2.4, §5.2, §9.1 and §9.4.
- §1.3 (A3): `W^{k,p}(ℝⁿ) = H^{k,p}(ℝⁿ)` for every integer `k ≥ 0` and `1 < p < ∞`, consumed in
  §2.1.
- §1.4 (A4): the Sobolev embeddings, with the bound `‖f‖_{p*} ≲ ‖∇f‖_p` for `1 ≤ p < n` that Tau
  Ceti has as `TauCeti.W1p0.norm_sobolevEmbeddingL_le` (`Analysis/Sobolev/Embedding.lean:472`), and
  Morrey's inequality. Consumed in §2.1, §2.2, §2.4, §7.2 and §9.4.
- §5.1 (E20): weak solutions of linear elliptic equations with smooth coefficients and data are
  smooth, consumed in §5.3 and §5.4.
- §7.2 (X0.2): Besov spaces, consumed in §9.4.
- §8.2 (X1.2): the Strichartz estimates with forcing in the dual spaces, consumed in §7.2.
- §8.3 (X1.3): the wave Strichartz estimates: the homogeneous `Ḣ^s` bounds at every admissible pair
  with `r < ∞` and the retarded bound with Littlewood–Paley summed forcing, with energy uniqueness.
  Consumed in §9.4.

### From TauCetiRoadmap.SobolevMapsBetweenManifolds

- §2.1 (b): for `C¹` maps `g : F → G` between Banach spaces with bounded derivative, `g ∘ u` is in
  `W^{1,p}_loc` with the weak derivative given by the chain rule. Consumed in §3.1, with `F = ℂ` as
  a real vector space and `G = ℝ` or `ℂ`.

### From TauCetiRoadmap.VariationalMethods

- §1.1: complete inner product spaces are reflexive, consumed in §1.1, §2.4, §5.5, §6.2, §7.4,
  §9.2 and §10.2 through Tau Ceti's weak compactness theorems.
- §1.2: `‖Du‖²` is weakly lower semicontinuous for a bounded linear `D`, consumed in §2.4 and §5.5.

### From TauCetiRoadmap.SchrodingerOperatorsAndSpectralTypes

- §1.6: for a self-adjoint operator that is bounded below and for `c` below its essential spectrum,
  the spectral subspace of `(−∞, c)` is the sum of finitely many eigenspaces and has finite
  dimension; and the min–max principle, with the form domain. Consumed in §5.2, §5.3 and §10.4.
- §4.4: for `d ≥ 1` and bounded real `V` that vanishes at infinity, `−Δ + V` is self-adjoint on
  `H²(ℝ^d)` with essential spectrum `[0, ∞)`. Consumed in §5.1 and §10.4.

### From TauCetiRoadmap.OperatorTheory/UnboundedOperators

- §3.2 (UO-C02), `notMem_essentialSpectrum_iff`: for a self-adjoint operator `A` and `λ` outside its
  essential spectrum, `A − λ` has finite-dimensional kernel and closed range of finite codimension.
  So for real `λ` the range is the orthogonal complement of the kernel. Consumed in §5.6.

### From TauCetiRoadmap.RiemannianGeometry

- R8.1–R8.2: for `d ≥ 2`, the homogeneous harmonic polynomials of degree `j` restrict to the full
  eigenspace of the Laplacian of `S^{d−1}` for `j(j + d − 2)`. These restrictions are complete in
  `L²(S^{d−1})`. R8.1 also gives the Laplacian in polar coordinates. Consumed in §5.4.

### From TauCetiRoadmap.Isoperimetry

- §5.2, for `n ≥ 2` and with `Φ(s) = s²`: `‖∇h*‖₂ ≤ ‖∇h‖₂` for nonnegative, integrable Lipschitz
  functions `h` whose gradient is in `L²`. Consumed in §2.4.

### From TauCetiRoadmap.TopologicalCombinatorics

- §4.1, `borsuk_ulam`: if `F` is a finite-dimensional real normed space, `E` a real normed space
  with `finrank F < finrank E` when `E` is finite-dimensional, and `r ≥ 0`, every continuous map
  from the sphere of radius `r` in `E` to `F` takes the same value at some pair `±x`. Consumed in
  §10.1.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

- §1.2: the Littlewood–Paley characterization, consumed in §9.4 for `d ≥ 7`.
- §4.1 and §4.3: the fractional chain rule `‖D^s F(u)‖_p ≤ C‖G(u)‖_{p₁}‖D^s u‖_{p₂}` for `C¹`
  functions `F` with `F(0) = 0`, and its power-nonlinearity corollary, consumed in §9.4 for
  `d ≥ 7`.

## Prior formalization

`VariationalReductions.lean` proves the parts of §§2.5, 6.5 and 6.6 that do not need the function
spaces of the roadmap. The following statements originate in work of Richard J. Reyes, Independent
Researcher, Wave Confinement Theory (WCT)
([ORCID 0009-0005-5975-8718](https://orcid.org/0009-0005-5975-8718),
[GitHub](https://github.com/rickyjreyes), [website](https://rickyjreyes.github.io)), in the
repository `math`, revision `b59519cbaa8936bee3f3184973503e2cf151aff9`:
- stability from the estimates (A) and (B) of §6.5 for a conserved mass and energy:
  `orbital_stability_of_near_minimizers`, 2026-10-27, in
  [`lean/MathProofs/OrbitalStabilityCriterion.lean`](https://github.com/rickyjreyes/math/blob/b59519cbaa8936bee3f3184973503e2cf151aff9/lean/MathProofs/OrbitalStabilityCriterion.lean);
- the criterion of §6.6 for two summands (`strict_binding_of_specific_energy`), and the completed
  square and the lower bound of the cubic–quintic case of §2.5 (`cubic_quintic_potential_square`,
  `cubic_quintic_potential_lower`), 2026-10-26, in
  [`lean/MathProofs/VariationalBinding.lean`](https://github.com/rickyjreyes/math/blob/b59519cbaa8936bee3f3184973503e2cf151aff9/lean/MathProofs/VariationalBinding.lean).

No code of these files is included, and the rights in them are unchanged. The extensions to
nonincreasing energies, several summands and general powers, and the proofs, are AI-assisted. The
use of conserved minimizing sequences for stability is due to Cazenave and Lions, and strict
subadditivity as a criterion for compactness to Lions; see §6.1 and §1.4. The completed square and
the lower bound of the cubic–quintic case are in Killip–Oh–Pocovnicu–Vişan, (4.4), and were
published before the files above.

## References

- V. Banica, *Remarks on the blow-up for the Schrödinger equation with critical mass on a plane
  domain*, Ann. Sc. Norm. Super. Pisa Cl. Sci. (5) 3 (2004), 139–170: Lemma 2.1 (p. 147) (§8.4).
- H. Berestycki, P.-L. Lions, *Nonlinear scalar field equations, I. Existence of a ground state*,
  Arch. Rational Mech. Anal. 82 (1983), 313–345:
  - Radial Lemma A.II (p. 339) and Theorem A.I′ (p. 341) (§1.1); Theorem A.I (p. 338) and (III.3)
    (p. 342) (§2.4);
  - Proposition 1 (p. 320) with its proof (pp. 320–321) (§2.2); Theorem 5 (pp. 335–336) (§2.3);
  - (1.1)–(1.3) and Theorem 1 (p. 317), the truncation (pp. 323–324), (1.2 bis) and Theorem 2
    (p. 324) with its proof (pp. 324–327), Lemmas 1 and 2 (pp. 328–329) with the proof of decay
    (pp. 329–330), and Theorem 3 (p. 331) (§2.4).
- H. Berestycki, P.-L. Lions, *Nonlinear scalar field equations, II. Existence of infinitely many
  solutions*, Arch. Rational Mech. Anal. 82 (1983), 347–375: Theorems 7 and 9 (pp. 352 and 357)
  (§10.2); Theorem 6 with (7.3) (p. 348), Remark 9.2 (p. 368) and Section 10.2 (p. 369) (§10.3).
- R. Carles, C. Sparber, *Orbital stability vs. scattering in the cubic-quintic Schrödinger
  equation*, Rev. Math. Phys. 33 (2021), 2150004, numbering and pages of arXiv:2002.05431v3:
  Proposition 3.1 (p. 12) (§2.5); Definition 1.5 (p. 3) (§6.5); §5.1 (pp. 17–19) (§6.5, §6.6).
- T. Cazenave, *Semilinear Schrödinger Equations*, Courant Lecture Notes in Mathematics 10,
  American Mathematical Society, 2003:
  - Proposition 1.7.1 and Lemmas 1.7.2–1.7.3 (pp. 20–21) (§1.1); Lemma 1.7.7 (p. 24) (§1.3);
    Lemmas 1.7.4–1.7.5 (pp. 21–23) and Proposition 1.7.6 (pp. 23–24) with its proof (pp. 25–27)
    (§1.4); p. 258 (§1.5);
  - Definition 3.1.1 and Remark 3.1.2 (pp. 56–57), Remark 3.1.6 (p. 58), Proposition 6.5.1 (p. 179)
    and Lemma 6.5.2 (pp. 179–181) (§1.6);
  - Theorem 8.1.1 (pp. 256–257) (§2.1); Lemma 8.1.2 (pp. 257–258) and Corollary 8.1.3 (p. 259)
    (§2.2); Theorem 8.1.6 (pp. 259–261) and Remark 6.6.3 (p. 197) (§2.3, §8.1);
  - (8.1.17)–(8.1.18) (p. 258), Theorems 8.1.4–8.1.6 (p. 259), Proposition 8.2.4 (p. 270) and
    Corollary 8.3.8 (p. 277) (§3.4, §4.5); Lemma 8.1.11 (pp. 264–266) and the proof of
    Theorem 8.1.4 (p. 266) (§4.1, §5.2); Remark 8.1.17 (p. 269) (§4.5);
  - Theorem 8.3.1 (p. 274) with its proof (p. 279), Remarks 8.3.3 and 8.3.4 (p. 274), and
    Proposition 8.3.6 (p. 275) (§6.1);
  - Theorem 8.2.1 (p. 269), Theorem 8.2.2 and Lemma 8.2.5 (p. 270), Corollary 8.2.6 (p. 271), and
    the proof of Theorem 8.2.2 (p. 273) (§7.1, §7.3); Theorem 6.5.13 (pp. 192–193) (§7.2);
  - Theorem 6.6.1 (p. 196) (§8.1); Remark 6.7.3 (p. 206) and (6.7.19) (p. 208) (§8.2);
    Theorem 6.6.10, Proposition 6.6.11 and Lemma 6.6.12 (p. 201), with their proofs (pp. 201–204)
    (§8.3); Remark 6.6.2 (p. 196) and Remark 6.7.6 (p. 208) (§8.4).
- T. Cazenave, P.-L. Lions, *Orbital stability of standing waves for some nonlinear Schrödinger
  equations*, Comm. Math. Phys. 85 (1982), 549–561: Theorem II.2 (p. 556) (§6.1, §6.5).
- S.-M. Chang, S. Gustafson, K. Nakanishi, T.-P. Tsai, *Spectra of linearized operators for NLS
  solitary waves*, SIAM J. Math. Anal. 39 (2007), 1070–1111, numbering and pages of
  arXiv:math/0611483v1: (2.1)–(2.5) (pp. 10–11) (§5.1, §5.6), Lemma 2.1 (pp. 11–12) (§5.4),
  Lemma 2.2 with (2.6)–(2.10) (p. 12) (§5.3, §5.5).
- S. De Bièvre, F. Genoud, S. Rota Nodari, *Orbital stability: analysis meets geometry*,
  arXiv:1407.5951v2, 2015: Hypothesis F (p. 49) and the remarks on p. 51 (§6.2).
- R. L. Frank, *Ground states of semi-linear PDEs*, notes of a course given in Luminy in 2013, 2014:
  - Lemma 3.1 (p. 11) (§1.2); Lemma 3.2 (p. 12), Theorem 3.3 (pp. 12–13) and Lemma 3.4 (p. 13)
    (§1.3); Theorem 3.5 (p. 15) with its proof (pp. 15–17) (§3.2);
  - Theorem 4.1 (p. 17), Example 4.2 (p. 18) and Lemma 4.5 (p. 20) (§4.2); (5.3) (p. 24) and (5.19)
    (p. 29) (§4.3); Theorem 5.1 (p. 23), Proposition 5.3 (p. 25), Lemma 5.5 and Proposition 5.6
    (p. 27), Lemmas 5.7–5.9 (p. 28) and Lemma 5.10 (p. 30), with their proofs (pp. 28–34) (§4.4);
    Theorems 1.1 and 1.2 (p. 2) (§4.5);
  - §5.6 (pp. 34–35) (§5.4).
- M. Grillakis, *Linearized instability for nonlinear Schrödinger and Klein–Gordon equations*,
  Comm. Pure Appl. Math. 41 (1988), 747–774: (A1)–(A2) (pp. 750 and 764), Theorem 1.2 (p. 751)
  with its proof (pp. 752–756), Theorem 3.2 with (3.6) and the properties 1–5 (p. 757),
  Theorems 4.1–4.2 (p. 765), Theorem 5.2 (p. 770), (5.12)–(5.13) (p. 771) and the appendix
  (pp. 772–773) (§10.4).
- M. Grillakis, J. Shatah, W. Strauss, *Stability theory of solitary waves in the presence of
  symmetry, I*, J. Funct. Anal. 74 (1987), 160–197: Theorems 3.3–3.5 (pp. 170–172) (§6.2, §9.3),
  Theorems 2 and 3 (p. 167), Theorem 4.7 (p. 178) and Theorem 5.4 (p. 181) (§7.4), Assumption 3
  (p. 167) (§9.2), Section 6 B (p. 188) (§9.2, §9.3).
- T. Hmidi, S. Keraani, *Blowup theory for the critical nonlinear Schrödinger equations revisited*,
  Int. Math. Res. Not. 2005, no. 46, 2815–2828: (2.27) (p. 2821) (§1.6); Remark 2.2 (p. 2817)
  (§7.2); (1.8) (p. 2816) (§8.2); Theorem 1.1 (pp. 2816–2817) and Theorem 2.1 (p. 2817) with its
  proof (pp. 2818–2819) (§8.3); Theorems 2.3 and 2.4 (p. 2820) with their proofs (pp. 2819–2822)
  (§8.4).
- R. Killip, T. Oh, O. Pocovnicu, M. Vişan, *Solitons and scattering for the cubic–quintic nonlinear
  Schrödinger equation on ℝ³*, Arch. Ration. Mech. Anal. 225 (2017), 469–548, numbering and pages of
  arXiv:1409.6734v1: Lemma 2.1 and Theorem 2.2 (p. 13), (4.4) (p. 29) (§2.5); Theorem 4.1 (p. 28)
  (§6.6).
- R. Killip, M. Visan, *Nonlinear Schrödinger equations at critical regularity*, in Evolution
  Equations, Clay Math. Proc. 17 (2013), 325–437, page numbers of the authors' copy: Lemma A.5
  (p. 105) (§1.2), Theorem 4.1 (pp. 31–32) (§3.3, §4.5), Corollary 4.3 (p. 33) (§8.1).
- M. K. Kwong, *Uniqueness of positive solutions of Δu − u + u^p = 0 in ℝⁿ*, Arch. Rational Mech.
  Anal. 105 (1989), 243–266: the main theorem (p. 265) (§4.4).
- F. Linares, G. Ponce, *Introduction to Nonlinear Dispersive Equations*, 2nd ed., Universitext,
  Springer, 2015: Corollary 6.1 (p. 138) with its proof (p. 139), and the estimates for Theorem 5.4
  (pp. 104–105) (§7.2).
- P.-L. Lions, *The concentration-compactness principle in the calculus of variations. The locally
  compact case*, Ann. Inst. H. Poincaré Anal. Non Linéaire 1 (1984), part 1, 109–145: Lemma I.1
  (p. 115) (§1.4); part 2, 223–283: Lemma I.1 (p. 231) (§1.3).
- K. McLeod, *Uniqueness of positive radial solutions of Δu + f(u) = 0 in ℝⁿ, II*, Trans. Amer.
  Math. Soc. 339 (1993), 495–505: Theorem 1 (p. 496), Lemma 3 (p. 498), Lemmas 8–10 (pp. 501–502)
  (§4.4).
- F. Merle, *Determination of blow-up solutions with minimal mass for nonlinear Schrödinger
  equations with critical power*, Duke Math. J. 69 (1993), 427–454: Theorem 1 (p. 431), and the
  dimensions its proof covers (p. 432) (§8.2, §8.4).
- M. Ohta, *Instability of bound states for abstract nonlinear Schrödinger equations*, J. Funct.
  Anal. 261 (2011), 90–110, numbering and pages of arXiv:1010.1511v2: §2 (pp. 3–4), (B1), (B2a) and
  (B3) (p. 6), Remark 3 (p. 7) and (7.2) (p. 14) (§6.2); Theorem 1 with (A1), (A2a) and (A3) (p. 5),
  Corollary 3 (p. 7), Lemmas 1–4 (pp. 7–10), the proof of Theorem 1 (pp. 10–11), Lemmas 7–8
  (pp. 14–15) and §8.1 (p. 17) (§7.4).
- M. Ohta, G. Todorova, *Strong instability of standing waves for the nonlinear Klein–Gordon
  equation and the Klein–Gordon–Zakharov system*, SIAM J. Math. Anal. 38 (2007), 1912–1931:
  (1.5)–(1.6) (p. 1913) and (2.13) (p. 1919) (§9.1); (1.7) (p. 1913) (§9.2); p. 1913 (§9.3);
  Definitions 1–2 (p. 1913), Theorem 1, Lemma 2, Corollary 3 and Theorem A (p. 1914), Theorem 4
  (p. 1915) with its proof (pp. 1923–1924), (1.17)–(1.18) (p. 1916), Section 2 with Lemmas 7–8
  (pp. 1917–1918), Lemmas 9–10 (pp. 1919–1920), Lemmas 11–12 (pp. 1921–1923) and the proof of
  Theorem 1 (p. 1923) (§9.4).
- P. H. Rabinowitz, *Some aspects of nonlinear eigenvalue problems*, Rocky Mountain J. Math. 3
  (1973), 161–202: Section 3 (p. 180), Lemma 3.1 (pp. 180–181) and Lemma 3.5 (pp. 181–182) (§10.1);
  Theorem 4.1 (p. 184) with its proof (pp. 185–189), Theorem 5.1 (p. 189), (5.8) (p. 190),
  Lemmas 5.9 and 5.12–5.13 (pp. 190–192), step (D) (pp. 192–193) and Lemma 5.20 (p. 193) (§10.2).
- P. Raphaël, *On the singularity formation for the nonlinear Schrödinger equation*, in Evolution
  Equations, Clay Math. Proc. 17 (2013), 269–323: Proposition 1.2 (p. 272) (Layer 4), Theorem 1.4
  (p. 273) (§6.1), Proposition 2.2 (pp. 278–279) (§7.2), Theorem 2.4 (p. 279) (§8.3), Theorem 4.1
  (pp. 290–291) with its proof and (4.2) (pp. 291–293) (§8.4).
- J. Shatah, *Stable standing waves of nonlinear Klein–Gordon equations*, Comm. Math. Phys. 91
  (1983), 313–327: Definition 1.1 (p. 315) (§9.1); (4.6)–(4.7) (p. 325) (§9.2); Theorems 3.1 and
  4.1 (p. 324) with the proof of Theorem 4.1 (p. 325), Remark 1.1 (p. 318), Section 3 (p. 322) and
  pp. 313–314 (§9.3).
- J. Shatah, *Unstable ground state of nonlinear Klein–Gordon equations*, Trans. Amer. Math. Soc.
  290 (1985), 701–710: Theorem 2.3 (p. 707) (§9.4).
- J. Shatah, W. Strauss, *Instability of nonlinear bound states*, Comm. Math. Phys. 100 (1985),
  173–190: Theorem 16 (p. 183) (§9.4); the power case (pp. 184–185) (§9.2, §9.4); Theorem 17
  (p. 187), with assumptions on pp. 174 and 183 (§7.4).
- W. A. Strauss, *Existence of solitary waves in higher dimensions*, Comm. Math. Phys. 55 (1977),
  149–162: Radial Lemma 1 (p. 155), Compactness Lemma 2 (p. 156) (§1.1); Theorem 4 (p. 161), with
  the standing assumption `n ≥ 3` (p. 150) (§10.3).
- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, American Mathematical Society, 2006, Appendix B:
  - Proposition B.7 (p. 353) (§2.1); Lemma B.2 (p. 349) (§3.1); Theorem B.5 (p. 351) (§3.2);
    Lemma B.1 (p. 348) and Corollary B.6 (p. 353) (§3.3);
  - Proposition B.8 and Corollary B.9 (pp. 354–355) (§4.2); (B.14)–(B.15) (p. 355) and Exercise B.8
    (p. 360) (§4.3); pp. 355–359, with Lemma B.10 and Corollary B.11 (pp. 356–357) (§4.4);
    Exercises B.9–B.14 (pp. 360–362) (§6.3).
- M. I. Weinstein, *Nonlinear Schrödinger equations and sharp interpolation estimates*, Comm. Math.
  Phys. 87 (1983), 567–576: Theorem B and Corollary 2.1 (p. 569) (Layer 3), Instability Theorem C
  (p. 574) (§7.3), Theorem A (pp. 568–569) (§8.1).
- M. I. Weinstein, *Modulational stability of ground states of nonlinear Schrödinger equations*,
  SIAM J. Math. Anal. 16 (1985), 472–491: (2.3) (p. 476), Proposition 2.7 (p. 477),
  Propositions 2.8–2.10 (p. 478), Proposition B.1 (p. 484), Theorem B.2 (p. 485) and Theorem B.3
  (p. 486) with their proof (pp. 484–486), and Lemma E.1 (pp. 488–489) (Layer 5).
- M. I. Weinstein, *Lyapunov stability of ground states of nonlinear dispersive evolution
  equations*, Comm. Pure Appl. Math. 39 (1986), 51–67: Theorem 2 (p. 55) with its outline
  (pp. 55–57) (§6.3).
