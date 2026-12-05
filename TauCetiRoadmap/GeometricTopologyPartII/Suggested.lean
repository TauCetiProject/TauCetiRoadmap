module

public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Geometry.Manifold.IsManifold.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.LensSpace.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.FiniteVolume
public import TauCeti.LowDimTopology.DehnSurgery.Filling
public import TauCeti.KnotTheory.SmoothCircle
public import TauCeti.Geometry.Manifold.LocallyFlat.Basic

/-!
# GeometricTopology, Part II: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`,
and these declarations are suggested forms, not a checklist. They state, against the pinned
Mathlib and Tau Ceti, the parts of the roadmap's headline theorems that the pins can express:

* Thurston's hyperbolic Dehn surgery theorem for a knot in `S³` with hyperbolic complement
  (README, Layer 4; `hyperbolic_dehn_surgery`);
* the necessity half of the classification of lens spaces (README, Layer 10;
  `lensSpace_classification`).

Not statable at the pins, because their carriers are not in Tau Ceti or Mathlib: the
representation and character schemes of a finitely generated group (SurfaceGroupCharacterVarieties
Layers 4 and 7), hence the canonical component, Thurston's dimension theorem, the nonconstancy of
peripheral trace functions, the A-polynomial and the theorems of Macasieb, Petersen and van Luijk
(README, Layers 2, 3, 6 and 7); the deformation space, the holonomy parameters `u`, `v` and the
Neumann–Zagier lemma (Layer 4), which need the holonomy of a hyperbolic structure; essential
surfaces dual to actions on trees and the Culler–Shalen seminorm (Layer 5); normal surfaces and
the JSJ theorem in its relative form (Layer 9); the Thurston norm and the Euler class of a
foliation (Layer 11), which need real homology classes represented by embedded surfaces; and
four-dimensional plumbings (Layer 12), which need disc bundles over surfaces. The cyclic surgery
theorem, the Gordon–Luecke theorem and the closed JSJ theorem, whose proofs are targets here, are
stated in GeometricTopology's `Suggested.lean` (`cyclic_surgery_theorem`, `gordon_luecke_theorem`,
`gordon_luecke`, `jsj_theorem`) and are not restated. Riley's matrices, the double twist knot
groups and Riley's criterion, which Layer 7 consumes, are owned by the TanglesLongKnotsAndSatellites
roadmap (open PR 3779) and stated in its `Suggested.lean` (`rileyA`, `rileyB`, `DoubleTwistGroup`,
`exists_lift_doubleTwist_iff`).
-/

@[expose] public section

namespace TauCetiRoadmap.GeometricTopologyPartII

open Metric Set
open scoped Manifold ContDiff

universe u

noncomputable section

/-! ## Layer 4: Thurston's hyperbolic Dehn surgery theorem -/

/-- Thurston's hyperbolic Dehn surgery theorem for a knot in `S³` (Thurston, *The Geometry and
Topology of Three-Manifolds*, Theorem 5.8.2; README, Layer 4.4): if the complement `U` of a knot
`K` carries a complete hyperbolic metric of finite volume, then all but finitely many Dehn fillings
of the exterior are hyperbolic. The filled space is a closed topological `3`-manifold; the
conclusion is stated for every smooth structure on it, all of which are diffeomorphic
(GeometricTopology, Layer 11.2). The boundary torus of the neighbourhood is locally flat, as in
GeometricTopology's `property_P`. -/
theorem hyperbolic_dehn_surgery
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (U : TopologicalSpace.Opens (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (hU : (U : Set (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)) = (range K)ᶜ)
    [PreconnectedSpace U] (hyp : TauCeti.IsFiniteVolumeHyperbolic (𝓡 3) U)
    (Φ : TauCeti.SolidTorus → sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)
    (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (hΦ : TauCeti.IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ
      (Φ ∘ TauCeti.SolidTorus.boundaryInclusion)) :
    ∃ E : Set (TauCeti.Slope h.framedBoundaryTorus.H), E.Finite ∧
      ∀ s ∉ E, ∀ (Y : Type u) [TopologicalSpace Y] [T3Space Y] [PreconnectedSpace Y]
        [LindelofSpace Y] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) Y] [IsManifold (𝓡 3) ∞ Y],
        TauCeti.DehnFilling h s Y → TauCeti.IsHyperbolic (I := 𝓡 3) (M := Y) := by
  sorry

/-! ## Layer 10: lens spaces -/

/-- The classification of lens spaces, necessity (Reidemeister, *Homotopieringe und
Linsenräume*; Brody; README, Layer 10): if `L(p, q)` and `L(p, q')` are homeomorphic then
`q' ≡ ±q^{±1} (mod p)`. The lens space `L(p, q)` is Tau Ceti's `LensSpace p ![1, q]`. -/
theorem lensSpace_classification (p : ℕ) [NeZero p] (q q' : (ZMod p)ˣ)
    (e : TauCeti.LensSpace p ![1, q] ≃ₜ TauCeti.LensSpace p ![1, q']) :
    q' = q ∨ q' = -q ∨ q' = q⁻¹ ∨ q' = -q⁻¹ := by
  sorry

end

end TauCetiRoadmap.GeometricTopologyPartII
