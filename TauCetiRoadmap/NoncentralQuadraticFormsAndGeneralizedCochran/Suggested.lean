import Mathlib
import TauCeti.Probability.Distributions.NoncentralChiSquared.Basic

/-!
# Noncentral quadratic forms and the generalized Cochran theorem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the one
definition they need, which has a real body.

The headlines are the noncentral chi-squared criterion for a Gaussian vector with a possibly
singular covariance (`map_inner_multivariateGaussian_eq_noncentralChiSquared_iff`), the
sufficient condition for independence of two noncentral forms
(`indepFun_inner_multivariateGaussian_of_mul_eq_zero`) and Styan's generalized Cochran theorem
(`generalizedCochran_of_mean_eq_zero`, `generalizedCochran_of_rank_sum`,
`generalizedCochran_of_forall_isChiSquaredForm`).

Conventions, as in the README: vectors live in `EuclideanSpace ℝ ι`; a matrix `A` acts through
`A.toEuclideanLin`, and the quadratic form of `A` is `x ↦ ⟪x, A.toEuclideanLin x⟫`; the Gaussian
law with mean `μ` and covariance `C` is Mathlib's `multivariateGaussian μ C`; the noncentral
chi-squared law is Tau Ceti's `noncentralChiSquaredMeasure k l`, whose mean is `k + l`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory
open scoped RealInnerProductSpace NNReal MatrixOrder

namespace TauCetiRoadmap.NoncentralQuadraticFormsAndGeneralizedCochran

open TauCeti.Probability

/-! ## Layer 1: matrix algebra -/

section MatrixAlgebra

variable {K ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]

