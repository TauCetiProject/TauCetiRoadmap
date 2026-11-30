module

public import Mathlib
public import TauCeti.Dynamics.Flow.OfLipschitz
public import TauCeti.Dynamics.Flow.ClosedOrbit
public import TauCeti.Dynamics.Flow.Stable
public import TauCeti.Topology.JordanCurve
public import TauCeti.Topology.FilledHull
public import TauCeti.AlgebraicTopology.UniversalCover.RealProjective.Basic

/-!
# The Poincaré–Bendixson theorem: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

A flow is Mathlib's `Flow τ X`; a semiflow is `Flow (AddSubmonoid.nonneg ℝ) X`. A fixed point of
`φ : Flow ℝ X` is a point with `∀ t, φ t x = x`, and a periodic point is one with
`0 < φ.minimalPeriod y` (Tau Ceti). Limit sets are Mathlib's `omegaLimit`, Jordan curves are Tau
Ceti's `TauCeti.IsJordanCurve`, closed orbits are Tau Ceti's `Flow.ClosedOrbit`, stable and
unstable sets are Tau Ceti's `Flow.stableSet` and `Flow.unstableSet`. A surface is a Hausdorff
space with `[ChartedSpace E X]` for a real normed space `E` with `Module.finrank ℝ E = 2`.

The class `HasJordanSeparation`, the predicate `Flow.IsSection`, the structure `Transversal` and
the predicate `HasTransversal` of README Layers 3 to 5 are declared here. The arcwise
connectedness that README 4.2 takes from the roadmap ArcwiseConnectedness is not restated.
-/

@[expose] public section

namespace TauCetiRoadmap.PoincareBendixson

open Filter Set Topology Module Uniformity

/-! ## Layer 1: limit sets of a point -/

section LimitSets

variable {τ X : Type*} [TopologicalSpace τ] [AddMonoid τ] [ContinuousAdd τ] [TopologicalSpace X]

/-- 1.1 Compactness: a trajectory that is eventually in a compact subset of a Hausdorff space has
a compact limit set inside it, nonempty for a nontrivial filter, to which it converges. -/
theorem isCompact_omegaLimit_of_eventually_mem [T2Space X] (φ : Flow τ X) (f : Filter τ) (x : X)
    {K : Set X} (hK : IsCompact K) (hx : ∀ᶠ t in f, φ t x ∈ K) :
    IsCompact (omegaLimit f φ {x}) ∧ omegaLimit f φ {x} ⊆ K ∧
      (f.NeBot → (omegaLimit f φ {x}).Nonempty) ∧
      ∀ U : Set X, IsOpen U → omegaLimit f φ {x} ⊆ U → ∀ᶠ t in f, φ t x ∈ U := sorry

/-- 1.1 Surjectivity: for a translation invariant and translation surjective filter, the time
maps carry the limit set of an eventually compact trajectory onto itself. -/
theorem image_omegaLimit_eq_of_eventually_mem [T2Space X] (φ : Flow τ X) (f : Filter τ) (x : X)
    {K : Set X} (hK : IsCompact K) (hx : ∀ᶠ t in f, φ t x ∈ K)
    (hinv : ∀ t, Tendsto (t + ·) f f) (hsurj : ∀ t, f ≤ map (t + ·) f) (t : τ) :
    φ t '' omegaLimit f φ {x} = omegaLimit f φ {x} := sorry

/-- 1.2 Connectedness: if the filter has a basis of preconnected sets of times, the limit set of
an eventually compact trajectory is connected. -/
theorem _root_.Flow.isConnected_omegaLimit_of_hasBasis [T2Space X] (φ : Flow τ X)
    (f : Filter τ) [f.NeBot]
    (x : X) {K : Set X} (hK : IsCompact K) (hx : ∀ᶠ t in f, φ t x ∈ K) {ι : Type*}
    {p : ι → Prop} {s : ι → Set τ} (hf : f.HasBasis p s)
    (hs : ∀ i, p i → IsPreconnected (s i)) : IsConnected (omegaLimit f φ {x}) := sorry

end LimitSets

