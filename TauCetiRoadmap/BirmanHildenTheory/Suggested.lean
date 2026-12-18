import Mathlib
import TauCeti.Geometry.Manifold.BranchedCover
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.Topology.Homeomorph.PreservingSet
import TauCeti.Topology.Homotopy.Isotopy.MappingClassGroup.Ambient
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.FiniteCWType
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic

/-!
# Birman–Hilden theory: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which carries every target, its
conventions, routes and Checks. This file states some of the roadmap's headline theorems against
the pinned Mathlib and Tau Ceti, each with `sorry`, as suggested forms. It is not an exhaustive
checklist, and the names are suggestions: an implementation may choose other names and packaging
when it states the same things.

Stated here, for closed surfaces and Tau Ceti's topological branched covers
`TauCeti.IsBranchedCover`, with mapping classes taken modulo ambient isotopy
(`TauCeti.ambientIsotopicToIdSubgroup`) and marked mapping classes read on the complement of the
marked set (`TauCeti.restrictComplHomeomorph`):

* fibre-preserving homeomorphisms (`IsFiberPreserving`, README §0.1), full ramification
  (`IsFullyRamified`, README §0.1) and the Birman–Hilden property in its lifting form
  (`HasBirmanHildenProperty`, README §0.5);
* the Birman–Hilden theorem for fully ramified covers of a closed orientable surface by a closed
  surface of negative Euler characteristic (`hasBirmanHildenProperty_of_isFullyRamified`,
  README §2.3, Winarski's theorem), and its corollary that a fibre-preserving homeomorphism
  isotopic to the identity is isotopic to it through fibre-preserving homeomorphisms
  (`exists_fiberPreserving_ambientIsotopy`, README §0.5 and §2.3);
* the liftability of every homeomorphism of the sphere preserving the branch set of a degree-two
  branched cover (`exists_lift_of_degree_two_of_sphere`, README §3.1);
* the affirmative answer to Magnus' question: the Artin action of the braid group on the free
  group stays faithful on the free product of cyclic groups of order `k`
  (`eq_one_of_artin_action_quotient_trivial`, README §4.4).

The braid group embeddings `B_{2g+1} ↪ Mod(Σ_g^1)` and `B_{2g+2} ↪ Mod(Σ_g^2)` of README Layer 4
need mapping class groups of surfaces with boundary fixed pointwise, which have no Lean carrier
for topological surfaces at the pins, and are stated in the README only. Surfaces with punctures
over the base's punctures (README §0.1) are likewise stated in the README only; the closed case
below is the one with carriers.
-/

namespace TauCetiRoadmap.BirmanHildenTheory

open scoped Manifold

variable {S X : Type*} [TopologicalSpace S] [TopologicalSpace X]

/-- A self-homeomorphism `f` of `S` is **fibre preserving** for `p : S → X` (README §0.1) when it
covers a self-homeomorphism of `X`: `p ∘ f = g ∘ p` for some `g`. For a surjective `p` the
homeomorphism `g` is determined by `f`. -/
def IsFiberPreserving (p : S → X) (f : S ≃ₜ S) : Prop :=
  ∃ g : X ≃ₜ X, ∀ s, p (f s) = g (p s)

/-- A map `p` with exponents `e` is **fully ramified** over `B` (README §0.1, Winarski's property
NU) when every point of `S` lying over `B` has exponent at least two: no branch point has an
unramified preimage. -/
def IsFullyRamified (p : S → X) (B : Set X) (e : S → ℕ) : Prop :=
  ∀ s, p s ∈ B → 2 ≤ e s

/-- The **Birman–Hilden property** of `p` with marked set `B` (README §0.5): whenever a
homeomorphism `g` of `X` preserving `B` has a lift `f` that is ambient isotopic to the identity
of `S`, the restriction of `g` to the complement of `B` is ambient isotopic to the identity, that
is, `g` is trivial in the mapping class group of `X` relative to `B`. -/
def HasBirmanHildenProperty (p : S → X) (B : Set X) : Prop :=
  ∀ (g : TauCeti.homeomorphPreservingSet B) (f : S ≃ₜ S),
    (∀ s, p (f s) = (g : X ≃ₜ X) (p s)) →
    f ∈ TauCeti.ambientIsotopicToIdSubgroup S →
    TauCeti.restrictComplHomeomorph B g ∈ TauCeti.ambientIsotopicToIdSubgroup (Bᶜ : Set X)

section Closed

variable [ChartedSpace (EuclideanHalfSpace 2) S] [ChartedSpace (EuclideanHalfSpace 2) X]
  [CompactSpace S] [T2Space S] [ConnectedSpace S] [BoundarylessManifold (𝓡∂ 2) S]
  [CompactSpace X] [T2Space X] [ConnectedSpace X] [BoundarylessManifold (𝓡∂ 2) X]
  [IsManifold (𝓡∂ 2) 1 X] [TauCeti.Orientable (𝓡∂ 2) X]
  [TauCeti.FiniteCWType S]

/-- **Winarski's theorem** (README §2.3; Winarski, Theorem 1.1): a fully ramified branched cover
`p : S → X` of a closed orientable surface by a closed surface of negative Euler characteristic
has the Birman–Hilden property with respect to its branch set. Regular covers (MacLachlan–Harvey),
solvable regular covers (Birman–Hilden) and unbranched covers (Aramayona–Leininger–Souto) are
fully ramified. The orientability of `X` is asked through a smooth structure, which the
topological statement does not otherwise use. -/
theorem hasBirmanHildenProperty_of_isFullyRamified {p : S → X} {B : Finset X} {e : S → ℕ}
    (hp : TauCeti.IsBranchedCover p B e) (hfr : IsFullyRamified p (B : Set X) e)
    (hχ : TauCeti.eulerChar S < 0) :
    HasBirmanHildenProperty p (B : Set X) :=
  sorry

/-- **Symmetric isotopies** (README §0.5, from §2.3): for a fully ramified branched cover of a
closed orientable surface by a closed surface of negative Euler characteristic, a fibre-preserving
homeomorphism ambient isotopic to the identity is the final map of an ambient isotopy all of whose
slices are fibre preserving. -/
theorem exists_fiberPreserving_ambientIsotopy {p : S → X} {B : Finset X} {e : S → ℕ}
    (hp : TauCeti.IsBranchedCover p B e) (hfr : IsFullyRamified p (B : Set X) e)
    (hχ : TauCeti.eulerChar S < 0) {f : S ≃ₜ S} (hf : IsFiberPreserving p f)
    (hf₀ : f ∈ TauCeti.ambientIsotopicToIdSubgroup S) :
    ∃ Φ : TauCeti.AmbientIsotopy S, Φ.finalHomeomorph = f ∧
      ∀ t : unitInterval, ∃ g : X ≃ₜ X, ∀ s, p (Φ.toContinuousMap (t, s)) = g (p s) :=
  sorry

/-- **Every homeomorphism lifts to the hyperelliptic cover** (README §3.1): for a branched cover
`p : S → X` of degree two over a sphere, every self-homeomorphism of `X` preserving the branch set
lifts to a self-homeomorphism of `S`. With `hasBirmanHildenProperty_of_isFullyRamified` this
identifies the symmetric mapping class group modulo the hyperelliptic involution with the whole
mapping class group of the sphere relative to the `2g + 2` branch points (README §3.2). -/
theorem exists_lift_of_degree_two_of_sphere {p : S → X} {B : Finset X} {e : S → ℕ}
    (hp : TauCeti.IsBranchedCover p B e)
    (hX : Nonempty (X ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1))
    (hdeg : ∀ x ∉ B, (p ⁻¹' {x}).ncard = 2) (g : TauCeti.homeomorphPreservingSet (B : Set X)) :
    ∃ f : S ≃ₜ S, ∀ s, p (f s) = (g : X ≃ₜ X) (p s) :=
  sorry

end Closed

section Magnus

open TauCeti TauCeti.BraidGroup

/-- The image of the generator `x_j` of `F_n` under GeometricTopology §4.2.8's Artin automorphism
`A_i : x_a ↦ x_a x_b x_a⁻¹, x_b ↦ x_a, x_j ↦ x_j (j ≠ a, b)`, with `a = strand i` and
`b = strandSucc i`. -/
def artinImage {n : ℕ} (i : Fin (n - 1)) (j : Fin n) : FreeGroup (Fin n) :=
  if j = strand i then
    FreeGroup.of (strand i) * FreeGroup.of (strandSucc i) * (FreeGroup.of (strand i))⁻¹
  else if j = strandSucc i then FreeGroup.of (strand i)
  else FreeGroup.of j

/-- The normal subgroup `F_{n,k}` of `F_n` normally generated by the `k`-th powers of the
generators, with quotient the free product of `n` cyclic groups of order `k` (README §4.4). -/
def powerNormalClosure (n k : ℕ) : Subgroup (FreeGroup (Fin n)) :=
  Subgroup.normalClosure (Set.range fun j : Fin n ↦ FreeGroup.of j ^ k)

/-- **Magnus' question** (README §4.4; Birman–Hilden 1973): for `k ≥ 2`, a braid acting trivially
on `F_n / F_{n,k}` through the Artin action is trivial. The action is any homomorphism with
GeometricTopology §4.2.8's formulas on the generators, which determine it. -/
theorem eq_one_of_artin_action_quotient_trivial (n k : ℕ) (hk : 2 ≤ k)
    (ρ : BraidGroup n →* MulAut (FreeGroup (Fin n)))
    (hρ : ∀ (i : Fin (n - 1)) (j : Fin n), ρ (sigma i) (FreeGroup.of j) = artinImage i j)
    (b : BraidGroup n)
    (hb : ∀ w : FreeGroup (Fin n),
      (QuotientGroup.mk (ρ b w) : FreeGroup (Fin n) ⧸ powerNormalClosure n k) =
        QuotientGroup.mk w) :
    b = 1 :=
  sorry

end Magnus

end TauCetiRoadmap.BirmanHildenTheory
