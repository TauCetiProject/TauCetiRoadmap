import Mathlib

/-!
# Circle homeomorphisms and Denjoy's theorem: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the definitions their
statements need.

A circle homeomorphism is given by a lift `f : CircleDeg1Liftˣ`, an invertible monotone map
`ℝ → ℝ` with `f (x + 1) = f x + 1` (Mathlib's `CircleDeg1Lift.isUnit_iff_bijective`; such a map
is continuous and strictly increasing). Its translation number `τ f` is Mathlib's
`CircleDeg1Lift.translationNumber`. The circle is `UnitAddCircle = ℝ / ℤ`.
-/

open MeasureTheory Filter Set Topology Function
open scoped NNReal

namespace TauCetiRoadmap.CircleHomeomorphismsAndDenjoy

/-! ## Conventions: the circle map, minimal sets and invariant probabilities -/

/-- Conventions: the self-map of `UnitAddCircle` induced by a lift `f`, sending the class of
`x` to the class of `f x`. -/
def circleMapOfLift (f : CircleDeg1Lift) : UnitAddCircle → UnitAddCircle :=
  Function.Periodic.lift (f := fun x : ℝ => ((f x : ℝ) : UnitAddCircle)) (c := (1 : ℝ))
    (fun x => by simp [f.map_add_one])

/-- Conventions: `M` is a minimal set of `g`: a nonempty closed set mapped into itself by `g`
that contains no smaller nonempty closed set mapped into itself. -/
def IsMinimalSet {X : Type*} [TopologicalSpace X] (g : X → X) (M : Set X) : Prop :=
  M.Nonempty ∧ IsClosed M ∧ MapsTo g M M ∧
    ∀ N ⊆ M, N.Nonempty → IsClosed N → MapsTo g N N → N = M

section CopiedFromClassicalErgodicTheory

variable {X : Type*} [MeasurableSpace X]

/-- Conventions: the Borel probabilities invariant under `T` (copied verbatim from
ClassicalErgodicTheory, Layer 5.1). -/
def invariantProbabilities (T : X → X) : Set (ProbabilityMeasure X) :=
  {ν | MeasurePreserving T (ν : Measure X) (ν : Measure X)}

end CopiedFromClassicalErgodicTheory

/-- Conventions: the lift `x ↦ t + f x` of the circle map of `f` followed by the rotation by
`t`. -/
def translateComp (f : CircleDeg1Lift) (t : ℝ) : CircleDeg1Lift :=
  (CircleDeg1Lift.translate (Multiplicative.ofAdd t) : CircleDeg1Lift) * f

/-! ## Layer 1: Poincaré's theory -/

/-- 1.1 Poincaré's semiconjugacy. A circle homeomorphism with irrational rotation number is
semiconjugate to the rotation by its rotation number through a continuous degree-one monotone
map, and any two monotone degree-one semiconjugacies differ by a constant. -/
theorem exists_semiconj_translate_of_irrational (f : CircleDeg1Liftˣ)
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber) :
    (∃ h : CircleDeg1Lift, Continuous h ∧
      Semiconj h f (fun x => x + (f : CircleDeg1Lift).translationNumber)) ∧
    ∀ h₁ h₂ : CircleDeg1Lift,
      Semiconj h₁ f (fun x => x + (f : CircleDeg1Lift).translationNumber) →
      Semiconj h₂ f (fun x => x + (f : CircleDeg1Lift).translationNumber) →
      ∃ c : ℝ, ∀ x, h₂ x = h₁ x + c := by
  sorry

/-- 1.2 Conjugacy criterion. A circle homeomorphism with irrational rotation number is
conjugate to the rotation by a homeomorphism of the circle exactly when every forward orbit of
its circle map is dense. -/
theorem exists_conj_translate_iff_dense_orbits (f : CircleDeg1Liftˣ)
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber) :
    (∃ h : CircleDeg1Lift, Continuous h ∧ StrictMono h ∧
      Semiconj h f (fun x => x + (f : CircleDeg1Lift).translationNumber)) ↔
    ∀ x : UnitAddCircle, Dense (range fun n : ℕ => (circleMapOfLift f)^[n] x) := by
  sorry

