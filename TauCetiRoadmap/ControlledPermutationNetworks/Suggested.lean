module

public import Mathlib.Algebra.Field.ZMod
public import Mathlib.GroupTheory.SpecificGroups.Alternating

/-!
# Controlled permutation networks: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti APIs, each with `sorry`, together with the few
definitions they need; every definition has a real body. The README's other targets, its API
lists, Checks and worked examples are not restated here.

The headline theorems, all statable at the pins and all stated below:

* parity (4.1): a permutation of `Bits W` acting within a proper subset of the positions is even;
* generation (4.3): the NOT, CNOT and Toffoli gates of a finite `W` with `1 ≤ |W| ≤ 3` generate
  the whole symmetric group of `Bits W`, and for `|W| ≥ 4` they generate its alternating group;
* one borrowed bit (4.4): every permutation acting within all positions but one is a word in the
  gates;
* toggles controlled by many bits (3.2, 3.3): on at least `2m − 1` bits a `C^m`-NOT is a word of
  `4(m − 2)` Toffoli gates, and on at least `k + 2` bits a `C^k`-NOT is a word of `8(k − 3)`
  Toffoli gates, for `m ≥ 3` and `k ≥ 5`;
* rearrangeable networks (5.3, 5.4, 5.5, 5.6): a rearrangeable network of depth `2n − 1` on every
  set of at most `2^n` points; every permutation of `n`-bit strings as a product of `2n − 1`
  controlled toggles of the bits `n, …, 2, 1, 2, …, n`; a rearrangeable network with
  `N log N − N + 1` switches on `N = 2^n` points; and the lower bound `⌈log₂ |X|!⌉` on the number
  of switches of every rearrangeable network on `X`;
* tables of permutations (7.3, 7.4): a fixed sequence of `(2n − 1)(m + 1)(2m + 1)` scratch moves
  and scratch-controlled permutations whose subsequences give every member of a table of at most
  `2^m` permutations, each subsequence omitting only scratch moves (the controlled permutations
  are applied at every address), and its form for the actions of finitely many bit permutations
  on the sets of positions to which they descend.

Bit strings are maps into `ZMod 2`; permutations are `Equiv.Perm`, multiplied as in Mathlib, so
that in a product the last factor acts first. A switch is a two-element `Finset`, a layer a finite
set of pairwise disjoint switches, and a network a list of layers.
-/

@[expose] public section

open Equiv

namespace TauCetiRoadmap.ControlledPermutationNetworks

/-- Conventions. The bit strings on a set `W` of positions: the maps `W → 𝔽₂`. -/
abbrev Bits (W : Type*) : Type _ := W → ZMod 2

/-! ## Layer 1: bit strings and permutations acting within a set -/

/-- 1.1 A map `f` of bit strings *acts within* the set `I` of positions if (B1) it changes no bit
outside `I`, and (B2) the bits of `f x` in `I` depend only on the bits of `x` in `I`. -/
def ActsWithin {W : Type*} (I : Set W) (f : Bits W → Bits W) : Prop :=
  (∀ x u, u ∉ I → f x u = x u) ∧
    ∀ x y, (∀ u ∈ I, x u = y u) → ∀ u ∈ I, f x u = f y u

/-! ## Layer 2: toggles and controlled permutations -/

