module

public import Mathlib
public import TauCeti.Dynamics.Flow.OfLipschitz

/-!
# Cones of rank k and monotone flows: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

Every headline theorem of the README's summary is stated. The theorem on orbit closures of
README 3.2 and the trichotomy of 3.3 take the flow on an ω-limit set that PoincareBendixson 1.1
constructs as a hypothesis: a flow on `ω(x)` that agrees with the semiflow at nonnegative times
(Feng–Wang–Wu's flow extension), unique when it exists. The reduction to dimension `k` of
README 4.3 is stated for an abstract globally Lipschitz field. Sánchez's cooperativity (README 4.2) is defined
with `intervalIntegral` for the averaged derivative.

`E` is a real normed space. A semiflow on a subset `D` of `E` is
`Flow (AddSubmonoid.nonneg ℝ) D`, and points of `D` are coerced to `E` to form differences. The
relation `x ∼ y` of the README is `x - y ∈ C` and `x ≈ y` is `x - y ∈ interior C`; no notation is
introduced.
-/

@[expose] public section

namespace TauCetiRoadmap.ConesOfRankKAndMonotoneFlows

open Filter Set Topology Module

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## Layer 1: cones of rank `k` -/

/-- 1.1 A cone of rank `k`: a closed set invariant under multiplication by every real number that
contains a linear subspace of dimension `k` and no linear subspace of larger dimension. -/
structure IsConeOfRank (C : Set E) (k : ℕ) : Prop where
  isClosed : IsClosed C
  smul_mem : ∀ (c : ℝ) {v : E}, v ∈ C → c • v ∈ C
  exists_subspace : ∃ W : Submodule ℝ E,
    FiniteDimensional ℝ W ∧ finrank ℝ W = k ∧ (W : Set E) ⊆ C
  rank_le : ∀ W : Submodule ℝ E, (W : Set E) ⊆ C → Module.rank ℝ W ≤ k

/-- 1.2 A `k`-solid set: some subspace of dimension `k` lies, apart from the origin, in the
interior. -/
def IsSolidOfRank (C : Set E) (k : ℕ) : Prop :=
  ∃ W : Submodule ℝ E, FiniteDimensional ℝ W ∧ finrank ℝ W = k ∧
    ∀ v ∈ W, v ≠ 0 → v ∈ interior C

/-- 1.2 A complemented set: some subspace of codimension `k` meets it only at the origin. -/
def IsComplementedOfRank (C : Set E) (k : ℕ) : Prop :=
  ∃ H : Submodule ℝ E, FiniteDimensional ℝ (E ⧸ H) ∧ finrank ℝ (E ⧸ H) = k ∧
    ∀ v ∈ H, v ∈ C → v = 0

/-- 1.1 The rank of a cone is unique. -/
theorem IsConeOfRank.rank_unique {C : Set E} {k k' : ℕ} (h : IsConeOfRank C k)
    (h' : IsConeOfRank C k') : k = k' := sorry

/-- 1.2 A subspace of dimension `k` inside a set `C` is a complement of every subspace of
codimension `k` that meets `C` only at the origin. -/
theorem isCompl_of_subset_of_forall_mem_eq_zero {C : Set E} {k : ℕ}
    {W H : Submodule ℝ E} [FiniteDimensional ℝ W] (hW : finrank ℝ W = k) (hWC : (W : Set E) ⊆ C)
    [FiniteDimensional ℝ (E ⧸ H)] (hH : finrank ℝ (E ⧸ H) = k) (hHC : ∀ v ∈ H, v ∈ C → v = 0) :
    IsCompl W H := sorry

/-- 1.2 A cone of rank `k` that is the closure of its interior and whose complementary cone
`closure Cᶜ` is `(n - k)`-solid is complemented. -/
theorem IsConeOfRank.isComplementedOfRank_of_closure_interior_eq [FiniteDimensional ℝ E]
    {C : Set E} {k : ℕ} (hC : IsConeOfRank C k) (hcl : closure (interior C) = C)
    (hsolid : IsSolidOfRank (closure Cᶜ) (finrank ℝ E - k)) : IsComplementedOfRank C k := sorry

/-- 1.2 Every cone of rank `n - 1` in dimension `n` is complemented. -/
theorem IsConeOfRank.isComplementedOfRank_of_finrank_eq_succ [FiniteDimensional ℝ E]
    {C : Set E} {k : ℕ} (hC : IsConeOfRank C k) (hk : finrank ℝ E = k + 1) :
    IsComplementedOfRank C k := sorry

/-- 1.2 In finite dimension, a continuous linear map that is injective on a cone of rank `k`
is bounded below on it. This is applied to the projection onto `W` along `H`. -/
theorem IsConeOfRank.exists_pos_le_norm_map [FiniteDimensional ℝ E] {C : Set E} {k : ℕ}
    (hC : IsConeOfRank C k) {G : Type*} [NormedAddCommGroup G] [NormedSpace ℝ G]
    (Θ : E →L[ℝ] G) (hΘ : ∀ v ∈ C, Θ v = 0 → v = 0) :
    ∃ m : ℝ, 0 < m ∧ ∀ v ∈ C, m * ‖v‖ ≤ ‖Θ v‖ := sorry

/-- 1.3 For a closed, pointed, salient, nonzero convex cone `K`, the set `K ∪ -K` is a cone of
rank 1. -/
theorem isConeOfRank_union_neg (K : ConvexCone ℝ E) (hcl : IsClosed (K : Set E))
    (hp : K.Pointed) (hs : K.Salient) (hne : ∃ v ∈ K, v ≠ 0) :
    IsConeOfRank ((K : Set E) ∪ -(K : Set E)) 1 := sorry

/-- 1.3 A quadratic form that is negative definite on a subspace `W` of dimension `k` and
positive definite on a complement `H` has a sublevel set `{x | Q x ≤ 0}` that is a `k`-solid
complemented cone of rank `k`. -/
theorem isConeOfRank_setOf_quadraticForm_nonpos [FiniteDimensional ℝ E] (Q : QuadraticForm ℝ E)
    {W H : Submodule ℝ E} (hWH : IsCompl W H) {k : ℕ} (hk : finrank ℝ W = k)
    (hW : ∀ w ∈ W, w ≠ 0 → Q w < 0) (hH : ∀ h ∈ H, h ≠ 0 → 0 < Q h) :
    IsConeOfRank {x | Q x ≤ 0} k ∧ IsSolidOfRank {x | Q x ≤ 0} k ∧
      IsComplementedOfRank {x | Q x ≤ 0} k := sorry

/-! ## Layer 2: monotone semiflows -/

/-- Conventions. A set is ordered with respect to `C` when all differences of its points lie in
`C`. -/
def IsOrderedWrt (C : Set E) (S : Set E) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, a - b ∈ C

section Semiflow

variable {D : Set E} (φ : Flow (AddSubmonoid.nonneg ℝ) D) (C : Set E)

/-- 2.1 A semiflow on `D` is monotone with respect to `C` when it preserves the relation
`x - y ∈ C`. -/
def IsMonotoneWrt : Prop :=
  ∀ x y : D, (x : E) - y ∈ C → ∀ t, (φ t x : E) - φ t y ∈ C

/-- 2.1 A semiflow on `D` is strongly monotone with respect to `C` when it carries two distinct
related points, after any positive time, to points whose difference is interior to `C`. -/
def IsStronglyMonotoneWrt : Prop :=
  ∀ x y : D, x ≠ y → (x : E) - y ∈ C →
    ∀ t : AddSubmonoid.nonneg ℝ, 0 < t → (φ t x : E) - φ t y ∈ interior C

/-- 2.2 A point is pseudo-ordered when two distinct points of its forward orbit are related. -/
def IsPseudoOrdered (x : D) : Prop :=
  ∃ s t, φ s x ≠ φ t x ∧ (φ s x : E) - φ t x ∈ C

variable {φ C}

/-- 2.1 A strongly monotone semiflow is monotone. -/
theorem IsStronglyMonotoneWrt.isMonotoneWrt (h0 : (0 : E) ∈ C)
    (hφ : IsStronglyMonotoneWrt φ C) : IsMonotoneWrt φ C := sorry

/-- 2.2 (Feng–Wang–Wu, Theorem D.) The ω-limit set of a precompact orbit that is not
pseudo-ordered is unordered. -/
theorem sub_notMem_of_not_isPseudoOrdered (hC : IsClosed C) (h0 : (0 : E) ∈ C)
    (hneg : ∀ v ∈ C, -v ∈ C) (hφ : IsStronglyMonotoneWrt φ C) (x : D) {K : Set D}
    (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K) (hx : ¬ IsPseudoOrdered φ C x) {p q : D}
    (hp : p ∈ omegaLimit atTop φ {x}) (hq : q ∈ omegaLimit atTop φ {x}) (hpq : p ≠ q) :
    (p : E) - q ∉ C := sorry

/-! ## Layer 3: the order structure of limit sets -/

/-- 3.2 (Feng–Wang–Wu, Theorem A.) Let `x` be a pseudo-ordered point with precompact forward
orbit of a strongly monotone semiflow, and `ψ` a flow on `ω(x)` that agrees with the semiflow at
nonnegative times. Then the closure of the `ψ`-orbit of every point of `ω(x)` is ordered. -/
theorem isOrderedWrt_closure_orbit (hC : IsClosed C) (h0 : (0 : E) ∈ C)
    (hneg : ∀ v ∈ C, -v ∈ C) (hφ : IsStronglyMonotoneWrt φ C) (x : D) {K : Set D}
    (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K) (hx : IsPseudoOrdered φ C x)
    (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : D) = φ t p)
    (p : omegaLimit atTop φ {x}) :
    IsOrderedWrt C (closure ((fun q : omegaLimit atTop φ {x} ↦ ((q : D) : E)) '' ψ.orbit p)) :=
  sorry

/-- 3.3 (Feng–Wang–Wu, Theorem B.) Under the hypotheses of Theorem A, either `ω(x)` is ordered,
or it is unordered and consists of equilibria, or it has a proper ordered invariant subset `B`
containing the α-limit set and the ω-limit set under `ψ` of every point outside `B`, and those
α-limit sets consist of equilibria. -/
theorem omegaLimit_trichotomy (hC : IsClosed C) (h0 : (0 : E) ∈ C)
    (hneg : ∀ v ∈ C, -v ∈ C) (hφ : IsStronglyMonotoneWrt φ C) (x : D) {K : Set D}
    (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K) (hx : IsPseudoOrdered φ C x)
    (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : D) = φ t p) :
    IsOrderedWrt C (Subtype.val '' omegaLimit atTop φ {x}) ∨
    ((∀ p ∈ omegaLimit atTop φ {x}, ∀ q ∈ omegaLimit atTop φ {x}, p ≠ q → (p : E) - q ∉ C) ∧
      ∀ p (t : ℝ), ψ t p = p) ∨
    ∃ B : Set (omegaLimit atTop φ {x}),
      IsOrderedWrt C ((fun q : omegaLimit atTop φ {x} ↦ ((q : D) : E)) '' B) ∧
      (∀ t : ℝ, ψ t '' B = B) ∧ B ≠ univ ∧
      ∀ p ∉ B, omegaLimit atBot ψ {p} ⊆ B ∧ omegaLimit atTop ψ {p} ⊆ B ∧
        ∀ q ∈ omegaLimit atBot ψ {p}, ∀ t : ℝ, ψ t q = q := sorry

