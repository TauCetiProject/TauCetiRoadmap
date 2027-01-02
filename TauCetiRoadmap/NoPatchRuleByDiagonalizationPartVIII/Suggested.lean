module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Basic.Real.Basic
public import Mathlib.Order.Filter.AtTopBot.Defs
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# No patch rule by diagonalization, part VIII: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the definitions they need. Tau Ceti
has none of these objects, so nothing is imported from it.

Stated here, for a reading `φ` that is dyadic or modulo an integer `m ≥ 2`:

* the compression input (README 13.1, `compression_input`): given the classes of panel
  certificates, open lifts, sparse minors and bounded-scale separators, the patch rule implies the
  compression property; and its form for every `t` (README 13.2, `compression_every_t`);
* the reset (README 2.3, `reset`): given panel certificates, a well kit with a separator scheme
  within the overhead budget is refined by the full kit of a ready cut deck;
* clipping (README 4.4, `clip_expands`), with its dyadic form for real factors (README 4.3,
  `clip_dyadic`);
* the plan at large scales (README 12.1, `plan_eventually`), the threshold that the compression
  input consumes.

The objects of NoPatchRuleByDiagonalization (readings, nearness, scales, port maps, flows, disks,
open lifts, panels, cuts, local rules, partition functions, pieces, the patch rule, sockets,
kits, decks and full kits, configurations, cost gates, bundle values, slabs and compressions), of
PlanarPricesInPositiveCharacteristic §2.2 (environments and tests, limited and sparse maps, panel
certificates, separator schemes and the classes) and of NoPatchRuleByDiagonalizationPartVII
(projections, refinements and cut decks) that these statements use are restated here as those
roadmaps define them; a roadmap file cannot import another. A kit here carries a heat at every
record, which every definition of a compression forgets, and its assembly condition is the
separate predicate `Kit.Assembles`, so that the full kit of a deck is a definition.

Not statable here: one round on a bundle (README 9.3 and 9.4). Its statement needs catalogs
correct for a gate and their outputs: descriptors with layouts chosen by choice, windows and
substitution (NoPatchRuleByDiagonalizationPartII §3.3), alternatives and the expanded deck of a
catalog with its zipper sockets (NoPatchRuleByDiagonalizationPartVII Layers 9 and 12). These form
the catalog construction of that roadmap, not a few simple definitions.
-/

@[expose] public section

noncomputable section

open Classical Filter

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII

/-! ## Conventions: readings, nearness and scales -/

/-- A reading (NoPatchRuleByDiagonalization §1.1): the dyadic reading, or the reading modulo an
integer `m ≥ 2`. -/
inductive Reading
  /-- The dyadic reading: exponent weights `2 ^ e`, modulus `2`. -/
  | dyadic
  /-- The reading modulo `m`: exponent weights `[e = 0]`, modulus `m`. -/
  | modulo (m : ℕ) (hm : 2 ≤ m)

namespace Reading

/-- The exponent weight `ω_φ(e)`: `2 ^ e` in the dyadic reading and `[e = 0]` modulo `m`. -/
def weight : Reading → ℤ → ℝ
  | dyadic, e => (2 : ℝ) ^ e
  | modulo _ _, e => if e = 0 then 1 else 0

/-- The modulus `μ_φ`: `2` in the dyadic reading and `m` modulo `m`. -/
def modulus : Reading → ℕ
  | dyadic => 2
  | modulo m _ => m

/-- Expansion: `x` expands as the family `(e j, v j)` when `x = Σ_j 2 ^ e j · v j` in `ℝ`
(dyadic), resp. when every `e j` is `0` and `x ≡ Σ_j v j` modulo `m`. -/
def Expands {J : Type*} [Fintype J] : Reading → ℤ → (J → ℤ) → (J → ℤ) → Prop
  | dyadic, x, e, v => (x : ℝ) = ∑ j, (2 : ℝ) ^ e j * (v j : ℝ)
  | modulo m _, x, e, v => (∀ j, e j = 0) ∧ (x : ZMod m) = ∑ j, (v j : ZMod m)

/-- Nearness (NoPatchRuleByDiagonalization §1.2): `u` is `ε`-near `u'` when
`|u - u' - μ_φ z| ≤ ε` for some integer `z`. -/
def Near (φ : Reading) (ε u u' : ℝ) : Prop :=
  ∃ z : ℤ, |u - u' - (φ.modulus : ℝ) * z| ≤ ε

end Reading

/-- `err(n) = 2 ^ (-n)`. -/
def err (n : ℕ) : ℝ := (2 : ℝ) ^ (-(n : ℤ))

/-- A scale (NoPatchRuleByDiagonalization §1.3): natural numbers `f` and `T` with
`10 ^ 5000 ≤ f < T` and `T ^ f < 2 ^ T`. -/
structure Scale where
  /-- The auxiliary parameter `f`. -/
  f : ℕ
  /-- The number of rounds `T`. -/
  T : ℕ
  le_f : 10 ^ 5000 ≤ f
  f_lt_T : f < T
  pow_lt : T ^ f < 2 ^ T

namespace Scale

variable (s : Scale)

/-- `B(i) = 2 ^ (i T)`. -/
def B (i : ℕ) : ℕ := 2 ^ (i * s.T)

/-- `N = 2 ^ L` with `L = B(10⁶)`. -/
def N : ℕ := 2 ^ s.B (10 ^ 6)

/-- `D = N ^ 2`. -/
def D : ℕ := s.N ^ 2

end Scale

/-! ## Conventions: port maps, panels, cuts and certificates -/

/-- A port map on `V` (NoPatchRuleByDiagonalization Layer 2): an involution of the darts
`V × {0, 1, 2, 3}`; a dart it fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  involutive : Function.Involutive partner

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p) = Σ_{i < j} wedge(p_i, p_j)`. -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- Connectedness: any two vertices are joined by a chain of vertices, each holding a dart whose
partner lies at the next. -/
def Connected : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a c => ∃ i, (G.partner (a, i)).1 = c) v v'

/-- A flow exposed on a list `b` of darts (NoPatchRuleByDiagonalization §2.1): the four values at
every vertex sum to `0`, and `u(d') = -u(d)` for every dart `d` not in `b` with partner `d'`. -/
def IsFlow (b : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ b → u (G.partner d) = -u d

/-- `G` is a disk along `b`: every flow exposed on `b` has total area the area of its values
along `b`. -/
def IsDisk [Fintype V] (b : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow b u → totalArea u = area (b.map u)

/-- `G` lifts openly along `b`: every list of vectors of the length of `b` with sum `0` is the list
of values along `b` of a flow exposed on `b` whose total area is the area of the list. -/
def LiftsOpenly [Fintype V] (b : List (V × Fin 4)) : Prop :=
  ∀ l : List (ℚ × ℚ), l.length = b.length → l.sum = 0 →
    ∃ u, G.IsFlow b u ∧ b.map u = l ∧ totalArea u = area l

/-- A panel with `b` terminals (NoPatchRuleByDiagonalization §2.1): `G` is connected, each
`i < b` is the terminal of exactly one vertex `r i`, the dart `(r i, 0)` is a stub, and `G` is a
disk along `(r 0, 0), …, (r (b - 1), 0)`. -/
def IsPanel [Fintype V] {b : ℕ} (term : V → Option (Fin b)) : Prop :=
  G.Connected ∧ ∃ r : Fin b → V, (∀ i v, term v = some i ↔ v = r i) ∧
    (∀ i, G.partner (r i, 0) = (r i, 0)) ∧ G.IsDisk (List.ofFn fun i => (r i, 0))

/-- `G` is limited by `k` (PlanarPricesInPositiveCharacteristic §2.2): some `k` linear forms on the
functions from darts to `ℚ` have the property that every flow exposed on the empty list whose
first coordinate lies in their common kernel has total area `0`. -/
def LimitedBy [Fintype V] (k : ℕ) : Prop :=
  ∃ f : Fin k → ((V × Fin 4 → ℚ) →ₗ[ℚ] ℚ),
    ∀ u, G.IsFlow [] u → (∀ i, f i (fun d => (u d).1) = 0) → totalArea u = 0

/-- `π` is a partition into connected blocks: within each fibre any two vertices are joined by a
chain of vertices of that fibre, each holding a dart whose partner lies at the next. -/
def IsConnectedPartition {I : Type*} (π : V → I) : Prop :=
  ∀ v w, π v = π w →
    Relation.ReflTransGen (fun a c => π a = π v ∧ π c = π v ∧ ∃ i, (G.partner (a, i)).1 = c) v w

/-- `G` is sparse up to `k` (PlanarPricesInPositiveCharacteristic §2.2): every partition into
connected blocks has at most `200 (#s + k)` arcs on every finite set `s` of blocks. -/
def SparseUpTo (k : ℕ) : Prop :=
  ∀ (I : Type) (π : V → I), G.IsConnectedPartition π → ∀ s : Finset I,
    ((s ×ˢ s).filter fun p => p.1 ≠ p.2 ∧
        ∃ d : V × Fin 4, π d.1 = p.1 ∧ π (G.partner d).1 = p.2).card ≤ 200 * (s.card + k)

/-- A cut of shrink `a` and block size `K` for the names `ν` (NoPatchRuleByDiagonalization §2.3):
`κ` is a partition into connected blocks, every block contains a vertex whose name is its key,
every block has at most `K` vertices, and `a · c(κ) ≤ #V + K k` whenever `G` is sparse up to `k`,
`c(κ)` being the number of darts whose partner lies in another block. -/
def IsCut [Fintype V] {I : Type*} (a K : ℕ) (ν κ : V → I) : Prop :=
  G.IsConnectedPartition κ ∧ (∀ v, ∃ w, κ w = κ v ∧ ν w = κ v) ∧
    (∀ v, (Finset.univ.filter fun w => κ w = κ v).card ≤ K) ∧
    ∀ k, G.SparseUpTo k →
      a * (Finset.univ.filter fun d : V × Fin 4 => κ (G.partner d).1 ≠ κ d.1).card ≤
        Fintype.card V + K * k

/-- The environment at `v` of a labelling `c` (PlanarPricesInPositiveCharacteristic §2.2): `c v`
together with, at each port `i`, the label and the port of the partner of `(v, i)`. -/
def env {Λ : Type*} (c : V → Λ) (v : V) : Λ × (Fin 4 → Λ × Fin 4) :=
  (c v, fun i => (c (G.partner (v, i)).1, (G.partner (v, i)).2))

/-- A labelling passes a test when the environment of every vertex satisfies it. -/
def Passes {Λ : Type*} (test : Λ × (Fin 4 → Λ × Fin 4) → Prop) (c : V → Λ) : Prop :=
  ∀ v, test (G.env c v)

end PortMap

/-- A terminal mark is the terminal `0`. -/
def IsRootMark {b : ℕ} (t : Option (Fin b)) : Prop :=
  ∃ i : Fin b, (i : ℕ) = 0 ∧ t = some i

/-- A panel certificate for `(M, b)` (PlanarPricesInPositiveCharacteristic §2.2(d)): an alphabet
of at most `(M + b + 2) ^ 1000` letters, a test on environments of pairs (terminal mark, letter)
and a name in `{0, …, M - 1}` of every letter, with its three clauses. -/
structure PanelCertificate (M b : ℕ) where
  /-- The letters. -/
  Letter : Type
  [fintype : Fintype Letter]
  card_le : Fintype.card Letter ≤ (M + b + 2) ^ 1000
  /-- The test. -/
  test : (Option (Fin b) × Letter) × (Fin 4 → (Option (Fin b) × Letter) × Fin 4) → Prop
  /-- The name of a letter. -/
  name : Letter → Fin M
  unique : ∀ (V : Type) [Fintype V] (G : PortMap V) (term : V → Option (Fin b)),
    G.IsPanel term → Fintype.card V ≤ M → ∃! c : V → Letter, G.Passes test fun v => (term v, c v)
  sound : ∀ (V : Type) [Fintype V] (G : PortMap V) (term : V → Option (Fin b)),
    (∃! v, IsRootMark (term v)) → ∀ c : V → Letter, G.Passes test (fun v => (term v, c v)) →
      G.IsPanel term ∧ Fintype.card V ≤ M ∧ Function.Injective (fun v => name (c v))
  root : ∀ (V : Type) [Fintype V] (G : PortMap V) (term : V → Option (Fin b)), Nonempty V →
    (∀ v, ¬ IsRootMark (term v)) → ∀ c : V → Letter, ¬ G.Passes test fun v => (term v, c v)

attribute [instance] PanelCertificate.fintype

/-- A separator scheme for `(M, a, K)` (PlanarPricesInPositiveCharacteristic §2.2(e)): an alphabet,
a test on environments of pairs (name, letter) and a key of every letter, such that on every finite
map with distinct names exactly one labelling passes, and the keys of every passing labelling form
a cut of shrink `a` and block size `K` for the names. -/
structure SeparatorScheme (M a K : ℕ) where
  /-- The letters. -/
  Letter : Type
  [fintype : Fintype Letter]
  /-- The test. -/
  test : (Fin M × Letter) × (Fin 4 → (Fin M × Letter) × Fin 4) → Prop
  /-- The key of a letter. -/
  key : Letter → Fin M
  unique : ∀ (V : Type) [Fintype V] (G : PortMap V) (ν : V → Fin M), Function.Injective ν →
    ∃! c : V → Letter, G.Passes test fun v => (ν v, c v)
  cut : ∀ (V : Type) [Fintype V] (G : PortMap V) (ν : V → Fin M), Function.Injective ν →
    ∀ c : V → Letter, G.Passes test (fun v => (ν v, c v)) → G.IsCut a K ν fun v => key (c v)

attribute [instance] SeparatorScheme.fintype

/-- (OL) open lifts: every connected port map on a finite set has, for every set `S` of its stubs,
an enumeration of `S` without repetition along which it lifts openly. -/
def OpenLiftClass : Prop :=
  ∀ (V : Type) [Fintype V] (G : PortMap V), G.Connected → ∀ S : Finset (V × Fin 4),
    (∀ d ∈ S, G.partner d = d) →
      ∃ l : List (V × Fin 4), l.Nodup ∧ (∀ d, d ∈ l ↔ d ∈ S) ∧ G.LiftsOpenly l

/-- (SR) sparse minors: every port map on a finite set limited by `k` is sparse up to `k`. -/
def SparseMinorClass : Prop :=
  ∀ (V : Type) [Fintype V] (G : PortMap V) (k : ℕ), G.LimitedBy k → G.SparseUpTo k

/-- (PC) panel certificates: a panel certificate for all `M` and `b ≥ 1`. -/
def PanelCertClass : Prop :=
  ∀ M b : ℕ, 1 ≤ b → Nonempty (PanelCertificate M b)

/-- (CS) bounded-scale separators: for every shrink `a` there are `K ≥ 1` and `σ` such that for
every `M` some separator scheme for `(M, a, K)` has at most `(M + 2) ^ σ` letters. -/
def SeparatorClass : Prop :=
  ∀ a : ℕ, ∃ K σ : ℕ, 1 ≤ K ∧
    ∀ M : ℕ, ∃ S : SeparatorScheme M a K, Fintype.card S.Letter ≤ (M + 2) ^ σ

/-! ## Conventions: local rules and the patch rule -/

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
    (∀ y i, (ρ.message y i).1 < 2 ^ w ∧ (ρ.message y i).2 < 2 ^ w) ∧
      ∀ y, ρ.weight y ∈ ({-1, 0, 1} : Set ℤ)

/-- The partition function at the legs `leg` and the values `x`: the sum of the products of the
weights over the choices of a state at every vertex such that the message at the partner of every
dart other than a leg is the swap of the message at the dart, and the message at the `i`-th leg is
`x i`. -/
def PortMap.partitionFunction {V : Type*} [Fintype V] (G : PortMap V) (ρ : V → LocalRule)
    {s : ℕ} (leg : Fin s → V × Fin 4) (x : Fin s → ℕ × ℕ) : ℤ :=
  ∑ y : (∀ v, (ρ v).State),
    if (∀ d, d ∉ Set.range leg →
          (ρ (G.partner d).1).message (y (G.partner d).1) (G.partner d).2 =
            ((ρ d.1).message (y d.1) d.2).swap) ∧
        ∀ i, (ρ (leg i).1).message (y (leg i).1) (leg i).2 = x i
    then ∏ v, (ρ v).weight (y v) else 0

/-- A piece for `s` legs: a connected patch on at most `3 s` vertices whose legs are `s` distinct
stubs along which it is a disk, with an integer exponent. -/
structure Piece (s : ℕ) where
  /-- The number of vertices. -/
  card : ℕ
  card_le : card ≤ 3 * s
  /-- The port map. -/
  map : PortMap (Fin card)
  /-- The local rules. -/
  rule : Fin card → LocalRule
  /-- The legs. -/
  leg : Fin s → Fin card × Fin 4
  leg_injective : Function.Injective leg
  leg_stub : ∀ i, map.partner (leg i) = leg i
  connected : map.Connected
  disk : map.IsDisk (List.ofFn leg)
  /-- The exponent. -/
  exponent : ℤ

/-- The partition function of a piece at the values `x` of its legs. -/
def Piece.value {s : ℕ} (P : Piece s) (x : Fin s → ℕ × ℕ) : ℤ :=
  P.map.partitionFunction P.rule P.leg x

/-- **The patch rule** `PR_φ` (NoPatchRuleByDiagonalization §3.2): for every `K` there is `M > 0`
such that for all `L, H > 2 M` and all large `w`, every patch with at most `K` vertices, rules small
at width `w` and `s > 0` distinct stubs as legs has at most `2 ^ (2 w)` pieces `P_j` for `s` legs,
with `-L w ≤ e_j ≤ (H + M) w`, rules small at width `1000 (K + 1) w`, and rules small at width
`1000 w` when `(-L + M) w < e_j < H w`, such that at every value `x` of the legs the partition
function of the patch expands as `(e_j, Z_j(x))` in the reading. -/
def PatchRule (φ : Reading) : Prop :=
  ∀ K : ℕ, ∃ M : ℕ, 0 < M ∧ ∀ L H : ℕ, 2 * M < L → 2 * M < H →
    ∀ᶠ w in atTop, ∀ (V : Type) [Fintype V], Fintype.card V ≤ K →
      ∀ (G : PortMap V) (ρ : V → LocalRule), (∀ v, (ρ v).Small w) →
        ∀ (s : ℕ), 0 < s → ∀ leg : Fin s → V × Fin 4, Function.Injective leg →
          (∀ i, G.partner (leg i) = leg i) →
          ∃ (c : ℕ) (P : Fin c → Piece s), c ≤ 2 ^ (2 * w) ∧
            (∀ j, -(L : ℤ) * w ≤ (P j).exponent ∧ (P j).exponent ≤ ((H : ℤ) + M) * w ∧
              (∀ v, ((P j).rule v).Small (1000 * (K + 1) * w)) ∧
              ((-(L : ℤ) + M) * w < (P j).exponent → (P j).exponent < (H : ℤ) * w →
                ∀ v, ((P j).rule v).Small (1000 * w))) ∧
            ∀ x : Fin s → ℕ × ℕ,
              φ.Expands (G.partitionFunction ρ leg x) (fun j => (P j).exponent)
                (fun j => (P j).value x)

/-! ## Conventions: sockets, kits, decks and compressions -/

section Sockets

variable {R κ V : Type*}

/-- The multiset of the sockets of a multiset of records, four for each record. -/
def sockets (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Multiset (κ × κ) :=
  μ.bind fun r => (Finset.univ : Finset (Fin 4)).val.map (sock r)

/-- Balance: the multiset of all the sockets is unchanged by reversing every socket. -/
def Balanced (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Prop :=
  (sockets sock μ).map Prod.swap = sockets sock μ

/-- The records `r v` placed at the vertices are realised by `G` when the socket at the partner of
every dart is the reverse of the socket at the dart. -/
def PortMap.Realises (G : PortMap V) (sock : R → Fin 4 → κ × κ) (r : V → R) : Prop :=
  ∀ d : V × Fin 4, sock (r (G.partner d).1) (G.partner d).2 = (sock (r d.1) d.2).swap

/-- The assembly condition (NoPatchRuleByDiagonalization §3.3): whenever at least one record, and
at most one record at the terminal `0`, are placed at the vertices of a finite set and realised by
a port map, distinct darts carry distinct sockets and the map is a panel for the terminals of the
records. -/
def Assembles {b : ℕ} {R κ : Type} (terminal : R → Option (Fin b)) (sock : R → Fin 4 → κ × κ) :
    Prop :=
  ∀ (V : Type) [Fintype V] (f : V → R) (G : PortMap V), Nonempty V →
    (∀ v w, IsRootMark (terminal (f v)) → IsRootMark (terminal (f w)) → v = w) →
    G.Realises sock f →
      Function.Injective (fun d : V × Fin 4 => sock (f d.1) d.2) ∧
        G.IsPanel fun v => terminal (f v)

/-- A configuration at `x` (NoPatchRuleByDiagonalization §3.4): a balanced finite multiset of
records with exactly one record at the terminal `0` and the bit `x i` at every record at the
terminal `i`. -/
def IsConfiguration {b : ℕ} (terminal : R → Option (Fin b)) (bit : R → Bool)
    (sock : R → Fin 4 → κ × κ) (x : Fin b → Bool) (m : Multiset R) : Prop :=
  Balanced sock m ∧ (m.filter fun r => IsRootMark (terminal r)).card = 1 ∧
    ∀ r ∈ m, ∀ i, terminal r = some i → bit r = x i

end Sockets

/-- A kit with heat on `b` terminals over `Δ` (NoPatchRuleByDiagonalization §3.3), without its
assembly condition (`Kit.Assembles`): a set of keys and finitely many records, each with a terminal
or none, a bit, a weight in `{-1, 0, 1}`, charges in `ℤ ^ Δ`, a heat and a socket at each port. -/
structure Kit (b : ℕ) (Δ : Type) where
  /-- The keys. -/
  Key : Type
  /-- The records. -/
  Rec : Type
  [fintype : Fintype Rec]
  /-- The terminal of a record, if any. -/
  terminal : Rec → Option (Fin b)
  /-- The bit of a record. -/
  bit : Rec → Bool
  /-- The weight of a record. -/
  weight : Rec → ℤ
  weight_mem : ∀ r, weight r ∈ ({-1, 0, 1} : Set ℤ)
  /-- The charges of a record. -/
  charge : Rec → Δ → ℤ
  /-- The heat of a record. -/
  heat : Rec → ℕ
  /-- The socket of a record at a port. -/
  sock : Rec → Fin 4 → Key × Key

attribute [instance] Kit.fintype

namespace Kit

variable {b : ℕ} {Δ : Type} (U : Kit b Δ)

/-- The assembly condition of a kit. -/
def Assembles : Prop := _root_.TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII.Assembles
  U.terminal U.sock

/-- The configurations of a kit at `x`. -/
def IsConfig (x : Fin b → Bool) (m : Multiset U.Rec) : Prop :=
  IsConfiguration U.terminal U.bit U.sock x m

/-- The cost of a multiset of records: the sum of their charges. -/
def cost (m : Multiset U.Rec) : Δ → ℤ := (m.map U.charge).sum

/-- The weight of a multiset of records: the product of their weights. -/
def weightOf (m : Multiset U.Rec) : ℤ := (m.map U.weight).prod

/-- `U` refines `L` (NoPatchRuleByDiagonalizationPartVII §3.1): by a projection `π` that keeps
terminals, bits, charges, heats and weights and sends reverse sockets to reverse sockets, such that
every configuration of `L` at every `x` is the image of exactly one configuration of `U` at `x`. -/
def Refines (L : Kit b Δ) : Prop :=
  ∃ π : U.Rec → L.Rec,
    (∀ r, L.terminal (π r) = U.terminal r ∧ L.bit (π r) = U.bit r ∧
      L.charge (π r) = U.charge r ∧ L.heat (π r) = U.heat r ∧ L.weight (π r) = U.weight r) ∧
    (∀ r i r' i', U.sock r i = (U.sock r' i').swap → L.sock (π r) i = (L.sock (π r') i').swap) ∧
    ∀ x c, L.IsConfig x c → ∃! u, U.IsConfig x u ∧ u.map π = c

end Kit

/-- A deck on `b` terminals over `Δ` (NoPatchRuleByDiagonalization §3.3), without its assembly
condition: the data of a kit with heat except the weights, and a local rule with weights in
`{-1, 0, 1}` at each record. -/
structure Deck (b : ℕ) (Δ : Type) where
  /-- The keys. -/
  Key : Type
  /-- The records. -/
  Rec : Type
  [fintype : Fintype Rec]
  /-- The terminal of a record, if any. -/
  terminal : Rec → Option (Fin b)
  /-- The bit of a record. -/
  bit : Rec → Bool
  /-- The charges of a record. -/
  charge : Rec → Δ → ℤ
  /-- The heat of a record. -/
  heat : Rec → ℕ
  /-- The socket of a record at a port. -/
  sock : Rec → Fin 4 → Key × Key
  /-- The local rule of a record. -/
  rule : Rec → LocalRule
  rule_weight : ∀ r y, (rule r).weight y ∈ ({-1, 0, 1} : Set ℤ)

attribute [instance] Deck.fintype

namespace Deck

variable {b : ℕ} {Δ : Type} (L : Deck b Δ)

/-- The assembly condition of a deck. -/
def Assembles : Prop := _root_.TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII.Assembles
  L.terminal L.sock

/-- The structural configurations of a deck at `x`. -/
def IsStructConfig (x : Fin b → Bool) (m : Multiset L.Rec) : Prop :=
  IsConfiguration L.terminal L.bit L.sock x m

/-- The full kit of a deck: the records `(r, y)`, `y` a state of the rule of `r`, with the
terminal, bit, charges and heat of `r`, the weight of `y`, and at the port `i` the socket made of
the socket of `r` and the message of `y` at `i`. -/
def fullKit : Kit b Δ where
  Key := L.Key × ℕ
  Rec := Σ r : L.Rec, (L.rule r).State
  terminal p := L.terminal p.1
  bit p := L.bit p.1
  weight p := (L.rule p.1).weight p.2
  weight_mem p := L.rule_weight p.1 p.2
  charge p := L.charge p.1
  heat p := L.heat p.1
  sock p i := (((L.sock p.1 i).1, ((L.rule p.1).message p.2 i).1),
    ((L.sock p.1 i).2, ((L.rule p.1).message p.2 i).2))

end Deck

/-- A cut deck with rate `ρ` and cap `K` (NoPatchRuleByDiagonalizationPartVII §9.1): a deck with
names and parts of its records and a peer of every key, the peer of the first key of the socket of
a record at any port being its part, such that whenever a structural configuration is realised by
a port map on a finite set, the names are injective and the parts form a cut of shrink `ρ` and
block size `K` for them. -/
structure CutDeck (b : ℕ) (Δ : Type) (ρ K : ℕ) extends Deck b Δ where
  /-- The part names. -/
  PartName : Type
  /-- The name of a record. -/
  name : Rec → PartName
  /-- The part of a record. -/
  part : Rec → PartName
  /-- The peer of a key. -/
  peer : Key → PartName
  peer_fst : ∀ r i, peer (sock r i).1 = part r
  guarantee : ∀ (V : Type) [Fintype V] (x : Fin b → Bool) (f : V → Rec) (G : PortMap V),
    IsConfiguration terminal bit sock x ((Finset.univ : Finset V).val.map f) →
      G.Realises sock f →
        Function.Injective (fun v => name (f v)) ∧
          G.IsCut ρ K (fun v => name (f v)) (fun v => part (f v))

/-- A cost gate on `Δ` (NoPatchRuleByDiagonalization §3.4): slopes, limits and a coordinate `τ`. -/
structure CostGate (Δ : Type) where
  /-- The slopes `g`. -/
  slope : Δ → ℤ
  /-- The limits `l`. -/
  limit : Δ → ℤ
  /-- The exponent coordinate `τ`. -/
  τ : Δ

namespace CostGate

variable {Δ : Type} (Γ : CostGate Δ)

/-- The gate accepts `(j, c)` when `c δ + g δ · j ≤ l δ` for every `δ`. -/
def Accepts (j : ℤ) (c : Δ → ℤ) : Prop := ∀ δ, c δ + Γ.slope δ * j ≤ Γ.limit δ

/-- The coefficient `κ_φ(j, c)`: `ω_φ(j + c τ)` if the gate accepts `(j, c)`, and `0` otherwise. -/
def coeff (φ : Reading) (j : ℤ) (c : Δ → ℤ) : ℝ :=
  if Γ.Accepts j c then φ.weight (j + c Γ.τ) else 0

end CostGate

/-- The bundle value of kits `K i` at bits `x i` and `j`: the sum, over the tuples of
configurations `c i` of `K i` at `x i`, of `κ_φ(j, Σ_i cost(c i)) · Π_i weight(c i)`. For kits
satisfying the assembly condition the sum is finite (NoPatchRuleByDiagonalization §3.4). -/
def bundleValue (φ : Reading) {Δ I : Type} [Fintype I] {b : I → ℕ} (Γ : CostGate Δ)
    (K : ∀ i, Kit (b i) Δ) (x : ∀ i, Fin (b i) → Bool) (j : ℤ) : ℝ :=
  ∑ᶠ c : (∀ i, {m : Multiset (K i).Rec // (K i).IsConfig (x i) m}),
    Γ.coeff φ j (∑ i, (K i).cost (c i).1) * ((∏ i, (K i).weightOf (c i).1 : ℤ) : ℝ)

/-- A slab with `b` terminals (NoPatchRuleByDiagonalization §3.4): a panel with `b` terminals with a
local rule at each vertex and a bit for every state at every vertex. -/
structure Slab (b : ℕ) where
  /-- The vertices. -/
  V : Type
  [fintype : Fintype V]
  /-- The port map. -/
  map : PortMap V
  /-- The terminals. -/
  terminal : V → Option (Fin b)
  panel : map.IsPanel terminal
  /-- The local rules. -/
  rule : V → LocalRule
  /-- The bit of a state. -/
  bit : ∀ v, (rule v).State → Bool

attribute [instance] Slab.fintype

namespace Slab

variable {b : ℕ} (S : Slab b)

/-- The value `S(x)`: the closed partition function over the choices in which every terminal
vertex is in a state with the bit of `x` at its terminal. -/
def value (x : Fin b → Bool) : ℤ :=
  ∑ y : (∀ v, (S.rule v).State),
    if (∀ d : S.V × Fin 4,
          (S.rule (S.map.partner d).1).message (y (S.map.partner d).1) (S.map.partner d).2 =
            ((S.rule d.1).message (y d.1) d.2).swap) ∧
        ∀ v i, S.terminal v = some i → S.bit v (y v) = x i
    then ∏ v, (S.rule v).weight (y v) else 0

/-- The slab is within size `n` and width `w`: at most `n` vertices, every rule small at `w`. -/
def Within (n w : ℕ) : Prop := Fintype.card S.V ≤ n ∧ ∀ v, (S.rule v).Small w

end Slab

/-- A compression with parameters `z, t` in reading `φ` of a family of slabs
(NoPatchRuleByDiagonalization §3.4): a finite `Δ` with `#Δ ≤ B(1)`, a cost gate with `|g| ≤ 1` and
`|l| ≤ D`, and kits with at most `2 ^ B(t + 100)` records and keys and charges at most `2 ^ B(1)`,
such that for every finite family of indices with at most `N · B(z)` terminals in all, all bits and
every `j ≤ 0`, `ω_φ(j) · Π_i S(x_i)` is `err(N · B(z) · B(1))`-near the bundle value, and every
accepted tuple of configurations has at most `N · B(z) · B(1)` records and exponent in `[-D, 0]`. -/
def HasCompression (φ : Reading) (s : Scale) (z t : ℕ) {A : Type} {b : A → ℕ}
    (S : ∀ a, Slab (b a)) : Prop :=
  ∃ (Δ : Type) (_ : Fintype Δ) (Γ : CostGate Δ) (K : ∀ a, Kit (b a) Δ),
    Fintype.card Δ ≤ s.B 1 ∧ (∀ δ, |Γ.slope δ| ≤ 1 ∧ |Γ.limit δ| ≤ (s.D : ℤ)) ∧
    (∀ a, (K a).Assembles ∧ Fintype.card (K a).Rec ≤ 2 ^ s.B (t + 100) ∧
      Finite (K a).Key ∧ Nat.card (K a).Key ≤ 2 ^ s.B (t + 100) ∧
      ∀ r δ, |(K a).charge r δ| ≤ 2 ^ s.B 1) ∧
    ∀ (I : Type) [Fintype I] (a : I → A), ∑ i, b (a i) ≤ s.N * s.B z →
      ∀ (x : ∀ i, Fin (b (a i)) → Bool) (j : ℤ), j ≤ 0 →
        φ.Near (err (s.N * s.B z * s.B 1)) (φ.weight j * ∏ i, ((S (a i)).value (x i) : ℝ))
            (bundleValue φ Γ (fun i => K (a i)) x j) ∧
          ∀ c : (∀ i, {m : Multiset (K (a i)).Rec // (K (a i)).IsConfig (x i) m}),
            Γ.Accepts j (∑ i, (K (a i)).cost (c i).1) →
              ∑ i, Multiset.card (c i).1 ≤ s.N * s.B z * s.B 1 ∧
                -(s.D : ℤ) ≤ j + (∑ i, (K (a i)).cost (c i).1) Γ.τ ∧
                j + (∑ i, (K (a i)).cost (c i).1) Γ.τ ≤ 0

/-- The compression property `CP_φ` (NoPatchRuleByDiagonalization §3.4): for all `p, z` and
`t ≥ 100` there is `T₀` such that at every scale with `T ≥ T₀` every family of slabs, each with at
least one terminal, within size `B(p)` and width `B(t)`, has a compression. -/
def CompressionProperty (φ : Reading) : Prop :=
  ∀ p z t : ℕ, 100 ≤ t → ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T →
    ∀ (A : Type) (b : A → ℕ) (S : ∀ a, Slab (b a)), (∀ a, 1 ≤ b a) →
      (∀ a, (S a).Within (s.B p) (s.B t)) → HasCompression φ s z t S

/-! ## Layer 1: Invariants and accounting -/

/-- `U` is well at `(K, w, Z, A)` (README 1.1): its configurations have at most `A` records, every
heat is at most `K`, every charge has absolute value at most `Z`, and for every `h` at most
`2 ^ ((h + 1) w)` records have heat at most `h`. -/
def Kit.Well {b : ℕ} {Δ : Type} (U : Kit b Δ) (K w Z A : ℕ) : Prop :=
  (∀ x m, U.IsConfig x m → Multiset.card m ≤ A) ∧ (∀ r, U.heat r ≤ K) ∧
    (∀ r δ, |U.charge r δ| ≤ Z) ∧
    ∀ h : ℕ, (Finset.univ.filter fun r => U.heat r ≤ h).card ≤ 2 ^ ((h + 1) * w)

/-- A cut deck with cap `K` is ready at `(w, Z, A)` (README 1.2): its structural configurations
have at most `A` records, heats are at most `K`, charges at most `Z` in absolute value,
`(#records + 2) ^ K ≤ 2 ^ w`, every rule is small at width `(K + 1) · 2 w`, the rule of a record of
heat `0` is small at width `2 w`, and the rule of a record `r` has at most `2 ^ ((heat r + 1) w)`
states. -/
def CutDeck.Ready {b : ℕ} {Δ : Type} {ρ K : ℕ} (L : CutDeck b Δ ρ K) (w Z A : ℕ) : Prop :=
  (∀ x m, L.IsStructConfig x m → Multiset.card m ≤ A) ∧ (∀ r, L.heat r ≤ K) ∧
    (∀ r δ, |L.charge r δ| ≤ Z) ∧ (Fintype.card L.Rec + 2) ^ K ≤ 2 ^ w ∧
    (∀ r, (L.rule r).Small ((K + 1) * (2 * w))) ∧ (∀ r, L.heat r = 0 → (L.rule r).Small (2 * w)) ∧
    ∀ r, Fintype.card (L.rule r).State ≤ 2 ^ ((L.heat r + 1) * w)

/-- The overhead of a reset (README 1.3): `(ℓ (4 ℓ) ^ 4 + 2) ^ K` with
`ℓ = (A + 1) · 2 (K + 1) · (2 Z + 1) ^ d · (2 A + 2) ^ 1000 · (A + 2) ^ σ`. -/
def overhead (K σ A Z d : ℕ) : ℕ :=
  let ℓ := (A + 1) * (2 * (K + 1)) * (2 * Z + 1) ^ d * (2 * A + 2) ^ 1000 * (A + 2) ^ σ
  (ℓ * (4 * ℓ) ^ 4 + 2) ^ K

/-! ## Layer 2: The reset -/

/-- **The reset theorem** (README 2.3). Given panel certificates, let `U` be a kit with heat on
`b ≥ 1` terminals over a finite `Δ`, well at `(K, w, Z, A)` with `w ≥ 4` and `b ≤ A`, and let some
separator scheme for `(A, ρ, K)` have at most `(A + 2) ^ σ` letters, with
`overhead(K, σ, A, Z, #Δ) ≤ 2 ^ w`. Then some cut deck with rate `ρ` and cap `K`, ready at
`(w, Z, A)`, has a full kit that refines `U`. -/
theorem reset (hPC : PanelCertClass) {b : ℕ} {Δ : Type} [Fintype Δ] (U : Kit b Δ)
    (hU : U.Assembles) (hb : 1 ≤ b) {K w Z A ρ σ : ℕ} (hwell : U.Well K w Z A) (hw : 4 ≤ w)
    (hbA : b ≤ A) (hS : ∃ S : SeparatorScheme A ρ K, Fintype.card S.Letter ≤ (A + 2) ^ σ)
    (hover : overhead K σ A Z (Fintype.card Δ) ≤ 2 ^ w) :
    ∃ L : CutDeck b Δ ρ K, L.Assembles ∧ L.Ready w Z A ∧ L.fullKit.Refines U := by
  sorry

/-! ## Layer 4: Clipping a product of expansions -/

/-- The clipping predicate `Clip(B, L, w, N; d, e)` (README 4.1): `-L w N ≤ d`,
`B · #{i : 2 e_i ≤ -L w} ≤ N` and `d + Σ_i e_i ≤ 0`. -/
def Clip {I : Type*} [Fintype I] (B L w N : ℕ) (d : ℤ) (e : I → ℤ) : Prop :=
  -((L * w * N : ℕ) : ℤ) ≤ d ∧
    B * (Finset.univ.filter fun i => 2 * e i ≤ -((L * w : ℕ) : ℤ)).card ≤ N ∧
    d + ∑ i, e i ≤ 0

/-- **Clipping in the dyadic reading** (README 4.3). Let `B, w ≥ 1`, `8 B (C + 2) ≤ L`, `d ≤ 0`
and `#I ≤ N`, and for each `i` let `x i = Σ_j 2 ^ (e i j) · v i j` over a finite `J i` with
`#J i ≤ 2 ^ (C w)`, `|x i| ≤ 2 ^ (C w)` and `|v i j| ≤ 2 ^ (C w)`. Then `2 ^ d · Π_i x i` is
`err(C w N)`-near modulo `2` to the sum of `2 ^ (d + Σ_i e i (j i)) · Π_i v i (j i)` over the
tuples `j` with `Clip(B, L, w, N; d, (e i (j i))_i)`. -/
theorem clip_dyadic {I : Type*} [Fintype I] {J : I → Type*} [∀ i, Fintype (J i)]
    {B C L w N : ℕ} (hB : 1 ≤ B) (hw : 1 ≤ w) (hL : 8 * B * (C + 2) ≤ L) {d : ℤ} (hd : d ≤ 0)
    (hI : Fintype.card I ≤ N) (hJ : ∀ i, Fintype.card (J i) ≤ 2 ^ (C * w)) (x : I → ℝ)
    (hx : ∀ i, |x i| ≤ 2 ^ (C * w)) (e v : ∀ i, J i → ℤ) (hv : ∀ i j, |v i j| ≤ 2 ^ (C * w))
    (hxe : ∀ i, x i = ∑ j, (2 : ℝ) ^ e i j * (v i j : ℝ)) :
    Reading.dyadic.Near (err (C * w * N)) ((2 : ℝ) ^ d * ∏ i, x i)
      (∑ j : (∀ i, J i), if Clip B L w N d (fun i => e i (j i))
        then (2 : ℝ) ^ (d + ∑ i, e i (j i)) * ∏ i, (v i (j i) : ℝ) else 0) := by
  sorry

/-- **Clipping in every reading** (README 4.4). In the setting of `clip_dyadic` with integer
factors `x i` that expand as `(e i j, v i j)_j` in the reading `φ`, `ω_φ(d) · Π_i x i` is
`err(C w N)`-near in `φ` to the sum of `ω_φ(d + Σ_i e i (j i)) · Π_i v i (j i)` over the tuples
`j` with `Clip(B, L, w, N; d, (e i (j i))_i)`. -/
theorem clip_expands (φ : Reading) {I : Type*} [Fintype I] {J : I → Type*} [∀ i, Fintype (J i)]
    {B C L w N : ℕ} (hB : 1 ≤ B) (hw : 1 ≤ w) (hL : 8 * B * (C + 2) ≤ L) {d : ℤ} (hd : d ≤ 0)
    (hI : Fintype.card I ≤ N) (hJ : ∀ i, Fintype.card (J i) ≤ 2 ^ (C * w)) (x : I → ℤ)
    (hx : ∀ i, |x i| ≤ 2 ^ (C * w)) (e v : ∀ i, J i → ℤ) (hv : ∀ i j, |v i j| ≤ 2 ^ (C * w))
    (hxe : ∀ i, φ.Expands (x i) (e i) (v i)) :
    φ.Near (err (C * w * N)) (φ.weight d * ∏ i, (x i : ℝ))
      (∑ j : (∀ i, J i), if Clip B L w N d (fun i => e i (j i))
        then φ.weight (d + ∑ i, e i (j i)) * ∏ i, (v i (j i) : ℝ) else 0) := by
  sorry

/-! ## Layer 5: Parameters, the extended gate and tariffs -/

/-- Parameters (README 5.1): natural numbers `a ≥ 1`, `K ≥ 1` and `M`. -/
structure Params where
  /-- The volume factor `a`. -/
  a : ℕ
  /-- The cap `K`. -/
  K : ℕ
  /-- The constant `M` of the patch rule. -/
  M : ℕ
  one_le_a : 1 ≤ a
  one_le_K : 1 ≤ K

namespace Params

variable (P : Params)

/-- `q = 4 a (K + 1)`. -/
def q : ℕ := 4 * P.a * (P.K + 1)

/-- `β = 48 a K q ^ K`. -/
def beta : ℕ := 48 * P.a * P.K * P.q ^ P.K

/-- `γ = 2 β`. -/
def gamma : ℕ := 2 * P.beta

/-- `F = 1000 (K + 1)`. -/
def F : ℕ := 1000 * (P.K + 1)

/-- `C = 12 K F + 2 F + 4`. -/
def C : ℕ := 12 * P.K * P.F + 2 * P.F + 4

/-- `λ = max(8 γ (C + 2), 2 M + 1)`. -/
def lam : ℕ := max (8 * P.gamma * (P.C + 2)) (2 * P.M + 1)

/-- `η = 2 γ λ`. -/
def eta : ℕ := 2 * P.gamma * P.lam

/-- `depth(w, N) = 2 λ · 2 w · N`. -/
def depth (w N : ℕ) : ℕ := 2 * P.lam * (2 * w) * N

end Params

/-! ## Layer 6: Alternatives and the catalog of a round -/

/-- The expansion clause `E(K, M, λ', η', W)` of the patch rule (README 6.2): every patch with at
most `K` vertices, rules small at width `W` and `s > 0` distinct stubs as legs has at most
`2 ^ (2 W)` pieces `P_j` for `s` legs, with `-λ' W ≤ e_j ≤ (η' + M) W`, rules small at width
`1000 (K + 1) W`, and rules small at width `1000 W` when `(-λ' + M) W < e_j < η' W`, such that at
every value `x` of the legs the partition function of the patch expands as `(e_j, Z_j(x))`. -/
def ExpansionClause (φ : Reading) (K M lam eta W : ℕ) : Prop :=
  ∀ (V : Type) [Fintype V], Fintype.card V ≤ K →
    ∀ (G : PortMap V) (ρ : V → LocalRule), (∀ v, (ρ v).Small W) →
      ∀ (s : ℕ), 0 < s → ∀ leg : Fin s → V × Fin 4, Function.Injective leg →
        (∀ i, G.partner (leg i) = leg i) →
        ∃ (c : ℕ) (P : Fin c → Piece s), c ≤ 2 ^ (2 * W) ∧
          (∀ j, -(lam : ℤ) * W ≤ (P j).exponent ∧ (P j).exponent ≤ ((eta : ℤ) + M) * W ∧
            (∀ v, ((P j).rule v).Small (1000 * (K + 1) * W)) ∧
            ((-(lam : ℤ) + M) * W < (P j).exponent → (P j).exponent < (eta : ℤ) * W →
              ∀ v, ((P j).rule v).Small (1000 * W))) ∧
          ∀ x : Fin s → ℕ × ℕ,
            φ.Expands (G.partitionFunction ρ leg x) (fun j => (P j).exponent)
              (fun j => (P j).value x)

/-! ## Layer 7: The output of a correct catalog -/

/-- `buffer(w) = K q ^ K + γ + (η + M) · 2 w` (README 7.3). -/
def Params.buffer (P : Params) (w : ℕ) : ℕ := P.K * P.q ^ P.K + P.gamma + (P.eta + P.M) * (2 * w)

/-! ## Layer 10: The schedule and the plan -/

/-- `area(r) = 12 ^ r · B(p)`. -/
def Scale.area (s : Scale) (p r : ℕ) : ℕ := 12 ^ r * s.B p

/-- `width(r) = 4096 ^ r · B(t + 1)`. -/
def Scale.width (s : Scale) (t r : ℕ) : ℕ := 4096 ^ r * s.B (t + 1)

/-- `dim(r) = 1 + 4 r`. -/
def dim (r : ℕ) : ℕ := 1 + 4 * r

namespace Params

variable (P : Params)

/-- `cap(r) = (K + 2) ^ r · B(t + 50)`. -/
def cap (s : Scale) (t r : ℕ) : ℕ := (P.K + 2) ^ r * s.B (t + 50)

/-- `quota(r) = a ^ (T - r) · N · B(z) · B(1)`. -/
def quota (s : Scale) (z r : ℕ) : ℕ := P.a ^ (s.T - r) * s.N * s.B z * s.B 1

/-- The plan `(p, z, t, σ)` at a scale (README 10.1): its eleven conditions. -/
def Plan (φ : Reading) (s : Scale) (p z t σ : ℕ) : Prop :=
  P.a = 2 ^ (p + 1) ∧
  4 * P.a * P.K ≤ s.B 1 ∧
  s.B p * 2 ^ s.B t ≤ 2 ^ s.B (t + 1) ∧
  12 * P.K ≤ s.B (t + 1) ∧
  P.buffer (s.width t s.T) ≤ s.B (t + 50) ∧
  P.depth (s.width t s.T) (P.quota s z 0) ≤ s.D ∧
  overhead P.K σ (s.area p s.T) (P.cap s t s.T) (dim s.T) ≤ 2 ^ s.B (t + 1) ∧
  (∀ W, s.B (t + 1) ≤ W → ExpansionClause φ P.K P.M P.lam P.eta (2 * W)) ∧
  dim s.T ≤ s.B 1 ∧
  (P.K + 1) * s.width t s.T + 3 ≤ s.B (t + 100) ∧
  P.cap s t s.T ≤ 2 ^ s.B 1

end Params

/-! ## Layer 12: The plan at large scales -/

/-- **The plan holds at large scales** (README 12.1). Let parameters with `a = 2 ^ (p + 1)` be
given, and suppose that `E(K, M, λ, η, W)` holds for all large `W`. Then for all `z, t, σ` there is
`T₀` such that the plan `(p, z, t, σ)` holds at every scale with `T ≥ T₀`. -/
theorem plan_eventually (φ : Reading) (P : Params) {p : ℕ} (ha : P.a = 2 ^ (p + 1))
    (hE : ∀ᶠ W in atTop, ExpansionClause φ P.K P.M P.lam P.eta W) (z t σ : ℕ) :
    ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T → P.Plan φ s p z t σ := by
  sorry

/-! ## Layer 13: The patch rule implies compression -/

/-- **The compression input** (README 13.1), the input `(I2_φ)` of NoPatchRuleByDiagonalization
§4.3. Given panel certificates, open lifts, sparse minors and bounded-scale separators, in every
reading the patch rule implies the compression property. -/
theorem compression_input (φ : Reading) (hPC : PanelCertClass) (hOL : OpenLiftClass)
    (hSR : SparseMinorClass) (hCS : SeparatorClass) : PatchRule φ → CompressionProperty φ := by
  sorry

/-- **Compression for every `t`** (README 13.2). Given the four classes, if the patch rule holds in
`φ`, then for all `p, z, t` there is `T₀` such that at every scale with `T ≥ T₀` every family of
slabs, each with at least one terminal, within size `B(p)` and width `B(t)`, has a compression with
parameters `z` and `t` in `φ`. -/
theorem compression_every_t (φ : Reading) (hPC : PanelCertClass) (hOL : OpenLiftClass)
    (hSR : SparseMinorClass) (hCS : SeparatorClass) (hPR : PatchRule φ) (p z t : ℕ) :
    ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T →
      ∀ (A : Type) (b : A → ℕ) (S : ∀ a, Slab (b a)), (∀ a, 1 ≤ b a) →
        (∀ a, (S a).Within (s.B p) (s.B t)) → HasCompression φ s z t S := by
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartVIII
