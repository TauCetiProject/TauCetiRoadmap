module

public import Mathlib
public import TauCeti.Geometry.Neuromanifold.MLP.Basic
public import TauCeti.Analysis.InnerProductSpace.SingularValues

/-!
# Parametric approximation and model reduction: suggested target signatures

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`.
This file states the headlines of `README.md` that carry a Lean name, each with every conclusion
the README attaches to it, against the pinned Mathlib and Tau Ceti, with `sorry` proofs and the
definitions they need. These are suggested forms; the README's other headlines are targets of the
same standing, stated in prose. One of them is the Besov-class rate of §8.2, which has no Lean
statement because the pinned Mathlib and Tau Ceti have no Besov space on the cube
(ClassicalApproximationSpaces CA-E10 owns it).

Conventions (README, Conventions). Widths and greedy errors are real numbers defined by `⨅` and
`⨆` over subtypes and are used only for compact sets, where they are genuine. The Kolmogorov
width quantifies over subspaces of rank at most `n` (`Module.rank`, a cardinal), never
`Module.finrank`, which is `0` for an infinite-dimensional subspace. Matrices are indexed by
`Fin n`; a real system is complexified entrywise with `algebraMap ℝ ℂ`, as in
LinearSystemsAndControl. The matrix norm of a transfer function value is the spectral norm, the
scoped instance `Matrix.Norms.L2Operator`. Every inverse `⁻¹` or `Ring.inverse` carries a
hypothesis that makes it genuine. A ReLU network of depth `L + 1` (with `L` hidden layers) is
ReLUNetworkExpressivity's `ReLUNetComputes` with widths of type `Fin (L + 2)`.

Definitions owned by other roadmaps are verbatim local copies whose docstrings name the owner:
`reachableSubspace`, `IsControllable`, `unobservableSubspace`, `IsObservable` and `IsHurwitz`
(LinearSystemsAndControl §§1.1, 2.1, 5.1); `krylov` (IterativeMethodsForLinearSystems §4.1);
`reluSpec` and `ReLUNetComputes` (ReLUNetworkExpressivity §1.1); `vcDimSet`
(MathematicalStatisticsAsymptotic §3.5); `tailSq` (LowRankRandomizedAndTensorApproximation,
Conventions).

Supplier declarations used, with their full names: from Mathlib `Metric.infDist`,
`Module.rank`, `Ring.inverse`, `LinearMap.singularValues` of `Matrix.toEuclideanLin`,
`Matrix.rank`, `Matrix.charpoly`, `Matrix.PosDef`, `Matrix.orthogonalGroup`,
`Matrix.det_of_isLowerTriangular`, `MeasureTheory.Lp`, written `MeasureTheory.Lp U 2 P` for the
random fields of Layer 7, `MeasureTheory.AEStronglyMeasurable`, `MeasureTheory.Integrable`, and
`differentiableAt_inverse`, `ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map`,
`ContinuousLinearMap.antilipschitz_of_forall_le_inner_map` and `IsCoercive` (pinned by the
`#check` lines at the end), named in routes and Scope;
from Tau Ceti `LinearMap.leftSingularVector` and `TauCeti.Neuromanifold.MLPSpec`.

Four declarations are proved Checks, not targets: `isUnit_of_re_coercive` (§2.1), which closes
by two Mathlib lemmas, `residual_bounds` and `errorEstimator_bounds` (§3.2), which close by the
definition of the operator norm, and `eimMatrix_spec` (§4.1), which closes by unfolding and the
determinant of a triangular matrix.
-/

@[expose] public section

noncomputable section

open Matrix Filter Topology Metric Set MeasureTheory
open scoped InnerProductSpace ENNReal

namespace TauCetiRoadmap.ParametricApproximationAndModelReduction

/-! ## Local copies of definitions owned elsewhere -/

section Copies

variable {K : Type*} [Field K] {n m p : Type*} [Fintype n] [DecidableEq n] [Fintype m]
  [Fintype p]

/-- Local copy of LinearSystemsAndControl §1.1 (`reachableSubspace`): the span of the columns
of `A ^ k * B` for all `k : ℕ`. -/
def reachableSubspace (A : Matrix n n K) (B : Matrix n m K) : Submodule K (n → K) :=
  ⨆ k : ℕ, LinearMap.range (A ^ k * B).mulVecLin

/-- Local copy of LinearSystemsAndControl §1.1 (`IsControllable`): the reachable subspace is
the whole state space. -/
def IsControllable (A : Matrix n n K) (B : Matrix n m K) : Prop :=
  reachableSubspace A B = ⊤

/-- Local copy of LinearSystemsAndControl §2.1 (`unobservableSubspace`): the states `x` with
`C * A ^ k * x = 0` for all `k : ℕ`. -/
def unobservableSubspace (A : Matrix n n K) (C : Matrix p n K) : Submodule K (n → K) :=
  ⨅ k : ℕ, LinearMap.ker (C * A ^ k).mulVecLin

/-- Local copy of LinearSystemsAndControl §2.1 (`IsObservable`): the unobservable subspace is
zero. -/
def IsObservable (A : Matrix n n K) (C : Matrix p n K) : Prop :=
  unobservableSubspace A C = ⊥

/-- Local copy of LinearSystemsAndControl §5.1 (`IsHurwitz`): every complex eigenvalue of `A`
has negative real part. -/
def IsHurwitz (A : Matrix n n ℝ) : Prop :=
  ∀ μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ)), μ.re < 0

end Copies

section KrylovCopy

variable {ι 𝕜 : Type*} [Fintype ι] [DecidableEq ι] [RCLike 𝕜]

/-- Local copy of IterativeMethodsForLinearSystems §4.1 (`krylov`): the Krylov space
`K_k(A, r) = span {r, A r, …, A^(k−1) r}`. -/
def krylov (A : Matrix ι ι 𝕜) (r : ι → 𝕜) (k : ℕ) : Submodule 𝕜 (ι → 𝕜) :=
  Submodule.span 𝕜 (Set.range fun i : Fin k => (A ^ (i : ℕ)) *ᵥ r)

end KrylovCopy

section LowRankCopy

variable {𝕜 : Type*} [RCLike 𝕜]

/-- Local copy of LowRankRandomizedAndTensorApproximation, Conventions (`tailSq`): the squared tail
`∑_{i ≥ k} σᵢ²` of the singular values of `A`, zero-based. -/
def tailSq {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n] (A : Matrix m n 𝕜) (k : ℕ) :
    ℝ :=
  ∑ i ∈ Finset.Ico k (Fintype.card n), (toEuclideanLin A).singularValues i ^ 2

end LowRankCopy

section ReLUCopy

open TauCeti.Neuromanifold

/-- Local copy of ReLUNetworkExpressivity §1.1 (`reluSpec`): the ReLU multilayer perceptron
specification with widths `d 0, …, d L`, every hidden activation `t ↦ max 0 t`. -/
def reluSpec {L : ℕ} (d : Fin (L + 1) → ℕ) : MLPSpec ℝ L where
  width := d
  activation _ t := max 0 t

/-- Local copy of ReLUNetworkExpressivity §1.1 (`ReLUNetComputes`): the ReLU network with
widths `d` computes `f : ℝⁿ → ℝ`. -/
def ReLUNetComputes {n L : ℕ} (d : Fin (L + 1) → ℕ) (f : (Fin n → ℝ) → ℝ) : Prop :=
  ∃ (h0 : d 0 = n) (hL : d (Fin.last L) = 1) (θ : (reluSpec d).Parameters),
    ∀ x, (reluSpec d).realize θ (fun i => x (Fin.cast h0 i)) (Fin.cast hL.symm 0) = f x

end ReLUCopy

/-- Local copy of MathematicalStatisticsAsymptotic §3.5 (`vcDimSet`): the VC dimension of a
family of sets, the supremum of the sizes of the finite sets whose traces exhaust their power
sets. -/
def vcDimSet {X : Type*} (C : Set (Set X)) : ℕ∞ :=
  ⨆ (s : Finset X) (_ : ∀ u ⊆ s, ∃ A ∈ C, ∀ x ∈ s, x ∈ A ↔ x ∈ u), (s.card : ℕ∞)

/-! ## Layer 1: Kolmogorov widths and the weak greedy algorithm -/

section Widths

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- 1.1 The Kolmogorov `n`-width `d_n(K)`: the infimum over subspaces `W` of rank at most `n`
of the largest distance from a point of `K` to `W`. -/
def kolmogorovWidth (K : Set V) (n : ℕ) : ℝ :=
  ⨅ W : {W : Submodule ℝ V // Module.rank ℝ W ≤ n},
    ⨆ v : K, infDist (v : V) (W.1 : Set V)

/-- 1.1 For compact `K` the widths are nonnegative and nonincreasing, `d_0(K)` is the largest
norm on `K`, and `d_n(K) → 0`. -/
theorem kolmogorovWidth_spec {K : Set V} (hK : IsCompact K) :
    (∀ n, 0 ≤ kolmogorovWidth K n) ∧ Antitone (kolmogorovWidth K) ∧
      kolmogorovWidth K 0 = ⨆ v : K, ‖(v : V)‖ ∧
      Tendsto (kolmogorovWidth K) atTop (𝓝 0) := by
  sorry

/-- 1.2 The greedy space `V_n = span {g₀, …, g_(n−1)}`. -/
def greedySpace (g : ℕ → V) (n : ℕ) : Submodule ℝ V :=
  Submodule.span ℝ (g '' Set.Iio n)

/-- 1.2 The greedy error `σ_n(K) = sup_{f ∈ K} dist(f, V_n)`. -/
def greedyError (K : Set V) (g : ℕ → V) (n : ℕ) : ℝ :=
  ⨆ f : K, infDist (f : V) (greedySpace g n : Set V)

/-- 1.2 `g` is a weak greedy sequence for `K` with constant `γ`: each `g n` lies in `K` and is
at distance at least `γ σ_n(K)` from `V_n`. -/
def IsWeakGreedy (K : Set V) (γ : ℝ) (g : ℕ → V) : Prop :=
  ∀ n, g n ∈ K ∧ γ * greedyError K g n ≤ infDist (g n) (greedySpace g n : Set V)

/-- 1.2 Weak greedy sequences exist for nonempty compact `K` and every `γ ≤ 1`. -/
theorem exists_isWeakGreedy {K : Set V} (hK : IsCompact K) (hne : K.Nonempty) {γ : ℝ}
    (hγ1 : γ ≤ 1) : ∃ g : ℕ → V, IsWeakGreedy K γ g := by
  sorry

/-- 1.2 For compact `K` and any sequence `g`, the greedy errors are nonincreasing, start at
`d_0(K)`, and dominate the widths. -/
theorem greedyError_spec {K : Set V} (hK : IsCompact K) (g : ℕ → V) :
    Antitone (greedyError K g) ∧ greedyError K g 0 = kolmogorovWidth K 0 ∧
      ∀ n, kolmogorovWidth K n ≤ greedyError K g n := by
  sorry

end Widths

section Hilbert

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- 1.3 The product inequality of DeVore, Petrova and Wojtaszczyk (Cohen–DeVore, Theorem 8.3):
for `N ≥ 0`, `k ≥ 1` and `1 ≤ m < k`,
`∏_{i=1}^k σ_(N+i)² ≤ γ^(−2k) (k/m)^m (k/(k−m))^(k−m) σ_(N+1)^(2m) d_m^(2k−2m)`. -/
theorem prod_greedyError_sq_le {K : Set V} (hK : IsCompact K) {γ : ℝ} (hγ : 0 < γ)
    {g : ℕ → V} (hg : IsWeakGreedy K γ g) (N : ℕ) {k m : ℕ} (hm : 1 ≤ m)
    (hmk : m < k) :
    ∏ i ∈ Finset.Icc 1 k, greedyError K g (N + i) ^ 2 ≤
      γ⁻¹ ^ (2 * k) * (((k : ℝ) / m) ^ m * ((k : ℝ) / (k - m)) ^ (k - m)) *
        greedyError K g (N + 1) ^ (2 * m) * kolmogorovWidth K m ^ (2 * (k - m)) := by
  sorry

/-- 1.3 Weak greedy errors against widths (Cohen–DeVore, Corollary 8.4 (i)):
`σ_n ≤ √2 γ⁻¹ d_0^(m/n) d_m^((n−m)/n)` for `1 ≤ m < n`, and `σ_(2n) ≤ γ⁻¹ √(2 d_0 d_n)` for
`n ≥ 1`. -/
theorem greedyError_le_widths {K : Set V} (hK : IsCompact K) {γ : ℝ} (hγ : 0 < γ)
    {g : ℕ → V} (hg : IsWeakGreedy K γ g) :
    (∀ n m : ℕ, 1 ≤ m → m < n →
      greedyError K g n ≤ √2 * γ⁻¹ * (kolmogorovWidth K 0 ^ ((m : ℝ) / n) *
        kolmogorovWidth K m ^ (((n : ℝ) - m) / n))) ∧
      ∀ n : ℕ, 1 ≤ n →
        greedyError K g (2 * n) ≤ γ⁻¹ * √(2 * kolmogorovWidth K 0 * kolmogorovWidth K n) := by
  sorry

/-- 1.3 Polynomial rates transfer (Cohen–DeVore, Corollary 8.4 (ii)). -/
theorem greedyError_le_of_widths_le_rpow {K : Set V} (hK : IsCompact K) {γ : ℝ} (hγ : 0 < γ)
    {g : ℕ → V} (hg : IsWeakGreedy K γ g) {s C₀ : ℝ} (hs : 0 < s)
    (hd : ∀ n : ℕ, kolmogorovWidth K n ≤ C₀ * (max 1 (n : ℝ)) ^ (-s)) :
    ∀ n : ℕ, greedyError K g n ≤ γ ^ (-2 : ℤ) * 2 ^ (4 * s + 1) * C₀ * (max 1 (n : ℝ)) ^ (-s) := by
  sorry

/-- 1.3 Exponential rates transfer (Cohen–DeVore, Corollary 8.4 (iii)), with
`c₁ = (c₀ / 2) 3^(−s)`. -/
theorem greedyError_le_of_widths_le_exp {K : Set V} (hK : IsCompact K) {γ : ℝ} (hγ : 0 < γ)
    {g : ℕ → V} (hg : IsWeakGreedy K γ g) {s c₀ C₀ : ℝ} (hs : 0 < s)
    (hd : ∀ n : ℕ, kolmogorovWidth K n ≤ C₀ * Real.exp (-(c₀ * (n : ℝ) ^ s))) :
    ∀ n : ℕ, greedyError K g n ≤
      C₀ * max (√2 * γ⁻¹) (Real.exp (c₀ / 2 * 3 ^ (-s))) *
        Real.exp (-(c₀ / 2 * 3 ^ (-s) * (n : ℝ) ^ s)) := by
  sorry

end Hilbert

/-! ## Layer 2: holomorphy and sparse polynomial approximation of parametric solutions -/

section Parametric

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]

/-- 2.1 An operator whose real part is coercive with constant `r > 0` is invertible, and the
solution of `T u = f` has `‖u‖ ≤ ‖f‖ / r`. A proved Check, not a target: it is Mathlib's
`ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map` and
`ContinuousLinearMap.antilipschitz_of_forall_le_inner_map`, since `re ⟪v, T v⟫ ≤ ‖⟪T v, v⟫‖`. -/
theorem isUnit_of_re_coercive (T : V →L[ℂ] V) {r : ℝ} (hr : 0 < r)
    (hT : ∀ v, r * ‖v‖ ^ 2 ≤ RCLike.re ⟪v, T v⟫_ℂ) :
    IsUnit T ∧ ∀ f, ‖Ring.inverse T f‖ ≤ ‖f‖ / r := by
  have hcr : (r.toNNReal : ℝ) = r := Real.coe_toNNReal r hr.le
  have h : ∀ v, ‖v‖ ^ 2 * r.toNNReal ≤ ‖⟪T v, v⟫_ℂ‖ := fun v => by
    rw [← inner_conj_symm, RCLike.norm_conj, hcr, mul_comm]
    exact (hT v).trans (RCLike.re_le_norm _)
  have hc : 0 < r.toNNReal := Real.toNNReal_pos.2 hr
  have hu := T.isUnit_of_forall_le_norm_inner_map hc h
  refine ⟨hu, fun f => ?_⟩
  have ha := (T.antilipschitz_of_forall_le_inner_map hc h).le_mul_dist (Ring.inverse T f) 0
  obtain ⟨u, rfl⟩ := hu
  have hf : (u : V →L[ℂ] V) (Ring.inverse (u : V →L[ℂ] V) f) = f := by
    rw [Ring.inverse_unit]; exact congrArg (· f) u.mul_inv
  rw [dist_zero_right, map_zero, dist_zero_right, hf, NNReal.coe_inv, hcr, inv_mul_eq_div] at ha
  exact ha

/-- 2.1 The operators with coercive real part form an open set, on which `T ↦ T⁻¹ f` is
holomorphic. -/
theorem differentiableOn_inverse_apply (f : V) :
    IsOpen {T : V →L[ℂ] V | ∃ r > 0, ∀ v, r * ‖v‖ ^ 2 ≤ RCLike.re ⟪v, T v⟫_ℂ} ∧
      DifferentiableOn ℂ (fun T : V →L[ℂ] V => Ring.inverse T f)
        {T : V →L[ℂ] V | ∃ r > 0, ∀ v, r * ‖v‖ ^ 2 ≤ RCLike.re ⟪v, T v⟫_ℂ} := by
  sorry

/-- 2.2 The affine operator family `T(z) = A₀ + ∑ⱼ zⱼ Ψⱼ`. -/
def affineFamily (A₀ : V →L[ℂ] V) (Ψ : ℕ → V →L[ℂ] V) (z : ℕ → ℂ) : V →L[ℂ] V :=
  A₀ + ∑' j, z j • Ψ j

/-- 2.2 The parametric solution `u(z) = T(z)⁻¹ f`. -/
def paramSolution (A₀ : V →L[ℂ] V) (Ψ : ℕ → V →L[ℂ] V) (f : V) (z : ℕ → ℂ) : V :=
  Ring.inverse (affineFamily A₀ Ψ z) f

/-- 2.2 Under uniform ellipticity on the closed unit polydisc, the solution exists there with
the bound `‖f‖ / r`, and is holomorphic in each variable on a disc of radius larger than `1`. -/
theorem paramSolution_polydisc (A₀ : V →L[ℂ] V) (Ψ : ℕ → V →L[ℂ] V) (f : V) {r : ℝ}
    (hr : 0 < r) (hΨ : Summable fun j => ‖Ψ j‖)
    (huea : ∀ z : ℕ → ℂ, (∀ j, ‖z j‖ ≤ 1) →
      ∀ v, r * ‖v‖ ^ 2 ≤ RCLike.re ⟪v, affineFamily A₀ Ψ z v⟫_ℂ)
    (z : ℕ → ℂ) (hz : ∀ j, ‖z j‖ ≤ 1) :
    IsUnit (affineFamily A₀ Ψ z) ∧ ‖paramSolution A₀ Ψ f z‖ ≤ ‖f‖ / r ∧
      ∀ j, ∃ ρ > 1, DifferentiableOn ℂ
        (fun ζ : ℂ => paramSolution A₀ Ψ f (Function.update z j ζ)) (ball 0 ρ) := by
  sorry

