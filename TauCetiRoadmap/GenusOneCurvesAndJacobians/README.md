# Roadmap: genus-one curves and their Jacobians

**Summary.** A smooth projective curve of genus one over a field K need not have a K-rational point,
so it need not be an elliptic curve. It still has a Jacobian, an elliptic curve over K of which it
is a torsor. This roadmap computes that Jacobian explicitly from equations, following Weil and the
classical invariant theory of binary quartics, and then applies the result to genus-one fibrations
over the projective line.

Let K be a field of characteristic different from 2 and 3, and let
`g(x, y) = a x⁴ + b x³y + c x²y² + d xy³ + e y⁴` be a binary quartic over K with invariants
`I = 12ae − 3bd + c²` and `J = 72ace + 9bcd − 27ad² − 27b²e − 2c³` and nonzero discriminant
`Δ = (4I³ − J²)/27`. The curve `C_g : z² = g(x, y)` in the weighted projective plane `ℙ(1, 1, 2)` is a
smooth projective curve of genus one. The first headline theorem (Weil 1954) is that its Jacobian is
the elliptic curve

`E_{I,J} : Y² = X³ − 27 I X − 27 J`,

with j-invariant `j = 256 I³/Δ = 6912 I³/(4I³ − J²)`. The second headline is the explicit covering
map. With the quartic and sextic covariants `g₄`, `g₆` of g,

`π(x : y : z) = (3 g₄(x, y)/(4z²), 27 g₆(x, y)/(8z³))`

is a morphism `C_g → E_{I,J}` defined over K, and over any extension containing a root of g there is
an isomorphism `ψ : C_g → E_{I,J}` with `π = [2] ∘ ψ`. So `C_g` is a 2-covering of its Jacobian, its
torsor class is killed by 2, and `π(C_g(K))` is the coset of `2E(K)` cut out by the quartic's cubic
invariant. The same Jacobian formula, `Y² = X³ − 27c₄X − 54c₆` in Fisher's normalization of the
invariants, is proved for plane cubics and for intersections of two quadrics in `ℙ³`.

The third headline concerns families. A binary quartic with coefficients in `k[t]` and nonzero
discriminant defines a genus-one fibration over `ℙ¹_k`. Its j-map is the rational function
`j(t) = 256 I(t)³/Δ(t)`, and its degree as a map `ℙ¹ → ℙ¹` is
`max(3 deg I, deg Δ) − deg gcd(I³, Δ)`. The Jacobian fibration is the Jacobian elliptic surface of the
minimal Weierstrass data of `Y² = X³ − 27 I(t) X − 27 J(t)` over `ℙ¹`; the roadmap computes their
weight d, which is `χ` of the fibration, and bounds it by the degrees of the coefficients of g. The
roadmap makes these degrees computable: isobaric degree bounds for I, J and Δ, Bézout
certificates for the degree of a given j-map, and a specialization inequality that turns a
computation over a finite field into a lower bound for the degree over a function field.

Neighbouring roadmaps. ArithmeticStatisticsPartI §0.3 and ArithmeticStatisticsPartII §§1.5–1.7
supply the binary quartic, its invariants and covariants, the curve `E_{I,J}`, ternary cubic
invariants and the orbit parametrization of `E(K)/2E(K)`. HyperellipticCurves Layer 0 supplies the
double-cover model in `ℙ(1, 2, 1)` (its `Model K 1`). SchemeAndStackFoundations §3.6 supplies the
Jacobian `Pic⁰` of a curve without a rational point, into which the headline isomorphism maps.
NeronModelsAndSemistableAbelianVarietiesPartII Layers 2 and 4 supply genus-one fibrations and their
minimal regular Jacobian models. The EllipticSurfacesAndUniruledness roadmap supplies Weierstrass
data on `ℙ¹`, Jacobian elliptic surfaces and their invariants; its theorem that a large j-degree
forces positive geometric genus applies to the j-maps computed here.

Guide to the layers. Layer 0 fixes the elliptic curve `E_{I,J}` and its invariants. Layer 1 builds
the curve `C_g`, its isomorphisms and its invariant differential. Layer 2 proves Weil's theorem by
Fisher's twisting argument. Layer 3 builds the 2-covering map. Layer 4 treats plane cubics and
quadric intersections. Layer 5 studies quartic families over `k[t]` and the degrees of their j-maps.
Layer 6 computes the minimal Weierstrass data of the Jacobian fibration of a quartic family.

## Conventions

1. **Fields.** K is a field. Every statement about curves, Jacobians, covering maps and fibrations
   assumes `(2 : K) ≠ 0` and `(3 : K) ≠ 0` unless it says otherwise; coefficient identities
   (invariants, covariants, syzygies, degree bounds) are stated over an arbitrary commutative ring.
   `K^s` is a separable closure, `Γ_K = Gal(K^s/K)`.
2. **Binary quartics.** A binary quartic over a commutative ring R is a coefficient vector
   `g = (a, b, c, d, e) ∈ R⁵` (ArithmeticStatisticsPartI §0.3 `BinaryQuartic R = Fin 5 → R`), in
   descending x-degree: `g(x, y) = a x⁴ + b x³y + c x²y² + d xy³ + e y⁴`. Changes of variables use row
   vectors: `(γ·g)(x, y) = g((x, y)γ)`. The twisted action is `γ ⋆ g = (det γ)⁻² (γ·g)`
   (ArithmeticStatisticsPartII §1.5); it factors through `PGL₂(K)` (Mathlib's
   `Matrix.ProjGenLinGroup`) and fixes I and J.
3. **Invariants and discriminant.** I and J are as in the Summary (ArithmeticStatisticsPartI §0.3,
   `BinaryQuartic.invI`, `BinaryQuartic.invJ`). Δ is the integral sixteen-term discriminant of
   ArithmeticStatisticsPartI §0.3, with `27Δ = 4I³ − J²`; it is the fixed-degree discriminant, so
   `Δ(x³y − xy³) = 4` although `g(X, 1)` has degree three, and `Δ(x⁴ − y⁴) = −256`.
4. **Covariants.** `g₄` (ArithmeticStatisticsPartII `BinaryQuartic.hessian`) and `g₆` are the
   Cremona–Fisher covariants of ArithmeticStatisticsPartII §1.5, with the syzygy
   `27 g₆² = g₄³ − 48 I g² g₄ − 64 J g³`. Under the twisted action, `g₄(γ ⋆ g) = (det γ)⁻² γ·g₄(g)` and
   `g₆(γ ⋆ g) = (det γ)⁻³ γ·g₆(g)`.
5. **The Jacobian curve.** `E_{I,J}` is Mathlib's `WeierstrassCurve` with
   `(a₁, a₂, a₃, a₄, a₆) = (0, 0, 0, −27I, −27J)`, which is Tau Ceti's `WeierstrassCurve.shortCurve
   (−27 * I) (−27 * J)` and ArithmeticStatisticsPartII's `BinaryQuartic.curveIJ I J`. It is not
   Bhargava–Shankar's `y² = x³ − (I/3)x − J/27` ([BS], Theorem 3.2, p. 23), which is isomorphic to it by
   `(x, y) ↦ (x/9, y/27)`.
   Its invariant differential is `ω_E = dX/(2Y)` (Tau Ceti `WeierstrassCurve.Affine.invariantDifferential`).
6. **The curve of a quartic.** `C_g` is the closed subscheme `z² = g(x, y)` of `ℙ(1, 1, 2)_K`, with x, y
   of weight 1 and z of weight 2. It is HyperellipticCurves' weighted-projective model of
   `Model K 1` with `f = g(X, 1) = aX⁴ + bX³ + cX² + dX + e` and `h = 0`, under the renaming of their
   coordinates `(x : y : z)` (weights 1, 2, 1) to our `(x : z : y)`. Points are written `(x : y : z)`
   up to `(x, y, z) ~ (λx, λy, λ²z)`.
7. **Invariant differential of `C_g`.** `ω_g = (y dx − x dy)/z`; on the chart `y = 1` it is `dX/z` with
   `X = x/y`. This is twice Fisher's degree-two differential `z² d(x/z)/(2y)` in his letters
   ([Fi], §5.4).
8. **The covering map.** `π_g(x : y : z) = (3 g₄(x, y)/(4z²), 27 g₆(x, y)/(8z³))` on `z ≠ 0`, extended
   by `π_g = O` on `z = 0`.
9. **Isomorphism of short curves.** For `u ∈ K^×`, `β_u : E_{u⁴I, u⁶J} → E_{I,J}` is
   `(X, Y) ↦ (X/u², Y/u³)` (Tau Ceti `WeierstrassCurve.smul_shortCurve`). It satisfies
   `β_u^* ω_E = u ω_E`.
10. **Genus-one models of degrees 3 and 4.** A ternary cubic U uses the ten coordinates and the
    invariants `c₄(U)`, `c₆(U)` of ArithmeticStatisticsPartII §1.7 (Fisher's normalization, with
    `c₄ = −48A`, `c₆ = −864B` on the Weierstrass cubic `y²z − x³ − Axz² − Bz³`). A quadric
    intersection is an ordered pair `(Q₁, Q₂)` of quaternary quadratic forms; its pencil quartic is
    `F_Q(λ, μ) = det(λ A₁ + μ A₂)`, where `A_i` is the matrix of second partial derivatives of `Q_i`
    (Cremona–Fisher–Stoll, [CFS], Definition 2.4). The Jacobian of a degree-n model with invariants
    `c₄`, `c₆` is `E_Φ : Y² = X³ − 27c₄X − 54c₆` ([CFS], Theorem 2.8(iii)); for binary quartics
    `c₄ = 2⁴ I`, `c₆ = 2⁵ J` in [CFS] and `E_Φ ≅ E_{I,J}` by `β_2`.
11. **Degree of a rational function.** For `f ∈ k(t)` (Mathlib's `RatFunc k`), `deg f` is
    `ratFuncMapDegree f = max (f.num.natDegree) (f.denom.natDegree)`, defined by the
    EllipticSurfacesAndUniruledness roadmap (its Convention 10), which equals
    `[k(t) : k(f)]` for nonconstant f (Mathlib's `RatFunc.finrank_eq_max_natDegree`) and is the
    degree of the induced morphism `ℙ¹ → ℙ¹`. A constant has degree 0.
12. **Weierstrass data on `ℙ¹`.** Weierstrass data of weight d on `ℙ¹_k` (fundamental line bundle
    `O(d)`), their chart at `s = 1/t` and their minimality are those of EllipticSurfacesAndUniruledness
    Convention 9 and §3.2 (`HasWeightAtMost`); in characteristic not 2 or 3 they are
    short, `(A, B)` with `deg A ≤ 4d`, `deg B ≤ 6d`. For a section P of `O(w)`,
    `v_∞(P) = w − deg P`.

## Layer 0: the Jacobian curve and its invariants

### 0.1 Invariants of `E_{I,J}`

For I, J in a commutative ring R, the curve `E_{I,J}` of convention 5 has `c₄ = 2⁴3⁴ I`,
`c₆ = 2⁵3⁶ J` and `Δ(E_{I,J}) = 2⁴3⁹(4I³ − J²)`. When I and J are the invariants of a binary quartic g,
`Δ(E_{I,J}) = 2⁴3¹² Δ(g)`. Over a field with `(2 : K) ≠ 0`, `(3 : K) ≠ 0`, `E_{I,J}` is elliptic
(`WeierstrassCurve.IsElliptic`) iff `4I³ ≠ J²`, and then
`j(E_{I,J}) = 6912 I³/(4I³ − J²)` and `j − 1728 = 1728 J²/(4I³ − J²)`; for the invariants of g these read
`j = 256 I³/Δ(g)` and `j − 1728 = 64 J²/Δ(g)`.

The required API is:

- `c₄`, `c₆` and `Δ` of `E_{I,J}` as polynomial identities over every commutative ring.
- `Δ(E_{I(g),J(g)}) = 2⁴3¹² Δ(g)` over every commutative ring.
- Ellipticity iff `4I³ − J² ≠ 0` over a field of characteristic not 2 or 3.
- The two j formulas in terms of `(I, J)` and in terms of `(I, Δ(g))`.
- `E_{I,J}` commutes with base change.

For the proof, expand Mathlib's `b`- and `c`-formulas with `a₁ = a₂ = a₃ = 0` (Mathlib's
`WeierstrassCurve.IsShortNF` family gives `c₄ = −48a₄`, `c₆ = −864a₆`, `Δ = −16(4a₄³ + 27a₆²)`), then
use `27Δ(g) = 4I³ − J²` from ArithmeticStatisticsPartI §0.3.

*Needs:* Mathlib `WeierstrassCurve.c₄`, `WeierstrassCurve.c₆`, `WeierstrassCurve.Δ`,
`WeierstrassCurve.j`, `WeierstrassCurve.IsShortNF`; Tau Ceti `WeierstrassCurve.shortCurve`;
ArithmeticStatisticsPartI, binary quartic invariants (§0.3).

([Si], III.1, pp. 42–45.)

**Checks.**

- `g = x³y − xy³`: `(I, J, Δ) = (3, 0, 4)`, `E : Y² = X³ − 81X`, `j = 256·27/4 = 1728`.
- `g = x⁴ + xy³`: `(I, J, Δ) = (0, −27, −27)`, `E : Y² = X³ + 729`, `j = 0`.
- `g = x⁴ + x²y² + y⁴` has `(I, J) = (13, 70)`, `Δ = (4·2197 − 4900)/27 = 144`, and
  `j = 256·2197/144 = 6912·2197/3888 = 35152/9`.
- `Δ(E_{3,0}) = 2⁴3⁹·108 = 2⁴3¹²·4`.

### 0.2 Scalings and twists of `E_{I,J}`

For `u ∈ K^×`, `β_u` is an isomorphism `E_{u⁴I, u⁶J} ≅ E_{I,J}` with `β_u^* ω_E = u ω_E`. For `λ ∈ K^×`,
`E_{λ²I, λ³J}` is the quadratic twist of `E_{I,J}` by λ (Tau Ceti `WeierstrassCurve.quadraticTwistOf`
in the EllipticCurves Layer 5 normalization), and is K-isomorphic to `E_{I,J}` when λ is a square.
Two curves `E_{I,J}`
and `E_{I',J'}` with nonzero discriminant are K-isomorphic iff `(I', J') = (u⁴I, u⁶J)` for some
`u ∈ K^×`.

The required API is:

- `β_u` as a variable change, and the formula for its pullback of `ω_E`.
- The isomorphism criterion for short curves over a field of characteristic not 2 or 3.
- The twist identification.

For the proof, `β_u` is the Mathlib variable change `⟨u⁻¹, 0, 0, 0⟩` acting by
`WeierstrassCurve.variableChange_c₄`, `variableChange_c₆`; between short curves every variable change
has `r = s = t = 0` when 2 and 3 are invertible (Tau Ceti `WeierstrassCurve.smul_shortCurve` and the
remark in `ShortWeierstrass.lean`).

*Needs:* §0.1; Mathlib `WeierstrassCurve.VariableChange`, `WeierstrassCurve.variableChange_j`;
Tau Ceti `WeierstrassCurve.smul_shortCurve`, `WeierstrassCurve.quadraticTwistOf`; EllipticCurves
Layer 5 (twists).

([Si], III.1, Proposition 1.3 and Table 3.1, pp. 45–47; X.5, pp. 342–345.)

**Checks.**

- `E_{16I, 64J} ≅ E_{I,J}` by `β_2`, with `β_2^* ω_E = 2ω_E`.
- `(I, J) = (3, 0)` and `λ = 2`: `E_{12,0} : Y² = X³ − 324X`. The criterion asks `u⁴ = 4`, which has no
  rational solution, so `E_{12,0}` and `E_{3,0}` are not ℚ-isomorphic; they are isomorphic over
  `ℚ(√2)`.

## Layer 1: the curve of a binary quartic

### 1.1 The double cover `C_g`

Define `C_g` (convention 6) for a binary quartic g over a field K as the scheme of
HyperellipticCurves Layer 0.2 at genus one with `(f, h) = (g(X, 1), 0)`, together with its degree-two
morphism `x : C_g → ℙ¹_K`, `(x : y : z) ↦ (x : y)`. Prove:

- `C_g` is smooth over K iff `Δ(g) ≠ 0`, given `(2 : K) ≠ 0`. The HyperellipticCurves discriminant of
  `(g(X, 1), 0)` at genus one is `2⁴ Δ(g)` (its convention 3 at `g = 1`, with the fixed-degree
  binary discriminant of ArithmeticStatisticsPartI §0.3).
- For `Δ(g) ≠ 0`, `C_g` is projective, geometrically integral, and its function field
  `K(X)[z]/(z² − g(X, 1))` has exact constants and genus one (`TauCeti.genus_eq_of_sq_eq` with
  `deg g(X, 1) ∈ {3, 4}`; the case `a = 0` has the point `(1 : 0 : 0)` at infinity and `deg = 3`).
- `C_g(L)` for a field extension `L/K` is the set of `(x : y : z)` with `z² = g(x, y)`, `(x, y) ≠ 0`.
  The points with `z = 0` are the zeros of g in `ℙ¹(L)`; the points over `(1 : 0)` are
  `(1 : 0 : ±√a)`.
- The involution `ι(x : y : z) = (x : y : −z)` has fixed points exactly the four geometric zeros of g
  (the ramification points of x).
- Base change: `C_{g_L} = (C_g)_L`.

*Needs:* HyperellipticCurves §§0.2–0.4, 0.6 (at `g = 1`); ArithmeticStatisticsPartI, binary quartic
invariants (§0.3) and quartic discriminant is the polynomial discriminant (§0.3); Tau Ceti
`TauCeti.genus_eq_of_sq_eq`, `TauCeti.genus`.

([Fi], §3 and §5.4; [CFS], Definition 2.2 and Theorem 2.8(ii), pp. 4–6.)

**Checks.**

- `g = x⁴ − y⁴`: HyperellipticCurves' `Δ = 2⁴·(−256)`, smooth; the four ramification points are
  `(±1 : 1 : 0)`, `(±i : 1 : 0)` over `ℚ(i)`.
- `g = −x⁴ − y⁴` over `ℝ`: smooth of genus one with `C_g(ℝ) = ∅`.
- `g = (x² − y²)²`: `Δ = 0` and `C_g` is singular at `(±1 : 1 : 0)`.
- `g = x³y − xy³` (`a = 0`): the point `(1 : 0 : 0)` is a ramification point at infinity.

### 1.2 Isomorphisms between quartic curves

For `γ ∈ GL₂(K)` define `ι_γ : C_{γ⋆g} → C_g`, `(x : y : z) ↦ ((x, y)γ : det(γ) z)`; it depends only on
the class of γ in `PGL₂(K)`, `ι_{γδ} = ι_δ ∘ ι_γ` (the twisted action is a left action, so
`γ ↦ ι_γ` reverses composition), and `ι_1 = id`. For `λ ∈ K^×` define `s_λ : C_{λ²g} → C_g`,
`(x : y : z) ↦ (x : y : z/λ)`.

The required API is:

- `ι_γ` is an isomorphism of K-schemes and commutes with `x` up to the Möbius map of γ.
- `ι_γ^* ω_g = ω_{γ⋆g}` and `s_λ^* ω_g = λ ω_{λ²g}`.
- `π_g ∘ ι_γ = π_{γ⋆g}` (the covering map of convention 8 is `PGL₂`-equivariant), and
  `π_g ∘ s_λ = β_λ ∘ π_{λ²g}` as maps into `E_{I,J}` from `C_{λ²g}` with Jacobian curve
  `E_{λ⁴I, λ⁶J}`.

For the proof, `(γ⋆g)(x, y) = det(γ)⁻² g((x, y)γ)` gives the point map. For differentials,
`Y dX − X dY = det(γ)(y dx − x dy)` when `(X, Y) = (x, y)γ`, and `z` scales by `det γ`. The
covariant transformation laws of convention 4 give equivariance of `π`: `g₄/z²` and `g₆/z³` are
unchanged.

*Needs:* §1.1; ArithmeticStatisticsPartII, pgl2 orbits and stabilizers of binary quartic forms
(§1.5) and covariants of a binary quartic (§1.5); §0.2.

([Fi], Proposition 5.19, p. 22; [CF], Lemma 5, p. 5.)

**Checks.**

- `γ = diag(2, 1)` sends `x⁴ − y⁴` to `4x⁴ − y⁴/4` (ArithmeticStatisticsPartII's twisted action) and
  `ι_γ(x : y : z) = (2x : y : 2z)`; it maps `(1 : 0 : 2)` on `C_{4x⁴ − y⁴/4}` to `(2 : 0 : 4) = (1 : 0 : 1)`.
- `γ = μ·1` acts trivially: `ι_γ(x : y : z) = (μx : μy : μ²z) = (x : y : z)`.
- Omitting the factor `det γ` on z would break `ι_γ^* ω_g = ω_{γ⋆g}` already for `γ = diag(2, 1)`.

### 1.3 The invariant differential

For `Δ(g) ≠ 0`, `ω_g` is a nowhere-vanishing regular differential on `C_g` defined over K, and it
spans `H⁰(C_g, Ω¹_{C_g/K})`, which is one-dimensional. Its formation commutes with base change.

The required API is:

- Regularity and non-vanishing of `ω_g` on both affine charts of `C_g` and at the ramification
  points.
- `H⁰(C_g, Ω¹) = K·ω_g`.

For the proof, on `y = 1` the relation `2z dz = g'(X, 1) dX` shows `dX/z = 2dz/g'(X, 1)` is regular at
the zeros of z (where `g'(X, 1) ≠ 0` by separability). On `x = 1` with `Y = y/x`, `ω_g = −dY/z'`
with `z' = z/x²`. The canonical divisor has degree `2·1 − 2 = 0`, so a regular differential without
zeros spans.

