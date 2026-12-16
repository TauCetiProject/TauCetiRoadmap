import TauCeti.Probability.Renewal.Lattice.Basic
import TauCeti.Probability.Renewal.Measure

/-!
# The strong renewal theorem below one half: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states the headline theorems of the README against the pinned Mathlib and Tau Ceti,
each with `sorry`, together with the simple definitions they need, which have real bodies. Every
numbered statement of the README is statable at the pins and is stated here under its README
name; no result is proved here.

Conventions. The gap law `F` is a probability measure on `ℝ≥0` with tail `tailFn F`, the
function `x ↦ F((x, ∞))` on the real line. The renewal measure is Tau Ceti's
`MeasureTheory.Measure.renewalMeasure F` and `F^{∗n}` is `MeasureTheory.Measure.convolutionPower`.
The norming function is `A = 1 / F̄`, so `b_k(x) = 1 / (x F̄(x)^k)` for `x ≥ 1`; the window is
`x + I = (x − h, x]`. A quantile norming is a sequence `a n > 0` with `n F̄(a n) → 1`. Statements
about the maximum of the gaps use independent identically distributed gaps `X : ℕ → Ω → ℝ≥0`
with law `F = P.map (X 0)`.

Copied definitions. `IsRegularlyVarying` is a verbatim copy of
InfinitelyDivisibleLawsAndTriangularArrays §6.1 and `tailFn` a verbatim copy of
RenewalTheoryInInfiniteMean, Conventions; each is to be replaced by that declaration when it is
implemented.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Set Finset
open scoped Topology ENNReal NNReal Real

namespace TauCetiRoadmap.StrongRenewalTheoremBelowOneHalf

/-! ## Layer 1: local bounds for the sums -/

/-- Copy of InfinitelyDivisibleLawsAndTriangularArrays §6.1 `IsRegularlyVarying`, to be replaced
by that declaration: `U` is regularly varying at `∞` with index `ρ`: eventually positive, and
`U (t x) / U t → x ^ ρ` as `t → ∞` for every `x > 0`. -/
def IsRegularlyVarying (ρ : ℝ) (U : ℝ → ℝ) : Prop :=
  (∀ᶠ t in atTop, 0 < U t) ∧ ∀ x > 0, Tendsto (fun t ↦ U (t * x) / U t) atTop (𝓝 (x ^ ρ))

/-- Copy of RenewalTheoryInInfiniteMean (Conventions) `tailFn`, to be replaced by that
declaration: the tail `x ↦ F((x, ∞))` of a measure `F` on `ℝ≥0`, as a function on the real
line; it equals the total mass for `x < 0`. -/
def tailFn (F : Measure ℝ≥0) (x : ℝ) : ℝ := F.real {p : ℝ≥0 | x < p}

/-- 1.1 **The Fuk–Nagaev inequality for nonnegative summands.** For independent identically
distributed `X i ≥ 0`, `0 < y ≤ x` and `0 < t ≤ 1`,
`P(Sₙ ≥ x, max_{i<n} X i ≤ y) ≤ e^{x/y} (n E[X^t; X ≤ y] / (x y^{t−1}))^{x/y}`. -/
theorem measureReal_sum_ge_le_fukNagaev {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ≥0) (hindep : iIndepFun X P)
    (hid : ∀ n, IdentDistrib (X n) (X 0) P P) (n : ℕ) {x y t : ℝ} (hy : 0 < y) (hyx : y ≤ x)
    (ht : t ∈ Ioc (0 : ℝ) 1) :
    P.real {ω | x ≤ ∑ i ∈ range n, (X i ω : ℝ) ∧ ∀ i < n, (X i ω : ℝ) ≤ y} ≤
      Real.exp (x / y) *
        ((n * ∫ ω in {ω | (X 0 ω : ℝ) ≤ y}, (X 0 ω : ℝ) ^ t ∂P) / (x * y ^ (t - 1))) ^ (x / y) := by
  sorry

