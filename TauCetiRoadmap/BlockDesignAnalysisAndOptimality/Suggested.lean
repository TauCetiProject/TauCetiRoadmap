import Mathlib
import TauCeti.Probability.Distributions.NoncentralF.Basic

/-!
# Analysis and optimality of block designs: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
targets against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body.

The headlines are: the information matrix as the Gram matrix of the treatment columns adjusted
for blocks (`inner_starProjection_orthogonal_factorSpace`); its rank and the components of the
concurrence graph (`rank_infoMatrix_add_card_connectedComponent`); the exact `F` law of the
treatment sum of squares adjusted for blocks in any connected design
(`hasLaw_noncentralF_adjustedTreatment`) and its explicit form for a balanced incomplete block
design (`hasLaw_noncentralF_twoDesign`); the characterisation of `2`-designs by their information
matrix (`isTwoDesign_iff_infoMatrix_eq`) and of variance balance (`tfae_isVarianceBalanced`); and
the A-, D- and E-optimality bounds for designs with blocks of a fixed size
(`sum_dotProduct_contrast_ge`, `det_infoMatrix_add_le`, `le_of_forall_mul_le_dotProduct`).

A design is given on a finite set of units `ι` by a treatment map `t : ι → T` and a block map
`β : ι → B`; its count matrix has entries `n p l = #{u | t u = p ∧ β u = l}`. Observations live in
`EuclideanSpace ℝ ι`. The information matrix `infoMatrix N = R - N K⁻¹ Nᵀ` is defined for any real
treatment-by-block matrix `N`; Lean's `0⁻¹ = 0` makes a block with no units contribute nothing,
which is the right value.

The routes of 2.1 and 2.2 use StronglyRegularGraphsAndDesigns, 5.1:
`IsTwoDesign.card_blocks_through`, `IsTwoDesign.incMatrix_mul_transpose` and
`IsTwoDesign.rank_incMatrix`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Module Matrix
open scoped RealInnerProductSpace

namespace TauCetiRoadmap.BlockDesignAnalysisAndOptimality

/-! ## Layouts of GaussianLinearModels (copied verbatim from GaussianLinearModels, 4.1) -/

section Layouts

variable {ι G : Type*} [Fintype ι] [DecidableEq G]

/-- 4.1: the mean of the observations `y` in group `j` of the one-way layout `g`. -/
def groupMean (g : ι → G) (y : ι → ℝ) (j : G) : ℝ :=
  (∑ i with g i = j, y i) / (Finset.univ.filter fun i ↦ g i = j).card

end Layouts

/-! ## Second-order errors (copied verbatim from GaussianLinearModels, 2.1) -/

section SecondOrder

variable {F : Type*} [NormedAddCommGroup F] [InnerProductSpace ℝ F] [FiniteDimensional ℝ F]
  {Ω : Type*} [MeasurableSpace Ω]

/-- 2.1: the random vector `ε` is square integrable, has mean zero, and has covariance operator
`S`: `E ⟪u, ε⟫ = 0` and `E ⟪u, ε⟫ ⟪v, ε⟫ = ⟪u, S v⟫` for all `u`, `v`. White noise of variance
`σ²` is the case `S = σ ^ 2 • LinearMap.id`. -/
structure IsCenteredWithCovariance (ε : Ω → F) (S : F →ₗ[ℝ] F) (P : Measure Ω) : Prop where
  memLp : MemLp ε 2 P
  integral_inner : ∀ u : F, ∫ ω, ⟪u, ε ω⟫ ∂P = 0
  integral_inner_mul_inner : ∀ u v : F, ∫ ω, ⟪u, ε ω⟫ * ⟪v, ε ω⟫ ∂P = ⟪u, S v⟫

end SecondOrder

/-! ## Factor spaces (copied verbatim from TwoWayAnovaAndBalancedDesigns, 1.1) -/

section Factors

variable {ι A B : Type*} [Fintype ι]

/-- 1.1: the factor space of `f`: the vectors of `EuclideanSpace ℝ ι` of the form
`i ↦ h (f i)`, that is, constant on each level of `f`. For the constant factor
`fun _ ↦ ()` it is the line of constant vectors. -/
def factorSpace (f : ι → A) : Submodule ℝ (EuclideanSpace ℝ ι) :=
  LinearMap.range
    ((WithLp.linearEquiv 2 ℝ (ι → ℝ)).symm.toLinearMap ∘ₗ LinearMap.funLeft ℝ ℝ f)

end Factors

/-! ## Designs (copied verbatim from StronglyRegularGraphsAndDesigns, 5.1) -/

namespace Design

variable {P L : Type*} {inc : P → L → Prop} {v k ℓ : ℕ}

variable (inc) in
/-- A `2`-`(v, k, ℓ)` design for the incidence relation `inc` between points `P` and blocks
`L`: there are `v` points, every block is incident with `k` points, every two distinct points are
together incident with exactly `ℓ` blocks, and `2 ≤ k < v`, `0 < ℓ`. Repeated blocks are
allowed. -/
structure IsTwoDesign (v k ℓ : ℕ) : Prop where
  card_points : Nat.card P = v
  card_block : ∀ l, Nat.card {p // inc p l} = k
  card_pair : ∀ p q, p ≠ q → Nat.card {l // inc p l ∧ inc q l} = ℓ
  two_le : 2 ≤ k
  lt_card : k < v
  pos : 0 < ℓ

end Design

/-! ## Layer 1: the information matrix of a block design -/

section Information

variable {T B : Type*} [Fintype T] [Fintype B] [DecidableEq T] [DecidableEq B]

/-- 1.1: the information matrix `C = R - N K⁻¹ Nᵀ` of a treatment-by-block matrix `N`, with `R`
the diagonal of the treatment totals `∑ₗ N p l` and `K` the diagonal of the block totals
`∑ₚ N p l`; a block with total `0` contributes nothing. -/
def infoMatrix (N : Matrix T B ℝ) : Matrix T T ℝ :=
  Matrix.diagonal (fun p ↦ ∑ l, N p l) -
    N * Matrix.diagonal (fun l ↦ (∑ p, N p l)⁻¹) * Nᵀ

/-- 1.2: the concurrence graph of `N`: distinct treatments are adjacent when some block has a
nonzero entry for both. -/
def concurrenceGraph (N : Matrix T B ℝ) : SimpleGraph T :=
  SimpleGraph.fromRel fun p q ↦ ∃ l, N p l ≠ 0 ∧ N q l ≠ 0

variable {ι : Type*} [Fintype ι]

/-- 1.1: the count matrix of the design `(t, β)`: the number of units with treatment `p` in
block `l`. -/
def countMatrix (t : ι → T) (β : ι → B) : Matrix T B ℝ :=
  Matrix.of fun p l ↦ ((Finset.univ.filter fun u ↦ t u = p ∧ β u = l).card : ℝ)

/-- 1.1: the adjusted treatment total `Q p = ∑_{t u = p} (y u - ȳ_{β u})`: the treatment total
minus the block means of its units. -/
def adjustedTotal (t : ι → T) (β : ι → B) (y : ι → ℝ) (p : T) : ℝ :=
  ∑ u with t u = p, (y u - groupMean β y (β u))

/-- 1.1: **The information matrix is the Gram matrix of the adjusted treatment columns.** For
all `x`, `x'`, the projections of the treatment vectors `u ↦ x (t u)` and `u ↦ x' (t u)` onto the
orthogonal complement of the block space have inner product `x ⬝ᵥ C x'`, and for every observation
`y` the inner product of the projection of `y` with `u ↦ x (t u)` is `x ⬝ᵥ Q(y)`. -/
theorem inner_starProjection_orthogonal_factorSpace (t : ι → T) (β : ι → B) :
    (∀ x x' : T → ℝ,
      ⟪(factorSpace β)ᗮ.starProjection (WithLp.toLp 2 fun u ↦ x (t u)),
        (factorSpace β)ᗮ.starProjection (WithLp.toLp 2 fun u ↦ x' (t u))⟫ =
        x ⬝ᵥ (infoMatrix (countMatrix t β) *ᵥ x')) ∧
    ∀ (y : EuclideanSpace ℝ ι) (x : T → ℝ),
      ⟪(factorSpace β)ᗮ.starProjection y, WithLp.toLp 2 fun u ↦ x (t u)⟫ =
        x ⬝ᵥ adjustedTotal t β y := by
  sorry

/-- 1.2: **Rank and connectedness.** For a matrix `N` with nonnegative entries, the information
matrix is symmetric with quadratic form
`x ⬝ᵥ C x = ∑ₗ (1 / (2 kₗ)) ∑_{p,q} N p l N q l (x p - x q)²`, its rank plus the number of
connected components of the concurrence graph is the number of treatments, and, for a nonempty
set of treatments, the concurrence graph is connected exactly when the rank is `v - 1`. -/
theorem rank_infoMatrix_add_card_connectedComponent (N : Matrix T B ℝ) (hN : ∀ p l, 0 ≤ N p l) :
    (infoMatrix N).IsSymm ∧
    (∀ x : T → ℝ, x ⬝ᵥ (infoMatrix N *ᵥ x) =
      ∑ l, (2 * ∑ p, N p l)⁻¹ * ∑ p, ∑ q, N p l * N q l * (x p - x q) ^ 2) ∧
    (infoMatrix N).rank + Nat.card (concurrenceGraph N).ConnectedComponent = Fintype.card T ∧
    (Nonempty T →
      ((concurrenceGraph N).Connected ↔ (infoMatrix N).rank = Fintype.card T - 1)) := by
  sorry

/-- 1.3: **Intrablock least squares and estimability.** For every observation `y`: `τh` is the
treatment part of a least-squares fit of `u ↦ τ (t u) + γ (β u)` exactly when `C τh = Q(y)`; for
every such `τh` the treatment sum of squares adjusted for blocks is `τh ⬝ᵥ Q(y)`; and `w ⬝ᵥ τ` is
determined by the mean vector exactly when `w` is in the range of `C`. -/
theorem infoMatrix_mulVec_eq_adjustedTotal_iff (t : ι → T) (β : ι → B)
    (y : EuclideanSpace ℝ ι) :
    (∀ τh : T → ℝ,
      (∃ γh : B → ℝ, ∀ (τ : T → ℝ) (γ : B → ℝ),
        ‖y - WithLp.toLp 2 (fun u ↦ τh (t u) + γh (β u))‖ ≤
          ‖y - WithLp.toLp 2 (fun u ↦ τ (t u) + γ (β u))‖) ↔
        infoMatrix (countMatrix t β) *ᵥ τh = adjustedTotal t β y) ∧
    (∀ τh : T → ℝ, infoMatrix (countMatrix t β) *ᵥ τh = adjustedTotal t β y →
      ‖(factorSpace t ⊔ factorSpace β).starProjection y‖ ^ 2 -
        ‖(factorSpace β).starProjection y‖ ^ 2 = τh ⬝ᵥ adjustedTotal t β y) ∧
    ∀ w : T → ℝ, (∃ z, infoMatrix (countMatrix t β) *ᵥ z = w) ↔
      ∀ (τ τ' : T → ℝ) (γ γ' : B → ℝ),
        (fun u ↦ τ (t u) + γ (β u)) = (fun u ↦ τ' (t u) + γ' (β u)) → w ⬝ᵥ τ = w ⬝ᵥ τ' := by
  sorry

/-- 1.4: **The intrablock estimator is the best linear unbiased one.** For white noise `ε` of
variance `σ²` and the mean `u ↦ τ (t u) + γ (β u)`, the estimator `z ⬝ᵥ Q(Y)` has mean
`(C z) ⬝ᵥ τ` and variance `σ² z ⬝ᵥ C z`, and every `⟪b, Y⟫` with mean `(C z) ⬝ᵥ τ'` for all `τ'`,
`γ'` has variance at least `σ² z ⬝ᵥ C z`. -/
theorem integral_variance_dotProduct_adjustedTotal {Ω : Type*} [MeasurableSpace Ω]
    {P : Measure Ω} [IsProbabilityMeasure P] {ε : Ω → EuclideanSpace ℝ ι} {σ : ℝ}
    (hε : IsCenteredWithCovariance ε (σ ^ 2 • LinearMap.id) P) (t : ι → T) (β : ι → B)
    (τ : T → ℝ) (γ : B → ℝ) (z : T → ℝ) :
    ∫ ω, z ⬝ᵥ adjustedTotal t β (fun u ↦ τ (t u) + γ (β u) + ε ω u) ∂P =
        (infoMatrix (countMatrix t β) *ᵥ z) ⬝ᵥ τ ∧
    Var[fun ω ↦ z ⬝ᵥ adjustedTotal t β (fun u ↦ τ (t u) + γ (β u) + ε ω u); P] =
        σ ^ 2 * (z ⬝ᵥ (infoMatrix (countMatrix t β) *ᵥ z)) ∧
    ∀ b : EuclideanSpace ℝ ι,
      (∀ (τ' : T → ℝ) (γ' : B → ℝ),
        ⟪b, WithLp.toLp 2 fun u ↦ τ' (t u) + γ' (β u)⟫ =
          (infoMatrix (countMatrix t β) *ᵥ z) ⬝ᵥ τ') →
      σ ^ 2 * (z ⬝ᵥ (infoMatrix (countMatrix t β) *ᵥ z)) ≤
        Var[fun ω ↦ ⟪b, WithLp.toLp 2 (fun u ↦ τ (t u) + γ (β u)) + ε ω⟫; P] := by
  sorry

/-- 1.5: **The exact `F` test of treatments adjusted for blocks.** Let the concurrence graph of
the design be connected, with `v ≥ 2` treatments, `b'` blocks that occur and
`ν = n - b' - v + 1 ≥ 1`. For `Y = μ + σ Z` with `μ u = τ (t u) + γ (β u)` and `σ ≠ 0`, the ratio
of the adjusted treatment sum of squares over `v - 1` to the residual sum of squares over `ν` has
the noncentral `F` law with degrees `v - 1`, `ν` and noncentrality `τ ⬝ᵥ C τ / σ²`. -/
theorem hasLaw_noncentralF_adjustedTreatment {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {Z : Ω → EuclideanSpace ℝ ι} (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P)
    (t : ι → T) (β : ι → B) (hc : (concurrenceGraph (countMatrix t β)).Connected)
    (hv : 2 ≤ Fintype.card T)
    (hν : (Finset.univ.image β).card + Fintype.card T ≤ Fintype.card ι)
    (τ : T → ℝ) (γ : B → ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
      (fun ω ↦ (fun y : EuclideanSpace ℝ ι ↦
          (‖(factorSpace t ⊔ factorSpace β).starProjection y‖ ^ 2 -
            ‖(factorSpace β).starProjection y‖ ^ 2) / ((Fintype.card T : ℝ) - 1) /
          (‖y - (factorSpace t ⊔ factorSpace β).starProjection y‖ ^ 2 /
            ((Fintype.card ι : ℝ) - (Finset.univ.image β).card - Fintype.card T + 1)))
        (WithLp.toLp 2 fun u ↦ τ (t u) + γ (β u) + σ * Z ω u))
      (TauCeti.Probability.noncentralFMeasure ((Fintype.card T : ℝ) - 1)
        ((Fintype.card ι : ℝ) - (Finset.univ.image β).card - Fintype.card T + 1)
        (Real.toNNReal (τ ⬝ᵥ (infoMatrix (countMatrix t β) *ᵥ τ) / σ ^ 2))) P := by
  sorry

end Information

/-! ## Layer 2: balanced incomplete block designs and variance balance -/

section Balanced

variable {T B ι : Type*} [Fintype T] [Fintype B] [Fintype ι] [DecidableEq T] [DecidableEq B]

/-- 2.1: **The information matrix of a `2`-design.** Let the design `(t, β)` be binary, with at
least one block, every block of `k` units and `2 ≤ k < v`, and let `ℓ` be a natural number. Its
incidence relation is a `2`-`(v, k, ℓ)` design exactly when `C = (ℓ v / k) (I - J / v)`. -/
theorem isTwoDesign_iff_infoMatrix_eq [Nonempty B] (t : ι → T) (β : ι → B) {k ℓ : ℕ}
    (hbin : ∀ p l, (Finset.univ.filter fun u ↦ t u = p ∧ β u = l).card ≤ 1)
    (hk : ∀ l, (Finset.univ.filter fun u ↦ β u = l).card = k) (hk2 : 2 ≤ k)
    (hkv : k < Fintype.card T) :
    Design.IsTwoDesign (fun p l ↦ ∃ u, t u = p ∧ β u = l) (Fintype.card T) k ℓ ↔
      infoMatrix (countMatrix t β) = ((ℓ : ℝ) * Fintype.card T / k) •
        (1 - (Fintype.card T : ℝ)⁻¹ • Matrix.of fun _ _ ↦ (1 : ℝ)) := by
  sorry

/-- 2.2: **The exact `F` test of a balanced incomplete block design.** Let the design `(t, β)`,
with every block of `k` units, be a `2`-`(v, k, ℓ)` design with `b` blocks. For
`Y = μ + σ Z` with `μ u = τ (t u) + γ (β u)` and `σ ≠ 0`, the statistic
`((k / (ℓ v)) ∑ₚ Q_p(Y)² / (v - 1)) / (RSS / (b k - b - v + 1))` has the noncentral `F` law with
degrees `v - 1`, `b k - b - v + 1` and noncentrality `(ℓ v / k) ∑ₚ (τ p - τ̄)² / σ²`. -/
theorem hasLaw_noncentralF_twoDesign {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {Z : Ω → EuclideanSpace ℝ ι} (hZ : HasLaw Z (stdGaussian (EuclideanSpace ℝ ι)) P)
    (t : ι → T) (β : ι → B) {k ℓ : ℕ}
    (hk : ∀ l, (Finset.univ.filter fun u ↦ β u = l).card = k)
    (hD : Design.IsTwoDesign (fun p l ↦ ∃ u, t u = p ∧ β u = l) (Fintype.card T) k ℓ)
    (τ : T → ℝ) (γ : B → ℝ) {σ : ℝ} (hσ : σ ≠ 0) :
    HasLaw
      (fun ω ↦ (fun y : EuclideanSpace ℝ ι ↦
          ((k : ℝ) / (ℓ * Fintype.card T) * ∑ p, adjustedTotal t β y p ^ 2) /
              ((Fintype.card T : ℝ) - 1) /
          (‖y - (factorSpace t ⊔ factorSpace β).starProjection y‖ ^ 2 /
            ((Fintype.card B : ℝ) * k - Fintype.card B - Fintype.card T + 1)))
        (WithLp.toLp 2 fun u ↦ τ (t u) + γ (β u) + σ * Z ω u))
      (TauCeti.Probability.noncentralFMeasure ((Fintype.card T : ℝ) - 1)
        ((Fintype.card B : ℝ) * k - Fintype.card B - Fintype.card T + 1)
        (Real.toNNReal ((ℓ : ℝ) * Fintype.card T / k *
          ∑ p, (τ p - (∑ q, τ q) / Fintype.card T) ^ 2 / σ ^ 2))) P := by
  sorry

/-- 2.3: variance balance: every elementary contrast `τ p - τ q`, `p ≠ q`, has the same variance
factor `(eₚ - e_q) ⬝ᵥ z` over all solutions `z` of `C z = eₚ - e_q`. -/
def IsVarianceBalanced (C : Matrix T T ℝ) : Prop :=
  ∃ d : ℝ, ∀ (p q : T) (z : T → ℝ), p ≠ q →
    C *ᵥ z = Pi.single p 1 - Pi.single q 1 → (Pi.single p 1 - Pi.single q 1) ⬝ᵥ z = d

/-- 2.3: **Variance balance.** For a matrix `N` with nonnegative entries and a connected
concurrence graph, the following are equivalent: the design is variance balanced; `C` is a
multiple of `I - J / v`; the weighted concurrences `∑ₗ N p l N q l / kₗ`, `p ≠ q`, are all
equal. -/
theorem tfae_isVarianceBalanced (N : Matrix T B ℝ) (hN : ∀ p l, 0 ≤ N p l)
    (hc : (concurrenceGraph N).Connected) :
    List.TFAE [IsVarianceBalanced (infoMatrix N),
      ∃ c : ℝ, infoMatrix N = c • (1 - (Fintype.card T : ℝ)⁻¹ • Matrix.of fun _ _ ↦ (1 : ℝ)),
      ∃ w : ℝ, ∀ p q, p ≠ q → ∑ l, N p l * N q l / ∑ p', N p' l = w] := by
  sorry

end Balanced

/-! ## Layer 3: optimality among designs with blocks of a fixed size -/

section Optimality

variable {T B : Type*} [Fintype T] [Fintype B] [DecidableEq T] [DecidableEq B]

/-- 3.1: **The trace bound.** For a treatment-by-block matrix of natural numbers whose blocks all
have size `k ≥ 1`, `tr C ≤ b (k - 1)`, with equality exactly when the design is binary. -/
theorem trace_infoMatrix_le (N : Matrix T B ℕ) {k : ℕ} (hk : 0 < k) (hN : ∀ l, ∑ p, N p l = k) :
    (infoMatrix (N.map (↑))).trace ≤ Fintype.card B * ((k : ℝ) - 1) ∧
      ((infoMatrix (N.map (↑))).trace = Fintype.card B * ((k : ℝ) - 1) ↔ ∀ p l, N p l ≤ 1) := by
  sorry

/-- 3.2: **A-optimality.** For a design with blocks of size `k` and a connected concurrence graph,
if `C z p q = eₚ - e_q` for all `p`, `q`, then the sum of the variance factors of all elementary
contrasts is at least `2 v (v - 1)² / (b (k - 1))`, with equality exactly when
`C = (b (k - 1) / (v - 1)) (I - J / v)`. -/
theorem sum_dotProduct_contrast_ge (N : Matrix T B ℕ) {k : ℕ} (hN : ∀ l, ∑ p, N p l = k)
    (hc : (concurrenceGraph (N.map (↑) : Matrix T B ℝ)).Connected) (z : T → T → T → ℝ)
    (hz : ∀ p q, infoMatrix (N.map (↑)) *ᵥ z p q = Pi.single p 1 - Pi.single q 1) :
    2 * Fintype.card T * ((Fintype.card T : ℝ) - 1) ^ 2 / (Fintype.card B * ((k : ℝ) - 1)) ≤
        ∑ p, ∑ q, (Pi.single p 1 - Pi.single q 1) ⬝ᵥ z p q ∧
      (∑ p, ∑ q, (Pi.single p 1 - Pi.single q 1) ⬝ᵥ z p q =
          2 * Fintype.card T * ((Fintype.card T : ℝ) - 1) ^ 2 /
            (Fintype.card B * ((k : ℝ) - 1)) ↔
        infoMatrix (N.map (↑)) = (Fintype.card B * ((k : ℝ) - 1) / ((Fintype.card T : ℝ) - 1)) •
          (1 - (Fintype.card T : ℝ)⁻¹ • Matrix.of fun _ _ ↦ (1 : ℝ))) := by
  sorry

/-- 3.3: **D-optimality.** For a design with blocks of size `k ≥ 1`,
`det (C + J / v) ≤ (b (k - 1) / (v - 1)) ^ (v - 1)`, with equality exactly when
`C = (b (k - 1) / (v - 1)) (I - J / v)`. -/
theorem det_infoMatrix_add_le (N : Matrix T B ℕ) {k : ℕ} (hk : 0 < k)
    (hN : ∀ l, ∑ p, N p l = k) :
    (infoMatrix (N.map (↑)) + (Fintype.card T : ℝ)⁻¹ • Matrix.of fun _ _ ↦ (1 : ℝ)).det ≤
        (Fintype.card B * ((k : ℝ) - 1) / ((Fintype.card T : ℝ) - 1)) ^ (Fintype.card T - 1) ∧
      ((infoMatrix (N.map (↑)) + (Fintype.card T : ℝ)⁻¹ • Matrix.of fun _ _ ↦ (1 : ℝ)).det =
          (Fintype.card B * ((k : ℝ) - 1) / ((Fintype.card T : ℝ) - 1)) ^ (Fintype.card T - 1) ↔
        infoMatrix (N.map (↑)) = (Fintype.card B * ((k : ℝ) - 1) / ((Fintype.card T : ℝ) - 1)) •
          (1 - (Fintype.card T : ℝ)⁻¹ • Matrix.of fun _ _ ↦ (1 : ℝ))) := by
  sorry

/-- 3.4: **E-optimality.** For a design with `v ≥ 2` treatments and blocks of size `k ≥ 1`, every
`e` with `e ‖x‖² ≤ x ⬝ᵥ C x` for all contrasts `x` satisfies `e ≤ b (k - 1) / (v - 1)`, and
`e = b (k - 1) / (v - 1)` has this property exactly when `C = (b (k - 1) / (v - 1)) (I - J / v)`. -/
theorem le_of_forall_mul_le_dotProduct (N : Matrix T B ℕ) {k : ℕ} (hk : 0 < k)
    (hN : ∀ l, ∑ p, N p l = k) (hv : 2 ≤ Fintype.card T) :
    (∀ e : ℝ, (∀ x : T → ℝ, ∑ p, x p = 0 → e * (x ⬝ᵥ x) ≤ x ⬝ᵥ (infoMatrix (N.map (↑)) *ᵥ x)) →
        e ≤ Fintype.card B * ((k : ℝ) - 1) / ((Fintype.card T : ℝ) - 1)) ∧
      ((∀ x : T → ℝ, ∑ p, x p = 0 →
          Fintype.card B * ((k : ℝ) - 1) / ((Fintype.card T : ℝ) - 1) * (x ⬝ᵥ x) ≤
            x ⬝ᵥ (infoMatrix (N.map (↑)) *ᵥ x)) ↔
        infoMatrix (N.map (↑)) = (Fintype.card B * ((k : ℝ) - 1) / ((Fintype.card T : ℝ) - 1)) •
          (1 - (Fintype.card T : ℝ)⁻¹ • Matrix.of fun _ _ ↦ (1 : ℝ))) := by
  sorry

end Optimality

end TauCetiRoadmap.BlockDesignAnalysisAndOptimality
