module

public import Mathlib.AlgebraicGeometry.Morphisms.Separated
public import Mathlib.AlgebraicGeometry.Morphisms.Smooth
public import Mathlib.CategoryTheory.Monoidal.Cartesian.Grp
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.RingTheory.PowerSeries.Basic

/-!
# Crystals and syntomic windows, part VII: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states, against the pinned Mathlib and Tau Ceti, the headline theorems of the README that are
statable there, each with `sorry`, with the few definitions their statements need. A group over
`Spec O` is a commutative group object of Mathlib's `Over (Spec O)`; its points over an `O`-algebra
`R` are the morphisms from `Spec R` over `Spec O`, a group under the group law of the object.

Stated here:

* Lang's theorem on congruence levels (README 2.8 (a)), `level_lang`: for a finite field `K` with
  `p ^ e` elements, an algebraically closed field `k` containing `K`, a smooth separated commutative
  group scheme `G` of finite type over `K[[u]]` and `d ≥ 1` a multiple of `e`, the map
  `x ↦ x · G(φ ^ d)(x)⁻¹` sends the points of `G` over `k[[u]]` trivial modulo `u ^ j` onto
  themselves for every `j ≥ 1`.

Not statable at the pins:

* the deep tails (README 3.7 (e)) and their form for every admissible slack (README 3.9): they speak
  of Selmer conditions at the two ends of the punctured line, the lift torsor modulo `p ^ n` of a
  package of a model, the tail hypothesis, packages of models of universal vector extensions, and
  models over the weak completion of `ℤ[T, T⁻¹]`, none of which Mathlib or Tau Ceti has;
* Lang's theorem on disks (README 2.3 (e)): the disks are images of congruence cells of the Néron
  model of a family over the torus window, cut out through a tangent basis and a grid; families over
  a window, tangent bases and grids are absent;
* cells and levels (README 2.2 (f)): grids and cells are built on the tangent module of a smooth
  group over a separated base scheme at an arbitrary ring-valued point, with its module structure and
  its semilinear transports along ring maps, and on the matching relation through the pair ring, whose
  direction is tested after every ring map killing the parameter. Tau Ceti's tangent space of a
  functor on `R`-algebras (`TauCeti.FunctorOfPoints.tangentSpace`) is a module, with semilinear base
  change (`TauCeti.FunctorOfPoints.tangentSpace.baseChangeSemilinearMap`), when the functor is
  infinitesimally linear, which the pinned Tau Ceti proves for corepresentable functors only
  (`TauCeti.FunctorOfPoints.isInfinitesimallyLinear_yoneda`): the module structure is there for
  affine groups over a ring, not for the points of a group over a separated base scheme that need not
  be affine, such as a Néron model.
-/

@[expose] public section

open CategoryTheory AlgebraicGeometry
open scoped MonObj

universe u

namespace TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII

noncomputable section

/-- For an `O`-algebra `R`, the scheme `Spec R` over `Spec O`: the points over `R` of a scheme `G`
over `Spec O` are the morphisms from `pointOver O R` to `G` in `Over (Spec O)`. -/
abbrev pointOver (O R : Type u) [CommRing O] [CommRing R] [Algebra O R] : Over (Spec (.of O)) :=
  Over.mk (Spec.map (CommRingCat.ofHom (algebraMap O R)))

/-- The transport `G(f)` of points along an `O`-algebra map `f : R → R′`, `x ↦ x ∘ Spec f`. -/
def transport {O R R' : Type u} [CommRing O] [CommRing R] [CommRing R'] [Algebra O R]
    [Algebra O R'] (f : R →ₐ[O] R') {G : Over (Spec (.of O))} (x : pointOver O R ⟶ G) :
    pointOver O R' ⟶ G :=
  Over.homMk (U := pointOver O R') (V := pointOver O R) (Spec.map (CommRingCat.ofHom f.toRingHom))
    (by
      change Spec.map _ ≫ Spec.map _ = Spec.map _
      rw [← Spec.map_comp, ← CommRingCat.ofHom_comp]
      congr 2
      ext r
      simp) ≫ x

/-- The congruence level of a group `G` over `Spec O` at an ideal `I` of an `O`-algebra `R`: the
points of `G` over `R` whose transport to `R ⧸ I` is the unit. -/
def congruenceLevel {O R : Type u} [CommRing O] [CommRing R] [Algebra O R]
    (G : Over (Spec (.of O))) [GrpObj G] (I : Ideal R) : Set (pointOver O R ⟶ G) :=
  {x | transport (Ideal.Quotient.mkₐ O I) x = 1}

/-! ## Layer 2: Complete filtrations, congruence cells, disks and Frobenius -/

/-- **2.8 (a), Lang's theorem on congruence levels.** Let `K` be a finite field with `p ^ e`
elements, `k` an algebraically closed field containing `K`, `G` a smooth separated commutative
group scheme of finite type over `O = K[[u]]`, `d ≥ 1` a multiple of `e`, and `τ` the `O`-algebra
endomorphism of `k[[u]]` acting on coefficients as the inverse of `x ↦ x ^ (p ^ d)`, that is, as
`φ ^ d` for `φ` the inverse of the Frobenius of `k`. Then for every `j ≥ 1` the map
`x ↦ x · G(τ)(x)⁻¹` sends the points of `G` over `k[[u]]` that are trivial modulo `u ^ j` onto
themselves. The route: the successive quotients of the congruence filtration are `Lie(G) ⊗ k`
with `G(τ)` acting as `1 ⊗ φ ^ d` (NeronModelsAndSemistableAbelianVarieties §2.11), on which the
map is onto by Lang's theorem for the additive group, and the filtration is complete. -/
theorem level_lang (p : ℕ) [Fact p.Prime] (K k : Type u) [Field K] [Finite K] [CharP K p]
    [Field k] [IsAlgClosed k] [Algebra K k] (e d : ℕ) (hq : Nat.card K = p ^ e)
    (hd : 0 < d) (hed : e ∣ d) (τ : PowerSeries k →ₐ[PowerSeries K] PowerSeries k)
    (hτ : ∀ f n, PowerSeries.coeff n (τ f) ^ (p ^ d) = PowerSeries.coeff n f)
    (G : Over (Spec (.of (PowerSeries K)))) [GrpObj G] [IsCommMonObj G] [Smooth G.hom]
    [IsSeparated G.hom] [QuasiCompact G.hom] (j : ℕ) (hj : 1 ≤ j) :
    ∀ y ∈ congruenceLevel G (Ideal.span {(PowerSeries.X : PowerSeries k) ^ j}),
      ∃ x ∈ congruenceLevel G (Ideal.span {(PowerSeries.X : PowerSeries k) ^ j}),
        x / transport τ x = y := by
  sorry

end

end TauCetiRoadmap.CrystalsAndSyntomicWindowsPartVII
