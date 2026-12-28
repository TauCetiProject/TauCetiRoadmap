import Mathlib
import TauCeti.Probability.Process.TimeMeasure
import TauCeti.Probability.BrownianMotion.Filtered
import TauCeti.Probability.BrownianMotion.Integral.Ito.Basic
import TauCeti.Probability.BrownianMotion.Vector.Basic

/-!
# Ray–Knight theorems for Brownian local time: target signatures

The roadmap is `README.md`; this file is not the roadmap, nor an exhaustive checklist. It states
the roadmap's theorems against the pinned Mathlib and Tau Ceti APIs, each with `sorry`, with real
definitions only for the objects the statements use.

Squared Bessel laws are stated through the law-level predicate `IsBESQLaw`: an a.s. continuous,
nonnegative process started at `x` whose conditional Laplace transforms, given its own past, are
the squared Bessel transition. No stochastic differential equation enters the statements of the
Ray–Knight theorems. Brownian local time enters through the hypothesis `IsBrownianLocalTime`,
which records joint continuity, monotonicity and the occupation-density normalization with
respect to Lebesgue measure; StochasticCalculus §6.6 constructs such a local time.

Independence of two path-valued random variables is stated by the factorization of lower
integrals of measurable functionals, which does not depend on the versions chosen.

Every target of the README is stated here; no headline is left unstated. No definition is copied
from another roadmap.
-/

noncomputable section

open MeasureTheory ProbabilityTheory TauCeti.Probability
open scoped NNReal ENNReal

namespace TauCetiRoadmap.BrownianRayKnightTheorems

variable {Ω : Type*} [mΩ : MeasurableSpace Ω]

/-! ## Layer 1: Squared Bessel laws -/

/-- 1.1 `Z` has the law of a squared Bessel process of dimension `δ` started at `x`, on the
levels `h ≤ T`: each `Z h` is a.e. measurable, almost every path is continuous on `[0, T]`,
`Z h ≥ 0` almost surely, `Z 0 = x` almost surely, and for `a ≤ b ≤ T`, `λ > 0` and every
measurable `G ≥ 0` of the path on `[0, a]`,
`E[G e^{-λ Z_b}] = (1 + 2λ(b - a))^{-δ/2} E[G exp(-λ Z_a / (1 + 2λ(b - a)))]`. -/
def IsBESQLaw (P : Measure Ω) (δ x : ℝ) (T : ℝ≥0∞) (Z : ℝ≥0 → Ω → ℝ) : Prop :=
  (∀ h : ℝ≥0, (h : ℝ≥0∞) ≤ T → AEMeasurable (Z h) P) ∧
  (∀ᵐ ω ∂P, ContinuousOn (fun h => Z h ω) {h : ℝ≥0 | (h : ℝ≥0∞) ≤ T}) ∧
  (∀ h : ℝ≥0, (h : ℝ≥0∞) ≤ T → ∀ᵐ ω ∂P, 0 ≤ Z h ω) ∧
  (∀ᵐ ω ∂P, Z 0 ω = x) ∧
  ∀ a b : ℝ≥0, a ≤ b → (b : ℝ≥0∞) ≤ T → ∀ lam : ℝ, 0 < lam →
    ∀ G : (Set.Iic a → ℝ) → ℝ≥0∞, Measurable G →
      ∫⁻ ω, G (fun c : Set.Iic a => Z c ω) * ENNReal.ofReal (Real.exp (-(lam * Z b ω))) ∂P =
        ENNReal.ofReal ((1 + 2 * lam * ((b : ℝ) - a)) ^ (-(δ / 2))) *
          ∫⁻ ω, G (fun c : Set.Iic a => Z c ω) *
            ENNReal.ofReal (Real.exp (-(lam / (1 + 2 * lam * ((b : ℝ) - a)) * Z a ω))) ∂P

