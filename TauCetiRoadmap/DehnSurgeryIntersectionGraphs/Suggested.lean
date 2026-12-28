import Mathlib
import TauCeti.LowDimTopology.DehnSurgery.NontrivialKnot
import TauCeti.LowDimTopology.DehnSurgery.Filling
import TauCeti.LowDimTopology.DehnSurgery.Slope
import TauCeti.LowDimTopology.SolidTorusNeighborhood.Exterior
import TauCeti.KnotTheory.SmoothLink.AmbientIsotopy
import TauCeti.Geometry.Manifold.Irreducible
import TauCeti.Geometry.Manifold.LocallyFlat.Basic
import TauCeti.Geometry.Manifold.ConnectedSum.Prime
import TauCeti.Geometry.Manifold.Instances.LensSpace

/-!
# Intersection graphs in Dehn surgery: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`;
the signatures here are suggested forms, not a checklist. It states the roadmap's headline
results against the pinned Mathlib and Tau Ceti, with the few definitions they need, every
theorem with `sorry` except those deduced here in a line or two from the others, and every
definition with a real body.

Stated here: sign types and Parry's theorem (README 2.1), the Gordon–Luecke filling theorem for
every solid-torus neighbourhood of a smooth knot in `S³` (README 6.2), the lens space summands
(README 6.3) and the integrality (README 6.4) of reducible fillings, and Property P (README 6.5),
with the pinned proposition `TauCeti.KronheimerMrowkaPropertyPTheorem` and GeometricTopology
§5.3's `property_P` and `gordon_luecke_theorem` deduced from it.

Not statable at the pins, and specified in `README.md` only:

* the combinatorial dichotomies of Layer 3 (Culler–Gordon–Luecke–Shalen's Proposition 2.5.6,
  Gordon–Luecke's Proposition 2.0.1, Gordon's Theorems 5.1 and 5.6), the topology of their faces
  (README 4.1, 4.2) and the realisation of graph pairs by surfaces in Layer 1: they are statements
  about the labelled graph pairs of README 1.3. Tau Ceti's `TauCeti.BipartiteRibbonGraph` carries
  a connected fat-vertex graph with at least one edge, but the pins have neither the labels, signs
  and edge correspondence of a graph pair nor disconnected planar maps with isolated vertices and
  components placed in faces, which the subgraphs of README 3.4 are;
* Culler–Gordon–Luecke–Shalen's theorems on compressing surfaces under filling (README 4.3): the
  cable spaces in the conclusion of their Theorem 2.0.1, and the essential planar surfaces of a
  compact `3`-manifold with their boundary slopes in their Theorem 2.4.6, are not declarations of
  the pins;
* Gordon–Luecke's Proposition 1 and the high and low discs of Layer 5: they need properly embedded
  planar surfaces in a knot exterior, the arcs of their transverse intersection and the
  boundary-parallel arcs among them, and thin presentations of a knot; none of these is a
  declaration of the pins.

Reducibility is the negation of Tau Ceti's `TauCeti.IsSphereBoundsBall`. Nontriviality of a knot is
the negation of `TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot`, as in
`TauCeti.KronheimerMrowkaPropertyPTheorem`.
-/

noncomputable section

open Metric
open scoped Manifold ContDiff

namespace TauCetiRoadmap.DehnSurgeryIntersectionGraphs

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

/-- **Reducible fillings have lens space summands** (Gordon–Luecke, *Knots are determined by their
complements*, Theorem 3; README 6.3): if a Dehn filling `Y` of the exterior of a nontrivial smooth
knot in `S³` is reducible, then `Y` carries a smooth structure in which it is a connected sum of a
lens space `L(m; ℓ)`, `m ≥ 2`, and a closed smooth `3`-manifold `N`, for every solid-torus
neighbourhood of the knot. -/
theorem exists_isConnectedSumOf_lensSpace_of_not_isSphereBoundsBall.{u}
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) S3)
    (hK : ¬ TauCeti.SmoothEmbedding.SmoothAmbientIsotopic K TauCeti.unknot)
    (Φ : TauCeti.SolidTorus → S3) (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (s : TauCeti.Slope h.framedBoundaryTorus.H)
    (Y : Type u) [TopologicalSpace Y] (F : TauCeti.DehnFilling h s Y)
    (hY : ¬ TauCeti.IsSphereBoundsBall Y) :
    ∃ (_ : ChartedSpace (EuclideanSpace ℝ (Fin 3)) Y) (m : ℕ) (_ : NeZero m)
      (ℓ : Fin 2 → (ZMod m)ˣ) (N : Type) (_ : TopologicalSpace N) (_ : T2Space N)
      (_ : CompactSpace N) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 3)) N),
      2 ≤ m ∧ IsManifold (𝓡 3) ∞ Y ∧ IsManifold (𝓡 3) ∞ N ∧
        TauCeti.IsConnectedSumOf (𝓡 3) ⊤ Y (TauCeti.LensSpace m ℓ) N := by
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
