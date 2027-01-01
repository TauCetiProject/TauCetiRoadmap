# Roadmap: Quasiconformal deformations of rational maps

**Summary.** A rational map `f` of the Riemann sphere can be deformed by changing the complex
structure of the sphere in a way that `f` respects: a measurable Beltrami coefficient `μ` with
`f^*μ = μ` gives, through the solution of the Beltrami equation, a new rational map of the same
degree that is quasiconformally conjugate to `f`. The rational maps of degree `d` depend on
only `2d + 1` complex parameters, so a rational map cannot carry too many independent invariant
coefficients. This roadmap develops that principle and the theorems proved by it.

The headline theorems are these. Throughout, `f` is a rational map of degree `d ≥ 2`.

- **Deformations.** For an invariant Beltrami coefficient `μ` of norm less than 1, the
  conjugate `f_μ = φ_μ ∘ f ∘ φ_μ⁻¹` of `f` by the normalized solution `φ_μ` of the Beltrami
  equation is a rational map of degree `d`, and `t ↦ f_{tμ}` is a holomorphic family whose
  derivative at `t = 0` is `v ∘ f − f′ · v`, where `v` is the normalized solution of
  `∂̄v = μ`.
- **The dimension bound.** If `V` is a complex vector space of coefficients `μ ∈ L^∞(ℂ)`
  invariant under `f` (`f^*μ = μ`), of dimension greater than `2d − 2`, then some nonzero
  `μ ∈ V` is infinitesimally trivial: `∂̄v = μ` has a continuous solution `v` on the sphere with
  `v ∘ f = f′ · v`, and such a `v` vanishes at every point of the Julia set.
- **Straightening.** A polynomial-like map of degree `d` is hybrid equivalent to a polynomial
  of degree `d`, and when its filled Julia set is connected that polynomial is unique up to
  conjugation by an affine map (Douady and Hubbard).
- **No wandering components.** Every component of the Fatou set of `f` is eventually periodic
  (Sullivan).
- **Herman rings.** `f` has at most `2d − 2` cycles of Herman rings.
- **The structure of the Fatou set.** `f` has finitely many periodic Fatou components, in at
  most `8d − 8` cycles; every Fatou component is mapped by some iterate of `f` onto a periodic
  one; and every periodic component is an attracting basin, a superattracting basin, a
  parabolic basin, a Siegel disc or a Herman ring.

The [FatouComponentsOfRationalMaps](../FatouComponentsOfRationalMaps/README.md) roadmap
supplies everything about Fatou components that is proved without quasiconformal maps, in
particular Baker's lemma on wandering components and the classification of periodic
components. The [PlanarQuasiconformalMaps](../PlanarQuasiconformalMaps/README.md) roadmap
supplies pullbacks of Beltrami coefficients, the normalized solutions `φ_μ` on the sphere with
their dependence on parameters, the conjugation of a quasiregular map with an invariant
coefficient to a rational map, the solution operator of `∂̄v = μ`, and the gluing theorems.
The [ArithmeticDynamics](../ArithmeticDynamics/README.md) roadmap supplies the Fatou and Julia
sets, the density of repelling periodic points in the Julia set, and quadratic-like maps, of
which the polynomial-like maps here are the generalization to every degree.

Layer 1 is the linear algebra of infinitesimal deformations: the space of holomorphic vector
fields along `f`, the coboundary of a vector field, and the vanishing of trivial deformations
on the Julia set. Layer 2 treats invariant Beltrami coefficients, their construction by
spreading along grand orbits, and the dimension bound. Layer 3 integrates invariant
coefficients to quasiconformal deformations. Layer 4 is the theory of polynomial-like maps and
the straightening theorem. Layer 5 proves Sullivan's theorem, bounds the number of Herman
rings and assembles the structure theorem.

## Conventions

- **Rational maps.** As in FatouComponentsOfRationalMaps: the sphere is Mathlib's
  `OnePoint ℂ` with Tau Ceti's complex structure, a rational map is a holomorphic map
  `f : OnePoint ℂ → OnePoint ℂ`, its degree is `TauCeti.RiemannSurface.degree f`, and
  `F(f)`, `J(f)` are its Fatou and Julia sets (`fatouSet`, `juliaSet`; ArithmeticDynamics
  §2.18 for the uniformity `uniformSpaceOfCompactR1`). Fatou components (`IsFatouComponent`),
  periodic, eventually periodic and wandering components are those of ArithmeticDynamics
  §2.28a. A rational map of degree `d ≥ 1` is written `f = P/Q` with `P, Q ∈ ℂ[X]` coprime and
  `max(deg P, deg Q) = d` (FatouComponentsOfRationalMaps §0.1); the pair is unique up to a
  common nonzero scalar. `f′` is the derivative of `P/Q` on `ℂ ∖ f⁻¹(∞)`.
- **Beltrami coefficients and pullbacks.** As in PlanarQuasiconformalMaps: a Beltrami
  coefficient on the sphere is a class of measurable `μ : ℂ → ℂ` with `‖μ‖_∞ < 1`
  (`IsBeltramiCoefficientOn`); a quasiconformal map with complex dilatation `μ` is an injective
  continuous map with locally square integrable weak derivative solving `f_z̄ = μ f_z`
  (`IsQuasiconformalOn`, through `SolvesBeltramiOn`; TeichmullerGeometry §7.4); and for a
  rational map `f` that is not constant, `(f^*μ)(z) = μ(f(z)) · conj(f′(z))/f′(z)` for
  `z ∈ ℂ` with `f(z) ≠ ∞` and `f′(z) ≠ 0` (`pullbackCoefficient`; PlanarQuasiconformalMaps
  §4.1). The same formula defines `f^*μ` for every `μ ∈ L^∞(ℂ)`, and `f^*` is a complex linear
  isometric embedding of `L^∞(ℂ)` into itself. Here `conj(w)`, also written `w̄`, is the
  complex conjugate of `w`.
- **Vector fields.** A *vector field* on an open `Ω ⊆ ℂ` is a function `v : Ω → ℂ`, standing
  for `v(z) ∂/∂z`. Under a holomorphic change of coordinate `w = A(z)` it becomes
  `(A_*v)(w) = A′(z) v(z)`; in the coordinate `w = 1/z` at `∞` it is `−w² v(1/w)`. A vector
  field on `ℂ` is *continuous on the sphere* when it is continuous and `−w² v(1/w)` extends
  continuously to `w = 0`; it *vanishes* at a point of the sphere when its expression in a
  chart at that point does. `𝔰` is the three-dimensional space of polynomials of degree at most
  2, the holomorphic vector fields on the sphere. `v_μ` is the normalized solution of
  `∂̄v = μ` of PlanarQuasiconformalMaps §5.1 (`qcVectorField μ`), and `φ_μ` is the normalized
  solution of the Beltrami equation of PlanarQuasiconformalMaps §3.2.
- **Topological discs.** A *topological disc* (`IsTopologicalDisc`) is an open subset of `ℂ`
  homeomorphic to the open unit disc, as in ArithmeticDynamics §2.28b.
- **Homes.** `TauCeti/Dynamics/RationalMap/Deformation/` for Layers 1 to 3,
  `TauCeti/Dynamics/Holomorphic/PolynomialLike/` for Layer 4 and
  `TauCeti/Dynamics/RationalMap/FatouComponent/` for Layer 5.

## Layer 1: infinitesimal deformations

### 1.1 Holomorphic vector fields along a rational map

Let `f = P/Q` be a rational map of degree `d ≥ 1`. Define

    T_f = { N/Q² : N ∈ ℂ[X], deg N ≤ 2d } ⊆ RatFunc ℂ,

a complex vector space that does not depend on the choice of the coprime pair. Its elements are
regarded as functions on `ℂ ∖ f⁻¹(∞)`. Prove (McMullen, *Riemann Surfaces, Dynamics and
Geometry*, §5.10):

- `dim T_f = 2d + 1`.
- **Characterization.** A function `w` holomorphic on `ℂ ∖ f⁻¹(∞)` is the restriction of an
  element of `T_f` if and only if the following hold: for each `z₀ ∈ ℂ` with `f(z₀) = ∞` the
  function `w/f²` is bounded near `z₀`; and near `z = ∞` the function `w(z)` is bounded if
  `f(∞) ≠ ∞`, and `w/f²` is bounded if `f(∞) = ∞`. In words: `w(z) ∂/∂w` at the point
  `f(z)` is a holomorphic section of the pullback of the tangent bundle of the sphere by `f`,
  a line bundle of degree `2d`.
- **Families.** Let `D ⊆ ℂ` be open with `0 ∈ D`, and `P_t, Q_t ∈ ℂ[X]` polynomials of degree
  at most `d` whose coefficients are holomorphic in `t ∈ D`, with `P_0 = P`, `Q_0 = Q`. Then
  `∂/∂t (P_t(z)/Q_t(z))` at `t = 0` is the element `(Ṗ Q − P Q̇)/Q²` of `T_f`, where the dot
  is the derivative of the coefficients at `0`; and every element of `T_f` arises in this way.
- **Möbius changes of coordinates.** For Möbius maps `A`, `B` and `g = B ∘ f ∘ A⁻¹`, the map
  `w ↦ (B′ ∘ f ∘ A⁻¹) · (w ∘ A⁻¹)` is a linear isomorphism `T_f → T_g`.

*Needs:* FatouComponentsOfRationalMaps §0.1; Mathlib `RatFunc`, `Polynomial.degreeLT`,
`IsCoprime`.

**Checks.**

- `f(z) = z²`, `P = X²`, `Q = 1`: `T_f` is the space of polynomials of degree at most 4, of
  dimension `5 = 2d + 1`.
- `f(z) = 1/z²`, `P = 1`, `Q = X²`: `T_f = {N/X⁴ : deg N ≤ 4}`. The element `1/X⁴` is
  `w/f² = 1` near the pole `0`, bounded as required; `1/X⁵` is not in `T_f`.
- For `f = z^d` the derivative of the family `z^d + t` is the constant `1 ∈ T_f`, and the
  derivative of `z^d/(1 + t z^d)` is `−z^(2d)`, of the largest degree allowed.
- For a non-coprime pair the space is too large: with `P = X`, `Q = X` (the identity, `d = 1`)
  the formula would give `{N/X² : deg N ≤ 2}`, of the right dimension but containing `1/X²`,
  which is not a holomorphic vector field along the identity.

### 1.2 The coboundary of a vector field

For a rational map `f` of degree `d ≥ 1` and a function `v : ℂ → ℂ` define the
**coboundary** (`coboundary`)

    (δ_f v)(z) = v(f(z)) − f′(z) v(z)      for z ∈ ℂ with f(z) ≠ ∞.

Prove (McMullen, §5.10, where the opposite sign is used):

- **Cocycle rule.** `δ_{g ∘ f} v = (δ_g v) ∘ f + (g′ ∘ f) · δ_f v` where all terms are defined.
  Hence `δ_f v = 0` implies `δ_{f^[n]} v = 0` for every `n`.
- **Holomorphic fields.** For `a ∈ 𝔰`, `δ_f a ∈ T_f`.
- **Conjugation.** If `φ_t`, `t` in a neighbourhood of `0` in `ℂ`, are maps of `ℂ` to itself
  with `φ_0 = id` and `φ_t(z) = z + t v(z) + o(t)` locally uniformly in `z`, and `g_t` are
  holomorphic maps with `g_t ∘ φ_t = φ_t ∘ f` near a point `z₀ ∈ ℂ` with `f(z₀) ≠ ∞`, jointly
  holomorphic in `(t, z)`, then `∂/∂t g_t(z₀)` at `t = 0` is `(δ_f v)(z₀)`.
- **Möbius naturality.** For a Möbius map `A` and `g = A ∘ f ∘ A⁻¹`,
  `δ_g(A_*v) = (A′ ∘ f ∘ A⁻¹) · ((δ_f v) ∘ A⁻¹)`: the coboundary corresponds under the
  isomorphism `T_f → T_g` of §1.1.
- **Continuous fields.** If `v` is continuous on the sphere, then `δ_f v` is a continuous
  section along `f` on the whole sphere: near a pole `z₀ ∈ ℂ` of `f`, the function
  `−(δ_f v)/f²`, which is the coboundary computed in the chart `1/w` of the target, extends
  continuously to `z₀`, and likewise at `z = ∞` in the chart `1/z` of the source.

*Needs:* §1.1; FatouComponentsOfRationalMaps §0.1; Mathlib `deriv`, `HasDerivAt.comp`.

**Checks.**

- `f(z) = z²`, `v = 1`: `δ_f v = 1 − 2z`. `v = z`: `δ_f v = z² − 2z · z = −z²`. `v = z²`:
  `δ_f v = z⁴ − 2z³`. All three lie in `T_f`, the polynomials of degree at most 4.
- `f(z) = z²` and `φ_t(z) = z + t` (so `v = 1`): `g_t(z) = (z − t)² + t`, with derivative
  `1 − 2z` at `t = 0`, equal to `δ_f v`.
- `f(z) = 2z` and `v(z) = z`: `δ_f v = 2z − 2z = 0`. The field `z ∂/∂z` generates the
  dilations, which commute with `f`. This `f` has degree 1.

### 1.3 Trivial deformations vanish on the Julia set

Let `f` be a rational map of degree `d ≥ 2`. Prove (McMullen, Proposition 5.31 and Corollary
5.32):

- If `v : ℂ → ℂ` is continuous with `δ_f v = 0` on `ℂ ∖ f⁻¹(∞)`, then `v` vanishes at every
  point of `J(f) ∩ ℂ` (`apply_eq_zero_of_mem_juliaSet`). If `v` is moreover continuous on the
  sphere, it vanishes at every point of `J(f)`.
- If `a ∈ 𝔰` and `δ_f a = 0`, then `a = 0` (`eq_zero_of_coboundary_eq_zero`). Hence
  `δ_f : 𝔰 → T_f` is injective and `dim T_f / δ_f(𝔰) = 2d − 2`.

Route: let `z₀ ∈ ℂ` be a repelling periodic point of period `n` whose orbit avoids `∞`. By the
cocycle rule `v(z₀) = v(f^[n](z₀)) = (f^[n])′(z₀) v(z₀)`, and the multiplier is not `1`, so `v(z₀) =
0`. At most one cycle contains `∞`. The repelling periodic points are dense in `J(f)`
(ArithmeticDynamics §2.35) and `J(f)` is perfect (ArithmeticDynamics §2.47), so those with orbit in
`ℂ` are dense in `J(f)`. At the points of `J(f) ∩ ℂ` the continuity of `v` on `ℂ` then gives
`v = 0`; at `∞`, when `∞ ∈ J(f)`, the continuous extension of `−w² v(1/w)` to `w = 0` vanishes
there for the same reason. The second item follows because `J(f)` is infinite and a nonzero
polynomial of degree at most 2 has at most two zeros.

*Needs:* §§1.1, 1.2; ArithmeticDynamics §§2.14, 2.23a, 2.35, 2.47.

**Checks.**

- For `f(z) = z²` and `v = c z`, `δ_f v = c z² − 2z · c z = −c z² ≠ 0` unless `c = 0`: the
  rotations `z ↦ e^{iθ} z` do not commute with `z²`, apart from the identity.
- The statement fails in degree 1: for `f(z) = 2z`, `v = z` has `δ_f v = 0` and is not zero.
  The Julia set of `2z` is not infinite, and the density of repelling points is a statement
  about degree at least 2.
- For `f(z) = z²` and `v(z) = z log|z|²`, `v(f(z)) = z² log|z|⁴ = 2 z² log|z|²` and
  `f′(z) v(z) = 2z² log|z|²`, so `δ_f v = 0`; and `v` vanishes on the unit circle, the Julia
  set. This `v` is the normalized solution of `∂̄v = z/z̄`
  (PlanarQuasiconformalMaps §5.1).

### Dependencies

Layer 1 uses FatouComponentsOfRationalMaps §0.1 and ArithmeticDynamics §§2.14, 2.23a, 2.35,
2.47.

## Layer 2: invariant Beltrami coefficients

Throughout this layer `f` is a rational map of degree `d ≥ 2`.

### 2.1 The space of invariant coefficients

Define

    M(f) = { μ ∈ L^∞(ℂ) : f^*μ = μ almost everywhere },

a closed complex linear subspace of `L^∞(ℂ)`; its elements of norm less than 1 are the
**invariant Beltrami coefficients** of `f`. Prove (McMullen, §5.10; McMullen and Sullivan,
*Quasiconformal homeomorphisms and dynamics III*, §§2 and 6):

- `M(f) ⊆ M(f^[n])` for every `n ≥ 1`.
- If `E ⊆ OnePoint ℂ` is measurable with `f⁻¹(E) = E` up to null sets and `μ ∈ M(f)`, then
  `μ · 1_E ∈ M(f)`. In particular the restrictions of `μ` to the Fatou set and to the Julia
  set are invariant.
- For a Möbius map `A`, `μ ↦ (A⁻¹)^*μ` is a linear isometry of `M(f)` onto
  `M(A ∘ f ∘ A⁻¹)`.
- For a quasiconformal homeomorphism `φ` of the sphere such that `g = φ ∘ f ∘ φ⁻¹` is a
  rational map, the pushforward `φ_*` of PlanarQuasiconformalMaps §4.1 maps the invariant
  Beltrami coefficients of `f` bijectively onto those of `g`.

*Needs:* PlanarQuasiconformalMaps §4.1; Mathlib `MeasureTheory.Lp`.

**Checks.**

- `f(z) = z²`: `μ(z) = c · z/z̄` is invariant for every constant `c`, since
  `μ(z²) · conj(2z)/(2z) = c (z²/z̄²)(z̄/z) = c z/z̄`.
- `f(z) = z²`: a nonzero constant `μ = c` is not invariant, since `f^*μ = c z̄/z`.
- `M(f)` is a complex vector space, but `f^*` is not linear over functions: `f^*(hμ) =
  (h ∘ f) f^*μ`. So `μ · 1_E` is invariant only for invariant `E`.

### 2.2 Spreading a coefficient along a grand orbit

Let `W ⊆ OnePoint ℂ` be open and `ν ∈ L^∞(W ∩ ℂ)`. Suppose one of the following.

- **(W) Wandering.** `f^[n]` is injective on `W` for every `n ≥ 0`, and
  `f^[m](W) ∩ f^[n](W) = ∅` for `m ≠ n`.
- **(P) Periodic.** There is `p ≥ 1` with `f^[p](W) = W`; the sets `W, f(W), …, f^[p−1](W)` are
  pairwise disjoint; `f^[p]` is injective on `W`; and `(f^[p])^*ν = ν` almost everywhere on
  `W`.

Prove (McMullen, §5.10; Zakeri, *Sullivan's proof of Fatou's no wandering domain conjecture*,
§3): there is exactly one `ν̂ ∈ M(f)` that equals `ν` almost everywhere on `W` and vanishes
almost everywhere outside the grand orbit
`GO(W) = {z : f^[m](z) ∈ f^[n](W) for some m, n ≥ 0}`. Moreover `‖ν̂‖_∞ = ‖ν‖_∞`, and
`ν ↦ ν̂` is complex linear.

Construction: on `f^[n](W)` put `ν_n = ((f^[n]|_W)⁻¹)^*ν`, the pushforward by the injective
holomorphic map `f^[n]|_W`; at a point `z` with `f^[m](z) ∈ f^[n](W)` put
`ν̂(z) = ((f^[m])^*ν_n)(z)`. Two descriptions of the same point give the same value: if
`f^[m](z) = f^[n](x)` and `f^[m′](z) = f^[n′](x′)` with `x, x′ ∈ W`, then
`f^[n + m′](x) = f^[n′ + m](x′)`; in case (W) this forces `n + m′ = n′ + m` and `x = x′`, and
in case (P) the two values agree because `ν` is invariant under `f^[p]`; then functoriality of
the pullback (PlanarQuasiconformalMaps §4.1) gives the equality. The critical points of the
iterates of `f` form a countable set, which is null.

*Needs:* §2.1; PlanarQuasiconformalMaps §4.1; FatouComponentsOfRationalMaps §§4.1, 5.1.

**Checks.**

- Near an attracting fixed point with multiplier `λ ≠ 0` and Koenigs coordinate `φ`
  (FatouComponentsOfRationalMaps §4.1), the annulus `W = {|λ| r < |φ| < r}`, `r` small,
  satisfies (W): `f` is `w ↦ λ w` in the coordinate, injective, and the images
  `{|λ|^(n+1) r < |φ| < |λ|ⁿ r}` are pairwise disjoint. Every element of `L^∞(W)` spreads to an
  invariant coefficient supported in the basin, so `M(f)` has infinite dimension.
- For `f(z) = z²` the sector `W = {1 < |z| < 2, 0 < arg z < 1/2}` does not satisfy (W):
  `f^[n]` multiplies angles by `2ⁿ` and is injective on `W` only for `n ≤ 3`.
