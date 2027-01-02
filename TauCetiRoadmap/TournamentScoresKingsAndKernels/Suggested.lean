import Mathlib
import TauCeti.Combinatorics.Digraph.ArrowWalk

/-!
# Tournament scores, kings and kernels: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its targets
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions they
need; every definition has a real body. The headlines are Landau's score theorem, the criterion
for strong connectivity by scores, the theorems on kings, the theorem of Gallai and Milgram on path
partitions, Richardson's theorem on kernels and the theorem of Chvátal and Lovász on
quasi-kernels.

Digraphs are Mathlib's `Digraph W`, in which loops are allowed. Tournaments are
HamiltonianCycles' `IsTournament`, copied verbatim. Strong connectivity is
`∀ u v, Relation.ReflTransGen T.Adj u v`, as in HamiltonianCycles. Closed walks are Tau Ceti's
`TauCeti.ArrowWalk` along the arrow family `Digraph.AdjHom D`, of length `TauCeti.ArrowWalk.length`.
A set is independent when no two distinct members are joined by an arc; loops play no role.
-/

noncomputable section

open Finset

namespace TauCetiRoadmap.TournamentScoresKingsAndKernels

section Tournaments

variable {W : Type*}

/-- 1.1 A tournament: a digraph with exactly one arc between any two distinct vertices, and hence
no loops. (Copied verbatim from HamiltonianCycles 5.1.) -/
def IsTournament (T : Digraph W) : Prop :=
  (∀ u v, T.Adj u v → ¬T.Adj v u) ∧ ∀ u v, u ≠ v → T.Adj u v ∨ T.Adj v u

end Tournaments

variable {W : Type*}

open Classical in
/-- 1.1 The score of a vertex `v` of a digraph on a finite vertex type: the number of vertices `w`
with an arc from `v` to `w`. -/
def score [Fintype W] (D : Digraph W) (v : W) : ℕ :=
  #{w | D.Adj v w}

/-! ## Layer 1: scores -/

/-- 1.2 Landau's theorem (Moon, Theorem 29). A nondecreasing sequence `s₀ ≤ ⋯ ≤ sₙ₋₁` is the
sequence of scores of a tournament on `Fin n` if and only if each of its first `k` terms sum to at
least `binom(k, 2)` and all of them sum to `binom(n, 2)`. -/
theorem exists_isTournament_score_eq_iff_of_monotone {n : ℕ} {s : Fin n → ℕ}
    (hs : Monotone s) :
    (∃ T : Digraph (Fin n), IsTournament T ∧ score T = s) ↔
      (∀ k (hk : k ≤ n), k.choose 2 ≤ ∑ i : Fin k, s (Fin.castLE hk i)) ∧
        ∑ i, s i = n.choose 2 := by
  sorry

/-- 1.3 Strong connectivity read off the scores (Moon, §2 and Theorem 2). List the vertices of a
tournament as `e 0, …, e (n - 1)` with nondecreasing scores. The tournament is strongly connected
if and only if, for every `1 ≤ k < n`, the first `k` scores sum to more than `binom(k, 2)`. -/
theorem IsTournament.reflTransGen_iff_choose_lt_sum [Fintype W] {T : Digraph W}
    (hT : IsTournament T) {n : ℕ} (e : Fin n ≃ W) (he : Monotone (score T ∘ e)) :
    (∀ u v, Relation.ReflTransGen T.Adj u v) ↔
      ∀ k (hk : k < n), 1 ≤ k → k.choose 2 < ∑ i : Fin k, score T (e (Fin.castLE hk.le i)) := by
  sorry

/-! ## Layer 2: kings -/

/-- 2.1 A king of a digraph: a vertex `v` from which every other vertex `w` is reached along one
arc or along two, that is, `v` has an arc to some `u` that is `w` or has an arc to `w`. -/
def IsKing (D : Digraph W) (v : W) : Prop :=
  ∀ w, w ≠ v → ∃ u, D.Adj v u ∧ (u = w ∨ D.Adj u w)

/-- 2.2 Landau's king theorem. In a tournament on a finite vertex type, a vertex of largest score
is a king. -/
theorem IsTournament.isKing_of_forall_score_le_score [Fintype W] {T : Digraph W}
    (hT : IsTournament T) {v : W} (hv : ∀ w, score T w ≤ score T v) : IsKing T v := by
  sorry