section Semiflow

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- 1.3 The ω-limit set of a point of a semiflow whose forward orbit lies in a compact set is
nonempty, compact and connected, and every time map carries it onto itself. -/
theorem _root_.Flow.omegaLimit_isCompact_isConnected (φ : Flow (AddSubmonoid.nonneg ℝ) X)
    (x : X)
    {K : Set X} (hK : IsCompact K) (hx : ∀ t, φ t x ∈ K) :
    IsCompact (omegaLimit atTop φ {x}) ∧ IsConnected (omegaLimit atTop φ {x}) ∧
      omegaLimit atTop φ {x} ⊆ K ∧
      ∀ t, φ t '' omegaLimit atTop φ {x} = omegaLimit atTop φ {x} := sorry

/-- 1.3 The flow on a compact set that a semiflow maps onto itself injectively. -/
theorem _root_.Flow.existsUnique_flow_restrictNonneg_eq (φ : Flow (AddSubmonoid.nonneg ℝ) X)
    {A : Set X}
    (hA : IsCompact A) (honto : ∀ t, φ t '' A = A) (hinj : ∀ t, InjOn (φ t) A) :
    ∃! ψ : Flow ℝ A, ∀ (t : AddSubmonoid.nonneg ℝ) (a : A), (ψ t a : X) = φ t a := sorry

end Semiflow

/-! ## Layer 2: internal chain transitivity -/

section ChainTransitivity

variable {τ X : Type*} [Preorder τ] [UniformSpace X]

/-- 2.1 A set `A` is internally chain transitive for `φ` when any two of its points are joined,
for every entourage `V` and every time `T`, by a finite chain of points of `A` in which each
point is carried `V`-close to the next by a time-`t` map with `t ≥ T`. The chain has `n + 1 ≥ 1`
steps. -/
def IsInternallyChainTransitive (φ : τ → X → X) (A : Set X) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, ∀ V ∈ 𝓤 X, ∀ T : τ,
    ∃ (n : ℕ) (y : Fin (n + 2) → X) (t : Fin (n + 1) → τ),
      y 0 = a ∧ y (Fin.last (n + 1)) = b ∧ (∀ i, y i ∈ A) ∧
        ∀ i : Fin (n + 1), T ≤ t i ∧ (φ (t i) (y i.castSucc), y i.succ) ∈ V

end ChainTransitivity

/-- 2.1 The metric form of internal chain transitivity. -/
theorem isInternallyChainTransitive_iff_dist {τ X : Type*} [Preorder τ] [PseudoMetricSpace X]
    (φ : τ → X → X) (A : Set X) :
    IsInternallyChainTransitive φ A ↔ ∀ a ∈ A, ∀ b ∈ A, ∀ ε : ℝ, 0 < ε → ∀ T : τ,
      ∃ (n : ℕ) (y : Fin (n + 2) → X) (t : Fin (n + 1) → τ),
        y 0 = a ∧ y (Fin.last (n + 1)) = b ∧ (∀ i, y i ∈ A) ∧
          ∀ i : Fin (n + 1), T ≤ t i ∧ dist (φ (t i) (y i.castSucc)) (y i.succ) < ε := sorry

section ChainSemiflow

variable {X : Type*} [UniformSpace X]

/-- 2.2 The ω-limit set of a point of a semiflow on a Hausdorff uniform space whose forward
orbit lies in a compact set is internally chain transitive. -/
theorem _root_.Flow.isInternallyChainTransitive_omegaLimit [T2Space X]
    (φ : Flow (AddSubmonoid.nonneg ℝ) X) (x : X) {K : Set X} (hK : IsCompact K)
    (hx : ∀ t, φ t x ∈ K) :
    IsInternallyChainTransitive φ (omegaLimit atTop φ {x}) := sorry

/-- 2.2 The same for the iterates of a continuous map. -/
theorem isInternallyChainTransitive_omegaLimit_nat [T2Space X] (φ : Flow ℕ X)
    (x : X) {K : Set X} (hK : IsCompact K) (hx : ∀ n, φ n x ∈ K) :
    IsInternallyChainTransitive φ (omegaLimit atTop φ {x}) := sorry

/-- 2.3 An internally chain transitive compact forward invariant set has no proper trapping
region. -/
theorem IsInternallyChainTransitive.eq_of_trapping (φ : Flow (AddSubmonoid.nonneg ℝ) X)
    {A N : Set X} (hct : IsInternallyChainTransitive φ A) (hA : IsCompact A)
    (hinv : IsInvariant φ A) (hNA : N ⊆ A) (hN : IsClosed N) (hne : N.Nonempty)
    {U : Set X} (hU : IsOpen U) (hUN : U ∩ A ⊆ N) (T₀ : AddSubmonoid.nonneg ℝ)
    (htrap : ∀ t, T₀ ≤ t → φ t '' N ⊆ U) : N = A := sorry

