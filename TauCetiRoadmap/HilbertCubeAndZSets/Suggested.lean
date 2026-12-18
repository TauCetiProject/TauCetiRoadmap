module

public import Mathlib

/-!
# The Hilbert cube, the countable product of lines, and Z-sets: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
principal definitions and headline theorems against the pinned Mathlib, every theorem with `sorry`;
every definition has a real body. The README's remaining targets, API lists, routes and Checks are
not restated, and the forms below are suggestions, not an exhaustive checklist. Every headline
theorem of the README is statable at the pins.

The Hilbert cube is `ℕ → unitInterval`, the product of lines is `ℕ → ℝ`, and Hilbert space is
`lp (fun _ : ℕ => ℝ) 2`. ANRs, absolute retracts, open covers, closeness for open covers and
homotopy dense subsets are the notions of the AbsoluteRetractsAndExtensors roadmap (its
Conventions, §§1.1, 2.1 and 5.1). They are not declarations of the pinned libraries; the namespace
`AbsoluteRetracts` below defines them as that roadmap does, so that the statements here can be
written.
-/

@[expose] public section

universe u

namespace TauCetiRoadmap.HilbertCubeAndZSets

open Set Topology TopologicalSpace unitInterval

/-! ## Conventions: the notions of AbsoluteRetractsAndExtensors -/

namespace AbsoluteRetracts

/-- A metric absolute neighbourhood retract (AbsoluteRetractsAndExtensors, Conventions): a
metrizable space `X` such that for every closed embedding `e` of `X` into a metrizable space `Z`
there are an open `U ⊇ range e` and a continuous `r : U → X` with `r (e x) = x`. The empty space
is one. -/
def IsAbsoluteNeighborhoodRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ (U : Set Z) (_ : IsOpen U) (hU : range e ⊆ U) (r : C(U, X)),
        ∀ x, r ⟨e x, hU (mem_range_self x)⟩ = x

/-- An absolute retract (AbsoluteRetractsAndExtensors §1.1): a metrizable space that is a retract
of every metrizable space in which it is embedded as a closed subset. -/
def IsAbsoluteRetract (X : Type u) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
    ∀ (Z : Type u) [TopologicalSpace Z] [MetrizableSpace Z] (e : X → Z), IsClosedEmbedding e →
      ∃ r : C(Z, X), ∀ x, r (e x) = x

/-- An open cover, as a set of open sets with union the whole space
(AbsoluteRetractsAndExtensors §2.1). -/
def IsOpenCoverSet {Y : Type*} [TopologicalSpace Y] (𝒰 : Set (Set Y)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ

/-- Two functions are `𝒰`-close when each pair of values lies in a common member of `𝒰`
(AbsoluteRetractsAndExtensors §2.1). -/
def CoverClose {T Y : Type*} (𝒰 : Set (Set Y)) (f g : T → Y) : Prop :=
  ∀ t, ∃ U ∈ 𝒰, f t ∈ U ∧ g t ∈ U

/-- A homotopy dense subset (AbsoluteRetractsAndExtensors §5.1): the identity of `X` is the start
of a homotopy that maps `X` into `A` at every positive time. -/
def IsHomotopyDense {X : Type*} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ h : C(I × X, X), (∀ x, h (0, x) = x) ∧ ∀ (t : I) (x : X), 0 < t → h (t, x) ∈ A

end AbsoluteRetracts

open AbsoluteRetracts

/-! ## Layer 1: the Hilbert cube and the product of lines -/

/-- The Hilbert cube (README Conventions). -/
abbrev HilbertCube : Type := ℕ → unitInterval

/-- The standard metric of the Hilbert cube (README Conventions), as a function. -/
noncomputable def HilbertCube.rho (x y : HilbertCube) : ℝ :=
  ∑' n, (1 / 2 : ℝ) ^ (n + 1) * |(x n : ℝ) - y n|

/-- The pseudo-interior of the Hilbert cube. -/
def HilbertCube.pseudoInterior : Set HilbertCube :=
  {x | ∀ n, (x n : ℝ) ∈ Ioo (0 : ℝ) 1}

/-- The pseudo-boundary of the Hilbert cube. -/
def HilbertCube.pseudoBoundary : Set HilbertCube :=
  HilbertCube.pseudoInteriorᶜ

/-- The set `{x | x n = c}`; it is an endface when `c = 0` or `c = 1`. -/
def HilbertCube.endface (n : ℕ) (c : unitInterval) : Set HilbertCube :=
  {x | x n = c}

/-- README 1.1: the Hilbert cube is an absolute retract. -/
theorem HilbertCube.isAbsoluteRetract : IsAbsoluteRetract HilbertCube := by
  sorry

/-- README 1.1: the convex model of the Hilbert cube in Hilbert space. -/
theorem HilbertCube.nonempty_homeomorph_convexModel :
    Nonempty ({x : lp (fun _ : ℕ => ℝ) 2 | ∀ n, |x n| ≤ 1 / ((n : ℝ) + 1)} ≃ₜ HilbertCube) := by
  sorry

/-- README 1.2: the pseudo-interior is homeomorphic to the countable product of lines. -/
theorem HilbertCube.nonempty_homeomorph_pseudoInterior :
    Nonempty (HilbertCube.pseudoInterior ≃ₜ (ℕ → ℝ)) := by
  sorry

/-- README 1.2: the pseudo-interior is homotopy dense in the Hilbert cube. -/
theorem HilbertCube.isHomotopyDense_pseudoInterior :
    IsHomotopyDense HilbertCube.pseudoInterior := by
  sorry

/-- README 1.2: the pseudo-boundary is homotopy dense in the Hilbert cube. -/
theorem HilbertCube.isHomotopyDense_pseudoBoundary :
    IsHomotopyDense HilbertCube.pseudoBoundary := by
  sorry

/-! ## Layer 2: Z-sets -/

section ZSet

variable {X : Type u} [TopologicalSpace X]

/-- A Z-set (README Conventions and 2.1): a closed set `A` such that the identity is `𝒰`-close,
for every open cover `𝒰`, to a map into the complement of `A`. -/
def IsZSet (A : Set X) : Prop :=
  IsClosed A ∧ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
    ∃ f : C(X, X), (∀ x, f x ∉ A) ∧ CoverClose 𝒰 f id

/-- A strong Z-set (README Conventions): the approximating maps have range with closure disjoint
from `A`. -/
def IsStrongZSet (A : Set X) : Prop :=
  IsClosed A ∧ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 →
    ∃ f : C(X, X), Disjoint (closure (range f)) A ∧ CoverClose 𝒰 f id

/-- A Z-embedding: a closed embedding whose range is a Z-set. -/
def IsZEmbedding {K : Type*} [TopologicalSpace K] (e : K → X) : Prop :=
  IsClosedEmbedding e ∧ IsZSet (range e)

/-- README 2.1: in a metrizable space a Z-set has empty interior. -/
theorem IsZSet.interior_eq_empty [MetrizableSpace X] {A : Set X} (h : IsZSet A) :
    interior A = ∅ := by
  sorry

/-- README 2.2: in an ANR, the Z-sets are the closed sets with homotopy dense complement. -/
theorem isZSet_iff_isHomotopyDense_compl (hX : IsAbsoluteNeighborhoodRetract X) {A : Set X}
    (hA : IsClosed A) : IsZSet A ↔ IsHomotopyDense Aᶜ := by
  sorry

/-- README 2.2: in an ANR, a closed set is a Z-set exactly when maps of cubes can be approximated
by maps into its complement. -/
theorem isZSet_iff_forall_cube (hX : IsAbsoluteNeighborhoodRetract X) {A : Set X}
    (hA : IsClosed A) :
    IsZSet A ↔ ∀ (n : ℕ) (f : C(Fin n → unitInterval, X)) (𝒰 : Set (Set X)), IsOpenCoverSet 𝒰 →
      ∃ g : C(Fin n → unitInterval, X), (∀ p, g p ∉ A) ∧ CoverClose 𝒰 g f := by
  sorry

/-- README 2.2: in a completely metrizable ANR, a closed countable union of Z-sets is a Z-set. -/
theorem isZSet_iUnion [IsCompletelyMetrizableSpace X] (hX : IsAbsoluteNeighborhoodRetract X)
    {A : ℕ → Set X} (hA : ∀ n, IsZSet (A n)) (hcl : IsClosed (⋃ n, A n)) : IsZSet (⋃ n, A n) := by
  sorry

end ZSet

/-- README 2.2: the endfaces `{x | x n = 0}` and `{x | x n = 1}` of the Hilbert cube are Z-sets. -/
theorem HilbertCube.isZSet_endface (n : ℕ) {c : unitInterval} (hc : c = 0 ∨ c = 1) :
    IsZSet (HilbertCube.endface n c) := by
  sorry

/-- README 2.2: every point of the Hilbert cube is a Z-set. -/
theorem HilbertCube.isZSet_singleton (x : HilbertCube) : IsZSet ({x} : Set HilbertCube) := by
  sorry

/-- README 2.3: for a compact metrizable space `A`, the Z-embeddings of `A` in the Hilbert cube
form a dense `G_δ` subset of `C(A, Q)`, whose compact-open topology is the topology of uniform
convergence. -/
theorem HilbertCube.isGδ_and_dense_setOf_isZEmbedding (A : Type u) [TopologicalSpace A]
    [CompactSpace A] [MetrizableSpace A] :
    IsGδ {f : C(A, HilbertCube) | IsZEmbedding f} ∧
      Dense {f : C(A, HilbertCube) | IsZEmbedding f} := by
  sorry

/-! ## Layer 3: homeomorphism extension and homogeneity -/

/-- README 3.1, Anderson's homeomorphism extension theorem with estimates: for `ε > 0`, a
homeomorphism between Z-sets of the Hilbert cube that moves no point by `ε` or more extends to a
homeomorphism of the Hilbert cube with the same property. -/
theorem HilbertCube.exists_homeomorph_extension {A B : Set HilbertCube} (hA : IsZSet A)
    (hB : IsZSet B) (h : A ≃ₜ B) {ε : ℝ} (hε₀ : 0 < ε)
    (hε : ∀ a : A, HilbertCube.rho (h a) a < ε) :
    ∃ H : HilbertCube ≃ₜ HilbertCube, (∀ a : A, H a = h a) ∧ ∀ x, HilbertCube.rho (H x) x < ε := by
  sorry

/-- README 3.2: the Hilbert cube is homogeneous. -/
theorem HilbertCube.exists_homeomorph_apply_eq (x y : HilbertCube) :
    ∃ H : HilbertCube ≃ₜ HilbertCube, H x = y := by
  sorry

/-- README 3.1: homeomorphisms between compact subsets of the product of lines extend. -/
theorem exists_homeomorph_extension_of_isCompact {K L : Set (ℕ → ℝ)} (hK : IsCompact K)
    (hL : IsCompact L) (h : K ≃ₜ L) :
    ∃ H : (ℕ → ℝ) ≃ₜ (ℕ → ℝ), ∀ a : K, H a = h a := by
  sorry

/-! ## Layer 4: cap sets and Anderson's theorem -/

/-- A cap set of the Hilbert cube (README 4.1). -/
def HilbertCube.IsCapSet (M : Set HilbertCube) : Prop :=
  ∃ T : ℕ → Set HilbertCube, Monotone T ∧ (∀ n, IsZSet (T n)) ∧ M = ⋃ n, T n ∧
    ∀ ε > 0, ∀ (n : ℕ) (K : Set HilbertCube), IsZSet K →
      ∃ m ≥ n, ∃ e : K → HilbertCube, IsEmbedding e ∧ (∀ x, e x ∈ T m) ∧
        (∀ x : K, (x : HilbertCube) ∈ T n → e x = x) ∧ ∀ x : K, HilbertCube.rho (e x) x < ε

/-- README 4.1: the pseudo-boundary is a cap set. -/
theorem HilbertCube.isCapSet_pseudoBoundary :
    HilbertCube.IsCapSet HilbertCube.pseudoBoundary := by
  sorry

/-- README 4.1: any two cap sets correspond under a homeomorphism close to the identity. -/
theorem HilbertCube.IsCapSet.exists_homeomorph_image_eq {M N : Set HilbertCube}
    (hM : HilbertCube.IsCapSet M) (hN : HilbertCube.IsCapSet N) {ε : ℝ} (hε : 0 < ε) :
    ∃ H : HilbertCube ≃ₜ HilbertCube, H '' M = N ∧ ∀ x, HilbertCube.rho (H x) x < ε := by
  sorry

/-- README 4.1: the complement of every cap set of the Hilbert cube is homeomorphic to the
countable product of lines. -/
theorem HilbertCube.IsCapSet.nonempty_homeomorph_compl {M : Set HilbertCube}
    (hM : HilbertCube.IsCapSet M) : Nonempty (↥Mᶜ ≃ₜ (ℕ → ℝ)) := by
  sorry

/-- README 4.2, Anderson's theorem: Hilbert space is homeomorphic to the countable product of
lines. -/
theorem nonempty_homeomorph_lp_two_pi_real :
    Nonempty (lp (fun _ : ℕ => ℝ) 2 ≃ₜ (ℕ → ℝ)) := by
  sorry

end TauCetiRoadmap.HilbertCubeAndZSets
