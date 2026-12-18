module

public import Mathlib
public import TauCeti.AlgebraicTopology.UniversalCover.LensSpace.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.FiniteVolume
public import TauCeti.LowDimTopology.DehnSurgery.Filling
public import TauCeti.KnotTheory.SmoothCircle
public import TauCeti.Geometry.Manifold.LocallyFlat.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Hyperbolic.Volume
public import TauCeti.Geometry.Manifold.Haken
public import TauCeti.Geometry.Manifold.Orientation.Atlas
public import TauCeti.Geometry.Manifold.Instances.AddCircle
public import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
public import TauCeti.Geometry.Manifold.SMulGroupoid
public import TauCeti.Geometry.Manifold.Instances.LensSpace
public import TauCeti.Topology.Algebra.Module.Matrix

/-!
# GeometricTopology, Part II: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`,
and these declarations are suggested forms, not a checklist. They state, against the pinned
Mathlib and Tau Ceti, the parts of the roadmap's headline theorems that the pins can express:

* the development theorem for `(G, X)`-structures on any space, in Tau Ceti's vocabulary
  `[ChartedSpace X M] [HasGroupoid M (TauCeti.smulGroupoid G X)]`: a simply connected
  `(G, X)`-manifold has a developing map, unique up to `G` (README, Layer 1.1;
  `exists_developingMap`, `exists_smul_of_isDevelopingMap`);
* the points of the `SL₂` character variety over an algebraically closed field as semisimple
  classes and as determinant-one trace functions, the bijection `3 ↔ 4` of README Layer 2.1
  (`exists_semisimple_of_traceFunction`, `exists_conj_of_trace_eq`);
* Thurston's hyperbolic Dehn surgery theorem for a knot in `S³` with hyperbolic complement, with
  its volume statements (README, Layers 4.4–4.5; `hyperbolic_dehn_surgery`,
  `hyperbolic_dehn_surgery_volume`). Only this case is stated: the README's form for `k` cusps with
  partial fillings needs Dehn filling of a compact `3`-manifold along slopes on several boundary
  tori, while Tau Ceti's `TauCeti.DehnFilling` fills a single knot exterior in a closed manifold;
* Waldhausen's isotopy theorem for closed orientable Haken manifolds in its smooth form, and
  `π₀ Diff(T³) = GL₃(ℤ)` (README, Layer 8.3; `exists_diffeotopy_of_homotopic`,
  `existsUnique_diffeotopic_torusLinear`);
* the classification of lens spaces `L(m; q₁, …, q_n)` up to diffeomorphism in every odd
  dimension, and up to homeomorphism in dimension three (README, Layer 10;
  `nonempty_lensSpace_diffeomorph_iff`, `nonempty_lensSpace_homeomorph_iff`), which contains the
  classical three-dimensional classification `q' ≡ ±q^{±1}`. The classification up to
  homeomorphism in dimensions at least five rests on Chapman's topological invariance of Whitehead
  torsion and is not a target of this roadmap (README, Scope and ownership).

Not statable at the pins, because their carriers are not in Tau Ceti or Mathlib: the
representation and character schemes of a finitely generated group (SurfaceGroupCharacterVarieties
Layers 4 and 7), hence the canonical component, Thurston's dimension theorem, the nonconstancy of
peripheral trace functions, the A-polynomial and the theorems of Macasieb, Petersen and van Luijk
(README, Layers 2, 3, 6 and 7); the holonomy representation on the universal cover and the
Ehresmann–Thurston principle (Layer 1), which need the pulled-back structure on a universal cover
and the topology of deformation spaces; the deformation space, the holonomy parameters `u`, `v` and the
Neumann–Zagier lemma (Layer 4), which need the holonomy of a hyperbolic structure; essential
surfaces dual to actions on trees and the Culler–Shalen seminorm (Layer 5); the relative JSJ
theorem (Layer 8.2), which needs manifolds with boundary; the Thurston norm on `H₂(M, ∂M; ℝ)`
(Layer 11), which needs relative real homology classes of properly embedded, possibly
disconnected surfaces; and plumbings (Layer 12), which need disc bundles of vector bundles over
manifolds. The cyclic surgery theorem, the Gordon–Luecke theorem on complements, the closed JSJ
theorem and Thurston's Euler class inequality, whose proofs are targets here, are stated in
GeometricTopology's `Suggested.lean` (`cyclic_surgery_theorem`, `gordon_luecke`, `jsj_theorem`,
`thurston_euler_class_inequality_of_isSphereBoundsBall`) and are not restated; the filling form
`gordon_luecke_theorem` is proved in the DehnSurgeryIntersectionGraphs roadmap. Riley's matrices, the double twist knot groups and Riley's criterion, which Layer 7
consumes, are owned by the TanglesLongKnotsAndSatellites roadmap and stated in its
`Suggested.lean` (`rileyA`, `rileyB`, `DoubleTwistGroup`, `exists_lift_doubleTwist_iff`).
-/

