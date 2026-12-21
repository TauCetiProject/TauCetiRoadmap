import Mathlib
import TauCeti.RingTheory.PowerSeries.Log.Basic

/-!
# Polymer models and the cluster expansion: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file suggests forms for the
roadmap's main definitions and headline theorems against the pinned Mathlib, with `sorry`; it is
not exhaustive. Definitions are complete; `sorry` appears only as the proof of a theorem. The
API lists and Checks of the README are not restated, nor are the deletion recursion of 2.2, the
support statements of 2.3, the Mayer expansion and the exponential formula of 2.4, the API of 3.1
and the tail bound of 3.4. The logarithm of a product and the inverse identities between `logOf`
and substitution into `exp` are Tau Ceti theorems (`PowerSeries.logOf_mul`,
`PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp`) and are not restated.

A polymer model on a finite type `P` is an incompatibility graph on `P` and a positive size for
each polymer. Its partition function has one formal weight `X γ : MvPolynomial P ℚ` per polymer
and one variable, the power series variable, counting total size.
-/

open Finset PowerSeries

namespace TauCetiRoadmap.PolymerModelsAndClusterExpansion

/-! ## Layer 1: the formal logarithm -/

section Layer1

variable {A : Type*} [CommRing A] [Algebra ℚ A]

/-- 1.1 The coefficients of `log f` are finite sums. -/
theorem coeff_logOf {f : A⟦X⟧} (hf : constantCoeff f = 1) (k : ℕ) :
    coeff k (logOf f) = ∑ j ∈ Icc 1 k,
      algebraMap ℚ A ((-1) ^ (j + 1) / j) * coeff k ((f - 1) ^ j) := by
  sorry

/-- 1.2 If the coefficients of the formal logarithm of a real polynomial `p` with `p 0 = 1` are
absolutely summable, then `p 1 > 0` and `Real.log (p 1)` is their sum. -/
theorem log_eval_one_eq_tsum (p : Polynomial ℝ) (hp : p.coeff 0 = 1)
    (hs : Summable fun k => |coeff k (logOf (p : ℝ⟦X⟧))|) :
    0 < p.eval 1 ∧ Real.log (p.eval 1) = ∑' k, coeff k (logOf (p : ℝ⟦X⟧)) := by
  sorry

end Layer1

/-! ## Layer 2: polymer models and the formal cluster expansion -/

/-- 2.1 A polymer model: an incompatibility graph between distinct polymers, and a positive size
for each polymer. Every polymer is also incompatible with itself; this is built into the
definitions below, which sum over sets of polymers. -/
structure PolymerModel (P : Type*) where
  /-- Two distinct polymers are incompatible when they are adjacent. -/
  incompat : SimpleGraph P
  /-- The size of a polymer. -/
  size : P → ℕ
  size_pos : ∀ γ, 0 < size γ

namespace PolymerModel

variable {P : Type*} [Fintype P] [DecidableEq P] (M : PolymerModel P)

open Classical in
/-- 2.1 The closed neighbourhood `N[γ]`: the polymers incompatible with `γ`, and `γ` itself. -/
noncomputable def closedNbhd (γ : P) : Finset P :=
  {δ | δ = γ ∨ M.incompat.Adj γ δ}

open Classical in
/-- 2.1 The partition function of the polymers in `S`,
`Ξ_S = ∑_{I ⊆ S compatible} ∏_{γ ∈ I} z_γ λ^{|γ|}`. -/
noncomputable def partitionFunction (S : Finset P) : Polynomial (MvPolynomial P ℚ) :=
  ∑ I ∈ S.powerset with M.incompat.IsIndepSet (I : Set P),
    ∏ γ ∈ I, Polynomial.C (MvPolynomial.X γ) * Polynomial.X ^ M.size γ

/-- 2.3 The formal cluster expansion `log Ξ_S`, a power series in `λ` with polynomial
coefficients in the weights. -/
noncomputable def logPartitionFunction (S : Finset P) : PowerSeries (MvPolynomial P ℚ) :=
  logOf (M.partitionFunction S : PowerSeries (MvPolynomial P ℚ))

/-- 2.3 The sign-corrected series `F_S(z) = -log Ξ_S(-z)`. -/
noncomputable def signedLog (S : Finset P) : PowerSeries (MvPolynomial P ℚ) :=
  -PowerSeries.map
    (MvPolynomial.aeval fun γ => -MvPolynomial.X γ : MvPolynomial P ℚ →ₐ[ℚ] MvPolynomial P ℚ).toRingHom
    (M.logPartitionFunction S)

/-- 2.2 Polymer sets with no incompatibility between them have multiplicative partition
functions. -/
theorem partitionFunction_union {S T : Finset P} (hST : Disjoint S T)
    (h : ∀ γ ∈ S, ∀ δ ∈ T, ¬ M.incompat.Adj γ δ) :
    M.partitionFunction (S ∪ T) = M.partitionFunction S * M.partitionFunction T := by
  sorry

/-- 2.3 The sign property: all coefficients of `F_S` are nonnegative. -/
theorem coeff_signedLog_nonneg (S : Finset P) (k : ℕ) (α : P →₀ ℕ) :
    0 ≤ (coeff k (M.signedLog S)).coeff α := by
  sorry

/-- 2.3 `F_S` is coefficientwise monotone in `S`. -/
theorem coeff_signedLog_mono {S T : Finset P} (hST : S ⊆ T) (k : ℕ) (α : P →₀ ℕ) :
    (coeff k (M.signedLog S)).coeff α ≤
      (coeff k (M.signedLog T)).coeff α := by
  sorry

/-- 2.5 The vertices of the cluster graph of a multiset `α` of polymers: `α γ` copies of each
polymer `γ`. -/
abbrev ClusterVertex (α : P →₀ ℕ) := Σ γ : P, Fin (α γ)

/-- 2.5 The cluster graph of `α`: two distinct copies are adjacent when their polymers are equal or
incompatible. -/
def clusterGraph (α : P →₀ ℕ) : SimpleGraph (ClusterVertex α) :=
  SimpleGraph.fromRel fun p q => p.1 = q.1 ∨ M.incompat.Adj p.1 q.1

open Classical in
/-- 2.5 The Ursell function: `(∏ α_γ!)⁻¹ ∑_E (-1)^{|E|}`, the sum over the sets `E` of edges of the
cluster graph of `α` that form a connected spanning subgraph. -/
noncomputable def ursell (α : P →₀ ℕ) : ℚ :=
  (∏ γ ∈ α.support, ((α γ).factorial : ℚ))⁻¹ *
    ∑ E ∈ (M.clusterGraph α).edgeFinset.powerset.filter
        (fun E : Finset (Sym2 (ClusterVertex α)) =>
          (SimpleGraph.fromEdgeSet (E : Set (Sym2 (ClusterVertex α)))).Connected),
      (-1 : ℚ) ^ #E

/-- 2.5 **The cluster expansion.** The coefficient of `z^α λ^k` in `log Ξ` is the Ursell function
of `α` when the total size of `α` is `k`, and `0` otherwise. -/
theorem coeff_logPartitionFunction (k : ℕ) (α : P →₀ ℕ) :
    (coeff k (M.logPartitionFunction Finset.univ)).coeff α =
      if (α.sum fun γ m => m * M.size γ) = k then M.ursell α else 0 := by
  sorry

end PolymerModel

/-- 2.6 **Penrose's tree-graph inequality** in the form needed here: the alternating sum over
connected spanning subgraphs of a finite graph is bounded by its number of spanning trees. -/
theorem abs_sum_connected_le_card_trees {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] [DecidablePred fun E : Finset (Sym2 V) =>
      (SimpleGraph.fromEdgeSet (E : Set (Sym2 V))).Connected]
    [DecidablePred fun E : Finset (Sym2 V) => (SimpleGraph.fromEdgeSet (E : Set (Sym2 V))).IsTree] :
    |∑ E ∈ G.edgeFinset.powerset.filter
        (fun E : Finset (Sym2 V) => (SimpleGraph.fromEdgeSet (E : Set (Sym2 V))).Connected),
        (-1 : ℤ) ^ #E| ≤
      #(G.edgeFinset.powerset.filter
        (fun E : Finset (Sym2 V) => (SimpleGraph.fromEdgeSet (E : Set (Sym2 V))).IsTree)) := by
  sorry

namespace PolymerModel

variable {P : Type*} [Fintype P] [DecidableEq P] (M : PolymerModel P)

/-! ## Layer 3: convergence -/

/-- 3.1 The total weight `V_u(f) = ∑_k f_k(u)` of a series at nonnegative weights `u`. -/
noncomputable def totalWeight (u : P → ℝ) (f : PowerSeries (MvPolynomial P ℚ)) : ENNReal :=
  ∑' k, ENNReal.ofReal (MvPolynomial.aeval u (coeff k f))

/-- 3.2 **The Kotecký–Preiss criterion.** If `∑_{δ ∈ N[γ]} u_δ e^{a_δ} ≤ a_γ` for every polymer
`γ`, then the clusters incompatible with `γ` have total weight at most `a_γ`. No hypothesis
`0 ≤ a` is needed: it follows from `hu` and `hKP`. -/
theorem totalWeight_signedLog_sub_le (u a : P → ℝ) (hu : ∀ γ, 0 ≤ u γ)
    (hKP : ∀ γ, ∑ δ ∈ M.closedNbhd γ, u δ * Real.exp (a δ) ≤ a γ) (γ : P) :
    totalWeight u (M.signedLog Finset.univ - M.signedLog (Finset.univ \ M.closedNbhd γ)) ≤
      ENNReal.ofReal (a γ) := by
  sorry

/-- 3.3 The value of the partition function at real weights `w` and `λ = 1`. -/
noncomputable def partitionFunctionAt (w : P → ℝ) : ℝ :=
  ((M.partitionFunction Finset.univ).map (MvPolynomial.aeval w).toRingHom).eval 1

/-- 3.3 The cluster terms `T_k(w)`. -/
noncomputable def clusterTerm (w : P → ℝ) (k : ℕ) : ℝ :=
  MvPolynomial.aeval w (coeff k (M.logPartitionFunction Finset.univ))

/-- 3.3 If the sign-corrected series has finite total weight at `|w|`, the partition function at
`w` is positive and its logarithm is the absolutely convergent sum of the cluster terms. -/
theorem log_partitionFunctionAt_eq_tsum (w : P → ℝ)
    (hw : totalWeight (fun γ => |w γ|) (M.signedLog Finset.univ) ≠ ⊤) :
    0 < M.partitionFunctionAt w ∧ Summable (fun k => |M.clusterTerm w k|) ∧
      Real.log (M.partitionFunctionAt w) = ∑' k, M.clusterTerm w k := by
  sorry

end PolymerModel

/-! ## Layer 4: the independence polynomial of a graph of bounded degree -/

open Classical in
/-- 4.1 The multivariate independence polynomial of a finite graph, at real weights. -/
noncomputable def independencePolynomial {V : Type*} [Fintype V] (G : SimpleGraph V)
    (w : V → ℝ) : ℝ :=
  ∑ I : Finset V with G.IsIndepSet (I : Set V), ∏ v ∈ I, w v

/-- 4.2 If every vertex has degree at most `Δ` and `|w v| ≤ 1/(e(Δ+1))`, the independence polynomial
is positive and its logarithm is at most the number of vertices in absolute value. -/
theorem independencePolynomial_pos {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] {Δ : ℕ} (hΔ : ∀ v, G.degree v ≤ Δ) (w : V → ℝ)
    (hw : ∀ v, |w v| ≤ 1 / (Real.exp 1 * (Δ + 1))) :
    0 < independencePolynomial G w ∧
      |Real.log (independencePolynomial G w)| ≤ Fintype.card V := by
  sorry

end TauCetiRoadmap.PolymerModelsAndClusterExpansion
