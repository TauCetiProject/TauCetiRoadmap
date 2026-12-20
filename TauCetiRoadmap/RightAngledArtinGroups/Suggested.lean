module

import Mathlib
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic

/-!
# RightAngledArtinGroups: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
It states the roadmap's main definitions and headline theorems against the pinned Mathlib and
Tau Ceti, each theorem with `sorry`; the forms are suggestions.

The element of a word `l : List (V × Bool)` is written `wordElt Γ l`, the image of
`FreeGroup.mk l`; it is `P.wordProd l` for the standard family `P` of the conventions. The
standard family is given as a hypothesis `P.val = of Γ`, so that no generating family has to be
constructed here.

Stated here: the group, its universal property and the graphs with no edges and with all edges
(§1.1); induced subgraphs, their retractions, pairs of vertices and commutativity (§1.2); joins
and disjoint sums (§1.3); pilings (§2.1); reduced words and the normal form theorem (§2.2);
torsion and powers (§2.3); the embedding into a right-angled Coxeter group and its index
(§3.1); squares in the braid group on three strands (§3.2); the kernel of the map to the
integers (§3.3); the growth series (§4.1); the hyperbolicity criterion (§4.2).

Copied from other roadmaps, the originals not being in the pinned libraries: `growthSeries`
(GrowthOfGroups §2.1), with the number of elements of each word length written out;
`Group.Generators.IsHyperbolicWith` and `Group.IsHyperbolic` (HyperbolicGroups §4.1), the
four-point condition being written for the distances `P.wordLength (g⁻¹ * h)`.

`commute_of`, `nonempty_mulEquiv_freeGroup` and `nonempty_mulEquiv_finsupp` are sanity checks of
the definition of §1.1.

Not stated here: the decidability of equality (§2.1), since an instance is data and `sorry`
stands only in theorems, and `piling_eq_iff` is the statement behind it; the bound for the
asymptotic dimension (§4.2), since `Group.asdim` is defined only in AsymptoticDimension §4.1.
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

/-- A graph with no edges gives a free group (§1.1). -/
theorem nonempty_mulEquiv_freeGroup (V : Type*) :
    Nonempty (RightAngledArtinGroup (⊥ : SimpleGraph V) ≃* FreeGroup V) := by
  sorry

/-- A complete graph gives a free abelian group (§1.1). -/
theorem nonempty_mulEquiv_finsupp (V : Type*) :
    Nonempty (RightAngledArtinGroup (⊤ : SimpleGraph V) ≃* Multiplicative (V →₀ ℤ)) := by
  sorry

/-- Induced subgraphs give injective homomorphisms: the plain form of Theorem 14.1 of
clayMargalit17, a consequence of `exists_leftInverse_hom_induce` (§1.2). -/
theorem exists_injective_hom_induce (Γ : SimpleGraph V) (s : Set V) :
    ∃ φ : RightAngledArtinGroup (Γ.induce s) →* RightAngledArtinGroup Γ,
      Function.Injective φ ∧ ∀ v : s, φ (of (Γ.induce s) v) = of Γ v := by
  sorry

/-- The homomorphism of an induced subgraph has a retraction, which sends the generators of the
vertices outside `s` to `1` (§1.2). -/
theorem exists_leftInverse_hom_induce (Γ : SimpleGraph V) (s : Set V) :
    ∃ (φ : RightAngledArtinGroup (Γ.induce s) →* RightAngledArtinGroup Γ)
      (ρ : RightAngledArtinGroup Γ →* RightAngledArtinGroup (Γ.induce s)),
      (∀ v : s, φ (of (Γ.induce s) v) = of Γ v) ∧ Function.LeftInverse ρ φ ∧
        ∀ v ∉ s, ρ (of Γ v) = 1 := by
  sorry

/-- Adjacent vertices generate a subgroup isomorphic to `ℤ²` (§1.2). -/
theorem nonempty_mulEquiv_closure_pair {Γ : SimpleGraph V} {v w : V} (h : Γ.Adj v w) :
    Nonempty (Subgroup.closure {of Γ v, of Γ w} ≃* Multiplicative (ℤ × ℤ)) := by
  sorry

/-- Distinct non-adjacent vertices generate a free group of rank two (§1.2). -/
theorem injective_lift_pair {Γ : SimpleGraph V} {v w : V} (hvw : v ≠ w) (h : ¬Γ.Adj v w) :
    Function.Injective (FreeGroup.lift ![of Γ v, of Γ w]) := by
  sorry

/-- The group is commutative exactly for complete graphs (§1.2). -/
theorem mul_comm_iff (Γ : SimpleGraph V) :
    (∀ g h : RightAngledArtinGroup Γ, g * h = h * g) ↔ Γ = ⊤ := by
  sorry

/-- A join of graphs gives a direct product (§1.3). -/
theorem nonempty_mulEquiv_prod (Γ : SimpleGraph V) (s : Set V)
    (h : ∀ v ∈ s, ∀ w ∉ s, Γ.Adj v w) :
    Nonempty (RightAngledArtinGroup Γ ≃*
      RightAngledArtinGroup (Γ.induce s) × RightAngledArtinGroup (Γ.induce sᶜ)) := by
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

