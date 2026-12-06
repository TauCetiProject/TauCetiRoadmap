import Mathlib

/-!
# Bodies of constant width: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib, with the few definitions they need, every theorem with `sorry` and
every definition with a real body.

`E` is a real inner product space. The support function and the width are those of
MeanWidthAndCauchyFormulas §§1.1–1.2 (copied verbatim below, with the support function of
ConvexAnalysisAndDuality §2.1 they are built on): `h_K(u)` is the `EReal.toReal` of
`⨆ x ∈ K, ⟪x, u⟫`, so it is `0` for the empty set, and `w_K(u) = h_K(u) + h_K(-u)`. A set has
constant width `w` when its width is `w` in every unit direction; the statements assume the set
nonempty and compact (and convex where it matters). Layer 2 works in the complex plane `ℂ` with
its real inner product and Lebesgue measure `volume`.
-/

noncomputable section

open MeasureTheory Set Metric Module
open scoped Pointwise RealInnerProductSpace

namespace TauCetiRoadmap.BodiesOfConstantWidth

/-! ## Local copies: ConvexAnalysisAndDuality §2.1 and MeanWidthAndCauchyFormulas §§1.1–1.2

The definitions below are copied verbatim, with their `variable` lines, because a roadmap's Lean
file does not import another roadmap's module. No statement of those roadmaps is copied; the
README routes cite MeanWidthAndCauchyFormulas `realSupportFunction_spec` (§1.1) and
`widthFunction_spec` (§1.2). -/

namespace ConvexAnalysisAndDuality

variable {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]

/-- Conventions (copied verbatim from ConvexAnalysisAndDuality §2.1). The support function
`σ_C(y) = ⨆ x ∈ C, B x y`, equal to `⊥` for empty `C`. -/
def supportFunction (B : E →ₗ[ℝ] F →ₗ[ℝ] ℝ) (C : Set E) (y : F) : EReal :=
  ⨆ x ∈ C, (B x y : EReal)

end ConvexAnalysisAndDuality

section Support

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Conventions (copied verbatim from MeanWidthAndCauchyFormulas §1.1). The real support function
`h_K(u) = sup_{x ∈ K} ⟪x, u⟫`, the real value of the support function of
ConvexAnalysisAndDuality §2.1 for the inner product pairing. -/
def realSupportFunction (K : Set E) (u : E) : ℝ :=
  (ConvexAnalysisAndDuality.supportFunction (innerₗ E) K u).toReal

/-- Conventions (copied verbatim from MeanWidthAndCauchyFormulas §1.2). The width of `K` in the
direction `u`: `w_K(u) = h_K(u) + h_K(-u)`. -/
def widthFunction (K : Set E) (u : E) : ℝ :=
  realSupportFunction K u + realSupportFunction K (-u)

end Support

/-! ## Layer 1: bodies of constant width in a Euclidean space -/

section Euclidean

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Conventions. `K` has constant width `w`: its width `h_K(u) + h_K(-u)` is `w` for every unit
vector `u`. -/
def HasConstantWidth (K : Set E) (w : ℝ) : Prop :=
  ∀ u ∈ sphere (0 : E) 1, widthFunction K u = w

/-- 1.1. Support points and double normals. For a nonempty compact set of constant width `w`
and unit vectors `u`, `v`: a support point `x` in the direction `u` (a point of `K` with
`⟪x, u⟫ = h_K(u)`) and a support point `y` in the direction `-u` satisfy `x - y = w u`, and
support points `x`, `y` in the directions `u`, `v` satisfy `‖x - y‖ ≤ w ‖u - v‖`. -/
theorem HasConstantWidth.supportPoint_spec {K : Set E} {w : ℝ} (hK : IsCompact K)
    (hne : K.Nonempty) (hw : HasConstantWidth K w) :
    (∀ u ∈ sphere (0 : E) 1, ∀ x ∈ K, ∀ y ∈ K, ⟪x, u⟫ = realSupportFunction K u →
      ⟪y, -u⟫ = realSupportFunction K (-u) → x - y = w • u) ∧
    (∀ u ∈ sphere (0 : E) 1, ∀ v ∈ sphere (0 : E) 1, ∀ x ∈ K, ∀ y ∈ K,
      ⟪x, u⟫ = realSupportFunction K u → ⟪y, v⟫ = realSupportFunction K v →
      ‖x - y‖ ≤ w * ‖u - v‖) := by
  sorry

variable [FiniteDimensional ℝ E]

/-- 1.2. A compact convex set of constant width `w > 0` has nonempty interior and is strictly
convex. -/
theorem HasConstantWidth.strictConvex {K : Set E} {w : ℝ} (hK : IsCompact K)
    (hc : Convex ℝ K) (hne : K.Nonempty) (hw : HasConstantWidth K w) (hpos : 0 < w) :
    (interior K).Nonempty ∧ StrictConvex ℝ K := by
  sorry

