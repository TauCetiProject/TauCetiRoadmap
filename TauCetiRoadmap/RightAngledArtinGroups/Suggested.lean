module

import Mathlib
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic

/-!
# RightAngledArtinGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`; the forms are suggestions.

The element of a word `l : List (V × Bool)` is written `wordElt Γ l`, the image of
`FreeGroup.mk l`; it is `P.wordProd l` for the standard family `P` of the conventions.

Stated here: the group and its universal property (§1.1); induced subgraphs and commutativity
(§1.2); disjoint sums (§1.3); pilings (§2.1); torsion and powers (§2.3); the embedding into a
right-angled Coxeter group (§3.1); squares in the braid group on three strands (§3.2); the
kernel of the map to the integers (§3.3). Not stated here: the normal form theorem (§2.2) and
Layer 4, which use the standard family and the definitions of other roadmaps.
-/

namespace TauCetiRoadmap.RightAngledArtinGroups

open scoped commutatorElement

variable {V W : Type*}

/-! ## Layer 1: the groups -/

/-- The relators: the commutators of adjacent generators. -/
def relators (Γ : SimpleGraph V) : Set (FreeGroup V) :=
  {r | ∃ v w, Γ.Adj v w ∧ r = ⁅FreeGroup.of v, FreeGroup.of w⁆}

/-- The right-angled Artin group of a graph (§1.1). -/
abbrev RightAngledArtinGroup (Γ : SimpleGraph V) : Type _ :=
  PresentedGroup (relators Γ)

/-- The generator of a vertex (§1.1). -/
def of (Γ : SimpleGraph V) (v : V) : RightAngledArtinGroup Γ :=
  PresentedGroup.of v

/-- The generators of adjacent vertices commute (§1.1). -/
theorem commute_of {Γ : SimpleGraph V} {v w : V} (h : Γ.Adj v w) :
    Commute (of Γ v) (of Γ w) := by
  sorry

/-- The universal property (§1.1). -/
theorem existsUnique_hom (Γ : SimpleGraph V) {H : Type*} [Group H] (f : V → H)
    (hf : ∀ v w, Γ.Adj v w → Commute (f v) (f w)) :
    ∃! φ : RightAngledArtinGroup Γ →* H, ∀ v, φ (of Γ v) = f v := by
  sorry

/-- Induced subgraphs give injective homomorphisms (§1.2). -/
theorem exists_injective_hom_induce (Γ : SimpleGraph V) (s : Set V) :
    ∃ φ : RightAngledArtinGroup (Γ.induce s) →* RightAngledArtinGroup Γ,
      Function.Injective φ ∧ ∀ v : s, φ (of (Γ.induce s) v) = of Γ v := by
  sorry

/-- The group is commutative exactly for complete graphs (§1.2). -/
theorem mul_comm_iff (Γ : SimpleGraph V) :
    (∀ g h : RightAngledArtinGroup Γ, g * h = h * g) ↔ Γ = ⊤ := by
  sorry

/-- Disjoint sums of graphs give free products (§1.3). -/
theorem nonempty_mulEquiv_coprod (Γ : SimpleGraph V) (Λ : SimpleGraph W) :
    Nonempty (RightAngledArtinGroup (Γ.sum Λ) ≃*
      Monoid.Coprod (RightAngledArtinGroup Γ) (RightAngledArtinGroup Λ)) := by
  sorry

/-! ## Layer 2: the word problem -/

/-- The beads of a piling (§2.1). -/
inductive Bead
  | pos
  | neg
  | zero
  deriving DecidableEq

/-- The bead of a sign. -/
def Bead.ofSign (ε : Bool) : Bead :=
  if ε then Bead.pos else Bead.neg

/-- One step of the piling: push the vertex `v` with sign `ε` (§2.1). -/
def pilingPush (Γ : SimpleGraph V) [DecidableEq V] [DecidableRel Γ.Adj] (π : V → List Bead)
    (v : V) (ε : Bool) : V → List Bead :=
  if (π v).getLast? = some (Bead.ofSign (!ε)) then
    fun w ↦ if Γ.Adj v w then π w else (π w).dropLast
  else
    fun w ↦ if w = v then π w ++ [Bead.ofSign ε]
      else if Γ.Adj v w then π w else π w ++ [Bead.zero]

/-- The piling of a word (§2.1). -/
def piling (Γ : SimpleGraph V) [DecidableEq V] [DecidableRel Γ.Adj] (l : List (V × Bool)) :
    V → List Bead :=
  l.foldl (fun π x ↦ pilingPush Γ π x.1 x.2) fun _ ↦ []

/-- The element represented by a word. -/
def wordElt (Γ : SimpleGraph V) (l : List (V × Bool)) : RightAngledArtinGroup Γ :=
  PresentedGroup.mk (relators Γ) (FreeGroup.mk l)

/-- Two words represent the same element iff they have the same piling (§2.1). -/
theorem piling_eq_iff (Γ : SimpleGraph V) [DecidableEq V] [DecidableRel Γ.Adj]
    (l l' : List (V × Bool)) : piling Γ l = piling Γ l' ↔ wordElt Γ l = wordElt Γ l' := by
  sorry

/-- Right-angled Artin groups are torsion-free (§2.3). -/
theorem isTorsionFree (Γ : SimpleGraph V) : IsMulTorsionFree (RightAngledArtinGroup Γ) := by
  sorry

/-- Raising the generators to the power `N` is an injective endomorphism (§2.3). -/
theorem exists_injective_hom_pow (Γ : SimpleGraph V) {N : ℕ} (hN : N ≠ 0) :
    ∃ φ : RightAngledArtinGroup Γ →* RightAngledArtinGroup Γ,
      Function.Injective φ ∧ ∀ v, φ (of Γ v) = of Γ v ^ N := by
  sorry

/-! ## Layer 3: Coxeter groups, braid groups and kernels -/

/-- The Coxeter matrix of a graph: `2` at adjacent pairs and `0` at other distinct pairs. -/
def coxeterMatrix (Γ : SimpleGraph V) [DecidableEq V] [DecidableRel Γ.Adj] :
    CoxeterMatrix V where
  M := Matrix.of fun v w ↦ if v = w then 1 else if Γ.Adj v w then 2 else 0
  isSymm := Matrix.IsSymm.ext fun v w ↦ by simp [eq_comm, Γ.adj_comm]
  diagonal v := by simp
  off_diagonal v w h := by
    simp only [Matrix.of_apply, h, ↓reduceIte]
    split_ifs <;> decide

/-- The graph of Davis and Januszkiewicz (§3.1). -/
def davisJanuszkiewicz (Γ : SimpleGraph V) : SimpleGraph (V × Bool) where
  Adj x y := x.1 ≠ y.1 ∧ (x.2 = true → y.2 = true → Γ.Adj x.1 y.1)
  symm := ⟨fun _ _ h ↦ ⟨h.1.symm, fun hy hx ↦ (h.2 hx hy).symm⟩⟩
  loopless := ⟨fun _ h ↦ h.1 rfl⟩

/-- A right-angled Artin group embeds in a right-angled Coxeter group (§3.1). -/
theorem exists_injective_hom_coxeter (Γ : SimpleGraph V) [DecidableEq V]
    [DecidableRel (davisJanuszkiewicz Γ).Adj] :
    ∃ β : RightAngledArtinGroup Γ →* (coxeterMatrix (davisJanuszkiewicz Γ)).Group,
      Function.Injective β ∧ ∀ v, β (of Γ v) =
        (coxeterMatrix (davisJanuszkiewicz Γ)).simple (v, true) *
          (coxeterMatrix (davisJanuszkiewicz Γ)).simple (v, false) := by
  sorry

/-- The squares of the standard generators of the braid group on three strands generate a free
group (§3.2). -/
theorem injective_lift_sigma_sq :
    Function.Injective
      (FreeGroup.lift fun i : Fin 2 ↦ (TauCeti.BraidGroup.sigma (n := 3) i) ^ 2) := by
  sorry

/-- For a connected graph, the kernel of the map to `ℤ` is generated by the elements `v w⁻¹`
for adjacent `v`, `w` (§3.3). -/
theorem ker_eq_closure (Γ : SimpleGraph V) (hΓ : Γ.Connected)
    (χ : RightAngledArtinGroup Γ →* Multiplicative ℤ)
    (hχ : ∀ v, χ (of Γ v) = Multiplicative.ofAdd 1) :
    χ.ker = Subgroup.closure {g | ∃ v w, Γ.Adj v w ∧ g = of Γ v * (of Γ w)⁻¹} := by
  sorry

end TauCetiRoadmap.RightAngledArtinGroups
