import Mathlib
import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.Monoidal
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Abelian
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Corestrict.Basic
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Monoidal
import TauCeti.Algebra.Coalgebra.Comodule.Finite.Preadditive
import TauCeti.Algebra.Coalgebra.Comodule.Finite.RightRigid

/-!
# Nonsymmetric Tannaka reconstruction: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is README.md.
This file states the roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each
with `sorry`, together with the one definition they need, `CoquasitriangularStructure`.

Conventions (README, Conventions). A *fiber functor* on an essentially small `k`-linear
abelian category `C` is a `k`-linear functor `ω : C ⥤ FGModuleCat k` that is faithful and
exact (preserves finite limits and finite colimits). A *monoidal* fiber functor is in addition
strong monoidal (`ω.Monoidal`). Comodules are Tau Ceti's finitely generated *right*
comodules `TauCeti.FGComoduleCat k H`. A Hopf algebra is Mathlib's `HopfAlgebra`, whose
antipode need not be bijective. Mathlib's right dual `Xᘁ`, with coevaluation
`𝟙_ C ⟶ X ⊗ Xᘁ` and evaluation `Xᘁ ⊗ X ⟶ 𝟙_ C`, is the left dual `X*` of EGNO. Fiber
comparisons are monoidal natural isomorphisms between the composites with the forgetful
functors to `SemimoduleCat k`; the forgetful functor of `TauCeti.FGComoduleCat k H` is monoidal,
with identity structure maps, by Mathlib's `Monoidal.fromInducedMonoidal`, since Tau Ceti
induces the tensor product of comodules along it.

Headline theorems of the README that are not statable at the pins:
* Coring, bialgebroid and Hopf algebroid reconstruction over a base algebra `R` (README §§1.0
  and 2.0), whose case `R = k` is `bialgebra_reconstruction` below: the pins have no corings,
  coalgebroids, bialgebroids or Hopf algebroids over a noncommutative base and no comodules over
  them.
* Radford's projection theorem (README §5.4): the pins have Hopf monoids in a braided category
  (`CategoryTheory.HopfObj`) but no Yetter–Drinfeld modules and no biproduct (bosonization)
  `R # K`.
* Ulbrich's theorem, the bi-Galois property of `Coend(ω₁, ω₂)` and Schauenburg's description of
  monoidal equivalences of comodule categories by bi-Galois objects (README §§7.1–7.2): the pins
  have no cotensor product `M □_H A` of a right and a left comodule (Tau Ceti has only the
  special case `TauCeti.Comodule.induced`) and no left comodule algebras (Tau Ceti's
  `TauCeti.ComoduleAlgebra` is right-sided).
* The twisting theorems (README §4.2): they are statements about the cocycle twist `H_σ` and the
  twisted monoidal structure `J^σ` on the forgetful functor, constructions whose bialgebra and
  monoidal laws are themselves theorems of §4.2 and are absent from the pins.
-/

namespace TauCetiRoadmap.NonsymmetricTannakaReconstruction

open CategoryTheory Limits MonoidalCategory Coalgebra
open scoped TensorProduct

universe u v

/-! ## Layer 1: coalgebra reconstruction and its functoriality -/

section Abelian

variable (k : Type u) [Field k]

