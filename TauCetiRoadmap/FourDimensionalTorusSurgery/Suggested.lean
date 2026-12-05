import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import TauCeti.Geometry.Manifold.Instances.AddCircle
import TauCeti.Geometry.Manifold.Instances.ClosedBall.Basic
import TauCeti.Geometry.Manifold.Instances.MappingTorus
import TauCeti.Geometry.Manifold.Gluing.Basic
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
import TauCeti.LowDimTopology.DehnSurgery.Filling
import TauCeti.LowDimTopology.DehnSurgery.Slope
import TauCeti.Topology.Algebra.Module.Matrix
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.FiniteCWType

/-!
# Torus surgery on smooth four-manifolds: suggested forms

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap.

The regluing is an open gluing, in the style of `TauCeti.ConnectedSum`: a framed codimension-two
submanifold is an open embedding `Φ : ℂ × F → X`; its core `Φ ({0} × F)` is removed and a fresh
copy of `ℂ × F` is glued to the punctured tube by the cone of a homeomorphism `g` of `S¹ × F`,
the cap point `(r e^{2πiθ}, y)`, `r > 0`, being identified with `Φ (r e^{2πiθ'}, y')` where
`(θ', y') = g (θ, y)`. Torus surgery is the case `F = T²`.
-/

namespace TauCetiRoadmap.FourDimensionalTorusSurgery

open Set Topology TauCeti Matrix
open scoped Manifold ContDiff

noncomputable section

/-! ## Layer 0: tori, caps and linear maps -/

/-- The two-torus `T² = (ℝ/ℤ)²`, in the convention of the SurfaceBundlesAndMappingClassGroupsOfSpheres
roadmap (open PR 3775). -/
abbrev Torus2 : Type := UnitAddCircle × UnitAddCircle

/-- The three-torus `T³ = S¹ × T²`; the first factor is the meridian circle of the cap. -/
abbrev Torus3 : Type := UnitAddCircle × Torus2

/-- The coordinate identification of `T³` with `Fin 3 → ℝ/ℤ`, coordinate `0` the meridian. -/
def torus3EquivPi : Torus3 ≃ₜ (Fin 3 → UnitAddCircle) where
  toFun x := ![x.1, x.2.1, x.2.2]
  invFun v := (v 0, (v 1, v 2))
  left_inv x := by simp
  right_inv v := by ext i; fin_cases i <;> rfl
  continuous_toFun := by sorry
  continuous_invFun := by fun_prop

/-- The linear self-map of `T³` induced by an integral `3 × 3` matrix, read through
`torus3EquivPi` and Tau Ceti's `Matrix.smulVecHom`. -/
def torus3Map (A : Matrix (Fin 3) (Fin 3) ℤ) (x : Torus3) : Torus3 :=
  torus3EquivPi.symm (A.smulVecHom UnitAddCircle (torus3EquivPi x))

/-- The linear homeomorphism `L_A` of `T³` for `A ∈ GL₃(ℤ)`. -/
def torus3Homeomorph (A : GL (Fin 3) ℤ) : Torus3 ≃ₜ Torus3 where
  toFun := torus3Map A
  invFun := torus3Map (A⁻¹ : GL (Fin 3) ℤ)
  left_inv := sorry
  right_inv := sorry
  continuous_toFun := sorry
  continuous_invFun := sorry

/-- The model of `T³`. -/
abbrev torus3Model : ModelWithCorners ℝ (ℝ × ℝ × ℝ) (ModelProd ℝ (ModelProd ℝ ℝ)) :=
  𝓘(ℝ).prod (𝓘(ℝ).prod 𝓘(ℝ))

/-- `L_A` as an analytic diffeomorphism of `T³`. -/
def torus3Diffeomorph (A : GL (Fin 3) ℤ) : Diffeomorph torus3Model torus3Model Torus3 Torus3 ω
    where
  toEquiv := (torus3Homeomorph A).toEquiv
  contMDiff_toFun := sorry
  contMDiff_invFun := sorry

