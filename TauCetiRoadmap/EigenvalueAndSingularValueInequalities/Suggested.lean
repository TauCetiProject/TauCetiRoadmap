module

public import Mathlib
public import TauCeti.Algebra.BigOperators.Finset.PartialSum
public import TauCeti.Analysis.Convex.Majorization
public import TauCeti.Analysis.Convex.LogMajorization
public import TauCeti.Analysis.Convex.PermutationOrbit
public import TauCeti.Analysis.InnerProductSpace.CourantFischer.Basic
public import TauCeti.Analysis.InnerProductSpace.KyFan
public import TauCeti.Analysis.InnerProductSpace.SchurHorn
public import TauCeti.Analysis.InnerProductSpace.FanDominance
public import TauCeti.Analysis.InnerProductSpace.UnitarilyInvariantSeminorm.Gauge
public import TauCeti.Analysis.InnerProductSpace.HoffmanWielandt.Basic
public import TauCeti.Analysis.InnerProductSpace.Positive.SquareRoot
public import TauCeti.Analysis.OperatorIdeal.ApproximationNumber.EckartYoung
public import TauCeti.Combinatorics.SimpleGraph.Chordal.Basic
public import TauCeti.LinearAlgebra.Charpoly.EigenvalueModuli

/-!
# Eigenvalue and singular value inequalities: target signatures

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and Tau Ceti and each with `sorry`, the
headlines of the README that carry a Lean name, each with every conclusion the README attaches
to it, together with the definitions their statements need. The README's other targets (forms
of a headline, lemmas on its route and corollaries) are stated there in prose with their locators
or proof routes, and are not stated here.

The conventions of the README are used throughout. `E` and `F` are finite-dimensional inner
product spaces over `𝕜` (`ℝ` or `ℂ`), and `n = finrank 𝕜 E` is carried by a hypothesis
`hn : finrank 𝕜 E = n`. The eigenvalues `hT.eigenvalues hn : Fin n → ℝ` of a symmetric `T` are
Mathlib's, in decreasing order; the singular values `A.singularValues : ℕ →₀ ℝ` are Mathlib's,
decreasing and zero-padded. Complex eigenvalues of an arbitrary endomorphism are the roots of
`LinearMap.charpoly`, with multiplicity. The unitarily invariant seminorms, Ky Fan sums, weak
majorization and prefix sums are Tau Ceti's. The implementation namespace of the README is
`TauCeti`; the prototypes live in this roadmap's namespace.

Results consumed from other roadmaps are not restated: Lidskii's inequality, Lidskii's theorem
for singular values and Mirsky's theorem (SpectralSteepestDescent, Section 2.1), and Dirac's
theorem and perfect elimination orderings for chordal graphs (PerfectAndChordalGraphs,
Sections 1.3 and 1.4). Chordality is Tau Ceti's `SimpleGraph.IsChordal`, which has the definition
of PerfectAndChordalGraphs, Section 1.1. The submultiplicativity of exterior powers in the README's
2.4 is one line from `exteriorPower.map_comp` and is not stated.

The pinned Tau Ceti has the definitions `TauCeti.IsWeaklyLogMajorizedBy` and
`LinearMap.eigenvalueModuli` used below, and proves twenty headlines of the README and its check
on nilpotent operators; the README names each realising declaration at the end of the item it
realises. None of them is stated below.
-/

@[expose] public section

noncomputable section

open Module Finset Filter Topology Matrix
open scoped InnerProductSpace ComplexOrder

namespace TauCetiRoadmap.EigenvalueAndSingularValueInequalities

attribute [local instance] Classical.propDecidable

section RCLike

