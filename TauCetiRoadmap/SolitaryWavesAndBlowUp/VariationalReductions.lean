module

public import Mathlib

/-!
# Competing powers, conserved quantities and strict subadditivity (§§2.5, 6.5, 6.6)

This file is not the roadmap and is not exhaustive: the roadmap is `README.md`. It gives suggested
forms, with their proofs from Mathlib, for the targets of §2.5, §6.5 and §6.6 that do not need the
function spaces of the roadmap.

* `mul_rpow_sub_mul_rpow_le` and `mul_rpow_sub_mul_rpow_eq_iff`: the sharp bound for
  `A q^p - B q^r`, `0 < p < r`, and its equality case.
* `integral_mul_rpow_sub_mul_rpow_le`: the resulting bound of a two-power potential energy by the
  mass, for a density on any measure space.
* `cubic_quintic_eq`, `neg_mul_le_cubic_quintic` and `neg_mul_integral_le_cubic_quintic`: the
  cubic–quintic case as an exact square, for every real coefficient of the lower power.
* `exists_thickening_forall_mem_thickening`: stability of a set from two estimates on a conserved
  quantity and a nonincreasing one, with the criteria `near_of_uniformContinuousOn` and
  `forall_exists_mem_thickening_iff_seq` for the two estimates.
* `map_sum_lt_sum_of_div_le`, `map_add_lt_add_of_strictAntiOn_div`, `strictAntiOn_div_iff` and
  `strictAntiOn_const_mul_rpow_div`: strict subadditivity from the specific energy `I(m) / m`.

The one-exponent, two-piece and cubic–quintic statements are due to Richard J. Reyes,
`OrbitalStabilityCriterion.lean` and `VariationalBinding.lean` (repository math, revision
b59519cbaa8936bee3f3184973503e2cf151aff9); see the sections of `README.md`.
-/

@[expose] public section

open Set Filter Topology MeasureTheory Metric

namespace TauCetiRoadmap.SolitaryWavesAndBlowUp

/-! ## Two competing powers -/

