import Mathlib
import TauCeti.Analysis.PDE.FundamentalSolution.Euclidean.Basic
import TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Carlson.Basic
import TauCeti.Analysis.SpecialFunctions.EllipticIntegral.Carlson.RJ

/-!
# Ellipsoidal figures of equilibrium: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib and Tau Ceti, every theorem with `sorry` and every definition with a
real body.

Space is `EuclideanSpace ℝ (Fin 3)`; semi-axes are `a : Fin 3 → ℝ` with `0 < a i`. The
Newtonian kernel is Tau Ceti's `TauCeti.newtonianKernel 3 x = 1/(4π‖x‖)`, so the potential of
the solid ellipsoid of unit density is `∫_E 1/(4π‖x − y‖) dy`. The index symbols and the
constant of the interior potential are Carlson's `R_D` and `R_F` of Tau Ceti
(`Complex.carlsonRD`, `Complex.carlsonRF`) at positive real arguments. The rotation parameter
`w` stands for `Ω²/(πGρ)`.
-/

open MeasureTheory Set Real Filter Topology

noncomputable section

namespace TauCetiRoadmap.EllipsoidalFiguresOfEquilibrium

/-! ## Layer 1: the potential of a homogeneous ellipsoid -/

/-- 1.1 The solid ellipsoid `x₀²/a₀² + x₁²/a₁² + x₂²/a₂² ≤ 1` with semi-axes `a`. -/
def solidEllipsoid (a : Fin 3 → ℝ) : Set (EuclideanSpace ℝ (Fin 3)) :=
  {x | ∑ i, x i ^ 2 / a i ^ 2 ≤ 1}

/-- 1.1 The bounding surface `x₀²/a₀² + x₁²/a₁² + x₂²/a₂² = 1`. -/
def ellipsoidSurface (a : Fin 3 → ℝ) : Set (EuclideanSpace ℝ (Fin 3)) :=
  {x | ∑ i, x i ^ 2 / a i ^ 2 = 1}

/-- 1.1 The Newtonian potential `∫_E 1/(4π‖x − y‖) dy` of the solid ellipsoid of unit density. -/
def ellipsoidPotential (a : Fin 3 → ℝ) (x : EuclideanSpace ℝ (Fin 3)) : ℝ :=
  ∫ y in solidEllipsoid a, TauCeti.newtonianKernel 3 (x - y)

/-- 1.1 The index symbol `Aᵢ = (2/3) a₀a₁a₂ R_D(aⱼ², aₖ², aᵢ²)`, `{i, j, k} = {0, 1, 2}`, which is
`a₀a₁a₂ ∫₀^∞ du / ((aᵢ² + u) Δ(u))` with `Δ(u)² = (a₀² + u)(a₁² + u)(a₂² + u)`. -/
def indexSymbol (a : Fin 3 → ℝ) (i : Fin 3) : ℝ :=
  2 / 3 * (a 0 * a 1 * a 2) *
    (Complex.carlsonRD ((a (i + 1) ^ 2 : ℝ) : ℂ) ((a (i + 2) ^ 2 : ℝ) : ℂ)
      ((a i ^ 2 : ℝ) : ℂ)).re

/-- 1.1 The constant `I = 2 a₀a₁a₂ R_F(a₀², a₁², a₂²) = a₀a₁a₂ ∫₀^∞ du / Δ(u)` of the interior
potential. -/
def potentialConstant (a : Fin 3 → ℝ) : ℝ :=
  2 * (a 0 * a 1 * a 2) *
    (Complex.carlsonRF ((a 0 ^ 2 : ℝ) : ℂ) ((a 1 ^ 2 : ℝ) : ℂ) ((a 2 ^ 2 : ℝ) : ℂ)).re

/-- 1.1 The index symbols sum to `2` (DLMF 19.21.8). -/
theorem sum_indexSymbol {a : Fin 3 → ℝ} (ha : ∀ i, 0 < a i) :
    ∑ i, indexSymbol a i = 2 := sorry