/-- 1.2 **The truncated local large deviation bound.** If the tail of the gap law is regularly
varying with index `−α`, `0 < α < 1`, and `a` is a quantile norming, then for `0 < γ < 1` and
`w ≥ 0` there is `C` with
`P(Sₙ ∈ [x, x + w], max_{i<n} X i ≤ γ x) ≤ C (n F̄(x))^{⌈1/γ⌉} / aₙ` for all `n ≥ 1`, `x ≥ 0`. -/
theorem exists_measureReal_sum_mem_Icc_max_le {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ≥0) (hindep : iIndepFun X P)
    (hid : ∀ n, IdentDistrib (X n) (X 0) P P) {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn (P.map (X 0)))) (a : ℕ → ℝ) (ha : ∀ n, 0 < a n)
    (han : Tendsto (fun n : ℕ ↦ n * tailFn (P.map (X 0)) (a n)) atTop (𝓝 1))
    {γ : ℝ} (hγ : γ ∈ Ioo (0 : ℝ) 1) {w : ℝ} (hw : 0 ≤ w) :
    ∃ C : ℝ, ∀ n : ℕ, 1 ≤ n → ∀ x : ℝ, 0 ≤ x →
      P.real {ω | ∑ i ∈ range n, (X i ω : ℝ) ∈ Icc x (x + w) ∧ ∀ i < n, (X i ω : ℝ) ≤ γ * x} ≤
        C * (n * tailFn (P.map (X 0)) x) ^ ⌈γ⁻¹⌉₊ / a n := by
  sorry

/-! ## Layer 2: the strong renewal theorem and the small indices -/

/-- Conventions, after Caravenna–Doney (1.7): `h` is an admissible window length for `F`: the
greatest lattice span of `F`, or any `h > 0` when `F` is nonlattice. -/
def IsRenewalWindow (F : Measure ℝ≥0) (h : ℝ≥0) : Prop :=
  IsGreatest {b | F.IsLatticeSpan b} h ∨ (¬ F.IsLattice ∧ 0 < h)

