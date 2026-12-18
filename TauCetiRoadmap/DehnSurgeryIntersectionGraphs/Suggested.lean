import Mathlib
import TauCeti.LowDimTopology.DehnSurgery.NontrivialKnot
import TauCeti.LowDimTopology.DehnSurgery.Filling
import TauCeti.LowDimTopology.DehnSurgery.Slope
import TauCeti.LowDimTopology.SolidTorusNeighborhood.Exterior
import TauCeti.KnotTheory.SmoothLink.AmbientIsotopy
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.LocallyFlat.Basic

/-!
# Intersection graphs in Dehn surgery: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`;
the signatures here are suggested forms, not a checklist. It states the roadmap's headline
results against the pinned Mathlib and Tau Ceti, with the few definitions they need, every
theorem with `sorry` except those deduced here in a line or two from the others, and every
definition with a real body.

Stated here: the distance of slopes (README 1.1), sign types and Parry's theorem (README 2.1), the
Gordon–Luecke filling theorem for every solid-torus neighbourhood of a smooth knot in `S³`
(README 6.2), the integrality of reducible fillings (README 6.4) and Property P (README 6.5), with
the pinned proposition `TauCeti.KronheimerMrowkaPropertyPTheorem` and GeometricTopology §5.3's
`property_P` and `gordon_luecke_theorem` deduced from it. The labelled graphs, webs and thin
presentations of Layers 1, 3 and 5 are specified in `README.md` only: their statements need the
combinatorial maps of README 1.3, which are not declarations of the pinned libraries.

Reducibility is the negation of Tau Ceti's `TauCeti.IsSphereBoundsBall`. Nontriviality of a knot is
the negation of `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot`, as in
`TauCeti.KronheimerMrowkaPropertyPTheorem`.
-/

noncomputable section

open Metric
open scoped Manifold

namespace TauCetiRoadmap.DehnSurgeryIntersectionGraphs

/-! ## Layer 1: the distance of slopes -/

/-- The determinant of two vectors of `ℤ × ℤ`. -/
def det₂ (v w : ℤ × ℤ) : ℤ := v.1 * w.2 - v.2 * w.1

/-- The distance of two slopes of `ℤ × ℤ` (README 1.1): the absolute value of the determinant of
primitive representatives, chosen by `Quotient.out`. It does not depend on the choice, since the
representatives are determined up to sign (`slopeDistanceStd_mk`). -/
def slopeDistanceStd (s t : TauCeti.Slope (ℤ × ℤ)) : ℕ :=
  (det₂ (Quotient.out s).1 (Quotient.out t).1).natAbs

/-- The distance of slopes is computed from any primitive representatives (README 1.1). -/
theorem slopeDistanceStd_mk (v w : ℤ × ℤ) (hv : TauCeti.IsPrimitive v)
    (hw : TauCeti.IsPrimitive w) :
    slopeDistanceStd (TauCeti.Slope.mk v hv) (TauCeti.Slope.mk w hw) = (det₂ v w).natAbs := by
  sorry

/-- The distance of two slopes on a framed boundary torus (README 1.1), read in the coordinates of
its framing; `slopeDistance_congr` shows that it does not depend on the framing. -/
def slopeDistance (T : TauCeti.FramedBoundaryTorus) (s t : TauCeti.Slope T.H) : ℕ :=
  slopeDistanceStd (TauCeti.Slope.congr T.coord s) (TauCeti.Slope.congr T.coord t)

/-- The distance of slopes is invariant under every change of basis of `ℤ × ℤ` (README 1.1). -/
theorem slopeDistanceStd_congr (φ : (ℤ × ℤ) ≃ₗ[ℤ] ℤ × ℤ) (s t : TauCeti.Slope (ℤ × ℤ)) :
    slopeDistanceStd (TauCeti.Slope.congr φ s) (TauCeti.Slope.congr φ t) =
      slopeDistanceStd s t := by
  sorry

/-- The distance of slopes on a boundary torus does not depend on the framing (README 1.1). -/
theorem slopeDistance_congr (T : TauCeti.FramedBoundaryTorus)
    (b : Module.Basis (Fin 2) ℤ T.H) (s t : TauCeti.Slope T.H) :
    slopeDistance T s t = slopeDistance ⟨T.torus, b⟩ s t := by
  sorry