/-- A word is reduced when it has no subword `x u x⁻¹` in which every letter of `u` has its
vertex adjacent to that of `x` (§2.2). -/
def IsReduced (Γ : SimpleGraph V) (l : List (V × Bool)) : Prop :=
  ¬∃ (l₁ u l₂ : List (V × Bool)) (x : V × Bool),
    l = l₁ ++ x :: u ++ (x.1, !x.2) :: l₂ ∧ ∀ y ∈ u, Γ.Adj x.1 y.1

/-- A word is geodesic for the standard family iff it is reduced (§2.2). -/
theorem isGeodesic_iff_isReduced (Γ : SimpleGraph V)
    (P : Group.Generators (RightAngledArtinGroup Γ) V) (hP : P.val = of Γ)
    (l : List (V × Bool)) : P.IsGeodesic l ↔ IsReduced Γ l := by
  sorry

/-- The normal form theorem: two reduced words represent the same element iff one is obtained
from the other by exchanging consecutive letters with adjacent vertices (§2.2). -/
theorem wordElt_eq_iff_of_isReduced (Γ : SimpleGraph V) {l l' : List (V × Bool)}
    (hl : IsReduced Γ l) (hl' : IsReduced Γ l') :
    wordElt Γ l = wordElt Γ l' ↔
      Relation.ReflTransGen (fun m m' ↦ ∃ (m₁ m₂ : List (V × Bool)) (x y : V × Bool),
        Γ.Adj x.1 y.1 ∧ m = m₁ ++ x :: y :: m₂ ∧ m' = m₁ ++ y :: x :: m₂) l l' := by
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

/-- For finite `V`, the image in the right-angled Coxeter group has index `2 ^ |V|` (§3.1). -/
theorem index_range_eq_two_pow (Γ : SimpleGraph V) [Fintype V] [DecidableEq V]
    [DecidableRel (davisJanuszkiewicz Γ).Adj]
    (β : RightAngledArtinGroup Γ →* (coxeterMatrix (davisJanuszkiewicz Γ)).Group)
    (hβ : ∀ v, β (of Γ v) =
      (coxeterMatrix (davisJanuszkiewicz Γ)).simple (v, true) *
        (coxeterMatrix (davisJanuszkiewicz Γ)).simple (v, false)) :
    β.range.index = 2 ^ Fintype.card V := by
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

/-! ## Layer 4: invariants -/

variable {G ι : Type*} [Group G]

/-- The growth series: the coefficient of `X ^ n` is the number of elements of word length `n`
(copy of GrowthOfGroups §2.1). -/
noncomputable def growthSeries (P : Group.Generators G ι) : PowerSeries ℤ :=
  PowerSeries.mk fun n ↦ (Nat.card {g : G // P.wordLength g = n} : ℤ)

/-- The growth series for the standard family; the sum is over the cliques of `Γ` (§4.1). -/
theorem growthSeries_mul_sum_cliques (Γ : SimpleGraph V) [Fintype V] [DecidableEq V]
    [DecidableRel Γ.Adj] (P : Group.Generators (RightAngledArtinGroup Γ) V) (hP : P.val = of Γ) :
    growthSeries P * ∑ K ∈ {K : Finset V | Γ.IsClique (K : Set V)},
        (-2 * PowerSeries.X) ^ K.card * (1 + PowerSeries.X) ^ (Fintype.card V - K.card) =
      (1 + PowerSeries.X) ^ Fintype.card V := by
  sorry

/-- The four-point condition for the word metric of `P`, in distance form (copy of
HyperbolicGroups §4.1). -/
def Group.Generators.IsHyperbolicWith (P : Group.Generators G ι) (δ : ℝ) : Prop :=
  ∀ w x y z : G,
    (P.wordLength (x⁻¹ * z) + P.wordLength (w⁻¹ * y) : ℝ) ≤
      max (P.wordLength (x⁻¹ * y) + P.wordLength (w⁻¹ * z) : ℝ)
        (P.wordLength (y⁻¹ * z) + P.wordLength (w⁻¹ * x) : ℝ) + 2 * δ

/-- A hyperbolic group: some finite generating family has a hyperbolic word metric (copy of
HyperbolicGroups §4.1). -/
class Group.IsHyperbolic (G : Type*) [Group G] : Prop where
  exists_isHyperbolicWith :
    ∃ (n : ℕ) (P : Group.Generators G (Fin n)) (δ : ℝ), Group.Generators.IsHyperbolicWith P δ

/-- For finite `V`, the group is hyperbolic iff the graph has no edges (§4.2). -/
theorem isHyperbolic_iff (Γ : SimpleGraph V) [Finite V] :
    Group.IsHyperbolic (RightAngledArtinGroup Γ) ↔ Γ = ⊥ := by
  sorry

end TauCetiRoadmap.RightAngledArtinGroups
