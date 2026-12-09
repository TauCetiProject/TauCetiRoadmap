import Mathlib
import TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass
import TauCeti.AlgebraicGeometry.EllipticCurve.MordellWeil.XSubT

/-!
# Genus-one curves and their Jacobians: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for headline theorems; discharging them finishes neither
all the targets of a layer nor the roadmap. Section references are to `README.md`. The headlines
are stated against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions they need.

Binary quartics are coefficient vectors `Fin 5 → R` in descending `x`-degree, as in
ArithmeticStatisticsPartI §0.3; the invariants, the covariants `g₄`, `g₆`, the irrational covariant
and the curve `E_{I,J}` are restated here in the normalizations of ArithmeticStatisticsPartI §0.3
and ArithmeticStatisticsPartII §1.5. `ratFuncMapDegree` and `HasWeightAtMost` are local copies of
the definitions of the EllipticSurfacesAndUniruledness roadmap (Convention 10 and §3.2), and
`IsMinimalShortData` states the minimality of its Convention 9 for short data.

The general theory of genus-one models of degrees 1 to 5 enters here through its explicit
algebraic shadow: the Jacobian curve `E⟨c₄, c₆⟩` (README Convention 5) with its discriminant, the
generalized binary quartics `(P, Q)` (README Convention 2) with their integral `a`-invariants
(README §2.5), whose `c₄`, `c₆`, `Δ` specialize at `P = 0` to `2⁴I`, `2⁵J`, `2⁴Δ(g)`, and the
binary-quartic corollaries of Layers 2, 3, 5 and 6.

The following headline theorems are not statable at the pins, and nothing is stated in their
place here:

* The Jacobian theorem `jacobian C_Φ ≅ E_Φ` for models of degree `n ≤ 5` (README §§2.4–2.6),
  including Weil's formula for binary quartics: the Jacobian of a curve without a rational point
  (SchemeAndStackFoundations §3.6) and the curves `C_Φ` as schemes are not in the pinned
  libraries. For binary quartics, the explicit content on points is stated below: the covering
  map lands on `E_{I,J}`, is the doubling map on the linear-factor form, and maps the rational
  points of `C_g` onto the coset of `2E(K)` cut out by the cubic invariant.
* The invariants `c₄`, `c₆` of ternary cubics, quadric intersections and Pfaffian models as
  polynomials (README §1.3), the bijection between models with fixed invariants and `ker Ob_n`
  (README §4.3), and the minimisation theorems (README Layer 7): Pfaffians, the Galois cohomology
  group `H¹(K, E[n])` of an elliptic curve with the obstruction map `Ob_n` to the Brauer group
  (Mathlib has `BrauerGroup`, but not this map), and minimal models of genus-one curves are not in
  the pinned libraries.
* The Jacobian theorem in arbitrary degree (README §2.7): higher secant varieties, minimal free
  resolutions and the existence of Fisher's matrix Ω are not in the pinned libraries. The invariants
  `c₄(Ω)`, `c₆(Ω)` of an alternating matrix of quadratic forms are defined below, with their
  invariance and weights.
* The identification of the Jacobian fibration of a family with the Jacobian elliptic surface of
  its minimal Weierstrass data (README §6.3): Jacobian elliptic surfaces over `ℙ¹` and regular
  minimal models of genus-one fibrations are not in the pinned libraries. The minimal data
  themselves are stated below.
-/

noncomputable section

open Polynomial
open scoped Classical

namespace TauCetiRoadmap.GenusOneCurvesAndJacobians

/-! ## Conventions: binary quartics, invariants, covariants and the covering map -/

/-- A binary quartic `a x⁴ + b x³y + c x²y² + d xy³ + e y⁴`, coefficients in descending `x`-degree
(ArithmeticStatisticsPartI §0.3). -/
abbrev BinaryQuartic (R : Type*) := Fin 5 → R

namespace BinaryQuartic

variable {R : Type*} [CommRing R]

/-- Evaluation `g(x, y)`. -/
def eval (g : BinaryQuartic R) (x y : R) : R :=
  g 0 * x ^ 4 + g 1 * x ^ 3 * y + g 2 * x ^ 2 * y ^ 2 + g 3 * x * y ^ 3 + g 4 * y ^ 4

