module

public import Mathlib

/-!
# Ramification theory of higher local fields: target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
These statements suggest Lean forms for a few milestones; discharging them finishes neither a
layer nor the roadmap.

Stated here, against the pinned Mathlib, as sanity checks rather than acceptance tests:

* the index set `J(N) = J_1 ⊔ ⋯ ⊔ J_N` of the ramification filtration (README conventions), with
  `J_r = {j ∈ ℚ^r : j ≥ 0}` ordered lexicographically with the first coordinate dominant and
  `J_r` preceding `J_{r+1}`;
* the piecewise affine function of the example of README 2.3, `j ↦ j` below `α` and
  `j ↦ α + (j − α)/p` above it, with its strict monotonicity and the fact that it maps `J_r` onto
  itself. These are properties of a function given in closed form: they do not construct a
  ramification filtration, and they do not identify the function with the Herbrand function of
  a field extension.

Not stated here, because their objects have no declaration at the pins:

* the headline theorems: Theorem 1, the co-analogue of Epp's theorem (README 1.3); the
  ramification filtration `Γ_K^{(j)}` with its Herbrand functions and the composition law
  (README 2.3), its restriction, constants and first-residue-field properties (README 2.4); and
  Krasner's lemma, Prop. 3.2 with Cor. 3.4 (README 2.5);
* what they rest on: higher local fields, the P-topology and `LC(N)` (README Layers 0–1), which
  need `IsHigherLocalField` and the higher topology of HigherLocalClassFieldTheoryFoundations and
  HigherLocalClassFieldTheoryFesenko, and fields with F-structure (README 2.1–2.2), which live on
  the same objects.

Suggested home: `TauCeti/NumberTheory/HigherLocalField/Ramification/`.
-/

@[expose] public section

namespace TauCetiRoadmap.HigherLocalFieldRamification

/-- The index set `J(N)` of the ramification filtration of an `N`-dimensional local field: the
ordered disjoint union over `r < N` of the sets `J_{r+1} = {j ∈ ℚ^{r+1} : j ≥ 0}`, each ordered
lexicographically with the first coordinate dominant, every element of `J_r` lying below every
element of `J_{r+1}`. The summand `r` is README's `J_{r+1}`. -/
abbrev RamificationIndexSet (N : ℕ) : Type :=
  Σₗ r : Fin N, {j : Lex (Fin ((r : ℕ) + 1) → ℚ) // 0 ≤ j}

/-- The piecewise affine function of the example of README 2.3 on `ℚ^r`, which there is the
Herbrand function of an extension: the identity below the jump `α` and `j ↦ α + (j − α)/p` above
it. -/
noncomputable def herbrandElementary (p r : ℕ) (α j : Lex (Fin r → ℚ)) : Lex (Fin r → ℚ) :=
  if j ≤ α then j else toLex (ofLex α + (1 / (p : ℚ)) • (ofLex j - ofLex α))

/-- A sanity check: the function is strictly increasing for `p > 1`. -/
theorem herbrandElementary_strictMono {p r : ℕ} (hp : 1 < p) (α : Lex (Fin r → ℚ)) :
    StrictMono (herbrandElementary p r α) :=
  sorry

/-- A sanity check: for a jump `α ≥ 0`, the function maps `J_r = {j ≥ 0}` bijectively onto
itself, as a Herbrand function must. -/
theorem herbrandElementary_bijOn {p r : ℕ} (hp : 1 < p) {α : Lex (Fin r → ℚ)} (hα : 0 ≤ α) :
    Set.BijOn (herbrandElementary p r α) {j | 0 ≤ j} {j | 0 ≤ j} :=
  sorry

end TauCetiRoadmap.HigherLocalFieldRamification
