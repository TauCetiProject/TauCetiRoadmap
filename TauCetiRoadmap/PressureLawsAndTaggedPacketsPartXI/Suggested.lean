module

import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Pressure laws and tagged packets, part XI: target signatures

**This file is not the roadmap.** The definitive document is `README.md`; this file states the
roadmap's headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the few definitions they need.

Stated here:

* Layer 4, §4.12(b): the programme theorem for the scalarised two-objective programme, in its
  coarse clause (`programme_coarse`) and its sharp clause (`programme_sharp`). A region assigns
  to a parameter `u` and a width `w` a set of cost–deficit pairs; a seed law (`Seed`, built from
  `AtWidth` and `Exchange`), a hard step (`Hard`) and, for the sharp clause, a soft step (`Soft`)
  give pairs of small deficit at bounded cost at arbitrarily large widths (`Reach`).

Not statable at the pins (each lacks the carriers of PressureLawsAndTaggedPackets: contexts,
flows and the flow laws of its §§1.7–1.8, setups, desks, tickets and tags of its §1.9, batches
and excess of its §1.10, and the classes of its Layer 2, none of which is in Mathlib or Tau Ceti
at the pins):

* the swap balance (§3.8(c)): under the pressure laws, a swap of a desk `x` with injective signal
  `X` into a rig `(y, Y)` has `combine(x, X, y, Y) + income + Σ_i e(S_i) = e_x + e_y` and
  `r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket)`, where `r` is the price of its reveal, `ρ`
  the rate of the rig's refundable mail and `r(S_i)` the prices of its shots `S_i`; it lacks desks,
  merges, reveals, cold costs and the refundable mail of §§1.2 and 2.5–2.6, all built on those
  carriers;
* the descent of widths (§4.11(b)): under the pressure laws, the world and tag rules and Harvest,
  for `K` Galois, a batch tagged on `(κ, b, m)` in the cube of width `w` gives one in the cube of
  width `v ≤ w` (with `4 r_K ≤ e^v`), of no larger excess and per-lane entropy lower by at most
  `n_K (w − v + 4 r_K e^(−v) + 3 e^(v−w))`; it lacks batches, tags and the tiling radius `r_K`;
* the seed law (§5.14(e)): under the pressure laws, the world and tag rules, Gaussian coupons,
  Harvest and Destruction, for `K` Galois and a seed gate with constant `D ≥ 1`, the region of a
  kite satisfies `Seed` at cost `starting(K)` and lag `lag(K, D)`; the conclusion is a `Seed` of this
  file, but the region of a kite is a set of costs and deficits of flying batches, and it lacks
  batches, wings, the seed gate, Gaussian coupons and Destruction.
-/

noncomputable section

open Real Filter

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI

/-! ## Layer 4: the descent of widths and the scalarised two-objective programme -/

/-- A pair of the programme (§4.12): a cost `x` and a deficit `d`. -/
structure Pair where
  /-- The cost. -/
  x : ℝ
  /-- The deficit. -/
  d : ℝ

/-- A region (§4.12): to a parameter `u` and a width `w` it assigns a set `R u w` of pairs. -/
abbrev Region := ℝ → ℝ → Set Pair

/-- `Exchange k φ h l h' l' t` (§4.12(a)): from a high pair `h` and a low pair `l`, the pairs
`h'` and `l'` are reached with transfer `t ≥ 0`, total cost raised by at most `φ (1 + t)`, the new
high deficit at most the old low deficit plus `k` and at most the old high deficit minus `t` plus
`k`, and the new low deficit at most the old one plus `t` plus `k`. -/
def Exchange (k φ : ℝ) (h l h' l' : Pair) (t : ℝ) : Prop :=
  0 ≤ t ∧ h'.x + l'.x ≤ h.x + l.x + φ * (1 + t) ∧ h'.d ≤ l.d + k ∧ h'.d ≤ h.d - t + k ∧
    l'.d ≤ l.d + t + k

/-- `AtWidth H J X Θ` (§4.12(a)), the seed law at one width, for families `H u` (high) and `J v`
(low) of sets of pairs: (high) for some `D`, every `u ∈ [0, 1]` has all pairs of `H u` with cost
`≥ 0` and deficit `≥ −1`, and one with cost `≤ 0` and deficit `≤ D`; (low) every `v ∈ [0, 2]` has
all pairs of `J v` with cost `≥ 0` and deficit `≥ −1`, and one with cost `≤ X` and deficit `≤ Θ`;
(exchange) for `u ∈ [0, 1]`, `v ∈ (u, 2]`, `h ∈ H u` and `l ∈ J v` there are `h' ∈ H u`,
`l' ∈ J v` and `t` with `Exchange (Θ log (8 / (v − u))) (v − u) h l h' l' t`. -/
def AtWidth (H J : ℝ → Set Pair) (X Θ : ℝ) : Prop :=
  (∃ D : ℝ, ∀ u ∈ Set.Icc (0 : ℝ) 1,
      (∀ h ∈ H u, 0 ≤ h.x ∧ -1 ≤ h.d) ∧ ∃ h ∈ H u, h.x ≤ 0 ∧ h.d ≤ D) ∧
  (∀ v ∈ Set.Icc (0 : ℝ) 2,
      (∀ l ∈ J v, 0 ≤ l.x ∧ -1 ≤ l.d) ∧ ∃ l ∈ J v, l.x ≤ X ∧ l.d ≤ Θ) ∧
  (∀ u ∈ Set.Icc (0 : ℝ) 1, ∀ v ∈ Set.Ioc u 2, ∀ h ∈ H u, ∀ l ∈ J v,
      ∃ h' ∈ H u, ∃ l' ∈ J v, ∃ t : ℝ, Exchange (Θ * log (8 / (v - u))) (v - u) h l h' l' t)

