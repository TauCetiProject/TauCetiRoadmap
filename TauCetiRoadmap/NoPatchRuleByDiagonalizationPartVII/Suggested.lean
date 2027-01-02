module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.Ring.Rat
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Fintype.Sigma

/-!
# No patch rule by diagonalization, part VII: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the simple definitions they need.
Tau Ceti has none of these objects, so nothing is imported from it.

Stated here:

* the unique-lift criterion: a projection of unweighted kits is a bijection of the configurations
  at `x` when every realised configuration below has exactly one lift realised by the same map
  (README 2.4, `UnweightedKit.Proj.existsUnique_config_map_eq`);
* refinements keep every weighted sum over families of configurations, so bundle values in either
  reading (README 3.1(a), `KitWithHeat.finsum_eq_of_refines`);
* the aggregate weight of a structural configuration of a deck is the closed partition function of
  any realisation of it (README 4.2(b), `Deck.aggregateWeight_eq_closedPartitionFunction`);
* the zipper: the balanced multisets of records of copies of connected windows are exactly the sums
  of whole copies whose port sockets are balanced (README 6.1 with 6.2(a), `Zipper.balanced_iff`);
* the factorisation over boundary messages of the closed partition function of a glued map of
  windows (README 7.2, `IsGluedMap.closedPartitionFunction_eq_sum_boundaries`), and along any
  partition of the vertices of a port map (README 7.4,
  `PortMap.closedPartitionFunction_eq_sum_blocks`);
* every structural configuration of a cut deck is a sum of descriptors in exactly one way
  (README 10.1(b) with 10.3, `CutDeck.existsUnique_sum_descriptors`);
* the expanded deck of a catalog satisfies the assembly condition (README 12.3,
  `CutDeck.Catalog.assemblyCondition`);
* the configurations of the expanded deck over a structural configuration correspond bijectively to
  the choices of one alternative for each part of an exhibit (README 13.1,
  `CutDeck.Catalog.bijOn_expansion`).

Every headline of the README is statable at the pins and is stated. A roadmap file imports no
other, so the objects of NoPatchRuleByDiagonalization §§2.1, 2.3, 3.2 and 3.3 that these statements
use (port maps, connectedness, flows, areas, disks, open lifts, panels, cuts, local rules, partition
functions, sockets, balance, realisation, the assembly condition and decks), the partitions into
connected blocks, arcs and sparseness of PlanarPricesInPositiveCharacteristic §2.2, and the windows,
substitution and glued maps of NoPatchRuleByDiagonalizationPartII §3.3 are restated here as those
sections define them. A window has the vertex set `Fin n` with `0 < n`; every notion here is carried
along bijections of vertex sets (README 0.2), so nothing is lost. The glued map of windows is given
by the predicate `IsGluedMap`, which determines it. Configurations are multisets with a property,
not a type, so the bijections of README 2.4 and 13.1 are stated as unique existence and as
`Set.BijOn`. The layouts of the descriptors are a datum, a layout choice (README 9.2), over which
exhibits, alternatives and catalogs are taken.

Not restated: the facts on multisets of values (README 0.1), renaming (README 0.2), the
configuration facts of README 1.1–1.3, the projection calculus of README 2.2–2.3, matching
patterns, recoding and trimming (README 3.2, 3.3), the full kit as a projection (README 4.1), the
regrouping of bundle values (README 4.3, a regrouping of a finite sum over the fibres of a
projection), transfer, socket counts and the realisation and balance criteria of glued windows
(README Layer 5), the realisation and distinctness of flattenings (README 6.2(b), (c)), the count of
boundaries (README 7.1), the aggregate weight over glued windows (README 7.3, which is 4.2(b)
followed by 7.2), observations and counts (README Layer 8), the bounds for descriptors (README 9.3),
gluing descriptors (README 10.2), the disc of an exhibit, the bound on ports and the factorised
weight (README 11.1–11.4), the claims (a)–(c) of README 12.3, the accounting of README 13.2 (the
additivity of README 8.1(c) with 7.3 on the glued new windows), and the Checks.
-/

@[expose] public section

noncomputable section

open Classical

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVII

/-! ## Layer 0: Port maps, sockets and windows -/

/-- A port map on `V` (README, Conventions; NoPatchRuleByDiagonalization Layer 2): an involution
`partner` of the darts `V × {0, 1, 2, 3}`, `(v, i)` being the dart at the port `i` of `v`; a dart
it fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  /-- The partner of the partner of a dart is the dart. -/
  involutive : Function.Involutive partner

namespace PortMap

variable {V : Type*}

/-- Connectedness: any two vertices are joined by a chain of vertices, each holding a dart whose
partner lies at the next; the map on the empty set is connected. -/
def Connected (G : PortMap V) : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a c => ∃ i, (G.partner (a, i)).1 = c) v v'