/-- 1.1 (Styan's lemma): over a field of characteristic zero, a square matrix `X` with
`X ^ 2 = X ^ 3` is idempotent if and only if its rank equals its trace, if and only if its rank
equals the rank of `X ^ 2`. -/
theorem tfae_isIdempotentElem_of_sq_eq_pow_three [Field K] [CharZero K] {X : Matrix ι ι K}
    (hX : X ^ 2 = X ^ 3) :
    List.TFAE [IsIdempotentElem X, (X.rank : K) = X.trace, X.rank = (X ^ 2).rank] := by
  sorry

/-- 1.2 (the generalized idempotent theorem): over a field of characteristic zero, let the
square matrices `B i` have an idempotent sum. Then the following are equivalent: every `B i` is
idempotent; the `B i` are orthogonal idempotents; the rank of the sum is the sum of the ranks. -/
theorem tfae_orthogonalIdempotents_of_isIdempotentElem_sum [Field K] [CharZero K]
    (B : κ → Matrix ι ι K) (hB : IsIdempotentElem (∑ i, B i)) :
    List.TFAE [∀ i, IsIdempotentElem (B i), OrthogonalIdempotents B,
      (∑ i, B i).rank = ∑ i, (B i).rank] := by
  sorry

/-- 1.3: real symmetric matrices `B i` with an idempotent sum and with `B i * B j = 0` for
`i ≠ j` are orthogonal idempotents. -/
theorem orthogonalIdempotents_of_isIdempotentElem_sum (B : κ → Matrix ι ι ℝ)
    (hBh : ∀ i, (B i).IsHermitian) (hB : IsIdempotentElem (∑ i, B i))
    (hBB : Pairwise fun i j ↦ B i * B j = 0) :
    OrthogonalIdempotents B := by
  sorry

end MatrixAlgebra

/-! ## Layer 2: one quadratic form with a mean -/

section OneForm

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 2.1: under the Gaussian law with mean `μ` and positive semidefinite covariance `C`, for a
symmetric `A` and a real `t` with `1 - 2t √C A √C` positive definite, the moment-generating
function of the quadratic form of `A` at `t` is
`det (1 - 2t A C) ^ (-1/2) * exp (t ⟪μ, A μ⟫ + 2t² ⟪μ, A (1 - 2t C A)⁻¹ C A μ⟫)`. -/
theorem mgf_inner_toEuclideanLin_multivariateGaussian_mean {C A : Matrix ι ι ℝ}
    (hC : C.PosSemidef) (hA : A.IsHermitian) (μ : EuclideanSpace ℝ ι) {t : ℝ}
    (ht : (1 - (2 * t) • (CFC.sqrt C * A * CFC.sqrt C)).PosDef) :
    mgf (fun x ↦ ⟪x, A.toEuclideanLin x⟫) (multivariateGaussian μ C) t =
      (1 - (2 * t) • (A * C)).det ^ (-1 / 2 : ℝ) *
        Real.exp (t * ⟪μ, A.toEuclideanLin μ⟫ +
          2 * t ^ 2 * ⟪μ, (A * (1 - (2 * t) • (C * A))⁻¹ * C * A).toEuclideanLin μ⟫) := by
  sorry

/-- 2.2 (the noncentral chi-squared criterion): under the Gaussian law with mean `μ` and
positive semidefinite, possibly singular, covariance `C`, the quadratic form of a symmetric `A`
has the noncentral chi-squared law with `m` degrees of freedom and noncentrality `l` if and only
if `C A C A C = C A C`, `rank (C A C) = m` and `⟪μ, A μ⟫ = ⟪μ, A C A μ⟫ = ⟪μ, A C A C A μ⟫ = l`. -/
theorem map_inner_multivariateGaussian_eq_noncentralChiSquared_iff {C A : Matrix ι ι ℝ}
    (hC : C.PosSemidef) (hA : A.IsHermitian) (μ : EuclideanSpace ℝ ι) (m : ℕ) (l : ℝ≥0) :
    (multivariateGaussian μ C).map (fun x ↦ ⟪x, A.toEuclideanLin x⟫) =
        noncentralChiSquaredMeasure m l ↔
      C * A * C * A * C = C * A * C ∧ (C * A * C).rank = m ∧ ⟪μ, A.toEuclideanLin μ⟫ = l ∧
        ⟪μ, (A * C * A).toEuclideanLin μ⟫ = l ∧
        ⟪μ, (A * C * A * C * A).toEuclideanLin μ⟫ = l := by
  sorry

/-- 2.3 (the criterion through `A C`): if `rank (A C) = rank (C A C)` or `rank (A C) = tr (A C)`,
then the quadratic form of `A` under `N(μ, C)` has the noncentral chi-squared law with `m` degrees
of freedom and noncentrality `l` if and only if `A C` is idempotent of rank `m` and
`⟪μ, A μ⟫ = ⟪μ, A C A μ⟫ = l`. -/
theorem map_inner_multivariateGaussian_eq_noncentralChiSquared_iff_isIdempotentElem
    {C A : Matrix ι ι ℝ} (hC : C.PosSemidef) (hA : A.IsHermitian) (μ : EuclideanSpace ℝ ι)
    (m : ℕ) (l : ℝ≥0)
    (hrank : (A * C).rank = (C * A * C).rank ∨ ((A * C).rank : ℝ) = (A * C).trace) :
    (multivariateGaussian μ C).map (fun x ↦ ⟪x, A.toEuclideanLin x⟫) =
        noncentralChiSquaredMeasure m l ↔
      IsIdempotentElem (A * C) ∧ (A * C).rank = m ∧ ⟪μ, A.toEuclideanLin μ⟫ = l ∧
        ⟪μ, (A * C * A).toEuclideanLin μ⟫ = l := by
  sorry

/-- 2.4 (independence of two noncentral forms, sufficiency): under the Gaussian law with mean `μ`
and positive semidefinite covariance `C`, the quadratic forms of symmetric `A` and `B` are
independent if `C A C B C = 0`, `C A C B μ = 0`, `C B C A μ = 0` and `⟪μ, A C B μ⟫ = 0`. -/
theorem indepFun_inner_multivariateGaussian_of_mul_eq_zero {C A B : Matrix ι ι ℝ}
    (hC : C.PosSemidef) (hA : A.IsHermitian) (hB : B.IsHermitian) (μ : EuclideanSpace ℝ ι)
    (h₁ : C * A * C * B * C = 0) (h₂ : (C * A * C * B).toEuclideanLin μ = 0)
    (h₃ : (C * B * C * A).toEuclideanLin μ = 0) (h₄ : ⟪μ, (A * C * B).toEuclideanLin μ⟫ = 0) :
    IndepFun (fun x ↦ ⟪x, A.toEuclideanLin x⟫) (fun x ↦ ⟪x, B.toEuclideanLin x⟫)
      (multivariateGaussian μ C) := by
  sorry

end OneForm

/-! ## Layer 3: the generalized Cochran theorem -/

section Cochran

variable {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]

/-- 3.1: the quadratic form of `A` under the Gaussian law with mean `μ` and covariance `C` has the
noncentral chi-squared law with `rank (C A C)` degrees of freedom and noncentrality `⟪μ, A μ⟫`
(Styan's propositions (a) and (b)). -/
def IsChiSquaredForm (μ : EuclideanSpace ℝ ι) (C A : Matrix ι ι ℝ) : Prop :=
  (multivariateGaussian μ C).map (fun x ↦ ⟪x, A.toEuclideanLin x⟫) =
    noncentralChiSquaredMeasure (C * A * C).rank (Real.toNNReal ⟪μ, A.toEuclideanLin μ⟫)

/-- 3.2 (Styan's generalized Cochran theorem, centred case): let `C` be positive semidefinite and
the `A i` symmetric, under the centred Gaussian law with covariance `C`. Write (a) for the
chi-squared law of the form of `∑ A i`, (b) for the chi-squared laws of the forms of the `A i`,
(c) for pairwise independence of these forms and (d) for `rank (C (∑ A i) C) = ∑ rank (C A i C)`.
Then (a) and (d), (a) and (b), (a) and (c), or (b) and (c) imply (a), (b), (d) and the mutual
independence of the forms. -/
theorem generalizedCochran_of_mean_eq_zero {C : Matrix ι ι ℝ} (hC : C.PosSemidef)
    {A : κ → Matrix ι ι ℝ} (hA : ∀ i, (A i).IsHermitian)
    (h : (IsChiSquaredForm 0 C (∑ i, A i) ∧
          (C * (∑ i, A i) * C).rank = ∑ i, (C * A i * C).rank) ∨
        (IsChiSquaredForm 0 C (∑ i, A i) ∧ ∀ i, IsChiSquaredForm 0 C (A i)) ∨
        (IsChiSquaredForm 0 C (∑ i, A i) ∧ Pairwise fun i j ↦
          IndepFun (fun x ↦ ⟪x, (A i).toEuclideanLin x⟫) (fun x ↦ ⟪x, (A j).toEuclideanLin x⟫)
            (multivariateGaussian 0 C)) ∨
        ((∀ i, IsChiSquaredForm 0 C (A i)) ∧ Pairwise fun i j ↦
          IndepFun (fun x ↦ ⟪x, (A i).toEuclideanLin x⟫) (fun x ↦ ⟪x, (A j).toEuclideanLin x⟫)
            (multivariateGaussian 0 C))) :
    IsChiSquaredForm 0 C (∑ i, A i) ∧ (∀ i, IsChiSquaredForm 0 C (A i)) ∧
      iIndepFun (fun i x ↦ ⟪x, (A i).toEuclideanLin x⟫) (multivariateGaussian 0 C) ∧
      (C * (∑ i, A i) * C).rank = ∑ i, (C * A i * C).rank := by
  sorry

/-- 3.3 (Styan's generalized Cochran theorem, (a) and (d) with a mean): let `C` be positive
semidefinite, the `A i` symmetric and `μ` a mean, and assume that `C` is positive definite, or
`μ = 0`, or every `A i` is positive semidefinite. If the form of `∑ A i` has the law
`χ²(rank (C (∑ A i) C); ⟪μ, (∑ A i) μ⟫)` and `rank (C (∑ A i) C) = ∑ rank (C A i C)`, then each
form of `A i` has the law `χ²(rank (C A i C); ⟪μ, A i μ⟫)` and the forms are independent. -/
theorem generalizedCochran_of_rank_sum {C : Matrix ι ι ℝ} (hC : C.PosSemidef)
    {A : κ → Matrix ι ι ℝ} (hA : ∀ i, (A i).IsHermitian) (μ : EuclideanSpace ℝ ι)
    (hcase : C.PosDef ∨ μ = 0 ∨ ∀ i, (A i).PosSemidef)
    (ha : IsChiSquaredForm μ C (∑ i, A i))
    (hd : (C * (∑ i, A i) * C).rank = ∑ i, (C * A i * C).rank) :
    (∀ i, IsChiSquaredForm μ C (A i)) ∧
      iIndepFun (fun i x ↦ ⟪x, (A i).toEuclideanLin x⟫) (multivariateGaussian μ C) := by
  sorry

/-- 3.4 (Styan's generalized Cochran theorem, (a) and (b) with a mean): let `C` be positive
semidefinite, the `A i` symmetric and `μ` a mean. If the form of `∑ A i` and every form of `A i`
have the chi-squared laws of `IsChiSquaredForm`, then the forms of the `A i` are independent and
`rank (C (∑ A i) C) = ∑ rank (C A i C)`. -/
theorem generalizedCochran_of_forall_isChiSquaredForm {C : Matrix ι ι ℝ} (hC : C.PosSemidef)
    {A : κ → Matrix ι ι ℝ} (hA : ∀ i, (A i).IsHermitian) (μ : EuclideanSpace ℝ ι)
    (ha : IsChiSquaredForm μ C (∑ i, A i)) (hb : ∀ i, IsChiSquaredForm μ C (A i)) :
    iIndepFun (fun i x ↦ ⟪x, (A i).toEuclideanLin x⟫) (multivariateGaussian μ C) ∧
      (C * (∑ i, A i) * C).rank = ∑ i, (C * A i * C).rank := by
  sorry

end Cochran

end TauCetiRoadmap.NoncentralQuadraticFormsAndGeneralizedCochran
