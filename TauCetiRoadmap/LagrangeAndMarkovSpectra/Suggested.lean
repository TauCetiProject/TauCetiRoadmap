import Mathlib
import TauCeti.NumberTheory.BinaryQuadraticForm.Basic
import TauCeti.NumberTheory.Markoff.Basic
import TauCeti.NumberTheory.DiophantineApproximation.BadlyApproximable

/-!
# Lagrange and Markov spectra: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its targets
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the definitions they
need; every definition has a real body. The partial quotients `partQuot` (RotationDiscrepancy
1.1) and the convergent data `convNum`, `convDen`, `convErr` (Equidistribution, Layer 3,
namespace `ContFrac`) are copied verbatim below, because a `Suggested.lean` imports no roadmap
module; binary quadratic forms are Tau Ceti's `TauCeti.BinaryQuadraticForm`.

Values are taken in `ℝ≥0∞`, where `0⁻¹ = ⊤`; a spectrum is the set of FINITE values, as a subset
of `ℝ`. The Lagrange value of a rational number is `⊤` (junk; it is excluded from the spectrum by
`Irrational`). A form with a nonzero integer zero is excluded from the Markov spectrum by
`IsAdmissibleForm`; its `markovValue` is `⊤` (or `0` if its discriminant is not positive).
-/

noncomputable section

open Filter Topology Set
open scoped ENNReal MatrixGroups

namespace TauCetiRoadmap.LagrangeAndMarkovSpectra

/-! ## Supplier definitions, copied verbatim -/

/-- 1.1 The partial quotient `a_{k+1}` of `ξ` as a natural number; `0` once the continued
fraction has terminated. (Copied verbatim from RotationDiscrepancy 1.1; to be replaced by that
roadmap's or Tau Ceti's declaration.) -/
def partQuot (ξ : ℝ) (k : ℕ) : ℕ :=
  ⌊((GenContFract.of ξ).partDens.get? k).getD 0⌋₊

/-- **Layer 3.** The integer numerator `pₙ` of the `n`-th convergent of a real number, so that
`((convNum ξ n : ℤ) : ℝ) = (GenContFract.of ξ).nums n`. (Copied verbatim from Equidistribution,
Layer 3, `ContFrac.convNum`; to be replaced by that roadmap's or Tau Ceti's declaration.) -/
noncomputable def convNum (ξ : ℝ) (n : ℕ) : ℤ :=
  (Real.convergent ξ n).num

/-- **Layer 3.** The natural-number denominator `qₙ` of the `n`-th convergent of a real number,
so that `((convDen ξ n : ℕ) : ℝ) = (GenContFract.of ξ).dens n` and `convDen ξ 0 = 1`. (Copied
verbatim from Equidistribution, Layer 3, `ContFrac.convDen`; to be replaced by that roadmap's or
Tau Ceti's declaration.) -/
noncomputable def convDen (ξ : ℝ) (n : ℕ) : ℕ :=
  (Real.convergent ξ n).den

/-- **Layer 3.** The signed error `qₙ ξ − pₙ` of the `n`-th convergent. (Copied verbatim from
Equidistribution, Layer 3, `ContFrac.convErr`; to be replaced by that roadmap's or Tau Ceti's
declaration.) -/
noncomputable def convErr (ξ : ℝ) (n : ℕ) : ℝ :=
  convDen ξ n * ξ - convNum ξ n

/-! ## Layer 1: values of infinite continued fractions -/

/-- 1.1 The value `[a₀; a₁, a₂, …]` of the infinite regular continued fraction with entries `a`:
the limit of its convergents (Mathlib's `GenContFract.convs` of the continued fraction with
head `a 0` and partial numerators `1`). Meaningful when `1 ≤ a k` for `k ≥ 1`; otherwise a junk
value of `limUnder`. -/
def cfValue (a : ℕ → ℕ) : ℝ :=
  limUnder atTop fun n =>
    (⟨(a 0 : ℝ), Stream'.Seq.ofStream fun k => ⟨1, (a (k + 1) : ℝ)⟩⟩ : GenContFract ℝ).convs n

/-- 1.1 For entries `≥ 1` after the head: convergence, the shift recursion, the bounds
`a₀ < [a₀; a₁, …] < a₀ + 1`, irrationality of the value, and continuity of the value in the
entries (product topology on `ℕ → ℕ`). -/
theorem cfValue_spec :
    (∀ {a : ℕ → ℕ}, (∀ k, 1 ≤ a (k + 1)) →
      Tendsto (fun n =>
          (⟨(a 0 : ℝ), Stream'.Seq.ofStream fun k => ⟨1, (a (k + 1) : ℝ)⟩⟩ :
            GenContFract ℝ).convs n) atTop (𝓝 (cfValue a)) ∧
        cfValue a = a 0 + 1 / cfValue (fun k => a (k + 1)) ∧
        (a 0 : ℝ) < cfValue a ∧ cfValue a < a 0 + 1 ∧ Irrational (cfValue a)) ∧
      ContinuousOn cfValue {a : ℕ → ℕ | ∀ k, 1 ≤ a (k + 1)} :=
  sorry

/-- 1.2 The complete quotients of an irrational `ξ`: every partial quotient is at least `1`, and
`ξ = ⌊ξ⌋ + 1 / [a₁; a₂, …]`. -/
theorem complete_quotients {ξ : ℝ} (hξ : Irrational ξ) :
    (∀ k, 1 ≤ partQuot ξ k) ∧ ξ = ⌊ξ⌋ + 1 / cfValue (partQuot ξ) :=
  sorry

/-- 1.3 Euler and Lagrange: an irrational number is a root of a nonzero integer quadratic
exactly when its partial quotients are eventually periodic. -/
theorem exists_quadratic_iff_eventually_periodic {ξ : ℝ} (hξ : Irrational ξ) :
    (∃ a b c : ℤ, a ≠ 0 ∧ a * ξ ^ 2 + b * ξ + c = 0) ↔
      ∃ N k : ℕ, 0 < k ∧ ∀ n, N ≤ n → partQuot ξ (n + k) = partQuot ξ n :=
  sorry

/-! ## Layer 2: the Lagrange value and the Lagrange spectrum -/

/-- 2.1 The Lagrange value `L(ξ) = limsup_{q → ∞} 1 / (q ‖q ξ‖)` in `ℝ≥0∞`. It is `⊤` for
rational `ξ` (junk), since then `‖q ξ‖ = 0` for infinitely many `q`. -/
def lagrangeValue (ξ : ℝ) : ℝ≥0∞ :=
  limsup (fun q : ℕ => (ENNReal.ofReal ((q : ℝ) * |(q : ℝ) * ξ - round ((q : ℝ) * ξ)|))⁻¹) atTop

/-- 2.1 The Lagrange spectrum: the finite Lagrange values of irrational numbers. -/
def lagrangeSpectrum : Set ℝ :=
  {r | ∃ ξ : ℝ, Irrational ξ ∧ lagrangeValue ξ ≠ ⊤ ∧ (lagrangeValue ξ).toReal = r}

/-- 2.2 The approximation reading of the Lagrange value: for irrational `ξ`, `L(ξ)` is the
supremum of the `L > 0` for which infinitely many rationals `r` satisfy `|ξ − r| < 1/(L q²)`,
`q` the reduced denominator of `r`. -/
theorem lagrangeValue_eq_iSup {ξ : ℝ} (hξ : Irrational ξ) :
    lagrangeValue ξ = ⨆ (L : ℝ) (_ : 0 < L)
      (_ : {r : ℚ | |ξ - r| < 1 / (L * (r.den : ℝ) ^ 2)}.Infinite), ENNReal.ofReal L :=
  sorry

/-- 2.3 Perron's identity at the convergents:
`q_{n+1} |q_{n+1} ξ − p_{n+1}| = 1 / ([a_{n+2}; a_{n+3}, …] + q_n / q_{n+1})`. -/
theorem convDen_mul_abs_convErr {ξ : ℝ} (hξ : Irrational ξ) (n : ℕ) :
    (convDen ξ (n + 1) : ℝ) * |convErr ξ (n + 1)| =
      1 / (cfValue (fun k => partQuot ξ (n + 1 + k)) + convDen ξ n / convDen ξ (n + 1)) :=
  sorry

/-- 2.4 Perron's formula: `L(ξ) = limsup ([a_{n+2}; a_{n+3}, …] + [0; a_{n+1}, …, a_1])`, the
second summand being `q_n / q_{n+1}`. -/
theorem lagrangeValue_eq_limsup {ξ : ℝ} (hξ : Irrational ξ) :
    lagrangeValue ξ = limsup (fun n : ℕ => ENNReal.ofReal
      (cfValue (fun k => partQuot ξ (n + 1 + k)) + convDen ξ n / convDen ξ (n + 1))) atTop :=
  sorry

/-- 2.5 The Lagrange value is finite exactly for badly approximable numbers, for every real
`ξ`; in particular `L(r) = ⊤` for rational `r`. -/
theorem lagrangeValue_lt_top_iff (ξ : ℝ) :
    lagrangeValue ξ < ⊤ ↔ TauCeti.BadlyApproximable ξ :=
  sorry

/-- 2.6 Invariance under `GL₂(ℤ)`: `L((aξ + b)/(cξ + d)) = L(ξ)` when `ad − bc = ±1`. -/
theorem lagrangeValue_moebius {ξ : ℝ} (hξ : Irrational ξ) {a b c d : ℤ}
    (hdet : a * d - b * c = 1 ∨ a * d - b * c = -1) :
    lagrangeValue ((a * ξ + b) / (c * ξ + d)) = lagrangeValue ξ :=
  sorry

/-- 2.7 The Perron value at position `n` of a bi-infinite sequence `b` of positive integers:
`[b_n; b_{n+1}, …] + [0; b_{n−1}, b_{n−2}, …]`. -/
def perronValue (b : ℤ → ℕ) (n : ℤ) : ℝ :=
  cfValue (fun k => b (n + k)) + 1 / cfValue (fun k => b (n - 1 - k))

/-- 2.7 The supremum `S(b) = sup_n` of the Perron values, in `ℝ≥0∞`. -/
def markovSupValue (b : ℤ → ℕ) : ℝ≥0∞ :=
  ⨆ n : ℤ, ENNReal.ofReal (perronValue b n)

/-- 2.7 The limsup of the Perron values as `n → +∞`, in `ℝ≥0∞`. -/
def lagrangeLimsupValue (b : ℤ → ℕ) : ℝ≥0∞ :=
  limsup (fun n : ℕ => ENNReal.ofReal (perronValue b n)) atTop

/-- 2.7 Perron's identity for the spectrum (Gyoda, Corollary 3.1.6): the Lagrange spectrum is the
set of finite values `limsup_{n → +∞} ℓ_n(b)` over bi-infinite sequences of positive integers. -/
theorem lagrangeSpectrum_eq :
    lagrangeSpectrum = {r | ∃ b : ℤ → ℕ, (∀ n, 1 ≤ b n) ∧ lagrangeLimsupValue b ≠ ⊤ ∧
      (lagrangeLimsupValue b).toReal = r} :=
  sorry

/-- 2.8 Eventually periodic expansions (Gyoda, Corollary 3.3.4): if the partial quotients of an
irrational `ξ` are periodic with period `k` from index `N` on, then `L(ξ) = S(b)` for the
bi-infinite periodic sequence `b` that repeats the period. -/
theorem lagrangeValue_of_periodic {ξ : ℝ} (hξ : Irrational ξ) {N k : ℕ} (hk : 0 < k)
    (hper : ∀ n, N ≤ n → partQuot ξ (n + k) = partQuot ξ n) :
    lagrangeValue ξ = markovSupValue fun n : ℤ => partQuot ξ (N + (n % (k : ℤ)).toNat) :=
  sorry

/-! ## Layer 3: the Markov value and the Markov spectrum -/

/-- 3.1 The infimum of `|f|` over the nonzero integer points. -/
def formMin (f : TauCeti.BinaryQuadraticForm ℝ) : ℝ :=
  ⨅ v : {v : ℤ × ℤ // v ≠ 0}, |f.eval (v.1.1 : ℝ) (v.1.2 : ℝ)|

/-- 3.1 The Markov value `√(b² − 4ac) / inf |f|` in `ℝ≥0∞`: `⊤` when the infimum is `0` and the
discriminant is positive. -/
def markovValue (f : TauCeti.BinaryQuadraticForm ℝ) : ℝ≥0∞ :=
  ENNReal.ofReal √f.discrim / ENNReal.ofReal (formMin f)

/-- 3.1 An indefinite real form with no zero at a nonzero integer point. -/
def IsAdmissibleForm (f : TauCeti.BinaryQuadraticForm ℝ) : Prop :=
  0 < f.discrim ∧ ∀ x y : ℤ, (x, y) ≠ 0 → f.eval (x : ℝ) (y : ℝ) ≠ 0

/-- 3.1 The Markov spectrum: the finite Markov values of admissible forms. -/
def markovSpectrum : Set ℝ :=
  {r | ∃ f : TauCeti.BinaryQuadraticForm ℝ, IsAdmissibleForm f ∧ markovValue f ≠ ⊤ ∧
    (markovValue f).toReal = r}

/-- 3.2 Admissibility (Gyoda, Corollary 4.1.4): an indefinite form has no nonzero integer zero
exactly when `a ≠ 0` and `a x² + b x + c` has no rational root. -/
theorem isAdmissibleForm_iff {f : TauCeti.BinaryQuadraticForm ℝ} (hD : 0 < f.discrim) :
    IsAdmissibleForm f ↔ f.a ≠ 0 ∧ ∀ r : ℚ, f.a * r ^ 2 + f.b * r + f.c ≠ 0 :=
  sorry

/-- 3.3 Invariance of admissibility and of the Markov value under `GL₂(ℤ)`: under the action of
`SL(2, ℤ)` (through `SL(2, ℝ)`) and under the reflection `(x, y) ↦ (x, −y)`. -/
theorem markovValue_smul (γ : SL(2, ℤ)) (f : TauCeti.BinaryQuadraticForm ℝ) :
    (IsAdmissibleForm (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) γ • f) ↔
        IsAdmissibleForm f) ∧
      markovValue (Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) γ • f) = markovValue f ∧
      (IsAdmissibleForm ⟨f.a, -f.b, f.c⟩ ↔ IsAdmissibleForm f) ∧
      markovValue ⟨f.a, -f.b, f.c⟩ = markovValue f :=
  sorry

/-- 3.4 The digits `⌊θ⌋, a₁, a₂, …` of `θ` as natural numbers. -/
def cfDigit (θ : ℝ) : ℕ → ℕ
  | 0 => ⌊θ⌋₊
  | k + 1 => partQuot θ k

/-- 3.4 The bi-infinite sequence `(…, b₋₂, b₋₁ | b₀, b₁, …)` with `θ = [b₀; b₁, …]` and
`η = [b₋₁; b₋₂, …]`. -/
def biDigits (θ η : ℝ) (n : ℤ) : ℕ :=
  if 0 ≤ n then cfDigit θ n.toNat else cfDigit η (-n - 1).toNat

/-- 3.4 The bi-infinite formula (Gyoda, Theorem 4.3.3): for irrational `θ, η > 1` the form
`(x − θ y)(x + y/η)` is admissible and its Markov value is `S(b)` for `b = biDigits θ η`. -/
theorem markovValue_eq_markovSupValue {θ η : ℝ} (hθ : Irrational θ) (hη : Irrational η)
    (hθ1 : 1 < θ) (hη1 : 1 < η) :
    IsAdmissibleForm ⟨1, 1 / η - θ, -(θ / η)⟩ ∧
      markovValue ⟨1, 1 / η - θ, -(θ / η)⟩ = markovSupValue (biDigits θ η) :=
  sorry

/-- 3.4 The Markov spectrum is the set of finite suprema `S(b)` (Gyoda, Corollary 4.3.4). -/
theorem markovSpectrum_eq :
    markovSpectrum = {r | ∃ b : ℤ → ℕ, (∀ n, 1 ≤ b n) ∧ markovSupValue b ≠ ⊤ ∧
      (markovSupValue b).toReal = r} :=
  sorry

/-- 3.5 The Lagrange spectrum is contained in the Markov spectrum. -/
theorem lagrangeSpectrum_subset_markovSpectrum : lagrangeSpectrum ⊆ markovSpectrum :=
  sorry

/-! ## Layer 4: closedness -/

/-- 4.1 Both spectra are closed subsets of `ℝ`. -/
theorem isClosed_spectra : IsClosed lagrangeSpectrum ∧ IsClosed markovSpectrum :=
  sorry

/-- 4.2 The Lagrange spectrum is the closure of the Lagrange values of quadratic irrationals. -/
theorem lagrangeSpectrum_eq_closure :
    lagrangeSpectrum = closure ((fun ξ => (lagrangeValue ξ).toReal) ''
      {ξ : ℝ | Irrational ξ ∧ ∃ a b c : ℤ, a ≠ 0 ∧ a * ξ ^ 2 + b * ξ + c = 0}) :=
  sorry

/-! ## Layer 5: Markov's theorem -/

/-- 5.1 The Markov numbers: the coordinates of the positive Markoff triples. -/
def markovNumbers : Set ℕ :=
  {m | ∃ x ∈ TauCeti.positiveMarkoffTriples, ∃ i, x i = m}

/-- 5.1 The value `√(9m² − 4)/m` attached to `m`. -/
def markovNumberValue (m : ℕ) : ℝ :=
  √(9 * (m : ℝ) ^ 2 - 4) / m

/-- 5.1 Every Markov number gives a value in both spectra (Gyoda, Theorems 8.1.1 and 8.1.2 at
`(k₁, k₂, k₃) = (0, 0, 0)`). -/
theorem markovNumberValue_mem {m : ℕ} (hm : m ∈ markovNumbers) :
    markovNumberValue m ∈ lagrangeSpectrum ∧ markovNumberValue m ∈ markovSpectrum :=
  sorry

/-- 5.2 Markov's theorem (Gyoda, Theorem 8.3.1): below `3` both spectra consist exactly of the
values `√(9m² − 4)/m` of the Markov numbers. -/
theorem markov_theorem :
    lagrangeSpectrum ∩ Iio 3 = markovNumberValue '' markovNumbers ∧
      markovSpectrum ∩ Iio 3 = markovNumberValue '' markovNumbers :=
  sorry

/-- 5.3 The bottom of the spectra: `√5` is the least element of both, each part below any
`t < 3` is finite, and `3` lies in both and is a limit of smaller elements of both. -/
theorem spectra_below_three :
    IsLeast lagrangeSpectrum √5 ∧ IsLeast markovSpectrum √5 ∧
      (∀ t < 3, (lagrangeSpectrum ∩ Iic t).Finite ∧ (markovSpectrum ∩ Iic t).Finite) ∧
      (3 : ℝ) ∈ lagrangeSpectrum ∧ (3 : ℝ) ∈ markovSpectrum ∧
      (3 : ℝ) ∈ closure (lagrangeSpectrum ∩ Iio 3) :=
  sorry

/-- 5.4 An irrational number with Lagrange value below `3` is a quadratic irrational (Gyoda,
Theorem 8.3.16). -/
theorem exists_quadratic_of_lagrangeValue_lt_three {ξ : ℝ} (hξ : Irrational ξ)
    (h : lagrangeValue ξ < ENNReal.ofReal 3) :
    ∃ a b c : ℤ, a ≠ 0 ∧ a * ξ ^ 2 + b * ξ + c = 0 :=
  sorry

end TauCetiRoadmap.LagrangeAndMarkovSpectra
