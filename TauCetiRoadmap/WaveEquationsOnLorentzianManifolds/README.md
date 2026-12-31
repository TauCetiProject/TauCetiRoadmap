# Roadmap: wave equations on Lorentzian manifolds

**Summary.** A linear wave equation on a curved spacetime is governed by a normally hyperbolic
operator, a second-order operator whose principal symbol is the metric. This roadmap builds the
theory of such operators on Lorentzian manifolds, from local fundamental solutions to global ones.
Every normally hyperbolic operator is a connection d'Alembertian plus a potential, and on a bundle
of nonzero rank its characteristic hypersurfaces are the null hypersurfaces. Marcel Riesz's
holomorphic family of distributions on Minkowski space gives the fundamental solutions of the wave
and Klein–Gordon operators in every dimension. Transplanted to convex domains of a curved spacetime
by the exponential map, and combined with Hadamard's transport equations along radial geodesics, it gives
local fundamental solutions; in even spacetime dimension they split into a part on the light cone
and a smooth tail, and Huygens' principle holds exactly when the tail vanishes. The energy–momentum
tensor of a wave satisfies the dominant energy condition, which gives energy estimates, uniqueness
and finite speed of propagation on globally hyperbolic spacetimes, and with them the solution of the
Cauchy problem and advanced and retarded Green operators. Bär's Green-hyperbolic operators take in
symmetric hyperbolic systems, Dirac-type operators and the Proca operator. Maxwell's equations are
treated through the Lorenz gauge and the propagation of constraints. The conformally covariant wave
operator and Penrose's compactification of Minkowski space into the Einstein cylinder give the decay
of free waves and their radiation field at null infinity. Gaussian beams, approximate solutions
concentrated along a null geodesic, carry the energy of the geodesic, so a spacetime with trapped
null geodesics admits no uniform local energy decay estimate without loss.

It builds on [LorentzianGeometry](../LorentzianGeometry/README.md), whose causal theory, null
hypersurfaces and global hyperbolicity are the setting of every layer; on
[SemiRiemannianFoundations](../SemiRiemannianFoundations/README.md), whose exponential map and
convex normal neighbourhoods carry the local fundamental solutions; and on
[LinearHyperbolicCauchyProblems](../LinearHyperbolicCauchyProblems/README.md), whose Cauchy theory
on `ℝ × ℝⁿ` is used in charts.
[PseudodifferentialOperators](../PseudodifferentialOperators/README.md) supplies differential
operators on bundles and their principal symbols, and on Minkowski space the roadmap extends the
flat Green operators of
[RelativisticQuantumFieldTheory](../RelativisticQuantumFieldTheory/README.md). The supplier
contracts list the others.

Layer 1 treats normally hyperbolic operators, their Weitzenböck form and their characteristic
hypersurfaces. Layer 2 builds the Riesz distributions on Minkowski space, Layer 3 their analogues on
convex domains together with the Hadamard coefficients, and Layer 4 the local fundamental solutions
and the tail. Layer 5 treats the energy–momentum tensor, the dominant energy condition and the
divergence identities, Layer 6 energy estimates, uniqueness and domains of dependence on globally
hyperbolic spacetimes, and Layer 7 existence. Layer 8 builds the Green operators, the exact sequence
of the causal propagator and Bär's Green-hyperbolic operators. Layer 9 treats symmetric hyperbolic
systems and Dirac-type operators, Layer 10 the Maxwell and Proca equations, Layer 11 conformal
covariance and the Penrose compactification, and Layer 12 Gaussian beams.

The main sources are Bär, Ginoux and Pfäffle (2007), Bär (2015), Friedlander (1975), Günther (1988),
Ringström (2009), Alinhac (2010), Christodoulou (2000, 1986), Hawking and Ellis (1973), Riesz
(1949), Dimock (1982), Pfenning (2009), Sanders, Dappiaggi and Hack (2014), Penrose (1965), Ralston
(1969, 1982) and Sbierski (2015). Theorem numbers in Bär, Ginoux and Pfäffle, Bär (2015), Pfenning,
Sanders, Dappiaggi and Hack, and Sbierski are those of their arXiv versions. The other works, and
these five where no number is given, are cited as general references for the topic of the section:
books by chapter where a chapter is given and otherwise as a whole, papers by article.

## Conventions

- **Spacetimes.** `(M, g)` is a smooth connected Hausdorff second-countable manifold of dimension
  `n + 1`, `n ≥ 1`, with a smooth Lorentzian metric `g` of signature `(−, +, …, +)`
  (LorentzianGeometry §2.1, `LorentzianMetric`) and a time orientation (LorentzianGeometry §3.1);
  this is LorentzianGeometry's *spacetime*. So `n` is the space dimension, the `d` of
  SemilinearWaveEquations and the `n` of LinearHyperbolicCauchyProblems, and `N = n + 1` is the
  spacetime dimension, the `d` of RelativisticQuantumFieldTheory §1.8. `J^±(A)`, `I^±(A)`, `D^±(A)`,
  Cauchy surfaces and global hyperbolicity are those of LorentzianGeometry §§3.3, 7.2 and 7.3. A
  *Cauchy temporal function* is that of LorentzianGeometry §7.3: smooth, `dt(v) > 0` for every
  future causal `v`, every level set a Cauchy surface.
- **Supports.** A set `A ⊆ M` is *spacelike compact* if `A ⊆ J(K) = J^+(K) ∪ J^−(K)` for a compact
  `K`, *past compact* (*future compact*) if `A ∩ J^−(p)` (`A ∩ J^+(p)`) is compact for every `p`.
  `C^∞_c`, `C^∞_sc`, `C^∞_pc` and `C^∞_fc` denote smooth sections with support of the indicated
  kind.
- **Covectors.** `g⁻¹` is the inverse metric on `T*M`. A covector `ξ` is *timelike*, *null* or
  *causal* when `g⁻¹(ξ, ξ) < 0`, `= 0` with `ξ ≠ 0`, or one of these. It is *future-positive* if
  `ξ(v) > 0` for every future causal vector `v`; the future-positive covectors are the `−X^♭` with
  `X` future timelike, and `dt` is future-positive for every temporal function `t`.
- **Bundles and operators.** `E → M` is a smooth real or complex vector bundle of finite rank
  (SmoothBundlesConnections Layer 2). Differential operators, their order and their principal
  symbols are those of PseudodifferentialOperators P1.0, with the geometric symbol
  `σ(P)(df) = (1/m!)[…[P, f], …, f]` (`m` commutators) for `P` of order `m`, so that `σ(∂²)(ξ) = ξ²`
  on `ℝ`. `dV_g = |det g|^{1/2}|dx|` is the volume density of LocalVariationalFieldTheory §6.3. A
  *fibre pairing* is a smooth nondegenerate symmetric (real case) or Hermitian (complex case) form
  on `E`, not necessarily positive; the formal adjoint `P*` is taken with respect to a fibre pairing
  and `dV_g`: it is PseudodifferentialOperators P1.0's density transpose composed with the pairing.
  P1.0's metric adjoint, Laplace-type predicate and `∇*∇` are Riemannian, so their Lorentzian
  versions are built here (§§1.2–1.3).
- **Distributions.** Distributional sections of `E` are ComplexKahlerGeometry §5.1's
  `BundleDistribution E`, continuous linear forms on compactly supported smooth sections of
  `E* ⊗ DensityBundle M`; through `dV_g`, test sections are compactly supported smooth sections of
  `E*`, and a locally integrable section `u` is the distribution `φ ↦ ∫_M φ(u) dV_g`. Differential
  operators act on distributions by ComplexKahlerGeometry §5.11.
- **The d'Alembertian.** For a connection `∇` on `E` and the Levi-Civita connection of `g`
  (SemiRiemannianFoundations §2.4), `∇*∇u = −tr_g ∇²u = −g^{μν}(∇_μ∇_νu − Γ^ρ_{μν}∇_ρu)`; on
  functions with the trivial connection it is `□_g = −|det g|^{−1/2}∂_μ(|det g|^{1/2}g^{μν}∂_ν)`. On
  Minkowski space `ℝ^{1,n} = ℝ × ℝⁿ`, with `g = −dt² + |dx|²`, `□ = ∂ₜ² − Δ`.
  RelativisticQuantumFieldTheory writes `□ = ∂₀² − Σᵢ∂ᵢ²` with `η = (+, −, −, −)`, the same
  operator, and SemilinearWaveEquations writes `P = ∂ₜ² − Δ`.
  `R^∇(X, Y) = ∇_X∇_Y − ∇_Y∇_X − ∇_{[X,Y]}` is the curvature of `∇`; `Ric` and `scal` are those of
  SemiRiemannianFoundations §2.5, so that `scal > 0` on de Sitter space.
- **Cauchy data.** For a normally hyperbolic `P`, the Cauchy data of `u` on a spacelike hypersurface
  with future unit normal `ν` are `(u|_Σ, ∇_νu|_Σ)` with `∇` the Weitzenböck connection of `P`
  (§1.2). For another connection `∇′`, the second component changes by the order-zero term
  `(∇′_ν − ∇_ν)u`, so the existence, uniqueness and support statements do not depend on the choice;
  §8.2's symplectic formula holds for the Weitzenböck connection only.
- **Green operators.** `G_±` denotes an operator with `supp G_±f ⊆ J^±(supp f)`. `G_+` is
  RelativisticQuantumFieldTheory §1.1's `E_R` (supported in the causal future) and Bär, Ginoux and
  Pfäffle's `G_+`; the causal propagator is `G = G_+ − G_−`.
- **Lean carriers.** `Suggested.lean` states the Minkowski-space targets of Layer 2 on `ℝ × E` for a
  finite-dimensional real inner product space `E` of dimension `n`, with Tau Ceti's
  `TauCeti.minkowskiForm E`, and the pointwise algebra of Layers 1 and 5 for a bilinear form
  `b : LinearMap.BilinForm ℝ V` with Tau Ceti's `LinearMap.BilinForm.IsLorentzian`. §10.3's
  factorization is stated in an `ℝ`-algebra `A` (for the Proca operator, the endomorphisms of the
  space of forms, with `d`, `δ ∈ A`), and §11.2's Penrose map on the `(t, r)` plane `ℝ × ℝ`. The
  manifold theorems are stated in the README only: the pin has no differential operators on
  manifolds.

## Layer 1: normally hyperbolic operators

Throughout this layer `(M, g)` is a Lorentzian manifold, time orientation not needed, and `E → M` a
smooth vector bundle.

### 1.1 Symbols and characteristic hypersurfaces

A second-order linear differential operator `P` on `E` is *normally hyperbolic* if
`σ(P)(ξ) = −g⁻¹(ξ, ξ) Id_E` for every covector `ξ`. Prove (Bär, Ginoux and Pfäffle, Chapter 1;
Friedlander):

- **Local form.** `P` is normally hyperbolic if and only if in every chart and local frame
  `P = −g^{μν}∂_μ∂_ν + A^μ∂_μ + B` with smooth matrix-valued `A^μ`, `B`. If `P` is normally
  hyperbolic for `g` and `f > 0` is smooth, `fP` is normally hyperbolic for `f^{−1}g`.
- **Dual form** (`isLorentzian_dualForm`). At each point `g⁻¹` is the form `g⁻¹(ξ, η) = g(ξ^♯, η^♯)`
  on `T*M`, Tau Ceti's `LinearMap.BilinForm.dualForm` (the `b⁻¹` of LorentzianGeometry §1.3), and it
  is Lorentzian.
- **Characteristic covectors.** If `E` has nonzero rank, then `σ(P)(ξ)` is invertible exactly when
  `g⁻¹(ξ, ξ) ≠ 0`. (On a bundle of rank `0` every symbol is invertible.) By
  LorentzianGeometry §1.3, for `ξ ≠ 0`, `g⁻¹(ξ, ξ) = 0` exactly when `ker ξ` is null and
  `g⁻¹(ξ, ξ) < 0` exactly when `ker ξ` is spacelike.
- **Characteristic hypersurfaces.** A `C¹` hypersurface `S = {u = c}`, `du ≠ 0` on `S`, is
  *characteristic* for `P` if `σ(P)(du)` is not invertible at every point of `S`. If `E` has nonzero
  rank, then `S` is characteristic for `P` if and only if `g⁻¹(du, du) = 0` on `S`, if and only if
  `S` is a null hypersurface in the sense of LorentzianGeometry §4.2, and the level sets of an
  optical function (LorentzianGeometry §4.2) are characteristic. In any rank, spacelike
  hypersurfaces are nowhere characteristic.
- **Bicharacteristics.** Let `H(x, ξ) = ½g⁻¹_x(ξ, ξ)`. A curve `(x(s), ξ(s))` in `T*M` is an
  integral curve of the Hamiltonian vector field of `H` if and only if `x` is a geodesic of `g` with
  `ẋ = ξ^♯` (SemiRiemannianFoundations §3.2), so the *null bicharacteristics* of `P`, the integral
  curves in `{H = 0, ξ ≠ 0}`, project to affinely parametrized null geodesics. The integral curves
  of `−grad u` for an optical function `u` are affinely parametrized null geodesics
  (LorentzianGeometry §4.3).

Route: the local form is P1.0's symbol in coordinates. `σ(P)(ξ)` is a scalar multiple of the
identity, and `ker ξ = (ξ^♯)^⊥`, which is degenerate exactly when `ξ^♯` is null; if `ξ^♯` is
timelike, `(ξ^♯)^⊥` is spacelike by LorentzianGeometry §1.3. The equivalence with null hypersurfaces
is LorentzianGeometry §4.2's equivalent forms. The Hamiltonian field of `H` is the geodesic spray
transported by the musical isomorphism: in coordinates `ẋ^μ = g^{μν}ξ_ν` and
`ξ̇_μ = −½∂_μg^{αβ}ξ_αξ_β`, which is the geodesic equation for `x`. For an optical function,
`∇_{grad u} grad u = ½ grad g⁻¹(du, du) = 0`, so the integral curves of `grad u` are geodesics, as
LorentzianGeometry §4.3 proves.

*Needs:* LorentzianGeometry §§1.3, 4.2–4.3; SemiRiemannianFoundations §3.2;
PseudodifferentialOperators P1.0; Tau Ceti `LinearMap.BilinForm.IsLorentzian`,
`LinearMap.BilinForm.dualForm`; Mathlib `LinearMap.BilinForm.Nondegenerate`.

**Checks.**

- `□ = ∂ₜ² − Δ` on `ℝ^{1,n}`: `σ(□)(τ, ξ) = τ² − |ξ|² = −g⁻¹((τ, ξ), (τ, ξ))`, with
  `g⁻¹ = −∂ₜ ⊗ ∂ₜ + Σⱼ ∂ⱼ ⊗ ∂ⱼ`; the characteristic covectors are `τ = ±|ξ|`, `ξ ≠ 0`.
- `u = t − |x|` on `{x ≠ 0}`: `g⁻¹(du, du) = −1 + 1 = 0`, so the light cone is characteristic for
  `□`; `{t = 0}` is not, since `g⁻¹(dt, dt) = −1`.
- `∂ₜ² − 2Δ` is not normally hyperbolic for the Minkowski metric, since `σ = τ² − 2|ξ|²`; it is
  normally hyperbolic for `−dt² + ½|dx|²`, whose inverse is `−∂ₜ ⊗ ∂ₜ + 2Σⱼ ∂ⱼ ⊗ ∂ⱼ`.
- The Hamiltonian equations of `H = ½(−τ² + |ξ|²)` on `ℝ^{1,n}` give `ṫ = −τ`, `ẋ = ξ`, `τ̇ = 0`,
  `ξ̇ = 0`: straight lines with velocity `(−τ, ξ) = (τ, ξ)^♯`.

### 1.2 The Weitzenböck connection

Prove (Bär, Ginoux and Pfäffle, Lemmas 1.5.5–1.5.6, where it is the `P`-compatible connection): for
a normally hyperbolic `P` on `E` there are exactly one connection `∇` on `E`, the *Weitzenböck
connection* of `P`, and one endomorphism field `B ∈ C^∞(M, End E)` with `P = ∇*∇ + B`. In a chart
and local frame with `P = −g^{μν}∂_μ∂_ν + A^μ∂_μ + B₀`, the connection is `∇_μ = ∂_μ + ω_μ` with
`ω_μ = ½ g_{μρ}(g^{αβ}Γ^ρ_{αβ} − A^ρ)`, and `B = P − ∇*∇` is of order zero. Here `∇*∇ = −tr_g∇²` is
built from `∇` and the Levi-Civita connection of SemiRiemannianFoundations §2.4 (Conventions);
P1.0's `∇*∇` is Riemannian and is not used.

- **Compatibility.** If `P` is formally self-adjoint for a fibre pairing `( , )`, its Weitzenböck
  connection is compatible with `( , )`, `X(u, v) = (∇_Xu, v) + (u, ∇_Xv)`, and `B` is self-adjoint
  for `( , )`.
- **Naturality.** The Weitzenböck connection and `B` commute with restriction to open sets and with
  pullback under isometries and bundle isomorphisms.

Route: `∇*∇` has principal part `−g^{μν}∂_μ∂_ν`, first-order part `(g^{αβ}Γ^ρ_{αβ} − 2g^{ρμ}ω_μ)∂_ρ`
and order-zero part depending on `ω`; matching the first-order parts fixes `ω_μ`, and uniqueness
gives independence of the chart and frame. This is proved as in PseudodifferentialOperators P1.0's
Riemannian construction of the Bochner connection; the computation uses `g⁻¹` and not its
positivity. For compatibility, the formal adjoint of `∇*∇ + B` for `( , )` is `(∇′)*∇′ + B*`, where
`∇′` is the connection dual to `∇` through `( , )`, so uniqueness gives `∇′ = ∇` and `B* = B`, as in
the Riemannian case.

*Needs:* §1.1; PseudodifferentialOperators P1.0; LocalVariationalFieldTheory §6.3 (`dV_g`);
SmoothBundlesConnections B3.1–B3.3; SemiRiemannianFoundations §2.4 (the Levi-Civita connection).

**Checks.**

- `P = ∂ₜ² − ∂ₓ² + a∂ₜ` on `ℝ^{1,1}`, `a` constant: `A^t = a`, `Γ = 0`, `ω_t = ½ g_{tt}(−a) = a/2`,
  `ω_x = 0`, and `∇*∇ = (∂ₜ + a/2)² − ∂ₓ² = ∂ₜ² + a∂ₜ + a²/4 − ∂ₓ²`, so `B = −a²/4`.
- `P = □_g + m²` on functions: `∇ = d` and `B = m²`.
- Negative control: `∇*∇ + B` with `∇ = d + ω`, `ω ≠ 0` a constant `1`-form, on the trivial line
  bundle over `ℝ^{1,1}` has first-order part `−2g^{μν}ω_μ∂_ν ≠ 0`, so it is not `□ + B′` for any
  `B′`: the Weitzenböck connection of `□ + B′` is `d`.

### 1.3 Formal adjoints and the basic examples

Prove (Bär, Ginoux and Pfäffle, Chapter 1):

- **Adjoints.** If `P` is normally hyperbolic, so are its formal adjoint `P*` for any fibre pairing
  and its transpose on `E*`.
- **Connection d'Alembertians.** For every connection `∇` on `E` and `B ∈ C^∞(M, End E)`,
  `∇*∇ + B` is normally hyperbolic with Weitzenböck connection `∇`. So `□_g + V` on functions, for a
  smooth potential `V`, is normally hyperbolic, with the Klein–Gordon operator `□_g + m²` as the
  case `V = m²`.
- **The Hodge d'Alembertian.** Let `δ` be the formal adjoint of `d` on forms for the pairing
  induced by `g` (indefinite for `0 < k < n + 1`) and `dV_g`; on `1`-forms `δα = −∇^μα_μ`, and on
  functions `δd = □_g`. Then `dδ + δd` is normally hyperbolic on `k`-forms, with the Levi-Civita
  connection as Weitzenböck connection; on `1`-forms
  `(dδ + δd)α = ∇*∇α + Ric(α^♯, ·)`, the Bochner–Weitzenböck formula.
- **Hodge star.** On an oriented `M`, let `vol_g` be the volume form of the orientation, so
  `|vol_g| = dV_g`, and extend `g⁻¹` to `k`-forms by
  `g⁻¹(α¹ ∧ … ∧ α^k, β¹ ∧ … ∧ β^k) = det(g⁻¹(αⁱ, βʲ))`. Then `⋆` maps `k`-forms to `(N − k)`-forms
  by `α ∧ ⋆β = g⁻¹(α, β) vol_g`. It satisfies `⋆⋆ = (−1)^{k(N−k)+1}` on `k`-forms,
  `δ = (−1)^{N(k+1)} ⋆d⋆` on `k`-forms, and for `g̃ = Ω²g` the star of `g̃` on `k`-forms is
  `Ω^{N−2k}` times that of `g`.
- **Squares of first-order operators.** If `D` is a first-order operator with
  `σ(D)(ξ)σ(D)(η) + σ(D)(η)σ(D)(ξ) = −2g⁻¹(ξ, η) Id`, then `D²` is normally hyperbolic (Layer 9).

Route: `σ(P*)(ξ)` is the adjoint of `σ(P)(ξ)` for even order. The Bochner–Weitzenböck formula is the
Ricci identity `∇_μ∇_να_ρ − ∇_ν∇_μα_ρ = −R^σ{}_{ρμν}α_σ`, as for Riemannian metrics; no positivity
is used. `σ(D²) = σ(D)²` by P1.0's composition formula. For the Hodge star, the identities are
pointwise algebra in an orthonormal coframe, where one basis covector has `g⁻¹(e⁰, e⁰) = −1`; the
formula for `δ` follows from Stokes' theorem applied to `α ∧ ⋆β`.

*Needs:* §§1.1–1.2; PseudodifferentialOperators P1.0; LocalVariationalFieldTheory §6.3 (`dV_g`,
divergence); SemiRiemannianFoundations §2.5 (Ricci curvature).

**Checks.**

- On `ℝ^{1,n}`: `δ(f dt) = −g^{tt}∂ₜf = ∂ₜf`, and `dδ + δd` acts on `α = α_μdx^μ` componentwise as
  `□`, consistent with `Ric = 0`.
- On `ℝ^{1,n}`, `δd f = −∂^μ∂_μf = ∂ₜ²f − Δf = □f`.
- On `ℝ^{1,1}` with `vol_g = dt ∧ dx`: `⋆dt = −dx`, `⋆dx = −dt`, `⋆(dt ∧ dx) = −1`, so `⋆⋆ = 1` on
  `1`-forms and `⋆d⋆(f dt) = ∂ₜf = δ(f dt)`, as `(−1)^{N(k+1)} = 1` requires for `N = 2`, `k = 1`.

### Examples

Minkowski space with the wave and Klein–Gordon operators; `ℝ^{1,1}` with a first-order term; the
Hodge d'Alembertian on `1`-forms.

### Dependencies

LorentzianGeometry §§1.3, 4.2–4.3; SemiRiemannianFoundations §§2.4–2.5, 3.2;
PseudodifferentialOperators P1.0; SmoothBundlesConnections B3.1–B3.3; LocalVariationalFieldTheory
§6.3; Tau Ceti's Lorentzian bilinear forms and dual form.

## Layer 2: Riesz distributions on Minkowski space

Throughout this layer `M = ℝ^{1,n} = ℝ × ℝⁿ` with `γ(t, x) = t² − |x|²`, `J^±(0)` the closed
future and past cones, and `C^±(0) = ∂J^±(0)` the light cones. In `Suggested.lean` space is `E`,
`dim E = n`.

### 2.1 Riesz functions

For `α ∈ ℂ` put `C(α, n) = 2^{1−α}π^{(1−n)/2}/(Γ(α/2)Γ((α − n + 1)/2))`, an entire function of `α`
with `1/Γ` entire (`rieszConst`), and define the *Riesz functions*
`R_±(α)(t, x) = C(α, n)γ(t, x)^{(α−n−1)/2}` on the interior of `J^±(0)` and `0` elsewhere
(`rieszFunction` is `R_+`). Prove (Bär, Ginoux and Pfäffle, Definition 1.2.1, Lemma 1.2.2,
Proposition 1.2.4; Riesz 1949):

- **Local integrability** (`locallyIntegrable_rieszFunction`). For `Re α > n − 1`, `R_±(α)` is
  locally integrable, and for every test function `φ` the map `α ↦ ∫R_±(α)φ` is holomorphic on
  `{Re α > n − 1}`. For `Re α > n + 1`, `R_±(α)` is continuous.
- **Symmetries.** `R_±(α)` is invariant under the orthochronous Lorentz group, and
  `R_−(α)(t, x) = R_+(α)(−t, x)`. For real `α > n − 1`, `R_±(α) ≥ 0`.
- **Laplace transform** (`integral_rieszFunction_mul_exp`). For `Re α > n − 1` and `σ > |ξ|`,
  `∫ R_+(α)(t, x) e^{−σt + ⟨ξ, x⟩} dt dx = (σ² − |ξ|²)^{−α/2}`.

Route: in polar coordinates
`∫_{|x|<t}(t² − |x|²)^{(α−n−1)/2}dx = ½|S^{n−1}|B(n/2, (α − n + 1)/2)t^{α−1}`, which is finite
exactly when `Re α > n − 1`. Then `∫₀^∞ e^{−σt}t^{α−1}dt = Γ(α)σ^{−α}`, and Legendre's duplication
formula `Γ(α/2)Γ((α + 1)/2) = 2^{1−α}√πΓ(α)` reduces the constant to `1`. The case `ξ ≠ 0` follows
from the case `ξ = 0` by a Lorentz boost.

*Needs:* LorentzianGeometry §1.2 (the orthochronous Lorentz group); Tau Ceti
`TauCeti.minkowskiForm`, `TauCeti.minkowskiForm_apply`; Mathlib `Complex.Gamma`,
`Complex.differentiable_one_div_Gamma`, `Complex.Gamma_mul_Gamma_add_half`,
`MeasureTheory.LocallyIntegrable`, polar coordinates.

**Checks.**

- `n = 1`, `α = 2`: `C(2, 1) = ½`, `R_+(2) = ½ 1_{t>|x|}`, and
  `∫_{t>|x|} ½e^{−σt} = ∫₀^∞ te^{−σt}dt = σ^{−2}`.
- `α = n + 1`: `R_+(n + 1) = C(n + 1, n)1_{J^+(0)}` with
  `C(n + 1, n) = 2^{−n}π^{(1−n)/2}/Γ((n + 1)/2)`, and `∫_{J^+(0)}e^{−σt} = |B^n| n! σ^{−n−1}` with
  `|B^n| = π^{n/2}/Γ(n/2 + 1)`; their product is `σ^{−n−1}` by the duplication formula at
  `(n + 1)/2`. For `n = 3`, `C(4, 3) = 1/(8π)`.
- `n = 2`, `α = 2`: `R_+(2) = (2π)^{−1}(t² − |x|²)^{−1/2}` inside the cone; it is locally
  integrable, since `2 > n − 1 = 1`.

### 2.2 Analytic continuation and the recursion

Prove (Bär, Ginoux and Pfäffle, Definition 1.2.1, Lemma 1.2.2, Proposition 1.2.4; Riesz 1949):

- **Recursion for functions** (`dAlembertian`, `integral_rieszFunction_add_two_mul_dAlembertian`).
  For `Re α > n − 1` and every test function `φ`, `∫R_±(α + 2)□φ = ∫R_±(α)φ`. For every `α`,
  `γR_±(α) = α(α − n + 1)R_±(α + 2)` (`mul_rieszFunction`) and `2(α − 2)∂_μR_±(α) = R_±(α − 2)∂_μγ`
  as functions on the interior of `J^±(0)`.
- **Continuation** (`exists_entire_rieszPairing`). For every test function `φ`, `α ↦ ∫R_±(α)φ` has
  exactly one extension to an entire function; so `R_±(α)` extends to an entire family of
  distributions, with `R_±(α)[φ] = R_±(α + 2k)[□^kφ]` for `Re α > n − 1 − 2k`. For every `α ∈ ℂ`,
  `□R_±(α + 2) = R_±(α)`, `γR_±(α) = α(α − n + 1)R_±(α + 2)` and
  `2α ∂_μR_±(α + 2) = ∂_μγ R_±(α)` hold as distributions.
- **Value at zero.** `R_±(0) = δ₀`, so `R_±(−2k) = □^kδ₀` for `k ∈ ℕ`.
- **Supports** (`exists_entire_rieszPairing_two_eq_zero`). `supp R_±(α) ⊆ J^±(0)` for every `α`. If
  `α = n − 1 − 2j` for some `j ∈ ℕ` and `α ∉ {0, −2, −4, …}`, then `supp R_±(α) ⊆ C^±(0)`; for
  `α ∈ {0, −2, −4, …}`, `supp R_±(α) = {0}`; for all other `α`, `supp R_±(α) = J^±(0)`. In
  particular, for odd `n ≥ 3`, `supp R_±(2) = C^±(0)`.

Route: for `Re α > n + 1`, `R_±(α + 2)` is `C¹`, vanishes with its first derivatives on `C^±(0)`,
and `□γ^a = 2a(2a + n − 1)γ^{a−1}`; with `a = (α − n + 1)/2` and `C(α, n) = α(α − n + 1)C(α + 2, n)`
(from `Γ(z + 1) = zΓ(z)`) this gives `□R(α + 2) = R(α)` in the interior, and integration by parts.
Both sides are holomorphic on `{Re α > n − 1}`. Riesz's method defines the continuation by
`R(α)[φ] = R(α + 2k)[□^kφ]`. For the value at zero: `R_+(α)` has support in `J^+(0)`, so its pairing
with `e^{−σt}χ(t)`, `χ` a cutoff equal to `1` for `t ≥ −1` and `0` for `t ≤ −2`, is defined and
entire in `α`; it equals `σ^{−α}` by §2.1 and is `1` at `α = 0`, the value for `δ₀`, and the Laplace
transform is injective on distributions supported in `J^+(0)`. The supports follow from the zeros of
`C(α, n)` and the recursion. For odd `n ≥ 3` this recovers the flat Huygens principle of
RelativisticQuantumFieldTheory §1.8, which §2.3 compares with.

*Needs:* §2.1; Mathlib `Distribution`, `TestFunction`, `Laplacian`, the identity theorem for
holomorphic functions.

**Checks.**

- `C(0, n) = 0` and `C(n − 1, n) = 0` because `1/Γ(0) = 0`, consistent with
  `C(α, n) = α(α − n + 1)C(α + 2, n)` at `α = 0` and `α = n − 1`.
- `n = 3`: `R_+(2)[φ] = (4π)^{−1}∫_{ℝ³}φ(|y|, y)|y|^{−1}dy`, supported on `C^+(0)`; `n = 2`:
  `R_+(2)` is a function supported in all of `J^+(0)`.
- `n = 1`: `□(½1_{t>|x|}) = δ₀`, the value at zero after one step of the recursion.

### 2.3 Fundamental solutions and representation formulas

Prove (Bär, Ginoux and Pfäffle, Chapter 1; Friedlander):

- **The wave operator** (`exists_entire_rieszPairing_dAlembertian`). `R_±(2)` are fundamental
  solutions of `□`, `□R_±(2) = δ₀`, and the only ones with support in `J^±(0)`. For `n ≤ 2`,
  `R_+(2)` is a locally integrable function and `∫R_+(2)□φ = φ(0)`
  (`integral_rieszFunction_two_mul_dAlembertian`).
- **Representation formulas.** `R_+(2) = C(n + 1, n)□^{(n−1)/2}1_{J^+(0)}` for odd `n` and
  `R_+(2) = C(n, n)□^{(n−2)/2}(γ^{−1/2}1_{J^+(0)})` for even `n`, with
  `C(n, n) = 2^{1−n}π^{−n/2}/Γ(n/2)`. For `F ∈ C^∞_pc(ℝ^{1,n})`, `w = R_+(2) * F` is the only
  solution of `□w = F` with past compact support; for odd `n` it is the distributional form of
  Kirchhoff's formula and for even `n` of the formula obtained by descent. For `n = 3`,
  `w(t, x) = (4π)^{−1}∫_{|y|<t}F(t − |y|, x − y)|y|^{−1}dy` when `F` vanishes for `t ≤ 0`, with no
  condition near the cone.
- **The Cauchy problem.** For `t > 0` let `R_+(2)(t)` be the restriction of `R_+(2)` to time `t`, a
  distribution in `x` with compact support. The solution of `□u = 0` with `u(0) = 0`, `∂ₜu(0) = g`
  is `u(t) = R_+(2)(t) * g`; for `n ≤ 2` and Schwartz `g`, this is Tau Ceti's
  `TauCeti.waveSolution 0 g t` (`waveSolution_zero_eq_integral_rieszFunction`).
- **Klein–Gordon** (`kleinGordonRiesz`). For `m ≥ 0` the series `R^m_± = Σ_k (−m²)^kR_±(2 + 2k)`
  converges in distributions, and for `k > (n − 1)/2` its terms are continuous functions whose
  series converges locally uniformly. `R^m_±` is the only fundamental solution of `□ + m²` with
  support in `J^±(0)`; for `n ≤ 2` it is a locally integrable function with
  `∫R^m_+(□φ + m²φ) = φ(0)` (`integral_kleinGordonRiesz_mul`).
- **Comparisons.** `R_+(2)` is RelativisticQuantumFieldTheory §1.8's retarded massless solution in
  spacetime dimension `d = n + 1`; inside the cone it is `κ_n(t² − |x|²)^{−(n−1)/2}` with
  SemilinearWaveEquations §10.1's `κ_d = C(2, n)` for `d = n`, and for `n = 3` the formula above is
  SemilinearWaveEquations §2.4's Kirchhoff formula. For `n = 3`, `R^m_+` is the kernel of
  RelativisticQuantumFieldTheory §1.1's `E_R` for `m`.

Route: uniqueness: distributions supported in `J^+(0)` form a convolution algebra, so a fundamental
solution `E` supported in `J^+(0)` satisfies `E = R_+(2) * □E = R_+(2)`. The representation formulas
are the recursion `R(2) = □^kR(2 + 2k)` with `2 + 2k = n + 1` or `n`. For the Cauchy problem, both
sides solve the problem with the same data, and §2.1's local integrability and
`TauCeti.waveSolution`'s uniqueness give the identity. For Klein–Gordon, `|C(2 + 2k, n)|` decays
faster than any geometric sequence, and `(□ + m²)Σ_k(−m²)^kR(2 + 2k) = R(0)` by the recursion.

*Needs:* §§2.1–2.2; SemilinearWaveEquations §§2.4, 10.1; RelativisticQuantumFieldTheory §§1.1, 1.8;
Tau Ceti `TauCeti.waveSolution`, `TauCeti.waveSolution_time_zero`,
`TauCeti.deriv_waveSolution_time_zero`, `TauCeti.deriv_deriv_waveSolution`.

**Checks.**

- `n = 1`: `u(t, x) = ½∫_{x−t}^{x+t}g`, d'Alembert's formula, from `R_+(2)(t) = ½1_{[−t, t]}`.
- `n = 2`: `∫_{|y|<t}(2π)^{−1}(t² − |y|²)^{−1/2}dy = t`, so constant `g = 1` gives `u = t`.
- `n = 3`: `R_+(2) = θ(t)δ(t² − |x|²)/(2π) = δ(t − |x|)/(4π|x|)`, RelativisticQuantumFieldTheory
  §1.8's `θ(x⁰)δ(η(x, x))/(2π)` in `d = 4`.
- `n = 1`, Klein–Gordon: `C(2 + 2k, 1) = 2^{−1−2k}/(k!)²` and `R(2 + 2k) = ½(γ/4)^k/(k!)²` inside
  the cone, so `R^m_+ = ½J₀(m√γ)1_{t>|x|}`.

### Examples

`n = 1, 2, 3` for the wave operator; the one-dimensional Klein–Gordon operator; Laplace transforms
at future timelike covectors.

### Dependencies

LorentzianGeometry §1.2; SemilinearWaveEquations §§2.4, 10.1; RelativisticQuantumFieldTheory §§1.1,
1.8; Tau Ceti's Minkowski form and classical wave solutions; Mathlib's Gamma function, distributions
and test functions.

## Layer 3: Riesz distributions on convex domains and Hadamard coefficients

Throughout this layer `(M, g)` is a time-oriented Lorentzian manifold and `N = n + 1`.

### 3.1 Convex domains and Riesz distributions

An open set `Ω ⊆ M` is *convex* if it is a convex normal neighbourhood in the sense of
SemiRiemannianFoundations §3.4: a normal neighbourhood of each of its points, so that any two points
are joined by exactly one geodesic in `Ω`, depending smoothly on them. For `p, x ∈ Ω` put
`Γ(p, x) = −g_p(exp_p^{−1}x, exp_p^{−1}x)` and `Γ_p = Γ(p, ·)`, and let `μ_p` be the smooth
positive function with `dV_g = μ_p · (exp_p)_*(dV_{g_p})` on `Ω`, `μ_p(p) = 1`. `J^±_Ω(p)` and
`C^±_Ω(p) = ∂J^±_Ω(p)` are the causal future and past of `p` in `Ω` and their boundaries.

For `Re α > n − 1` let `R^Ω_±(α, p)` be the function `C(α, n)Γ_p^{(α−n−1)/2}` on the interior of
`J^±_Ω(p)` and `0` elsewhere; for every `α`, `R^Ω_±(α, p)[φ] = R_±(α)[(μ_pφ) ∘ exp_p]`, with
`R_±(α)` of §2.2 on `T_pM ≅ ℝ^{1,n}` through a future-oriented orthonormal basis. Prove (Bär, Ginoux
and Pfäffle, Lemma 1.3.19, Proposition 1.4.2; Friedlander):

- **The function Γ.** `Γ` is smooth and symmetric; `Γ_p > 0` on the interiors of `J^±_Ω(p)`,
  `Γ_p = 0` on `C^±_Ω(p)`; `grad Γ_p = −2P_p`, with `P_p` the position vector field of
  SemiRiemannianFoundations §3.4, so `g(grad Γ_p, grad Γ_p) = −4Γ_p`; and
  `□Γ_p = 2N + 2P_p(log μ_p)`.
- **Riesz distributions.** The definitions agree for `Re α > n − 1`, and `α ↦ R^Ω_±(α, p)` is an
  entire family of distributions with `supp R^Ω_±(α, p) ⊆ J^±_Ω(p)` and the support statements of
  §2.2 with `C^±_Ω(p)` and `{p}`.
- **Identities.** For every `α`: `Γ_pR^Ω_±(α, p) = α(α − n + 1)R^Ω_±(α + 2, p)`;
  `(grad Γ_p)R^Ω_±(α, p) = 2α grad R^Ω_±(α + 2, p)`; for `α ≠ 0`,
  `□R^Ω_±(α + 2, p) = ((□Γ_p − 2N)/(2α) + 1)R^Ω_±(α, p)`; and `R^Ω_±(0, p) = δ_p`.
- **Dependence on p.** For each test function `φ` on `Ω`, `p ↦ R^Ω_±(α, p)[φ]` is smooth.

Route: `J^±_Ω(p)` is the image under `exp_p` of the closed future or past cone by LorentzianGeometry
§5.1. The Gauss lemma `dq = 2g(P, ·)` for `q = −Γ_p` gives `grad Γ_p`. In normal coordinates
`div P_p = N + P_p(log μ_p)`, so `□Γ_p = −div grad Γ_p = 2 div P_p`. For `a = (α − n + 1)/2`,
`□Γ_p^a = aΓ_p^{a−1}(□Γ_p − 2N + 2α)`, and the identities follow from those of §2.2 for
`Re α` large and by holomorphy for all `α`.

*Needs:* Layer 2; SemiRiemannianFoundations §3.4; LorentzianGeometry §5.1; ComplexKahlerGeometry
§§5.1, 5.11; LocalVariationalFieldTheory §6.3 (`dV_g`, divergence).

**Checks.**

- Minkowski space with `Ω = M`: `exp_0 = id`, `μ_0 = 1`, `Γ_0 = t² − |x|²`, `□Γ_0 = 2N`, and
  `R^Ω_±(α, 0) = R_±(α)`.
- `grad Γ_0 = (g^{tt}2t, −2x) = (−2t, −2x) = −2P_0` on Minkowski space, and
  `g(grad Γ_0, grad Γ_0) = −4t² + 4|x|² = −4Γ_0`.

### 3.2 Hadamard coefficients

Let `P` be normally hyperbolic on `E` with Weitzenböck connection `∇` (§1.2), and `Ω` convex. The
*Hadamard coefficients* are the sections `V^k_p(x) ∈ Hom(E_p, E_x)`, `p, x ∈ Ω`, `k ∈ ℕ`, solving
the transport equations, with `P` acting in `x`:

- `∇_{grad Γ_p}V⁰_p − ½(□Γ_p − 2N)V⁰_p = 0` with `V⁰_p(p) = id`;
- `∇_{grad Γ_p}V^k_p − (½(□Γ_p − 2N) + 2k)V^k_p = 2kPV^{k−1}_p` for `k ≥ 1`.

Prove (Bär, Ginoux and Pfäffle, Definition 2.2.1, Lemma 2.2.2, Proposition 2.3.1; Friedlander;
Günther): the transport equations have exactly one smooth solution, `V^k` is smooth on `Ω × Ω`,
`V⁰_p = μ_p^{−1/2}Π_p`, with `Π_p(x)` the parallel transport of `∇` along the geodesic from `p` to
`x`, and for `k ≥ 1`
`V^k_p(x) = −kμ_p(x)^{−1/2}∫₀¹s^{k−1}μ_p(x_s)^{1/2}Π_{x_s→x}(PV^{k−1}_p)(x_s) ds`, where
`x_s = exp_p(s exp_p^{−1}x)` and `Π_{x_s→x}` is parallel transport along the geodesic.

Route: along `s ↦ exp_p(sz)`, `grad Γ_p = −2s∂_s` and `½(□Γ_p − 2N) = s∂_s log μ_p`. Writing
`V^k_p = μ_p^{−1/2}Π_pW^k` turns the equations into `∂_sW⁰ = 0` and
`s∂_sW^k + kW^k = −kμ_p^{1/2}Π_p^{−1}PV^{k−1}_p`, which has a regular singular point at `s = 0` and
exactly one solution smooth there, `s^{−k}` times the integral of the source against `r^{k−1}`.
Smoothness in `(p, x)` follows from smooth dependence of `exp` on `(p, z)`.

*Needs:* §§1.2, 3.1; SemiRiemannianFoundations §§3.3–3.4; SmoothBundlesConnections B3.3, B5.0
(parallel transport).

**Checks.**

- `□` on Minkowski space: `V⁰ = 1`, `V^k = 0` for `k ≥ 1`. `□ + m²`: `V^k_p = (−m²)^k`, since
  `PV^{k−1} = m²V^{k−1}` and `−k∫₀¹s^{k−1}m²ds = −m²`.