/-- 2.3 A compact internally chain transitive forward invariant set of a semiflow is
preconnected. -/
theorem IsInternallyChainTransitive.isPreconnected (φ : Flow (AddSubmonoid.nonneg ℝ) X)
    {A : Set X} (hct : IsInternallyChainTransitive φ A) (hA : IsCompact A)
    (hinv : IsInvariant φ A) : IsPreconnected A := sorry

end ChainSemiflow

/-! ## Layer 3: continuous flows: orbits and local sections -/

section Sections

variable {X : Type*} [TopologicalSpace X]

/-- 3.2 A section of length `ε`: the flow box map `(t, s) ↦ φ t s` on `(-ε, ε) × S` is an open
embedding. -/
def _root_.Flow.IsSection (φ : Flow ℝ X) (S : Set X) (ε : ℝ) : Prop :=
  0 < ε ∧ IsOpenEmbedding fun p : Ioo (-ε) ε × S ↦ φ (p.1 : ℝ) (p.2 : X)

/-- 3.1 No small returns near a point that is not fixed. -/
theorem exists_forall_apply_ne_of_not_fixed [T2Space X] (φ : Flow ℝ X) {p : X}
    (hp : ∃ t, φ t p ≠ p) : ∃ U ∈ 𝓝 p, ∃ τ > 0, ∀ y ∈ U, ∀ t ∈ Ioc 0 τ, φ t y ≠ y := sorry

/-- 3.2 **The Whitney–Bebutov theorem.** Through every point that some continuous real function
distinguishes from another point of its orbit there is a section. -/
theorem _root_.Flow.exists_isSection (φ : Flow ℝ X) {p : X}
    (hp : ∃ (t : ℝ) (u : C(X, ℝ)), u (φ t p) ≠ u p) : ∃ S ε, p ∈ S ∧ φ.IsSection S ε := sorry

/-- 3.2 In a completely regular Hausdorff space there is a section through every point that is
not fixed. -/
theorem _root_.Flow.exists_isSection_of_not_fixed [T2Space X] [CompletelyRegularSpace X]
    (φ : Flow ℝ X) {p : X} (hp : ∃ t, φ t p ≠ p) : ∃ S ε, p ∈ S ∧ φ.IsSection S ε := sorry

/-- 3.2 A locally compact `R₁` space is completely regular. -/
theorem completelyRegularSpace_of_locallyCompact [R1Space X] [LocallyCompactSpace X] :
    CompletelyRegularSpace X := sorry

end Sections

/-! ## Layer 4: Jordan separation -/

/-- 4.1 A space has Jordan separation when the complement of every Jordan curve is the union of
two disjoint open sets each of which has the whole curve in its closure. -/
class HasJordanSeparation (X : Type*) [TopologicalSpace X] : Prop where
  exists_sides : ∀ J : Set X, TauCeti.IsJordanCurve J →
    ∃ A B : Set X, IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧ A ∪ B = Jᶜ ∧
      J ⊆ closure A ∧ J ⊆ closure B

section JordanSeparation

variable {X W : Type*} [TopologicalSpace X] [TopologicalSpace W]

/-- 4.1 Jordan separation passes to the source of an open embedding, in particular to open
subsets and across homeomorphisms. -/
theorem HasJordanSeparation.of_isOpenEmbedding [HasJordanSeparation X] {e : W → X}
    (he : IsOpenEmbedding e) : HasJordanSeparation W := sorry

/-- 4.1 Every plane has Jordan separation. -/
theorem hasJordanSeparation_of_finrank_eq_two {P : Type*} [NormedAddCommGroup P]
    [NormedSpace ℝ P] (hP : finrank ℝ P = 2) : HasJordanSeparation P := sorry

/-- 4.1 The sphere has Jordan separation. -/
theorem hasJordanSeparation_sphere :
    HasJordanSeparation (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) := sorry