/-- `Seed R X Θ` (§4.12(a)): for all large widths `w` some family `J` of sets of pairs makes
`AtWidth (fun u => R u w) J X Θ` hold. -/
def Seed (R : Region) (X Θ : ℝ) : Prop :=
  ∀ᶠ w in atTop, ∃ J : ℝ → Set Pair, AtWidth (fun u => R u w) J X Θ

/-- `Reach R x d` (§4.12(a)): for arbitrarily large widths `w`, some `u ∈ [0, 1]` and some pair
of `R u w` have cost `≤ x` and deficit `≤ d`. -/
def Reach (R : Region) (x d : ℝ) : Prop :=
  ∃ᶠ w in atTop, ∃ u ∈ Set.Icc (0 : ℝ) 1, ∃ h ∈ R u w, h.x ≤ x ∧ h.d ≤ d

/-- `Hard R M C c` (§4.12(a)), the hard step with order scale `M` and extra charge `c`: for every
`g ≥ C`, for all large widths `w`, every `u ∈ [0, 1]` and every pair `h ∈ R u w` have a width
`w' ≥ w` and a pair `h' ∈ R u w'` of deficit `≤ e^(−g)` and cost
`≤ h.x + C g⁴ (max(0, h.d) + e^(−g) + 1/M) + c g`. -/
def Hard (R : Region) (M C : ℝ) (c : ℝ → ℝ) : Prop :=
  ∀ g : ℝ, C ≤ g → ∀ᶠ w in atTop, ∀ u ∈ Set.Icc (0 : ℝ) 1, ∀ h ∈ R u w,
    ∃ w', w ≤ w' ∧ ∃ h' ∈ R u w',
      h'.d ≤ exp (-g) ∧ h'.x ≤ h.x + C * g ^ 4 * (max 0 h.d + exp (-g) + M⁻¹) + c g

/-- `Soft R p C` (§4.12(a)), the soft step with relative bandwidth `p`: for every `g ≥ C` and every
`W`, for all large widths `w`, every `u ∈ [0, 1]` and every `h ∈ R u w` have widths `w', w'' ≥ W`,
pairs `h' ∈ R u w'` (updated) and `h'' ∈ R u w''` (clipped) and `t` with
`0 ≤ t ≤ h.d + e^(−g)`, `h'.d ≤ h.d − t + e^(−g)`, `h'.d ≤ C g`, `h'.x ≤ h.x + e^(−g)(1 + t)`,
`h''.d ≤ t + e^(−g)` and `h''.x ≤ h.x + C p g`. -/
def Soft (R : Region) (p C : ℝ) : Prop :=
  ∀ g : ℝ, C ≤ g → ∀ W : ℝ, ∀ᶠ w in atTop, ∀ u ∈ Set.Icc (0 : ℝ) 1, ∀ h ∈ R u w,
    ∃ w', W ≤ w' ∧ ∃ h' ∈ R u w', ∃ w'', W ≤ w'' ∧ ∃ h'' ∈ R u w'', ∃ t : ℝ,
      0 ≤ t ∧ t ≤ h.d + exp (-g) ∧ h'.d ≤ h.d - t + exp (-g) ∧ h'.d ≤ C * g ∧
      h'.x ≤ h.x + exp (-g) * (1 + t) ∧ h''.d ≤ t + exp (-g) ∧ h''.x ≤ h.x + C * p * g

/-- The programme theorem, coarse clause (§4.12(b)): for every `C ≥ 1` there is `D ≥ 1` such that
for all large `t`, every `M ≥ e^(t/10)`, every region `R` and all `X`, `Θ` with `0 ≤ X ≤ C t` and
`1 ≤ Θ ≤ C t`, the seed law `Seed R X Θ` and the hard step `Hard R M C (g ↦ C (t + g))` give
`Reach R (D t) (e^(−10 t))`. (OAI26lib, `RankCircuits/Sharp/LP.lean`, the coarse field of
`Solution`, proved in `RankCircuits/Sharp/LP/Coarse.lean` with `D = 122 C + 406 C⁶`.) -/
theorem programme_coarse (C : ℝ) (hC : 1 ≤ C) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ᶠ t : ℝ in atTop, ∀ M : ℝ, exp (t / 10) ≤ M →
      ∀ (R : Region) (X Θ : ℝ), 0 ≤ X → X ≤ C * t → 1 ≤ Θ → Θ ≤ C * t →
        Seed R X Θ → Hard R M C (fun g => C * (t + g)) →
          Reach R (D * t) (exp (-10 * t)) := by
  sorry

/-- The programme theorem, sharp clause (§4.12(b)): for every `C ≥ 1` there is `D ≥ 1` such that
for `M ≥ 1`, `0 < p ≤ 1`, every region `R`, `X ≥ 0` and `Θ ≥ 1`, the seed law `Seed R X Θ`, the
hard step `Hard R M C 0` and the soft step `Soft R p C` give, for every `g ≥ 1`,
`Reach R (X + D (p log(3/p) + g⁶/M)) (e^(−g))`. (OAI26lib, `RankCircuits/Sharp/LP/Solution.lean`,
`solution`.) -/
theorem programme_sharp (C : ℝ) (hC : 1 ≤ C) :
    ∃ D : ℝ, 1 ≤ D ∧ ∀ (M p : ℝ), 1 ≤ M → 0 < p → p ≤ 1 →
      ∀ (R : Region) (X Θ : ℝ), 0 ≤ X → 1 ≤ Θ →
        Seed R X Θ → Hard R M C (fun _ => 0) → Soft R p C →
          ∀ g : ℝ, 1 ≤ g → Reach R (X + D * (p * log (3 / p) + g ^ 6 / M)) (exp (-g)) := by
  sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI
