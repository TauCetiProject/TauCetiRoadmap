/- Suggested forms only. The README specifies the mathematical scope.
Richard J. Reyes (2026), Independent Researcher, Wave Confinement Theory (WCT).
ORCID: 0009-0005-5975-8718. Adapted from wct-pde; retain LICENSE-source.txt. -/
import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.GCongr
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Operator.Basic

/-!
# Validated 2×2 block enclosure of an operator norm, and its certificate checker

This module provides a generic real inner product space operator-norm certificate.

**Block lemma (`block_norm_bound`).** Let `P` be an orthogonal projection, written only through
the relation `⟪P x, y - P y⟫ = 0`. Let `T` be linear and suppose the four blocks are bounded:

* `‖P T P x‖ ≤ a ‖P x‖` (trial block),
* `‖P T (x - P x)‖ ≤ c ‖x - P x‖` and `‖(1-P) T P x‖ ≤ b ‖P x‖` (couplings),
* `‖(1-P) T (x - P x)‖ ≤ d ‖x - P x‖` (**full complement**).

If `u ≥ 0` passes the exact 2×2 PSD test `u² I - MᵀM ⪰ 0` for `M = [[a, c], [b, d]]`, then
`‖T x‖ ≤ u ‖x‖` for every `x`.

**Enclosure (`norm_enclosure`).** If `T̃` satisfies that upper bound, has a unit vector with
`‖T̃ x‖ ≥ l`, and `‖T - T̃‖ ≤ ε` (the *global* map error: propagation, FFT, rounding,
Padé-to-exponential), then `l - ε ≤ ‖T‖ ≤ u + ε`.

**Checker.** A certificate is exactly seven rationals `(a, b, c, d, u, l, ε)`. `accept w raw` is
`true` iff the list has exactly seven entries, the four block bounds, upper bound and error are nonnegative, the PSD test holds,
`l ≤ u`, and `(u - l) + 2ε ≤ w`.
* `accept_sound`: acceptance plus the analytic premises gives the enclosure, with width `≤ w`.
* `reject_incomplete`, `reject_excess`, `reject_psd_failure`, `reject_negative`,
  `reject_wide`: incomplete, excess-field, corrupted, negative and too-wide certificates are
  rejected.

**What is *not* provided.** No production numbers. The premises (the block bounds, the lower
witness, and the global error `ε`) must come from **independently validated** computations
for the intended operator. Acceptance alone does not establish the analytic premises.
-/

namespace D4Certificates

open RealInnerProductSpace

/-- Exact 2×2 PSD test `u² I - MᵀM ⪰ 0` for `M = [[a, c], [b, d]]`. -/
def psdTest {K : Type*} [Field K] [LinearOrder K] (a b c d u : K) : Prop :=
  a ^ 2 + b ^ 2 ≤ u ^ 2 ∧ c ^ 2 + d ^ 2 ≤ u ^ 2 ∧
    (a * c + b * d) ^ 2 ≤ (u ^ 2 - a ^ 2 - b ^ 2) * (u ^ 2 - c ^ 2 - d ^ 2)

/-- A PSD 2×2 form is nonnegative. -/
theorem psd_form_nonneg {α β γ s t : ℝ} (hα : 0 ≤ α) (hγ : 0 ≤ γ) (hdet : β ^ 2 ≤ α * γ) :
    0 ≤ α * s ^ 2 - 2 * β * s * t + γ * t ^ 2 := by
  rcases hα.lt_or_eq with hpos | hzero
  · have key : α * (α * s ^ 2 - 2 * β * s * t + γ * t ^ 2) =
        (α * s - β * t) ^ 2 + (α * γ - β ^ 2) * t ^ 2 := by ring
    have : 0 ≤ α * (α * s ^ 2 - 2 * β * s * t + γ * t ^ 2) := by
      rw [key]; have := sq_nonneg (α * s - β * t); have := sq_nonneg t; nlinarith
    exact (mul_nonneg_iff_of_pos_left hpos).mp this
  · subst hzero
    have hβ : β = 0 := by nlinarith [sq_nonneg β]
    subst hβ; simp; positivity

/-- The quadratic bound behind the block lemma: under the PSD test,
`(a s + c t)² + (b s + d t)² ≤ u² (s² + t²)`. -/
theorem psd_quadratic_bound {a b c d u s t : ℝ} (h : psdTest a b c d u) :
    (a * s + c * t) ^ 2 + (b * s + d * t) ^ 2 ≤ u ^ 2 * (s ^ 2 + t ^ 2) := by
  obtain ⟨h1, h2, h3⟩ := h
  have hf := psd_form_nonneg (α := u ^ 2 - a ^ 2 - b ^ 2) (β := a * c + b * d)
    (γ := u ^ 2 - c ^ 2 - d ^ 2) (s := s) (t := t) (by linarith) (by linarith) h3
  nlinarith [hf]

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Pythagoras for an orthogonal splitting `y = P y + (y - P y)`. -/
theorem pythagoras_split (P : E →ₗ[ℝ] E) (hP : ∀ x y, ⟪P x, y - P y⟫ = 0) (y : E) :
    ‖y‖ ^ 2 = ‖P y‖ ^ 2 + ‖y - P y‖ ^ 2 := by
  have hy : y = P y + (y - P y) := by abel
  conv_lhs => rw [hy]
  rw [norm_add_sq_real, hP y y]
  ring

/-- **Block norm bound.** -/
theorem block_norm_bound (P T : E →ₗ[ℝ] E) (hP : ∀ x y, ⟪P x, y - P y⟫ = 0)
    {a b c d u : ℝ} (hu : 0 ≤ u)
    (h11 : ∀ x, ‖P (T (P x))‖ ≤ a * ‖P x‖)
    (h12 : ∀ x, ‖P (T (x - P x))‖ ≤ c * ‖x - P x‖)
    (h21 : ∀ x, ‖T (P x) - P (T (P x))‖ ≤ b * ‖P x‖)
    (h22 : ∀ x, ‖T (x - P x) - P (T (x - P x))‖ ≤ d * ‖x - P x‖)
    (hpsd : psdTest a b c d u) (x : E) : ‖T x‖ ≤ u * ‖x‖ := by
  set s := ‖P x‖
  set t := ‖x - P x‖
  have hsplit : T x = T (P x) + T (x - P x) := by
    rw [← map_add]; congr 1; abel
  have hPT : ‖P (T x)‖ ≤ a * s + c * t := by
    rw [hsplit, map_add]
    exact (norm_add_le _ _).trans (add_le_add (h11 x) (h12 x))
  have hQT : ‖T x - P (T x)‖ ≤ b * s + d * t := by
    have : T x - P (T x) =
        (T (P x) - P (T (P x))) + (T (x - P x) - P (T (x - P x))) := by
      rw [hsplit, map_add]; abel
    rw [this]
    exact (norm_add_le _ _).trans (add_le_add (h21 x) (h22 x))
  have hs0 : 0 ≤ s := norm_nonneg _
  have ht0 : 0 ≤ t := norm_nonneg _
  have hTx : ‖T x‖ ^ 2 ≤ (u * ‖x‖) ^ 2 := by
    rw [pythagoras_split P hP (T x), mul_pow, pythagoras_split P hP x]
    have e1 : ‖P (T x)‖ ^ 2 ≤ (a * s + c * t) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) hPT 2
    have e2 : ‖T x - P (T x)‖ ^ 2 ≤ (b * s + d * t) ^ 2 :=
      pow_le_pow_left₀ (norm_nonneg _) hQT 2
    have e3 := psd_quadratic_bound (s := s) (t := t) hpsd
    linarith
  exact (pow_le_pow_iff_left₀ (norm_nonneg _) (by positivity) two_ne_zero).mp hTx

/-- **Enclosure with a global map error.** -/
theorem norm_enclosure (T Tt : E →L[ℝ] E) {u l ε : ℝ} (hu : 0 ≤ u)
    (hup : ∀ x, ‖Tt x‖ ≤ u * ‖x‖) (heps : ‖T - Tt‖ ≤ ε)
    (hlow : ∃ x, ‖x‖ = 1 ∧ l ≤ ‖Tt x‖) :
    l - ε ≤ ‖T‖ ∧ ‖T‖ ≤ u + ε := by
  constructor
  · obtain ⟨x, hx, hl⟩ := hlow
    have h1 : ‖Tt x‖ ≤ ‖T x‖ + ‖(T - Tt) x‖ := by
      have : Tt x = T x - (T - Tt) x := by simp
      rw [this]; exact norm_sub_le _ _
    have h2 : ‖(T - Tt) x‖ ≤ ε := by
      have := (T - Tt).le_opNorm x; rw [hx, mul_one] at this; linarith
    have h3 : ‖T x‖ ≤ ‖T‖ := by
      have := T.le_opNorm x; rwa [hx, mul_one] at this
    linarith
  · have hTt : ‖Tt‖ ≤ u := ContinuousLinearMap.opNorm_le_bound _ hu hup
    calc ‖T‖ = ‖Tt + (T - Tt)‖ := by congr 1; abel
      _ ≤ ‖Tt‖ + ‖T - Tt‖ := norm_add_le _ _
      _ ≤ u + ε := add_le_add hTt heps

/-! ## Certificate format and checker -/

/-- A parsed certificate. -/
structure Cert where
  a : ℚ
  b : ℚ
  c : ℚ
  d : ℚ
  u : ℚ
  l : ℚ
  eps : ℚ
  deriving DecidableEq, Repr

/-- Strict parser: exactly seven entries, in the order `a, b, c, d, u, l, ε`. -/
def parse : List ℚ → Option Cert
  | [a, b, c, d, u, l, eps] => some ⟨a, b, c, d, u, l, eps⟩
  | _ => none

/-- Numerical acceptance conditions. -/
def Cert.ok (k : Cert) (w : ℚ) : Prop :=
  0 ≤ k.a ∧ 0 ≤ k.b ∧ 0 ≤ k.c ∧ 0 ≤ k.d ∧ 0 ≤ k.u ∧ 0 ≤ k.eps ∧
    psdTest k.a k.b k.c k.d k.u ∧ k.l ≤ k.u ∧ (k.u - k.l) + 2 * k.eps ≤ w

instance (k : Cert) (w : ℚ) : Decidable (k.ok w) := by
  unfold Cert.ok psdTest; infer_instance

/-- The checker. -/
def accept (w : ℚ) (raw : List ℚ) : Bool :=
  match parse raw with
  | some k => decide (k.ok w)
  | none => false

theorem parse_some_iff (raw : List ℚ) (k : Cert) :
    parse raw = some k ↔ raw = [k.a, k.b, k.c, k.d, k.u, k.l, k.eps] := by
  constructor
  · intro h
    match raw, h with
    | [a, b, c, d, u, l, eps], h => simp [parse] at h; subst h; rfl
  · rintro rfl; rfl

theorem parse_length {raw : List ℚ} {k : Cert} (h : parse raw = some k) : raw.length = 7 := by
  rw [(parse_some_iff raw k).mp h]; rfl

/-- Incomplete certificates are rejected. -/
theorem reject_incomplete (w : ℚ) (raw : List ℚ) (h : raw.length < 7) : accept w raw = false := by
  unfold accept
  cases hp : parse raw with
  | none => rfl
  | some k => exact absurd (parse_length hp) (by omega)

/-- Certificates with excess fields are rejected. -/
theorem reject_excess (w : ℚ) (raw : List ℚ) (h : 7 < raw.length) : accept w raw = false := by
  unfold accept
  cases hp : parse raw with
  | none => rfl
  | some k => exact absurd (parse_length hp) (by omega)

theorem accept_iff (w : ℚ) (raw : List ℚ) :
    accept w raw = true ↔ ∃ k, parse raw = some k ∧ k.ok w := by
  unfold accept
  cases hp : parse raw with
  | none => simp
  | some k => simp

/-- Corrupted certificates (failing the PSD test) are rejected. -/
theorem reject_psd_failure (w : ℚ) (k : Cert) (h : ¬ psdTest k.a k.b k.c k.d k.u) :
    accept w [k.a, k.b, k.c, k.d, k.u, k.l, k.eps] = false := by
  have hp : parse [k.a, k.b, k.c, k.d, k.u, k.l, k.eps] = some k := (parse_some_iff _ k).mpr rfl
  simp only [accept, hp, decide_eq_false_iff_not]
  exact fun hok => h hok.2.2.2.2.2.2.1

/-- A negative global error bound is rejected. -/
theorem reject_negative (w : ℚ) (k : Cert) (h : k.eps < 0) :
    accept w [k.a, k.b, k.c, k.d, k.u, k.l, k.eps] = false := by
  have hp : parse [k.a, k.b, k.c, k.d, k.u, k.l, k.eps] = some k := (parse_some_iff _ k).mpr rfl
  simp only [accept, hp, decide_eq_false_iff_not]
  exact fun hok => absurd hok.2.2.2.2.2.1 (not_le.mpr h)

/-- A certificate whose enclosure is wider than the declared target is rejected. -/
theorem reject_wide (w : ℚ) (k : Cert) (h : w < (k.u - k.l) + 2 * k.eps) :
    accept w [k.a, k.b, k.c, k.d, k.u, k.l, k.eps] = false := by
  have hp : parse [k.a, k.b, k.c, k.d, k.u, k.l, k.eps] = some k := (parse_some_iff _ k).mpr rfl
  simp only [accept, hp, decide_eq_false_iff_not]
  exact fun hok => absurd hok.2.2.2.2.2.2.2.2 (not_le.mpr h)

theorem psdTest_cast {a b c d u : ℚ} (h : psdTest a b c d u) :
    psdTest (a : ℝ) b c d u := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨?_, ?_, ?_⟩ <;> exact_mod_cast (by assumption)

/-- **Soundness of acceptance.** If the checker accepts, and the analytic premises hold for the
computed map `Tt` with the certificate's numbers, then the true operator norm lies in
`[l - ε, u + ε]`, an interval of width at most `w`. -/
theorem accept_sound (w : ℚ) (raw : List ℚ) (hacc : accept w raw = true)
    (P : E →ₗ[ℝ] E) (hP : ∀ x y, ⟪P x, y - P y⟫ = 0) (T Tt : E →L[ℝ] E) :
    ∃ k : Cert, parse raw = some k ∧
      ((∀ x, ‖P (Tt (P x))‖ ≤ k.a * ‖P x‖) →
        (∀ x, ‖P (Tt (x - P x))‖ ≤ k.c * ‖x - P x‖) →
        (∀ x, ‖Tt (P x) - P (Tt (P x))‖ ≤ k.b * ‖P x‖) →
        (∀ x, ‖Tt (x - P x) - P (Tt (x - P x))‖ ≤ k.d * ‖x - P x‖) →
        ‖T - Tt‖ ≤ k.eps →
        (∃ x, ‖x‖ = 1 ∧ (k.l : ℝ) ≤ ‖Tt x‖) →
        ((k.l : ℝ) - k.eps ≤ ‖T‖ ∧ ‖T‖ ≤ (k.u : ℝ) + k.eps) ∧
          ((k.u : ℝ) + k.eps) - ((k.l : ℝ) - k.eps) ≤ w) := by
  obtain ⟨k, hp, hok⟩ := (accept_iff w raw).mp hacc
  refine ⟨k, hp, fun h11 h12 h21 h22 heps hlow => ?_⟩
  obtain ⟨ha, hb, hc, hd, hu, he, hpsd, hlu, hw⟩ := hok
  have hpsdR := psdTest_cast hpsd
  have hup : ∀ x, ‖Tt x‖ ≤ (k.u : ℝ) * ‖x‖ :=
    block_norm_bound P (Tt : E →ₗ[ℝ] E) hP (by exact_mod_cast hu) h11 h12 h21 h22 hpsdR
  refine ⟨norm_enclosure T Tt (by exact_mod_cast hu) hup heps hlow, ?_⟩
  have : ((k.u - k.l) + 2 * k.eps : ℚ) ≤ w := hw
  have hR : ((k.u : ℝ) - k.l) + 2 * k.eps ≤ w := by exact_mod_cast this
  linarith

/-! ## Regression fixtures (evaluated by the kernel) -/

/-- A valid toy certificate: `a = 1, b = c = 0, d = 1/2, u = 1, l = 99/100, ε = 1/1000`. -/
example : accept (1 / 50) [1, 0, 0, 1 / 2, 1, 99 / 100, 1 / 1000] = true := by decide +kernel

/-- Corrupted: `u` too small for the trial block (`a = 1 > u = 9/10`). -/
example : accept (1 / 50) [1, 0, 0, 1 / 2, 9 / 10, 1 / 2, 1 / 1000] = false := by decide +kernel

/-- Corrupted: coupling too large for the PSD determinant test. -/
example : accept 1 [1, 1, 1, 1, 3 / 2, 1, 0] = false := by decide +kernel

/-- Incomplete and excess-field certificates. -/
example : accept 1 [1, 0, 0, 1 / 2, 1, 1] = false := by decide +kernel
example : accept 1 [1, 0, 0, 1 / 2, 1, 1, 0, 0] = false := by decide +kernel

/-- Too wide for the example tolerance `w = 1/1000`. -/
example : accept (1 / 1000) [1, 0, 0, 1 / 2, 1, 99 / 100, 1 / 1000] = false := by decide +kernel

end D4Certificates
open D4Certificates
example : accept 0 [1,0,0,1,1,1,0] = true := by norm_num [accept, parse, Cert.ok, psdTest]
example : accept 1 [1,0,0,1,1,1] = false := by norm_num [accept, parse, Cert.ok, psdTest]
example : accept 2 [1,1,1,1,1,0,0] = false := by norm_num [accept, parse, Cert.ok, psdTest]
example : accept 2 [1,0,0,1,1,-1,0] = true := by norm_num [accept, parse, Cert.ok, psdTest]
example : accept 0 [1,0,0,1,1,1,1] = false := by norm_num [accept, parse, Cert.ok, psdTest]
example : accept 2 [1,0,0,1,1,1,-1] = false := by norm_num [accept, parse, Cert.ok, psdTest]
