module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Pressure laws and tagged packets, part XII: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the simple definitions
they need.

Stated here:

* the theorem of the scalarised two-objective programme (README 0.12(b)), in its coarse clause
  (`exists_reach_coarse`) and its sharp clause (`exists_reach_sharp`): on regions of pairs
  (cost, deficit), a seed law (`Seed`) with a hard step (`Hard`), and for the sharp clause a soft
  step (`Soft`), give pairs of small deficit and controlled cost at arbitrarily large widths
  (`Reach`). The library OAI26lib proves both clauses (`Sharp/LP/Solution.lean`, `solution`).

Not statable at the pins:

* the coarse step (README 2.10(b)): under WAPI, the pressure laws, harvest, Gaussian coupons and
  destruction, a studio for a ring map `κ : K → F` from a Galois number field gives the coarse
  input `Coarse(κ)`; and its consequence for totally complex `K`, calibration and the prime count
  `P(1/2)` (README 2.10(c));
* the cut (README 3.11(c) and its general form 3.11(c′)), the payload (README 3.13(d)) and the
  packet estimates from payloads (README 3.14(e));
* the propagation theorem (README 4.15(b), with its general forms 4.15(b′) and 4.15(c′)): the
  packet estimates with a constant depending only on the gate constant, and `P(1/2)`, for every
  setup over a Galois field with a square root of `−1`.

Each of these lacks the carriers of PressureLawsAndTaggedPackets Layers 1 and 2 that its statement
mentions: setups of desks over a number field with their tickets, entropies and heights, worlds
and tags, batches with their excess, and the interfaces WAPI, the pressure laws, harvest, Gaussian
coupons, Gates and Engines, caps, `Coarse`, `Calibrated`, destruction and `Packets`. Neither
Mathlib nor Tau Ceti has them at the pins, and this file imports no roadmap's file. The working
calculus of README Layer 0 on which those statements are made (batches, wings and their lots,
kites and their regions) rests on the same carriers; only its programme on regions of pairs
(README 0.12) is free of them, and it is stated here.
-/

@[expose] public section

noncomputable section

open Real Filter

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII

/-! ## Layer 0: the working calculus of tagged batches -/

/-- A pair (README Conventions): a cost `x` and a deficit `d`. -/
structure Pair where
  /-- The cost. -/
  x : ℝ
  /-- The deficit. -/
  d : ℝ

/-- A region (README Conventions): to reals `u` (the parameter) and `w` (the width) a set of
pairs. -/
abbrev Region : Type := ℝ → ℝ → Set Pair

/-- README 0.12(a): `Exchange(k, g; h, l, h′, l′, t)`, an exchange that turns the pairs `h`
(high) and `l` (low) into `h′` and `l′`, moving the deficit `t ≥ 0` from the high pair to the low
one, at the cost `g(1 + t)` and the slack `k` in the deficits. -/
structure Exchange (k g : ℝ) (h l h' l' : Pair) (t : ℝ) : Prop where
  /-- The transfer is nonnegative. -/
  nonneg : 0 ≤ t
  /-- The total cost grows by at most `g(1 + t)`. -/
  cost : h'.x + l'.x ≤ h.x + l.x + g * (1 + t)
  /-- The new high deficit is at most the old low deficit plus `k`. -/
  copy : h'.d ≤ l.d + k
  /-- The high deficit falls by `t`, up to `k`. -/
  shift_high : h'.d ≤ h.d - t + k
  /-- The low deficit rises by at most `t + k`. -/
  shift_low : l'.d ≤ l.d + t + k

/-- README 0.12(a): the seed law at one width, `AtWidth(H, J, X, Θ)`, for the high sets `H u`,
`u ∈ [0, 1]`, and the low sets `J v`, `v ∈ [0, 2]`. -/
structure AtWidth (H J : ℝ → Set Pair) (X Θ : ℝ) : Prop where
  /-- Every high set lies in `{x ≥ 0, d ≥ −1}` and has a member of cost at most `0` and deficit
  at most a bound `D` common to all `u`. -/
  high : ∃ D : ℝ, ∀ u ∈ Set.Icc (0 : ℝ) 1,
    (∀ h ∈ H u, 0 ≤ h.x ∧ -1 ≤ h.d) ∧ ∃ h ∈ H u, h.x ≤ 0 ∧ h.d ≤ D
  /-- Every low set lies in `{x ≥ 0, d ≥ −1}` and has a member of cost at most `X` and deficit
  at most `Θ`. -/
  low : ∀ v ∈ Set.Icc (0 : ℝ) 2,
    (∀ l ∈ J v, 0 ≤ l.x ∧ -1 ≤ l.d) ∧ ∃ l ∈ J v, l.x ≤ X ∧ l.d ≤ Θ
  /-- For `u < v`, members of `H u` and `J v` exchange with cost `v − u` and slack
  `Θ log(8/(v − u))`. -/
  exchange : ∀ u ∈ Set.Icc (0 : ℝ) 1, ∀ v ∈ Set.Ioc u 2, ∀ h ∈ H u, ∀ l ∈ J v,
    ∃ h' ∈ H u, ∃ l' ∈ J v, ∃ t, Exchange (Θ * log (8 / (v - u))) (v - u) h l h' l' t

/-- README 0.12(a): the seed law `Seed(R, X, Θ)`: for all large widths `w`, the sets
`u ↦ R u w` are the high sets of a seed law at that width. -/
def Seed (R : Region) (X Θ : ℝ) : Prop :=
  ∀ᶠ w in atTop, ∃ J : ℝ → Set Pair, AtWidth (fun u => R u w) J X Θ

/-- README 0.12(a): `Reach(R, x, d)`: for arbitrarily large widths `w`, some `u ∈ [0, 1]` and
some pair of `R u w` have cost at most `x` and deficit at most `d`. -/
def Reach (R : Region) (x d : ℝ) : Prop :=
  ∃ᶠ w in atTop, ∃ u ∈ Set.Icc (0 : ℝ) 1, ∃ h ∈ R u w, h.x ≤ x ∧ h.d ≤ d

/-- README 0.12(a): the hard step `Hard(R, M, C, c)`: for every `g ≥ C` and all large widths,
every pair moves, at the same `u` and a larger width, to deficit at most `e^(−g)` at the added
cost `Cg⁴(max(0, d) + e^(−g) + 1/M) + c(g)`. -/
def Hard (R : Region) (M C : ℝ) (c : ℝ → ℝ) : Prop :=
  ∀ g : ℝ, C ≤ g → ∀ᶠ w in atTop, ∀ u ∈ Set.Icc (0 : ℝ) 1, ∀ h ∈ R u w,
    ∃ w', w ≤ w' ∧ ∃ h' ∈ R u w', h'.d ≤ exp (-g) ∧
      h'.x ≤ h.x + C * g ^ 4 * (max 0 h.d + exp (-g) + M⁻¹) + c g

/-- README 0.12(a): the soft step `Soft(R, p, C)` of relative bandwidth `p`: for every `g ≥ C`
and every `W`, for all large widths every pair `h` has, at the same `u` and widths at least `W`,
an updated pair `h′` and a clipped pair `h″` that split its deficit at a transfer `t`. -/
def Soft (R : Region) (p C : ℝ) : Prop :=
  ∀ g : ℝ, C ≤ g → ∀ W : ℝ, ∀ᶠ w in atTop, ∀ u ∈ Set.Icc (0 : ℝ) 1, ∀ h ∈ R u w,
    ∃ w', W ≤ w' ∧ ∃ h' ∈ R u w', ∃ w'', W ≤ w'' ∧ ∃ h'' ∈ R u w'', ∃ t : ℝ,
      0 ≤ t ∧ t ≤ h.d + exp (-g) ∧ h'.d ≤ h.d - t + exp (-g) ∧ h'.d ≤ C * g ∧
      h'.x ≤ h.x + exp (-g) * (1 + t) ∧ h''.d ≤ t + exp (-g) ∧ h''.x ≤ h.x + C * p * g

/-- README 0.12(b), the coarse clause: for every `C ≥ 1` there is `D ≥ 1` such that for all
large `t`, every `M ≥ e^(t/10)`, every region `R` and all `0 ≤ X ≤ Ct` and `1 ≤ Θ ≤ Ct`, the seed
law `Seed(R, X, Θ)` and the hard step with charge `g ↦ C(t + g)` give `Reach(R, Dt, e^(−10t))`.
OAI26lib proves it with `D = 122C + 406C⁶` (`Sharp/LP/Coarse.lean`, `main`). -/
theorem exists_reach_coarse {C : ℝ} (hC : 1 ≤ C) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ᶠ t : ℝ in atTop, ∀ M : ℝ, exp (t / 10) ≤ M →
      ∀ (R : Region) (X Θ : ℝ), 0 ≤ X → X ≤ C * t → 1 ≤ Θ → Θ ≤ C * t →
        Seed R X Θ → Hard R M C (fun g => C * (t + g)) →
          Reach R (D * t) (exp (-10 * t)) := by
  sorry

/-- README 0.12(b), the sharp clause: for every `C ≥ 1` there is `D ≥ 1` such that for all
`M ≥ 1`, `0 < p ≤ 1`, every region `R`, `X ≥ 0` and `Θ ≥ 1`, the seed law `Seed(R, X, Θ)`, the
hard step with no charge and the soft step of bandwidth `p` give, for every `g ≥ 1`,
`Reach(R, X + D(p log(3/p) + g⁶/M), e^(−g))`. OAI26lib proves it (`Sharp/LP/Solution.lean`,
`solution`). -/
theorem exists_reach_sharp {C : ℝ} (hC : 1 ≤ C) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ M p : ℝ, 1 ≤ M → 0 < p → p ≤ 1 →
      ∀ (R : Region) (X Θ : ℝ), 0 ≤ X → 1 ≤ Θ →
        Seed R X Θ → Hard R M C (fun _ => 0) → Soft R p C →
          ∀ g : ℝ, 1 ≤ g → Reach R (X + D * (p * log (3 / p) + g ^ 6 / M)) (exp (-g)) := by
  sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXII
