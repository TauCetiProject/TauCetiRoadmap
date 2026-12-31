import Mathlib
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic
import TauCeti.Topology.MappingTorus.Basic
import TauCeti.Topology.Circle.MatrixAction
import TauCeti.Topology.Homotopy.Isotopy.Basic
import TauCeti.Geometry.Manifold.Instances.AddCircle
import TauCeti.Geometry.Diffeomorphism.Diffeotopy.Basic

/-!
# Surface bundles and mapping class groups of spheres: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which carries every target, its
conventions, routes and Checks. This file states some of the roadmap's headline theorems against
the pinned Mathlib and Tau Ceti, each with `sorry`, as suggested forms. It is not an exhaustive
checklist, and the names are suggestions: an implementation may choose other names and packaging
when it states the same things.

Stated here:

* the linear representatives of torus mapping classes (README §4.1): every self-diffeomorphism of
  `UnitAddCircle × UnitAddCircle` is smoothly isotopic to the linear map `torusLinearMap A` of
  exactly one matrix (`existsUnique_diffeotopy_torusLinearMap`), and every self-homeomorphism of `S¹ × S¹` fixing the
  base point is isotopic to `A.torusHomeomorph` through homeomorphisms fixing it
  (`exists_ambientIsotopy_torusHomeomorph`);
* the torus bundle `torusBundle A`, Tau Ceti's topological mapping torus of `A.torusHomeomorph`,
  its fundamental group `ℤ² ⋊_A ℤ` (`nonempty_mulEquiv_fundamentalGroup_torusBundle`, README §4.3),
  the theorem that every fibre bundle over the circle, with any fibre, is a mapping torus
  (`exists_homeomorph_mappingTorus`, README §5.3) and its torus case with a linear monodromy
  (`exists_homeomorph_torusBundle`, README §4.4)
  and their classification up to homeomorphism by conjugacy of `A` or `A⁻¹` in `GL₂(ℤ)`
  (`nonempty_homeomorph_torusBundle_iff`, README §4.4);
* the triviality of every fibre bundle over `[0, 1]`, for an arbitrary fibre
  (`exists_homeomorph_prod_unitInterval`, README §5.1);
* the short exact sequence of fundamental groups of a fibre bundle with path-connected fibre over a
  base with `π₂ = 0` (`fundamentalGroup_fiberBundle_exact`, README §5.4);
* the action of the half twists on the free group in the convention of README §2.2
  (`halfTwistHom`), the braid relations, and the calibration of that convention against
  GeometricTopology §4.2.8's Artin representation: faithfulness and the image (README §2.3).

The isotopy classification of torus homeomorphisms (every self-homeomorphism of `S¹ × S¹` is
isotopic to `Matrix.GeneralLinearGroup.torusHomeomorph` of exactly one matrix) is
GeometricTopology §5.2's, which README §4.1 uses, and is not stated here. The gluing statement of
README §4.2 needs the smooth manifold obtained by gluing two manifolds along boundary components
(GeometricTopology §1.3), which has no carrier at the pins, and is stated in the README only.

