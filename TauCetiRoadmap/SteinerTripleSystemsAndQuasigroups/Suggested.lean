import Mathlib

/-!
# Steiner triple systems and quasigroups: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states every numbered
target of the README against the pinned Mathlib, each with `sorry`, together with the definitions
the statements need; every definition has a real body.

A triple system on a type `α` is a finite family `T : Finset (Finset α)`; its points are all of
`α`. A binary operation `op : Q → Q → Q` is a quasigroup operation when every left and every right
multiplication is a bijection; on a finite type its table is a Latin square. The three copies
`Q × Fin 3` of the Bose and Skolem constructions use the cyclic successor `p + 1` of `Fin 3`, and
the extra point of the Skolem construction is `none : Option _`.
-/

open Finset

namespace TauCetiRoadmap.SteinerTripleSystemsAndQuasigroups

/-! ## Layer 1: Steiner triple systems -/

section Layer1

variable {α : Type*} [DecidableEq α]

/-- 1.1 A **Steiner triple system** on `α`: every member of `T` has three elements, and for
every two distinct points `x ≠ y` exactly one member of `T` contains both. -/
def IsSteinerTripleSystem (T : Finset (Finset α)) : Prop :=
  (∀ t ∈ T, t.card = 3) ∧
    ∀ x y : α, x ≠ y → (T.filter fun t ↦ x ∈ t ∧ y ∈ t).card = 1

/-- 1.1 **The counting criterion.** On a finite type with `v` points, a family of three-element
sets that covers every pair of distinct points and has at most `v (v - 1) / 6` members (written
`6 |T| ≤ v (v - 1)`) is a Steiner triple system. -/
theorem isSteinerTripleSystem_of_covers_of_card_le [Fintype α] (T : Finset (Finset α))
    (hcard3 : ∀ t ∈ T, t.card = 3)
    (hcover : ∀ x y : α, x ≠ y → ∃ t ∈ T, x ∈ t ∧ y ∈ t)
    (hle : 6 * T.card ≤ Fintype.card α * (Fintype.card α - 1)) :
    IsSteinerTripleSystem T := by
  sorry

end Layer1

/-! ### 1.2 `Design.IsTwoDesign`, copied verbatim from StronglyRegularGraphsAndDesigns 5.1 -/

namespace Design

variable {P L : Type*} {inc : P → L → Prop} {v k ℓ : ℕ}

variable (inc) in
/-- A `2`-`(v, k, ℓ)` design for the incidence relation `inc` between points `P` and blocks
`L`: there are `v` points, every block is incident with `k` points, every two distinct points are
together incident with exactly `ℓ` blocks, and `2 ≤ k < v`, `0 < ℓ`. Repeated blocks are
allowed. -/
structure IsTwoDesign (v k ℓ : ℕ) : Prop where
  card_points : Nat.card P = v
  card_block : ∀ l, Nat.card {p // inc p l} = k
  card_pair : ∀ p q, p ≠ q → Nat.card {l // inc p l ∧ inc q l} = ℓ
  two_le : 2 ≤ k
  lt_card : k < v
  pos : 0 < ℓ

end Design

section Layer1Bridge

variable {α : Type*} [DecidableEq α] [Fintype α]

/-- 1.2 **Steiner triple systems are `2`-`(v, 3, 1)` designs.** On a type with `v ≥ 4` points, a
family `T` is a Steiner triple system exactly when membership `x ∈ t` between points and the
members of `T` is a `2`-`(v, 3, 1)` design in the sense of StronglyRegularGraphsAndDesigns. -/
theorem isSteinerTripleSystem_iff_isTwoDesign (T : Finset (Finset α)) {v : ℕ}
    (hv : Fintype.card α = v) (h4 : 4 ≤ v) :
    IsSteinerTripleSystem T ↔
      Design.IsTwoDesign (fun (x : α) (t : T) ↦ x ∈ (t : Finset α)) v 3 1 := by
  sorry

end Layer1Bridge

/-! ## Layer 2: quasigroups -/

section Layer2

/-- 2.1 A **quasigroup operation**: for every `a`, both `x ↦ a ∘ x` and `y ↦ y ∘ a` are
bijections, so `a ∘ x = b` and `y ∘ a = b` have unique solutions. -/
def IsQuasigroupOp {Q : Type*} (op : Q → Q → Q) : Prop :=
  ∀ a, Function.Bijective (op a) ∧ Function.Bijective fun y ↦ op y a

/-- 2.1 **The diagonal of a commutative quasigroup.** In a commutative quasigroup with `m`
elements, every element `c` occurs on the diagonal (as `x ∘ x`) a number of times congruent to
`m` modulo `2`. -/
theorem card_diag_mod_two {Q : Type*} [Fintype Q] [DecidableEq Q] (op : Q → Q → Q)
    (hq : IsQuasigroupOp op) (hcomm : ∀ x y, op x y = op y x) (c : Q) :
    (univ.filter fun x ↦ op x x = c).card % 2 = Fintype.card Q % 2 := by
  sorry

/-- 2.2 **Idempotent commutative quasigroups.** An idempotent commutative quasigroup with `n`
elements exists exactly when `n = 0` or `n` is odd. -/
theorem exists_idempotent_commutative_quasigroup_iff (n : ℕ) :
    (∃ op : Fin n → Fin n → Fin n,
      IsQuasigroupOp op ∧ (∀ x, op x x = x) ∧ ∀ x y, op x y = op y x) ↔ n = 0 ∨ Odd n := by
  sorry

/-- 2.3 A binary operation on `Fin (2 * n)` is **half-idempotent** when `i ∘ i = i` for `i < n`
and `i ∘ i = i - n` for `n ≤ i`, that is `i ∘ i = i mod n`. -/
def IsHalfIdempotent (n : ℕ) (op : Fin (2 * n) → Fin (2 * n) → Fin (2 * n)) : Prop :=
  ∀ i : Fin (2 * n), ((op i i : Fin (2 * n)) : ℕ) = (i : ℕ) % n

/-- 2.3 **Half-idempotent commutative quasigroups** exist on `Fin (2 * n)` for every `n`. -/
theorem exists_halfIdempotent_commutative_quasigroup (n : ℕ) :
    ∃ op : Fin (2 * n) → Fin (2 * n) → Fin (2 * n),
      IsQuasigroupOp op ∧ (∀ x y, op x y = op y x) ∧ IsHalfIdempotent n op := by
  sorry

end Layer2

/-! ## Layer 3: Steiner quasigroups -/

section Layer3

variable {α : Type*} [Fintype α] [DecidableEq α]

/-- 3.1 The triples `{x, y, x ∘ y}` for `x ≠ y`. -/
def steinerTriples (op : α → α → α) : Finset (Finset α) :=
  (univ.filter fun xy : α × α ↦ xy.1 ≠ xy.2).image fun xy ↦ {xy.1, xy.2, op xy.1 xy.2}

/-- 3.1 **From a Steiner triple system to a Steiner quasigroup.** Every Steiner triple system `T`
is `steinerTriples op` for an operation `op` with `x ∘ x = x`, `x ∘ y = y ∘ x` and
`x ∘ (x ∘ y) = y`; such an operation is a quasigroup operation. -/
theorem exists_steinerQuasigroup_of_isSteinerTripleSystem {T : Finset (Finset α)}
    (hT : IsSteinerTripleSystem T) :
    ∃ op : α → α → α, (∀ x, op x x = x) ∧ (∀ x y, op x y = op y x) ∧
      (∀ x y, op x (op x y) = y) ∧ IsQuasigroupOp op ∧ steinerTriples op = T := by
  sorry

/-- 3.2 **From a Steiner quasigroup to a Steiner triple system.** If `x ∘ x = x`,
`x ∘ y = y ∘ x` and `x ∘ (x ∘ y) = y`, the triples `{x, y, x ∘ y}` (`x ≠ y`) form a Steiner
triple system. -/
theorem isSteinerTripleSystem_steinerTriples (op : α → α → α) (hidem : ∀ x, op x x = x)
    (hcomm : ∀ x y, op x y = op y x) (hinv : ∀ x y, op x (op x y) = y) :
    IsSteinerTripleSystem (steinerTriples op) := by
  sorry

end Layer3

/-! ## Layer 4: the Bose and Skolem constructions and Kirkman's theorem -/

section Layer4

/-- 4.1 **The Bose triples** on `Q × Fin 3`: `{(i, 0), (i, 1), (i, 2)}` for every `i`, and
`{(i, p), (j, p), (i ∘ j, p + 1)}` for `i ≠ j` and `p : Fin 3`. -/
def boseTriples {Q : Type*} [Fintype Q] [DecidableEq Q] (op : Q → Q → Q) :
    Finset (Finset (Q × Fin 3)) :=
  (univ.image fun i : Q ↦ ({(i, 0), (i, 1), (i, 2)} : Finset (Q × Fin 3))) ∪
    ((univ.filter fun x : Q × Q × Fin 3 ↦ x.1 ≠ x.2.1).image fun x ↦
      ({(x.1, x.2.2), (x.2.1, x.2.2), (op x.1 x.2.1, x.2.2 + 1)} : Finset (Q × Fin 3)))

/-- 4.1 **The Bose construction.** For an idempotent commutative quasigroup `Q`, the Bose triples
form a Steiner triple system on `Q × Fin 3`. -/
theorem isSteinerTripleSystem_boseTriples {Q : Type*} [Fintype Q] [DecidableEq Q]
    (op : Q → Q → Q) (hq : IsQuasigroupOp op) (hidem : ∀ x, op x x = x)
    (hcomm : ∀ x y, op x y = op y x) :
    IsSteinerTripleSystem (boseTriples op) := by
  sorry

/-- 4.2 **The Skolem triples** on `Option (Fin (2 * n) × Fin 3)`, with `none` the extra point
`∞`: `{(i, 0), (i, 1), (i, 2)}` for `i < n`; `{∞, (j, p), (j - n, p + 1)}` for `n ≤ j` and
`p : Fin 3`; and `{(i, p), (j, p), (i ∘ j, p + 1)}` for `i ≠ j` and `p : Fin 3`. -/
def skolemTriples (n : ℕ) (op : Fin (2 * n) → Fin (2 * n) → Fin (2 * n)) :
    Finset (Finset (Option (Fin (2 * n) × Fin 3))) :=
  ((univ.filter fun i : Fin (2 * n) ↦ (i : ℕ) < n).image fun i ↦
      ({some (i, 0), some (i, 1), some (i, 2)} : Finset (Option (Fin (2 * n) × Fin 3)))) ∪
    ((univ.filter fun x : Fin (2 * n) × Fin 3 ↦ n ≤ (x.1 : ℕ)).image fun x ↦
      ({none, some (x.1, x.2),
        some (⟨(x.1 : ℕ) - n, lt_of_le_of_lt (Nat.sub_le _ _) x.1.2⟩, x.2 + 1)} :
        Finset (Option (Fin (2 * n) × Fin 3)))) ∪
    ((univ.filter fun x : Fin (2 * n) × Fin (2 * n) × Fin 3 ↦ x.1 ≠ x.2.1).image fun x ↦
      ({some (x.1, x.2.2), some (x.2.1, x.2.2), some (op x.1 x.2.1, x.2.2 + 1)} :
        Finset (Option (Fin (2 * n) × Fin 3))))

/-- 4.2 **The Skolem construction.** For a half-idempotent commutative quasigroup on
`Fin (2 * n)`, the Skolem triples form a Steiner triple system on the `6 n + 1` points of
`Option (Fin (2 * n) × Fin 3)`. -/
theorem isSteinerTripleSystem_skolemTriples (n : ℕ)
    (op : Fin (2 * n) → Fin (2 * n) → Fin (2 * n)) (hq : IsQuasigroupOp op)
    (hcomm : ∀ x y, op x y = op y x) (hhalf : IsHalfIdempotent n op) :
    IsSteinerTripleSystem (skolemTriples n op) := by
  sorry

/-- 4.3 **Kirkman's theorem.** A Steiner triple system on `v` points exists exactly when `v = 0`
or `v ≡ 1, 3 (mod 6)`. -/
theorem exists_isSteinerTripleSystem_iff (v : ℕ) :
    (∃ T : Finset (Finset (Fin v)), IsSteinerTripleSystem T) ↔
      v = 0 ∨ v % 6 = 1 ∨ v % 6 = 3 := by
  sorry

/-- 4.4 **Uniqueness of the Steiner triple system of order seven.** Any two Steiner triple
systems on seven points are isomorphic: some bijection of the points carries the triples of one
onto the triples of the other. -/
theorem exists_equiv_of_isSteinerTripleSystem_seven {α β : Type*} [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] (hα : Fintype.card α = 7) (hβ : Fintype.card β = 7)
    {T : Finset (Finset α)} {T' : Finset (Finset β)} (hT : IsSteinerTripleSystem T)
    (hT' : IsSteinerTripleSystem T') :
    ∃ e : α ≃ β, T.image (fun t ↦ t.map e.toEmbedding) = T' := by
  sorry

end Layer4

end TauCetiRoadmap.SteinerTripleSystemsAndQuasigroups
