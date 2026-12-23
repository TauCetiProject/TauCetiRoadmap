module

public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Ring.Rat
public import Mathlib.Data.Fintype.Prod

/-!
# No patch rule by diagonalization, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the few definitions they need. Tau
Ceti has none of these objects, so nothing is imported from it.

Stated here, on port maps with four darts at each vertex:

* names and sums (README 2.2 and 2.3): for all `M` and `B` a sum scheme for `(M, B)` with at most
  `(M + B + 2) ^ 7` letters (`exists_sumScheme`), and for every `M` a name scheme for `M` with at
  most `(M + 2) ^ 5` letters (`exists_nameScheme`); together they are the class (NS) (README 2.4);
* panel certificates (README 3.4): for every `M` and every `b ≥ 1` a panel certificate for `M` and
  `b` with at most `(M + b + 2) ^ 126` letters (`exists_panelCertificate`), the class (PC);
* iteration (README 4.4): `4096 b` merging steps from injective names give a cut of shrink `a` and
  block size `K` whenever `2 a ≤ Q`, `4 Q ≤ 2 ^ b` and `1025 ^ (4096 b) · (4 Q + 1) ≤ K`
  (`PortMap.isCut_of_mergingSteps`);
* the deterministic merging rule (README 5.3(a)): for every number `C` of trials exactly one map
  follows the rule, and it is a merging step with constant `C`
  (`PortMap.existsUnique_followsRule`);
* the certified separator (README 7.3): under the same hypotheses on `(a, Q, b, K)`, a separator
  scheme for `(M, a, K)` with at most `(M + 2) ^ (t + 1 + 93248 t)` letters, `t = 4096 b`
  (`exists_separatorScheme`); and the class (CS) with the constants of README 7.4: a separator
  scheme for `(M, a, 1025 ^ (32768 a) · (8 a + 1))` with at most `(M + 2) ^ (3055583232 a + 1)`
  letters (`exists_separatorScheme_shrink`).

Every headline theorem of the README is statable at the pins. A roadmap file imports no other, so
port maps, connectedness, environments, flows, areas, disks, panels, partitions into connected
blocks, sparseness up to `k` and cuts are restated here as NoPatchRuleByDiagonalization §§2.1 and
2.3 and PlanarPricesInPositiveCharacteristic §2.2 define them, and the four kinds of scheme with the
clauses of PlanarPricesInPositiveCharacteristic §2.2(c)–(e). The classes (NS), (PC) and (CS) are
statements of PlanarPricesInPositiveCharacteristic §2.2(c)–(e), which owns them: the existence of
the structures `NameScheme`, `SumScheme` and `PanelCertificate`, and of `SeparatorScheme` within a
bound `(M + 2) ^ e`; the theorems above give them and are stated in their place. The rule of
README 5.3(b), at `1024` trials, is the instance `C = 1024` of `PortMap.existsUnique_followsRule`.
The other targets of the README (the recursions of Layer 1, the rows and checks of 2.1, the panel
criterion and the data of radius one of 3.1–3.3, the multigraph of a port map 4.1, loads and
progress 4.2–4.3, quantiles and picks 5.1–5.2, block systems of Layer 6, the round system and the
certified round 7.1–7.2) and the Checks stay in the README.
-/

@[expose] public section

noncomputable section

open Classical

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII

/-! ## Conventions: port maps, tests, panels and cuts -/

/-- A port map on `V` (README, Conventions): an involution `partner`, the flip, of the darts
`V × {0, 1, 2, 3}`, `(v, p)` being the dart at the port `p` of `v`; a dart it fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  /-- The partner of the partner of a dart is the dart. -/
  involutive : Function.Involutive partner

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p₁, …, p_m) = Σ_{i < j} wedge(pᵢ, pⱼ)`, twice the signed area of the closed polygon with
these edge vectors when they sum to `0` (NoPatchRuleByDiagonalization, Conventions). -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set: the sum over the
vertices of the areas of the four values read in port order. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- Connectedness: any two vertices are joined by a chain of vertices, each holding a dart whose
partner lies at the next; the map on the empty set is connected. -/
def Connected : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a c => ∃ i, (G.partner (a, i)).1 = c) v v'

/-- The environment at `v` of a labelling `c` (PlanarPricesInPositiveCharacteristic §2.2): `c v`
together with, at each port `i`, the label of the peer at `i` (the vertex of the partner of
`(v, i)`) and the port of the partner of `(v, i)`. A stub makes `v` its own peer. -/
def env {Λ : Type*} (c : V → Λ) (v : V) : Λ × (Fin 4 → Λ × Fin 4) :=
  (c v, fun i => (c (G.partner (v, i)).1, (G.partner (v, i)).2))

/-- A flow exposed on a list `b` of darts with values in `ℚ²` (NoPatchRuleByDiagonalization §2.1):
the four values at every vertex sum to `0`, and `u(d') = -u(d)` for every dart `d` not in `b`
with partner `d'`. -/
def IsFlow (b : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ b → u (G.partner d) = -u d

/-- `G` is a disk along `b`: every flow exposed on `b` has total area the area of its list of
values along `b`. -/
def IsDisk [Fintype V] (b : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow b u → totalArea u = area (b.map u)

/-- A panel with `b` terminals (NoPatchRuleByDiagonalization §2.1): `G` is connected, each
`i < b` is the terminal of exactly one vertex `r i`, the dart `(r i, 0)` is a stub, and `G` is a
disk along `(r 0, 0), …, (r (b - 1), 0)`. -/
def IsPanel [Fintype V] {b : ℕ} (term : V → Option (Fin b)) : Prop :=
  G.Connected ∧ ∃ r : Fin b → V, (∀ i v, term v = some i ↔ v = r i) ∧
    (∀ i, G.partner (r i, 0) = (r i, 0)) ∧ G.IsDisk (List.ofFn fun i => (r i, 0))

/-- `p : V → I` is a partition into connected blocks: every fibre induces a connected map, that is,
any two vertices of a block are joined by a chain inside the block, each vertex holding a dart
whose partner lies at the next. Empty blocks are allowed. -/
def IsConnectedPartition {I : Type*} (p : V → I) : Prop :=
  ∀ v w, p v = p w →
    Relation.ReflTransGen (fun x y => p x = p v ∧ p y = p v ∧ ∃ i, (G.partner (x, i)).1 = y) v w

/-- `G` is sparse up to `k` (PlanarPricesInPositiveCharacteristic §2.2, written `k`-sparse in the
README): every partition into connected blocks has at most `200 (#s + k)` arcs on every finite set
`s` of blocks, an arc being an ordered pair of distinct blocks of `s` with a dart in the first
whose partner lies in the second. The labels range over every type `I`, where the README takes `I`
finite; for a finite `V` the two agree, since passing to the finite set of the values of `p` and
the members of `s` keeps the blocks, `s` and the arcs. -/
def SparseUpTo (k : ℕ) : Prop :=
  ∀ (I : Type) (p : V → I), G.IsConnectedPartition p → ∀ s : Finset I,
    ((s ×ˢ s).filter fun z => z.1 ≠ z.2 ∧
        ∃ d : V × Fin 4, p d.1 = z.1 ∧ p (G.partner d).1 = z.2).card ≤ 200 * (s.card + k)

/-- A cut of shrink `a` and block size `K` for the names `ν` (NoPatchRuleByDiagonalization §2.3):
the keys `κ` are a partition into connected blocks, every block contains a vertex whose name is its
key, every block has at most `K` vertices, and `a · c(κ) ≤ #V + K k` whenever `G` is sparse up to
`k`, `c(κ)` being the number of darts whose partner lies in another block. -/
def IsCut [Fintype V] {I : Type*} (a K : ℕ) (ν κ : V → I) : Prop :=
  G.IsConnectedPartition κ ∧ (∀ v, ∃ w, κ w = κ v ∧ ν w = κ v) ∧
    (∀ v, (Finset.univ.filter fun w => κ w = κ v).card ≤ K) ∧
    ∀ k, G.SparseUpTo k →
      a * (Finset.univ.filter fun d : V × Fin 4 => κ (G.partner d).1 ≠ κ d.1).card ≤
        Fintype.card V + K * k

end PortMap

/-! ## Conventions: the four kinds of scheme -/

/-- A name scheme for `M` (PlanarPricesInPositiveCharacteristic §2.2(c)): an alphabet of at most
`(M + 2) ^ 10` letters, a test on environments together with a root bit, and a name in
`{0, …, M - 1}` of every letter, such that on a connected map with at most `M` vertices and exactly
one root exactly one labelling passes; on a map with exactly one root a passing labelling exists
only if the map is connected with at most `M` vertices, and then its names are distinct; and no
labelling passes on a nonempty map without a root. -/
structure NameScheme (M : ℕ) where
  /-- The letters. -/
  Letter : Type
  [fintype : Fintype Letter]
  card_le : Fintype.card Letter ≤ (M + 2) ^ 10
  /-- The test, on an environment and a root bit. -/
  test : Letter × (Fin 4 → Letter × Fin 4) → Bool → Prop
  /-- The name of a letter. -/
  name : Letter → Fin M
  valid : ∀ (V : Type) [Fintype V] (G : PortMap V) (ρ : V → Bool), G.Connected →
    Fintype.card V ≤ M → (∃! r, ρ r = true) → ∃! c : V → Letter, ∀ v, test (G.env c v) (ρ v)
  sound : ∀ (V : Type) [Fintype V] (G : PortMap V) (ρ : V → Bool), (∃! r, ρ r = true) →
    ∀ c : V → Letter, (∀ v, test (G.env c v) (ρ v)) →
      G.Connected ∧ Fintype.card V ≤ M ∧ Function.Injective fun v => name (c v)
  rooted : ∀ (V : Type) [Fintype V] (G : PortMap V) (ρ : V → Bool), Nonempty V →
    (∀ v, ρ v = false) → ∀ c : V → Letter, ¬ ∀ v, test (G.env c v) (ρ v)

attribute [instance] NameScheme.fintype

/-- A sum scheme for `(M, B)` (PlanarPricesInPositiveCharacteristic §2.2(c)): an alphabet of at
most `(M + B + 2) ^ 10` letters, a test on environments together with a root bit and a weight in
`ℕ`, and a total in `ℕ` of every letter, such that on a connected map with at most `M` vertices,
exactly one root and weights in `{0, …, B}` exactly one labelling passes, and on a map with exactly
one root every passing labelling has at every vertex the total of all the weights. -/
structure SumScheme (M B : ℕ) where
  /-- The letters. -/
  Letter : Type
  [fintype : Fintype Letter]
  card_le : Fintype.card Letter ≤ (M + B + 2) ^ 10
  /-- The test, on an environment, a root bit and a weight. -/
  test : Letter × (Fin 4 → Letter × Fin 4) → Bool → ℕ → Prop
  /-- The total of a letter. -/
  total : Letter → ℕ
  valid : ∀ (V : Type) [Fintype V] (G : PortMap V) (ρ : V → Bool) (w : V → ℕ), G.Connected →
    Fintype.card V ≤ M → (∃! r, ρ r = true) → (∀ v, w v ≤ B) →
      ∃! c : V → Letter, ∀ v, test (G.env c v) (ρ v) (w v)
  sound : ∀ (V : Type) [Fintype V] (G : PortMap V) (ρ : V → Bool) (w : V → ℕ),
    (∃! r, ρ r = true) → ∀ c : V → Letter, (∀ v, test (G.env c v) (ρ v) (w v)) →
      ∀ v, total (c v) = ∑ u, w u

attribute [instance] SumScheme.fintype

/-- A panel certificate for `M` and `b` (PlanarPricesInPositiveCharacteristic §2.2(d)): an
alphabet of at most `(M + b + 2) ^ 1000` letters, a test on environments of pairs (terminal mark
or none, letter) and a name in `{0, …, M - 1}` of every letter, such that on a panel with `b`
terminals and at most `M` vertices exactly one labelling passes; on a map in which exactly one
vertex carries the terminal `0`, a passing labelling exists only if the map is a panel with at
most `M` vertices, and then its names are distinct; and no labelling passes on a nonempty map in
which no vertex carries the terminal `0`. -/
structure PanelCertificate (M b : ℕ) where
  /-- The letters. -/
  Letter : Type
  [fintype : Fintype Letter]
  card_le : Fintype.card Letter ≤ (M + b + 2) ^ 1000
  /-- The test. -/
  test : (Option (Fin b) × Letter) × (Fin 4 → (Option (Fin b) × Letter) × Fin 4) → Prop
  /-- The name of a letter. -/
  name : Letter → Fin M
  valid : ∀ (V : Type) [Fintype V] (G : PortMap V) (term : V → Option (Fin b)),
    G.IsPanel term → Fintype.card V ≤ M →
      ∃! c : V → Letter, ∀ v, test (G.env (fun u => (term u, c u)) v)
  sound : ∀ (V : Type) [Fintype V] (G : PortMap V) (term : V → Option (Fin b)),
    (∃! v, (term v).map Fin.val = some 0) → ∀ c : V → Letter,
      (∀ v, test (G.env (fun u => (term u, c u)) v)) →
        G.IsPanel term ∧ Fintype.card V ≤ M ∧ Function.Injective fun v => name (c v)
  rooted : ∀ (V : Type) [Fintype V] (G : PortMap V) (term : V → Option (Fin b)), Nonempty V →
    (∀ v, (term v).map Fin.val ≠ some 0) → ∀ c : V → Letter,
      ¬ ∀ v, test (G.env (fun u => (term u, c u)) v)

attribute [instance] PanelCertificate.fintype

/-- A separator scheme for `(M, a, K)` (PlanarPricesInPositiveCharacteristic §2.2(e),
NoPatchRuleByDiagonalization §2.3): an alphabet, a test on environments of pairs (name in
`{0, …, M - 1}`, letter) and a key in `{0, …, M - 1}` of every letter, such that on every finite map
with distinct names exactly one labelling passes, and the keys of every passing labelling form a cut
of shrink `a` and block size `K` for the names. -/
structure SeparatorScheme (M a K : ℕ) where
  /-- The letters. -/
  Letter : Type
  [fintype : Fintype Letter]
  /-- The test. -/
  test : (Fin M × Letter) × (Fin 4 → (Fin M × Letter) × Fin 4) → Prop
  /-- The key of a letter. -/
  key : Letter → Fin M
  valid : ∀ (V : Type) [Fintype V] (G : PortMap V) (ν : V → Fin M), Function.Injective ν →
    ∃! c : V → Letter, ∀ v, test (G.env (fun u => (ν u, c u)) v)
  cut : ∀ (V : Type) [Fintype V] (G : PortMap V) (ν : V → Fin M), Function.Injective ν →
    ∀ c : V → Letter, (∀ v, test (G.env (fun u => (ν u, c u)) v)) →
      G.IsCut a K ν fun v => key (c v)

attribute [instance] SeparatorScheme.fintype

/-! ## Layer 2: Schemes of names and sums -/

/-- README 2.2: for all `M, B ∈ ℕ` there is a sum scheme for `(M, B)` with at most
`(M + B + 2) ^ 7` letters (the rows for `(M, MB, MB + 1)` with the sum check, `4M(MB + 1)²`
letters). -/
theorem exists_sumScheme (M B : ℕ) :
    ∃ S : SumScheme M B, Fintype.card S.Letter ≤ (M + B + 2) ^ 7 := by
  sorry

/-- README 2.3: for every `M ∈ ℕ` there is a name scheme for `M` with at most `(M + 2) ^ 5` letters
(the rows for `(M, M, M)` with the name check, `4M²(M + 1)` letters). -/
theorem exists_nameScheme (M : ℕ) :
    ∃ N : NameScheme M, Fintype.card N.Letter ≤ (M + 2) ^ 5 := by
  sorry

/-! ## Layer 3: Panels at radius one -/

/-- README 3.4: for every `M ∈ ℕ` and every `b ≥ 1` there is a panel certificate for `M` and `b`
with at most `(M + b + 2) ^ 126` letters, built from a name scheme for `M`, the run labels of the
face permutation and two sums of a sum scheme for `(M, 5)`. -/
theorem exists_panelCertificate (M : ℕ) {b : ℕ} (hb : 1 ≤ b) :
    ∃ P : PanelCertificate M b, Fintype.card P.Letter ≤ (M + b + 2) ^ 126 := by
  sorry

/-! ## Layer 4: Merging steps -/

/-- The volume `vol(i) = #p⁻¹(i)` of the block `i` of `p` (README 4.2). -/
def vol {V : Type*} [Fintype V] {I : Type*} (p : V → I) (i : I) : ℕ :=
  (Finset.univ.filter fun v => p v = i).card

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- `wt(i, j)` (README 4.2): the number of darts whose vertex lies in the block `i` of `p` and
whose partner's vertex lies in the block `j`, for `i ≠ j`; it is `0` for `i = j`. -/
def wt [Fintype V] {I : Type*} (p : V → I) (i j : I) : ℕ :=
  (Finset.univ.filter fun d : V × Fin 4 => p d.1 = i ∧ p (G.partner d).1 = j ∧ i ≠ j).card

/-- `degree(i) = Σ_j wt(i, j)`, the number of darts leaving the block `i` (README 4.2). -/
def degree [Fintype V] {I : Type*} [Fintype I] (p : V → I) (i : I) : ℕ :=
  ∑ j, G.wt p i j

/-- The load `load(i) = Q · degree(i) + vol(i)` of the block `i` (README 4.2). -/
def load [Fintype V] {I : Type*} [Fintype I] (Q : ℕ) (p : V → I) (i : I) : ℕ :=
  Q * G.degree p i + vol p i

/-- A merging step with constant `C` for `(G, p, Q)` (README 4.2): `f ∘ f = f`,
`load(i) < C Q wt(i, f i)` whenever `f i ≠ i`, and `C Q wt(i, j) ≤ load(i)` whenever `i` and `j`
are fixed by `f`. A merging step of the library is the case `C = 1024`. -/
def IsMergingStep [Fintype V] {I : Type*} [Fintype I] (C Q : ℕ) (p : V → I) (f : I → I) : Prop :=
  (∀ i, f (f i) = f i) ∧ (∀ i, f i ≠ i → G.load Q p i < C * Q * G.wt p i (f i)) ∧
    ∀ i j, f i = i → f j = j → C * Q * G.wt p i j ≤ G.load Q p i

/-- README 4.4, iteration: let `n : V → I` be injective and `a, b, Q, K ∈ ℕ` with `2 a ≤ Q`,
`4 Q ≤ 2 ^ b` and `1025 ^ (4096 b) · (4 Q + 1) ≤ K`. If `p 0 = n` and, for `t < 4096 b`,
`p (t + 1) = f t ∘ p t` with `f t` a merging step with constant `1024` for `(G, p t, Q)`, then
`p (4096 b)` is a cut of shrink `a` and block size `K` for the names `n`. -/
theorem isCut_of_mergingSteps [Fintype V] {I : Type*} [Fintype I] (n : V → I)
    (hn : Function.Injective n) {a b Q K : ℕ} (haQ : 2 * a ≤ Q) (hQb : 4 * Q ≤ 2 ^ b)
    (hK : 1025 ^ (4096 * b) * (4 * Q + 1) ≤ K) (p : ℕ → V → I) (f : ℕ → I → I) (h₀ : p 0 = n)
    (hstep : ∀ t < 4096 * b, G.IsMergingStep 1024 Q (p t) (f t) ∧ p (t + 1) = f t ∘ p t) :
    G.IsCut a K n (p (4096 * b)) := by
  sorry

end PortMap

/-! ## Layer 5: A deterministic merging rule -/

/-- `below(x) = Σ_{j < x} w(j)` for a weight vector `w` on `{0, …, M - 1}` (README 5.1). -/
def below {M : ℕ} (w : Fin M → ℕ) (x : Fin M) : ℕ :=
  ∑ j ∈ Finset.univ.filter (· < x), w j

/-- The condition `Hit_C(i, k, d, x, β, μ)` (README 5.1): `x = i` if `d = 0`, and
`C β ≤ k d < C (β + μ)` if `d ≠ 0`. With `β = below(x)`, `μ = w(x)` and `d` the total of `w`,
exactly one `x` satisfies it, the `k`-th of the `C` quantiles of `w` with fallback `i`. -/
def Hit (C : ℕ) {M : ℕ} (i : Fin M) (k d : ℕ) (x : Fin M) (β μ : ℕ) : Prop :=
  (d = 0 → x = i) ∧ (d ≠ 0 → C * β ≤ k * d ∧ k * d < C * (β + μ))

/-- `x` is picked from `q` for the predicate `P` on trials, with fallback `i` (README 5.2): either
no trial satisfies `P` and `x = i`, or `x = q k` for the least trial `k` satisfying `P`. -/
def Picked {M C : ℕ} (i : Fin M) (q : Fin C → Fin M) (P : Fin C → Prop) (x : Fin M) : Prop :=
  ((∀ k, ¬ P k) ∧ x = i) ∨ ∃ k, P k ∧ (∀ k', k' < k → ¬ P k') ∧ x = q k

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- `j` precedes `i` (README 5.3): `load(j) > load(i)`, or the loads are equal and `j < i`. -/
def Precedes [Fintype V] {M : ℕ} (Q : ℕ) (p : V → Fin M) (j i : Fin M) : Prop :=
  G.load Q p i < G.load Q p j ∨ (G.load Q p j = G.load Q p i ∧ j < i)

/-- `f` follows the `C`-rule for `(G, p, Q)` (README 5.3): for every block `i`, with `q k` the
`k`-th quantile of `wt(i, ·)` with fallback `i` (the targets of `i`), `f i` is picked from `q` for
the predicate "the target `j` precedes `i`, `f j = j` and `load(i) < C Q wt(i, j)`". -/
def FollowsRule [Fintype V] {M : ℕ} (C Q : ℕ) (p : V → Fin M) (f : Fin M → Fin M) : Prop :=
  ∀ i, ∃ q : Fin C → Fin M,
    (∀ k : Fin C, Hit C i k (G.degree p i) (q k) (below (G.wt p i) (q k)) (G.wt p i (q k))) ∧
      Picked i q (fun k => G.Precedes Q p (q k) i ∧ f (q k) = q k ∧
        G.load Q p i < C * Q * G.wt p i (q k)) (f i)

/-- README 5.3(a): for every port map on a finite set, every `p : V → {0, …, M - 1}`, every
`Q ∈ ℕ` and every number `C ∈ ℕ` of trials, exactly one map `f` follows the `C`-rule, and it is a
merging step with constant `C` for `(G, p, Q)`. For `C = 0` there is no trial, every pick is the
fallback, and `f` is the identity. -/
theorem existsUnique_followsRule [Fintype V] {M : ℕ} (C Q : ℕ) (p : V → Fin M) :
    (∃! f : Fin M → Fin M, G.FollowsRule C Q p f) ∧
      ∀ f, G.FollowsRule C Q p f → G.IsMergingStep C Q p f := by
  sorry

end PortMap

/-! ## Layer 7: Certified separators -/

/-- README 7.3: let `a, b, Q, K ∈ ℕ` with `2 a ≤ Q`, `4 Q ≤ 2 ^ b` and
`1025 ^ (4096 b) · (4 Q + 1) ≤ K`, and `t = 4096 b`. For every `M` there is a separator scheme for
`(M, a, K)` with at most `(M + 2) ^ (t + 1 + 93248 t)` letters: the labels `(κ₀, …, κ_t;
c₀, …, c_(t-1))` of `t` certified rounds. -/
theorem exists_separatorScheme {a b Q K : ℕ} (haQ : 2 * a ≤ Q) (hQb : 4 * Q ≤ 2 ^ b)
    (hK : 1025 ^ (4096 * b) * (4 * Q + 1) ≤ K) (M : ℕ) :
    ∃ S : SeparatorScheme M a K,
      Fintype.card S.Letter ≤ (M + 2) ^ (4096 * b + 1 + 93248 * (4096 * b)) := by
  sorry

/-- README 7.4, the class (CS) with explicit constants: for every shrink `a` and every `M` there is
a separator scheme for `(M, a, K)` with `K = 1025 ^ (32768 a) · (8 a + 1)` and at most
`(M + 2) ^ (3055583232 a + 1)` letters (README 7.3 at `Q = 2 a` and `b = 8 a`). -/
theorem exists_separatorScheme_shrink (a M : ℕ) :
    ∃ S : SeparatorScheme M a (1025 ^ (32768 * a) * (8 * a + 1)),
      Fintype.card S.Letter ≤ (M + 2) ^ (3055583232 * a + 1) := by
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII
