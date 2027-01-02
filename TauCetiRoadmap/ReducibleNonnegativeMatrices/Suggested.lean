import Mathlib
import TauCeti.Combinatorics.Quiver.StronglyConnectedComponent

/-!
# Reducible nonnegative matrices: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The headlines are the Frobenius normal
form (1.1), the spectral radius as the largest radius of a class (2.1), the Frobenius–Victory
theorem on nonnegative eigenvectors (2.2), Frobenius's criterion for a positive eigenvector (2.3),
the preferred basis of the generalized eigenspace (3.2), Rothblum's index theorem (3.3), and the
stochastic and substochastic cases (4.1–4.3).

Matrices are real square matrices `A : Matrix n n ℝ` on a finite index type, possibly empty. The
classes of `A` are the strongly connected components of the quiver `Matrix.toQuiver A`, which has
an arrow `i ⟶ j` when `0 < A i j`; they carry Tau Ceti's reachability order, `C ≤ D` when a
vertex of `C` has a path to a vertex of `D`. A class is *final* when it is maximal (`IsMax`) and
*initial* when it is minimal (`IsMin`). Spectral radii of real matrices are Mathlib's
`spectralRadius ℂ` of the complexified matrix, in `[0, ∞]`, as in Tau Ceti's Perron–Frobenius
files; `radius A` is its real value.
-/

noncomputable section

open Matrix Filter Topology

namespace TauCetiRoadmap.ReducibleNonnegativeMatrices

variable {n : Type*} [Fintype n] [DecidableEq n]

/-! ## Conventions -/

/-- Conventions. The classes of `A`: the strongly connected components of the quiver of positive
entries `Matrix.toQuiver A`. -/
def Class (A : Matrix n n ℝ) : Type _ :=
  @Quiver.StronglyConnectedComponent n A.toQuiver

/-- Conventions. The reachability order on the classes: `C ≤ D` when a vertex of `C` has a path
of positive entries to a vertex of `D` (Tau Ceti's order on strongly connected components). -/
instance (A : Matrix n n ℝ) : PartialOrder (Class A) :=
  @Quiver.StronglyConnectedComponent.instPartialOrder n A.toQuiver

/-- Conventions. There are finitely many classes. -/
instance (A : Matrix n n ℝ) : Fintype (Class A) :=
  @Fintype.ofFinite _ (@Quotient.finite n _ (@Quiver.stronglyConnectedSetoid n A.toQuiver))

/-- Conventions. Equality of classes is decided classically. -/
instance (A : Matrix n n ℝ) : DecidableEq (Class A) :=
  Classical.decEq _

/-- Conventions. The class of the index `i`. -/
def classOf (A : Matrix n n ℝ) (i : n) : Class A :=
  @Quiver.StronglyConnectedComponent.mk n A.toQuiver i

/-- Conventions. The principal submatrix of `A` on the class `C`, the diagonal block of `C` in
the Frobenius normal form. -/
def block (A : Matrix n n ℝ) (C : Class A) :
    Matrix {i // classOf A i = C} {i // classOf A i = C} ℝ :=
  A.submatrix Subtype.val Subtype.val

/-- Conventions. The radius of the class `C`: the spectral radius of its block. -/
def classRadius (A : Matrix n n ℝ) (C : Class A) : ENNReal :=
  spectralRadius ℂ ((block A C).map ((↑) : ℝ → ℂ))

/-- Conventions. The spectral radius of a real square matrix as a real number. -/
def radius (A : Matrix n n ℝ) : ℝ :=
  (spectralRadius ℂ (A.map ((↑) : ℝ → ℂ))).toReal

/-- Conventions. A class is basic when its radius is the spectral radius of `A`. -/
def IsBasic (A : Matrix n n ℝ) (C : Class A) : Prop :=
  classRadius A C = spectralRadius ℂ (A.map ((↑) : ℝ → ℂ))

/-- Conventions. Being basic is decided classically. -/
instance (A : Matrix n n ℝ) : DecidablePred (IsBasic A) :=
  Classical.decPred _

/-! ## Layer 1: Classes and the Frobenius normal form -/

/-- 1.1 The block of a class of a nonnegative matrix is irreducible, unless the class is a single
index with a zero diagonal entry. -/
theorem block_isIrreducible_or {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) (C : Class A) :
    (block A C).IsIrreducible ∨
      ∃ i, classOf A i = C ∧ (∀ j, classOf A j = C → j = i) ∧ A i i = 0 := by
  sorry

/-- 1.1 The Frobenius normal form: a nonnegative matrix is block upper triangular for a labelling
of the indices whose fibres are exactly the classes. -/
theorem exists_blockTriangular {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    ∃ b : n → ℕ, A.BlockTriangular b ∧ ∀ i j, b i = b j ↔ classOf A i = classOf A j := by
  sorry

/-- 1.2 The characteristic polynomial of a nonnegative matrix is the product of those of the
blocks of its classes. -/
theorem charpoly_eq_prod_block {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    A.charpoly = ∏ C : Class A, (block A C).charpoly := by
  sorry

/-! ## Layer 2: The spectral radius and nonnegative eigenvectors -/

/-- 2.1 The spectral radius of a nonnegative matrix is the largest radius of its classes. -/
theorem spectralRadius_eq_iSup_classRadius {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    spectralRadius ℂ (A.map ((↑) : ℝ → ℂ)) = ⨆ C : Class A, classRadius A C := by
  sorry

/-- 2.2 The Frobenius–Victory theorem: a nonnegative matrix has a nonzero nonnegative eigenvector
for the real number `r` exactly when `r ≥ 0` is the radius of a class `C` whose radius exceeds the
radius of every class below it. -/
theorem exists_nonneg_eigenvector_iff {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) (r : ℝ) :
    (∃ x : n → ℝ, 0 ≤ x ∧ x ≠ 0 ∧ A *ᵥ x = r • x) ↔
      0 ≤ r ∧ ∃ C : Class A, classRadius A C = ENNReal.ofReal r ∧
        ∀ D < C, classRadius A D < classRadius A C := by
  sorry

/-- 2.2 For a class `C` of radius `r ≥ 0` exceeding the radius of every class below it, there is
an eigenvector for `r` that is positive at the indices whose class is at most `C` and zero
elsewhere, and every eigenvector for `r` vanishing outside those indices is a multiple of it. -/
theorem exists_eigenvector_of_distinguished {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) {r : ℝ}
    (hr : 0 ≤ r) {C : Class A} (hC : classRadius A C = ENNReal.ofReal r)
    (hD : ∀ D < C, classRadius A D < classRadius A C) :
    ∃ x : n → ℝ, (∀ i, classOf A i ≤ C → 0 < x i) ∧ (∀ i, ¬ classOf A i ≤ C → x i = 0) ∧
      A *ᵥ x = r • x ∧
      ∀ y : n → ℝ, (∀ i, ¬ classOf A i ≤ C → y i = 0) → A *ᵥ y = r • y → ∃ c : ℝ, y = c • x := by
  sorry

/-- 2.3 Frobenius: a nonnegative matrix has an eigenvector with positive entries exactly when its
basic classes are its final classes. -/
theorem exists_pos_eigenvector_iff {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    (∃ r : ℝ, ∃ x : n → ℝ, (∀ i, 0 < x i) ∧ A *ᵥ x = r • x) ↔
      ∀ C : Class A, IsBasic A C ↔ IsMax C := by
  sorry

/-- 2.4 A nonnegative matrix and its transpose both have eigenvectors with positive entries
exactly when no positive entry joins two different classes and every class is basic. -/
theorem exists_pos_eigenvector_and_transpose_iff {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    ((∃ r : ℝ, ∃ x : n → ℝ, (∀ i, 0 < x i) ∧ A *ᵥ x = r • x) ∧
        ∃ s : ℝ, ∃ y : n → ℝ, (∀ i, 0 < y i) ∧ Aᵀ *ᵥ y = s • y) ↔
      (∀ i j, 0 < A i j → classOf A i = classOf A j) ∧ ∀ C : Class A, IsBasic A C := by
  sorry

/-- 2.5 The Collatz–Wielandt infimum: on a nonempty index type, the spectral radius of a
nonnegative matrix is the greatest lower bound of the numbers `t` with `A x ≤ t x` for some `x`
with positive entries. -/
theorem isGLB_collatzWielandt [Nonempty n] {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    IsGLB {t : ℝ | ∃ x : n → ℝ, (∀ i, 0 < x i) ∧ A *ᵥ x ≤ t • x} (radius A) := by
  sorry

/-- 2.5 The infimum is attained, by a vector with positive entries, exactly when every basic class
is final. -/
theorem exists_pos_mulVec_le_iff {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    (∃ x : n → ℝ, (∀ i, 0 < x i) ∧ A *ᵥ x ≤ radius A • x) ↔
      ∀ C : Class A, IsBasic A C → IsMax C := by
  sorry

/-! ## Layer 3: The generalized eigenspace of the spectral radius -/

/-- 3.1 The algebraic multiplicity of the spectral radius of a nonnegative matrix is the number of
its basic classes. -/
theorem rootMultiplicity_charpoly_radius {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    A.charpoly.rootMultiplicity (radius A) = Nat.card {C : Class A // IsBasic A C} := by
  sorry

/-- 3.2 The preferred basis (Rothblum; Richman and Schneider): the generalized eigenspace of the
spectral radius has a basis `x C`, one vector for each basic class `C`, positive at the indices
whose class is at most `C` and zero elsewhere, with `(A - ρ) (x C)` a combination of the `x D`
whose coefficient is positive for `D < C` and zero otherwise. -/
theorem exists_preferredBasis {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    ∃ x : {C : Class A // IsBasic A C} → n → ℝ,
      ∃ c : {C : Class A // IsBasic A C} → {C : Class A // IsBasic A C} → ℝ,
        (∀ C i, classOf A i ≤ C.1 → 0 < x C i) ∧ (∀ C i, ¬ classOf A i ≤ C.1 → x C i = 0) ∧
        (∀ C D, D.1 < C.1 → 0 < c C D) ∧ (∀ C D, ¬ D.1 < C.1 → c C D = 0) ∧
        (∀ C, (A - radius A • (1 : Matrix n n ℝ)) *ᵥ x C = ∑ D, c C D • x D) ∧
        LinearIndependent ℝ x ∧
        Submodule.span ℝ (Set.range x) = Module.End.maxGenEigenspace (toLin' A) (radius A) := by
  sorry

/-- 3.3 Rothblum's index theorem: the index of the spectral radius of a nonnegative matrix, the
least `k` with `ker (A - ρ) ^ k` equal to the generalized eigenspace, is the largest number of
basic classes in a chain. -/
theorem isGreatest_basicChain_maxGenEigenspaceIndex {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j) :
    IsGreatest {k : ℕ | ∃ c : Fin k → Class A, StrictMono c ∧ ∀ t, IsBasic A (c t)}
      (Module.End.maxGenEigenspaceIndex (toLin' A) (radius A)) := by
  sorry

/-! ## Layer 4: Substochastic and stochastic matrices -/

/-- 4.1 A nonnegative matrix with row sums at most one has spectral radius less than one exactly
when from every index a path of positive entries, possibly empty, leads to a row with sum less
than one. -/
theorem spectralRadius_lt_one_iff {A : Matrix n n ℝ} (hA : ∀ i j, 0 ≤ A i j)
    (hrow : ∀ i, ∑ j, A i j ≤ 1) :
    spectralRadius ℂ (A.map ((↑) : ℝ → ℂ)) < 1 ↔
      ∀ i, ∃ k, ∑ j, A k j < 1 ∧ classOf A i ≤ classOf A k := by
  sorry

/-- 4.2 For a row-stochastic matrix the basic classes are the final classes, the eigenvalue `1`
is semisimple, and its eigenspace has dimension equal to the number of final classes, which is
also its algebraic multiplicity. -/
theorem rowStochastic_eigenvalue_one {A : Matrix n n ℝ} (hA : A ∈ rowStochastic ℝ n) :
    (∀ C : Class A, IsBasic A C ↔ IsMax C) ∧
      Module.End.maxGenEigenspace (toLin' A) 1 = Module.End.eigenspace (toLin' A) 1 ∧
      Module.finrank ℝ (Module.End.eigenspace (toLin' A) 1) = Nat.card {C : Class A // IsMax C} ∧
      A.charpoly.rootMultiplicity 1 = Nat.card {C : Class A // IsMax C} := by
  sorry

/-- 4.3 The Cesàro means of the powers of a row-stochastic matrix converge to a row-stochastic
idempotent `P` with `P A = A P = P`, whose rank is the number of final classes. -/
theorem rowStochastic_tendsto_cesaro {A : Matrix n n ℝ} (hA : A ∈ rowStochastic ℝ n) :
    ∃ P : Matrix n n ℝ,
      Tendsto (fun N : ℕ => (N : ℝ)⁻¹ • ∑ k ∈ Finset.range N, A ^ k) atTop (𝓝 P) ∧
        P ∈ rowStochastic ℝ n ∧ P * A = P ∧ A * P = P ∧ P * P = P ∧
        P.rank = Nat.card {C : Class A // IsMax C} := by
  sorry

end TauCetiRoadmap.ReducibleNonnegativeMatrices
