module

public import Mathlib

/-!
# Second-order regular variation

**This file is not the roadmap.** The README is definitive. These are suggested forms
for its headlines, not an exhaustive checklist. Definitions have real bodies and
theorems marked with `sorry` are targets. The first-order predicate below is a verbatim
copy from InfinitelyDivisibleLawsAndTriangularArrays §6.1 at roadmap revision a174bcad3.
This lets the prototype stand alone at the pin. Use the supplier's predicate in the library.
-/

@[expose] public section
noncomputable section

open MeasureTheory Filter Set
open scoped Topology

namespace TauCetiRoadmap.SecondOrderRegularVariation

/-- Supplier copy, first-order variation. -/
def IsRegularlyVarying (ρ : ℝ) (U : ℝ → ℝ) : Prop :=
  (∀ᶠ t in atTop, 0 < U t) ∧ ∀ x > 0, Tendsto (fun t ↦ U (t * x) / U t) atTop (𝓝 (x ^ ρ))

/-- The normalized increment at positive multipliers. -/
def rate (ρ x : ℝ) : ℝ := if ρ = 0 then Real.log x else (x ^ ρ - 1) / ρ

/-- The nonzero sign is fixed on a tail. -/
def SignedNull (A : ℝ → ℝ) : Prop :=
  Measurable A ∧ Tendsto A atTop (𝓝 0) ∧
  ((∀ᶠ t in atTop, 0 < A t) ∨ ∀ᶠ t in atTop, A t < 0)

/-- Second-order variation with a specified auxiliary, in ratio form. -/
def Second (α ρ : ℝ) (F A : ℝ → ℝ) : Prop :=
  Measurable F ∧ (∀ᶠ t in atTop, 0 < F t) ∧ SignedNull A ∧
  ∀ x > 0, Tendsto (fun t ↦ (F (t*x) / F t - x ^ α) / A t)
    atTop (𝓝 (x ^ α * rate ρ x))

variable {α ρ β σ θ : ℝ} {F A B : ℝ → ℝ}

/-- 1.1 The index restriction is available before the second-order condition is known. -/
theorem SignedNull.index_nonpos (ha : SignedNull A)
    (hv : IsRegularlyVarying ρ (fun t ↦ |A t|)) : ρ ≤ 0 := by sorry

/-- 1.1 Recovery of the two first-order laws. -/
theorem indices (h : Second α ρ F A) :
    IsRegularlyVarying α F ∧ IsRegularlyVarying ρ (fun t ↦ |A t|) ∧ ρ ≤ 0 := by sorry

/-- 1.1 Every nontrivial limit has the indicated form after a constant rescaling. -/
theorem characterize (hm : Measurable F) (hp : ∀ᶠ t in atTop, 0 < F t)
    (ha : SignedNull A) {h : ℝ → ℝ} (hn : ∃ x > 0, h x ≠ 0)
    (hl : ∀ x > 0, Tendsto (fun t ↦ (F (t*x) / F t - x ^ α) / A t)
      atTop (𝓝 (h x))) :
    ∃ ρ c : ℝ, ρ ≤ 0 ∧ c ≠ 0 ∧ (∀ x > 0, h x = c * x ^ α * rate ρ x) ∧
      Second α ρ F (fun t ↦ c * A t) := by sorry

/-- 1.2 Identifiability, including the scale of the signed auxiliary. -/
theorem unique (h : Second α ρ F A) (k : Second β σ F B) :
    α = β ∧ ρ = σ ∧ Tendsto (fun t ↦ B t / A t) atTop (𝓝 1) := by sorry

/-- 1.2 Stability under first-order equivalence of auxiliaries. -/
theorem changeAux (h : Second α ρ F A) (hm : Measurable B)
    (he : Tendsto (fun t ↦ B t / A t) atTop (𝓝 1)) : Second α ρ F B := by sorry

/-- 1.2 Power tilting. -/
theorem tilt (h : Second α ρ F A) (p : ℝ) :
    Second (α + p) ρ (fun t ↦ t ^ p * F t) A := by sorry

/-- 1.2 Outer powers, including the reciprocal. -/
theorem Second.rpow (h : Second α ρ F A) {p : ℝ} (hp : p ≠ 0) :
    Second (p * α) ρ (fun t ↦ (F t) ^ p) (fun t ↦ p * A t) := by sorry

/-- 1.2 Negligible relative perturbations, including measurable changes on an initial ray. -/
theorem Second.of_rel_error (h : Second α ρ F A) {G : ℝ → ℝ} (hm : Measurable G)
    (he : Tendsto (fun t ↦ (G t / F t - 1) / A t) atTop (𝓝 0)) :
    Second α ρ G A := by sorry

/-- 1.2 Nonempty for each pair of indices. -/
theorem witnesses (α ρ : ℝ) (hr : ρ ≤ 0) :
    ∃ F A : ℝ → ℝ, Second α ρ F A := by sorry

/-- 2.1 Compact uniformity, with the original auxiliary. -/
theorem compact (h : Second α ρ F A) {a b : ℝ} (ha : 0 < a) :
    TendstoUniformlyOn (fun t x ↦ (F (t*x) / F t - x ^ α) / A t)
      (fun x ↦ x ^ α * rate ρ x) atTop (Icc a b) := by sorry

/-- 2.2 The limiting constant for negative second index. -/
theorem expansion (hr : ρ < 0) (hm : Measurable F) (ha : SignedNull A)
    (hv : IsRegularlyVarying ρ (fun t ↦ |A t|)) :
    Second α ρ F A ↔ ∃ c > (0 : ℝ),
      Tendsto (fun t ↦ (F t / (c * t ^ α) - 1) / A t) atTop (𝓝 (1 / ρ)) := by sorry

