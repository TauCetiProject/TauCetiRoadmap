import Mathlib
import TauCeti.Analysis.Normed.Ring.StableSequence
import TauCeti.Analysis.InnerProductSpace.SingularValues
import TauCeti.LinearAlgebra.Matrix.PerronFrobenius.Nonnegative

/-!
# Krylov subspace methods and optimal relaxation: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose.

Conventions (README, Conventions). Matrices are Mathlib matrices `Matrix ι ι 𝕜` over an `RCLike`
field `𝕜` on a finite index type `ι`, possibly empty, acting on column vectors `ι → 𝕜` by
`Matrix.mulVec`; where a square unitary matrix of Arnoldi vectors or a Householder product
enters, the index type is `Fin n`. The Euclidean norm of a vector is `energyNorm 1 v`, as in
IterativeMethodsForLinearSystems; Mathlib's norm on `ι → 𝕜` is the sup norm and is not used.
Matrix norms are Mathlib's scoped instance `Matrix.Norms.L2Operator`, opened in the section of
each statement that uses one. The spectral radius is Mathlib's `spectralRadius ℂ`, in `ℝ≥0∞`;
for a real matrix it is taken of the complexified matrix. Indices are zero-based: the sources'
first Arnoldi vector `q₁` is `lanczosVec A b 0`. Every use of `⁻¹` carries a hypothesis that makes
it genuine, or the statement is true at Mathlib's junk value `0`.

Definitions owned by other roadmaps are verbatim local copies whose docstrings name their owner:
from IterativeMethodsForLinearSystems `energyNorm`, `krylov`, `IsCGIterate`, `IsGMRESIterate`,
`jacobiMatrix`, `strictLowerPart`, `strictUpperPart` and `sorMatrix`; from
KrylovMethodsAndOrthogonalPolynomials `lanczosVec`, `lanczosMatrix`, `hsStepSize`, `hsStep` and
`hsIterate`; from MatrixFactorizationsAndSparseElimination `IsEigenvalueEnumeration` and
`householder`; from DenseEigenvalueAlgorithms `IsTridiagonal` and `IsUnreducedHessenberg`.

Declarations proved here, as Checks: `krylov_le_succ`,
`IsGMRESIterate.energyNorm_one_residual_succ_le`, `arnoldiMatrix_castSucc`, `isPCGIterate_one` and
`pcgStep_one`.

The `#check` lines at the end of the file pin the Mathlib and Tau Ceti declarations that the
README names in its routes, `*Needs:*` lines and supplier contracts.
-/

noncomputable section

open Polynomial Matrix Filter Topology
open scoped ComplexOrder

namespace TauCetiRoadmap.KrylovSubspaceMethodsAndOptimalRelaxation

/-! ## Copies of definitions owned by IterativeMethodsForLinearSystems -/

section CopiesIM

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- Local copy of IterativeMethodsForLinearSystems §3.4 (`energyNorm`): the energy norm
`‖v‖_A = √(Re (v* A v))`; for `A = 1` it is the Euclidean norm. -/
def energyNorm (A : Matrix ι ι 𝕜) (v : ι → 𝕜) : ℝ :=
  √(RCLike.re (star v ⬝ᵥ (A *ᵥ v)))

/-- Local copy of IterativeMethodsForLinearSystems §4.1 (`krylov`): the Krylov space
`K_k(A, r) = span {r, A r, …, A^(k−1) r}`. -/
def krylov (A : Matrix ι ι 𝕜) (r : ι → 𝕜) (k : ℕ) : Submodule 𝕜 (ι → 𝕜) :=
  Submodule.span 𝕜 (Set.range fun i : Fin k => (A ^ (i : ℕ)) *ᵥ r)

/-- Local copy of IterativeMethodsForLinearSystems §4.2 (`IsCGIterate`): `x` is a `k`-th
conjugate gradient iterate for `A x = b` from `x₀`: it lies in `x₀ + K_k(A, b − A x₀)` and
minimises the energy norm of the error `x − A⁻¹ b` there. -/
def IsCGIterate (A : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) (x : ι → 𝕜) : Prop :=
  x - x₀ ∈ krylov A (b - A *ᵥ x₀) k ∧
    ∀ y, y - x₀ ∈ krylov A (b - A *ᵥ x₀) k →
      energyNorm A (x - A⁻¹ *ᵥ b) ≤ energyNorm A (y - A⁻¹ *ᵥ b)

/-- Local copy of IterativeMethodsForLinearSystems §5.1 (`IsGMRESIterate`): `x` is a `k`-th
minimal residual (GMRES) iterate for `A x = b` from `x₀`: it lies in `x₀ + K_k(A, b − A x₀)` and
minimises the Euclidean norm of the residual `b − A x` there. -/
def IsGMRESIterate (A : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) (x : ι → 𝕜) : Prop :=
  x - x₀ ∈ krylov A (b - A *ᵥ x₀) k ∧
    ∀ y, y - x₀ ∈ krylov A (b - A *ᵥ x₀) k →
      energyNorm 1 (b - A *ᵥ x) ≤ energyNorm 1 (b - A *ᵥ y)

/-- Local copy of IterativeMethodsForLinearSystems §2.1 (`jacobiMatrix`): the Jacobi iteration
matrix `1 − D⁻¹ A`, where `D` is the diagonal part of `A`. -/
def jacobiMatrix (A : Matrix ι ι 𝕜) : Matrix ι ι 𝕜 :=
  1 - (diagonal A.diag)⁻¹ * A

end CopiesIM

section CopiesSOR

variable {ι 𝕜 : Type*} [Fintype ι] [LinearOrder ι] [RCLike 𝕜]

/-- Local copy of IterativeMethodsForLinearSystems §2.1 (`strictLowerPart`): the strictly lower
triangular part `L` of `A`. -/
def strictLowerPart (A : Matrix ι ι 𝕜) : Matrix ι ι 𝕜 :=
  Matrix.of fun i j => if j < i then A i j else 0

/-- Local copy of IterativeMethodsForLinearSystems §2.1 (`strictUpperPart`): the strictly upper
triangular part `U` of `A`. -/
def strictUpperPart (A : Matrix ι ι 𝕜) : Matrix ι ι 𝕜 :=
  Matrix.of fun i j => if i < j then A i j else 0

/-- Local copy of IterativeMethodsForLinearSystems §2.1 (`sorMatrix`): the SOR iteration matrix
`(D + ω L)⁻¹ ((1 − ω) D − ω U)` with relaxation parameter `ω`; `ω = 1` gives the Gauss–Seidel
matrix. -/
def sorMatrix (A : Matrix ι ι 𝕜) (ω : ℝ) : Matrix ι ι 𝕜 :=
  (diagonal A.diag + ω • strictLowerPart A)⁻¹ *
    ((1 - ω) • diagonal A.diag - ω • strictUpperPart A)

end CopiesSOR

/-! ## Copies of definitions owned by KrylovMethodsAndOrthogonalPolynomials -/

section Copies3019

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- Local copy of KrylovMethodsAndOrthogonalPolynomials §2.1 (`lanczosVec`): the Gram–Schmidt
orthonormalization of `b, A b, A² b, …` (Mathlib's, which returns `0` at a vector dependent on the
earlier ones). For a general matrix these are the Arnoldi vectors. -/
def lanczosVec (A : Matrix ι ι 𝕜) (b : ι → 𝕜) (j : ℕ) : ι → 𝕜 :=
  (InnerProductSpace.gramSchmidtNormed 𝕜
    (fun i : ℕ => (WithLp.toLp 2 ((A ^ i) *ᵥ b) : EuclideanSpace 𝕜 ι)) j).ofLp

/-- Local copy of KrylovMethodsAndOrthogonalPolynomials §2.1 (`lanczosMatrix`): the matrix
`T_k = Q_k* A Q_k` of the first `k` Lanczos vectors; for a general matrix it is the Arnoldi
matrix `H_k`. -/
def lanczosMatrix (A : Matrix ι ι 𝕜) (b : ι → 𝕜) (k : ℕ) : Matrix (Fin k) (Fin k) 𝕜 :=
  Matrix.of fun i j => star (lanczosVec A b i) ⬝ᵥ (A *ᵥ lanczosVec A b j)

/-- Local copy of KrylovMethodsAndOrthogonalPolynomials §3.2 (`hsStepSize`): the step size
`γ = (r* r)(p* A p)⁻¹` of the Hestenes–Stiefel recurrence at the state `(x, r, p)`. -/
def hsStepSize (A : Matrix ι ι 𝕜) (s : (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜)) : 𝕜 :=
  (star s.2.1 ⬝ᵥ s.2.1) * (star s.2.2 ⬝ᵥ (A *ᵥ s.2.2))⁻¹

/-- Local copy of KrylovMethodsAndOrthogonalPolynomials §3.2 (`hsStep`): one step of the
Hestenes–Stiefel recurrence on the state (iterate, residual, direction). -/
def hsStep (A : Matrix ι ι 𝕜) (s : (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜)) :
    (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜) :=
  let r' := s.2.1 - hsStepSize A s • (A *ᵥ s.2.2)
  (s.1 + hsStepSize A s • s.2.2, r', r' + ((star r' ⬝ᵥ r') * (star s.2.1 ⬝ᵥ s.2.1)⁻¹) • s.2.2)

/-- Local copy of KrylovMethodsAndOrthogonalPolynomials §3.2 (`hsIterate`): the `k`-th state of
the Hestenes–Stiefel recurrence started at `(x₀, b − A x₀, b − A x₀)`. -/
def hsIterate (A : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) : (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜) :=
  (hsStep A)^[k] (x₀, b - A *ᵥ x₀, b - A *ᵥ x₀)

end Copies3019

/-! ## Copies of definitions owned by the family roadmaps -/

section CopiesFamily

/-- Local copy of MatrixFactorizationsAndSparseElimination §1.2 (`IsEigenvalueEnumeration`):
`α` enumerates the eigenvalues of `A` with algebraic multiplicity: the multiset of its values is
the multiset of roots of the characteristic polynomial. -/
def IsEigenvalueEnumeration {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ) (α : Fin n → ℂ) : Prop :=
  (List.ofFn α : Multiset ℂ) = A.charpoly.roots

variable {𝕜 : Type*} [RCLike 𝕜]

/-- Local copy of MatrixFactorizationsAndSparseElimination §5.1 (`householder`): the
Householder reflector `I - 2 v vᴴ / (vᴴ v)`; it is `I` for `v = 0`. -/
def householder {m : ℕ} (v : Fin m → 𝕜) : Matrix (Fin m) (Fin m) 𝕜 :=
  1 - (2 / (star v ⬝ᵥ v)) • vecMulVec v (star v)

section HessenbergCopies

variable {n : ℕ}

/-- Local copy of DenseEigenvalueAlgorithms §5.1 (`IsTridiagonal`): `M` is tridiagonal: it and its
transpose are upper Hessenberg. -/
def IsTridiagonal {R : Type*} [Zero R] (M : Matrix (Fin n) (Fin n) R) : Prop :=
  M.IsUpperHessenberg ∧ Mᵀ.IsUpperHessenberg

/-- Local copy of DenseEigenvalueAlgorithms §5.2 (`IsUnreducedHessenberg`): `H` is an unreduced
upper Hessenberg matrix: upper Hessenberg with every subdiagonal entry nonzero. -/
def IsUnreducedHessenberg {K : Type*} [Zero K] (H : Matrix (Fin n) (Fin n) K) : Prop :=
  H.IsUpperHessenberg ∧ ∀ i j : Fin n, i.val = j.val + 1 → H i j ≠ 0

end HessenbergCopies

end CopiesFamily

/-! ## Layer 1: the Arnoldi relation and Hessenberg reduction -/

section Arnoldi

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- Check of 1.1: the Krylov spaces increase with their order. -/
theorem krylov_le_succ (A : Matrix ι ι 𝕜) (r : ι → 𝕜) (k : ℕ) :
    krylov A r k ≤ krylov A r (k + 1) :=
  Submodule.span_mono (by rintro _ ⟨i, rfl⟩; exact ⟨Fin.castSucc i, rfl⟩)

/-- 1.1: the matrix `Q_m` whose columns are the first `m` Arnoldi vectors. -/
def arnoldiBasis (A : Matrix ι ι 𝕜) (b : ι → 𝕜) (m : ℕ) : Matrix ι (Fin m) 𝕜 :=
  Matrix.of fun i j => lanczosVec A b j i

/-- 1.2: the extended Hessenberg matrix `H̲_m = Q_(m+1)* A Q_m` of size `(m + 1) × m`. -/
def arnoldiMatrix (A : Matrix ι ι 𝕜) (b : ι → 𝕜) (m : ℕ) : Matrix (Fin (m + 1)) (Fin m) 𝕜 :=
  Matrix.of fun i j => star (lanczosVec A b i) ⬝ᵥ (A *ᵥ lanczosVec A b j)

/-- 1.1: **the Arnoldi basis.** The first `j` Arnoldi vectors span `K_j(A, b)` for every `j`; the
`j`-th Arnoldi vector is nonzero exactly when `j` is below the grade of `b`; and when
`dim K_m(A, b) = m` the first `m` of them are orthonormal. -/
theorem lanczosVec_spec (A : Matrix ι ι 𝕜) (b : ι → 𝕜) :
    (∀ j : ℕ, Submodule.span 𝕜 (Set.range fun i : Fin j => lanczosVec A b i) = krylov A b j) ∧
      (∀ j : ℕ, lanczosVec A b j ≠ 0 ↔ j < Module.finrank 𝕜 (krylov A b (Fintype.card ι))) ∧
      ∀ m : ℕ, Module.finrank 𝕜 (krylov A b m) = m →
        (arnoldiBasis A b m)ᴴ * arnoldiBasis A b m = 1 := by
  sorry

/-- 1.1: **the Krylov matrix is `Q_m R_m`.** If `dim K_m(A, b) = m`, the matrix with columns
`b, A b, …, A^(m−1) b` is `Q_m R_m` with `R_m` upper triangular with positive diagonal. -/
theorem exists_krylovColumns_eq_arnoldiBasis_mul (A : Matrix ι ι 𝕜) (b : ι → 𝕜) {m : ℕ}
    (hm : Module.finrank 𝕜 (krylov A b m) = m) :
    ∃ R : Matrix (Fin m) (Fin m) 𝕜, R.IsUpperTriangular ∧ (∀ i, 0 < R i i) ∧
      Matrix.of (fun i (j : Fin m) => (A ^ (j : ℕ) *ᵥ b) i) = arnoldiBasis A b m * R := by
  sorry

/-- 1.2: **the Arnoldi matrix is upper Hessenberg** for every `A`, `b` and `m`, with real
nonnegative subdiagonal entries, which are positive when `dim K_m(A, b) = m`. -/
theorem lanczosMatrix_isUpperHessenberg (A : Matrix ι ι 𝕜) (b : ι → 𝕜) (m : ℕ) :
    (lanczosMatrix A b m).IsUpperHessenberg ∧
      (∀ i j : Fin m, i.val = j.val + 1 → 0 ≤ lanczosMatrix A b m i j) ∧
      (Module.finrank 𝕜 (krylov A b m) = m →
        ∀ i j : Fin m, i.val = j.val + 1 → 0 < lanczosMatrix A b m i j) := by
  sorry

/-- Check of 1.2: the leading `m × m` block of `H̲_m` is `H_m`. -/
theorem arnoldiMatrix_castSucc (A : Matrix ι ι 𝕜) (b : ι → 𝕜) (m : ℕ) (i j : Fin m) :
    arnoldiMatrix A b m (Fin.castSucc i) j = lanczosMatrix A b m i j :=
  rfl

/-- 1.2: **the Arnoldi relation** `A Q_m = Q_(m+1) H̲_m`, for every `A`, `b` and `m`; the entries
of `H̲_m` more than one below the diagonal vanish; and if `K_(m+1)(A, b) = K_m(A, b)` then
`A Q_m = Q_m H_m`. -/
theorem arnoldi_relation (A : Matrix ι ι 𝕜) (b : ι → 𝕜) (m : ℕ) :
    A * arnoldiBasis A b m = arnoldiBasis A b (m + 1) * arnoldiMatrix A b m ∧
      (∀ (i : Fin (m + 1)) (j : Fin m), j.val + 1 < i.val → arnoldiMatrix A b m i j = 0) ∧
      (krylov A b (m + 1) = krylov A b m →
        A * arnoldiBasis A b m = arnoldiBasis A b m * lanczosMatrix A b m) := by
  sorry

/-- 1.2: at an invariant Krylov space of dimension `m`, every eigenvalue of `H_m` is an
eigenvalue of `A`. -/
theorem spectrum_lanczosMatrix_subset (A : Matrix ι ι 𝕜) (b : ι → 𝕜) {m : ℕ}
    (hm : Module.finrank 𝕜 (krylov A b m) = m) (hinv : krylov A b (m + 1) = krylov A b m) :
    spectrum 𝕜 (lanczosMatrix A b m) ⊆ spectrum 𝕜 A := by
  sorry

/-- 1.3: **the Arnoldi polynomial.** If `dim K_m(A, b) = m`, the characteristic polynomial `χ` of
`H_m` satisfies the Galerkin condition `χ(A) b ⊥ K_m(A, b)`, and it is the unique monic
polynomial of degree `m` that minimises `‖p(A) b‖`. -/
theorem charpoly_lanczosMatrix_spec (A : Matrix ι ι 𝕜) (b : ι → 𝕜) {m : ℕ}
    (hm : Module.finrank 𝕜 (krylov A b m) = m) :
    (∀ v ∈ krylov A b m, star v ⬝ᵥ (aeval A (lanczosMatrix A b m).charpoly *ᵥ b) = 0) ∧
      ∀ p : 𝕜[X], p.Monic → p.natDegree = m →
        energyNorm 1 (aeval A (lanczosMatrix A b m).charpoly *ᵥ b) ≤
            energyNorm 1 (aeval A p *ᵥ b) ∧
          (energyNorm 1 (aeval A p *ᵥ b) =
              energyNorm 1 (aeval A (lanczosMatrix A b m).charpoly *ᵥ b) →
            p = (lanczosMatrix A b m).charpoly) := by
  sorry

end Arnoldi

section ArnoldiSquare

variable {𝕜 : Type*} [RCLike 𝕜] {n : ℕ}

/-- 1.4: **Arnoldi is a Hessenberg reduction.** If the grade of `b` is the full order `n + 1`,
the Arnoldi basis `Q` is unitary with first column `b / ‖b‖`, and `Qᴴ A Q = H` is unreduced upper
Hessenberg. -/
theorem arnoldiBasis_isUnreducedHessenberg (A : Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜)
    (b : Fin (n + 1) → 𝕜) (hb : Module.finrank 𝕜 (krylov A b (n + 1)) = n + 1) :
    arnoldiBasis A b (n + 1) ∈ unitary (Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜) ∧
      (∀ i, arnoldiBasis A b (n + 1) i 0 = b i / (energyNorm 1 b : 𝕜)) ∧
      (arnoldiBasis A b (n + 1))ᴴ * A * arnoldiBasis A b (n + 1) = lanczosMatrix A b (n + 1) ∧
      IsUnreducedHessenberg (lanczosMatrix A b (n + 1)) := by
  sorry

