/-
Copyright (c) 2026 The Tau Ceti contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
module

public import Mathlib.AlgebraicTopology.ModelCategory.Basic
public import Mathlib.AlgebraicTopology.Quasicategory.StrictBicategory
public import Mathlib.AlgebraicTopology.SimplicialSet.CoherentIso
public import Mathlib.AlgebraicTopology.SimplicialSet.NonDegenerateSimplices
public import Mathlib.SetTheory.Cardinal.HasCardinalLT
public import Mathlib.SetTheory.Cardinal.Regular
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalEquivalence
public import TauCeti.AlgebraicTopology.Quasicategory.CategoricalFibration
public import TauCeti.AlgebraicTopology.Quasicategory.Core
public import TauCeti.AlgebraicTopology.Quasicategory.FullyFaithful
public import TauCeti.AlgebraicTopology.Quasicategory.MappingSpace.Basic
public import TauCeti.AlgebraicTopology.Quasicategory.TerminalVertex
public import TauCeti.AlgebraicTopology.SimplicialSet.AnodyneExtensions.LeftRight.Basic
public import TauCeti.AlgebraicTopology.SimplicialSet.KanComplex.HomotopyGroup
public import TauCeti.AlgebraicTopology.SimplicialSet.WeakHomotopyEquivalence
public import TauCeti.AlgebraicTopology.SimplicialSet.WeaklyContractible

/-!
# InfinityCategoryFoundations: suggested forms

The roadmap is `README.md`; it is definitive. This file gives suggested Lean forms for some of its main
definitions and headline theorems, with `sorry` bodies and proofs. It is not an exhaustive checklist, and
the names and signatures are suggestions.

Conventions of the file: a trivial Kan fibration is a map in `(MorphismProperty.monomorphisms SSet).rlp`;
`Fun(K, C)` is `(ihom K).obj C`; an isomorphism of an ∞-category is an edge with
`SSet.Edge.IsEquivalence`; model structures are terms of `HomotopicalAlgebra.ModelCategory`, never
instances, and their classes are read off with explicit instance arguments.

Not stated here, because the objects they mention are themselves targets of the roadmap or of the
ModelCategoryTheory family and have no declaration in the libraries: `Path[S]` and the homotopy coherent
nerve in Kerodon's orientation with the adjunction `Path ⊣ N^hc` (README §1.0), `hKan` with its cartesian
monoidal structure (§1.1.11), homotopy pullback and pushout squares (Layer 2), connective morphisms and
Postnikov towers (Layer 3), the simplicial category of topological spaces (Layer 4), the Duskin nerve
(§8.0), the statements "combinatorial", "left proper", "Quillen adjunction", "Quillen equivalence" and
"cartesian closed model category" for the Joyal, covariant and contravariant structures (Layers 9, 11,
14), categorical pullback and pushout squares and minimal ∞-categories (Layer 10), blunt joins, oriented
fiber products and the `hKan`-enriched homotopy category (Layer 12), `n`-categories and homotopy
`n`-categories (Layer 13), the classes of contravariant equivalences and of final maps (Layer 11, whose
definitions go through the cylinder calculus of ModelCategoryTheory), essentially small and locally small
∞-categories in their cardinal forms (Layer 15).
-/

public section

universe w v u

open CategoryTheory MonoidalCategory MonoidalClosed HomotopicalAlgebra Simplicial Opposite

namespace TauCetiRoadmap.InfinityCategoryTheory.InfinityCategoryFoundations

/-! ## Layer 1 -/

/-- README §1.1.6 (Kerodon, Def. 3.1.4.1, tag 021A): covering maps of simplicial sets, unique lifting
against all horn inclusions `Λ[n, i] ⊆ Δ[n]`, `n > 0`. -/
def coveringMaps : MorphismProperty SSet.{u} := fun _ _ f ↦
  ∀ ⦃A B : SSet.{u}⦄ (i : A ⟶ B), SSet.modelCategoryQuillen.J i →
    ∀ ⦃t : A ⟶ _⦄ ⦃b : B ⟶ _⦄ (sq : CommSq t i f b), Nonempty (Unique sq.LiftStruct)

/-- README §1.1.20 (Kerodon, Def. 3.1.7.1, tag 00U2), in the form valid for Kan complexes. -/
def IsHomotopyEquivalence {X Y : SSet.{u}} (f : X ⟶ Y) : Prop :=
  ∃ g : Y ⟶ X, Nonempty (SSet.Homotopy (f ≫ g) (𝟙 X)) ∧ Nonempty (SSet.Homotopy (g ≫ f) (𝟙 Y))

/-- README §1.3.15, (3) ⇒ (1) (Kerodon, Prop. 3.3.7.6, tag 00ZP). -/
theorem rlp_monomorphisms_of_fibration_of_isWeakHomotopyEquivalence {X S : SSet.{u}} (f : X ⟶ S)
    (hf : SSet.modelCategoryQuillen.J.rlp f) [SSet.IsWeakHomotopyEquivalence f] :
    (MorphismProperty.monomorphisms SSet.{u}).rlp f := by
  sorry

/-! ## Layers 8–10 -/

/-- README §8.2.4 (Kerodon, Def. 4.4.2.7, tag 019G): conservative maps. -/
def IsConservative {X Y : SSet.{u}} (F : X ⟶ Y) : Prop :=
  ∀ ⦃x₀ x₁ : X _⦋0⦌⦄ (e : SSet.Edge x₀ x₁), (e.map F).IsEquivalence → e.IsEquivalence

/-- README §9.1.3 (Kerodon, Def. 4.5.4.1, tag 01E8): categorical equivalences of simplicial sets. -/
def categoricalEquivalences : MorphismProperty SSet.{u} := fun _ _ f ↦
  ∀ (C : SSet.{u}) [SSet.Quasicategory C],
    Function.Bijective (SSet.mapπ₀ (SSet.core.map ((pre f).app C)))

/-- README §9.1.5 (Kerodon, Def. 4.5.6.5, tag 01FV): isofibrations of simplicial sets. -/
def isofibrations : MorphismProperty SSet.{u} :=
  (MorphismProperty.monomorphisms SSet.{u} ⊓ categoricalEquivalences.{u}).rlp

/-- README §9.4.1: the Joyal model structure, a term. -/
noncomputable def joyalModelCategory : ModelCategory SSet.{u} := sorry

/-- README §9.4.1 (C). -/
theorem joyalModelCategory_cofibrations :
    @cofibrations SSet.{u} _ joyalModelCategory.categoryWithCofibrations =
      MorphismProperty.monomorphisms SSet.{u} := by
  sorry

/-- README §9.4.1 (W). -/
theorem joyalModelCategory_weakEquivalences :
    @weakEquivalences SSet.{u} _ joyalModelCategory.categoryWithWeakEquivalences =
      categoricalEquivalences := by
  sorry

/-- README §9.4.3 (a). -/
theorem joyalModelCategory_fibrations :
    @fibrations SSet.{u} _ joyalModelCategory.categoryWithFibrations = isofibrations := by
  sorry

/-- README §9.4.4 (b) (Kerodon, Prop. 4.5.6.1, tag 01FR; HTT, Cor. 2.4.6.5). -/
theorem isofibrations_iff_categoricalFibration {X Y : SSet.{u}} [SSet.Quasicategory Y] (p : X ⟶ Y) :
    isofibrations p ↔ SSet.CategoricalFibration p := by
  sorry

/-- README §9.1.4 (Kerodon, Ex. 4.5.4.3, tag 01EA). -/
theorem categoricalEquivalences_iff_of_quasicategory {X Y : SSet.QCat.{u}} (f : X ⟶ Y) :
    categoricalEquivalences f.hom ↔ SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-- README §9.4.1, left properness, stated without the notion of a left proper model category. -/
theorem categoricalEquivalences_of_isPushout {A B A' B' : SSet.{u}} {i : A ⟶ B} {f : A ⟶ A'}
    {g : B ⟶ B'} {i' : A' ⟶ B'} (sq : IsPushout i f g i') [Mono i]
    (hf : categoricalEquivalences f) : categoricalEquivalences g := by
  sorry

/-! ## Layer 11 -/

/-- README §11.1.4: the contravariant model structure over `A`, a term. -/
noncomputable def contravariantModelCategory (A : SSet.{u}) : ModelCategory (Over A) := sorry

/-- README §11.1.5: the covariant model structure over `A`, a term. -/
noncomputable def covariantModelCategory (A : SSet.{u}) : ModelCategory (Over A) := sorry

/-- README §11.5.6 (Cisinski, Cor. 5.3.3). -/
theorem isofibrations_of_leftFibration {X Y : SSet.{u}} (p : X ⟶ Y) [SSet.LeftFibration p] :
    isofibrations p := by
  sorry

/-! ## Layers 13–15 -/

/-- README §14.1 (Kerodon, Def. 4.8.1.1): essentially surjective functors. -/
def IsEssentiallySurjective {C D : SSet.{u}} (F : C ⟶ D) : Prop :=
  ∀ d : D _⦋0⦌, ∃ (c : C _⦋0⦌) (e : SSet.Edge (F.app _ c) d), e.IsEquivalence

/-- README §14.4.2, (2) ⇒ (1) (Kerodon, Thm 4.8.4.1, tag 01JX). -/
theorem isCategoricalEquivalence_of_isFullyFaithful_of_isEssentiallySurjective {X Y : SSet.QCat.{u}}
    (f : X ⟶ Y) [SSet.IsFullyFaithful f.hom] (hf : IsEssentiallySurjective f.hom) :
    SSet.QCat.IsCategoricalEquivalence f := by
  sorry

/-- README §15.5.1 (Kerodon, Def. 4.9.5.1, tag 03SJ): essentially `κ`-small simplicial sets. -/
def IsEssentiallyCardinalSmall (C : SSet.{u}) (κ : Cardinal.{w}) : Prop :=
  ∃ (D : SSet.{u}) (_ : SSet.Quasicategory D) (f : C ⟶ D),
    categoricalEquivalences f ∧ HasCardinalLT D.N κ

/-- README §15.5.6 (Kerodon, Prop. 4.9.5.7, tag 03SN). -/
theorem isEssentiallyCardinalSmall_of_hasCardinalLT (C : SSet.{u}) (κ : Cardinal.{w})
    (hκ : Cardinal.aleph0 < κ) (hC : HasCardinalLT C.N κ) : IsEssentiallyCardinalSmall C κ := by
  sorry

end TauCetiRoadmap.InfinityCategoryTheory.InfinityCategoryFoundations