/-- 2.3 A single normalization works for every pair of tolerances. -/
theorem drees (h : Second α ρ F A) :
    ∃ B : ℝ → ℝ, Measurable B ∧ Tendsto (fun t ↦ B t / A t) atTop (𝓝 1) ∧
      (ρ = 0 → B = A) ∧
      (ρ < 0 → ∃ c > (0 : ℝ), ∀ᶠ t in atTop, B t = ρ * (1 - c * t ^ α / F t)) ∧
      ∀ ε > (0 : ℝ), ∀ δ > (0 : ℝ), ∃ T > (0 : ℝ), ∀ t ≥ T,
        0 < F t ∧ B t ≠ 0 ∧ ∀ x > 0, T ≤ t*x →
        |(F (t*x) / F t - x ^ α) / B t - x ^ α * rate ρ x| ≤
          ε * x ^ (α + ρ) * max (x ^ δ) (x ^ (-δ)) := by sorry

/-- Weighted integrand, evaluated only on the positive half-line. -/
def weight (θ : ℝ) (F : ℝ → ℝ) (s : ℝ) : ℝ := s ^ (θ-1) * F s

/-- Unnormalised primitive. -/
def prim (θ a : ℝ) (F : ℝ → ℝ) (t : ℝ) : ℝ := ∫ s in Ioc a t, weight θ F s

/-- Unnormalised tail. -/
def tail (θ : ℝ) (F : ℝ → ℝ) (t : ℝ) : ℝ := ∫ s in Ioi t, weight θ F s

/-- 3.1 Ratio criterion for weighted primitives. -/
theorem primitive_iff {a : ℝ} (ha : 0 ≤ a) (hm : Measurable F)
    (hp : ∀ᶠ t in atTop, 0 < F t) (hn : SignedNull A)
    (hv : IsRegularlyVarying ρ (fun t ↦ |A t|)) (he : 0 < α + θ + ρ)
    (hi : ∀ t > a, IntegrableOn (weight θ F) (Ioc a t)) :
    Second α ρ F A ↔ Tendsto
      (fun t ↦ (t ^ θ * F t / prim θ a F t - (α+θ)) / A t)
      atTop (𝓝 ((α+θ) / (α+θ+ρ))) := by sorry

/-- 3.1 The primitive inherits a rescaled auxiliary. -/
theorem Second.primitive (h : Second α ρ F A) {a : ℝ} (ha : 0 ≤ a) (he : 0 < α + θ + ρ)
    (hi : ∀ t > a, IntegrableOn (weight θ F) (Ioc a t)) :
    Second (α+θ) ρ (prim θ a F) (fun t ↦ (α+θ) / (α+θ+ρ) * A t) := by sorry

/-- 3.1 Tail estimates imply actual integrability on a tail. -/
theorem tail_iff (hm : Measurable F) (hp : ∀ᶠ t in atTop, 0 < F t)
    (hn : SignedNull A) (hv : IsRegularlyVarying ρ (fun t ↦ |A t|)) (he : α + θ < 0) :
    Second α ρ F A ↔ (∀ᶠ t in atTop, IntegrableOn (weight θ F) (Ioi t)) ∧
      Tendsto (fun t ↦ (t ^ θ * F t / tail θ F t + (α+θ)) / A t)
        atTop (𝓝 (- (α+θ) / (α+θ+ρ))) := by sorry

/-- 3.1 The tail inherits the same rescaling as the primitive in its own range. -/
theorem Second.tail_law (h : Second α ρ F A) (he : α + θ < 0) :
    Second (α+θ) ρ (tail θ F) (fun t ↦ (α+θ) / (α+θ+ρ) * A t) := by sorry

/-- 3.2 Eventual representation with the same coefficient for all second indices. -/
theorem representation_iff (hm : Measurable F) (hn : SignedNull A)
    (hv : IsRegularlyVarying ρ (fun t ↦ |A t|)) :
    Second α ρ F A ↔ ∃ T > (0 : ℝ), ∃ c > (0 : ℝ), ∃ B : ℝ → ℝ, Measurable B ∧
      Tendsto (fun t ↦ B t / A t) atTop (𝓝 (1 / (1 - ρ))) ∧
      ∀ t ≥ T, IntegrableOn (fun s ↦ B s / s) (Ioc T t) ∧
        F t = c * t ^ α * (1 - B t) * Real.exp (∫ s in Ioc T t, B s / s) := by sorry

/-- The strict upper inverse on a prescribed half-line. -/
def upperInv (a : ℝ) (F : ℝ → ℝ) (y : ℝ) : ℝ := sInf {t : ℝ | a ≤ t ∧ y < F t}

/-- The weak lower inverse on the same half-line. -/
def lowerInv (a : ℝ) (F : ℝ → ℝ) (y : ℝ) : ℝ := sInf {t : ℝ | a ≤ t ∧ y ≤ F t}

/-- 4.1 Both generalized inverses, even at jumps and flat portions. -/
theorem inverse {a : ℝ} (hf : Second α ρ F A) (ha : 0 < α) (hmono : MonotoneOn F (Ici a))
    {G : ℝ → ℝ} (hg : G = upperInv a F ∨ G = lowerInv a F) :
    Tendsto G atTop atTop ∧
    Tendsto (fun y ↦ (F (G y) / y - 1) / A (G y)) atTop (𝓝 0) ∧
    Second (1/α) (ρ/α) G (fun y ↦ - A (G y) / α ^ (2 : ℕ)) := by sorry

end TauCetiRoadmap.SecondOrderRegularVariation
