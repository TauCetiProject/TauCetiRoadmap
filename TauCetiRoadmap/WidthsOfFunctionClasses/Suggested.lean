module

public import Mathlib
public import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Basic
public import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Diagonal
public import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.Isometry
public import TauCeti.Analysis.Normed.Lp.Diagonal.Basic
public import TauCeti.Analysis.Normed.Module.CoveringNumber
public import TauCeti.Analysis.Sobolev.Circle.Basic

/-!
# Widths of function classes: target signatures

This file is not the roadmap and is not an exhaustive checklist: the roadmap is `README.md`. This
file states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the headlines of the
README that carry a Lean name, each with every conclusion the README attaches to it, together
with the definitions their statements need. The README's prose targets are corollaries of these
headlines or supporting steps, each by one named input: the Gelfand numbers of 2.1 (the duality
2.4), the approximation numbers and the case `σ = 1` of 2.2 (the identity of 2.3), the identity
`aₙ = dₙ` out of `ℓ₁ᴹ` of 2.3 (best approximation column by column), the rearrangement of 3.0
(Tau Ceti's diagonal approximation numbers on `ℕ`), the bound `3ᵈ N (1 + log N)^(d−1)` of 4.1 (the
divisor-sum bound of SieveMethodsAndPrimePatterns §1.1) and the equality of the four widths in
4.2 (SNumbers SN-B03).

Widths are stated as s-numbers of operators: the Kolmogorov, Gelfand and Bernstein numbers and
the dyadic entropy numbers of SNumbers, copied below verbatim, and the approximation numbers
`ContinuousLinearMap.singularValue` of Tau Ceti, which are the linear widths. All sequences are
zero-based and `ℝ≥0`-valued. The finite-dimensional maps of Layer 2 act between the spaces
`PiLp p (fun _ : Fin N => ℝ)`; `matrixCLM p q A` has source exponent `p` and target exponent `q`,
while the copied `diagOp p q σ` keeps the SNumbers order (target `p`, source `q`). The function
classes of Layers 3 and 4 are Fourier multipliers on `L²` of the torus `UnitAddTorus (Fin d)`.
-/

@[expose] public section

noncomputable section

open scoped NNReal ENNReal
open Filter Topology MeasureTheory

universe u

#check @ContinuousLinearMap.singularValue
#check @lp.diagonalCLM
#check @lp.singularValue_diagonalCLM
#check @ContinuousLinearMap.singularValue_comp_linearIsometryEquiv
#check @Equiv.tsum_eq
#check @UnitAddTorus.mFourierBasis
#check @UnitAddTorus.mFourierBasis_repr
#check @ZLattice.covolume.tendsto_card_le_div'
#check @EuclideanSpace.volume_ball
#check @ENNReal.HolderConjugate
#check @Matrix.toLpLin
#check @Matrix.diagonal
#check @Matrix.PosSemidef
#check @Real.inner_le_Lp_mul_Lq
#check @Real.rpow
#check @exists_dual_vector
#check @Fintype.card_piFinset
#check @Int.card_Icc
#check @TauCeti.CircleSobolev
#check @TauCeti.CircleSobolev.inclusion
#check @TauCeti.coveringNumber_le_of_subset_closedBall

namespace TauCetiRoadmap.WidthsOfFunctionClasses

/-! ## Local copies of the SNumbers definitions

The five definitions of this section are copied verbatim from
`TauCetiRoadmap/SNumbers/Suggested.lean` (Copyright (c) 2026 Mario Ullrich, released under the
Apache 2.0 license). -/

section General

variable {𝕜 : Type u} [NontriviallyNormedField 𝕜]
variable {X Y : Type u} [NormedAddCommGroup X] [NormedSpace 𝕜 X]
  [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]

/-- Local copy of `ContinuousLinearMap.gelfandNumber`, owned by SNumbers (README SN-A08).
The Gelfand numbers `cₙ(T)`: the infimum of `‖T|_M‖` over the closed subspaces `M` of `X` of
codimension at most `n`. -/
def gelfandNumber (T : X →L[𝕜] Y) (n : ℕ) : ℝ≥0 :=
  ⨅ M : {M : Submodule 𝕜 X // IsClosed (M : Set X) ∧ Module.rank 𝕜 (X ⧸ M) ≤ (n : Cardinal)},
    ‖T ∘L M.1.subtypeL‖₊

/-- Local copy of `ContinuousLinearMap.kolmogorovNumber`, owned by SNumbers (README SN-A10).
The Kolmogorov numbers `dₙ(T)`: the infimum, over subspaces `V` of `Y` of dimension at most `n`,
of the norm of `T` followed by the quotient map `Y → Y ⧸ V`, with the quotient seminorm. -/
def kolmogorovNumber (T : X →L[𝕜] Y) (n : ℕ) : ℝ≥0 :=
  ⨅ V : {V : Submodule 𝕜 Y // Module.rank 𝕜 V ≤ (n : Cardinal)}, ‖V.1.mkQL ∘L T‖₊

/-- Local copy of `ContinuousLinearMap.bernsteinNumber`, owned by SNumbers (README SN-A16).
The Bernstein numbers `bₙ(T)`: the largest gain `inf_{x ≠ 0} ‖T x‖ / ‖x‖` of `T` on an
`(n+1)`-dimensional subspace of `X`. -/
def bernsteinNumber (T : X →L[𝕜] Y) (n : ℕ) : ℝ≥0 :=
  ⨆ M : {M : Submodule 𝕜 X // Module.rank 𝕜 M = (n + 1 : ℕ)},
    ⨅ x : {x : X // x ∈ M.1 ∧ x ≠ 0}, ‖T x‖₊ / ‖(x : X)‖₊

/-- Local copy of `ContinuousLinearMap.entropyNumber`, owned by SNumbers (README SN-D01).
The entropy numbers `eₙ(T)`: the infimum of the radii `ε` such that `T(B_X)` is covered by at
most `2 ^ n` closed `ε`-balls of `Y`. -/
def entropyNumber (T : X →L[𝕜] Y) (n : ℕ) : ℝ≥0 :=
  ⨅ ε : {ε : ℝ≥0 // ∃ N : Finset Y, N.card ≤ 2 ^ n ∧
      (T : X → Y) '' Metric.closedBall 0 1 ⊆ ⋃ y ∈ (N : Set Y), Metric.closedBall y ε},
    ε.1

end General

section Diag

variable {𝕜 : Type u} [RCLike 𝕜]

/-- Local copy of `ContinuousLinearMap.diagOp`, owned by SNumbers (README SN-E04).
The diagonal operator `D_σ : ℓ_qᵐ → ℓ_pᵐ`, `(D_σ x)_i = σ_i x_i`. -/
def diagOp (p q : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)] {m : ℕ} (σ : Fin m → 𝕜) :
    PiLp q (fun _ : Fin m => 𝕜) →L[𝕜] PiLp p (fun _ : Fin m => 𝕜) :=
  LinearMap.toContinuousLinearMap
    ((WithLp.linearEquiv p 𝕜 (Fin m → 𝕜)).symm.toLinearMap ∘ₗ
      (LinearMap.pi fun i => σ i • LinearMap.proj i) ∘ₗ
      (WithLp.linearEquiv q 𝕜 (Fin m → 𝕜)).toLinearMap)

end Diag

/-! ## Layer 1: widths of operators compared -/

section Layer1

variable {X Y : Type} [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

/-- Tikhomirov's theorem: the inclusion of an `(n+1)`-dimensional subspace has Kolmogorov
numbers `1` up to index `n` (Pinkus 1985, Chapter II, Theorem 1.5; README 1.1). -/
theorem kolmogorovNumber_subtypeL_eq_one (M : Submodule ℝ X) {n k : ℕ}
    (hM : Module.finrank ℝ M = n + 1) (hk : k ≤ n) :
    kolmogorovNumber M.subtypeL k = 1 := sorry

/-- Bernstein numbers are at most Kolmogorov numbers (Pinkus 1985, Chapter II, Proposition 1.6;
README 1.2). -/
theorem bernsteinNumber_le_kolmogorovNumber (T : X →L[ℝ] Y) (n : ℕ) :
    bernsteinNumber T n ≤ kolmogorovNumber T n := sorry

/-- On an `(n+1)`-dimensional source, the `n`-th Kolmogorov number equals the `n`-th Bernstein
number (Pinkus 1985, Chapter II, Theorem 2.1; README 1.3). -/
theorem kolmogorovNumber_eq_bernsteinNumber_of_finrank (T : X →L[ℝ] Y) {n : ℕ}
    (hX : Module.finrank ℝ X = n + 1) :
    kolmogorovNumber T n = bernsteinNumber T n := sorry

/-- Carl's inequality: polynomial decay of the Kolmogorov numbers passes to the entropy numbers,
with a constant depending only on the exponent (Dũng–Temlyakov–Ullrich 2018, Theorem 6.1.5;
README 1.4). -/
theorem entropyNumber_le_of_kolmogorovNumber_le {r : ℝ} (hr : 0 < r) :
    ∃ C : ℝ, 0 < C ∧ ∀ (E F : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
      [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] (T : E →L[ℝ] F) (n : ℕ) (B : ℝ),
      (∀ m : ℕ, 1 ≤ m → m ≤ n → (m : ℝ) ^ r * kolmogorovNumber T (m - 1) ≤ B) →
      ∀ k : ℕ, 1 ≤ k → k ≤ n → (k : ℝ) ^ r * entropyNumber T k ≤ C * B := sorry

end Layer1

/-! ## Layer 2: finite-dimensional maps -/

section Layer2

/-- The real `N × M`-matrix `A` acting from `ℓ_p^M` to `ℓ_q^N`: the continuous version of
Mathlib's `Matrix.toLpLin p q A` (README 2.0). -/
def matrixCLM (p q : ℝ≥0∞) [Fact (1 ≤ p)] [Fact (1 ≤ q)] {N M : ℕ}
    (A : Matrix (Fin N) (Fin M) ℝ) :
    PiLp p (fun _ : Fin M => ℝ) →L[ℝ] PiLp q (fun _ : Fin N => ℝ) :=
  LinearMap.toContinuousLinearMap (Matrix.toLpLin p q A)

/-- Kolmogorov numbers of a diagonal map into a smaller exponent: the `ℓ_r` norm of the tail,
`1/r = 1/p - 1/q`, including the source exponent `q = ∞` (Pinkus 1985, Chapter VI, Theorem 2.2;
README 2.1). -/
theorem kolmogorovNumber_diagOp {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)] (hpq : p < q)
    {r : ℝ} (hr : 1 / r = 1 / p.toReal - 1 / q.toReal) {m n : ℕ} (σ : Fin m → ℝ)
    (hσ : Antitone fun i => ‖σ i‖) (hn : n < m) :
    (kolmogorovNumber (diagOp p q σ) n : ℝ) =
      (∑ k ∈ Finset.univ.filter (fun k : Fin m => n ≤ (k : ℕ)), ‖σ k‖ ^ r) ^ (1 / r) := sorry

/-- Approximation numbers of a diagonal map from `ℓ_∞ᵐ` to `ℓ_pᵐ`, `p < ∞`: the `ℓ_p` norm of
the tail (Pinkus 1985, Chapter VI, Theorem 2.2; README 2.1). -/
theorem singularValue_diagOp_top {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp : p ≠ ∞) {m n : ℕ}
    (σ : Fin m → ℝ) (hσ : Antitone fun i => ‖σ i‖) (hn : n < m) :
    ((diagOp p ∞ σ).singularValue n : ℝ) =
      (∑ k ∈ Finset.univ.filter (fun k : Fin m => n ≤ (k : ℕ)), ‖σ k‖ ^ p.toReal) ^
        (1 / p.toReal) := sorry

/-- Kolmogorov numbers of a positive decreasing diagonal map from `ℓ₁ᴹ` to `ℓ₂ᴹ`
(Pinkus 1985, Chapter VI, Theorem 2.7; README 2.2). -/
theorem kolmogorovNumber_diagOp_one_two {M n : ℕ} (σ : Fin M → ℝ) (hσ : Antitone σ)
    (hpos : ∀ k, 0 < σ k) (hn : n < M) :
    (kolmogorovNumber (diagOp 2 1 σ) n : ℝ) =
      ⨆ r : {r : ℕ // n < r ∧ r ≤ M},
        Real.sqrt (((r : ℕ) - n : ℝ) /
          ∑ k ∈ Finset.univ.filter (fun k : Fin M => (k : ℕ) < r), (σ k)⁻¹ ^ 2) := sorry

/-- Duality of finite-dimensional widths: the Kolmogorov numbers of `A : ℓ_p → ℓ_q` are the
Gelfand numbers of `Aᵀ : ℓ_{q'} → ℓ_{p'}` (Pinkus 1985, Chapter VI, Proposition 1.1 (c);
Foucart–Rauhut 2013, Theorem 10.14; README 2.4). -/
theorem kolmogorovNumber_matrixCLM_eq_gelfandNumber_transpose {p q p' q' : ℝ≥0∞}
    [Fact (1 ≤ p)] [Fact (1 ≤ q)] [Fact (1 ≤ p')] [Fact (1 ≤ q')]
    [p.HolderConjugate p'] [q.HolderConjugate q'] {N M : ℕ}
    (A : Matrix (Fin N) (Fin M) ℝ) (n : ℕ) :
    kolmogorovNumber (matrixCLM p q A) n = gelfandNumber (matrixCLM q' p' A.transpose) n :=
  sorry

/-- A lower bound for the Kolmogorov numbers of the identity from `ℓ₁ᴹ` to `ℓ∞ᴹ`
(Pinkus 1985, Chapter VI, Theorem 2.13; README 2.5). -/
theorem le_kolmogorovNumber_id_one_top {M n : ℕ} (hn : n < M) :
    1 / (1 + Real.sqrt ((((M : ℝ) - 1) * n) / ((M : ℝ) - n))) ≤
      (kolmogorovNumber (matrixCLM 1 ∞ (1 : Matrix (Fin M) (Fin M) ℝ)) n : ℝ) := sorry

/-- The Kolmogorov numbers of the identity from `ℓ_pᴺ` to `ℓ∞ᴺ`, `2 ≤ p < ∞`, are of the order
`min (1, log (e N / m) / m) ^ (1 / p)` (Foucart–Rauhut 2013, Theorem 10.16; README 2.6). -/
theorem kolmogorovNumber_id_top_asymp {p : ℝ≥0∞} [Fact (1 ≤ p)] (hp2 : 2 ≤ p) (hp : p ≠ ∞) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ N m : ℕ, 1 ≤ m → m < N →
      c * min 1 (Real.log (Real.exp 1 * N / m) / m) ^ (1 / p.toReal) ≤
          (kolmogorovNumber (matrixCLM p ∞ (1 : Matrix (Fin N) (Fin N) ℝ)) m : ℝ) ∧
        (kolmogorovNumber (matrixCLM p ∞ (1 : Matrix (Fin N) (Fin N) ℝ)) m : ℝ) ≤
          C * min 1 (Real.log (Real.exp 1 * N / m) / m) ^ (1 / p.toReal) := sorry

end Layer2

/-! ## Layer 3: isotropic Sobolev classes on the torus -/

section Layer3

/-- The Fourier multiplier with bounded symbol `w` on `L²` of the torus: multiply the Fourier
coefficient at `k` by `w k` (README 3.0). -/
def torusMultiplier {d : ℕ} (w : lp (fun _ : Fin d → ℤ => ℂ) ∞) :=
  (UnitAddTorus.mFourierBasis (d := Fin d)).repr.symm.toContinuousLinearEquiv.toContinuousLinearMap
    ∘L
    lp.diagonalCLM w ∘L
      (UnitAddTorus.mFourierBasis (d := Fin d)).repr.toContinuousLinearEquiv.toContinuousLinearMap

/-- A real symbol bounded by `1`, as an element of `ℓ^∞` (README 3.0). -/
def boundedSymbol {d : ℕ} (w : (Fin d → ℤ) → ℝ) (hw : ∀ k, |w k| ≤ 1) :
    lp (fun _ : Fin d → ℤ => ℂ) ∞ :=
  ⟨fun k => (w k : ℂ), memℓp_infty ⟨1, by
    rintro _ ⟨k, rfl⟩
    simpa [Complex.norm_real, Real.norm_eq_abs] using hw k⟩⟩

/-- The isotropic Sobolev symbol `(1 + |k|²) ^ (-s/2)` (README 3.0). -/
def sobolevWeight (d : ℕ) (s : ℝ≥0) (k : Fin d → ℤ) : ℝ :=
  (1 + ∑ j, ((k j : ℤ) : ℝ) ^ 2) ^ (-((s : ℝ) / 2))

/-- The isotropic Sobolev symbol is bounded by `1`, so that it defines a bounded multiplier
(README 3.0). -/
theorem abs_sobolevWeight_le_one (d : ℕ) (s : ℝ≥0) (k : Fin d → ℤ) :
    |sobolevWeight d s k| ≤ 1 := by
  unfold sobolevWeight
  have h1 : (1 : ℝ) ≤ 1 + ∑ j, ((k j : ℤ) : ℝ) ^ 2 :=
    le_add_of_nonneg_right (Finset.sum_nonneg fun j _ => sq_nonneg _)
  rw [abs_of_nonneg (Real.rpow_nonneg (zero_le_one.trans h1) _)]
  exact Real.rpow_le_one_of_one_le_of_nonpos h1 (by
    have : (0 : ℝ) ≤ (s : ℝ) := s.2
    linarith)

/-- The embedding of the isotropic Sobolev space `Hˢ(𝕋ᵈ)` into `L²(𝕋ᵈ)`, realised on `L²` as the
multiplier with symbol `sobolevWeight d s` (README 3.0). -/
def sobolevMultiplier (d : ℕ) (s : ℝ≥0) :=
  torusMultiplier (boundedSymbol (sobolevWeight d s) (abs_sobolevWeight_le_one d s))

/-- On the circle the approximation numbers are `(1 + ⌈n/2⌉²) ^ (-s/2)` (adapted from
Pinkus 1985, Chapter IV, Corollary 4.3; README 3.1). -/
theorem singularValue_sobolevMultiplier_one (s : ℝ≥0) (n : ℕ) :
    ((sobolevMultiplier 1 s).singularValue n : ℝ) =
      (1 + (((n + 1) / 2 : ℕ) : ℝ) ^ 2) ^ (-((s : ℝ) / 2)) := sorry

/-- Upper bound `aₙ ≤ 3ˢ n^(-s/d)` for `n ≥ 1` (README 3.2). -/
theorem singularValue_sobolevMultiplier_le {d : ℕ} (hd : 1 ≤ d) (s : ℝ≥0) {n : ℕ}
    (hn : 1 ≤ n) :
    ((sobolevMultiplier d s).singularValue n : ℝ) ≤
      (3 : ℝ) ^ (s : ℝ) * (n : ℝ) ^ (-((s : ℝ) / d)) := sorry

/-- Lower bound `aₙ ≥ (1 + d)^(-s/2) (n+1)^(-s/d)` (README 3.2). -/
theorem le_singularValue_sobolevMultiplier {d : ℕ} (hd : 1 ≤ d) (s : ℝ≥0) (n : ℕ) :
    (1 + (d : ℝ)) ^ (-((s : ℝ) / 2)) * ((n : ℝ) + 1) ^ (-((s : ℝ) / d)) ≤
      ((sobolevMultiplier d s).singularValue n : ℝ) := sorry

/-- The sharp asymptotic constant: `n^(s/d) aₙ → ω_d^(s/d)`, with `ω_d = π^(d/2) / Γ(d/2 + 1)`
the volume of the Euclidean unit ball (README 3.3). -/
theorem tendsto_singularValue_sobolevMultiplier {d : ℕ} (hd : 1 ≤ d) (s : ℝ≥0) :
    Tendsto (fun n : ℕ => (n : ℝ) ^ ((s : ℝ) / d) * (sobolevMultiplier d s).singularValue n)
      atTop (𝓝 ((Real.pi ^ ((d : ℝ) / 2) / Real.Gamma ((d : ℝ) / 2 + 1)) ^ ((s : ℝ) / d))) :=
  sorry

/-- The entropy numbers of the isotropic Sobolev embedding are of the order `n^(-s/d)`
(README 3.4). -/
theorem entropyNumber_sobolevMultiplier {d : ℕ} (hd : 1 ≤ d) (s : ℝ≥0) :
    ∃ c C : ℝ, 0 < c ∧ 0 < C ∧ ∀ n : ℕ, 1 ≤ n →
      c * (n : ℝ) ^ (-((s : ℝ) / d)) ≤ (entropyNumber (sobolevMultiplier d s) n : ℝ) ∧
        (entropyNumber (sobolevMultiplier d s) n : ℝ) ≤ C * (n : ℝ) ^ (-((s : ℝ) / d)) :=
  sorry

end Layer3

/-! ## Layer 4: hyperbolic crosses and mixed smoothness -/

section Layer4

/-- The hyperbolic cross `Γ_d(N) = {k ∈ ℤᵈ : ∏ max (1, |k_j|) ≤ N}` (README 4.0). -/
def hyperbolicCross (d N : ℕ) : Finset (Fin d → ℤ) :=
  (Fintype.piFinset fun _ => Finset.Icc (-(N : ℤ)) N).filter fun k => ∏ j, max 1 |k j| ≤ N

/-- The mixed Sobolev symbol `∏ⱼ (1 + k_j²) ^ (-s/2)` (README 4.0). -/
def mixedWeight (d : ℕ) (s : ℝ≥0) (k : Fin d → ℤ) : ℝ :=
  ∏ j, (1 + ((k j : ℤ) : ℝ) ^ 2) ^ (-((s : ℝ) / 2))

/-- The mixed Sobolev symbol is bounded by `1`, so that it defines a bounded multiplier
(README 4.0). -/
theorem abs_mixedWeight_le_one (d : ℕ) (s : ℝ≥0) (k : Fin d → ℤ) :
    |mixedWeight d s k| ≤ 1 := by
  unfold mixedWeight
  have h1 : ∀ j, (1 : ℝ) ≤ 1 + ((k j : ℤ) : ℝ) ^ 2 := fun j =>
    le_add_of_nonneg_right (sq_nonneg _)
  have h0 : ∀ j, (0 : ℝ) ≤ (1 + ((k j : ℤ) : ℝ) ^ 2) ^ (-((s : ℝ) / 2)) := fun j =>
    Real.rpow_nonneg (zero_le_one.trans (h1 j)) _
  rw [abs_of_nonneg (Finset.prod_nonneg fun j _ => h0 j)]
  exact Finset.prod_le_one₀ (fun j _ => h0 j) fun j _ =>
    Real.rpow_le_one_of_one_le_of_nonpos (h1 j) (by
      have : (0 : ℝ) ≤ (s : ℝ) := s.2
      linarith)

/-- The embedding of the Sobolev space `Hˢ_mix(𝕋ᵈ)` of dominating mixed smoothness into
`L²(𝕋ᵈ)`, realised on `L²` as the multiplier with symbol `mixedWeight d s` (README 4.0). -/
def mixedMultiplier (d : ℕ) (s : ℝ≥0) :=
  torusMultiplier (boundedSymbol (mixedWeight d s) (abs_mixedWeight_le_one d s))

/-- The hyperbolic cross counted by the number of nonzero coordinates: `#Γ_d(N)` is the sum over
`j` of `C(d, j) 2ʲ` times the number of positive `j`-tuples with product at most `N`
(README 4.1). -/
theorem card_hyperbolicCross (d N : ℕ) :
    ((hyperbolicCross d N).card : ℕ) = ∑ j ∈ Finset.range (d + 1), d.choose j * 2 ^ j *
      ((Fintype.piFinset fun _ : Fin j => Finset.Icc 1 N).filter fun a => ∏ i, a i ≤ N).card :=
  sorry

/-- The asymptotic constant `#Γ_d(N) / (N (log N)^(d-1)) → 2ᵈ / (d-1)!` (README 4.1). -/
theorem tendsto_card_hyperbolicCross {d : ℕ} (hd : 1 ≤ d) :
    Tendsto (fun N : ℕ => ((hyperbolicCross d N).card : ℝ) / (N * Real.log N ^ (d - 1)))
      atTop (𝓝 (2 ^ d / (d - 1).factorial)) := sorry

/-- The Kühn–Sickel–Ullrich asymptotic constant:
`m^s (log m)^(-(d-1)s) aₘ → (2ᵈ / (d-1)!)ˢ` (Dũng–Temlyakov–Ullrich 2018, (10.2.2), stated there
without proof; README 4.2). -/
theorem tendsto_singularValue_mixedMultiplier {d : ℕ} (hd : 1 ≤ d) (s : ℝ≥0) :
    Tendsto (fun m : ℕ => (m : ℝ) ^ (s : ℝ) / Real.log m ^ (((d : ℝ) - 1) * s) *
        (mixedMultiplier d s).singularValue m)
      atTop (𝓝 ((2 ^ d / ((d - 1).factorial : ℝ)) ^ (s : ℝ))) := sorry

end Layer4

end TauCetiRoadmap.WidthsOfFunctionClasses
