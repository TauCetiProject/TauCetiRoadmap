import Mathlib
import TauCeti.Geometry.RealAlgebraic.SignDetermination.Moments
import TauCeti.LinearAlgebra.Matrix.Echelon.RowReduce
import TauCeti.RingTheory.MvPolynomial.Groebner.NormalForm
import TauCeti.RingTheory.MvPolynomial.ZeroLocus

/-!
# Multivariate sign determination: suggested signatures

The roadmap is `README.md`. This file suggests Lean forms for selected targets and is not an
exhaustive checklist. The `sorry` bodies mark proposed definitions and theorems.
-/

namespace TauCetiRoadmap.MultivariateSignDetermination

/-- The Hermite matrix of multiplication by a weight in a finite algebra. For a polynomial
quotient, use the class of the test polynomial as the weight. -/
noncomputable def weightedHermiteMatrix {K A ι : Type*} [Field K] [CommRing A] [Algebra K A]
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K A) (h : A) : Matrix ι ι K :=
  Algebra.traceMatrix K b * Algebra.leftMulMatrix b h

theorem weightedHermiteMatrix_apply {K A ι : Type*} [Field K] [CommRing A] [Algebra K A]
    [Fintype ι] [DecidableEq ι] (b : Module.Basis ι K A) (h : A) (i j : ι) :
    weightedHermiteMatrix b h i j = Algebra.trace K A (h * b i * b j) := by
  have entry := congrFun (Algebra.traceMatrix_of_basis_mulVec b (h * b j)) i
  rw [mul_right_comm h (b j) (b i)] at entry
  simpa [weightedHermiteMatrix, Matrix.mul_apply, Matrix.mulVec, dotProduct,
    Algebra.leftMulMatrix_eq_repr_mul] using entry

/-- Coordinates of the unit and the multiplication table in a basis indexed by `Fin n`. -/
structure MultiplicationTable (K : Type*) (n : ℕ) where
  unit : Fin n → K
  product : Fin n → Fin n → Fin n → K

namespace MultiplicationTable

variable {K A : Type*} {n : ℕ}

def Represents [Field K] [CommRing A] [Algebra K A]
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) : Prop :=
  (∀ k, t.unit k = b.repr 1 k) ∧
    ∀ i j k, t.product i j k = b.repr (b i * b j) k

def mulCoords [CommSemiring K] (t : MultiplicationTable K n)
    (v w : Fin n → K) (k : Fin n) : K :=
  ∑ i, ∑ j, v i * w j * t.product i j k

def leftMulMatrix [CommSemiring K] (t : MultiplicationTable K n) (v : Fin n → K) :
    Matrix (Fin n) (Fin n) K :=
  Matrix.of fun k j => ∑ i, v i * t.product i j k

/-- Compute the weighted trace matrix from quotient coordinates. -/
def computeHermiteMatrix [CommSemiring K] (t : MultiplicationTable K n) (v : Fin n → K) :
    Matrix (Fin n) (Fin n) K :=
  let traceBasis (k : Fin n) := ∑ j, t.product k j j
  let unitGram (i j : Fin n) := ∑ k, t.product i j k * traceBasis k
  let weightedTrace (k : Fin n) := ∑ i, v i * unitGram i k
  Matrix.of fun i j => ∑ k, t.product i j k * weightedTrace k

theorem computeHermiteMatrix_eq_weightedHermiteMatrix
    [Field K] [CommRing A] [Algebra K A]
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) (ht : t.Represents b)
    (h : A) :
    t.computeHermiteMatrix (fun k => b.repr h k) = weightedHermiteMatrix b h := by
  sorry

