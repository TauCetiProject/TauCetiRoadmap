module

public import TauCeti.Geometry.Contact.StableHamiltonian
public import TauCeti.Geometry.Manifold.DifferentialForm.MappingTorus
public import TauCeti.Geometry.Symplectic.Manifold.TwoForm

/-!
# Embedded contact homology and periodic Floer homology, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`.

The headline theorem stated here is README 1.1, *mapping tori are stable Hamiltonian*: for a
diffeomorphism `φ` of a Hausdorff, locally compact smooth manifold `M` of any dimension, possibly
with boundary, preserving a symplectic form `σ`, the time form `dt` and the fibre form `σ_v` of the
smooth mapping torus `Y_φ` form a stable Hamiltonian structure, and every orbit of the suspension
flow is an integral curve of its characteristic vector field. It needs no definition beyond the
pinned ones.

Three headline theorems of the README are not statable at the pins.

* README 3.3, the ECH index: for orbit sets `α, β` of class `Γ` of a stable Hamiltonian structure
  on a closed oriented three-manifold, whose orbits, with their iterates up to the multiplicities,
  are nondegenerate, and `Z ∈ H₂(Y, α, β)`, the index
  `I(Z) = c_τ(Z) + Q_τ(Z) + μ_τ(α) - μ_τ(β)` does not depend on the trivializations `τ`, is
  additive, changes by `⟨c₁(ξ) + 2 PD(Γ), Z - Z'⟩` and has parity `ε(α) ε(β)` on admissible orbit
  sets. The pins have relative singular homology of pairs, from which `H₂(Y, α, β)` can be cut out,
  and the Conley–Zehnder index of a path of symplectic maps, but not the other two terms: the
  relative first Chern number of the plane field `ξ` over a surface whose boundary lies on the
  orbits, relative to trivializations of `ξ` along them (Tau Ceti's
  `TauCeti.cylinderClutchingNumber` is that of a cylinder in a complex vector bundle with frames at
  both ends), and braids in a
  tubular neighbourhood of an orbit with their writhe and linking numbers read in a trivialization,
  on which the relative intersection pairing `Q_τ` is built (Tau Ceti's writhe,
  `TauCeti.OrientedPDCode.writhe`, is that of a planar diagram).
* README 3.3, the ellipsoid: on `∂E(a, b)` with `a / b` irrational, the ECH index of
  `γ₁^m₁ γ₂^m₂` relative to `∅` is
  `2((m₁ + 1)(m₂ + 1) - 1 + Σ_{k ≤ m₁} ⌊k a / b⌋ + Σ_{k ≤ m₂} ⌊k b / a⌋)` and is a bijection onto
  the even natural numbers. It computes the ECH index and needs the same carriers; without them it
  is arithmetic in `m₁, m₂, a, b` and names none of the roadmap's objects.
* README 5.3, monotonicity: on the mapping torus of a `d`-nondegenerate symplectomorphism of a
  closed connected surface `Σ`, if `[ω_φ]` is a real multiple of `c₁(V) + 2 PD(Γ)`, relative
  classes with the same ends and equal ECH index have equal `ω_φ`-area. This needs the ECH index.
  Its first step, the fibre value `⟨c₁(V) + 2 PD(Γ), [Σ]⟩ = χ(Σ) + 2d`, has its Euler-class half in
  Tau Ceti (`TauCeti.SmoothMappingTorus.evalFundamentalClass_mk_eulerClass_verticalOrientation`).
  The Poincaré dual `PD(Γ)` has a carrier, the inverse of
  `TauCeti.HomologicalOrientation.poincareDualEquiv`, but the pins give the two summands in
  different presentations, and writing their sum is an encoding, not a statement on the pinned
  carriers. The Euler class lies in cohomology with chain coefficients and values `ULift ℤ`, and
  `poincareDualEquiv` in cohomology with chain coefficients and values `𝟙_ (ModuleCat ℤ)`; the
  pins pass between them only by composing `TopCat.singularCohomologyValueIso` along
  `TauCeti.uliftIntIso` with `TopCat.integralCohomologyEquiv`. `poincareDualEquiv` also needs a
  homological orientation of the mapping torus, and
  `TauCeti.Manifold.Orientation.toHomologicalOrientation` asks for charts on the model vector
  space, while the pins chart the mapping torus on `ModelProd ℝ H`. The README (5.3) carries the
  statement.
-/

@[expose] public section

open scoped Manifold ContDiff

namespace TauCetiRoadmap.EmbeddedContactHomologyDictionary

open TauCeti TauCeti.SmoothMappingTorus

/-! ## Layer 1: Stable Hamiltonian structures, orbits and relative classes -/

/-- **Mapping tori are stable Hamiltonian** (README 1.1; Hut09, Example 2.3; CGHS, Example 3.2).
Let `φ` be a diffeomorphism of a Hausdorff, locally compact smooth manifold `M`, of any dimension
and possibly with boundary, preserving a symplectic form `σ`. On the mapping torus
`Y_φ = (ℝ × M) / ((t, x) ∼ (t + 1, φ⁻¹ x))`, the time form `dt` and the fibre form `σ_v` form a
stable Hamiltonian structure, and every orbit `s ↦ [t + s, x]` of the suspension flow is an
integral curve of its characteristic vector field: the characteristic flow of `(dt, σ_v)` is the
suspension flow. -/
theorem isStableHamiltonian_timeForm_fiberForm
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {H : Type*} [TopologicalSpace H]
    {I : ModelWithCorners ℝ E H} {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [IsManifold I ∞ M] [T2Space M] [LocallyCompactSpace M]
    (φ : M ≃ₘ⟮I, I⟯ M) {σ : SmoothTwoForm I M} (hσ : SmoothForm.mpullback φ φ.contMDiff σ = σ)
    (hsymp : σ.IsSymplectic) :
    (timeForm φ).IsStableHamiltonian (fiberForm φ σ hσ) ∧
      ∀ y : SmoothMappingTorus φ,
        IsMIntegralCurve (fun s : ℝ ↦ flow φ s y)
          ((timeForm φ).characteristicVectorField (fiberForm φ σ hσ)) := by
  sorry

end TauCetiRoadmap.EmbeddedContactHomologyDictionary