/-- A flow exposed on the list `l` of darts with values in `ℚ²` (NoPatchRuleByDiagonalization
§2.1): the four values at every vertex sum to `0`, and `u(d') = -u(d)` for every dart `d` that does
not occur in `l`, `d'` being its partner. -/
def IsFlow (G : PortMap V) (l : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ l → u (G.partner d) = -u d

end PortMap

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p₁, …, p_m) = Σ_{i < j} wedge(pᵢ, pⱼ)`, twice the signed area of the closed polygon with
these edge vectors when they sum to `0`. -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set: the sum over the
vertices of the areas of the four values read in port order. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

namespace PortMap

variable {V : Type*}

/-- `G` is a disk along the list `l` (NoPatchRuleByDiagonalization §2.1): every flow exposed on `l`
has total area the area of its list of values along `l`. -/
def IsDisk [Fintype V] (G : PortMap V) (l : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow l u → totalArea u = area (l.map u)

/-- `G` lifts openly along the list `l` (NoPatchRuleByDiagonalization §2.1): every list `z` of
vectors of the length of `l` with sum `0` is the list of values along `l` of a flow exposed on `l`
whose total area is `area z`. -/
def LiftsOpenly [Fintype V] (G : PortMap V) (l : List (V × Fin 4)) : Prop :=
  ∀ z : List (ℚ × ℚ), z.length = l.length → z.sum = 0 →
    ∃ u, G.IsFlow l u ∧ l.map u = z ∧ totalArea u = area z

/-- `(G, terminal)` is a panel with `b` terminals (NoPatchRuleByDiagonalization §2.1): `G` is
connected, each `i < b` is the terminal of exactly one vertex `rᵢ`, the dart `(rᵢ, 0)` is a stub,
and `G` is a disk along `(r₀, 0), …, (r_(b-1), 0)`. -/
def IsPanel [Fintype V] (G : PortMap V) {b : ℕ} (terminal : V → Option (Fin b)) : Prop :=
  G.Connected ∧ (∀ i, ∃! v, terminal v = some i) ∧
    (∀ v, terminal v ≠ none → G.partner (v, 0) = (v, 0)) ∧
    ∀ r : Fin b → V, (∀ i, terminal (r i) = some i) → G.IsDisk (List.ofFn fun i => (r i, 0))

/-- `p : V → I` is a partition into connected blocks (PlanarPricesInPositiveCharacteristic §2.2):
any two vertices of a block are joined by a chain inside the block, each vertex holding a dart
whose partner lies at the next. -/
def IsConnectedPartition (G : PortMap V) {I : Type*} (p : V → I) : Prop :=
  ∀ v v' : V, p v = p v' →
    Relation.ReflTransGen (fun a c => p a = p v ∧ p c = p v ∧ ∃ i, (G.partner (a, i)).1 = c) v v'

/-- The arcs on a finite set `S` of blocks: the ordered pairs of distinct blocks of `S` such that
some dart lies in the first and its partner in the second. -/
def arcs (G : PortMap V) {I : Type*} (p : V → I) (S : Finset I) : Finset (I × I) :=
  (S ×ˢ S).filter fun z => z.1 ≠ z.2 ∧ ∃ d : V × Fin 4, p d.1 = z.1 ∧ p (G.partner d).1 = z.2

/-- `G` is `k`-sparse (PlanarPricesInPositiveCharacteristic §2.2, "sparse up to `k`"): every
partition into connected blocks indexed by a finite set has at most `200 (#S + k)` arcs on every
set `S` of blocks. -/
def Sparse [Fintype V] (G : PortMap V) (k : ℕ) : Prop :=
  ∀ (I : Type) [Fintype I] (p : V → I), G.IsConnectedPartition p →
    ∀ S : Finset I, (G.arcs p S).card ≤ 200 * (S.card + k)

/-- The cut size of `κ : V → I`: the number of darts whose partner lies in another block. -/
def cutSize [Fintype V] (G : PortMap V) {I : Type*} (κ : V → I) : ℕ :=
  (Finset.univ.filter fun d : V × Fin 4 => κ (G.partner d).1 ≠ κ d.1).card

/-- `κ` is a cut of shrink `a` and block size `K` for the names `ν` (NoPatchRuleByDiagonalization
§2.3): a partition into connected blocks, each block containing a vertex whose name is the key of
the block, every block with at most `K` vertices, and `a · c(κ) ≤ #V + K k` whenever `G` is
`k`-sparse. Neither `ν` nor `κ` need be injective, and `K = 0` is allowed. -/
def IsCut [Fintype V] (G : PortMap V) {I : Type*} (ν κ : V → I) (a K : ℕ) : Prop :=
  G.IsConnectedPartition κ ∧ (∀ v, ∃ w, κ w = κ v ∧ ν w = κ v) ∧
    (∀ v, (Finset.univ.filter fun w => κ w = κ v).card ≤ K) ∧
    ∀ k, G.Sparse k → a * G.cutSize κ ≤ Fintype.card V + K * k

/-- The map induced on the vertices satisfying `S` (NoPatchRuleByDiagonalization, opening of
Layer 2): the partners lying in the set are kept, and the darts whose partner leaves it become
stubs. -/
def induce (G : PortMap V) (S : V → Prop) : PortMap {v // S v} where
  partner d :=
    if h : S (G.partner (d.1.1, d.2)).1 then
      (⟨(G.partner (d.1.1, d.2)).1, h⟩, (G.partner (d.1.1, d.2)).2)
    else d
  involutive := by
    rintro ⟨⟨v, hv⟩, p⟩
    have key : G.partner ((G.partner (v, p)).1, (G.partner (v, p)).2) = (v, p) :=
      G.involutive (v, p)
    by_cases h : S (G.partner (v, p)).1
    · simp [h, key, hv]
    · simp [h]

end PortMap

section Sockets

variable {R κ V : Type*}

/-- The multiset of the sockets of a multiset of records (NoPatchRuleByDiagonalization §3.3): each
record carries an ordered pair of keys at each of the four ports. -/
def sockets (sock : R → Fin 4 → κ × κ) (m : Multiset R) : Multiset (κ × κ) :=
  m.bind fun r => (Finset.univ : Finset (Fin 4)).val.map (sock r)

/-- Balance (NoPatchRuleByDiagonalization §3.3): the multiset of all the sockets is unchanged by
reversing every socket. -/
def Balanced (sock : R → Fin 4 → κ × κ) (m : Multiset R) : Prop :=
  (sockets sock m).map Prod.swap = sockets sock m

/-- The records `f v` placed at the vertices are realised by `G` (NoPatchRuleByDiagonalization
§3.3) when the socket at the partner of every dart is the reverse of the socket at the dart. -/
def PortMap.Realises (G : PortMap V) (sock : R → Fin 4 → κ × κ) (f : V → R) : Prop :=
  ∀ d : V × Fin 4, sock (f (G.partner d).1) (G.partner d).2 = (sock (f d.1) d.2).swap

end Sockets

/-! ## Layer 1: Configurations of unweighted kits -/

section Configurations

variable {b : ℕ} [NeZero b] {R κ : Type*}

/-- A configuration at `x ∈ {0, 1}^b` (NoPatchRuleByDiagonalization §3.4) of records with
terminals, bits and sockets: a balanced multiset with exactly one record at the terminal `0` whose
records at each terminal `i` carry the bit `x i`. -/
def IsConfig (terminal : R → Option (Fin b)) (bit : R → Bool) (sock : R → Fin 4 → κ × κ)
    (x : Fin b → Bool) (m : Multiset R) : Prop :=
  Balanced sock m ∧ (m.filter fun r => terminal r = some 0).card = 1 ∧
    ∀ r ∈ m, ∀ i, terminal r = some i → bit r = x i

/-- The assembly condition (NoPatchRuleByDiagonalization §3.3): whenever at least one record, and
at most one record at the terminal `0`, are placed at the vertices of a finite set and realised by
a port map `G`, distinct darts carry distinct sockets and `G` is a panel for the terminals of the
records. -/
def AssemblyCondition (terminal : R → Option (Fin b)) (sock : R → Fin 4 → κ × κ) : Prop :=
  ∀ (V : Type) [Fintype V] (f : V → R) (G : PortMap V), Nonempty V →
    (Finset.univ.filter fun v => terminal (f v) = some 0).card ≤ 1 → G.Realises sock f →
      Function.Injective (fun d : V × Fin 4 => sock (f d.1) d.2) ∧
        G.IsPanel fun v => terminal (f v)

end Configurations

/-- An unweighted kit on `b ≥ 1` terminals over `Δ` (README 1.1): records `R` with a terminal or
none, a bit, charges in `ℤ^Δ`, a heat in `ℕ` and a socket over the keys `κ` at each port, subject
to the assembly condition. The type of records carries no finiteness, which the statements that
need it assume. -/
structure UnweightedKit (b : ℕ) [NeZero b] (Δ R κ : Type*) where
  /-- The terminal of a record, or none. -/
  terminal : R → Option (Fin b)
  /-- The bit of a record. -/
  bit : R → Bool
  /-- The charges of a record. -/
  charge : R → Δ → ℤ
  /-- The heat of a record. -/
  heat : R → ℕ
  /-- The socket of a record at a port. -/
  sock : R → Fin 4 → κ × κ
  assembly : AssemblyCondition terminal sock

namespace UnweightedKit

variable {b : ℕ} [NeZero b] {Δ R κ : Type*}

/-- The configurations of an unweighted kit at `x` (README 1.1). -/
def Config (U : UnweightedKit b Δ R κ) (x : Fin b → Bool) (m : Multiset R) : Prop :=
  IsConfig U.terminal U.bit U.sock x m

/-- The cost of a multiset of records: the sum of their charges, in `ℤ^Δ`. -/
def cost (U : UnweightedKit b Δ R κ) (m : Multiset R) : Δ → ℤ :=
  fun δ => (m.map fun r => U.charge r δ).sum

/-! ## Layer 2: Projections -/

/-- A projection `π : U → L` of unweighted kits (README 2.1): a map of records that keeps
terminals, bits, charges and heats and is compatible: whenever the socket of `r` at `i` is the
reverse of the socket of `r'` at `i'` in `U`, the same holds for `π r` and `π r'` in `L`. -/
structure Proj {RU RL κU κL : Type*} (U : UnweightedKit b Δ RU κU) (L : UnweightedKit b Δ RL κL)
    where
  /-- The map of records. -/
  toFun : RU → RL
  terminal_eq : ∀ r, L.terminal (toFun r) = U.terminal r
  bit_eq : ∀ r, L.bit (toFun r) = U.bit r
  charge_eq : ∀ r, L.charge (toFun r) = U.charge r
  heat_eq : ∀ r, L.heat (toFun r) = U.heat r
  compatible : ∀ r r' i i', U.sock r i = (U.sock r' i').swap →
    L.sock (toFun r) i = (L.sock (toFun r') i').swap

/-- **The unique-lift criterion** (README 2.4). Fix `x`. If for every finite set `W`, every port map
`G` on `W` and every `f : W → L` such that `⟦f⟧` is a configuration of `L` at `x` and `G` realises
`f`, exactly one `g : W → U` with `π ∘ g = f` is realised by `G`, then `π` induces a bijection of
the configurations at `x`: every configuration of `L` at `x` is `π(u)` for exactly one configuration
`u` of `U` at `x`. -/
theorem Proj.existsUnique_config_map_eq {RU RL κU κL : Type*} [Fintype RU] [Fintype RL]
    {U : UnweightedKit b Δ RU κU} {L : UnweightedKit b Δ RL κL} (π : U.Proj L) (x : Fin b → Bool)
    (h : ∀ (W : Type) [Fintype W] (G : PortMap W) (f : W → RL),
      L.Config x (Finset.univ.val.map f) → G.Realises L.sock f →
        ∃! g : W → RU, (∀ w, π.toFun (g w) = f w) ∧ G.Realises U.sock g)
    (c : Multiset RL) (hc : L.Config x c) :
    ∃! u : Multiset RU, U.Config x u ∧ u.map π.toFun = c := by
  sorry

end UnweightedKit

/-! ## Layer 3: Refinements -/

/-- A kit with heat (README 1.1; NoPatchRuleByDiagonalization §3.3): an unweighted kit with a
weight in `{-1, 0, 1}` at each record. -/
structure KitWithHeat (b : ℕ) [NeZero b] (Δ R κ : Type*) extends UnweightedKit b Δ R κ where
  /-- The weight of a record. -/
  weight : R → ℤ
  weight_mem : ∀ r, weight r ∈ ({-1, 0, 1} : Set ℤ)

namespace KitWithHeat

variable {b : ℕ} [NeZero b] {Δ : Type*}

/-- `U` refines `L` by the projection `π` (README 3.1): `π` keeps weights and is a bijection of
the configurations at every `x`. -/
def Refines {RU RL κU κL : Type*} (U : KitWithHeat b Δ RU κU) (L : KitWithHeat b Δ RL κL)
    (π : U.toUnweightedKit.Proj L.toUnweightedKit) : Prop :=
  (∀ r, L.weight (π.toFun r) = U.weight r) ∧
    ∀ x c, L.toUnweightedKit.Config x c →
      ∃! u, U.toUnweightedKit.Config x u ∧ u.map π.toFun = c

/-- **Refinements keep weighted sums** (README 3.1(a)). Let `I` be finite and `U i` refine `L i`
for every `i`. For every commutative ring `S` and every function `g` of the total cost, the sum of
`g(Σᵢ cost(cᵢ)) · Πᵢ weight(cᵢ)` over the families of configurations `cᵢ` of `U i` at `x i` equals
the same sum for the `L i`. With `g = κ_φ(j, ·)` this is the equality of bundle values
(README 3.1(b)). -/
theorem finsum_eq_of_refines {I : Type} [Fintype I] {b : I → ℕ} [∀ i, NeZero (b i)]
    {RU RL κU κL : I → Type} [∀ i, Fintype (RU i)] [∀ i, Fintype (RL i)]
    (U : ∀ i, KitWithHeat (b i) Δ (RU i) (κU i)) (L : ∀ i, KitWithHeat (b i) Δ (RL i) (κL i))
    (π : ∀ i, (U i).toUnweightedKit.Proj (L i).toUnweightedKit)
    (hπ : ∀ i, (U i).Refines (L i) (π i)) (x : ∀ i, Fin (b i) → Bool)
    {S : Type*} [CommRing S] (g : (Δ → ℤ) → S) :
    ∑ᶠ u : (∀ i, {m : Multiset (RU i) // (U i).toUnweightedKit.Config (x i) m}),
        g (∑ i, (U i).toUnweightedKit.cost (u i).1) *
          ∏ i, ((((u i).1.map (U i).weight).prod : ℤ) : S) =
      ∑ᶠ c : (∀ i, {m : Multiset (RL i) // (L i).toUnweightedKit.Config (x i) m}),
        g (∑ i, (L i).toUnweightedKit.cost (c i).1) *
          ∏ i, ((((c i).1.map (L i).weight).prod : ℤ) : S) := by
  sorry

end KitWithHeat

/-! ## Layer 4: Decks and aggregate weights -/

/-- A local rule (NoPatchRuleByDiagonalization §3.2): finitely many states, a message (a pair of
natural numbers) for every state and port, and an integer weight for every state. -/
structure LocalRule where
  /-- The states. -/
  State : Type
  [fintype : Fintype State]
  /-- The message of a state at a port. -/
  message : State → Fin 4 → ℕ × ℕ
  /-- The weight of a state. -/
  weight : State → ℤ

attribute [instance] LocalRule.fintype

/-- Smallness at width `w`: at most `2 ^ w` states, both numbers of every message below `2 ^ w`,
and every weight in `{-1, 0, 1}`. -/
def LocalRule.Small (ρ : LocalRule) (w : ℕ) : Prop :=
  Fintype.card ρ.State ≤ 2 ^ w ∧
    (∀ s i, (ρ.message s i).1 < 2 ^ w ∧ (ρ.message s i).2 < 2 ^ w) ∧
      ∀ s, ρ.weight s ∈ ({-1, 0, 1} : Set ℤ)

namespace PortMap

variable {V : Type*} [Fintype V]

/-- The partition function with legs `leg`, an injective family of darts, carrying the messages `z`
(NoPatchRuleByDiagonalization §3.2): the sum of the products of the weights over the choices of a
state at every vertex such that the message at the partner of every dart that is not a leg is the
swap of the message at the dart, and the message at the leg `leg ι` is `z ι`. -/
def partitionFunction (G : PortMap V) (ρ : V → LocalRule) {ι : Type*} (leg : ι → V × Fin 4)
    (z : ι → ℕ × ℕ) : ℤ :=
  ∑ s : (∀ v, (ρ v).State),
    if (∀ d, d ∉ Set.range leg →
          (ρ (G.partner d).1).message (s (G.partner d).1) (G.partner d).2 =
            ((ρ d.1).message (s d.1) d.2).swap) ∧
        ∀ i, (ρ (leg i).1).message (s (leg i).1) (leg i).2 = z i
    then ∏ v, (ρ v).weight (s v) else 0

/-- The closed partition function: the partition function with no legs. -/
def closedPartitionFunction (G : PortMap V) (ρ : V → LocalRule) : ℤ :=
  G.partitionFunction ρ (Empty.elim : Empty → V × Fin 4) Empty.elim

end PortMap

/-- A deck on `b ≥ 1` terminals over `Δ` (README 1.1; NoPatchRuleByDiagonalization §3.3): an
unweighted kit with a local rule at each record, with weights in `{-1, 0, 1}`. -/
structure Deck (b : ℕ) [NeZero b] (Δ R κ : Type*) extends UnweightedKit b Δ R κ where
  /-- The local rule of a record. -/
  rule : R → LocalRule
  rule_weight : ∀ r s, (rule r).weight s ∈ ({-1, 0, 1} : Set ℤ)

namespace Deck

variable {b : ℕ} [NeZero b] {Δ R κ : Type*}

/-- The sockets of the full kit (README 4.1): at the port `i` the record `(r, s)` carries the
socket `((k, h), (k', h'))` made of the socket `(k, k')` of `r` at `i` and the message `(h, h')`
of the state `s` at `i`. -/
def fullSock (D : Deck b Δ R κ) (w : Σ r : R, (D.rule r).State) (i : Fin 4) :
    (κ × ℕ) × (κ × ℕ) :=
  (((D.sock w.1 i).1, ((D.rule w.1).message w.2 i).1),
    ((D.sock w.1 i).2, ((D.rule w.1).message w.2 i).2))

/-- The aggregate weight of a multiset `c` of records at `x` (README 4.2): the sum of the products
of the weights of the states over the configurations of the full kit at `x` that lie over `c`. -/
def aggregateWeight (D : Deck b Δ R κ) (x : Fin b → Bool) (c : Multiset R) : ℤ :=
  ∑ᶠ u : {u : Multiset (Σ r : R, (D.rule r).State) //
      IsConfig (fun w => D.terminal w.1) (fun w => D.bit w.1) D.fullSock x u ∧
        u.map Sigma.fst = c},
    (u.1.map fun w => (D.rule w.1).weight w.2).prod

/-- **Aggregate weights are closed partition functions** (README 4.2(b)). If `⟦f⟧` is a
structural configuration of a deck at `x` and `G` realises `f`, the aggregate weight of `⟦f⟧` is
the closed partition function of `G` with the rule of `f v` at each vertex `v`. -/
theorem aggregateWeight_eq_closedPartitionFunction [Fintype R] (D : Deck b Δ R κ)
    (x : Fin b → Bool) {V : Type} [Fintype V] (f : V → R) (G : PortMap V)
    (hc : D.toUnweightedKit.Config x (Finset.univ.val.map f)) (hG : G.Realises D.sock f) :
    D.aggregateWeight x (Finset.univ.val.map f) =
      G.closedPartitionFunction fun v => D.rule (f v) := by
  sorry

end Deck

/-! ## Layers 5 to 7: Windows, glued maps, factorisation and the zipper -/

/-- A window with `b` terminals and `k` ports (NoPatchRuleByDiagonalizationPartII §3.3), on the
vertex set `Fin n` with `0 < n`: a connected port map, `k` distinct stubs, its ports in this order,
and a terminal or none at each vertex, the dart at the port `0` of a vertex with a terminal being a
stub that is not a port. -/
structure Window (b k : ℕ) where
  /-- The number of vertices. -/
  n : ℕ
  pos : 0 < n
  /-- The port map. -/
  map : PortMap (Fin n)
  connected : map.Connected
  /-- The ports. -/
  port : Fin k → Fin n × Fin 4
  port_injective : Function.Injective port
  port_stub : ∀ j, map.partner (port j) = port j
  /-- The terminal of a vertex, or none. -/
  terminal : Fin n → Option (Fin b)
  terminal_stub : ∀ v, terminal v ≠ none → map.partner (v, 0) = (v, 0) ∧ (v, 0) ∉ Set.range port

/-- `W'` substitutes for `W` (NoPatchRuleByDiagonalizationPartII §3.3): `W' = W`, or neither has a
terminal, `W` lifts openly along its ports and `W'` is a disk along its ports. -/
def Window.Substitutes {b k : ℕ} (W W' : Window b k) : Prop :=
  W' = W ∨ ((∀ v, W.terminal v = none) ∧ (∀ v, W'.terminal v = none) ∧
    W.map.LiftsOpenly (List.ofFn W.port) ∧ W'.map.IsDisk (List.ofFn W'.port))

section Glued

variable {b : ℕ} {I : Type*} {k : I → ℕ}

/-- The dart of the glued family at the port `(i, j)`: the `j`-th port of the window `W i`. -/
def familyPort (W : ∀ i, Window b (k i)) (q : Σ i, Fin (k i)) : (Σ i, Fin (W i).n) × Fin 4 :=
  (⟨q.1, ((W q.1).port q.2).1⟩, ((W q.1).port q.2).2)

/-- `G` is the glued map of the windows `W i` along the involution `ψ` of their ports
(NoPatchRuleByDiagonalizationPartII §3.3): the partner of the port `q` is the port `ψ q`, and the
partner of every other dart of `W i` is its partner in `W i`. -/
def IsGluedMap (W : ∀ i, Window b (k i)) (ψ : (Σ i, Fin (k i)) → Σ i, Fin (k i))
    (G : PortMap (Σ i, Fin (W i).n)) : Prop :=
  (∀ q, G.partner (familyPort W q) = familyPort W (ψ q)) ∧
    ∀ (i : I) (d : Fin (W i).n × Fin 4), d ∉ Set.range (W i).port →
      G.partner (⟨i, d.1⟩, d.2) = (⟨i, ((W i).map.partner d).1⟩, ((W i).map.partner d).2)

/-- **Factorisation over boundary messages** (README 7.2). Let `I` be finite, `G` the glued map of
windows `W i` along an involution `ψ` of their ports, and `ρ v` a local rule small at width `l` at
every vertex. The closed partition function of `G` is the sum, over the boundaries `y` of width
`l` (a pair of numbers below `2 ^ l` at every port with `y(ψ q)` the swap of `y q`), of the product
over `i` of the partition functions of `W i` with the legs at its ports carrying `y`. -/
theorem IsGluedMap.closedPartitionFunction_eq_sum_boundaries [Fintype I]
    {W : ∀ i, Window b (k i)} {ψ : (Σ i, Fin (k i)) → Σ i, Fin (k i)}
    (hψ : Function.Involutive ψ) {G : PortMap (Σ i, Fin (W i).n)} (hG : IsGluedMap W ψ G)
    (ρ : (Σ i, Fin (W i).n) → LocalRule) (l : ℕ) (hρ : ∀ v, (ρ v).Small l) :
    G.closedPartitionFunction ρ =
      ∑ y : (Σ i, Fin (k i)) → Fin (2 ^ l) × Fin (2 ^ l),
        if ∀ q, y (ψ q) = (y q).swap then
          ∏ i, (W i).map.partitionFunction (fun v => ρ ⟨i, v⟩) (W i).port
            (fun j => (((y ⟨i, j⟩).1 : ℕ), ((y ⟨i, j⟩).2 : ℕ)))
        else 0 := by
  sorry

end Glued

/-- **Factorisation along any partition** (README 7.4). Let `G` be a port map on a finite set with
a local rule `ρ v` at every vertex, `π : V → I` a map to a finite set whose blocks need not be
connected, and `M` a finite set of messages containing every message that a state of `ρ v` carries
at a crossing dart at `v` (a dart whose partner lies in another block). The closed partition
function of `G` is the sum, over the assignments `y` of a message in `M` to every crossing dart with
`y` at the partner of `d` the swap of `y d`, of the product over the blocks of the partition
functions of the induced maps with their crossing darts as legs carrying `y`. -/
theorem PortMap.closedPartitionFunction_eq_sum_blocks {V : Type*} [Fintype V] {I : Type*}
    [Fintype I] (G : PortMap V) (ρ : V → LocalRule) (π : V → I) (M : Finset (ℕ × ℕ))
    (hM : ∀ d : V × Fin 4, π (G.partner d).1 ≠ π d.1 → ∀ s, (ρ d.1).message s d.2 ∈ M) :
    G.closedPartitionFunction ρ =
      ∑ y : {d : V × Fin 4 // π (G.partner d).1 ≠ π d.1} → M,
        if ∀ d d' : {d : V × Fin 4 // π (G.partner d).1 ≠ π d.1},
            d'.1 = G.partner d.1 → (y d' : ℕ × ℕ) = (y d : ℕ × ℕ).swap then
          ∏ i, (G.induce fun v => π v = i).partitionFunction (fun v => ρ v.1)
            (fun d : {d : {v // π v = i} × Fin 4 // π (G.partner (d.1.1, d.2)).1 ≠ i} => d.1)
            (fun d => (y ⟨(d.1.1.1, d.1.2), fun h => d.2 (h.trans d.1.1.2)⟩ : ℕ × ℕ))
        else 0 := by
  sorry

namespace Zipper

variable {b : ℕ} {T : Type*} {k : T → ℕ} {K : Type*}

/-- The records of the zipper (README 6.1): the pairs `(t, v)` of a window type and a vertex of
its window. -/
abbrev Record (w : ∀ t, Window b (k t)) : Type _ := Σ t, Fin (w t).n

/-- The zipper sockets (README 6.1). Their keys are the darts of the disjoint union of the windows
and the elements of `K`, kept apart. The socket of `(t, v)` at the port `p` is `e t j`, read in
`K`, if `(v, p)` is the port `j` of `w t`, and otherwise the internal socket made of the dart
`((t, v), p)` and its partner in `w t`. The index `j` is found by searching the ports in order; it
is the only one, the ports being distinct. -/
def sock (w : ∀ t, Window b (k t)) (e : ∀ t, Fin (k t) → K × K) (r : Record w) (p : Fin 4) :
    ((Record w × Fin 4) ⊕ K) × ((Record w × Fin 4) ⊕ K) :=
  match (List.finRange (k r.1)).find? fun j => (w r.1).port j = (r.2, p) with
  | some j => (Sum.inr (e r.1 j).1, Sum.inr (e r.1 j).2)
  | none =>
    (Sum.inl (r, p),
      Sum.inl (⟨r.1, ((w r.1).map.partner (r.2, p)).1⟩, ((w r.1).map.partner (r.2, p)).2))

/-- The copy of the type `t`: the multiset of all the records `(t, v)`. -/
def copy (w : ∀ t, Window b (k t)) (t : T) : Multiset (Record w) :=
  (Finset.univ : Finset (Fin (w t).n)).val.map fun v => ⟨t, v⟩

/-- The flattening of a multiset `p` of types: the sum of the copies of its members. -/
def flatten (w : ∀ t, Window b (k t)) (p : Multiset T) : Multiset (Record w) :=
  p.bind (copy w)

/-- The type multiset of a multiset `m` of records: the type `t` with the multiplicity of the
record `(t, 0)` in `m`. -/
def typeMultiset (w : ∀ t, Window b (k t)) (m : Multiset (Record w)) : Multiset T :=
  (m.filter fun r => r.2 = ⟨0, (w r.1).pos⟩).map Sigma.fst

/-- The port sockets of a multiset `p` of types: the sockets `e t j` over the members `t` of `p`
and the ports `j` of `w t`. -/
def portSockets (e : ∀ t, Fin (k t) → K × K) (p : Multiset T) : Multiset (K × K) :=
  p.bind fun t => (Finset.univ : Finset (Fin (k t))).val.map (e t)

/-- **The zipper** (README 6.1 with 6.2(a)). A multiset of records is balanced for the zipper
sockets if and only if it is the flattening of a multiset of types whose port sockets form a
balanced multiset. -/
theorem balanced_iff (w : ∀ t, Window b (k t)) (e : ∀ t, Fin (k t) → K × K)
    (m : Multiset (Record w)) :
    Balanced (sock w e) m ↔
      ∃ p : Multiset T, flatten w p = m ∧ (portSockets e p).map Prod.swap = portSockets e p := by
  sorry

end Zipper

/-! ## Layers 9 and 10: Cut decks, descriptors and unique decomposition -/

/-- A cut deck on `b ≥ 1` terminals over `Δ` with rate `a` and cap `K` (README 9.1): a deck with
part names `P`, maps `name` and `part` from records and `peer` from keys to part names, such that
the first key of every socket of `r` has the peer `part r`, with the guarantee: for every
realisation `G` of a structural configuration `⟦f⟧`, the names of the vertices are distinct and
their parts are a cut of shrink `a` and block size `K` for them. -/
structure CutDeck (b : ℕ) [NeZero b] (Δ R κ P : Type*) (a K : ℕ) extends Deck b Δ R κ where
  /-- The name of a record. -/
  name : R → P
  /-- The part of a record. -/
  part : R → P
  /-- The peer of a key. -/
  peer : κ → P
  peer_fst : ∀ r i, peer (sock r i).1 = part r
  guarantee : ∀ (V : Type) [Fintype V] (x : Fin b → Bool) (f : V → R) (G : PortMap V),
    IsConfig terminal bit sock x (Finset.univ.val.map f) → G.Realises sock f →
      Function.Injective (fun v => name (f v)) ∧
        G.IsCut (fun v => name (f v)) (fun v => part (f v)) a K

namespace CutDeck

variable {b : ℕ} [NeZero b] {Δ R κ P : Type*} {a K : ℕ}

/-- A socket is outer when its two keys have different peers. -/
def Outer (L : CutDeck b Δ R κ P a K) (σ : κ × κ) : Prop :=
  L.peer σ.1 ≠ L.peer σ.2

/-- A layout of a part (README 9.2): a window `W` with `b` terminals and `k` ports, a record at each
vertex and a part name `ι`, such that every record lies in the part `ι` and one of them is named
`ι`; the terminals are those of the records; `W` has at most `K` vertices; the socket at a dart is
outer exactly at the ports; the sockets are inside-matched; `W` lifts openly along its ports in
order; and `k ≥ 1` if `W` has no terminal. -/
structure Layout (L : CutDeck b Δ R κ P a K) where
  /-- The number of ports. -/
  k : ℕ
  /-- The window. -/
  W : Window b k
  /-- The record at a vertex. -/
  record : Fin W.n → R
  /-- The part name. -/
  ι : P
  part_eq : ∀ v, L.part (record v) = ι
  exists_name : ∃ v, L.name (record v) = ι
  terminal_eq : ∀ v, W.terminal v = L.terminal (record v)
  card_le : W.n ≤ K
  outer_iff : ∀ d : Fin W.n × Fin 4, L.Outer (L.sock (record d.1) d.2) ↔ d ∈ Set.range W.port
  inside : ∀ d : Fin W.n × Fin 4, d ∉ Set.range W.port →
    L.sock (record (W.map.partner d).1) (W.map.partner d).2 = (L.sock (record d.1) d.2).swap
  liftsOpenly : W.map.LiftsOpenly (List.ofFn W.port)
  k_pos : (∀ v, W.terminal v = none) → 0 < k

/-- A descriptor (README 9.2): a multiset of records that is the multiset of the records of some
layout. -/
def IsDescriptor (L : CutDeck b Δ R κ P a K) (d : Multiset R) : Prop :=
  ∃ Λ : L.Layout, (Finset.univ : Finset (Fin Λ.W.n)).val.map Λ.record = d

/-- The descriptors of a cut deck. -/
abbrev Descriptor (L : CutDeck b Δ R κ P a K) : Type _ := {d : Multiset R // L.IsDescriptor d}

/-- A layout choice (README 9.2): one layout for every descriptor, whose multiset of records is the
descriptor. Exhibits, alternatives and catalogs are taken over a layout choice, and every statement
about them holds for each one. -/
structure LayoutChoice (L : CutDeck b Δ R κ P a K) where
  /-- The layout of a descriptor. -/
  layout : L.Descriptor → L.Layout
  records_eq : ∀ d, (Finset.univ : Finset (Fin (layout d).W.n)).val.map (layout d).record = d.1

/-- The port socket `e_d(j)` of a descriptor: the socket of its layout at the `j`-th port. -/
def portSocket (L : CutDeck b Δ R κ P a K) (θ : L.LayoutChoice) (d : L.Descriptor)
    (j : Fin (θ.layout d).k) : κ × κ :=
  L.sock ((θ.layout d).record ((θ.layout d).W.port j).1) ((θ.layout d).W.port j).2

/-- **Unique decomposition into descriptors** (README 10.1(b) with 10.3). Every structural
configuration of a cut deck is the sum of exactly one multiset of descriptors. -/
theorem existsUnique_sum_descriptors [Fintype R] (L : CutDeck b Δ R κ P a K) (x : Fin b → Bool)
    (c : Multiset R) (hc : L.toUnweightedKit.Config x c) :
    ∃! p : Multiset L.Descriptor, (p.map Subtype.val).sum = c := by
  sorry

/-! ## Layers 11 to 13: Exhibits, catalogs and choices -/

/-- An exhibit of a multiset `c` of records over a layout choice `θ` (README 11.1): a finite family
of descriptors with sum `c`, with an involution `ψ` of their ports to which the port sockets fit. -/
structure Exhibit (L : CutDeck b Δ R κ P a K) (θ : L.LayoutChoice) (I : Type*) [Fintype I]
    (c : Multiset R) where
  /-- The descriptors. -/
  d : I → L.Descriptor
  /-- The wiring of the ports. -/
  ψ : (Σ i, Fin (θ.layout (d i)).k) → Σ i, Fin (θ.layout (d i)).k
  involutive : Function.Involutive ψ
  fits : ∀ q, L.portSocket θ (d (ψ q).1) (ψ q).2 = (L.portSocket θ (d q.1) q.2).swap
  sum_eq : ∑ i, (d i).1 = c

/-- An alternative for a descriptor `d` over a layout choice `θ` (README 12.1): a window with `b`
terminals and `k_d` ports that substitutes for the window of `d`, a bit at each vertex such that the
pairs (terminal, bit) of its terminal vertices are the terminal observations of `d`, a heat and a
local rule with weights in `{-1, 0, 1}` at each vertex, and an exponent. -/
structure Alternative (L : CutDeck b Δ R κ P a K) (θ : L.LayoutChoice) (d : L.Descriptor) where
  /-- The window. -/
  W : Window b (θ.layout d).k
  substitutes : (θ.layout d).W.Substitutes W
  /-- The bit of a vertex. -/
  bit : Fin W.n → Bool
  obs_eq : ((Finset.univ : Finset (Fin W.n)).val.filterMap fun v =>
      (W.terminal v).map fun i => (i, bit v)) =
    d.1.filterMap fun r => (L.terminal r).map fun i => (i, L.bit r)
  /-- The heat of a vertex. -/
  heat : Fin W.n → ℕ
  /-- The local rule of a vertex. -/
  rule : Fin W.n → LocalRule
  rule_weight : ∀ v s, (rule v).weight s ∈ ({-1, 0, 1} : Set ℤ)
  /-- The exponent. -/
  exponent : ℤ

/-- A catalog over `Δ'` and a layout choice `θ` (README 12.1): `n_d` alternatives for every
descriptor `d`, each with a charge in `ℤ^Δ'`. -/
structure Catalog (L : CutDeck b Δ R κ P a K) (θ : L.LayoutChoice) (Δ' : Type*) where
  /-- The number of alternatives of a descriptor. -/
  count : L.Descriptor → ℕ
  /-- The alternatives. -/
  alt : ∀ d, Fin (count d) → L.Alternative θ d
  /-- The charge of an alternative. -/
  charge : ∀ d, Fin (count d) → Δ' → ℤ

namespace Catalog

variable {L : CutDeck b Δ R κ P a K} {θ : L.LayoutChoice} {Δ' : Type*}

/-- The tags `(d, j)`, `j < n_d`. -/
abbrev Tag (C : L.Catalog θ Δ') : Type _ := Σ d : L.Descriptor, Fin (C.count d)

/-- The window of a tag. -/
def window (C : L.Catalog θ Δ') (t : C.Tag) : Window b (θ.layout t.1).k :=
  (C.alt t.1 t.2).W

/-- The records of the expanded deck (README 12.2): the pairs `(t, v)` of a tag and a vertex of
its window. -/
abbrev Record (C : L.Catalog θ Δ') : Type _ := Zipper.Record C.window

/-- The terminal of a record of the expanded deck: that of the vertex in its window. -/
def terminal (C : L.Catalog θ Δ') (r : C.Record) : Option (Fin b) :=
  (C.window r.1).terminal r.2

/-- The bit of a record of the expanded deck: that of the alternative at the vertex. -/
def bit (C : L.Catalog θ Δ') (r : C.Record) : Bool :=
  (C.alt r.1.1 r.1.2).bit r.2

/-- The sockets of the expanded deck: the zipper sockets of the windows of all tags, the port
sockets of `(d, j)` being those of `d`. -/
def sock (C : L.Catalog θ Δ') :
    C.Record → Fin 4 → ((C.Record × Fin 4) ⊕ κ) × ((C.Record × Fin 4) ⊕ κ) :=
  Zipper.sock C.window fun t => L.portSocket θ t.1

/-- **The expanded deck is a deck** (README 12.3): its records, with their terminals and the zipper
sockets, satisfy the assembly condition. No class is used. -/
theorem assemblyCondition (C : L.Catalog θ Δ') : AssemblyCondition C.terminal C.sock := by
  sorry

/-- The old configuration `u↓` under a multiset `u` of records of the expanded deck (README 13.1):
the sum of the descriptors of the tags of its type multiset. -/
def down (C : L.Catalog θ Δ') (u : Multiset C.Record) : Multiset R :=
  ((Zipper.typeMultiset C.window u).map fun t => t.1.1).sum

/-- The expansion of a choice `j` of one alternative for each descriptor of an exhibit (README
13.1): the flattening of the multiset of the tags `(dᵢ, jᵢ)`. -/
def expansion (C : L.Catalog θ Δ') {I : Type*} [Fintype I] {c : Multiset R} (E : L.Exhibit θ I c)
    (j : ∀ i, Fin (C.count (E.d i))) : Multiset C.Record :=
  Zipper.flatten C.window ((Finset.univ : Finset I).val.map fun i => (⟨E.d i, j i⟩ : C.Tag))

/-- **New configurations over an old one** (README 13.1). For a structural configuration `c` at `x`
with an exhibit, the expansion is a bijection from the choices of one alternative for each
descriptor of the exhibit onto the configurations `u` of the expanded deck at `x` with `u↓ = c`. -/
theorem bijOn_expansion [Fintype R] (C : L.Catalog θ Δ') (x : Fin b → Bool) {I : Type*} [Fintype I]
    {c : Multiset R} (hc : L.toUnweightedKit.Config x c) (E : L.Exhibit θ I c) :
    Set.BijOn (C.expansion E) Set.univ
      {u | IsConfig C.terminal C.bit C.sock x u ∧ C.down u = c} := by
  sorry

end Catalog

end CutDeck

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVII
