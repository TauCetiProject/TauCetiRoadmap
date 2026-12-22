module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Int.Bitwise
public import Mathlib.Data.Nat.Log
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Order.Filter.AtTopBot.Defs

/-!
# No patch rule by diagonalization: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the definitions they need. Tau Ceti
has none of these objects, so nothing is imported from it.

Stated here, for a reading `φ` that is dyadic or modulo an integer `m ≥ 2`:

* the patch rule fails in every reading (README 5.2, `not_patchRule`);
* the diagonal: the host diagonal, phase A and phase B do not all hold in a reading (README 5.1(a),
  `not_hostDiagonal_and_phaseA_and_phaseB`);
* sockets: records with an ordered pair of keys at each of the four ports of the vertices of a
  finite set are realised by some port map exactly when their multiset is balanced
  (README 3.3(a)(i), `balanced_iff_exists_realises`), a lemma of the formats whose proof needs a
  matching of darts.

The objects of ArithmeticTensorPricesPartII §8.1 and PlanarPricesInPositiveCharacteristic §2.1 that
these statements use (scales, derivability, presentations, soups, hosts, wirings, port maps, local
rules, partition functions, disks and the patch rule) are restated here with the reading as a
parameter, as README Layers 1–3 define them; a roadmap file cannot import another.

Not restated: the conditional failure of README 5.1(b). Given `not_hostDiagonal_and_phaseA_and_phaseB`
it is the composition of its hypotheses, the four inputs of README 4.3, and stating those needs the
seven classes of README 4.1 (open lifts, limited and sparse maps, name, sum and separator schemes,
panel certificates, graded budgets and mesoscopic separators of PlanarPricesInPositiveCharacteristic
§2.2) and the compression property of README 3.4 (kits with their assembly condition,
configurations, cost gates, bundle values and slabs), whose restatement is not needed by any
statement above. The other targets of the README are not restated here either: the API of
README 1.1 and 1.4; the comparison with the circle, the calculus and the API of nearness
(README 1.2); the existence of large scales (README 1.3); the facts on flows of README 2.1, with its
open lifts and panels, the comparisons with combinatorial maps and minors of README 2.2, and the
cuts of README 2.3; the regrouping by pins of README 3.1(a), a regrouping of a finite sum, and the
instances of README 3.1(b); the instances of README 3.2; the uniqueness half of the socket theorem,
README 3.3(a)(ii), which follows at once from the distinctness of the sockets, and the full kits of
decks, README 3.3(b); the instances of README 3.4; looms (README 3.5); the instances of
README 4.2(a) and the pin form of the diagonal, README 4.2(b); the relations of README 4.3(a) and
(b); and the Checks.
-/

@[expose] public section

noncomputable section

open Classical Filter

namespace TauCetiRoadmap.NoPatchRuleByDiagonalization

/-! ## Layer 1: Readings, nearness, scales and the bit language -/

/-- A reading (README 1.1): the dyadic reading, or the reading modulo an integer `m ≥ 2`. -/
inductive Reading
  /-- The dyadic reading: exponent weights `2 ^ e`, modulus `2`. -/
  | dyadic
  /-- The reading modulo `m`: exponent weights `[e = 0]`, modulus `m`. -/
  | modulo (m : ℕ) (hm : 2 ≤ m)

namespace Reading

/-- The exponent weight `ω_φ(e)` (README 1.1): `2 ^ e` in the dyadic reading and `[e = 0]`
modulo `m`. -/
def weight : Reading → ℤ → ℝ
  | dyadic, e => (2 : ℝ) ^ e
  | modulo _ _, e => if e = 0 then 1 else 0

/-- The modulus `μ_φ` (README 1.1): `2` in the dyadic reading and `m` modulo `m`. -/
def modulus : Reading → ℕ
  | dyadic => 2
  | modulo m _ => m

/-- Expansion (README 1.1): `x` expands as the family `(e j, v j)` when `x = Σ_j 2 ^ e j · v j` in
`ℝ` (dyadic), resp. when every `e j` is `0` and `x ≡ Σ_j v j` modulo `m`. -/
def Expands {J : Type*} [Fintype J] : Reading → ℤ → (J → ℤ) → (J → ℤ) → Prop
  | dyadic, x, e, v => (x : ℝ) = ∑ j, (2 : ℝ) ^ e j * (v j : ℝ)
  | modulo m _, x, e, v => (∀ j, e j = 0) ∧ (x : ZMod m) = ∑ j, (v j : ZMod m)

/-- Nearness in a reading (README 1.2): `u` is `ε`-near `u'` when `|u - u' - μ_φ z| ≤ ε` for some
integer `z`. -/
def Near (φ : Reading) (ε u u' : ℝ) : Prop :=
  ∃ z : ℤ, |u - u' - (φ.modulus : ℝ) * z| ≤ ε

end Reading

/-- A scale (README 1.3, as in ArithmeticTensorPricesPartII §8.1): natural numbers `f` and `T`
with `10 ^ 5000 ≤ f < T` and `T ^ f < 2 ^ T`. -/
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

/-- `L = B(10⁶)`, the length of a processor's word. -/
def L : ℕ := s.B (10 ^ 6)

/-- `N = 2 ^ L`, the number of processors. -/
def N : ℕ := 2 ^ s.L

/-- `n = B(10 ^ 1000)`, the number of bits on a cable. -/
def n : ℕ := s.B (10 ^ 1000)

/-- `D = N ^ 2`, the largest pin. -/
def D : ℕ := s.N ^ 2

/-- A processor: a word in `{0, 1} ^ L`. -/
abbrev Processor : Type := Fin s.L → Bool

/-- An input: a bit at every processor. -/
abbrev Input : Type := s.Processor → Bool

/-- The neighbour of `p` across the coordinate `j`: `p` with the bit at `j` changed. -/
def neighbour (p : s.Processor) (j : Fin s.L) : s.Processor :=
  Function.update p j (!p j)

/-- Cable contents of a processor: `n` bits on each of its `L` cables. -/
abbrev Cables : Type := Fin s.L → Fin s.n → Bool

/-- A wiring: the two ends of every cable read its bits in opposite orders. -/
def IsWiring (c : s.Processor → s.Cables) : Prop :=
  ∀ p j k, c p j k = c (s.neighbour p j) j k.rev

/-- The `L + 1` bits of a processor with its bit. -/
def inputBits : Set (s.Processor × Bool → Bool) :=
  Set.range (fun (j : Fin s.L) (pb : s.Processor × Bool) => pb.1 j) ∪ {fun pb => pb.2}

/-- The bits of the argument `(p, β, i, c)` of a host: the `L` bits of `p`, the bit `β`, the
binary digits of the pin `i` (`Nat.clog 2 (D + 1)` of them) and the `L · n` bits of `c`. -/
def argumentBits : Set (s.Processor × Bool × Fin (s.D + 1) × s.Cables → Bool) :=
  Set.range (fun (j : Fin s.L) a => a.1 j) ∪ {fun a => a.2.1} ∪
    Set.range (fun (i : Fin (Nat.clog 2 (s.D + 1))) a => (a.2.2.1 : ℕ).testBit i) ∪
    Set.range (fun (jk : Fin s.L × Fin s.n) a => a.2.2.2 jk.1 jk.2)

end Scale

section BitLanguage

variable {X : Type*}

/-- Derivability with width `w` and cost `k` (README 1.4, as in ArithmeticTensorPricesPartII
§8.1): at most `k` steps, each adding a Boolean function of at most `max 4 w` bits at hand (those
of `A`, the two constant bits and the bits added before), bring every bit of `E` to hand. -/
def Derivable (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (E : Set (X → Bool)) : Prop :=
  ∃ g : List (X → Bool), g.length ≤ k ∧
    (∀ i : Fin g.length, ∃ (a : ℕ) (_ : a ≤ max 4 w) (arg : Fin a → X → Bool)
        (f : (Fin a → Bool) → Bool),
        (∀ j, arg j ∈ A ∨ (∃ b : Bool, arg j = fun _ => b) ∨ arg j ∈ g.take i) ∧
          g.get i = fun x => f fun j => arg j x) ∧
    ∀ e ∈ E, e ∈ A ∨ (∃ b : Bool, e = fun _ => b) ∨ e ∈ g

/-- An integer-valued function is derivable when each of its two's-complement digits is, each by
its own derivation (README 1.4). -/
def IntDerivable (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (z : X → ℤ) : Prop :=
  ∀ i : ℕ, Derivable w A k {fun x => (z x).testBit i}

/-- A presentation of a set `Y` (README 1.4, as in ArithmeticTensorPricesPartII §8.1): an injective
map `Y → {0, 1} ^ I` with `I` finite. -/
structure Presentation (Y : Type*) where
  /-- The finite index set `I`. -/
  Index : Type
  [fintype : Fintype Index]
  /-- The map `Y → {0, 1} ^ I`. -/
  bits : Y → Index → Bool
  injective : Function.Injective bits

attribute [instance] Presentation.fintype

namespace Presentation

variable {Y : Type*} (P : Presentation Y)

/-- The presentation bits: the `I` coordinates read as bits on `Y`. -/
def bitSet : Set (Y → Bool) :=
  Set.range fun i y => P.bits y i

/-- Fastness: length at most `k`, and the indicator of the image derivable from the coordinate bits
with width `w` and cost `k`. -/
def Fast (w k : ℕ) : Prop :=
  Fintype.card P.Index ≤ k ∧
    Derivable w (Set.range fun (i : P.Index) (u : P.Index → Bool) => u i) k
      {fun u => decide (u ∈ Set.range P.bits)}

/-- Easy functions (README 1.4): every presentation bit of `g` is derivable with width `w` and cost
`k` from `A`. -/
def Easy (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (g : X → Y) : Prop :=
  ∀ i : P.Index, Derivable w A k {fun x => P.bits (g x) i}

/-- Emission (README 1.4): `q` is a sum of at most `k` slots, each an easy destination and a
derivable amount of absolute value at most `2 ^ k`. -/
def Emits (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (q : X → Y → ℤ) : Prop :=
  ∃ (J : Type) (_ : Fintype J), Fintype.card J ≤ k ∧
    ∃ (dst : J → X → Y) (amount : J → X → ℤ),
      (∀ j, P.Easy w A k (dst j)) ∧ (∀ j, IntDerivable w A k (amount j)) ∧
        (∀ j x, |amount j x| ≤ 2 ^ k) ∧ ∀ x, q x = ∑ j, Pi.single (dst j x) (amount j x)

end Presentation

end BitLanguage

/-! ## Layer 2: Port maps -/

/-- A port map on `V` (README Layer 2): an involution of the darts `V × {0, 1, 2, 3}`; a dart it
fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  involutive : Function.Involutive partner

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- Connectedness: any two vertices are joined by a chain of vertices, each holding a dart whose
partner lies at the next (so the map on the empty set is connected). -/
def Connected : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a b => ∃ i, (G.partner (a, i)).1 = b) v v'

/-- A flow exposed on a list `b` of darts with values in `ℚ²` (README 2.1): the four values at
every vertex sum to `0`, and `u(d') = -u(d)` for every dart `d` not in `b` with partner `d'`. -/
def IsFlow (b : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ b → u (G.partner d) = -u d

end PortMap

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p) = Σ_{i < j} wedge(p_i, p_j)`, twice the signed area of the closed polygon with these
edge vectors when they sum to `0`. -/
def area : List (ℚ × ℚ) → ℚ
  | [] => 0
  | p :: l => (l.map (wedge p)).sum + area l

/-- The total area of an assignment of vectors to the darts of a finite set: the sum of the areas
at the vertices, each read in port order. -/
def totalArea {V : Type*} [Fintype V] (u : V × Fin 4 → ℚ × ℚ) : ℚ :=
  ∑ v, area [u (v, 0), u (v, 1), u (v, 2), u (v, 3)]

namespace PortMap

variable {V : Type*} (G : PortMap V)

/-- `G` is a disk along `b` (README 2.1): every flow exposed on `b` has total area the area of its
list of values along `b`. -/
def IsDisk [Fintype V] (b : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow b u → totalArea u = area (b.map u)

end PortMap

/-! ## Layer 3: Values in a reading -/

/-- A soup at a scale (README 3.1, as in ArithmeticTensorPricesPartII §8.1). -/
structure Soup (s : Scale) where
  /-- Rows. -/
  Row : Type
  /-- Coordinates. -/
  Coord : Type
  /-- Keys. -/
  Key : Type
  [rowFintype : Fintype Row]
  [coordFintype : Fintype Coord]
  [keyFintype : Fintype Key]
  /-- The charges of the rows. -/
  charge : Row → Coord → ℤ
  /-- The charges of the processors with their bits. -/
  extCharge : s.Processor → Bool → Coord → ℤ
  /-- The threshold, `0` or `1`, at each coordinate. -/
  threshold : Coord → Bool
  /-- The exponent of a row. -/
  exponent : Row → ℤ
  /-- The weight of a row, in `{-1, 0, 1}`. -/
  weight : Row → ℤ
  weight_mem : ∀ r, weight r ∈ ({-1, 0, 1} : Set ℤ)
  /-- The key of a row. -/
  key : Row → Key
  /-- The cap. -/
  cap : ℕ

attribute [instance] Soup.rowFintype Soup.coordFintype Soup.keyFintype

namespace Soup

variable {s : Scale} (S : Soup s)

/-- The exponent sum `e(μ)` of a multiset of rows. -/
def exponentSum (μ : Multiset S.Row) : ℤ := (μ.map S.exponent).sum

/-- Validity at an input `x`: at most `cap` rows, `-D ≤ e(μ) ≤ 0`, and at every coordinate the
charges of the rows and of the processors with their bits sum to at most the threshold. -/
def Valid (x : s.Input) (μ : Multiset S.Row) : Prop :=
  μ.card ≤ S.cap ∧ -(s.D : ℤ) ≤ S.exponentSum μ ∧ S.exponentSum μ ≤ 0 ∧
    ∀ c, (μ.map fun r => S.charge r c).sum + ∑ p, S.extCharge p (x p) c ≤
      ((S.threshold c).toNat : ℤ)

/-- The value `S_φ(x)` (README 3.1): the sum over the multisets `μ` valid at `x` of
`ω_φ(e(μ))` times the product of their weights. -/
def value (φ : Reading) (x : s.Input) : ℝ :=
  ∑ᶠ μ : {μ : Multiset S.Row // S.Valid x μ},
    φ.weight (S.exponentSum μ.1) * ((μ.1.map S.weight).prod : ℝ)

/-- Group sparsity: the number of keys occurring in `μ` plus, over these keys, the number of
coordinates at which the rows of `μ` with that key have nonzero total charge. -/
def groupSparsity (μ : Multiset S.Row) : ℕ :=
  ∑ k : S.Key, if ∃ r ∈ μ, S.key r = k then
    1 + (Finset.univ.filter fun c =>
      ((μ.filter fun r => S.key r = k).map fun r => S.charge r c).sum ≠ 0).card
    else 0

/-- Smallness of type A (ArithmeticTensorPricesPartII §8.1): `cap ≤ N · B(10^1000 + 10^20)`, and
every multiset valid at some input has group sparsity at most `N · B(10^1000 - 10^900)` and at most
`B(10^950)` rows with any one key. -/
def SmallA : Prop :=
  S.cap ≤ s.N * s.B (10 ^ 1000 + 10 ^ 20) ∧
    ∀ x μ, S.Valid x μ → S.groupSparsity μ ≤ s.N * s.B (10 ^ 1000 - 10 ^ 900) ∧
      ∀ k, (μ.filter fun r => S.key r = k).card ≤ s.B (10 ^ 950)

/-- Smallness of type B: `cap ≤ N · B(10^1000 - 10^899)`. -/
def SmallB : Prop :=
  S.cap ≤ s.N * s.B (10 ^ 1000 - 10 ^ 899)

/-- Fastness with width `w` and cost `k` (README 4.2, as in ArithmeticTensorPricesPartII §8.1;
its clauses on keys and charges are read in README 1.4). -/
def Fast (w k : ℕ) : Prop :=
  ∃ (R : Presentation S.Row) (K : Presentation S.Key) (C : Presentation S.Coord),
    R.Fast w k ∧ K.Fast w k ∧ C.Fast w k ∧
      K.Easy w R.bitSet k S.key ∧
      IntDerivable w R.bitSet k S.weight ∧
      IntDerivable w R.bitSet k S.exponent ∧ (∀ r, |S.exponent r| ≤ 2 ^ k) ∧
      Derivable w C.bitSet k {S.threshold} ∧
      C.Emits w R.bitSet k S.charge ∧
      C.Emits w s.inputBits k fun pb => S.extCharge pb.1 pb.2

/-- Fast of type A: width `B(1000)` and cost `B(10^200)`. -/
def FastA : Prop := S.Fast (s.B 1000) (s.B (10 ^ 200))

/-- Fast of type B: width `B(30000)` and cost `B(10^600)`. -/
def FastB : Prop := S.Fast (s.B 30000) (s.B (10 ^ 600))

end Soup

/-- A host at a scale (README 3.1, as in ArithmeticTensorPricesPartII §8.1): an integer
`F(p, β, i, c)` of a processor, a bit, a pin `i ≤ D` and cable contents. -/
abbrev Host (s : Scale) : Type :=
  s.Processor → Bool → Fin (s.D + 1) → s.Cables → ℤ

namespace Host

variable {s : Scale} (F : Host s)

/-- The pin counts `C_i(x) = Σ_c Π_p F(p, x(p), i, c_p)` over the wirings `c`. -/
def pinCount (x : s.Input) (i : Fin (s.D + 1)) : ℤ :=
  ∑ᶠ c : {c : s.Processor → s.Cables // s.IsWiring c}, ∏ p, F p (x p) i (c.1 p)

/-- The value `F_φ(x) = Σ_i ω_φ(-i) C_i(x)` (README 3.1). -/
def value (φ : Reading) (x : s.Input) : ℝ :=
  ∑ i : Fin (s.D + 1), φ.weight (-(i : ℤ)) * (F.pinCount x i : ℝ)

/-- A fast host: `|F| ≤ 1`, and `F` derivable with width `B(50)` and cost `B(10^1200)` from the
bits of its argument. -/
def Fast : Prop :=
  (∀ p β i c, |F p β i c| ≤ 1) ∧
    IntDerivable (s.B 50) s.argumentBits (s.B (10 ^ 1200))
      fun a => F a.1 a.2.1 a.2.2.1 a.2.2.2

end Host

/-- A local rule (README 3.2): finitely many states, a message (a pair of natural numbers) for
every state and port, and an integer weight for every state. -/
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

/-- The partition function at the legs `leg` and the values `x` (README 3.2): the sum of the
products of the weights over the choices of a state at every vertex such that the message at the
partner of every dart other than a leg is the swap of the message at the dart, and the message at
the `i`-th leg is `x i`. -/
def PortMap.partitionFunction {V : Type*} [Fintype V] (G : PortMap V) (ρ : V → LocalRule)
    {s : ℕ} (leg : Fin s → V × Fin 4) (x : Fin s → ℕ × ℕ) : ℤ :=
  ∑ y : (∀ v, (ρ v).State),
    if (∀ d, d ∉ Set.range leg →
          (ρ (G.partner d).1).message (y (G.partner d).1) (G.partner d).2 =
            ((ρ d.1).message (y d.1) d.2).swap) ∧
        ∀ i, (ρ (leg i).1).message (y (leg i).1) (leg i).2 = x i
    then ∏ v, (ρ v).weight (y v) else 0

/-- A piece for `s` legs (README 3.2): a connected patch on at most `3 s` vertices whose legs are
`s` distinct stubs along which it is a disk, with an integer exponent. -/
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

/-- **The patch rule in a reading** (README 3.2): for every `K` there is `M > 0` such that for all
`L, H > 2 M` (bounds on the exponents, not the processor length `Scale.L`) and all large `w`,
every patch with at most `K` vertices, rules small at width `w` and `s > 0` distinct stubs as legs
has at most `2 ^ (2 w)` pieces `P_j` for `s` legs, with
`-L w ≤ e_j ≤ (H + M) w`, rules small at width `1000 (K + 1) w`, and rules small at width `1000 w`
when `(-L + M) w < e_j < H w`, such that at every value `x` of the legs the partition function of
the patch expands as `(e_j, Z_j(x))` in the reading. -/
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

section Sockets

variable {R κ V : Type*}

/-- The multiset of the sockets of a multiset of records (README 3.3): each record carries an
ordered pair of keys at each of the four ports. -/
def sockets (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Multiset (κ × κ) :=
  μ.bind fun r => (Finset.univ : Finset (Fin 4)).val.map (sock r)

/-- Balance (README 3.3): the multiset of all the sockets is unchanged by reversing every socket. -/
def Balanced (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Prop :=
  (sockets sock μ).map Prod.swap = sockets sock μ

/-- The records `r v` placed at the vertices are realised by `G` (README 3.3) when the socket at
the partner of every dart is the reverse of the socket at the dart. -/
def PortMap.Realises (G : PortMap V) (sock : R → Fin 4 → κ × κ) (r : V → R) : Prop :=
  ∀ d : V × Fin 4, sock (r (G.partner d).1) (G.partner d).2 = (sock (r d.1) d.2).swap

/-- **Sockets, existence** (README 3.3(a)(i)). Records placed at the vertices of a finite set are
realised by some port map if and only if their multiset is balanced. -/
theorem balanced_iff_exists_realises [Fintype V] (sock : R → Fin 4 → κ × κ) (r : V → R) :
    Balanced sock ((Finset.univ : Finset V).val.map r) ↔ ∃ G : PortMap V, G.Realises sock r := by
  sorry

end Sockets

/-! ## Layer 4: The named statements -/

/-- Phase A in a reading (README 4.2): there is `T₀` such that at every scale with `T ≥ T₀` every
fast host `F` has a soup `A`, small and fast of type A, with `F_φ(x)` `1/4`-near `A_φ(x)` at every
input `x`. -/
def PhaseA (φ : Reading) : Prop :=
  ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T → ∀ F : Host s, F.Fast →
    ∃ A : Soup s, A.SmallA ∧ A.FastA ∧ ∀ x, φ.Near (1 / 4) (F.value φ x) (A.value φ x)

/-- Phase B in a reading (README 4.2): there is `T₀` such that at every scale with `T ≥ T₀` every
soup `A`, small and fast of type A, has a soup `B`, small and fast of type B, with `A_φ(x)`
`1/4`-near `B_φ(x)` at every input `x`. -/
def PhaseB (φ : Reading) : Prop :=
  ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T → ∀ A : Soup s, A.SmallA → A.FastA →
    ∃ B : Soup s, B.SmallB ∧ B.FastB ∧ ∀ x, φ.Near (1 / 4) (A.value φ x) (B.value φ x)

/-- The host diagonal in a reading (README 4.2): at every scale some fast host `F` has, for every
soup `S` small and fast of type B, an input `x` with `F_φ(x) = 1 + S_φ(x)`. -/
def HostDiagonal (φ : Reading) : Prop :=
  ∀ s : Scale, ∃ F : Host s, F.Fast ∧
    ∀ S : Soup s, S.SmallB → S.FastB → ∃ x, F.value φ x = 1 + S.value φ x

/-! ## Layer 5: The failure of the patch rule -/

/-- **The diagonal** (README 5.1(a)). In every reading, the host diagonal, phase A and phase B do
not all hold. -/
theorem not_hostDiagonal_and_phaseA_and_phaseB (φ : Reading) :
    ¬ (HostDiagonal φ ∧ PhaseA φ ∧ PhaseB φ) := by
  sorry

/-- **The patch rule fails in every reading** (README 5.2): in the dyadic reading and modulo every
integer `m ≥ 2`. -/
theorem not_patchRule (φ : Reading) : ¬ PatchRule φ := by
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalization
