import Mathlib
import TauCeti.RingTheory.MvPolynomial.Finrank
import TauCeti.RingTheory.MvPolynomial.Line.Restriction

/-!
# Lines on surfaces in three-space: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
few definitions they need; every definition has a real body. Every headline theorem of the
README is statable at the pins and is stated here. The README's API lists, the tangent
derivations of 2.3, the multiplication matrix of 4.1 and the Checks are not restated.

Points of `K³` are functions `Fin 3 → K`, polynomials are Mathlib's `MvPolynomial (Fin 3) K`, and
a line is an affine subspace whose direction has dimension `1`.
-/

noncomputable section

open MvPolynomial

namespace TauCetiRoadmap.LinesOnSurfacesInThreeSpace

variable {K : Type*} [Field K]

/-- The zero set of a polynomial in three variables. -/
def zeroLocus (P : MvPolynomial (Fin 3) K) : Set (Fin 3 → K) := {p | eval p P = 0}

/-- A line of `K³`: an affine subspace whose direction has dimension `1`. -/
def IsLine (ℓ : AffineSubspace K (Fin 3 → K)) : Prop := Module.finrank K ℓ.direction = 1

/-! ## Layer 1: lines in zero sets over an infinite field -/

/-- 1.1 The restriction `P(p + t v)` of a polynomial to a line, as a polynomial in `t`. -/
def lineRestriction (P : MvPolynomial (Fin 3) K) (p v : Fin 3 → K) : Polynomial K :=
  aeval (fun i => Polynomial.C (p i) + Polynomial.C (v i) * Polynomial.X) P

/-- 1.1 The coefficient of `t ^ s` in the restriction to a line. -/
def taylorCoeff (P : MvPolynomial (Fin 3) K) (s : ℕ) (p v : Fin 3 → K) : K :=
  (lineRestriction P p v).coeff s

/-- 1.1 The Taylor form of order `s`: the coefficient of `t ^ s` in `P(x + t v)`, a polynomial in
the direction `v` whose coefficients are polynomials in the point `x`. -/
def taylorForm (P : MvPolynomial (Fin 3) K) (s : ℕ) :
    MvPolynomial (Fin 3) (MvPolynomial (Fin 3) K) :=
  (aeval (fun i => Polynomial.C (MvPolynomial.C (X i)) + Polynomial.C (X i) * Polynomial.X)
    P).coeff s

/-- 1.1 Over an infinite field a line through `p` with direction `v` lies in the zero set exactly
when the restriction to it is the zero polynomial. -/
theorem line_subset_zeroLocus_iff [Infinite K] (P : MvPolynomial (Fin 3) K) (p v : Fin 3 → K) :
    (∀ t : K, p + t • v ∈ zeroLocus P) ↔ lineRestriction P p v = 0 := by
  sorry

/-- 1.3 The Bézout bound for lines: two polynomials without a common factor have at most
`deg P * deg Q` common lines. -/
theorem card_lines_subset_inter_le [Infinite K] {P Q : MvPolynomial (Fin 3) K} (hP : P ≠ 0)
    (hQ : Q ≠ 0) (h : IsRelPrime P Q) (𝓛 : Finset (AffineSubspace K (Fin 3 → K)))
    (h𝓛 : ∀ ℓ ∈ 𝓛, IsLine ℓ ∧ (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus P ∩ zeroLocus Q) :
    𝓛.card ≤ P.totalDegree * Q.totalDegree := by
  sorry

/-- 1.3 A polynomial vanishing on more than `deg P * deg f` lines of the zero set of an
irreducible `P` is divisible by `P`. -/
theorem dvd_of_lines_subset [Infinite K] {P f : MvPolynomial (Fin 3) K} (hP : Irreducible P)
    (𝓛 : Finset (AffineSubspace K (Fin 3 → K)))
    (h𝓛 : ∀ ℓ ∈ 𝓛, IsLine ℓ ∧ (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus P ∩ zeroLocus f)
    (hcard : P.totalDegree * f.totalDegree < 𝓛.card) : P ∣ f := by
  sorry

/-! ## Layer 2: critical and flat points -/

/-- The gradient of a polynomial, as a vector of polynomials. -/
def grad (P : MvPolynomial (Fin 3) K) : Fin 3 → MvPolynomial (Fin 3) K := fun a => pderiv a P

/-- The matrix of second partial derivatives. -/
def hessian (P : MvPolynomial (Fin 3) K) : Matrix (Fin 3) (Fin 3) (MvPolynomial (Fin 3) K) :=
  fun a b => pderiv a (pderiv b P)

/-- 2.1 The tangent vector field `e_c × ∇P`. -/
def tangentFrame (P : MvPolynomial (Fin 3) K) (c : Fin 3) : Fin 3 → MvPolynomial (Fin 3) K :=
  crossProduct (Pi.single c 1) (grad P)

/-- 2.1 An asymptotic vector at a point: a nonzero tangent vector on which the Hessian form
vanishes. -/
def IsAsymptotic (P : MvPolynomial (Fin 3) K) (p v : Fin 3 → K) : Prop :=
  v ≠ 0 ∧ ∑ a, eval p (grad P a) * v a = 0 ∧
    ∑ a, ∑ b, v a * eval p (hessian P a b) * v b = 0

/-- 2.2 The flatness vector `(H (e_j × ∇P)) × ∇P`; its components for the three `j` are the nine
flatness polynomials. -/
def flatnessVector (P : MvPolynomial (Fin 3) K) (j : Fin 3) :
    Fin 3 → MvPolynomial (Fin 3) K :=
  crossProduct ((hessian P).mulVec (tangentFrame P j)) (grad P)

/-- 2.2 A line is special when all nine flatness polynomials vanish at each of its points. -/
def IsSpecialLine (P : MvPolynomial (Fin 3) K) (ℓ : AffineSubspace K (Fin 3 → K)) : Prop :=
  IsLine ℓ ∧ ∀ p ∈ ℓ, ∀ j a, eval p (flatnessVector P j a) = 0

/-- 2.2 All nine flatness polynomials vanish at a point lying on three distinct lines of the zero
set. -/
theorem flatnessVector_eval_eq_zero_of_three_lines [CharZero K] (P : MvPolynomial (Fin 3) K)
    (p : Fin 3 → K) (ℓ₁ ℓ₂ ℓ₃ : AffineSubspace K (Fin 3 → K))
    (h₁ : IsLine ℓ₁ ∧ p ∈ ℓ₁ ∧ (ℓ₁ : Set (Fin 3 → K)) ⊆ zeroLocus P)
    (h₂ : IsLine ℓ₂ ∧ p ∈ ℓ₂ ∧ (ℓ₂ : Set (Fin 3 → K)) ⊆ zeroLocus P)
    (h₃ : IsLine ℓ₃ ∧ p ∈ ℓ₃ ∧ (ℓ₃ : Set (Fin 3 → K)) ⊆ zeroLocus P)
    (h₁₂ : ℓ₁ ≠ ℓ₂) (h₁₃ : ℓ₁ ≠ ℓ₃) (h₂₃ : ℓ₂ ≠ ℓ₃) :
    ∀ j a, eval p (flatnessVector P j a) = 0 := by
  sorry

/-- 2.4 Flat surfaces are planes: an irreducible polynomial of degree at least `2` over an
algebraically closed field of characteristic zero does not divide all its flatness
polynomials. -/
theorem exists_flatnessPolynomial_not_dvd [IsAlgClosed K] [CharZero K]
    {P : MvPolynomial (Fin 3) K} (hP : Irreducible P) (hd : 2 ≤ P.totalDegree) :
    ∃ j a, ¬ P ∣ flatnessVector P j a := by
  sorry

/-- 2.4 The count of special lines. -/
theorem card_special_lines_le [IsAlgClosed K] [CharZero K] {P : MvPolynomial (Fin 3) K}
    (hP : Irreducible P) (hd : 2 ≤ P.totalDegree)
    (𝓛 : Finset (AffineSubspace K (Fin 3 → K)))
    (h𝓛 : ∀ ℓ ∈ 𝓛, IsSpecialLine P ℓ ∧ (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus P) :
    𝓛.card ≤ P.totalDegree * (3 * P.totalDegree - 4) := by
  sorry

/-! ## Layer 3: asymptotic directions and the passage from a point to a line -/

/-- The two indices other than `i`, in increasing order. -/
def otherIndices (i : Fin 3) : Fin 3 × Fin 3 :=
  if i = 0 then (1, 2) else if i = 1 then (0, 2) else (0, 1)

/-- 3.1 The coefficient `u_cᵀ H u_c'` of the second fundamental form in the tangent frame. -/
def asymptoticCoeff (P : MvPolynomial (Fin 3) K) (c c' : Fin 3) : MvPolynomial (Fin 3) K :=
  dotProduct (tangentFrame P c) ((hessian P).mulVec (tangentFrame P c'))

/-- 3.1 The discriminant `b² − a c` of the second fundamental form in the chart `i`. -/
def asymptoticDiscriminant (P : MvPolynomial (Fin 3) K) (i : Fin 3) : MvPolynomial (Fin 3) K :=
  asymptoticCoeff P (otherIndices i).1 (otherIndices i).2 ^ 2 -
    asymptoticCoeff P (otherIndices i).1 (otherIndices i).1 *
      asymptoticCoeff P (otherIndices i).2 (otherIndices i).2

/-- 3.1 The asymptotic form `g_s` of order `s` in the chart `i`: the Taylor form of order `s` at
the direction `α_j u_j + α_k u_k`, where `u_j, u_k` are the tangent vector fields `e_j × ∇P`,
`e_k × ∇P` of the two indices other than `i` and `α_j, α_k` are the variables `X 0, X 1`. -/
def asymptoticForm (P : MvPolynomial (Fin 3) K) (i : Fin 3) (s : ℕ) :
    MvPolynomial (Fin 2) (MvPolynomial (Fin 3) K) :=
  aeval (fun m => MvPolynomial.C (tangentFrame P (otherIndices i).1 m) * X 0 +
    MvPolynomial.C (tangentFrame P (otherIndices i).2 m) * X 1) (taylorForm P s)

/-- 3.2 From a point to a line: let `P` be irreducible and generically nondegenerate in the chart
`i` (`P ∤ Nᵢ Δᵢ`), and flecnodal in both directions there (some `e ∉ (P)` and some linear form
`h = h₀ α_j + h₁ α_k` make every coefficient of `e g₃ − q h` divisible by `P`, where `q = 2 g₂`).
Then at every point of the zero set where `Nᵢ Δᵢ` does not vanish, the line in every asymptotic
direction lies in the zero set. -/
theorem asymptotic_lines_subset_zeroLocus [CharZero K] {P : MvPolynomial (Fin 3) K}
    (hP : Irreducible P) (i : Fin 3) (hnd : ¬ P ∣ grad P i * asymptoticDiscriminant P i)
    (hflec : ∃ e h₀ h₁ : MvPolynomial (Fin 3) K, ¬ P ∣ e ∧ ∀ m, P ∣
      (MvPolynomial.C e * asymptoticForm P i 3 - MvPolynomial.C 2 * asymptoticForm P i 2 *
        (MvPolynomial.C h₀ * X 0 + MvPolynomial.C h₁ * X 1)).coeff m) :
    ∀ p ∈ zeroLocus P, eval p (grad P i * asymptoticDiscriminant P i) ≠ 0 →
      ∀ v, IsAsymptotic P p v → ∀ t : K, p + t • v ∈ zeroLocus P := by
  sorry

/-! ## Layer 4: detecting two lines through a point -/

/-- 4.2 Doubly ruled surfaces are quadrics: if at every point of the zero set of an irreducible
`P` where `Nᵢ Δᵢ ≠ 0` the lines in all asymptotic directions lie in the zero set, and
`P ∤ Nᵢ Δᵢ`, then `P` has degree `2`. -/
theorem totalDegree_eq_two_of_two_asymptotic_lines [IsAlgClosed K] [CharZero K]
    {P : MvPolynomial (Fin 3) K} (hP : Irreducible P) (i : Fin 3)
    (hnd : ¬ P ∣ grad P i * asymptoticDiscriminant P i)
    (h : ∀ p ∈ zeroLocus P, eval p (grad P i * asymptoticDiscriminant P i) ≠ 0 →
      ∀ v, IsAsymptotic P p v → ∀ t : K, p + t • v ∈ zeroLocus P) :
    P.totalDegree = 2 := by
  sorry

/-- A point of a line lies on a second line of the zero set. -/
def OnSecondLine (P : MvPolynomial (Fin 3) K) (ℓ : AffineSubspace K (Fin 3 → K))
    (y : Fin 3 → K) : Prop :=
  ∃ ℓ' : AffineSubspace K (Fin 3 → K),
    IsLine ℓ' ∧ ℓ' ≠ ℓ ∧ (ℓ' : Set (Fin 3 → K)) ⊆ zeroLocus P ∧ y ∈ ℓ'

/-- 4.3 For an irreducible `P` of degree `d ≥ 3`, at most `d (9d − 12)` lines of the zero set
contain more than `9d − 12` points lying on a second line of the zero set. -/
theorem card_lines_many_double_points_le [IsAlgClosed K] [CharZero K]
    {P : MvPolynomial (Fin 3) K} (hP : Irreducible P) (hd : 3 ≤ P.totalDegree)
    (𝓛 : Finset (AffineSubspace K (Fin 3 → K)))
    (h𝓛 : ∀ ℓ ∈ 𝓛, IsLine ℓ ∧ (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus P ∧
      ∃ S : Finset (Fin 3 → K), 9 * P.totalDegree - 12 < S.card ∧
        ∀ y ∈ S, y ∈ ℓ ∧ OnSecondLine P ℓ y) :
    𝓛.card ≤ P.totalDegree * (9 * P.totalDegree - 12) := by
  sorry

/-! ## Layer 5: fields of characteristic zero -/

/-- 5.2 Apart from at most `5d²` lines, a line in the zero set of a nonzero polynomial of degree
`d` lies in a plane of the zero set or has at most `3d` points on two further lines of the zero
set. -/
theorem exists_exceptional_lines_triple [CharZero K] {P : MvPolynomial (Fin 3) K} (hP : P ≠ 0) :
    ∃ 𝓔 : Finset (AffineSubspace K (Fin 3 → K)), 𝓔.card ≤ 5 * P.totalDegree ^ 2 ∧
      ∀ ℓ : AffineSubspace K (Fin 3 → K), IsLine ℓ → (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus P →
        ℓ ∉ 𝓔 →
        (∃ L : MvPolynomial (Fin 3) K, L.totalDegree = 1 ∧ L ∣ P ∧
          (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus L) ∨
        ∃ S : Finset (Fin 3 → K), S.card ≤ 3 * P.totalDegree ∧
          ∀ y ∈ ℓ, (∃ ℓ₁ ℓ₂ : AffineSubspace K (Fin 3 → K), ℓ₁ ≠ ℓ₂ ∧ ℓ₁ ≠ ℓ ∧ ℓ₂ ≠ ℓ ∧
            IsLine ℓ₁ ∧ IsLine ℓ₂ ∧ (ℓ₁ : Set (Fin 3 → K)) ⊆ zeroLocus P ∧
            (ℓ₂ : Set (Fin 3 → K)) ⊆ zeroLocus P ∧ y ∈ ℓ₁ ∧ y ∈ ℓ₂) → y ∈ S := by
  sorry

/-- 5.3 Apart from at most `13d²` lines, a line in the zero set of a nonzero polynomial of degree
`d` lies in a plane of the zero set, or in the zero set of an irreducible factor of degree `2`,
or has at most `9d` points on a further line of the zero set. -/
theorem exists_exceptional_lines_double [CharZero K] {P : MvPolynomial (Fin 3) K} (hP : P ≠ 0) :
    ∃ 𝓔 : Finset (AffineSubspace K (Fin 3 → K)), 𝓔.card ≤ 13 * P.totalDegree ^ 2 ∧
      ∀ ℓ : AffineSubspace K (Fin 3 → K), IsLine ℓ → (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus P →
        ℓ ∉ 𝓔 →
        (∃ L : MvPolynomial (Fin 3) K, L.totalDegree = 1 ∧ L ∣ P ∧
          (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus L) ∨
        (∃ Q : MvPolynomial (Fin 3) K, Q.totalDegree = 2 ∧ Irreducible Q ∧ Q ∣ P ∧
          (ℓ : Set (Fin 3 → K)) ⊆ zeroLocus Q) ∨
        ∃ S : Finset (Fin 3 → K), S.card ≤ 9 * P.totalDegree ∧
          ∀ y ∈ ℓ, OnSecondLine P ℓ y → y ∈ S := by
  sorry

end TauCetiRoadmap.LinesOnSurfacesInThreeSpace
