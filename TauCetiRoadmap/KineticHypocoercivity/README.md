# Roadmap: kinetic hypocoercivity

**Summary.** A kinetic equation, such as the Langevin dynamics of a particle with position `x`,
velocity `ω`, potential `Φ` and friction `α > 0`, has a generator `L = S − A` whose symmetric part
`S` dissipates only in the velocity variable, while the antisymmetric transport part `A` mixes
position and velocity. Neither part alone gives decay, yet the semigroup converges to equilibrium
exponentially fast. This roadmap proves that convergence in `L²` by the method of Dolbeault, Mouhot
and Schmeiser, in the functional-analytic form of Grothaus and Stilgenbauer, with explicit
constants.

The abstract theorem works on a real Hilbert space `H` with a closed subspace `K` (the macroscopic,
velocity-independent part) and its orthogonal projection `P`. If `PAP = 0`, if `−S` is coercive on
the range of `I − P` with constant `Λm`, if `A` is coercive on `K` with constant `ΛM` in the sense
`‖APx‖² ≥ ΛM‖Px‖²` (with `PA²P` essentially self-adjoint on a core), and if two auxiliary bounds
with constants `c₁, c₂` hold, then for every admissible weight `ε` the semigroup satisfies
`‖T_t‖ ≤ √((1 + ε)/(1 − ε)) e^{−εμt/(2(1+ε))}` with `μ = ΛM/(1 + ΛM)`. The proof is a Lyapunov
argument for the modified quadratic form `½‖x‖² + ε⟨Bx, x⟩`, where `B` is an auxiliary operator
built from `A` and `P`.

For the Langevin dynamics with a potential of class `C²` bounded below, a Poincaré inequality for
`e^{−Φ}`, and a Hessian bound `‖∇²Φ‖ ≤ c(1 + ‖∇Φ‖)`, the theorem gives: there are `n₁, n₂, n₃ > 0`
such that for every friction `α > 0` and every `ν₁ > 1`, the semigroup on the mean-zero subspace
of `L²(μ)` satisfies `‖T_t‖ ≤ ν₁ e^{−ν₂ t}` with `ν₂ = ((ν₁ − 1)/ν₁)·α/(n₁ + n₂α + n₃α²)`. The
dependence on `α` cannot be removed: for the quadratic potential no rate exceeds
`(5/2)α/(1 + α²)`. The one analytic input taken as a hypothesis is that the closure of the
Langevin operator on compactly supported smooth functions generates the semigroup; the invariance
of the mean-zero subspace, needed to restrict to it, is a further binder that every such semigroup
satisfies. Villani's
twisted-norm inequality is the `H¹` counterpart, proved in algebraic form.

The roadmap builds on Tau Ceti's strongly continuous semigroups (generator, growth bounds,
restriction to invariant subspaces) and Mathlib's unbounded operators, and on
MarkovDiffusionOperators for the Gibbs measure. It continues
MarkovProcesses, whose convergence theorems for switched flows and velocity-jump piecewise
deterministic processes are in total variation and Wasserstein distance. Layer 1 builds the
auxiliary operator; Layer 2 proves the abstract decay theorem; Layer 3 proves Villani's
twisted-norm inequality; Layer 4 verifies the hypotheses for the Langevin dynamics; Layer 5
shows that the rate must vanish as the friction tends to `0` or `∞`.

## Conventions

- `H` is a real Hilbert space with inner product `⟨·, ·⟩`; operators are linear, possibly
  unbounded, given by a domain and a linear map on it (Mathlib `LinearPMap`). An operator `A` is
  *antisymmetric* if `⟨Ax, y⟩ = −⟨x, Ay⟩` on its domain and `S` is *symmetric* if
  `⟨Sx, y⟩ = ⟨x, Sy⟩`. `T†` is the adjoint of a densely defined `T`.
- `K ⊆ H` is a closed subspace and `P` its orthogonal projection. A *core* `D` of the generator
  `L` is a subspace of its domain whose graph is dense in the graph of `L`.
- A strongly continuous semigroup `T` has the *growth bound* `(ω, M)` if `M ≥ 1` and
  `‖T_t‖ ≤ M e^{ωt}` for all `t ≥ 0` (Tau Ceti's definition; `M ≥ 1` is part of it).
- `μ = ΛM/(1 + ΛM)` throughout, for the macroscopic constant `ΛM > 0`, and `c = c₁ + c₂`.
- In Layers 4 and 5, `E = ℝᵈ` with `d ≥ 0` (Euclidean space on `Fin d`), phase space is `E × E`
  with points `(x, ω)`, `β > 0` is the inverse temperature and `α > 0` the friction.
  `μ_Φ = e^{−Φ} dx / Z` is the Gibbs measure (when `e^{−Φ}` is not integrable the definition gives
  the zero measure, and the theorems assume integrability), `N(0, β⁻¹I)` is the centred Gaussian
  law of covariance `β⁻¹I`, and `μ_{Φ,β} = μ_Φ ⊗ N(0, β⁻¹I)`.
- `f_S(x) = ∫ f(x, v) dN(0, β⁻¹I)(v)` is the velocity average; the projection `f ↦ f_S` is the
  orthogonal projection of `L²(μ_{Φ,β})` onto functions of the position.
- All norms of functions in Layers 4 and 5 are in `L²` of the measure named; `∇²` is the Fréchet
  second derivative with its operator norm. `‖H‖_HS = (Σᵢⱼ Hᵢⱼ²)^{1/2}` is the Hilbert–Schmidt
  norm of a symmetric `d × d` matrix `H`; `‖H‖ ≤ ‖H‖_HS ≤ √d ‖H‖`.

## Layer 1: the auxiliary operator

The auxiliary operator `B` is defined variationally, as a Riesz representative in the graph space
of `T = A ∘ P`, so that its existence needs neither von Neumann's theorem nor density of the
domain; the classical formula `B = (I + T†T)⁻¹T†` is a consequence.

### 1.1 Existence, uniqueness and the resolvent formula

For a closed operator `T` on `H`, a bounded operator `B` is an *auxiliary operator* of `T`
(`IsAuxiliaryOperator`) if for every `h ∈ H`, `Bh` lies in the domain of `T` and
`⟨Bh, g⟩ + ⟨T Bh, Tg⟩ = ⟨h, Tg⟩` for every `g` in the domain of `T`.

- Every closed `T` has exactly one bounded auxiliary operator, and `‖B‖ ≤ 1/2`
  (`existsUnique_isAuxiliaryOperator`). (Proved here; the identity is [GS14, (2.3)].)
- If `T` is densely defined, then for `h` in the domain of `T†`, `Bh` lies in the domain of
  `T†T` and `Bh + T†T Bh = T†h`, that is `B = (I + T†T)⁻¹T†` there
  (`IsAuxiliaryOperator.mem_graph_adjointComp`). (Proved here.)
- `compRight A P` is the composite `A ∘ P` with domain `{x : Px ∈ D(A)}`; it is closed when `A`
  is closed, since `P` is bounded.

*Needs:* Mathlib `LinearPMap.IsClosed`, `LinearPMap.adjoint`, `InnerProductSpace.toDual`; Tau Ceti
`LinearPMap.adjointComp`;

**Checks.**
- `H = ℝ`, `T = t·id` with `t ∈ ℝ`: `B = t/(1 + t²)`, whose largest value `1/2` is reached at
  `t = 1`; so the bound `‖B‖ ≤ 1/2` is attained.
- `T = 0` on all of `H`: the identity reads `⟨Bh, g⟩ = 0` for all `g`, so `B = 0`.

Route. The graph space `G = D(T)` with `⟨u, g⟩_G = ⟨u, g⟩ + ⟨Tu, Tg⟩` is a Hilbert space because
`T` is closed. For fixed `h`, `g ↦ ⟨h, Tg⟩` is a bounded functional on `G` of norm at most
`‖h‖`, so the Riesz theorem gives a unique `u ∈ G` representing it; `Bh := u` is linear in `h`
by uniqueness. Taking `g = u`: `‖u‖² + ‖Tu‖² = ⟨h, Tu⟩ ≤ ‖h‖²/4 + ‖Tu‖²`, so `‖u‖ ≤ ‖h‖/2`. Two
bounded auxiliary operators agree pointwise by uniqueness of the Riesz vector. For the formula:
with `h` in the domain of `T†` and `w = T†h − Bh`, for every `g ∈ D(T)`,
`⟨T Bh, Tg⟩ = ⟨h, Tg⟩ − ⟨Bh, g⟩ = ⟨w, g⟩`, so `T Bh` lies in the domain of `T†` with
`T†(T Bh) = w`.

### 1.2 The auxiliary operator of `A ∘ P`

Let `A` be antisymmetric, `P` the orthogonal projection onto `K`, `D` a dense subspace with
`Px ∈ D(A)` and `PAPx = 0` for `x ∈ D`, and `B` the auxiliary operator of `A ∘ P`. Then `Bh ∈ K`
for every `h`; `‖Bh‖ ≤ ½‖(I − P)h‖` for every `h`; and `‖A Bx‖ ≤ ‖(I − P)x‖` for `x ∈ D`
(`IsAuxiliaryOperator.norm_le`). ([DMS, Lemma 1]; [GS14, Lemma 2.4]; the proof below is our own,
from the variational definition.)

*Needs:* §1.1.

Route. For `g ∈ K^⊥`, `Pg = 0`, so `g` is in the domain of `A ∘ P` with image `0`; the identity
gives `⟨Bh, g⟩ = 0`, hence `Bh ∈ K`, and then `Bh = PBh ∈ D(A)`. For `h ∈ D` put `u = Bh`:
`⟨Au, Ph⟩ = −⟨u, APh⟩ = −⟨u, PAPh⟩ = 0`, so `⟨h, Au⟩ = ⟨(I − P)h, Au⟩` and
`‖u‖² + ‖Au‖² ≤ ‖(I − P)h‖ ‖Au‖`. This gives both `‖u‖ ≤ ½‖(I − P)h‖` and `‖Au‖ ≤ ‖(I − P)h‖`.
The first bound has continuous sides in `h` and extends from the dense `D` to `H`.

### 1.3 Two criteria for the auxiliary bounds

Under the hypotheses of §1.2 without density of `D`:

- If `S` maps `D` into `D(A)` and `PASx = c·PAx` for `x ∈ D`, then `‖B Sx‖ ≤ (|c|/2)‖(I − P)x‖`
  for `x ∈ D` (`IsAuxiliaryOperator.norm_comp_sym_le`). ([GS14, Lemma 2.14].)
- If the vectors `x − PA²Px`, over `x ∈ D` with `APx ∈ D(A)`, are dense in `H` (essential
  self-adjointness of `PA²P`), and `‖A²Px‖ ≤ c‖x − PA²Px‖` for these `x`, then
  `‖B A(I − P)x‖ ≤ c‖(I − P)x‖` whenever `x, Px ∈ D(A)`
  (`IsAuxiliaryOperator.norm_comp_anti_le`). ([GS14, Proposition 2.15].)

*Needs:* §§1.1, 1.2.

Route. First criterion: for `g` in the domain of `A ∘ P`,
`⟨Sx, APg⟩ = −⟨PASx, g⟩ = −c⟨PAx, g⟩ = c⟨x, APg⟩`, so `Sx` and `cx` define the same functional
and `B Sx = c Bx` by uniqueness; conclude by §1.2. Second criterion: for `x` as in the density
hypothesis and `g' = x − PA²Px`, the variational identity with test vector `x` gives
`⟨Bh, g'⟩ = ⟨h, APx⟩` for every `h` (using `Bh ∈ K ∩ D(A)` from §1.2 and
`⟨Bh, PA²Px⟩ = −⟨A Bh, APx⟩`). For `y ∈ D(A)`, `⟨B Ay, g'⟩ = ⟨Ay, APx⟩ = −⟨y, A²Px⟩`, bounded by
`c‖y‖ ‖g'‖`; by density of the vectors `g'`, `‖B Ay‖ ≤ c‖y‖`. Apply it to `y = (I − P)x`.

### 1.4 Macroscopic coercivity on the generator's scale

Let `A` be closed and antisymmetric, let the vectors `x − PA²Px` (over `x ∈ D` with
`APx ∈ D(A)`) be dense, and let `ΛM‖Px‖² ≤ ‖APx‖²` for those `x`, with `ΛM > 0`. Then for every
`x` with `Px ∈ D(A)`, `(ΛM/(1 + ΛM))‖Px‖² ≤ ⟨B APx, Px⟩`
(`IsAuxiliaryOperator.inner_comp_anti_proj_ge`). ([GS14, Lemma 2.12, Corollary 2.13 and (2.16)];
the graph-space proof below is our own.)

*Needs:* §§1.1, 1.2.

Route. Write `T = A ∘ P` and `G` its graph space. The vectors `x` of the hypothesis are dense in
`G`: if `v ∈ G` is `G`-orthogonal to all of them, then
`0 = ⟨v, x⟩ + ⟨APv, APx⟩ = ⟨v, x⟩ − ⟨Pv, A²Px⟩ = ⟨v, x − PA²Px⟩`, so `v = 0`. Both sides of
`ΛM‖Pv‖² ≤ ‖Tv‖²` are `G`-continuous, so it holds on all of `G`. For `x` with `Px ∈ D(A)` the
variational identity shows `Px − B APx` is the Riesz vector `v` of `g ↦ ⟨Px, g⟩`, and `v ∈ K` (test
with `g ∈ K^⊥`); then `‖v‖² + ‖Tv‖² = ⟨Px, v⟩` gives `(1 + ΛM)‖v‖² ≤ ‖Px‖ ‖v‖`. Hence
`⟨B APx, Px⟩ = ‖Px‖² − ⟨v, Px⟩ ≥ ‖Px‖² − ‖Px‖²/(1 + ΛM)`.

### Dependencies

§1.1 uses Mathlib and Tau Ceti only. §1.2 uses §1.1. §§1.3 and 1.4 use §§1.1 and 1.2.

## Layer 2: exponential decay in the abstract setting

### 2.1 A Lyapunov lemma for growth bounds

Let `T` be a strongly continuous semigroup on `H` with generator `L`, and `M` a bounded operator
with `a‖x‖² ≤ ⟨Mx, x⟩ ≤ b‖x‖²` for all `x`, where `0 < a ≤ b`. If
`⟨MLx, x⟩ + ⟨Mx, Lx⟩ ≤ −2λ⟨Mx, x⟩` on the domain of `L`, then `T` has the growth bound
`(−λ, √(b/a))` (`hasGrowthBound_of_form_dissipation`). (Proved here.)

*Needs:* Tau Ceti `TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound`,
`TauCeti.Semigroups.StronglyContinuousSemigroup.realOperator_hasDerivWithinAt`;

**Checks.**
- The hypothesis `a ≤ b` is not implied by the others: on `H = 0` the values `a = 2`, `b = 1`
  satisfy the form bounds and the dissipation inequality, and `√(1/2) < 1` violates `M ≥ 1` in the
  growth bound.
- `M = I`, `a = b = 1`: the statement becomes the dissipativity criterion
  `⟨Lx, x⟩ ≤ −λ‖x‖² ⇒ ‖T_t‖ ≤ e^{−λt}`.

Route. For `x` in the domain of `L`, `u(t) = T_t x` stays in the domain and is differentiable on
`[0, ∞)` with `u' = Lu` (one-sided at `0`). `φ(t) = ⟨Mu, u⟩` has
`φ' = ⟨MLu, u⟩ + ⟨Mu, Lu⟩ ≤ −2λφ`, so `e^{2λt}φ(t)` is non-increasing on `[0, ∞)` and
`a‖T_t x‖² ≤ φ(t) ≤ e^{−2λt} b‖x‖²`. The domain is dense and `T_t` is bounded, so the bound holds
for all `x`; `√(b/a) ≥ 1` because `a ≤ b`.

### 2.2 Entropy dissipation

The standing hypotheses (`HypocoercivityHypotheses`) on `T`, `S`, `A`, `K`, `D`, `B` and constants
`Λm, ΛM, c₁, c₂`: `D` is a core of the generator `L` and `L = S − A` on `D`; `S` is symmetric with
`S = 0` on `K`; `A` is closed and antisymmetric; `Px ∈ D(A)` and `PAPx = 0` for `x ∈ D`;
microscopic coercivity `Λm‖(I − P)x‖² ≤ −⟨Sx, x⟩` on `D`; macroscopic coercivity
`ΛM‖Px‖² ≤ ‖APx‖²` and the density of the vectors `x − PA²Px` as in §1.4; `B` is the auxiliary
operator of `A ∘ P`; and the auxiliary bounds `‖B Sx‖ ≤ c₁‖(I − P)x‖`,
`‖B A(I − P)x‖ ≤ c₂‖(I − P)x‖` on `D`.

Under them, with `Λm, ΛM > 0`, `c₁, c₂ ≥ 0`, and the admissible weight
`ε₀ = Λm/(2(1 + c)(1 + (1 + c)/(2μ)))` (`admissibleWeight`), for every `0 < ε ≤ ε₀` and every `x`
in the domain of `L`:
`(εμ/2)‖x‖² ≤ −⟨Lx, x⟩ − ε⟨B Lx, x⟩ − ε⟨Bx, Lx⟩`
(`HypocoercivityHypotheses.dissipation_ge`). ([DMS, proof of Theorem 2]; [GS14, Lemmas 2.10,
2.11, 2.16]; the explicit `ε₀` and the extension from the core are our own.)

*Needs:* §§1.2, 1.4.

**Checks.**
- The weight is exact for the `X`-coefficient: writing `X = ‖(I − P)x‖`, `Y = ‖Px‖`, the bound in
  the route is `[Λm − ε(1 + c)(1 + (1 + c)/(2μ))]X² + (εμ/2)Y²`, whose `X`-coefficient equals
  `Λm/2` at `ε = ε₀`.
- `Λm = ΛM = 1`, `c = 0`: `μ = 1/2` and `ε₀ = 1/4`.

Route. For `x ∈ D`, with `L = S − A`: `−⟨Lx, x⟩ = −⟨Sx, x⟩ ≥ ΛmX²` (antisymmetry). `Bx ∈ K` lies
in the domains of `S` and `A` (§1.2), so `⟨Bx, Lx⟩ = ⟨S Bx, x⟩ + ⟨A Bx, x⟩ = ⟨A Bx, x⟩`, at most
`X‖x‖` by §1.2. As `B = PB`, `⟨B Lx, x⟩ = ⟨B Sx, Px⟩ − ⟨B A(I − P)x, Px⟩ − ⟨B APx, Px⟩`, at most
`cXY − μY²` by the auxiliary bounds and §1.4. Hence the dissipation is at least
`ΛmX² + εμY² − ε(1 + c)X‖x‖`. With `‖x‖ ≤ X + Y` and `XY ≤ X²/(2δ) + δY²/2` for
`δ = μ/(1 + c)`, it is at least `[Λm − ε(1 + c)(1 + (1 + c)/(2μ))]X² + (εμ/2)Y²`, and for
`ε ≤ ε₀` at least `(Λm/2)X² + (εμ/2)Y² ≥ (εμ/2)‖x‖²` because `ε₀μ < Λm`. Both sides are continuous
in the graph norm of `L` (`B` is bounded), so the inequality passes from the core to the domain.

### 2.3 The abstract hypocoercivity theorem

Under the hypotheses of §2.2 and `ε < 1`, `T` has the growth bound
`(−εμ/(2(1 + ε)), √((1 + ε)/(1 − ε)))` (`HypocoercivityHypotheses.hasGrowthBound`). ([DMS,
Theorem 2]; [GS14, Theorem 2.18]. Here on any Hilbert space, with no equilibrium state: the
setting of the sources is recovered on a mean-zero subspace, as in §4.4.)

*Needs:* §§1.2, 2.1, 2.2.

**Checks.**
- Goldstein–Taylor model, mode `k = 1`: on pairs `(u, v)` of trigonometric polynomials of degree
  one on the circle, `L(u, v) = (−v', −u' − v)`, `S(u, v) = (0, −v)`, `A(u, v) = (v', u')`, and `P`
  keeps `u`. Then `Λm = 1`, `ΛM = 1`, `B(p, q) = (−q'/2, 0)`, `c₁ = 1/2`, `c₂ = 0`, so
  `ε₀ = 2/15`, and the theorem gives the growth bound `(−1/34, √(17/13))`. The eigenvalues of `L`
  on this four-dimensional space are `−1/2 ± (√3/2)i`, so the true rate is `1/2 ≥ 1/34`.
- In general the guaranteed rate is below `μ/4 < 1/4`, since `ε ≤ 1` forces
  `εμ/(2(1 + ε)) ≤ μ/4`.

Route. `M = ½I + εB` has `(1 − ε)/2 · ‖x‖² ≤ ⟨Mx, x⟩ ≤ (1 + ε)/2 · ‖x‖²` because
`|⟨Bx, x⟩| ≤ ½‖x‖²` (§1.2). On the domain of `L`,
`⟨MLx, x⟩ + ⟨Mx, Lx⟩ = ⟨Lx, x⟩ + ε⟨B Lx, x⟩ + ε⟨Bx, Lx⟩ ≤ −(εμ/2)‖x‖² ≤ −(εμ/(1 + ε))⟨Mx, x⟩`
by §2.2. Apply §2.1 with `a = (1 − ε)/2`, `b = (1 + ε)/2` and `λ = εμ/(2(1 + ε))`.

### Dependencies

§2.1 uses Tau Ceti only. §2.2 uses §§1.2 and 1.4. §2.3 uses §§1.2, 2.1 and 2.2.

## Layer 3: Villani's twisted norm

Villani's method replaces the `L²` norm by an `H¹`-type norm twisted by a mixed term. The algebra
is stated on a subspace `S` of `H` invariant under all operators involved, with operators
`A₁, …, A_m` with formal adjoints `A₁*, …, A_m*` on `S`, an antisymmetric `B`,
`L = Σⱼ Aⱼ*Aⱼ + B` and commutators `Cᵢ = AᵢB − BAᵢ` (`villaniC`). Families of vectors are measured
by `(Σᵢ ‖vᵢ‖²)^{1/2}` (`familyNorm`), and `‖Ah‖`, `‖A²h‖`, `‖Ch‖`, `‖CAh‖` are the norms of the
families `(Aᵢh)`, `(AᵢAⱼh)`, `(Cᵢh)`, `(CᵢAⱼh)`.

### 3.1 The twisted-norm inequality

Assume `[Aᵢ, Aⱼ] = 0`, `[Aᵢ, Cⱼ] = [Aᵢ*, Cⱼ] = 0`, `‖[A, A*]y‖ ≤ α(‖y‖ + ‖Ay‖)` for families `y`
(the `i`-th entry of `[A, A*]y` is `Σⱼ [Aᵢ, Aⱼ*]yⱼ`), and
`‖[C, B]h‖ ≤ β(‖Ah‖ + ‖A²h‖ + ‖Ch‖ + ‖CAh‖)`, with `α, β ≥ 0`. Put `M = max(1, α, β)` and
`s = 1/(18M²)` (`villaniScale`), and let `((h, k))` be the twisted form
`⟨h, k⟩ + a⟨Ah, Ak⟩ + b(⟨Ah, Ck⟩ + ⟨Ak, Ch⟩) + c⟨Ch, Ck⟩` (`twistedForm`) with `a = s⁴`, `b = s⁶`,
`c = s⁷`. Then `((h, Lh)) ≥ (s⁶/2)(‖Ah‖² + ‖Ch‖²)` for every `h ∈ S`
(`twistedForm_generator_ge`). ([V, Theorem 18 and §4.2]; Villani leaves `a, b, c` implicit; the
explicit choice is our own.)

*Needs:* Mathlib `Module.End`, `Finset.sum`;

**Checks.**
- `m = 0`: `A` and `C` are empty, `L = B`, and both sides are `0`, by antisymmetry of `B`.
- The quadratic form in `(‖Ah‖, ‖A²h‖, ‖Ch‖, ‖CAh‖)` produced by the route, minus
  `diag(1/2, 0, s⁶/2, 0)`, has all principal minors non-negative for `M ∈ {1, 2, 3, 10}` and
  `α, β ∈ {0, M}` (exact rational arithmetic).

Route. Expand `((h, Lh))` into its four pieces and write `X = (X₁, X₂, X₃, X₄)` for
`(‖Ah‖, ‖A²h‖, ‖Ch‖, ‖CAh‖)`. With the commutation hypotheses and antisymmetry of `B`, as in
[V, (4.6)]: `⟨h, Lh⟩ = X₁²`; the `a`-piece is `X₂²` plus the terms `⟨Aᵢh, [Aᵢ, Aⱼ*]Aⱼh⟩` and
`⟨Aᵢh, Cᵢh⟩`; in the `b`-piece the two terms `±⟨BAᵢh, Cᵢh⟩` cancel, leaving `X₃²` plus the terms
`⟨AⱼAᵢh, CᵢAⱼh⟩` (twice), `⟨[Aᵢ, Aⱼ*]Aⱼh, Cᵢh⟩` and `⟨Aᵢh, [Cᵢ, B]h⟩`; the `c`-piece is `X₄²`
plus `⟨Cᵢh, [Cᵢ, B]h⟩`. Cauchy–Schwarz and the `α`- and `β`-hypotheses (the first with
`y = (Aⱼh)`) give
`((h, Lh)) ≥ X₁² + aX₂² + bX₃² + cX₄² − aαX₁(X₁ + X₂) − aX₁X₃ − 2bX₂X₄ − bβX₁(X₁ + X₂ + X₃ + X₄)
− bαX₃(X₁ + X₂) − cβX₃(X₁ + X₂ + X₃ + X₄)`.
As `X ≥ 0`, the right side decreases in `α` and in `β`, so it suffices to take `α = β = M`. With
`a = s⁴`, `b = s⁶`, `c = s⁷` and `s = 1/(18M²)`, the symmetric matrix of the right side minus
`½X₁² + (s⁶/2)X₃²` is positive definite for every `M ≥ 1`: each of its fifteen principal minors
is a polynomial in `1/M` with no root in `(0, 1]` and positive at `1/M = 1/2`. Since `s ≤ 1`,
`½ ≥ s⁶/2`.

### 3.2 Coercive form and norm equivalence

Under the hypotheses of §3.1, if `h ∈ S` satisfies `κ‖h‖² ≤ ‖Ah‖² + ‖Ch‖²` with `κ > 0`, then
`((h, Lh)) ≥ λ((h, h))` with `λ = s⁶ min(1, κ)/(4(1 + √s))`
(`twistedForm_generator_ge_coercive`). The route also proves the norm equivalence
`s⁷(1 − √s)‖h‖²_{H¹} ≤ ((h, h)) ≤ (1 + √s)‖h‖²_{H¹}` with
`‖h‖²_{H¹} = ‖h‖² + ‖Ah‖² + ‖Ch‖²`. (Proved here; [V, (4.3)] for the equivalence.)

Villani's decay statement for the kinetic Fokker–Planck equation ([V, Theorem 18, conclusion])
follows from these by §2.1 applied on the Hilbert space completing `S` for `‖·‖_{H¹}`, with `M`
the operator of the twisted form; it needs, as a further hypothesis, a strongly continuous
semigroup on that space whose generator is `−L` on a core inside `S`. That hypothesis is not
verified in this roadmap and the decay statement is not one of its targets.

*Needs:* §3.1.

**Checks.**
- `α = β = 0`: `M = 1`, `s = 1/18`, and `λ = min(1, κ)/(4·18⁶(1 + 1/√18))`.

Route. The mixed term satisfies `2b|⟨Ah, Ch⟩| ≤ (b/√(ac))(a‖Ah‖² + c‖Ch‖²)` with
`b/√(ac) = √s < 1`, giving the equivalence with `min(1, a, c) = s⁷` and `max(1, a, c) = 1`. The
hypothesis on `h` gives `‖Ah‖² + ‖Ch‖² ≥ ½ min(1, κ)‖h‖²_{H¹}`; combine with §3.1 and the upper
equivalence.

### Dependencies

§3.1 uses Mathlib only. §3.2 uses §3.1.

## Layer 4: the Langevin dynamics

The operators act on functions `f` on `E × E` (Conventions):
`S f = −α ω·∇_ω f + (α/β)Δ_ω f` (`langevinSym`), `A f = −ω·∇_x f + β⁻¹ ∇Φ·∇_ω f` (`langevinAnti`),
and `L = S − A` (`langevinOp`), so
`L f = ω·∇_x f − αω·∇_ω f − β⁻¹∇Φ·∇_ω f + (α/β)Δ_ω f`. The invariant measure is `μ_{Φ,β}`
(`langevinMeasure`, a finite measure), with velocity factor `velocityGaussian` and position factor
`gibbsMeasure`, and `f_S` is `velocityAverage`.

### 4.1 Microscopic coercivity

For `α, β > 0`, measurable `Φ`, and every compactly supported smooth `f`:
`α ∫ (f − f_S)² dμ_{Φ,β} ≤ −∫ (S f) f dμ_{Φ,β}` (`langevin_microscopic_coercivity`). ([GS16,
Proposition 3.8].)

*Needs:* Tau Ceti `TauCeti.Probability.poincareInequality_stdGaussian`;

**Checks.**
- `f(x, ω) = g(x)` independent of the velocity: `f = f_S` and `S f = 0`, so both sides are `0`.
- `d = 1`, `f(x, ω) = g(x)ω` with `g` compactly supported (not compactly supported in `ω`, but a
  limit of such functions): `f_S = 0`, `S f = −αgω`, and both sides equal `αβ⁻¹ ∫ g² dμ_Φ`, so the
  constant `α` cannot be improved.

Route. For fixed `x`, integration by parts in `ω` against `N(0, β⁻¹I)` gives
`−∫ (S f) f dN = (α/β) ∫ ‖∇_ω f‖² dN`, and the Gaussian Poincaré inequality, rescaled from the
standard Gaussian by `v ↦ β^{−1/2}v`, gives `∫ (f − f_S)² dN ≤ β⁻¹ ∫ ‖∇_ω f‖² dN`. Integrate in
`x` against `μ_Φ` (Fubini; `f` is bounded with compact support).

### 4.2 Essential self-adjointness of the Gibbs and macroscopic operators

For `Φ` of class `C¹` and every `t ≥ 0`, the functions `v − t(Δv − ∇Φ·∇v)`, over compactly
supported smooth `v` on `E`, are dense in `L²(μ_Φ)` (`gibbsGenerator_range_dense`). For `t > 0`
this says that `Δ − ∇Φ·∇`, which is symmetric and non-positive on compactly supported smooth
functions in `L²(μ_Φ)`, is essentially self-adjoint there. ([BKR, Theorem 7] for `d ≥ 2`, and
Remark 2 for `d = 1`, for densities more general than `e^{−Φ}`; the case `t = 0` is immediate and
`d ≤ 1` is also proved here.) When `e^{−Φ}` is not integrable, `μ_Φ` is the zero measure and the
statement holds trivially.

For `Φ` of class `C¹` with `e^{−Φ}` integrable and `β > 0`, the functions
`f − β⁻¹(Δ f_S − ∇Φ·∇f_S)` (of the position, `gibbsGenerator`), over compactly supported smooth
`f`, are dense in `L²(μ_{Φ,β})` (`langevin_macroscopic_dense`). On this class `PA²P` acts as
`β⁻¹(Δ − ∇Φ·∇)` on `f_S`, so this is the density hypothesis of §§1.3–1.4. ([GS16, Proposition
3.9], there for `Φ` of class `C²`; the route below uses only the first statement of this
section.)

*Needs:* Mathlib `ae_eq_zero_of_integral_contDiff_smul_eq_zero`, `MeasureTheory.Measure.tilted`,
`gradient`.

**Checks.**
- The hypothesis `t ≥ 0` cannot be dropped: for `d = 1`, `Φ(x) = x²/2` and `t = −1` the functions
  are `v + (v″ − xv′)`, and each is orthogonal in `L²(μ_Φ)` to the coordinate function `x`
  (integrate by parts twice against the Gaussian density, using `x″ − x·x′ = −x`), so they are
  not dense.
- `d = 0`: `E` is a point, `μ_Φ` is the unit mass there, `Δ − ∇Φ·∇` is `0`, and the functions are
  all of `L²(μ_Φ) = ℝ`.

Route. Write `T = Δ − ∇Φ·∇` and assume `e^{−Φ}` integrable. For `v, w` compactly supported
smooth, `∫ (Tv) w dμ_Φ = −∫ ∇v·∇w dμ_Φ`, since `div(e^{−Φ}∇v) = (Tv)e^{−Φ}`; so `T` is symmetric
and non-positive. If `g ∈ L²(μ_Φ)` is orthogonal to all compactly supported smooth `v`, then
`g` is integrable for the finite measure `μ_Φ` and the Mathlib lemma above gives `g = 0`
`μ_Φ`-almost everywhere: this is the case `t = 0`. For `d ≥ 2` and `t > 0`, apply [BKR, Theorem
7] to the density `ρ = e^{−Φ}/Z`: `√ρ` is of class `C¹`, hence locally in `H¹`, and is bounded
below by a positive constant on each ball, and `∇ρ/ρ = −∇Φ` is continuous, hence locally in
`L^γ(μ_Φ)` for every `γ > d`; the operator of that theorem is `Δ + (∇ρ/ρ)·∇ = T`. Essential
self-adjointness of the non-positive symmetric operator `T` makes the range of `I − tT` dense
for every `t > 0`. For `d = 0` see the Check. For `d = 1`, let `Φ̃(x, y) = Φ(x) + y²/2` on `ℝ²`,
so that `μ_Φ̃ = μ_Φ ⊗ N(0, 1)`, and let `g ∈ L²(μ_Φ)` be orthogonal to every `v − tTv`. Put
`G(x, y) = g(x)`. For `w` compactly supported smooth on `ℝ²`, `W(x) = ∫ w(x, y) dN(0, 1)(y)` is
compactly supported and smooth, `∫ (∂²_y w − y ∂_y w) dN(0, 1) = 0` by integration by parts, and
the `x`-part of `T̃ = Δ − ∇Φ̃·∇` commutes with the integral in `y`; so
`⟨w − tT̃w, G⟩ = ⟨W − tTW, g⟩ = 0`. The case `d = 2` gives `G = 0`, hence `g = 0`.

For the second statement: by the first with `t = β⁻¹`, `{v − β⁻¹(Δv − ∇Φ·∇v)}` over compactly
supported smooth `v` is dense in `L²(μ_Φ)`. Given `g ∈ L²(μ_{Φ,β})`, split
`g = g_S + (g − g_S)`. Approximate `g_S` by `v − β⁻¹(Δv − ∇Φ·∇v)` and take `f₁(x, ω) = v(x)φ_n(ω)`
with `φ_n` smooth cutoffs equal to `1` on the ball of radius `n`: `(f₁)_S → v` in `C²` on the
support of `v`. Approximate `g − g_S` by compactly supported smooth `f₂` with `(f₂)_S` small, by
subtracting `(f₂)_S(x)φ_n(ω)` corrections. The sum `f₁ + f₂` gives the approximation.

### 4.3 The weighted elliptic estimate

Let `Φ` be of class `C²` with `e^{−Φ}` integrable and `‖∇²Φ(x)‖ ≤ c(1 + ‖∇Φ(x)‖)` for all `x`;
let `β > 0`. Then there is `C` such that for every compactly supported smooth `v` on `E`,
`‖∇²v‖ + ‖ ‖∇Φ‖ ‖∇v‖ ‖ ≤ C ‖v − ∫ v dμ_Φ − β⁻¹(Δv − ∇Φ·∇v)‖`, norms in `L²(μ_Φ)`
(`gibbs_elliptic_estimate`). ([DMS, Proposition 5 and Lemmas 6–8]; [GS14, Lemmas 5.3–5.5,
Proposition 5.6 and Lemma 5.7]. The sources also assume a Poincaré inequality and a lower bound
on `Φ`; the identity term on the right makes both unnecessary here.)

*Needs:* Mathlib `MeasureTheory.Measure.tilted`, `gradient`;

Route. Put `u = v − ∫ v dμ_Φ` and `g = u − β⁻¹(Δu − ∇Φ·∇u)`. Testing the equation against `u`
gives `‖u‖² + β⁻¹‖∇u‖² = ⟨g, u⟩`, so `‖u‖, ‖∇u‖ ≤ C₀‖g‖`. Testing against `Δu − ∇Φ·∇u` and
using the Bochner identity `∫ (Δu − ∇Φ·∇u)² dμ_Φ = ∫ (‖∇²u‖_HS² + ⟨∇²Φ ∇u, ∇u⟩) dμ_Φ`, with the
Hilbert–Schmidt norm (it needs `Φ` of class `C²`), bounds `∫ ‖∇²u‖_HS²` by `‖g‖²` and
`∫ ‖∇²Φ‖ ‖∇u‖²`, since `⟨∇²Φ ∇u, ∇u⟩ ≥ −‖∇²Φ‖ ‖∇u‖²`. The weighted bound
`∫ ‖∇Φ‖² w² dμ_Φ ≤ C₁(‖w‖² + ‖∇w‖²)` for `w` of class `C¹` with compact support ([V, Lemma
A.18(i)]; proof: write `‖∇Φ‖²e^{−Φ} = −∇Φ·∇e^{−Φ}` and integrate by parts, which gives
`∫ ‖∇Φ‖² w² dμ_Φ = ∫ (w² ΔΦ + 2w∇Φ·∇w) dμ_Φ`, with the sign `+` where the proof in [V] prints
`−`; then use `ΔΦ ≤ d‖∇²Φ‖ ≤ dc(1 + ‖∇Φ‖) ≤ k₀ + ¼‖∇Φ‖²`, by Young's inequality, together with
`2w∇Φ·∇w ≤ ¼‖∇Φ‖²w² + 4‖∇w‖²`) applied to `w = ∂ᵢu` and summed over `i` gives
`∫ ‖∇Φ‖² ‖∇u‖² ≤ C₁(‖∇u‖² + ∫ ‖∇²u‖_HS²)`, because `Σᵢ ‖∇∂ᵢu‖² = ‖∇²u‖_HS²`. By the Hessian
bound, `∫ ‖∇²Φ‖ ‖∇u‖² ≤ c(1 + 1/(2δ))‖∇u‖² + (cδ/2) ∫ ‖∇Φ‖² ‖∇u‖²`; for `δ` small the
`‖∇²u‖_HS²`-term is absorbed into the left side of the Bochner bound, so
`‖∇²u‖ ≤ ‖ ‖∇²u‖_HS ‖ ≤ C₂‖g‖`, and then `‖ ‖∇Φ‖ ‖∇u‖ ‖ ≤ C₃‖g‖`. The constants depend on `d`, `c`
and `β` only. Each integration by parts is legitimate because `∇u = ∇v` has compact support.

### 4.4 Exponential convergence for the Langevin dynamics

The generation hypothesis (`GeneratesLangevin`) for a strongly continuous semigroup `T` on
`L²(μ_{Φ,β})`: its generator extends `L` on compactly supported smooth functions, and every element
of its graph is a graph-norm limit of such functions. That is, the closure of `L` on compactly
supported smooth functions is the generator of `T`; this is the essential m-dissipativity of the
Langevin operator, proved by Helffer and Nier [HN, Proposition 5.5] for smooth potentials and by
Conrad and Grothaus [CG, Corollary 2.3] for locally Lipschitz potentials bounded below, so it
holds for every potential allowed below; it is kept here as a hypothesis. `meanZero` is the
orthogonal complement of the constants in `L²(μ)`.

Let `Φ` be of class `C²` and bounded below with `e^{−Φ}` integrable, `μ_Φ` satisfy the Poincaré
inequality with constant `1/Λ` (`Λ > 0`), `‖∇²Φ‖ ≤ c(1 + ‖∇Φ‖)`, and `β > 0`. Then there are
`n₁, n₂, n₃ > 0` such that for every `α > 0`, every semigroup `T` satisfying the generation
hypothesis, every proof that `T` keeps the mean-zero subspace, and every `ν₁ > 1`, the restriction
of `T` to the mean-zero subspace has the growth bound
`(−((ν₁ − 1)/ν₁)·α/(n₁ + n₂α + n₃α²), ν₁)` (`langevin_hasGrowthBound`). ([GS16, Theorem 1.1]; the
constants below are our own.)

The invariance of the mean-zero subspace holds for every such `T`, and is proved in the route.
The conclusion is a growth bound on a Tau Ceti strongly continuous semigroup over a mean-zero
subspace of `L²`, the form taken as hypothesis by the outside consumer named in Scope.

*Needs:* §§1.1–1.4, 2.3, 4.1, 4.2, 4.3; Mathlib `Submodule.starProjection`,
`ProbabilityTheory.stdGaussian`, `MeasureTheory.Measure.tilted`; Tau Ceti
`TauCeti.Semigroups.StronglyContinuousSemigroup.restrict`,
`TauCeti.Semigroups.StronglyContinuousSemigroup.mem_graph_generator_restrict_iff`,
`TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound.mono_omega`,
`MeasureTheory.Measure.PoincareInequality`,
`MeasureTheory.Measure.poincareInequality_iff_forall_hasCompactSupport`;

**Checks.**
- The rate is of order `α` as `α → 0` and of order `1/α` as `α → ∞`, matching the obstruction of
  §5.1 in both limits.

Route. Work on `H₀ = meanZero(μ_{Φ,β})`. The constant `1` is in the domain of the generator with
image `0` (approximate it by cutoffs), and `∫ Lf dμ_{Φ,β} = 0` for compactly supported smooth `f`
(integration by parts), hence for the whole domain by the generation hypothesis; so `T_t` keeps
`H₀`. The restricted generator is the part of the generator in `H₀`
(`mem_graph_generator_restrict_iff`), so `D₀ = {f − ∫ f}` over compactly supported smooth `f` is a
core of it. Take `K` the functions of the position in `H₀`, `P f = f_S − ∫ f`. Verify §2.2 on `D₀`:
`PAP = 0` since `A` maps functions of `x` to functions linear in `ω`; `Λm = α` by §4.1;
`ΛM = Λ/β` from the Poincaré inequality (on compactly supported smooth functions), since
`‖APf‖² = β⁻¹‖∇_x f_S‖²`; density by §4.2; `c₁ = α/2` by §1.3 with `PAS = −α PA` on the core
(the velocity part of `S` sends `ω·∇_x f_S` to `−α ω·∇_x f_S`; [GS16, Proposition 3.11] prints
`+α` in this identity); `c₂ = c_{Φ,β}` independent of `α` by §1.3 with §4.3, since
`A²Pf = ⟨∇²f_S ω, ω⟩ − β⁻¹∇Φ·∇f_S` and `|⟨∇²f_S ω, ω⟩| ≤ ‖∇²f_S‖ ‖ω‖²`. Now
`μ = Λ/(β + Λ) < 1`; put `u = 1 + c₂` and
`q(α) = (u + α/2)(1 + (u + α/2)/(2μ)) = a₁ + a₂α + a₃α²` with `a₁ = u + u²/(2μ)`,
`a₂ = ½ + u/(2μ)`, `a₃ = 1/(8μ)`. Then `ε₀ = α/(2q(α)) < 1/2` because `q(α) > α`. Given `ν₁ > 1`
take `ε = min(ε₀, (ν₁² − 1)/(ν₁² + 1))`: §2.3 gives the constant `√((1 + ε)/(1 − ε)) ≤ ν₁` and the
rate `εμ/(2(1 + ε)) ≥ εμ/3 ≥ ((ν₁ − 1)/ν₁)·μα/(6q(α))`, using
`(ν₁² − 1)/(ν₁² + 1) ≥ (ν₁ − 1)/ν₁` and `μ/3 ≥ μα/(6q(α))`. With `nᵢ = 6aᵢ/μ` this is the stated
rate; finish by monotonicity of growth bounds in the rate.

### Dependencies

§4.1 uses Tau Ceti only. §§4.2 and 4.3 use Mathlib only. §4.4 uses §§1.1–1.4, 2.3 and 4.1–4.3.

## Layer 5: the quadratic potential

### 5.1 The rate must degenerate in the friction

Let `d = 1`, `β = 1`, `Φ(x) = |x|²/2`, and `r(α) = α/2` for `α ≤ 2`, `r(α) = α/2 − √(α²/4 − 1)`
for `α ≥ 2` (`frictionRate`). If `T` satisfies the generation hypothesis of §4.4 and its
restriction to the mean-zero subspace has the growth bound `(−ν₂, ν₁)`, then `ν₂ ≤ r(α)`
(`quadratic_rate_le_frictionRate`). Moreover `r(α) ≤ (5/2)α/(1 + α²)`, so no rate uniform in
`α` exists. (Proved here.)

*Needs:* §4.4; Tau Ceti `TauCeti.Semigroups.StronglyContinuousSemigroup.restrict`;

**Checks.**
- `r(1) = 1/2`, `r(2) = 1`, `r(5/2) = 1/2`, `r(10/3) = 1/3`; at `α = 2` the bound
  `(5/2)α/(1 + α²)` equals `1 = r(2)`.
- The `2 × 2` matrix `[[0, −1], [1, −α]]` has characteristic polynomial `λ² + αλ + 1`, whose roots
  have largest real part `−r(α)`.

Route. Here `μ_{Φ,1}` is the standard Gaussian on `ℝ²`. The coordinate functions `x` and `ω` lie in
the generator's domain with `L x = ω` and `L ω = −x − αω` (cutoff approximations converge in the
graph norm by dominated convergence with Gaussian moments). They are orthonormal in the mean-zero
subspace and span an invariant plane `V` on which `L` has the matrix `[[0, −1], [1, −α]]`. The
curve `t ↦ e^{tM}v` is a classical solution of `u' = Lu`, so it equals `T_t v` by uniqueness of
classical solutions. Hence `‖T_t‖ ≥ ‖e^{tM}‖ ≥ e^{−r(α)t}` (spectral radius at most the norm, on
the complexification), and `e^{−r(α)t} ≤ ν₁e^{−ν₂t}` for all `t` forces `ν₂ ≤ r(α)`. For the
bound: if `α ≤ 2`, `α/2 ≤ (5/2)α/(1 + α²)` is `1 + α² ≤ 5`; if `α ≥ 2`,
`r(α) = 1/(α/2 + √(α²/4 − 1)) ≤ 2/α ≤ (5/2)α/(1 + α²)`, which is `4 ≤ α²`.

