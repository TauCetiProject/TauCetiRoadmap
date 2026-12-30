module

public import Mathlib
public import TauCeti.Topology.Algebra.Group.Perm
public import TauCeti.Combinatorics.Ramsey.Hypergraph
public import TauCeti.GroupTheory.Amenable.Basic
public import TauCeti.GroupTheory.Amenable.Int
public import TauCeti.Combinatorics.SimpleGraph.ExtensionProperty
public import TauCeti.ModelTheory.RelationalConfiguration.Topology
public import TauCeti.Dynamics.Ergodic.NaturalExtension.HistoryLaw

/-!
# Structural Ramsey theory and topological dynamics: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for its definitions and milestones; discharging them finishes
neither a layer nor the roadmap.

Definitions: extreme amenability, universal minimal flows, unique ergodicity of flows and of
groups, and the shift of Tau Ceti's natural extension as a `ℤ`-action (Layer 1); automorphism
groups as subgroups of `Equiv.Perm M`, binary relations with the logic action, the space of
linear orders, orbit closures, finite `K_n`-free graphs and Henson graphs (Layer 0); the embedding
and copy forms of the Ramsey property, ordered graph embeddings and the ordering property
(Layers 2–3); `ℚ` with the discrete topology and ordered embedding counts (Layer 4).

Proved here:
* `autGroup` is a subgroup, and `orbitClosure`, `linearOrdersFlow` and `linearOrdersFlowOf` are
  invariant;
* binary relations are Tau Ceti's relational configurations of the order language, by an
  equivariant homeomorphism, so the logic action on them is jointly continuous by Tau Ceti's
  `instContinuousSMulPerm`; the linear orders form a closed set;
* `orbitClosure_ofLT_eq_linearOrders`: when every linear order of every finite set is the
  restriction of a translate of the order, the orbit closure is the space of all linear orders;
* `exists_orderingProperty`, the ordering property for `K_n`-free graphs, from the stated
  Nešetřil–Rödl theorem `nesetril_rodl` (README §2.5; KPT §8, Nešetřil 1995, p. 1376);
* `extremelyAmenable_autGroup_rat` (Pestov), from the stated correspondence
  `extremelyAmenable_autGroup_iff` and the stated finite Ramsey theorem
  `embeddingRamsey_finite_linearOrders`, with Mathlib's Fraïssé limit for dense linear orders;
* `amenable_and_not_extremelyAmenable`, and through it `rado_dynamics` and `henson_dynamics`,
  from the stated universal minimal flow identifications and the stated uniform measure;
* `not_extremelyAmenable_perm_nat`, `amenable_perm_nat`, `uniquelyErgodic_perm_nat` and
  `uniquelyErgodic_autGroup_rado`, from the stated universal minimal flows, the stated
  Angel–Kechris–Lyons transfer and the stated unique ergodicity of the flows;
* on Tau Ceti's natural extension `TauCeti.NaturalExtensionSpace T` (ClassicalErgodicTheory
  §0.7), the shift as a `ℤ`-action: closed in `X^ℕ`, compact, nonempty for surjective `T`, and
  jointly continuous;
* `exists_lift_naturalExtensionSpace`: on a compact Polish space, invariant probability measures
  lift to regular `ℤ`-invariant ones, from Tau Ceti's history law
  `TauCeti.existsUnique_naturalExtensionHistoryLaw`;
* `exists_minimal_two_smulInvariantMeasures_int` and `amenable_and_not_uniquelyErgodic_int`,
  from the stated one-sided Oxtoby subshift, the stated minimality of the natural extension, the
  lift, and Tau Ceti's amenability of `ℤ`.

