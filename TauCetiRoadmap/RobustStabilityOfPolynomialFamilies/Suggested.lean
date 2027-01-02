import Mathlib

/-!
# Robust stability of polynomial families: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states suggested forms of the
roadmap's definitions and theorems against the pinned Mathlib, each theorem with `sorry` and every
definition with a real body.

A polynomial is written through its coefficients from the constant term up, `p.coeff k` being the
coefficient of `X ^ k`. Hurwitz stability of a real polynomial is the predicate of
RouthHurwitzAndStablePolynomials, copied verbatim below together with its positive pairs. The
headlines are the boundary crossing theorem with a degree drop at the endpoint
(`forall_isComplexHurwitzStable_or_exists_isRoot`), the segment lemma
(`forall_isHurwitzStable_segment_iff`), the two tube lemmas for positive pairs
(`isPositivePair_of_le_of_le_right`, `isPositivePair_of_le_of_le_left`), Kharitonov's theorem with
a degree drop (`forall_mem_intervalFamily_isHurwitzStable_iff`) and Kharitonov's eight-polynomial
theorem for complex interval families
(`forall_mem_complexIntervalFamily_isComplexHurwitzStable_iff`).
-/

noncomputable section

open Polynomial Complex

namespace TauCetiRoadmap.RobustStabilityOfPolynomialFamilies

/-! ## Conventions: copied from RouthHurwitzAndStablePolynomials -/

/-- Conventions (copied verbatim from RouthHurwitzAndStablePolynomials 1.1) A real polynomial is
Hurwitz stable when every complex root has negative real part. The zero polynomial is not Hurwitz
stable, since every complex number is a root of it. -/
def IsHurwitzStable (p : ℝ[X]) : Prop :=
  ∀ z : ℂ, (p.map (algebraMap ℝ ℂ)).IsRoot z → z.re < 0

/-- Conventions (copied verbatim from RouthHurwitzAndStablePolynomials 3.1) `(h, g)` is a positive
pair: the leading coefficients have the same sign, and the roots of `h` and `g` are real, simple,
negative and alternate, the largest being a root of `h`. With `N = natDegree h + natDegree g`,
there are `N` negative reals `x₀ < ⋯ < x_(N-1)` such that `x_i` is a root of `h` when `N - 1 - i`
is even and a root of `g` otherwise. -/
def IsPositivePair (h g : ℝ[X]) : Prop :=
  0 < h.leadingCoeff * g.leadingCoeff ∧
    ∃ x : Fin (h.natDegree + g.natDegree) → ℝ, StrictMono x ∧ (∀ i, x i < 0) ∧
      ∀ i : Fin (h.natDegree + g.natDegree),
        (if Even (h.natDegree + g.natDegree - 1 - i) then h else g).IsRoot (x i)

/-! ## Layer 1: stability along paths and on the imaginary axis -/

/-- 1.1 A complex polynomial is Hurwitz stable when every root has negative real part; the zero
polynomial is not. A real polynomial `p` is Hurwitz stable exactly when `p.map (algebraMap ℝ ℂ)`
is, by definition. -/
def IsComplexHurwitzStable (p : ℂ[X]) : Prop :=
  ∀ z : ℂ, p.IsRoot z → z.re < 0

/-- 1.1 (Boundary crossing with a degree drop at the endpoint) Let `p t` be complex polynomials
of degree at most `n` whose coefficients depend continuously on `t ∈ [a, b]`, with nonzero
coefficient of `X ^ n` for `t ∈ [a, b)`. If `p a` is Hurwitz stable, then either every `p t` is,
or some `p t` with `a < t ≤ b` has a root on the imaginary axis. -/
theorem forall_isComplexHurwitzStable_or_exists_isRoot {p : ℝ → ℂ[X]} {a b : ℝ} {n : ℕ}
    (hdeg : ∀ t ∈ Set.Icc a b, (p t).natDegree ≤ n)
    (hcont : ∀ k ≤ n, ContinuousOn (fun t => (p t).coeff k) (Set.Icc a b))
    (hlead : ∀ t ∈ Set.Ico a b, (p t).coeff n ≠ 0) (ha : IsComplexHurwitzStable (p a)) :
    (∀ t ∈ Set.Icc a b, IsComplexHurwitzStable (p t)) ∨
      ∃ t ∈ Set.Ioc a b, ∃ ω : ℝ, (p t).IsRoot (ω * I) := by
  sorry

/-- 1.2 The real polynomial whose value at a real `ω` is the real part of `p (ω i)`. -/
def axisRe (p : ℂ[X]) : ℝ[X] :=
  p.sum fun k c => C (c * I ^ k).re * X ^ k

/-- 1.2 The real polynomial whose value at a real `ω` is the imaginary part of `p (ω i)`. -/
def axisIm (p : ℂ[X]) : ℝ[X] :=
  p.sum fun k c => C (c * I ^ k).im * X ^ k

/-- 1.2 `p (ω i) = axisRe p (ω) + axisIm p (ω) i` for real `ω`. -/
theorem eval_ofReal_mul_I (p : ℂ[X]) (ω : ℝ) :
    p.eval (ω * I) = (((axisRe p).eval ω : ℝ) : ℂ) + (((axisIm p).eval ω : ℝ) : ℂ) * I := by
  sorry

/-- 1.2 (Wronskian on the imaginary axis) If `p` is a complex Hurwitz stable polynomial of degree
at least one, the Wronskian `h g' - h' g` of `h = axisRe p` and `g = axisIm p` is positive at
every real point. -/
theorem wronskian_axisRe_axisIm_pos {p : ℂ[X]} (hp : IsComplexHurwitzStable p)
    (hn : 1 ≤ p.natDegree) (ω : ℝ) :
    0 < (wronskian (axisRe p) (axisIm p)).eval ω := by
  sorry

/-- 1.3 (Segment lemma) Let `p` and `q` be real Hurwitz stable polynomials whose leading
coefficients have the same sign. Every `(1 - s) p + s q` with `s ∈ [0, 1]` is Hurwitz stable
exactly when there is no `ω > 0` at which, with `P = p (ω i)` and `Q = q (ω i)`,
`Re P Im Q - Re Q Im P = 0`, `Re P Re Q ≤ 0` and `Im P Im Q ≤ 0`. -/
theorem forall_isHurwitzStable_segment_iff {p q : ℝ[X]} (hp : IsHurwitzStable p)
    (hq : IsHurwitzStable q) (hlc : 0 < p.leadingCoeff * q.leadingCoeff) :
    (∀ s ∈ Set.Icc (0 : ℝ) 1, IsHurwitzStable (C (1 - s) * p + C s * q)) ↔
      ¬ ∃ ω : ℝ, 0 < ω ∧
        ((p.map (algebraMap ℝ ℂ)).eval (ω * I)).re * ((q.map (algebraMap ℝ ℂ)).eval (ω * I)).im -
            ((q.map (algebraMap ℝ ℂ)).eval (ω * I)).re *
              ((p.map (algebraMap ℝ ℂ)).eval (ω * I)).im = 0 ∧
          ((p.map (algebraMap ℝ ℂ)).eval (ω * I)).re *
              ((q.map (algebraMap ℝ ℂ)).eval (ω * I)).re ≤ 0 ∧
          ((p.map (algebraMap ℝ ℂ)).eval (ω * I)).im *
              ((q.map (algebraMap ℝ ℂ)).eval (ω * I)).im ≤ 0 := by
  sorry

/-! ## Layer 2: real interval families -/

/-- 2.1 The real interval family: real polynomials of degree at most `n` whose coefficient of
`X ^ k` lies in `[lo k, hi k]` for every `k ≤ n`. -/
def intervalFamily (n : ℕ) (lo hi : ℕ → ℝ) : Set ℝ[X] :=
  {p | p.natDegree ≤ n ∧ ∀ k ≤ n, lo k ≤ p.coeff k ∧ p.coeff k ≤ hi k}

/-- 2.1 The vertex of the coefficient box that takes the upper bound `hi k` at the positions `k`
with `k % 4 ∈ S` and the lower bound `lo k` elsewhere. -/
def boxVertex (n : ℕ) (lo hi : ℕ → ℝ) (S : Finset ℕ) : ℝ[X] :=
  ∑ k ∈ Finset.range (n + 1), C (if k % 4 ∈ S then hi k else lo k) * X ^ k

/-- 2.1 The four Kharitonov polynomials `K₁, K₂, K₃, K₄` (indices `0, 1, 2, 3`), whose
coefficients follow the patterns `lo lo hi hi`, `lo hi hi lo`, `hi lo lo hi`, `hi hi lo lo`
repeated with period four from the constant term. -/
def kharitonov (n : ℕ) (lo hi : ℕ → ℝ) : Fin 4 → ℝ[X] :=
  ![boxVertex n lo hi {2, 3}, boxVertex n lo hi {1, 2}, boxVertex n lo hi {0, 3},
    boxVertex n lo hi {0, 1}]

/-- 2.1 The interval family is convex. -/
theorem convex_intervalFamily (n : ℕ) (lo hi : ℕ → ℝ) : Convex ℝ (intervalFamily n lo hi) := by
  sorry

/-- 2.1 When `lo k ≤ hi k` for every `k ≤ n`, every vertex of the box, in particular every
Kharitonov polynomial, belongs to the family. -/
theorem boxVertex_mem_intervalFamily {n : ℕ} {lo hi : ℕ → ℝ} (hlh : ∀ k ≤ n, lo k ≤ hi k)
    (S : Finset ℕ) : boxVertex n lo hi S ∈ intervalFamily n lo hi := by
  sorry

/-- 2.2 (Kharitonov rectangle) When `lo k ≤ hi k` for every `k ≤ n` and `ω ≥ 0`, the values
`p (ω i)` of the members of the family fill the axis-parallel rectangle whose lower-left corner
is `K₁ (ω i)` and whose upper-right corner is `K₄ (ω i)`. -/
theorem image_eval_intervalFamily {n : ℕ} {lo hi : ℕ → ℝ} (hlh : ∀ k ≤ n, lo k ≤ hi k) {ω : ℝ}
    (hω : 0 ≤ ω) :
    (fun p : ℝ[X] => (p.map (algebraMap ℝ ℂ)).eval (ω * I)) '' intervalFamily n lo hi =
      Set.Icc (((kharitonov n lo hi 0).map (algebraMap ℝ ℂ)).eval (ω * I)).re
          (((kharitonov n lo hi 3).map (algebraMap ℝ ℂ)).eval (ω * I)).re ×ℂ
        Set.Icc (((kharitonov n lo hi 0).map (algebraMap ℝ ℂ)).eval (ω * I)).im
          (((kharitonov n lo hi 3).map (algebraMap ℝ ℂ)).eval (ω * I)).im := by
  sorry

/-- 2.3 (Tube lemma, odd parts) If `(h, g₁)` and `(h, g₂)` are positive pairs and
`g₁ x ≤ g x ≤ g₂ x` for every `x ≤ 0`, then `(h, g)` is a positive pair. -/
theorem isPositivePair_of_le_of_le_right {h g₁ g₂ g : ℝ[X]} (hp₁ : IsPositivePair h g₁)
    (hp₂ : IsPositivePair h g₂) (hg : ∀ x ≤ 0, g₁.eval x ≤ g.eval x ∧ g.eval x ≤ g₂.eval x) :
    IsPositivePair h g := by
  sorry

