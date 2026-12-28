# Roadmap: linear hyperbolic Cauchy problems

**Summary.** The Cauchy problem asks for a solution of a partial differential equation whose values
and normal derivatives are given on a hypersurface. For analytic data on a noncharacteristic
hypersurface, the Cauchy–Kovalevskaya theorem gives a local analytic solution, and Holmgren's
theorem shows that it is the only solution, among `C^m` functions and among distributions.
Analyticity does not make the problem well-posed. The heat equation has data `1/(1 − x)` with no
analytic solution, and Laplace's equation has data tending to zero in `C^∞` whose solutions blow up.
Well-posedness in `C^∞`, in `Hˢ` or in `Lᵖ` is what distinguishes hyperbolic operators, and this
roadmap builds the linear theory behind that statement. For constant coefficients, Gårding's theorem
says that the Cauchy problem is well-posed exactly when the symbol is hyperbolic. The necessary half
rests on Seidenberg's growth lemma for semialgebraic functions, which gives Petrowsky's condition
too; the Lax–Mizohata theorem is its variable-coefficient form. For constant-coefficient first-order
systems, Kreiss characterizes well-posedness in `L²`, Brenner shows that well-posedness in `Lᵖ` for
some `p ≠ 2` forces the coefficient matrices to commute, and Rauch deduces that estimates in `BV`
fail in several space dimensions. With variable coefficients the roadmap proves well-posedness in
`Hˢ` at every real order `s` for symmetrizable systems, second-order equations, strictly hyperbolic
systems and strictly hyperbolic equations of higher order. Its tools are Friedrichs' commutator
lemma at real order and Gårding's inequality for matrix symbols. For multiple characteristics it
gives the Levi conditions, and the Gevrey theory of weakly hyperbolic equations with Hölder
coefficients, with the smooth degenerate coefficient for which `C^∞` well-posedness fails. It ends
with Kato's evolution families and linear geometric optics up to the first caustic.

It builds on [SymmetricHyperbolicSystems](../SymmetricHyperbolicSystems/README.md), whose energy
identity, finite propagation speed and classical solutions for smooth data are the starting point of
Layers 6 and 13, and on [PseudodifferentialOperators](../PseudodifferentialOperators/README.md),
whose uniform symbols, composition and adjoint expansions and `Hˢ` mapping at every real order carry
Layers 6 and 8–10.
[FiniteDifferenceStabilityAndMethodOfLines](../FiniteDifferenceStabilityAndMethodOfLines/README.md)
supplies the Kreiss matrix theorem, and
[ExponentialIntegrators](../ExponentialIntegrators/README.md) the carrier of evolution families. The
supplier contracts list the others. Tau Ceti supplies hyperbolic polynomials and their Gårding
cones, semigroups and their generators, the complexification of real-analytic maps, semialgebraic
sets with the Tarski–Seidenberg theorem, and a holomorphic Puiseux theorem.

Layer 1 proves the Cauchy–Kovalevskaya theorem from the abstract theorem of Nirenberg and Nishida on
scales of Banach spaces. Layer 2 proves Holmgren's theorem by duality, John's global form by
sweeping, and the extension to distributions. Layers 3 and 4 are constant coefficients: hyperbolic
polynomials, the forward fundamental solution, the Cauchy problem and finite speed; then
Seidenberg's lemma, the necessity in Gårding's theorem, Hadamard's example, Petrowsky's condition
and the Lax–Mizohata theorem. Layer 5 treats constant-coefficient first-order systems in `L²`, `Lᵖ`
and `BV`. Layer 6 is the `Hˢ` theory of symmetrizable systems, Layer 7 second-order equations, Layer
8 Gårding's inequality and strictly hyperbolic systems, and Layer 9 strictly hyperbolic equations of
order `m`. Layer 10 gives the Levi conditions for characteristics of constant multiplicity, Layer 11
the Gevrey theory of weakly hyperbolic equations, Layer 12 Kato's evolution families, and Layer 13
linear geometric optics.

The main sources are John (1982), Folland (1995), Friedrichs (1944), Hörmander's *Analysis of Linear
Partial Differential Operators* I and II, Gårding (1951), Nirenberg (1972), Nishida (1977), Lax
(1957), Mizohata (1961), Kreiss (1962), Brenner (1966), Rauch (1986), Benzoni-Gavage and Serre
(2007), Rauch (2012), Taylor (2011), Leray (1953), Chazarain (1974), Flaschka and Strang (1971),
Colombini, De Giorgi and Spagnolo (1979), Colombini and Spagnolo (1982), Colombini, Jannelli and
Spagnolo (1983), Kato (1970, 1973), Pazy (1983) and Evans (2010). They are cited by chapter or
article.

## Conventions

- **Space and time.** `n ≥ 1` is the space dimension and
  `CoordinateSpace n = EuclideanSpace ℝ (Fin n)` (Tau Ceti) is space. Space-time is
  `ℝ × CoordinateSpace n` with points `(t, x)`. Constant-coefficient operators act on `ℝ^d`,
  `d = 1 + n` (written `CoordinateSpace d`), with a distinguished direction `θ`, and
  `θ = (1, 0, …, 0)` is the time direction. Layer 1 works on `Fin n → ℝ`, the carrier of Tau Ceti's
  complexification of real-analytic maps.
- **Derivatives and symbols.** `∂ⱼ = ∂/∂xⱼ`, `Dⱼ = −i∂ⱼ`, `D^α = D₁^{α₁} ⋯ D_d^{α_d}`, and `∂^α` is
  Tau Ceti's `coordinateDeriv` of a list of indices. A polynomial `P(ξ) = Σ_α c_α ξ^α` defines
  `P(D) = Σ_α c_α D^α` (`constCoeffOp`). Its principal part `P_m` (`principalPart`) is the
  homogeneous part of top degree `m`. For an operator with variable coefficients, `p_m(x, ξ)` is the
  principal symbol, the term of order `m` of the symbol obtained by replacing `D` by `ξ`. The symbol
  of `∂ⱼ` is `iξⱼ`, as in PseudodifferentialOperators.
- **Fourier transform.** In computations `û(ξ) = ∫ e^{−i⟨x, ξ⟩} u(x) dx`. The `Hˢ` norms are those
  of Mathlib's Bessel potential spaces, whose Fourier transform has the frequency `ξ/2π`, so that
  their weight is `⟨ξ/2π⟩^s` in this normalization.
- **Sobolev spaces.** `V` is a finite-dimensional complex inner product space (`ℂᴺ` in the examples)
  and `Hˢ = BesselPotentialSpace (CoordinateSpace n) V s 2` (Mathlib), with norm `‖·‖_s`;
  `Λ^s = ⟨D⟩^s` is the Fourier multiplier with symbol `⟨ξ⟩^s = (1 + |ξ|²)^{s/2}`, a uniform symbol
  of order `s`, and `‖Λ^s u‖₀` is a norm on `Hˢ` equivalent to `‖u‖_s`, with constants depending on
  `s`. Statements with explicit constants use `‖Λ^s u‖₀`. Tau Ceti's `Symbol.besselPotential s`
  has symbol `⟨ξ/2π⟩^s`, the weight of Mathlib's norm, and is not `Λ^s`. Tau Ceti's
  `BesselPotentialSpace.inclusion` maps `Hˢ` to `Hʳ` for `r ≤ s`. `H⁰ = L²`.
- **Coefficients.** `C_b^∞` means smooth with every derivative bounded (`HasBoundedDerivatives` in
  `Suggested.lean`). Coefficients of operators on `[0, T] × ℝⁿ` are `C_b^∞` in `(t, x)` unless a
  section says otherwise.
- **Symmetrizable systems.** A first-order system is `Lu = ∂ₜu + Σⱼ Aʲ(t, x)∂ⱼu + B(t, x)u` with
  `Aʲ`, `B` valued in `V →L[ℂ] V`. A symmetrizer is a `C_b^∞` Hermitian `S(t, x) ≥ c > 0` with every
  `S Aʲ` Hermitian (`SymmetrizableSystem.IsSymmetrizable`). A symmetric hyperbolic system
  `A⁰∂ₜu + Σⱼ Aʲ∂ⱼu + Bu = F` of SymmetricHyperbolicSystems §1.2 with `C_b^∞` coefficients is one,
  after multiplication by `(A⁰)^{−1}`, with symmetrizer `A⁰`. Conversely, through `ℂᴺ = ℝ^{2N}`, a
  symmetrizable system multiplied by `S` is a symmetric hyperbolic system in the sense of
  SymmetricHyperbolicSystems §1.2.
- **Solutions in `Hˢ`.** A solution on `[0, T]` is continuous into `Hˢ` and has derivative in
  `Hˢ⁻¹`, where the first-order part acts through PseudodifferentialOperators' quantization of a
  uniform symbol of order `1` (`SymmetrizableSystem.IsSymbol`, `SymmetrizableSystem.IsSolution`).
- **Well-posedness.** "Well-posed in `X`" means existence, uniqueness and continuous dependence on
  the data in `X`. `C^∞` well-posedness, in Hadamard's sense, is defined in §4.2.

## Layer 1: the Cauchy–Kovalevskaya theorem

### 1.1 Scales of Banach spaces

A *scale* is a vector space `Z` over `ℝ` or `ℂ` with norms `N_s : Z → [0, ∞]`, `0 < s ≤ s₀`,
nondecreasing in `s`, such that each `X_s = {N_s < ∞}` is a Banach space for `N_s`. Then
`X_s ⊆ X_{s′}` with `‖u‖_{s′} ≤ ‖u‖_s` for `s′ < s`. Time `t` is real or complex, and integrals run
along the segment `[0, t]`. Prove:

- **Linear theorem.** Let `A(t)` map `X_s` to `X_{s′}` for all `s′ < s`, with
  `‖A(t)u‖_{s′} ≤ C‖u‖_s/(s − s′)`, continuously in `t` for the operator norms, and let `f` be
  continuous into `X_{s₀}` and `u₀ ∈ X_{s₀}`. With `a = 1/(Ce)`, the problem `u′ = A(t)u + f`,
  `u(0) = u₀` has exactly one solution `u` that is `C¹` into `X_s` on `|t| < a(s₀ − s)` for every
  `s < s₀`.
- **Nonlinear theorem** (Nirenberg 1972, Nishida 1977). Let `F(t, u)` be defined for `|t| < T` and
  `u ∈ X_s` with `‖u‖_s < R`, with values in `X_{s′}` for `s′ < s`, continuous, with
  `‖F(t, u) − F(t, v)‖_{s′} ≤ C‖u − v‖_s/(s − s′)` and `‖F(t, 0)‖_s ≤ K/(s₀ − s)`. There is `a > 0`,
  depending on `C`, `K`, `R` and `T`, such that `u′ = F(t, u)`, `u(0) = 0` has exactly one solution
  `u`, continuous into `X_s` with `‖u(t)‖_s < R` on `|t| < a(s₀ − s)`, for every `s < s₀`.
- **Holomorphy in time.** For complex `t`, if `A` and `f` are holomorphic in `t` (respectively,
  if `F` is holomorphic in `(t, u)` as a map from `{‖u‖_s < R}` to each `X_{s′}`, `s′ < s`), the
  solution is holomorphic in `t` into each `X_s`.

Route: for the linear theorem, Picard iteration, with
`‖u_{k+1}(t) − u_k(t)‖_s ≤ M(Ce|t|/(s₀ − s))^k`, obtained by splitting `[s, s₀]` into `k` equal
steps and using `k^k/k! ≤ e^k`. For the nonlinear theorem, Nishida's contraction in the weighted
norm `sup ‖u(t)‖_s (1 − |t|/(a(s₀ − s)))`, estimating the integral of `‖F(τ, u(τ)) − F(τ, v(τ))‖_s`
through the intermediate index `s(τ) = (s + s₀ − |τ|/a)/2`. The iterates are holomorphic in `t` when
`A` and `f`, or `F`, are as in the third statement, and converge uniformly. Holomorphy of `F` in `t`
alone is not enough: on `X_s = ℂ`, `F(t, u) = ū + 1` gives `u(t) = t + |t|²/2 + O(|t|³)`.

*Needs:* Mathlib `intervalIntegral`, `ContractingWith.fixedPoint` and
`TendstoLocallyUniformlyOn.differentiableOn`.

**Checks.**

- `X_s` = bounded holomorphic functions on the disc `|z| < s`, `A = d/dz`: Cauchy's estimate on
  circles of radius `s − s′` gives `C = 1`. The solution of `∂ₜu = ∂_z u`, `u(0) = u₀`, is
  `u₀(z + t)`, defined for `|t| < s₀ − s`, which contains the interval `|t| < (s₀ − s)/e` of the
  theorem.
- The constant `1/(s − s′)` cannot be replaced by `1/(s − s′)²`: `A = d²/dz²` on the same scale is
  the heat operator, and §1.5 shows that the problem then has no solution in general.

### 1.2 Bounded holomorphic functions as a scale

For `x₀ ∈ ℝ^k` and `0 < s ≤ s₀`, let `Ω_s` be the complex polydisc of radius `s` around `x₀` and
`X_s` the bounded holomorphic maps `Ω_s → ℂ^N` with the supremum norm. Prove:

- **Banach scale.** Each `X_s` is a Banach space, and restriction `X_s → X_{s′}` has norm at most
  `1`.
- **Cauchy's estimate.** `‖∂ⱼu‖_{s′} ≤ ‖u‖_s/(s − s′)`.
- **Composition.** If `G(t, z, w)` is holomorphic and bounded for `z ∈ Ω_{s₀}`, `|w| < R′` and `t`
  in a disc, then `u ↦ G(t, ·, u(·))` maps `{‖u‖_s < R}` (`R < R′`) to `X_s` and is Lipschitz there,
  with a constant depending only on `R′ − R` and the bound of `G`.
- **The quasilinear operator.** `F(t, u) = Σⱼ Aⱼ(t, z, u)∂ⱼu + b(t, z, u)`, with `Aⱼ` and `b`
  holomorphic and bounded on such a domain, satisfies the hypotheses of §1.1's nonlinear theorem.

Route: uniform limits of holomorphic maps are holomorphic; Cauchy's estimate in the variable `zⱼ` on
the circle of radius `s − s′`; the composition by Cauchy's estimate in `w`. In the last bullet,
`‖Aⱼ(t, z, u)∂ⱼu − Aⱼ(t, z, v)∂ⱼv‖_{s′}` splits into a term with `∂ⱼ(u − v)` and a term with the
Lipschitz bound of `Aⱼ` times `‖∂ⱼv‖_{s′}`, both bounded by `C‖u − v‖_s/(s − s′)`.

*Needs:* §1.1; Mathlib `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` and
`TendstoLocallyUniformlyOn.differentiableOn`.

**Checks.**

- `k = 1`, `u(z) = z^p` on `|z| < s`: `‖u′‖_{s′} = p s′^{p−1}` and `‖u‖_s/(s − s′) = s^p/(s − s′)`;
  with `s′ = s(1 − 1/p)` the ratio of the two sides tends to `e^{−1}` as `p → ∞`, so the constant is
  sharp up to that factor.

### 1.3 The Cauchy–Kovalevskaya theorem

Consider the quasilinear system in normal form

`∂ₜu = Σⱼ Aʲ(t, x, u)∂ⱼu + b(t, x, u)`, `u(0, x) = u₀(x)`,

for `u` with values in `ℝ^N`, where `Aʲ`, `b` and `u₀` are real-analytic near `(0, x₀, u₀(x₀))` and
`x₀`. Prove (Folland, Chapter 1; Nirenberg 1972):

- **Existence** (`cauchyKovalevskaya`). There are `ε > 0` and a solution `u`, real-analytic on the
  ball of radius `ε` around `(0, x₀)`, with `u(0, ·) = u₀` there.
- **Uniqueness** (`cauchyKovalevskaya_unique`). Two real-analytic solutions on such a ball with the
  same initial values agree on the ball.

Route: extend `Aʲ`, `b` and `u₀` to holomorphic maps on a complex polydisc that commute with
conjugation (`AnalyticAt.exists_complexification_pi`, after identifying the product with
`Fin (1 + n + N) → ℝ`). The difference `v = u − u₀(x)` solves a system of the same form with zero
data. §1.2's operator satisfies the hypotheses of §1.1's nonlinear theorem, with complex `t`, so
there is a solution holomorphic in `(t, z)` near `(0, x₀)`. Its conjugate solves the same problem,
because the data commute with conjugation, so by uniqueness it is real on real points, and its
restriction is the real solution. For uniqueness, the equation determines every derivative
`∂ₜ^k∂ₓ^β u(0, x₀)` from the derivatives of the data, so two analytic solutions agree near
`(0, x₀)`, and on the ball by the identity theorem, since a ball is connected.

*Needs:* §§1.1–1.2; Tau Ceti `AnalyticAt.exists_complexification_pi`; Mathlib
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**

- `n = N = 1`, `A = 1`, `b = 0`: `u(t, x) = u₀(x + t)`.
- `n = N = 1`, `A(t, x, u) = u`, `b = 0`, `u₀(x) = x`: `u = x/(1 − t)`, since `∂ₜu = x/(1 − t)²` and
  `u∂ₓu = x/(1 − t)²`. The solution is analytic for `t < 1` and blows up at `t = 1`, so the theorem
  is local in time.

### 1.4 Noncharacteristic hypersurfaces, higher order and linear equations

Let `P = Σ_{|α| ≤ m} a_α(x)∂^α` on an open set of `ℝ^k` with principal symbol
`p_m(x, ξ) = Σ_{|α| = m} a_α(x)ξ^α`. A `C¹` hypersurface `{φ = 0}` with `∇φ ≠ 0` is
*noncharacteristic* at `x` if `p_m(x, ∇φ(x)) ≠ 0`. In `Suggested.lean` an operator is
`Σ_{k ≤ m} a_k(x)(D^k u(x))`, with `a_k(x)` a linear form on `k`-linear maps and `D^k u` the `k`-th
Fréchet derivative, and `p_m(x, ξ) = a_m(x)(ξ ⊗ ⋯ ⊗ ξ)` (`symbolPower`). Prove:

- **Invariance.** Under a `C^m` diffeomorphism the principal symbol transforms as a function on the
  cotangent bundle, so being noncharacteristic does not depend on coordinates.
- **Formal determination.** If `S` is noncharacteristic at every point, the Cauchy data
  `∂_ν^j u|_S`, `j < m`, and `Pu` determine every derivative of a smooth solution on `S`.
