import Mathlib

/-!
# The Michal–Bastiani calculus on locally convex spaces: suggested statements

This file is not the roadmap: the roadmap is `README.md`, and this file is not an exhaustive
checklist. It states, against the pinned Mathlib and each with `sorry`, the definitions the README
introduces and a selection of its theorems. The README's other targets (the remaining API of each
definition, permanence properties, corollaries and Checks) are stated there in prose.

Names are the README's with `TauCetiRoadmap.BastianiCalculus` in place of `TauCeti`: the README's
`TauCeti.LC.ContDiffOn` is `LC.ContDiffOn` here, and its `TauCeti.IsLocallyConvexSet` is
`IsLocallyConvexSet`. Theorems the README places in a namespace of Mathlib (`Convex.`,
`HasFTaylorSeriesUpToOn.`, `ContDiffWithinAt.`) carry that prefix below this file's namespace.

Conventions (README, Conventions): `𝕜` is `ℝ` or `ℂ` (`[RCLike 𝕜]`, `open scoped ComplexOrder`); a
topological vector space is `[IsTopologicalAddGroup E] [ContinuousSMul 𝕜 E]`; locally convex is
Mathlib's `PolynormableSpace 𝕜 E`, and Hausdorffness is an explicit `[T2Space E]`; orders of
differentiability are `n : ℕ∞`.

The file imports only Mathlib. The Tau Ceti declarations the README builds on
(`TauCeti.polynormableSpace_iff_locallyConvexSpace`,
`TauCeti.instSeparatingDualOfLocallyConvexSpace`) are not restated, nor is Mathlib's
`convex_RCLike_iff_convex_real`, which is README §0.1's comparison of convexity over `𝕜` and
over `ℝ`. Where the README registers a class-valued statement as an instance, it is a theorem
here.

Not stated here, each for a missing carrier: README §1.3's equivalence with Banach disks
(`IsBanachDisk`, LocallyConvexDuality §1.4, is not in the pinned libraries); §5.5's topology on
the spaces of `C^ℓ` maps and their exponential law (the compact-open `C^ℓ` topology on
`LC.ContDiffMapOn` is a construction of the README, not a declaration of the pinned libraries).
Not stated here although statable: §2.4's statement on curves, §3.2's higher-order form,
§§3.4–3.5 beyond products and multilinear maps, §5.4 beyond the two comparisons with `C^n` maps,
and the Checks of the README other than those of §§4.1 and 6.2.
-/

noncomputable section

namespace TauCetiRoadmap.BastianiCalculus

open Filter Topology Uniformity Set Function
open scoped ComplexOrder ContDiff

variable {𝕜 : Type*} [RCLike 𝕜]

/-! ## Layer 0: locally convex preliminaries -/

section Preliminaries

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [TopologicalSpace E]

/-- A Hausdorff locally convex space over `ℝ` or `ℂ` has a separating dual, without a real
structure in the hypotheses (README §0.1). -/
theorem separatingDual_of_polynormableSpace [IsTopologicalAddGroup E] [ContinuousSMul 𝕜 E]
    [PolynormableSpace 𝕜 E] [T2Space E] : SeparatingDual 𝕜 E := by
  sorry

variable (𝕜) in
/-- A *locally convex subset*: every point has a convex neighbourhood in the set [GN26, 1.4.1]
(README §0.2). -/
def IsLocallyConvexSet (s : Set E) : Prop :=
  ∀ x ∈ s, ∃ t ⊆ s, t ∈ 𝓝[s] x ∧ Convex 𝕜 t

/-- A sanity check of the definition, by unfolding it: a convex set is its own convex
neighbourhood at each of its points (README §0.2). -/
theorem Convex.isLocallyConvexSet {s : Set E} (hs : Convex 𝕜 s) : IsLocallyConvexSet 𝕜 s :=
  fun _ _ => ⟨s, Subset.rfl, self_mem_nhdsWithin, hs⟩

/-- Open sets are locally convex: points have bases of convex neighbourhoods (README §0.2). -/
theorem IsOpen.isLocallyConvexSet [IsTopologicalAddGroup E] [ContinuousSMul 𝕜 E]
    [PolynormableSpace 𝕜 E] {s : Set E} (hs : IsOpen s) : IsLocallyConvexSet 𝕜 s := by
  sorry

/-- Locally convex sets stay locally convex under intersection with an open set (README §0.2). -/
theorem IsLocallyConvexSet.inter_isOpen [IsTopologicalAddGroup E] [ContinuousSMul 𝕜 E]
    [PolynormableSpace 𝕜 E] {s u : Set E} (hs : IsLocallyConvexSet 𝕜 s) (hu : IsOpen u) :
    IsLocallyConvexSet 𝕜 (s ∩ u) := by
  sorry

/-- At a point of a locally convex set with dense interior, the feasible directions span the
whole space (README §0.2). This is what makes derivatives within such sets unique. -/
theorem IsLocallyConvexSet.span_feasible_eq_top [IsTopologicalAddGroup E] [ContinuousSMul 𝕜 E]
    {s : Set E} (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s)) {x : E}
    (hx : x ∈ s) :
    Submodule.span 𝕜 {v : E | ∃ ε : ℝ, 0 < ε ∧ ∀ t : ℝ, 0 ≤ t → t ≤ ε → x + (t : 𝕜) • v ∈ s} =
      ⊤ := by
  sorry

/-- Sequential completeness (README §0.3). -/
class SequentiallyCompleteSpace (X : Type*) [UniformSpace X] : Prop where
  cauchySeq_tendsto : ∀ u : ℕ → X, CauchySeq u → ∃ a, Tendsto u atTop (𝓝 a)

/-- Complete spaces are sequentially complete (README §0.3). -/
instance (priority := 100) CompleteSpace.sequentiallyCompleteSpace {X : Type*} [UniformSpace X]
    [CompleteSpace X] : SequentiallyCompleteSpace X :=
  ⟨fun _ hu => cauchySeq_tendsto_of_complete hu⟩

/-- A sanity check of the definition: with a countably generated uniformity, sequential
completeness is completeness (README §0.3). -/
theorem SequentiallyCompleteSpace.completeSpace {X : Type*} [UniformSpace X]
    [(𝓤 X).IsCountablyGenerated] [SequentiallyCompleteSpace X] : CompleteSpace X :=
  UniformSpace.complete_of_cauchySeq_tendsto SequentiallyCompleteSpace.cauchySeq_tendsto

end Preliminaries

/-! ## Layer 1: curves and weak integrals -/

section WeakIntegral

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul 𝕜 E]

variable (𝕜) in
/-- `z` is the weak integral of `γ` from `a` to `b` [GN26, 1.1.6] (README §1.1). -/
def HasWeakIntervalIntegral (γ : ℝ → E) (a b : ℝ) (z : E) : Prop :=
  ∀ φ : StrongDual 𝕜 E, φ z = ∫ t in a..b, φ (γ t)

open Classical in
variable (𝕜) in
/-- The weak integral when it exists, and `0` otherwise (README §1.1). -/
def weakIntervalIntegral (γ : ℝ → E) (a b : ℝ) : E :=
  if h : ∃ z, HasWeakIntervalIntegral 𝕜 γ a b z then h.choose else 0

/-- Uniqueness of weak integrals, by Hahn–Banach [GN26, 1.1.7] (README §1.1). -/
theorem HasWeakIntervalIntegral.unique [PolynormableSpace 𝕜 E] [T2Space E] {γ : ℝ → E}
    {a b : ℝ} {z z' : E} (h : HasWeakIntervalIntegral 𝕜 γ a b z)
    (h' : HasWeakIntervalIntegral 𝕜 γ a b z') : z = z' := by
  sorry

/-- The weak integral lies in `(b - a) • closedConvexHull`, as in [GN26, 1.1.9]; stated through
continuous seminorms (README §1.1). -/
theorem HasWeakIntervalIntegral.seminorm_le [PolynormableSpace 𝕜 E] {γ : ℝ → E} {a b : ℝ}
    (hab : a ≤ b) (hγ : ContinuousOn γ (Icc a b)) {z : E} (h : HasWeakIntervalIntegral 𝕜 γ a b z)
    (p : Seminorm 𝕜 E) (hp : Continuous p) {C : ℝ} (hC : ∀ t ∈ Icc a b, p (γ t) ≤ C) :
    p z ≤ (b - a) * C := by
  sorry

/-- Existence in sequentially complete spaces [GN26, 1.1.15] (README §1.1). -/
theorem exists_hasWeakIntervalIntegral {X : Type*} [AddCommGroup X] [Module 𝕜 X] [UniformSpace X]
    [IsUniformAddGroup X] [ContinuousSMul 𝕜 X] [PolynormableSpace 𝕜 X] [T2Space X]
    [SequentiallyCompleteSpace X] {γ : ℝ → X} {a b : ℝ} (hγ : ContinuousOn γ (uIcc a b)) :
    ∃ z, HasWeakIntervalIntegral 𝕜 γ a b z := by
  sorry

/-- The fundamental theorem of calculus, first part [GN26, 1.1.5] (README §1.2). No completeness
is needed. -/
theorem hasWeakIntervalIntegral_of_hasDerivWithinAt [Module ℝ E] [IsScalarTower ℝ 𝕜 E]
    [ContinuousSMul ℝ E] {γ γ' : ℝ → E} {a b : ℝ} (hab : a ≤ b)
    (hγ : ∀ t ∈ Icc a b, HasDerivWithinAt γ (γ' t) (Icc a b) t)
    (hγ' : ContinuousOn γ' (Icc a b)) :
    HasWeakIntervalIntegral 𝕜 γ' a b (γ b - γ a) := by
  sorry

/-- The fundamental theorem of calculus, second part [GN26, 1.1.12] (README §1.2). -/
theorem hasDerivWithinAt_weakIntervalIntegral [Module ℝ E] [IsScalarTower ℝ 𝕜 E]
    [ContinuousSMul ℝ E] [PolynormableSpace 𝕜 E] [T2Space E] {γ : ℝ → E} {J : Set ℝ}
    (hJ : J.OrdConnected) {a : ℝ} (ha : a ∈ J) (hγ : ContinuousOn γ J)
    (hex : ∀ t ∈ J, ∃ z, HasWeakIntervalIntegral 𝕜 γ a t z) {t : ℝ} (ht : t ∈ J) :
    HasDerivWithinAt (fun u ↦ weakIntervalIntegral 𝕜 γ a u) (γ t) J t := by
  sorry

variable (𝕜 E) in
/-- *Mackey completeness*: every Lipschitz curve, a curve whose difference quotients on `[a, b]`
form a bounded set, has a weak integral [GN26, 1.1.17] (README §1.3). -/
class MackeyCompleteSpace : Prop where
  exists_hasWeakIntervalIntegral : ∀ (γ : ℝ → E) (a b : ℝ), a < b →
    Bornology.IsVonNBounded 𝕜
      {z | ∃ s ∈ Icc a b, ∃ t ∈ Icc a b, s ≠ t ∧ z = ((t - s : ℝ) : 𝕜)⁻¹ • (γ t - γ s)} →
    ∃ z, HasWeakIntervalIntegral 𝕜 γ a b z

/-- [GN26, 1.1.18(a)] (README §1.3). The README registers it as an instance. -/
theorem SequentiallyCompleteSpace.mackeyCompleteSpace {X : Type*} [AddCommGroup X] [Module 𝕜 X]
    [UniformSpace X] [IsUniformAddGroup X] [ContinuousSMul 𝕜 X] [PolynormableSpace 𝕜 X]
    [T2Space X] [SequentiallyCompleteSpace X] : MackeyCompleteSpace 𝕜 X := by
  sorry

end WeakIntegral

/-! ## Layer 2: Taylor series and `C^n` maps -/

section Calculus

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul 𝕜 E]
variable {F : Type*} [AddCommGroup F] [Module 𝕜 F] [TopologicalSpace F] [IsTopologicalAddGroup F]
  [ContinuousSMul 𝕜 F]
variable {G : Type*} [AddCommGroup G] [Module 𝕜 G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  [ContinuousSMul 𝕜 G]

namespace LC

variable (𝕜) in
/-- Mathlib's `HasLineDerivWithinAt`, with the same body, for a codomain that is a topological
vector space (README §2.1). -/
def HasLineDerivWithinAt (f : E → F) (f' : F) (s : Set E) (x v : E) : Prop :=
  HasDerivWithinAt (fun t : 𝕜 ↦ f (x + t • v)) f' ((fun t : 𝕜 ↦ x + t • v) ⁻¹' s) (0 : 𝕜)

variable (𝕜) in
/-- Mathlib's `HasLineDerivAt` for a topological vector space codomain (README §2.1). -/
def HasLineDerivAt (f : E → F) (f' : F) (x v : E) : Prop :=
  HasDerivAt (fun t : 𝕜 ↦ f (x + t • v)) f' (0 : 𝕜)

variable (𝕜) in
/-- Mathlib's `lineDerivWithin` for a topological vector space codomain (README §2.1). -/
def lineDerivWithin (f : E → F) (s : Set E) (x v : E) : F :=
  derivWithin (fun t : 𝕜 ↦ f (x + t • v)) ((fun t : 𝕜 ↦ x + t • v) ⁻¹' s) (0 : 𝕜)

variable (𝕜) in
/-- Mathlib's `lineDeriv` for a topological vector space codomain (README §2.1). -/
def lineDeriv (f : E → F) (x v : E) : F :=
  deriv (fun t : 𝕜 ↦ f (x + t • v)) (0 : 𝕜)

omit [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul 𝕜 E] in
/-- For a normed codomain the counterpart is Mathlib's `HasLineDerivWithinAt` (README §2.1). -/
theorem hasLineDerivWithinAt_iff {F' : Type*} [NormedAddCommGroup F'] [NormedSpace 𝕜 F']
    {f : E → F'} {f' : F'} {s : Set E} {x v : E} :
    LC.HasLineDerivWithinAt 𝕜 f f' s x v ↔ _root_.HasLineDerivWithinAt 𝕜 f f' s x v :=
  Iff.rfl

variable (𝕜) in
/-- A *Bastiani Taylor series up to order `n`* of `f` on `s` (README §2.2): the field `zero_eq`
and the order of the arguments are Mathlib's `HasFTaylorSeriesUpToOn`; the term of order `m + 1`
is the derivative of the term of order `m` along lines, in the sense of Mathlib's
`HasLineDerivWithinAt`, its new argument in front as in Mathlib's `curryLeft`; and continuity is
joint continuity of `(x, w) ↦ p x m w`, for which no topology on spaces of multilinear maps is
needed. -/
structure HasFTaylorSeriesUpToOn (n : ℕ∞) (f : E → F) (p : E → FormalMultilinearSeries 𝕜 E F)
    (s : Set E) : Prop where
  zero_eq : ∀ x ∈ s, p x 0 0 = f x
  hasLineDerivWithinAt : ∀ m : ℕ, (m : ℕ∞) < n → ∀ x ∈ s, ∀ (v : E) (w : Fin m → E),
    LC.HasLineDerivWithinAt 𝕜 (fun y ↦ p y m w) (p x (m + 1) (Fin.cons v w)) s x v
  cont : ∀ m : ℕ, (m : ℕ∞) ≤ n →
    ContinuousOn (fun q : E × (Fin m → E) ↦ p q.1 m q.2) (s ×ˢ univ)

variable (𝕜) in
/-- Mathlib's `ContDiffWithinAt`, with the Bastiani Taylor series (README §2.2). -/
def ContDiffWithinAt (n : ℕ∞) (f : E → F) (s : Set E) (x : E) : Prop :=
  ∀ m : ℕ, (m : ℕ∞) ≤ n → ∃ u ∈ 𝓝[insert x s] x,
    ∃ p : E → FormalMultilinearSeries 𝕜 E F, LC.HasFTaylorSeriesUpToOn 𝕜 m f p u

variable (𝕜) in
/-- Mathlib's `ContDiffOn`, with the Bastiani calculus (README §2.2). -/
def ContDiffOn (n : ℕ∞) (f : E → F) (s : Set E) : Prop :=
  ∀ x ∈ s, LC.ContDiffWithinAt 𝕜 n f s x

variable (𝕜) in
/-- Mathlib's `ContDiffAt`, with the Bastiani calculus (README §2.2). -/
def ContDiffAt (n : ℕ∞) (f : E → F) (x : E) : Prop :=
  LC.ContDiffWithinAt 𝕜 n f univ x

variable (𝕜) in
/-- Mathlib's `ContDiff`, with the Bastiani calculus: a Bastiani Taylor series on the whole space
(README §2.2). -/
def ContDiff (n : ℕ∞) (f : E → F) : Prop :=
  ∃ p : E → FormalMultilinearSeries 𝕜 E F, LC.HasFTaylorSeriesUpToOn 𝕜 n f p univ

/-- A Taylor series on a set is one on every subset (README §2.2). -/
theorem HasFTaylorSeriesUpToOn.mono {n : ℕ∞} {f : E → F} {p : E → FormalMultilinearSeries 𝕜 E F}
    {s t : Set E} (h : LC.HasFTaylorSeriesUpToOn 𝕜 n f p s) (hts : t ⊆ s) :
    LC.HasFTaylorSeriesUpToOn 𝕜 n f p t := by
  sorry

/-- Mathlib's `ContDiffWithinAt.mono` (README §2.2). -/
theorem ContDiffWithinAt.mono {n : ℕ∞} {f : E → F} {s t : Set E} {x : E}
    (h : LC.ContDiffWithinAt 𝕜 n f s x) (hts : t ⊆ s) : LC.ContDiffWithinAt 𝕜 n f t x := by
  sorry

/-- A sanity check of the definition, by unfolding it: lowering the order (README §2.2). -/
theorem ContDiffWithinAt.of_le {m n : ℕ∞} {f : E → F} {s : Set E} {x : E}
    (h : LC.ContDiffWithinAt 𝕜 n f s x) (hmn : m ≤ n) : LC.ContDiffWithinAt 𝕜 m f s x :=
  fun k hk => h k (hk.trans hmn)

/-- Mathlib's `ContDiffWithinAt.congr_of_eventuallyEq` (README §2.2). -/
theorem ContDiffWithinAt.congr_of_eventuallyEq {n : ℕ∞} {f g : E → F} {s : Set E} {x : E}
    (h : LC.ContDiffWithinAt 𝕜 n f s x) (hfg : g =ᶠ[𝓝[s] x] f) (hx : g x = f x) :
    LC.ContDiffWithinAt 𝕜 n g s x := by
  sorry

/-- Mathlib's `contDiffWithinAt_inter`: intersecting with a neighbourhood changes nothing
(README §2.2). -/
theorem contDiffWithinAt_inter {n : ℕ∞} {f : E → F} {s t : Set E} {x : E} (ht : t ∈ 𝓝 x) :
    LC.ContDiffWithinAt 𝕜 n f (s ∩ t) x ↔ LC.ContDiffWithinAt 𝕜 n f s x := by
  sorry

/-- `C^n` maps are continuous (README §2.2). -/
theorem ContDiffWithinAt.continuousWithinAt {n : ℕ∞} {f : E → F} {s : Set E} {x : E}
    (h : LC.ContDiffWithinAt 𝕜 n f s x) : ContinuousWithinAt f s x := by
  sorry

/-- `C⁰` on a set is continuity on it (README §2.2). -/
theorem contDiffOn_zero {f : E → F} {s : Set E} : LC.ContDiffOn 𝕜 0 f s ↔ ContinuousOn f s := by
  sorry

/-- `C^∞` on a set is `C^n` for every finite `n` (README §2.2). -/
theorem contDiffOn_top {f : E → F} {s : Set E} :
    LC.ContDiffOn 𝕜 ⊤ f s ↔ ∀ n : ℕ, LC.ContDiffOn 𝕜 n f s := by
  sorry

/-- Being `C^n` on a set is a local property (README §2.2). -/
theorem contDiffOn_of_locally_contDiffOn {n : ℕ∞} {f : E → F} {s : Set E}
    (h : ∀ x ∈ s, ∃ u, IsOpen u ∧ x ∈ u ∧ LC.ContDiffOn 𝕜 n f (s ∩ u)) :
    LC.ContDiffOn 𝕜 n f s := by
  sorry

/-- The identity is `C^n` (README §2.2). -/
theorem contDiff_id {n : ℕ∞} : LC.ContDiff 𝕜 n (id : E → E) := by
  sorry

/-- Continuous linear maps are `C^n` (README §2.2). -/
protected theorem ContinuousLinearMap.contDiff {n : ℕ∞} (L : E →L[𝕜] F) : LC.ContDiff 𝕜 n L := by
  sorry

/-- Composition with a continuous linear map on the right needs no hypothesis on the sets
(README §2.2). -/
theorem ContDiffWithinAt.comp_continuousLinearMap {n : ℕ∞} {f : F → G} {s : Set F} {t : Set E}
    {x : E} (L : E →L[𝕜] F) (hf : LC.ContDiffWithinAt 𝕜 n f s (L x)) (hst : MapsTo L t s) :
    LC.ContDiffWithinAt 𝕜 n (f ∘ L) t x := by
  sorry

/-! ### Canonical derivatives (README §2.3) -/

open Classical in
variable (𝕜) in
/-- The differential within `s`: the continuous linear map whose values are the derivatives of
`f` along lines, when there is one, and `0` otherwise. -/
def fderivWithin (f : E → F) (s : Set E) (x : E) : E →L[𝕜] F :=
  if h : ∃ L : E →L[𝕜] F, ∀ v, LC.HasLineDerivWithinAt 𝕜 f (L v) s x v then h.choose else 0

variable (𝕜) in
/-- Mathlib's `fderiv`, with the Bastiani calculus (README §2.3). -/
def fderiv (f : E → F) (x : E) : E →L[𝕜] F :=
  LC.fderivWithin 𝕜 f univ x

open Classical in
variable (𝕜) in
/-- The recursion behind `LC.iteratedFDerivWithin`. -/
def iteratedFDerivWithinAux (f : E → F) (s : Set E) :
    (m : ℕ) → E → ContinuousMultilinearMap 𝕜 (fun _ : Fin m ↦ E) F
  | 0 => fun x ↦ ContinuousMultilinearMap.constOfIsEmpty 𝕜 (fun _ : Fin 0 ↦ E) (f x)
  | m + 1 => fun x ↦
    if h : ∃ L : ContinuousMultilinearMap 𝕜 (fun _ : Fin (m + 1) ↦ E) F, ∀ (v : E) (w : Fin m → E),
        LC.HasLineDerivWithinAt 𝕜 (fun y ↦ iteratedFDerivWithinAux f s m y w) (L (Fin.cons v w))
          s x v
    then h.choose else 0

variable (𝕜) in
/-- The `m`-th differential within `s`, with Mathlib's argument order. -/
def iteratedFDerivWithin (m : ℕ) (f : E → F) (s : Set E) (x : E) :
    ContinuousMultilinearMap 𝕜 (fun _ : Fin m ↦ E) F :=
  LC.iteratedFDerivWithinAux 𝕜 f s m x

variable (𝕜) in
/-- Mathlib's `iteratedFDeriv`, with the Bastiani calculus (README §2.3). -/
def iteratedFDeriv (m : ℕ) (f : E → F) (x : E) :
    ContinuousMultilinearMap 𝕜 (fun _ : Fin m ↦ E) F :=
  LC.iteratedFDerivWithin 𝕜 m f univ x

variable (𝕜) in
/-- Mathlib's `ftaylorSeriesWithin`: the series of the canonical iterated differentials
(README §2.3). -/
def ftaylorSeriesWithin (f : E → F) (s : Set E) (x : E) : FormalMultilinearSeries 𝕜 E F :=
  fun m ↦ LC.iteratedFDerivWithin 𝕜 m f s x

/-- Uniqueness of the Bastiani Taylor series on a locally convex set with dense interior. -/
theorem HasFTaylorSeriesUpToOn.eq_iteratedFDerivWithin [T2Space F] {n : ℕ∞} {f : E → F}
    {p : E → FormalMultilinearSeries 𝕜 E F} {s : Set E} (hs : IsLocallyConvexSet 𝕜 s)
    (hd : s ⊆ closure (interior s)) (h : LC.HasFTaylorSeriesUpToOn 𝕜 n f p s) {m : ℕ}
    (hm : (m : ℕ∞) ≤ n) {x : E} (hx : x ∈ s) : p x m = LC.iteratedFDerivWithin 𝕜 m f s x := by
  sorry

/-- Mathlib's `ContDiffOn.ftaylorSeriesWithin`, with locally convex sets with dense interior in
place of sets of unique differentiability. -/
protected theorem ContDiffOn.ftaylorSeriesWithin [T2Space F] {n : ℕ∞} {f : E → F} {s : Set E}
    (h : LC.ContDiffOn 𝕜 n f s) (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s)) :
    LC.HasFTaylorSeriesUpToOn 𝕜 n f (LC.ftaylorSeriesWithin 𝕜 f s) s := by
  sorry

/-- Mathlib's `iteratedFDerivWithin_succ_apply_left`: the differential of order `m + 1` is the
differential of the one of order `m` (README §2.3). -/
theorem iteratedFDerivWithin_succ_apply_left [T2Space F] {n : ℕ∞} {f : E → F} {s : Set E}
    (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s)) {m : ℕ}
    (hf : LC.ContDiffOn 𝕜 n f s) (hm : (m : ℕ∞) < n) {x : E} (hx : x ∈ s) (v : E)
    (w : Fin m → E) :
    LC.iteratedFDerivWithin 𝕜 (m + 1) f s x (Fin.cons v w) =
      LC.fderivWithin 𝕜 (fun y ↦ LC.iteratedFDerivWithin 𝕜 m f s y w) s x v := by
  sorry

/-- Mathlib's `contDiffOn_univ` (README §2.3). -/
theorem contDiffOn_univ [T2Space F] {n : ℕ∞} {f : E → F} :
    LC.ContDiffOn 𝕜 n f univ ↔ LC.ContDiff 𝕜 n f := by
  sorry

end LC

/-! ### Fréchet `C^n` maps are Bastiani `C^n` (README §2.4) -/

section FrechetToBastiani

variable {E' F' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E'] [NormedAddCommGroup F']
  [NormedSpace 𝕜 F']

/-- A Fréchet Taylor series is a Bastiani Taylor series, on every set and at every order. -/
theorem HasFTaylorSeriesUpToOn.lc {n : ℕ∞} {f : E' → F'} {p : E' → FormalMultilinearSeries 𝕜 E' F'}
    {s : Set E'} (h : _root_.HasFTaylorSeriesUpToOn (n : WithTop ℕ∞) f p s) :
    LC.HasFTaylorSeriesUpToOn 𝕜 n f p s := by
  sorry

/-- Fréchet `C^n` within a set at a point implies Bastiani `C^n` there (README §2.4). -/
theorem ContDiffWithinAt.lc {n : ℕ∞} {f : E' → F'} {s : Set E'} {x : E'}
    (h : _root_.ContDiffWithinAt 𝕜 (n : WithTop ℕ∞) f s x) : LC.ContDiffWithinAt 𝕜 n f s x := by
  sorry

/-- Fréchet `C^n` maps are Bastiani `C^n` (README §2.4). -/
theorem ContDiff.lc {n : ℕ∞} {f : E' → F'} (h : _root_.ContDiff 𝕜 (n : WithTop ℕ∞) f) :
    LC.ContDiff 𝕜 n f := by
  sorry

end FrechetToBastiani

/-! ## Layer 3: first-order calculus -/

namespace LC

/-- On an open set, a `C^n` map is a map whose iterated directional derivatives exist and are
jointly continuous; their linearity is a consequence [GN26, 1.2.4, 1.2.11, 1.3.10]
(README §3.1). -/
theorem contDiffOn_iff_exists_dirDeriv [PolynormableSpace 𝕜 F] [T2Space F] {n : ℕ∞} {f : E → F}
    {s : Set E} (hs : IsOpen s) :
    LC.ContDiffOn 𝕜 n f s ↔ ∃ d : (m : ℕ) → E → (Fin m → E) → F,
      (∀ x ∈ s, d 0 x 0 = f x) ∧
      (∀ m : ℕ, (m : ℕ∞) < n → ∀ x ∈ s, ∀ (v : E) (w : Fin m → E),
        HasDerivAt (fun t : 𝕜 ↦ d m (x + t • v) w) (d (m + 1) x (Fin.cons v w)) 0) ∧
      (∀ m : ℕ, (m : ℕ∞) ≤ n →
        ContinuousOn (fun q : E × (Fin m → E) ↦ d m q.1 q.2) (s ×ˢ univ)) := by
  sorry

/-- On a locally convex set with dense interior, a `C^n` map is a continuous map that is `C^n` on
the interior and whose iterated directional derivatives extend continuously [GN26, 1.4.4, 1.4.5]
(README §3.1). -/
theorem contDiffOn_iff_exists_dirDeriv_interior [PolynormableSpace 𝕜 F] [T2Space F] {n : ℕ∞}
    {f : E → F} {s : Set E} (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s)) :
    LC.ContDiffOn 𝕜 n f s ↔ ∃ d : (m : ℕ) → E → (Fin m → E) → F,
      (∀ x ∈ s, d 0 x 0 = f x) ∧
      (∀ m : ℕ, (m : ℕ∞) < n → ∀ x ∈ interior s, ∀ (v : E) (w : Fin m → E),
        HasDerivAt (fun t : 𝕜 ↦ d m (x + t • v) w) (d (m + 1) x (Fin.cons v w)) 0) ∧
      (∀ m : ℕ, (m : ℕ∞) ≤ n →
        ContinuousOn (fun q : E × (Fin m → E) ↦ d m q.1 q.2) (s ×ˢ univ)) := by
  sorry

/-- The mean value theorem [GN26, 1.2.6, 1.4.8] (README §3.1). No completeness is needed. -/
theorem HasFTaylorSeriesUpToOn.hasWeakIntervalIntegral_sub [PolynormableSpace 𝕜 F] [T2Space F]
    {n : ℕ∞} (hn : 1 ≤ n) {f : E → F} {p : E → FormalMultilinearSeries 𝕜 E F} {s : Set E}
    (h : LC.HasFTaylorSeriesUpToOn 𝕜 n f p s) {x y : E} (hxy : segment 𝕜 x y ⊆ s) :
    HasWeakIntervalIntegral 𝕜 (fun t : ℝ ↦ p (x + (t : 𝕜) • (y - x)) 1 (fun _ ↦ y - x)) 0 1
      (f y - f x) := by
  sorry

/-- Mathlib's `contDiffOn_succ_iff_fderivWithin`, with the differential as a map on
`s ×ˢ univ` [GN26, 1.3.1, 1.4.4] (README §3.1). -/
theorem contDiffOn_succ_iff_fderivWithin [PolynormableSpace 𝕜 F] [T2Space F] {n : ℕ∞} {f : E → F}
    {s : Set E} (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s)) :
    LC.ContDiffOn 𝕜 (n + 1) f s ↔
      LC.ContDiffOn 𝕜 1 f s ∧
        LC.ContDiffOn 𝕜 n (fun q : E × E ↦ LC.fderivWithin 𝕜 f s q.1 q.2) (s ×ˢ univ) := by
  sorry

/-- The characterization by continuous difference quotients `f^[1]` [GN26, 1.2.10, 1.4.9]
(README §3.2). -/
theorem contDiffOn_one_iff_slope [PolynormableSpace 𝕜 F] [T2Space F] {f : E → F} {s : Set E}
    (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s)) :
    LC.ContDiffOn 𝕜 1 f s ↔ ∃ g : E × E × 𝕜 → F,
      ContinuousOn g {q | q.1 ∈ s ∧ q.1 + q.2.2 • q.2.1 ∈ s} ∧
      ∀ q : E × E × 𝕜, q.1 ∈ s → q.1 + q.2.2 • q.2.1 ∈ s → q.2.2 ≠ 0 →
        g q = q.2.2⁻¹ • (f (q.1 + q.2.2 • q.2.1) - f q.1) := by
  sorry

/-- **Chain rule** [GN26, 1.2.13, 1.3.4, 1.4.10] (README §3.3): the target set must be locally
convex; the source set is arbitrary. -/
theorem ContDiffWithinAt.comp [PolynormableSpace 𝕜 G] [T2Space G] {n : ℕ∞} {g : F → G}
    {f : E → F} {s : Set E} {t : Set F} {x : E} (ht : IsLocallyConvexSet 𝕜 t)
    (hg : LC.ContDiffWithinAt 𝕜 n g t (f x)) (hf : LC.ContDiffWithinAt 𝕜 n f s x)
    (hst : MapsTo f s t) (hx : x ∈ s) : LC.ContDiffWithinAt 𝕜 n (g ∘ f) s x := by
  sorry

/-- The chain rule on sets: the target set must be locally convex (README §3.3). -/
theorem ContDiffOn.comp [PolynormableSpace 𝕜 G] [T2Space G] {n : ℕ∞} {g : F → G} {f : E → F}
    {s : Set E} {t : Set F} (ht : IsLocallyConvexSet 𝕜 t) (hg : LC.ContDiffOn 𝕜 n g t)
    (hf : LC.ContDiffOn 𝕜 n f s) (hst : MapsTo f s t) : LC.ContDiffOn 𝕜 n (g ∘ f) s := by
  sorry

/-- The differential of a composite (README §3.3). -/
theorem fderivWithin_comp [PolynormableSpace 𝕜 F] [T2Space F] [PolynormableSpace 𝕜 G] [T2Space G]
    {g : F → G} {f : E → F} {s : Set E} {t : Set F} (hs : IsLocallyConvexSet 𝕜 s)
    (hds : s ⊆ closure (interior s)) (ht : IsLocallyConvexSet 𝕜 t)
    (hdt : t ⊆ closure (interior t)) (hg : LC.ContDiffOn 𝕜 1 g t) (hf : LC.ContDiffOn 𝕜 1 f s)
    (hst : MapsTo f s t) {x : E} (hx : x ∈ s) :
    LC.fderivWithin 𝕜 (g ∘ f) s x =
      (LC.fderivWithin 𝕜 g t (f x)).comp (LC.fderivWithin 𝕜 f s x) := by
  sorry

/-- Maps into a product of two spaces [GN26, 1.3.3, 1.4.6] (README §3.4). -/
theorem ContDiffWithinAt.prodMk {n : ℕ∞} {f : E → F} {g : E → G} {s : Set E} {x : E}
    (hf : LC.ContDiffWithinAt 𝕜 n f s x) (hg : LC.ContDiffWithinAt 𝕜 n g s x) :
    LC.ContDiffWithinAt 𝕜 n (fun y ↦ (f y, g y)) s x := by
  sorry

/-- Componentwise at a point, for a finite index type (README §3.4). For an infinite index type
the neighbourhoods of the components may shrink to the point, and the statement fails. -/
theorem contDiffWithinAt_pi {ι : Type*} [Fintype ι] {F' : ι → Type*} [∀ i, AddCommGroup (F' i)]
    [∀ i, Module 𝕜 (F' i)] [∀ i, TopologicalSpace (F' i)] [∀ i, IsTopologicalAddGroup (F' i)]
    [∀ i, ContinuousSMul 𝕜 (F' i)] {n : ℕ∞} {f : E → ∀ i, F' i} {s : Set E} {x : E} :
    LC.ContDiffWithinAt 𝕜 n f s x ↔ ∀ i, LC.ContDiffWithinAt 𝕜 n (fun y ↦ f y i) s x := by
  sorry

/-- Componentwise on a common domain, for an arbitrary index type [GN26, 1.3.3, 1.4.6]
(README §3.4). -/
theorem contDiffOn_pi {ι : Type*} {F' : ι → Type*} [∀ i, AddCommGroup (F' i)]
    [∀ i, Module 𝕜 (F' i)] [∀ i, TopologicalSpace (F' i)] [∀ i, IsTopologicalAddGroup (F' i)]
    [∀ i, ContinuousSMul 𝕜 (F' i)] [∀ i, PolynormableSpace 𝕜 (F' i)] [∀ i, T2Space (F' i)]
    {n : ℕ∞} {f : E → ∀ i, F' i} {s : Set E} (hs : IsLocallyConvexSet 𝕜 s)
    (hd : s ⊆ closure (interior s)) :
    LC.ContDiffOn 𝕜 n f s ↔ ∀ i, LC.ContDiffOn 𝕜 n (fun y ↦ f y i) s := by
  sorry

/-- Products of maps, on products of sets (README §3.4). -/
theorem ContDiffOn.prodMap {E₂ F₂ : Type*} [AddCommGroup E₂] [Module 𝕜 E₂] [TopologicalSpace E₂]
    [IsTopologicalAddGroup E₂] [ContinuousSMul 𝕜 E₂] [AddCommGroup F₂] [Module 𝕜 F₂]
    [TopologicalSpace F₂] [IsTopologicalAddGroup F₂] [ContinuousSMul 𝕜 F₂] {n : ℕ∞} {f : E → F}
    {g : E₂ → F₂} {s : Set E} {t : Set E₂} (hf : LC.ContDiffOn 𝕜 n f s)
    (hg : LC.ContDiffOn 𝕜 n g t) : LC.ContDiffOn 𝕜 n (Prod.map f g) (s ×ˢ t) := by
  sorry

/-- Continuous multilinear maps are `C^n` [GN26, 1.3.5] (README §3.4). -/
protected theorem ContinuousMultilinearMap.contDiff {ι : Type*} [Fintype ι] {n : ℕ∞}
    (M : ContinuousMultilinearMap 𝕜 (fun _ : ι ↦ E) F) : LC.ContDiff 𝕜 n M := by
  sorry

end LC

end Calculus

/-! ## Layer 4: comparison with Fréchet calculus -/

section Comparison

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F]
  [NormedSpace 𝕜 F]

/-- A Bastiani `C^(k+1)` map is Fréchet `C^k` [GN26, 2.3.17(b)] (README §4.1). -/
theorem LC.ContDiffWithinAt.contDiffWithinAt {k : ℕ∞} {f : E → F} {s : Set E} {x : E}
    (hs : IsLocallyConvexSet 𝕜 s) (hx : x ∈ s) (h : LC.ContDiffWithinAt 𝕜 (k + 1) f s x) :
    _root_.ContDiffWithinAt 𝕜 (k : WithTop ℕ∞) f s x := by
  sorry

/-- At order `∞` the two calculi agree on locally convex sets [GN26, 2.3.17(a), (b)]
(README §4.1). -/
theorem LC.contDiffOn_top_iff {f : E → F} {s : Set E} (hs : IsLocallyConvexSet 𝕜 s) :
    LC.ContDiffOn 𝕜 ⊤ f s ↔ _root_.ContDiffOn 𝕜 ∞ f s := by
  sorry

/-- [GN26, 2.3.17(c)] (README §4.1). -/
theorem contDiffOn_iff_lc_and_continuousOn {k : ℕ} {f : E → F} {s : Set E}
    (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s)) :
    _root_.ContDiffOn 𝕜 k f s ↔
      LC.ContDiffOn 𝕜 k f s ∧ ContinuousOn (LC.iteratedFDerivWithin 𝕜 k f s) s := by
  sorry

/-- The canonical differentials are Mathlib's for Fréchet `C^k` maps (README §4.1). -/
theorem LC.iteratedFDerivWithin_eq {k : ℕ∞} {f : E → F} {s : Set E}
    (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s))
    (hf : _root_.ContDiffOn 𝕜 (k : WithTop ℕ∞) f s) {m : ℕ} (hm : (m : ℕ∞) ≤ k) {x : E}
    (hx : x ∈ s) : LC.iteratedFDerivWithin 𝕜 m f s x = _root_.iteratedFDerivWithin 𝕜 m f s x := by
  sorry

/-- [GN26, 2.3.19] (README §4.2). -/
theorem LC.contDiffOn_iff_of_finiteDimensional [FiniteDimensional 𝕜 E] {k : ℕ∞} {f : E → F}
    {s : Set E} (hs : IsLocallyConvexSet 𝕜 s) :
    LC.ContDiffOn 𝕜 k f s ↔ _root_.ContDiffOn 𝕜 (k : WithTop ℕ∞) f s := by
  sorry

/-- The order shift of §4.1 cannot be removed: for `k ≥ 1`, on `ℓ²`,
`x ↦ ((n + 1)⁻ᵏ sin ((n + 1) xₙ))ₙ` is Bastiani `C^k` and not Fréchet `C^k`
(README §4.1, Checks). -/
theorem exists_lcContDiff_not_contDiff (k : ℕ) (hk : 1 ≤ k) :
    ∃ f : lp (fun _ : ℕ ↦ ℝ) 2 → lp (fun _ : ℕ ↦ ℝ) 2,
      LC.ContDiff ℝ k f ∧ ¬ _root_.ContDiff ℝ (k : WithTop ℕ∞) f := by
  sorry

end Comparison

/-! ## Layer 5: higher-order calculus -/

section HigherOrder

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul 𝕜 E]
variable {F : Type*} [AddCommGroup F] [Module 𝕜 F] [TopologicalSpace F] [IsTopologicalAddGroup F]
  [ContinuousSMul 𝕜 F]

namespace LC

/-- **Schwarz's theorem** [GN26, 1.3.17, 1.4.7] (README §5.1). -/
theorem iteratedFDerivWithin_apply_perm [PolynormableSpace 𝕜 F] [T2Space F] {m : ℕ} {f : E → F}
    {s : Set E} (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s))
    (hf : LC.ContDiffOn 𝕜 m f s) {x : E} (hx : x ∈ s) (σ : Equiv.Perm (Fin m))
    (v : Fin m → E) :
    LC.iteratedFDerivWithin 𝕜 m f s x (v ∘ σ) = LC.iteratedFDerivWithin 𝕜 m f s x v := by
  sorry

/-- **Taylor's theorem** with the remainder a weak integral [GN26, 1.6.14] (README §5.2). -/
theorem taylor_hasWeakIntervalIntegral [PolynormableSpace 𝕜 F] [T2Space F] {k : ℕ} (hk : 1 ≤ k)
    {f : E → F} {s : Set E} (hs : IsOpen s) (hf : LC.ContDiffOn 𝕜 k f s) {x y : E}
    (hxy : segment 𝕜 x (x + y) ⊆ s) :
    HasWeakIntervalIntegral 𝕜
      (fun t : ℝ ↦ (((1 - t) ^ (k - 1) / (k - 1).factorial : ℝ) : 𝕜) •
        LC.iteratedFDerivWithin 𝕜 k f s (x + (t : 𝕜) • y) (fun _ ↦ y)) 0 1
      (f (x + y) - ∑ j ∈ Finset.range k,
        ((j.factorial : 𝕜)⁻¹) • LC.iteratedFDerivWithin 𝕜 j f s x (fun _ ↦ y)) := by
  sorry

variable {E₂ : Type*} [AddCommGroup E₂] [Module 𝕜 E₂] [TopologicalSpace E₂]
  [IsTopologicalAddGroup E₂] [ContinuousSMul 𝕜 E₂]

/-- **Differentiation under the integral sign** [GN26, 1.3.23, 1.4.15] (README §5.3): if the
differentials of the `f (·, t)` are jointly continuous in `(x, t, v)` and the weak integrals of
`f (x, ·)` and of these differentials exist, then `x ↦ ∫_a^b f (x, t) dt` is `C^k`, and its
differentials are the weak integrals of the differentials of the `f (·, t)`. -/
theorem contDiffOn_weakIntervalIntegral [PolynormableSpace 𝕜 F] [T2Space F] {k : ℕ∞}
    {f : E × ℝ → F} {s : Set E} (hs : IsLocallyConvexSet 𝕜 s) (hd : s ⊆ closure (interior s))
    {a b : ℝ} (hf : ∀ t ∈ uIcc a b, LC.ContDiffOn 𝕜 k (fun x ↦ f (x, t)) s)
    (hcont : ∀ j : ℕ, (j : ℕ∞) ≤ k → ContinuousOn
      (fun q : (E × ℝ) × (Fin j → E) ↦
        LC.iteratedFDerivWithin 𝕜 j (fun x ↦ f (x, q.1.2)) s q.1.1 q.2)
      ((s ×ˢ uIcc a b) ×ˢ univ))
    (hex : ∀ j : ℕ, (j : ℕ∞) ≤ k → ∀ x ∈ s, ∀ v : Fin j → E, ∃ z, HasWeakIntervalIntegral 𝕜
      (fun t ↦ LC.iteratedFDerivWithin 𝕜 j (fun y ↦ f (y, t)) s x v) a b z) :
    LC.ContDiffOn 𝕜 k (fun x ↦ weakIntervalIntegral 𝕜 (fun t ↦ f (x, t)) a b) s ∧
      ∀ j : ℕ, (j : ℕ∞) ≤ k → ∀ x ∈ s, ∀ v : Fin j → E,
        HasWeakIntervalIntegral 𝕜 (fun t ↦ LC.iteratedFDerivWithin 𝕜 j (fun y ↦ f (y, t)) s x v) a b
          (LC.iteratedFDerivWithin 𝕜 j (fun y ↦ weakIntervalIntegral 𝕜 (fun t ↦ f (y, t)) a b) s x
            v) := by
  sorry

variable (𝕜) in
/-- `C^{k,ℓ}` maps on `s ×ˢ t` [GN26, 1.7.17] (README §5.4): continuous mixed directional
derivatives `d i j z v w`, of order `j` in the second variable and then `i` in the first. -/
def ContDiffOn₂ (k ℓ : ℕ∞) (f : E × E₂ → F) (s : Set E) (t : Set E₂) : Prop :=
  ∃ d : (i j : ℕ) → E × E₂ → (Fin i → E) → (Fin j → E₂) → F,
    (∀ z ∈ s ×ˢ t, d 0 0 z 0 0 = f z) ∧
    (∀ j : ℕ, (j : ℕ∞) < ℓ → ∀ z ∈ s ×ˢ t, ∀ (w' : E₂) (w : Fin j → E₂),
      LC.HasLineDerivWithinAt 𝕜 (fun z' ↦ d 0 j z' 0 w) (d 0 (j + 1) z 0 (Fin.cons w' w))
        (s ×ˢ t) z (0, w')) ∧
    (∀ i j : ℕ, (i : ℕ∞) < k → (j : ℕ∞) ≤ ℓ → ∀ z ∈ s ×ˢ t, ∀ (v' : E) (v : Fin i → E)
      (w : Fin j → E₂),
      LC.HasLineDerivWithinAt 𝕜 (fun z' ↦ d i j z' v w) (d (i + 1) j z (Fin.cons v' v) w)
        (s ×ˢ t) z (v', 0)) ∧
    (∀ i j : ℕ, (i : ℕ∞) ≤ k → (j : ℕ∞) ≤ ℓ →
      ContinuousOn (fun q : (E × E₂) × (Fin i → E) × (Fin j → E₂) ↦ d i j q.1 q.2.1 q.2.2)
        ((s ×ˢ t) ×ˢ univ))

variable (𝕜) in
/-- `C^{0,ℓ}` maps on `P ×ˢ t`, with parameters in a topological space `X` [GN26, 1.7.2]
(README §5.4): the definition of `LC.ContDiffOn₂` with derivatives in the second variable
only. -/
def ContDiffOnParam {X : Type*} [TopologicalSpace X] (ℓ : ℕ∞) (f : X × E₂ → F) (P : Set X)
    (t : Set E₂) : Prop :=
  ∃ d : (j : ℕ) → X × E₂ → (Fin j → E₂) → F,
    (∀ z ∈ P ×ˢ t, d 0 z 0 = f z) ∧
    (∀ j : ℕ, (j : ℕ∞) < ℓ → ∀ z ∈ P ×ˢ t, ∀ (w' : E₂) (w : Fin j → E₂),
      LC.HasLineDerivWithinAt 𝕜 (fun y ↦ d j (z.1, y) w) (d (j + 1) z (Fin.cons w' w)) t z.2
        w') ∧
    (∀ j : ℕ, (j : ℕ∞) ≤ ℓ →
      ContinuousOn (fun q : (X × E₂) × (Fin j → E₂) ↦ d j q.1 q.2) ((P ×ˢ t) ×ˢ univ))

variable (𝕜 F) in
/-- The carrier of the space `C^ℓ(s, F)` of README §5.5: the functions on `s` whose extension by
`0` is `C^ℓ` on `s`. Its compact-open `C^ℓ` topology is a construction of the README. -/
def ContDiffMapOn (ℓ : ℕ∞) (s : Set E) : Type _ :=
  {f : s → F // LC.ContDiffOn 𝕜 ℓ (Function.extend Subtype.val f 0) s}

/-- [GN26, 1.7.33] (README §5.4). -/
theorem ContDiffOn.contDiffOn₂ [PolynormableSpace 𝕜 F] [T2Space F] {k ℓ : ℕ∞} {f : E × E₂ → F}
    {s : Set E} {t : Set E₂} (hs : IsLocallyConvexSet 𝕜 s) (hds : s ⊆ closure (interior s))
    (ht : IsLocallyConvexSet 𝕜 t) (hdt : t ⊆ closure (interior t))
    (hf : LC.ContDiffOn 𝕜 (k + ℓ) f (s ×ˢ t)) : LC.ContDiffOn₂ 𝕜 k ℓ f s t := by
  sorry

/-- A map is `C^∞` if and only if it is `C^{∞,∞}` [GN26, 1.7.34] (README §5.4). -/
theorem contDiffOn₂_top_iff [PolynormableSpace 𝕜 F] [T2Space F] {f : E × E₂ → F} {s : Set E}
    {t : Set E₂} (hs : IsLocallyConvexSet 𝕜 s) (hds : s ⊆ closure (interior s))
    (ht : IsLocallyConvexSet 𝕜 t) (hdt : t ⊆ closure (interior t)) :
    LC.ContDiffOn₂ 𝕜 ⊤ ⊤ f s t ↔ LC.ContDiffOn 𝕜 ⊤ f (s ×ˢ t) := by
  sorry

end LC

end HigherOrder

/-! ## Layer 6: inverse functions, and the limits of the theory -/

section InverseFunction

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedAddCommGroup F]
  [NormedSpace 𝕜 F]

/-- The inverse function theorem for Bastiani `C^k` maps between Banach spaces, `k ≥ 2`
[GN26, 2.3.38] (README §6.1). -/
theorem LC.exists_contDiffOn_localInverse [CompleteSpace E] [CompleteSpace F] {k : ℕ∞}
    (hk : 2 ≤ k) {f : E → F} {U : Set E} (hU : IsOpen U) (hf : LC.ContDiffOn 𝕜 k f U) {x₀ : E}
    (hx₀ : x₀ ∈ U) (e : E ≃L[𝕜] F) (he : LC.fderivWithin 𝕜 f U x₀ = (e : E →L[𝕜] F)) :
    ∃ V ⊆ U, IsOpen V ∧ x₀ ∈ V ∧ IsOpen (f '' V) ∧ InjOn f V ∧
      ∃ g : F → E, LC.ContDiffOn 𝕜 k g (f '' V) ∧ MapsTo g (f '' V) V ∧ ∀ x ∈ V, g (f x) = x := by
  sorry

end InverseFunction

section Parameters

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul 𝕜 E] [PolynormableSpace 𝕜 E] [T2Space E]
variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] [CompleteSpace F]

/-- **Fixed points with parameters** [GN26, 2.3.26(a), 2.3.27(a)] (README §6.1): the fixed points
of a uniform family of contractions of a nonempty closed convex set depend `C^k` on the parameter
when the family is `C^k`; at `k = 0`, continuously when it is continuous. -/
theorem LC.contDiffOn_fixedPoint {k : ℕ∞} {P : Set E} (hP : IsLocallyConvexSet 𝕜 P)
    (hdP : P ⊆ closure (interior P)) {U : Set F} (hUc : IsClosed U) (hUcv : Convex 𝕜 U)
    (hdU : U ⊆ closure (interior U)) (hUne : U.Nonempty) {f : E × F → F}
    (hmaps : ∀ p ∈ P, MapsTo (fun y ↦ f (p, y)) U U) {θ : NNReal} (hθ : θ < 1)
    (hlip : ∀ p ∈ P, LipschitzOnWith θ (fun y ↦ f (p, y)) U)
    (hf : LC.ContDiffOn 𝕜 k f (P ×ˢ U)) :
    ∃ φ : E → F, (∀ p ∈ P, φ p ∈ U ∧ f (p, φ p) = φ p) ∧ LC.ContDiffOn 𝕜 k φ P := by
  sorry

/-- **Inverse function theorem with parameters** [GN26, 2.3.34] (README §6.1): near `(x₀, y₀)`,
`ψ (x, y) = (x, f (x, y))` is injective on `(U ∩ u) ×ˢ V₀`, its image is open in
`(U ∩ u) ×ˢ univ`, and the second component of its inverse is `C^k` there. -/
theorem LC.exists_contDiffOn_localInverse_param {k : ℕ∞} (hk : 2 ≤ k) {U : Set E} {V : Set F}
    (hU : IsLocallyConvexSet 𝕜 U) (hd : U ⊆ closure (interior U)) (hV : IsOpen V)
    {f : E × F → F} (hf : LC.ContDiffOn 𝕜 k f (U ×ˢ V)) {x₀ : E} {y₀ : F} (hx : x₀ ∈ U)
    (hy : y₀ ∈ V) (e : F ≃L[𝕜] F)
    (he : LC.fderivWithin 𝕜 (fun y ↦ f (x₀, y)) V y₀ = (e : F →L[𝕜] F)) :
    ∃ u : Set E, IsOpen u ∧ x₀ ∈ u ∧ ∃ V₀ ⊆ V, IsOpen V₀ ∧ y₀ ∈ V₀ ∧
      InjOn (fun q : E × F ↦ (q.1, f q)) ((U ∩ u) ×ˢ V₀) ∧
      (∃ w : Set (E × F), IsOpen w ∧
        (fun q : E × F ↦ (q.1, f q)) '' ((U ∩ u) ×ˢ V₀) = ((U ∩ u) ×ˢ univ) ∩ w) ∧
      ∃ χ : E × F → F, LC.ContDiffOn 𝕜 k χ ((fun q : E × F ↦ (q.1, f q)) '' ((U ∩ u) ×ˢ V₀)) ∧
        ∀ q ∈ (U ∩ u) ×ˢ V₀, χ (q.1, f q) = q.2 := by
  sorry

/-- **Implicit function theorem** [GN26, 2.3.40] (README §6.1): near `(x₀, y₀)` the zero set of
`f` is the graph of a `C^k` map on `U ∩ u`. -/
theorem LC.exists_implicitFunction {k : ℕ∞} (hk : 2 ≤ k) {U : Set E} {V : Set F}
    (hU : IsLocallyConvexSet 𝕜 U) (hd : U ⊆ closure (interior U)) (hV : IsOpen V)
    {f : E × F → F} (hf : LC.ContDiffOn 𝕜 k f (U ×ˢ V)) {x₀ : E} {y₀ : F} (hx : x₀ ∈ U)
    (hy : y₀ ∈ V) (hz : f (x₀, y₀) = 0) (e : F ≃L[𝕜] F)
    (he : LC.fderivWithin 𝕜 (fun y ↦ f (x₀, y)) V y₀ = (e : F →L[𝕜] F)) :
    ∃ u : Set E, IsOpen u ∧ x₀ ∈ u ∧ ∃ V₀ ⊆ V, IsOpen V₀ ∧ y₀ ∈ V₀ ∧
      ∃ g : E → F, LC.ContDiffOn 𝕜 k g (U ∩ u) ∧ MapsTo g (U ∩ u) V₀ ∧
        ∀ x ∈ U ∩ u, ∀ y ∈ V₀, f (x, y) = 0 ↔ y = g x := by
  sorry

end Parameters

/-- Beyond Banach spaces an invertible differential does not make a smooth map locally
injective: on `ℝ^ℕ`, `x ↦ (xₙ - xₙ₊₁²)ₙ` (README §6.2). -/
theorem not_injOn_of_fderiv_eq_id :
    LC.ContDiff ℝ ⊤ (fun x : ℕ → ℝ ↦ fun n ↦ x n - x (n + 1) ^ 2) ∧
      LC.fderiv ℝ (fun x : ℕ → ℝ ↦ fun n ↦ x n - x (n + 1) ^ 2) 0 = ContinuousLinearMap.id ℝ _ ∧
      ∀ U ∈ 𝓝 (0 : ℕ → ℝ), ¬ InjOn (fun x : ℕ → ℝ ↦ fun n ↦ x n - x (n + 1) ^ 2) U := by
  sorry

/-- Non-uniqueness for a linear differential equation on `ℝ^ℕ` [GN26, Example 2.4.3]
(README §6.2). -/
theorem leftShift_ode_not_unique :
    let A : (ℕ → ℝ) →L[ℝ] (ℕ → ℝ) :=
      ContinuousLinearMap.pi fun n ↦ ContinuousLinearMap.proj (n + 1)
    let η : ℝ → ℕ → ℝ := fun t n ↦ iteratedDeriv n expNegInvGlue t
    LC.ContDiff ℝ ⊤ η ∧ η 0 = 0 ∧ (∀ t, HasDerivAt η (A (η t)) t) ∧
      ∀ ε > 0, ∃ t ∈ Ioo (-ε) ε, η t ≠ 0 := by
  sorry

/-- Non-existence for a linear differential equation on the finitely supported sequences, for
every vector topology in which the right shift and the coordinates are continuous
[GN26, Example 2.4.2] (README §6.2). The space carries the topology as a type `V` identified
with `ℕ →₀ ℝ` by a linear equivalence `e`. -/
theorem rightShift_ode_no_solution {V : Type*} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]
    [IsTopologicalAddGroup V] [ContinuousSMul ℝ V] (e : V ≃ₗ[ℝ] (ℕ →₀ ℝ))
    (hA : Continuous (e.symm.toLinearMap ∘ₗ Finsupp.lmapDomain ℝ ℝ Nat.succ ∘ₗ e.toLinearMap))
    (heval : ∀ n : ℕ, Continuous (Finsupp.lapply (R := ℝ) (M := ℝ) n ∘ₗ e.toLinearMap))
    {ε : ℝ} (hε : 0 < ε) :
    ¬ ∃ γ : ℝ → V, γ 0 = e.symm (Finsupp.single 0 1) ∧ ∀ t ∈ Ioo (-ε) ε,
      HasDerivAt γ ((e.symm.toLinearMap ∘ₗ Finsupp.lmapDomain ℝ ℝ Nat.succ ∘ₗ e.toLinearMap)
        (γ t)) t := by
  sorry

/-! ## Layer 7: the interface for manifolds -/

section Manifold

variable {E : Type*} [AddCommGroup E] [Module 𝕜 E] [TopologicalSpace E] [IsTopologicalAddGroup E]
  [ContinuousSMul 𝕜 E]
variable {H : Type*} [TopologicalSpace H]

variable (𝕜 E H) in
/-- A model with corners on a topological vector space, field for field as Mathlib's
`ModelWithCorners` (README §7.1). -/
structure LC.ModelWithCorners extends PartialEquiv H E where
  source_eq : source = univ
  convex_range' : Convex 𝕜 (range toPartialEquiv)
  nonempty_interior' : (interior (range toPartialEquiv)).Nonempty
  continuous_toFun : Continuous toFun := by fun_prop
  continuous_invFun : Continuous invFun := by fun_prop

namespace LC.ModelWithCorners

/-- A model is applied as its forward map, as in Mathlib. -/
instance : CoeFun (LC.ModelWithCorners 𝕜 E H) (fun _ ↦ H → E) :=
  ⟨fun I ↦ I.toFun⟩

/-- The inverse of a model, as Mathlib's `ModelWithCorners.symm`. -/
protected def symm (I : LC.ModelWithCorners 𝕜 E H) : PartialEquiv E H :=
  I.toPartialEquiv.symm

/-- The class `I.Boundaryless`, as Mathlib's `ModelWithCorners.Boundaryless`. -/
class Boundaryless (I : LC.ModelWithCorners 𝕜 E H) : Prop where
  range_eq_univ : range I = univ

/-- The range of a model is locally convex with dense interior, and so is every subset of it that
is open in it (README §7.1). -/
theorem isLocallyConvexSet_range_inter [PolynormableSpace 𝕜 E] (I : LC.ModelWithCorners 𝕜 E H)
    {u : Set E} (hu : IsOpen u) :
    IsLocallyConvexSet 𝕜 (range I ∩ u) ∧ range I ∩ u ⊆ closure (interior (range I ∩ u)) := by
  sorry

end LC.ModelWithCorners

variable (𝕜 E) in
/-- Mathlib's `modelWithCornersSelf`: the identity of `E` (README §7.1). -/
def LC.modelWithCornersSelf : LC.ModelWithCorners 𝕜 E E where
  toPartialEquiv := PartialEquiv.refl E
  source_eq := rfl
  convex_range' := by
    simpa [PartialEquiv.refl_coe, range_id] using (convex_univ : Convex 𝕜 (univ : Set E))
  nonempty_interior' := ⟨0, by simp [PartialEquiv.refl_coe, range_id]⟩
  continuous_toFun := continuous_id
  continuous_invFun := continuous_id

/-- Products of models, on Mathlib's `ModelProd` (README §7.1). -/
def LC.ModelWithCorners.prod {E' H' : Type*} [AddCommGroup E'] [Module 𝕜 E'] [TopologicalSpace E']
    [IsTopologicalAddGroup E'] [ContinuousSMul 𝕜 E'] [TopologicalSpace H']
    (I : LC.ModelWithCorners 𝕜 E H) (I' : LC.ModelWithCorners 𝕜 E' H') :
    LC.ModelWithCorners 𝕜 (E × E') (ModelProd H H') where
  toPartialEquiv := I.toPartialEquiv.prod I'.toPartialEquiv
  source_eq := by simp [I.source_eq, I'.source_eq]
  convex_range' := by
    have : range (I.toPartialEquiv.prod I'.toPartialEquiv) =
        range I.toPartialEquiv ×ˢ range I'.toPartialEquiv := by
      ext ⟨a, b⟩
      simp [Prod.ext_iff]
    rw [this]
    exact I.convex_range'.prod I'.convex_range'
  nonempty_interior' := by
    have : range (I.toPartialEquiv.prod I'.toPartialEquiv) =
        range I.toPartialEquiv ×ˢ range I'.toPartialEquiv := by
      ext ⟨a, b⟩
      simp [Prod.ext_iff]
    rw [this, interior_prod_eq]
    exact I.nonempty_interior'.prod I'.nonempty_interior'
  continuous_toFun := I.continuous_toFun.prodMap I'.continuous_toFun
  continuous_invFun := I.continuous_invFun.prodMap I'.continuous_invFun

section Normed

variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']

/-- The range of a Mathlib model is convex over `𝕜` (README §7.1), from Mathlib's
`ModelWithCorners.convex_range` and `convex_RCLike_iff_convex_real`. -/
theorem LC.convex_range_ofNormed (I : _root_.ModelWithCorners 𝕜 E' H) :
    Convex 𝕜 (range I.toPartialEquiv) := by
  sorry

/-- A Mathlib model with corners on a normed space is a model in the sense of this roadmap
(README §7.1). -/
def LC.ModelWithCorners.ofNormed (I : _root_.ModelWithCorners 𝕜 E' H) :
    LC.ModelWithCorners 𝕜 E' H where
  toPartialEquiv := I.toPartialEquiv
  source_eq := I.source_eq
  convex_range' := LC.convex_range_ofNormed I
  nonempty_interior' := I.nonempty_interior'
  continuous_toFun := I.continuous_toFun
  continuous_invFun := I.continuous_invFun

/-- The coercion `↑I` of a Mathlib model (README §7.1). -/
instance : Coe (_root_.ModelWithCorners 𝕜 E' H) (LC.ModelWithCorners 𝕜 E' H) :=
  ⟨LC.ModelWithCorners.ofNormed⟩

/-- On a normed space every model of this roadmap comes from exactly one Mathlib model
(README §7.1): the inverse keeps the partial equivalence and turns `Convex 𝕜` into Mathlib's
field `convex_range'` through `Convex.convex_isRCLikeNormedField`. -/
theorem LC.ModelWithCorners.ofNormed_bijective :
    Bijective (LC.ModelWithCorners.ofNormed : _root_.ModelWithCorners 𝕜 E' H → _) := by
  sorry

/-- On a normed space the two notions of model with corners are the same (README §7.1). -/
def LC.ModelWithCorners.equivNormed :
    _root_.ModelWithCorners 𝕜 E' H ≃ LC.ModelWithCorners 𝕜 E' H :=
  Equiv.ofBijective _ LC.ModelWithCorners.ofNormed_bijective

end Normed

variable (n : ℕ∞) (I : LC.ModelWithCorners 𝕜 E H)

/-- The law `comp` of `LC.contDiffPregroupoid` (README §7.2), by `LC.ContDiffOn.comp`: the target
set `I.symm ⁻¹' v ∩ range I` is locally convex. -/
theorem LC.contDiffPregroupoid_comp [PolynormableSpace 𝕜 E] [T2Space E] {f g : H → H}
    {u v : Set H} (hf : LC.ContDiffOn 𝕜 n (I ∘ f ∘ I.symm) (I.symm ⁻¹' u ∩ range I))
    (hg : LC.ContDiffOn 𝕜 n (I ∘ g ∘ I.symm) (I.symm ⁻¹' v ∩ range I)) (hu : IsOpen u)
    (hv : IsOpen v) (huv : IsOpen (u ∩ f ⁻¹' v)) :
    LC.ContDiffOn 𝕜 n (I ∘ (g ∘ f) ∘ I.symm) (I.symm ⁻¹' (u ∩ f ⁻¹' v) ∩ range I) := by
  sorry

/-- The law `id_mem` of `LC.contDiffPregroupoid` (README §7.2). -/
theorem LC.contDiffPregroupoid_id :
    LC.ContDiffOn 𝕜 n (I ∘ id ∘ I.symm) (I.symm ⁻¹' univ ∩ range I) := by
  sorry

/-- The law `locality` of `LC.contDiffPregroupoid` (README §7.2). -/
theorem LC.contDiffPregroupoid_locality {f : H → H} {u : Set H} (hu : IsOpen u)
    (h : ∀ x ∈ u, ∃ v, IsOpen v ∧ x ∈ v ∧
      LC.ContDiffOn 𝕜 n (I ∘ f ∘ I.symm) (I.symm ⁻¹' (u ∩ v) ∩ range I)) :
    LC.ContDiffOn 𝕜 n (I ∘ f ∘ I.symm) (I.symm ⁻¹' u ∩ range I) := by
  sorry

/-- The law `congr` of `LC.contDiffPregroupoid` (README §7.2). -/
theorem LC.contDiffPregroupoid_congr {f g : H → H} {u : Set H} (hu : IsOpen u)
    (hfg : ∀ x ∈ u, g x = f x) (hf : LC.ContDiffOn 𝕜 n (I ∘ f ∘ I.symm) (I.symm ⁻¹' u ∩ range I)) :
    LC.ContDiffOn 𝕜 n (I ∘ g ∘ I.symm) (I.symm ⁻¹' u ∩ range I) := by
  sorry

/-- Mathlib's `contDiffPregroupoid`, with the Bastiani calculus (README §7.2). -/
def LC.contDiffPregroupoid [PolynormableSpace 𝕜 E] [T2Space E] : Pregroupoid H where
  property f s := LC.ContDiffOn 𝕜 n (I ∘ f ∘ I.symm) (I.symm ⁻¹' s ∩ range I)
  comp hf hg hu hv huv := LC.contDiffPregroupoid_comp n I hf hg hu hv huv
  id_mem := LC.contDiffPregroupoid_id n I
  locality hu h := LC.contDiffPregroupoid_locality n I hu h
  congr hu hfg hf := LC.contDiffPregroupoid_congr n I hu hfg hf

/-- Mathlib's `contDiffGroupoid`, with the Bastiani calculus (README §7.2). -/
def LC.contDiffGroupoid [PolynormableSpace 𝕜 E] [T2Space E] : StructureGroupoid H :=
  Pregroupoid.groupoid (LC.contDiffPregroupoid n I)

/-- The groupoid is closed under restriction (README §7.2); the README registers this as an
instance. -/
theorem LC.closedUnderRestriction_contDiffGroupoid [PolynormableSpace 𝕜 E] [T2Space E] :
    ClosedUnderRestriction (LC.contDiffGroupoid n I) := by
  sorry

/-- The groupoid decreases with the order (README §7.2). -/
theorem LC.contDiffGroupoid_le [PolynormableSpace 𝕜 E] [T2Space E] {m : ℕ∞} (hmn : m ≤ n) :
    LC.contDiffGroupoid n I ≤ LC.contDiffGroupoid m I := by
  sorry

/-- At order `0` the groupoid is the continuous groupoid (README §7.2). -/
theorem LC.contDiffGroupoid_zero_eq [PolynormableSpace 𝕜 E] [T2Space E] :
    LC.contDiffGroupoid 0 I = continuousGroupoid H := by
  sorry

section Normed

variable {E' : Type*} [NormedAddCommGroup E'] [NormedSpace 𝕜 E']

/-- At order `∞` the groupoid of a Mathlib model is Mathlib's (README §7.2). -/
theorem LC.contDiffGroupoid_top_ofNormed (J : _root_.ModelWithCorners 𝕜 E' H) :
    LC.contDiffGroupoid ⊤ (LC.ModelWithCorners.ofNormed J) = _root_.contDiffGroupoid ∞ J := by
  sorry

/-- At finite orders Mathlib's groupoid is contained in this roadmap's (README §7.2). -/
theorem contDiffGroupoid_le_lc (k : ℕ) (J : _root_.ModelWithCorners 𝕜 E' H) :
    _root_.contDiffGroupoid k J ≤ LC.contDiffGroupoid k (LC.ModelWithCorners.ofNormed J) := by
  sorry

/-- At finite orders, with a shift of one, this roadmap's groupoid is contained in Mathlib's
(README §7.2). -/
theorem LC.contDiffGroupoid_succ_le (k : ℕ) (J : _root_.ModelWithCorners 𝕜 E' H) :
    LC.contDiffGroupoid (k + 1) (LC.ModelWithCorners.ofNormed J) ≤ _root_.contDiffGroupoid k J := by
  sorry

/-- On finite-dimensional model spaces the two groupoids agree at every order (README §7.2). -/
theorem LC.contDiffGroupoid_ofNormed_of_finiteDimensional [FiniteDimensional 𝕜 E'] (k : ℕ∞)
    (J : _root_.ModelWithCorners 𝕜 E' H) :
    LC.contDiffGroupoid k (LC.ModelWithCorners.ofNormed J) =
      _root_.contDiffGroupoid (k : WithTop ℕ∞) J := by
  sorry

end Normed

variable {E' : Type*} [AddCommGroup E'] [Module 𝕜 E'] [TopologicalSpace E']
  [IsTopologicalAddGroup E'] [ContinuousSMul 𝕜 E']
variable {H' : Type*} [TopologicalSpace H'] (I' : LC.ModelWithCorners 𝕜 E' H')

/-- The property in the model spaces that defines `C^n` maps between manifolds (README §7.3): for
every finite `m ≤ n`, near `I x` the function read in the models agrees, on the image of
`insert x s`, with a map `g` that is `C^m` within the range of `I` and takes its values in the
range of `I'`. -/
def LC.ContDiffWithinAtProp (I : LC.ModelWithCorners 𝕜 E H) (I' : LC.ModelWithCorners 𝕜 E' H')
    (n : ℕ∞) (f : H → H') (s : Set H) (x : H) : Prop :=
  ∀ m : ℕ, (m : ℕ∞) ≤ n → ∃ g : E → E',
    LC.ContDiffWithinAt 𝕜 m g (range I) (I x) ∧
    (∀ᶠ y in 𝓝[range I] (I x), g y ∈ range I') ∧
    (I' ∘ f ∘ I.symm) =ᶠ[𝓝[I.symm ⁻¹' insert x s ∩ range I] (I x)] g

/-- Mathlib's `contDiffWithinAt_localInvariantProp_of_le` (README §7.3). -/
theorem LC.contDiffWithinAt_localInvariantProp_of_le [PolynormableSpace 𝕜 E] [T2Space E]
    [PolynormableSpace 𝕜 E'] [T2Space E'] {m : ℕ∞} (hnm : n ≤ m) :
    (LC.contDiffGroupoid m I).LocalInvariantProp (LC.contDiffGroupoid m I')
      (LC.ContDiffWithinAtProp I I' n) := by
  sorry

/-- Within a neighbourhood of the point the property is the expected one (README §7.3). -/
theorem LC.contDiffWithinAtProp_iff_of_mem_nhds {f : H → H'} {s : Set H} {x : H} (hs : s ∈ 𝓝 x) :
    LC.ContDiffWithinAtProp I I' n f s x ↔
      LC.ContDiffWithinAt 𝕜 n (I' ∘ f ∘ I.symm) (range I) (I x) := by
  sorry

section Normed

variable {F₁ F₂ : Type*} [NormedAddCommGroup F₁] [NormedSpace 𝕜 F₁] [NormedAddCommGroup F₂]
  [NormedSpace 𝕜 F₂] (J : _root_.ModelWithCorners 𝕜 F₁ H) (J' : _root_.ModelWithCorners 𝕜 F₂ H')

/-- At order `∞` the property implies Mathlib's, for Mathlib models (README §7.3). -/
theorem LC.ContDiffWithinAtProp.contDiffWithinAtProp {f : H → H'} {s : Set H} {x : H}
    (h : LC.ContDiffWithinAtProp (LC.ModelWithCorners.ofNormed J)
      (LC.ModelWithCorners.ofNormed J') ⊤ f s x) :
    _root_.ContDiffWithinAtProp J J' ∞ f s x := by
  sorry

/-- Within a neighbourhood of the point the property is Mathlib's at order `∞` (README §7.3). -/
theorem LC.contDiffWithinAtProp_ofNormed_iff {f : H → H'} {s : Set H} {x : H} (hs : s ∈ 𝓝 x) :
    LC.ContDiffWithinAtProp (LC.ModelWithCorners.ofNormed J)
        (LC.ModelWithCorners.ofNormed J') ⊤ f s x ↔
      _root_.ContDiffWithinAtProp J J' ∞ f s x := by
  sorry

end Normed

end Manifold

end TauCetiRoadmap.BastianiCalculus
