import Mathlib

/-!
# Classical calculus of variations: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states every numbered target of the
README against the pinned Mathlib, each admitted with `sorry`, with the definitions needed to
state them. The headline theorems are the Euler–Lagrange equation in du Bois-Reymond's form
(`firstVariation_eq_zero_iff_isExtremal`, `isExtremal_of_isWeakLocalMin`), the isoperimetric
multiplier rule (`exists_multipliers_isExtremal_of_isConstrainedWeakLocalMin`), Legendre's
condition (`fderiv_fderiv_nonneg_of_isWeakLocalMin`), Jacobi's sufficient condition
(`isStrictWeakLocalMin_of_no_conjugatePoint`), the integrated Euler–Lagrange equation for broken
strong minima (`exists_partialZ_eq_of_isStrongLocalMin`), the Weierstrass condition
(`excess_nonneg_of_isStrongLocalMin`) and the Weierstrass–Erdmann corner conditions
(`corner_conditions_of_isStrongLocalMin`); the other theorems are steps of their routes. Every
headline is statable at the pins.

A Lagrangian is a function `L : ℝ → E → E → ℝ` on a real normed space `E`, read as `L x y z`
with `y` the value and `z` the slope of a curve `ℝ → E`. Regularity is asked only on an open set
of jets `(x, y, z)` containing the jets of the curve under study, so Lagrangians with a singular
locus are covered. The second-order sufficiency theory (2.3–2.5) is stated for `E = ℝ`.
-/

open MeasureTheory Set intervalIntegral

namespace TauCetiRoadmap.ClassicalCalculusOfVariations

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## Layer 1: the first variation -/

/-- (README Conventions) The Lagrangian as a function on `ℝ × E × E`; regularity hypotheses
such as `ContDiffOn ℝ 2 (onJets L) U` refer to all three variables jointly. -/
def onJets (L : ℝ → E → E → ℝ) : ℝ × E × E → ℝ := fun p => L p.1 p.2.1 p.2.2

/-- (README Conventions) The partial derivative `L_y` of a Lagrangian in its second variable, a
continuous linear functional on `E`. -/
noncomputable def partialY (L : ℝ → E → E → ℝ) (x : ℝ) (y z : E) : StrongDual ℝ E :=
  fderiv ℝ (fun w => L x w z) y

/-- (README Conventions) The partial derivative `L_z` of a Lagrangian in its third variable, a
continuous linear functional on `E`. -/
noncomputable def partialZ (L : ℝ → E → E → ℝ) (x : ℝ) (y z : E) : StrongDual ℝ E :=
  fderiv ℝ (fun w => L x y w) z

