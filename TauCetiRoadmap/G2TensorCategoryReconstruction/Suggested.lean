/-
Author: Jin-Cheng Guu; aided by Muse Spark and Codex.
-/
import Mathlib.Data.Matrix.Basic
import Mathlib.FieldTheory.IsAlgClosed.Basic
import TauCeti.CategoryTheory.Monoidal.FSymbols.Defs

/-!
# Reconstruction of G₂ tensor categories: suggested interfaces

A prototype interface aid for the targets in the README. The admitted
statements below specify interfaces for the roadmap's proofs.

The generic ribbon reconstruction of README §3.2 needs the representation
category of a quantum group at a non-root-of-unity parameter. The regular finite
reconstruction of §3.3 also needs the negligible quotient of the tilting category.
These categories are absent at the pins.

Of the small-level targets in Layer 4, the rank-two level `k = 3` is addressed
below. At `k = -2` the pins supply `TauCeti.DeligneProduct` with its monoidal
structure. The ribbon classification needs the braiding on that product.
The comparisons at `k = -1` and `k = 6` need the even-label quantum quotients,
which are also absent at the pins.

What the pins do carry, and what the roadmap's lower layers are written against,
is `TauCeti.RibbonCategory`, `TauCeti.BraidGroup`, `TauCeti.SimpleClasses` and
`TauCeti.fusionCoeff`, together with
`TauCeti.universalGradingGroup` and the classification
`TauCeti.monoidalAutCharacterEquiv` that README §5.2 consumes, and the F-symbol data
`TauCeti.FusionRules` and `TauCeti.FSymbols` of PresentationsOfMonoidalCategories,
whose model category README §4.1 consumes.

Below, `exists_rankTwo_fSymbols` and `rankTwo_fSymbols_invariants` give the
existence and gauge-invariant converse of README §4.1. The matrix check
`rankTwoF_involutive` uses only the quadratic equation.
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
intermediate objects `e` and `f` alone. -/
theorem exists_rankTwo_fSymbols (a : F) (ha : a ^ 2 + a = 1) :
    ∃ P : TauCeti.FSymbols F rankTwoRules,
      ∀ (e f : Fin 2) (i : Fin (rankTwoRules.N 1 1 e)) (j : Fin (rankTwoRules.N e 1 1))
        (k : Fin (rankTwoRules.N 1 1 f)) (l : Fin (rankTwoRules.N 1 f 1)),
        P.F 1 1 1 1 ⟨e, i, j⟩ ⟨f, k, l⟩ = rankTwoF a e f := by
  sorry

/-- The gauge-invariant converse in README §4.1, over an algebraically closed
field of characteristic zero as in Ostrik's §2.5. Rescaling the one-dimensional
fusion spaces preserves the two diagonal entries and the product of the
off-diagonal entries in the block for three copies of `X` with output `X`. -/
theorem rankTwo_fSymbols_invariants [CharZero F] [IsAlgClosed F]
    (P : TauCeti.FSymbols F rankTwoRules) :
    ∃ a : F, a ^ 2 + a = 1 ∧
      (∀ (e : Fin 2) (i : Fin (rankTwoRules.N 1 1 e)) (j : Fin (rankTwoRules.N e 1 1))
        (k : Fin (rankTwoRules.N 1 1 e)) (l : Fin (rankTwoRules.N 1 e 1)),
        P.F 1 1 1 1 ⟨e, i, j⟩ ⟨e, k, l⟩ = rankTwoF a e e) ∧
      ∀ (i : Fin (rankTwoRules.N 1 1 0)) (j : Fin (rankTwoRules.N 0 1 1))
        (k l i' j' : Fin (rankTwoRules.N 1 1 1))
        (k' : Fin (rankTwoRules.N 1 1 0)) (l' : Fin (rankTwoRules.N 1 0 1)),
        P.F 1 1 1 1 ⟨0, i, j⟩ ⟨1, k, l⟩ * P.F 1 1 1 1 ⟨1, i', j'⟩ ⟨0, k', l'⟩ = a := by
  sorry

end TauCetiRoadmap.G2TensorCategoryReconstruction
