module

public import Mathlib
public import TauCeti.Topology.Algebra.Group.Perm
public import TauCeti.Combinatorics.Ramsey.Hypergraph
public import TauCeti.GroupTheory.Amenable.Basic
public import TauCeti.Combinatorics.SimpleGraph.ExtensionProperty

/-!
# Structural Ramsey theory and topological dynamics: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Stated here: flows, extreme amenability, universal minimal flows and unique ergodicity (Layer 1);
automorphism groups as subgroups of `Equiv.Perm M` and the space of linear orders with its orbit
closure `X*` (Layer 0); the embedding and copy forms of the Ramsey property and the ordering
property (Layer 2); the Nešetřil–Rödl theorem for ordered `K_n`-free graphs (§2.4); the
Kechris–Pestov–Todorčević correspondence (Layer 3); and the applications to `Aut(ℚ, <)`, `S∞`,
the Rado graph and the Henson graphs (Layer 4).

Admitted: every statement below, with `sorry`.
-/

@[expose] public section

open Set Topology MeasureTheory FirstOrder Language

namespace TauCetiRoadmap.StructuralRamseyAndTopologicalDynamics

universe u v w

/-! ### Layer 1: flows of a topological group -/

section Flows

variable (G : Type u) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A topological group is *extremely amenable* when every jointly continuous action on a nonempty
compact Hausdorff space (in universe `v`) has a fixed point. -/
def ExtremelyAmenable : Prop :=
  ∀ (X : Type v) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    [MulAction G X] [ContinuousSMul G X], ∃ x : X, ∀ g : G, g • x = x

/-- `X` is a *universal minimal flow* of `G`: a minimal flow that maps equivariantly onto every
minimal flow in the same universe. -/
def IsUniversalMinimalFlow (X : Type u) [TopologicalSpace X] [MulAction G X] : Prop :=
  CompactSpace X ∧ T2Space X ∧ Nonempty X ∧ ContinuousSMul G X ∧ MulAction.IsMinimal G X ∧
    ∀ (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [Nonempty Y]
      [MulAction G Y] [ContinuousSMul G Y] [MulAction.IsMinimal G Y],
      ∃ π : X → Y, Continuous π ∧ Function.Surjective π ∧ ∀ (g : G) (x : X), π (g • x) = g • π x

/-- A flow is *uniquely ergodic* when it carries exactly one invariant regular Borel probability
measure. -/
def IsUniquelyErgodic (X : Type u) [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    [MulAction G X] : Prop :=
  ∃! μ : ProbabilityMeasure X, (μ : Measure X).Regular ∧ SMulInvariantMeasure G X (μ : Measure X)

/-- §1.3: universal minimal flows are unique up to equivariant homeomorphism (Gutman–Li). -/
theorem IsUniversalMinimalFlow.exists_homeomorph {X Y : Type u} [TopologicalSpace X]
    [MulAction G X] [TopologicalSpace Y] [MulAction G Y] (hX : IsUniversalMinimalFlow G X)
    (hY : IsUniversalMinimalFlow G Y) :
    ∃ e : X ≃ₜ Y, ∀ (g : G) (x : X), e (g • x) = g • e x := by
  sorry

/-- §1.4: every topological group has a universal minimal flow (Ellis; KPT Theorem 1.1). -/
theorem exists_isUniversalMinimalFlow :
    ∃ (X : Type u) (_ : TopologicalSpace X) (_ : MulAction G X), IsUniversalMinimalFlow G X := by
  sorry

/-- §1.4: extreme amenability is triviality of the universal minimal flow. -/
theorem extremelyAmenable_iff_subsingleton {X : Type u} [TopologicalSpace X] [MulAction G X]
    (hX : IsUniversalMinimalFlow G X) : ExtremelyAmenable.{u, u} G ↔ Subsingleton X := by
  sorry

/-- §1.5 (Angel–Kechris–Lyons, Proposition 8.1): amenability is the existence of an invariant
regular Borel probability measure on the universal minimal flow. -/
theorem amenable_iff_exists_smulInvariantMeasure {X : Type u} [TopologicalSpace X]
    [MeasurableSpace X] [BorelSpace X] [MulAction G X] (hX : IsUniversalMinimalFlow G X) :
    TauCeti.Amenable G ↔
      ∃ μ : ProbabilityMeasure X, (μ : Measure X).Regular ∧
        SMulInvariantMeasure G X (μ : Measure X) := by
  sorry

end Flows

/-! ### Layer 0: automorphism groups and spaces of orders -/

section Automorphisms

variable (L : FirstOrder.Language.{u, v}) (M : Type w) [L.Structure M]

/-- §0.1: the automorphism group of an `L`-structure, as a subgroup of `Equiv.Perm M`. With the
pointwise topology on a discrete `M` it is a closed subgroup, hence Polish for countable `M`. -/
def autGroup : Subgroup (Equiv.Perm M) where
  carrier := Set.range fun e : M ≃[L] M => e.toEquiv
  one_mem' := ⟨Language.Equiv.refl L M, rfl⟩
  mul_mem' := by
    rintro _ _ ⟨e, rfl⟩ ⟨f, rfl⟩
    exact ⟨e.comp f, rfl⟩
  inv_mem' := by
    rintro _ ⟨e, rfl⟩
    exact ⟨e.symm, rfl⟩

theorem isClosed_autGroup [TopologicalSpace M] [DiscreteTopology M] [L.IsRelational] :
    IsClosed (autGroup L M : Set (Equiv.Perm M)) := by
  sorry

end Automorphisms

/-- Binary relations on `M`, coded as `M → M → Bool` with the product topology. -/
def BinRel (M : Type w) : Type w := M → M → Bool

namespace BinRel

variable {M : Type w}

instance : TopologicalSpace (BinRel M) := inferInstanceAs (TopologicalSpace (M → M → Bool))

instance : CompactSpace (BinRel M) := inferInstanceAs (CompactSpace (M → M → Bool))

instance : T2Space (BinRel M) := inferInstanceAs (T2Space (M → M → Bool))

/-- The logic action: `(g • r) x y = r (g⁻¹ x) (g⁻¹ y)`. -/
instance : MulAction (Equiv.Perm M) (BinRel M) where
  smul g r := fun x y => r (g⁻¹ x) (g⁻¹ y)
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

theorem smul_apply (g : Equiv.Perm M) (r : BinRel M) (x y : M) :
    (g • r) x y = r (g⁻¹ x) (g⁻¹ y) := rfl

/-- The strict linear orders on `M`. -/
def linearOrders (M : Type w) : Set (BinRel M) :=
  {r | (∀ x, r x x = false) ∧ (∀ x y z, r x y = true → r y z = true → r x z = true) ∧
    ∀ x y, x ≠ y → r x y = true ∨ r y x = true}

end BinRel

open BinRel

section Orders

variable {M : Type w} [TopologicalSpace M] [DiscreteTopology M]

/-- §0.3: the logic action on binary relations is jointly continuous. -/
instance : ContinuousSMul (Equiv.Perm M) (BinRel M) := by
  sorry

/-- §0.3: the linear orders form a closed invariant subset. -/
theorem isClosed_linearOrders : IsClosed (linearOrders M) := by
  sorry

/-- The invariant closed subsets of `BinRel M` used as flows. -/
def orbitClosure (H : Subgroup (Equiv.Perm M)) (r : BinRel M) : SubMulAction H (BinRel M) where
  carrier := closure (MulAction.orbit H r)
  smul_mem' := by
    sorry

end Orders

/-! ### Layer 2: structural Ramsey theory -/

section Ramsey

variable {L : FirstOrder.Language.{u, v}}

/-- The embedding Ramsey property of a class of structures. -/
def EmbeddingRamsey (K : Set (CategoryTheory.Bundled.{w} L.Structure)) : Prop :=
  ∀ A ∈ K, ∀ B ∈ K, ∀ k : ℕ, ∃ C ∈ K, ∀ c : (A ↪[L] C) → Fin k,
    ∃ f : B ↪[L] C, ∀ e₁ e₂ : A ↪[L] B, c (f.comp e₁) = c (f.comp e₂)

/-- The copy Ramsey property: colour the images of embeddings. -/
def CopyRamsey (K : Set (CategoryTheory.Bundled.{w} L.Structure)) : Prop :=
  ∀ A ∈ K, ∀ B ∈ K, ∀ k : ℕ, ∃ C ∈ K, ∀ c : Set C → Fin k,
    ∃ f : B ↪[L] C, ∀ e₁ e₂ : A ↪[L] B,
      c (Set.range (f.comp e₁)) = c (Set.range (f.comp e₂))

/-- §2.1: the embedding form is the copy form together with rigidity. -/
theorem embeddingRamsey_iff (K : Set (CategoryTheory.Bundled.{w} L.Structure)) :
    EmbeddingRamsey K ↔ CopyRamsey K ∧ ∀ A ∈ K, Subsingleton (A ≃[L] A) := by
  sorry

end Ramsey

/-- An *ordered embedding* of graphs on `Fin a` and `Fin c` with their natural orders: an induced
embedding that is strictly monotone. -/
structure OrdEmb {a c : ℕ} (A : SimpleGraph (Fin a)) (C : SimpleGraph (Fin c)) where
  /-- The underlying induced embedding. -/
  toEmbedding : A ↪g C
  /-- It is increasing. -/
  strictMono : StrictMono toEmbedding

/-- Composition of ordered embeddings. -/
def OrdEmb.comp {a b c : ℕ} {A : SimpleGraph (Fin a)} {B : SimpleGraph (Fin b)}
    {C : SimpleGraph (Fin c)} (f : OrdEmb B C) (e : OrdEmb A B) : OrdEmb A C :=
  ⟨f.toEmbedding.comp e.toEmbedding, f.strictMono.comp e.strictMono⟩

/-- §2.4 (Nešetřil–Rödl): for `n ≥ 3`, finite ordered `K_n`-free graphs form a Ramsey class. -/
theorem nesetril_rodl {n : ℕ} (hn : 3 ≤ n) {a b : ℕ} (A : SimpleGraph (Fin a))
    (B : SimpleGraph (Fin b)) (hB : B.CliqueFree n) (k : ℕ) :
    ∃ (c : ℕ) (C : SimpleGraph (Fin c)), C.CliqueFree n ∧ ∀ χ : OrdEmb A C → Fin k,
      ∃ f : OrdEmb B C, ∀ e₁ e₂ : OrdEmb A B, χ (f.comp e₁) = χ (f.comp e₂) := by
  sorry

/-- §2.4 (Nešetřil–Rödl, Abramson–Harrington): finite ordered graphs form a Ramsey class. -/
theorem nesetril_rodl_graph {a b : ℕ} (A : SimpleGraph (Fin a)) (B : SimpleGraph (Fin b))
    (k : ℕ) :
    ∃ (c : ℕ) (C : SimpleGraph (Fin c)), ∀ χ : OrdEmb A C → Fin k,
      ∃ f : OrdEmb B C, ∀ e₁ e₂ : OrdEmb A B, χ (f.comp e₁) = χ (f.comp e₂) := by
  sorry

/-- §2.5: the ordering property for `K_n`-free graphs. Every finite `K_n`-free graph with its
order embeds, in order, into one `K_n`-free graph under every linear order of its vertices. -/
theorem exists_orderingProperty {n : ℕ} (hn : 3 ≤ n) {a : ℕ} (A : SimpleGraph (Fin a))
    (hA : A.CliqueFree n) :
    ∃ (b : ℕ) (B : SimpleGraph (Fin b)), B.CliqueFree n ∧
      ∀ r : Fin b → Fin b → Prop, IsStrictTotalOrder (Fin b) r →
        ∃ f : A ↪g B, ∀ i j, i < j → r (f i) (f j) := by
  sorry

/-! ### Layer 3: the Kechris–Pestov–Todorčević correspondence -/

section KPT

variable (L : FirstOrder.Language.{u, v}) (M : Type u) [L.Structure M] [TopologicalSpace M]
  [DiscreteTopology M]

/-- §3.1 (KPT Theorem 4.8; Nguyen Van Thé, Theorem 1): the automorphism group of a countable
ultrahomogeneous relational structure is extremely amenable iff its age has the embedding Ramsey
property. -/
theorem extremelyAmenable_autGroup_iff [L.IsRelational] [Countable M]
    (hM : L.IsUltrahomogeneous M) :
    ExtremelyAmenable.{u, u} (autGroup L M) ↔ EmbeddingRamsey (L.age M) := by
  sorry

variable [LinearOrder M] [Language.order.Structure M] [Language.order.OrderedStructure M]

/-- The expansion order of `M`, as a point of `BinRel M`. -/
def ltRel : BinRel M := fun x y => decide (x < y)

/-- KPT Definition 7.3 read inside `M`: each finite set `A` has a finite set `B` such that `A`
under any admissible order embeds, by the restriction of an automorphism, into `B` under any
admissible order. The admissible orders on a finite set are the restrictions of the translates
`g • (<)` (KPT Proposition 7.1). -/
def HasOrderingProperty : Prop :=
  ∀ A : Finset M, ∃ B : Finset M, ∀ g h : autGroup L M, ∃ k : autGroup L M,
    (∀ a ∈ A, (k : Equiv.Perm M) a ∈ B) ∧
      ∀ a ∈ A, ∀ b ∈ A,
        ((g : Equiv.Perm M)⁻¹ a < (g : Equiv.Perm M)⁻¹ b ↔
          (h : Equiv.Perm M)⁻¹ ((k : Equiv.Perm M) a) <
            (h : Equiv.Perm M)⁻¹ ((k : Equiv.Perm M) b))

/-- §3.2 (KPT Theorem 7.4): the orbit closure of the expansion order is a minimal flow iff the
ordering property holds. -/
theorem isMinimal_orbitClosure_iff [L.IsRelational] [Countable M] (hM : L.IsUltrahomogeneous M)
    (hM' : (L.sum Language.order).IsUltrahomogeneous M) :
    MulAction.IsMinimal (autGroup L M) (orbitClosure (autGroup L M) (ltRel M)) ↔
      HasOrderingProperty L M := by
  sorry

/-- §3.3 (KPT Theorem 7.5(ii)): with the Ramsey property of the ordered age and the ordering
property, the orbit closure of the expansion order is the universal minimal flow. -/
theorem isUniversalMinimalFlow_orbitClosure [L.IsRelational] [Countable M]
    (hM : L.IsUltrahomogeneous M) (hM' : (L.sum Language.order).IsUltrahomogeneous M)
    (hR : EmbeddingRamsey ((L.sum Language.order).age M)) (hO : HasOrderingProperty L M) :
    IsUniversalMinimalFlow (autGroup L M) (orbitClosure (autGroup L M) (ltRel M)) := by
  sorry

end KPT

/-! ### Layer 4: applications -/

section Applications

/-- §4.1 (Pestov; KPT Theorem 6.5): `Aut(ℚ, <)` is extremely amenable. -/
theorem extremelyAmenable_autGroup_rat :
    letI := Language.orderStructure (M := ℚ)
    ExtremelyAmenable.{0, 0} (autGroup Language.order ℚ) := by
  sorry

/-- The linear orders on `ℕ` as an `S∞`-flow. -/
def linearOrdersFlow : SubMulAction (Equiv.Perm ℕ) (BinRel ℕ) where
  carrier := linearOrders ℕ
  smul_mem' := by
    sorry

/-- §4.2 (Glasner–Weiss; KPT Theorem 8.1(iii)): the universal minimal flow of `S∞` is the space
of linear orders of `ℕ`. -/
theorem isUniversalMinimalFlow_linearOrders :
    IsUniversalMinimalFlow (Equiv.Perm ℕ) linearOrdersFlow := by
  sorry

/-- §4.2: `S∞` is not extremely amenable. -/
theorem not_extremelyAmenable_perm_nat : ¬ ExtremelyAmenable.{0, 0} (Equiv.Perm ℕ) := by
  sorry

/-- §4.2 (Angel–Kechris–Lyons, §10, example (i)): the universal minimal flow of `S∞` is uniquely
ergodic; its invariant measure gives each order of `n` points mass `1 / n!`. -/
theorem isUniquelyErgodic_linearOrders :
    letI : MeasurableSpace linearOrdersFlow := borel _
    haveI : BorelSpace linearOrdersFlow := ⟨rfl⟩
    IsUniquelyErgodic (Equiv.Perm ℕ) linearOrdersFlow := by
  sorry

/-- §4.2: `S∞` is amenable. -/
theorem amenable_perm_nat : TauCeti.Amenable (Equiv.Perm ℕ) := by
  sorry

/-- The linear orders on `ℕ` as a flow of a subgroup of `S∞`. -/
def linearOrdersFlowOf (H : Subgroup (Equiv.Perm ℕ)) : SubMulAction H (BinRel ℕ) where
  carrier := linearOrders ℕ
  smul_mem' := by
    sorry

/-- §4.3 (KPT Theorem 8.1(i)): the universal minimal flow of the automorphism group of the Rado
graph is the space of linear orders of `ℕ`; the group is amenable (Angel–Kechris–Lyons,
Proposition 9.3) but not extremely amenable. -/
theorem rado_dynamics :
    letI := TauCeti.radoGraph.structure
    IsUniversalMinimalFlow (autGroup Language.graph ℕ)
        (linearOrdersFlowOf (autGroup Language.graph ℕ)) ∧
      TauCeti.Amenable (autGroup Language.graph ℕ) ∧
      ¬ ExtremelyAmenable.{0, 0} (autGroup Language.graph ℕ) := by
  sorry

/-- The Henson graph `H_n` on `ℕ`: `K_n`-free, and every finite `K_{n-1}`-free set `s` has, for
each finite `t` disjoint from it, a vertex outside `s ∪ t` adjacent to all of `s` and to none of
`t`. -/
def IsHensonGraph (n : ℕ) (G : SimpleGraph ℕ) : Prop :=
  G.CliqueFree n ∧ ∀ s t : Finset ℕ, Disjoint s t → (G.induce (s : Set ℕ)).CliqueFree (n - 1) →
    ∃ v, v ∉ s ∧ v ∉ t ∧ (∀ x ∈ s, G.Adj v x) ∧ ∀ y ∈ t, ¬ G.Adj v y

/-- §4.4 (KPT Theorem 8.1(ii)): the same conclusions for the Henson graphs. -/
theorem henson_dynamics {n : ℕ} (hn : 3 ≤ n) {G : SimpleGraph ℕ} (hG : IsHensonGraph n G) :
    letI := G.structure
    IsUniversalMinimalFlow (autGroup Language.graph ℕ)
        (linearOrdersFlowOf (autGroup Language.graph ℕ)) ∧
      TauCeti.Amenable (autGroup Language.graph ℕ) ∧
      ¬ ExtremelyAmenable.{0, 0} (autGroup Language.graph ℕ) := by
  sorry

end Applications

end TauCetiRoadmap.StructuralRamseyAndTopologicalDynamics