The mapping class groups of marked and holed discs and spheres (README Layers 1 to 3) need a
mapping class group of surfaces with boundary and marked points, and the monodromy of README
Layers 5 and 6 takes values in the group `π₀G` of `G`-isotopy classes of a structure group (for
`G = F ≃ₜ F`, SurfaceGroupCharacterVarieties §2.1's `Mod^±(F)`); none of these has a Lean carrier
at the pins, so the theorems about monodromy and mapping classes are stated in the README only.
The bundles over graphs of README §6.1 and their fundamental groups need in addition the
realization of a Serre graph as a space (GraphsOfSpaces §2.1), which the pins lack.
The existence half of the classification over the circle needs no `π₀G` and is stated for every
fibre.
-/

namespace TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres

open Matrix
open scoped Manifold ContDiff

/-- The torus `S¹ × S¹`, the carrier of Tau Ceti's linear torus homeomorphisms. -/
abbrev Torus : Type := Circle × Circle

/-- The linear self-map `L_A : (x, y) ↦ (a₁₁ x + a₁₂ y, a₂₁ x + a₂₂ y)` of the torus
`T² = UnitAddCircle × UnitAddCircle` for `A ∈ GL₂(ℤ)` (README *Conventions*). Under
`AddCircle.homeomorphCircle` on each factor it is `A.torusHomeomorph`. -/
noncomputable def torusLinearMap (A : GL (Fin 2) ℤ) (p : UnitAddCircle × UnitAddCircle) :
    UnitAddCircle × UnitAddCircle :=
  ((A : Matrix (Fin 2) (Fin 2) ℤ) 0 0 • p.1 + (A : Matrix (Fin 2) (Fin 2) ℤ) 0 1 • p.2,
    (A : Matrix (Fin 2) (Fin 2) ℤ) 1 0 • p.1 + (A : Matrix (Fin 2) (Fin 2) ℤ) 1 1 • p.2)

/-- **Linear representatives of torus mapping classes** (README §4.1). Every self-diffeomorphism
`f` of the torus `UnitAddCircle × UnitAddCircle`, with Tau Ceti's analytic structure on each
factor, is smoothly isotopic to the linear map `L_A` of exactly one `A ∈ GL₂(ℤ)`, the action of
`f` on `H₁`: `f` is `L_A` followed by the final diffeomorphism of a diffeotopy. -/
theorem existsUnique_diffeotopy_torusLinearMap
    (f : (UnitAddCircle × UnitAddCircle) ≃ₘ^∞⟮𝓘(ℝ).prod 𝓘(ℝ), 𝓘(ℝ).prod 𝓘(ℝ)⟯
      (UnitAddCircle × UnitAddCircle)) :
    ∃! A : GL (Fin 2) ℤ,
      ∃ Φ : TauCeti.Diffeotopy (𝓘(ℝ).prod 𝓘(ℝ)) ∞ (UnitAddCircle × UnitAddCircle),
        ∀ x, Φ.final (torusLinearMap A x) = f x :=
  sorry

/-- **Linear representatives with a fixed point** (README §4.1). A self-homeomorphism `f` of
`S¹ × S¹` fixing the base point `1` is isotopic to the linear homeomorphism of some
`A ∈ GL₂(ℤ)` through homeomorphisms fixing `1`: `f` is `A.torusHomeomorph` followed by the final
map of an ambient isotopy each of whose slices fixes `1`. -/
theorem exists_ambientIsotopy_torusHomeomorph (f : Torus ≃ₜ Torus) (hf : f 1 = 1) :
    ∃ (A : GL (Fin 2) ℤ) (Φ : TauCeti.AmbientIsotopy Torus),
      (∀ t, Φ.toContinuousMap (t, 1) = 1) ∧ ∀ x, Φ.final (A.torusHomeomorph x) = f x :=
  sorry

/-- The torus bundle over the circle attached to `A`, as Tau Ceti's mapping torus (which
identifies `(φ x, t + 1)` with `(x, t)`) of the linear homeomorphism of `A`. In the transport
convention of README *Conventions* its monodromy along the positive loop is `A⁻¹`, and it is
homeomorphic to the README's `M_{A⁻¹}`. -/
abbrev torusBundle (A : GL (Fin 2) ℤ) : Type := TauCeti.MappingTorus A.torusHomeomorph

/-- The action of `GL₂(ℤ)` on `ℤ²`, written multiplicatively. -/
noncomputable def matrixMulAut (A : GL (Fin 2) ℤ) : MulAut (Multiplicative (Fin 2 → ℤ)) :=
  AddEquiv.toMultiplicative (LinearMap.GeneralLinearGroup.toLinearEquiv
    (Matrix.GeneralLinearGroup.toLin A)).toAddEquiv

/-- The semidirect product `ℤ² ⋊ ℤ` in which the generator of `ℤ` acts by `A`. -/
noncomputable def torusBundleGroupAction (A : GL (Fin 2) ℤ) :
    Multiplicative ℤ →* MulAut (Multiplicative (Fin 2 → ℤ)) :=
  zpowersHom _ (matrixMulAut A)

/-- The fundamental group of the torus bundle of `A` is `ℤ² ⋊ ℤ` with the generator acting by
`A`. In `torusBundle A` the lift of the positive loop of the circle acts on the fibre group by
`A⁻¹` (README §4.3); replacing that lift by its inverse gives the form stated here. -/
theorem nonempty_mulEquiv_fundamentalGroup_torusBundle (A : GL (Fin 2) ℤ) (x : torusBundle A) :
    Nonempty (FundamentalGroup (torusBundle A) x ≃*
      SemidirectProduct (Multiplicative (Fin 2 → ℤ)) (Multiplicative ℤ)
        (torusBundleGroupAction A)) :=
  sorry

/-- Every fibre bundle over the circle, with an arbitrary fibre `F`, is homeomorphic over the
circle to Tau Ceti's mapping torus of some self-homeomorphism of `F` (README §5.3, for the
structure group `F ≃ₜ F`). -/
theorem exists_homeomorph_mappingTorus {F : Type*} [TopologicalSpace F]
    (E : UnitAddCircle → Type*) [TopologicalSpace (Bundle.TotalSpace F E)]
    [∀ b, TopologicalSpace (E b)] [FiberBundle F E] :
    ∃ (φ : F ≃ₜ F) (h : Bundle.TotalSpace F E ≃ₜ TauCeti.MappingTorus φ),
      ∀ x, TauCeti.MappingTorus.proj φ (h x) = x.proj :=
  sorry

/-- Every fibre bundle over the circle with fibre the torus is homeomorphic, over the circle, to
the torus bundle of some matrix (README §4.4, from §§4.1 and 5.3). -/
theorem exists_homeomorph_torusBundle (E : UnitAddCircle → Type*)
    [TopologicalSpace (Bundle.TotalSpace Torus E)] [∀ b, TopologicalSpace (E b)]
    [FiberBundle Torus E] :
    ∃ (A : GL (Fin 2) ℤ) (h : Bundle.TotalSpace Torus E ≃ₜ torusBundle A),
      ∀ x, TauCeti.MappingTorus.proj A.torusHomeomorph (h x) = x.proj :=
  sorry

/-- Torus bundles over the circle are homeomorphic exactly when their matrices are conjugate in
`GL₂(ℤ)` up to inversion (README §4.4). -/
theorem nonempty_homeomorph_torusBundle_iff (A B : GL (Fin 2) ℤ) :
    Nonempty (torusBundle A ≃ₜ torusBundle B) ↔ IsConj A B ∨ IsConj A B⁻¹ :=
  sorry

/-- Every fibre bundle over `[0, 1]`, with an arbitrary fibre `F`, is trivial: its total space is
homeomorphic to `[0, 1] × F` over `[0, 1]` (README §5.1). -/
theorem exists_homeomorph_prod_unitInterval {F : Type*} [TopologicalSpace F]
    (E : unitInterval → Type*) [TopologicalSpace (Bundle.TotalSpace F E)]
    [∀ b, TopologicalSpace (E b)] [FiberBundle F E] :
    ∃ h : Bundle.TotalSpace F E ≃ₜ unitInterval × F, ∀ x, (h x).1 = x.proj :=
  sorry

