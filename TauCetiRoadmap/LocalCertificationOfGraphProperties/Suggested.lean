module

import Mathlib.Analysis.Real.Sqrt
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Bipartite
import Mathlib.Combinatorics.SimpleGraph.CycleGraph
import Mathlib.Combinatorics.SimpleGraph.DeleteEdges
import Mathlib.Combinatorics.SimpleGraph.Metric

/-!
# Local certification of graph properties: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need; every definition has a real body. Every headline theorem of the README is statable at the
pins and is stated here:

* the spanning-tree scheme by the root's identifier and the distance (README 2.1(a)–(b)):
  `spanningTreeTest_iff`;
* the lower bounds for four properties of cycles at every radius (README 3.5, in its working form
  with a bound `β` on the bits of the accepted labellings): `cycle_lowerBound_odd`,
  `cycle_lowerBound_not_bipartite`, `cycle_lowerBound_uniqueMark` and
  `cycle_lowerBound_spanningTree`;
* the quadratic lower bound for symmetry (README 3.6, in its working form for verifiers sound for
  the property): `symmetry_lowerBound`;
* parent labels by depth and least port (README 4.3(b)–(c)): `parentTest_depth`,
  `parentTest_unique` and `exists_parentTest_iff`;
* the sum and name schemes with a unique accepted labelling (README 4.5(a)–(b)):
  `sumCheck_sound`, `existsUnique_sumCheck`, `nameCheck_sound` and `existsUnique_nameCheck`;
* block sums and systems in block totals compiled to radius one, for every sum scheme (README 4.8):
  `existsUnique_blockSum`, `blockSum_total`, `BlockSystem.headers_of_test` and
  `BlockSystem.existsUnique_test`.

No declaration of Tau Ceti enters these statements, so nothing is imported from it. The other
targets of the README and every Check stay in the README: instances, views and coverings, the
passages between the models and locally checkable labellings (Layer 1); parent pointers, rooted
forests, interval numbers, depth-first times and the schemes for sums and names on graphs with
identifiers (2.2–2.6); the universal schemes, the crossing bound for paths and the four-cycle count
(3.1–3.4); composition, receiving ports, the theorem of 4.6 and masked environments (4.2, 4.4, 4.6,
4.7), of which only the definitions that the statements of 4.8 need are made here.
-/

noncomputable section

open Classical Finset

namespace TauCetiRoadmap.LocalCertificationOfGraphProperties

/-! ## Layer 2: Spanning trees, rooted forests and aggregates -/

/-- README 2.1. The star verifier of the spanning-tree scheme at `v`, on a graph `G` with
identifiers `id` whose edge inputs select the spanning subgraph `T`, for labels `ℓ v = (a, d)`:
(1) every neighbour of `v` in `G` has the first entry `a(v)`; (2) if `d(v) = 0`, then
`a(v) = id(v)` and every `T`-neighbour has `d = 1`; (3) if `d(v) ≥ 1`, exactly one `T`-neighbour
has `d = d(v) - 1` and every other `T`-neighbour has `d = d(v) + 1`. -/
def SpanningTreeTest {V : Type*} (G T : SimpleGraph V) (id : V → ℕ) (ℓ : V → ℕ × ℕ) (v : V) :
    Prop :=
  (∀ u, G.Adj v u → (ℓ u).1 = (ℓ v).1) ∧
  ((ℓ v).2 = 0 → (ℓ v).1 = id v ∧ ∀ u, T.Adj v u → (ℓ u).2 = 1) ∧
  (1 ≤ (ℓ v).2 → (∃! u, T.Adj v u ∧ (ℓ u).2 + 1 = (ℓ v).2) ∧
    ∀ u, T.Adj v u → (ℓ u).2 + 1 ≠ (ℓ v).2 → (ℓ u).2 = (ℓ v).2 + 1)

/-- README 2.1(a)–(b) ([F] Sect. 4.2; [GS] Sect. 5.1). On a connected graph with injective
identifiers, finite or infinite, whose edge inputs select `T ≤ G`, a labelling is accepted at every
vertex exactly when `T` is a tree and the labelling is `v ↦ (id r, dist_T(v, r))` for some vertex
`r`. -/
theorem spanningTreeTest_iff {V : Type*} {G T : SimpleGraph V} (hG : G.Connected) (hT : T ≤ G)
    {id : V → ℕ} (hid : Function.Injective id) (ℓ : V → ℕ × ℕ) :
    (∀ v, SpanningTreeTest G T id ℓ v) ↔ T.IsTree ∧ ∃ r, ∀ v, ℓ v = (id r, T.dist v r) := by
  sorry

/-! ## Layer 3: Universal schemes and lower bounds on label size -/

/-- README 1.1. An instance with identifiers on `V`: a graph, injective identifiers in `ℕ`,
vertex inputs in `X` and edge inputs in `Y` (read on the edges of the graph). -/
structure IdInstance (X Y : Type*) (V : Type*) where
  /-- The graph. -/
  graph : SimpleGraph V
  /-- The identifiers. -/
  id : V → ℕ
  /-- The identifiers are injective. -/
  id_injective : Function.Injective id
  /-- The vertex inputs. -/
  input : V → X
  /-- The edge inputs, read on the edges of `graph`. -/
  edgeInput : Sym2 V → Y

namespace IdInstance

