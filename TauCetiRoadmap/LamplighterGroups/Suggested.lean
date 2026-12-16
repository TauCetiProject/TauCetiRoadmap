module

import Mathlib

/-!
# LamplighterGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

The standard family is given as a hypothesis `P.val = ![a, t]`, so that no generating family
has to be constructed here.

Stated here: the restricted wreath product (§1.1); the lamplighter group, its generators and
its identification with a restricted wreath product (§2.1); the presentation and the failure of
finite presentability (§2.2); word length (§3.1); dead ends (§3.2); solvability (§4.1).
-/

namespace TauCetiRoadmap.LamplighterGroups

/-! ## Layer 1: restricted wreath products -/

/-- The restricted wreath product, as a subgroup of Mathlib's regular wreath product (§1.1). -/
def restricted (D Q : Type*) [Group D] [Group Q] : Subgroup (RegularWreathProduct D Q) where
  carrier := {x | (Function.mulSupport x.left).Finite}
  mul_mem' := by sorry
  one_mem' := by sorry
  inv_mem' := by sorry

/-- The restricted wreath product of finitely generated groups is finitely generated (§1.1). -/
theorem fg_restricted (D Q : Type*) [Group D] [Group Q] [Group.FG D] [Group.FG Q] :
    (restricted D Q).FG := by
  sorry

/-! ## Layer 2: the lamplighter group -/

/-- The lamplighter group: the lit lamps and the position of the lamplighter (§2.1). -/
@[ext]
structure Lamplighter where
  /-- The lit lamps. -/
  lamps : Finset ℤ
  /-- The position of the lamplighter. -/
  pos : ℤ

namespace Lamplighter

/-- The translate of a set of lamps. -/
def shift (S : Finset ℤ) (m : ℤ) : Finset ℤ :=
  S.map (addRightEmbedding m)

instance : Group Lamplighter where
  mul g h := ⟨symmDiff g.lamps (shift h.lamps g.pos), g.pos + h.pos⟩
  one := ⟨∅, 0⟩
  inv g := ⟨shift g.lamps (-g.pos), -g.pos⟩
  mul_assoc := by sorry
  one_mul := by sorry
  mul_one := by sorry
  inv_mul_cancel := by sorry

/-- Switch the lamp at the lamplighter. -/
def a : Lamplighter := ⟨{0}, 0⟩

/-- Step to the right. -/
def t : Lamplighter := ⟨∅, 1⟩

theorem a_sq : a ^ 2 = 1 := by
  sorry

theorem closure_a_t : Subgroup.closure {a, t} = ⊤ := by
  sorry

/-- The lamplighter group is the restricted wreath product of `ℤ/2` by `ℤ` (§2.1). -/
theorem nonempty_mulEquiv_restricted :
    Nonempty (Lamplighter ≃* restricted (Multiplicative (ZMod 2)) (Multiplicative ℤ)) := by
  sorry

/-- The universal property of the presentation (§2.2). -/
theorem existsUnique_hom {H : Type*} [Group H] (x y : H) (hx : x ^ 2 = 1)
    (hxy : ∀ n : ℕ, 1 ≤ n → Commute x (y ^ n * x * y⁻¹ ^ n)) :
    ∃! φ : Lamplighter →* H, φ a = x ∧ φ t = y := by
  sorry

/-- The lamplighter group is not finitely presented (§2.2). -/
theorem not_isFinitelyPresented : ¬ Group.IsFinitelyPresented Lamplighter := by
  sorry

/-! ## Layer 3: the word metric -/

/-- The distance from `0` to the rightmost point of `S ∪ {0}`. -/
def rightReach (S : Finset ℤ) : ℕ :=
  S.sup Int.toNat

/-- The distance from `0` to the leftmost point of `S ∪ {0}`. -/
def leftReach (S : Finset ℤ) : ℕ :=
  S.sup fun x ↦ (-x).toNat

/-- The word length for the standard family (§3.1). -/
theorem wordLength_eq (P : Group.Generators Lamplighter (Fin 2)) (hP : P.val = ![a, t])
    (g : Lamplighter) :
    P.wordLength g = g.lamps.card + min
      (2 * rightReach g.lamps + leftReach g.lamps + (g.pos + (leftReach g.lamps : ℤ)).natAbs)
      (2 * leftReach g.lamps + rightReach g.lamps + (g.pos - (rightReach g.lamps : ℤ)).natAbs) := by
  sorry

end Lamplighter

/-- The depth of `g`: the least word length of an `h` with `g * h` longer than `g` (§3.2). -/
noncomputable def deadEndDepth {G ι : Type*} [Group G] (P : Group.Generators G ι) (g : G) : ℕ∞ :=
  ⨅ h : {h : G // P.wordLength g < P.wordLength (g * h)}, (P.wordLength h.1 : ℕ∞)

namespace Lamplighter

/-- The word length of the dead end `d m` (§3.2). -/
theorem wordLength_deadEnd (P : Group.Generators Lamplighter (Fin 2)) (hP : P.val = ![a, t])
    (m : ℕ) : P.wordLength ⟨Finset.Icc (-(m : ℤ)) m, 0⟩ = 6 * m + 1 := by
  sorry

/-- The lamplighter group has dead ends of every depth (§3.2). -/
theorem lt_deadEndDepth (P : Group.Generators Lamplighter (Fin 2)) (hP : P.val = ![a, t])
    (m : ℕ) : (m : ℕ∞) < deadEndDepth P ⟨Finset.Icc (-(m : ℤ)) m, 0⟩ := by
  sorry

/-! ## Layer 4: large-scale properties -/

/-- The lamplighter group is solvable (§4.1). -/
theorem isSolvable : Group.IsSolvable Lamplighter := by
  sorry

end Lamplighter

end TauCetiRoadmap.LamplighterGroups