- **Higher order.** The equation `∂ₜ^m u = G(t, x, (∂ₜ^j∂ₓ^β u)_{j < m, j + |β| ≤ m})` with `G`
  real-analytic and data `∂ₜ^j u(0, ·) = u_j`, `j < m`, real-analytic, has a unique real-analytic
  solution near `(0, x₀)`. The derivatives of order at most `m` become the unknowns. Differentiating
  the equation once in `t` makes the system linear in the derivatives of the unknowns, a quasilinear
  first-order system in normal form, with data at `t = 0` computed from the `u_j` and `G`. Its
  solution satisfies the relations between these unknowns,
  because their differences solve a linear system in normal form with zero data and vanish by §1.3's
  uniqueness.
- **Noncharacteristic data.** For `P` with real-analytic coefficients and a real-analytic
  hypersurface `S` noncharacteristic at `x₀`, the problem `Pu = f`, `∂_ν^j u|_S = g_j` (`j < m`),
  with real-analytic `f` and `g_j`, has a unique real-analytic solution near `x₀`. An analytic
  change of variables straightens `S` to `{y₁ = 0}`, and the coefficient of `∂_{y₁}^m` is then
  nonzero near `x₀`.
- **Uniform domain for linear equations.** Let the coefficients of `P` be holomorphic and bounded on
  a complex neighbourhood `W` of a compact set `K ⊂ ℝ^k`, and let `ψ` be real-analytic with level
  sets noncharacteristic on `K`. There are `δ > 0` and a complex neighbourhood `W′` of `K`,
  depending on `P`, `ψ`, `W` and `K` only, such that for every `λ` in a compact interval and every
  `f`, `g_j` holomorphic and bounded on `W`, the problem with data on `{ψ = λ}` has a solution
  holomorphic on `W′ ∩ {|ψ − λ| < δ}`, with `ψ` extended holomorphically. It need not extend to a
  neighbourhood of `K`: for `∂ₜ − ∂ₓ`, `ψ = t`, `K = [−1, 1]²` and `W` its complex
  `η`-neighbourhood, `0 < η ≤ 1/2`, the data `1/(x − 1 − 2η)` on `{t = 0}` give the solution
  `1/(x + t − 1 − 2η)`, singular at `(2η, 1) ∈ K`. Route:
  §1.1's linear theorem, whose interval of existence depends on the operator alone and not on the
  data.

*Needs:* §§1.1–1.3.

**Checks.**

- The wave equation `∂ₜ²u = ∂ₓ²u` becomes the first-order system in `(u, ∂ₜu, ∂ₓu)` with
  `∂ₜ(∂ₓu) = ∂ₓ(∂ₜu)`, whose solution with data `(u₀, u₁)` is d'Alembert's. When the equation is
  affine in the derivatives of order `m`, as here, the derivatives of order less than `m` suffice
  as unknowns.
- `{t = 0}` is characteristic for the heat operator `∂ₜ − ∂ₓ²`, whose principal symbol `−ξₓ²`
  vanishes at `(1, 0)`.

### 1.5 Kovalevskaya's example

Prove (`not_exists_analyticAt_heat`): the heat equation `∂ₜu = ∂ₓ²u` with `u(0, x) = 1/(1 − x)` has
no solution that is real-analytic at the origin.

Route: an analytic solution satisfies `∂ₜ^k u = ∂ₓ^{2k}u` near the origin, so
`∂ₜ^k u(0, 0) = ∂ₓ^{2k}(1/(1 − x))|_{x=0} = (2k)!`. The Taylor series of `t ↦ u(t, 0)` is then
`Σ_k (2k)!/k! t^k`, which diverges for every `t ≠ 0` because `(2k)!/k! ≥ k!`.

*Needs:* §1.4; Mathlib `HasFPowerSeriesAt` and `iteratedFDeriv`.

**Checks.**

- With `u(0, x) = e^x` the series is `Σ_k t^k/k!` and `u = e^{x+t}` solves the equation: the
  obstruction is the growth `(2k)!` of the derivatives of the data.

### Dependencies

Mathlib's integrals, contractions, holomorphic functions and Cauchy estimates; Tau Ceti's
complexification of real-analytic maps.

## Layer 2: Holmgren's theorem

Throughout, `P = Σ_{|α| ≤ m} a_α(x)∂^α` has real-analytic coefficients on an open set `Ω ⊆ ℝ^k`, and
`ᵗP v = Σ_α (−∂)^α(a_α v)` is its formal transpose.

### 2.1 Uniqueness across analytic hypersurfaces

Let `ψ` be real-analytic on `Ω` with level sets noncharacteristic for `ᵗP` on a compact `K ⊂ Ω`.
Prove (John, Chapter 3): there is `δ > 0`, depending on `P`, `ψ` and `K`, such that if `u ∈ C^m(Ω)`,
`Pu = 0`, and for some `λ`

`supp u ∩ {ψ < λ} ⊆ K ∩ {ψ ≥ λ − δ}`,

then `u = 0` on `{ψ < λ}`.

Route: by §1.4's uniform domain, for every polynomial `q` the problem `ᵗPv = q` with zero Cauchy
data on `{ψ = λ}` has a solution on a fixed neighbourhood of `K ∩ {λ − δ ≤ ψ ≤ λ}` when `δ` is
small. Put `w = v` on `{ψ < λ}` and `w = 0` elsewhere. Since `v` has zero Cauchy data, `w` has
`m − 1` continuous derivatives and bounded derivatives of order `m`, and `ᵗPw = q` on `{ψ < λ}` and
`0` beyond, almost everywhere. With a cutoff equal to `1` near the compact set
`cl(supp u ∩ {ψ < λ})`, which lies in `K ∩ {λ − δ ≤ ψ ≤ λ}`, integration by parts gives
`∫_{ψ<λ} u q = ∫ u ᵗPw = ∫ (Pu) w = 0`. By the Weierstrass theorem `u = 0` on `{ψ < λ}`.

*Needs:* §1.4; Mathlib `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints` and
`integral_bilinear_fderiv_right_eq_neg_left_of_integrable`.

**Checks.**

- For `P = ∂ₜ + ∂ₓ` and `ψ(t, x) = t`, `ᵗP = −(∂ₜ + ∂ₓ)`, the solution with zero data on `{t = λ}`
  is `v(t, x) = −∫_λ^t q(r, x − t + r) dr`, a polynomial when `q` is.

### 2.2 Holmgren's theorem

Prove (`holmgren`; John, Chapter 3; Hörmander I, Chapter 8): let `φ ∈ C¹(Ω)` with `{φ = 0}`
noncharacteristic at `x₀ ∈ Ω` and `φ(x₀) = 0`. If `u ∈ C^m(Ω)`, `Pu = 0` and `u = 0` on `{φ < 0}`,
then `u = 0` near `x₀`.

Route: choose linear coordinates with `x₀ = 0` and `∇φ(0)` along `e_k`, so that near `0` the set
`{φ = 0}` is a graph `x_k = h(x′)` with `h(0) = 0` and `∇h(0) = 0`. For every `η > 0`, `u` vanishes
on the cone `{x_k < −η|x′|}` near `0`, because `h(x′) ≥ −η|x′|` for small `x′`. Put
`ψ(x) = x_k + |x′|²`. The lens `{x_k ≥ −η|x′|, ψ ≤ λ}` is empty for `λ < −η²/4`, it lies in the ball
of radius `2η + 2√λ` for `0 ≤ λ ≤ 1` and `η ≤ 1`, and the level sets of `ψ` are noncharacteristic on
it for small `η` and `λ`, since noncharacteristic is an open condition and `∇ψ` is close to `e_k`
there. Increase `λ` from `−η²/4` to a small `λ₁ > 0` in steps smaller than §2.1's `δ`: at each step
`u = 0` on `{ψ < λ}` near `0`. For `λ₁ > 0`, `{ψ < λ₁}` is a neighbourhood of `0`. Noncharacteristic
for `P` is noncharacteristic for `ᵗP`, whose principal symbol is `(−1)^m p_m`.

*Needs:* §2.1.

**Checks.**

- Noncharacteristic is needed: for `P = ∂ₜ + ∂ₓ` and `φ = x − t`, `p_1(∇φ) = −1 + 1 = 0`, and
  `u = g(x − t)`, with `g = 0` on `(−∞, 0)` and `g > 0` on `(0, ∞)`, vanishes on `{φ < 0}` but not
  near `0`.

### 2.3 The sweeping lemma and John's global theorem

Let `ψ ∈ C(Ω × [0, 1])`, `S_λ = {x ∈ Ω : ψ(x, λ) = 0}`, and let `U ⊆ Ω` be open. Say that `u` has
*local uniqueness across* `S_λ` *off* `U` if for every `λ` and every `x ∈ S_λ ∖ U`, `u = 0` on
`{ψ(·, λ) < 0}` near `x` implies `u = 0` near `x`. Prove:

- **Sweeping lemma.** If `u` has local uniqueness across `S_λ` off `U`, `u = 0` on `U` and on
  `{ψ(·, 0) < 0}`, and `⋃_λ (S_λ ∖ U)` has compact closure in `Ω`, then `u = 0` on `{ψ(·, 1) < 0}`.
- **John's theorem** (John, Chapter 3; Hörmander I, Chapter 8). If moreover `ψ(·, λ) ∈ C¹` with
  `S_λ ∖ U` noncharacteristic for `P`, a solution `u ∈ C^m(Ω)` of `Pu = 0` with `u = 0` on
  `U ∪ {ψ(·, 0) < 0}` vanishes on `{ψ(·, 1) < 0}`.

Route: let `Λ` be the set of `λ` with `u = 0` on `{ψ(·, λ) < 0}`, which contains `0`. It is closed:
if `ψ(x, λ) < 0` then `ψ(x, μ) < 0` for `μ` near `λ`, by continuity. It is open in `[0, 1]`: if
`λ ∈ Λ`, local uniqueness gives a neighbourhood `W` of `S_λ ∖ U` on which `u = 0`. A point with
`ψ(x, μ) < 0 ≤ ψ(x, λ)` lies on some `S_ν` with `ν` between `λ` and `μ`, by the intermediate value
theorem, and as `μ → λ` such points not in `U` accumulate only on `S_λ ∖ U`, by compactness, so they
lie in `W` for `μ` near `λ`. No monotonicity in `λ` is needed. John's theorem is the sweeping lemma
with §2.2 as local uniqueness.

*Needs:* §2.2.

**Checks.**

- Domain of dependence of the wave equation. Let `u ∈ C²` solve `∂ₜ²u = Δu` for `t ≥ 0` with
  `u = ∂ₜu = 0` at `t = 0` on the unit ball `B`. Extended by `0` to `t < 0` it is `C²` near
  `{0} × B`, because `∂ₜ²u = Δu = 0` there at `t = 0`. Take `Ω = (−1, 1) × B`, `U = {t < 0}` and
  `ψ(t, x, λ) = t − λ((1 − ε)² − |x|²)/2`. Here `∇ψ = (1, λx)` with `|λx| < 1` on `S_λ ∖ U`, which
  is noncharacteristic for the wave operator. The conclusion is `u = 0` on `{0 ≤ t < (1 − |x|²)/2}`,
  inside the backward cone `{t < 1 − |x|}`.

### 2.4 Holmgren's theorem for distributions

Let `P` act on Mathlib's `Distribution` on `Ω` by `⟨Pu, χ⟩ = ⟨u, ᵗPχ⟩`; the continuity of `ᵗP` on
test functions is owned here unless Mathlib has it. Prove (Hörmander I, Chapter 8): §2.2 and §2.3
hold for `u ∈ 𝓓′(Ω)`, with "`u = 0` on an open set" in the sense of distributions.

Route: §2.1 for distributions, then §2.2 and §2.3 unchanged. Near the compact set
`supp u ∩ {ψ ≤ λ}`, `u` has finite order `ℓ`. Take `q = (λ − ψ)^M p` with `M > ℓ` and `p` a
polynomial. The solution `v` of `ᵗPv = q` with zero Cauchy data on `{ψ = λ}` then vanishes to order
`M + m` on `{ψ = λ}`, since the equation determines the normal derivatives. So `w = v` on `{ψ < λ}`,
`0` elsewhere, is `C^{M+m−1}`, and `⟨u, q 1_{ψ<λ}⟩ = ⟨u, ᵗPw⟩ = ⟨Pu, w⟩ = 0`, the pairings extending
to `C^{ℓ+m}` functions by continuity. For a test function `g` supported in `{ψ < λ}`, `g/(λ − ψ)^M`
is smooth with compact support; approximating it in `C^ℓ` on a compact set by polynomials `p_j`
gives `⟨u, g⟩ = 0`. Polynomials are dense in `C^ℓ` on compact sets: convolve with Gaussians, which
gives entire functions whose Taylor polynomials converge with all derivatives on compact sets.

*Needs:* §§2.1–2.3; Mathlib `Distribution` and `Distribution.lineDerivCLM`.

**Checks.**

- `k = 1`, `P = d/dx`, `u = δ_a` with `a > 0`: `Pu = δ_a′ ≠ 0`, and the theorem says nothing;
  `u = H(x − a)` has `Pu = δ_a`. A distribution with `Pu = 0` on `(−1, 1)` vanishing on `(−1, 0)` is
  a constant, hence `0`.

### Dependencies

Layer 1; Mathlib's Stone–Weierstrass theorem, integration by parts and distributions.

## Layer 3: constant coefficients

Throughout, `P ∈ ℂ[ξ₁, …, ξ_d]` has degree `m` and principal part `P_m`, and `θ ∈ ℝ^d ∖ {0}`.

### 3.1 Hyperbolic polynomials

`P` is *hyperbolic with respect to* `θ` (`IsHyperbolicWrt`) if `P_m(θ) ≠ 0` and there is `τ₀` with
`P(ξ + iτθ) ≠ 0` for all real `ξ` and `τ < −τ₀`. Prove (Gårding 1951; Hörmander II, Chapter 12):

- **Gårding's lower bound** (`IsHyperbolicWrt.norm_eval_ge`). For `τ < −τ₀`,
  `|P(ξ + iτθ)| ≥ |P_m(θ)|(−τ − τ₀)^m`.
- **The principal part** (`IsHyperbolicWrt.exists_isHyperbolic`). `P_m` is hyperbolic with respect
  to `θ`, and `P_m = P_m(θ)·p` with `p` a real polynomial that is hyperbolic in the direction `θ` in
  the sense of Tau Ceti's `MvPolynomial.IsHyperbolic`: homogeneous of degree `m`, `p(θ) > 0`, and
  `s ↦ p(ξ + sθ)` has only real roots.
- **The cone.** Let `Γ = Γ(P_m, θ)` be the component of `θ` in `{y ∈ ℝ^d : P_m(y) ≠ 0}`, which is
  the library's `gardingCone p θ`. It is an open convex cone, and `P` is hyperbolic with respect to
  every `θ′ ∈ Γ`.
- **Strict hyperbolicity.** If `s ↦ P_m(ξ + sθ)` has `m` distinct real roots for every `ξ` not
  parallel to `θ`, then `P_m + Q` is hyperbolic with respect to `θ` for every `Q` of degree less
  than `m`.

Route: `z ↦ P(ξ + zθ)` is a polynomial of degree `m` with leading coefficient `P_m(θ)`, and each
root `z = σ + iτ` gives `P((ξ + σθ) + iτθ) = 0`, so `τ ≥ −τ₀`; the lower bound is the product over
the roots. For the principal part, `P_m(ξ + sθ) = lim_{r→∞} r^{−m}P(rξ + rsθ)`, so by Hurwitz's
theorem its roots in `s` are limits of roots of `s ↦ P(rξ + rsθ)`, whose imaginary parts are at
least `−τ₀/r`. So they lie in the closed upper half-plane, and applying this at `−ξ`, where the
roots are their negatives by homogeneity, shows that they are real; then `P_m(ξ)/P_m(θ) = ∏(−s_k)`
is real. For the cone, the homogeneous case is the library's `IsHyperbolic.of_mem_gardingCone` and
`convex_gardingCone`. For `P` itself, Gårding's argument shows that `P(ξ + iη) ≠ 0` for every
`η ∈ −τ₁θ − Γ`, with `τ₁` depending on `P` and `θ`, and `τθ′` lies in that set for `τ` very
negative. For strict hyperbolicity, write `ξ = ξ⊥ + cθ` with `ξ⊥ ⊥ θ`, which shifts the roots by
`c`. For large `|ξ⊥|` the roots of `P(ξ⊥ + sθ)` lie within `O(1)` of the simple real roots of
`P_m(ξ⊥ + sθ)`, whose gaps grow like `|ξ⊥|`, by Rouché's theorem; for bounded `ξ⊥` all roots are
bounded.

*Needs:* Tau Ceti `MvPolynomial.IsHyperbolic`, `MvPolynomial.gardingCone`,
`MvPolynomial.IsHyperbolic.of_mem_gardingCone` and `MvPolynomial.IsHyperbolic.convex_gardingCone`.

**Checks.**

- `P = ξ₁` (`D₁`), `θ = e₁`: `|ξ₁ + iτ| ≥ |τ|`, so `τ₀ = 0`.
- Wave operator `∂ₜ² − Δ`: `P(ξ) = −ξ₀² + |ξ′|²`, `P_m(θ) = −1`, the roots of `s ↦ P(ξ + sθ)` are
  `−ξ₀ ± |ξ′|`, and `Γ = {ξ₀ > |ξ′|}`.
- Heat operator `∂ₜ − Δ`: `P(ξ) = iξ₀ + |ξ′|²`, `P(ξ + iτθ) = iξ₀ − τ + |ξ′|² ≠ 0` for `τ < 0`, but
  `P_m(θ) = 0`: not hyperbolic. The backward heat operator has `P(ξ + iτθ) = 0` at `ξ₀ = 0`,
  `τ = −|ξ′|²`.
- Schrödinger `∂ₜ − iΔ`: `P(ξ) = i(ξ₀ + |ξ′|²)` vanishes at `ξ + iτθ` only for `τ = 0`, and
  `P_m(θ) = 0`: not hyperbolic.
- `∂ₜ² + ∂ₓ` (`P = −ξ₀² + iξ₁`): `P_m(θ) = −1`, but `(ξ₀ + iτ)² = iξ₁` has solutions with
  `−τ = (|ξ₁|/2)^{1/2}`: not hyperbolic.

### 3.2 The forward fundamental solution

Let `P` be hyperbolic with respect to `θ`, with `τ₀` as in §3.1. Prove (Hörmander II, Chapter 12):

