/- Suggested forms only. The README specifies the mathematical scope.
New coefficient-independent proof based on Richard J. Reyes, WCT research, F06,
tangent_square_identity (2026-10-26). ORCID 0009-0005-5975-8718. AI-assisted. -/
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

namespace QuadraticRootEnvelopes

def disc (b g c x : ℝ) : ℝ := c + 2 * g * x - b * x ^ 2

theorem tangent_gap {a b g c x y : ℝ}
    (hx : 0 ≤ disc b g c x) (hy : 0 ≤ disc b g c y)
    (hs : a * Real.sqrt (disc b g c y) = g - b * y) :
    (Real.sqrt (disc b g c y) + a * (x - y)) ^ 2 - Real.sqrt (disc b g c x) ^ 2 =
      (a ^ 2 + b) * (x - y) ^ 2 := by
  rw [add_sq, Real.sq_sqrt hx, Real.sq_sqrt hy]
  unfold disc at *
  linear_combination 2 * (x - y) * hs

theorem strict_min {a b g c x y : ℝ} (hb : 0 < b)
    (hx : 0 ≤ disc b g c x) (hy : 0 ≤ disc b g c y)
    (hs : a * Real.sqrt (disc b g c y) = g - b * y)
    (ht : 0 ≤ Real.sqrt (disc b g c y) + a * (x - y)) (hne : x ≠ y) :
    a * y - Real.sqrt (disc b g c y) < a * x - Real.sqrt (disc b g c x) := by
  have hp : 0 < (a ^ 2 + b) * (x - y) ^ 2 :=
    mul_pos (add_pos_of_nonneg_of_pos (sq_nonneg _) hb) (sq_pos_of_ne_zero (sub_ne_zero.mpr hne))
  rw [← tangent_gap hx hy hs] at hp
  have hlt := lt_of_pow_lt_pow_left₀ 2 ht (sub_pos.mp hp)
  linarith


/-- The discriminant domain is a closed interval with its centre at g/b. -/
theorem disc_domain {b g c x : ℝ} (hb : 0 < b) :
    0 ≤ disc b g c x ↔ (b * x - g)^2 ≤ g^2 + b*c := by
  unfold disc
  constructor <;> intro h
  · nlinarith [mul_nonneg hb.le h]
  · by_contra hh
    push Not at hh
    nlinarith [mul_neg_of_pos_of_neg hb hh]

/-- The exact stationary point of the affine-minus-square-root envelope. -/
noncomputable def stationaryPoint (a b g c : ℝ) : ℝ :=
  (g - a * Real.sqrt ((g^2+b*c)/(a^2+b))) / b

theorem stationaryPoint_disc {a b g c : ℝ} (hb : 0 < b) (hc : 0 < c) :
    disc b g c (stationaryPoint a b g c) = (g^2+b*c)/(a^2+b) := by
  have hab : 0 < a^2+b := by positivity
  have hratio : 0 < (g^2+b*c)/(a^2+b) := by positivity
  have hR := Real.sq_sqrt hratio.le
  unfold disc stationaryPoint
  field_simp [hb.ne', hab.ne'] at *
  nlinarith

theorem stationaryPoint_stationary {a b g c : ℝ} (hb : 0 < b) (hc : 0 < c) :
    a * Real.sqrt (disc b g c (stationaryPoint a b g c)) =
      g - b * stationaryPoint a b g c := by
  rw [stationaryPoint_disc hb hc]
  unfold stationaryPoint
  field_simp
  ring

