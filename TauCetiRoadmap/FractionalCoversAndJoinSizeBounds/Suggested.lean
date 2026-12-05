import Mathlib

/-!
# Fractional covers and join size bounds: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need; every definition has a real body.

A hypergraph is a family `F : E → Finset V` of finite sets of vertices indexed by a finite type
`E` of edges; repeated edges are allowed. A relation on the edge `e` is a finite set
`R e : Finset ((a : F e) → A a)` of tuples on the vertices of `F e`, where `A a` is the domain of
the vertex `a`, and the natural join `naturalJoin F R` is the set of total tuples whose
restriction to every `F e` lies in `R e`. Fractional covers are `IsFractionalCover`, copied
verbatim from ApproximationGuarantees §1.1; together with the standing hypothesis that every
vertex lies in some edge they are the fractional edge covers. The entropy `labelEntropy` of a
label into a finite type and the joint label `subLabel` are copied verbatim from
EntropyAndSourceCoding §1.1, whose submodularity inequality
`labelEntropy_subLabel_union_add_inter_le` the routes of Layer 1 use. A roadmap's Lean file does
not import another roadmap.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Finset

namespace TauCetiRoadmap.FractionalCoversAndJoinSizeBounds

section SetCover

variable {ι α : Type*}

/-- 1.1 A fractional cover of the set system `S`: nonnegative multipliers `x` on the sets such
that, for every element `e` of a set of the system, the multipliers of the sets containing `e`
sum to at least `1`. Copied verbatim from ApproximationGuarantees §1.1. -/
def IsFractionalCover [Fintype ι] [DecidableEq α] (S : ι → Finset α) (x : ι → ℝ) : Prop :=
  (∀ j, 0 ≤ x j) ∧ ∀ j, ∀ e ∈ S j, 1 ≤ ∑ i with e ∈ S i, x i

end SetCover

/-! ## Layer 1: fractional Shearer inequalities for entropy -/

section Entropy

variable {Ω : Type*} [MeasurableSpace Ω]

/-- 1.1 The entropy, in nats, of a label `X : Ω → A` into a finite type:
`∑ a, negMulLog (μ (X = a))`, the prose definition of ProbabilisticAndMetricNumberTheory §5.1a.
Copied verbatim from EntropyAndSourceCoding §1.1. -/
def labelEntropy {A : Type*} [Fintype A] (μ : Measure Ω) (X : Ω → A) : ℝ :=
  ∑ a, Real.negMulLog (μ.real (X ⁻¹' {a}))

/-- 1.1 The joint label `X_S = (X i)_{i ∈ S}` of the members of a family of labels indexed by a
finite set `S`. Copied verbatim from EntropyAndSourceCoding §1.1. -/
def subLabel {ι : Type*} {A : ι → Type*} (X : (i : ι) → Ω → A i) (S : Finset ι) :
    Ω → ((i : S) → A i) :=
  fun ω i => X i ω

/-- 1.1 The fractional Shearer inequality: if `x` is a fractional cover of the sets `F e` and
every index lies in some `F e`, then `H(X) ≤ ∑ e, x e · H(X_(F e))`. -/
theorem labelEntropy_le_sum_mul_labelEntropy_subLabel {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : ι → Type*} [∀ i, Fintype (A i)] [∀ i, MeasurableSpace (A i)]
    [∀ i, MeasurableSingletonClass (A i)] (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : (i : ι) → Ω → A i} (hX : ∀ i, Measurable (X i)) {E : Type*} [Fintype E]
    (F : E → Finset ι) (hcov : ∀ i, ∃ e, i ∈ F e) {x : E → ℝ} (hx : IsFractionalCover F x) :
    labelEntropy μ (subLabel X univ) ≤ ∑ e, x e * labelEntropy μ (subLabel X (F e)) := by
  sorry

/-- 1.2 The packing lower bound of Madiman and Tetali: if `β ≥ 0` and the weights `β e` of the
sets `F e` containing any index sum to at most `1`, then
`∑ e, β e · (H(X) - H(X_(univ \ F e))) ≤ H(X)`. -/
theorem sum_mul_sub_labelEntropy_compl_le_labelEntropy {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : ι → Type*} [∀ i, Fintype (A i)] [∀ i, MeasurableSpace (A i)]
    [∀ i, MeasurableSingletonClass (A i)] (μ : Measure Ω) [IsProbabilityMeasure μ]
    {X : (i : ι) → Ω → A i} (hX : ∀ i, Measurable (X i)) {E : Type*} [Fintype E]
    (F : E → Finset ι) {β : E → ℝ} (hβ₀ : ∀ e, 0 ≤ β e)
    (hβ : ∀ i, ∑ e with i ∈ F e, β e ≤ 1) :
    ∑ e, β e * (labelEntropy μ (subLabel X univ) - labelEntropy μ (subLabel X (univ \ F e))) ≤
      labelEntropy μ (subLabel X univ) := by
  sorry

end Entropy

/-! ## Layer 2: the weighted join bound -/

/-- 2.1 The natural join of the relations `R e` on the edges `F e`: the total tuples whose
restriction to every edge `F e` lies in `R e`. -/
def naturalJoin {V E : Type*} {A : V → Type*} (F : E → Finset V)
    (R : (e : E) → Finset ((a : F e) → A a)) : Set ((a : V) → A a) :=
  {t | ∀ e, (F e).restrict t ∈ R e}

/-- 2.1 Friedgut's inequality, in the form of a weighted join bound: for a fractional cover `x`
of a hypergraph whose edges cover every vertex and nonnegative weights `w e` on the tuples of
the edges, `∑_{t ∈ join} ∏ e, w e (t|F e) ^ x e ≤ ∏ e, (∑_{s ∈ R e} w e s) ^ x e`. -/
theorem finsum_mem_naturalJoin_prod_rpow_le {V E : Type*} [Fintype E] [DecidableEq V]
    {A : V → Type*} (F : E → Finset V) (hcov : ∀ a, ∃ e, a ∈ F e) {x : E → ℝ}
    (hx : IsFractionalCover F x) (R : (e : E) → Finset ((a : F e) → A a))
    (w : (e : E) → ((a : F e) → A a) → ℝ) (hw : ∀ e s, 0 ≤ w e s) :
    ∑ᶠ t ∈ naturalJoin F R, ∏ e, w e ((F e).restrict t) ^ x e ≤
      ∏ e, (∑ s ∈ R e, w e s) ^ x e := by
  sorry

/-- 2.2 The bound of Atserias, Grohe and Marx: for a fractional cover `x` of a hypergraph whose
edges cover every vertex, the natural join of finite relations has at most
`∏ e, |R e| ^ x e` tuples. -/
theorem ncard_naturalJoin_le_prod_rpow {V E : Type*} [Fintype E] [DecidableEq V]
    {A : V → Type*} (F : E → Finset V) (hcov : ∀ a, ∃ e, a ∈ F e) {x : E → ℝ}
    (hx : IsFractionalCover F x) (R : (e : E) → Finset ((a : F e) → A a)) :
    ((naturalJoin F R).ncard : ℝ) ≤ ∏ e, (#(R e) : ℝ) ^ x e := by
  sorry

/-- 2.3 The covers are exactly the exponents of valid join bounds: for `x ≥ 0` on a hypergraph
whose edges cover every vertex, and domains with at least two elements,
`|join| ≤ ∏ e, |R e| ^ x e` holds for all relations exactly when `x` is a fractional cover. -/
theorem forall_ncard_naturalJoin_le_iff_isFractionalCover {V E : Type*} [Fintype E]
    [DecidableEq V] {A : V → Type*} [∀ a, Nontrivial (A a)] (F : E → Finset V)
    (hcov : ∀ a, ∃ e, a ∈ F e) {x : E → ℝ} (hx₀ : ∀ e, 0 ≤ x e) :
    (∀ R : (e : E) → Finset ((a : F e) → A a),
        ((naturalJoin F R).ncard : ℝ) ≤ ∏ e, (#(R e) : ℝ) ^ x e) ↔
      IsFractionalCover F x := by
  sorry

/-! ## Layer 3: tightness of the join bound -/

/-- 3.1 Product instances: if `y ≥ 0` on the vertices satisfies `exp (∑_{a ∈ F e} y a) ≤ N e`
for every edge, some relations with values in `ℕ` have `|R e| ≤ N e` for every `e` and a join
of size at least `2 ^ (-|V|) · exp (∑ a, y a)`. -/
theorem exists_ncard_naturalJoin_ge {V E : Type*} [Fintype V] [Fintype E] [DecidableEq V]
    (F : E → Finset V) (hcov : ∀ a, ∃ e, a ∈ F e) (N : E → ℕ) {y : V → ℝ} (hy₀ : ∀ a, 0 ≤ y a)
    (hy : ∀ e, Real.exp (∑ a ∈ F e, y a) ≤ N e) :
    ∃ R : (e : E) → Finset ((a : F e) → ℕ), (∀ e, #(R e) ≤ N e) ∧
      Real.exp (∑ a, y a) ≤
        2 ^ Fintype.card V * (naturalJoin (A := fun _ => ℕ) F R).ncard := by
  sorry

/-- 3.2 The worst-case join size: for sizes `N e ≥ 1` there is a fractional cover `x` that
minimizes `∏ e, N e ^ x e` among fractional covers, such that every instance with values in
`ℕ` and `|R e| ≤ N e` has a join of size at most `∏ e, N e ^ x e`, and some such instance has a
join of size at least `2 ^ (-|V|) · ∏ e, N e ^ x e`. -/
theorem exists_isFractionalCover_isLeast_join_bound {V E : Type*} [Fintype V] [Fintype E]
    [DecidableEq V] (F : E → Finset V) (hcov : ∀ a, ∃ e, a ∈ F e) (N : E → ℕ)
    (hN : ∀ e, 1 ≤ N e) :
    ∃ x : E → ℝ, IsFractionalCover F x ∧
      (∀ x' : E → ℝ, IsFractionalCover F x' →
        ∏ e, (N e : ℝ) ^ x e ≤ ∏ e, (N e : ℝ) ^ x' e) ∧
      (∀ R : (e : E) → Finset ((a : F e) → ℕ), (∀ e, #(R e) ≤ N e) →
        ((naturalJoin (A := fun _ => ℕ) F R).ncard : ℝ) ≤ ∏ e, (N e : ℝ) ^ x e) ∧
      ∃ R : (e : E) → Finset ((a : F e) → ℕ), (∀ e, #(R e) ≤ N e) ∧
        ∏ e, (N e : ℝ) ^ x e ≤
          2 ^ Fintype.card V * (naturalJoin (A := fun _ => ℕ) F R).ncard := by
  sorry

/-! ## Layer 4: join trees and consistency -/

/-- 4.1 A join tree of the hypergraph `F`: a tree `T` on the edges such that, for every vertex
`a`, the edges containing `a` induce a connected subgraph of `T`. -/
def IsJoinTree {V E : Type*} (F : E → Finset V) (T : SimpleGraph E) : Prop :=
  T.IsTree ∧ ∀ a, (T.induce {e | a ∈ F e}).Preconnected

/-- 4.1 Pairwise consistency implies global consistency on a join tree: if any two relations
agree on the shared vertices of their edges (every tuple of `R e` extends to a tuple of `R f`
with the same values on `F e ∩ F f`), then every tuple of every `R e` is the restriction of a
tuple of the join. -/
theorem exists_mem_naturalJoin_restrict_eq_of_isJoinTree {V E : Type*} [Fintype E]
    {A : V → Type*} (F : E → Finset V) (hcov : ∀ a, ∃ e, a ∈ F e) {T : SimpleGraph E}
    (hT : IsJoinTree F T) (R : (e : E) → Finset ((a : F e) → A a))
    (hR : ∀ e f, ∀ s ∈ R e, ∃ s' ∈ R f,
      ∀ a (ha : a ∈ F e) (hb : a ∈ F f), s ⟨a, ha⟩ = s' ⟨a, hb⟩) :
    ∀ e, ∀ s ∈ R e, ∃ t ∈ naturalJoin F R, (F e).restrict t = s := by
  sorry

end TauCetiRoadmap.FractionalCoversAndJoinSizeBounds