/-- 1.3. Characterizations of constant width. For a nonempty compact convex set `K`
in a nontrivial finite-dimensional space and a real `w`, the following are equivalent:
`K` has constant width `w`; `K - K` is the closed ball of radius `w` about `0`; `K` is the
intersection of the closed balls of radius `w` centred at its points; `K` has diameter at most
`w` and every point outside `K` is at distance more than `w` from some point of `K`. -/
theorem hasConstantWidth_tfae [Nontrivial E] {K : Set E} (hK : IsCompact K) (hc : Convex ℝ K)
    (hne : K.Nonempty) (w : ℝ) :
    List.TFAE
      [HasConstantWidth K w,
        K - K = closedBall (0 : E) w,
        K = ⋂ x ∈ K, closedBall x w,
        diam K ≤ w ∧ ∀ z ∉ K, ∃ x ∈ K, w < dist z x] := by
  sorry

/-- 1.4. Completion. Every bounded set of diameter at most `w` lies in a nonempty compact convex
set of constant width `w`. -/
theorem exists_hasConstantWidth_superset {A : Set E} (hA : Bornology.IsBounded A) {w : ℝ}
    (hd : diam A ≤ w) :
    ∃ K : Set E, A ⊆ K ∧ IsCompact K ∧ Convex ℝ K ∧ K.Nonempty ∧ HasConstantWidth K w := by
  sorry

/-- 1.5. Concentric insphere and circumsphere. If a nonempty compact convex `K` in a nontrivial
finite-dimensional space has constant width `w`, then a smallest closed ball containing `K`,
of radius `R`, has a centre `c` such that the closed ball about `c` of radius `w - R` lies in
`K`, and no closed ball of larger radius lies in `K`. -/
theorem HasConstantWidth.exists_circumball_inball [Nontrivial E] {K : Set E} {w : ℝ}
    (hK : IsCompact K) (hc : Convex ℝ K) (hne : K.Nonempty) (hw : HasConstantWidth K w) :
    ∃ c : E, ∃ R : ℝ, K ⊆ closedBall c R ∧ closedBall c (w - R) ⊆ K ∧
      (∀ c' : E, ∀ R' : ℝ, K ⊆ closedBall c' R' → R ≤ R') ∧
      (∀ c' : E, ∀ r : ℝ, closedBall c' r ⊆ K → r ≤ w - R) := by
  sorry

end Euclidean

/-! ## Layer 2: Reuleaux polygons and the Blaschke–Lebesgue theorem -/

/-- 2.1. The `k`-th vertex of the regular `n`-gon whose longest diagonals have length `w`:
`ρ e^{2πik/n}` with circumradius `ρ = w / (2 cos(π/(2n)))`. -/
def regularReuleauxVertex (n : ℕ) (w : ℝ) (k : ℕ) : ℂ :=
  ((w / (2 * Real.cos (Real.pi / (2 * n))) : ℝ) : ℂ) *
    Complex.exp (((2 * Real.pi * k / n : ℝ) : ℂ) * Complex.I)

/-- 2.1. The regular Reuleaux `n`-gon of width `w`: the intersection of the closed discs of
radius `w` centred at the vertices of the regular `n`-gon whose longest diagonals have length
`w`. -/
def reuleauxPolygon (n : ℕ) (w : ℝ) : Set ℂ :=
  ⋂ k : Fin n, closedBall (regularReuleauxVertex n w k) w

/-- 2.1. For odd `n ≥ 3` and `w ≥ 0` the regular Reuleaux `n`-gon is a nonempty compact convex set
of constant width `w`. -/
theorem reuleauxPolygon_spec {n : ℕ} (hn : Odd n) (h3 : 3 ≤ n) {w : ℝ} (hw : 0 ≤ w) :
    IsCompact (reuleauxPolygon n w) ∧ Convex ℝ (reuleauxPolygon n w) ∧
      (reuleauxPolygon n w).Nonempty ∧ HasConstantWidth (reuleauxPolygon n w) w := by
  sorry

/-- 2.2. For odd `n ≥ 3` and `w ≥ 0` the regular Reuleaux `n`-gon of width `w` has area
`(w² / 2) (π - n tan(π / (2n)))`; for `n = 3` this is `(π - √3) w² / 2`. -/
theorem volume_reuleauxPolygon {n : ℕ} (hn : Odd n) (h3 : 3 ≤ n) {w : ℝ} (hw : 0 ≤ w) :
    volume (reuleauxPolygon n w) =
      ENNReal.ofReal (w ^ 2 / 2 * (Real.pi - n * Real.tan (Real.pi / (2 * n)))) := by
  sorry

/-- 2.3. The Blaschke–Lebesgue theorem: a nonempty compact convex plane set of constant width `w`
has at least the area of the Reuleaux triangle of width `w`. -/
theorem volume_reuleauxPolygon_three_le {K : Set ℂ} (hK : IsCompact K) (hc : Convex ℝ K)
    (hne : K.Nonempty) {w : ℝ} (hw : HasConstantWidth K w) :
    volume (reuleauxPolygon 3 w) ≤ volume K := by
  sorry

/-- 2.4. The support function of a plane set as a function of the angle:
`θ ↦ h_K(e^{iθ})`. -/
def angularSupportFunction (K : Set ℂ) (θ : ℝ) : ℝ :=
  realSupportFunction K (Complex.exp (θ * Complex.I))

/-- 2.4. Regularity of the support function of a plane set of constant width `w`: with
`h(θ) = h_K(e^{iθ})`, `h(θ + π) + h(θ) = w`; `h` is `C¹` with `h'(θ) = ⟪x, i e^{iθ}⟫` at every
support point `x` in the direction `e^{iθ}`; `h'` is Lipschitz; and `0 ≤ h'' + h ≤ w` almost
everywhere. -/
theorem HasConstantWidth.angularSupportFunction_regular {K : Set ℂ} (hK : IsCompact K)
    (hne : K.Nonempty) {w : ℝ} (hw : HasConstantWidth K w) :
    (∀ θ : ℝ, angularSupportFunction K (θ + Real.pi) + angularSupportFunction K θ = w) ∧
      ContDiff ℝ 1 (angularSupportFunction K) ∧
      (∀ θ : ℝ, ∀ x ∈ K, ⟪x, Complex.exp (θ * Complex.I)⟫ = angularSupportFunction K θ →
        deriv (angularSupportFunction K) θ = ⟪x, Complex.I * Complex.exp (θ * Complex.I)⟫) ∧
      (∃ L, LipschitzWith L (deriv (angularSupportFunction K))) ∧
      ∀ᵐ θ : ℝ, 0 ≤ deriv (deriv (angularSupportFunction K)) θ + angularSupportFunction K θ ∧
        deriv (deriv (angularSupportFunction K)) θ + angularSupportFunction K θ ≤ w := by
  sorry

/-- 2.5. The converse: if `h` is `C¹` with Lipschitz derivative, `h(θ + π) + h(θ) = w` and
`h'' + h ≥ 0` almost everywhere, then `K = {z | ⟪z, e^{iθ}⟫ ≤ h(θ) for all θ}` is a nonempty
compact convex set of constant width `w` with support function `h`. -/
theorem hasConstantWidth_of_angularSupport {h : ℝ → ℝ} {w : ℝ} (hd : ContDiff ℝ 1 h)
    (hL : ∃ L, LipschitzWith L (deriv h)) (hπ : ∀ θ : ℝ, h (θ + Real.pi) + h θ = w)
    (hpos : ∀ᵐ θ : ℝ, 0 ≤ deriv (deriv h) θ + h θ) (K : Set ℂ)
    (hK : K = {z | ∀ θ : ℝ, ⟪z, Complex.exp (θ * Complex.I)⟫ ≤ h θ}) :
    IsCompact K ∧ Convex ℝ K ∧ K.Nonempty ∧ HasConstantWidth K w ∧
      angularSupportFunction K = h := by
  sorry

/-- 2.6. A Reuleaux polygon of width `w`: a nonempty set of constant width `w` that is the
intersection of the closed discs of radius `w` about the points of a nonempty finite set. -/
def IsReuleauxPolygon (P : Set ℂ) (w : ℝ) : Prop :=
  P.Nonempty ∧ HasConstantWidth P w ∧ ∃ V : Finset ℂ, V.Nonempty ∧ P = ⋂ v ∈ V, closedBall v w

/-- 2.6. Approximation by Reuleaux polygons: a nonempty compact convex plane set of constant
width `w` is within Hausdorff distance `ε` of a Reuleaux polygon of width `w`, for every
`ε > 0`. -/
theorem HasConstantWidth.exists_isReuleauxPolygon_hausdorffDist_le {K : Set ℂ}
    (hK : IsCompact K) (hc : Convex ℝ K) (hne : K.Nonempty) {w : ℝ} (hw : HasConstantWidth K w)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ P : Set ℂ, IsReuleauxPolygon P w ∧ hausdorffDist P K ≤ ε := by
  sorry

/-- 2.7. Among Reuleaux polygons of width `w` the Reuleaux triangle has the least area. -/
theorem IsReuleauxPolygon.volume_reuleauxPolygon_three_le {P : Set ℂ} {w : ℝ}
    (hP : IsReuleauxPolygon P w) : volume (reuleauxPolygon 3 w) ≤ volume P := by
  sorry

end TauCetiRoadmap.BodiesOfConstantWidth