/-- A slope is at distance one from the meridian exactly when its value is an integer
(README 1.1). -/
theorem slopeDistance_meridian_eq_one_iff (T : TauCeti.FramedBoundaryTorus)
    (s : TauCeti.Slope T.H) :
    slopeDistance T T.meridian s = 1 ↔ ∃ n : ℤ, T.slopeEquiv s = ((n : ℚ) : OnePoint ℚ) := by
  sorry

/-! ## Layer 2: sign types and Parry's theorem -/

/-- An integer vector `a` **represents** the sign type `τ` (README 2.1): `Σ |aᵢ| ≥ 2`, and for some
global sign `η` every nonzero coordinate has the sign `η τᵢ`. -/
def Represents {n : ℕ} (a : Fin n → ℤ) (τ : Fin n → ℤˣ) : Prop :=
  2 ≤ ∑ i, |a i| ∧ ∃ η : ℤˣ, ∀ i, a i ≠ 0 → Int.sign (a i) = ((η * τ i : ℤˣ) : ℤ)

/-- A set of integer vectors **represents all types** (README 2.1). -/
def RepresentsAllTypes {n : ℕ} (A : Set (Fin n → ℤ)) : Prop :=
  ∀ τ : Fin n → ℤˣ, ∃ a ∈ A, Represents a τ

/-- **All types implies torsion** (Parry; README 2.1): if `A ⊆ ℤⁿ` represents all types, then
some `A₀ ⊆ A` has a quotient `ℤⁿ / ⟨A₀⟩` with a nonzero torsion element. -/
theorem exists_torsion_of_representsAllTypes {n : ℕ} {A : Set (Fin n → ℤ)}
    (hA : RepresentsAllTypes A) :
    ∃ A₀ ⊆ A, ∃ x : (Fin n → ℤ) ⧸ Submodule.span ℤ A₀, x ≠ 0 ∧ ∃ k : ℕ, k ≠ 0 ∧ k • x = 0 := by
  sorry

/-- **The basis lemma** (Gordon–Luecke, *Reducible manifolds*, Lemma 4.4; README 2.1): a set
representing all types contains `n` linearly independent vectors, or a subset representing all
types vanishes in some coordinate. -/
theorem linearIndependent_or_exists_coord_eq_zero {n : ℕ} {A : Set (Fin n → ℤ)}
    (hA : RepresentsAllTypes A) :
    (∃ v : Fin n → Fin n → ℤ, (∀ i, v i ∈ A) ∧ LinearIndependent ℚ (fun i j ↦ (v i j : ℚ))) ∨
      ∃ A₁ ⊆ A, RepresentsAllTypes A₁ ∧ ∃ i, ∀ a ∈ A₁, a i = 0 := by
  sorry

/-! ## Layer 6: knots in the three-sphere -/

section Sphere

/-- The three-sphere, the unit sphere of `ℝ⁴`. -/
abbrev S3 : Type := sphere (0 : EuclideanSpace ℝ (Fin 4)) 1

/-- **The Gordon–Luecke theorem** (README 6.2): a Dehn filling of the exterior of a nontrivial
smooth knot in `S³` along a slope other than the meridian is not homeomorphic to `S³`, for every
solid-torus neighbourhood of the knot. -/
theorem isEmpty_homeomorph_sphere_of_dehnFilling.{u}
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) S3)
    (hK : ¬ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot)
    (Φ : TauCeti.SolidTorus → S3) (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (s : TauCeti.Slope h.framedBoundaryTorus.H) (hs : s ≠ h.framedBoundaryTorus.meridian)
    (Y : Type u) [TopologicalSpace Y] (F : TauCeti.DehnFilling h s Y) :
    IsEmpty (Y ≃ₜ S3) := by
  sorry

/-- **Reducible fillings are integral** (Gordon–Luecke; README 6.4): if a Dehn filling of the
exterior of a nontrivial smooth knot in `S³` is reducible, its slope has an integer value in the
framing of the neighbourhood, that is, it is at distance one from the meridian. -/
theorem exists_int_slopeEquiv_of_not_isSphereBoundsBall.{u}
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) S3)
    (hK : ¬ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot)
    (Φ : TauCeti.SolidTorus → S3) (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (s : TauCeti.Slope h.framedBoundaryTorus.H)
    (Y : Type u) [TopologicalSpace Y] (F : TauCeti.DehnFilling h s Y)
    (hY : ¬ TauCeti.IsSphereBoundsBall Y) :
    ∃ n : ℤ, h.framedBoundaryTorus.slopeEquiv s = ((n : ℚ) : OnePoint ℚ) := by
  sorry

/-- **Property P** (README 6.5): a Dehn filling of the exterior of a nontrivial smooth knot in `S³`
along a slope other than the meridian is not simply connected, for every solid-torus
neighbourhood of the knot. The proof is the Poincaré conjecture (Poincare3D §15.1) applied to
`isEmpty_homeomorph_sphere_of_dehnFilling`, after README 6.1 identifies `Y` with a closed smooth
`3`-manifold. -/
theorem not_simplyConnectedSpace_of_dehnFilling.{u}
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) S3)
    (hK : ¬ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot)
    (Φ : TauCeti.SolidTorus → S3) (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (s : TauCeti.Slope h.framedBoundaryTorus.H) (hs : s ≠ h.framedBoundaryTorus.meridian)
    (Y : Type u) [TopologicalSpace Y] (F : TauCeti.DehnFilling h s Y) :
    ¬ SimplyConnectedSpace Y := by
  sorry

/-- **The Property P theorem**, the pinned proposition (README 6.5). -/
theorem kronheimerMrowkaPropertyPTheorem : TauCeti.KronheimerMrowkaPropertyPTheorem := by
  intro K hK Φ h s Y _ F hs
  exact not_simplyConnectedSpace_of_dehnFilling K hK Φ h s hs Y F

/-- A slope whose value is not `∞` is not the meridian. -/
theorem ne_meridian_of_slopeEquiv_ne_infty {T : TauCeti.FramedBoundaryTorus}
    {s : TauCeti.Slope T.H} (hs : T.slopeEquiv s ≠ OnePoint.infty) : s ≠ T.meridian := by
  rintro rfl
  exact hs (by rw [T.slopeEquiv_apply]; exact T.value_meridian)

/-- GeometricTopology §5.3's `property_P`: the case of `not_simplyConnectedSpace_of_dehnFilling`
for neighbourhoods with locally flat boundary torus. -/
theorem property_P.{u}
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) S3)
    (hK : ¬ TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic
      (TauCeti.SmoothLinkEmbedding.singleton K)
      (TauCeti.SmoothLinkEmbedding.singleton TauCeti.unknot))
    (Φ : TauCeti.SolidTorus → S3)
    (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (_hΦ : TauCeti.IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ
      (Φ ∘ TauCeti.SolidTorus.boundaryInclusion))
    (s : TauCeti.Slope h.framedBoundaryTorus.H)
    (hs : h.framedBoundaryTorus.slopeEquiv s ≠ OnePoint.infty)
    (Y : Type u) [TopologicalSpace Y] (F : TauCeti.DehnFilling h s Y) :
    ¬ SimplyConnectedSpace Y :=
  not_simplyConnectedSpace_of_dehnFilling K
    (fun hK' ↦ hK (TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic.singleton_iff.mpr hK'))
    Φ h s (ne_meridian_of_slopeEquiv_ne_infty hs) Y F

/-- GeometricTopology §5.3's `gordon_luecke_theorem`: the case of
`isEmpty_homeomorph_sphere_of_dehnFilling` for neighbourhoods with locally flat boundary torus. -/
theorem gordon_luecke_theorem.{u}
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) S3)
    (hK : ¬ TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic
      (TauCeti.SmoothLinkEmbedding.singleton K)
      (TauCeti.SmoothLinkEmbedding.singleton TauCeti.unknot))
    (Φ : TauCeti.SolidTorus → S3)
    (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (_hΦ : TauCeti.IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ
      (Φ ∘ TauCeti.SolidTorus.boundaryInclusion))
    (s : TauCeti.Slope h.framedBoundaryTorus.H)
    (hs : h.framedBoundaryTorus.slopeEquiv s ≠ OnePoint.infty)
    (Y : Type u) [TopologicalSpace Y] (F : TauCeti.DehnFilling h s Y) :
    IsEmpty (Y ≃ₜ S3) :=
  isEmpty_homeomorph_sphere_of_dehnFilling K
    (fun hK' ↦ hK (TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic.singleton_iff.mpr hK'))
    Φ h s (ne_meridian_of_slopeEquiv_ne_infty hs) Y F

end Sphere

end TauCetiRoadmap.DehnSurgeryIntersectionGraphs
