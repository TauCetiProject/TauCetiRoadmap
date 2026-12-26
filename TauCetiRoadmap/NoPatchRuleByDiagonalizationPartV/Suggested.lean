module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.Group.End
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Int.Bitwise
public import Mathlib.Data.Nat.Log

/-!
# No patch rule by diagonalization, Part V: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, with the definitions they need; every
definition has a real body. Nothing is imported from Tau Ceti: no statement here needs it.

Stated here:

* the check from the neighbours (README 2.2, `Network.check_iff`): for a network on
  `2 ^ (L + h)` positions over any set, a family of traces of blocks, one at each processor of
  `{0, 1} ^ L`, passes the check at every processor, from its own trace and those of its `L`
  neighbours, if and only if it is the family of the true traces;
* the sorted check (README 2.3(b), `checkSorted_iff`): for the sorter built from the bitonic list,
  the sorted check holds at every processor if and only if the traces are the true ones and the
  flattened input is ascending;
* the scan (README 3.2(a), `scan_iff`): an ascending array of letters passes the step at every
  position if and only if the integers carried are the running sums per address and every total is
  at most its limit;
* the pin form of the host diagonal (README 7.5, `exists_fast_host_pinCount`): at every scale some
  fast host has, for every soup small and fast of type B, an input at which its pin counts are
  `[i = 0]` plus the signed counts of the soup;
* the host diagonal in every reading with one host (README 8.1, `hostDiagonal`).

The objects of NoPatchRuleByDiagonalization §§1.1, 1.3, 1.4 and 3.1 that the last two use (readings,
scales, wirings, derivability, presentations, easy maps, emissions, soups with their validity,
values, smallness and fastness of type B, and hosts with their pin counts, values and fastness) are
restated here as that roadmap restates them in its own file, together with the signed counts of its
§3.1; a roadmap file cannot import another.

Not statable at the pins, and not stated: the host `V` of README 5.3 and the statements that name
it, namely its pin counts (README 5.3), its fastness (README 5.4) and the identification of the
host of README 7.5 and 8.1 with `V`. The table of `V` reads states (a plan of packets with a trace
of the sorter and a certificate, README 4.1 and 5.1) through their presentations, which are the
constructions of NoPatchRuleByDiagonalizationPartIV §2.1 (products, families, options and sums of
presented sets) and which the pinned libraries lack, and through the packing of README 5.2.
`exists_fast_host_pinCount` and `hostDiagonal` state the consequence that some fast host, the same
for every reading, has the property.

The other targets of the README (the budgets of Layer 0, the sorting by the bitonic list 1.1, the
traces 1.2 and partners 1.3, the cyclic shift 2.4, the cost clauses 2.5, 3.4, 4.5 and 7.2, the
cargo check 3.3, Layers 4 and 6, the session 7.3 and the count 7.4) and its Checks are not
restated.
-/

@[expose] public section

noncomputable section

open Classical

namespace TauCetiRoadmap.NoPatchRuleByDiagonalizationPartV

/-! ## Layer 1: The bitonic list and its trace -/

/-- The bitonic list `Λ_b` (README 1.1): for `a = 1, …, b` in turn, the layers
`(a − 1, a), (a − 2, a), …, (0, a)`, each a pair `(j, a)` with `j < b`. -/
def bitonicList (b : ℕ) : List (Fin b × ℕ) :=
  (List.finRange b).flatMap fun a : Fin b =>
    (List.finRange ((a : ℕ) + 1)).reverse.map fun j : Fin ((a : ℕ) + 1) =>
      (Fin.castLE (Nat.succ_le_of_lt a.isLt) j, (a : ℕ) + 1)

/-! ## Layer 2: Networks on the hypercube, checked from the neighbours -/

/-- The position `i ⊕ 2 ^ j` of `{0, …, 2 ^ b − 1}`: `i` with its binary digit `j` changed
(README 1.3, 2.1), for `j < b`; for `j ≥ b` the position `i` itself. -/
def flipBit {b : ℕ} (j : ℕ) (i : Fin (2 ^ b)) : Fin (2 ^ b) :=
  if hj : j < b then
    ⟨(i : ℕ) ^^^ 2 ^ j, Nat.xor_lt_two_pow i.2 (Nat.pow_lt_pow_right (by decide) hj)⟩
  else i