/-- 1.4: **uniqueness of Hessenberg reductions.** Let `U` be unitary with first column a
unimodular multiple of `b / ‖b‖` and `Uᴴ A U` upper Hessenberg. Then `Uᴴ A U` is unreduced exactly
when the grade of `b` is `n + 1`, and in that case `U = Q S` for the Arnoldi basis `Q` and a phase
matrix `S`, with `Uᴴ A U = Sᴴ H S`. -/
theorem eq_arnoldiBasis_mul_phase (A : Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜)
    (b : Fin (n + 1) → 𝕜) {U : Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜}
    (hU : U ∈ unitary (Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜)) (σ : 𝕜) (hσ : ‖σ‖ = 1)
    (hcol : ∀ i, U i 0 = σ * (b i / (energyNorm 1 b : 𝕜))) (hH : (Uᴴ * A * U).IsUpperHessenberg) :
    (Module.finrank 𝕜 (krylov A b (n + 1)) = n + 1 ↔ IsUnreducedHessenberg (Uᴴ * A * U)) ∧
      (IsUnreducedHessenberg (Uᴴ * A * U) →
        ∃ s : Fin (n + 1) → 𝕜, (∀ i, ‖s i‖ = 1) ∧ U = arnoldiBasis A b (n + 1) * diagonal s ∧
          Uᴴ * A * U = (diagonal s)ᴴ * lanczosMatrix A b (n + 1) * diagonal s) := by
  sorry

end ArnoldiSquare

section KPS

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- 1.5: **the Kaniel–Paige–Saad bound for the smallest Ritz value.** Let `A` be Hermitian with
every eigenvalue equal to `λ` or in `[c, a]`, `λ < c`, and let `w > 0` be the squared norm of the
component of `b` in the eigenspace of `λ`. For `k + 1` at most the grade of `b`, every Ritz value
`θ` of `T_(k+1)` is at least `λ`, and some Ritz value satisfies
`θ ≤ λ + (a − λ) ((‖b‖² − w)/w) / T_k(1 + 2(c − λ)/(a − c))²`. -/
theorem exists_eigenvalue_lanczosMatrix_le {A : Matrix ι ι 𝕜} (hA : A.IsHermitian) (b : ι → 𝕜)
    {lam a c : ℝ} (hspec : ∀ i, hA.eigenvalues i = lam ∨ hA.eigenvalues i ∈ Set.Icc c a)
    (hc : lam < c)
    (hw : 0 < ∑ i ∈ Finset.univ.filter (fun i => hA.eigenvalues i = lam),
      ‖hA.eigenvectorBasis.repr (WithLp.toLp 2 b) i‖ ^ 2)
    {k : ℕ} (hk : k + 1 ≤ Module.finrank 𝕜 (krylov A b (Fintype.card ι))) :
    let w := ∑ i ∈ Finset.univ.filter (fun i => hA.eigenvalues i = lam),
      ‖hA.eigenvectorBasis.repr (WithLp.toLp 2 b) i‖ ^ 2
    (∀ (θ : ℝ) (s : Fin (k + 1) → 𝕜), s ≠ 0 → lanczosMatrix A b (k + 1) *ᵥ s = (θ : 𝕜) • s →
        lam ≤ θ) ∧
      ∃ (θ : ℝ) (s : Fin (k + 1) → 𝕜), s ≠ 0 ∧ lanczosMatrix A b (k + 1) *ᵥ s = (θ : 𝕜) • s ∧
        θ ≤ lam + (a - lam) * ((energyNorm 1 b ^ 2 - w) / w) /
          ((Chebyshev.T ℝ k).eval (1 + 2 * (c - lam) / (a - c))) ^ 2 := by
  sorry

end KPS

/-! ## Layer 2: Golub–Kahan bidiagonalization -/

section Bidiagonal

variable {𝕜 : Type*} [RCLike 𝕜] {m n : ℕ}

/-- 2.1: `B` is upper bidiagonal: its nonzero entries lie on the diagonal and the first
superdiagonal. For `n ≤ m` an `m × n` upper bidiagonal matrix is `[J; 0]` with `J` square upper
bidiagonal. -/
def IsUpperBidiagonal {R : Type*} [Zero R] (B : Matrix (Fin m) (Fin n) R) : Prop :=
  ∀ i j, B i j ≠ 0 → j.val = i.val ∨ j.val = i.val + 1

/-- 2.1: **Golub–Kahan bidiagonalization.** For `n ≤ m`, there are `n` Householder reflectors on
the left, the `k`th acting on the coordinates from `k` on, and `n − 2` on the right, the `k`th
acting on the coordinates after `k`, whose products `P`, `Q` are unitary with `Pᴴ A Q` upper
bidiagonal. -/
theorem exists_householder_isUpperBidiagonal (A : Matrix (Fin m) (Fin n) 𝕜) (h : n ≤ m) :
    ∃ (u : Fin n → Fin m → 𝕜) (v : Fin (n - 2) → Fin n → 𝕜),
      (∀ (k : Fin n) (i : Fin m), i.val < k.val → u k i = 0) ∧
      (∀ (k : Fin (n - 2)) (i : Fin n), i.val ≤ k.val → v k i = 0) ∧
      let P := (List.ofFn fun k ↦ householder (u k)).prod
      let Q := (List.ofFn fun k ↦ householder (v k)).prod
      P ∈ unitary (Matrix (Fin m) (Fin m) 𝕜) ∧ Q ∈ unitary (Matrix (Fin n) (Fin n) 𝕜) ∧
        IsUpperBidiagonal (Pᴴ * A * Q) := by
  sorry

/-- 2.1: if `Pᴴ A Q` is upper bidiagonal for unitary `P`, `Q` and `n ≤ m`, its top block `J`
has the singular values of `A`, and `Jᴴ J = Qᴴ Aᴴ A Q` is Hermitian tridiagonal. -/
theorem IsUpperBidiagonal.spec {A : Matrix (Fin m) (Fin n) 𝕜} {P : Matrix (Fin m) (Fin m) 𝕜}
    {Q : Matrix (Fin n) (Fin n) 𝕜} (hP : P ∈ unitary (Matrix (Fin m) (Fin m) 𝕜))
    (hQ : Q ∈ unitary (Matrix (Fin n) (Fin n) 𝕜)) (h : n ≤ m)
    (hB : IsUpperBidiagonal (Pᴴ * A * Q)) :
    let J := (Pᴴ * A * Q).submatrix (Fin.castLE h) id
    (∀ i, J.toEuclideanLin.singularValues i = A.toEuclideanLin.singularValues i) ∧
      Jᴴ * J = Qᴴ * (Aᴴ * A) * Q ∧ (Jᴴ * J).IsHermitian ∧ IsTridiagonal (Jᴴ * J) := by
  sorry

/-- 2.2: **the Golub–Reinsch step.** Let `J` be square upper bidiagonal of order `n + 1` with
`M = Jᴴ J` unreduced, let `M − k I = Q₀ R₀` be a QR factorization for a real shift `k`, and let
`S`, `T` be unitary with `T` having the first column of `Q₀` and `J' = Sᴴ J T` upper bidiagonal.
Then `J'ᴴ J' = Dᴴ (R₀ Q₀ + k I) D` for a phase matrix `D`: one bidiagonal step is one shifted QR
step on `Jᴴ J`. -/
theorem exists_phase_conjTranspose_mul_self_eq_shiftedQRStep
    {J S T Q₀ R₀ : Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜} (hJ : IsUpperBidiagonal J)
    (hM : IsUnreducedHessenberg (Jᴴ * J)) (k : ℝ)
    (hQ₀ : Q₀ ∈ unitary (Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜)) (hR₀ : R₀.IsUpperTriangular)
    (hQR : Jᴴ * J - (k : 𝕜) • 1 = Q₀ * R₀)
    (hS : S ∈ unitary (Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜))
    (hT : T ∈ unitary (Matrix (Fin (n + 1)) (Fin (n + 1)) 𝕜)) (hcol : ∀ i, T i 0 = Q₀ i 0)
    (hJ' : IsUpperBidiagonal (Sᴴ * J * T)) :
    ∃ d : Fin (n + 1) → 𝕜, (∀ i, ‖d i‖ = 1) ∧
      (Sᴴ * J * T)ᴴ * (Sᴴ * J * T) = (diagonal d)ᴴ * (R₀ * Q₀ + (k : 𝕜) • 1) * diagonal d := by
  sorry

end Bidiagonal

/-! ## Layer 3: weak regular splittings -/

section Splittings

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- 3.1: **weak regular splittings.** If `A = M − N` with `M` invertible, `M⁻¹ ≥ 0` and
`M⁻¹ N ≥ 0` entrywise, then `ρ(M⁻¹ N) < 1` if and only if `A` is invertible with `A⁻¹ ≥ 0`. -/
theorem spectralRadius_inv_mul_lt_one_iff_of_weakRegular {A M N : Matrix ι ι ℝ}
    (hAMN : A = M - N) (hM : IsUnit M) (hMinv : ∀ i j, 0 ≤ M⁻¹ i j)
    (hG : ∀ i j, 0 ≤ (M⁻¹ * N) i j) :
    spectralRadius ℂ ((M⁻¹ * N).map ((↑) : ℝ → ℂ)) < 1 ↔ IsUnit A ∧ ∀ i j, 0 ≤ A⁻¹ i j := by
  sorry

/-- 3.2: **splittings by deleting off-diagonal entries.** Let `A` have nonpositive off-diagonal
entries and be invertible with `A⁻¹ ≥ 0`, and let `M` agree with `A` on the diagonal and, off the
diagonal, either agree with `A` or vanish. Then `M` is invertible with `M⁻¹ ≥ 0`, `N = M − A ≥ 0`
(so `A = M − N` is a regular splitting), and `ρ(M⁻¹ N) < 1`. -/
theorem spectralRadius_inv_mul_lt_one_of_offDiag_zero {A M : Matrix ι ι ℝ}
    (hZ : ∀ i j, i ≠ j → A i j ≤ 0) (hA : IsUnit A) (hAinv : ∀ i j, 0 ≤ A⁻¹ i j)
    (hdiag : ∀ i, M i i = A i i) (hoff : ∀ i j, i ≠ j → M i j = A i j ∨ M i j = 0) :
    IsUnit M ∧ (∀ i j, 0 ≤ M⁻¹ i j) ∧ (∀ i j, 0 ≤ (M - A) i j) ∧
      spectralRadius ℂ ((M⁻¹ * (M - A)).map ((↑) : ℝ → ℂ)) < 1 := by
  sorry

end Splittings

/-! ## Layer 4: Young's theory of successive over-relaxation -/

section Young

variable {ι 𝕜 : Type*} [Fintype ι] [LinearOrder ι] [RCLike 𝕜]

/-- 4.1: `A` is consistently ordered: with `L' = D⁻¹ L` and `U' = D⁻¹ U`, the characteristic
polynomial of `z L' + z⁻¹ U'` does not depend on `z ≠ 0`. -/
def IsConsistentlyOrdered (A : Matrix ι ι 𝕜) : Prop :=
  ∀ z : 𝕜, z ≠ 0 →
    (z • ((diagonal A.diag)⁻¹ * strictLowerPart A) +
        z⁻¹ • ((diagonal A.diag)⁻¹ * strictUpperPart A)).charpoly =
      ((diagonal A.diag)⁻¹ * strictLowerPart A + (diagonal A.diag)⁻¹ * strictUpperPart A).charpoly

/-- 4.1: **a criterion for consistent ordering.** If `b` is a monotone labelling of the indices by
levels and every nonzero off-diagonal entry of `A` joins adjacent levels, then `A` is consistently
ordered. This covers tridiagonal matrices (`b = Fin.val`) and block tridiagonal matrices whose
diagonal blocks are diagonal. -/
theorem isConsistentlyOrdered_of_monotone (A : Matrix ι ι 𝕜) (b : ι → ℕ) (hb : Monotone b)
    (hA : ∀ i j, i ≠ j → A i j ≠ 0 → b i = b j + 1 ∨ b j = b i + 1) :
    IsConsistentlyOrdered A := by
  sorry

/-- 4.2: **Young's eigenvalue relation.** For a consistently ordered complex `A` with nonzero
diagonal and real `ω ≠ 0`, the spectrum of the Jacobi matrix is symmetric about `0`, and a
nonzero `λ` is an eigenvalue of the SOR matrix exactly when `(λ + ω − 1)² = λ ω² μ²` for some
eigenvalue `μ` of the Jacobi matrix. -/
theorem mem_spectrum_sorMatrix_iff {A : Matrix ι ι ℂ} (hD : ∀ i, A i i ≠ 0)
    (hA : IsConsistentlyOrdered A) {ω : ℝ} (hω : ω ≠ 0) :
    (∀ μ ∈ spectrum ℂ (jacobiMatrix A), -μ ∈ spectrum ℂ (jacobiMatrix A)) ∧
      ∀ lam : ℂ, lam ≠ 0 →
        (lam ∈ spectrum ℂ (sorMatrix A ω) ↔
          ∃ μ ∈ spectrum ℂ (jacobiMatrix A), (lam + ω - 1) ^ 2 = lam * ω ^ 2 * μ ^ 2) := by
  sorry

/-- 4.3: **Young's formula.** Let `A` be a consistently ordered complex matrix of order at least
one with nonzero diagonal, whose Jacobi matrix has real spectrum and spectral radius `β < 1`, and
let `ω_opt = 2/(1 + √(1 − β²))`. For `0 < ω < 2` the SOR matrix has spectral radius
`1 − ω + ω²β²/2 + ωβ √(1 − ω + ω²β²/4)` if `ω ≤ ω_opt` and `ω − 1` otherwise, and this is below
one. -/
theorem spectralRadius_sorMatrix_eq [Nonempty ι] {A : Matrix ι ι ℂ} (hD : ∀ i, A i i ≠ 0)
    (hA : IsConsistentlyOrdered A) (hreal : ∀ μ ∈ spectrum ℂ (jacobiMatrix A), μ.im = 0)
    (hβ : spectralRadius ℂ (jacobiMatrix A) < 1) {ω : ℝ} (h0 : 0 < ω) (h2 : ω < 2) :
    let β := (spectralRadius ℂ (jacobiMatrix A)).toReal
    let ωopt := 2 / (1 + √(1 - β ^ 2))
    spectralRadius ℂ (sorMatrix A ω) =
        ENNReal.ofReal (if ω ≤ ωopt then
          1 - ω + ω ^ 2 * β ^ 2 / 2 + ω * β * √(1 - ω + ω ^ 2 * β ^ 2 / 4) else ω - 1) ∧
      spectralRadius ℂ (sorMatrix A ω) < 1 := by
  sorry

/-- 4.4: **the optimal relaxation parameter.** Under the hypotheses of 4.3,
`ρ(L_ω_opt) = ω_opt − 1`, every other real `ω` gives a strictly larger spectral radius, and
Gauss–Seidel has `ρ(L₁) = β²`. -/
theorem spectralRadius_sorMatrix_omegaOpt [Nonempty ι] {A : Matrix ι ι ℂ} (hD : ∀ i, A i i ≠ 0)
    (hA : IsConsistentlyOrdered A) (hreal : ∀ μ ∈ spectrum ℂ (jacobiMatrix A), μ.im = 0)
    (hβ : spectralRadius ℂ (jacobiMatrix A) < 1) :
    let β := (spectralRadius ℂ (jacobiMatrix A)).toReal
    let ωopt := 2 / (1 + √(1 - β ^ 2))
    spectralRadius ℂ (sorMatrix A ωopt) = ENNReal.ofReal (ωopt - 1) ∧
      (∀ ω : ℝ, ω ≠ ωopt → spectralRadius ℂ (sorMatrix A ωopt) < spectralRadius ℂ (sorMatrix A ω)) ∧
      spectralRadius ℂ (sorMatrix A 1) = ENNReal.ofReal (β ^ 2) := by
  sorry

end Young

/-! ## Layer 5: minimal residuals for general matrices -/

section GMRES

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- Check of 5.1: the residual norms of GMRES iterates do not increase. -/
theorem IsGMRESIterate.energyNorm_one_residual_succ_le {A : Matrix ι ι 𝕜} {b x₀ x x' : ι → 𝕜}
    {k : ℕ} (hx : IsGMRESIterate A b x₀ k x) (hx' : IsGMRESIterate A b x₀ (k + 1) x') :
    energyNorm 1 (b - A *ᵥ x') ≤ energyNorm 1 (b - A *ᵥ x) :=
  hx'.2 x (krylov_le_succ A _ k hx.1)

/-- 5.1: **GMRES through the Arnoldi relation.** With `r₀ = b − A x₀` and `β = ‖r₀‖`, every point
of `x₀ + K_k(A, r₀)` is `x₀ + Q_k y`, and `x₀ + Q_k y` is a `k`-th GMRES iterate exactly when `y`
minimises `‖β e₀ − H̲_k y‖` over `y ∈ 𝕜^k`; no hypothesis on `A` or on the grade is needed. -/
theorem isGMRESIterate_iff_arnoldiMatrix (A : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) :
    (∀ x, x - x₀ ∈ krylov A (b - A *ᵥ x₀) k →
        ∃ y : Fin k → 𝕜, x = x₀ + arnoldiBasis A (b - A *ᵥ x₀) k *ᵥ y) ∧
      ∀ y : Fin k → 𝕜,
        (IsGMRESIterate A b x₀ k (x₀ + arnoldiBasis A (b - A *ᵥ x₀) k *ᵥ y) ↔
          ∀ y' : Fin k → 𝕜,
            energyNorm 1 ((energyNorm 1 (b - A *ᵥ x₀) : 𝕜) • Pi.single 0 1 -
                arnoldiMatrix A (b - A *ᵥ x₀) k *ᵥ y) ≤
              energyNorm 1 ((energyNorm 1 (b - A *ᵥ x₀) : 𝕜) • Pi.single 0 1 -
                arnoldiMatrix A (b - A *ᵥ x₀) k *ᵥ y')) := by
  sorry

end GMRES

section GMRESComplex

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

open scoped Matrix.Norms.L2Operator

/-- 5.2: **the bound for diagonalizable matrices.** If a complex matrix `A` is `V diag(d) V⁻¹` with
`V` invertible and `p` has degree at most `k`, `p(0) = 1` and `|p(d i)| ≤ M` for every `i`, then
every `k`-th GMRES iterate has residual at most `κ₂(V) M ‖r₀‖`. -/
theorem IsGMRESIterate.energyNorm_one_residual_le_conditionNumber {A V : Matrix ι ι ℂ}
    (hV : IsUnit V) {d : ι → ℂ} (hA : A = V * diagonal d * V⁻¹) {b x₀ x : ι → ℂ} {k : ℕ}
    (hx : IsGMRESIterate A b x₀ k x) {p : ℂ[X]} (hp : p.natDegree ≤ k) (hp0 : p.eval 0 = 1)
    {M : ℝ} (hM : ∀ i, ‖p.eval (d i)‖ ≤ M) :
    energyNorm 1 (b - A *ᵥ x) ≤ TauCeti.conditionNumber V * M * energyNorm 1 (b - A *ᵥ x₀) := by
  sorry

/-- 5.3: **the field-of-values bound.** If a complex matrix `A` has `|v* A v| ≥ ν > 0` for every
unit vector `v`, then `A` is invertible, `ν ≤ ‖A‖₂` when the order is positive, and every `k`-th
GMRES iterate has residual at most `(1 − ν²/‖A‖₂²)^(k/2) ‖r₀‖`. -/
theorem IsGMRESIterate.energyNorm_one_residual_le_of_fieldOfValues {A : Matrix ι ι ℂ} {ν : ℝ}
    (hν : 0 < ν) (hW : ∀ v : ι → ℂ, energyNorm 1 v = 1 → ν ≤ ‖star v ⬝ᵥ (A *ᵥ v)‖) :
    IsUnit A ∧ (Nonempty ι → ν ≤ ‖A‖) ∧
      ∀ (b x₀ x : ι → ℂ) (k : ℕ), IsGMRESIterate A b x₀ k x →
        energyNorm 1 (b - A *ᵥ x) ≤ √(1 - ν ^ 2 / ‖A‖ ^ 2) ^ k * energyNorm 1 (b - A *ᵥ x₀) := by
  sorry

end GMRESComplex

/-- 5.4: **any nonincreasing residual curve is possible** (Greenbaum, Pták and Strakoš). For
positive nonincreasing `f₀ ≥ ⋯ ≥ f_(n−1) > 0` and nonzero `λ₀, …, λ_(n−1)` there are a complex
matrix `A` with these eigenvalues and a vector `b` such that every `k`-th GMRES iterate from
`x₀ = 0` has residual norm `f_k` for `k < n`, and every `n`-th iterate solves `A x = b`. -/
theorem exists_isGMRESIterate_residual_eq {n : ℕ} (f : Fin n → ℝ) (hf : Antitone f)
    (hpos : ∀ k, 0 < f k) (eigs : Fin n → ℂ) (he : ∀ j, eigs j ≠ 0) :
    ∃ (A : Matrix (Fin n) (Fin n) ℂ) (b : Fin n → ℂ), IsEigenvalueEnumeration A eigs ∧
      (∀ (k : Fin n) (x : Fin n → ℂ), IsGMRESIterate A b 0 k x →
        energyNorm 1 (b - A *ᵥ x) = f k) ∧
      ∀ x : Fin n → ℂ, IsGMRESIterate A b 0 n x → A *ᵥ x = b := by
  sorry

/-! ## Layer 6: preconditioned conjugate gradients -/

section PCG

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- 6.1: `x` is a `k`-th preconditioned conjugate gradient iterate for `A x = b` with
preconditioner `M`: it lies in `x₀ + K_k(M⁻¹ A, M⁻¹ r₀)` and minimises the energy norm of the
error there. -/
def IsPCGIterate (A M : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) (x : ι → 𝕜) : Prop :=
  x - x₀ ∈ krylov (M⁻¹ * A) (M⁻¹ *ᵥ (b - A *ᵥ x₀)) k ∧
    ∀ y, y - x₀ ∈ krylov (M⁻¹ * A) (M⁻¹ *ᵥ (b - A *ᵥ x₀)) k →
      energyNorm A (x - A⁻¹ *ᵥ b) ≤ energyNorm A (y - A⁻¹ *ᵥ b)

/-- 6.2: the step size `α = (r* M⁻¹ r)(p* A p)⁻¹` of preconditioned conjugate gradients at the
state `(x, r, p)`. -/
def pcgStepSize (A M : Matrix ι ι 𝕜) (s : (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜)) : 𝕜 :=
  (star s.2.1 ⬝ᵥ (M⁻¹ *ᵥ s.2.1)) * (star s.2.2 ⬝ᵥ (A *ᵥ s.2.2))⁻¹

/-- 6.2: one step of preconditioned conjugate gradients on the state (iterate, residual,
direction): `x' = x + α p`, `r' = r − α A p`, `z' = M⁻¹ r'`,
`p' = z' + ((r'* z')(r* M⁻¹ r)⁻¹) p`. -/
def pcgStep (A M : Matrix ι ι 𝕜) (s : (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜)) :
    (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜) :=
  let r' := s.2.1 - pcgStepSize A M s • (A *ᵥ s.2.2)
  (s.1 + pcgStepSize A M s • s.2.2, r',
    M⁻¹ *ᵥ r' + ((star r' ⬝ᵥ (M⁻¹ *ᵥ r')) * (star s.2.1 ⬝ᵥ (M⁻¹ *ᵥ s.2.1))⁻¹) • s.2.2)

/-- 6.2: the `k`-th state of preconditioned conjugate gradients started at
`(x₀, r₀, M⁻¹ r₀)`, `r₀ = b − A x₀`. -/
def pcgIterate (A M : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) : (ι → 𝕜) × (ι → 𝕜) × (ι → 𝕜) :=
  (pcgStep A M)^[k] (x₀, b - A *ᵥ x₀, M⁻¹ *ᵥ (b - A *ᵥ x₀))

/-- Check of 6.1: with `M = 1` a preconditioned iterate is a conjugate gradient iterate. -/
theorem isPCGIterate_one (A : Matrix ι ι 𝕜) (b x₀ : ι → 𝕜) (k : ℕ) (x : ι → 𝕜) :
    IsPCGIterate A 1 b x₀ k x ↔ IsCGIterate A b x₀ k x := by
  simp [IsPCGIterate, IsCGIterate]

/-- Check of 6.2: with `M = 1` the preconditioned step is the Hestenes–Stiefel step. -/
theorem pcgStep_one (A : Matrix ι ι 𝕜) : pcgStep A 1 = hsStep A := by
  funext s
  simp [pcgStep, hsStep, pcgStepSize, hsStepSize]

/-- 6.1: **the preconditioned operator.** For Hermitian `A` and positive definite `M`, `M⁻¹ A` is
self-adjoint for `⟨x, y⟩_M = y* M x`, and positive when `A` is positive definite. -/
theorem inv_mul_isSelfAdjoint_inner {A M : Matrix ι ι 𝕜} (hA : A.IsHermitian) (hM : M.PosDef) :
    (∀ x y : ι → 𝕜, star y ⬝ᵥ (M *ᵥ ((M⁻¹ * A) *ᵥ x)) = star ((M⁻¹ * A) *ᵥ y) ⬝ᵥ (M *ᵥ x)) ∧
      (A.PosDef → ∀ x : ι → 𝕜, x ≠ 0 → 0 < RCLike.re (star x ⬝ᵥ (M *ᵥ ((M⁻¹ * A) *ᵥ x)))) := by
  sorry

/-- 6.1: **transformed conjugate gradients.** If `M = C Cᴴ` with `C` invertible, `x` is a `k`-th
preconditioned iterate exactly when `Cᴴ x` is a `k`-th conjugate gradient iterate for
`(C⁻¹ A C⁻ᴴ) u = C⁻¹ b` from `Cᴴ x₀`. -/
theorem isPCGIterate_iff_isCGIterate {A M C : Matrix ι ι 𝕜} (hC : IsUnit C) (hMC : M = C * Cᴴ)
    (b x₀ : ι → 𝕜) (k : ℕ) (x : ι → 𝕜) :
    IsPCGIterate A M b x₀ k x ↔
      IsCGIterate (C⁻¹ * A * (C⁻¹)ᴴ) (C⁻¹ *ᵥ b) (Cᴴ *ᵥ x₀) k (Cᴴ *ᵥ x) := by
  sorry

/-- 6.2: **the recurrence is transformed CG.** If `M = C Cᴴ` with `C` invertible, the states of
preconditioned conjugate gradients map to those of the Hestenes–Stiefel recurrence for
`C⁻¹ A C⁻ᴴ` and `C⁻¹ b` under `(x, r, p) ↦ (Cᴴ x, C⁻¹ r, Cᴴ p)`. -/
theorem pcgIterate_eq_hsIterate {A M C : Matrix ι ι 𝕜} (hC : IsUnit C) (hMC : M = C * Cᴴ)
    (b x₀ : ι → 𝕜) (k : ℕ) :
    (Cᴴ *ᵥ (pcgIterate A M b x₀ k).1, C⁻¹ *ᵥ (pcgIterate A M b x₀ k).2.1,
        Cᴴ *ᵥ (pcgIterate A M b x₀ k).2.2) =
      hsIterate (C⁻¹ * A * (C⁻¹)ᴴ) (C⁻¹ *ᵥ b) (Cᴴ *ᵥ x₀) k := by
  sorry

/-- 6.2: **preconditioned conjugate gradients compute the minimisers.** For positive definite `A`
and `M` and every `k`, the iterate of the recurrence is the `k`-th preconditioned iterate and its
residual is `b − A x_k`. -/
theorem pcgIterate_spec {A M : Matrix ι ι 𝕜} (hA : A.PosDef) (hM : M.PosDef) (b x₀ : ι → 𝕜)
    (k : ℕ) :
    IsPCGIterate A M b x₀ k (pcgIterate A M b x₀ k).1 ∧
      (pcgIterate A M b x₀ k).2.1 = b - A *ᵥ (pcgIterate A M b x₀ k).1 := by
  sorry

/-- 6.3: **the spectral constants of the pencil.** For Hermitian `A` and positive definite `M`,
`γ M ≤ A` in the Loewner order exactly when `γ` is at most every eigenvalue of `M⁻¹ A`, and
`A ≤ Γ M` exactly when `Γ` is at least every eigenvalue of `M⁻¹ A`. -/
theorem posSemidef_sub_smul_iff {A M : Matrix ι ι 𝕜} (hA : A.IsHermitian) (hM : M.PosDef)
    (γ : ℝ) :
    ((A - γ • M).PosSemidef ↔ ∀ μ ∈ spectrum 𝕜 (M⁻¹ * A), (γ : 𝕜) ≤ μ) ∧
      ((γ • M - A).PosSemidef ↔ ∀ μ ∈ spectrum 𝕜 (M⁻¹ * A), μ ≤ (γ : 𝕜)) := by
  sorry

/-- 6.3: **the convergence bound.** If `A` is Hermitian, `M` positive definite and
`γ M ≤ A ≤ Γ M` with `0 < γ ≤ Γ`, every `k`-th preconditioned iterate satisfies
`‖x − A⁻¹ b‖_A ≤ 2 ((√κ − 1)/(√κ + 1))^k ‖x₀ − A⁻¹ b‖_A` with `κ = Γ/γ`. -/
theorem IsPCGIterate.energyNorm_sub_le {A M : Matrix ι ι 𝕜} (hA : A.IsHermitian) (hM : M.PosDef)
    {γ Γ : ℝ} (hγ : 0 < γ) (hγΓ : γ ≤ Γ) (hlo : (A - γ • M).PosSemidef)
    (hhi : (Γ • M - A).PosSemidef) {b x₀ x : ι → 𝕜} {k : ℕ} (hx : IsPCGIterate A M b x₀ k x) :
    energyNorm A (x - A⁻¹ *ᵥ b) ≤
      2 * ((√(Γ / γ) - 1) / (√(Γ / γ) + 1)) ^ k * energyNorm A (x₀ - A⁻¹ *ᵥ b) := by
  sorry

end PCG

#check @TauCeti.conditionNumber
#check @Matrix.IsUpperHessenberg
#check @Matrix.IsUpperTriangular
#check @Matrix.PosDef
#check @Matrix.PosSemidef
#check @Matrix.IsHermitian.eigenvalues
#check @Matrix.IsHermitian.eigenvectorBasis
#check @LinearMap.singularValues
#check @Matrix.toEuclideanLin
#check @InnerProductSpace.gramSchmidtNormed
#check @Polynomial.Chebyshev.T
#check @spectralRadius
#check @Matrix.charpoly
#check @Matrix.aeval_self_charpoly
#check @Matrix.det_mul
#check @Polynomial.aeval
#check @Orthonormal
#check @LinearMap.singularValues_linearIsometry_comp
#check @LinearMap.singularValues_comp_linearIsometryEquiv
#check @Matrix.exists_mulVec_eq_smul_of_nonneg

end TauCetiRoadmap.KrylovSubspaceMethodsAndOptimalRelaxation
