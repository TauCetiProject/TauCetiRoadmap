import Mathlib

/-!
# Engineered spin chains and perfect state transfer: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states its theorems
against the pinned Mathlib, each with `sorry`, together with the definitions they need; every
definition has a real body.

A chain of `n + 1` sites with nearest-neighbour couplings is a Jacobi matrix `J` of size `n + 1`:
a real symmetric tridiagonal matrix whose entries next to the diagonal are positive. It evolves
by `exp(−itJ)`, and it has perfect state transfer (PST) at time `t` when the entry of `exp(−itJ)`
in row `n` and column `0` has modulus `1`.

Seven definitions of other roadmaps are copied verbatim: `jacobiMatrix` from
SpecialFunctionsOrthogonalPolynomialsGeneral 1.3; `jac`, `IsJacobi` and `IsPersymmetric` from
FiniteJacobiMatricesAndInverseSpectralProblems 1.1 and 3.1; `unitaryEvolution`, `amplitude` and
`HasPSTAt` from SpectralQuantumWalks, Layers 0 and 2. Every headline of the README's Summary is
stated below.
-/

noncomputable section

open Polynomial Matrix

namespace TauCetiRoadmap.EngineeredSpinChainsAndPerfectStateTransfer

/-! ## Definitions copied verbatim -/

/-- 1.1 (copied verbatim from SpecialFunctionsOrthogonalPolynomialsGeneral 1.3): the truncated
Jacobi matrix `J_n`, with `b i` on the diagonal, `a i` at `(i, i + 1)` and `c i` at
`(i, i − 1)`. -/
def jacobiMatrix {R : Type*} [CommRing R] (a b c : ℕ → R) (n : ℕ) : Matrix (Fin n) (Fin n) R :=
  Matrix.of fun i j =>
    if (j : ℕ) = i then b i else if (j : ℕ) = i + 1 then a i else if (i : ℕ) = j + 1 then c i
    else 0

/-- 1.1 (copied verbatim from FiniteJacobiMatricesAndInverseSpectralProblems 1.1): the symmetric
tridiagonal matrix of size `n` with diagonal `b 0, …, b (n − 1)` and the entry `a k` at
`(k − 1, k)` and at `(k, k − 1)` for `1 ≤ k < n`. -/
def jac (b a : ℕ → ℝ) (n : ℕ) : Matrix (Fin n) (Fin n) ℝ :=
  jacobiMatrix (fun i => a (i + 1)) b a n

/-- 1.1 (copied verbatim from FiniteJacobiMatricesAndInverseSpectralProblems 1.1): a Jacobi
matrix, a symmetric tridiagonal real matrix with positive entries next to the diagonal. -/
def IsJacobi {n : ℕ} (J : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  ∃ b a : ℕ → ℝ, (∀ k, 1 ≤ k → k < n → 0 < a k) ∧ J = jac b a n

/-- 1.1 (copied verbatim from FiniteJacobiMatricesAndInverseSpectralProblems 3.1): a
persymmetric matrix, symmetric about the second diagonal,
`J i j = J (n − 1 − j) (n − 1 − i)`. -/
def IsPersymmetric {n : ℕ} (J : Matrix (Fin n) (Fin n) ℝ) : Prop :=
  Jᵀ.submatrix Fin.rev Fin.rev = J

section CopiedQuantumWalks

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- 1.1 (copied verbatim from SpectralQuantumWalks, Layer 0): the evolution `exp(−itA)`. -/
noncomputable def unitaryEvolution (A : Matrix V V ℂ) (t : ℝ) : Matrix V V ℂ :=
  NormedSpace.exp (-(Complex.I * (t : ℂ)) • A)

/-- 1.1 (copied verbatim from SpectralQuantumWalks, Layer 0): the amplitude from column state
`u` to row state `v`. -/
noncomputable def amplitude (A : Matrix V V ℂ) (t : ℝ) (u v : V) : ℂ :=
  unitaryEvolution A t v u

/-- 1.1 (copied verbatim from SpectralQuantumWalks, Layer 2): perfect state transfer from `u`
to `v` at time `t`. -/
def HasPSTAt (A : Matrix V V ℂ) (u v : V) (t : ℝ) : Prop :=
  ‖amplitude A t u v‖ = 1

end CopiedQuantumWalks

/-! ## Definitions of this roadmap -/

/-- 1.1 Perfect state transfer between the two ends of the chain `J` at time `t`:
SpectralQuantumWalks' `HasPSTAt` for the complex matrix of `J`, from site `0` to site `n`. -/
def IsPST {n : ℕ} (J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ) (t : ℝ) : Prop :=
  HasPSTAt (J.map ((↑) : ℝ → ℂ)) 0 (Fin.last n) t

/-- 4.1 The Krawtchouk chain of `n + 1` sites: no fields, and the coupling
`√(k (n + 1 − k)) / 2` between sites `k − 1` and `k`, for `1 ≤ k ≤ n`. -/
def krawtchoukChain (n : ℕ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ :=
  jac 0 (fun k => Real.sqrt ((k : ℝ) * ((n : ℝ) + 1 - k)) / 2) (n + 1)

/-! ## Layer 1: mirror symmetry -/

/-- 1.2 Kay, Lemma 2: a chain with perfect state transfer between its ends is mirror
symmetric. -/
theorem isPersymmetric_of_isPST {n : ℕ} {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ} {t : ℝ}
    (hJ : IsJacobi J) (h : IsPST J t) : IsPersymmetric J := by
  sorry

/-! ## Layer 2: the end components of the eigenvectors -/

/-- 2.1 A Jacobi matrix has `n + 1` distinct eigenvalues, and every eigenvector `v` for an
eigenvalue `x` satisfies `v₀ vₙ χ′(x) = a₁ ⋯ aₙ ‖v‖²`. -/
theorem exists_strictMono_charpoly_eq_and_end_product {n : ℕ}
    {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ} (hJ : IsJacobi J) :
    (∃ l : Fin (n + 1) → ℝ, StrictMono l ∧ J.charpoly = ∏ i, (X - C (l i))) ∧
      ∀ (x : ℝ) (v : Fin (n + 1) → ℝ), J *ᵥ v = x • v →
        v 0 * v (Fin.last n) * (derivative J.charpoly).eval x =
          (∏ k : Fin n, J k.castSucc k.succ) * (v ⬝ᵥ v) := by
  sorry

/-- 2.2 Mirror parity: for a persymmetric Jacobi matrix with eigenvalues `l 0 < ⋯ < l n`, an
eigenvector for `l k` is symmetric under reversal when `n − k` is even and antisymmetric when it
is odd. -/
theorem eigenvector_rev_eq_neg_one_pow {n : ℕ} {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hJ : IsJacobi J) (hP : IsPersymmetric J) {l : Fin (n + 1) → ℝ} (hl : StrictMono l)
    (hχ : J.charpoly = ∏ i, (X - C (l i))) {k : Fin (n + 1)} {v : Fin (n + 1) → ℝ}
    (hv : J *ᵥ v = l k • v) (j : Fin (n + 1)) :
    v (Fin.rev j) = (-1) ^ (n - (k : ℕ)) * v j := by
  sorry

/-! ## Layer 3: the transfer criterion and the inverse problem -/

/-- 3.1 Kay, Lemma 3 and (4): a Jacobi chain with eigenvalues `l 0 < ⋯ < l n` has perfect state
transfer at time `t` if and only if it is mirror symmetric and every gap times `t` is an odd
multiple of `π`. -/
theorem isPST_iff {n : ℕ} {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ} (hJ : IsJacobi J)
    {l : Fin (n + 1) → ℝ} (hl : StrictMono l) (hχ : J.charpoly = ∏ i, (X - C (l i))) (t : ℝ) :
    IsPST J t ↔ IsPersymmetric J ∧
      ∀ k : Fin n, ∃ m : ℤ, (l k.succ - l k.castSucc) * t = (2 * m + 1) * Real.pi := by
  sorry

/-- 3.2 A Jacobi chain has perfect state transfer at time `t` if and only if `exp(−itJ)` is a
unimodular multiple of the reversal: every site `j` is sent to `n − j` with one common phase. -/
theorem isPST_iff_exists_unitaryEvolution_eq {n : ℕ} {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hJ : IsJacobi J) (t : ℝ) :
    IsPST J t ↔ ∃ γ : ℂ, ‖γ‖ = 1 ∧ ∀ i j : Fin (n + 1),
      unitaryEvolution (J.map ((↑) : ℝ → ℂ)) t i j = if i = Fin.rev j then γ else 0 := by
  sorry

/-- 3.3 Kay, §2.3: for `l 0 < ⋯ < l n` whose gaps times `t` are odd multiples of `π`, exactly one
Jacobi chain has eigenvalues `l` and perfect state transfer at time `t`. -/
theorem existsUnique_isPST {n : ℕ} (l : Fin (n + 1) → ℝ) (hl : StrictMono l) {t : ℝ}
    (ht : ∀ k : Fin n, ∃ m : ℤ, (l k.succ - l k.castSucc) * t = (2 * m + 1) * Real.pi) :
    ∃! J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ,
      IsJacobi J ∧ J.charpoly = ∏ i, (X - C (l i)) ∧ IsPST J t := by
  sorry

/-- 3.4 A persymmetric Jacobi matrix has zero diagonal if and only if its spectrum is symmetric
about `0`; the "if" direction is Kay, Lemma 5. -/
theorem forall_diag_eq_zero_iff {n : ℕ} {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ}
    (hJ : IsJacobi J) (hP : IsPersymmetric J) :
    (∀ i, J i i = 0) ↔ J.charpoly.comp (-X) = (-1) ^ (n + 1) * J.charpoly := by
  sorry

/-! ## Layer 4: the Krawtchouk chain -/

/-- 4.1 The Krawtchouk chain of `n + 1` sites has the eigenvalues `i − n/2`, `0 ≤ i ≤ n`. -/
theorem charpoly_krawtchoukChain (n : ℕ) :
    (krawtchoukChain n).charpoly = ∏ i : Fin (n + 1), (X - C ((i : ℝ) - n / 2)) := by
  sorry

/-- 4.2 For `n ≥ 1` the Krawtchouk chain has perfect state transfer exactly at the odd multiples
of `π`. -/
theorem isPST_krawtchoukChain_iff {n : ℕ} (hn : 1 ≤ n) (t : ℝ) :
    IsPST (krawtchoukChain n) t ↔ ∃ m : ℤ, t = (2 * m + 1) * Real.pi := by
  sorry

/-- 4.3 Kay, §2.5.1: a chain with an even number `n + 1` of sites (`2i + 1 = n`) and perfect
state transfer at a time `t > 0` has middle coupling at least `(n + 1)π/(4t)`. -/
theorem le_middle_coupling_of_isPST {n : ℕ}
    {J : Matrix (Fin (n + 1)) (Fin (n + 1)) ℝ} (hJ : IsJacobi J) {t : ℝ} (ht : 0 < t)
    (h : IsPST J t) (i : Fin n) (hi : 2 * (i : ℕ) + 1 = n) :
    ((n : ℝ) + 1) * Real.pi / (4 * t) ≤ J i.castSucc i.succ := by
  sorry

/-- 4.4 Kay, §2.5.1: the Krawtchouk chain scaled by `π/t` has perfect state transfer at time `t`
and all its couplings are at most `(n + 1)π/(4t)`. -/
theorem isPST_smul_krawtchoukChain {n : ℕ} {t : ℝ} (ht : 0 < t) :
    IsPST ((Real.pi / t) • krawtchoukChain n) t ∧
      ∀ i j, ((Real.pi / t) • krawtchoukChain n) i j ≤ ((n : ℝ) + 1) * Real.pi / (4 * t) := by
  sorry

end TauCetiRoadmap.EngineeredSpinChainsAndPerfectStateTransfer
