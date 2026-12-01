import Mathlib

/-!
# Omega-automata and parity games: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need; every definition has a real body.

A sequence of natural numbers satisfies the parity condition of player `i : Fin 2` when the
largest number occurring in it infinitely often exists and has remainder `i` modulo `2`. An arena
on a type `V` of vertices has an owner in `Fin 2` for each vertex and a move relation in which
every vertex has a successor. A winning condition is a set of plays `ℕ → V`. A positional
strategy is a function `V → V`; a strategy with memory `M` is given by an initial memory, a
memory update reading the current vertex, and a choice of successor from the memory and the
current vertex. An automaton reading infinite words is a Mathlib `DFA` (its accepting set plays
no role here) together with a priority for each state; it accepts a word when its run satisfies
the parity condition of player `0`.
-/

open Filter

namespace TauCetiRoadmap.OmegaAutomataAndParityGames

universe u v w

/-! ## Layer 1: parity games and positional strategies -/

/-- 1.0 The parity condition of player `i`: among the values that `c` takes infinitely often
there is a largest one, `p`, and `p % 2 = i`. -/
def ParityWins (i : Fin 2) (c : ℕ → ℕ) : Prop :=
  ∃ p : ℕ, p % 2 = i.val ∧ (∃ᶠ n in atTop, c n = p) ∧ ∀ᶠ n in atTop, c n ≤ p

/-- 1.0 An arena: each vertex is owned by player `0` or player `1`, and every vertex has at least
one move. -/
structure Arena (V : Type u) where
  /-- The player who chooses the move at each vertex. -/
  owner : V → Fin 2
  /-- The move relation. -/
  Move : V → V → Prop
  /-- Every vertex has a move. -/
  serial : ∀ v, ∃ v', Move v v'

namespace Arena

variable {V : Type u}

/-- 1.0 A play: an infinite sequence of vertices in which each vertex is followed by one of its
moves. -/
def IsPlay (G : Arena V) (π : ℕ → V) : Prop :=
  ∀ n, G.Move (π n) (π (n + 1))

/-- 1.0 The positional strategy `σ` of player `i` wins the condition `W` from `v`: `σ` chooses a
move at every vertex of `i`, and every play from `v` that follows `σ` at the vertices of `i`
lies in `W`. -/
def WinsFrom (G : Arena V) (W : Set (ℕ → V)) (i : Fin 2) (σ : V → V) (v : V) : Prop :=
  (∀ u, G.owner u = i → G.Move u (σ u)) ∧
    ∀ π : ℕ → V, G.IsPlay π → π 0 = v →
      (∀ n, G.owner (π n) = i → π (n + 1) = σ (π n)) → π ∈ W

end Arena

/-- 1.1 Uniform positional strategies for prefix-independent conditions: if a condition `W` is
unchanged by deleting the first vertex of a play, then player `i` has one positional strategy
that wins `W` from every vertex from which some positional strategy of `i` wins `W`. -/
theorem exists_uniform_winsFrom_of_shift_invariant {V : Type u} (G : Arena V)
    (W : Set (ℕ → V)) (hW : ∀ π : ℕ → V, (fun n ↦ π (n + 1)) ∈ W ↔ π ∈ W) (i : Fin 2) :
    ∃ σ : V → V, ∀ v, (∃ τ : V → V, G.WinsFrom W i τ v) → G.WinsFrom W i σ v := by
  sorry

/-- 1.2 Positional determinacy of parity games with boundedly many priorities: there are
positional strategies `σ₀` of player `0` and `σ₁` of player `1` such that from every vertex one
of them wins its player's parity condition. -/
theorem exists_positional_determinacy {V : Type u} (G : Arena V) (Ω : V → ℕ) (d : ℕ)
    (hΩ : ∀ v, Ω v ≤ d) :
    ∃ σ₀ σ₁ : V → V, ∀ v,
      G.WinsFrom {π | ParityWins 0 fun n ↦ Ω (π n)} 0 σ₀ v ∨
        G.WinsFrom {π | ParityWins 1 fun n ↦ Ω (π n)} 1 σ₁ v := by
  sorry

/-- 1.3 On a finite arena a positional strategy `σ` of player `i` that chooses moves wins the
parity condition of `i` from `v` exactly when, on every play from `v` that follows `σ`, every
segment from a vertex to a later visit of the same vertex has largest priority with remainder
`i` modulo `2`. -/
theorem winsFrom_parity_iff {V : Type u} [Finite V] (G : Arena V) (Ω : V → ℕ) (i : Fin 2)
    (σ : V → V) (hσ : ∀ u, G.owner u = i → G.Move u (σ u)) (v : V) :
    G.WinsFrom {π | ParityWins i fun n ↦ Ω (π n)} i σ v ↔
      ∀ π : ℕ → V, G.IsPlay π → π 0 = v →
        (∀ n, G.owner (π n) = i → π (n + 1) = σ (π n)) →
        ∀ m n, m < n → π m = π n → ((Finset.Ico m n).sup fun k ↦ Ω (π k)) % 2 = i.val := by
  sorry

/-! ## Layer 2: games with memory -/

namespace Arena

variable {V : Type u}

/-- 2.0 The strategy of player `i` with memory `M`, initial memory `m₀`, update `upd` and choice
`nxt` wins `W` from `v`: `nxt m u` is a move whenever `i` owns `u`, and every play `π` from `v`
lies in `W` when, with `μ 0 = m₀` and `μ (n + 1) = upd (μ n) (π n)`, it moves to
`nxt (μ n) (π n)` at each vertex `π n` of `i`. -/
def WinsFromWithMemory (G : Arena V) (W : Set (ℕ → V)) (i : Fin 2) {M : Type w} (m₀ : M)
    (upd : M → V → M) (nxt : M → V → V) (v : V) : Prop :=
  (∀ m u, G.owner u = i → G.Move u (nxt m u)) ∧
    ∀ (π : ℕ → V) (μ : ℕ → M), G.IsPlay π → π 0 = v → μ 0 = m₀ →
      (∀ n, μ (n + 1) = upd (μ n) (π n)) →
      (∀ n, G.owner (π n) = i → π (n + 1) = nxt (μ n) (π n)) → π ∈ W

end Arena

/-- 2.0 The run of the automaton `A` on the infinite word `x`: its value at `n` is the state
reached after reading the first `n` letters. -/
def dfaRun {α : Type u} {σ : Type v} (A : DFA α σ) (x : ℕ → α) (n : ℕ) : σ :=
  A.eval (List.ofFn fun k : Fin n ↦ x k)

/-- 2.0 The language of the deterministic parity automaton given by `A` and the priorities `Ω`:
the words whose run satisfies the parity condition of player `0`. -/
def parityLanguage {α : Type u} {σ : Type v} (A : DFA α σ) (Ω : σ → ℕ) : Set (ℕ → α) :=
  {x | ParityWins 0 fun n ↦ Ω (dfaRun A x n)}

open Classical in
/-- 2.1 The latest appearance record: let `r k` list every element of the finite type `β` once,
in the order of their latest appearances in `s 0, …, s (k - 1)`, the most recent first, so that
`r (k + 1)` moves `s k` to the front of `r k`. Give time `k` the priority `2 * h + 2` or
`2 * h + 1`, where `h` is the position of `s k` in `r k`, according as the first `h + 1` entries
of `r k` form a set in `F` or not. Then the largest priority occurring infinitely often is even
exactly when the set of elements occurring infinitely often in `s` belongs to `F`. -/
theorem parityWins_latestAppearance_iff {β : Type u} [Finite β] [DecidableEq β]
    (F : Set (Set β)) (s : ℕ → β) (r : ℕ → List β) (hr₀ : (r 0).Nodup ∧ ∀ b, b ∈ r 0)
    (hr : ∀ k, r (k + 1) = s k :: (r k).erase (s k)) :
    ParityWins 0 (fun k ↦
        if {b | b ∈ (r k).take ((r k).idxOf (s k) + 1)} ∈ F then 2 * (r k).idxOf (s k) + 2
        else 2 * (r k).idxOf (s k) + 1) ↔
      {b | ∃ᶠ k in atTop, s k = b} ∈ F := by
  sorry

/-- 2.2 Games with a deterministic parity condition: if player `0` wins the plays accepted by the
automaton `A` (reading vertices) with priorities `Ω` bounded by `d`, and player `1` wins the
other plays, then from every vertex one of the players wins with the states of `A` as memory,
started at the initial state and updated by the transitions of `A`. -/
theorem exists_determinacy_parityLanguage {V : Type u} {σ : Type v} (G : Arena V)
    (A : DFA V σ) (Ω : σ → ℕ) (d : ℕ) (hΩ : ∀ q, Ω q ≤ d) :
    ∃ nxt₀ nxt₁ : σ → V → V, ∀ v,
      G.WinsFromWithMemory (parityLanguage A Ω) 0 A.start A.step nxt₀ v ∨
        G.WinsFromWithMemory (parityLanguage A Ω)ᶜ 1 A.start A.step nxt₁ v := by
  sorry

/-- 2.3 Muller games on a finite arena: for a family `F` of sets of vertices, where player `0`
wins a play when the set of vertices it visits infinitely often belongs to `F` and player `1`
wins otherwise, there is a memory with at most `(card V)!` elements with which, from every
vertex, one of the players wins. -/
theorem exists_determinacy_muller {V : Type u} [Finite V] (G : Arena V) (F : Set (Set V)) :
    ∃ (M : Type u) (_ : Finite M), Nat.card M ≤ (Nat.card V).factorial ∧
      ∃ (m₀ : M) (upd : M → V → M) (nxt₀ nxt₁ : M → V → V), ∀ v,
        G.WinsFromWithMemory {π | {u | ∃ᶠ n in atTop, π n = u} ∈ F} 0 m₀ upd nxt₀ v ∨
          G.WinsFromWithMemory {π | {u | ∃ᶠ n in atTop, π n = u} ∈ F}ᶜ 1 m₀ upd nxt₁ v := by
  sorry

/-! ## Layer 3: deterministic parity automata -/

/-- 3.1 From Muller to parity: for a finite automaton `A` with `n` states and a family `F` of
sets of states, there is a deterministic parity automaton with at most `(n + 1)!` states and
priorities between `1` and `2 * n` that accepts exactly the words whose run visits, infinitely
often, a set of states belonging to `F`. -/
theorem exists_parityLanguage_eq_muller {α : Type u} {σ : Type v} [Finite σ] (A : DFA α σ)
    (F : Set (Set σ)) :
    ∃ (σ' : Type v) (_ : Finite σ') (A' : DFA α σ') (Ω' : σ' → ℕ),
      Nat.card σ' ≤ (Nat.card σ + 1).factorial ∧ (∀ q, Ω' q ∈ Set.Icc 1 (2 * Nat.card σ)) ∧
        parityLanguage A' Ω' = {x | {q | ∃ᶠ n in atTop, dfaRun A x n = q} ∈ F} := by
  sorry

/-- 3.2 Two finite deterministic parity automata accept the same words as soon as they accept
the same ultimately periodic words. -/
theorem parityLanguage_eq_of_ultimately_periodic {α : Type u} {σ : Type v} {σ' : Type w}
    [Finite σ] [Finite σ'] (A : DFA α σ) (Ω : σ → ℕ) (A' : DFA α σ') (Ω' : σ' → ℕ)
    (h : ∀ x : ℕ → α, (∃ N p, 0 < p ∧ ∀ n, N ≤ n → x (n + p) = x n) →
      (x ∈ parityLanguage A Ω ↔ x ∈ parityLanguage A' Ω')) :
    parityLanguage A Ω = parityLanguage A' Ω' := by
  sorry

/-- 3.3 The parity hierarchy is strict: no finite deterministic parity automaton with priorities
between `1` and `k + 1` accepts the words over `{0, …, k}` whose largest letter occurring
infinitely often is even. -/
theorem parityLanguage_ne_parityWins {σ : Type v} [Finite σ] (k : ℕ) (A : DFA (Fin (k + 1)) σ)
    (Ω : σ → ℕ) (hΩ : ∀ q, Ω q ∈ Set.Icc 1 (k + 1)) :
    parityLanguage A Ω ≠ {x | ParityWins 0 fun n ↦ (x n : ℕ)} := by
  sorry

end TauCetiRoadmap.OmegaAutomataAndParityGames
