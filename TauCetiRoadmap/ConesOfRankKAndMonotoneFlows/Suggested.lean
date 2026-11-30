module

public import Mathlib
public import TauCeti.Dynamics.Flow.OfLipschitz
public import TauCeti.Dynamics.Flow.ClosedOrbit

/-!
# Cones of rank k and monotone flows: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists, routes and Checks are not restated, and the forms below are suggestions, not an exhaustive
checklist.

There is no declaration "cone of rank `k`": the notions it is made of are separate (`IsConic`
of README 1.1, symmetry as the hypothesis `∀ v ∈ C, -v ∈ C`, `subspaceRank` of README 1.2), and
each theorem assumes the ones it uses. Invariance under all scalars is Mathlib's
`MulAction.IsInvariantBlock`. The phase space of a semiflow is a space `X` with a map `e : X → E`;
the relation `x ∼ y` of the README is `e x - e y ∈ C` and `x ≈ y` is `e x - e y ∈ interior C`;
no notation is introduced. A semiflow is `Flow (AddSubmonoid.nonneg ℝ) X`.

Not stated here: the API lists of README 1.1 and 1.2 beyond a few representative lemmas; the
topological form of the reduction to dimension `k` of README 4.3; and the theorem of README 5.1,
whose hypothesis (T) is stated with `HasTransversal`, a target of PoincareBendixson 5.1 that
does not exist at the pins; no stand-in for it is declared. That theorem is stated here, with
`∀ p, HasTransversal ψ (H.mkQL ∘ e ∘ Subtype.val) p`, by importing
`TauCetiRoadmap.PoincareBendixson.Suggested`, where `HasTransversal` is declared, as soon as
that module is present alongside this one. Its consequence under hypothesis (D), README 5.2,
is stated. The Tau Ceti declarations that README 1.1 asks to restate with `IsConic` are not
at the pinned revision and are not imported.
Sánchez's cooperativity
(README 4.2) is defined with `intervalIntegral` for the averaged derivative.
-/

@[expose] public section

namespace TauCetiRoadmap.ConesOfRankKAndMonotoneFlows

open Filter Set Topology Module

/-! ## Layer 1: conic sets, rank, and cones of rank `k` -/

section Conic

variable (𝕜 : Type*) {M : Type*}

/-- 1.1 A conic set: a set invariant under multiplication by positive scalars. -/
def IsConic [Zero 𝕜] [LT 𝕜] [SMul 𝕜 M] (s : Set M) : Prop :=
  ∀ c : 𝕜, 0 < c → ∀ x ∈ s, c • x ∈ s

variable {𝕜}

