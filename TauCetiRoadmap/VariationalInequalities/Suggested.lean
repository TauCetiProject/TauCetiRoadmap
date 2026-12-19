import Mathlib

/-!
# Variational inequalities and monotone operators: target signatures

This file is not the roadmap: the roadmap is `README.md`. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the definitions they need,
all with real bodies; every headline is statable at the pins. The headlines are Minty's lemma
(1.1), the projection iteration for strongly monotone Lipschitz operators (2.1), the
Lions–Stampacchia theorem (2.2), existence under a compact sublevel condition with
Hartman–Stampacchia as its compact case (3.1), existence for monotone hemicontinuous operators on
bounded closed convex sets of a Hilbert space (3.2), unique solvability of hemicontinuous strongly
monotone problems on closed convex sets of a Hilbert space (3.3), complementarity on cones
(4.1, 4.2) and Rosen's theorems on concave games (5.1–5.3).

`IsMonotoneSet` is copied verbatim from ConvexAnalysisAndDuality 4.4, `convexProjection` from
FirstOrderOptimization 3.1 and `IsPureNashEquilibrium` from KakutaniFixedPointAndContinuousGames
5.1. Suppliers used by the routes and not restated: FirstOrderOptimization 3.1
(`convexProjection_firmlyNonexpansive`) and KakutaniFixedPointAndContinuousGames 4.2 (`fan_kkm`)
and 5.2 (`exists_isPureNashEquilibrium`).
-/

noncomputable section

open Set Filter Topology
open scoped RealInnerProductSpace InnerProductSpace NNReal Matrix

namespace TauCetiRoadmap.VariationalInequalities

/-- Conventions: a set `Γ ⊆ E × F` is monotone for the pairing `B` when
`0 ≤ B (x₁ - x₂) (y₁ - y₂)` for any two of its points. Copied verbatim from
ConvexAnalysisAndDuality 4.4. -/
def IsMonotoneSet {E F : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F]
    (B : E →ₗ[ℝ] F →ₗ[ℝ] ℝ) (Γ : Set (E × F)) : Prop :=
  ∀ p ∈ Γ, ∀ q ∈ Γ, 0 ≤ B (p.1 - q.1) (p.2 - q.2)

section Projection

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

/-- Conventions: the projection onto a set: the unique nearest point when it exists, and `x`
otherwise. On a nonempty closed convex set it is `metricProj` of MathematicalStatisticsNonparametric
6.5, whose value where no nearest point exists is `0`. Copied verbatim from
FirstOrderOptimization 3.1. -/
def convexProjection (C : Set E) (x : E) : E := by
  classical
  exact if h : ∃! p, p ∈ C ∧ ∀ z ∈ C, ‖x - p‖ ≤ ‖x - z‖ then h.choose else x

end Projection

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- Conventions: the solution set of the variational inequality of `F` on `K` (Stampacchia's
form): the points `x ∈ K` with `⟪F x, y - x⟫ ≥ 0` for every `y ∈ K`. -/
def viSolutionSet (K : Set E) (F : E → E) : Set E :=
  {x | x ∈ K ∧ ∀ y ∈ K, 0 ≤ ⟪F x, y - x⟫}

/-- Conventions: the solution set of Minty's form of the variational inequality: the points
`x ∈ K` with `⟪F y, y - x⟫ ≥ 0` for every `y ∈ K`. -/
def mintySolutionSet (K : Set E) (F : E → E) : Set E :=
  {x | x ∈ K ∧ ∀ y ∈ K, 0 ≤ ⟪F y, y - x⟫}

/-- Conventions: `F` is hemicontinuous on `K`: for `x, y ∈ K` and every `w`, the function
`t ↦ ⟪F (x + t • (y - x)), w⟫` is continuous on `[0, 1]`. -/
def IsHemicontinuousOn (K : Set E) (F : E → E) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, ∀ w : E, ContinuousOn (fun t : ℝ => ⟪F (x + t • (y - x)), w⟫) (Icc 0 1)

/-- Conventions: `F` is strictly monotone on `K`: `⟪x - y, F x - F y⟫ > 0` for distinct
`x, y ∈ K`. -/
def IsStrictlyMonotoneOn (K : Set E) (F : E → E) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, x ≠ y → 0 < ⟪x - y, F x - F y⟫

/-- Conventions: `F` is strongly monotone on `K` with modulus `α`:
`α ‖x - y‖² ≤ ⟪x - y, F x - F y⟫` for `x, y ∈ K`. -/
def IsStronglyMonotoneOnWith (α : ℝ) (K : Set E) (F : E → E) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, α * ‖x - y‖ ^ 2 ≤ ⟪x - y, F x - F y⟫

/-! ## Layer 1: Minty's lemma and the solution set -/

/-- 1.1 **Minty's lemma.** On a convex set, for an operator with monotone graph over `K` that is
hemicontinuous on `K`, the solution set of the variational inequality equals the solution set
of Minty's form. -/
theorem viSolutionSet_eq_mintySolutionSet {K : Set E} {F : E → E} (hK : Convex ℝ K)
    (hmono : IsMonotoneSet (innerₗ E) (K.graphOn F)) (hF : IsHemicontinuousOn K F) :
    viSolutionSet K F = mintySolutionSet K F := by
  sorry

/-- 1.2 For a closed convex `K` and an operator with monotone graph over `K` that is
hemicontinuous on `K`, the solution set of the variational inequality is closed and convex. -/
theorem isClosed_viSolutionSet_and_convex {K : Set E} {F : E → E} (hK : Convex ℝ K)
    (hKc : IsClosed K) (hmono : IsMonotoneSet (innerₗ E) (K.graphOn F))
    (hF : IsHemicontinuousOn K F) :
    IsClosed (viSolutionSet K F) ∧ Convex ℝ (viSolutionSet K F) := by
  sorry

/-- 1.3 A strictly monotone operator has at most one solution of its variational inequality. -/
theorem subsingleton_viSolutionSet {K : Set E} {F : E → E}
    (hF : IsStrictlyMonotoneOn K F) : (viSolutionSet K F).Subsingleton := by
  sorry

/-- 1.3 **Lipschitz dependence on the data.** If `F` is strongly monotone on `K` with modulus
`α`, and `x₁`, `x₂` solve the variational inequalities of `F - f₁` and `F - f₂` on `K`, then
`α ‖x₁ - x₂‖ ≤ ‖f₁ - f₂‖`. -/
theorem mul_norm_sub_le_of_mem_viSolutionSet {K : Set E} {F : E → E} {α : ℝ}
    (hF : IsStronglyMonotoneOnWith α K F) {f₁ f₂ x₁ x₂ : E}
    (h₁ : x₁ ∈ viSolutionSet K (fun x => F x - f₁))
    (h₂ : x₂ ∈ viSolutionSet K (fun x => F x - f₂)) :
    α * ‖x₁ - x₂‖ ≤ ‖f₁ - f₂‖ := by
  sorry

end Operators

/-! ## Layer 2: Hilbert space theory -/

section Hilbert

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [CompleteSpace E]

/-- 2.1 **The projection iteration.** Let `K` be nonempty, closed and convex, `F` strongly
monotone on `K` with modulus `α` and `L`-Lipschitz on `K`, and `0 < γ` with `γ L² < 2α` (which
forces `α > 0`).
Let `T x = convexProjection K (x - γ F x)`. Then the solutions of the variational inequality are
exactly the fixed points of `T`; `T` is a contraction of `K` with factor
`q = √(1 - 2γα + γ²L²) < 1`; the variational inequality has exactly one solution `x⋆`; and
`‖Tⁿ x₀ - x⋆‖ ≤ qⁿ ‖x₀ - x⋆‖` for every `x₀ ∈ K`. -/
theorem projectionIteration {K : Set E} (hne : K.Nonempty) (hcl : IsClosed K)
    (hcv : Convex ℝ K) {F : E → E} {α γ : ℝ} {L : ℝ≥0}
    (hF : IsStronglyMonotoneOnWith α K F) (hL : LipschitzOnWith L F K) (hγ : 0 < γ)
    (hγL : γ * (L : ℝ) ^ 2 < 2 * α) :
    (∀ x, x ∈ viSolutionSet K F ↔ x ∈ K ∧ convexProjection K (x - γ • F x) = x) ∧
      √(1 - 2 * γ * α + γ ^ 2 * (L : ℝ) ^ 2) < 1 ∧
      (∀ x ∈ K, ∀ y ∈ K, ‖convexProjection K (x - γ • F x) - convexProjection K (y - γ • F y)‖ ≤
        √(1 - 2 * γ * α + γ ^ 2 * (L : ℝ) ^ 2) * ‖x - y‖) ∧
      (∃! x, x ∈ viSolutionSet K F) ∧
      ∀ xstar ∈ viSolutionSet K F, ∀ x₀ ∈ K, ∀ n : ℕ,
        ‖(fun x => convexProjection K (x - γ • F x))^[n] x₀ - xstar‖ ≤
          √(1 - 2 * γ * α + γ ^ 2 * (L : ℝ) ^ 2) ^ n * ‖x₀ - xstar‖ := by
  sorry

/-- 2.2 **The Lions–Stampacchia theorem.** Let `a` be a bounded bilinear form with
`α ‖u‖² ≤ a u u` for some `α > 0`, and `K` nonempty, closed and convex. For every `ℓ` there is
exactly one `u ∈ K` with `ℓ (v - u) ≤ a u (v - u)` for all `v ∈ K`, and solutions for `ℓ₁`, `ℓ₂`
satisfy `α ‖u₁ - u₂‖ ≤ ‖ℓ₁ - ℓ₂‖`. -/
theorem lionsStampacchia {K : Set E} (hne : K.Nonempty) (hcl : IsClosed K) (hcv : Convex ℝ K)
    {a : E →L[ℝ] E →L[ℝ] ℝ} {α : ℝ} (hα : 0 < α) (ha : ∀ u, α * ‖u‖ * ‖u‖ ≤ a u u) :
    (∀ ℓ : StrongDual ℝ E, ∃! u, u ∈ K ∧ ∀ v ∈ K, 0 ≤ (a u - ℓ) (v - u)) ∧
      ∀ ℓ₁ ℓ₂ : StrongDual ℝ E, ∀ u₁ ∈ K, ∀ u₂ ∈ K,
        (∀ v ∈ K, 0 ≤ (a u₁ - ℓ₁) (v - u₁)) → (∀ v ∈ K, 0 ≤ (a u₂ - ℓ₂) (v - u₂)) →
          α * ‖u₁ - u₂‖ ≤ ‖ℓ₁ - ℓ₂‖ := by
  sorry

end Hilbert

/-! ## Layer 3: existence -/

section Existence

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- 3.1 **Existence under a compact sublevel condition.** Let `K` be closed and convex and `F`
continuous on `K`. If some `x₀ ∈ K` makes `{y ∈ K | ⟪F y, y - x₀⟫ ≤ 0}` compact, the variational
inequality has a solution. For compact `K` this is the Hartman–Stampacchia theorem. -/
theorem nonempty_viSolutionSet_of_isCompact_sublevel {K : Set E} (hcl : IsClosed K)
    (hcv : Convex ℝ K) {F : E → E} (hF : ContinuousOn F K) {x₀ : E} (hx₀ : x₀ ∈ K)
    (hcpt : IsCompact {y | y ∈ K ∧ ⟪F y, y - x₀⟫ ≤ 0}) : (viSolutionSet K F).Nonempty := by
  sorry

/-- 3.2 **Existence on bounded sets.** In a Hilbert space, an operator with monotone graph over a
nonempty, bounded, closed and convex `K` that is hemicontinuous on `K` has a solution of its
variational inequality. -/
theorem nonempty_viSolutionSet_of_isBounded [CompleteSpace E] {K : Set E} (hne : K.Nonempty)
    (hcl : IsClosed K) (hcv : Convex ℝ K) (hbdd : Bornology.IsBounded K) {F : E → E}
    (hmono : IsMonotoneSet (innerₗ E) (K.graphOn F)) (hF : IsHemicontinuousOn K F) :
    (viSolutionSet K F).Nonempty := by
  sorry

/-- 3.3 In a Hilbert space, an operator that is hemicontinuous and strongly monotone with modulus
`α > 0` on a nonempty closed convex set has exactly one solution of its variational inequality. -/
theorem existsUnique_mem_viSolutionSet_of_stronglyMonotone [CompleteSpace E] {K : Set E}
    (hne : K.Nonempty) (hcl : IsClosed K) (hcv : Convex ℝ K) {F : E → E}
    (hF : IsHemicontinuousOn K F) {α : ℝ} (hα : 0 < α) (hmono : IsStronglyMonotoneOnWith α K F) :
    ∃! x, x ∈ viSolutionSet K F := by
  sorry

/-! ## Layer 4: complementarity -/

/-- 4.1 **Variational inequalities on cones are complementarity problems.** For a pointed convex
cone `K`, `x` solves the variational inequality of `F` on `K` exactly when `x ∈ K`, `F x` lies in
the dual cone (`⟪y, F x⟫ ≥ 0` for `y ∈ K`) and `⟪F x, x⟫ = 0`. -/
theorem mem_viSolutionSet_iff_complementarity (K : PointedCone ℝ E) (F : E → E) (x : E) :
    x ∈ viSolutionSet (K : Set E) F ↔ x ∈ K ∧ (∀ y ∈ K, 0 ≤ ⟪y, F x⟫) ∧ ⟪F x, x⟫ = 0 := by
  sorry

end Existence

/-- 4.2 **Linear complementarity with a positive definite matrix.** If `xᵀ M x > 0` for every
`x ≠ 0` (`M` need not be symmetric), then for every `q` there is exactly one `x` with `x ≥ 0`,
`M x + q ≥ 0` and `xᵀ (M x + q) = 0`. -/
theorem existsUnique_linearComplementarity {ι : Type*} [Fintype ι] (M : Matrix ι ι ℝ)
    (hM : ∀ x : ι → ℝ, x ≠ 0 → 0 < x ⬝ᵥ (M *ᵥ x)) (q : ι → ℝ) :
    ∃! x : ι → ℝ, 0 ≤ x ∧ 0 ≤ M *ᵥ x + q ∧ x ⬝ᵥ (M *ᵥ x + q) = 0 := by
  sorry

/-! ## Layer 5: concave games -/

section Games

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {E : ι → Type*}
  [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace ℝ (E i)]

/-- 5.1 A pure Nash equilibrium of the game with strategy sets `S i` and payoffs `u i`, which
players maximize: a profile `s` with `s i ∈ S i` for every `i` from which no player gains by a
unilateral deviation within `S i`. Copied verbatim from KakutaniFixedPointAndContinuousGames 5.1. -/
def IsPureNashEquilibrium (S : ∀ i, Set (E i)) (u : ι → (∀ i, E i) → ℝ) (s : ∀ i, E i) : Prop :=
  s ∈ Set.univ.pi S ∧ ∀ i, ∀ t ∈ S i, u i (Function.update s i t) ≤ u i s

end Games

section ConcaveGames

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {E : ι → Type*}
  [∀ i, NormedAddCommGroup (E i)] [∀ i, InnerProductSpace ℝ (E i)] [∀ i, CompleteSpace (E i)]

/-- 5.1 The pseudogradient at the profile `s`: its `i`-th component is the gradient at `s i` of
player `i`'s payoff as a function of the player's own strategy, the others fixed at `s`. -/
def pseudogradient (u : ι → (∀ i, E i) → ℝ) (s : ∀ i, E i) (i : ι) : E i :=
  gradient (fun t : E i => u i (Function.update s i t)) (s i)

/-- 5.2 **Diagonal strict concavity** with weights `r`: for distinct profiles `s, t` in the
product of the `S i`, `∑ i, r i ⟪g s i - g t i, t i - s i⟫ > 0`, where `g` is the
pseudogradient. -/
def IsDiagonallyStrictlyConcaveOn (S : ∀ i, Set (E i)) (u : ι → (∀ i, E i) → ℝ) (r : ι → ℝ) :
    Prop :=
  ∀ s ∈ Set.univ.pi S, ∀ t ∈ Set.univ.pi S, s ≠ t →
    0 < ∑ i, r i * ⟪pseudogradient u s i - pseudogradient u t i, t i - s i⟫

/-- 5.1 **Equilibria of concave games solve a variational inequality.** Let each player's
payoff be concave on `S i` (which makes `S i` convex) and differentiable at `s i` in the player's
own strategy, the others fixed at `s`, and let `r i > 0`. Then `s` is a pure Nash equilibrium
exactly when `s` lies in the product of the `S i` and `∑ i, r i ⟪g s i, t i - s i⟫ ≤ 0` for every
profile `t` in it. -/
theorem isPureNashEquilibrium_iff {S : ∀ i, Set (E i)} {u : ι → (∀ i, E i) → ℝ} {r : ι → ℝ}
    {s : ∀ i, E i} (hwpos : ∀ i, 0 < r i)
    (hcave : ∀ i, ConcaveOn ℝ (S i) fun t => u i (Function.update s i t))
    (hgrad : ∀ i, DifferentiableAt ℝ (fun t => u i (Function.update s i t)) (s i)) :
    IsPureNashEquilibrium S u s ↔
      s ∈ Set.univ.pi S ∧
        ∀ t ∈ Set.univ.pi S, ∑ i, r i * ⟪pseudogradient u s i, t i - s i⟫ ≤ 0 := by
  sorry

/-- 5.2 **Rosen's uniqueness theorem.** Let the strategy sets be nonempty and compact in
finite-dimensional spaces, the payoffs continuous on the product of the strategy sets, concave
(so the strategy sets are convex) and differentiable in the player's own strategy at every
profile of the product, and diagonally strictly concave for weights `r ≥ 0`. Then there is
exactly one pure Nash equilibrium. -/
theorem existsUnique_isPureNashEquilibrium [∀ i, FiniteDimensional ℝ (E i)]
    {S : ∀ i, Set (E i)} {u : ι → (∀ i, E i) → ℝ} {r : ι → ℝ}
    (hSne : ∀ i, (S i).Nonempty) (hScpt : ∀ i, IsCompact (S i))
    (hucont : ∀ i, ContinuousOn (u i) (Set.univ.pi S))
    (hcave : ∀ i, ∀ s ∈ Set.univ.pi S, ConcaveOn ℝ (S i) fun t => u i (Function.update s i t))
    (hgrad : ∀ i, ∀ s ∈ Set.univ.pi S,
      DifferentiableAt ℝ (fun t => u i (Function.update s i t)) (s i))
    (hwnn : ∀ i, 0 ≤ r i) (hrosen : IsDiagonallyStrictlyConcaveOn S u r) :
    ∃! s, IsPureNashEquilibrium S u s := by
  sorry

/-- 5.3 **Rosen's sufficient condition.** Let each `S i` be convex and let the pseudogradient
map have derivative `G' s` at every profile `s` of the product of the `S i`. If
`∑ i, r i ⟪G' s d i, d i⟫ < 0` for every such `s` and every `d ≠ 0`, the payoffs are diagonally
strictly concave with weights `r`. -/
theorem isDiagonallyStrictlyConcaveOn_of_hasFDerivAt {S : ∀ i, Set (E i)}
    {u : ι → (∀ i, E i) → ℝ} {r : ι → ℝ} (hconv : ∀ i, Convex ℝ (S i))
    {G' : (∀ i, E i) → (∀ i, E i) →L[ℝ] (∀ i, E i)}
    (hG : ∀ s ∈ Set.univ.pi S, HasFDerivAt (pseudogradient u) (G' s) s)
    (hneg : ∀ s ∈ Set.univ.pi S, ∀ d : ∀ i, E i, d ≠ 0 → ∑ i, r i * ⟪G' s d i, d i⟫ < 0) :
    IsDiagonallyStrictlyConcaveOn S u r := by
  sorry

end ConcaveGames

end TauCetiRoadmap.VariationalInequalities