/-- The procedure in RealRootCountingAndIsolation computes this from characteristic
polynomial coefficients by Descartes' rule. -/
def tarskiQuery [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (t : MultiplicationTable K n) (v : Fin n → K) : ℤ := by
  sorry

theorem tarskiQuery_eq_sum [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    [CommRing A] [Algebra K A] {R : Type*} [Field R] [LinearOrder R]
    [IsStrictOrderedRing R] [IsRealClosed R] [Algebra K R]
    (hKR : StrictMono (algebraMap K R))
    (t : MultiplicationTable K n) (b : Module.Basis (Fin n) K A) (ht : t.Represents b)
    (h : A) [Fintype (A →ₐ[K] R)] :
    t.tarskiQuery (fun k => b.repr h k) =
      ∑ φ : A →ₐ[K] R, (SignType.sign (φ h) : ℤ) := by
  sorry

end MultiplicationTable

open scoped Matrix

/-- Read the last column of the reduced augmented system when every coefficient
column is a pivot. -/
def solveMomentSystem {n : ℕ} (a : Matrix (Fin n) (Fin n) ℚ)
    (rhs : Fin n → ℚ) : Option (Fin n → ℚ) :=
  let rows := TauCeti.rowReduce (List.ofFn fun i : Fin n => Fin.snoc (a i) (rhs i))
  if h : rows.map Prod.fst = (List.finRange n).map Fin.castSucc then
    have hlen : rows.length = n := by
      simpa using congrArg List.length h
    some fun j => (rows.get (Fin.cast hlen.symm j)).2 (Fin.last n)
  else none

theorem solveMomentSystem_eq_some {n : ℕ} (a : Matrix (Fin n) (Fin n) ℚ)
    (ha : IsUnit a.det) (rhs x : Fin n → ℚ) (hx : a *ᵥ x = rhs) :
    solveMomentSystem a rhs = some x := by
  sorry

abbrev CountTable (s : ℕ) := List ((Fin s → SignType) × ℕ)

/-- Explicit unit and multiplication allow the same recursion to use quotient coordinates.
Use `solveMomentSystem` for the count update and the pivot columns from `TauCeti.rowReduce`
on the restricted transpose to select the next query rows. An exact oracle always yields
`some` table. -/
def determineCounts {B : Type*} {s : ℕ} (unit : B) (mul : B → B → B)
    (query : B → ℤ) (q : Fin s → B) : Option (CountTable s) := by
  sorry

theorem determineCounts_correct {B S R : Type*} {s : ℕ} [Fintype S]
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (unit : B) (mul : B → B → B) (query : B → ℤ) (q : Fin s → B)
    (ev : S → B → R) (ev_unit : ∀ a, ev a unit = 1)
    (ev_mul : ∀ a x y, ev a (mul x y) = ev a x * ev a y)
    (query_exact : ∀ h, query h = ∑ a : S, (SignType.sign (ev a h) : ℤ)) :
    ∃ table, determineCounts unit mul query q = some table ∧
      (table.map Prod.fst).Nodup ∧ ∀ σ k, (σ, k) ∈ table ↔
        0 < k ∧ k = Function.occCount (fun a j => SignType.sign (ev a (q j))) σ := by
  sorry

theorem determineCounts_zeroLocus {K R : Type*} {n N s : ℕ}
    [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Field R] [LinearOrder R]
    [IsStrictOrderedRing R] [IsRealClosed R] [Algebra K R]
    (hKR : StrictMono (algebraMap K R))
    (I : Ideal (MvPolynomial (Fin n) K))
    (b : Module.Basis (Fin N) K (MvPolynomial (Fin n) K ⧸ I))
    (t : MultiplicationTable K N) (ht : t.Represents b)
    (q : Fin s → MvPolynomial (Fin n) K) :
    ∃ table, determineCounts t.unit t.mulCoords t.tarskiQuery
        (fun j k => b.repr (Ideal.Quotient.mk I (q j)) k) = some table ∧
      (table.map Prod.fst).Nodup ∧ ∀ σ k, (σ, k) ∈ table ↔
        0 < k ∧ k = {a ∈ MvPolynomial.zeroLocus R I |
          ∀ j, SignType.sign (MvPolynomial.aeval a (q j)) = σ j}.ncard := by
  sorry

/-- The standard-monomial basis already in Tau Ceti is the semantic specification of
the basis computed by the finite exponent-box enumeration. -/
noncomputable def standardBasis {K : Type*} {n N : ℕ} [Field K]
    {m : MonomialOrder (Fin n)} {I : Ideal (MvPolynomial (Fin n) K)}
    {G : Set (MvPolynomial (Fin n) K)} (hG : m.IsGroebnerBasis G I)
    (enumeration : m.standardMonomials I ≃ Fin N) :
    Module.Basis (Fin N) K (MvPolynomial (Fin n) K ⧸ I) :=
  (hG.basisQuotient fun _ _ hg => isUnit_iff_ne_zero.mpr (m.leadingCoeff_ne_zero_iff.mpr hg)).reindex
    enumeration

end TauCetiRoadmap.MultivariateSignDetermination
