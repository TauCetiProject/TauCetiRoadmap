import Mathlib
import TauCeti.LinearAlgebra.Matrix.Control.Observability
import TauCeti.LinearAlgebra.Matrix.Range
import TauCeti.LinearAlgebra.Matrix.Rank.Factorization

/-!
# Minimal realizations of linear systems: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib and Tau Ceti, each target with `sorry`, together with the
definitions they need; every definition has a real body. Every headline theorem of the README
is statable at the pins and is stated here. The README's routes and Checks are not restated.

A Markov sequence is a sequence `M : ℕ → Matrix p m K` over a field `K`. A triple `(A, B, C)`
with `A : Matrix n n K`, `B : Matrix n m K`, `C : Matrix p n K` realizes it when
`C * A ^ k * B = M k` for every `k : ℕ`, so that `M 0 = C * B`. The block Hankel matrix with `s`
block rows and `t` block columns has block `(i, j)` equal to `M (i + j)`. The index types `m`,
`p` and the state type may be empty.

Controllability and observability are those of the pinned Tau Ceti library,
`Matrix.IsControllable` and `Matrix.IsObservable`. Two theorems are consequences of Tau Ceti and
are proved here, not targets: `existsUnique_similarity` (2.3), from
`Matrix.exists_unit_eq_mul_of_rank_factorization`, and `eq_of_forall_lt_add` (3.1), from
`Matrix.unobservableSubspace_eq_iInf_fin_card`.
-/

noncomputable section

open Matrix Polynomial

namespace TauCetiRoadmap.MinimalRealizationsOfLinearSystems

variable {K : Type*} [Field K] {m p : Type*} [Fintype m] [Fintype p]

/-! ## Layer 1: realizations, Hankel matrices, recursions -/

/-- 1.1 The triple `(A, B, C)` realizes the Markov sequence `M`: `C * A ^ k * B = M k` for every
`k : ℕ`. -/
def IsRealization {n : Type*} [Fintype n] [DecidableEq n] (M : ℕ → Matrix p m K)
    (A : Matrix n n K) (B : Matrix n m K) (C : Matrix p n K) : Prop :=
  ∀ k : ℕ, C * A ^ k * B = M k

/-- 1.1 The dimensions of the realizations of `M`: the `d : ℕ` for which some triple with state
space `Fin d → K` realizes `M`. Its least element, when it is nonempty, is the McMillan degree
of `M`. -/
def realizationDims (M : ℕ → Matrix p m K) : Set ℕ :=
  {d | ∃ (A : Matrix (Fin d) (Fin d) K) (B : Matrix (Fin d) m K) (C : Matrix p (Fin d) K),
    IsRealization M A B C}

/-- 1.1 The block Hankel matrix of `M` with `s` block rows and `t` block columns: its block
`(i, j)` is `M (i + j)`. -/
def blockHankel (M : ℕ → Matrix p m K) (s t : ℕ) : Matrix (Fin s × p) (Fin t × m) K :=
  Matrix.of fun ia jb => M ((ia.1 : ℕ) + jb.1) ia.2 jb.2

/-- 1.1 `M` satisfies the recursion of order `d` with coefficients `α`:
`M (k + d) = ∑ j, α j • M (k + j)` for every `k : ℕ`. -/
def IsRecursion (M : ℕ → Matrix p m K) (d : ℕ) (α : Fin d → K) : Prop :=
  ∀ k : ℕ, M (k + d) = ∑ j : Fin d, α j • M (k + j)

/-- 1.2 The controllability and observability forms: a recursion of order `d` gives a
controllable realization with state space `Fin d × m` and an observable realization with state
space `Fin d × p`. -/
theorem exists_isRealization_of_isRecursion [DecidableEq m] [DecidableEq p]
    {M : ℕ → Matrix p m K} {d : ℕ} {α : Fin d → K} (h : IsRecursion M d α) :
    (∃ (A : Matrix (Fin d × m) (Fin d × m) K) (B : Matrix (Fin d × m) m K)
        (C : Matrix p (Fin d × m) K), IsRealization M A B C ∧ Matrix.IsControllable A B) ∧
      ∃ (A : Matrix (Fin d × p) (Fin d × p) K) (B : Matrix (Fin d × p) m K)
        (C : Matrix p (Fin d × p) K), IsRealization M A B C ∧ Matrix.IsObservable A C := by
  sorry

/-- 1.3 Realizability: for a Markov sequence `M` the following are equivalent: `M` has a
realization; the ranks of its square block Hankel matrices are bounded; `M` satisfies a
recursion; its generating series `∑ₖ M k Xᵏ` is rational, that is, some polynomial `Q` with
`Q 0 ≠ 0` multiplies every entry series into a polynomial. -/
theorem tfae_realizable (M : ℕ → Matrix p m K) :
    List.TFAE
      [(realizationDims M).Nonempty,
        BddAbove (Set.range fun N : ℕ => (blockHankel M N N).rank),
        ∃ (d : ℕ) (α : Fin d → K), IsRecursion M d α,
        ∃ Q : K[X], Q.coeff 0 ≠ 0 ∧ ∀ i j, ∃ P : K[X],
          (Q : PowerSeries K) * PowerSeries.mk (fun k => M k i j) = (P : PowerSeries K)] := by
  sorry

/-! ## Layer 2: the Hankel rank and Ho's construction -/

/-- 2.1 The rank of the Hankel matrices is the McMillan degree: if `r` is the least dimension of
a realization of `M`, every block Hankel matrix of `M` has rank at most `r`, and every one with
at least `r` block rows and at least `r` block columns has rank exactly `r`. -/
theorem rank_blockHankel_of_isLeast {M : ℕ → Matrix p m K} {r : ℕ}
    (h : IsLeast (realizationDims M) r) :
    (∀ s t : ℕ, (blockHankel M s t).rank ≤ r) ∧
      ∀ s t : ℕ, r ≤ s → r ≤ t → (blockHankel M s t).rank = r := by
  sorry

/-- 2.2 Ho's construction. Let `M` have a realization with state space `n`, let
`Fintype.card n ≤ N` and `0 < N`, and let `O * R` be a factorization of the Hankel matrix
`H_{N,N}` through `Fin r`, where `r` is its rank. Then exactly one `A` satisfies
`O * A * R = H⁺`, the Hankel matrix of the shifted sequence `k ↦ M (k + 1)`; for it, the first
block column of `R` and the first block row of `O` complete a controllable and observable
realization of `M`. -/
theorem existsUnique_mul_mul_eq_blockHankel_succ {M : ℕ → Matrix p m K} {n : Type*}
    [Fintype n] [DecidableEq n] {A₀ : Matrix n n K} {B₀ : Matrix n m K} {C₀ : Matrix p n K}
    (h₀ : IsRealization M A₀ B₀ C₀) {N : ℕ} (hN : Fintype.card n ≤ N) (hN₀ : 0 < N) {r : ℕ}
    (hr : (blockHankel M N N).rank = r) (O : Matrix (Fin N × p) (Fin r) K)
    (R : Matrix (Fin r) (Fin N × m) K) (hOR : O * R = blockHankel M N N) :
    (∃! A : Matrix (Fin r) (Fin r) K, O * A * R = blockHankel (fun k => M (k + 1)) N N) ∧
      ∀ A : Matrix (Fin r) (Fin r) K, O * A * R = blockHankel (fun k => M (k + 1)) N N →
        IsRealization M A (Matrix.of fun i j => R i (⟨0, hN₀⟩, j))
            (Matrix.of fun i j => O (⟨0, hN₀⟩, i) j) ∧
          Matrix.IsControllable A (Matrix.of fun i j => R i (⟨0, hN₀⟩, j)) ∧
          Matrix.IsObservable A (Matrix.of fun i j => O (⟨0, hN₀⟩, i) j) := by
  sorry

/-- 2.3 Minimality is controllability and observability: a realization of `M` on `Fin r` has
the least dimension exactly when it is controllable and observable. -/
theorem isLeast_realizationDims_iff {M : ℕ → Matrix p m K} {r : ℕ}
    {A : Matrix (Fin r) (Fin r) K} {B : Matrix (Fin r) m K} {C : Matrix p (Fin r) K}
    (h : IsRealization M A B C) :
    IsLeast (realizationDims M) r ↔ Matrix.IsControllable A B ∧ Matrix.IsObservable A C := by
  sorry