/-- (README Conventions) The action `J(y) = ∫_a^b L(x, y(x), y'(x)) dx`. -/
noncomputable def actionIntegral (L : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : ℝ :=
  ∫ x in a..b, L x (y x) (deriv y x)

/-- (README Conventions) The first variation
`δJ(y; η) = ∫_a^b (L_y(η) + L_z(η')) dx`, the functionals evaluated along `y`. -/
noncomputable def firstVariation (L : ℝ → E → E → ℝ) (a b : ℝ) (y η : ℝ → E) : ℝ :=
  ∫ x in a..b,
    (partialY L x (y x) (deriv y x) (η x) + partialZ L x (y x) (deriv y x) (deriv η x))

/-- (README Conventions) `y` is an extremal on `[a, b]`: the Euler–Lagrange equation holds in
du Bois-Reymond's integrated form `L_z(x, y, y') = c + ∫_a^x L_y(t, y, y') dt`, an identity of
continuous linear functionals on `E`. -/
def IsExtremal (L : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : Prop :=
  ∃ c : StrongDual ℝ E, ∀ x ∈ Icc a b,
    partialZ L x (y x) (deriv y x) = c + ∫ t in a..x, partialY L t (y t) (deriv y t)

/-- (README Conventions) `y` is a weak local minimum of the action with fixed endpoints: no `C¹`
curve with the same endpoints whose values and slopes are uniformly close to those of `y` on
`[a, b]` has a smaller action. -/
def IsWeakLocalMin (L : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → E, ContDiff ℝ 1 z → z a = y a → z b = y b →
    (∀ x ∈ Icc a b, ‖z x - y x‖ < ε ∧ ‖deriv z x - deriv y x‖ < ε) →
      actionIntegral L a b y ≤ actionIntegral L a b z

/-- (README Conventions) `y` is a weak local minimum of the action of `L` among the curves with
the same endpoints and the same value of the action of `M` (an isoperimetric constraint). -/
def IsConstrainedWeakLocalMin (L M : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → E, ContDiff ℝ 1 z → z a = y a → z b = y b →
    actionIntegral M a b z = actionIntegral M a b y →
    (∀ x ∈ Icc a b, ‖z x - y x‖ < ε ∧ ‖deriv z x - deriv y x‖ < ε) →
      actionIntegral L a b y ≤ actionIntegral L a b z

/-- (README §1.1) **The first variation.** For a Lagrangian of class `C¹` on an open set of jets
containing the jets of `y` over `[a, b]`, and `C¹` curves `y` and `η`, `α ↦ J(y + α η)` is
differentiable at `0` with derivative `δJ(y; η)`. -/
theorem hasDerivAt_actionIntegral_add_smul {L : ℝ → E → E → ℝ} {a b : ℝ} {y η : ℝ → E}
    {U : Set (ℝ × E × E)} (hU : IsOpen U) (hL : ContDiffOn ℝ 1 (onJets L) U)
    (hyU : ∀ x ∈ uIcc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y)
    (hη : ContDiff ℝ 1 η) :
    HasDerivAt (fun α : ℝ => actionIntegral L a b (y + α • η)) (firstVariation L a b y η) 0 := by
  sorry

/-- (README §1.2) **The du Bois-Reymond form of the Euler–Lagrange equation.** For `a ≤ b`, a
Lagrangian of class `C¹` on an open set of jets containing the jets of the `C¹` curve `y`, the
first variation vanishes in every `C¹` direction vanishing at both endpoints if and only if `y`
is an extremal. -/
theorem firstVariation_eq_zero_iff_isExtremal {L : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E}
    {U : Set (ℝ × E × E)} (hab : a ≤ b) (hU : IsOpen U) (hL : ContDiffOn ℝ 1 (onJets L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y) :
    (∀ η : ℝ → E, ContDiff ℝ 1 η → η a = 0 → η b = 0 → firstVariation L a b y η = 0) ↔
      IsExtremal L a b y := by
  sorry

/-- (README §1.3) **The Euler–Lagrange equation for weak minima.** A `C¹` weak local minimum of
the action of a Lagrangian of class `C¹` on an open set containing its jets is an extremal, and
`x ↦ L_z(x, y(x), y'(x))` is differentiable on `(a, b)` with derivative `L_y(x, y(x), y'(x))`. -/
theorem isExtremal_of_isWeakLocalMin {L : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E}
    {U : Set (ℝ × E × E)} (hU : IsOpen U) (hL : ContDiffOn ℝ 1 (onJets L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y)
    (hmin : IsWeakLocalMin L a b y) :
    IsExtremal L a b y ∧ ∀ x ∈ Ioo a b,
      HasDerivAt (fun t => partialZ L t (y t) (deriv y t)) (partialY L x (y x) (deriv y x)) x := by
  sorry

/-- (README §1.4) **The isoperimetric multiplier rule.** A `C¹` weak local minimum of the action
of `L` under the constraint that the action of `M` is fixed, with `L` and `M` of class `C¹` on an
open set containing its jets, is an extremal of `μ L + ν M` for some multipliers
`(μ, ν) ≠ (0, 0)`. -/
theorem exists_multipliers_isExtremal_of_isConstrainedWeakLocalMin
    {L M : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E} {U : Set (ℝ × E × E)} (hU : IsOpen U)
    (hL : ContDiffOn ℝ 1 (onJets L) U) (hM : ContDiffOn ℝ 1 (onJets M) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y)
    (hmin : IsConstrainedWeakLocalMin L M a b y) :
    ∃ μ ν : ℝ, (μ, ν) ≠ 0 ∧ IsExtremal (fun x p q => μ * L x p q + ν * M x p q) a b y := by
  sorry

/-! ## Layer 2: second variation, Legendre and Jacobi -/

/-- (README Conventions) The second variation `δ²J(y; η) = ∫_a^b D²L(v, v) dx`, where `D²L` is
the second derivative of `L` on `ℝ × E × E` at `(x, y(x), y'(x))` and `v = (0, η(x), η'(x))`; it
is the second derivative of `α ↦ J(y + α η)` at `0` (no factor `1/2`). -/
noncomputable def secondVariation (L : ℝ → E → E → ℝ) (a b : ℝ) (y η : ℝ → E) : ℝ :=
  ∫ x in a..b, fderiv ℝ (fderiv ℝ (onJets L)) (x, y x, deriv y x)
    (0, η x, deriv η x) (0, η x, deriv η x)

/-- (README Conventions) For one unknown, the leading coefficient `P(x) = L_zz(x, y(x), y'(x))`
of the accessory equation along `y`. -/
noncomputable def accessoryP (L : ℝ → ℝ → ℝ → ℝ) (y : ℝ → ℝ) (x : ℝ) : ℝ :=
  fderiv ℝ (fderiv ℝ (onJets L)) (x, y x, deriv y x) (0, 0, 1) (0, 0, 1)

/-- (README Conventions) For one unknown, the coefficient
`Q(x) = L_yy(x, y(x), y'(x)) - d/dx L_yz(x, y(x), y'(x))` of the accessory equation along `y`. -/
noncomputable def accessoryQ (L : ℝ → ℝ → ℝ → ℝ) (y : ℝ → ℝ) (x : ℝ) : ℝ :=
  fderiv ℝ (fderiv ℝ (onJets L)) (x, y x, deriv y x) (0, 1, 0) (0, 1, 0) -
    deriv (fun t => fderiv ℝ (fderiv ℝ (onJets L)) (t, y t, deriv y t) (0, 1, 0) (0, 0, 1)) x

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
def IsStrictWeakLocalMin (L : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → E, ContDiff ℝ 1 z → z a = y a → z b = y b →
    (∀ x ∈ Icc a b, ‖z x - y x‖ < ε ∧ ‖deriv z x - deriv y x‖ < ε) →
    (∃ x ∈ Icc a b, z x ≠ y x) → actionIntegral L a b y < actionIntegral L a b z

/-- (README §2.1) **The second variation.** For a Lagrangian of class `C²` on an open set of
jets containing the jets of `y` over `[a, b]`, and `C¹` curves `y` and `η`,
`α ↦ δJ(y + α η; η)` is differentiable at `0` with derivative `δ²J(y; η)`. -/
theorem hasDerivAt_firstVariation_add_smul {L : ℝ → E → E → ℝ} {a b : ℝ} {y η : ℝ → E}
    {U : Set (ℝ × E × E)} (hU : IsOpen U) (hL : ContDiffOn ℝ 2 (onJets L) U)
    (hyU : ∀ x ∈ uIcc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y)
    (hη : ContDiff ℝ 1 η) :
    HasDerivAt (fun α : ℝ => firstVariation L a b (y + α • η) η)
      (secondVariation L a b y η) 0 := by
  sorry

/-- (README §2.2) **Legendre's necessary condition.** On a nondegenerate interval, along a `C¹`
weak local minimum of the action of a Lagrangian of class `C²` on an open set containing its
jets, `L_zz(e, e) ≥ 0` for every `e ∈ E` at every `x ∈ [a, b]`. -/
theorem fderiv_fderiv_nonneg_of_isWeakLocalMin {L : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E}
    {U : Set (ℝ × E × E)} (hab : a < b) (hU : IsOpen U) (hL : ContDiffOn ℝ 2 (onJets L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 1 y)
    (hmin : IsWeakLocalMin L a b y) :
    ∀ x ∈ Icc a b, ∀ e : E,
      0 ≤ fderiv ℝ (fderiv ℝ (onJets L)) (x, y x, deriv y x) (0, 0, e) (0, 0, e) := by
  sorry

/-- (README §2.3) **Coercivity from a positive accessory solution.** For one unknown, a
Lagrangian of class `C³` on an open set containing the jets of a `C²` curve with `P > 0` on
`[a, b]`, and a positive `C¹` solution of the accessory equation on `[a, b]`, the second
variation dominates a positive multiple of `∫_a^b η'²` for every `C¹` `η` vanishing at both
endpoints. -/
theorem exists_pos_mul_le_secondVariation {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y v : ℝ → ℝ}
    {U : Set (ℝ × ℝ × ℝ)} (hab : a ≤ b) (hU : IsOpen U) (hL : ContDiffOn ℝ 3 (onJets L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 2 y)
    (hP : ∀ x ∈ Icc a b, 0 < accessoryP L y x) (hv : ContDiff ℝ 1 v)
    (hvsol : IsAccessorySolutionOn L y (Icc a b) v) (hvpos : ∀ x ∈ Icc a b, 0 < v x) :
    ∃ c > 0, ∀ η : ℝ → ℝ, ContDiff ℝ 1 η → η a = 0 → η b = 0 →
      c * ∫ x in a..b, deriv η x ^ 2 ≤ secondVariation L a b y η := by
  sorry

/-- (README §2.4) **No conjugate point gives a positive accessory solution.** For one unknown,
a Lagrangian of class `C³` on an open set containing the jets of a `C²` curve with `P > 0` on
`[a, b]` and no point of `(a, b]` conjugate to `a`, the accessory equation has a `C¹` solution on
`[a, b]` that is positive on `[a, b]`. -/
theorem exists_pos_isAccessorySolutionOn {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    {U : Set (ℝ × ℝ × ℝ)} (hU : IsOpen U) (hL : ContDiffOn ℝ 3 (onJets L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 2 y)
    (hP : ∀ x ∈ Icc a b, 0 < accessoryP L y x)
    (hconj : ∀ c ∈ Ioc a b, ¬ IsConjugatePoint L y a c) :
    ∃ v : ℝ → ℝ, ContDiff ℝ 1 v ∧ IsAccessorySolutionOn L y (Icc a b) v ∧
      ∀ x ∈ Icc a b, 0 < v x := by
  sorry

/-- (README §2.5) **Jacobi's sufficient condition.** For one unknown, a Lagrangian of class `C³`
on an open set containing the jets of a `C²` extremal with `L_zz(x, y(x), y'(x)) > 0` on
`[a, b]` and no point of `(a, b]` conjugate to `a`: the extremal is a strict weak local minimum. -/
theorem isStrictWeakLocalMin_of_no_conjugatePoint {L : ℝ → ℝ → ℝ → ℝ} {a b : ℝ} {y : ℝ → ℝ}
    {U : Set (ℝ × ℝ × ℝ)} (hU : IsOpen U) (hL : ContDiffOn ℝ 3 (onJets L) U)
    (hyU : ∀ x ∈ Icc a b, (x, y x, deriv y x) ∈ U) (hy : ContDiff ℝ 2 y)
    (hext : IsExtremal L a b y) (hP : ∀ x ∈ Icc a b, 0 < accessoryP L y x)
    (hconj : ∀ c ∈ Ioc a b, ¬ IsConjugatePoint L y a c) :
    IsStrictWeakLocalMin L a b y := by
  sorry

/-! ## Layer 3: strong minima and broken extremals -/

/-- (README Conventions) `z` is `C¹` on each closed interval of the strictly increasing
partition `t`: a piecewise `C¹` curve with all its corners among the partition points. -/
def IsC1OnPartition (z : ℝ → E) {n : ℕ} (t : Fin (n + 1) → ℝ) : Prop :=
  StrictMono t ∧ ∀ i : Fin n, ContDiffOn ℝ 1 z (Icc (t i.castSucc) (t i.succ))

/-- (README Conventions) `z` is piecewise `C¹` on `[a, b]`. -/
def IsPiecewiseC1On (z : ℝ → E) (a b : ℝ) : Prop :=
  ∃ (n : ℕ) (t : Fin (n + 1) → ℝ), t 0 = a ∧ t (Fin.last n) = b ∧ IsC1OnPartition z t

/-- (README Conventions) `y` is a strong local minimum of the action: no piecewise `C¹` curve with
the same endpoints whose values are uniformly close to those of `y` on `[a, b]` has a smaller
action. -/
def IsStrongLocalMin (L : ℝ → E → E → ℝ) (a b : ℝ) (y : ℝ → E) : Prop :=
  ∃ ε > 0, ∀ z : ℝ → E, IsPiecewiseC1On z a b → z a = y a → z b = y b →
    (∀ x ∈ Icc a b, ‖z x - y x‖ < ε) → actionIntegral L a b y ≤ actionIntegral L a b z

/-- (README Conventions) The Weierstrass excess function
`E(x, y, z, w) = L(x, y, w) - L(x, y, z) - L_z(x, y, z)(w - z)`. -/
noncomputable def excess (L : ℝ → E → E → ℝ) (x : ℝ) (y z w : E) : ℝ :=
  L x y w - L x y z - partialZ L x y z (w - z)

/-- (README §3.1) **The integrated Euler–Lagrange equation for broken strong minima.** Let `L`
be of class `C¹` on `{(x, y, z) : (x, y) ∈ V}` for an open `V ⊆ ℝ × E` containing the graph of
`y` over `[a, b]`. A piecewise `C¹` strong local minimum satisfies
`L_z(x, y(x), y'(x)) = c + ∫_a^x L_y(t, y(t), y'(t)) dt` with one constant `c` at every point
of the open pieces of its partition. -/
theorem exists_partialZ_eq_of_isStrongLocalMin {L : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E}
    {V : Set (ℝ × E)} {n : ℕ} {t : Fin (n + 1) → ℝ} (hV : IsOpen V)
    (hL : ContDiffOn ℝ 1 (onJets L) {p | (p.1, p.2.1) ∈ V})
    (hyV : ∀ x ∈ Icc a b, (x, y x) ∈ V) (hy : IsC1OnPartition y t)
    (ha : t 0 = a) (hb : t (Fin.last n) = b) (hmin : IsStrongLocalMin L a b y) :
    ∃ c : StrongDual ℝ E, ∀ i : Fin n, ∀ x ∈ Ioo (t i.castSucc) (t i.succ),
      partialZ L x (y x) (deriv y x) = c + ∫ s in a..x, partialY L s (y s) (deriv y s) := by
  sorry

/-- (README §3.2) **The Weierstrass necessary condition.** Under the hypotheses of 3.1,
`E(x, y(x), y'(x), w) ≥ 0` for every `w ∈ E` and every `x` in an open piece of the partition. -/
theorem excess_nonneg_of_isStrongLocalMin {L : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E}
    {V : Set (ℝ × E)} {n : ℕ} {t : Fin (n + 1) → ℝ} (hV : IsOpen V)
    (hL : ContDiffOn ℝ 1 (onJets L) {p | (p.1, p.2.1) ∈ V})
    (hyV : ∀ x ∈ Icc a b, (x, y x) ∈ V) (hy : IsC1OnPartition y t)
    (ha : t 0 = a) (hb : t (Fin.last n) = b) (hmin : IsStrongLocalMin L a b y) :
    ∀ i : Fin n, ∀ x ∈ Ioo (t i.castSucc) (t i.succ), ∀ w : E,
      0 ≤ excess L x (y x) (deriv y x) w := by
  sorry

/-- (README §3.3) **The Weierstrass–Erdmann corner conditions.** Under the hypotheses of 3.1, at
an interior partition point `c` with one-sided slopes `p⁻` and `p⁺`, the momentum `L_z` and the
quantity `L_z(p) p - L(p)` take the same value at `(c, y(c), p⁻)` and at `(c, y(c), p⁺)`. -/
theorem corner_conditions_of_isStrongLocalMin {L : ℝ → E → E → ℝ} {a b : ℝ} {y : ℝ → E}
    {V : Set (ℝ × E)} {n : ℕ} {t : Fin (n + 1) → ℝ} (hV : IsOpen V)
    (hL : ContDiffOn ℝ 1 (onJets L) {p | (p.1, p.2.1) ∈ V})
    (hyV : ∀ x ∈ Icc a b, (x, y x) ∈ V) (hy : IsC1OnPartition y t)
    (ha : t 0 = a) (hb : t (Fin.last n) = b) (hmin : IsStrongLocalMin L a b y)
    (j : Fin (n + 1)) (hj0 : 0 < j) (hjn : j < Fin.last n) :
    let c := t j
    let pm := derivWithin y (Iic c) c
    let pp := derivWithin y (Ici c) c
    partialZ L c (y c) pm = partialZ L c (y c) pp ∧
      partialZ L c (y c) pm pm - L c (y c) pm = partialZ L c (y c) pp pp - L c (y c) pp := by
  sorry

end TauCetiRoadmap.ClassicalCalculusOfVariations
