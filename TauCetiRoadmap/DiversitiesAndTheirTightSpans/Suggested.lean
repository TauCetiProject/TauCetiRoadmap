import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Logic.Equiv.Fin.Rotate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Tauto

/-!
# Diversities and their tight spans: target signatures

The roadmap is `README.md`; this file is not the roadmap, nor an exhaustive checklist. It states the
roadmap's theorems against the pinned Mathlib, each with `sorry`, together with the few definitions
they need.

A *diversity* here is a Bryant–Tupper diversity: a real function on the finite subsets of a type,
vanishing exactly on sets with at most one point and satisfying the triangle inequality
`δ (A ∪ C) ≤ δ (A ∪ B) + δ (B ∪ C)` for nonempty `B`. It is not Leinster's diversity of a
probability distribution.

The headlines: every admissible function lies above a tight one (`IsAdmissible.exists_tight_le`);
tight functions are described by a supremum formula (`mem_tightSpan_iff`); the tight span is a
diversity (`isDiversity_tightSpanDiversity`) into which the diversity embeds
(`isDiversityEmbedding_kappa`); a diversity is hyperconvex exactly when it is injective
(`isHyperconvex_iff_isInjectiveDiversity`); the tight span is hyperconvex
(`isHyperconvex_tightSpanDiversity`) and is the injective envelope
(`exists_isDiversityEmbedding_tightSpan`, `isHyperconvex_iff_surjective_kappa`); the tight span of a
diameter diversity is the metric tight span with its diameter diversity
(`tightSpan_diameterDiversity`); hyperconvex diversities have complete induced metric
(`IsHyperconvex.exists_tendsto_of_cauchy`) and, when bounded, the fixed-point property
(`IsHyperconvex.exists_fixedPoint`); `L¹` diversities satisfy a cyclic inequality
(`isPseudoDiversity_lOneDiversity`) and on a finite set they are the nonnegative combinations of
cut diversities (`exists_lOneDiversity_iff`). Every headline is statable at the pins.

No definition is copied from another roadmap.
-/

namespace TauCetiRoadmap.DiversitiesAndTheirTightSpans

open Finset MeasureTheory

universe u v

/-! ## Layer 1: diversities and their maps -/

/-- 1.1 A *pseudo-diversity* on `X`: a nonnegative real function on finite subsets that vanishes on
sets with at most one point and satisfies the triangle inequality
`δ (A ∪ C) ≤ δ (A ∪ B) + δ (B ∪ C)` whenever `B` is nonempty. -/
structure IsPseudoDiversity {X : Type*} [DecidableEq X] (δ : Finset X → ℝ) : Prop where
  nonneg : ∀ A, 0 ≤ δ A
  eq_zero_of_card_le_one : ∀ A : Finset X, A.card ≤ 1 → δ A = 0
  triangle : ∀ A B C : Finset X, B.Nonempty → δ (A ∪ C) ≤ δ (A ∪ B) + δ (B ∪ C)

/-- 1.1 A *diversity*: a pseudo-diversity that vanishes only on sets with at most one point. -/
structure IsDiversity {X : Type*} [DecidableEq X] (δ : Finset X → ℝ) : Prop
    extends IsPseudoDiversity δ where
  card_le_one_of_eq_zero : ∀ A : Finset X, δ A = 0 → A.card ≤ 1

open Classical in
/-- 1.2 A map `φ` is *nonexpansive* from `δ₁` to `δ₂` when `δ₂ (φ '' A) ≤ δ₁ A` for every finite
`A`. -/
def IsNonexpansive {Y₁ Y₂ : Type*} (δ₁ : Finset Y₁ → ℝ) (δ₂ : Finset Y₂ → ℝ) (φ : Y₁ → Y₂) :
    Prop :=
  ∀ A : Finset Y₁, δ₂ (A.image φ) ≤ δ₁ A

open Classical in
/-- 1.2 A map `φ` is an *embedding* of `δ₁` into `δ₂` when it is injective and
`δ₂ (φ '' A) = δ₁ A` for every finite `A`. -/
def IsDiversityEmbedding {Y₁ Y₂ : Type*} (δ₁ : Finset Y₁ → ℝ) (δ₂ : Finset Y₂ → ℝ)
    (φ : Y₁ → Y₂) : Prop :=
  Function.Injective φ ∧ ∀ A : Finset Y₁, δ₂ (A.image φ) = δ₁ A