- Case (P) applies to Siegel discs and Herman rings with `p` the least period, on which
  `f^[p]` is injective (FatouComponentsOfRationalMaps §5.1); it does not apply to basins, on
  which `f^[p]` is not injective.
- If `ν` is not `f^[p]`-invariant in case (P), no invariant extension exists: `ν̂` would be
  `f^[p]`-invariant on `W`.

### 2.3 The deformation map and the dimension bound

For `μ ∈ M(f)` define `D_f(μ) = δ_f(v_μ)`, with `v_μ` the normalized solution of `∂̄v = μ`
(PlanarQuasiconformalMaps §5.1). Prove (McMullen, §5.10):

- **Holomorphy.** For `μ ∈ M(f)`, `D_f(μ)` is the restriction to `ℂ ∖ f⁻¹(∞)` of an element of
  `T_f`. The map `D_f : M(f) → T_f` is complex linear.
- More generally, for a vector field `v` continuous on the sphere with `∂̄v = μ ∈ L^∞(ℂ)`
  weakly, `δ_f v ∈ T_f` if and only if `μ ∈ M(f)`.
- **Dimension bound.** If `V ⊆ M(f)` is a complex linear subspace with `dim V > 2d − 2`, there
  are a nonzero `μ ∈ V` and `a ∈ 𝔰` with `D_f(μ) = δ_f(a)`. For such a pair the vector field
  `v = v_μ − a` is continuous on the sphere, satisfies `∂̄v = μ` weakly and `δ_f v = 0`, and
  vanishes at every point of `J(f)`. The first sentence is equivalent to the following
  (`exists_trivial_combination`): for any `n > 2d − 2` elements `μ_1, …, μ_n` of `M(f)` there
  are scalars `(c_1, …, c_n) ≠ 0` and `a ∈ 𝔰` with `δ_f(v_μ − a) = 0` for `μ = ∑ c_i μ_i`.

Route for holomorphy. Let `v` be continuous on the sphere with `∂̄v = μ` weakly; `v_μ` is such
a field, with weak derivatives locally in every `L^p`, `p < ∞` (PlanarQuasiconformalMaps §5.1).
Put `u = δ_f v`, continuous on `ℂ ∖ f⁻¹(∞)`, and let `Z ⊆ ℂ` be the finite set of poles and
critical points of `f`. Near a point of `ℂ ∖ Z` the map `f` is conformal, so the change of
variable of PlanarQuasiconformalMaps §5.1 gives `∂̄(v ∘ f) = (μ ∘ f) · conj(f′)` weakly, and
`∂̄u = (μ ∘ f) · conj(f′) − f′ μ = f′ · (f^*μ − μ)`. Since `f′ ≠ 0` off `Z`, this vanishes
almost everywhere exactly when `μ ∈ M(f)`. If it does, `u` is holomorphic on `ℂ ∖ Z` by Weyl's
lemma; it is continuous at the critical points, and its expressions `−u/f²` at the poles and
in the chart `1/z` at `∞` are continuous (§1.2), so all these singularities are removable and
the characterization of §1.1 applies. Conversely, if `u` is holomorphic then `∂̄u = 0` and
`f^*μ = μ` almost everywhere. Route for the bound: the linear map `V × 𝔰 → T_f`,
`(μ, a) ↦ D_f(μ) − δ_f(a)`, has a source of dimension greater than `2d + 1 = dim T_f`, so it
has a nonzero kernel element `(μ, a)`; `μ = 0` would give `δ_f a = 0` and `a = 0` (§1.3). The
field `v_μ − a` is continuous on the sphere because `v_μ` is and `a` is a polynomial of degree
at most 2. Vanishing on `J(f)` is §1.3; it uses only the continuity of `v` and the density of
repelling points, so it holds whatever the measure of `J(f)`.

The deformation map is defined without solving the Beltrami equation: `v_μ` is the explicit
integral of PlanarQuasiconformalMaps §5.1, and this section and Layer 5 use neither the
measurable Riemann mapping theorem nor the maps `φ_μ`. That `D_f(μ)` is the derivative at
`t = 0` of the holomorphic family `t ↦ f_{tμ}` of deformed maps is §3.2, which uses the
holomorphic dependence of `φ_{tμ}` on `t` (PlanarQuasiconformalMaps §3.4, on
TeichmullerGeometry §7.4) and the first variation `φ_{tμ} = id + t v_μ + O(t²)`
(PlanarQuasiconformalMaps §5.2).

*Needs:* §§1.1, 1.2, 1.3, 2.1; PlanarQuasiconformalMaps §5.1; Tau Ceti
`TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`; Mathlib
`LinearMap.ker_ne_bot_of_finrank_lt`,
`Complex.differentiableOn_compl_singleton_and_continuousAt_iff`.

**Checks.**

- `f(z) = z²`, `μ = z/z̄`: `v_μ(z) = z log|z|²` and `D_f(μ) = 0` (Check of §1.3). The
  one-dimensional space `V = ℂ μ` already contains an infinitesimally trivial coefficient, in
  agreement with the fact that every quasiconformal deformation of `z²` is conjugate to `z²`;
  the bound `2d − 2 = 2` is an upper bound for subspaces without trivial elements, not a count.
- `f(z) = z²` and the non-invariant `μ = 1_𝔻`: `v_μ = z̄ − z` on the disc, and
  `δ_f v_μ = z̄² − z² − 2z(z̄ − z) = (z̄ − z)²` there, which is not holomorphic, as the second
  item predicts.
- In the dimension bound `v_μ` itself need not vanish on the Julia set: the correction
  `a ∈ 𝔰` is part of the statement. For `g(z) = (z − 2)² + 2`, the conjugate of `z²` by
  `z ↦ z + 2`, the coefficient `μ(z) = (z − 2)/conj(z − 2)` is invariant, and the field
  with `∂̄v = μ` and `δ_g v = 0` is `(z − 2) log|z − 2|²`; it vanishes on the Julia set
  `|z − 2| = 1` and takes the value `−2 log 4` at `0`, so it is not `v_μ`.

### Dependencies

Layer 2 uses Layer 1 and PlanarQuasiconformalMaps §§4.1, 5.1.

## Layer 3: quasiconformal deformations

Throughout this layer `f` is a rational map of degree `d ≥ 2`.

### 3.1 The deformed map

For an invariant Beltrami coefficient `μ` of `f` (so `‖μ‖_∞ < 1`) define

    f_μ = φ_μ ∘ f ∘ φ_μ⁻¹ : OnePoint ℂ → OnePoint ℂ.

Prove (McMullen, §5.10; McMullen and Sullivan, §§2 and 6; Sullivan, *Quasiconformal
homeomorphisms and dynamics I*):

- `f_μ` is a rational map of degree `d`.
- **Converse.** If `φ` is a quasiconformal homeomorphism of the sphere and `φ ∘ f ∘ φ⁻¹` is
  holomorphic, then `μ_φ` is an invariant Beltrami coefficient of `f`, and
  `φ ∘ f ∘ φ⁻¹ = A ∘ f_{μ_φ} ∘ A⁻¹` for the Möbius map `A = φ ∘ φ_{μ_φ}⁻¹`.
- **Transport of the dynamics.** `φ_μ(F(f)) = F(f_μ)` and `φ_μ(J(f)) = J(f_μ)`; `φ_μ` maps
  Fatou components to Fatou components, periodic ones to periodic ones of the same period and
  wandering ones to wandering ones; it maps periodic points to periodic points of the same
  period and critical points to critical points of the same local degree.
- **Types.** If `(U, p)` is a periodic Fatou component of `f` of one of the five types of
  FatouComponentsOfRationalMaps §5.1, then `(φ_μ(U), p)` is of the same type for `f_μ`.
- If `μ = 0` almost everywhere on an open set `Ω`, then `φ_μ` is conformal on `Ω`.

Route: `f` is holomorphic, hence quasiregular, and `f^*μ = μ`, so the first item is the
conjugation theorem of PlanarQuasiconformalMaps §4.3. The Fatou set is defined by
equicontinuity for the uniformity of the compact sphere, which a homeomorphism preserves. For
the types: the first three are characterized by the topological dynamics on `U` together with
the local degree at the fixed point; for rotation domains, `f_μ^[p]` on `φ_μ(U)` is
topologically conjugate to an irrational rotation, so by the classification
(FatouComponentsOfRationalMaps §5.2) it is a Siegel disc or a Herman ring, according to
whether `U` is simply connected.

*Needs:* §2.1; PlanarQuasiconformalMaps §§2.3, 3.2, 4.1, 4.3; FatouComponentsOfRationalMaps
§§0.1, 3.1, 5.1, 5.2; ArithmeticDynamics §§2.18, 2.28, 2.28a.

**Checks.**

- `f(z) = z²`, `μ = c z/z̄` with `−1 < c < 1`: `φ_μ(z) = z |z|^(α − 1)` with
  `α = (1 + c)/(1 − c)`, and `f_μ = f`.
- Multipliers are not preserved: a quasiconformal conjugacy is in general not differentiable
  at a fixed point. What is preserved at an attracting fixed point is whether the multiplier is
  zero.
- For `μ` not invariant, `φ_μ ∘ f ∘ φ_μ⁻¹` is quasiregular and in general not holomorphic: for
  `f(z) = z²` and `μ = a` constant, `φ_μ(z) = (z + a z̄)/(1 + a)` and the conjugate is not
  holomorphic for `a ≠ 0`.

### 3.2 Holomorphic families of deformations

Let `μ ∈ M(f)` with `μ ≠ 0`, and `D = {t ∈ ℂ : |t| ‖μ‖_∞ < 1}`. Prove (McMullen, §5.10;
McMullen and Sullivan, §6):

- **Holomorphy.** There are polynomials `P_t`, `Q_t` of degree at most `d`, coprime with
  `max(deg P_t, deg Q_t) = d`, whose coefficients are holomorphic functions of `t` on a
  neighbourhood of each point of `D`, with `f_{tμ} = P_t/Q_t`
  (`exists_holomorphic_coeff_deformation`, for `f = P/Q`). In particular
  `(t, z) ↦ f_{tμ}(z)` is holomorphic as a map from `D × OnePoint ℂ` to `OnePoint ℂ`.
- **Derivative.** For `z ∈ ℂ` with `f(z) ≠ ∞`, `∂/∂t f_{tμ}(z)` at `t = 0` is
  `D_f(μ)(z) = v_μ(f(z)) − f′(z) v_μ(z)` (`hasDerivAt_deformation`, for `f = P/Q`, with
  `φ_{tμ}` the quasiconformal map of the plane with complex dilatation `tμ` fixing `0` and `1`,
  and `f_{tμ}` given by `f_{tμ} ∘ φ_{tμ} = φ_{tμ} ∘ f` off the poles of `f`).
