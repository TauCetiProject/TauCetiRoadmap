module

import Mathlib
import TauCeti.Probability.GraphicalModel.ChainRule
import TauCeti.Probability.GraphicalModel.Intersection
import TauCeti.Combinatorics.SimpleGraph.Chordal.Elimination.Order

/-!
# Faithful laws and Markov equivalence: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive specification is
`README.md`. This file states the central objects and headline theorems from every layer, with
`sorry` proofs where the roadmap requires new mathematics. The remaining API, closure lemmas,
checks, examples and boundary conditions in `README.md` are targets of the same standing.

The local definitions of acyclicity, parents, recursive factorization and d-separation
follow GraphicalModelsAndConditionalIndependence §§4.1–4.3. The pinned library supplies
conditional independence by margins. The witness subgraph construction is specified in README §2.1.

The file covers the four connected layers of the roadmap:

* conditional-independence statements, independence models, maps, faithfulness and product laws;
* witness laws, semantic completeness and existence of a faithful finite law;
* skeletons, unshielded colliders, covered reversals and Markov equivalence;
* partially directed graphs, essential graphs, protection and the essential-graph characterization.
-/

noncomputable section

open Finset Set
open scoped NNReal

namespace TauCetiRoadmap.FaithfulLawsAndMarkovEquivalence

/-! ## Supplier definitions and conventions -/

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Acyclicity in the form specified by GraphicalModelsAndConditionalIndependence §4.1. -/
def IsAcyclic (G : Digraph V) : Prop :=
  ∀ v, ¬Relation.TransGen G.Adj v v

/-- The finite parent set of GraphicalModelsAndConditionalIndependence §4.1. -/
def parents (G : Digraph V) (v : V) : Finset V := by
  classical
  exact Finset.univ.filter fun u ↦ G.Adj u v

/-- An open simple path has activated colliders and unconditioned noncolliders. -/
def IsOpenPath (G : Digraph V) (C : Finset V) (path : List V) : Prop :=
  path.Nodup ∧
  (∀ left right before after, path = before ++ left :: right :: after →
    G.Adj left right ∨ G.Adj right left) ∧
  ∀ left middle right before after, path = before ++ left :: middle :: right :: after →
    let collider := G.Adj left middle ∧ G.Adj right middle
    (collider → ∃ target ∈ C, Relation.ReflTransGen G.Adj middle target) ∧
    (¬collider → middle ∉ C)

/-- No open path connects the two sides given the conditioning set. -/
def DSeparated (G : Digraph V) (A B C : Finset V) : Prop :=
  ¬∃ path : List V, IsOpenPath G C path ∧
    (∃ start ∈ A, path.head? = some start) ∧ (∃ finish ∈ B, path.getLast? = some finish)

/-! ## Layer 1: independence models and faithful laws -/

/-! ### 1.1 Conditional-independence statements -/

/-- A conditional-independence statement with pairwise disjoint sides and conditioning set. -/
structure CIStatement (V : Type*) [DecidableEq V] where
  left : Finset V
  right : Finset V
  condition : Finset V
  left_right : Disjoint left right
  left_condition : Disjoint left condition
  right_condition : Disjoint right condition

namespace CIStatement

/-- Exchange the two sides of a conditional-independence statement. -/
def swap (S : CIStatement V) : CIStatement V where
  left := S.right
  right := S.left
  condition := S.condition
  left_right := S.left_right.symm
  left_condition := S.right_condition
  right_condition := S.left_condition

omit [Fintype V] in
/-- Exchanging sides is an involution. -/
@[simp]
theorem swap_swap (S : CIStatement V) : S.swap.swap = S := by
  cases S
  rfl

/-- Transport a conditional-independence statement along an equivalence of vertex types. -/
def map {W : Type*} [DecidableEq W] (e : V ≃ W) (S : CIStatement V) : CIStatement W := by
  classical
  refine
    { left := S.left.map e.toEmbedding
      right := S.right.map e.toEmbedding
      condition := S.condition.map e.toEmbedding
      left_right := ?_
      left_condition := ?_
      right_condition := ?_ }
  · simpa only [Finset.disjoint_map] using S.left_right
  · simpa only [Finset.disjoint_map] using S.left_condition
  · simpa only [Finset.disjoint_map] using S.right_condition

