/-
Author: Jin-Cheng Guu; aided by Muse Spark and Codex.
-/
import Mathlib.Data.Matrix.Basic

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
`TauCeti.monoidalAutCharacterEquiv` that README §5.2 consumes.

The one statement below is therefore a numerical sanity check on the associator
matrix of README §4.1, not a target of the roadmap.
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
roadmap's objects. The statement this matrix stands for is the pentagon equation
for the associator of README §4.1, which is that section's target and is not
statable at the pins. -/
theorem rankTwoF_involutive (a : F) (ha : a ^ 2 + a = 1) :
    rankTwoF a * rankTwoF a = 1 := by
  sorry

end TauCetiRoadmap.G2TensorCategoryReconstruction
