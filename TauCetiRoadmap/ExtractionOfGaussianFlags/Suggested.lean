module

public import Mathlib.Probability.Distributions.Gaussian.Real

/-!
# Extraction of Gaussian flags: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states, against the pinned
Mathlib and Tau Ceti and each with `sorry`, the roadmap's headline theorems that are statable at
the pins, together with the two definitions they need.

The headline theorems of the roadmap are these three.

* *The extraction theorem for Gaussian flags* (README 2.8): if an object `O` of a length category
  at a scale `G` has no port (dimension one, `id + id` injective, and a clock at `G` of size
  equivalent to `v(ledgerD)` at which no net of the port's sizes expands on `O`) and is equipped
  for a recipient `P` on a length category at a scale `H` (vertical arrows at the control scale
  `ledgerD` into every power of `O` over a type small at `ledgerD` and `G`, from objects depth
  complete at `iterCap`, all of whose windows satisfy `P`), then `Output(P)`: for every index set
  of accuracy-moderate size and every menu of accuracy-moderate log-size, some object of positive
  dimension with a predicate `ok` satisfying `P` carries a ray certificate at `accuracy`, of radius
  `certRadius`, all of whose cuts are `ok`.
* *The stackable test* (README 2.9(e), proved in 3.14(e)): for every scale `G ≥ receipt`, every
  length category `C` at `G` and every concert `p`, some template for `C` reads `p`.
* *The Gaussian hinge moments* (README 1.2): the hinge moments of order one and two of the
  standard Gaussian are nonnegative, ordered and bounded by `|σ| + |a|`, 1-Lipschitz, positively
  homogeneous and at most `exp(a + σ²)`; their values at `a = 0`; and the scaled exponential bound
  that, transferred to the hyperreals, makes `tail(σ, −a)/b` infinitesimal when `σ/b` is finite and
  `a/b` positive and infinite (README 1.2(c)).

Not statable at the pins: the extraction theorem and the stackable test, and with them every
statement of Layers 1–3 of the README other than the real clauses of 1.2(d). Their carriers are
the hyperfinite universe of the HyperfiniteLengthCategories family: internal types, transfer,
testable types and legal families; scales, the residue field `R_G` of a scale and its residue
averages; length categories at a scale, with the modular lattice of subobjects of an object and its
`R_G`-valued dimension; flags of an object, their distance and their hinge statistics; and the
sectors, arenas, lanes and menus built on them. Neither Mathlib nor Tau Ceti has these at the
pins (Mathlib's `Hyperreal`, an ultrapower of `ℝ`, has no internal types, scales, residue fields
at a scale, length categories or flags), and vertical arrows, recipients, ray certificates,
templates and concerts are defined from them. The hyperreal clauses of 1.2 (the transfers `howe`,
`htail` to `ℝˢ` and their residues at a scale, 1.2(a)–(c)) need the same carriers; their real form,
1.2(d), is stated below, on Mathlib's `ProbabilityTheory.gaussianReal`.
-/

@[expose] public section

noncomputable section

open MeasureTheory ProbabilityTheory

namespace TauCetiRoadmap.ExtractionOfGaussianFlags

/-! ## Layer 1: Gaussian hinge moments (README 1.2) -/

/-- README 1.2: the hinge moment of order one of the standard Gaussian `γ = N(0, 1)`,
`owe(σ, a) = ∫ max(σx + a, 0) dγ(x)`. -/
def gaussOwe (σ a : ℝ) : ℝ :=
  ∫ x, max (σ * x + a) 0 ∂gaussianReal 0 1

/-- README 1.2: the hinge moment of order two of the standard Gaussian, taken as a norm,
`tail(σ, a) = (∫ max(σx + a, 0)² dγ(x))^(1/2)`. -/
def gaussTail (σ a : ℝ) : ℝ :=
  Real.sqrt (∫ x, max (σ * x + a) 0 ^ 2 ∂gaussianReal 0 1)

/-- README 1.2(d), the real form of the bounds of 1.2(a):
`0 ≤ owe(σ, a) ≤ tail(σ, a) ≤ |σ| + |a|` for all real `σ, a`. This is StandardDistributions §1.13
(hinge moments of a real random variable) for the standard Gaussian, `h_1 = owe` and `h_2 = tail`. -/
theorem gaussHinge_bounds (σ a : ℝ) :
    0 ≤ gaussOwe σ a ∧ gaussOwe σ a ≤ gaussTail σ a ∧ gaussTail σ a ≤ |σ| + |a| := by
  sorry

/-- README 1.2(d), the real form of the Lipschitz estimate of 1.2(a): `tail` and `owe` are
1-Lipschitz for the distance `|σ − τ| + |a − b|`. This is StandardDistributions §1.13 for the
standard Gaussian, `h_1 = owe` and `h_2 = tail`. -/
theorem gaussHinge_lipschitz (σ a τ b : ℝ) :
    |gaussTail σ a - gaussTail τ b| ≤ |σ - τ| + |a - b| ∧
      |gaussOwe σ a - gaussOwe τ b| ≤ |σ - τ| + |a - b| := by
  sorry

/-- README 1.2(d), the real form of the homogeneity of 1.2(a): `tail(tσ, ta) = t·tail(σ, a)` and
`owe(tσ, ta) = t·owe(σ, a)` for `t ≥ 0`. This is StandardDistributions §1.13 for the standard
Gaussian, `h_1 = owe` and `h_2 = tail`. -/
theorem gaussHinge_homogeneous {t : ℝ} (ht : 0 ≤ t) (σ a : ℝ) :
    gaussTail (t * σ) (t * a) = t * gaussTail σ a ∧
      gaussOwe (t * σ) (t * a) = t * gaussOwe σ a := by
  sorry

/-- README 1.2(d), the real form of the exponential bound of 1.2(a):
`tail(σ, a) ≤ exp(a + σ²)`. This is StandardDistributions §1.13 for the standard Gaussian,
`h_2 = tail`. -/
theorem gaussTail_le_exp (σ a : ℝ) : gaussTail σ a ≤ Real.exp (a + σ ^ 2) := by
  sorry

/-- README 1.2(d), the values at `a = 0`: `owe(σ, 0) = |σ|/√(2π)` and `tail(σ, 0)² = σ²/2`. -/
theorem gaussHinge_zero_right (σ : ℝ) :
    gaussOwe σ 0 = |σ| / Real.sqrt (2 * Real.pi) ∧ gaussTail σ 0 ^ 2 = σ ^ 2 / 2 := by
  sorry

/-- README 1.2(d), the scaled exponential bound: for `b > 0` and every real `a`,
`tail(σ, −a) ≤ b·exp(−a/b + (σ/b)²)`, from `gaussHinge_homogeneous` at `t = 1/b` and
`gaussTail_le_exp`. Transferred to the hyperreals, it makes `tail(σ, −a)/b`
infinitesimal when `σ/b` is finite and `a/b` positive and infinite (README 1.2(c)). -/
theorem gaussTail_neg_le {b : ℝ} (hb : 0 < b) (σ a : ℝ) :
    gaussTail σ (-a) ≤ b * Real.exp (-a / b + (σ / b) ^ 2) := by
  sorry

end TauCetiRoadmap.ExtractionOfGaussianFlags
