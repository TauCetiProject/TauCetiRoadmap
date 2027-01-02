module

public import Mathlib.AlgebraicGeometry.EllipticCurve.Affine.Point
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.NumberTheory.Padics.Complex
public import TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.MulByInt.WeilPairing.Basic
public import TauCeti.Analysis.Complex.Theta.Sections
public import TauCeti.Analysis.Complex.UpperHalfPlane.PeriodPair
public import TauCeti.Analysis.SpecialFunctions.Elliptic.Uniformization
public import TauCeti.Analysis.SpecialFunctions.JacobiTheta.Basic

/-!
# Elliptic curve environments: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib
and Tau Ceti and each with `sorry`, the roadmap's headline theorems, together with the simple
definitions their statements need. Every definition has a real body.

Stated here:

* the Weil pairing of the grids (README 1.3(c)): for `n ≥ 1` the pairing `gridPairing` of the
  `n`-torsion of the real torus is an alternating, nondegenerate bicharacter with values in the
  `n`-th roots of unity, given on the standard points by `e((jk − il)/n)`
  (`gridPairing_perfect`);
* the comparison with the Weil pairing of `ℂ/(ℤ + ℤτ)` (README 1.3(d)): for `τ` in the upper
  half-plane and `n ≥ 1`, `χ_n(P, Q)` is the value of Tau Ceti's Weil pairing of the Weierstrass
  curve of the lattice `ℤτ + ℤ` at the `n`-torsion points that the uniformisation attaches to
  `c(P̃)` and `c(Q̃)`, where `c(u, v) = u + vτ` (`gridPairing_eq_weilPairing`);
* factorisation of theta sections (README 2.7(b)): a nonzero theta section of degree `d` and label
  `z` has `d = n ∈ ℕ` and is `c·φ(l, ·)²·ψ_(a_1)⋯ψ_(a_n)` with `l + a_1 + ⋯ + a_n = z`
  (`ThetaData.exists_factorization`);
* theta sections and classical theta functions (README 2.7(d)): for `d ∈ ℕ`, the space of theta
  sections of degree `d` and label `z` is ℂ-linearly isomorphic, by an explicit map, to Tau Ceti's
  space of theta functions of level `d` with characteristics `(d/2 + v(z), d/2 − u(z))`
  (`ThetaData.linearEquiv_thetaSections`);
* theta models (README 3.10(a), (b)): for integers `a`, `b` with `4a³ + 27b² ≠ 0` some theta data
  with trivial gauge fit `(a, b)` (`exists_thetaData_fitsCurve`), and for theta data fitting
  `(a, b)` the coordinates give a group isomorphism of the real torus onto the complex points of
  `y² = x³ + ax + b` (`ThetaData.FitsCurve.exists_addEquiv_point`);
* Galois equivariance of the periodic zeta function at torsion points (README 3.10(d)):
  `ζ(g·P) = g(ζ(P))` in a theta model (`ThetaModel.periodicZeta_act`);
* bases have rank (README 4.12(a)): in a base of rank `r` the seed points have rational coordinates
  and embed in the rational points of `y² = x³ + ax + b`, which contain `r` independent points
  (`ThetaBase.rank_bound`).

Not stated here:

* the existence statement (README 4.14(d)): it is a proposition that the roadmap states, with no
  route (status T3); the finished roadmap does not prove it, so it is not a theorem of this file.

The Hamel projection `β` of README 1.3(a) is an explicit parameter of every declaration that uses
it, as in the README's Conventions.
-/

@[expose] public section

noncomputable section

open Complex UpperHalfPlane
open scoped Real

namespace TauCetiRoadmap.EllipticCurveEnvironments

/-! ## Layer 1: the real torus -/

/-- 1.1: the real torus `T² = (ℝ/ℤ)²`, the square of Mathlib's unit circle. -/
abbrev RealTorus : Type := UnitAddCircle × UnitAddCircle

/-- 1.1: the projection `z ↦ [z]` of `ℝ²` onto the real torus. -/
def torusProj (z : ℝ × ℝ) : RealTorus :=
  ((z.1 : UnitAddCircle), (z.2 : UnitAddCircle))

/-- 1.1: the lift `P̃` of a point of the real torus to `[−1/2, 1/2)²`. -/
def torusLift (P : RealTorus) : ℝ × ℝ :=
  ((AddCircle.equivIco (1 : ℝ) (-1 / 2) P.1 : ℝ), (AddCircle.equivIco (1 : ℝ) (-1 / 2) P.2 : ℝ))

/-- 1.1: the oriented area `area(z, w) = u(z)v(w) − v(z)u(w)` on `ℝ²`. -/
def planeArea (z w : ℝ × ℝ) : ℝ :=
  z.1 * w.2 - z.2 * w.1

/-- 1.3(a): a Hamel projection, an additive map `β : ℝ² → ℝ²` fixing the integral points such that
some positive multiple of each `β(z)` is integral. -/
structure HamelProjection where
  /-- The additive map `β`. -/
  toAddMonoidHom : ℝ × ℝ →+ ℝ × ℝ
  /-- `β` fixes every point of `ℤ²`. -/
  map_int : ∀ a b : ℤ, toAddMonoidHom ((a : ℝ), (b : ℝ)) = ((a : ℝ), (b : ℝ))
  /-- Some positive multiple of `β(z)` lies in `ℤ²`. -/
  exists_nsmul_int : ∀ z, ∃ n : ℕ, 0 < n ∧ ∃ a b : ℤ, n • toAddMonoidHom z = ((a : ℝ), (b : ℝ))

/-- 1.3(b): the phase `φ(x, y) = exp(πi·area(βx, βy))` of a Hamel projection. -/
def hamelPhase (β : HamelProjection) (x y : ℝ × ℝ) : ℂ :=
  cexp (π * I * (planeArea (β.toAddMonoidHom x) (β.toAddMonoidHom y) : ℂ))

/-- 1.3(c): the Weil pairing `χ_n(P, Q) = φ(Q̃, P̃)^(2n)` of the grid `G_n`. -/
def gridPairing (β : HamelProjection) (n : ℕ) (P Q : RealTorus) : ℂ :=
  hamelPhase β (torusLift Q) (torusLift P) ^ (2 * n)

/-- 1.3(c): **the Weil pairing of the grids.** For `n ≥ 1`, on the grid `G_n` of points `P` with
`nP = 0`, the pairing `χ_n` takes values in the `n`-th roots of unity, is alternating,
multiplicative in each variable and nondegenerate, and on the standard points
`χ_n([(i/n, j/n)], [(k/n, l/n)]) = e((jk − il)/n)`. -/
theorem gridPairing_perfect (β : HamelProjection) {n : ℕ} (hn : 0 < n) :
    (∀ P Q : RealTorus, n • P = 0 → n • Q = 0 → gridPairing β n P Q ^ n = 1) ∧
    (∀ P : RealTorus, n • P = 0 → gridPairing β n P P = 1) ∧
    (∀ P Q R : RealTorus, n • P = 0 → n • Q = 0 → n • R = 0 →
      gridPairing β n (P + Q) R = gridPairing β n P R * gridPairing β n Q R ∧
      gridPairing β n R (P + Q) = gridPairing β n R P * gridPairing β n R Q) ∧
    (∀ P : RealTorus, n • P = 0 → (∀ Q : RealTorus, n • Q = 0 → gridPairing β n P Q = 1) →
      P = 0) ∧
    (∀ i j k l : ℤ,
      gridPairing β n (torusProj ((i : ℝ) / n, (j : ℝ) / n))
          (torusProj ((k : ℝ) / n, (l : ℝ) / n)) =
        cexp (2 * π * I * ((j * k - i * l : ℤ) : ℂ) / n)) := by
  sorry

/-- 1.3(d): **comparison with the Weil pairing of `ℂ/(ℤ + ℤτ)`.** Fix `τ` in the upper half-plane,
`n ≥ 1` and put `c(u, v) = u + vτ`. If `S` and `T` are `n`-torsion points of the Weierstrass curve
`y² = x³ − (g₂(τ)/4)x − g₃(τ)/4` of the lattice `ℤτ + ℤ` whose images under the uniformisation
`z ↦ (℘(z), ℘′(z)/2)` are those of `c(P̃)` and `c(Q̃)` (so that `P` and `Q` lie in the grid `G_n`),
then `χ_n(P, Q) = e_n(S, T)`, with `e_n` Tau Ceti's Weil pairing `τ_S^*g_T/g_T`: the analytic Weil
pairing of `ℂ/(ℤ + ℤτ)` of ModularCurvesPartII §1.5. -/
theorem gridPairing_eq_weilPairing (β : HamelProjection) (τ : ℍ) (n : ℕ) [NeZero n]
    (P Q : RealTorus)
    (S T : Submodule.torsionBy ℤ τ.periodPair.weierstrassCurve.toAffine.Point (n : ℤ))
    (hS : (S : τ.periodPair.weierstrassCurve.toAffine.Point) =
      τ.periodPair.weierstrassPoint (((torusLift P).1 : ℂ) + ((torusLift P).2 : ℂ) * (τ : ℂ)))
    (hT : (T : τ.periodPair.weierstrassCurve.toAffine.Point) =
      τ.periodPair.weierstrassPoint (((torusLift Q).1 : ℂ) + ((torusLift Q).2 : ℂ) * (τ : ℂ))) :
    gridPairing β n P Q =
      (((TauCeti.Isogeny.weilPairing τ.periodPair.weierstrassCurve n
        (Nat.cast_ne_zero.mpr (NeZero.ne n)) S T).toMul : ℂˣ) : ℂ) := by
  sorry

/-! ## Layer 2: theta functions, theta data and theta sections -/

/-- 2.4(a): the normalised theta function `θ(τ, w) = θ₁(πw|τ)/(π·θ₁′(0|τ))`, with `θ₁` Tau Ceti's
`TauCeti.jacobiThetaOne`; for `Im τ > 0` it is the product of README 2.4(a). -/
def normalizedTheta (τ w : ℂ) : ℂ :=
  TauCeti.jacobiThetaOne (π * w) τ / (π * deriv (fun z ↦ TauCeti.jacobiThetaOne z τ) 0)

/-- 2.4(a): the logarithmic derivative `L(τ, w) = θ′(τ, w)/θ(τ, w)`, with value `0` where
`θ(τ, w) = 0`. -/
def thetaLogDeriv (τ w : ℂ) : ℂ :=
  deriv (normalizedTheta τ) w / normalizedTheta τ w

/-- 1.2, 2.5: a bicharacter of the real torus into `ℂ`: nonzero values, multiplicative in each
variable. The gauge of theta data is one. -/
structure TorusBichar where
  /-- The values `γ(P, Q)`. -/
  toFun : RealTorus → RealTorus → ℂ
  ne_zero : ∀ P Q, toFun P Q ≠ 0
  map_add_left : ∀ P P' Q, toFun (P + P') Q = toFun P Q * toFun P' Q
  map_add_right : ∀ P Q Q', toFun P (Q + Q') = toFun P Q * toFun P Q'

/-- 2.5: theta data: a point `τ` of the upper half-plane, a scale `s ≠ 0` and a gauge `γ`, a
bicharacter of the real torus with no condition linking it to `τ` or `s`. -/
structure ThetaData where
  /-- The point `τ` of the upper half-plane. -/
  τ : ℍ
  /-- The scale. -/
  s : ℂ
  s_ne_zero : s ≠ 0
  /-- The gauge. -/
  gauge : TorusBichar

/-- 2.5: the complex coordinate `c(z) = v(z)τ + u(z)` of `z = (u, v) ∈ ℝ²`. -/
def periodCoord (τ : ℍ) (z : ℝ × ℝ) : ℂ :=
  (z.2 : ℂ) * (τ : ℂ) + z.1

/-- 2.5: the inverse `c⁻¹` of the coordinate `c`, `w ↦ (Re w − (Im w/Im τ)·Re τ, Im w/Im τ)`. -/
def periodCoordInv (τ : ℍ) (w : ℂ) : ℝ × ℝ :=
  (w.re - w.im / τ.im * τ.re, w.im / τ.im)

/-- 2.5: the multiplier `μ(l, x) = ε(l)·φ(l, x)` with `ε(u, v) = exp(πi(u² + uv + v²))`. -/
def latticeMultiplier (β : HamelProjection) (l x : ℝ × ℝ) : ℂ :=
  cexp (π * I * ((l.1 ^ 2 + l.1 * l.2 + l.2 ^ 2 : ℝ) : ℂ)) * hamelPhase β l x

namespace ThetaData

variable (β : HamelProjection) (T : ThetaData)

/-- 2.5: the frame bicharacter `q(x, y) = exp(πi(v(x)c(y) − area(βx, y)))·γ([x], [y])`. -/
def gaugedFrame (x y : ℝ × ℝ) : ℂ :=
  cexp (π * I * ((x.2 : ℂ) * periodCoord T.τ y - (planeArea (β.toAddMonoidHom x) y : ℂ))) *
    T.gauge.toFun (torusProj x) (torusProj y)

/-- 2.5: the symmetrised frame `Φ(x, y) = q(x, y)q(y, x)/λ(x, y)` with `λ(x, y) = e(v(x)c(y))`. -/
def symFrame (x y : ℝ × ℝ) : ℂ :=
  T.gaugedFrame β x y * T.gaugedFrame β y x /
    cexp (2 * π * I * (x.2 : ℂ) * periodCoord T.τ y)

/-- 2.5: the theta function `σ(x) = s·θ(τ, c(x))·q(x, x)` on `ℝ²`. -/
def thetaSigma (x : ℝ × ℝ) : ℂ :=
  T.s * normalizedTheta T.τ (periodCoord T.τ x) * T.gaugedFrame β x x

/-- 2.5: the translate `ψ_z(x) = σ(x + z)·φ(z, x)`. -/
def thetaTranslate (z x : ℝ × ℝ) : ℂ :=
  T.thetaSigma β (x + z) * hamelPhase β z x

/-- 2.5: the change of frame `C_(d,z)(x, y) = (q(y, y)Φ(x, y))^d·Φ(z, y)φ(z, y)`. -/
def frameChange (d : ℤ) (z x y : ℝ × ℝ) : ℂ :=
  (T.gaugedFrame β y y * T.symFrame β x y) ^ d * (T.symFrame β z y * hamelPhase β z y)

/-- 2.5: the space `S(d, z)` of theta sections of degree `d` and label `z`: the functions
`f : ℝ² → ℂ` with `f(l + x) = μ(l, x)^d·f(x)` for `l ∈ ℤ²` whose local expression
`t ↦ f(x + κ⁻¹t)/C_(d,z)(x, κ⁻¹t)`, with `κ⁻¹t = c⁻¹(t/s)`, is analytic at `t = 0` at every
point `x`. -/
def thetaSectionSpace (d : ℤ) (z : ℝ × ℝ) : Submodule ℂ (ℝ × ℝ → ℂ) where
  carrier := {f | (∀ a b : ℤ, ∀ x, f (((a : ℝ), (b : ℝ)) + x) =
      latticeMultiplier β ((a : ℝ), (b : ℝ)) x ^ d * f x) ∧
    ∀ x, AnalyticAt ℂ (fun t ↦ f (x + periodCoordInv T.τ (t / T.s)) /
      T.frameChange β d z x (periodCoordInv T.τ (t / T.s))) 0}
  add_mem' := by
    rintro f g ⟨hf, hf'⟩ ⟨hg, hg'⟩
    refine ⟨fun a b x ↦ by simp only [Pi.add_apply, hf, hg, mul_add], fun x ↦ ?_⟩
    convert (hf' x).add (hg' x) using 1
    funext t
    simp [add_div]
  zero_mem' := ⟨fun a b x ↦ by simp, fun x ↦ by simpa using analyticAt_const⟩
  smul_mem' := by
    rintro c f ⟨hf, hf'⟩
    refine ⟨fun a b x ↦ by simp only [Pi.smul_apply, smul_eq_mul, hf]; ring, fun x ↦ ?_⟩
    convert (analyticAt_const (v := c)).mul (hf' x) using 1
    funext t
    simp [mul_div_assoc]

/-- 2.7(b): **factorisation of theta sections.** A nonzero theta section of degree `d` and label
`z` has `d = n ∈ ℕ` and is `c·φ(l, ·)²·ψ_(a_1)⋯ψ_(a_n)` with `c ≠ 0`, `l ∈ ℤ²` and
`l + a_1 + ⋯ + a_n = z`. -/
theorem exists_factorization {d : ℤ} {z : ℝ × ℝ} {f : ℝ × ℝ → ℂ}
    (hf : f ∈ T.thetaSectionSpace β d z) (hf0 : f ≠ 0) :
    ∃ n : ℕ, d = n ∧ ∃ c : ℂ, c ≠ 0 ∧ ∃ a b : ℤ, ∃ pts : Fin n → ℝ × ℝ,
      ((a : ℝ), (b : ℝ)) + ∑ i, pts i = z ∧
      f = fun x ↦ c * hamelPhase β ((a : ℝ), (b : ℝ)) x ^ 2 *
        ∏ i, T.thetaTranslate β (pts i) x := by
  sorry

/-- 2.7(d): **theta sections and classical theta functions.** For `d ∈ ℕ` and `z ∈ ℝ²`, the map
`f ↦ g` with `g(w) = f(c⁻¹w)/C_(d,z)(0, c⁻¹w)` is a ℂ-linear isomorphism of `S(d, z)` onto Tau
Ceti's space `TauCeti.thetaSections d τ α β` of entire `g` with `g(w + 1) = e(α)g(w)` and
`g(w + τ) = e(β − dτ/2 − dw)g(w)`, for `α = d/2 + v(z)` and `β = d/2 − u(z)`. -/
theorem linearEquiv_thetaSections (d : ℕ) (z : ℝ × ℝ) :
    ∃ e : T.thetaSectionSpace β d z ≃ₗ[ℂ]
        TauCeti.thetaSections d (T.τ : ℂ) ((d : ℝ) / 2 + z.2) ((d : ℝ) / 2 - z.1),
      ∀ (f : T.thetaSectionSpace β d z) (w : ℂ),
        (e f : ℂ → ℂ) w = (f : ℝ × ℝ → ℂ) (periodCoordInv T.τ w) /
          T.frameChange β d z 0 (periodCoordInv T.τ w) := by
  sorry

/-! ## Layer 3: the Weierstrass coordinates and the theta model -/

/-- 2.5, 3.8: the coordinate `x(P) = ℘_τ(c(P̃))/s²` on the real torus. -/
def xCoord (P : RealTorus) : ℂ :=
  T.τ.periodPair.weierstrassP (periodCoord T.τ (torusLift P)) / T.s ^ 2

/-- 2.5, 3.8: the coordinate `y(P) = ℘′_τ(c(P̃))/(2s³)` on the real torus. -/
def yCoord (P : RealTorus) : ℂ :=
  T.τ.periodPair.derivWeierstrassP (periodCoord T.τ (torusLift P)) / (2 * T.s ^ 3)

/-- 2.5, 3.8: the periodic zeta function `ζ(P) = (L(τ, c(P̃)) + 2πi·v(P̃))/s` on the real torus. -/
def periodicZeta (P : RealTorus) : ℂ :=
  (thetaLogDeriv T.τ (periodCoord T.τ (torusLift P)) + 2 * π * I * (torusLift P).2) / T.s

/-- 3.10(a), (c): theta data fit the integers `(a, b)` when `g₂(τ) = −4a·s⁴` and
`g₃(τ) = −4b·s⁶`, that is, `g₂(sΛ_τ) = −4a` and `g₃(sΛ_τ) = −4b`. -/
def FitsCurve (a b : ℤ) : Prop :=
  T.τ.periodPair.g₂ = -4 * a * T.s ^ 4 ∧ T.τ.periodPair.g₃ = -4 * b * T.s ^ 6

end ThetaData

/-- 3.9: the short Weierstrass curve `y² = x³ + ax + b` over a commutative ring. -/
def shortWeierstrass {R : Type*} [CommRing R] (a b : R) : WeierstrassCurve R :=
  ⟨0, 0, 0, a, b⟩

/-- 3.10(b): **theta data for a short integral curve.** If `4a³ + 27b² ≠ 0`, some theta data with
trivial gauge fit `(a, b)`. -/
theorem exists_thetaData_fitsCurve {a b : ℤ} (h : 4 * a ^ 3 + 27 * b ^ 2 ≠ 0) :
    ∃ T : ThetaData, (∀ P Q, T.gauge.toFun P Q = 1) ∧ T.FitsCurve a b := by
  sorry

/-- 3.10(a): **the theta model is the complex curve.** For theta data fitting `(a, b)`, the map
`0 ↦ 0`, `P ↦ (x(P), y(P))` is a group isomorphism of the real torus onto Mathlib's group of
complex points of `y² = x³ + ax + b`. -/
theorem ThetaData.FitsCurve.exists_addEquiv_point {T : ThetaData} {a b : ℤ}
    (hT : T.FitsCurve a b) :
    ∃ e : RealTorus ≃+ (shortWeierstrass (a : ℂ) (b : ℂ)).toAffine.Point,
      ∀ P : RealTorus, P ≠ 0 →
        ∃ hP, e P = WeierstrassCurve.Affine.Point.some (T.xCoord P) (T.yCoord P) hP := by
  sorry

/-- 3.10(c): a theta model: theta data fitting integers `(a, b)` with `4a³ + 27b² ≠ 0`, and for
each automorphism `g` of `ℂ` an additive bijection `P ↦ g·P` of the real torus carrying the
coordinates `x`, `y` along `g`. -/
structure ThetaModel extends ThetaData where
  /-- The coefficient `a`. -/
  a : ℤ
  /-- The coefficient `b`. -/
  b : ℤ
  fits : toThetaData.FitsCurve a b
  disc_ne_zero : 4 * a ^ 3 + 27 * b ^ 2 ≠ 0
  /-- The action `P ↦ g·P` of the automorphisms of `ℂ`. -/
  act : (ℂ ≃+* ℂ) → RealTorus ≃+ RealTorus
  xCoord_act : ∀ g P, toThetaData.xCoord (act g P) = g (toThetaData.xCoord P)
  yCoord_act : ∀ g P, toThetaData.yCoord (act g P) = g (toThetaData.yCoord P)

/-- 3.10(d): **Galois equivariance of the periodic zeta function.** In a theta model,
`ζ(g·P) = g(ζ(P))` for every automorphism `g` of `ℂ` and every torsion point `P`. -/
theorem ThetaModel.periodicZeta_act (M : ThetaModel) (g : ℂ ≃+* ℂ) {P : RealTorus}
    (hP : IsOfFinAddOrder P) :
    M.periodicZeta (M.act g P) = g (M.periodicZeta P) := by
  sorry

/-! ## Layer 4: environments -/

/-- 4.11(a): a place of `ℂ`: an automorphism `g` of `ℂ` (archimedean), or, for a prime `p`, a field
isomorphism `g : ℂ → ℂ_p` (over `p`). -/
inductive ComplexPlace
  /-- An archimedean place, an automorphism of `ℂ`. -/
  | arch (g : ℂ ≃+* ℂ)
  /-- A place over the prime `p`, an isomorphism `ℂ ≅ ℂ_p`. -/
  | over (p : ℕ) [Fact p.Prime] (g : ℂ ≃+* ℂ_[p])

/-- 4.11(a): the absolute value `|z|_w` of a place: `|g(z)|` or `‖g(z)‖`. -/
def ComplexPlace.absVal : ComplexPlace → ℂ → ℝ
  | .arch g, z => ‖g z‖
  | @ComplexPlace.over _ _ g, z => ‖g z‖

/-- 4.11(b): a prime `p` is good for a theta model when `p ≥ 5` and `p ∤ 4a³ + 27b²`. -/
def ThetaModel.IsGoodPrime (M : ThetaModel) (p : ℕ) : Prop :=
  5 ≤ p ∧ ¬ (p : ℤ) ∣ 4 * M.a ^ 3 + 27 * M.b ^ 2

/-- 4.11(c): a metrized theta model: a theta model with functions `δ_w`, `N_w` on the real torus
for every place `w` and a natural number `C_geo ≥ 1`, subject to the laws of README 4.11(c). -/
structure MetrizedThetaModel (β : HamelProjection) where
  /-- The theta model. -/
  model : ThetaModel
  /-- The functions `δ_w`. -/
  depth : ComplexPlace → RealTorus → ℝ
  /-- The functions `N_w`. -/
  quadHeight : ComplexPlace → RealTorus → ℝ
  /-- The constant `C_geo`. -/
  Cgeo : ℕ
  one_le_Cgeo : 1 ≤ Cgeo
  absVal_thetaSigma : ∀ w z, w.absVal (model.thetaSigma β z) =
    depth w (torusProj z) * Real.exp (quadHeight w (torusProj z))
  quadHeight_parallelogram : ∀ w P Q,
    quadHeight w (P + Q) + quadHeight w (P - Q) = 2 * quadHeight w P + 2 * quadHeight w Q
  coeff_le : |model.a| + |model.b| ≤ Cgeo
  depth_sq_mem : ∀ w P, P ≠ 0 →
    depth w P ^ 2 * max 1 (w.absVal (model.xCoord P)) ∈ Set.Icc (1 / (Cgeo : ℝ)) Cgeo
  depth_le_arch : ∀ g P, depth (.arch g) P ≤ Cgeo * ‖model.act g P‖
  le_depth_arch : ∀ g P, ‖model.act g P‖ ≤ Cgeo * depth (.arch g) P
  depth_sq_over : ∀ (p : ℕ) [Fact p.Prime] (g : ℂ ≃+* ℂ_[p]) (P : RealTorus), P ≠ 0 →
    (model.IsGoodPrime p ∨ 1 < ‖g (model.xCoord P)‖) →
    depth (.over p g) P ^ 2 * max 1 ‖g (model.xCoord P)‖ = 1

/-- 4.12: a base: a metrized theta model with a rank `r ≥ 1`, a torsion-free group of seed points
fixed by every automorphism of `ℂ`, an additive map `ν` to `ℝ^r` giving the archimedean `N` on the
seeds, an auxiliary prime `ℓ ≥ 11`, a radicand `ρ` with a square root, a finite set of bad primes
and a constant `C ≥ 100`, subject to the conditions of README 4.12. -/
structure ThetaBase (β : HamelProjection) extends MetrizedThetaModel β where
  /-- The rank `r`. -/
  rank : ℕ
  one_le_rank : 1 ≤ rank
  /-- The group `Γ` of seed points. -/
  seeds : AddSubgroup RealTorus
  seeds_torsionFree : ∀ P ∈ seeds, IsOfFinAddOrder P → P = 0
  act_seed : ∀ g, ∀ P ∈ seeds, model.act g P = P
  /-- The additive map `ν : T² → ℝ^r`. -/
  ν : RealTorus →+ EuclideanSpace ℝ (Fin rank)
  quadHeight_arch_seed : ∀ g, ∀ P ∈ seeds, quadHeight (.arch g) P = ‖ν P‖ ^ 2
  quadHeight_over_seed : ∀ (p : ℕ) [Fact p.Prime] (g : ℂ ≃+* ℂ_[p]),
    ∀ P ∈ seeds, quadHeight (.over p g) P = 0
  /-- The auxiliary prime `ℓ`. -/
  auxPrime : ℕ
  auxPrime_prime : auxPrime.Prime
  eleven_le_auxPrime : 11 ≤ auxPrime
  auxPrime_good : model.IsGoodPrime auxPrime
  depth_auxPrime_seed : ∀ [Fact auxPrime.Prime] (g : ℂ ≃+* ℂ_[auxPrime]),
    ∀ P ∈ seeds, depth (.over auxPrime g) P < 1
  /-- The radicand `ρ`. -/
  radicand : ℤ
  radicand_ne_zero : radicand ≠ 0
  auxPrime_not_dvd : ¬ (auxPrime : ℤ) ∣ radicand
  /-- The square root `√ρ ∈ ℂ`. -/
  sqrtRadicand : ℂ
  sqrtRadicand_sq : sqrtRadicand ^ 2 = radicand
  /-- The finite set `𝔅` of bad primes. -/
  bad : Finset ℕ
  prime_of_mem_bad : ∀ p ∈ bad, p.Prime
  auxPrime_mem_bad : auxPrime ∈ bad
  of_not_mem_bad : ∀ p : ℕ, p.Prime → p ∉ bad →
    model.IsGoodPrime p ∧ 11 ≤ p ∧ ¬ (p : ℤ) ∣ radicand
  /-- The constant `C`. -/
  C : ℕ
  hundred_le_C : 100 ≤ C
  sum_le_C : rank + Cgeo + bad.card + radicand.natAbs ≤ C
  le_C_of_mem_bad : ∀ p ∈ bad, p ≤ C
  dense : ∀ v : EuclideanSpace ℝ (Fin rank), ∃ P ∈ seeds, dist v (ν P) ≤ C
  le_depth_bad : ∀ p ∈ bad, ∀ [Fact p.Prime] (g : ℂ ≃+* ℂ_[p]) (P : RealTorus), P ≠ 0 →
    IsOfFinAddOrder P → 1 / (C : ℝ) ≤ depth (.over p g) P

/-- 4.12(a): **bases have rank.** In a base of rank `r`, the seed points have rational coordinates,
the map sending `0` to the point at infinity and each nonzero seed point `P` to `(x(P), y(P))` is an
injective group homomorphism of the seed points into Mathlib's group of rational points of
`y² = x³ + ax + b`, and that group contains `r` ℤ-linearly independent points. -/
theorem ThetaBase.rank_bound {β : HamelProjection} (B : ThetaBase β) :
    (∃ e : B.seeds →+ (shortWeierstrass (B.model.a : ℚ) (B.model.b : ℚ)).toAffine.Point,
      Function.Injective e ∧
      ∀ P : B.seeds, (P : RealTorus) ≠ 0 →
        ∃ (x y : ℚ) (h : (shortWeierstrass (B.model.a : ℚ) (B.model.b : ℚ)).toAffine.Nonsingular
          x y), e P = WeierstrassCurve.Affine.Point.some x y h ∧
          (x : ℂ) = B.model.xCoord P ∧ (y : ℂ) = B.model.yCoord P) ∧
    ∃ P : Fin B.rank → (shortWeierstrass (B.model.a : ℚ) (B.model.b : ℚ)).toAffine.Point,
      LinearIndependent ℤ P := by
  sorry

end TauCetiRoadmap.EllipticCurveEnvironments