/-- The meridian class `e₀ ∈ ℤ³ = H₁(T³; ℤ)`. -/
def meridianVec : Fin 3 → ℤ := Pi.single 0 1

/-- The matrices sending the meridian to plus or minus itself: exactly those whose linear map
extends over the cap `D² × T²`. -/
def meridianStabilizer : Subgroup (GL (Fin 3) ℤ) where
  carrier := {B | (B : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ meridianVec = meridianVec ∨
    (B : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ meridianVec = -meridianVec}
  mul_mem' := sorry
  one_mem' := Or.inl (by simp)
  inv_mem' := sorry

/-- The first column of an invertible integral matrix is primitive. -/
theorem isPrimitive_mulVec_meridianVec (A : GL (Fin 3) ℤ) :
    IsPrimitive ((A : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ meridianVec) :=
  sorry

/-- The **surgery slope** of a linear gluing: the image of the meridian, up to sign. -/
def surgerySlope (A : GL (Fin 3) ℤ) : Slope (Fin 3 → ℤ) :=
  Slope.mk _ (isPrimitive_mulVec_meridianVec A)

/-- Two linear gluings have the same slope exactly when they differ by the meridian
stabilizer. -/
theorem surgerySlope_eq_iff (A A' : GL (Fin 3) ℤ) :
    surgerySlope A = surgerySlope A' ↔ A⁻¹ * A' ∈ meridianStabilizer :=
  sorry

/-- Every slope is the slope of a determinant-one gluing. -/
theorem exists_surgerySlope_eq (s : Slope (Fin 3 → ℤ)) :
    ∃ A : GL (Fin 3) ℤ, (A : Matrix (Fin 3) (Fin 3) ℤ).det = 1 ∧ surgerySlope A = s :=
  sorry

/-! ## Layer 1: regluing along a framed codimension-two submanifold -/

section Regluing

variable {X : Type*} [TopologicalSpace X] {F : Type*} [TopologicalSpace F]

/-- The complement of the core `Φ ({0} × F)` of a framed codimension-two submanifold. -/
def puncture (Φ : ℂ × F → X) : Set X :=
  (range fun y : F ↦ Φ (0, y))ᶜ

/-- The gluing relation: the cap point `(r e^{2πiθ}, y)`, `r > 0`, is identified with the point
`Φ (r e^{2πiθ'}, y')` of the punctured manifold, where `(θ', y') = g (θ, y)`. -/
def Rel (Φ : ℂ × F → X) (g : UnitAddCircle × F → UnitAddCircle × F) :
    puncture Φ ⊕ (ℂ × F) → puncture Φ ⊕ (ℂ × F) → Prop
  | .inl x, .inr c => ∃ (r : ℝ) (θ : UnitAddCircle) (y : F), 0 < r ∧
      c = ((r : ℂ) * (AddCircle.toCircle θ : ℂ), y) ∧
      (x : X) = Φ ((r : ℂ) * (AddCircle.toCircle (g (θ, y)).1 : ℂ), (g (θ, y)).2)
  | _, _ => False

/-- The **regluing** of `X` along the framed codimension-two submanifold `Φ` by `g`. -/
def Regluing (Φ : ℂ × F → X) (g : UnitAddCircle × F → UnitAddCircle × F) : Type _ :=
  Quot (Rel Φ g)

instance (Φ : ℂ × F → X) (g : UnitAddCircle × F → UnitAddCircle × F) :
    TopologicalSpace (Regluing Φ g) :=
  inferInstanceAs (TopologicalSpace (Quot (Rel Φ g)))

namespace Regluing

variable {Φ : ℂ × F → X} {g : UnitAddCircle × F → UnitAddCircle × F}

/-- The punctured manifold inside the regluing. -/
def inl (x : puncture Φ) : Regluing Φ g := Quot.mk _ (.inl x)

/-- The new cap inside the regluing; its core `{0} × F` is the new framed submanifold. -/
def inr (c : ℂ × F) : Regluing Φ g := Quot.mk _ (.inr c)

theorem isOpenEmbedding_inl (hΦ : IsOpenEmbedding Φ) (hg : Continuous g) :
    IsOpenEmbedding (inl (Φ := Φ) (g := g)) :=
  sorry

theorem isOpenEmbedding_inr (hΦ : IsOpenEmbedding Φ) (g : UnitAddCircle × F ≃ₜ UnitAddCircle × F) :
    IsOpenEmbedding (inr (Φ := Φ) (g := g)) :=
  sorry

/-- The regluing of a Hausdorff space along a compact core is Hausdorff. -/
theorem t2Space [T2Space X] [T2Space F] [CompactSpace F] (hΦ : IsOpenEmbedding Φ)
    (g : UnitAddCircle × F ≃ₜ UnitAddCircle × F) : T2Space (Regluing Φ g) :=
  sorry

/-- Regluing by the identity gives back `X`. -/
def homeomorphOfId [T2Space X] (hΦ : IsOpenEmbedding Φ) : Regluing Φ id ≃ₜ X :=
  sorry

end Regluing

end Regluing

/-! ### The smooth structure -/

section Charts

variable {H : Type*} [TopologicalSpace H] {X : Type*} [TopologicalSpace X] [ChartedSpace H X]
  {F : Type*} [TopologicalSpace F]

/-- The charts of the regluing: those of `X` on the punctured manifold and those of `X`
transported through `Φ` on the cap. -/
@[instance_reducible]
def Regluing.chartedSpace {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (g : UnitAddCircle × F ≃ₜ UnitAddCircle × F) : ChartedSpace H (Regluing Φ g) :=
  sorry

end Charts


section Smooth

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} {X : Type*} [TopologicalSpace X] [T2Space X] [ChartedSpace H X]
  [IsManifold I ∞ X]
  {EF HF : Type*} [NormedAddCommGroup EF] [NormedSpace ℝ EF] [TopologicalSpace HF]
  {IF : ModelWithCorners ℝ EF HF} {F : Type*} [TopologicalSpace F] [T2Space F] [CompactSpace F]
  [ChartedSpace HF F] [IsManifold IF ∞ F]

/-- **The regluing is a smooth manifold**, the cap embedding by a local diffeomorphism (and the
punctured manifold, an open submanifold of `X`, likewise; README §1.3), when
`Φ` is a smooth open embedding and `g` a diffeomorphism. -/
theorem Regluing.isManifold {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (dΦ : IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod IF) I ∞ Φ)
    (g : Diffeomorph (𝓘(ℝ).prod IF) (𝓘(ℝ).prod IF) (UnitAddCircle × F) (UnitAddCircle × F) ∞) :
    letI := Regluing.chartedSpace (H := H) hΦ g.toHomeomorph
    IsManifold I ∞ (Regluing Φ g.toHomeomorph) ∧
      IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod IF) I ∞ (Regluing.inr (Φ := Φ) (g := g.toHomeomorph)) :=
  sorry

/-- **Diffeotopy invariance.** Regluing by diffeotopic diffeomorphisms gives diffeomorphic
manifolds. -/
theorem Regluing.nonempty_diffeomorph_of_diffeotopy {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (dΦ : IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod IF) I ∞ Φ)
    (g g' : Diffeomorph (𝓘(ℝ).prod IF) (𝓘(ℝ).prod IF) (UnitAddCircle × F) (UnitAddCircle × F) ∞)
    (Ψ : Diffeotopy (𝓘(ℝ).prod IF) ∞ (UnitAddCircle × F))
    (hΨ : ∀ x, Ψ ((1 : unitInterval), x) = g.symm (g' x)) :
    letI := Regluing.chartedSpace (H := H) hΦ g.toHomeomorph
    letI := Regluing.chartedSpace (H := H) hΦ g'.toHomeomorph
    Nonempty (Diffeomorph I I (Regluing Φ g.toHomeomorph) (Regluing Φ g'.toHomeomorph) ∞) :=
  sorry

end Smooth

/-! ## Layer 2: torus surgery and its dependence on the slope -/

/-- The model of the cap `ℂ × T²`. -/
abbrev capModel : ModelWithCorners ℝ (ℂ × ℝ × ℝ) (ModelProd ℂ (ModelProd ℝ ℝ)) :=
  𝓘(ℝ, ℂ).prod (𝓘(ℝ).prod 𝓘(ℝ))

/-- **Torus surgery with a linear gluing** on a framed torus `Φ : ℂ × T² → X`. -/
abbrev TorusSurgery {X : Type*} [TopologicalSpace X] (Φ : ℂ × Torus2 → X) (A : GL (Fin 3) ℤ) :
    Type _ :=
  Regluing Φ (torus3Homeomorph A)

section TorusSurgery

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} {X : Type*} [TopologicalSpace X] [T2Space X] [ChartedSpace H X]
  [IsManifold I ∞ X]

/-- **The result of torus surgery depends only on the slope**: linear gluings sending the
meridian to the same class up to sign give diffeomorphic manifolds. -/
theorem TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq {Φ : ℂ × Torus2 → X}
    (hΦ : IsOpenEmbedding Φ) (dΦ : IsLocalDiffeomorph capModel I ∞ Φ) {A A' : GL (Fin 3) ℤ}
    (h : surgerySlope A = surgerySlope A') :
    letI := Regluing.chartedSpace (H := H) hΦ (torus3Homeomorph A)
    letI := Regluing.chartedSpace (H := H) hΦ (torus3Homeomorph A')
    Nonempty (Diffeomorph I I (TorusSurgery Φ A) (TorusSurgery Φ A') ∞) :=
  sorry

/-- **The meridian slope gives back `X`.** -/
theorem TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq_one {Φ : ℂ × Torus2 → X}
    (hΦ : IsOpenEmbedding Φ) (dΦ : IsLocalDiffeomorph capModel I ∞ Φ) {A : GL (Fin 3) ℤ}
    (h : surgerySlope A = surgerySlope 1) :
    letI := Regluing.chartedSpace (H := H) hΦ (torus3Homeomorph A)
    Nonempty (Diffeomorph I I (TorusSurgery Φ A) X ∞) :=
  sorry

end TorusSurgery

/-! ## Layer 4: invariants -/

section Invariants

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- **Van Kampen for torus surgery.** With base point `Φ (1, 0)` on the punctured manifold and
the meridian image `γ_A` of the gluing, `π₁` of the result is `π₁(X ∖ T)` modulo the normal
closure of `γ_A`. -/
theorem TorusSurgery.fundamentalGroup_mulEquiv {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [ConnectedSpace X] (x₀ : puncture Φ) (hx₀ : (x₀ : X) = Φ (1, 0))
    (γ : Path x₀ x₀)
    (hγ : ∀ t : unitInterval, (γ t : X) =
      Φ ((AddCircle.toCircle (torus3Map A ((t : ℝ), 0)).1 : ℂ), (torus3Map A ((t : ℝ), 0)).2)) :
    Nonempty (FundamentalGroup (TorusSurgery Φ A) (Regluing.inl x₀) ≃*
      FundamentalGroup (puncture Φ) x₀ ⧸
        Subgroup.normalClosure {FundamentalGroup.fromPath ⟦γ⟧}) :=
  sorry

/-- **Torus surgery does not change the Euler characteristic.** -/
theorem TorusSurgery.eulerChar_eq {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [CompactSpace X] [FiniteCWType X] [FiniteCWType (TorusSurgery Φ A)] :
    eulerChar (TorusSurgery Φ A) = eulerChar X :=
  sorry

end Invariants

end

end TauCetiRoadmap.FourDimensionalTorusSurgery
