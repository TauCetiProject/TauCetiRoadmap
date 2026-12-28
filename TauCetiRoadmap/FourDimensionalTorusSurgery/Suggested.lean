import Mathlib
import TauCeti.Geometry.Manifold.Instances.AddCircle
import TauCeti.Geometry.Manifold.Instances.ClosedBall.Basic
import TauCeti.Geometry.Manifold.Instances.MappingTorus
import TauCeti.Geometry.Manifold.Gluing.Basic
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic
import TauCeti.LowDimTopology.DehnSurgery.Filling
import TauCeti.LowDimTopology.DehnSurgery.Slope
import TauCeti.Topology.Algebra.Module.Matrix
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.FiniteCWType
import TauCeti.Geometry.Manifold.Orientation.Basic

/-!
# Torus surgery on smooth four-manifolds: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions their statements need.

The regluing is an open gluing, in the style of `TauCeti.ConnectedSum`: a framed codimension-two
submanifold is an open embedding `Φ : ℂ × F → X`; its core `Φ ({0} × F)` is removed and a fresh
copy of `ℂ × F` is glued to the punctured tube by the cone of a homeomorphism `g` of `S¹ × F`,
the cap point `(r e^{2πiθ}, y)`, `r > 0`, being identified with `Φ (r e^{2πiθ'}, y')` where
`(θ', y') = g (θ, y)`. Torus surgery is the case `F = T²`.

The headline theorems of the Summary stated below are: the dependence on the slope
(`TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq`), the realization of every slope in
`SL₃(ℤ)` (`exists_surgerySlope_eq`), the trivial slope
(`TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq_one`), diffeotopy invariance
(`Regluing.nonempty_diffeomorph_of_diffeotopy`), orientability
(`TorusSurgery.orientable`), van Kampen and its abelianization
(`TorusSurgery.surjective_fundamentalGroup_map_inl`, `TorusSurgery.ker_fundamentalGroup_map_inl`,
`TorusSurgery.surjective_abelianization_map_inl`, `TorusSurgery.ker_abelianization_map_inl`), the Euler
characteristic (`TorusSurgery.eulerChar_eq`), and surgery on `S¹ × K` as `S¹ ×` a regluing of the
knot (`Regluing.nonempty_homeomorph_prod`, `TorusSurgery.nonempty_homeomorph_circle_prod`).

Not statable at the pins, for want of a carrier: the signature formula and Novikov additivity
(no signature of a compact oriented four-manifold, closed or with boundary: FourManifolds
*Conventions* and README §4.4); caps on three-torus boundary components, generalized torus surgery and knot surgery
(no gluing of manifolds with boundary along boundary components: GeometricTopology 1.3); circuits
of torus strips (no face structure on manifolds with corners: DifferentialGeometry 5.5b).
-/

namespace TauCetiRoadmap.FourDimensionalTorusSurgery

open Set Topology TauCeti Matrix
open scoped Manifold ContDiff

noncomputable section

/-! ## Layer 0: tori, caps and linear maps -/

/-- The two-torus `T² = (ℝ/ℤ)²`, in the convention of the SurfaceBundlesAndMappingClassGroupsOfSpheres
roadmap. -/
abbrev Torus2 : Type := UnitAddCircle × UnitAddCircle

/-- The three-torus `T³ = S¹ × T²`; the first factor is the meridian circle of the cap. -/
abbrev Torus3 : Type := UnitAddCircle × Torus2

/-- The coordinate identification of `T³` with `Fin 3 → ℝ/ℤ`, coordinate `0` the meridian. -/
def torus3EquivPi : Torus3 ≃ₜ (Fin 3 → UnitAddCircle) where
  toFun x := ![x.1, x.2.1, x.2.2]
  invFun v := (v 0, (v 1, v 2))
  left_inv x := by simp
  right_inv v := by ext i; fin_cases i <;> rfl
  continuous_toFun := continuous_pi fun i ↦ by fin_cases i <;> simp <;> fun_prop
  continuous_invFun := by fun_prop

/-- The linear self-map of `T³` induced by an integral `3 × 3` matrix, read through
`torus3EquivPi` and Tau Ceti's `Matrix.smulVecHom`. -/
def torus3Map (A : Matrix (Fin 3) (Fin 3) ℤ) (x : Torus3) : Torus3 :=
  torus3EquivPi.symm (A.smulVecHom UnitAddCircle (torus3EquivPi x))

theorem torus3Map_one (x : Torus3) : torus3Map 1 x = x := by
  simp [torus3Map]

theorem torus3Map_mul (A B : Matrix (Fin 3) (Fin 3) ℤ) (x : Torus3) :
    torus3Map (A * B) x = torus3Map A (torus3Map B x) := by
  simp [torus3Map, smulVecHom_mul]

theorem continuous_torus3Map (A : Matrix (Fin 3) (Fin 3) ℤ) : Continuous (torus3Map A) :=
  torus3EquivPi.symm.continuous.comp
    ((A.smulVecHom UnitAddCircle).continuous.comp torus3EquivPi.continuous)

/-- The linear homeomorphism `L_A` of `T³` for `A ∈ GL₃(ℤ)`. -/
def torus3Homeomorph (A : GL (Fin 3) ℤ) : Torus3 ≃ₜ Torus3 where
  toFun := torus3Map A
  invFun := torus3Map (A⁻¹ : GL (Fin 3) ℤ)
  left_inv x := by rw [← torus3Map_mul, Units.inv_mul, torus3Map_one]
  right_inv x := by rw [← torus3Map_mul, Units.mul_inv, torus3Map_one]
  continuous_toFun := continuous_torus3Map _
  continuous_invFun := continuous_torus3Map _

/-- The model of `T³`. -/
abbrev torus3Model : ModelWithCorners ℝ (ℝ × ℝ × ℝ) (ModelProd ℝ (ModelProd ℝ ℝ)) :=
  𝓘(ℝ).prod (𝓘(ℝ).prod 𝓘(ℝ))

/-- The linear map `L_A` of `T³` is analytic for every integral matrix `A`. -/
theorem contMDiff_torus3Map (A : Matrix (Fin 3) (Fin 3) ℤ) :
    ContMDiff torus3Model torus3Model ω (torus3Map A) :=
  sorry

/-- `L_A` as an analytic diffeomorphism of `T³`. -/
def torus3Diffeomorph (A : GL (Fin 3) ℤ) : Diffeomorph torus3Model torus3Model Torus3 Torus3 ω
    where
  toEquiv := (torus3Homeomorph A).toEquiv
  contMDiff_toFun := contMDiff_torus3Map _
  contMDiff_invFun := contMDiff_torus3Map _

/-- The meridian class `e₀ ∈ ℤ³ = H₁(T³; ℤ)`. -/
def meridianVec : Fin 3 → ℤ := Pi.single 0 1

/-- The matrices sending the meridian to plus or minus itself: exactly those whose linear map
extends over the cap `D² × T²`. -/
def meridianStabilizer : Subgroup (GL (Fin 3) ℤ) where
  carrier := {B | (B : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ meridianVec = meridianVec ∨
    (B : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ meridianVec = -meridianVec}
  mul_mem' {B C} hB hC := by
    simp only [Set.mem_ofPred_eq, Units.val_mul, ← mulVec_mulVec] at *
    rcases hC with hC | hC <;> rcases hB with hB | hB <;> simp [hC, hB, mulVec_neg]
  one_mem' := Or.inl (by simp)
  inv_mem' {B} hB := by
    have key : ((B⁻¹ : GL (Fin 3) ℤ) : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ
        ((B : Matrix (Fin 3) (Fin 3) ℤ) *ᵥ meridianVec) = meridianVec := by
      rw [mulVec_mulVec, Units.inv_mul, one_mulVec]
    simp only [Set.mem_ofPred_eq] at *
    rcases hB with hB | hB <;> rw [hB] at key
    · exact Or.inl key
    · rw [mulVec_neg] at key
      exact Or.inr (neg_eq_iff_eq_neg.mp key)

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

/-- `inl` as a continuous map, so that it induces maps of fundamental groups. -/
def inlCM : C(puncture Φ, Regluing Φ g) :=
  ⟨inl, continuous_quot_mk.comp continuous_inl⟩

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

/-- **Universal property**: maps out of the regluing are pairs of maps compatible with the
gluing relation. This and the next three declarations are API recording the quotient's universal
property, sanity checks rather than acceptance targets. -/
def lift {Z : Type*} [TopologicalSpace Z] (f : C(puncture Φ, Z)) (h : C(ℂ × F, Z))
    (hfh : ∀ a b, Rel Φ g a b → Sum.elim f h a = Sum.elim f h b) : C(Regluing Φ g, Z) where
  toFun := Quot.lift (Sum.elim f h) hfh
  continuous_toFun := continuous_quot_lift _ (f.continuous.sumElim h.continuous)

@[simp] theorem lift_inl {Z : Type*} [TopologicalSpace Z] (f : C(puncture Φ, Z)) (h : C(ℂ × F, Z))
    (hfh : ∀ a b, Rel Φ g a b → Sum.elim f h a = Sum.elim f h b) (x : puncture Φ) :
    lift f h hfh (inl x) = f x :=
  rfl

@[simp] theorem lift_inr {Z : Type*} [TopologicalSpace Z] (f : C(puncture Φ, Z)) (h : C(ℂ × F, Z))
    (hfh : ∀ a b, Rel Φ g a b → Sum.elim f h a = Sum.elim f h b) (c : ℂ × F) :
    lift f h hfh (inr c) = h c :=
  rfl

omit [TopologicalSpace X] [TopologicalSpace F] in
/-- A map out of the regluing is determined by its composites with `inl` and `inr`. -/
theorem hom_ext {Z : Type*} {f f' : Regluing Φ g → Z} (h₁ : f ∘ inl = f' ∘ inl)
    (h₂ : f ∘ inr = f' ∘ inr) : f = f' := by
  funext q
  obtain ⟨a, rfl⟩ := Quot.exists_rep q
  cases a with
  | inl x => exact congrFun h₁ x
  | inr c => exact congrFun h₂ c

/-- **Trivial regluing**: regluing by the identity gives back `X`, by `inl x ↦ x` and
`inr c ↦ Φ c`. -/
theorem exists_homeomorph_of_id [T2Space X] [CompactSpace F] (hΦ : IsOpenEmbedding Φ) :
    ∃ e : Regluing Φ id ≃ₜ X, (∀ x, e (inl x) = x) ∧ ∀ c, e (inr c) = Φ c :=
  sorry

/-- **Products**: regluing `P × X` along `P × Φ` by the gluing that is the identity on `P` is
`P ×` the regluing of `X`, for compact `P`. -/
theorem nonempty_homeomorph_prod [T2Space X] [T2Space F] [CompactSpace F] (hΦ : IsOpenEmbedding Φ)
    (hg : Continuous g) (P : Type*) [TopologicalSpace P] [T2Space P] [CompactSpace P] :
    Nonempty (Regluing (fun c : ℂ × (P × F) ↦ (c.2.1, Φ (c.1, c.2.2)))
        (fun x : UnitAddCircle × (P × F) ↦ ((g (x.1, x.2.2)).1, (x.2.1, (g (x.1, x.2.2)).2))) ≃ₜ
      P × Regluing Φ g) :=
  sorry

end Regluing

/-- The punctured manifold is open, the core being compact. -/
theorem isOpen_puncture [T2Space X] [CompactSpace F] {Φ : ℂ × F → X} (hΦ : Continuous Φ) :
    IsOpen (puncture Φ) :=
  (isCompact_range (by fun_prop : Continuous fun y : F ↦ Φ (0, y))).isClosed.isOpen_compl

end Regluing

/-! ### The smooth structure -/

section Charts

variable {H : Type*} [TopologicalSpace H] {X : Type*} [TopologicalSpace X] [T2Space X]
  [ChartedSpace H X] {F : Type*} [TopologicalSpace F] [CompactSpace F]

/-- The two pieces covering the regluing, as open subsets of `X`: the punctured manifold, and the
tube `range Φ`, which `Φ⁻¹` followed by `inr` embeds as the cap. -/
def Regluing.pieces {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ) : Bool → TopologicalSpace.Opens X
  | true => ⟨puncture Φ, isOpen_puncture hΦ.continuous⟩
  | false => ⟨range Φ, hΦ.isOpen_range⟩

/-- The embeddings of the two pieces into the regluing. -/
def Regluing.pieceMap {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (g : UnitAddCircle × F ≃ₜ UnitAddCircle × F) :
    ∀ j, Regluing.pieces hΦ j → Regluing Φ g
  | true => fun x ↦ Regluing.inl ⟨x.1, x.2⟩
  | false => fun y ↦ Regluing.inr (hΦ.isEmbedding.toHomeomorph.symm ⟨y.1, y.2⟩)

theorem Regluing.isOpenEmbedding_pieceMap {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (g : UnitAddCircle × F ≃ₜ UnitAddCircle × F) (j : Bool) :
    IsOpenEmbedding (Regluing.pieceMap hΦ g j) := by
  cases j
  · exact (Regluing.isOpenEmbedding_inr hΦ g).comp
      hΦ.isEmbedding.toHomeomorph.symm.isOpenEmbedding
  · exact Regluing.isOpenEmbedding_inl hΦ g.continuous

theorem Regluing.exists_pieceMap_eq {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (g : UnitAddCircle × F ≃ₜ UnitAddCircle × F) (q : Regluing Φ g) :
    ∃ j y, Regluing.pieceMap hΦ g j y = q := by
  obtain ⟨a, rfl⟩ := Quot.exists_rep q
  cases a with
  | inl x => exact ⟨true, ⟨x.1, x.2⟩, rfl⟩
  | inr c =>
    refine ⟨false, ⟨Φ c, c, rfl⟩, ?_⟩
    change Regluing.inr _ = Regluing.inr c
    rw [hΦ.isEmbedding.toHomeomorph_symm_apply]

/-- The charts of the regluing: those of `X` on the punctured manifold and those of `X`
transported through `Φ` on the cap (the chart at `inr c` is `chartAt H (Φ c) ∘ Φ ∘ inr⁻¹`). -/
@[instance_reducible]
def Regluing.chartedSpace {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (g : UnitAddCircle × F ≃ₜ UnitAddCircle × F) : ChartedSpace H (Regluing Φ g) :=
  chartedSpaceOfIsOpenEmbedding (H := H) (Regluing.isOpenEmbedding_pieceMap hΦ g)
    (Regluing.exists_pieceMap_eq hΦ g)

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
`Φ` is a smooth open embedding and `g` a diffeomorphism. Here and below the atlas of a regluing
is the glued atlas: the instance binder `cs` is pinned to `Regluing.chartedSpace` by `hcs`. -/
theorem Regluing.isManifold {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (dΦ : IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod IF) I ∞ Φ)
    (g : Diffeomorph (𝓘(ℝ).prod IF) (𝓘(ℝ).prod IF) (UnitAddCircle × F) (UnitAddCircle × F) ∞)
    [cs : ChartedSpace H (Regluing Φ g.toHomeomorph)]
    (hcs : cs = Regluing.chartedSpace hΦ g.toHomeomorph) :
    IsManifold I ∞ (Regluing Φ g.toHomeomorph) ∧
      IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod IF) I ∞ (Regluing.inr (Φ := Φ) (g := g.toHomeomorph)) :=
  sorry

/-- **Diffeotopy invariance.** Regluing by diffeotopic diffeomorphisms gives diffeomorphic
manifolds. -/
theorem Regluing.nonempty_diffeomorph_of_diffeotopy {Φ : ℂ × F → X} (hΦ : IsOpenEmbedding Φ)
    (dΦ : IsLocalDiffeomorph (𝓘(ℝ, ℂ).prod IF) I ∞ Φ)
    (g g' : Diffeomorph (𝓘(ℝ).prod IF) (𝓘(ℝ).prod IF) (UnitAddCircle × F) (UnitAddCircle × F) ∞)
    (Ψ : Diffeotopy (𝓘(ℝ).prod IF) ∞ (UnitAddCircle × F))
    (hΨ : ∀ x, Ψ ((1 : unitInterval), x) = g.symm (g' x))
    [cs : ChartedSpace H (Regluing Φ g.toHomeomorph)]
    (hcs : cs = Regluing.chartedSpace hΦ g.toHomeomorph)
    [cs' : ChartedSpace H (Regluing Φ g'.toHomeomorph)]
    (hcs' : cs' = Regluing.chartedSpace hΦ g'.toHomeomorph) :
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
    (h : surgerySlope A = surgerySlope A')
    [cs : ChartedSpace H (TorusSurgery Φ A)]
    (hcs : cs = Regluing.chartedSpace hΦ (torus3Homeomorph A))
    [cs' : ChartedSpace H (TorusSurgery Φ A')]
    (hcs' : cs' = Regluing.chartedSpace hΦ (torus3Homeomorph A')) :
    Nonempty (Diffeomorph I I (TorusSurgery Φ A) (TorusSurgery Φ A') ∞) :=
  sorry

/-- **The meridian slope gives back `X`.** -/
theorem TorusSurgery.nonempty_diffeomorph_of_surgerySlope_eq_one {Φ : ℂ × Torus2 → X}
    (hΦ : IsOpenEmbedding Φ) (dΦ : IsLocalDiffeomorph capModel I ∞ Φ) {A : GL (Fin 3) ℤ}
    (h : surgerySlope A = surgerySlope 1)
    [cs : ChartedSpace H (TorusSurgery Φ A)]
    (hcs : cs = Regluing.chartedSpace hΦ (torus3Homeomorph A)) :
    Nonempty (Diffeomorph I I (TorusSurgery Φ A) X ∞) :=
  sorry

/-- **Torus surgery on an orientable manifold is orientable.** (For an oriented framing and
`det A = 1` the orientation restricts to those of `X ∖ T` and of the cap, README §2.2.) -/
theorem TorusSurgery.orientable [FiniteDimensional ℝ E] {Φ : ℂ × Torus2 → X}
    (hΦ : IsOpenEmbedding Φ) (dΦ : IsLocalDiffeomorph capModel I ∞ Φ) (A : GL (Fin 3) ℤ)
    [Orientable I X]
    [cs : ChartedSpace H (TorusSurgery Φ A)]
    (hcs : cs = Regluing.chartedSpace hΦ (torus3Homeomorph A)) :
    Orientable I (TorusSurgery Φ A) :=
  sorry

end TorusSurgery

/-! ## Layer 4: invariants -/

section Invariants

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- **Van Kampen for torus surgery.** With base point `Φ (1, 0)` on the punctured manifold and
the meridian image `γ_A` of the gluing, the map `π₁(X ∖ T) → π₁(X_A)` induced by `inl` is
surjective, with kernel the normal closure of `γ_A`. -/
theorem TorusSurgery.surjective_fundamentalGroup_map_inl {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [ConnectedSpace X] (x₀ : puncture Φ) (hx₀ : (x₀ : X) = Φ (1, 0))
    (γ : Path x₀ x₀)
    (hγ : ∀ t : unitInterval, (γ t : X) =
      Φ ((AddCircle.toCircle (torus3Map A ((t : ℝ), 0)).1 : ℂ), (torus3Map A ((t : ℝ), 0)).2)) :
    Function.Surjective
      (FundamentalGroup.map (Regluing.inlCM (g := torus3Homeomorph A)) x₀) :=
  sorry

theorem TorusSurgery.ker_fundamentalGroup_map_inl {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [ConnectedSpace X] (x₀ : puncture Φ) (hx₀ : (x₀ : X) = Φ (1, 0))
    (γ : Path x₀ x₀)
    (hγ : ∀ t : unitInterval, (γ t : X) =
      Φ ((AddCircle.toCircle (torus3Map A ((t : ℝ), 0)).1 : ℂ), (torus3Map A ((t : ℝ), 0)).2)) :
    (FundamentalGroup.map (Regluing.inlCM (g := torus3Homeomorph A)) x₀).ker =
      Subgroup.normalClosure {FundamentalGroup.fromPath ⟦γ⟧} :=
  sorry

/-- The van Kampen isomorphism `π₁(X_A) ≅ π₁(X ∖ T)/⟨⟨γ_A⟩⟩` as an abstract isomorphism, a
corollary of the two previous statements. -/
theorem TorusSurgery.nonempty_fundamentalGroup_mulEquiv {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [ConnectedSpace X] (x₀ : puncture Φ) (hx₀ : (x₀ : X) = Φ (1, 0))
    (γ : Path x₀ x₀)
    (hγ : ∀ t : unitInterval, (γ t : X) =
      Φ ((AddCircle.toCircle (torus3Map A ((t : ℝ), 0)).1 : ℂ), (torus3Map A ((t : ℝ), 0)).2)) :
    Nonempty (FundamentalGroup (TorusSurgery Φ A) (Regluing.inl x₀) ≃*
      FundamentalGroup (puncture Φ) x₀ ⧸
        Subgroup.normalClosure {FundamentalGroup.fromPath ⟦γ⟧}) :=
  sorry

/-- **First homology after torus surgery**, in the abelianized form of van Kampen: the map of
abelianizations induced by `inl` is surjective with kernel generated by the class of `γ_A` (by
Hurewicz, the statement `H₁(X_A) ≅ H₁(X ∖ T)/⟨[γ_A]⟩` of README §4.2). -/
theorem TorusSurgery.surjective_abelianization_map_inl {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [ConnectedSpace X] (x₀ : puncture Φ) (hx₀ : (x₀ : X) = Φ (1, 0))
    (γ : Path x₀ x₀)
    (hγ : ∀ t : unitInterval, (γ t : X) =
      Φ ((AddCircle.toCircle (torus3Map A ((t : ℝ), 0)).1 : ℂ), (torus3Map A ((t : ℝ), 0)).2)) :
    Function.Surjective (Group.Abelianization.map
      (FundamentalGroup.map (Regluing.inlCM (g := torus3Homeomorph A)) x₀)) :=
  sorry

theorem TorusSurgery.ker_abelianization_map_inl {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [ConnectedSpace X] (x₀ : puncture Φ) (hx₀ : (x₀ : X) = Φ (1, 0))
    (γ : Path x₀ x₀)
    (hγ : ∀ t : unitInterval, (γ t : X) =
      Φ ((AddCircle.toCircle (torus3Map A ((t : ℝ), 0)).1 : ℂ), (torus3Map A ((t : ℝ), 0)).2)) :
    (Group.Abelianization.map
      (FundamentalGroup.map (Regluing.inlCM (g := torus3Homeomorph A)) x₀)).ker =
      Subgroup.zpowers (Group.Abelianization.of (FundamentalGroup.fromPath ⟦γ⟧)) :=
  sorry

/-- **Torus surgery does not change the Euler characteristic.** -/
theorem TorusSurgery.eulerChar_eq {Φ : ℂ × Torus2 → X} (hΦ : IsOpenEmbedding Φ)
    (A : GL (Fin 3) ℤ) [CompactSpace X] [FiniteCWType X] [FiniteCWType (TorusSurgery Φ A)] :
    eulerChar (TorusSurgery Φ A) = eulerChar X :=
  sorry

end Invariants

/-! ## Layer 5: families -/

/-- **Surgery on `S¹ × K`.** For a framed knot `ν : ℂ × S¹ → M` and a gluing that is the identity
on the `S¹` factor `α`, torus surgery on `S¹ × K ⊂ S¹ × M` is `S¹ ×` the regluing of `M` along
`ν` by `L_{[[a, b], [c, d]]}`, a Dehn filling of slope `a μ + c λ` (README §§1.2, 5.1). -/
theorem TorusSurgery.nonempty_homeomorph_circle_prod {M : Type*} [TopologicalSpace M] [T2Space M]
    {ν : ℂ × UnitAddCircle → M} (hν : IsOpenEmbedding ν) (A : GL (Fin 3) ℤ) (a b c d : ℤ)
    (hA : (A : Matrix (Fin 3) (Fin 3) ℤ) = !![a, 0, b; 0, 1, 0; c, 0, d]) :
    Nonempty (TorusSurgery (fun z : ℂ × Torus2 ↦ (z.2.1, ν (z.1, z.2.2))) A ≃ₜ
      UnitAddCircle × Regluing ν
        (fun x : UnitAddCircle × UnitAddCircle ↦ (a • x.1 + b • x.2, c • x.1 + d • x.2))) :=
  sorry

end

end TauCetiRoadmap.FourDimensionalTorusSurgery
