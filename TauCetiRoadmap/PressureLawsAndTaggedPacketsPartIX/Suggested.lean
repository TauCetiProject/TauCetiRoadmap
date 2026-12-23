module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Pressure laws and tagged packets, part IX: target signatures

**This file is not the roadmap.** The roadmap is `README.md`; this file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions their statements need. README section numbers are given in
parentheses.

Stated here, from Layer 2 (the arithmetic of the token recursion): the payment theorem and five
results of that layer on which the token recursion rests. The laws of an allocation are stated for
an allocation to any triple `s ∈ ℝ³` (2.4(e) and 2.6(g)); the statements for a share (2.4(d),
2.6(b) and 2.6(e)) are their case of a share.

* existence of allocations of `k ≥ 2` tokens to every share (2.4(b));
* the centre law and the window law of an allocation (2.4(d), in the form 2.4(e)), which carry
  centres and windows of log frequency from a node to its children;
* nets of centres (2.5(a));
* the square-root gap of the width potential `shape(k) = k − √k/2` along an allocation (2.6(b), in
  the form 2.6(g));
* the payment theorem (2.6(e), in the form 2.6(g)): the costs of the children of a node and the
  node's overhead fit within the node's cost.

Not statable at the pins. Their carriers are the stage calculus of the other parts of this family,
which neither the pinned Mathlib nor the pinned Tau Ceti has, and which a roadmap file does not
import:

* the correction theorem (1.3(b)): it needs games with `Get` and live games
  (PressureLawsAndTaggedPacketsPartV 2.4), stages with points and hues (its 2.3), the focus modes
  (its 4.8(b)), widths and fuel (PressureLawsAndTaggedPacketsPartVI 3.11–3.12), likeness and
  tracks (its 1.6), children and `Funded` (PressureLawsAndTaggedPacketsPartVIII 3.7) and folios
  with `Eval` (its 3.8);
* the sharing theorem (2.5(c)): it needs games with `Win` and `Get` and their scopes
  (PressureLawsAndTaggedPacketsPartV 2.4);
* the token lemma in its signed form and for bits (3.8(a)–(b)): it needs the carriers of 1.3(b)
  and the token predicate `Sound` of 3.7(a), which is stated through watches, hues and tracks;
* the product of live games (3.9(a)), the vocabulary theorem (3.9(d)) and the response-table
  theorem (3.9(e)): they need games and live games, addresses and response tables
  (PressureLawsAndTaggedPacketsPartV 2.4 and 4.8(c)) and the token predicate;
* the lane of the perturbation gate (4.11(d)): it needs designs, `Scale` and `Cube`
  (PressureLawsAndTaggedPackets §§2.9–2.10), layouts and their validity
  (PressureLawsAndTaggedPacketsPartV 4.8(c)), prefix fuel and the prefix relation
  (PressureLawsAndTaggedPacketsPartVII 3.8 and 4.11) and the upshot of 4.10(b).
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIX

/-! ## Layer 2: Allocations, nets of centres and the width potential -/

/-- An *allocation* of `k` tokens to a triple `s ∈ ℝ³` (README 2.4(a)): a triple `n ∈ ℕ³` with
`n₀ + n₁ + n₂ = k` and, for each `j`, `n_j ≤ 0.99k`, `|n_j − s_j k| ≤ 4` and `n_j ≤ 50 s_j k`.
The roadmap uses it for shares `s` (interior vectors: `0 ≤ s_j ≤ 0.95`, `s₀ + s₁ + s₂ = 1`). -/
def Allocation (k : ℕ) (s : Fin 3 → ℝ) (n : Fin 3 → ℕ) : Prop :=
  n 0 + n 1 + n 2 = k ∧
    ∀ j, (n j : ℝ) ≤ 0.99 * k ∧ |(n j : ℝ) - s j * k| ≤ 4 ∧ (n j : ℝ) ≤ 50 * s j * k

/-- The precision `precision(t, k) = 100 (t + log k)` of a node with `k` tokens (README 2.4(a)). -/
def precision (t : ℝ) (k : ℕ) : ℝ := 100 * (t + Real.log k)

/-- The radius `radius(t, k) = e^(−5t)/k` of the window of log frequency carried by `k` tokens
(README 2.4(a)); it is `0` at `k = 0`. -/
def radius (t : ℝ) (k : ℕ) : ℝ := Real.exp (-5 * t) / k

/-- `Center(k, a)`: the log mass `a` is a *centre* of `k`, that is `|a − log k| ≤ 2 + 10⁵/k`
(README 2.4(a)). -/
def Center (k : ℕ) (a : ℝ) : Prop := |a - Real.log k| ≤ 2 + 10 ^ 5 / (k : ℝ)

/-- **Allocations exist** (README 2.4(b)). For `k ≥ 2`, every share `s` (a triple of reals with
`0 ≤ s_j ≤ 0.95` and `s₀ + s₁ + s₂ = 1`) has an allocation of `k`. -/
theorem exists_allocation {k : ℕ} (hk : 2 ≤ k) {s : Fin 3 → ℝ} (hs₀ : ∀ j, 0 ≤ s j)
    (hs₁ : ∀ j, s j ≤ 0.95) (hs : s 0 + s 1 + s 2 = 1) : ∃ n, Allocation k s n := by
  sorry

