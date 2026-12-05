# Roadmap: holomorphic self-maps of the disc and the Denjoy–Wolff theorem

**Summary.** This roadmap builds the boundary theory of holomorphic self-maps of the unit disc
and the iteration theory it controls: horocycles, Stolz regions, non-tangential limits and the
boundary dilation coefficient, then Julia's lemma, the Julia–Wolff–Carathéodory theorem, Wolff's
lemma and the Denjoy–Wolff theorem. Throughout, f is holomorphic on the open unit disc D and maps
D into D; boundary points are points of the unit circle. The boundary dilation coefficient of f
at a boundary point σ is β(σ) = liminf of (1 − |f(z)|)/(1 − |z|) as z tends to σ inside D, a
number in [0, ∞].

The headline theorems:

- **Julia's lemma.** If β(σ) is finite, there is exactly one boundary point τ such that f maps
  every horocycle at σ of radius R into the horocycle at τ of radius β(σ) R; equality in the
  underlying inequality at one point of D happens exactly when f is an automorphism of D.
- **Julia–Wolff–Carathéodory.** If β(σ) is finite and τ is that point, then f has angular limit
  τ at σ, and both (τ − f(z))/(σ − z) and f′(z) have angular limit β(σ) τ σ̄ at σ.
- **Wolff's lemma.** If f has no fixed point in D, there is exactly one boundary point τ (the
  Wolff point) such that f maps every horocycle at τ into itself. There f has angular limit τ,
  f′ has angular limit β(τ), (1 − |f(0)|)/(1 + |f(0)|) ≤ β(τ) ≤ 1, and τ is the only boundary
  point σ at which f has angular limit σ and β(σ) ≤ 1.
- **Denjoy–Wolff.** If f has no fixed point in D, the iterates of f converge to the Wolff point
  locally uniformly on D. If f fixes a point of D and is not an automorphism, the iterates
  converge locally uniformly to that point.

Along the way the roadmap proves the boundary Schwarz inequalities: the lower bound
(1 − |f(0)|)/(1 + |f(0)|) for the quotient (1 − |f(z)|)/(1 − |z|), with its equality case; the
bound β(σ) ≥ 1 when f(0) = 0 and f has a unimodular radial limit at σ, with equality only for a
rotation; and, when f has unimodular radial limits τ₁, τ₂ at distinct boundary points σ₁, σ₂,
the two-point inequality β(σ₁) β(σ₂) ≥ |τ₁ − τ₂|² / |σ₁ − σ₂|², with equality only for an
automorphism.

It builds on Mathlib's Schwarz lemma and Stolz sets, and on the Tau Ceti library's conformal
mapping files: the Schwarz–Pick lemma for the pseudo-hyperbolic and hyperbolic distances, the
classification of disc automorphisms, the holomorphic inverse function theorem, Montel's theorem
and Rouché's theorem.

Layer 1 defines horocycles, Stolz regions, angular limits and the dilation coefficient, and
proves the boundary Schwarz inequality. Layer 2 is Julia's lemma. Layer 3 is the theory of the
angular derivative. Layer 4 is Wolff's lemma and the Denjoy–Wolff theorem.

## Conventions

- D is the open unit disc `ball (0 : ℂ) 1`. A holomorphic self-map of D is `f : ℂ → ℂ` with
  `DifferentiableOn ℂ f (ball 0 1)` and `MapsTo f (ball 0 1) (ball 0 1)`; its values off D play
  no role. Every theorem below assumes these two hypotheses and they are not repeated.
- An automorphism of D is a holomorphic self-map with `BijOn f (ball 0 1) (ball 0 1)`.
- A boundary point is `σ : ℂ` with `‖σ‖ = 1`; every statement about a boundary point assumes it.
- The horocycle quantity of `z ∈ D` at a boundary point `σ` is `|σ − z|² / (1 − |z|²)`.
- The dilation coefficient takes values in `ℝ≥0∞`; where it is finite, statements use its real
  value `(boundaryDilation f σ).toReal`.
- The radial limit of `f` at `σ` is the limit of `f (r σ)` as the real number `r` tends to `1`
  from below (the filter `𝓝[<] 1`).
- Iterates are `f^[n]`, with `f^[0] = id`. Locally uniform convergence on D is Mathlib's
  `TendstoLocallyUniformlyOn` over `atTop`.

## Layer 1: Horocycles, Stolz regions and the boundary dilation coefficient

### 1.1 Horocycles

Define `horodisc σ R` as the set of `z` with `‖z‖ < 1` and `|σ − z|² / (1 − |z|²) < R`
(Abate, §1.2.1, p. 37–38).

- For `‖σ‖ = 1` and `R > 0` it is the open Euclidean disc of centre `σ / (1 + R)` and radius
  `R / (1 + R)`, internally tangent to the unit circle at `σ`; its Euclidean diameter is
  `2R / (1 + R)`. For `R ≤ 0` it is empty.
- The horocycles at `σ` increase with `R`, and the intersection over `R > 0` of their closures is
  `{σ}`.

**Checks.**

- With `σ = 1` and `z = x + iy`: `|1 − z|² − R(1 − |z|²) = (1 + R)(|z − 1/(1 + R)|² − (R/(1 + R))²)`
  as polynomials in `x`, `y`, `R`; this is the tangent-disc description.
- For `z_ν = (ν − 1)σ/(ν + 1)` the horocycle quantity is `4/((ν + 1)² − (ν − 1)²) = 1/ν`.

### 1.2 Stolz regions

Define `stolzRegion σ M` as the set of `z` with `‖z‖ < 1` and `|σ − z| < M (1 − |z|)` (Abate,
(1.2.16), p. 43). It is empty for `M ≤ 1`, because `|σ − z| ≥ 1 − |z|`, and `stolzRegion 1 M` is
Mathlib's `Complex.stolzSet M` by definition.

### 1.3 Angular limits

Define `HasNontangentialLimit g σ L` to mean: for every real `M`, `g z → L` as `z → σ` inside
`stolzRegion σ M` (the filter `𝓝[stolzRegion σ M] σ`). For `M ≤ 1` the condition is empty; for
`M > 1` the point `σ` is in the closure of the region, so the condition is the usual angular
limit (Abate, p. 43–44).

### 1.4 The boundary dilation coefficient

Define `boundaryDilation f σ`, in `ℝ≥0∞`, as the `liminf` of
`ENNReal.ofReal ((1 − |f z|)/(1 − |z|))` along `𝓝[ball 0 1] σ`
(Abate, (1.2.8), p. 40, and Proposition 1.2.6, p. 42, which identifies it
with the horocycle constant of (1.2.13)–(1.2.14); that identification is 2.3 below).

- By 1.5 it is at least `(1 − |f 0|)/(1 + |f 0|)`, so it is positive.

**Checks.**

- `f(z) = (1 + z)/2` at `σ = 1`: the radial quotient `(1 − (1 + r)/2)/(1 − r)` equals `1/2` for
  every `r`, and `|1 + z| ≤ 1 + |z|` gives `1 − |f z| ≥ (1 − |z|)/2` on D, so `β(1) = 1/2`.
- `f(z) = 3z²/4` at `σ = 1`: `|f| ≤ 3/4` on D, so the quotient is at least `(1/4)/(1 − |z|)` and
  `β(1) = ∞`.

### 1.5 The boundary Schwarz inequality

`boundarySchwarz`: for `z ∈ D`,
`(1 − |f 0|)/(1 + |f 0|) ≤ (1 − |f z|)/(1 − |z|)`, and for `z ≠ 0` equality holds if and only if
there is `c` with `|c| = 1` and `f w = c w` for all `w ∈ D`.

(Abate, Lemma 1.2.4, p. 40.) The source states the equality case "at one point"; at `z = 0` the
two sides are `1 − |f 0|` and `(1 − |f 0|)/(1 + |f 0|)`, equal exactly when `f 0 = 0`, so the
equality case is stated for `z ≠ 0`.

Route. Write `a = f 0` and `d(w)` for the hyperbolic distance from `w` to `0`, which is
`½ log((1 + |w|)/(1 − |w|))`. By the triangle inequality and the Schwarz–Pick lemma for the
hyperbolic distance, `d(f z) ≤ d(a) + d(f z, f 0) ≤ d(a) + d(z)`. Exponentiating,
`(1 + |f z|)/(1 − |f z|) ≤ (1 + t)/(1 − t)` with `t = (|a| + |z|)/(1 + |a||z|)`, and since
`x ↦ (1 + x)/(1 − x)` is increasing on `[0, 1)`, `|f z| ≤ t`. Hence
`1 − |f z| ≥ (1 − |a|)(1 − |z|)/(1 + |a||z|) ≥ (1 − |z|)(1 − |a|)/(1 + |a|)`. If equality holds
at `z ≠ 0`, the second step forces `|a||z| = |a|`, so `a = 0`, and the first gives `|f z| = |z|`;
then `‖dslope f 0 z‖ = 1` and Mathlib's equality case of the Schwarz lemma gives `f w = c w` with
`|c| = 1`. Conversely a rotation has `f 0 = 0` and quotient `1`.

*Needs:* Tau Ceti `TauCeti.hyperbolicDist_map_le`, `TauCeti.hyperbolicDist_zero_right_eq_half_log`
(the triangle inequality is that of the metric space `TauCeti.PoincareDisc`); Mathlib
`Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div'`.

**Checks.**

- `f(z) = z/2` at `z = 0`: both sides equal `1`, and `f` is not a rotation; at `z = 1/2` the
  quotient is `(3/4)/(1/2) = 3/2 > 1`.

### Examples

- For a rotation `f(z) = c z` the quotient is `1` everywhere and `β(σ) = 1` at every boundary
  point.
- For `f(z) = z²` and `σ = 1` the radial quotient is `(1 − r²)/(1 − r) = 1 + r`, tending to `2`.

### Dependencies

Mathlib (`Complex.stolzSet`, `Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div'`);
Tau Ceti hyperbolic distance (`TauCeti.hyperbolicDist_map_le`,
`TauCeti.hyperbolicDist_zero_right_eq_half_log`).

## Layer 2: Julia's lemma

### 2.1 Julia's lemma

`julia_lemma`: if `β = β(σ)` is finite, there is a unique boundary point `τ` such that for every
`R > 0`, `f` maps `horodisc σ R` into `horodisc τ (β R)`.

(Abate, Theorem 1.2.5, p. 40–41, which states it as the pointwise inequality
`|τ − f z|²/(1 − |f z|²) ≤ β |σ − z|²/(1 − |z|²)` for `z ∈ D`; the two forms are equivalent
because `β > 0`.)

