import Mathlib.Probability.ProbabilityMassFunction.Constructions
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import TauCeti.Combinatorics.ElectricalNetwork.EffectiveResistance
import TauCeti.Combinatorics.Tree.LocallyFinite
import TauCeti.Probability.Kernel.PMF
import TauCeti.Probability.MarkovChain.Recurrence

/-!
# Transience of infinite networks and trees: target signatures

The README is the roadmap; this file is not, and it is not an exhaustive checklist. It states the
headline theorems against the pinned APIs. Networks are the pinned conductance functions
`TauCeti.ElectricalNetwork V` on a vertex type `V` that may be infinite; the finite wired networks
are pinned networks on `Option S` for a finite set `S` of vertices, so that the pinned voltage,
effective resistance and Dirichlet energy apply to them. The walk is Tau Ceti's `Kernel.ofPMF` of
normalized conductances, recurrence and transience are the pinned `Kernel.IsRecurrent` and
`Kernel.IsTransient`, and trees are the pinned locally finite plane trees
`TauCeti.LocallyFiniteTree`.

Every headline is statable at the pins and stated. The bound of section 3.1 is proved here.
Thomson's bound at infinity in section 1.5, `resistanceToInfty_le_flowEnergyToInfty`, is one of
the targets; it was first formalized, on its own networks, in PaperLib.

The definitions `IsRay`, `IsCutset`, `IsFlow`, `strength` and `branchingNumber` are copied verbatim
from the roadmap BranchingNumberAndTreePercolation (sections 1.1, 1.2, 1.3 and 2.1), whose
declarations they are to be replaced by.
-/

namespace TauCetiRoadmap.TransienceOfInfiniteNetworksAndTrees

open TauCeti MeasureTheory ProbabilityTheory Filter TauCeti.Probability
open scoped ENNReal NNReal Topology

/-! ## Layer 1: infinite networks and the resistance to infinity -/

section Networks

variable {V : Type*} (N : ElectricalNetwork V)

/-- 1.1: a network is locally finite when every vertex has finitely many vertices at positive
conductance. -/
def IsLocallyFiniteNetwork : Prop :=
  ∀ x, (Function.support (N.cond x)).Finite

/-- 1.1, sanity check of the hypothesis of Layers 1 and 2 (not a target): a locally finite
network has finite weights. -/
theorem IsLocallyFiniteNetwork.summable {N : ElectricalNetwork V} (hlf : IsLocallyFiniteNetwork N)
    (x : V) : Summable (N.cond x) :=
  summable_of_hasFiniteSupport (hlf x)

/-- 1.1: the weight `c(x) = ∑' y, c(x, y)` of a vertex (`0` when the series diverges). -/
noncomputable def vertexWeight (x : V) : ℝ :=
  ∑' y, N.cond x y

/-- 1.1: the transition law of the walk from `x`: the conductances `c(x, ·)` normalized, when
their sum is positive and finite, and the point mass at `x` otherwise. -/
noncomputable def walkPMF (x : V) : PMF V :=
  if h : (∑' y, ENNReal.ofReal (N.cond x y)) ≠ 0 ∧ (∑' y, ENNReal.ofReal (N.cond x y)) ≠ ∞ then
    PMF.normalize (fun y => ENNReal.ofReal (N.cond x y)) h.1 h.2
  else PMF.pure x

/-- 1.1: the random walk of a network on a countable vertex type, the Markov kernel whose row at
`x` is `walkPMF N x`. -/
noncomputable def walk [MeasurableSpace V] [Countable V] [MeasurableSingletonClass V] :
    Kernel V V :=
  Kernel.ofPMF (walkPMF N)

/-- 1.1: the walk is a Markov kernel. -/
instance [MeasurableSpace V] [Countable V] [MeasurableSingletonClass V] :
    IsMarkovKernel (walk N) :=
  inferInstanceAs (IsMarkovKernel (Kernel.ofPMF (walkPMF N)))