*Needs:* §1.1; Mathlib `KaehlerDifferential`; AlgebraicCurves §§9.1–9.3 (Kähler differentials of a
function field and divisors of differentials); JacobianChallenge Layer B (genus as `h⁰(Ω¹)`).

([Fi], Lemma 5.21, p. 24.)

**Checks.**

- For `g = x³y − (I/3)xy³ − (J/27)y⁴`, under `(X, Y) = (9x/y, 27z/y²)` the differential
  `dX/(2Y)` pulls back to `(1/6)ω_g` (Layer 2.3).
- `ω_{λ²g}` and `ω_g` differ by the factor λ under `s_λ`, so `ω` depends on the quartic and not only
  on the curve.

## Layer 2: Weil's theorem

### 2.1 Translations and the invariant differential

Let E be an elliptic curve over K, `(2 : K) ≠ 0`, `(3 : K) ≠ 0`, and α an automorphism of the
K-scheme E (not necessarily fixing O). Then α is a translation `τ_P` iff `α^* ω_E = ω_E`.

For the proof, translations preserve `ω_E` (Tau Ceti
`WeierstrassCurve.Affine.mapSemilinear_translation_invariantDifferential`). Conversely, compose with
`τ_{−α(O)}` to fix O; automorphisms of `(E, O)` are variable changes `(x, y) ↦ (u²x, u³y)` of a short
model, which scale `ω_E` by `u⁻¹`, so `u = 1`.

*Needs:* Tau Ceti `WeierstrassCurve.Affine.mapSemilinear_translation_invariantDifferential`,
`WeierstrassCurve.toEllipticCurveGeom`; EllipticCurves Layer 0.5 (translations) and Layer 5
(automorphism groups of `(E, O)`).

([Fi], Lemma 2.4, p. 4.)

**Checks.**

- `[−1]` pulls `ω_E` back to `−ω_E` and is not a translation.
- On `Y² = X³ − X` over `ℚ(i)`, `(X, Y) ↦ (−X, iY)` fixes O and pulls `ω_E` back to `i ω_E`.

### 2.2 The twisting lemma

Let C be a smooth projective geometrically integral curve of genus one over K, `ω_C` a nonzero
regular differential on C, E an elliptic curve over K, and suppose that for some finite Galois
extension `L/K` there is an L-isomorphism `ψ : C_L → E_L` with `ψ^* ω_E = ω_C`. Then:

- For `σ ∈ Gal(L/K)`, `ξ_σ := σ(ψ) ∘ ψ⁻¹` is the translation by a point `P_σ ∈ E(L)`, and
  `σ ↦ P_σ` is a 1-cocycle; its class `[C] ∈ H¹(Gal(L/K), E(L))`, inflated to the Weil–Châtelet
  group `WC(E/K)` of EllipticCurves Layer 7, does not depend on ψ, and it is the class that
  HeightsRationalPointsAndObstructions §3.17 (`genusOne_torsor_equiv_weilChatelet`) attaches to C
  marked by the isomorphism `Pic⁰(C) ≅ E` below.
- The action `μ : E × C → C`, `μ(P, Q) = ψ⁻¹(P + ψ(Q))`, is independent of ψ, descends to K, and
  makes C a torsor under E.
- `Pic⁰` is computed by ψ: the map `Pic⁰(C_L) → E(L)`, `[Σ n_i Q_i] ↦ Σ n_i ψ(Q_i)`, is a
  `Gal(L/K)`-equivariant group isomorphism, independent of ψ.
