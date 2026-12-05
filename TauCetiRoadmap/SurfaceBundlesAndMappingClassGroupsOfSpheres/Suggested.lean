import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Topology.Instances.AddCircle.Defs
import TauCeti.GroupTheory.SpecificGroups.Braid.Basic
import TauCeti.Topology.MappingTorus.Basic
import TauCeti.Topology.Homotopy.Isotopy.Basic

/-!
# Surface bundles and mapping class groups of spheres: target signatures

**This file is not the roadmap.** The roadmap is `README.md`, which carries every target, its
conventions, routes and Checks. This file states some of the roadmap's headline theorems against
the pinned Mathlib and Tau Ceti, each with `sorry`, as suggested forms. It is not an exhaustive
checklist, and the names are suggestions: an implementation may choose other names and packaging
when it states the same things.

Stated here:

* the linear torus homeomorphism `linearTorusMap A` of `A ∈ GL₂(ℤ)` (README §4.1), the theorem
  that every self-homeomorphism of the torus is isotopic to the linear map with the same matrix
  (`exists_isotopic_linearTorusMap`, README §4.1), and the uniqueness of that matrix;
* the torus bundle `torusBundle A`, Tau Ceti's topological mapping torus of `linearTorusMap A`, its
  fundamental group `ℤ² ⋊_A ℤ` (`torusBundleFundamentalGroup`, README §4.3), and its
  classification up to homeomorphism by conjugacy of `A` or `A⁻¹` in `GL₂(ℤ)`
  (`nonempty_homeomorph_torusBundle_iff`, README §4.4);
* the Artin automorphism of the free group attached to the half twist in the convention of README
  §2.2 (`halfTwistAut`).

The mapping class groups of marked discs and spheres (README Layers 1 to 3) and the monodromy of
surface bundles (README Layers 5 and 6) need the mapping class groups of surfaces with boundary and
marked points of MordellLawrenceVenkatesh Layer LV.5 and GeometricTopology §1.7.2, which have no
Lean carrier at the pins; the theorems about them are stated in the README only.
-/

namespace TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres

open Matrix

/-- The torus `ℝ²/ℤ²`, as the product of two copies of `ℝ/ℤ`. -/
abbrev Torus : Type := UnitAddCircle × UnitAddCircle

/-- The linear self-homeomorphism of `ℝ²/ℤ²` induced by `A ∈ GL₂(ℤ)` acting on column vectors:
`(x, y) ↦ (a x + b y, c x + d y)` for `A = [[a, b], [c, d]]` (README §4.1). -/
def linearTorusMap (A : GL (Fin 2) ℤ) : Torus ≃ₜ Torus where
  toFun p := ((A : Matrix (Fin 2) (Fin 2) ℤ) 0 0 • p.1 + (A : Matrix (Fin 2) (Fin 2) ℤ) 0 1 • p.2,
    (A : Matrix (Fin 2) (Fin 2) ℤ) 1 0 • p.1 + (A : Matrix (Fin 2) (Fin 2) ℤ) 1 1 • p.2)
  invFun p := ((A⁻¹ : GL (Fin 2) ℤ) 0 0 • p.1 + (A⁻¹ : GL (Fin 2) ℤ) 0 1 • p.2,
    (A⁻¹ : GL (Fin 2) ℤ) 1 0 • p.1 + (A⁻¹ : GL (Fin 2) ℤ) 1 1 • p.2)
  left_inv := sorry
  right_inv := sorry
  continuous_toFun := sorry
  continuous_invFun := sorry

/-- Every self-homeomorphism of the torus is isotopic to the linear map with the same action on
`H₁`, and the matrix is unique (README §4.1, from GeometricTopology §1.7.2 and §11.2.1). -/
theorem existsUnique_isotopic_linearTorusMap (f : Torus ≃ₜ Torus) :
    ∃! A : GL (Fin 2) ℤ, TauCeti.Isotopic (f : C(Torus, Torus)) (linearTorusMap A : C(Torus, Torus)) :=
  sorry