/-- 1.1: the wired network of a finite set `S`: the vertices of `S` keep their conductances, and
the vertices outside `S` are merged into one vertex `none`, joined to `x ∈ S` with conductance
`∑' y ∉ S, c(x, y)`. -/
noncomputable def wired (S : Finset V) : ElectricalNetwork (Option S) where
  cond
    | some x, some y => N.cond x y
    | some x, none => ∑' y : ↥((↑S : Set V)ᶜ), N.cond x y
    | none, some y => ∑' x : ↥((↑S : Set V)ᶜ), N.cond y x
    | none, none => 0
  symm := by
    rintro (_ | x) (_ | y)
    · rfl
    · rfl
    · rfl
    · exact N.symm x y
  nonneg := by
    rintro (_ | x) (_ | y)
    · exact le_rfl
    · exact tsum_nonneg fun z => N.nonneg y z
    · exact tsum_nonneg fun z => N.nonneg x z
    · exact N.nonneg x y

/-- 1.1: the voltage at `x` of the unit current from `a` to the merged vertex in the wired network
of `S`, extended by `0` outside `S`; it is `0` everywhere when `a ∉ S`. -/
noncomputable def wiredVoltage (S : Finset V) (a x : V) : ℝ := by
  classical
  exact if ha : a ∈ S then
    if hx : x ∈ S then (wired N S).voltage (some ⟨a, ha⟩) none (some ⟨x, hx⟩) else 0
  else 0

/-- 1.1: the effective resistance between `a` and the merged vertex in the wired network of `S`,
and `0` when `a ∉ S`. -/
noncomputable def wiredResistance (S : Finset V) (a : V) : ℝ := by
  classical
  exact if ha : a ∈ S then (wired N S).effResistance (some ⟨a, ha⟩) none else 0

/-- 1.1: the effective resistance `R(a ↔ ∞) ∈ [0, ∞]` from `a` to infinity: the supremum of the
wired resistances over the finite sets of vertices. -/
noncomputable def resistanceToInfty (a : V) : ℝ≥0∞ :=
  ⨆ S : Finset V, ENNReal.ofReal (wiredResistance N S a)

variable {N}

/-- 1.2 (exhaustions; Lyons–Peres §2.2 and Exercise 2.4): on a connected network with finite weights
on an infinite type, along every increasing sequence of finite sets covering the vertices, the wired
resistances increase and tend to `R(a ↔ ∞)`. -/
theorem tendsto_wiredResistance [Infinite V] (hN : ∀ x, Summable (N.cond x))
    (hconn : N.graph.Connected) (a : V) {S : ℕ → Finset V} (hmono : Monotone S)
    (hcover : ∀ x, ∃ n, x ∈ S n) :
    Monotone (fun n => wiredResistance N (S n) a) ∧
      Tendsto (fun n => ENNReal.ofReal (wiredResistance N (S n) a)) atTop
        (𝓝 (resistanceToInfty N a)) :=
  sorry

variable (N) in
/-- 1.3: the Dirichlet energy `(∑' x, ∑' y, c(x, y) (f x − f y)²) / 2 ∈ [0, ∞]` of a potential. -/
noncomputable def potentialEnergy (f : V → ℝ) : ℝ≥0∞ :=
  (∑' x, ∑' y, ENNReal.ofReal (N.cond x y * (f x - f y) ^ 2)) / 2

/-- 1.3 (Dirichlet's principle at infinity): on a connected network with finite weights on an
infinite type, `1 / R(a ↔ ∞)` is the infimum of the energies of the finitely supported potentials
equal to `1` at `a`. -/
theorem inv_resistanceToInfty [Infinite V] (hN : ∀ x, Summable (N.cond x))
    (hconn : N.graph.Connected) (a : V) :
    (resistanceToInfty N a)⁻¹ =
      ⨅ (f : V → ℝ) (_ : f a = 1) (_ : (Function.support f).Finite), potentialEnergy N f :=
  sorry

/-- 1.4 (the Nash-Williams criterion; Lyons–Peres (2.14) and Exercise 2.82): on a connected
network with finite weights on an infinite type, pairwise disjoint sets of pairs, finite or
infinite, each meeting every infinite simple path from `a`, bound `R(a ↔ ∞)` below by the sum of
the inverses of their conductances. -/
theorem tsum_inv_le_resistanceToInfty [Infinite V] (hN : ∀ x, Summable (N.cond x))
    (hconn : N.graph.Connected) {a : V} {ι : Type*} (cuts : ι → Set (Sym2 V))
    (hdisj : Pairwise fun i j => Disjoint (cuts i) (cuts j))
    (hcut : ∀ k (p : ℕ → V), p 0 = a → Function.Injective p →
      (∀ n, N.graph.Adj (p n) (p (n + 1))) → ∃ n, s(p n, p (n + 1)) ∈ cuts k) :
    ∑' k, (∑' e : cuts k, ENNReal.ofReal (N.edgeCond e))⁻¹ ≤ resistanceToInfty N a :=
  sorry

variable (N) in
/-- 1.5: a unit flow from `a` to infinity: an antisymmetric function on pairs, vanishing where the
conductance vanishes, with net outflow `1` at `a` and `0` at every other vertex. The sums
`∑' y, θ x y` converge absolutely; this holds automatically when the weights and the energy of `θ`
are finite. -/
structure IsUnitFlowToInfty (a : V) (θ : V → V → ℝ) : Prop where
  /-- Reversing a pair reverses the flow. -/
  antisymm : ∀ x y, θ x y = -θ y x
  /-- No flow across a pair of zero conductance. -/
  support : ∀ x y, N.cond x y = 0 → θ x y = 0
  /-- The flow out of each vertex converges absolutely. -/
  summable : ∀ x, Summable (θ x)
  /-- No net outflow away from `a`. -/
  node : ∀ x, x ≠ a → ∑' y, θ x y = 0
  /-- Unit net outflow at `a`. -/
  strength : ∑' y, θ a y = 1

variable (N) in
/-- 1.5: the energy `(∑' x, ∑' y, θ(x, y)² / c(x, y)) / 2 ∈ [0, ∞]` of a flow (terms with zero
conductance count `0`). -/
noncomputable def flowEnergyToInfty (θ : V → V → ℝ) : ℝ≥0∞ :=
  (∑' x, ∑' y, ENNReal.ofReal (θ x y ^ 2 / N.cond x y)) / 2

