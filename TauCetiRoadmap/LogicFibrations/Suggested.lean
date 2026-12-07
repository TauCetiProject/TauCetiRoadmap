/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib

/-!
# Logic fibrations: target signatures

The roadmap is README.md; this file is not the roadmap. These are suggested
forms, not an exhaustive checklist. The markdown specifies all required results.

Everything is stated for a functor `p` with Mathlib's `[p.IsFibered]` and an arbitrary
`[HasFibers p]`. Every definition has a body: the reindexing functor of Layer 0.1 is built from
`HasFibers.mkPullback`, `HasFibers.pullbackMap` and `HasFibers.inducedMap`, its coherence
isomorphisms of Layer 0.2 from the universal property of cartesian lifts, and the
Beck–Chevalley comparisons of Layer 2.2 from Mathlib's `mateEquiv`. The Frobenius comparison of
Layer 2.4 is Mathlib's `frobeniusMorphism` for the adjunction `∐_u ⊣ u^*`. Finite products in
the fibres are chosen, by a `CartesianMonoidalCategory` instance on each fibre, from Layer 2.4
on, and exponentials by `MonoidalClosed`.

Headline theorems stated here: the mate correspondence of 2.3
(`isIso_coproduct_bcMap_iff_isIso_product_bcMap`, proved from Mathlib's
`iterated_mateEquiv_conjugateEquiv`), Frobenius against exponentials of 2.5
(`CoproductAlong.isFrobenius_iff_isIso_expComparison`, which is Mathlib's
`frobeniusMorphism_iso_of_expComparison_iso` and `expComparison_iso_of_frobeniusMorphism_iso`
for a reindexing functor), Lawvere's theorem of 3.3 (`nonempty_coproductAlong`,
`isFrobenius_coproductAlong` and `nonempty_lawvereFormula_adj`, the last for the formula with the
factors of the base product exchanged), and the recognition theorem of 4.2 in its three parts.

The reindexing functors and their identity and composition isomorphisms are targets of the roadmap
FunctorOfPoints (1.1); they are given bodies here, in the form for an arbitrary `HasFibers`
instance, because the headline statements need them.

Headline theorems not stated here, with the carrier each one lacks:

* The examples of Layer 5: they need the fibration `∫ P` of an indexed preorder `P` of 5.1 and
  the comparison of its reindexing with `P.map`. The Beck–Chevalley identity for
  `Subobject.exists` and `Subobject.pullback` in a regular category, which 5.3 uses, is a target
  of the roadmap BicategoriesOfRelations and is not restated.
* Soundness, 6.5: it needs the derivability relation of 6.2 and the interpretation of 6.3,
  a recursion over `Formula` into the fibres. Only the syntax of 6.1 is given here.
-/

universe v₁ u₁ v₂ u₂ w

namespace TauCetiRoadmap.LogicFibrations

open CategoryTheory Functor Limits

section Fibration

variable {𝒮 : Type u₁} {𝒳 : Type u₂} [Category.{v₁} 𝒮] [Category.{v₂} 𝒳]
variable (p : 𝒳 ⥤ 𝒮) [HasFibers p]