/-- The torus bundle over the circle with monodromy matrix `A`, as Tau Ceti's mapping torus
(which identifies `(φ x, t + 1)` with `(x, t)`) of `linearTorusMap A`. In the transport convention
of README *Conventions* its monodromy along the positive loop is `A⁻¹`, and it is
homeomorphic to the README's `M_{A⁻¹} = TauCeti.SmoothMappingTorus L_{A⁻¹}`. -/
abbrev torusBundle (A : GL (Fin 2) ℤ) : Type := TauCeti.MappingTorus (linearTorusMap A)

/-- The action of `GL₂(ℤ)` on `ℤ²`, written multiplicatively. -/
noncomputable def matrixMulAut (A : GL (Fin 2) ℤ) : MulAut (Multiplicative (Fin 2 → ℤ)) :=
  AddEquiv.toMultiplicative (LinearMap.GeneralLinearGroup.toLinearEquiv
    (Matrix.GeneralLinearGroup.toLin A)).toAddEquiv

/-- The semidirect product `ℤ² ⋊ ℤ` in which the generator of `ℤ` acts by `A`. -/
noncomputable def torusBundleGroupAction (A : GL (Fin 2) ℤ) :
    Multiplicative ℤ →* MulAut (Multiplicative (Fin 2 → ℤ)) :=
  zpowersHom _ (matrixMulAut A)

/-- The fundamental group of the torus bundle with monodromy `A` is `ℤ² ⋊ ℤ` with the generator
acting by `A`. In `torusBundle A` the lift of the positive loop of the circle acts on the fibre
group by `A⁻¹` (README §4.3); replacing that lift by its inverse gives the form stated here. -/
theorem torusBundleFundamentalGroup (A : GL (Fin 2) ℤ) (x : torusBundle A) :
    Nonempty (FundamentalGroup (torusBundle A) x ≃*
      SemidirectProduct (Multiplicative (Fin 2 → ℤ)) (Multiplicative ℤ)
        (torusBundleGroupAction A)) :=
  sorry

/-- Torus bundles over the circle are homeomorphic exactly when their monodromy matrices are
conjugate in `GL₂(ℤ)` up to inversion (README §4.4). -/
theorem nonempty_homeomorph_torusBundle_iff (A B : GL (Fin 2) ℤ) :
    Nonempty (torusBundle A ≃ₜ torusBundle B) ↔ IsConj A B ∨ IsConj A B⁻¹ :=
  sorry

/-- The automorphism of the free group `F_n` induced by the counterclockwise half twist `H_i`
exchanging the marked points `i` and `i + 1` of the disc, in the marking of README §2.2 (base point
on the boundary below the marked points, counterclockwise meridians, words read as paths from left
to right): `x_i ↦ x_{i+1}`, `x_{i+1} ↦ x_{i+1} x_i x_{i+1}⁻¹`, other generators fixed. -/
def halfTwistAut {n : ℕ} (i : Fin (n - 1)) : FreeGroup (Fin n) ≃* FreeGroup (Fin n) :=
  sorry

/-- The half-twist automorphisms satisfy the braid relations, so they define a homomorphism from
the braid group (README §2.2). -/
theorem exists_braidGroup_hom_halfTwistAut (n : ℕ) :
    ∃ ψ : TauCeti.BraidGroup n →* MulAut (FreeGroup (Fin n)),
      ∀ i, ψ (TauCeti.BraidGroup.sigma i) = halfTwistAut i :=
  sorry

/-- The half-twist representation is faithful (README §2.3, from GeometricTopology §4.2.8). -/
theorem halfTwistHom_injective (n : ℕ) (ψ : TauCeti.BraidGroup n →* MulAut (FreeGroup (Fin n)))
    (hψ : ∀ i, ψ (TauCeti.BraidGroup.sigma i) = halfTwistAut i) : Function.Injective ψ :=
  sorry

end TauCetiRoadmap.SurfaceBundlesAndMappingClassGroupsOfSpheres