/-- On the entire real domain, the supporting line at the stationary point is positive. -/
theorem stationaryPoint_tangent_pos {a b g c x : ℝ} (hb : 0 < b) (hc : 0 < c)
    (hx : 0 ≤ disc b g c x) :
    0 < Real.sqrt (disc b g c (stationaryPoint a b g c)) +
      a * (x - stationaryPoint a b g c) := by
  set r := Real.sqrt ((g^2+b*c)/(a^2+b)) with hr
  have hratio : 0 < (g^2+b*c)/(a^2+b) := by positivity
  have hrp : 0 < r := Real.sqrt_pos.2 hratio
  have hab : 0 < a^2+b := by positivity
  have hr2 : r^2 * (a^2+b) = g^2+b*c := by
    rw [hr, Real.sq_sqrt hratio.le, div_mul_cancel₀ _ hab.ne']
  have hx2 := (disc_domain hb).mp hx
  have hlt : (a * (b*x-g))^2 < ((a^2+b)*r)^2 := by
    have h1 := mul_le_mul_of_nonneg_left hx2 (sq_nonneg a)
    have h2 : 0 < b * (g^2 + b*c) := by positivity
    nlinarith [sq_nonneg (b*x-g), mul_pos hb (sq_pos_of_ne_zero hrp.ne')]
  have habr : 0 < (a^2+b)*r := mul_pos hab hrp
  have hneg : -( (a^2+b)*r) < a*(b*x-g) := by
    by_contra h
    push Not at h
    have h' : ((a^2+b)*r)^2 ≤ (a*(b*x-g))^2 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ (a^2+b)*r-a*(b*x-g) by linarith)]
    linarith
  rw [stationaryPoint_disc hb hc, ← hr]
  unfold stationaryPoint
  rw [← hr]
  apply (mul_pos_iff_of_pos_left hb).mp
  calc
    0 < (a^2+b)*r + a*(b*x-g) := by linarith
    _ = b * (r + a * (x - (g - a*r)/b)) := by field_simp; ring

/-- Global strict comparison on the entire discriminant domain; no separate sign assumption. -/
theorem stationaryPoint_unique_min {a b g c x : ℝ} (hb : 0 < b) (hc : 0 < c)
    (hx : 0 ≤ disc b g c x) (hne : x ≠ stationaryPoint a b g c) :
    a * stationaryPoint a b g c - Real.sqrt (disc b g c (stationaryPoint a b g c)) <
      a * x - Real.sqrt (disc b g c x) := by
  apply strict_min hb hx
  · rw [stationaryPoint_disc hb hc]
    positivity
  · exact stationaryPoint_stationary hb hc
  · exact (stationaryPoint_tangent_pos hb hc hx).le
  · exact hne

/-- Exact value of the affine envelope at the stationary point. -/
theorem stationaryPoint_value {a b g c : ℝ} (hb : 0 < b) (hc : 0 < c) :
    a * stationaryPoint a b g c - Real.sqrt (disc b g c (stationaryPoint a b g c)) =
      (a*g - Real.sqrt ((a^2+b)*(g^2+b*c)))/b := by
  rw [stationaryPoint_disc hb hc]
  have hab : 0 < a^2+b := by positivity
  have hr : 0 < g^2+b*c := by positivity
  have he : Real.sqrt ((a^2+b)*(g^2+b*c)) =
      (a^2+b) * Real.sqrt ((g^2+b*c)/(a^2+b)) := by
    rw [Real.sqrt_mul hab.le, Real.sqrt_div hr.le]
    have hs := Real.sqrt_pos.2 hab
    field_simp
    exact Real.sq_sqrt hab.le
  rw [he]
  unfold stationaryPoint
  field_simp
  ring



/-- At or below the initial-slope threshold, zero strictly minimizes the envelope
on the nonnegative real domain. -/
theorem zero_unique_min_of_slope {a b g c x : ℝ} (hb : 0 < b) (hc : 0 < c)
    (hSlope : g ≤ a * Real.sqrt c) (hx : 0 ≤ disc b g c x) (hxpos : 0 < x) :
    -Real.sqrt c < a*x - Real.sqrt (disc b g c x) := by
  have hs : 0 < Real.sqrt c := Real.sqrt_pos.2 hc
  have hsq := Real.sq_sqrt hc.le
  have hline : 0 ≤ Real.sqrt c + (g / Real.sqrt c) * x := by
    apply (mul_nonneg_iff_of_pos_left hs).mp
    have he : Real.sqrt c * (Real.sqrt c + (g / Real.sqrt c) * x) = c + g*x := by
      field_simp
      nlinarith [hsq]
    rw [he]
    unfold disc at hx
    nlinarith [mul_nonneg hb.le (sq_nonneg x)]
  have hdisc0 : 0 ≤ disc b g c 0 := by simpa [disc] using hc.le
  have hstat : (g / Real.sqrt c) * Real.sqrt (disc b g c 0) = g - b*0 := by
    simp [disc, hs.ne']
  have hmin := strict_min hb hx hdisc0 hstat (by simpa [disc] using hline) hxpos.ne'
  have hcomp : g / Real.sqrt c ≤ a := (div_le_iff₀ hs).mpr hSlope
  simp [disc] at hmin
  unfold disc
  nlinarith [mul_le_mul_of_nonneg_right hcomp hxpos.le]



/-- The stationary point is positive exactly above the sharp initial-slope threshold. -/
theorem stationaryPoint_pos_iff {a b g c : ℝ} (hb : 0 < b) (hc : 0 < c) :
    0 < stationaryPoint a b g c ↔ a * Real.sqrt c < g := by
  set r := Real.sqrt ((g^2+b*c)/(a^2+b)) with hr
  set s := Real.sqrt c with hs
  have hab : 0 < a^2+b := by positivity
  have hp : 0 < r := Real.sqrt_pos.2 (by positivity)
  have hsp : 0 < s := Real.sqrt_pos.2 hc
  have hr2 : r^2*(a^2+b) = g^2+b*c := by
    rw [hr, Real.sq_sqrt (by positivity), div_mul_cancel₀ _ hab.ne']
  have hs2 : s^2 = c := Real.sq_sqrt hc.le
  have hrel : (g^2-(a*r)^2)*(a^2+b) = b*(g^2-(a*s)^2) := by
    calc
      (g^2-(a*r)^2)*(a^2+b) =
          g^2*(a^2+b)-a^2*(r^2*(a^2+b)) := by ring
      _ = b*(g^2-(a*s)^2) := by rw [hr2]; rw [mul_pow, hs2]; ring
  unfold stationaryPoint
  rw [← hr, div_pos_iff_of_pos_right hb, sub_pos]
  by_cases ha : 0 ≤ a
  · by_cases hg : 0 ≤ g
    · have har : 0 ≤ a*r := mul_nonneg ha hp.le
      have has : 0 ≤ a*s := mul_nonneg ha hsp.le
      have H : (a*r < g) ↔ (a*r)^2 < g^2 := by
        exact (sq_lt_sq₀ har hg).symm
      have J : (a*s < g) ↔ (a*s)^2 < g^2 := by
        exact (sq_lt_sq₀ has hg).symm
      rw [H,J]
      constructor <;> intro h
      · have hpos := mul_pos (sub_pos.mpr h) hab
        rw [hrel] at hpos
        exact sub_pos.mp ((mul_pos_iff_of_pos_left hb).mp hpos)
      · have hpos := mul_pos hb (sub_pos.mpr h)
        rw [← hrel] at hpos
        exact sub_pos.mp ((mul_pos_iff_of_pos_right hab).mp hpos)
    · have har : 0 ≤ a*r := mul_nonneg ha hp.le
      have has : 0 ≤ a*s := mul_nonneg ha hsp.le
      constructor <;> intro h <;> linarith
  · have han : a < 0 := lt_of_not_ge ha
    by_cases hg : 0 ≤ g
    · have har : a*r < 0 := mul_neg_of_neg_of_pos han hp
      have has : a*s < 0 := mul_neg_of_neg_of_pos han hsp
      constructor <;> intro h <;> linarith
    · have hgn : g < 0 := lt_of_not_ge hg
      have har : a*r < 0 := mul_neg_of_neg_of_pos han hp
      have has : a*s < 0 := mul_neg_of_neg_of_pos han hsp
      have H : (a*r < g) ↔ g^2 < (a*r)^2 := by
        have := sq_lt_sq₀ (neg_nonneg.mpr hgn.le) (neg_nonneg.mpr har.le)
        simpa [neg_sq] using this.symm
      have J : (a*s < g) ↔ g^2 < (a*s)^2 := by
        have := sq_lt_sq₀ (neg_nonneg.mpr hgn.le) (neg_nonneg.mpr has.le)
        simpa [neg_sq] using this.symm
      rw [H,J]
      constructor <;> intro h
      · have hneg := mul_neg_of_neg_of_pos (sub_neg.mpr h) hab
        rw [hrel] at hneg
        by_contra hh
        push Not at hh
        nlinarith [mul_nonneg hb.le (sub_nonneg.mpr hh)]
      · have hneg := mul_neg_of_pos_of_neg hb (sub_neg.mpr h)
        rw [← hrel] at hneg
        by_contra hh
        push Not at hh
        nlinarith [mul_nonneg (sub_nonneg.mpr hh) hab.le]


end QuadraticRootEnvelopes
#print axioms QuadraticRootEnvelopes.tangent_gap
#print axioms QuadraticRootEnvelopes.strict_min

#print axioms QuadraticRootEnvelopes.disc_domain
#print axioms QuadraticRootEnvelopes.stationaryPoint_disc
#print axioms QuadraticRootEnvelopes.stationaryPoint_stationary
#print axioms QuadraticRootEnvelopes.stationaryPoint_tangent_pos
#print axioms QuadraticRootEnvelopes.stationaryPoint_unique_min
#print axioms QuadraticRootEnvelopes.stationaryPoint_value

#print axioms QuadraticRootEnvelopes.zero_unique_min_of_slope

#print axioms QuadraticRootEnvelopes.stationaryPoint_pos_iff