/-- 2.3 (Tube lemma, even parts) If `(h₁, g)` and `(h₂, g)` are positive pairs and
`h₁ x ≤ h x ≤ h₂ x` for every `x ≤ 0`, then `(h, g)` is a positive pair. -/
theorem isPositivePair_of_le_of_le_left {h₁ h₂ h g : ℝ[X]} (hp₁ : IsPositivePair h₁ g)
    (hp₂ : IsPositivePair h₂ g) (hh : ∀ x ≤ 0, h₁.eval x ≤ h.eval x ∧ h.eval x ≤ h₂.eval x) :
    IsPositivePair h g := by
  sorry

/-- 2.4 (Kharitonov's theorem with a degree drop) Let `n ≥ 1`, `lo k ≤ hi k` for every `k ≤ n`,
and `lo n ≠ 0` or `hi n ≠ 0`. Every member of the interval family is Hurwitz stable exactly when
the four Kharitonov polynomials are. -/
theorem forall_mem_intervalFamily_isHurwitzStable_iff {n : ℕ} {lo hi : ℕ → ℝ} (hn : 1 ≤ n)
    (hlh : ∀ k ≤ n, lo k ≤ hi k) (hlead : lo n ≠ 0 ∨ hi n ≠ 0) :
    (∀ p ∈ intervalFamily n lo hi, IsHurwitzStable p) ↔
      ∀ j, IsHurwitzStable (kharitonov n lo hi j) := by
  sorry

/-! ## Layer 3: complex interval families -/

/-- 3.1 The complex interval family: complex polynomials of degree at most `n` whose coefficient
of `X ^ k` has real part in `[(lo k).re, (hi k).re]` and imaginary part in
`[(lo k).im, (hi k).im]` for every `k ≤ n`. -/
def complexIntervalFamily (n : ℕ) (lo hi : ℕ → ℂ) : Set ℂ[X] :=
  {p | p.natDegree ≤ n ∧ ∀ k ≤ n, (lo k).re ≤ (p.coeff k).re ∧ (p.coeff k).re ≤ (hi k).re ∧
    (lo k).im ≤ (p.coeff k).im ∧ (p.coeff k).im ≤ (hi k).im}

/-- 3.1 The vertex of the complex coefficient box whose coefficient of `X ^ k` takes the upper
real bound when `k % 4 ∈ S` and the upper imaginary bound when `k % 4 ∈ T`, the lower bounds
otherwise. -/
def complexBoxVertex (n : ℕ) (lo hi : ℕ → ℂ) (S T : Finset ℕ) : ℂ[X] :=
  ∑ k ∈ Finset.range (n + 1),
    C (⟨if k % 4 ∈ S then (hi k).re else (lo k).re,
      if k % 4 ∈ T then (hi k).im else (lo k).im⟩ : ℂ) * X ^ k

/-- 3.1 The four positive Kharitonov polynomials `K₁⁺, …, K₄⁺` (indices `0, …, 3`). -/
def complexKharitonovPos (n : ℕ) (lo hi : ℕ → ℂ) : Fin 4 → ℂ[X] :=
  ![complexBoxVertex n lo hi {2, 3} {1, 2}, complexBoxVertex n lo hi {1, 2} {0, 1},
    complexBoxVertex n lo hi {0, 3} {2, 3}, complexBoxVertex n lo hi {0, 1} {0, 3}]

/-- 3.1 The four negative Kharitonov polynomials `K₁⁻, …, K₄⁻` (indices `0, …, 3`). -/
def complexKharitonovNeg (n : ℕ) (lo hi : ℕ → ℂ) : Fin 4 → ℂ[X] :=
  ![complexBoxVertex n lo hi {1, 2} {2, 3}, complexBoxVertex n lo hi {2, 3} {0, 3},
    complexBoxVertex n lo hi {0, 1} {1, 2}, complexBoxVertex n lo hi {0, 3} {0, 1}]

/-- 3.1 The complex interval family is convex. -/
theorem convex_complexIntervalFamily (n : ℕ) (lo hi : ℕ → ℂ) :
    Convex ℝ (complexIntervalFamily n lo hi) := by
  sorry

/-- 3.1 When the bounds are ordered, every vertex of the complex box, in particular every
positive and negative Kharitonov polynomial, belongs to the family. -/
theorem complexBoxVertex_mem_complexIntervalFamily {n : ℕ} {lo hi : ℕ → ℂ}
    (hlh : ∀ k ≤ n, (lo k).re ≤ (hi k).re ∧ (lo k).im ≤ (hi k).im) (S T : Finset ℕ) :
    complexBoxVertex n lo hi S T ∈ complexIntervalFamily n lo hi := by
  sorry

/-- 3.1 (Complex Kharitonov rectangle, `ω ≥ 0`) When the bounds are ordered, the values
`p (ω i)` of the members fill the axis-parallel rectangle with lower-left corner `K₁⁺ (ω i)` and
upper-right corner `K₄⁺ (ω i)`. -/
theorem image_eval_complexIntervalFamily_of_nonneg {n : ℕ} {lo hi : ℕ → ℂ}
    (hlh : ∀ k ≤ n, (lo k).re ≤ (hi k).re ∧ (lo k).im ≤ (hi k).im) {ω : ℝ} (hω : 0 ≤ ω) :
    (fun p : ℂ[X] => p.eval (ω * I)) '' complexIntervalFamily n lo hi =
      Set.Icc ((complexKharitonovPos n lo hi 0).eval (ω * I)).re
          ((complexKharitonovPos n lo hi 3).eval (ω * I)).re ×ℂ
        Set.Icc ((complexKharitonovPos n lo hi 0).eval (ω * I)).im
          ((complexKharitonovPos n lo hi 3).eval (ω * I)).im := by
  sorry

/-- 3.1 (Complex Kharitonov rectangle, `ω ≤ 0`) The same with the negative Kharitonov
polynomials. -/
theorem image_eval_complexIntervalFamily_of_nonpos {n : ℕ} {lo hi : ℕ → ℂ}
    (hlh : ∀ k ≤ n, (lo k).re ≤ (hi k).re ∧ (lo k).im ≤ (hi k).im) {ω : ℝ} (hω : ω ≤ 0) :
    (fun p : ℂ[X] => p.eval (ω * I)) '' complexIntervalFamily n lo hi =
      Set.Icc ((complexKharitonovNeg n lo hi 0).eval (ω * I)).re
          ((complexKharitonovNeg n lo hi 3).eval (ω * I)).re ×ℂ
        Set.Icc ((complexKharitonovNeg n lo hi 0).eval (ω * I)).im
          ((complexKharitonovNeg n lo hi 3).eval (ω * I)).im := by
  sorry

/-- 3.2 (Kharitonov's theorem for complex interval families) When the bounds are ordered and the
box of leading coefficients does not contain `0`, every member of the complex interval family is
Hurwitz stable exactly when the eight Kharitonov polynomials are. -/
theorem forall_mem_complexIntervalFamily_isComplexHurwitzStable_iff {n : ℕ} {lo hi : ℕ → ℂ}
    (hlh : ∀ k ≤ n, (lo k).re ≤ (hi k).re ∧ (lo k).im ≤ (hi k).im)
    (hlead : ¬ ((lo n).re ≤ 0 ∧ 0 ≤ (hi n).re ∧ (lo n).im ≤ 0 ∧ 0 ≤ (hi n).im)) :
    (∀ p ∈ complexIntervalFamily n lo hi, IsComplexHurwitzStable p) ↔
      ∀ j, IsComplexHurwitzStable (complexKharitonovPos n lo hi j) ∧
        IsComplexHurwitzStable (complexKharitonovNeg n lo hi j) := by
  sorry

end TauCetiRoadmap.RobustStabilityOfPolynomialFamilies