- **Definition.** For `τ < −τ₀`, `E = e^{−τ⟨x, θ⟩}𝓕^{−1}[ξ ↦ 1/P(ξ + iτθ)]` is a distribution on
  `ℝ^d`, where `1/P(ξ + iτθ)` is smooth with every derivative of polynomial growth. It does not
  depend on `τ`.
- **Fundamental solution.** `P(D)E = δ`.
- **Support.** `supp E ⊆ Γ* = {x : ⟨x, y⟩ ≥ 0 for all y ∈ Γ}`, a closed convex cone with
  `⟨x, θ⟩ ≥ c|x|` on `Γ*` for some `c > 0`.

Route: for a test function `χ`, `⟨E, χ⟩ = (2π)^{−d} ∫ χ̃(ξ + iτθ)/P(ξ + iτθ) dξ` with
`χ̃(ζ) = ∫ e^{i⟨x, ζ⟩}χ(x) dx` entire; shifting `τ` is Cauchy's theorem, the integrand decaying in
`ξ` uniformly on compact sets of `τ`. If `supp χ ⊆ {⟨x, θ⟩ ≤ −η}`, then
`|χ̃(ξ + iτθ)| ≤ C_N(1 + |ξ|)^{−N}e^{τη}`, and the integral tends to `0` as `τ → −∞` by the lower
bound, so `supp E ⊆ {⟨x, θ⟩ ≥ 0}`. By §3.1, `P` is hyperbolic with respect to every `θ′ ∈ Γ`, and
the Fourier–Laplace integral is the same for `τθ` and `τθ′` with `τ` very negative, by Cauchy's
theorem along the segment between them; so `supp E` lies in every half-space `{⟨x, θ′⟩ ≥ 0}`.

*Needs:* §3.1; Mathlib `TemperedDistribution` and `TemperedDistribution.fourierMultiplierCLM`.

**Checks.**

- `d = 2`, wave operator `∂ₜ² − ∂ₓ²`: `E = ½H(t − |x|)`, supported in `Γ* = {t ≥ |x|}`.
- `d = 1`, `P(D) = ∂ₜ − 1` (`P = iξ₀ − 1`, `τ₀ = 1`): `E = H(t)e^t`, which is not tempered; the
  weight `e^{−τt}` is needed.

### 3.3 The Cauchy problem

Let `P` be hyperbolic with respect to `θ` and `H_θ = {x : ⟨x, θ⟩ ≥ 0}`. Prove (Gårding 1951;
Hörmander II, Chapter 12):

- **Forward solutions** (`IsHyperbolicWrt.existsUnique_forward`). For every smooth `f` supported in
  `H_θ`, `P(D)u = f` has exactly one smooth solution supported in `H_θ`, namely `u = E ∗ f`.
- **Weighted estimate.** For `u ∈ C_c^∞(ℝ^d)` and `τ < −τ₀`,
  `‖e^{τ⟨·, θ⟩}u‖_{L²} ≤ ‖e^{τ⟨·, θ⟩}P(D)u‖_{L²}/(|P_m(θ)|(−τ − τ₀)^m)`.
- **The Cauchy problem.** For `θ = (1, 0, …, 0)`, smooth `f` on `[0, ∞) × ℝⁿ` and smooth `g_j` on
  `ℝⁿ`, `j < m`, there is exactly one smooth `u` on `[0, ∞) × ℝⁿ` with `P(D)u = f` and
  `D_t^j u(0, ·) = g_j`.

Route: `E ∗ f` is defined because `supp E ⊆ Γ*` and `{y ∈ supp f : x − y ∈ Γ*}` is compact for every
`x`. If `P(D)u = 0` with `supp u ⊆ H_θ`, then `u = E ∗ P(D)u = 0`. The weighted estimate is
Plancherel's theorem for `w = e^{τ⟨·, θ⟩}u`, since `e^{τ⟨x, θ⟩}P(D)u = P(D + iτθ)w` and §3.1's lower
bound holds. For the Cauchy problem, the equation determines `D_t^j u(0, ·)` for `j ≥ m` from the
`g_j` and `f`, because `P_m(θ) ≠ 0`. For each `N`, take `w` with these derivatives for `j ≤ N`; then
`F = 1_{t ≥ 0}(f − P(D)w)` is `C^{N−m}`, and `u = w + E ∗ F` solves the problem in `C^{N′}`, with
`N′ → ∞` as `N → ∞` because `E` has finite order on compact sets. By uniqueness these solutions
agree, so `u` is smooth.

*Needs:* §§3.1–3.2; Mathlib `MeasureTheory.Lp.fourierTransformₗᵢ`; Tau Ceti `coordinateDeriv`.

**Checks.**

- `d = 2`, wave operator, `f = 0`, `g₀ = 0`, `g₁ = −i g` (`∂ₜu(0) = g`):
  `u(t, x) = ½∫_{x−t}^{x+t} g`.
- `P = D_t` (`d = 1`): `u(t) = ∫₀ᵗ i f`, and the weighted estimate reads
  `‖e^{τt}u‖ ≤ ‖e^{τt}u′‖/|τ|`.

### 3.4 Finite propagation speed

Prove (Hörmander II, Chapter 12): in §3.3's Cauchy problem, `u` vanishes at every point `(t, x)`
whose backward cone `(t, x) − Γ*` meets neither `supp f` nor `{0} × ⋃ⱼ supp g_j`. So the value of
`u` at `(t, x)` depends only on `f` on `((t, x) − Γ*) ∩ {t′ ≥ 0}` and on the `g_j` on
`{y : (0, y) ∈ (t, x) − Γ*}`.

Route: the backward cone of `(t, x)` meets `{t′ ≥ 0}` in a compact set, so a neighbourhood of
`(t, x)` has the same property. By uniqueness `u = w + E ∗ F` as in §3.3, with `w` chosen supported
in a given neighbourhood of `{0} × (⋃ⱼ supp g_j ∪ {y : (0, y) ∈ supp f})` (Borel's lemma with
cutoffs), and `(E ∗ F)(t, x)`
depends only on `F` on `(t, x) − Γ*`.

*Needs:* §§3.2–3.3.

**Checks.**

- Wave operator in `d = 1 + n`: `Γ* = {t ≥ |x|}`, the backward cone, speed `1`.
- `P(D) = (∂ₜ − ∂ₓ)(∂ₜ − 2∂ₓ)`, `P(ξ) = −(ξ₀ − ξ₁)(ξ₀ − 2ξ₁)`: `Γ = {ξ₀ > max(ξ₁, 2ξ₁)}`, and `Γ*`
  is the sector of `t ≥ 0` between the lines `x = −t` and `x = −2t`. The value `u(t, x)` depends on
  the data on `[x + t, x + 2t]`: the waves `g(x + t)` and `g(x + 2t)` move left at speeds `1` and
  `2`.

### Dependencies

Tau Ceti's hyperbolic polynomials and Gårding cones; Mathlib's tempered distributions, Fourier
transform and Fourier multipliers.

## Layer 4: necessary conditions

### 4.1 Seidenberg's growth lemma

Prove (`seidenberg_growth`; Hörmander II, its appendix on the Seidenberg–Tarski theorem): a function
`f` on a half-line `(a, ∞)` with semialgebraic graph is either `0` on some `(b, ∞)` or satisfies
`f(t)/(A t^q) → 1` as `t → ∞` for some `A ≠ 0` and rational `q`. Also prove the source of such
functions: if `S ⊆ ℝ^{k+1}` is semialgebraic, then `r ↦ sup{g(y) : (r, y) ∈ S}` for a polynomial
`g`, where finite, has semialgebraic graph.

Route: the second statement is the Tarski–Seidenberg theorem, the library's
`HasSemialgebraicProjections ℝ`, applied to the formula that defines the supremum. For the first,
the graph has empty interior in `ℝ²`, so `Q(t, f(t)) = 0` for a nonzero polynomial `Q`
(`IsSemialgebraic.exists_ne_zero_polynomial_of_interior_eq_empty`). For large `t` the leading
coefficient and the discriminant of `Q(t, ·)` (after removing repeated factors) do not vanish, so
`Q(t, ·)` has finitely many simple real roots depending continuously on `t`. The sets where `f`
equals the `k`-th root are semialgebraic, hence finite unions of intervals and points, so `f` is
eventually one root `r(t)`. Put `t = s^{−1}` and scale `y` by a power of `s` so that the roots of
the rescaled polynomial stay bounded and form a holomorphic curve in the symmetric power of `ℂ` near
`s = 0`. The holomorphic Puiseux theorem `exists_pos_mdifferentiableOn_ofFn_eq_add_pow_factorial`
gives `r(σ^{−N}) = σ^{−K} h(σ)` with `h` holomorphic near `0`; the first nonzero Taylor coefficient
of `h` gives `A` and `q`.

*Needs:* Tau Ceti `IsSemialgebraic`,
`IsSemialgebraic.exists_ne_zero_polynomial_of_interior_eq_empty`, `HasSemialgebraicProjections` and
`exists_pos_mdifferentiableOn_ofFn_eq_add_pow_factorial`.

**Checks.**

- `f(t) = √(t² + 1) − t`: `f(t)·2t → 1`, so `A = 1/2`, `q = −1`.
- `f = log` has graph not semialgebraic, and indeed no such asymptotics.

### 4.2 Necessity in Gårding's theorem

Let `θ = (1, 0, …, 0)`. The Cauchy problem for `P(D)` on `{t = 0}` is `C^∞` *well-posed* if for all
smooth `g_0, …, g_{m−1}` on `ℝⁿ` there is exactly one smooth `u` on `[0, ∞) × ℝⁿ` with `P(D)u = 0`
and `D_t^j u(0, ·) = g_j`, and for every compact `K ⊂ [0, ∞) × ℝⁿ` and `k` there are a compact
`K′ ⊂ ℝⁿ`, `k′` and `C` with `sup_K Σ_{|α| ≤ k}|∂^α u| ≤ C Σ_j sup_{K′} Σ_{|β| ≤ k′}|∂^β g_j|`.
Prove (Gårding 1951; Hörmander II, Chapter 12):

- **Logarithmic bound gives hyperbolicity** (`isHyperbolicWrt_of_log_bound`). If `P_m(θ) ≠ 0` and
  every `P(ξ + iτθ) = 0` with real `ξ` has `−τ ≤ C log(2 + |ξ|) + C`, then `P` is hyperbolic with
  respect to `θ`.
- **Gårding's theorem.** The Cauchy problem is `C^∞` well-posed if and only if `P` is hyperbolic
  with respect to `θ`.

Route: sufficiency is §§3.3–3.4, the estimate coming from the representation `u = w + E ∗ F`. For
the logarithmic bound, with `m ≥ 1` (for `m = 0` there are no roots),
`μ(r) = inf{τ : P(ξ + iτθ) = 0, |ξ| ≤ r}` is finite, since `z ↦ P(ξ + zθ)` has degree `m`. It is
nonincreasing, has semialgebraic graph by §4.1, and is at least `−C log(2 + r) − C`. By §4.1 it is
eventually `0` or `∼ A r^q`, and a power that tends to `−∞` would contradict the logarithmic bound,
so `μ` is bounded below. For necessity: if `P_m(θ) = 0`, write `P = Σ_{j ≤ m′} p_j(ξ′)ξ₀^j` with
`m′ < m` and `p_{m′} ≠ 0`; the equation at `t = 0` gives `p_{m′}(D′)g_{m′} = −Σ_{j<m′} p_j(D′)g_j`,
which fails for `g_j = 0` (`j < m′`) and `g_{m′} = e^{i⟨x, η⟩}` with `p_{m′}(η) ≠ 0`. If
`P(ζ₀, ξ′) = 0` with `ξ′` real, then `u = e^{i(tζ₀ + ⟨x, ξ′⟩)}` solves the equation with data
`ζ₀^j e^{i⟨x, ξ′⟩}`, and the well-posedness estimate at a point `(T, 0)` gives
`e^{−T Im ζ₀} ≤ C(1 + |ξ′|)^{N}`, since `|ζ₀| ≤ C(1 + |ξ′|)`. This is the logarithmic bound.

*Needs:* §§3.1–3.4, §4.1.

**Checks.**

- `∂ₜ² + ∂ₓ`: `−τ = (|ξ₁|/2)^{1/2}` on the roots, a power `q = 1/2` as §4.1 predicts, so not even
  the logarithmic bound holds.
- Heat operator: `P_m(θ) = 0`, and the data `g₁` of the two-data problem are not free, since
  `∂ₜu(0) = Δg₀`.

### 4.3 Hadamard's example and Petrowsky's condition

Prove (Hörmander II, Chapter 12):

- **Hadamard's example.** `u_k(t, x) = k^{−1}e^{−√k} sinh(kt) sin(kx)` solves `∂ₜ²u + ∂ₓ²u = 0` with
  `u_k(0) = 0` and `∂ₜu_k(0) = e^{−√k} sin(kx)`, which tend to `0` with all derivatives, while
  `sup_x |u_k(t, x)| → ∞` for every `t > 0`.
- **Petrowsky's condition.** For a system `∂ₜu = P(D_x)u`, `P(ξ)` an `N × N` matrix of polynomials,
  the following are equivalent: (a) `sup_ξ max Re spec P(ξ) < ∞`; (b)
  `max Re spec P(ξ) ≤ C log(2 + |ξ|) + C`; (c) for every `s` there are `s′` and `C` with
  `‖u(t)‖_s ≤ C‖u(0)‖_{s′}` for `0 ≤ t ≤ T`.

Route: for Petrowsky's condition, (b) implies (a) by §4.1 applied to
`r ↦ sup{Re λ : det(λ − P(ξ)) = 0, |ξ| ≤ r}`; (a) implies (c) by the Schur form `P = U(Δ + R)U*`
with `Δ` diagonal and `R` strictly upper triangular: the Dyson expansion of `e^{t(Δ + R)}` in powers
of `R` stops after `N` terms, and `‖R‖ ≤ 2‖P(ξ)‖`, so `‖e^{tP(ξ)}‖ ≤ e^{tα} Σ_{k<N}(2t‖P(ξ)‖)^k/k!`
with `α` the bound in (a). (c) implies (b) because the solution operator is the Fourier multiplier
`e^{tP(ξ)}`, whose norm is at least `e^{t Re λ}` for every eigenvalue `λ` of `P(ξ)`.

*Needs:* §4.1; Mathlib `NormedSpace.exp`.

**Checks.**

- Heat `∂ₜu = Δu`: `P(ξ) = −|ξ|²`, (a) holds, not hyperbolic; Schrödinger `∂ₜu = iΔu`: `Re = 0`.
- The system `∂ₜu = [[0, 1], [0, 0]]∂ₓu + [[0, 0], [1, 0]]u` has `P(ξ) = [[0, iξ], [1, 0]]` with
  eigenvalues `±(iξ)^{1/2}`, of real part `±(|ξ|/2)^{1/2}`: (b) fails, though `[[0, 1], [0, 0]]` has
  real eigenvalues (§5.2).

### 4.4 The Lax–Mizohata theorem

Let `P = Σ_{|α| ≤ m} a_α(t, x)D^α` have smooth coefficients near `(0, x₀)`, with
`p_m(t, x, 1, 0) ≠ 0`. Call the Cauchy problem on `{t = 0}` `C^∞` well-posed near `(0, x₀)` if
§4.2's definition holds with data supported near `x₀` and estimates on compact sets near `(0, x₀)`.
Prove (Lax 1957; Mizohata 1961): if it is, then for all `(t, x)` near `(0, x₀)` and real `ξ` the
roots `τ` of `p_m(t, x, τ, ξ) = 0` are real.

Route: suppose a nonreal root at some `(t₁, x₁, ξ₁)`. Roots at `−ξ` are the negatives of roots at
`ξ`, so there is one with negative imaginary part. Roots depend continuously on `(t, x, ξ)`, and on
an open dense set their multiplicities are locally constant, so there is a nearby point where a root
`λ` with `Im λ < 0` is smooth with constant multiplicity `r`. Build asymptotic solutions
`u_ρ = e^{iρφ} Σ_{l ≤ L} ρ^{−l/r} a_l` concentrated near the point: `φ` solves `∂ₜφ = λ(t, x, ∇φ)`
to high order at `x = x₁` along `t`, with `Im ∇²φ` positive definite so that `e^{iρφ}` is Gaussian
in `x`, and the amplitudes solve transport equations along `x = x₁`. Then `P u_ρ = O(ρ^{−L′})` near
the point while `|u_ρ|` grows like `e^{cρt}`, against data of size polynomial in `ρ`. This
contradicts the well-posedness estimate after a cutoff, using §4.2's uniqueness for the error. Lax's
case is `r = 1`.

*Needs:* §4.2.

**Checks.**

- Cauchy–Riemann `∂ₜ + i∂ₓ = iD_t − D_x`: the principal symbol `iτ − ξ` has the nonreal root
  `τ = −iξ`, and the problem is ill-posed, as Hadamard's example shows for the Laplacian
  `(∂ₜ + i∂ₓ)(∂ₜ − i∂ₓ)`.

### Dependencies

Layer 3; Tau Ceti's semialgebraic sets, Tarski–Seidenberg and holomorphic Puiseux theorem;
Mathlib's matrix exponential.

## Layer 5: constant-coefficient first-order systems

Throughout, `Aʲ` (`j = 1, …, n`) and `B` are constant `N × N` complex matrices, acting on `ℂᴺ` with
its standard inner product, `A(ξ) = Σⱼ ξⱼAʲ`, and the system is `∂ₜu = Σⱼ Aʲ∂ⱼu + Bu`. Its solution
operator is the Fourier multiplier `e^{t(iA(ξ) + B)}`.

### 5.1 Kreiss' theorem

Prove (Kreiss 1962; Benzoni-Gavage and Serre, Chapter 1): the following are equivalent for the
system with `B = 0`.

- (a) `L²` well-posedness: `sup_ξ ‖e^{iA(ξ)}‖ < ∞`. Since `e^{itA(ξ)} = e^{iA(tξ)}`, this bounds the
  solution operators uniformly for all real `t`, forward and backward.
- (b) Uniform diagonalizability: every `A(ξ)` has real eigenvalues, and `A(ξ) = T(ξ)D(ξ)T(ξ)^{−1}`
  with `D(ξ)` diagonal and `‖T(ξ)‖‖T(ξ)^{−1}‖` bounded independently of `ξ`.
- (c) A symmetrizer (`uniformBound_iff_exists_symmetrizer` states (a) ⟺ (c)): there are Hermitian
  `H(ξ)`, homogeneous of degree `0`, with `c ≤ H(ξ) ≤ C` for constants `0 < c ≤ C` and `H(ξ)A(ξ)`
  Hermitian.
