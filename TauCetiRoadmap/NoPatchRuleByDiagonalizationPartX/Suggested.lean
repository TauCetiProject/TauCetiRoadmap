module

public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Int.Bitwise
public import Mathlib.SetTheory.Cardinal.Finite

/-!
# No patch rule by diagonalization, part X: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, with the simple definitions they need: the first two with
`sorry`, the third derived here from the second.
Tau Ceti has none of these objects, so nothing is imported from it.

Stated here, for a reading `φ` that is dyadic or modulo an integer `m ≥ 2`:

* the exact factorisation of the value of a soup small and fast of type A over the profiles of
  jobs allowed at an input, with the factors of its jobs read through any numbering of the public
  coordinates and of the rows (README 1.3(f), the general form of 1.3(d),
  `value_eq_sum_profiles`);
* phase B from one clause of the compression property, with the threshold of that clause
  (README 3.4(b), `phaseB_of_compressionClause`);
* the input `(I4_φ)`: the compression property implies phase B (README 3.4(a),
  `phaseB_of_compressionProperty`), derived here from the previous statement.

A roadmap file imports no other, so the objects of NoPatchRuleByDiagonalization that these
statements use are restated here as that roadmap defines them: readings, nearness and `err`
(its §§1.1 and 1.2), scales (its §1.3), derivability, presentations, easy maps and emissions (its
§1.4), soups with their validity, values, smallness and fastness (its §3.1, as
ArithmeticTensorPricesPartII §8.1 defines them), phase B (its §4.2), and, for the compression
property of its §3.4, port maps, flows, disks and panels (its §2.1), local rules and their
smallness (its §3.2), sockets, balance, realisation, the assembly condition and kits (its §3.3),
configurations, cost gates, bundle values, slabs and compressions (its §3.4). Kits are written
without heat, which no definition of a compression reads (NoPatchRuleByDiagonalization §3.3).

Not restated: the statements that README Layer 4 closes. The failure of the patch rule in every
reading (README 4.1(b)) is the statement of NoPatchRuleByDiagonalization §5.2, `not_patchRule` in
that roadmap's file. The failure of the two-error crossing rule of ArithmeticTensorPrices §5.1, the
corollary in README 4.2, is the statement of ArithmeticTensorPricesPartII §8.1, `not_crossingRule`
in that roadmap's file. The failure of the crossing rule CR on labels, the first statement of
README 4.2, is equivalent to it by NoPatchRuleByDiagonalizationPartVI §1.1(a),
`crossingRule_iff_twoErrorCrossingRule` in that roadmap's file, and is not stated here. The other
targets of the README are not restated either: sorted packet lists (README 1.1,
short lemmas on linear orders from the Mathlib declarations of their route), the lemma on public
sums (README 1.2), the clauses (a)–(c) and (e) of README 1.3, the slabs of one job length and the
terminal bound (README 2.1), stages, the nearness of the compressed value and the bundle value as a
sum over accepted choices (README 2.2), decorated rows and their decoding (README 3.1), the output
soup, its charge conditions, smallness, value and fastness (README 3.2 and 3.3), and the Checks.
They are the README's targets on the way to the statements above.
-/

@[expose] public section

noncomputable section

open Classical

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartX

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

/-- Nearness in a reading (NoPatchRuleByDiagonalization §1.2): `u` is `ε`-near `u'` when
`|u - u' - μ_φ z| ≤ ε` for some integer `z`. -/
def Near (φ : Reading) (ε u u' : ℝ) : Prop :=
  ∃ z : ℤ, |u - u' - (φ.modulus : ℝ) * z| ≤ ε

end Reading

/-- `err(n) = 2 ^ (-n)` (NoPatchRuleByDiagonalization §1.2). -/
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

/-- `L = B(10⁶)`, the length of a processor's word. -/
def L : ℕ := s.B (10 ^ 6)

/-- `N = 2 ^ L`, the number of processors. -/
def N : ℕ := 2 ^ s.L

/-- `D = N ^ 2`. -/
def D : ℕ := s.N ^ 2

/-- A processor: a word in `{0, 1} ^ L`. -/
abbrev Processor : Type := Fin s.L → Bool

/-- An input: a bit at every processor. -/
abbrev Input : Type := s.Processor → Bool

/-- The `L + 1` bits of a processor with its bit. -/
def inputBits : Set (s.Processor × Bool → Bool) :=
  Set.range (fun (j : Fin s.L) (pb : s.Processor × Bool) => pb.1 j) ∪ {fun pb => pb.2}

/-- The block `b₀ = B(10^950)`, the length of a tape (README, Conventions). -/
def block : ℕ := s.B (10 ^ 950)

/-- The packet limit `P = B(10^960)`: a job has at most `P` packets (README, Conventions). -/
def packetLimit : ℕ := s.B (10 ^ 960)

/-- The amount size `a₀ = B(10^220)`: an amount has absolute value at most `2 ^ a₀` (README,
Conventions). -/
def amountSize : ℕ := s.B (10 ^ 220)

/-- The quota `Q = 3 · N · B(10^1000 - 10^900)`, a bound on the volume of a profile (README,
Conventions). -/
def quota : ℕ := 3 * (s.N * s.B (10 ^ 1000 - 10 ^ 900))

end Scale

/-! ## Conventions: the bit language -/

section BitLanguage

variable {X : Type*}

/-- Derivability with width `w` and cost `k` (NoPatchRuleByDiagonalization §1.4): at most `k`
steps, each adding a Boolean function of at most `max 4 w` bits at hand (those of `A`, the two
constant bits and the bits added before), bring every bit of `E` to hand. -/
def Derivable (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (E : Set (X → Bool)) : Prop :=
  ∃ g : List (X → Bool), g.length ≤ k ∧
    (∀ i : Fin g.length, ∃ (a : ℕ) (_ : a ≤ max 4 w) (arg : Fin a → X → Bool)
        (f : (Fin a → Bool) → Bool),
        (∀ j, arg j ∈ A ∨ (∃ b : Bool, arg j = fun _ => b) ∨ arg j ∈ g.take i) ∧
          g.get i = fun x => f fun j => arg j x) ∧
    ∀ e ∈ E, e ∈ A ∨ (∃ b : Bool, e = fun _ => b) ∨ e ∈ g

/-- An integer-valued function is derivable when each of its two's-complement digits is, each by
its own derivation (NoPatchRuleByDiagonalization §1.4). -/
def IntDerivable (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (z : X → ℤ) : Prop :=
  ∀ i : ℕ, Derivable w A k {fun x => (z x).testBit i}

/-- A presentation of a set `Y` (NoPatchRuleByDiagonalization §1.4): an injective map
`Y → {0, 1} ^ I` with `I` finite. -/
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

/-- Easy functions: every presentation bit of `g` is derivable with width `w` and cost `k` from
`A`. -/
def Easy (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (g : X → Y) : Prop :=
  ∀ i : P.Index, Derivable w A k {fun x => P.bits (g x) i}

/-- Emission: `q` is a sum of at most `k` slots, each an easy destination and a derivable amount of
absolute value at most `2 ^ k`. -/
def Emits (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (q : X → Y → ℤ) : Prop :=
  ∃ (J : Type) (_ : Fintype J), Fintype.card J ≤ k ∧
    ∃ (dst : J → X → Y) (amount : J → X → ℤ),
      (∀ j, P.Easy w A k (dst j)) ∧ (∀ j, IntDerivable w A k (amount j)) ∧
        (∀ j x, |amount j x| ≤ 2 ^ k) ∧ ∀ x, q x = ∑ j, Pi.single (dst j x) (amount j x)

end Presentation

end BitLanguage

/-! ## Conventions: soups and phase B -/

/-- A soup at a scale (NoPatchRuleByDiagonalization §3.1, as in ArithmeticTensorPricesPartII §8.1):
finitely many rows, coordinates and keys, charges of the rows and of the processors with their bits,
a threshold `0` or `1` at each coordinate, and for each row an exponent, a weight in `{-1, 0, 1}`
and a key, and a cap. -/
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

/-- The value `S_φ(x)` (NoPatchRuleByDiagonalization §3.1): the sum over the multisets `μ` valid at
`x` of `ω_φ(e(μ))` times the product of their weights. -/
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

/-- Fastness with width `w` and cost `k` (ArithmeticTensorPricesPartII §8.1): presentations of the
rows, keys and coordinates fast with width `w` and cost `k`, the key easy and the weight and the
exponent derivable from the bits of a row, every exponent at most `2 ^ k` in absolute value, the
threshold derivable from the bits of a coordinate, and the charges of a row, and of a processor
with its bit, emitted. -/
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

/-- Phase B in a reading, `PB_φ` (NoPatchRuleByDiagonalization §4.2): there is `T₀` such that at
every scale with `T ≥ T₀` every soup `A`, small and fast of type A, has a soup `B`, small and fast
of type B, with `A_φ(x)` `1/4`-near `B_φ(x)` at every input `x`. -/
def PhaseB (φ : Reading) : Prop :=
  ∃ T₀ : ℕ, ∀ s : Scale, T₀ ≤ s.T → ∀ A : Soup s, A.SmallA → A.FastA →
    ∃ B : Soup s, B.SmallB ∧ B.FastB ∧ ∀ x, φ.Near (1 / 4) (A.value φ x) (B.value φ x)

/-! ## Conventions: port maps, panels and local rules -/

/-- A port map on `V` (NoPatchRuleByDiagonalization Layer 2): an involution of the darts
`V × {0, 1, 2, 3}`; a dart it fixes is a stub. -/
structure PortMap (V : Type*) where
  /-- The partner of a dart. -/
  partner : V × Fin 4 → V × Fin 4
  involutive : Function.Involutive partner

/-- `wedge(x, y) = x₁ y₂ - x₂ y₁`. -/
def wedge (x y : ℚ × ℚ) : ℚ := x.1 * y.2 - x.2 * y.1

/-- `area(p) = Σ_{i < j} wedge(p_i, p_j)`, twice the signed area of the closed polygon with these
edge vectors when they sum to `0`. -/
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
partner lies at the next. -/
def Connected : Prop :=
  ∀ v v' : V, Relation.ReflTransGen (fun a c => ∃ i, (G.partner (a, i)).1 = c) v v'

/-- A flow exposed on a list `b` of darts (NoPatchRuleByDiagonalization §2.1): the four values at
every vertex sum to `0`, and `u(d') = -u(d)` for every dart `d` not in `b` with partner `d'`. -/
def IsFlow (b : List (V × Fin 4)) (u : V × Fin 4 → ℚ × ℚ) : Prop :=
  (∀ v, ∑ i, u (v, i) = 0) ∧ ∀ d, d ∉ b → u (G.partner d) = -u d

/-- `G` is a disk along `b`: every flow exposed on `b` has total area the area of its values along
`b`. -/
def IsDisk [Fintype V] (b : List (V × Fin 4)) : Prop :=
  ∀ u, G.IsFlow b u → totalArea u = area (b.map u)

/-- A panel with `b` terminals (NoPatchRuleByDiagonalization §2.1): `G` is connected, each `i < b`
is the terminal of exactly one vertex `r i`, the dart `(r i, 0)` is a stub, and `G` is a disk along
`(r 0, 0), …, (r (b - 1), 0)`. -/
def IsPanel [Fintype V] {b : ℕ} (term : V → Option (Fin b)) : Prop :=
  G.Connected ∧ ∃ r : Fin b → V, (∀ i v, term v = some i ↔ v = r i) ∧
    (∀ i, G.partner (r i, 0) = (r i, 0)) ∧ G.IsDisk (List.ofFn fun i => (r i, 0))

end PortMap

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

/-! ## Conventions: kits, cost gates, slabs and compressions -/

section Sockets

variable {R κ V : Type*}

/-- The multiset of the sockets of a multiset of records, four for each record
(NoPatchRuleByDiagonalization §3.3). -/
def sockets (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Multiset (κ × κ) :=
  μ.bind fun r => (Finset.univ : Finset (Fin 4)).val.map (sock r)

/-- Balance: the multiset of all the sockets is unchanged by reversing every socket. -/
def Balanced (sock : R → Fin 4 → κ × κ) (μ : Multiset R) : Prop :=
  (sockets sock μ).map Prod.swap = sockets sock μ

/-- The records `r v` placed at the vertices are realised by `G` when the socket at the partner of
every dart is the reverse of the socket at the dart. -/
def PortMap.Realises (G : PortMap V) (sock : R → Fin 4 → κ × κ) (r : V → R) : Prop :=
  ∀ d : V × Fin 4, sock (r (G.partner d).1) (G.partner d).2 = (sock (r d.1) d.2).swap

/-- A terminal mark is the terminal `0`. -/
def IsRootMark {b : ℕ} (t : Option (Fin b)) : Prop :=
  ∃ i : Fin b, (i : ℕ) = 0 ∧ t = some i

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

/-- A kit on `b` terminals over `Δ` (NoPatchRuleByDiagonalization §3.3), without its assembly
condition (`Kit.Assembles`): a set of keys and finitely many records, each with a terminal or none,
a bit, a weight in `{-1, 0, 1}`, charges in `ℤ ^ Δ` and a socket at each port. -/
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
  /-- The socket of a record at a port. -/
  sock : Rec → Fin 4 → Key × Key

attribute [instance] Kit.fintype

namespace Kit

variable {b : ℕ} {Δ : Type} (U : Kit b Δ)

/-- The assembly condition of a kit. -/
def Assembles : Prop :=
  _root_.TauCetiRoadmap.NoPatchRuleByDiagonalizationPartX.Assembles U.terminal U.sock

/-- The configurations of a kit at `x`. -/
def IsConfig (x : Fin b → Bool) (m : Multiset U.Rec) : Prop :=
  IsConfiguration U.terminal U.bit U.sock x m

/-- The cost of a multiset of records: the sum of their charges. -/
def cost (m : Multiset U.Rec) : Δ → ℤ := (m.map U.charge).sum

/-- The weight of a multiset of records: the product of their weights. -/
def weightOf (m : Multiset U.Rec) : ℤ := (m.map U.weight).prod

end Kit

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

/-- The bundle value of kits `K i` at bits `x i` and `j` (NoPatchRuleByDiagonalization §3.4): the
sum, over the tuples of configurations `c i` of `K i` at `x i`, of `κ_φ(j, Σ_i cost(c i))` times
the product of the weights of the `c i`. For kits with the assembly condition the sum is finite. -/
def bundleValue (φ : Reading) {Δ I : Type} [Fintype I] {b : I → ℕ} (Γ : CostGate Δ)
    (K : ∀ i, Kit (b i) Δ) (x : ∀ i, Fin (b i) → Bool) (j : ℤ) : ℝ :=
  ∑ᶠ c : (∀ i, {m : Multiset (K i).Rec // (K i).IsConfig (x i) m}),
    Γ.coeff φ j (∑ i, (K i).cost (c i).1) * ((∏ i, (K i).weightOf (c i).1 : ℤ) : ℝ)

/-- A slab with `b` terminals (NoPatchRuleByDiagonalization §3.4): a panel with `b` terminals with
a local rule at each vertex and a bit for every state at every vertex. -/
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
`|l| ≤ D`, and kits with the assembly condition, at most `2 ^ B(t + 100)` records and keys and
charges at most `2 ^ B(1)`, such that for every finite family of indices with at most `N · B(z)`
terminals in all, all bits and every `j ≤ 0`, `ω_φ(j) · Π_i S(x_i)` is `err(N · B(z) · B(1))`-near
the bundle value, and every accepted tuple of configurations has at most `N · B(z) · B(1)` records
and exponent in `[-D, 0]`. -/
def HasCompression (φ : Reading) (s : Scale) (z t : ℕ) {ι : Type} {b : ι → ℕ}
    (S : ∀ a, Slab (b a)) : Prop :=
  ∃ (Δ : Type) (_ : Fintype Δ) (Γ : CostGate Δ) (K : ∀ a, Kit (b a) Δ),
    Fintype.card Δ ≤ s.B 1 ∧ (∀ δ, |Γ.slope δ| ≤ 1 ∧ |Γ.limit δ| ≤ (s.D : ℤ)) ∧
    (∀ a, (K a).Assembles ∧ Fintype.card (K a).Rec ≤ 2 ^ s.B (t + 100) ∧
      Finite (K a).Key ∧ Nat.card (K a).Key ≤ 2 ^ s.B (t + 100) ∧
      ∀ r δ, |(K a).charge r δ| ≤ 2 ^ s.B 1) ∧
    ∀ (I : Type) [Fintype I] (a : I → ι), ∑ i, b (a i) ≤ s.N * s.B z →
      ∀ (x : ∀ i, Fin (b (a i)) → Bool) (j : ℤ), j ≤ 0 →
        φ.Near (err (s.N * s.B z * s.B 1)) (φ.weight j * ∏ i, ((S (a i)).value (x i) : ℝ))
            (bundleValue φ Γ (fun i => K (a i)) x j) ∧
          ∀ c : (∀ i, {m : Multiset (K (a i)).Rec // (K (a i)).IsConfig (x i) m}),
            Γ.Accepts j (∑ i, (K (a i)).cost (c i).1) →
              ∑ i, Multiset.card (c i).1 ≤ s.N * s.B z * s.B 1 ∧
                -(s.D : ℤ) ≤ j + (∑ i, (K (a i)).cost (c i).1) Γ.τ ∧
                j + (∑ i, (K (a i)).cost (c i).1) Γ.τ ≤ 0

/-- The clause `CP_φ(p, z, t)` of the compression property with the threshold `T₀` (README 2.2):
at every scale with `T ≥ T₀` every family of slabs, each with at least one terminal, within size
`B(p)` and width `B(t)`, has a compression in reading `φ` with parameters `z` and `t`. -/
def CompressionClause (φ : Reading) (p z t T₀ : ℕ) : Prop :=
  ∀ s : Scale, T₀ ≤ s.T → ∀ (ι : Type) (b : ι → ℕ) (S : ∀ a, Slab (b a)), (∀ a, 1 ≤ b a) →
    (∀ a, (S a).Within (s.B p) (s.B t)) → HasCompression φ s z t S

/-- The compression property `CP_φ` (NoPatchRuleByDiagonalization §3.4): for all `p, z` and
`t ≥ 100` the clause `CP_φ(p, z, t)` holds with some threshold. -/
def CompressionProperty (φ : Reading) : Prop :=
  ∀ p z t : ℕ, 100 ≤ t → ∃ T₀ : ℕ, CompressionClause φ p z t T₀

/-! ## Layer 1: Profiles -/

/-- The three public coordinates added to those of a soup (README 1.2): `count`, `exp` and
`negexp`. -/
inductive Extra
  /-- The coordinate counting the rows. -/
  | count
  /-- The coordinate carrying the exponent. -/
  | exp
  /-- The coordinate carrying the negated exponent. -/
  | negexp

namespace Soup

variable {s : Scale} (A : Soup s)

/-- The public coordinates of a soup (README 1.2): its coordinates and `count`, `exp`, `negexp`. -/
abbrev PublicCoord : Type := A.Coord ⊕ Extra

/-- The public row of `r` (README 1.2): `q(r, ·)` on the coordinates, `1` at `count`, `e(r)` at
`exp` and `-e(r)` at `negexp`. -/
def publicRow (r : A.Row) : A.PublicCoord → ℤ
  | .inl c => A.charge r c
  | .inr .count => 1
  | .inr .exp => A.exponent r
  | .inr .negexp => -A.exponent r

/-- The public sum `π(μ)` of a multiset of rows: the sum of their public rows. -/
def publicSum (μ : Multiset A.Row) : A.PublicCoord → ℤ := (μ.map A.publicRow).sum

/-- The exterior public charge of `(p, β)` (README 1.2): `q'(p, β, ·)` on the coordinates, and,
for the all-zero processor alone, `-cap` at `count`, `0` at `exp` and `-D` at `negexp`. -/
def publicExt (p : s.Processor) (β : Bool) : A.PublicCoord → ℤ
  | .inl c => A.extCharge p β c
  | .inr .count => if p = (fun _ => false) then -(A.cap : ℤ) else 0
  | .inr .exp => 0
  | .inr .negexp => if p = (fun _ => false) then -(s.D : ℤ) else 0

/-- The public threshold (README 1.2): `θ` on the coordinates and `0` at the three others. -/
def publicThreshold : A.PublicCoord → ℤ
  | .inl c => ((A.threshold c).toNat : ℤ)
  | .inr _ => 0

/-- A vector on the public coordinates is admitted at `x` (README 1.2) when at every public
coordinate it plus the exterior public charges of the processors with their bits is at most the
public threshold. -/
def Admits (x : s.Input) (v : A.PublicCoord → ℤ) : Prop :=
  ∀ a, v a + ∑ p, A.publicExt p (x p) a ≤ A.publicThreshold a

/-- A packet (README 1.3): a public coordinate and an amount of absolute value at most `2 ^ a₀`. -/
abbrev Packet : Type :=
  A.PublicCoord × Set.Icc (-(2 ^ s.amountSize : ℤ)) (2 ^ s.amountSize)

/-- A job (README 1.3), a capsule over the keys and the packets: a key, an index `n < P` and a list
of `n + 1` packets. -/
structure Job where
  /-- The key `k(j)`. -/
  key : A.Key
  /-- The index `n(j)`. -/
  index : ℕ
  index_lt : index < s.packetLimit
  /-- The packets `u_0, …, u_(n(j))`. -/
  packet : Fin (index + 1) → A.Packet

variable {A}

/-- The summary of a job (README 1.1 and 1.3): `Σ_i z_i · e_(a_i)` for its packets `(a_i, z_i)`. -/
def Job.summary (j : A.Job) : A.PublicCoord → ℤ :=
  ∑ i, Pi.single (j.packet i).1 ((j.packet i).2 : ℤ)

/-- The packet list of a job is sorted for a numbering `o` of the public coordinates (README 1.1):
every amount is nonzero and the numbers of the coordinates increase strictly along the list. -/
def Job.Sorted (o : A.PublicCoord → ℕ) (j : A.Job) : Prop :=
  (∀ i, ((j.packet i).2 : ℤ) ≠ 0) ∧ StrictMono fun i => o (j.packet i).1

variable (A)

/-- The net charge of a profile (README 1.3): the sum of the summaries of its jobs. -/
def net (J : Finset A.Job) : A.PublicCoord → ℤ := ∑ j ∈ J, j.summary

/-- The temperature of a profile (README 1.3): its net charge at `exp`. -/
def temperature (J : Finset A.Job) : ℤ := A.net J (.inr .exp)

/-- The volume of a profile (README 1.3): the sum of the lengths `n(j) + 1` of its jobs. -/
def volume (J : Finset A.Job) : ℕ := ∑ j ∈ J, (j.index + 1)

/-- A profile is allowed at `x` (README 1.3): the keys of its jobs are distinct, its volume is at
most `Q`, and its net charge is admitted at `x`. -/
def Allowed (x : s.Input) (J : Finset A.Job) : Prop :=
  Set.InjOn Job.key (J : Set A.Job) ∧ A.volume J ≤ s.quota ∧ A.Admits x (A.net J)

/-- The contents of a tape `v : {0, …, b₀ - 1} → rows ∪ {none}` (NoPatchRuleByDiagonalizationPartV
§6.1): the multiset of its entries other than `none`. -/
def contents (v : Fin s.block → Option A.Row) : Multiset A.Row :=
  ((Finset.univ : Finset (Fin s.block)).val.map v).filterMap id

/-- An execution of a job `j` (README 1.3), for numberings `oc` of the public coordinates and
`orow` of the rows with `none` added: the packet list of `j` is sorted, the tape is ascending, every
row of its contents has the key of `j`, and the public sum of its contents is the summary of `j`. -/
def IsExecution (oc : A.PublicCoord → ℕ) (orow : Option A.Row → ℕ) (j : A.Job)
    (v : Fin s.block → Option A.Row) : Prop :=
  j.Sorted oc ∧ Monotone (fun i => orow (v i)) ∧ (∀ r ∈ A.contents v, A.key r = j.key) ∧
    A.publicSum (A.contents v) = j.summary

/-- The factor of a job (README 1.3): the sum over its executions of the product of the weights of
their contents. -/
def factor (oc : A.PublicCoord → ℕ) (orow : Option A.Row → ℕ) (j : A.Job) : ℤ :=
  ∑ v : Fin s.block → Option A.Row,
    if A.IsExecution oc orow j v then ((A.contents v).map A.weight).prod else 0

end Soup

/-- **The exact factorisation** (README 1.3(d), in the form 1.3(f) for any numberings). Let `A` be a
soup small and fast of type A. For every injective numbering `oc` of its public coordinates and
every injective numbering `orow` of its rows with `none` added, and every input `x`, the value
`A_φ(x)` is the sum, over the profiles `J` allowed at `x`, of `ω_φ(temperature(J))` times the
product of the factors of the jobs of `J`. -/
theorem value_eq_sum_profiles (φ : Reading) {s : Scale} (A : Soup s) (hA : A.SmallA)
    (hF : A.FastA) (oc : A.PublicCoord → ℕ) (hoc : Function.Injective oc)
    (orow : Option A.Row → ℕ) (horow : Function.Injective orow) (x : s.Input) :
    A.value φ x = ∑ᶠ J : {J : Finset A.Job // A.Allowed x J},
      φ.weight (A.temperature J.1) * ∏ j ∈ J.1, (A.factor oc orow j : ℝ) := by
  sorry

/-! ## Layer 3: Phase B -/

/-- **Phase B from one clause** (README 3.4(b)). In every reading `φ`, if the clause
`CP_φ(10^1400, 10^1000 - 5 · 10^899, 10000)` holds with the threshold `T₀`, then at every scale
with `T ≥ T₀` every soup `A`, small and fast of type A, has a soup `B`, small and fast of type B,
with `A_φ(x)` `1/4`-near `B_φ(x)` at every input `x`. -/
theorem phaseB_of_compressionClause (φ : Reading) (T₀ : ℕ)
    (h : CompressionClause φ (10 ^ 1400) (10 ^ 1000 - 5 * 10 ^ 899) 10000 T₀) :
    ∀ s : Scale, T₀ ≤ s.T → ∀ A : Soup s, A.SmallA → A.FastA →
      ∃ B : Soup s, B.SmallB ∧ B.FastB ∧ ∀ x, φ.Near (1 / 4) (A.value φ x) (B.value φ x) := by
  sorry

/-- **The input `(I4_φ)`** (README 3.4(a), NoPatchRuleByDiagonalization §4.3). In every reading
`φ`, the compression property implies phase B. It follows from `phaseB_of_compressionClause`, the
compression property giving the clause at `(10^1400, 10^1000 - 5 · 10^899, 10000)`. -/
theorem phaseB_of_compressionProperty (φ : Reading) (h : CompressionProperty φ) : PhaseB φ := by
  obtain ⟨T₀, hT₀⟩ := h (10 ^ 1400) (10 ^ 1000 - 5 * 10 ^ 899) 10000 (by decide)
  exact ⟨T₀, phaseB_of_compressionClause φ T₀ hT₀⟩

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartX
