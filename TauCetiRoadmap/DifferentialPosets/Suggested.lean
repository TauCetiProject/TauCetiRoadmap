import Mathlib
import TauCeti.Combinatorics.Young.StandardTableau.Basic

/-!
# Differential posets: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, with the definitions they need:
`r`-differential posets, the up and down operators on integer-valued functions, Hasse walks and
their counts, saturated chains from the bottom, rank levels, and the adjacency matrix of two
consecutive levels.

A poset is a type with `[PartialOrder P] [OrderBot P]`. Local finiteness and gradedness are
stated as propositions (finite principal down-sets, a rank function sending covers to successive
numbers), so that Mathlib's `YoungDiagram` and products of differential posets need no further
instances.
-/

namespace TauCetiRoadmap.DifferentialPosets

open Polynomial

variable (P : Type*) [PartialOrder P] [OrderBot P]

/-! ## Layer 1: the axioms and the commutation relation -/

/-- 1.1 An `r`-differential poset (Stanley, EC1, Definition 3.21.1): `r ≥ 1`; every principal
down-set is finite and some rank function vanishes at `⊥` and rises by one along covers (axiom
(D1)); an element covering exactly `k` elements is covered by exactly `k + r` elements (D2); two
distinct elements have as many common upper covers as common lower covers (D3). Cardinalities
are `Set.encard`, so (D2) also says that every element has finitely many upper covers. -/
structure IsDifferential (r : ℕ) : Prop where
  pos : 0 < r
  finite_Iic : ∀ t : P, (Set.Iic t).Finite
  graded : ∃ ρ : P → ℕ, ρ ⊥ = 0 ∧ ∀ a b : P, a ⋖ b → ρ b = ρ a + 1
  encard_upperCovers : ∀ t : P, {u | t ⋖ u}.encard = {s | s ⋖ t}.encard + r
  encard_common : ∀ s t : P, s ≠ t →
    {u | s ⋖ u ∧ t ⋖ u}.encard = {u | u ⋖ s ∧ u ⋖ t}.encard

variable {P}

/-- 1.2 The up operator on integer-valued functions (coefficient vectors of formal, possibly
infinite, combinations of elements): `(U f) t = ∑_{s ⋖ t} f s`. -/
noncomputable def upOp (f : P → ℤ) : P → ℤ :=
  fun t => ∑ᶠ s ∈ {s : P | s ⋖ t}, f s

/-- 1.2 The down operator on integer-valued functions: `(D f) t = ∑_{t ⋖ u} f u`. The sum is a
`finsum`; in a differential poset every element has finitely many upper covers. -/
noncomputable def downOp (f : P → ℤ) : P → ℤ :=
  fun t => ∑ᶠ u ∈ {u : P | t ⋖ u}, f u

/-- 1.1 In an `r`-differential poset two distinct elements have at most one common lower cover
and at most one common upper cover (Stanley, EC1, note (a) after Definition 3.21.1). -/
theorem encard_commonCovers_le_one {r : ℕ} (hP : IsDifferential P r) {s t : P} (hst : s ≠ t) :
    {u | u ⋖ s ∧ u ⋖ t}.encard ≤ 1 ∧ {u | s ⋖ u ∧ t ⋖ u}.encard ≤ 1 := by
  sorry

/-- 1.2 Stanley's characterization (EC1, Proposition 3.21.3): for `r ≥ 1` and a poset with
finite principal down-sets and a rank function, `P` is `r`-differential if and only if
`DU − UD = r·I` on all integer-valued functions. -/
theorem isDifferential_iff_downOp_upOp_sub {r : ℕ} (hr : 0 < r)
    (hfin : ∀ t : P, (Set.Iic t).Finite)
    (hgr : ∃ ρ : P → ℕ, ρ ⊥ = 0 ∧ ∀ a b : P, a ⋖ b → ρ b = ρ a + 1) :
    IsDifferential P r ↔ ∀ f : P → ℤ, downOp (upOp f) - upOp (downOp f) = (r : ℤ) • f := by
  sorry

/-! ## Layer 2: rank levels, saturated chains and Hasse walks -/

/-- 2.1 A saturated chain of length `n` from `⊥`: `c 0 = ⊥` and each `c i ⋖ c (i + 1)`. -/
def IsBotChain {n : ℕ} (c : Fin (n + 1) → P) : Prop :=
  c 0 = ⊥ ∧ ∀ i : Fin n, c i.castSucc ⋖ c i.succ

/-- 2.1 The rank level `P_n`: the elements reached from `⊥` by a saturated chain of length
`n`. -/
def rankLevel (P : Type*) [PartialOrder P] [OrderBot P] (n : ℕ) : Set P :=
  {t | ∃ c : Fin (n + 1) → P, IsBotChain c ∧ c (Fin.last n) = t}

/-- 2.1 `e(t)` for `t` of rank `n`: the number of saturated chains `⊥ = t₀ ⋖ ⋯ ⋖ tₙ = t`
(zero when `t` is not of rank `n`). -/
noncomputable def chainCount (n : ℕ) (t : P) : ℕ :=
  Set.ncard {c : Fin (n + 1) → P | IsBotChain c ∧ c (Fin.last n) = t}

/-- 2.2 A Hasse walk of length `ℓ`: consecutive entries are related by a cover, in either
direction. -/
def IsHasseWalk {ℓ : ℕ} (w : Fin (ℓ + 1) → P) : Prop :=
  ∀ i : Fin ℓ, w i.castSucc ⋖ w i.succ ∨ w i.succ ⋖ w i.castSucc

/-- 2.2 The number of Hasse walks of length `ℓ` from `s` to `t`. -/
noncomputable def hasseWalkCount (ℓ : ℕ) (s t : P) : ℕ :=
  Set.ncard {w : Fin (ℓ + 1) → P | w 0 = s ∧ w (Fin.last ℓ) = t ∧ IsHasseWalk w}

/-- 2.1 In an `r`-differential poset every rank level is finite, and every element lies in
exactly one rank level. -/
theorem rankLevel_finite_and_unique {r : ℕ} (hP : IsDifferential P r) :
    (∀ n : ℕ, (rankLevel P n).Finite) ∧ ∀ t : P, ∃! n : ℕ, t ∈ rankLevel P n := by
  sorry

/-- 2.2 Hasse walks from the bottom (Stanley, *Algebraic Combinatorics*, Theorem 8.7 for
Young's lattice; here for every `r`-differential poset): for `t` of rank `n`, the number of Hasse
walks of length `n + 2j` from `⊥` to `t` is `C(n + 2j, n) · (2j − 1)!! · rʲ · e(t)`. With
`n = 0` and `t = ⊥` it gives `κ_{2j} = (2j − 1)!! rʲ` (EC1, Theorem 3.21.7). -/
theorem hasseWalkCount_bot {r : ℕ} (hP : IsDifferential P r) {n : ℕ} {t : P}
    (ht : t ∈ rankLevel P n) (j : ℕ) :
    hasseWalkCount (n + 2 * j) ⊥ t =
      (n + 2 * j).choose n * Nat.doubleFactorial (2 * j - 1) * r ^ j * chainCount n t := by
  sorry

/-- 2.3 The sum of squares (EC1, Theorem 3.21.8): `∑_{t ∈ P_n} e(t)² = rⁿ n!`. -/
theorem finsum_chainCount_sq {r : ℕ} (hP : IsDifferential P r) (n : ℕ) :
    ∑ᶠ t : P, chainCount n t ^ 2 = r ^ n * n.factorial := by
  sorry

/-- 2.4 The number of saturated chains from `⊥` to rank `n` (EC1, Theorem 3.21.10, first
identity, in closed form): `∑_{t ∈ P_n} e(t) = ∑_j C(n, 2j) (2j − 1)!! r^{n − j}`. -/
theorem finsum_chainCount {r : ℕ} (hP : IsDifferential P r) (n : ℕ) :
    ∑ᶠ t : P, chainCount n t =
      ∑ j ∈ Finset.range (n / 2 + 1),
        n.choose (2 * j) * Nat.doubleFactorial (2 * j - 1) * r ^ (n - j) := by
  sorry

/-! ## Layer 3: rank growth and the spectrum of two consecutive levels -/

/-- 3.1 The rank sizes of a differential poset weakly increase (EC1, proof of
Theorem 3.21.12). -/
theorem ncard_rankLevel_le_succ {r : ℕ} (hP : IsDifferential P r) (n : ℕ) :
    (rankLevel P n).ncard ≤ (rankLevel P (n + 1)).ncard := by
  sorry

/-- 3.2 The union of the rank levels `n` and `n + 1`. -/
def levelPair (P : Type*) [PartialOrder P] [OrderBot P] (n : ℕ) : Set P :=
  rankLevel P n ∪ rankLevel P (n + 1)

open scoped Classical in
/-- 3.2 The adjacency matrix of the Hasse diagram restricted to the levels `n` and `n + 1`. -/
noncomputable def pairAdjacency (n : ℕ) : Matrix (levelPair P n) (levelPair P n) ℤ :=
  fun a b => if (a : P) ⋖ (b : P) ∨ (b : P) ⋖ (a : P) then 1 else 0

/-- 3.2 The spectrum of two consecutive levels (EC1, Theorem 3.21.12, with `j = n + 1`): writing
`p_i = #P_i`, the characteristic polynomial of the adjacency matrix of `P_n ∪ P_{n+1}` is
`X^{p_{n+1} − p_n} (X² − r(n + 1))^{p_0} ∏_{s < n} (X² − r(n − s))^{p_{s+1} − p_s}`. -/
theorem charpoly_pairAdjacency {r : ℕ} (hP : IsDifferential P r) (n : ℕ)
    [Fintype (levelPair P n)] [DecidableEq (levelPair P n)] :
    (pairAdjacency (P := P) n).charpoly =
      X ^ ((rankLevel P (n + 1)).ncard - (rankLevel P n).ncard) *
        (X ^ 2 - C ((r : ℤ) * (n + 1))) ^ (rankLevel P 0).ncard *
        ∏ s ∈ Finset.range n,
          (X ^ 2 - C ((r : ℤ) * (n - s : ℕ))) ^
            ((rankLevel P (s + 1)).ncard - (rankLevel P s).ncard) := by
  sorry

/-! ## Layer 4: products and Young's lattice -/

/-- 4.1 The product of an `r`-differential and an `s`-differential poset is
`(r + s)`-differential (EC1, Example 3.21.2(1)). -/
theorem IsDifferential.prod {Q : Type*} [PartialOrder Q] [OrderBot Q] {r s : ℕ}
    (hP : IsDifferential P r) (hQ : IsDifferential Q s) : IsDifferential (P × Q) (r + s) := by
  sorry

/-- 4.2 Young's lattice, Mathlib's `YoungDiagram` ordered by inclusion of diagrams, is
`1`-differential (EC1, Example 3.21.2(2); *Algebraic Combinatorics*, Lemma 8.3). -/
theorem isDifferential_youngDiagram : IsDifferential YoungDiagram 1 := by
  sorry

/-- 4.3 In Young's lattice the saturated chains from the empty diagram to `μ` are counted by
Tau Ceti's number of standard Young tableaux of shape `μ`. -/
theorem chainCount_youngDiagram (μ : YoungDiagram) :
    chainCount μ.card μ = TauCeti.standardCount μ := by
  sorry

end TauCetiRoadmap.DifferentialPosets