/-- For a fibre bundle with path-connected fibre over a base whose second homotopy group vanishes,
`1 → π₁(E_{b₀}) → π₁(E) → π₁(B) → 1` is exact (README §5.4, from the fibration homotopy sequence of
AlgebraicTopology §5.5). -/
theorem fundamentalGroup_fiberBundle_exact {B F : Type*} [TopologicalSpace B] [TopologicalSpace F]
    [PathConnectedSpace F] (E : B → Type*) [TopologicalSpace (Bundle.TotalSpace F E)]
    [∀ b, TopologicalSpace (E b)] [FiberBundle F E] (b₀ : B) (x₀ : E b₀)
    [Subsingleton (HomotopyGroup.Pi 2 B b₀)] :
    let i : C(E b₀, Bundle.TotalSpace F E) :=
      ⟨Bundle.TotalSpace.mk b₀, (FiberBundle.totalSpaceMk_isInducing F E b₀).continuous⟩
    let p : C(Bundle.TotalSpace F E, B) := ⟨Bundle.TotalSpace.proj, FiberBundle.continuous_proj F E⟩
    Function.Injective (FundamentalGroup.map i x₀) ∧
      (FundamentalGroup.map i x₀).range = (FundamentalGroup.map p (i x₀)).ker ∧
      Function.Surjective (FundamentalGroup.map p (i x₀)) :=
  sorry

/-- The endomorphism of the free group `F_n` induced by the counterclockwise half twist `H_i`
exchanging the marked points `i` and `i + 1` of the disc, in the marking of README §2.2 (base
point on the boundary below the marked points, counterclockwise meridians, words read as paths
from left to right): `x_i ↦ x_{i+1}`, `x_{i+1} ↦ x_{i+1} x_i x_{i+1}⁻¹`, other generators fixed. -/
def halfTwistHom {n : ℕ} (i : Fin (n - 1)) : FreeGroup (Fin n) →* FreeGroup (Fin n) :=
  FreeGroup.lift fun j =>
    if j.val = i.val then FreeGroup.of ⟨i.val + 1, by omega⟩
    else if j.val = i.val + 1 then
      FreeGroup.of j * FreeGroup.of ⟨i.val, by omega⟩ * (FreeGroup.of j)⁻¹
    else FreeGroup.of j

/-- The half-twist endomorphisms are automorphisms satisfying the braid relations, so they define
a homomorphism from the braid group (README §2.2). -/
theorem exists_braidGroup_hom_halfTwistHom (n : ℕ) :
    ∃ ψ : TauCeti.BraidGroup n →* MulAut (FreeGroup (Fin n)),
      ∀ i, (ψ (TauCeti.BraidGroup.sigma i) : FreeGroup (Fin n) →* FreeGroup (Fin n)) =
        halfTwistHom i :=
  sorry

/-- The half-twist representation is faithful, and its image consists of the automorphisms fixing
the boundary word `x_{n−1} ⋯ x_0` and sending every generator to a conjugate of a generator
(README §2.3). This is GeometricTopology §4.2.8's theorem (Artin.F) transported along
`h_i = ι ∘ A_i⁻¹ ∘ ι` and the mirror automorphism of README §2.2: it is stated as the calibration
of the half-twist convention against GeometricTopology's, not as Artin's theorem
`B_n ≅ Mod(D_n)`, which needs a mapping class group of the marked disc. -/
theorem halfTwistRep_injective_and_range (n : ℕ)
    (ψ : TauCeti.BraidGroup n →* MulAut (FreeGroup (Fin n)))
    (hψ : ∀ i, (ψ (TauCeti.BraidGroup.sigma i) : FreeGroup (Fin n) →* FreeGroup (Fin n)) =
      halfTwistHom i) :
    Function.Injective ψ ∧
      ∀ φ : MulAut (FreeGroup (Fin n)), φ ∈ ψ.range ↔
        (φ ((List.finRange n).reverse.map FreeGroup.of).prod =
            ((List.finRange n).reverse.map FreeGroup.of).prod ∧
          ∃ π : Equiv.Perm (Fin n), ∀ j, IsConj (φ (FreeGroup.of j)) (FreeGroup.of (π j))) :=
  sorry

end TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres
