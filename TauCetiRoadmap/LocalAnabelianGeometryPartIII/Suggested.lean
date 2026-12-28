module

public import Mathlib

/-!
# Local anabelian geometry, Part III: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for a few milestones; discharging them finishes neither a
layer nor the roadmap.

Stated here, against the pinned Mathlib:

* the index sets `A2 ⊂ ℤ²` and `B2 ⊂ ℚ × ℤ` of [Abrashkin 2003, §§1.2, 1.4] (README conventions),
  which index the dual basis of `Γ^ab_M` and its `W(k)`-form;
* the reindexing `f2 : (a, b) ↦ (ap^{s(a)}, bp^{s(a)})`, `s(a) = max{−v_p(a), 0}`, and the
  statement that it is a bijection `B2 → A2` (README 0.3).

Not stated here:

* two-dimensional local fields, their liftings `O_M(K)` and the P-topology (README Layer 0), the
  class-two Lie algebras and the ramification ideals (Layer 1), and the groups of analytic
  automorphisms (Layers 2–4): they need the higher local fields of
  HigherLocalClassFieldTheoryFoundations and the filtration of HigherLocalFieldRamification, which
  have no declaration at the pins;
* the towers and the higher field of norms (Layers 5–9), which live on the same objects.

Suggested home: `TauCeti/NumberTheory/HigherLocalField/Anabelian/`.
-/

@[expose] public section

namespace TauCetiRoadmap.LocalAnabelianGeometryPartIII

/-- `A2 = {(i, j) ∈ ℤ² : (i, j) > (0, 0), j ≠ 0, gcd(i, j, p) = 1}`, the order on `ℤ²` being
lexicographic with the first coordinate dominant [Abrashkin 2003, §1.2]. -/
def indexA2 (p : ℕ) : Set (ℤ × ℤ) :=
  {x | toLex ((0 : ℤ), (0 : ℤ)) < toLex x ∧ x.2 ≠ 0 ∧ ¬((p : ℤ) ∣ x.1 ∧ (p : ℤ) ∣ x.2)}

/-- `B2 = {(a, b) ∈ J2 : b ∈ ℤ, p ∤ b, a ∈ ℤ[1/p]}`, where `J2 = {j ∈ ℚ² : j ≥ (0, 0)}`
lexicographically [Abrashkin 2003, §1.4]. Since `p ∤ b` forces `b ≠ 0`, membership in `J2` is
`a > 0`, or `a = 0` and `b > 0`. -/
def indexB2 (p : ℕ) : Set (ℚ × ℤ) :=
  {x | (0 < x.1 ∨ (x.1 = 0 ∧ 0 < x.2)) ∧ ¬(p : ℤ) ∣ x.2 ∧ ∃ k : ℕ, (x.1 * (p : ℚ) ^ k).den = 1}

/-- `s(a) = max{−v_p(a), 0}`, with `s(0) = 0` [Abrashkin 2003, §1.4]. -/
noncomputable def sExp (p : ℕ) (a : ℚ) : ℕ :=
  (-padicValRat p a).toNat

/-- The reindexing `(a, b) ↦ (ap^{s(a)}, bp^{s(a)})` of [Abrashkin 2003, §1.4]. On `B2` the first
coordinate `ap^{s(a)}` is an integer, so it equals its numerator. -/
noncomputable def reindexB2 (p : ℕ) (x : ℚ × ℤ) : ℤ × ℤ :=
  ((x.1 * (p : ℚ) ^ sExp p x.1).num, x.2 * (p : ℤ) ^ sExp p x.1)

/-- **The reindexing is a bijection** `f2 : B2 → A2` [Abrashkin 2003, §1.4] (README 0.3). -/
theorem bijOn_reindexB2 (p : ℕ) [Fact p.Prime] :
    Set.BijOn (reindexB2 p) (indexB2 p) (indexA2 p) :=
  sorry

end TauCetiRoadmap.LocalAnabelianGeometryPartIII