@[expose] public section

namespace TauCetiRoadmap.GeometricTopologyPartII

open Metric Set Bundle Filter Topology
open scoped Manifold ContDiff

universe u

noncomputable section

/-! ## Layer 1: developing maps of `(G, X)`-structures -/

/-- A map `D : M → X` from a `(G, X)`-manifold is a **developing map** if near every point it is
the preferred chart followed by the action of an element of `G` (README, Layer 1.1). -/
def IsDevelopingMap {G X M : Type*} [Group G] [TopologicalSpace X] [MulAction G X]
    [TopologicalSpace M] [ChartedSpace X M] (D : M → X) : Prop :=
  ∀ y : M, ∃ g : G, D =ᶠ[𝓝 y] fun z ↦ g • chartAt X y z

/-- **The development theorem** (Goldman, *Geometric Structures on Manifolds*, §5.2;
README, Layer 1.1, item 1): if `G` acts on a locally path connected space `X` with the unique
extension property (an element fixing a nonempty open set pointwise is the identity), then every
simply connected `(G, X)`-manifold has a developing map, which is a local homeomorphism. -/
theorem exists_developingMap {G X : Type*} [Group G] [TopologicalSpace X] [MulAction G X]
    [ContinuousConstSMul G X] [LocallyPathConnectedSpace X]
    (hG : ∀ (g : G) (U : Set X), IsOpen U → U.Nonempty → (∀ x ∈ U, g • x = x) → g = 1)
    (M : Type*) [TopologicalSpace M] [ChartedSpace X M]
    [HasGroupoid M (TauCeti.smulGroupoid G X)] [SimplyConnectedSpace M] :
    ∃ D : M → X, IsLocalHomeomorph D ∧ IsDevelopingMap (G := G) D := by
  sorry

/-- **Uniqueness of developing maps** (Goldman, §5.2; README,
Layer 1.1, item 1): on a connected `(G, X)`-manifold, two developing maps differ by a unique
element of `G`, under the unique extension property. -/
theorem exists_smul_of_isDevelopingMap {G X : Type*} [Group G] [TopologicalSpace X]
    [MulAction G X] [ContinuousConstSMul G X] [LocallyPathConnectedSpace X]
    (hG : ∀ (g : G) (U : Set X), IsOpen U → U.Nonempty → (∀ x ∈ U, g • x = x) → g = 1)
    {M : Type*} [TopologicalSpace M] [ChartedSpace X M]
    [HasGroupoid M (TauCeti.smulGroupoid G X)] [ConnectedSpace M] {D D' : M → X}
    (hD : IsDevelopingMap (G := G) D) (hD' : IsDevelopingMap (G := G) D') :
    ∃! g : G, ∀ z, D' z = g • D z := by
  sorry

/-! ## Layer 2: points of the `SL₂` character variety -/

/-- The representation of `Γ` on `k²` defined by a homomorphism `ρ : Γ → SL₂(k)`. -/
def slRep {k Γ : Type*} [Field k] [Group Γ] (ρ : Γ →* Matrix.SpecialLinearGroup (Fin 2) k) :
    Representation k Γ (Fin 2 → k) :=
  (Units.coeHom _).comp ((Matrix.GeneralLinearGroup.toLin).toMonoidHom.comp
    (Matrix.SpecialLinearGroup.toGL.comp ρ))

/-- Every determinant-one trace function on a group `Γ` with values in an algebraically closed
field `k`, in any characteristic, is the character of a semisimple representation
`Γ → SL₂(k)` (README, Layer 2.1, the bijection `3 ↔ 4`; Culler–Shalen, §1.4, over
`ℂ`). -/
theorem exists_semisimple_of_traceFunction (k : Type*) [Field k] [IsAlgClosed k]
    (Γ : Type*) [Group Γ] (t : Γ → k) (h_one : t 1 = 2) (h_comm : ∀ γ δ, t (γ * δ) = t (δ * γ))
    (h_fricke : ∀ γ δ, t (γ * δ) + t (γ⁻¹ * δ) = t γ * t δ) :
    ∃ ρ : Γ →* Matrix.SpecialLinearGroup (Fin 2) k,
      (slRep ρ).IsSemisimpleRepresentation ∧
        ∀ γ, Matrix.trace (ρ γ : Matrix (Fin 2) (Fin 2) k) = t γ := by
  sorry

/-- Two semisimple representations `Γ → SL₂(k)` over an algebraically closed field with the same
character are conjugate in `SL₂(k)` (README, Layer 2.1, injectivity of `3 → 4`). -/
theorem exists_conj_of_trace_eq {k : Type*} [Field k] [IsAlgClosed k] {Γ : Type*} [Group Γ]
    (ρ σ : Γ →* Matrix.SpecialLinearGroup (Fin 2) k)
    (hρ : (slRep ρ).IsSemisimpleRepresentation) (hσ : (slRep σ).IsSemisimpleRepresentation)
    (h : ∀ γ, Matrix.trace (ρ γ : Matrix (Fin 2) (Fin 2) k) =
      Matrix.trace (σ γ : Matrix (Fin 2) (Fin 2) k)) :
    ∃ g : Matrix.SpecialLinearGroup (Fin 2) k, ∀ γ, σ γ = g * ρ γ * g⁻¹ := by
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

/-- The total volume of a hyperbolic metric on a possibly noncompact manifold, as a real number
(`0` when it is infinite), for the Borel `σ`-algebra. -/
def cuspedVolume {M : Type*} [TopologicalSpace M] [T3Space M] [PreconnectedSpace M]
    [LindelofSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    (g : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := M)) : ℝ :=
  letI : MeasurableSpace M := borel M
  haveI : BorelSpace M := ⟨rfl⟩
  letI : RiemannianBundle (fun x : M ↦ TangentSpace (𝓡 3) x) := ⟨g.metric.toRiemannianMetric⟩
  letI : IsContinuousRiemannianBundle (EuclideanSpace ℝ (Fin 3))
      (fun x : M ↦ TangentSpace (𝓡 3) x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := 𝓡 3) (n := ∞) (F := EuclideanSpace ℝ (Fin 3))
      (V := fun x : M ↦ TangentSpace (𝓡 3) x)
  (TauCeti.riemannianVolume (𝓡 3) M Set.univ).toReal

/-- The volume statements of the hyperbolic Dehn surgery theorem for a knot in `S³` (README,
Layer 4.5; Thurston, *The Geometry and Topology of Three-Manifolds*, Theorem 6.5.6): for a
finite-volume hyperbolic metric `g₀` on the complement and every `ε > 0`, all but finitely many
fillings `Y` satisfy `vol(U) − ε < vol(Y) < vol(U)` for every hyperbolic metric on `Y`. -/
theorem hyperbolic_dehn_surgery_volume
    (K : TauCeti.SmoothCircleEmbedding (𝓡 3) (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (U : TopologicalSpace.Opens (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1))
    (hU : (U : Set (sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)) = (range K)ᶜ)
    [PreconnectedSpace U] (g₀ : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := U))
    (hg₀ : g₀.HasFiniteVolume)
    (Φ : TauCeti.SolidTorus → sphere (0 : EuclideanSpace ℝ (Fin 4)) 1)
    (h : TauCeti.IsSolidTorusNeighborhood (⇑K) Φ)
    (hΦ : TauCeti.IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ
      (Φ ∘ TauCeti.SolidTorus.boundaryInclusion))
    (ε : ℝ) (hε : 0 < ε) :
    ∃ E : Set (TauCeti.Slope h.framedBoundaryTorus.H), E.Finite ∧
      ∀ s ∉ E, ∀ (Y : Type u) [TopologicalSpace Y] [T3Space Y] [PreconnectedSpace Y]
        [LindelofSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
        [ChartedSpace (EuclideanSpace ℝ (Fin 3)) Y] [IsManifold (𝓡 3) ∞ Y],
        TauCeti.DehnFilling h s Y → ∀ g : TauCeti.HyperbolicMetric (I := 𝓡 3) (M := Y),
          cuspedVolume g₀ - ε < TauCeti.hypVolumeOfMetric g ∧
            TauCeti.hypVolumeOfMetric g < cuspedVolume g₀ := by
  sorry

/-! ## Layer 8: Waldhausen's isotopy theorem -/

/-- Waldhausen's isotopy theorem, smooth form for closed orientable Haken manifolds (README,
Layer 8.3; Waldhausen 1968, with Cerf's theorem): a diffeomorphism homotopic to the
identity is diffeotopic to the identity. -/
theorem exists_diffeotopy_of_homotopic (M : Type u) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    (hor : ∃ A : Set (OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin 3))),
      TauCeti.IsOrientedAtlas (𝓡 3) ∞ A)
    (hM : TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold M)
    (f : M ≃ₘ^∞⟮𝓡 3, 𝓡 3⟯ M)
    (hf : ContinuousMap.Homotopic (⟨f, f.continuous⟩ : C(M, M)) (ContinuousMap.id M)) :
    ∃ Φ : TauCeti.Diffeotopy (𝓡 3) ∞ M, Φ.final = f := by
  sorry

/-- The `3`-torus `T³ = (ℝ/ℤ)³`, with the product of Tau Ceti's smooth structures on
`AddCircle 1`. -/
abbrev Torus3 : Type := AddCircle (1 : ℝ) × AddCircle (1 : ℝ) × AddCircle (1 : ℝ)

/-- The model of `Torus3`. -/
abbrev torus3Model := 𝓘(ℝ).prod (𝓘(ℝ).prod 𝓘(ℝ))

/-- The linear self-map `x ↦ A x` of `T³` defined by an integer matrix, through Tau Ceti's
`Matrix.smulVecHom` on the coordinates `(x₀, x₁, x₂)`. -/
def torusLinear (A : Matrix (Fin 3) (Fin 3) ℤ) (x : Torus3) : Torus3 :=
  let v := A.smulVecHom (AddCircle (1 : ℝ)) ![x.1, x.2.1, x.2.2]
  (v 0, v 1, v 2)

/-- `π₀ Diff(T³) = GL₃(ℤ)` (README, Layer 8.3): every diffeomorphism of `T³` is diffeotopic to
the linear map of exactly one `A ∈ GL₃(ℤ)`. -/
theorem existsUnique_diffeotopic_torusLinear (f : Torus3 ≃ₘ^∞⟮torus3Model, torus3Model⟯ Torus3) :
    ∃! A : GL (Fin 3) ℤ, ∃ Φ : TauCeti.Diffeotopy torus3Model ∞ Torus3,
      ∀ x, Φ.final (torusLinear (A : Matrix (Fin 3) (Fin 3) ℤ) x) = f x := by
  sorry

/-! ## Layer 10: lens spaces -/

/-- The classification of lens spaces up to diffeomorphism in every odd dimension `2k + 1`
(Franz, de Rham; Milnor, *Whitehead torsion*, Classification Theorem 12.7; README, Layer 10):
`L(m; q₀, …, q_k)` and `L(m; q′₀, …, q′_k)` (Tau Ceti's `LensSpace m q`, an analytic manifold)
are (smoothly) diffeomorphic exactly when `q′_j = ±a q_{σ j}` for a unit `a` and a permutation `σ`. -/
theorem nonempty_lensSpace_diffeomorph_iff (m : ℕ) [NeZero m] {k : ℕ}
    (q q' : Fin (k + 1) → (ZMod m)ˣ) :
    Nonempty (TauCeti.LensSpace m q ≃ₘ^∞⟮𝓡 (2 * k + 1), 𝓡 (2 * k + 1)⟯ TauCeti.LensSpace m q') ↔
      ∃ (a : (ZMod m)ˣ) (σ : Equiv.Perm (Fin (k + 1))),
        ∀ j, q' j = a * q (σ j) ∨ q' j = -(a * q (σ j)) := by
  sorry

/-- The classification of three-dimensional lens spaces up to homeomorphism (README, Layer 10):
`L(m; q₀, q₁)` and `L(m; q′₀, q′₁)` are homeomorphic exactly when the condition of
`nonempty_lensSpace_diffeomorph_iff` holds, since a homeomorphism between smooth `3`-manifolds is
isotopic to a diffeomorphism (GeometricTopology, Layer 11.2). For `q = ![1, q₁]` it gives the
classical `L(p, q₁) ≅ L(p, q₁')` only if `q₁' = ±q₁^{±1}`. -/
theorem nonempty_lensSpace_homeomorph_iff (m : ℕ) [NeZero m] (q q' : Fin 2 → (ZMod m)ˣ) :
    Nonempty (TauCeti.LensSpace m q ≃ₜ TauCeti.LensSpace m q') ↔
      ∃ (a : (ZMod m)ˣ) (σ : Equiv.Perm (Fin 2)),
        ∀ j, q' j = a * q (σ j) ∨ q' j = -(a * q (σ j)) := by
  sorry

end

end TauCetiRoadmap.GeometricTopologyPartII