end CIStatement

/-- An independence model is a set of conditional-independence statements. -/
abbrev IndependenceModel (V : Type*) [DecidableEq V] := Set (CIStatement V)

namespace IndependenceModel

/-- An independence model is an independence map of another when every statement in the first
model belongs to the second. -/
def IsIMap (M N : IndependenceModel V) : Prop := M ⊆ N

/-- An independence model is a dependence map of another when the reverse inclusion holds. -/
def IsDMap (M N : IndependenceModel V) : Prop := N ⊆ M

/-- A perfect map represents exactly the same independence statements. -/
def IsPerfectMap (M N : IndependenceModel V) : Prop := M = N

omit [Fintype V] in
/-- Perfection is equivalent to both inclusions. -/
theorem isPerfectMap_iff_isIMap_and_isDMap (M N : IndependenceModel V) :
    M.IsPerfectMap N ↔ M.IsIMap N ∧ M.IsDMap N := by
  exact Set.Subset.antisymm_iff

end IndependenceModel

/-! ### 1.2 Independence models of laws and digraphs -/

variable {X : V → Type*} [∀ v, Fintype (X v)] [∀ v, DecidableEq (X v)]

/-- A product of normalized kernels depending only on each vertex and its parents. -/
def DagFactorizes (G : Digraph V) (p : (∀ v, X v) → ℝ≥0) : Prop :=
  ∃ kernel : V → (∀ v, X v) → ℝ≥0,
    (∀ v (x y : ∀ w, X w), (∀ w ∈ insert v (parents G v), x w = y w) → kernel v x = kernel v y) ∧
    (∀ v x, ∑ value : X v, kernel v (Function.update x v value) = 1) ∧
    ∀ x, p x = ∏ v, kernel v x

/-- The independence model of a finite law. -/
def lawIndependenceModel (p : (∀ v, X v) → ℝ≥0) : IndependenceModel V :=
  {S | TauCeti.GraphicalModel.CondIndep p S.left S.right S.condition}

/-- The d-separation independence model of a digraph. -/
def dSeparationModel (G : Digraph V) : IndependenceModel V :=
  {S | DSeparated G S.left S.right S.condition}

/-- Total mass one for a finite law. -/
def IsProbabilityLaw (p : (∀ v, X v) → ℝ≥0) : Prop :=
  ∑ x, p x = 1

/-! ### 1.3 Maps and faithfulness -/

/-- A digraph displays only conditional independences valid in the law. -/
def IsIMap (G : Digraph V) (p : (∀ v, X v) → ℝ≥0) : Prop :=
  IndependenceModel.IsIMap (dSeparationModel G) (lawIndependenceModel p)

/-- Every conditional independence of the law is displayed by the digraph. -/
def IsDMap (G : Digraph V) (p : (∀ v, X v) → ℝ≥0) : Prop :=
  IndependenceModel.IsDMap (dSeparationModel G) (lawIndependenceModel p)

/-- A digraph is a perfect map of a law when the two independence models agree. -/
def IsPerfectMap (G : Digraph V) (p : (∀ v, X v) → ℝ≥0) : Prop :=
  IndependenceModel.IsPerfectMap (dSeparationModel G) (lawIndependenceModel p)

/-- A law is faithful to a digraph when its conditional independences are exactly the
d-separations of the digraph. -/
def IsFaithful (p : (∀ v, X v) → ℝ≥0) (G : Digraph V) : Prop :=
  lawIndependenceModel p = dSeparationModel G

/-- A perfect graph map is equivalent to faithfulness of the law. -/
theorem isPerfectMap_iff_isFaithful (G : Digraph V) (p : (∀ v, X v) → ℝ≥0) :
    IsPerfectMap G p ↔ IsFaithful p G := by
  exact eq_comm

/-! ### 1.4 Products of finite laws -/

variable {Y : V → Type*} [∀ v, Fintype (Y v)] [∀ v, DecidableEq (Y v)]

/-- Pointwise product of two finite laws on pointwise product state spaces. -/
def prodLaw (p : (∀ v, X v) → ℝ≥0) (q : (∀ v, Y v) → ℝ≥0) :
    (∀ v, X v × Y v) → ℝ≥0 :=
  fun x ↦ p (fun v ↦ (x v).1) * q (fun v ↦ (x v).2)

/-- Products preserve normalization. -/
theorem isProbabilityLaw_prodLaw {p : (∀ v, X v) → ℝ≥0} {q : (∀ v, Y v) → ℝ≥0}
    (hp : IsProbabilityLaw p) (hq : IsProbabilityLaw q) :
    IsProbabilityLaw (prodLaw p q) := by
  sorry

/-- For factors of nonzero mass the product model is their intersection. -/
theorem lawIndependenceModel_prodLaw {p : (∀ v, X v) → ℝ≥0}
    {q : (∀ v, Y v) → ℝ≥0} (hp : ∑ x, p x ≠ 0) (hq : ∑ y, q y ≠ 0) :
    lawIndependenceModel (prodLaw p q) =
      lawIndependenceModel p ∩ lawIndependenceModel q := by
  sorry

/-! ## Layer 2: completeness of d-separation -/

/-- Total mass with an explicitly supplied dependent finite-state instance. -/
def totalMassFor (X : V → Type) (fintypeX : ∀ v, Fintype (X v))
    (law : (∀ v, X v) → ℝ≥0) : ℝ≥0 := by
  letI : ∀ v, Fintype (X v) := fintypeX
  letI : Fintype (∀ v, X v) := Fintype.ofFinite _
  exact ∑ x, law x

/-- A finite law with its state family, instances and normalization. -/
structure FiniteLawPackage (V : Type*) [Fintype V] where
  X : V → Type
  fintypeX : ∀ v, Fintype (X v)
  decidableEqX : ∀ v, DecidableEq (X v)
  nonemptyX : ∀ v, Nonempty (X v)
  law : (∀ v, X v) → ℝ≥0
  totalMassOne : totalMassFor X fintypeX law = 1

attribute [local instance] FiniteLawPackage.fintypeX FiniteLawPackage.decidableEqX

/-! ### 2.2 Finite witness laws -/

/-- A failed d-separation statement has a finite factorizing witness law that violates the
corresponding conditional independence. `DagFactorizes` is the supplier predicate of
GraphicalModelsAndConditionalIndependence §4.2. -/
theorem exists_witnessLaw
    {G : Digraph V} {S : CIStatement V} (hG : IsAcyclic G)
    (hS : ¬DSeparated G S.left S.right S.condition) :
    ∃ P : FiniteLawPackage V,
      DagFactorizes G P.law ∧
        ¬TauCeti.GraphicalModel.CondIndep P.law S.left S.right S.condition := by
  sorry

/-! ### 2.3 Semantic completeness -/

/-- D-separation is complete for finite factorizing probability laws. -/
theorem dSeparated_iff_forall_factorizingLaw
    {G : Digraph V} (hG : IsAcyclic G) (S : CIStatement V) :
    DSeparated G S.left S.right S.condition ↔
      ∀ (P : FiniteLawPackage V),
        DagFactorizes G P.law →
          TauCeti.GraphicalModel.CondIndep P.law S.left S.right S.condition := by
  sorry

/-! ### 2.4 Existence of faithful finite laws -/

/-- A finite probability law faithful to a fixed digraph. -/
structure FaithfulLawPackage (G : Digraph V) extends FiniteLawPackage V where
  faithful : IsFaithful toFiniteLawPackage.law G

/-- Every acyclic digraph admits a faithful finite law. -/
theorem exists_faithfulLaw (G : Digraph V) (hG : IsAcyclic G) :
    Nonempty (FaithfulLawPackage G) := by
  sorry

/-! ## Layer 3: Markov equivalence -/

/-! ### 3.1 Skeletons and unshielded colliders -/

/-- The simple undirected skeleton of a digraph. -/
def skeleton (G : Digraph V) : SimpleGraph V where
  Adj a b := a ≠ b ∧ (G.Adj a b ∨ G.Adj b a)
  symm := ⟨fun _ _ h ↦ ⟨h.1.symm, h.2.symm⟩⟩
  loopless := ⟨fun _ h ↦ h.1 rfl⟩

/-- An induced collider whose endpoints are not adjacent. -/
def IsUnshieldedCollider (G : Digraph V) (a b c : V) : Prop :=
  a ≠ b ∧ b ≠ c ∧ a ≠ c ∧ G.Adj a b ∧ G.Adj c b ∧ ¬(skeleton G).Adj a c

omit [Fintype V] [DecidableEq V] in
/-- Exchanging the endpoints preserves an unshielded collider. -/
theorem isUnshieldedCollider_symm {G : Digraph V} {a b c : V} :
    IsUnshieldedCollider G a b c ↔ IsUnshieldedCollider G c b a := by
  simp only [IsUnshieldedCollider, ne_comm, SimpleGraph.adj_comm]
  tauto

/-! ### 3.2 Recovering the skeleton and colliders from separation -/

/-- Conditioning sets that d-separate two singleton vertices. -/
def separatingSets (G : Digraph V) (a b : V) : Finset (Finset V) := by
  classical
  exact Finset.univ.filter fun C ↦
    Disjoint C {a, b} ∧ DSeparated G {a} {b} C

/-- Adjacent vertices admit no separating set, and conversely. -/
theorem skeleton_adj_iff_separatingSets_eq_empty {G : Digraph V} (hG : IsAcyclic G)
    {a b : V} (hab : a ≠ b) :
    (skeleton G).Adj a b ↔ separatingSets G a b = ∅ := by
  sorry

/-! ### 3.3 Covered arrows and reversals -/

/-- A covered arrow has the same parents at its endpoints, apart from its tail. -/
def IsCoveredArrow (G : Digraph V) (a b : V) : Prop :=
  G.Adj a b ∧ parents G b = insert a (parents G a)

/-- Reverse one selected arrow and leave every other ordered pair unchanged. -/
def reverseArrow (G : Digraph V) (a b : V) : Digraph V where
  Adj x y := if x = a ∧ y = b then False else if x = b ∧ y = a then True else G.Adj x y

/-- Reversing a covered arrow preserves acyclicity. -/
theorem isAcyclic_reverseArrow_of_covered {G : Digraph V} {a b : V}
    (hG : IsAcyclic G) (hab : IsCoveredArrow G a b) :
    IsAcyclic (reverseArrow G a b) := by
  sorry

/-! ### 3.4 Characterization of Markov equivalence -/

/-- Equality of the d-separation independence models. -/
def MarkovEquivalent (G H : Digraph V) : Prop :=
  dSeparationModel G = dSeparationModel H

/-- Skeletons and unshielded colliders determine Markov equivalence. -/
theorem markovEquivalent_iff_skeleton_eq_and_colliders {G H : Digraph V}
    (hG : IsAcyclic G) (hH : IsAcyclic H) :
    MarkovEquivalent G H ↔
      skeleton G = skeleton H ∧
        ∀ a b c, IsUnshieldedCollider G a b c ↔ IsUnshieldedCollider H a b c := by
  sorry