/-- 1.3 The minimal set. A circle homeomorphism with irrational rotation number has exactly one
minimal set, and it is either the whole circle or a perfect set with empty interior. -/
theorem existsUnique_isMinimalSet_of_irrational (f : CircleDeg1Liftˣ)
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber) :
    ∃! M : Set UnitAddCircle, IsMinimalSet (circleMapOfLift f) M ∧
      (M = univ ∨ (interior M = ∅ ∧ Perfect M)) := by
  sorry

/-- 1.4 Limit sets at an irrational rotation number. Every ω-limit set of the circle map is the
minimal set. -/
theorem omegaLimit_eq_of_isMinimalSet (f : CircleDeg1Liftˣ)
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber) {M : Set UnitAddCircle}
    (hM : IsMinimalSet (circleMapOfLift f) M) (x : UnitAddCircle) :
    omegaLimit atTop (fun n : ℕ => (circleMapOfLift f)^[n]) {x} = M := by
  sorry

/-- 1.5 Limit sets at a rational rotation number. If the rotation number is `p / q` in lowest
terms, every ω-limit set of the circle map is a periodic orbit with exactly `q` points. -/
theorem omegaLimit_eq_periodicOrbit_of_eq_div (f : CircleDeg1Liftˣ) {p : ℤ} {q : ℕ}
    (hq : 0 < q) (hpq : Nat.Coprime p.natAbs q)
    (hτ : (f : CircleDeg1Lift).translationNumber = p / q) (x : UnitAddCircle) :
    ∃ y : UnitAddCircle, (circleMapOfLift f)^[q] y = y ∧
      (∀ k, 0 < k → k < q → (circleMapOfLift f)^[k] y ≠ y) ∧
      omegaLimit atTop (fun n : ℕ => (circleMapOfLift f)^[n]) {x} =
        range fun k : Fin q => (circleMapOfLift f)^[(k : ℕ)] y := by
  sorry

/-! ## Layer 2: Invariant measures -/

/-- 2.1 Unique ergodicity. A circle homeomorphism with irrational rotation number has exactly
one invariant Borel probability, and its support is the minimal set. -/
theorem existsUnique_invariantProbability_of_irrational (f : CircleDeg1Liftˣ)
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber) :
    ∃ ν : ProbabilityMeasure UnitAddCircle,
      invariantProbabilities (circleMapOfLift f) = {ν} ∧
      ∀ M, IsMinimalSet (circleMapOfLift f) M → (ν : Measure UnitAddCircle).support = M := by
  sorry

/-- 2.2 The Denjoy–Koksma inequality. Let `f` have irrational rotation number `α` and invariant
probability `μ`, and let `p / q` be in lowest terms with `|α - p / q| ≤ 1 / q ^ 2`. For a
`1`-periodic `φ` of bounded variation on a period, the Birkhoff sum of length `q` differs from
`q ∫ φ dμ` by at most the variation of `φ` over a period. -/
theorem abs_birkhoffSum_sub_le_eVariationOn (f : CircleDeg1Liftˣ)
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber)
    (μ : ProbabilityMeasure UnitAddCircle) (hμ : μ ∈ invariantProbabilities (circleMapOfLift f))
    {p : ℤ} {q : ℕ} (hq : 0 < q) (hpq : Nat.Coprime p.natAbs q)
    (happrox : |(f : CircleDeg1Lift).translationNumber - p / q| ≤ 1 / (q : ℝ) ^ 2)
    {φ : ℝ → ℝ} (hφ : Periodic φ 1) (hbv : BoundedVariationOn φ (Icc 0 1)) (x : ℝ) :
    |(∑ i ∈ Finset.range q, φ ((⇑f)^[i] x)) -
        q * ∫ y, hφ.lift y ∂(μ : Measure UnitAddCircle)| ≤
      (eVariationOn φ (Icc 0 1)).toReal := by
  sorry

/-! ## Layer 3: Mode locking -/

/-- 3.1 Mode locking. For a continuous lift `f` and a rational value `p / q`, the parameters
`t` at which `x ↦ t + f x` has translation number `p / q` form a nonempty closed bounded
interval `[a, b]`, and `a < b` exactly when the `q`-th iterate of `x ↦ a + f x` is not the
translation by `p`. -/
theorem translationNumber_translateComp_eq_div_iff (f : CircleDeg1Lift) (hf : Continuous f)
    (p : ℤ) {q : ℕ} (hq : 0 < q) :
    ∃ a b : ℝ, a ≤ b ∧
      {t : ℝ | (translateComp f t).translationNumber = p / q} = Icc a b ∧
      (a < b ↔ ∃ x, (⇑(translateComp f a))^[q] x ≠ x + p) := by
  sorry

/-! ## Layer 4: Denjoy's theorem -/

/-- 4.1 The Denjoy inequality. Let `f` be a `C¹` lift with positive derivative such that
`log f'` has bounded variation on a period, with irrational rotation number `α`, and let `p / q`
be in lowest terms with `|α - p / q| ≤ 1 / q ^ 2`. Then `|log (f^q)'(x)|` is at most the
variation of `log f'` over a period, for every `x`. -/
theorem abs_log_deriv_iterate_le (f : CircleDeg1Liftˣ) (hf : ContDiff ℝ 1 f)
    (hpos : ∀ x, 0 < deriv f x)
    (hbv : BoundedVariationOn (fun x => Real.log (deriv f x)) (Icc 0 1))
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber)
    {p : ℤ} {q : ℕ} (hq : 0 < q) (hpq : Nat.Coprime p.natAbs q)
    (happrox : |(f : CircleDeg1Lift).translationNumber - p / q| ≤ 1 / (q : ℝ) ^ 2) (x : ℝ) :
    |Real.log (deriv ((⇑f)^[q]) x)| ≤
      (eVariationOn (fun x => Real.log (deriv f x)) (Icc 0 1)).toReal := by
  sorry

/-- 4.2 Denjoy's theorem. A `C¹` circle diffeomorphism with positive derivative, whose
logarithmic derivative has bounded variation on a period and whose rotation number is
irrational, is conjugate to the rotation by its rotation number through a homeomorphism of the
circle. -/
theorem exists_conj_translate_of_boundedVariation (f : CircleDeg1Liftˣ) (hf : ContDiff ℝ 1 f)
    (hpos : ∀ x, 0 < deriv f x)
    (hbv : BoundedVariationOn (fun x => Real.log (deriv f x)) (Icc 0 1))
    (hτ : Irrational (f : CircleDeg1Lift).translationNumber) :
    ∃ h : CircleDeg1Lift, Continuous h ∧ StrictMono h ∧
      Semiconj h f (fun x => x + (f : CircleDeg1Lift).translationNumber) := by
  sorry

/-- 4.3 Denjoy counterexamples. For every irrational `α` there is a `C¹` circle diffeomorphism
with positive derivative, whose derivative is Hölder continuous of every exponent below `1`,
with rotation number `α`, and which is not conjugate to the rotation by `α`. -/
theorem exists_not_conj_translate_of_irrational {α : ℝ} (hα : Irrational α) :
    ∃ f : CircleDeg1Liftˣ, ContDiff ℝ 1 f ∧ (∀ x, 0 < deriv f x) ∧
      (∀ r : ℝ≥0, r < 1 → ∃ C : ℝ≥0, HolderWith C r (deriv f)) ∧
      (f : CircleDeg1Lift).translationNumber = α ∧
      ¬ ∃ h : CircleDeg1Lift, Continuous h ∧ StrictMono h ∧ Semiconj h f (fun x => x + α) := by
  sorry

end TauCetiRoadmap.CircleHomeomorphismsAndDenjoy