/-- **The centre law** (README 2.4(e): the fourth law of 2.4(d), for any triple). If `n` is an
allocation of `k` to a triple `s`,
`n_j > 0` and `a` is a centre of `k`, then `a + log s_j` is a centre of `n_j`. -/
theorem Allocation.center {k : ℕ} {s : Fin 3 → ℝ} {n : Fin 3 → ℕ} (hn : Allocation k s n)
    {j : Fin 3} (hj : 0 < n j) {a : ℝ} (ha : Center k a) :
    Center (n j) (a + Real.log (s j)) := by
  sorry

/-- **The window law** (README 2.4(e): the fifth law of 2.4(d), for any triple). Let `n` be an
allocation of `k` to a triple `s`,
`t ≥ 32` and `n_j > 0`. If `r, q > 0`, `|log r − (z + a)| ≤ 1.001·radius(t, k)` and
`|q/r − s_j| ≤ e^(−precision(t, k))`, then `|log q − (z + a + log s_j)| ≤ radius(t, n_j)`. -/
theorem Allocation.window {k : ℕ} {s : Fin 3 → ℝ} {n : Fin 3 → ℕ} (hn : Allocation k s n)
    {t : ℝ} (ht : 32 ≤ t) {j : Fin 3} (hj : 0 < n j) {z a r q : ℝ} (hr : 0 < r) (hq : 0 < q)
    (hra : |Real.log r - (z + a)| ≤ 1.001 * radius t k)
    (hqr : |q / r - s j| ≤ Real.exp (-precision t k)) :
    |Real.log q - (z + a + Real.log (s j))| ≤ radius t (n j) := by
  sorry

/-- **Nets of centres** (README 2.5(a)). For `t ≥ 32` and `k ≥ 1` some finite set `S` of reals
has at most `e^(20(t + log k))` members, all of them centres of `k`, and every centre of `k` lies
within `0.001·radius(t, k)` of a member. -/
theorem exists_centerNet {t : ℝ} (ht : 32 ≤ t) {k : ℕ} (hk : 1 ≤ k) :
    ∃ S : Finset ℝ, (S.card : ℝ) ≤ Real.exp (20 * (t + Real.log k)) ∧ (∀ b ∈ S, Center k b) ∧
      ∀ a, Center k a → ∃ b ∈ S, |a - b| ≤ 0.001 * radius t k := by
  sorry

/-- The width potential `shape(k) = k − √k/2` (README 2.6(a)). -/
def shape (k : ℕ) : ℝ := k - Real.sqrt k / 2

/-- The reserve `reserve(C) = max(e^(10⁶), 10⁴⁰·C)` (README 2.6(a)). -/
def reserve (C : ℝ) : ℝ := max (Real.exp (10 ^ 6)) (10 ^ 40 * C)

/-- The speed: `e^(−t)` under the flag thin, `A·t` otherwise (README 2.6(a)). -/
def speed (A t : ℝ) (thin : Bool) : ℝ := if thin then Real.exp (-t) else A * t

/-- The bonus: `t + (A/100)·t·max(0, 10t − log k)` under the flag thin, `0` otherwise
(README 2.6(a)). -/
def bonus (A t : ℝ) (thin : Bool) (k : ℕ) : ℝ :=
  if thin then t + A / 100 * t * max 0 (10 * t - Real.log k) else 0

/-- The cost `cost(A, t, thin, k) = speed·shape(k) − bonus(k)` of a node with `k` tokens
(README 2.6(a)). -/
def cost (A t : ℝ) (thin : Bool) (k : ℕ) : ℝ := speed A t thin * shape k - bonus A t thin k

/-- **The square-root gap** (README 2.6(g): the gap of 2.6(b), for any triple). For every
allocation `n` of `k > 0` to a triple `s`,
`shape(n₀) + shape(n₁) + shape(n₂) + √k/1000 ≤ shape(k)`. -/
theorem Allocation.shape_gap {k : ℕ} {s : Fin 3 → ℝ} {n : Fin 3 → ℕ} (hn : Allocation k s n)
    (hk : 0 < k) : shape (n 0) + shape (n 1) + shape (n 2) + Real.sqrt k / 1000 ≤ shape k := by
  sorry

/-- **The payment theorem** (README 2.6(g): the payment theorem 2.6(e), for any triple). Let
`C ≥ 1`, `reserve(C) ≤ A ≤ t`, `k ≥ 1` and `n` an allocation of `k` to a triple `s`.
Then there are `α₀, α₁, α₂ ≥ 0` and `β ≥ 0` with
`cost(A, t, thin, n_j) ≤ α_j − β` whenever `n_j > 0`, and
`α₀ + α₁ + α₂ − β + 10²⁹·C·precision(t, k) ≤ cost(A, t, thin, k)`. -/
theorem Allocation.payment {C A t : ℝ} (thin : Bool) (hC : 1 ≤ C) (hA : reserve C ≤ A)
    (ht : A ≤ t) {k : ℕ} (hk : 1 ≤ k) {s : Fin 3 → ℝ} {n : Fin 3 → ℕ} (hn : Allocation k s n) :
    ∃ (α : Fin 3 → ℝ) (β : ℝ), (∀ j, 0 ≤ α j) ∧ 0 ≤ β ∧
      (∀ j, 0 < n j → cost A t thin (n j) ≤ α j - β) ∧
      α 0 + α 1 + α 2 - β + 10 ^ 29 * C * precision t k ≤ cost A t thin k := by
  sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartIX

