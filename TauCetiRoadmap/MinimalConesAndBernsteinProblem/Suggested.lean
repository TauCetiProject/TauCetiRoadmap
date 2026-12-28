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
Conventions, is `measureBoundary F`. A point of `∂F` is regular when `∂F` is, near it, the graph
of a `C¹` function over a hyperplane (`IsRegularBoundaryPoint`), and the singular set of a
minimizer in `Ω` is the set of points of `∂F ∩ Ω` that are not regular.
-/

@[expose] public section

namespace TauCetiRoadmap.MinimalConesAndBernsteinProblem

open MeasureTheory TopologicalSpace Set Module
open scoped RealInnerProductSpace ContDiff

/-! ## Layer 1: local perimeter minimizers -/

section Layer1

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

/-- README 1.3. Let `Ω'_k` and `Ω` be open, with every compact subset of `Ω` contained in `Ω'_k`
for all large `k`, and let `F_k` be locally perimeter minimizing in `Ω'_k`. An `L¹_loc(Ω)` limit
of the `F_k` is locally perimeter minimizing in `Ω`. Blow-ups `(F − x)/r_k` are the case
`Ω'_k = (Ω − x)/r_k`, which exhausts `E`. -/
theorem IsLocalPerimeterMinimizer.of_tendsto {Ω : Opens E} {Ω' : ℕ → Opens E} {F : ℕ → Set E}
    {F₀ : Set E}
    (hΩ : ∀ K : Set E, IsCompact K → K ⊆ (Ω : Set E) →
      ∀ᶠ k in Filter.atTop, K ⊆ (Ω' k : Set E))
    (hF : ∀ k, IsLocalPerimeterMinimizer (Ω' k) (F k)) (hF₀ : NullMeasurableSet F₀ volume)
    (hlim : ∀ K : Set E, IsCompact K → K ⊆ (Ω : Set E) →
      Filter.Tendsto (fun k => volume (symmDiff (F k) F₀ ∩ K)) Filter.atTop (nhds 0)) :
    IsLocalPerimeterMinimizer Ω F₀ := by
  sorry

end Layer1

/-! ## Layer 2: minimizing cones and the singular set -/

section Layer2

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- README 2.2. `x` is a regular point of `∂F`: it lies on `∂F`, and for some `r > 0`, some unit
vector `ν` and some `C¹` function `φ`, the points of `∂F` in `B_r(x)` are the points `y` of
`B_r(x)` with `⟪y, ν⟫ = φ (y − ⟪y, ν⟫ ν)`, so that `∂F` is, near `x`, the graph of a `C¹` function
over the hyperplane `νᗮ`. -/
def IsRegularBoundaryPoint (F : Set E) (x : E) : Prop :=
  x ∈ measureBoundary F ∧ ∃ r > 0, ∃ ν : E, ‖ν‖ = 1 ∧ ∃ φ : E → ℝ, ContDiff ℝ 1 φ ∧
    measureBoundary F ∩ Metric.ball x r =
      {y ∈ Metric.ball x r | inner ℝ y ν = φ (y - inner ℝ y ν • ν)}

/-- README 2.4, **Federer's theorem**: the singular set of a local perimeter minimizer in `Ω`,
the points of `∂F ∩ Ω` that are not regular, has `s`-dimensional Hausdorff measure zero for every
real `s > n − 8`. For `n ≤ 7` the exponent `s = 0` is allowed, and `μH[0]` is the counting
measure, so the singular set is empty there. -/
theorem IsLocalPerimeterMinimizer.hausdorffMeasure_sing_eq_zero {Ω : Opens E} {F : Set E}
    (hF : IsLocalPerimeterMinimizer Ω F) {s : ℝ} (hs : (finrank ℝ E : ℝ) - 8 < s) :
    μH[s] {x ∈ measureBoundary F ∩ (Ω : Set E) | ¬ IsRegularBoundaryPoint F x} = 0 := by
  sorry

/-- README 2.4. In dimension eight the singular set of a local perimeter minimizer in `Ω` has no
accumulation point in `Ω`: it meets every compact subset of `Ω` in a finite set. -/
theorem IsLocalPerimeterMinimizer.finite_sing_inter_of_finrank_eq_eight (hn : finrank ℝ E = 8)
    {Ω : Opens E} {F : Set E} (hF : IsLocalPerimeterMinimizer Ω F) {K : Set E}
    (hK : IsCompact K) (hKΩ : K ⊆ (Ω : Set E)) :
    ({x ∈ measureBoundary F ∩ (Ω : Set E) | ¬ IsRegularBoundaryPoint F x} ∩ K).Finite := by
  sorry

/-- README 2.5. In dimension at most seven a nontrivial entire local perimeter minimizer is a
half-space. -/
theorem IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_finrank_le_seven (hn : finrank ℝ E ≤ 7)
    {F : Set E} (hF : IsLocalPerimeterMinimizer (⊤ : Opens E) F)
    (hne : (measureBoundary F).Nonempty) : IsHalfSpace F := by
  sorry

end Layer2

/-! ## Layer 3: the minimal surface equation on a Euclidean space -/

section Layer3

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

end Layer3

/-! ## Layer 4: monotone minimizers and Bernstein's theorem -/

section Layer4

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]

/-- README 4.1. `F` is monotone in the direction `e`: its translates by positive multiples of `e`
are contained in it up to null sets. -/
def IsMonotoneIn (e : E) (F : Set E) : Prop :=
  ∀ t : ℝ, 0 < t → volume (((fun x => x + t • e) '' F) \ F) = 0

/-- README 4.3 (De Giorgi). In dimension at most eight a nontrivial entire local perimeter
minimizer that is monotone in some direction is a half-space. -/
theorem IsLocalPerimeterMinimizer.ae_eq_halfSpace_of_monotone (hn : finrank ℝ E ≤ 8)
    {F : Set E} (hF : IsLocalPerimeterMinimizer (⊤ : Opens E) F)
    (hne : (measureBoundary F).Nonempty) {e : E} (he : ‖e‖ = 1) (hmono : IsMonotoneIn e F) :
    IsHalfSpace F := by
  sorry

variable {G : Type*} [NormedAddCommGroup G] [InnerProductSpace ℝ G] [FiniteDimensional ℝ G]

/-- README 4.4, **Bernstein's theorem**: an entire `C²` solution of the minimal surface equation
on a space of dimension at most seven is affine. -/
theorem exists_affine_of_minimalSurfaceEquation_of_finrank_le_seven (hm : finrank ℝ G ≤ 7)
    {u : G → ℝ} (hu : ContDiff ℝ 2 u) (h : ∀ x, MinimalSurfaceEquationAt u x) :
    ∃ (a : G) (b : ℝ), ∀ x, u x = inner ℝ a x + b := by
  sorry

end Layer4

/-! ## Layer 5: the Bombieri–De Giorgi–Giusti graph -/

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

end TauCetiRoadmap.MinimalConesAndBernsteinProblem
