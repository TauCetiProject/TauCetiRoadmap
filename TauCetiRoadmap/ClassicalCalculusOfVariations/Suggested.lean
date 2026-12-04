import Mathlib

/-!
# Classical calculus of variations in one variable: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states every numbered target of the
README against the pinned Mathlib, each admitted with `sorry`, with the definitions needed to
state them.

A Lagrangian is a function `L : ℝ → ℝ → ℝ → ℝ`, read as `L x y z` with `y` the value and `z` the
slope of a curve. Curves are functions `ℝ → ℝ`; only their values and derivatives on `[a, b]`
enter the statements.
-/

open MeasureTheory Set intervalIntegral

namespace TauCetiRoadmap.ClassicalCalculusOfVariations

/-! ## Layer 1: the first variation -/

/-- (README Conventions) The Lagrangian as a function on `ℝ × ℝ × ℝ`; regularity hypotheses
such as `ContDiff ℝ 2 (onJets L)` refer to all three variables jointly. -/
def onJets (L : ℝ → ℝ → ℝ → ℝ) : ℝ × ℝ × ℝ → ℝ := fun p => L p.1 p.2.1 p.2.2

/-- (README Conventions) The partial derivative `L_y` of a Lagrangian in its second variable. -/
noncomputable def partialY (L : ℝ → ℝ → ℝ → ℝ) : ℝ → ℝ → ℝ → ℝ :=
  fun x y z => deriv (fun w => L x w z) y

/-- (README Conventions) The partial derivative `L_z` of a Lagrangian in its third variable. -/
noncomputable def partialZ (L : ℝ → ℝ → ℝ → ℝ) : ℝ → ℝ → ℝ → ℝ :=
  fun x y z => deriv (fun w => L x y w) z

/-- (README Conventions) The action `J(y) = ∫_a^b L(x, y(x), y'(x)) dx`. -/
noncomputable def actionIntegral (L : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y : ℝ → ℝ) : ℝ :=
  ∫ x in a..b, L x (y x) (deriv y x)

/-- (README Conventions) The first variation
`δJ(y; η) = ∫_a^b (L_y η + L_z η') dx`, the coefficients evaluated along `y`. -/
noncomputable def firstVariation (L : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y η : ℝ → ℝ) : ℝ :=
  ∫ x in a..b, (partialY L x (y x) (deriv y x) * η x + partialZ L x (y x) (deriv y x) * deriv η x)

