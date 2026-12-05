module

public import Mathlib.Algebra.Category.FGModuleCat.Basic
public import Mathlib.CategoryTheory.Abelian.Basic
public import Mathlib.CategoryTheory.EssentiallySmall
public import Mathlib.CategoryTheory.Limits.Indization.Category
public import Mathlib.CategoryTheory.Monoidal.Braided.Basic
public import Mathlib.CategoryTheory.Monoidal.Linear
public import Mathlib.CategoryTheory.Monoidal.Rigid.Basic
public import Mathlib.RingTheory.Bialgebra.MonoidAlgebra
public import Mathlib.RingTheory.Coalgebra.Equiv
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import TauCeti.Algebra.AlgebraicGroup.Representation.Tannaka.Monoidal
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.Abelian
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.Corestrict
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.Monoidal
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.Preadditive
public import TauCeti.Algebra.Coalgebra.Comodule.Finite.RightRigid

/-!
# Nonsymmetric Tannaka reconstruction: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is
`README.md`. The statements here suggest Lean forms for particular milestones, so that
contributors and reviewers converge on names and signatures; discharging all of them
finishes neither a layer nor the roadmap. `sorry` is allowed in this human-owned roadmap
library: these are goals, not proofs.

Conventions (README, Conventions). A *fiber functor* on an essentially small `k`-linear
abelian category `C` is a `k`-linear functor `ω : C ⥤ FGModuleCat k` that is faithful and
exact (preserves finite limits and finite colimits). A *monoidal* fiber functor is in addition
strong monoidal (`ω.Monoidal`). Comodules are Tau Ceti's finitely generated *right*
comodules `TauCeti.FGComoduleCat k H`. A Hopf algebra is Mathlib's `HopfAlgebra`, whose
antipode need not be bijective. Mathlib's right dual `Xᘁ`, with coevaluation
`𝟙_ C ⟶ X ⊗ Xᘁ` and evaluation `Xᘁ ⊗ X ⟶ 𝟙_ C`, is the left dual `X*` of EGNO.

The monoidal structure on the forgetful functor `FGComoduleCat k H ⥤ ModuleCat k` for a
noncommutative bialgebra `H` is itself a target of README §0.1; until it exists the
statements below record the fiber comparison as an isomorphism of underlying functors, and
README §2.2 requires that isomorphism to be monoidal.
-/

public section

namespace TauCetiRoadmap.NonsymmetricTannakaReconstruction

open CategoryTheory Limits MonoidalCategory

universe u v

section Abelian

variable (k : Type u) [Field k]

/-- An equivalence of finite comodule categories over the forgetful functors is induced by a
unique coalgebra isomorphism. README §1.2; EGNO, Theorem 1.10.1. -/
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
quotient of a subobject of a corestricted comodule. README §6.1; EGNO, Exercise 1.9.6. -/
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

/-- The ind-completion of finite comodules is the category of all comodules. README §1.4;
EGNO, Exercise 1.9.4. -/
theorem nonempty_ind_equivalence_comoduleCat (B : Type u) [AddCommGroup B] [Module k B]
    [Coalgebra k B] :
    Nonempty (Ind (TauCeti.FGComoduleCat.{u, u, u} k B) ≌
      TauCeti.ComoduleCat.{u, u, u} k B) := by
  sorry

end Abelian

section Monoidal

variable (k : Type u) [Field k]

/-- **Bialgebra reconstruction.** An essentially small `k`-linear abelian monoidal category
with a monoidal fiber functor is monoidally equivalent to finite right comodules over a
bialgebra, compatibly with the fiber functor. No symmetry, braiding or rigidity is assumed,
and the bialgebra need not be commutative. README §2.2; EGNO, Theorem 5.4.1(1). -/
theorem bialgebra_reconstruction (C : Type v) [Category.{u} C] [EssentiallySmall.{u} C]
    [Abelian C] [Linear k C] [MonoidalCategory C] [MonoidalPreadditive C]
    [MonoidalLinear k C]
    (ω : C ⥤ FGModuleCat k) [ω.Monoidal] [ω.Additive] [ω.Linear k] [ω.Faithful]
    [PreservesFiniteLimits ω] [PreservesFiniteColimits ω] :
    ∃ (H : Type u) (_ : Ring H) (_ : Bialgebra k H)
      (E : C ≌ TauCeti.FGComoduleCat.{u, u, u} k H) (_ : E.functor.Monoidal),
      Nonempty (E.functor ⋙ forget₂ _ (ModuleCat k) ≅ ω ⋙ forget₂ _ (ModuleCat k)) := by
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
scalar extension of finite comodules. README §2.5; Saavedra Rivano, Ch. II, §2. -/
theorem fgPointTensorIsoHom_bijective (H : Type u) [Ring H] [HopfAlgebra k H]
    (A : Type u) [CommRing A] [Algebra k A] :
    Function.Bijective (TauCeti.Tannaka.fgPointTensorIsoHom k H A) := by
  sorry

end Monoidal

section Braided

variable (k : Type u) [Field k]

/-- A braided monoidal fiber functor on a braided category (into vector spaces with the
ordinary flip) makes the reconstructed bialgebra commutative. Rigidity and symmetry of `C`
are not assumed. README §3.3. -/
theorem bialgebra_reconstruction_commutative_of_braided (C : Type v) [Category.{u} C]
    [EssentiallySmall.{u} C] [Abelian C] [Linear k C] [MonoidalCategory C]
    [MonoidalPreadditive C] [MonoidalLinear k C] [BraidedCategory C]
    (ω : C ⥤ FGModuleCat k) [ω.Braided] [ω.Additive] [ω.Linear k] [ω.Faithful]
    [PreservesFiniteLimits ω] [PreservesFiniteColimits ω] :
    ∃ (H : Type u) (_ : CommRing H) (_ : Bialgebra k H)
      (E : C ≌ TauCeti.FGComoduleCat.{u, u, u} k H) (_ : E.functor.Monoidal),
      Nonempty (E.functor ⋙ forget₂ _ (ModuleCat k) ≅ ω ⋙ forget₂ _ (ModuleCat k)) := by
  sorry

end Braided

section Graded

variable (k : Type u) [Field k] (Γ : Type u) [CommGroup Γ]

/-- **Graded reconstruction.** A monoidal functor to finite `Γ`-graded vector spaces, presented
as finite comodules over the group algebra `k[Γ]`, whose underlying vector-space functor is a
fiber functor, is the corestriction along a bialgebra map `H → k[Γ]` of the forgetful functor
of a bialgebra reconstruction. README §5.1. -/
theorem graded_bialgebra_reconstruction (C : Type v) [Category.{u} C]
    [EssentiallySmall.{u} C] [Abelian C] [Linear k C] [MonoidalCategory C]
    [MonoidalPreadditive C] [MonoidalLinear k C]
    (ω : C ⥤ TauCeti.FGComoduleCat.{u, u, u} k (MonoidAlgebra k Γ)) [ω.Monoidal]
    [(ω ⋙ forget₂ _ (ModuleCat k)).Additive] [(ω ⋙ forget₂ _ (ModuleCat k)).Faithful]
    [PreservesFiniteLimits (ω ⋙ forget₂ _ (ModuleCat k))]
    [PreservesFiniteColimits (ω ⋙ forget₂ _ (ModuleCat k))] :
    ∃ (H : Type u) (_ : Ring H) (_ : Bialgebra k H) (π : H →ₐc[k] MonoidAlgebra k Γ)
      (E : C ≌ TauCeti.FGComoduleCat.{u, u, u} k H) (_ : E.functor.Monoidal),
      Nonempty (E.functor ⋙ TauCeti.FGComoduleCat.corestrict (π : H →ₗc[k] MonoidAlgebra k Γ)
        ≅ ω) := by
  sorry

end Graded

end TauCetiRoadmap.NonsymmetricTannakaReconstruction

end
