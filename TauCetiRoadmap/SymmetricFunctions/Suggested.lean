import Mathlib
import TauCeti.RingTheory.MvPolynomial.Symmetric.Schur.Basic
import TauCeti.Combinatorics.Young.StandardTableau.Basic
import TauCeti.Combinatorics.Young.HookLength.Basic
import TauCeti.Combinatorics.Enumerative.Partition.Dominance

/-!
# Symmetric functions: target signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

Stated here, against the pinned Mathlib and Tau Ceti, each with `sorry`: the Cauchy identity in
its `h ⊗ m` form and the dual Cauchy identity in two finite alphabets (§1.5); the Gale–Ryser
theorem (§1.3); the hook-content formula in `ℤ[q]` (§3.2);
MacMahon's box formula in `ℤ[q]` (§3.5); quasisymmetric polynomials, the fundamental
quasisymmetric polynomials, and Gessel's expansion of a Schur polynomial of a straight shape
(§§5.1, 5.3); the major-index formula for standard tableaux (§5.3).

Not statable at the pins, and therefore not stated: every statement in the stable ring `Λ_R`,
including the monomial basis, the Cauchy elements with the dual-basis criterion, the adjoint
operators, the coproduct formula for Schur functions, plethysm, the internal product and the
duality of `NSym` and `QSym` (no carrier of symmetric functions in infinitely many variables
exists at the pins); skew Schur functions and the skew Jacobi–Trudi identity (no skew Schur
polynomial exists at the pins); the principal specializations of `e_r` and `h_r` (no Gaussian
binomial coefficient exists at the pins); the λ-ring structure and its universal property (no
λ-ring exists at the pins).
-/

noncomputable section

open MvPolynomial Finset
open scoped Polynomial

namespace TauCetiRoadmap.SymmetricFunctions

/-! ## Layer 1: Cauchy kernels and transition matrices -/

/-- The family of products `xᵢ yⱼ` of the letters of two alphabets. -/
def productAlphabet (d e : ℕ) (R : Type*) [CommSemiring R] :
    Fin d × Fin e → MvPolynomial (Fin d ⊕ Fin e) R :=
  fun p => X (Sum.inl p.1) * X (Sum.inr p.2)

/-- **The Cauchy identity, `h ⊗ m` form** (§1.5): the degree-`n` complete homogeneous polynomial
of the products `xᵢ yⱼ` is `∑_{μ ⊢ n} h_μ(x) m_μ(y)`. -/
theorem sum_hsymmPart_mul_msymm (d e n : ℕ) (R : Type*) [CommRing R] :
    ∑ μ : n.Partition,
        rename Sum.inl (hsymmPart (Fin d) R μ) * rename Sum.inr (msymm (Fin e) R μ) =
      aeval (productAlphabet d e R) (hsymm (Fin d × Fin e) R n) := by
  sorry

/-- **The dual Cauchy identity** (§1.5): the degree-`n` elementary polynomial of the products
`xᵢ yⱼ` is `∑_{μ ⊢ n} s_μ(x) s_{μᵗ}(y)`. -/
theorem sum_schur_mul_schur_transpose (d e n : ℕ) (R : Type*) [CommRing R] :
    ∑ μ : n.Partition,
        rename Sum.inl (TauCeti.diagramSchurPoly d R (YoungDiagram.ofPartition μ)) *
          rename Sum.inr
            (TauCeti.diagramSchurPoly e R (YoungDiagram.ofPartition μ).transpose) =
      aeval (productAlphabet d e R) (esymm (Fin d × Fin e) R n) := by
  sorry

/-- **The Gale–Ryser theorem** (§1.3): a matrix of zeros and ones with row sums the parts of `μ`
and column sums the parts of `ν` exists exactly when the conjugate of `μ` dominates `ν`. -/
theorem exists_zeroOne_matrix_iff_dominates {n : ℕ} (μ ν : n.Partition) :
    (∃ (r c : ℕ) (A : Fin r → Fin c → Bool),
        (univ.val.map fun i => (univ.filter fun j => A i j = true).card) = μ.parts ∧
        (univ.val.map fun j => (univ.filter fun i => A i j = true).card) = ν.parts) ↔
      Nat.Partition.Dominates μ.conjugate ν := by
  sorry

/-! ## Layer 3: specializations -/

/-- The `q`-integer `[m]_q = 1 + q + ⋯ + q^{m-1}` in `ℤ[q]`; `[0]_q = 0`. -/
def qInt (m : ℕ) : ℤ[X] :=
  ∑ i ∈ range m, (Polynomial.X : ℤ[X]) ^ i

/-- The principal specialization `xᵢ ↦ qⁱ` in `n` variables, with values in `ℤ[q]`. -/
def principalSpecialization (n : ℕ) : MvPolynomial (Fin n) ℤ →ₐ[ℤ] ℤ[X] :=
  aeval fun i : Fin n => (Polynomial.X : ℤ[X]) ^ (i : ℕ)

/-- **The hook-content formula** (§3.2), with denominators cleared:
`s_μ(1, q, …, q^{n-1}) ∏_u [h(u)]_q = q^{n(μ)} ∏_{(i,j)} [n + j - i]_q`, with natural-number
subtraction. No bound on the number of rows is assumed: a diagram with more than `n` rows has
the cell `(n, 0)`, whose factor is `[0]_q = 0`, and its Schur polynomial vanishes in `n`
variables. -/
theorem principalSpecialization_diagramSchurPoly_mul_prod_hookLength (n : ℕ) (μ : YoungDiagram) :
    principalSpecialization n (TauCeti.diagramSchurPoly n ℤ μ) *
        ∏ c ∈ μ.cells, qInt (μ.hookLength c) =
      Polynomial.X ^ (∑ c ∈ μ.cells, c.1) * ∏ c ∈ μ.cells, qInt (n + c.2 - c.1) := by
  sorry

/-- **MacMahon's box formula** (§3.5): the generating function by size of the plane partitions
in the `a × b × c` box, with denominators cleared. A plane partition is a function on
`Fin a × Fin b` with values at most `c`, weakly decreasing in each argument. -/
theorem sum_planePartition_mul_prod (a b c : ℕ) :
    (∑ π ∈ (univ : Finset (Fin a × Fin b → Fin (c + 1))).filter Antitone,
          (Polynomial.X : ℤ[X]) ^ (∑ p, (π p : ℕ))) *
        ∏ i ∈ range a, ∏ j ∈ range b, qInt (i + j + 1) =
      ∏ i ∈ range a, ∏ j ∈ range b, qInt (i + j + c + 1) := by
  sorry

/-! ## Layer 5: quasisymmetric polynomials and Gessel's expansion -/

/-- A polynomial in the ordered alphabet `Fin d` is **quasisymmetric** when the coefficient of
`∏ᵢ x_{φ i}^{aᵢ}`, for positive exponents `a`, is the same for every strictly increasing `φ`
(§5.1). -/
def IsQuasisymmetric {d : ℕ} {R : Type*} [CommSemiring R] (p : MvPolynomial (Fin d) R) : Prop :=
  ∀ (k : ℕ) (a : Fin k → ℕ), (∀ i, 0 < a i) → ∀ φ ψ : Fin k ↪o Fin d,
    p.coeff (∑ i, Finsupp.single (φ i) (a i)) = p.coeff (∑ i, Finsupp.single (ψ i) (a i))

/-- Symmetric polynomials are quasisymmetric (§5.1). A sanity check that `IsQuasisymmetric` is the
intended predicate, not a headline of the roadmap. -/
theorem isQuasisymmetric_of_isSymmetric {d : ℕ} {R : Type*} [CommSemiring R]
    {p : MvPolynomial (Fin d) R} (hp : p.IsSymmetric) : IsQuasisymmetric p := by
  sorry

/-- **The fundamental quasisymmetric polynomial** of degree `n` in `d` variables attached to a
set `D` of zero-indexed descent positions: the sum of `x_{f 0} ⋯ x_{f (n-1)}` over the weakly
increasing `f` with `f i < f (i + 1)` whenever `i ∈ D` (§5.1). For a composition `α` of `n`,
`F_α` is the case `D = {s - 1 | s in the subset of α}`. -/
def fundamentalQuasisymmetric (d n : ℕ) (R : Type*) [CommSemiring R] (D : Finset ℕ) :
    MvPolynomial (Fin d) R :=
  open Classical in
  ∑ f ∈ (univ : Finset (Fin n → Fin d)).filter fun f =>
      Monotone f ∧ ∀ i j : Fin n, (i : ℕ) ∈ D → (j : ℕ) = i + 1 → f i < f j,
    ∏ i, X (f i)

/-- The fundamental quasisymmetric polynomials are quasisymmetric (§5.1). A sanity check that
`fundamentalQuasisymmetric` is the intended definition, not a headline of the roadmap. -/
theorem isQuasisymmetric_fundamentalQuasisymmetric (d n : ℕ) (R : Type*) [CommSemiring R]
    (D : Finset ℕ) : IsQuasisymmetric (fundamentalQuasisymmetric d n R D) := by
  sorry

/-- The zero-indexed **descents** of a standard tableau: the `i` such that the entry `i + 1` lies
in a row strictly below the entry `i` (§5.3). -/
def descents {μ : YoungDiagram} (T : TauCeti.StandardYoungTableau μ) : Finset ℕ :=
  open Classical in
  (range μ.card).filter fun i =>
    ∃ c c' : μ.cells, (T c : ℕ) = i ∧ (T c' : ℕ) = i + 1 ∧ c.1.1 < c'.1.1

/-- The **major index** of a standard tableau: the zero-indexed descent `i` contributes
`i + 1`. -/
def majorIndex {μ : YoungDiagram} (T : TauCeti.StandardYoungTableau μ) : ℕ :=
  ∑ i ∈ descents T, (i + 1)

/-- **Gessel's expansion** (§5.3) for a straight shape, in `d` variables:
`s_μ = ∑_T F_{Des(T)}` over the standard tableaux of shape `μ`. -/
theorem diagramSchurPoly_eq_sum_fundamentalQuasisymmetric (d : ℕ) (R : Type*) [CommRing R]
    (μ : YoungDiagram) :
    TauCeti.diagramSchurPoly d R μ =
      ∑ T : TauCeti.StandardYoungTableau μ,
        fundamentalQuasisymmetric d μ.card R (descents T) := by
  sorry

/-- **The major-index formula** (§5.3), with denominators cleared:
`(∑_T q^{maj T}) ∏_u [h(u)]_q = q^{n(μ)} [n]_q!` over the standard tableaux of shape `μ`. -/
theorem sum_pow_majorIndex_mul_prod_hookLength (μ : YoungDiagram) :
    (∑ T : TauCeti.StandardYoungTableau μ, (Polynomial.X : ℤ[X]) ^ majorIndex T) *
        ∏ c ∈ μ.cells, qInt (μ.hookLength c) =
      Polynomial.X ^ (∑ c ∈ μ.cells, c.1) * ∏ k ∈ range μ.card, qInt (k + 1) := by
  sorry

end TauCetiRoadmap.SymmetricFunctions