/-- 1.1 `∑ aᵢ² Aᵢ = I` (DLMF 19.21.9). -/
theorem sum_sq_mul_indexSymbol {a : Fin 3 → ℝ} (ha : ∀ i, 0 < a i) :
    ∑ i, a i ^ 2 * indexSymbol a i = potentialConstant a := sorry

/-- 1.2 The interior potential of a homogeneous ellipsoid is quadratic: at every point of the
closed solid ellipsoid, `∫_E 1/(4π‖x − y‖) dy = (I − ∑ Aᵢ xᵢ²)/4`. -/
theorem ellipsoidPotential_eq {a : Fin 3 → ℝ} (ha : ∀ i, 0 < a i)
    {x : EuclideanSpace ℝ (Fin 3)} (hx : x ∈ solidEllipsoid a) :
    ellipsoidPotential a x = (potentialConstant a - ∑ i, indexSymbol a i * x i ^ 2) / 4 := sorry

/-- 1.3 Newton's theorem on homoeoids: for `t ≥ 1` the shell between the solid ellipsoids with
semi-axes `a` and `t a` has constant potential `(t² − 1) I / 4` on the inner solid ellipsoid, so
it exerts no force there. -/
theorem integral_homoeoid {a : Fin 3 → ℝ} (ha : ∀ i, 0 < a i) {t : ℝ} (ht : 1 ≤ t)
    {x : EuclideanSpace ℝ (Fin 3)} (hx : x ∈ solidEllipsoid a) :
    ∫ y in solidEllipsoid (t • a) \ solidEllipsoid a, TauCeti.newtonianKernel 3 (x - y) =
      (t ^ 2 - 1) * potentialConstant a / 4 := sorry

/-! ## Layer 2: rotating equilibria and Maclaurin's spheroids -/

/-- 2.1 The homogeneous fluid ellipsoid with semi-axes `a`, rotating rigidly about the `x₂`-axis
with `Ω² = w πGρ`, is in relative equilibrium: its surface is a level set of
`4 U(x) + (w/2)(x₀² + x₁²)`, which is `−(Φ − Ω²(x₀² + x₁²)/2)/(πGρ)` for the gravitational
potential `Φ = −4πGρU`. -/
def IsRotatingEquilibrium (a : Fin 3 → ℝ) (w : ℝ) : Prop :=
  ∃ C : ℝ, ∀ x ∈ ellipsoidSurface a,
    4 * ellipsoidPotential a x + w / 2 * (x 0 ^ 2 + x 1 ^ 2) = C

/-- 2.1 The equilibrium conditions:
`(A₀ − w/2) a₀² = (A₁ − w/2) a₁² = A₂ a₂²`. -/
theorem isRotatingEquilibrium_iff {a : Fin 3 → ℝ} (ha : ∀ i, 0 < a i) {w : ℝ} :
    IsRotatingEquilibrium a w ↔
      (indexSymbol a 0 - w / 2) * a 0 ^ 2 = (indexSymbol a 1 - w / 2) * a 1 ^ 2 ∧
        (indexSymbol a 1 - w / 2) * a 1 ^ 2 = indexSymbol a 2 * a 2 ^ 2 := sorry

/-- 2.2 The index symbols of the oblate spheroid with semi-axes `R, R, R√(1 − e²)`,
`0 < e < 1`. -/
theorem indexSymbol_spheroid {R e : ℝ} (hR : 0 < R) (he₀ : 0 < e) (he₁ : e < 1) :
    indexSymbol ![R, R, R * √(1 - e ^ 2)] 0 =
        √(1 - e ^ 2) * arcsin e / e ^ 3 - (1 - e ^ 2) / e ^ 2 ∧
      indexSymbol ![R, R, R * √(1 - e ^ 2)] 1 =
        √(1 - e ^ 2) * arcsin e / e ^ 3 - (1 - e ^ 2) / e ^ 2 ∧
      indexSymbol ![R, R, R * √(1 - e ^ 2)] 2 =
        2 / e ^ 2 - 2 * √(1 - e ^ 2) * arcsin e / e ^ 3 ∧
      potentialConstant ![R, R, R * √(1 - e ^ 2)] = 2 * R ^ 2 * √(1 - e ^ 2) * arcsin e / e :=
  sorry

/-- 2.3 Maclaurin's function
`Ω²/(πGρ) = 2√(1 − e²)(3 − 2e²) arcsin e / e³ − 6(1 − e²)/e²` of the eccentricity. -/
def maclaurinW (e : ℝ) : ℝ :=
  2 * √(1 - e ^ 2) * (3 - 2 * e ^ 2) * arcsin e / e ^ 3 - 6 * (1 - e ^ 2) / e ^ 2

/-- 2.3 Maclaurin's theorem: the oblate spheroid of eccentricity `0 < e < 1` is a rotating
equilibrium for exactly one rotation parameter, `w = maclaurinW e`. -/
theorem isRotatingEquilibrium_spheroid_iff {R e w : ℝ} (hR : 0 < R) (he₀ : 0 < e)
    (he₁ : e < 1) :
    IsRotatingEquilibrium ![R, R, R * √(1 - e ^ 2)] w ↔ w = maclaurinW e := sorry

/-- 2.4 The fastest Maclaurin spheroid: `maclaurinW` increases strictly up to the unique root
`e₀` in `(0, 1)` of `arcsin e = e √(1 − e²)(9 − 2e²)/(9 − 8e²)` and decreases strictly after it;
`0.92995 < e₀ < 0.92996` and `0.44933 < maclaurinW e₀ < 0.44934`. -/
theorem exists_maclaurinW_max :
    ∃ e₀ : ℝ, 0.92995 < e₀ ∧ e₀ < 0.92996 ∧
      arcsin e₀ = e₀ * √(1 - e₀ ^ 2) * (9 - 2 * e₀ ^ 2) / (9 - 8 * e₀ ^ 2) ∧
      (∀ e ∈ Ioo (0 : ℝ) 1,
        arcsin e = e * √(1 - e ^ 2) * (9 - 2 * e ^ 2) / (9 - 8 * e ^ 2) → e = e₀) ∧
      StrictMonoOn maclaurinW (Ioc 0 e₀) ∧ StrictAntiOn maclaurinW (Ico e₀ 1) ∧
      0.44933 < maclaurinW e₀ ∧ maclaurinW e₀ < 0.44934 := sorry

/-! ## Layer 3: Jacobi's ellipsoids and the bifurcation -/

/-- 3.1 Jacobi's integral
`∫₀^∞ u (a₀²a₁² − a₂²(a₀² + a₁² + u)) / Δ(u)³ du`, `Δ(u)² = (a₀² + u)(a₁² + u)(a₂² + u)`. -/
def jacobiDefect (a : Fin 3 → ℝ) : ℝ :=
  ∫ u in Ioi (0 : ℝ), u * (a 0 ^ 2 * a 1 ^ 2 - a 2 ^ 2 * (a 0 ^ 2 + a 1 ^ 2 + u)) /
    √((a 0 ^ 2 + u) * (a 1 ^ 2 + u) * (a 2 ^ 2 + u)) ^ 3

/-- 3.1 A triaxial ellipsoid (`a₀ ≠ a₁`) is a rotating equilibrium exactly when Jacobi's integral
vanishes and `w = 2(a₀²A₀ − a₁²A₁)/(a₀² − a₁²)`; that value is positive. -/
theorem isRotatingEquilibrium_iff_jacobiDefect {a : Fin 3 → ℝ} (ha : ∀ i, 0 < a i)
    (h01 : a 0 ≠ a 1) {w : ℝ} :
    (IsRotatingEquilibrium a w ↔
      jacobiDefect a = 0 ∧
        w = 2 * (a 0 ^ 2 * indexSymbol a 0 - a 1 ^ 2 * indexSymbol a 1) / (a 0 ^ 2 - a 1 ^ 2)) ∧
      0 < 2 * (a 0 ^ 2 * indexSymbol a 0 - a 1 ^ 2 * indexSymbol a 1) / (a 0 ^ 2 - a 1 ^ 2) :=
  sorry

/-- 3.2 Jacobi's existence theorem and Meyer's uniqueness: for `a₀, a₁ > 0` and
`c₀ = a₀a₁/√(a₀² + a₁²)`, Jacobi's integral of `(a₀, a₁, c)` decreases strictly in
`c ∈ (0, c₀]`, is negative for `c ≥ c₀`, and vanishes at some `c ∈ (0, c₀)`. -/
theorem jacobiDefect_existsUnique {a₀ a₁ : ℝ} (h₀ : 0 < a₀) (h₁ : 0 < a₁) :
    StrictAntiOn (fun c ↦ jacobiDefect ![a₀, a₁, c]) (Ioc 0 (a₀ * a₁ / √(a₀ ^ 2 + a₁ ^ 2))) ∧
      (∀ c, a₀ * a₁ / √(a₀ ^ 2 + a₁ ^ 2) ≤ c → jacobiDefect ![a₀, a₁, c] < 0) ∧
      ∃ c ∈ Ioo 0 (a₀ * a₁ / √(a₀ ^ 2 + a₁ ^ 2)), jacobiDefect ![a₀, a₁, c] = 0 := sorry

/-- 3.3 The bifurcation eccentricity: the least `e ∈ (0, 1)` at which Jacobi's integral of the
spheroid `(1, 1, √(1 − e²))` vanishes. -/
def bifurcationEccentricity : ℝ :=
  sInf {e | e ∈ Ioo (0 : ℝ) 1 ∧ jacobiDefect ![1, 1, √(1 - e ^ 2)] = 0}

/-- 3.3 The Maclaurin–Jacobi bifurcation: on the spheroids `(R, R, R√(1 − e²))`, `0 < e < 1`,
Jacobi's integral vanishes exactly at `e = e_b`, the unique root in `(0, 1)` of
`arcsin e = e √(1 − e²)(3 + 10e²)/(3 + 8e² − 8e⁴)`; `0.81267 < e_b < 0.81268` and
`0.3742 < maclaurinW e_b < 0.3743`. -/
theorem bifurcationEccentricity_spec :
    0.81267 < bifurcationEccentricity ∧ bifurcationEccentricity < 0.81268 ∧
      (∀ e ∈ Ioo (0 : ℝ) 1,
        arcsin e = e * √(1 - e ^ 2) * (3 + 10 * e ^ 2) / (3 + 8 * e ^ 2 - 8 * e ^ 4) ↔
          e = bifurcationEccentricity) ∧
      (∀ R, 0 < R → ∀ e ∈ Ioo (0 : ℝ) 1,
        jacobiDefect ![R, R, R * √(1 - e ^ 2)] = 0 ↔ e = bifurcationEccentricity) ∧
      0.3742 < maclaurinW bifurcationEccentricity ∧
      maclaurinW bifurcationEccentricity < 0.3743 := sorry

/-- 3.4 Jacobi's ellipsoids branch off the Maclaurin spheroid of eccentricity `e_b`: if
`(R, b, c)` satisfies Jacobi's condition with `b` close to `R`, then `c` is close to
`R √(1 − e_b²)`. -/
theorem tendsto_jacobi_bifurcation {R : ℝ} (hR : 0 < R) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ b c : ℝ, 0 < b → 0 < c → |b - R| < δ → jacobiDefect ![R, b, c] = 0 →
      |c - R * √(1 - bifurcationEccentricity ^ 2)| < ε := sorry

end TauCetiRoadmap.EllipsoidalFiguresOfEquilibrium