variable {𝕜 E F G : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
  [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] [FiniteDimensional 𝕜 G]

/-! ## Layer 3: Wielandt's minimax principle and Lidskii's theorem -/

/-- **Lidskii's theorem.** `λ(T + S) - λ(T)` lies in the convex hull of the permutations of
`λ(S)`, that is, it is majorized by `λ(S)`. -/
theorem eigenvalues_add_sub_mem_convexHull {T S : E →ₗ[𝕜] E} (hT : T.IsSymmetric)
    (hS : S.IsSymmetric) {n : ℕ} (hn : finrank 𝕜 E = n) :
    (fun j ↦ (hT.add hS).eigenvalues hn j - hT.eigenvalues hn j) ∈
      convexHull ℝ (Set.range fun σ : Equiv.Perm (Fin n) ↦ hS.eigenvalues hn ∘ σ) := sorry

/-- **Lidskii–Mirsky in unitarily invariant seminorms.** For every unitarily invariant seminorm
`N`, `N(diag(λ↓(T) - λ↓(S))) ≤ N(T - S) ≤ N(diag(λ↓(T) - λ↑(S)))`, the diagonal values being the
symmetric gauge of `N`. -/
theorem gauge_eigenvalues_sub_le {T S : E →ₗ[𝕜] E} (hT : T.IsSymmetric) (hS : S.IsSymmetric)
    {n : ℕ} (hn : finrank 𝕜 E = n) (N : TauCeti.UnitarilyInvariantSeminorm 𝕜 E E) :
    let e : Fin (min (finrank 𝕜 E) (finrank 𝕜 E)) ≃ Fin n := finCongr (by simp [hn])
    N.gauge (fun i ↦ hT.eigenvalues hn (e i) - hS.eigenvalues hn (e i)) ≤ N (T - S) ∧
      N (T - S) ≤ N.gauge (fun i ↦ hT.eigenvalues hn (e i) - hS.eigenvalues hn (e i).rev) :=
  sorry

/-- **Converse of Cauchy interlacing.** If the eigenvalues `α` of a symmetric `T` on a space of
dimension `n + 1` interlace a decreasing `β : Fin n → ℝ`, then `β` is the eigenvalue list of the
compression of `T` to some hyperplane. -/
theorem exists_hyperplane_eigenvalues_compression_eq {T : E →ₗ[𝕜] E} (hT : T.IsSymmetric)
    {n : ℕ} (hn : finrank 𝕜 E = n + 1) {β : Fin n → ℝ}
    (hβ : ∀ i : Fin n, hT.eigenvalues hn i.succ ≤ β i ∧ β i ≤ hT.eigenvalues hn i.castSucc) :
    ∃ (V : Submodule 𝕜 E) (hV : finrank 𝕜 V = n)
      (hC : (LinearMap.adjoint V.subtype ∘ₗ T ∘ₗ V.subtype).IsSymmetric),
      hC.eigenvalues hV = β := sorry

end RCLike

/-! ## Layer 5: products and multiplicative majorization -/

section Products

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

/-- **Yamamoto's theorem.** `sᵢ(Tᵐ)^(1/m)` tends to the `i`-th eigenvalue modulus of `T`. -/
theorem tendsto_singularValues_pow_rpow (T : E →ₗ[ℂ] E) (i : ℕ) :
    Tendsto (fun m : ℕ ↦ (T ^ m).singularValues i ^ (1 / (m : ℝ))) atTop
      (𝓝 (T.eigenvalueModuli i)) := sorry

/-- **Lidskii's theorem for products of positive operators.** The eigenvalues of `A B` are
nonnegative reals, and their decreasing list is log-majorized by `λ(A) λ(B)`: weakly for every
`k`, with equality of the full products. -/
theorem eigenvalueModuli_comp_le_of_isPositive {A B : E →ₗ[ℂ] E} (hA : A.IsPositive)
    (hB : B.IsPositive) {n : ℕ} (hn : finrank ℂ E = n) :
    (∀ z ∈ (A ∘ₗ B).charpoly.roots, z.im = 0 ∧ 0 ≤ z.re) ∧
      (∀ k, ∏ i ∈ range k, (A ∘ₗ B).eigenvalueModuli i ≤
        ∏ i : Fin n with i.val < k,
          hA.isSymmetric.eigenvalues hn i * hB.isSymmetric.eigenvalues hn i) ∧
      ∏ i ∈ range n, (A ∘ₗ B).eigenvalueModuli i =
        ∏ i, hA.isSymmetric.eigenvalues hn i * hB.isSymmetric.eigenvalues hn i := sorry

end Products

section ProductsRCLike

variable {𝕜 E F G : Type*} [RCLike 𝕜]
  [NormedAddCommGroup E] [InnerProductSpace 𝕜 E] [FiniteDimensional 𝕜 E]
  [NormedAddCommGroup F] [InnerProductSpace 𝕜 F] [FiniteDimensional 𝕜 F]
  [NormedAddCommGroup G] [InnerProductSpace 𝕜 G] [FiniteDimensional 𝕜 G]

/-- **Gelfand–Naimark.** For indices `i 0 < ⋯ < i (k-1)`,
`∏ⱼ s_{i j}(A B) ≤ ∏ⱼ s_{i j}(B) · ∏_{j < k} sⱼ(A)`. -/
theorem prod_singularValues_comp_le_of_strictMono (A B : E →ₗ[𝕜] E) {k : ℕ} {i : Fin k → ℕ}
    (hi : StrictMono i) :
    ∏ j, (A ∘ₗ B).singularValues (i j) ≤
      (∏ j, B.singularValues (i j)) * ∏ j ∈ range k, A.singularValues j := sorry

end ProductsRCLike

/-- **Horn's converse of Weyl's theorem.** Decreasing nonnegative `σ` and complex `λ` with
decreasing moduli satisfying Weyl's product inequalities, with equality of the full products,
are the singular values and the diagonal of an upper triangular complex matrix. -/
theorem exists_upperTriangular_singularValues_eq {n : ℕ} {σ : Fin n → ℝ} {μ : Fin n → ℂ}
    (hσ : Antitone σ) (hσ0 : 0 ≤ σ) (hμ : Antitone fun i ↦ ‖μ i‖)
    (hle : ∀ k, ∏ i : Fin n with i.val < k, ‖μ i‖ ≤ ∏ i : Fin n with i.val < k, σ i)
    (heq : ∏ i, ‖μ i‖ = ∏ i, σ i) :
    ∃ M : Matrix (Fin n) (Fin n) ℂ, M.BlockTriangular id ∧ (∀ i, M i i = μ i) ∧
      ∀ i : Fin n, (Matrix.toEuclideanLin M).singularValues i = σ i := sorry

/-! ## Layer 6: Hadamard products -/

/-- **Singular values of a Hadamard product.**
`∑_{i < k} sᵢ(A ∘ B) ≤ ∑_{i < k} sᵢ(A) sᵢ(B)` for rectangular complex matrices. -/
theorem sum_singularValues_hadamard_le {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m]
    [DecidableEq n] (A B : Matrix m n ℂ) (k : ℕ) :
    ∑ i ∈ range k, (Matrix.toEuclideanLin (A ⊙ B)).singularValues i ≤
      ∑ i ∈ range k, (Matrix.toEuclideanLin A).singularValues i *
        (Matrix.toEuclideanLin B).singularValues i := sorry

/-! ## Layer 7: positive definite completions -/

section Completions

variable {V : Type*}

variable [Fintype V] [DecidableEq V]

/-- A partial matrix with pattern `G` is **partially positive definite** when every principal
submatrix on a clique of `G` (singletons included) is positive definite. Entries off the pattern
are ignored. -/
def IsPartiallyPosDef {𝕜 : Type*} [RCLike 𝕜] (G : SimpleGraph V) (A : Matrix V V 𝕜) : Prop :=
  ∀ s : Finset V, G.IsClique (s : Set V) →
    (A.submatrix (Subtype.val : s → V) Subtype.val).PosDef

/-- `B` **completes** the partial matrix `A` with pattern `G`: they agree on the diagonal and on
the edges of `G`. -/
def IsPatternCompletion {𝕜 : Type*} (G : SimpleGraph V) (A B : Matrix V V 𝕜) : Prop :=
  ∀ i j, (i = j ∨ G.Adj i j) → B i j = A i j

/-- **Grone–Johnson–Sá–Wolkowicz.** Every partially positive definite matrix with pattern `G`
has a positive definite completion exactly when `G` is chordal. -/
theorem isChordal_iff_forall_exists_posDef_completion {𝕜 : Type*} [RCLike 𝕜]
    (G : SimpleGraph V) :
    G.IsChordal ↔ ∀ A : Matrix V V 𝕜, IsPartiallyPosDef G A →
      ∃ B, B.PosDef ∧ IsPatternCompletion G A B := sorry

/-- **Maximum-determinant completion.** If a partial matrix with pattern `G` has a positive
definite completion, it has one, `F`, of strictly largest determinant, and `F` is the only
positive definite completion whose inverse vanishes at every position off the pattern. -/
theorem exists_posDef_completion_isGreatest_det {𝕜 : Type*} [RCLike 𝕜] {G : SimpleGraph V}
    {A : Matrix V V 𝕜} (h : ∃ B, B.PosDef ∧ IsPatternCompletion G A B) :
    ∃ F, F.PosDef ∧ IsPatternCompletion G A F ∧
      (∀ B, B.PosDef → IsPatternCompletion G A B → B ≠ F →
        RCLike.re B.det < RCLike.re F.det) ∧
      ∀ B, B.PosDef → IsPatternCompletion G A B →
        ((∀ i j, i ≠ j → ¬ G.Adj i j → B⁻¹ i j = 0) ↔ B = F) := sorry

end Completions

/-! ## Sanity checks of the definitions -/

/-- Sanity check of the definition: `(1, 1/2)` is not weakly log-majorized by `(5/4, 1/4)`, since
`1/2 > 5/16` at `k = 2`, although `(1, 1/2)` is weakly majorized by `(5/4, 1/4)`. -/
theorem not_isWeaklyLogMajorizedBy_example :
    ¬ TauCeti.IsWeaklyLogMajorizedBy ![1, 1/2] ![5/4, 1/4] := sorry

/-- Sanity check of the definition: the eigenvalue moduli are sorted by modulus, not by real
part: for `diag(1, -2)` on `ℂ²` they are `2, 1`. -/
theorem eigenvalueModuli_diag_one_neg_two :
    (Matrix.toEuclideanLin (Matrix.diagonal ![(1 : ℂ), -2])).eigenvalueModuli 0 = 2 ∧
      (Matrix.toEuclideanLin (Matrix.diagonal ![(1 : ℂ), -2])).eigenvalueModuli 1 = 1 := sorry

/-- Sanity check of the definition: a partially positive definite matrix on the four-cycle with
no positive definite completion: diagonal `1`, the value `9/10` on three edges and `-9/10` on the
fourth. Negative control for the necessity half of the completion theorem. -/
theorem not_exists_posDef_completion_cycle :
    let A : Matrix (Fin 4) (Fin 4) ℝ :=
      !![1, 9/10, 0, -9/10; 9/10, 1, 9/10, 0; 0, 9/10, 1, 9/10; -9/10, 0, 9/10, 1]
    IsPartiallyPosDef (SimpleGraph.cycleGraph 4) A ∧
      ¬ ∃ B, B.PosDef ∧ IsPatternCompletion (SimpleGraph.cycleGraph 4) A B := sorry

/-! The library declarations that the statements above and the README consume. -/

#check @LinearMap.IsSymmetric.eigenvalues
#check @LinearMap.IsSymmetric.eigenvalues_antitone
#check @LinearMap.singularValues
#check @LinearMap.charpoly
#check @Module.End.iSup_maxGenEigenspace_eq_top
#check @doublyStochastic_eq_convexHull_permMatrix
#check @Matrix.PosSemidef.hadamard
#check @exteriorPower.map
#check @OrthonormalBasis.exteriorPower
#check @Matrix.PosDef
#check @SimpleGraph.IsClique
#check @spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius
#check @exteriorPower.map_comp
#check @LinearMap.normDet_eq_norm_det
#check @LinearMap.normDet_eq_prod_singularValues
#check @exteriorPower.inner_ιMulti_ιMulti
#check @Matrix.toEuclideanLin
#check @SimpleGraph.cycleGraph
#check @SimpleGraph.IsIndContained
#check @Matrix.BlockTriangular
#check @LinearMap.IsPositive
#check @IsStarNormal
#check @TauCeti.prefixSum
#check @TauCeti.IsWeaklyMajorizedBy
#check @TauCeti.mem_convexHull_range_comp_perm_iff
#check @LinearMap.IsSymmetric.eigenvalues_eq_iSup_iInf_re_inner
#check @LinearMap.IsSymmetric.eigenvalues_add_le
#check @LinearMap.IsSymmetric.eigenvalue_mono
#check @LinearMap.IsSymmetric.le_eigenvalues_add
#check @LinearMap.IsSymmetric.sum_re_inner_apply_self_le_sum_eigenvalues
#check @LinearMap.kyFanSum
#check @LinearMap.kyFanSum_add_le
#check @LinearMap.kyFanSum_adjoint
#check @LinearMap.singularValues_comp_le
#check @LinearMap.operatorAbs
#check @LinearMap.IsSymmetric.range_re_inner_apply_self_eq_convexHull_eigenvalues_comp_perm
#check @LinearMap.IsSymmetric.sum_sq_eigenvalues_sub_le_sum_sq_norm_apply
#check @LinearMap.abs_singularValues_sub_singularValues_le
#check @TauCeti.UnitarilyInvariantSeminorm
#check @TauCeti.UnitarilyInvariantSeminorm.gauge
#check @TauCeti.UnitarilyInvariantSeminorm.map_eq_gauge_singularValues
#check @TauCeti.UnitarilyInvariantSeminorm.map_le_of_kyFanSum_le

end TauCetiRoadmap.EigenvalueAndSingularValueInequalities