Route (Abate's). The Schwarz–Pick lemma in the form `1 − p(f z, f w)² ≥ 1 − p(z, w)²`, with the
closed form `1 − p(z, w)² = (1 − |z|²)(1 − |w|²)/|1 − w̄ z|²`, gives
`|1 − conj(f w) f z|²/(1 − |f z|²) ≤ [(1 − |f w|²)/(1 − |w|²)] · |1 − w̄ z|²/(1 − |z|²)`. Choose
`w_ν → σ` in D with `(1 − |f w_ν|)/(1 − |w_ν|) → β`; then `|f w_ν| → 1`, and after passing to a
subsequence `f w_ν → τ` with `|τ| = 1`. Since `(1 − |f w|²)/(1 − |w|²)` is the quotient times
`(1 + |f w|)/(1 + |w|)`, the limit gives the pointwise inequality, and with `β > 0` (1.4) it gives
the horocycle form. Uniqueness: `horodisc σ R` is not empty, and for distinct `τ₁`, `τ₂` the
horocycles of radius `βR` at `τ₁` and `τ₂` are disjoint once their diameter `2βR/(1 + βR)` is
less than `|τ₁ − τ₂|/2`.

*Needs:* Tau Ceti `TauCeti.pseudoHyperbolicExpr_map_le`, `TauCeti.one_sub_pseudoHyperbolicExpr_sq`;
1.1, 1.4, 1.5.

**Checks.**

- `f(z) = (1 + z)/2`, `σ = τ = 1`, `β = 1/2`: after clearing the positive denominators,
  `½ |1 − z|² (1 − |f z|²) − |1 − f z|² (1 − |z|²) = |1 − z|⁴/8 ≥ 0` as a polynomial identity in
  `x`, `y`.

### 2.2 The equality case of Julia's lemma

`julia_eq_iff_bijOn`: let `β = β(σ)` be finite and let `τ` be a boundary point with
`|τ − f z|²/(1 − |f z|²) ≤ β |σ − z|²/(1 − |z|²)` for all `z ∈ D`. Then equality holds at some
point of D if and only if `f` is an automorphism of D.

(Abate, Theorem 1.2.5, last assertion, p. 40–41.)

Route. For `|τ| = 1` and `w ∈ D`, `Re((τ + w)/(τ − w)) = (1 − |w|²)/|τ − w|²`, so the hypothesis
says that `G(z) = (σ + z)/(β(σ − z)) − (τ + f z)/(τ − f z)` is holomorphic on D with `Re G ≤ 0`.
If equality holds at `z₀`, then `Re G` attains its maximum `0` at `z₀`; `exp ∘ G` has maximal
norm `1` at `z₀`, hence is constant by the maximum modulus principle, so `G` is a constant `ic`
with `c` real (D is connected and `G` is continuous). Then
`(τ + f z)/(τ − f z) = (σ + z)/(β(σ − z)) − ic`; the maps `z ↦ (σ + z)/(σ − z)` and
`w ↦ (τ + w)/(τ − w)` are bijections of D onto the right half-plane, and `u ↦ u/β − ic` is a
bijection of the right half-plane, so `f` is a bijection of D. Conversely, if `f` is an
automorphism, its inverse is holomorphic on D (Tau Ceti's holomorphic inverse function theorem)
and maps D into D, so the Schwarz–Pick inequality holds in both directions and is an equality.
The limit argument of 2.1 then gives equality at every point with the constant `β` and the point
`lim f w_ν`, which is `τ` by the uniqueness in 2.1.

*Needs:* Mathlib `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`; Tau Ceti
`DifferentiableOn.invFunOn`, `TauCeti.pseudoHyperbolicExpr_map_le`; 2.1.

**Checks.**

- `φ(z) = (2z + 1)/(z + 2)`, an automorphism with `φ(±1) = ±1` and `φ′(z) = 3/(z + 2)²`: with
  `σ = τ = 1` and `β = φ′(1) = 1/3`, the numerator of
  `|1 − φ z|²(1 − |z|²) − ⅓ |1 − z|²(1 − |φ z|²)` is identically `0`.
- `f(z) = (1 + z)/2` is not an automorphism, and the defect `|1 − z|⁴/8` of 2.1 never vanishes on
  D.

### 2.3 The dilation coefficient as the best horocycle constant

`boundaryDilation_eq_iInf_iSup`: `β(σ)` equals the infimum over boundary points `τ` of the
supremum over `z ∈ D` of `[|τ − f z|²/(1 − |f z|²)] / [|σ − z|²/(1 − |z|²)]`, in `[0, ∞]`.

(Abate, (1.2.13), (1.2.14) and Proposition 1.2.6, p. 41–42.)

Route (Abate's). Write `B` for the right side. If `β(σ)` is finite, 2.1 gives a `τ` whose
supremum is at most `β(σ)`, so `B ≤ β(σ)`; this is trivial when `β(σ) = ∞`. Conversely let
`B < B′ < ∞` and `τ` with supremum at most `B′`. The points `z_ν = (ν − 1)σ/(ν + 1)` have
horocycle quantity `1/ν` (Check of 1.1), so `f z_ν` lies in the closure of `horodisc τ (B′/ν)`,
whose diameter is `2B′/(B′ + ν)`; hence `1 − |f z_ν| ≤ |τ − f z_ν| ≤ 2B′/(B′ + ν)`, while
`1 − |z_ν| = 2/(ν + 1)`. The quotient along `z_ν` is at most `B′(ν + 1)/(B′ + ν) → B′`, so
`β(σ) ≤ B′`, and `β(σ) ≤ B`.

*Needs:* 1.1, 2.1.

### Examples

- `f(z) = (1 + z)/2` at `σ = 1`: the supremum at `τ = 1` is `1/2`, attained in the limit along
  the radius; so `β(1) = 1/2` and the Julia point is `1`.
- Abate's example `f(z) = (1 + 3z²)/(3 + z²)` (p. 52): `|3 + z²|² − |1 + 3z²|² = 8(1 − |z|⁴)`, so
  `f` maps D into D; `f(1) = 1`, `f′(1) = 1`, and `f` is not an automorphism (`f(−1) = f(1)`).

### Dependencies

Layer 1; Tau Ceti Schwarz–Pick (`TauCeti.pseudoHyperbolicExpr_map_le`,
`TauCeti.one_sub_pseudoHyperbolicExpr_sq`), the holomorphic inverse (`DifferentiableOn.invFunOn`);
Mathlib maximum modulus (`Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`).

## Layer 3: Angular derivatives

### 3.1 The Julia–Wolff–Carathéodory theorem

`julia_wolff_caratheodory`: let `β = β(σ)` be finite and `τ` a boundary point with
`f (horodisc σ R) ⊆ horodisc τ (β R)` for all `R > 0`. Then `f` has angular limit `τ` at `σ`, and
`(τ − f z)/(σ − z)` and `f′` both have angular limit `β τ σ̄` at `σ`.

(Abate, Theorem 1.2.7, p. 44–45; a second proof through the Herglotz representation is on
p. 48–50.)

Route (Abate's). By 2.1 the hypothesis characterises `τ` and gives the pointwise inequality,
which in the notation of 2.2 says that `H = β(τ + f)/(τ − f) − (σ + z)/(σ − z)` has `Re H ≥ 0`.
Then `F = τ(H − 1)/(H + 1)` satisfies `(τ + F)/(τ − F) = H` and `|F| ≤ 1`. If `|F| = 1` somewhere,
`F` is constant, equality holds in Julia's inequality, `f` is the Möbius map of 2.2 and the
limits are computed directly. Otherwise `F` is a self-map of D, and the infimum formula of 2.3
applied to `F` shows `(1 − |z|)/(1 − |F z|) → 0` as `z → σ`. Solving for `f` gives the angular
limits of `f` and of the difference quotient. Differentiating the defining identity and using
the Schwarz–Pick bound `|F′|/(1 − |F|²) ≤ 1/(1 − |z|²)` gives, on `stolzRegion σ M`,
`|β τ σ̄ f′(z) ((σ − z)/(τ − f z))² − 1| ≤ 2M² (1 − |z|)/(1 − |F z|) → 0`,
which is the angular limit
of `f′`.

*Needs:* Tau Ceti `TauCeti.norm_deriv_div_one_sub_norm_sq_le`; Mathlib
`Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`; 1.2, 1.3, 2.1, 2.2, 2.3.

**Checks.**

- Rotation `f(z) = iz`, `σ = 1`, `τ = i`, `β = 1`: the difference quotient `(i − iz)/(1 − z)` is
  the constant `i = β τ σ̄`; the conjugate convention `β σ τ̄ = −i` is wrong.
- `φ(z) = (2z + 1)/(z + 2)` at `σ = τ = 1`: `φ′(1) = 1/3 = β(1)`, a positive real number as the
  theorem says for `τ = σ`.

### 3.2 The radial derivative computes the dilation coefficient

`boundaryDilation_eq_limsup_norm_deriv`: if `limsup_{r → 1⁻} |f(rσ)| = 1`, then
`β(σ) = limsup_{r → 1⁻} |f′(rσ)|` in `[0, ∞]`.

(Abate, Proposition 1.2.8, p. 45–46.)

Route (Abate's). If `β(σ)` is finite, 3.1 gives the angular, hence radial, limit `β τ σ̄` of
`f′`, whose norm is `β(σ)`. If `β(σ) = ∞` and the limsup were a finite `M`, then `|f′(rσ)| ≤ M′`
for `r` near `1`, so `f(rσ)` is Cauchy as `r → 1`, its limit `τ` is unimodular by the hypothesis,
and `|τ − f(rσ)| ≤ M′(1 − r)`; then `β(σ) ≤ liminf (1 − |f(rσ)|)/(1 − r) ≤ M′`, a contradiction.

*Needs:* 3.1.

**Checks.**

- `f(z) = 3z²/4`: `limsup |f(r)| = 3/4`, `β(1) = ∞` (Check of 1.4) and `limsup |f′(r)| = 3/2`; the
  hypothesis on `|f(rσ)|` cannot be dropped.
- `f(z) = z²` at `σ = 1`: `|f(r)| → 1`, `f′(r) = 2r → 2 = β(1)`.

### 3.3 The boundary Schwarz lemma at an interior fixed point

`one_le_boundaryDilation_of_map_zero`: if `f 0 = 0`, `τ` is a boundary point and `f(rσ) → τ` as
`r → 1⁻`, then `β(σ) ≥ 1`, and `β(σ) = 1` if and only if `f z = τ σ̄ z` for all `z ∈ D`.

(Abate, Corollary 1.2.10, p. 46.)

Route (Abate's). The bound is 1.5 with `f 0 = 0`. If `β(σ) = 1`, let `τ′` be the point of 2.1,
so `f(horodisc σ R) ⊆ horodisc τ′ R`. For `R < 1` the point `z₀` of the closed horocycle at `σ`
closest to `0` has `|z₀| = (1 − R)/(1 + R)`; `f z₀` lies in the closure of `horodisc τ′ R`, all of
whose points have norm at least `|z₀|`, while `|f z₀| ≤ |z₀|` by the Schwarz lemma. So
`|f z₀| = |z₀|` with `z₀ ≠ 0`, and the equality case of the Schwarz lemma gives `f z = c z` with
`|c| = 1`; the radial limit `c σ = τ` gives `c = τ σ̄`. Conversely `f z = τ σ̄ z` has quotient
`1`.

*Needs:* Mathlib `Complex.norm_le_norm_of_mapsTo_ball`,
`Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div'`; 1.5, 2.1.

**Checks.**

- `f(z) = z²`, `σ = τ = 1`: `β(1) = 2 > 1`; `f(z) = iz`, `σ = 1`, `τ = i`: `β(1) = 1` and
  `f z = τ σ̄ z`.

### 3.4 The two-point boundary Schwarz inequality

`two_point_boundarySchwarz`: let `σ₁ ≠ σ₂` and `τ₁`, `τ₂` be boundary points with
`f(r σⱼ) → τⱼ` as `r → 1⁻`. Then `|τ₁ − τ₂|²/|σ₁ − σ₂|² ≤ β(σ₁) β(σ₂)` in `[0, ∞]`, with equality
if and only if `f` is an automorphism of D.

(Abate, Theorem 1.2.11, p. 47; there `σ₂ = e^{iφ} σ₁`, `τ₂ = e^{iψ} τ₁` and the left side is
`(sin(ψ/2)/sin(φ/2))²`, which is the same number because `|e^{iθ} − 1| = 2|sin(θ/2)|`.)

Route (Abate's). If some `β(σⱼ)` is infinite or `τ₁ = τ₂` there is nothing to prove for the
inequality. Otherwise take automorphisms `γ₁`, `γ₂` with `γ₁(1) = σ₁`, `γ₁(−1) = σ₂`,
`γ₂(1) = τ₁`, `γ₂(−1) = τ₂`; then `|γ₁′(1) γ₁′(−1)| = |σ₁ − σ₂|²/4` and
`|γ₂′(1) γ₂′(−1)| = |τ₁ − τ₂|²/4`. For `g = γ₂⁻¹ ∘ f ∘ γ₁` the horocycle transformation rule
(Abate, Proposition 1.2.3: an automorphism maps `E(τ, R)` onto `E(γ(τ), α R)` with an explicit
`α`) and 2.3 give `β_g(1) β_g(−1) = [|σ₁ − σ₂|²/|τ₁ − τ₂|²] β(σ₁) β(σ₂)`. Since `g(0)` lies in the
closures of `E(1, β_g(1))` and `E(−1, β_g(−1))`, two discs centred on the real axis that meet only
if the product of the radii is at least `1`, `β_g(1) β_g(−1) ≥ 1`. Equality puts `g(0)` on the
boundary of `E(1, β_g(1))`, which is equality in Julia's inequality, so `g` and `f` are
automorphisms by 2.2. Conversely, for an automorphism `β(σⱼ) = |f′(σⱼ)|` and
`|f(a) − f(b)|² = |f′(a)||f′(b)||a − b|²` for a Möbius map of the circle.

*Needs:* 2.1, 2.2, 2.3; Tau Ceti
`TauCeti.exists_eqOn_ball_unitDiscStandardAutomorphismFormula_or_conj_of_pseudoHyperbolicExpr_map_eq`
(automorphisms are Möbius maps).

**Checks.**

- `φ(z) = (2z + 1)/(z + 2)` with `σ₁ = τ₁ = 1`, `σ₂ = τ₂ = −1`: `|2|²/|2|² = 1 = (1/3) · 3`,
  equality for an automorphism; and `|φ(a) − φ(b)|² = |φ′(a)||φ′(b)||a − b|²` at three pairs of
  rational points of the circle.
- `f(z) = z²` with `σ₁ = 1`, `σ₂ = i`, `τ₁ = 1`, `τ₂ = −1`: left side `4/2 = 2`, right side
  `2 · 2 = 4`; strict, and `z²` is not an automorphism.

### Examples

- The Julia point of `(1 + z)/2` at `1` is `1`, its angular derivative there is `1/2`.
- Abate's `(1 + 3z²)/(3 + z²)` maps `−1` and `1` to `1` with `f′(−1) = −1`: at `σ = −1` the
  angular derivative is `−1 = β τ σ̄` with `β = 1`, `τ = 1`, `σ = −1`.

### Dependencies

Layers 1 and 2; Tau Ceti Schwarz–Pick for derivatives (`TauCeti.norm_deriv_div_one_sub_norm_sq_le`)
and the classification of automorphisms; Mathlib Schwarz lemma and maximum modulus.

## Layer 4: Wolff's lemma and the Denjoy–Wolff theorem

### 4.1 Wolff's lemma

`wolff_lemma`: if `f z ≠ z` for every `z ∈ D`, there is a unique boundary point `τ` such that
`f (horodisc τ R) ⊆ horodisc τ R` for every `R > 0`.

(Abate, Theorem 1.2.14, p. 51; the pointwise form is
`|τ − f z|²/(1 − |f z|²) ≤ |τ − z|²/(1 − |z|²)`.)

Route. Existence (Abate's, with Rouché in place of Abate's Corollary 1.1.34): for `r_ν ↑ 1` the
map `r_ν f` has a fixed point `w_ν ∈ D`: on the circle of radius `s` with `r_ν < s < 1`,
`|r_ν f(z)| < r_ν < s = |z|`, so by Rouché `z − r_ν f(z)` has a zero in `ball 0 s`. A subsequence
of `w_ν` converges to some `τ` with `|τ| ≤ 1`; if `|τ| < 1` then `f τ = lim r_ν f(w_ν) = τ`,
excluded, so `|τ| = 1`. The Schwarz–Pick inequality for `r_ν f` at `w_ν` reads
`|1 − w̄_ν r_ν f(z)|²/(1 − |r_ν f(z)|²) ≤ |1 − w̄_ν z|²/(1 − |z|²)`; letting `ν → ∞` gives the
pointwise inequality, hence the horocycle form. Uniqueness: for `τ ≠ τ₁`, the closed horocycles
of equal radius `ρ/(1 − ρ)` at `τ` and `τ₁` are the closed discs of radius `ρ` centred at
`(1 − ρ)τ` and `(1 − ρ)τ₁`; they touch exactly when `(1 − ρ)|τ − τ₁| = 2ρ`, which has one solution
`ρ ∈ (0, 1)`, at the single common point `p = (1 − ρ)(τ + τ₁)/2 ∈ D`. The pointwise inequality
for both centres maps each closed horocycle into itself, so `f p = p`, excluded.

*Needs:* Tau Ceti `TauCeti.rouche_add_exists_eq_zero_iff`, `TauCeti.pseudoHyperbolicExpr_map_le`,
`TauCeti.one_sub_pseudoHyperbolicExpr_sq`; 1.1.

**Checks.**

- `φ(z) = (2z + 1)/(z + 2)` has fixed points `±1` only, so none in D; the Check of 2.2 shows
  `|1 − φ z|²/(1 − |φ z|²) = ⅓ |1 − z|²/(1 − |z|²)`, so `1` satisfies the conclusion.
- `f(z) = (1 + z)/2` has the single fixed point `1`; Julia's inequality at `σ = τ = 1` with
  `β = 1/2` (2.1) gives the conclusion at `τ = 1`.

### 4.2 The Wolff point

`wolffPoint_boundary_behaviour`: let `f` have no fixed point in D and let `τ` be its Wolff point
(the point of 4.1). Then `f` has angular limit `τ` at `τ`, `f′` has angular limit `β(τ)` at `τ`,
`(1 − |f 0|)/(1 + |f 0|) ≤ β(τ) ≤ 1`, and every boundary point `σ` at which `f` has angular limit
`σ` and `β(σ) ≤ 1` equals `τ`.

(Abate, Corollary 1.2.16, p. 52, which phrases the last clause with the angular limit of `|f′|`
in place of `β(σ)`; by 3.1 these agree when either is finite.)

Route. Along `z = rτ` the horocycle quantity is `(1 − r)/(1 + r)`; the pointwise form of 4.1 and
`|τ − w| ≥ 1 − |w|` give `(1 − |f(rτ)|)/(1 + |f(rτ)|) ≤ (1 − r)/(1 + r)`, so `|f(rτ)| ≥ r` and the
quotient at `rτ` is at most `1`: `β(τ) ≤ 1`. The same points `f(rτ)` lie in closures of horocycles
at `τ` shrinking to `τ`, so `f(rτ) → τ`. By 3.1 with the point `τ′` of 2.1, `f` has angular, hence
radial, limit `τ′`, so `τ′ = τ`, and 3.1 gives the limit `β(τ) τ τ̄ = β(τ)` of `f′`. The lower
bound is 1.5. For the last clause, 3.1 at `σ` shows the Julia point of `σ` is `σ`, so
`f(horodisc σ R) ⊆ horodisc σ (β(σ) R) ⊆ horodisc σ R`, and uniqueness in 4.1 gives `σ = τ`.

*Needs:* 1.5, 2.1, 3.1, 4.1.

**Checks.**

- `φ(z) = (2z + 1)/(z + 2)`: `β(1) = 1/3`, `β(−1) = 3`, `φ(0) = 1/2`, and the lower bound
  `(1 − 1/2)/(1 + 1/2) = 1/3` is attained; `−1` is a boundary fixed point with `β > 1`.
- Abate's `(1 + 3z²)/(3 + z²)`: its fixed points are the roots of `(z − 1)³`, its Wolff point is
  `1` and `β(1) = 1`, although it is not an automorphism (Abate, p. 52).

### 4.3 The Denjoy–Wolff theorem

`denjoy_wolff`: if `f` has no fixed point in D and `τ` is its Wolff point, then `f^[n] → τ`
locally uniformly on D.

(Abate, Theorem 1.3.9, p. 65; Abate's second proof is on p. 66–67.)

Route. The iterates take values in D, so by Montel's theorem every subsequence of `f^[n]` has a
further subsequence converging locally uniformly on D to some `h`; it suffices that every such
`h` is the constant `τ` (then the whole sequence converges uniformly on each compact subset).
By 4.1 the iterates map each horocycle at `τ` into itself, so `h` maps it into its closure.

- If `h` is constant `c`: `|c| < 1` would give `f c = lim f(f^[n_ν] c) = lim f^[n_ν](f c) = c`,
  excluded; and `c` lies in the closure of every horocycle at `τ`, whose intersection over `R` is
  `{τ}`, so `c = τ`.
- If `h` is not constant, `h` maps D into D (maximum modulus). If `f` is not an automorphism,
  Schwarz–Pick is strict for `f` (Tau Ceti's dichotomy: strict contraction or isometry of the
  Poincaré disc), and for `z₁`, `z₂` with `h z₁ ≠ h z₂` the hyperbolic distances
  `d(f^[n] z₁, f^[n] z₂)` decrease to `δ = d(h z₁, h z₂) > 0`, while along `n_ν + 1` they tend to
  `d(f(h z₁), f(h z₂)) < δ`, a contradiction (Abate, p. 66).
- If `f` is an automorphism, 2.2 makes Julia's inequality at `σ = τ` an equality with constant
  `β = β(τ) ≤ 1` (4.2). If `β < 1`, `f^[n]` maps `horodisc τ R` into `horodisc τ (βⁿ R)`, whose
  points are within `2βⁿR/(1 + βⁿR)` of `τ`, so `f^[n] → τ` uniformly on each horocycle, and every
  compact subset of D lies in one. If `β = 1`, `f` maps each horocycle boundary
  `{z ∈ D : |τ − z|²/(1 − |z|²) = R}`, an open circular arc with both ends at `τ`, onto itself
  homeomorphically (its inverse satisfies the same equality) and without fixed points. A
  fixed-point-free homeomorphism of an open arc is increasing for a parametrisation by `ℝ`, and
  its orbits tend to one end of the arc, so `f^[n] z → τ` for every `z`, and every limit `h` is
  the constant `τ`.

*Needs:* Tau Ceti `TauCeti.montel`, `TauCeti.PoincareDisc.forall_dist_lt_or_isometry`,
`TauCeti.hyperbolicDist_map_le`; Mathlib `tendstoLocallyUniformlyOn_iff_forall_isCompact`; 1.1,
2.1, 2.2, 4.1, 4.2.

**Checks.**

- `f(z) = (1 + z)/2`: `f^[n](z) = 1 + (z − 1)/2ⁿ` (checked exactly for `n = 5`), which tends to
  the Wolff point `1` uniformly on D.
- `φ(z) = (2z + 1)/(z + 2)` is a hyperbolic automorphism with `β(1) = 1/3`, the case `β < 1` of
  the route.

### 4.4 The interior case

`tendstoLocallyUniformlyOn_iterate_of_isFixedPt`: if `f z₀ = z₀` for some `z₀ ∈ D` and `f` is not
an automorphism of D, then `f^[n] → z₀` locally uniformly on D.

(Abate, Theorem 1.3.7 (i), p. 64, for the disc, and Theorem 1.3.9, p. 65.)

Route. Let `γ` be the disc automorphism `z ↦ (z − z₀)/(1 − z̄₀ z)`, with inverse
`z ↦ (z + z₀)/(1 + z̄₀ z)`, and `g = γ ∘ f ∘ γ⁻¹`, a holomorphic self-map with `g 0 = 0` that is not
an automorphism. Then `q(z) = g(z)/z` (with `q(0) = g′(0)`) is holomorphic with `|q| ≤ 1` by the
Schwarz lemma, and `|q| < 1` on D: otherwise `q` is a unimodular constant by the maximum modulus
principle and `g` is a rotation. On `closedBall 0 s` with `s < 1`, `c_s = max |q| < 1`, so
`|g^[n] z| ≤ c_sⁿ s` there. Every compact `K ⊆ D` has `γ(K) ⊆ closedBall 0 s` for some `s < 1`,
and `f^[n] = γ⁻¹ ∘ g^[n] ∘ γ` on D, so `f^[n] → γ⁻¹(0) = z₀` uniformly on `K` by uniform continuity
of `γ⁻¹` on `closedBall 0 s`.

*Needs:* Mathlib `Complex.norm_le_norm_of_mapsTo_ball`,
`Complex.eqOn_of_isPreconnected_of_isMaxOn_norm`, `tendstoLocallyUniformlyOn_iff_forall_isCompact`.

**Checks.**

- `f(z) = z/2`: `f^[n] z = z/2ⁿ → 0`.
- `f(z) = iz` fixes `0`, is an automorphism, and `f^[n] z = iⁿ z` does not converge for `z ≠ 0`;
  the hypothesis "not an automorphism" cannot be dropped.

### Examples

- Hyperbolic: `(1 + z)/2` and `(2z + 1)/(z + 2)`, Wolff point `1`, `β = 1/2` and `1/3`.
- Parabolic, not an automorphism: `(1 + 3z²)/(3 + z²)`, Wolff point `1`, `β = 1`.
- Interior: `z/2` and `z²`, limit `0`.

### Dependencies

Layers 1–3; Tau Ceti Montel, Rouché and Schwarz–Pick files; Mathlib Schwarz lemma, maximum modulus
and locally uniform convergence.

## Scope and ownership

This roadmap owns the four definitions of Layer 1 and the twelve theorems above. Already in the
libraries and used, not restated: the Schwarz lemma and its equality case, Stolz sets (Mathlib);
the Schwarz–Pick lemma for the pseudo-hyperbolic and hyperbolic distances, the Poincaré disc as a
metric space, the classification of disc automorphisms and isometries, the theorem that a
holomorphic self-map of D with two fixed points in D is the identity, the holomorphic inverse
function theorem, Montel's theorem and Rouché's theorem (Tau Ceti). The horodiscs of Tau Ceti's
Fuchsian-group files live in the upper half-plane at cusps of a Fuchsian group and are not used.

Not treated: the equality case of Wolff's lemma (parabolic automorphisms), Valiron's and
Pommerenke's models for the hyperbolic and parabolic cases (hyperbolic step, rates of convergence
of the iterates), Koenigs linearisation, the upper half-plane versions (Abate, Corollary 1.2.12,
Proposition 1.2.17), the Herglotz-measure interpretation of `β`, one-parameter semigroups,
commuting maps, iteration on other hyperbolic domains and Riemann surfaces, several complex
variables, and composition operators.

**Prior formalization.** No Lean development of Julia's lemma, angular derivatives, Wolff's lemma
or the Denjoy–Wolff theorem was found in the repositories searched: lean-CA, lean-CKMA, lean-NASC,
atlas-lean, lean-pool, math-proof/lemma, Math-Formalization, formal-conjectures, physlib, cslib,
MCMC and SpinGlass. Related work:

- [lean-CA](https://github.com/bjbraams/lean-CA) by Bastiaan Braams (Apache-2.0; read at commit
  `bf70bd0`): `ComplexAnalysis/SchwarzPick.lean` restates Tau Ceti's Schwarz–Pick lemma in its own
  notation (`Complex.norm_discMobius_apply_apply_le`, `Complex.norm_deriv_div_one_sub_normSq_le`);
  disc automorphisms, Montel and Hurwitz files; nothing on horocycles, angular limits of self-maps
  or iteration.
- [lean-CKMA](https://github.com/bjbraams/lean-CKMA) by Bastiaan Braams (Apache-2.0; read at
  commit `a3d5c53`): `CKMA/Dynamics/Complex/Linearization/Koenigs.lean` proves Koenigs
  linearisation of a germ at an attracting or repelling fixed point
  (`CKMA.exists_koenigsCoordinate_of_norm_lt_one`); `Boettcher.lean`, `PolynomialJulia.lean` and
  `Mandelbrot.lean` treat polynomial dynamics. These are local or polynomial results, not
  iteration of disc self-maps. Its `CKMA/Analysis/Complex/Hardy.lean` defines
  `CKMA.HasNontangentialLimit` as convergence within every closed Stolz angle
  `‖z − ζ‖ ≤ A (1 − ‖z‖)` with `A > 1`, for the boundary values of Hardy functions; the
  file's boundary-realization and factorization theorems are stated with `sorry`. The definition
  of 1.3 here is our own, through the open regions of 1.2, and equivalent to it at boundary
  points.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta; its licence restricts use
  for machine-learning development; read at commit `cdbb4b9ef`):
  `MathlibExt/Analysis/Complex/SchwarzPick.lean` proves the Schwarz–Pick lemma
  (`MathlibExt.Analysis.Complex.SchwarzPick.schwarzPick`), with no `sorry`.
- [lemma](https://github.com/math-proof/lemma) (read at commit `eb705e14d`):
  `Theorem/Analysis/Complex/SchwarzPick.lean` proves the same statement, `schwarzPick`, with no
  `sorry`, and cites atlas-lean's version.

An implementer may reuse the Koenigs files for work beyond this roadmap; the Schwarz–Pick inputs
used here are Tau Ceti's.

## Exact supplier contracts

### From Mathlib

- `Complex.stolzSet` (`Mathlib/Analysis/Complex/AbelLimit.lean`): `stolzSet M` is the set of `z`
  with `‖z‖ < 1` and `‖1 − z‖ < M (1 − ‖z‖)`.
- `Complex.norm_le_norm_of_mapsTo_ball` (`Mathlib/Analysis/Complex/Schwarz.lean`): for `f`
  holomorphic on `ball 0 R`, mapping it into `closedBall 0 R`, with `f 0 = 0` and `‖z‖ < R`,
  `‖f z‖ ≤ ‖z‖`.
- `Complex.affine_of_mapsTo_ball_of_exists_norm_dslope_eq_div'` (same file): for `f` holomorphic
  on `ball c R₁`, mapping it into `closedBall (f c) R₂`, if `‖dslope f c z₀‖ = R₂/R₁` at some
  `z₀ ∈ ball c R₁`, then `f z = f c + (z − c) • C` on the ball with `‖C‖ = R₂/R₁`.
- `Complex.eqOn_of_isPreconnected_of_isMaxOn_norm` (`Mathlib/Analysis/Complex/AbsMax.lean`): a
  holomorphic function on a preconnected open set whose norm attains its maximum is constant.
- `tendstoLocallyUniformlyOn_iff_forall_isCompact`
  (`Mathlib/Topology/UniformSpace/LocallyUniformConvergence.lean`): on an open set of a locally
  compact space, locally uniform convergence is uniform convergence on compact subsets.

### From Tau Ceti

- `TauCeti.pseudoHyperbolicExpr_map_le`
  (`TauCeti/Analysis/Complex/Conformal/SchwarzPick/Basic.lean`):
  for a holomorphic self-map of D and `z`, `w ∈ D`, `p(f z, f w) ≤ p(z, w)`, where
  `TauCeti.pseudoHyperbolicExpr z w = ‖(z − w)/(1 − w̄ z)‖`.
- `TauCeti.one_sub_pseudoHyperbolicExpr_sq`
  (`TauCeti/Analysis/Complex/Conformal/Hyperbolic/ClosedForm.lean`): for `‖z‖ < 1`, `‖w‖ < 1`,
  `1 − p(z, w)² = (1 − ‖z‖²)(1 − ‖w‖²)/‖1 − w̄ z‖²`.
- `TauCeti.hyperbolicDist_map_le` (`…/Conformal/Hyperbolic/Distance.lean`): Schwarz–Pick for the
  hyperbolic distance `TauCeti.hyperbolicDist`, same hypotheses.
- `TauCeti.hyperbolicDist_zero_right_eq_half_log` (`…/Conformal/Hyperbolic/ClosedForm.lean`): for
  `‖z‖ < 1`, the distance from `z` to `0` is `½ log((1 + ‖z‖)/(1 − ‖z‖))`.
- `TauCeti.PoincareDisc.forall_dist_lt_or_isometry` (`…/Conformal/Poincare/SchwarzPick.lean`): a
  self-map of the Poincaré disc represented by a holomorphic `f` is either a strict contraction
  on distinct points or an isometry.
- Classification of `p`-preserving maps,
`TauCeti.exists_eqOn_ball_unitDiscStandardAutomorphismFormula_or_conj_of_pseudoHyperbolicExpr_map_eq`
  (`…/Conformal/Poincare/Isometry/Classification.lean`): a self-map of D preserving `p` is
  `z ↦ u (z − b)/(1 − b̄ z)` or its conjugate, with `‖u‖ = 1`, `‖b‖ < 1`.
- `DifferentiableOn.invFunOn` (`…/Conformal/Inverse/Function.lean`): the inverse of a holomorphic
  injection on an open set is holomorphic on its image.
- `TauCeti.montel` (`…/Conformal/Montel/Basic.lean`): a locally bounded sequence of holomorphic
  maps on an open set has a locally uniformly convergent subsequence with holomorphic limit.
- `TauCeti.rouche_add_exists_eq_zero_iff` (`…/Conformal/Rouche.lean`): for `f`, `g` analytic on a
  neighbourhood of `closedBall c R`, `R > 0`, with `‖g‖ < ‖f‖` on the sphere, `f` has a zero in
  `ball c R` if and only if `f + g` has.

## References

- M. Abate, *Iteration theory of holomorphic maps on taut manifolds*, Mediterranean Press,
  Rende, 1989. Chapters 1.2 (Boundary Schwarz's lemmas) and 1.3 (Iteration theory), open on the
  author's page:
  <https://people.cs.dm.unipi.it/~abate/libri/libriric/files/IterationThTautMan1-2.pdf>,
  <https://people.cs.dm.unipi.it/~abate/libri/libriric/files/IterationThTautMan1-3.pdf>.