/-- The invariant `I = 12ae − 3bd + c²`. -/
def invI (g : BinaryQuartic R) : R := 12 * g 0 * g 4 - 3 * g 1 * g 3 + g 2 ^ 2

/-- The invariant `J = 72ace + 9bcd − 27ad² − 27b²e − 2c³`. -/
def invJ (g : BinaryQuartic R) : R :=
  72 * g 0 * g 2 * g 4 + 9 * g 1 * g 2 * g 3 - 27 * g 0 * g 3 ^ 2 - 27 * g 1 ^ 2 * g 4 -
    2 * g 2 ^ 3

/-- The integral fixed-degree discriminant, with `27 Δ = 4 I³ − J²`
(ArithmeticStatisticsPartI §0.3). -/
def disc (g : BinaryQuartic R) : R :=
  let a := g 0; let b := g 1; let c := g 2; let d := g 3; let e := g 4
  256 * a ^ 3 * e ^ 3 - 192 * a ^ 2 * b * d * e ^ 2 - 128 * a ^ 2 * c ^ 2 * e ^ 2 +
    144 * a ^ 2 * c * d ^ 2 * e - 27 * a ^ 2 * d ^ 4 + 144 * a * b ^ 2 * c * e ^ 2 -
    6 * a * b ^ 2 * d ^ 2 * e - 80 * a * b * c ^ 2 * d * e + 18 * a * b * c * d ^ 3 +
    16 * a * c ^ 4 * e - 4 * a * c ^ 3 * d ^ 2 - 27 * b ^ 4 * e ^ 2 + 18 * b ^ 3 * c * d * e -
    4 * b ^ 3 * d ^ 3 - 4 * b ^ 2 * c ^ 3 * e + b ^ 2 * c ^ 2 * d ^ 2

/-- The quartic covariant `g₄` (Cremona–Fisher; ArithmeticStatisticsPartII `BinaryQuartic.hessian`),
evaluated at `(x, y)`. -/
def g₄ (g : BinaryQuartic R) (x y : R) : R :=
  let a := g 0; let b := g 1; let c := g 2; let d := g 3; let e := g 4
  (3 * b ^ 2 - 8 * a * c) * x ^ 4 + 4 * (b * c - 6 * a * d) * x ^ 3 * y +
    2 * (2 * c ^ 2 - 24 * a * e - 3 * b * d) * x ^ 2 * y ^ 2 +
    4 * (c * d - 6 * b * e) * x * y ^ 3 + (3 * d ^ 2 - 8 * c * e) * y ^ 4

/-- The sextic covariant `g₆` (Cremona–Fisher; ArithmeticStatisticsPartII §1.5), evaluated at
`(x, y)`. -/
def g₆ (g : BinaryQuartic R) (x y : R) : R :=
  let a := g 0; let b := g 1; let c := g 2; let d := g 3; let e := g 4
  (b ^ 3 + 8 * a ^ 2 * d - 4 * a * b * c) * x ^ 6 +
    2 * (16 * a ^ 2 * e + 2 * a * b * d - 4 * a * c ^ 2 + b ^ 2 * c) * x ^ 5 * y +
    5 * (8 * a * b * e + b ^ 2 * d - 4 * a * c * d) * x ^ 4 * y ^ 2 +
    20 * (b ^ 2 * e - a * d ^ 2) * x ^ 3 * y ^ 3 -
    5 * (8 * a * d * e + b * d ^ 2 - 4 * b * c * e) * x ^ 2 * y ^ 4 -
    2 * (16 * a * e ^ 2 + 2 * b * d * e - 4 * c ^ 2 * e + c * d ^ 2) * x * y ^ 5 -
    (d ^ 3 + 8 * b * e ^ 2 - 4 * c * d * e) * y ^ 6

/-- The sixteen-term `disc` is the discriminant of the invariants: `27 Δ = 4 I³ − J²` over every
commutative ring (ArithmeticStatisticsPartI §0.3). -/
example (g : BinaryQuartic R) : 27 * disc g = 4 * invI g ^ 3 - invJ g ^ 2 := by
  simp only [disc, invI, invJ]
  ring

/-- The covariants satisfy the syzygy `27 g₆² = g₄³ − 48 I g² g₄ − 64 J g³`
(ArithmeticStatisticsPartII §1.5). -/
example (g : BinaryQuartic R) (x y : R) :
    27 * g₆ g x y ^ 2 = g₄ g x y ^ 3 - 48 * invI g * eval g x y ^ 2 * g₄ g x y -
      64 * invJ g * eval g x y ^ 3 := by
  simp only [g₆, g₄, eval, invI, invJ]
  ring

/-- The linear-factor normal form `q_O = x³y − (I/3)xy³ − (J/27)y⁴`. -/
def linearFactorForm {K : Type*} [Field K] (I J : K) : BinaryQuartic K :=
  ![0, 1, 0, -I / 3, -J / 27]

end BinaryQuartic

open BinaryQuartic

/-- `E_{I,J} : Y² = X³ − 27 I X − 27 J`, Tau Ceti's short curve with `A = −27I`, `B = −27J`. -/
abbrev curveIJ {R : Type*} [CommRing R] (I J : R) : WeierstrassCurve R :=
  WeierstrassCurve.shortCurve (-27 * I) (-27 * J)

/-- The `X`-coordinate `3 g₄(x, y)/(4z²)` of the covering map `π_g`. -/
def coveringX {K : Type*} [Field K] (g : BinaryQuartic K) (x y z : K) : K :=
  3 * g₄ g x y / (4 * z ^ 2)

/-- The `Y`-coordinate `27 g₆(x, y)/(8z³)` of the covering map `π_g`. -/
def coveringY {K : Type*} [Field K] (g : BinaryQuartic K) (x y z : K) : K :=
  27 * g₆ g x y / (8 * z ^ 3)

/-! ## Layer 0: the Jacobian curve and its invariants -/

/-- The Jacobian curve `E⟨c₄, c₆⟩ : Y² = X³ − 27 c₄ X − 54 c₆` (README Convention 5). -/
abbrev jacobianCurve {R : Type*} [CommRing R] (c₄ c₆ : R) : WeierstrassCurve R :=
  WeierstrassCurve.shortCurve (-27 * c₄) (-54 * c₆)

/-- The discriminant of `E⟨c₄, c₆⟩` is `2⁶ 3⁹ (c₄³ − c₆²)`, that is `6¹² Δ` when
`c₄³ − c₆² = 1728 Δ` (README §0.1). -/
example {R : Type*} [CommRing R] (c₄ c₆ : R) :
    (jacobianCurve c₄ c₆).Δ = 2 ^ 6 * 3 ^ 9 * (c₄ ^ 3 - c₆ ^ 2) := by
  simp only [jacobianCurve, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈, WeierstrassCurve.shortCurve]
  ring

/-- For a binary quartic, `E_{(0,g)} = E⟨2⁴I, 2⁵J⟩` is `E_{16I,64J}` (README Convention 5). -/
example {R : Type*} [CommRing R] (I J : R) :
    jacobianCurve (16 * I) (32 * J) = curveIJ (16 * I) (64 * J) := by
  simp only [jacobianCurve, curveIJ, WeierstrassCurve.shortCurve]
  congr 1; ring

/-- A generalized binary quartic `y² + P(x, z) y = Q(x, z)`, a genus-one model of degree 2
(README Convention 2): `P = l x² + m xz + n z²` and `Q = a x⁴ + b x³z + c x²z² + d xz³ + e z⁴`. -/
structure GenBinaryQuartic (R : Type*) where
  /-- The coefficients `(l, m, n)` of `P`. -/
  P : Fin 3 → R
  /-- The coefficients `(a, b, c, d, e)` of `Q`. -/
  Q : BinaryQuartic R

namespace GenBinaryQuartic

variable {R : Type*} [CommRing R]

/-- The Weierstrass curve of `a`-invariants of a generalized binary quartic (README §2.5),
following Cremona–Fisher–Stoll; its `c₄`, `c₆` are the invariants of the model. -/
def aCurve (φ : GenBinaryQuartic R) : WeierstrassCurve R :=
  let l := φ.P 0; let m := φ.P 1; let n := φ.P 2
  let a := φ.Q 0; let b := φ.Q 1; let c := φ.Q 2; let d := φ.Q 3; let e := φ.Q 4
  { a₁ := m
    a₂ := c - l * n
    a₃ := l * d + n * b
    a₄ := -4 * a * e + b * d - (l ^ 2 * e + l * n * c + n ^ 2 * a)
    a₆ := -4 * a * c * e + a * d ^ 2 + b ^ 2 * e -
      (l ^ 2 * c * e + m ^ 2 * a * e + n ^ 2 * a * c + l * n * b * d) + l * m * b * e +
        m * n * a * d }

/-- At `P = 0` the invariants are `c₄ = 2⁴ I` and `c₆ = 2⁵ J` (README §1.3). -/
example (g : BinaryQuartic R) : (aCurve ⟨0, g⟩).c₄ = 16 * invI g := by
  simp only [aCurve, WeierstrassCurve.c₄, WeierstrassCurve.b₂, WeierstrassCurve.b₄, invI,
    Pi.zero_apply]
  ring

example (g : BinaryQuartic R) : (aCurve ⟨0, g⟩).c₆ = 32 * invJ g := by
  simp only [aCurve, WeierstrassCurve.c₆, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, invJ, Pi.zero_apply]
  ring

/-- At `P = 0` the discriminant is `Δ(0, g) = 2⁴ Δ(g)` (README Convention 4). -/
example (g : BinaryQuartic R) : (aCurve ⟨0, g⟩).Δ = 16 * disc g := by
  simp only [aCurve, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈, disc, Pi.zero_apply]
  ring

end GenBinaryQuartic

/-- The discriminant of `E_{I(g),J(g)}` is `2⁴ 3¹² Δ(g)`, over every commutative ring. -/
example {R : Type*} [CommRing R] (g : BinaryQuartic R) :
    (curveIJ (invI g) (invJ g)).Δ = 2 ^ 4 * 3 ^ 12 * disc g := by
  simp only [curveIJ, WeierstrassCurve.Δ, WeierstrassCurve.b₂, WeierstrassCurve.b₄,
    WeierstrassCurve.b₆, WeierstrassCurve.b₈, WeierstrassCurve.shortCurve, disc, invI, invJ]
  ring

/-- **The j-invariant of `E_{I,J}`.** When `E_{I(g),J(g)}` is elliptic,
`j = 6912 I³/(4I³ − J²) = 256 I³/Δ(g)`. -/
theorem j_curveIJ {K : Type*} [Field K] (g : BinaryQuartic K)
    [(curveIJ (invI g) (invJ g)).IsElliptic] :
    (curveIJ (invI g) (invJ g)).j = 6912 * invI g ^ 3 / (4 * invI g ^ 3 - invJ g ^ 2) ∧
      (curveIJ (invI g) (invJ g)).j = 256 * invI g ^ 3 / disc g := by
  sorry

/-! ## Layer 3: the 2-covering of a binary quartic -/

/-- **The covering map is the doubling map on the linear-factor form** (README §3.4): at the point
`(X : 1 : z)` of `C_{q_O}` with `z ≠ 0`, whose image under `φ_O` is the point `(9X, 27z)` of
`E_{I,J}`, the covering map `π_{q_O}` is the point `2·(9X, 27z)`. On points this fixes the sign
that the `X`-coordinate alone leaves open (`[−2] ∘ φ_O` has the same `X`-coordinate). -/
theorem covering_linearFactorForm_eq_two_smul {K : Type*} [Field K] (h2 : (2 : K) ≠ 0)
    (h3 : (3 : K) ≠ 0) (I J : K) {X z : K} (hz : z ≠ 0)
    (hC : z ^ 2 = eval (linearFactorForm I J) X 1) :
    ∃ h h', WeierstrassCurve.Affine.Point.some (W' := (curveIJ I J).toAffine)
        (coveringX (linearFactorForm I J) X 1 z) (coveringY (linearFactorForm I J) X 1 z) h =
      2 • WeierstrassCurve.Affine.Point.some (W' := (curveIJ I J).toAffine) (9 * X) (27 * z) h' := by
  sorry

/-- **The covering map lands on `E_{I,J}`** (README §§3.3–3.4): an affine point of `C_g` with `z ≠ 0`
maps to an affine point of `E_{I(g),J(g)}`. -/
theorem covering_equation {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) (g : BinaryQuartic K)
    {x y z : K} (hz : z ≠ 0) (hC : z ^ 2 = eval g x y) :
    (curveIJ (invI g) (invJ g)).toAffine.Equation (coveringX g x y z) (coveringY g x y z) := by
  sorry

/-- **The image of the rational points is a coset of `2E(K)`** (README §§3.1, 3.5): for a `K`-soluble
binary quartic g with `Δ(g) ≠ 0`, the points `π_g(x : y : z)` for `(x : y : z) ∈ C_g(K)` (the
points with `z = 0` mapping to `O`) form a single coset `P₀ + 2E(K)` in `E_{I(g),J(g)}(K)`. -/
theorem covering_image_eq_coset {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)
    (g : BinaryQuartic K) (hΔ : disc g ≠ 0)
    (hsol : ∃ x y z : K, (x, y) ≠ (0, 0) ∧ z ^ 2 = eval g x y) :
    ∃ P₀ : (curveIJ (invI g) (invJ g)).toAffine.Point,
      {P | ∃ x y z : K, (x, y) ≠ (0, 0) ∧ z ^ 2 = eval g x y ∧
        ((z = 0 ∧ P = 0) ∨ (z ≠ 0 ∧ ∃ h, P = .some (coveringX g x y z) (coveringY g x y z) h))} =
      {P | ∃ Q, P = P₀ + 2 • Q} := by
  sorry

/-- The irrational covariant `G_g(x, y) = g₄(x, y)/3 − (4 g(x, y)/9)·T` of a binary quartic g in
the cubic algebra `K[T]/(T³ − 27 I T − 27 J)` of `E_{I(g),J(g)}` (Tau Ceti's
`WeierstrassCurve.Affine.A`); this is Cremona–Fisher's `(4φg + g₄)/3` with `φ = −T/3`
(ArithmeticStatisticsPartII §1.5). Its square class at a point where it is a unit is the cubic
invariant `z(g)`. -/
def irrationalCovariant {K : Type*} [Field K] (g : BinaryQuartic K) (x y : K) :
    (curveIJ (invI g) (invJ g)).toAffine.A :=
  algebraMap K _ (g₄ g x y / 3) -
    algebraMap K _ (4 * eval g x y / 9) * AdjoinRoot.root (curveIJ (invI g) (invJ g)).toAffine.f

/-- **The coset is cut out by the cubic invariant** (README §3.5): for a `K`-soluble binary
quartic g with `E_{I(g),J(g)}` elliptic and a point `(x₀, y₀)` at which the irrational covariant
is a unit, the image `π_g(C_g(K))` is the fibre of Tau Ceti's descent map
`WeierstrassCurve.Affine.μ` over the square class `z(g)` of `G_g(x₀, y₀)`. -/
theorem covering_image_eq_μ_fibre {K : Type*} [Field K] (g : BinaryQuartic K)
    [(curveIJ (invI g) (invJ g)).IsElliptic]
    (hsol : ∃ x y z : K, (x, y) ≠ (0, 0) ∧ z ^ 2 = eval g x y)
    {x₀ y₀ : K} (hu : IsUnit (irrationalCovariant g x₀ y₀)) :
    {P : (curveIJ (invI g) (invJ g)).toAffine.Point | ∃ x y z : K, (x, y) ≠ (0, 0) ∧
        z ^ 2 = eval g x y ∧ ((z = 0 ∧ P = 0) ∨
          (z ≠ 0 ∧ ∃ h, P = .some (coveringX g x y z) (coveringY g x y z) h))} =
      {P | WeierstrassCurve.Affine.μ (W := (curveIJ (invI g) (invJ g)).toAffine)
          (Multiplicative.ofAdd P) = QuotientGroup.mk hu.unit} := by
  sorry

/-! ## Layer 5: families of models and their j-maps -/

/-- The degree of a rational function as a map `ℙ¹ → ℙ¹` (README Convention 10). Local copy of
`ratFuncMapDegree` of the EllipticSurfacesAndUniruledness roadmap (its Convention 10). -/
def ratFuncMapDegree {k : Type*} [Field k] (f : RatFunc k) : ℕ :=
  max f.num.natDegree f.denom.natDegree

/-- The j-map `256 I³/Δ` of a quartic family over `k[t]`. -/
def jMap {k : Type*} [Field k] (g : BinaryQuartic k[X]) : RatFunc k :=
  algebraMap k[X] (RatFunc k) (256 * invI g ^ 3) / algebraMap k[X] (RatFunc k) (disc g)

/-- **Isobaric degree bounds** (README §5.1). -/
theorem natDegree_invariants_le {k : Type*} [Field k] (g : BinaryQuartic k[X]) (α β : ℕ)
    (hg : ∀ i : Fin 5, (g i).natDegree ≤ α + β * i) :
    (invI g).natDegree ≤ 2 * α + 4 * β ∧ (invJ g).natDegree ≤ 3 * α + 6 * β ∧
      (disc g).natDegree ≤ 6 * α + 12 * β := by
  sorry

/-- **The j-map degree formula** (README §5.4). -/
theorem ratFuncMapDegree_jMap {k : Type*} [Field k] (h2 : (2 : k) ≠ 0) (h3 : (3 : k) ≠ 0)
    (g : BinaryQuartic k[X]) (hΔ : disc g ≠ 0) :
    ratFuncMapDegree (jMap g) = max (3 * (invI g).natDegree) (disc g).natDegree -
      (EuclideanDomain.gcd (invI g ^ 3) (disc g)).natDegree := by
  sorry

/-- **The gcd formula for the degree of a rational function** (README §5.3): for any representation
`f = N/D`, `deg f = max(deg N, deg D) − deg gcd(N, D)`. The j-map degree formula of §5.4 is the case
`N = c₄³`, `D = Δ`. -/
theorem ratFuncMapDegree_div {k : Type*} [Field k] {N D : k[X]} (hD : D ≠ 0) :
    ratFuncMapDegree (algebraMap k[X] (RatFunc k) N / algebraMap k[X] (RatFunc k) D) =
      max N.natDegree D.natDegree - (EuclideanDomain.gcd N D).natDegree := by
  sorry

/-- **Bézout certificate for the degree of a rational function** (README §5.5). -/
theorem ratFuncMapDegree_div_of_certificate {k : Type*} [Field k] {N D G N₁ D₁ A B : k[X]}
    (hD : D ≠ 0) (hN : N = G * N₁) (hD' : D = G * D₁) (hAB : A * N₁ + B * D₁ = 1) :
    ratFuncMapDegree (algebraMap k[X] (RatFunc k) N / algebraMap k[X] (RatFunc k) D) =
      max N₁.natDegree D₁.natDegree := by
  sorry

/-- **Degrees can only drop under specialization** (README §5.6). -/
theorem ratFuncMapDegree_map_le {R k : Type*} [CommRing R] [IsDomain R] [Field k]
    (φ : R →+* k) {N D N₀ D₀ : R[X]} (hrep : N * D₀ = N₀ * D)
    (hD : D.map φ ≠ 0) (hD₀ : D₀.map φ ≠ 0) :
    ratFuncMapDegree (algebraMap k[X] (RatFunc k) (N.map φ) /
        algebraMap k[X] (RatFunc k) (D.map φ)) ≤ max N₀.natDegree D₀.natDegree := by
  sorry

/-! ## Layer 6: the Jacobian fibration of a family of models -/

/-- A Weierstrass equation over `k[t]` has weight at most `d` when `deg aᵢ ≤ i·d`. Local copy of
`HasWeightAtMost` of the EllipticSurfacesAndUniruledness roadmap (its §3.2). -/
def HasWeightAtMost {k : Type*} [Field k] (W : WeierstrassCurve k[X]) (d : ℕ) : Prop :=
  W.a₁.natDegree ≤ d ∧ W.a₂.natDegree ≤ 2 * d ∧ W.a₃.natDegree ≤ 3 * d ∧
    W.a₄.natDegree ≤ 4 * d ∧ W.a₆.natDegree ≤ 6 * d

/-- Minimality of short Weierstrass data `(A, B)` of weight `d` on `ℙ¹` in the sense of the
EllipticSurfacesAndUniruledness roadmap, Convention 9: nonzero discriminant, not both `p⁴ ∣ A` and
`p⁶ ∣ B` at any monic irreducible `p`, and the same for the chart at infinity
`(s^{4d}A(1/s), s^{6d}B(1/s))` at `s`. -/
structure IsMinimalShortData {k : Type*} [Field k] (A B : k[X]) (d : ℕ) : Prop where
  natDegree_A_le : A.natDegree ≤ 4 * d
  natDegree_B_le : B.natDegree ≤ 6 * d
  disc_ne_zero : 4 * A ^ 3 + 27 * B ^ 2 ≠ 0
  minimal_finite : ∀ p : k[X], p.Monic → Irreducible p → ¬(p ^ 4 ∣ A ∧ p ^ 6 ∣ B)
  minimal_infinity : ¬(X ^ 4 ∣ A.reflect (4 * d) ∧ X ^ 6 ∣ B.reflect (6 * d))

/-- **Weight bound for the Jacobian of a quartic family** (README §6.2). -/
theorem hasWeightAtMost_curveIJ {k : Type*} [Field k] (g : BinaryQuartic k[X]) (α β : ℕ)
    (hg : ∀ i : Fin 5, (g i).natDegree ≤ α + β * i) :
    HasWeightAtMost (curveIJ (invI g) (invJ g)) ((α + 2 * β + 1) / 2) := by
  sorry

/-- **Minimal data for the Jacobian of a quartic family** (README §§6.1–6.2): the generic Jacobian
`E_{I(t),J(t)}` over `k(t)` is represented by minimal short Weierstrass data of some weight `d`,
at most `⌈(α + 2β)/2⌉` under the bounds of §5.1. -/
theorem exists_isMinimalShortData {k : Type*} [Field k] (h2 : (2 : k) ≠ 0) (h3 : (3 : k) ≠ 0)
    (g : BinaryQuartic k[X]) (hΔ : disc g ≠ 0) (α β : ℕ)
    (hg : ∀ i : Fin 5, (g i).natDegree ≤ α + β * i) :
    ∃ (d : ℕ) (A B : k[X]), IsMinimalShortData A B d ∧ d ≤ (α + 2 * β + 1) / 2 ∧
      ∃ u : RatFunc k, u ≠ 0 ∧
        algebraMap k[X] (RatFunc k) A = u ^ 4 * algebraMap k[X] (RatFunc k) (-27 * invI g) ∧
        algebraMap k[X] (RatFunc k) B = u ^ 6 * algebraMap k[X] (RatFunc k) (-27 * invJ g) := by
  sorry

/-- **Uniqueness of minimal data** (README §6.1): two minimal short data representing isomorphic
curves over `k(t)` have the same weight and differ by `(λ⁴, λ⁶)` with `λ ∈ kˣ`. -/
theorem isMinimalShortData_unique {k : Type*} [Field k] (h2 : (2 : k) ≠ 0) (h3 : (3 : k) ≠ 0)
    {A B A' B' : k[X]} {d d' : ℕ} (h : IsMinimalShortData A B d) (h' : IsMinimalShortData A' B' d')
    {u : RatFunc k} (hu : u ≠ 0)
    (hA : algebraMap k[X] (RatFunc k) A' = u ^ 4 * algebraMap k[X] (RatFunc k) A)
    (hB : algebraMap k[X] (RatFunc k) B' = u ^ 6 * algebraMap k[X] (RatFunc k) B) :
    d = d' ∧ ∃ c : k, c ≠ 0 ∧ A' = Polynomial.C (c ^ 4) * A ∧ B' = Polynomial.C (c ^ 6) * B := by
  sorry

/-! ## §2.7: Fisher's invariants of an alternating matrix of quadratic forms -/

section FisherInvariants

variable {K : Type*} [Field K] {n : ℕ}

/-- `M_{ij} = Σ_{r,s} ∂Ω_{ir}/∂x_s · ∂Ω_{js}/∂x_r` (README §2.7, [FiJ] (3)). -/
def fisherM (Ω : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K)) :
    Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K) :=
  Matrix.of fun i j => ∑ r, ∑ s, MvPolynomial.pderiv s (Ω i r) * MvPolynomial.pderiv r (Ω j s)

/-- `N_{ijk} = Σ_r ∂M_{ij}/∂x_r · Ω_{rk}` (README §2.7, [FiJ] (3)). -/
def fisherN (Ω : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K)) (i j k : Fin n) :
    MvPolynomial (Fin n) K :=
  ∑ r, MvPolynomial.pderiv r (fisherM Ω i j) * Ω r k

/-- Fisher's invariant `c₄(Ω)` of degree 4 (README §2.7, [FiJ] (4)); for Ω with quadratic entries
the sum is a constant polynomial. -/
def fisherC4 (Ω : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K)) : K :=
  3 * ((n : K) - 2) ^ 2 / (2 ^ 4 * n * (n + 3).choose 5) *
    MvPolynomial.constantCoeff (∑ i, ∑ j, ∑ r, ∑ s,
      MvPolynomial.pderiv r (MvPolynomial.pderiv s (fisherM Ω i j)) *
        MvPolynomial.pderiv i (MvPolynomial.pderiv j (fisherM Ω r s)))

/-- Fisher's invariant `c₆(Ω)` of degree 6 (README §2.7, [FiJ] (5)). -/
def fisherC6 (Ω : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K)) : K :=
  -((n : K) - 2) ^ 3 / (2 ^ 6 * n * (n + 5).choose 7) *
    MvPolynomial.constantCoeff (∑ i, ∑ j, ∑ k, ∑ r, ∑ s, ∑ t,
      MvPolynomial.pderiv r (MvPolynomial.pderiv s (MvPolynomial.pderiv t (fisherN Ω i j k))) *
        MvPolynomial.pderiv i (MvPolynomial.pderiv j (MvPolynomial.pderiv k (fisherN Ω r s t))))