/-- 4.2 **Sections are arcs.** A section through a point `p` of a Hausdorff, locally path
connected space contains an arc through `p`, with `p` not an endpoint, whose interior is open in
the section, provided some open neighbourhood of `p` has Jordan separation and `p` has
arbitrarily small neighbourhoods with connected puncture. -/
theorem _root_.Flow.IsSection.exists_arc [T2Space X] [LocallyPathConnectedSpace X]
    (φ : Flow ℝ X) {S : Set X} {ε : ℝ} (hS : φ.IsSection S ε) {p : X} (hp : p ∈ S)
    (hO : ∃ O : Set X, IsOpen O ∧ p ∈ O ∧ HasJordanSeparation O)
    (hpunct : ∀ U ∈ 𝓝 p, ∃ V ∈ 𝓝 p, V ⊆ U ∧ IsConnected (V \ {p})) :
    ∃ (x y : X) (κ : Path x y) (t₀ : unitInterval), Function.Injective κ ∧ range κ ⊆ S ∧
      κ t₀ = p ∧ 0 < t₀ ∧ t₀ < 1 ∧ ∃ G, IsOpen G ∧ G ∩ S = κ '' Ioo 0 1 := sorry

/-- 4.2 **Sections of flows on surfaces are arcs.** Through every point of a surface that is not
fixed there is a section that is the image of an open interval under an embedding. -/
theorem _root_.Flow.exists_isSection_arc {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    (hE : finrank ℝ E = 2) [T2Space X] [ChartedSpace E X] (φ : Flow ℝ X) {p : X}
    (hp : ∃ t, φ t p ≠ p) :
    ∃ (κ : ℝ → X) (ε : ℝ), p ∈ κ '' Ioo 0 1 ∧ IsEmbedding (fun s : Ioo (0 : ℝ) 1 ↦ κ s) ∧
      φ.IsSection (κ '' Ioo 0 1) ε := sorry

end JordanSeparation

/-! ## Layer 5: transversals -/

section Transversals

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- 5.1 A transversal for a flow `ψ` on `Y` and a map `j : Y → X`: a box, the image of the open
rectangle `(-1, 1) × I` under a map that is an open embedding there, such that near every point
of `Y` that `j` maps to the arc of height zero, the height increases strictly along orbits. -/
structure Transversal (ψ : Flow ℝ Y) (j : Y → X) where
  /-- The parameter interval of the arc. -/
  interval : Set ℝ
  /-- The box map; only its values on `(-1, 1) × interval` matter. -/
  box : ℝ × ℝ → X
  isOpen_interval : IsOpen interval
  ordConnected_interval : interval.OrdConnected
  nonempty_interval : interval.Nonempty
  isOpenEmbedding_box : IsOpenEmbedding (fun q : (Ioo (-1 : ℝ) 1 ×ˢ interval : Set (ℝ × ℝ)) ↦ box q)
  /-- The height: a left inverse of the box map in the first coordinate. -/
  height : X → ℝ
  height_box : ∀ r ∈ Ioo (-1 : ℝ) 1, ∀ s ∈ interval, height (box (r, s)) = r
  transverse : ∀ y₀ : Y, j y₀ ∈ box '' ({0} ×ˢ interval) →
    ∃ ε > 0, ∃ V ∈ 𝓝 y₀, ∀ y ∈ V,
      (∀ t ∈ Ioo (-ε) ε, j (ψ t y) ∈ box '' (Ioo (-1 : ℝ) 1 ×ˢ interval)) ∧
        StrictMonoOn (fun t ↦ height (j (ψ t y))) (Ioo (-ε) ε)

/-- 5.1 The arc of a transversal. -/
def Transversal.arc {ψ : Flow ℝ Y} {j : Y → X} (S : Transversal ψ j) : Set X :=
  S.box '' ({0} ×ˢ S.interval)

/-- 5.1 A point has a transversal when its image lies on the arc of one. -/
def HasTransversal (ψ : Flow ℝ Y) (j : Y → X) (y : Y) : Prop :=
  ∃ S : Transversal ψ j, j y ∈ S.arc

variable [T2Space X] [T2Space Y] [HasJordanSeparation X] (ψ : Flow ℝ Y) {j : Y → X}
  (hj : Continuous j) (hinj : Function.Injective j)

include hj hinj

/-- 5.3 Monotonicity: three successive crossings of the arc of a transversal by one orbit have
equal coordinates, or strictly increasing ones, or strictly decreasing ones. -/
theorem Transversal.crossing_monotone (S : Transversal ψ j) (x : Y) {t₁ t₂ t₃ s₁ s₂ s₃ : ℝ}
    (h₁₂ : t₁ < t₂) (h₂₃ : t₂ < t₃) (hs₁ : s₁ ∈ S.interval) (hs₂ : s₂ ∈ S.interval)
    (hs₃ : s₃ ∈ S.interval) (h₁ : j (ψ t₁ x) = S.box (0, s₁))
    (h₂ : j (ψ t₂ x) = S.box (0, s₂)) (h₃ : j (ψ t₃ x) = S.box (0, s₃)) :
    (s₁ = s₂ ∧ s₂ = s₃) ∨ (s₁ < s₂ ∧ s₂ < s₃) ∨ (s₃ < s₂ ∧ s₂ < s₁) := sorry

/-- 5.3 The image of an ω-limit set meets the arc of a transversal in at most one point. -/
theorem Transversal.subsingleton_omegaLimit_inter (S : Transversal ψ j) (x : Y) :
    (j '' omegaLimit atTop ψ {x} ∩ S.arc).Subsingleton := sorry

/-! ## Layer 6: the Poincaré–Bendixson theorems -/

/-- 6.1 **The Poincaré–Bendixson theorem.** If the forward orbit of `x` lies in a compact set
and its ω-limit set contains no fixed point and has transversals, the ω-limit set is a periodic
orbit. -/
theorem omegaLimit_eq_orbit_of_forall_not_isFixedPt (x : Y) {K : Set Y} (hK : IsCompact K)
    (hx : ψ.forwardOrbit x ⊆ K)
    (h0 : ∀ y ∈ omegaLimit atTop ψ {x}, ∃ t, ψ t y ≠ y)
    (hT : ∀ y ∈ omegaLimit atTop ψ {x}, HasTransversal ψ j y) :
    ∃ y, 0 < ψ.minimalPeriod y ∧ omegaLimit atTop ψ {x} = Flow.orbit ψ y := sorry

/-- 6.1 with 3.1 The same in terms of Tau Ceti's closed orbits. -/
theorem exists_closedOrbit_support_eq_omegaLimit (x : Y) {K : Set Y} (hK : IsCompact K)
    (hx : ψ.forwardOrbit x ⊆ K)
    (h0 : ∀ y ∈ omegaLimit atTop ψ {x}, ∃ t, ψ t y ≠ y)
    (hT : ∀ y ∈ omegaLimit atTop ψ {x}, HasTransversal ψ j y) :
    ∃ c : Flow.ClosedOrbit ψ, c.IsPrimitive ∧ c.support = omegaLimit atTop ψ {x} := sorry

/-- 6.1 If the ω-limit set contains a periodic orbit, it is that orbit. -/
theorem omegaLimit_eq_orbit_of_orbit_subset (x : Y) {K : Set Y} (hK : IsCompact K)
    (hx : ψ.forwardOrbit x ⊆ K)
    (hT : ∀ y ∈ omegaLimit atTop ψ {x}, (∃ t, ψ t y ≠ y) → HasTransversal ψ j y) {y : Y}
    (hy : 0 < ψ.minimalPeriod y) (hsub : Flow.orbit ψ y ⊆ omegaLimit atTop ψ {x}) :
    omegaLimit atTop ψ {x} = Flow.orbit ψ y := sorry

/-- 6.2 **The generalized Poincaré–Bendixson theorem.** With finitely many fixed points in the
ω-limit set, it is a single fixed point, or a periodic orbit, or it contains a fixed point and a
point that is not fixed and each of its points that is not fixed is not periodic and converges
to a fixed point of the ω-limit set in both time directions. -/
theorem omegaLimit_trichotomy (x : Y) {K : Set Y} (hK : IsCompact K)
    (hx : ψ.forwardOrbit x ⊆ K)
    (hT : ∀ y ∈ omegaLimit atTop ψ {x}, (∃ t, ψ t y ≠ y) → HasTransversal ψ j y)
    (hfin : {y | y ∈ omegaLimit atTop ψ {x} ∧ ∀ t, ψ t y = y}.Finite) :
    (∃ p, (∀ t, ψ t p = p) ∧ omegaLimit atTop ψ {x} = {p}) ∨
    (∃ y, 0 < ψ.minimalPeriod y ∧ omegaLimit atTop ψ {x} = Flow.orbit ψ y) ∨
    ((∃ p ∈ omegaLimit atTop ψ {x}, ∀ t, ψ t p = p) ∧
      (∃ y ∈ omegaLimit atTop ψ {x}, ∃ t, ψ t y ≠ y) ∧
      ∀ y ∈ omegaLimit atTop ψ {x}, (∃ t, ψ t y ≠ y) →
        ¬ 0 < ψ.minimalPeriod y ∧
        ∃ p ∈ omegaLimit atTop ψ {x}, ∃ q ∈ omegaLimit atTop ψ {x},
          (∀ t, ψ t p = p) ∧ (∀ t, ψ t q = q) ∧ y ∈ ψ.stableSet p ∧ y ∈ ψ.unstableSet q) :=
  sorry

/-- 6.2 Two distinct fixed points of an ω-limit set are joined, in a given direction, by at most
one orbit of that ω-limit set. -/
theorem orbit_eq_of_mem_unstableSet_inter_stableSet (x : Y) {K : Set Y} (hK : IsCompact K)
    (hx : ψ.forwardOrbit x ⊆ K)
    (hT : ∀ y ∈ omegaLimit atTop ψ {x}, (∃ t, ψ t y ≠ y) → HasTransversal ψ j y)
    {p q y₁ y₂ : Y} (hpq : p ≠ q) (h₁ : y₁ ∈ omegaLimit atTop ψ {x})
    (h₂ : y₂ ∈ omegaLimit atTop ψ {x}) (h₁p : y₁ ∈ ψ.unstableSet p) (h₁q : y₁ ∈ ψ.stableSet q)
    (h₂p : y₂ ∈ ψ.unstableSet p) (h₂q : y₂ ∈ ψ.stableSet q) :
    Flow.orbit ψ y₁ = Flow.orbit ψ y₂ := sorry

omit hj hinj

end Transversals

section ChainTransitiveSets

variable {X Y : Type*} [TopologicalSpace X] [T2Space X] [HasJordanSeparation X]
  [UniformSpace Y] [T2Space Y] (ψ : Flow ℝ Y) {j : Y → X}

/-- 6.3 Every point of a compact invariant internally chain transitive set without fixed points,
all of whose points have transversals, is periodic. -/
theorem exists_period_of_isInternallyChainTransitive (hj : Continuous j)
    (hinj : Function.Injective j) {A : Set Y} (hA : IsCompact A) (hinv : IsInvariant ψ A)
    (hct : IsInternallyChainTransitive ψ.restrictNonneg A) (h0 : ∀ y ∈ A, ∃ t, ψ t y ≠ y)
    (hT : ∀ y ∈ A, HasTransversal ψ j y) {r : Y} (hr : r ∈ A) : 0 < ψ.minimalPeriod r := sorry

/-- 6.3 Such a set, when nonempty, is a single periodic orbit, or one of its periodic orbits has
points of the set on both sides of its image. -/
theorem eq_orbit_or_exists_two_sided (hj : Continuous j) (hinj : Function.Injective j)
    {A : Set Y} (hA : IsCompact A) (hne : A.Nonempty) (hinv : IsInvariant ψ A)
    (hct : IsInternallyChainTransitive ψ.restrictNonneg A) (h0 : ∀ y ∈ A, ∃ t, ψ t y ≠ y)
    (hT : ∀ y ∈ A, HasTransversal ψ j y) :
    (∃ y, 0 < ψ.minimalPeriod y ∧ A = Flow.orbit ψ y) ∨
    (∃ y ∈ A, 0 < ψ.minimalPeriod y ∧ ∃ a ∈ A, ∃ b ∈ A,
      ∀ U V : Set X, IsOpen U → IsOpen V → Disjoint U V →
        U ∪ V = (j '' Flow.orbit ψ y)ᶜ → j '' Flow.orbit ψ y ⊆ closure U →
        j '' Flow.orbit ψ y ⊆ closure V → (j a ∈ U ∧ j b ∈ V) ∨ (j a ∈ V ∧ j b ∈ U)) := sorry

end ChainTransitiveSets

/-! ## Layer 7: flows on surfaces -/

section Surfaces

variable {E X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace X]
  [T2Space X] [ChartedSpace E X]

/-- 7.1 On a surface every point that is not fixed has a transversal. -/
theorem _root_.Flow.exists_transversal (hE : finrank ℝ E = 2) (φ : Flow ℝ X) {p : X}
    (hp : ∃ t, φ t p ≠ p) : HasTransversal φ id p := sorry

/-- 7.1 **The Poincaré–Bendixson theorem on a surface with Jordan separation.** -/
theorem _root_.Flow.omegaLimit_eq_orbit_of_forall_not_fixed (hE : finrank ℝ E = 2)
    [HasJordanSeparation X] (φ : Flow ℝ X) (x : X) {K : Set X} (hK : IsCompact K)
    (hx : φ.forwardOrbit x ⊆ K) (h0 : ∀ y ∈ omegaLimit atTop φ {x}, ∃ t, φ t y ≠ y) :
    ∃ y, 0 < φ.minimalPeriod y ∧ omegaLimit atTop φ {x} = Flow.orbit φ y := sorry

end Surfaces

/-- 7.1 The theorem for an orbit with compact closure inside an invariant subset that is, as a
subspace, a surface with Jordan separation, in any ambient Hausdorff space. The subset need not
be open. -/
theorem _root_.Flow.omegaLimit_eq_orbit_of_invariant {Z E : Type*} [TopologicalSpace Z]
    [T2Space Z] [NormedAddCommGroup E] [NormedSpace ℝ E] (hE : finrank ℝ E = 2)
    (φ : Flow ℝ Z) {W : Set Z} (hinv : IsInvariant φ W) [ChartedSpace E W]
    [HasJordanSeparation W] (x : Z)
    {K : Set Z} (hK : IsCompact K) (hKW : K ⊆ W) (hx : φ.forwardOrbit x ⊆ K)
    (h0 : ∀ y ∈ omegaLimit atTop φ {x}, ∃ t, φ t y ≠ y) :
    ∃ y, 0 < φ.minimalPeriod y ∧ omegaLimit atTop φ {x} = Flow.orbit φ y := sorry

/-- 7.2 A periodic orbit of a continuous flow on a plane encloses a fixed point. -/
theorem _root_.Flow.exists_fixed_mem_inside {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]
    (hP : finrank ℝ P = 2) (φ : Flow ℝ P) {y : P} (hy : 0 < φ.minimalPeriod y) :
    ∃ p ∈ TauCeti.filledHull (Flow.orbit φ y) \ Flow.orbit φ y, ∀ t, φ t p = p := sorry

/-- 7.2 Every continuous flow on the sphere has a fixed point. -/
theorem _root_.Flow.exists_fixed_sphere
    (φ : Flow ℝ (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)) : ∃ p, ∀ t, φ t p = p := sorry

/-- 7.3 In an open subset `W` of the sphere, a periodic orbit one of whose sides in the sphere
has its closure inside `W` (the orbit bounds a disc in `W`) encloses a fixed point on that side.
For `W` the whole sphere: each side of a periodic orbit contains a fixed point. -/
theorem _root_.Flow.exists_fixed_mem_of_closure_subset
    {W : Set (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)} (hW : IsOpen W)
    (φ : Flow ℝ W) {y : W} (hy : 0 < φ.minimalPeriod y)
    {A B : Set (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)} (hA : IsOpen A) (hB : IsOpen B)
    (hAB : Disjoint A B) (hunion : A ∪ B = (Subtype.val '' Flow.orbit φ y)ᶜ)
    (hJA : Subtype.val '' Flow.orbit φ y ⊆ closure A)
    (hJB : Subtype.val '' Flow.orbit φ y ⊆ closure B) (hsub : closure A ⊆ W) :
    ∃ p : W, (p : Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1) ∈ A ∧ ∀ t, φ t p = p := sorry

/-- 7.4 Every continuous flow on the projective plane has a fixed point. -/
theorem _root_.Flow.exists_fixed_realProjectiveSpace
    (φ : Flow ℝ (TauCeti.RealProjectiveSpace 2)) : ∃ p, ∀ t, φ t p = p := sorry

/-- 7.4 **The Poincaré–Bendixson theorem on the projective plane.** -/
theorem _root_.Flow.omegaLimit_eq_orbit_realProjectiveSpace
    (φ : Flow ℝ (TauCeti.RealProjectiveSpace 2)) (x : TauCeti.RealProjectiveSpace 2)
    (h0 : ∀ y ∈ omegaLimit atTop φ {x}, ∃ t, φ t y ≠ y) :
    ∃ y, 0 < φ.minimalPeriod y ∧ omegaLimit atTop φ {x} = Flow.orbit φ y := sorry

/-! ## Layer 8: differentiable orbits and vector fields -/

section Plane

variable {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]

/-- 8.1 Straight transversals: for a flow embedded in a plane with a continuous velocity, every
point of nonzero velocity has a transversal. -/
theorem exists_transversal_of_hasDerivAt (hP : finrank ℝ P = 2) {Y : Type*} [TopologicalSpace Y]
    [T2Space Y] (ψ : Flow ℝ Y) {j : Y → P} (hj : IsEmbedding j) {w : Y → P} (hw : Continuous w)
    (hd : ∀ y, HasDerivAt (fun t ↦ j (ψ t y)) (w y) 0) {y₀ : Y} (hy₀ : w y₀ ≠ 0) :
    HasTransversal ψ j y₀ := sorry

/-- 8.1 The Poincaré–Bendixson theorem for a flow embedded in a plane with a continuous velocity
that vanishes only at fixed points. -/
theorem omegaLimit_eq_orbit_of_hasDerivAt (hP : finrank ℝ P = 2) {Y : Type*} [TopologicalSpace Y]
    [T2Space Y] (ψ : Flow ℝ Y) {j : Y → P} (hj : IsEmbedding j) {w : Y → P} (hw : Continuous w)
    (hd : ∀ y, HasDerivAt (fun t ↦ j (ψ t y)) (w y) 0) (x : Y) {K : Set Y} (hK : IsCompact K)
    (hx : ψ.forwardOrbit x ⊆ K) (h0 : ∀ y ∈ omegaLimit atTop ψ {x}, w y ≠ 0) :
    ∃ y, 0 < ψ.minimalPeriod y ∧ omegaLimit atTop ψ {x} = Flow.orbit ψ y := sorry

variable (hP : finrank ℝ P = 2) (φ : Flow ℝ P) (F : P → P) (hF : LocallyLipschitz F)
  (hφ : ∀ x, IsIntegralCurve (fun t ↦ φ t x) (fun _ ↦ F))

include hF hφ in
/-- 8.2 The equilibria of a locally Lipschitz field are the fixed points of its flow. -/
theorem field_eq_zero_iff_forall_apply_eq_self (x : P) : F x = 0 ↔ ∀ t, φ t x = x := sorry

include hP hF hφ

/-- 8.2 The Poincaré–Bendixson theorem for a locally Lipschitz field on a plane. -/
theorem omegaLimit_eq_orbit_of_forall_ne_zero (x : P)
    (hx : Bornology.IsBounded (φ.forwardOrbit x))
    (h0 : ∀ y ∈ omegaLimit atTop φ {x}, F y ≠ 0) :
    ∃ y, 0 < φ.minimalPeriod y ∧ omegaLimit atTop φ {x} = Flow.orbit φ y := sorry

/-- 8.2 The inside of a periodic orbit contains an equilibrium. -/
theorem exists_eq_zero_mem_inside {y : P} (hy : 0 < φ.minimalPeriod y) :
    ∃ p ∈ TauCeti.filledHull (Flow.orbit φ y) \ Flow.orbit φ y, F p = 0 := sorry

/-- 8.2 A nonempty compact forward invariant set without holes contains an equilibrium. -/
theorem exists_eq_zero_of_filledHull_eq {K : Set P} (hK : IsCompact K) (hne : K.Nonempty)
    (hinv : IsForwardInvariant φ K) (hfill : TauCeti.filledHull K = K) :
    ∃ p ∈ K, F p = 0 := sorry

omit hP hF hφ

end Plane

/-- 8.3 **The Poincaré–Bendixson theorem for a solution confined to a compact set.** Let `F` be
locally Lipschitz on a subset `S` of a plane and `γ` a solution on `[0, ∞)` that stays in a
compact subset `K` of `S`. If `F` has no zero in the ω-limit set of `γ`, that set is the range of
a periodic solution defined on all of `ℝ`. -/
theorem exists_periodic_isIntegralCurve_range_eq {P : Type*} [NormedAddCommGroup P]
    [NormedSpace ℝ P] (hP : finrank ℝ P = 2) {S K : Set P} {F : P → P}
    (hF : LocallyLipschitzOn S F) (hK : IsCompact K) (hKS : K ⊆ S) {γ : ℝ → P}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0)) (hγK : ∀ t, 0 ≤ t → γ t ∈ K)
    (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    ∃ (η : ℝ → P) (T : ℝ), 0 < T ∧ IsIntegralCurve η (fun _ ↦ F) ∧ Function.Periodic η T ∧
      range η = {y | MapClusterPt y atTop γ} := sorry

end TauCetiRoadmap.PoincareBendixson