/-- 2.3 Stechkin's inequality (Cohen–DeVore, Lemma 3.6): for `0 < p < q` and a nonnegative
`ℓ^p` family, the `ℓ^q` norm of the family off a set `Λ` of `n` largest terms is at most
`‖c‖_(ℓ^p) (n + 1)^(−(1/p − 1/q))`. -/
theorem tsum_rpow_compl_le {ι : Type*} (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i) {p q : ℝ}
    (hp : 0 < p) (hpq : p < q) (hsum : Summable fun i => c i ^ p) (Λ : Finset ι)
    (hΛ : ∀ i ∈ Λ, ∀ j ∉ Λ, c j ≤ c i) :
    (∑' i : {i // i ∉ Λ}, c i ^ q) ^ (1 / q) ≤
      (∑' i, c i ^ p) ^ (1 / p) * ((Λ.card : ℝ) + 1) ^ (-(1 / p - 1 / q)) := by
  sorry

/-- 2.3 The monomial `y^ν = ∏ⱼ yⱼ^νⱼ` of a finitely supported multi-index. -/
def monomial (ν : ℕ →₀ ℕ) (y : ℕ → ℂ) : ℂ :=
  ∏ j ∈ ν.support, y j ^ ν j

/-- 2.3 Sparse Taylor approximation (Cohen–DeVore, Theorem 3.9 (i) and Corollary 3.10): under
uniform ellipticity and `(‖Ψⱼ‖) ∈ ℓ^p`, `0 < p < 1`, the coefficients defined by
`A₀ t₀ = f` and `A₀ t_ν + ∑_(j ∈ supp ν) Ψⱼ t_(ν − eⱼ) = 0` are `ℓ^p`-summable in norm, their
power series converges unconditionally to `u(y)` on `[−1, 1]^ℕ`, and keeping a set `Λ` of `n`
largest coefficients leaves an error at most `‖(‖t_ν‖)‖_(ℓ^p) (n + 1)^(−(1/p − 1))`. -/
theorem exists_taylorCoeff (A₀ : V →L[ℂ] V) (Ψ : ℕ → V →L[ℂ] V) (f : V) {r p : ℝ}
    (hr : 0 < r) (hp : 0 < p) (hp1 : p < 1) (hΨ : Summable fun j => ‖Ψ j‖ ^ p)
    (huea : ∀ z : ℕ → ℂ, (∀ j, ‖z j‖ ≤ 1) →
      ∀ v, r * ‖v‖ ^ 2 ≤ RCLike.re ⟪v, affineFamily A₀ Ψ z v⟫_ℂ) :
    ∃ t : (ℕ →₀ ℕ) → V,
      A₀ (t 0) = f ∧
      (∀ ν ≠ 0, A₀ (t ν) + ∑ j ∈ ν.support, Ψ j (t (ν - Finsupp.single j 1)) = 0) ∧
      Summable (fun ν => ‖t ν‖ ^ p) ∧
      (∀ y : ℕ → ℝ, (∀ j, |y j| ≤ 1) →
        HasSum (fun ν => monomial ν (fun j => (y j : ℂ)) • t ν)
          (paramSolution A₀ Ψ f fun j => (y j : ℂ))) ∧
      ∀ Λ : Finset (ℕ →₀ ℕ), (∀ ν ∈ Λ, ∀ μ ∉ Λ, ‖t μ‖ ≤ ‖t ν‖) →
        ∀ y : ℕ → ℝ, (∀ j, |y j| ≤ 1) →
          ‖paramSolution A₀ Ψ f (fun j => (y j : ℂ)) -
              ∑ ν ∈ Λ, monomial ν (fun j => (y j : ℂ)) • t ν‖ ≤
            (∑' ν, ‖t ν‖ ^ p) ^ (1 / p) * ((Λ.card : ℝ) + 1) ^ (-(1 / p - 1)) := by
  sorry

end Parametric

/-! ## Layer 3: proper orthogonal decomposition and residual bounds -/

section POD

/-- 3.1 The snapshot projection error `∑ᵢ ‖uᵢ − W Wᵀ X uᵢ‖²_X` of a basis matrix `W`, written as
the trace of `Dᵀ X D` with `D = S − W Wᵀ X S`. -/
def podError {Nh ns N : ℕ} (X : Matrix (Fin Nh) (Fin Nh) ℝ) (S : Matrix (Fin Nh) (Fin ns) ℝ)
    (W : Matrix (Fin Nh) (Fin N) ℝ) : ℝ :=
  ((S - W * Wᵀ * X * S)ᵀ * X * (S - W * Wᵀ * X * S)).trace

/-- 3.1 The POD basis `R⁻¹ [ζ₀ | ⋯ | ζ_(N−1)]`, from the left singular vectors `ζᵢ` of `R S`. -/
def podBasis {Nh ns N : ℕ} (R : Matrix (Fin Nh) (Fin Nh) ℝ) (S : Matrix (Fin Nh) (Fin ns) ℝ)
    (hN : N ≤ ns) : Matrix (Fin Nh) (Fin N) ℝ :=
  Matrix.of fun a i => (R⁻¹ *ᵥ (fun b => (toEuclideanLin (R * S)).leftSingularVector
    ((Fin.castLE hN i).cast (finrank_euclideanSpace_fin (𝕜 := ℝ)).symm) b)) a

/-- 3.1 Weighted POD (Quarteroni–Manzoni–Negri, Proposition 6.2): for `X = Rᵀ R` with `R`
invertible and `N ≤ N_h`, the least snapshot projection error over `X`-orthonormal `W` is the
squared singular-value tail of `R S` from index `N`. -/
theorem isLeast_podError {Nh ns N : ℕ} (S : Matrix (Fin Nh) (Fin ns) ℝ)
    (R : Matrix (Fin Nh) (Fin Nh) ℝ) (hR : IsUnit R) (hN : N ≤ Nh) :
    IsLeast {e : ℝ | ∃ W : Matrix (Fin Nh) (Fin N) ℝ, Wᵀ * (Rᵀ * R) * W = 1 ∧
      e = podError (Rᵀ * R) S W} (tailSq (R * S) N) := by
  sorry

/-- 3.1 The POD basis is `X`-orthonormal and attains the least error, for `N` at most the rank
of `S`. -/
theorem podBasis_spec {Nh ns N : ℕ} (S : Matrix (Fin Nh) (Fin ns) ℝ)
    (R : Matrix (Fin Nh) (Fin Nh) ℝ) (hR : IsUnit R) (hN : N ≤ S.rank) :
    (podBasis R S (hN.trans (S.rank_le_width)))ᵀ * (Rᵀ * R) *
        podBasis R S (hN.trans (S.rank_le_width)) = 1 ∧
      podError (Rᵀ * R) S (podBasis R S (hN.trans (S.rank_le_width))) = tailSq (R * S) N := by
  sorry

end POD


section Residual

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- 3.2 The two-sided residual bound: with continuity constant `γ` and inf-sup constant `β`,
`‖f − A u_N‖ / γ ≤ ‖u − u_N‖ ≤ ‖f − A u_N‖ / β`. -/
theorem residual_bounds (A : V →L[ℝ] StrongDual ℝ V) {β γ : ℝ} (hβ : 0 < β) (hγ : 0 < γ)
    (hA : ‖A‖ ≤ γ) (hinf : ∀ v, β * ‖v‖ ≤ ‖A v‖) {u : V} {f : StrongDual ℝ V} (hu : A u = f)
    (uN : V) :
    ‖f - A uN‖ / γ ≤ ‖u - uN‖ ∧ ‖u - uN‖ ≤ ‖f - A uN‖ / β := by
  rw [← hu, ← map_sub]
  refine ⟨(div_le_iff₀ hγ).2 ?_, (le_div_iff₀ hβ).2 ?_⟩
  · calc ‖A (u - uN)‖ ≤ ‖A‖ * ‖u - uN‖ := A.le_opNorm _
      _ ≤ γ * ‖u - uN‖ := mul_le_mul_of_nonneg_right hA (norm_nonneg _)
      _ = ‖u - uN‖ * γ := mul_comm _ _
  · simpa only [mul_comm] using hinf (u - uN)

/-- 3.2 The error estimator `Δ_N = ‖f − A u_N‖ / β_LB` with `0 < β_LB ≤ β` bounds the error and
has effectivity at most `γ / β_LB`. -/
theorem errorEstimator_bounds (A : V →L[ℝ] StrongDual ℝ V) {β βLB γ : ℝ} (hLB : 0 < βLB)
    (hLBβ : βLB ≤ β) (hA : ‖A‖ ≤ γ) (hinf : ∀ v, β * ‖v‖ ≤ ‖A v‖) {u : V}
    {f : StrongDual ℝ V} (hu : A u = f) (uN : V) :
    ‖u - uN‖ ≤ ‖f - A uN‖ / βLB ∧ ‖f - A uN‖ / βLB ≤ γ / βLB * ‖u - uN‖ := by
  rw [← hu, ← map_sub]
  refine ⟨(le_div_iff₀ hLB).2 ?_, ?_⟩
  · calc ‖u - uN‖ * βLB = βLB * ‖u - uN‖ := mul_comm _ _
      _ ≤ β * ‖u - uN‖ := mul_le_mul_of_nonneg_right hLBβ (norm_nonneg _)
      _ ≤ ‖A (u - uN)‖ := hinf _
  · rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right hLB]
    calc ‖A (u - uN)‖ ≤ ‖A‖ * ‖u - uN‖ := A.le_opNorm _
      _ ≤ γ * ‖u - uN‖ := mul_le_mul_of_nonneg_right hA (norm_nonneg _)

end Residual

/-! ## Layer 4: empirical interpolation -/

section EIM

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

/-- 4.1 The data of empirical interpolation with `M` terms: `ρᵢ(tᵢ) = 1`, `‖ρᵢ‖ ≤ 1`, and
`ρⱼ(tᵢ) = 0` for `i < j < M`. -/
def IsEIMData (ρ : ℕ → C(X, ℝ)) (t : ℕ → X) (M : ℕ) : Prop :=
  ∀ i < M, ρ i (t i) = 1 ∧ ‖ρ i‖ ≤ 1 ∧ ∀ j, i < j → j < M → ρ j (t i) = 0

/-- 4.1 The interpolation matrix `B_M = (ρⱼ(tᵢ))`. -/
def eimMatrix (ρ : ℕ → C(X, ℝ)) (t : ℕ → X) (M : ℕ) : Matrix (Fin M) (Fin M) ℝ :=
  Matrix.of fun i j => ρ j (t i)

/-- 4.1 The cardinal functions `ℓᵢ = ∑ⱼ ρⱼ (B_M⁻¹)ⱼᵢ`. -/
def eimCardinal (ρ : ℕ → C(X, ℝ)) (t : ℕ → X) (M : ℕ) (i : Fin M) : C(X, ℝ) :=
  ∑ j : Fin M, (eimMatrix ρ t M)⁻¹ j i • ρ j

/-- 4.1 The empirical interpolant `I_M g = ∑ᵢ g(tᵢ) ℓᵢ`. -/
def eimInterp (ρ : ℕ → C(X, ℝ)) (t : ℕ → X) (M : ℕ) (g : C(X, ℝ)) : C(X, ℝ) :=
  ∑ i : Fin M, g (t i) • eimCardinal ρ t M i

/-- 4.1 The Lebesgue constant `Λ_M = sup_x ∑ᵢ |ℓᵢ(x)|`, the sup norm of the Lebesgue
function. -/
def lebesgueConst (ρ : ℕ → C(X, ℝ)) (t : ℕ → X) (M : ℕ) : ℝ :=
  ‖∑ i : Fin M, |eimCardinal ρ t M i|‖

/-- 4.1 The space `X_M = span {ρ₀, …, ρ_(M−1)}`. -/
def eimSpace (ρ : ℕ → C(X, ℝ)) (M : ℕ) : Submodule ℝ C(X, ℝ) :=
  Submodule.span ℝ (ρ '' Set.Iio M)

/-- 4.1 The interpolation matrix is unit lower triangular with entries of modulus at most `1`,
so its determinant is `1`. -/
theorem eimMatrix_spec {ρ : ℕ → C(X, ℝ)} {t : ℕ → X} {M : ℕ} (h : IsEIMData ρ t M) :
    (∀ i j : Fin M, i < j → eimMatrix ρ t M i j = 0) ∧ (∀ i : Fin M, eimMatrix ρ t M i i = 1) ∧
      (∀ i j : Fin M, |eimMatrix ρ t M i j| ≤ 1) ∧ (eimMatrix ρ t M).det = 1 := by
  have hlow : ∀ i j : Fin M, i < j → eimMatrix ρ t M i j = 0 := fun i j hij =>
    ((h i i.2).2.2 j hij j.2)
  have hdiag : ∀ i : Fin M, eimMatrix ρ t M i i = 1 := fun i => (h i i.2).1
  refine ⟨hlow, hdiag, fun i j => ?_, ?_⟩
  · calc |eimMatrix ρ t M i j| = ‖ρ j (t i)‖ := (Real.norm_eq_abs _).symm
      _ ≤ ‖ρ j‖ := (ρ j).norm_coe_le_norm (t i)
      _ ≤ 1 := (h j j.2).2.1
  · rw [Matrix.det_of_isLowerTriangular _ (fun i j hij => hlow i j hij)]
    simp [hdiag]

/-- 4.1 The cardinal functions are dual to the points: `ℓᵢ(t_k) = δᵢₖ`. -/
theorem eimCardinal_apply {ρ : ℕ → C(X, ℝ)} {t : ℕ → X} {M : ℕ} (h : IsEIMData ρ t M)
    (i k : Fin M) : eimCardinal ρ t M i (t k) = if k = i then 1 else 0 := by
  sorry

/-- 4.1 The interpolant matches `g` at the points, lies in `X_M`, and reproduces `X_M`. -/
theorem eimInterp_spec {ρ : ℕ → C(X, ℝ)} {t : ℕ → X} {M : ℕ} (h : IsEIMData ρ t M)
    (g : C(X, ℝ)) :
    (∀ k : Fin M, eimInterp ρ t M g (t k) = g (t k)) ∧ eimInterp ρ t M g ∈ eimSpace ρ M ∧
      (g ∈ eimSpace ρ M → eimInterp ρ t M g = g) := by
  sorry

/-- 4.2 The Lebesgue constant bounds the interpolation operator and is at most `2^M − 1`. -/
theorem lebesgueConst_le {ρ : ℕ → C(X, ℝ)} {t : ℕ → X} {M : ℕ} (h : IsEIMData ρ t M) :
    lebesgueConst ρ t M ≤ 2 ^ M - 1 ∧
      ∀ g : C(X, ℝ), ‖eimInterp ρ t M g‖ ≤ lebesgueConst ρ t M * ‖g‖ := by
  sorry

/-- 4.2 The Lebesgue inequality `‖g − I_M g‖ ≤ (1 + Λ_M) dist(g, X_M)`. -/
theorem norm_sub_eimInterp_le {ρ : ℕ → C(X, ℝ)} {t : ℕ → X} {M : ℕ} (h : IsEIMData ρ t M)
    (g : C(X, ℝ)) :
    ‖g - eimInterp ρ t M g‖ ≤
      (1 + lebesgueConst ρ t M) * infDist g (eimSpace ρ M : Set C(X, ℝ)) := by
  sorry

/-- 4.3 The greedy construction of empirical interpolation: on a nonempty compact space, for a
compact set `G` of continuous functions whose span has dimension at least `M`, there are
snapshots `ξₘ ∈ G`, points `tₘ` and functions `ρₘ` forming interpolation data, where `ξₘ` is a
worst-approximated snapshot for the interpolant with `m` terms, `tₘ` a point where its residual
has largest modulus, `ρₘ` the residual normalized at `tₘ`, and the spans of the first `m`
snapshots and of the first `m` functions agree. Without `Nonempty X` the statement fails for the
empty space, `G = ∅` and `M = 0`. -/
theorem exists_eim_greedy [Nonempty X] {G : Set C(X, ℝ)} (hG : IsCompact G) {M : ℕ}
    (hM : (M : Cardinal) ≤ Module.rank ℝ (Submodule.span ℝ G)) :
    ∃ (ξ ρ : ℕ → C(X, ℝ)) (t : ℕ → X), IsEIMData ρ t M ∧
      ∀ m < M, ξ m ∈ G ∧
        (∀ g ∈ G, ‖g - eimInterp ρ t m g‖ ≤ ‖ξ m - eimInterp ρ t m (ξ m)‖) ∧
        (∀ x, |(ξ m - eimInterp ρ t m (ξ m)) x| ≤ |(ξ m - eimInterp ρ t m (ξ m)) (t m)|) ∧
        (ξ m - eimInterp ρ t m (ξ m)) (t m) ≠ 0 ∧
        ρ m = ((ξ m - eimInterp ρ t m (ξ m)) (t m))⁻¹ • (ξ m - eimInterp ρ t m (ξ m)) ∧
        eimSpace ρ (m + 1) = Submodule.span ℝ (ξ '' Set.Iio (m + 1)) := by
  sorry

end EIM

/-! ## Layer 5: balanced truncation -/

section Transfer

/-- 5.1 and 6.1 The transfer function `H(s) = C (s E − A)⁻¹ B` of a descriptor system. -/
def transferFunction {n m q : ℕ} (E A : Matrix (Fin n) (Fin n) ℂ) (B : Matrix (Fin n) (Fin m) ℂ)
    (C : Matrix (Fin q) (Fin n) ℂ) (s : ℂ) : Matrix (Fin q) (Fin m) ℂ :=
  C * (s • E - A)⁻¹ * B

/-- 5.1 The transfer function `C (s I − A)⁻¹ B` of a real state-space system, complexified. -/
def realTransfer {n m q : ℕ} (A : Matrix (Fin n) (Fin n) ℝ) (B : Matrix (Fin n) (Fin m) ℝ)
    (C : Matrix (Fin q) (Fin n) ℝ) (s : ℂ) : Matrix (Fin q) (Fin m) ℂ :=
  transferFunction 1 (A.map (algebraMap ℝ ℂ)) (B.map (algebraMap ℝ ℂ))
    (C.map (algebraMap ℝ ℂ)) s

end Transfer

section Balanced

variable {n m q : ℕ}

/-- 5.2 The square-root trial basis `V = U Z_r S_r^(−1/2)`. -/
def btTrial (U Z : Matrix (Fin n) (Fin n) ℝ) (η : Fin n → ℝ) {r : ℕ} (hr : r ≤ n) :
    Matrix (Fin n) (Fin r) ℝ :=
  U * Z.submatrix id (Fin.castLE hr) * diagonal fun i => (√(η (Fin.castLE hr i)))⁻¹

/-- 5.2 The square-root test basis `W = L Y_r S_r^(−1/2)`. -/
def btTest (L Y : Matrix (Fin n) (Fin n) ℝ) (η : Fin n → ℝ) {r : ℕ} (hr : r ≤ n) :
    Matrix (Fin n) (Fin r) ℝ :=
  L * Y.submatrix id (Fin.castLE hr) * diagonal fun i => (√(η (Fin.castLE hr i)))⁻¹

/-- 5.1 The Gramians of a Hurwitz, controllable and observable system, the solutions of
`A P + P Aᵀ + B Bᵀ = 0` and `Aᵀ Q + Q A + Cᵀ C = 0`, are positive definite. -/
theorem posDef_gramians {A : Matrix (Fin n) (Fin n) ℝ} {B : Matrix (Fin n) (Fin m) ℝ}
    {C : Matrix (Fin q) (Fin n) ℝ} (hA : IsHurwitz A) (hc : IsControllable A B)
    (ho : IsObservable A C) {P Q : Matrix (Fin n) (Fin n) ℝ}
    (hP : A * P + P * Aᵀ + B * Bᵀ = 0) (hQ : Aᵀ * Q + Q * A + Cᵀ * C = 0) :
    P.PosDef ∧ Q.PosDef := by
  sorry

/-- 5.1 Hankel singular values: if `P = U Uᵀ`, `Q = L Lᵀ` and `Uᵀ L = Z diag(η) Yᵀ` with `Z`, `Y`
orthogonal and `η ≥ 0`, then for a controllable and observable system the `ηᵢ` are positive and
their squares are the eigenvalues of `P Q`. -/
theorem charpoly_mul_gramians {A : Matrix (Fin n) (Fin n) ℝ} {B : Matrix (Fin n) (Fin m) ℝ}
    {C : Matrix (Fin q) (Fin n) ℝ} (hc : IsControllable A B) (ho : IsObservable A C)
    {P Q U L Z Y : Matrix (Fin n) (Fin n) ℝ} {η : Fin n → ℝ}
    (hP : A * P + P * Aᵀ + B * Bᵀ = 0) (hQ : Aᵀ * Q + Q * A + Cᵀ * C = 0)
    (hU : P = U * Uᵀ) (hL : Q = L * Lᵀ) (hZ : Z ∈ orthogonalGroup (Fin n) ℝ)
    (hY : Y ∈ orthogonalGroup (Fin n) ℝ) (hsvd : Uᵀ * L = Z * diagonal η * Yᵀ)
    (hη : ∀ i, 0 ≤ η i) :
    (∀ i, 0 < η i) ∧
      (P * Q).charpoly = ∏ i, (Polynomial.X - Polynomial.C (η i ^ 2)) := by
  sorry

/-- 5.2 Square-root balancing: for positive `η`, `Wᵀ V = I_r` and
`S_r = diag(η₀, …, η_(r−1))` solves both Lyapunov equations of `(Wᵀ A V, Wᵀ B, C V)`.
For a Hurwitz reduced state matrix this common solution equals both infinite-horizon Gramians. -/
theorem balancedTruncation_spec {A : Matrix (Fin n) (Fin n) ℝ} {B : Matrix (Fin n) (Fin m) ℝ}
    {C : Matrix (Fin q) (Fin n) ℝ} {P Q U L Z Y : Matrix (Fin n) (Fin n) ℝ} {η : Fin n → ℝ}
    (hP : A * P + P * Aᵀ + B * Bᵀ = 0) (hQ : Aᵀ * Q + Q * A + Cᵀ * C = 0)
    (hU : P = U * Uᵀ) (hL : Q = L * Lᵀ) (hZ : Z ∈ orthogonalGroup (Fin n) ℝ)
    (hY : Y ∈ orthogonalGroup (Fin n) ℝ) (hsvd : Uᵀ * L = Z * diagonal η * Yᵀ)
    (hη : ∀ i, 0 < η i) {r : ℕ} (hr : r ≤ n) :
    (btTest L Y η hr)ᵀ * btTrial U Z η hr = 1 ∧
      (btTest L Y η hr)ᵀ * A * btTrial U Z η hr * diagonal (fun i => η (Fin.castLE hr i)) +
          diagonal (fun i => η (Fin.castLE hr i)) *
            ((btTest L Y η hr)ᵀ * A * btTrial U Z η hr)ᵀ +
          (btTest L Y η hr)ᵀ * B * ((btTest L Y η hr)ᵀ * B)ᵀ = 0 ∧
      ((btTest L Y η hr)ᵀ * A * btTrial U Z η hr)ᵀ * diagonal (fun i => η (Fin.castLE hr i)) +
          diagonal (fun i => η (Fin.castLE hr i)) *
            ((btTest L Y η hr)ᵀ * A * btTrial U Z η hr) +
          (C * btTrial U Z η hr)ᵀ * (C * btTrial U Z η hr) = 0 := by
  sorry

/-- 5.3 Stability of balanced truncation: for a Hurwitz system with positive `η` in which no
retained value `ηᵢ`, `i < r`, equals a discarded value `ηⱼ`, `j ≥ r`, the truncated system is
Hurwitz, controllable and observable. -/
theorem isHurwitz_balancedTruncation {A : Matrix (Fin n) (Fin n) ℝ}
    {B : Matrix (Fin n) (Fin m) ℝ} {C : Matrix (Fin q) (Fin n) ℝ} (hA : IsHurwitz A)
    {P Q U L Z Y : Matrix (Fin n) (Fin n) ℝ} {η : Fin n → ℝ}
    (hP : A * P + P * Aᵀ + B * Bᵀ = 0) (hQ : Aᵀ * Q + Q * A + Cᵀ * C = 0)
    (hU : P = U * Uᵀ) (hL : Q = L * Lᵀ) (hZ : Z ∈ orthogonalGroup (Fin n) ℝ)
    (hY : Y ∈ orthogonalGroup (Fin n) ℝ) (hsvd : Uᵀ * L = Z * diagonal η * Yᵀ)
    (hη : ∀ i, 0 < η i) {r : ℕ} (hr : r ≤ n)
    (hgap : ∀ i j : Fin n, (i : ℕ) < r → r ≤ (j : ℕ) → η j ≠ η i) :
    IsHurwitz ((btTest L Y η hr)ᵀ * A * btTrial U Z η hr) ∧
      IsControllable ((btTest L Y η hr)ᵀ * A * btTrial U Z η hr) ((btTest L Y η hr)ᵀ * B) ∧
      IsObservable ((btTest L Y η hr)ᵀ * A * btTrial U Z η hr) (C * btTrial U Z η hr) := by
  sorry

open scoped Matrix.Norms.L2Operator in
/-- 5.3 The error bound of balanced truncation: under the hypotheses of the stability theorem, on
the imaginary axis `‖H(iω) − H_r(iω)‖₂ ≤ 2 ∑_(j ≥ r) η_j`. -/
theorem norm_realTransfer_sub_le {A : Matrix (Fin n) (Fin n) ℝ}
    {B : Matrix (Fin n) (Fin m) ℝ} {C : Matrix (Fin q) (Fin n) ℝ} (hA : IsHurwitz A)
    {P Q U L Z Y : Matrix (Fin n) (Fin n) ℝ} {η : Fin n → ℝ}
    (hP : A * P + P * Aᵀ + B * Bᵀ = 0) (hQ : Aᵀ * Q + Q * A + Cᵀ * C = 0)
    (hU : P = U * Uᵀ) (hL : Q = L * Lᵀ) (hZ : Z ∈ orthogonalGroup (Fin n) ℝ)
    (hY : Y ∈ orthogonalGroup (Fin n) ℝ) (hsvd : Uᵀ * L = Z * diagonal η * Yᵀ)
    (hη : ∀ i, 0 < η i) {r : ℕ} (hr : r ≤ n)
    (hgap : ∀ i j : Fin n, (i : ℕ) < r → r ≤ (j : ℕ) → η j ≠ η i) (ω : ℝ) :
    ‖realTransfer A B C (ω * Complex.I) -
        realTransfer ((btTest L Y η hr)ᵀ * A * btTrial U Z η hr) ((btTest L Y η hr)ᵀ * B)
          (C * btTrial U Z η hr) (ω * Complex.I)‖ ≤
      2 * ∑ j ∈ Finset.univ.filter (fun j : Fin n => r ≤ (j : ℕ)), η j := by
  sorry

end Balanced

/-! ## Layer 6: rational interpolation by projection -/

section Interpolation

variable {n r m q : ℕ}

/-- 6.1 The transfer function of the Petrov–Galerkin projection
`(Wᵀ E V, Wᵀ A V, Wᵀ B, C V)`, with the transpose `Wᵀ`, not the conjugate transpose. -/
def reducedTransfer (V W : Matrix (Fin n) (Fin r) ℂ) (E A : Matrix (Fin n) (Fin n) ℂ)
    (B : Matrix (Fin n) (Fin m) ℂ) (C : Matrix (Fin q) (Fin n) ℂ) (s : ℂ) :
    Matrix (Fin q) (Fin m) ℂ :=
  transferFunction (Wᵀ * E * V) (Wᵀ * A * V) (Wᵀ * B) (C * V) s

/-- 6.1 Right tangential interpolation (Benner–Gugercin–Willcox, Theorem 3.1 (a)). -/
theorem transfer_mulVec_eq_of_mem_range (V W : Matrix (Fin n) (Fin r) ℂ)
    (E A : Matrix (Fin n) (Fin n) ℂ) (B : Matrix (Fin n) (Fin m) ℂ)
    (C : Matrix (Fin q) (Fin n) ℂ) {s : ℂ} (hK : IsUnit (s • E - A).det)
    (hKr : IsUnit (s • (Wᵀ * E * V) - Wᵀ * A * V).det) (b : Fin m → ℂ)
    (hV : (s • E - A)⁻¹ *ᵥ (B *ᵥ b) ∈ LinearMap.range V.mulVecLin) :
    transferFunction E A B C s *ᵥ b = reducedTransfer V W E A B C s *ᵥ b := by
  sorry

/-- 6.1 Left tangential interpolation (Benner–Gugercin–Willcox, Theorem 3.1 (b)). -/
theorem vecMul_transfer_eq_of_mem_range (V W : Matrix (Fin n) (Fin r) ℂ)
    (E A : Matrix (Fin n) (Fin n) ℂ) (B : Matrix (Fin n) (Fin m) ℂ)
    (C : Matrix (Fin q) (Fin n) ℂ) {s : ℂ} (hK : IsUnit (s • E - A).det)
    (hKr : IsUnit (s • (Wᵀ * E * V) - Wᵀ * A * V).det) (l : Fin q → ℂ)
    (hW : l ᵥ* (C * (s • E - A)⁻¹) ∈ LinearMap.range W.mulVecLin) :
    l ᵥ* transferFunction E A B C s = l ᵥ* reducedTransfer V W E A B C s := by
  sorry

/-- 6.2 Bitangential Hermite interpolation in `s` (Benner–Gugercin–Willcox, Theorem 3.1 (c),
(3.5)). -/
theorem deriv_bitangential_eq (V W : Matrix (Fin n) (Fin r) ℂ)
    (E A : Matrix (Fin n) (Fin n) ℂ) (B : Matrix (Fin n) (Fin m) ℂ)
    (C : Matrix (Fin q) (Fin n) ℂ) {s : ℂ} (hK : IsUnit (s • E - A).det)
    (hKr : IsUnit (s • (Wᵀ * E * V) - Wᵀ * A * V).det) (b : Fin m → ℂ) (l : Fin q → ℂ)
    (hV : (s • E - A)⁻¹ *ᵥ (B *ᵥ b) ∈ LinearMap.range V.mulVecLin)
    (hW : l ᵥ* (C * (s • E - A)⁻¹) ∈ LinearMap.range W.mulVecLin) :
    deriv (fun z => l ⬝ᵥ (transferFunction E A B C z *ᵥ b)) s =
      deriv (fun z => l ⬝ᵥ (reducedTransfer V W E A B C z *ᵥ b)) s := by
  sorry

/-- 6.2 Matching of parameter gradients (Benner–Gugercin–Willcox, Theorem 3.1 (c), (3.4)):
for matrices depending on a real parameter, differentiable at `p̂` entry by entry, the
bitangential conditions at `(s, p̂)` give equal derivatives of `p ↦ lᵀ H(s, p) b` at `p̂`. -/
theorem fderiv_bitangential_eq {Prm : Type*} [NormedAddCommGroup Prm] [NormedSpace ℝ Prm]
    (V W : Matrix (Fin n) (Fin r) ℂ) (E A : Prm → Matrix (Fin n) (Fin n) ℂ)
    (B : Prm → Matrix (Fin n) (Fin m) ℂ) (C : Prm → Matrix (Fin q) (Fin n) ℂ) {s : ℂ} {p : Prm}
    (hE : ∀ i j, DifferentiableAt ℝ (fun x => E x i j) p)
    (hA : ∀ i j, DifferentiableAt ℝ (fun x => A x i j) p)
    (hB : ∀ i j, DifferentiableAt ℝ (fun x => B x i j) p)
    (hC : ∀ i j, DifferentiableAt ℝ (fun x => C x i j) p)
    (hK : IsUnit (s • E p - A p).det)
    (hKr : IsUnit (s • (Wᵀ * E p * V) - Wᵀ * A p * V).det) (b : Fin m → ℂ) (l : Fin q → ℂ)
    (hV : (s • E p - A p)⁻¹ *ᵥ (B p *ᵥ b) ∈ LinearMap.range V.mulVecLin)
    (hW : l ᵥ* (C p * (s • E p - A p)⁻¹) ∈ LinearMap.range W.mulVecLin) :
    fderiv ℝ (fun x => l ⬝ᵥ (transferFunction (E x) (A x) (B x) (C x) s *ᵥ b)) p =
      fderiv ℝ (fun x => l ⬝ᵥ (reducedTransfer V W (E x) (A x) (B x) (C x) s *ᵥ b)) p := by
  sorry

/-- 6.3 Moment matching through a Krylov space: if `V` contains `K_k(M, v)` with
`M = (s E − A)⁻¹ E` and `v = (s E − A)⁻¹ B b`, the first `k` derivatives of `z ↦ H(z) b` at `s`
agree with those of the reduced transfer function. -/
theorem iteratedDeriv_transfer_eq_of_krylov_le (V W : Matrix (Fin n) (Fin r) ℂ)
    (E A : Matrix (Fin n) (Fin n) ℂ) (B : Matrix (Fin n) (Fin m) ℂ)
    (C : Matrix (Fin q) (Fin n) ℂ) {s : ℂ} (hK : IsUnit (s • E - A).det)
    (hKr : IsUnit (s • (Wᵀ * E * V) - Wᵀ * A * V).det) (b : Fin m → ℂ) (k : ℕ)
    (hV : krylov ((s • E - A)⁻¹ * E) ((s • E - A)⁻¹ *ᵥ (B *ᵥ b)) k ≤
      LinearMap.range V.mulVecLin) :
    ∀ j < k, iteratedDeriv j (fun z => transferFunction E A B C z *ᵥ b) s =
      iteratedDeriv j (fun z => reducedTransfer V W E A B C z *ᵥ b) s := by
  sorry

end Interpolation

/-! ## Layer 7: the stochastic Galerkin method -/

section StochasticGalerkin

variable {Θ : Type*} [MeasurableSpace Θ] {P : Measure Θ} [IsProbabilityMeasure P]
  {U : Type*} [NormedAddCommGroup U] [InnerProductSpace ℝ U] [CompleteSpace U]

/-- 7.1 The averaged form `α(X, Y) = E[A(θ)(X(θ), Y(θ))]` on `L²(Θ, P; U)`. -/
def stochasticForm (A : Θ → U →L[ℝ] U →L[ℝ] ℝ) (X Y : Lp U 2 P) : ℝ :=
  ∫ θ, A θ (X θ) (Y θ) ∂P

/-- 7.1 The averaged load `β(Y) = E[⟨F(θ), Y(θ)⟩]` for `F ∈ L²(Θ, P; U')`. -/
def stochasticLoad (F : Lp (StrongDual ℝ U) 2 P) (Y : Lp U 2 P) : ℝ :=
  ∫ θ, F θ (Y θ) ∂P

/-- 7.1 Under uniform bounds `‖A(θ)‖ ≤ C` and `c ‖v‖² ≤ A(θ)(v, v)` almost surely, the
integrands are integrable, `α` is a bounded bilinear form with norm at most `C` and coercive
with constant `c`, and `β` is a bounded functional. -/
theorem stochasticForm_spec (A : Θ → U →L[ℝ] U →L[ℝ] ℝ) (hA : AEStronglyMeasurable A P)
    {c C : ℝ} (hc : 0 < c) (hbd : ∀ᵐ θ ∂P, ‖A θ‖ ≤ C)
    (hco : ∀ᵐ θ ∂P, ∀ v, c * ‖v‖ ^ 2 ≤ A θ v v) (F : Lp (StrongDual ℝ U) 2 P) :
    (∀ X Y : Lp U 2 P, Integrable (fun θ => A θ (X θ) (Y θ)) P) ∧
      (∃ 𝔄 : Lp U 2 P →L[ℝ] Lp U 2 P →L[ℝ] ℝ, (∀ X Y, 𝔄 X Y = stochasticForm A X Y) ∧
        (∀ X Y, |𝔄 X Y| ≤ C * ‖X‖ * ‖Y‖) ∧ ∀ X, c * ‖X‖ ^ 2 ≤ 𝔄 X X) ∧
      ∃ ℓ : StrongDual ℝ (Lp U 2 P), (∀ Y, ℓ Y = stochasticLoad F Y) ∧ ‖ℓ‖ ≤ ‖F‖ := by
  sorry

/-- 7.2 Existence and uniqueness on every closed subspace, `⊤` included (Sullivan,
Theorem 12.13). -/
theorem existsUnique_stochasticGalerkin (A : Θ → U →L[ℝ] U →L[ℝ] ℝ)
    (hA : AEStronglyMeasurable A P) {c C : ℝ} (hc : 0 < c) (hbd : ∀ᵐ θ ∂P, ‖A θ‖ ≤ C)
    (hco : ∀ᵐ θ ∂P, ∀ v, c * ‖v‖ ^ 2 ≤ A θ v v) (F : Lp (StrongDual ℝ U) 2 P)
    (S : Submodule ℝ (Lp U 2 P)) (hS : IsClosed (S : Set (Lp U 2 P))) :
    ∃! X : S, ∀ Y : S, stochasticForm A (X : Lp U 2 P) (Y : Lp U 2 P) = stochasticLoad F Y := by
  sorry

/-- 7.2 Céa's bound for the stochastic Galerkin solution `X_N` on a closed subspace `S`:
`‖X − X_N‖ ≤ (C / c) dist(X, S)`. -/
theorem norm_sub_stochasticGalerkin_le (A : Θ → U →L[ℝ] U →L[ℝ] ℝ)
    (hA : AEStronglyMeasurable A P) {c C : ℝ} (hc : 0 < c) (hbd : ∀ᵐ θ ∂P, ‖A θ‖ ≤ C)
    (hco : ∀ᵐ θ ∂P, ∀ v, c * ‖v‖ ^ 2 ≤ A θ v v) (F : Lp (StrongDual ℝ U) 2 P)
    (S : Submodule ℝ (Lp U 2 P)) {X XN : Lp U 2 P}
    (hX : ∀ Y, stochasticForm A X Y = stochasticLoad F Y) (hXN : XN ∈ S)
    (hXNS : ∀ Y ∈ S, stochasticForm A XN Y = stochasticLoad F Y) :
    ‖X - XN‖ ≤ C / c * infDist X (S : Set (Lp U 2 P)) := by
  sorry

/-- 7.2 For almost surely symmetric and nonnegative forms the stochastic Galerkin solution
minimizes the energy `α(X − Y, X − Y)` over `S`. -/
theorem stochasticForm_sub_stochasticGalerkin_le (A : Θ → U →L[ℝ] U →L[ℝ] ℝ)
    (hA : AEStronglyMeasurable A P) {C : ℝ} (hbd : ∀ᵐ θ ∂P, ‖A θ‖ ≤ C)
    (hpos : ∀ᵐ θ ∂P, ∀ v, 0 ≤ A θ v v) (hsymm : ∀ᵐ θ ∂P, ∀ v w, A θ v w = A θ w v)
    (F : Lp (StrongDual ℝ U) 2 P) (S : Submodule ℝ (Lp U 2 P)) {X XN : Lp U 2 P}
    (hX : ∀ Y, stochasticForm A X Y = stochasticLoad F Y) (hXN : XN ∈ S)
    (hXNS : ∀ Y ∈ S, stochasticForm A XN Y = stochasticLoad F Y) :
    ∀ Y ∈ S, stochasticForm A (X - XN) (X - XN) ≤ stochasticForm A (X - Y) (X - Y) := by
  sorry

end StochasticGalerkin

/-! ## Layer 8: approximation by deep ReLU networks -/

section ReLU

/-- 8.1 The class `Υ^(W,L)(d)` of functions `ℝᵈ → ℝ` computed by ReLU networks with `L` hidden
layers of width `W` (depth `L + 1` in the convention of ReLUNetworkExpressivity). -/
def reluClass (W L d : ℕ) : Set ((Fin d → ℝ) → ℝ) :=
  {f | ReLUNetComputes
    (fun i : Fin (L + 2) => if i = 0 then d else if i = Fin.last (L + 1) then 1 else W) f}

/-- 8.1 The unit ball of `Lip 1` on `[0, 1]` for the norm `‖f‖_C + |f|_Lip`. -/
def lipBall : Set (ℝ → ℝ) :=
  {f | ∃ M Lc : ℝ, 0 ≤ M ∧ 0 ≤ Lc ∧ M + Lc ≤ 1 ∧ (∀ x ∈ Icc (0 : ℝ) 1, |f x| ≤ M) ∧
    ∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc (0 : ℝ) 1, |f x - f y| ≤ Lc * |x - y|}

/-- 8.1 Bit extraction (DeVore–Hanin–Petrova, Theorem 3.13): for even `n ≥ 4` and integer data
`yᵢ`, `0 ≤ i ≤ n²`, vanishing at the multiples of `n` with steps `±1`, a network of width `11` with
`15 n + 2` hidden layers interpolates `yᵢ` at `i / n²` and moves by at most `1` between
consecutive nodes. -/
theorem exists_bitExtraction {n : ℕ} (hn : Even n) (hn4 : 4 ≤ n) (y : ℕ → ℤ)
    (hy0 : ∀ j ≤ n, y (j * n) = 0) (hstep : ∀ i < n ^ 2, |y (i + 1) - y i| = 1) :
    ∃ S ∈ reluClass 11 (15 * n + 2) 1,
      (∀ i ≤ n ^ 2, S (fun _ => (i : ℝ) / n ^ 2) = y i) ∧
      ∀ i < n ^ 2, ∀ x ∈ Icc ((i : ℝ) / n ^ 2) ((i + 1 : ℝ) / n ^ 2),
        |S (fun _ => x) - S (fun _ => (i : ℝ) / n ^ 2)| ≤ 1 := by
  sorry

/-- 8.2 Yarotsky's super-convergence (DeVore–Hanin–Petrova, Theorem 8.11): for even `n ≥ 1`,
every `f` in the unit ball of `Lip 1` is within `6 / n²` on `[0, 1]` of a network of width `11`
with `16 n + 2` hidden layers. -/
theorem exists_reluClass_lipBall_approx {n : ℕ} (hn : Even n) (hn0 : 0 < n) {f : ℝ → ℝ}
    (hf : f ∈ lipBall) :
    ∃ S ∈ reluClass 11 (16 * n + 2) 1, ∀ x ∈ Icc (0 : ℝ) 1,
      |f x - S (fun _ => x)| ≤ 6 / (n : ℝ) ^ 2 := by
  sorry

/-- 8.3 Approximation from a class of VC dimension at most `m` (DeVore–Hanin–Petrova, (5.15),
for the unit ball of `Lip 1`): some `f` in the ball is at sup distance at least `1 / (2 m + 3)`
on `[0, 1]` from every member of the class. -/
theorem exists_lipBall_far_of_vcDimSet_le (F : Set (ℝ → ℝ)) {m : ℕ}
    (hF : vcDimSet ((fun g : ℝ → ℝ => {x | 0 < g x}) '' F) ≤ m) :
    ∃ f ∈ lipBall, ∀ g ∈ F, ∃ x ∈ Icc (0 : ℝ) 1, 1 / (2 * (m : ℝ) + 3) ≤ |f x - g x| := by
  sorry

end ReLU

#check @differentiableAt_inverse
#check @ContinuousLinearMap.isUnit_of_forall_le_norm_inner_map
#check @ContinuousLinearMap.antilipschitz_of_forall_le_inner_map
#check @IsCoercive

end TauCetiRoadmap.ParametricApproximationAndModelReduction