/-- Two morphisms of a fibre into the domain of a cartesian morphism agree when their
composites with it agree. -/
theorem fib_hom_ext_of_isCartesian {I J : 𝒮} (u : I ⟶ J) {a : 𝒳} {b b' : HasFibers.Fib p I}
    (ψ : (HasFibers.ι I).obj b' ⟶ a) [p.IsCartesian u ψ] (f g : b ⟶ b')
    (h : (HasFibers.ι I).map f ≫ ψ = (HasFibers.ι I).map g ≫ ψ) : f = g :=
  HasFibers.Fib.hom_ext (IsCartesian.ext p u ψ _ _ h)

variable [p.IsFibered]

/-- Layer 0.1: reindexing along `u : I ⟶ J`, from the fibre over `J` to the fibre over `I`. On
objects it is the domain of the chosen cartesian lift, on morphisms the induced vertical map. -/
noncomputable def reindex {I J : 𝒮} (u : I ⟶ J) : HasFibers.Fib p J ⥤ HasFibers.Fib p I where
  obj Y := HasFibers.mkPullback u (HasFibers.proj_eq Y)
  map {Y Y'} f :=
    HasFibers.inducedMap u (HasFibers.pullbackMap u (HasFibers.proj_eq Y'))
      (HasFibers.pullbackMap u (HasFibers.proj_eq Y) ≫ (HasFibers.ι J).map f)
  map_id Y := by
    apply fib_hom_ext_of_isCartesian p u (HasFibers.pullbackMap u (HasFibers.proj_eq Y))
    simp [HasFibers.inducedMap_comp]
  map_comp {X Y Z} f g := by
    apply fib_hom_ext_of_isCartesian p u (HasFibers.pullbackMap u (HasFibers.proj_eq Z))
    simp [HasFibers.inducedMap_comp, HasFibers.inducedMap_comp_assoc]

/-- Layer 0.1: the chosen cartesian lift `u^* Y ⟶ Y` over `u`. -/
noncomputable def reindexLift {I J : 𝒮} (u : I ⟶ J) (Y : HasFibers.Fib p J) :
    (HasFibers.ι I).obj ((reindex p u).obj Y) ⟶ (HasFibers.ι J).obj Y :=
  HasFibers.pullbackMap u (HasFibers.proj_eq Y)

/-- Layer 0.1: the chosen lift is cartesian. -/
instance reindexLift_isCartesian {I J : 𝒮} (u : I ⟶ J) (Y : HasFibers.Fib p J) :
    p.IsCartesian u (reindexLift p u Y) :=
  inferInstanceAs (p.IsCartesian u (HasFibers.pullbackMap u (HasFibers.proj_eq Y)))

/-- Layer 0.1: the chosen lift of an identity is an isomorphism. -/
instance reindexLift_id_isIso (I : 𝒮) (Y : HasFibers.Fib p I) : IsIso (reindexLift p (𝟙 I) Y) :=
  IsStronglyCartesian.isIso_of_base_isIso p (𝟙 I) (reindexLift p (𝟙 I) Y)

/-- Layer 0.1: the cartesian lifts are natural in `Y`. -/
@[reassoc (attr := simp)]
theorem reindex_map_comp_reindexLift {I J : 𝒮} (u : I ⟶ J) {Y Y' : HasFibers.Fib p J}
    (f : Y ⟶ Y') :
    (HasFibers.ι I).map ((reindex p u).map f) ≫ reindexLift p u Y' =
      reindexLift p u Y ≫ (HasFibers.ι J).map f :=
  HasFibers.inducedMap_comp u (HasFibers.pullbackMap u (HasFibers.proj_eq Y'))
      (HasFibers.pullbackMap u (HasFibers.proj_eq Y) ≫ (HasFibers.ι J).map f)

/-- Layer 0.2: reindexing along an identity. Its components are the cartesian lifts of `𝟙 I`,
which are isomorphisms. -/
noncomputable def reindexId (I : 𝒮) : reindex p (𝟙 I) ≅ 𝟭 (HasFibers.Fib p I) :=
  NatIso.ofComponents
    (fun Y => HasFibers.Fib.isoMk (asIso (reindexLift p (𝟙 I) Y))
      (inferInstanceAs (p.IsHomLift (𝟙 I) (reindexLift p (𝟙 I) Y))))
    (fun f => by
      apply HasFibers.Fib.hom_ext
      simp)

/-- Layer 0.2: the comparison `(u ≫ v)^* Z ⟶ u^* v^* Z`, induced by the composite of the
cartesian lifts of `u` and `v`. -/
noncomputable def reindexCompHom {I J K : 𝒮} (u : I ⟶ J) (v : J ⟶ K) (Z : HasFibers.Fib p K) :
    (reindex p (u ≫ v)).obj Z ⟶ (reindex p u).obj ((reindex p v).obj Z) :=
  HasFibers.inducedMap (u ≫ v)
    (reindexLift p u ((reindex p v).obj Z) ≫ reindexLift p v Z) (reindexLift p (u ≫ v) Z)

/-- Layer 0.2: the comparison `u^* v^* Z ⟶ (u ≫ v)^* Z`, induced by the cartesian lift of
`u ≫ v`. -/
noncomputable def reindexCompInv {I J K : 𝒮} (u : I ⟶ J) (v : J ⟶ K) (Z : HasFibers.Fib p K) :
    (reindex p u).obj ((reindex p v).obj Z) ⟶ (reindex p (u ≫ v)).obj Z :=
  HasFibers.inducedMap (u ≫ v) (reindexLift p (u ≫ v) Z)
    (reindexLift p u ((reindex p v).obj Z) ≫ reindexLift p v Z)

/-- Layer 0.2: the characterisation of `reindexComp` by the cartesian lifts. -/
@[reassoc (attr := simp)]
theorem reindexCompHom_comp {I J K : 𝒮} (u : I ⟶ J) (v : J ⟶ K) (Z : HasFibers.Fib p K) :
    (HasFibers.ι I).map (reindexCompHom p u v Z) ≫
      reindexLift p u ((reindex p v).obj Z) ≫ reindexLift p v Z = reindexLift p (u ≫ v) Z :=
  HasFibers.inducedMap_comp (u ≫ v) (reindexLift p u ((reindex p v).obj Z) ≫ reindexLift p v Z) _

/-- Layer 0.2: the characterisation of the inverse of `reindexComp` by the cartesian lifts. -/
@[reassoc (attr := simp)]
theorem reindexCompInv_comp {I J K : 𝒮} (u : I ⟶ J) (v : J ⟶ K) (Z : HasFibers.Fib p K) :
    (HasFibers.ι I).map (reindexCompInv p u v Z) ≫ reindexLift p (u ≫ v) Z =
      reindexLift p u ((reindex p v).obj Z) ≫ reindexLift p v Z :=
  HasFibers.inducedMap_comp (u ≫ v) (reindexLift p (u ≫ v) Z) _

/-- Layer 0.2: reindexing along a composite, contravariantly. -/
noncomputable def reindexComp {I J K : 𝒮} (u : I ⟶ J) (v : J ⟶ K) :
    reindex p (u ≫ v) ≅ reindex p v ⋙ reindex p u :=
  NatIso.ofComponents
    (fun Z =>
      { hom := reindexCompHom p u v Z
        inv := reindexCompInv p u v Z
        hom_inv_id := by
          apply fib_hom_ext_of_isCartesian p (u ≫ v) (reindexLift p (u ≫ v) Z)
          simp
        inv_hom_id := by
          apply fib_hom_ext_of_isCartesian p (u ≫ v)
            (reindexLift p u ((reindex p v).obj Z) ≫ reindexLift p v Z)
          simp })
    (fun {Z Z'} f => by
      apply fib_hom_ext_of_isCartesian p (u ≫ v)
        (reindexLift p u ((reindex p v).obj Z') ≫ reindexLift p v Z')
      simp)

/-- Layer 0.2: reindexing along equal maps. -/
noncomputable def reindexCongr {I J : 𝒮} {u u' : I ⟶ J} (h : u = u') : reindex p u ≅ reindex p u' :=
  eqToIso (by rw [h])

/-- Layer 0.2: the isomorphism `u^* ⋙ r^* ≅ s^* ⋙ v^*` of a commuting square `r ≫ u = v ≫ s`,
the input to both Beck–Chevalley comparisons. -/
noncomputable def reindexSquare {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J} {s : L ⟶ J}
    (w : r ≫ u = v ≫ s) : reindex p u ⋙ reindex p r ≅ reindex p s ⋙ reindex p v :=
  (reindexComp p r u).symm ≪≫ reindexCongr p w ≪≫ reindexComp p v s


/-- Layer 0.3: a preorder fibration has thin fibres. -/
class IsPreorderFibration : Prop where
  thin (I : 𝒮) : Quiver.IsThin (HasFibers.Fib p I)

/-- Layer 0.3: for a fibration, thin fibres are the same as faithfulness. -/
theorem isPreorderFibration_iff_faithful : IsPreorderFibration p ↔ p.Faithful :=
  sorry

/-- Layer 1.1: fibred finite products. -/
class HasFibredFiniteProducts : Prop where
  hasFiniteProducts (I : 𝒮) : HasFiniteProducts (HasFibers.Fib p I)
  preservesFiniteProducts {I J : 𝒮} (u : I ⟶ J) : PreservesFiniteProducts (reindex p u)

/-- Layer 1.2: fibred finite coproducts. -/
class HasFibredFiniteCoproducts : Prop where
  hasFiniteCoproducts (I : 𝒮) : HasFiniteCoproducts (HasFibers.Fib p I)
  preservesFiniteCoproducts {I J : 𝒮} (u : I ⟶ J) : PreservesFiniteCoproducts (reindex p u)

attribute [instance] HasFibredFiniteProducts.hasFiniteProducts HasFibredFiniteProducts.preservesFiniteProducts
  HasFibredFiniteCoproducts.hasFiniteCoproducts HasFibredFiniteCoproducts.preservesFiniteCoproducts

/-- Layer 2.1: a coproduct along `u` is a left adjoint to reindexing along `u`. -/
structure CoproductAlong {I J : 𝒮} (u : I ⟶ J) where
  /-- The functor `∐_u`. -/
  functor : HasFibers.Fib p I ⥤ HasFibers.Fib p J
  /-- The adjunction `∐_u ⊣ u^*`. -/
  adj : functor ⊣ reindex p u

/-- Layer 2.1: a product along `u` is a right adjoint to reindexing along `u`. -/
structure ProductAlong {I J : 𝒮} (u : I ⟶ J) where
  /-- The functor `∏_u`. -/
  functor : HasFibers.Fib p I ⥤ HasFibers.Fib p J
  /-- The adjunction `u^* ⊣ ∏_u`. -/
  adj : reindex p u ⊣ functor

variable {p}

/-- Layer 2.2: the Beck–Chevalley comparison `∐_r v^* ⟶ u^* ∐_s` of a commuting square
`r ≫ u = v ≫ s`. -/
noncomputable def CoproductAlong.bcMap {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J}
    {s : L ⟶ J} (w : r ≫ u = v ≫ s) (cr : CoproductAlong p r) (cs : CoproductAlong p s) :
    reindex p v ⋙ cr.functor ⟶ cs.functor ⋙ reindex p u :=
  (mateEquiv cs.adj cr.adj).symm (reindexSquare p w).inv

/-- Layer 2.2: the Beck–Chevalley comparison `s^* ∏_u ⟶ ∏_v r^*` of the same square. -/
noncomputable def ProductAlong.bcMap {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J}
    {s : L ⟶ J} (w : r ≫ u = v ≫ s) (pu : ProductAlong p u) (pv : ProductAlong p v) :
    pu.functor ⋙ reindex p s ⟶ reindex p r ⋙ pv.functor :=
  mateEquiv pu.adj pv.adj (reindexSquare p w).inv

/-- Layer 2.3: the two Beck–Chevalley comparisons of one square are conjugate under the
composite adjunctions `∐_s ⋙ u^* ⊣ ∏_u ⋙ s^*` and `v^* ⋙ ∐_r ⊣ r^* ⋙ ∏_v`. -/
theorem conjugateEquiv_coproduct_bcMap {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L}
    {u : I ⟶ J} {s : L ⟶ J} (w : r ≫ u = v ≫ s) (cr : CoproductAlong p r)
    (cs : CoproductAlong p s) (pu : ProductAlong p u) (pv : ProductAlong p v) :
    conjugateEquiv (cs.adj.comp pu.adj) (pv.adj.comp cr.adj) (CoproductAlong.bcMap w cr cs) =
      ProductAlong.bcMap w pu pv := by
  rw [← iterated_mateEquiv_conjugateEquiv]
  simp only [CoproductAlong.bcMap, ProductAlong.bcMap, Equiv.apply_symm_apply]

/-- Layer 2.3: for one square, Beck–Chevalley for coproducts along `r` and `s` is equivalent
to Beck–Chevalley for products along `u` and `v`. -/
theorem isIso_coproduct_bcMap_iff_isIso_product_bcMap {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L}
    {u : I ⟶ J} {s : L ⟶ J} (w : r ≫ u = v ≫ s) (cr : CoproductAlong p r)
    (cs : CoproductAlong p s) (pu : ProductAlong p u) (pv : ProductAlong p v) :
    IsIso (CoproductAlong.bcMap w cr cs) ↔ IsIso (ProductAlong.bcMap w pu pv) := by
  rw [← conjugateEquiv_coproduct_bcMap w cr cs pu pv]
  exact ⟨fun _ => inferInstance,
    fun _ => conjugateEquiv_of_iso (cs.adj.comp pu.adj) (pv.adj.comp cr.adj) _⟩

variable (p) in
/-- Layer 2.2: the square satisfies Beck–Chevalley for coproducts along its vertical maps `r`
and `s`. The condition does not depend on the chosen adjoints, so it is stated for all of them;
existence of the adjoints is a separate hypothesis. -/
def SatisfiesBeckChevalleyCoproduct {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J}
    {s : L ⟶ J} (w : r ≫ u = v ≫ s) : Prop :=
  ∀ (cr : CoproductAlong p r) (cs : CoproductAlong p s), IsIso (CoproductAlong.bcMap w cr cs)

variable (p) in
/-- Layer 2.2: the square satisfies Beck–Chevalley for products along its horizontal maps `u`
and `v`. -/
def SatisfiesBeckChevalleyProduct {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J}
    {s : L ⟶ J} (w : r ≫ u = v ≫ s) : Prop :=
  ∀ (pu : ProductAlong p u) (pv : ProductAlong p v), IsIso (ProductAlong.bcMap w pu pv)

section Frobenius

open MonoidalCategory CartesianMonoidalCategory

variable [∀ I : 𝒮, CartesianMonoidalCategory (HasFibers.Fib p I)]

/-- Layer 2.4: the Frobenius comparison, with components `∐_u (u^* Y ⊗ X) ⟶ Y ⊗ ∐_u X`. -/
noncomputable def CoproductAlong.frobeniusMap {I J : 𝒮} {u : I ⟶ J} (c : CoproductAlong p u)
    (Y : HasFibers.Fib p J) :
    tensorLeft ((reindex p u).obj Y) ⋙ c.functor ⟶ c.functor ⋙ tensorLeft Y :=
  frobeniusMorphism (reindex p u) c.adj Y

/-- Layer 2.4: the coproduct along `u` satisfies Frobenius. -/
def CoproductAlong.IsFrobenius {I J : 𝒮} {u : I ⟶ J} (c : CoproductAlong p u) : Prop :=
  ∀ Y : HasFibers.Fib p J, IsIso (c.frobeniusMap Y)

variable (p) in
/-- Layer 1.3: reindexing preserves exponentials. With `HasFibredFiniteProducts p` and the
`MonoidalClosed` instances on the fibres this is a fibred cartesian closed category. -/
class PreservesFibredExponentials [∀ I : 𝒮, MonoidalClosed (HasFibers.Fib p I)]
    [HasFibredFiniteProducts p] : Prop where
  isIso_expComparison {I J : 𝒮} (u : I ⟶ J) (Y : HasFibers.Fib p J) :
    IsIso (expComparison (reindex p u) Y)

/-- Layer 2.5: Frobenius for the coproduct along `u` is equivalent to preservation of
exponentials by `u^*`. -/
theorem CoproductAlong.isFrobenius_iff_isIso_expComparison
    [∀ I : 𝒮, MonoidalClosed (HasFibers.Fib p I)] [HasFibredFiniteProducts p] {I J : 𝒮}
    {u : I ⟶ J} (c : CoproductAlong p u) :
    c.IsFrobenius ↔ ∀ Y : HasFibers.Fib p J, IsIso (expComparison (reindex p u) Y) :=
  forall_congr' fun Y =>
    ⟨fun h => @expComparison_iso_of_frobeniusMorphism_iso _ _ _ _ _ _ (reindex p u) _ _ _ _
        c.adj Y h,
      fun h => @frobeniusMorphism_iso_of_expComparison_iso _ _ _ _ _ _ (reindex p u) _ _ _ _
        c.adj Y h⟩

variable [CartesianMonoidalCategory 𝒮]

/-- Conventions: the parametrised diagonal `δ_{I,J} : I ⊗ J ⟶ (I ⊗ J) ⊗ J`. -/
def paramDiag (I J : 𝒮) : I ⊗ J ⟶ (I ⊗ J) ⊗ J := lift (𝟙 (I ⊗ J)) (snd I J)

/-- Layer 2.2: the projection square of `u : K ⟶ I` and `J`, with vertical maps the
projections. -/
theorem projectionSquare {K I : 𝒮} (u : K ⟶ I) (J : 𝒮) :
    fst K J ≫ u = (u ▷ J) ≫ fst I J := by simp

/-- Layer 3.1: the diagonal square of `u : K ⟶ I` and `J`, with vertical maps the parametrised
diagonals. -/
theorem diagonalSquare {K I : 𝒮} (u : K ⟶ I) (J : 𝒮) :
    paramDiag K J ≫ ((u ▷ J) ▷ J) = (u ▷ J) ≫ paramDiag I J := by
  ext <;> simp [paramDiag]

variable (p)

/-- Layer 2.6: simple coproducts, that is, coproducts along the projections `fst I J` satisfying
Beck–Chevalley for the projection squares. -/
class HasSimpleCoproducts : Prop where
  nonempty_simpleCoproduct (I J : 𝒮) : Nonempty (CoproductAlong p (fst I J))
  beckChevalley_simpleCoproduct {K I : 𝒮} (u : K ⟶ I) (J : 𝒮) :
    SatisfiesBeckChevalleyCoproduct p (projectionSquare u J)

/-- Layer 2.6: simple products, that is, products along the projections `fst I J` satisfying
Beck–Chevalley for the transposed projection squares. -/
class HasSimpleProducts : Prop where
  nonempty_simpleProduct (I J : 𝒮) : Nonempty (ProductAlong p (fst I J))
  beckChevalley_simpleProduct {K I : 𝒮} (u : K ⟶ I) (J : 𝒮) :
    SatisfiesBeckChevalleyProduct p (projectionSquare u J).symm

/-- Layer 3.1: equality, that is, coproducts along the parametrised diagonals satisfying
Beck–Chevalley for the diagonal squares. -/
class HasEquality : Prop where
  nonempty_equality (I J : 𝒮) : Nonempty (CoproductAlong p (paramDiag I J))
  beckChevalley_equality {K I : 𝒮} (u : K ⟶ I) (J : 𝒮) :
    SatisfiesBeckChevalleyCoproduct p (diagonalSquare u J)

/-- Layer 4.1: a regular fibration. This is the property class; the chosen adjoints are not
part of it. -/
class IsRegularFibration : Prop extends IsPreorderFibration p, HasFibredFiniteProducts p,
    HasSimpleCoproducts p, HasEquality p where
  isFrobenius_simple {I J : 𝒮} (c : CoproductAlong p (fst I J)) : c.IsFrobenius
  isFrobenius_equality {I J : 𝒮} (c : CoproductAlong p (paramDiag I J)) : c.IsFrobenius

/-- Layer 4.1: a coherent fibration. In a preorder fibration the nullary clause of
distributivity holds automatically, so only the binary clause is a field. -/
class IsCoherentFibration : Prop extends IsRegularFibration p, HasFibredFiniteCoproducts p where
  isCartesianDistributive (I : 𝒮) : IsCartesianDistributive (HasFibers.Fib p I)

/-- Layer 4.1: a first-order fibration. -/
class IsFirstOrderFibration [∀ I : 𝒮, MonoidalClosed (HasFibers.Fib p I)] : Prop
    extends IsCoherentFibration p, PreservesFibredExponentials p, HasSimpleProducts p

variable {p}

/-- Layer 4.2 (1): coproducts along every map, satisfying Frobenius and satisfying
Beck–Chevalley for every pullback square, make a preorder fibration with fibred finite products
a regular fibration. -/
theorem isRegularFibration_of_coproductAlong [IsPreorderFibration p] [HasFibredFiniteProducts p]
    (h : ∀ {I J : 𝒮} (u : I ⟶ J), Nonempty (CoproductAlong p u))
    (hF : ∀ {I J : 𝒮} {u : I ⟶ J} (c : CoproductAlong p u), c.IsFrobenius)
    (hBC : ∀ {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J} {s : L ⟶ J}
      (sq : IsPullback r v u s), SatisfiesBeckChevalleyCoproduct p sq.w) :
    IsRegularFibration p :=
  sorry

/-- Layer 4.2 (2): with distributive fibred finite coproducts in addition, a coherent
fibration. -/
theorem isCoherentFibration_of_coproductAlong [IsPreorderFibration p]
    [HasFibredFiniteProducts p] [HasFibredFiniteCoproducts p]
    (hD : ∀ I : 𝒮, IsCartesianDistributive (HasFibers.Fib p I))
    (h : ∀ {I J : 𝒮} (u : I ⟶ J), Nonempty (CoproductAlong p u))
    (hF : ∀ {I J : 𝒮} {u : I ⟶ J} (c : CoproductAlong p u), c.IsFrobenius)
    (hBC : ∀ {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J} {s : L ⟶ J}
      (sq : IsPullback r v u s), SatisfiesBeckChevalleyCoproduct p sq.w) :
    IsCoherentFibration p :=
  sorry

/-- Layer 4.2 (3): coproducts along every map satisfying Beck–Chevalley for every pullback
square, fibred finite coproducts, fibred exponentials and products along every map make a
first-order fibration, whose products satisfy Beck–Chevalley for every pullback square.
Frobenius and distributivity are not hypotheses: they follow from the fibred exponentials, by
`CoproductAlong.isFrobenius_iff_isIso_expComparison` and because `X ⊗ -` is a left adjoint. -/
theorem isFirstOrderFibration_of_coproductAlong [∀ I : 𝒮, MonoidalClosed (HasFibers.Fib p I)]
    [IsPreorderFibration p] [HasFibredFiniteProducts p] [HasFibredFiniteCoproducts p]
    [PreservesFibredExponentials p]
    (h : ∀ {I J : 𝒮} (u : I ⟶ J), Nonempty (CoproductAlong p u))
    (hBC : ∀ {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J} {s : L ⟶ J}
      (sq : IsPullback r v u s), SatisfiesBeckChevalleyCoproduct p sq.w)
    (hP : ∀ {I J : 𝒮} (u : I ⟶ J), Nonempty (ProductAlong p u)) :
    IsFirstOrderFibration p ∧
      ∀ {K I L J : 𝒮} {r : K ⟶ I} {v : K ⟶ L} {u : I ⟶ J} {s : L ⟶ J}
        (sq : IsPullback r v u s), SatisfiesBeckChevalleyProduct p sq.w :=
  sorry

/-- Layer 3.3: a regular fibration has a coproduct along every map. -/
theorem nonempty_coproductAlong [IsRegularFibration p] {I J : 𝒮} (u : I ⟶ J) :
    Nonempty (CoproductAlong p u) :=
  sorry

/-- Layer 3.3: in a regular fibration every coproduct along a map satisfies Frobenius. -/
theorem isFrobenius_coproductAlong [IsRegularFibration p] {I J : 𝒮} {u : I ⟶ J}
    (c : CoproductAlong p u) : c.IsFrobenius :=
  sorry

/-- Layer 3.3: Lawvere's formula `X ↦ ∐_{(J,I)} ((snd J I)^* X ∧ Eq(u(i), j))` for `u : I ⟶ J`,
the form of 3.3 with the factors of `J ⊗ I` exchanged, so that the coproduct `c` is along the
projection `fst J I` and no transport along the symmetry is needed. The predicate `Eq(u(i), j)`
over `J ⊗ I` is the reindexing of `Eq_{𝟙_, J} ⊤` (the coproduct `e` along `δ_{𝟙_, J}` applied to
the terminal object) along `J ⊗ I ⟶ (𝟙_ ⊗ J) ⊗ J`, `(j, i) ↦ ((⋆, u i), j)`, so that no
transport along `𝟙_ ⊗ J ≅ J` is needed either. -/
noncomputable def lawvereFormula {I J : 𝒮} (u : I ⟶ J) (c : CoproductAlong p (fst J I))
    (e : CoproductAlong p (paramDiag (𝟙_ 𝒮) J)) : HasFibers.Fib p I ⥤ HasFibers.Fib p J :=
  reindex p (snd J I) ⋙
    tensorRight ((reindex p (lift (lift (toUnit _) (snd J I ≫ u)) (fst J I))).obj
      (e.functor.obj (𝟙_ _))) ⋙ c.functor

/-- Layer 3.3, Lawvere's theorem: in a regular fibration the formula is left adjoint to `u^*`,
whatever coproducts `c` and `e` are chosen. -/
theorem nonempty_lawvereFormula_adj [IsRegularFibration p] {I J : 𝒮} (u : I ⟶ J)
    (c : CoproductAlong p (fst J I)) (e : CoproductAlong p (paramDiag (𝟙_ 𝒮) J)) :
    Nonempty (lawvereFormula u c e ⊣ reindex p u) :=
  sorry

end Frobenius

end Fibration

section Syntax

/-! ### Layer 6.1: many-sorted signatures, terms and formulas -/

/-- A many-sorted first-order signature. -/
structure Signature where
  /-- The sorts. -/
  Srt : Type w
  /-- Function symbols with their input sorts and output sort. -/
  Fn : List Srt → Srt → Type w
  /-- Relation symbols with their input sorts. -/
  Rel : List Srt → Type w

variable (σ : Signature.{w})

/-- Terms of a given sort in a context, which is a list of sorts. -/
inductive Term : List σ.Srt → σ.Srt → Type w
  | var {Γ : List σ.Srt} (i : Fin Γ.length) : Term Γ (Γ.get i)
  | app {Γ dom : List σ.Srt} {cod : σ.Srt} (f : σ.Fn dom cod)
      (args : ∀ i : Fin dom.length, Term Γ (dom.get i)) : Term Γ cod

/-- First-order formulas in a context. A quantifier binds a new variable at the head. -/
inductive Formula : List σ.Srt → Type w
  | rel {Γ dom : List σ.Srt} (R : σ.Rel dom)
      (args : ∀ i : Fin dom.length, Term σ Γ (dom.get i)) : Formula Γ
  | eq {Γ : List σ.Srt} {s : σ.Srt} (t t' : Term σ Γ s) : Formula Γ
  | top {Γ : List σ.Srt} : Formula Γ
  | and {Γ : List σ.Srt} (φ ψ : Formula Γ) : Formula Γ
  | ex {Γ : List σ.Srt} {s : σ.Srt} (φ : Formula (s :: Γ)) : Formula Γ
  | bot {Γ : List σ.Srt} : Formula Γ
  | or {Γ : List σ.Srt} (φ ψ : Formula Γ) : Formula Γ
  | imp {Γ : List σ.Srt} (φ ψ : Formula Γ) : Formula Γ
  | all {Γ : List σ.Srt} {s : σ.Srt} (φ : Formula (s :: Γ)) : Formula Γ

variable {σ}

/-- The regular fragment: atomic formulas, equality, truth, conjunction and `∃`. -/
def Formula.IsRegular : {Γ : List σ.Srt} → Formula σ Γ → Prop
  | _, .rel _ _ | _, .eq _ _ | _, .top => True
  | _, .and φ ψ => φ.IsRegular ∧ ψ.IsRegular
  | _, .ex φ => φ.IsRegular
  | _, .bot | _, .or _ _ | _, .imp _ _ | _, .all _ => False

/-- The coherent fragment: the regular fragment with falsity and disjunction. -/
def Formula.IsCoherent : {Γ : List σ.Srt} → Formula σ Γ → Prop
  | _, .rel _ _ | _, .eq _ _ | _, .top | _, .bot => True
  | _, .and φ ψ | _, .or φ ψ => φ.IsCoherent ∧ ψ.IsCoherent
  | _, .ex φ => φ.IsCoherent
  | _, .imp _ _ | _, .all _ => False

end Syntax

end TauCetiRoadmap.LogicFibrations