/-- 1.5 (Thomson's bound at infinity; Lyons–Peres, proof of Theorem 2.11): on a network with
finite weights, every unit flow from `a` to infinity has energy at least `R(a ↔ ∞)`, in `[0, ∞]`;
neither connectivity, nor an infinite type, nor `R(a ↔ ∞) < ∞` is assumed. -/
theorem resistanceToInfty_le_flowEnergyToInfty (hN : ∀ x, Summable (N.cond x)) {a : V}
    {θ : V → V → ℝ} (hθ : IsUnitFlowToInfty N a θ) :
    resistanceToInfty N a ≤ flowEnergyToInfty N θ :=
  sorry

/-- 1.5 (the current to infinity; Lyons–Peres Proposition 2.12): on a connected network with finite
weights on an infinite type with `R(a ↔ ∞) < ∞`, there is a unit flow `i` from `a` to infinity of
energy `R(a ↔ ∞)`; it is the only unit flow of energy at most `R(a ↔ ∞)`, and along every exhaustion
the wired currents converge to it pairwise. -/
theorem exists_currentToInfty [Infinite V] (hN : ∀ x, Summable (N.cond x))
    (hconn : N.graph.Connected) {a : V} (hR : resistanceToInfty N a ≠ ∞) :
    ∃ i : V → V → ℝ, IsUnitFlowToInfty N a i ∧ flowEnergyToInfty N i = resistanceToInfty N a ∧
      (∀ θ, IsUnitFlowToInfty N a θ → flowEnergyToInfty N θ ≤ resistanceToInfty N a → θ = i) ∧
      ∀ S : ℕ → Finset V, Monotone S → (∀ x, ∃ n, x ∈ S n) → ∀ x y,
        Tendsto (fun n => N.cond x y * (wiredVoltage N (S n) a x - wiredVoltage N (S n) a y))
          atTop (𝓝 (i x y)) :=
  sorry

/-! ## Layer 2: the random walk -/

variable [MeasurableSpace V] [Countable V] [MeasurableSingletonClass V]

/-- 2.1 (the Green function; Lyons–Peres §2.2 and Proposition 2.12): on a connected network with
finite weights on an infinite type, the expected number of visits to `x` of the walk started at `a`
is `c(x) R(a ↔ ∞) P_x(τ_a < ∞)`, in `[0, ∞]`. -/
theorem tsum_pow_walk_apply_singleton [Infinite V] (hN : ∀ x, Summable (N.cond x))
    (hconn : N.graph.Connected) (a x : V) :
    ∑' n, (walk N ^ n) a {x} =
      ENNReal.ofReal (vertexWeight N x) * resistanceToInfty N a *
        markovChainLaw (Measure.dirac x) (walk N)
          {ω | hittingAfter (fun n ω => ω n) {a} 0 ω ≠ ⊤} :=
  sorry

/-- 2.2 (T. Lyons's criterion, the direction from transience; Lyons–Peres Theorem 2.11): on a
network with finite weights, if the walk is transient at `a`, there is a unit flow from `a` to
infinity of finite energy. -/
theorem exists_flowEnergyToInfty_lt_top (hN : ∀ x, Summable (N.cond x)) {a : V}
    (ha : (walk N).IsTransient a) :
    ∃ θ, IsUnitFlowToInfty N a θ ∧ flowEnergyToInfty N θ < ∞ :=
  sorry

end Networks

/-! ## Layer 3: random walks on trees and the branching number -/

section CopiedFromBranchingNumber

variable (T : LocallyFiniteTree)

/-- 3.1: copy of the rays of BranchingNumberAndTreePercolation §1.1, to be replaced by that
declaration. -/
def IsRay (r : ℕ → List ℕ) : Prop :=
  r 0 = [] ∧ ∀ n, T.IsVertex (r (n + 1)) ∧ ∃ j, r (n + 1) = r n ++ [j]

/-- 3.1: copy of the cutsets of BranchingNumberAndTreePercolation §1.2, to be replaced by that
declaration. -/
def IsCutset (C : Set (List ℕ)) : Prop :=
  (∀ x ∈ C, T.IsVertex x ∧ x ≠ []) ∧ ∀ r, IsRay T r → ∃ n, r n ∈ C

/-- 3.1: copy of the flows of BranchingNumberAndTreePercolation §1.3, to be replaced by that
declaration. -/
def IsFlow (θ : List ℕ → ℝ≥0) : Prop :=
  ∀ x, T.IsVertex x → x ≠ [] → θ x = ∑ j ∈ Finset.Icc 1 (T.val x), θ (x ++ [j])

/-- 3.1: copy of the strength of a flow of BranchingNumberAndTreePercolation §1.3, to be replaced
by that declaration. -/
def strength (θ : List ℕ → ℝ≥0) : ℝ≥0 :=
  ∑ j ∈ Finset.Icc 1 T.rootDegree, θ [j]

/-- 3.1: copy of the branching number of BranchingNumberAndTreePercolation §2.1, to be replaced by
that declaration. -/
noncomputable def branchingNumber : ℝ≥0∞ :=
  sSup {t : ℝ≥0∞ |
    0 < ⨅ (C : Set (List ℕ)) (_ : IsCutset T C), ∑' x : C, t⁻¹ ^ (x : List ℕ).length}

end CopiedFromBranchingNumber

section Trees

variable (T : LocallyFiniteTree)

/-- 3.1 (Lyons–Peres Proposition 3.4, with the constant): if a flow satisfies
`θ(x) ≤ w_|x| c(x)` at every non-root vertex, its energy `∑ θ(x)² / c(x)` over the non-root
vertices is at most `(∑ₙ wₙ) · strength θ`, in `[0, ∞]`. -/
theorem tsum_sq_div_le_tsum_mul_strength (c : List ℕ → ℝ≥0) (w : ℕ → ℝ≥0) {θ : List ℕ → ℝ≥0}
    (hθ : IsFlow T θ) (hle : ∀ x, T.IsVertex x → x ≠ [] → θ x ≤ w x.length * c x) :
    ∑' x : {x : List ℕ // T.IsVertex x ∧ x ≠ []}, ((θ x : ℝ≥0∞) ^ 2 / c x) ≤
      (∑' n, (w n : ℝ≥0∞)) * strength T θ := by
  classical
  -- the levels of `T`
  set L : ℕ → Finset (List ℕ) := fun n => (T.finite_setOf_isVertex_length n).toFinset with hL
  have memL : ∀ n u, u ∈ L n ↔ T.IsVertex u ∧ u.length = n := fun n u => by
    simp only [hL, Set.Finite.mem_toFinset, Set.mem_ofPred_eq]
  -- every level `n ≥ 1` carries the strength
  have hlevel : ∀ n, ∑ x ∈ L (n + 1), θ x = strength T θ := by
    intro n
    induction n with
    | zero =>
      have h1 : L 1 = (Finset.Icc 1 T.rootDegree).image (fun j => [j]) := by
        ext u
        rw [memL, Finset.mem_image]
        constructor
        · rintro ⟨hu, hl⟩
          obtain ⟨j, rfl⟩ := List.length_eq_one_iff.1 hl
          have h := (LocallyFiniteTree.isVertex_append_singleton (T := T) (u := []) (j := j)).1
            (by simpa using hu)
          exact ⟨j, Finset.mem_Icc.2
            ⟨h.2.1, by simpa [LocallyFiniteTree.rootDegree_eq] using h.2.2⟩, rfl⟩
        · rintro ⟨j, hj, rfl⟩
          refine ⟨?_, rfl⟩
          have h := (LocallyFiniteTree.isVertex_append_singleton (T := T) (u := []) (j := j)).2
            ⟨LocallyFiniteTree.isVertex_nil, (Finset.mem_Icc.1 hj).1,
              by simpa [LocallyFiniteTree.rootDegree_eq] using (Finset.mem_Icc.1 hj).2⟩
          simpa using h
      rw [h1, Finset.sum_image (fun a _ b _ h => by simpa using h)]
      rfl
    | succ n ih =>
      have h2 : L (n + 2) = ((L (n + 1)).sigma fun x => Finset.Icc 1 (T.val x)).image
          (fun p => p.1 ++ [p.2]) := by
        ext u
        rw [memL, Finset.mem_image]
        constructor
        · rintro ⟨hu, hl⟩
          have hne : u ≠ [] := by rintro rfl; simp at hl
          have hu' := List.dropLast_append_getLast hne
          rw [← hu'] at hu
          obtain ⟨hv, h1, h2⟩ := LocallyFiniteTree.isVertex_append_singleton.1 hu
          refine ⟨⟨u.dropLast, u.getLast hne⟩, Finset.mem_sigma.2 ⟨(memL _ _).2 ⟨hv, ?_⟩,
            Finset.mem_Icc.2 ⟨h1, h2⟩⟩, hu'⟩
          simp [hl]
        · rintro ⟨⟨x, j⟩, hp, rfl⟩
          obtain ⟨hx, hj⟩ := Finset.mem_sigma.1 hp
          obtain ⟨hxv, hxl⟩ := (memL _ _).1 hx
          exact ⟨LocallyFiniteTree.isVertex_append_singleton.2 ⟨hxv, (Finset.mem_Icc.1 hj).1,
            (Finset.mem_Icc.1 hj).2⟩, by simp [hxl]⟩
      rw [h2, Finset.sum_image, Finset.sum_sigma, ← ih]
      · refine Finset.sum_congr rfl fun x hx => ?_
        obtain ⟨hxv, hxl⟩ := (memL _ _).1 hx
        exact (hθ x hxv (by rintro rfl; simp at hxl)).symm
      · rintro ⟨x, j⟩ _ ⟨y, k⟩ _ h
        have := List.append_inj' h rfl
        simp only [List.cons.injEq, and_true] at this
        rw [this.1, this.2]
  -- the bound on finite sums
  have hlevel' : ∀ n, 1 ≤ n → ∑ x ∈ L n, (θ x : ℝ≥0∞) = strength T θ := by
    intro n hn
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    rw [← ENNReal.ofNNReal_finsetSum, hlevel m]
  refine CompleteLattice.summable.tsum_le_of_sum_le fun F => ?_
  calc ∑ x ∈ F, ((θ x.1 : ℝ≥0∞) ^ 2 / c x.1)
      ≤ ∑ x ∈ F, (w x.1.length : ℝ≥0∞) * θ x.1 := by
        refine Finset.sum_le_sum fun x _ => ?_
        rw [pow_two, mul_div_assoc, mul_comm]
        refine mul_le_mul_left ?_ _
        refine ENNReal.div_le_of_le_mul ?_
        exact_mod_cast hle x.1 x.2.1 x.2.2
    _ = ∑ n ∈ F.image (fun x => x.1.length),
          ∑ x ∈ F with x.1.length = n, (w x.1.length : ℝ≥0∞) * θ x.1 :=
        (Finset.sum_fiberwise_of_maps_to (fun x hx => Finset.mem_image_of_mem _ hx) _).symm
    _ ≤ ∑ n ∈ F.image (fun x => x.1.length), (w n : ℝ≥0∞) * strength T θ := by
        refine Finset.sum_le_sum fun n hn => ?_
        obtain ⟨x₀, -, rfl⟩ := Finset.mem_image.1 hn
        have hn1 : 1 ≤ x₀.1.length := List.length_pos_iff.2 x₀.2.2
        rw [← hlevel' _ hn1, Finset.mul_sum]
        calc ∑ x ∈ F with x.1.length = x₀.1.length, (w x.1.length : ℝ≥0∞) * θ x.1
            = ∑ x ∈ F with x.1.length = x₀.1.length, (w x₀.1.length : ℝ≥0∞) * θ x.1 :=
              Finset.sum_congr rfl fun x hx => by rw [(Finset.mem_filter.1 hx).2]
          _ = ∑ u ∈ (F.filter fun x => x.1.length = x₀.1.length).map
                (Function.Embedding.subtype _), (w x₀.1.length : ℝ≥0∞) * θ u := by
              rw [Finset.sum_map]; rfl
          _ ≤ ∑ u ∈ L x₀.1.length, (w x₀.1.length : ℝ≥0∞) * θ u := by
              refine Finset.sum_le_sum_of_subset fun u hu => ?_
              obtain ⟨x, hx, rfl⟩ := Finset.mem_map.1 hu
              exact (memL _ _).2 ⟨x.2.1, (Finset.mem_filter.1 hx).2⟩
    _ = (∑ n ∈ F.image (fun x => x.1.length), (w n : ℝ≥0∞)) * strength T θ :=
        (Finset.sum_mul ..).symm
    _ ≤ (∑' n, (w n : ℝ≥0∞)) * strength T θ :=
        mul_le_mul_left (sum_le_tsum _) _


/-- 3.2: the vertices of `T`, the words `u` with `T.IsVertex u`. -/
def Vertex : Type := {u : List ℕ // T.IsVertex u}

/-- 3.2: the vertex type is countable. -/
instance : Countable (Vertex T) := inferInstanceAs (Countable {u : List ℕ // T.IsVertex u})

/-- 3.2: equality of vertices is decidable. -/
instance : DecidableEq (Vertex T) := inferInstanceAs (DecidableEq {u : List ℕ // T.IsVertex u})

/-- 3.2: the vertex type carries the discrete σ-algebra. -/
instance : MeasurableSpace (Vertex T) := ⊤

/-- 3.2: singletons are measurable. -/
instance : MeasurableSingletonClass (Vertex T) := ⟨fun _ => trivial⟩

/-- 3.2: the root `[]`. -/
def root : Vertex T := ⟨[], LocallyFiniteTree.isVertex_nil⟩

/-- 3.2: the network of the `λ`-biased walk `RW_λ`: the edge between a vertex `x ≠ []` and its
parent has conductance `λ^(−|x|)`, and other pairs have conductance `0`. -/
noncomputable def biasedNetwork (lam : ℝ≥0) : ElectricalNetwork (Vertex T) where
  cond x y :=
    if (y.1 ≠ [] ∧ y.1.dropLast = x.1) ∨ (x.1 ≠ [] ∧ x.1.dropLast = y.1) then
      ((lam : ℝ) ^ max x.1.length y.1.length)⁻¹
    else 0
  symm x y := by simp only [or_comm, max_comm]
  nonneg x y := by
    split_ifs
    · exact inv_nonneg.2 (pow_nonneg lam.coe_nonneg _)
    · exact le_rfl

/-- 3.2 (Lyons's theorem, transience; Lyons–Peres Theorem 3.5): for `0 < λ < br T` the
`λ`-biased walk is transient at the root. -/
theorem isTransient_of_lt_branchingNumber {lam : ℝ≥0} (hlam : 0 < lam)
    (hbr : (lam : ℝ≥0∞) < branchingNumber T) :
    (walk (biasedNetwork T lam)).IsTransient (root T) :=
  sorry

/-- 3.3 (Lyons's theorem, recurrence; Lyons–Peres Theorem 3.5): for `λ > br T` the `λ`-biased
walk is recurrent at the root. -/
theorem isRecurrent_of_branchingNumber_lt {lam : ℝ≥0} (hbr : branchingNumber T < lam) :
    (walk (biasedNetwork T lam)).IsRecurrent (root T) :=
  sorry

end Trees

end TauCetiRoadmap.TransienceOfInfiniteNetworksAndTrees