/-- 2.2 The toggle of the bit `u` controlled by `f`, a function of the other bits:
`x ↦ x + f(x|(W ∖ {u}))·e_u`. It is an involution, hence a permutation. -/
def controlledToggle {W : Type*} [DecidableEq W] (u : W)
    (f : ({v // v ≠ u} → ZMod 2) → ZMod 2) : Perm (Bits W) :=
  Function.Involutive.toPerm (fun x => Function.update x u (x u + f fun v => x v)) (by
    intro x
    have key : ∀ a b : ZMod 2, a + b + b = a := by decide
    have hrestr : (fun v : {v // v ≠ u} =>
        Function.update x u (x u + f fun v => x v) (v : W)) = fun v : {v // v ≠ u} => x v := by
      funext v
      exact Function.update_of_ne v.2 _ _
    simp only [hrestr, Function.update_self, Function.update_idem, key, Function.update_eq_self])

/-- 2.2 The `C^k`-NOT of the bit `u` with the set `C` of `k` controls: the toggle of `u` controlled
by the product of the bits of `C`. It exchanges `x` and `x + e_u` when every control of `x` is `1`
and fixes `x` otherwise; `k = 0, 1, 2` give the NOT, the CNOT and the Toffoli gate of `u`. -/
def controlledNot {W : Type*} [DecidableEq W] (u : W) (C : Finset {v // v ≠ u}) :
    Perm (Bits W) :=
  controlledToggle u fun y => ∏ v ∈ C, y v

/-- 2.2 The gates of `W`: its NOT, CNOT and Toffoli gates, every choice of target and controls. -/
def gates (W : Type*) [DecidableEq W] : Set (Perm (Bits W)) :=
  {g | ∃ (u : W) (C : Finset {v // v ≠ u}), C.card ≤ 2 ∧ g = controlledNot u C}

/-- 2.2 The Toffoli gates of `W`: the `C²`-NOT gates. -/
def toffoliGates (W : Type*) [DecidableEq W] : Set (Perm (Bits W)) :=
  {g | ∃ (u : W) (C : Finset {v // v ≠ u}), C.card = 2 ∧ g = controlledNot u C}

/-! ## Layer 3: toggles controlled by many bits, with borrowed bits -/

/-- 3.2 The ladder. For `m ≥ 3`, on a set of at least `2m − 1` bits the `C^m`-NOT of a bit `u` is a
word of `4(m − 2)` Toffoli gates, each acting within the set of `u`, its `m` controls and a set `D`
of `m − 2` further bits; these further bits are borrowed, as the word equals the `C^m`-NOT, which
restores every bit other than `u`. (Barenco et al., Lemma 7.2, for `2m − 1 ≤ n` bits.) -/
theorem exists_toffoli_word_controlledNot_of_two_mul_sub_one_le_card {W : Type*} [Fintype W]
    [DecidableEq W] {m : ℕ} (hm : 3 ≤ m) (hW : 2 * m - 1 ≤ Fintype.card W) (u : W)
    (C : Finset {v // v ≠ u}) (hC : C.card = m) :
    ∃ (D : Finset W) (l : List (Perm (Bits W))), D.card = m - 2 ∧ u ∉ D ∧
      (∀ v ∈ C, (v : W) ∉ D) ∧ l.length = 4 * (m - 2) ∧
      (∀ g ∈ l, g ∈ toffoliGates W ∧
        ActsWithin (insert u (Subtype.val '' (C : Set {v // v ≠ u}) ∪ (D : Set W))) g) ∧
      l.prod = controlledNot u C := by
  sorry

/-- 3.3 One borrowed bit. For `k ≥ 5`, on a set of at least `k + 2` bits the `C^k`-NOT of a bit `u`
is a word of `8(k − 3)` Toffoli gates, each acting within the set of `u`, its `k` controls and one
further bit `b`, which is borrowed. (Barenco et al., Corollary 7.4, on `n = k + 2` bits; on a
larger set the gates of the same word fix the other bits.) -/
theorem exists_toffoli_word_controlledNot_of_add_two_le_card {W : Type*} [Fintype W]
    [DecidableEq W] {k : ℕ} (hk : 5 ≤ k) (hW : k + 2 ≤ Fintype.card W) (u : W)
    (C : Finset {v // v ≠ u}) (hC : C.card = k) :
    ∃ (b : W) (l : List (Perm (Bits W))), b ≠ u ∧ (∀ v ∈ C, (v : W) ≠ b) ∧
      l.length = 8 * (k - 3) ∧
      (∀ g ∈ l, g ∈ toffoliGates W ∧
        ActsWithin (insert u (insert b (Subtype.val '' (C : Set {v // v ≠ u})))) g) ∧
      l.prod = controlledNot u C := by
  sorry

/-! ## Layer 4: parity and generation -/

/-- 4.1 Parity. A permutation of `Bits W`, for `W` finite, that acts within a set `I` of positions
other than `W` itself is even. (Shende et al., Lemma 11.) -/
theorem sign_eq_one_of_actsWithin {W : Type*} [Fintype W] [DecidableEq W] {I : Set W}
    (hI : I ≠ Set.univ) {g : Perm (Bits W)} (hg : ActsWithin I g) : Perm.sign g = 1 := by
  sorry

/-- 4.3 Generation, `1 ≤ |W| ≤ 3`. The NOT, CNOT and Toffoli gates of `W` generate the whole group
of permutations of `Bits W`. (Shende et al., Theorem 33.) The hypothesis `1 ≤ |W|` is the standing
`n ≥ 1` of the README's Layer 4 and only excludes a true case: for `W` empty, `Bits W` is one
point and its permutation group is trivial. -/
theorem closure_gates_eq_top {W : Type*} [Fintype W] [DecidableEq W]
    (h1 : 1 ≤ Fintype.card W) (h3 : Fintype.card W ≤ 3) :
    Subgroup.closure (gates W) = ⊤ := by
  sorry

/-- 4.3 Generation, `|W| ≥ 4`. The NOT, CNOT and Toffoli gates of `W` generate the alternating group
of `Bits W`. (Shende et al., Theorem 33, with Lemma 11 for the inclusion.) -/
theorem closure_gates_eq_alternatingGroup {W : Type*} [Fintype W] [DecidableEq W]
    (h4 : 4 ≤ Fintype.card W) :
    Subgroup.closure (gates W) = alternatingGroup (Bits W) := by
  sorry

/-- 4.4 One borrowed bit gives every permutation. For `W` finite with at least two elements and a
bit `w ∈ W`, every permutation of `Bits W` acting within `W ∖ {w}` (by 1.1, the extension of an
arbitrary permutation of the bit strings on `W ∖ {w}`) is a word in the NOT, CNOT and Toffoli
gates of `W`, and `w` is borrowed by it. (Shende et al., Corollary 13.) The hypothesis `2 ≤ |W|`
is the standing `n ≥ 1` of the README's Layer 4 for the set `W ∖ {w}` and only excludes a true
case: for `W = {w}`, a permutation acting within `∅` is the identity (1.1). -/
theorem mem_closure_gates_of_actsWithin_compl_singleton {W : Type*} [Fintype W] [DecidableEq W]
    (h2 : 2 ≤ Fintype.card W) (w : W) {π : Perm (Bits W)} (hπ : ActsWithin {w}ᶜ π) :
    π ∈ Submonoid.closure (gates W) := by
  sorry

/-! ## Layer 5: halving and rearrangeable networks -/

/-- 5.2 A layer: a finite set of pairwise disjoint switches, each a two-element subset. -/
def IsLayer {X : Type*} (Λ : Finset (Finset X)) : Prop :=
  (∀ s ∈ Λ, s.card = 2) ∧ (Λ : Set (Finset X)).PairwiseDisjoint id

/-- 5.2 The settings `E(Λ)` of a set `Λ` of switches: the subgroup generated by the transpositions
of its switches. -/
def settings {X : Type*} [DecidableEq X] (Λ : Finset (Finset X)) : Subgroup (Perm X) :=
  Subgroup.closure {σ | ∃ u v, u ≠ v ∧ ({u, v} : Finset X) ∈ Λ ∧ σ = swap u v}

/-- 5.2 A sequence `(Λ_1, …, Λ_L)` *realises* `π` if `π = g_1 g_2 ⋯ g_L` with `g_i ∈ E(Λ_i)`. -/
def Realises {X : Type*} [DecidableEq X] (N : List (Finset (Finset X))) (π : Perm X) : Prop :=
  ∃ gs : List (Perm X), List.Forall₂ (fun Λ g => g ∈ settings Λ) N gs ∧ gs.prod = π

/-- 5.2 A *rearrangeable* network: a sequence of layers that realises every permutation. -/
def Rearrangeable {X : Type*} [DecidableEq X] (N : List (Finset (Finset X))) : Prop :=
  (∀ Λ ∈ N, IsLayer Λ) ∧ ∀ π : Perm X, Realises N π

/-- 5.2 The number of switches `Σ_i |Λ_i|` of a network. -/
def numSwitches {X : Type*} (N : List (Finset (Finset X))) : ℕ :=
  (N.map Finset.card).sum

/-- 5.3 Rearrangeable networks of depth `2n − 1`. For `n ≥ 1`, every finite set of at most `2^n`
points carries a rearrangeable network of depth `2n − 1` whose layers have at most `2^(n−1)`
switches each. (Pippenger, Theorem 2.1, for connectors counted by edges; Kannan, Section II.)
The hypothesis `1 ≤ n` is the README's standing `n ≥ 1` and only excludes a true case: for
`n = 0`, `X` has at most one point, and the empty network, of length `2 * 0 - 1 = 0`, is
rearrangeable. -/
theorem exists_rearrangeable_length_eq {X : Type*} [Fintype X] [DecidableEq X] {n : ℕ}
    (hn : 1 ≤ n) (hX : Fintype.card X ≤ 2 ^ n) :
    ∃ N : List (Finset (Finset X)), Rearrangeable N ∧ N.length = 2 * n - 1 ∧
      ∀ Λ ∈ N, Λ.card ≤ 2 ^ (n - 1) := by
  sorry

/-- 5.4 The bit toggled at the step `i` of the factorisation of 5.4, counted from `0`: the bits
`n − 1, …, 1, 0, 1, …, n − 1` of `Fin n`, the bits `n, …, 2, 1, 2, …, n` of the README. -/
def toggleBit (n : ℕ) (i : Fin (2 * n - 1)) : Fin n :=
  ⟨if (i : ℕ) + 1 < n then n - 1 - i else i + 1 - n, by
    have := i.isLt
    split <;> omega⟩

/-- 5.4 Bit strings: `2n − 1` controlled toggles. For `n ≥ 1`, every permutation of the `n`-bit
strings is a product of `2n − 1` toggles, of the bits `n, …, 2, 1, 2, …, n`, each controlled by an
arbitrary function of the other `n − 1` bits. (Kannan, Section II, for the network of this shape.)
The hypothesis `1 ≤ n` is the README's `n ≥ 1` and only excludes a true case: for `n = 0`,
`Bits (Fin 0)` is one point, so `π = 1`, the empty product of `2 * 0 - 1 = 0` toggles. -/
theorem exists_eq_prod_controlledToggle {n : ℕ} (hn : 1 ≤ n) (π : Perm (Bits (Fin n))) :
    ∃ h : (i : Fin (2 * n - 1)) → ({v // v ≠ toggleBit n i} → ZMod 2) → ZMod 2,
      π = (List.ofFn fun i => controlledToggle (toggleBit n i) (h i)).prod := by
  sorry

/-- 5.5 Switch counts. For `n ≥ 1`, every set of `N = 2^n` points carries a rearrangeable network
of depth `2n − 1` with `N log N − N + 1 = n·2^n − 2^n + 1` switches. -/
theorem exists_rearrangeable_numSwitches_eq {X : Type*} [Fintype X] [DecidableEq X] {n : ℕ}
    (hn : 1 ≤ n) (hX : Fintype.card X = 2 ^ n) :
    ∃ N : List (Finset (Finset X)), Rearrangeable N ∧ N.length = 2 * n - 1 ∧
      numSwitches N = n * 2 ^ n - 2 ^ n + 1 := by
  sorry

/-- 5.6 The counting lower bound. A rearrangeable network on a finite set `X` has at least
`⌈log₂ |X|!⌉` switches. (Pippenger, Theorem 2.2, the same count for connectors.) -/
theorem clog_factorial_le_numSwitches {X : Type*} [Fintype X] [DecidableEq X]
    {N : List (Finset (Finset X))} (hN : Rearrangeable N) :
    Nat.clog 2 (Fintype.card X).factorial ≤ numSwitches N := by
  sorry

/-! ## Layer 7: decoders by interpolation, and tables of permutations -/

/-- 7.3 Tables of permutations. Let `A` be a finite set of at most `2^m` addresses, `S` a finite
scratch set whose size is divisible by `2^(m(m+1))`, and `X` a finite set of at most `2^n` points,
`n ≥ 1`. For every family `(π_a)` of permutations of `X` there are a rearrangeable network of
depth `2n − 1` on `X` and one sequence of `(2n − 1)(m + 1)(2m + 1)` permutations of `S × X`, each a
scratch move `g × id_X` or a controlled permutation `(s, x) ↦ (s, q(s)(x))` with every `q(s)` a
setting of one layer of the network, such that for every address `a` the permutation
`(s, x) ↦ (s, π_a(x))` is the ordered product of a subsequence that omits only scratch moves: the
controlled permutations are applied at every address, so that `(id_S × π_a)_a` is a word in the
sense of 6.1. The hypothesis `1 ≤ n` is the README's `n ≥ 1` and only excludes a true case: for
`n = 0`, `X` has at most one point, every `π a` is `1`, and the empty network with the empty
sequence, of length `0`, serves. -/
theorem exists_table_sequence {A S X : Type*} [Fintype A] [Fintype S] [Fintype X] [DecidableEq X]
    {m n : ℕ} (hn : 1 ≤ n) (hA : Fintype.card A ≤ 2 ^ m)
    (hS : 2 ^ (m * (m + 1)) ∣ Fintype.card S) (hX : Fintype.card X ≤ 2 ^ n) (π : A → Perm X) :
    ∃ N : List (Finset (Finset X)), Rearrangeable N ∧ N.length = 2 * n - 1 ∧
      ∃ h : Fin ((2 * n - 1) * (m + 1) * (2 * m + 1)) → Perm (S × X),
        (∀ j, (∃ g : Perm S, h j = g.prodCongr (Equiv.refl X)) ∨
          ∃ q : S → Perm X, h j = Equiv.prodCongrRight q ∧ ∃ Λ ∈ N, ∀ s, q s ∈ settings Λ) ∧
        ∀ a, ∃ sel : Fin ((2 * n - 1) * (m + 1) * (2 * m + 1)) → Bool,
          (∀ j, sel j = false → ∃ g : Perm S, h j = g.prodCongr (Equiv.refl X)) ∧
          Equiv.prodCongrRight (fun _ => π a) =
            (List.ofFn fun j => if sel j then h j else 1).prod := by
  sorry

/-- 7.4 A fixed sequence for a finite set of bit permutations. Let `I` be a finite nonempty set of
positions, `ℱ` a finite set of permutations of `Bits I`, `m` with `|ℱ|·2^|I| ≤ 2^m`, and `D` a set
of `m(m + 1)` further positions. There is a sequence of `(2|I| − 1)(m + 1)(2m + 1)` permutations of
`Bits D × Bits I`, each a scratch move of `Bits D` or a `Bits D`-controlled permutation of
`Bits I`, such that for every `g ∈ ℱ`, every set `s ⊆ I` and every permutation `p` of `Bits I`
acting within `s` that agrees with `g` on the bits of `s` (by 1.4, `g` descends to `s` and `p` is
its action `g_s` there), the permutation `id × p` is the ordered product of a subsequence that
omits only scratch moves: the controlled permutations are applied for every `g` and `s`, the
refined form of 7.4 from which its subsequence form follows. The hypothesis `1 ≤ |I|` is the
README's `|I| ≥ 1` and only excludes a true case: for `I` empty, `Bits I` is one point, every `p`
is `1`, and the empty sequence, of length `(2 * 0 - 1)(m + 1)(2m + 1) = 0`, serves. -/
theorem exists_fixed_sequence {D I : Type*} [Fintype D] [Fintype I] [DecidableEq I] {m : ℕ}
    (hI : 1 ≤ Fintype.card I) (ℱ : Finset (Perm (Bits I)))
    (hm : ℱ.card * 2 ^ Fintype.card I ≤ 2 ^ m) (hD : Fintype.card D = m * (m + 1)) :
    ∃ h : Fin ((2 * Fintype.card I - 1) * (m + 1) * (2 * m + 1)) → Perm (Bits D × Bits I),
      (∀ j, (∃ g : Perm (Bits D), h j = g.prodCongr (Equiv.refl (Bits I))) ∨
        ∃ q : Bits D → Perm (Bits I), h j = Equiv.prodCongrRight q) ∧
      ∀ g ∈ ℱ, ∀ (s : Set I) (p : Perm (Bits I)), ActsWithin s p →
        (∀ x, ∀ i ∈ s, p x i = g x i) →
        ∃ sel : Fin ((2 * Fintype.card I - 1) * (m + 1) * (2 * m + 1)) → Bool,
          (∀ j, sel j = false →
            ∃ g' : Perm (Bits D), h j = g'.prodCongr (Equiv.refl (Bits I))) ∧
          Equiv.prodCongrRight (fun _ => p) =
            (List.ofFn fun j => if sel j then h j else 1).prod := by
  sorry

end TauCetiRoadmap.ControlledPermutationNetworks
