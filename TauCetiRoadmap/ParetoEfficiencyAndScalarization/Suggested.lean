import Mathlib

/-!
# Pareto efficiency and scalarization: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need, all with real bodies.

A multiobjective problem is a feasible set `S : Set X` in an arbitrary type and an objective map
`f : X → ι → ℝ` with a finite index type `ι` of objectives, all to be minimized; the order on
`ι → ℝ` is the componentwise order. Weights are vectors `w : ι → ℝ` and the weighted sum is
`w ⬝ᵥ f y`.

Headline theorems stated here: existence of efficient points below any point with a compact
lower section (1.3); the equivalence of Geoffrion's and Benson's proper efficiency (1.4);
Geoffrion's weighted-sum theorems, sufficiency of positive weights (2.1), the characterization of
proper efficiency (2.2) and of weak efficiency (2.3) when the upper image is convex; the
ε-constraint characterization of efficiency (3.1); the Chebyshev characterization of weak
efficiency (3.2); Isermann's theorem for linear objectives on a polyhedron (4.1, 4.2); and the
first-order necessary conditions of Fritz John (5.1) and Kuhn–Tucker type (5.2) for local weak
efficiency under smooth constraints. Every headline of the README is stated.
-/

namespace TauCetiRoadmap.ParetoEfficiencyAndScalarization

open Set Filter Topology Pointwise Matrix

/-! ## Layer 1: efficient points -/

section Notions

variable {X ι : Type*}

/-- 1.1 Efficiency (Pareto optimality) for minimization: `x ∈ S`, and every `y ∈ S` that is at
least as good in every objective is equally good in every objective. -/
def IsEfficient (S : Set X) (f : X → ι → ℝ) (x : X) : Prop :=
  x ∈ S ∧ ∀ y ∈ S, f y ≤ f x → f y = f x

/-- 1.1 Weak efficiency: `x ∈ S`, and every `y ∈ S` is at least as bad as `x` in some
objective, so no feasible point is strictly better in all objectives. -/
def IsWeaklyEfficient (S : Set X) (f : X → ι → ℝ) (x : X) : Prop :=
  x ∈ S ∧ ∀ y ∈ S, ∃ k, f x k ≤ f y k

/-- 1.2 Geoffrion's proper efficiency: `x` is efficient, and some `M > 0` bounds every trade-off,
in that a gain in objective `i` at a feasible `y` comes with a loss in some objective `j` at
least `1/M` times as large. -/
def IsProperlyEfficient (S : Set X) (f : X → ι → ℝ) (x : X) : Prop :=
  IsEfficient S f x ∧ ∃ M : ℝ, 0 < M ∧ ∀ y ∈ S, ∀ i, f y i < f x i →
    ∃ j, f x j < f y j ∧ (f x i - f y i) / (f y j - f x j) ≤ M

/-- 1.2 The upper image `f(S) + ℝ^ι_{≥ 0}` of the problem. -/
def upperImage (S : Set X) (f : X → ι → ℝ) : Set (ι → ℝ) :=
  f '' S + Ici 0

/-- 1.2 Benson's proper efficiency: `x ∈ S`, and the closure of the set of nonnegative multiples
of points of the translated upper image `upperImage S f - {f x}` meets the nonpositive orthant
only at `0`. -/
def IsBensonProperlyEfficient (S : Set X) (f : X → ι → ℝ) (x : X) : Prop :=
  x ∈ S ∧ closure (Ici (0 : ℝ) • (upperImage S f - {f x})) ∩ Iic 0 = {0}

/-- 1.3 Existence and external stability: if the set of outcomes below `f x` is compact, some
efficient point `x̂` has `f x̂ ≤ f x`. -/
theorem exists_isEfficient_le [Fintype ι] {S : Set X} {f : X → ι → ℝ} {x : X} (hx : x ∈ S)
    (hK : IsCompact (f '' S ∩ Iic (f x))) :
    ∃ x' : X, IsEfficient S f x' ∧ f x' ≤ f x := by
  sorry

/-- 1.4 Benson's characterization: for finitely many objectives, Geoffrion's and Benson's proper
efficiency coincide, with no convexity hypothesis. -/
theorem isProperlyEfficient_iff_isBensonProperlyEfficient [Fintype ι] {S : Set X}
    {f : X → ι → ℝ} {x : X} :
    IsProperlyEfficient S f x ↔ IsBensonProperlyEfficient S f x := by
  sorry

end Notions

/-! ## Layer 2: weighted sums -/

section WeightedSums

variable {X ι : Type*} [Fintype ι]

/-- 2.1 Geoffrion's sufficiency theorem: a feasible minimizer of a weighted sum with positive
weights is properly efficient. -/
theorem isProperlyEfficient_of_isMinOn {S : Set X} {f : X → ι → ℝ} {x : X} (hx : x ∈ S)
    {w : ι → ℝ} (hw : ∀ k, 0 < w k) (hmin : IsMinOn (fun y => w ⬝ᵥ f y) S x) :
    IsProperlyEfficient S f x := by
  sorry

/-- 2.2 Geoffrion's characterization: if the upper image is convex, `x` is properly efficient
exactly when it is feasible and minimizes a weighted sum with positive weights. -/
theorem isProperlyEfficient_iff_exists_pos_isMinOn {S : Set X} {f : X → ι → ℝ} {x : X}
    (hC : Convex ℝ (upperImage S f)) :
    IsProperlyEfficient S f x ↔
      x ∈ S ∧ ∃ w : ι → ℝ, (∀ k, 0 < w k) ∧ IsMinOn (fun y => w ⬝ᵥ f y) S x := by
  sorry

/-- 2.3 Weak efficiency and nonnegative weights: if the upper image is convex, `x` is weakly
efficient exactly when it is feasible and minimizes a weighted sum with nonnegative weights that
are not all zero. -/
theorem isWeaklyEfficient_iff_exists_nonneg_isMinOn {S : Set X} {f : X → ι → ℝ} {x : X}
    (hC : Convex ℝ (upperImage S f)) :
    IsWeaklyEfficient S f x ↔
      x ∈ S ∧ ∃ w : ι → ℝ, 0 ≤ w ∧ w ≠ 0 ∧ IsMinOn (fun y => w ⬝ᵥ f y) S x := by
  sorry

end WeightedSums

/-! ## Layer 3: constraint and Chebyshev scalarizations -/

section ConstraintScalarizations

variable {X ι : Type*}

/-- 3.1 The ε-constraint characterization (Chankong–Haimes): `x` is efficient exactly when it is
feasible and some bound vector `ε` makes `x`, for every objective `l`, a feasible minimizer of
`f · l` over the points of `S` with `f y k ≤ ε k` for all `k ≠ l`. -/
theorem isEfficient_iff_exists_forall_isMinOn {S : Set X} {f : X → ι → ℝ} {x : X} :
    IsEfficient S f x ↔ x ∈ S ∧ ∃ ε : ι → ℝ, ∀ l,
      (∀ k, k ≠ l → f x k ≤ ε k) ∧
        IsMinOn (fun y => f y l) {y | y ∈ S ∧ ∀ k, k ≠ l → f y k ≤ ε k} x := by
  sorry

/-- 3.2 The weighted Chebyshev scalarization `y ↦ max_k w k * (f y k - z k)` with reference
point `z`. -/
noncomputable def chebyshevValue [Fintype ι] [Nonempty ι] (w z : ι → ℝ) (f : X → ι → ℝ)
    (y : X) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty fun k => w k * (f y k - z k)

/-- 3.2 The Chebyshev characterization: for a reference point `z` strictly below `f x` in every
objective, `x` is weakly efficient exactly when it is feasible and minimizes the weighted
Chebyshev scalarization for some positive weights. -/
theorem isWeaklyEfficient_iff_exists_pos_isMinOn_chebyshevValue [Fintype ι] [Nonempty ι]
    {S : Set X} {f : X → ι → ℝ} {x : X} {z : ι → ℝ} (hz : ∀ k, z k < f x k) :
    IsWeaklyEfficient S f x ↔
      x ∈ S ∧ ∃ w : ι → ℝ, (∀ k, 0 < w k) ∧ IsMinOn (chebyshevValue w z f) S x := by
  sorry

end ConstraintScalarizations

/-! ## Layer 4: linear problems -/

section Linear

variable {ι m n : Type*} [Fintype ι] [Fintype m] [Fintype n]

/-- 4.1 Isermann's theorem, weighted form: for linear objectives `y ↦ C y` on the polyhedron
`{y | A y ≤ b}`, a point is efficient exactly when it is feasible and minimizes a weighted sum
with positive weights. -/
theorem isEfficient_iff_exists_pos_isMinOn_of_linear (A : Matrix m n ℝ) (b : m → ℝ)
    (C : Matrix ι n ℝ) (x : n → ℝ) :
    IsEfficient {y | A *ᵥ y ≤ b} (fun y => C *ᵥ y) x ↔
      A *ᵥ x ≤ b ∧ ∃ w : ι → ℝ, (∀ k, 0 < w k) ∧
        IsMinOn (fun y => w ⬝ᵥ (C *ᵥ y)) {y | A *ᵥ y ≤ b} x := by
  sorry

/-- 4.2 Isermann's theorem: for linear objectives on a polyhedron, every efficient point is
properly efficient. -/
theorem isEfficient_iff_isProperlyEfficient_of_linear (A : Matrix m n ℝ) (b : m → ℝ)
    (C : Matrix ι n ℝ) (x : n → ℝ) :
    IsEfficient {y | A *ᵥ y ≤ b} (fun y => C *ᵥ y) x ↔
      IsProperlyEfficient {y | A *ᵥ y ≤ b} (fun y => C *ᵥ y) x := by
  sorry

end Linear

/-! ## Layer 5: first-order conditions -/

section FirstOrder

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {ι κ : Type*} [Fintype ι] [Fintype κ]

/-- 5.1 The feasible set: the points where every inequality constraint is nonpositive and every
equality constraint vanishes. (Copied verbatim from NonlinearProgrammingOptimality 1.1.) -/
def feasibleSet (g : ι → E → ℝ) (h : κ → E → ℝ) : Set E :=
  {x | (∀ i, g i x ≤ 0) ∧ ∀ j, h j x = 0}

/-- 5.1 The Mangasarian–Fromovitz constraint qualification (MFCQ) at `x`: the derivatives of
the equality constraints are linearly independent, and some direction `d` has
`g i' (x) d < 0` for every active `i` and `h j' (x) d = 0` for every `j`. (Copied verbatim from
NonlinearProgrammingOptimality 1.2.) -/
def MFCQ (g : ι → E → ℝ) (h : κ → E → ℝ) (x : E) : Prop :=
  LinearIndependent ℝ (fun j => fderiv ℝ (h j) x) ∧
    ∃ d : E, (∀ i, g i x = 0 → fderiv ℝ (g i) x d < 0) ∧ ∀ j, fderiv ℝ (h j) x d = 0

/-- 5.1 The multiobjective Fritz John theorem: at a locally weakly efficient point of the
feasible set, with differentiable objectives, differentiable active and continuous inequality
constraints and strictly differentiable equality constraints, there are multipliers `w ≥ 0`,
`μ ≥ 0` and `ν`, not all zero, with complementary slackness and
`∑ k, w k • f_k' (x) + ∑ i, μ i • g i' (x) + ∑ j, ν j • h j' (x) = 0`. -/
theorem exists_fritzJohn_of_isWeaklyEfficient {ρ : Type*} [Fintype ρ] {f : E → ρ → ℝ}
    {g : ι → E → ℝ} {h : κ → E → ℝ} {x : E}
    (hloc : ∃ N ∈ 𝓝 x, IsWeaklyEfficient (feasibleSet g h ∩ N) f x)
    (hf : ∀ k, DifferentiableAt ℝ (fun y => f y k) x)
    (hg : ∀ i, g i x = 0 → DifferentiableAt ℝ (g i) x) (hgc : ∀ i, ContinuousAt (g i) x)
    (hh : ∀ j, HasStrictFDerivAt (h j) (fderiv ℝ (h j) x) x) :
    ∃ (w : ρ → ℝ) (μ : ι → ℝ) (ν : κ → ℝ), (w, μ, ν) ≠ 0 ∧ (∀ k, 0 ≤ w k) ∧
      (∀ i, 0 ≤ μ i) ∧ (∀ i, μ i * g i x = 0) ∧
      ∑ k, w k • fderiv ℝ (fun y => f y k) x + ∑ i, μ i • fderiv ℝ (g i) x +
        ∑ j, ν j • fderiv ℝ (h j) x = 0 := by
  sorry

/-- 5.2 The multiobjective Kuhn–Tucker conditions under MFCQ: under the hypotheses of 5.1 and the
Mangasarian–Fromovitz condition at `x`, the objective multipliers can be taken nonnegative with
sum `1`. -/
theorem exists_kuhnTucker_of_isWeaklyEfficient_of_mfcq {ρ : Type*} [Fintype ρ]
    {f : E → ρ → ℝ} {g : ι → E → ℝ} {h : κ → E → ℝ} {x : E}
    (hloc : ∃ N ∈ 𝓝 x, IsWeaklyEfficient (feasibleSet g h ∩ N) f x)
    (hf : ∀ k, DifferentiableAt ℝ (fun y => f y k) x)
    (hg : ∀ i, g i x = 0 → DifferentiableAt ℝ (g i) x) (hgc : ∀ i, ContinuousAt (g i) x)
    (hh : ∀ j, HasStrictFDerivAt (h j) (fderiv ℝ (h j) x) x) (hmfcq : MFCQ g h x) :
    ∃ (w : ρ → ℝ) (μ : ι → ℝ) (ν : κ → ℝ), (∀ k, 0 ≤ w k) ∧ ∑ k, w k = 1 ∧
      (∀ i, 0 ≤ μ i) ∧ (∀ i, μ i * g i x = 0) ∧
      ∑ k, w k • fderiv ℝ (fun y => f y k) x + ∑ i, μ i • fderiv ℝ (g i) x +
        ∑ j, ν j • fderiv ℝ (h j) x = 0 := by
  sorry

end FirstOrder

end TauCetiRoadmap.ParetoEfficiencyAndScalarization
