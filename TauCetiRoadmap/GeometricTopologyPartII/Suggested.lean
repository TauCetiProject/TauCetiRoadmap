module

public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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

* the Riley matrices `rileyA`, `rileyB` and the double twist knot groups `doubleTwistGroup k n`
  of `J(k, 2n)` in the Hoste–Shanahan presentation (README, Layer 7), with Riley's criterion for
  a nonabelian representation in normal form (`exists_rileyRep_iff`);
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
`gordon_luecke`, `jsj_theorem`) and are not restated.
-/

@[expose] public section

namespace TauCetiRoadmap.GeometricTopologyPartII

open Metric Set
open scoped Manifold ContDiff MatrixGroups

universe u

noncomputable section

/-! ## Layer 7: two-bridge knots, double twist knots and Riley's representations -/

/-- Riley's meridian matrix `A(m) = [[m, 1], [0, m⁻¹]]` (Macasieb–Petersen–van Luijk, §2.2.2),
for a unit `m` of `ℂ`, the eigenvalue of the image of the meridian `a`. -/
def rileyA (m : ℂˣ) : SL(2, ℂ) :=
  ⟨!![(m : ℂ), 1; 0, ((m⁻¹ : ℂˣ) : ℂ)], by
    simp [Matrix.det_fin_two_of]⟩

/-- Riley's second matrix `B(m, r) = [[m, 0], [2 − r, m⁻¹]]` (Macasieb–Petersen–van Luijk,
§2.2.2), chosen so that `A(m) B(m, r)⁻¹` has trace `r`. -/
def rileyB (m : ℂˣ) (r : ℂ) : SL(2, ℂ) :=
  ⟨!![(m : ℂ), 0; 2 - r, ((m⁻¹ : ℂˣ) : ℂ)], by
    simp [Matrix.det_fin_two_of]⟩

/-- The two generators `a = 0` and `b = 1` of the free group on `Fin 2`. -/
abbrev genA : FreeGroup (Fin 2) := FreeGroup.of 0

/-- The second generator. -/
abbrev genB : FreeGroup (Fin 2) := FreeGroup.of 1

/-- The Hoste–Shanahan word `w_k` (Macasieb–Petersen–van Luijk, §2.3, equation (5)): with
`j = ⌊k / 2⌋`, `w_k = (a b⁻¹)^j (a⁻¹ b)^j` for `k = 2j` and `w_k = (a b⁻¹)^j a b (a⁻¹ b)^j` for
`k = 2j + 1`. Integer division and remainder are Mathlib's Euclidean ones, so `k / 2` is the
floor and `k % 2 ∈ {0, 1}`. -/
def doubleTwistWord (k : ℤ) : FreeGroup (Fin 2) :=
  if k % 2 = 0 then (genA * genB⁻¹) ^ (k / 2) * (genA⁻¹ * genB) ^ (k / 2)
  else (genA * genB⁻¹) ^ (k / 2) * genA * genB * (genA⁻¹ * genB) ^ (k / 2)

/-- The group `⟨a, b | a w_k^n = w_k^n b⟩`, which is the knot group of the double twist knot
`J(k, 2n)` (Hoste–Shanahan, *A formula for the A-polynomial of twist knots*, Proposition 1;
Macasieb–Petersen–van Luijk, §2.3, equation (4)). The relator is `a w^n b⁻¹ w^{-n}`. -/
def doubleTwistGroup (k n : ℤ) : Type :=
  PresentedGroup ({genA * doubleTwistWord k ^ n * genB⁻¹ * (doubleTwistWord k ^ n)⁻¹} :
    Set (FreeGroup (Fin 2)))

instance (k n : ℤ) : Group (doubleTwistGroup k n) :=
  inferInstanceAs (Group (PresentedGroup _))

/-- The image `W(m, r)` of `w_k^n` under `a ↦ A(m)`, `b ↦ B(m, r)`. -/
def rileyWordMatrix (k n : ℤ) (m : ℂˣ) (r : ℂ) : SL(2, ℂ) :=
  FreeGroup.lift (![rileyA m, rileyB m r]) (doubleTwistWord k ^ n)

/-- The Riley polynomial of `J(k, 2n)` in normal form: the `(1, 2)` entry `W₂₂ + (m − m⁻¹) W₁₂`
of `A W − W B`. Every entry of `A W − W B` is a multiple of it (README, Layer 7.2). -/
def rileyPoly (k n : ℤ) (m : ℂˣ) (r : ℂ) : ℂ :=
  let W := (rileyWordMatrix k n m r : Matrix (Fin 2) (Fin 2) ℂ)
  W 1 1 + ((m : ℂ) - ((m⁻¹ : ℂˣ) : ℂ)) * W 0 1

/-- Riley's criterion for `J(k, 2n)` (Riley, *Nonabelian representations of 2-bridge knot
groups*, Theorem 1, in the presentation of Macasieb–Petersen–van Luijk, §2.3): the assignment
`a ↦ A(m)`, `b ↦ B(m, r)` extends to a representation of the knot group exactly when the Riley
polynomial vanishes. -/
theorem exists_rileyRep_iff (k n : ℤ) (m : ℂˣ) (r : ℂ) :
    (∃ ρ : doubleTwistGroup k n →* SL(2, ℂ),
        ρ (PresentedGroup.of 0) = rileyA m ∧ ρ (PresentedGroup.of 1) = rileyB m r) ↔
      rileyPoly k n m r = 0 := by
  sorry

/-- Check (README, Layer 7.2): for the trefoil `J(2, 2)` the Riley polynomial is
`−m⁻²(m⁴ − (r − 1) m² + 1)`, so it vanishes exactly on the curve `y = r − 1`, `y = m² + m⁻²`. -/
theorem rileyPoly_trefoil (m : ℂˣ) (r : ℂ) :
    rileyPoly 2 1 m r = 0 ↔ (m : ℂ) ^ 2 + ((m⁻¹ : ℂˣ) : ℂ) ^ 2 = r - 1 := by
  sorry

/-- Check (README, Layer 7.2): for the figure-eight knot `J(2, −2)` the Riley polynomial vanishes
exactly on the curve `(1 − r) y + r² − r + 1 = 0`, `y = m² + m⁻²`. -/
theorem rileyPoly_figureEight (m : ℂˣ) (r : ℂ) :
    rileyPoly 2 (-1) m r = 0 ↔
      (1 - r) * ((m : ℂ) ^ 2 + ((m⁻¹ : ℂˣ) : ℂ) ^ 2) + r ^ 2 - r + 1 = 0 := by
  sorry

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