- More generally, for a holomorphic map `t ↦ μ_t` from an open `T ⊆ ℂⁿ` into the invariant
  Beltrami coefficients of `f`, of norm at most `k < 1`, the maps `f_{μ_t}` form a holomorphic
  family in the same sense.

Route: a rational map of degree `d` is determined by its values at `2d + 1` distinct points,
and its coefficients are then the solution, unique up to scale, of a linear system whose
entries are polynomial in the points and the values. Fix `2d + 1` points `z_i`; then
`f_{tμ}(φ_{tμ}(z_i)) = φ_{tμ}(f(z_i))`, and both `φ_{tμ}(z_i)` and `φ_{tμ}(f(z_i))` are
holomorphic in `t` (PlanarQuasiconformalMaps §3.4). The derivative follows from §1.2 and the
first variation `φ_{tμ}(z) = z + t v_μ(z) + O(t²)` (PlanarQuasiconformalMaps §5.2).

*Needs:* §§1.1, 1.2, 2.3, 3.1; PlanarQuasiconformalMaps §§3.4, 5.2;
FatouComponentsOfRationalMaps §0.1.

**Checks.**

- `f(z) = z²`, `μ = z/z̄`: `f_{tμ} = f` for real `t`, hence for all `t ∈ D` by the identity
  theorem, and `D_f(μ) = 0` (§2.3).
- The family `t ↦ f_{t̄ μ}` is not holomorphic in `t` unless it is constant.
- A rational map of degree `d` is not determined by its values at `2d` points: `z ↦ z` and
  `z ↦ 1/z`, of degree 1, agree at the two points `±1` and differ.

### Dependencies

Layer 3 uses Layers 1 and 2, PlanarQuasiconformalMaps §§2.3, 3.2, 3.4, 4.1, 4.3, 5.2 and
FatouComponentsOfRationalMaps §§0.1, 3.1, 5.1, 5.2.

## Layer 4: polynomial-like maps and straightening

### 4.1 Polynomial-like maps

Let `d ≥ 2`. A **polynomial-like map of degree `d`** is a triple `(g, U, V)` of topological
discs `U, V ⊆ ℂ` with `closure U` compact and contained in `V`, and a map `g : ℂ → ℂ`
holomorphic on `U` with `g(U) ⊆ V`, such that the restriction `U → V` of `g` is proper and
every `w ∈ V` has exactly `d` preimages in `U` counted with multiplicity (`IsPolynomialLike`).
Its **filled Julia set** is `K(g, U) = {z ∈ U : g^[n](z) ∈ U for every n ≥ 0}`
(`filledJuliaSet`). For `d = 2` these are the quadratic-like maps and filled Julia sets of
ArithmeticDynamics §2.28b, with the same definitions. Prove (Douady and Hubbard, *On the
dynamics of polynomial-like mappings*, §I.1, pp. 294 to 296):

- `K(g, U)` is compact and nonempty, `g(K) = K` and `g⁻¹(K) ∩ U = K`. With `U_0 = V` and
  `U_{n+1} = g⁻¹(U_n) ∩ U`, the `U_n` decrease, `closure U_{n+1} ⊆ U_n`, and
  `K = ⋂_n U_n`.
- **The disc model.** With Riemann maps `χ_U : 𝔻 → U` and `χ_V : 𝔻 → V`, the map
  `B = χ_V⁻¹ ∘ g ∘ χ_U` is a finite Blaschke product of degree `d`:
  `B(z) = c ∏_{i=1}^d (z − a_i)/(1 − conj(a_i) z)` with `|c| = 1` and `|a_i| < 1`.
- `g` has exactly `d − 1` critical points in `U`, counted with multiplicity.
- **Restriction.** For `r < 1` close enough to 1, `V_r = χ_V(D(0, r))` and
  `U_r = g⁻¹(V_r) ∩ U` are topological discs bounded by real-analytic Jordan curves,
  `closure U_r ⊆ V_r`, `(g, U_r, V_r)` is polynomial-like of degree `d`, and
  `K(g, U_r) = K(g, U)`. The map `g : ∂U_r → ∂V_r` is a real-analytic covering of degree `d`.
- **Polynomials.** For a polynomial `P` of degree `d ≥ 2` there is `R₀` such that for every
  `R ≥ R₀` the triple `(P, P⁻¹(D(0, R)), D(0, R))` is polynomial-like of degree `d`, with
  filled Julia set `K_P = {z : the orbit of z is bounded}`. For such `R` the set
  `P⁻¹(D(0, R))` is connected, because each of its components contains a zero of `P` and a
  disc containing all the zeros lies in it; and its complement in the sphere is connected,
  because each component of `P⁻¹({|w| > R} ∪ {∞})` contains the only preimage `∞` of `∞`
  (FatouComponentsOfRationalMaps §0.2).

Route for the disc model: a proper holomorphic self-map of `𝔻` has finitely many zeros; dividing
by the Blaschke product of its zeros gives a zero-free holomorphic function whose modulus tends
to 1 at the circle, and so does its reciprocal, so it is a unimodular constant by the maximum
principle. A Blaschke product of degree `d` is a rational map of degree `d` commuting with the
reflection `z ↦ 1/z̄`, with nonvanishing derivative on the unit circle, so its `2d − 2`
critical points (Tau Ceti's
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`) are
symmetric and `d − 1` of them lie in `𝔻`.

*Needs:* ArithmeticDynamics §2.28b; FatouComponentsOfRationalMaps §§0.1, 0.2; Tau Ceti
`TauCeti.riemannMapping`, `TauCeti.blaschkeProduct`, `TauCeti.norm_blaschkeProduct_eq_one`,
`TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`;
Mathlib `IsProperMap`, `analyticOrderAt`, `Complex.eqOn_of_eqOn_frontier`.

**Checks.**

- `g(z) = z²`, `U = D(0, 2)`, `V = D(0, 4)`: polynomial-like of degree 2, `K = closure 𝔻`,
  one critical point.
- `g(z) = z²`, `U = D(0, 1)`, `V = D(0, 1)`: proper of degree 2, but `closure U` is not
  contained in `V`; not polynomial-like. The filled Julia set in the sense of the formula
  would be the open disc, which is not compact.
- `g(z) = z² + 10` on `U = g⁻¹(D(0, 20))`, `V = D(0, 20)`: `U` is `{|z² + 10| < 20}`, which
  contains `0` and is a topological disc; the critical point `0` maps to `10`, then to `110`,
  outside `V`, so `0 ∉ K`. `K` is nonempty all the same: it contains the two fixed points.
- For `d = 2` the definition is that of ArithmeticDynamics §2.28b word for word, with `d` in
  place of 2.

### 4.2 The Böttcher coordinate of a polynomial with connected filled Julia set

Let `P` be a polynomial of degree `d ≥ 2` with leading coefficient `c_d`, such that `K_P` is
connected. Prove (Milnor, *Dynamics in One Complex Variable: Introductory Lectures*, Theorem
17.3 in the numbering of that version; Douady and Hubbard, §I.5, proof of Corollary 2): there
is a conformal map `ψ_P` of `ℂ ∖ K_P` onto `ℂ ∖ closure 𝔻` with `ψ_P(P(z)) = ψ_P(z)^d`, and
`ψ_P(z)/z → b` as `z → ∞` with `b^(d−1) = c_d`. Any two such maps differ by a factor `ω` with
`ω^(d−1) = 1`. Near `∞` it is a Böttcher coordinate of FatouComponentsOfRationalMaps §4.2 in
the chart `1/z`.

Route: `Ω = (ℂ ∖ K_P) ∪ {∞}` is a simply connected domain of the sphere, with complement
`K_P` of more than one point. Let `χ : Ω → (ℂ ∖ closure 𝔻) ∪ {∞}` be a Riemann map with
`χ(∞) = ∞`. Then `χ ∘ P ∘ χ⁻¹` is a proper holomorphic self-map of the exterior of the closed
disc of degree `d` with `∞` as its only preimage of `∞`; by the disc model of §4.1 it is
`w ↦ c w^d` with `|c| = 1`, and `ψ_P = c^{1/(d−1)} χ`.

*Needs:* §4.1; FatouComponentsOfRationalMaps §§0.2, 4.2; Tau Ceti `TauCeti.riemannMapping`.

**Checks.**

- `P(z) = z^d`: `K_P = closure 𝔻` and `ψ_P(z) = ω z` with `ω^(d−1) = 1`.
- `P(z) = z² − 2`: `K_P = [−2, 2]` and `ψ_P⁻¹(w) = w + 1/w`, since
  `(w + 1/w)² − 2 = w² + 1/w²`.
- For `P(z) = z² + c` this is the Böttcher coordinate `φ_c` of ArithmeticDynamics §3.18 for
  `c` in the Mandelbrot set. For `c` outside it `K_P` is not connected and no such conformal
  map exists: `ℂ ∖ K_P` is not homeomorphic to `ℂ ∖ closure 𝔻`.

### 4.3 Hybrid equivalence

Polynomial-like maps `(g, U, V)` and `(g′, U′, V′)` of degree `d` are **hybrid equivalent**
when there are open sets `W ⊇ K(g, U)`, `W′ ⊇ K(g′, U′)` with `W ⊆ U`, `W′ ⊆ U′`, and a
quasiconformal homeomorphism `φ : W → W′` such that `φ(g(z)) = g′(φ(z))` for all
`z ∈ W ∩ g⁻¹(W)`, and `μ_φ = 0` almost everywhere on `K(g, U)`. Such a `φ` is a **hybrid
equivalence** (`IsHybridEquivalence`, with `W′ = φ(W)`). A polynomial `P` is regarded as the
polynomial-like map `(P, P⁻¹(D(0, R)), D(0, R))` for any `R ≥ R₀` (§4.1). Prove (Douady and
Hubbard, §I.1, p. 296):

- A hybrid equivalence maps `K(g, U)` onto `K(g′, U′)`.
- Hybrid equivalence is an equivalence relation, and the restrictions `(g, U_r, V_r)` of §4.1
  are hybrid equivalent to `(g, U, V)`; so are the polynomial-like maps defined by one
  polynomial for different `R`.
- A hybrid equivalence that is holomorphic on `W` exists between affinely conjugate
  polynomials.
- If `K(g, U)` has measure zero the condition on `μ_φ` is empty, and if `K(g, U)` has interior
  then `φ` is conformal on the interior.

*Needs:* §4.1; PlanarQuasiconformalMaps §§2.2, 2.3, 4.1.

**Checks.**

- The map `φ(z) = z |z|^(α − 1)`, `α > 0`, `α ≠ 1`, conjugates `z²` to itself and is
  quasiconformal, and it is not a hybrid equivalence: `μ_φ = ((α − 1)/(α + 1)) z/z̄` does not
  vanish on `K = closure 𝔻`.
- `z²` and `z² − 2` are not hybrid equivalent: a hybrid equivalence is a homeomorphism from
  `closure 𝔻` onto `[−2, 2]` on the filled Julia sets, and these are not homeomorphic.

### 4.4 The straightening theorem

Prove (Douady and Hubbard, §I.1, Theorem 1, p. 296; §I.4, Proposition 5; §I.5, Proposition 6
with Lemmas 1 and 2 and Corollary 2, pp. 301 to 303):

- **(a) Existence.** Every polynomial-like map `(g, U, V)` of degree `d` is hybrid equivalent
  to a polynomial `P` of degree `d` (`exists_isHybridEquivalence_polynomial`). The hybrid
  equivalence can be taken to be the restriction of a quasiconformal homeomorphism of the
  sphere that is conformal outside `V`.
- **(b) Uniqueness.** If polynomials `P`, `Q` of degree `d` with `K_P` and `K_Q` connected are
  hybrid equivalent, there are `a ≠ 0` and `b` with `Q(az + b) = a P(z) + b`. Hence when
  `K(g, U)` is connected the polynomial of (a) is unique up to affine conjugation
  (`exists_affine_conj_of_isHybridEquivalence`).

Route for (a). Replace `(g, U, V)` by a restriction `(g, U_r, V_r)` with real-analytic
boundaries (§4.1), and fix `R > 1`. Let `χ_e` be the conformal map of
`(OnePoint ℂ) ∖ closure V_r` onto `(OnePoint ℂ) ∖ closure D(0, R^d)` fixing `∞`; by the
reflection principle it extends to a real-analytic diffeomorphism
`ψ₀ : ∂V_r → {|z| = R^d}`. Let `ψ₁ : ∂U_r → {|z| = R}` be a lift of `ψ₀ ∘ g` through
`z ↦ z^d`, a real-analytic diffeomorphism. By interpolation on annuli
(PlanarQuasiconformalMaps §6.3) there is a homeomorphism `Ψ` from `(OnePoint ℂ) ∖ U_r` onto
`(OnePoint ℂ) ∖ D(0, R)`, equal to `χ_e` outside `V_r`, quasiconformal on
`V_r ∖ closure U_r`, and equal to `ψ₁` on `∂U_r`; it is quasiconformal on the interior of its
domain (PlanarQuasiconformalMaps §6.1). Define
`G = g` on `U_r` and `G = Ψ⁻¹ ∘ (z ↦ z^d) ∘ Ψ` on the complement; the two definitions agree on
`∂U_r`, and `G` is a quasiregular map of the sphere of degree `d` with `G⁻¹(∞) = {∞}`
(PlanarQuasiconformalMaps §§4.2, 6.1). Let `μ = μ_Ψ` outside `U_r`, `μ = (g^[n])^*μ_Ψ` on the
points of `U_r` that leave `U_r` after exactly `n` steps, and `μ = 0` on `K(g, U)`. Then
`‖μ‖_∞ = ‖μ_Ψ‖_∞ < 1` because `g` is holomorphic, and `G^*μ = μ`. By the conjugation theorem
(PlanarQuasiconformalMaps §4.3), `P = φ_μ ∘ G ∘ φ_μ⁻¹` is a rational map of degree `d` with
`P⁻¹(∞) = {∞}`, a polynomial, and `φ_μ` restricted to `U_r` is a hybrid equivalence.

Route for (b). Let `φ : W → W′` be a hybrid equivalence from `P` to `Q`. For each of the
`d − 1` conformal maps `ψ = ψ_Q⁻¹ ∘ (ω ψ_P)`, `ω^(d−1) = 1`, of `ℂ ∖ K_P` onto `ℂ ∖ K_Q`
conjugating `P` to `Q` (§4.2), let `Φ_ω` be `φ` on `K_P` and `ψ` on `ℂ ∖ K_P`. For exactly one
`ω` the map `Φ_ω` is continuous, and it is then a homeomorphism of `ℂ`: the map
`ψ⁻¹ ∘ φ` near `K_P` commutes with `P`, and lifting through the hyperbolic metric of
`W ∖ K_P`, on which the inverse branches of `P` are contractions, shows that it moves points by
a bounded hyperbolic distance, hence by a Euclidean distance tending to `0` at `K_P`. By
Rickman's lemma (PlanarQuasiconformalMaps §6.2) `Φ_ω` is quasiconformal on `W` with
`μ_{Φ_ω} = μ_φ = 0` almost everywhere on `K_P`; it is conformal off `K_P`; so it is conformal
on `ℂ`, hence affine.

*Needs:* §§4.1, 4.2, 4.3; PlanarQuasiconformalMaps §§2.3, 3.2, 4.1, 4.2, 4.3, 6.1, 6.2, 6.3;
FatouComponentsOfRationalMaps §§1.2, 1.3.

**Checks.**

- A polynomial is its own straightening, with `φ = id`.
- For `c`, `c′` in the Mandelbrot set, `z² + c` and `z² + c′` are hybrid equivalent only if
  `c = c′` (Douady and Hubbard, §I.5, Corollary 3): by (b) they are affinely conjugate, and
  an affine conjugacy between two polynomials of the form `z² + c` is the identity.
- In (b) connectivity is used through the conformal maps `ψ_P` and `ψ_Q` of §4.2, which do not
  exist when the filled Julia set is disconnected (Check of §4.2); Douady and Hubbard's
  Theorem 1 (b) asserts uniqueness only for connected `K(g, U)`.
- In (b) with `d = 2` there is one choice `ω = 1`; with `d = 3` there are two, and for
  `P = Q = z³` and `φ = id` the choice `ω = −1` gives `Φ(z) = −z` outside the disc and `z`
  inside, which is not continuous.

### Dependencies

Layer 4 uses ArithmeticDynamics §2.28b, FatouComponentsOfRationalMaps Layers 0, 1 and 4, and
PlanarQuasiconformalMaps Layers 2, 3, 4 and 6.

## Layer 5: the structure of the Fatou set

Throughout this layer `f` is a rational map of degree `d ≥ 2`. The layer does not use Layers 3
and 4, and so neither the solutions `φ_μ` of the Beltrami equation nor the measurable Riemann
mapping theorem.

### 5.1 Trivial coefficients supported in a disc

Let `U ⊆ ℂ` be a bounded open set, `a ∈ U` and `ρ > 0` with the closed disc
`B = {|z − a| ≤ ρ}` contained in `U`. For `k ≥ 0` put

    ν_k(z) = (k + 1) conj(z − a)^k   for z ∈ B,      ν_k(z) = 0   otherwise,

and

    u_k(z) = conj(z − a)^(k+1)                 for z ∈ B,
    u_k(z) = ρ^(2k+2) (z − a)^(−(k+1))         otherwise.

Prove (McMullen, the Examples after Theorem 5.28, Proposition 5.29 and Theorem 5.30; Zakeri,
§4, Lemma; both state the lemma for the unit disc and transfer it to a simply connected domain
by a Riemann map, while the form below, on a round disc inside the domain, needs none):

- `u_k` is continuous on `ℂ`, holomorphic off `B`, tends to `0` at `∞`, and `∂̄u_k = ν_k`
  weakly on `ℂ`. The `ν_k` are linearly independent in `L^∞(ℂ)`.
- **Recognition of triviality.** Let `c_0, …, c_n ∈ ℂ` and let `v : closure U → ℂ` be
  continuous with `v = 0` on the boundary of `U` and `∂̄v = ∑_{k=0}^n c_k ν_k` weakly on `U`.
  Then `c_0 = ⋯ = c_n = 0` (`eq_zero_of_hasWeakConjWirtingerDerivOn`).

Route, step by step.

1. `u_k` is continuous because `conj(z − a) = ρ²/(z − a)` on the circle `|z − a| = ρ`.
   It is smooth on the open disc and off the closed disc, with `∂̄u_k = ν_k` there. For a test
   function `ξ`, Green's formula on the disc `B` and on a large disc minus `B` (the latter as
   the difference of the formulas for the discs of radii `R` and `ρ`, applied to `ξ` times a
   smooth function equal to `ρ^(2k+2) (z − a)^(−(k+1))` on `|z − a| ≥ ρ`) expresses `∫ u_k ∂̄ξ + ∫ ν_k ξ` as two circle integrals
   over `|z − a| = ρ` of `u_k ξ dz` with opposite orientations, which cancel because `u_k` is
   continuous; so `∂̄u_k = ν_k` weakly.
2. Put `u = ∑ c_k u_k` and `w = v − u` on `closure U`. Then `w` is continuous on `closure U`
   and `∂̄w = 0` weakly on `U`, so `w` is holomorphic on `U` by Weyl's lemma.
3. Off `B`, and in particular on the boundary of `U` (which does not meet `B ⊆ U`),
   `(z − a)^(n+1) u(z) = q(z)` with `q(z) = ∑ c_k ρ^(2k+2) (z − a)^(n−k)`, a polynomial of
   degree at most `n`. Put `g(z) = (z − a)^(n+1) w(z) + q(z)` on `closure U`. It is
   holomorphic on `U` and continuous on `closure U`, and on the boundary of `U`, where
   `v = 0`, it is `−(z − a)^(n+1) u(z) + q(z) = 0`.
4. The maximum principle on the bounded open set `U` (`Complex.eqOn_of_eqOn_frontier`, applied
   to `g` and `0`) gives `g = 0` on `U`. So `q = −(z − a)^(n+1) w` near `a`, where `w` is
   holomorphic: `q` vanishes to order at least `n + 1` at `a` and has degree at most `n`, so
   `q = 0`, and `c_k ρ^(2k+2) = 0` for every `k`.

The comparison with the sources: McMullen's Proposition 5.29 proves the lemma for the unit disc
with `v = 0` on the unit circle, from the explicit solutions in the Examples after Theorem 5.28
(the case `a = 0`, `ρ = 1` of `u_k`); Theorem 5.30 and Zakeri's Lemma pass to a simply
connected `U` by a Riemann map `π : 𝔻 → U` and the reflection principle across the circle,
applied to `v(π(z))/π′(z)`. Here the disc is a round disc inside `U`, the boundary values are
compared on the boundary of `U` itself by the maximum principle, and no Riemann map, no
reflection, no simple connectivity and no regularity of the boundary of `U` is used: only the
continuity of `v` on `closure U`.

*Needs:* Tau Ceti `TauCeti.HasWeakConjWirtingerDerivOn`,
`TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`,
`TauCeti.integral_ball_smul_conjWirtingerDeriv_add_eq_circleIntegral` (Green's formula on a
disc); Mathlib `Complex.eqOn_of_eqOn_frontier`, `analyticOrderAt`.

**Checks.**

- Continuity of `u_k` across `|z − a| = ρ`: there `conj(z − a) = ρ²/(z − a)`.
- The hypothesis `v = 0` on the boundary cannot be dropped: `v = u_0` restricted to
  `closure U` solves `∂̄v = ν_0` with `c_0 = 1`.
- The coefficients must be the specific `ν_k`: for a smooth `v` with compact support in `U`
  the coefficient `∂̄v` is bounded, supported in `U`, and trivial without being zero. The
  space spanned by the `ν_k` contains no such coefficient.
- The lemma does not need `U` to be connected or simply connected.

### 5.2 A wandering component carries too many deformations

Let `U` be a Fatou component of `f` such that `closure U ⊆ ℂ`, `f^[n]` is injective on `U` for
every `n ≥ 0`, and the sets `f^[n](U)`, `n ≥ 0`, are pairwise disjoint. Prove that no such `U`
exists.

Route, step by step.

1. Fix a closed disc `B = {|z − a| ≤ ρ} ⊆ U` and the coefficients `ν_0, …, ν_{2d−2}` of §5.1,
   regarded as elements of `L^∞(U)`.
2. Spreading (§2.2, case (W), with `W = U`) gives `ν̂_k ∈ M(f)` equal to `ν_k` almost
   everywhere on `U` and to `0` outside the grand orbit of `U`, which lies in `F(f)`. The
   `ν̂_k` are linearly independent because their restrictions to `U` are (§5.1). Their span
   `V` has dimension `2d − 1 > 2d − 2`.
3. The dimension bound (§2.3) gives `c = (c_0, …, c_{2d−2}) ≠ 0` and `a ∈ 𝔰` such that, for
   `μ = ∑ c_k ν̂_k`, the field `v = v_μ − a` is continuous on the sphere, satisfies `∂̄v = μ`
   weakly on `ℂ` and `δ_f v = 0`, and vanishes at every point of `J(f)`. Nothing here depends
   on the measure of `J(f)`: `μ = 0` almost everywhere on `J(f)`, `v_μ` is continuous for every
   `μ ∈ L^∞(ℂ)` (PlanarQuasiconformalMaps §5.1), and the vanishing comes from the repelling
   cycles (§1.3).
4. The boundary of `U` lies in `J(f)` (FatouComponentsOfRationalMaps §3.1), so `v = 0` there;
   on `U`, `μ = ∑ c_k ν_k` almost everywhere. The set `U` is bounded because its closure is a
   compact subset of `ℂ`.
5. §5.1, applied to `U`, the restriction of `v` to `closure U` and `n = 2d − 2`, gives `c = 0`,
   a contradiction.

The component `U` need not be simply connected: only the injectivity of the iterates and the
disjointness of the images are used, in step 2. The comparison with the sources: McMullen
(proof of Theorem 5.33) and Zakeri (§4) map an infinite-dimensional space of coefficients on
the disc into the deformations, of dimension `2d − 2` modulo the trivial ones in McMullen and
`2d + 1` in Zakeri, who does not divide by `𝔰`. The finite count `2d − 1` against `2d − 2`
suffices; with `2d + 2` coefficients the same argument runs against `dim T_f = 2d + 1` without
the injectivity of `δ_f` on `𝔰`, which is used again in §5.4.

*Needs:* §§2.2, 2.3, 5.1; FatouComponentsOfRationalMaps §3.1; PlanarQuasiconformalMaps §5.1.

**Checks.**

- The count: `2d − 1` coefficients against `dim T_f / δ_f(𝔰) = 2d − 2`. With `2d − 2`
  coefficients the linear algebra gives nothing.
- For `d = 1` and `f(z) = 2z`, the open set `{1 < |z| < 2}` has injective iterates and
  pairwise disjoint images, and it is not a Fatou component: the Fatou set
  `(OnePoint ℂ) ∖ {0}` is a single fixed component. Open sets of this kind also exist for
  rational maps of degree at least 2 (Check of §2.2). The statement is about whole Fatou
  components, whose boundary lies in the Julia set.
- The hypothesis that the images are pairwise disjoint is used only to spread the
  coefficients; injectivity alone holds on Siegel discs, where §2.2 (W) does not apply.

### 5.3 Sullivan's theorem

Prove (Sullivan, *Quasiconformal homeomorphisms and dynamics I*; McMullen, Theorem 5.33;
Zakeri, §1, Theorem): a rational map of degree at least 2 has no wandering Fatou
component. Every Fatou component `U` is eventually periodic: there are `m ≥ 0` and `p ≥ 1`
with `f^[m+p](U) = f^[m](U)` (`exists_iterate_image_eq_of_isFatouComponent`).

Route, step by step.

1. Suppose `U` is a wandering component. The sets `U_n = f^[n](U)` are Fatou components
   (FatouComponentsOfRationalMaps §3.1), pairwise distinct, hence pairwise disjoint.
2. **Baker's lemma** (FatouComponentsOfRationalMaps §3.3) gives `N` such that for `n ≥ N` the
   component `U_n` is simply connected and `f` maps it bijectively onto `U_{n+1}`. So every
   `f^[k]` is injective on `U′ = U_N`, and the images `f^[k](U′) = U_{N+k}` are pairwise
   disjoint. This is where a wandering component that is not simply connected is dealt with.
   Once the finitely many critical points of `f` are left behind, `f : U_n → U_{n+1}` is a
   covering map; if `U_n` were not simply connected the covering could have degree greater
   than `1` for infinitely many `n`, and spreading (§2.2, case (W)) would not apply. Baker's
   lemma excludes this. Simple connectivity itself is not used after this step.
3. Choose a Möbius map `A` with `A⁻¹(∞) ∈ U_{N+1}`. Replacing `f` by `A ∘ f ∘ A⁻¹` and `U′` by
   `A(U′)` preserves the hypotheses of step 2 (ArithmeticDynamics §2.28), and then the closure
   of `U′` is contained in `ℂ`: the point `∞` lies in the Fatou component `A(U_{N+1})`, which
   is disjoint from `A(U′)`, and the boundary of `A(U′)` lies in the Julia set.
4. This contradicts §5.2.

The second sentence of the theorem follows from the dichotomy of ArithmeticDynamics §2.28a and
FatouComponentsOfRationalMaps §3.1. A different proof of the theorem, by the hyperbolic area of
the components measured in spheres punctured at finitely many repelling cycles, using Baker's
lemma and the density of repelling cycles but no quasiconformal maps, is Ye, *Hyperbolic area of
Fatou components and new proofs of no-wandering-domain theorems*, §3.

*Needs:* §5.2; FatouComponentsOfRationalMaps §§3.1, 3.3; ArithmeticDynamics §§2.28, 2.28a.

**Checks.**

- `f(z) = z²`: the two components are fixed, `m = 0`, `p = 1`.
- `f(z) = z² − 1`: the component of `1` maps to the component of `0`, which has period 2:
  `m = 1`, `p = 2`.
- The theorem is false for entire functions: Herman's example `z ↦ z − 1 + e^(−z) + 2πi`
  has wandering components (Bergweiler, *Iteration of meromorphic functions*, §4.5). The map
  `N(z) = z − 1 + e^(−z)` has the superattracting fixed points `2πik`, `k ∈ ℤ`, and commutes
  with `z ↦ z + 2πi`, so `N + 2πi` has the same Julia set and maps the component of `2πik` to
  that of `2πi(k + 1)`. For entire functions §1.1 has no analogue: the
  space of deformations is not finite-dimensional.
- A Lattès map has empty Fatou set and the statement is vacuous for it.

### 5.4 Herman rings

Prove: `f` has at most `2d − 2` cycles of Herman rings (`card_le_of_isHermanRing`, stated for
Herman rings in pairwise different cycles). McMullen states this in Theorem 5.35
and its proof only sketches the reason, that each cycle of rings contributes one complex
parameter of deformation; the argument below makes the sketch precise with the dimension bound
of §2.3 and an annulus version of §5.1.

Route, step by step.

1. Let `(U_1, p_1), …, (U_n, p_n)` be Herman rings in pairwise different cycles, with `p_i` the
   least period and conformal maps `h_i : U_i → A_i = {1 < |w| < r_i}` with
   `h_i ∘ f^[p_i] = R_i ∘ h_i` for an irrational rotation `R_i(w) = exp(2πi t_i) w`
   (FatouComponentsOfRationalMaps §5.1). Suppose `n > 2d − 2`.
2. Normalization. `f` maps `U_1` bijectively onto `f(U_1)` and has degree `d ≥ 2`, so the
   proper map `f : f⁻¹(f(U_1)) → f(U_1)` (FatouComponentsOfRationalMaps §§0.2, 3.1) has a
   component `Ũ ≠ U_1` in its source. `Ũ` is not periodic: a periodic component mapped onto
   `f(U_1)` lies in the cycle of `f(U_1)`, where the only component mapped onto `f(U_1)` is
   `U_1`. After conjugating by a Möbius map (ArithmeticDynamics §2.28), `∞ ∈ Ũ`. Then no
   `closure U_i` contains `∞`, since `Ũ` is disjoint from `U_i` and the boundary of `U_i`
   lies in `J(f)`.
3. Coefficients. Fix `1 < s_i < s_i′ < r_i` and let `σ_i(w) = w/w̄` for `s_i ≤ |w| ≤ s_i′` and
   `0` elsewhere on `A_i`. It is invariant under rotations, so `ν_i = h_i^*σ_i` satisfies
   `(f^[p_i])^*ν_i = h_i^* R_i^* σ_i = ν_i` on `U_i` (functoriality, PlanarQuasiconformalMaps
   §4.1), and it vanishes outside the compact set `h_i⁻¹({s_i ≤ |w| ≤ s_i′})`. Spreading (§2.2,
   case (P), with `W = U_i`, `p = p_i`, on which `f^[p_i]` is injective) gives `ν̂_i ∈ M(f)`,
   equal to `ν_i` on `U_i` and to `0` outside the grand orbit of `U_i`. The grand orbits of
   different cycles are disjoint, so `ν̂_j = 0` almost everywhere on `U_i` for `j ≠ i`, and the
   `ν̂_i` are linearly independent.
4. The dimension bound (§2.3) gives `c = (c_1, …, c_n) ≠ 0` and a field `v`, continuous on the
   sphere, with `∂̄v = μ = ∑ c_j ν̂_j` weakly on `ℂ` and `v = 0` on `J(f)`. On `U_i`, `μ = c_i ν_i`.
5. Fix `i` and put `π = h_i⁻¹ : A_i → U_i` and `G = v ∘ π`. Since `closure U_i` is a compact
   subset of `ℂ`, `v` is uniformly continuous on it and vanishes on its boundary; as `|w| → 1`
   or `|w| → r_i` the point `π(w)` leaves every compact subset of `U_i`, so its distance to
   the boundary of `U_i` tends to `0`, and `G(w) → 0`. By the change of variable of
   PlanarQuasiconformalMaps §5.1 and functoriality, `∂̄(G/π′) = π^*(c_i ν_i) = c_i σ_i` weakly
   on `A_i`.
6. The function

       u(w) = 0 for |w| ≤ s_i,   c_i w log(|w|²/s_i²) for s_i ≤ |w| ≤ s_i′,
       c_i κ w for |w| ≥ s_i′,   κ = log(s_i′²/s_i²) > 0,

   is continuous, smooth on each of the three pieces, and satisfies `∂̄u = c_i σ_i` weakly
   (Green's formula as in step 1 of §5.1). So `H = G/π′ − u` is holomorphic on `A_i` by Weyl's
   lemma.
7. On `1 < |w| < s_i` the function `G = π′ H` is holomorphic and tends to `0` at `|w| = 1`. By
   the reflection principle across the unit circle it extends holomorphically across it with
   the value `0` there, so `G = 0` on `1 < |w| < s_i` by the identity theorem. Hence `H = 0` on
   this annulus, and `H = 0` on the connected set `A_i`.
8. On `s_i′ < |w| < r_i` then `G = c_i κ w π′(w)`, holomorphic and tending to `0` at
   `|w| = r_i`; reflection across that circle gives `G = 0` there. Since `w ≠ 0`, `π′ ≠ 0`
   and `κ > 0`, `c_i = 0`.
9. So `c = 0`, a contradiction.

This is the recognition argument of §5.1 adapted to an annulus: the coefficient must now be
invariant under the rotation `R_i`, which rules out the coefficients `conj(z − a)^k` on
a disc and leaves the rotation-invariant `w/w̄` on a round annulus, with the explicit solution
`u`; the two boundary circles of the ring give the two reflection steps.

*Needs:* §§2.2, 2.3, 5.1; FatouComponentsOfRationalMaps §§0.2, 3.1, 5.1;
PlanarQuasiconformalMaps §§4.1, 5.1; ArithmeticDynamics §2.28; Tau Ceti
`TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`, the reflection principle across a
circle (`TauCeti/Analysis/Complex/Conformal/Reflection/Circle/Principle.lean`).

**Checks.**

- `∂̄(w log(|w|²/s²)) = w · (1/w̄) = w/w̄`, and `u` is continuous at `|w| = s_i` and at
  `|w| = s_i′`.
- Rotation invariance of `σ`: for `R(w) = e^{iθ} w`,
  `σ(Rw) conj(R′)/R′ = (e^{2iθ} w/w̄) e^{−2iθ} = w/w̄`.
- The same construction on a Siegel disc, with `σ` supported in a round annulus
  `s ≤ |w| ≤ s′` inside `𝔻`, gives no contradiction: the reflection step at the unit circle
  gives `H = −c κ w` on `𝔻`, and on `|w| < s` the field `G/π′ = −c κ w` is the rotation field
  `w ∂/∂w` up to a factor, which is not zero. There is no inner boundary circle on which `G`
  must vanish. The number of cycles of Siegel discs is bounded in
  FatouComponentsOfRationalMaps §5.4 by other means.
- The bound is not claimed to be sharp. Shishikura's theorem gives at most `d − 2` cycles of
  Herman rings (*On the quasiconformal surgery of rational functions*, Theorem 3), by
  quasiconformal surgery; it is not part of this roadmap.

### 5.5 The structure theorem

Prove (McMullen, Theorems 5.20 and 5.35; McMullen and Sullivan, §6):

- **Finiteness.** `f` has at most `8d − 8` cycles of periodic Fatou components: at most
  `2d − 2` of attracting, superattracting or parabolic type, at most `4d − 4` of Siegel discs
  (FatouComponentsOfRationalMaps §5.4) and at most `2d − 2` of Herman rings (§5.4)
  (`card_le_of_isFatouComponent`, stated for periodic components in pairwise different
  cycles). In particular the set of periodic Fatou components is finite.
- **Structure.** For every Fatou component `U` of `f` there are `m ≥ 0` and `p ≥ 1` such that
  `f^[m](U)` is a Fatou component with `f^[p](f^[m](U)) = f^[m](U)`, and `(f^[m](U), p)` is of
  exactly one of the five types of FatouComponentsOfRationalMaps §5.1: attracting
  (`IsAttractingBasin`), superattracting (`IsSuperattractingBasin`), parabolic
  (`IsParabolicBasin`), Siegel disc (`IsSiegelDisc`), Herman ring (`IsHermanRing`); the
  multipliers are those of `multiplier` and the rotation domains those of `IsRotationDomain`
  (`exists_iterate_image_periodic_type`, which states that one of the five holds).
- **Limits of orbits.** For every `z ∈ F(f)` the set of accumulation points of the orbit of
  `z` is an attracting or superattracting cycle, or a parabolic cycle, or a finite union of
  real-analytic Jordan curves in a cycle of Siegel discs or Herman rings, or the centre cycle
  of a cycle of Siegel discs.
- **The plain form.** Let `P, Q ∈ ℂ[X]` be coprime with `Q ≠ 0` and
  `max(deg P, deg Q) ≥ 2`, and let `g : OnePoint ℂ → OnePoint ℂ` be the continuous map with
  `g(z) = P(z)/Q(z)` whenever `Q(z) ≠ 0` (FatouComponentsOfRationalMaps §0.1). Let `Φ` be the
  set of `x ∈ OnePoint ℂ` that have an open neighbourhood `N` on which the family `g^[n]`,
  `n ∈ ℕ`, is uniformly equicontinuous for the uniformity `uniformSpaceOfCompactR1`
  (Mathlib's `UniformEquicontinuousOn`). Then for every `x ∈ Φ` the connected component
  `C = connectedComponentIn Φ x` satisfies `g^[m+p](C) = g^[m](C)` for some `m ≥ 0` and
  `p ≥ 1` (`exists_iterate_image_connectedComponentIn_eq`).

The plain form is Sullivan's theorem with every definition unfolded: by
FatouComponentsOfRationalMaps §0.1 the map `g` is a rational map of degree
`max(deg P, deg Q)`, `Φ` is `F(g)`, and `C` is the Fatou component of `x`.

*Needs:* §§5.3, 5.4; FatouComponentsOfRationalMaps §§0.1, 3.1, 5.1, 5.2, 5.4;
ArithmeticDynamics §§2.18, 2.28a.

**Checks.**

- `g(z) = z²`, `P = X²`, `Q = 1`: `Φ` is the complement of the unit circle, with two
  components, each fixed. `8d − 8 = 8` bounds the 2 cycles.
- `P = X + 1`, `Q = 1` has degree 1 and is excluded by the hypothesis. For it `Φ = ℂ` is a
  single component with `g(C) = C`, so the conclusion holds, by inspection and not by this
  theorem.
- The conclusion `g^[m+p](C) = g^[m](C)` is about images of components. For a continuous map
  that is not open, images of components need not be components, and the statement would have
  to be phrased with the components containing the images, as in ArithmeticDynamics §2.28a;
  for rational maps the two agree (FatouComponentsOfRationalMaps §3.1).
- Uniform equicontinuity is for the uniformity of the sphere, not for the Euclidean metric on
  `ℂ`: for `z ↦ z²` the points with `|z| > 1` are in `Φ`, although the Euclidean distances
  between nearby orbits grow.

### Dependencies

Layer 5 uses Layers 1 and 2, FatouComponentsOfRationalMaps Layers 0, 3 and 5,
PlanarQuasiconformalMaps §§4.1, 5.1 and ArithmeticDynamics §§2.18, 2.28, 2.28a.

## Scope and ownership

This roadmap owns:

- the space `T_f` of holomorphic vector fields along a rational map, the coboundary `δ_f`, and
  the vanishing of trivial deformations on the Julia set (Layer 1);
- the space `M(f)` of invariant Beltrami coefficients of a rational map, spreading along grand
  orbits, the deformation map `D_f` and the dimension bound (Layer 2);
- the deformed maps `f_μ`, the transport of the dynamics, and holomorphic families of
  deformations with their derivative (Layer 3);
- polynomial-like maps of every degree `d ≥ 2`, their disc model, hybrid equivalence and the
  straightening theorem, and the Böttcher coordinate of a polynomial with connected filled
  Julia set on the whole basin of infinity (Layer 4);
- Sullivan's theorem, the bound on the number of cycles of Herman rings, the finiteness of
  periodic components and the structure theorem for the Fatou set (Layer 5).

The following belong elsewhere.

- ArithmeticDynamics §§2.18, 2.28, 2.28a own the Fatou set and the definitions of Fatou
  component, periodic, eventually periodic and wandering component; §2.28b owns quadratic-like
  maps, their filled Julia sets and renormalization. This roadmap defines no Fatou-component
  predicate of its own (`fatouSet`, `juliaSet` and `IsFatouComponent` in `Suggested.lean`
  repeat §§2.18 and 2.28a), and its polynomial-like maps of degree 2 are the quadratic-like
  maps of §2.28b.
- FatouComponentsOfRationalMaps owns every statement about Fatou components proved without
  quasiconformal maps: images of components, Baker's lemma, the local theory at periodic
  points, the five types (whose definitions `Suggested.lean` repeats) and their
  classification, and the bounds on the cycles of components other than Herman rings.
- PlanarQuasiconformalMaps owns Beltrami coefficients and their pullbacks, the solutions
  `φ_μ` and `v_μ`, Stoilow factorization, the conjugation theorem for invariant coefficients,
  and the gluing and interpolation theorems. TeichmullerGeometry §7.4 owns the definition of
  quasiconformal maps and the measurable Riemann mapping theorem behind them.
  `Suggested.lean` repeats, in the form PlanarQuasiconformalMaps gives them, the definitions of
  Beltrami coefficients, quasiconformal maps, the pullback by a holomorphic map and `v_μ`.
- The following are not part of this roadmap: Shishikura's sharp bounds (at most `2d − 2`
  nonrepelling cycles, at most `d − 2` cycles of Herman rings) and the surgery that turns
  Herman rings into Siegel discs; the Teichmüller space of a rational map and the description
  of its quasiconformal conjugacy class (McMullen and Sullivan); the change of the multiplier
  of an attracting cycle by deformation; structural stability and the theorem of Mañé, Sad and
  Sullivan, with holomorphic motions; the absence of invariant line fields; analytic families
  of polynomial-like maps and the Mandelbrot-like families of Douady and Hubbard; the
  criterion that the filled Julia set of a polynomial-like map is connected exactly when it
  contains the critical points; wandering components of entire and meromorphic functions.

## Exact supplier contracts

### From Mathlib

- `Mathlib/FieldTheory/RatFunc/Basic.lean`: `RatFunc`.
  `Mathlib/RingTheory/Polynomial/Basic.lean`: `Polynomial.degreeLT`.
- `Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`:
  `LinearMap.ker_ne_bot_of_finrank_lt`.
- `Mathlib/Analysis/Complex/AbsMax.lean`: `Complex.eqOn_of_eqOn_frontier`.
  `Mathlib/Analysis/Complex/RemovableSingularity.lean`:
  `Complex.differentiableOn_compl_singleton_and_continuousAt_iff`.
- `Mathlib/Analysis/Analytic/Order.lean`: `analyticOrderAt`.
- `Mathlib/Topology/Maps/Proper/Basic.lean`: `IsProperMap`.
- `Mathlib/Topology/UniformSpace/OfCompactT2.lean`: `uniformSpaceOfCompactR1`.
  `Mathlib/Topology/UniformSpace/Equicontinuity.lean`: `UniformEquicontinuousOn`.
  `Mathlib/Topology/Connected/Basic.lean`: `connectedComponentIn`.
- `Mathlib/MeasureTheory/Function/LpSpace/Basic.lean`: `MeasureTheory.Lp`.

### From Tau Ceti

All paths are relative to the Tau Ceti repository.

- `TauCeti/Analysis/Complex/RiemannSurface/Degree.lean`: `TauCeti.RiemannSurface.degree`.
- `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`:
  `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`
  (the ramification degree of a finite holomorphic self-map of the sphere is `2 deg − 2`).
- `TauCeti/Analysis/Sobolev/WeakDeriv/Basic.lean`: `TauCeti.HasWeakFDerivOn`.
- `TauCeti/Analysis/Complex/Wirtinger/Weak.lean`: `TauCeti.HasWeakConjWirtingerDerivOn`.
  `TauCeti/Analysis/Complex/Wirtinger/Weyl.lean`:
  `TauCeti.HasWeakConjWirtingerDerivOn.differentiableOn`.
  `TauCeti/Analysis/Complex/Wirtinger/Green.lean`:
  `TauCeti.integral_ball_smul_conjWirtingerDeriv_add_eq_circleIntegral`.
- `TauCeti/Analysis/Complex/Conformal/RiemannMapping/Existence.lean`: `TauCeti.riemannMapping`.
- `TauCeti/Analysis/Complex/Conformal/BlaschkeProduct.lean`: `TauCeti.blaschkeProduct`,
  `TauCeti.norm_blaschkeProduct_eq_one`.
- `TauCeti/Analysis/Complex/Conformal/Reflection/Circle/Principle.lean`: the Schwarz
  reflection principle across a circle.

### From TauCetiRoadmap.FatouComponentsOfRationalMaps

- §0.1: rational maps as holomorphic self-maps of `OnePoint ℂ`, the formula for coprime
  `P`, `Q`, and uniqueness of the continuous extension.
  §0.2: proper holomorphic maps of domains and their degree.
- §§1.2, 1.3: the hyperbolic distance of a hyperbolic domain, the Schwarz–Pick lemma and the
  shrinking of hyperbolic balls at the boundary.
- §3.1: the image of a Fatou component is a Fatou component; the boundary of a component lies
  in the Julia set. §3.3: Baker's lemma.
- §4.2: Böttcher coordinates of a germ.
- §5.1: the five types of periodic component, with injectivity on rotation domains. §5.2:
  the classification. §5.4: the bounds `2d − 2` and `4d − 4`.

### From TauCetiRoadmap.PlanarQuasiconformalMaps

- Conventions: Beltrami coefficients and quasiconformal maps of plane domains (after
  TeichmullerGeometry §7.4).
- §§2.2, 2.3: the calculus of complex dilatations; a quasiconformal map with coefficient zero
  is conformal. §3.2: the normalized solution `φ_μ` and uniqueness up to Möbius maps. §3.4:
  continuous and holomorphic dependence of `φ_μ` on parameters.
- §4.1: pullback and pushforward of Beltrami coefficients, functoriality, the formula for
  holomorphic maps. §4.2: quasiregular maps and their composition. §4.3: the conjugation
  theorem for an invariant coefficient.
- §5.1: `v_μ`, its continuity on the sphere, the weak equation `∂̄v_μ = μ`, uniqueness, and
  the conformal change of variable in `∂̄v = ν`.
  §5.2: the first variation of `φ_{tμ}`.
- §6.1: removability of sets of σ-finite length, for quasiconformal and quasiregular maps.
  §6.2: Rickman's lemma. §6.3: interpolation on annuli and radial extension.

### From TauCetiRoadmap.ArithmeticDynamics

- §§2.14, 2.23a: multipliers of cycles and repelling cycles. §2.18: the Fatou and Julia sets.
  §2.28: invariance under Möbius conjugation and under iterates. §2.28a: Fatou components and
  the dichotomy between eventually periodic and wandering components. §2.28b: quadratic-like
  maps. §2.35: repelling periodic points are dense in the Julia set. §2.47: the Julia set is
  perfect. §3.18: the Böttcher coordinate of `z^d + c`.

## References

- W. Bergweiler, *Iteration of meromorphic functions*, Bull. Amer. Math. Soc. (N.S.) 29
  (1993), 151–188, [arXiv:math/9310226](https://arxiv.org/abs/math/9310226): §4.5 (Herman's
  entire functions with wandering domains).
- A. Douady and J. H. Hubbard, *On the dynamics of polynomial-like mappings*, Ann. Sci. École
  Norm. Sup. (4) 18 (1985), 287–343: §I.1 (definition, p. 294; hybrid equivalence and
  Theorem 1, p. 296); §I.4 (Proposition 5); §I.5 (Proposition 6, Lemmas 1 and 2, Corollaries
  1 and 2, pp. 301 to 303).
- C. T. McMullen, *Riemann Surfaces, Dynamics and Geometry*, course notes, Harvard University,
  on the author's web page: Theorem 5.20; §5.9 (Theorems 5.27, 5.28, the Examples after
  Theorem 5.28, Proposition 5.29, Theorem 5.30); §5.10 (Proposition 5.31, Corollary 5.32);
  §5.11 (Theorem 5.33, Lemma 5.34); §5.12 (Theorem 5.35).
- C. T. McMullen and D. P. Sullivan, *Quasiconformal homeomorphisms and dynamics III: The
  Teichmüller space of a holomorphic dynamical system*, Adv. Math. 135 (1998), 351–395: §§2
  and 6.
- J. Milnor, *Dynamics in One Complex Variable: Introductory Lectures*,
  [arXiv:math/9201272](https://arxiv.org/abs/math/9201272): §17 (the Böttcher coordinate of a
  polynomial with connected filled Julia set).
- M. Shishikura, *On the quasiconformal surgery of rational functions*, Ann. Sci. École Norm.
  Sup. (4) 20 (1987), 1–29: §2, Corollary 1 (at most `2d − 2` nonrepelling cycles, p. 5),
  Corollary 2 (the cycles of periodic Fatou components, Herman rings counted twice, and the
  Cremer cycles number at most `2d − 2`, p. 5; the sharp form of the count of §5.5) and
  Theorem 3 (at most `d − 2` cycles of Herman rings, p. 6).
- D. Sullivan, *Quasiconformal homeomorphisms and dynamics I: Solution of the Fatou–Julia
  problem on wandering domains*, Ann. of Math. (2) 122 (1985), 401–418.
- Z. Ye, *Hyperbolic area of Fatou components and new proofs of no-wandering-domain theorems*,
  [arXiv:2609.23834](https://arxiv.org/abs/2609.23834): §3 (a proof of Sullivan's theorem
  without quasiconformal maps).
- S. Zakeri, *Sullivan's proof of Fatou's no wandering domain conjecture*, notes, 2002,
  [zakerimath.com/notes/wander.pdf](https://zakerimath.com/notes/wander.pdf): §2 (Baker's
  lemma), §3 (spreading and the deformation map), §4 (the Lemma and the proof).

### Existing formalizations

- [no-wandering-domains](https://github.com/will1491/no-wandering-domains) by Ziang Li and
  Yusheng Luo, described in *Formalization of Sullivan's No Wandering Domains Theorem in Lean*,
  [arXiv:2609.16027](https://arxiv.org/abs/2609.16027). On Lean and Mathlib `v4.33.0`, with the
  RMT4 and Carleson projects as dependencies and without `sorry` or added axioms, it proves
  `sullivan_no_wandering_domains`: for `f : OnePoint ℂ → OnePoint ℂ` of the form `toSphereMap`
  of a pair of polynomials with nonzero denominator and of degree at least 2, no Fatou component
  is wandering, and `fatouComponent_isEventuallyPeriodic`. Its Fatou set is defined by normal
  families: points with a neighbourhood on which every sequence of iterates has a subsequence
  converging locally uniformly for the spherical metric. The route is the one of
  §§5.1 to 5.3: a reduction to a wandering component with injective iterates, its orbit
  avoiding `∞` and the critical points; the coefficients `(k + 1) conj(z − a)^k` on a
  round disc for `0 ≤ k ≤ 2d + 1`, spread along the grand orbit; the solution of `∂̄v = μ` on
  the sphere by the Cauchy transform; the coboundary into the `(2d + 1)`-dimensional space of
  sections, without the quotient by `𝔰`; vanishing at repelling cycles; and the recognition
  lemma by the maximum principle (`seed_vanish_of_sphereField_vanish_on_frontier`, with a
  damping factor in place of the Möbius normalization of §5.3). It also proves the measurable
  Riemann mapping theorem with holomorphic dependence and the equivalence of the analytic and
  geometric definitions of quasiconformality, outside the dependency chain of the theorem, and
  it has none of Layers 3 and 4 or §§5.4, 5.5. Coordinate with its authors before integrating
  code, as required by the repository's contribution rules; it is not a dependency of these
  targets.