Admitted, with `sorry`: every other theorem below.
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
def IsUniquelyErgodic (X : Type w) [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    [MulAction G X] : Prop :=
  ∃! μ : ProbabilityMeasure X, (μ : Measure X).Regular ∧ SMulInvariantMeasure G X (μ : Measure X)

/-- A topological group is *uniquely ergodic* when every minimal flow (in universe `v`) is uniquely
ergodic (Angel–Kechris–Lyons). -/
def UniquelyErgodic : Prop :=
  ∀ (X : Type v) [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty X]
    [MeasurableSpace X] [BorelSpace X] [MulAction G X] [ContinuousSMul G X]
    [MulAction.IsMinimal G X], IsUniquelyErgodic G X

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

/-- §1.5 (Angel–Kechris–Lyons, Proposition 8.1): unique ergodicity of the group is unique
ergodicity of its universal minimal flow. -/
theorem uniquelyErgodic_iff_isUniquelyErgodic {X : Type u} [TopologicalSpace X]
    [MeasurableSpace X] [BorelSpace X] [MulAction G X] (hX : IsUniversalMinimalFlow G X) :
    UniquelyErgodic.{u, u} G ↔ IsUniquelyErgodic G X := by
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

/-- §0.1: for a relational language and a discrete `M`, the automorphism group is closed in
`Equiv.Perm M` (CountableStructureSpaces §1.2). -/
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

/-- The logic action on binary relations: `(g • r) x y = r (g⁻¹ x) (g⁻¹ y)`. -/
theorem smul_apply (g : Equiv.Perm M) (r : BinRel M) (x y : M) :
    (g • r) x y = r (g⁻¹ x) (g⁻¹ y) := rfl

/-- Each permutation acts continuously, whatever the topology on `M`. -/
theorem continuous_const_smul (g : Equiv.Perm M) : Continuous fun r : BinRel M => g • r :=
  continuous_pi fun x => continuous_pi fun y =>
    (continuous_apply (g⁻¹ y)).comp (continuous_apply (g⁻¹ x))

/-- Binary relations are the relational configurations (Tau Ceti) of the order language, whose
one relation symbol is binary. -/
def equivConfiguration (M : Type w) : BinRel M ≃ TauCeti.RelationalConfiguration Language.order M
    where
  toFun r := fun
    | ⟨_, .le, v⟩ => r (v 0) (v 1)
  invFun c x y := c ⟨2, .le, ![x, y]⟩
  left_inv _ := rfl
  right_inv c := by
    funext ⟨n, R, v⟩
    cases R
    change c ⟨2, _, ![v 0, v 1]⟩ = c ⟨2, _, v⟩
    congr
    ext i
    fin_cases i <;> rfl

open TauCeti.RelationalConfiguration in
/-- §0.3: the relation `r` is read off as the atomic `≤`-formula of its configuration. -/
theorem equivConfiguration_atom (r : BinRel M) (w : Fin 2 → M) :
    (equivConfiguration M r).eval (atom (Language.orderRel.le : Language.order.Relations 2) w) =
      r (w 0) (w 1) :=
  (eval_def _ _).trans
    ((congrArg (equivConfiguration M r) (Atom.eta ⟨2, (Language.orderRel.le, w)⟩)).trans rfl)

open TauCeti.RelationalConfiguration in
/-- The comparison intertwines the logic action with Tau Ceti's relabelling action. -/
theorem equivConfiguration_smul (g : Equiv.Perm M) (r : BinRel M) :
    equivConfiguration M (g • r) = g • equivConfiguration M r := by
  apply TauCeti.RelationalConfiguration.ext
  intro a
  induction a using Atom.induction_atom with
  | h R x =>
    rw [eval_perm_smul, Atom.map_atom]
    cases R
    exact (equivConfiguration_atom (g • r) x).trans
      ((equivConfiguration_atom r (g.symm ∘ x)).symm : r (g.symm (x 0)) (g.symm (x 1)) = _)

open TauCeti.RelationalConfiguration in
/-- §0.3: the comparison with Tau Ceti's configurations is a homeomorphism. -/
def homeomorphConfiguration (M : Type w) :
    BinRel M ≃ₜ TauCeti.RelationalConfiguration Language.order M where
  toEquiv := equivConfiguration M
  continuous_toFun := by
    refine continuous_iff.2 fun a => ?_
    induction a using Atom.induction_atom with
    | h R x =>
      cases R
      exact ((continuous_apply (x 1)).comp
        (continuous_apply (x 0) : Continuous fun r : M → M → Bool => r (x 0))).congr
        fun r => (equivConfiguration_atom r x).symm
  continuous_invFun := continuous_pi fun x => continuous_pi fun y =>
    (continuous_eval (L := Language.order) (V := M) ⟨2, (Language.orderRel.le, ![x, y])⟩).congr
      fun c => eval_def c _

/-- The strict linear orders on `M`. -/
def linearOrders (M : Type w) : Set (BinRel M) :=
  {r | (∀ x, r x x = false) ∧ (∀ x y z, r x y = true → r y z = true → r x z = true) ∧
    ∀ x y, x ≠ y → r x y = true ∨ r y x = true}

/-- The linear orders are invariant under the logic action. -/
theorem smul_mem_linearOrders (g : Equiv.Perm M) {r : BinRel M} (hr : r ∈ linearOrders M) :
    g • r ∈ linearOrders M := by
  obtain ⟨h₁, h₂, h₃⟩ := hr
  exact ⟨fun x => h₁ _, fun x y z => h₂ _ _ _, fun x y hxy => h₃ _ _ (g⁻¹.injective.ne hxy)⟩

/-- The order of a linearly ordered `M`. -/
def ofLT (M : Type w) [LinearOrder M] : BinRel M := fun x y => decide (x < y)

/-- The order of a linearly ordered `M` is a linear order. -/
theorem ofLT_mem_linearOrders [LinearOrder M] : ofLT M ∈ linearOrders M := by
  refine ⟨fun x => by simp [ofLT], fun x y z => ?_, fun x y hxy => ?_⟩
  · simpa [ofLT] using lt_trans
  · simpa [ofLT] using hxy.lt_or_gt

/-- The reverse of a linear order is a linear order. -/
theorem flip_mem_linearOrders {r : BinRel M} (hr : r ∈ linearOrders M) :
    (flip r : BinRel M) ∈ linearOrders M := by
  obtain ⟨h₁, h₂, h₃⟩ := hr
  exact ⟨h₁, fun x y z hxy hyz => h₂ z y x hyz hxy, fun x y hxy => (h₃ x y hxy).symm⟩

end BinRel

open BinRel

section Orders

variable {M : Type w} [TopologicalSpace M] [DiscreteTopology M]

/-- §0.3: the logic action on binary relations is jointly continuous, transported from Tau Ceti's
`RelationalConfiguration.instContinuousSMulPerm`. -/
instance : ContinuousSMul (Equiv.Perm M) (BinRel M) := by
  refine ⟨?_⟩
  have h : (fun p : Equiv.Perm M × BinRel M => p.1 • p.2) =
      fun p => (homeomorphConfiguration M).symm (p.1 • homeomorphConfiguration M p.2) := by
    funext p
    apply (homeomorphConfiguration M).injective
    simp only [Homeomorph.apply_symm_apply]
    exact equivConfiguration_smul p.1 p.2
  rw [h]
  exact (homeomorphConfiguration M).symm.continuous.comp
    (continuous_fst.smul ((homeomorphConfiguration M).continuous.comp continuous_snd))

end Orders

section LinearOrders

variable {M : Type w}

/-- Evaluation of a binary relation at a pair is continuous. -/
theorem continuous_binRel_apply (x y : M) : Continuous fun r : BinRel M => r x y :=
  (continuous_apply y).comp (continuous_apply x)

/-- §0.3: the linear orders form a closed subset. -/
theorem isClosed_linearOrders : IsClosed (linearOrders M) := by
  have h₁ : IsClosed {r : BinRel M | ∀ x, r x x = false} := by
    simp only [Set.ofPred_forall]
    exact isClosed_iInter fun x => isClosed_eq (continuous_binRel_apply x x) continuous_const
  have h₂ : IsClosed {r : BinRel M |
      ∀ x y z, r x y = true → r y z = true → r x z = true} := by
    simp only [Set.ofPred_forall]
    refine isClosed_iInter fun x => isClosed_iInter fun y => isClosed_iInter fun z => ?_
    have : {r : BinRel M | r x y = true → r y z = true → r x z = true} =
        (fun r : BinRel M => (r x y, r y z, r x z)) ⁻¹'
          {b | b.1 = true → b.2.1 = true → b.2.2 = true} := rfl
    rw [this]
    exact (isClosed_discrete _).preimage ((continuous_binRel_apply x y).prodMk
      ((continuous_binRel_apply y z).prodMk (continuous_binRel_apply x z)))
  have h₃ : IsClosed {r : BinRel M | ∀ x y, x ≠ y → r x y = true ∨ r y x = true} := by
    simp only [Set.ofPred_forall]
    refine isClosed_iInter fun x => isClosed_iInter fun y => isClosed_iInter fun _ => ?_
    have : {r : BinRel M | r x y = true ∨ r y x = true} =
        (fun r : BinRel M => (r x y, r y x)) ⁻¹' {b | b.1 = true ∨ b.2 = true} := rfl
    rw [this]
    exact (isClosed_discrete _).preimage
      ((continuous_binRel_apply x y).prodMk (continuous_binRel_apply y x))
  exact h₁.inter (h₂.inter h₃)

end LinearOrders

/-- The orbit closure of `r` under a group of permutations, as an invariant subset. -/
def orbitClosure {M : Type w} (H : Subgroup (Equiv.Perm M)) (r : BinRel M) :
    SubMulAction H (BinRel M) where
  carrier := closure (MulAction.orbit H r)
  smul_mem' c s hs := by
    refine map_mem_closure (continuous_const_smul (c : Equiv.Perm M)) hs ?_
    rintro _ ⟨d, rfl⟩
    exact ⟨c * d, mul_smul c d r⟩

/-- §0.3: if every linear order of every finite set is the restriction of a translate of the
order of `M`, the orbit closure of that order is the space of all linear orders. §3.4 supplies the
hypothesis when the ordered age is `K ∗ LO`. -/
theorem orbitClosure_ofLT_eq_linearOrders {M : Type w} [LinearOrder M]
    (H : Subgroup (Equiv.Perm M))
    (hall : ∀ (F : Finset M) (r : BinRel M), r ∈ linearOrders M →
      ∃ g : H, ∀ x ∈ F, ∀ y ∈ F, ((g : Equiv.Perm M) • ofLT M) x y = r x y) :
    (orbitClosure H (ofLT M) : Set (BinRel M)) = linearOrders M := by
  apply Set.Subset.antisymm
  · refine closure_minimal ?_ isClosed_linearOrders
    rintro _ ⟨g, rfl⟩
    exact smul_mem_linearOrders (g : Equiv.Perm M) ofLT_mem_linearOrders
  · intro r hr
    change r ∈ closure (MulAction.orbit H (ofLT M))
    rw [mem_closure_iff_nhds]
    intro t ht
    have ht' : (t : Set (M → M → Bool)) ∈
        (Filter.pi fun x => 𝓝 ((r : M → M → Bool) x) : Filter (M → M → Bool)) :=
      (nhds_pi (a := (r : M → M → Bool))).ge ht
    obtain ⟨I, s, hs, hst⟩ := Filter.mem_pi'.1 ht'
    have hs' : ∀ x, ∃ J : Finset M, ∃ s' : M → Set Bool, (∀ y, s' y ∈ 𝓝 (r x y)) ∧
        (J : Set M).pi s' ⊆ s x := by
      intro x
      have := hs x
      rw [nhds_pi, Filter.mem_pi'] at this
      exact this
    choose J s' hs'n hs'J using hs'
    obtain ⟨g, hg⟩ := hall (I ∪ I.biUnion J) r hr
    refine ⟨(g : Equiv.Perm M) • ofLT M, hst fun x hx => hs'J x fun y hy => ?_, g, rfl⟩
    have hxF : x ∈ I ∪ I.biUnion J := Finset.mem_union_left _ hx
    have hyF : y ∈ I ∪ I.biUnion J :=
      Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨x, hx, hy⟩)
    change ((g : Equiv.Perm M) • ofLT M) x y ∈ s' x y
    rw [hg x hxF y hyF]
    exact mem_of_mem_nhds (hs'n x y)

/-! ### Layer 0: finite `K_n`-free graphs and the Henson graphs -/

/-- §0.4: the finite `K_n`-free graphs, as structures in the graph language. -/
def finiteCliqueFreeGraphs (n : ℕ) : Set (CategoryTheory.Bundled.{0} Language.graph.Structure) :=
  {A | Finite A ∧ ∃ _ : A ⊨ Language.Theory.simpleGraph,
    (Language.simpleGraphOfStructure A).CliqueFree n}

/-- The automorphism group of a graph on `ℕ`, as a subgroup of `S∞`: `autGroup` for the graph
structure `G.structure`. -/
abbrev graphAutGroup (G : SimpleGraph ℕ) : Subgroup (Equiv.Perm ℕ) :=
  @autGroup Language.graph ℕ G.structure

/-- §0.4: the Henson graph `H_n` on `ℕ`: `K_n`-free, and every finite `K_{n-1}`-free set `s` has,
for each finite `t` disjoint from it, a vertex outside `s ∪ t` adjacent to all of `s` and to none
of `t`. -/
def IsHensonGraph (n : ℕ) (G : SimpleGraph ℕ) : Prop :=
  G.CliqueFree n ∧ ∀ s t : Finset ℕ, Disjoint s t → (G.induce (s : Set ℕ)).CliqueFree (n - 1) →
    ∃ v, v ∉ s ∧ v ∉ t ∧ (∀ x ∈ s, G.Adj v x) ∧ ∀ y ∈ t, ¬ G.Adj v y

/-- §0.4: for `n ≥ 3` the Henson graphs are exactly the graphs on `ℕ` that are Fraïssé limits of
the finite `K_n`-free graphs. -/
theorem isHensonGraph_iff {n : ℕ} (hn : 3 ≤ n) (G : SimpleGraph ℕ) :
    IsHensonGraph n G ↔
      @Language.IsFraisseLimit Language.graph (finiteCliqueFreeGraphs n) ℕ G.structure _ _ := by
  sorry

/-- §0.4: a Henson graph exists for every `n ≥ 3`. -/
theorem exists_isHensonGraph {n : ℕ} (hn : 3 ≤ n) : ∃ G : SimpleGraph ℕ, IsHensonGraph n G := by
  sorry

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

/-- §2.1: the embedding form is the copy form together with rigidity, for an arbitrary class.

Rigidity: if `α ≠ id` is an automorphism of `A ∈ K`, join each embedding `f : A ↪ C` to `f ∘ α`.
Every vertex has degree at most two and no loops, so the components are cycles or bi-infinite
paths and the graph has a proper `3`-colouring. A copy `f : A ↪ C` of `B = A` that is
monochromatic for it gives `c f = c (f ∘ α)` on an edge. Conversely, with rigidity an embedding of
`A` is determined by its image, so the two colourings correspond. -/
theorem embeddingRamsey_iff (K : Set (CategoryTheory.Bundled.{w} L.Structure)) :
    EmbeddingRamsey K ↔ CopyRamsey K ∧ ∀ A ∈ K, Subsingleton (A ≃[L] A) := by
  sorry

/-- §2.2: finite linear orders form a Ramsey class: the finite Ramsey theorem, from Tau Ceti's
`exists_hypergraphRamseyProp`, read through the rigidity of finite linear orders. -/
theorem embeddingRamsey_finite_linearOrders :
    EmbeddingRamsey {A : CategoryTheory.Bundled.{0} Language.order.Structure |
      Finite A ∧ A ⊨ Language.order.linearOrderTheory} := by
  sorry

end Ramsey

section OrderedGraphs

/-- An *ordered embedding* of finite linearly ordered graphs: an induced embedding that is strictly
monotone. -/
structure OrdEmb {V W : Type*} [LinearOrder V] [LinearOrder W] (A : SimpleGraph V)
    (C : SimpleGraph W) where
  /-- The underlying induced embedding. -/
  toEmbedding : A ↪g C
  /-- It is increasing. -/
  strictMono : StrictMono toEmbedding

/-- Composition of ordered embeddings. -/
def OrdEmb.comp {U V W : Type*} [LinearOrder U] [LinearOrder V] [LinearOrder W]
    {A : SimpleGraph U} {B : SimpleGraph V} {C : SimpleGraph W} (f : OrdEmb B C)
    (e : OrdEmb A B) : OrdEmb A C :=
  ⟨f.toEmbedding.comp e.toEmbedding, f.strictMono.comp e.strictMono⟩

/-- §2.4 (Nešetřil–Rödl): for `n ≥ 3`, finite ordered `K_n`-free graphs form a Ramsey class. -/
theorem nesetril_rodl {n : ℕ} (hn : 3 ≤ n) {V W : Type} [Fintype V] [LinearOrder V]
    [Fintype W] [LinearOrder W] (A : SimpleGraph V) (B : SimpleGraph W) (hB : B.CliqueFree n)
    (k : ℕ) :
    ∃ (U : Type) (_ : Fintype U) (_ : LinearOrder U) (C : SimpleGraph U), C.CliqueFree n ∧
      ∀ χ : OrdEmb A C → Fin k,
        ∃ f : OrdEmb B C, ∀ e₁ e₂ : OrdEmb A B, χ (f.comp e₁) = χ (f.comp e₂) := by
  sorry

/-- §2.4 (Nešetřil–Rödl, Abramson–Harrington): finite ordered graphs form a Ramsey class. -/
theorem nesetril_rodl_graph {V W : Type} [Fintype V] [LinearOrder V] [Fintype W] [LinearOrder W]
    (A : SimpleGraph V) (B : SimpleGraph W) (k : ℕ) :
    ∃ (U : Type) (_ : Fintype U) (_ : LinearOrder U) (C : SimpleGraph U),
      ∀ χ : OrdEmb A C → Fin k,
        ∃ f : OrdEmb B C, ∀ e₁ e₂ : OrdEmb A B, χ (f.comp e₁) = χ (f.comp e₂) := by
  sorry

/-- A disjoint union of `K_n`-free graphs is `K_n`-free. -/
theorem cliqueFree_sum {V W : Type*} {G : SimpleGraph V} {H : SimpleGraph W} {n : ℕ}
    (hG : G.CliqueFree n) (hH : H.CliqueFree n) : (G ⊕g H).CliqueFree n := by
  rw [SimpleGraph.cliqueFree_iff_isEmpty_copy_top_fin] at hG hH ⊢
  refine ⟨fun f => ?_⟩
  rcases n with _ | n
  · exact hG.false ⟨⟨Fin.elim0, fun {x} => x.elim0⟩, fun x => x.elim0⟩
  have hadj : ∀ i, i ≠ 0 → (G ⊕g H).Adj (f 0) (f i) := fun i hi =>
    f.toHom.map_adj (by simpa using (Ne.symm hi))
  rcases h0 : f 0 with v | w
  · have hl : ∀ i, ∃ v', f i = .inl v' := by
      intro i
      by_cases hi : i = 0
      · exact ⟨v, hi ▸ h0⟩
      · have ha := hadj i hi
        rw [h0] at ha
        rcases hfi : f i with v' | w'
        · exact ⟨v', rfl⟩
        · rw [hfi] at ha; exact absurd ha (by simp)
    choose g hg using hl
    refine hG.false ⟨⟨g, fun {i j} h => ?_⟩, fun i j hij => ?_⟩
    · have : (G ⊕g H).Adj (f i) (f j) := f.toHom.map_adj h
      rwa [hg, hg, SimpleGraph.sum_adj_inl] at this
    · apply f.injective
      change f i = f j
      rw [hg, hg]
      exact congrArg _ hij
  · have hr : ∀ i, ∃ w', f i = .inr w' := by
      intro i
      by_cases hi : i = 0
      · exact ⟨w, hi ▸ h0⟩
      · have ha := hadj i hi
        rw [h0] at ha
        rcases hfi : f i with v' | w'
        · rw [hfi] at ha; exact absurd ha (by simp)
        · exact ⟨w', rfl⟩
    choose g hg using hr
    refine hH.false ⟨⟨g, fun {i j} h => ?_⟩, fun i j hij => ?_⟩
    · have : (G ⊕g H).Adj (f i) (f j) := f.toHom.map_adj h
      rwa [hg, hg, SimpleGraph.sum_adj_inr] at this
    · apply f.injective
      change f i = f j
      rw [hg, hg]
      exact congrArg _ hij

/-- The ordered path `0 ~ 1 ~ 2` with `0 ≁ 2`. -/
def path3 : SimpleGraph (Fin 3) := SimpleGraph.fromRel fun i j => j.val = i.val + 1

/-- Adjacency in the ordered path is decidable. -/
instance : DecidableRel path3.Adj := by
  intro i j; unfold path3; infer_instance

/-- The ordered path is triangle-free. -/
theorem path3_cliqueFree : path3.CliqueFree 3 := by
  rw [SimpleGraph.cliqueFree_iff_isEmpty_copy_top_fin]
  refine ⟨fun f => ?_⟩
  have hs : Function.Surjective f := Finite.injective_iff_surjective.1 f.injective
  obtain ⟨i, hi⟩ := hs 0
  obtain ⟨j, hj⟩ := hs 2
  have hij : i ≠ j := by rintro rfl; rw [hi] at hj; exact absurd hj (by decide)
  have : path3.Adj (f i) (f j) := f.toHom.map_adj (by simpa using hij)
  rw [hi, hj] at this
  exact absurd this (by decide)

variable {V : Type} [LinearOrder V]

/-- Vertices of the test graph of §2.5: `A`, then `A` reversed, then the ordered path. -/
abbrev GadgetV (V : Type) [LinearOrder V] : Type := Lex (V ⊕ Lex (Vᵒᵈ ⊕ Fin 3))

/-- The test graph of §2.5: `A`, `A` with the reversed order, and the ordered path, disjointly
and in that order. -/
def gadget (A : SimpleGraph V) : SimpleGraph (GadgetV V) :=
  (A ⊕g ((A.comap OrderDual.ofDual ⊕g path3).comap ofLex)).comap ofLex

/-- The first block of the test graph. -/
def in1 (v : V) : GadgetV V := toLex (.inl v)

/-- The reversed block of the test graph. -/
def in2 (v : V) : GadgetV V := toLex (.inr (toLex (.inl (OrderDual.toDual v))))

/-- The path block of the test graph. -/
def in3 (i : Fin 3) : GadgetV V := toLex (.inr (toLex (.inr i)))

/-- Adjacency in the first block of the test graph is adjacency in `A`. -/
theorem gadget_adj_in1 (A : SimpleGraph V) (a b : V) :
    (gadget A).Adj (in1 a) (in1 b) ↔ A.Adj a b := by
  simp [gadget, in1]

/-- Adjacency in the reversed block of the test graph is adjacency in `A`. -/
theorem gadget_adj_in2 (A : SimpleGraph V) (a b : V) :
    (gadget A).Adj (in2 a) (in2 b) ↔ A.Adj a b := by
  simp [gadget, in2]

/-- Adjacency in the path block of the test graph is adjacency in the path. -/
theorem gadget_adj_in3 (A : SimpleGraph V) (i j : Fin 3) :
    (gadget A).Adj (in3 i : GadgetV V) (in3 j) ↔ path3.Adj i j := by
  simp [gadget, in3]

/-- The first block of the test graph carries the order of `V`. -/
theorem in1_lt_in1 {a b : V} : in1 a < in1 b ↔ a < b := by simp [in1]

/-- The reversed block of the test graph carries the reversed order of `V`. -/
theorem in2_lt_in2 {a b : V} : in2 a < in2 b ↔ b < a := by simp [in2]

/-- The path block of the test graph carries the order of `Fin 3`. -/
theorem in3_lt_in3 {i j : Fin 3} : (in3 i : GadgetV V) < in3 j ↔ i < j := by simp [in3]

/-- §2.5: the test graph of a `K_n`-free graph is `K_n`-free for `n ≥ 3`. -/
theorem gadget_cliqueFree {n : ℕ} (hn : 3 ≤ n) (A : SimpleGraph V) (hA : A.CliqueFree n) :
    (gadget A).CliqueFree n := by
  have hA' : (A.comap OrderDual.ofDual).CliqueFree n :=
    hA.comap ⟨(SimpleGraph.Embedding.comap OrderDual.ofDual.toEmbedding A).toCopy⟩
  have h₂ := cliqueFree_sum hA' (path3_cliqueFree.mono hn)
  have h₂' : ((A.comap OrderDual.ofDual ⊕g path3).comap ofLex).CliqueFree n :=
    h₂.comap ⟨(SimpleGraph.Embedding.comap ofLex.toEmbedding _).toCopy⟩
  exact (cliqueFree_sum hA h₂').comap ⟨(SimpleGraph.Embedding.comap ofLex.toEmbedding _).toCopy⟩

/-- The first block as an embedding. -/
def in1Emb (A : SimpleGraph V) : A ↪g gadget A :=
  ⟨⟨in1, fun a b h => by simpa [in1] using h⟩, fun {a b} => gadget_adj_in1 A a b⟩

/-- The reversed block as an embedding. -/
def in2Emb (A : SimpleGraph V) : A ↪g gadget A :=
  ⟨⟨in2, fun a b h => by simpa [in2] using h⟩, fun {a b} => gadget_adj_in2 A a b⟩

section Pairs

variable {W : Type*} [LinearOrder W] {C : SimpleGraph W} {x y : W}

/-- An increasing pair is a strictly monotone map from `Fin 2`. -/
theorem pair_strictMono (hxy : x < y) : StrictMono ![x, y] :=
  Fin.strictMono_iff_lt_succ.2 fun i => by fin_cases i; simpa using hxy

/-- An adjacent increasing pair, as an ordered embedding of the edge. -/
def topPair (hxy : x < y) (hadj : C.Adj x y) : OrdEmb (⊤ : SimpleGraph (Fin 2)) C where
  toEmbedding := ⟨⟨![x, y], (pair_strictMono hxy).injective⟩, fun {i j} => by
    fin_cases i <;> fin_cases j <;> simp [hadj, hadj.symm]⟩
  strictMono := pair_strictMono hxy

/-- A non-adjacent increasing pair, as an ordered embedding of the non-edge. -/
def botPair (hxy : x < y) (hadj : ¬ C.Adj x y) : OrdEmb (⊥ : SimpleGraph (Fin 2)) C where
  toEmbedding := ⟨⟨![x, y], (pair_strictMono hxy).injective⟩, fun {i j} => by
    have hadj' : ¬ C.Adj y x := fun h' => hadj h'.symm
    fin_cases i <;> fin_cases j <;> simp [hadj, hadj']⟩
  strictMono := pair_strictMono hxy

end Pairs

/-- §2.5: the ordering property for `K_n`-free graphs, derived from the Nešetřil–Rödl theorem (KPT
§8; Nešetřil 1995, p. 1376). Apply `nesetril_rodl` to edges and then to non-edges, colouring an
increasing pair by whether `r` agrees with the order on it. In the resulting copy of the test graph
all edges and all non-edges compare alike, and the path forces the two to agree, so `r` agrees with
the order on the whole copy or reverses it on the whole copy; embed `A` by the first or the reversed
block. -/
theorem exists_orderingProperty {n : ℕ} (hn : 3 ≤ n) [Fintype V] (A : SimpleGraph V)
    (hA : A.CliqueFree n) :
    ∃ (U : Type) (_ : Fintype U) (B : SimpleGraph U), B.CliqueFree n ∧
      ∀ r : U → U → Prop, IsStrictTotalOrder U r →
        ∃ f : A ↪g B, ∀ i j, i < j → r (f i) (f j) := by
  classical
  obtain ⟨U₁, _, _, B₁, hB₁, h₁⟩ :=
    nesetril_rodl hn (⊤ : SimpleGraph (Fin 2)) (gadget A) (gadget_cliqueFree hn A hA) 2
  obtain ⟨U, _, _, B, hB, h₂⟩ := nesetril_rodl hn (⊥ : SimpleGraph (Fin 2)) B₁ hB₁ 2
  refine ⟨U, inferInstance, B, hB, fun r hr => ?_⟩
  obtain ⟨f, hf⟩ := h₂ fun e => if r (e.toEmbedding 0) (e.toEmbedding 1) then 0 else 1
  obtain ⟨g, hg⟩ := h₁ fun e =>
    if r (f.toEmbedding (e.toEmbedding 0)) (f.toEmbedding (e.toEmbedding 1)) then 0 else 1
  set h : gadget A ↪g B := f.toEmbedding.comp g.toEmbedding with hh
  have ite_iff : ∀ p q : Prop, [Decidable p] → [Decidable q] →
      ((if p then (0 : Fin 2) else 1) = if q then 0 else 1) → (p ↔ q) := by
    intro p q _ _ hpq; split_ifs at hpq with hp hq hq <;> simp_all
  -- Increasing pairs of the same adjacency type compare alike under `r`.
  have key : ∀ x y x' y' : GadgetV V, x < y → x' < y' →
      ((gadget A).Adj x y ↔ (gadget A).Adj x' y') → (r (h x) (h y) ↔ r (h x') (h y')) := by
    intro x y x' y' hxy hxy' hiff
    by_cases hadj : (gadget A).Adj x y
    · exact ite_iff _ _ (hg (topPair hxy hadj) (topPair hxy' (hiff.1 hadj)))
    · exact ite_iff _ _ (hf (g.comp (botPair hxy hadj))
        (g.comp (botPair hxy' (fun h' => hadj (hiff.2 h')))))
  have htri : ∀ u v : U, u ≠ v → r u v ∨ r v u := fun u v huv => by
    by_contra hc
    simp only [not_or] at hc
    exact huv (hr.trichotomous u v hc.1 hc.2)
  have hasymm : ∀ u v : U, r u v → ¬ r v u := fun u v h₁ h₂ =>
    hr.irrefl u (hr.trans _ _ _ h₁ h₂)
  have hinj : Function.Injective h := h.injective
  -- The path decides the common comparison.
  have p01 : (in3 0 : GadgetV V) < in3 1 := in3_lt_in3.2 (by decide)
  have p12 : (in3 1 : GadgetV V) < in3 2 := in3_lt_in3.2 (by decide)
  have p02 : (in3 0 : GadgetV V) < in3 2 := in3_lt_in3.2 (by decide)
  have a01 : (gadget A).Adj (in3 0) (in3 1) := (gadget_adj_in3 A 0 1).2 (by decide)
  have a12 : (gadget A).Adj (in3 1) (in3 2) := (gadget_adj_in3 A 1 2).2 (by decide)
  have n02 : ¬ (gadget A).Adj (in3 0) (in3 2) := fun h' =>
    absurd ((gadget_adj_in3 A 0 2).1 h') (by decide)
  have e12 := key _ _ _ _ p12 p01 (iff_of_true a12 a01)
  have hEN : r (h (in3 0)) (h (in3 1)) ↔ r (h (in3 0)) (h (in3 2)) := by
    constructor
    · intro h01
      exact hr.trans _ _ _ h01 (e12.2 h01)
    · intro h02
      by_contra h01
      have h10 := (htri _ _ (hinj.ne p01.ne)).resolve_left h01
      have h21 := (htri _ _ (hinj.ne p12.ne)).resolve_left (fun h12 => h01 (e12.1 h12))
      exact hasymm _ _ h02 (hr.trans _ _ _ h21 h10)
  have hall : ∀ x y : GadgetV V, x < y → (r (h x) (h y) ↔ r (h (in3 0)) (h (in3 1))) := by
    intro x y hxy
    by_cases hadj : (gadget A).Adj x y
    · exact key _ _ _ _ hxy p01 (iff_of_true hadj a01)
    · exact (key _ _ _ _ hxy p02 (iff_of_false hadj n02)).trans hEN.symm
  by_cases hc : r (h (in3 0)) (h (in3 1))
  · exact ⟨h.comp (in1Emb A), fun i j hij => (hall _ _ (in1_lt_in1.2 hij)).2 hc⟩
  · refine ⟨h.comp (in2Emb A), fun i j hij => ?_⟩
    have hji := in2_lt_in2.2 hij
    exact (htri _ _ (hinj.ne hji.ne')).resolve_right fun h' => hc ((hall _ _ hji).1 h')

end OrderedGraphs

/-! ### Layer 3: the Kechris–Pestov–Todorčević correspondence -/

section KPT

variable (L : FirstOrder.Language.{u, v}) (M : Type w) [L.Structure M] [TopologicalSpace M]
  [DiscreteTopology M]

/-- §3.1 (KPT Theorem 4.8; Nguyen Van Thé, Theorem 1): the automorphism group of a countable
ultrahomogeneous relational structure is extremely amenable iff its age has the embedding Ramsey
property. -/
theorem extremelyAmenable_autGroup_iff [L.IsRelational] [Countable M]
    (hM : L.IsUltrahomogeneous M) :
    ExtremelyAmenable.{w, w} (autGroup L M) ↔ EmbeddingRamsey (L.age M) := by
  sorry

variable [LinearOrder M] [Language.order.Structure M] [Language.order.OrderedStructure M]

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
    MulAction.IsMinimal (autGroup L M) (orbitClosure (autGroup L M) (ofLT M)) ↔
      HasOrderingProperty L M := by
  sorry

/-- §3.3 (KPT Theorem 7.5(ii)): with the Ramsey property of the ordered age and the ordering
property, the orbit closure of the expansion order is the universal minimal flow. -/
theorem isUniversalMinimalFlow_orbitClosure [L.IsRelational] [Countable M]
    (hM : L.IsUltrahomogeneous M) (hM' : (L.sum Language.order).IsUltrahomogeneous M)
    (hR : EmbeddingRamsey ((L.sum Language.order).age M)) (hO : HasOrderingProperty L M) :
    IsUniversalMinimalFlow (autGroup L M) (orbitClosure (autGroup L M) (ofLT M)) := by
  sorry

end KPT

/-! ### Layer 4: applications -/

section Applications

/-- `ℚ` with the discrete topology. `Aut(ℚ, <)` is a closed subgroup of the permutation group of
this carrier; the order topology on `ℚ` would give the permutation group a different topology. -/
def DiscreteRat : Type := ℚ

instance : LinearOrder DiscreteRat := inferInstanceAs (LinearOrder ℚ)
instance : DenselyOrdered DiscreteRat := inferInstanceAs (DenselyOrdered ℚ)
instance : NoMaxOrder DiscreteRat := inferInstanceAs (NoMaxOrder ℚ)
instance : NoMinOrder DiscreteRat := inferInstanceAs (NoMinOrder ℚ)
instance : Countable DiscreteRat := inferInstanceAs (Countable ℚ)
instance : Nonempty DiscreteRat := inferInstanceAs (Nonempty ℚ)
instance : TopologicalSpace DiscreteRat := ⊥
instance : DiscreteTopology DiscreteRat := ⟨rfl⟩

/-- `DiscreteRat` as a structure in the language of orders. -/
instance : Language.order.Structure DiscreteRat := Language.orderStructure DiscreteRat

instance : Language.order.OrderedStructure DiscreteRat := ⟨fun _ => Iff.rfl⟩

/-- §4.1 (Pestov; KPT Theorem 6.5): `Aut(ℚ, <)` is extremely amenable. Derived from the
correspondence and the finite Ramsey theorem. -/
theorem extremelyAmenable_autGroup_rat :
    ExtremelyAmenable.{0, 0} (autGroup Language.order DiscreteRat) := by
  have h := isFraisseLimit_of_countable_nonempty_dlo DiscreteRat
  rw [extremelyAmenable_autGroup_iff Language.order DiscreteRat h.ultrahomogeneous, h.age]
  exact embeddingRamsey_finite_linearOrders

/-- The linear orders on `ℕ` as an `S∞`-flow. -/
def linearOrdersFlow : SubMulAction (Equiv.Perm ℕ) (BinRel ℕ) where
  carrier := linearOrders ℕ
  smul_mem' g _ hr := smul_mem_linearOrders g hr

/-- The linear orders on `ℕ` as a flow of a subgroup of `S∞`. -/
def linearOrdersFlowOf (H : Subgroup (Equiv.Perm ℕ)) : SubMulAction H (BinRel ℕ) where
  carrier := linearOrders ℕ
  smul_mem' g _ hr := smul_mem_linearOrders (g : Equiv.Perm ℕ) hr

/-- The Borel σ-algebra on the linear orders of `ℕ`. -/
instance : MeasurableSpace linearOrdersFlow := borel _

instance : BorelSpace linearOrdersFlow := ⟨rfl⟩

/-- The Borel σ-algebra on the linear orders of `ℕ`, as a flow of `H`. -/
instance (H : Subgroup (Equiv.Perm ℕ)) : MeasurableSpace (linearOrdersFlowOf H) := borel _

instance (H : Subgroup (Equiv.Perm ℕ)) : BorelSpace (linearOrdersFlowOf H) := ⟨rfl⟩

/-- §4.2 (Glasner–Weiss; KPT Theorem 8.1(iii)): the universal minimal flow of `S∞` is the space
of linear orders of `ℕ`. -/
theorem isUniversalMinimalFlow_linearOrders :
    IsUniversalMinimalFlow (Equiv.Perm ℕ) linearOrdersFlow := by
  sorry

/-- §4.2: `S∞` is not extremely amenable: its universal minimal flow has two points. -/
theorem not_extremelyAmenable_perm_nat : ¬ ExtremelyAmenable.{0, 0} (Equiv.Perm ℕ) := by
  intro hEA
  have hsub := (extremelyAmenable_iff_subsingleton _ isUniversalMinimalFlow_linearOrders).1 hEA
  let lt : linearOrdersFlow := ⟨ofLT ℕ, ofLT_mem_linearOrders⟩
  let gt : linearOrdersFlow := ⟨flip (ofLT ℕ), flip_mem_linearOrders ofLT_mem_linearOrders⟩
  have := congrArg (fun r : linearOrdersFlow => (r : BinRel ℕ) 0 1) (hsub.elim lt gt)
  simp [lt, gt, ofLT, flip] at this

/-- §4.2 (Angel–Kechris–Lyons, §10, example (i)): the universal minimal flow of `S∞` is uniquely
ergodic; its invariant measure gives each order of `n` points mass `1 / n!`. -/
theorem isUniquelyErgodic_linearOrders :
    IsUniquelyErgodic (Equiv.Perm ℕ) linearOrdersFlow := by
  sorry

/-- §4.2: `S∞` is amenable. -/
theorem amenable_perm_nat : TauCeti.Amenable (Equiv.Perm ℕ) := by
  obtain ⟨μ, hμ, -⟩ := isUniquelyErgodic_linearOrders
  exact (amenable_iff_exists_smulInvariantMeasure _ isUniversalMinimalFlow_linearOrders).2 ⟨μ, hμ⟩

/-- §4.2: `S∞` is uniquely ergodic. -/
theorem uniquelyErgodic_perm_nat : UniquelyErgodic.{0, 0} (Equiv.Perm ℕ) := by
  exact (uniquelyErgodic_iff_isUniquelyErgodic _ isUniversalMinimalFlow_linearOrders).2
    isUniquelyErgodic_linearOrders

/-- §4.2 (Angel–Kechris–Lyons, Proposition 9.3): the uniform measure on the linear orders of `ℕ`,
giving each order of `n` points mass `1 / n!`, is invariant under every group of permutations. -/
theorem exists_smulInvariantMeasure_linearOrdersFlowOf (H : Subgroup (Equiv.Perm ℕ)) :
    ∃ μ : ProbabilityMeasure (linearOrdersFlowOf H),
      (μ : Measure (linearOrdersFlowOf H)).Regular ∧
        SMulInvariantMeasure H (linearOrdersFlowOf H) (μ : Measure (linearOrdersFlowOf H)) := by
  sorry

/-- A closed subgroup of `S∞` whose universal minimal flow is the space of all linear orders is
amenable and not extremely amenable. -/
theorem amenable_and_not_extremelyAmenable {H : Subgroup (Equiv.Perm ℕ)}
    (hH : IsUniversalMinimalFlow H (linearOrdersFlowOf H)) :
    TauCeti.Amenable H ∧ ¬ ExtremelyAmenable.{0, 0} H := by
  refine ⟨(amenable_iff_exists_smulInvariantMeasure _ hH).2
    (exists_smulInvariantMeasure_linearOrdersFlowOf H), fun hEA => ?_⟩
  have hsub := (extremelyAmenable_iff_subsingleton _ hH).1 hEA
  let lt : linearOrdersFlowOf H := ⟨ofLT ℕ, ofLT_mem_linearOrders⟩
  let gt : linearOrdersFlowOf H := ⟨flip (ofLT ℕ), flip_mem_linearOrders ofLT_mem_linearOrders⟩
  have := congrArg (fun r : linearOrdersFlowOf H => (r : BinRel ℕ) 0 1) (hsub.elim lt gt)
  simp [lt, gt, ofLT, flip] at this

/-- §4.3 (KPT Theorem 8.1(i)): the universal minimal flow of the automorphism group of the Rado
graph is the space of linear orders of `ℕ`. -/
theorem isUniversalMinimalFlow_rado :
    IsUniversalMinimalFlow (graphAutGroup TauCeti.radoGraph)
      (linearOrdersFlowOf (graphAutGroup TauCeti.radoGraph)) := by
  sorry

/-- §4.3: the automorphism group of the Rado graph is amenable (Angel–Kechris–Lyons) but not
extremely amenable. -/
theorem rado_dynamics :
    TauCeti.Amenable (graphAutGroup TauCeti.radoGraph) ∧
      ¬ ExtremelyAmenable.{0, 0} (graphAutGroup TauCeti.radoGraph) :=
  amenable_and_not_extremelyAmenable isUniversalMinimalFlow_rado

/-- The number of induced embeddings of `H` in `G` carrying the order `τ` into the order `σ`,
where a permutation `τ` orders by `i <_τ j ↔ τ i < τ j`. -/
noncomputable def ordCount {k n : ℕ} (H : SimpleGraph (Fin k)) (G : SimpleGraph (Fin n))
    (τ : Equiv.Perm (Fin k)) (σ : Equiv.Perm (Fin n)) : ℕ :=
  Nat.card {f : H ↪g G // ∀ i j, τ i < τ j → σ (f i) < σ (f j)}

/-- §4.6 (Angel–Kechris–Lyons, Theorem 2.2 for graphs, qualitative form): every finite graph `H`
embeds into some finite graph `G` so that, for every order of `G` and of `H`, the proportion of
the embeddings that are increasing is within `ε` of `1 / k!`. The proof is McDiarmid's inequality
for `G(n, 1/2)` and a union bound over the orders of `G`. -/
theorem exists_graph_uniform_ordCount {k : ℕ} (H : SimpleGraph (Fin k)) {ε : ℝ} (hε : 0 < ε) :
    ∃ (n : ℕ) (G : SimpleGraph (Fin n)), 0 < Nat.card (H ↪g G) ∧
      ∀ τ σ, |(ordCount H G τ σ : ℝ) / Nat.card (H ↪g G) - 1 / k.factorial| < ε := by
  sorry

/-- §4.6 (Angel–Kechris–Lyons, Theorems 1.1 and 1.4, §9): the universal minimal flow of the
automorphism group of the Rado graph is uniquely ergodic. An invariant measure is a consistent
random ordering of the finite subgraphs (AKL §9); averaging over the embeddings of
`exists_graph_uniform_ordCount` (AKL Lemma 2.1) and the extension property force it to be uniform.
-/
theorem isUniquelyErgodic_rado :
    IsUniquelyErgodic (graphAutGroup TauCeti.radoGraph)
      (linearOrdersFlowOf (graphAutGroup TauCeti.radoGraph)) := by
  sorry

/-- §4.6: the automorphism group of the Rado graph is uniquely ergodic. -/
theorem uniquelyErgodic_autGroup_rado :
    UniquelyErgodic.{0, 0} (graphAutGroup TauCeti.radoGraph) := by
  exact (uniquelyErgodic_iff_isUniquelyErgodic _ isUniversalMinimalFlow_rado).2
    isUniquelyErgodic_rado

/-- §4.4 (KPT Theorem 8.1(ii)): the universal minimal flow of the automorphism group of a Henson
graph is the space of linear orders of `ℕ`. -/
theorem isUniversalMinimalFlow_henson {n : ℕ} (hn : 3 ≤ n) {G : SimpleGraph ℕ}
    (hG : IsHensonGraph n G) :
    IsUniversalMinimalFlow (graphAutGroup G)
      (linearOrdersFlowOf (graphAutGroup G)) := by
  sorry

/-- §4.4: the automorphism groups of the Henson graphs are amenable and not extremely amenable. -/
theorem henson_dynamics {n : ℕ} (hn : 3 ≤ n) {G : SimpleGraph ℕ} (hG : IsHensonGraph n G) :
    TauCeti.Amenable (graphAutGroup G) ∧
      ¬ ExtremelyAmenable.{0, 0} (graphAutGroup G) :=
  amenable_and_not_extremelyAmenable (isUniversalMinimalFlow_henson hn hG)

/-- §1.6: the shift of Tau Ceti's natural extension `TauCeti.NaturalExtensionSpace T`, with
`TauCeti.naturalExtensionForward`, `(x₀, x₁, …) ↦ (T x₀, x₀, x₁, …)`, and its inverse
`TauCeti.naturalExtensionBackward`, `(x₀, x₁, …) ↦ (x₁, x₂, …)`, as a permutation. -/
def naturalExtensionPerm {X : Type u} (T : X → X) :
    Equiv.Perm (TauCeti.NaturalExtensionSpace T) where
  toFun := TauCeti.naturalExtensionForward
  invFun := TauCeti.naturalExtensionBackward
  left_inv := TauCeti.naturalExtensionBackward_forward
  right_inv := TauCeti.naturalExtensionForward_backward

/-- §1.6: the `ℤ`-action on the natural extension generated by the shift. -/
instance {X : Type u} (T : X → X) :
    MulAction (Multiplicative ℤ) (TauCeti.NaturalExtensionSpace T) :=
  MulAction.compHom _ (zpowersHom (Equiv.Perm _) (naturalExtensionPerm T))

section NaturalExtension

variable {X : Type u} [TopologicalSpace X] {T : X → X}

/-- §1.6: the compatible histories form a closed subset of `X^ℕ`. -/
theorem isClosed_naturalExtensionHistories [T2Space X] (hT : Continuous T) :
    IsClosed (TauCeti.naturalExtensionHistories T) := by
  have : TauCeti.naturalExtensionHistories T = ⋂ n, {x : ℕ → X | T (x (n + 1)) = x n} := by
    ext x; simp
  rw [this]
  exact isClosed_iInter fun n =>
    isClosed_eq (hT.comp (continuous_apply _)) (continuous_apply _)

/-- §1.6: the natural extension of a continuous self-map of a compact Hausdorff space is
compact. -/
theorem compactSpace_naturalExtensionSpace [CompactSpace X] [T2Space X] (hT : Continuous T) :
    CompactSpace (TauCeti.NaturalExtensionSpace T) :=
  isCompact_iff_compactSpace.1 (isClosed_naturalExtensionHistories hT).isCompact

omit [TopologicalSpace X] in
/-- §1.6: the natural extension of a surjection of a nonempty space is nonempty. -/
theorem nonempty_naturalExtensionSpace [Nonempty X] (hTs : Function.Surjective T) :
    Nonempty (TauCeti.NaturalExtensionSpace T) := by
  let x : ℕ → X := fun n => Nat.rec (Classical.arbitrary X) (fun _ y => (hTs y).choose) n
  exact ⟨⟨x, TauCeti.mem_naturalExtensionHistories.2 fun n => (hTs (x n)).choose_spec⟩⟩

/-- §1.6: the forward shift is continuous. -/
theorem continuous_naturalExtensionForward (hT : Continuous T) :
    Continuous (TauCeti.naturalExtensionForward (T := T)) := by
  refine continuous_induced_rng.2 (continuous_pi fun n => ?_)
  cases n with
  | zero =>
    have h : (fun x : TauCeti.NaturalExtensionSpace T =>
        (TauCeti.naturalExtensionForward x).val 0) = fun x => T (x.val 0) := funext fun x => by
      simpa only [TauCeti.naturalExtensionCoordinate_eq_eval] using
        TauCeti.naturalExtensionCoordinate_zero_forward x
    simp only [Function.comp_apply]
    rw [h]
    exact hT.comp ((continuous_apply (A := fun _ : ℕ => X) 0).comp continuous_subtypeVal)
  | succ n =>
    have h : (fun x : TauCeti.NaturalExtensionSpace T =>
        (TauCeti.naturalExtensionForward x).val (n + 1)) = fun x => x.val n := funext fun x => by
      simpa only [TauCeti.naturalExtensionCoordinate_eq_eval] using
        TauCeti.naturalExtensionCoordinate_succ_forward x n
    simp only [Function.comp_apply]
    rw [h]
    exact (continuous_apply (A := fun _ : ℕ => X) n).comp continuous_subtypeVal

/-- §1.6: the backward shift is continuous. -/
theorem continuous_naturalExtensionBackward :
    Continuous (TauCeti.naturalExtensionBackward (T := T)) :=
  continuous_induced_rng.2 (continuous_pi fun n => by
    have h : (fun x : TauCeti.NaturalExtensionSpace T =>
        (TauCeti.naturalExtensionBackward x).val n) = fun x => x.val (n + 1) := funext fun x => by
      simpa only [TauCeti.naturalExtensionCoordinate_eq_eval] using
        TauCeti.naturalExtensionCoordinate_backward x n
    simp only [Function.comp_apply]
    rw [h]
    exact (continuous_apply (A := fun _ : ℕ => X) (n + 1)).comp continuous_subtypeVal)

/-- §1.6: the natural extension of a continuous self-map is a `ℤ`-flow. -/
theorem continuousSMul_naturalExtensionSpace (hT : Continuous T) :
    ContinuousSMul (Multiplicative ℤ) (TauCeti.NaturalExtensionSpace T) := by
  refine ⟨continuous_prod_of_discrete_left.2 fun g => ?_⟩
  change Continuous fun x => (naturalExtensionPerm T ^ Multiplicative.toAdd g) x
  induction Multiplicative.toAdd g using Int.induction_on with
  | zero => exact continuous_id
  | succ n ih =>
    simp only [zpow_add_one, Equiv.Perm.coe_mul]
    exact ih.comp (continuous_naturalExtensionForward hT)
  | pred n ih =>
    simp only [zpow_sub_one, Equiv.Perm.coe_mul]
    exact ih.comp continuous_naturalExtensionBackward

/-- §1.6: the natural extension of a minimal surjective self-map of a compact space is minimal.
A closed invariant `Y` projects onto a closed `T`-invariant subset of every coordinate, hence onto
`X`; a basic neighbourhood depends on finitely many coordinates, all determined by the largest. -/
theorem isMinimal_naturalExtensionSpace [CompactSpace X] [T2Space X] (hT : Continuous T)
    (hTs : Function.Surjective T) (hmin : ∀ x : X, Dense (Set.range fun n : ℕ => T^[n] x)) :
    MulAction.IsMinimal (Multiplicative ℤ) (TauCeti.NaturalExtensionSpace T) := by
  sorry

/-- §§1.6, 4.5: on a compact Polish space, every `T`-invariant Borel probability measure lifts to
a shift-invariant regular one on the natural extension, with the given measure as its image at
coordinate `0`. The lift is Tau Ceti's history law
(`TauCeti.existsUnique_naturalExtensionHistoryLaw`, owned by ClassicalErgodicTheory §0.7);
invariance under the forward shift gives invariance under `ℤ`, and finite Borel measures on a
compact metrizable space are regular. -/
theorem exists_lift_naturalExtensionSpace [CompactSpace X] [PolishSpace X] [MeasurableSpace X]
    [BorelSpace X] (hT : Continuous T) (μ : ProbabilityMeasure X)
    (hμT : Measure.map T (μ : Measure X) = μ) :
    ∃ μ' : ProbabilityMeasure (TauCeti.NaturalExtensionSpace T),
      (μ' : Measure (TauCeti.NaturalExtensionSpace T)).Regular ∧
      SMulInvariantMeasure (Multiplicative ℤ) (TauCeti.NaturalExtensionSpace T)
        (μ' : Measure (TauCeti.NaturalExtensionSpace T)) ∧
      Measure.map (TauCeti.naturalExtensionProjection (T := T))
        (μ' : Measure (TauCeti.NaturalExtensionSpace T)) = μ := by
  have hTm : Measurable T := hT.measurable
  have hTμ : MeasurePreserving T (μ : Measure X) μ := ⟨hTm, hμT⟩
  obtain ⟨ρ, ⟨hF, h0⟩, -⟩ := TauCeti.existsUnique_naturalExtensionHistoryLaw hTμ
  have hρ : IsProbabilityMeasure ρ := by
    constructor
    rw [← Set.preimage_univ (f := TauCeti.naturalExtensionProjection (T := T)),
      ← Measure.map_apply h0.measurable MeasurableSet.univ, h0.map_eq, measure_univ]
  have hB : MeasurePreserving (TauCeti.naturalExtensionBackward (T := T)) ρ ρ := by
    simpa only [TauCeti.coe_naturalExtensionEquiv_symm] using hF.symm
  have hF' : MeasurePreserving (TauCeti.naturalExtensionForward (T := T)) ρ ρ := by
    simpa only [TauCeti.coe_naturalExtensionEquiv] using hF
  have hpow : ∀ n : ℤ, MeasurePreserving (⇑(naturalExtensionPerm T ^ n)) ρ ρ := by
    intro n
    induction n using Int.induction_on with
    | zero => exact MeasurePreserving.id ρ
    | succ n ih =>
      rw [zpow_add_one, Equiv.Perm.coe_mul]
      exact ih.comp hF'
    | pred n ih =>
      rw [zpow_sub_one, Equiv.Perm.coe_mul]
      exact ih.comp hB
  have := compactSpace_naturalExtensionSpace hT
  have hreg : ρ.Regular := Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure ρ
  refine ⟨⟨ρ, hρ⟩, hreg,
    ⟨fun c s hs => ?_⟩, h0.map_eq⟩
  exact (hpow (Multiplicative.toAdd c)).measure_preimage hs.nullMeasurableSet

end NaturalExtension

/-- §4.5 (Deka–Jackson–Kwietniak–Mance, arXiv 2210.08937, §9, Theorem 35 and Fact 36, after Oxtoby,
*Ergodic sets*, 1952, §10, and Downarowicz, Example 10.3): a minimal surjective self-map of a
compact Polish space with two distinct invariant measures. It is Oxtoby's one-sided Toeplitz
subshift of `{0,1}^ℕ` with the shift, built from a sequence `(s_j)` with `∑ 1 / s_j < 1`; its two
ergodic measures give the cylinder `{x₀ = 1}` different masses. -/
theorem exists_oxtoby :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : CompactSpace X) (_ : PolishSpace X)
      (_ : Nonempty X) (_ : MeasurableSpace X) (_ : BorelSpace X) (T : X → X), Continuous T ∧
      Function.Surjective T ∧ (∀ x : X, Dense (Set.range fun n : ℕ => T^[n] x)) ∧
      ∃ μ ν : ProbabilityMeasure X, μ ≠ ν ∧
        Measure.map T (μ : Measure X) = μ ∧ Measure.map T (ν : Measure X) = ν := by
  sorry

/-- §4.5: the discrete group `ℤ` has a minimal flow with two distinct invariant measures: the
natural extension of Oxtoby's subshift. -/
theorem exists_minimal_two_smulInvariantMeasures_int :
    ∃ (X : Type) (_ : TopologicalSpace X) (_ : CompactSpace X) (_ : T2Space X) (_ : Nonempty X)
      (_ : MeasurableSpace X) (_ : BorelSpace X) (_ : MulAction (Multiplicative ℤ) X)
      (_ : ContinuousSMul (Multiplicative ℤ) X) (_ : MulAction.IsMinimal (Multiplicative ℤ) X)
      (μ ν : ProbabilityMeasure X), μ ≠ ν ∧ (μ : Measure X).Regular ∧ (ν : Measure X).Regular ∧
        SMulInvariantMeasure (Multiplicative ℤ) X (μ : Measure X) ∧
        SMulInvariantMeasure (Multiplicative ℤ) X (ν : Measure X) := by
  obtain ⟨X, _, _, _, _, _, _, T, hT, hTs, hmin, μ, ν, hne, hμT, hνT⟩ := exists_oxtoby
  obtain ⟨μ', hμ', hμi, hμπ⟩ := exists_lift_naturalExtensionSpace hT μ hμT
  obtain ⟨ν', hν', hνi, hνπ⟩ := exists_lift_naturalExtensionSpace hT ν hνT
  refine ⟨TauCeti.NaturalExtensionSpace T, inferInstance, compactSpace_naturalExtensionSpace hT,
    inferInstance, nonempty_naturalExtensionSpace hTs, inferInstance, inferInstance, inferInstance,
    continuousSMul_naturalExtensionSpace hT, isMinimal_naturalExtensionSpace hT hTs hmin, μ', ν',
    fun h => hne ?_, hμ', hν', hμi, hνi⟩
  apply ProbabilityMeasure.toMeasure_injective
  rw [← hμπ, ← hνπ, h]

/-- §4.5: the discrete group `ℤ` is amenable but not uniquely ergodic. -/
theorem amenable_and_not_uniquelyErgodic_int :
    TauCeti.Amenable (Multiplicative ℤ) ∧ ¬ UniquelyErgodic.{0, 0} (Multiplicative ℤ) := by
  refine ⟨TauCeti.Amenable.multiplicative_int, fun hU => ?_⟩
  obtain ⟨X, _, _, _, _, _, _, _, _, _, μ, ν, hne, hμ, hν, hμi, hνi⟩ :=
    exists_minimal_two_smulInvariantMeasures_int
  obtain ⟨m, -, hm⟩ := hU X
  exact hne ((hm μ ⟨hμ, hμi⟩).trans (hm ν ⟨hν, hνi⟩).symm)

end Applications

end TauCetiRoadmap.StructuralRamseyAndTopologicalDynamics
