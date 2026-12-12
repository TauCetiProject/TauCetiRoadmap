import Mathlib

/-!
# Helly-type theorems and piercing: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, every theorem with `sorry` and the one definition with a
real body.

`E` is a finite-dimensional real inner product space and `d = finrank ℝ E`; Helly's, Radon's and
Carathéodory's theorems are Mathlib's. Families of sets are indexed families `C : ι → Set E`, so
a set may occur several times; point configurations are indexed families `X : Fin n → E`, so a
point may occur several times. The integer Helly theorem (2.2) is stated in `Fin d → ℝ`, where
the integer points are the images of `Fin d → ℤ`.

Every headline theorem of the README is stated here. The sharp fractional Helly bound of Kalai
and the Hadwiger–Debrunner theorem in dimension `d ≥ 2` are not targets of this roadmap.
-/

open Module Set
open scoped Classical

namespace TauCetiRoadmap.HellyTypeTheoremsAndPiercing

universe u

/-- README, Conventions. A family `C` of sets has the `(p, q)` property when every `p` of its
members (with distinct indices) contain `q` members with a common point. -/
def HasPQProperty {α ι : Type*} (p q : ℕ) (C : ι → Set α) : Prop :=
  ∀ s : Finset ι, s.card = p → ∃ t ⊆ s, t.card = q ∧ (⋂ i ∈ t, C i).Nonempty

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-! ## Layer 1: colorful Carathéodory and Tverberg -/

/-- 1.1 Colorful Carathéodory theorem (Bárány). If a point `x` lies in the convex hull of each
of `d + 1` sets `S 0, …, S d`, then one point `y i ∈ S i` can be chosen from each set so that `x`
lies in the convex hull of the chosen points. -/
theorem colorful_caratheodory (S : Fin (finrank ℝ E + 1) → Set E) (x : E)
    (hx : ∀ i, x ∈ convexHull ℝ (S i)) :
    ∃ y ∈ Set.univ.pi S, x ∈ convexHull ℝ (Set.range y) := by
  sorry

/-- 1.2 Tverberg's theorem. For `r ≥ 1`, any `(r - 1)(d + 1) + 1` or more points of `E`
(repetitions allowed) can be split into `r` classes whose convex hulls have a common point. -/
theorem tverberg {ι : Type*} [Fintype ι] (r : ℕ) (hr : 0 < r)
    (hcard : (r - 1) * (finrank ℝ E + 1) + 1 ≤ Fintype.card ι) (X : ι → E) :
    ∃ f : ι → Fin r, (⋂ j, convexHull ℝ (X '' {i | f i = j})).Nonempty := by
  sorry

/-! ## Layer 2: colorful, integer and fractional Helly theorems -/

/-- 2.1 Colorful Helly theorem (Lovász). Let `C i` (`i = 0, …, d`) be finite families of convex
sets. If every choice of one member from each family has a common point, then for some `i` all
members of the family `C i` have a common point. -/
theorem colorful_helly {κ : Fin (finrank ℝ E + 1) → Type u} [∀ i, Finite (κ i)]
    (C : (i : Fin (finrank ℝ E + 1)) → κ i → Set E) (hC : ∀ i j, Convex ℝ (C i j))
    (h : ∀ s : (i : Fin (finrank ℝ E + 1)) → κ i, (⋂ i, C i (s i)).Nonempty) :
    ∃ i, (⋂ j, C i j).Nonempty := by
  sorry

/-- 2.2 Doignon–Bell–Scarf theorem. If every `2 ^ d` or fewer members of a finite family of
convex sets in `ℝ^d` have a common integer point, then all members have a common integer
point. -/
theorem doignon_bell_scarf {d : ℕ} {ι : Type*} [Finite ι] (C : ι → Set (Fin d → ℝ))
    (hC : ∀ i, Convex ℝ (C i))
    (h : ∀ s : Finset ι, s.card ≤ 2 ^ d →
      ∃ z : Fin d → ℤ, ∀ i ∈ s, (fun k => (z k : ℝ)) ∈ C i) :
    ∃ z : Fin d → ℤ, ∀ i, (fun k => (z k : ℝ)) ∈ C i := by
  sorry

/-- 2.3 Fractional Helly theorem (Katchalski–Liu, with the constant `α / (d + 1)`). Let `C` be a
family of `n ≥ d + 1` convex sets. If at least `α · C(n, d + 1)` of its `(d + 1)`-element
subfamilies have a common point, then some point lies in at least `α n / (d + 1)` members. -/
theorem fractional_helly {ι : Type*} [Fintype ι] (C : ι → Set E) (hC : ∀ i, Convex ℝ (C i))
    (hn : finrank ℝ E + 1 ≤ Fintype.card ι) (α : ℝ)
    (hα : α * ((Fintype.card ι).choose (finrank ℝ E + 1) : ℝ) ≤
      (Finset.univ.filter fun s : Finset ι =>
        s.card = finrank ℝ E + 1 ∧ (⋂ i ∈ s, C i).Nonempty).card) :
    ∃ x : E, α / (finrank ℝ E + 1) * Fintype.card ι ≤
      (Finset.univ.filter fun i => x ∈ C i).card := by
  sorry

/-! ## Layer 3: the first selection lemma and weak ε-nets -/

/-- 3.1 First selection lemma (Bárány). There is `c > 0` such that for every `n ≥ d + 1` and
every `n` points `X 0, …, X (n - 1)` of `E` (repetitions allowed), some point of `E` lies in the
convex hulls of at least `c · C(n, d + 1)` of the `(d + 1)`-element index sets. -/
theorem first_selection_lemma :
    ∃ c : ℝ, 0 < c ∧ ∀ n : ℕ, finrank ℝ E + 1 ≤ n → ∀ X : Fin n → E, ∃ x : E,
      c * (n.choose (finrank ℝ E + 1) : ℝ) ≤
        (Finset.univ.filter fun s : Finset (Fin n) =>
          s.card = finrank ℝ E + 1 ∧ x ∈ convexHull ℝ (X '' s)).card := by
  sorry

/-- 3.2 Weak ε-net theorem (Alon–Bárány–Füredi–Kleitman). For every `ε > 0` there is `M` such
that for every `n ≥ 1` points `X 0, …, X (n - 1)` of `E` (repetitions allowed) some set of at
most `M` points meets every convex set containing at least `ε n` of them. -/
theorem weak_epsilon_net (ε : ℝ) (hε : 0 < ε) :
    ∃ M : ℕ, ∀ n : ℕ, 0 < n → ∀ X : Fin n → E, ∃ N : Finset E, N.card ≤ M ∧
      ∀ K : Set E, Convex ℝ K → ε * n ≤ (Finset.univ.filter fun i => X i ∈ K).card →
        ∃ y ∈ N, y ∈ K := by
  sorry

/-! ## Layer 4: piercing -/

/-- 4.1 Hadwiger–Debrunner theorem on the line. For `2 ≤ q ≤ p`, a finite family of at least `p`
nonempty convex subsets of `ℝ` with the `(p, q)` property is pierced by `p - q + 1` points. -/
theorem hadwiger_debrunner_line {ι : Type*} [Fintype ι] (C : ι → Set ℝ)
    (hC : ∀ i, Convex ℝ (C i)) (hne : ∀ i, (C i).Nonempty) {p q : ℕ} (hq : 2 ≤ q) (hqp : q ≤ p)
    (hcard : p ≤ Fintype.card ι) (hpq : HasPQProperty p q C) :
    ∃ N : Finset ℝ, N.card ≤ p - q + 1 ∧ ∀ i, ∃ y ∈ N, y ∈ C i := by
  sorry

/-- 4.2 The `(p, q)` theorem (Alon–Kleitman). For `d + 1 ≤ q ≤ p` there is `M` such that every
finite family of nonempty convex sets in `E` with the `(p, q)` property is pierced by at most
`M` points. -/
theorem alon_kleitman (p q : ℕ) (hq : finrank ℝ E + 1 ≤ q) (hqp : q ≤ p) :
    ∃ M : ℕ, ∀ {ι : Type u} [Fintype ι] (C : ι → Set E), (∀ i, Convex ℝ (C i)) →
      (∀ i, (C i).Nonempty) → HasPQProperty p q C →
        ∃ N : Finset E, N.card ≤ M ∧ ∀ i, ∃ y ∈ N, y ∈ C i := by
  sorry

end TauCetiRoadmap.HellyTypeTheoremsAndPiercing
