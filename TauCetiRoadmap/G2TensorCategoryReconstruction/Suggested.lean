/-
Author: Jin-Cheng Guu; aided by Muse Spark and Codex.
-/
import Mathlib.Data.Matrix.Basic
import TauCeti.CategoryTheory.Monoidal.FSymbols.Defs

/-!
# Reconstruction of G₂ tensor categories: suggested interfaces

A prototype interface aid. The README is definitive and is not exhausted by this
file, and the admitted theorem below is not a completed formal proof.

The roadmap's three headline theorems are not statable at the pinned Tau Ceti and
Mathlib, and no approximation of them is attempted here:

* the generic ribbon reconstruction of README §3.2 needs the representation
  category of a quantum group at a non-root-of-unity parameter, which the pins do
  not carry;
* the regular finite reconstruction of README §3.3 needs in addition the
  negligible quotient of the tilting category, which the pins do not carry;
* the small-level classifications of README Layer 4 need the Deligne product of
  fusion categories, which the pins do not carry.

What the pins do carry, and what the roadmap's lower layers are written against,
is `TauCeti.RibbonCategory`, `BraidGroup`, `TauCeti.SimpleClasses` and
`TauCeti.fusionCoeff`, together with
`TauCeti.universalGradingGroup` and the classification
`TauCeti.monoidalAutCharacterEquiv` that README §5.2 consumes, and the F-symbol data
`TauCeti.FusionRules` and `TauCeti.FSymbols` of PresentationsOfMonoidalCategories,
whose model category README §4.1 consumes.

Below, `exists_rankTwo_fSymbols` states the existence half of README §4.1 against those
F-symbols, and `rankTwoF_involutive` is a numerical sanity check on its matrix.
-/

namespace TauCetiRoadmap.G2TensorCategoryReconstruction

variable {F : Type*} [Field F]

/-- The rank-two nonpointed associator in Ostrik's chosen basis, the matrix
`[[a, 1], [a, -a]]` of README §4.1, where `a` satisfies `a ^ 2 + a = 1`. -/
def rankTwoF (a : F) : Matrix (Fin 2) (Fin 2) F :=
  fun i j => if i = 0 then (if j = 0 then a else 1)
    else (if j = 0 then a else -a)

/-- A sanity check on `rankTwoF`, not a target of the roadmap: the entries of the
square are `a ^ 2 + a`, `a - a`, `a ^ 2 - a ^ 2` and `a + a ^ 2`, so the identity
follows from `a ^ 2 + a = 1` by expanding the product and asks nothing about the
roadmap's objects. The statement this matrix stands for is the pentagon equation,
which `exists_rankTwo_fSymbols` below states. -/
theorem rankTwoF_involutive (a : F) (ha : a ^ 2 + a = 1) :
    rankTwoF a * rankTwoF a = 1 := by
  sorry

/-- The rank-two nonpointed fusion rules `X ⊗ X = 1 ⊕ X` of README §4.1 on `Fin 2`, with
`0` the unit and `1` the object `X`. -/
def rankTwoRules : TauCeti.FusionRules (Fin 2) where
  unit := 0
  N a b c := if a = 0 then (if b = c then 1 else 0)
    else if b = 0 then (if a = c then 1 else 0) else 1
  N_unit_left_self a := by simp
  N_unit_left_of_ne a b h := by simp [h]
  N_unit_right_self a := by fin_cases a <;> simp
  N_unit_right_of_ne a b h := by fin_cases a <;> fin_cases b <;> simp_all

/-- The existence half of README §4.1: for each root `a` of `a ^ 2 + a = 1` there are
F-symbols, satisfying the pentagon and triangle equations, for the rules `X ⊗ X = 1 ⊕ X`
whose block `F^{XXX}_X` is `rankTwoF a` (Ostrik, *Fusion categories of rank 2*, §2.5).
Every multiplicity space in that block is one-dimensional, so the block is indexed by the
intermediate objects `e` and `f` alone. The converse, that every system of F-symbols for
these rules is gauge equivalent to one of these, is README §4.1's classification and is
not stated here. -/
theorem exists_rankTwo_fSymbols (a : F) (ha : a ^ 2 + a = 1) :
    ∃ P : TauCeti.FSymbols F rankTwoRules,
      ∀ (e f : Fin 2) (i : Fin (rankTwoRules.N 1 1 e)) (j : Fin (rankTwoRules.N e 1 1))
        (k : Fin (rankTwoRules.N 1 1 f)) (l : Fin (rankTwoRules.N 1 f 1)),
        P.F 1 1 1 1 ⟨e, i, j⟩ ⟨f, k, l⟩ = rankTwoF a e f := by
  sorry

end TauCetiRoadmap.G2TensorCategoryReconstruction