- `P = ∂ₜ² − ∂ₓ² + a∂ₜ` on `ℝ^{1,1}` (§1.2's Check): `V⁰_p(x) = e^{−a(t(x)−t(p))/2}`,
  `PV⁰_p = BV⁰_p = −(a²/4)V⁰_p`, and `V^k_p = (a²/4)^kV⁰_p`.

### 3.3 The formal fundamental solution

Prove (Bär, Ginoux and Pfäffle, Lemmas 1.5.5–1.5.6): for every `K ∈ ℕ`, in distributions on `Ω`,
`P(Σ_{k=0}^K V^k_pR^Ω_±(2 + 2k, p)) = δ_p + (PV^K_p)R^Ω_±(2K + 2, p)`. The formal series
`R̃_±(p) = Σ_k V^k_pR^Ω_±(2 + 2k, p)` is the *formal fundamental solution*; when it converges in
distributions with its image under `P`, it is a fundamental solution supported in `J^±_Ω(p)`.

Route: `∇*∇(Vu) = (∇*∇V)u − 2∇_{grad u}V + V□u` for a section `V` and a function `u`. With §3.1's
identities, `P(V^kR(α + 2)) = (PV^k)R(α + 2) − α^{−1}A_kR(α) + V^kR(α)` for `α ≠ 0`, with the
bracket `A_k = ∇_{grad Γ_p}V^k − ½(□Γ_p − 2N)V^k`. At `α = 2k`, `k ≥ 1`, the transport equations
cancel the coefficients of `R(2k)` in the sum; for `k = 0` the bracket vanishes identically, and
letting `α → 0` leaves `V⁰_p(p)δ_p = δ_p`.

*Needs:* §§3.1–3.2; ComplexKahlerGeometry §§5.1, 5.11.

**Checks.**

- `□ + m²` on Minkowski space: the series is `R^m_±` of §2.3, which converges.
- `K = 0` for `□` on Minkowski space: `□R(2) = δ₀ + 0`.

### Examples

Minkowski space; `ℝ^{1,1}` with a first-order term; normal neighbourhoods of a point.

### Dependencies

Layers 1 and 2; SemiRiemannianFoundations §§3.3–3.4; LorentzianGeometry §5.1;
LocalVariationalFieldTheory §6.3; SmoothBundlesConnections B3.3, B5.0; ComplexKahlerGeometry §§5.1,
5.11.

## Layer 4: local fundamental solutions and the tail

Throughout this layer `P` is normally hyperbolic on `E`, `Ω` is a convex open set of a time-oriented
Lorentzian manifold, and `P^t` is the transpose of `P` on `E*` for `dV_g`. A *fundamental solution
of `P` at `x` on an open set `U`* is a continuous linear map `F : C^∞_c(U, E*) → E_x*` with
`F[P^tφ] = φ(x)` for every `φ`, that is, `PF = δ_x` with values in `E_x*`.

### 4.1 Local fundamental solutions

Prove (Bär, Ginoux and Pfäffle, Propositions 2.4.6, 2.4.11, 2.5.1, Theorem 3.1.1, Corollary 3.1.2;
Friedlander): every point of `Ω` has a neighbourhood basis of open sets `Ω′` with compact closure in
`Ω`, `J^±_{Ω′}(x) = J^±_Ω(x) ∩ Ω′` for `x ∈ Ω′`, and `J^+_{Ω′}(x) ∩ J^−_{Ω′}(y)` compact for
`x, y ∈ Ω′`, such that:

- **Existence.** For every `x ∈ Ω′` there are fundamental solutions `F_±(x)` of `P` at `x` on `Ω′`
  with `supp F_±(x) ⊆ J^±_{Ω′}(x)`, and `x ↦ F_±(x)[φ]` is smooth for each `φ`.
- **Uniqueness.** They are the only fundamental solutions at `x` on `Ω′` with support in
  `J^±_{Ω′}(x)`.
- **Expansion.** For every `j ∈ ℕ` there is `K` such that `F_±(x) − Σ_{k<K}V^k_xR^Ω_±(2 + 2k, x)` is
  a `C^j` section on `Ω′`, jointly `C^j` in `(x, y) ∈ Ω′ × Ω′`.

Route: with a cutoff `σ` equal to `1` near `0` and `ε_k → 0` fast enough,
`R̃_±(x) = Σ_kσ(Γ_x/ε_k)V^k_xR^Ω_±(2 + 2k, x)` converges, and by §3.3
`PR̃_±(x) = δ_x + K_±(x, ·)` with `K_±` a `C^j` kernel supported in `{(x, y) : y ∈ J^±_Ω(x)}`. On
`Ω′` small, the Volterra operator with kernel `K_±` has norm less than `1` on continuous kernels,
because `J^+_Ω(x) ∩ J^−_Ω(y)` is small; its Neumann series corrects `R̃_±(x)` to a fundamental
solution. Uniqueness: the difference of two fundamental solutions at `x` with support in
`J^+_{Ω′}(x)` is annihilated by `P` and paired to `0` with every test section through the
fundamental solutions of `P^t` supported in the past, since `J^+_{Ω′}(x) ∩ J^−_{Ω′}(y)` is compact.

*Needs:* Layer 3; §1.3; LorentzianGeometry §§5.1, 7.2; ComplexKahlerGeometry §§5.1, 5.11.

**Checks.**

- `□ + m²` on `Ω = ℝ^{1,n}`: `F_±(x) = R^m_±` translated to `x` (§2.3), and the expansion is the
  partial sum of the Riesz series.
- `n = 1`: `F_+(x)` is `½J₀(m√Γ_x)` on `J^+(x)`, a continuous function on the closed cone.

### 4.2 The Hadamard form, the tail and Huygens' principle

Let `Ω′` be as in §4.1. Prove (Günther; Friedlander):

- **Even spacetime dimension.** If `N = n + 1` is even, there are sections `V_±(x, y)` such that
  `F_±(x) = Σ_{k=0}^{N/2−2}V^k_xR^Ω_±(2 + 2k, x) + V_±(x, ·)1_{J^±_{Ω′}(x)}`, where `V_±` is the
  restriction to `{(x, y) : y ∈ J^±_{Ω′}(x)}` of a smooth section of `E ⊠ E*` (the sum is empty for
  `N = 2`). The section `V_±(x, ·)1_{J^±_{Ω′}(x)}` is the *tail*. On the light cone,
  `V_±(x, y) = C(N, n)V^{N/2−1}_x(y)` for `y ∈ C^±_{Ω′}(x)`, with
  `C(N, n) = 2^{−n}π^{(1−n)/2}/Γ((n + 1)/2)`.
- **Odd spacetime dimension.** If `N` is odd, then after shrinking `Ω′`, `supp F_±(x) = J^±_{Ω′}(x)`
  for every `x ∈ Ω′`.
- **Huygens' principle.** `P` satisfies *Huygens' principle* on `Ω′` if `supp F_±(x) ⊆ C^±_{Ω′}(x)`
  for every `x ∈ Ω′`. This holds if and only if `N ≥ 4` is even and the tail vanishes for every `x`.

Route: for `N` even and `k ≤ N/2 − 2` the distributions `R(2 + 2k)` are supported on the cone
(§3.1), and for `k ≥ N/2 − 1` the terms of `R̃_±` are `C(2 + 2k, n)V^kΓ_x^{k+1−N/2}1_J`, smooth
functions times `1_J`; the correction of §4.1 is supported in `J^±`, and its regularity follows from
the expansion. On the cone only the term `k = N/2 − 1` survives, and `R(N) = C(N, n)1_J`. For `N`
odd, the leading term is `C(2, n)V⁰_xΓ_x^{(1−n)/2}` with `C(2, n) ≠ 0` and `V⁰_x(x) = id`; on
`J^±(x)` the other terms are smaller by a factor `O(Γ_x) = O(diam(Ω′)²)`, so for small `Ω′` `F_±(x)`
vanishes nowhere in the interior of `J^±_{Ω′}(x)`; the same holds for `N = 2`, where
`F_±(x) = ½V⁰_x` on the cone near `x`. The bound is uniform as `Ω′` shrinks: by the uniqueness of
§4.1, `F_±(x)` on a smaller `Ω″ ⊆ Ω′` of §4.1 is the restriction of `F_±(x)` on `Ω′`.

*Needs:* §4.1; Layer 3.

**Checks.**

- `□` on Minkowski space, `N ≥ 4` even: `V^k = 0` for `k ≥ 1`, the tail vanishes, and Huygens'
  principle holds, as in RelativisticQuantumFieldTheory §1.8.
- `□ + m²`, `m > 0`, `N = 4`: the tail on the cone is `C(4, 3)V¹ = −m²/(8π)`, which agrees with the
  limit on the cone of `−(m/4π)J₁(m√Γ)/√Γ`, using `J₁(z)/z → ½`.
- `□` on Minkowski space, `N = 3`: `F_+(0) = (2π)^{−1}(t² − |x|²)^{−1/2}` inside the cone.

### 4.3 Local Green operators

Let `Ω′` be as in §4.1, and let `F^t_∓(x)` be the fundamental solutions of `P^t` at `x`. For
`f ∈ C^∞_c(Ω′, E)` define `(G^{Ω′}_±f)(x) = F^t_∓(x)[f] ∈ E_x`. Prove (Bär, Ginoux and Pfäffle,
Theorem 2.6.4):

- `G^{Ω′}_±f ∈ C^∞(Ω′, E)`, `PG^{Ω′}_±f = f`, `G^{Ω′}_±Pf = f` and
  `supp G^{Ω′}_±f ⊆ J^±_{Ω′}(supp f)`;
- duality: `∫(φ, G^{Ω′}_±f) dV_g = ∫(G^{Ω′,t}_∓φ, f) dV_g` for `φ ∈ C^∞_c(Ω′, E*)`, where
  `G^{Ω′,t}_∓` are the operators of `P^t`, defined in the same way from the fundamental solutions of
  `P`.

Route: smooth dependence of `F^t_∓(x)` on `x` (§4.1) gives smoothness; `(G_+f)(x) ≠ 0` needs
`supp f ∩ J^−(x) ≠ ∅`, which gives the support. `PG_±f = f` follows from the symmetry
`F_±(x)[φ] = (G^{Ω′,t}_∓φ)(x)`, proved by uniqueness in §4.1, and `G_±Pf = f` from the defining
identity of `F^t_∓(x)`.

*Needs:* §4.1; ComplexKahlerGeometry §§5.1, 5.11.

**Checks.**

- `□` on Minkowski space: `G_+f = R_+(2) * f`, the retarded potential.

### Examples

Minkowski space with `□` and `□ + m²` in dimensions `N = 2, 3, 4`.

### Dependencies

Layers 1 and 3; LorentzianGeometry §§5.1, 7.2; ComplexKahlerGeometry §§5.1, 5.11.

## Layer 5: energy–momentum tensors and divergence identities

Throughout this layer `(M, g)` is a spacetime, `E` carries a positive definite fibre metric `⟨ , ⟩`
(Euclidean or Hermitian) and a compatible connection `∇`, `|·|` is the fibre norm, and `m ≥ 0`.

### 5.1 The energy–momentum tensor and the dominant energy condition

For `u ∈ C¹(M, E)` define `T_m[u](X, Y) = Re⟨∇_Xu, ∇_Yu⟩ − ½g(X, Y)(g^{μν}Re⟨∇_μu, ∇_νu⟩ + m²|u|²)`,
a symmetric `2`-tensor; for real `u` its value at a point is `stressForm` with `w = grad u` and
`s = mu`. Prove (Hawking and Ellis, Chapter 4; Christodoulou 2000; Alinhac):

- **Dominant energy** (`stressForm_nonneg`). `T_m[u](X, Y) ≥ 0` for future causal `X, Y` at the same
  point.
- **Timelike directions** (`stressForm_self_of_eq_neg_one`, `stressForm_self_eq_zero_iff`). For `X`
  future timelike with `g(X, X) = −1`, `T_m[u](X, X) = ½(|∇u|²_{h_X} + m²|u|²)`, where
  `h_X = g + 2X^♭ ⊗ X^♭` is a Riemannian metric and `|∇u|²_{h_X}` is computed with `h_X`. In
  particular `T_m[u](X, X) = 0` only if `∇u = 0` and `mu = 0` at that point.
- **Comparison.** For `m ≥ 0`, `E = M × ℝ` with `∇ = d`, `T_m[u]` is LocalVariationalFieldTheory
  §6.1's Hilbert stress-energy of the Klein–Gordon field, and `T_m[u](∂ₜ, ∂ₜ)` on Minkowski space is
  RelativisticQuantumFieldTheory §1.2's energy density `e`.

Route: in a real orthonormal frame `(e_a)` of `E`, `Re⟨∇_Xu, ∇_Yu⟩ = Σ_a w_a(X)w_a(Y)` with
`w_a = Re⟨e_a, ∇u⟩`, so `T_m[u]` is a sum of tensors `w(X)w(Y) − ½g(X, Y)g⁻¹(w, w)` and the term
`−½m²|u|²g(X, Y)`, which is `≥ 0` because `g(X, Y) ≤ 0`. For the first kind, decompose `w^♯` along
`X` and its orthogonal complement (LorentzianGeometry §1.2).

*Needs:* LorentzianGeometry §§1.1–1.2; SmoothBundlesConnections B2.2, B3.1;
LocalVariationalFieldTheory §6.1; RelativisticQuantumFieldTheory §1.2; Tau Ceti
`LinearMap.BilinForm.IsLorentzian`, `LinearMap.BilinForm.IsTimelike`,
`LinearMap.BilinForm.IsCausal`.

**Checks.**

- Scalar field on Minkowski space with `∂ₜu = 2`, `|∇ₓu| = 3`, `m = 1`, `u = 4`:
  `T_1[u](∂ₜ, ∂ₜ) = (4 + 9 + 16)/2 = 29/2`, LocalVariationalFieldTheory §6.1's value.
- Negative control: `X = (1, 1)` future null and `Y = −X` past null on `ℝ^{1,1}`, `u = x`:
  `T_0[u](X, Y) = −(∂_Xu)² = −1 < 0`; the condition needs both vectors future causal.

### 5.2 Divergence identities, deformation tensors and commutators

For a vector field `Y` let `J^Y[u]` be the vector field with `g(J^Y[u], Z) = T_m[u](Z, Y)`, and
`π^Y = L_Yg` its deformation tensor. Prove (Christodoulou 2000; Alinhac):

- **Divergence identity.**
  `div J^Y[u] = −Re⟨∇*∇u + m²u, ∇_Yu⟩ + g^{μν}Re⟨∇_μu, R^∇(∂_ν, Y)u⟩ + ½T_m[u]^{μν}π^Y_{μν}`. If
  `P = ∇*∇ + B` is normally hyperbolic with Weitzenböck connection `∇`, then `∇*∇u = Pu − Bu`. If
  `Y` is Killing and `∇` is flat, `div J^Y[u] = −Re⟨∇*∇u + m²u, ∇_Yu⟩`.
- **Commutators.** For functions and a vector field `X` with `π = π^X`,
  `[□_g, X]u = −π^{μν}∇_μ∇_νu − (∇^μπ_{μν} − ½∇_ν tr_gπ)∇^νu`. If `π = λg` (`X` conformal Killing),
  `[□_g, X]u = λ□_gu + ((N − 2)/2)g(grad λ, grad u)`.

Route: `∇^μ(Re⟨∇_μu, ∇_Yu⟩)` is the sum of `Re⟨tr_g∇²u, ∇_Yu⟩`, `½Y(g^{μν}Re⟨∇_μu, ∇_νu⟩)`,
`g^{μν}Re⟨∇_μu, R^∇(∂_ν, Y)u⟩` and `(∇^μY^ν)Re⟨∇_μu, ∇_νu⟩` by the Ricci identity
`∇²_{X,Y} − ∇²_{Y,X} = R^∇(X, Y)` and compatibility, and the divergence of the second term of `T_m`
cancels the derivative of `g^{μν}Re⟨∇_μu, ∇_νu⟩`. The commutator is the same computation with
`∇_μ∇_νX^ρ = R^ρ{}_{νσμ}X^σ` replaced by derivatives of `π`.

*Needs:* §5.1; SemiRiemannianFoundations §§2.4–2.5; LocalVariationalFieldTheory §6.3 (divergence);
SmoothBundlesConnections B4.1 (curvature).

**Checks.**

- Minkowski space, scalar `u`, `Y = ∂ₜ`, `m = 0`: `div J^Y[u] = −(□u)∂ₜu`, the local energy identity
  of RelativisticQuantumFieldTheory §1.2 with `□u = 0`.
- The scaling field `S = t∂ₜ + x · ∇ₓ` on Minkowski space: `π^S = 2g`, and `[□, S] = 2□`.

### 5.3 Energy flux and the divergence theorem with corners

For a vector field `Z` and an oriented hypersurface `S`, the *flux* of `Z` through `S` is
`∫_S ι_ZdV_g`. Let `Y` be future causal. Prove (Hawking and Ellis, Chapter 4; Alinhac):

- **Spacelike hypersurfaces.** If `S` is spacelike with future unit normal `ν` and induced measure
  `dA`, then, oriented so that `ν` is positive, `ι_ZdV_g = −g(Z, ν)dA` on `S`, and the energy
  `E^Y_S[u] = ∫_S T_m[u](ν, Y) dA` is `≥ 0`.
- **Null hypersurfaces.** If `S` is null with future null normal `L` (LorentzianGeometry §4.2), then
  `ι_ZdV_g = −g(Z, L)μ_L` on `S`, where `μ_L = ι_VdV_g` restricted to `S` for any `V` with
  `g(L, V) = −1`, oriented so that `V` is positive; `μ_L` is positive, independent of `V`, and
  `E^Y_S[u] = ∫_S T_m[u](L, Y)μ_L ≥ 0`.
- **Divergence theorem.** Let `D ⊆ M` be compact with a smooth face structure (DifferentialGeometry
  Layer 5, item 5.5b) whose faces are spacelike or null hypersurfaces, each lying either to the
  future of `D` (a future face) or to its past. For a `C¹` vector field `Z`,
  `∫_D div Z dV_g = −Σ_{future faces}∫ g(Z, e_F)dμ_F + Σ_{past faces}∫ g(Z, e_F)dμ_F`, with
  `(e_F, dμ_F)` equal to `(ν, dA)` on spacelike faces and `(L, μ_L)` on null faces. With
  `Z = J^Y[u]`: the sum of the energies through the future faces equals the sum through the past
  faces minus `∫_D div J^Y[u] dV_g`.

Route: `d(ι_ZdV_g) = div Z dV_g` (LocalVariationalFieldTheory §6.3) and the corner Stokes theorem of
DifferentialGeometry Layer 5 (item 5.5b). On a face, `ι_ZdV_g` depends only on the component of `Z`
transverse to the face: `Z = αV + (tangent)` with `α = −g(Z, L)` on a null face, since `L` is
orthogonal to the face.

*Needs:* §§5.1–5.2; LorentzianGeometry §§4.1–4.2; DifferentialGeometry Layer 5;
LocalVariationalFieldTheory §6.3.

**Checks.**

- The slab `{0 ≤ t ≤ 1}` in Minkowski space with `u` compactly supported in `x`, `Y = ∂ₜ`, `□u = 0`:
  `E^Y_{t=1}[u] = E^Y_{t=0}[u]`.
- The truncated cone `D = {0 ≤ t ≤ T, |x| ≤ R − t}`, `T < R`, with `□u = 0`: its lateral face is
  null with `L = ∂ₜ − x̂ · ∇ₓ` and is a future face, so `E^{∂ₜ}_{t=T}` on the ball of radius `R − T`
  is at most `E^{∂ₜ}_{t=0}` on the ball of radius `R`.

### Examples

The Klein–Gordon field on Minkowski space; the slab and the truncated cone; the scaling field.

### Dependencies

LorentzianGeometry §§1.1–1.2, 4.1–4.2; SemiRiemannianFoundations §§2.4–2.5; SmoothBundlesConnections
B2.2, B3.1, B4.1; LocalVariationalFieldTheory §§6.1, 6.3; RelativisticQuantumFieldTheory §1.2;
DifferentialGeometry Layer 5; Tau Ceti's causal characters.

## Layer 6: energy estimates, uniqueness and finite speed

Throughout this layer `P` is normally hyperbolic on `E`, `E` carries a positive definite fibre
metric and a compatible connection `∇`, and `P = ∇*∇ + A(∇·) + B′` with `A` and `B′` of order zero.

### 6.1 Energy estimates on globally hyperbolic spacetimes

Let `M` be globally hyperbolic with a Cauchy temporal function `t` (LorentzianGeometry §7.3),
`Σ_s = t^{−1}(s)`, and `ν` the future unit normal of the slices. Let `h = g + 2ν^♭ ⊗ ν^♭`, and for
`k ∈ ℕ` let `E^k_s[u] = Σ_{j=0}^{k+1}∫_{Σ_s}|∇^ju|²_h dA`, so that `E⁰_s[u]` is comparable to
`E^ν_{Σ_s}[u]` with `m = 1`. Prove (Ringström, Part I; Hawking and Ellis, Chapter 7): for every
compact `K ⊆ M`, every `s₀ < s₁` and every `k` there is `C` such that for every `u ∈ C^∞(M, E)` with
`supp u ⊆ J(K)` and every `s ∈ [s₀, s₁]`,
`E^k_s[u] ≤ C(E^k_{s₀}[u] + ∫_{s₀}^{s}‖Pu‖²_{H^k(Σ_r)}dr)`, where
`‖f‖²_{H^k(Σ_r)} = Σ_{j≤k}∫_{Σ_r}|∇^jf|²_h dA`; and the same with `s₀` and `s₁` exchanged. The same
holds in the norms of the data: with `‖·‖_{Hᵏ_T(Σ_s)}` built in the same way from derivatives along
`Σ_s` only, `D_s[u] ≤ C(D_{s₀}[u] + ∫_{s₀}^s‖Pu‖_{Hᵏ_T(Σ_r)}dr)` for
`D_s[u] = ‖u‖_{H^{k+1}_T(Σ_s)} + ‖∇_νu‖_{Hᵏ_T(Σ_s)}` (the *tangential estimate*).

Route: `J(K) ∩ t^{−1}([s₀, s₁])` is compact by global hyperbolicity. §5.3 on the slab between
`Σ_{s₀}` and `Σ_s`, whose only faces are the two slices, gives
`E^ν_{Σ_s} = E^ν_{Σ_{s₀}} − ∫div J^ν[u]`, and §5.2 bounds the divergence by the energy density and
`|Pu|²` on the compact set; the coarea formula along `t` and Grönwall's inequality close the
estimate. For `k ≥ 1`, `∇^ju` solves `∇*∇(∇^ju) = ∇^j(Pu) + (terms of order ≤ j + 1 in u)`, and
induction on `k` applies the case `k = 0`. For the tangential estimate, commute instead with vector
fields tangent to the slices (§5.2), and replace `∇_ν²u` in the commutators by tangential
derivatives and `Pu` through the equation.

*Needs:* Layer 5; LorentzianGeometry §§4.1, 6.3, 7.3; Mathlib
`norm_le_gronwallBound_of_norm_deriv_right_le`.

**Checks.**

- Minkowski space, `t` the time coordinate, `P = □`: `E⁰_s` is conserved up to the `|u|²` term, and
  `C = e^{|s−s₀|}` suffices for `k = 0` and `Pu = 0`, from `d/ds ∫|u|² ≤ ∫|u|² + ∫|∂ₜu|²`.

### 6.2 Domains of dependence

Let `U ⊆ M` be open, `S ⊆ U` a smooth spacelike hypersurface, closed and achronal in `(U, g|U)`, and
`A ⊆ S` closed in `U`. Let `D_U(A) = D^+_U(A) ∪ D^−_U(A)` be LorentzianGeometry §7.6's domain of
dependence in `U`. Prove (Hawking and Ellis, Chapter 7; Ringström, Part I): if `u ∈ C²(U, E)`,
`Pu = 0` on `D_U(A)`, and `u` and `∇_νu` vanish on `A`, then `u = 0` on `D_U(A)`.

Route: by LorentzianGeometry §7.6, `D^+_U(A)` is §7.2's domain of dependence for the spacetime
`(U, g|U)`. Every point `p` of the interior of `D^+_U(A)` lies in a compact lens-shaped region with
corners, bounded by a piece of `S` and a smooth spacelike future face inside `D^+_U(A)`, obtained by
smoothing the boundary of `J^−(p) ∩ J^+(S)` from inside. §5.3 on a one-parameter family of such
regions, the dominant energy condition on the future face and Grönwall's inequality give `u = 0`
there; continuity gives the boundary points of `D^+_U(A)`.

*Needs:* §6.1; Layer 5; LorentzianGeometry §§7.2, 7.6.

**Checks.**

- `U = ℝ^{1,1}`, `S = {t = 0}`, `A = {t = 0, |x| ≤ 1}`: `D^+_U(A) = {0 ≤ t ≤ 1 − |x|}`
  (LorentzianGeometry §7.2), and d'Alembert's formula shows that `u(t, x)` there depends only on the
  data on `A`.
- Negative control: `A = {t = 0, |x| ≤ 1}` in `ℝ^{1,1}` and `p = (3/2, 0) ∉ D^+(A)`: the solution
  with data `u(0) = 0` and `∂ₜu(0)` a nonnegative bump supported in `[1, 2]` and positive on
  `(1, 2)` vanishes on `A` with `∂ₜu`, yet `u(3/2, 0) = ½∫_1^{3/2}∂ₜu(0) > 0`.

### 6.3 Uniqueness and supports

Let `M` be globally hyperbolic and `Σ` a smooth spacelike Cauchy surface with future unit normal
`ν`. Prove (Bär, Ginoux and Pfäffle, Lemma 3.2.2, Theorems 3.2.11–3.2.12; Ringström, Part I):

- **Uniqueness.** If `u ∈ C²(M, E)`, `Pu = 0` and `u = ∇_νu = 0` on `Σ`, then `u = 0`.
- **Supports.** If `Pu = f`, `u|_Σ = u₀` and `∇_νu|_Σ = u₁`, then `u` vanishes outside
  `J^+(K ∩ J^+(Σ)) ∪ J^−(K ∩ J^−(Σ)) ⊆ J(K)`, with `K = supp u₀ ∪ supp u₁ ∪ supp f`. So `u` is
  spacelike compact when `u₀` and `u₁` have compact support and `f` is spacelike compact.
- **Past and future compact supports.** If `Pu = 0` and `supp u` is past compact (or future
  compact), then `u = 0`.

Route: put `K_± = K ∩ J^±(Σ)`. The sets `J^+(K_+)` and `J^−(K_−)` are closed, since
`J^−(C) ∩ J^+(Σ)` and `J^+(C) ∩ J^−(Σ)` are compact for compact `C` (LorentzianGeometry §7.3). Apply
§6.2 in the open set `U = M \ (J^+(K_+) ∪ J^−(K_−))`, on which `f = 0`, with `A = Σ ∩ J^−(p)` for
`p ∈ J^+(Σ) \ J^+(K_+)`. A past inextendible causal curve from `p` cannot enter `J^+(K_+)`, and it
meets `Σ`, at a point of `A`, before it can enter `J^−(K_−) ⊆ J^−(Σ)`, so `p ∈ D^+_U(A)`; `u` has
zero data on `A ⊆ Σ \ K`. The same with the time orientation reversed gives the past. If
`supp f ⊆ J(C)` with `C` compact, then `K_+ ⊆ J^+(C′)` with
`C′ = supp u₀ ∪ supp u₁ ∪ C ∪ (J^−(C) ∩ J^+(Σ))` compact, and the same in the past. For past compact
supports, `supp u ∩ J^−(p)` is compact, so a level set of a Cauchy temporal function below it
carries zero data on `J^−(p)`.

*Needs:* §6.2; LorentzianGeometry §§7.2–7.3, 7.6.

**Checks.**

- Minkowski space, `Σ = {t = 0}`, `ν = ∂ₜ`: `supp u ⊆ {|x| ≤ R + |t|}` when the data are supported
  in `{|x| ≤ R}` and `f = 0`.

### Examples

Minkowski space; slabs of a Cauchy temporal function; domains of dependence of discs.

### Dependencies

Layer 5; LorentzianGeometry §§4.1, 6.3, 7.2–7.3, 7.6; Mathlib's Grönwall inequality.

## Layer 7: existence on globally hyperbolic spacetimes

Throughout this layer `M` is globally hyperbolic, `P` is normally hyperbolic on `E`, `t` is a Cauchy
temporal function with the splitting `M ≅ ℝ × Σ`, `g = −β dt² + h_t` of LorentzianGeometry §7.3,
`Σ_s = t^{−1}(s)`, and `ν` is the future unit normal of the slices.

### 7.1 Local solutions in charts of the splitting

Prove (Ringström, Part I):

- **Reduced form.** In a chart `(t, x)` of the splitting over a chart domain `V ⊆ Σ`, with `E`
  trivialized, `βP = ∂ₜ² − βh^{jk}∂ⱼ∂ₖ + (first order) + (order zero)`. This is
  LinearHyperbolicCauchyProblems Layer 7's operator with `a^{0j} = 0` and `a^{jk} = βh^{jk}`, whose
  characteristic speeds `±(βh^{jk}ξⱼξₖ)^{1/2}/|ξ|` are those of the light cone.
- **Local solutions.** For every compact `K ⊆ M` and `a < b` there is `ε > 0` such that for every
  `s ∈ [a, b]`, all smooth `u₀, u₁` on `Σ_s` and smooth `f` on `M`, supported in `J(K)`, there is a
  smooth `u` on `t^{−1}([s, s + ε])` with `Pu = f`, `u|_{Σ_s} = u₀`, `∇_νu|_{Σ_s} = u₁` and
  `supp u ⊆ J^+(supp u₀ ∪ supp u₁ ∪ (supp f ∩ t^{−1}([s, s + ε])))`; the same holds on
  `t^{−1}([s − ε, s])` with `J^−`.

Route: `g^{tt} = −β^{−1}` and `g^{tj} = 0` give the reduced form. Cover `J(K) ∩ t^{−1}([a, b])`,
which is compact, by finitely many charts of the splitting, take a partition of unity `(χ_i)` and
solve with data `χ_i(u₀, u₁)` and source `χ_if`. In each chart extend the coefficients to `ℝ × ℝⁿ`
by a convex combination with `δ^{jk}` outside a compact set, which keeps `a^{jk}` uniformly
elliptic; LinearHyperbolicCauchyProblems §7.1 gives a solution and §7.3 keeps its support, for times
up to `ε`, inside the set where the coefficients are unchanged. Extended by `0`, these are solutions
on `t^{−1}([s, s + ε])`, and their sum solves the problem. The support follows from §6.3 applied in
the globally hyperbolic slab `t^{−1}((s − 1, s + ε))`.

*Needs:* Layer 6; LinearHyperbolicCauchyProblems §§7.1, 7.3; LorentzianGeometry §7.3.

**Checks.**

- Minkowski space with `t` the time coordinate: `β = 1`, `h = |dx|²`, and the reduced form of `□` is
  `∂ₜ² − Δ` with `a^{jk} = δ^{jk}`.
- de Sitter space `ℝ ×_{cosh} Sⁿ`, `g = −dt² + cosh²t g_{Sⁿ}`: `β = 1`,
  `a^{jk} = cosh^{−2}t g^{jk}_{Sⁿ}`, whose speeds `cosh^{−1}t` tend to `0`.

### 7.2 The Cauchy problem for smooth data

Let `Σ` be a smooth spacelike Cauchy surface with future unit normal `ν`. Prove (Bär, Ginoux and
Pfäffle, Lemma 3.2.2, Theorems 3.2.11–3.2.12; Ringström, Part I): for `u₀, u₁ ∈ C^∞_c(Σ, E)` and
`f ∈ C^∞_c(M, E)` there is exactly one `u ∈ C^∞(M, E)` with `Pu = f`, `u|_Σ = u₀` and
`∇_νu|_Σ = u₁`; it satisfies `supp u ⊆ J(supp u₀ ∪ supp u₁ ∪ supp f)`, and the map `(u₀, u₁, f) ↦ u`
is linear and continuous from `C^∞_c(Σ, E)² × C^∞_c(M, E)` to `C^∞(M, E)`. The same holds for
`f ∈ C^∞_sc(M, E)`, with the support of §6.3, so that `u ∈ C^∞_sc(M, E)`.

Route: `Σ` is a level set of a Cauchy temporal function (LorentzianGeometry §7.3). The set of
`τ ≥ 0` for which a solution exists on `t^{−1}([0, τ])` is an interval; it is open and closed by
§7.1, with a uniform `ε` on the compact set `J(K) ∩ t^{−1}([0, T])`, and the solutions agree on
overlaps by §6.3; the same backwards. Continuity follows from §6.1's estimates and Sobolev embedding
on compact pieces of the slices, or from the closed graph theorem. Bär, Ginoux and Pfäffle construct
the solution instead from Layer 4's local Green operators.

*Needs:* §7.1; Layer 6; LorentzianGeometry §7.3; ComplexKahlerGeometry §5.1 (the topology of
`C^∞_c`).

**Checks.**

- Minkowski space, `Σ = {t = 0}`, `P = □`, `f = 0`: the solution is Tau Ceti's
  `TauCeti.waveSolution u₀ u₁` for Schwartz data (`TauCeti.waveSolution_time_zero`,
  `TauCeti.deriv_waveSolution_time_zero`).
- `ℝ^{1,1}`, `P = □`, `f = 0`: `u(t, x) = ½(u₀(x + t) + u₀(x − t)) + ½∫_{x−t}^{x+t}u₁`, supported in
  `J(supp u₀ ∪ supp u₁)`.

### 7.3 Finite-energy and `Hᵏ` solutions

Fix an auxiliary Riemannian metric on `Σ` and identify the slices with `Σ` along the splitting. For
`k ∈ ℕ`, `Hᵏ_loc(Σ, E)` is the space of `u ∈ L²_loc` whose covariant derivatives `∇^ju`, `j ≤ k`,
taken in distributions (ComplexKahlerGeometry §5.11), lie in `L²_loc`; it does not depend on the
choices, and `Hᵏ_c` is its subspace of compactly supported sections. Prove (Ringström, Part I): for
`u₀ ∈ H^{k+1}_c(Σ_0, E)`, `u₁ ∈ Hᵏ_c(Σ_0, E)` and `f` continuous from `ℝ` into `Hᵏ_loc(Σ, E)` with
spacelike compact support there is exactly one `u` with
`u ∈ C(ℝ, H^{k+1}_loc(Σ, E)) ∩ C¹(ℝ, Hᵏ_loc(Σ, E))`, `Pu = f` in distributions, `u(0) = u₀` and
`∇_νu(0) = u₁`. Its support is that of §6.3, so it is spacelike compact, it satisfies §6.1's
tangential estimate, and for smooth data it is the solution of §7.2. The case `k = 0` is the
finite-energy theory.

Route: approximate the data by smooth ones; §6.1's tangential estimate makes the smooth solutions a
Cauchy sequence on every slab, and their limit solves the problem. Uniqueness by duality: for a test
section `φ`, `∫(u, φ) = ∫(u, P*w)` with `w` the solution of `P*w = φ` vanishing to the future of
`supp φ` (§7.2 for `P*`), and integration by parts on a slab, which the regularity of `u` allows,
gives `0`.

*Needs:* §§7.1–7.2; §§6.1, 6.3; ComplexKahlerGeometry §§5.1, 5.11.

**Checks.**

- Minkowski space, `n = 1`, `k = 0`: d'Alembert's formula with `u₀ ∈ H¹`, `u₁ ∈ L²` gives
  `u ∈ C(ℝ, H¹) ∩ C¹(ℝ, L²)`, as in LinearHyperbolicCauchyProblems §7.2's Check.

### Examples

Minkowski space; de Sitter space; slabs of the splitting.

### Dependencies

Layer 6; LinearHyperbolicCauchyProblems §§7.1, 7.3; LorentzianGeometry §7.3; ComplexKahlerGeometry
§§5.1, 5.11.

## Layer 8: Green operators and Green-hyperbolic operators

Throughout this layer `M` is globally hyperbolic.

### 8.1 Green operators of normally hyperbolic operators

Let `P` be normally hyperbolic on `E`, with formal adjoint `P*` for a fibre pairing `( , )`. Prove
(Bär, Ginoux and Pfäffle, Corollary 3.4.3, Lemma 3.4.4, Theorem 3.4.7):

- **Existence and uniqueness.** There are exactly one pair of linear maps
  `G_± : C^∞_c(M, E) → C^∞(M, E)` with `PG_±f = f`, `G_±Pf = f` and
  `supp G_±f ⊆ J^±(supp f)` for `f ∈ C^∞_c(M, E)`; they are continuous.
- **Duality.** `∫(G*_∓φ, f) dV_g = ∫(φ, G_±f) dV_g` for `φ, f ∈ C^∞_c(M, E)`, where `G*_∓` are the
  Green operators of `P*`.
- **The causal propagator.** `G = G_+ − G_−` satisfies `PGf = GPf = 0` and
  `supp Gf ⊆ J(supp f)`. If `P` is formally self-adjoint, `∫(φ, Gψ) = −∫(Gφ, ψ)`.
- **Comparisons.** For `□` on Minkowski space, `G_±f = R_±(2) * f`; for `□ + m²` on four-dimensional
  Minkowski space, `G_+` is RelativisticQuantumFieldTheory §1.1's `E_R` and `G_−` its `E_A`; on a
  set `Ω′` of §4.1 that is globally hyperbolic, `G^{Ω′}_±` of §4.3 are the Green operators of `P`
  on `Ω′`.

Route: `G_+f` is §7.2's solution with zero data on a level set of a Cauchy temporal function to the
past of `supp f`; it does not depend on the level set, by §6.3, which also gives the support.
`G_+Pf − f` has past compact support and is annihilated by `P`, so it vanishes by §6.3; uniqueness
is the same argument. Duality is Green's formula on a slab containing `supp φ ∪ supp f`, where
`G_+f` and `G*_−φ` vanish on the past and future boundaries respectively.

*Needs:* Layer 7; §§4.3, 5.3, 6.3; RelativisticQuantumFieldTheory §1.1.

**Checks.**

- Minkowski `ℝ^{1,1}`, `P = □`: `G_+f(t, x) = ½∫_{s<t}∫_{|y−x|≤t−s}f(s, y) dy ds`, the formula of
  RelativisticQuantumFieldTheory §1.1's Check, and `G_+f` is not compactly supported in time for
  `f ≥ 0` nonzero.

### 8.2 The exact sequence, Cauchy data and the symplectic form

Prove (Bär, Ginoux and Pfäffle, Lemma 3.2.2, Theorems 3.2.11–3.2.12, Corollary 3.4.3, Lemma 3.4.4,
Theorem 3.4.7; Bär 2015):

- **Exactness.** `0 → C^∞_c(M, E) →^P C^∞_c(M, E) →^G C^∞_sc(M, E) →^P C^∞_sc(M, E) → 0` is exact.
- **Solutions.** `[f] ↦ Gf` is a linear isomorphism from `C^∞_c(M, E)/PC^∞_c(M, E)` onto
  `{u ∈ C^∞_sc(M, E) : Pu = 0}`, and for every smooth spacelike Cauchy surface `Σ`,
  `u ↦ (u|_Σ, ∇_νu|_Σ)` is a linear isomorphism of the latter onto `C^∞_c(Σ, E)²`.
- **Symplectic form.** If `P` is formally self-adjoint for `( , )`, then for `φ, ψ ∈ C^∞_c(M, E)`,
  `u = Gφ`, `v = Gψ`, every smooth spacelike Cauchy surface `Σ` and `∇` the Weitzenböck connection
  of `P`, which preserves `( , )` because `P` is formally self-adjoint,
  `∫_M(φ, Gψ) dV_g = ∫_Σ((∇_νu, v) − (u, ∇_νv)) dA`, which is independent of `Σ`.

Route: `PG = 0` and `GP = 0` on `C^∞_c` by §8.1. If `Gf = 0`, then `G_+f = G_−f` has compact support
and `f = PG_+f`. If `Pu = 0` with `u` spacelike compact, write `u = u_+ + u_−` with a cutoff in
time, `u_± = χ_±u`, `χ_+ = 1` far in the future and `0` far in the past; then `f = Pu_+ = −Pu_−` has
compact support and `u = Gf`. Surjectivity of `P` on `C^∞_sc` follows from §7.2 with spacelike
compact source. The symplectic formula is Green's formula for `w = G_+φ`, which vanishes to the past
of `supp φ` and equals `u` to its future, with the divergence theorem of §5.3 on a slab.

*Needs:* §8.1; §§5.3, 7.2.

**Checks.**

- `ℝ^{1,1}`, `P = □`: `G` is convolution with `½ sgn(t)1_{|x|≤|t|}`, and for `Σ = {t = 0}` the right
  side of the symplectic formula is the Wronskian `∫(∂ₜu v − u ∂ₜv) dx` at `t = 0`, which is
  antisymmetric in `(u, v)`, as `∫(φ, Gψ) = −∫(Gφ, ψ)` requires.
- Negative control: on `E = ℝ^{1,1} × ℂ` with `(u, v) = ūv`, the connection `∇ = d + iθ dt`,
  `θ ≠ 0`, also preserves the pairing, but with it the right side gains `−2iθ∫ū v dx`, which depends
  on `Σ`; the Weitzenböck connection of `□` is `d`.

### 8.3 Green-hyperbolic operators

A linear differential operator `P` on `E` is *Green-hyperbolic* if `P` and its transpose `P^t` on
`E*` have Green operators `G_±` in the sense of §8.1. Prove (Bär 2015, Theorems 3.8, 3.22,
Definitions 3.1–3.2, Corollaries 3.9, 3.12, 3.15, Lemma 3.17):

- **Uniqueness and duality.** The Green operators of a Green-hyperbolic operator are unique, and
  `∫(G^t_∓φ, f) dV_g = ∫(φ, G_±f) dV_g` for the natural pairing of `E*` and `E`.
- **Extension.** `G_+` extends uniquely to a linear bijection `C^∞_pc(M, E) → C^∞_pc(M, E)` inverse
  to `P`, and `G_−` to one of `C^∞_fc(M, E)`; in particular `Pu = 0` with `u` past or future compact
  implies `u = 0`.
- **Exactness.** §8.2's exact sequence and its description of spacelike compact solutions hold for
  every Green-hyperbolic operator.
- **Factorizations.** If `Q` is a linear differential operator such that `PQ` and `QP` are
  Green-hyperbolic, then `P` is Green-hyperbolic with `G^P_± = QG^{PQ}_± = G^{QP}_±Q` on `C^∞_c`.
- **Examples.** Normally hyperbolic operators (§8.1) are Green-hyperbolic, and so are direct sums of
  Green-hyperbolic operators.

Symmetric hyperbolic systems, Dirac-type operators and the Proca operator are shown to be
Green-hyperbolic in §§9.1, 9.2 and 10.3.

Route: the extension uses that for `f` past compact and `p ∈ M`, only `f` on the compact set
`J^+(K) ∩ J^−(p)` matters for `G_+f` near `p`, with duality for well-definedness. Uniqueness and
exactness follow as in §§8.1–8.2. For the factorization, `PQG^{PQ}_+f = f`, and
`w = QG^{PQ}_+Pf − G^{QP}_+QPf` has past compact support and `QPw = 0`, so `w = 0` by the extension
property of `QP`; the transposes `Q^tP^t` and `P^tQ^t` are Green-hyperbolic as well.

*Needs:* §§8.1–8.2.

**Checks.**

- `P = ∂ₜ` on `ℝ × ℝⁿ` with the Minkowski metric is Green-hyperbolic, with
  `G_+f(t, x) = ∫_{−∞}^t f(s, x) ds` and `supp G_+f ⊆ supp f + [0, ∞) × {0} ⊆ J^+(supp f)`.
- Negative control: `P = ∂ₜ − 2∂ₓ` on `ℝ^{1,1}` has `G_+f(t, x) = ∫_{−∞}^t f(s, x + 2(t − s)) ds`,
  supported along lines of speed `2`, outside `J^+(supp f)`, so it is not Green-hyperbolic for the
  Minkowski metric.

### Examples

Minkowski space with `□`, `∂ₜ` and transport operators; the causal propagator of `ℝ^{1,1}`.

### Dependencies

Layers 4–7; RelativisticQuantumFieldTheory §1.1.

## Layer 9: symmetric hyperbolic systems and Dirac-type operators

Throughout this layer `M` is globally hyperbolic and `Σ` is a smooth spacelike Cauchy surface with
future unit normal `ν`.

### 9.1 Symmetric hyperbolic systems on manifolds

A first-order operator `S` on `E` with a positive definite fibre metric `⟨ , ⟩` is *symmetric
hyperbolic* if `σ(S)(ξ)` is symmetric (Hermitian) for `⟨ , ⟩` for every covector `ξ`, and positive
definite for every future-positive `ξ`. The fibre metric is taken positive definite so that the
energies of Layer 6 apply; Dirac-type operators, whose natural pairing is indefinite, are treated in
§9.2 through `D²`. Its current `j[u]` is the vector field with `ξ(j[u]) = ⟨σ(S)(ξ)u, u⟩`. Prove (Bär
2015, Definition 5.1, Theorems 5.3, 5.6, 5.9; Ringström, Part I):

- **Energy identity.** `div j[u] = 2Re⟨Su, u⟩ − ⟨(S + S*)u, u⟩`, with `S + S*` of order zero, and
  the flux of `j[u]` through a spacelike hypersurface is `∫⟨σ(S)(−ν^♭)u, u⟩ dA ≥ 0`.
- **The Cauchy problem.** For `u₀ ∈ C^∞_c(Σ, E)` and `f ∈ C^∞_c(M, E)` there is exactly one
  `u ∈ C^∞(M, E)` with `Su = f` and `u|_Σ = u₀`; `supp u ⊆ J(supp u₀ ∪ supp f)`, and the map
  `(u₀, f) ↦ u` is continuous. For `u₀ ∈ Hᵏ_c` and `f` continuous into `Hᵏ_loc` with spacelike
  compact support, there is exactly one solution in `C(ℝ, Hᵏ_loc)`, as in §7.3, with the energy
  identity commuted with derivatives tangent to the slices in place of §6.1.
- **Green operators.** `S` is Green-hyperbolic.

Route: the identity is the product rule with `σ(S*)(ξ) = −σ(S)(ξ)` and the formal adjoint of the
Conventions; on null faces `σ(S)(−L^♭)` is positive semidefinite by continuity. With §5.3 and the
lens regions of §6.2 it gives uniqueness and domains of dependence. In a chart of the splitting
`σ(S)(dt)` is positive definite, so `σ(S)(dt)^{−1}S` is symmetrizable with symmetrizer `σ(S)(dt)`;
LinearHyperbolicCauchyProblems §§6.4–6.5 give local solutions, which are patched as in §§7.1–7.2.
Green operators follow as in §8.1, for `S` and for `−S^t`, which is symmetric hyperbolic for the
dual fibre metric because `σ(−S^t)(ξ) = σ(S)(ξ)^T`; the Green operators of `S^t` are those of `−S^t`
with the sign changed.

*Needs:* Layers 5–8; LinearHyperbolicCauchyProblems §§6.4–6.5; PseudodifferentialOperators P1.0.

**Checks.**

- `S = ∂ₜ + A¹∂ₓ` on `ℝ^{1,1}` with `A¹` the matrix with rows `(0, −1)` and `(−1, 0)`,
  LinearHyperbolicCauchyProblems §6.4's wave system: `σ(S)(ξ) = ξ_t + ξ_xA¹` has eigenvalues
  `ξ_t ± ξ_x > 0` for future-positive `ξ`, that is `ξ_t > |ξ_x|`.
- Negative control: twice that matrix as `A¹` gives the eigenvalue `ξ_t − 2|ξ_x| < 0` at
  `ξ = (1, 0.9)`, so `S` is not symmetric hyperbolic for the Minkowski metric; it is for
  `−dt² + ¼dx²`.

### 9.2 Dirac-type operators

A first-order operator `D` on `E` is of *Dirac type* if `D²` is normally hyperbolic, that is,
`σ(D)(ξ)σ(D)(η) + σ(D)(η)σ(D)(ξ) = −2g⁻¹(ξ, η) Id`. Prove (Bär 2015, Example 3.16; Dimock 1982):

- **Green operators.** `D` is Green-hyperbolic, with `G^D_± = DG^{D²}_± = G^{D²}_±D` on `C^∞_c`.
- **The Cauchy problem.** For `u₀ ∈ C^∞_c(Σ, E)` and `f ∈ C^∞_c(M, E)` there is exactly one
  `u ∈ C^∞(M, E)` with `Du = f` and `u|_Σ = u₀`, and `supp u ⊆ J(supp u₀ ∪ supp f)`.
- **Massive operators.** For `m ∈ ℝ`, `iD − m` is Green-hyperbolic with
  `G^{iD−m}_± = −(iD + m)G^{D²+m²}_±`.
- **The Dirac operator.** On a spin Lorentzian four-manifold with LocalVariationalFieldTheory §6.1's
  global Dirac bundle `S`, Clifford multiplication and Clifford connection `∇^S`, the operator
  `D = γ^μ∇^S_μ` is of Dirac type: the gamma matrices of RelativisticQuantumFieldTheory §1.3,
  `γ^μγ^ν + γ^νγ^μ = 2η^{μν}` with `η = −g`, satisfy `c(v)c(w) + c(w)c(v) = −2g(v, w)`. Its square
  is `D² = (∇^S)*∇^S + ¼scal_g` (the Schrödinger–Lichnerowicz formula), so the Weitzenböck
  connection of `D²` is `∇^S`. If `Dψ = 0`, the current `J^μ = (ψ, γ^μψ)` for the Dirac pairing is
  divergence-free, and for spacelike compact `ψ` its flux through `Σ` does not depend on `Σ`.

Route: `σ(D²) = σ(D)²`. §8.3's factorization with `Q = D` gives the Green operators. For the Cauchy
problem, let `w` solve `D²w = f` with `w|_Σ = 0` and `∇_νw|_Σ = σ(D)(−ν^♭)u₀`; since `w|_Σ = 0`,
`Dw|_Σ = σ(D)(−ν^♭)∇_νw|_Σ` and `σ(D)(−ν^♭)² = Id`, so `u = Dw` solves the problem. Uniqueness: if
`Du = 0` and `u|_Σ = 0`, then `∇_νu|_Σ = 0` and `D²u = 0`, so `u = 0` by §6.3. For the massive
operators, `(iD − m)(iD + m) = (iD + m)(iD − m) = −(D² + m²)`. The Schrödinger–Lichnerowicz formula
follows from the Clifford relation and the Ricci identity, as in the Riemannian case. The current is
conserved because `γ^μ` is symmetric for the Dirac pairing, so `div J = 2Re(ψ, Dψ)`.

*Needs:* §§6.3, 7.2, 8.1, 8.3; PseudodifferentialOperators P1.0; LocalVariationalFieldTheory §6.1;
RelativisticQuantumFieldTheory §§1.3, 2.14.

**Checks.**

- `ℝ^{1,1}`, `E = ℂ²`, `D = σ_x∂ₜ + iσ_y∂ₓ`: `σ_x² = 1`, `(iσ_y)² = −1` and they anticommute, so
  `D² = ∂ₜ² − ∂ₓ² = □`.
- Four-dimensional Minkowski space: `D = γ^μ∂_μ` has `D² = η^{μν}∂_μ∂_ν = □`, and the massive
  formula gives RelativisticQuantumFieldTheory §1.3's `S_R = −(iγ · ∂ + m)E_R`.

### Examples

Transport and wave systems on `ℝ^{1,1}`; the Dirac operator on Minkowski space in dimensions `2`
and `4`.

### Dependencies

Layers 5–8; LinearHyperbolicCauchyProblems §§6.4–6.5; PseudodifferentialOperators P1.0;
LocalVariationalFieldTheory §6.1; RelativisticQuantumFieldTheory §§1.3, 2.14.

## Layer 10: the Maxwell and Proca equations

Throughout this layer `M` is globally hyperbolic, `Σ` is a smooth spacelike Cauchy surface with
future unit normal `ν` and inclusion `ι`, and `δ` is the codifferential of §1.3, so that
`(δα) = −∇^μα_μ` on `1`-forms and `(δF)_ν = −∇^μF_{μν}` on `2`-forms. `□_H = dδ + δd` is the Hodge
d'Alembertian, normally hyperbolic by §1.3.

### 10.1 Maxwell's equations and the Lorenz gauge

*Maxwell's equations* for a `2`-form `F` and a current `j ∈ Ω¹(M)` are `dF = 0`, `δF = j`; they
force `δj = 0`. A *potential* is `A ∈ Ω¹(M)` with `F = dA`, and `A ↦ A + dχ` is a gauge
transformation. On Minkowski space these are RelativisticQuantumFieldTheory §1.4's; this section
states them on globally hyperbolic spacetimes. Prove (Pfenning 2009, Propositions II.7, II.8, II.12;
Sanders, Dappiaggi and Hack 2014, Lemma 2.17):

- **Lorenz gauge.** If `□_HA = j` with `δj = 0`, and `δA` and `∇_ν(δA)` vanish on `Σ`, then
  `δA = 0` and `δdA = j`. Every smooth solution `A` of `δdA = j` is gauge equivalent to one with
  `δA = 0`, through a `χ` with `□_gχ = −δA`.
- **Constraints and the Cauchy problem for `F`.** Let `E_Σ = ι*(ι_νF)` and `B_Σ = ι*F`. Maxwell's
  equations imply the constraints `d_ΣB_Σ = 0` and `div_ΣE_Σ = j(ν)`. Conversely, for `j ∈ Ω¹_c(M)`
  with `δj = 0` and `(E_Σ, B_Σ) ∈ Ω¹_c(Σ) × Ω²_c(Σ)` satisfying the constraints, there is exactly
  one smooth solution `F` of Maxwell's equations with these data, and
  `supp F ⊆ J(supp E_Σ ∪ supp B_Σ ∪ supp j)`.
- **Charges and potentials.** For a solution `F` on an oriented `M`, the classes `[ι*F]` and
  `[ι*⋆F] ∈ H^•_dR(Σ)` do not depend on `Σ` when `j = 0`, and `F` has a potential if and only if
  `[ι*F] = 0` in `H²_dR(Σ) ≅ H²_dR(M)`.

Route: `δ` and `d` commute with `□_H`, and on functions `□_H = □_g`, so `□_g(δA) = δj = 0` with zero
Cauchy data, and §6.3 gives `δA = 0`. The gauge function exists because `□_g` is onto `C^∞(M)`:
split `δA` into past and future compact parts and apply §8.3's extended Green operators. For `F`,
solve `□_HF = dj` (§7.2) with the Cauchy data determined by `(E_Σ, B_Σ)` and the equations; `dF` and
`δF − j` solve `□_H(·) = 0`, using `ddj = 0` and `δj = 0`, with zero Cauchy data by the constraints,
so they vanish. The charges are de Rham classes of closed forms on the slices of the splitting,
homotopic through the slices; `M ≅ ℝ × Σ` gives the potentials.

*Needs:* Layers 7–8; §§1.3, 6.3; LorentzianGeometry §7.3; DifferentialGeometry Layer 6 (de Rham
cohomology); RelativisticQuantumFieldTheory §1.4 (comparison).

**Checks.**

- Minkowski space, `ν = ∂ₜ`: `(δF)_0 = Σᵢ∂ᵢF_{0i}`, so `div_ΣE_Σ = j(∂ₜ) = j_0`, Gauss's law in the
  convention `δF = j`.
- The magnetic monopole `F = q sinθ dθ ∧ dφ` on the Schwarzschild exterior of LorentzianGeometry
  §2.2: `dF = 0`, `⋆F = ±(q/r²)dt ∧ dr` is closed, so `δF = 0`, and `∫_{S²}F = 4πq ≠ 0`, so `F` has
  no potential.

### 10.2 Gauge classes and the Maxwell energy

Prove (Pfenning 2009, Propositions II.7, II.8, II.12; Sanders, Dappiaggi and Hack 2014, Lemma 2.17;
Hawking and Ellis, Chapter 4):

- **Gauge classes.** The spacelike compact solutions of `δdA = 0` modulo `dχ`, `χ ∈ C^∞_sc(M)`,
  correspond bijectively to the spacelike compact solutions of `□_HA = 0` with `δA = 0` modulo `dχ`
  with `χ ∈ C^∞_sc(M)` and `□_gχ = 0`.
- **Energy–momentum tensor.** `T_{μν} = F_{μα}F_ν{}^α − ¼g_{μν}F_{αβ}F^{αβ}` satisfies the dominant
  energy condition, `T(ν, ν) = ½(|E|² + |B|²)` with `E = ι_νF` and `B` the restriction of `F` to
  `ν^⊥`, and `∇^μT_{μν} = −F_{να}j^α` when `dF = 0` and `δF = j`. It is LocalVariationalFieldTheory
  §6.1's Hilbert tensor `T^H` after `η = −g`.
- **Domains of dependence.** If `dF = 0`, `δF = 0` near `D(A)` and the data `(E_Σ, B_Σ)` vanish on
  `A ⊆ Σ`, then `F = 0` on `D(A)`.

Route: for gauge classes, `χ` with `□_gχ = −δA` and spacelike compact support exists by §7.2. The
divergence of `T` uses `dF = 0` in the form `∇_νF_{αβ} = −∇_αF_{βν} − ∇_βF_{να}`. Dominant energy
is the pointwise algebra of a `2`-form at a point (Hawking and Ellis, Chapter 4). Domains of
dependence follow from §5.3 and §6.2's lens regions with `T` in place of `T_m[u]`.

*Needs:* §10.1; Layers 5–7; LocalVariationalFieldTheory §6.1.

**Checks.**

- Minkowski space: `F_{0α}F_0{}^α = |E|²` and `F_{αβ}F^{αβ} = −2|E|² + 2|B|²`, so
  `T_{00} = ½(|E|² + |B|²)`; `|E| = 2`, `|B| = 3` give `13/2`, LocalVariationalFieldTheory §6.1's
  value.

### 10.3 The Proca equation

For `m > 0` the *Proca equation* is `δdA + m²A = j` for `A ∈ Ω¹(M)`. Let `Q = □_H + m²`. Prove (Bär
2015, Example 3.5; Pfenning 2009):

- **Constraint.** Every solution satisfies `δA = m^{−2}δj`, and `A` solves the Proca equation if
  and only if `QA = j + m^{−2}dδj` and `δA = m^{−2}δj`.
- **Green operators.** The Proca operator `δd + m²` is Green-hyperbolic, with
  `G^{Proca}_± = (1 + m^{−2}dδ)G^Q_±` on `Ω¹_c(M)`; this rests on the factorization
  `(δd + m²)(1 + m^{−2}dδ) = □_H + m² = (1 + m^{−2}dδ)(δd + m²)` (`proca_mul_factor`,
  `factor_mul_proca`).
- **Energy.** With `F = dA`, `T^{Proca}_{μν} = T_{μν} + m²(A_μA_ν − ½g_{μν}A_αA^α)` satisfies the
  dominant energy condition and is divergence-free when `j = 0`.

Route: apply `δ` to the equation and use `δδ = 0`. The factorization uses `dd = 0` and `δδ = 0`;
§8.3's factorization statement with `Q′ = 1 + m^{−2}dδ` gives the Green operators. The mass term of
`T^{Proca}` is §5.1's tensor `w(X)w(Y) − ½g(X, Y)g⁻¹(w, w)` for `w = mA`, which satisfies the
dominant energy condition.

*Needs:* §§10.1–10.2, 8.3, 5.1.

**Checks.**

- `j = 0`: `δA = 0` and `(□_H + m²)A = 0`, Klein–Gordon componentwise on Minkowski space.
- `(δd + m²)(1 + m^{−2}dδ) = δd + m² + m^{−2}δddδ + dδ = dδ + δd + m²`.

### 10.4 Maxwell's equations without global hyperbolicity

This section drops the standing hypothesis of the layer. Let `(M, g)` be a spacetime of dimension
`N = n + 1 ≥ 2`, not necessarily globally hyperbolic, with `δ` the codifferential of §1.3, so that
`(δF)_ν = −∇^μF_{μν}` on `2`-forms. A `2`-form `F` and a current `j ∈ Ω¹(M)` satisfy *Maxwell's
equations* if `dF = 0` and `δF = j`, and the *Maxwell tensor* of `F` is
`T_{μν} = F_{μα}F_ν{}^α − ¼g_{μν}F_{αβ}F^{αβ}`. On a globally hyperbolic `M` these are the
equations of §10.1 and the tensor of §10.2. Prove (Hawking and Ellis, Chapter 4):

- **Conservation.** Maxwell's equations force `δj = 0`.
- **Trace.** `T` is symmetric and `g^{μν}T_{μν} = (1 − N/4)F_{αβ}F^{αβ}`. So for `N = 4` the
  tensor of every `F` is trace-free, and for `N ≠ 4` it is trace-free exactly where
  `F_{αβ}F^{αβ} = 0`.
- **Dominant energy.** `T(X, Y) ≥ 0` for future causal `X, Y` at the same point. For `X` future
  timelike with `g(X, X) = −1`, `T(X, X) = ½(|E|² + |B|²)`, with `E = ι_XF` and `B` the
  restriction of `F` to `X^⊥`, both measured with the Riemannian metric `g + 2X^♭ ⊗ X^♭` of §5.1.
- **Divergence.** `∇^μT_{μν} = −F_{να}j^α` when `dF = 0` and `δF = j`. In particular `T` is
  divergence-free when `j = 0`.

Route: conservation is `δj = δδF = 0`. The trace is `F_{μα}F^{μα} − (N/4)F_{αβ}F^{αβ}`. Dominant
energy is the pointwise algebra of a `2`-form at a point, as in §10.2 (Hawking and Ellis,
Chapter 4). For the divergence, `∇^μF_{μα} = −j_α`, and `dF = 0` in the form
`∇_νF_{αβ} = −∇_αF_{βν} − ∇_βF_{να}` gives `F^{μα}∇_μF_{να} = ¼∇_ν(F_{αβ}F^{αβ})`, which cancels
the derivative of the trace term. Every step is pointwise or local and uses no Cauchy surface; the
section asserts no solution theory.

*Needs:* §§1.3, 5.1, 10.1–10.2; LorentzianGeometry §§1.1–1.2.

**Checks.**

- `ℝ^{1,2}` with `F = dt ∧ dx`: `F_{αβ}F^{αβ} = −2` and `g^{μν}T_{μν} = ¼ · (−2) = −½ ≠ 0`. On
  `ℝ^{1,3}` the same `F` gives `0`.
- Minkowski space `ℝ^{1,3}` minus the time axis `{(t, 0, 0, 0)}` is a spacetime that is not
  globally hyperbolic: for `0 < ε < 2` the causal diamond between `(−2, ε, 0, 0)` and
  `(2, ε, 0, 0)` contains points converging to the origin, which is not in the spacetime, so it is
  not compact. On it the Coulomb field `F = (q/r²)dt ∧ dr` satisfies `dF = 0`, and
  `⋆F = ±q sinθ dθ ∧ dφ` is closed, so `δF = 0` and `j = 0`. Its tensor has
  `T(∂ₜ, ∂ₜ) = ½|E|² = q²/(2r⁴)` and is divergence-free.

### Examples

Maxwell fields on Minkowski space; the magnetic monopole on the Schwarzschild exterior; the Proca
field.

### Dependencies

Layers 1 and 5–8; LorentzianGeometry §7.3; LocalVariationalFieldTheory §6.1;
RelativisticQuantumFieldTheory §1.4; DifferentialGeometry Layer 6.

## Layer 11: conformal covariance and compactification

Throughout this layer `N = n + 1`.

### 11.1 Conformal covariance

The *conformal wave operator* is `L_g = □_g + ((n − 1)/(4n))scal_g` on functions. Prove
(Friedlander; Christodoulou 1986):

- **Covariance.** For `g̃ = Ω²g` with `Ω > 0` smooth,
  `L_{g̃}(Ω^{−(n−1)/2}u) = Ω^{−(n+3)/2}L_gu`.
- **Green operators.** If `(M, g)` is globally hyperbolic, so is `(M, g̃)`, and
  `G^{L_{g̃}}_±f = Ω^{−(n−1)/2}G^{L_g}_±(Ω^{(n+3)/2}f)`.
- **Maxwell in four dimensions.** If `N = 4`, `dF = 0` and `δ_{g̃}F = Ω^{−2}j` hold if and only if
  `dF = 0` and `δ_gF = j`.

Route: `□_{Ω²g}u = Ω^{−2}(□_gu − (N − 2)g(grad log Ω, grad u))` and the transformation law of
`scal`; their combination is the stated identity. The causal relations are conformally invariant
(LorentzianGeometry §§3.4, 7.5), so the supports are preserved. On `k`-forms the Hodge star of `g̃`
is `Ω^{N−2k}` times that of `g` (§1.3), so on `2`-forms in dimension `4` it is unchanged and on
`3`-forms it gains `Ω^{−2}`.

*Needs:* Layer 8; §1.3; LorentzianGeometry §§3.4, 7.5; SemiRiemannianFoundations §§2.4–2.5.

**Checks.**

- `n = 1`: `L_g = □_g` and `□_{Ω²g} = Ω^{−2}□_g`, the exponents `0` and `−2`.
- The Einstein cylinder `ℝ × Sⁿ`, `g_E = −dT² + g_{Sⁿ}`: `scal = n(n − 1)`, so
  `L_{g_E} = □_{g_E} + (n − 1)²/4`; for `n = 3` this is `□_{g_E} + 1`.

### 11.2 The Penrose compactification of Minkowski space

Let `n ≥ 2`, `x = rω` with `r = |x|`, `ω ∈ S^{n−1}`, and put `p = arctan(t + r)`,
`q = arctan(t − r)`, `T = p + q`, `R = p − q`. Prove (Penrose 1965; Christodoulou 1986):

- **Conformal embedding.** `(t, rω) ↦ (T, R, ω)` is a diffeomorphism of `ℝ^{1,n}` onto
  `{(T, R, ω) : |T| + R < π, R ≥ 0}`, read in `ℝ × Sⁿ` with `R` the polar angle, and
  `g_E = −dT² + dR² + sin²R g_{S^{n−1}} = Ω²η` with `Ω = 2 cos p cos q = cos T + cos R`, so
  `Ω² = 4/((1 + (t + r)²)(1 + (t − r)²))` (`penrose`, `penroseFactorSq`, `penrose_pullback`,
  `sin_penrose_snd`, `penroseFactorSq_eq`, `bijOn_penrose`).
- **Null infinity.** `Ω` extends smoothly to `ℝ × Sⁿ`, positive on the image and zero on its
  boundary, with `dΩ ≠ 0` on future and past null infinity `ℐ^± = {T = ±(π − R), 0 < R < π}`. Future
  directed null geodesics of `ℝ^{1,n}` end on `ℐ^+`, timelike geodesics at `i^+ = {T = π, R = 0}`,
  and spacelike geodesics at `i⁰ = {T = 0, R = π}`.

Route: `−dT² + dR² = −4 dp dq` and `dp = d(t + r)/(1 + (t + r)²)`, `dq = d(t − r)/(1 + (t − r)²)`,
so `−dT² + dR² = Ω²(−dt² + dr²)`; `sin R = cos p cos q(tan p − tan q) = 2r cos p cos q`.
`2 cos p cos q = cos(p − q) + cos(p + q)`. On `ℐ^+`, `dΩ = −sin T dT − sin R dR` with
`sin T = sin R > 0`.

*Needs:* §11.1; LorentzianGeometry §2.2; Mathlib `Real.arctan`, `Real.cos_arctan`.

**Checks.**

- At the origin `Ω = 2`, so `g_E = 4η` there.
- The outgoing null line `t = r`: `q = 0`, `T = R = arctan 2t → π/2`, a point of `ℐ^+`
  (`T = π − R`).
- `{t = 0}` maps to `{T = 0, R = 2 arctan r < π}`.

### 11.3 Decay and the radiation field

Let `n ≥ 2` and `u` solve `□u = 0` on `ℝ^{1,n}` with smooth compactly supported data at `t = 0`.
Prove (Christodoulou 1986; Penrose 1965; Alinhac):

- **The conformal method.** `ũ = Ω^{−(n−1)/2}u`, read on the image of §11.2, extends to a smooth
  solution of `(□_{g_E} + (n − 1)²/4)ũ = 0` on `ℝ × Sⁿ`.
- **Decay.** `|u(t, x)| ≤ C(1 + |t + |x||)^{−(n−1)/2}(1 + |t − |x||)^{−(n−1)/2}`.
- **Radiation field.** For fixed `q₀` and `ω`, `r^{(n−1)/2}u(q₀ + r, rω)` converges as `r → ∞`, to
  `(1 + q₀²)^{−(n−1)/4}ũ` at the point of `ℐ^+` with `R = π/2 − arctan q₀`; the limit is smooth in
  `(q₀, ω)`.
- **Comparison.** With `supp u(t) ⊆ {|x| ≤ R + |t|}`, the decay gives, for `2 ≤ l ≤ ∞` with
  `l(n − 1) > 2`, `‖u(t)‖_{L^l} ≤ C(1 + |t|)^{−(n−1)(1/2−1/l)}`, the rate that
  SemilinearWaveEquations §9.2 proves for `2 ≤ l ≤ 2*` for the defocusing nonlinear equation from
  the conformal charge.

Route: §11.1 with `scal_η = 0` and `scal_{g_E} = n(n − 1)`. The data of `ũ` on `{T = 0}` are
supported away from `i⁰`; extended by `0` to `Sⁿ`, they have a global smooth solution on the
globally hyperbolic `ℝ × Sⁿ` (§7.2), which agrees with `ũ` on the image by §6.2. Then
`u = Ω^{(n−1)/2}ũ` with `ũ` bounded, and along `t − r = q₀`,
`Ω ∼ r^{−1}(1 + q₀²)^{−1/2}`.

*Needs:* §§11.1–11.2; Layers 6–7; SemilinearWaveEquations §9.2.

**Checks.**

- `n = 3`: on `ℝ × S³` the operator `□_{g_E} + 1` has solutions `e^{±i(k+1)T}Y_k` with `Y_k` a
  spherical harmonic of degree `k`, since `−Δ_{S³}Y_k = k(k + 2)Y_k`; every solution is
  `2π`-periodic in `T`.
- `n = 3`: every solution of `(□_{g_E} + 1)ũ = 0` on `ℝ × S³` satisfies `ũ(T + π, −ω) = −ũ(T, ω)`,
  since `e^{i(k+1)π}Y_k(−ω) = −Y_k(ω)`. The data of `ũ` vanish near `i⁰`, so `ũ` vanishes near `i⁰`
  by finite speed, and the identity carries this to a neighbourhood of `i^+`: `u(t, 0) = 0` for
  large `t`, as Huygens' principle (§4.2) requires.

### Examples

The Einstein cylinder; Minkowski space in dimensions `2 + 1` and `3 + 1`.

### Dependencies

Layers 1, 6–8; LorentzianGeometry §§2.2, 3.4, 7.5; SemiRiemannianFoundations §§2.4–2.5;
SemilinearWaveEquations §9.2; Mathlib's arctangent.

## Layer 12: Gaussian beams

Throughout this layer `M` is globally hyperbolic with a Cauchy temporal function `t` and slices
`Σ_s`, `P = ∇*∇ + B` is normally hyperbolic on `E` with its Weitzenböck connection compatible with a
positive definite fibre metric, and `γ` is an affinely parametrized future null geodesic. Energies
are those of §5.3 with `m = 0`, `E^Y_Σ[u] = ∫_ΣT_0[u](ν, Y) dA`.

### 12.1 Construction

A *Gaussian beam* along `γ|_{[s₀, s₁]}` is `u_λ = λ^{n/4−1}χae^{iλφ}`, `λ ≥ 1`, where `χ` is a
cutoff equal to `1` near `γ`, and on a neighbourhood of `γ`:

- `φ` is complex-valued, `φ ∘ γ = 0`, `dφ = γ̇^♭` along `γ`, `g⁻¹(dφ, dφ)` vanishes to third order
  along `γ`, and `Im φ ≥ c dist(·, γ)²` for an auxiliary Riemannian distance and some `c > 0`;
- `a` is a section of `E` with `2∇_{γ̇}a = (□_gφ)a` along `γ` and `a(γ(s₀)) ≠ 0`.

Prove (Ralston 1982; Sbierski 2015, Theorems 2.1, 2.36, 2.44, 2.50):

- **Phases and amplitudes exist.** For every complex symmetric initial transverse Hessian with
  positive definite imaginary part, the transverse Hessian of `φ` along `γ` solves a matrix Riccati
  equation whose solution exists on all of `[s₀, s₁]` with positive definite imaginary part, so no
  caustic occurs; `a` is then determined along `γ` by its initial value.
- **Approximate solutions.** On a slab `t^{−1}([a′, b′])` with `t(γ(s₀)) < a′ < b′ < t(γ(s₁))`, so
  that every slice of the slab crosses `γ|_{(s₀, s₁)}`, `‖Pu_λ‖_{L²} ≤ Cλ^{−1/2}`, and
  `c ≤ E^ν_{Σ_s}[u_λ] ≤ C` for `s ∈ [a′, b′]` with `c > 0`.
- **Exact solutions.** If `Pv_λ = 0` with the Cauchy data of `u_λ` on `Σ_{a′}`, then
  `sup_{s∈[a′,b′]}E^ν_{Σ_s}[u_λ − v_λ] ≤ Cλ^{−1}`.

Route: `P(ae^{iλφ}) = e^{iλφ}(λ²g⁻¹(dφ, dφ)a − iλ(2∇_{grad φ}a − (□_gφ)a) + Pa)`, from
`∇*∇(fa) = f∇*∇a − 2∇_{grad f}a + (□_gf)a`. The bracket terms are `O(λ²d³)` and `O(λd)` with
`d = dist(·, γ)`, and the Gaussian factor `e^{−λ Im φ}` turns `∫d^ke^{−2λc d²}` over an
`n`-dimensional slice into `O(λ^{−(n+k)/2})`; the normalization `λ^{n/4−1}` makes the energy of
order `1`. In Fermi coordinates along `γ`, the third-order eikonal condition is a Riccati equation
for the Hessian, whose imaginary part stays positive by Ralston's symplectic argument. The exact
solutions follow from §6.1's estimate applied to `u_λ − v_λ`. The real phases of
LinearHyperbolicCauchyProblems Layer 13 break down at the first caustic; the complex phase has none.

*Needs:* Layers 5–7; SemiRiemannianFoundations §§3.2–3.4.

**Checks.**

- Minkowski space, `γ(s) = (s, s, 0)`, `x = (x₁, x′)`, `w = t + x₁ − 2i`: `φ = x₁ − t + |x′|²/w`
  solves the eikonal equation exactly, `Im φ = 2|x′|²/|w|²`, and `a = w^{−(n−1)/2}` satisfies
  `2∇_{grad φ}a = (□φ)a` with `□a = 0`, so `ae^{iλφ}` solves `□u = 0` exactly. It is not a beam in
  the sense above: `Im φ` vanishes on all of `{x′ = 0}`, and its energy on `{t = s}` is infinite.
- Along that `γ`, `□φ = −2(n − 1)/(2s − 2i)`. The energy per unit length in `x₁` on `{t = s}` is
  `λ²(π/(4λ))^{(n−1)/2}(1 + O(λ^{−1}))` for every `s`: `|a|² = |w|^{−(n−1)}` decays while the
  transverse width `(|w|²/λ)^{1/2}` grows. Adding `iε(x₁ − t)²` to `φ` changes `g⁻¹(dφ, dφ)` by
  `−8iε(x₁ − t)|x′|²/w²`, which vanishes to third order along `γ`, so the result is a beam along `γ`
  with finite energy.

### 12.2 The energy of a Gaussian beam

Let `Y` be a smooth future timelike vector field. Prove (Sbierski 2015): there is `c₀ > 0`,
depending only on the initial data of `φ` and `a`, such that as `λ → ∞`

- `T_0[u_λ] dV_g → c₀ γ̇^♭ ⊗ γ̇^♭ ds` along `γ`, in the weak sense on compact sets;
- `E^Y_{Σ_s}[u_λ] → c₀(−g(γ̇, Y))` at the point `γ ∩ Σ_s`, for every `s` with `Σ_s` crossing
  `γ|_{(s₀, s₁)}`, uniformly for `s` in compact subsets of that range, and the same holds for
  `E^Y_{Σ_s ∩ V}` for every neighbourhood `V` of the point `γ ∩ Σ_s`; all of this holds for the
  exact solutions `v_λ` of §12.1 as well.

Route: Laplace's method in Fermi coordinates; the transport equation makes the leading coefficient
constant along `γ`, which is the conservation of the null dust `γ̇ ⊗ γ̇ ds` for an affinely
parametrized geodesic. The energy current `−T_0[u_λ](Y, ·)^♯` tends to `−c₀g(γ̇, Y)γ̇ ds`, whose
flux through a slice crossed once by `γ` is `c₀(−g(γ̇, Y)) > 0`.

*Needs:* §12.1; §5.3.

**Checks.**

- The exact beam of §12.1 with `Y = ∂ₜ`: `−g(γ̇, ∂ₜ) = 1` for `γ̇ = (1, 1, 0)`, and the energy of
  `ae^{iλφ}` per unit length in `x₁` on `{t = s}` is `λ²(π/(4λ))^{(n−1)/2}(1 + O(λ^{−1}))` for every
  `s` (§12.1).

### 12.3 Trapping and local energy decay

Let `Y` be a future timelike Killing field, `K ⊆ M` closed with `K ∩ t^{−1}([0, T])` compact for
every `T`, and `γ : ℝ → M` a future-directed null geodesic with `t(γ(0)) = 0` and `γ([0, ∞))`
contained in the interior of `K`. Prove (Ralston 1969; Sbierski 2015): there is no constant `C` such
that every solution of `Pu = 0` with smooth compactly supported data satisfies
`∫_0^T E^Y_{Σ_s ∩ K}[u] ds ≤ CE^Y_{Σ_0}[u]` for every `T > 0`. So on a spacetime with a trapped null
geodesic, uniform local energy decay without loss of derivatives fails.

Route: `−g(γ̇, Y)` is constant along `γ` because `Y` is Killing. For given `T`, the exact solutions
`v_λ` of §12.1 along `γ|_{[−1, T′]}`, `T′` with `t(γ(T′)) > T`, and the slab `t^{−1}([a′, b′])` of
§12.1 with `t(γ(−1)) < a′ ≤ 0` and `T ≤ b′ < t(γ(T′))`, so that `Σ_0` and every `Σ_s`, `s ∈ [0, T]`,
cross `γ` at interior points. By §12.2, since `γ ∩ Σ_s` lies in the interior of `K`,
`E^Y_{Σ_s ∩ K}[v_λ] → c₀(−g(γ̇, Y))` uniformly for `s ∈ [0, T]`, and
`E^Y_{Σ_0}[v_λ] → c₀(−g(γ̇, Y))`. So for `λ` large, `E^Y_{Σ_s ∩ K}[v_λ] ≥ ½c₀(−g(γ̇, Y))` on
`[0, T]` and `E^Y_{Σ_0}[v_λ] ≤ 2c₀(−g(γ̇, Y))`, and the left side is at least `T/4` times the right
side.

*Needs:* §§12.1–12.2.

**Checks.**

- The Schwarzschild exterior `−(1 − 2m/r)dt² + (1 − 2m/r)^{−1}dr² + r²g_{S²}` of LorentzianGeometry
  §2.2, `Y = ∂ₜ`: the circle `r = 3m`, `θ = π/2`, `dφ/dt = (1 − 2m/r)^{1/2}/r = 1/(3√3m)` is a null
  geodesic contained in the interior of `K = {|r − 3m| ≤ m/2}` around the photon sphere `r = 3m`,
  and `K ∩ t^{−1}([0, T])` is compact.
- Negative control: Minkowski space has no such geodesic, since null lines leave every set
  `{|x| ≤ R}`; for `n ≥ 3` local energy decay
  `∫_0^∞E^{∂ₜ}_{Σ_s ∩ {|x| ≤ R}}[u] ds ≤ C_RE^{∂ₜ}_{Σ_0}[u]` holds there.

### Examples

Gaussian beams on Minkowski space; the photon sphere of the Schwarzschild exterior.

### Dependencies

Layers 5–7; SemiRiemannianFoundations §§3.2–3.4.

## Downstream consumers

- Roadmaps on waves on black-hole spacetimes consume the energy identities of Layer 5, the energy
  estimates, domains of dependence and existence of Layers 6–7, the Green operators of Layer 8, and
  the trapping obstruction of §12.3, which they apply at the photon sphere of the Schwarzschild and
  Kerr exteriors.
- Roadmaps on nonlinear wave equations on curved backgrounds consume Layers 5–7 for the linearized
  equations and Layer 10 for Maxwell fields coupled to them.
- Roadmaps on the Einstein equations consume Layer 5, the solution theory of Layers 6–7 for the
  reduced equations in wave coordinates, and Layer 11 for the conformal picture of Minkowski space;
  the stability of Minkowski space in wave coordinates is among them.
  EinsteinEvolutionAndBlackHolesDictionary uses the Conventions and §1.3 for its Einstein–matter
  systems and explicit stationary families, §§10.2 and 10.4 for the Einstein–Maxwell–scalar
  system, and §§11.1–11.3 for null infinity and radiation fields.
- Roadmaps on fundamental solutions consume Layers 2–4 (Riesz distributions, Hadamard's
  coefficients and the tail), and roadmaps on microlocal analysis on manifolds consume Layer 1 and
  the Gaussian beams of Layer 12.
- Roadmaps on quantum fields on curved spacetimes consume the Green operators, exact sequence and
  symplectic form of Layer 8 and the Dirac and Maxwell theory of Layers 9–10.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above. It owns: normally hyperbolic operators, the Weitzenböck connection, the
equivalence of characteristic and null hypersurfaces (which LorentzianGeometry assigns here) and the
projection of bicharacteristics to null geodesics; the Riesz distributions on Minkowski space with
their holomorphy, recursion, supports and Laplace transform, the representation formulas up to the
cone in every space dimension and the Klein–Gordon series; Riesz distributions on convex domains,
the Hadamard coefficients and the formal fundamental solution; local fundamental solutions, the
Hadamard form, the tail and the tail criterion for Huygens' principle; energy–momentum tensors of
waves, the dominant energy condition, deformation tensors, currents, commutators, and the divergence
theorem with spacelike and null faces; energy estimates, domains of dependence in open sets,
uniqueness and supports, existence for smooth and for `Hᵏ` data on globally hyperbolic spacetimes;
Green operators, the exact sequence, Cauchy data and the symplectic form, and Bär's Green-hyperbolic
operators; symmetric hyperbolic systems and Dirac-type operators on manifolds, the Lorentzian
Schrödinger–Lichnerowicz formula and the Cauchy problem for the curved Dirac operator; Maxwell's
equations in the Lorenz gauge, constraints, gauge classes and the Maxwell energy, and the Proca
equation; the conformal wave operator, the Penrose compactification of Minkowski space, the
conformal decay of free waves and the radiation field; Gaussian beams, their energy and the trapping
obstruction to local energy decay.

Inputs, not restated:
- LorentzianGeometry: Lorentzian forms, time cones and the orthochronous Lorentz group (§§1.1–1.3),
  the model spacetimes (§2.2), conformal transport (§3.4), null hypersurfaces and optical functions
  (§§4.2–4.3), local causality in convex sets (§5.1), temporal functions (§6.3), domains of
  dependence, Cauchy surfaces, global hyperbolicity and the splitting by a Cauchy temporal function
  (§§7.2–7.3), conformal invariance (§7.5) and domains of dependence in open sets (§7.6).
- SemiRiemannianFoundations: the Levi-Civita connection (§2.4), curvature (§2.5), geodesics,
  exponential map and convex normal neighbourhoods (§§3.2–3.4).
- PseudodifferentialOperators P1.0: differential operators between bundles, jets, principal symbols
  and density transposes. Its Laplace-type and Dirac-type predicates, `∇*∇` and Bochner connection
  are Riemannian; §§1.2, 9.2 build the Lorentzian versions.
- ComplexKahlerGeometry §§5.1, 5.11: densities, test sections, distributional sections and the
  action of differential operators on them.
- SmoothBundlesConnections B2.2, B3.1–B3.3, B4.1, B5.0: fibre metrics, connections, curvature and
  parallel transport.
- LocalVariationalFieldTheory §§6.1, 6.3: the volume density, divergence and integration by parts
  for Lorentzian metrics, the Hilbert stress tensors and the global Dirac bundle.
- DifferentialGeometry Layers 5 and 6: Stokes' theorem with corners (item 5.5b), and de Rham
  cohomology with homotopy invariance (items 6.1, 6.3).
- LinearHyperbolicCauchyProblems §§6.4–6.5, 7.1, 7.3: the Cauchy problem on `ℝ × ℝⁿ` for
  symmetrizable systems and second-order equations, with finite speed.
- RelativisticQuantumFieldTheory §§1.1–1.4, 1.8, 2.14 and SemilinearWaveEquations §§2.4, 9.2, 10.1:
  the flat theory that Layers 2, 5, 8–11 compare with and extend.
- Mathlib and Tau Ceti: the names listed under Exact supplier contracts.

For comparison only: LinearHyperbolicCauchyProblems Layer 13 (geometric optics with real phases,
compared in §12.1), SymmetricHyperbolicSystems (classical solutions on `ℝ × ℝⁿ`; §9.1 uses the `Hˢ`
theory of LinearHyperbolicCauchyProblems §§6.4–6.5 instead), SpinGeometry §6.3 (the Riemannian
Schrödinger–Lichnerowicz formula, whose computation §9.2 repeats) and GeometricWaveEquations (null
forms and the Maxwell–Klein–Gordon and Yang–Mills equations on Minkowski space, which use the flat
theory only). No target here uses them.

Left to other roadmaps or outside the family:
- nonlinear wave equations on curved backgrounds (roadmaps on nonlinear waves);
- boundary and initial–boundary problems for waves on manifolds with boundary (a roadmap on mixed
  hyperbolic problems);
- propagation of singularities, sharp Gårding inequalities and Fourier integral operators on
  manifolds (roadmaps on microlocal analysis); Layer 12's Gaussian beams are the only microlocal
  content here;
- the stability of Minkowski space, Kerr and other black-hole spacetimes (roadmaps on the Einstein
  equations and on black holes);
- quantization, Hadamard states and algebras of observables on curved spacetimes (roadmaps on
  quantum fields on curved spacetimes; RelativisticQuantumFieldTheory treats Minkowski space).

Excluded:
- Hadamard's problem, the classification of operators satisfying Huygens' principle; Layer 4 states
  the tail criterion only.
- Strichartz estimates for waves on curved backgrounds.
- Waves on spacetimes that are not globally hyperbolic, beyond the local theory of Layers 3–4.

## Exact supplier contracts

### From TauCetiRoadmap.LorentzianGeometry

`Suggested.lean` does not import it.

- §§1.1–1.3: Lorentzian forms, time cones, the orthochronous Lorentz group and the causal type of
  subspaces, consumed in §§1.1, 2.1, 5.1.
- §§2.1, 3.1, 3.3: Lorentzian metrics, time orientations and the causal relations, used in the
  Conventions and throughout.
- §2.2: Minkowski space, de Sitter space and the Schwarzschild exterior, consumed in §11.2.
- §3.4 and §7.5: conformal transport and conformal invariance of the causal theory, consumed in
  §11.1.
- §4.1: the future unit normal and the induced metric of a spacelike hypersurface, consumed in
  §§5.3, 6.1 and the layers built on them.
- §4.2: null hypersurfaces and optical functions, consumed in §§1.1, 5.3.
- §4.3: null generators of optical functions, consumed in §1.1.
- §5.1: causal futures in convex sets, consumed in §§3.1, 4.1.
- §6.3: temporal functions, consumed in §6.1.
- §§7.2–7.3: domains of dependence, Cauchy surfaces, global hyperbolicity and Cauchy temporal
  functions with the splitting `g = −β dt² + h_t`, consumed in §§4.1, 6.1–6.3, 7.1–7.2, 10.1.
- §7.6: domains of dependence in open subsets, consumed in §§6.2, 6.3.

### From TauCetiRoadmap.SemiRiemannianFoundations

`Suggested.lean` does not import it.

- §2.4: the Levi-Civita connection and the conformal connection formula, consumed in §§1.2, 5.2,
  11.1.
- §2.5: curvature, Ricci and scalar curvature, consumed in §§1.3, 5.2, 11.1.
- §§3.2–3.4: the geodesic flow, exponential map, its regularity, convex normal neighbourhoods and
  the Gauss lemmas, consumed in §§1.1, 3.1, 3.2, 12.1.

### From TauCetiRoadmap.PseudodifferentialOperators

`Suggested.lean` does not import it.

- P1.0: differential operators between bundles, jets, principal symbols and density transposes,
  consumed in §§1.1–1.3, 9.1, 9.2. Its Riemannian Laplace-type and Dirac-type predicates, `∇*∇` and
  Bochner connection are the model for §§1.2, 9.2 and are not consumed.

### From TauCetiRoadmap.ComplexKahlerGeometry

`Suggested.lean` does not import it.

- §5.1: the density bundle, test sections and distributional sections of bundles, consumed in §§3.1,
  3.3, 4.1, 4.3, 7.2, 7.3.
- §5.11: the action of differential operators on distributional sections, consumed in §§3.1, 3.3,
  4.1, 4.3, 7.3.

### From TauCetiRoadmap.SmoothBundlesConnections

`Suggested.lean` does not import it.

- B2.2: fibre metrics, consumed in §5.1.
- B3.1–B3.3: connections and induced connections, consumed in §§1.2, 3.2, 5.1.
- B5.0: parallel transport along curves, consumed in §3.2.
- B4.1: curvature of connections, consumed in §5.2.

### From TauCetiRoadmap.LocalVariationalFieldTheory

`Suggested.lean` does not import it.

- §6.1: the Hilbert stress tensors of the Klein–Gordon and Maxwell fields and the global Dirac
  bundle with its curved Dirac operator, consumed in §§5.1, 9.2, 10.2.
- §6.3: the volume density `dV_g`, divergence and integration by parts for every signature,
  consumed in §§1.2, 1.3, 3.1, 5.2, 5.3.

### From TauCetiRoadmap.DifferentialGeometry

`Suggested.lean` does not import it.

- Layer 5, item 5.5b: Stokes' theorem on manifolds with corners, consumed in §5.3.
- Layer 6, items 6.1 and 6.3: the de Rham complex and cohomology, and homotopy invariance, consumed
  in §10.1.

### From TauCetiRoadmap.LinearHyperbolicCauchyProblems

`Suggested.lean` does not import it.

- §§6.4–6.5: the Cauchy problem for symmetrizable systems in `Hˢ`, consumed in §9.1.
- §7.1: the Cauchy problem for second-order hyperbolic equations with `C_b^∞` coefficients, consumed
  in §7.1.
- §7.3: finite speed of propagation, consumed in §7.1.

### From TauCetiRoadmap.RelativisticQuantumFieldTheory

`Suggested.lean` does not import it.

- §1.1: the advanced and retarded Klein–Gordon solutions `E_A`, `E_R` in four dimensions, consumed
  in §§2.3, 8.1.
- §1.2: the energy density of the Klein–Gordon field, consumed in §5.1.
- §1.3: gamma matrices and the Dirac Green operators, consumed in §9.2.
- §1.4: the Maxwell operator, gauge transformations and the Lorenz gauge on Minkowski space,
  compared in §10.1.
- §1.8: the massless retarded and advanced solutions in every dimension, consumed in §2.3.
- §2.14: the Dirac adjoint, consumed in §9.2.

### From TauCetiRoadmap.SemilinearWaveEquations

`Suggested.lean` does not import it.

- §2.4: classical solutions of the wave equation, consumed in §2.3.
- §9.2: the conformal-charge decay rates, compared in §11.3.
- §10.1: the fundamental solution inside the cone and the representation formulas, consumed in §2.3.

### From Tau Ceti

At the pin `f98bd9c`:

- `LinearMap.BilinForm.IsLorentzian` (`TauCeti/LinearAlgebra/BilinearForm/Lorentzian/Basic.lean`),
  used in §§1.1, 5.1.
- `LinearMap.BilinForm.dualForm` (`TauCeti/LinearAlgebra/BilinearForm/Dual/Form.lean`), the dual
  form of a nondegenerate form, used in §1.1.
- `TauCeti.minkowskiForm`, `TauCeti.minkowskiForm_apply` and `TauCeti.isLorentzian_minkowskiForm`
  (`.../Lorentzian/Minkowski.lean`), used in §2.1 as the Lean carrier of Layer 2 (Conventions).
- `LinearMap.BilinForm.IsTimelike`, `LinearMap.BilinForm.IsCausal`
  (`TauCeti/LinearAlgebra/BilinearForm/CausalCharacter.lean`), used in §5.1.
- `TauCeti.waveSolution`, `TauCeti.waveSolution_time_zero`, `TauCeti.deriv_waveSolution_time_zero`,
  `TauCeti.deriv_deriv_waveSolution` (`TauCeti/Analysis/PDE/Wave/Classical/Basic.lean`), used in
  §2.3 and in the §7.2 Check.

### From Mathlib

At the pin `9a422c5`:

- Bilinear forms: `LinearMap.BilinForm.Nondegenerate`, used in §1.1.
- Special functions: `Complex.Gamma`, `Complex.differentiable_one_div_Gamma`,
  `Complex.Gamma_mul_Gamma_add_half`, `Complex.cpow`, `Real.arctan`, `Real.cos_arctan`, used in
  §§2.1–2.3, 11.2.
- Analysis: `MeasureTheory.LocallyIntegrable`, the Laplacian class `Laplacian` with its notation
  `Δ`, `Distribution`, `TestFunction`, `norm_le_gronwallBound_of_norm_deriv_right_le`, used in
  §§2.1–2.3, 6.1.

## References

Theorem numbers in Bär, Ginoux and Pfäffle, Bär (2015), Pfenning, Sanders, Dappiaggi and Hack, and
Sbierski are those of their arXiv versions. The other works, and these five where no number is
given, are cited as general references for the topic of the section: books by chapter where a
chapter is given and otherwise as a whole, papers by article.

### Books

- C. Bär, N. Ginoux and F. Pfäffle, *Wave Equations on Lorentzian Manifolds and Quantization*, EMS
  ESI Lectures in Mathematics and Physics, 2007.
- F. G. Friedlander, *The Wave Equation on a Curved Space-Time*, Cambridge University Press, 1975.
- P. Günther, *Huygens' Principle and Hyperbolic Equations*, Academic Press, 1988.
- H. Ringström, *The Cauchy Problem in General Relativity*, EMS ESI Lectures in Mathematics and
  Physics, 2009.
- S. Alinhac, *Geometric Analysis of Hyperbolic Differential Equations: An Introduction*, London
  Mathematical Society Lecture Note Series 374, Cambridge University Press, 2010.
- D. Christodoulou, *The Action Principle and Partial Differential Equations*, Annals of Mathematics
  Studies 146, Princeton University Press, 2000.
- S. W. Hawking and G. F. R. Ellis, *The Large Scale Structure of Space-Time*, Cambridge University
  Press, 1973.

### Articles

- C. Bär, Green-hyperbolic operators on globally hyperbolic spacetimes, *Comm. Math. Phys.* 333
  (2015).
- M. Riesz, L'intégrale de Riemann–Liouville et le problème de Cauchy, *Acta Math.* 81 (1949).
- J. Dimock, Dirac quantum fields on a manifold, *Trans. Amer. Math. Soc.* 269 (1982).
- M. J. Pfenning, Quantization of the Maxwell field in curved spacetimes of arbitrary dimension,
  *Class. Quantum Grav.* 26 (2009).
- K. Sanders, C. Dappiaggi and T.-P. Hack, Electromagnetism, local covariance, the Aharonov–Bohm
  effect and Gauss' law, *Comm. Math. Phys.* 328 (2014).
- R. Penrose, Zero rest-mass fields including gravitation: asymptotic behaviour, *Proc. R. Soc.
  Lond. A* 284 (1965).
- D. Christodoulou, Global solutions of nonlinear hyperbolic equations for small initial data,
  *Comm. Pure Appl. Math.* 39 (1986).
- J. Ralston, Solutions of the wave equation with localized energy, *Comm. Pure Appl. Math.* 22
  (1969).
- J. Ralston, Gaussian beams and the propagation of singularities, in *Studies in Partial
  Differential Equations*, MAA Studies in Mathematics 23, 1982.
- J. Sbierski, Characterisation of the energy of Gaussian beams on Lorentzian manifolds, with
  applications to black hole spacetimes, *Anal. PDE* 8 (2015).