/-- The action `g ⋆ Ω = g^{−T} Ω(xg) g^{−1}` of `GL_n(K)` (README §2.7, [FiJ] §2). -/
def fisherAct (g : GL (Fin n) K) (Ω : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K)) :
    Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K) :=
  let gi : Matrix (Fin n) (Fin n) K := ((g⁻¹ : GL (Fin n) K) : Matrix (Fin n) (Fin n) K)
  let gm : Matrix (Fin n) (Fin n) K := ((g : GL (Fin n) K) : Matrix (Fin n) (Fin n) K)
  (Matrix.transpose gi).map MvPolynomial.C *
    Ω.map (MvPolynomial.aeval fun j => ∑ i, MvPolynomial.C (gm i j) * MvPolynomial.X i) *
    gi.map MvPolynomial.C

/-- **Invariance** ([FiJ], Lemma 2.2): for Ω with homogeneous quadratic entries, `c₄` and `c₆` are
invariant under the action of `GL_n(K)`. -/
theorem fisherC4_fisherAct_fisherC6_fisherAct
    (Ω : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K))
    (hΩ : ∀ i j, (Ω i j).IsHomogeneous 2) (g : GL (Fin n) K) :
    fisherC4 (fisherAct g Ω) = fisherC4 Ω ∧ fisherC6 (fisherAct g Ω) = fisherC6 Ω := by
  sorry

/-- **Weights**: `c₄(λΩ) = λ⁴c₄(Ω)` and `c₆(λΩ) = λ⁶c₆(Ω)`, that is `c₄`, `c₆` are homogeneous of
degrees 4 and 6 in the coefficients of Ω (README §2.7). -/
theorem fisherC4_smul_fisherC6_smul (Ω : Matrix (Fin n) (Fin n) (MvPolynomial (Fin n) K))
    (c : K) :
    fisherC4 ((MvPolynomial.C c : MvPolynomial (Fin n) K) • Ω) = c ^ 4 * fisherC4 Ω ∧
      fisherC6 ((MvPolynomial.C c : MvPolynomial (Fin n) K) • Ω) = c ^ 6 * fisherC6 Ω := by
  sorry

end FisherInvariants

end TauCetiRoadmap.GenusOneCurvesAndJacobians