/-- An equivalence of finite comodule categories compatible with the forgetful functors is
isomorphic to corestriction along a coalgebra isomorphism. README §1.2; built on EGNO,
Theorem 1.10.1. -/
theorem exists_coalgEquiv_of_equivalence (B B' : Type u) [AddCommGroup B] [Module k B]
    [Coalgebra k B] [AddCommGroup B'] [Module k B'] [Coalgebra k B']
    (E : TauCeti.FGComoduleCat.{u, u, u} k B ≌ TauCeti.FGComoduleCat.{u, u, u} k B')
    (α : E.functor ⋙ forget₂ _ (ModuleCat k) ≅ forget₂ _ (ModuleCat k)) :
    ∃ e : B ≃ₗc[k] B',
      Nonempty (E.functor ≅ TauCeti.FGComoduleCat.corestrict (e : B →ₗc[k] B')) := by
  sorry

/-- A coalgebra map along which corestriction is an equivalence is bijective. README §1.2. -/
theorem bijective_of_corestrict_isEquivalence (B B' : Type u) [AddCommGroup B] [Module k B]
    [Coalgebra k B] [AddCommGroup B'] [Module k B'] [Coalgebra k B'] (f : B →ₗc[k] B')
    [(TauCeti.FGComoduleCat.corestrict.{u, u, u, u} f).IsEquivalence] :
    Function.Bijective f := by
  sorry

/-- The ind-completion of finite comodules is the category of all comodules, by an equivalence
whose restriction along `Ind.yoneda` is the inclusion of finite comodules. README §1.4; using
EGNO, Exercise 1.9.4(ii). -/
theorem exists_ind_equivalence_comoduleCat (B : Type u) [AddCommGroup B] [Module k B]
    [Coalgebra k B] :
    ∃ E : Ind (TauCeti.FGComoduleCat.{u, u, u} k B) ≌ TauCeti.ComoduleCat.{u, u, u} k B,
      Nonempty (Ind.yoneda ⋙ E.functor ≅ TauCeti.FGComoduleCat.incl) := by
  sorry

end Abelian

/-! ## Layer 2: monoidal fiber functors, bialgebras and Hopf algebras -/

section Monoidal

variable (k : Type u) [Field k]

/-- **Bialgebra reconstruction.** An essentially small `k`-linear abelian monoidal category
with a monoidal fiber functor is monoidally equivalent to finite right comodules over a
bialgebra, compatibly with the fiber functor by a monoidal natural isomorphism. No symmetry,
braiding or rigidity is assumed, and the bialgebra need not be commutative. README §2.2, the case
`R = k` of the bialgebroid reconstruction of §2.0; EGNO, Theorem 5.4.1(1). -/
theorem bialgebra_reconstruction (C : Type v) [Category.{u} C] [EssentiallySmall.{u} C]
    [Abelian C] [Linear k C] [MonoidalCategory C] [MonoidalPreadditive C]
    [MonoidalLinear k C]
    (ω : C ⥤ FGModuleCat k) [ω.Monoidal] [ω.Additive] [ω.Linear k] [ω.Faithful]
    [PreservesFiniteLimits ω] [PreservesFiniteColimits ω] :
    ∃ (H : Type u) (_ : Ring H) (_ : Bialgebra k H)
      (E : C ≌ TauCeti.FGComoduleCat.{u, u, u} k H) (_ : E.functor.Monoidal)
      (α : E.functor ⋙ forget₂ _ (SemimoduleCat.{u} k) ≅
        (ω ⋙ forget₂ _ (ModuleCat.{u} k)) ⋙ ModuleCat.equivalenceSemimoduleCat.functor),
      NatTrans.IsMonoidal α.hom := by
  sorry

/-- **Antipode from duals.** A bialgebra over a field whose finite right comodules have
(Mathlib) right duals has an antipode satisfying both convolution identities. No
commutativity is assumed. README §2.3; EGNO, Proposition 5.3.1 and Theorem 5.4.1(2). -/
theorem exists_antipode_of_rightRigid (B : Type u) [Ring B] [Bialgebra k B]
    [RightRigidCategory (TauCeti.FGComoduleCat.{u, u, u} k B)] :
    ∃ S : B →ₗ[k] B,
      LinearMap.mul' k B ∘ₗ S.rTensor B ∘ₗ Coalgebra.comul =
        (Algebra.linearMap k B) ∘ₗ Coalgebra.counit ∧
      LinearMap.mul' k B ∘ₗ S.lTensor B ∘ₗ Coalgebra.comul =
        (Algebra.linearMap k B) ∘ₗ Coalgebra.counit := by
  sorry

/-- **Both duals and a bijective antipode.** For a Hopf algebra over a field, the antipode is
bijective exactly when every finite right comodule also has a (Mathlib) left dual.
README §2.4; EGNO, Corollary 5.3.7 and Theorem 5.4.1(3). -/
theorem antipode_bijective_iff_hasLeftDual (H : Type u) [Ring H] [HopfAlgebra k H] :
    Function.Bijective (HopfAlgebra.antipode k : H →ₗ[k] H) ↔
      Nonempty (∀ M : TauCeti.FGComoduleCat.{u, u, u} k H, HasLeftDual M) := by
  sorry

/-- **Tensor automorphisms of a nonsymmetric fiber.** For a Hopf algebra over a field, not
necessarily commutative, algebra-valued points act bijectively on tensor automorphisms of
scalar extension of finite comodules. README §2.5; using Joyal–Street, §8, Proposition 3. -/
theorem fgPointTensorIsoHom_bijective (H : Type u) [Ring H] [HopfAlgebra k H]
    (A : Type u) [CommRing A] [Algebra k A] :
    Function.Bijective (TauCeti.Tannaka.fgPointTensorIsoHom k H A) := by
  sorry

end Monoidal

/-! ## Layer 3: braidings and coquasitriangular structures -/

section Braided

variable (k : Type u) [Field k]

/-- A **coquasitriangular structure** (universal `r`-form) on a bialgebra `H`: a
convolution-invertible bilinear form `r` with `r(x y, z) = r(x, z₁) r(y, z₂)`,
`r(x, y z) = r(x₂, y) r(x₁, z)` and `r(x₁, y₁) x₂ y₂ = y₁ x₁ r(x₂, y₂)`, where `Δ x = x₁ ⊗ x₂`
is written through a chosen representation `ℛ k x` (the sums do not depend on the choice).
README, Conventions and §3.1. -/
structure CoquasitriangularStructure (H : Type u) [Ring H] [Bialgebra k H] where
  /-- The bilinear form `r : H ⊗ H → k`. -/
  r : H ⊗[k] H →ₗ[k] k
  /-- `r` is invertible in the convolution algebra. -/
  isUnit_toConv : IsUnit (WithConv.toConv r)
  /-- `r(x y, z) = r(x, z₁) r(y, z₂)`. -/
  mul_left (x y z : H) :
    r ((x * y) ⊗ₜ z) =
      ∑ i ∈ (ℛ k z).index, r (x ⊗ₜ (ℛ k z).left i) * r (y ⊗ₜ (ℛ k z).right i)
  /-- `r(x, y z) = r(x₂, y) r(x₁, z)`. -/
  mul_right (x y z : H) :
    r (x ⊗ₜ (y * z)) =
      ∑ i ∈ (ℛ k x).index, r ((ℛ k x).right i ⊗ₜ y) * r ((ℛ k x).left i ⊗ₜ z)
  /-- `r(x₁, y₁) x₂ y₂ = y₁ x₁ r(x₂, y₂)`. -/
  comm (x y : H) :
    ∑ i ∈ (ℛ k x).index, ∑ j ∈ (ℛ k y).index,
        r ((ℛ k x).left i ⊗ₜ (ℛ k y).left j) • ((ℛ k x).right i * (ℛ k y).right j) =
      ∑ i ∈ (ℛ k x).index, ∑ j ∈ (ℛ k y).index,
        r ((ℛ k x).right i ⊗ₜ (ℛ k y).right j) • ((ℛ k y).left j * (ℛ k x).left i)

/-- **Braidings are coquasitriangular structures.** For a bialgebra `H` over a field, not
necessarily commutative, braidings on the monoidal category of finite right comodules
correspond bijectively to coquasitriangular structures on `H`, the braiding attached to `r`
being `c(m ⊗ n) = r(m₁, n₁) n₀ ⊗ m₀`. README §§3.1–3.2; Joyal–Street, §10, Proposition 3. -/
theorem exists_equiv_coquasitriangularStructure_braidedCategory (H : Type u) [Ring H]
    [Bialgebra k H] :
    ∃ e : CoquasitriangularStructure k H ≃
        BraidedCategory (TauCeti.FGComoduleCat.{u, u, u} k H),
      ∀ (ρ : CoquasitriangularStructure k H) (M N : TauCeti.FGComoduleCat.{u, u, u} k H)
        (m : M) (n : N),
        ((e ρ).braiding M N).hom (m ⊗ₜ[k] n) =
          TensorProduct.rid k (N ⊗[k] M)
            (TensorProduct.map (TensorProduct.comm k M N).toLinearMap ρ.r
              (TensorProduct.tensorTensorTensorComm k M H N H
                (TauCeti.Comodule.coact (R := k) (C := H) m ⊗ₜ[k]
                  TauCeti.Comodule.coact (R := k) (C := H) n))) := by
  sorry

/-- A braided monoidal fiber functor on a braided category (into vector spaces with the
ordinary flip) makes the reconstructed bialgebra commutative. Rigidity and symmetry of `C`
are not assumed. README §3.3. -/
theorem bialgebra_reconstruction_commutative_of_braided (C : Type v) [Category.{u} C]
    [EssentiallySmall.{u} C] [Abelian C] [Linear k C] [MonoidalCategory C]
    [MonoidalPreadditive C] [MonoidalLinear k C] [BraidedCategory C]
    (ω : C ⥤ FGModuleCat k) [ω.Braided] [ω.Additive] [ω.Linear k] [ω.Faithful]
    [PreservesFiniteLimits ω] [PreservesFiniteColimits ω] :
    ∃ (H : Type u) (_ : CommRing H) (_ : Bialgebra k H)
      (E : C ≌ TauCeti.FGComoduleCat.{u, u, u} k H) (_ : E.functor.Monoidal)
      (α : E.functor ⋙ forget₂ _ (SemimoduleCat.{u} k) ≅
        (ω ⋙ forget₂ _ (ModuleCat.{u} k)) ⋙ ModuleCat.equivalenceSemimoduleCat.functor),
      NatTrans.IsMonoidal α.hom := by
  sorry

end Braided

/-! ## Layer 5: gradings -/

section Graded

variable (k : Type u) [Field k] (Γ : Type u) [CommGroup Γ]

/-- **Graded reconstruction.** A monoidal functor to finite `Γ`-graded vector spaces, presented
as finite comodules over the group algebra `k[Γ]`, whose underlying vector-space functor is a
fiber functor (in particular `k`-linear), is the corestriction along a bialgebra map `H → k[Γ]`
of the forgetful functor of a bialgebra reconstruction: the monoidal comparison of the
underlying functors has components that are morphisms of graded spaces. README §5.1. -/
theorem graded_bialgebra_reconstruction (C : Type v) [Category.{u} C]
    [EssentiallySmall.{u} C] [Abelian C] [Linear k C] [MonoidalCategory C]
    [MonoidalPreadditive C] [MonoidalLinear k C]
    (ω : C ⥤ TauCeti.FGComoduleCat.{u, u, u} k (MonoidAlgebra k Γ)) [ω.Monoidal]
    [(ω ⋙ forget₂ _ (ModuleCat k)).Additive] [(ω ⋙ forget₂ _ (ModuleCat k)).Linear k]
    [(ω ⋙ forget₂ _ (ModuleCat k)).Faithful]
    [PreservesFiniteLimits (ω ⋙ forget₂ _ (ModuleCat k))]
    [PreservesFiniteColimits (ω ⋙ forget₂ _ (ModuleCat k))] :
    ∃ (H : Type u) (_ : Ring H) (_ : Bialgebra k H) (π : H →ₐc[k] MonoidAlgebra k Γ)
      (E : C ≌ TauCeti.FGComoduleCat.{u, u, u} k H) (_ : E.functor.Monoidal)
      (α : E.functor ⋙ forget₂ _ (SemimoduleCat.{u} k) ≅ ω ⋙ forget₂ _ (SemimoduleCat.{u} k)),
      NatTrans.IsMonoidal α.hom ∧
        ∀ X : C, ∃ f : (TauCeti.FGComoduleCat.corestrict
            (π : H →ₗc[k] MonoidAlgebra k Γ)).obj (E.functor.obj X) ⟶ ω.obj X,
          (forget₂ _ (SemimoduleCat.{u} k)).map f = α.hom.app X := by
  sorry

end Graded

/-! ## Layer 6: subcategories, quotients and the pro-finite structure -/

section Quotients

variable (k : Type u) [Field k]

/-- A coalgebra map is injective exactly when corestriction along it is full and its
essential image is closed under subobjects, in the strong sense that every subobject of an
image is the image of a subobject. README §6.1; Deligne–Milne, Proposition 2.21(a). -/
theorem injective_iff_full_and_subobject_closed (B B' : Type u) [AddCommGroup B]
    [Module k B] [Coalgebra k B] [AddCommGroup B'] [Module k B'] [Coalgebra k B']
    (f : B →ₗc[k] B') :
    Function.Injective f ↔
      (TauCeti.FGComoduleCat.corestrict.{u, u, u, u} f).Full ∧
        ∀ (X : TauCeti.FGComoduleCat.{u, u, u} k B)
          (Y : TauCeti.FGComoduleCat.{u, u, u} k B')
          (i : Y ⟶ (TauCeti.FGComoduleCat.corestrict f).obj X), Mono i →
          ∃ (Z : TauCeti.FGComoduleCat.{u, u, u} k B) (j : Z ⟶ X) (_ : Mono j)
            (e : (TauCeti.FGComoduleCat.corestrict f).obj Z ≅ Y),
            e.hom ≫ i = (TauCeti.FGComoduleCat.corestrict f).map j := by
  sorry

/-- A coalgebra map is surjective exactly when every finite comodule of the target is a
quotient of a subobject of a corestricted comodule. Every object, not only every simple one,
is required to be such a subquotient (README, Conventions). README §6.1; EGNO, Exercise 1.9.6,
in that form; Deligne–Milne, Proposition 2.21(b), for commutative Hopf algebras. -/
theorem surjective_iff_forall_subquotient (B B' : Type u) [AddCommGroup B]
    [Module k B] [Coalgebra k B] [AddCommGroup B'] [Module k B'] [Coalgebra k B']
    (f : B →ₗc[k] B') :
    Function.Surjective f ↔
      ∀ Y : TauCeti.FGComoduleCat.{u, u, u} k B',
        ∃ (X : TauCeti.FGComoduleCat.{u, u, u} k B)
          (S : TauCeti.FGComoduleCat.{u, u, u} k B')
          (i : S ⟶ (TauCeti.FGComoduleCat.corestrict f).obj X) (p : S ⟶ Y),
          Mono i ∧ Epi p := by
  sorry

/-- **Closed-subgroup theorem.** Let `H` be a commutative Hopf algebra over a field, `D` an
essentially small `k`-linear abelian monoidal category with right duals and a monoidal fiber
functor `ω`, and `F : FGComoduleCat k H ⥤ D` an exact monoidal functor with a monoidal
isomorphism `F ⋙ ω ≅ forget`. If every object of `D` is a subquotient of some `F(X)`, then the
reconstructed Hopf algebra of `(D, ω)` is a commutative quotient `H'` of `H` by a surjective
bialgebra map `π`, and `F` becomes corestriction along `π`: `D` is the representation category
of the closed subgroup scheme `Spec H'` of `Spec H`, and `F` is restriction to it. README §6.3. -/
theorem exists_closed_subgroup_of_surjective (H : Type u) [CommRing H] [HopfAlgebra k H]
    (D : Type v) [Category.{u} D] [EssentiallySmall.{u} D] [Abelian D] [Linear k D]
    [MonoidalCategory D] [MonoidalPreadditive D] [MonoidalLinear k D] [RightRigidCategory D]
    (ω : D ⥤ FGModuleCat k) [ω.Monoidal] [ω.Additive] [ω.Linear k] [ω.Faithful]
    [PreservesFiniteLimits ω] [PreservesFiniteColimits ω]
    (F : TauCeti.FGComoduleCat.{u, u, u} k H ⥤ D) [F.Monoidal] [F.Additive]
    [PreservesFiniteLimits F] [PreservesFiniteColimits F]
    (θ : F ⋙ (ω ⋙ forget₂ _ (ModuleCat.{u} k)) ⋙ ModuleCat.equivalenceSemimoduleCat.functor ≅
      forget₂ _ (SemimoduleCat.{u} k)) [NatTrans.IsMonoidal θ.hom]
    (hF : ∀ Y : D, ∃ (X : TauCeti.FGComoduleCat.{u, u, u} k H) (S : D) (i : S ⟶ F.obj X)
      (p : S ⟶ Y), Mono i ∧ Epi p) :
    ∃ (H' : Type u) (_ : CommRing H') (_ : HopfAlgebra k H') (π : H →ₐc[k] H'),
      Function.Surjective π ∧
      ∃ (E : D ≌ TauCeti.FGComoduleCat.{u, u, u} k H') (_ : E.functor.Monoidal)
        (α : E.functor ⋙ forget₂ _ (SemimoduleCat.{u} k) ≅
          (ω ⋙ forget₂ _ (ModuleCat.{u} k)) ⋙ ModuleCat.equivalenceSemimoduleCat.functor)
        (β : F ⋙ E.functor ⋙ forget₂ _ (SemimoduleCat.{u} k) ≅
          forget₂ _ (SemimoduleCat.{u} k)),
        NatTrans.IsMonoidal α.hom ∧ NatTrans.IsMonoidal β.hom ∧
          ∀ X : TauCeti.FGComoduleCat.{u, u, u} k H,
            ∃ f : E.functor.obj (F.obj X) ⟶
                (TauCeti.FGComoduleCat.corestrict (π : H →ₗc[k] H')).obj X,
              (forget₂ _ (SemimoduleCat.{u} k)).map f = β.hom.app X := by
  sorry

end Quotients

end TauCetiRoadmap.NonsymmetricTannakaReconstruction