- (d) The resolvent condition: `‖(z − iA(ξ))^{−1}‖ ≤ K/|Re z|` for all `ξ` and all `z` with
  `Re z ≠ 0`.

Moreover, if `sup_ξ ‖e^{iA(ξ)}‖ ≤ K`, `H` in (c) can be chosen with `K^{−2} ≤ H(ξ) ≤ K²`.

Route: (a) ⇒ (c): for each `ξ` on the unit sphere, `H(ξ)` is a limit point, as `T → ∞`, of the
averages `(2T)^{−1}∫_{−T}^{T} e^{itA(ξ)}* e^{itA(ξ)} dt`. These lie between `K^{−2}` and `K²`, and
the limit satisfies `e^{isA(ξ)}* H(ξ) e^{isA(ξ)} = H(ξ)` for all `s`. Differentiating at `s = 0`
gives `HA = A*H`. Extend `H` homogeneously. (c) ⇒ (a): `⟨H(ξ)v(t), v(t)⟩` is constant along
`v′ = iA(ξ)v`. (c) ⇒ (b): `H^{1/2}A(ξ)H^{−1/2}` is Hermitian; diagonalize it by a unitary `U` and
take `T = H^{−1/2}U`. (b) ⇒ (a) is direct. (a) ⟺ (d) is FiniteDifferenceStabilityAndMethodOfLines
§3.4 applied to `±iA(ξ)`: its half-plane Kreiss constant bounds `sup_{t ≥ 0}‖e^{±itA(ξ)}‖` up to the
factor `eN`, uniformly in `ξ`.

*Needs:* FiniteDifferenceStabilityAndMethodOfLines §3.4; Mathlib `NormedSpace.exp`, `CFC.sqrt` and
`Matrix.IsHermitian.spectral_theorem`.

**Checks.**

- `n = 1`, `A¹ = diag(1, −1)`: `e^{iξA¹}` is unitary, and `H = 1`.
- `n = 1`, `A¹ = [[0, 1], [0, 0]]`: `e^{iξA¹} = [[1, iξ], [0, 1]]` has norm about `|ξ|`, so (a)
  fails; `A¹` has the real eigenvalue `0` but is not diagonalizable, so (b) fails; and
  `‖(z − iξA¹)^{−1}‖` is about `|ξ|/|z|²`, so (d) fails.
- `n = 2`, `A¹ = diag(1, −1)`, `A² = [[0, 1], [1, 0]]`: `A(ξ)` is Hermitian, and `H = 1` works for
  every `ξ`.

### 5.2 Lower-order terms and weak hyperbolicity

The system is *strongly hyperbolic* when §5.1's conditions hold, *weakly hyperbolic* when every
`A(ξ)` has real eigenvalues, and *strictly hyperbolic* when every `A(ξ)`, `ξ ≠ 0`, has `N` distinct
real eigenvalues. Prove (Kreiss 1962; Benzoni-Gavage and Serre, Chapter 1):

- **Stability under lower-order terms.** If the system is strongly hyperbolic, then for every `B` it
  is `L²` well-posed with `‖u(t)‖_{L²} ≤ K² e^{K²‖B‖ |t|}‖u(0)‖_{L²}`. Route: §5.1's `H` gives
  `d/dt⟨Hv, v⟩ ≤ 2K²‖B‖⟨Hv, v⟩` for `v′ = (iA(ξ) + B)v`.
- **Strict implies strong.** A strictly hyperbolic system is strongly hyperbolic. Route: the
  eigenprojections of `A(ξ)` are continuous on the unit sphere, by the holomorphic functional
  calculus on circles around the simple eigenvalues, so `H(ξ) = Σ_k P_k(ξ)*P_k(ξ)` is a symmetrizer.
- **Weak hyperbolicity loses derivatives.** A weakly hyperbolic system with `B = 0` satisfies
  `‖e^{iA(ξ)}‖ ≤ C(1 + |ξ|)^{N−1}`, so it is well-posed from `H^{s+N−1}` to `Hˢ` for every real `s`.
  If some `A(ξ₀)` has a Jordan block of size `r ≥ 2`, there is a `B` for which Petrowsky's condition
  of §4.3 fails, and with it statement (c) of §4.3: no `H^{s′}` norm of the data bounds `‖u(t)‖_s`.

Route for the last statement: the bound is §4.3's Schur estimate with `α = 0`. For the
counterexample, take a Jordan chain `e₁, …, e_r` of `iA(ξ₀)` at `iλ` and let `B` map `e₁` to `e_r`
and vanish on the other vectors of a Jordan basis. The block of `iA(ξ₀) + εB` on the chain has
characteristic polynomial `(μ − iλ)^r − ε`, so its eigenvalues are `iλ + ε^{1/r}ω` with `ω` the
`r`-th roots of unity. At `ξ = ρξ₀`, `iA(ξ) + B = ρ(iA(ξ₀) + ρ^{−1}B)` has the eigenvalues
`iλρ + ωρ^{1−1/r}`, and `ω = 1` gives the real part `ρ^{1−1/r}`, unbounded because `r ≥ 2`.

*Needs:* §4.3, §5.1.

**Checks.**

- `A¹ = [[0, 1], [0, 0]]` and `B = [[0, 0], [1, 0]]`: the example of §4.3, eigenvalues
  `±(iξ)^{1/2}`, real parts `±(|ξ|/2)^{1/2}`.
- `A¹ = [[0, 1], [0, 0]]` and `B = [[1, 0], [0, 0]]`:
  `e^{t(iξA¹ + B)} = [[e^t, iξ(e^t − 1)], [0, 1]]`, a loss of one derivative and no worse, because
  this `B` does not map the start of the chain to its end.

### 5.3 Brenner's theorem

Let the `Aʲ` be Hermitian. The system with `B = 0` is *well-posed in* `Lᵖ`, `1 ≤ p ≤ ∞`, if
`‖u(t)‖_{Lᵖ} ≤ C‖u(0)‖_{Lᵖ}` for `0 ≤ t ≤ 1` and `u(0) ∈ L² ∩ Lᵖ` (for `p = ∞`, bounded uniformly
continuous `u(0)`). Prove (Brenner 1966): the system is well-posed in `Lᵖ` for some `p ≠ 2` if and
only if the `Aʲ` commute pairwise, and then it is well-posed in every `Lᵖ`.

Route: commuting Hermitian matrices are diagonalized by one unitary, which decouples the system into
transport equations `∂ₜv_k = Σⱼ λ_k^j ∂ⱼv_k`, solved by translations. Conversely, on the open dense
set where the eigenvalues of `A(ξ)` have locally constant multiplicities they are smooth. If all of
them had zero Hessian there, then for `ξ₁` in that set and each `l` the eigenvalues `μ_k(t)` of
`A(ξ₁) + tAˡ`, with eigenprojections `Π_k` of ranks `m_k`, would satisfy
`0 = Σ_k m_kμ_kμ_k″ = Σ_{k≠k′}‖Π_kAˡΠ_{k′}‖²` at `t = 0`, by the second-order perturbation formula
`m_kμ_k″ = 2Σ_{k′≠k}tr(Π_kAˡΠ_{k′}Aˡ)/(μ_k − μ_{k′})`. So `Aˡ` would commute with `A(ξ₁)` for a
dense set of `ξ₁`, hence with every `Aʲ`. So if the `Aʲ` do not commute, some eigenvalue `λ` has
nonzero Hessian at some `ξ₀` of that set. Choose `ξ₀` where the rank `k ≥ 1` of the Hessian is
locally constant, and localize with a cutoff `χ` and the eigenprojection. The multiplier norm on
`Lᵖ` is invariant under dilations, and `e^{iA(Rξ)} = e^{iRA(ξ)}`. So well-posedness would bound the
`Lᵖ` norm of `e^{iRλ(D)}χ(D)f` uniformly in `R`, for a fixed `f`. Stationary phase in the `k`
directions where the Hessian of `λ` is nondegenerate (DispersiveHarmonicAnalysis §10.2, in its
uniform version) shows that this function has size about `R^{−k/2}` on a set of measure about `R^k`.
Its `Lᵖ` norm is about `R^{k(1/p − 1/2)}`, unbounded for `p < 2`; `p > 2` follows by duality.

*Needs:* DispersiveHarmonicAnalysis §10.2; Mathlib `MeasureTheory.Lp`.

**Checks.**

- `n = 1`: a single matrix commutes with itself, and the solution is a sum of translates of the
  components of `u(0)` in an eigenbasis, so the system is well-posed in every `Lᵖ`.
- The two-dimensional acoustics system, `u = (p, v₁, v₂)`, `A¹ = e₁₂ + e₂₁`, `A² = e₁₃ + e₃₁`:
  `A¹A² ≠ A²A¹` (the `(2, 3)` entry of `A¹A²` is `1`, that of `A²A¹` is `0`), and the eigenvalues of
  `A(ξ)` are `0` and `±|ξ|`. It is not well-posed in `Lᵖ` for `p ≠ 2`, which is the classical `Lᵖ`
  failure for the wave equation in two dimensions.

### 5.4 Rauch's theorem

Prove (Rauch 1986):

- **Linear systems.** For Hermitian `Aʲ` and `B = 0`, the estimate `‖∇u(t)‖_{L¹} ≤ C‖∇u(0)‖_{L¹}`,
  `0 ≤ t ≤ 1`, holds for all smooth compactly supported data if and only if the `Aʲ` commute.
- **Quasilinear systems.** Let `Aʲ(u)` be smooth near a constant state `ū`, with `Aʲ(ū)` Hermitian.
  Suppose that for every `φ ∈ C_c^∞(ℝⁿ, ℂᴺ)` there are solutions `u^ε` of `∂ₜu + Σⱼ Aʲ(u)∂ⱼu = 0` on
  `[0, 1] × ℝⁿ` with `u^ε(0) = ū + εφ`, smooth in `(ε, t, x)` for small `|ε|`, with `u⁰ = ū` and
  `u^ε − ū` supported in a compact set independent of `ε`, and that
  `‖∇u^ε(t)‖_{L¹} ≤ C‖∇u^ε(0)‖_{L¹}` with `C` independent of `φ` and `ε`. Then the matrices `Aʲ(ū)`
  commute. In particular, `BV` estimates fail in several space dimensions for systems whose
  Jacobians at a constant state do not commute.

Route: in the linear case each `∂ₖu` solves the system. Brenner's test functions in §5.3 have
Fourier transforms supported near `ξ₀`, and choosing `ξ₀` with `ξ₀,ₖ ≠ 0` for some `k` makes them
derivatives `∂ₖφ` of Schwartz functions; so the `L¹` estimate for `∇u` gives §5.3's estimate at
`p = 1` on those functions, which is all §5.3's route uses. In the quasilinear case
`v = ∂_εu^ε|_{ε=0}` solves `∂ₜv + Σⱼ Aʲ(ū)∂ⱼv = 0` with `v(0) = φ`, and `ε^{−1}∇(u^ε − ū) → ∇v` in
`L¹` uniformly in `t`, so the linear estimate holds.

*Needs:* §5.3.

**Checks.**

- `n = 1`: one matrix, and `BV` estimates hold (each component in an eigenbasis is translated).
- The isentropic Euler equations in two space dimensions, in the unknowns `(cρ/ρ̄, v)` at a state at
  rest `(ρ̄, 0)` with sound speed `c`: the matrices `Aʲ(ū)` are `c` times those of the acoustics
  system of §5.3, so they do not commute.

### Dependencies

Layer 4; FiniteDifferenceStabilityAndMethodOfLines §3.4; DispersiveHarmonicAnalysis §10.2; Mathlib's
matrix exponential, spectral theorem and `Lᵖ` spaces.

## Layer 6: symmetrizable systems in `Hˢ`

Throughout, `Lu = ∂ₜu + Σⱼ Aʲ(t, x)∂ⱼu + B(t, x)u` is a first-order system on `[0, T] × ℝⁿ` with a
symmetrizer `S` (Conventions; `SymmetrizableSystem`). All constants depend on `n`, `T`, `s`, the
bound `c` of `S` and finitely many `C_b^∞` seminorms of `Aʲ`, `B` and `S`.

### 6.1 Friedrichs' commutator lemma at real order

Multiplication by `a ∈ C_b^∞(ℝⁿ, V →L[ℂ] V)` is `Op(a)` for a symbol of order `0` independent of
`ξ`, so it is bounded on every `Hˢ` by PseudodifferentialOperators §5.1, which takes this from
ComplexKahlerGeometry §5.4. Let `J_ε u = φ_ε ⋆ u` be the Friedrichs mollifier of
CompressibleEulerEquations §4.4, the Fourier multiplier `φ̂(εD)`. That section's Friedrichs lemma
on `ℝⁿ`, applied through `V ≅ ℝ^{2N}` (an orthonormal basis) to the real matrix of `a` and the real
vector `u`, gives
`‖[J_ε, a∂ⱼ]u‖₀ ≤ C‖u‖₀` for every `ε > 0` and `[J_ε, a∂ⱼ]u → 0` in `L²` as `ε → 0`. Tau Ceti
has the case of a scalar Schwartz coefficient `ψ` on `Hˢ` at every real order: for `J_ε = θ(εD)`
with `θ` a Schwartz function such as `φ̂`, `[J_ε, ψ]` maps `Hˢ` to `H^{s+1}` uniformly for
`|ε| ≤ 1`, and so does `[J_ε, ψ∂^m]` from `Hˢ` to `H^{s−|m|+1}`
(`TemperedDistribution.exists_besselPotential_smulLeftCLM_fourierMultiplierCLM_sub_eq_and_norm_le`
and its `iteratedLineDerivOp` form), and for `θ(0) = 1` the `J_ε` are bounded on `Hˢ` uniformly in
`ε` and tend strongly to the identity
(`TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto`).
Prove (Benzoni-Gavage and Serre, Chapter 2; Taylor II, Chapter 7), for `a ∈ C_b^∞(ℝⁿ, V →L[ℂ] V)`:

- **Commutators with `Λ^s`.** For every real `s`, `‖[Λ^s, a]u‖₀ ≤ C‖u‖_{s−1}` and
  `‖[Λ^s, a∂ⱼ]u‖₀ ≤ C‖u‖_s`.
- **Friedrichs mollifiers in `Hˢ`.** For every real `s`, `‖[J_ε, a∂ⱼ]u‖_s ≤ C‖u‖_s` for
  `0 < ε ≤ 1`, with `C` independent of `ε`, and `[J_ε, a∂ⱼ]u → 0` in `Hˢ` as `ε → 0` for every
  `u ∈ Hˢ`.

Route: `a` is a uniform symbol of order `0` and `Λ^s` one of order `s`, so the composition expansion
of PseudodifferentialOperators §4.1 makes `[Λ^s, a]` an operator with uniform symbol of order
`s − 1` and `[Λ^s, a∂ⱼ]` one of order `s`. PseudodifferentialOperators §5.1 maps them to `H⁰` from
`H^{s−1}` and `Hˢ`. For `J_ε`, the symbols `φ̂(εξ)` form a bounded family of order `0` and the
symbols `εξ ∂φ̂(εξ)` form a bounded family of order `0`, so the commutators `[J_ε, a∂ⱼ]` form a
bounded family of order `0`; the limit holds on `H^{s+1}`, which is dense.

*Needs:* PseudodifferentialOperators §2.1, §4.1, §5.1; CompressibleEulerEquations §4.4; Tau Ceti
`Symbol.quantizeUniformBesselPotentialSpace` and the `Hˢ` Friedrichs lemma above.

**Checks.**

- `a` constant: every commutator is `0`.
- `n = 1`, `s = 1`, `a = a(x)`: `[Λ, a]` has principal symbol `(1/i)∂_ξ⟨ξ⟩ ∂ₓa = −i ξ⟨ξ⟩^{−1}a′(x)`,
  of order `0`, as the expansion of PseudodifferentialOperators §4.1 gives.

### 6.2 Energy estimates

Prove (`SymmetrizableSystem.energy_estimate`; Benzoni-Gavage and Serre, Chapter 2; Rauch 2012,
Chapters 2–3): for every real `s` there is `C` such that every solution in `Hˢ` (Conventions;
`SymmetrizableSystem.IsSolution`) with source `f` continuous into `Hˢ` satisfies
`‖u(t)‖_s ≤ C(‖u(0)‖_s + ∫₀ᵗ ‖f(r)‖_s dr)` for `0 ≤ t ≤ T`. The same estimate holds backward in
time, and it holds for `f ∈ L¹((0, T), Hˢ)` and `u` continuous into `Hˢ` with
`u(t) − u(0) = ∫₀ᵗ (f(r) − Σⱼ Aʲ(r)∂ⱼu(r) − B(r)u(r)) dr` in `H^{s−1}`. `Suggested.lean` states
continuous sources.

Route: for `u_ε = J_εu`, the energy `E_ε(t) = Re⟨S Λ^s u_ε, Λ^s u_ε⟩` is differentiable, and `E_ε`
is comparable to `‖u_ε‖_s²` with constants `c` and `‖S‖`. In `E_ε′` the principal term
`−2Re Σⱼ⟨S Aʲ∂ⱼ w, w⟩`, `w = Λ^s u_ε`, equals `Σⱼ⟨∂ⱼ(S Aʲ)w, w⟩` by integration by parts, because
`S Aʲ` is Hermitian. The commutators `[Λ^s, Aʲ∂ⱼ]`, `[Λ^s, B]` and `[J_ε, Aʲ∂ⱼ]` are bounded by
§6.1, and `∂ₜS` is bounded. Grönwall's inequality, in integral form when `f` is only integrable
(then `E_ε` is absolutely continuous), and `ε → 0`.

*Needs:* §6.1; Mathlib's Grönwall inequality `norm_le_gronwallBound_of_norm_deriv_right_le`; Tau
Ceti's integral form `le_mul_exp_of_le_add_mul_integral`.

**Checks.**

- `S = 1`, `Aʲ` constant Hermitian, `B = 0`, `f = 0`: the energy is conserved,
  `‖u(t)‖_s = ‖u(0)‖_s`, in every `Hˢ`.
- `n = 1`, `N = 1`, `A¹ = a(x)` real, `B = 0`: the transport equation `∂ₜu + a∂ₓu = 0`, whose `L²`
  norm satisfies `d/dt‖u‖₀² = ∫ a′|u|²`.

### 6.3 Existence by duality, and weak = strong

A *weak solution* on `[0, T]` is `u ∈ L²((0, T), L²)` with
`∫₀ᵀ⟨u, L*φ⟩ dt = ∫₀ᵀ⟨f, φ⟩ dt + ⟨u₀, φ(0)⟩` for all smooth `φ` with compact support in
`[0, T) × ℝⁿ`, where `L*φ = −∂ₜφ − Σⱼ ∂ⱼ(Aʲ*φ) + B*φ`. Prove (Friedrichs 1944; Benzoni-Gavage and
Serre, Chapter 2; Rauch 2012, Chapters 2–3):

- **The adjoint is symmetrizable.** `S^{−1}` symmetrizes the coefficients `Aʲ*` of `L*`, since
  `S Aʲ = Aʲ*S` gives `S^{−1}Aʲ* = Aʲ S^{−1}`. After `t ↦ T − t`, `L*` is a system of the same kind.
- **Existence.** For `u₀ ∈ L²` and `f ∈ L²((0, T), L²)` there is a weak solution. Route: §6.2 for
  `L*` backward in time bounds `sup_t ‖φ(t)‖₀` by `‖L*φ‖_{L²((0, T), L²)}`, so
  `L*φ ↦ ∫₀ᵀ⟨f, φ⟩ + ⟨u₀, φ(0)⟩` is bounded; the Hahn–Banach theorem and the Riesz representation on
  the Hilbert space `L²((0, T), L²)` give `u`.
- **Weak = strong.** A weak solution is continuous into `L²`, is the limit in `C([0, T], L²)` of the
  smooth solutions with mollified data and sources, satisfies §6.2's estimate at `s = 0`, and is
  unique. Route: `J_εu` solves `L(J_εu) = J_εf + [L, J_ε]u` weakly, and `[L, J_ε]u → 0` in
  `L²((0, T), L²)` by §6.1, so §6.2 applied to differences of `J_εu` shows that they converge in
  `C([0, T], L²)`.

*Needs:* §§6.1–6.2; SymmetricHyperbolicSystems §1.2; Mathlib `exists_extension_norm_eq` and
`InnerProductSpace.toDual`.

**Checks.**

- A classical solution in the sense of SymmetricHyperbolicSystems §1.2, after multiplication by
  `(A⁰)^{−1}`, with compact support in `x`, is a weak solution: integrate by parts.

### 6.4 The Cauchy problem in `Hˢ`

Prove (`SymmetrizableSystem.exists_solution_besselPotentialSpace`; Benzoni-Gavage and Serre, Chapter
2; Rauch 2012, Chapters 2–3): for every real `s`, every `u₀ ∈ Hˢ` and every `f` continuous from
`[0, T]` into `Hˢ` there is exactly one solution in `Hˢ` with `u(0) = u₀`. It depends continuously
on `(u₀, f)` by §6.2, and it lies in `C^k([0, T], H^{s−k})` when `f` is `C^{k−1}` into `H^{s−k+1}`.
For smooth `u₀` and `f` with every derivative in every `Hˢ`, `u` is smooth on `[0, T] × ℝⁿ`.

Route: uniqueness is §6.2. For `s = 0`, existence is §6.3. For other `s`, `w = Λ^s u` must solve
`Lw + R(t)w = Λ^s f` with `R(t) = Λ^s[L, Λ^{−s}]`, an operator bounded on `L²` and continuous in `t`
by §6.1. §§6.2–6.3 hold, with the same proofs, for systems with such an added term. Smoothness
follows from `s` arbitrary and the equation, by Sobolev embedding.

*Needs:* §§6.1–6.3; Tau Ceti `BesselPotentialSpace.inclusion`.

**Checks.**

- `n = 1`, `N = 2`, `S = 1`, `A¹ = [[0, −1], [−1, 0]]`, `B = 0` (the one-dimensional wave equation
  as a first-order system): for `u₀ = (h, −h)` with `h ∈ Hˢ`, `A¹u₀ = u₀`, and the solution is
  `u(t, x) = u₀(x − t)`.
- `n = 1`, `s = −1`, `u₀ = δ₀e` with `A¹e = λe`: `δ₀ ∈ H^{−1}` because `−1 < −1/2`, and the solution
  is `u(t) = δ_{λt}e`, the Dirac mass at `x = λt`.

### 6.5 Finite speed for `Hˢ` solutions

Identify `V` with `ℂᴺ` by an orthonormal basis, and let `c` be a speed in the sense of
SymmetricHyperbolicSystems' Conventions for the real system of size `2N` obtained from `S L` by
writing `ℂᴺ = ℝ^{2N}`; its coefficient of `∂ₜ` is the real form of `S`. Prove: if `u` is §6.4's
solution, `u₀` vanishes on the ball `B(x₀, R)` and `f` vanishes on the cone
`{(t, x) : ‖x − x₀‖ < R − ct}`, then `u` vanishes on that cone, as a distribution in `x` at each
time.

Route: SymmetricHyperbolicSystems §7.3 solves the problem with smooth compactly supported data and
sources, and §2.2 there gives finite speed for those solutions. Mollify `u₀` and `f` and cut them
off, with supports enlarged by `δ`; the solutions vanish on the cone with `R − δ`, they converge to
`u` in `C([0, T], Hˢ)` by §6.2, and `δ → 0`.

*Needs:* §6.2, §6.4; SymmetricHyperbolicSystems §1.2, §2.2, §7.3.

**Checks.**

- The wave system of §6.4 with `c = 1`: `u(t, x) = u₀(x − t)` vanishes on `|x − x₀| < R − t` when
  `u₀` vanishes on `B(x₀, R)`.

### Dependencies

PseudodifferentialOperators §2.1, §4.1 and §5.1; SymmetricHyperbolicSystems §1.2, §2.2 and §7.3;
CompressibleEulerEquations §4.4; Mathlib's Bessel potential spaces, Hahn–Banach theorem and Grönwall
inequality; Tau Ceti's quantization of uniform symbols and inclusions of Bessel potential spaces.

## Layer 7: second-order equations

Throughout, `Pu = ∂ₜ²u − 2Σⱼ a^{0j}∂ₜ∂ⱼu − Σ_{j,k} a^{jk}∂ⱼ∂ₖu + Σⱼ bʲ∂ⱼu + b⁰∂ₜu + cu` on
`[0, T] × ℝⁿ`, for `V`-valued `u`, with real `a^{0j}`, `a^{jk} = a^{kj}` in `C_b^∞` and
`Σ a^{jk}ξⱼξₖ ≥ λ|ξ|²`, `λ > 0`, and `bʲ`, `b⁰`, `c` in `C_b^∞` with values in `V →L[ℂ] V`. For
`u = e^{i(tτ + ⟨x, ξ⟩)}` the principal part gives `−τ² + 2τΣⱼa^{0j}ξⱼ + Σ a^{jk}ξⱼξₖ`, with the two
real roots `τ = Σⱼa^{0j}ξⱼ ± ((Σⱼa^{0j}ξⱼ)² + Σ a^{jk}ξⱼξₖ)^{1/2}`, distinct for `ξ ≠ 0`. Let `c₀`
be the supremum over `(t, x)` and unit `ξ` of their absolute values.

### 7.1 Reduction to a symmetric system

Prove (Benzoni-Gavage and Serre, Chapter 2; Rauch 2012, Chapters 2–3):

- **Reduction.** `U = (∂ₜu, ∂₁u, …, ∂ₙu, u)` solves a system `A⁰∂ₜU + Σⱼ Aʲ∂ⱼU + BU = (f, 0, …, 0)`
  with `A⁰ = diag(1, (a^{jk}), 1)` and symmetric `Aʲ`, so `(A⁰)^{−1}` times it is symmetrizable with
  `S = A⁰`. Conversely, a solution with `U_k(0) = ∂ₖU_{n+1}(0)` for all `k` keeps these relations
  for all `t`, and `U_{n+1}` solves `Pu = f`.
- **The Cauchy problem.** For every real `s`, `u₀ ∈ H^{s+1}`, `u₁ ∈ Hˢ` and `f` continuous into `Hˢ`
  there is exactly one `u` continuous into `H^{s+1}` and `C¹` into `Hˢ` with `Pu = f`, `u(0) = u₀`,
  `∂ₜu(0) = u₁`, and `‖u(t)‖_{s+1} + ‖∂ₜu(t)‖_s ≤ C(‖u₀‖_{s+1} + ‖u₁‖_s + ∫₀ᵗ‖f‖_s)`.

Route: the rows of the system are `∂ₜU₀ − 2Σⱼ a^{0j}∂ⱼU₀ − Σ a^{jk}∂ⱼU_k + … = f`,
`a^{kj}∂ₜU_j − a^{kj}∂ⱼU₀ = 0` summed over `j`, and `∂ₜU_{n+1} = U₀`. The differences
`U_k − ∂ₖU_{n+1}` have zero time derivative. Then §6.4 for `U`, and `u = U_{n+1}` lies in `H^{s+1}`
because `∇u ∈ Hˢ`.

*Needs:* §6.4.

**Checks.**

- `a^{0j} = 0`, `a^{jk} = δ^{jk}`, lower-order terms `0`: the wave equation, `A⁰ = 1`, and the
  energy `‖∂ₜu‖₀² + ‖∇u‖₀²` is conserved.

### 7.2 Divergence form with Lipschitz coefficients

Let `Pu = ∂ₜ²u − Σ_{j,k} ∂ⱼ(a^{jk}∂ₖu)` with real symmetric `a^{jk}` Lipschitz in `(t, x)` and
`λ|ξ|² ≤ Σ a^{jk}ξⱼξₖ ≤ Λ|ξ|²`. A *weak solution* is `u ∈ L^∞((0, T), H¹)` with
`∂ₜu ∈ L^∞((0, T), L²)`, `u(0) = u₀`, and
`∫₀ᵀ(−⟨∂ₜu, ∂ₜφ⟩ + Σ⟨a^{jk}∂ₖu, ∂ⱼφ⟩) dt = ∫₀ᵀ⟨f, φ⟩ dt + ⟨u₁, φ(0)⟩` for all smooth `φ` with
compact support in `[0, T) × ℝⁿ`. Prove (Evans, Chapter 7; Rauch 2012, Chapters 2–3): for `u₀ ∈ H¹`,
`u₁ ∈ L²` and `f ∈ L¹((0, T), L²)` there is exactly one weak solution, and
`‖u(t)‖₁ + ‖∂ₜu(t)‖₀ ≤ C(‖u₀‖₁ + ‖u₁‖₀ + ∫₀ᵀ‖f‖₀)` for almost every `t`, with `C` depending on `λ`,
`Λ`, `T` and the Lipschitz constant of `a`.

Route: mollify `a`, `u₀`, `u₁` and `f`. §7.1 gives smooth solutions whose energies
`‖∂ₜu‖₀² + Σ⟨a^{jk}∂ₖu, ∂ⱼu⟩` satisfy the estimate with constants depending on `∂ₜa` only through
its bound, hence uniform. A limit point in the weak-star topology solves the problem. Uniqueness is
Ladyzhenskaya's argument: for a weak solution with zero data, test with `v(t) = ∫_t^{s} u(r) dr` for
`t ≤ s` and `0` after, which gives `‖u(s)‖₀² + Σ⟨a^{jk}(0)∂ₖv(0), ∂ⱼv(0)⟩ ≤ C∫₀ˢ(‖u‖₀² + ‖∇v‖₀²)`,
and Grönwall's inequality.

*Needs:* §7.1; Mathlib `MeasureTheory.Lp` and the Banach–Alaoglu theorem `WeakDual.isCompact_polar`.

**Checks.**

- `n = 1`, `a = 1`, `f = 0`: the weak solution is d'Alembert's
  `u(t, x) = ½(u₀(x + t) + u₀(x − t)) + ½∫_{x−t}^{x+t}u₁`, which lies in `C([0, T], H¹)` with
  `∂ₜu ∈ C([0, T], L²)`.

### 7.3 Finite speed

Prove: if the data of §7.1 or §7.2 vanish on `B(x₀, R)` and `f` vanishes on the cone
`{‖x − x₀‖ < R − c₀t}`, the solution vanishes on that cone; in §7.2, `c₀ = (Λ)^{1/2}`.

Route: for §7.1, `c₀` is a speed for the reduced system, whose characteristic speeds are the roots
above and `0`, so §6.5 applies. For §7.2, the mollified coefficients have speeds at most
`(Λ)^{1/2}`, and the solutions converge weakly.

*Needs:* §6.5, §§7.1–7.2.

**Checks.**

- The wave equation: `c₀ = 1`, and the cone is the backward light cone.
- `n = 1`, `∂ₜ²u − a(x)²∂ₓ²u` with `0 < a ≤ 2`: `c₀ = sup a ≤ 2`.

### Dependencies

Layer 6; Mathlib's `Lᵖ` spaces of Banach-valued functions and the Banach–Alaoglu theorem.

## Layer 8: strictly hyperbolic systems

### 8.1 Gårding's inequality for matrix symbols

Prove (`garding_inequality`; Taylor II, Chapter 7; Benzoni-Gavage and Serre, Chapter 2): let `a` be
a uniform symbol of order `m` with values in `V →L[ℂ] V` whose Hermitian part satisfies
`Re⟨a(x, ξ)v, v⟩ ≥ c⟨ξ⟩^m|v|²`, `c > 0`. Then for every `δ > 0` there is `C` with
`Re⟨Op(a)u, u⟩ ≥ (c − δ)‖Λ^{m/2}u‖₀² − C‖u‖²_{(m−1)/2}`. `Suggested.lean` states the case `m = 0`,
`δ = c/2`.

Route: the uniform symbol `q = Re a − (c − δ)⟨ξ⟩^m` is Hermitian with `q ≥ δ⟨ξ⟩^m`, so `b = q^{1/2}`
(the positive square root, by the continuous functional calculus) is a uniform symbol of order
`m/2`. By PseudodifferentialOperators §4.1, `Op(b)*Op(b) = Op(q) + R` and
`½(Op(a) + Op(a)*) = Op(Re a) + R′` with `R`, `R′` of order `m − 1`. So
`Re⟨Op(a)u, u⟩ = ‖Op(b)u‖₀² + (c − δ)‖Λ^{m/2}u‖₀² + ⟨(R′ − R)u, u⟩`, and the last term is bounded by
`C‖u‖²_{(m−1)/2}` (PseudodifferentialOperators §5.1).

*Needs:* PseudodifferentialOperators §2.1, §4.1, §5.1; Mathlib `CFC.sqrt`.

**Checks.**

- `a = c⟨ξ⟩^m`: `Op(a) = cΛ^m`, and `Re⟨Op(a)u, u⟩ = c‖Λ^{m/2}u‖₀²` exactly.
- `m = 0`, `a = c + b(x) + iβ(x)` with `b ≥ 0` and `β` real in `C_b^∞`: `Op(a)` is multiplication by
  `a`, and `Re⟨Op(a)u, u⟩ = ⟨(c + b)u, u⟩ ≥ c‖u‖₀²`; only the Hermitian part of the symbol enters.

### 8.2 Symbolic symmetrizers

Let `p(t, x, ξ)` be a uniform symbol of order `1` with values in `V →L[ℂ] V`, homogeneous of degree
`1` in `ξ` for `|ξ| ≥ 1`. It is *strictly hyperbolic* if for `|ξ| ≥ 1` its eigenvalues are real,
distinct and separated by `c|ξ|`; it has *smooth eigenprojections* if for `|ξ| ≥ 1` its eigenvalues
are real with constant multiplicities, distinct eigenvalues are separated by `c|ξ|`, and it is
diagonalizable, with eigenprojections `π_k(t, x, ξ)` that are uniform symbols of order `0`. Prove
(Taylor II, Chapter 7; Benzoni-Gavage and Serre, Chapter 2): in either case there is a *symbolic
symmetrizer*: a uniform symbol `r` of order `0`, Hermitian with `r ≥ c′ > 0`, such that `r p` is
Hermitian for `|ξ| ≥ 1`; and `r` is `C¹` in `t` when `p` is.

Route: strict hyperbolicity gives smooth eigenprojections, by the functional calculus on circles of
radius `c|ξ|/3` around the eigenvalues. In both cases the `π_k` are these contour integrals of
`(z − p)^{−1} = Σ_k π_k/(z − λ_k)`, whose norm on the circles is at most `3(c|ξ|)^{−1}Σ_k‖π_k‖`, so
the `π_k`, and `r`, are `C¹` in `t` when `p` is. Put `H(t, x, ω) = Σ_k π_k*π_k(t, x, ω)` for
`|ω| = 1` and `r = χ(ξ)H(t, x, ξ/|ξ|) + (1 − χ(ξ))·1`, with `χ = 1` for `|ξ| ≥ 1` and `χ = 0` for
`|ξ| ≤ 1/2`. The `π_k` are homogeneous of degree `0` for `|ξ| ≥ 1`, so `r = H` there. `H ≥ N^{−1}`,
with `N` the number of eigenvalues, because `Σ_k π_k = 1`, so `r ≥ min(N^{−1}, 1)`; and for
`|ξ| ≥ 1`, `π_k*π_k p = λ_k π_k*π_k` is Hermitian because `π_k p = λ_k π_k` with `λ_k` real.

*Needs:* §5.2; PseudodifferentialOperators §2.1.

**Checks.**

- A differential system `p = −Σⱼ ξⱼAʲ(t, x)` with Hermitian `Aʲ`: `r = 1` works without the
  construction.
- The Jordan block `[[0, ξ], [0, 0]]` has no eigenprojections and no symmetrizer (§5.1).
- The separation is needed for the time regularity. `p = |ξ|[[0, φ/⟨x⟩], [0, 1/⟨x⟩]]` with
  `φ = sin(t⟨x⟩^{1/2})` has eigenvalues `0` and `|ξ|/⟨x⟩`, eigenprojections of order `0`, and is
  `C¹` in `t`. Every symmetrizer is `[[d₁, −d₁φ], [−d₁φ, d₁φ² + d₂]]` with `d₁ ≥ c′`, and
  `|∂ₜ(d₁φ)| ≥ c′⟨x⟩^{1/2}` where `φ = 0`, so none is `C¹` in `t`.

### 8.3 Well-posedness in `Hˢ`

Consider `∂ₜu = Op(a(t))u + f` with `a(t) = ip(t) + a₀(t)`, `p` as in §8.2 and `t ↦ p(t)` of class
`C¹` (the symbol seminorms of `p` and `∂ₜp` continuous in `t`), so that §8.2's symbolic symmetrizer
`r` is `C¹` in `t`, and `a₀(t)` a uniform symbol of order `0` with seminorms continuous in `t`.
Prove (Taylor II, Chapter 7; Benzoni-Gavage and Serre, Chapter 2): for every real `s` the Cauchy
problem is well-posed in `Hˢ`, with an estimate as in §6.2. In particular, a differential system
`∂ₜu + Σⱼ Aʲ∂ⱼu + Bu = f` with `C_b^∞` coefficients whose symbol `Σⱼ ξⱼAʲ(t, x)` is strictly
hyperbolic is well-posed in every `Hˢ`.

Route: the energy `E(u) = Re⟨Op(r)Λ^s u, Λ^s u⟩ + K‖u‖²_{s−1/2}` is comparable to `‖u‖_s²` for large
`K`, by §8.1. In `E′`, the term `Re⟨Op(∂ₜr)Λ^s u, Λ^s u⟩` is bounded because `r` is `C¹` in `t`,
and `Op(r)Op(ip) + Op(ip)*Op(r) = Op(i(rp − p*r)) + (order 0) = (order 0)`
because `rp` is Hermitian. The commutators with `Λ^s` are of order `s` by
PseudodifferentialOperators §4.1. Existence follows by duality as in §6.3: the adjoint system has a
symbolic symmetrizer `r^{−1}`, up to lower order.

*Needs:* §§6.2–6.3, §§8.1–8.2; PseudodifferentialOperators §4.1, §5.1.

**Checks.**

- For a symmetrizable differential system the result is §6.4.

### Dependencies

Layers 5 and 6; PseudodifferentialOperators §2.1, §4.1 and §5.1; Mathlib's continuous functional
calculus.

## Layer 9: strictly hyperbolic equations of higher order

Throughout, `P = D_t^m + Σ_{j<m} P_{m−j}(t, x, D_x)D_t^j` on `[0, T] × ℝⁿ`, with `P_k` a
differential operator of order at most `k` in `x` with `C_b^∞` coefficients, and principal symbol
`p_m(t, x, τ, ξ) = τ^m + Σ_{j<m} p_{m−j}(t, x, ξ)τ^j`. `P` is *strictly hyperbolic* if for `ξ ≠ 0`
the roots `τ_1 < ⋯ < τ_m` of `p_m(t, x, ·, ξ)` are real and `τ_{k+1} − τ_k ≥ c|ξ|`, `c > 0`,
uniformly in `(t, x)`.

### 9.1 Reduction to a first-order system

Prove (Leray 1953; Taylor II, Chapter 7): `U = (Λ^{m−1}u, Λ^{m−2}D_tu, …, D_t^{m−1}u)` satisfies
`D_tU = Op(A(t))U + F` with `A(t)` a uniform symbol of order `1` and `F = (0, …, 0, f)` when
`Pu = f`. The principal symbol of `A(t)` is `|ξ|` times the companion matrix of
`τ ↦ p_m(t, x, τ, ξ/|ξ|)` for `|ξ| ≥ 1`, whose eigenvalues are the `τ_k(t, x, ξ)`; so the system is
strictly hyperbolic in the sense of §8.2.

Route: `D_t(Λ^{m−1−k}D_t^k u) = Λ(Λ^{m−2−k}D_t^{k+1}u)` for `k < m − 1`, and
`D_t^m u = f − Σ_j P_{m−j}Λ^{−(m−1−j)}U_j`, whose symbol is `−Σ_j p_{m−j}⟨ξ⟩^{−(m−1−j)}` plus lower
order.

*Needs:* §8.2; PseudodifferentialOperators §4.1.

**Checks.**

- `m = 2`, `P = D_t² − |D_x|²` (the wave operator times `−1`): the companion matrix of `τ² − 1` is
  `[[0, 1], [1, 0]]`, with eigenvalues `±1`.

### 9.2 The Cauchy problem in `Hˢ`

Prove (Leray 1953; Gårding 1951; Taylor II, Chapter 7): for every real `s`, data
`D_t^ju(0) = u_j ∈ H^{s+m−1−j}`, `j < m`, and `f` continuous into `Hˢ`, there is exactly one `u`
with `D_t^ju` continuous into `H^{s+m−1−j}` for `j < m` and `Pu = f`, with
`Σ_{j<m}‖D_t^ju(t)‖_{s+m−1−j} ≤ C(Σ_{j<m}‖u_j‖_{s+m−1−j} + ∫₀ᵗ‖f‖_s)`.

Route: §8.3 for §9.1's system with `U(0) = (Λ^{m−1}u₀, …, u_{m−1}) ∈ Hˢ`; put `u = Λ^{−(m−1)}U₀`.
The first `m − 1` rows give `U_k = Λ^{m−1−k}D_t^ku` inductively, and the last row is `Pu = f`.

*Needs:* §8.3, §9.1.

**Checks.**

- Constant coefficients: the solution agrees with §3.3's, by uniqueness.

### 9.3 Domains of dependence

Let `c₁ > 0` be such that `P` is strictly hyperbolic with respect to every covector `(1, η)` with
`c₁|η| < 1`, uniformly in `(t, x)` and in `η` with `c₁|η| ≤ 1 − δ` for each `δ > 0`. Such `c₁`
exists because the principal symbols form a bounded family, strictly hyperbolic with respect to
`(1, 0)` uniformly, and strict hyperbolicity is an open condition. Prove (Leray 1953; Hörmander II,
Chapter 12 for constant coefficients):

- **Local uniqueness across spacelike surfaces.** Let `u ∈ C^m` near `x̄` solve `Pu = 0`, and let
  `φ` be `C^∞` with `φ(x̄) = 0`, `dφ(x̄)` a positive multiple of a covector `(1, η)` with
  `c₁|η| < 1`, and `u = 0` on `{φ < 0}` near `x̄`. Then `u = 0` near `x̄`.
- **Domain of dependence.** If the data of §9.2 vanish on `B(x₀, R)` and `f` vanishes on
  `{(t, x) : ‖x − x₀‖ < R − c₁t}`, the solution vanishes there.

Route for local uniqueness: in coordinates where `φ` is the time, put `ψ = φ + κ|y − ȳ|²`, so that
`{ψ < ε} ∩ {φ ≥ 0}` is a small lens around `x̄` on whose closure the level sets of `ψ` stay
spacelike. Compose the coefficients of `P` with a smooth retraction of space-time onto a small ball
around `x̄`, which gives an operator `P̃` with `C_b^∞` coefficients that is strictly hyperbolic with
respect to `dψ` and equals `P` near the lens. The function equal to `u` on `{ψ < ε}` near the lens
and `0` elsewhere in `{ψ < ε}` solves `P̃v = 0` there and vanishes for `ψ < 0`, so it vanishes by
§9.2's uniqueness, in the coordinates where `ψ` is the time. The domain of dependence follows for
smooth solutions from the sweeping lemma of §2.3, applied to `u` extended by `0` to `t < 0`, which
is `C^m` near `{0} × B(x₀, R)` because the equation makes all its `t`-derivatives vanish there. The
surfaces are `t = (λ(R − δ) − (ε² + ‖x − x₀‖²)^{1/2})/c₁`, `0 ≤ λ ≤ 1`, whose normals `(1, ∇ρ/c₁)`
have `|∇ρ| < 1`. For §9.2's solutions, mollify the data with supports shrunk by `δ` and pass to the
limit with §9.2's estimate.

*Needs:* §2.3, §9.2.

**Checks.**

- The wave operator: `c₁ = 1`, and the conclusion is §2.3's Check without the analyticity of
  Holmgren's theorem.

### Dependencies

Layers 2 and 8; PseudodifferentialOperators §4.1.

## Layer 10: Levi conditions

Throughout, `P = D_t^m + Σ_{j<m} P_{m−j}(t, x, D_x)D_t^j` is as in Layer 9, but
`p_m(t, x, τ, ξ) = ∏_k (τ − λ_k(t, x, ξ))^{r_k}` with real `λ_k`, smooth and homogeneous of degree
`1` in `ξ`, separated by `c|ξ|` for `ξ ≠ 0`, and constant multiplicities `r_k ≥ 1`; `r = max_k r_k`.

### 10.1 Constant multiplicity and Levi conditions

`P` satisfies the *Levi condition at* `λ_k` if, microlocally near every `(t₀, x₀, ξ₀)` with
`ξ₀ ≠ 0`, `P = Σ_{j=0}^{r_k} B_j(D_t − Op(λ_k))^j` modulo an operator of order `−∞` in a conic
neighbourhood of `ξ₀`, where each `B_j` is a polynomial in `D_t` with pseudodifferential
coefficients in `x` of total order at most `m − r_k`. Without the condition the `B_j` with `j < r_k`
have order `m − j − 1` in general. Prove (Chazarain 1974; Flaschka and Strang 1971):

- **Existence of the expansion.** Microlocally,
  `P = B_{r_k}(D_t − Op(λ_k))^{r_k} + Σ_{j<r_k} B_j(D_t − Op(λ_k))^j` with `B_{r_k}` elliptic of
  order `m − r_k` and `ord B_j ≤ m − j − 1`, and the Levi condition does not depend on the choice of
  the `B_j`.
- **Lower-order symbols.** If `λ_k` does not depend on `(t, x)`, for instance for constant
  coefficients, and `P` satisfies the Levi condition at `λ_k`, the part of the full symbol of order
  `m − i` vanishes at `τ = λ_k` to order at least `r_k − i`, for `1 ≤ i < r_k`. With variable
  coefficients this fails: `(D_t − a(t)D_x)²` with `a′ ≠ 0` satisfies the Levi condition, but its
  part of order `1`, `ia′(t)ξ`, does not vanish at `τ = a(t)ξ`.
- **The model.** `∂ₜ² + a∂ₓ`, `a ≠ 0` constant, has the double root `τ = 0` and violates the Levi
  condition; `∂ₜ² + b∂ₜ` satisfies it.

Route: division with remainder by `(D_t − Op(λ_k))` in the symbol calculus of
PseudodifferentialOperators §4.1, near `ξ₀` where the other roots stay away from `λ_k`. For the
model, `−D_t² + iaD_x` has `B₀ = iaD_x` of order `1 > m − r = 0`, while `−D_t² + ibD_t` has
`B₁ = ib` of order `0`.

*Needs:* PseudodifferentialOperators §4.1; §4.2 (the first Check only).

**Checks.**

- For the model, the Fourier transform in `x` gives `v″ + iaξv = 0`, whose solutions are `e^{μt}`
  with `μ² = −iaξ` and `|Re μ| = (|aξ|/2)^{1/2}`. The logarithmic bound of §4.2 fails (§4.2's first
  Check for `a = 1`; scale `x` for other `a`), so by Gårding's theorem (§4.2) the Cauchy problem is
  not `C^∞` well-posed.
- `(∂ₜ − ∂ₓ)² + b∂ₓ` becomes `∂ₜ² + b∂_y` in the coordinates `(t, y = x + t)`, the model, so it
  violates the Levi condition unless `b = 0`.

### 10.2 Sufficiency

Prove (Chazarain 1974): if `P` satisfies the Levi condition at every `λ_k`, the Cauchy problem is
`C^∞` well-posed. More precisely, in a global form on `ℝⁿ` whose statement and route below are this
roadmap's own, there is `ℓ ≥ 0` such that for every real `s`, data `u_j ∈ H^{s+m−1−j}` and `f`
continuous into `Hˢ` there is exactly one solution with `D_t^ju` continuous into `H^{s+m−1−j−ℓ}`,
`j < m`, bounded by the data.

Route: the roots are separated, so the symbol calculus block-diagonalizes §9.1's first-order system
modulo smoothing operators, one block of size `r_k` for each root. In each block the Levi condition
turns the system, after conjugation by `diag(Λ^{−(r_k−1)}, …, Λ^{−1}, 1)`, into
`D_t − Op(λ_k) + (order 0)`, to which §8.3 applies; the conjugation loses `r_k − 1` derivatives.
Uniqueness follows from the same estimate for the adjoint.

*Needs:* §8.3, §9.1, §10.1.

**Checks.**

- `P = D_t^r`, `m = r`: the solution `u = Σ_{j<r} (it)^j u_j/j!` lies in `H^{s+m−r}` when the data
  have the stated regularity, so the loss `r − 1` occurs.

### 10.3 Necessity

Prove (Flaschka and Strang 1971): if `P` has characteristics of constant multiplicity and the Cauchy
problem is `C^∞` well-posed near a point in the sense of §4.4, then `P` satisfies the Levi condition
at every `λ_k` near that point.

Route: where a Levi condition fails, the reduced equation of the block has an eigenvalue expansion
with a term of positive order and nonreal coefficient, by the Newton polygon. Asymptotic solutions
`e^{iρφ}Σ_l ρ^{−l/q}a_l` with Puiseux exponents (`q ≤ r_k`), built as in §4.4, grow like
`e^{cρ^{δ}t}` with `δ > 0` against data of size polynomial in `ρ`, which contradicts the
well-posedness estimate.

*Needs:* §4.4, §10.1.

**Checks.**

- The model `∂ₜ² + a∂ₓ`: `q = 2`, `δ = 1/2`.

### Dependencies

Layers 4, 8 and 9; PseudodifferentialOperators §4.1.

## Layer 11: weakly hyperbolic equations

### 11.1 Gevrey classes and Gevrey well-posedness

For `s ≥ 1` and open `Ω ⊆ ℝⁿ`, the *Gevrey class* `G^s(Ω)` consists of the smooth `f` such that for
every compact `K ⊂ Ω` there are `C` and `A` with `sup_K |∂^αf| ≤ CA^{|α|}(α!)^s` for all `α`. Prove
(Colombini, De Giorgi and Spagnolo 1979):

- **Algebra.** `G^s(Ω)` is an algebra, closed under differentiation; `G¹(Ω)` is the space of
  real-analytic functions.
- **Compact support.** For `s > 1`, `G^s(ℝⁿ)` contains nonzero functions with compact support, built
  from `x ↦ e^{−x^{−1/(s−1)}}` for `x > 0`.
- **Fourier characterization.** For `s > 1`, a smooth function with compact support lies in `G^s`
  exactly when `|f̂(ξ)| ≤ Ce^{−ε|ξ|^{1/s}}` for some `C`, `ε > 0`.
- **Well-posedness through growth rates.** Let `E(t, ξ)` be the solution matrix of a system of
  ordinary differential equations in `t` obtained by Fourier transform in `x` from a Cauchy problem
  with `x`-independent coefficients. If `‖E(t, ξ)‖ ≤ Ce^{C|ξ|^κ}` on `[0, T]` and `κ < 1/s`, data
  with Fourier transforms `O(e^{−ε|ξ|^{1/s}})` give solutions with Fourier transforms
  `O(e^{−(ε/2)|ξ|^{1/s}})` uniformly in `t`, hence in `G^s`. If
  `‖E(t₀, ξ_k)v_k‖ ≥ e^{c|ξ_k|^κ}|v_k|` along `|ξ_k| → ∞` with `κ > 1/s`, there are data in `G^s`
  with compact support and no solution in `G^s`.

Route: the factorial bounds by Leibniz's rule and Cauchy's estimates; the cutoff by Faà di Bruno's
formula; the Fourier bound by integrating by parts `N` times and optimizing over `N`, and conversely
by `|ξ^αf̂| ≤ ‖∂^αf‖_{L¹}` read backward with Stirling's formula.

*Needs:* §10.1 (the Check only); Mathlib `expNegInvGlue`, `iteratedDeriv` and `Real.Gamma`.

**Checks.**

- §10.1's model `∂ₜ² + a∂ₓ`: `κ = 1/2`, so it is well-posed in `G^s` for `s < 2` and ill-posed for
  `s > 2`.

### 11.2 Gevrey well-posedness for Hölder coefficients

Consider `∂ₜ²u − a(t)∂ₓ²u = 0` on `[0, T] × ℝ`, whose Fourier transform in `x` is
`v″ + a(t)ξ²v = 0`. Prove (Colombini, Jannelli and Spagnolo 1983, in the degenerate cases;
Colombini, De Giorgi and Spagnolo 1979, in the strictly hyperbolic cases):

- **Degenerate case** (`cjs_degenerate`). If `a ≥ 0` is Hölder of order `α ∈ (0, 1]`, then
  `|v(t)| + |v′(t)| ≤ C(1 + |ξ|)e^{C|ξ|^{1/(1+α/2)}}(|v(0)| + |v′(0)|)`, and the Cauchy problem is
  well-posed in `G^s` for `s < 1 + α/2`.
- **Strictly hyperbolic case** (`cdgs_strict`). If `a ≥ λ > 0` is Hölder of order `α ∈ (0, 1)`, the
  bound holds with `e^{C|ξ|^{1−α}}`, and the Cauchy problem is well-posed in `G^s` for
  `s < 1/(1 − α)`.
- The same holds for `∂ₜ²u − Σ_{j,k}a^{jk}(t)∂ⱼ∂ₖu = 0` with `(a^{jk})` symmetric, Hölder of order
  `α`, and positive semidefinite, respectively positive definite.

Route: approximate energies. In the degenerate case put `a_ε = a ∗ ρ_ε + ε^α ≥ ε^α`, so that
`|a − a_ε| ≤ Cε^α` and `|a_ε′| ≤ Cε^{α−1}`, and `E = |v′|² + a_εξ²|v|²`. Then
`E′ ≤ C(ε^{α/2}|ξ| + ε^{−1})E`. With `ε = |ξ|^{−1/(1+α/2)}` both terms are `|ξ|^{1/(1+α/2)}`, and
`E ≥ |v′|² + |v|²` for `|ξ| ≥ 1` gives the bound. In the strictly hyperbolic case
`a_ε = a ∗ ρ_ε ≥ λ`, `E′ ≤ C(ε^α|ξ| + ε^{α−1})E`, and `ε = |ξ|^{−1}`. §11.1 turns the bounds into
Gevrey well-posedness.

*Needs:* §11.1; §7.2 (the second Check only); Mathlib's Grönwall inequality and convolution
`MeasureTheory.convolution`.

**Checks.**

- As `α → 0` both exponents tend to `1`: growth `e^{C|ξ|}`, analytic well-posedness, which holds for
  every bounded `a ≥ 0` (Colombini, De Giorgi and Spagnolo 1979).
- `a ≥ λ > 0` Lipschitz (`α = 1`): the energy `|v′|² + aξ²|v|²` with `ε = 0` gives
  `E′ ≤ (‖a′‖_∞/λ)E`, a bound independent of `ξ`, which is the one-dimensional case of §7.2.

### 11.3 The Colombini–Spagnolo example

Prove (`colombini_spagnolo`; Colombini and Spagnolo 1982): there is a smooth `a ≥ 0` on `ℝ` such
that the solutions of `v″ + a(t)ξ²v = 0` on `[0, 1]` admit no bound polynomial in `ξ`. Hence the
Cauchy problem for `∂ₜ²u − a(t)∂ₓ²u = 0` is not `C^∞` well-posed.

Route: on disjoint intervals `I_k` accumulating at a point, `a` oscillates around a positive level
with a small amplitude and a frequency in resonance with a frequency `ξ_k → ∞`, so that over `I_k`
the solution at `ξ = ξ_k` grows by a factor that beats every power of `ξ_k`. Outside the intervals
`a` is chosen to make `a` smooth, with `a` and all its derivatives tending to `0` at the
accumulation point.

*Needs:* §11.2; §7.1 (the first Check only).

**Checks.**

- `a` must vanish somewhere on `[0, 1]`: if `a > 0` there, the equation is strictly hyperbolic and
  §7.1 gives well-posedness in every `Hˢ`.
- By §11.2, the example is well-posed in `G^s` for `s < 3/2`, since a smooth `a ≥ 0` is Lipschitz.

### Dependencies

Mathlib's `expNegInvGlue`, convolution and Grönwall inequality. Checks only: §§7.1–7.2 and §10.1.

## Layer 12: evolution families

