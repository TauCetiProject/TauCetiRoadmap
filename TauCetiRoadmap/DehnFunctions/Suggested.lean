module

import Mathlib

/-!
# DehnFunctions: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib, each
theorem with `sorry`; the forms are suggestions.

The definitions `symmRel`, `IsConjRelDecomp`, `area`, `kerBall` and `dehn` are those of the file
`Mathlib/Geometry/Group/DehnFunction.lean` of a Mathlib pull request, where they live in the
namespace `Group.Presentation`; here they take the presentation as an explicit argument.

Stated here: area and the Dehn function (§§1.1–1.2); the comparison of functions (§2.1); the
comparison lemma and independence of the presentation (§3.1); the cocycle lower bound (§4.2),
with the group ring unfolded to finitely supported functions `G →₀ ℤ`; presentations without
relators and finite groups (§§5.1–5.2); the Dehn functions of `ℤ²` and `BS(1, 2)` (§§5.3–5.4),
for any presentation with the given relator; bounded conjugating elements and the word problem
(§§6.1–6.2).

`area_ne_top_iff`, `area_mul_le`, `area_conj`, `dehn_le_iff`, `dehn_mono` and `DehnLE.trans` are
sanity checks of the definitions of §§1.1, 1.2 and 2.1, and `dehn_eq_zero_of_rel_eq_empty` is the
boundary case without relators; the headline theorems are the others.

Not stated here: quasi-isometry invariance (§3.3), since quasi-isometry of finitely generated
groups is CoarseGeometryOfGroupsDictionary §1.4 and neither Mathlib nor Tau Ceti has
quasi-isometries at the pins. Transport of area (§1.3), polynomials and exponentials (§2.2),
short relators (§3.2) and chains (§4.1) are lemmas for other sections; they lack no carrier and
are left to the README, as are four constructions: the standard presentation of a presented group
(§1.3), the presentation by short relators (§3.2), the Fox cocycle (§4.2) and the
Baumslag–Solitar groups (§5.4).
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

/-- The Dehn function is the least monotone isoperimetric function (§1.2). -/
theorem dehn_le_iff [Finite α] (P : Group.Presentation G α) {n m : ℕ} :
    dehn P n ≤ m ↔ ∀ w ∈ kerBall P n, area P w ≤ m := by
  sorry

/-- The Dehn function is monotone (§1.2). -/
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

/-- **The comparison lemma** (§3.1). Homomorphisms `φ`, `ψ` between the free groups that map
kernel to kernel, with `ψ ∘ φ` the identity modulo the kernel of `Q`, give `Q.dehn ≼ P.dehn`. -/
theorem dehn_dehnLE_of_hom {H β : Type*} [Group H] [DecidableEq α] [DecidableEq β] [Finite α]
    [Finite β] (P : Group.Presentation G α) (Q : Group.Presentation H β) (hP : P.rel.Finite)
    (φ : FreeGroup β →* FreeGroup α) (ψ : FreeGroup α →* FreeGroup β)
    (hφ : ∀ w ∈ Q.lift.ker, φ w ∈ P.lift.ker) (hψ : ∀ r ∈ P.rel, ψ r ∈ Q.lift.ker)
    (hψφ : ∀ b : β, (FreeGroup.of b)⁻¹ * ψ (φ (FreeGroup.of b)) ∈ Q.lift.ker) :
    DehnLE (dehn Q) (dehn P) := by
  sorry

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

/-- A presentation without relators has Dehn function `0`, for every index type (§5.1). -/
theorem dehn_eq_zero_of_rel_eq_empty [DecidableEq α] (P : Group.Presentation G α)
    (hP : P.rel = ∅) : dehn P = 0 := by
  sorry

/-- A finite group has Dehn function `0`, up to `≃` (§5.2). -/
theorem isDehnFunction_zero_of_finite [Finite G] : IsDehnFunction G 0 := by
  sorry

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

/-- A word of area `N` is a product of at most `N` conjugates `u * r * u⁻¹` of relators and
inverse relators with `u` of norm at most `M * N + FreeGroup.norm w`, where `M` bounds the norms
of the relators (§6.1). -/
theorem exists_isConjRelDecomp_norm_le [DecidableEq α] (P : Group.Presentation G α) {M N : ℕ}
    (hM : ∀ r ∈ P.rel, FreeGroup.norm r ≤ M) {w : FreeGroup α} (hN : area P w = N) :
    ∃ l : List (FreeGroup α), IsConjRelDecomp P w l ∧ l.length ≤ N ∧
      ∀ x ∈ l, ∃ u, ∃ r ∈ symmRel P,
        FreeGroup.norm u ≤ M * N + FreeGroup.norm w ∧ x = u * r * u⁻¹ := by
  sorry

/-- For a finite presentation, the word problem is decidable iff the Dehn function has a
computable upper bound, iff the Dehn function is computable (§6.2). -/
theorem computablePred_wordProd_eq_one_tfae {k : ℕ} (P : Group.Presentation G (Fin k))
    (hP : P.rel.Finite) :
    List.TFAE [ComputablePred fun l : List (Fin k × Bool) ↦ P.wordProd l = 1,
      ∃ g : ℕ → ℕ, Computable g ∧ ∀ n, dehn P n ≤ g n,
      Computable (dehn P)] := by
  sorry

end TauCetiRoadmap.DehnFunctions
