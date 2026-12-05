import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Formula
import Mathlib.AlgebraicGeometry.EllipticCurve.Reduction
import Mathlib.FieldTheory.RatFunc.IntermediateField
import Mathlib.RingTheory.Localization.AtPrime.Basic
import TauCeti.AlgebraicGeometry.EllipticCurve.ShortWeierstrass

/-!
# Genus-one curves and their Jacobians: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements are suggested forms of some of the roadmap's targets against the pinned Mathlib
and Tau Ceti; proving them does not finish the definitions, basic theory and comparisons specified
there.

Binary quartics are coefficient vectors `Fin 5 → R` in descending `x`-degree, as in
ArithmeticStatisticsPartI §0.3; the invariants, covariants and the curve `E_{I,J}` are restated
here in the normalizations of ArithmeticStatisticsPartI and ArithmeticStatisticsPartII, so that
this file imports only individual library modules. The Jacobian `Pic⁰` of a curve without a
rational point (SchemeAndStackFoundations §3.6), the curve `C_g` as a scheme (HyperellipticCurves
Layer 0) and the Weierstrass surface over `ℙ¹` are not in the pinned libraries, so Weil's theorem
appears here only through its explicit content: the covering map lands on `E_{I,J}` and is the
doubling map on the linear-factor form.
-/

noncomputable section

open Polynomial
open scoped Classical

namespace TauCetiRoadmap.GenusOneCurvesAndJacobians

/-! ## Conventions: binary quartics, invariants and covariants -/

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

/-- `27 Δ = 4 I³ − J²` over every commutative ring (ArithmeticStatisticsPartI §0.3). -/
theorem disc_mul_twentySeven (g : BinaryQuartic R) :
    27 * disc g = 4 * invI g ^ 3 - invJ g ^ 2 := by
  sorry

/-- The syzygy `27 g₆² = g₄³ − 48 I g² g₄ − 64 J g³` (ArithmeticStatisticsPartII §1.5). -/
theorem syzygy (g : BinaryQuartic R) (x y : R) :
    27 * g₆ g x y ^ 2 = g₄ g x y ^ 3 - 48 * invI g * eval g x y ^ 2 * g₄ g x y -
      64 * invJ g * eval g x y ^ 3 := by
  sorry

/-- The linear-factor normal form `q_O = x³y − (I/3)xy³ − (J/27)y⁴`. -/
def linearFactorForm {K : Type*} [Field K] (I J : K) : BinaryQuartic K :=
  ![0, 1, 0, -I / 3, -J / 27]

end BinaryQuartic

/-! ## Layer 0: the Jacobian curve -/

open BinaryQuartic

/-- `E_{I,J} : Y² = X³ − 27 I X − 27 J`, Tau Ceti's short curve with `A = −27I`, `B = −27J`. -/
abbrev curveIJ {R : Type*} [CommRing R] (I J : R) : WeierstrassCurve R :=
  WeierstrassCurve.shortCurve (-27 * I) (-27 * J)

/-- **The discriminant of `E_{I,J}`.** `Δ(E_{I(g),J(g)}) = 2⁴ 3¹² Δ(g)`. -/
theorem Δ_curveIJ {R : Type*} [CommRing R] (g : BinaryQuartic R) :
    (curveIJ (invI g) (invJ g)).Δ = 2 ^ 4 * 3 ^ 12 * disc g := by
  sorry

/-- **The j-invariant of `E_{I,J}`.** `j = 6912 I³/(4I³ − J²) = 256 I³/Δ(g)`; ellipticity of
`E_{I(g),J(g)}` is equivalent to `Δ(g) ≠ 0` when 2 and 3 are invertible. -/
theorem j_curveIJ {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)
    (g : BinaryQuartic K) [(curveIJ (invI g) (invJ g)).IsElliptic] :
    (curveIJ (invI g) (invJ g)).j = 6912 * invI g ^ 3 / (4 * invI g ^ 3 - invJ g ^ 2) ∧
      (curveIJ (invI g) (invJ g)).j = 256 * invI g ^ 3 / disc g := by
  sorry

/-! ## Layer 3: the covering map -/

/-- The `X`-coordinate `3 g₄(x, y)/(4z²)` of the covering map `π_g`. -/
def coveringX {K : Type*} [Field K] (g : BinaryQuartic K) (x y z : K) : K :=
  3 * g₄ g x y / (4 * z ^ 2)

/-- The `Y`-coordinate `27 g₆(x, y)/(8z³)` of the covering map `π_g`. -/
def coveringY {K : Type*} [Field K] (g : BinaryQuartic K) (x y z : K) : K :=
  27 * g₆ g x y / (8 * z ^ 3)

/-- **The covering map lands on `E_{I,J}`** (README §3.1): an affine point of `C_g` with `z ≠ 0`
maps to an affine point of `E_{I(g),J(g)}`. -/
theorem covering_equation {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) (g : BinaryQuartic K)
    {x y z : K} (hz : z ≠ 0) (hC : z ^ 2 = eval g x y) :
    (curveIJ (invI g) (invJ g)).toAffine.Equation (coveringX g x y z) (coveringY g x y z) := by
  sorry

/-- **The covering map is the doubling map on the linear-factor form** (README §2.3): at the point
`(X : 1 : z)` of `C_{q_O}`, whose image under `φ_O` is `(u, v) = (9X, 27z)`, the covering map equals
the `X`-coordinate of `2·(u, v)`, computed with Mathlib's tangent slope. -/
theorem coveringX_linearFactorForm_eq_double {K : Type*} [Field K] (h2 : (2 : K) ≠ 0)
    (h3 : (3 : K) ≠ 0) (I J : K) {X z : K} (hz : z ≠ 0)
    (hC : z ^ 2 = eval (linearFactorForm I J) X 1) :
    coveringX (linearFactorForm I J) X 1 z =
      (curveIJ I J).toAffine.addX (9 * X) (9 * X)
        ((curveIJ I J).toAffine.slope (9 * X) (9 * X) (27 * z) (27 * z)) := by
  sorry

/-! ## Layer 5: degrees of j-maps -/

/-- The degree of a rational function as a map `ℙ¹ → ℙ¹` (README convention 11). -/
def ratFuncDegree {k : Type*} [Field k] (f : RatFunc k) : ℕ :=
  max f.num.natDegree f.denom.natDegree

/-- `ratFuncDegree` is the field degree `[k(t) : k(f)]` for nonconstant `f`. -/
theorem ratFuncDegree_eq_finrank {k : Type*} [Field k] (f : RatFunc k) (hf : ¬∃ c, f = RatFunc.C c) :
    ratFuncDegree f = Module.finrank (IntermediateField.adjoin k {f}) (RatFunc k) := by
  sorry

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
theorem ratFuncDegree_jMap {k : Type*} [Field k] (h2 : (2 : k) ≠ 0) (h3 : (3 : k) ≠ 0)
    (g : BinaryQuartic k[X]) (hΔ : disc g ≠ 0) :
    ratFuncDegree (jMap g) = max (3 * (invI g).natDegree) (disc g).natDegree -
      (EuclideanDomain.gcd (invI g ^ 3) (disc g)).natDegree := by
  sorry