/-- 2.3 Uniqueness of minimal realizations: for two realizations of `M` on `Fin r` of which the
first is controllable and observable, exactly one invertible `T` satisfies `T * A₁ = A₂ * T`,
`T * B₁ = B₂` and `C₁ = C₂ * T`. A consequence of Tau Ceti, proved here: the observability and
reachability matrices factor the block Hankel matrix through its rank `r`, and
`Matrix.exists_unit_eq_mul_of_rank_factorization` relates the two factorizations by a unit. -/
theorem existsUnique_similarity {M : ℕ → Matrix p m K} {r : ℕ}
    {A₁ A₂ : Matrix (Fin r) (Fin r) K} {B₁ B₂ : Matrix (Fin r) m K} {C₁ C₂ : Matrix p (Fin r) K}
    (h₁ : IsRealization M A₁ B₁ C₁) (h₂ : IsRealization M A₂ B₂ C₂)
    (hc₁ : Matrix.IsControllable A₁ B₁) (ho₁ : Matrix.IsObservable A₁ C₁) :
    ∃! T : Matrix (Fin r) (Fin r) K,
      IsUnit T.det ∧ T * A₁ = A₂ * T ∧ T * B₁ = B₂ ∧ C₁ = C₂ * T := by
  classical
  -- observability and reachability matrices and their full ranks
  have hO : ∀ {A : Matrix (Fin r) (Fin r) K} {C : Matrix p (Fin r) K}, IsObservable A C →
      Function.Injective (ctrbMatrix Aᵀ Cᵀ)ᵀ.mulVec := fun h => by
    rw [← rank_eq_card_iff_mulVec_injective, rank_transpose,
      ← isControllable_iff_rank_ctrbMatrix, ← isObservable_iff_isControllable_transpose]
    exact h
  have hR : ∀ {A : Matrix (Fin r) (Fin r) K} {B : Matrix (Fin r) m K}, IsControllable A B →
      Function.Injective (ctrbMatrix A B)ᵀ.mulVec := fun h => by
    rw [← rank_eq_card_iff_mulVec_injective, rank_transpose,
      ← isControllable_iff_rank_ctrbMatrix]
    exact h
  have hH : ∀ {A : Matrix (Fin r) (Fin r) K} {B : Matrix (Fin r) m K} {C : Matrix p (Fin r) K}
      (X : Matrix (Fin r) (Fin r) K),
      (ctrbMatrix Aᵀ Cᵀ)ᵀ * X * ctrbMatrix A B =
        of fun ka lb => (C * A ^ (ka.1 : ℕ) * X * (A ^ (lb.1 : ℕ) * B)) ka.2 lb.2 := by
    intro A B C X
    ext ⟨k, a⟩ ⟨l, b⟩
    simp only [of_apply]
    simp only [Matrix.mul_apply, transpose_ctrbMatrix_apply, ctrbMatrix_apply]
  have hj : ∀ j, (ctrbMatrix A₁ᵀ C₁ᵀ)ᵀ * A₁ ^ j * ctrbMatrix A₁ B₁ =
      (ctrbMatrix A₂ᵀ C₂ᵀ)ᵀ * A₂ ^ j * ctrbMatrix A₂ B₂ := fun j => by
    rw [hH, hH]
    ext ⟨k, a⟩ ⟨l, b⟩
    simp only [of_apply]
    rw [show C₁ * A₁ ^ (k : ℕ) * A₁ ^ j * (A₁ ^ (l : ℕ) * B₁) = C₁ * A₁ ^ ((k : ℕ) + j + l) * B₁ by
        simp only [pow_add, Matrix.mul_assoc],
      show C₂ * A₂ ^ (k : ℕ) * A₂ ^ j * (A₂ ^ (l : ℕ) * B₂) = C₂ * A₂ ^ ((k : ℕ) + j + l) * B₂ by
        simp only [pow_add, Matrix.mul_assoc], h₁, h₂]
  have h0 := hj 0
  simp only [pow_zero, Matrix.mul_one] at h0
  have hrk : ((ctrbMatrix A₁ᵀ C₁ᵀ)ᵀ * ctrbMatrix A₁ B₁).rank = Fintype.card (Fin r) := by
    rw [rank_mul_eq_right_of_rank_eq_card _ _ ((rank_eq_card_iff_mulVec_injective _).2 (hO ho₁)),
      ← isControllable_iff_rank_ctrbMatrix]
    exact hc₁
  obtain ⟨g, hgO, hgR⟩ := exists_unit_eq_mul_of_rank_factorization hrk rfl h0
  -- right cancellation by a reachability matrix
  have rcancel : ∀ {X Y : Matrix (Fin r) (Fin r) K}, X * ctrbMatrix A₁ B₁ = Y * ctrbMatrix A₁ B₁ →
      X = Y := fun h => by
    have := congrArg transpose h
    simp only [transpose_mul] at this
    simpa using mul_left_cancel_of_mulVec_injective (hR hc₁) this
  set T : Matrix (Fin r) (Fin r) K :=
    ((g⁻¹ : (Matrix (Fin r) (Fin r) K)ˣ) : Matrix (Fin r) (Fin r) K)
  have hTg : T * (g : Matrix (Fin r) (Fin r) K) = 1 := by simp [T]
  have hgT : (g : Matrix (Fin r) (Fin r) K) * T = 1 := by simp [T]
  -- powers commute with any intertwiner, giving `T' * R₁ = R₂`
  have hTR : ∀ T' : Matrix (Fin r) (Fin r) K, T' * A₁ = A₂ * T' → T' * B₁ = B₂ →
      T' * ctrbMatrix A₁ B₁ = ctrbMatrix A₂ B₂ := fun T' hA hB => by
    have hpow : ∀ k : ℕ, T' * A₁ ^ k = A₂ ^ k * T' := fun k =>
      (SemiconjBy.pow_right (a := T') hA k)
    ext i ⟨k, b⟩
    rw [Matrix.mul_apply]
    simp only [ctrbMatrix_apply]
    rw [← Matrix.mul_apply, ← Matrix.mul_assoc, hpow, Matrix.mul_assoc, hB]
  refine ⟨T, ⟨(isUnit_iff_isUnit_det _).1 (Units.isUnit _), ?_, ?_, ?_⟩, ?_⟩
  · -- `A₁ = g A₂ g⁻¹`
    have h1 := hj 1
    simp only [pow_one] at h1
    rw [hgO, hgR] at h1
    have : A₁ * ctrbMatrix A₁ B₁ =
        ((g : Matrix (Fin r) (Fin r) K) * A₂ * T) * ctrbMatrix A₁ B₁ := by
      apply mul_left_cancel_of_mulVec_injective (hO ho₁)
      rw [← Matrix.mul_assoc, h1]; simp only [T, Matrix.mul_assoc]
    have := rcancel this
    rw [this, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hTg, Matrix.one_mul]
  · ext i b
    have hr : 0 < Fintype.card (Fin r) := by simpa using i.pos
    have := congrFun (congrFun hgR i) (⟨0, hr⟩, b)
    simpa [Matrix.mul_apply, Matrix.one_apply] using this.symm
  · ext a j
    have hr : 0 < Fintype.card (Fin r) := by simpa using j.pos
    have hO2 : (ctrbMatrix A₂ᵀ C₂ᵀ)ᵀ * T = (ctrbMatrix A₁ᵀ C₁ᵀ)ᵀ := by
      rw [hgO, Matrix.mul_assoc, hgT, Matrix.mul_one]
    have := congrFun (congrFun hO2 (⟨0, hr⟩, a)) j
    simpa [Matrix.mul_apply, Matrix.one_apply] using this.symm
  · rintro T' ⟨-, hA, hB, -⟩
    apply rcancel
    rw [hTR T' hA hB, hgR]

/-! ## Layer 3: finite data, minimal recursions and Kronecker's theorem -/

omit [Fintype p] in
/-- 3.1 Two Markov sequences with realizations of dimensions `n₁` and `n₂` are equal as soon as
their first `n₁ + n₂` terms agree. A consequence of Tau Ceti, proved here: the difference is
realized by a block-diagonal triple on `n₁ + n₂` states, and
`Matrix.unobservableSubspace_eq_iInf_fin_card` turns the vanishing of its first `n₁ + n₂` terms
into the vanishing of all of them. -/
theorem eq_of_forall_lt_add {M₁ M₂ : ℕ → Matrix p m K} {n₁ n₂ : ℕ}
    (h₁ : n₁ ∈ realizationDims M₁) (h₂ : n₂ ∈ realizationDims M₂)
    (h : ∀ k < n₁ + n₂, M₁ k = M₂ k) : M₁ = M₂ := by
  classical
  obtain ⟨A₁, B₁, C₁, e₁⟩ := h₁
  obtain ⟨A₂, B₂, C₂, e₂⟩ := h₂
  set A := fromBlocks A₁ 0 0 A₂
  set B := fromRows B₁ B₂
  set C := fromCols C₁ (-C₂)
  have hk : ∀ k, C * A ^ k * B = M₁ k - M₂ k := fun k => by
    simp [A, B, C, fromBlocks_diagonal_pow, fromCols_mul_fromBlocks, fromCols_mul_fromRows,
      ← e₁ k, ← e₂ k, sub_eq_add_neg]
  have hmem : ∀ v, B *ᵥ v ∈ unobservableSubspace A C := fun v => by
    rw [unobservableSubspace_eq_iInf_fin_card, Submodule.mem_iInf]
    intro k
    simp only [LinearMap.mem_ker, mulVecLin_apply, mulVec_mulVec, hk]
    rw [h k (by simpa using k.isLt), sub_self, zero_mulVec]
  funext k
  rw [← sub_eq_zero, ← hk]
  refine ext_of_mulVec_single fun j => ?_
  rw [← mulVec_mulVec, (mem_unobservableSubspace.1 (hmem _)) k, zero_mulVec]

/-- 3.2 Partial realization: if the data `D 0, …, D (2 n - 1)` satisfy
`rank H_{n,n} = rank H_{n+1,n} = rank H_{n,n+1} = n`, exactly one Markov sequence with a
realization of dimension `n` begins with them. -/
theorem existsUnique_of_rank_blockHankel {D : ℕ → Matrix p m K} {n : ℕ}
    (h₁ : (blockHankel D n n).rank = n) (h₂ : (blockHankel D (n + 1) n).rank = n)
    (h₃ : (blockHankel D n (n + 1)).rank = n) :
    ∃! M : ℕ → Matrix p m K, (∀ k < 2 * n, M k = D k) ∧ n ∈ realizationDims M := by
  sorry

/-- 3.3 With one input or one output, the least order of a recursion of `M` is its McMillan
degree `r`, the recursion of order `r` is unique, and its coefficients are those of the
characteristic polynomial of every realization of dimension `r`:
`M (k + r) = ∑ j, -(A.charpoly.coeff j) • M (k + j)`. -/
theorem isLeast_isRecursion {M : ℕ → Matrix p m K}
    (hmp : Fintype.card m = 1 ∨ Fintype.card p = 1) {r : ℕ}
    (h : IsLeast (realizationDims M) r) :
    IsLeast {d | ∃ α : Fin d → K, IsRecursion M d α} r ∧
      (∀ α β : Fin r → K, IsRecursion M r α → IsRecursion M r β → α = β) ∧
      ∀ (A : Matrix (Fin r) (Fin r) K) (B : Matrix (Fin r) m K) (C : Matrix p (Fin r) K),
        IsRealization M A B C → IsRecursion M r fun j => -(A.charpoly.coeff j) := by
  sorry

/-- 3.4 Kronecker's theorem: if the generating series of a scalar sequence `s` is `P / Q` with
`P ≠ 0`, `P` and `Q` coprime and `Q 0 ≠ 0`, then the McMillan degree of `s` is
`d = max (deg Q) (deg P + 1)`, and the Hankel matrices of `s` of every size `N ≥ d` have
rank `d`. -/
theorem isLeast_realizationDims_of_mul_eq {s : ℕ → K} {P Q : K[X]} (hP : P ≠ 0)
    (hQ : Q.coeff 0 ≠ 0) (hPQ : IsCoprime P Q)
    (h : (Q : PowerSeries K) * PowerSeries.mk s = (P : PowerSeries K)) :
    IsLeast (realizationDims fun k => (Matrix.of fun (_ _ : Unit) => s k))
        (max Q.natDegree (P.natDegree + 1)) ∧
      ∀ N : ℕ, max Q.natDegree (P.natDegree + 1) ≤ N →
        (blockHankel (fun k => (Matrix.of fun (_ _ : Unit) => s k)) N N).rank =
          max Q.natDegree (P.natDegree + 1) := by
  sorry

end TauCetiRoadmap.MinimalRealizationsOfLinearSystems
