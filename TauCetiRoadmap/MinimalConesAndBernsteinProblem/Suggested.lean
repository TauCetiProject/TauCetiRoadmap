module

public import Mathlib
public import TauCeti.Analysis.BoundedVariation.Perimeter

/-!
# Minimal cones and the Bernstein problem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

The perimeter is Tau Ceti's `TauCeti.perimeter volume U F`, the Laplacian is Mathlib's
`Laplacian.laplacian` (the instance `InnerProductSpace.instLaplacian`) and the gradient is
Mathlib's `gradient`. The boundary `∂F` of a measurable set, in the sense of the README's
Conventions, is `measureBoundary F`.
-/

@[expose] public section

namespace TauCetiRoadmap.MinimalConesAndBernsteinProblem

open MeasureTheory TopologicalSpace Set Module
open scoped RealInnerProductSpace ContDiff

/-! ## Layer 1: local perimeter minimizers -/

section Sets

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- The boundary of a measurable set modulo null sets: the points every neighbourhood of which
meets both the set and its complement in positive Lebesgue measure. -/
noncomputable def measureBoundary (F : Set E) : Set E :=
  (volume.restrict F).support ∩ (volume.restrict Fᶜ).support

/-- README 1.1. `F` is locally perimeter minimizing in the open set `Ω`: it is Lebesgue
measurable, has locally finite perimeter in `Ω`, and no Lebesgue measurable set that differs from
it inside a compact subset `K` of an open `U ⊆ Ω` has smaller perimeter in `U`. -/
structure IsLocalPerimeterMinimizer (Ω : Opens E) (F : Set E) : Prop where
  nullMeasurableSet : NullMeasurableSet F volume
  locallyFinite : ∀ K : Set E, IsCompact K → K ⊆ (Ω : Set E) →
    ∃ U : Opens E, K ⊆ (U : Set E) ∧ U ≤ Ω ∧ TauCeti.perimeter volume U F ≠ ⊤
  perimeter_le : ∀ U : Opens E, U ≤ Ω → ∀ K F' : Set E, IsCompact K → K ⊆ (U : Set E) →
    NullMeasurableSet F' volume → symmDiff F' F ⊆ K →
    TauCeti.perimeter volume U F ≤ TauCeti.perimeter volume U F'

/-- `F` equals a half-space `{x | ⟪x, ν⟫ < c}`, `‖ν‖ = 1`, almost everywhere. -/
def IsHalfSpace (F : Set E) : Prop :=
  ∃ (ν : E) (c : ℝ), ‖ν‖ = 1 ∧ F =ᵐ[volume] {x | inner ℝ x ν < c}

/-- README 4.1. `F` is monotone in the direction `e`: its translates by positive multiples of `e`
are contained in it up to null sets. -/
def IsMonotoneIn (e : E) (F : Set E) : Prop :=
  ∀ t : ℝ, 0 < t → volume (((fun x => x + t • e) '' F) \ F) = 0

/-- README 1.1. Half-spaces are locally perimeter minimizing. -/
theorem isLocalPerimeterMinimizer_halfSpace (ν : E) (hν : ‖ν‖ = 1) (c : ℝ) :
    IsLocalPerimeterMinimizer (⊤ : Opens E) {x | inner ℝ x ν < c} := by
  sorry

/-- README 1.2, the volume density estimate at a boundary point. -/
theorem IsLocalPerimeterMinimizer.le_volume_inter_ball (hn : 2 ≤ finrank ℝ E) {Ω : Opens E}
    {F : Set E} (hF : IsLocalPerimeterMinimizer Ω F) {x : E} (hx : x ∈ measureBoundary F) {r : ℝ}
    (hr : 0 < r) (hball : Metric.closedBall x r ⊆ (Ω : Set E)) :
    volume (Metric.ball x r) ≤ 2 ^ finrank ℝ E * volume (F ∩ Metric.ball x r) := by
  sorry

/-- README 1.3. An `L¹_loc` limit of locally perimeter-minimizing sets is locally perimeter
minimizing. -/
theorem IsLocalPerimeterMinimizer.of_tendsto {Ω : Opens E} {F : ℕ → Set E} {F₀ : Set E}
    (hF : ∀ k, IsLocalPerimeterMinimizer Ω (F k)) (hF₀ : NullMeasurableSet F₀ volume)
    (hlim : ∀ K : Set E, IsCompact K → K ⊆ (Ω : Set E) →
      Filter.Tendsto (fun k => volume (symmDiff (F k) F₀ ∩ K)) Filter.atTop (nhds 0)) :
    IsLocalPerimeterMinimizer Ω F₀ := by
  sorry

/-- README 2.5. In dimension at most seven a nontrivial entire local perimeter minimizer is a
half-space. -/
theorem IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_finrank_le_seven (hn : finrank ℝ E ≤ 7)
    {F : Set E} (hF : IsLocalPerimeterMinimizer (⊤ : Opens E) F)
    (hne : (measureBoundary F).Nonempty) : IsHalfSpace F := by
  sorry

/-- README 4.3 (De Giorgi). In dimension at most eight a nontrivial entire local perimeter
minimizer that is monotone in some direction is a half-space. -/
theorem IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_monotone (hn : finrank ℝ E ≤ 8)
    {F : Set E} (hF : IsLocalPerimeterMinimizer (⊤ : Opens E) F)
    (hne : (measureBoundary F).Nonempty) {e : E} (he : ‖e‖ = 1) (hmono : IsMonotoneIn e F) :
    IsHalfSpace F := by
  sorry

end Sets

/-! ## Layers 3 to 5: the minimal surface equation -/

section Graphs

