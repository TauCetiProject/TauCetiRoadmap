import Mathlib
import TauCeti.Geometry.RealAlgebraic.SignDetermination.Defs
import TauCeti.Geometry.RealAlgebraic.SignDetermination.Moments
import TauCeti.RingTheory.MvPolynomial.ZeroLocus

/-!
# Multivariate sign determination: suggested signatures

The roadmap is `README.md`. These selected statements are suggested forms and do not
exhaust the roadmap. They cover the quotient-coordinate formulas, the weighted Hermite matrix,
the Tarski query and its point-counting formula, the finite-sample moment identity, the
adapted-row refinement, and agreement with the univariate Tarski query.

The `1 + 2sr` query bound follows from the adapted-row refinement as in README §3.2.
Basis and real-closure invariance are stated in README §2.2. The matrix comparison of
README §4.2 uses the Hermite matrix specified by RealRootCountingAndIsolation §4.1.
-/

namespace TauCetiRoadmap.MultivariateSignDetermination

/-- The Hermite matrix of the trace pairing weighted by an element of a finite algebra.
For a polynomial quotient, the weight is the class of the test polynomial. -/
noncomputable def weightedHermiteMatrix {K A ι : Type*} [Field K] [CommRing A] [Algebra K A]
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K A) (h : A) : Matrix ι ι K :=
  Algebra.traceMatrix K b * Algebra.leftMulMatrix b h

/-- Each basis entry is the trace of multiplication by the weight and the two basis elements. -/
theorem weightedHermiteMatrix_apply {K A ι : Type*} [Field K] [CommRing A] [Algebra K A]
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K A) (h : A) (i j : ι) :
    weightedHermiteMatrix b h i j = Algebra.trace K A (h * b i * b j) := by
  have entry := congrFun (Algebra.traceMatrix_of_basis_mulVec b (h * b j)) i
  rw [mul_right_comm h (b j) (b i)] at entry
  simpa [weightedHermiteMatrix, Matrix.mul_apply, Matrix.mulVec, dotProduct,
    Algebra.leftMulMatrix_eq_repr_mul] using entry

/-- Coordinates of the unit and the products of basis vectors indexed by `Fin n`. -/
structure MultiplicationTable (K : Type*) (n : ℕ) where
  unit : Fin n → K
  product : Fin n → Fin n → Fin n → K

namespace MultiplicationTable

variable {K A : Type*} {n : ℕ}

/-- A table represents a basis when its unit vector and structure constants
are the coordinates of the unit and of the corresponding basis products. -/
def Represents [Field K] [CommRing A] [Algebra K A]
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) : Prop :=
  (∀ k, t.unit k = b.repr 1 k) ∧
    ∀ i j k, t.product i j k = b.repr (b i * b j) k

/-- The product of two coordinate vectors by bilinear expansion in the table. -/
def mulCoords [CommSemiring K] (t : MultiplicationTable K n)
    (v w : Fin n → K) (k : Fin n) : K :=
  ∑ i, ∑ j, v i * w j * t.product i j k

/-- On a represented table, coordinate multiplication is multiplication in the algebra. -/
theorem mulCoords_eq_repr_mul [Field K] [CommRing A] [Algebra K A]
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) (ht : t.Represents b)
    (x y : A) (k : Fin n) :
    t.mulCoords (fun i => b.repr x i) (fun j => b.repr y j) k = b.repr (x * y) k := by
  sorry

/-- The `j`-th column is the coordinate product of the weight with the `j`-th basis vector. -/
def leftMulMatrix [CommSemiring K] (t : MultiplicationTable K n) (v : Fin n → K) :
    Matrix (Fin n) (Fin n) K :=
  Matrix.of fun k j => ∑ i, v i * t.product i j k

/-- The multiplication matrix from structure constants represents the left multiplication map. -/
theorem leftMulMatrix_eq [Field K] [CommRing A] [Algebra K A]
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) (ht : t.Represents b) (h : A) :
    t.leftMulMatrix (fun i => b.repr h i) = Algebra.leftMulMatrix b h := by
  sorry

/-- The weighted Hermite matrix expressed as a contraction of the multiplication table. -/
def hermiteMatrix [CommSemiring K] (t : MultiplicationTable K n) (v : Fin n → K) :
    Matrix (Fin n) (Fin n) K :=
  let traceBasis (k : Fin n) := ∑ j, t.product k j j
  let unitGram (i j : Fin n) := ∑ k, t.product i j k * traceBasis k
  let weightedTrace (k : Fin n) := ∑ i, v i * unitGram i k
  Matrix.of fun i j => ∑ k, t.product i j k * weightedTrace k

/-- The table contraction is the matrix of the weighted trace pairing in the represented basis. -/
theorem hermiteMatrix_eq_weightedHermiteMatrix [Field K] [CommRing A] [Algebra K A]
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) (ht : t.Represents b)
    (h : A) :
    t.hermiteMatrix (fun k => b.repr h k) = weightedHermiteMatrix b h := by
  sorry

/-- The query given by the sign variations of the Hermite characteristic polynomial
and its reflection. -/
noncomputable def tarskiQuery [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (t : MultiplicationTable K n) (v : Fin n → K) : ℤ :=
  let p := (t.hermiteMatrix v).charpoly
  (p.signVariations : ℤ) - (p.comp (-Polynomial.X)).signVariations

/-- The Hermite query sums the signs of the weighting element under algebra maps
into an ordered real closed extension. -/
theorem tarskiQuery_eq_sum [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [CommRing A] [Algebra K A] {R : Type*} [Field R] [LinearOrder R]
    [IsStrictOrderedRing R] [IsRealClosed R] [Algebra K R]
    (hKR : StrictMono (algebraMap K R))
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) (ht : t.Represents b)
    (h : A) [Fintype (A →ₐ[K] R)] :
    t.tarskiQuery (fun k => b.repr h k) =
      ∑ φ : A →ₐ[K] R, (SignType.sign (φ h) : ℤ) := by
  sorry

/-- For a finite polynomial quotient the Hermite query sums the signs on the distinct
points of the real zero locus. -/
theorem tarskiQuery_eq_sum_zeroLocus {K R : Type*} {n N : ℕ}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Field R] [LinearOrder R]
    [IsStrictOrderedRing R] [IsRealClosed R] [Algebra K R]
    (hKR : StrictMono (algebraMap K R)) (I : Ideal (MvPolynomial (Fin n) K))
    (b : Module.Basis (Fin N) K (MvPolynomial (Fin n) K ⧸ I))
    (t : MultiplicationTable K N) (ht : t.Represents b) (g : MvPolynomial (Fin n) K)
    [Fintype (MvPolynomial.zeroLocus R I)] :
    t.tarskiQuery (fun k => b.repr (Ideal.Quotient.mk I g) k) =
      ∑ a : MvPolynomial.zeroLocus R I, (SignType.sign (MvPolynomial.aeval a.val g) : ℤ) := by
  sorry

end MultiplicationTable

open scoped Matrix

/-- Query rows yield the sign moments by multiplying the candidate sign matrix by
the vector of counts, provided every sample sign vector occurs among the distinct columns. -/
theorem signMomentMatrix_mulVec {B R S C E : Type*} {s : ℕ}
    [CommMonoid B] [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [Fintype S] [Fintype C]
    (ev : S → B →* R) (q : Fin s → B)
    (columns : C → Fin s → SignType) (rows : E → Fin s → Fin 3)
    (hinj : Function.Injective columns)
    (cover : ∀ a : S, ∃ c, columns c = fun j => SignType.sign (ev a (q j))) :
    (Matrix.of fun e c => ∏ j, (columns c j : ℚ) ^ (rows e j).val) *ᵥ
        (fun c => (Function.occCount (fun a j => SignType.sign (ev a (q j))) (columns c) : ℚ)) =
      fun e => ∑ a : S, (SignType.sign (ev a (∏ j, q j ^ (rows e j).val)) : ℚ) := by
  sorry

open TauCeti.SignDetermination in
/-- On distinct columns extending the old sign words, adapted rows can be chosen
from the three extensions of the old adapted rows. -/
theorem exists_adapted_rows_succ {s : ℕ} {C C' : Type*} [Fintype C] [DecidableEq C]
    [Fintype C'] [DecidableEq C']
    (cols : C → Fin s → SignType) (rows : C → Fin s → Fin 3)
    (hE : IsUnit ((fullMatrix (Fin s)).submatrix rows cols))
    (cols' : C' → Fin (s + 1) → SignType) (hinj : Function.Injective cols')
    (htail : ∀ c', ∃ c, cols c = Fin.tail (cols' c')) :
    ∃ rows' : C' → Fin (s + 1) → Fin 3,
      (∀ c', ∃ c, rows c = Fin.tail (rows' c')) ∧
        IsUnit ((fullMatrix (Fin (s + 1))).submatrix rows' cols') := by
  sorry

/-- In the power basis of the quotient by a nonzero polynomial, the Hermite
characteristic-polynomial query agrees with the univariate Tarski query. -/
theorem weightedQuery_eq_polynomial_tarskiQuery {K R : Type*}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R] [Algebra K R]
    (hKR : StrictMono (algebraMap K R)) (p g : Polynomial K) (hp : p ≠ 0) :
    let b := (AdjoinRoot.powerBasis hp).basis
    let P := (weightedHermiteMatrix b (AdjoinRoot.mk p g)).charpoly
    (P.signVariations : ℤ) - (P.comp (-Polynomial.X)).signVariations =
      Polynomial.tarskiQuery (p.map (algebraMap K R)) (g.map (algebraMap K R)) := by
  sorry

end TauCetiRoadmap.MultivariateSignDetermination