/-- 3.3 (Feng–Wang–Wu, corollary of Theorem B.) The ω-limit set of a pseudo-ordered precompact
orbit of a strongly monotone semiflow whose time maps are injective on it is ordered as soon as
it contains no equilibrium. -/
theorem isOrderedWrt_omegaLimit (hC : IsClosed C) (h0 : (0 : E) ∈ C)
    (hneg : ∀ v ∈ C, -v ∈ C) (hφ : IsStronglyMonotoneWrt φ C) (x : D) {K : Set D}
    (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K) (hx : IsPseudoOrdered φ C x)
    (hinj : ∀ t, InjOn (φ t) (omegaLimit atTop φ {x}))
    (hne : ∀ p ∈ omegaLimit atTop φ {x}, ∃ t, φ t p ≠ p) :
    IsOrderedWrt C (Subtype.val '' omegaLimit atTop φ {x}) := sorry

end Semiflow

/-! ## Layer 4: strongly monotone vector fields -/

/-- 4.1 A vector field `F` is strongly monotone on `S` with respect to `C` when two solutions in
`S` that start at distinct related points have difference interior to `C` at all later times. -/
def IsStronglyMonotoneOn (F : E → E) (C S : Set E) : Prop :=
  ∀ (u v : ℝ → E) (T : ℝ), 0 < T →
    IsIntegralCurveOn u (fun _ ↦ F) (Icc 0 T) → IsIntegralCurveOn v (fun _ ↦ F) (Icc 0 T) →
    MapsTo u (Icc 0 T) S → MapsTo v (Icc 0 T) S → u 0 ≠ v 0 → u 0 - v 0 ∈ C →
    ∀ t ∈ Ioc 0 T, u t - v t ∈ interior C

/-- 4.2 (Sánchez, Definition 6.) A continuously differentiable field `F` is `C`-cooperative on
`S` when, along any two solutions `u`, `v` in `S`, possibly equal, the linear equation
`w' = A(t) w` with `A(t)` the average of the derivative of `F` over the segment from `v t` to
`u t` carries nonzero vectors of `C` into the interior of `C` at all later times. -/
def IsCooperativeOn [FiniteDimensional ℝ E] (F : E → E) (C S : Set E) : Prop :=
  ∀ (u v w : ℝ → E) (T : ℝ), 0 < T →
    IsIntegralCurveOn u (fun _ ↦ F) (Icc 0 T) → IsIntegralCurveOn v (fun _ ↦ F) (Icc 0 T) →
    MapsTo u (Icc 0 T) S → MapsTo v (Icc 0 T) S →
    (∀ t ∈ Icc 0 T, HasDerivWithinAt w
      ((∫ s in (0 : ℝ)..1, fderiv ℝ F (v t + s • (u t - v t))) (w t)) (Icc 0 T) t) →
    w 0 ∈ C → w 0 ≠ 0 → ∀ t ∈ Ioc 0 T, w t ∈ interior C

/-- 4.2 (Sánchez, Proposition 1.) A cooperative field is strongly monotone. -/
theorem IsCooperativeOn.isStronglyMonotoneOn [FiniteDimensional ℝ E] {F : E → E} {C S : Set E}
    (hS : IsOpen S) (hconv : Convex ℝ S) (hF : ContDiffOn ℝ 1 F S)
    (hcoop : IsCooperativeOn F C S) : IsStronglyMonotoneOn F C S := sorry

/-- 4.2 (Sánchez, §3.) Along a solution of a cooperative field, a nonzero velocity in `C` is
interior to `C` at all later times. -/
theorem IsCooperativeOn.mem_interior_of_mem [FiniteDimensional ℝ E] {F : E → E} {C S : Set E}
    (hS : IsOpen S) (hconv : Convex ℝ S) (hF : ContDiffOn ℝ 1 F S)
    (hcoop : IsCooperativeOn F C S) {γ : ℝ → E} (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0))
    (hγS : ∀ t, 0 ≤ t → γ t ∈ S) {τ : ℝ} (hτ : 0 ≤ τ) (hmem : F (γ τ) ∈ C)
    (hne : F (γ τ) ≠ 0) {t : ℝ} (ht : τ < t) : F (γ t) ∈ interior C := sorry

/-- 4.2 (Sánchez, Proposition 7.) The pointwise criterion for quadratic cones: if the derivative
of `F` is negative for the bilinear form of `Q` on the null cone of `Q`, then `F` is cooperative
with respect to `{x | Q x ≤ 0}`. -/
theorem isCooperativeOn_of_polar_neg [FiniteDimensional ℝ E] (Q : QuadraticForm ℝ E)
    {W H : Submodule ℝ E} (hWH : IsCompl W H) (hW : ∀ w ∈ W, w ≠ 0 → Q w < 0)
    (hH : ∀ h ∈ H, h ≠ 0 → 0 < Q h) {S : Set E} (hS : IsOpen S) (hconv : Convex ℝ S)
    {F : E → E} (hF : ContDiffOn ℝ 1 F S)
    (hneg : ∀ x ∈ S, ∀ ξ : E, ξ ≠ 0 → Q ξ = 0 → QuadraticMap.polar Q ξ (fderiv ℝ F x ξ) < 0) :
    IsCooperativeOn F {x | Q x ≤ 0} S := sorry

/-- 4.2 (Feng–Wang–Wu, Proposition 6.1.) The quadratic-cone criterion. `QuadraticMap.polar Q` is
twice the bilinear form of `Q`, which does not affect the sign condition. -/
theorem isStronglyMonotoneOn_of_polar_neg [FiniteDimensional ℝ E] (Q : QuadraticForm ℝ E)
    {W H : Submodule ℝ E} (hWH : IsCompl W H) (hW : ∀ w ∈ W, w ≠ 0 → Q w < 0)
    (hH : ∀ h ∈ H, h ≠ 0 → 0 < Q h) {S : Set E} {F : E → E} (hF : LocallyLipschitzOn S F)
    (c : ℝ)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, x ≠ y →
      QuadraticMap.polar Q (x - y) (F x - F y + c • (x - y)) < 0) :
    IsStronglyMonotoneOn F {x | Q x ≤ 0} S := sorry

/-- 4.3 Reduction to dimension `k`, for a globally Lipschitz field: a compact ordered invariant
set projects injectively, along a subspace `H` meeting the cone only at the origin, onto an
invariant set of a globally Lipschitz field on a complement `W ⊆ C`, and the projection conjugates
the flows. -/
theorem exists_lipschitzWith_projection_conj [FiniteDimensional ℝ E] {C : Set E} {k : ℕ}
    (hC : IsConeOfRank C k) {W H : Submodule ℝ E} (hWH : IsCompl W H)
    (hWC : (W : Set E) ⊆ C) (hHC : ∀ v ∈ H, v ∈ C → v = 0) {G : E → E} {M : NNReal}
    (hG : LipschitzWith M G) {L : Set E} (hL : IsCompact L) (hord : IsOrderedWrt C L)
    (hinv : ∀ t, TauCeti.flowOfLipschitz G hG t '' L = L) :
    ∃ (M' : NNReal) (G' : W → W) (hG' : LipschitzWith M' G'),
      InjOn (W.projectionOnto H hWH) L ∧
      (∀ a ∈ L, G' (W.projectionOnto H hWH a) = W.projectionOnto H hWH (G a)) ∧
      ∀ a ∈ L, ∀ t : ℝ, W.projectionOnto H hWH (TauCeti.flowOfLipschitz G hG t a) =
        TauCeti.flowOfLipschitz G' hG' t (W.projectionOnto H hWH a) := sorry

/-! ## Layer 5: the Poincaré–Bendixson theorem for cones of rank 2 -/

/-- 5.1 **The Poincaré–Bendixson theorem for cones of rank 2.** Let `C` be a complemented cone of
rank 2 in a finite-dimensional space and `F` a vector field, locally Lipschitz on `S`, that is
strongly monotone on `S` with respect to `C`. If a solution on `[0, ∞)` stays in a compact subset
of `S`, is pseudo-ordered, and has no zero of `F` in its ω-limit set, then that ω-limit set is the
range of a periodic solution defined on all of `ℝ`. -/
theorem exists_periodic_isIntegralCurve_range_eq [FiniteDimensional ℝ E] {C S K : Set E}
    (hC : IsConeOfRank C 2) (hcompl : IsComplementedOfRank C 2) {F : E → E}
    (hF : LocallyLipschitzOn S F) (hmono : IsStronglyMonotoneOn F C S) (hK : IsCompact K)
    (hKS : K ⊆ S) {γ : ℝ → E} (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0))
    (hγK : ∀ t, 0 ≤ t → γ t ∈ K)
    (hpo : ∃ s t, 0 ≤ s ∧ 0 ≤ t ∧ γ s ≠ γ t ∧ γ s - γ t ∈ C)
    (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    ∃ (η : ℝ → E) (T : ℝ), 0 < T ∧ IsIntegralCurve η (fun _ ↦ F) ∧ Function.Periodic η T ∧
      range η = {y | MapClusterPt y atTop γ} := sorry

/-- 5.1 The limit periodic orbit is strongly ordered. -/
theorem sub_mem_interior_of_mapClusterPt [FiniteDimensional ℝ E] {C S K : Set E}
    (hC : IsConeOfRank C 2) (hcompl : IsComplementedOfRank C 2) {F : E → E}
    (hF : LocallyLipschitzOn S F) (hmono : IsStronglyMonotoneOn F C S) (hK : IsCompact K)
    (hKS : K ⊆ S) {γ : ℝ → E} (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0))
    (hγK : ∀ t, 0 ≤ t → γ t ∈ K)
    (hpo : ∃ s t, 0 ≤ s ∧ 0 ≤ t ∧ γ s ≠ γ t ∧ γ s - γ t ∈ C)
    (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) {p q : E} (hp : MapClusterPt p atTop γ)
    (hq : MapClusterPt q atTop γ) (hpq : p ≠ q) : p - q ∈ interior C := sorry

/-- 5.2 **Sánchez's theorem.** Let `C` be a cone of rank 2 that is the closure of its interior
and whose complementary cone is `(n - 2)`-solid, and let `F` be a `C`-cooperative `C¹` field. If a
solution on `[0, ∞)` has a nonempty compact ω-limit set without zeros of `F` and its velocity
lies in `C` at some time, then that ω-limit set is the range of a periodic solution. -/
theorem exists_periodic_of_isCooperativeOn [FiniteDimensional ℝ E] {C : Set E}
    (hC : IsConeOfRank C 2) (hcl : closure (interior C) = C)
    (hsolid : IsSolidOfRank (closure Cᶜ) (finrank ℝ E - 2)) {F : E → E} (hF : ContDiff ℝ 1 F)
    (hcoop : IsCooperativeOn F C univ) {γ : ℝ → E}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0))
    (hne : {y | MapClusterPt y atTop γ}.Nonempty)
    (hcomp : IsCompact {y | MapClusterPt y atTop γ}) {τ : ℝ} (hτ : 0 ≤ τ)
    (hvel : F (γ τ) ∈ C) (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    ∃ (η : ℝ → E) (T : ℝ), 0 < T ∧ IsIntegralCurve η (fun _ ↦ F) ∧ Function.Periodic η T ∧
      range η = {y | MapClusterPt y atTop γ} := sorry

/-- 5.2 The flow form: for a flow generated by a locally Lipschitz field and strongly monotone
with respect to a complemented cone of rank 2, the ω-limit set of a bounded pseudo-ordered orbit
without equilibria is a periodic orbit. -/
theorem omegaLimit_eq_orbit [FiniteDimensional ℝ E] {C : Set E} (hC : IsConeOfRank C 2)
    (hcompl : IsComplementedOfRank C 2) (φ : Flow ℝ E) (F : E → E) (hF : LocallyLipschitz F)
    (hφ : ∀ x, IsIntegralCurve (fun t ↦ φ t x) (fun _ ↦ F))
    (hmono : ∀ x y, x ≠ y → x - y ∈ C → ∀ t : ℝ, 0 < t → φ t x - φ t y ∈ interior C) (x : E)
    (hx : Bornology.IsBounded (φ.forwardOrbit x))
    (hpo : ∃ s t : ℝ, 0 ≤ s ∧ 0 ≤ t ∧ φ s x ≠ φ t x ∧ φ s x - φ t x ∈ C)
    (h0 : ∀ y ∈ omegaLimit atTop φ {x}, F y ≠ 0) :
    ∃ y T, F y ≠ 0 ∧ 0 < T ∧ φ T y = y ∧ omegaLimit atTop φ {x} = Flow.orbit φ y := sorry

/-- 5.2 The quadratic-cone form, after R. A. Smith and Feng–Wang–Wu. -/
theorem exists_periodic_of_polar_neg [FiniteDimensional ℝ E] (Q : QuadraticForm ℝ E)
    {W H : Submodule ℝ E} (hWH : IsCompl W H) (hk : finrank ℝ W = 2)
    (hW : ∀ w ∈ W, w ≠ 0 → Q w < 0) (hH : ∀ h ∈ H, h ≠ 0 → 0 < Q h) {S K : Set E} {F : E → E}
    (hF : LocallyLipschitzOn S F) (c : ℝ)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, x ≠ y →
      QuadraticMap.polar Q (x - y) (F x - F y + c • (x - y)) < 0)
    (hK : IsCompact K) (hKS : K ⊆ S) {γ : ℝ → E}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0)) (hγK : ∀ t, 0 ≤ t → γ t ∈ K)
    (hpo : ∃ s t, 0 ≤ s ∧ 0 ≤ t ∧ γ s ≠ γ t ∧ Q (γ s - γ t) ≤ 0)
    (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    ∃ (η : ℝ → E) (T : ℝ), 0 < T ∧ IsIntegralCurve η (fun _ ↦ F) ∧ Function.Periodic η T ∧
      range η = {y | MapClusterPt y atTop γ} := sorry

end TauCetiRoadmap.ConesOfRankKAndMonotoneFlows