variable {G : Type*} [NormedAddCommGroup G] [InnerProductSpace ℝ G] [FiniteDimensional ℝ G]

/-- The minimal surface equation at a point, `(1 + ‖∇u‖²) Δu − D²u(∇u, ∇u) = 0`. -/
def MinimalSurfaceEquationAt (u : G → ℝ) (x : G) : Prop :=
  (1 + ‖gradient u x‖ ^ 2) * Laplacian.laplacian u x
    - iteratedFDeriv ℝ 2 u x ![gradient u x, gradient u x] = 0

/-- The subgraph `{(x, t) | t < u x}` in the orthogonal sum `G ⊕ ℝ`. -/
def subgraph (u : G → ℝ) : Set (WithLp 2 (G × ℝ)) :=
  {p | p.snd < u p.fst}

/-- README 3.1. The subgraph of an entire `C²` solution is locally perimeter minimizing. -/
theorem isLocalPerimeterMinimizer_subgraph [MeasurableSpace G] [BorelSpace G] {u : G → ℝ}
    (hu : ContDiff ℝ 2 u) (h : ∀ x, MinimalSurfaceEquationAt u x) :
    IsLocalPerimeterMinimizer (⊤ : Opens (WithLp 2 (G × ℝ))) (subgraph u) := by
  sorry

/-- README 3.2 (Bombieri–De Giorgi–Miranda). The interior gradient estimate, with constants
depending on the dimension only. -/
theorem norm_gradient_le_of_minimalSurfaceEquation (m : ℕ) :
    ∃ C₁ C₂ : ℝ, ∀ (u : EuclideanSpace ℝ (Fin m) → ℝ) (x₀ : EuclideanSpace ℝ (Fin m)) (R M : ℝ),
      0 < R → ContDiffOn ℝ 2 u (Metric.ball x₀ R) →
      (∀ x ∈ Metric.ball x₀ R, MinimalSurfaceEquationAt u x) →
      (∀ x ∈ Metric.ball x₀ R, u x ≤ M) →
      ‖gradient u x₀‖ ≤ C₁ * Real.exp (C₂ * (M - u x₀) / R) := by
  sorry

/-- README 3.3. An entire solution bounded above by a linear function of the norm is affine. -/
theorem exists_affine_of_minimalSurfaceEquation_of_le {u : G → ℝ} (hu : ContDiff ℝ 2 u)
    (h : ∀ x, MinimalSurfaceEquationAt u x) {C : ℝ} (hC : ∀ x, u x ≤ C * (1 + ‖x‖)) :
    ∃ (a : G) (b : ℝ), ∀ x, u x = inner ℝ a x + b := by
  sorry

/-- README 4.4, **Bernstein's theorem**: an entire `C²` solution of the minimal surface equation
on a space of dimension at most seven is affine. -/
theorem exists_affine_of_minimalSurfaceEquation_of_finrank_le_seven (hm : finrank ℝ G ≤ 7)
    {u : G → ℝ} (hu : ContDiff ℝ 2 u) (h : ∀ x, MinimalSurfaceEquationAt u x) :
    ∃ (a : G) (b : ℝ), ∀ x, u x = inner ℝ a x + b := by
  sorry

/-- README 4.4 on coordinates, with the equation written out. -/
theorem exists_affine_of_minimalSurfaceEquation_euclideanSpace {m : ℕ} (hm : m ≤ 7)
    {u : EuclideanSpace ℝ (Fin m) → ℝ} (hu : ContDiff ℝ 2 u)
    (h : ∀ x, (1 + ‖gradient u x‖ ^ 2) * Laplacian.laplacian u x
      - iteratedFDeriv ℝ 2 u x ![gradient u x, gradient u x] = 0) :
    ∃ (a : EuclideanSpace ℝ (Fin m)) (b : ℝ), ∀ x, u x = inner ℝ a x + b := by
  sorry

/-- README 5.3 (Bombieri–De Giorgi–Giusti). A smooth entire solution on `ℝ⁴ × ℝ⁴` that is
positive where `|x| < |y|`, negative where `|y| < |x|`, and of at most cubic growth. -/
theorem exists_minimalSurfaceEquation_simons :
    ∃ F : EuclideanSpace ℝ (Fin (4 + 4)) → ℝ, ContDiff ℝ ∞ F ∧
      (∀ z, MinimalSurfaceEquationAt F z) ∧
      (∀ z, ∑ i : Fin 4, z (Fin.castAdd 4 i) ^ 2 < ∑ i : Fin 4, z (Fin.natAdd 4 i) ^ 2 →
        0 < F z) ∧
      (∀ z, ∑ i : Fin 4, z (Fin.natAdd 4 i) ^ 2 < ∑ i : Fin 4, z (Fin.castAdd 4 i) ^ 2 →
        F z < 0) ∧
      ∃ C : ℝ, ∀ z, |F z| ≤ C * (‖z‖ ^ 2 + ‖z‖ ^ 3) := by
  sorry

/-- README 5.4. In every dimension at least eight there is a smooth entire solution of the
minimal surface equation that is not affine. -/
theorem exists_minimalSurfaceEquation_not_affine {m : ℕ} (hm : 8 ≤ m) :
    ∃ u : EuclideanSpace ℝ (Fin m) → ℝ, ContDiff ℝ ∞ u ∧
      (∀ x, MinimalSurfaceEquationAt u x) ∧
      ¬ ∃ (a : EuclideanSpace ℝ (Fin m)) (b : ℝ), ∀ x, u x = inner ℝ a x + b := by
  sorry

end Graphs

end TauCetiRoadmap.MinimalConesAndBernsteinProblem