/-- 2.3 Three kings. A tournament on a finite nonempty vertex type in which every vertex has an
arc into it has at least three kings. -/
theorem IsTournament.three_le_card_isKing [Finite W] [Nonempty W] {T : Digraph W}
    (hT : IsTournament T) (h : ∀ v, ∃ u, T.Adj u v) : 3 ≤ Nat.card {v // IsKing T v} := by
  sorry

/-- 2.4 The number of kings. A tournament on a finite vertex type has exactly one king if and only
if some vertex has an arc to every other vertex, and it never has exactly two kings. -/
theorem IsTournament.card_isKing_eq_one_iff_and_ne_two [Finite W] {T : Digraph W}
    (hT : IsTournament T) :
    (Nat.card {v // IsKing T v} = 1 ↔ ∃ v, ∀ w, w ≠ v → T.Adj v w) ∧
      Nat.card {v // IsKing T v} ≠ 2 := by
  sorry

/-! ## Layer 3: path partitions -/

/-- 3.1 A set of vertices is independent when no arc joins two distinct members. -/
def IsIndependent (D : Digraph W) (S : Set W) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, u ≠ v → ¬D.Adj u v

/-- 3.1 A path partition: a list of nonempty directed paths, each a list of vertices with an arc
from each entry to the next, such that every vertex occurs exactly once in the concatenation. -/
def IsPathPartition (D : Digraph W) (P : List (List W)) : Prop :=
  P.flatten.Nodup ∧ (∀ v, v ∈ P.flatten) ∧ ∀ p ∈ P, p ≠ [] ∧ p.IsChain D.Adj

/-- 3.1 The theorem of Gallai and Milgram (Diestel, Theorem 2.5.1). Every digraph on a finite
vertex type has a path partition `P` and a list `R` choosing one vertex on each path of `P` such
that the chosen vertices form an independent set. -/
theorem exists_isPathPartition_forall₂_mem_isIndependent [Finite W] (D : Digraph W) :
    ∃ P : List (List W), ∃ R : List W, IsPathPartition D P ∧ List.Forall₂ (· ∈ ·) R P ∧
      IsIndependent D {v | v ∈ R} := by
  sorry

/-! ## Layer 4: kernels and quasi-kernels -/

/-- 4.1 A kernel: an independent set `K` such that every vertex outside `K` receives an arc from
a vertex of `K`. -/
def IsKernel (D : Digraph W) (K : Set W) : Prop :=
  IsIndependent D K ∧ ∀ v ∉ K, ∃ k ∈ K, D.Adj k v

/-- 4.1 A quasi-kernel: an independent set `Q` such that every vertex `v` outside `Q` is reached
from a vertex of `Q` along one arc or along two, that is, some `q ∈ Q` has an arc to some `u` that
is `v` or has an arc to `v`. -/
def IsQuasiKernel (D : Digraph W) (Q : Set W) : Prop :=
  IsIndependent D Q ∧ ∀ v ∉ Q, ∃ q ∈ Q, ∃ u, D.Adj q u ∧ (u = v ∨ D.Adj u v)

/-- 4.2 A strongly connected digraph whose closed walks all have even length has a colouring of
its vertices by two colours in which every arc joins vertices of different colours. -/
theorem exists_bool_ne_of_forall_even_length {D : Digraph W}
    (hD : ∀ u v, Relation.ReflTransGen D.Adj u v)
    (he : ∀ v (c : TauCeti.ArrowWalk D.AdjHom v v), Even c.length) :
    ∃ c : W → Bool, ∀ u v, D.Adj u v → c u ≠ c v := by
  sorry

/-- 4.3 Richardson's theorem. A digraph on a finite vertex type whose closed walks all have even
length, equivalently which has no directed cycle of odd length, has a kernel. -/
theorem exists_isKernel_of_forall_even_length [Finite W] {D : Digraph W}
    (he : ∀ v (c : TauCeti.ArrowWalk D.AdjHom v v), Even c.length) :
    ∃ K, IsKernel D K := by
  sorry

/-- 4.4 The theorem of Chvátal and Lovász. Every digraph on a finite vertex type has a
quasi-kernel. -/
theorem exists_isQuasiKernel [Finite W] (D : Digraph W) : ∃ Q, IsQuasiKernel D Q := by
  sorry

end TauCetiRoadmap.TournamentScoresKingsAndKernels