### Dependencies

§5.1 uses §4.4.

## Scope and ownership

**Owned here.** The variational auxiliary operator and its bounds (Layer 1), the Lyapunov lemma and
the abstract `L²` hypocoercivity theorem with explicit constants (Layer 2), Villani's twisted-norm
inequality with explicit weights (Layer 3), the verification for the Langevin dynamics with the
rate's dependence on the friction and the essential self-adjointness of the Gibbs generator for
potentials of class `C¹` (Layer 4), and the obstruction for the quadratic potential (Layer 5).

**Hypotheses, not targets.** The essential m-dissipativity of the Langevin operator on compactly
supported smooth functions (the generation hypothesis of §4.4; Helffer–Nier, Conrad–Grothaus) is a
binder of §§4.4 and 5.1. Its proof (hypoelliptic estimates, or the perturbation argument of
Conrad and Grothaus) could be a roadmap of its own. The semigroup on `H¹` needed for Villani's
decay statement (§3.2) is likewise a hypothesis of that remark and is not verified.

**Neighbours.** MarkovProcesses treats the long-time behaviour of switched flows and of
velocity-jump PDMPs: its Layer 9 (stationary laws of martingale problems, §§9.1–9.2) and, by
coupling and Harris-type arguments, its Layer 12 (Doeblin's and Harris's theorems §12.1,
exponential ergodicity of switched flows, Wasserstein contraction, the bouncy particle sampler and
the zig-zag process, §§12.2–12.6). Those results give convergence in total variation and in
Wasserstein distance, and none concerns the Langevin diffusion; this roadmap gives convergence in
`L²` and uses none of them. MarkovProcesses plans the present topic in its "Roadmap for a
roadmap", which now points to this roadmap for the `L²` part:

> The functional-analytic study of kinetic processes and of samplers built on PDMPs (randomized
> Hamiltonian Monte Carlo, the zig-zag process, the bouncy particle sampler) would be another
> roadmap, downstream of Layers 9, 11 and 12, which prove convergence in total variation and in
> Wasserstein distance only: hypocoercivity in `L²`, convergence in relative entropy under Poincaré
> and logarithmic Sobolev inequalities and its obstructions, and the splitting schemes that
> discretize these processes, with their bias.

This roadmap is the `L²` part of that plan; it needs no section of MarkovProcesses. The Gibbs
measure is owned by MarkovDiffusionOperators (§9.1); `gibbsMeasure` is copied from it verbatim.
The Gibbs item of that section also states the essential self-adjointness of `Δ − ∇V·∇` for
smooth `V`, within its framework of an algebra of smooth functions that the operator preserves.
§4.2 states it for `Φ` of class `C¹`, which the Langevin theorem for potentials of class `C²`
needs; that framework does not reach this case, since `Δ − ∇Φ·∇` then does not map smooth
functions to smooth functions.

LangevinAndHamiltonianMonteCarlo builds the discrete-time kernels of Langevin and Hamiltonian
samplers and lists underdamped (kinetic) Langevin dynamics as out of scope. This roadmap treats
that dynamics in continuous time, in `L²` (Layers 4 and 5), and says nothing about samplers.

**Not treated here.** Entropic hypocoercivity ([V, Theorem 28]), Villani's iterated-commutator
theorem ([V, Theorem 24]), the regularization from `L²` into `H¹`, convergence in relative entropy
under logarithmic Sobolev inequalities, PDMP samplers in `L²`, and splitting schemes. No roadmap
states them.

**Downstream consumer.** The formalization of arXiv 2605.10507 in google-deepmind/formal-papers-2026
(Apache-2.0, commit 704d409a167f1834d9c4b31e8c03bba27373ed83), file
`FluctuationFormulas/EinsteinAndCLR.lean`, declaration `einsteinFormula_limit`, takes as hypotheses
`(T₀ : TauCeti.Semigroups.StronglyContinuousSemigroup (zeroMeanL2 π))` and
`(hb : T₀.HasGrowthBound (-κ) C)`. The conclusion of §4.4 has this form, with `π = μ_{Φ,β}`,
`κ = ν₂`, `C = ν₁`, once its mean-zero subspace `zeroMeanL2 π` (from PaperLib, not in the pinned
libraries) is identified with `meanZero`: PaperLib's `zeroMeanL2_eq_orthogonal_span_one` gives the
equality of the two subspaces, and the semigroup is then transported along it.

**Prior formalization.** The following are credited and are not dependencies; none proves the
unbounded auxiliary-operator theorem or `L²` hypocoercivity for the Langevin dynamics.
- google-deepmind/formal-papers (PaperLib, Apache-2.0, commit
  6fbdced1be1cb1154052f19f5ca64052e32dc819): `Analysis/Semigroups/Hypocoercivity.lean` and
  `Analysis/Semigroups/HypocoercivityShortTime.lean`, hypocoercivity for bounded operators on a
  Hilbert space; `Analysis/Semigroups/LogarithmicNorm.lean`, the case `M = I` of §2.1 (a growth
  bound with constant `1` is equivalent to `⟨x, Lx⟩ ≤ ω‖x‖²`).
- google-deepmind/formal-papers-2018 (commit 50bbdd6a664477fda99ab454706c2f2d338da42b), arXiv
  1812.07186, `SemigroupStability.lean`: the Lyapunov criterion on a Tau Ceti semigroup with
  dissipation bounded by `−γ‖x‖²`, giving the rate `γ/(2b)`. It is the case of §2.1 in which the
  right side is a multiple of `‖x‖²`; from the hypothesis of §2.1 it gives directly only the rate
  `λa/b`, and the rate `λ` after applying it to the shifted semigroups `e^{(λ−δ)t}T_t` and letting
  `δ → 0`.
- google-deepmind/formal-papers-2022, arXiv 2204.13033: the hypocoercivity index for matrices.
- google-deepmind/formal-papers-2023, arXiv 2310.19758, and formal-papers-2026, arXiv 2605.30197
  (commit 704d409a167f1834d9c4b31e8c03bba27373ed83): the finite-dimensional and bounded cases.
- zhuanxv-G/MolecularDynamicsFormalization (commit 489c232991ed09a54c7f9f4572e7dd02e6908060):
  Langevin dynamics with a periodic potential, transition kernels and Harris-type bounds in the
  supremum norm; no hypocoercivity.

**Topic.** `math.FA`: the rigorous sources of the abstract theorem and of the Langevin verification,
[GS14] and [GS16], are filed under math.FA, and the roadmap's objects are operators and semigroups
on Hilbert spaces; [DMS] and [V] are math.AP.

## Exact supplier contracts

### From Mathlib

- `LinearPMap`, `LinearPMap.IsClosed`, `LinearPMap.graph`, `LinearPMap.adjoint`,
  `LinearPMap.HasCore` (Mathlib/Analysis/InnerProductSpace/LinearPMap.lean and
  Mathlib/LinearAlgebra/LinearPMap.lean, Mathlib/Topology/Algebra/Module/LinearPMap.lean): closed
  and densely defined operators, adjoints and cores (§§1.1, 2.2).
- `InnerProductSpace.toDual` (Mathlib/Analysis/InnerProductSpace/Dual.lean): the Riesz
  representation, used on the graph space (§1.1).
- `Submodule.starProjection` (Mathlib/Analysis/InnerProductSpace/Projection): the orthogonal
  projection onto a closed subspace with `HasOrthogonalProjection` (§§1.2–2.3, 4.4).
- `ProbabilityTheory.stdGaussian` (Mathlib/Probability/Distributions/Gaussian): the standard
  Gaussian on a finite-dimensional inner product space, a probability measure (§§4.1, 4.4).
- `MeasureTheory.Measure.tilted` (Mathlib/MeasureTheory/Measure/Tilted.lean): `μ.tilted f` has
  density `e^{f}/∫e^{f}` and is zero or a probability measure (§4.4, through `gibbsMeasure`).
- `MeasureTheory.Lp`, `MeasureTheory.Lp.const`, `gradient`, `EuclideanSpace.single` (§§4.1–4.4).
- `ae_eq_zero_of_integral_contDiff_smul_eq_zero`
  (Mathlib/Analysis/Distribution/AEEqOfIntegralContDiff.lean): a locally integrable function on a
  finite-dimensional space whose products with all compactly supported smooth functions have
  integral `0` vanishes almost everywhere, for any measure (§4.2).

### From Tau Ceti

- `TauCeti.Semigroups.StronglyContinuousSemigroup` with `generator` and `realOperator`
  (TauCeti/Analysis/Semigroups): the semigroup and its generator, a `LinearPMap` (§§2.1–2.3, 4.4).
- `TauCeti.Semigroups.StronglyContinuousSemigroup.HasGrowthBound` and its lemma `mono_omega`
  (TauCeti/Analysis/Semigroups/GrowthBound.lean): `1 ≤ M` and `‖T_t‖ ≤ M e^{ωt}` for `t ≥ 0`
  (§§2.1, 2.3, 4.4, 5.1).
- `TauCeti.Semigroups.StronglyContinuousSemigroup.restrict`
  (TauCeti/Analysis/Semigroups/Restrict.lean): the restriction to a closed invariant subspace,
  given the invariance proof, and `mem_graph_generator_restrict_iff`: its generator is the part of
  the generator in the subspace (§§4.4, 5.1).
- `TauCeti.Semigroups.StronglyContinuousSemigroup.realOperator_hasDerivWithinAt`
  (TauCeti/Analysis/Semigroups/Generator/OrbitDerivative.lean): orbits of domain vectors are
  differentiable on `[0, ∞)` with derivative given by the generator (§2.1).
- `LinearPMap.adjointComp` (TauCeti/Analysis/InnerProductSpace/LinearPMap/AdjointComp.lean): the
  operator `T†T` of a closed densely defined `T`, self-adjoint (§1.1).
- `MeasureTheory.Measure.PoincareInequality` and
  `MeasureTheory.Measure.poincareInequality_iff_forall_hasCompactSupport`
  (TauCeti/Probability/Concentration/Poincare): `Var_μ(f) ≤ C ∫ ‖∇f‖² dμ` for smooth `f` with `f`,
  `‖∇f‖` in `L²(μ)`, equivalently for compactly supported smooth `f` (§4.4).
- `TauCeti.Probability.poincareInequality_stdGaussian`
  (TauCeti/Probability/Concentration/Poincare/Gaussian/Basic.lean): the standard Gaussian satisfies
  the Poincaré inequality with constant `1` (§4.1).

### From TauCetiRoadmap.MarkovDiffusionOperators

- §9.1, Gibbs item: the Gibbs measure `μ_V = e^{−V} dx / Z`. Its definition `gibbsMeasure` is
  copied verbatim (Layer 4).

## References

- [BKR] V. I. Bogachev, N. V. Krylov and M. Röckner, *Elliptic regularity and essential
  self-adjointness of Dirichlet operators on ℝⁿ*, Ann. Scuola Norm. Sup. Pisa Cl. Sci. (4) 24
  (1997), 451–461; [Numdam](http://www.numdam.org/item/ASNSP_1997_4_24_3_451_0/).
- [CG] F. Conrad and M. Grothaus, *Construction, ergodicity and rate of convergence of N-particle
  Langevin dynamics with singular potentials*, J. Evol. Equ. 10 (2010), 623–662. Cited through
  [GS16, Theorem 3.5], which quotes its Corollary 2.3.
- [DMS] J. Dolbeault, C. Mouhot and C. Schmeiser, *Hypocoercivity for linear kinetic equations
  conserving mass*, Trans. Amer. Math. Soc. 367 (2015), 3807–3828;
  [arXiv:1005.1495v1](https://arxiv.org/abs/1005.1495v1).
- [GS14] M. Grothaus and P. Stilgenbauer, *Hypocoercivity for Kolmogorov backward evolution
  equations and applications*, J. Funct. Anal. 267 (2014), 3515–3556;
  [arXiv:1207.5447v1](https://arxiv.org/abs/1207.5447v1).
- [GS16] M. Grothaus and P. Stilgenbauer, *Hilbert space hypocoercivity for the Langevin dynamics
  revisited*, Methods Funct. Anal. Topology 22 (2016), 152–168;
  [arXiv:1608.07889v1](https://arxiv.org/abs/1608.07889v1).
- [HN] B. Helffer and F. Nier, *Hypoelliptic estimates and spectral theory for Fokker–Planck
  operators and Witten Laplacians*, Lecture Notes in Math. 1862, Springer, 2005. Cited through
  [GS16, §3], which quotes its Proposition 5.5.
- [V] C. Villani, *Hypocoercivity*, Mem. Amer. Math. Soc. 202 (2009), no. 950;
  [arXiv:math/0609050v1](https://arxiv.org/abs/math/0609050v1).