/-- **Bézout certificate for the degree of a rational function** (README §5.5). -/
theorem ratFuncDegree_div_of_certificate {k : Type*} [Field k] {N D G N₁ D₁ A B : k[X]}
    (hD : D ≠ 0) (hN : N = G * N₁) (hD' : D = G * D₁) (hAB : A * N₁ + B * D₁ = 1) :
    ratFuncDegree (algebraMap k[X] (RatFunc k) N / algebraMap k[X] (RatFunc k) D) =
      max N₁.natDegree D₁.natDegree := by
  sorry

/-- **Degrees can only drop under specialization** (README §5.6). -/
theorem ratFuncDegree_map_le {R k : Type*} [CommRing R] [IsDomain R] [Field k]
    (φ : R →+* k) {N D N₀ D₀ : R[X]} (hrep : N * D₀ = N₀ * D)
    (hD : D.map φ ≠ 0) (hD₀ : D₀.map φ ≠ 0) :
    ratFuncDegree (algebraMap k[X] (RatFunc k) (N.map φ) /
        algebraMap k[X] (RatFunc k) (D.map φ)) ≤ max N₀.natDegree D₀.natDegree := by
  sorry

/-! ## Layer 6: Weierstrass data of index `N` -/

/-- Short Weierstrass data of index `N` over `ℙ¹_k`: sections of `O(4N)` and `O(6N)` (README
convention 12). -/
structure WeierstrassData (k : Type*) [Field k] (N : ℕ) where
  /-- The coefficient `A`, a section of `O(4N)`. -/
  A : k[X]
  /-- The coefficient `B`, a section of `O(6N)`. -/
  B : k[X]
  natDegree_A_le : A.natDegree ≤ 4 * N
  natDegree_B_le : B.natDegree ≤ 6 * N

namespace WeierstrassData

variable {k : Type*} [Field k] {N : ℕ}

/-- The discriminant `−16(4A³ + 27B²)`, a section of `O(12N)`. -/
def disc (W : WeierstrassData k N) : k[X] := -16 * (4 * W.A ^ 3 + 27 * W.B ^ 2)

/-- The chart at infinity `(s^{4N} A(1/s), s^{6N} B(1/s))`. -/
def chartInfinity (W : WeierstrassData k N) : WeierstrassData k N where
  A := W.A.reflect (4 * N)
  B := W.B.reflect (6 * N)
  natDegree_A_le := sorry
  natDegree_B_le := sorry

/-- Minimality at the monic irreducible `p`: not both `p⁴ ∣ A` and `p⁶ ∣ B`. -/
def IsMinimalAt (W : WeierstrassData k N) (p : k[X]) : Prop :=
  ¬(p ^ 4 ∣ W.A ∧ p ^ 6 ∣ W.B)

/-- Minimality at infinity: minimality of the chart at infinity at `s`, that is, not both
`deg A ≤ 4N − 4` and `deg B ≤ 6N − 6`. -/
def IsMinimalAtInfinity (W : WeierstrassData k N) : Prop :=
  W.chartInfinity.IsMinimalAt X

/-- Global minimality. -/
structure IsMinimal (W : WeierstrassData k N) : Prop where
  disc_ne_zero : W.disc ≠ 0
  isMinimalAt : ∀ p : k[X], p.Monic → Irreducible p → W.IsMinimalAt p
  isMinimalAtInfinity : W.IsMinimalAtInfinity

/-- **Discriminant degree** (README §6.3): with `v_∞(D) = 12N − deg D`, the orders of the
discriminant over `k̄` add up to `12N`. -/
theorem card_roots_disc_add (h2 : (2 : k) ≠ 0) (h3 : (3 : k) ≠ 0) [IsAlgClosed k]
    (W : WeierstrassData k N) (hW : W.IsMinimal) :
    Multiset.card W.disc.roots + (12 * N - W.disc.natDegree) = 12 * N := by
  sorry

end WeierstrassData

/-- **Minimal data for the Jacobian of a quartic family** (README §§6.2, 6.4): the generic
Jacobian `E_{I(t),J(t)}` over `k(t)` is represented by minimal Weierstrass data of some index,
unique up to `(A, B) ↦ (λ⁴A, λ⁶B)`, and of index at most `⌈(α + 2β)/2⌉` under the bounds of
§5.1. -/
theorem exists_minimal_weierstrassData {k : Type*} [Field k] (h2 : (2 : k) ≠ 0) (h3 : (3 : k) ≠ 0)
    (g : BinaryQuartic k[X]) (hΔ : disc g ≠ 0) (α β : ℕ)
    (hg : ∀ i : Fin 5, (g i).natDegree ≤ α + β * i) :
    ∃ N : ℕ, ∃ W : WeierstrassData k N, W.IsMinimal ∧ N ≤ (α + 2 * β + 1) / 2 ∧
      ∃ u : RatFunc k, u ≠ 0 ∧
        algebraMap k[X] (RatFunc k) W.A = u ^ 4 * algebraMap k[X] (RatFunc k) (-27 * invI g) ∧
        algebraMap k[X] (RatFunc k) W.B = u ^ 6 * algebraMap k[X] (RatFunc k) (-27 * invJ g) := by
  sorry

end TauCetiRoadmap.GenusOneCurvesAndJacobians
