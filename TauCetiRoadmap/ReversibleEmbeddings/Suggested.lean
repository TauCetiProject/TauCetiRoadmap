module

public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Nat.Log
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.Logic.Equiv.Prod

/-!
# Reversible embeddings of finite functions

**This file is not the roadmap.** The specification is in `README.md`. These are
suggested forms of selected targets. The other API, specializations and checks
are specified in the README. The roadmap version uses proof placeholders.
-/

@[expose] public section

namespace TauCetiRoadmap.ReversibleEmbeddings

open Function

variable {X Y Z A G : Type*}

/-! ## Layer 1 -/

/-- Maximum multiplicity of an output, with the empty supremum taken as zero. -/
def multiplicity [Fintype X] [Fintype Y] [DecidableEq Y] (f : X → Y) : ℕ :=
  Finset.univ.sup fun y ↦ Fintype.card {x // f x = y}

theorem multiplicity_image [Fintype X] [Fintype Y] [DecidableEq Y] (f : X → Y) :
    multiplicity f = (Finset.univ.image f).sup
      (fun y ↦ (Finset.univ.filter fun x ↦ f x = y).card) := by
  sorry

theorem exists_encoder_iff [Fintype X] [Fintype Y] [DecidableEq Y] [Fintype G] (f : X → Y) :
    (∃ g : X → G, Injective fun x ↦ (f x, g x)) ↔ multiplicity f ≤ Fintype.card G := by
  sorry

/-! ## Layer 2 -/

theorem multiplicity_comp [Fintype X] [Fintype Y] [Fintype Z] [DecidableEq Y] [DecidableEq Z]
    (h : Y → Z) (f : X → Y) :
    multiplicity f ≤ multiplicity (h ∘ f) ∧
    multiplicity (h ∘ f) ≤ multiplicity f * multiplicity h := by
  sorry

/-! ## Layer 3 -/

theorem complete_encoder [Fintype X] [Fintype Y] [Fintype A] [Fintype G]
    (f : X → Y) (g : X → G) (a₀ : A) (hg : Injective fun x ↦ (f x, g x))
    (hc : Fintype.card X * Fintype.card A = Fintype.card Y * Fintype.card G) :
    ∃ U : X × A ≃ Y × G, ∀ x, U (x, a₀) = (f x, g x) := by
  sorry

theorem exists_completion_iff [Fintype X] [Fintype Y] [Fintype A] [Fintype G] [DecidableEq Y]
    (f : X → Y) (a₀ : A) :
    (∃ U : X × A ≃ Y × G, ∀ x, (U (x, a₀)).1 = f x) ↔
    Fintype.card X * Fintype.card A = Fintype.card Y * Fintype.card G ∧
    multiplicity f ≤ Fintype.card G := by
  sorry

/-- The borrowed register must be restored for every possible initial value. -/
theorem borrowed_iff_bijective [Nonempty A] (f : X → Y) :
    (∃ U : X × A ≃ Y × A, ∀ x a, U (x, a) = (f x, a)) ↔ Bijective f := by
  sorry

abbrev Word (n : ℕ) := Fin n → Bool

variable {n m : ℕ}

def garbageBits (f : Word n → Word m) : ℕ := Nat.clog 2 (multiplicity f)

theorem encoding_bits_iff (f : Word n → Word m) (k : ℕ) :
    (∃ g : Word n → Word k, Injective fun x ↦ (f x, g x)) ↔ garbageBits f ≤ k := by
  sorry

theorem wires_iff (f : Word n → Word m) (a k : ℕ) :
    (∃ U : Word n × Word a ≃ Word m × Word k, ∀ x, (U (x, fun _ ↦ false)).1 = f x) ↔
    n + a = m + k ∧ garbageBits f ≤ k := by
  sorry

theorem optimal_width (f : Word n → Word m) :
    n ≤ m + garbageBits f ∧
    ∃ U : Word n × Word (m + garbageBits f - n) ≃ Word m × Word (garbageBits f),
      ∀ x, (U (x, fun _ ↦ false)).1 = f x := by
  sorry

/-! ## Layer 4 -/

/-- Add the answer on the right and undo the original computation. -/
def cleanTranslation [AddGroup Y] (U : X × A ≃ Y × G) : Equiv.Perm ((X × A) × Y) :=
  let lift := U.prodCongr (Equiv.refl Y)
  let copy := Equiv.prodCongrRight (fun p : Y × G ↦ Equiv.addRight p.1)
  (lift.trans copy).trans lift.symm

theorem clean_apply [AddGroup Y] (U : X × A ≃ Y × G) (p : X × A) (t : Y) :
    cleanTranslation U (p, t) = (p, t + (U p).1) ∧
    (cleanTranslation U).symm (p, t) = (p, t - (U p).1) := by
  sorry

theorem clean_initialized [AddGroup Y] (U : X × A ≃ Y × G) (f : X → Y) (a₀ : A)
    (hf : ∀ x, (U (x, a₀)).1 = f x) (x : X) (t : Y) :
    cleanTranslation U ((x, a₀), t) = ((x, a₀), t + f x) := by
  sorry

end TauCetiRoadmap.ReversibleEmbeddings