/-- A network on `2 ^ b` positions over a set `α` (README 2.1): a depth `d` and, for each layer
`t < d`, a bit index `j_t < b` and an update `u_t : {0, …, 2 ^ b − 1} × α × α → α`. -/
structure Network (α : Type*) (b : ℕ) where
  /-- The depth `d`. -/
  depth : ℕ
  /-- The bit index `j_t` of the layer `t`. -/
  bit : Fin depth → Fin b
  /-- The update `u_t(i, own, partner)` of the layer `t`. -/
  update : Fin depth → Fin (2 ^ b) → α → α → α

/-- The neighbour `ν(p, j)` of a processor `p ∈ {0, 1} ^ L` across `j < L`: `p` with the
coordinate `j` changed. -/
def neighbour {L : ℕ} (p : Fin L → Bool) (j : Fin L) : Fin L → Bool :=
  Function.update p j (!p j)

/-- The flattening bijection `(p, r) ↦ σ(p) · 2 ^ h + r` of `{0, 1} ^ L × {0, …, 2 ^ h − 1}` onto
`{0, …, 2 ^ (L + h) − 1}`, where `σ(p) = Σ_j p_j · 2 ^ j` is the site of `p` (README 2.2). -/
def slot (L h : ℕ) : (Fin L → Bool) × Fin (2 ^ h) ≃ Fin (2 ^ (L + h)) :=
  ((Equiv.prodCongr
      ((Equiv.arrowCongr (Equiv.refl (Fin L)) finTwoEquiv.symm).trans finFunctionFinEquiv)
      (Equiv.refl (Fin (2 ^ h)))).trans finProdFinEquiv).trans
    (finCongr (pow_add 2 L h).symm)

/-- The flattening of a family of blocks `x_p ∈ α ^ (2 ^ h)`, one at each processor:
`X(σ(p) · 2 ^ h + r) = x_p(r)` (README 2.2). -/
def flatten {α : Type*} {L h : ℕ} (x : (Fin L → Bool) → Fin (2 ^ h) → α) :
    Fin (2 ^ (L + h)) → α :=
  fun i => x ((slot L h).symm i).1 ((slot L h).symm i).2

namespace Network

variable {α : Type*}

/-- The run of a network on `X` (README 2.1): `R_0 = X` and
`R_(t+1)(i) = u_t(i, R_t(i), R_t(i ⊕ 2 ^ j_t))`, for `t ≤ d`. -/
def run {b : ℕ} (N : Network α b) (X : Fin (2 ^ b) → α) :
    Fin (N.depth + 1) → Fin (2 ^ b) → α :=
  Fin.induction (motive := fun _ => Fin (2 ^ b) → α) X
    (fun t R i => N.update t i (R i) (R (flipBit (N.bit t) i)))

/-- The true trace `τ_p(t)(r) = R_t(σ(p) · 2 ^ h + r)` of the processor `p` (README 2.2), for a
network on `2 ^ (L + h)` positions and the flattening of a family of blocks. -/
def trueTrace {L h : ℕ} (N : Network α (L + h)) (x : (Fin L → Bool) → Fin (2 ^ h) → α)
    (p : Fin L → Bool) : Fin (N.depth + 1) → Fin (2 ^ h) → α :=
  fun t r => N.run (flatten x) t (slot L h (p, r))

/-- The check at the processor `p` of a block `y` and a star (`own`, `across`) of traces
(README 2.2): `own 0 = y`, and every layer `t` computes `own (t + 1)` from `own t` and the partner
entry, read in `own t` at `r ⊕ 2 ^ j_t` when `j_t < h` and in the trace read across `j_t − h`
otherwise. -/
def Check {L h : ℕ} (N : Network α (L + h)) (p : Fin L → Bool) (y : Fin (2 ^ h) → α)
    (own : Fin (N.depth + 1) → Fin (2 ^ h) → α)
    (across : Fin L → Fin (N.depth + 1) → Fin (2 ^ h) → α) : Prop :=
  own 0 = y ∧ ∀ (t : Fin N.depth) (r : Fin (2 ^ h)),
    own t.succ r = N.update t (slot L h (p, r)) (own t.castSucc r)
      (if hj : (N.bit t : ℕ) < h then own t.castSucc (flipBit (N.bit t) r)
        else across ⟨(N.bit t : ℕ) - h, by have := (N.bit t).isLt; omega⟩ t.castSucc r)

/-- **The check from the neighbours** (README 2.2). For a network on `2 ^ (L + h)` positions over
any set, a family of traces, one at each processor, passes the check at every processor (with the
star of its own trace and those of its `L` neighbours) if and only if it is the family of the true
traces. -/
theorem check_iff {L h : ℕ} (N : Network α (L + h)) (x : (Fin L → Bool) → Fin (2 ^ h) → α)
    (v : (Fin L → Bool) → Fin (N.depth + 1) → Fin (2 ^ h) → α) :
    (∀ p, N.Check p (x p) (v p) (fun j => v (neighbour p j))) ↔ ∀ p, v p = N.trueTrace x p := by
  sorry

end Network

/-- The sorter on `2 ^ b` positions (README 2.3): its layer `t` is the `t`-th layer `(j, a)` of
`Λ_b`, with `j_t = j` and `u_t(i, own, partner)` the minimum of `own` and `partner` when the bits
`j` and `a` of `i` agree and their maximum otherwise. -/
def sorter (α : Type*) [LinearOrder α] (b : ℕ) : Network α b where
  depth := (bitonicList b).length
  bit t := ((bitonicList b).get t).1
  update t i own partner :=
    if (i : ℕ).testBit ((bitonicList b).get t).1 = (i : ℕ).testBit ((bitonicList b).get t).2 then
      min own partner
    else max own partner

/-- The sorted check at `p` (README 2.3): the check of the sorter together with
`own d = y`, `d` the depth. -/
def CheckSorted {α : Type*} [LinearOrder α] {L h : ℕ} (p : Fin L → Bool) (y : Fin (2 ^ h) → α)
    (own : Fin ((sorter α (L + h)).depth + 1) → Fin (2 ^ h) → α)
    (across : Fin L → Fin ((sorter α (L + h)).depth + 1) → Fin (2 ^ h) → α) : Prop :=
  (sorter α (L + h)).Check p y own across ∧ own (Fin.last _) = y

/-- **The sorted check** (README 2.3(b)). For values in a linear order, a family of traces of
the sorter passes the sorted check at every processor if and only if it is the family of the true
traces and the flattened input is ascending. -/
theorem checkSorted_iff {α : Type*} [LinearOrder α] {L h : ℕ}
    (x : (Fin L → Bool) → Fin (2 ^ h) → α)
    (v : (Fin L → Bool) → Fin ((sorter α (L + h)).depth + 1) → Fin (2 ^ h) → α) :
    (∀ p, CheckSorted p (x p) (v p) (fun j => v (neighbour p j))) ↔
      (∀ p, v p = (sorter α (L + h)).trueTrace x p) ∧ Monotone (flatten x) := by
  sorry

/-! ## Layer 3: Totals per address, by sorting and one scan -/

/-- **The scan** (README 3.2(a)). Let letters carry a linear order in which the letters with one
address are consecutive, and let the limits be nonnegative. For an ascending array `a` of `2 ^ b`
letters and integers `z_i`, with a cut at `i` when `i = 0` or `a_i` and `a_(i − 1)` have different
addresses (`0 − 1` being `2 ^ b − 1`), the step holds at every `i`
(`z_i = amount(a_i) + (0 if there is a cut at i, else z_(i − 1))`, and
`z_(i − 1) ≤ ℓ(address of a_(i − 1))` if there is a cut at `i`) if and only if every `z_i` is the
running sum of the amounts of the letters up to `i` with the address of `a_i`, and the total
amount at every address is at most its limit. -/
theorem scan_iff {Λ A : Type*} [LinearOrder Λ] (addr : Λ → A) (amount : Λ → ℤ) (limit : A → ℤ)
    (hlimit : ∀ d, 0 ≤ limit d)
    (hrun : ∀ l m n : Λ, l ≤ m → m ≤ n → addr l = addr n → addr m = addr l)
    {b : ℕ} (a : Fin (2 ^ b) → Λ) (ha : Monotone a) (z : Fin (2 ^ b) → ℤ) :
    (∀ i : Fin (2 ^ b),
      z i = amount (a i) +
          (if i = 0 ∨ addr (a i) ≠ addr (a (i - 1)) then 0 else z (i - 1)) ∧
        (i = 0 ∨ addr (a i) ≠ addr (a (i - 1)) → z (i - 1) ≤ limit (addr (a (i - 1))))) ↔
      (∀ i, z i = ∑ j ∈ Finset.univ.filter (fun j => j ≤ i ∧ addr (a j) = addr (a i)),
          amount (a j)) ∧
        ∀ d, ∑ i ∈ Finset.univ.filter (fun i => addr (a i) = d), amount (a i) ≤ limit d := by
  sorry

/-! ## Layer 7: The simulation of a soup

The objects of NoPatchRuleByDiagonalization §§1.1, 1.3, 1.4 and 3.1 that the pin form and the host
diagonal use, restated, and the pin form. -/

/-- A reading (NoPatchRuleByDiagonalization §1.1): the dyadic reading, or the reading modulo an
integer `m ≥ 2`. -/
inductive Reading
  /-- The dyadic reading. -/
  | dyadic
  /-- The reading modulo `m`. -/
  | modulo (m : ℕ) (hm : 2 ≤ m)

/-- The exponent weight `ω_φ(e)` (NoPatchRuleByDiagonalization §1.1): `2 ^ e` in the dyadic
reading and `[e = 0]` modulo `m`. -/
def Reading.weight : Reading → ℤ → ℝ
  | .dyadic, e => (2 : ℝ) ^ e
  | .modulo _ _, e => if e = 0 then 1 else 0

/-- A scale (NoPatchRuleByDiagonalization §1.3): natural numbers `f` and `T` with
`10 ^ 5000 ≤ f < T` and `T ^ f < 2 ^ T`. -/
structure Scale where
  /-- The auxiliary parameter `f`. -/
  f : ℕ
  /-- The parameter `T`. -/
  T : ℕ
  le_f : 10 ^ 5000 ≤ f
  f_lt_T : f < T
  pow_lt : T ^ f < 2 ^ T

namespace Scale

variable (s : Scale)

/-- `B(i) = 2 ^ (i T)`. -/
def B (i : ℕ) : ℕ := 2 ^ (i * s.T)

/-- `L = B(10 ^ 6)`, the length of a processor's word. -/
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

/-- Cable contents of a processor: `n` bits on each of its `L` cables. -/
abbrev Cables : Type := Fin s.L → Fin s.n → Bool

/-- A wiring: the two ends of every cable read its bits in opposite orders. -/
def IsWiring (c : s.Processor → s.Cables) : Prop :=
  ∀ p j k, c p j k = c (neighbour p j) j k.rev

/-- The `L + 1` bits of a processor with its bit. -/
def inputBits : Set (s.Processor × Bool → Bool) :=
  Set.range (fun (j : Fin s.L) (pb : s.Processor × Bool) => pb.1 j) ∪ {fun pb => pb.2}

/-- The bits of the argument `(p, β, i, c)` of a host: the `L` bits of `p`, the bit `β`, the
binary digits of the pin `i` and the `L · n` bits of `c`. -/
def argumentBits : Set (s.Processor × Bool × Fin (s.D + 1) × s.Cables → Bool) :=
  Set.range (fun (j : Fin s.L) a => a.1 j) ∪ {fun a => a.2.1} ∪
    Set.range (fun (i : Fin (Nat.clog 2 (s.D + 1))) a => (a.2.2.1 : ℕ).testBit i) ∪
    Set.range (fun (jk : Fin s.L × Fin s.n) a => a.2.2.2 jk.1 jk.2)

end Scale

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

/-- Fastness: length at most `k`, and the indicator of the image derivable from the coordinate
bits with width `w` and cost `k`. -/
def Fast (w k : ℕ) : Prop :=
  Fintype.card P.Index ≤ k ∧
    Derivable w (Set.range fun (i : P.Index) (u : P.Index → Bool) => u i) k
      {fun u => decide (u ∈ Set.range P.bits)}

/-- Easy maps: every presentation bit of `g` is derivable with width `w` and cost `k` from
`A`. -/
def Easy (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (g : X → Y) : Prop :=
  ∀ i : P.Index, Derivable w A k {fun x => P.bits (g x) i}

/-- Emission: `q` is a sum of at most `k` slots, each an easy destination and a derivable amount
of absolute value at most `2 ^ k`. -/
def Emits (w : ℕ) (A : Set (X → Bool)) (k : ℕ) (q : X → Y → ℤ) : Prop :=
  ∃ (J : Type) (_ : Fintype J), Fintype.card J ≤ k ∧
    ∃ (dst : J → X → Y) (amount : J → X → ℤ),
      (∀ j, P.Easy w A k (dst j)) ∧ (∀ j, IntDerivable w A k (amount j)) ∧
        (∀ j x, |amount j x| ≤ 2 ^ k) ∧ ∀ x, q x = ∑ j, Pi.single (dst j x) (amount j x)

end Presentation

end BitLanguage

/-- A soup at a scale (NoPatchRuleByDiagonalization §3.1, after ArithmeticTensorPricesPartII
§8.1). -/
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

/-- The value `S_φ(x)`: the sum over the multisets `μ` valid at `x` of `ω_φ(e(μ))` times the
product of their weights. -/
def value (φ : Reading) (x : s.Input) : ℝ :=
  ∑ᶠ μ : {μ : Multiset S.Row // S.Valid x μ},
    φ.weight (S.exponentSum μ.1) * ((μ.1.map S.weight).prod : ℝ)

/-- The signed count `c_i(x)`: the sum of the products of the weights over the multisets valid
at `x` with exponent sum `-i`. -/
def signedCount (x : s.Input) (i : Fin (s.D + 1)) : ℤ :=
  ∑ᶠ μ : {μ : Multiset S.Row // S.Valid x μ ∧ S.exponentSum μ = -(i : ℤ)},
    (μ.1.map S.weight).prod

/-- Smallness of type B: `cap ≤ N · B(10 ^ 1000 - 10 ^ 899)`. -/
def SmallB : Prop :=
  S.cap ≤ s.N * s.B (10 ^ 1000 - 10 ^ 899)

/-- Fastness with width `w` and cost `k` (ArithmeticTensorPricesPartII §8.1, read in
NoPatchRuleByDiagonalization §1.4). -/
def Fast (w k : ℕ) : Prop :=
  ∃ (R : Presentation S.Row) (K : Presentation S.Key) (C : Presentation S.Coord),
    R.Fast w k ∧ K.Fast w k ∧ C.Fast w k ∧
      K.Easy w R.bitSet k S.key ∧
      IntDerivable w R.bitSet k S.weight ∧
      IntDerivable w R.bitSet k S.exponent ∧ (∀ r, |S.exponent r| ≤ 2 ^ k) ∧
      Derivable w C.bitSet k {S.threshold} ∧
      C.Emits w R.bitSet k S.charge ∧
      C.Emits w s.inputBits k fun pb => S.extCharge pb.1 pb.2

/-- Fast of type B: width `B(30000)` and cost `B(10 ^ 600)`. -/
def FastB : Prop := S.Fast (s.B 30000) (s.B (10 ^ 600))

end Soup

/-- A host at a scale (NoPatchRuleByDiagonalization §3.1): an integer `F(p, β, i, c)` of a
processor, a bit, a pin `i ≤ D` and cable contents. -/
abbrev Host (s : Scale) : Type :=
  s.Processor → Bool → Fin (s.D + 1) → s.Cables → ℤ

namespace Host

variable {s : Scale} (F : Host s)

/-- The pin counts `C_i(x) = Σ_c Π_p F(p, x(p), i, c_p)` over the wirings `c`. -/
def pinCount (x : s.Input) (i : Fin (s.D + 1)) : ℤ :=
  ∑ᶠ c : {c : s.Processor → s.Cables // s.IsWiring c}, ∏ p, F p (x p) i (c.1 p)

/-- The value `F_φ(x) = Σ_i ω_φ(-i) C_i(x)`. -/
def value (φ : Reading) (x : s.Input) : ℝ :=
  ∑ i : Fin (s.D + 1), φ.weight (-(i : ℤ)) * (F.pinCount x i : ℝ)

/-- A fast host: `|F| ≤ 1`, and `F` derivable with width `B(50)` and cost `B(10 ^ 1200)` from the
bits of its argument. -/
def Fast : Prop :=
  (∀ p β i c, |F p β i c| ≤ 1) ∧
    IntDerivable (s.B 50) s.argumentBits (s.B (10 ^ 1200))
      fun a => F a.1 a.2.1 a.2.2.1 a.2.2.2

end Host

/-- **The pin form of the host diagonal** (README 7.5). At every scale some fast host `F` has,
for every soup `S` small and fast of type B, an input `x` with `C_i(x) = [i = 0] + c_i(x)` at
every pin `i`. -/
theorem exists_fast_host_pinCount (s : Scale) :
    ∃ F : Host s, F.Fast ∧ ∀ S : Soup s, S.SmallB → S.FastB →
      ∃ x : s.Input, ∀ i : Fin (s.D + 1),
        F.pinCount x i = (if (i : ℕ) = 0 then 1 else 0) + S.signedCount x i := by
  sorry

/-! ## Layer 8: The host diagonal -/

/-- **The host diagonal in every reading** (README 8.1). At every scale one fast host `F` has, for
every reading `φ` and every soup `S` small and fast of type B, an input `x` with
`F_φ(x) = 1 + S_φ(x)`. -/
theorem hostDiagonal (s : Scale) :
    ∃ F : Host s, F.Fast ∧ ∀ (φ : Reading) (S : Soup s), S.SmallB → S.FastB →
      ∃ x : s.Input, F.value φ x = 1 + S.value φ x := by
  sorry

end TauCetiRoadmap.NoPatchRuleByDiagonalizationPartV