/-- (README Conventions) `y` is an extremal on `[a, b]`: the Euler–Lagrange equation holds in
du Bois-Reymond's integrated form `L_z(x, y, y') = c + ∫_a^x L_y(t, y, y') dt`. -/
def IsExtremal (L : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y : ℝ → ℝ) : Prop :=
  ∃ c : ℝ, ∀ x ∈ Icc a b,
    partialZ L x (y x) (deriv y x) = c + ∫ t in a..x, partialY L t (y t) (deriv y t)

/-- (README Conventions) `y` is a weak local minimum of the action with fixed endpoints: no `C¹`
curve with the same endpoints whose values and slopes are uniformly close to those of `y` on
`[a, b]` has a smaller action. -/
def IsWeakLocalMin (L : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y : ℝ → ℝ) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → ℝ, ContDiff ℝ 1 z → z a = y a → z b = y b →
    (∀ x ∈ Icc a b, |z x - y x| < ε ∧ |deriv z x - deriv y x| < ε) →
      actionIntegral L a b y ≤ actionIntegral L a b z

/-- (README Conventions) `y` is a weak local minimum of the action of `L` among the curves with
the same endpoints and the same value of the action of `M` (an isoperimetric constraint). -/
def IsConstrainedWeakLocalMin (L M : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y : ℝ → ℝ) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → ℝ, ContDiff ℝ 1 z → z a = y a → z b = y b →
    actionIntegral M a b z = actionIntegral M a b y →
    (∀ x ∈ Icc a b, |z x - y x| < ε ∧ |deriv z x - deriv y x| < ε) →
      actionIntegral L a b y ≤ actionIntegral L a b z

/-- (README §1.1) **The first variation.** For a `C¹` Lagrangian and `C¹` curves `y` and `η`,
`α ↦ J(y + α η)` is differentiable at `0` with derivative `δJ(y; η)`. -/
theorem hasDerivAt_actionIntegral_add_smul {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y η : ℝ → ℝ}
    (hL : ContDiff ℝ 1 (onJets L)) (hy : ContDiff ℝ 1 y) (hη : ContDiff ℝ 1 η) :
    HasDerivAt (fun α : ℝ => actionIntegral L a b (y + α • η)) (firstVariation L a b y η) 0 := by
  sorry

/-- (README §1.2) **The du Bois-Reymond form of the Euler–Lagrange equation.** For `a ≤ b`, a
`C¹` Lagrangian and a `C¹` curve, the first variation vanishes in every `C¹` direction vanishing
at both endpoints if and only if `y` is an extremal. -/
theorem firstVariation_eq_zero_iff_isExtremal {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    (hab : a ≤ b) (hL : ContDiff ℝ 1 (onJets L)) (hy : ContDiff ℝ 1 y) :
    (∀ η : ℝ → ℝ, ContDiff ℝ 1 η → η a = 0 → η b = 0 → firstVariation L a b y η = 0) ↔
      IsExtremal L a b y := by
  sorry

/-- (README §1.3) **The Euler–Lagrange equation for weak minima.** A `C¹` weak local minimum of
the action of a `C¹` Lagrangian is an extremal, and `x ↦ L_z(x, y(x), y'(x))` is differentiable
on `(a, b)` with derivative `L_y(x, y(x), y'(x))`. -/
theorem isExtremal_of_isWeakLocalMin {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    (hL : ContDiff ℝ 1 (onJets L)) (hy : ContDiff ℝ 1 y) (hmin : IsWeakLocalMin L a b y) :
    IsExtremal L a b y ∧ ∀ x ∈ Ioo a b,
      HasDerivAt (fun t => partialZ L t (y t) (deriv y t)) (partialY L x (y x) (deriv y x)) x := by
  sorry

/-- (README §1.4) **The isoperimetric multiplier rule.** A `C¹` weak local minimum of the action
of `L` under the constraint that the action of `M` is fixed is an extremal of `μ L + ν M` for
some multipliers `(μ, ν) ≠ (0, 0)`. -/
theorem exists_multipliers_isExtremal_of_isConstrainedWeakLocalMin
    {L M : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    (hL : ContDiff ℝ 1 (onJets L)) (hM : ContDiff ℝ 1 (onJets M)) (hy : ContDiff ℝ 1 y)
    (hmin : IsConstrainedWeakLocalMin L M a b y) :
    ∃ μ ν : ℝ, (μ, ν) ≠ 0 ∧ IsExtremal (fun x p q => μ * L x p q + ν * M x p q) a b y := by
  sorry

/-! ## Layer 2: second variation, Legendre and Jacobi -/

/-- (README Conventions) The second variation
`δ²J(y; η) = ∫_a^b (L_yy η² + 2 L_yz η η' + L_zz η'²) dx`, the coefficients evaluated along
`y`; it is the second derivative of `α ↦ J(y + α η)` at `0` (no factor `1/2`). -/
noncomputable def secondVariation (L : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y η : ℝ → ℝ) : ℝ :=
  ∫ x in a..b, (partialY (partialY L) x (y x) (deriv y x) * η x ^ 2
    + 2 * partialZ (partialY L) x (y x) (deriv y x) * η x * deriv η x
    + partialZ (partialZ L) x (y x) (deriv y x) * deriv η x ^ 2)

/-- (README Conventions) The leading coefficient `P(x) = L_zz(x, y(x), y'(x))` of the accessory
equation along `y`. -/
noncomputable def accessoryP (L : ℝ → ℝ → ℝ → ℝ) (y : ℝ → ℝ) (x : ℝ) : ℝ :=
  partialZ (partialZ L) x (y x) (deriv y x)

/-- (README Conventions) The coefficient
`Q(x) = L_yy(x, y(x), y'(x)) - d/dx L_yz(x, y(x), y'(x))` of the accessory equation along `y`. -/
noncomputable def accessoryQ (L : ℝ → ℝ → ℝ → ℝ) (y : ℝ → ℝ) (x : ℝ) : ℝ :=
  partialY (partialY L) x (y x) (deriv y x) -
    deriv (fun t => partialZ (partialY L) t (y t) (deriv y t)) x

/-- (README Conventions) `h` solves the accessory (Jacobi) equation `(P h')' = Q h` on the set
`s`, the derivative of `P h'` taken within `s`. -/
def IsAccessorySolutionOn (L : ℝ → ℝ → ℝ → ℝ) (y : ℝ → ℝ) (s : Set ℝ) (h : ℝ → ℝ) : Prop :=
  ∀ x ∈ s, HasDerivWithinAt (fun t => accessoryP L y t * deriv h t) (accessoryQ L y x * h x) s x

/-- (README Conventions) `c > a` is conjugate to `a` along `y`: some `C¹` solution of the
accessory equation on `[a, c]` vanishes at `a` and at `c` without vanishing identically there. -/
def IsConjugatePoint (L : ℝ → ℝ → ℝ → ℝ) (y : ℝ → ℝ) (a c : ℝ) : Prop :=
  a < c ∧ ∃ h : ℝ → ℝ, ContDiff ℝ 1 h ∧ IsAccessorySolutionOn L y (Icc a c) h ∧
    h a = 0 ∧ h c = 0 ∧ ∃ x ∈ Icc a c, h x ≠ 0

/-- (README Conventions) `y` is a strict weak local minimum: every `C¹` curve with the same
endpoints, uniformly close to `y` in value and slope on `[a, b]` and different from `y`
somewhere on `[a, b]`, has a strictly larger action. -/
def IsStrictWeakLocalMin (L : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y : ℝ → ℝ) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → ℝ, ContDiff ℝ 1 z → z a = y a → z b = y b →
    (∀ x ∈ Icc a b, |z x - y x| < ε ∧ |deriv z x - deriv y x| < ε) →
    (∃ x ∈ Icc a b, z x ≠ y x) → actionIntegral L a b y < actionIntegral L a b z

/-- (README §2.1) **The second variation.** For a `C²` Lagrangian and `C¹` curves `y` and `η`,
`α ↦ δJ(y + α η; η)` is differentiable at `0` with derivative `δ²J(y; η)`. -/
theorem hasDerivAt_firstVariation_add_smul {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y η : ℝ → ℝ}
    (hL : ContDiff ℝ 2 (onJets L)) (hy : ContDiff ℝ 1 y) (hη : ContDiff ℝ 1 η) :
    HasDerivAt (fun α : ℝ => firstVariation L a b (y + α • η) η)
      (secondVariation L a b y η) 0 := by
  sorry

/-- (README §2.2) **Legendre's necessary condition.** On a nondegenerate interval, along a `C¹`
weak local minimum of the action of a `C²` Lagrangian, `L_zz(x, y(x), y'(x)) ≥ 0` for every
`x ∈ [a, b]`. -/
theorem partialZZ_nonneg_of_isWeakLocalMin {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    (hab : a < b) (hL : ContDiff ℝ 2 (onJets L)) (hy : ContDiff ℝ 1 y)
    (hmin : IsWeakLocalMin L a b y) :
    ∀ x ∈ Icc a b, 0 ≤ partialZ (partialZ L) x (y x) (deriv y x) := by
  sorry

/-- (README §2.3) **Coercivity from a positive accessory solution.** For a `C³` Lagrangian, a
`C²` curve with `P > 0` on `[a, b]` and a positive `C¹` solution of the accessory equation on
`[a, b]`, the second variation dominates a positive multiple of `∫_a^b η'²` for every `C¹` `η`
vanishing at both endpoints. -/
theorem exists_pos_mul_le_secondVariation {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y v : ℝ → ℝ}
    (hab : a ≤ b) (hL : ContDiff ℝ 3 (onJets L)) (hy : ContDiff ℝ 2 y)
    (hP : ∀ x ∈ Icc a b, 0 < accessoryP L y x) (hv : ContDiff ℝ 1 v)
    (hvsol : IsAccessorySolutionOn L y (Icc a b) v) (hvpos : ∀ x ∈ Icc a b, 0 < v x) :
    ∃ c > 0, ∀ η : ℝ → ℝ, ContDiff ℝ 1 η → η a = 0 → η b = 0 →
      c * ∫ x in a..b, deriv η x ^ 2 ≤ secondVariation L a b y η := by
  sorry

/-- (README §2.4) **No conjugate point gives a positive accessory solution.** For a `C³`
Lagrangian and a `C²` curve with `P > 0` on `[a, b]` and no point of `(a, b]` conjugate to `a`,
the accessory equation has a `C¹` solution on `[a, b]` that is positive on `[a, b]`. -/
theorem exists_pos_isAccessorySolutionOn {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    (hL : ContDiff ℝ 3 (onJets L)) (hy : ContDiff ℝ 2 y)
    (hP : ∀ x ∈ Icc a b, 0 < accessoryP L y x)
    (hconj : ∀ c ∈ Ioc a b, ¬ IsConjugatePoint L y a c) :
    ∃ v : ℝ → ℝ, ContDiff ℝ 1 v ∧ IsAccessorySolutionOn L y (Icc a b) v ∧
      ∀ x ∈ Icc a b, 0 < v x := by
  sorry

/-- (README §2.5) **Jacobi's sufficient condition.** For a `C³` Lagrangian, a `C²` extremal
with `L_zz(x, y(x), y'(x)) > 0` on `[a, b]` and no point of `(a, b]` conjugate to `a` is a strict
weak local minimum. -/
theorem isStrictWeakLocalMin_of_no_conjugatePoint {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    (hL : ContDiff ℝ 3 (onJets L)) (hy : ContDiff ℝ 2 y) (hext : IsExtremal L a b y)
    (hP : ∀ x ∈ Icc a b, 0 < accessoryP L y x)
    (hconj : ∀ c ∈ Ioc a b, ¬ IsConjugatePoint L y a c) :
    IsStrictWeakLocalMin L a b y := by
  sorry

/-! ## Layer 3: strong minima and broken extremals -/

/-- (README Conventions) `z` is `C¹` on each closed interval of the strictly increasing
partition `t`: a piecewise `C¹` curve with all its corners among the partition points. -/
def IsC1OnPartition (z : ℝ → ℝ) {n : ℕ} (t : Fin (n + 1) → ℝ) : Prop :=
  StrictMono t ∧ ∀ i : Fin n, ContDiffOn ℝ 1 z (Icc (t i.castSucc) (t i.succ))

/-- (README Conventions) `z` is piecewise `C¹` on `[a, b]`. -/
def IsPiecewiseC1On (z : ℝ → ℝ) (a b : ℝ) : Prop :=
  ∃ (n : ℕ) (t : Fin (n + 1) → ℝ), t 0 = a ∧ t (Fin.last n) = b ∧ IsC1OnPartition z t

/-- (README Conventions) `y` is a strong local minimum of the action: no piecewise `C¹` curve with
the same endpoints whose values are uniformly close to those of `y` on `[a, b]` has a smaller
action. -/
def IsStrongLocalMin (L : ℝ → ℝ → ℝ → ℝ) (a b : ℝ) (y : ℝ → ℝ) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → ℝ, IsPiecewiseC1On z a b → z a = y a → z b = y b →
    (∀ x ∈ Icc a b, |z x - y x| < ε) → actionIntegral L a b y ≤ actionIntegral L a b z

/-- (README Conventions) The Weierstrass excess function
`E(x, y, z, w) = L(x, y, w) - L(x, y, z) - (w - z) L_z(x, y, z)`. -/
noncomputable def excess (L : ℝ → ℝ → ℝ → ℝ) (x y z w : ℝ) : ℝ :=
  L x y w - L x y z - (w - z) * partialZ L x y z

/-- (README §3.1) **The integrated Euler–Lagrange equation for broken strong minima.** A piecewise
`C¹` strong local minimum of the action of a `C¹` Lagrangian satisfies
`L_z(x, y(x), y'(x)) = c + ∫_a^x L_y(t, y(t), y'(t)) dt` with one constant `c` at every point
of the open pieces of its partition. -/
theorem exists_partialZ_eq_of_isStrongLocalMin {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    {n : ℕ} {t : Fin (n + 1) → ℝ} (hL : ContDiff ℝ 1 (onJets L)) (hy : IsC1OnPartition y t)
    (ha : t 0 = a) (hb : t (Fin.last n) = b) (hmin : IsStrongLocalMin L a b y) :
    ∃ c : ℝ, ∀ i : Fin n, ∀ x ∈ Ioo (t i.castSucc) (t i.succ),
      partialZ L x (y x) (deriv y x) = c + ∫ s in a..x, partialY L s (y s) (deriv y s) := by
  sorry

/-- (README §3.2) **The Weierstrass necessary condition.** Along a piecewise `C¹` strong local
minimum of the action of a `C¹` Lagrangian, `E(x, y(x), y'(x), w) ≥ 0` for every `w` and every
`x` in an open piece of the partition. -/
theorem excess_nonneg_of_isStrongLocalMin {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    {n : ℕ} {t : Fin (n + 1) → ℝ} (hL : ContDiff ℝ 1 (onJets L)) (hy : IsC1OnPartition y t)
    (ha : t 0 = a) (hb : t (Fin.last n) = b) (hmin : IsStrongLocalMin L a b y) :
    ∀ i : Fin n, ∀ x ∈ Ioo (t i.castSucc) (t i.succ), ∀ w : ℝ,
      0 ≤ excess L x (y x) (deriv y x) w := by
  sorry

/-- (README §3.3) **The Weierstrass–Erdmann corner conditions.** At an interior partition point
`c` of a piecewise `C¹` strong local minimum of the action of a `C¹` Lagrangian, with one-sided
slopes `p⁻` and `p⁺`, the momentum `L_z` and the quantity `z L_z - L` take the same value at
`(c, y(c), p⁻)` and at `(c, y(c), p⁺)`. -/
theorem corner_conditions_of_isStrongLocalMin {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    {n : ℕ} {t : Fin (n + 1) → ℝ} (hL : ContDiff ℝ 1 (onJets L)) (hy : IsC1OnPartition y t)
    (ha : t 0 = a) (hb : t (Fin.last n) = b) (hmin : IsStrongLocalMin L a b y)
    (j : Fin (n + 1)) (hj0 : 0 < j) (hjn : j < Fin.last n) :
    let c := t j
    let pm := derivWithin y (Iic c) c
    let pp := derivWithin y (Ici c) c
    partialZ L c (y c) pm = partialZ L c (y c) pp ∧
      pm * partialZ L c (y c) pm - L c (y c) pm = pp * partialZ L c (y c) pp - L c (y c) pp := by
  sorry

end TauCetiRoadmap.ClassicalCalculusOfVariations