/-- Covered reversals preserve acyclicity, the skeleton and the unshielded colliders
at every step of the transformation in §3.3. -/
theorem exists_coveredReversalSequence {G H : Digraph V} (hG : IsAcyclic G)
    (hH : IsAcyclic H) (hs : skeleton G = skeleton H)
    (hc : ∀ a b c, IsUnshieldedCollider G a b c ↔ IsUnshieldedCollider H a b c) :
    ∃ L : List (Digraph V), L.head? = some G ∧ L.getLast? = some H ∧
      (∀ K ∈ L, IsAcyclic K ∧ skeleton K = skeleton G ∧
        ∀ a b c, IsUnshieldedCollider K a b c ↔ IsUnshieldedCollider G a b c) ∧
      ∀ i (hi : i + 1 < L.length),
        ∃ a b,
          IsCoveredArrow (L.get ⟨i, Nat.lt_of_succ_lt hi⟩) a b ∧
            L.get ⟨i + 1, hi⟩ = reverseArrow (L.get ⟨i, Nat.lt_of_succ_lt hi⟩) a b := by
  sorry

/-! ## Layer 4: essential graphs -/

/-! ### 4.1 Partially directed graphs -/

/-- A graph with asymmetric arrows and disjoint undirected lines. -/
structure PartiallyDirectedGraph (V : Type*) where
  arrow : V → V → Prop
  line : SimpleGraph V
  arrow_irrefl : ∀ v, ¬arrow v v
  arrow_asymm : ∀ ⦃a b⦄, arrow a b → ¬arrow b a
  arrow_line_disjoint : ∀ ⦃a b⦄, arrow a b → ¬line.Adj a b

namespace PartiallyDirectedGraph

/-- The skeleton obtained by forgetting arrow directions and retaining lines. -/
def skeleton (P : PartiallyDirectedGraph V) : SimpleGraph V where
  Adj a b := P.line.Adj a b ∨ P.arrow a b ∨ P.arrow b a
  symm := ⟨fun a b h ↦ by
    rcases h with h | h | h
    · exact Or.inl (P.line.symm.symm a b h)
    · exact Or.inr (Or.inr h)
    · exact Or.inr (Or.inl h)⟩
  loopless := ⟨fun v h ↦ by
    rcases h with h | h | h
    · exact P.line.loopless.irrefl v h
    · exact P.arrow_irrefl v h
    · exact P.arrow_irrefl v h⟩

/-- A digraph orientation preserves every arrow and chooses one direction for every line. -/
def IsOrientation (P : PartiallyDirectedGraph V) (G : Digraph V) : Prop :=
  IsAcyclic G ∧
    skeleton P = FaithfulLawsAndMarkovEquivalence.skeleton G ∧
    ∀ ⦃a b⦄, P.arrow a b → G.Adj a b

/-- A closed simple traversal with at least one forward arrow and no backward arrow. -/
structure SemiDirectedCycle (P : PartiallyDirectedGraph V) where
  vertices : List V
  length_bound : 4 ≤ vertices.length
  closed : vertices.head? = vertices.getLast?
  simple : vertices.dropLast.Nodup
  steps : ∀ edge ∈ vertices.zip vertices.tail, P.line.Adj edge.1 edge.2 ∨ P.arrow edge.1 edge.2
  hasArrow : ∃ edge ∈ vertices.zip vertices.tail, P.arrow edge.1 edge.2

/-- The line graph induced on the component of a vertex. -/
def chainComponentGraph (P : PartiallyDirectedGraph V) (v : V) :=
  P.line.induce {w | P.line.Reachable v w}

/-- The no-semi-directed-cycle condition. -/
def IsChainGraph (P : PartiallyDirectedGraph V) : Prop :=
  IsEmpty (SemiDirectedCycle P)

end PartiallyDirectedGraph

/-! ### 4.2 Essential graphs -/

/-- The canonical partially directed representative of a Markov-equivalence class. -/
def essentialGraph (G : Digraph V) : PartiallyDirectedGraph V := by
  let compelled : V → V → Prop := fun a b =>
    IsAcyclic G ∧ G.Adj a b ∧
      ∀ H : Digraph V, IsAcyclic H → MarkovEquivalent G H → H.Adj a b
  let reversible : V → V → Prop := fun a b =>
    IsAcyclic G ∧ (skeleton G).Adj a b ∧
      ∃ H K : Digraph V, IsAcyclic H ∧ IsAcyclic K ∧ MarkovEquivalent G H ∧
        MarkovEquivalent G K ∧ H.Adj a b ∧ K.Adj b a
  refine
    { arrow := compelled
      line := { Adj := reversible, symm := ⟨?_⟩, loopless := ⟨?_⟩ }
      arrow_irrefl := ?_
      arrow_asymm := ?_
      arrow_line_disjoint := ?_ }
  · rintro a b ⟨hG, edge, H, K, hH, hK, equivH, equivK, hab, hba⟩
    exact ⟨hG, edge.symm, K, H, hK, hH, equivK, equivH, hba, hab⟩
  · rintro v ⟨_, edge, _⟩
    exact edge.1 rfl
  · rintro v ⟨hG, loop, _⟩
    exact hG v (.single loop)
  · rintro a b ⟨hG, hab, _⟩ ⟨_, hba, _⟩
    exact hG a ((Relation.TransGen.single hab).tail hba)
  · rintro a b ⟨_, _, forced⟩ ⟨_, _, _, K, _, hK, _, equivK, _, hba⟩
    exact hK a ((Relation.TransGen.single (forced K hK equivK)).tail hba)

/-- Essential graphs classify Markov equivalence. -/
theorem essentialGraph_eq_iff {G H : Digraph V} (hG : IsAcyclic G) (hH : IsAcyclic H) :
    essentialGraph G = essentialGraph H ↔
      MarkovEquivalent G H := by
  sorry

/-! ### 4.3 Protected and strongly protected arrows -/

/-- Parent-set protection for an arrow in an acyclic digraph. -/
def IsProtectedArrow (G : Digraph V) (a b : V) : Prop :=
  G.Adj a b ∧ parents G a ≠ (parents G b).erase a

/-- The four local strong-protection configurations of README §4.3. -/
def PartiallyDirectedGraph.IsStronglyProtected (P : PartiallyDirectedGraph V) (a b : V) : Prop :=
  P.arrow a b ∧
    ((∃ c, P.arrow c a ∧ ¬(P.skeleton.Adj c b)) ∨
      (∃ c, c ≠ a ∧ P.arrow c b ∧ ¬(P.skeleton.Adj c a)) ∨
      (∃ c, P.arrow a c ∧ P.arrow c b) ∨
      (∃ c d, c ≠ d ∧ P.line.Adj a c ∧ P.line.Adj a d ∧
        P.arrow c b ∧ P.arrow d b ∧ ¬P.skeleton.Adj c d))

/-! ### 4.4 Characterization of essential graphs -/

/-- The intrinsic conditions characterizing essential graphs. The chain-component graph is the
undirected graph induced by one line-connected component, as specified in README §4.1. -/
def IsEssentialGraphCharacterization (P : PartiallyDirectedGraph V) : Prop :=
  P.IsChainGraph ∧
    (∀ v, (P.chainComponentGraph v).IsChordal) ∧
    (∀ a b c, P.arrow a b → P.line.Adj b c → ¬P.skeleton.Adj a c → False) ∧
    (∀ ⦃a b⦄, P.arrow a b → P.IsStronglyProtected a b)

/-- The four intrinsic conditions characterize essential graphs. -/
theorem isEssentialGraph_iff
    (P : PartiallyDirectedGraph V) :
    (∃ G : Digraph V, IsAcyclic G ∧ essentialGraph G = P) ↔
      IsEssentialGraphCharacterization P := by
  sorry

/-- Essential graphs have no semi-directed cycle. -/
theorem essentialGraph_isChainGraph {G : Digraph V} (hG : IsAcyclic G) :
    (essentialGraph G).IsChainGraph := by
  sorry

/-! ## Supplier pins -/

#check TauCeti.GraphicalModel.CondIndep
#check TauCeti.GraphicalModel.condIndep_union_iff
#check TauCeti.GraphicalModel.condIndep_union_of_pos
#check SimpleGraph.IsChordal
#check SimpleGraph.IsChordal.exists_isPerfectEliminationOrder

end TauCetiRoadmap.FaithfulLawsAndMarkovEquivalence