variable {X Y Λ : Type*} {V V' : Type*}

/-- README 1.3 and 1.5. The views of radius `r` at `v` in `I` under the labelling `ℓ` and at `v'`
in `I'` under `ℓ'` are isomorphic: a bijection between the balls of radius `r` for the hop
distance (`SimpleGraph.edist`) that takes the marked vertex to the marked vertex and keeps the
adjacency inside the balls, the identifiers, the vertex inputs, the labels and the inputs of the
edges inside the balls. -/
def IsoViews (I : IdInstance X Y V) (I' : IdInstance X Y V') (ℓ : V → Λ) (ℓ' : V' → Λ) (r : ℕ)
    (v : V) (v' : V') : Prop :=
  ∃ e : {u // I.graph.edist v u ≤ r} ≃ {u // I'.graph.edist v' u ≤ r},
    ∀ a b, (a.1 = v ↔ (e a).1 = v') ∧ (I.graph.Adj a.1 b.1 ↔ I'.graph.Adj (e a).1 (e b).1) ∧
      I.id a.1 = I'.id (e a).1 ∧ I.input a.1 = I'.input (e a).1 ∧ ℓ a.1 = ℓ' (e a).1 ∧
      (I.graph.Adj a.1 b.1 → I.edgeInput s(a.1, b.1) = I'.edgeInput s((e a).1, (e b).1))

/-- README 3.5. `I` is a cycle on `m ≥ 3` vertices with identifiers in `{1, …, m²}`. -/
def IsCycleWithIds (I : IdInstance X Y V) (m : ℕ) : Prop :=
  3 ≤ m ∧ Nonempty (I.graph ≃g SimpleGraph.cycleGraph m) ∧ ∀ v, 1 ≤ I.id v ∧ I.id v ≤ m ^ 2

end IdInstance

/-- README 1.5. A verifier with labels in `Λ` on instances with identifiers: a decision, accept
(the proposition holds) or reject, for each instance, labelling and vertex. -/
abbrev IdVerifier (X Y Λ : Type*) : Type _ :=
  ∀ ⦃V : Type⦄, IdInstance X Y V → (V → Λ) → V → Prop

/-- README 1.5. A property of instances with identifiers. -/
abbrev IdProperty (X Y : Type*) : Type _ :=
  ∀ ⦃V : Type⦄, IdInstance X Y V → Prop

namespace IdVerifier

variable {X Y Λ : Type*}

/-- README 1.5. The verifier has radius `r`: its decisions at two vertices agree whenever their
views of radius `r` are isomorphic. -/
def HasRadius (A : IdVerifier X Y Λ) (r : ℕ) : Prop :=
  ∀ ⦃V V' : Type⦄ (I : IdInstance X Y V) (I' : IdInstance X Y V') (ℓ : V → Λ) (ℓ' : V' → Λ)
    (v : V) (v' : V'), I.IsoViews I' ℓ ℓ' r v v' → (A I ℓ v ↔ A I' ℓ' v')

/-- README 3.5. Soundness on cycles: on every cycle with `m ≥ 3` vertices and identifiers in
`{1, …, m²}` that does not have the property `P`, every labelling is rejected at some vertex. -/
def SoundOnCycles (A : IdVerifier X Y Λ) (P : IdProperty X Y) : Prop :=
  ∀ (m : ℕ) ⦃V : Type⦄ (I : IdInstance X Y V), I.IsCycleWithIds m → ¬ P I →
    ∀ ℓ : V → Λ, ∃ v, ¬ A I ℓ v

/-- README 3.5. Every cycle with `n` vertices and identifiers in `{1, …, n²}` that has the property
`P` has a labelling accepted at every vertex whose labels have at most `β` bits. -/
def CompleteOnCycles (A : IdVerifier X Y (List Bool)) (P : IdProperty X Y) (n β : ℕ) : Prop :=
  ∀ ⦃V : Type⦄ (I : IdInstance X Y V), I.IsCycleWithIds n → P I →
    ∃ ℓ : V → List Bool, (∀ v, (ℓ v).length ≤ β) ∧ ∀ v, A I ℓ v

end IdVerifier

/-- README 3.5(i) ([GS] Theorem 5.1). For a verifier of radius `r` sound for "the number of
vertices is odd" on the cycles with identifiers in `{1, …, m²}`, if every cycle on an odd number
`n ≥ 4r + 3` of vertices with identifiers in `{1, …, n²}` has an accepted labelling with labels of
at most `β` bits, then `(2^(β+1))^(4r+2) > (2/3)√n`. -/
theorem cycle_lowerBound_odd {X Y : Type*} [Nonempty X] [Nonempty Y]
    {A : IdVerifier X Y (List Bool)} {r n β : ℕ} (hA : A.HasRadius r)
    (hs : A.SoundOnCycles fun ⦃V⦄ _ => Odd (Nat.card V))
    (hc : A.CompleteOnCycles (fun ⦃V⦄ _ => Odd (Nat.card V)) n β)
    (hn : 4 * r + 3 ≤ n) (hodd : Odd n) :
    (2 / 3 : ℝ) * Real.sqrt n < ((2 ^ (β + 1)) ^ (4 * r + 2) : ℕ) := by
  sorry

/-- README 3.5(ii) ([GS] Theorem 5.1). The same bound for "the graph is not bipartite", at odd
`n ≥ 4r + 3`. -/
theorem cycle_lowerBound_not_bipartite {X Y : Type*} [Nonempty X] [Nonempty Y]
    {A : IdVerifier X Y (List Bool)} {r n β : ℕ} (hA : A.HasRadius r)
    (hs : A.SoundOnCycles fun ⦃_⦄ I => ¬ I.graph.IsBipartite)
    (hc : A.CompleteOnCycles (fun ⦃_⦄ I => ¬ I.graph.IsBipartite) n β)
    (hn : 4 * r + 3 ≤ n) (hodd : Odd n) :
    (2 / 3 : ℝ) * Real.sqrt n < ((2 ^ (β + 1)) ^ (4 * r + 2) : ℕ) := by
  sorry

/-- README 3.5(iii) ([GS] Theorem 5.1). For "the input bits mark exactly one vertex" (leader
election), at every `n ≥ 4r + 3`: `(2·2^(β+1))^(4r+2) > (2/3)√n`. -/
theorem cycle_lowerBound_uniqueMark {Y : Type*} [Nonempty Y]
    {A : IdVerifier Bool Y (List Bool)} {r n β : ℕ} (hA : A.HasRadius r)
    (hs : A.SoundOnCycles fun ⦃V⦄ I => ∃! v : V, I.input v = true)
    (hc : A.CompleteOnCycles (fun ⦃V⦄ I => ∃! v : V, I.input v = true) n β)
    (hn : 4 * r + 3 ≤ n) :
    (2 / 3 : ℝ) * Real.sqrt n < ((2 * 2 ^ (β + 1)) ^ (4 * r + 2) : ℕ) := by
  sorry

/-- README 3.5(iv) ([GS] Theorem 5.1). For "the edges selected by the edge inputs in `{0, 1}`
form a spanning tree", at every `n ≥ 4r + 3`: `(2^(β+1))^(4r+2) > (2/3)√n`. -/
theorem cycle_lowerBound_spanningTree {X : Type*} [Nonempty X]
    {A : IdVerifier X Bool (List Bool)} {r n β : ℕ} (hA : A.HasRadius r)
    (hs : A.SoundOnCycles fun ⦃_⦄ I => (I.graph.deleteEdges {e | I.edgeInput e = false}).IsTree)
    (hc : A.CompleteOnCycles
      (fun ⦃_⦄ I => (I.graph.deleteEdges {e | I.edgeInput e = false}).IsTree) n β)
    (hn : 4 * r + 3 ≤ n) :
    (2 / 3 : ℝ) * Real.sqrt n < ((2 ^ (β + 1)) ^ (4 * r + 2) : ℕ) := by
  sorry

/-- README 3.6 ([GS] Theorem 6.1). Let `A` be a verifier of radius `r` with labels in
`List Bool` on the finite connected graphs with identifiers, sound for "the graph has an
automorphism other than the identity". Then for some `ε > 0` and infinitely many `n` some
instance with the property on `n` vertices has, in every labelling `A` accepts, a label longer than
`ε·n²`. -/
theorem symmetry_lowerBound {A : IdVerifier Unit Unit (List Bool)} {r : ℕ} (hA : A.HasRadius r)
    (hs : ∀ ⦃V : Type⦄ [Finite V] (I : IdInstance Unit Unit V), I.graph.Connected →
      (∀ σ : I.graph ≃g I.graph, ∀ v, σ v = v) → ∀ ℓ : V → List Bool, ∃ v, ¬ A I ℓ v) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ N : ℕ, ∃ n, N ≤ n ∧
      ∃ (V : Type) (_ : Finite V) (I : IdInstance Unit Unit V), Nat.card V = n ∧
        I.graph.Connected ∧ (∃ σ : I.graph ≃g I.graph, ∃ v, σ v ≠ v) ∧
        ∀ ℓ : V → List Bool, (∀ v, A I ℓ v) → ∃ v, ε * (n : ℝ) ^ 2 < (ℓ v).length := by
  sorry

/-! ## Layer 4: Schemes with a unique accepted labelling -/

/-- README 1.2. A port map with `k` ports on `V`: an involution `flip` of the darts
`V × {0, …, k - 1}`; a dart it fixes is a stub. The peer of `v` at port `i` is the vertex of
`flip (v, i)` and the back port is its port. -/
structure PortMap (k : ℕ) (V : Type*) where
  /-- The partner of a dart. -/
  flip : V × Fin k → V × Fin k
  /-- `flip` is an involution: the partner of the partner of a dart is the dart. -/
  involutive : Function.Involutive flip

/-- README 1.3. An environment over `Λ` with `k` ports: a label together with, at each port, a
label and a back port. -/
abbrev Env (k : ℕ) (Λ : Type*) : Type _ := Λ × (Fin k → Λ × Fin k)

/-- README 1.3. Environments are natural in the labels: apply `f` to every label. -/
def Env.map {k : ℕ} {Λ Λ' : Type*} (f : Λ → Λ') (e : Env k Λ) : Env k Λ' :=
  (f e.1, fun i => (f (e.2 i).1, (e.2 i).2))

namespace PortMap

variable {k : ℕ} {V : Type*} (G : PortMap k V)

/-- README 1.2. The underlying graph: distinct vertices are adjacent when a dart of one is
partnered with a dart of the other; walks, connectivity and the hop distance of the map are those
of this graph. -/
def graph : SimpleGraph V :=
  SimpleGraph.fromRel fun u w => ∃ i, (G.flip (u, i)).1 = w

/-- README 1.3. The environment of the labelling `ℓ` at `v`: `ℓ v` together with, at each port
`i`, the label of the peer at `i` and the back port at `i`. -/
def env {Λ : Type*} (ℓ : V → Λ) (v : V) : Env k Λ :=
  (ℓ v, fun i => (ℓ (G.flip (v, i)).1, (G.flip (v, i)).2))

/-- README 1.2. `p : V → I` is a partition into connected blocks: every block `p⁻¹(i)` induces a
connected map, that is, a preconnected induced subgraph of the underlying graph. -/
def IsConnectedPartition {I : Type*} (p : V → I) : Prop :=
  ∀ i, (G.graph.induce {v | p v = i}).Preconnected

end PortMap

/-- README 4.3. The parent test at an environment of parent labels `(δ, π) ∈ ℕ × [k]` and a root
bit `ρ`: (P1) `δ ≤ δ_i + 1` at every port `i`; (P2) if `ρ = 1`, then `δ = 0` and `π = 0`; (P3) if
`ρ = 0`, then `δ = δ_π + 1` and `π ≤ i` for every `i` with `δ = δ_i + 1`. -/
def ParentTest {k : ℕ} [NeZero k] (e : Env k (ℕ × Fin k)) (ρ : Bool) : Prop :=
  (∀ i, e.1.1 ≤ (e.2 i).1.1 + 1) ∧
  (ρ = true → e.1.1 = 0 ∧ e.1.2 = 0) ∧
  (ρ = false → e.1.1 = (e.2 e.1.2).1.1 + 1 ∧ ∀ i, e.1.1 = (e.2 i).1.1 + 1 → e.1.2 ≤ i)

section ParentLabels

variable {k : ℕ} [NeZero k] {V : Type*}

/-- README 4.3(b). In a labelling that passes the parent test at every vertex, the depth of `v` is
the hop distance from `v` to the set of roots; no finiteness or connectivity is assumed. -/
theorem parentTest_depth (G : PortMap k V) (ρ : V → Bool) {ℓ : V → ℕ × Fin k}
    (h : ∀ v, ParentTest (G.env ℓ v) (ρ v)) (v : V) :
    ((ℓ v).1 : ℕ∞) = ⨅ (u : V) (_ : ρ u = true), G.graph.edist v u := by
  sorry

/-- README 4.3(b). At most one labelling passes the parent test at every vertex, on any vertex
set and for any set of roots. -/
theorem parentTest_unique (G : PortMap k V) (ρ : V → Bool) {ℓ ℓ' : V → ℕ × Fin k}
    (h : ∀ v, ParentTest (G.env ℓ v) (ρ v)) (h' : ∀ v, ParentTest (G.env ℓ' v) (ρ v)) :
    ℓ = ℓ' := by
  sorry

/-- README 4.3(c). A labelling passing the parent test at every vertex exists exactly when every
vertex is joined to a root by a walk. -/
theorem exists_parentTest_iff (G : PortMap k V) (ρ : V → Bool) :
    (∃ ℓ : V → ℕ × Fin k, ∀ v, ParentTest (G.env ℓ v) (ρ v)) ↔
      ∀ v, ∃ u, ρ u = true ∧ G.graph.Reachable v u := by
  sorry

end ParentLabels

/-- README 4.5. A row: a parent label, a subtree total `σ` and a further entry `τ`. -/
abbrev Row (k : ℕ) (A : Type*) : Type _ := (ℕ × Fin k) × A × A

section Rows

variable {k : ℕ} {A : Type*}

/-- README 4.5. In an environment of rows, the peer at port `i` sends here when its depth is not
`0` and its port entry is the back port at `i`. -/
def Sends (e : Env k (Row k A)) (i : Fin k) : Prop :=
  (e.2 i).1.1.1 ≠ 0 ∧ (e.2 i).1.1.2 = (e.2 i).2

/-- README 4.5. `read_i`: the `σ` of the peer at `i` if it sends here, `0` otherwise. -/
def read [AddCommMonoid A] (e : Env k (Row k A)) (i : Fin k) : A :=
  if Sends e i then (e.2 i).1.2.1 else 0

/-- README 4.5. The row check at a root bit `ρ` and a weight `w`: the parent test on the parent
labels, and `σ = w + Σ_i read_i`. -/
def RowCheck [NeZero k] [AddCommMonoid A] (e : Env k (Row k A)) (ρ : Bool) (w : A) : Prop :=
  ParentTest (e.map Prod.fst) ρ ∧ e.1.2.1 = w + ∑ i, read e i

/-- README 4.5. The sum check: the row check, `τ = σ` if the root bit is `1`, and `τ` equal to the
`τ` of every peer. -/
def SumCheck [NeZero k] [AddCommMonoid A] (e : Env k (Row k A)) (ρ : Bool) (w : A) : Prop :=
  RowCheck e ρ w ∧ (ρ = true → e.1.2.2 = e.1.2.1) ∧ ∀ i, (e.2 i).1.2.2 = e.1.2.2

/-- README 4.5. The name check, for `A = ℕ` and the weight `1`: the row check, `τ = 0` if the root
bit is `1`, and at every port `i` whose peer sends here, the peer's `τ` is
`τ + 1 + Σ_(j<i) read_j`. -/
def NameCheck [NeZero k] (e : Env k (Row k ℕ)) (ρ : Bool) : Prop :=
  RowCheck e ρ 1 ∧ (ρ = true → e.1.2.2 = 0) ∧
    ∀ i, Sends e i → (e.2 i).1.2.2 = e.1.2.2 + 1 + ∑ j ∈ univ.filter (· < i), read e j

end Rows

section SumAndNames

variable {k : ℕ} [NeZero k] {V : Type*} [Fintype V]

/-- README 4.5(a). On a finite port map with exactly one root, a labelling that passes the sum
check with weights `w` in a commutative monoid at every vertex forces the map to be connected and
gives every vertex the total weight. -/
theorem sumCheck_sound {A : Type*} [AddCommMonoid A] (G : PortMap k V) (ρ : V → Bool)
    (w : V → A) (hρ : ∃! r, ρ r = true) {c : V → Row k A}
    (hc : ∀ v, SumCheck (G.env c v) (ρ v) (w v)) :
    G.graph.Preconnected ∧ ∀ v, (c v).2.2 = ∑ u, w u := by
  sorry

/-- README 4.5(a). On a finite connected port map with exactly one root, exactly one labelling
passes the sum check at every vertex, for weights in any commutative monoid. -/
theorem existsUnique_sumCheck {A : Type*} [AddCommMonoid A] (G : PortMap k V) (ρ : V → Bool)
    (w : V → A) (hG : G.graph.Preconnected) (hρ : ∃! r, ρ r = true) :
    ∃! c : V → Row k A, ∀ v, SumCheck (G.env c v) (ρ v) (w v) := by
  sorry

/-- README 4.5(b). On a finite port map with exactly one root, a labelling that passes the name
check at every vertex forces the map to be connected, and its `τ` is a bijection from `V` onto
`{0, …, #V - 1}`. -/
theorem nameCheck_sound (G : PortMap k V) (ρ : V → Bool) (hρ : ∃! r, ρ r = true)
    {c : V → Row k ℕ} (hc : ∀ v, NameCheck (G.env c v) (ρ v)) :
    G.graph.Preconnected ∧ Function.Injective (fun v => (c v).2.2) ∧
      ∀ v, (c v).2.2 < Fintype.card V := by
  sorry

/-- README 4.5(b). On a finite connected port map with exactly one root, exactly one labelling
passes the name check at every vertex. -/
theorem existsUnique_nameCheck (G : PortMap k V) (ρ : V → Bool) (hG : G.graph.Preconnected)
    (hρ : ∃! r, ρ r = true) :
    ∃! c : V → Row k ℕ, ∀ v, NameCheck (G.env c v) (ρ v) := by
  sorry

end SumAndNames

/-- README 4.6. A sum scheme for `(M, W)` on port maps with `k` ports, with values in a
commutative monoid `A`: labels, a test on (environment, root bit, weight) and a total of each
label, such that (U) on every finite connected map with at most `M` vertices, exactly one root and
weights in `W`, exactly one labelling passes, and (S) on every finite map with exactly one root,
every labelling that passes with any weights has at every vertex the total of all the weights. -/
structure SumScheme (k : ℕ) (A : Type*) [AddCommMonoid A] (M : ℕ∞) (W : Set A) where
  /-- The labels, in a type of any universe. -/
  Label : Type*
  /-- The test, on an environment, a root bit and a weight. -/
  test : Env k Label → Bool → A → Prop
  /-- The total of a label. -/
  total : Label → A
  /-- (U): on every finite connected map with at most `M` vertices, exactly one root and weights
  in `W`, exactly one labelling passes the test at every vertex. -/
  unique : ∀ (V : Type) [Fintype V] (G : PortMap k V) (ρ : V → Bool) (w : V → A),
    G.graph.Preconnected → (Fintype.card V : ℕ∞) ≤ M → (∃! r, ρ r = true) → (∀ v, w v ∈ W) →
      ∃! a : V → Label, ∀ v, test (G.env a v) (ρ v) (w v)
  /-- (S): on every finite map with exactly one root, every labelling that passes the test at
  every vertex, with any weights, has at every vertex the total of all the weights. -/
  sound : ∀ (V : Type) [Fintype V] (G : PortMap k V) (ρ : V → Bool) (w : V → A),
    (∃! r, ρ r = true) → ∀ a : V → Label, (∀ v, test (G.env a v) (ρ v) (w v)) →
      ∀ v, total (a v) = ∑ u, w u

/-- README 4.7. The masked environment, read from an environment of pairs (block name, label): each
peer in another block is replaced by the vertex itself at the same port. -/
def maskEnv {k : ℕ} {I Λ : Type*} [DecidableEq I] (e : Env k (I × Λ)) : Env k Λ :=
  (e.1.2, fun i => if (e.2 i).1.1 = e.1.1 then ((e.2 i).1.2, (e.2 i).2) else (e.1.2, i))

/-- README 4.8. A system with headers in `H` and statistics in `St`: weights `ω(e, s)` for
environments `e` of pairs (block name, header) and statistics `s`, and a check `χ(i, h, z)`. -/
structure BlockSystem (k : ℕ) (I H St A : Type*) where
  /-- The weights. -/
  weight : Env k (I × H) → St → A
  /-- The check of a block name, a header and the block totals. -/
  check : I → H → (St → A) → Prop

namespace BlockSystem

variable {k : ℕ} {I H St A : Type*} [DecidableEq I] [AddCommMonoid A]

/-- README 4.8. A solution: `Hd : I → H` with `χ(i, Hd(i), z_i)` for every `i`, present or not,
where `z_i(s)` is the sum over the block `p⁻¹(i)` of the weights at the environments of
`(p, Hd ∘ p)`. -/
def IsSolution {V : Type*} [Fintype V] (𝒮 : BlockSystem k I H St A) (G : PortMap k V)
    (p : V → I) (Hd : I → H) : Prop :=
  ∀ i, 𝒮.check i (Hd i) fun s =>
    ∑ v ∈ univ.filter (fun v => p v = i), 𝒮.weight (G.env (fun u => (p u, Hd (p u))) v) s

/-- README 4.8. The compiled test at an environment of triples (name, block name, label), a label
being a header and a label of the sum scheme `S` for each statistic: every peer with the same block
name has the same header; for every statistic `s`, the test of `S` on the masked environment of the
`s`-th labels, with root bit `[name = block name]` and the weight `ω` at the environment of
(block name, header); and `χ` at the block name, the header and the totals. -/
def Test {M : ℕ∞} {W : Set A} (𝒮 : BlockSystem k I H St A) (S : SumScheme k A M W)
    (e : Env k (I × I × H × (St → S.Label))) : Prop :=
  (∀ i, (e.2 i).1.2.1 = e.1.2.1 → (e.2 i).1.2.2.1 = e.1.2.2.1) ∧
  (∀ s, S.test (maskEnv (e.map fun t => (t.2.1, t.2.2.2 s))) (decide (e.1.1 = e.1.2.1))
    (𝒮.weight (e.map fun t => (t.2.1, t.2.2.1)) s)) ∧
  𝒮.check e.1.2.1 e.1.2.2.1 fun s => S.total (e.1.2.2.2 s)

end BlockSystem

section Blocks

variable {k : ℕ} [NeZero k] {V : Type} [Fintype V] {I A : Type*} [DecidableEq I]
  [AddCommMonoid A] {M : ℕ∞} {W : Set A}

/-- README 4.8(a). Block sums: for a finite port map partitioned into connected blocks led by
injective names and a sum scheme for `(M, W)` with `#V ≤ M`, exactly one labelling passes the test
of the scheme on the masked environments, with root bit `[n(v) = p(v)]` and weights in `W`. -/
theorem existsUnique_blockSum (G : PortMap k V) {n p : V → I} (hn : Function.Injective n)
    (hp : G.IsConnectedPartition p) (hled : ∀ v, ∃ u, p u = p v ∧ n u = p v)
    (S : SumScheme k A M W) (hM : (Fintype.card V : ℕ∞) ≤ M) (w : V → A) (hw : ∀ v, w v ∈ W) :
    ∃! a : V → S.Label,
      ∀ v, S.test (maskEnv (G.env (fun u => (p u, a u)) v)) (decide (n v = p v)) (w v) := by
  sorry

/-- README 4.8(a). In every labelling that passes these tests, with any weights, the total at `v`
is the sum of the weights over the block of `v`. -/
theorem blockSum_total (G : PortMap k V) {n p : V → I} (hn : Function.Injective n)
    (hled : ∀ v, ∃ u, p u = p v ∧ n u = p v) (S : SumScheme k A M W) (w : V → A)
    {a : V → S.Label}
    (ha : ∀ v, S.test (maskEnv (G.env (fun u => (p u, a u)) v)) (decide (n v = p v)) (w v))
    (v : V) : S.total (a v) = ∑ u ∈ univ.filter (fun u => p u = p v), w u := by
  sorry

/-- README 4.8. If the system has a solution, the headers of every labelling that passes the
compiled test at every vertex are `Hd ∘ p` for some solution `Hd`. -/
theorem BlockSystem.headers_of_test {H St : Type*} (G : PortMap k V) {n p : V → I}
    (hn : Function.Injective n) (hp : G.IsConnectedPartition p)
    (hled : ∀ v, ∃ u, p u = p v ∧ n u = p v) (S : SumScheme k A M W)
    (𝒮 : BlockSystem k I H St A) (hsol : ∃ Hd, 𝒮.IsSolution G p Hd)
    {L : V → H × (St → S.Label)} (hL : ∀ v, 𝒮.Test S (G.env (fun u => (n u, p u, L u)) v)) :
    ∃ Hd, 𝒮.IsSolution G p Hd ∧ ∀ v, (L v).1 = Hd (p v) := by
  sorry

/-- README 4.8. If the system has exactly one solution, with weights in `W` and `#V ≤ M`, exactly
one labelling passes the compiled test at every vertex. -/
theorem BlockSystem.existsUnique_test {H St : Type*} (G : PortMap k V) {n p : V → I}
    (hn : Function.Injective n) (hp : G.IsConnectedPartition p)
    (hled : ∀ v, ∃ u, p u = p v ∧ n u = p v) (S : SumScheme k A M W)
    (hM : (Fintype.card V : ℕ∞) ≤ M) (𝒮 : BlockSystem k I H St A)
    (hω : ∀ e s, 𝒮.weight e s ∈ W) (hsol : ∃! Hd, 𝒮.IsSolution G p Hd) :
    ∃! L : V → H × (St → S.Label), ∀ v, 𝒮.Test S (G.env (fun u => (n u, p u, L u)) v) := by
  sorry

end Blocks

end TauCetiRoadmap.LocalCertificationOfGraphProperties
