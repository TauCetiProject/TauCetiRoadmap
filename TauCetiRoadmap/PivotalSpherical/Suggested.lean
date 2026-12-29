import Mathlib
import TauCeti.CategoryTheory.Monoidal.Pivotal.Trace
import TauCeti.CategoryTheory.Monoidal.Pivotal.Spherical
import TauCeti.CategoryTheory.Monoidal.Pivotal.Balanced
import TauCeti.CategoryTheory.Monoidal.Pivotal.GlobalDim
import TauCeti.CategoryTheory.Monoidal.Braided.Ribbon
import TauCeti.CategoryTheory.Monoidal.Center.Abelian
import TauCeti.CategoryTheory.Monoidal.Center.Induction.Basic
import TauCeti.CategoryTheory.Monoidal.Center.Pivotal
import TauCeti.CategoryTheory.Monoidal.Center.Preadditive
import TauCeti.CategoryTheory.Monoidal.Center.Rigid
import TauCeti.CategoryTheory.Semisimple.Basic
import TauCeti.CategoryTheory.Semisimple.Rigid
import TauCeti.CategoryTheory.Simple.Classes
import TauCeti.CategoryTheory.Semisimple.FrobeniusPerron
import TauCeti.CategoryTheory.Monoidal.Pivotal.FrobeniusSchur.Basic
import TauCeti.CategoryTheory.Monoidal.Center.Simple
import TauCeti.RepresentationTheory.FDRep.Pivotal

/-!
# Pivotal and spherical categories: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. This file holds the headline acceptance signatures of the remaining targets, stated
against the pinned libraries, so that contributors and reviewers converge on names and
signatures; discharging all of them finishes neither a layer nor the roadmap. `sorry` is allowed in this human-owned roadmap
library — these are goals, not proofs.

Everything below is stated against the pinned Tau Ceti carriers (`TauCeti.PivotalCategory`,
`TauCeti.leftTrace`, `TauCeti.SphericalCategory`, `TauCeti.IsFiniteSemisimpleCategory`,
`TauCeti.BalancedCategory`, `TauCeti.RibbonCategory`, the canonical structures on
`CategoryTheory.Center C`, …). Only small definitions with real bodies are introduced.

Not stated here, because the carrier is a construction that does not exist at the pin:

* Layer 8: the category `Vec^ω_G` over a commutative ring, its rigid and pivotal structures, the
  classification of pivotal structures by `G →* Rˣ`, the spherical criterion and the
  Frobenius–Schur indicators of the `δ_g`; and the Layer 9 statement `U(Vec^ω_G) = G`.
* Layer 6: the Deligne product, the canonical algebra and the pivotalization (6.4–6.8), which are
  constructions.
* Layer 12: the comparison of 12.4 between the conjugate of an F-symbol model and the model of
  the conjugated F-symbols, which needs the monoidal structure on the model
  (PresentationsOfMonoidalCategories §1.2); the pinned `TauCeti.FSymbols.Model P` is a linear
  category without one.

Not restated either, because Tau Ceti has them at the pin: the two adjunctions of the induction
functor `C ⥤ Center C` (`CategoryTheory.Center.forgetInductionAdjunction` and
`CategoryTheory.Center.inductionForgetAdjunction`) and the averaging identity of Layer 11.
-/

namespace TauCetiRoadmap.PivotalSpherical

open CategoryTheory MonoidalCategory Limits TauCeti

universe w v u

/-! ## Layer 2: traces on objects with scalar endomorphisms, over a commutative ring -/

section ScalarTrace