/-- Conventions: the **strong renewal theorem** for `F` with index `α` and window `h`:
`x F̄(x) U((x − h, x]) → h sin(πα)/π` as `x → ∞`. -/
def HasStrongRenewal (F : Measure ℝ≥0) (α : ℝ) (h : ℝ≥0) : Prop :=
  Tendsto (fun x : ℝ ↦ x * tailFn F x * F.renewalMeasure.real ((↑) ⁻¹' Ioc (x - h) x)) atTop
    (𝓝 (h * (Real.sin (π * α) / π)))

/-- Conventions: the **small-index sums** `T_ℓ(δ; x) = ∑_{1 ≤ n ≤ 1/F̄(δx)} n^ℓ F^{∗n}((x − h, x])`;
`T₀` is the sum of Caravenna–Doney (4.1). -/
def smallIndexSum (F : Measure ℝ≥0) (h : ℝ≥0) (ℓ : ℕ) (δ x : ℝ) : ℝ :=
  ∑ n ∈ Icc 1 ⌊(tailFn F (δ * x))⁻¹⌋₊,
    (n : ℝ) ^ ℓ * (F.convolutionPower n).real ((↑) ⁻¹' Ioc (x - h) x)

/-- Conventions: `J` is **asymptotically negligible** with respect to `b_k(x) = 1/(x F̄(x)^k)`:
for every `ε > 0` there is `δ₀ > 0` such that for every `δ ∈ (0, δ₀)`, eventually in `x`,
`x F̄(x)^k J(δ, x) ≤ ε`; that is, `lim_{δ→0} limsup_{x→∞} J(δ, x)/b_k(x) = 0`. -/
def IsAsymptoticallyNegligible (F : Measure ℝ≥0) (k : ℕ) (J : ℝ → ℝ → ℝ) : Prop :=
  ∀ ε > (0 : ℝ), ∃ δ₀ > (0 : ℝ), ∀ δ ∈ Ioo (0 : ℝ) δ₀, ∀ᶠ x in atTop,
    x * tailFn F x ^ k * J δ x ≤ ε

/-- 2.1 **The middle range.** If the tail of `F` is regularly varying with index `−α`,
`0 < α < 1`, and `h` is an admissible window, there is `C` with `C(δ) → sin(πα)/π` as `δ ↓ 0`
such that for every `δ ∈ (0, 1)`,
`x F̄(x) ∑_{1/F̄(δx) < n ≤ 1/F̄(x/δ)} F^{∗n}((x − h, x]) → h C(δ)`. -/
theorem exists_tendsto_middle_sum (F : Measure ℝ≥0) [IsProbabilityMeasure F] {α : ℝ}
    (hα : α ∈ Ioo (0 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) {h : ℝ≥0}
    (hh : IsRenewalWindow F h) :
    ∃ C : ℝ → ℝ, Tendsto C (𝓝[>] 0) (𝓝 (Real.sin (π * α) / π)) ∧
      ∀ δ ∈ Ioo (0 : ℝ) 1, Tendsto (fun x : ℝ ↦ x * tailFn F x *
        ∑ n ∈ Ioc ⌊(tailFn F (δ * x))⁻¹⌋₊ ⌊(tailFn F (x / δ))⁻¹⌋₊,
          (F.convolutionPower n).real ((↑) ⁻¹' Ioc (x - h) x)) atTop (𝓝 (h * C δ)) := by
  sorry

/-- 2.2 **The reformulation.** If the tail of `F` is regularly varying with index `−α`,
`0 < α < 1`, and `h` is an admissible window, the strong renewal theorem holds iff the
small-index sum `T₀` is asymptotically negligible. -/
theorem hasStrongRenewal_iff_isAsymptoticallyNegligible_smallIndexSum (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn F)) {h : ℝ≥0} (hh : IsRenewalWindow F h) :
    HasStrongRenewal F α h ↔ IsAsymptoticallyNegligible F 1 (smallIndexSum F h 0) := by
  sorry

/-! ## Layer 3: big and small maxima at small indices -/

/-- 3.1 **Big jumps.** If the tail of the gap law is regularly varying with index `−α`,
`0 < α < 1`, there is `η > 0` such that for `0 < γ < 1` and `ℓ ≥ ⌊1/α⌋ − 1` there is `C` with
`∑_{1 ≤ n ≤ 1/F̄(δx)} n^ℓ P(Sₙ ∈ (zₙ − h, zₙ], max_{i<n} X i > γx) ≤ C δ^η / (x F̄(x)^{ℓ+1})`
for all `δ ∈ (0, 1]`, all `x` with `δ x ≥ 1` and all sequences `zₙ`. -/
theorem exists_sum_bigJump_le {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ≥0) (hindep : iIndepFun X P)
    (hid : ∀ n, IdentDistrib (X n) (X 0) P P) {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn (P.map (X 0)))) (h : ℝ≥0) :
    ∃ η > (0 : ℝ), ∀ γ ∈ Ioo (0 : ℝ) 1, ∀ ℓ : ℕ, ⌊α⁻¹⌋₊ ≤ ℓ + 1 → ∃ C : ℝ,
      ∀ δ ∈ Ioc (0 : ℝ) 1, ∀ x : ℝ, 1 ≤ δ * x → ∀ z : ℕ → ℝ,
        ∑ n ∈ Icc 1 ⌊(tailFn (P.map (X 0)) (δ * x))⁻¹⌋₊, (n : ℝ) ^ ℓ *
          P.real {ω | ∑ i ∈ range n, (X i ω : ℝ) ∈ Ioc (z n - h) (z n) ∧
            ∃ i < n, γ * x < X i ω} ≤
          C * δ ^ η / (x * tailFn (P.map (X 0)) x ^ (ℓ + 1)) := by
  sorry

/-- 3.2 **No big jump.** If the tail of the gap law is regularly varying with index `−α`,
`0 < α < 1`, then for `0 < γ < α/(1 − α)` there is `θ > 0` such that for every `ℓ` there is `C`
with `∑_{1 ≤ n ≤ 1/F̄(δx)} n^ℓ P(Sₙ ∈ (x − h, x], max_{i<n} X i ≤ γx) ≤ C δ^θ / (x F̄(x)^{ℓ+1})`
for all `δ ∈ (0, 1]` and all `x` with `δ x ≥ 1`. -/
theorem exists_sum_noBigJump_le {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] (X : ℕ → Ω → ℝ≥0) (hindep : iIndepFun X P)
    (hid : ∀ n, IdentDistrib (X n) (X 0) P P) {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn (P.map (X 0)))) (h : ℝ≥0) {γ : ℝ}
    (hγ : γ ∈ Ioo (0 : ℝ) (α / (1 - α))) :
    ∃ θ > (0 : ℝ), ∀ ℓ : ℕ, ∃ C : ℝ, ∀ δ ∈ Ioc (0 : ℝ) 1, ∀ x : ℝ, 1 ≤ δ * x →
      ∑ n ∈ Icc 1 ⌊(tailFn (P.map (X 0)) (δ * x))⁻¹⌋₊, (n : ℝ) ^ ℓ *
        P.real {ω | ∑ i ∈ range n, (X i ω : ℝ) ∈ Ioc (x - h) x ∧ ∀ i < n, (X i ω : ℝ) ≤ γ * x} ≤
        C * δ ^ θ / (x * tailFn (P.map (X 0)) x ^ (ℓ + 1)) := by
  sorry

/-! ## Layer 4: the criterion -/

/-- Conventions: the **big-jump integral** `I₁⁺(δ; x) = ∫_{1 ≤ x − p ≤ δx} b₂(x − p) dF(p)`, with
`b₂(z) = 1/(z F̄(z)²)`. -/
def bigJumpIntegral (F : Measure ℝ≥0) (δ x : ℝ) : ℝ :=
  ∫ p in {p : ℝ≥0 | 1 ≤ x - p ∧ x - p ≤ δ * x}, (tailFn F (x - p))⁻¹ ^ 2 / (x - p) ∂F

/-- 4.1 **Necessity.** If the tail of `F` is regularly varying with index `−α`, `0 < α < 1`, `h`
is an admissible window and the small-index sum is asymptotically negligible, then so is the
big-jump integral. -/
theorem isAsymptoticallyNegligible_bigJumpIntegral (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) {h : ℝ≥0}
    (hh : IsRenewalWindow F h) (hT : IsAsymptoticallyNegligible F 1 (smallIndexSum F h 0)) :
    IsAsymptoticallyNegligible F 1 (bigJumpIntegral F) := by
  sorry

/-- 4.2 **Sufficiency.** If the tail of `F` is regularly varying with index `−α`, `0 < α < 1`, and
the big-jump integral is asymptotically negligible, then for every `h` and every `ℓ` the
small-index sum `T_ℓ` is asymptotically negligible with respect to `b_{ℓ+1}`. -/
theorem isAsymptoticallyNegligible_smallIndexSum (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1) (hF : IsRegularlyVarying (-α) (tailFn F)) (h : ℝ≥0)
    (hI : IsAsymptoticallyNegligible F 1 (bigJumpIntegral F)) (ℓ : ℕ) :
    IsAsymptoticallyNegligible F (ℓ + 1) (smallIndexSum F h ℓ) := by
  sorry

/-- 4.3 **The criterion of Caravenna–Doney.** If the tail of `F` is regularly varying with index
`−α`, `0 < α < 1`, and `h` is an admissible window, the strong renewal theorem holds iff the
big-jump integral is asymptotically negligible. -/
theorem hasStrongRenewal_iff_isAsymptoticallyNegligible_bigJumpIntegral (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] {α : ℝ} (hα : α ∈ Ioo (0 : ℝ) 1)
    (hF : IsRegularlyVarying (-α) (tailFn F)) {h : ℝ≥0} (hh : IsRenewalWindow F h) :
    HasStrongRenewal F α h ↔ IsAsymptoticallyNegligible F 1 (bigJumpIntegral F) := by
  sorry

/-! ## Layer 5: explicit conditions -/

/-- Conventions: the **smoothed big-jump integral**
`Ĩ₁⁺(δ; x) = ∫_1^{δx} F((x − z, x]) b₂(z)/z dz`. -/
def smoothedBigJumpIntegral (F : Measure ℝ≥0) (δ x : ℝ) : ℝ :=
  ∫ z in Icc 1 (δ * x), F.real {p : ℝ≥0 | x - z < p ∧ (p : ℝ) ≤ x} * ((tailFn F z)⁻¹ ^ 2 / z ^ 2)

/-- 5.1 **The smoothed criterion.** If the tail of `F` is regularly varying with index `−α`,
`0 < α ≤ 1/2`: negligibility of the smoothed integral implies that of the big-jump integral, and
for `α < 1/2` the two are equivalent. -/
theorem isAsymptoticallyNegligible_bigJumpIntegral_of_smoothed (F : Measure ℝ≥0)
    [IsProbabilityMeasure F] {α : ℝ} (hα : α ∈ Ioc (0 : ℝ) (1 / 2))
    (hF : IsRegularlyVarying (-α) (tailFn F)) :
    (IsAsymptoticallyNegligible F 1 (smoothedBigJumpIntegral F) →
        IsAsymptoticallyNegligible F 1 (bigJumpIntegral F)) ∧
      (α < 1 / 2 → IsAsymptoticallyNegligible F 1 (bigJumpIntegral F) →
        IsAsymptoticallyNegligible F 1 (smoothedBigJumpIntegral F)) := by
  sorry

/-- 5.2 **Window conditions.** Let the tail of `F` be regularly varying with index `−α`,
`0 < α ≤ 1/2`, and `h` an admissible window. If for some `γ > 1 − 2α` and some `C`, eventually
`F((x − y, x]) ≤ C (y/x)^γ F̄(x)` for all `y ∈ [1, x/2]`, the strong renewal theorem holds;
conversely, if it holds, such a bound holds for every `γ < 1 − 2α`. -/
theorem hasStrongRenewal_of_window_bound (F : Measure ℝ≥0) [IsProbabilityMeasure F] {α : ℝ}
    (hα : α ∈ Ioc (0 : ℝ) (1 / 2)) (hF : IsRegularlyVarying (-α) (tailFn F)) {h : ℝ≥0}
    (hh : IsRenewalWindow F h) :
    ((∃ γ > 1 - 2 * α, ∃ C : ℝ, ∀ᶠ x in atTop, ∀ y ∈ Icc (1 : ℝ) (x / 2),
        F.real {p : ℝ≥0 | x - y < p ∧ (p : ℝ) ≤ x} ≤ C * (y / x) ^ γ * tailFn F x) →
      HasStrongRenewal F α h) ∧
    (HasStrongRenewal F α h → ∀ γ < 1 - 2 * α, ∃ C : ℝ, ∀ᶠ x in atTop, ∀ y ∈ Icc (1 : ℝ) (x / 2),
        F.real {p : ℝ≥0 | x - y < p ∧ (p : ℝ) ≤ x} ≤ C * (y / x) ^ γ * tailFn F x) := by
  sorry

/-- 5.3 **The class at one half.** If the tail of `F` is regularly varying with index `−1/2`, `h`
is an admissible window, and for some `C`, eventually `F̄(x) √x ≤ C F̄(s) √s` for all
`s ∈ [1, x]`, the strong renewal theorem holds. -/
theorem hasStrongRenewal_of_sqrt_bound (F : Measure ℝ≥0) [IsProbabilityMeasure F]
    (hF : IsRegularlyVarying (-(1 / 2)) (tailFn F)) {h : ℝ≥0} (hh : IsRenewalWindow F h)
    (hC : ∃ C : ℝ, ∀ᶠ x in atTop, ∀ s ∈ Icc (1 : ℝ) x,
      tailFn F x * √x ≤ C * (tailFn F s * √s)) :
    HasStrongRenewal F (1 / 2) h := by
  sorry

/-! ## Layer 6: counterexamples -/

/-- 6.1 **Atoms close to the tail.** For `0 < α < 1`, a measurable `A` regularly varying with
index `α`, points `xₙ → ∞` and `εₙ > 0` with `εₙ → 0`, there is a probability measure `F` on
`ℝ≥0` without atom at `0`, with `A(x) F̄(x) → 1`, and with `F({xₙ}) ≥ εₙ / A(xₙ)` for infinitely
many `n`. -/
theorem exists_measure_singleton_ge (α : ℝ) (hα : α ∈ Ioo (0 : ℝ) 1) {A : ℝ → ℝ}
    (hAm : Measurable A) (hA : IsRegularlyVarying α A) {xs εs : ℕ → ℝ}
    (hxs : Tendsto xs atTop atTop) (hε0 : ∀ n, 0 < εs n) (hε : Tendsto εs atTop (𝓝 0)) :
    ∃ F : Measure ℝ≥0, IsProbabilityMeasure F ∧ F {0} = 0 ∧
      Tendsto (fun x ↦ A x * tailFn F x) atTop (𝓝 1) ∧
      ∃ᶠ n in atTop, εs n / A (xs n) ≤ F.real {p : ℝ≥0 | (p : ℝ) = xs n} := by
  sorry

/-- 6.2 **Failure at one half.** Let `A` be measurable, regularly varying with index `1/2` and
bounded above on every `[1, x]`, and suppose that no `C` makes `A(s)/√s ≤ C A(x)/√x` for all
`s ∈ [1, x]` and all large `x`. Then there is a probability measure `F` on `ℝ≥0` with
`A(x) F̄(x) → 1` for which the strong renewal theorem fails for every admissible window. -/
theorem exists_not_hasStrongRenewal_half {A : ℝ → ℝ} (hAm : Measurable A)
    (hA : IsRegularlyVarying (1 / 2) A) (hAb : ∀ x : ℝ, BddAbove (A '' Icc 1 x))
    (hfail : ¬ ∃ C : ℝ, ∀ᶠ x in atTop, ∀ s ∈ Icc (1 : ℝ) x, A s / √s ≤ C * (A x / √x)) :
    ∃ F : Measure ℝ≥0, IsProbabilityMeasure F ∧
      Tendsto (fun x ↦ A x * tailFn F x) atTop (𝓝 1) ∧
      ∀ h : ℝ≥0, IsRenewalWindow F h → ¬ HasStrongRenewal F (1 / 2) h := by
  sorry

/-- 6.3 **Sharpness of the local condition.** For `0 < α < 1/2`, a measurable `A` regularly
varying with index `α` and a nondecreasing `ζ → ∞`, there is a nonlattice probability measure
`F` on `ℝ≥0` with `A(x) F̄(x) → 1` and `F((x − h, x]) ≤ C_h ζ(x)/(x A(x))` for large `x`, for
every `h`, for which the strong renewal theorem fails for every `h > 0`. -/
theorem exists_not_hasStrongRenewal_local (α : ℝ) (hα : α ∈ Ioo (0 : ℝ) (1 / 2)) {A : ℝ → ℝ}
    (hAm : Measurable A) (hA : IsRegularlyVarying α A) {ζ : ℝ → ℝ} (hζm : Monotone ζ)
    (hζ : Tendsto ζ atTop atTop) :
    ∃ F : Measure ℝ≥0, IsProbabilityMeasure F ∧ ¬ F.IsLattice ∧
      Tendsto (fun x ↦ A x * tailFn F x) atTop (𝓝 1) ∧
      (∀ h : ℝ≥0, ∃ C : ℝ, ∀ᶠ x : ℝ in atTop,
        F.real {p : ℝ≥0 | x - h < p ∧ (p : ℝ) ≤ x} ≤ C * ζ x / (x * A x)) ∧
      ∀ h : ℝ≥0, 0 < h → ¬ HasStrongRenewal F α h := by
  sorry

end TauCetiRoadmap.StrongRenewalTheoremBelowOneHalf
