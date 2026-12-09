# Roadmap: general elliptic boundary problems

**Summary.** A linear elliptic boundary problem pairs a differential operator `L` on a domain `Ω`
with boundary operators `B_1, …, B_m` on `∂Ω`. Agmon, Douglis and Nirenberg showed that one
algebraic condition at each boundary point, the Lopatinskii–Shapiro (complementing) condition,
decides whether the problem behaves like the Dirichlet problem for the Laplacian: Schauder and `Lᵖ`
estimates up to the boundary, regularity, and the Fredholm property. The condition reads: once the
coefficients are frozen at a boundary point and the tangential variables are Fourier transformed,
the ordinary differential equation `L°(ξ′ + nD_t)v = 0`, with `n` the inner normal, on the half-line
`t > 0` has, for every tangential frequency `ξ′ ≠ 0`, exactly one bounded solution with prescribed
values of `B_1 v, …, B_m v` at `t = 0`. This roadmap builds that theory for Douglis–Nirenberg
systems with general boundary operators on bounded smooth domains.

It extends the scalar second-order theory of [PDE](../PDE/README.md), the Dirichlet problem in
`C^{2,α}` and `W^{2,p}`, the maximum principle and the Hopf lemma, to systems and general boundary
conditions, and gives PDE's weak Neumann problems their regularity up to the boundary.
[FunctionSpacesOnDomainsAndBoundaries](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4808)
supplies the domains, the boundary spaces in which the data live, and the traces with their right
inverses. [EllipticSystemsAndElasticity](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4802)
supplies the Legendre–Hadamard condition, the weak displacement and traction problems and the weak
Stokes problem, which this roadmap carries to `W^{2,p}` and `C^{2,α}` up to the boundary.
[RiemannianGeometry](../RiemannianGeometry/README.md) supplies the domains in a manifold and the
Sobolev spaces on them that Layer 11 uses.

Layer 1 defines Douglis–Nirenberg systems, proper ellipticity and the Lopatinskii–Shapiro condition,
with its algebraic form and the decisive examples. The Dirichlet problem for Legendre–Hadamard
systems satisfies it; the tangential derivative condition for the Laplacian satisfies it in the
plane and fails in every dimension `d ≥ 3`; Bitsadze's operator `∂_z̄²` is elliptic but not properly
elliptic, and its Dirichlet problem on the disc has an infinite-dimensional kernel. Layer 2 solves
the model problems on the half-space through the partial Fourier transform and builds the Poisson
kernels. Layers 3 and 4 prove the Schauder and `Lᵖ` estimates up to the boundary. Layer 5 proves the
Fredholm property, the independence of the index from the function spaces and its homotopy
invariance, and computes the index `2 − 2w` of the oblique derivative problem on the disc, `w` the
winding number of the direction field. Layer 6 proves Agmon's parameter-elliptic resolvent estimates
and the sectoriality of `Lᵖ` realizations; Layer 7 proves Morrey and Nirenberg's analytic regularity
up to the boundary. Layer 8 is the regularity theory of the Neumann, Robin and oblique derivative
problems for second-order equations, with uniqueness by the Hopf lemma. Layer 9 treats the
displacement and traction problems of linear elasticity in `W^{2,p}` and `C^{2,α}` and Cattabriga's
theorem for the Stokes system. Layer 10 reduces transmission problems to boundary problems by
doubling, and Layer 11 carries the theory to manifolds with boundary through charts.

The main sources are Agmon, Douglis and Nirenberg's two papers (1959, 1964), Agmon (1962),
Agranovich and Vishik (1964), Wloka, Rowley and Lawruk (1995), Gilbarg and Trudinger (2001),
Morrey (1966), Galdi (2011) and Ladyzhenskaya and Ural'tseva (1968).

## Conventions

- **Space.** `d ≥ 2` is the dimension and `ℝ^d = ℝ × E` with `E` a real inner product space of
  dimension `d − 1`, as in FunctionSpacesOnDomainsAndBoundaries, whose Lean ambient space is the
  Euclidean product of `ℝ` and `E`. A point is `x = (t, x′)` with `t ∈ ℝ` and `x′ ∈ E`. The
  half-space is `ℝ^d_+ = {t > 0}`, its boundary `{t = 0}` is identified with `E`, and `e_t` is its
  inward unit normal. Coordinates `x_0 = t, x_1, …, x_{d−1}` are taken in an orthonormal basis of
  `E` when coefficients are written with indices.
- **Domains.** A bounded Lipschitz domain is PDE §1.6's. For `k ≥ 1`, a bounded `C^{k,1}` domain is
  PDE §9.1's class for `k = 1` and EllipticSystemsAndElasticity §7.1's for `k ≥ 2`, written in
  FunctionSpacesOnDomainsAndBoundaries §5.1's chart form `IsCkOneDomainWith k Ω L` (PDE §1.6's
  Lipschitz predicate with `C^k` chart graph functions whose `k`-th derivative is `L`-Lipschitz).
  For `k ≥ 1` and `0 < α < 1`, a bounded `C^{k,α}` domain is PDE §1.6's predicate with chart graph
  functions in PDE §1.7's `C^{k,α}`; PDE §5.6 uses the case `k = 2`, and §3.2 defines the class for
  every `k`. A domain is smooth when it is `C^{k,1}` for every `k`, and real-analytic when its chart
  graph functions are real-analytic. `ν` is the outer unit normal of
  FunctionSpacesOnDomainsAndBoundaries §5.1 and `n = −ν` the inner one.
- **Symbols.** `D = −i∂`, so that `D^γ e^{i⟨x, ξ⟩} = ξ^γ e^{i⟨x, ξ⟩}` for a multi-index `γ`. A
  linear differential operator of order at most `k` is `P(x, D) = Σ_{|γ|≤k} a_γ(x)D^γ`, and its
  part of order exactly `k` has the symbol `P°(x, ξ) = Σ_{|γ|=k} a_γ(x)ξ^γ`. The Laplacian is
  `Δ = −Σ D_α²`, so `−Δ` has the symbol `|ξ|²`, and `β · ∇ = i β · D` has the symbol `iβ · ξ`.
  Layers 1 and 2 allow complex coefficients and complex-valued unknowns. From Layer 3 on, the
  function spaces are Tau Ceti's real-valued ones, and an operator with complex coefficients
  acting on complex-valued functions is read as the real system of their real and imaginary
  parts. In §6.2, where the spectral parameter is complex, these real systems carry the complex
  structure `(a, b) ↦ (−b, a)` of multiplication by `i`, so that `Lᵖ(Ω)^N` and `W^{k,p}(Ω)^N`
  with complex values are complex Banach spaces and Tau Ceti's `LinearPMap.resolventSet` is taken
  over `ℂ`.
- **Fourier transform.** `ĝ(ξ) = ∫ e^{−i⟨x, ξ⟩}g(x) dx`, on `ℝ^d`, on `E` (the partial transform
  in `x′`) or on `ℝ`: Mathlib's `𝓕`, whose kernel is `e^{−2πi⟨x, ξ⟩}`, composed with the dilation
  of `ξ` by `1/(2π)`. With this normalization `(D^γ g)^ = ξ^γ ĝ`, matching the symbols.
- **Douglis–Nirenberg systems.** A system `Lu = f` of `N` equations in `N` unknowns
  `u = (u_1, …, u_N)` carries integer weights `s_1, …, s_N` (equations) and `t_1, …, t_N`
  (unknowns) with `max_i s_i = 0`, such that `L_ij` has order at most `s_i + t_j` (and `L_ij = 0`
  when `s_i + t_j < 0`). Its principal part `L°` has entries `L°_ij`, the part of `L_ij` of order
  exactly `s_i + t_j`. Boundary operators `B_h`, `h = 1, …, m`, carry weights `r_h` with `B_hj` of
  order at most `r_h + t_j`, and principal part `B°` likewise. A scalar operator of order `2m` is
  the case `N = 1`, `s_1 = 0`, `t_1 = 2m`, and a boundary operator of order `m_h` has
  `r_h = m_h − 2m`. Second-order systems in the form of EllipticSystemsAndElasticity have `s_i = 0`
  and `t_j = 2`.
- **Function spaces.** `W^{k,p}(Ω)` is Tau Ceti's `Wkp volume Ω p k`, families `κ → Wkp …` for maps
  as in EllipticSystemsAndElasticity, and `‖·‖_{k,p}` its norm. `W^{s,p}(∂Ω)` is
  FunctionSpacesOnDomainsAndBoundaries' boundary space (§2.1 for `0 < s < 1`, §5.1 for
  `0 < s < k + 1` on `C^{k,1}` domains). `C^{k,α}(Ω̄)` is PDE §1.7's `C^{k,α}(Ω)` for
  `0 < α ≤ 1`, and `C^{k,α}(∂Ω)` is the space of restrictions `G|_{∂Ω}`, `G ∈ C^{k,α}(Ω̄)`, with the
  quotient norm `inf ‖G‖_{C^{k,α}(Ω̄)}` (Gilbarg–Trudinger, §6.2). `B u` on `∂Ω` is computed from
  the traces of the derivatives of `u` (FunctionSpacesOnDomainsAndBoundaries §5.2).
- **Seminorms on the half-space.** For a function `g` on `{t = 0}` and `k ≥ 1`, `|g|_{k,p}` is the
  infimum of `‖∇^kG‖_{L^p(ℝ^d_+)}` over the `G` with trace `g` on `{t = 0}` that lie in
  `W^{k,p}(ℝ^d_+ ∩ B_R)` for every `R` and have `∇^kG ∈ L^p(ℝ^d_+)`; a datum of bounded support that
  has such an extension has one of bounded support, a cutoff of it. `[f]_{k,α}` is the `α`-Hölder
  seminorm of `∇^k f`.
- **Notation.** `H^k = W^{k,2}`. `C^k(Ω̄)` and `C^∞(Ω̄)` are the functions on `Ω` whose
  derivatives of order at most `k`, or of every order, extend continuously to `Ω̄`. `T` is the
  trace of PDE §1.6, `γ_j u` the `j`-th normal trace of FunctionSpacesOnDomainsAndBoundaries §5.2,
  and `dσ` the surface measure of PDE §1.6. `B_ρ` is a ball of radius `ρ` and
  `B⁺_ρ = B_ρ ∩ ℝ^d_+`. `𝒮(ℝ^d)` and `𝒮(E)` are Schwartz spaces, and `𝒮(ℝ^d_+)` holds the
  restrictions of `𝒮(ℝ^d)` to the closed half-space.
- **Fredholm operators.** A bounded linear map between Banach spaces is Fredholm when its kernel
  is finite-dimensional and its range is closed of finite codimension (Mathlib's
  `ContinuousLinearMap.IsFredholm`); its index is Tau Ceti's `ContinuousLinearMap.index`,
  `dim ker − codim range`.
- **Reused letters.** `λ, μ` are the Lamé constants in Layer 9; `λ` is also an ellipticity or
  Legendre–Hadamard constant and, in Layer 6, the spectral parameter. `ν` is the outer normal and,
  in §9.2, the viscosity, where the normal is written `n = −ν`. `t` is the normal variable and
  `s_i, t_j` are weights, with `t = max_j t_j` in §3.2 and §4.2; `s` is also a real variable or a
  homotopy parameter, and `σ` a fractional order or a homotopy parameter. `D = −i∂`; `D` is also
  the unit disc and, in Layer 11, a domain in `M`. `E` is the tangential space and, in Layer 11,
  a vector bundle. `m` counts boundary conditions and `m_h` is the order of `B_h` in the scalar
  case; `l, m` also index spherical harmonics. `M⁺` is the space of bounded solutions and the
  polynomial of their exponents. `p` is an exponent and, in §9.2, the pressure, whose frozen form
  is `π`. `q` is an exponent, a degree bound in §2.2 and, as `2q`, the order in Layer 6. `𝒮` is a
  Schwartz space and, in §9.2, the Stokes operator. `w` is a winding number, the whole-space
  solution in §§2.2–4.1, a vector in §5.1 and, in Layer 10, the solution on `t < 0`. `n` is the
  inner normal and, in Checks, an integer; `k` is an order, an integer and, in §1.3's Checks, a
  unit vector. `h` indexes boundary operators and, in Layer 2, is a datum. `β` is a direction
  field and `γ` a multi-index, a Robin coefficient or, as `γ_j`, a trace; `ζ` is a vector, a
  cutoff or a spectral parameter; `C` is a constant or an elasticity tensor; `H` is a matrix of
  functions in §1.2 and, as `H^k`, a Sobolev space; `κ` indexes the
  components of a map in Lean and, as `κ_{jh}`, is a degree in Layer 2. `L` is an operator and, in
  the Domains bullet, a Lipschitz constant; `g` is a datum and, in Layer 11, the metric. `T` is
  the trace, `T_C` the traction operator, `T_h` a transmission operator and, in §3.1, a singular
  integral operator. `K` is a compact set, a compact operator or the potential in `∇*∇ + K`, and
  `K_h`, `K_{jh}` are Poisson kernels. `Φ` is a diffeomorphism, the fundamental solution in §2.2
  and the operator of §5.3. `S` is the sector of Layer 6 and, in §9.1, a symmetric matrix. `A` is
  a coefficient tensor, `A_B` the realization of §6.2 and, with `B`, a constant in §10.2's Checks.
  `G` is an extension of a datum, the matrix of §1.2's invariance or, in Layer 11, a bundle, and
  `F` is a holomorphic function in §5.3 or a bundle.
- **Constants** depend only on the data listed with them, and are quantified before the functions.

## Layer 1: ellipticity and the Lopatinskii–Shapiro condition

### 1.1 Douglis–Nirenberg systems and proper ellipticity

Fix a point `x` and write `L°(ξ) = L°(x, ξ)`. The system is **elliptic** at `x` when
`det L°(ξ) ≠ 0` for every real `ξ ≠ 0`, and **uniformly elliptic** on a set `U` with constant
`λ > 0` when `λ|ξ|^{2m} ≤ |det L°(x, ξ)| ≤ λ^{−1}|ξ|^{2m}` for `x ∈ U` and real `ξ`, where
`2m = Σ_i s_i + Σ_j t_j` is the degree of `det L°`; it is even for properly elliptic systems,
while `∂_z̄` in the plane is elliptic of degree `1`. It is **properly elliptic**
at `x` when, for every pair of linearly independent real vectors `ξ, ζ`, the polynomial
`τ ↦ det L°(ξ + τζ)` has exactly `m` roots with positive imaginary part, counted with multiplicity
(Agmon–Douglis–Nirenberg 1964, Section 1). Prove:

- `det L°` is homogeneous of degree `2m`, and replacing the weights `(s_i, t_j, r_h)` by
  `(s_i + c, t_j − c, r_h + c)` for an integer `c` changes neither `L°`, `B°` nor the conditions,
  so the normalization `max_i s_i = 0` loses nothing.
- **No real roots.** If the system is elliptic at `x`, then `det L°(ξ + τζ)` has degree exactly `2m`
  in `τ` with leading coefficient `det L°(ζ) ≠ 0`, and no real root; so the numbers `m⁺(ξ, ζ)` and
  `m⁻(ξ, ζ)` of roots in the upper and lower half-planes add up to `2m` and depend continuously,
  hence locally constantly, on `(ξ, ζ)` (`natDegree_aeval_add_mul_X` and
  `eval_aeval_add_mul_X_ne_zero` state the degree and the absence of real roots in the scalar
  case).
- **Dimension three and higher.** For `d ≥ 3` every elliptic system is properly elliptic: the
  pairs `(ξ, ζ)` of linearly independent vectors form a connected set containing `(ξ, ζ)` and
  `(−ξ, ζ)`, and `det L°(−ξ + τζ) = det L°(ξ − τζ)` maps the roots `τ` to `−τ`, so
  `m⁺(−ξ, ζ) = m⁻(ξ, ζ)` and `m⁺ = m⁻ = m` (`two_mul_upperRootCount_of_three_le` states the scalar
  case).
- **Real coefficients.** If the coefficients of the `L_ij` written with `∂^γ` are real, `det L°(ξ)`
  is `(−1)^m` times a real polynomial, its roots in `τ` come in conjugate pairs, and the system is
  properly elliptic in every dimension (`two_mul_upperRootCount_of_im_coeff_eq_zero` states the
  scalar case, for the real polynomial). In particular every second-order system satisfying the
  Legendre–Hadamard condition (EllipticSystemsAndElasticity §1.1) is properly elliptic, with
  `m = N`.
- **Change of variables.** If `Φ` is a `C^k` diffeomorphism, `k` the highest order of the `L_ij`,
  and `v = u ∘ Φ^{−1}`, the transformed
  system has principal symbol `L°(Φ^{−1}(y), DΦ(Φ^{−1}(y))ᵀ ξ)` at `y`; so ellipticity, uniform
  ellipticity (with another constant) and proper ellipticity are preserved.

*Needs:* EllipticSystemsAndElasticity §1.1 (the Legendre–Hadamard condition and the symbol);
Mathlib `Polynomial.roots` and `Matrix.det`.

**Checks.**

- The Laplacian: `det L° = −|ξ|²` with `t = 2`; the roots of `−(|ξ|² + τ²)` for `ζ = e_t`,
  `ξ ⊥ e_t` are `±i|ξ|`, so `m = 1`.
- Bitsadze's operator `∂_z̄² = −(D_x + iD_y)²/4` on `ℝ² = ℂ` (Bitsadze 1948), with `t = y`, has
  symbol `−(ξ + iτ)²/4`. It is elliptic, since `ξ + iτ ≠ 0` for real `(ξ, τ) ≠ 0`. The double root
  `τ = iξ` lies in the upper half-plane for `ξ > 0` and in the lower one for `ξ < 0`, so `m⁺` is `2`
  or `0` and never `1`: the operator is not properly elliptic (`eval_bitsadzeNormalSymbol_ne_zero`
  and `upperRootCount_bitsadzeNormalSymbol` in `Suggested.lean`, with `bitsadzeNormalSymbol` the
  symbol `(τ − iξ)²/4 = −(ξ + iτ)²/4`). Its real `2 × 2` form acting on `(Re u, Im u)` has
  determinant `(ξ + iτ)²(ξ − iτ)²/16`, with the roots `iξ` and `−iξ`, each double: it is properly
  elliptic with `m = 2`, as the real-coefficient bullet says.
- The Cauchy–Riemann system `(∂_x u − ∂_y v, ∂_y u + ∂_x v)` on the half-plane `y > 0`, with the
  normal variable `t = y`, `s = (0, 0)` and `t = (1, 1)`, has
  `det L°(ξ) = −|ξ|²`: elliptic with `m = 1`, so it takes one real boundary condition.
- The Stokes system `(−νΔu + ∇p, div u)` in `d` dimensions with `s = (0, …, 0, −1)` and
  `t = (2, …, 2, 1)` has `det L°(ξ) = ν^{d−1}|ξ|^{2d}`, by the Schur complement of the block
  matrix with rows `(ν|ξ|²I, iξ)` and `(iξᵀ, 0)`: elliptic with `m = d`, as many conditions as the
  components of a Dirichlet datum for the velocity.

### 1.2 The Lopatinskii–Shapiro condition

Let `x` be a point of `∂Ω`, or of `{t = 0}` for the half-space, with inner unit normal `n`, and
freeze the coefficients at `x`. For a tangential `ξ′ ≠ 0` (`⟨ξ′, n⟩ = 0`) let `M⁺(ξ′)` be the space
of solutions `v : ℝ → ℂ^N` of `L°(ξ′ + nD_t)v = 0` that are bounded on `[0, ∞)`. The pair `(L, B)`
satisfies the **Lopatinskii–Shapiro condition** at `x` (Lopatinskii 1953; Shapiro 1953) when, for
every tangential `ξ′ ≠ 0`, the map `v ↦ (B°_h(ξ′ + nD_t)v(0))_h` is a bijection `M⁺(ξ′) → ℂ^m`
(Agmon–Douglis–Nirenberg 1964, Section 1; Wloka–Rowley–Lawruk, Chapter 2). Prove:

- **Dimension.** If `L` is elliptic at `x`, `M⁺(ξ′)` consists of vector exponential polynomials
  `Σ p_k(t)e^{iτ_kt}` over the roots `τ_k` of `det L°(ξ′ + τn)` with `Im τ_k > 0`, and its
  dimension is `m⁺(ξ′, n)`. In particular the Lopatinskii–Shapiro condition forces
  `m⁺(ξ′, n) = m` for every tangential `ξ′ ≠ 0`, that is proper ellipticity at `x`.
  `Suggested.lean` states the scalar case at one frequency: `isBoundedHalfLineSolution_iff` and
  `exists_linearIndependent_isBoundedHalfLineSolution` the description and the dimension, and
  `IsLopatinskiiShapiroAt.upperRootCount_eq` the count, with `IsLopatinskiiShapiroAt` the
  condition, `polyDerivOp` the operator `p(D_t)`, `IsBoundedHalfLineSolution` the solutions in
  `M⁺`, `plusFactor` the polynomial `M⁺` and `upperRootCount` the number `m⁺`.
- **Algebraic form.** Under proper ellipticity, with `M⁺(ξ′, τ) = Π_k(τ − τ_k)` over those roots,
  the condition holds exactly when the rows of the matrix `B°(ξ′ + τn) adj L°(ξ′ + τn)` are
  linearly independent modulo `M⁺(ξ′, τ)` as polynomials in `τ` (Agmon–Douglis–Nirenberg 1964,
  Section 1). In the scalar case this says that `B°_1(ξ′ + τn), …, B°_m(ξ′ + τn)` are linearly
  independent modulo `M⁺(ξ′, τ)` (`isLopatinskiiShapiroAt_iff_linearIndependent` states it at one
  frequency).
- **Invariance.** The condition is unchanged by a change of weights and by replacing `B` with `GB`
  for a matrix `G` of tangential differential operators of the following form. Its entry `G_{hk}`
  has order at most `r_h − r_k`, and is zero when that is negative, and its entries with `r_h = r_k`
  are functions that form invertible blocks (`isLopatinskiiShapiroAt_sum_C_mul_iff` states the
  scalar case at one frequency, where `G` is an invertible matrix of numbers). It is also unchanged
  by a `C^k` diffeomorphism `Φ` from a neighbourhood `U` of `x` onto a neighbourhood `U′` of `Φ(x)`
  with `Φ(U ∩ Ω) = U′ ∩ Ω′`, `k` the highest order in `L` and `B`: the frozen problem transforms by
  the linear map `DΦ(x)`, which maps the tangential space and the inner half-space to their
  counterparts. Finally it is unchanged when `u` is replaced by `Hu`, `L` by `G′LH^{−1}` and `B` by
  `G″BH^{−1}`, for invertible matrices of functions `H`, `G′` and `G″` that mix only components of
  equal weight (`t_j` for `H`, `s_i` for `G′`, `r_h` for `G″`), as a change of trivialization in
  Layer 11 does: `M⁺(ξ′)` becomes `H(x)M⁺(ξ′)`.
- **Uniformity.** If the coefficients are continuous, `L` is elliptic and the condition holds at
  every point of a compact set `K ⊆ ∂Ω`, then `M⁺(x, ξ′)` depends continuously on
  `(x, ξ′) ∈ K × {|ξ′| = 1}` as a subspace of the solutions of the ODE, since the roots in the
  upper half-plane stay away from the real axis. The inverse of the boundary map is then bounded
  uniformly there. This uniform constant enters every estimate of Layers 3 and 4.

*Needs:* §1.1; Mathlib `Polynomial.roots`, `Polynomial.aeval` and `iteratedDeriv`.

**Checks.**

- The ODE form counts the decaying solutions: for `−Δ` and `ξ′ ≠ 0`, `M⁺(ξ′)` is spanned by
  `e^{−|ξ′|t}`, the root `τ = i|ξ′|` of `τ² + |ξ′|²` giving `e^{iτt} = e^{−|ξ′|t}`.
- For Bitsadze's operator in the scalar form, `M⁺(ξ)` is spanned by `e^{−ξt}` and `te^{−ξt}` for
  `ξ > 0` and is `{0}` for `ξ < 0`; no choice of one boundary condition makes the map onto `ℂ` for
  `ξ < 0`, as the dimension bullet predicts.

### 1.3 Examples

Prove:

- **Dirichlet for Legendre–Hadamard systems.** For a second-order system with real constant
  coefficients `A` satisfying the Legendre–Hadamard condition with constant `λ`
  (EllipticSystemsAndElasticity §1.1), the Dirichlet condition `u = g` (`m = N`, `r_h = −2`)
  satisfies the Lopatinskii–Shapiro condition at every boundary point. Route: if `v ∈ M⁺(ξ′)` has
  `v(0) = 0`, it decays exponentially by §1.2; extend it by `0` to `t < 0`, so that it lies in
  `H¹(ℝ)`; Plancherel in `t` and the identity
  `Re⟨A(η)ζ, ζ⟩ = ⟨A(η)a, a⟩ + ⟨A(η)b, b⟩ ≥ λ|η|²|ζ|²` for `ζ = a + ib` give
  `0 = Re ∫_0^∞ ⟨L°(ξ′ + nD_t)v, v⟩ dt ≥ λ ∫ |(ξ′, τ)|²|v̂(τ)|² dτ`, so `v = 0`.
- **Oblique derivatives.** Let `a` be a real symmetric positive definite `d × d` matrix and
  `L° = Σ a_{αβ}ξ_αξ_β`, with the boundary operator `β · ∇ + γ` for a real vector `β` and any
  zero-order term `γ`. The Lopatinskii–Shapiro condition holds exactly when `⟨β, n⟩ ≠ 0`, or
  `d = 2` and `β ≠ 0`. Route: `M⁺(ξ′)` is spanned by `e^{iτ⁺t}` for the root `τ⁺` of
  `L°(ξ′ + τn)` with `Im τ⁺ > 0`, and the boundary symbol is `i(⟨β, ξ′⟩ + ⟨β, n⟩τ⁺)`, which
  vanishes exactly when `⟨β, n⟩ = 0` and `⟨β, ξ′⟩ = 0`; such a tangential `ξ′ ≠ 0` exists when
  `⟨β, n⟩ = 0` and `d ≥ 3`, or `β = 0`. The Neumann and conormal conditions (`β = ν` and
  `β = aν`) satisfy it in every dimension, and the tangential condition `β ⊥ ν`, `β ≠ 0`, exactly
  when `d = 2` (`forall_isLopatinskiiShapiroAt_oblique_iff` states the case `a = I`, with the
  symbols `laplaceNormalSymbol` and `obliqueSymbol`).
- **Biharmonic operator.** For `Δ²` (`m = 2`, `M⁺ = (τ − i|ξ′|)²`) the Dirichlet pair `(u, ∂_ν u)`
  and the Navier pair `(u, Δu)` satisfy the condition, and the pair `(Δu, ∂_νΔu)` does not
  (`isLopatinskiiShapiroAt_biharmonic`).
- **Cauchy–Riemann system.** For the system of §1.1's Checks every real condition
  `au + bv = g` with `(a, b) ≠ 0` satisfies the condition, since `M⁺(ξ′)` is spanned by
  `(i sign ξ′, 1)e^{−|ξ′|t}` and `ia sign ξ′ + b ≠ 0`.
- **Bitsadze's Dirichlet problem.** On the unit disc `D ⊂ ℂ` the functions `(1 − |z|²)zⁿ`, `n ≥ 0`,
  satisfy `∂_z̄²u = 0` and vanish on `∂D` (`bitsadze_kernel`), so the Dirichlet problem for `∂_z̄²`
  has an infinite-dimensional kernel in `C^∞(D̄)` (`bitsadze_kernel_linearIndependent`, the
  independence on `D̄`). In the real
  form of §1.1's Checks the Dirichlet condition `Re u = Im u = 0` fails the Lopatinskii–Shapiro
  condition: for `ξ > 0`, `M⁺(ξ)` is spanned by the complex solutions `(1, −i)e^{−ξt}` and
  `(1, −i)te^{−ξt}` (the conjugate factor contributes none), and the second vanishes at `t = 0`.

*Needs:* §1.1, §1.2; EllipticSystemsAndElasticity §1.1 (the Legendre–Hadamard condition);
Mathlib's Fourier transform on `ℝ` and Plancherel's theorem; Tau Ceti `TauCeti.conjWirtingerDeriv`.

**Checks.**

- The oblique symbol for the Laplacian: with `v = e^{−|ξ′|t}` and `β = (β_0, β′)`, `β_0 = ⟨β, n⟩`,
  `B°v(0) = i⟨β′, ξ′⟩ − β_0|ξ′|`.
- The tangential condition fails in `d = 3` with an explicit family: for `β = (0, β′)` and a unit
  `k ∈ E` with `⟨k, β′⟩ = 0`, `u_s(t, x′) = e^{−st}cos(s⟨k, x′⟩)` is harmonic with `β · ∇u_s = 0`
  everywhere, `|u_s| ≤ 1`, and `∂_t²u_s = s²` at the origin: no estimate
  `‖u‖_{C^{2,α}(B⁺_{1/2})} ≤ C(‖Δu‖_{C^{0,α}(B⁺_1)} + ‖β · ∇u‖_{C^{1,α}(B_1 ∩ {t=0})} + sup_{B⁺_1}|u|)`
  can hold, matching the necessity statement of §5.1. In `d = 2` no such `k ≠ 0` exists.
- The biharmonic pairs, reduced modulo `M⁺` with `τ = s + i|ξ′|` and `s² ≡ 0`:
  `−(τ² + |ξ′|²) ≡ −2i|ξ′|s` and `τ(τ² + |ξ′|²) ≡ −2|ξ′|²s` are proportional, while `1` and
  `τ ≡ i|ξ′| + s` are independent.
- `∂_z̄²((1 − z z̄)zⁿ) = 0`: `∂_z̄` of `(1 − zz̄)zⁿ` is `−z^{n+1}`, which is holomorphic.

### Dependencies

EllipticSystemsAndElasticity §1.1; Mathlib's polynomials, determinants, iterated derivatives and
the Fourier transform on `ℝ`; Tau Ceti's `∂_z̄`.

## Layer 2: model problems on the half-space

Throughout this layer the coefficients are constant, `L = L°` and `B = B°`, and the pair satisfies
the Lopatinskii–Shapiro condition at every point of `{t = 0}` with inner normal `e_t`.

### 2.1 The partial Fourier transform

Prove (Agmon–Douglis–Nirenberg 1959, Section 2; 1964, Section 3):

- **Solution operator.** For `ξ′ ≠ 0` and `h ∈ ℂ^m`, let `v(·, ξ′)` be the unique element of
  `M⁺(ξ′)` with boundary values `h`. Then `v(t, ξ′) = Σ_h K̂_h(t, ξ′)h_h` with `K̂_{jh}` smooth on
  `[0, ∞) × (E ∖ {0})`, satisfying `K̂_{jh}(t/ρ, ρξ′) = ρ^{−(r_h + t_j)}K̂_{jh}(t, ξ′)` for
  `ρ > 0` and, for constants `C, c > 0`,
  `|∂_t^k ∂_{ξ′}^γ K̂_{jh}(t, ξ′)| ≤ C|ξ′|^{k − |γ| − r_h − t_j}e^{−c|ξ′|t}`.
- **Boundary problem with zero right side.** For `g ∈ 𝒮(E)^m` whose Fourier transform vanishes
  near `0`, `u_j(t, ·) = 𝓕^{−1}_{ξ′}(Σ_h K̂_{jh}(t, ·)ĝ_h)` is smooth on the closed half-space,
  decays with all derivatives as `t → ∞`, and solves `Lu = 0`, `Bu = g`; it is the only solution
  that is bounded with all its derivatives and tends to `0` as `t → ∞`.
- **Uniqueness of decaying solutions.** A solution `u ∈ 𝒮(ℝ^d_+)^N` of `Lu = 0`, `Bu = 0` is
  zero: for each `ξ′ ≠ 0` its partial Fourier transform lies in `M⁺(ξ′)` with zero boundary
  values.

*Needs:* §1.2; Mathlib's Fourier transform on `E` and on Schwartz space.

**Checks.**

- Dirichlet and Neumann for `−Δ`: `K̂ = e^{−|ξ′|t}` for `u = g` (`r + t = 0`) and
  `K̂ = e^{−|ξ′|t}/|ξ′|` for `∂_ν u = −∂_t u = g` (`r + t = 1`), with the homogeneities
  `ρ^0` and `ρ^{−1}` of the first bullet.
- The bound with `k = 1` for Neumann: `∂_tK̂ = −e^{−|ξ′|t}` has size `|ξ′|^{1 − 1}`, as the
  exponent `k − |γ| − r_h − t_j = 0` requires.

### 2.2 Poisson kernels and the inhomogeneous equation

Write `κ_{jh} = r_h + t_j − d + 1`. Prove (Agmon–Douglis–Nirenberg 1959, Section 2; 1964,
Section 3):

- **Poisson kernels.** For `t > 0` let `K_{jh}(t, ·) = 𝓕^{−1}_{ξ′}K̂_{jh}(t, ·)`. When
  `κ_{jh} ≥ 0`, `K̂_{jh}(t, ·)`, which is `O(|ξ′|^{−(r_h + t_j)})` near `ξ′ = 0`, need not be
  integrable there; it is then taken as a tempered distribution regularized smoothly in `t`, so
  that `K_{jh}` is defined up to a polynomial in `x′` of degree at most
  `κ_{jh}`. Then `K_{jh}` is smooth on the closed half-space minus the origin. When `κ_{jh} < 0` it
  is homogeneous of degree `κ_{jh}`, and `u_j = Σ_h K_{jh} ∗′ g_h`, `∗′` the convolution in `x′`,
  is §2.1's solution when `ĝ` vanishes near `0` and solves `L°u = 0`, `B°u = g` for every
  `g ∈ C_c^∞(E)^m`. When `κ_{jh} ≥ 0` it is homogeneous of degree `κ_{jh}` up to a polynomial
  times `log|x|`, and its derivatives of every order `q > κ_{jh}` are homogeneous of degree
  `κ_{jh} − q`.
- **Inhomogeneous equation.** For `f ∈ 𝒮(ℝ^d)^N` with `f̂` vanishing near `0`,
  `w = 𝓕^{−1}(L°(ξ)^{−1}f̂)` solves `L°w = f` on `ℝ^d`. For `q ≥ 0` the derivatives of order
  `q + t_j` of `w_j` are sums over `i` of Fourier multipliers homogeneous of degree `0` and smooth
  away from `0` applied to the derivatives of order `q − s_i` of `f_i`. For `f` with compact
  support whose derivatives of order `q − s_i` lie in `C^{0,α}` or `Lᵖ`, these multipliers define
  the derivatives of order `q + t_j` of a solution `w`, which is determined up to polynomials. If
  `f` is supported in the
  closed half-space, `f̂(ξ′, ·)` extends holomorphically to `Im τ < 0`, so it vanishes identically
  for small `|ξ′|`. Then `B°w` meets §2.1's hypothesis, and the solution of `L°u = f`, `B°u = 0` is
  `w` minus the solution of §2.1 with data `B°w`.
- **Derivatives of the Poisson integrals.** For `q ≥ max(0, r_h + 1)` the derivatives of order
  `q + t_j` of `K_{jh} ∗′ g` are sums of operators applied to the tangential derivatives of order
  `q − r_h` of `g`, with kernels `k(x′ − y′, t)` smooth on the closed half-space minus the origin
  and homogeneous of degree `1 − d`.

*Needs:* §2.1; Mathlib's Fourier transform on Schwartz space and of tempered distributions.

**Checks.**

- `ω_d` the area of the unit sphere: the Dirichlet kernel of `−Δ` is `P(t, x′) = 2t/(ω_d|x|^d)`,
  homogeneous of degree `1 − d = κ`, with `∫_E P(t, x′) dx′ = 1`. The Neumann kernel for `∂_ν u = g`
  is `2Φ` with `Φ(x) = |x|^{2−d}/((d − 2)ω_d)` for `d ≥ 3`, homogeneous of degree `2 − d = κ`, and
  `Φ = −(2π)^{−1}log|x|` for `d = 2`, where `κ = 0` and the logarithm appears. In every dimension
  `−∂_t(2Φ) = P`.
- The degree `κ_{jh}` follows from scaling: if `Bu = g` then `u(ρ·)` has boundary data
  `ρ^{r_h + t_j}g(ρ·)`, and `(K ∗′ g(ρ·))(x) = ρ^{−(d−1)−κ}(K ∗′ g)(ρx)` for `K` homogeneous of
  degree `κ`; matching the powers gives `κ = r_h + t_j − d + 1`.

### Dependencies

Layer 1; Mathlib's Fourier transform on Schwartz space and on tempered distributions.

## Layer 3: Schauder estimates

### 3.1 The half-space

For constant `(L°, B°)` satisfying the Lopatinskii–Shapiro condition, `0 < α < 1` and an integer
`l ≥ l₀ = max(0, max_h r_h + 1)`, prove (Agmon–Douglis–Nirenberg 1959, Part I; 1964,
Section 9):

- **Singular integrals in Hölder spaces.** A Fourier multiplier homogeneous of degree `0` and
  smooth away from `0` is a constant multiple of the identity plus an operator `T` with a kernel
  `k(x − y)` homogeneous of degree `−d` with mean zero on spheres. It satisfies
  `[Tf]_{0,α} ≤ C[f]_{0,α}` for `f ∈ C^{0,α}(ℝ^d)` with compact support. Gilbarg–Trudinger,
  Chapter 4, prove the case of the second derivatives of the Newtonian potential, which PDE §5.6
  uses, and PseudodifferentialOperators §5.4 maps classical operators of order `0` between
  Zygmund spaces locally and on compact bases; the bound here is the global one for the
  homogeneous seminorm.
- **Poisson integrals in Hölder spaces.** For `g` on `E` with `∇^{l−r_h}g ∈ C^{0,α}(E)` and
  `|∇^{l−r_h}g(x′)| ≤ C_g(1 + |x′|)^{−d}`, the derivatives of order `l + t_j` of `K_{jh} ∗′ g`,
  given by §2.2's last bullet, satisfy `Σ_j [K_{jh} ∗′ g]_{l+t_j,α} ≤ C[g]_{l−r_h,α;{t=0}}`, with
  `C` independent of `C_g`. Data with compact support, and the traces `B°_hw` of the whole-space
  solutions `w` of §2.2 for `f` with compact support, are of this kind.
- **Estimate.** For `u_j ∈ C^{l+t_j,α}` with compact support in the closed half-space,

      Σ_j [u_j]_{l+t_j,α} ≤ C(Σ_i [L°_i u]_{l−s_i,α} + Σ_h [B°_h u]_{l−r_h,α;{t=0}}),

  with `C` depending on `d, l, α`, the weights, a bound for the coefficients, a lower bound for
  `|det L°|` on the unit sphere and the uniform Lopatinskii–Shapiro constant of §1.2.

Route: extend each `L°_iu` across `{t = 0}` by a higher-order reflection, which bounds
`[·]_{l−s_i,α}` on `ℝ^d` by the seminorm on the half-space, and let `w` be §2.2's whole-space
solution of `L°w = f` for this extension `f`. The first bullet bounds `[w_j]_{l+t_j,α}`, and
`[B°_hw]_{l−r_h,α;{t=0}} ≤ C Σ_j [w_j]_{l+t_j,α}`. Then `u − w` solves `L°(u − w) = 0` with
boundary data `B°u − B°w`; up to polynomials, which the seminorms do not see, it is the sum of the
Poisson integrals of these data (by the partial Fourier transform in `x′`, as in §2.1's
uniqueness), and the second bullet bounds them.

*Needs:* §1.2 (the uniform Lopatinskii–Shapiro constant); Layer 2; Mathlib `HolderWith`.

**Checks.**

- Scaling: replacing `u_j` by `ρ^{−t_j}u_j(ρ·)` replaces `L°_iu` by `ρ^{s_i}(L°_iu)(ρ·)` and
  `B°_hu` by `ρ^{r_h}(B°_hu)(ρ·)`, and multiplies each of `[u_j]_{l+t_j,α}`, `[L°_iu]_{l−s_i,α}`
  and `[B°_hu]_{l−r_h,α}` by `ρ^{l+α}`: the estimate has no room for another exponent.
- For `−Δ` with Dirichlet data, `N = 1`, `t = 2`, `r = −2` and `l = 0`: the estimate bounds
  `[u]_{2,α}` by `[Δu]_{0,α}` and `[g]_{2,α}`, the half-space form of the global estimate behind
  PDE §5.6 (Gilbarg–Trudinger, Chapter 6).

### 3.2 Domains and variable coefficients

Let `Ω` be a bounded `C^{l+t,α}` domain, `t = max_j t_j`, `(L, B)` uniformly elliptic with the
Lopatinskii–Shapiro condition at every boundary point, the coefficients of `L_ij` in
`C^{l−s_i,α}(Ω̄)` and those of `B_hj` in `C^{l−r_h,α}(∂Ω)`. Prove (Agmon–Douglis–Nirenberg 1959,
Theorem 7.3; 1964, Section 9):

- **Domains of class `C^{k,α}`.** For `k ≥ 1` and `0 < α < 1`, define a bounded `C^{k,α}` domain
  as a bounded domain with PDE §1.6's Lipschitz charts whose graph functions lie in PDE §1.7's
  `C^{k,α}`, and `C^{k,α}(∂Ω)` with the quotient norm of the Conventions. Prove that `C^{k,α}(∂Ω)`
  is a Banach space and that composition with a `C^{k,α}` diffeomorphism is bounded on
  `C^{k,α}`.
- **Estimate.** For `u_j ∈ C^{l+t_j,α}(Ω̄)`,

      Σ_j ‖u_j‖_{C^{l+t_j,α}(Ω̄)} ≤ C(Σ_i ‖L_iu‖_{C^{l−s_i,α}(Ω̄)} + Σ_h ‖B_hu‖_{C^{l−r_h,α}(∂Ω)} +
      Σ_j sup_Ω |u_j|).

  The local form holds near a boundary point with norms on `Ω ∩ B_ρ` on the right and on
  `Ω ∩ B_{ρ/2}` on the left.
- **Regularity.** If `u_j ∈ C^{l₀+t_j,α}(Ω̄)` and the data, coefficients and domain have the
  regularity of order `l > l₀` above, then `u_j ∈ C^{l+t_j,α}(Ω̄)`.

Route: freeze the coefficients at boundary points, flatten by the chart diffeomorphisms (§1.2's
invariance), apply §3.1 on small half-balls and absorb the oscillation of the coefficients, then
sum over a partition of unity; regularity by difference quotients in tangential directions and
the equation for the normal ones.

The scalar second-order Dirichlet problem is PDE §5.6's global Schauder theory; this section is
the general case and does not restate it.

*Needs:* §1.2 (the uniform constant and the invariance), §3.1; PDE §1.6 (the charts) and §1.7
(the spaces `C^{k,α}`); Mathlib `HolderOnWith`; Tau Ceti `TauCeti.HolderSpace`.

**Checks.**

- The oblique derivative problem for `−a^{ij}∂_{ij} + b · ∇ + c` with `β · ∇ + γ`, `⟨β, ν⟩ > 0`, is
  the case `N = 1`, `t = 2`, `r = −1`, `l = 0`: the estimate
  `‖u‖_{C^{2,α}} ≤ C(‖Lu‖_{C^{0,α}} + ‖Bu‖_{C^{1,α}(∂Ω)} + sup|u|)` on `C^{2,α}` domains, the form
  of Gilbarg–Trudinger, §6.7.
- Without the condition the local estimate fails: §1.3's family `u_s` in `d = 3`.

### Dependencies

Layers 1 and 2; PDE §1.6 and §1.7; Mathlib `HolderWith` and `HolderOnWith`; Tau Ceti's normed
Hölder spaces.

## Layer 4: `Lᵖ` estimates

### 4.1 The half-space

For constant `(L°, B°)` satisfying the Lopatinskii–Shapiro condition, `1 < p < ∞` and `l ≥ l₀`,
prove (Agmon–Douglis–Nirenberg 1959, Part II; 1964, Section 10): for `u_j ∈ W^{l+t_j,p}` with
compact support in the closed half-space,

    Σ_j ‖∇^{l+t_j}u_j‖_{L^p(ℝ^d_+)} ≤ C(Σ_i ‖∇^{l−s_i}L°_iu‖_{L^p(ℝ^d_+)} + Σ_h
    |B°_hu|_{l−r_h,p}),

with the trace seminorms `|·|_{k,p}` of the Conventions (`l − r_h ≥ 1` since `l ≥ l₀`).

Route: as in §3.1, with `Lᵖ` bounds. The higher-order reflection bounds `‖∇^{l−s_i}·‖_{L^p(ℝ^d)}` by
the norm on the half-space, and the Mihlin–Hörmander theorem (PDE §2.3) bounds the derivatives of
order `l + t_j` of `w`. For the Poisson integrals, write each datum as the trace of a `G_h` with
`∇^{l−r_h}G_h ∈ Lᵖ(ℝ^d_+)`: for `B°_hu` any extension with bounded support, and for `B°_hw` the
function `B°_hw` itself on the half-space, whose derivatives of order `l − r_h` are derivatives
of order `l + t_j` of `w`. Integrate §2.2's derivatives of the Poisson integrals by parts once in
the normal variable, and move one tangential derivative onto the kernel, which `l − r_h ≥ 1`
allows. They become operators with kernels `k(x′ − y′, t + s)`, homogeneous of degree `−d`,
applied to `∇^{l−r_h}G_h`. Homogeneity gives
`∫_E |k(x′, t + s)| dx′ = c_k/(t + s)`, and Young's inequality in `x′` followed by Hilbert's
inequality for the kernel `1/(t + s)` (HardyHilbertAndCarlemanInequalities §3.1) bounds them. Then
take the infimum over `G_h`.

*Needs:* Layer 2, §3.1; PDE §2.3 (the Mihlin–Hörmander multiplier theorem);
HardyHilbertAndCarlemanInequalities §3.1
(Hilbert's inequality for integrals).

**Checks.**

- Scaling forces the order `l − r_h`: replacing `u_j` by `ρ^{−t_j}u_j(ρ·)` multiplies the left
  side and the terms in `L°_iu` by `ρ^{l−d/p}` and replaces `B°_hu` by `ρ^{r_h}(B°_hu)(ρ·)`; since
  `|g(ρ·)|_{k,p} = ρ^{k−d/p}|g|_{k,p}`, that term scales as `ρ^{r_h+k−d/p}`, which matches exactly
  when `k = l − r_h`.
- For `−Δ` and `l = 0` the Dirichlet data enter through `|g|_{2,p}` and the Neumann data through
  `|g|_{1,p}`. On a bounded domain the corresponding data spaces are `W^{2−1/p,p}(∂Ω)` and
  `W^{1−1/p,p}(∂Ω)`, the ranges of `γ_0` and `γ_1` on `W^{2,p}` in
  FunctionSpacesOnDomainsAndBoundaries §5.2.

### 4.2 Domains, variable coefficients and regularity

Let `1 < p < ∞`, `l ≥ l₀`, `t = max_j t_j`, `Ω` a bounded `C^{k,1}` domain with
`k = max(l + t − 1, 1)`, `(L, B)` uniformly elliptic with the Lopatinskii–Shapiro condition at every
boundary point. Let the coefficients of the terms of order `s_i + t_j` of `L_ij` lie in
`C^{l−s_i}(Ω̄)` (continuous for `l = s_i`), those of lower order in `W^{l−s_i,∞}(Ω)`, and those of
`B_hj` be restrictions to `∂Ω` of functions in `C^{l−r_h−1,1}(Ω̄)`. Prove (Agmon–Douglis–Nirenberg
1959, Theorem 15.2; 1964, Theorem 10.5):

- **Estimate.** For `u_j ∈ W^{l+t_j,p}(Ω)`, `B_hu ∈ W^{l−r_h−1/p,p}(∂Ω)` and

      Σ_j ‖u_j‖_{l+t_j,p} ≤ C(Σ_i ‖L_iu‖_{l−s_i,p} + Σ_h ‖B_hu‖_{W^{l−r_h−1/p,p}(∂Ω)} + Σ_j
      ‖u_j‖_{L^p(Ω)}).

- **Regularity.** If `u_j ∈ W^{l₀+t_j,q}(Ω)` for some `1 < q < ∞`, and `L_iu ∈ W^{l−s_i,p}(Ω)`,
  `B_hu ∈ W^{l−r_h−1/p,p}(∂Ω)` with the coefficients and domain of order `l` above, then
  `u_j ∈ W^{l+t_j,p}(Ω)`: raising `l` by tangential difference quotients, and `p` by the Sobolev
  embedding and the fixed-point argument of the Hölder regularity bullet, on the spaces with
  exponents `q` and `p` at once.
- **Local form.** The estimate and the regularity hold near a point `x₀ ∈ Ω̄` when the domain,
  the coefficients and the Lopatinskii–Shapiro condition are as above only in `B_ρ(x₀)`. The
  estimate then holds for the `u` supported in `B_{ρ/2}(x₀)`, and the regularity with the norms
  on `Ω ∩ B_{ρ/2}(x₀)` for data with the regularity on `Ω ∩ B_ρ(x₀)` and on `∂Ω ∩ B_ρ(x₀)`, after
  multiplication by cutoffs `ψ` supported in `B_ρ(x₀)`. The boundary norms of such data are taken
  in the chart, `‖(ψg)(·, φ(·))‖_{W^{s,p}(E)}` for the graph function `φ` of `∂Ω` there, so that
  `∂Ω` need not be regular outside `B_ρ(x₀)`.
- **Hölder regularity.** Let `0 < α < 1`. If `u_j ∈ W^{l₀+t_j,q}(Ω)` for some `1 < q < ∞`, and the
  domain, the coefficients and the data `L_iu`, `B_hu` have the regularity of order `l` of §3.2
  (with a `C^{1,1}` domain when `l + t = 1`),
  then `u_j ∈ C^{l+t_j,α}(Ω̄)`; the interior form holds on every open subset of `Ω` with Hölder
  coefficients and data there. Route: the regularity bullet gives `u_j ∈ W^{l+t_j,p}(Ω)` for every
  `p < ∞`, so the derivatives of `u_j` of order below `l + t_j` are Hölder continuous (PDE §1.4). In
  a boundary chart, `ζu` for a cutoff `ζ` supported in a small half-ball is the fixed point of the
  map built from §2.2's half-space solution operators and the oscillation of the coefficients, which
  is a contraction on `W^{l+t,p}` and on `C^{l+t,α}` at once, so the fixed point lies in both
  spaces. EllipticSystemsAndElasticity §8.2 proves its gain of integrability the same way, and
  Gilbarg–Trudinger, Chapter 9, treats the scalar interior case.

Route: as in §3.2, with §4.1 in place of §3.1 and FunctionSpacesOnDomainsAndBoundaries §5.3 for the
changes of variables; in a chart, the seminorm `|g|_{k,p}` of localized data is at most
`C‖g‖_{W^{k−1/p,p}(∂Ω)}` by FunctionSpacesOnDomainsAndBoundaries §5.2's right inverse. The scalar
second-order Dirichlet case is PDE §5.7 (which also covers coefficients in VMO), and the case
`p = 2` of Legendre–Hadamard systems with Dirichlet data is EllipticSystemsAndElasticity §7.1.

*Needs:* §1.2, §2.2, §3.1, §3.2, §4.1; FunctionSpacesOnDomainsAndBoundaries §5.1 (the domains and
the boundary spaces), §5.2 (the traces) and §5.3 (changes of variables); PDE §1.4 (embeddings) and
§1.6 (the charts).

**Checks.**

- The endpoints are excluded already in the interior: PDE §5.7's sector example for `p = ∞`.
- The term `Σ_j ‖u_j‖_{L^p}` cannot be dropped: for the Neumann problem of `−Δ` the constants
  have `Lu = 0` and `Bu = 0`.

### Dependencies

Layers 1–3; FunctionSpacesOnDomainsAndBoundaries §§5.1–5.3; PDE §1.4, §1.6 and §2.3;
HardyHilbertAndCarlemanInequalities §3.1.

## Layer 5: Fredholm theory

### 5.1 The Fredholm property

Let `(L, B)` satisfy the hypotheses of §4.2 for `(l, p)` and write

    𝒜_{l,p} : Π_j W^{l+t_j,p}(Ω) → Π_i W^{l−s_i,p}(Ω) × Π_h W^{l−r_h−1/p,p}(∂Ω),   u ↦ (Lu, Bu),

and, under the hypotheses of §3.2 for `(l, α)`, `𝒜_{l,α}` for the same map between the Hölder
spaces of §3.2. Prove (Agranovich–Vishik,
Section 2; Wloka–Rowley–Lawruk, Chapters 2 and 4):

- **Fredholm property.** `𝒜_{l,p}` and `𝒜_{l,α}` are Fredholm. Route: §4.2's estimate and the
  compactness of `W^{l+t_j,p}(Ω) → Lᵖ(Ω)` give a finite-dimensional kernel and a closed range (a
  bound `‖u‖ ≤ C(‖𝒜u‖ + ‖Ku‖)` with `K` compact). A right regularizer `R` with `𝒜R − I` compact,
  glued by a partition of unity from §§2.1–2.2's half-space solution operators in boundary charts
  and the whole-space inverses of the frozen operators inside, gives a range of finite
  codimension; Tau Ceti's `isFredholm_iff_finite_ker_coker` concludes.
- **Independence of the spaces.** If the domain and the coefficients are smooth, the kernel of
  `𝒜_{l,p}` lies in `C^∞(Ω̄)` and does not depend on `(l, p)`. The range is the set of data on which
  finitely many functionals vanish that are continuous on all of these spaces and do not depend on
  `(l, p)`, and the indices of all `𝒜_{l,p}` and `𝒜_{l,α}` are equal. Route: §3.2's and §4.2's
  regularity, and the density of smooth data.
- **Necessity.** If the domain and the coefficients are smooth and the estimate of §4.2 holds for
  one `(l, p)` with `l + t_j ≥ 1` for every `j`, or that of §3.2 for one `(l, α)`, then `L` is
  elliptic on `Ω̄` and `(L, B)` satisfies the Lopatinskii–Shapiro condition at every boundary point.
  Route: at a point `x` where a condition fails, freeze the coefficients and concentrate, with a
  cutoff `χ` and `ρ → ∞`. A real zero `ξ` of `det L°(x, ·)`, with `L°(x, ξ)w = 0` and `w ≠ 0`, gives
  `u_j = ρ^{−t_j}χ(ρ^{1/2}(y − x))e^{iρ⟨ξ, y⟩}w_j`, and a nonzero `v ∈ M⁺(ξ′)` with zero boundary
  values gives `u_j = ρ^{−t_j}χ(ρ^{1/2}(y − x))v_j(ρt)e^{iρ⟨ξ′, y′⟩}` in a boundary chart. The left
  side of the estimate is of exact order `ρ^l` (`ρ^{l+α}` for §3.2's estimate) times a factor from
  the support of the cutoff. On the right the frozen principal part vanishes, and the derivatives of
  the cutoff, the oscillation of the coefficients on a ball of radius `ρ^{−1/2}` and the lower-order
  terms give `o(ρ^l)` times the same factor (Agranovich 1997, Chapter 1). Such a `v` exists at `ξ′`
  or at `−ξ′` whenever `m⁺(ξ′, n) ≠ m`, since `m⁺(−ξ′, n) = m⁻(ξ′, n) = 2m − m⁺(ξ′, n)` by §1.1, and
  otherwise whenever the boundary map is not injective.

*Needs:* §1.1, §1.2, §2.1, §2.2, §3.2, §4.2; PDE §1.6 (the charts and Rellich's theorem); Tau Ceti
`TauCeti.isFredholm_iff_finite_ker_coker`; Mathlib `ContinuousLinearMap.IsFredholm`.

**Checks.**

- The Neumann problem `(−Δu, ∂_ν u)` on the unit disc `D`: the kernel is the constants and, by the
  divergence theorem, the range is `{(f, g) : ∫_D f + ∫_{∂D} g = 0}` on every pair of spaces, so the
  index is `0`; the condition is continuous on `Lᵖ(D) × W^{1−1/p,p}(∂D)` for every `p`, as the
  independence bullet requires.
- Bitsadze's Dirichlet problem (§1.3) has an infinite-dimensional kernel and so is Fredholm on
  none of these spaces, as the necessity bullet predicts from the failure of the condition.
- The necessity bullet needs `l + t_j ≥ 1` in `Lᵖ`. For `N = 2`, `s = (0, 0)`, `t = (2, 0)`,
  `L = diag(−Δ, 0)` and `Bu = u_1` (`r = −2`, so `l = 0` is allowed), the estimate of §4.2 holds,
  since its right side contains `‖u_2‖_{Lᵖ}`, yet `det L° ≡ 0`.

### 5.2 The index

Prove:

- **Lower-order terms.** Terms of `L_ij` of order below `s_i + t_j`, and of `B_hj` of order below
  `r_h + t_j`, with coefficients as in §4.2 or §3.2, are compact perturbations of `𝒜_{l,p}` or
  `𝒜_{l,α}`; so the index depends only on `(L°, B°)` (Tau Ceti
  `ContinuousLinearMap.index_add_of_isCompactOperator`).
- **Homotopy invariance.** If `(L_σ, B_σ)`, `σ ∈ [0, 1]`, satisfy §4.2's hypotheses with constants
  independent of `σ`, depend continuously on `σ` in the coefficient norms of §4.2, and satisfy the
  Lopatinskii–Shapiro condition for every `σ`, the index of `𝒜_{l,p}(σ)` does not depend on `σ`;
  the same holds for `𝒜_{l,α}(σ)` with §3.2's hypotheses and coefficient norms
  (Tau Ceti `Continuous.index_eq_of_preconnectedSpace`).
- **Dirichlet problems for Legendre–Hadamard systems** in non-divergence form
  `−A^{αβ}_{ij}∂_α∂_βu^j` with continuous `A`, plus lower-order terms with `L^∞` coefficients, on
  bounded `C^{1,1}` domains have index `0`: the segment from `A` to `δ_{ij}δ^{αβ}` stays
  Legendre–Hadamard with constant `min(λ, 1)`, and at its end the problem is `N` copies of the
  Dirichlet problem for `−Δ`, which is invertible (PDE §5.7).

*Needs:* §3.2 and §4.2 (the hypotheses on the coefficients), §5.1; PDE §5.7 (the Dirichlet problem
for `−Δ` in `W^{2,p}`); Tau Ceti `ContinuousLinearMap.index`,
`ContinuousLinearMap.index_add_of_isCompactOperator` and `Continuous.index_eq_of_preconnectedSpace`.

**Checks.**

- The Robin problem `(−Δu, ∂_ν u + γu)` differs from the Neumann problem by a compact term, so its
  index is `0`; on a connected domain, for `γ ≥ 0` with `γ ≢ 0` it is injective, since
  `∫|∇u|² + ∫γu² = 0` forces `u = 0`, hence bijective.
- The index jumps where the condition fails: on the unit disc let `b_σ(z) = (1 − σ)z + σ` and
  `β_σ = (Re b_σ, Im b_σ)` on `∂D`. For `σ < 1/2` the zero `−σ/(1 − σ)` of `b_σ` lies inside the
  disc and the winding number is `1`; for `σ > 1/2` it lies outside and the winding number is `0`;
  at `σ = 1/2`, `β_σ` vanishes at `z = −1`, and the condition fails there.

### 5.3 The oblique derivative problem in the plane

Let `D ⊂ ℝ² = ℂ` be the unit disc, `0 < α < 1`, and `β : ∂D → ℝ²` of class `C^{1,α}` and nowhere
zero; let `b = β₁ + iβ₂` and let `w` be the winding number of `b` about `0` along `∂D`, oriented
counterclockwise. Prove (Wendland, Chapter 4; Gilbarg–Trudinger, §6.7, for `⟨β, ν⟩ > 0`):

- `u ↦ (Δu, β · ∇u)` is Fredholm of index `2 − 2w` from `C^{2,α}(D̄)` to
  `C^{0,α}(D̄) × C^{1,α}(∂D)`, and from `W^{2,p}(D)` to `Lᵖ(D) × W^{1−1/p,p}(∂D)` for `1 < p < ∞`.
- For `b(z) = z^w` on `∂D`: if `w ≥ 1` the kernel is the constants and the range has codimension
  `2w − 1`; if `w ≤ 0` the map is onto and the kernel has dimension `2 − 2w`; for `w = 0` and
  `β = e₁` the kernel is spanned by `1` and `y`.

Route: §1.3 gives the Lopatinskii–Shapiro condition, since `d = 2` and `β ≠ 0`, so §5.1 applies.
Lifting `b z^{−w}/|b|`, which has winding number `0`, through the covering `exp : ℂ → ℂ ∖ {0}`
writes `b = |b|e^{iφ}z^w` with `φ ∈ C^{1,α}(∂D)`, and `b_σ = |b|^{1−σ}e^{i(1−σ)φ}z^w`, `σ ∈ [0, 1]`,
is a homotopy to `z^w` through nowhere-zero fields, continuous in `C^{1,α}`; so by §5.2 the index is
that for `b = z^w`, on both pairs of spaces. Since `z^w` is smooth, §5.1's independence of the
spaces reduces `W^{2,p}` to `C^{2,α}` for it. For `b = z^w`: `Δ` maps `C^{2,α}(D̄)` onto
`C^{0,α}(D̄)` (PDE §5.6), so the index is that of `β · ∇` on harmonic functions;
`u ↦ f = u_x − iu_y` maps the harmonic functions onto the holomorphic functions in `C^{1,α}`, with
the constants as kernel, and `β · ∇u = Re(bf)` on `∂D`. With `f = iF`, `Re(z^w f) = −Im(e^{iwθ}F)`,
which vanishes exactly when `F` takes values in the lines `e^{ikθ/2}ℝ`, `k = −2w`. Let
`Φ = (∂_z̄, Im(e^{iwθ}·)|_{∂D})` act from `C^{1,α}(D̄; ℂ)` to `C^{0,α}(D̄; ℂ) × C^{1,α}(∂D)`, and
from `W^{1,p}(D; ℂ)` to `Lᵖ(D; ℂ) × W^{1−1/p,p}(∂D)`. Both components are onto: `∂_z̄` because
`∂_z̄∂_z = Δ/4` and `Δ` is onto by PDE §5.6 and §5.7, the boundary map by extension. So on either
pair the index of `Φ` is both the index of `F ↦ Im(e^{iwθ}F)` on holomorphic `F` and the index of
`∂_z̄` on the functions with boundary values in those lines. For `p > 2` the latter is the disc case
of the Riemann–Roch theorem of PseudoholomorphicCurveAnalysis §7.2 (its step 8), on
PseudoholomorphicCurveAnalysis §6.1's spaces of sections of `ℂ` with boundary values in the lines
and of `(0, 1)`-forms. With `∂̄F = (∂_z̄F) dz̄` these are the spaces above, with equivalent norms by
FunctionSpacesOnDomainsAndBoundaries §5.3's changes of variables, so the index is
`k + 1 = 1 − 2w`. `Φ` is the Cauchy–Riemann system of §1.3 with a real boundary condition with
smooth coefficients, so §5.1's independence of the spaces gives the same index on `C^{1,α}`. The
total index is `1 + (1 − 2w) = 2 − 2w`. For `b = z^w` and `f = Σ_{n≥0} a_n zⁿ`, the condition
`Re(z^w f) = 0` on `∂D` says `a_n + ā_{−2w−n} = 0` for every integer `n`, with `a_j = 0` for
`j < 0`. For `w ≥ 1` this forces `f = 0`, so the kernel is the constants and the range has
codimension `1 − (2 − 2w) = 2w − 1`. For `w ≤ 0` it leaves `a_0, …, a_{−w−1}` free and `a_{−w}`
imaginary, so the kernel, with the constants, has dimension `2 − 2w`, the index, and the map is
onto. Tau Ceti realises the index of `∂_z̄` on `C^{1,α}` for `k ≥ −1`, that is
`w ≤ 0`, from revision `080be2c79d1` on (`TauCeti.index_rotatingLineConjWirtingerDerivL`).

*Needs:* §1.3, §5.1, §5.2; PDE §5.6 and §5.7 (the Dirichlet problem in `C^{2,α}` and in
`W^{2,p}`); PseudoholomorphicCurveAnalysis §6.1 and §7.2 (the Sobolev spaces with boundary values in
a totally real subbundle, and the Riemann–Roch theorem on the disc);
FunctionSpacesOnDomainsAndBoundaries §5.3 (changes of variables); Tau Ceti
`TauCeti.conjWirtingerDeriv`; Mathlib `Complex.isCoveringMap_exp`.

**Checks.**

- `β · ∇u = β₁u_x + β₂u_y = Re((β₁ + iβ₂)(u_x − iu_y))`.
- Fourier series: for `b = z^w` and harmonic `u = Re Σ_{n≥0} c_n zⁿ` (`c_0` real),
  `β · ∇u = Re Σ_{n≥1} n c_n e^{i(n−1+w)θ}` on `∂D`. For `w ≥ 1` no frequency below `w` occurs, so
  the range misses the constants and `cos jθ`, `sin jθ` for `1 ≤ j ≤ w − 1`, `2w − 1` dimensions,
  and the kernel is the constants: index `1 − (2w − 1) = 2 − 2w`
  (`apply_eq_apply_zero_of_laplacian_eq_zero` states that the kernel lies in the constants, for
  `C²` functions). On truncated series for `w = −2, …, 3` the kernel and cokernel dimensions give
  the indices `6, 4, 2, 0, −2, −4`.
- `w = 0`, `β = e₁`: `u_x` is harmonic and vanishes on `∂D`, so `u_x = 0` and `u` is a harmonic
  function of `y` alone, `a + cy` (`exists_eq_add_mul_im_of_laplacian_eq_zero` states this
  inclusion, for `C²` functions; the other inclusion is immediate).
- The family `b_σ = (1 − σ)z + σ` of §5.2's Checks has winding number `1` for `σ < 1/2` and `0` for
  `σ > 1/2`, so the index jumps from `0` to `2` at `σ = 1/2`, where the condition fails.
- `w = 1`: the Neumann field `b = z` and the tangential field `b = iz` both give index `0`. For the
  tangential one, `∂_θ u = 0` on `∂D` makes `u` constant on `∂D` and so constant, and the range is
  `{(f, g) : ∫_{∂D} g dθ = 0}`.

### Dependencies

Layers 1–4; PDE §1.6, §5.6 and §5.7; PseudoholomorphicCurveAnalysis §6.1 and §7.2;
FunctionSpacesOnDomainsAndBoundaries §5.3; Tau Ceti's Fredholm operators, their index and its
homotopy invariance, and `∂_z̄`; Mathlib's covering map `exp : ℂ → ℂ ∖ {0}`.

## Layer 6: parameter ellipticity

Throughout this layer `L` is an `N × N` system with `s_i = 0` and `t_j = 2q` for every `i, j`, so
that every entry has order `2q`, and `B_1, …, B_m`, `m = Nq`, have orders `m_h < 2q`; scalar
operators of order `2q` and the second-order systems of EllipticSystemsAndElasticity are cases.
`S` is a closed sector `{λ : θ₁ ≤ arg λ ≤ θ₂} ∪ {0}` in `ℂ`.

### 6.1 Agmon's condition and the extra variable

`(L, B)` is **parameter-elliptic** in `S` at `x` when `det(L°(x, ξ) − λI) ≠ 0` for real `ξ` and
`λ ∈ S` with `(ξ, λ) ≠ (0, 0)`. At boundary points it is also required that, for tangential `ξ′` and
`λ ∈ S` with `(ξ′, λ) ≠ (0, 0)`, the map `v ↦ B°(x, ξ′ + nD_t)v(0)` is a bijection from the bounded
solutions of `(L°(x, ξ′ + nD_t) − λ)v = 0` on `[0, ∞)` onto `ℂ^m` (Agmon 1962, Section 2;
Agranovich–Vishik, Section 1; `IsParameterEllipticOn` in `Suggested.lean` for scalar problems with
constant coefficients). Prove:

- **Extra variable.** Parameter-ellipticity on the ray `arg λ = θ` is equivalent to ellipticity
  and the Lopatinskii–Shapiro condition for `L(x, D_x) − e^{iθ}D_s^{2q}` on `Ω × ℝ`, in `d + 1`
  variables, with the boundary operators `B`: substitute `λ = e^{iθ}η^{2q}` for the dual variable
  `η` of `s` (Agmon 1962, Section 2).
- Parameter-ellipticity in `S` at every point of `Ω̄` implies the Lopatinskii–Shapiro condition
  (take `λ = 0`; `IsParameterEllipticOn.isLopatinskiiShapiroAt`), and is preserved by the changes of
  variables and of `B` of §1.2.

*Needs:* §1.2.

**Checks.**

- For `−Δ` with `β · ∇ + γ`, `β = (β_0, β′)`, `β_0 = ⟨β, n⟩ ≠ 0`, and a closed sector `S` with
  `S ∩ (0, ∞) = ∅`: the decaying root of `τ² + |ξ′|² − λ` is `i(|ξ′|² − λ)^{1/2}` (principal
  branch). The boundary symbol `i⟨β′, ξ′⟩ − β_0(|ξ′|² − λ)^{1/2}` vanishes only for
  `λ = |ξ′|² + ⟨β′, ξ′⟩²/β_0²`, a nonnegative real, and at `ξ′ = 0` it is `−β_0(−λ)^{1/2} ≠ 0`. So
  the Neumann, Robin and oblique problems with `⟨β, n⟩ ≠ 0` are parameter-elliptic in `S`
  (`isParameterEllipticOn_oblique`, for every set that misses `(0, ∞)`). So is the Dirichlet
  problem, whose boundary symbol is `1` (`isParameterEllipticOn_dirichlet`).
- The tangential problem in the plane (`β_0 = 0`, `β′ ≠ 0`) satisfies the Lopatinskii–Shapiro
  condition (§1.3) but is parameter-elliptic in no sector: at `ξ′ = 0` its symbol is `0`
  (`not_isParameterEllipticOn_tangential`).
- The extra variable for `−Δ` and `θ = π`: `−Δ_x + D_s² = −Δ_x − ∂_s²` is the Laplacian in
  `d + 1` variables; for `θ = 0`, `−Δ_x − D_s² = −Δ_x + ∂_s²` is not elliptic, matching the
  exclusion of `λ > 0`.

### 6.2 Resolvent estimates and sectoriality

Let `Ω` be a bounded `C^{2q−1,1}` domain, `1 < p < ∞`, the coefficients as in §4.2 with `l = 0`, and
`(L, B)` parameter-elliptic in `S` at every point of `Ω̄`. Prove (Agmon 1962, Section 2;
Agranovich–Vishik, Section 4):

- **Estimate and solvability.** There are `λ₀` and `C` such that for `λ ∈ S`, `|λ| ≥ λ₀` and
  `u ∈ W^{2q,p}(Ω)^N`,

      Σ_{k=0}^{2q} |λ|^{(2q−k)/(2q)}‖∇^k u‖_{L^p} ≤ C(‖(L − λ)u‖_{L^p} + Σ_h
      (‖B_hu‖_{W^{2q−m_h−1/p,p}(∂Ω)} + |λ|^{(2q−m_h−1/p)/(2q)}‖B_hu‖_{L^p(∂Ω)})),

  and `u ↦ ((L − λ)u, Bu)` is a bijection
  `W^{2q,p}(Ω)^N → Lᵖ(Ω)^N × Π_h W^{2q−m_h−1/p,p}(∂Ω)`. Route: §6.1's extra variable and §4.2's
  local form for `L − e^{iθ}D_s^{2q}` on the cylinder `Ω × ℝ`, near the points of `Ω̄ × ℝ`, applied
  to `ζ(s)e^{i|λ|^{1/(2q)}s}u(x)` with `ζ ∈ C_c^∞(ℝ)` give the estimate. The boundary terms come
  from the next bullet with `η = |λ|^{1/(2q)}`. A regularizer built from the frozen problems with
  parameter, as in §5.1, has error of norm below `1` for `|λ|` large, which gives surjectivity.
- **Boundary data with a parameter.** For `σ > 0`, `ζ ∈ C_c^∞(ℝ)` and `η ≥ 1`,
  `‖ζ(s)e^{iηs}g‖_{W^{σ,p}(∂Ω × ℝ)} ≤ C(‖g‖_{W^{σ,p}(∂Ω)} + η^σ‖g‖_{Lᵖ(∂Ω)})` with `C`
  independent of `η` and `g`, the norm on `∂Ω × ℝ` taken in the product charts. Route: in a chart,
  Leibniz's rule writes the derivatives of order at most `⌊σ⌋` of `ζ(s)e^{iηs}g(x′)` as sums of
  products `φ_b(s)∇^a g(x′)` with `‖φ_b‖_{W^{θ,p}(ℝ)} ≤ Cη^{b+θ}` for `0 ≤ θ < 1`. The energy of a
  product `φ(s)h(x′)` is at most `C([φ]‖h‖_{Lᵖ} + ‖φ‖_{Lᵖ}[h])`, by splitting the difference. The
  intermediate norms obey `η^{σ−τ}‖g‖_{W^{τ,p}} ≤ C(‖g‖_{W^{σ,p}} + η^σ‖g‖_{Lᵖ})` for
  `0 ≤ τ ≤ σ`: split `g` with a mollifier at scale `1/η`.
- **Index.** The index of `𝒜_{0,p}` is `0`: for fixed `λ`, `u ↦ ((L − λ)u, Bu)` differs from
  `𝒜_{0,p}` by a compact operator, and it is bijective for large `λ ∈ S`.
- **Sectoriality.** The realization `A_B u = Lu` in `Lᵖ(Ω)^N`, complex-valued, with domain
  `{u ∈ W^{2q,p}(Ω)^N : B_hu = 0 for every h}`, is a closed densely defined operator whose
  resolvent set contains `{λ ∈ S : |λ| ≥ λ₀}`, with `‖(λ − A_B)^{−1}‖ ≤ C/|λ|` there; its resolvent
  is compact, and its spectrum consists of isolated eigenvalues of finite algebraic multiplicity
  (Tau Ceti's `resolventSet` and `HasCompactResolvent` of a `LinearPMap`).

*Needs:* §1.2, §4.2, §5.1, §6.1; FunctionSpacesOnDomainsAndBoundaries §5.1 (the boundary spaces in
charts); Tau Ceti `ContinuousLinearMap.index`,
`ContinuousLinearMap.index_add_of_isCompactOperator`, `LinearPMap.resolventSet`,
`LinearPMap.resolvent` and `LinearPMap.HasCompactResolvent`.

**Checks.**

- The tangential problem on the unit disc has a Fredholm `W^{2,p}` realization of index `0`
  (§5.3), but its realization `−Δ` with domain `{u ∈ W^{2,p}(D) : u|_{∂D} constant}` has every
  `λ ∈ ℂ` as an eigenvalue: if `λ` is not a Dirichlet eigenvalue, the solution of
  `(−Δ − λ)φ = 0` with `φ = 1` on `∂D` is an eigenfunction, and otherwise a Dirichlet
  eigenfunction is one. Without parameter-ellipticity the resolvent set can be empty.
- For the Neumann Laplacian the resolvent bound `C/|λ|` is sharp in order: for `λ = −μ`, `μ > 0`,
  the constant `u = 1` gives `(λ − A_B)^{−1}1 = −1/μ`.

### Dependencies

Layers 1, 4 and 5; FunctionSpacesOnDomainsAndBoundaries §5.1; Tau Ceti's index and the resolvent
of a `LinearPMap`.

## Layer 7: analytic regularity

### 7.1 Morrey and Nirenberg's theorem

Let `Γ` be a relatively open part of `∂Ω` that is real-analytic, `(L, B)` uniformly elliptic with
the Lopatinskii–Shapiro condition on `Γ`, the coefficients of `L` real-analytic on `Ω ∪ Γ` and those
of `B` real-analytic on `Γ`. Prove (Morrey–Nirenberg; Morrey, Chapter 6): if
`u_j ∈ W^{l₀+t_j,p}(Ω)`, `Lu = f` and `Bu = g` with `f` real-analytic on `Ω ∪ Γ` and `g`
real-analytic on `Γ`, then `u` is real-analytic on `Ω ∪ Γ`: every point of `Ω ∪ Γ` has a
neighbourhood to which `u` extends real-analytically. Route: §4.2's local form of the regularity
makes `u` smooth on `Ω ∪ Γ`; flatten by a real-analytic chart. On nested half-balls bound the
tangential derivatives of order `k` by `C^{k+1}k!` by induction, through §4.2's local estimate with
`p = 2` and constants that do not depend on `k`. Obtain the normal derivatives from the equation,
using `det L°(n) ≠ 0`, and conclude by the Cauchy estimates for the Taylor series. The interior case
is the case `Γ = ∅`.

*Needs:* §1.2, §4.2; PDE §3.2 (the Hopf lemma); Mathlib `AnalyticAt` and `AnalyticOnNhd`.

**Checks.**

- Analytic data: on the unit disc the Dirichlet datum `g(θ) = Σ_n ρ^{|n|}e^{inθ}`, `0 < ρ < 1`, has
  the harmonic extension `(1 − ρ²r²)/(1 − 2ρr cos θ + ρ²r²)`, real-analytic for `r < 1/ρ`.
- Smooth data do not suffice: `g(θ) = Σ_n e^{−|n|^{1/2}}e^{inθ}` is smooth, and its Dirichlet
  solution `Σ_n e^{−|n|^{1/2}}r^{|n|}e^{inθ}` is smooth on `D̄` but extends harmonically to no
  neighbourhood of `∂D`: on an annulus the Fourier coefficients of a harmonic function decay
  exponentially.
- An analytic boundary is needed: if `∂Ω` is smooth and real-analytic in no neighbourhood of
  `x₀ ∈ ∂Ω`, the solution of `−Δu = 1`, `u = 0` on `∂Ω` extends real-analytically to no
  neighbourhood of `x₀`. Otherwise its extension `U` has
  `∇U(x₀) ≠ 0` by the Hopf lemma (PDE §3.2), so `{U = 0}` is a real-analytic hypersurface near
  `x₀`, which contains `∂Ω` there and so coincides with it.

### Dependencies

Layers 1 and 4; PDE §3.2; Mathlib's analytic functions.

## Layer 8: Neumann, Robin and oblique derivative problems

Throughout this layer the coefficients are real, `Lu = −a^{αβ}∂_α∂_βu + b^α∂_αu + cu` in
non-divergence form and `L_div u = −∂_α(a^{αβ}∂_βu) + b^α∂_αu + cu` in divergence form, with `a`
symmetric, bounded and uniformly positive definite, and `Bu = β · ∇u + γu` on `∂Ω` with
`⟨β, ν⟩ > 0` on `∂Ω`. The conormal derivative is `∂_{ν_a}u = ⟨aν, ∇u⟩`, the case `β = aν`.

### 8.1 Regularity

Prove:

- **Weak solutions.** Let `k ≥ 0`, `Ω` a bounded `C^{k+1,1}` domain, `a ∈ C^{k,1}(Ω̄)`,
  `b, c ∈ W^{k,∞}(Ω)` and `γ` the restriction to `∂Ω` of a function in `C^{k,1}(Ω̄)`. Let
  `u ∈ H¹(Ω)` satisfy
  `∫_Ω (a∇u · ∇v + (b · ∇u + cu)v) + ∫_{∂Ω} γ Tu Tv dσ = ∫_Ω fv + ∫_{∂Ω} h Tv dσ` for every
  `v ∈ H¹(Ω)`, with `f ∈ H^k(Ω)` and `h ∈ H^{k+1/2}(∂Ω)`. Then `u ∈ H^{k+2}(Ω)`, `L_div u = f` in
  `Ω`, `∂_{ν_a}u + γu = h` on `∂Ω` in the sense of the traces of
  FunctionSpacesOnDomainsAndBoundaries §5.2, and
  `‖u‖_{H^{k+2}} ≤ C(‖f‖_{H^k} + ‖h‖_{H^{k+1/2}(∂Ω)} + ‖u‖_{L²})` (McLean, Chapter 4; Grisvard,
  Chapter 2). Route: tangential difference quotients of the weak form in boundary charts, with test
  functions free on the boundary, as EllipticSystemsAndElasticity §7.2 does for the traction
  problem; the Gårding inequality on `H¹(Ω)` of PDE §4.5, with the boundary term absorbed by
  FunctionSpacesOnDomainsAndBoundaries §4.1's trace inequality `‖Tu‖² ≤ ε‖∇u‖² + C_ε‖u‖²`, as
  FunctionSpacesOnDomainsAndBoundaries §4.3 does; the second normal derivative from the equation;
  induction on `k`.
- **`Lᵖ`.** Let `Ω` be a bounded `C^{1,1}` domain, `a ∈ C⁰(Ω̄)`, `b, c ∈ L^∞(Ω)`, and `β, γ`
  restrictions to `∂Ω` of functions in `C^{0,1}(Ω̄)`. For `1 < p < ∞` and `u ∈ W^{2,p}(Ω)`,
  `‖u‖_{2,p} ≤ C(‖Lu‖_{L^p} + ‖Bu‖_{W^{1−1/p,p}(∂Ω)} + ‖u‖_{L^p})`, and a `u ∈ W^{2,r}(Ω)`,
  `1 < r < ∞`, with `Lu ∈ Lᵖ(Ω)` and `Bu ∈ W^{1−1/p,p}(∂Ω)` lies in `W^{2,p}(Ω)`: the case `l = 0`
  of §4.2 with §1.3's oblique example. For `2 ≤ p < ∞` the weak solutions of the first bullet
  with `k = 0`, `f ∈ Lᵖ(Ω)` and `h ∈ W^{1−1/p,p}(∂Ω)` lie in `W^{2,p}(Ω)`: they lie in `H²(Ω)`, and
  `L_div` is `L` with `b^β − ∂_αa^{αβ}` in place of `b^β`.
- **Schauder.** Let `Ω` be a bounded `C^{2,α}` domain, `a, b, c ∈ C^{0,α}(Ω̄)` and
  `β, γ ∈ C^{1,α}(∂Ω)`. For `u ∈ C^{2,α}(Ω̄)`,
  `‖u‖_{C^{2,α}} ≤ C(‖Lu‖_{C^{0,α}} + ‖Bu‖_{C^{1,α}(∂Ω)} + sup_Ω|u|)` (Gilbarg–Trudinger, §6.7),
  and the higher-order estimates of §3.2.

In particular the solutions of the Neumann problems of PDE §4.5 with `f ∈ H^k(Ω)` and
`h ∈ H^{k+1/2}(∂Ω)`, and the eigenfunctions of PDE §4.6's Neumann problems, lie in `H^{k+2}(Ω)`
on `C^{k+1,1}` domains with `C^{k,1}` coefficients,
and in `C^∞(Ω̄)` on smooth domains with smooth coefficients.

*Needs:* §1.3, §3.2, §4.2; PDE §1.6, §4.5 and §4.6 (the trace `T` and the surface measure, the
weak Neumann problem with the Gårding inequality on `H¹(Ω)`, and the Neumann eigenfunctions);
FunctionSpacesOnDomainsAndBoundaries §4.1 (the trace inequality with `ε`), §5.1 (the domains and
boundary spaces) and §5.2 (the traces).

**Checks.**

- `−Δu = 1` on the unit disc with `∂_ν u = h` constant: the condition of PDE §4.5,
  `∫f + ∫h = π + 2πh = 0`, gives `h = −1/2`, and `u = −|x|²/4 + C` has `∂_ru = −1/2` on `r = 1`.
- The data spaces match the traces: `(γ_0u, γ_1u)` of `u ∈ H²(Ω)` lie in
  `H^{3/2}(∂Ω) × H^{1/2}(∂Ω)` (FunctionSpacesOnDomainsAndBoundaries §5.2), and `∂_{ν_a}u + γu`
  in `H^{1/2}(∂Ω)`, the space of `h` for `k = 0`.

### 8.2 Uniqueness and solvability

Let `Ω` be connected. Prove:

- **Maximum principle.** Let `Ω` be a bounded `C^{1,1}` domain, `a, b, c` bounded with `c ≥ 0`,
  `β, γ` continuous with `γ ≥ 0`, and `u ∈ C²(Ω) ∩ C¹(Ω̄)` with `Lu = 0` in `Ω` and `Bu = 0` on
  `∂Ω`. If `c ≢ 0` or `γ ≢ 0` then `u = 0`; if `c ≡ 0` and `γ ≡ 0` then `u` is constant. Route: a
  nonconstant `u` with a positive maximum takes it only at a boundary point `x₀`, by the strong
  maximum principle; there the Hopf lemma (PDE §3.2) gives `∂_ν u(x₀) > 0`, the tangential
  derivatives vanish, so `∇u(x₀) = ∂_ν u(x₀)ν` and `Bu(x₀) ≥ ⟨β, ν⟩∂_ν u(x₀) > 0`; likewise for a
  negative minimum, and a constant `u ≠ 0` forces `c ≡ 0` and `γ ≡ 0` (Gilbarg–Trudinger, §3.2 and
  §6.7).
- **Solvability.** Let `Ω` be a bounded `C^{1,1}` domain, `0 < α < 1`, `a, b, c ∈ C^{0,α}(Ω̄)` with
  `c ≥ 0`, `β, γ` restrictions to `∂Ω` of functions in `C^{0,1}(Ω̄)` with `γ ≥ 0`, and `c ≢ 0` or
  `γ ≢ 0`. For `1 < p < ∞`, `f ∈ Lᵖ(Ω)` and `h ∈ W^{1−1/p,p}(∂Ω)` there is exactly one
  `u ∈ W^{2,p}(Ω)` with `Lu = f` and `Bu = h`. If moreover `Ω` is a `C^{2,α}` domain,
  `β, γ ∈ C^{1,α}(∂Ω)`, `f ∈ C^{0,α}(Ω̄)` and `h ∈ C^{1,α}(∂Ω)`, then `u ∈ C^{2,α}(Ω̄)`
  (Gilbarg–Trudinger, §6.7, for `γ > 0`). Route: by §6.1's check and the invariance there, the
  problem is parameter-elliptic in the half-plane `{Re λ ≤ 0}`, so its index is `0` by §6.2. An
  element of the kernel lies in `W^{2,q}(Ω)` for every `q < ∞` by §4.2's regularity, hence in
  `C¹(Ω̄)` (PDE §1.4), and in `C^{2,α}` on compact subsets of `Ω` by §4.2's Hölder regularity, so it
  is zero by the maximum principle. The Hölder regularity of §4.2 also gives the last claim.
- **Neumann and conormal problems.** With `c ≡ 0` and `γ ≡ 0`, and otherwise as in the
  solvability bullet, the kernel is the constants and the index is `0`, so the range has
  codimension `1`, in `W^{2,p}` and, with the Hölder hypotheses, in `C^{2,α}`. For
  `L_div u = −∂_α(a^{αβ}∂_βu)` with `a ∈ C^{1,α}(Ω̄)` and `B = ∂_{ν_a}` the range is
  `{(f, h) : ∫_Ω f + ∫_{∂Ω} h dσ = 0}`, by the divergence theorem.

*Needs:* §4.2, §6.1, §6.2; PDE §1.4 (embeddings) and §3.2 (the strong maximum principle and the Hopf
lemma); GeometricMeasureTheory §6.2 (the divergence theorem).

**Checks.**

- The sign of `γ` matters: on the unit disc `u = rⁿcos nθ`, `n ≥ 1`, is harmonic with
  `∂_ν u − nu = 0`, so `γ = −n` gives a nonzero kernel.
- The direction of `β` matters: `β = −ν` and `γ = n` give `−∂_ν u + nu = 0` for the same `u`; the
  Lopatinskii–Shapiro condition holds, but the maximum principle does not apply.
- In the plane a field with `⟨β, ν⟩ > 0` on the unit circle has `Re(b/z) > 0`, so it is homotopic
  to `b = z` among nowhere-zero fields and `w = 1`: §5.3 gives index `0`, as here.

### Dependencies

Layers 1, 3, 4 and 6; PDE §1.4, §1.6, §3.2, §4.5 and §4.6; FunctionSpacesOnDomainsAndBoundaries
§4.1, §5.1 and §5.2; GeometricMeasureTheory §6.2.

## Layer 9: linear elasticity and the Stokes system

### 9.1 The displacement and traction problems

Let `C` be an elasticity tensor with the minor and major symmetries (EllipticSystemsAndElasticity
§4.1), `Lu = −div(C e(u))` for maps `u : Ω → ℝ^d`, `e(u) = (∇u + ∇uᵀ)/2`, the displacement
condition `u = g` and the traction condition `T_C u = (C e(u))ν = g` on `∂Ω`. In Douglis–Nirenberg
terms `N = d`, `s_i = 0`, `t_j = 2`, and `r_h = −2` for the displacement and `r_h = −1` for the
traction condition. A rigid motion is a map `r(x) = a + Wx` with `W` antisymmetric. Prove:

- **The isotropic tensor.** For `C S = λ(tr S)I + 2μS`, `L = −μΔ − (λ + μ)∇ div` has
  `det L°(ξ) = μ^{d−1}(λ + 2μ)|ξ|^{2d}`, so it is elliptic exactly when `μ(λ + 2μ) ≠ 0`, and then
  properly elliptic (§1.1, real coefficients). Then the displacement problem satisfies the
  Lopatinskii–Shapiro condition exactly when `λ + 3μ ≠ 0`, and the traction problem exactly when
  `λ + μ ≠ 0`. Route: §1.2's ordinary differential equation for `ξ′ ≠ 0`; after a rotation
  `ξ′ = |ξ′|e_1`, the components along `n` and `ξ′` form the planar problem of the first check,
  and each component orthogonal to both solves `μ(|ξ′|² + D_t²)v = 0` with the condition `v(0)`
  or `μD_tv(0)`, which needs only `μ ≠ 0`.
- **General tensors.** If `C` satisfies the Legendre–Hadamard condition, the displacement problem
  is parameter-elliptic (§6.1) in the closed left half-plane; if `C` is positive definite on
  symmetric matrices, so is the traction problem. Route: the interior condition holds because
  `C(ξ)` is symmetric and positive definite for `ξ ≠ 0`; for the boundary condition, pair the
  frozen equation `L°(ξ′ + nD_t)v = ζv` with the conjugate of its bounded solution `v` and
  integrate over `t > 0`. For the
  traction problem the boundary term vanishes and `∫_0^∞ C e(v) : e(v)‾ dt = ζ∫_0^∞|v|² dt`, where
  `e(v)` is the symmetric part of `iξ′ ⊗ v + n ⊗ ∂_t v`; by the major symmetry the left side is
  real and at least `c∫|e(v)|²`, which forces `v = 0` unless `ζ ∈ [0, ∞)`, and for `ζ = 0` the
  condition `e(v) = 0` forces `v = 0` when `ξ′ ≠ 0`. For the displacement problem `v(0) = 0`, so
  `v` extended by zero lies in `H¹(ℝ)`, and Plancherel's theorem with the Legendre–Hadamard
  condition give `Re ζ ∫|v|² ≥ c∫(|ξ′|²|v|² + |∂_t v|²)`, so `v = 0` when `Re ζ ≤ 0`. Injectivity
  gives bijectivity: `det(C(ξ′ + τn) − ζ)` has no real root for `(ξ′, ζ) ≠ 0` with `Re ζ ≤ 0`,
  so the number of its roots with `Im τ > 0` is constant on this connected set and equals `d` at
  `ζ = 0` (§1.1), and so is the dimension of the bounded solutions (§1.2).
- **Solvability.** Let `Ω` be a bounded connected `C^{1,1}` domain, `C ∈ C^{0,1}(Ω̄)` and
  `1 < p < ∞`.
  - If `C` satisfies the Legendre–Hadamard condition on `Ω̄`, then
    `(L, γ_0) : W^{2,p}(Ω)^d → Lᵖ(Ω)^d × W^{2−1/p,p}(∂Ω)^d` is Fredholm of index `0`, and it is
    bijective when `C` is positive definite on symmetric matrices.
  - If `C` is positive definite on symmetric matrices, then
    `(L, T_C) : W^{2,p}(Ω)^d → Lᵖ(Ω)^d × W^{1−1/p,p}(∂Ω)^d` is Fredholm of index `0`, its kernel is
    the rigid motions, and its range is the set of `(f, g)` with
    `∫_Ω f · r + ∫_{∂Ω} g · r dσ = 0` for every rigid motion `r`.
  - On a bounded connected `C^{2,α}` domain with `C ∈ C^{1,α}(Ω̄)` the same holds between
    `C^{2,α}(Ω̄)^d` and `C^{0,α}(Ω̄)^d × C^{2,α}(∂Ω)^d`, respectively
    `C^{0,α}(Ω̄)^d × C^{1,α}(∂Ω)^d`; and on `C^{k+1,1}` domains with `C ∈ C^{k,1}(Ω̄)` data of order
    `k` give solutions in `W^{k+2,p}(Ω)^d` (§4.2).

  Route: the index is `0` by §6.2 and the previous bullet. An element of the kernel lies in
  `W^{2,q}(Ω)^d` for every `q < ∞` by §4.2's regularity, hence in `H¹(Ω)^d`, where
  EllipticSystemsAndElasticity §4.2's uniqueness, up to a rigid motion in the traction case,
  identifies the kernel. Green's formula `∫_Ω Lu · r = −∫_{∂Ω} T_C u · r dσ`, valid since
  `e(r) = 0`, puts the range inside the stated set, which has codimension `d(d + 1)/2`, the
  dimension of the kernel; the Hölder case follows from §4.2's Hölder regularity.

The case `p = 2` of both problems is EllipticSystemsAndElasticity §7.1 and §7.2.

*Needs:* §1.1, §1.2, §3.2, §4.2, §5.1, §6.1, §6.2; EllipticSystemsAndElasticity §4.1 (elasticity
tensors and the isotropic tensor) and §4.2 (uniqueness for the weak displacement and traction
problems); FunctionSpacesOnDomainsAndBoundaries §5.1 (the boundary spaces) and §5.2 (the traces);
GeometricMeasureTheory §6.2 (the divergence theorem); Mathlib's Fourier transform on `ℝ` and
Plancherel's theorem.

**Checks.**

- In the plane, with `ξ′ = 1`, `u₁` the component along `n` and `u₂` the tangential one, the bounded
  solutions of the frozen isotropic system are spanned by `(i, 1)e^{−t}` and
  `(i(λ + 3μ) + i(λ + μ)t, (λ + μ)t)e^{−t}`, which are independent when `μ ≠ 0`; on this basis
  the displacement map `v ↦ v(0)` has determinant `−i(λ + 3μ)` and the traction map has
  determinant `−4iμ²(λ + μ)`. The first solution is `∇φ` for the harmonic
  `φ = e^{ix′−t}`, up to the factor `−i`.
- At `λ = −3μ` (Poisson's ratio `3/4`) the displacement condition fails; there
  `λ + 2μ = −μ`, so the tensor is not strongly elliptic, consistently with §1.3. At `λ = −μ` the
  traction condition fails while `λ + 2μ = μ > 0`: the tensor is strongly elliptic, and
  EllipticSystemsAndElasticity §4.2's check shows that the traction energy is not coercive there.
- Positive definiteness on symmetric matrices, `μ > 0` and `dλ + 2μ > 0`, gives
  `λ + μ > μ(1 − 2/d) ≥ 0`, so the traction condition holds, as the energy argument predicts.
- In the plane the rigid motions `(1, 0)`, `(0, 1)` and `(−y, x)` have `e(r) = 0`, so the range of
  the traction problem has codimension `3`: the conditions on the total force and torque in
  EllipticSystemsAndElasticity §4.2.

### 9.2 The Stokes system

Let `ν > 0` be the viscosity, `Ω` a bounded connected `C^{l+1,1}` domain, `l ≥ 0`, `1 < q < ∞`,
and `𝒮(u, p) = (−νΔu + ∇p, div u)` for `u : Ω → ℝ^d` and `p : Ω → ℝ`. Prove:

- **Ellipticity.** `𝒮` is a Douglis–Nirenberg system of `d + 1` equations with
  `s = (0, …, 0, −1)` and `t = (2, …, 2, 1)`, `det 𝒮°(ξ) = ν^{d−1}|ξ|^{2d}` and `m = d`; it is
  properly elliptic, and the Dirichlet condition `u = h` (`r_h = −2`) satisfies the
  Lopatinskii–Shapiro condition. Route: for a bounded solution `(v, π)` of the frozen system with
  `v(0) = 0`, pairing the first equation with `v̄` and integrating by parts over `t > 0` gives
  `ν∫_0^∞(|ξ′|²|v|² + |∂_t v|²) dt = 0`, since the pressure term is `∫ π (div v)‾ = 0`; so `v = 0`,
  then `∇π = 0`, and `π = 0` because it decays.
- **Cattabriga's theorem.** For `f ∈ W^{l,q}(Ω)^d`, `g ∈ W^{l+1,q}(Ω)` and
  `h ∈ W^{l+2−1/q,q}(∂Ω)^d` with `∫_Ω g = −∫_{∂Ω} h · n dσ`, there is exactly one
  `(u, p) ∈ W^{l+2,q}(Ω)^d × W^{l+1,q}(Ω)` with `∫_Ω p = 0`, `𝒮(u, p) = (f, g)` and `u = h` on
  `∂Ω`, and
  `‖u‖_{l+2,q} + ‖p‖_{l+1,q} ≤ C(‖f‖_{l,q} + ‖g‖_{l+1,q} + ‖h‖_{W^{l+2−1/q,q}(∂Ω)})`
  (Cattabriga 1961, for `d = 3`; Galdi, Chapter IV). On a `C^{l+2,α}` domain, for data in
  `C^{l,α}(Ω̄)^d × C^{l+1,α}(Ω̄) × C^{l+2,α}(∂Ω)^d` with the same compatibility condition, the
  solution `(u, p)` with `∫_Ω p = 0` lies in `C^{l+2,α}(Ω̄)^d × C^{l+1,α}(Ω̄)`.

Route: the realization is Fredholm by §5.1, and its kernel is `{(0, c)}`: a kernel element lies in
`H²(Ω)^d × H¹(Ω)` by §4.2's regularity, and the energy identity gives `∇u = 0`. For `q = 2` and
`l = 0`, lift `h` by FunctionSpacesOnDomainsAndBoundaries §5.2's right inverse and solve the weak
problem of EllipticSystemsAndElasticity §10.1. Then prove `(u, p) ∈ H²(Ω)^d × H¹(Ω)` up to the
boundary by tangential difference quotients, controlled by the energy and the pressure estimate of
EllipticSystemsAndElasticity §10.1, with the normal derivatives from the equations: `∂_t u_n` from
`div u = g`, then `∂_t p` from the normal component of the first equation, then `∂_t² u` for the
tangential components. The interior case is EllipticSystemsAndElasticity §10.3. The range is then
the set of compatible data, closed of codimension `1`; for `q > 2` and larger `l` §4.2's regularity
applies, for `q < 2` the compatible smooth data are dense and the range is closed, and the Hölder
case follows from §4.2's Hölder regularity.

*Needs:* §1.1, §1.2, §3.2, §4.2, §5.1; EllipticSystemsAndElasticity §10.1 and §10.3 (the weak
Stokes problem with the pressure estimate, and interior regularity);
FunctionSpacesOnDomainsAndBoundaries §5.1 and §5.2 (the boundary spaces, and the right inverse of
the traces); GeometricMeasureTheory §6.2 (the divergence theorem).

**Checks.**

- The compatibility condition is the divergence theorem: `∫_Ω div u = −∫_{∂Ω} u · n dσ`. For
  `u(x) = x` and `p = 0`, `𝒮(u, p) = (0, d)` and `h(x) = x`, and the condition reads
  `d|Ω| = −∫_{∂Ω} x · n dσ`, which is again the divergence theorem.
- The determinant: the principal symbol is the block matrix with `ν|ξ|²I`, the column `iξ`, the
  row `iξᵀ` and `0`, whose determinant is `−(ν|ξ|²)^{d} · (iξ)ᵀ(ν|ξ|²)^{−1}(iξ) = ν^{d−1}|ξ|^{2d}`;
  for `ν = 1` it is `|ξ|⁴` in `d = 2` and `|ξ|⁶` in `d = 3`. The degree is
  `Σ s_i + Σ t_j = −1 + 2d + 1 = 2d`.
- In the plane with `ξ′ = 1`, the bounded solutions of the frozen system form a space of
  dimension `2 = m`, and the Dirichlet map on it is injective.
- The pressure is determined only up to a constant: `(0, c)` solves the homogeneous problem.

### Dependencies

Layers 1, 3, 4, 5 and 6; EllipticSystemsAndElasticity §4.1, §4.2, §10.1 and §10.3;
FunctionSpacesOnDomainsAndBoundaries §5.1 and §5.2; GeometricMeasureTheory §6.2; Mathlib's Fourier
transform on `ℝ`.

## Layer 10: transmission problems

### 10.1 Transmission conditions and folding

Let `Ω` be a bounded domain, `Ω₁` an open set with `Ω̄₁ ⊂ Ω`, `Σ = ∂Ω₁`, and `Ω₂ = Ω ∖ Ω̄₁`; let
`L⁽¹⁾` on `Ω₁` and `L⁽²⁾` on `Ω₂` be properly elliptic Douglis–Nirenberg systems with
`N₁, N₂` unknowns and degrees `2m₁, 2m₂`, `B` boundary operators on `∂Ω` acting on `u⁽²⁾`, and
`T_1, …, T_{m₁+m₂}` transmission operators on `Σ` acting on the traces of `u⁽¹⁾` and `u⁽²⁾` and
their derivatives. At `x ∈ Σ`, with `n` the normal of `Σ` pointing into `Ω₁`, let `M⁺₁(ξ′)` be the
bounded solutions on `t > 0` of `L⁽¹⁾°(x, ξ′ + nD_t)v = 0` and `M⁻₂(ξ′)` those on `t < 0` of
`L⁽²⁾°(x, ξ′ + nD_t)w = 0`. The **transmission condition** at `x` is that
`(v, w) ↦ T°(x, ξ′ + nD_t)(v, w)|_{t=0}` is a bijection `M⁺₁(ξ′) × M⁻₂(ξ′) → ℂ^{m₁+m₂}` for every
tangential `ξ′ ≠ 0`. Prove (Schechter 1960; Ladyzhenskaya–Ural'tseva, Chapter III, for second
order):

- **Folding.** In a graph chart `Σ = {x_d = φ(x′)}`, with `t = x_d − φ(x′)`, the map
  `(u⁽¹⁾, u⁽²⁾) ↦ (u⁽¹⁾(x′, t), u⁽²⁾(x′, −t))` turns the transmission problem into a boundary
  problem on the side `t > 0` for the system `diag(L⁽¹⁾, L̃⁽²⁾)` of size `N₁ + N₂`, with `L̃⁽²⁾`
  obtained from `L⁽²⁾` by `t ↦ −t`, and boundary operators `T` on `Σ`. The folded system is
  properly elliptic of degree `2(m₁ + m₂)`, its `M⁺(ξ′)` is `M⁺₁(ξ′)` times the reflection of
  `M⁻₂(ξ′)`, and it satisfies §1.2's condition at `x` exactly when the transmission condition
  holds there.
- **Estimates, regularity and the Fredholm property.** Let `Σ`, `∂Ω` and the coefficients have the
  regularity of §3.2 or §4.2, let `(L⁽²⁾, B)` satisfy the Lopatinskii–Shapiro condition on `∂Ω`, and
  let the transmission condition hold on `Σ`. Then the estimates and regularity of §3.2 and §4.2
  hold, with the norms of `u⁽ⁱ⁾` on `Ω̄ᵢ` and of the data on `Ω₁`, `Ω₂`, `Σ` and `∂Ω`. The problem
  is then Fredholm with the index properties of §5.1 and §5.2. Route: localize; near `Σ` fold and
  apply the boundary results, near `∂Ω` and inside each `Ωᵢ` apply them directly.

*Needs:* §1.1, §1.2, §3.2, §4.2, §5.1, §5.2.

**Checks.**

- The count: the roots of `det L⁽²⁾°(x, ξ′ + nτ)` in `Im τ < 0` become roots in `Im τ > 0` under
  `τ ↦ −τ`, so `M⁻₂` has dimension `m₂` and the folded problem needs `m₁ + m₂` conditions, as many
  as there are `T_h`.
- Without an interface, `L⁽¹⁾ = L⁽²⁾` with the conditions `u⁽¹⁾ = u⁽²⁾` and equal normal
  derivatives up to order `2m − 1` for a scalar operator of order `2m`: the transmission condition
  holds, because a pair `(v, w)` with zero jumps glues to a bounded solution of an equation with
  constant coefficients on all of `ℝ`, which is zero for `ξ′ ≠ 0`.

### 10.2 Second-order problems with piecewise coefficients

Let `a = a⁽ⁱ⁾` on `Ωᵢ`, with `a⁽ⁱ⁾` symmetric, bounded and uniformly positive definite on `Ω̄ᵢ`
except where said otherwise, and consider `−div(a⁽ⁱ⁾∇u⁽ⁱ⁾) = f⁽ⁱ⁾` in `Ωᵢ`, `u = 0` on `∂Ω`, and on
`Σ` `u⁽¹⁾ = u⁽²⁾` and `⟨a⁽¹⁾n, ∇u⁽¹⁾⟩ = ⟨a⁽²⁾n, ∇u⁽²⁾⟩`. Prove:

- **The condition.** For scalar coefficients `a⁽ⁱ⁾ = a_i I` at a point of `Σ`, with real
  `a_1, a_2 ≠ 0` of either sign, the transmission condition holds exactly when `a_1 + a_2 ≠ 0`; it
  holds for all symmetric positive definite `a⁽¹⁾, a⁽²⁾`. Route: for `−Δ` on both sides,
  `v = c_1e^{−|ξ′|t}` and `w = c_2e^{|ξ′|t}`, and the conditions read `c_1 = c_2`,
  `−a_1|ξ′|c_1 = a_2|ξ′|c_2`; in the positive definite case the energies `∫_0^∞` and `∫_{−∞}^0` of
  the two sides add up to `0`, because the boundary terms cancel by the homogeneous transmission
  conditions, so `v = w = 0`.
- **Regularity.** If `Σ` and `∂Ω` are `C^{k+1,1}`, `a⁽ⁱ⁾ ∈ C^{k,1}(Ω̄ᵢ)` and `f⁽ⁱ⁾ ∈ H^k(Ωᵢ)`, the
  weak solution `u ∈ H¹₀(Ω)` of `−div(a∇u) = f` (PDE §4.2) has `u|_{Ωᵢ} ∈ H^{k+2}(Ωᵢ)` and satisfies
  the transmission conditions in the sense of traces; with `f⁽ⁱ⁾ ∈ W^{k,p}(Ωᵢ)`, `2 ≤ p < ∞`, it
  lies in `W^{k+2,p}` on each piece, and when `Σ` and `∂Ω` are `C^{k+2,α}`, `a⁽ⁱ⁾ ∈ C^{k+1,α}(Ω̄ᵢ)`
  and `f⁽ⁱ⁾ ∈ C^{k,α}(Ω̄ᵢ)`, in `C^{k+2,α}(Ω̄ᵢ)`. Route: `H²` on each piece by tangential difference
  quotients of the weak form in the folded collar, as in §8.1, then §10.1 with §4.2's regularity and
  Hölder regularity.

*Needs:* §4.2, §8.1, §10.1; PDE §4.2 (the coercive weak Dirichlet problem).

**Checks.**

- One dimension: `−(au′)′ = 1` on `(−1, 1)`, `u(±1) = 0`, `a = a_1` on `(−1, 0)` and `a_2` on
  `(0, 1)`, is solved by `au′ = c − x` with `c = (a_1 − a_2)/(2(a_1 + a_2))`: the flux `au′` is
  continuous and `u′` jumps by the factor `a_1/a_2`. For `a_2 = −a_1` there is no solution, since
  `u(1) = 1/a_1` whatever `c` is, and the homogeneous problem has the tent solution
  `u = (1 − |x|)/a_1`.
- The sign matters beyond the condition: on the unit disc with `Ω₁ = {|x| < R}`, `R < 1`, and
  `a_2 = 1`, a pair `Ar cos θ` in `Ω₁`, `B(r − 1/r)cos θ` in `Ω₂` with `(A, B) ≠ 0` solves the
  homogeneous problem exactly when `a_1 = (R² + 1)/(R² − 1)`, which is below `−1`. So
  `a_1 + a_2 ≠ 0` and the problem is Fredholm with a nonzero kernel; for `R = 1/2`, `a_1 = −5/3`.

### Dependencies

Layers 1, 3, 4, 5 and 8; PDE §4.2.

## Layer 11: manifolds with boundary

Throughout this layer `M` is a smooth manifold without boundary of dimension `d ≥ 2` and
`D ⊂ M` a relatively compact smooth domain, as in RiemannianGeometry R5c: an open set with
compact closure each of whose boundary points has a chart of `M` in which `D` is a half-space.
`D̄` is the compact manifold with boundary, and `∂D` a compact embedded hypersurface.

### 11.1 Function spaces and operators on `D̄`

- **Spaces.** For smooth vector bundles `E` over `M`, define `W^{k,p}(D; E)` for `1 < p < ∞`,
  `p ≠ 2`, and `C^{k,α}(D̄; E)` through a finite atlas of charts of `M` covering `D̄`,
  trivializations of `E` and a subordinate smooth partition of unity, as RiemannianGeometry R5c
  constructs `W^{k,2}(D; E)`, the case `p = 2`, and `W^{s,p}(∂D; F)` for bundles `F` over `∂D`
  through charts of `∂D`. Prove that other choices give the same spaces with equivalent norms, by
  §3.2's composition with diffeomorphisms for the Hölder spaces and by
  FunctionSpacesOnDomainsAndBoundaries §5.3's changes of variables for the others, and that the
  traces of FunctionSpacesOnDomainsAndBoundaries §5.2 carry over in charts.
- **Operators.** A Douglis–Nirenberg operator `L` from sections of `E = ⊕_j E_j` to sections of
  `F = ⊕_i F_i` over `D̄`, and boundary operators `B_h` from sections of `E` to sections of bundles
  `G_h` over `∂D`, are elliptic, properly elliptic and satisfy the Lopatinskii–Shapiro condition
  when they do in every chart; by §1.2's invariance this does not depend on the chart.

*Needs:* §1.1, §1.2, §3.2; RiemannianGeometry R5b and R5c (the domains `D ⊂ M` and the
finite-chart spaces `W^{k,2}(D; E)`); FunctionSpacesOnDomainsAndBoundaries §5.1 (the boundary
spaces), §5.2 (the traces) and §5.3 (changes of variables).

### 11.2 The theory on `D̄`

Prove the following for such `(L, B)` with smooth coefficients. The estimates and regularity of
§3.2 and §4.2, including Hölder regularity, hold on `D̄`. The realizations are Fredholm with the
index properties of §5.1 and §5.2, and parameter-elliptic problems satisfy the resolvent estimate
of §6.2. For connected `D`, the maximum principle, the solvability and the kernel and codimension
of the Neumann problem of §8.2 hold for real second-order scalar operators with positive definite
principal symbol and conditions `β · ∇u + γu` with `β` pointing out of `D` transversally to `∂D`.
§8.2's hypotheses on the signs of `c` and `γ` and on the coefficients are taken in charts. §8.2's
range formula for the conormal problem is not restated: it needs a divergence form with respect to
a smooth density on `M`. In particular, the Dirichlet problem for RiemannianGeometry
R5c's `L = ∇*∇ + K`, whose principal symbol is `|ξ|²_g` times the identity, satisfies the
Lopatinskii–Shapiro condition. So its solutions `u ∈ W^{2,q}(D; E)`, for some `1 < q < ∞`, with
smooth boundary values lie in `W^{k+2,p}(D; E)` when `Lu ∈ W^{k,p}(D; E)`, `1 < p < ∞`, and in
`C^{k+2,α}(D̄; E)` when `Lu ∈ C^{k,α}(D̄; E)`. For `p = 2`, after subtracting an extension of the
boundary values, this is RiemannianGeometry R5c's regularity of weak solutions with zero boundary
values, which this section does not restate; it adds the other `p` and the Hölder spaces. Route:
a finite atlas and a partition of unity reduce everything to the domain case, with the commutators
of the cutoffs of lower order (Agranovich 1997, Chapter 1).

*Needs:* §3.2, §4.2, §5.1, §5.2, §6.2, §8.2, §11.1; RiemannianGeometry R5c (the operator
`∇*∇ + K` and its regularity for `p = 2`).

**Checks.**

- On the upper hemisphere `D = S²₊` of the unit sphere, with the equator as `∂D`, the Neumann
  eigenfunctions of `−Δ_g` are the restrictions of the spherical harmonics
  `Y_l^m = P_l^m(z)e^{imθ}` with `l + m` even, with eigenvalue `l(l + 1)` and multiplicity `l + 1`,
  and the Dirichlet ones those with `l + m` odd, of multiplicity `l`. With `z = 0` the equator,
  `P_l^m(−z) = (−1)^{l+m}P_l^m(z)`, so `P_l^m(0) = 0` when `l + m` is odd and `(P_l^m)′(0) = 0`
  when `l + m` is even, and neither vanishes otherwise; `l + 1 + l = 2l + 1` is the multiplicity
  on the sphere. They are smooth up to the
  equator, as the regularity of this section predicts. The kernel of the Neumann problem is the
  constants (`l = 0`), and by Green's formula its range has codimension `1`, so its index is
  `0`.
- An oblique condition `β · ∇u` with `β` tangent to `∂D` at a point fails the condition there when
  `d ≥ 3`, in every metric: in a chart with `g(x) = I`, §1.3's computation applies unchanged.

### Dependencies

Layers 1, 3, 4, 5, 6 and 8; RiemannianGeometry R5b and R5c; FunctionSpacesOnDomainsAndBoundaries
§5.1, §5.2 and §5.3.

## Scope and ownership

- **PDE** owns the scalar theory this roadmap generalizes, and nothing of it is restated here: the
  maximum principle and the Hopf lemma (PDE §3.2), the weak mixed and Neumann problems (PDE §4.5)
  and their spectra (PDE §4.6), and the global Dirichlet theory in `C^{2,α}` (PDE §5.6) and in
  `W^{2,p}` (PDE §5.7). Its Scope leaves regularity up to the boundary for the Neumann and mixed
  problems of PDE §§4.5–4.6 outside, and its statements are scalar. Layer 8 proves that regularity
  for the Neumann, Robin and oblique derivative problems on `C^{1,1}` and smoother domains. Mixed
  problems are not part of it: their solutions are not `H²` near the set where the Dirichlet and
  Neumann parts meet (EllipticSystemsAndElasticity §7.2's example on the half disc).
- **EllipticSystemsAndElasticity**
  ([PR 4802](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4802)) owns the
  Legendre–Hadamard condition, Gårding's inequality and the weak Dirichlet problem for systems,
  linear elasticity with its weak displacement, traction and mixed problems, `H²` regularity of the
  Dirichlet and traction problems, interior `Lᵖ` and Schauder theory for systems, and the weak
  Stokes system with its pressure. Its Scope leaves Schauder and `Lᵖ` estimates up to the boundary
  for systems, the Lopatinskii–Shapiro condition and Agmon–Douglis–Nirenberg theory, and
  Cattabriga's theorem outside; Layers 1–5 and 9 are those topics.
- **FunctionSpacesOnDomainsAndBoundaries**
  ([PR 4808](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4808)) owns the boundary
  spaces, the higher-order traces with their right inverses, and the changes of variables;
  this roadmap uses them for all boundary data.
- **RiemannianGeometry** R5b–R5c owns the Dirichlet problem for `∇*∇ + K` on relatively compact
  smooth domains in `L²`-based spaces at every order, without a carrier for manifolds with
  boundary. Layer 11 works in the same setting and adds general boundary operators, systems,
  `p ≠ 2` and Hölder spaces.
- **PseudodifferentialOperators** Layer 6 owns elliptic regularity and the Fredholm theory on
  compact manifolds without boundary. Layer 11 treats domains with nonempty boundary; for `∂D = ∅`
  it adds nothing.
- **PseudoholomorphicCurveAnalysis** owns totally real boundary problems for real Cauchy–Riemann
  operators on bordered surfaces and the bordered Riemann–Roch theorem. §5.3 uses that theorem
  only for the rank-one disc operator, and does not restate the bordered theory.
- **BoundaryIntegralEquationsAndBoundaryElements** solves the Dirichlet and Neumann problems for
  the Laplacian by layer potentials on `C²` boundaries; this roadmap uses no layer potentials
  beyond the half-space Poisson kernels of Layer 2.
- **OneParameterSemigroups** owns `C₀` semigroups, generators and the Hille–Yosida and
  Lumer–Phillips theorems, and StiffStabilityDAEsAndGeometricIntegration §6.1 takes the bound of
  an analytic semigroup as a hypothesis. Layer 6 stops at the sectorial resolvent estimate; the
  generation of analytic semigroups from it, maximal regularity and parabolic boundary problems
  are not part of this roadmap.
- **IncompressibleFluids** leaves domains with boundary outside; so does this roadmap for the
  Stokes operator, its semigroup and the Navier–Stokes equations: §9.2 is the stationary linear
  Stokes system.
- **LongitudinalIndexTheory** ([PR
  3409](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3409)) lists Boutet de Monvel's
  calculus among the topics it does not treat, and it is not part of this roadmap either: that
  calculus is for pseudodifferential boundary problems, and this roadmap treats differential ones by
  the half-line ordinary differential equation.
- **HalfSpaceElasticityAndHertzContact**
  ([PR 4786](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4786)) owns the explicit point
  loads on the elastic half-space; Layer 2's half-space kernels are the general Poisson kernels and
  do not restate them.
- **Prior formalization.** Google DeepMind's
  [formal-papers](https://github.com/google-deepmind/formal-papers) folder
  `PaperLib/Analysis/EllipticBoundarySystems/` has, at commit `92f7e90c`, files named
  `ShapiroLopatinskii.lean`, `HalfSpaceKernel.lean`, `StokesHalfSpace.lean`,
  `StokesHigherOrder.lean`, `StokesMixedReg.lean`, `DirichletNeumann.lean` and `NeumannTrace.lean`;
  EllipticSystemsAndElasticity's Scope describes its Lamé files. This roadmap consumes nothing
  from them.
- **Not part of this roadmap**, each for the reason given:
  - domains with corners or Lipschitz boundaries, and mixed problems: the theory here needs
    `C^{1,1}` boundaries, and near corners and Dirichlet–Neumann junctions solutions have
    singular expansions that need weighted spaces;
  - closed manifolds: PseudodifferentialOperators Layer 6;
  - Boutet de Monvel's calculus: pseudodifferential, as above;
  - analytic semigroups, maximal regularity and parabolic problems: they start from Layer 6's
    resolvent estimate and are abstract evolution theory;
  - the Stokes operator, its semigroup and the Navier–Stokes equations on domains: evolution
    problems built on §9.2, outside this stationary theory;
  - Hodge theory with absolute and relative boundary conditions: SobolevDifferentialForms owns the
    weak `L²` theory. Regularity up to the boundary would be Layer 11 applied to the Hodge
    Laplacian, once those conditions are shown to satisfy the Lopatinskii–Shapiro condition; that
    check is specific to differential forms and is not part of this roadmap;
  - exterior and unbounded domains, where the Fredholm property needs weighted spaces;
  - boundary problems that fail the Lopatinskii–Shapiro condition, such as oblique derivative
    problems with a direction field tangent to the boundary on a set in `d ≥ 3`: they need
    estimates with loss of derivatives;
  - nonlinear boundary problems: they need fixed-point or degree arguments on top of the linear
    theory;
  - index formulas for elliptic boundary problems in terms of topological data: they need the
    K-theory of the boundary symbol.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `ContinuousLinearMap.IsFredholm` (`Mathlib/Analysis/Normed/Operator/Fredholm/Basic.lean`): the
  Fredholm property, used in the Conventions and Layer 5.
- `Polynomial.roots`, `Polynomial.aeval` and `Matrix.det`: the characteristic polynomial and its
  roots in §1.1 and §1.2; `iteratedDeriv` for the constant-coefficient ordinary differential
  equation of §1.2.
- The Fourier transform on `ℝ`, on `E` and on Schwartz space, with Plancherel's theorem
  (`MeasureTheory.Lp.fourierTransformₗᵢ`, `Mathlib/Analysis/Fourier/LpSpace.lean`), and on
  tempered distributions (`Mathlib/Analysis/Distribution/TemperedDistribution.lean`), used in
  §1.3, Layer 2 and §9.1.
- `Complex.isCoveringMap_exp` (`Mathlib/Analysis/Complex/CoveringMap.lean`): `exp : ℂ → ℂ ∖ {0}`
  is a covering map, used for the winding number in §5.3.
- `HolderWith` and `HolderOnWith`: the Hölder seminorms, used in §3.1 and §3.2.
- `InnerProductSpace.instLaplacian` (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`), with the
  notation `Δ`: the Laplacian of functions on `ℂ`, used in `Suggested.lean` for §5.3's Checks.
- `AnalyticAt` and `AnalyticOnNhd`: real-analytic functions in Layer 7.
- Mathlib has no Sobolev spaces of maps, no boundary problems and no elliptic systems.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `TauCeti.Wkp` (`Analysis/Sobolev/Wkp/Basic.lean`): the Sobolev spaces of the Conventions.
- `TauCeti.HolderSpace` (`Analysis/Holder/Normed.lean`): the Hölder spaces with their norm, used
  in §3.2.
- `TauCeti.conjWirtingerDeriv` (`Analysis/Complex/Wirtinger/Basic.lean`): the operator `∂_z̄`, used
  for Bitsadze's operator in §1.3 and for the operator `Φ` in §5.3.
- `ContinuousLinearMap.index` (`Topology/Algebra/Module/ContinuousLinearMap/Index.lean`): the
  index, used in Layer 5 and §6.2.
- `TauCeti.isFredholm_iff_finite_ker_coker` (`Analysis/Fredholm/ClosedRange.lean`): a map with
  finite-dimensional kernel and cokernel is Fredholm, used in §5.1.
- `ContinuousLinearMap.index_add_of_isCompactOperator`
  (`Analysis/Fredholm/CompactPerturbation.lean`): the index is stable under compact perturbations,
  used in §5.2 and §6.2.
- `Continuous.index_eq_of_preconnectedSpace`
  (`Analysis/Fredholm/ContinuousFamily.lean`): the index is constant along continuous families,
  used in §5.2.
- `LinearPMap.resolventSet` and `LinearPMap.resolvent`
  (`Topology/Algebra/Module/LinearPMap/Resolvent/Basic.lean`), and
  `LinearPMap.HasCompactResolvent` (`Topology/Algebra/Module/LinearPMap/Resolvent/Compact.lean`):
  the resolvent of an unbounded operator, used in §6.2.

### From TauCetiRoadmap.PDE

`Suggested.lean` does not import `TauCetiRoadmap.PDE.Suggested`.

- §1.4 (A4): Sobolev embeddings, consumed in §4.2 and §8.2.
- §1.6 (A6): the Lipschitz-domain predicate and its charts, the trace and the surface measure,
  and Rellich's theorem, consumed in the Conventions, §3.2, §4.2, §5.1 and §8.1.
- §1.7 (A7): the Hölder spaces `C^{k,α}`, consumed in the Conventions and §3.2.
- §2.3 (B10): the Mihlin–Hörmander multiplier theorem, consumed in §4.1.
- §3.2 (C13): the strong maximum principle and the Hopf lemma, consumed in §7.1 and §8.2.
- §4.2 (D17): the coercive weak Dirichlet problem, consumed in §10.2.
- §4.5 (D20): the weak Neumann problem and the Gårding inequality on `H¹(Ω)`, consumed in §8.1.
- §4.6 (D21): the Neumann eigenfunctions, consumed in §8.1.
- §5.6 (E25): the classical Dirichlet problem in `C^{2,α}`, consumed in §5.3.
- §5.7 (E26): the Dirichlet problem in `W^{2,p}` on `C^{1,1}` domains, consumed in §5.2 and §5.3.
- §9.1 (X2.1): the `C^{1,1}` domains, written in the chart form of
  FunctionSpacesOnDomainsAndBoundaries §5.1 and consumed in the Conventions.

### From TauCetiRoadmap.EllipticSystemsAndElasticity

From [PR 4802](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4802), read at `408f7e616`;
`Suggested.lean` does not import it.

- §1.1: the Legendre–Hadamard condition and the symbol `A(η)`, consumed in §1.1 and §1.3.
- §4.1: elasticity tensors and the isotropic tensor, consumed in §9.1.
- §4.2: uniqueness for the weak displacement and traction problems, consumed in §9.1.
- §7.1: the `C^{k,1}` domains for `k ≥ 2`, written in the chart form of
  FunctionSpacesOnDomainsAndBoundaries §5.1 and consumed in the Conventions.
- §10.1: the weak Stokes problem and the pressure estimate, consumed in §9.2.
- §10.3: interior regularity of weak Stokes solutions, consumed in §9.2.

### From TauCetiRoadmap.FunctionSpacesOnDomainsAndBoundaries

From [PR 4808](https://github.com/TauCetiProject/TauCetiRoadmap/pull/4808), read at `2e01f2ce4`;
`Suggested.lean` does not import it.

- §2.1: the boundary spaces `W^{s,p}(∂Ω)` for `0 < s < 1`, consumed in the Conventions.
- §4.1: the trace inequality `‖Tu‖^p ≤ ε‖∇u‖^p + C_ε‖u‖^p`, consumed in §8.1.
- §5.1: `C^{k,1}` domains in the chart form `IsCkOneDomainWith` (PDE §9.1's class for `k = 1` and
  EllipticSystemsAndElasticity §7.1's for `k ≥ 2`), the normal field and the boundary spaces of
  higher order, consumed in the Conventions, §4.2, §6.2, §8.1, §9.1, §9.2 and §11.1.
- §5.2: the higher-order traces with their range, right inverse and kernel, consumed in §4.2,
  §8.1, §9.1, §9.2 and §11.1.
- §5.3: changes of variables of higher order, consumed in §4.2, §5.3 and §11.1.

### From TauCetiRoadmap.RiemannianGeometry

- R5b: relatively compact smooth domains `D ⊂ M` with their boundary charts, and the Dirichlet
  realization of `∇*∇ + K`, consumed in §11.1.
- R5c: the finite-chart spaces `W^{k,2}(D; E)` for every `k` and the regularity of the Dirichlet
  problem for `∇*∇ + K` in them, consumed in §11.1 and §11.2.

### From TauCetiRoadmap.PseudoholomorphicCurveAnalysis

- §6.1: the Sobolev spaces of sections with boundary values in a totally real subbundle, and of
  `(0, 1)`-forms, over compact surfaces with boundary, consumed in §5.3 for the disc.
- §7.2: the Riemann–Roch theorem for real Cauchy–Riemann operators on bordered surfaces (the index
  is the rank times the Euler characteristic plus the Maslov index), with its disc case for the
  lines `e^{ikθ/2}ℝ` computed by Fourier series (step 8), consumed in §5.3, where it gives the index
  `k + 1`. For `k ≥ −1` Tau Ceti realises this case on `C^{1,α}` from revision
  `080be2c79d1` on, as `TauCeti.index_rotatingLineConjWirtingerDerivL`, with
  `TauCeti.rotatingLineConjWirtingerDerivL_surjective` in
  `Analysis/Complex/UnitDisc/RotatingLine/Fredholm.lean`; `Suggested.lean` does not refer to them.

### From TauCetiRoadmap.HardyHilbertAndCarlemanInequalities

- §3.1: Hilbert's inequality for integrals, consumed in §4.1.

### From TauCetiRoadmap.GeometricMeasureTheory

- §6.2: the divergence theorem `∫_Ω div φ = ∫_{∂Ω} φ · ν dσ` for compactly supported `C¹` fields
  on bounded Lipschitz domains, consumed in §8.2, §9.1 and §9.2. It reaches Sobolev fields there
  through the density of smooth functions and the traces of FunctionSpacesOnDomainsAndBoundaries
  §5.2.

## References

- S. Agmon, *On the eigenfunctions and on the eigenvalues of general elliptic boundary value
  problems*, Comm. Pure Appl. Math. 15 (1962), 119–147 (Layer 6).
- S. Agmon, A. Douglis, L. Nirenberg, *Estimates near the boundary for solutions of elliptic
  partial differential equations satisfying general boundary conditions. I*, Comm. Pure Appl.
  Math. 12 (1959), 623–727 (Layers 1–4).
- S. Agmon, A. Douglis, L. Nirenberg, *Estimates near the boundary for solutions of elliptic
  partial differential equations satisfying general boundary conditions. II*, Comm. Pure Appl.
  Math. 17 (1964), 35–92 (Layers 1–4).
- M. S. Agranovich, *Elliptic boundary problems*, in *Partial Differential Equations IX*,
  Encyclopaedia of Mathematical Sciences 79, Springer, 1997, 1–144 (§5.1, Layer 11).
- M. S. Agranovich, M. I. Vishik, *Elliptic problems with a parameter and parabolic problems of
  general type*, Russian Math. Surveys 19 (1964), no. 3, 53–157 (§5.1, Layer 6).
- A. V. Bitsadze, *On the uniqueness of solutions of the Dirichlet problem for elliptic partial
  differential equations*, Uspekhi Mat. Nauk 3 (1948), no. 6, 211–212 (§1.1, §1.3).
- L. Cattabriga, *Su un problema al contorno relativo al sistema di equazioni di Stokes*, Rend.
  Sem. Mat. Univ. Padova 31 (1961), 308–340 (§9.2).
- G. P. Galdi, *An Introduction to the Mathematical Theory of the Navier–Stokes Equations:
  Steady-State Problems*, 2nd ed., Springer Monographs in Mathematics, Springer, 2011: Chapter IV
  (§9.2).
- D. Gilbarg, N. S. Trudinger, *Elliptic Partial Differential Equations of Second Order*, Classics
  in Mathematics, Springer, 2001: Chapters 3, 4, 6 and 9, with §3.2, §6.2 and §6.7 (Layers 3, 4, 5
  and 8).
- P. Grisvard, *Elliptic Problems in Nonsmooth Domains*, Monographs and Studies in Mathematics 24,
  Pitman, 1985: Chapter 2 (§8.1).
- O. A. Ladyzhenskaya, N. N. Ural'tseva, *Linear and Quasilinear Elliptic Equations*, Academic
  Press, 1968: Chapter III (Layer 10).
- Ya. B. Lopatinskii, *On a method of reducing boundary problems for a system of differential
  equations of elliptic type to regular integral equations*, Ukrain. Mat. Zh. 5 (1953), 123–151
  (§1.2).
- W. McLean, *Strongly Elliptic Systems and Boundary Integral Equations*, Cambridge University
  Press, 2000: Chapter 4 (§8.1).
- C. B. Morrey, Jr., *Multiple Integrals in the Calculus of Variations*, Grundlehren der
  mathematischen Wissenschaften 130, Springer, 1966: Chapter 6 (Layer 7).
- C. B. Morrey, Jr., L. Nirenberg, *On the analyticity of the solutions of linear elliptic systems
  of partial differential equations*, Comm. Pure Appl. Math. 10 (1957), 271–290 (Layer 7).
- M. Schechter, *A generalization of the problem of transmission*, Ann. Scuola Norm. Sup. Pisa (3)
  14 (1960), 207–236 (Layer 10).
- Z. Ya. Shapiro, *On general boundary problems for equations of elliptic type*, Izv. Akad. Nauk
  SSSR Ser. Mat. 17 (1953), 539–562 (§1.2).
- W. L. Wendland, *Elliptic Systems in the Plane*, Monographs and Studies in Mathematics 3, Pitman,
  1979: Chapter 4 (§5.3).
- J. T. Wloka, B. Rowley, B. Lawruk, *Boundary Value Problems for Elliptic Systems*, Cambridge
  University Press, 1995: Chapters 2 and 4 (Layer 1, §5.1).
