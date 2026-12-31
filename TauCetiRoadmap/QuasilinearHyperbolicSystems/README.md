# Roadmap: quasilinear hyperbolic systems

**Summary.** A quasilinear hyperbolic system is one whose coefficients depend on the unknown, as in
gas dynamics, magnetohydrodynamics, elasticity and the wave equations of geometry. Its local theory
needs more than the linear theory: the coefficients of the linearized problem are only as regular as
the solution, so the estimates must be tame, and the solution map is continuous but not uniformly
continuous. This roadmap builds the local theory at every real order `s > n/2 + 1` on `ℝⁿ`. It
starts from Kato's abstract theorem for quasilinear evolution equations and from composition,
product and commutator estimates at real order. It proves local existence, uniqueness, continuous
dependence by the Bona–Smith method and the continuation criterion for quasilinear symmetric
hyperbolic systems, and that the data-to-solution map is not uniformly continuous. It then treats
the singular limit of slow flows: the compressible Euler equations converge to the incompressible
ones as the Mach number tends to zero, for well-prepared data on `ℝⁿ` and for general data on `ℝ³`,
where sound waves disperse. Symmetrizable systems follow: conservation laws with a convex entropy,
the Euler equations at real order and ideal magnetohydrodynamics, whose constraint `div B = 0` is
carried by the evolution. For the Euler equations with vacuum it gives the symmetrization in the
sound speed, the local theory of compactly supported gases, and two blow-up theorems from virial
identities. For second-order systems it proves the Hughes–Kato–Marsden theorem for regularly
hyperbolic systems in `H^{s+1} × Hˢ`, and applies it to quasilinear wave equations and to nonlinear
elastodynamics near a stress-free state. It ends with the relativistic Euler equations on a fixed
spacetime, whose symmetric form needs the sound cones inside the light cones.

It builds on [LinearHyperbolicCauchyProblems](../LinearHyperbolicCauchyProblems/README.md), whose
symmetrizable systems in `Hˢ` (Layer 6) and evolution families (Layer 12) carry Layers 1, 3 and 7,
and on [CompressibleEulerEquations](../CompressibleEulerEquations/README.md), whose quasilinear
symmetric hyperbolic systems (§2.1), linear energy theory (Layer 5), uniqueness on domains of
dependence (Layer 6) and integer-order local theory (Layer 7) are the starting point of Layers 3–6
and 10. The real-order calculus comes from [IncompressibleFluids](../IncompressibleFluids/README.md)
§3.3, [GeometricWaveEquations](../GeometricWaveEquations/README.md) §3.4, with the Littlewood–Paley
pieces of [DispersiveHarmonicAnalysis](../DispersiveHarmonicAnalysis/README.md) §1.2 and the
paraproducts of [PDE](../PDE/README.md) §7.3. The entropy symmetrization of conservation laws is
[HyperbolicSystemsOfConservationLaws](../HyperbolicSystemsOfConservationLaws/README.md) Layer 1. The
supplier contracts list the others. Tau Ceti supplies quasilinear symmetric hyperbolic systems with
their symbols, the compressible Euler equations with their equations of state, Bessel potential
spaces with the Kato–Ponce, tame product and algebra estimates, and strongly continuous semigroups.

Layer 1 proves Kato's theorem for quasilinear evolution equations. Layer 2 gives the real-order
estimates: products and commutators of matrix fields, composition for states in an open set, and
the mollifier bounds of Bona and Smith. Layer 3 is the local theory of quasilinear symmetric
hyperbolic systems in `Hˢ`, `s > n/2 + 1`. Layer 4 is the low Mach number limit. Layer 5 treats
symmetrizable systems, the Euler equations and ideal magnetohydrodynamics. Layer 6 is the Euler
system with vacuum and its blow-up. Layer 7 is the Hughes–Kato–Marsden theorem, Layer 8 quasilinear
wave equations, Layer 9 nonlinear elastodynamics and Layer 10 the relativistic Euler equations.

The main sources are Kato (1975a, 1975b), Pazy (1983), Majda (1984), Kato and Ponce (1988), Bona and
Smith (1975), Klainerman and Majda (1981), Ukai (1986), Makino, Ukai and Kawashima (1986), Sideris
(1985), Hughes, Kato and Marsden (1977), Marsden and Hughes (1983), Benzoni-Gavage and Serre (2007),
Hörmander (1997), Sogge (2008), Taylor's *Partial Differential Equations* III and Anile (1989).
Every attributed statement cites a theorem and printed page, with the hypotheses that differ. A
statement that no source proves in this form is marked "own statement; compare …", and an own
route says so.

## Conventions

- **Space and time.** `n ≥ 1` is the space dimension and
  `CoordinateSpace n = EuclideanSpace ℝ (Fin n)` (Tau Ceti) is space. Space-time is
  `ℝ × CoordinateSpace n` with points `(t, x)`, `∂ₜ` and `∂ⱼ = ∂/∂xⱼ` are the partial derivatives,
  `∇` is the spatial gradient, and `∂ = (∂ₜ, ∇)`. Every theorem is on all of `ℝⁿ`; periodic
  carriers and domains with boundary are not treated.
- **Sobolev spaces.** `Hˢ = BesselPotentialSpace (CoordinateSpace n) V s 2` (Mathlib) for a
  finite-dimensional complex inner product space `V`, with norm `‖·‖_s`, as in
  LinearHyperbolicCauchyProblems' Conventions. The Fourier transform is Mathlib's, with `2π` in the
  exponent, as in IncompressibleFluids, so `∂ⱼ` has symbol `2πiξⱼ`; `Λ^s = (1 − (2π)^{−2}Δ)^{s/2}`
  is Mathlib's Bessel potential, the Fourier multiplier with symbol `⟨ξ⟩^s = (1 + |ξ|²)^{s/2}`, so
  `‖Λ^s u‖₀ = ‖u‖_s`. LinearHyperbolicCauchyProblems measures frequencies in angular units; its
  norms on `Hˢ` are equivalent to these, which is all its statements cited here need. A real field
  `W : ℝⁿ → ℝᴺ` lies in `Hˢ`, for `s ≥ 0`, when its complexification `x ↦ W(x) + 0i ∈ ℂᴺ` is almost
  everywhere equal to an element of `Hˢ` with `V = ℂᴺ`, whose norm is then `‖W‖_s` (`HsBound` in
  `Suggested.lean`, with `toComplex` the complexification; `HsPath` is continuity in time into
  `Hˢ`). `‖·‖_∞` is the supremum norm, `‖·‖₂` the `L²` norm.
- **Quasilinear symmetric hyperbolic systems.** A system is Tau Ceti's `QuasilinearSystem n N`,
  the class of CompressibleEulerEquations §2.1: an open set `G ⊆ ℝᴺ` of states, smooth maps
  `A⁰, A¹, …, Aⁿ : G → ℝ^{N×N}` and `F : G → ℝᴺ` with `A⁰` positive definite and every `Aʲ`
  symmetric. Its equation is `A⁰(U)∂ₜU + Σⱼ Aʲ(U)∂ⱼU = F(U)`, and a classical solution on a
  space-time set is `QuasilinearSystem.IsClassicalSolution`. A *background* is a state `Ū ∈ G`
  with `F(Ū) = 0`. Data are `U₀` with `U₀ − Ū ∈ Hˢ` and values in a compact set `K ⊆ G`. An `Hˢ`
  solution on `[0, T]` is a classical solution `U` on `[0, T] × ℝⁿ` with
  `U − Ū ∈ C([0, T]; Hˢ)`; for `s > n/2 + 1` every `U` with `U − Ū ∈ C([0, T]; Hˢ)` and
  `∂ₜU ∈ C([0, T]; H^{s−1})`, with values in `G` and solving the equation in `H^{s−1}`, is one, by
  the embedding of IncompressibleFluids §3.3.
- **Coefficients depending on `(t, x)`.** Layers 3 and 10 also use systems
  `A⁰(t, x, U)∂ₜU + Σⱼ Aʲ(t, x, U)∂ⱼU = F(t, x, U)` whose coefficients are smooth on `ℝ × ℝⁿ × G`,
  with `A⁰(t, x, U)` symmetric positive definite and every `Aʲ(t, x, U)` symmetric, and coincide,
  outside a compact subset of `ℝ × ℝⁿ`, with those of a system of the previous item that has the
  background `Ū`. Such a system is called *compactly perturbed*. Adjoining `(t, x)` as unknowns
  `(τ, y)`, with `∂ₜτ = 1` and `∂ₜy = 0`, makes it an autonomous system of the previous item (with
  `A⁰` block diagonal and the source `(F, 1, 0)`), so CompressibleEulerEquations §6.2 applies to its
  classical solutions.
- **Thresholds and constants.** The real number `s` is the order; the local theory needs
  `s > n/2 + 1`. Constants `C` depend only on the quantities listed with them. "Well-posed in `X`"
  means existence, uniqueness and continuous dependence on the data in `X`, as in
  LinearHyperbolicCauchyProblems. A map between metric spaces is *uniformly continuous on a set*
  when one modulus of continuity serves for all pairs of points of the set.
- **Evolution families.** As in LinearHyperbolicCauchyProblems Layer 12: real Banach spaces
  `Y ⊆ X`, generators of strongly continuous semigroups (Tau Ceti's
  `StronglyContinuousSemigroup`), stable families (its §12.1) and Kato's evolution families (its
  §12.2).
- **Integer orders.** At integer `s = k` the statements of Layer 3 for autonomous systems are those
  of CompressibleEulerEquations §7.1 with the period group `Λ = 0`; that roadmap's Scope leaves real
  orders to a Besov form of the Kato–Ponce estimates, which Layer 2 supplies at `p = 2`.

## Layer 1: Kato's theorem for quasilinear evolution equations

Throughout, `X` and `Y` are real Banach spaces with a dense continuous injection `ι : Y → X`, and
`Y` is reflexive and separable, so that closed balls of `Y` are closed in `X` and a path that is
bounded in `Y` and continuous into `X` is weakly continuous into `Y`, hence strongly measurable
(every space `Hˢ`, and every product of two, qualifies). `Q : Y → X` is an isomorphism of Banach
spaces. `W` is the open ball of radius `r` about `y₀` in `Y`, and `[0, T]` a time interval. For
`L ≥ 0`, `E_L` is the set of paths `v : [0, T] → Y` with values in `W̄` (the closed ball) and
`‖v(t) − v(t′)‖_X ≤ L|t − t′|`; no continuity into `Y` is required.

### 1.1 Kato's hypotheses and the linearized problems

The hypotheses on `A(t, y)` (`(t, y) ∈ [0, T] × W̄`) and `f(t, y)` are:

- **(A1) Stability along paths.** Each `A(t, y)` generates a strongly continuous semigroup on `X`,
  and for every `v ∈ E_L` the family `t ↦ A(t, v(t))` is stable on `X` in the sense of
  LinearHyperbolicCauchyProblems §12.1, with constants `(M, ω)` depending only on `L`.
- **(A2) The isomorphism condition.** `QA(t, y)Q^{−1} = A(t, y) + B(t, y)` as operators on `X`,
  with their domains, where `B(t, y)` is bounded on `X` with `‖B(t, y)‖ ≤ λ_B`,
  `‖B(t, y) − B(t, y′)‖ ≤ μ_B‖y − y′‖_Y`, and `t ↦ B(t, y)x` continuous.
- **(A3) Regularity in `y`.** `Y ⊆ D(A(t, y))`, `A(t, y)` restricted to `Y` is bounded from `Y` to
  `X`, `t ↦ A(t, y)` is continuous into the bounded maps `Y → X`, and
  `‖A(t, y) − A(t, y′)‖_{Y→X} ≤ μ_A‖y − y′‖_X`.
- **(f) The source.** `f(t, y) ∈ Y` with `‖f(t, y)‖_Y ≤ λ_f`,
  `‖f(t, y) − f(t, y′)‖_X ≤ μ_f‖y − y′‖_X`, and `t ↦ f(t, y)` continuous into `X`.

Kato's hypotheses (Kato 1975b, Section 7, pp. 34–35) differ: Kato takes `M = 1` in (A1) (Pazy's
(H1), p. 201, allows `(M, ω)`), `Q` an isometry, and `X` and `Y` reflexive, where this layer needs
only `Y` reflexive, and separable; (A2) here includes Kato's (A5), p. 36, and continuity in `t`.

Prove (Kato 1975b, Theorems 1–3, pp. 30–32; Pazy, Chapter 6, Theorem 4.3 and Lemma 4.4, p. 202):

- **Linearized problems.** For `v ∈ E_L`, LinearHyperbolicCauchyProblems §12.2 applies to
  `A_v(t) = A(t, v(t))`: there is an evolution family `U_v` on `X` with
  `‖U_v(t, s)‖_X ≤ Me^{ω(t−s)}`. By (A2) and the next bullet, `U_v(t, s)Y ⊆ Y` and
  `‖U_v(t, s)‖_Y ≤ M_Y e^{ω_Y(t−s)}` in the norm `‖Q·‖_X`, with `M_Y = M` and `ω_Y = ω + Mλ_B`.
- **Two extensions of LinearHyperbolicCauchyProblems §12.2.** Its invariance statement holds with
  `B : [0, T] → B(X)` bounded and strongly measurable instead of continuous in the operator norm,
  with `U` strongly continuous on `Y` and `‖U(t, s)‖_Y ≤ M_Y e^{ω_Y(t−s)}` in the norm `‖Q·‖_X`. Its
  statement on mild solutions holds for `f` bounded and strongly measurable into `Y` and continuous
  into `X`: the mild solution takes values in `Y`, is continuous into `Y`, is continuously
  differentiable into `X`, and solves `u′ = A(t)u + f`.
- **Difference of linearized problems.** For `v, v′ ∈ E_L` and `y ∈ Y`,
  `U_v(t, s)y − U_{v′}(t, s)y = ∫ₛᵗ U_v(t, r)(A(r, v(r)) − A(r, v′(r)))U_{v′}(r, s)y dr`, so
  `‖U_v(t, s) − U_{v′}(t, s)‖_{Y→X} ≤ C μ_A ∫ₛᵗ ‖v(r) − v′(r)‖_X dr`, with `C` depending on
  `M, ω, M_Y, ω_Y, T` and the norm of `Q^{−1}`.

Route: LinearHyperbolicCauchyProblems §12.2's existence statement applies to `A_v` because
`t ↦ A(t, v(t))` is continuous into the bounded maps from `Y` to `X` by (A3). Along `v ∈ E_L`,
`t ↦ B(t, v(t))` is bounded and strongly measurable, since `v` is strongly measurable into `Y` and
`B` is Lipschitz in `y`. The two extensions are Kato's (Kato 1975b), with an own route: the family
`V` of `A + B` solves `V(t, s) = U(t, s) + ∫ₛᵗ U(t, r)B(r)V(r, s) dr`, a Volterra equation whose
integrals are strong integrals, and `U = Q^{−1}VQ` on `Y` follows as in that roadmap's route, which
samples `A` and `B` at the points of grids of mesh `h → 0`. For `B` only strongly measurable, extend
it by `B(r) = B(0)` for `r < 0` and take the grids `θ + hℤ`, `θ ∈ [0, 1]`: for each `x` of a
countable dense set, `∫₀¹∫|B(θ + h⌊(r − θ)/h⌋)x − B(r)x| dr dθ → 0` by the continuity of translation
in `L¹`, so for almost every `θ` a diagonal sequence `h_k → 0` makes the sampled `B` converge
strongly at almost every `r`, for every `x` of the set and then for all `x` by the uniform bound;
`A` is continuous into the bounded maps from `Y` to `X`, so it converges along any grid, and the
limit in the Volterra equation is Grönwall's inequality for `sup_t‖(V_k − V)(t, s)x‖`, whose forcing
`∫(‖U_k(t, r)(B_k(r) − B(r))V(r, s)x‖ + ‖(U_k − U)(t, r)B(r)V(r, s)x‖) dr` tends to `0` by dominated
convergence. The mild solution is handled the same way through `Qu`. The stable family `A + B` along
`v` has the semigroups `QS_tQ^{−1}` restricted to `Y`, which gives the bound on `Y`; the bounded
perturbation bullet of LinearHyperbolicCauchyProblems §12.1 gives `(M, ω + Mλ_B)`. The difference
formula is LinearHyperbolicCauchyProblems §12.3's Duhamel formula applied to
`U_v(t, ·)U_{v′}(·, s)y`.

*Needs:* LinearHyperbolicCauchyProblems §§12.1–12.3; Tau Ceti `StronglyContinuousSemigroup` and its
`generator`; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence` and
`norm_le_gronwallBound_of_norm_deriv_right_le`.

**Checks.**

- `A(t, y) = A(t)` independent of `y` and `f = 0`: (A1)–(A3) are the hypotheses of the first
  extension above (LinearHyperbolicCauchyProblems §12.2 with its isomorphism condition when
  `t ↦ B(t)` is continuous in the operator norm), and `U_v = U` for every `v`.
- `X = Y = ℝᵐ`, `Q = 1`, `A(t, y) = 0`: the problem is `u′ = f(t, u)`, (A2) holds with `B = 0`, and
  the difference bound is trivially `0`.

### 1.2 Existence and uniqueness

Prove (`kato_quasilinear`; Kato 1975b, Theorem 6, p. 36; Pazy, Chapter 6, Theorem 4.6, p. 204, for
`f = 0`): under the hypotheses of §1.1, for every `u₀ ∈ Y` with `‖u₀ − y₀‖_Y < r` there are
`T′ ∈ (0, T]` and a unique
`u ∈ C([0, T′]; W̄) ∩ C¹([0, T′]; X)` with `u(0) = u₀` and `u′(t) = A(t, u(t))u(t) + f(t, u(t))`
in `X`; here `C([0, T′]; W̄)` is the set of paths with values in `W̄` that are continuous into `X`.
Moreover `u ∈ C([0, T′]; Y)`. In general `T′` depends on `u₀`. Let `λ_A` bound `‖A(t, y)‖_{Y→X}`
on `[0, T] × W̄`, and `κ ≥ 1` bound `‖U_v(t, s)‖` on `Y` for `v ∈ E_L`, where the route takes
`L = λ_A(‖y₀‖_Y + r) + ‖ι‖λ_f` (by §1.1). Under the further hypothesis **(A4)** that `A(t, y)y₀ ∈ Y`
with `‖A(t, y)y₀‖_Y ≤ λ₀` for `(t, y) ∈ [0, T] × W̄`, and if `κ‖u₀ − y₀‖_Y < r`, `T′` depends only
on `r`, `r − κ‖u₀ − y₀‖_Y`, `λ₀`, `‖y₀‖_Y`, `λ_A` and the constants of §1.1. (A4) is Kato's (A4),
(7.5), p. 35, and this dependence of `T′` is read off Kato's (9.13) and (9.15), pp. 44–45. The
bullets are own statements; compare Hughes, Kato and Marsden 1977, Theorem I, p. 276, for the first.

- **Lipschitz dependence in `X`.** Two solutions on `[0, T′]` with data `u₀, u₀′` satisfy
  `‖u(t) − u′(t)‖_X ≤ C‖u₀ − u₀′‖_X`, with `C` depending on the constants of §1.1 and `T′`.
- **Continuation.** If `u` is a solution on `[0, T₁)` and `sup_{t<T₁}‖u(t) − y₀‖_Y < r`, it extends
  to a solution on `[0, T₂]` for some `T₂ > T₁` (when `T₁ < T`).

Route: Kato's fixed point. On `E_L ∩ {v(0) = u₀}` with the metric `sup_t‖v(t) − v′(t)‖_X`, put
`Φ(v)(t) = U_v(t, 0)u₀ + ∫₀ᵗ U_v(t, r)f(r, v(r)) dr`. By §1.1, `Φ(v)` stays in `W̄` and in `E_L`
for `L` large and `T′` small; the set is complete because closed balls of `Y` are closed in `X`;
and `Φ` is a contraction by the difference bound and (f). The fixed point solves the equation by
§1.1's second extension, since `r ↦ f(r, u(r))` is bounded and strongly measurable into `Y` and
continuous into `X` by (f). Uniqueness: a solution lies in `E_L` for some `L` and is a fixed point
of `Φ` by LinearHyperbolicCauchyProblems §12.3. Continuity into `Y` is part of the same extension.
For the time, `‖U_v(t, 0)u₀ − u₀‖_Y → 0` as `t → 0` uniformly in `v ∈ E_L`: `Q` conjugates `U_v`
on `Y` to the evolution family `V_v` of `A_v + B(·, v(·))` on `X`, `‖V_v(t, 0)x − x‖_X ≤ Ct‖x‖_Y`
for `x ∈ Y`, and `Y` is dense in `X`. Under (A4),
`U_v(t, 0)u₀ − y₀ = U_v(t, 0)(u₀ − y₀) + ∫₀ᵗ U_v(t, r)A(r, v(r))y₀ dr` has `Y` norm at most
`κ‖u₀ − y₀‖_Y + Cλ₀t`. A competitor in the class of the statement is strongly measurable into `Y`
by the remark at the head of this layer.

*Needs:* §1.1; LinearHyperbolicCauchyProblems §12.2 and §12.3; Mathlib
`ContractingWith.fixedPoint`.

**Checks.**

- `X = Y = ℝ`, `Q = 1`, `A = 0`, `f(t, y) = y²`, `u₀ = 1`: the solution `1/(1 − t)` exists on every
  `[0, T′]` with `T′ < 1`; with `W` the ball of radius `r` about `0`, it stays in `W̄` until
  `1/(1 − t) = r`, that is `t = 1 − 1/r`, consistent with `T′` depending on `r − |u₀|`.
- The linear case `f = 0`, `A(t, y) = A(t)`: `u(t) = U(t, 0)u₀`, the solution of
  LinearHyperbolicCauchyProblems §12.2.

### 1.3 The data-to-solution map

Prove (own statements; compare Hughes, Kato and Marsden 1977, Theorem I and Remark 1, p. 276, for
the first):

- **Uniform time on balls.** Under (A4), if `‖u₀ − y₀‖_Y ≤ r/(2κ)`, the time `T′` of §1.2 can be
  taken depending only on `r`, `λ₀`, `λ_A`, `‖y₀‖_Y` and the constants, so the data-to-solution map
  is defined on the ball of radius `r/(2κ)` with one time.
- **Continuity in `Y` from continuity in `X` and an approximation.** Suppose that for the data
  `u₀ⁿ → u₀` in `Y` there are approximations `u₀^{n,ε}` with solutions `u^{n,ε}` such that
  `sup_n sup_t‖u^{n,ε}(t) − uⁿ(t)‖_Y → 0` as `ε → 0` and `u^{n,ε} → u^ε` in `C([0, T′]; Y)` for
  each fixed `ε`. Then `uⁿ → u` in `C([0, T′]; Y)`.

Route: the first statement is the estimate on `T′` of §1.2 with `r − κ‖u₀ − y₀‖_Y ≥ r/2`. The
second is the triangle inequality with three terms. Layer 3 supplies the approximations by the
mollifiers of §2.3 (the Bona–Smith method); Kato's continuous dependence in `Y` (Kato 1975b,
Theorem 7, pp. 36–37), under further hypotheses, is not a target here.

*Needs:* §1.2.

**Checks.**

- The first statement fails without the margin `r/2`: for `f(t, y) = y²` in `X = Y = ℝ` and
  `W = (−r, r)`, data `u₀ → r` give solutions leaving `W̄` at times `1/u₀ − 1/r → 0`.

### Dependencies

LinearHyperbolicCauchyProblems Layer 12; Tau Ceti's semigroups and their generators.

## Layer 2: estimates at real order

The scalar estimates are owned elsewhere: the tame product and the Kato–Ponce commutator on `Hˢ`
are IncompressibleFluids §3.3 (in Tau Ceti `exists_norm_toBesselPotentialSpace_smul_le` and
`exists_besselPotential_smul_eq_and_norm_sub_smul_le`), the algebra property for `s > n/2` is
IncompressibleFluids §3.3 (`exists_norm_toBesselPotentialSpace_mul_le`), their `Lᵖ` forms are
DispersiveHarmonicAnalysis §§3.1–3.2, and the composition estimate is GeometricWaveEquations §3.4.
This layer puts them in the form the quasilinear theory uses: matrix coefficients that are
constant plus `Hˢ`, states in an open set, and the mollifier bounds of Bona and Smith. At integer
orders the same statements are CompressibleEulerEquations §4.3.

### 2.1 Products and commutators of matrix fields

Let `s > 0`, `Ā` a constant `N × N` matrix, and `A = Ā + Ã` a matrix field with `Ã ∈ Hˢ ∩ L^∞`
and `∇A ∈ L^∞`. Prove:

- **Products.** For `w ∈ Hˢ ∩ L^∞(ℝⁿ; ℝᴺ)`,
  `‖Aw‖_s ≤ |Ā|‖w‖_s + C(‖Ã‖_∞‖w‖_s + ‖Ã‖_s‖w‖_∞)`, `C = C(n, N, s)`; for `s > n/2`,
  `‖Ãw‖_s ≤ C‖Ã‖_s‖w‖_s`.
- **Commutators with a derivative.** For `w ∈ Hˢ` with `∇w ∈ L^∞`,
  `‖[Λ^s, A]∂ⱼw‖₀ ≤ C(‖∇A‖_∞‖w‖_s + ‖Ã‖_s‖∂ⱼw‖_∞)`.
- **Coefficients one order smoother.** For `σ > n/2`, `Ã ∈ H^{σ+1}` and `w ∈ H^σ`,
  `‖[Λ^σ, A]∂ⱼw‖₀ ≤ C‖Ã‖_{σ+1}‖w‖_σ`, `C = C(n, N, σ)`.
- **Commutators with `Λ`.** For `σ > n/2`, `Ã ∈ H^{σ+1}` and `w ∈ H^{σ+1}`,
  `‖[Λ, A]∂ⱼw‖_σ ≤ C‖Ã‖_{σ+1}‖w‖_{σ+1}`; so `[Λ, A]∂ⱼΛ^{−1}` is bounded on `H^σ`, with norm at most
  `C‖Ã‖_{σ+1}`, and depends on `Ã` linearly.
- **Paraproducts on `Hˢ`.** Let `T_a g` be Bony's paraproduct and `R(a, g)` the resonant term, built
  from the Littlewood–Paley pieces of DispersiveHarmonicAnalysis §1.2, and `𝒞^β` the Hölder–Zygmund
  spaces of PDE §7.2. For real `t`: `‖T_a g‖_t ≤ C‖a‖_∞‖g‖_t`; `‖T_a g‖_{t+β} ≤ C‖a‖_{𝒞^β}‖g‖_t` for
  `β < 0`; `‖R(a, g)‖_{t+β} ≤ C‖a‖_{𝒞^β}‖g‖_t` for `t + β > 0`;
  `‖R(a, g)‖_{t₁+t₂−n/2} ≤ C‖a‖_{t₁}‖g‖_{t₂}` for real `t₁, t₂` with `t₁ + t₂ > 0`; and
  `‖[Λ^σ, T_a]g‖₀ ≤ C‖∇a‖_∞‖g‖_{σ−1}` for real `σ`.

Route: the first two bullets apply IncompressibleFluids §3.3 entrywise, with `g = ∂ⱼw` in the
commutator estimate and `‖Λ^{s−1}∂ⱼw‖₀ ≤ 2π‖w‖_s`; the constant `Ā` commutes with `Λ^s`. The last
three are not in the cited sources and have their own route. For the paraproducts, the dyadic
arguments of PDE §7.3, stated there for Hölder–Zygmund spaces, run in `L²` with the Littlewood–Paley
characterization of `Hˢ` (DispersiveHarmonicAnalysis §1.2) and Bernstein's inequality (PDE §7.1);
for the Sobolev resonant estimate, the dyadic blocks are paired in `L¹` by the Cauchy–Schwarz
inequality, which puts `R(a, g)` in `B^{t₁+t₂}_{1,1}`, and PDE §7.2's Bernstein embedding gives
`B^{t₁+t₂}_{1,1} ⊆ B^{t₁+t₂−n/2}_{2,1} ⊆ H^{t₁+t₂−n/2}`. For the fourth, expand the symbol of `Λ` to
first order in the paraproduct form of `Ã∂ⱼw`: the principal part is `Σₖ (∂ₖÃ) Op(−iξₖ/(2π⟨ξ⟩))∂ⱼw`,
with `∂ₖÃ ∈ H^σ` and `Op(−iξₖ/(2π⟨ξ⟩))∂ⱼw ∈ H^σ`, bounded by the algebra property of `H^σ`; the rest
is bounded as in the third bullet. For the third: Bony's decomposition of `Ã∂ⱼw` and of `ÃΛ^σ∂ⱼw`,
in which the commutator of `Λ^σ` with the paraproduct `T_Ã` is bounded by `‖∇Ã‖_∞‖∂ⱼw‖_{σ−1}` (the
paraproduct bullet), and the other paraproduct and the resonant terms are bounded in `L²` by the
same bullet because `∂ⱼw ∈ H^{σ−1}` and `Λ^σ∂ⱼw ∈ H^{−1}` have regularity at least `−1 − n/2` in
`L^∞`-based Besov spaces (the embedding `Hᵗ ⊆ 𝒞^{t−n/2}` of PDE §7.2) while `Ã ∈ H^{σ+1}`, and
`σ > n/2`; the embedding `H^{σ+1} ⊆ C¹_b` (IncompressibleFluids §3.3) bounds `‖∇Ã‖_∞`.

*Needs:* IncompressibleFluids §3.3; PDE §§7.1–7.3; DispersiveHarmonicAnalysis §1.2 (the
Littlewood–Paley characterization of `Hˢ`); Tau Ceti
`TemperedDistribution.exists_besselPotential_smul_eq_and_norm_sub_smul_le`,
`exists_norm_toBesselPotentialSpace_smul_le` and `exists_norm_toBesselPotentialSpace_mul_le`.

**Checks.**

- `s = 2` with `Λ²` replaced by `−Δ`: `[−Δ, A]∂ⱼw = −(ΔA)∂ⱼw − 2Σₖ ∂ₖA ∂ₖ∂ⱼw`, bounded by
  `4π²(‖Ã‖_2‖∂ⱼw‖_∞ + 2‖∇A‖_∞‖w‖_2)`, the factor coming from the symbol `2πiξⱼ` of `∂ⱼ`: the two
  shapes of the second bullet.
- The third bullet against the second, with `n = 1`, `σ = 1` and `Λ` replaced by `∂ₖ`:
  `[∂ₖ, A]∂ⱼw = (∂ₖA)∂ⱼw` has `‖(∂ₖA)∂ⱼw‖₀ ≤ ‖∇A‖_∞‖w‖_1 ≤ C‖Ã‖_2‖w‖_1` by `H² ⊆ C¹_b`, with no
  `‖∂ⱼw‖_∞`, which is infinite for some `w ∈ H¹`; the second bullet would need it.

### 2.2 Composition for states in an open set

Let `G ⊆ ℝᴺ` be open, `K ⊆ G` compact, `Ū ∈ K`, and `Φ : G → ℝᵐ` smooth. Prove:

- **Composition.** For real `s ≥ 0` and `U` with `U − Ū ∈ Hˢ` and values in `K`,
  `Φ(U) − Φ(Ū) ∈ Hˢ` and `‖Φ(U) − Φ(Ū)‖_s ≤ C‖U − Ū‖_s`, with `C ≤ C(n, s, K, K̃)‖Φ‖_{C^M(K̃)}` for
  a compact neighbourhood `K̃` of `K` in `G` and `M = ⌊s⌋ + 2`.
- **Differences.** For `s > n/2` and `U, V` as above,
  `‖Φ(U) − Φ(V)‖_s ≤ c(‖U − Ū‖_s + ‖V − Ū‖_s)‖U − V‖_s` with `c` continuous and increasing,
  depending on `n, s, K, Φ`, and `‖Φ(U) − Φ(V)‖₀ ≤ C‖U − V‖₀` with `C = C(K, Φ)` for every `s ≥ 0`.
- **Time dependence.** For `s > n/2 + 1`, if `U − Ū ∈ C([0, T]; Hˢ)` with values in `K` and
  `∂ₜU ∈ C([0, T]; H^{s−1})`, then `Φ(U) − Φ(Ū) ∈ C([0, T]; Hˢ)` and
  `∂ₜΦ(U) = DΦ(U)∂ₜU ∈ C([0, T]; H^{s−1})`.
- **Dependence on `(t, x)`.** Let `Φ` be smooth on `ℝ × ℝⁿ × G` and equal to `Φ_∞(U)`, with `Φ_∞`
  smooth on `G`, for `(t, x)` outside a compact set. For `U` as in the first bullet and `|t| ≤ T`,
  `‖Φ(t, ·, U) − Φ_∞(Ū)‖_s ≤ C(1 + ‖U − Ū‖_s)`, `C = C(n, s, K, Φ, T)`.

Route: take `χ` smooth with compact support in `G`, equal to `1` on a neighbourhood of `K`, and
`Ψ(w) = χ(Ū + w)(Φ(Ū + w) − Φ(Ū))`, extended by `0`: `Ψ` is smooth on `ℝᴺ` with `Ψ(0) = 0` and
`Φ(U) − Φ(Ū) = Ψ(U − Ū)` when `U` takes values in `K`. By GeometricWaveEquations §3.4,
`‖Ψ(w)‖_s ≤ c(‖w‖_∞)‖w‖_s`, and `‖w‖_∞ ≤ diam(K ∪ {Ū})`; the dependence of the constant on
`‖Φ‖_{C^M(K̃)}` is not stated there and has its own route, the same one with the derivatives of `Ψ`
up to order `M` kept in the constants; its difference bound gives the second bullet for `s > n/2`,
and the mean value theorem for `Ψ` the `L²` bound. The third bullet follows from the second and from
§2.1 with `s − 1 > n/2`. For the fourth (own route), split
`Φ(t, x, U) − Φ_∞(Ū) = (Φ_∞(U) − Φ_∞(Ū)) + (Φ − Φ_∞)(t, x, U)`; the first term is the first bullet.
The second is supported in a ball; cut it off in `U` as above and expand it in a Fourier series in
`x` on a cube containing that ball, `χ(x)Σₖ e_k(x)Ψ_k(t, U − Ū)` with `χ` a cutoff and `e_k` the
exponentials, where every derivative of `Ψ_k` is `O(⟨k⟩^{−m})` for every `m`. The first bullet
bounds `Ψ_k(t, U − Ū) − Ψ_k(t, 0)` with a constant `O(⟨k⟩^{−m})`, multiplication by `χe_k` costs
`C⟨k⟩^{⌈s⌉}` on `Hˢ`, and `χΣₖ e_kΨ_k(t, 0)` is a fixed smooth function with compact support, so the
series converges.

*Needs:* GeometricWaveEquations §3.4; §2.1; DispersiveHarmonicAnalysis §1.2; Mathlib `ContDiffBump`
and `UnitAddTorus.mFourierCoeff`.

**Checks.**

- `N = m = 1`, `G = (0, ∞)`, `Φ(ρ) = log ρ`, `Ū = 1`, `K = [1/2, 2]`: `Φ` is singular at `0`, but
  the cutoff makes `Ψ` smooth, and `‖log U‖_s ≤ C‖U − 1‖_s` for `U` with values in `K`; no bound
  of this form holds uniformly over `U` with values in `(0, ∞)`, since `log` is unbounded near `0`.
- `Φ` linear: `Φ(U) − Φ(Ū) = DΦ(U − Ū)` and `C = |DΦ|`.

### 2.3 Mollifiers and the Bona–Smith bounds

Let `θ` be a real-valued radial Schwartz function with `θ = 1` on a neighbourhood of `0`, and `J_ε`
the Fourier multiplier with symbol `θ(εξ)`, `0 < ε ≤ 1`. Prove, for real `s` and `j ≥ 0` (own
statements; compare Bona and Smith 1975, Lemma 5, (5.3), p. 568, for integer `s ≥ 3` on `ℝ`):

- **Smoothing and approximation.** `‖J_εu‖_{s+j} ≤ Cε^{−j}‖u‖_s` and
  `‖J_εu − u‖_{s−j} ≤ Cε^j‖u‖_s`, `C = C(θ, j)`.
- **The little-o bounds.** For each `u ∈ Hˢ`, `ε^j‖J_εu‖_{s+j} → 0` (for `j > 0`) and
  `ε^{−j}‖J_εu − u‖_{s−j} → 0` as `ε → 0`, uniformly for `u` in a compact subset of `Hˢ`.
- **Structure.** `J_ε` commutes with `∂ⱼ` and `Λ^s`, is self-adjoint on `L²`, and
  `‖J_εu‖_s ≤ ‖θ‖_∞‖u‖_s`; `J_εu → u` in `Hˢ`.

Route: Fourier multipliers. For the first bullet, `⟨ξ⟩^j|θ(εξ)| ≤ Cε^{−j}`; and `1 − θ(εξ)`
vanishes for `|εξ| < c`, so `|1 − θ(εξ)|⟨ξ⟩^{−j} ≤ (1 + ‖θ‖_∞)(ε/c)^j`. For the second,
dominated convergence on the Fourier side, with the bounds of the first bullet as dominating
functions; uniformity on compact sets because the maps are uniformly bounded in `ε`. The last
bullet's convergence is Tau Ceti's
`TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto`.

*Needs:* Mathlib `TemperedDistribution.fourierMultiplierCLM` and
`MeasureTheory.tendsto_integral_of_dominated_convergence`; Tau Ceti
`TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto`.

**Checks.**

- `û` supported in `|ξ| ≤ R` and `θ = 1` on `|η| ≤ 1`: `J_εu = u` for `ε ≤ 1/R`, so both sides of
  the second bullet are eventually `0`.
- The little-o bound is not uniform on bounded sets: with `θ = 1` on `|η| ≤ c`, for `û` supported
  near `|ξ| = c/ε₀`, `‖J_{ε₀}u‖_{s+j}` is of order `ε₀^{−j}‖u‖_s`, so
  `sup_{‖u‖_s ≤ 1} ε^j‖J_εu‖_{s+j}` does not tend to `0`.

### Dependencies

IncompressibleFluids §3.3; GeometricWaveEquations §3.4; DispersiveHarmonicAnalysis §1.2; PDE
§§7.1–7.3; Tau Ceti's Kato–Ponce, tame product, algebra and mollifier estimates on Bessel potential
spaces.

## Layer 3: quasilinear symmetric hyperbolic systems in `Hˢ`

Throughout, `s > n/2 + 1` is real, the system is as in the Conventions (autonomous or compactly
perturbed) with background `Ū`, and `K ⊆ G` is compact. At integer `s` and for autonomous
systems, CompressibleEulerEquations §7.1 with `Λ = 0` has the statements of §§3.2–3.3; this layer
proves them at every real order and for compactly perturbed systems.

### 3.1 The energy estimate for the linearized system

Let `V` satisfy `V − Ū ∈ C([0, T]; Hˢ)`, `∂ₜV ∈ C([0, T]; H^{s−1})`, with values in `K`, and let
`L_V W = A⁰(V)∂ₜW + Σⱼ Aʲ(V)∂ⱼW`. For `W ∈ C([0, T]; H^{s+1}) ∩ C¹([0, T]; Hˢ)` with
`L_V W = G ∈ C([0, T]; Hˢ)`, put `E_σ(t) = ⟨A⁰(V)Λ^σW, Λ^σW⟩` for `σ ∈ {0, s}`. Prove (Majda,
(2.37)–(2.41), pp. 41–42, proved as (2.53)–(2.57), pp. 47–48, at integer order; own route at real
order):

- **Equivalence.** `c‖W‖_σ² ≤ E_σ ≤ C‖W‖_σ²`, with `c, C` depending only on `K`.
- **The energy inequality.** `E_s′ ≤ C(‖∂V‖_∞E_s + (‖V − Ū‖_s(‖∇W‖_∞ + ‖G‖_∞) + ‖G‖_s)E_s^{1/2})`,
  with `C` depending only on `K` and `s`.
- **The `L²` inequality.** `E_0′ ≤ C(‖∂V‖_∞E_0 + ‖G‖₀E_0^{1/2})`, `C = C(K)`.
- **Compactly perturbed systems.** The same, with `‖∂V‖_∞` replaced by `1 + ‖∂V‖_∞` and `‖V − Ū‖_s`
  by `1 + ‖V − Ū‖_s` and `C` depending also on the system's coefficients on `[0, T] × ℝⁿ × K`.

Route: multiply the equation by `A⁰(V)^{−1}`, apply `Λ^s`, and pair with `A⁰(V)Λ^sW`. The terms
`⟨A⁰(V)Λ^sW, A⁰(V)^{−1}Aʲ(V)∂ⱼΛ^sW⟩` are, by the symmetry of `Aʲ`, half the integral of
`−∂ⱼ(Aʲ(V))` against `Λ^sW ⊗ Λ^sW`, bounded by `C‖∇V‖_∞E_s`; `∂ₜA⁰(V)` gives `C‖∂ₜV‖_∞E_s`.
The commutators `[Λ^s, A⁰(V)^{−1}Aʲ(V)]∂ⱼW` are bounded by §2.1's second bullet, with the
coefficient's distance to its value at `Ū` bounded in `Hˢ` by §2.2; the source `Λ^s(A⁰(V)^{−1}G)` is
bounded by §2.1's product bullet, which is where `‖V − Ū‖_s‖G‖_∞` enters. The `L²` inequality is the
case without `Λ^s`, CompressibleEulerEquations §5.1's energy identity; that roadmap's §5.3 is the
integer-order form of this section.

*Needs:* §2.1 (products and commutators), §2.2; CompressibleEulerEquations §5.1.

**Checks.**

- `Aʲ` constant and `A⁰ = I`: the commutators vanish, `∂V` does not enter, and
  `E_s′ ≤ 2‖G‖_sE_s^{1/2}`: the free equation conserves `‖W‖_s`.
- `n = N = 1`, Burgers' system `A⁰ = 1`, `A¹(V) = V`: `E_0′ = ∫ (∂ₓV)W² + 2∫GW`, so the constant
  `C = 1` serves in the `L²` inequality.

### 3.2 Local existence and uniqueness

Prove (`localWellPosedness`; own route at real order; at integer order Kato 1975a, Theorem II,
p. 195, with a time common to a neighbourhood of the data, Majda, Theorem 2.1, p. 30, and Taylor,
*Partial Differential Equations* III, Chapter 16, Theorem 1.2 and Proposition 1.3, pp. 416–419, on
`𝕋ⁿ` with `A⁰ = I`; compare Benzoni-Gavage and Serre, Theorem 10.1, p. 293, stated at real `s` and
proved for integers): for every `M` there are `T > 0` and `R`, depending only on
`M`, `K`, `s` and the system, such that every continuous datum `U₀` with values in `K` and
`‖U₀ − Ū‖_s ≤ M` has a classical solution `U` on `[0, T] × ℝⁿ` with `‖U(t) − Ū‖_s ≤ R`, `U − Ū`
weakly continuous into `Hˢ` and in `C([0, T]; H^{s″})` for every `s″ < s`, and values in a compact
set `K′ ⊆ G` depending only on `M`, `K`, `s` and the system. It is the only classical solution on
`[0, T) × ℝⁿ` with these data. By §3.3 it is an `Hˢ` solution.

- **Persistence.** If moreover `U₀ − Ū ∈ H^{s′}` with `s′ > s`, then `U − Ū` is bounded in `H^{s′}`
  on the same interval.
- **Domains of dependence.** The solution is a classical solution in the sense of
  CompressibleEulerEquations §6.2, so its values on the domain of dependence of a set of data
  depend only on the data there.

Route: Majda's iteration with mollified data (CompressibleEulerEquations §7.1 at integer order).
Put `U⁰ = Ū + J_{ε₀}(U₀ − Ū)` constant in time and let `Uᵏ⁺¹` solve the linear system
`L_{Uᵏ}Uᵏ⁺¹ = F(Uᵏ)` with data `Ū + J_{εₖ}(U₀ − Ū)`, `εₖ = 2^{−k}ε₀`, whose values lie within
`Cε₀M` of `K` by §2.3 and the embedding into `C_b`: its coefficients are smooth with bounded
derivatives, so LinearHyperbolicCauchyProblems §6.4 gives `Uᵏ⁺¹ − Ū ∈ C([0, T]; H^{s+1})`. The
energy inequality of §3.1 and §2.3's bound `‖J_ε(U₀ − Ū)‖_s ≤ ‖θ‖_∞‖U₀ − Ū‖_s` give a bound `R` on
`[0, T]` for all `k`, with values in `K′`; the `L²` inequality makes the iteration contract in
`C([0, T]; L²)`, so `Uᵏ` converges in `C([0, T]; H^{s′′})` for `s′′ < s` by interpolation, weakly in
`Hˢ` at each time. The limit is bounded in `Hˢ`, weakly continuous into `Hˢ` and in
`C([0, T]; H^{s″})` for some `s″ > n/2 + 1`, so it is a classical solution by the embedding of
IncompressibleFluids §3.3; continuity into `Hˢ` is §3.3's Bona–Smith argument. Uniqueness among
classical solutions is CompressibleEulerEquations §6.2 applied on `[0, T) × ℝⁿ`, to the autonomous
form of the Conventions for a compactly perturbed system. Persistence: §3.1 at order `s′` is linear
in `‖U − Ū‖_{s′}` given the `Hˢ` bound, so Grönwall's inequality bounds it on `[0, T]`.

*Needs:* §§2.2–2.3, §3.1; LinearHyperbolicCauchyProblems §6.4; CompressibleEulerEquations §6.2 and
§7.1; IncompressibleFluids §3.3 (the embeddings into `C_b` and `C¹_b`); Tau Ceti `QuasilinearSystem`
and `QuasilinearSystem.IsClassicalSolution`; Mathlib `norm_le_gronwallBound_of_norm_deriv_right_le`.

**Checks.**

- Burgers' equation `∂ₜu + u∂ₓu = 0` (`n = N = 1`, `G = ℝ`, `Ū = 0`) with `u₀ = −a sin(kx)`,
  `0 < a ≤ 1`, multiplied by a cutoff equal to `1` on `[−π/k, π/k]`: near `x = 0` the solution is
  the implicit `u = −a sin(k(x − tu))`, with
  `∂ₓu = −ka cos(k(x − tu))/(1 − tka cos(k(x − tu)))`, unbounded at `x = 0` as `t → 1/(ka)`. The
  values stay in `K = [−1, 1]` while `‖u₀‖_s` grows like `k^s`, so `T ≤ 1/(ka)` and no `T`
  depending only on `K` serves for all `M`.
- The theorem includes CompressibleEulerEquations §7.1 for `Λ = 0` at integer `s`: same data, same
  uniqueness class.

### 3.3 Continuous dependence and continuation

Prove (own route at real order; compare Kato 1975a, Theorem III, pp. 195–196, whose `Hˢ`
continuity needs Kato's (4.11); Majda, Theorem 2.1(b), p. 35, and Corollary 2, p. 47, which needs
`∂U` bounded rather than integrable in `t`; Bona and Smith 1975, Theorem 4, p. 579, for the method):

- **Continuity into `Hˢ` and continuous dependence** (`tendsto_of_tendsto_data`). In §3.2,
  `U − Ū ∈ C([0, T]; Hˢ)` and
  `∂ₜU ∈ C([0, T]; H^{s−1})`; under the persistence hypothesis `U − Ū ∈ C([0, T]; H^{s′})`; and if
  `U₀ⁿ → U₀` in the sense `U₀ⁿ − U₀ → 0` in `Hˢ`, with values in `K` and norms at most `M`, then the
  solutions converge in `C([0, T]; Hˢ)`.
- **Continuation** (`exists_extension_of_integral_lt_top`). Let `U` be an `Hˢ` solution on
  `[0, T₁)` with values in a compact `K₁ ⊆ G` and `∫₀^{T₁}‖∇U(t)‖_∞ dt < ∞`. Then `U` extends to an
  `Hˢ` solution on `[0, T₂]` for some `T₂ > T₁`. Equivalently, at a finite maximal time either
  `∫‖∇U‖_∞ = ∞` or the closure of the range of `U` is not a compact subset of `G`.

Route: the Bona–Smith argument. For the data `J_εU₀` the solutions `U^ε` exist on the common
interval `[0, T]` and satisfy `‖U^ε − Ū‖_{s+1} ≤ Cε^{−1}` and `‖U^ε − U^{ε′}‖₀ = o(ε^s)` for
`ε′ < ε`, by §3.1 and §2.3's little-o bounds. The energy inequality at order `s` for
`U^ε − U^{ε′}` then gives `sup_t‖U^ε − U^{ε′}‖_s → 0` as `ε → 0`, uniformly for data in a compact
subset of the ball, so `U^ε` is Cauchy in `C([0, T]; Hˢ)`; the limit is `U`. Continuous dependence
follows by §1.3's second statement, with `U₀ⁿ` approximated by `J_εU₀ⁿ`. Continuation: the
equation gives `‖∂ₜU‖_∞ ≤ C(K₁)(‖∇U‖_∞ + 1)`, the energy inequality at order `s` with `V = W = U`
is linear in `E_s` with the integrable factor `C(1 + ‖∇U‖_∞)`, so `‖U(t) − Ū‖_s` stays bounded,
and §3.2 restarted near `T₁` with `K = K₁` extends the solution (the restart time depends only on
the bound).

*Needs:* §1.3, §2.3, §§3.1–3.2; Mathlib `norm_le_gronwallBound_of_norm_deriv_right_le`.

**Checks.**

- Burgers' data of §3.2's Check with `k = 1` and the cutoff `χ = cos φ`, `φ` smooth, `0` on
  `[−π, π]`, equal to `π/2` for large `|x|` and with `|φ′| ≤ 1`: then
  `−u₀′ = a(cos x cos φ − φ′ sin x sin φ) ≤ a`, with equality at `x = 0`, so the breakdown time is
  `1/a`, and there `∫‖∂ₓu‖_∞` diverges, since `|∂ₓu(t, 0)| = a/(1 − ta)` and
  `∫₀^{1/a} a/(1 − ta) dt = ∞`.
- The compactness clause is needed: for `∂ₜu = u²` (`n = N = 1`, `A¹ = 0`, `G = (−1, 1)`,
  `Ū = 0`) and `u₀ = χ/2` with `χ` a cutoff, `0 ≤ χ ≤ 1`, the solution `u = χ/(2 − tχ)` has
  `|∂ₓu| ≤ 2‖χ′‖_∞` on `[0, 1)`, so `∫₀¹‖∂ₓu‖_∞ < ∞`, but `u → 1 ∉ G` as `t → 1` where `χ = 1`.

### 3.4 The data-to-solution map is not uniformly continuous

Prove (`not_uniformContinuous`; own route; compare Kato 1975a, Example 5.2, p. 203, where for
Burgers the map is not Hölder continuous): for the system `∂ₜu + v∂ₓu = 0`, `∂ₜv = 0`
(`n = 1`, `N = 2`, `A⁰ = I`, `A¹(u, v) = diag(v, 0)`, `F = 0`, `G = ℝ²`, `Ū = 0`) and every
`s > 3/2`, the data-to-solution map of §3.2 at `t = 1` is not uniformly continuous on any ball
about `0` in `Hˢ`.

Route: exact solutions. Let `χ, χ̃` be smooth, `supp χ ⊆ [−1, 1]`, `χ̃ = 1` on `[−2, 2]` with
compact support, `δ > 0`, and for `λ ≥ 1` put `u₀ = δλ^{−s}χ(x)cos(λx)` and
`v₀^± = ±λ^{−1}χ̃`. For `|t| ≤ λ` the functions `u^±(t, x) = u₀(x ∓ λ^{−1}t)`, `v^± = v₀^±` solve
the system, because `χ̃ = 1` on the support of `u^±(t)`. The data differ by
`‖v₀⁺ − v₀⁻‖_s = 2λ^{−1}‖χ̃‖_s → 0`, and for any `ρ > 0` they lie in the ball of radius `ρ` about
`0` when `δ` is small and `λ` large, since `‖u₀‖_s → δc_s‖χ‖₂` with the constant `c_s` below. At
`t = 1`, `u⁺ − u⁻ = u₀(x − λ^{−1}) − u₀(x + λ^{−1})`, which is `2δλ^{−s}χ(x)sin(1)sin(λx)` plus
a term of `Hˢ` norm `O(δλ^{−1})`, so its `Hˢ` norm tends to `2δ|sin 1|·c_s‖χ‖₂` with `c_s > 0` fixed
by the Fourier normalization (`c_s = (2π)^{−s}/√2` for Mathlib's). By uniqueness (§3.2) these are
the solutions of the theorem.

*Needs:* §3.2; Mathlib `BesselPotentialSpace`.

**Checks.**

- The phase: `cos(λ(x − λ^{−1})) − cos(λ(x + λ^{−1})) = 2 sin(λx)sin(1)`.
- The norm: for `f_λ = λ^{−s}χ(x)sin(λx)`, `f̂_λ` concentrates at `|ξ| = λ/2π`, where the weight
  `⟨ξ⟩^s` is `(λ/2π)^s(1 + o(1))`, so `‖f_λ‖_s → (2π)^{−s}‖χ‖₂/√2`.
- Without the factor `λ^{−1}` in `v₀`, the data would not converge; without `λ^{−s}` in `u₀`, they
  would not stay bounded in `Hˢ`.

### 3.5 Weak–strong uniqueness and the lifespan of small solutions

Prove:

- **Weak–strong uniqueness** (HyperbolicSystemsOfConservationLaws §1.4). For a system of
  conservation laws `∂ₜu + Σⱼ ∂ⱼfⱼ(u) = 0` with a strictly convex entropy, written as a
  quasilinear symmetric hyperbolic system by HyperbolicSystemsOfConservationLaws §1.2, a bounded
  weak solution with the same data, admissible for that entropy, coincides almost everywhere with
  the `Hˢ` solution of §3.2 on its interval, provided both take values in one compact convex set `K`
  of states.
- **The lifespan of small solutions** (own route). For an autonomous system with `F = 0` and a
  compact neighbourhood `K′` of `Ū` in `G`, there are `c, ε₀ > 0` such that data with
  `‖U₀ − Ū‖_s = ε ≤ ε₀` have an `Hˢ` solution on `[0, c/ε]` with values in `K′`.

Route: the first is HyperbolicSystemsOfConservationLaws §1.4's stability on cones, with `ū` the
`Hˢ` solution, which is `C¹` with `|∇ū|` bounded on `[0, T] × ℝⁿ` by §3.2 and
IncompressibleFluids §3.3. For the second, §3.1 with `V = U`, `W = U − Ū` and `G = 0`, applied to
the solutions with mollified data and passed to the limit by §3.3, gives `E_s′ ≤ CE_s^{3/2}` while
values stay in `K′`, since `‖∂U‖_∞ ≤ C‖U − Ū‖_s` when `F = 0`; so `E_s(t) ≤ 4E_s(0)` for `t ≤ c/ε`,
and `‖U − Ū‖_∞ ≤ C‖U − Ū‖_s` keeps the values in `K′` for `ε₀` small; §3.3's continuation applies up
to `c/ε`.

*Needs:* §§3.1–3.3; HyperbolicSystemsOfConservationLaws §1.2 and §1.4; IncompressibleFluids §3.3.

**Checks.**

- Burgers' equation with `u₀ = εφ`, `φ ∈ C_c^∞`, `min φ′ = −1`: the classical solution exists
  exactly up to `t = 1/ε`, so the lifespan `c/ε` has the right order.
- The bound is a lower bound: for `∂ₜu + u²∂ₓu = 0` (`A¹(u) = u²`) and `u₀ = εφ`, the
  characteristic speeds `u₀²` have `∂ₓ(u₀²) = 2ε²φφ′`, so the classical solution lives until
  `1/max(−2ε²φφ′)`, of order `ε^{−2}`.

### Dependencies

Layers 1 and 2; LinearHyperbolicCauchyProblems §6.4; CompressibleEulerEquations §§5.1, 6.2 and 7.1;
HyperbolicSystemsOfConservationLaws §1.2 and §1.4; IncompressibleFluids §3.3; Tau Ceti's
quasilinear systems.

## Layer 4: the low Mach number limit

Throughout, `s > n/2 + 1` and `0 < ε ≤ 1`. The parameter `ε` is the Mach number: the ratio of the
fluid speed to the speed of sound.

### 4.1 Singular symmetric systems

Consider `A⁰(εU)∂ₜU + Σⱼ (Aʲ(ε, U) + ε^{−1}Cʲ)∂ⱼU = 0` for `U` with values in `ℝᴺ`, where `A⁰` is
smooth and positive definite on a neighbourhood `G₀` of `0`, the `Aʲ(ε, U)` are smooth and symmetric
on `{(ε, U) ∈ [0, 1] × ℝᴺ : εU ∈ G₀}`, and the `Cʲ` are constant symmetric matrices. Prove
(Majda, Theorem 2.3, pp. 56–57, through the structure (2.87)–(2.89), p. 57, and Lemma 2.4, p. 58,
at integer `s`; own route at real order): for every `M` there are `T, R > 0` and `ε₀ ∈ (0, 1]`
such that for every `ε ≤ ε₀` and every `U₀ ∈ Hˢ` with `‖U₀‖_s ≤ M` the `Hˢ` solution `U^ε` of §3.2
exists on `[0, T]` with `‖U^ε(t)‖_s ≤ R`. `T`, `R` and `ε₀` depend on `M` and the coefficients, not
on `ε`.

Route: §3.1's energy computation, with two cancellations. The large term contributes
`ε^{−1}⟨Λ^sU, Cʲ∂ⱼΛ^sU⟩ = 0`, since `Cʲ∂ⱼ` is skew-adjoint. Its commutator
`ε^{−1}[Λ^s, A⁰(εU)^{−1}]Cʲ∂ⱼU` is bounded by `ε^{−1}` times §2.1 applied to
`A⁰(εU)^{−1} − A⁰(0)^{−1}`, whose `Hˢ` norm and gradient are `O(ε)` by §2.2. And
`∂ₜA⁰(εU) = DA⁰(εU)ε∂ₜU`, where `ε∂ₜU = −A⁰(εU)^{−1}(εAʲ∂ⱼU + Cʲ∂ⱼU)` is bounded in `L^∞` by
`C‖U‖_s`. So `E_s′ ≤ C(E_s)E_s` with `C` independent of `ε`, and §3.3's continuation keeps the
solution on the interval where the comparison ODE is bounded; `ε₀` keeps `εU` in a compact subset of
`G₀`.

*Needs:* §§2.1–2.2, §§3.1–3.3.

**Checks.**

- `A⁰ = I`, `Aʲ = 0`: the solution is `e^{−tε^{−1}Σⱼ Cʲ∂ⱼ}U₀`, and `‖U(t)‖_s = ‖U₀‖_s` for all `ε`.
- The argument needs `A⁰` to depend on `εU`, not on `U`: with `A⁰(U)`, the term `∂ₜA⁰(U)` is of
  order `ε^{−1}`, and the energy inequality has no uniform constant.

### 4.2 The isentropic Euler equations at low Mach number

Let `p` be a barotropic pressure law on an open interval `I` (Tau Ceti
`BarotropicEquationOfState`), `ρ̄ ∈ I`, `c(ρ) = p′(ρ)^{1/2}`, `c̄ = c(ρ̄)`, and
`g(ρ) = ∫_{ρ̄}^{ρ} c(r)/r dr`. The Euler equations at Mach number `ε`,
`∂ₜρ + div(ρv) = 0` and `∂ₜv + v·∇v + ε^{−2}ρ^{−1}∇p(ρ) = 0`, become, for `q = g(ρ)/ε`,

`∂ₜq + v·∇q + ε^{−1}c div v = 0`, `∂ₜv + v·∇v + ε^{−1}c∇q = 0`, `c = c(g^{−1}(εq))`.

Prove (Majda, Theorem 2.3, pp. 56–57, for `p = Aρ^γ` at integer order; own statements for a
general barotropic law and at real order):

- **The symmetric form.** Multiplied by `c̄/c`, the system is of the form of §4.1 with `U = (q, v)`,
  `A⁰(εU) = (c̄/c)I`, `Aʲ(ε, U) = (c̄/c)vⱼI` and `Cʲ = c̄(e₀ ⊗ eⱼ + eⱼ ⊗ e₀)`, where `e₀` is the
  `q` direction; its classical solutions with `ρ ∈ I` are those of the Euler equations.
- **Uniform existence.** Data `(ρ₀^ε, v₀^ε)` with `‖(q₀^ε, v₀^ε)‖_s ≤ M` have solutions on an
  interval `[0, T]` independent of `ε ≤ ε₀`, with `‖(q^ε, v^ε)(t)‖_s ≤ R`; in particular
  `‖ρ^ε − ρ̄‖_s ≤ Cε`.

Route: `∂ₜg + v·∇g = −c div v` by the mass equation and `g′ = c/ρ`; and
`ρ^{−1}∇p = c²ρ^{−1}∇ρ = c∇g`. The coefficient `c̄/c(g^{−1}(εq))` is smooth near `εq = 0` and
equals `1` there. §4.1 applies, with the `Aʲ` depending on `ε` through `εq` only.

*Needs:* §2.2, §4.1; CompressibleEulerEquations §1.2 (the barotropic Euler equations); Tau Ceti
`BarotropicEquationOfState`.

**Checks.**

- The polytropic law `p = κρ^γ`: `c = (κγ)^{1/2}ρ^{(γ−1)/2}` and `g = 2(c − c̄)/(γ − 1)`, so
  `εq = 2(c − c̄)/(γ − 1)`: the variable of §6.1 shifted by its background value.
- `Cʲ` has eigenvalues `±c̄` and `0`, the latter with multiplicity `n − 1`: the sound speed in the
  scaled units is `c̄/ε`.

### 4.3 Well-prepared data: the incompressible limit

Let `n ≥ 2`. Prove (`tendsto_incompressible`; own statement at real order; compare Majda,
Theorem 2.4, pp. 60–61, whose data are `v₀ + εv₀¹` with `div v₀ = 0` and pressure `p̄ + ε²p₀¹`,
for `p = Aρ^γ` at integer order, and Klainerman and Majda 1981, Theorem 1, p. 485, on `𝕋ⁿ`): if
in §4.2 moreover
`‖div v₀^ε‖_{s−1} + ‖∇q₀^ε‖_{s−1} ≤ Cε` and `v₀^ε → v₀` in `Hˢ`, then

- `∂ₜ(q^ε, v^ε)` is bounded in `C([0, T]; H^{s−1})` uniformly in `ε`, and `‖∇q^ε‖_{s−1} ≤ Cε`;
- `div v₀ = 0`, the solution `v` of the incompressible Euler equations of IncompressibleFluids §6.3
  with data `v₀` exists on `[0, T]`, and `v^ε → v` uniformly on `[0, T] × B` with first
  derivatives, for every ball `B`, and weakly in `Hˢ` at each time;
- `‖∇ρ^ε‖_{s−1} = O(ε²)` on `[0, T]`, and `ε^{−2}∇p(ρ^ε)` converges weakly to `ρ̄∇π`, where `π` is
  the pressure of `v`.

Route: `V = ∂ₜU` solves the differentiated system, whose `H^{s−1}` energy inequality is that of §4.1
with `V` in place of `U`, the singular commutator `ε^{−1}[Λ^{s−1}, A⁰(εU)^{−1}]Cʲ∂ⱼV` being bounded
by §2.1's third bullet with `σ = s − 1 > n/2` and `Ã = A⁰(εU)^{−1} − A⁰(0)^{−1}`, whose `Hˢ` norm is
`O(ε)` by §2.2; the preparation makes `ε^{−1}Cʲ∂ⱼU₀` bounded in `H^{s−1}`, so `‖V(0)‖_{s−1} ≤ C`.
The momentum equation then gives `ε^{−1}c∇q = −∂ₜv − v·∇v = O(1)`. By Aubin–Lions compactness
(IncompressibleFluids §3.4) and Tau Ceti's compact embedding of `Hˢ` into `C¹` on compact sets, a
subsequence converges. Apply the Leray projection `ℙ` (IncompressibleFluids §1.2) to the momentum
equation: `ε^{−1}c̄∇q` is a gradient, and `ε^{−1}(c − c̄)∇q = O(ε)`. So the limit solves
`∂ₜv + ℙ(v·∇v) = 0`, `div v = 0`, and by uniqueness in IncompressibleFluids §6.3 the whole family
converges. For the density, `∇g(ρ^ε) = ε∇q^ε` with `‖∇q^ε‖_{s−1} = O(ε)`, and
`ε^{−2}∇p(ρ^ε) = ε^{−1}ρ^εc∇q^ε = −ρ^ε(∂ₜv^ε + v^ε·∇v^ε)`.

*Needs:* §§2.1–2.2, §§4.1–4.2; IncompressibleFluids §1.2, §3.4 and §6.3; Tau Ceti
`isCompactOperator_smulLeftContDiffMapSupportedIn` and `IsEulerHsSolution`.

**Checks.**

- Data `q₀ = 0` and `div v₀ = 0`: the preparation holds with `C = 0`, and `∂ₜv(0) = −v₀·∇v₀`.
- Data `q₀ = φ ≠ 0` fixed, `v₀ = 0`: `∂ₜv(0) = −ε^{−1}c(g^{−1}(εφ))∇φ`, unbounded as `ε → 0`; the
  first bullet needs the preparation.

### 4.4 General data on `ℝ³`: dispersion of sound waves

Let `n = 3` and `s > 5/2`. Prove (own route; compare Ukai 1986, Theorem 1.2, p. 324, for `n ≥ 3`,
`p = ρ^γ` and data not depending on `ε`, with `(q^ε, v^ε) → (0, v)` uniformly on `[δ, T] × B` for
`δ > 0`): if in §4.2 the data satisfy only
`‖(q₀^ε, v₀^ε)‖_s ≤ M` and `v₀^ε → v₀` in `Hˢ`, then on the interval `[0, T]` of §4.2

- the acoustic part tends to `0`: `‖q^ε‖_{L⁴((0,T)×ℝ³)} + ‖ℚv^ε‖_{L⁴((0,T)×ℝ³)} ≤ Cε^{1/4}`,
  where `ℚ = I − ℙ`;
- `ℙv^ε → v` uniformly on `[0, T] × B` with first derivatives, for every ball `B`, where `v` is the
  solution of the incompressible Euler equations of IncompressibleFluids §6.3 with data `ℙv₀`,
  which exists on `[0, T]`.

Route: the acoustic part `(q, ℚv)` solves `∂ₜ(q, ℚv) + ε^{−1}c̄(div ℚv, ∇q) = (f, h)` with
`(f, h)` bounded in `C([0, T]; H^{s−1})` by §4.2. The group of `ε^{−1}c̄(div, ∇)` on
`L² × ∇Ḣ¹` is made of the half-wave groups `e^{±iε^{−1}c̄t|D|}` composed with Riesz transforms.
The Strichartz estimate of PDE §8.3 in `d = 3` with the exponent pair `(4, 4)` and `s(4, 4) = 1/2`,
rescaled by `τ = c̄t/ε`, gives
`‖e^{±iε^{−1}c̄t|D|}f‖_{L⁴((0,T)×ℝ³)} ≤ C(ε/c̄)^{1/4}‖f‖_{Ḃ^{1/2}_{2,1}}`, and Duhamel's formula
extends the bound to the forcing, since `s − 1 > 1/2`. For the second bullet,
`∂ₜℙv^ε = −ℙ(v^ε·∇v^ε) − ℙ(ε^{−1}(c − c̄)∇q^ε)` is bounded in `C([0, T]; H^{s−1})`, so a subsequence
converges as in §4.3. In the limit, the terms of `v^ε·∇v^ε` containing `ℚv^ε` tend to `0` in
distributions by the first bullet, and `ε^{−1}(c − c̄)∇q = c₁q∇q + O(ε) = ∇(c₁q²/2) + O(ε)` with
`c₁ = d(c ∘ g^{−1})/dg` at `0` is a gradient up to `O(ε)`. The limit solves the incompressible Euler
equations with data `ℙv₀`, and uniqueness gives convergence of the whole family.

*Needs:* §4.2, §4.3; PDE §2.3 (the Riesz transforms on `L⁴`) and §8.3; IncompressibleFluids §1.2 and
§6.3.

**Checks.**

- The linear acoustic system with data `(φ, 0)`: `q(t) = cos(ε^{−1}c̄t|D|)φ` keeps
  `‖q(t)‖₂² + ‖ℚv(t)‖₂² = ‖φ‖₂²`, so the acoustic part does not tend to `0` in `L²`; it tends to `0`
  in `L⁴((0, T) × ℝ³)`, by dispersion.
- On a torus there is no dispersion: `φ = cos x₁` gives `q(t) = cos(ε^{−1}c̄t)cos x₁`, whose
  `L⁴((0, T) × 𝕋³)` norm does not tend to `0`; periodic carriers are out of scope.
- The exponent: `(4, 4)` is wave-admissible in `d = 3`, `1/4 + 2/8 = 1/2 = (d − 1)/4`, and the
  rescaling `t = ετ/c̄` multiplies the `L⁴_t` norm by `(ε/c̄)^{1/4}`.

### Dependencies

Layers 2 and 3; CompressibleEulerEquations §1.2; IncompressibleFluids Layers 1 and 6 and §3.4; PDE
§2.3 and §8.3; Tau Ceti's barotropic equations of state.

## Layer 5: symmetrizable systems

Throughout, `s > n/2 + 1` and Layer 3's statements are applied on `ℝⁿ`.

### 5.1 Symmetrizers and conservation laws with a convex entropy

A system `∂ₜU + Σⱼ Bʲ(U)∂ⱼU = F(U)` with smooth `Bʲ`, `F` on an open `G ⊆ ℝᴺ` is *Friedrichs
symmetrizable* when there is a smooth `S : G → ℝ^{N×N}` with `S(U)` symmetric positive definite and
every `S(U)Bʲ(U)` symmetric. Prove:

- **Reduction.** `(A⁰, Aʲ, F̃) = (S, SBʲ, SF)` is a quasilinear symmetric hyperbolic system with the
  same classical solutions, so §§3.2–3.5 hold for the symmetrizable system; the solutions do not
  depend on the choice of `S`.
- **Convex entropies.** For conservation laws `∂ₜu + Σⱼ ∂ⱼfⱼ(u) = 0` with a smooth strictly convex
  entropy `η`, HyperbolicSystemsOfConservationLaws §1.2 gives the symmetrizer `S = D²η`. So
  every such system is locally well-posed in `Hˢ` on `ℝⁿ` around every constant state, with §3.3's
  continuation criterion and §3.5's weak–strong uniqueness among entropy solutions.
- **Entropy variables.** On a convex set of states, in the entropy variables `w = ∇η(u)` of
  HyperbolicSystemsOfConservationLaws §1.2 the system is symmetric with `A⁰ = D²η*(w)`; the two
  local theories correspond through `u ↦ ∇η(u)` by §2.2.

Route: the first bullet multiplies the system by `S(U)`, which is invertible; uniqueness in §3.2
makes the solution independent of `S`. The second and third apply the first with the symmetrizers
of HyperbolicSystemsOfConservationLaws §1.2.

*Needs:* §2.2, Layer 3; HyperbolicSystemsOfConservationLaws §§1.1–1.2 and §1.4.

**Checks.**

- Shallow water (`n = 1`, `u = (h, m)`, `f = (m, m²/h + gh²/2)`, `g = 1`) at `(h, v) = (1, 0)`: with
  the entropy `η = m²/(2h) + gh²/2` of HyperbolicSystemsOfConservationLaws §1.1, `D²η = I` there,
  and `D²η Df` has rows `(0, 1)` and `(1, 0)`: it is symmetric with eigenvalues `±1 = ±(gh)^{1/2}`.
- A weakly hyperbolic system has no symmetrizer: let `B¹` have rows `(0, 1)` and `(0, 0)`, and `S`
  rows `(a, b)` and `(b, d)`. Then `SB¹` has rows `(0, a)` and `(0, b)`, symmetric only if `a = 0`,
  and then `S` is not positive definite.

### 5.2 The Euler equations at real order

Prove (`euler_localWellPosedness`; at integer order Majda, Theorem 2.1, p. 30, with the symmetrizer
(1.18), p. 9; continuous dependence and the integral criterion are own): CompressibleEulerEquations
§7.2 holds for `Λ = 0` at
every real `s > n/2 + 1`, for the barotropic and the full system with an equation of state
(Tau Ceti `BarotropicEquationOfState`, `EquationOfState`; the entropy is written `S`, since `s` is
the order): local existence on a time depending only on the background, the compact set of
admissible density–entropy pairs and the bound `M`, a positive lower bound on the density by half
the infimum of the initial density, uniqueness among classical solutions
(`EquationOfState.IsSolution`), continuous dependence in `C([0, T]; Hˢ)`, and the continuation
criterion `∫‖∇(ρ, v, S)‖_∞ dt < ∞` with the range of `(ρ, S)` in a compact set of admissible pairs.

Route: Layer 3 applied to the symmetrizers of CompressibleEulerEquations §2.2, with
CompressibleEulerEquations §1.3's equivalence of classical solutions, exactly as that roadmap's §7.2
applies its §7.1. The shallow water equations are the barotropic system with `p(h) = gh²/2`.

*Needs:* §§3.2–3.3; CompressibleEulerEquations §1.3, §2.2 and §7.2; Tau Ceti
`BarotropicEquationOfState`, `EquationOfState` and `EquationOfState.IsSolution`.

**Checks.**

- The polytropic law `p = κρ^γ` (Tau Ceti `BarotropicEquationOfState.polytropic`): the barotropic
  symmetrizer `diag(c²/ρ², 1, …, 1)` of CompressibleEulerEquations §2.2 has
  `c²/ρ² = κγρ^{γ−3}`, which tends to `∞` as `ρ → 0` when `γ < 3`; the theorem needs density bounded
  below, and Layer 6 changes the unknown to reach vacuum.
- `s = 3` and `n = 3`: the theorem is CompressibleEulerEquations §7.2 for `Λ = 0`, `k = 3`.

### 5.3 Ideal magnetohydrodynamics

Let `n = 3`, and let `𝒪` be the open set of admissible density–entropy pairs of an equation of
state. The ideal magnetohydrodynamics (MHD) equations for `(ρ, v, B, S)`, in units where the
magnetic permeability is `1`, are `∂ₜρ + div(ρv) = 0`, `ρ(∂ₜv + v·∇v) + ∇P(ρ, S) = (curl B) × B`,
`∂ₜB = curl(v × B)`, `∂ₜS + v·∇S = 0`, with the constraint `div B = 0`. Prove (own route):

- **The symmetrizable form.** The system obtained by replacing `∂ₜB = curl(v × B)` with
  `∂ₜB + (v·∇)B − (B·∇)v + B div v = 0`, which differs from it by `v div B`, is symmetric hyperbolic
  on `{(ρ, v, B, S) : (ρ, S) ∈ 𝒪}` with the full Euler symmetrizer of CompressibleEulerEquations
  §2.2 on `(ρ, v, S)` and the identity on `B`.
- **Propagation of the constraint.** For an `Hˢ` solution of the modified system,
  `∂ₜ div B + div(v div B) = 0`, so `div B = 0` at `t = 0` implies `div B = 0` on `[0, T]`, and the
  solution solves the MHD equations.
- **Local well-posedness.** For data with `div B₀ = 0`, `(ρ₀, S₀)` in a compact subset of `𝒪` and
  `(ρ₀, v₀, B₀, S₀)` minus a constant state in `Hˢ`, `s > 5/2`, the MHD equations have a unique
  classical solution on a time depending on the bound and the compact set, with the continuation
  criterion of §3.3.

Route: `(curl B) × B = (B·∇)B − ∇(|B|²/2)` holds identically, so the momentum equation in the
material form of CompressibleEulerEquations §2.2, divided by `ρ`, gains the term
`ρ^{−1}((∇B)ᵀB − (B·∇)B)`, whose `∂ⱼB` coefficient is `ρ^{−1}Mʲ` with
`(Mʲ)_{ik} = B_kδ_{ij} − B_jδ_{ik}`. The symmetrizer's `v` block `ρI` turns it into `Mʲ`, and the
`∂ⱼv` coefficient of the modified induction equation is `(Nʲ)_{ik} = B_iδ_{jk} − B_jδ_{ik}`, which
is `(Mʲ)_{ki}`; the `B` block of the `j`-th coefficient is `vⱼI`. So the coupling is symmetric, and
the rest is CompressibleEulerEquations §2.2.
The identity `curl(v × B) = v div B − B div v + (B·∇)v − (v·∇)B` gives the modified equation as
`∂ₜB = curl(v × B) − v div B`; taking the divergence gives the transport equation for `div B`,
whose `L²` energy identity, justified with the mollifiers of §2.3, gives uniqueness of the zero
solution. Local well-posedness is Layer 3 for the modified system; uniqueness for the MHD
equations holds because each of their classical solutions with `div B = 0` solves the modified
system.

*Needs:* §2.3, §§3.2–3.3; CompressibleEulerEquations §2.2; Mathlib
`norm_le_gronwallBound_of_norm_deriv_right_le`.

**Checks.**

- `B = 0`: the system is the full Euler system of §5.2.
- Alfvén waves: at `ρ = 1`, `v = 0`, `B = (b, 0, 0)`, perturbations `v = (0, v₂(t, x₁), 0)`,
  `B = (b, B₂(t, x₁), 0)` solve the system linearized at this state when `∂ₜv₂ = b∂₁B₂` and
  `∂ₜB₂ = b∂₁v₂`: waves of speed `|b|`, the Alfvén speed `|B|ρ^{−1/2}`.
- Without the modification the weight above fails: the term `−v div B` makes the `B` block of the
  `j`-th coefficient `vⱼδ_{ik} − vᵢδ_{jk}` (row `i`, column `k`), which is not symmetric when
  `v ≠ 0`; at `v = (1, 0, 0)`, `j = 2` its entry `(1, 2)` is `−1` and its entry `(2, 1)` is `0`.

### Dependencies

Layers 2 and 3; HyperbolicSystemsOfConservationLaws Layer 1; CompressibleEulerEquations §§1.3, 2.2
and 7.2; Tau Ceti's equations of state.

## Layer 6: the Euler equations with vacuum, and blow-up

In §§6.1–6.2 the pressure is the polytropic law `p = κρ^γ` with `κ > 0`, `γ > 1`, the sound speed is
`c = (κγ)^{1/2}ρ^{(γ−1)/2}`, and `s > n/2 + 1`.

### 6.1 The symmetrization in the sound speed

Put `w = 2c/(γ − 1)`. Prove (Makino, Ukai and Kawashima 1986, Lemma 1, p. 251, and Théorème 1,
p. 252, for `n = 3`, integer order and the full system with entropy; own statements otherwise):

- **The symmetric system.** For `ρ > 0`, `(ρ, v)` is a classical solution of the barotropic Euler
  equations if and only if `(w, v)` is a classical solution of
  `∂ₜw + v·∇w + ((γ − 1)/2)w div v = 0`, `∂ₜv + v·∇v + ((γ − 1)/2)w∇w = 0`. This system is
  symmetric hyperbolic on all of `ℝ^{1+n}` with `A⁰ = I`, and `F = 0` with the background `Ū = 0`.
- **Local theory with vacuum.** For data `w₀ ≥ 0`, `v₀` with `(w₀, v₀) ∈ Hˢ`, Layer 3 gives an `Hˢ`
  solution on `[0, T]`. Then `w ≥ 0`; the support of `w(t)` is the image of the support of `w₀`
  under the flow of `v`; on the boundary of that support `∂ₜv + v·∇v = 0`, so its points move with
  constant velocity.
- **Back to the density.** For `1 < γ ≤ 3`, `ρ = (((γ − 1)/2)w/(κγ)^{1/2})^{2/(γ−1)}` is `C¹`, and
  `(ρ, v)` satisfies `∂ₜρ + div(ρv) = 0` and `∂ₜ(ρv) + div(ρv ⊗ v) + ∇p = 0` classically on
  `[0, T] × ℝⁿ`, including the vacuum region `ρ = 0`.

Route: `∂ₜc + v·∇c = ((γ − 1)/2)(c/ρ)(∂ₜρ + v·∇ρ) = −((γ − 1)/2)c div v`, and
`ρ^{−1}∇p = c²ρ^{−1}∇ρ = c·(2/(γ − 1))∇c = ((γ − 1)/2)w∇w`. The coefficient matrices are
polynomial in `(w, v)`, and the coupling `((γ − 1)/2)w` appears in both off-diagonal blocks. Along
the flow `X` of `v`, `d/dt w(t, X) = −((γ − 1)/2)(div v)w`, so `w(t, X(t, x)) = w₀(x)` times a
positive factor. For the density, `2/(γ − 1) ≥ 1` when `γ ≤ 3`, so `ρ` is a `C¹` function of
`w ≥ 0`, and the conservative equations are `ρ` times the symmetric ones, rewritten with the
identities above.

*Needs:* Layer 3; CompressibleEulerEquations §1.2; Tau Ceti `BarotropicEquationOfState.polytropic`.

**Checks.**

- `γ = 3`: `w = c = (3κ)^{1/2}ρ`, the system decouples into the Riemann invariants `v ± w` in
  `n = 1`, each solving Burgers' equation `∂ₜr + r∂ₓr = 0`.
- `γ = 2` and `n = 1`: `ρ = w²/(8κ)` (from `c = (2κρ)^{1/2}` and `w = 2c`), a `C^∞` function of
  `w`; the vacuum boundary of `w₀ = (1 − x²)₊` is not covered, since `w₀ ∉ Hˢ` for `s > 3/2`;
  `w₀ = (1 − x²)₊^m` with `m > s − 1/2` is.

### 6.2 Blow-up for compactly supported density

Let `1 + 2/n ≤ γ ≤ 3`, data as in §6.1 with `w₀ ≢ 0` supported in a closed ball `B̄_R`, and the
solution of §6.1 on its maximal interval `[0, T*)`. With `m = ∫ρ`, the energy
`E = ∫(ρ|v|²/2 + p/(γ − 1))` and `V = max{|v₀(x)| : x ∈ ∂ supp w₀}`, prove (own statement;
compare Makino, Ukai and Kawashima 1986, Théorème 3, p. 255, where `n = 3`, `γ > 1`, `(ρ₀, v₀)`
has compact support and that support does not move): if `2E > mV²`, then `T* < ∞`. In particular
`T* < ∞` whenever `v₀ = 0` on the boundary of the support of `w₀`.

Route: `m` and `E` are conserved for the `C¹` solutions of §6.1, which have compact support in `x`.
With `H(t) = ∫ρ|x|²`, `H′ = 2∫ρx·v` and `H″ = 2∫ρ|v|² + 2n∫p = 4E + (2n − 4/(γ − 1))∫p ≥ 4E`,
since `γ ≥ 1 + 2/n`. So `H(t) ≥ H(0) + H′(0)t + 2Et²`. By §6.1 the boundary of the support moves
with constant velocities bounded by `V`, and a compact set lies in the convex hull of its
boundary, so the support of `ρ(t)` lies in `B̄_{R+Vt}` and `H(t) ≤ m(R + Vt)²`. Comparing the
coefficients of `t²` contradicts `2E > mV²` for large `t`.

*Needs:* §6.1.

**Checks.**

- The exponent: for `n = 3`, `1 + 2/n = 5/3`, the monatomic gas; `2n − 4/(γ − 1)` is `0` at
  `γ = 5/3` and `4` at `γ = 3`.
- `V = 0` and `E > 0`: `E > 0` because `∫p > 0` when `w₀ ≢ 0`, so `T* < ∞` for every nonzero datum
  whose velocity vanishes on the boundary of the support.

### 6.3 Sideris' theorem

Let `p` be a barotropic pressure law, convex on its interval `I`, `ρ̄ ∈ I`, `σ = c(ρ̄)`, and let
`(ρ, v)` be a classical solution on `[0, T) × ℝⁿ` (`EquationOfState.IsSolution` for the
barotropic law) whose data equal `(ρ̄, 0)` outside a ball `B_R`. Put `m₀ = ∫(ρ₀ − ρ̄)`,
`F(t) = ∫x·ρv` and `I_R = ∫₀^∞ dt/((R + σt)²(ρ̄ωₙ(R + σt)ⁿ + m₀))`, where `ωₙ` is the volume of the
unit ball. Prove (`sideris_not_exists_global`; own statement; compare Sideris 1985, Theorem 1,
p. 477, for `n = 3` and a polytropic gas with entropy, with `F(0) ≥ (16π/3)σR⁴ max ρ₀`): if
`m₀ ≥ 0` and `F(0) > 1/I_R`, then `T < ∞`; that is, no classical solution with these
data exists on `[0, ∞) × ℝⁿ`.

Route: by finite speed (CompressibleEulerEquations §6.2, with the cones of the constant solution
`(ρ̄, 0)`), `(ρ, v) = (ρ̄, 0)` outside `B_{R+σt}`. Then
`F′ = ∫ρ|v|² + n∫(p(ρ) − p(ρ̄))` and, by convexity and `m₀ ≥ 0`,
`∫(p(ρ) − p(ρ̄)) ≥ p′(ρ̄)∫(ρ − ρ̄) = σ²m₀ ≥ 0`, so `F′ ≥ ∫ρ|v|²`. By Cauchy–Schwarz on `B_{R+σt}`,
`F² ≤ (R + σt)²(∫_{B_{R+σt}} ρ)∫ρ|v|²`, and `∫_{B_{R+σt}} ρ = ρ̄ωₙ(R + σt)ⁿ + m₀` by conservation of
mass. So `F′ ≥ F²/((R + σt)²(ρ̄ωₙ(R + σt)ⁿ + m₀))` and `F` stays positive. Integrating
`(1/F)′`, `1/F(t)` is at most `1/F(0)` minus the integral of the weight over `[0, t]`, which
becomes negative in finite time when `F(0) > 1/I_R`.

*Needs:* CompressibleEulerEquations §§1.2–1.3, §2.2 (the acoustical cone map and the equivalence of
classical solutions) and §6.2; Tau Ceti `EquationOfState.IsSolution` and
`BarotropicEquationOfState.toEquationOfState`; Mathlib `ConvexOn` and
`integral_mul_le_Lp_mul_Lq_of_nonneg`.

**Checks.**

- `n = 3`, `m₀ = 0`: `I_R = ∫₀^∞ 3dt/(4πρ̄(R + σt)⁵) = 3/(16πρ̄σR⁴)`, so the threshold is
  `F(0) > 16πσρ̄R⁴/3`.
- The constant solution: `F(0) = 0`, below every threshold, and indeed global.
- Convexity is used once, in `∫(p(ρ) − p(ρ̄)) ≥ σ²m₀`; for the polytropic law with `γ ≥ 1`
  `p″ ≥ 0`.

### Dependencies

Layer 3; CompressibleEulerEquations §§1.2–1.3, §2.2 and §6.2; Tau Ceti's equations of state and
classical solutions of the Euler equations.

## Layer 7: second-order quasilinear systems

Throughout, `u : [0, T] × ℝⁿ → ℝᴺ`, `∂u = (∂ₜu, ∇u)`, and the system is

`∂ₜ²u^a = a^{ij}_{ab}(u, ∂u)∂ᵢ∂ⱼu^b + 2b^i_{ab}(u, ∂u)∂ᵢ∂ₜu^b + f_a(u, ∂u)`,

summed over repeated indices, with coefficients smooth on an open set `O ⊆ ℝᴺ × ℝ^{N(1+n)}`
containing `(0, 0)`, and `f(0, 0) = 0`.

### 7.1 Regularly hyperbolic systems

The system is *regularly hyperbolic* on `O` when `a^{ij}_{ab} = a^{ji}_{ba}`, `b^i_{ab} = b^i_{ba}`,
and `a(z)` satisfies the Legendre–Hadamard condition of EllipticSystemsAndElasticity §1.1 with a
constant `λ(z) > 0` depending continuously on `z ∈ O`:
`a^{ij}_{ab}(z)ξᵢξⱼηᵃηᵇ ≥ λ(z)|ξ|²|η|²`. Prove (own statements; compare Hughes, Kato and Marsden
1977, Lemma 3.5, p. 286, for the energy and Lemma 3.6, p. 287, for the range, in their norm on
`H¹ × L²`):

- **Linearized energy.** For a regularly hyperbolic system with coefficients frozen at a `C¹` field
  `z(t, x) ∈ K ⊆ O`, `K` compact, with `∂z` bounded, the energy
  `ℰ(t) = ∫(|∂ₜφ|² + a^{ij}_{ab}(z)∂ᵢφᵃ∂ⱼφᵇ + C|φ|²)` of a solution `φ` of the linear equation with
  source `h` satisfies `ℰ′ ≤ C′(1 + ‖∂z‖_∞)ℰ + 2ℰ^{1/2}‖h‖₂`, and `ℰ` is equivalent to
  `‖φ‖²_{H¹} + ‖∂ₜφ‖²₂` once `C` is the constant of §7.2 plus `1`.
- **Generation.** For coefficients frozen at a field `z(x)` as above, independent of `t`, the
  operator `𝒜(φ, ψ) = (ψ, a(z)∂ᵢ∂ⱼφ + 2b(z)∂ᵢψ)` with domain `H² × H¹` generates a strongly
  continuous semigroup on `H¹ × L²` with `‖e^{τ𝒜}‖ ≤ e^{ωτ}` in the norm `ℰ^{1/2}`, `ω` depending
  only on `λ`, the bounds on `a, b` and `∂z`, and a modulus of continuity of `a(z)`.

Route: differentiate `ℰ`; the symmetries make the terms with two derivatives of `φ` exact
derivatives, `2∫∂ₜφᵃ b^i_{ab}∂ᵢ∂ₜφᵇ = −∫(∂ᵢb^i_{ab})∂ₜφᵃ∂ₜφᵇ`, and the rest is bounded by `‖∂z‖_∞`;
the equivalence is §7.2. Generation (own route): Lumer–Phillips (Tau Ceti
`Semigroups.exists_contractionSemigroup_generator_eq_iff`) for `𝒜 − ω` in the norm `ℰ^{1/2}`.
Dissipativity is the energy identity. For the range, `(μ − 𝒜)(φ, ψ) = (f, g)` reduces to
`μ²φ − a(z)∂ᵢ∂ⱼφ − 2μb(z)∂ᵢφ = μf + g − 2b(z)∂ᵢf`, with `ψ = μφ − f`; writing
`a(z)∂ᵢ∂ⱼφ = ∂ᵢ(a(z)∂ⱼφ) − (∂ᵢa(z))∂ⱼφ`, the form of this system is coercive on `H¹` for large `μ`
by §7.2: its term `−2μ∫b^i_{ab}∂ᵢφᵇφᵃ` equals `μ∫(∂ᵢb^i_{ab})φᵃφᵇ` because `b^i_{ab} = b^i_{ba}`,
which is at least `−μ‖∂b(z)‖_∞‖φ‖₂²`, of lower order against `μ²‖φ‖₂²`. Lax–Milgram gives `φ ∈ H¹`,
and difference quotients with §7.2 again give `φ ∈ H²`. LinearHyperbolicCauchyProblems Layer 7 is
the case of scalar principal parts, where a symmetrizer exists; for a Legendre–Hadamard tensor such
as isotropic elasticity no symmetrizer of that form exists, which is why generation is proved here.

*Needs:* §7.2; EllipticSystemsAndElasticity §1.1; Tau Ceti
`Semigroups.exists_contractionSemigroup_generator_eq_iff`; Mathlib `LinearPMap` and
`IsCoercive.continuousLinearEquivOfBilin`.

**Checks.**

- The wave equation, `a^{ij}_{ab} = δ^{ij}δ_{ab}`, `b = 0`: `λ = 1` and `ℰ` is the wave energy plus
  `C‖φ‖₂²`.
- Isotropic linear elasticity, `a^{ij}_{ab} = λ_Lδ_{ai}δ_{bj} + μ(δ_{ab}δ_{ij} + δ_{aj}δ_{bi})` with
  Lamé constants `λ_L, μ`: by EllipticSystemsAndElasticity §1.1 it is Legendre–Hadamard exactly when
  `μ > 0` and `λ_L + 2μ > 0`. At `λ_L = −3/2`, `μ = 1`, `n = 3` it is Legendre–Hadamard but not
  Legendre: `ξ = I` gives `λ_L(tr ξ)² + 2μ|ξ|² = −27/2 + 6 < 0`. The theorem needs only the
  Legendre–Hadamard condition.

### 7.2 Gårding's inequality on `ℝⁿ`

Let `a^{ij}_{ab}` be bounded and uniformly continuous on `ℝⁿ`, and `a(x)` Legendre–Hadamard with
constant `λ` for every `x`. Prove (own route; compare Hughes, Kato and Marsden 1977, Lemma 3.2,
p. 284; EllipticSystemsAndElasticity §1.3 has the constant case on every open set and the
uniformly continuous case on bounded sets): there is `C` such that
`∫ a^{ij}_{ab}∂ᵢφᵃ∂ⱼφᵇ ≥ (λ/2)‖∇φ‖₂² − C‖φ‖₂²` for every `φ ∈ H¹(ℝⁿ; ℝᴺ)`. `C` depends only on
`n, N, λ`, `sup|a|` and a modulus of continuity of `a`.

Route: choose `r` with `|a(x) − a(y)| < λ/8` for `|x − y| < 2r`. Take a partition of unity
`Σₖ χₖ² = 1` by functions supported in the balls of radius `r` about the points of the lattice
`(r/√n)ℤⁿ`, whose covering radius is `r/2`, a cover of bounded overlap, with `Σₖ|∇χₖ|² ≤ C_r`. On
each piece freeze the coefficients at the centre, apply EllipticSystemsAndElasticity §1.3's
constant-coefficient inequality on `ℝⁿ` to `χₖφ`, and bound the frozen error by `(λ/8)‖∇(χₖφ)‖²`.
Summing, `Σₖ|∇(χₖφ)|² = |∇φ|² + Σₖ|∇χₖ|²|φ|²` because `Σₖ χₖ∇χₖ = 0`, so the derivatives falling on
`χₖ` cost `C_r‖φ‖₂²`.

*Needs:* EllipticSystemsAndElasticity §1.3; Mathlib `ContDiffBump`.

**Checks.**

- Constant coefficients: by Plancherel `∫āξᵢξⱼφ̂ᵃφ̂ᵇ ≥ λ∫|ξ|²|φ̂|²`, so the inequality holds with
  `λ` in place of `λ/2` and `C = 0`.
- Scalar equations (`N = 1`): the Legendre–Hadamard condition is `a(x) ≥ λ` pointwise, and the
  inequality holds with `λ` and `C = 0` without any continuity. Continuity matters for systems,
  where the integrand `a^{ij}_{ab}∂ᵢφᵃ∂ⱼφᵇ` can be negative at a point: for the tensor of §7.1's
  second Check at `∇φ(x) = I` it is `−15/2`.

### 7.3 Local well-posedness in `H^{s+1} × Hˢ`

Let the system be regularly hyperbolic on `O` and `s > n/2 + 1`. Prove (Hughes, Kato and Marsden
1977, Theorem III, p. 282, for data near given data, with `X`, `Y` as here and `Z = H¹ × L²`; the
dependence of `T` and the continuation are own statements, persistence is the remark on p. 282;
own route for generation): for data
`(u₀, u₁) ∈ H^{s+1} × Hˢ` with `(u₀, u₁, ∇u₀)` taking values in a compact `K ⊆ O`, there are
`T > 0`, depending only on `‖(u₀, u₁)‖_{H^{s+1}×Hˢ}` and `K`, and a unique solution
`u ∈ C([0, T]; H^{s+1}) ∩ C¹([0, T]; Hˢ) ∩ C²([0, T]; H^{s−1})`; the solution depends continuously
on the data in these spaces; and a solution on `[0, T₁)` with `(u, ∂u)` in a compact subset of `O`
and `∫₀^{T₁}‖∂u‖_{W^{1,∞}} dt < ∞` extends beyond `T₁`. If moreover `(u₀, u₁) ∈ H^{s+2} × H^{s+1}`,
the solution lies in `C([0, T]; H^{s+2}) ∩ C¹([0, T]; H^{s+1})` on the same interval (persistence).

Route: §1.2 with `Y = H^{s+1} × Hˢ`, `X = Hˢ × H^{s−1}`, `Q = Λ ⊕ Λ`, and
`A(t, y)(φ, ψ) = (ψ, a(z)∂ᵢ∂ⱼφ + 2b(z)∂ᵢψ)`, `f(t, y) = (0, f(z))`, `z = (u, ∂u)` for
`y = (u, u̇)`, `∂ₜu` read as `u̇`. Taking `X` one derivative below `Y` makes `z` Lipschitz into
`L^∞` along the paths of `E_L`, since `s − 1 > n/2`. (A1): the norms
`‖(φ, ψ)‖²_t = ℰ(Λ^{s−1}φ, Λ^{s−1}ψ)` of §7.1 with coefficients at `z(t)` vary by factors
`e^{C|t−t′|}` along such paths, and the commutators `[Λ^{s−1}, a(z)]∂ᵢ∂ⱼφ` are bounded by §2.1's
third bullet with `σ = s − 1` and `a(z) − a(0) ∈ Hˢ` by §2.2; LinearHyperbolicCauchyProblems §12.1
gives stability. Generation for frozen `y` on `X` is §7.1's generation on `H¹ × L²` conjugated by
`Λ^{s−1} ⊕ Λ^{s−1}`, which changes `𝒜` by an operator bounded on `H¹ × L²` by §2.1's third bullet;
the coefficients `a(z), b(z)` are uniformly continuous with bounded derivatives, uniformly over the
ball of `Y`, since `z ∈ Hˢ ⊆ C¹_b`. (A2): `B = [Q, A]Q^{−1}` is bounded on `X` by §2.1's fourth
bullet. (A3) and (f): `‖(a(z) − a(z′))∂²φ‖_{s−1} ≤ C‖z − z′‖_{s−1}‖φ‖_{s+1}` by the algebra property
of `H^{s−1}`, and `f(z) ∈ Hˢ` by §2.2. Fix a compact neighbourhood `K₁` of `K` in `O`, and `r` so
small that every `y ∈ W̄` has `z ∈ K₁` (`Y ⊆ C_b` for `z`), which bounds the `κ` of §1.2 by `K₁` and
`‖(u₀, u₁)‖_Y`; the centre `y₀ = J_ε(u₀, u₁)` of §2.3 has `κ‖(u₀, u₁) − y₀‖_Y ≤ r/2`, and (A4)
holds since `y₀ ∈ H^∞`, by the algebra property. This time depends on `ε`. For data in
`H^{s+2} × H^{s+1}`, on a time given by `‖(u₀, u₁)‖_Y` and `K`, the energy inequality at order `s`
bounds the solution in `Y`, the equation bounds `‖∂ₜz‖_∞`, keeping `z ∈ K₁`, and persistence bounds
it in `H^{s+2} × H^{s+1}`, so by `‖J_εy − y‖_Y ≤ Cε‖y‖_{s+2, s+1}` one `ε` serves every restart;
general data are limits of the data `J_δ(u₀, u₁)`, as in the continuous dependence below.
Persistence is the energy inequality at order `s + 1`, linear
in the `H^{s+2} × H^{s+1}` norm given the bound in `Y`. Continuous dependence is §1.3's second
statement with the data `J_ε(u₀, u₁)` of §2.3: their solutions are bounded in `H^{s+2} × H^{s+1}` by
`Cε^{−1}` by persistence, and the Lipschitz bound in `X` on `[0, T]`, from §7.1's energy at order
`s − 1` for the difference, with the little-o bounds of §2.3
gives the uniform convergence in `Y`, as in §3.3; continuation is the energy inequality at order `s`
with the factor `‖∂u‖_{W^{1,∞}}`.

*Needs:* §§1.2–1.3, §§2.1–2.3, §3.3, §§7.1–7.2; LinearHyperbolicCauchyProblems §12.1;
IncompressibleFluids §3.3 (the embedding into `C¹_b`).

**Checks.**

- Coefficients independent of `(u, ∂u)`, scalar principal part (`a^{ij}_{ab} = a^{ij}δ_{ab}`,
  `b^i_{ab} = b^iδ_{ab}`) and `f = 0`: the solution is that of LinearHyperbolicCauchyProblems §7.1,
  in `H^{s+1} × Hˢ`.
- The count of derivatives: coefficients depending on `∂u ∈ Hˢ` need `∂u ∈ W^{1,∞}` to bound the
  energy's time derivative, which `Hˢ ⊆ C¹_b` gives exactly when `s > n/2 + 1`.

### Dependencies

Layers 1–3; EllipticSystemsAndElasticity §1.1 and §1.3; LinearHyperbolicCauchyProblems §12.1;
IncompressibleFluids §3.3; Tau Ceti's Lumer–Phillips theorem.

## Layer 8: quasilinear wave equations

Throughout, `u : [0, T] × ℝⁿ → ℝᴺ`, `x⁰ = t`, Greek indices run over `0, …, n`, and `g^{αβ}` is a
smooth symmetric matrix-valued function, of `u` alone or of `(u, ∂u)`, on an open set `O`
containing `0`. The equation is `g^{αβ}∂_α∂_βu = F(u, ∂u)` with `F` smooth and `F(0, 0) = 0`.

### 8.1 Lorentzian metrics and the reduction to §7.1

`g` is *hyperbolic with respect to `t`* on `O` when `g^{00} < 0` and the matrix `(g^{ij})` is
positive definite at every point of `O`: the slices `{t = const}` are spacelike and `∂ₜ` is
timelike for the Lorentzian metric whose inverse is `g^{αβ}`. Prove:

- **Normal form.** Dividing by `−g^{00}`, the equation is
  `∂ₜ²u = ĝ^{ij}∂ᵢ∂ⱼu + 2ĝ^{0i}∂ᵢ∂ₜu + F/g^{00}` with `ĝ^{αβ} = g^{αβ}/(−g^{00})`, a regularly
  hyperbolic system of §7.1 with `a^{ij}_{ab} = ĝ^{ij}δ_{ab}` and `b^i_{ab} = ĝ^{0i}δ_{ab}`.
- **Characteristic cones.** The characteristic covectors are the null covectors of `g`:
  `g^{αβ}ζ_αζ_β = 0`.

Route: the Legendre–Hadamard condition for `ĝ^{ij}δ_{ab}` is the positivity of `(ĝ^{ij})`, and the
symmetries hold since `ĝ` is symmetric and the coupling is diagonal in `(a, b)`.

*Needs:* §7.1.

**Checks.**

- Minkowski space, `g = diag(−1, 1, …, 1)`: `ĝ^{ij} = δ^{ij}`, `ĝ^{0i} = 0`, the wave equation.
- `g^{00} = −1`, `g^{01} = g^{10} = 2`, `g^{11} = 1`, `n = 1`: the matrix `(g^{αβ})` has determinant
  `−5 < 0`, so it is Lorentzian, but the hypothesis holds: `g^{00} < 0` and `g^{11} > 0`; the speeds
  `τ` with `−τ² + 4τξ + ξ² = 0` are `τ = (2 ± √5)ξ`, of both signs. With `g^{11} = −1` instead,
  `(g^{αβ})` has determinant `−3`, still Lorentzian, but `∂ₜ` is not timelike and the hypothesis
  fails.

### 8.2 Metrics depending on `u`: well-posedness in `Hˢ × H^{s−1}`

Let `g = g(u)` be hyperbolic with respect to `t` on `O` and `s > n/2 + 1`. Prove (Hughes, Kato and
Marsden 1977, Theorem III, p. 282, its case of coefficients not depending on `∂u`, for data near
given data, the dependence of `T` being own; compare Hörmander 1997, Theorem 6.4.11, p. 113, and
Sogge, Chapter I, Theorem 4.1, p. 26, existence at integer order with more derivatives): for data
`(u₀, u₁) ∈ Hˢ × H^{s−1}` with
values of `(u₀, u₁, ∇u₀)` in a compact subset of the domain of `F` and of `u₀` in a compact
`K ⊆ O`, there are `T > 0` depending only on the norm of the data and the compact sets, and a
unique solution `u ∈ C([0, T]; Hˢ) ∩ C¹([0, T]; H^{s−1})`, depending continuously on the data.

Route: the first-order system for `V = (u, w₀, w₁, …, wₙ)`, standing for `(u, ∂ₜu, ∇u)`: `∂ₜu = w₀`,
`∂ₜw₀ − 2ĝ^{0k}∂ₖw₀ − ĝ^{kj}∂ₖwⱼ = F/g^{00}`, `ĝ^{ij}∂ₜwⱼ − ĝ^{ij}∂ⱼw₀ = 0`. It is symmetric
hyperbolic with `A⁰ = diag(1, 1, (ĝ^{ij}))` and coefficients depending on `u` only, and `wⱼ − ∂ⱼu`
is constant in time, so `wⱼ = ∂ⱼu` persists. The unknown `V` lies only in `H^{s−1}`, below Layer 3's
threshold when `s ≤ n/2 + 2`, so Layer 3 gives the solutions for smooth data and the rest is done at
the level of `u`. A priori bound: the energy of §3.1 at order `σ = s − 1` for `W = (w₀, ∇u)` needs
the commutators `[Λ^σ, ĝ(u)]∂W`, which §2.1's third bullet bounds by `‖ĝ(u) − ĝ(0)‖_{σ+1} ≤ C‖u‖_s`
since `σ > n/2`, and `‖u‖_s ≤ C(‖u‖₀ + ‖∇u‖_{s−1})`, with `‖u(t)‖₀` bounded by integrating `w₀`.
Persistence: the energy at order `s` of the first-order system, with coefficients `A(u)` for
`u ∈ C([0, T]; Hˢ)`, satisfies `‖[Λ^s, A(u)]∂V‖₀ ≤ C(‖∇A(u)‖_∞‖V‖_s + ‖A(u) − A(0)‖_s‖∂V‖_∞)` by
§2.1's second bullet, with `‖A(u) − A(0)‖_s ≤ C‖u‖_s`, `‖∂V‖_∞ ≤ C‖V‖_s` and
`‖∇A(u)‖_∞ ≤ C‖V‖_{s−1}`; given the a priori bound it is linear in `‖V‖_s`, so
`‖V(t)‖_s ≤ C‖V(0)‖_s` on the interval of that bound, and `∫‖∇V‖_∞ dt < ∞` there. Existence: the
data `J_ε(u₀, u₁)` of §2.3 give solutions of the first-order system by Layer 3, with
`‖V^ε‖_s ≤ Cε^{−1}` by persistence, on a common interval by §3.3's continuation. Differences:
`d = u − u′` solves `g^{αβ}(u)∂_α∂_βd = −(g^{αβ}(u) − g^{αβ}(u′))∂_α∂_βu′ + F(u) − F(u′)`, whose
`H¹ × L²` energy (§7.1's first bullet) is controlled by Grönwall's inequality once the right side is
bounded in `L²` by `C‖d‖_{H¹}‖∂²u′‖_{s−2}`. For `n ≥ 3` this is Hölder's inequality with
`H¹ ⊆ L^{2n/(n−2)}` (PDE §1.4) and `H^{s−2} ⊆ Lⁿ`; for `n = 2` with `H¹ ⊆ L^q`, `q < ∞`, and
`H^{s−2} ⊆ L^p`, `p > 2`; for `n = 1` and `s ≥ 2` with `H¹ ⊆ L^∞` and `H^{s−2} ⊆ L²`. For `n = 1`
and `3/2 < s < 2` the difference is estimated in `H^{1/2} × H^{−1/2}`, by §7.1's energy conjugated
by `Λ^{1/2}` with the commutators of §2.1's paraproduct bullet: the products
`H^{1/2} · H^{s−2} ⊆ H^{−1/2}` and `H^{s−1} · H^{−1/2} ⊆ H^{−1/2}` hold, and the commutator
`[Λ^{−1/2}, ĝ(u)]∂²d` is bounded in `H^{−1/2}` by `C‖u‖_s‖d‖_{1/2}`, by the paraproduct bullet: its
paraproduct estimates with `Hᵗ ⊆ 𝒞^{t−n/2}` (PDE §7.2) and `d ∈ 𝒞^{−ε}`, its commutator with
`σ = −1/2`, and its Sobolev resonant estimate, which applies because `s − 3/2 > 0` and
`s − 1 > 1/2`. The embeddings `Hᵗ ⊆ Lᵖ`, `1/p = 1/2 − t/n`, `0 ≤ t < n/2`, follow from Bernstein's
inequality (PDE §7.1) on the Littlewood–Paley pieces of DispersiveHarmonicAnalysis §1.2, whose `Lᵖ`
characterization gives the endpoint with Minkowski's inequality for `p ≥ 2` (own route). So the
smooth solutions converge in `C([0, T]; H¹ × L²)` (in `C([0, T]; H^{1/2} × H^{−1/2})` in the last
case), uniqueness holds in `C([0, T]; Hˢ) ∩ C¹([0, T]; H^{s−1})`, and continuity into `Hˢ` and
continuous dependence follow by §3.3's Bona–Smith argument at the level of `u`.

*Needs:* §§2.1–2.3, §§3.1–3.3, §7.1, §8.1; PDE §1.4 and §§7.1–7.2; DispersiveHarmonicAnalysis §1.2;
Mathlib `norm_le_gronwallBound_of_norm_deriv_right_le`.

**Checks.**

- The order count: `∂u ∈ H^{s−1}` is bounded exactly when `s − 1 > n/2`, which the quasilinear
  term `ĝ(u)∂²u` and the commutator need; coefficients depending on `u` cost no derivative beyond
  that.
- `g` the Minkowski metric and `F = F(u)`: the equation is semilinear, and for smooth compactly
  supported data the solutions are those of SemilinearWaveEquations §2.4's classical theory.

### 8.3 Metrics depending on `(u, ∂u)`

Let `g = g(u, ∂u)` be hyperbolic with respect to `t` on `O` and `s > n/2 + 2`. Prove (Hughes, Kato
and Marsden 1977, Theorem III, p. 282, for data near given data; compare Hörmander 1997,
Theorem 6.4.11, p. 113, existence at integer order for metrics near the flat one): for data
`(u₀, u₁) ∈ Hˢ × H^{s−1}` with values of
`(u₀, u₁, ∇u₀)` in a compact subset of `O`, there are `T > 0` and a unique solution
`u ∈ C([0, T]; Hˢ) ∩ C¹([0, T]; H^{s−1})`, depending continuously on the data.

Route: §7.3 with `s − 1 > n/2 + 1` in place of `s`, through §8.1's normal form, whose coefficients
`ĝ(u, ∂u)` depend on `∂u`.

*Needs:* §7.3, §8.1.

**Checks.**

- The threshold is one more than in §8.2: the coefficient `ĝ(u, ∂u)` must have a bounded gradient,
  which needs `∂²u ∈ L^∞`, so `s − 2 > n/2`.
- `F(∂u, ∂²u)` linear in `∂²u`, the nonlinearities of SemilinearWaveEquations §6.3, is of this
  form with `g^{αβ}(∂u)` equal to the Minkowski metric plus `O(|∂u|)`; for small `∂u` it is
  hyperbolic with respect to `t`, and its local solutions are those of this section.

### 8.4 Finite speed and continuation

Prove (own route):

- **Domains of dependence.** Let `κ` be a continuous field of round cones, depending on the state,
  that contains the light cones of `g` and the line of `∂ₜ` at every state. In §8.2 and §8.3, two
  solutions with the same data on an open set `S` of `{t = 0}` agree on the domain of dependence of
  `S` for the cone field `κ` along one of them.
- **Continuation.** A solution of §8.2 or §8.3 on `[0, T₁)` with values of `(u, ∂u)` in a compact
  subset of `O` and `∫₀^{T₁}‖∂u‖_{W^{1,∞}} dt < ∞` extends beyond `T₁`.

Route: for smooth data, the first-order system of §8.2's route has classical solutions, whose
characteristic cones are the light cones of `g` and the line of `∂ₜ`, so `κ` dominates it and
CompressibleEulerEquations §6.2 applies. For general data, mollify by convolution with a bump of
support radius `δ`, which keeps the data equal on the `δ`-interior `S_δ` of `S`, and pass to the
limit by §8.2's continuous dependence. For `p` in the domain of dependence of `S` for `κ ∘ V`, along
the limit `V`, two facts about varying cone fields have an own route. (i) The causal past of `p` for
the field `κ ∘ V + η` shrinks to that for `κ ∘ V` as `η → 0`: by CompressibleEulerEquations §3.2's
limit-curve argument, limits of curves causal for `κ ∘ V + η_m`, `η_m → 0`, are causal for `κ ∘ V`,
because the cones are closed. So that past meets `{t = 0}` inside `S_δ` once `δ` and `η` are small,
since the past for `κ ∘ V` is compact and meets `{t = 0}` inside the open set `S`. (ii) If `κ ∘ V^δ`
lies inside `κ ∘ V + η` on a compact neighbourhood `N` of that past, a curve causal for `κ ∘ V^δ`
from `p` stays in `N`, by following it until it would leave `N`; so `p` lies in the domain of
dependence of `S_δ` for `κ ∘ V^δ`. The uniform convergence of `V^δ` on compact sets gives the
hypothesis of (ii). In §8.3, the pair `(u, W)` with `W = ∂u` solves a system of the form of §8.2,
with `g(u, W)` depending on the unknown but not on its derivatives: differentiating the equation
gives `g^{αβ}(u, W)∂_α∂_βW_γ = F_γ(u, W, ∂W)` with `F_γ` collecting `∂_γ(F) − (∂_γg^{αβ})∂_αW_β`. So
§8.2's statements apply to `(u, W)`. Continuation: the energy inequality at order `s − 1` for `∂u`
with §2.1's second bullet in place of its third, whose factor is `‖∂u‖_{W^{1,∞}}`, as in §3.3.

*Needs:* §2.1, §3.3, §§8.2–8.3; CompressibleEulerEquations §3.2 and §6.2; Mathlib `ContDiffBump` and
`MeasureTheory.convolution`.

**Checks.**

- Minkowski space and `F = 0`, with `κ` the cone of speed `1`: the domain of dependence of the ball
  `B_R` at `t = 0` is the cone `|x| ≤ R − t`, the classical one.
- Round cones lose information for anisotropic metrics: for `n = 2` and `ĝ^{ij} = diag(1, 4)` the
  speeds are `1` and `2`, a round cone needs speed `2`, and the statement gives `|x| < R − 2t`,
  smaller than the elliptic region `x₁²/1 + x₂²/4 < …` of the light cones.
- `g(u) = diag(−1, c(u)², …)` in `n = 1`: the speeds are `±c(u)`, and the domain of dependence is
  bounded by the curves `ẋ = ±c(u(t, x))` of the solution.

### Dependencies

Layers 2, 3 and 7; CompressibleEulerEquations §3.2 and §6.2; PDE §1.4 and §§7.1–7.2;
DispersiveHarmonicAnalysis §1.2; SemilinearWaveEquations §2.4 and §6.3 for comparison.

## Layer 9: nonlinear elastodynamics

Throughout, `n = 3`, the reference configuration is `ℝ³` with density `1`, a deformation is
`φ : [0, T] × ℝ³ → ℝ³`, `F = ∇φ` is the deformation gradient, and `u = φ − x` the displacement. The
same statements hold in every dimension `n ≥ 2` with `SO(n)` in place of `SO(3)`.

### 9.1 Hyperelastic materials

A *hyperelastic material* is a smooth stored energy `W` on an open set of matrices with positive
determinant containing `I`. It is *frame indifferent* when `W(RF) = W(F)` for `R ∈ SO(3)`, and the
reference state is *stress-free* when `DW(I) = 0`. The equations of elastodynamics are
`∂ₜ²φ^a = ∂ⱼ(∂W/∂F_{aj}(∇φ))`, and the *elasticity tensor* is `𝔸(F) = D²W(F)`, with
`𝔸^{ij}_{ab}(F) = ∂²W/∂F_{ai}∂F_{bj}`. `W` is *rank-one convex* at `F` when `𝔸(F)` satisfies the
Legendre–Hadamard condition of EllipticSystemsAndElasticity §1.1. Prove (own statements; compare
Marsden and Hughes, Chapter 4, 3.1 and Propositions 3.5, 3.12 and 3.13, pp. 238–241, for the
linearized tensor in `n = 3`):

- **Symmetry.** `𝔸^{ij}_{ab} = 𝔸^{ji}_{ba}`.
- **Frame indifference at a stress-free state.** `D²W(I)(Ω, H) = 0` for every skew-symmetric `Ω`, so
  `D²W(I)(H, H)` depends only on the symmetric part of `H`, and `C = D²W(I)` is an elasticity tensor
  with the minor symmetries of EllipticSystemsAndElasticity's Conventions.
- **Isotropy.** If moreover `W(FR) = W(F)` for `R ∈ SO(3)`, then `C` is the isotropic tensor with
  Lamé constants `λ_L, μ`, and `W` is rank-one convex at `I` exactly when `μ > 0` and
  `λ_L + 2μ > 0`.
- **Energy.** For a solution with `u, ∂ₜu, ∇u` smooth and decaying, `W(I) = 0`, the energy
  `∫(|∂ₜφ|²/2 + W(∇φ))` is constant in time.

Route: the first bullet is the symmetry of second derivatives. For the second, differentiate
`W(e^{tΩ}F) = W(F)` at `t = 0` to get `DW(F)(ΩF) = 0` for all `F`, and differentiate again in `F` at
`F = I` in the direction `H`: `D²W(I)(Ω, H) + DW(I)(ΩH) = 0`, and `DW(I) = 0`. The third combines
the second with the characterization of isotropic tensors (own route): `W(RF) = W(F) = W(FR)` gives
`C(RHRᵀ, RKRᵀ) = C(H, K)` on symmetric matrices; for `n ≥ 3`, `Sym(n) = ℝI ⊕ Sym₀(n)` splits into
irreducible `SO(n)`-modules, and Schur's lemma gives `C(H, H) = λ_L(tr H)² + 2μ|H|²`; for `n = 2`,
`Sym₀(2) ≅ ℂ` with rotation acting by `e^{2iθ}`, and the symmetric forms commuting with it are
scalar. EllipticSystemsAndElasticity §1.1's computation for the isotropic tensor then gives the
condition. The fourth is the time derivative of the energy and an integration by parts.

*Needs:* EllipticSystemsAndElasticity §1.1 and its Conventions; Mathlib
`ContDiffAt.isSymmSndFDerivAt` and `NormedSpace.exp`.

**Checks.**

- The Saint Venant–Kirchhoff energy `W(F) = (λ_L/2)(tr E)² + μ|E|²`, `E = (FᵀF − I)/2`: it is
  frame indifferent and isotropic with `DW(I) = 0`, and `D²W(I)(H, H) = λ_L(tr H)² + 2μ|sym H|²`.
- The same energy is not rank-one convex under strong compression: at `F = 0`,
  `D²W(0)(H, H) = DŴ(−I/2)(HᵀH) = −(3λ_L/2 + μ)|H|²` with `Ŵ(E) = (λ_L/2)(tr E)² + μ|E|²`, negative
  for `λ_L, μ > 0` and every `H`, rank one included; by continuity rank-one convexity fails at `tI`
  for small `t > 0`.

### 9.2 Elastodynamics as a regularly hyperbolic system

Prove: in the displacement, the equations are `∂ₜ²u^a = 𝔸^{ij}_{ab}(I + ∇u)∂ᵢ∂ⱼu^b`, a system of the
form of Layer 7 with `a = 𝔸(I + ∇u)`, `b = 0`, `f = 0`, depending on `∇u` only. If `W` is rank-one
convex at `I` with constant `λ > 0`, there is `δ > 0` such that the system is regularly
hyperbolic on `O = {|∇u| < δ}` with constant `λ/2`. The linearization at `u = 0` is linear
elastodynamics `∂ₜ²u = div(C e(u))`, with `e(u)` the strain.

Route: the chain rule, §9.1's first bullet for the symmetry, and the continuity of `𝔸` for the
Legendre–Hadamard constant; the linearization uses the minor symmetries of `C` (§9.1).

*Needs:* §7.1, §9.1.

**Checks.**

- Isotropic `C`, plane waves `u = a f(k·x − ct)` with `|k| = 1`: `c² a = (λ_L + μ)(k·a)k + μa`, so
  `c² = λ_L + 2μ` for `a ∥ k` (pressure waves) and `c² = μ` for `a ⊥ k` (shear waves), both positive
  exactly under the condition of §9.1.

### 9.3 Local well-posedness near a stress-free state

Let `W` be frame indifferent with a stress-free, rank-one convex reference state, and `s > 5/2`.
Prove (Hughes, Kato and Marsden 1977, Theorem IV, p. 290, in `ℝ³` for data near given data;
Marsden and Hughes, Chapter 6, Theorem 5.10, p. 399, and Example 5.12, pp. 400–401; the dependence
of `T`, the energy and the continuation are own statements): for data `(u₀, u₁)` with
`u₀ ∈ H^{s+1}`, `u₁ ∈ Hˢ` and `‖∇u₀‖_∞ < δ/2`, there is a unique solution
`u ∈ C([0, T]; H^{s+1}) ∩ C¹([0, T]; Hˢ)` on a time depending only on the norm of the data, with
`|∇u| < δ`; it depends continuously on the data, conserves the energy of §9.1, and extends as long
as `|∇u|` stays below `δ′ < δ` and `∫‖∂u‖_{W^{1,∞}} dt < ∞`.

Route: §7.3 for the system of §9.2, with `K` the compact set `{|u| ≤ M₀, |∂ₜu| ≤ M₁, |∇u| ≤ δ′}` of
states, where `M₀` and `M₁` bound `u` and `∂ₜu` through `∫‖∂u‖_{W^{1,∞}} dt` and the equation
`∂ₜ²u = 𝔸(I + ∇u)∂²u`; the energy from §9.1.

*Needs:* §7.3, §§9.1–9.2.

**Checks.**

- The equations are invariant under translations in `x`: data `(u₀(· − c), u₁(· − c))` give the
  solution `u(t, · − c)`, by uniqueness.
- The smallness of `∇u₀` is a convexity condition, not a size condition on the energy: a rotation
  `φ = Rx` with `R ∈ SO(3)` far from `I` is a stationary solution with zero energy but `|∇u|` large.

### Dependencies

Layer 7; EllipticSystemsAndElasticity §1.1 and its Conventions.

## Layer 10: the relativistic Euler equations on a fixed spacetime

Throughout, `n = 3`, space-time is `ℝ × ℝ³` with a smooth Lorentzian metric `g` of signature
`(−, +, +, +)` that equals the Minkowski metric outside a compact set, for which `g^{00} < 0` and
`(g^{ij})` is positive definite (§8.1). `∇` is the Levi-Civita connection of `g`. The fluid has
energy density `ϱ > 0`, pressure `p = p(ϱ)` with `p′ > 0` and `ϱ + p(ϱ) > 0`, sound speed
`c_s = p′(ϱ)^{1/2}`, and a four-velocity `u` with `g(u, u) = −1` and `u⁰ > 0`.

### 10.1 The perfect fluid

The energy–momentum tensor is `T^{αβ} = (ϱ + p)u^αu^β + pg^{αβ}`, and the relativistic Euler
equations are `∇_αT^{αβ} = 0`. Prove:

- **Decomposition.** For `C¹` fields with `ϱ + p > 0`, `∇_αT^{αβ} = 0` is equivalent to
  `u^α∂_αϱ + (ϱ + p)∇_αu^α = 0` and `(ϱ + p)u^α∇_αu^β + Π^{αβ}∂_αp = 0`, with
  `Π^{αβ} = g^{αβ} + u^αu^β`.
- **The enthalpy variable.** With `ψ(ϱ) = ∫_{ϱ̄}^{ϱ} c_s²(r)/(r + p(r)) dr` the equations read
  `c_s^{−2}u^α∂_αψ + ∇_αu^α = 0` and `u^α∇_αu^β + Π^{αβ}∂_αψ = 0`.

Route: contract `∇_αT^{αβ}` with `u_β` and with `Π`, using `u_β∇_αu^β = 0` from `g(u, u) = −1`, and
`∂p = (ϱ + p)∂ψ`, `∂ϱ = (ϱ + p)c_s^{−2}∂ψ`.

*Needs:* §8.1 (the hypotheses on `g`).

**Checks.**

- Minkowski space, `u = (1, 0, 0, 0)`, constant `ϱ`: a static solution, with `∇_αu^α = 0`.
- Dust, `p = 0`: the second equation is the geodesic equation `u^α∇_αu^β = 0`, and the first the
  conservation `∇_α(ϱu^α) = 0`; this degenerate case has no sound speed and is outside the
  hypothesis `p′ > 0`.

### 10.2 A symmetric hyperbolic form

Take the unknowns `U = (ψ, u¹, u², u³)`, with `u⁰` determined by `g(u, u) = −1`, `u⁰ > 0`. Prove
(own route; compare Anile, Section 2.6, pp. 46–52, symmetrizing by the main field of relativistic
fluids): pairing the equations of §10.1 with `(δψ, δu)` for `δu` with `g(u, δu) = 0`, written in the
coordinates `δu^i` with `δu⁰ = −u_iδu^i/u_0`, gives a system
`A⁰(x, U)∂ₜU + Σⱼ Aʲ(x, U)∂ⱼU = F(x, U)` whose symbol at a covector `ζ` is the quadratic form

`B_ζ((δψ, δu), (δψ, δu)) = (u^αζ_α)(c_s^{−2}δψ² + g(δu, δu)) + 2δψ ζ_αδu^α`.

If `0 < c_s ≤ 1`, the form is definite at every timelike covector, in particular at
`ζ = dt`, so the system is symmetric hyperbolic, compactly perturbed in the sense of the
Conventions, with background the static fluid `(ψ, u^i) = (0, 0)` at `ϱ = ϱ̄`, which solves the
equations where `g` is the Minkowski metric. Its classical solutions are those of §10.1.

Route: the equations of §10.1 lie in `ℝ ⊕ u^⊥`, so pairing loses nothing; the form `B_ζ` is
symmetric by inspection. Write `ζ = a u♭ + ζ_⊥` with `ζ_⊥ ∈ u^⊥` (so `a = −u^αζ_α`); then
`g^{−1}(ζ, ζ) = −a² + |ζ_⊥|²`, and `|ζ_⊥·δu| ≤ |ζ_⊥||δu|` on `u^⊥`, where `g` is positive. So
`|B_ζ − (u^αζ_α)(c_s^{−2}δψ² + |δu|²)| ≤ 2|ζ_⊥||δψ||δu|`, and the form is definite when
`|ζ_⊥| < |a|/c_s`. For timelike `ζ`, `|ζ_⊥| < |a| ≤ |a|/c_s` since `c_s ≤ 1`.

*Needs:* §10.1; the Conventions' compactly perturbed systems.

**Checks.**

- The stiff fluid `p = ϱ`: `c_s = 1`, and the definiteness condition `|ζ_⊥| < |a|` is exactly that
  `ζ` is timelike.
- Radiation `p = ϱ/3`: `c_s = 3^{−1/2}`, and the form is definite on the larger cone
  `|ζ_⊥| < 3^{1/2}|a|`, which contains all timelike covectors.

### 10.3 Local well-posedness

Let `s > 5/2` and `0 < c_s ≤ 1` on the range of `ϱ` considered. Prove (own route): for data
`(ϱ₀, u₀^i)` on `{t = 0}` with `ϱ₀ − ϱ̄, u₀^i ∈ Hˢ` and `ϱ₀` in a compact subset of the interval
where `p′ > 0`, the relativistic Euler equations have a unique classical solution on `[0, T] × ℝ³`
with `ϱ − ϱ̄, u^i ∈ C([0, T]; Hˢ)`, depending continuously on the data, with the continuation
criterion of §3.3.

Route: §§3.2–3.3 for the compactly perturbed system of §10.2, with the background static fluid;
`ψ` is a smooth increasing function of `ϱ`, so `ψ − 0 ∈ Hˢ` exactly when `ϱ − ϱ̄ ∈ Hˢ` by §2.2.

*Needs:* §2.2, §§3.2–3.3, §10.2.

**Checks.**

- Minkowski space and data close to the static fluid: the solution exists on a time of order
  `1/‖(ϱ₀ − ϱ̄, u₀)‖_s` by §3.5's lifespan bound applied to the autonomous system.
- A metric `η + h` with `h` decaying like `1/|x|` but not compactly supported is outside the
  hypothesis: the static fluid is then not a solution near infinity, and the background of the
  Conventions does not exist.

### 10.4 Sound cones inside light cones

Prove (own route): the characteristic covectors of the system of §10.2 are those with
`u^αζ_α = 0` (the flow lines) and those with `(u^αζ_α)² = c_s²|ζ_⊥|²`, the *sound cone*. If
`c_s ≤ 1` the sound cone lies outside the light cone in the cotangent space: every characteristic
covector is spacelike or null. Hence domains of dependence for §10.3's solutions, by
CompressibleEulerEquations §6.2 applied to the autonomous form of the Conventions, are those of any
continuous field of round cones containing the light cones of `g`, as in §8.4: signals travel no
faster than light.

Route: the form `B_ζ` of §10.2 is degenerate exactly on the two sets named; on the sound cone
`g^{−1}(ζ, ζ) = −a² + |ζ_⊥|² = (c_s^{−2} − 1)a² ≥ 0`, and on the flow-line set `a = 0`.

*Needs:* §8.4, §10.2, §10.3; CompressibleEulerEquations §6.2.

**Checks.**

- `c_s = 1`: the sound cone is the light cone.
- `c_s > 1` would make the sound cone covectors at `|ζ_⊥| < |a|`, timelike ones, characteristic,
  so `dt` could fail to be non-characteristic for boosted flows; this is why §§10.2–10.4 assume
  `c_s ≤ 1`, a causal equation of state.

### Dependencies

Layers 2, 3 and 8; CompressibleEulerEquations §6.2.

## Downstream consumers

No roadmap in this repository consumes this one. Its intended consumers are elastodynamics and
electromagnetism in the time domain (Layers 7 and 9), the Cauchy problem of general relativity
with its matter models (Layers 8 and 10), the stability of Minkowski space in wave coordinates,
which builds on the quasilinear wave equations of Layer 8, the formation of shocks in quasilinear
wave equations and in the Euler equations (Layer 8), and roadmaps on fluid dynamics that take up
the viscous low Mach limit and magnetohydrodynamics beyond its local theory (Layers 4 and 5).

## Scope and ownership

This roadmap owns:

- Kato's theorem for quasilinear evolution equations, in the form along Lipschitz paths, with the
  Lipschitz dependence in `X` (Layer 1); the linear evolution families are
  LinearHyperbolicCauchyProblems Layer 12;
- the matrix forms of the product and commutator estimates on `Hˢ`, the commutator estimates with
  coefficients one order smoother and with `Λ`, composition for states in an open set, and the
  Bona–Smith mollifier bounds (Layer 2); the scalar tame product, Kato–Ponce and algebra estimates
  are IncompressibleFluids §3.3, their `Lᵖ` forms DispersiveHarmonicAnalysis §§3.1–3.2, and the
  composition estimate GeometricWaveEquations §3.4;
- the local theory of quasilinear symmetric hyperbolic systems on `ℝⁿ` at every real order
  `s > n/2 + 1`, for autonomous and compactly perturbed systems: energy estimates, existence,
  uniqueness, persistence, continuous dependence, continuation, failure of uniform continuity,
  weak–strong uniqueness and the lifespan of small solutions (Layer 3); the integer-order theory,
  also for periodic data, is CompressibleEulerEquations Layer 7, and domains of dependence are its
  §6.2;
- the low Mach number limit of the isentropic Euler equations: uniform existence, the
  incompressible limit for well-prepared data, and the dispersion of sound waves on `ℝ³`
  (Layer 4); the incompressible Euler equations are IncompressibleFluids §6.3;
- Friedrichs-symmetrizable systems, the real-order theory of conservation laws with a convex
  entropy and of the Euler equations, and the local theory of ideal magnetohydrodynamics (Layer
  5); entropy symmetrization is HyperbolicSystemsOfConservationLaws §1.2;
- the symmetrization in the sound speed, the local theory of compactly supported gases, and the
  virial blow-up theorems for the Euler equations (Layer 6);
- regularly hyperbolic second-order systems, Gårding's inequality on `ℝⁿ` for uniformly continuous
  coefficients, the generation of their linearized groups, and their local theory in `H^{s+1} × Hˢ`
  (Layer 7);
- the local theory, finite speed and continuation for quasilinear wave equations (Layer 8);
- hyperelastic materials and the local theory of nonlinear elastodynamics near a stress-free state
  (Layer 9);
- the relativistic Euler equations on a fixed spacetime: decomposition, symmetric hyperbolic form,
  local theory and sound cones (Layer 10).

Out of scope:

- local theory below `s = n/2 + 1` by Strichartz estimates (Bahouri–Chemin, Tataru,
  Smith–Tataru), and the theory with bounded `L²` curvature;
- the physical vacuum boundary of the Euler equations, as a free boundary problem;
- the non-isentropic low Mach limit with general data (Métivier–Schochet) and low Mach limits of
  viscous flows, which belong to roadmaps on fluid dynamics;
- magnetohydrodynamics beyond the local theory of §5.3;
- boundaries and initial-boundary value problems, and periodic carriers at real order;
- global existence, null conditions and the stability of Minkowski space;
- the Newtonian limit of the relativistic Euler equations, and metrics that are not Minkowski
  outside a compact set in Layer 10;
- Kato's continuous dependence in `Y` for the abstract theorem under its own hypotheses (§1.3).

For comparison only: CompressibleEulerEquations §4.3 (the integer-order calculus) and §7.3
(uniformly local data), LinearHyperbolicCauchyProblems §7.1 (scalar second-order equations),
SemilinearWaveEquations §2.4 and §6.3 (classical solutions and small data), and
DispersiveHarmonicAnalysis §§3.1–3.2 (the Kato–Ponce inequalities in `Lᵖ`).

## Exact supplier contracts

### From Mathlib

At the revision `9a422c5` pinned by the content repository's `lake-manifest.json`:

- `BesselPotentialSpace`, `TemperedDistribution.MemSobolev` and
  `TemperedDistribution.fourierMultiplierCLM`: the spaces `Hˢ` and the mollifiers, used in the
  Conventions, Layer 2, §3.4 and `Suggested.lean`.
- `EuclideanSpace`, `Matrix.PosDef` and `Matrix.IsHermitian`: states and coefficient matrices,
  used in the Conventions and `Suggested.lean`.
- `norm_le_gronwallBound_of_norm_deriv_right_le`: Grönwall's inequality in §1.1, §§3.2–3.3, §5.3 and
  §8.2.
- `ContractingWith.fixedPoint`: the fixed point of §1.2.
- `ContDiffBump` and `MeasureTheory.convolution`: the cutoffs of §2.2 and §7.2 and the mollifiers of
  §8.4.
- `UnitAddTorus.mFourierCoeff`: the Fourier series of §2.2.
- `IsCoercive.continuousLinearEquivOfBilin`: the Lax–Milgram theorem in §7.1.
- `MeasureTheory.tendsto_integral_of_dominated_convergence`: the limits of §1.1 and the little-o
  bounds of §2.3.
- `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`: the Cauchy–Schwarz inequality in §6.3.
- `ConvexOn`: the convex pressure of §6.3 and `Suggested.lean`.
- `ContDiffAt.isSymmSndFDerivAt` and `NormedSpace.exp`: the symmetry and frame indifference of
  §9.1.
- `LinearPMap`: the generators of Layer 1 and §7.1.

### From Tau Ceti

At the revision `f98bd9c` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `TauCeti.CoordinateSpace` (`Analysis/Calculus/CoordinateDeriv.lean`): space, used in the
  Conventions and `Suggested.lean`.
- `TauCeti.QuasilinearSystem`, `TauCeti.QuasilinearSystem.IsClassicalSolution`,
  `TauCeti.QuasilinearSystem.symbol` and `TauCeti.QuasilinearSystem.Dominates`
  (`Analysis/PDE/SymmetricHyperbolic/Quasilinear.lean`): quasilinear symmetric hyperbolic systems,
  their classical solutions, symbols and dominating cones, used in the Conventions, Layer 3 and
  `Suggested.lean`.
- `TauCeti.CompressibleEuler.BarotropicEquationOfState`,
  `TauCeti.CompressibleEuler.BarotropicEquationOfState.polytropic`,
  `TauCeti.CompressibleEuler.BarotropicEquationOfState.toEquationOfState`,
  `TauCeti.CompressibleEuler.BarotropicEquationOfState.soundSpeed` and
  `TauCeti.CompressibleEuler.EquationOfState`
  (`Analysis/PDE/CompressibleEuler/EquationOfState.lean`), and
  `TauCeti.CompressibleEuler.EquationOfState.IsSolution`
  (`Analysis/PDE/CompressibleEuler/Solution.lean`): equations of state and classical solutions of
  the Euler equations, used in Layers 4–6 and `Suggested.lean`.
- `TemperedDistribution.exists_besselPotential_smul_eq_and_norm_sub_smul_le`
  (`Analysis/Sobolev/BesselPotential/KatoPonce.lean`),
  `TemperedDistribution.exists_norm_toBesselPotentialSpace_smul_le`
  (`Analysis/Sobolev/BesselPotential/TameProduct.lean`) and
  `TemperedDistribution.exists_norm_toBesselPotentialSpace_mul_le`
  (`Analysis/Sobolev/BesselPotential/Algebra.lean`):
  the Kato–Ponce commutator, the tame product and the algebra estimate on `Hˢ`, used in §2.1.
- `TemperedDistribution.exists_besselPotential_fourierMultiplierCLM_eq_and_norm_le_and_tendsto`
  (`Analysis/Sobolev/BesselPotential/Friedrichs.lean`): the Friedrichs mollifier on `Hˢ`, used in
  §2.3.
- `BesselPotentialSpace.isCompactOperator_smulLeftContDiffMapSupportedIn`
  (`Analysis/Sobolev/BesselPotential/CompactEmbedding.lean`): the compact embedding into `C¹` on
  compact sets, used in §4.3 and §4.4.
- `TauCeti.IsEulerHsSolution` (`Analysis/PDE/Incompressible/EulerHsSolution.lean`): `Hˢ` solutions
  of the incompressible Euler equations, used in §4.3 and `Suggested.lean`.
- `BesselPotentialSpace.inclusionLp` (`Analysis/Sobolev/BesselPotential/Inclusion.lean`): elements
  of `Hˢ`, `s ≥ 0`, as `L²` functions, used in the Conventions and `Suggested.lean`.
- `TauCeti.Semigroups.StronglyContinuousSemigroup` (`Analysis/Semigroups/Basic.lean`) and
  `TauCeti.Semigroups.StronglyContinuousSemigroup.generator`
  (`Analysis/Semigroups/Generator/Basic.lean`): semigroups and generators, used in Layer 1 and
  `Suggested.lean`.
- `TauCeti.Semigroups.exists_contractionSemigroup_generator_eq_iff`
  (`Analysis/Semigroups/Generation/LumerPhillips.lean`): the Lumer–Phillips theorem, used in §7.1.

### From TauCetiRoadmap.LinearHyperbolicCauchyProblems

`Suggested.lean` does not import it.

- §6.4: the Cauchy problem in `Hˢ` for symmetrizable systems, consumed in §3.2.
- §§12.1–12.3: stable families, Kato's linear theorem with the invariance of `Y`, and Duhamel's
  formula, consumed in Layer 1 and §7.3.

### From TauCetiRoadmap.CompressibleEulerEquations

`Suggested.lean` does not import it; it uses the library's `QuasilinearSystem` and Euler
equations.

- §1.2 and §1.3: the Euler equations and the equivalence of their classical solutions, consumed in
  §4.2, §5.2 and Layer 6.
- §2.1: quasilinear symmetric hyperbolic systems, consumed in the Conventions.
- §2.2: the Euler symmetrizers, the acoustical cone map and the equivalence of classical solutions,
  consumed in §5.2, §5.3 and §6.3.
- §3.2: cone fields, causal curves and limit curves, consumed in §8.4.
- §5.1: the energy identity of linear symmetric hyperbolic operators, consumed in §3.1.
- §6.2: uniqueness on domains of dependence, consumed in §3.2, §6.3, §8.4 and §10.4.
- §7.1 and §7.2: the integer-order local theory, consumed in §3.2 (its route) and §5.2.

### From TauCetiRoadmap.HyperbolicSystemsOfConservationLaws

`Suggested.lean` does not import it.

- §1.1: entropy pairs and the shallow water entropy, consumed in §5.1.
- §1.2: Friedrichs–Lax symmetrization and entropy variables, consumed in §3.5 and §5.1.
- §1.4: relative entropy and weak–strong uniqueness, consumed in §3.5 and §5.1.

### From TauCetiRoadmap.IncompressibleFluids

`Suggested.lean` does not import it.

- §1.2: the Leray projection, consumed in §4.3 and §4.4.
- §3.3: the tame product, Kato–Ponce and algebra estimates and the embeddings of `Hˢ`, consumed in
  the Conventions, Layer 2, §3.2, §3.5 and §7.3.
- §3.4: Aubin–Lions compactness, consumed in §4.3.
- §6.3: local well-posedness of the incompressible Euler equations in `Hˢ`, consumed in §4.3 and
  §4.4.

### From TauCetiRoadmap.GeometricWaveEquations

`Suggested.lean` does not import it.

- §3.4: the composition estimate at real order, consumed in §2.2.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

`Suggested.lean` does not import it.

- §1.2: the Littlewood–Paley characterization of `Hˢ`, consumed in §2.1, §2.2 and §8.2.

### From TauCetiRoadmap.PDE

`Suggested.lean` does not import it.

- §1.4: Sobolev embeddings on `ℝⁿ`, consumed in §8.2.
- §7.1: the dyadic partition and Bernstein's inequality, consumed in §2.1 and §8.2.
- §7.2: Besov and Hölder–Zygmund spaces and their Bernstein embeddings, consumed in §2.1 and §8.2.
- §2.3: Calderón–Zygmund theory (the Riesz transforms on `Lᵖ`), consumed in §4.4.
- §7.3: Bony's decomposition and the paraproduct and resonant estimates, consumed in §2.1.
- §8.3: the wave Strichartz estimates, consumed in §4.4.

### From TauCetiRoadmap.EllipticSystemsAndElasticity

`Suggested.lean` does not import it.

- The Conventions (elasticity tensors and their symmetries), consumed in §9.1.
- §1.1: the Legendre and Legendre–Hadamard conditions, consumed in §7.1 and §9.1.
- §1.3: Gårding's inequality, consumed in §7.2.

### From TauCetiRoadmap.SemilinearWaveEquations

`Suggested.lean` does not import it.

- §2.4 and §6.3: classical solutions and quasilinear small data, compared in §8.2 and §8.3.

## References

- A. M. Anile, *Relativistic Fluids and Magneto-fluids*, Cambridge University Press, 1989.
- S. Benzoni-Gavage and D. Serre, *Multi-dimensional Hyperbolic Partial Differential Equations:
  First-order Systems and Applications*, Oxford University Press, 2007. Chapter 10.
- J. L. Bona and R. Smith, The initial-value problem for the Korteweg–de Vries equation, *Phil.
  Trans. R. Soc. Lond. A* 278 (1975).
- L. Hörmander, *Lectures on Nonlinear Hyperbolic Differential Equations*, Springer, 1997. Chapter
  VI.
- T. J. R. Hughes, T. Kato and J. E. Marsden, Well-posed quasi-linear second-order hyperbolic
  systems with applications to nonlinear elastodynamics and general relativity, *Arch. Rational
  Mech. Anal.* 63 (1977).
- T. Kato, The Cauchy problem for quasi-linear symmetric hyperbolic systems, *Arch. Rational Mech.
  Anal.* 58 (1975) (cited as Kato 1975a).
- T. Kato, Quasi-linear equations of evolution, with applications to partial differential
  equations, in *Spectral Theory and Differential Equations*, Lecture Notes in Mathematics 448,
  Springer, 1975 (cited as Kato 1975b).
- T. Kato and G. Ponce, Commutator estimates and the Euler and Navier–Stokes equations, *Comm. Pure
  Appl. Math.* 41 (1988).
- S. Klainerman and A. Majda, Singular limits of quasilinear hyperbolic systems with large
  parameters and the incompressible limit of compressible fluids, *Comm. Pure Appl. Math.* 34
  (1981).
- A. Majda, *Compressible Fluid Flow and Systems of Conservation Laws in Several Space Variables*,
  Springer, 1984. Chapters 1–2.
- T. Makino, S. Ukai and S. Kawashima, Sur la solution à support compact de l'équation d'Euler
  compressible, *Japan J. Appl. Math.* 3 (1986).
- J. E. Marsden and T. J. R. Hughes, *Mathematical Foundations of Elasticity*, Prentice-Hall, 1983.
  Chapters 4 and 6.
- A. Pazy, *Semigroups of Linear Operators and Applications to Partial Differential Equations*,
  Springer, 1983. Chapter 6.
- T. C. Sideris, Formation of singularities in three-dimensional compressible fluids, *Comm. Math.
  Phys.* 101 (1985).
- C. D. Sogge, *Lectures on Non-linear Wave Equations*, 2nd ed., International Press, 2008. Chapter
  I.
- M. E. Taylor, *Partial Differential Equations* III, 2nd ed., Springer, 2011. Chapter 16.
- S. Ukai, The incompressible limit and the initial layer of the compressible Euler equation, *J.
  Math. Kyoto Univ.* 26 (1986).