/-- Weighted Bernoulli inequality for powers, with its equality case. -/
theorem rpow_sub_le_and_eq_iff {p r z : ℝ} (hp : 0 < p) (hpr : p < r) (hz : 0 ≤ z) :
    z ^ p - p / r * z ^ r ≤ 1 - p / r ∧ (z ^ p - p / r * z ^ r = 1 - p / r ↔ z = 1) := by
  have hr : 0 < r := hp.trans hpr
  have hw : (z ^ p) ^ (r / p) = z ^ r := by
    rw [← Real.rpow_mul hz, mul_div_cancel₀ _ hp.ne']
  have hlt (hne : z ≠ 1) : z ^ p - p / r * z ^ r < 1 - p / r := by
    have hne' : z ^ p - 1 ≠ 0 := by
      intro h
      refine hne ?_
      rw [← Real.rpow_rpow_inv hz hp.ne', sub_eq_zero.1 h, Real.one_rpow]
    have := one_add_mul_self_lt_rpow_one_add (s := z ^ p - 1)
      (by linarith [Real.rpow_nonneg hz p]) hne' ((one_lt_div hp).2 hpr)
    rw [add_sub_cancel, hw] at this
    have h := mul_lt_mul_of_pos_left this (div_pos hp hr)
    have e : p / r * (1 + r / p * (z ^ p - 1)) = p / r + (z ^ p - 1) := by
      field_simp
    rw [e] at h
    linarith
  by_cases h1 : z = 1
  · simp [h1]
  · exact ⟨(hlt h1).le, fun h ↦ absurd h (hlt h1).ne, fun h ↦ absurd h h1⟩

/-- The substitution behind the two-power bound: the density `Q = (pA/(rB))^(1/(r-p))` normalizes
both coefficients. -/
theorem mul_rpow_sub_mul_rpow_eq {A B p r q : ℝ} (hA : 0 < A) (hB : 0 < B) (hp : 0 < p)
    (hpr : p < r) (hq : 0 ≤ q) :
    A * q ^ p - B * q ^ r = A * (p * A / (r * B)) ^ (p / (r - p)) *
      ((q / (p * A / (r * B)) ^ (1 / (r - p))) ^ p -
        p / r * (q / (p * A / (r * B)) ^ (1 / (r - p))) ^ r) := by
  have hr : 0 < r := hp.trans hpr
  have hd : 0 < r - p := sub_pos.2 hpr
  set c := p * A / (r * B) with hc
  have hc0 : 0 < c := by positivity
  have hQp : (c ^ (1 / (r - p))) ^ p = c ^ (p / (r - p)) := by
    rw [← Real.rpow_mul hc0.le]
    congr 1
    ring
  have hQr : (c ^ (1 / (r - p))) ^ r = c * c ^ (p / (r - p)) := by
    rw [← Real.rpow_mul hc0.le, ← Real.rpow_one_add' hc0.le (by positivity)]
    congr 1
    field_simp
    ring
  have hP : 0 < c ^ (p / (r - p)) := Real.rpow_pos_of_pos hc0 _
  rw [Real.div_rpow hq (Real.rpow_nonneg hc0.le _), Real.div_rpow hq (Real.rpow_nonneg hc0.le _),
    hQp, hQr]
  have hBc : B = p * A / (r * c) := by
    rw [hc]
    field_simp
  clear_value c
  rw [hBc]
  field_simp

/-- **The two-power bound.** For `0 < p < r`, `A ≥ 0` and `B > 0`, the function
`q ↦ A q^p - B q^r` on `[0, ∞)` is at most `(1 - p/r) A (pA/(rB))^(p/(r-p))`. -/
theorem mul_rpow_sub_mul_rpow_le {A B p r q : ℝ} (hA : 0 ≤ A) (hB : 0 < B) (hp : 0 < p)
    (hpr : p < r) (hq : 0 ≤ q) :
    A * q ^ p - B * q ^ r ≤ (1 - p / r) * (A * (p * A / (r * B)) ^ (p / (r - p))) := by
  rcases hA.eq_or_lt with rfl | hA
  · simpa using mul_nonneg hB.le (Real.rpow_nonneg hq r)
  have hr : 0 < r := hp.trans hpr
  rw [mul_rpow_sub_mul_rpow_eq hA hB hp hpr hq, mul_comm]
  exact mul_le_mul_of_nonneg_right (rpow_sub_le_and_eq_iff hp hpr (by positivity)).1
    (by positivity)

/-- **Equality in the two-power bound** holds at exactly one density. -/
theorem mul_rpow_sub_mul_rpow_eq_iff {A B p r q : ℝ} (hA : 0 < A) (hB : 0 < B) (hp : 0 < p)
    (hpr : p < r) (hq : 0 ≤ q) :
    A * q ^ p - B * q ^ r = (1 - p / r) * (A * (p * A / (r * B)) ^ (p / (r - p))) ↔
      q = (p * A / (r * B)) ^ (1 / (r - p)) := by
  have hr : 0 < r := hp.trans hpr
  have hQ : 0 < (p * A / (r * B)) ^ (1 / (r - p)) := by positivity
  rw [mul_rpow_sub_mul_rpow_eq hA hB hp hpr hq, mul_comm (1 - p / r),
    mul_right_inj' (by positivity), (rpow_sub_le_and_eq_iff hp hpr (by positivity)).2,
    div_eq_one_iff_eq hQ.ne']

/-- **The mass bound.** For a nonnegative density `q` on any measure space, the potential energy
with the powers `p + 1 < r + 1` is at most the constant of the two-power bound times `∫ q`. -/
theorem integral_mul_rpow_sub_mul_rpow_le {X : Type*} [MeasurableSpace X] {μ : Measure X}
    {A B p r : ℝ} (hA : 0 ≤ A) (hB : 0 < B) (hp : 0 < p) (hpr : p < r) {q : X → ℝ}
    (hq : ∀ᵐ x ∂μ, 0 ≤ q x) (h₁ : Integrable q μ) (h₂ : Integrable (fun x ↦ q x ^ (p + 1)) μ)
    (h₃ : Integrable (fun x ↦ q x ^ (r + 1)) μ) :
    ∫ x, (A * q x ^ (p + 1) - B * q x ^ (r + 1)) ∂μ ≤
      (1 - p / r) * (A * (p * A / (r * B)) ^ (p / (r - p))) * ∫ x, q x ∂μ := by
  rw [← integral_const_mul]
  refine integral_mono_ae ((h₂.const_mul _).sub (h₃.const_mul _)) (h₁.const_mul _) ?_
  filter_upwards [hq] with x hx
  have h := mul_le_mul_of_nonneg_right (mul_rpow_sub_mul_rpow_le hA hB hp hpr hx) hx
  have hp1 : q x ^ (p + 1) = q x ^ p * q x := Real.rpow_add_one' hx (by linarith)
  have hr1 : q x ^ (r + 1) = q x ^ r * q x := Real.rpow_add_one' hx (by linarith)
  simp only [hp1, hr1]
  linarith

/-- **The cubic–quintic identity.** -/
theorem cubic_quintic_eq (β : ℝ) {γ : ℝ} (hγ : γ ≠ 0) (q : ℝ) :
    γ / 3 * q ^ 3 - β / 2 * q ^ 2 + 3 * β ^ 2 / (16 * γ) * q =
      γ / 3 * q * (q - 3 * β / (4 * γ)) ^ 2 := by
  field_simp
  ring

/-- The cubic–quintic bound, for every real `β`. -/
theorem neg_mul_le_cubic_quintic (β : ℝ) {γ q : ℝ} (hγ : 0 < γ) (hq : 0 ≤ q) :
    -(3 * β ^ 2 / (16 * γ)) * q ≤ γ / 3 * q ^ 3 - β / 2 * q ^ 2 := by
  have := cubic_quintic_eq β hγ.ne' q
  have h : 0 ≤ γ / 3 * q * (q - 3 * β / (4 * γ)) ^ 2 := by positivity
  linarith

/-- The cubic–quintic mass bound, for every real `β` and any measure space. -/
theorem neg_mul_integral_le_cubic_quintic {X : Type*} [MeasurableSpace X] {μ : Measure X}
    (β : ℝ) {γ : ℝ} (hγ : 0 < γ) {q : X → ℝ} (hq : ∀ᵐ x ∂μ, 0 ≤ q x) (h₁ : Integrable q μ)
    (h₂ : Integrable (fun x ↦ q x ^ 2) μ) (h₃ : Integrable (fun x ↦ q x ^ 3) μ) :
    -(3 * β ^ 2 / (16 * γ)) * ∫ x, q x ∂μ ≤ ∫ x, (γ / 3 * q x ^ 3 - β / 2 * q x ^ 2) ∂μ := by
  rw [← integral_const_mul]
  refine integral_mono_ae (h₁.const_mul _) ((h₃.const_mul _).sub (h₂.const_mul _)) ?_
  filter_upwards [hq] with x hx
  exact neg_mul_le_cubic_quintic β hγ hx

/-! ## Stability from conserved quantities -/

section Stability

variable {X : Type*} [PseudoMetricSpace X] {S : Set X} {Q E : X → ℝ} {m e : ℝ}

/-- **Stability from a conserved and a nonincreasing quantity.** If `Q` is close to `m` and `E` is
at most a little above `e` near `S`, and if conversely such points are near `S`, then every map
`u` that starts near `S`, conserves `Q` and does not increase `E` on a set `I` of times stays near
`S` on `I`. -/
theorem exists_thickening_forall_mem_thickening
    (h₀ : ∀ d > 0, ∃ s > 0, ∀ x ∈ thickening s S, |Q x - m| < d ∧ E x < e + d)
    (h₁ : ∀ r > 0, ∃ d > 0, ∀ x, |Q x - m| < d → E x < e + d → x ∈ thickening r S)
    {r : ℝ} (hr : 0 < r) :
    ∃ s > 0, ∀ {T : Type*} (I : Set T) (u : T → X) (t₀ : T), u t₀ ∈ thickening s S →
      (∀ t ∈ I, Q (u t) = Q (u t₀)) → (∀ t ∈ I, E (u t) ≤ E (u t₀)) →
        ∀ t ∈ I, u t ∈ thickening r S := by
  obtain ⟨d, hd, hd'⟩ := h₁ r hr
  obtain ⟨s, hs, hs'⟩ := h₀ d hd
  refine ⟨s, hs, fun I u t₀ h hQ hE t ht ↦ hd' _ ?_ ((hE t ht).trans_lt (hs' _ h).2)⟩
  rw [hQ t ht]
  exact (hs' _ h).1

/-- The first estimate holds when `Q = m` and `E ≤ e` on `S` and both functions are uniformly
continuous on some neighbourhood of `S` of positive width. -/
theorem near_of_uniformContinuousOn {ρ : ℝ} (hρ : 0 < ρ)
    (hQ : UniformContinuousOn Q (thickening ρ S)) (hE : UniformContinuousOn E (thickening ρ S))
    (hQS : ∀ x ∈ S, Q x = m) (hES : ∀ x ∈ S, E x ≤ e) :
    ∀ d > 0, ∃ s > 0, ∀ x ∈ thickening s S, |Q x - m| < d ∧ E x < e + d := by
  intro d hd
  obtain ⟨s₁, hs₁, h₁⟩ := Metric.uniformContinuousOn_iff.1 hQ d hd
  obtain ⟨s₂, hs₂, h₂⟩ := Metric.uniformContinuousOn_iff.1 hE d hd
  refine ⟨min ρ (min s₁ s₂), by positivity, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 hx
  have hxρ : x ∈ thickening ρ S := thickening_mono (min_le_left _ _) _ hx
  have hyρ : y ∈ thickening ρ S := self_subset_thickening hρ _ hy
  have e₁ := h₁ x hxρ y hyρ (hxy.trans_le ((min_le_right _ _).trans (min_le_left _ _)))
  have e₂ := h₂ x hxρ y hyρ (hxy.trans_le ((min_le_right _ _).trans (min_le_right _ _)))
  rw [Real.dist_eq, hQS y hy] at e₁
  rw [Real.dist_eq] at e₂
  exact ⟨e₁, by linarith [(abs_lt.1 e₂).2, hES y hy]⟩

/-- **The second estimate and minimizing sequences.** The second estimate holds exactly when every
sequence with `Q → m` and upper limit of `E` at most `e` approaches `S`. -/
theorem forall_exists_mem_thickening_iff_seq :
    (∀ r > 0, ∃ d > 0, ∀ x, |Q x - m| < d → E x < e + d → x ∈ thickening r S) ↔
      ∀ x : ℕ → X, Tendsto (fun n ↦ Q (x n)) atTop (𝓝 m) →
        (∀ d > 0, ∀ᶠ n in atTop, E (x n) < e + d) →
          ∀ r > 0, ∀ᶠ n in atTop, x n ∈ thickening r S := by
  constructor
  · intro h x hQ hE r hr
    obtain ⟨d, hd, hd'⟩ := h r hr
    filter_upwards [Metric.tendsto_nhds.1 hQ d hd, hE d hd] with n h₁ h₂
    exact hd' _ (by rwa [Real.dist_eq] at h₁) h₂
  · intro h r hr
    by_contra! hcon
    have hpos (n : ℕ) : (0 : ℝ) < 1 / ((n : ℝ) + 1) := Nat.one_div_pos_of_nat
    choose x hxQ hxE hxS using fun n : ℕ ↦ hcon (1 / ((n : ℝ) + 1)) (hpos n)
    have hlim := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
    have hQ : Tendsto (fun n ↦ Q (x n)) atTop (𝓝 m) := by
      rw [tendsto_iff_dist_tendsto_zero]
      exact squeeze_zero (fun _ ↦ dist_nonneg) (fun n ↦ by rw [Real.dist_eq]; exact (hxQ n).le) hlim
    obtain ⟨n, hn⟩ := (h x hQ (fun d hd ↦ by
      filter_upwards [hlim.eventually (gt_mem_nhds hd)] with n hn
      linarith [hxE n]) r hr).exists
    exact hxS n hn

end Stability

/-! ## Strict subadditivity -/

/-- **Strict subadditivity from the specific energy.** If the value of `I(x)/x` at a finite sum is
at most its value at each summand, with one strict inequality, then `I` is strictly subadditive
at that sum. -/
theorem map_sum_lt_sum_of_div_le {ι : Type*} {s : Finset ι} {u : ι → ℝ} {I : ℝ → ℝ}
    (hu : ∀ i ∈ s, 0 < u i) (hle : ∀ i ∈ s, I (∑ j ∈ s, u j) / ∑ j ∈ s, u j ≤ I (u i) / u i)
    (hlt : ∃ i ∈ s, I (∑ j ∈ s, u j) / ∑ j ∈ s, u j < I (u i) / u i) :
    I (∑ i ∈ s, u i) < ∑ i ∈ s, I (u i) := by
  obtain ⟨i₀, hi₀, h₀⟩ := hlt
  have hpos : 0 < ∑ j ∈ s, u j := Finset.sum_pos hu ⟨i₀, hi₀⟩
  set σ := I (∑ j ∈ s, u j) / ∑ j ∈ s, u j with hσ
  calc I (∑ i ∈ s, u i) = ∑ i ∈ s, σ * u i := by
        rw [← Finset.mul_sum, hσ, div_mul_cancel₀ _ hpos.ne']
    _ < ∑ i ∈ s, I (u i) := Finset.sum_lt_sum
        (fun i hi ↦ (le_div_iff₀ (hu i hi)).1 (hle i hi))
        ⟨i₀, hi₀, (lt_div_iff₀ (hu i₀ hi₀)).1 h₀⟩

/-- The case of two summands. -/
theorem map_add_lt_add_of_div_lt {I : ℝ → ℝ} {a b : ℝ} (ha : 0 < a) (hb : 0 < b)
    (h₁ : I (a + b) / (a + b) < I a / a) (h₂ : I (a + b) / (a + b) ≤ I b / b) :
    I (a + b) < I a + I b := by
  have := map_sum_lt_sum_of_div_le (s := Finset.univ) (u := ![a, b]) (I := I)
    (by simp [Fin.forall_fin_two, ha, hb])
    (by simpa [Fin.forall_fin_two, Fin.sum_univ_two] using ⟨h₁.le, h₂⟩)
    ⟨0, Finset.mem_univ _, by simpa [Fin.sum_univ_two] using h₁⟩
  simpa [Fin.sum_univ_two] using this

/-- If `I(x)/x` is strictly decreasing on `(0, M]`, then `I` is strictly subadditive on sums that
are at most `M`. -/
theorem map_add_lt_add_of_strictAntiOn_div {I : ℝ → ℝ} {M a b : ℝ}
    (h : StrictAntiOn (fun x ↦ I x / x) (Ioc 0 M)) (ha : 0 < a) (hb : 0 < b) (hab : a + b ≤ M) :
    I (a + b) < I a + I b :=
  map_add_lt_add_of_div_lt ha hb
    (h ⟨ha, by linarith⟩ ⟨by linarith, hab⟩ (by linarith))
    (h ⟨hb, by linarith⟩ ⟨by linarith, hab⟩ (by linarith)).le

/-- `I(x)/x` is strictly decreasing on `(0, ∞)` exactly when `I(θx) < θ I(x)` for all `x > 0` and
`θ > 1`. -/
theorem strictAntiOn_div_iff {I : ℝ → ℝ} :
    StrictAntiOn (fun x ↦ I x / x) (Ioi 0) ↔ ∀ x > 0, ∀ θ > 1, I (θ * x) < θ * I x := by
  constructor
  · intro h x hx θ hθ
    have hx' : 0 < θ * x := by positivity
    have := h (mem_Ioi.2 hx) (mem_Ioi.2 hx') (lt_mul_of_one_lt_left hx hθ)
    simp only [div_lt_div_iff₀ hx' hx] at this
    refine lt_of_mul_lt_mul_right (a := x) ?_ hx.le
    linarith
  · intro h x hx y hy hxy
    rw [mem_Ioi] at hx hy
    have := h x hx (y / x) ((one_lt_div hx).2 hxy)
    rw [div_mul_cancel₀ _ hx.ne'] at this
    simp only [div_lt_div_iff₀ hy hx]
    calc I y * x < y / x * I x * x := mul_lt_mul_of_pos_right this hx
      _ = I x * y := by field_simp

/-- For a power law `c x^k` with `c < 0` and `k > 1`, the quotient `c x^k / x` is strictly
decreasing on `(0, ∞)`. -/
theorem strictAntiOn_const_mul_rpow_div {c k : ℝ} (hc : c < 0) (hk : 1 < k) :
    StrictAntiOn (fun x : ℝ ↦ c * x ^ k / x) (Ioi 0) := by
  refine strictAntiOn_div_iff.2 fun x hx θ hθ ↦ ?_
  have hθ0 : 0 < θ := by linarith
  have h₁ : θ < θ ^ k := by
    simpa using Real.rpow_lt_rpow_of_exponent_lt hθ hk
  have h₂ := Real.rpow_pos_of_pos hx k
  rw [Real.mul_rpow hθ0.le (le_of_lt hx)]
  nlinarith [mul_pos (neg_pos.2 hc) h₂]

end TauCetiRoadmap.SolitaryWavesAndBlowUp
