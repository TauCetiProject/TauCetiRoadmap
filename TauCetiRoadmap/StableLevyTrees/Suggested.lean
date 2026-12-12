import Mathlib
import TauCetiRoadmap.ContinuumRandomTrees.Suggested
import TauCetiRoadmap.FractalGeometry.Suggested
import TauCetiRoadmap.SpectrallyPositiveLevyProcesses.Suggested
import TauCetiRoadmap.StableSupremumLadder.Suggested
import TauCetiRoadmap.StableHeightProcess.Suggested

/-!
# Stable Lévy trees and conditioned Bienaymé–Galton–Watson trees: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need, which have real bodies. It is read as suggested forms, never as an
exhaustive checklist: the README's route steps and most of its Checks are not restated.

**Conventions** are the README's: `1 < α < 2`, `Q` the stable law of `coord` on `Cadlag ℝ`, `N` its
excursion measure (local time `−I`), `N^{(a)}` its lifetime disintegration, `e = N^{(1)}`; the
local time `L` at the supremum is StableSupremumLadder's; the height process `H`, the excursion
heights `h` (under `N`) and `hexc` (under `e`) and the level local times `Λ` are
StableHeightProcess's; grafted subtrees are coded in `ℝ × C(ℝ≥0, ℝ)`, whose Borel σ-algebra has
measurable singletons; admissible sizes `n = d i + 1`, `d = offspringSpan ν`.

**Imports of other roadmaps.** The pinned Tau Ceti provides `Cadlag`, `IsLevyProcess` and
`IsPoissonRandomMeasure`, but not the stable process and its excursions, the local time at the
supremum, the height process, the coded trees or the dimension tools these statements need; they are
stated in other roadmaps' prototypes, and restating them would duplicate those definitions. So five
`Suggested.lean` files are imported and nothing of theirs is redeclared: StableSupremumLadder, StableHeightProcess
and SpectrallyPositiveLevyProcesses (with SkorokhodSpace, LevyProcesses and
SpatialPointProcessFoundations), ContinuumRandomTrees (with BienaymeGaltonWatsonTrees,
PopulationDynamics and GromovHausdorffProkhorov) and FractalGeometry.

Proved declarations, all checks: `ae_isRealTree_stableTree` and
`codedTreeClass_unitTime_excursionHeightAt` (derived from ContinuumRandomTrees 2.2 and 2.4 and
StableHeightProcess 2.4), `forestWalk_eq_sum`, `paddedForestContour_example` and
`PlaneForest.contour_example`. Every other theorem is a target.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Topology
open scoped NNReal ENNReal BoundedContinuousFunction unitInterval

namespace TauCetiRoadmap.StableLevyTrees

open TauCetiRoadmap.SkorokhodSpace TauCetiRoadmap.SkorokhodSpace.OptimalTransport
open TauCetiRoadmap.SpectrallyPositiveLevyProcesses TauCetiRoadmap.StableSupremumLadder
open TauCetiRoadmap.StableHeightProcess
open TauCetiRoadmap.PopulationDynamics TauCetiRoadmap.BienaymeGaltonWatsonTrees
open TauCetiRoadmap.GromovHausdorffProkhorov TauCetiRoadmap.ContinuumRandomTrees

/-! ## Layer 1: the stable tree and its dimension -/

/-- 1.1 The restriction to `[0, 1]` of a path of `C(ℝ≥0, ℝ)`, as a coding function. -/
def toUnit (g : C(ℝ≥0, ℝ)) : C(I, ℝ) :=
  g.comp ⟨fun s : I ↦ ⟨(s : ℝ), s.2.1⟩, continuous_induced_dom.subtype_mk _⟩

/-- 1.1 **The stable tree** of the normalized excursion `ω`: the rooted measured class of the
tree `T_{H^exc(ω)}` coded by its height (ContinuumRandomTrees 2.1). -/
def stableTreeClass (hexc : Cadlag ℝ → C(ℝ≥0, ℝ)) (ω : Cadlag ℝ) : RootedGHPSpace :=
  codedTreeClass (toUnit (hexc ω))

/-- 1.1 A check, derived from ContinuumRandomTrees 2.2 and StableHeightProcess 2.4, not a target:
almost surely `T_α` is a real tree in which the point coded by `s` is at distance `H^exc_s` from
the root. -/
theorem ae_isRealTree_stableTree {α : ℝ} (hα : α ∈ Ioo 1 2) {Q N e : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (he : IsNormalizedExcursionLaw α N e) {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)}
    (hhexc : IsExcursionHeight e hexc) :
    ∀ᵐ ω ∂e, IsRealTree (CodedTree (toUnit (hexc ω))) ∧ ∀ s : I,
      dist (CodedTree.root (toUnit (hexc ω))) (CodedTree.proj (toUnit (hexc ω)) s) =
        toUnit (hexc ω) s := by
  filter_upwards [hhexc.ae_shape hα hQ hN he] with ω hω
  obtain ⟨h0, hpos, h1, -⟩ := hω
  have hg0 : toUnit (hexc ω) 0 = 0 := h0
  have hg1 : toUnit (hexc ω) 1 = 0 := h1 1 le_rfl
  have hnn : ∀ s : I, 0 ≤ toUnit (hexc ω) s := by
    intro s
    rcases eq_or_lt_of_le s.2.1 with hs | hs
    · have : s = 0 := Subtype.ext hs.symm
      rw [this, hg0]
    rcases eq_or_lt_of_le s.2.2 with hs' | hs'
    · have : s = 1 := Subtype.ext hs'
      rw [this, hg1]
    exact (hpos ⟨s, s.2.1⟩ hs hs').le
  exact ⟨isRealTree_codedTree hg0 hg1 hnn, dist_root_codedTreeProj hg0 hnn⟩

/-- 1.1 The time-normalized coding `s ↦ g(a s)` on `[0, 1]` of a height of lifetime `a`. -/
def unitTime (a : ℝ) (g : C(ℝ≥0, ℝ)) : C(I, ℝ) :=
  g.comp ⟨fun s : I ↦ Real.toNNReal (a * (s : ℝ)),
    continuous_real_toNNReal.comp (continuous_const.mul continuous_induced_dom)⟩

/-- 1.1 A check, derived from ContinuumRandomTrees 2.4 (`codedTreeClass_smul`): at every lifetime
`a > 0` and every path, the tree coded by `h_a ω` (StableHeightProcess's `excursionHeightAt`),
time-normalized, is the stable tree of `scale α a⁻¹ ω` with distances multiplied by
`a^{1−1/α}`. -/
theorem codedTreeClass_unitTime_excursionHeightAt {α a : ℝ} (ha : 0 < a)
    (hexc : Cadlag ℝ → C(ℝ≥0, ℝ)) (ω : Cadlag ℝ) :
    codedTreeClass (unitTime a (excursionHeightAt α hexc a ω)) =
      (stableTreeClass hexc (scale α a⁻¹ ω)).scale (a ^ (1 - 1 / α)) := by
  have key : unitTime a (excursionHeightAt α hexc a ω) =
      a ^ (1 - 1 / α) • toUnit (hexc (scale α a⁻¹ ω)) := by
    ext s
    have hs : (0 : ℝ) ≤ s := s.2.1
    change a ^ (1 - 1 / α) * hexc (scale α a⁻¹ ω)
        (Real.toNNReal (((Real.toNNReal (a * (s : ℝ)) : ℝ≥0) : ℝ) / a)) =
      a ^ (1 - 1 / α) * hexc (scale α a⁻¹ ω) ⟨(s : ℝ), hs⟩
    rw [Real.coe_toNNReal _ (mul_nonneg ha.le hs), mul_div_cancel_left₀ _ ha.ne',
      Real.toNNReal_of_nonneg hs]
    rfl
  rw [key, codedTreeClass_smul (Real.rpow_nonneg ha.le _)]
  rfl

/-- 1.2 The coding on `[0, 1]` of the tree of an excursion: `s ↦ h ω (ζ s)`. -/
def excursionCoding (h : Cadlag ℝ → C(ℝ≥0, ℝ)) (ω : Cadlag ℝ) : C(I, ℝ) :=
  unitTime (lifetime ω).toReal (h ω)

/-- 1.2 `L` is a family of level occupation measures of `g` with total mass `c`, on the time
side: `L a` is carried by the level set `{g = a}`, is measurable in `a`, and `c · Leb = ∫ L a da`
(DLG, (1.25); DLG05, (29): `m = ∫ ℓ^a da`, with `ℓ^a` the image of `L a`). -/
def IsLevelOccupation (g : C(I, ℝ)) (c : ℝ≥0∞) (L : ℝ → Measure I) : Prop :=
  (∀ a : ℝ, L a {s | g s ≠ a} = 0) ∧ ∀ A : Set I, MeasurableSet A →
    Measurable (fun a ↦ L a A) ∧ c * volume A = ∫⁻ a, L a A

/-- 1.2 **Uniqueness at almost every level**: two families of level occupation measures of `g`
with the same finite total mass agree at almost every level. -/
theorem IsLevelOccupation.ae_eq {g : C(I, ℝ)} {c : ℝ≥0∞} (hc : c ≠ ⊤) {L L' : ℝ → Measure I}
    (hL : IsLevelOccupation g c L) (hL' : IsLevelOccupation g c L') :
    ∀ᵐ a ∂(volume : Measure ℝ), L a = L' a := by
  sorry

/-- 1.2 The transport to `[0, 1]` of level local times on time (StableHeightProcess 3.2), by
`s ↦ s/ζ`. -/
def unitLevelMeasure (Λ : Cadlag ℝ → ℝ → Measure ℝ≥0) (ω : Cadlag ℝ) (a : ℝ) : Measure I :=
  (Λ ω a).map fun s : ℝ≥0 ↦
    (Set.projIcc (0 : ℝ) 1 zero_le_one ((s : ℝ) / (lifetime ω).toReal) : I)

/-- 1.3 The height `inf_{[s ∧ u, s ∨ u]} g` of the branch point of `p(s)` and `p(u)`. -/
def branchHeight (g : C(ℝ≥0, ℝ)) (s u : ℝ≥0) : ℝ :=
  ⨅ r : Icc (min s u) (max s u), g r.1

/-- 1.3 The running minimum `inf_{[0, t]} k` of a path. -/
def runMin (k : ℝ≥0 → ℝ) (t : ℝ≥0) : ℝ :=
  ⨅ r : Iic t, k r.1

/-- 1.3 `(a, b)` is an excursion interval of `k` above its running minimum. -/
def IsExcursionInterval (k : ℝ≥0 → ℝ) (a b : ℝ≥0) : Prop :=
  a < b ∧ k a = runMin k a ∧ k b = runMin k b ∧ ∀ u : ℝ≥0, a < u → u < b → runMin k u < k u

open Classical in
/-- 1.3 The excursion `v ↦ k((a + v) ∧ b) − k(a)` of `k` above its running minimum on `(a, b)`,
as a continuous path; the junk value `0` when it is not continuous (never for a continuous `k`). -/
def excursionAbove (k : ℝ≥0 → ℝ) (a b : ℝ≥0) : C(ℝ≥0, ℝ) :=
  if hk : Continuous fun v : ℝ≥0 ↦ k (min (a + v) b) - k a then
    ⟨fun v ↦ k (min (a + v) b) - k a, hk⟩
  else 0

/-- 1.3 DLG05's point measure `P^k` (p. 28) on `ℝ × C(ℝ≥0, ℝ)`:
`∑ δ_{(k(a), excursionAbove k a b)}` over the excursion intervals `(a, b)` of `k` above its
running minimum. -/
def graftPointMeasure (k : ℝ≥0 → ℝ) : Measure (ℝ × C(ℝ≥0, ℝ)) :=
  Measure.sum fun i : {p : ℝ≥0 × ℝ≥0 // IsExcursionInterval k p.1 p.2} ↦
    Measure.dirac (k i.1.1, excursionAbove k i.1.1 i.1.2)

/-- 1.3 The subtrees grafted on the ancestral line of `p(s)`, as codings at their heights:
`P^{g(s − ·)} + P^{g(s + ·)}` (DLG05, (31)). -/
def markedGrafts (g : C(ℝ≥0, ℝ)) (s : ℝ≥0) : Measure (ℝ × C(ℝ≥0, ℝ)) :=
  graftPointMeasure (fun r ↦ g (s - r)) + graftPointMeasure (fun r ↦ g (s + r))

/-- 1.3 **The grafted subtrees are the excursions of the two marked paths** (DLG05, (31)), in the
measured form the ball estimates use: the image of Lebesgue measure on `[0, ζ]` under
`u ↦ (branch height, height above the branch point)` is the part carried by the ancestral line plus,
for each graft `(t, k)`, the image of Lebesgue measure on `{k > 0}` under `v ↦ (t, k v)`. The
singletons of `ℝ × C(ℝ≥0, ℝ)` are measurable, so each atom contributes its integrand. -/
theorem lintegral_branchHeight_eq {g : C(ℝ≥0, ℝ)} {ζ s : ℝ≥0} (hg0 : g 0 = 0)
    (hnn : ∀ u : ℝ≥0, 0 ≤ g u) (hζ : ∀ u : ℝ≥0, ζ ≤ u → g u = 0) (hs : s ≤ ζ)
    {G : ℝ × ℝ → ℝ≥0∞} (hG : Measurable G) :
    ∫⁻ u in Ioo 0 (ζ : ℝ), G (branchHeight g s u.toNNReal,
        g u.toNNReal - branchHeight g s u.toNNReal) =
      (∫⁻ u in {u : ℝ | u ∈ Ioo 0 (ζ : ℝ) ∧ g u.toNNReal = branchHeight g s u.toNNReal},
          G (g u.toNNReal, 0)) +
        ∫⁻ p : ℝ × C(ℝ≥0, ℝ),
          (∫⁻ v in {v : ℝ | 0 ≤ v ∧ 0 < p.2 v.toNNReal}, G (p.1, p.2 v.toNNReal) ∂volume)
          ∂(markedGrafts g s) := by
  sorry

/-- 1.5 The raw mass `m(B̄(p(s), r)) = ζ · Leb {u ∈ [0, 1] | d(s, u) ≤ r}` of a closed ball in the
tree of the excursion `ω` (raw mass: the image of Lebesgue measure on `[0, ζ]`). -/
def ballMass (h : Cadlag ℝ → C(ℝ≥0, ℝ)) (ω : Cadlag ℝ) (s : I) (r : ℝ) : ℝ :=
  (lifetime ω).toReal * (volume {u : I | codingDist (excursionCoding h ω) s u ≤ r}).toReal

/-- 1.5 The root-ball exponent `v_r(λ) = N(1 − exp(−λ m(B̄(ρ, r))))` (DLG06, p. 15). -/
def rootBallExponent (N : Measure (Cadlag ℝ)) (h : Cadlag ℝ → C(ℝ≥0, ℝ)) (lam r : ℝ) : ℝ :=
  (∫⁻ ω, ENNReal.ofReal (1 - Real.exp (-(lam * ballMass h ω 0 r))) ∂N).toReal

section ExcursionTree

/-! The tree of the excursion under `N`: the targets of §§1.2–1.5. -/

variable {α : ℝ} {Q N : Measure (Cadlag ℝ)} {h : Cadlag ℝ → C(ℝ≥0, ℝ)}
  (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
  (hh : IsExcursionHeight N h) (hhm : Measurable h)
include hα hQ hN hh hhm

/-- 1.2 **Level occupation measures** on `[0, 1]`: the transport of StableHeightProcess's level
local times under `N` (StableHeightProcess 3.3), finite at every level and jointly measurable in
the excursion and the level. -/
theorem exists_isLevelOccupation :
    ∃ Λ : Cadlag ℝ → ℝ → Measure ℝ≥0,
      (∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ) ∧
      (∀ᵐ ω ∂N, ∀ a : ℝ, Λ ω a univ ≠ ⊤) ∧
      (∀ A : Set I, MeasurableSet A →
        Measurable fun p : Cadlag ℝ × ℝ ↦ unitLevelMeasure Λ p.1 p.2 A) ∧
      ∀ᵐ ω ∂N, IsLevelOccupation (excursionCoding h ω) (lifetime ω) (unitLevelMeasure Λ ω) := by
  sorry

/-- 1.3 **Zero spine mass**: under `N(dω) Λ^a_ω(ds)`, the times coding the ancestral line of
`p(s)` have Lebesgue measure `0`. -/
theorem lintegral_volume_spine_eq_zero {Λ : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hΛ : ∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ)
    {a : ℝ} (ha : 0 < a) :
    ∫⁻ ω, ∫⁻ s, volume {u : ℝ | u ∈ Ioo 0 (lifetime ω).toReal ∧
        h ω u.toNNReal = branchHeight (h ω) s u.toNNReal} ∂(Λ ω a) ∂N = 0 := by
  sorry

/-- 1.4 **The Poisson law of the grafts of a killed height** (DLG, proof of Lemma 4.2.4): for a
finite `μ` carried by `[0, A]` and charging every open subinterval of `[0, A]` (`A = 0` allows
`μ = c δ_0`, and `μ = 0`), the grafts of the height `H^μ` started from `μ` and killed when `μ` is
used up (StableHeightProcess 3.4) are, `Q`-almost surely, a Borel Poisson random measure of
intensity `μ(dt) ⊗ (law of h under N)`. -/
theorem exists_isPoissonRandomMeasure_graftPointMeasure_killedHeight
    {H : Cadlag ℝ → C(ℝ≥0, ℝ)} (hH : IsHeightProcess Q H) (hHm : Measurable H) {μ : Measure ℝ}
    [IsFiniteMeasure μ] {A : ℝ} (hμ : μ (Icc 0 A)ᶜ = 0)
    (hμA : ∀ c d : ℝ, 0 ≤ c → c < d → d ≤ A → 0 < μ (Ioo c d)) :
    ∃ P : Cadlag ℝ → Measure (ℝ × C(ℝ≥0, ℝ)),
      (∀ᵐ x ∂Q, P x = graftPointMeasure (killedHeight H μ x)) ∧
        SpatialPointProcessFoundations.IsPoissonRandomMeasure Q P (μ.prod (N.map h)) := by
  sorry

/-- 1.4 **The Laplace functional of the grafts along an ancestral line**, averaged over the marks
(DLG05, Theorem 4.5; DLG06, Theorem 4.2): with `exp(−∞) = 0`, for `a > 0` and `Φ` Borel on
`ℝ × C(ℝ≥0, ℝ)`,
`N(∫ Λ^a(ds) exp(−⟨M_s, Φ⟩)) = exp(−α ∫_0^a (N(1 − exp(−Φ(t, h))))^{α−1} dt)`. -/
theorem lintegral_expNeg_markedGrafts {Λ : Cadlag ℝ → ℝ → Measure ℝ≥0}
    (hΛ : ∀ δ : ℝ, 0 < δ → IsLevelLocalTime (N.restrict {ω | ENNReal.ofReal δ < lifetime ω}) h Λ)
    {a : ℝ} (ha : 0 < a) {Φ : ℝ × C(ℝ≥0, ℝ) → ℝ≥0∞} (hΦ : Measurable Φ) :
    ∫⁻ ω, ∫⁻ s, (SpatialPointProcessFoundations.expNeg (∫⁻ p, Φ p ∂markedGrafts (h ω) s) : ℝ≥0∞)
        ∂(Λ ω a) ∂N =
      (SpatialPointProcessFoundations.expNeg (∫⁻ t in Icc 0 a, ENNReal.ofReal α *
        (∫⁻ ω, 1 - (SpatialPointProcessFoundations.expNeg (Φ (t, h ω)) : ℝ≥0∞) ∂N) ^ (α - 1))
        : ℝ≥0∞) := by
  sorry

/-- 1.5 **The root-ball equation** (DLG06, (21)): `v_r(λ) + ∫_0^r v_s(λ)^α ds = λ r`. -/
theorem rootBallExponent_add_integral {lam r : ℝ} (hlam : 0 < lam) (hr : 0 ≤ r) :
    rootBallExponent N h lam r + (∫ s in (0 : ℝ)..r, rootBallExponent N h lam s ^ α) =
      lam * r := by
  sorry

/-- 1.5 **The pointed Laplace formula** (DLG06, (23)–(24)): for almost every level `a` and
`0 < ε ≤ a`, under `N(dω) L^a_ω(ds)`, `∫ exp(−λ m(B̄(p(s), ε))) = exp(−α ∫_0^ε v_r(λ)^{α−1} dr)`. -/
theorem lintegral_exp_ballMass {L : Cadlag ℝ → ℝ → Measure I}
    (hLm : ∀ A : Set I, MeasurableSet A → Measurable fun p : Cadlag ℝ × ℝ ↦ L p.1 p.2 A)
    (hL : ∀ᵐ ω ∂N, IsLevelOccupation (excursionCoding h ω) (lifetime ω) (L ω)) :
    ∀ᵐ a ∂(volume.restrict (Ioi (0 : ℝ))), ∀ ε lam : ℝ, 0 < ε → ε ≤ a → 0 ≤ lam →
      ∫⁻ ω, ∫⁻ s, ENNReal.ofReal (Real.exp (-(lam * ballMass h ω s ε))) ∂(L ω a) ∂N =
        ENNReal.ofReal
          (Real.exp (-(α * ∫ r in (0 : ℝ)..ε, rootBallExponent N h lam r ^ (α - 1)))) := by
  sorry

/-- 1.5 **The closed-ball tail** (DLG06, (25)–(27)): under `N(dω) L^a_ω(ds)`, for almost every
level `a` and `0 < r ≤ a`, `r^{−α/(α−1)} m(B̄(p(s), r))` exceeds `y` with measure at most
`C y^{−(α−1)}`. -/
theorem exists_ballMass_tail_le {L : Cadlag ℝ → ℝ → Measure I}
    (hLm : ∀ A : Set I, MeasurableSet A → Measurable fun p : Cadlag ℝ × ℝ ↦ L p.1 p.2 A)
    (hL : ∀ᵐ ω ∂N, IsLevelOccupation (excursionCoding h ω) (lifetime ω) (L ω)) :
    ∃ C : ℝ, ∀ᵐ a ∂(volume.restrict (Ioi (0 : ℝ))), ∀ r y : ℝ, 0 < r → r ≤ a → 0 < y →
      ∫⁻ ω, L ω a {s | y * r ^ (α / (α - 1)) ≤ ballMass h ω s r} ∂N ≤
        ENNReal.ofReal (C * y ^ (1 - α)) := by
  sorry

end ExcursionTree

/-- 1.6 **Mass of small balls**: almost surely, for every `s < α/(α − 1)` and mass-almost every
point `y`, `mass (closedBall y r) ≤ C r^s` for all small `r`. -/
theorem ae_mass_closedBall_le {α : ℝ} (hα : α ∈ Ioo 1 2) {Q N e : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (he : IsNormalizedExcursionLaw α N e) {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)}
    (hhexc : IsExcursionHeight e hexc) :
    ∀ᵐ ω ∂e, ∀ s : ℝ, s < α / (α - 1) →
      ∀ᵐ y ∂(CodedTree.mass (toUnit (hexc ω)) : Measure (CodedTree (toUnit (hexc ω)))),
        ∃ C r₀ : ℝ, 0 < r₀ ∧ ∀ r : ℝ, 0 < r → r ≤ r₀ →
          (CodedTree.mass (toUnit (hexc ω)) : Measure (CodedTree (toUnit (hexc ω))))
            (Metric.closedBall y r) ≤ ENNReal.ofReal (C * r ^ s) := by
  sorry

/-- 1.7 **The dimension of the stable tree**: almost surely its Hausdorff dimension and its lower
and upper box-counting dimensions equal `α/(α − 1)`. -/
theorem ae_dimH_stableTree {α : ℝ} (hα : α ∈ Ioo 1 2) {Q N e : Measure (Cadlag ℝ)}
    (hQ : IsStableSpectrallyPositive α coord Q) (hN : IsExcursionMeasure Q N)
    (he : IsNormalizedExcursionLaw α N e) {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)}
    (hhexc : IsExcursionHeight e hexc) :
    ∀ᵐ ω ∂e, dimH (univ : Set (CodedTree (toUnit (hexc ω)))) = ENNReal.ofReal (α / (α - 1)) ∧
      FractalGeometry.lowerBoxDim (univ : Set (CodedTree (toUnit (hexc ω)))) =
        ENNReal.ofReal (α / (α - 1)) ∧
      FractalGeometry.upperBoxDim (univ : Set (CodedTree (toUnit (hexc ω)))) =
        ENNReal.ofReal (α / (α - 1)) := by
  sorry

/-! ## Layer 2: the forest invariance principle -/

/-- 2.1 The Łukasiewicz walk of an offspring sequence: BienaymeGaltonWatsonTrees'
`lukasiewiczPath` of its first `k` letters, at `k`. -/
def forestWalk (x : ℕ → ℕ) (k : ℕ) : ℤ :=
  lukasiewiczPath ((List.range k).map x) k

/-- 2.1 Check (proved): `forestWalk x k = Σ_{i<k} (x_i − 1)`. -/
theorem forestWalk_eq_sum (x : ℕ → ℕ) (k : ℕ) :
    forestWalk x k = ∑ i ∈ Finset.range k, ((x i : ℤ) - 1) := by
  rw [forestWalk, lukasiewiczPath,
    List.take_of_length_le (by simp : ((List.range k).map x).length ≤ k)]
  induction k with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ← ih]
    simp [List.range_succ]

/-- 2.1 The height process `H_k` of the forest coded by `x` (DLG, (2.4)): ContinuumRandomTrees'
`walkHeight` of the first `k` letters. -/
def forestHeight (x : ℕ → ℕ) (k : ℕ) : ℕ :=
  walkHeight ((List.range k).map x) k

/-- 2.1 The first visit `K_k = 2k − H_k` of vertex `k` on the padded contour clock (DLG, §2.4). -/
def firstVisit (x : ℕ → ℕ) (k : ℕ) : ℕ :=
  2 * k - forestHeight x k

open Classical in
/-- 2.1 The padded forest contour at the integer time `u`: with `k` the last vertex first visited
by time `u`, `C_u = (H_k − (u − K_k))⁺` (DLG, §2.4). -/
def forestContourSeq (x : ℕ → ℕ) (u : ℕ) : ℕ :=
  forestHeight x (Nat.findGreatest (fun k ↦ firstVisit x k ≤ u) u) -
    (u - firstVisit x (Nat.findGreatest (fun k ↦ firstVisit x k ≤ u) u))

/-- 2.1 The padded forest contour, interpolated linearly between integer times. -/
def forestContour (x : ℕ → ℕ) (u : ℝ) : ℝ :=
  forestContourSeq x ⌊u⌋₊ +
    (u - ⌊u⌋₊) * ((forestContourSeq x (⌊u⌋₊ + 1) : ℝ) - forestContourSeq x ⌊u⌋₊)

/-- 2.1 The padded contour list of a finite forest: each tree's contour followed by one `0`, so
that a tree with `k` vertices takes `2k` ticks, DLG's clock (p. 7). -/
def paddedForestContour (f : PlaneForest) : List ℕ :=
  (f.map fun t ↦ t.contour ++ [0]).flatten

/-- 2.1 Check (proved): the forest `node [leaf]`, `leaf` has padded contour
`0, 1, 0, 0, 0, 0`; the second tree starts at tick `4 = 2 · 2`. -/
theorem paddedForestContour_example :
    paddedForestContour [PlaneTree.node [PlaneTree.leaf], PlaneTree.leaf] = [0, 1, 0, 0, 0, 0] := by
  decide

/-- 2.1 Check (proved): BienaymeGaltonWatsonTrees' concatenation of the same forest is
`0, 1, 0, 0`; its second tree starts at tick `3 = 2 · 2 − 1`, one tick early. -/
theorem PlaneForest.contour_example :
    PlaneForest.contour [PlaneTree.node [PlaneTree.leaf], PlaneTree.leaf] = [0, 1, 0, 0] := by
  decide

/-- 2.1 **The contour from the heights**: on a finite forest, `forestContourSeq` is the padded
contour, whatever letters follow the forest's word. -/
theorem forestContourSeq_eq_paddedForestContour (f : PlaneForest) (x : ℕ → ℕ)
    (hx : ∀ i < PlaneForest.size f, x i = (PlaneForest.degrees f).getD i 0) {u : ℕ}
    (hu : u < 2 * PlaneForest.size f) :
    forestContourSeq x u = (paddedForestContour f).getD u 0 := by
  sorry

/-- 2.3 The number of weak record times `1 ≤ j ≤ k` of a walk: `w j = max_{l ≤ j} w l`
(DLG, p. 46). -/
def recordCount (w : ℕ → ℤ) (k : ℕ) : ℕ :=
  ((Finset.Icc 1 k).filter fun j ↦ ∀ l ≤ j, w l ≤ w j).card

section Discrete

/-! The standing hypotheses of Layers 2–4: `1 < α < 2`, `Q` the stable law, `ν` critical, and
`Sₙ / Bₙ → X₁` in distribution for a positive norming `B`, written with bounded continuous test
functions. -/

variable {α : ℝ} {Q : Measure (Cadlag ℝ)} {ν : Measure ℕ} [IsProbabilityMeasure ν] {B : ℕ → ℝ}
  (hα : α ∈ Ioo 1 2) (hQ : IsStableSpectrallyPositive α coord Q) (hcrit : offspringMean ν = 1)
  (hB : ∀ n : ℕ, 0 < B n)
  (hconv : ∀ F : ℝ →ᵇ ℝ, Tendsto (fun n : ℕ ↦ ∫ x, F ((∑ i ∈ Finset.range n, ((x i : ℝ) - 1)) / B n)
    ∂(Measure.infinitePi fun _ : ℕ ↦ ν)) atTop (𝓝 (∫ y, F (coord 1 y) ∂Q)))
include hα hQ hcrit hB hconv

/-- 2.2 **Extinction at the time scale `n/Bₙ`**: with `g` the offspring generating function, if
`kₙ Bₙ / n → δ > 0` then `Bₙ (1 − g^{∘kₙ}(0)) → ((α − 1) δ)^{−1/(α−1)}`. -/
theorem tendsto_mul_one_sub_pgf_iterate {δ : ℝ} (hδ : 0 < δ) {k : ℕ → ℕ}
    (hk : Tendsto (fun n : ℕ ↦ (k n : ℝ) * B n / n) atTop (𝓝 δ)) :
    Tendsto (fun n : ℕ ↦ B n * (1 - (TauCeti.Probability.pgf id ν)^[k n] 0)) atTop
      (𝓝 (((α - 1) * δ) ^ (-1 / (α - 1)))) := by
  sorry

/-- 2.3 **Coupled weak-record convergence** (DLG, (2.7)): on a probability space where the
rescaled walks converge almost surely to `Y`, of law `Q`, the rescaled number of weak records up
to time `nt` converges in probability to the local time at the supremum of `Y` at `t`
(StableSupremumLadder 3.2). -/
theorem tendstoInMeasure_recordCount {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {W : ℕ → Ω → ℕ → ℕ}
    (hW : ∀ n : ℕ, P.map (W n) = Measure.infinitePi fun _ : ℕ ↦ ν) {Y : Ω → Cadlag ℝ}
    (hY : P.map Y = Q)
    (has : ∀ᵐ ω ∂P, Tendsto (fun n : ℕ ↦ Cadlag.ofFun fun t : ℝ≥0 ↦
      (forestWalk (W n ω) ⌊(n : ℝ) * t⌋₊ : ℝ) / B n) atTop (𝓝 (Y ω)))
    {L : Cadlag ℝ → C(ℝ≥0, ℝ)} (hL : IsSupLocalTime Q L) (t : ℝ≥0) :
    TendstoInMeasure P (fun (n : ℕ) (ω : Ω) ↦
        B n / n * (recordCount (forestWalk (W n ω)) ⌊(n : ℝ) * t⌋₊ : ℝ)) atTop
      fun ω ↦ L (Y ω) t := by
  sorry

/-- 2.4 **The forest invariance principle** (DLG, Theorems 2.2.1, 2.3.1, 2.4.1 and
Corollary 2.5.1): `(S_{⌊nt⌋}/Bₙ, (Bₙ/n) H_{⌊nt⌋}, (Bₙ/n) C_{2nt})` converges in distribution in
`D(ℝ≥0, ℝ³)` to `(X, H, H)`, with the padded contour clock. -/
theorem tendsto_forest_walk_height_contour {H : Cadlag ℝ → C(ℝ≥0, ℝ)} (hH : IsHeightProcess Q H)
    (F : Cadlag (ℝ × ℝ × ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, F (Cadlag.ofFun fun t : ℝ≥0 ↦
        ((forestWalk x ⌊(n : ℝ) * t⌋₊ : ℝ) / B n,
          B n / n * (forestHeight x ⌊(n : ℝ) * t⌋₊ : ℝ),
          B n / n * forestContour x (2 * n * t))) ∂(Measure.infinitePi fun _ : ℕ ↦ ν))
      atTop (𝓝 (∫ y, F (Cadlag.ofFun fun t : ℝ≥0 ↦ (y t, H y t, H y t)) ∂Q)) := by
  sorry

/-! ## Layer 3: conditioning on the size -/

omit hα hQ hcrit hB hconv in
/-- 3.1 `φ_r(j) = P(ζ_j = r)`: the walk first hits `−j` at time `r`. -/
def forestHit (ν : Measure ℕ) (j r : ℕ) : ℝ :=
  (Measure.infinitePi fun _ : ℕ ↦ ν).real
    {x | (∀ k < r, -(j : ℤ) < forestWalk x k) ∧ forestWalk x r = -(j : ℤ)}

omit hα hQ hcrit hB hconv in
/-- 3.1 `φ*_r(j) = P(ζ_j ≥ r)`: the walk stays above `−j` before time `r`. -/
def forestSurvival (ν : Measure ℕ) (j r : ℕ) : ℝ :=
  (Measure.infinitePi fun _ : ℕ ↦ ν).real {x | ∀ k < r, -(j : ℤ) < forestWalk x k}

/-- 3.1 **Size asymptotics with span** (Kortchemski, Lemma 1): along admissible sizes
`n = d i + 1`, `n Bₙ P(|T| = n) → d p₁(0)`; and `Bₙ P(|T| ≥ n) → α p₁(0)`, with no factor `d`. -/
theorem tendsto_forestHit_one :
    Tendsto (fun i : ℕ ↦ ((offspringSpan ν * i + 1 : ℕ) : ℝ) * B (offspringSpan ν * i + 1) *
        forestHit ν 1 (offspringSpan ν * i + 1)) atTop
      (𝓝 (offspringSpan ν * stableDensity α 1 0)) ∧
    Tendsto (fun n : ℕ ↦ B n * forestSurvival ν 1 n) atTop (𝓝 (α * stableDensity α 1 0)) := by
  sorry

/-- 3.1 **Forest survival, uniformly** (Kortchemski, Lemma 3 (ii)):
`φ*_n(j) − ∫_1^∞ q_s(j/Bₙ) ds → 0` uniformly over `1 ≤ j ≤ A Bₙ`. -/
theorem tendsto_forestSurvival_uniform {A η : ℝ} (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, ∀ j : ℕ, 1 ≤ j → (j : ℝ) ≤ A * B n →
      |forestSurvival ν j n - ∫ s in Ioi (1 : ℝ), firstPassageDensity α s (j / B n)| ≤ η := by
  sorry

omit hα hQ hcrit hB hconv in
/-- 3.2 The path `t ↦ (x t, g t)` of a path and a continuous height. -/
def pairPath (x : Cadlag ℝ) (g : C(ℝ≥0, ℝ)) : Cadlag (ℝ × ℝ) :=
  Cadlag.ofFun fun t ↦ (x t, g t)

omit hα hQ hcrit hB hconv in
/-- 3.2 The rescaled walk and height `t ↦ (S_{⌊nt⌋}/b, (b/n) H_{⌊nt⌋})` of an offspring sequence. -/
def walkHeightPath (n : ℕ) (b : ℝ) (x : ℕ → ℕ) : Cadlag (ℝ × ℝ) :=
  Cadlag.ofFun fun t : ℝ≥0 ↦
    ((forestWalk x ⌊(n : ℝ) * t⌋₊ : ℝ) / b, b / n * (forestHeight x ⌊(n : ℝ) * t⌋₊ : ℝ))

/-- 3.2 **The tree with at least `n` vertices** (DLG, remark after Proposition 2.5.2; Kortchemski,
Theorem 2): under `ζ₁ ≥ n`, the rescaled walk and height on `[0, 1]` converge in distribution to
`(X, H)` under `N(· | ζ > 1)`. -/
theorem tendsto_cond_forestSurvival {N : Measure (Cadlag ℝ)} (hN : IsExcursionMeasure Q N)
    {h : Cadlag ℝ → C(ℝ≥0, ℝ)} (hh : IsExcursionHeight N h) (F : Cadlag (ℝ × ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x, F (Cadlag.stop 1 (walkHeightPath n (B n) x))
        ∂((Measure.infinitePi fun _ : ℕ ↦ ν)[|{x | ∀ k < n, 0 ≤ forestWalk x k}]))
      atTop (𝓝 (∫ ω, F (Cadlag.stop 1 (pairPath ω (h ω))) ∂(N[|{ω | 1 < lifetime ω}]))) := by
  sorry

omit hα hQ hcrit hB hconv in
/-- 3.3 Kortchemski's weight `Γ_a(x) = α q_{1−a}(x) / ∫_{1−a}^∞ q_s(x) ds`, the Lean spelling of
the scalar weight of SpectrallyPositiveLevyProcesses 5.3. -/
def prefixWeight (α a x : ℝ) : ℝ :=
  α * firstPassageDensity α (1 - a) x / ∫ s in Ioi (1 - a), firstPassageDensity α s x

omit hcrit hB hconv in
/-- 3.3 **Continuous absolute continuity on prefixes, with the height** (Kortchemski,
Proposition 6): `N^{(1)}(G((X, H) on [0, a])) = N(G((X, H) on [0, a]) Γ_a(X_a) | ζ > 1)`. A
statement on the stable process alone: it takes none of the discrete hypotheses. -/
theorem lintegral_stop_prefixWeight {N e : Measure (Cadlag ℝ)}
    (hN : IsExcursionMeasure Q N) (he : IsNormalizedExcursionLaw α N e)
    {h hexc : Cadlag ℝ → C(ℝ≥0, ℝ)} (hh : IsExcursionHeight N h)
    (hhexc : IsExcursionHeight e hexc) {a : ℝ≥0} (ha0 : 0 < a) (ha1 : a < 1)
    {G : Cadlag (ℝ × ℝ) → ℝ≥0∞} (hG : Measurable G) :
    ∫⁻ ω, G (Cadlag.stop a (pairPath ω (hexc ω))) ∂e =
      ∫⁻ ω, G (Cadlag.stop a (pairPath ω (h ω))) * ENNReal.ofReal (prefixWeight α a (ω a))
        ∂(N[|{ω | 1 < lifetime ω}]) := by
  sorry

omit hα hQ hcrit hB hconv in
/-- 3.4 The discrete conditioning ratio `R_n(m, j) = (φ_{n−m}(j)/φ_n(1)) / (φ*_{n−m}(j)/φ*_n(1))`
(Kortchemski, Lemma 2). -/
def prefixRatio (ν : Measure ℕ) (n m j : ℕ) : ℝ :=
  (forestHit ν j (n - m) / forestHit ν 1 n) / (forestSurvival ν j (n - m) / forestSurvival ν 1 n)

/-- 3.4 **The periodic prefix estimate**: along admissible sizes `n = d i + 1`, with `m = ⌊a n⌋`,
`R_n(m, j) − Γ_a(j/Bₙ) → 0` uniformly over the accessible `j` (`d ∣ n − m − j`) with
`Bₙ/A ≤ j ≤ A Bₙ`. -/
theorem tendsto_prefixRatio {a : ℝ} (ha : a ∈ Ioo 0 1) {A η : ℝ} (hA : 1 ≤ A) (hη : 0 < η) :
    ∀ᶠ i : ℕ in atTop, ∀ j : ℕ,
      B (offspringSpan ν * i + 1) / A ≤ j → (j : ℝ) ≤ A * B (offspringSpan ν * i + 1) →
      (offspringSpan ν : ℤ) ∣ (offspringSpan ν * i + 1 : ℕ) -
          (⌊a * (offspringSpan ν * i + 1 : ℕ)⌋₊ : ℤ) - j →
        |prefixRatio ν (offspringSpan ν * i + 1) ⌊a * (offspringSpan ν * i + 1 : ℕ)⌋₊ j -
          prefixWeight α a (j / B (offspringSpan ν * i + 1))| ≤ η := by
  sorry

/-- 3.5 **The exact size on prefixes** (Kortchemski, Lemma 4, jointly with the walk): along
admissible sizes, under `ζ₁ = n` the rescaled walk and height stopped at `a < 1` converge in
distribution to `(X^exc, H^exc)` stopped at `a`. -/
theorem tendsto_cond_forestHit_stop {N e : Measure (Cadlag ℝ)} (hN : IsExcursionMeasure Q N)
    (he : IsNormalizedExcursionLaw α N e) {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)}
    (hhexc : IsExcursionHeight e hexc) {a : ℝ≥0} (ha0 : 0 < a) (ha1 : a < 1)
    (F : Cadlag (ℝ × ℝ) →ᵇ ℝ) :
    Tendsto (fun i : ℕ ↦ ∫ x, F (Cadlag.stop a
        (walkHeightPath (offspringSpan ν * i + 1) (B (offspringSpan ν * i + 1)) x))
        ∂((Measure.infinitePi fun _ : ℕ ↦ ν)[|{x | (∀ k < offspringSpan ν * i + 1,
          0 ≤ forestWalk x k) ∧ forestWalk x (offspringSpan ν * i + 1) = -1}]))
      atTop (𝓝 (∫ ω, F (Cadlag.stop a (pairPath ω (hexc ω))) ∂e)) := by
  sorry

/-! ## Layer 4: Duquesne's theorem and rooted Gromov–Hausdorff–Prokhorov convergence -/

/-- 4.1 **The Łukasiewicz bridge converges to the stable bridge** (Duquesne, Lemmas 4.5–4.6):
along admissible sizes, `n` offspring numbers conditioned on adding up to `n − 1` have a step
walk, divided by `Bₙ`, converging in distribution in `D([0, 1])` to the stable bridge. -/
theorem tendsto_lukasiewiczBridge {Br : Measure (CadlagUnit ℝ)} (hBr : IsStableBridgeLaw α Q Br)
    (F : CadlagUnit ℝ →ᵇ ℝ) :
    Tendsto (fun i : ℕ ↦ ∫ x : Fin (offspringSpan ν * i + 1) → ℕ,
        F (CadlagUnit.unitStepPath (offspringSpan ν * i + 1) (B (offspringSpan ν * i + 1))
          fun k ↦ (lukasiewiczPath (List.ofFn x) k : ℝ))
        ∂((Measure.pi fun _ : Fin (offspringSpan ν * i + 1) ↦ ν)[|{x | (∑ k, x k) + 1 =
          offspringSpan ν * i + 1}]))
      atTop (𝓝 (∫ f, F f ∂Br)) := by
  sorry

/-- 4.2 **Duquesne's theorem, with the walk**: under `sizeConditionedLaw ν n`, `n = d i + 1`, the
step Łukasiewicz path divided by `Bₙ`, the interpolated height and the contour function multiplied
by `Bₙ/n` converge jointly in distribution in `D([0, 1]) × C([0, 1])²` to
`(X^exc, H^exc, H^exc)`. -/
theorem tendsto_sizeConditioned_walk_height_contour {N e : Measure (Cadlag ℝ)}
    (hN : IsExcursionMeasure Q N) (he : IsNormalizedExcursionLaw α N e)
    {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)} (hhexc : IsExcursionHeight e hexc)
    (F : CadlagUnit ℝ × C(I, ℝ) × C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun i : ℕ ↦ ∫ t, F
        (CadlagUnit.unitStepPath (offspringSpan ν * i + 1) (B (offspringSpan ν * i + 1))
            (fun k ↦ (lukasiewiczPath t.degrees k : ℝ)),
          interpolate (offspringSpan ν * i + 1) (fun k ↦
            B (offspringSpan ν * i + 1) / (offspringSpan ν * i + 1 : ℕ) * (t.heights.getD k 0 : ℝ)),
          (B (offspringSpan ν * i + 1) / (offspringSpan ν * i + 1 : ℕ)) • t.contourFunction)
        ∂sizeConditionedLaw ν (offspringSpan ν * i + 1))
      atTop (𝓝 (∫ ω, F (Cadlag.restrictUnit 1 ω, toUnit (hexc ω), toUnit (hexc ω)) ∂e)) := by
  sorry

/-- 4.2 **The height is small at the walk's scale**: `max H / Bₙ → 0` in probability under
`sizeConditionedLaw ν n` (it uses `α < 2`). -/
theorem tendsto_sizeConditioned_height_div {δ : ℝ} (hδ : 0 < δ) :
    Tendsto (fun i : ℕ ↦ sizeConditionedLaw ν (offspringSpan ν * i + 1)
        {t : PlaneTree | δ * B (offspringSpan ν * i + 1) ≤ (t.height : ℝ)}) atTop (𝓝 0) := by
  sorry

/-- 4.3 **The stable tree as a scaling limit in rooted Gromov–Hausdorff–Prokhorov** (Kortchemski,
Remark 2, measured form): the size-conditioned tree with edge length `Bₙ/n`, rooted, with the
uniform measure on its vertices, converges in distribution to `T_α`. -/
theorem tendsto_scaledTreeClass_sizeConditionedLaw {N e : Measure (Cadlag ℝ)}
    (hN : IsExcursionMeasure Q N) (he : IsNormalizedExcursionLaw α N e)
    {hexc : Cadlag ℝ → C(ℝ≥0, ℝ)} (hhexc : IsExcursionHeight e hexc) (F : RootedGHPSpace →ᵇ ℝ) :
    Tendsto (fun i : ℕ ↦ ∫ t, F (scaledTreeClass t
        (B (offspringSpan ν * i + 1) / (offspringSpan ν * i + 1 : ℕ)))
        ∂sizeConditionedLaw ν (offspringSpan ν * i + 1))
      atTop (𝓝 (∫ ω, F (stableTreeClass hexc ω) ∂e)) := by
  sorry

end Discrete

end TauCetiRoadmap.StableLevyTrees
