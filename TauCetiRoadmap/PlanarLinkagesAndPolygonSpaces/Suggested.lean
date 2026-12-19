import Mathlib
import TauCeti.Geometry.Manifold.RegularValue

/-!
# Planar linkages and polygon spaces: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; the statements below are suggested
forms of its targets, not an exhaustive checklist. Every theorem is `sorry`; every definition has a
real body.

A closed planar polygon with side lengths `ℓ : ι → ℝ` is recorded by the directions of its sides,
unit complex numbers `u i : Circle` with `∑ i, ℓ i * u i = 0`. The headlines are the reach of a
planar arm (`range_sum_mul_circle`), generic smoothness of the space of closed polygons
(`isRegularValue_closureMap_iff`), Grashof's theorem (`fullTurn_iff_grashof`), the number of
components of the space of quadrilaterals (`card_connectedComponents_quadrilaterals`), and the
Peaucellier and Hart linkages as exact straight-line mechanisms (`peaucellierTrace_eq`,
`hartTrace_eq`).

That the closed polygons form a smooth manifold of dimension `n - 2` for generic lengths is one
application of `TauCeti.isManifold_regularLevel` to `isRegularValue_closureMap_iff`, and is not
stated separately.
-/

noncomputable section

open Finset
open scoped Manifold RealInnerProductSpace

namespace TauCetiRoadmap.PlanarLinkagesAndPolygonSpaces

/-! ## Layer 1: arms, closed polygons and their regular points -/

section Polygons

variable {ι : Type*} [Fintype ι]

/-- 1.0 The closed polygons with side lengths `ℓ`: families of side directions `u i` on the unit
circle with `∑ i, ℓ i * u i = 0`. -/
def closedPolygons (ℓ : ι → ℝ) : Set (ι → Circle) :=
  {u | ∑ i, (ℓ i : ℂ) * (u i : ℂ) = 0}

/-- 1.0 A length vector is generic when no subset `J` of the sides is median, that is, when
`∑ i ∈ J, ℓ i ≠ ∑ i ∉ J, ℓ i` for every `J`. -/
def IsGeneric [DecidableEq ι] (ℓ : ι → ℝ) : Prop :=
  ∀ J : Finset ι, ∑ i ∈ J, ℓ i ≠ ∑ i ∈ Jᶜ, ℓ i

/-- 1.1 The reach of a planar arm. For lengths `ℓ i ≥ 0`, the endpoints `∑ i, ℓ i * u i` of the
arm with side directions `u i` fill the closed annulus of outer radius `∑ ℓ` and inner radius
`max (0, 2 ℓ_k - ∑ ℓ)` over `k`. -/
theorem range_sum_mul_circle (ℓ : ι → ℝ) (hℓ : ∀ i, 0 ≤ ℓ i) :
    Set.range (fun u : ι → Circle ↦ ∑ i, (ℓ i : ℂ) * (u i : ℂ)) =
      {z | ‖z‖ ≤ ∑ i, ℓ i ∧ ∀ k, 2 * ℓ k - ∑ i, ℓ i ≤ ‖z‖} := by
  sorry

/-- 1.2 The closure map on `ι → ℂ`: the defects `‖z i‖² - 1` of the side directions together with
the closing vector `∑ i, ℓ i * z i`. Its zero set is the set of closed polygons. -/
def closureMap (ℓ : ι → ℝ) (z : ι → ℂ) : (ι → ℝ) × ℂ :=
  (fun i ↦ ‖z i‖ ^ 2 - 1, ∑ i, (ℓ i : ℂ) * z i)

/-- 1.2 Generic smoothness. `0` is a regular value of the closure map if and only if the length
vector is generic. -/
theorem isRegularValue_closureMap_iff [DecidableEq ι] (ℓ : ι → ℝ) :
    TauCeti.IsRegularValue 𝓘(ℝ, ι → ℂ) 𝓘(ℝ, (ι → ℝ) × ℂ) (closureMap ℓ) 0 ↔ IsGeneric ℓ := by
  sorry

end Polygons

section Flexes

variable {ι : Type*}

/-- 1.3 The infinitesimal flexes of a framework in the plane with points `p` and bars `bar`:
the velocity fields `u` with `(u i - u j) · (p i - p j) = 0` for every bar `i j`.
(copied verbatim from SwitchingGamesForestCountsAndBracedGrids 4.0) -/
def infFlexes (p : ι → ℝ × ℝ) (bar : ι → ι → Prop) : Submodule ℝ (ι → ℝ × ℝ) where
  carrier := {u | ∀ i j, bar i j →
    ((u i).1 - (u j).1) * ((p i).1 - (p j).1) + ((u i).2 - (u j).2) * ((p i).2 - (p j).2) = 0}
  zero_mem' := by intro i j _; simp
  add_mem' := by
    intro u w hu hw i j h
    simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add]
    linear_combination hu i j h + hw i j h
  smul_mem' := by
    intro c u hu i j h
    simp only [Pi.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    linear_combination c * hu i j h

end Flexes

/-- 1.3 The bars of the `n`-gon: vertex `i` is joined to vertex `i + 1`, indices mod `n`. -/
def cycleBar (n : ℕ) [NeZero n] (i j : Fin n) : Prop :=
  j = i + 1

/-- 1.3 A closed polygon with nonzero sides, as a bar framework, has an `n`-dimensional space of
infinitesimal flexes, or `n + 1`-dimensional when its vertices are collinear. -/
theorem finrank_infFlexes_cycleBar {n : ℕ} [NeZero n] (p : Fin n → ℝ × ℝ)
    (hp : ∀ i, p (i + 1) ≠ p i) :
    (Collinear ℝ (Set.range p) → Module.finrank ℝ (infFlexes p (cycleBar n)) = n + 1) ∧
      (¬ Collinear ℝ (Set.range p) → Module.finrank ℝ (infFlexes p (cycleBar n)) = n) := by
  sorry

/-! ## Layer 2: quadrilaterals -/

section Quadrilaterals

variable {ι : Type*} [Fintype ι]

/-- 2.0 Sides `i` and `j` turn fully relative to each other when every relative direction
`θ = u j / u i` is attained by some closed polygon. -/
def FullTurn (ℓ : ι → ℝ) (i j : ι) : Prop :=
  ∀ θ : Circle, ∃ u ∈ closedPolygons ℓ, u j = θ * u i

/-- 2.1 Grashof's theorem. For a quadrilateral with lengths `ℓ k ≥ 0`, shortest length `s` and
longest length `l`, two distinct sides turn fully relative to each other if and only if one of
them is a shortest side and `s + l` is at most the sum of the other two lengths. -/
theorem fullTurn_iff_grashof (ℓ : Fin 4 → ℝ) (hℓ : ∀ k, 0 ≤ ℓ k) {i j : Fin 4} (hij : i ≠ j) :
    FullTurn ℓ i j ↔
      min (ℓ i) (ℓ j) = univ.inf' univ_nonempty ℓ ∧
        2 * (univ.inf' univ_nonempty ℓ + univ.sup' univ_nonempty ℓ) ≤ ∑ k, ℓ k := by
  sorry

/-- 2.2 The components of the space of closed quadrilaterals with positive side lengths: none if
some side is longer than the other three together, two if `2 (s + l) < ∑ ℓ` (strict Grashof),
and one otherwise. -/
theorem card_connectedComponents_quadrilaterals (ℓ : Fin 4 → ℝ) (hℓ : ∀ k, 0 < ℓ k) :
    Nat.card (ConnectedComponents (closedPolygons ℓ)) =
      if ∃ k, ∑ i, ℓ i < 2 * ℓ k then 0
      else if 2 * (univ.inf' univ_nonempty ℓ + univ.sup' univ_nonempty ℓ) < ∑ i, ℓ i then 2
      else 1 := by
  sorry

end Quadrilaterals

/-! ## Layer 3: inversors and exact straight-line motion -/

section Inversors

variable {V Pt : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [MetricSpace Pt]
  [NormedAddTorsor V Pt]

/-- 3.0 A Peaucellier cell: two arms of length `b` from the pivot `O` to `A` and `B`, and a
rhombus `A P B Q` of side `a` with distinct vertices `A ≠ B` and common midpoint of its
diagonals `A B` and `P Q`. -/
structure IsPeaucellierCell (a b : ℝ) (O A B P Q : Pt) : Prop where
  dist_OA : dist O A = b
  dist_OB : dist O B = b
  dist_AP : dist A P = a
  dist_PB : dist P B = a
  dist_BQ : dist B Q = a
  dist_QA : dist Q A = a
  ne : A ≠ B
  midpoint_eq : midpoint ℝ A B = midpoint ℝ P Q

/-- 3.0 An antiparallelogram with sides `a = AB = CD` and `b = BC = DA`: a quadrilateral with
equal opposite sides that is not a parallelogram. -/
structure IsAntiparallelogram (a b : ℝ) (A B C D : Pt) : Prop where
  dist_AB : dist A B = a
  dist_BC : dist B C = b
  dist_CD : dist C D = a
  dist_DA : dist D A = b
  not_parallelogram : midpoint ℝ A C ≠ midpoint ℝ B D

/-- 3.2 The positions of the pen `Q` of the Peaucellier–Lipkin linkage with fixed pivots `O`
and `X`: `Q` is the free vertex of a Peaucellier cell pivoted at `O` whose vertex `P` is held by
the crank `X P` of length `dist X O`. -/
def peaucellierTrace (a b : ℝ) (O X : Pt) : Set Pt :=
  {Q | ∃ A B P, IsPeaucellierCell a b O A B P Q ∧ dist X P = dist X O}

/-- 3.4 The positions of the pen of Hart's linkage with fixed pivots `O` and `X`: the point
dividing `C B` in the ratio `t` on an antiparallelogram `A B C D` whose point dividing `A B` in
the ratio `t` is `O`, and whose point dividing `A D` in the ratio `t` is held by the crank. -/
def hartTrace (a b t : ℝ) (O X : Pt) : Set Pt :=
  {Q | ∃ A B C D, IsAntiparallelogram a b A B C D ∧ AffineMap.lineMap A B t = O ∧
    AffineMap.lineMap C B t = Q ∧ dist X (AffineMap.lineMap A D t) = dist X O}

variable [Fact (Module.finrank ℝ V = 2)]

/-- 3.1 Peaucellier's cell is an inversor: in the plane, with `a < b`, the vertex `Q` is the
image of `P` under the inversion in the circle about `O` of radius `R`, `R² = b² - a²`. -/
theorem IsPeaucellierCell.eq_inversion {a b R : ℝ} {O A B P Q : Pt}
    (h : IsPeaucellierCell a b O A B P Q) (hab : a < b) (hR : R ^ 2 = b ^ 2 - a ^ 2) :
    Q = EuclideanGeometry.inversion O R P := by
  sorry

/-- 3.2 The Peaucellier–Lipkin linkage draws exact straight lines: with `a < b`, its pen traces
exactly the points `Q` of the line `2 ⟪Q - O, X - O⟫ = b² - a²` with `b - a < dist O Q < b + a`
(one open segment, two, or none). -/
theorem peaucellierTrace_eq {a b : ℝ} (hab : a < b) (O X : Pt) :
    peaucellierTrace a b O X =
      {Q | 2 * ⟪Q -ᵥ O, X -ᵥ O⟫ = b ^ 2 - a ^ 2 ∧ b - a < dist O Q ∧ dist O Q < b + a} := by
  sorry

/-- 3.3 Hart's inversor: in the plane, for an antiparallelogram `A B C D` and any real `t`, the
points `O`, `P`, `Q` dividing `A B`, `A D` and `C B` in the ratio `t` are collinear, and
`⟪P - O, Q - O⟫ = t (1 - t) (b² - a²)`. -/
theorem IsAntiparallelogram.hart {a b t : ℝ} {A B C D : Pt} (h : IsAntiparallelogram a b A B C D) :
    Collinear ℝ {AffineMap.lineMap A B t, AffineMap.lineMap A D t, AffineMap.lineMap C B t} ∧
      ⟪AffineMap.lineMap A D t -ᵥ AffineMap.lineMap A B t,
          AffineMap.lineMap C B t -ᵥ AffineMap.lineMap A B t⟫ = t * (1 - t) * (b ^ 2 - a ^ 2) := by
  sorry

/-- 3.4 Hart's linkage draws exact straight lines: for `a ≠ b`, `t ≠ 0`, `t ≠ 1`, its pen
traces exactly the points `Q` of the line `2 ⟪Q - O, X - O⟫ = t (1 - t) (b² - a²)` with
`|1 - t| |a - b| < dist O Q < |1 - t| (a + b)`. -/
theorem hartTrace_eq {a b t : ℝ} (hab : a ≠ b) (ht₀ : t ≠ 0) (ht₁ : t ≠ 1) (O X : Pt) :
    hartTrace a b t O X =
      {Q | 2 * ⟪Q -ᵥ O, X -ᵥ O⟫ = t * (1 - t) * (b ^ 2 - a ^ 2) ∧
        |1 - t| * |a - b| < dist O Q ∧ dist O Q < |1 - t| * (a + b)} := by
  sorry

end Inversors

end TauCetiRoadmap.PlanarLinkagesAndPolygonSpaces
