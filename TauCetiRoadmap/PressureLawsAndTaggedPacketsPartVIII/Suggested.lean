module

public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Data.Matrix.Mul

/-!
# Pressure laws and tagged packets, part VIII: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions their statements need. README section numbers are given in
parentheses.

Stated here: *compatible shares are close* (3.6(b)). For a resolution `ρ ≥ 32`, two label
triples whose entries are at most `3e^(10⁷ρ)` in absolute value and whose determinant `Δ` is at
least `e^(−512ρ)` in absolute value, and two output labels, any two interior triples whose
weighted means of the label triples lie within `4e^(−10⁹ρ)` of the two output labels differ by
at most `e^(−ρ)` in each coordinate. A triangle of the README is a pair of stencils, a line on
axis 0 and a line on axis 1 each with a label triple, and compatibility with an out pair depends
on the triangle only through its two label triples, so the statement is made for the label
triples; the lines carry no part of it.

Not statable at the pins. Their carriers are the stage calculus of the other parts of this
family, which neither the pinned Mathlib nor the pinned Tau Ceti has:

* *the identity on signs* (1.1(d)): for a stage `R` over a field `K`, a point `p` and a positive
  element `x` with `x² = 1`, the triform of `(x, x, x)` at `p` is `−2` times the slice of `x` at
  `p`. It needs stages with slices, admissible sums and high cuts
  (PressureLawsAndTaggedPacketsPartV 2.3(d)), points and positive elements
  (PressureLawsAndTaggedPacketsPartV 2.3(e)), and the selector of a knife
  (PressureLawsAndTaggedPacketsPartVI 2.7), from which the triform is built;
* *the decomposition into tiles* (2.5(d)): in a live game over a field, for a resolution `ρ` and
  an integer signal `v` of size `ρ`, one buys at budget `ρ + 1` tiles whose triforms add up to the
  triform of `(v, v, v)` at every watch and which read `v` soundly at every watch of the scope. It
  needs watches, games, `Get`, integer signals and live games
  (PressureLawsAndTaggedPacketsPartV 2.4), the slopes and markers of a stage
  (PressureLawsAndTaggedPacketsPartV 2.3(e)), and cut words with their reading
  (PressureLawsAndTaggedPacketsPartVI 3.13);
* *the reference folio* (3.8(c), and over every field 3.8(d)): in a live game over a field `K`,
  for a resolution `ρ` and a sign `v`, one buys at budget `ρ + 1` a folio of patches that is sound
  for `v` at every watch of the scope. Besides the carriers of 2.5(d) it needs the boxes of a stage
  (PressureLawsAndTaggedPacketsPartVI 1.4), through which the value of a patch is defined.

No weakened or bounded substitute is stated in their place.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVIII

/-! ## Layer 1: the triform and slope bins -/

/-- A real triple `t` is *interior* (README 1.1(a)) when `0 ≤ t_j ≤ 0.95` for each `j` and
`t₀ + t₁ + t₂ = 1`. The shares of README 3.7(a) are the interior triples. -/
def Interior (t : Fin 3 → ℝ) : Prop :=
  (∀ j, 0 ≤ t j ∧ t j ≤ 0.95) ∧ t 0 + t 1 + t 2 = 1

/-! ## Layer 2: preparation, separation and tiles -/

/-- The gap `γ = e^(−256ρ)` of a resolution `ρ` (README 2.3(a)). -/
def gap (ρ : ℝ) : ℝ := Real.exp (-256 * ρ)

/-- The radius `Θ = e^(10⁷ρ)` of a resolution `ρ` (README 2.3(a)). -/
def radius (ρ : ℝ) : ℝ := Real.exp (10 ^ 7 * ρ)

/-- The accuracy `ε = e^(−10⁹ρ)` of a resolution `ρ` (README 2.3(a)). -/
def accuracy (ρ : ℝ) : ℝ := Real.exp (-(10 ^ 9) * ρ)

/-- The determinant `Δ(s, t) = (s₀ − s₂)(t₁ − t₂) − (s₁ − s₂)(t₀ − t₂)` of two label triples
(README 2.5(a)); it is the determinant of the `3 × 3` matrix with rows `(1, 1, 1)`, `s` and `t`.
A triangle asks `|Δ(L.s, R.s)| ≥ γ²` of the label triples of its two stencils. -/
def labelDet (s t : Fin 3 → ℝ) : ℝ :=
  (s 0 - s 2) * (t 1 - t 2) - (s 1 - s 2) * (t 0 - t 2)

/-! ## Layer 3: simplices, patches and folios -/

/-- Compatibility (README 3.6(a)): at the resolution `ρ`, a real triple `v` is *compatible* with
the output labels `(λ, μ)` for the label triples `(s, t)` when `v` is interior and the weighted
means `v·s` and `v·t` lie within `4ε` of `λ` and of `μ`, where `ε = e^(−10⁹ρ)` is the accuracy.
A triple compatible with an out pair `β` for a triangle `(L, R)` is a triple compatible with
`(λ_(β₁), λ_(β₂))` for `(L.s, R.s)`. -/
def Compatible (ρ : ℝ) (s t : Fin 3 → ℝ) (lam mu : ℝ) (v : Fin 3 → ℝ) : Prop :=
  Interior v ∧ |v ⬝ᵥ s - lam| ≤ 4 * accuracy ρ ∧ |v ⬝ᵥ t - mu| ≤ 4 * accuracy ρ

/-- **Compatible shares are close** (README 3.6(b)). Let `ρ ≥ 32` be a resolution, and `s`, `t`
label triples with `|s_j| ≤ 3Θ` and `|t_j| ≤ 3Θ` for each `j` (`Θ = e^(10⁷ρ)`) and
`|Δ(s, t)| ≥ γ²` (`γ = e^(−256ρ)`), as the label triples of a triangle are. If `u` and `v` are
both compatible with the same output labels `(λ, μ)` for `(s, t)`, then `|u_j − v_j| ≤ e^(−ρ)` for
each `j`. The route is Cramer's rule for the `2 × 2` system with determinant `Δ(s, t)` that the
first two coordinates of `u − v` satisfy. -/
theorem Compatible.close {ρ : ℝ} (hρ : 32 ≤ ρ) {s t : Fin 3 → ℝ}
    (hs : ∀ j, |s j| ≤ 3 * radius ρ) (ht : ∀ j, |t j| ≤ 3 * radius ρ)
    (hΔ : gap ρ ^ 2 ≤ |labelDet s t|) {lam mu : ℝ} {u v : Fin 3 → ℝ}
    (hu : Compatible ρ s t lam mu u) (hv : Compatible ρ s t lam mu v) (j : Fin 3) :
    |u j - v j| ≤ Real.exp (-ρ) := by
  sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVIII
