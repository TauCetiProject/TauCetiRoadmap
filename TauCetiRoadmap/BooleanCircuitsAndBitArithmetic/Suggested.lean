module

import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.Data.ENat.Lattice
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Logic.Equiv.Fin.Rotate
import TauCeti.Combinatorics.ComparatorNetwork.Basic
import TauCeti.Combinatorics.ComparatorNetwork.Depth
import TauCeti.Logic.Propositional.Clause

/-!
# Boolean circuits and bit arithmetic: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need, each with a real body. The README's other targets, its API lists and
its Checks are not restated here.

A bit is a `Bool` and a word of length `n` is a map `Fin n → Bool`, bit `0` the least significant.
A basis is a set of Boolean functions, each given with its arity; a circuit applies functions of
the basis, gate after gate, to inputs, constants and earlier gates. Inputs and constants are free
sources: the size of a circuit is its number of gates.

The headline theorems stated here:

* every function of `n ≥ 2` bits has a circuit over `B₂` with at most `3·2^(n−2) − 2` gates and
  depth at most `2n − 3` (2.1), and for `n ≥ 6` some function needs more than `2^n/(2n)` gates
  (2.5);
* change of basis (2.3);
* the gate equations have exactly one solution, the gate values (3.1); they are a formula in
  conjunctive normal form whose models are the solutions (3.3); and a row of argument values is
  accepted exactly when every pair of its columns agrees with an accepted row (3.5);
* addition, comparison, multiplication and division of words over `B₂` with their gate counts
  (5.1, 5.3, 6.1, 6.2);
* a comparator network and a circuit `T` of a strict test give one circuit on words that computes
  the network on every linear order on which `T` is the strict test (8.2);
  the bitonic merge sorts every bitonic input, and the bitonic sorting network sorts every
  linear order, with their counts and depths (8.3, 8.4);
* a network that sorts `Bool` sorts padded records stably, with the position as last key (9.1);
* a memory trace is consistent exactly when, along the stable sort of its addresses, every read
  sees the previous operation at its address or the initial content (10.3).

Every headline theorem of the README is statable at the pins and is stated here.
-/

open Finset

namespace TauCetiRoadmap.BooleanCircuitsAndBitArithmetic

/-! ## Layer 1: circuits over a basis -/

/-- 1.1 A basis: a set of Boolean functions, each given with its arity `m` as a function
`(Fin m → Bool) → Bool`. Only functions of positive arity are used as gates. -/
abbrev BoolBasis : Type := Set (Σ m : ℕ, (Fin m → Bool) → Bool)

/-- 1.1 The basis `B_r` of all Boolean functions of arity between `1` and `r`. -/
def fullBasis (r : ℕ) : BoolBasis := {ω | 1 ≤ ω.1 ∧ ω.1 ≤ r}

/-- 1.1 The value of a source on the input `x`, given the values `v` of the gates before it: an
input `Sum.inl i` reads `x i`, a constant `Sum.inr (Sum.inl b)` is `b`, and an earlier gate
`Sum.inr (Sum.inr l)` reads `v l`. -/
def readSource {n k : ℕ} (x : Fin n → Bool) (v : Fin k → Bool) : Fin n ⊕ Bool ⊕ Fin k → Bool
  | .inl i => x i
  | .inr (.inl b) => b
  | .inr (.inr l) => v l

/-- 1.1 The depth of a source, given the depths `d` of the gates before it: inputs and constants
have depth `0`. -/
def sourceDepth {n k : ℕ} (d : Fin k → ℕ) : Fin n ⊕ Bool ⊕ Fin k → ℕ
  | .inr (.inr l) => d l
  | _ => 0

/-- 1.1 A circuit over the basis `Ω` with `n` inputs and `p` outputs: gates `0, …, size − 1`,
gate `k` applying a function of `Ω` of positive arity to sources, each an input, a constant or a
gate `l < k`; and `p` outputs, each a source. -/
structure BoolCircuit (Ω : BoolBasis) (n p : ℕ) where
  /-- The number of gates. -/
  size : ℕ
  /-- The arity of each gate. -/
  arity : Fin size → ℕ
  /-- Every gate has positive arity. -/
  arity_pos : ∀ k, 0 < arity k
  /-- The function each gate applies. -/
  op : (k : Fin size) → (Fin (arity k) → Bool) → Bool
  /-- Each gate applies a function of the basis. -/
  op_mem : ∀ k, (⟨arity k, op k⟩ : Σ m : ℕ, (Fin m → Bool) → Bool) ∈ Ω
  /-- The arguments of gate `k`: inputs, constants or earlier gates. -/
  arg : (k : Fin size) → Fin (arity k) → Fin n ⊕ Bool ⊕ Fin k
  /-- The outputs: inputs, constants or gates. -/
  out : Fin p → Fin n ⊕ Bool ⊕ Fin size

namespace BoolCircuit

variable {Ω : BoolBasis} {n p : ℕ}

/-- 1.1 The value of gate `k` on the input `x`, by recursion on `k`. -/
def gateVal (C : BoolCircuit Ω n p) (x : Fin n → Bool) (k : Fin C.size) : Bool :=
  C.op k fun j =>
    readSource x (fun l : Fin k => C.gateVal x (Fin.castLT l (l.isLt.trans k.isLt))) (C.arg k j)
termination_by k.val
decreasing_by exact l.isLt

/-- 1.1 The function computed by a circuit: the values of its outputs. -/
def eval (C : BoolCircuit Ω n p) (x : Fin n → Bool) : Fin p → Bool :=
  fun o => readSource x (C.gateVal x) (C.out o)

/-- 1.1 The depth of gate `k`: one more than the largest depth of its arguments. -/
def gateDepth (C : BoolCircuit Ω n p) (k : Fin C.size) : ℕ :=
  1 + Finset.univ.sup fun j : Fin (C.arity k) =>
    sourceDepth (fun l : Fin k => C.gateDepth (Fin.castLT l (l.isLt.trans k.isLt))) (C.arg k j)
termination_by k.val
decreasing_by exact l.isLt

/-- 1.1 The depth of a circuit: the largest depth of an output, `0` when there is none. -/
def depth (C : BoolCircuit Ω n p) : ℕ :=
  Finset.univ.sup fun o => sourceDepth C.gateDepth (C.out o)

/-- 3.1 The gate equations of `C` at the input `x`, in the unknowns `v`: the value of each gate is
its function applied to its arguments, read from `x`, the constants and `v`. -/
def GateEqs (C : BoolCircuit Ω n p) (x : Fin n → Bool) (v : Fin C.size → Bool) : Prop :=
  ∀ k, v k = C.op k fun j =>
    readSource x (fun l : Fin k => v (Fin.castLT l (l.isLt.trans k.isLt))) (C.arg k j)

end BoolCircuit

/-- 1.1 `C_Ω(f)`: the least size of a circuit over `Ω` computing `f`, `⊤` when there is none. -/
noncomputable def circuitSize (Ω : BoolBasis) {n p : ℕ} (f : (Fin n → Bool) → Fin p → Bool) :
    ℕ∞ :=
  ⨅ (C : BoolCircuit Ω n p) (_ : C.eval = f), (C.size : ℕ∞)

/-- 1.1 `D_Ω(f)`: the least depth of a circuit over `Ω` computing `f`, `⊤` when there is none. -/
noncomputable def circuitDepth (Ω : BoolBasis) {n p : ℕ} (f : (Fin n → Bool) → Fin p → Bool) :
    ℕ∞ :=
  ⨅ (C : BoolCircuit Ω n p) (_ : C.eval = f), (C.depth : ℕ∞)

/-! ## Layer 2: every Boolean function -/