/-- 1.1 Over a linearly ordered field, a set is invariant under all scalars, in the sense of
Mathlib's `MulAction.IsInvariantBlock`, exactly when it is conic, symmetric, and contains `0` if
it is nonempty. -/
theorem isInvariantBlock_iff_isConic [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
    [AddCommGroup M] [Module 𝕜 M] {s : Set M} :
    MulAction.IsInvariantBlock 𝕜 s ↔
      IsConic 𝕜 s ∧ (∀ x ∈ s, -x ∈ s) ∧ (s.Nonempty → (0 : M) ∈ s) := sorry

/-- 1.1 The sets invariant under all scalars are the carriers of `SubMulAction`s. -/
theorem isInvariantBlock_iff_exists_subMulAction [SMul 𝕜 M] {s : Set M} :
    MulAction.IsInvariantBlock 𝕜 s ↔ ∃ p : SubMulAction 𝕜 M, (p : Set M) = s := sorry

/-- 1.1 The carrier of a convex cone is conic. -/
theorem _root_.ConvexCone.isConic [Semiring 𝕜] [PartialOrder 𝕜] [AddCommMonoid M] [Module 𝕜 M]
    (K : ConvexCone 𝕜 M) : IsConic 𝕜 (K : Set M) := sorry

/-- 1.1 The closure of a conic set in a real topological vector space is conic. -/
theorem IsConic.closure [AddCommGroup M] [Module ℝ M] [TopologicalSpace M] [ContinuousSMul ℝ M]
    {s : Set M} (h : IsConic ℝ s) : IsConic ℝ (closure s) := sorry

/-- 1.1 The interior of a conic set in a real topological vector space is conic. -/
theorem IsConic.interior [AddCommGroup M] [Module ℝ M] [TopologicalSpace M]
    [ContinuousSMul ℝ M] {s : Set M} (h : IsConic ℝ s) : IsConic ℝ (interior s) := sorry

/-- 1.1 A nonempty closed conic set in a real topological vector space contains `0`. -/
theorem IsConic.zero_mem [AddCommGroup M] [Module ℝ M] [TopologicalSpace M]
    [ContinuousSMul ℝ M] {s : Set M} (h : IsConic ℝ s) (hs : IsClosed s) (hne : s.Nonempty) :
    (0 : M) ∈ s := sorry

/-- 1.1 The sublevel set `{x | Q x ≤ 0}` of a real quadratic form is invariant under all
scalars. -/
theorem isInvariantBlock_setOf_quadraticForm_nonpos [AddCommGroup M] [Module ℝ M]
    (Q : QuadraticForm ℝ M) : MulAction.IsInvariantBlock ℝ {x | Q x ≤ 0} := sorry

end Conic

section Rank

variable (𝕜 : Type*) {M : Type*} [DivisionRing 𝕜] [AddCommGroup M] [Module 𝕜 M]

/-- 1.2 The rank of a set: the supremum of the dimensions of the linear subspaces it contains. -/
noncomputable def subspaceRank (s : Set M) : Cardinal :=
  ⨆ W : {W : Submodule 𝕜 M // (W : Set M) ⊆ s}, Module.rank 𝕜 W.1

variable {𝕜}

/-- 1.2 A subspace inside `s` has rank at most the rank of `s`. -/
theorem le_subspaceRank {s : Set M} {W : Submodule 𝕜 M} (h : (W : Set M) ⊆ s) :
    Module.rank 𝕜 W ≤ subspaceRank 𝕜 s := sorry

/-- 1.2 The rank is monotone. -/
theorem subspaceRank_mono {s t : Set M} (h : s ⊆ t) : subspaceRank 𝕜 s ≤ subspaceRank 𝕜 t :=
  sorry

/-- 1.2 The rank of a subspace is its dimension. -/
theorem subspaceRank_coe (W : Submodule 𝕜 M) : subspaceRank 𝕜 (W : Set M) = Module.rank 𝕜 W :=
  sorry

/-- 1.2 A finite rank is attained. -/
theorem exists_finrank_eq_of_subspaceRank_eq {s : Set M} {k : ℕ} (h : subspaceRank 𝕜 s = k)
    (h0 : (0 : M) ∈ s) :
    ∃ W : Submodule 𝕜 M, (W : Set M) ⊆ s ∧ FiniteDimensional 𝕜 W ∧ finrank 𝕜 W = k := sorry

end Rank

/-- 1.2 The rank is invariant under injective linear maps between modules in one universe. -/
theorem subspaceRank_image_of_injective.{u} {𝕜 : Type*} {M N : Type u} [DivisionRing 𝕜]
    [AddCommGroup M] [Module 𝕜 M] [AddCommGroup N] [Module 𝕜 N] (f : M →ₗ[𝕜] N)
    (hf : Function.Injective f) (s : Set M) :
    subspaceRank 𝕜 (f '' s) = subspaceRank 𝕜 s := sorry

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- 1.3 A `k`-solid set: some subspace of dimension `k` lies, apart from the origin, in the
interior. -/
def IsSolidOfRank (C : Set E) (k : ℕ) : Prop :=
  ∃ W : Submodule ℝ E, FiniteDimensional ℝ W ∧ finrank ℝ W = k ∧
    ∀ v ∈ W, v ≠ 0 → v ∈ interior C

/-- 1.3 A complemented set: some closed subspace of codimension `k` meets it only at the
origin. -/
def IsComplementedOfRank (C : Set E) (k : ℕ) : Prop :=
  ∃ H : Submodule ℝ E, IsClosed (H : Set E) ∧ FiniteDimensional ℝ (E ⧸ H) ∧
    finrank ℝ (E ⧸ H) = k ∧ ∀ v ∈ H, v ∈ C → v = 0

/-- Conventions. A set is ordered with respect to `C` when all differences of its points lie in
`C`. -/
def IsOrderedWrt {G : Type*} [Sub G] (C : Set G) (S : Set G) : Prop :=
  ∀ a ∈ S, ∀ b ∈ S, a - b ∈ C

/-- 1.3 A complemented set of rank `k` has rank at most `k`. -/
theorem IsComplementedOfRank.subspaceRank_le {C : Set E} {k : ℕ}
    (h : IsComplementedOfRank C k) : subspaceRank ℝ C ≤ k := sorry

/-- 1.3 A subspace inside a set `C` whose dimension is the codimension of a subspace `H` that
meets `C` only at the origin is a complement of `H`. -/
theorem isCompl_of_subset_of_forall_mem_eq_zero {V : Type*} [AddCommGroup V] [Module ℝ V]
    {C : Set V} {W H : Submodule ℝ V} [FiniteDimensional ℝ W] [FiniteDimensional ℝ (V ⧸ H)]
    (hdim : finrank ℝ W = finrank ℝ (V ⧸ H)) (hWC : (W : Set V) ⊆ C)
    (hHC : ∀ v ∈ H, v ∈ C → v = 0) : IsCompl W H := sorry

/-- 1.3 In finite dimension the complementary cone `closure Cᶜ` is `(n - k)`-solid exactly when
the closure of the interior of `C` is complemented of rank `k`. -/
theorem isSolidOfRank_closure_compl_iff [FiniteDimensional ℝ E] {C : Set E} {k : ℕ}
    (hk : k ≤ finrank ℝ E) :
    IsSolidOfRank (closure Cᶜ) (finrank ℝ E - k) ↔
      IsComplementedOfRank (closure (interior C)) k := sorry

/-- 1.3 Complementedness is antitone in the set. -/
theorem IsComplementedOfRank.mono {C D : Set E} {k : ℕ} (h : IsComplementedOfRank D k)
    (hCD : C ⊆ D) : IsComplementedOfRank C k := sorry

/-- 1.3 A set is complemented of rank `k` exactly when some continuous linear surjection onto a
space of dimension `k` vanishes on it only at the origin. -/
theorem isComplementedOfRank_iff_exists_continuousLinearMap {C : Set E} {k : ℕ} :
    IsComplementedOfRank C k ↔
      ∃ Θ : E →L[ℝ] EuclideanSpace ℝ (Fin k),
        Function.Surjective Θ ∧ ∀ v ∈ C, Θ v = 0 → v = 0 := sorry

/-- 1.3 A conic symmetric proper subset of a space of dimension `k + 1` is complemented of
rank `k`. -/
theorem IsConic.isComplementedOfRank_of_ne_univ [FiniteDimensional ℝ E]
    {C : Set E} {k : ℕ} (hC : IsConic ℝ C) (hneg : ∀ v ∈ C, -v ∈ C) (hne : C ≠ univ)
    (hk : finrank ℝ E = k + 1) : IsComplementedOfRank C k := sorry

/-- 1.3 In finite dimension, a continuous linear map that vanishes on a closed conic set only at
the origin is bounded below on it. This is applied to the quotient map by `H`. -/
theorem exists_pos_le_norm_map_of_isConic [FiniteDimensional ℝ E] {C : Set E}
    (hC : IsClosed C) (hcone : IsConic ℝ C) {G : Type*} [NormedAddCommGroup G]
    [NormedSpace ℝ G] (Θ : E →L[ℝ] G) (hΘ : ∀ v ∈ C, Θ v = 0 → v = 0) :
    ∃ m : ℝ, 0 < m ∧ ∀ v ∈ C, m * ‖v‖ ≤ ‖Θ v‖ := sorry

/-- 1.4 For a closed salient convex cone `K` with a nonzero element, the set `K ∪ -K` has
rank 1. -/
theorem subspaceRank_union_neg (K : ConvexCone ℝ E) (hcl : IsClosed (K : Set E))
    (hs : K.Salient) (hne : ∃ v ∈ K, v ≠ 0) :
    subspaceRank ℝ ((K : Set E) ∪ -(K : Set E)) = 1 := sorry

/-- 1.4 A quadratic form that is negative definite on a subspace `W` of dimension `k` and
positive definite on a complement `H` has a sublevel set `{x | Q x ≤ 0}` of rank `k` that is
`k`-solid and complemented of rank `k`. -/
theorem subspaceRank_setOf_quadraticForm_nonpos [FiniteDimensional ℝ E] (Q : QuadraticForm ℝ E)
    {W H : Submodule ℝ E} (hWH : IsCompl W H) {k : ℕ} (hk : finrank ℝ W = k)
    (hW : ∀ w ∈ W, w ≠ 0 → Q w < 0) (hH : ∀ h ∈ H, h ≠ 0 → 0 < Q h) :
    subspaceRank ℝ {x | Q x ≤ 0} = k ∧ IsSolidOfRank {x | Q x ≤ 0} k ∧
      IsComplementedOfRank {x | Q x ≤ 0} k := sorry

/-! ## Layer 2: monotone semiflows -/

section Semiflow

variable {X G : Type*} [TopologicalSpace X] [AddGroup G] [TopologicalSpace G]

/-- 2.1 A flow is monotone with respect to `C` through `e` when it preserves the relation
`e x - e y ∈ C`. -/
def IsMonotoneWrt {τ : Type*} [TopologicalSpace τ] [AddZero τ] (φ : Flow τ X) (e : X → G)
    (C : Set G) : Prop :=
  ∀ x y, e x - e y ∈ C → ∀ t, e (φ t x) - e (φ t y) ∈ C

/-- 2.1 A flow is strongly monotone with respect to `C` through `e` when it carries two distinct
related points, after any positive time, to points whose difference is interior to `C`. -/
def IsStronglyMonotoneWrt {τ : Type*} [TopologicalSpace τ] [AddZero τ] [LT τ] (φ : Flow τ X)
    (e : X → G) (C : Set G) : Prop :=
  ∀ x y, x ≠ y → e x - e y ∈ C → ∀ t, 0 < t → e (φ t x) - e (φ t y) ∈ interior C

/-- 2.2 A point is pseudo-ordered when two distinct points of its forward orbit are related. -/
def IsPseudoOrdered {τ : Type*} [TopologicalSpace τ] [AddZero τ] (φ : Flow τ X) (e : X → G)
    (C : Set G) (x : X) : Prop :=
  ∃ s t, φ s x ≠ φ t x ∧ e (φ s x) - e (φ t x) ∈ C

variable {φ : Flow (AddSubmonoid.nonneg ℝ) X} {e : X → G} {C : Set G}

/-- 2.1 A strongly monotone semiflow is monotone, for every set `C`. -/
theorem IsStronglyMonotoneWrt.isMonotoneWrt (hφ : IsStronglyMonotoneWrt φ e C) :
    IsMonotoneWrt φ e C := sorry

/-- 2.1 Strong monotonicity with respect to a closed set passes to the closure of its
interior. -/
theorem IsStronglyMonotoneWrt.closure_interior (hφ : IsStronglyMonotoneWrt φ e C)
    (hC : IsClosed C) : IsStronglyMonotoneWrt φ e (closure (interior C)) := sorry

/-- 2.2 A pseudo-ordered point of a strongly monotone semiflow is pseudo-ordered with respect to
the closure of the interior. -/
theorem IsPseudoOrdered.closure_interior [T2Space X] (hφ : IsStronglyMonotoneWrt φ e C) {x : X}
    (hx : IsPseudoOrdered φ e C x) : IsPseudoOrdered φ e (closure (interior C)) x := sorry

variable [T2Space X] [T2Space G] [IsTopologicalAddGroup G]

/-- 2.2 (Feng–Wang–Wu, Theorem D.) The ω-limit set of a point that is not pseudo-ordered is
unordered. -/
theorem IsStronglyMonotoneWrt.sub_notMem_of_not_isPseudoOrdered
    (hφ : IsStronglyMonotoneWrt φ e C) (he : Continuous e) (hC : IsClosed C)
    (hneg : ∀ v ∈ C, -v ∈ C) (x : X) (hx : ¬ IsPseudoOrdered φ e C x) :
    (omegaLimit atTop φ {x}).Pairwise fun p q ↦ e p - e q ∉ C := sorry

/-! ## Layer 3: the order structure of limit sets -/

/-- 3.2 (Feng–Wang–Wu, Theorem A.) Let `x` be a pseudo-ordered point of a strongly monotone
semiflow, and `ψ` a flow on `ω(x)` that agrees with the semiflow at nonnegative times. Then the
closure of the `ψ`-orbit of every point of `ω(x)` is ordered. -/
theorem IsStronglyMonotoneWrt.isOrderedWrt_closure_orbit
    (hφ : IsStronglyMonotoneWrt φ e C) (he : Continuous e) (hC : IsClosed C)
    (hneg : ∀ v ∈ C, -v ∈ C) (x : X) (hx : IsPseudoOrdered φ e C x)
    (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : X) = φ t p)
    (p : omegaLimit atTop φ {x}) :
    IsOrderedWrt C ((e ∘ Subtype.val) '' closure (ψ.orbit p)) := sorry

/-- 3.3 (Feng–Wang–Wu, Theorem B.) Under the hypotheses of Theorem A, for a precompact forward
orbit, either `ω(x)` is ordered, or it is unordered and consists of equilibria, or it has a
nonempty closed proper ordered invariant subset `B` containing the α-limit set and the ω-limit
set under `ψ` of every point outside `B`, and those α-limit sets consist of equilibria. -/
theorem IsStronglyMonotoneWrt.omegaLimit_trichotomy
    (hφ : IsStronglyMonotoneWrt φ e C) (he : Continuous e) (hC : IsClosed C)
    (hneg : ∀ v ∈ C, -v ∈ C) (x : X) {K : Set X} (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K)
    (hx : IsPseudoOrdered φ e C x) (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : X) = φ t p) :
    IsOrderedWrt C (e '' omegaLimit atTop φ {x}) ∨
    (((omegaLimit atTop φ {x}).Pairwise fun p q ↦ e p - e q ∉ C) ∧ ∀ p (t : ℝ), ψ t p = p) ∨
    ∃ B : Set (omegaLimit atTop φ {x}),
      IsOrderedWrt C ((e ∘ Subtype.val) '' B) ∧
      IsInvariant ψ B ∧ B.Nonempty ∧ IsClosed B ∧ B ≠ univ ∧
      ∀ p ∉ B, omegaLimit atBot ψ {p} ⊆ B ∧ omegaLimit atTop ψ {p} ⊆ B ∧
        ∀ q ∈ omegaLimit atBot ψ {p}, ∀ t : ℝ, ψ t q = q := sorry

/-- 3.3 (Feng–Wang–Wu, corollary of Theorem B.) Under the hypotheses of Theorem B, the ω-limit
set is ordered as soon as it contains no equilibrium. -/
theorem IsStronglyMonotoneWrt.isOrderedWrt_omegaLimit
    (hφ : IsStronglyMonotoneWrt φ e C) (he : Continuous e) (hC : IsClosed C)
    (hneg : ∀ v ∈ C, -v ∈ C) (x : X) {K : Set X} (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K)
    (hx : IsPseudoOrdered φ e C x) (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : X) = φ t p)
    (hne : ∀ p, ∃ t, ψ t p ≠ p) :
    IsOrderedWrt C (e '' omegaLimit atTop φ {x}) := sorry

end Semiflow

/-! ## Layer 4: strongly monotone vector fields -/

/-- 4.1 A vector field `F` is strongly monotone on `S` with respect to `C` when two solutions in
`S` that start at distinct related points have difference interior to `C` at all later times. -/
def IsStronglyMonotoneOn (F : E → E) (C S : Set E) : Prop :=
  ∀ (u v : ℝ → E) (T : ℝ), 0 < T →
    IsIntegralCurveOn u (fun _ ↦ F) (Icc 0 T) → IsIntegralCurveOn v (fun _ ↦ F) (Icc 0 T) →
    MapsTo u (Icc 0 T) S → MapsTo v (Icc 0 T) S → u 0 ≠ v 0 → u 0 - v 0 ∈ C →
    ∀ t ∈ Ioc 0 T, u t - v t ∈ interior C

/-- 4.2 (Sánchez, Definition 6.) A field `F` is `C`-cooperative on `S` when, along any two
solutions `u`, `v` in `S`, possibly equal, the linear equation `w' = A(t) w` with `A(t)` the
average of the derivative of `F` over the segment from `v t` to `u t` carries nonzero vectors of
`C` into the interior of `C` at all later times. -/
def IsCooperativeOn (F : E → E) (C S : Set E) : Prop :=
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
    (hS : IsOpen S) (hF : ContDiffOn ℝ 1 F S) (hcoop : IsCooperativeOn F C S) {γ : ℝ → E}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0)) (hγS : MapsTo γ (Ici 0) S) {τ : ℝ}
    (hτ : 0 ≤ τ) (hmem : F (γ τ) ∈ C) (hne : F (γ τ) ≠ 0) {t : ℝ} (ht : τ < t) :
    F (γ t) ∈ interior C := sorry

/-- 4.2 (Sánchez, Proposition 7.) The pointwise criterion for quadratic cones: if the derivative
of `F` is negative for the bilinear form of `Q` on the null cone of `Q`, then `F` is cooperative
with respect to `{x | Q x ≤ 0}`. -/
theorem isCooperativeOn_of_polar_neg_of_eq_zero [FiniteDimensional ℝ E] (Q : QuadraticForm ℝ E)
    {S : Set E} (hS : IsOpen S) (hconv : Convex ℝ S) {F : E → E} (hF : ContDiffOn ℝ 1 F S)
    (hneg : ∀ x ∈ S, ∀ ξ : E, ξ ≠ 0 → Q ξ = 0 → QuadraticMap.polar Q ξ (fderiv ℝ F x ξ) < 0) :
    IsCooperativeOn F {x | Q x ≤ 0} S := sorry

/-- 4.2 (Feng–Wang–Wu, Proposition 6.1.) The quadratic-cone criterion. `QuadraticMap.polar Q` is
twice the bilinear form of `Q`, which does not affect the sign condition. -/
theorem isStronglyMonotoneOn_of_polar_neg [FiniteDimensional ℝ E] (Q : QuadraticForm ℝ E)
    {S : Set E} {F : E → E} (c : ℝ)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, x ≠ y →
      QuadraticMap.polar Q (x - y) (F x - F y + c • (x - y)) < 0) :
    IsStronglyMonotoneOn F {x | Q x ≤ 0} S := sorry

/-- 4.3 Reduction to dimension `k`, for a globally Lipschitz field: an ordered invariant set
projects injectively, by the quotient map along a closed subspace `H` meeting the closed conic
set `C` only at the origin, onto an invariant set of a globally Lipschitz field on the quotient,
and the projection conjugates the flows. -/
theorem exists_lipschitzWith_mkQL_conj [FiniteDimensional ℝ E] {C : Set E} (hC : IsClosed C)
    (hcone : IsConic ℝ C) {H : Submodule ℝ E} [IsClosed (H : Set E)]
    (hHC : ∀ v ∈ H, v ∈ C → v = 0) {G : E → E} {M : NNReal} (hG : LipschitzWith M G)
    {L : Set E} (hord : IsOrderedWrt C L)
    (hinv : ∀ t, TauCeti.flowOfLipschitz G hG t '' L = L) :
    ∃ (M' : NNReal) (G' : E ⧸ H → E ⧸ H) (hG' : LipschitzWith M' G'),
      InjOn H.mkQL L ∧ (∀ a ∈ L, G' (H.mkQL a) = H.mkQL (G a)) ∧
      ∀ a ∈ L, ∀ t : ℝ, H.mkQL (TauCeti.flowOfLipschitz G hG t a) =
        TauCeti.flowOfLipschitz G' hG' t (H.mkQL a) := sorry

/-! ## Layer 5: the Poincaré–Bendixson theorem for cones of rank 2 -/

/-- 5.2 The Poincaré–Bendixson theorem for cones of rank 2 in the form under hypothesis (D), for
semiflows with differentiable limit orbits; the primary form, README 5.1, assumes transversals
instead. Let `C` be closed,
conic and symmetric in a real normed space, with the closure of its interior complemented of
rank 2 (as it is when `C` is), and let a semiflow on a Hausdorff space `X` be strongly monotone
with respect to `C` through a continuous map `e : X → E` that is injective on the closure of the
forward orbit of `x`. Let `x` be pseudo-ordered with precompact forward orbit and `ψ` a flow on
`ω(x)` extending the semiflow. If the orbits of `ψ` are differentiable through `e` with a
continuous velocity `v` that has no zero, then `ω(x)` is a single periodic orbit of `ψ`, and it is
strongly ordered. -/
theorem IsStronglyMonotoneWrt.exists_minimalPeriod_pos_orbit_eq_univ_of_hasDerivAt {X : Type*}
    [TopologicalSpace X] [T2Space X] {φ : Flow (AddSubmonoid.nonneg ℝ) X} {e : X → E}
    {C : Set E} (hφ : IsStronglyMonotoneWrt φ e C) (he : Continuous e) (hC : IsClosed C)
    (hcone : IsConic ℝ C) (hneg : ∀ v ∈ C, -v ∈ C)
    (hcompl : IsComplementedOfRank (closure (interior C)) 2)
    (x : X) {K : Set X} (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K)
    (hinj : InjOn e (closure (range fun t ↦ φ t x)))
    (hx : IsPseudoOrdered φ e C x) (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : X) = φ t p)
    (v : omegaLimit atTop φ {x} → E) (hv : Continuous v)
    (hderiv : ∀ p : omegaLimit atTop φ {x}, HasDerivAt (fun s ↦ e (ψ s p : X)) (v p) 0)
    (hv0 : ∀ p, v p ≠ 0) :
    (∃ p : omegaLimit atTop φ {x}, 0 < ψ.minimalPeriod p ∧ ψ.orbit p = univ) ∧
      (omegaLimit atTop φ {x}).Pairwise fun p q ↦ e p - e q ∈ interior C := sorry

/-- 5.3 **The Poincaré–Bendixson theorem for cones of rank 2**, for vector fields. Let `C` be
closed, conic and symmetric in a finite-dimensional space, with the closure of its interior
complemented of rank 2 (as it is when `C` is, or when `closure Cᶜ` is `(n - 2)`-solid), and `F` a
vector field, locally Lipschitz on `S`, that is strongly monotone on `S` with respect to `C`. If
a solution on `[0, ∞)` stays in a compact subset of `S`, is pseudo-ordered, and has no zero of `F`
in its ω-limit set, then that ω-limit set is the range of a periodic solution defined on all of
`ℝ`. -/
theorem IsStronglyMonotoneOn.exists_periodic_isIntegralCurve_range_eq [FiniteDimensional ℝ E]
    {C S K : Set E} {F : E → E} (hmono : IsStronglyMonotoneOn F C S) (hC : IsClosed C)
    (hcone : IsConic ℝ C) (hneg : ∀ v ∈ C, -v ∈ C)
    (hcompl : IsComplementedOfRank (closure (interior C)) 2)
    (hF : LocallyLipschitzOn S F) (hK : IsCompact K) (hKS : K ⊆ S) {γ : ℝ → E}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0)) (hγK : MapsTo γ (Ici 0) K)
    (hpo : ∃ s t, 0 ≤ s ∧ 0 ≤ t ∧ γ s ≠ γ t ∧ γ s - γ t ∈ C)
    (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    ∃ (η : ℝ → E) (T : ℝ), 0 < T ∧ IsIntegralCurve η (fun _ ↦ F) ∧ Function.Periodic η T ∧
      range η = {y | MapClusterPt y atTop γ} := sorry

/-- 5.3 The limit set is strongly ordered; of `C` only closedness and symmetry are used. -/
theorem IsStronglyMonotoneOn.sub_mem_interior_of_mapClusterPt [FiniteDimensional ℝ E]
    {C S K : Set E} {F : E → E} (hmono : IsStronglyMonotoneOn F C S) (hC : IsClosed C)
    (hneg : ∀ v ∈ C, -v ∈ C) (hF : LocallyLipschitzOn S F) (hK : IsCompact K) (hKS : K ⊆ S)
    {γ : ℝ → E} (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0)) (hγK : MapsTo γ (Ici 0) K)
    (hpo : ∃ s t, 0 ≤ s ∧ 0 ≤ t ∧ γ s ≠ γ t ∧ γ s - γ t ∈ C)
    (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    {y | MapClusterPt y atTop γ}.Pairwise fun p q ↦ p - q ∈ interior C := sorry

/-- 5.4 **Sánchez's theorem.** Let `C` be closed, conic and symmetric with `(n - 2)`-solid
complementary cone, and let `F` be a `C`-cooperative `C¹` field.
If a solution on `[0, ∞)` has a nonempty compact ω-limit set without zeros of `F` and its
velocity lies in `C` at some time, then that ω-limit set is the range of a periodic solution. -/
theorem IsCooperativeOn.exists_periodic [FiniteDimensional ℝ E] {C : Set E} {F : E → E}
    (hcoop : IsCooperativeOn F C univ) (hC : IsClosed C) (hcone : IsConic ℝ C)
    (hneg : ∀ v ∈ C, -v ∈ C) (h2 : 2 ≤ finrank ℝ E)
    (hsolid : IsSolidOfRank (closure Cᶜ) (finrank ℝ E - 2)) (hF : ContDiff ℝ 1 F) {γ : ℝ → E}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0))
    (hne : {y | MapClusterPt y atTop γ}.Nonempty)
    (hcomp : IsCompact {y | MapClusterPt y atTop γ}) {τ : ℝ} (hτ : 0 ≤ τ)
    (hvel : F (γ τ) ∈ C) (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    ∃ (η : ℝ → E) (T : ℝ), 0 < T ∧ IsIntegralCurve η (fun _ ↦ F) ∧ Function.Periodic η T ∧
      range η = {y | MapClusterPt y atTop γ} := sorry

/-- 5.4 The flow form: for a flow generated by a locally Lipschitz field and strongly monotone
with respect to a closed conic symmetric set complemented of rank 2, the ω-limit set of a
bounded pseudo-ordered orbit without zeros of the field is a periodic orbit. -/
theorem IsStronglyMonotoneWrt.omegaLimit_eq_orbit [FiniteDimensional ℝ E] {C : Set E}
    (φ : Flow ℝ E) (hmono : IsStronglyMonotoneWrt φ.restrictNonneg id C) (hC : IsClosed C)
    (hcone : IsConic ℝ C) (hneg : ∀ v ∈ C, -v ∈ C)
    (hcompl : IsComplementedOfRank (closure (interior C)) 2) (F : E → E)
    (hF : LocallyLipschitz F) (hφ : ∀ x, IsIntegralCurve (fun t ↦ φ t x) (fun _ ↦ F)) (x : E)
    (hx : Bornology.IsBounded (φ.forwardOrbit x))
    (hpo : IsPseudoOrdered φ.restrictNonneg id C x)
    (h0 : ∀ y ∈ omegaLimit atTop φ {x}, F y ≠ 0) :
    ∃ y, 0 < φ.minimalPeriod y ∧ omegaLimit atTop φ {x} = Flow.orbit φ y := sorry

/-- 5.4 The quadratic-cone form, after R. A. Smith and Feng–Wang–Wu. -/
theorem _root_.QuadraticForm.exists_periodic_of_polar_neg [FiniteDimensional ℝ E]
    (Q : QuadraticForm ℝ E) {W H : Submodule ℝ E} (hWH : IsCompl W H) (hk : finrank ℝ W = 2)
    (hW : ∀ w ∈ W, w ≠ 0 → Q w < 0) (hH : ∀ h ∈ H, h ≠ 0 → 0 < Q h) {S K : Set E} {F : E → E}
    (hF : LocallyLipschitzOn S F) (c : ℝ)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, x ≠ y →
      QuadraticMap.polar Q (x - y) (F x - F y + c • (x - y)) < 0)
    (hK : IsCompact K) (hKS : K ⊆ S) {γ : ℝ → E}
    (hγ : IsIntegralCurveOn γ (fun _ ↦ F) (Ici 0)) (hγK : MapsTo γ (Ici 0) K)
    (hpo : ∃ s t, 0 ≤ s ∧ 0 ≤ t ∧ γ s ≠ γ t ∧ Q (γ s - γ t) ≤ 0)
    (h0 : ∀ y, MapClusterPt y atTop γ → F y ≠ 0) :
    ∃ (η : ℝ → E) (T : ℝ), 0 < T ∧ IsIntegralCurve η (fun _ ↦ F) ∧ Function.Periodic η T ∧
      range η = {y | MapClusterPt y atTop γ} := sorry

end TauCetiRoadmap.ConesOfRankKAndMonotoneFlows