variable (R : Type w) [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  [RigidCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]

/-- **`dim_L X ≫ dim_R X` does not depend on the pivotal structure** when `X` has scalar
endomorphisms: two pivotal structures differ on `X` by a unit scalar and its inverse. -/
theorem leftDim_comp_rightDim_eq_of_bijective (P Q : PivotalCategory C) {X : C}
    (hX : Function.Bijective (algebraMap R (End X))) :
    @leftDim C _ _ _ P X ≫ @rightDim C _ _ _ P X = @leftDim C _ _ _ Q X ≫ @rightDim C _ _ _ Q X :=
  sorry

end ScalarTrace

/-! ## Layer 3: dual bases of morphisms, over a commutative ring -/

/-- **A split simple family** `S : ι → C` in an `R`-linear category with finite biproducts: each
`S i` has endomorphisms `R`, the family is hom-orthogonal, and every object is a finite biproduct
of members of the family. No finiteness of `ι` is assumed. -/
structure IsSplitSimpleFamily (R : Type w) [CommRing R] {C : Type u} [Category.{v} C]
    [Preadditive C] [Linear R C] [HasFiniteBiproducts C] {ι : Type*} (S : ι → C) : Prop where
  bijective_algebraMap : ∀ i, Function.Bijective (algebraMap R (End (S i)))
  homOrthogonal : HomOrthogonal S
  exists_iso_biproduct : ∀ X : C, ∃ (κ : Type) (_ : Fintype κ) (f : κ → ι),
    Nonempty (X ≅ ⨁ (S ∘ f))

namespace IsSplitSimpleFamily

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [Preadditive C] [Linear R C]
  [HasFiniteBiproducts C] {ι : Type*} {S : ι → C} (hS : IsSplitSimpleFamily R S)
include hS

/-- **The Hom modules out of a member are free of finite rank.** -/
theorem free_finite_hom (i : ι) (X : C) :
    Module.Free R (S i ⟶ X) ∧ Module.Finite R (S i ⟶ X) := sorry

/-- **Dual bases.** Every basis of `S i ⟶ X` has a dual family in `X ⟶ S i` under composition;
this is the perfectness of the composition pairing. -/
theorem exists_homDual (i : ι) (X : C) {κ : Type*} [Fintype κ] [DecidableEq κ]
    (b : Module.Basis κ R (S i ⟶ X)) :
    ∃ c : κ → (X ⟶ S i), ∀ j k, b j ≫ c k = if j = k then 𝟙 (S i) else 0 := sorry

/-- **The completeness relation**, summed over any finite set of indices outside of which there
are no morphisms into `X`. -/
theorem sum_sum_comp_eq_id (X : C) (s : Finset ι) (hs : ∀ j ∉ s, ∀ g : S j ⟶ X, g = 0)
    {κ : ι → Type*} [∀ i, Fintype (κ i)] [∀ i, DecidableEq (κ i)]
    (b : ∀ i, Module.Basis (κ i) R (S i ⟶ X)) (c : ∀ i, κ i → (X ⟶ S i))
    (hc : ∀ i j k, b i j ≫ c i k = if j = k then 𝟙 (S i) else 0) :
    ∑ i ∈ s, ∑ j, c i j ≫ b i j = 𝟙 X := sorry

end IsSplitSimpleFamily

/-- **The field case.** In a finite semisimple abelian category over an algebraically closed
field with finite-dimensional endomorphisms of simples, the representatives of the simple
classes form a split simple family; no finiteness of `SimpleClasses C` is needed. -/
theorem isSplitSimpleFamily_simpleClasses (k : Type w) [Field k] [IsAlgClosed k] {C : Type u}
    [Category.{v} C] [Abelian C] [HasFiniteBiproducts C] [Linear k C] [IsFiniteSemisimpleCategory C]
    [∀ S : SimpleClasses C, FiniteDimensional k (S.repr ⟶ S.repr)] :
    IsSplitSimpleFamily k (fun S : SimpleClasses C ↦ S.repr) := sorry

/-! ## Layer 5: Perron–Frobenius for primitive matrices -/

/-- **The Perron root of a primitive matrix strictly dominates** every other eigenvalue. The
index type is nonempty, as for the pinned `Matrix.exists_mulVec_eq_smul_of_nonneg`. -/
theorem Matrix.IsPrimitive.norm_lt_of_hasEigenvalue {n : Type*} [Fintype n] [DecidableEq n]
    [Nonempty n] {A : Matrix n n ℝ} (hA : A.IsPrimitive) :
    ∃ r : ℝ, 0 < r ∧ spectralRadius ℂ (A.map ((↑) : ℝ → ℂ)) = ENNReal.ofReal r ∧
      ∀ μ : ℂ, Module.End.HasEigenvalue (Matrix.toLin' (A.map ((↑) : ℝ → ℂ))) μ →
        μ ≠ (r : ℂ) → ‖μ‖ < r := sorry

/-! ## Layer 6: squared norms, without a pivotal structure -/

section SquaredNorm

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RigidCategory C]

/-- The trace of a morphism `X ⟶ Xᘁᘁ`, closed with the evaluation of `Xᘁ`. -/
noncomputable def doubleDualTrace {X : C} (a : X ⟶ (Xᘁ : C)ᘁ) : 𝟙_ C ⟶ 𝟙_ C :=
  η_ X (Xᘁ : C) ≫ a ▷ (Xᘁ : C) ≫ ε_ (Xᘁ : C) ((Xᘁ : C)ᘁ : C)

/-- **The squared norm** of `X` with respect to an isomorphism `a : X ≅ Xᘁᘁ`
(Etingof–Nikshych–Ostrik, *On fusion categories*, §2.1): `Tr(a) · Tr((a⁻¹)ᘁ)`. -/
noncomputable def squaredNorm {X : C} (a : X ≅ (Xᘁ : C)ᘁ) : 𝟙_ C ⟶ 𝟙_ C :=
  doubleDualTrace a.hom ≫ doubleDualTrace (rightAdjointMate a.inv)

/-- **Independence of the isomorphism**, for an object with scalar endomorphisms. -/
theorem squaredNorm_congr (R : Type w) [CommRing R] [Preadditive C] [Linear R C]
    [MonoidalPreadditive C] [MonoidalLinear R C] {X : C}
    (hX : Function.Bijective (algebraMap R (End X))) (a b : X ≅ (Xᘁ : C)ᘁ) :
    squaredNorm a = squaredNorm b := sorry

/-- **Comparison with a pivotal structure**: the squared norm is `dim_L X ≫ dim_R X`, the
summand of the pinned `TauCeti.globalDim`. -/
theorem squaredNorm_pivotalIsoApp [PivotalCategory C] (X : C) :
    squaredNorm (pivotalIsoApp X) = leftDim X ≫ rightDim X := sorry

end SquaredNorm

/-! ## Layer 6: global dimension, the Radford isomorphism and nonvanishing -/

section Radford

variable (k : Type w) [Field k] [IsAlgClosed k] (C : Type u) [Category.{v} C]
  [MonoidalCategory C] [RigidCategory C] [Abelian C] [MonoidalPreadditive C] [Linear k C]
  [MonoidalLinear k C] [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
  [Simple (𝟙_ C)] [Fintype (SimpleClasses C)]

/-- **The global dimension without a pivotal structure** (6.2): the sum of the squared norms of
the simple representatives, for a family of isomorphisms to their double duals. Over a field with
split simples the value does not depend on the family (`squaredNorm_congr`), and families exist by
`TauCeti.nonempty_iso_rightDual_rightDual`. -/
noncomputable def normGlobalDim (a : ∀ S : SimpleClasses C, S.repr ≅ ((S.repr)ᘁ : C)ᘁ) :
    𝟙_ C ⟶ 𝟙_ C :=
  ∑ S : SimpleClasses C, squaredNorm (a S)

include k in
/-- **The Radford isomorphism** (6.7; EGNO, Theorem 7.19.1 and Corollary 7.19.3): in a fusion
category the quadruple dual is monoidally isomorphic to the identity, by the isomorphism
characterized on simple objects (EGNO, Theorem 7.21.7). -/
theorem exists_radfordIso :
    ∃ e : 𝟭 C ≅ doubleRightDualFunctor C ⋙ doubleRightDualFunctor C, NatTrans.IsMonoidal e.hom ∧
      ∀ (L : C) [Simple L] (a : L ≅ (Lᘁ : C)ᘁ),
        (λ_ L).inv ≫ doubleDualTrace a.hom ▷ L ≫ (λ_ L).hom ≫ e.hom.app L =
          (λ_ L).inv ≫ doubleDualTrace (rightAdjointMate a.inv) ▷ L ≫ (λ_ L).hom ≫ a.hom ≫
            (doubleRightDualFunctor C).map a.hom :=
  sorry

/-- **Nonvanishing in characteristic zero** (6.9; Etingof–Nikshych–Ostrik, Theorem 2.3), with no
pivotal structure. -/
theorem normGlobalDim_ne_zero [CharZero k] (a : ∀ S : SimpleClasses C, S.repr ≅ ((S.repr)ᘁ : C)ᘁ) :
    normGlobalDim C a ≠ 0 := sorry

include k in
/-- **Comparison with the pivotal global dimension** (6.2). -/
theorem normGlobalDim_eq_globalDim [PivotalCategory C]
    (a : ∀ S : SimpleClasses C, S.repr ≅ ((S.repr)ᘁ : C)ᘁ) : normGlobalDim C a = globalDim C := sorry

end Radford

/-- **Pseudo-unitary fusion categories have a canonical spherical structure**, with no pivotal
structure assumed (Etingof–Nikshych–Ostrik, Proposition 8.23). -/
theorem existsUnique_pivotalCategory_of_normGlobalDim (C : Type u) [Category.{v} C]
    [MonoidalCategory C] [RigidCategory C] [Abelian C] [MonoidalPreadditive C] [Linear ℂ C]
    [MonoidalLinear ℂ C] [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional ℂ (X ⟶ Y)]
    [Simple (𝟙_ C)] [EssentiallySmall.{w} C] [Fintype (SimpleClasses C)]
    (a : ∀ S : SimpleClasses C, S.repr ≅ ((S.repr)ᘁ : C)ᘁ)
    (h : normGlobalDim C a = (frobeniusPerronGlobalDim.{w} ℂ C : ℂ) • 𝟙 (𝟙_ C)) :
    ∃! P : PivotalCategory C,
      (∀ X : C, @leftDim C _ _ _ P X = (frobeniusPerronDim.{w} ℂ X : ℂ) • 𝟙 (𝟙_ C)) ∧
        @SphericalCategory C _ _ _ P := sorry

/-! ## Layer 7: Frobenius–Schur indicators on `FDRep` -/

/-- **The categorical `ν₂` is the character-theoretic one.** -/
theorem frobeniusSchurIndicator_two_fdRep (k G : Type u) [Field k] [IsAlgClosed k] [CharZero k]
    [Group G] [Fintype G] (V : FDRep k G) :
    frobeniusSchurIndicator k V 2 = (Nat.card G : k)⁻¹ * ∑ g : G, V.character (g ^ 2) := sorry

/-! ## Layer 9: the fusion subcategory generated by an object -/

section Generated

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RigidCategory C]

/-- **Words in `X` and `Xᘁ`** (9.2): tensor products of finitely many factors, each `X` or `Xᘁ`,
bracketed to the right and ending in the unit. -/
inductive IsDualWord (X : C) : C → Prop
  | unit : IsDualWord X (𝟙_ C)
  | tensor {W : C} : IsDualWord X W → IsDualWord X (X ⊗ W)
  | tensorDual {W : C} : IsDualWord X W → IsDualWord X ((Xᘁ : C) ⊗ W)

variable [Abelian C]

attribute [local instance] Abelian.hasFiniteBiproducts

/-- **The generated subcategory** `⟨X⟩` (9.2), as a property of objects: the retracts of finite
direct sums of words in `X` and `Xᘁ`. -/
def tensorGenerated (X : C) : ObjectProperty C := fun Y ↦
  ∃ (n : ℕ) (W : Fin n → C), (∀ i, IsDualWord X (W i)) ∧ Nonempty (Retract Y (⨁ W))

variable (k : Type w) [Field k] [IsAlgClosed k] [MonoidalPreadditive C] [Linear k C]
  [MonoidalLinear k C] [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
  [Simple (𝟙_ C)]
include k

/-- **The generated subcategory is the smallest one** containing `X` and closed under tensor
products, duals, finite direct sums and subobjects (9.2). -/
theorem isLeast_tensorGenerated (X : C) :
    IsLeast {P : ObjectProperty C | P X ∧ P.IsMonoidal ∧ (∀ Y, P Y → P (Yᘁ : C)) ∧
      (∀ Y, P Y → P (ᘁY : C)) ∧ (∀ Y Z, P Y → P Z → P (Y ⊞ Z)) ∧
      ∀ (Y Z : C) (f : Y ⟶ Z), Mono f → P Z → P Y} (tensorGenerated X) := sorry

/-- **Its simple objects** are the simple constituents of words in `X` and `Xᘁ` (9.2). -/
theorem tensorGenerated_iff_of_simple (X S : C) [Simple S] :
    tensorGenerated X S ↔ ∃ W : C, IsDualWord X W ∧ ∃ f : S ⟶ W, f ≠ 0 := sorry

/-- **Duals from tensor powers** (9.2; EGNO, Corollary 4.11.4): if `⟨X⟩` has finitely many simple
classes, as it does when `C` is fusion, then its simple objects are the simple constituents of the
tensor powers of `X`. -/
theorem tensorGenerated_iff_tensorPow (X S : C) [Simple S]
    (hX : {T : SimpleClasses C | tensorGenerated X T.repr}.Finite) :
    tensorGenerated X S ↔ ∃ (n : ℕ) (f : S ⟶ tensorPow X n), f ≠ 0 := sorry

end Generated

/-! ## Layer 10: ribbon structures -/

section Ribbon

variable (k : Type w) [Field k] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  [BraidedCategory C] [RigidCategory C] [PivotalCategory C] [Abelian C] [MonoidalPreadditive C]
  [Linear k C] [MonoidalLinear k C]

/-- **The spherical-to-ribbon converse for split semisimple categories** (Henriques–Penneys–Tener,
Proposition A.4): if every object is a finite biproduct of simple objects whose endomorphisms are
`k`, and Hom spaces are finite-dimensional, then a spherical structure makes the induced twist
ribbon. No finiteness of the simple classes and no characteristic hypothesis is needed; the
characteristic-three `FDRep k C₃` example shows that semisimplicity cannot be dropped. -/
theorem ribbonCategory_balancedOfBraidedPivotal_of_spherical [SphericalCategory C]
    [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
    (hsplit : ∀ X : C, Simple X → Function.Bijective (algebraMap k (End X))) :
    @RibbonCategory C _ _ _ _ (balancedOfBraidedPivotal C) := sorry

end Ribbon

/-! ## Layer 11: the centre of a fusion category is a fusion category -/

section CenterFusion

variable (k : Type w) [Field k] [IsAlgClosed k] [CharZero k] (C : Type u) [Category.{v} C]
  [MonoidalCategory C] [RigidCategory C] [Abelian C] [MonoidalPreadditive C] [Linear k C]
  [MonoidalLinear k C] [IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
  [Simple (𝟙_ C)] [EssentiallySmall.{w} C] [Fintype (SimpleClasses C)]
  [∀ U : C, PreservesFiniteLimits (tensorLeft U)] [∀ U : C, PreservesFiniteLimits (tensorRight U)]
  [∀ U : C, PreservesFiniteColimits (tensorLeft U)]
  [∀ U : C, PreservesFiniteColimits (tensorRight U)]
include k

/-- **The centre of a fusion category is finite semisimple**, for its canonical abelian
structure, with no pivotal structure assumed (Etingof–Nikshych–Ostrik, Theorem 2.15). -/
theorem isFiniteSemisimpleCategory_center : IsFiniteSemisimpleCategory (Center C) := sorry

/-- **The centre has finitely many simple classes.** -/
theorem finite_simpleClasses_center : Finite (SimpleClasses (Center C)) := sorry

/-- **The dimension of the centre**, without a pivotal structure: the squared-norm global
dimension of the centre is the square of that of `C`. The centre's semisimplicity and finiteness
enter as the (propositional) instances proved above. -/
theorem normGlobalDim_center [IsFiniteSemisimpleCategory (Center C)]
    [Fintype (SimpleClasses (Center C))]
    (a : ∀ S : SimpleClasses C, S.repr ≅ ((S.repr)ᘁ : C)ᘁ)
    (b : ∀ S : SimpleClasses (Center C), S.repr ≅ ((S.repr)ᘁ : Center C)ᘁ) :
    (Center.forget C).map (normGlobalDim (Center C) b) = normGlobalDim C a ≫ normGlobalDim C a :=
  sorry

/-- **The dimension of the centre** is the square of the global dimension, for the canonical
structures on the centre and the pivotal structure it inherits from `C`. -/
theorem globalDim_center [PivotalCategory C] [Fintype (SimpleClasses (Center C))]
    [EssentiallySmall.{w} (Center C)] :
    (Center.forget C).map (globalDim (Center C)) = globalDim C ≫ globalDim C := sorry

/-- **The centre of a spherical fusion category is ribbon**, for the twist induced by its
braiding and pivotal structure. -/
theorem ribbonCategory_center [PivotalCategory C] [SphericalCategory C] :
    @RibbonCategory (Center C) _ _ _ _ (balancedOfBraidedPivotal (Center C)) := sorry

/-- The pivot-free fusion centre FP square (README 11.6). The centre's
finite semisimplicity and essential smallness are explicit inputs. -/
theorem frobeniusPerronGlobalDim_center [IsFiniteSemisimpleCategory (Center C)]
    [Fintype (SimpleClasses (Center C))] [EssentiallySmall.{w} (Center C)] :
    frobeniusPerronGlobalDim.{w} k (Center C) = (frobeniusPerronGlobalDim.{w} k C) ^ 2 := by
  sorry

/-- **Higher Frobenius–Schur indicators from the twist of the centre** (11.7; Ng–Schauenburg,
*Frobenius–Schur indicators and exponents of spherical categories*, Theorem 4.1):
`dim C · ν_n(V) = Tr(θ_{I V} ^ n)`, with `I` the induction functor and `θ` the twist of the centre
induced by its braiding and pivotal structure. The exponent is `n`, not `-n`. -/
theorem frobeniusSchurIndicator_smul_globalDim [PivotalCategory C] [SphericalCategory C] (V : C)
    (n : ℕ+) :
    frobeniusSchurIndicator k V n • globalDim C =
      (leftTrace (End.of ((balancedOfBraidedPivotal (Center C)).twist.hom.app
        ((Center.induction k C).obj V)) ^ (n : ℕ)).asHom).f := sorry

end CenterFusion

/-! ## Layer 12: Galois conjugation -/

section Conjugation

/-- README 12.1: the category `C` with scalars conjugated by `γ`. A type synonym, so that the two
linear structures are never instances on one type. -/
def Conjugate {k : Type w} [CommRing k] (_γ : k ≃+* k) (C : Type u) : Type u := C

namespace Conjugate

variable {k : Type w}

section Basic

variable [CommRing k] (γ : k ≃+* k) (C : Type u) [Category.{v} C]

/-- README 12.1: an object of `C`, as an object of the conjugate category. -/
def of (X : C) : Conjugate γ C := X

instance : Category.{v} (Conjugate γ C) := inferInstanceAs (Category.{v} C)

instance [Preadditive C] : Preadditive (Conjugate γ C) := inferInstanceAs (Preadditive C)

instance [Abelian C] : Abelian (Conjugate γ C) := inferInstanceAs (Abelian C)

/-- `a` acts on a morphism of the conjugate category as `γ.symm a` acts in `C`. -/
instance [Preadditive C] [Linear k C] : Linear k (Conjugate γ C) where
  homModule X Y := Module.compHom ((show C from X) ⟶ (show C from Y)) γ.symm.toRingHom
  smul_comp X Y Z r f g := Linear.smul_comp (C := C) X Y Z (γ.symm r) f g
  comp_smul X Y Z f r g := Linear.comp_smul (C := C) X Y Z f (γ.symm r) g

/-- README 12.1: the identity on morphisms, from `C` to its conjugate. -/
def homEquiv [Preadditive C] (X Y : C) : (X ⟶ Y) ≃+ (of γ C X ⟶ of γ C Y) := AddEquiv.refl (X ⟶ Y)

/-- README 12.1: the identity on morphisms is `γ`-semilinear. This pins the direction of
conjugation. -/
theorem homEquiv_smul [Preadditive C] [Linear k C] {X Y : C} (a : k) (f : X ⟶ Y) :
    homEquiv γ C X Y (a • f) = γ a • homEquiv γ C X Y f := by
  change a • f = γ.symm (γ a) • f
  rw [γ.symm_apply_apply]

variable [MonoidalCategory C]

instance : MonoidalCategory (Conjugate γ C) := inferInstanceAs (MonoidalCategory C)

instance [BraidedCategory C] : BraidedCategory (Conjugate γ C) :=
  inferInstanceAs (BraidedCategory C)

instance [RigidCategory C] : RigidCategory (Conjugate γ C) := inferInstanceAs (RigidCategory C)

instance [RigidCategory C] [PivotalCategory C] : PivotalCategory (Conjugate γ C) :=
  inferInstanceAs (PivotalCategory C)

instance [Preadditive C] [MonoidalPreadditive C] : MonoidalPreadditive (Conjugate γ C) :=
  inferInstanceAs (MonoidalPreadditive C)

instance [Preadditive C] [MonoidalPreadditive C] [Linear k C] [MonoidalLinear k C] :
    MonoidalLinear k (Conjugate γ C) where
  whiskerLeft_smul X _ _ r f := MonoidalLinear.whiskerLeft_smul (C := C) X (γ.symm r) f
  smul_whiskerRight r _ _ f X := MonoidalLinear.smul_whiskerRight (C := C) (γ.symm r) f X

/-- README 12.3: when the endomorphisms of `𝟙_ C` are the scalars `k`, left dimensions, read as
scalars, are carried to their images under `γ`: if `leftDim X` is the scalar `r` in `C`, then
`leftDim X` is the scalar `γ r` in the conjugate category. -/
theorem leftDim_eq [Preadditive C] [Linear k C] [RigidCategory C] [PivotalCategory C]
    (h : Function.Bijective (algebraMap k (End (𝟙_ C)))) (X : C) :
    End.of (leftDim (of γ C X)) = algebraMap k (End (𝟙_ (Conjugate γ C)))
      (γ ((RingEquiv.ofBijective (algebraMap k (End (𝟙_ C))) h).symm (End.of (leftDim X)))) := by
  have hr := congrArg End.asHom
    ((RingEquiv.ofBijective (algebraMap k (End (𝟙_ C))) h).apply_symm_apply (End.of (leftDim X)))
  apply End.ext
  refine Eq.trans ?_ (homEquiv_smul γ C
    ((RingEquiv.ofBijective (algebraMap k (End (𝟙_ C))) h).symm (End.of (leftDim X))) (𝟙 (𝟙_ C)))
  exact (hr.symm : _)

/-- README 12.6: the equivalence of categories underlying the comparison of centres, the identity:
half-braidings do not mention scalars. Its monoidal and braided structures are not stated here. -/
def centerEquivalence : Conjugate γ (Center C) ≌ Center (Conjugate γ C) :=
  CategoryTheory.Equivalence.refl (C := Center C)

/-- README 12.6, a check of the definition: `centerEquivalence` is linear, because the canonical
linear structures on its two sides are the same. -/
theorem centerEquivalence_functor_linear [Preadditive C] [MonoidalPreadditive C] [Linear k C]
    [MonoidalLinear k C] : (centerEquivalence γ C).functor.Linear k where
  map_smul f r := by
    apply Center.Hom.ext
    rfl

end Basic

section Field

variable [Field k] (γ : k ≃+* k) (C : Type u) [Category.{v} C]

/-- README 12.2, a check of the definition: Hom spaces of the conjugate category have the same
dimension as those of `C`, since the identity on morphisms is a `γ`-semilinear bijection. -/
theorem finrank_hom [Preadditive C] [Linear k C] (X Y : C) :
    Module.finrank k (of γ C X ⟶ of γ C Y) =
      Module.finrank k (X ⟶ Y) := by
  exact (congrArg Cardinal.toNat (rank_eq_of_equiv_equiv γ (homEquiv γ C X Y) γ.bijective
    (homEquiv_smul γ C))).symm

end Field

end Conjugate

end Conjugation

end TauCetiRoadmap.PivotalSpherical