Throughout, `X` and `Y` are real Banach spaces (complex spaces by restriction of scalars, as the
library's `IsEvolutionFamily` is real), `Y ⊆ X` densely and continuously, and `A(t)`, `t ∈ [0, T]`,
generates a strongly continuous semigroup `S_t` on `X` (Tau Ceti's `StronglyContinuousSemigroup`).
Evolution families are Tau Ceti's `IsEvolutionFamily` (ExponentialIntegrators §1.1), extended from
`[0, T]` to `ℝ` by clamping the times to `[0, T]`.

### 12.1 Stable families

`{A(t)}` is *stable* with constants `(M, ω)` if
`‖S_{t_k}(σ_k)⋯S_{t_1}(σ_1)‖ ≤ Me^{ω(σ_1 + ⋯ + σ_k)}` for all `0 ≤ t_1 ≤ ⋯ ≤ t_k ≤ T` and `σ_j ≥ 0`.
Prove (Kato 1970; Pazy, Chapter 5):

- **Time-dependent norms.** If `X` carries norms `‖·‖_t` with `‖x‖_t ≤ e^{c|t−r|}‖x‖_r` and
  `‖S_t(σ)x‖_t ≤ e^{ωσ}‖x‖_t`, the family is stable with `(e^{2cT}, ω)` with respect to the norm
  `‖·‖_0`.
- **Bounded perturbations.** If `{A(t)}` is stable with `(M, ω)` and `‖B(t)‖ ≤ K`, then
  `{A(t) + B(t)}` is stable with `(M, ω + MK)`.
- **Constant families.** `A(t) = A` is stable with `(M, ω)` exactly when `‖S(σ)‖ ≤ Me^{ωσ}`.

Route: telescoping the norms along the ordered product; for perturbations, the Dyson expansion of
each `e^{σ(A(t) + B(t))}` and the stability bound on each term.

*Needs:* Tau Ceti `StronglyContinuousSemigroup` and `StronglyContinuousSemigroup.HasGrowthBound`.

**Checks.**

- `X = ℝ`, `A(t) = a(t)`: the products are `e^{Σ a(t_j)σ_j} ≤ e^{(sup a)Σσ_j}`, stable with
  `(1, sup a)`.

### 12.2 Kato's theorem

Prove (Kato 1970, 1973; Pazy, Chapter 5):

- **Existence** (`kato_evolutionFamily`). Let `{A(t)}` be stable on `X`; let each `S_t` restrict to
  a strongly continuous semigroup on `Y`, the restrictions being stable on `Y`; and let
  `Y ⊆ D(A(t))` with `t ↦ A(t)` continuous into the bounded maps from `Y` to `X`. Then there is
  exactly one evolution family `U` on `[0, T]` with `‖U(t, s)‖ ≤ Me^{ω(t−s)}` such that, for
  `y ∈ Y`, `t ↦ U(t, s)y` has right derivative `A(s)y` at `t = s` and `∂ₛU(t, s)y = −U(t, s)A(s)y`
  for `0 ≤ s ≤ t ≤ T`.
- **Invariance of `Y`.** If moreover there are an isomorphism `Q` of `Y` onto `X` and
  `B : [0, T] → B(X)` continuous in the operator norm with `QA(t)Q^{−1} = A(t) + B(t)` (as operators
  on `X`, with their domains), then `U(t, s)Y ⊆ Y`, `U` is strongly continuous on `Y`, and
  `∂ₜU(t, s)y = A(t)U(t, s)y` for `y ∈ Y`.
- **Mild solutions are classical.** In the setting of the second statement, for `u₀ ∈ Y` and `f`
  continuous into `Y`, the mild solution `u(t) = U(t, 0)u₀ + ∫₀ᵗ U(t, r)f(r) dr` takes values in
  `Y`, is continuously differentiable into `X`, and solves `u′ = A(t)u + f`.

Route: approximate `A` by piecewise constant families `A_k`, with `U_k` the ordered products of the
semigroups, which map `Y` to `Y`. Stability bounds `U_k` on `X` and on `Y`. For `y ∈ Y`,
`U_k(t, s)y − U_l(t, s)y = ∫_s^t U_k(t, r)(A_k(r) − A_l(r))U_l(r, s)y dr`, which tends to `0`
because `A` is uniformly continuous into `B(Y, X)`; density of `Y` gives the limit `U` on `X`.
Uniqueness: any family with these properties satisfies the same identity with `U_k` replaced by it,
so it is the limit. For the second statement, `QS_tQ^{−1}` is the semigroup of `A(t) + B(t)`, so the
approximants `V_k` of the family `A + B` are `QU_kQ^{−1}`. They converge to the solution `V` of
`V(t, s) = U(t, s) + ∫_s^t U(t, r)B(r)V(r, s) dr`, so `U_k = Q^{−1}V_kQ` converges on `Y` in the
norm of `Y`, and `U = Q^{−1}VQ` on `Y`. The derivative in `t` follows from the right derivative and
`U(t, s)Y ⊆ Y`. For the third statement, differentiate the formula for `u`: for `y ∈ Y`,
`∂ₜU(t, r)y = A(t)U(t, r)y` is continuous in `(t, r)`.

*Needs:* §12.1; ExponentialIntegrators §1.1; Tau Ceti `IsEvolutionFamily`, `HasGrowthBound` and
`StronglyContinuousSemigroup.generator`.

**Checks.**

- `A(t) = A` constant: `U(t, s) = S(t − s)`.
- `X = Y = ℝᴺ`, `A(t)` a continuous matrix: `U` is the propagator of ExponentialIntegrators §1.1's
  bounded case.

### 12.3 Duhamel's formula and uniqueness

Let `U` be an evolution family with a growth bound and, for `a ≤ r < t ≤ c` and `v` in subspaces
`D(r) ⊆ D(A(r))`, `∂_rU(t, r)v = −U(t, r)A(r)v`. Prove
(`IsEvolutionFamily.isMildSolutionOn_of_hasDerivWithinAt`; Pazy, Chapter 5):

- **Duhamel's formula.** A continuous `u` on `[a, c]` with `u(r) ∈ D(r)`, `u′(r) = A(r)u(r) + f(r)`
  and `f` continuous is a mild solution: `u(t) = U(t, s)u(s) + ∫_s^t U(t, r)f(r) dr` for
  `a ≤ s ≤ t ≤ c`. In particular two such solutions with the same `u(a)` and `f` agree.

Route: for fixed `t`, `r ↦ U(t, r)u(r)` has derivative
`−U(t, r)A(r)u(r) + U(t, r)u′(r) = U(t, r)f(r)` on `[s, t)`: the first term is the hypothesis, the
second uses the growth bound and the strong continuity of `U`. Integrate on `[s, t]`.

*Needs:* ExponentialIntegrators §1.1; Tau Ceti `IsMildSolutionOn`; Mathlib
`intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`.

**Checks.**

- `A(t) = A` bounded and `U(t, s) = e^{(t−s)A}`: the formula is the variation-of-constants formula
  of ExponentialIntegrators §1.1.

### 12.4 Symmetrizable systems with time-dependent coefficients

Let `L` be as in Layer 6 and `A(t) = −(Σⱼ Aʲ(t)∂ⱼ + B(t))` with domain `{u ∈ Hˢ : A(t)u ∈ Hˢ}`.
Prove (Kato 1970, 1973; Pazy, Chapter 5): for every real `s`,

- each `A(t)` generates a strongly continuous semigroup on `Hˢ`, and the family is stable;
- §12.2 applies with `X = Hˢ`, `Y = H^{s+1}` and `Q = Λ`, with `B(t) = [Λ, A(t)]Λ^{−1}`;
- the evolution family `U` is the solution operator of §6.4, `U(t, s)H^{s+1} ⊆ H^{s+1}`, and §6.4's
  solution with source `f` is `u(t) = U(t, 0)u₀ + ∫₀ᵗU(t, r)f(r) dr`.

Route: for frozen `t`, §6.4 with time-independent coefficients gives the semigroup, whose generator
is `A(t)` on its maximal domain by §6.3's weak = strong. The norms
`‖u‖_t = ⟨S(t)Λ^s u, Λ^s u⟩^{1/2}` satisfy §12.1's hypotheses with `ω` from §6.2's computation,
since `S` is Lipschitz in `t`. `B(t)` is bounded on `Hˢ` and continuous in `t` by §6.1. The
identification with §6.4 is §12.3.

*Needs:* §§6.1–6.4, §§12.1–12.3.

**Checks.**

- Constant Hermitian `Aʲ`, `B = 0`, `S = 1`: `U(t, s) = e^{−(t−s)ΣⱼAʲ∂ⱼ}` is unitary on every `Hˢ`.

### Dependencies

Layer 6; ExponentialIntegrators §1.1; Tau Ceti's evolution families, semigroups and generators.

## Layer 13: linear geometric optics

Throughout, `L = A⁰(t, x)∂ₜ + Σⱼ Aʲ(t, x)∂ⱼ + B(t, x)` is a symmetric hyperbolic system in the sense
of SymmetricHyperbolicSystems §1.2 with `C_b^∞` coefficients, acting on `ℂᴺ`-valued functions
through their real and imaginary parts, and `A(t, x, ξ) = Σⱼ ξⱼAʲ(t, x)`. A *characteristic root* is
a smooth function `λ(t, x, ξ)` on an open conic set `𝒪` of `ξ ≠ 0`, an eigenvalue of
`(A⁰)^{−1}A(t, x, ξ)` of constant multiplicity. Then `π(t, x, ξ)`, the projection onto
`ker(A − λA⁰)` orthogonal for `⟨A⁰·, ·⟩`, and `𝒫(t, x, ξ)`, the Euclidean orthogonal projection onto
the same kernel, are smooth.

### 13.1 The WKB hierarchy and Lax's lemma

For smooth real `φ` and smooth amplitudes `a_k`, prove (Lax 1957; Rauch 2012, Chapter 5):

- **Expansion.** With `L₁(dφ) = A⁰∂ₜφ + A(∇φ)`,
  `L(e^{iφ/ε}Σ_{k≤K}ε^ka_k) = e^{iφ/ε}(iε^{−1}L₁(dφ)a₀ + Σ_{k<K}ε^k(iL₁(dφ)a_{k+1} + La_k) + ε^KLa_K)`.
- **The hierarchy.** If the coefficient of `ε^{−1}` vanishes with `a₀ ≠ 0` at a point, `−∂ₜφ` is an
  eigenvalue of `(A⁰)^{−1}A(∇φ)` there. Let `λ` be a characteristic root and `φ` solve the *eikonal
  equation* `∂ₜφ + λ(t, x, ∇φ) = 0`. Then `L₁(dφ) = A(∇φ) − λA⁰` is symmetric with kernel the range
  of `π`, and the coefficients of `ε^{−1}, …, ε^{K−1}` vanish exactly when `a₀ = πa₀`
  (*polarization*) and, for `k < K`, `𝒫La_k = 0` (the *transport equation* for `πa_k`, with a source
  depending on `(1 − π)a_k`) and `iL₁(dφ)(1 − π)a_{k+1} = −(1 − 𝒫)La_k`, which determines
  `(1 − π)a_{k+1}`.
- **Lax's lemma.** For `v = πv`, `𝒫Lv = 𝒫A⁰π(∂ₜv + Σⱼ ∂_{ξⱼ}λ(t, x, ∇φ)∂ⱼv) + Cv` with `C` smooth,
  and `𝒫A⁰π` is invertible on the range of `π`. So the transport equations are linear ordinary
  differential equations along the *rays* `ẋ = ∇_ξλ(t, x, ∇φ(t, x))`.

Route: the expansion is the product rule. `L₁(dφ) = A(∇φ) − λA⁰` under the eikonal equation is
symmetric, so its range is the orthogonal complement of its kernel, and `𝒫` vanishes on the range.
Differentiating `(A(ξ) − λA⁰)π = 0` in `ξⱼ` and applying `𝒫` on the left gives
`𝒫Aʲπ = ∂_{ξⱼ}λ 𝒫A⁰π`. `⟨A⁰v, v⟩ > 0` on the kernel makes `𝒫A⁰π` invertible there.

*Needs:* SymmetricHyperbolicSystems §1.2.

**Checks.**

- `N = 1`, `A⁰ = 1`, `A¹ = a` constant, `B = 0`: `λ = aξ`, the rays are `ẋ = a`, and
  `e^{iφ₀(x−at)/ε}h(x − at)` is an exact solution with `a_k = 0` for `k ≥ 1`.

### 13.2 The eikonal equation up to the first caustic

Let `φ₀` be smooth on `ℝⁿ` with `∇φ₀` bounded, bounded away from `0` and with `(0, x, ∇φ₀(x)) ∈ 𝒪`,
and with bounded derivatives of order `≥ 2`. Let `(x(t; y), ξ(t; y))` solve Hamilton's equations
`ẋ = ∇_ξλ`, `ξ̇ = −∇ₓλ` with `(x, ξ)(0) = (y, ∇φ₀(y))`. Prove (Rauch 2012, Chapter 5):

- **Up to the first caustic.** If on `[0, T]` the curves stay in `𝒪` with `λ`'s derivatives bounded
  along them and each *ray map* `y ↦ x(t; y)` is a diffeomorphism of `ℝⁿ`, the eikonal equation with
  `φ(0) = φ₀` has exactly one smooth solution on `[0, T] × ℝⁿ`, given by `φ(t, x(t; y)) = φ₀(y)` and
  `∇φ(t, x(t; y)) = ξ(t; y)`.
- **Short times.** If `λ` has bounded derivatives on a conic neighbourhood of `{(0, x, ∇φ₀(x))}`,
  there is `T > 0` for which the ray maps are diffeomorphisms.

Route: HamiltonJacobiAndConservationLaws §2.1 for the characteristic system of
`∂ₜφ + λ(t, x, ∇φ) = 0` with time as parameter; `z` is constant along rays because `⟨ξ, ∇_ξλ⟩ = λ`
by homogeneity, and the structure theorem there gives uniqueness. For short times `x(t; ·) − id` has
small Lipschitz constant, so `ApproximatesLinearOn.toHomeomorph` inverts it.

*Needs:* HamiltonJacobiAndConservationLaws §2.1; Mathlib `ApproximatesLinearOn.toHomeomorph`.

**Checks.**

- The wave system, `λ = |ξ|`, `φ₀(x) = x₁ − κ|x′|²/2` for `|x′| ≤ 1`, with `x′ = (x₂, …, xₙ)` and
  `κ > 0`, modified for `|x′| > 1` so that `∇φ₀` is bounded and bounded away from `0`: the rays
  through `x′ = 0` have `∂x′/∂y′ = (1 − κt)·1` there, so the ray map stops being a diffeomorphism at
  the latest at `t = 1/κ`, the focus.

### 13.3 Amplitudes of every order and the error estimate

Let `φ` be §13.2's solution on `[0, T]`, and let `h ∈ C_c^∞(ℝⁿ, ℂᴺ)`. Prove (Lax 1957; Rauch 2012,
Chapter 5):

- **Amplitudes.** The hierarchy of §13.1 has a unique solution with `πa₀(0) = π(0, ·, ∇φ₀)h` and
  `πa_k(0) = 0` for `k ≥ 1`; each `a_k` is smooth with support in the image of `supp h` under the
  ray maps.
- **Error estimate.** Let `u^ε` be the classical solution of `Lu^ε = 0` with `u^ε(0) = u^ε_K(0)`,
  where `u^ε_K = e^{iφ/ε}Σ_{k≤K}ε^ka_k`. Then `sup_{0≤t≤T}‖u^ε(t) − u^ε_K(t)‖_{L²} ≤ C_Kε^{K+1}` for
  `0 < ε ≤ 1`.

Route: the transport equations are linear along the rays, and the supports move with the rays.
`L(u^ε − u^ε_{K+1}) = −ε^{K+1}e^{iφ/ε}La_{K+1}`, so the energy estimate of
SymmetricHyperbolicSystems §2.3 bounds `u^ε − u^ε_{K+1}` by `Cε^{K+1}` in `L²`. Its data are
`ε^{K+1}e^{iφ₀/ε}a_{K+1}(0)`, and `‖u^ε_{K+1} − u^ε_K‖_{L²} ≤ Cε^{K+1}`. The solution `u^ε` exists
and has compact support in `x` by SymmetricHyperbolicSystems §7.3.

*Needs:* §§13.1–13.2; SymmetricHyperbolicSystems §2.3, §7.3.

**Checks.**

- `K = 0` for the transport example of §13.1: the error is `0`.

### 13.4 Transport of energy along rays

Prove (Rauch 2012, Chapter 5): for §13.3's leading amplitude, the energy density `e = ⟨A⁰a₀, a₀⟩`
satisfies `∂ₜe + Σⱼ∂ⱼ(∂_{ξⱼ}λ(t, x, ∇φ) e) = ⟨Ka₀, a₀⟩`, where `K = ∂ₜA⁰ + Σⱼ∂ⱼAʲ − B − Bᵀ` is
SymmetricHyperbolicSystems §2.1's matrix. When `K = 0`, `∫_{x(t; D)} e(t, x) dx = ∫_D e(0, y) dy`
for every bounded open `D`: energy is carried along the rays at the group velocity `∇_ξλ`.

Route: SymmetricHyperbolicSystems §2.1's identity for `a₀`, with `Re⟨La₀, a₀⟩ = Re⟨𝒫La₀, a₀⟩ = 0`
since `a₀ = 𝒫a₀`, and `⟨Aʲa₀, a₀⟩ = ∂_{ξⱼ}λ e` by Lax's lemma. The integral form follows by the
change of variables `x = x(t; y)`.

*Needs:* §13.1, §13.3; SymmetricHyperbolicSystems §2.1; Mathlib
`MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`.

**Checks.**

- The wave system with §13.2's `φ₀` and constant coefficients (`K = 0`): on the ray `x′ = 0`,
  `e(t) = e(0)(1 − κt)^{−(n−1)}` for `t < 1/κ`, because the Jacobian of the ray map there is
  `(1 − κt)^{n−1}`.

### Dependencies

SymmetricHyperbolicSystems §1.2, §2.1, §2.3 and §7.3; HamiltonJacobiAndConservationLaws §2.1;
Mathlib's change of variables and inverse function theorem.

## Downstream consumers

No roadmap in this repository consumes this one yet. Its intended consumers are the quasilinear
Cauchy problem for symmetric hyperbolic systems and second-order equations (Layers 6, 7 and 12),
initial-boundary value problems for hyperbolic systems (Layers 5–7), elastodynamics and
electromagnetism in the time domain (Layers 5–7), wave equations on Lorentzian manifolds (Layers 2,
7 and 9), conservation laws in several space dimensions, which cite §5.4 for why `BV` theory is
one-dimensional, parabolic evolution families, which cite §12.3 for Duhamel's formula and
uniqueness, and propagation of singularities, which would build on Layers 6, 8 and 13.

## Scope and ownership

This roadmap owns:

- the Cauchy–Kovalevskaya theorem and the abstract theorem in scales of Banach spaces (Layer 1);
- Holmgren's theorem for `C^m` and distributional solutions, the sweeping lemma and John's global
  theorem (Layer 2);
- hyperbolicity of complex polynomials `P(D)` with respect to a direction, their forward fundamental
  solutions and the constant-coefficient Cauchy problem (Layer 3); the real homogeneous hyperbolic
  polynomials and their Gårding cones are Tau Ceti's `MvPolynomial.IsHyperbolic` and `gardingCone`,
  used here and not restated;
- Seidenberg's growth lemma for semialgebraic functions of one variable (§4.1), Gårding's necessity
  theorem, Hadamard's example, Petrowsky's condition and the Lax–Mizohata theorem (Layer 4);
- Kreiss' theorem for constant-coefficient differential systems, strong and weak hyperbolicity,
  Brenner's theorem and Rauch's theorem (Layer 5); the Kreiss matrix theorem itself is
  FiniteDifferenceStabilityAndMethodOfLines §§3.3–3.4;
- the `Hˢ` theory of symmetrizable systems at every real order, with Friedrichs' commutator lemma at
  real order, duality and weak = strong (Layer 6); the energy identity, finite speed and classical
  solutions for smooth data are SymmetricHyperbolicSystems Layers 2 and 7, Friedrichs' lemma in
  `L²` is CompressibleEulerEquations §4.4 and on `Hˢ` for scalar Schwartz coefficients Tau Ceti's,
  and multiplication by `C_b^∞` matrices on `Hˢ` is ComplexKahlerGeometry §5.4's, through
  PseudodifferentialOperators §5.1;
- second-order equations with variable coefficients on `ℝⁿ` (Layer 7);
- Gårding's inequality for matrix symbols with positive definite Hermitian part, symbolic
  symmetrizers, and strictly hyperbolic systems and equations of every order (Layers 8 and 9); the
  symbol calculus is PseudodifferentialOperators';
- Levi conditions for characteristics of constant multiplicity (Layer 10);
- Gevrey classes, Gevrey well-posedness for Hölder coefficients and the Colombini–Spagnolo example
  (Layer 11);
- stable families, Kato's theorem, and Duhamel's formula with uniqueness for evolution families with
  a backward derivative (Layer 12);
- linear geometric optics up to the first caustic (Layer 13).

Out of scope:

- propagation of singularities, the sharp Gårding inequality (nonnegative symbols), Fourier integral
  operators, and geometric optics through caustics;
- Ivrii–Petkov conditions and effectively hyperbolic operators, Bronshtein's Gevrey theorem, Gevrey
  well-posedness without Levi conditions, Oleinik's conditions, and systems hyperbolic in the sense
  of Leray–Volevich;
- nonlinear equations, except the linearization in §5.4, and nonlinear geometric optics;
- boundaries and initial-boundary value problems, and equations on manifolds.

For comparison only: CompressibleEulerEquations Layer 5 (the energy identity and existence in
`Hᵏ` for coefficients that are constant plus `Hᵏ`, on `ℝⁿ` and its partially periodic quotients,
at integer orders), ComplexKahlerGeometry §5.7 (a second-order commutator
bound), DispersiveHarmonicAnalysis §3.2 (the Kato–Ponce commutator estimate),
HamiltonJacobiAndConservationLaws §4.7 (the stationary eikonal equation in the viscosity sense),
BorelSummabilityAndResurgence §1.1 (Gevrey series), Hyperfunctions Layer 3a (microfunctions).

## Exact supplier contracts

### From Mathlib

At the revision `9a422c5` pinned by the content repository's `lake-manifest.json`:

- `AnalyticAt`, `AnalyticOnNhd`, `HasFPowerSeriesAt` and `iteratedFDeriv`: real-analytic maps and
  their Taylor coefficients, used in Layer 1 and `Suggested.lean`.
- `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`: uniqueness of analytic continuation, used in
  §1.3.
- `ContractingWith.fixedPoint`, `intervalIntegral`, `TendstoLocallyUniformlyOn.differentiableOn` and
  `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`: the fixed point in scales of Banach spaces
  of §1.1 and the Cauchy estimates of §1.2.
- `ContinuousMultilinearMap.mkPiAlgebra`: the powers of a covector, used in `Suggested.lean`'s
  `symbolPower`.
- `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints` and
  `integral_bilinear_fderiv_right_eq_neg_left_of_integrable`: the Stone–Weierstrass theorem and
  integration by parts in §2.1.
- `Distribution` and `Distribution.lineDerivCLM`: distributions on open sets and their derivatives,
  used in §2.4.
- `MvPolynomial.homogeneousComponent`, `MvPolynomial.totalDegree`, `MvPolynomial.eval` and
  `Finsupp.degree`: principal parts and constant-coefficient operators, used in the Conventions,
  Layers 3 and 4 and `Suggested.lean`.
- `TemperedDistribution`, `TemperedDistribution.fourierMultiplierCLM` and
  `MeasureTheory.Lp.fourierTransformₗᵢ`: fundamental solutions and Fourier multipliers, used in
  §3.2 and §3.3.
- `NormedSpace.exp`, `Matrix.IsHermitian.spectral_theorem`, `CFC.sqrt` and `IsSelfAdjoint`: matrix
  exponentials and Hermitian matrices, used in §4.3, §5.1, §8.1 and `Suggested.lean`.
- `MeasureTheory.Lp`: the `Lᵖ` spaces of §5.3 and §7.2.
- `BesselPotentialSpace`: the spaces `Hˢ` of the Conventions and Layers 6, 8, 9, 10 and 12.
- `norm_le_gronwallBound_of_norm_deriv_right_le`: Grönwall's inequality in §6.2.
- `exists_extension_norm_eq` and `InnerProductSpace.toDual`: the Hahn–Banach and Riesz theorems in
  §6.3.
- `WeakDual.isCompact_polar`: the Banach–Alaoglu theorem in §7.2.
- `expNegInvGlue`, `iteratedDeriv` and `Real.Gamma`: Gevrey cutoffs and Stirling's formula in §11.1.
- `MeasureTheory.convolution`: the mollified coefficients of §11.2.
- `LinearPMap`: the generators of Layer 12.
- `intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`: the fundamental theorem of calculus
  in §12.3.
- `ApproximatesLinearOn.toHomeomorph`: the inverse of the ray maps in §13.2.
- `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`: the change of variables in §13.4.

### From Tau Ceti

At the revision `f98bd9c` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `AnalyticAt.exists_complexification_pi` (`Analysis/Analytic/Complexification/Basic.lean`): the
  holomorphic extension of real-analytic data, used in §1.3.
- `TauCeti.CoordinateSpace` and `TauCeti.coordinateDeriv`
  (`Analysis/Calculus/CoordinateDeriv.lean`): space and partial derivatives, used in the
  Conventions, §3.3 and `Suggested.lean`.
- `MvPolynomial.IsHyperbolic` and `MvPolynomial.gardingCone`
  (`Analysis/MvPolynomial/Hyperbolic.lean`), `MvPolynomial.IsHyperbolic.of_mem_gardingCone` and
  `MvPolynomial.IsHyperbolic.convex_gardingCone` (`Analysis/MvPolynomial/Hyperbolic/Garding.lean`):
  real homogeneous hyperbolic polynomials and their Gårding cones, used in §3.1.
- `TauCeti.IsSemialgebraic` and `TauCeti.HasSemialgebraicProjections`
  (`Geometry/RealAlgebraic/Semialgebraic/Basic.lean`),
  `TauCeti.IsSemialgebraic.exists_ne_zero_polynomial_of_interior_eq_empty`
  (`Geometry/RealAlgebraic/Semialgebraic/AlgebraicDependence.lean`) and
  `TauCeti.exists_pos_mdifferentiableOn_ofFn_eq_add_pow_factorial`
  (`Geometry/Manifold/SymmetricPower/Puiseux.lean`): semialgebraic sets, the closure of
  semialgebraic sets under projection, an algebraic relation for semialgebraic graphs and the
  holomorphic Puiseux theorem, used in §4.1. The Tarski–Seidenberg theorem is the instance
  `HasSemialgebraicProjections ℝ` of `Geometry/RealAlgebraic/CAD/Existence.lean`.
- `TauCeti.Symbol` and `TauCeti.Symbol.IsUniform` (`Analysis/Pseudodifferential/Symbol/Basic.lean`)
  and `TauCeti.Symbol.quantizeUniformBesselPotentialSpace`
  (`Analysis/Pseudodifferential/BesselPotentialSpace.lean`), with
  `TauCeti.Symbol.IsUniform.hasBesselPotentialSpaceExtension`
  (`Analysis/Pseudodifferential/Lp/BesselPotentialSpace.lean`), which says that for complex Hilbert
  fibres this operator extends `Op(a)` from Schwartz functions: uniform symbols and their action on
  `Hˢ`, used in the Conventions, §6.1 and `Suggested.lean`.
- `BesselPotentialSpace.inclusion` (`Analysis/Sobolev/BesselPotential/Inclusion.lean`): the
  inclusion `Hˢ → Hʳ` for `r ≤ s`, used in the Conventions, §6.4 and `Suggested.lean`.
- `TauCeti.SymmetricHyperbolic.LinearSystem` with `IsSymmetricHyperbolic`, `IsPropagationSpeed` and
  `IsClassicalSolution` (`Analysis/PDE/SymmetricHyperbolic/Basic.lean`): the systems of
  SymmetricHyperbolicSystems §1.2, used in the Conventions, §6.5 and Layer 13.
- `TauCeti.ExponentialIntegrators.IsEvolutionFamily`,
  `TauCeti.ExponentialIntegrators.HasGrowthBound` and
  `TauCeti.ExponentialIntegrators.IsMildSolutionOn`
  (`Analysis/ODE/ExponentialIntegrators/EvolutionFamily.lean`): evolution families and mild
  solutions, used in Layer 12 and `Suggested.lean`.
- `TauCeti.le_mul_exp_of_le_add_mul_integral` (`Analysis/ODE/Gronwall/Integrable.lean`): Grönwall's
  inequality in integral form, used in §6.2.
- `TauCeti.Symbol.besselPotential` (`Analysis/Pseudodifferential/Symbol/Frequency/Basic.lean`): the
  symbol `⟨ξ/2π⟩^s`, named in the Conventions to tell it apart from `Λ^s`.
- `TemperedDistribution.exists_besselPotential_smulLeftCLM_fourierMultiplierCLM_sub_eq_and_norm_le`
  and `TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto`
  (`Analysis/Sobolev/BesselPotential/Friedrichs.lean`): Friedrichs' lemma on `Hˢ` at every real
  order for scalar Schwartz coefficients, the case of §6.1 that the library has, used in §6.1.
- `TauCeti.Semigroups.StronglyContinuousSemigroup` (`Analysis/Semigroups/Basic.lean`),
  `TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound`
  (`Analysis/Semigroups/GrowthBound.lean`) and
  `TauCeti.Semigroups.StronglyContinuousSemigroup.generator`
  (`Analysis/Semigroups/Generator/Basic.lean`): semigroups, their growth bounds and generators, used
  in Layer 12 and `Suggested.lean`.

### From TauCetiRoadmap.SymmetricHyperbolicSystems

`Suggested.lean` does not import it.

- §1.2: linear systems, symmetric hyperbolicity and classical solutions, consumed in the
  Conventions, §6.3, §6.5 and §13.1.
- §2.1: the energy identity, consumed in §13.4.
- §2.2: finite propagation speed, consumed in §6.5.
- §2.3: uniqueness and the `L²` energy estimate, consumed in §13.3.
- §7.3: the Cauchy problem for a general `A⁰`, consumed in §6.5 and §13.3.

### From TauCetiRoadmap.PseudodifferentialOperators

`Suggested.lean` does not import it.

- §2.1: local and uniform symbols, consumed in §6.1, §8.1 and §8.2.
- §4.1: composition and adjoints, consumed in §6.1, §8.1, §8.3, §9.1 and §10.1.
- §5.1: `Hˢ` mapping estimates at every real order, consumed in §6.1, §8.1 and §8.3.

### From TauCetiRoadmap.CompressibleEulerEquations

`Suggested.lean` does not import it.

- §4.4: the Friedrichs mollifier and Friedrichs' lemma on `ℝⁿ` in `L²`, consumed in §6.1.

### From TauCetiRoadmap.FiniteDifferenceStabilityAndMethodOfLines

`Suggested.lean` does not import it.

- §3.4: the Kreiss theorem for `e^{tT}`, consumed in §5.1.

### From TauCetiRoadmap.HamiltonJacobiAndConservationLaws

`Suggested.lean` does not import it.

- §2.1: the characteristic system, consumed in §13.2.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

`Suggested.lean` does not import it.

- §10.2: stationary phase with its uniform version, consumed in §5.3.

### From TauCetiRoadmap.ExponentialIntegrators

`Suggested.lean` does not import it; it uses the library declarations listed under Tau Ceti.

- §1.1: evolution families and mild solutions, consumed in the Layer 12 preamble, §12.2 and §12.3.

## References

- S. Benzoni-Gavage and D. Serre, *Multi-dimensional Hyperbolic Partial Differential Equations:
  First-order Systems and Applications*, Oxford University Press, 2007. Chapters 1–2.
- P. Brenner, The Cauchy problem for symmetric hyperbolic systems in `Lp`, *Math. Scand.* 19 (1966).
- J. Chazarain, Opérateurs hyperboliques à caractéristiques de multiplicité constante, *Ann. Inst.
  Fourier* 24 (1974).
- F. Colombini, E. De Giorgi and S. Spagnolo, Sur les équations hyperboliques avec des coefficients
  qui ne dépendent que du temps, *Ann. Scuola Norm. Sup. Pisa Cl. Sci.* (4) 6 (1979).
- F. Colombini, E. Jannelli and S. Spagnolo, Well-posedness in the Gevrey classes of the Cauchy
  problem for a non-strictly hyperbolic equation with coefficients depending on time, *Ann. Scuola
  Norm. Sup. Pisa Cl. Sci.* (4) 10 (1983).
- F. Colombini and S. Spagnolo, An example of a weakly hyperbolic Cauchy problem not well posed in
  `C^∞`, *Acta Math.* 148 (1982).
- L. C. Evans, *Partial Differential Equations*, 2nd ed., American Mathematical Society, 2010.
  Chapter 7.
- H. Flaschka and G. Strang, The correctness of the Cauchy problem, *Adv. Math.* 6 (1971).
- G. B. Folland, *Introduction to Partial Differential Equations*, 2nd ed., Princeton University
  Press, 1995. Chapter 1.
- K. O. Friedrichs, The identity of weak and strong extensions of differential operators, *Trans.
  Amer. Math. Soc.* 55 (1944).
- L. Gårding, Linear hyperbolic partial differential equations with constant coefficients, *Acta
  Math.* 85 (1951).
- L. Hörmander, *The Analysis of Linear Partial Differential Operators* I, Springer, 1983. Chapter
  8.
- L. Hörmander, *The Analysis of Linear Partial Differential Operators* II, Springer, 1983. Chapter
  12 and the appendix on the Seidenberg–Tarski theorem.
- F. John, *Partial Differential Equations*, 4th ed., Springer, 1982. Chapter 3.
- T. Kato, Linear evolution equations of "hyperbolic" type, *J. Fac. Sci. Univ. Tokyo Sect. I* 17
  (1970).
- T. Kato, Linear evolution equations of "hyperbolic" type, II, *J. Math. Soc. Japan* 25 (1973).
- H.-O. Kreiss, Über die Stabilitätsdefinition für Differenzengleichungen die partielle
  Differentialgleichungen approximieren, *BIT* 2 (1962).
- P. D. Lax, Asymptotic solutions of oscillatory initial value problems, *Duke Math. J.* 24 (1957).
- J. Leray, *Hyperbolic Differential Equations*, lecture notes, Institute for Advanced Study, 1953.
- S. Mizohata, Some remarks on the Cauchy problem, *J. Math. Kyoto Univ.* 1 (1961).
- L. Nirenberg, An abstract form of the nonlinear Cauchy–Kowalewski theorem, *J. Differential Geom.*
  6 (1972).
- T. Nishida, A note on a theorem of Nirenberg, *J. Differential Geom.* 12 (1977).
- A. Pazy, *Semigroups of Linear Operators and Applications to Partial Differential Equations*,
  Springer, 1983. Chapter 5.
- J. Rauch, BV estimates fail for most quasilinear hyperbolic systems in dimensions greater than
  one, *Comm. Math. Phys.* 106 (1986).
- J. Rauch, *Hyperbolic Partial Differential Equations and Geometric Optics*, Graduate Studies in
  Mathematics 133, American Mathematical Society, 2012. Chapters 2, 3 and 5.
- M. E. Taylor, *Partial Differential Equations* II, 2nd ed., Springer, 2011. Chapter 7.