- E is the Jacobian of C: there is an isomorphism of abelian varieties
  `jacobian C ≅ E` over K (SchemeAndStackFoundations §3.6 `jacobian`, with E read as an abelian
  variety by Tau Ceti's `WeierstrassCurve.toAbelianVariety`), inducing the map above on L-points.
- `[C] = 0` iff `C(K) ≠ ∅` iff C is K-isomorphic to E. This restates, for the cocycle above,
  the vanishing criterion of HeightsRationalPointsAndObstructions §3.17, which owns it.

For the proof, σ(ψ) also pulls `ω_E` back to `ω_C` since both are K-rational, so `ξ_σ` preserves `ω_E`
and §2.1 makes it a translation. Translations commute with each other, which gives independence of
μ and its Galois invariance; descend μ by SchemeAndStackFoundations §0.11 (Galois-invariant morphisms
descend along finite Galois extensions). Translations act trivially on degree-zero classes
(`Σ n_i (Q_i + P) = Σ n_i Q_i` in E when `Σ n_i = 0`), which gives equivariance and independence on
`Pic⁰`; Tau Ceti's `WeierstrassCurve.pointAddEquivPicZero` identifies `E(L)` with `Pic⁰(E_L)`.
The comparison with `jacobian C` uses that `Pic⁰_{C/K}` represents degree-zero classes over every
extension where C has a point (SchemeAndStackFoundations §3.6, `picardComponent_zero`), the
isomorphism `Pic⁰_{E} ≅ E` (§3.6 Checks), and descent of the resulting `Gal(L/K)`-equivariant
isomorphism. A K-point Q gives `P_σ = σ(ψ(Q)) − ψ(Q)`, a coboundary. The comparison with
HeightsRationalPointsAndObstructions §3.17 is the standard identification of the cocycle of a
trivialization with the class of the torsor ([Si], X.3, Theorem 3.6).

*Needs:* §2.1; SchemeAndStackFoundations §0.11 (`field_extension_descent`) and §3.6
(`jacobian`, `picardComponent_zero`, `picardComponent_torsor`); Tau Ceti
`WeierstrassCurve.toAbelianVariety`, `WeierstrassCurve.pointAddEquivPicZero`,
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.degreeOneEquivPicZero`; EllipticCurves Layer 7
(`WC(E/K)`); HeightsRationalPointsAndObstructions §3.17 (marked genus-one torsors).

([Fi], Lemma 2.5, pp. 4–5; [Si], X.3, Theorem 3.6, pp. 321–323.)

**Checks.**

- With C = E, ψ = id and L = K, the cocycle is trivial and μ is the group law.
- If ψ is defined over K, every `P_σ` is 0 and C is K-isomorphic to E.
- Replacing ψ by `[−1] ∘ ψ` replaces `ω_C` by `−ω_C`; the hypothesis fixes `ω_C`, not only its line.

### 2.3 The linear-factor form

For I, J ∈ K with `4I³ ≠ J²`, let `q_O = (0, 1, 0, −I/3, −J/27)`, that is
`q_O = x³y − (I/3)xy³ − (J/27)y⁴`, the linear-factor normal form of ArithmeticStatisticsPartII §1.5
(its `quarticOfPoint` at O). Then `I(q_O) = I`, `J(q_O) = J`, and

`φ_O : C_{q_O} → E_{I,J}`, `(x : y : z) ↦ (9x/y, 27z/y²)`, `(1 : 0 : 0) ↦ O`,

is an isomorphism over K with `φ_O^* ω_E = (1/6) ω_{q_O}` and `π_{q_O} = [2] ∘ φ_O`. At a point
`(X : 1 : z)` with `z ≠ 0` the last identity reads `π_{q_O}(X : 1 : z) = 2·(9X, 27z)` in the group of
nonsingular points of `E_{I,J}(K)`, and in this form it holds for all I, J
(`covering_linearFactorForm_eq_two_smul`).

For the proof, on `y = 1` the equation becomes `z² = X³ − (I/3)X − J/27`, and `(X, z) ↦ (9X, 27z)`
carries it to `Y² = X³ − 27IX − 27J`. The point `(1 : 0 : 0)` is the unique point over `y = 0`. The
differential identity is `d(9X)/(2·27z) = (1/6)dX/z`. The identity `π_{q_O} = [2] ∘ φ_O` is an equality
of rational functions on `E_{I,J}`: with Mathlib's `WeierstrassCurve.Affine.slope` and `addX`,
`addY`, the doubling `(u, v) ↦ (addX u u ℓ, addY u u v ℓ)`, `ℓ = slope u u v v`, agrees with
`(3g₄/(4z²), 27g₆/(8z³))` after substituting `X = u/9`, `z = v/27` and reducing modulo the Weierstrass
equation (a polynomial identity over `ℤ[1/6][I, J, u, v]`).

*Needs:* §§0.1, 1.1, 1.3; ArithmeticStatisticsPartII, linear factor forms (§1.5) and quartic of a
point (§1.6); Mathlib `WeierstrassCurve.Affine.slope`, `WeierstrassCurve.Affine.addX`,
`WeierstrassCurve.Affine.addY`.

([Fi], Proposition 2.3 and §6, pp. 4, 25; [Ca], §8.)

**Checks.**

- For `(I, J) = (3, 0)`, `q_O = x³y − xy³` and `φ_O(0 : 1 : 0) = (0, 0)`, `φ_O(±1 : 1 : 0) = (±9, 0)`:
  the three affine ramification points go to the three points of order two and `(1 : 0 : 0)` to O.
- `g₄(q_O)(1, 0) = 3b² − 8ac = 3 ≠ 0`, so `π_{q_O}(1 : 0 : 0) = O = [2]O`.
- The scaling `(X, z) ↦ (X, z)` without the factors `9, 27` lands on Bhargava–Shankar's curve, not on
  `E_{I,J}`.

### 2.4 The isomorphism at a ramification point

Let g have `Δ(g) ≠ 0`, and let L/K be an extension over which g has a zero `r ∈ ℙ¹(L)`. Then there is
`γ ∈ GL₂(L)` with `γ ⋆ q_O = g` and `rγ ∝ (1, 0)` (ArithmeticStatisticsPartII §1.5 linear factor
forms (b), whose proof first moves the chosen zero to `(1 : 0)`), and

`ψ_r := φ_O ∘ ι_γ : C_{g,L} → E_{I,J,L}`

is an isomorphism with `ψ_r^* ω_E = (1/6) ω_g`, `ψ_r(r : 0) = O`, and `π_g = [2] ∘ ψ_r`. Any two
isomorphisms `ψ, ψ' : C_{g,L} → E_L` with `π_g = [2] ∘ ψ = [2] ∘ ψ'` differ by a translation by
`E[2]`, and `ψ_r` maps the four ramification points bijectively onto `E[2](K^s)`.

For the proof, combine §1.2 (invariance of `ω` and equivariance of `π` under `ι_γ`) with §2.3. If
`π = [2]ψ = [2]ψ'`, then `ψ'ψ⁻¹` is an automorphism α with `[2]α = [2]`; it preserves
`[2]^*ω_E = 2ω_E` (Tau Ceti `TauCeti.Isogeny.pullbackDifferential_mulByIntIsogeny_invariantDifferential`), so
it is a translation by §2.1, by a point killed by 2. Ramification points have `z = 0`, so `π_g` maps
them to O, and `ψ_r` maps them into `E[2]`, injectively.

*Needs:* §§1.2, 2.1, 2.3; ArithmeticStatisticsPartII, linear factor forms (§1.5); Tau Ceti
`TauCeti.Isogeny.pullbackDifferential_mulByIntIsogeny_invariantDifferential`.

([Fi], Proposition 2.3, p. 4.)

**Checks.**

- For `g = x⁴ − y⁴` over `ℚ(i)`, the four ψ's attached to the zeros `±1, ±i` differ pairwise by the
  three points of order two of `E_{−12,0} : Y² = X³ + 324X`.
- Over `L = K` the hypothesis holds whenever g has a linear factor over K.

### 2.5 Weil's theorem for binary quartics

Let K have characteristic not 2 or 3 and g a binary quartic over K with `Δ(g) ≠ 0`. Then
`jacobian C_g ≅ E_{I(g),J(g)}` over K. More precisely, with `L` the splitting field of g(X, 1) (with
the zero at infinity when `a = 0`) and any zero r, the data `(C_g, ω_g/6, E_{I,J}, ψ_r)` satisfy the
hypotheses of §2.2, so all its conclusions hold: `C_g` is an `E_{I,J}`-torsor over K, its class
`[C_g] ∈ WC(E_{I,J}/K)` satisfies `2[C_g] = 0`, and `C_g` is K-isomorphic to `E_{I,J}` iff g is
K-soluble (ArithmeticStatisticsPartII `BinaryQuartic.IsSoluble`). Moreover `[C_g]` depends only on the
`PGL₂(K)`-orbit of g, and for `λ ∈ K^×`, `C_{λ²g}` is a torsor under `E_{λ⁴I, λ⁶J} ≅ E_{I,J}` with
the same class transported by `β_λ`.

For the proof, apply §2.2 with §2.4. The class is killed by 2 because `P_σ ∈ E[2]` (§2.4: σ(ψ_r) also
satisfies `π_g = [2]σ(ψ_r)`). K-solubility of g is `C_g(K) ≠ ∅` by §1.1.

*Needs:* §§1.1–1.3, 2.2, 2.4; ArithmeticStatisticsPartII, soluble binary quartic forms (§1.5).

([We]; [Fi], Proposition 2.3, p. 4; [CFS], Theorem 2.8(iii), p. 6.)

**Checks.**

- `g = −x⁴ − y⁴` over `ℝ`: `E_{12,0} : Y² = X³ − 324X`, `C_g(ℝ) = ∅`, `[C_g] ≠ 0` in
  `WC(E/ℝ) = H¹(ℂ/ℝ, E(ℂ))`.
- Lind–Reichardt: `g = 2x⁴ − 34y⁴` over `ℚ` has `(I, J) = (−816, 0)` and `[C_g]` is a nonzero element of
  `Ш(E_{−816,0}/ℚ)[2]` (ArithmeticStatisticsPartII §1.6 Checks).
- `g = x⁴ + y⁴` and `−g` have the same `(I, J) = (12, 0)` and the same Jacobian `E_{12,0}`, but over ℝ
  the first is soluble and the second is not, so their classes in `WC(E_{12,0}/ℝ)` differ.

## Layer 3: the 2-covering

### 3.1 The covering map

For g with `Δ(g) ≠ 0`, `π_g` (convention 8) is a morphism of K-schemes `C_g → E_{I,J}` of degree 4,
with `π_g^* ω_E = (1/3) ω_g`, `π_g ∘ ι = [−1] ∘ π_g`, and `π_g⁻¹(O)` the four ramification points. It
lands on `E_{I,J}` by the syzygy of convention 4: with `z² = g`,
`(27g₆/(8z³))² = (3g₄/(4z²))³ − 27I(3g₄/(4z²)) − 27J`.

The required API is:

- `π_g` as a morphism into Tau Ceti's `WeierstrassCurve.projModel` of `E_{I,J}`, given in the
  projective coordinates of that model by `(X : Y : Z) = (6 g₄(x, y) z : 27 g₆(x, y) : 8 z³)`, which
  never vanish simultaneously on `C_g` because `Res(g, g₆) = Δ³ ≠ 0` (ArithmeticStatisticsPartII
  convention).
- The identities above, and the base-change compatibility of `π_g`.
- `π_g = [2] ∘ ψ_r` over every extension containing a zero r of g (§2.4); hence `π_g` is a twist
  of `[2]`, `deg π_g = 4`.

For the proof, the point identity is the syzygy divided by `z⁶`. The projective coordinates
`(X : Y : Z) = (6 g₄ z : 27 g₆ : 8 z³)` define the map everywhere: at `z = 0` they give `(0 : 27g₆ : 0) = O`
since `g₆ ≠ 0` at the zeros of g. The degree and the differential follow from `π_g = [2]ψ_r`,
`deg[2] = 4` and `[2]^*ω_E = 2ω_E`.

*Needs:* §§1.1–1.3, 2.4; ArithmeticStatisticsPartII, covariants of a binary quartic (§1.5) and
syzygy of binary quartic covariants (§1.5); Tau Ceti `WeierstrassCurve.projModel`,
`WeierstrassCurve.projModelPoint`.

([CF], Section 1, p. 2.)

**Checks.**

- For `g = q(P)` with `P = (ξ, η)` affine (ArithmeticStatisticsPartII `quarticOfPoint`), `g₄(1, 0) = 4ξ/3`
  and `g₆(1, 0) = −8η/27`, so `π_g(1 : 0 : 1) = (ξ, −η) = −P` and `π_g(1 : 0 : −1) = P`.
- For `q_O`, `π = [2] ∘ φ_O` (§2.3), so `π(0 : 1 : √(−J/27))` is twice a point of `E_{I,J}`.
- Dropping the factor `27/8` on `g₆` gives a map to `Y² = (8/27)²(X³ − 27IX − 27J)`, not to `E_{I,J}`.

### 3.2 Rational points and the cubic invariant

Let g be K-soluble with `Δ(g) ≠ 0`. Then `π_g(C_g(K))` is a single coset `P₀ + 2E(K)` of `2E(K)` in
`E(K) = E_{I,J}(K)` (`covering_image_eq_coset`). The coset is cut out by the cubic invariant: if the
irrational covariant `G_g(x₀, y₀) = g₄(x₀, y₀)/3 − (4g(x₀, y₀)/9)·T` (`irrationalCovariant`) is a unit
of the cubic algebra `K[T]/(T³ − 27IT − 27J)` at some `(x₀, y₀) ∈ K²`, then `π_g(C_g(K))` is exactly
the fibre of Tau Ceti's descent map `μ = WeierstrassCurve.Affine.μ` over the square class `z(g)` of
`G_g(x₀, y₀)`, the cubic invariant of ArithmeticStatisticsPartII §1.5 (`covering_image_eq_μ_fibre`).
Such a point `(x₀, y₀)` exists when `#K ≠ 5`. In particular the soluble orbit attached to
`P ∈ E(K)/2E(K)` by ArithmeticStatisticsPartII §1.6 is the orbit of the quartics g with
`P ∈ π_g(C_g(K))`.

For the proof, for `Q, Q' ∈ C_g(K)`, `π_g(Q) − π_g(Q') = 2(ψ(Q) − ψ(Q'))` and `ψ(Q) − ψ(Q')` is the
image of the K-rational class `[Q − Q']` under §2.2, so it lies in `E(K)`. Conversely the torsor
action gives `π_g(R·Q) = π_g(Q) + 2R`. For the μ-description, reduce by §1.2 to `g = q(P)` (every
soluble g is `PGL₂(K)`-equivalent to some `q(P)`, ArithmeticStatisticsPartII §1.6), where
`π(1 : 0 : −1) = P` (§3.1 Checks) and `z(q(P)) = μ(P)` (ArithmeticStatisticsPartII §1.6; [CF],
Theorem 13, p. 10), and use `ker μ = 2E(K)` (Tau Ceti `WeierstrassCurve.Affine.ker_μ_eq`).

*Needs:* §§2.2, 2.5, 3.1; ArithmeticStatisticsPartII, cubic invariant of a binary quartic (§1.5),
binary quartic parametrization of e mod 2e (§1.6), cubic invariant of the quartic of a point (§1.6);
Tau Ceti `WeierstrassCurve.Affine.A`, `WeierstrassCurve.Affine.M`, `WeierstrassCurve.Affine.μ` and
`WeierstrassCurve.Affine.ker_μ_eq` (in `TauCeti.AlgebraicGeometry.EllipticCurve.MordellWeil.XSubT`).

**Checks.**

- `g = x³y − xy³` over `ℚ`: `(1 : 0 : 0)` and `(0 : 1 : 0)`, `(±1 : 1 : 0)` all map to O, the identity
  coset.
- ArithmeticStatisticsPartII's check curve `y² = x³ − 43x + 42` is `E_{I,J}` with
  `(I, J) = (43/27, −42/27)`; for `P = (−3, 12)` the coset `P + 2E(ℚ)` is `π_g(C_g(ℚ))` for `g = q(P)`,
  with μ-class `(−1, −1, 1)`.

## Layer 4: plane cubics and quadric intersections

### 4.1 Plane cubics

For a ternary cubic U over K (convention 10) let `C_U ⊂ ℙ²_K` be its zero scheme and
`ω_U = (z dx − x dz)/U_y = (x dy − y dx)/U_z = (y dz − z dy)/U_x` (the three expressions agree on `C_U`
by Euler's relation). Prove: `C_U` is smooth iff `Δ(U) = (c₄³ − c₆²)/1728 ≠ 0`, and then it has genus
one (Tau Ceti `TauCeti.genus_eq_of_isHomogeneous`), `ω_U` spans `H⁰(C_U, Ω¹)`, and for `M ∈ GL₃(K)` the
isomorphism `C_{U∘M} → C_U`, `p ↦ Mp`, pulls `ω_U` back to `det(M) ω_{U∘M}`, where
`(U∘M)(v) = U(Mv)` on column vectors.

For the proof, the smoothness criterion is [CFS], Theorem 2.8(ii). The transformation law is the
residue description of `ω_U`: it holds for diagonal matrices and transvections by direct computation,
which generate `GL₃(K)` ([Fi], Proposition 5.19). The relation with ArithmeticStatisticsPartII's
`U(Mᵀ(x, y, z))` substitution is `M ↦ Mᵀ`, with the same determinant.

*Needs:* ArithmeticStatisticsPartII, ternary cubic forms and their invariants (§1.7) and invariance
of ternary cubic invariants (§1.7); AlgebraicCurves §10.5; Tau Ceti `TauCeti.genus_eq_of_isHomogeneous`.

([CFS], Definition 2.3 and Theorem 2.8, pp. 5–6; [Fi], §5.4, pp. 22–24.)

**Checks.**

- For the Weierstrass cubic `y²z − x³ − Axz² − Bz³`, on `z = 1` `ω_U = dx/(2y)`.
- For `M = λ·1`, `U∘M = λ³U` and `M^* ω_U = λ³ ω_{U∘M}`: the factor is `det M`, not 1.
- `xyz` has `Δ = 0` and is singular.

### 4.2 The Jacobian of a plane cubic

For U with `Δ(U) ≠ 0`, let `E_U = E_{c₄(U), 2c₆(U)}`, the curve `Y² = X³ − 27c₄X − 54c₆`. Then
`jacobian C_U ≅ E_U`. Over every extension L with a point `P ∈ C_U(L)` there is an isomorphism
`ψ_P : C_{U,L} → E_{U,L}` with `ψ_P^* ω_E = (1/6) ω_U`: choose `M ∈ SL₃(L)` with `M e₂` representing P,
so that `U∘M` has `b = 0`, and compose the projection `C_{U∘M} → C_{F}`,
`(x : y : z) ↦ (x : z : 2f₁(x, z)y − f₂(x, z))`, onto the double cover of the projection quartic
`F = F_{U∘M}` of ArithmeticStatisticsPartII §1.7 with `ψ_r` for a zero r of F (§2.4), over a further
extension if necessary.

For the proof, `U∘M = f₁y² − f₂y − f₃` gives `(2f₁y − f₂)² = F`, so the projection is a birational map
of smooth projective curves, hence an isomorphism, and it pulls `ω_F` back to `ω_{U∘M}` because
`∂(U∘M)/∂y = 2f₁y − f₂`. The invariants are `I(F) = c₄(U∘M) = c₄(U)` and `J(F) = 2c₆(U)`
(ArithmeticStatisticsPartII §1.7 and `det M = 1`). The constant `1/6` is independent of the choices,
so §2.2 applies with `ω_C = ω_U/6`.

*Needs:* §§2.2, 2.4, 4.1; ArithmeticStatisticsPartII, projection of a plane cubic from a rational
point (§1.7).

([CFS], Theorem 2.8(iii), p. 6; [Fi], Proposition 2.3, p. 4, Proposition 5.23, p. 24.)

**Checks.**

- Weierstrass cubic of `y² = x³ + Ax + B`: `E_U : Y² = X³ + 1296AX + 46656B`, which is the curve
  `y² = x³ + Ax + B` scaled by `u = 6`, and the identity map composed with `(x, y) ↦ (36x, 216y)`
  pulls `ω_E` back to `(1/6)ω_U`.
- Fermat cubic `x³ + y³ + z³`: `c₄ = 0`, `c₆ = 5832`, `E_U : Y² = X³ − 314928`, j = 0.

### 4.3 Quadric intersections

For a quadric intersection `Q = (Q₁, Q₂)` over K (convention 10), `C_Q ⊂ ℙ³_K` is the common zero
scheme. Cremona–Fisher–Stoll's discriminant of Q is `2⁻⁸ Δ(F_Q)` in the present normalization, an
integral polynomial in the coefficients ([CFS], Definition 2.4). Define, for an even permutation `(i, j, k, l)` of `(1, 2, 3, 4)`,

`ω_Q = (x_j dx_i − x_i dx_j) / det(∂(Q₁, Q₂)/∂(x_k, x_l))`,

independent of the even permutation on `C_Q`. Prove: `C_Q` is smooth of genus one iff `Δ(F_Q) ≠ 0`;
the group `GL₂(K) × GL₄(K)` acts by `(Q₁, Q₂) ↦ (m₁₁Q₁ + m₁₂Q₂, m₂₁Q₁ + m₂₂Q₂)` and `Q_i ↦ Q_i∘N`; under
it `F_Q` changes by `det(N)²` and the substitution of m, so `I(F_Q)`, `J(F_Q)` have weights 4 and 6
in `det(m) det(N)`; and the induced isomorphism of curves pulls `ω_Q` back to `det(m) det(N) ω_{Q'}`.

For the proof, the smoothness criterion is [CFS], Theorem 2.8(ii). The pencil transformation multiplies
the Jacobian minor by `det m`. The `GL₄` law is the identity `N^* ω_Q = det(N) ω_{Q∘N}` ([Fi],
Proposition 5.19), checked on generators.

*Needs:* §1.1; Mathlib `Matrix.det`, `QuadraticForm`; SchemeAndStackFoundations §3.2 (genus one
curves).

([CFS], Definition 2.4, pp. 5–6; [Fi], §5.4, pp. 22–24.)

**Checks.**

- The double-cover pair of §4.4 with `h = 2x⁴ + 3x³y − x²y² + 5xy³ + 7y⁴` and
  `N = [[1,2,0,1],[0,1,3,0],[1,0,1,−1],[2,1,0,1]]` (`det N = 11`) satisfies `ω_Q = 11·ω_{Q∘N}` on the
  curve.
- The two expressions for `ω_Q` with `(i, j, k, l) = (1, 2, 3, 4)` and `(2, 3, 1, 4)` agree; an odd
  permutation gives `−ω_Q`.

### 4.4 The Jacobian of a quadric intersection

For a binary quartic h, the double-cover pair is `Q^h = (x₁x₃ − x₂², x₄² − h̃(x₁, x₂, x₃))` with
`h̃ = a x₁² + b x₁x₂ + c x₂² + d x₂x₃ + e x₃²`, and `(x : y : z) ↦ (x² : xy : y² : z)` is an isomorphism
`C_h → C_{Q^h}`. Its pencil quartic satisfies `I(F_{Q^h}) = 16 I(h)` and `J(F_{Q^h}) = 64 J(h)`, and the
isomorphism pulls `ω_{Q^h}` back to `(1/2) ω_h`.

Every smooth Q over K becomes `GL₂(L) × GL₄(L)`-equivalent to some `Q^h` over a finite extension L:
take a zero of `F_Q` over L, the corresponding rank-three quadric of the pencil, an L-point on its
conic, and complete the square in the vertex coordinate. Consequently, with `E_Q = E_{I(F_Q), J(F_Q)}`
(which is Cremona–Fisher–Stoll's `Y² = X³ − 27c₄X − 54c₆` for `c₄ = I(F_Q)`, `c₆ = J(F_Q)/2`),
there is an isomorphism `ψ : C_{Q,L} → E_{Q,L}` with `ψ^* ω_E = (1/6) ω_Q`, and
`jacobian C_Q ≅ E_Q` over K.

For the proof, compute `F_{Q^h}` symbolically. Then on `Q^h`, `β_2⁻¹ ∘ ψ_r : C_h → E_{16I(h), 64J(h)}`
pulls `ω_E` back to `(1/2)(1/6)ω_h = (1/6)ω_{Q^h}`, using `β_2^*ω_E = 2ω_E` and `ω_h = 2ω_{Q^h}`
under the embedding. The transformation
laws of §4.3 and §0.2 (with `u = det(m) det(N)`) preserve the constant `1/6`. Apply §2.2.

*Needs:* §§0.2, 2.2, 2.4, 4.3; Mathlib `QuadraticForm.Anisotropic`, `QuadraticMap.not_anisotropic_iff_exists`.

([CFS], Definition 2.4 and Theorem 2.8(iii), pp. 5–6; [Fi], Proposition 2.3, p. 4.)

**Checks.**

- For `h = (a, b, c, d, e)`, `F_{Q^h}(λ, μ) = 4λ³μ + 4cλ²μ² + (4bd − 16ae)λμ³ + (4ad² + 4b²e − 16ace)μ⁴`,
  with `I(F_{Q^h}) = 16I(h)`. With Gram matrices instead of second partials the pencil quartic is
  `F_{Q^h}/16`, with invariants `I(h)/16`, `J(h)/64`.
- The pencil quartic of a double-cover pair always has the linear factor μ: the pencil contains the
  rank-three quadric `x₁x₃ − x₂²`.

### 4.5 Comparisons between the models

The curve `y² = x³ + Ax + B` gives a model in each degree ([Fi], §6): the binary quartic
`x³z + Axz³ + Bz⁴`, whose multiple `4(x³z + Axz³ + Bz⁴)` is the projection quartic of §4.2 for the
Weierstrass cubic, the Weierstrass cubic `y²z − x³ − Axz² − Bz³`, and the pair
`(x₁x₄ − x₂², x₃² − x₂x₄ − Ax₁x₂ − Bx₁²)`. The Jacobians computed in §§2.5, 4.2, 4.4 agree with the
curve `y² = x³ + Ax + B` under the scalings of §0.2. The projection of §4.2 and the embedding of
§4.4 commute with the Jacobian isomorphisms: for U with `b = 0`, `jacobian C_U ≅ jacobian C_{F_U}`
is induced by the projection, and for a quartic h, `jacobian C_h ≅ jacobian C_{Q^h}` is induced by
the embedding.

*Needs:* §§2.5, 4.2, 4.4.

([Fi], §6, pp. 25–26; [CFS], Lemma 3.11, pp. 13–14.)

**Checks.**

- The binary quartic `x³z + Axz³ + Bz⁴` has `(I, J) = (−3A, −27B)`, and its Jacobian
  `E_{−3A, −27B} : Y² = X³ + 81AX + 729B` is the curve `y² = x³ + Ax + B` scaled by `u = 3`. The
  projection quartic `4(x³z + Axz³ + Bz⁴)` has `(I, J) = (−48A, −1728B) = (2⁴(−3A), 2⁶(−27B))`, so its
  Jacobian `E_{−48A, −1728B}` is `E_{−3A, −27B}` scaled by `u = 2`.

## Layer 5: quartic families and their j-maps

### 5.1 Isobaric degree bounds

Let `g = (a₀, a₁, a₂, a₃, a₄)` be a binary quartic over `k[t]` (coefficient of `x^{4−i}y^i` is `a_i`)
with `deg a_i ≤ α + βi` for natural numbers α, β (a coefficient is allowed to be zero). Then
`deg I ≤ 2α + 4β`, `deg J ≤ 3α + 6β` and `deg Δ ≤ 6α + 12β`; the coefficient of `x^{4−i}y^i` in `g₄` has
degree `≤ 2α + β(i + 2)`, and the coefficient of `x^{6−i}y^i` in `g₆` has degree `≤ 3α + β(i + 3)`. The top coefficients of I, J and Δ in degrees `2α + 4β`, `3α + 6β`, `6α + 12β` are
`I`, `J`, `Δ` of the binary quartic of top coefficients `(lc_{α}(a₀), lc_{α+β}(a₁), …)`, where
`lc_m(p)` is the coefficient of `t^m` in p.

For the proof, I, J and Δ are homogeneous in the coefficients of degrees 2, 3, 6 and isobaric of
weights 4, 6, 12 (every monomial `∏ a_{i_r}` has `Σ i_r` equal to the weight); `g₄` and `g₆` are
isobaric covariants. The top-coefficient statement is the same computation in the leading terms.

*Needs:* ArithmeticStatisticsPartI, binary quartic invariants (§0.3); ArithmeticStatisticsPartII,
covariants of a binary quartic (§1.5); Mathlib `Polynomial.natDegree_mul_le`.

**Checks.**

- `x⁴ + t x²y² + y⁴` with `(α, β) = (1, 0)`: `I = t² + 12` (degree 2), `J = −2t³ + 72t` (degree 3),
  `Δ = 16(t² − 4)²` (degree 4 < 6, because the top-coefficient quartic `x²y²` has `Δ = 0`).
- `x³y + t x²y² − y⁴`: `I = t²`, `J = 27 − 2t³`, `Δ = 4t³ − 27`.
- The weight of J is 6, not 3: `ace` contributes `0 + 2 + 4`.

### 5.2 The generic fibre

For g over `k[t]` with `Δ(g) ≠ 0` in `k[t]`, and `char k ≠ 2, 3`, the generic fibre `C_η = C_{g_η}` over
`k(t)` is a smooth genus-one curve with `jacobian C_η ≅ E_{I(t), J(t)}` over `k(t)` (§2.5 over
`K = k(t)`), whose j-invariant is `j_g := 256 I(t)³/Δ(t) ∈ k(t)`. For `t₀ ∈ k` with `Δ(t₀) ≠ 0`, the
fibre `C_{g(t₀)}` is a smooth genus-one curve over k with `j = j_g(t₀)`.

*Needs:* §§0.1, 2.5; Mathlib `RatFunc`, `Polynomial.eval`.

**Checks.**

- `x⁴ + t y⁴`: `I = 12t`, `J = 0`, `j_g = 1728` constant.
- `x⁴ + t xy³`: `I = 0`, `j_g = 0` constant.

### 5.3 Degree of a j-map

For `f ∈ k(t)` nonconstant, `deg f` (convention 11) is the degree of the pole divisor of f,
`deg f = Σ_{p} deg(p)·max(0, −v_p(f)) + max(0, −v_∞(f))`, with p over monic irreducible polynomials
and `v_∞(f) = deg(f.denom) − deg(f.num)` (Mathlib's `RatFunc.intDegree` with sign `−v_∞`); it is
`Height.logHeight₁ f`, and `deg(f ∘ h) = deg f · deg h` for `h ∈ k(t)` nonconstant. In local
notation these restate AlgebraicCurves §3.5 (degree of the pole divisor) and ArithmeticDynamics
§0.27b (`Height.logHeight₁` on `RatFunc k` and its multiplicativity under composition), which own
them. Owned here: for any representation `f = N/D` with `N, D ∈ k[t]`, `D ≠ 0`,
`deg f = max(deg N, deg D) − deg gcd(N, D)`; and `deg(1/f) = deg f`,
`deg((af + b)/(cf + d)) = deg f` for `ad − bc ≠ 0`.

For the proof, Mathlib's `RatFunc.num`, `RatFunc.denom` are coprime with monic denominator;
dividing N and D by their gcd gives a scalar multiple of `(num, denom)`. The Möbius invariance is
the composition rule of ArithmeticDynamics §0.27b with `h = (at + b)/(ct + d)` of degree 1.

*Needs:* AlgebraicCurves §3.5; ArithmeticDynamics §0.27b; Mathlib `RatFunc.num`, `RatFunc.denom`,
`RatFunc.num_div_denom`, `RatFunc.finrank_eq_max_natDegree`, `RatFunc.intDegree`,
`EuclideanDomain.gcd`.

**Checks.**

- `deg(t² + 1) = 2` (a double pole at ∞); `deg(1/(t² + 1)) = 2`; `deg((t − 1)/(t − 1)) = 0`.
- `deg(16(t² + 12)³/(t² − 4)²) = 6`, with poles of order 2 at `t = ±2` and at ∞.

### 5.4 The j-map degree formula

For g over `k[t]` with `Δ ≠ 0`, `char k ≠ 2, 3`:

`deg j_g = max(3 deg I, deg Δ) − deg gcd(I³, Δ)`,

and `gcd(I³, Δ) = gcd(I³, J²)` up to a unit of k, since `27Δ = 4I³ − J²` with 4 and 27 invertible.
If `deg a_i ≤ α + βi` (§5.1) then `deg j_g ≤ 6α + 12β − Σ_p deg(p)·min(3 v_p(I), v_p(Δ))`, the sum
over the closed points p of `ℙ¹_k` (the monic irreducible polynomials, and ∞ with `deg ∞ = 1`), with
the orders at ∞ taken in weights `2α + 4β` and `6α + 12β`; equality holds. `j_g` is constant iff
`I³` and `Δ` are proportional in `k[t]`, in particular when `I = 0` (`j_g = 0`) or `J = 0` (`j_g = 1728`).

For the proof, §5.3 with `N = 256I³`, `D = Δ`; for the homogeneous form, view I and Δ as binary forms
in `(t, s)` of degrees `2α + 4β` and `6α + 12β`; then `j_g` is a ratio of forms of equal degree and its
degree is that degree minus the degree of their gcd.

*Needs:* §§5.1–5.3.

([Mi], Lecture III; [Si], III.1.)

**Checks.**

- `x³y − t xy³ − t y⁴`: `I = 3t`, `J = 27t`, `Δ = t²(4t − 27)`, `gcd(I³, Δ) = t²`, and
  `j_g = 6912 t/(4t − 27)` has degree 1, not `max(3, 3) = 3`.
- `x³y + t x²y² − y⁴`: `j_g = 256t⁶/(4t³ − 27)`, degree 6 = `6α + 12β` with `(α, β) = (1, 0)`.
- `x⁴ + t x²y² + y⁴`: degree 6 although `deg Δ = 4`: the missing two poles are at ∞.

### 5.5 Certificates

Let k be a field, `N, D ∈ k[t]` with `D ≠ 0`. If `G, N₁, D₁, A, B ∈ k[t]` satisfy `N = G N₁`,
`D = G D₁` and `A N₁ + B D₁ = 1`, then `deg (N/D) = max(deg N₁, deg D₁)`.

*Needs:* §5.3; Mathlib `IsCoprime`, `Polynomial.natDegree`.

**Checks.**

- Over `𝔽₁₀₁`, `N = t⁶`, `D = 4t³ − 27`: `D` has nonzero constant term, so `G = 1`, and a Bézout pair
  `(A, B)` with `deg A ≤ 2`, `deg B ≤ 5` certifies `deg(N/D) = 6`.
- With `N = 3t`, `D = t²(4t − 27)` the certificate requires `G = t`; `G = 1` admits no `(A, B)`.

### 5.6 Specialization

Let R be an integral domain with fraction field F, `φ : R → k` a ring homomorphism to a field, and
`f = N/D ∈ F(t)` with `N, D ∈ R[t]`. If `φ(D) ≠ 0` and f has a representation `f = N₀/D₀` with
`N₀, D₀ ∈ R[t]`, `max(deg N₀, deg D₀) = deg f` and `φ(D₀) ≠ 0`, then
`deg(φ(N)/φ(D)) ≤ deg f`. For a quartic family over `R[t]` this gives
`deg j_{φ(g)} ≤ deg j_g` whenever `φ(Δ(g)) ≠ 0` and φ does not kill the denominator of a reduced
representation of `j_g`; combined with §5.4's upper bound and §5.5 at the specialization, a single
computation over a finite field can determine `deg j_g` exactly.

For the proof, `N D₀ = N₀ D` in `R[t]`; applying φ gives `φ(N)/φ(D) = φ(N₀)/φ(D₀)`, and
`deg φ(P) ≤ deg P`. Reduced representations over F can be scaled into `R[t]` by a common denominator
`c ∈ R`; the hypothesis asks `φ(c D₀) ≠ 0`.

*Needs:* §§5.3–5.5; Mathlib `Polynomial.map`, `Polynomial.natDegree_map_le`, `IsFractionRing`.

**Checks.**

- `R = ℤ`, `φ : ℤ → 𝔽₁₀₁`, `g = x³y + t x²y² − y⁴`: `256t⁶/(4t³ − 27)` is reduced over ℚ and
  `φ(4t³ − 27) ≠ 0`, so the specialized degree 6 bounds the degree over ℚ from below; it is also 6.
- `R = ℚ[s]`, `g = x³y + s x²y² − t y⁴`: `I = s²`, `J = 27t − 2s³`, `Δ = t(4s³ − 27t)` and
  `j_g = 256s⁶/(t(4s³ − 27t))` has degree 2 over `ℚ(s)`; under `s ↦ 0` it becomes `0`, of degree 0. Degrees
  drop under specialization, never rise.

## Layer 6: the Jacobian fibration of a quartic family

Weierstrass data on `ℙ¹` with fundamental line bundle `O(d)`, the Weierstrass model, the
correspondence with Jacobian elliptic surfaces, `χ(O_S) = d`, the discriminant count and the bound
`deg j ≤ 12d` are EllipticSurfacesAndUniruledness §§3.1–3.6. This layer computes
those data for the Jacobian of a quartic family and identifies the resulting surface with the
Jacobian fibration of the genus-one fibration of g.

### 6.1 Minimal Weierstrass data of a short curve over `k(t)`

Let `char k ≠ 2, 3` and E an elliptic curve `Y² = X³ + AX + B` over `k(t)`. There are polynomials
`A₀, B₀ ∈ k[t]` and `u ∈ k(t)^×` with `(A₀, B₀) = (u⁴A, u⁶B)` such that `(A₀, B₀)`, read with weight
`d(E) := max(⌈deg A₀/4⌉, ⌈deg B₀/6⌉)`, are minimal Weierstrass data on `ℙ¹` in the sense of
EllipticSurfacesAndUniruledness Convention 9: for every monic irreducible p, not
(`p⁴ ∣ A₀` and `p⁶ ∣ B₀`), and at `s = 1/t`, not (`s⁴ ∣ s^{4d}A₀(1/s)` and `s⁶ ∣ s^{6d}B₀(1/s)`).
The pair is unique up to `(A₀, B₀) ↦ (λ⁴A₀, λ⁶B₀)` with `λ ∈ k^×`, and `d(E)` depends only on the
`k(t)`-isomorphism class of E. Minimality at p agrees with Mathlib's `WeierstrassCurve.IsMinimal`
over the localization of `k[t]` at p, and minimality at infinity with `IsMinimal` over the
localization of `k[s]` at `(s)` applied to the reflected chart.

The procedure is explicit: clear denominators by `u = c` with `c ∈ k[t]` (`(c⁴A, c⁶B)` integral), then
for each monic irreducible p with `p⁴ ∣ A₀` and `p⁶ ∣ B₀` replace `(A₀, B₀)` by `(A₀/p⁴, B₀/p⁶)`; this
terminates because `deg(4A₀³ + 27B₀²)` drops by 12 deg p. Then d is the least weight containing
`(A₀, B₀)`, and minimality at infinity holds because a non-minimal chart at infinity would allow the
weight `d − 1`.

*Needs:* EllipticSurfacesAndUniruledness §3.2 (Weierstrass data on `ℙ¹`, short
form, `HasWeightAtMost`) and Convention 9 (minimality); Mathlib `WeierstrassCurve.IsMinimal`,
`Localization.AtPrime`, `Polynomial.reflect`; Tau Ceti `WeierstrassCurve.exists_smul_eq_minimal`;
§0.2.

([Mi], Lecture III; [Si], VII.1, Remark 1.1, p. 186.)

**Checks.**

- `(A, B) = (t⁴, t⁶)` minimalizes to `(1, 1)` with `d = 0`; read with weight 2 it would be minimal
  neither at 0 nor at infinity (EllipticSurfacesAndUniruledness §3.3, Checks).
- `(A, B) = (1, 1)` read with weight 1 is not minimal at infinity: `s⁴ ∣ s⁴` and `s⁶ ∣ s⁶`.
- `(A, B) = (−81t, −729t)` has `d = 1` and is minimal at 0 (`v(A) = 1`) and at infinity
  (`v_∞(A) = 3 < 4`).

### 6.2 The index of a quartic family

For g over `k[t]` with `Δ(g) ≠ 0`, `char k ≠ 2, 3`, define the index `d(g) := d(E_{I(t),J(t)})` (§6.1,
with `(A, B) = (−27I, −27J)`). Prove:

- If `deg a_i ≤ α + βi` (§5.1), then `(−27I, −27J)` has weight at most `⌈(α + 2β)/2⌉` in the sense of
  `HasWeightAtMost`, so `d(g) ≤ ⌈(α + 2β)/2⌉`.
- `d(g)` and `deg j_g` are invariant under `PGL₂(k(t))`-equivalence and scaling `g ↦ λ²g`,
  `λ ∈ k(t)^×` (§§0.2, 1.2), and under Möbius changes of the parameter t.
- With `D₀ = −16(4A₀³ + 27B₀²)` for the minimal data, `Σ_p deg(p) v_p(D₀) + (12d(g) − deg D₀) = 12d(g)`,
  and the zeros of `D₀` on `ℙ¹` are the points where the minimal Weierstrass fibre is singular.

For the proof, §5.1 gives `deg(−27I) ≤ 2α + 4β ≤ 4⌈(α+2β)/2⌉` and `deg(−27J) ≤ 3α + 6β ≤ 6⌈(α+2β)/2⌉`;
minimalization only lowers the weight. Invariance follows from §0.2 (isomorphic curves over `k(t)`
have the same minimal data up to `λ ∈ k^×`). The last item is the definition of the order at infinity
for a section of `O(12d)`.

*Needs:* §§0.2, 1.2, 5.1, 5.2, 6.1; EllipticSurfacesAndUniruledness §3.2.

**Checks.**

- `x⁴ + t x²y² + y⁴`: `(α, β) = (1, 0)`, data `(−27(t² + 12), −27(−2t³ + 72t))` of weight 1, minimal;
  `D₀ = c(t − 2)²(t + 2)²` with `v_∞ = 8`, and `2 + 2 + 8 = 12`.
- `x³y − t xy³ − t y⁴`: data `(−81t, −729t)`, `d = 1`, `D₀ = c t²(4t − 27)`, `v_∞ = 9`; `2 + 1 + 9 = 12`.
- `x⁴ + t⁴ y⁴`: `(A, B) = (−324t⁴, 0)` minimalizes at `t` to `(−324, 0)`, so `d = 0` and the family is
  isotrivial with constant Jacobian `E_{12,0}`, although its fibres over `t ≠ 0` are the curves
  `z² = x⁴ + t⁴y⁴ ≅ z² = x⁴ + y⁴` (rescale `y`).

### 6.3 The Jacobian fibration and its j-map

For g over `k[t]` with `Δ(g) ≠ 0`, `k` algebraically closed of characteristic not 2 or 3, let
`f : X_g → ℙ¹_k` be the relatively minimal regular proper model of the generic fibre `C_η` (a
genus-one fibration, NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 4.17). Then:

- The Jacobian fibration of `X_g` (NeronModelsAndSemistableAbelianVarietiesPartII §4.17) is the
  Jacobian elliptic surface attached by EllipticSurfacesAndUniruledness §3.3 to the
  minimal data of §6.2, because its generic fibre is `jacobian C_η ≅ E_{I(t),J(t)}` (§5.2).
- Its fundamental line bundle has degree `d(g)`, so `χ(O_{X_g}) = d(g)`
  (EllipticSurfacesAndUniruledness §§3.4, 3.7).
- The functional j-invariant of `X_g` (EllipticSurfacesAndUniruledness
  Convention 10) is `j_g` of
  §5.2, and its degree `ratFuncMapDegree j_g` is computed by §5.4 and certified by §§5.5–5.6.

For the proof, the functional j-invariant is by definition that of the Jacobian of the generic fibre;
§2.5 over `k(t)` identifies it with `E_{I(t),J(t)}`, and §0.1 computes its j. The minimal data of
§6.1 represent the same curve over `k(t)`, so EllipticSurfacesAndUniruledness
§3.3 applies.

*Needs:* §§2.5, 5.2, 5.4–5.6, 6.1, 6.2; NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 4.17;
EllipticSurfacesAndUniruledness Convention 10 and §§3.3, 3.4, 3.7.

([Mi], Lectures II–III.)

**Checks.**

- `x⁴ + t y⁴`: data `(−324t, 0)` of weight 1, `D₀ = c t³` with `v_∞ = 9`, fibres of types `III` and
  `III*`, `χ(O_{X_g}) = 1`, and `j_g = 1728` constant.
- A quartic with constant coefficients has `d(g) = 0` and `X_g ≅ C_g × ℙ¹`.
- `x³y + t x²y² − y⁴`: `d = 1`, three `I₁` fibres and an `I₃*` fibre at infinity, and
  `deg j_g = 3 + 3 = 6 ≤ 12d`.

## Worked examples

The following families are acceptance tests; each item is computed by the stated layers.

| g over `k[t]` | `I` | `J` | `Δ` | `j_g` | `deg j_g` | d | fibres |
|---|---|---|---|---|---|---|---|
| `x⁴ + t x²y² + y⁴` | `t² + 12` | `−2t³ + 72t` | `16(t² − 4)²` | `16(t² + 12)³/(t² − 4)²` | 6 | 1 | `I₂, I₂, I₂*` |
| `x³y + t x²y² − y⁴` | `t²` | `27 − 2t³` | `4t³ − 27` | `256t⁶/(4t³ − 27)` | 6 | 1 | `3I₁, I₃*` |
| `x³y − t xy³ − t y⁴` | `3t` | `27t` | `t²(4t − 27)` | `6912t/(4t − 27)` | 1 | 1 | `II, I₁, III*` |
| `x⁴ + t y⁴` | `12t` | `0` | `256t³` | `1728` | 0 | 1 | `III, III*` |

Over `𝔽₁₀₁` the second family has `deg j = 6` by the certificate of §5.5, and §5.6 transfers this to a
lower bound over `ℚ`, matched by §5.4's upper bound `6α + 12β = 6`.

## Scope and ownership

Owned here: the curve `C_g` of a binary quartic as a genus-one curve (as opposed to HyperellipticCurves'
general model), its isomorphisms under `PGL₂` and scaling, its invariant differential; the twisting
lemma and Weil's theorem for binary quartics, plane cubics and quadric intersections, with the
geometric reading of their classes in `WC(E/K)`; the covering map `π_g` and its relation to `[2]` and
to the cubic invariant; the gcd formula for `ratFuncMapDegree` and its invariance under inversion
and Möbius maps, degrees of j-maps of quartic families with certificates and specialization; the minimalization of a short
curve over `k(t)` to Weierstrass data on `ℙ¹`, the index of a quartic family, and the identification
of the Jacobian fibration of a quartic family.

Not owned here, with owners:

- Binary quartic coefficients, invariants, discriminant, heights: ArithmeticStatisticsPartI §0.3.
  Covariants, syzygy, `PGL₂`-orbits, cubic invariant, `E(K)/2E(K)` and 2-Selmer parametrizations,
  ternary cubic invariants and projections: ArithmeticStatisticsPartII §§1.5–1.7, which this
  roadmap consumes, adding only the geometry. Genus-one stabilizer group schemes:
  ArithmeticStatisticsPartII §1.14. Orbit bijections of genus-one models of degrees 3, 4 and 5
  with `E(K)/nE(K)` and `Sel_n(E)`, their stabilizers and `E[n]`-coverings: ArithmeticStatisticsPartII
  §1.7 (degree-three, four and five descent); this roadmap supplies only the identification of the
  Jacobian of a single model (§§4.2, 4.4).
- The correspondence between marked genus-one torsors and `H¹(K, E)`, and the vanishing of the class
  exactly when there is a rational point: HeightsRationalPointsAndObstructions §3.17. This roadmap
  computes the class by the cocycle of a differential-preserving trivialization (§2.2).
- The pole-divisor degree of a rational function and its equality with `[k(t) : k(f)]`:
  AlgebraicCurves §3.5. The height `Height.logHeight₁` on `RatFunc k` and its multiplicativity under
  composition: ArithmeticDynamics §0.27b.
- The general double-cover model, its discriminant, smoothness and function field:
  HyperellipticCurves Layer 0.
- Picard schemes, `jacobian X`, Picard torsors, the Picard–Brauer obstruction:
  SchemeAndStackFoundations §§3.6–3.7 and JacobianChallenge Layer D.
- Elliptic curves, isogenies, twists, `WC(E/K)` as cohomology, minimal models over a DVR, Tate's
  algorithm: EllipticCurves Layers 0.5–7 and Mathlib.
- Genus-one fibrations, minimal regular models, Kodaira fibres, canonical bundle formula and the
  rational case: NeronModelsAndSemistableAbelianVarietiesPartII Layers 2 and 4.
- Weierstrass data on curves of every weight, the Weierstrass model, Jacobian elliptic surfaces,
  `p_g`, `q`, `χ(O_S) = d`, the discriminant count `Σ e(F_p) = 12d`, the functional j-invariant with
  `deg j ≤ 12χ`, and uniruledness: EllipticSurfacesAndUniruledness Layers 0 and 2–4.
- Genus-one models of degree 5 and higher and their invariants are outside this roadmap.

## Exact supplier contracts

### From Mathlib

`WeierstrassCurve` with `c₄`, `c₆`, `Δ`, `j`, `IsElliptic`, `IsShortNF`, `VariableChange`,
`variableChange_j`, `exists_variableChange_of_j_eq` (isomorphism over an algebraically closed field
from equal j), `IsMinimal`; `WeierstrassCurve.Affine.Point`, `slope`, `addX`, `addY`; `RatFunc`,
`RatFunc.num`, `RatFunc.denom`, `RatFunc.intDegree`, `RatFunc.finrank_eq_max_natDegree`;
`Polynomial.reflect`, `Polynomial.natDegree_map_le`, `EuclideanDomain.gcd`, `IsCoprime`;
`Matrix.GeneralLinearGroup`, `Matrix.ProjGenLinGroup`, `Matrix.det`; `KaehlerDifferential`;
`QuadraticForm`, `QuadraticMap.not_anisotropic_iff_exists`; `Localization.AtPrime`.

### From Tau Ceti

From `TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass`: `WeierstrassCurve.shortCurve`,
`WeierstrassCurve.smul_shortCurve`, `WeierstrassCurve.ofCInvariants`. From
the `TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.*` modules: `WeierstrassCurve.projModel`,
`WeierstrassCurve.projModelPoint`, `WeierstrassCurve.toEllipticCurveGeom`,
`WeierstrassCurve.pointAddEquivPicZero`. From the `TauCeti.AlgebraicGeometry.EllipticCurve.Affine.*`
modules:
`WeierstrassCurve.Affine.invariantDifferential`,
`WeierstrassCurve.Affine.mapSemilinear_translation_invariantDifferential`,
`WeierstrassCurve.Affine.genus_functionField`. From the `TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.*` modules:
`TauCeti.Isogeny.pullbackDifferential`,
`TauCeti.Isogeny.pullbackDifferential_mulByIntIsogeny_invariantDifferential`. From
`TauCeti.AlgebraicGeometry.EllipticCurve.MordellWeil.XSubT`: `WeierstrassCurve.Affine.A`,
`WeierstrassCurve.Affine.M`, `WeierstrassCurve.Affine.μ`, `WeierstrassCurve.Affine.ker_μ_eq`. From
`TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.AbelianVariety`: `WeierstrassCurve.toAbelianVariety`.
From `TauCeti.AlgebraicGeometry.EllipticCurve.QuadraticTwist.Basic`: `WeierstrassCurve.quadraticTwistOf`.
From `TauCeti.AlgebraicGeometry.EllipticCurve.MinimalModel.Basic`: `WeierstrassCurve.exists_smul_eq_minimal`.
From `TauCeti.AlgebraicGeometry.WeilDivisor.Scheme.GenusOne`:
`TauCeti.AlgebraicGeometry.SchemeWeilDivisor.degreeOneEquivPicZero`. From the function-field library:
`TauCeti.genus`, `TauCeti.genus_eq_of_sq_eq`, `TauCeti.genus_eq_of_isHomogeneous`.

### From ArithmeticStatisticsPartI

Binary quartic form, binary quartic invariants, relative invariance of i and j, quartic discriminant
is the polynomial discriminant (all §0.3), with their normalizations: descending x-degree, row-vector
substitution, `27Δ = 4I³ − J²` integrally.

### From ArithmeticStatisticsPartII

From §1.5: pgl2 orbits and stabilizers of binary quartic forms, soluble binary quartic forms,
covariants of a binary quartic, syzygy of binary quartic covariants, cubic invariant of a binary
quartic, linear factor forms. From §1.6: quartic of a point, cubic invariant of the quartic of a point,
binary quartic parametrization of e mod 2e. From §1.7: ternary cubic forms and their invariants,
invariance of ternary cubic invariants, projection of a plane cubic from a rational point. The
carrier `BinaryQuartic.curveIJ` is `E_{I,J}`.

### From HyperellipticCurves

§§0.2–0.4 and 0.6 at genus one: `Model K 1`, its weighted-projective scheme, discriminant convention
(`Δ = 2^{−8} disc₄(4f)` at `h = 0`, which is `2⁴Δ(g)`), smoothness criterion, function field and the
involution.

### From SchemeAndStackFoundations and JacobianChallenge

SchemeAndStackFoundations §0.11 (`field_extension_descent`, descent of Galois-invariant morphisms),
§3.2 (genus-one curves), §3.6 (`jacobian`, `picardComponent_zero`, `picardComponent_torsor`,
`picardComponent_point_iff`); JacobianChallenge Layers B and D (genus, Picard scheme).

### From EllipticCurves

Layer 0.5 (translations, Galois actions and descent of function-field maps), Layer 4 (minimal models
over a DVR), Layer 5 (twists and `Aut(E, O)`), Layer 7 (the Weil–Châtelet group `WC(E/K)` and `Ш`).

### From NeronModelsAndSemistableAbelianVarietiesPartII

§2.1 (genus-one fibration) and §4.17 (global regular minimal Jacobian fibration).

### From EllipticSurfacesAndUniruledness

Convention 9 (Weierstrass data,
weights and minimality), Convention 10 (`ratFuncMapDegree` and the functional j-invariant), §3.2
(Weierstrass data on `ℙ¹` with `HasWeightAtMost`, reduction to short form), §3.3 (the correspondence
between minimal data and Jacobian elliptic surfaces), §3.4 (`χ(O_S) = d`) and §3.7 (`χ(O_X) = χ(O_J)` and
equality of functional j-invariants for a fibration without a section).

### From AlgebraicCurves

AlgebraicCurves §3.5 (degree of the pole divisor of a rational function), §§9.1–9.3 (differentials
and their divisors) and §10.5 (smooth plane curves).

### From ArithmeticDynamics

§0.27b: `Height.logHeight₁ f = max(deg f.num, deg f.denom)` on `RatFunc k` and
`h(f ∘ u) = h(f)·h(u)` for nonconstant f, u.

### From HeightsRationalPointsAndObstructions

§3.17: `genusOne_torsor_equiv_weilChatelet`, the correspondence between genus-one curves marked by
`Pic⁰ ≅ E` and `H¹(K, E)`, with class zero iff the curve has a K-point.

## References

[Fi] Tom Fisher. [The invariants of a genus one curve](https://arxiv.org/abs/math/0610318).
arXiv:math/0610318v1 (10 October 2006); Proceedings of the London Mathematical Society (3) 97 (2008),
753–782. Locators use the arXiv v1 pagination: §2 (Definition 2.1, Lemma 2.2, Proposition 2.3,
Lemmas 2.4–2.5), pp. 3–5; §5.4 (Proposition 5.19, Lemmas 5.20–5.21, Proposition 5.23), pp. 21–24;
§6, pp. 25–26.

[CFS] J. E. Cremona, T. A. Fisher and M. Stoll. [Minimisation and reduction of 2-, 3- and 4-coverings
of elliptic curves](https://arxiv.org/abs/0908.1741). arXiv:0908.1741v1 (12 August 2009); Algebra &
Number Theory 4 (2010), 763–820. Definitions 2.2–2.4, pp. 4–6; Theorem 2.8, p. 6; Lemma 3.11.

[CF] J. E. Cremona and T. A. Fisher. [On the equivalence of binary quartics](https://johncremona.github.io/papers/quartequiv.pdf).
Journal of Symbolic Computation 44 (2009), 673–682. Locators use the page numbers printed on the
authors' preprint at the link: Section 1, p. 2; Lemma 5, p. 5; Theorem 13, p. 10.

[We] André Weil. Remarques sur un mémoire d'Hermite. Archiv der Mathematik 5 (1954), 197–202.

[Si] Joseph H. Silverman. *The Arithmetic of Elliptic Curves*, second edition, Graduate Texts in
Mathematics 106, Springer, 2009.

[Mi] Rick Miranda. *The Basic Theory of Elliptic Surfaces*. Dottorato di Ricerca in Matematica, ETS
Editrice, Pisa, 1989.

[BS] Manjul Bhargava and Arul Shankar. [Binary quartic forms having bounded invariants, and the
boundedness of the average rank of elliptic curves](https://arxiv.org/abs/1006.1002v3). Annals of
Mathematics 181 (2015), 191–242.

[Ca] J. W. S. Cassels. *Lectures on Elliptic Curves*. London Mathematical Society Student Texts 24,
Cambridge University Press, 1991.