/-! ## Layer 2: the tight span -/

section TightSpan

variable {X : Type u} [DecidableEq X]

/-- 2.1 A function `f` on finite subsets is *admissible* for `δ` when `f ∅ = 0` and
`δ (⋃ 𝒜) ≤ ∑ A ∈ 𝒜, f A` for every finite family `𝒜` of finite subsets. -/
def IsAdmissible (δ : Finset X → ℝ) (f : Finset X → ℝ) : Prop :=
  f ∅ = 0 ∧ ∀ 𝒜 : Finset (Finset X), δ (𝒜.sup id) ≤ ∑ A ∈ 𝒜, f A

/-- 2.1 The *tight span* of `δ`: the admissible functions that are minimal for the pointwise
order. -/
def tightSpan (δ : Finset X → ℝ) : Set (Finset X → ℝ) :=
  {f | Minimal (IsAdmissible δ) f}

/-- 2.1 Every admissible function lies above a point of the tight span. No hypothesis on `δ` is
needed. -/
theorem IsAdmissible.exists_tight_le {δ : Finset X → ℝ} {g : Finset X → ℝ}
    (hg : IsAdmissible δ g) : ∃ f ∈ tightSpan δ, f ≤ g := by
  sorry

/-- 2.2 For a diversity `δ`, a function `f` lies in the tight span exactly when `f ∅ = 0` and, for
every finite `A`, the value `f A` is the least upper bound of the numbers
`δ (A ∪ ⋃ 𝒜) - ∑ B ∈ 𝒜, f B` over finite families `𝒜`. -/
theorem mem_tightSpan_iff {δ : Finset X → ℝ} (hδ : IsDiversity δ) {f : Finset X → ℝ} :
    f ∈ tightSpan δ ↔ f ∅ = 0 ∧ ∀ A : Finset X,
      IsLUB (Set.range fun 𝒜 : Finset (Finset X) => δ (A ∪ 𝒜.sup id) - ∑ B ∈ 𝒜, f B) (f A) := by
  sorry

/-- 2.3 The diversity of the tight span: for a finite set `F` of tight functions, the supremum over
choices `a f` of finite sets of `δ (⋃_{f ∈ F} a f) - ∑_{f ∈ F} f (a f)`. It is `0` on the empty
set. -/
noncomputable def tightSpanDiversity (δ : Finset X → ℝ) (F : Finset (tightSpan δ)) : ℝ :=
  ⨆ a : tightSpan δ → Finset X, δ (F.sup a) - ∑ f ∈ F, (f : Finset X → ℝ) (a f)

open Classical in
/-- 2.3 The tight span of a diversity, with `tightSpanDiversity`, is a diversity. -/
theorem isDiversity_tightSpanDiversity {δ : Finset X → ℝ} (hδ : IsDiversity δ) :
    IsDiversity (tightSpanDiversity δ) := by
  sorry

/-- 2.4 The *Kuratowski map* of a diversity: the point `x` goes to the tight function
`A ↦ δ (insert x A)`. -/
noncomputable def kappa {δ : Finset X → ℝ} (hδ : IsDiversity δ) (x : X) : tightSpan δ :=
  ⟨fun A => δ (insert x A), by
    have hx : δ {x} = 0 := hδ.eq_zero_of_card_le_one _ (by simp)
    have hins : ∀ S T : Finset X,
        δ (insert x (S ∪ T)) ≤ δ (insert x S) + δ (insert x T) := fun S T => by
      have h := hδ.triangle (insert x S) {x} (insert x T) (by simp)
      have e1 : insert x S ∪ insert x T = insert x (S ∪ T) := by
        ext; simp only [mem_union, mem_insert]; tauto
      have e2 : insert x S ∪ {x} = insert x S := by
        ext; simp only [mem_union, mem_insert, mem_singleton]; tauto
      have e3 : ({x} : Finset X) ∪ insert x T = insert x T := by
        ext; simp only [mem_union, mem_insert, mem_singleton]; tauto
      rwa [e1, e2, e3] at h
    have hsum : ∀ 𝒜 : Finset (Finset X),
        δ (insert x (𝒜.sup id)) ≤ ∑ A ∈ 𝒜, δ (insert x A) := by
      intro 𝒜
      induction 𝒜 using Finset.induction_on with
      | empty => simp [hx]
      | insert B 𝒜 hB ih =>
        rw [Finset.sup_insert, Finset.sum_insert hB]
        exact (hins _ _).trans (by simpa using ih)
    have hmono : ∀ S : Finset X, δ S ≤ δ (insert x S) := fun S => by
      have h := hδ.triangle S {x} ∅ (by simp)
      have e1 : S ∪ {x} = insert x S := by
        ext; simp only [mem_union, mem_insert, mem_singleton]; tauto
      simp only [Finset.union_empty] at h
      rw [e1, hx] at h
      linarith
    have hadm : IsAdmissible δ (fun A => δ (insert x A)) :=
      ⟨by simp [hx], fun 𝒜 => (hmono _).trans (hsum 𝒜)⟩
    refine ⟨hadm, fun g hg hle A => ?_⟩
    have hgx : g {x} ≤ 0 := by simpa [hx] using hle {x}
    have hg0 : ∀ B, δ B ≤ g B := fun B => by simpa using hg.2 {B}
    show δ (insert x A) ≤ g A
    by_cases hA : A = {x}
    · subst hA
      have := hg0 {x}
      simp only [insert_eq_of_mem (mem_singleton_self x)]
      linarith
    · have h := hg.2 {A, {x}}
      rw [Finset.sum_pair hA] at h
      have e : ({A, {x}} : Finset (Finset X)).sup id = insert x A := by
        ext; simp only [Finset.sup_insert, Finset.sup_singleton, id, mem_union, mem_insert,
          mem_singleton]; tauto
      rw [e] at h
      linarith⟩

open Classical in
/-- 2.4 The Kuratowski map embeds a diversity in its tight span; for a finite `Y` and a tight `f`,
the tight-span diversity of `κ '' Y` together with `f` is `f Y`; and every diversity on the tight
span with this property is at least `tightSpanDiversity`. -/
theorem isDiversityEmbedding_kappa {δ : Finset X → ℝ} (hδ : IsDiversity δ) :
    IsDiversityEmbedding δ (tightSpanDiversity δ) (kappa hδ) ∧
      (∀ (Y : Finset X) (f : tightSpan δ),
        tightSpanDiversity δ (insert f (Y.image (kappa hδ))) = (f : Finset X → ℝ) Y) ∧
      ∀ δ' : Finset (tightSpan δ) → ℝ, IsDiversity δ' →
        (∀ (Y : Finset X) (f : tightSpan δ),
          δ' (insert f (Y.image (kappa hδ))) = (f : Finset X → ℝ) Y) →
        ∀ F, tightSpanDiversity δ F ≤ δ' F := by
  sorry

end TightSpan

/-! ## Layer 3: hyperconvexity, injectivity and the envelope -/

/-- 3.1 A function `δ` on finite subsets is *hyperconvex* when every `r` with
`δ (⋃ 𝒜) ≤ ∑ A ∈ 𝒜, r A` for all finite families `𝒜` admits a point `z` with
`δ (insert z Y) ≤ r Y` for every finite `Y`. -/
def IsHyperconvex {X : Type*} [DecidableEq X] (δ : Finset X → ℝ) : Prop :=
  ∀ r : Finset X → ℝ, (∀ 𝒜 : Finset (Finset X), δ (𝒜.sup id) ≤ ∑ A ∈ 𝒜, r A) →
    ∃ z : X, ∀ Y : Finset X, δ (insert z Y) ≤ r Y

/-- 3.1 A function `δ` on finite subsets of `X` is *injective* for diversities on types of universe
`v` when, for every embedding `π` of diversities `δ₁` into `δ₂` and every nonexpansive `φ` from `δ₁`
to `δ`, some nonexpansive `ψ` from `δ₂` to `δ` has `ψ ∘ π = φ`. -/
def IsInjectiveDiversity {X : Type u} (δ : Finset X → ℝ) : Prop :=
  ∀ (Y₁ Y₂ : Type v) [DecidableEq Y₁] [DecidableEq Y₂] (δ₁ : Finset Y₁ → ℝ)
    (δ₂ : Finset Y₂ → ℝ), IsDiversity δ₁ → IsDiversity δ₂ → ∀ (π : Y₁ → Y₂) (φ : Y₁ → X),
      IsDiversityEmbedding δ₁ δ₂ π → IsNonexpansive δ₁ δ φ →
        ∃ ψ : Y₂ → X, IsNonexpansive δ₂ δ ψ ∧ ψ ∘ π = φ

/-- 3.1 A diversity is hyperconvex exactly when it is injective for diversities on types of
universe `max u v`. -/
theorem isHyperconvex_iff_isInjectiveDiversity {X : Type u} [DecidableEq X] {δ : Finset X → ℝ}
    (hδ : IsDiversity δ) : IsHyperconvex δ ↔ IsInjectiveDiversity.{u, max u v} δ := by
  sorry

open Classical in
/-- 3.2 The tight span of a diversity is hyperconvex. -/
theorem isHyperconvex_tightSpanDiversity {X : Type u} [DecidableEq X] {δ : Finset X → ℝ}
    (hδ : IsDiversity δ) : IsHyperconvex (tightSpanDiversity δ) := by
  sorry

open Classical in
/-- 3.3 Envelope property: an embedding `π` of a diversity into a hyperconvex diversity factors as
`φ ∘ kappa` through an embedding `φ` of the tight span. -/
theorem exists_isDiversityEmbedding_tightSpan {X : Type u} [DecidableEq X] {δ : Finset X → ℝ}
    (hδ : IsDiversity δ) {Y : Type v} [DecidableEq Y] {δY : Finset Y → ℝ} (hY : IsDiversity δY)
    (hYh : IsHyperconvex δY) {π : X → Y} (hπ : IsDiversityEmbedding δ δY π) :
    ∃ φ : tightSpan δ → Y, IsDiversityEmbedding (tightSpanDiversity δ) δY φ ∧
      ∀ x, φ (kappa hδ x) = π x := by
  sorry

/-- 3.4 A diversity is hyperconvex exactly when its Kuratowski map onto the tight span is
surjective, that is, an isomorphism. -/
theorem isHyperconvex_iff_surjective_kappa {X : Type u} [DecidableEq X] {δ : Finset X → ℝ}
    (hδ : IsDiversity δ) : IsHyperconvex δ ↔ Function.Surjective (kappa hδ) := by
  sorry

/-! ## Layer 4: metric consequences -/

/-- 4.1 The *diameter diversity* of a pseudometric space: a finite set goes to its diameter. -/
noncomputable def diameterDiversity (X : Type*) [PseudoMetricSpace X] (A : Finset X) : ℝ :=
  Metric.diam (A : Set X)

/-- 4.1 For a metric space `X` and its diameter diversity `δ`: each tight `f` restricts on
singletons to a minimal function `g` with `dist x y ≤ g x + g y`, and `f A = max (diam A) (max g)`
on nonempty `A`; each such minimal `g` is the restriction of a tight function; and the tight-span
diversity of `F` is the largest uniform distance `⨆ x, |f {x} - f' {x}|` between members of `F`. -/
theorem tightSpan_diameterDiversity {X : Type u} [MetricSpace X] [DecidableEq X] :
    (∀ f ∈ tightSpan (diameterDiversity X),
      Minimal (fun g : X → ℝ => ∀ x y, dist x y ≤ g x + g y) (fun x => f {x}) ∧
        ∀ (A : Finset X) (hA : A.Nonempty),
          f A = max (Metric.diam (A : Set X)) (A.sup' hA fun x => f {x})) ∧
    (∀ g : X → ℝ, Minimal (fun g : X → ℝ => ∀ x y, dist x y ≤ g x + g y) g →
      ∃ f ∈ tightSpan (diameterDiversity X), ∀ x, f {x} = g x) ∧
    ∀ F : Finset (tightSpan (diameterDiversity X)),
      tightSpanDiversity (diameterDiversity X) F =
        ⨆ p : F × F, ⨆ x : X, |(p.1 : Finset X → ℝ) {x} - (p.2 : Finset X → ℝ) {x}| := by
  sorry

/-- 4.2 The induced metric of a hyperconvex diversity is complete: a sequence that is Cauchy for
`δ {x, y}` converges for it. -/
theorem IsHyperconvex.exists_tendsto_of_cauchy {X : Type*} [DecidableEq X] {δ : Finset X → ℝ}
    (hδ : IsDiversity δ) (hh : IsHyperconvex δ) (s : ℕ → X)
    (hs : ∀ ε > 0, ∃ N, ∀ m ≥ N, ∀ n ≥ N, δ {s m, s n} < ε) :
    ∃ x, Filter.Tendsto (fun n => δ {s n, x}) Filter.atTop (nhds 0) := by
  sorry

/-- 4.3 A bounded hyperconvex diversity has the fixed-point property for maps nonexpansive for its
induced metric. -/
theorem IsHyperconvex.exists_fixedPoint {X : Type*} [DecidableEq X] {δ : Finset X → ℝ}
    (hδ : IsDiversity δ) (hh : IsHyperconvex δ) (hb : BddAbove (Set.range δ)) {T : X → X}
    (hT : ∀ x y, δ {T x, T y} ≤ δ {x, y}) : ∃ x, T x = x := by
  sorry

/-! ## Layer 5: `L¹` diversities and cut diversities -/

/-- 5.1 The *spread* of a real function `g` on a finite set `A`: `max g - min g` on `A`, and `0`
on the empty set. -/
noncomputable def spread {X : Type*} (A : Finset X) (g : X → ℝ) : ℝ :=
  if h : A.Nonempty then A.sup' h g - A.inf' h g else 0

/-- 5.1 The *`L¹` diversity* of a family `f x` of functions on a measure space: the integral of the
pointwise spread. -/
noncomputable def lOneDiversity {X Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    (f : X → Ω → ℝ) (A : Finset X) : ℝ :=
  ∫ ω, spread A (fun x => f x ω) ∂μ

/-- 5.1 For integrable `f x`, the `L¹` diversity is a pseudo-diversity, and for `n ≥ 2` nonempty
finite sets `A 0, …, A (n-1)` it satisfies the cyclic inequality
`2 δ (⋃ A i) ≤ ∑ i, δ (A i ∪ A (i + 1))`, indices mod `n`. -/
theorem isPseudoDiversity_lOneDiversity {X Ω : Type*} [DecidableEq X] [MeasurableSpace Ω]
    (μ : Measure Ω) (f : X → Ω → ℝ) (hf : ∀ x, Integrable (f x) μ) :
    IsPseudoDiversity (lOneDiversity μ f) ∧
      ∀ (n : ℕ), 2 ≤ n → ∀ A : Fin n → Finset X, (∀ i, (A i).Nonempty) →
        2 * lOneDiversity μ f (univ.sup A) ≤
          ∑ i, lOneDiversity μ f (A i ∪ A (finRotate n i)) := by
  sorry

open Classical in
/-- 5.2 The *cut diversity* of `U`: `1` on sets meeting both `U` and its complement, `0`
otherwise. -/
noncomputable def cutDiversity {X : Type*} (U : Finset X) (A : Finset X) : ℝ :=
  if (∃ a ∈ A, a ∈ U) ∧ ∃ a ∈ A, a ∉ U then 1 else 0

/-- 5.2 On a finite type, a function on finite subsets is the `L¹` diversity of some integrable
family on a measure space exactly when it is a nonnegative combination of cut diversities. -/
theorem exists_lOneDiversity_iff {X : Type u} [Fintype X] (δ : Finset X → ℝ) :
    (∃ (Ω : Type u) (_ : MeasurableSpace Ω) (μ : Measure Ω) (f : X → Ω → ℝ),
      (∀ x, Integrable (f x) μ) ∧ δ = lOneDiversity μ f) ↔
    ∃ c : Finset X → ℝ, 0 ≤ c ∧ δ = fun A => ∑ U, c U * cutDiversity U A := by
  sorry

end TauCetiRoadmap.DiversitiesAndTheirTightSpans
