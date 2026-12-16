module

import Mathlib

/-!
# DehnFunctions: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

The definitions `symmRel`, `IsConjRelDecomp`, `area`, `kerBall` and `dehn` are those of Mathlib
pull request #42005, where they live in the namespace `Group.Presentation`; here they take the
presentation as an explicit argument.

Stated here: area and the Dehn function (§§1.1–1.2); the comparison of functions (§2.1);
independence of the presentation (§3.1); the cocycle lower bound (§4.2), with the group ring
unfolded to finitely supported functions `G →₀ ℤ`; the Dehn functions of `ℤ²` and `BS(1, 2)`
(§§5.3–5.4), for any presentation with the given relator; the word problem (§6.2).

Not stated here: quasi-isometry invariance (§3.3), whose statement needs QuasiIsometries §5.1.
-/

namespace TauCetiRoadmap.DehnFunctions

open scoped Pointwise commutatorElement

variable {G α : Type*} [Group G]

/-! ## Layer 1: area and the Dehn function -/

/-- The relators of `P` together with their inverses (§1.1). -/
def symmRel (P : Group.Presentation G α) : Set (FreeGroup α) := P.rel ∪ P.rel⁻¹

/-- `l` is a list of conjugates of relators and inverse relators with product `w` (§1.1). -/
structure IsConjRelDecomp (P : Group.Presentation G α) (w : FreeGroup α)
    (l : List (FreeGroup α)) : Prop where
  mem_conjugatesOfSet : ∀ x ∈ l, x ∈ Group.conjugatesOfSet (symmRel P)
  prod_eq : l.prod = w

/-- The least number of conjugates of relators and inverse relators with product `w`; it is `⊤`
when `w` does not represent the identity (§1.1). -/
noncomputable def area (P : Group.Presentation G α) (w : FreeGroup α) : ℕ∞ :=
  sInf ((fun l : List (FreeGroup α) ↦ (l.length : ℕ∞)) '' {l | IsConjRelDecomp P w l})

/-- A word has finite area exactly when it represents the identity (§1.1). -/
theorem area_ne_top_iff (P : Group.Presentation G α) {w : FreeGroup α} :
    area P w ≠ ⊤ ↔ w ∈ P.lift.ker := by
  sorry

/-- Area is subadditive (§1.1). -/
theorem area_mul_le (P : Group.Presentation G α) (w₁ w₂ : FreeGroup α) :
    area P (w₁ * w₂) ≤ area P w₁ + area P w₂ := by
  sorry

/-- Area is invariant under conjugation (§1.1). -/
theorem area_conj (P : Group.Presentation G α) (u w : FreeGroup α) :
    area P (u * w * u⁻¹) = area P w := by
  sorry

section Dehn

variable [DecidableEq α]

/-- The words of length at most `n` that represent the identity (§1.2). -/
def kerBall (P : Group.Presentation G α) (n : ℕ) : Set (FreeGroup α) :=
  {w | w ∈ P.lift.ker ∧ FreeGroup.norm w ≤ n}

/-- The Dehn function: the largest area of a word of length at most `n` that represents the
identity. Meaningful when `α` is finite (§1.2). -/
noncomputable def dehn (P : Group.Presentation G α) (n : ℕ) : ℕ :=
  (sSup (area P '' kerBall P n)).toNat

/-- The Dehn function is the least isoperimetric function (§1.2). -/
theorem dehn_le_iff [Finite α] (P : Group.Presentation G α) {n m : ℕ} :
    dehn P n ≤ m ↔ ∀ w ∈ kerBall P n, area P w ≤ m := by
  sorry

theorem dehn_mono [Finite α] (P : Group.Presentation G α) : Monotone (dehn P) := by
  sorry

end Dehn

/-! ## Layer 2: comparison of functions -/

/-- `f ≼ g`: `f n ≤ C * g (C * n + C) + C * n + C` for some `C` (§2.1). -/
def DehnLE (f g : ℕ → ℕ) : Prop :=
  ∃ C : ℕ, ∀ n, f n ≤ C * g (C * n + C) + C * n + C

/-- `f ≃ g`: each of `f`, `g` is `≼` the other (§2.1). -/
def DehnEquiv (f g : ℕ → ℕ) : Prop :=
  DehnLE f g ∧ DehnLE g f

/-- `≼` is transitive when the last function is monotone (§2.1). -/
theorem DehnLE.trans {f g h : ℕ → ℕ} (hfg : DehnLE f g) (hgh : DehnLE g h) (hh : Monotone h) :
    DehnLE f h := by
  sorry

/-! ## Layer 3: invariance -/

/-- Two finite presentations of one group have equivalent Dehn functions (§3.1). -/
theorem dehnEquiv_dehn {β : Type*} [DecidableEq α] [DecidableEq β] [Finite α] [Finite β]
    (P : Group.Presentation G α) (Q : Group.Presentation G β) (hP : P.rel.Finite)
    (hQ : Q.rel.Finite) : DehnEquiv (dehn P) (dehn Q) := by
  sorry

/-- `f` is, up to `≃`, the Dehn function of a finite presentation of `G` (§3.1). -/
def IsDehnFunction (G : Type*) [Group G] (f : ℕ → ℕ) : Prop :=
  ∃ (n : ℕ) (P : Group.Presentation G (Fin n)), P.rel.Finite ∧ DehnEquiv (dehn P) f

/-! ## Layer 4: lower bounds from cocycles -/

/-- **The cocycle lower bound** (§4.2). `V` is a module over the group; `f` is a 1-cocycle on the
free group; a family `c` of elements of the integral group ring acts on the values of `f` at the
relators. If that action determines `c`, the `ℓ¹` norm of `c` bounds the area from below. -/
theorem le_area_of_injective {V : Type*} [AddCommGroup V] [DistribMulAction G V]
    (P : Group.Presentation G α) (f : FreeGroup α → V)
    (hf : ∀ u v, f (u * v) = P.lift u • f v + f u)
    (hinj : Function.Injective fun c : P.rel →₀ (G →₀ ℤ) ↦
      c.sum fun r x ↦ x.sum fun g n ↦ n • g • f r.1)
    {w : FreeGroup α} (hw : w ∈ P.lift.ker) (c : P.rel →₀ (G →₀ ℤ))
    (hc : f w = c.sum fun r x ↦ x.sum fun g n ↦ n • g • f r.1) :
    ((c.sum fun _ x ↦ x.sum fun _ n ↦ n.natAbs : ℕ) : ℕ∞) ≤ area P w := by
  sorry

/-! ## Layer 5: examples -/

/-- In a presentation `⟨a, b | a b a⁻¹ b⁻¹⟩`, the commutator of `aⁿ` and `bⁿ` has area `n²`
(§5.3). -/
theorem area_commutator_pow (P : Group.Presentation G (Fin 2))
    (hP : P.rel = {⁅FreeGroup.of (0 : Fin 2), FreeGroup.of (1 : Fin 2)⁆}) (n : ℕ) :
    area P ⁅FreeGroup.of (0 : Fin 2) ^ n, FreeGroup.of (1 : Fin 2) ^ n⁆ =
      ((n ^ 2 : ℕ) : ℕ∞) := by
  sorry

/-- The Dehn function of `⟨a, b | a b a⁻¹ b⁻¹⟩` is quadratic (§5.3). -/
theorem dehnEquiv_dehn_sq (P : Group.Presentation G (Fin 2))
    (hP : P.rel = {⁅FreeGroup.of (0 : Fin 2), FreeGroup.of (1 : Fin 2)⁆}) :
    DehnEquiv (dehn P) fun n ↦ n ^ 2 := by
  sorry

/-- The Dehn function of `⟨a, s | s⁻¹ a s = a²⟩` is exponential (§5.4). Here `a` is the
generator `0` and `s` the generator `1`. -/
theorem dehnEquiv_dehn_two_pow (P : Group.Presentation G (Fin 2))
    (hP : P.rel = {((FreeGroup.of (1 : Fin 2))⁻¹ * FreeGroup.of (0 : Fin 2) *
      FreeGroup.of (1 : Fin 2) * (FreeGroup.of (0 : Fin 2) ^ 2)⁻¹)}) :
    DehnEquiv (dehn P) fun n ↦ 2 ^ n := by
  sorry

/-! ## Layer 6: the word problem -/

/-- The word problem of a finite presentation is decidable iff its Dehn function is computable
(§6.2). -/
theorem computablePred_wordProd_eq_one_iff {k : ℕ} (P : Group.Presentation G (Fin k))
    (hP : P.rel.Finite) :
    (ComputablePred fun l : List (Fin k × Bool) ↦ P.wordProd l = 1) ↔ Computable (dehn P) := by
  sorry

/-- The word problem is decidable iff the Dehn function has a computable upper bound (§6.2). -/
theorem computablePred_wordProd_eq_one_iff_exists {k : ℕ} (P : Group.Presentation G (Fin k))
    (hP : P.rel.Finite) :
    (ComputablePred fun l : List (Fin k × Bool) ↦ P.wordProd l = 1) ↔
      ∃ g : ℕ → ℕ, Computable g ∧ ∀ n, dehn P n ≤ g n := by
  sorry

end TauCetiRoadmap.DehnFunctions