/-- 2.1 Every function of `n ≥ 2` bits has a circuit over `B₂` with at most `3·2^(n−2) − 2` gates
and depth at most `2n − 3`. -/
theorem exists_circuit_fullBasis_two (n : ℕ) (hn : 2 ≤ n) (f : (Fin n → Bool) → Bool) :
    ∃ C : BoolCircuit (fullBasis 2) n 1, (C.eval = fun x _ => f x) ∧
      C.size ≤ 3 * 2 ^ (n - 2) - 2 ∧ C.depth ≤ 2 * n - 3 := by
  sorry

/-- 2.3 Change of basis: if every function of `Ω` has a circuit over `Ω'` with at most `c` gates
and depth at most `e`, then `C_Ω'(f) ≤ c·C_Ω(f)` and `D_Ω'(f) ≤ e·D_Ω(f)` for every `f` that has
a circuit over `Ω`. -/
theorem circuitSize_le_mul_and_circuitDepth_le_mul (Ω Ω' : BoolBasis) (c e : ℕ)
    (hΩ : ∀ ω ∈ Ω, ∃ C : BoolCircuit Ω' ω.1 1,
      (C.eval = fun x _ => ω.2 x) ∧ C.size ≤ c ∧ C.depth ≤ e)
    {n p : ℕ} (f : (Fin n → Bool) → Fin p → Bool) (hf : circuitSize Ω f < ⊤) :
    circuitSize Ω' f ≤ c * circuitSize Ω f ∧ circuitDepth Ω' f ≤ e * circuitDepth Ω f := by
  sorry

/-- 2.5 For `n ≥ 6` some function of `n` bits has `C_(B₂)(f) > 2^n/(2n)`. -/
theorem exists_two_pow_lt_mul_circuitSize (n : ℕ) (hn : 6 ≤ n) :
    ∃ f : (Fin n → Bool) → Fin 1 → Bool,
      (2 ^ n : ℕ∞) < 2 * n * circuitSize (fullBasis 2) f := by
  sorry

/-! ## Layer 3: gate equations -/

/-- 3.1 For each input the gate equations have exactly one solution, the values of the gates. -/
theorem BoolCircuit.gateEqs_iff {Ω : BoolBasis} {n p : ℕ} (C : BoolCircuit Ω n p)
    (x : Fin n → Bool) (v : Fin C.size → Bool) : C.GateEqs x v ↔ v = C.gateVal x := by
  sorry

/-- 3.3 For a circuit of fan-in at most `r`, the gate equations are a formula in conjunctive
normal form over the variables `x_0, …, x_(n−1), v_0, …, v_(s−1)`, with at most `2^r·s` clauses of
at most `r + 1` literals each, whose models are exactly the solutions of the gate equations. -/
theorem BoolCircuit.exists_cnf_models_iff {Ω : BoolBasis} {n p : ℕ} (C : BoolCircuit Ω n p)
    (r : ℕ) (hr : ∀ k, C.arity k ≤ r) :
    ∃ φ : TauCeti.Propositional.CNF (Fin n ⊕ Fin C.size),
      φ.card ≤ 2 ^ r * C.size ∧ (∀ cl ∈ φ, cl.card ≤ r + 1) ∧
      ∀ τ : Fin n ⊕ Fin C.size → Bool,
        TauCeti.Propositional.Models τ (φ : Set (TauCeti.Propositional.Clause _)) ↔
          C.GateEqs (τ ∘ Sum.inl) (τ ∘ Sum.inr) := by
  sorry

/-- 3.5 The row of argument values of a circuit at the input `x`: the input bits, and for each
gate `k` the values of its arguments, padded with `false` to `q` entries. -/
def BoolCircuit.argRow {Ω : BoolBasis} {n p : ℕ} (C : BoolCircuit Ω n p) (q : ℕ)
    (x : Fin n → Bool) : (Fin n → Bool) × (Fin C.size → Fin q → Bool) :=
  (x, fun k j =>
    if h : j.val < C.arity k then
      readSource x (fun l : Fin k => C.gateVal x (Fin.castLT l (l.isLt.trans k.isLt)))
        (C.arg k ⟨j.val, h⟩)
    else false)

/-- 3.5 Two rows agree in a column: an input column `Sum.inl i` or a gate column `Sum.inr k`. -/
def RowsAgreeAt {n s q : ℕ} (a b : (Fin n → Bool) × (Fin s → Fin q → Bool)) :
    Fin n ⊕ Fin s → Prop
  | .inl i => a.1 i = b.1 i
  | .inr k => a.2 k = b.2 k

/-- 3.5 The pairwise form: for a circuit with one output, fan-in at most `q` and at least one
input or gate, a row lies in the table of the rows of argument values at the accepted inputs if
and only if, for every two columns, equal or distinct, some row of the table agrees with it in
both. -/
theorem BoolCircuit.mem_acceptedRows_iff {Ω : BoolBasis} {n : ℕ} (C : BoolCircuit Ω n 1)
    (q : ℕ) (hq : ∀ k, C.arity k ≤ q) (hns : 1 ≤ n + C.size)
    (y : (Fin n → Bool) × (Fin C.size → Fin q → Bool)) :
    y ∈ {t | ∃ x, C.eval x 0 = true ∧ C.argRow q x = t} ↔
      ∀ c c' : Fin n ⊕ Fin C.size, ∃ t ∈ {t | ∃ x, C.eval x 0 = true ∧ C.argRow q x = t},
        RowsAgreeAt t y c ∧ RowsAgreeAt t y c' := by
  sorry

/-! ## Layer 4: codes of integers on words -/

/-- 4.1 The numeral of a word: `num(b) = Σ_i b_i·2^i`. -/
def num {n : ℕ} (b : Fin n → Bool) : ℕ := ∑ i, (b i).toNat * 2 ^ (i : ℕ)

/-! ## Layer 5: linear-size arithmetic -/

/-- 5.1 For `n ≥ 1`, the sum of two words of length `n`, as a word of length `n + 1`, has a
circuit over `B₂` with at most `5n − 3` gates and depth at most `2n − 1`. -/
theorem exists_adder (n : ℕ) (hn : 1 ≤ n) :
    ∃ C : BoolCircuit (fullBasis 2) (n + n) (n + 1),
      C.size ≤ 5 * n - 3 ∧ C.depth ≤ 2 * n - 1 ∧
      ∀ x y : Fin n → Bool, num (C.eval (Fin.append x y)) = num x + num y := by
  sorry

/-- 5.3 For `n ≥ 1`, the comparisons `[num x < num y]` and `[num x ≤ num y]` of two words of length
`n` each have a circuit over `B₂` with at most `4n − 3` gates and depth at most `2n − 1`. -/
theorem exists_comparators (n : ℕ) (hn : 1 ≤ n) :
    (∃ C : BoolCircuit (fullBasis 2) (n + n) 1,
      C.size ≤ 4 * n - 3 ∧ C.depth ≤ 2 * n - 1 ∧
      ∀ x y : Fin n → Bool, C.eval (Fin.append x y) 0 = decide (num x < num y)) ∧
    ∃ C : BoolCircuit (fullBasis 2) (n + n) 1,
      C.size ≤ 4 * n - 3 ∧ C.depth ≤ 2 * n - 1 ∧
      ∀ x y : Fin n → Bool, C.eval (Fin.append x y) 0 = decide (num x ≤ num y) := by
  sorry

/-! ## Layer 6: quadratic-size arithmetic -/

/-- 6.1 For `a, b ≥ 1`, the product of a word of length `a` and a word of length `b`, as a word of
length `a + b`, has a circuit over `B₂` with at most `ab + (b − 1)(5a − 3)` gates; for
`a = b = n` this is `6n² − 8n + 3`. -/
theorem exists_multiplier (a b : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    ∃ C : BoolCircuit (fullBasis 2) (a + b) (a + b),
      C.size ≤ a * b + (b - 1) * (5 * a - 3) ∧
      ∀ (x : Fin a → Bool) (y : Fin b → Bool), num (C.eval (Fin.append x y)) = num x * num y := by
  sorry

/-- 6.2 For `n ≥ 1`, the quotient and the remainder of a word `x` of length `n` by a word `d` of
length `n` with `num d ≥ 1` have a circuit over `B₂` with at most `8n² + 3n` gates: the first `n`
outputs are the quotient and the last `n` the remainder. -/
theorem exists_divider (n : ℕ) (hn : 1 ≤ n) :
    ∃ C : BoolCircuit (fullBasis 2) (n + n) (n + n),
      C.size ≤ 8 * n ^ 2 + 3 * n ∧
      ∀ x d : Fin n → Bool, 1 ≤ num d →
        num (fun i : Fin n => C.eval (Fin.append x d) (Fin.castAdd n i)) = num x / num d ∧
        num (fun i : Fin n => C.eval (Fin.append x d) (Fin.natAdd n i)) = num x % num d := by
  sorry

/-! ## Layer 8: comparator networks on words and the bitonic networks -/

/-- Conventions; 8.2. A tuple of `N` words of length `w` as one word of `N·w` bits, the word `j`
occupying the bits `j·w` to `j·w + w − 1`. -/
def flatten {N w : ℕ} (y : Fin N → Fin w → Bool) : Fin (N * w) → Bool :=
  fun t => y (finProdFinEquiv.symm t).1 (finProdFinEquiv.symm t).2

/-- 8.2 Let `T` be a circuit over `B₂` on two words of length `w`, with at most `k` gates and depth
at most `e`. For every comparator network `c` on `N` wires there is one circuit over `B₂`, built
from `T` and `c`, with at most `length(c)·(k + 4w)` gates and depth at most
`depth(c)·(max(e, 1) + 2)`, that computes the map `y ↦ TauCeti.ComparatorNetwork.apply c y` on
`Y^N`, read on the codes, for every linearly ordered set `Y` coded on `w` bits by `code` on which
`T` computes the strict test `(u, v) ↦ [u < v]`. -/
theorem exists_circuit_network_apply {w k e : ℕ}
    (T : BoolCircuit (fullBasis 2) (w + w) 1) (hTk : T.size ≤ k) (hTe : T.depth ≤ e)
    {N : ℕ} (c : TauCeti.ComparatorNetwork N) :
    ∃ C : BoolCircuit (fullBasis 2) (N * w) (N * w),
      C.size ≤ c.length * (k + 4 * w) ∧ C.depth ≤ c.depth * (max e 1 + 2) ∧
      ∀ (Y : Type*) [LinearOrder Y] (code : Y → Fin w → Bool),
        (∀ u v : Y, T.eval (Fin.append (code u) (code v)) 0 = decide (u < v)) →
        ∀ y : Fin N → Y, C.eval (flatten (code ∘ y)) = flatten (code ∘ c.apply y) := by
  sorry

/-- 8.3 The partner of the wire `i` at a stage `j`: the wire whose index differs from `i` in bit
`j` alone (reduced modulo `2^h`, which changes nothing for `j < h`). -/
def bitPartner (h j : ℕ) (i : Fin (2 ^ h)) : Fin (2 ^ h) :=
  ⟨(i.val ^^^ 2 ^ j) % 2 ^ h, Nat.mod_lt _ (Nat.two_pow_pos h)⟩

/-- 8.3 Stage `j` of the bitonic merge on `2^h` wires: the comparators `(i, i + 2^j)` for the
`i < 2^h` whose bit `j` is `0`. -/
def bitonicMergeStage (h j : ℕ) : TauCeti.ComparatorNetwork (2 ^ h) :=
  (List.finRange (2 ^ h)).filterMap fun i =>
    if i.val.testBit j then none else some (i, bitPartner h j i)

/-- 8.3 The bitonic merge on `2^h` wires: the stages `j = h − 1, …, 0`. -/
def bitonicMerge (h : ℕ) : TauCeti.ComparatorNetwork (2 ^ h) :=
  (List.range h).reverse.flatMap (bitonicMergeStage h)

/-- 8.3 A sequence is bitonic when one of its cyclic rotations is nondecreasing on an initial
segment of the indices and nonincreasing on the rest. -/
def IsBitonic {β : Type*} [LinearOrder β] {N : ℕ} (x : Fin N → β) : Prop :=
  ∃ r k : ℕ, MonotoneOn (x ∘ ⇑(finRotate N ^ r)) {i | i.val < k} ∧
    AntitoneOn (x ∘ ⇑(finRotate N ^ r)) {i | k ≤ i.val}

/-- 8.3 The bitonic merge on `2^h` wires is standard, has `h·2^(h−1)` comparators and depth `h`. -/
theorem bitonicMerge_length_depth (h : ℕ) :
    (∀ q ∈ bitonicMerge h, q.1 < q.2) ∧ (bitonicMerge h).length = h * 2 ^ (h - 1) ∧
      (bitonicMerge h).depth = h := by
  sorry

/-- 8.3 The bitonic merge sorts every bitonic input, over every linear order. -/
theorem monotone_bitonicMerge_apply (h : ℕ) {β : Type*} [LinearOrder β] (x : Fin (2 ^ h) → β)
    (hx : IsBitonic x) : Monotone ((bitonicMerge h).apply x) := by
  sorry

/-- 8.4 Stage `j` of phase `m` of the bitonic sorting network on `2^h` wires: the comparator
joining `i` and `i + 2^j`, for the `i` whose bit `j` is `0`, puts the minimum on `i` when bit `m`
of `i` is `0` and on `i + 2^j` otherwise. -/
def bitonicSortStage (h m j : ℕ) : TauCeti.ComparatorNetwork (2 ^ h) :=
  (List.finRange (2 ^ h)).filterMap fun i =>
    if i.val.testBit j then none
    else if i.val.testBit m then some (bitPartner h j i, i) else some (i, bitPartner h j i)

/-- 8.4 The bitonic sorting network on `2^h` wires: for `m = 1, …, h`, the stages
`j = m − 1, …, 0` of phase `m`. -/
def bitonicSort (h : ℕ) : TauCeti.ComparatorNetwork (2 ^ h) :=
  (List.range h).flatMap fun m =>
    (List.range (m + 1)).reverse.flatMap (bitonicSortStage h (m + 1))

/-- 8.4 The bitonic sorting network on `2^h` wires has `h(h + 1)·2^h/4` comparators and depth
`h(h + 1)/2`. -/
theorem bitonicSort_length_depth (h : ℕ) :
    4 * (bitonicSort h).length = h * (h + 1) * 2 ^ h ∧
      2 * (bitonicSort h).depth = h * (h + 1) := by
  sorry

/-- 8.4 The bitonic sorting network sorts every linear order. -/
theorem bitonicSort_sorts (h : ℕ) (β : Type*) [LinearOrder β] : (bitonicSort h).Sorts β := by
  sorry

/-! ## Layer 9: stable sorting -/

/-- 9.1 The padded records on `M ≥ N` wires: at position `i < N` the record
`(false, κ_i, i, δ_i)`, at the other positions `(true, y₀, i, d₀)`, ordered lexicographically by
flag, key, position and data. -/
def paddedRecords {Y D : Type*} {N M : ℕ} (κ : Fin N → Y) (δ : Fin N → D) (y₀ : Y) (d₀ : D) :
    Fin M → Bool ×ₗ Y ×ₗ Fin M ×ₗ D :=
  fun i => if hi : i.val < N then toLex (false, toLex (κ ⟨i, hi⟩, toLex (i, δ ⟨i, hi⟩)))
    else toLex (true, toLex (y₀, toLex (i, d₀)))

/-- 9.1 Every comparator network on `M ≥ N` wires that sorts `Bool` puts at each position
`i < N` the record `(false, κ_(σ i), σ i, δ_(σ i))`, where `σ = Tuple.sort κ`: the records come
out sorted stably by key, with the position as last key. -/
theorem apply_paddedRecords {Y D : Type*} [LinearOrder Y] [LinearOrder D] {N M : ℕ}
    (hNM : N ≤ M) (κ : Fin N → Y) (δ : Fin N → D) (y₀ : Y) (d₀ : D)
    (c : TauCeti.ComparatorNetwork M) (hc : c.Sorts Bool) (i : Fin N) :
    c.apply (paddedRecords κ δ y₀ d₀) (Fin.castLE hNM i) =
      toLex (false, toLex (κ (Tuple.sort κ i),
        toLex (Fin.castLE hNM (Tuple.sort κ i), δ (Tuple.sort κ i)))) := by
  sorry

/-! ## Layer 10: batched lookup, totals per key and memory traces -/

/-- 10.3 An operation of a memory trace: an address, whether it reads (`true`) or writes
(`false`), and a value. -/
structure MemOp (A V : Type*) where
  /-- The address. -/
  addr : A
  /-- Whether the operation reads. -/
  isRead : Bool
  /-- The value read or written. -/
  val : V

/-- 10.3 The contents of the memory before operation `t` of a trace, from the initial content
`μ₀`: a write sets the value at its address, a read changes nothing. -/
def memoryBefore {A V : Type*} [DecidableEq A] (μ₀ : A → V) {T : ℕ} (ops : Fin T → MemOp A V) :
    ℕ → A → V
  | 0 => μ₀
  | t + 1 =>
    if h : t < T then
      if (ops ⟨t, h⟩).isRead then memoryBefore μ₀ ops t
      else Function.update (memoryBefore μ₀ ops t) (ops ⟨t, h⟩).addr (ops ⟨t, h⟩).val
    else memoryBefore μ₀ ops t

/-- 10.3 A trace is consistent from `μ₀` when every read finds its value at its address. -/
def IsConsistent {A V : Type*} [DecidableEq A] (μ₀ : A → V) {T : ℕ} (ops : Fin T → MemOp A V) :
    Prop :=
  ∀ t : Fin T, (ops t).isRead = true → (ops t).val = memoryBefore μ₀ ops t (ops t).addr

/-- 10.3 The adjacent condition: along `π = Tuple.sort` of the addresses, every read has the value
of the operation just before it when that operation has the same address, and the initial content
of its address otherwise. -/
def SortedReadsAgree {A V : Type*} [LinearOrder A] (μ₀ : A → V) {T : ℕ}
    (ops : Fin T → MemOp A V) : Prop :=
  ∀ j : Fin T,
    (ops (Tuple.sort (fun t => (ops t).addr) j)).isRead = true →
      (ops (Tuple.sort (fun t => (ops t).addr) j)).val =
        if 0 < j.val ∧
            (ops (Tuple.sort (fun t => (ops t).addr)
              ⟨j.val - 1, lt_of_le_of_lt (Nat.sub_le j.val 1) j.isLt⟩)).addr =
              (ops (Tuple.sort (fun t => (ops t).addr) j)).addr
        then (ops (Tuple.sort (fun t => (ops t).addr)
          ⟨j.val - 1, lt_of_le_of_lt (Nat.sub_le j.val 1) j.isLt⟩)).val
        else μ₀ (ops (Tuple.sort (fun t => (ops t).addr) j)).addr

/-- 10.3 A memory trace is consistent if and only if the adjacent condition holds along the stable
sort of its addresses. -/
theorem isConsistent_iff_sortedReadsAgree {A V : Type*} [LinearOrder A] (μ₀ : A → V) {T : ℕ}
    (ops : Fin T → MemOp A V) : IsConsistent μ₀ ops ↔ SortedReadsAgree μ₀ ops := by
  sorry

end TauCetiRoadmap.BooleanCircuitsAndBitArithmetic
