import Mathlib

/-!
# Indecomposable continua: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib, each with `sorry`, together with the five
definitions they need; every definition has a real body.

A continuum is a compact connected Hausdorff space, written out as the instances
`[CompactSpace X] [T2Space X] [ConnectedSpace X]`; Mathlib's `ConnectedSpace` includes
nonemptiness. Subcontinua are taken to be closed connected subsets, which in a compact Hausdorff
space are the same as the compact connected ones. A space is *decomposable* (`IsDecomposable`)
if it is the union of two proper closed connected subsets, and indecomposable continua are the
continua `X` with `¬ IsDecomposable X`; the one-point continuum is indecomposable. The composant
`composant p` of a point is the union of the proper closed preconnected subsets containing `p`;
in the one-point space it is empty.

Inverse limits are taken over `ℕ` with bonding maps `f n : X (n + 1) → X n` (`inverseLimit`),
as subsets of the product `∀ n, X n` with the product topology; a subset is used as a space with
the subspace topology. `knasterMap p` is the map of `[0, 1]` that is affine on each
`[i / p, (i + 1) / p]` and sends `i / p` to `0` for even `i` and to `1` for odd `i`.
-/

noncomputable section

open Set Topology
open scoped Cardinal

namespace TauCetiRoadmap.IndecomposableContinua

/-! ## Layer 1: decomposable continua -/

/-- 1.1 **Boundary bumping.** In a compact connected Hausdorff space, if `U` is an open set other
than the whole space, the connected component of `closure U` through any point of `closure U`
meets the frontier of `U`. -/
theorem connectedComponentIn_closure_inter_frontier_nonempty {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [ConnectedSpace X] {U : Set X} (hU : IsOpen U)
    (hUne : U ≠ univ) {x : X} (hx : x ∈ closure U) :
    (connectedComponentIn (closure U) x ∩ frontier U).Nonempty := by
  sorry

/-- 1.2 A space is **decomposable** if it is the union of two closed connected subsets, neither
of which is the whole space. -/
def IsDecomposable (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ A B : Set X, IsClosed A ∧ IsConnected A ∧ A ≠ univ ∧
    IsClosed B ∧ IsConnected B ∧ B ≠ univ ∧ A ∪ B = univ

/-- 1.2 **The interior criterion.** A connected space is decomposable exactly when some closed
connected subset other than the whole space has nonempty interior. -/
theorem isDecomposable_iff_exists_interior_nonempty {X : Type*} [TopologicalSpace X]
    [ConnectedSpace X] :
    IsDecomposable X ↔
      ∃ K : Set X, IsClosed K ∧ IsConnected K ∧ K ≠ univ ∧ (interior K).Nonempty := by
  sorry

/-! ## Layer 2: composants -/

/-- 2.1 The **composant** of `p`: the union of the closed preconnected subsets that contain `p`
and are not the whole space. -/
def composant {X : Type*} [TopologicalSpace X] (p : X) : Set X :=
  ⋃₀ {A : Set X | IsClosed A ∧ IsPreconnected A ∧ A ≠ univ ∧ p ∈ A}

/-- 2.1 In a compact connected Hausdorff space with at least two points, every composant is
dense. -/
theorem dense_composant_of_nontrivial {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [ConnectedSpace X] [Nontrivial X] (p : X) : Dense (composant p) := by
  sorry

/-- 2.2 In a space that is not decomposable, two composants are equal or disjoint. -/
theorem composant_eq_or_disjoint_of_not_isDecomposable {X : Type*} [TopologicalSpace X]
    (hX : ¬ IsDecomposable X) (p q : X) :
    composant p = composant q ∨ Disjoint (composant p) (composant q) := by
  sorry

/-- 2.3 In a second-countable connected space that is not decomposable, in particular in an
indecomposable metrizable continuum, every composant is meagre. -/
theorem isMeagre_composant_of_not_isDecomposable {X : Type*} [TopologicalSpace X]
    [SecondCountableTopology X] [ConnectedSpace X] (hX : ¬ IsDecomposable X) (p : X) :
    IsMeagre (composant p) := by
  sorry

/-- 2.4 **Mazurkiewicz's theorem.** An indecomposable metrizable continuum with at least two
points has exactly continuum many composants. -/
theorem mk_range_composant_eq_continuum {X : Type*} [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    (hX : ¬ IsDecomposable X) : #(range (composant : X → Set X)) = 𝔠 := by
  sorry

/-! ## Layer 3: irreducibility -/

/-- 3.1 **Three points of irreducibility.** A metrizable continuum is indecomposable exactly when
it has points `a, b, c` such that no closed preconnected proper subset contains two of them, that
is, `b` and `c` lie outside the composant of `a` and `c` outside that of `b`. With two points or
more such `a, b, c` are distinct; in the one-point continuum `a = b = c` is allowed. -/
theorem not_isDecomposable_iff_exists_three {X : Type*} [TopologicalSpace X]
    [TopologicalSpace.MetrizableSpace X] [CompactSpace X] [ConnectedSpace X] :
    ¬ IsDecomposable X ↔
      ∃ a b c : X, b ∉ composant a ∧ c ∉ composant a ∧ c ∉ composant b := by
  sorry

/-! ## Layer 4: inverse limits -/

/-- 4.1 The **inverse limit** of a sequence of maps `f n : X (n + 1) → X n`: the sequences
`x` with `f n (x (n + 1)) = x n` for every `n`, as a subset of the product. -/
def inverseLimit {X : ℕ → Type*} (f : ∀ n, X (n + 1) → X n) : Set (∀ n, X n) :=
  {x | ∀ n, f n (x (n + 1)) = x n}

/-- 4.1 The inverse limit of a sequence of continua and continuous maps is a continuum: it is
compact and connected (in particular nonempty) in the product. -/
theorem isCompact_inverseLimit_and_isConnected {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)] [∀ n, ConnectedSpace (X n)]
    {f : ∀ n, X (n + 1) → X n} (hf : ∀ n, Continuous (f n)) :
    IsCompact (inverseLimit f) ∧ IsConnected (inverseLimit f) := by
  sorry

/-- 4.2 A map `f : X → Y` is **indecomposable** if, whenever `X` is the union of two closed
connected subsets, one of them is mapped onto `Y`. -/
def IsIndecomposableMap {X Y : Type*} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ A B : Set X, IsClosed A → IsConnected A → IsClosed B → IsConnected B → A ∪ B = univ →
    f '' A = univ ∨ f '' B = univ

/-- 4.2 An inverse limit of continua whose bonding maps are continuous and indecomposable is
not decomposable. -/
theorem not_isDecomposable_inverseLimit {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
    [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)] [∀ n, ConnectedSpace (X n)]
    {f : ∀ n, X (n + 1) → X n} (hf : ∀ n, Continuous (f n))
    (hind : ∀ n, IsIndecomposableMap (f n)) : ¬ IsDecomposable (inverseLimit f) := by
  sorry

/-- 4.3 The **Knaster map** `w_p` of `[0, 1]`: affine on each `[i / p, (i + 1) / p]`, with
`w_p (i / p) = 0` for even `i` and `1` for odd `i`; `w_2` is the tent map `t ↦ 1 - |2t - 1|`.
The outer `Set.projIcc` only packages the value, which already lies in `[0, 1]`. -/
def knasterMap (p : ℕ) (x : unitInterval) : unitInterval :=
  Set.projIcc 0 1 zero_le_one (1 - |1 - 2 * Int.fract ((p : ℝ) * x / 2)|)

/-- 4.3 **Knaster continua.** For bonding maps `w_{p n}` with every `p n ≥ 2`, the inverse limit
of copies of `[0, 1]` is a nondegenerate indecomposable continuum. With `p n = 2` for all `n` it
is the buckethandle. -/
theorem knaster_inverseLimit {p : ℕ → ℕ} (hp : ∀ n, 2 ≤ p n) :
    IsConnected (inverseLimit (X := fun _ => unitInterval) fun n => knasterMap (p n)) ∧
      (inverseLimit (X := fun _ => unitInterval) fun n => knasterMap (p n)).Nontrivial ∧
      ¬ IsDecomposable (inverseLimit (X := fun _ => unitInterval) fun n => knasterMap (p n)) := by
  sorry

end TauCetiRoadmap.IndecomposableContinua
