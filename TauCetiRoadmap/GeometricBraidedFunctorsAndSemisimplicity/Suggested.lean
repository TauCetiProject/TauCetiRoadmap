import Mathlib
import TauCeti.CategoryTheory.Semisimple.Basic
import TauCeti.CategoryTheory.Simple.Classes

/-!
# Geometric braided functors and braid semisimplicity: suggested interfaces

This file is not exhaustive: `README.md` is the definitive specification.
The geometric-functor groupoid (§2.2), twisted-curve stacks and flat bundles (§§1.1–1.3),
and colored pure-braid action (§3.3) require the carrier constructions named there.
The Artin action is owned by BraidImageFiniteness §0.1 and is not represented by an empty
Prop field here. Section 4.1 already has native categorical carriers: tensor words below
are objects of C and their braid generators are actual endomorphisms, including inverses.
The headline theorem is admitted; its proof must establish comparison with that Artin action.
The separate faithful Artinian-module adapter is a proved sanity lemma, not the headline.
-/

noncomputable section

namespace TauCetiRoadmap.GeometricBraidedFunctorsAndSemisimplicity

/-- README §0.1: any faithful semisimple module detects the radical of an Artinian ring.
No coefficient field, finite-dimensional module or scalar tower is needed. -/
theorem isSemisimpleRing_of_faithful_semisimple_module
    (A V : Type*) [Ring A] [IsArtinianRing A] [AddCommGroup V] [Module A V]
    [FaithfulSMul A V] [IsSemisimpleModule A V] : IsSemisimpleRing A := by
  apply IsArtinianRing.isSemisimpleRing_iff_jacobson.mpr
  apply le_antisymm _ bot_le
  intro a ha
  change a = 0
  apply FaithfulSMul.eq_of_smul_eq_smul (α := V)
  intro v
  simpa using Module.mem_annihilator.mp
    (IsSemisimpleModule.jacobson_le_annihilator (R := A) (M := V) ha) v

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]

/-- README §4.1: left-associated tensor word on the existing object carrier; arity zero
is the tensor unit. This helper does not introduce a new category or braid-action carrier. -/
def tpow (X : C) : ℕ → C
  | 0 => 𝟙_ C
  | n + 1 => tpow X n ⊗ X

/-- README §4.1: adjacent braid generators and their inverses, transported into the
same left-associated tensor word. The Artin relations and image comparison are supplied
by BraidImageFiniteness §0.1; arities zero and one have no generators. -/
def braidGens (X : C) : (n : ℕ) → Set (tpow X n ⟶ tpow X n)
  | 0 => ∅
  | 1 => ∅
  | n + 2 =>
    (fun f : tpow X (n + 1) ⟶ tpow X (n + 1) => f ▷ X) '' braidGens X (n + 1) ∪
      { (α_ (tpow X n) X X).hom ≫ tpow X n ◁ (β_ X X).hom ≫
          (α_ (tpow X n) X X).inv,
        (α_ (tpow X n) X X).hom ≫ tpow X n ◁ (β_ X X).inv ≫
          (α_ (tpow X n) X X).inv }

/-- README §4.1: the full braid-image algebra is semisimple for a complex braided fusion
category, without pivotal or unitary structure. The finite-simple-class hypothesis is
separate from Tau Ceti's finite decomposition of each object. The generated algebra is
identified with the Artin image by the named supplier, not assumed semisimple. -/
theorem braidImageAlgebra_semisimple
    [Abelian C] [Linear ℂ C] [MonoidalPreadditive C] [MonoidalLinear ℂ C]
    [RigidCategory C] [TauCeti.IsFiniteSemisimpleCategory C]
    [∀ X Y : C, FiniteDimensional ℂ (X ⟶ Y)] [Simple (𝟙_ C)]
    [Finite (TauCeti.SimpleClasses C)] (X : C) (n : ℕ) :
    IsSemisimpleRing (Algebra.adjoin ℂ (End.of '' braidGens X n)) := by
  sorry

end TauCetiRoadmap.GeometricBraidedFunctorsAndSemisimplicity