/-- 1.1 **Uniqueness in law.** Two processes with the squared Bessel law of the same dimension,
start and horizon, on probability spaces, have the same finite-dimensional laws at levels in
`[0, T]`. -/
theorem IsBESQLaw.map_eq {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω} {P' : Measure Ω'}
    [IsProbabilityMeasure P] [IsProbabilityMeasure P'] {δ x : ℝ} {T : ℝ≥0∞}
    {Z : ℝ≥0 → Ω → ℝ} {Z' : ℝ≥0 → Ω' → ℝ} (hZ : IsBESQLaw P δ x T Z)
    (hZ' : IsBESQLaw P' δ x T Z') {n : ℕ} (t : Fin n → ℝ≥0) (ht : ∀ i, (t i : ℝ≥0∞) ≤ T) :
    P.map (fun ω i => Z (t i) ω) = P'.map (fun ω i => Z' (t i) ω) := by
  sorry

/-- 1.2 **The martingale problem.** If `Z` is a.s. continuous on `[0, T]`, nonnegative, starts
at `x`, is square integrable at each level `h ≤ T`, and, against every bounded measurable
functional of its own past, both `Z_h - x - δh` and `(Z_h - x - δh)² - 4∫_0^h Z` have
uncorrelated increments, then `Z` has the squared Bessel law of dimension `δ` from `x`. -/
theorem isBESQLaw_of_martingaleProblem (P : Measure Ω) [IsProbabilityMeasure P] (δ x : ℝ)
    (T : ℝ≥0∞) (Z : ℝ≥0 → Ω → ℝ)
    (hcont : ∀ᵐ ω ∂P, ContinuousOn (fun h => Z h ω) {h : ℝ≥0 | (h : ℝ≥0∞) ≤ T})
    (hnonneg : ∀ h : ℝ≥0, (h : ℝ≥0∞) ≤ T → ∀ᵐ ω ∂P, 0 ≤ Z h ω)
    (hinit : ∀ᵐ ω ∂P, Z 0 ω = x)
    (hsq : ∀ h : ℝ≥0, (h : ℝ≥0∞) ≤ T → MemLp (Z h) 2 P)
    (hmart : ∀ a b : ℝ≥0, a ≤ b → (b : ℝ≥0∞) ≤ T → ∀ G : (Set.Iic a → ℝ) → ℝ, Measurable G →
      (∃ C : ℝ, ∀ z, |G z| ≤ C) →
      (∫ ω, (Z b ω - Z a ω - δ * ((b : ℝ) - a)) * G (fun c : Set.Iic a => Z c ω) ∂P) = 0 ∧
      (∫ ω, ((Z b ω - x - δ * b) ^ 2 - (Z a ω - x - δ * a) ^ 2 -
          4 * ∫ s in Set.Ioc a b, Z s ω ∂(Measure.comap ((↑) : ℝ≥0 → ℝ) volume)) *
        G (fun c : Set.Iic a => Z c ω) ∂P) = 0) :
    IsBESQLaw P δ x T Z := by
  sorry

/-- 1.3 **Solutions of the squared Bessel equation.** For `δ ≥ 0` and `x ≥ 0`, a continuous
adapted solution of `Z_t = x + δt + ∫_0^t 2√(Z_s) dβ_s` against a filtered Brownian motion `β`
(with `Real.sqrt` vanishing on negative reals) is nonnegative and has the squared Bessel law of
dimension `δ` from `x`. -/
theorem isBESQLaw_of_sde (F : Filtration ℝ≥0 mΩ) (P : Measure Ω) (β : ℝ≥0 → Ω → ℝ)
    (hβ : IsFilteredPreBrownianReal F β P) (hβc : ∀ᵐ ω ∂P, Continuous (β · ω))
    {δ x : ℝ} (hδ : 0 ≤ δ) (hx : 0 ≤ x) (Z H I : ℝ≥0 → Ω → ℝ)
    (hZ : StronglyAdapted F Z) (hZc : ∀ᵐ ω ∂P, Continuous (Z · ω))
    (hI : IsItoIntegral F P β H I)
    (hH : ∀ T : ℝ≥0, Function.uncurry H =ᵐ[(timeMeasure T).prod P]
      Function.uncurry (fun t ω => 2 * Real.sqrt (Z t ω)))
    (hsol : ∀ᵐ ω ∂P, ∀ t : ℝ≥0, Z t ω = x + δ * t + I t ω) :
    IsBESQLaw P δ x ⊤ Z := by
  sorry

/-- 1.4 **Squared norms of Brownian motion.** For a `d`-dimensional Brownian motion `W` and
`x ∈ ℝ^d`, `|x + W_h|²` has the squared Bessel law of dimension `d` from `|x|²`. -/
theorem isBESQLaw_sum_sq {d : ℕ} (P : Measure Ω) (W : Fin d → ℝ≥0 → Ω → ℝ)
    (hW : IsBrownianVector W P) (x : Fin d → ℝ) :
    IsBESQLaw P d (∑ i, x i ^ 2) ⊤ (fun h ω => ∑ i, (x i + W i h ω) ^ 2) := by
  sorry

/-- 1.5 **Additivity.** The sum of two independent processes with squared Bessel laws of
dimensions `δ, δ'` from `x, x'` on `[0, T]` has the squared Bessel law of dimension `δ + δ'`
from `x + x'`. Independence of the paths on `[0, T]` is the factorization of lower integrals. -/
theorem IsBESQLaw.add {P : Measure Ω} [IsProbabilityMeasure P] {δ δ' x x' : ℝ} {T : ℝ≥0∞}
    {Z Z' : ℝ≥0 → Ω → ℝ} (hZ : IsBESQLaw P δ x T Z) (hZ' : IsBESQLaw P δ' x' T Z')
    (hind : ∀ G G' : ({h : ℝ≥0 // (h : ℝ≥0∞) ≤ T} → ℝ) → ℝ≥0∞, Measurable G → Measurable G' →
      ∫⁻ ω, G (fun h => Z h ω) * G' (fun h => Z' h ω) ∂P =
        (∫⁻ ω, G (fun h => Z h ω) ∂P) * ∫⁻ ω, G' (fun h => Z' h ω) ∂P) :
    IsBESQLaw P (δ + δ') (x + x') T (Z + Z') := by
  sorry

/-! ## Layer 2: Brownian motion above and below a level -/

/-- 2.1 The clock above `x`: the Lebesgue time in `(0, t]` that the path spends strictly
above `x`. -/
def clockAbove (B : ℝ≥0 → Ω → ℝ) (x : ℝ) (t : ℝ≥0) (ω : Ω) : ℝ≥0∞ :=
  timeMeasure t {s | x < B s ω}

/-- 2.1 The clock below `x`: the Lebesgue time in `(0, t]` that the path spends at or
below `x`. -/
def clockBelow (B : ℝ≥0 → Ω → ℝ) (x : ℝ) (t : ℝ≥0) (ω : Ω) : ℝ≥0∞ :=
  timeMeasure t {s | B s ω ≤ x}

/-- 2.1 The path glued from its pieces above `x`: at clock time `u` it is `B` at the first time
the clock above `x` exceeds `u` (the value `B 0` where no such time exists). -/
def gluedAbove (B : ℝ≥0 → Ω → ℝ) (x : ℝ) (u : ℝ≥0) (ω : Ω) : ℝ :=
  B (sInf {t : ℝ≥0 | (u : ℝ≥0∞) < clockAbove B x t ω}) ω

/-- 2.1 The path glued from its pieces at or below `x`. -/
def gluedBelow (B : ℝ≥0 → Ω → ℝ) (x : ℝ) (u : ℝ≥0) (ω : Ω) : ℝ :=
  B (sInf {t : ℝ≥0 | (u : ℝ≥0∞) < clockBelow B x t ω}) ω

/-- 2.1 **The two halves of a Brownian path are independent.** For a Brownian motion `B` and
any level `x`, the path glued from the pieces above `x` and the path glued from the pieces at or
below `x` are independent. -/
theorem lintegral_gluedAbove_mul_gluedBelow (P : Measure Ω) (B : ℝ≥0 → Ω → ℝ)
    (hB : IsBrownianReal B P) (x : ℝ) (G G' : (ℝ≥0 → ℝ) → ℝ≥0∞) (hG : Measurable G)
    (hG' : Measurable G') :
    ∫⁻ ω, G (fun u => gluedAbove B x u ω) * G' (fun u => gluedBelow B x u ω) ∂P =
      (∫⁻ ω, G (fun u => gluedAbove B x u ω) ∂P) *
        ∫⁻ ω, G' (fun u => gluedBelow B x u ω) ∂P := by
  sorry

/-- 2.2 **Integrals below a level are orthogonal to the path above it.** Let `x' < x`, let `N`
be the Itô integral of `1{x' < B ≤ x}` and let `S` be an a.s. finite stopping time with finite
expected time in `(x', x]` before `S`. Then `N_S` is square integrable, and `N_S` and
`N_S² - ∫_0^S 1{x' < B ≤ x} ds` are uncorrelated with every bounded measurable functional of the
path glued above `x`. -/
theorem integral_stopped_mul_gluedAbove_eq_zero (F : Filtration ℝ≥0 mΩ) (P : Measure Ω)
    (B : ℝ≥0 → Ω → ℝ) (hB : IsFilteredPreBrownianReal F B P)
    (hBc : ∀ᵐ ω ∂P, Continuous (B · ω)) {x x' : ℝ} (hx : x' < x) (H N : ℝ≥0 → Ω → ℝ)
    (hN : IsItoIntegral F P B H N)
    (hH : ∀ T : ℝ≥0, Function.uncurry H =ᵐ[(timeMeasure T).prod P]
      Function.uncurry (fun t ω => if x' < B t ω ∧ B t ω ≤ x then (1 : ℝ) else 0))
    (S : Ω → WithTop ℝ≥0) (hS : IsStoppingTime F S) (hSfin : ∀ᵐ ω ∂P, S ω ≠ ⊤)
    (hSen : ∫⁻ ω, timeMeasure (S ω).untopA {s | x' < B s ω ∧ B s ω ≤ x} ∂P ≠ ⊤)
    (G : (ℝ≥0 → ℝ) → ℝ) (hG : Measurable G) (hGb : ∃ C : ℝ, ∀ z, |G z| ≤ C) :
    MemLp (fun ω => N (S ω).untopA ω) 2 P ∧
    (∫ ω, N (S ω).untopA ω * G (fun u => gluedAbove B x u ω) ∂P) = 0 ∧
    (∫ ω, (N (S ω).untopA ω ^ 2 -
        (timeMeasure (S ω).untopA {s | x' < B s ω ∧ B s ω ≤ x}).toReal) *
      G (fun u => gluedAbove B x u ω) ∂P) = 0 := by
  sorry

/-! ## Layer 3: The Ray–Knight theorems -/

/-- 3.1 `L` is a Brownian local time of `B`: almost surely it is jointly continuous in
`(t, a)`, nondecreasing and null at time zero at each level, and an occupation density with
respect to Lebesgue measure, `∫_(0,t] f(B_s) ds = ∫ f(a) L_t^a da` for measurable `f ≥ 0`. -/
def IsBrownianLocalTime (P : Measure Ω) (B : ℝ≥0 → Ω → ℝ) (L : ℝ≥0 → ℝ → Ω → ℝ) : Prop :=
  ∀ᵐ ω ∂P, Continuous (fun p : ℝ≥0 × ℝ => L p.1 p.2 ω) ∧
    (∀ a, Monotone (fun t => L t a ω) ∧ L 0 a ω = 0) ∧
    ∀ (t : ℝ≥0) (f : ℝ → ℝ≥0∞), Measurable f →
      (∫⁻ s, f (B s ω) ∂timeMeasure t) = ∫⁻ a, f a * ENNReal.ofReal (L t a ω)

/-- 3.1 **First Ray–Knight theorem.** For a Brownian motion `B` from `0` with local time `L` and
`T` the first time `B` hits `-a`, the local times `h ↦ L_T^{h - a}` on `0 ≤ h ≤ a` have the
squared Bessel law of dimension `2` from `0`. -/
theorem rayKnight_first (P : Measure Ω) (B : ℝ≥0 → Ω → ℝ) (hB : IsBrownianReal B P)
    (L : ℝ≥0 → ℝ → Ω → ℝ) (hL : IsBrownianLocalTime P B L) (a : ℝ) :
    IsBESQLaw P 2 0 (ENNReal.ofReal a)
      (fun h ω => L (sInf {t : ℝ≥0 | B t ω = -a}) ((h : ℝ) - a) ω) := by
  sorry

/-- 3.2 **Ray's theorem.** Almost surely the local time at the first hitting time of `a` is
positive at every level `x` with `0 ≤ x < a`. -/
theorem rayKnight_ray (P : Measure Ω) (B : ℝ≥0 → Ω → ℝ) (hB : IsBrownianReal B P)
    (L : ℝ≥0 → ℝ → Ω → ℝ) (hL : IsBrownianLocalTime P B L) (a : ℝ) :
    ∀ᵐ ω ∂P, ∀ x : ℝ, 0 ≤ x → x < a → 0 < L (sInf {t : ℝ≥0 | B t ω = a}) x ω := by
  sorry

/-- 3.3 **Second Ray–Knight theorem.** For `r ≥ 0` and `τ` the first time the local time at
`0` exceeds `r`, both `h ↦ L_τ^{-h}` and `h ↦ L_τ^{h}` have the squared Bessel law of
dimension `0` from `r`. -/
theorem rayKnight_second (P : Measure Ω) (B : ℝ≥0 → Ω → ℝ) (hB : IsBrownianReal B P)
    (L : ℝ≥0 → ℝ → Ω → ℝ) (hL : IsBrownianLocalTime P B L) {r : ℝ} (hr : 0 ≤ r) :
    IsBESQLaw P 0 r ⊤ (fun h ω => L (sInf {t : ℝ≥0 | r < L t 0 ω}) (-(h : ℝ)) ω) ∧
      IsBESQLaw P 0 r ⊤ (fun h ω => L (sInf {t : ℝ≥0 | r < L t 0 ω}) (h : ℝ) ω) := by
  sorry

/-- 3.4 **The two sides are independent.** In the setting of 3.3 the local times below `0` and
the local times above `0` at `τ` are independent. -/
theorem rayKnight_second_indep (P : Measure Ω) (B : ℝ≥0 → Ω → ℝ) (hB : IsBrownianReal B P)
    (L : ℝ≥0 → ℝ → Ω → ℝ) (hL : IsBrownianLocalTime P B L) {r : ℝ} (hr : 0 ≤ r)
    (G G' : (ℝ≥0 → ℝ) → ℝ≥0∞) (hG : Measurable G) (hG' : Measurable G') :
    ∫⁻ ω, G (fun h => L (sInf {t : ℝ≥0 | r < L t 0 ω}) (-(h : ℝ)) ω) *
        G' (fun h => L (sInf {t : ℝ≥0 | r < L t 0 ω}) (h : ℝ) ω) ∂P =
      (∫⁻ ω, G (fun h => L (sInf {t : ℝ≥0 | r < L t 0 ω}) (-(h : ℝ)) ω) ∂P) *
        ∫⁻ ω, G' (fun h => L (sInf {t : ℝ≥0 | r < L t 0 ω}) (h : ℝ) ω) ∂P := by
  sorry

end TauCetiRoadmap.BrownianRayKnightTheorems
