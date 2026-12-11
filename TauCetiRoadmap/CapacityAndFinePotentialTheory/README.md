# Roadmap: capacity and fine potential theory

**Summary.** Build classical potential theory on arbitrary open subsets of `ℝⁿ`, `n ≥ 2`:
superharmonic functions and their Riesz measures, Green functions of general open sets, Newtonian
and Green capacity, polar sets, balayage and harmonic measure, thinness and the fine topology, and
the solution of the Dirichlet problem on every bounded open set with Wiener's description of its
regular boundary points. On these foundations the roadmap builds the capacities of Sobolev and
Bessel potential spaces and the quasi-continuous representatives of `H¹` functions. It treats
divergence-form operators with bounded measurable coefficients through their Green functions, and
studies the Martin boundary and behaviour at infinity.

The headline theorems are these.

- **Riesz decomposition.** On a Greenian open set every superharmonic function with a harmonic
  minorant is the sum of the Green potential of its Riesz measure `−Δs` and its greatest harmonic
  minorant. Every open set is Greenian when `n ≥ 3`; a planar open set is Greenian exactly when its
  complement is not polar.
- **Capacity and polar sets.** Every compact set of positive Green capacity carries a unique
  equilibrium measure, whose potential is at most `1` everywhere and equal to `1` outside a polar
  subset of the set (Frostman). Capacity is a Choquet capacity, so Borel sets are capacitable. A set
  is polar, contained in the `−∞` set of a subharmonic function, exactly when its outer capacity is
  zero. Polar
  sets are removable for superharmonic functions bounded below. When `n ≥ 3`, sets of finite
  `(n − 2)`-dimensional Hausdorff measure are polar and compact sets of Hausdorff dimension greater
  than `n − 2` are not.
- **The Dirichlet problem on every bounded open set.** Every continuous boundary datum is resolutive
  in the sense of Perron, Wiener and Brelot, which defines harmonic measure. A boundary point is
  regular exactly when the complement is not thin there. The irregular points form a polar set
  (Kellogg's theorem). **Wiener's criterion:** a set `A` is thin at `ξ` exactly when
  `Σ_k cap*(A ∩ {2^{−k−1} ≤ |x − ξ| ≤ 2^{−k}}) / cap(B̄(ξ, 2^{−k})) < ∞`, the capacities being taken
  relative to `B(ξ, 1)` and `cap*` being the outer capacity, in every dimension `n ≥ 2`. Keldysh
  proved that the generalized solution is the only positive linear extension of the classical one;
  Keldysh's stability theorem and Walsh's harmonic approximation in the plane follow from the same
  theory.
- **Function spaces.** The `Ḣ¹` capacity is the Newtonian capacity (`n ≥ 3`). Every `H¹` function
  has a quasi-continuous representative, unique outside a polar set, and `H¹₀(Ω)` is the space of
  `H¹(ℝⁿ)` functions vanishing quasi-everywhere outside `Ω` (Havin, Bagby, Hedberg).
- **Bounded measurable coefficients.** For `−div(A∇u)` with `A` bounded, measurable and uniformly
  elliptic, `n ≥ 3`: the Grüter–Widman Green function with `G ≤ K|x − y|^{2−n}`, the reverse bound
  when `|x − y| ≤ dist(y, ∂Ω)/2`, and its weak-`Lᵖ` bounds; for symmetric `A`, the regular points
  are those of the Laplacian (Littman, Stampacchia, Weinberger); and the Dirichlet problem with
  measure data in Stampacchia's duality sense.
- **The Martin boundary and infinity.** Every positive harmonic function on a connected Greenian
  set is an integral of minimal Martin kernels against a unique measure; the half-space is worked
  out. The exterior Dirichlet problem is solved for complements of compact sets, with a free
  constant at infinity exactly when `n ≥ 3`. The roadmap proves Phragmén–Lindelöf theorems for
  subharmonic functions and, through the Krylov–Safonov theory, for non-divergence operators.

The roadmap rests on the [PDE](../PDE/README.md) roadmap. From it come the mean-value, maximum and
Harnack principles, the fundamental solution with the Green and Poisson kernels of balls and
half-spaces, Perron's method with barriers, weak solutions in `H¹₀`, the Aleksandrov–Bakelman–Pucci
estimate, upper semicontinuous subharmonic functions in every dimension with their Riesz measures
on balls (added by [PR 3027](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3027)), and the
De Giorgi–Nash–Moser and Krylov–Safonov theories, which enter Layers 10 and 12.
[NewtonianPotentialAndKelvinTransform](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3343)
supplies the Kelvin transform and, for `n ≥ 3`, Newton's shell theorem and the behaviour of
harmonic functions at infinity. [FractalGeometry](../FractalGeometry/README.md) supplies the
energy criterion for Hausdorff dimension and its converse for compact sets, and
[ConvexAnalysisAndDuality](../ConvexAnalysisAndDuality/README.md) supplies Choquet's theorem and
the Choquet–Meyer theorem. The Lebesgue spine and the exterior cone of the PDE
roadmap serve as examples for Wiener's criterion.

Layers 1 and 2 build superharmonic functions, Green functions and the Riesz decomposition. Layer 3
treats capacity and Layer 4 polar sets, with the planar isolated singularities. Layer 5 treats
balayage, the Perron–Wiener–Brelot method and harmonic measure, and Layer 6 thinness, the fine
topology and Kellogg's theorem. Layer 7 proves Wiener's criterion, Keldysh's theorems and harmonic
approximation. Layers 8 and 9 treat the capacities of function spaces and quasi-continuity, and
Layer 10 divergence-form operators with bounded measurable coefficients. Layer 11 builds the Martin
boundary, and Layer 12 treats the exterior Dirichlet problem and Phragmén–Lindelöf theorems.

## Conventions

- **Space.** `n ≥ 2` and `E = ℝⁿ` with Lebesgue measure; in Lean `E = EuclideanSpace ℝ (Fin n)`
  with `2 ≤ n` as a hypothesis. `B(x, r)` is the open ball, `B̄(x, r)` the closed ball,
  `S(x, r)` the sphere, `|B₁|` the volume of the unit ball and `σ_{n−1} = n|B₁|` the area of the
  unit sphere. `Ω` is open, never assumed connected or bounded unless stated; `∂Ω` is its frontier,
  and `Ω ⋐ Ω′` means that `Ω` has compact closure in `Ω′`.
- **Fundamental solution.** `Φ(x) = |x|^{2−n}/((n − 2)σ_{n−1})` for `n ≥ 3` and
  `Φ(x) = −(2π)^{−1} log|x|` for `n = 2`, so that `−ΔΦ = δ₀` (the PDE roadmap's sign), with
  `Φ(0) = +∞`. These are Tau Ceti's `newtonianKernel n` for `n ≠ 2` and `planarNewtonianKernel` on
  `ℂ ≅ ℝ²`, which take a finite junk value at the pole. In Lean, `fundamentalSolution` is `⊤` at
  `0`, `newtonianKernel n` elsewhere for `n ≠ 2` and `−(2π)⁻¹ log‖x‖` for `n = 2`.
- **Extended values.** Superharmonic functions take values in `(−∞, +∞]` and subharmonic functions
  in `[−∞, +∞)`; in Lean both are `E → EReal`. Green functions, potentials, energies and capacities
  take values in `[0, +∞]`, in Lean `ℝ≥0∞`.
- **Means.** For a function `s` that is lower semicontinuous with values in `(−∞, +∞]` near
  `B̄(x, r)`, its mean `⨍_{B(x,r)} s` over the ball is the supremum of the means of the continuous
  functions `φ ≤ s` on `B̄(x, r)`; it equals the Lebesgue mean when `s` is integrable on the ball,
  and `+∞` otherwise. PDE §3.2a defines the mean of an upper semicontinuous function by the infimum
  over continuous majorants; the two definitions correspond under `s ↦ −s`. In Lean the mean is
  `ballMean`.
- **Harmonic functions** are Mathlib's: `HarmonicOnNhd h Ω` means `C²` with `Δh = 0` near each
  point of `Ω`. A **harmonic minorant** of `s` on `Ω` is a harmonic `h ≤ s` on `Ω`.
- **Superharmonic functions.** `s : Ω → (−∞, +∞]` is superharmonic on `Ω` when it is lower
  semicontinuous, is not `≡ +∞` on any connected component of `Ω`, and satisfies
  `s(x) ≥ ⨍_{B(x,r)} s` for every closed ball `B̄(x, r) ⊆ Ω`, `r > 0`. Equivalently `−s` is
  subharmonic in the sense of PDE §3.2a and not `≡ −∞` on any component (`IsSuperharmonicOn`,
  and `IsSubharmonicOn` for `−s`). The **Riesz measure** of
  `s` is the positive measure `μ_s = −Δs` (Layer 1).
- **Measures.** A measure on an open set is a positive Borel measure finite on compact subsets
  (a Radon measure); signed measures are stated as such. `supp μ` is the support. `δ_x` is the unit
  mass at `x`.
- **Green functions** are positive, `G_Ω(x, y) = Φ(x − y) − h_x(y)` with `−Δ_y G_Ω(x, ·) = δ_x`
  (Layer 2); they agree with Tau Ceti's ball, disk and half-space kernels. ComplexComparisonPartII
  C7.7 in PR 3027 uses the Green function `log|ζ − p| − h_p ≤ 0` of a bounded planar domain, which
  is `−2π G_Ω(p, ζ)` here.
- **Capacity** is normalized by `−ΔΦ = δ₀` with no further factor. The Newtonian capacity of
  `B̄(0, r)` is `(n − 2)σ_{n−1}r^{n−2}` (`4πr` in `ℝ³`). In the plane the Green capacity of
  `B̄(0, r)` relative to `B(0, R)` is `2π/log(R/r)`, the Dirichlet integral of the condenser with
  no factor `1/(2π)`, as in ClassicalArithmeticCompletion §6.42. The logarithmic capacity of plane
  compacts (ClassicalArithmeticCompletion §6.18, the transfinite diameter) is a different
  normalization and is not used.
- **Quasi-everywhere** (q.e.) means outside a polar set (Layer 4); before Layer 4 the exceptional
  sets are sets of capacity zero, which §4.1 identifies with polar sets.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, so that
  `𝓕(−Δu)(ξ) = 4π²|ξ|² 𝓕u(ξ)`.
- **Sobolev spaces.** `H¹(Ω) = W^{1,2}(Ω)` and `H¹₀(Ω)` are Tau Ceti's `W1p volume Ω 2` and
  `W1p0 volume Ω 2`; the norm of `H¹(ℝⁿ)` is `‖u‖²_{H¹} = ∫ (u² + |∇u|²)`. `W^{1,q}_0(Ω)` is
  `W1p0 volume Ω q`.
- **Operators.** In Layer 10, `L = −div(A∇·)` with `A` measurable, `A(x)ξ·ξ ≥ λ|ξ|²` and
  `|A(x)ξ| ≤ Λ|ξ|` for all `x` and `ξ` (the operator-bound hypotheses of PDE §5.4, transferred to
  its inverse-coercive form by PDE §4.1's adapter, with constants depending on `λ` and `Λ` only),
  not necessarily symmetric unless stated, and `L* = −div(Aᵀ∇·)`. In Layer 12 `L = a^{ij}∂_{ij}`
  with `a` measurable and symmetric, `λ|ξ|² ≤ a(x)ξ·ξ ≤ Λ|ξ|²` (the hypotheses of PDE §5.5), acting
  on strong solutions in `W^{2,n}_loc`. Bounds are written inline (Lean: `PDE.UniformlyEllipticOn`).
- **Reused letters.** `λ, Λ` are ellipticity constants, and `λ` is also a real level in §9.1; `K`
  is a compact set, and the Martin kernel in Layer 11; `ω` is harmonic measure, never the volume of
  the ball; `c` is a constant.
- **Constants** depend only on the data listed with them, and are quantified before the functions.

## Layer 1: superharmonic functions

### 1.1 Superharmonic functions

Define superharmonic functions as in the Conventions (`IsSuperharmonicOn` in `Suggested.lean`).
By PDE §3.2a (a) and its last item, applied to `−s`, a lower semicontinuous `s` is superharmonic
exactly when `−s` is subharmonic there and not `≡ −∞` on any component; the means of sub-mean-value
functions over balls and spheres are interchangeable. By PDE §3.2a, a superharmonic `s` is locally
integrable, finite almost everywhere, its means over `B(x, r)` and `S(x, r)` are nonincreasing in
`r` and tend to `s(x)`, and on a connected `Ω` it is constant if it attains its infimum. Prove:

- **Agreement.** A real-valued continuous `s` is superharmonic on `Ω` exactly when `−s` is
  `TauCeti.SubharmonicOn` on `Ω`; a `C²` function is superharmonic exactly when `−Δs ≥ 0`.
- **Operations.** `min(s₁, s₂)` and `a s₁ + b s₂` for `a, b ≥ 0` are superharmonic. The limit of
  an increasing sequence, or the supremum of an upward directed family, of superharmonic functions
  is superharmonic on each component where it is not `≡ +∞`.
- **Lower envelopes.** If `F` is a family of superharmonic functions on `Ω`, locally uniformly
  bounded below, then the lower semicontinuous regularization
  `û(x) = min(u(x), liminf_{y→x} u(y))` (`lscRegularization`)
  of `u = inf F` is superharmonic on each component where it is not `≡ +∞`, and `û ≤ u`.
- **Poisson modification.** If `B̄(a, r) ⊆ Ω`, the function equal to the Poisson integral
  `P_{a,r}[s]` on `B(a, r)` and to `s` elsewhere is superharmonic on `Ω`, harmonic on `B(a, r)`
  and `≤ s`. The Poisson integral of the lower semicontinuous `s|S(a,r)` is the increasing limit of
  those of continuous minorants (Tau Ceti's `ballPoissonIntegral`, PDE §3.4).
- **Smoothing.** If `s` is superharmonic on `Ω` and `φ_ε` is a radial mollifier supported in
  `B̄(0, ε)`, then `s ∗ φ_ε` is smooth and superharmonic on `{x ∈ Ω : dist(x, ℝⁿ ∖ Ω) > ε}`, and it
  increases to `s` as `ε ↓ 0`. The route is Tonelli's theorem for superharmonicity, and for the
  monotone convergence the spherical means of `s`, which are nonincreasing in the radius.
- **Minimum principle.** Let `s` be superharmonic on `Ω` and suppose `liminf_{x→ξ} s(x) ≥ 0` for
  every `ξ ∈ ∂Ω` and, when `Ω` is unbounded, `liminf_{|x|→∞} s(x) ≥ 0`. Then `s ≥ 0` on `Ω`.

*Needs:* PDE §3.2a (upper semicontinuous subharmonic functions); PDE §3.4 (the Poisson integral of
the ball); Tau Ceti `TauCeti.SubharmonicOn`, `TauCeti.ballPoissonIntegral`; Mathlib
`LowerSemicontinuousOn`, `EReal`, `InnerProductSpace.HarmonicOnNhd`, `ContDiffBump`,
`MeasureTheory.convolution`.

**Checks.**

- `Φ` is superharmonic on `ℝⁿ`: for `n = 2` its mean over `B(0, r)` is
  `−(2π)^{−1}(log r − 1/2)`, finite and `< Φ(0) = +∞`, and it is harmonic off `0`.
- `min(Φ, c)` is superharmonic for every real `c`; `max(Φ, c)` is not, for `c` a value of `Φ`:
  at a point of the sphere where `Φ = c` its ball means exceed `c`.
- For `n ≥ 3` (or on `B(0, 1)` when `n = 2`), `Φ/k` decreases to the function `u` equal to `+∞` at
  `0` and `0` elsewhere, which is not lower semicontinuous; its regularization `û` is `0`, which is
  superharmonic, and `û` and `u` differ only at `0`.
- The function equal to `0` on one of two disjoint balls and `+∞` on the other is excluded by the
  condition on components.

### 1.2 Potentials of measures

For a measure `μ` on `ℝⁿ` the **Newtonian potential** is `U^μ(x) = ∫ Φ(x − y) dμ(y)`
(`newtonianPotential`). Assume
`∫ (1 + |y|)^{2−n} dμ(y) < ∞` when `n ≥ 3` and that `μ` has compact support when `n = 2`. Prove:

- `U^μ` is superharmonic on `ℝⁿ` (with values in `(−∞, +∞]` when `n = 2`), harmonic off `supp μ`,
  locally integrable, and `−ΔU^μ = μ` in the sense of distributions:
  `∫ U^μ (−Δφ) = ∫ φ dμ` for `φ ∈ C_c^∞(ℝⁿ)`.
- Two measures with the same potential, finite at some point, are equal.

The route is lower semicontinuity by Fatou's lemma, `Φ` being bounded below on bounded sets. The
super-mean-value inequality comes by Tonelli's theorem from the spherical means of `Φ`: the mean of
`Φ(· − y)` over `S(x, r)` is `min(Φ(x − y), Φ(r e₁))`. For `n ≥ 3` this is Newton's shell theorem
(NewtonianPotentialAndKelvinTransform §4.1); for `n = 2` it is Mathlib's
`circleAverage_log_norm_sub_const_eq_posLog`. The distributional identity is Fubini's theorem with
`∫ Φ(x − y)(−Δφ)(x) dx = φ(y)`, Tau Ceti's `integral_laplacian_mul_newtonianKernel_sub` for
`n ≥ 3` and PDE §3.4's planar Newtonian potential theorem for `n = 2`.

*Needs:* §1.1; NewtonianPotentialAndKelvinTransform §4.1 (Newton's shell theorem); PDE §3.4 (the
Newtonian potential theorem); Tau Ceti `TauCeti.newtonianKernel`,
`TauCeti.planarNewtonianKernel`, `TauCeti.integral_laplacian_mul_newtonianKernel_sub`; Mathlib
`circleAverage_log_norm_sub_const_eq_posLog`, `MeasureTheory.lintegral_lintegral_swap`.

**Checks.**

- For the normalized surface measure `σ_r` of `S(0, r)`, `U^{σ_r}(x) = min(Φ(x), Φ(r e₁))`: constant
  inside, `Φ` outside. The outward flux of `∇U^{σ_r}` through `S(0, R)`, `R > r`, is `−1`, minus
  the mass of `σ_r`.
- Lebesgue measure on `ℝ³` fails `∫ (1 + |y|)^{−1} dy < ∞`, and its potential is `≡ +∞`.

### 1.3 The Riesz measure and the local Riesz decomposition

By PDE §3.4a (a) applied to `−s`, the distributional Laplacian of a superharmonic `s` on `Ω` is
`−μ_s` for a measure `μ_s` on `Ω`, the **Riesz measure**. For `B̄(a, R) ⊆ Ω` and `x ∈ B(a, R)`,
`s(x) = P_{a,R}[s](x) + ∫_{B(a,R)} G_{a,R}(x, y) dμ_s(y)`. Prove:

- **Local Riesz decomposition.** For every open `V ⋐ Ω`, `s = U^{μ_s|V} + h_V` on `V` with `h_V`
  harmonic on `V` (`exists_riesz_decomposition_local` in `Suggested.lean`).
- `s` is harmonic on an open set `W ⊆ Ω` exactly when `μ_s(W) = 0` and `s < +∞` on `W`.

The route is Weyl's lemma (PDE §3.1; Tau Ceti's `harmonicOnNhd_iff_weaklyHarmonicOn`) for
`s − U^{μ_s|V}`, whose distributional Laplacian vanishes on `V`. This gives a harmonic `h_V` equal
to it almost everywhere. Then `s` and `U^{μ_s|V} + h_V` are superharmonic and equal almost
everywhere, hence equal, each being the limit of its ball means (§1.1).

*Needs:* §§1.1–1.2; PDE §3.4a (the Riesz representation on balls); PDE §3.1 (Weyl's lemma); Tau Ceti
`TauCeti.harmonicOnNhd_iff_weaklyHarmonicOn`.

**Checks.**

- `s = Φ(· − a)`: `μ_s = δ_a`; for `n = 2`, PDE §3.4a's Check `Δ log|x| = 2πδ₀` gives the same.
- `s = −|x|²` on `ℝ³`: `μ_s = 6 dx`. On `V = B(0, 1)`,
  `U^{μ_s|V}(x) = 6∫_{B(0,1)} dy/(4π|x − y|) = 3 − |x|²` for `|x| ≤ 1`, and `h_V = −3`.

### Dependencies

PDE §§3.1, 3.2a, 3.4 and 3.4a; NewtonianPotentialAndKelvinTransform §4.1; Tau Ceti's continuous
subharmonic functions, Newtonian kernels, Poisson integral of the ball and Weyl's lemma; Mathlib's
semicontinuity, extended reals, harmonic functions, bump functions, convolution, circle averages
and Tonelli's theorem.

## Layer 2: Green functions

### 2.1 Greenian sets and the Green function

An open `Ω` is **Greenian** when, for every `x ∈ Ω`, `Φ(· − x)` has a harmonic minorant on `Ω`
(`IsGreenian`). Then `Φ(· − x)` has a greatest harmonic minorant `h_x`
(`greatestHarmonicMinorant`), and the **Green function**
is `G_Ω(x, y) = Φ(x − y) − h_x(y)` (`greenFunction`), with `G_Ω(x, x) = +∞`. Prove:

- **Greatest harmonic minorants.** A superharmonic `s` with a harmonic minorant on `Ω` has a
  greatest one, the upper envelope of its subharmonic minorants. The route is Perron's argument:
  the family is closed under maxima and Poisson modification (§1.1), as in Tau Ceti's
  `harmonicOnNhd_perronSolution`, and the Harnack principle (PDE §3.3) makes the envelope harmonic.
- **Which sets are Greenian.** Every open set is Greenian when `n ≥ 3`, since `0` is a harmonic
  minorant of `Φ > 0` (`isGreenian_of_three_le`). A bounded planar open set is Greenian, the
  constant `−(2π)^{−1} log diam Ω` being a minorant. `ℝ²` and `ℝ² ∖ {0}` are not.
- **Properties.** On a Greenian `Ω`:
  - `G_Ω(x, ·)` is superharmonic on `Ω`, harmonic on `Ω ∖ {x}`, positive on the component of `x`
    and `0` on the other components;
  - its greatest harmonic minorant is `0`;
  - `G_Ω(x, y) = G_Ω(y, x)` (`greenFunction_symm`);
  - `Ω₁ ⊆ Ω₂` gives `G_{Ω₁} ≤ G_{Ω₂}`, and `Ω_k ↑ Ω` gives `G_{Ω_k} ↑ G_Ω`;
  - `G_Ω` is lower semicontinuous on `Ω × Ω` and continuous off the diagonal;
  - for bounded `Ω` and `ξ ∈ ∂Ω` with a barrier (`TauCeti.IsBarrier`), `G_Ω(x, y) → 0` as
    `y → ξ`.
- **Agreement.** `G_{B(0,1)} = ballGreenKernel n` for `n ≠ 2` (`greenFunction_unitBall`) and
  `planarGreenKernelDisk` for `n = 2`. The Green function of the half-space is
  `halfSpaceGreenKernel n` for `n ≠ 2` and PDE §3.4's half-plane kernel for `n = 2`. The library
  kernel `Φ(x − ·) − (corrector)` is nonnegative, so the corrector is a harmonic minorant. It is the
  greatest: for another minorant `h`, the difference `h − (corrector)` is at most the kernel, which
  tends to `0` at the boundary and, for the half-space in every `n ≥ 2`, at infinity. The maximum
  principle (§1.1) then gives `h ≤ (corrector)`.

§4.2 proves that a planar open set is Greenian exactly when its complement is not polar.

*Needs:* §1.1; PDE §3.3 (the Harnack principle); PDE §3.4 (the Green kernels of balls, disks and
half-spaces, barriers); Tau Ceti `TauCeti.harmonicOnNhd_iSup_of_monotone`,
`TauCeti.harmonicOnNhd_perronSolution`, `TauCeti.ballGreenKernel`,
`TauCeti.planarGreenKernelDisk`, `TauCeti.halfSpaceGreenKernel`, `TauCeti.IsBarrier`.

**Checks.**

- `n = 3`: `G_{B(0,1)}(0, y) = (4π)^{−1}(|y|^{−1} − 1)`; `n = 2`:
  `G_{B(0,1)}(0, y) = (2π)^{−1} log(1/|y|)`, which is `−(2π)^{−1}` times PR 3027's
  ComplexComparisonPartII C7.7 function `log|y|` at `p = 0`.
- `ℝ² ∖ {0}` is not Greenian. A harmonic `h ≤ Φ(· − x)` on `ℝ² ∖ {0}` is bounded above near `0`,
  so its coefficient `c` of `log|y|` in the Laurent form is `≥ 0`. It is at most
  `−(2π)^{−1} log|y| + C` near `∞`, which forces `c ≤ −(2π)^{−1}`.
- The half-space `H = {x_n > 0}`, `n = 3`: `G_H(x, y) = (4π)^{−1}(|x − y|^{−1} − |x − y*|^{−1})`
  with `y*` the reflection of `y`, which vanishes for `y ∈ ∂H`.

### 2.2 Green potentials and the Riesz decomposition

For a measure `μ` on a Greenian `Ω` the **Green potential** is
`G_Ω μ(x) = ∫ G_Ω(x, y) dμ(y)` (`greenPotential`). A **potential** is a superharmonic `s ≥ 0` whose
greatest harmonic minorant is `0`. Prove:

- On each component of `Ω`, `G_Ω μ` is either `≡ +∞` or a potential with Riesz measure `μ`. On a
  connected `Ω`, the second case holds exactly when `∫ min(1, G_Ω(x₀, y)) dμ(y) < ∞` for some
  (every) `x₀ ∈ Ω`.
- **Riesz decomposition.** If `s` is superharmonic on a Greenian `Ω` and has a harmonic
  minorant, then `s = G_Ω μ_s + h` with `h` the greatest harmonic minorant of `s`
  (`riesz_decomposition`). In particular a superharmonic `s ≥ 0` is a potential exactly when
  `s = G_Ω μ_s`.
- **Uniqueness.** A potential determines its Riesz measure, and `G_Ω μ = G_Ω ν < +∞` somewhere on
  each component gives `μ = ν`.

The route of the decomposition follows Armitage–Gardiner, Chapter 4. On `V_k ⋐ Ω` increasing to
`Ω`, §1.3 gives `s = U^{μ_s|V_k} + h_k`. Replace `U` by `G_Ω`, the difference `Φ − G_Ω` being
harmonic. The functions `s − G_Ω(μ_s|V_k)` are superharmonic and decrease to a harmonic minorant of
`s`. This minorant is the greatest, since `G_Ω(μ_s|V_k)` is a potential.

*Needs:* §§1.1–1.3, §2.1.

**Checks.**

- `s = 1 − |x|²` on `B(0, 1)`: `μ_s = 2n dx` and `G_{B(0,1)}(2n dx) = 1 − |x|²`, the solution of
  `−Δu = 2n` vanishing on the sphere, so `s` is a potential.
- `s = x_n` on the half-space is positive and harmonic: `μ_s = 0` and `s` is its own greatest
  harmonic minorant; it is not a potential.
- `n = 2`, `Ω = B(0, 1)`: `G_Ω(δ₀)` is finite off `0`, while for `μ = Σ_k 2^k δ_{p_k}` with
  `|p_k| = 1 − 4^{−k}`, `∫ min(1, G_Ω(0, y)) dμ = Σ_k 2^k (2π)^{−1} log(1/|p_k|)`, a series whose
  terms are of order `2^{−k}`, so `G_Ω μ` is a potential.

### Dependencies

Layer 1; PDE §3.3 and §3.4; Tau Ceti's Harnack principle, Perron's method and its barriers, and the
Green kernels of balls, disks and half-spaces.

## Layer 3: capacity

Throughout `Ω` is Greenian and `G = G_Ω`.

### 3.1 Energy

The **mutual energy** of measures `μ, ν` on `Ω` is `I(μ, ν) = ∫∫ G(x, y) dμ(x) dν(y)` and the
**energy** is `I(μ) = I(μ, μ)` (`greenEnergy`). For signed measures `σ = μ − ν` with `I(μ)` and
`I(ν)` finite, `I(σ) = I(μ) − 2I(μ, ν) + I(ν)`. Prove:

- **Positive definiteness.** `I(σ) ≥ 0`, with equality only for `σ = 0` (the energy principle);
  hence `I(μ, ν) ≤ I(μ)^{1/2} I(ν)^{1/2}`, and the finite-energy measures form a pre-Hilbert space
  for `I(σ)^{1/2}`.
- **Lower semicontinuity.** On measures carried by a fixed compact `K ⊂ Ω`, `μ ↦ I(μ)` is lower
  semicontinuous for weak convergence.

The route goes through the Dirichlet integral. Exhaust `Ω` by bounded open sets `Ω_k ↑ Ω` with
smooth boundary, so that every boundary point of `Ω_k` has an exterior ball and a barrier
(`TauCeti.isBarrier_newtonianKernel_sub`). For `σ` with a `C_c^∞(Ω_k)` density, `u = G_{Ω_k}σ` is
`Φ ∗ σ` minus a harmonic function, so it is smooth with `−Δu = σ` (PDE §3.4's Newtonian potential
theorem), and it tends to `0` at `∂Ω_k` (§2.1). With `φ_ε(t) = sign(t)(|t| − ε)⁺`, the function
`φ_ε(u)` is Lipschitz with compact support in `Ω_k`, and integration by parts gives
`∫ φ_ε(u) σ = ∫_{|u|>ε} |∇u|²`. Letting `ε → 0`, `I_{Ω_k}(σ) = ∫ u σ = ∫|∇u|² ≥ 0`, with equality
only when `u` is constant on each component, hence `u = 0` and `σ = 0`. Pass to `Ω` by the
monotone convergence `G_{Ω_k} ↑ G_Ω` (§2.1), then to general `σ` by mollification and lower
semicontinuity. For `n ≥ 3` and `Ω = ℝⁿ` it is also Plancherel's theorem with
`𝓕Φ(ξ) = (4π²|ξ|²)^{−1} > 0`.

*Needs:* §2.1; PDE §3.4 (the Newtonian potential theorem); Tau Ceti
`TauCeti.isBarrier_newtonianKernel_sub`; Mathlib `MeasureTheory.Lp.fourierTransformₗᵢ`.

**Checks.**

- `n ≥ 3`, `Ω = ℝⁿ`: `I(σ_r) = Φ(r e₁)` for the normalized surface measure of `S(0, r)` (§1.2).
- A unit mass has infinite energy, as does every measure with an atom.

### 3.2 Equilibrium measures and the capacity of compact sets

For a compact `K ⊂ Ω`, define the **capacity** `cap_Ω(K)` as the supremum of `μ(K)` over measures
`μ` carried by `K` with `Gμ ≤ 1` on `Ω` (`greenCapacity`). For `n ≥ 3` and `Ω = ℝⁿ` it is the
**Newtonian capacity** `cap(K)`. Prove:

- **Energy form.** `cap_Ω(K) = 1/inf{I(μ) : μ a probability measure on K}`, with `1/∞ = 0`.
- **Frostman's theorem.** If `cap_Ω(K) > 0` there is a unique measure `μ_K` on `K`, the
  **equilibrium measure**, with `Gμ_K ≤ 1` on `Ω`, `Gμ_K = 1` on `K` outside a subset all of whose
  compact subsets have capacity zero, and `μ_K(K) = I(μ_K) = cap_Ω(K)`
  (`exists_equilibriumMeasure`). `Gμ_K = 1` on the interior of `K`.
- **Continuity principle.** If `μ` has compact support in `Ω` and `Gμ|_{supp μ}` is continuous at
  `x₀ ∈ supp μ`, then `Gμ` is continuous at `x₀`.
- **Maximum principle** (Frostman). If `μ` has compact support in `Ω` and `Gμ ≤ M` on `supp μ`, then
  `Gμ ≤ M` on `Ω`. The route: by Lusin's theorem take compact `K_j ↑` in `supp μ` with
  `μ(supp μ ∖ K_j) → 0` and `Gμ_j|_{K_j}` continuous, `μ_j = μ|_{K_j}`. By the continuity principle
  `Gμ_j` is continuous on `Ω`. Then `(Gμ_j − M)⁺` is subharmonic on `Ω`, since it is `0` on `K_j`,
  where it is a minimum, and `Gμ_j` is harmonic off `K_j`. It is majorized by the potential `Gμ_j`,
  so it is `0` (§2.2: a potential has greatest harmonic minorant `0`). Let `j → ∞`.
- **Dirichlet principle.** `cap_Ω(K) = inf{∫_Ω |∇u|² : u ∈ C_c^∞(Ω), u ≥ 1 on K}`.
- **Monotonicity.** `cap_Ω(K)` increases with `K` and decreases as `Ω` grows. For `n ≥ 3` and
  `K ⊂ B(0, R)`, `cap_{B(0,R′)}(K) ↓ cap(K)` as `R′ → ∞`.

*Needs:* §3.1, §1.1, §2.2; PDE §4.2 (weak solutions in `H¹₀`, for the Dirichlet principle).

**Checks.**

- `n ≥ 3`: `cap(B̄(0, r)) = (n − 2)σ_{n−1}r^{n−2}` (`greenCapacity_closedBall`), with `μ_K` the
  uniform measure on `S(0, r)` of that mass; its potential is `min(1, (r/|x|)^{n−2})`, whose
  Dirichlet integral is the same number.
- The condenser `B̄(0, r) ⊂ B(0, R)`: `cap_{B(0,R)}(B̄(0, r)) = (n − 2)σ_{n−1}/(r^{2−n} − R^{2−n})`
  for `n ≥ 3` and `2π/log(R/r)` for `n = 2`, the Dirichlet integrals of
  `(|x|^{2−n} − R^{2−n})/(r^{2−n} − R^{2−n})` and `log(R/|x|)/log(R/r)`. The planar value is
  ClassicalArithmeticCompletion §6.54's annulus formula for §6.42's `Cap_D`.
- The flat disc `D_a = {|x′| ≤ a, x₃ = 0}` in `ℝ³`: `cap(D_a) = 8a`, with `μ_{D_a}` of density
  `4/(π√(a² − |x′|²))` on `D_a`, whose potential is `1` on `D_a`.
- The prolate spheroid `{(x′, z) : |x′|²/b² + z²/a² ≤ 1}` in `ℝ³`, `a > b`, `c = √(a² − b²)`:
  `cap = 4πc / log((a + c)/b)`. The potential of the uniform measure of mass `M` on the focal
  segment `{0} × [−c, c]` is `(M/(8πc)) log((r₁ + r₂ + 2c)/(r₁ + r₂ − 2c))`, with `r₁, r₂` the
  distances to the foci. It equals `(M/(4πc)) log((a + c)/b)` on the spheroid `r₁ + r₂ = 2a`. As
  `b → a` the capacity tends to `4πa`.
- ProjectionsSlicesAndKakeya §1.1 defines `capacity s K` as `sup E_s(μ)^{−1}` over probability
  measures, with the kernel `|x − y|^{−s}`. For `n ≥ 3`,
  `cap(K) = (n − 2)σ_{n−1} · capacity (n − 2) K`. For `B̄(0, r) ⊂ ℝ³`, `capacity 1 = r`, the energy
  of the normalized surface measure being `1/r`.

### 3.3 Capacity of arbitrary sets

The **inner capacity** of `A ⊆ Ω` is the supremum of `cap_Ω(K)` over compact `K ⊆ A`, and the
**outer capacity** `cap*_Ω(A)` the infimum of the inner capacities of open `U ⊇ A`
(`outerGreenCapacity`). Prove:

- **Strong subadditivity.** `cap_Ω(K ∪ L) + cap_Ω(K ∩ L) ≤ cap_Ω(K) + cap_Ω(L)`, by the
  Dirichlet principle with `max(u, v)` and `min(u, v)`.
- `cap*_Ω` is monotone, countably subadditive, continuous along increasing sequences of arbitrary
  sets, and along decreasing sequences of compact sets.
- **Capacitability** (Choquet). Every Borel set, indeed every analytic set, `A ⊆ Ω` has
  `cap*_Ω(A)` equal to its inner capacity (`outerGreenCapacity_eq_iSup_isCompact`). The route is
  `IsChoquetCapacity.analyticSet_eq_biSup_isCompact`, which Tau Ceti realises from revision
  `f98bd9c3c20` on, applied to `cap*_Ω` on the compact space `K₀` for compact `K₀ ⊂ Ω`
  (`IsChoquetCapacity.of_compactSpace`), where closed sets are compact; then exhaust `Ω` by compact
  sets.

*Needs:* §3.2; Tau Ceti `TauCeti.IsChoquetCapacity`, `TauCeti.IsChoquetCapacity.of_compactSpace`,
`TauCeti.IsChoquetCapacity.analyticSet_eq_biSup_isCompact`; Mathlib `MeasureTheory.AnalyticSet`.

**Checks.**

- The library's axiom of downward continuity along closed sets fails on `ℝⁿ` itself: for `n ≥ 3`
  the half-spaces `{x₁ ≥ k}` have outer Newtonian capacity `+∞`, containing balls of every
  radius, and their intersection is empty. Hence the restriction to compact `K₀`.
- Two disjoint closed balls `K, L` of radius `1` in `ℝ³` with centres at distance `d > 2`:
  `8π/(1 + 1/d) ≤ cap(K ∪ L) < 8π`. The lower bound is the energy form with half of each normalized
  surface measure, of energy `(1 + 1/d)/(8π)`. The upper bound is strict because the potential
  of the part of `μ_{K∪L}` on `L` is positive on `K`.

### Dependencies

Layers 1 and 2; PDE §§3.4 and 4.2; Tau Ceti's barriers and, from revision `f98bd9c3c20` on, its
Choquet capacitability theorem; Mathlib's Plancherel theorem and analytic sets.

## Layer 4: polar sets

### 4.1 Polar sets and capacity zero

A set `Z ⊆ ℝⁿ` is **polar** when every `x ∈ Z` has an open neighbourhood `W` and a superharmonic `s`
on `W` with `s = +∞` on `Z ∩ W` (`IsPolar`). Prove:

- For `Z` contained in a Greenian `Ω`, these are equivalent: `Z` is polar; `cap*_Ω(Z) = 0`
  (`isPolar_iff_outerGreenCapacity_eq_zero`); there is a Green potential `G_Ω μ` on `Ω`, finite
  somewhere on each component, with `G_Ω μ = +∞` on `Z`. For `n ≥ 3` polarity is outer Newtonian
  capacity zero.
- **Evans potentials.** If `K ⊂ Ω` is compact and polar, there is a measure `μ` on `K` with
  `G_Ω μ = +∞` on `K` and `G_Ω μ` finite and continuous on `Ω ∖ K`.
- Subsets and countable unions of polar sets are polar.
- Polar sets are Lebesgue null and have empty interior.
- Points, and so countable sets, are polar.
- The sets of capacity zero of §3.2 are polar.

*Needs:* §§3.2–3.3, §2.2.

**Checks.**

- The segment `{0} × [0, 1]` in `ℝ³`: its uniform measure has potential
  `∫_0^1 dt / (4π|x − t e₃|) = +∞` at every point of the segment and finite elsewhere, so the
  segment is polar.

### 4.2 Removable sets and the extended minimum principle

Prove:

- **Removability.** Let `Z` be polar and closed relative to `Ω`, and `s` superharmonic on `Ω ∖ Z`
  and bounded below near each point of `Z`. Then `s` has a unique superharmonic extension to `Ω`,
  `s(x) = liminf_{y→x, y∉Z} s(y)` for `x ∈ Z`.
- With `Z` as above, a function harmonic on `Ω ∖ Z` and bounded near each point of `Z` extends
  harmonically to `Ω` (`exists_harmonic_extension_of_isPolar`).
- With `Z` as above and `Ω` connected, `Ω ∖ Z` is connected.
- **Extended minimum principle.** Let `Ω` be bounded, `s` superharmonic on `Ω` and bounded below,
  and `liminf_{x→ξ} s(x) ≥ 0` for every `ξ ∈ ∂Ω` outside a polar set. Then `s ≥ 0`. For `n = 2`
  the same holds for unbounded `Ω` whose complement is not polar, with no condition at infinity.
- **Planar Greenian sets.** A planar open set is Greenian exactly when its complement is not polar
  (`isGreenian_iff_not_isPolar_compl`).

For a single point and bounded functions these are the classical removable singularity theorems.

*Needs:* §4.1, §1.1, §2.1.

**Checks.**

- `Z = {0}` in `B(0, 1)`: `Φ` is superharmonic on `B(0, 1) ∖ {0}`, bounded below, and its
  extension is `Φ` itself; `−Φ` is harmonic there, bounded above but not below, and has no
  harmonic extension.
- On `B(0, 1) ∖ {0}`, `n ≥ 3`, the harmonic function `1 − |x|^{2−n}` has limit `0` at every point
  of the sphere and is negative; it is unbounded below near the polar boundary point `0`, so the
  extended minimum principle needs `s` bounded below.

### 4.3 Hausdorff measure and dimension

Write `μH[d]` for Hausdorff measure and `dimH` for Hausdorff dimension (Mathlib). Prove:

- `n ≥ 3`: if `μH[n − 2](Z) < ∞` then `Z` is polar (`isPolar_of_hausdorffMeasure_ne_top`); if
  `K` is compact and `dimH K > n − 2` then `K` is not polar
  (`not_isPolar_of_lt_dimH`).
- `n = 2`: if `K` is compact and `dimH K > 0` then `K` is not polar; and `Z` is polar when its
  Hausdorff measure for the gauge `h(t) = 1/log(1/t)`, `t < 1/2` (Mathlib's `Measure.mkMetric`),
  is finite.

The route for `n ≥ 3` is FractalGeometry §3.3 with `s = n − 2`, the Newtonian energy of a measure
being `((n − 2)σ_{n−1})^{−1}` times its `(n − 2)`-energy. If `dimH K > n − 2`, the converse of
FractalGeometry §3.3 for compact sets gives a probability measure on `K` of finite
`(n − 2)`-energy, so `cap(K) > 0` (§3.2). Replacing `Z` by a Borel set `Z′ ⊇ Z` with the same
Hausdorff measure, for either gauge (`MeasureTheory.measure_toMeasurable`), we may assume `Z` Borel,
so §3.3 applies to it. If `Z` is not polar, it contains a compact `K` with
`cap(K) > 0` (§3.3), whose equilibrium measure has finite `(n − 2)`-energy, so `μH[n − 2](K) = ∞`
(`hausdorffMeasure_eq_top_of_energy_ne_top`). For `n = 2` and `dimH K > 0`, the same converse gives
a measure of finite `s`-energy for some `s > 0`, and `log(1/t) ≤ C_s t^{−s}` for `t ≤ 1` makes its
Green energy relative to a disc finite. For the gauge statement, the equilibrium measure of a
compact `K ⊆ Z` of positive capacity has bounded potential, so `μ_K(B(x, r)) = o(1/log(1/r))` at
every `x`; the covering argument of `hausdorffMeasure_eq_top_of_energy_ne_top` with `h` in place of
`r^s` then forces `μ_K(K) = 0` when the `h`-measure of `K` is finite (Carleson, Chapter IV).

*Needs:* §§4.1, 3.2–3.3; FractalGeometry §3.3 (energy and dimension, with its converse for compact
sets);
Mathlib `MeasureTheory.Measure.hausdorffMeasure`, `dimH`, `MeasureTheory.Measure.mkMetric`,
`MeasureTheory.measure_toMeasurable`.

**Checks.**

- `n = 3`: a segment (`dimH = 1 = n − 2`, finite `μH[1]`) is polar; the disc `D_a` (`dimH = 2`)
  is not, with `cap(D_a) = 8a` (§3.2).
- The middle-thirds Cantor set `C ⊂ ℝ` has `dimH C = log 2/log 3`. In `ℝ²` it is not polar. In
  `ℝ³` it is polar, with `μH[1](C) = 0`. `C × C ⊂ ℝ² ⊂ ℝ³` has dimension `2 log 2/log 3 > 1` and is
  not polar in `ℝ³`.
- A nondegenerate segment in `ℝ²` is not polar: its dimension is `1 > 0`.

### 4.4 Isolated singularities in the plane

Throughout `n = 2`. Prove:

- **Bôcher's theorem.** If `u` is positive and harmonic on `B(a, r) ∖ {a}`, then
  `u = v + bΦ(· − a)` with `b ≥ 0` and `v` harmonic on `B(a, r)`
  (`exists_eq_harmonic_add_mul_log_of_pos`); `b`, and `v` on `B(a, r)`, are unique.
- **Removable singularities.** If `u` is harmonic on `B(a, r) ∖ {a}` and
  `u(x) = o(log(1/|x − a|))` as `x → a`, then `u` extends harmonically to `B(a, r)`.
- **The punctured plane.** A positive harmonic function on `ℝ² ∖ {0}` is constant.

The route of Bôcher's theorem works in every dimension. By §4.2, `u ≥ 0` extends to a superharmonic
function on `B(a, r)` whose Riesz measure is carried by `{a}`, so it is `bδ_a`; the local Riesz
decomposition (§1.3) gives the formula. For the removable singularity, apply Bôcher's theorem to
`u + 2εΦ(· − a) + C_ε` on a smaller disc for every `ε > 0`. For the punctured plane, apply it at `0`
and, after the inversion `x ↦ x/|x|²` (NewtonianPotentialAndKelvinTransform §1.2 with `n = 2`), at
infinity. The `n ≥ 3` cases, with `|x − a|^{2−n}` in place of `Φ` and positive harmonic functions
`α + β|x|^{2−n}` on `ℝⁿ ∖ {0}`, are NewtonianPotentialAndKelvinTransform §§2.1–2.3, which this
section does not consume; only the planar case is stated here.

*Needs:* §§4.1–4.2, §1.3; NewtonianPotentialAndKelvinTransform §1.2 (the Kelvin transform, for
`n = 2`); Tau Ceti `TauCeti.planarNewtonianKernel`.

**Checks.**

- `u = log(1/|x|)` on `B(0, 1) ∖ {0}`: `b = 2π`, `v = 0`.
- `u = x₁/|x|² + C` is harmonic on every punctured disc about `0` and takes arbitrarily large
  negative values there: positivity cannot be dropped.
- `log|x|` on `ℝ² ∖ {0}` is harmonic, nonconstant and not positive. For `n = 3`,
  `1 + |x|^{−1}` is positive, nonconstant and harmonic on `ℝ³ ∖ {0}`: the punctured-plane item is
  planar.

### Dependencies

Layers 1–3; FractalGeometry §3.3; NewtonianPotentialAndKelvinTransform §1.2; Tau Ceti's planar
Newtonian kernel; Mathlib's Hausdorff measures and dimension.

## Layer 5: balayage and harmonic measure

### 5.1 Reduced functions and balayage

Let `Ω` be Greenian, `s ≥ 0` superharmonic on `Ω` and `A ⊆ Ω`. The **reduced function** is
`R^A_s = inf{v : v ≥ 0 superharmonic on Ω, v ≥ s on A}` (`reducedFunction`) and the **balayage**
`R̂^A_s` is its lower
semicontinuous regularization (`balayage`). Prove:

- **The fundamental convergence theorem.** If `F` is a family of superharmonic functions on
  `Ω`, locally uniformly bounded below, and `u = inf F`, then `{û < u}` is polar
  (`isPolar_setOf_lscRegularization_lt`). Choquet's topological lemma gives a countable subfamily
  with the same `û`.
- `R̂^A_s` is superharmonic, `≤ s`, equal to `s` on the interior of `A`, equal to `R^A_s` off `A`
  and q.e. on `A`, and harmonic on `Ω ∖ Ā`. If `s` is a potential, so is `R̂^A_s`.
- `A ↦ R̂^A_s` is increasing and countably subadditive, and `A_k ↑ A` gives `R̂^{A_k}_s ↑ R̂^A_s`.
  `R̂^A_s` is unchanged when `A` is changed by a polar set.
- **The capacitary potential.** For compact `K`, `R̂^K_1 = G_Ω μ_K` (§3.2), and
  `cap*_Ω(A) = μ(Ω)` for the Riesz measure `μ` of `R̂^A_1` whenever `R̂^A_1` is a potential.
- **Swept measures.** For `y ∈ Ω`, `R̂^A_{G_Ω(·, y)} = G_Ω ε^A_y` for a unique measure `ε^A_y`
  carried by `Ā`, the balayage of `δ_y` onto `A`, and `R̂^A_s(y) = ∫ s dε^A_y` for every potential
  `s`.
- **Domination principle.** If `μ` has finite energy and `v ≥ 0` is superharmonic on `Ω` with
  `v ≥ G_Ω μ` `μ`-almost everywhere, then `v ≥ G_Ω μ` on `Ω`.

The route follows Armitage–Gardiner, Chapter 5. Choquet's lemma uses second countability; on a
countable family, `{û < u}` is contained in the `+∞` set of a sum of Green potentials built from
the regularizations of finite subfamilies.

*Needs:* §§1.1, 2.2, 3.2–3.3, §4.1.

**Checks.**

- `n ≥ 3`, `Ω = ℝⁿ`, `A = B̄(0, r)`: `R̂^A_1 = min(1, (r/|x|)^{n−2})`, the potential of `μ_A`.
- `n ≥ 3`, `A = B̄(0, r)`, `|y| > r`, `y* = r²y/|y|²`: for `|x| ≥ r`,
  `R̂^A_{Φ(·−y)}(x) = (r/|y|)^{n−2}Φ(x − y*)`, which equals `Φ(x − y)` on `S(0, r)` because
  `|x − y| = (|y|/r)|x − y*|` there. The swept measure has mass `(r/|y|)^{n−2} < 1`.
- `A = {0}` with `0 ∈ Ω`: `R^A_1` is `1` at `0` and `0` elsewhere (take `v = εG_Ω(·, 0)`), while
  `R̂^A_1 = 0`; the two differ on the polar set `{0}`.

### 5.2 The Perron–Wiener–Brelot method

Let `Ω` be open, `∂^∞Ω = ∂Ω` when `Ω` is bounded and `∂Ω ∪ {∞}` otherwise, and `f` a function on
`∂^∞Ω` with values in `[−∞, +∞]`. The **upper class** `𝒰_f` consists of the functions on `Ω` that
are superharmonic or `≡ +∞` on each component, bounded below, and satisfy
`liminf_{x→ξ} u(x) ≥ f(ξ)` for every `ξ ∈ ∂^∞Ω` (`IsUpperPWBClass`). The **upper solution** is
`H̄_f = inf 𝒰_f`
(`upperPWB`) and the **lower solution** `H_f = −H̄_{−f}`. Prove:

- On each component, `H̄_f` is harmonic, `≡ +∞` or `≡ −∞`; `H_f ≤ H̄_f`. Call `f` **resolutive**
  when `H_f = H̄_f` and both are harmonic, and write `H_f` for the common value.
- **Wiener's resolutivity theorem.** If `Ω` is Greenian (always when `n ≥ 3` or `Ω` is bounded;
  for `n = 2`, exactly when `ℝ² ∖ Ω` is not polar, §4.2), every continuous `f` on `∂^∞Ω` is
  resolutive (`isResolutive_of_continuousOn`). When `ℝ² ∖ Ω` is polar, `H̄_f = sup f` and
  `H_f = inf f`, so only the constant `f` are resolutive.
- On the unit ball, `H_f` is Tau Ceti's Poisson integral `ballPoissonIntegral` of `f`.

The route of Wiener's theorem: resolutive functions form a uniformly closed vector space, and by
Stone–Weierstrass the restrictions to `∂^∞Ω` of the functions `φ + a`, `φ ∈ C_c^∞(ℝⁿ)`, `a ∈ ℝ`, are
uniformly dense. For bounded `Ω`, `φ = (φ + c|x|²) − c|x|²` is a difference of continuous
subharmonic functions. A continuous `ψ` subharmonic near `Ω̄` is resolutive. On smooth open sets
`Ω_k ↑ Ω`, which are regular by PDE §3.4's exterior-sphere barrier, the classical solutions `h_k`
with data `ψ` increase to a harmonic `h ≥ ψ` in the upper class of `ψ`. The functions equal to `h_k`
on `Ω_k` and to `ψ` elsewhere are in its lower class. For unbounded `Ω` and `n ≥ 3`, write
`φ = (φ + cψ₀) − cψ₀` with `ψ₀ = U^{1_{B(0,R)}}`, bounded, continuous, `−Δψ₀ = 1` on `B(0, R)` and
`ψ₀ → 0` at infinity, and argue the same way with superharmonic functions. For `n = 2` and
unbounded Greenian `Ω`, take a compact nonpolar `L ⊆ ℝ² ∖ Ω` and a probability measure `ν` on `L`
with continuous potential: restrict the equilibrium measure of `L` relative to a disc (§3.2) by
Lusin's theorem to a compact set on which its potential is continuous, and apply the continuity
principle (§3.2). Put `ψ₀ = U^{1_{B(0,R)}} − πR²U^ν`. It is continuous and superharmonic on `Ω`,
since `−Δψ₀ = 1_{B(0,R)}` there, and it tends to `0` at infinity, both terms being
`−(R²/2) log|x| + o(1)`, the first one exactly for `|x| ≥ R`. Then argue as for `n ≥ 3`. In the
example `Ω = ℝ² ∖ {0}`, a superharmonic function bounded below on `Ω` extends to `ℝ²` (§4.2) and is
constant, so the datum `1` at `0` and `0` at `∞` has `H̄_f = 1` and `H_f = 0`.

*Needs:* §§1.1, 3.2, 4.2, 5.1; PDE §3.3 (the Harnack principle); PDE §3.4 (the Poisson integral of
the ball, the exterior-sphere barrier); Tau Ceti `TauCeti.ballPoissonIntegral`,
`TauCeti.isBarrier_newtonianKernel_sub`; Mathlib
`ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`.

**Checks.**

- `Ω = B(0, 1) ∖ {0}`, `f = 0` on `S(0, 1)` and `f(0) = 1`: `f` is resolutive with `H_f = 0`,
  because `εΦ`, which is `≥ 0` on `B̄(0, 1)` in every dimension, is in the upper class for every
  `ε > 0`; the value at `0` is not attained.
- The annulus `r < |x| < R` in `ℝ³`, `f = 1` on `S(0, r)` and `0` on `S(0, R)`:
  `H_f(x) = (|x|^{−1} − R^{−1})/(r^{−1} − R^{−1})`; in the plane
  `H_f(x) = log(R/|x|)/log(R/r)`.

### 5.3 Harmonic measure

Let `Ω` be bounded and `x ∈ Ω`. Prove:

- There is a unique Borel probability measure `ω_x = ω^Ω_x` on `∂Ω`, the **harmonic measure**,
  with `H_f(x) = ∫ f dω_x` for every continuous `f` (`exists_harmonicMeasure`), by Mathlib's
  Riesz–Markov–Kakutani theorem (`RealRMK.rieszMeasure`) applied to `f ↦ H_f(x)`.
- **Brelot's theorem.** A function `f` on `∂Ω` is resolutive exactly when it is integrable for
  `ω_x` at one point `x` of each component of `Ω`; then `H_f(x) = ∫ f dω_x`.
- For a Borel `B ⊆ ∂Ω`, `x ↦ ω_x(B)` is `H_{1_B}`, harmonic on `Ω`.
- The harmonic measures at two points of a component are mutually absolutely continuous with
  bounded densities (Harnack, PDE §3.3).
- `ω_x(Z) = 0` for every polar Borel `Z ⊆ ∂Ω`.
- **The Green function.** For `x, y ∈ Ω`, `G_Ω(x, y) = Φ(x − y) − ∫ Φ(z − y) dω_x(z)`
  (`greenFunction_eq_sub_integral_harmonicMeasure`), and `ω_x` is the swept measure of `δ_x` onto
  `B ∖ Ω` relative to a ball `B ⊃ Ω̄` when `n = 2`, and onto `ℝⁿ ∖ Ω` relative to `ℝⁿ` when
  `n ≥ 3`.
- On `B(0, 1)`, `dω_x(ζ) = P(x, ζ) dσ(ζ)` with Tau Ceti's `ballPoissonKernel`.

StochasticCalculus §6.5, in its item S6.5.0, identifies, on balls, the Brownian exit law with the
Poisson kernel measure. The identification of the exit law with `ω_x` on every bounded domain
(Kakutani's theorem) is outside this roadmap.

*Needs:* §§5.1–5.2, §4.1, §2.1; PDE §3.3 (the Harnack inequality); PDE §3.4 (the Poisson kernel of
the ball); Tau Ceti `TauCeti.ballPoissonKernel`; Mathlib `RealRMK.rieszMeasure`.

**Checks.**

- `Ω = B(0, 1) ∖ {0}`: `ω_x({0}) = 0` and `ω_x` is the Poisson kernel measure on the sphere.
- For the annulus of §5.2, `ω_x(S(0, r))` is the value of `H_f` computed there.
- `n = 2`, `Ω = B(0, 1)`, `x = 0`: `∫ Φ(z − y) dω_0(z) = 0` for `|y| < 1`, the circle average of
  `log|z − y|` over `|z| = 1` being `log⁺|y| = 0`, so `G_Ω(0, y) = Φ(y)`.

### Dependencies

Layers 1–4; PDE §3.3 and §3.4; Tau Ceti's Poisson integral and kernel of the ball and its
exterior-sphere barrier; Mathlib's Stone–Weierstrass and Riesz–Markov–Kakutani theorems.

## Layer 6: thinness and the fine topology

### 6.1 Thinness

A set `A ⊆ ℝⁿ` is **thin at** `x ∈ ℝⁿ` when `x` is not in the closure of `A ∖ {x}`, or there is a
superharmonic `s` on a neighbourhood of `x` with `liminf_{y→x, y∈A∖{x}} s(y) > s(x)`
(`IsThinAt`). Prove:

- **Balayage form.** For `x` in a Greenian `Ω`, `A` is thin at `x` exactly when
  `R̂^{A∩B(x,r)}_1(x) < 1` for some `r > 0` with `B̄(x, r) ⊆ Ω` (`isThinAt_iff_balayage_lt_one`),
  and then
  `R̂^{A∩B(x,r)}_1(x) → 0` as `r → 0`.
- If `A` is thin at `x` and `x` is in the closure of `A ∖ {x}`, there is a superharmonic `s` near
  `x` with `s(x) < +∞ = lim_{y→x, y∈A∖{x}} s(y)`.
- Polar sets are thin at every point, and finite unions of sets thin at `x` are thin at `x`.
- **The fine topology** is the coarsest topology on `ℝⁿ` in which every function superharmonic on
  an open set is continuous there. A set `U ∋ x` is a fine neighbourhood of `x` exactly when
  `ℝⁿ ∖ U` is thin at `x`. The fine topology is finer than the Euclidean one and Hausdorff.
- In the plane, a connected set with more than one point is not thin at any point of its closure.
- In `ℝⁿ`, `n ≥ 3`, a segment is thin at each of its points.

*Needs:* §§5.1, 4.1, 1.1, 2.1.

**Checks.**

- `{0}` is thin at `0`; `ℝⁿ ∖ {0}` is not thin at `0`, being a neighbourhood of `0` minus a point.
- If `x` is an interior point of `A ⊆ Ω`, then `R̂^{A∩B(x,r)}_1(x) = 1` for every `r > 0`, the
  balayage being `1` on the interior of `A ∩ B(x, r)` (§5.1); so `A` is not thin at `x`.

### 6.2 The Kellogg–Evans theorem and the Dirichlet problem

Prove:

- **Kellogg–Evans.** For every `A ⊆ ℝⁿ`, the set of points of `A` at which `A` is thin is polar
  (`isPolar_setOf_mem_isThinAt`).
- **Regular points.** For bounded `Ω` and `ξ ∈ ∂Ω`, these are equivalent: `H_f(x) → f(ξ)` as
  `x → ξ` for every continuous `f` (`ξ` is **regular**); `ℝⁿ ∖ Ω` is not thin at `ξ`
  (`tendsto_upperPWB_iff_not_isThinAt`); `ω_x(∂Ω ∖ B(ξ, r)) → 0` as `x → ξ` for every `r > 0`. When
  `Ω` is connected they are also equivalent to `G_Ω(x, y) → 0` as `x → ξ` for some (every)
  `y ∈ Ω`.
- **Barriers.** A point with a barrier (`TauCeti.IsBarrier`, PDE §3.4) is regular
  (`not_isThinAt_of_isBarrier`).
- **Bases.** For `A ⊆ Ω`, `Ω` Greenian, let `b(A)` be the set of points of `Ω` at which `A` is not
  thin. Then `R̂^A_s = R̂^{b(A)}_s` for every superharmonic `s ≥ 0` on `Ω`, so two sets have the
  same balayages exactly when they are thin at the same points of `Ω`. The route is the
  Kellogg–Evans theorem and the fine continuity of superharmonic functions (§6.1).
- **Kellogg's theorem.** The irregular points of `∂Ω` form a polar `F_σ` set. Hence, for continuous
  `f`, `H_f` is the unique bounded harmonic function on `Ω` with `H_f(x) → f(ξ)` at q.e.
  `ξ ∈ ∂Ω` (§4.2).
- **Agreement.** Tau Ceti's `perronSolution Ω f` is at most `H_f`, its family lying in the lower
  class, and equals `H_f` when the points of `∂Ω` without a barrier form a polar set, in particular
  when every point of `∂Ω` has one (`upperPWB_eq_perronSolution`): both are bounded and harmonic
  and tend to `f` at every point with a barrier (`tendsto_perronSolution_of_isBarrier`), so §4.2
  applies to their difference.

The route follows Armitage–Gardiner, Chapters 6 and 7. For the Kellogg–Evans theorem, take a ball
`B` of a countable base and a Greenian `Ω ⊇ B̄`. The reduced function `R^{A∩B}_1` is `1` on `A ∩ B`,
so by the fundamental convergence theorem (§5.1) the set `{R̂^{A∩B}_1 < 1} ∩ A ∩ B` is polar. By
§6.1, every point of `A` at which `A` is thin lies in one of these countably many sets.

*Needs:* §§6.1, 5.1–5.3, 4.1–4.2, 3.2; PDE §3.4 (barriers); Tau Ceti `TauCeti.IsBarrier`,
`TauCeti.perronSolution`, `TauCeti.harmonicOnNhd_perronSolution`,
`TauCeti.tendsto_perronSolution_of_isBarrier`, `TauCeti.isBarrier_newtonianKernel_sub`.

**Checks.**

- `Ω = B(0, 1) ∖ {0}`: `0` is the only irregular point, and `{0}` is polar.

- The exterior-sphere barrier `Φ(ξ − y) − Φ(x − y)` (`isBarrier_newtonianKernel_sub`) shows that
  every point of a sphere is regular for the ball; its complement, the exterior, is not thin there.

### Dependencies

Layers 1–5; PDE §3.4; Tau Ceti's Perron solution and barriers.

## Layer 7: Wiener's criterion, Keldysh's theorems and harmonic approximation

### 7.1 Wiener's criterion

For `A ⊆ ℝⁿ`, `ξ ∈ ℝⁿ` and `k ≥ 1`, put `A_k = A ∩ {2^{−k−1} ≤ |x − ξ| ≤ 2^{−k}}`,
`c_k = cap*_{B(ξ,1)}(A_k)` and `c⁰_k = cap_{B(ξ,1)}(B̄(ξ, 2^{−k}))`. By §3.2,
`c⁰_k = (n − 2)σ_{n−1}/(2^{k(n−2)} − 1)` for `n ≥ 3` and `2π/(k log 2)` for `n = 2`. Prove:

- **Wiener's criterion.** `A` is thin at `ξ` exactly when `Σ_k c_k/c⁰_k < ∞`
  (`isThinAt_iff_tsum_ne_top`).
- **Classical forms.** For `n ≥ 3`, `A` is thin at `ξ` exactly when
  `Σ_k 2^{k(n−2)} cap*(A_k) < ∞` with the outer Newtonian capacity, which is comparable to
  `cap*_{B(ξ,1)}` on subsets of `B(ξ, 1/8)`. For `n = 2`, exactly when `Σ_k k · c_k < ∞`.
- Hence (§6.2) `ξ ∈ ∂Ω` is a regular point of a bounded `Ω` exactly when the series for
  `A = ℝⁿ ∖ Ω` diverges.

The route follows Armitage–Gardiner, Chapter 7. If the series converges, then
`R̂^{A∩B(ξ,2^{−m})}_1(ξ) ≤ Σ_{k≥m} R̂^{A_k}_1(ξ)`. Here
`R̂^{A_k}_1(ξ) = ∫ G_{B(ξ,1)}(ξ, y) dμ_{A_k}(y) ≤ C c_k/c⁰_k`, since `G_{B(ξ,1)}(ξ, ·)` is radial,
equal to `1/c⁰_k` on `S(ξ, 2^{−k})` and at most `C/c⁰_k` on `A_k`. So the left side tends to `0` and
`A` is thin (§6.1). Conversely, if `A` is thin at `ξ`, choose `m` with
`R̂^{A∩B(ξ,2^{−m})}_1(ξ) ≤ δ₀` (§6.1). Let `J` be the even or the odd `k > m`, `ν` the Riesz measure
of `R̂^{∪_{k∈J}A_k}_1` and `ν_k` the restriction of `ν` to the closed annulus
`{2^{−k−1} ≤ |y − ξ| ≤ 2^{−k}}`. Harnack's inequality (PDE §3.3) on the annuli gives
`G(x, y) ≤ C G(ξ, y)` for `x ∈ A_k`, `y ∈ A_j` and `|j − k| ≥ 2`, so `1 ≤ Gν_k + Cδ₀`
quasi-everywhere on `A_k`. With `Cδ₀ ≤ 1/2` this gives `ν_k(ℝⁿ) ≥ c_k/2`. Since `G(ξ, ·) ≥ 1/c⁰_k`
on that annulus, `Σ_{k∈J} c_k/c⁰_k ≤ 2R̂^{∪_{k∈J}A_k}_1(ξ) < ∞`.

*Needs:* §§6.1–6.2, 3.2–3.3, 5.1; PDE §3.3 (the Harnack inequality).

**Checks.**

- **Exterior cones.** If `A` contains a truncated closed cone with vertex `ξ` and nonempty
  interior, then `A_k` contains copies of one compact set scaled by `2^{−k}`. For `n ≥ 3`,
  `2^{k(n−2)} cap(A_k)` is bounded below; for `n = 2`, `k · c_k` is bounded below. So `A` is not
  thin at `ξ`, as PDE §3.4's exterior-cone barrier requires. Tau Ceti realises that barrier from
  revision `f98bd9c3c20` on (`exists_isBarrier_of_exterior_cone`).
- **Thorns in `ℝ³`.** For increasing `f` with `f(z) ≤ z/4`, let
  `T_f = {(x′, z) : 0 < z ≤ 1, |x′| ≤ f(z)}` and `ξ = 0`.
  - Upper bound. `(T_f)_k` lies in a cylinder of half-length `L = 3·2^{−k−3}` and radius
    `f(2^{−k})`, and so in the prolate spheroid with semi-axes `√2 L` and `√2 f(2^{−k})`. By §3.2,
    `2^k cap((T_f)_k) ≤ (3√2π/2)/log(3·2^{−k−3}/f(2^{−k}))`.
  - Lower bound. `(T_f)_k` contains the spheroid with semi-axes `2^{−k}/8` and `f(5·2^{−k}/8)`
    about the point `(0, 3·2^{−k}/4)`. This gives
    `2^k cap((T_f)_k) ≥ (π/4)/log(2^{−k−2}/f(5·2^{−k}/8))` once `f(5·2^{−k}/8) ≤ 2^{−k}/16`.
  - Conclusions. For `f(z) = e^{−1/z}/4` the terms are `O(2^{−k})`, so `T_f` is thin at `0` and
    `B(0, 1) ∖ T̄_f` is irregular at `0`. For `f(z) = z^a/4`, `a > 1`, the terms are of order `1/k`,
    so `T_f` is not thin and `0` is regular, although `T_f` has Lebesgue density `0` at `0`.
- **Lebesgue's spine.** Let `u(x′, z) = ∫_0^1 t dt / |(x′, z) − t e₃|` and `r = |x′|`. Then
  `u = √((1 − z)² + r²) − √(z² + r²) + z(asinh((1 − z)/r) + asinh(z/r))`. As `r → 0` with
  `z ∈ (0, 1)` fixed, `u = 1 − 2z + 2z log(1/r) + z log(4z(1 − z)) + o(1)`. So for `c > 1` the set
  `{u ≥ c}` near `0` is a thorn of profile `r ≈ (2/e)√(z(1 − z)) e^{−(c−1)/(2z)}`, thin at `0` by
  the previous Check. Near `0`, this set and the polar segment `[0, e₃]` make up the complement of
  PDE §3.4's Lebesgue spine domain, which Tau Ceti realises from revision `f98bd9c3c20` on
  (`lebesgueSpineDomain` with `0 < ρ < 1` and parameter `c − 1`). So `0` is an irregular boundary
  point of that domain (§6.2), in agreement with `not_isBarrier_lebesgueSpineDomain` and §6.2's
  Barriers bullet.

### 7.2 Keldysh's theorems

Let `Ω` be bounded. A continuous `f` on `∂Ω` has a **classical solution** `h` when `h` is continuous
on `Ω̄`, harmonic on `Ω` and equal to `f` on `∂Ω`. Prove:

- **Keldysh's uniqueness theorem.** Let `T` map `C(∂Ω)` linearly into the harmonic functions on
  `Ω`, with `Tf ≥ 0` for `f ≥ 0`, and `Tf = h` whenever `f` has a classical solution `h`. Then
  `Tf = H_f` for every `f` (`linearMap_eq_upperPWB`, with `f` extended by `0` off `∂Ω` as
  `frontierExtend`).
- **Wiener's approximation.** If `W_k ⊆ Ω` are open with smooth boundary, `W̄_k ⊆ W_{k+1}` and
  `⋃ W_k = Ω`, then for `F ∈ C(ℝⁿ)` the classical solutions on `W_k` with data `F` converge to
  `H_{F|∂Ω}` locally uniformly on `Ω`.
- **Keldysh's stability theorem.** Call `Ω` **stable** when `ℝⁿ ∖ Ω` and `ℝⁿ ∖ Ω̄` are thin at the
  same points of `∂Ω`. Let `V_k ⊇ Ω̄` be bounded open with `V̄_{k+1} ⊆ V_k` and `⋂ V_k = Ω̄`. Then
  `H^{V_k}_F → H^Ω_{F|∂Ω}` on `Ω` for every `F ∈ C(ℝⁿ)` exactly when no `ω_x`, `x ∈ Ω`, charges
  the set `N` of points of `∂Ω` at which `ℝⁿ ∖ Ω̄` is thin. This holds when `Ω` is stable. In
  general the limit is `∫ F dε_x`, with `ε_x` the swept measure of `δ_x` onto `ℝⁿ ∖ Ω̄` (onto
  `B ∖ Ω̄` relative to a ball `B ⊃ V̄₁` when `n = 2`).

The route of uniqueness: `T1 = 1`, so `|Tf| ≤ max |f|`. Write `Tf(x) = ∫ f dλ_x`
(Riesz–Markov–Kakutani). Let `ξ ∈ ∂Ω` be regular and `λ` a weak limit of `λ_x` as `x → ξ`; then
`∫ h dλ = h(ξ)` for every classical solution `h`. Take `n ≥ 3` and `ρ > 0`. Since `ℝⁿ ∖ Ω` is not
thin at `ξ`, the equilibrium measure of `K_ρ = (ℝⁿ ∖ Ω) ∩ B̄(ξ, ρ)` has potential `1` at `ξ` (§§3.2,
5.1, 6.1). Lusin's theorem and the continuity principle (§3.2) give, for every `ε > 0`, a measure
`ν` on `K_ρ` with continuous potential, `U^ν ≤ 1`, `U^ν(ξ) ≥ 1 − ε`, and `U^ν ≤ (R − 1)^{2−n}` off
`B(ξ, Rρ)` for `R > 2`. Since `U^ν` is the classical solution of its own boundary values,
`1 − ε ≤ ∫ U^ν dλ ≤ 1 − (1 − (R − 1)^{2−n}) λ(ℝⁿ ∖ B(ξ, Rρ))`, so `λ = δ_ξ`. In the plane the same
works with Green potentials relative to a disc containing `Ω̄`, and with `B(ξ, 2√ρ)` in place of
`B(ξ, Rρ)`. Hence `Tf(x) → f(ξ)` at every regular `ξ`. Then `Tf − H_f` is bounded and harmonic and
tends to `0` outside the polar set of irregular points (Kellogg's theorem, §6.2), so it vanishes by
§4.2. Wiener's approximation is the route of §5.2. For stability, `ℝⁿ ∖ V_k` increases to
`A = ℝⁿ ∖ Ω̄` (`B ∖ Ω̄` when `n = 2`, potentials being taken relative to `B`), so the swept measures
converge to `ε_x` (§5.1). Let `s` be a continuous potential. By §5.1,
`R̂^A_{R̂^A_s} = R̂^A_s = R̂^{ℝⁿ∖Ω}_{R̂^A_s}`; as `ω_x` is the swept measure of `δ_x` onto `ℝⁿ ∖ Ω`
(§5.3), `∫ s dε_x = R̂^A_s(x) = ∫ R̂^A_s dω_x` and `∫ (s − R̂^A_s) dε_x = 0`. On `∂Ω ∖ N`,
`R̂^A_s = s` by fine continuity (§6.1). Continuous potentials determine measures (test with `Gφ`,
`φ ∈ C_c`, by Fubini and §§2.1–2.2), so `ε_x = ω_x` when `ω_x(N) = 0`. At `ξ ∈ N`, `R̂^A_s < s`
for the equilibrium potential `s` of a small ball `B̄(q, ρ)` with rational `q` and `ρ` and
`|q − ξ| < ρ`: split `A` at `B(q, 3ρ)` (at `B(q, √ρ)` in the plane) and use the balayage form of
§6.1. These countably many `s` give `ε_x(N) = 0`, so `ε_x ≠ ω_x` when `ω_x(N) > 0`. If `Ω` is
stable, `N` is the polar set of irregular points (§6.2), which `ω_x` does not charge (§5.3).

*Needs:* §§5.1–5.3, 6.1–6.2, 4.1–4.2, 3.2, 2.1–2.2; Mathlib `RealRMK.rieszMeasure`.

**Checks.**

- The harmonicity of `Tf` is needed. In `ℝ³`, let `Ω = B(0, 1) ∖ {0}`, `x = e₁/2`, `σ` the surface
  measure of `S(0, 1)` and `P` the Poisson kernel of `B(0, 1)`. For `0 < t ≤ 2/9`,
  `λ = tδ₀ + (P(x, ·) − tP(0, ·))σ` is a positive measure on `∂Ω`, since
  `min P(x, ·) = (2/9)/(4π)` and `P(0, ·) = 1/(4π)`. It has `∫ h dλ = h(x)` for every classical
  solution `h`, because `0` is removable (§4.2). Yet `λ ≠ ω_x`, as `ω_x` does not charge the polar
  set `{0}` (§5.3).
- `Ω = B(0, 1) ∖ D` in `ℝ³`, with `D = {|x′| ≤ 1/2, x₃ = 0}`: `Ω̄ = B̄(0, 1)`, and `ℝ³ ∖ Ω̄` is
  thin at the points of `D` while `ℝ³ ∖ Ω ⊇ D` is not (§7.1, `D` contains a scaled copy of a disc in
  every annulus about each of its points). So `Ω` is unstable. For `F` with `F = 0` on `S(0, 1)` and
  `F = 1` on `D`, `H^{V_k}_F → 0` (the solution on the ball), while `H^Ω_F > 0`.
- `Ω = B(0, 1) ∖ S` with `S` a segment in `ℝ³` is stable, `S` being polar, and
  `H^Ω_F = H^{B(0,1)}_F`.
- The criterion is weaker than stability. In `ℝ³` choose, greedily along a dense sequence, pairwise
  disjoint closed balls `B̄(c_j, r_j) ⊂ B(0, 1) ∖ {0}` with `r_j ≤ 4^{−j}|c_j|²` and union dense in
  `B(0, 1)`, and let `Ω = ⋃_j B(c_j, r_j/2)`. In `B(0, 1)`, `ℝ³ ∖ Ω̄` lies in `U = ⋃_j B(c_j, r_j)`,
  whose series of §7.1 at `0` is at most a constant times `Σ_j r_j/|c_j| < ∞`. So `U` and `ℝ³ ∖ Ω̄`
  are thin at `0`, while `ℝ³ ∖ Ω ⊇ B(0, 1) ∖ U` is not, since `B(0, 1)` is not thin at `0` and
  finite unions of thin sets are thin (§6.1): `Ω` is not stable. Yet each `ω_x` lives on a sphere
  `S(c_j, r_j/2)`, where `ℝ³ ∖ Ω̄` is not thin, so `H^{V_k}_F → H^Ω_{F|∂Ω}` for every `F`.

### 7.3 Harmonic approximation

Let `K ⊂ ℝⁿ` be compact with interior `K°`. Prove:

- **Keldysh–Deny.** Every `f ∈ C(K)` harmonic on `K°` is a uniform limit on `K` of functions
  harmonic on neighbourhoods of `K`, exactly when `ℝⁿ ∖ K` and `ℝⁿ ∖ K°` are thin at the same points
  of `K`.
- **Walsh's theorem** (`n = 2`). If `ℝ² ∖ K` is connected, every `f ∈ C(K)` harmonic on `K°` is a
  uniform limit on `K` of harmonic polynomials. `exists_harmonicOnNhd_univ_abs_sub_lt` states the
  approximation by functions harmonic on `ℝ²`, whose Taylor polynomials then converge on `K`.

Keldysh–Deny is Deny's Théorème 5; its route is Hahn–Banach and Riesz representation, following
Gardiner, Chapter 1. A
signed measure `σ` on `K` annihilating the functions harmonic near `K` has `U^σ = 0` on `ℝⁿ ∖ K`.
The thinness hypothesis carries this to the points of `∂K` and gives `∫ f dσ = 0`. For Walsh, a
connected open set is not thin at any point of its closure in the plane (§6.1), so `ℝ² ∖ K` and
`ℝ² ∖ K°` are both not thin at every point of `∂K`, and Keldysh–Deny applies. Then
Hyperfunctions §2.0a approximates functions harmonic near `K` by harmonic functions on `ℝ²`; this is
its harmonic Runge theorem in `ℝ^{2n}` with `n = 1` and `Ω = ℝ²`, the hypothesis being that
`ℝ² ∖ K` has no bounded component. Their Taylor polynomials converge uniformly on `K`.

*Needs:* §§6.1–6.2, 7.2, 1.2; Hyperfunctions §2.0a (the harmonic Runge theorem); Mathlib
`ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`.

**Checks.**

- `K = {1 ≤ |z| ≤ 2}` and `f = log|z|`: the circle averages of a harmonic polynomial over
  `|z| = 1` and `|z| = 2` are equal, while those of `f` are `0` and `log 2`. So no harmonic
  polynomial is within `(log 2)/2` of `f` on `K`: Walsh's hypothesis is needed.
- `K = S(0, 1) ⊂ ℝⁿ` (`K° = ∅`): every `f ∈ C(K)` is a uniform limit of harmonic polynomials. On
  `K`, `x₁² = (x₁² − |x|²/n) + 1/n` is the restriction of a harmonic polynomial, and likewise for
  every polynomial, so Stone–Weierstrass applies.

### Dependencies

Layers 1 and 3–6; PDE §3.3; Hyperfunctions §2.0a; Mathlib's Riesz–Markov–Kakutani and
Stone–Weierstrass theorems.

## Layer 8: capacities of function spaces

All capacities here are those of Hilbert spaces (`p = 2`).

### 8.1 Sobolev capacity

For `A ⊆ ℝⁿ`, let `cap_{H¹}(A)` be the infimum of `‖u‖²_{H¹}` over `u ∈ H¹(ℝⁿ)` with `u ≥ 1` almost
everywhere on a neighbourhood of `A` (`sobolevCapacity`, with `H1` the space `H¹(ℝⁿ)`). For `n ≥ 3`,
let `cap_{Ḣ¹}(A)` be the infimum of `∫|∇u|²` over the same `u`, with `u ∈ L^{2n/(n−2)}` and
`∇u ∈ L²` in place of `u ∈ H¹`, that is, over Tau Ceti's `D1p0 volume ⊤ 2`, whose elements
`D1p0.sobolevEmbeddingL` maps into `L^{2n/(n−2)}` with `∇u` as weak gradient. Prove:

- Both are outer, monotone, countably subadditive, continuous along increasing sequences, and
  capacitable for Borel sets (§3.3).
- For `n ≥ 3`, `cap_{Ḣ¹} = cap*`, the outer Newtonian capacity, by the Dirichlet principle (§3.2).
- For `A ⊆ B(0, R)` and every `n ≥ 2`, `C⁻¹ cap*_{B(0,2R)}(A) ≤ cap_{H¹}(A) ≤ C cap*_{B(0,2R)}(A)`
  with `C = C(n, R)`. Hence `cap_{H¹}(A) = 0` exactly when `A` is polar
  (`sobolevCapacity_eq_zero_iff_isPolar`).

*Needs:* §§3.2–3.3, 4.1; Tau Ceti `TauCeti.W1p`, `TauCeti.D1p0`, `TauCeti.D1p0.sobolevEmbeddingL`,
`TauCeti.D1p0.hasWeakFDerivOn_sobolevEmbeddingL`.

**Checks.**

- `n = 3`: `cap_{Ḣ¹}(B̄(0, r)) = 4πr`, and `cap_{H¹}(B̄(0, r)) = 4πr + 4πr² + 4πr³/3`. The
  minimizer is `1` on the ball and `r e^{r−|x|}/|x|` outside, which solves `−Δu + u = 0` there. The
  energy outside is the boundary flux `4πr²(1 + 1/r)`.
- `n = 2`: `u_R = min(1, log(R/|x|)/log(R/r))⁺` has `∫|∇u_R|² = 2π/log(R/r) → 0` as `R → ∞`. So
  the infimum of Dirichlet integrals is `0` for every compact set, and the plane needs `cap_{H¹}` or
  Green capacity.

### 8.2 Bessel and Riesz capacities

For `α > 0` the **Bessel kernel** is `G_α = 𝓕⁻¹[(1 + 4π²|ξ|²)^{−α/2}]`, positive and integrable
(`besselKernel`, by its subordination formula).
For `0 < α < n` the **Riesz kernel** is `I_α(x) = c_{n,α}|x|^{α−n}` with
`c_{n,α} = Γ((n − α)/2)/(2^α π^{n/2} Γ(α/2))`, so that `𝓕I_α = (2π|ξ|)^{−α}` (`rieszKernel`).
Define
`C_{α,2}(A) = inf{‖f‖²_{L²} : f ≥ 0, G_α ∗ f ≥ 1 on A}`, and for `2α < n` the Riesz capacity
`Ṙ_{α,2}(A)` with `I_α` in place of `G_α` (`besselCapacity`, `rieszCapacity`, both
`kernelCapacity`). Prove:

- Both are outer, countably subadditive and capacitable for Borel sets.
- **Dual form.** For compact `K`, `C_{α,2}(K) = sup μ(K)²/∫∫ G_{2α}(x − y) dμ dμ` over measures on
  `K`, because `‖G_α ∗ μ‖²_{L²} = ∫∫ G_{2α}(x − y) dμ dμ`. The same holds for `Ṙ_{α,2}` with
  `I_{2α}`.
- **Identifications.** `C_{1,2} = cap_{H¹}`, both having the dual form with
  `∫∫ G₂ dμ dμ = ‖μ‖²_{H^{−1}}` on compact sets, and both being outer. For `n ≥ 3`,
  `Ṙ_{1,2} = cap*`, since `I₂ = Φ` (`besselCapacity_one_eq_sobolevCapacity`,
  `rieszCapacity_one_eq_outerGreenCapacity`).
- **Hausdorff measure.** For `0 < 2α < n`, `μH[n − 2α](A) < ∞` gives `C_{α,2}(A) = 0`, and a compact
  `K` with `dimH K > n − 2α` has `C_{α,2}(K) > 0`. For `2α > n`, every point has positive capacity.

The route of the dual form is the minimax theorem for the convex problem in `L²`, following
Adams–Hedberg, Chapter 2. The Hausdorff estimates are those of §4.3 with the kernel `G_{2α}`
(Adams–Hedberg, Chapter 5).

*Needs:* §§8.1, 3.2–3.3, 4.3; FractalGeometry §3.3 (energy and dimension, with its converse
for compact sets); Mathlib `MeasureTheory.Lp.fourierTransformₗᵢ`, `Real.Gamma`.

**Checks.**

- `c_{n,2} = Γ((n − 2)/2)/(4π^{n/2}) = 1/((n − 2)σ_{n−1})`, so `I₂ = Φ` for `n ≥ 3`, and
  `I_α ∗ I_β = I_{α+β}` for `α + β < n` from `𝓕I_α = (2π|ξ|)^{−α}`.
- `n = 3`: `G₂(x) = e^{−|x|}/(4π|x|)`, the kernel of `(1 − Δ)^{−1}`, whose Fourier transform is
  `(1 + 4π²|ξ|²)^{−1}`; it agrees with the minimizer of §8.1's Check.
- For compact `K` and `2α < n`, the dual form over probability measures reads
  `Ṙ_{α,2}(K) = c_{n,2α}^{−1} · capacity (n − 2α) K` in the notation of
  ProjectionsSlicesAndKakeya §1.1, because `I_{2α}(x) = c_{n,2α}|x|^{2α−n}`. For `n = 3`, `α = 1`
  and `K = B̄(0, r)` this is `4π · r`, with `capacity 1 (B̄(0, r)) = r` and `c_{3,2}^{−1} = 4π`.

### Dependencies

Layers 3 and 4; FractalGeometry §3.3; Tau Ceti's Sobolev spaces; Mathlib's Plancherel theorem and
Gamma function.

## Layer 9: quasi-continuity and the space `H¹₀`

Capacity in this layer is the outer Sobolev capacity `cap_{H¹}` of §8.1, whose null sets are the
polar sets.

### 9.1 Quasi-continuous representatives

A function `u` defined q.e. on `ℝⁿ` is **quasi-continuous** when for every `ε > 0` there is an open
`G` with `cap_{H¹}(G) < ε` such that `u` restricted to `ℝⁿ ∖ G` is continuous (`QuasiContinuous`).
Prove:

- **Existence.** Every `u ∈ H¹(ℝⁿ)` has a quasi-continuous representative `ũ`
  (`exists_quasiContinuous_ae_eq`). For `λ > 0`,
  `cap_{H¹}({|ũ| > λ}) ≤ λ^{−2}‖u‖²_{H¹}`. If `u_k → u` in `H¹(ℝⁿ)`, a subsequence has
  `ũ_k → ũ` q.e., and uniformly outside open sets of arbitrarily small capacity.
- **Uniqueness.** If `v, w` are quasi-continuous and `v ≤ w` almost everywhere on an open set `V`,
  then `v ≤ w` q.e. on `V` (Kilpeläinen). So `ũ` is unique up to a polar set
  (`sobolevCapacity_setOf_ne_eq_zero`).
- **Fine continuity.** A quasi-continuous function is finely continuous (§6.1) outside a polar set.
- **Lebesgue points.** For `u ∈ H¹(ℝⁿ)`, q.e. `x` has `⨍_{B(x,r)} |u − ũ(x)| → 0` as `r → 0`
  (Federer and Ziemer).
- **Superharmonic functions.** If `s` is superharmonic on `Ω` and lies in `H¹(V)` for an open
  `V ⊆ Ω`, then `(χs)~ = χs` q.e. for every `χ ∈ C_c^∞(V)`: both sides are finely continuous q.e.
  and equal almost everywhere.

The route of existence and of the Lebesgue points uses Bessel potentials (Adams–Hedberg, Chapter 6).
`u = G₁ ∗ f` with `‖f‖_{L²} = ‖u‖_{H¹}`, because `(1 + 4π²|ξ|²)|𝓕u|² = |𝓕f|²`; and `G₁ ≥ 0` gives
`⨍_{B(x,r)} G₁ ∗ |f| ≤ G₁ ∗ Mf(x)`, `M` the Hardy–Littlewood maximal function. So
`cap_{H¹}({sup_r ⨍_{B(x,r)} |u| > λ}) ≤ λ^{−2}‖Mf‖²_{L²} ≤ Cλ^{−2}‖u‖²_{H¹}` by §8.2's
identification `C_{1,2} = cap_{H¹}`. Apply this to `u − u_k` with `u_k ∈ C_c^∞` and
`‖u − u_k‖_{H¹} ≤ 4^{−k}`: outside an open set of small capacity, the averages converge uniformly to
a continuous limit. Uniqueness goes through fine continuity. Outside a polar set `P` both `v` and
`w` are finely continuous, so each `x ∈ V ∖ P` with `v(x) > w(x)` has a fine neighbourhood in `V` on
which `v > w`. A fine neighbourhood has positive Lebesgue measure, because a set of full measure in
`B(x, r)` is not thin at `x` (its swept Lebesgue potential is that of the ball). Since `v ≤ w`
almost everywhere on `V`, no such `x` exists. Fine continuity outside a polar set follows from the
base `b(G) = {x : G not thin at x}`, which has `cap_{H¹}(b(G)) ≤ C cap_{H¹}(G)` (§§5.1, 6.2). Then
`u` is finely continuous at every point of `ℝⁿ ∖ (G_k ∪ b(G_k))` for each `k`.

*Needs:* §§8.1–8.2, 6.1–6.2, 5.1, 4.1, 1.1; Tau Ceti `TauCeti.W1p`,
`TauCeti.eLpNorm_maximalFunction_le`.

**Checks.**

Below, `χ ∈ C_c^∞(B(0, 1))` takes values in `[0, 1]` and equals `1` on `B(0, 1/2)`.

- `n = 2` and `u(x) = log log(e/|x|)·χ(x)`: `|∇u| = 1/(|x| log(e/|x|))` on `B(0, 1/2)`, and
  `∫_{B(0,1/2)}|∇u|² = 2π∫₀^{1/2} dr/(r(log(e/r))²) = 2π/log(2e) < ∞`. So `u ∈ H¹(ℝ²)` is unbounded
  near `0` and continuous elsewhere, and `ũ = u` off the polar set `{0}`.
- `u(x) = |x|^{−β}χ(x)` with `β > 0` is in `H¹(ℝⁿ)` exactly when `2β + 2 < n`, the gradient being
  `β|x|^{−β−1}` near `0`. For `n = 3` this needs `β < 1/2`. For `λ ≥ 1` the set `{u > λ}` lies in
  `B̄(0, λ^{−1/β})`, whose `H¹` capacity is at most `10πλ^{−1/β} ≤ 10πλ^{−2}` by the formula of
  §8.1, in line with the weak-type bound.
- `n = 3`, `(q_k)` dense in `B(0, 1)`: `u = Σ_k 2^{−k}|x − q_k|^{−1/4}χ(x − q_k)` converges in
  `H¹(ℝ³)`, the terms having norms `2^{−k}` times a constant. Then `u` is essentially unbounded on
  every open subset of `B(0, 1)`, so it has no continuous representative there, while `ũ` is
  quasi-continuous.
- With `D` the disc of §7.2's Check, `ũ + 1_D` equals `u` almost everywhere and differs from `ũ` on
  a set of positive capacity. By uniqueness it is not quasi-continuous.

### 9.2 `H¹₀` and quasi-everywhere vanishing

Prove, for every open `Ω ⊆ ℝⁿ`:

- **Hedberg's theorem.** `u ∈ H¹(ℝⁿ)` lies in the closure of `C_c^∞(Ω)` exactly when `ũ = 0` q.e.
  on `ℝⁿ ∖ Ω` (`mem_H10_iff_quasiContinuous_eq_zero`; Havin, Bagby, Hedberg; Adams–Hedberg,
  Chapter 9).
- **Polar sets are invisible.** If `P` is polar and relatively closed in `Ω`, then
  `H¹₀(Ω ∖ P) = H¹₀(Ω)`.
- **The variational solution is the PWB solution.** For bounded `Ω` and `F ∈ C_c^∞(ℝⁿ)`, let
  `u ∈ F + H¹₀(Ω)` be weakly harmonic on `Ω`. Then `u = H_{F|∂Ω}` on `Ω`
  (`eq_upperPWB_of_sub_mem_H10`). So `ξ ∈ ∂Ω` is regular in the sense of §6.2 exactly when the
  variational solutions with data `F ∈ C_c^∞(ℝⁿ)` tend to `F(ξ)` at `ξ`.
- **Obstacles.** Let `Ω` be bounded and `ψ ∈ H¹(ℝⁿ)` with `ψ̃` continuous on `Ω`. When the convex
  set `{v ∈ H¹₀(Ω) : ṽ ≥ ψ̃ q.e. on Ω}` is not empty, the minimizer `u` of `∫|∇v|²` on it has a
  superharmonic representative on `Ω`, harmonic on the open set `{ũ > ψ̃}`, so its Riesz measure is
  carried by `{ũ = ψ̃}`. For a compact `K ⊂ Ω`, the minimizer over `{v ∈ H¹₀(Ω) : ṽ ≥ 1 q.e. on K}`
  is the capacitary potential of `K` relative to `Ω` (§5.1), and its Dirichlet integral and Riesz
  mass are both the Green capacity of `K` (§3.2).

The route of Hedberg's theorem for `p = 2` is projection onto `H¹₀(Ω)` together with §9.1. For the
hard direction take `ũ = 0` q.e. on `ℝⁿ ∖ Ω`, `u ≥ 0` and bounded (by truncation). For `ε > 0`, the
set `{ũ ≥ ε}` is quasi-closed and, up to a polar set `Z`, a subset of `Ω`. Take open sets `G_k`
containing `Z` and the set where `ũ` fails to be continuous, with `cap_{H¹}(G_k) → 0`, their
capacitary potentials `e_k → 0` in `H¹`, and a cutoff `χ_R` at infinity. Then `(u − ε)⁺(1 − e_k)χ_R`
vanishes q.e. off a compact subset of `Ω`, so it lies in `H¹₀(Ω)`, and it tends to `(u − ε)⁺`. The
variational solution of the third bullet minimizes the Dirichlet integral over `F + H¹₀(Ω)`. With
`W_k` as in Wiener's approximation (§7.2), `F + H¹₀(W_k)` increases to a dense subspace of
`F + H¹₀(Ω)`, so the minimizers converge in `H¹`. On each `W_k` the minimizer is the classical
solution, and these converge to `H_{F|∂Ω}` by §7.2.

*Needs:* §§9.1, 8.1, 7.2, 6.2, 5.1–5.2, 3.2; Tau Ceti `TauCeti.W1p0`.

**Checks.**

- `Ω = B(0, 1) ∖ {0}`, every `n ≥ 2`: `H¹₀(Ω) = H¹₀(B(0, 1))`, the point being polar.
- `Ω = B(0, 1) ∖ D` in `ℝ³`, with `D` the disc of §7.2's Check: `D` has capacity `4` relative to
  `ℝ³` (`8a` with `a = 1/2`, §3.2) and Lebesgue measure `0`. A `χ ∈ C_c^∞(B(0, 1))` with `χ = 1`
  near `D` vanishes almost everywhere outside `Ω`, while `χ̃ = 1` on `D`. So `χ ∉ H¹₀(Ω)`, although
  `χ ∈ H¹₀(B(0, 1))` and `Ω` has full measure in the ball: vanishing almost everywhere is not
  enough. This is the unstable set of §7.2.
- `n = 3`, `Ω = B(0, 1)`, `K = B̄(0, r)`, `0 < r < 1`: the capacitary potential is `u = 1` on `K`
  and `u(x) = (|x|^{−1} − 1)/(r^{−1} − 1)` for `r ≤ |x| < 1`. Its Dirichlet integral is the flux
  `4πr² · r^{−2}/(r^{−1} − 1) = 4πr/(1 − r)`. Its Riesz measure is `(r(1 − r))^{−1}` times the
  surface measure of `S(0, r)`, of the same total mass. As `r → 0` this is `4πr + O(r²)`, the
  Newtonian capacity of the ball.

### Dependencies

Layers 1 and 3–8; Tau Ceti's Sobolev spaces and its Hardy–Littlewood maximal inequality.

## Layer 10: divergence-form operators with bounded measurable coefficients

In this layer `n ≥ 3`, `Ω ⊆ ℝⁿ` is bounded and open, and `L = −div(A∇·)` is as in the conventions.
`u ∈ H¹_loc(Ω)` is a weak solution of `Lu = f` when `∫ A∇u·∇φ = ∫ fφ` for `φ ∈ C_c^∞(Ω)`.

### 10.1 The Grüter–Widman Green function

Prove (Grüter and Widman):

- **Existence and uniqueness.** There is a unique `G : Ω × Ω → [0, +∞]` such that for each
  `y ∈ Ω`, `G(·, y) ∈ W^{1,1}_0(Ω) ∩ H¹(Ω ∖ B(y, r))` for every `r > 0`, and
  `∫ A∇_x G(x, y)·∇φ(x) dx = φ(y)` for `φ ∈ C_c^∞(Ω)`.
- **Pointwise bounds.** With `K = K(n, λ, Λ)`, `G(x, y) ≤ K|x − y|^{2−n}` for all `x ≠ y`, and
  `G(x, y) ≥ K^{−1}|x − y|^{2−n}` when `|x − y| ≤ dist(y, ∂Ω)/2`. Existence with the upper bound
  is `exists_ellipticGreenFunction_le`.
- **Integrability.** `G(·, y)` is in weak `L^{n/(n−2)}` and `∇_x G(·, y)` in weak `L^{n/(n−1)}`,
  with norms at most `K`. Hence `G(·, y) ∈ W^{1,q}_0(Ω)` for `1 ≤ q < n/(n − 1)`, with a bound
  depending on `q` and `|Ω|`.
- **Adjoint and representation.** The Green function of `L*` is `G*(x, y) = G(y, x)`. For
  `f ∈ L^∞(Ω)` the weak solution `u ∈ H¹₀(Ω)` of `Lu = f` is `u(x) = ∫ G(x, y) f(y) dy`.
- **Agreement.** For `A = I` the function `G` is `greenFunction Ω` of §2.1.

The route follows Grüter and Widman: the approximate Green functions `G^ρ(·, y) ∈ H¹₀(Ω)` solve
`LG^ρ = |B(y, ρ)|^{−1}1_{B(y,ρ)}`. Testing with truncations of `G^ρ` gives the weak-type bounds
uniformly in `ρ`. De Giorgi's local boundedness (PDE §5.4) on balls avoiding `y` turns them into the
pointwise upper bound. Weak compactness in `W^{1,q}_0` then gives `G`. The lower bound uses the
Harnack inequality of PDE §5.4 on annuli about `y`. Uniqueness and the adjoint relation come from
testing `G` against `G*`.

*Needs:* §2.1; PDE §4.2 (existence and uniqueness of weak solutions in `H¹₀`); PDE §5.4 (De
Giorgi's local boundedness, the Hölder estimate and the Harnack inequality, with the inhomogeneous
estimate); PDE §4.1 (the adapter of the conventions); Tau Ceti `TauCeti.W1p0`,
`TauCeti.PDE.UniformlyEllipticOn`.

**Checks.**

- `A = I`, `Ω = B(0, 1) ⊂ ℝ³`: `G(x, 0) = (4π)^{−1}(|x|^{−1} − 1)`. Its gradient
  `(4π)^{−1}|x|^{−2}` is in `L^q(Ω)` exactly when `q < 3/2`, the integral being
  `(4π)^{1−q}∫₀¹ r^{2−2q} dr`; the weak-`L^{3/2}` bound holds, the strong one fails.
- Constant symmetric `A` with `λ ≤ A ≤ Λ` on `ℝⁿ`: `Φ_A(x) = (det A)^{−1/2} Φ(A^{−1/2}x)` solves
  `−div(A∇Φ_A) = δ₀`, by the change of variables `x = A^{1/2}y`, under which `div(A∇·)` becomes
  `Δ_y` and `δ₀(A^{−1/2}x) = (det A)^{1/2}δ₀(x)`. With `λ^{1/2}|y| ≤ |A^{1/2}y| ≤ Λ^{1/2}|y|`,
  `Λ^{−n/2}λ^{(n−2)/2}Φ ≤ Φ_A ≤ λ^{−n/2}Λ^{(n−2)/2}Φ`, which is the pointwise bound with explicit
  `K`.
- Constant `A = I + B` with `B` antisymmetric: `div(B∇u) = Σ B_{ij}∂_i∂_j u = 0`, so `L = −Δ`
  and the Green function is that of §2.1, although `Λ = (1 + ‖B‖²)^{1/2}` grows with `B`.
- `A = I`, `Ω = B(0, 1) ⊂ ℝ³`, `f = 1`: `u = ∫ G(·, y) dy = (1 − |x|²)/6`, and `−Δu = 1`.

### 10.2 Regular points: Littman, Stampacchia and Weinberger

Let `A` be symmetric. For `F ∈ C_c^∞(ℝⁿ)` let `u_F ∈ F + H¹₀(Ω)` be the weak solution of
`Lu_F = 0`, continuous on `Ω` by PDE §5.4. Call `ξ ∈ ∂Ω` **`L`-regular** when `u_F(x) → F(ξ)` as
`x → ξ` in `Ω` for every such `F`. Prove:

- **Comparable capacities.** For `K` compact in a ball `B`, the `L`-capacity
  `cap_L(K) = inf{∫ A∇v·∇v : v ∈ H¹₀(B), ṽ ≥ 1 q.e. on K}` satisfies
  `λ cap_B(K) ≤ cap_L(K) ≤ Λ cap_B(K)`, with `cap_B` the Green capacity of §3.2.
- **The Littman–Stampacchia–Weinberger theorem.** `ξ` is `L`-regular exactly when it is regular for
  the Laplacian, that is, when `ℝⁿ ∖ Ω` is not thin at `ξ`. So
  Wiener's criterion of §7.1 holds for `L` with the Newtonian capacity.
- **Comparable Green functions.** For `B = B(x₀, r)` and `x, y ∈ B(x₀, r/2)`,
  `K^{−1}G_B ≤ G^L_B ≤ K G_B` with `K = K(n, λ, Λ)`.
- **Representation.** The `L`-capacitary potential of `K ⊂ B` is `∫ G^L_B(·, y) dμ(y)` for a
  measure `μ` on `K` of mass `cap_L(K)`.

The Littman–Stampacchia–Weinberger theorem is their Corollary (9.1), the comparison of Green
functions their Theorem (7.1), and the route is theirs. The `L`-capacitary potential is the solution
of the obstacle problem of §9.2 with `A`. Its measure `μ` exists because the minimizer is an
`L`-supersolution. The Green function bounds of §10.1 make the potential at `ξ` comparable to the
partial sums of Wiener's series, and the proof of §7.1 goes through with constants.

*Needs:* §§10.1, 9.2, 7.1, 6.2, 3.2; PDE §4.2 (weak solutions with data in `F + H¹₀(Ω)`); PDE §5.4
(the Hölder estimate); PDE §4.1 (the adapter of the conventions).

**Checks.**

- For constant `A`, `L`-regularity of `ξ` for `Ω` is regularity for the Laplacian of `A^{−1/2}ξ` for
  `A^{−1/2}Ω`. The linear map `T = A^{−1/2}` changes Dirichlet integrals by factors between
  `Λ^{−1}` and `λ^{−1}` (up to `det T`), so capacities change by bounded factors and the Wiener
  series of `Ω` at `ξ` and of `TΩ` at `Tξ` converge together, as the theorem requires.
- The thorn `T_f` of §7.1 with `f(z) = e^{−1/z}/4` maps under `(x′, z) ↦ (x′, z/s)` to `T_g` with
  `g(z) = e^{−1/(sz)}/4`, again thin at `0`; the Lebesgue spine domain stays irregular for every
  constant symmetric `L`.
- The exterior cone of §7.1 is regular for every symmetric `L`.

### 10.3 Measure data

Let `μ` be a finite signed Radon measure on `Ω`. A **duality solution** of `Lu = μ` is
`u ∈ L¹(Ω)` with `∫ u g = ∫ v_g dμ` for every `g ∈ L^∞(Ω)`, where `v_g ∈ H¹₀(Ω)` is the weak
solution of `L*v_g = g`, which is continuous on `Ω` (Stampacchia). Prove:

- There is exactly one duality solution, `u(x) = ∫ G(x, y) dμ(y)`, with `G` from §10.1
  (Stampacchia, Définitions 9.1 and 9.2, Théorèmes 9.1 and 9.4).
- `u ∈ W^{1,q}_0(Ω)` for `1 ≤ q < n/(n − 1)`, with `‖u‖_{W^{1,q}} ≤ C(n, λ, Λ, q, |Ω|)|μ|(Ω)`,
  and `u` is a weak solution in the sense of distributions: `∫ A∇u·∇φ = ∫ φ dμ` for
  `φ ∈ C_c^∞(Ω)`.
- If `μ ∈ H^{−1}(Ω)`, the duality solution is the weak solution in `H¹₀(Ω)`.
- If `μ_k → μ` weakly as measures with `|μ_k|(Ω)` bounded and the supports in a fixed compact
  subset, the duality solutions converge weakly in `W^{1,q}_0(Ω)`.

Distributional solutions in `W^{1,1}_0(Ω)` need not be unique for discontinuous `A` (Serrin's
example), which is why the duality notion is used; uniqueness holds among solutions that are limits
of the approximations of the last bullet.

*Needs:* §§10.1, 9.1; PDE §4.2 (weak solutions in `H¹₀`); PDE §5.4 (the Hölder estimate, for the
continuity of `v_g`); PDE §4.1 (the adapter of the conventions).

**Checks.**

- `μ = δ_y`: the duality solution is `G(·, y)`, and the `W^{1,q}` range is sharp: for `A = I`,
  `Ω = B(0, 1) ⊂ ℝ³` and `y = 0`, `∫|∇u|^{3/2} = (4π)^{−1/2}∫₀¹ r^{−1} dr = ∞`.
- `A = I`, `Ω = B(0, 1) ⊂ ℝ³`, `μ` the uniform probability on `S(0, 1/2)`: by Newton's shell
  theorem, `u(x) = (4π)^{−1}(min(|x|^{−1}, 2) − 1)`, which is in `H¹₀(Ω)` with
  `∫|∇u|² = (4π)^{−1}∫_{1/2}^1 r^{−2} dr = (4π)^{−1}`, so `μ ∈ H^{−1}` and the duality solution is
  the weak one.

### Dependencies

Layers 2–3, 6–7 and 9; PDE §§4.1, 4.2 and 5.4; Tau Ceti's Sobolev spaces and ellipticity
predicate.

## Layer 11: the Martin boundary

In this layer `Ω` is a connected Greenian open set and `x₀ ∈ Ω` a fixed reference point. `𝒦` is
the set of positive harmonic functions `h` on `Ω` with `h(x₀) = 1`. With the topology of locally
uniform convergence it is compact and metrizable, by the Harnack principle (PDE §3.3).

### 11.1 The Martin kernel and boundary

For `y ∈ Ω ∖ {x₀}` let `M(·, y) = G_Ω(·, y)/G_Ω(x₀, y)` be the **Martin kernel**
(`martinKernel`). Prove:

- **The Martin boundary.** Every sequence `y_k ∈ Ω` that leaves every compact subset of `Ω` has a
  subsequence along which `M(·, y_k)` converges locally uniformly on `Ω` to some `K ∈ 𝒦`. The
  **Martin boundary** `Δ = Δ(Ω, x₀)` is the set of these limits (`martinBoundary`); it is a compact
  subset of `𝒦`. The **Martin compactification** is `Ω ∪ Δ`, in which `y_k → K ∈ Δ` means that
  `M(·, y_k) → K` locally uniformly; it is compact and metrizable, and for each `x` the function
  `y ↦ M(x, y)` extends continuously to it by `K ↦ K(x)`.
- **Minimal functions.** `h ∈ 𝒦` is **minimal** when every harmonic `0 ≤ v ≤ h` is a multiple of `h`
  (`IsMinimalHarmonic`). The minimal elements of `𝒦` are exactly its extreme points. Write
  `Δ₁ = Δ ∩ ext 𝒦` for the **minimal Martin boundary**, a `G_δ` subset of `Δ`.
- **Independence of `x₀`.** Changing `x₀` multiplies each `K ∈ Δ` by a positive constant and gives
  a homeomorphic boundary.

The route of the first bullet: let `C ∋ x₀` be compact and `V ⊃ C` a connected open set with
compact closure in `Ω`. For `y ∉ V̄`, `M(·, y)` is positive and harmonic on `V` with value `1` at
`x₀`, so the Harnack inequality bounds it on `C` by a constant `c_C`. Locally bounded harmonic
functions form a normal family, and a diagonal subsequence over an exhaustion of `Ω` converges
locally uniformly on `Ω` to a harmonic `K ≥ 0` with `K(x₀) = 1`, positive by Harnack. Extreme
points are minimal because `h = v + (h − v)` writes `h` as a convex combination of `v/v(x₀)` and
`(h − v)/(h − v)(x₀)`; conversely `h = t h₁ + (1 − t) h₂` with `h` minimal gives `t h₁ = t h`.

*Needs:* §§2.1–2.2, 1.1; PDE §3.3 (the Harnack principle).

**Checks.**

- `Ω = B(0, 1)`, `x₀ = 0`: from the Green function of the ball,
  `M(x, y) → (1 − |x|²)/|x − ζ|ⁿ` as `y → ζ ∈ S(0, 1)`. This is `σ_{n−1}P(x, ζ)`, with `P` Tau
  Ceti's `ballPoissonKernel`, so `Δ ≅ S(0, 1)`.
- `Ω = ℝ × (0, π) ⊂ ℝ²`, `x₀ = iπ/2`: by the map `z ↦ e^z` onto the upper half-plane,
  `G_Ω(z, ζ) = (2π)^{−1} log|(e^z − e^{ζ̄})/(e^z − e^ζ)|`. For `Re ζ = s → +∞`,
  `G_Ω(z, ζ) = π^{−1}e^{x−s} sin y sin(Im ζ) (1 + o(1))`, so `M(·, ζ) → e^x sin y`; as
  `s → −∞` the limit is `e^{−x} sin y`. The finite boundary points give the Poisson kernels of the
  strip.

### 11.2 Martin's representation theorem

Prove (Martin):

- Every positive harmonic `h` on `Ω` is `h(x) = ∫_Δ K(x) dν(K)` for a finite Borel measure `ν` on
  `Δ` with `ν(Δ ∖ Δ₁) = 0` and `ν(Δ) = h(x₀)`; the measure `ν` with this property is unique
  (`exists_unique_martin_representation`).
- `h` is minimal exactly when `ν` is a point mass. So every minimal element of `𝒦` lies in `Δ`.
- Every positive superharmonic `s` on `Ω` is `s = G_Ω μ_s + ∫_Δ K dν` (§2.2 and the first bullet,
  applied to its greatest harmonic minorant).

Existence of a representing measure on `Δ`: take compact `V_k ↑ Ω` with `x₀` inside `V₁`. The
reduced functions `R̂^{V_k}_h` (§5.1) equal `h` on `V_k` and are Green potentials of measures `μ_k`
on `∂V_k`, so `h(x) = ∫ M(x, y) G_Ω(x₀, y) dμ_k(y)` for `x ∈ V_k`. The measures `G_Ω(x₀, ·)μ_k` have
mass `h(x₀)`, and a weak limit on the Martin compactification is carried by `Δ`, where `M(x, ·)` is
continuous. Concentration on `Δ₁` and uniqueness come from Choquet's theorem
(`exists_probabilityMeasure_barycenter_extremePoints`, ConvexAnalysisAndDuality §6.1) and the
Choquet–Meyer theorem (`isChoquetSimplex_iff_existsUnique`, ConvexAnalysisAndDuality §6.2), applied
to `𝒦` in `Ω → ℝ` with the product topology. That topology induces on `𝒦` the topology of locally
uniform convergence (Harnack), and its continuous linear functionals are the finite combinations of
point evaluations, so the barycentre condition of ConvexAnalysisAndDuality §§6.1–6.2 is exactly
`h(x) = ∫ K(x) dν(K)` for every `x ∈ Ω`. Its extreme points, the minimal functions, lie in `Δ`,
since a representing measure on `Δ` of a minimal function is a point mass; and `𝒦` is a simplex: it
is a base of the cone of positive harmonic functions, which is a lattice in its own order, `h₁ ∧ h₂`
being the greatest harmonic minorant of `min(h₁, h₂)`. So `h₁ ∨ h₂ = h₁ + h₂ − h₁ ∧ h₂` is the least
upper bound that ConvexAnalysisAndDuality's `IsChoquetSimplex` asks for. Martin's construction is in
Armitage–Gardiner, Chapter 8.

*Needs:* §§11.1, 5.1, 2.2; ConvexAnalysisAndDuality §6.1 (Choquet's theorem);
ConvexAnalysisAndDuality §6.2 (the Choquet–Meyer theorem).

**Checks.**

- `Ω = ℝⁿ ∖ {0}`, `n ≥ 3`, `x₀ = e₁`: `G_Ω(x, y) = Φ(x − y)`, the point being polar, so
  `M(x, y) = (|e₁ − y|/|x − y|)^{n−2}`. It tends to `|x|^{2−n}` as `y → 0` and to `1` as
  `|y| → ∞`, so `Δ` has two points. Both are minimal, because the positive harmonic functions on
  `Ω` are the `α + β|x|^{2−n}` with `α, β ≥ 0`, as NewtonianPotentialAndKelvinTransform §2.3 proves
  independently.

### 11.3 The ball and the half-space

Prove:

- **The ball.** Every positive harmonic `h` on `B(0, 1)` is `P[μ]` for a unique finite positive
  Borel measure `μ` on `S(0, 1)`. So `Δ(B(0, 1), 0) = Δ₁` is the sphere, `ζ` giving the kernel
  `(1 − |x|²)/|x − ζ|ⁿ`, and Martin's measure is `μ/σ_{n−1}`.
- **The half-space** `H = {x_n > 0}`, every `n ≥ 2`. Every positive harmonic `h` on `H` is
  `h(x) = c x_n + ∫_{ℝ^{n−1}} P_H(x, t) dν(t)`, with `P_H(x, t) = 2x_n/(σ_{n−1}|x − (t, 0)|ⁿ)` the
  half-space Poisson kernel, `c ≥ 0`, and `ν` a positive Radon measure on `ℝ^{n−1}` with
  `∫ (1 + |t|)^{−n} dν(t) < ∞`; `c` and `ν` are unique
  (`existsUnique_eq_mul_add_integral_halfSpacePoissonKernel`). So with `x₀ = e_n`,
  `Δ(H, e_n) = Δ₁ ≅ ℝ^{n−1} ∪ {∞}`, `t` giving the kernel `x_n(1 + |t|²)^{n/2}/|x − (t, 0)|ⁿ` and
  `∞` the kernel `x_n`.
- **Positive harmonic functions vanishing on the boundary.** A positive harmonic `h` on `H` that
  extends continuously to `H̄` by `0` on `∂H` is `c x_n`: `P_H[ν](·, ε) ≤ h(·, ε)`, which tends to
  `0` locally uniformly, while `P_H[ν](·, ε) → ν` weakly as `ε → 0`.

The ball is StochasticCalculus §6.5, item S6.5.2, at `p = 1`: a positive `h` has
`∫ |h(rζ)| dσ(ζ) = σ_{n−1}h(0)` for every `r < 1`, so `h = P[μ]` with `μ` a finite signed measure,
and `μ ≥ 0` because it is the weak limit of the positive measures `h(rζ) dσ(ζ)`. For the half-space
(Axler–Bourdon–Ramey, Chapter 7), the inversion `ι` in the sphere of radius `1` about `−e_n` maps
`H` onto the ball `B(−e_n/2, 1/2)`, the point `∞` to `−e_n`, and `∂H` to the sphere minus that
point. The Kelvin transform in this sphere (NewtonianPotentialAndKelvinTransform §1.2, in every
dimension; for `n = 2` it is `h ∘ ι`) carries `h` to a positive harmonic function on the ball. The
ball's measure splits into its atom at `−e_n`, which gives `c x_n`, and the rest, which gives
`P_H[ν]`; `P_H(e_n, t) = 2/(σ_{n−1}(1 + |t|²)^{n/2})` and `h(e_n) < ∞` give the integrability of
`ν`.

*Needs:* §§11.1–11.2; StochasticCalculus §6.5 (its item S6.5.2, the representation of the harmonic
Hardy space `h¹` of the ball by finite measures); NewtonianPotentialAndKelvinTransform §1.2 (the
Kelvin transform preserves harmonicity); PDE §3.4 (the Poisson kernel of the half-space); Tau Ceti
`TauCeti.halfSpacePoissonKernel`, `TauCeti.halfSpaceGreenKernel`.

**Checks.**

- `∫_{ℝ^{n−1}} P_H(x, t) dt = 1`: for `n = 2`, `π^{−1}∫ y/((x − t)² + y²) dt = 1`; for `n = 3`,
  `(2π)^{−1}∫₀^∞ 2πρ · x₃(ρ² + x₃²)^{−3/2} dρ = 1`.
- The Martin kernels of `H` from the half-space Green kernel, `n = 3`: with `ȳ` the reflection of
  `y` and `|x − ȳ|² − |x − y|² = 4x₃y₃`,
  `G_H(x, y) = (4π)^{−1}(|x − y|^{−1} − |x − ȳ|^{−1}) = x₃y₃/(π|x − y||x − ȳ|(|x − y| + |x − ȳ|))`.
  So `M(·, y) → x₃` as `|y| → ∞`, and `M(x, y) → x₃(1 + |t|²)^{3/2}/|x − (t, 0)|³` as
  `y → (t, 0)`.
- `h = x_n` is minimal: harmonic `0 ≤ v ≤ x_n` extends continuously by `0` to `∂H`, so `v = c x_n`
  by the last bullet.
- `Ω = B(0, 1) ∖ {0}`, `x₀ = e₁/2`: `G_Ω = G_{B(0,1)}`, the point being polar, and
  `Δ = S(0, 1) ∪ {0}` with `0` giving the kernel `G_B(·, 0)/G_B(x₀, 0)`. So every positive harmonic
  `h` on `Ω` is `c G_B(·, 0) + P[μ]`, which agrees with Bôcher's theorem (§4.4 for `n = 2`,
  NewtonianPotentialAndKelvinTransform §2.2 for `n ≥ 3`) combined with the ball.

### Dependencies

Layers 1, 2 and 5; PDE §§3.3–3.4; StochasticCalculus §6.5; NewtonianPotentialAndKelvinTransform
§1.2; ConvexAnalysisAndDuality §§6.1–6.2; Tau Ceti's half-space kernels.

## Layer 12: the exterior Dirichlet problem and Phragmén–Lindelöf theorems

### 12.1 The exterior Dirichlet problem

Let `K ⊂ ℝⁿ` be compact and not polar, `Ω = ℝⁿ ∖ K`, and `f ∈ C(∂Ω)`. For `c ∈ ℝ` let
`H_{f,c}` be the PWB solution of §5.2 with data `f` on `∂Ω` and `c` at `∞`. Let `v_K` be the
capacitary potential of `K` relative to `ℝⁿ` when `n ≥ 3` (§5.1), equal to `1` at the regular
points of `∂Ω` and tending to `0` at infinity. Prove:

- **`n ≥ 3`.** `H_{f,c} = H_{f,0} + c(1 − v_K)` and `H_{f,c}(x) → c` as `|x| → ∞`. Every bounded
  harmonic function on `Ω` with limit `f(ξ)` at every regular point `ξ ∈ ∂Ω` has a limit `c` at
  infinity and equals `H_{f,c}` (`exteriorDirichlet_three_le`).
- **`n = 2`.** `H_{f,c}` does not depend on `c` and has a limit at infinity, and every bounded
  harmonic function on `Ω` with limit `f(ξ)` at every regular point of `∂Ω` equals it
  (`exteriorDirichlet_two`). It has these limits itself, and its limit at infinity is `∫ f dω_∞`
  for a probability measure `ω_∞` on `∂Ω`, the harmonic measure at infinity.
- The regular points of `∂Ω` are the points at which `K` is not thin (§6.2). A point of the
  boundary of a bounded component `W` of `Ω` that is regular for `Ω` is regular for `W`, because
  `ℝⁿ ∖ W ⊇ K`.

The Green function of `ℝ² ∖ K` with pole at infinity, whose constant term is the Robin constant of
`K`, is owned by AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (Layer 2) and is not used
here. The route for `n ≥ 3`: the limit at infinity of a bounded harmonic function outside a ball is
NewtonianPotentialAndKelvinTransform §3.1. The difference `w` of two bounded solutions with the same
limit tends to `0` at infinity and at the regular points, and the irregular points form a polar set
(Kellogg's theorem, §6.2). On `Ω ∩ B(0, R)` with `|w| ≤ ε` on `S(0, R)`, the extended minimum
principle (§4.2) gives `|w| ≤ ε`, so `w = 0`. For `n = 2`, §4.2 applies to `Ω` itself, with no
condition at infinity, and the inversion `x ↦ x/|x|²` (NewtonianPotentialAndKelvinTransform §1.2
with `n = 2`) and §4.4 give the limit at infinity. `H_{0,1} = 0` in the plane, so `H_{f,c}` does not
depend on `c`.

*Needs:* §§5.1–5.3, 6.2, 4.1–4.2, 4.4; NewtonianPotentialAndKelvinTransform §1.2 (the Kelvin
transform, for `n = 2`); NewtonianPotentialAndKelvinTransform §3.1 (the limit at infinity).

**Checks.**

- `n = 3`, `K = B̄(0, r)`, `f = a`: `H_{f,c}(x) = c + (a − c) r/|x|`; here `v_K = r/|x|`, the
  equilibrium potential, and `1 − v_K` is the free solution. With `r = 1`, `f` continuous and
  `c = 0`, `H_{f,0}` is the solution of NewtonianPotentialAndKelvinTransform §3.2.
- `n = 3`, `K = B̄(0, 1)`, `f = x₃`: `H_{f,c} = x₃|x|^{−3} + c(1 − |x|^{−1})`, the Kelvin transform
  of `x₃` plus the free solution.
- `n = 2`, `K = B̄(0, r)`: for `f = a` the bounded solution is `a`, while `a + b log(|x|/r)` are
  unbounded solutions with the same boundary values. For `f(re^{iφ}) = cos φ` it is
  `r x₁/|x|²`, with limit `0` at infinity; `ω_∞` is the normalized arc length.
- `n = 3` and `K` a segment: `K` is polar, every point of it is irregular, and the bounded harmonic
  functions on `ℝ³ ∖ K` are the constants (§4.2 and Liouville's theorem), whatever `f` is; this is
  why `K` is assumed not polar.
- The converse of the last bullet fails. Take the thorn `T_f` of §7.1 with `f(z) = e^{−1/z}/4`,
  `W` its interior and `K = ∂W`, which contains a disc. `K ⊆ T̄_f` is thin at `0`, so `0` is
  irregular for `Ω = ℝ³ ∖ K`. But `ℝ³ ∖ W ⊇ ℝ³ ∖ T̄_f` is not thin at `0`, or `ℝ³` would be thin
  there as the union of two sets thin at `0` (§6.1); so `0` is regular for `W`.

### 12.2 Phragmén–Lindelöf theorems for subharmonic functions

For an unbounded open `Ω`, a set `A ⊆ ℝⁿ` is **thin at `∞`** when its image under the inversion
`x ↦ x/|x|²` is thin at `0` (`IsThinAtInfty`). For `s` subharmonic on `Ω` write
`M(r) = sup_{Ω ∩ S(0,r)} s`. Prove:

- **Bounded functions.** Let `n ≥ 3` and `ℝⁿ ∖ Ω` not thin at `∞`, or `n = 2` and `ℝ² ∖ Ω` not
  polar. If `s` is subharmonic on `Ω`, bounded above, and `limsup_{x→ξ} s(x) ≤ 0` for every
  `ξ ∈ ∂Ω` outside a polar set, then `s ≤ 0` (`phragmenLindelof_of_not_isThinAtInfty`).
- For `n ≥ 3` the condition on `ℝⁿ ∖ Ω` in the previous bullet is necessary.
- **Thinness at `∞`.** For `n ≥ 3`, `A` is thin at `∞` exactly when
  `Σ_k 2^{−k(n−2)} cap*(A ∩ {2^k ≤ |x| ≤ 2^{k+1}}) < ∞`, `cap*` the outer Newtonian capacity.
- **The half-space.** If `s` is subharmonic on `H = {x_n > 0}`, `limsup_{x→ξ} s(x) ≤ 0` for every
  `ξ ∈ ∂H`, and `liminf_{r→∞} M(r)/r ≤ 0`, then `s ≤ 0` (`phragmenLindelof_halfSpace`).
- **Planar sectors.** If `S_θ = {z ≠ 0 : |arg z| < θ/2}` with `0 < θ ≤ 2π`, `s` is subharmonic on
  `S_θ`, `limsup s ≤ 0` at every point of `∂S_θ`, and `liminf_{r→∞} M(r) r^{−π/θ} ≤ 0`, then
  `s ≤ 0`.

Mathlib's `PhragmenLindelof` namespace proves the holomorphic versions on strips, quadrants and the
right half-plane; the theorems here are for subharmonic functions in every dimension. The route of
the first bullet: in the plane it is the extended minimum principle of §4.2 applied to `−s`. For
`n ≥ 3`, `s` is at most `(sup s)⁺` times the harmonic measure of `Ω ∩ S(0, R)` in `Ω ∩ B(0, R)`,
which decreases to `1 − R̂^{ℝⁿ∖Ω}_1` as `R → ∞`. The Kelvin transform carries `R̂^{ℝⁿ∖Ω}_1` to the
balayage of `|x|^{2−n}` onto the inverted set, so `R̂^{ℝⁿ∖Ω}_1 = 1` on `Ω` exactly when `ℝⁿ ∖ Ω` is
not thin at `∞` (§6.1); otherwise `1 − R̂^{ℝⁿ∖Ω}_1` is a counterexample. The Wiener-type test is
§7.1 at `0` after the Kelvin transform, which multiplies capacities in the shell
`{2^k ≤ |x| ≤ 2^{k+1}}` by factors comparable to `2^{−2k(n−2)}`. For the half-space, `s` is at most
`M(R)⁺` times the harmonic measure of `H ∩ S(0, R)` in `H ∩ B(0, R)`. By reflection that is
`∫_{H∩S(0,R)} (P_R(x, ζ) − P_R(x̄, ζ)) dσ(ζ) ≤ C(n) x_n/R` for `|x| ≤ R/2`, `P_R` the Poisson kernel
of `B(0, R)`. For the sector, `z ↦ z^{π/θ}` maps `S_θ` onto the right half-plane, and a subharmonic
function composed with a holomorphic map is subharmonic: by §1.1's smoothing, applied to `−s`, the
mollifications of `s` are smooth subharmonic functions decreasing to `s`,
`Δ(u ∘ F) = |F′|²(Δu) ∘ F` for `C²` functions `u`, and a decreasing limit of subharmonic functions
is subharmonic.

*Needs:* §§4.1–4.2, 5.1–5.3, 6.1–6.2, 7.1, 1.1, 3.2–3.3; NewtonianPotentialAndKelvinTransform §1.2
(the Kelvin transform); PDE §3.4 (the Poisson kernel of the ball); Tau Ceti
`TauCeti.ballPoissonKernel`; Mathlib `EuclideanGeometry.inversion`.

**Checks.**

- The hypotheses are sharp: `x_n` on `H`, and `Re z^{π/θ} = r^{π/θ}cos(πφ/θ)` on `S_θ`, vanish on
  the boundary, are positive, and have `M(r) = r` and `M(r) = r^{π/θ}`.
- `n = 3`, `Ω = ℝ³ ∖ B̄(0, 1)`: `s = 1 − |x|^{−1}` is bounded, harmonic, `0` on the sphere and
  positive. The ball is thin at `∞`, its Wiener series having finitely many nonzero terms.
- `n = 3`, `A = {|x′| ≤ 1}` an infinite solid cylinder, `k ≥ 3`: `A ∩ {2^k ≤ |x| ≤ 2^{k+1}}`
  contains the cylinder `{|x′| ≤ 1, 2^k ≤ x₃ ≤ 2^k + 2^{k−1}}`, hence the prolate spheroid of §3.2
  with semi-axes `a = 2^{k−2}` and `b = 1`. Its capacity is `4πc/log((a + c)/b)` with
  `c = (a² − 1)^{1/2} ≥ a/2`, at least `π2^{k−1}/((k − 1) log 2)`. So the terms of the series are at
  least `π/(2(k − 1) log 2)`, the series diverges, and the bounded form holds on `ℝ³ ∖ A`.
- `n = 3`, `A` a closed half-line: `A` is polar, a countable union of segments (§§4.1, 4.3), so its
  series vanishes and the boundary hypothesis is empty. `s = 1` shows that the conclusion fails, as
  the theorem requires.

### 12.3 Non-divergence operators

Let `L = a^{ij}∂_{ij}` be as in the conventions, acting on `u ∈ W^{2,n}_loc(Ω) ∩ C(Ω̄)`; `u` is
a **subsolution** when `Lu ≥ 0` almost everywhere (PDE §5.5 writes the operator as `−a^{ij}∂_{ij}`).
A point `ξ ∈ ∂Ω` is **`L`-regular** when it has a barrier: `w ∈ W^{2,n}_loc(Ω ∩ B(ξ, ρ))`,
continuous on `Ω̄ ∩ B(ξ, ρ)`, with `Lw ≤ 0`, `w(ξ) = 0` and `w > 0` elsewhere. Prove, with
constants depending on `n`, `Λ/λ` and `δ` only:

- **Boundary weak Harnack inequality.** Let `w ∈ W^{2,n}_loc(Ω ∩ B(x₀, 2r))` with `w ≥ 0` and
  `Lw ≤ 0` there and `liminf_{x→ξ} w(x) ≥ M` for `ξ ∈ ∂Ω ∩ B(x₀, 2r)`, and let `w_M` be
  `min(w, M)` on `Ω` and `M` off `Ω`. Then `(⨍_{B(x₀,2r)} w_M^p)^{1/p} ≤ C inf_{B(x₀,r)} w_M` with
  `p, C > 0` depending only on `n` and `Λ/λ`.
- **Landis's growth lemma** (Landis). If `u` is a subsolution on `Ω ∩ B(x₀, 2r)`, `u ≤ 0` on
  `∂Ω ∩ B(x₀, 2r)`, and `|B(x₀, 2r) ∖ Ω| ≥ δ|B(x₀, 2r)|`, then
  `sup_{Ω∩B(x₀,r)} u⁺ ≤ η sup_{Ω∩B(x₀,2r)} u⁺` with `η = η(n, Λ/λ, δ) < 1`.
- **Phragmén–Lindelöf under a density condition.** If `|B(0, r) ∖ Ω| ≥ δ|B(0, r)|` for all
  `r ≥ r₀`, `u` is a subsolution on `Ω`, `u ≤ 0` on `∂Ω` and `u⁺ ≢ 0`, then
  `liminf_{r→∞} r^{−α} sup_{Ω∩B(0,r)} u > 0` with `α = log₂(1/η) > 0`.
- **Boundary regularity.** Let `|B(ξ, r) ∖ Ω| ≥ δ|B(ξ, r)|` for `0 < r ≤ ρ₀`, as under an exterior
  cone condition at `ξ`. For every such `L`, a solution `u` of `Lu = 0` with `u = g` on `∂Ω`
  satisfies `|u(x) − g(ξ)| ≤ osc_{∂Ω∩B(ξ,ρ)} g + C(|x − ξ|/ρ)^α sup_Ω |u|` for `0 < ρ ≤ ρ₀`.
- **Regular points depend on the operator.** For `b > −1` let `a = I + b x̂⊗x̂`, `x̂ = x/|x|`,
  which is uniformly elliptic with `Λ/λ = max(1 + b, (1 + b)^{−1})` and smooth off `0`. On
  `B(0, 1) ∖ {0}` the function `|x|^γ` with `γ = (b − n + 2)/(1 + b)` solves `Lu = 0`. When
  `b > n − 2` it is a barrier at `0`, so the isolated boundary point `0`, irregular for the
  Laplacian (§6.2), is regular for `L` (Gilbarg and Serrin; Miller).

The route of the boundary weak Harnack inequality (Gilbarg–Trudinger, Chapter 9) is the measure
estimate, from the Aleksandrov–Bakelman–Pucci estimate, and the covering argument that prove PDE
§5.5's weak Harnack inequality, applied to `w_M`, which is a supersolution where it is below `M`.
Landis's lemma applies it to `w = M − u`, `M = sup u⁺`: the `Lᵖ` mean of `w_M` over `B(x₀, 2r)` is
at least `δ^{1/p}M`, which bounds its infimum on `B(x₀, r)` from below. The other bullets iterate
the lemma over dyadic balls. Miller also constructed boundary points regular for the Laplacian and
irregular for some `L`.

*Needs:* §6.2; PDE §3.2 (the Aleksandrov–Bakelman–Pucci estimate); PDE §5.5 (the weak Harnack
inequality and the covering lemma of its proof); PDE §3.4 (barriers).

**Checks.**

- `L(|x|^γ) = γ|x|^{γ−2}((1 + b)γ + n − 2 − b)`, from `Δ|x|^γ = γ(γ + n − 2)|x|^{γ−2}` and
  `x̂⊗x̂ : D²|x|^γ = γ(γ − 1)|x|^{γ−2}`. For `b = 0` this is the Laplacian, `γ = 2 − n`.
- `γ < 1` for every `b > −1`, and `γ ≠ 0` for `b ≠ n − 2`, so for those `b`,
  `|x|^γ ∉ W^{2,n}(B(0, 1))`, its second derivatives being of order `|x|^{γ−2}`: the barrier is not
  a strong solution across `0`, in line with the uniqueness of strong solutions on the ball.
- For `L = Δ` on `H`, the growth exponent of `x_n` is `1`, so `α ≤ 1` for density `1/2`. In the
  slit plane the complement has measure `0`, so the density condition fails; for the Laplacian
  §12.2 still applies there, with the sharp exponent `1/2` of `Re √z`.

### Dependencies

Layers 1 and 3–7; PDE §§3.2, 3.4 and 5.5; NewtonianPotentialAndKelvinTransform §§1.2 and 3.1;
Tau Ceti's Poisson kernel of the ball; Mathlib's inversion.

## Scope and ownership

This roadmap owns, on open subsets of `ℝⁿ`, `n ≥ 2`: superharmonic functions with values in
`(−∞, +∞]` beyond the basics of PDE §3.2a, potentials of measures, Riesz measures and the local
Riesz decomposition; Greenian sets, the Green function of an arbitrary open set, Green potentials
and the Riesz decomposition; energy, Green and Newtonian capacity, equilibrium measures, the
Frostman maximum principle, the Dirichlet principle, outer capacity and capacitability; polar
sets, Evans potentials, removable sets, the extended minimum principle, planar Greenian sets, the
Hausdorff criteria for polar sets and the planar isolated singularities; reduced functions,
balayage and the fundamental convergence theorem, the Perron–Wiener–Brelot method on arbitrary
open sets with Wiener's and Brelot's resolutivity theorems, and harmonic measure; thinness, the
fine topology, the Kellogg–Evans theorem and the regular boundary points; Wiener's criterion,
Keldysh's uniqueness and stability theorems, Wiener's approximation, the Keldysh–Deny theorem and
Walsh's theorem in the plane; the Sobolev, Bessel and Riesz capacities of Hilbert spaces;
quasi-continuous representatives, Lebesgue points quasi-everywhere, Hedberg's description of
`H¹₀(Ω)`, the variational solution as the PWB solution, and obstacle problems; for `n ≥ 3`, the
Grüter–Widman Green function, the Littman–Stampacchia–Weinberger theorem and Stampacchia's duality
solutions with measure data; the Martin boundary, Martin's representation theorem, and the positive
harmonic functions of the ball and of the half-space; the exterior Dirichlet problem for
complements of compact sets, Phragmén–Lindelöf theorems for subharmonic functions, and Landis's
growth lemma with its consequences for non-divergence operators.

- **PDE** owns the mean values and harmonic functions of §3.1, the maximum principles and the
  Aleksandrov–Bakelman–Pucci estimate of §3.2, the Harnack inequalities of §3.3, and in §3.4 the
  fundamental solution, the Green and Poisson kernels of balls, disks and half-spaces, Perron's
  method with barriers, the exterior-sphere and exterior-cone barriers, the necessity of barriers
  and Lebesgue's spine; weak solutions in `H¹₀` (§4.2); and De Giorgi–Nash–Moser (§5.4) and
  Krylov–Safonov (§5.5).
  [PR 3027](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3027) adds §3.2a, upper
  semicontinuous subharmonic functions in every dimension with local integrability, monotone means
  and the maximum principle, and §3.4a, the Riesz representation on balls and Hartogs' lemma. This
  roadmap consumes all of these and restates none. §1.1's smoothing states as a target the
  mollification that PDE §3.2a uses in its route. Perron's method of PDE §3.4 is extended here to
  the PWB method on arbitrary open sets (§5.2), and PDE's barriers are characterized by thinness
  (§6.2). The exterior cone and Lebesgue's spine are examples for Wiener's criterion (§7.1), and
  §12.3's regularity under exterior density contains the exterior-cone condition for
  non-divergence operators.
- **NewtonianPotentialAndKelvinTransform**
  ([PR 3343](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3343)) owns the Kelvin
  transform in every dimension (Layer 1) and, for `n ≥ 3`, removable isolated singularities,
  Bôcher's theorem and the positive harmonic functions on the punctured space (Layer 2), the limit
  at infinity and the exterior problem for the sphere (Layer 3), Newton's shell theorem and Gauss's
  law (Layer 4), and the multipole expansion in `ℝ³`; it leaves the planar case of Layers 2–4 and
  capacity out. This roadmap consumes §1.2 (in §§4.4, 11.3, 12.1 and 12.2), §3.1 (in §12.1) and
  §4.1 (in §1.2). Its §§2.2, 2.3 and 3.2 are compared in Checks (§§11.3, 11.2 and 12.1): §4.2 here
  proves the removability of polar sets, of which a point is a case, and §4.4 proves Bôcher's
  theorem in the plane by a route that works in every dimension, without consuming
  NewtonianPotentialAndKelvinTransform §§2.1–2.3.
- **StochasticCalculus** owns, in §6.5, the Brownian exit law of balls and the probabilistic
  solution of the Dirichlet problem on regular domains (S6.5.0), and the representation of the
  harmonic Hardy spaces of the ball by boundary functions and measures (S6.5.2). §11.3 consumes the
  latter at `p = 1`. The identification of the Brownian exit law with harmonic measure on every
  bounded open set (Kakutani's theorem) and the probabilistic description of thinness are not part
  of either roadmap.
- **FractalGeometry** owns Frostman's lemma (§3.2) and the energy criterion for Hausdorff
  dimension with its converse for compact sets (§3.3). §§4.3 and 8.2 consume §3.3.
- **Hyperfunctions** owns the harmonic Runge theorem in `ℝ^{2n}` (§2.0a), which Walsh's theorem in
  §7.3 consumes with `n = 1`. It also owns the Newton potential `E ∗ T` of a compactly supported
  distribution, with `E = −Φ`; §1.2's potentials of measures, superharmonic and lower
  semicontinuous and under a growth condition in place of compact support, agree with `−E ∗ μ` for
  compactly supported `μ` and consume nothing from it.
- **ConvexAnalysisAndDuality** owns Choquet's theorem (§6.1) and the Choquet–Meyer theorem for
  simplices (§6.2), which Martin's representation theorem in §11.2 consumes.
- **ProjectionsSlicesAndKakeya** owns the Riesz `s`-capacity of metric spaces and the capacitary
  dimension (§§1.1–1.2). §§3.2 and 8.2 relate their capacities to it in Checks and consume nothing
  from it.
- **AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials** ([PR
  3488](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3488)) owns, in its Layers 1 and 2,
  the logarithmic potential theory of plane compacts: logarithmic energy, equilibrium measures,
  Frostman's theorem for the logarithmic kernel, and the Green function with pole at infinity.
  **ClassicalArithmeticCompletion** owns the transfinite diameter (§§6.18 and 6.56) and the
  Dirichlet capacity `Cap_D` of radial slit condensers (§6.42), with the annulus formula (§6.54).
  This roadmap's planar capacity is the Green capacity relative to a Greenian set, normalized as in
  ClassicalArithmeticCompletion §6.42, and it uses neither the logarithmic capacity nor the Robin
  constant.
- **ComplexComparisonPartII**, in its §§C5.4a–C5.4c added by PR 3027, states plurisubharmonic
  functions and pluripolar sets on complex manifolds, and **SingularHermitianMetricsAndL2Methods**
  (PR 3027) derives from them and from PDE §§3.2a and 3.4a its §§0.1–0.5, among them the Riesz
  representation on balls of `ℂⁿ` (§0.3a). Subharmonic functions and polar sets in `ℂ = ℝ²` are the
  case `n = 1` of plurisubharmonic functions and pluripolar sets; this roadmap is real-variable and
  consumes nothing from either.
- **ComplexComparisonPartII**, in its C7.7 added by PR 3027, builds the Green function of a bounded
  planar domain by Perron's method; it is `−2π G_Ω` in this roadmap's normalization (Conventions).
  **ConformalMappingPartII** owns Perron's method, the Dirichlet problem and the Green function on
  Riemann surfaces. Neither is consumed here.
- **RieszPotentialTheory** (Landkof) owns, for the Riesz kernels `|x − y|^{α−n}`, `0 < α < n`,
  `α ≠ 2`, energy, capacity, equilibrium measures and the Robin-case maximum principles. Its
  Layers 1–3 also cover `α = 2`, where they restate in the bare normalization the Newtonian theory
  owned here; it consumes §1.1, and compares §§3.1–3.3, 5.1 and 8.2 in Checks and remarks.
<<<<<<< HEAD
- **CoulombAndRieszGases** (Serfaty, Borodachov–Hardin–Saff) owns the equilibrium problem with an
  external field for the kernels `|x|^{−s}/s` and `−log|x|`, `−2 < s < d`, and Coulomb and Riesz
  gases. It consumes §1.1 (superharmonic functions, means and the minimum principle) and §5.1
  (the domination principle).
=======
>>>>>>> 1630cd8cf (Add RieszPotentialTheory roadmap (after Landkof))
- **Capacitability.** Tau Ceti has, from revision `f98bd9c3c20` on, Choquet capacities and the
  capacitability of analytic sets
  (`MeasureTheory/Constructions/Polish/Capacitability.lean`), which no roadmap owns; §3.3 consumes
  them. Tau Ceti also realises PDE §3.4's exterior-cone barrier and Lebesgue's spine from that
  revision on.
- **Prior formalization.** As NewtonianPotentialAndKelvinTransform's survey reports,
  [lean-CKMA](https://github.com/bjbraams/lean-CKMA) (B. Braams, read there at commit `a3d5c53`)
  states Newtonian capacity, equilibrium measures and Wiener's criterion in
  `CKMA/Analysis/Potential/Capacity.lean`. This roadmap is developed independently and consumes
  nothing from it.
- Not part of this roadmap: capacities of `W^{1,p}` and of Bessel potential spaces for `p ≠ 2`, and
  nonlinear potential theory; harmonic measure in the plane through conformal maps (Beurling's
  projection theorem, Makarov's theorem); the logarithmic capacity of plane compacts and the Green
  function with pole at infinity; Kakutani's theorem and probabilistic potential theory; minimal
  thinness and fine limits at the Martin boundary (the Fatou–Naïm–Doob theorem); harmonic spaces,
  Dirichlet forms and axiomatic potential theory; the Green function of divergence-form operators in
  the plane; harmonic approximation by harmonic polynomials in higher dimensions beyond the
  Keldysh–Deny theorem; existence for the Dirichlet problem of non-divergence operators on general
  domains, and viscosity solutions; Riesz potential theory of order `α ≠ 2` (`α`-superharmonic
  functions).

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `EReal` (`Mathlib/Data/EReal/Basic.lean`) and `LowerSemicontinuousOn`
  (`Mathlib/Topology/Semicontinuity/Defs.lean`): the values and the semicontinuity of
  superharmonic functions, used from §1.1 on.
- `InnerProductSpace.HarmonicOnNhd` (`Mathlib/Analysis/InnerProductSpace/Harmonic/Basic.lean`):
  harmonic functions, used throughout.
- `circleAverage_log_norm_sub_const_eq_posLog`
  (`Mathlib/Analysis/SpecialFunctions/Integrals/PosLog.lean`): the circle average of `log|z − a|`,
  used for the planar potentials of §1.2 and the Check of §5.3.
- `MeasureTheory.lintegral_lintegral_swap` (`Mathlib/MeasureTheory/Measure/Prod.lean`): Tonelli's
  theorem, used for the super-mean-value inequality of potentials in §1.2.
- `ContDiffBump` (`Mathlib/Analysis/Calculus/BumpFunction/Basic.lean`) and
  `MeasureTheory.convolution` (`Mathlib/Analysis/Convolution.lean`): the mollifiers of §1.1's
  smoothing.
- `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean`): Plancherel on
  `L²`, used for energies in §3.1 and for Bessel and Riesz capacities in §8.2.
- `MeasureTheory.AnalyticSet` (`Mathlib/MeasureTheory/Constructions/Polish/Basic.lean`): analytic
  sets, for capacitability in §3.3.
- `MeasureTheory.Measure.hausdorffMeasure`, `MeasureTheory.Measure.mkMetric`
  (`Mathlib/MeasureTheory/Measure/Hausdorff.lean`) and `dimH`
  (`Mathlib/Topology/MetricSpace/HausdorffDimension.lean`): the Hausdorff measures, gauges and
  dimension of §4.3.
- `MeasureTheory.measure_toMeasurable` (`Mathlib/MeasureTheory/Measure/MeasureSpaceDef.lean`): a
  measurable hull with the same measure, used in §4.3.
- `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`
  (`Mathlib/Topology/ContinuousMap/StoneWeierstrass.lean`): the Stone–Weierstrass theorem, used in
  §5.2 and §7.3.
- `RealRMK.rieszMeasure` (`Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean`): the
  Riesz–Markov–Kakutani theorem, which defines harmonic measure in §5.3 and is used in §7.2.
- `Real.Gamma` (`Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`): the constants `c_{n,α}` of
  §8.2.
- `EuclideanGeometry.inversion` (`Mathlib/Geometry/Euclidean/Inversion/Basic.lean`): the inversion
  in thinness at `∞`, §12.2.
- Mathlib has Phragmén–Lindelöf theorems for holomorphic functions only (`PhragmenLindelof`,
  `Mathlib/Analysis/Complex/PhragmenLindelof.lean`). It has no superharmonic functions with
  infinite values, Green functions of general open sets, capacity or polar sets.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `newtonianKernel` (`Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean`) and
  `planarNewtonianKernel` (`Analysis/PDE/FundamentalSolution/Planar/Basic.lean`): the fundamental
  solution `Φ`, with a finite value at the pole, used from §1.2 on.
- `integral_laplacian_mul_newtonianKernel_sub`
  (`Analysis/PDE/FundamentalSolution/Euclidean/DistributionalLaplacian.lean`): `−ΔΦ = δ₀` for
  `n ≥ 3`, used for the Riesz measures of potentials in §1.2.
- `SubharmonicOn` (`Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`): continuous subharmonic
  functions, the agreement of §1.1.
- `harmonicOnNhd_iff_weaklyHarmonicOn` (`Analysis/InnerProductSpace/Harmonic/Weyl.lean`): Weyl's
  lemma, used in §1.3.
- `harmonicOnNhd_iSup_of_monotone` (`Analysis/PDE/Harnack/Convergence.lean`): Harnack's principle
  for increasing sequences, used in §2.1.
- `ballGreenKernel`, `ballPoissonKernel` (`Analysis/PDE/GreenFunction/Ball.lean`),
  `planarGreenKernelDisk` (`Analysis/PDE/GreenFunction/Disk.lean`), `halfSpaceGreenKernel`,
  `halfSpacePoissonKernel` (`Analysis/PDE/GreenFunction/HalfSpace.lean`) and `ballPoissonIntegral`
  (`Analysis/PDE/PoissonIntegral/Ball.lean`): the kernels of balls, disks and half-spaces, used in
  the Poisson modification of §1.1, the agreements of §§2.1, 5.2 and 5.3, the half-space of §11.3
  and the ball estimate of §12.2.
- `perronSolution`, `harmonicOnNhd_perronSolution` (`Analysis/PDE/Perron/Basic.lean`), `IsBarrier`,
  `tendsto_perronSolution_of_isBarrier` and `isBarrier_newtonianKernel_sub`
  (`Analysis/PDE/Perron/Barrier.lean`): Perron's solution and barriers, used in §§2.1 and 6.2, the
  exterior-sphere barrier `isBarrier_newtonianKernel_sub` also in §§3.1 and 5.2.
- `W1p`, `W1p.value`, `W1p.gradient` (`Analysis/Sobolev/W1p/Basic.lean`), `W1p0`
  (`Analysis/Sobolev/W1p/Zero.lean`) and `W1p0.extendByZeroL`
  (`Analysis/Sobolev/W1p/Extension.lean`): the spaces `H¹` and `H¹₀` of Layers 8–10, their
  representatives and gradients, and extension by zero.
- `maximalFunction` and `eLpNorm_maximalFunction_le`
  (`MeasureTheory/Integral/MaximalFunction.lean`): the Hardy–Littlewood maximal inequality, used
  in §9.1.
- `D1p0`, `D1p0.sobolevEmbeddingL` and `D1p0.hasWeakFDerivOn_sobolevEmbeddingL`
  (`Analysis/Sobolev/D1p0/Basic.lean`): the homogeneous space `Ḣ¹(ℝⁿ)` of §8.1.
- `PDE.UniformlyEllipticOn` (`Analysis/PDE/Ellipticity/Basic.lean`): the coefficient hypotheses
  of Layer 10, used in the Lean statement of §10.1.

From revision `f98bd9c3c20` on, after the pin:

- `IsChoquetCapacity`, `IsChoquetCapacity.of_compactSpace` and
  `IsChoquetCapacity.analyticSet_eq_biSup_isCompact`
  (`MeasureTheory/Constructions/Polish/Capacitability.lean`): Choquet's capacitability theorem,
  used in §3.3. `IsChoquetCapacity` asks for continuity along decreasing closed sets, which is why
  §3.3 applies it on a compact space.

### From TauCetiRoadmap.PDE

- §3.1 (C12): Weyl's lemma, consumed in §1.3.
- §3.2 (C13): the Aleksandrov–Bakelman–Pucci estimate, consumed in §12.3.
- §3.2a, added by [PR 3027](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3027): upper
  semicontinuous subharmonic functions in every dimension, their means over continuous majorants,
  local integrability, monotone means and the maximum principle, consumed in §1.1.
- §3.3 (C14): the Harnack inequality and Harnack's principle, consumed in §§2.1, 5.2, 5.3, 7.1 and
  11.1.
- §3.4 (C15): the fundamental solution and the Newtonian potential theorem, the Green and Poisson
  kernels of balls, disks and half-spaces, the Poisson integral of the ball, Perron's method and its
  barriers, consumed in §§1.1–1.2, 2.1, 3.1, 5.2–5.3, 6.2, 11.3, 12.2 and 12.3. Its exterior-cone
  barrier and Lebesgue's spine are the examples of §7.1.
- §3.4a, added by PR 3027: the Riesz representation on balls, consumed in §1.3.
- §4.1 (D16): the adapter between the operator-bound and inverse-coercive ellipticity predicates,
  consumed in Layer 10.
- §4.2 (D17): existence and uniqueness of weak solutions in `H¹₀(Ω)` for bounded coercive forms,
  with boundary data `u − g ∈ H¹₀(Ω)`, consumed in §3.2 and Layer 10.
- §5.4 (E23): De Giorgi's local boundedness, the Hölder estimate and the Harnack inequality for
  bounded measurable coefficients, with the inhomogeneous estimate, consumed in Layer 10.
- §5.5 (E24): the weak Harnack inequality for strong solutions, with the measure estimate and the
  covering lemma of its proof, consumed in §12.3.

### From TauCetiRoadmap.NewtonianPotentialAndKelvinTransform

[PR 3343](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3343); its Layer 1 holds in every
dimension, the rest for `n ≥ 3`:

- §1.2: the Kelvin transform preserves harmonicity (`harmonicAt_kelvinTransform_iff`), consumed in
  §§4.4, 11.3, 12.1 and 12.2.
- §3.1: a harmonic function outside a ball that is bounded on one side has a limit at infinity
  (`exists_tendsto_cocompact_of_bddBelow_or_bddAbove`), consumed in §12.1.
- §4.1: Newton's shell theorem (`integral_newtonianKernel_sub_smul_sphere`), consumed in §1.2.

### From TauCetiRoadmap.StochasticCalculus

- §6.5, item S6.5.2 at `p = 1`: a harmonic function on the unit ball with bounded radial `L¹`
  norms is the Poisson integral of a finite signed measure on the sphere, consumed in §11.3.

### From TauCetiRoadmap.FractalGeometry


- §3.3: finite `s`-energy gives infinite `s`-dimensional Hausdorff measure
  (`hausdorffMeasure_eq_top_of_energy_ne_top`), and its converse for compact sets, consumed in
  §§4.3 and 8.2.

### From TauCetiRoadmap.ConvexAnalysisAndDuality

- §6.1: Choquet's theorem (`exists_probabilityMeasure_barycenter_extremePoints`), consumed in §11.2.
- §6.2: the Choquet–Meyer theorem (`isChoquetSimplex_iff_existsUnique`), consumed in §11.2.

### From TauCetiRoadmap.Hyperfunctions

- §2.0a, its step **Harmonic Runge**: a function harmonic near a compact set `K_j` of a filled
  exhaustion of an open `Ω ⊆ ℝ^{2n}` is a `C^m(K_j)`-limit of functions harmonic on `Ω`, consumed in
  §7.3 with `n = 1` and `Ω = ℝ²`.

## References

- D. R. Adams, L. I. Hedberg, *Function Spaces and Potential Theory*, Grundlehren der
  mathematischen Wissenschaften 314, Springer, 1996: Chapters 2 and 5 (§8.2), Chapter 6 (§9.1),
  Chapter 9 (§9.2).
- D. H. Armitage, S. J. Gardiner, *Classical Potential Theory*, Springer Monographs in
  Mathematics, Springer, 2001: Chapter 4 (§2.2), Chapter 5 (§5.1), Chapters 6–7 (§§6.2, 7.1),
  Chapter 8 (§11.2).
- S. Axler, P. Bourdon, W. Ramey, *Harmonic Function Theory*, 2nd ed., Graduate Texts in
  Mathematics 137, Springer, 2001: Chapter 7 (§11.3).
- T. Bagby, *Quasi topologies and rational approximation*, J. Funct. Anal. 10 (1972), 259–268
  (§9.2).
- M. Brelot, *Familles de Perron et problème de Dirichlet*, Acta Litt. Sci. Szeged 9 (1939),
  133–153 (§§5.2–5.3).
- L. Carleson, *Selected Problems on Exceptional Sets*, Van Nostrand Mathematical Studies 13, Van
  Nostrand, 1967: Chapter IV (§4.3).
- G. Choquet, *Theory of capacities*, Ann. Inst. Fourier 5 (1953–1954), 131–295 (§3.3).
- J. Deny, *Systèmes totaux de fonctions harmoniques*, Ann. Inst. Fourier 1 (1949), 103–113
  (§7.3).
- H. Federer, W. P. Ziemer, *The Lebesgue set of a function whose distribution derivatives are
  `p`-th power summable*, Indiana Univ. Math. J. 22 (1972), 139–158 (§9.1).
- O. Frostman, *Potentiel d'équilibre et capacité des ensembles avec quelques applications à la
  théorie des fonctions*, Meddel. Lunds Univ. Mat. Sem. 3 (1935) (§3.2).
- S. J. Gardiner, *Harmonic Approximation*, London Mathematical Society Lecture Note Series 221,
  Cambridge University Press, 1995: Chapter 1 (§7.3).
- D. Gilbarg, J. Serrin, *On isolated singularities of solutions of second order elliptic
  differential equations*, J. Analyse Math. 4 (1955–1956), 309–340 (§12.3).
- D. Gilbarg, N. S. Trudinger, *Elliptic Partial Differential Equations of Second Order*, Classics
  in Mathematics, Springer, 2001: Chapter 9 (§12.3).
- M. Grüter, K.-O. Widman, *The Green function for uniformly elliptic equations*, Manuscripta
  Math. 37 (1982), 303–342 (§10.1).
- V. P. Havin, *Approximation in the mean by analytic functions*, Dokl. Akad. Nauk SSSR 178
  (1968), 1025–1028 (§9.2).
- L. I. Hedberg, *Non-linear potentials and approximation in the mean by analytic functions*,
  Math. Z. 129 (1972), 299–319 (§9.2).
- M. V. Keldysh, *On the solvability and stability of the Dirichlet problem*, Uspekhi Mat. Nauk 8
  (1941), 171–231 (§§7.2–7.3).
- T. Kilpeläinen, *A remark on the uniqueness of quasi continuous functions*, Ann. Acad. Sci.
  Fenn. Math. 23 (1998), 261–262 (§9.1).
- E. M. Landis, *Second Order Equations of Elliptic and Parabolic Type*, Translations of
  Mathematical Monographs 171, American Mathematical Society, 1998 (§12.3).
- W. Littman, G. Stampacchia, H. F. Weinberger, *Regular points for elliptic equations with
  discontinuous coefficients*, Ann. Scuola Norm. Sup. Pisa (3) 17 (1963), 43–77 (§10.2).
- R. S. Martin, *Minimal positive harmonic functions*, Trans. Amer. Math. Soc. 49 (1941), 137–172
  (§11.2).
- K. Miller, *Exceptional boundary points for the nondivergence equation which are regular for the
  Laplace equation and vice-versa*, Ann. Scuola Norm. Sup. Pisa (3) 22 (1968) (§12.3).
- J. Serrin, *Pathological solutions of elliptic differential equations*, Ann. Scuola Norm. Sup.
  Pisa (3) 18 (1964), 385–387 (§10.3).
- G. Stampacchia, *Le problème de Dirichlet pour les équations elliptiques du second ordre à
  coefficients discontinus*, Ann. Inst. Fourier 15 (1965), 189–258 (§10.3).
- J. L. Walsh, *The approximation of harmonic functions by harmonic polynomials and by harmonic
  rational functions*, Bull. Amer. Math. Soc. 35 (1929), 499–544 (§7.3).
- N. Wiener, *Certain notions in potential theory*, J. Math. Phys. 3 (1924), 24–51 (§7.1).
- N. Wiener, *The Dirichlet problem*, J. Math. Phys. 3 (1924), 127–146 (§5.2).
