import Mathlib
import TauCeti.Geometry.Manifold.LocallyFlat.Annulus.Basic
import TauCeti.KnotTheory.Slice.Freedman
import TauCeti.Geometry.Manifold.Orientation.Basic
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.FiniteCWType
import TauCeti.AlgebraicTopology.Cohomology.Cup.Pairing

/-!
# Four-dimensional manifolds, intersection forms and elliptic examples: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the
pinned Mathlib and Tau Ceti, those headline statements of the roadmap that are
statable there: the two end theorems of Layer 3 on their pinned carriers, namely
the dimension-four annulus theorem `TauCeti.AnnulusConjecture 3` and Freedman's
theorem `TauCeti.FreedmanSliceTheorem` that a knot whose knot group has perfect
commutator subgroup, equivalently with Alexander polynomial one, is topologically
slice; the §3.10 recognition of homotopy four-spheres (a closed simply connected
topological four-manifold with Euler characteristic two has the integral homology of S⁴, is
homotopy equivalent to it and is homeomorphic to it) and the four-dimensional topological
Poincaré conjecture; the smoothness of the explicit projective models (the
elliptic quartic K3 surface and the Enriques K3 cover) on their punctured affine
cones, and the absence of fixed points of the Enriques involution on its
projective common zero set; realization of every finite group presentation
by a closed connected oriented smooth manifold in every dimension at least
four; the existence of a smooth manifold homeomorphic
but not diffeomorphic to Euclidean four-space; and the §8.4 definition of an exotic
four-sphere with the two equivalences relating its existence to the failure of Mathlib's
smooth four-dimensional Poincaré statement `ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere`;
and Donaldson's theorem that a definite intersection form of a closed oriented smooth
four-manifold is diagonal, for arbitrary fundamental group (§5.4), on Tau Ceti's cup pairing
`TauCeti.HomologicalOrientation.cupPairing`. The simply connected theorem of §5.3 is the case of
a simply connected manifold of that statement and has no separate declaration.

Not statable at the pins, and therefore not stated here:
* Freedman's classification of closed simply connected topological four-manifolds
  and the homotopy classification by intersection forms: the missing inputs are
  the manifold intersection pairing and the
  Kirby–Siebenmann invariant. The singular cup product alone does not supply
  the intersection lattice or the Kirby–Siebenmann construction; the
  homological fundamental class itself is supplied at the pin.
* Rokhlin's theorem `16 ∣ σ(M)` for closed smooth Spin four-manifolds: there is no
  Spin structure on a manifold and no signature of a manifold.
* The degree-two Pontryagin square `H²(−;ℤ/2) → H⁴(−;ℤ/4)`: it is a construction
  on cochains (cup-one products) that the pinned libraries lack, so it is a README
  target rather than a declaration here.
* The diffeomorphism `E(2) ≅ K3`, the elliptic-surface classification and the
  Enriques quotient geometry: the projective zero sets are statable, but their
  induced smooth atlases, elliptic fibrations and fiber sums are not supplied.
* All-base ASD compactification and obstruction gluing: the Sobolev connection
  quotient, deformation complex and Uhlenbeck compactification are missing.
* Spinᶜ existence and the four-dimensional bundle classifications: the frame
  lifts, determinant bundles and characteristic-class Postnikov maps are missing.
* The disk-embedding theorem with geometric duals, controlled disk embedding,
  controlled five-dimensional product theorem and dimension-four normal surgery:
  the framed generic-immersion, grope, control and normal-map carriers are missing.
* Nonrecognition of a fixed connected sum of copies of S² × S²: the finite
  manifold-triangulation input type, its realization and the connected-sum
  comparison are missing.
The detailed Casson-handle realization of the exotic four-space requires
additional carriers; the existence headline itself needs only native manifolds.
-/

namespace TauCetiRoadmap.FourManifolds

open scoped Manifold ContDiff

noncomputable section

/-! ## Layer 3: Topological surgery, realization and classification -/

/-- The four-dimensional annulus theorem (Quinn): two locally flat three-spheres in
`ℝ⁴`, the second inside the open region bounded by the first, cobound a closed region
that is the image of an embedding of `S³ × [0, 1]` with the two spheres as its ends.
This is the pinned statement `TauCeti.AnnulusConjecture 3`; the README proves it in
§3.6 from the controlled five-dimensional product theorem (Freedman–Quinn, §7.8). -/
theorem annulusTheorem_four : TauCeti.AnnulusConjecture 3 := by
  sorry

/-- Freedman's theorem: a smooth knot in the unit three-sphere whose knot group has perfect
commutator subgroup, equivalently whose Alexander polynomial is one, bounds a locally flat
disc in the closed unit four-ball. This is the pinned statement
`TauCeti.FreedmanSliceTheorem`; the README proves it in §3.6 by the normal filling of the
zero surgery, `ℤ[ℤ]`-homology surgery and the marked contractible ball theorem
(Freedman–Quinn, Theorem 11.7B). -/
theorem freedmanSliceTheorem : TauCeti.FreedmanSliceTheorem := by
  sorry

/-! ## Layer 7: Elliptic surfaces, K3 and boundary Spin data -/

/-- A smooth quartic seed containing the two specified disjoint coordinate lines. -/
def ellipticQuarticSeedPolynomial : MvPolynomial (Fin 4) ℂ :=
  MvPolynomial.X 0 ^ 3 * MvPolynomial.X 2 +
  MvPolynomial.X 2 ^ 3 * MvPolynomial.X 1 +
  MvPolynomial.X 1 ^ 3 * MvPolynomial.X 3 +
  MvPolynomial.X 3 ^ 3 * MvPolynomial.X 0

/-- Evaluation of the elliptic quartic seed on the affine cone `ℂ⁴`. -/
def ellipticQuarticSeedMap (v : Fin 4 → ℂ) : ℂ :=
  MvPolynomial.eval v ellipticQuarticSeedPolynomial

/-- The cyclic derivative equations exclude every nonzero cone critical point.
The README perturbs this seed within the two-line coefficient subspace to obtain
distinct ordinary nodes in the residual-cubic pencil. -/
theorem ellipticQuarticSeedMap_fderiv_surjective
    (v : Fin 4 → ℂ) (hv : v ≠ 0) :
    Function.Surjective (fderiv ℂ ellipticQuarticSeedMap v) := by
  sorry

/-- Three diagonal quadrics have Vandermonde coefficients tᵢ^j, tᵢ=i+1. -/
def enriquesQuadric (j : Fin 3) : MvPolynomial (Fin 6) ℂ :=
  ∑ i : Fin 6, ((i.val + 1 : ℂ) ^ j.val) • MvPolynomial.X i ^ 2

/-- The linear sign change negates precisely the first three coordinates. -/
def enriquesInvolutionLinear : (Fin 6 → ℂ) ≃ₗ[ℂ] (Fin 6 → ℂ) where
  toFun v i := if i.val < 3 then -v i else v i
  invFun v i := if i.val < 3 then -v i else v i
  left_inv := by intro v; funext i; dsimp; split_ifs <;> simp
  right_inv := by intro v; funext i; dsimp; split_ifs <;> simp
  map_add' := by intro v w; funext i; dsimp; split_ifs <;> simp_all [add_comm]
  map_smul' := by intro z v; funext i; dsimp; split_ifs <;> simp_all

/-- Its projective action uses the native functor on injective semilinear maps. -/
def enriquesProjectiveInvolution :
    Projectivization ℂ (Fin 6 → ℂ) → Projectivization ℂ (Fin 6 → ℂ) :=
  Projectivization.map enriquesInvolutionLinear.toLinearMap enriquesInvolutionLinear.injective

/-- Vandermonde minors certify smoothness on the punctured affine cone. -/
theorem enriquesQuadricJacobian_surjective (v : Fin 6 → ℂ) (hv : v ≠ 0)
    (hz : ∀ j : Fin 3, MvPolynomial.eval v (enriquesQuadric j) = 0) :
    Function.Surjective
      (fderiv ℂ (fun w : Fin 6 → ℂ => fun j : Fin 3 =>
        MvPolynomial.eval w (enriquesQuadric j)) v) := by
  sorry

/-- The common zero set of the three Enriques quadrics in native complex projective space.
Each equation vanishes on every vector of the represented line. -/
def enriquesZeroSet : Set (Projectivization ℂ (Fin 6 → ℂ)) :=
  {p | ∀ v ∈ p.submodule, ∀ j : Fin 3,
    MvPolynomial.eval v (enriquesQuadric j) = 0}

/-- The projective sign change has no fixed point on the Enriques K3 cover. -/
theorem enriquesProjectiveInvolution_no_fixed_point
    (p : Projectivization ℂ (Fin 6 → ℂ)) (hp : p ∈ enriquesZeroSet) :
    enriquesProjectiveInvolution p ≠ p := by
  sorry

/-! ## Layer 3, §3.10: homotopy four-spheres and the topological Poincaré conjecture -/

section HomotopyFourSphere

universe u

open CategoryTheory CategoryTheory.Limits

/-- A closed simply connected topological four-manifold has finite CW type: by §2.1 it is
homotopy equivalent to the mapping cone of a map from `S³` to a finite wedge of two-spheres. -/
theorem finiteCWType_of_simplyConnected (M : Type u) [TopologicalSpace M] [T2Space M]
    [CompactSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [SimplyConnectedSpace M] :
    TauCeti.FiniteCWType M := by
  sorry

/-- **Homology of a simply connected four-manifold with Euler characteristic two.** A closed
simply connected topological four-manifold `M` with `χ(M) = 2` has the integral homology of
`S⁴`: `Hₖ(M; ℤ) = 0` for `k ∉ {0, 4}` and `H₄(M; ℤ) ≅ ℤ`. Here `H₁ = 0` by Hurewicz,
`H₃ ≅ H¹ = 0` by Poincaré duality and the universal coefficient theorem, `H₂` is free by the
same two theorems, and its rank is `χ(M) − 2 = 0`. The instance `TauCeti.FiniteCWType M`, which
`TauCeti.eulerChar` needs, is `finiteCWType_of_simplyConnected`. -/
theorem homologySphere_of_simplyConnected_of_eulerChar_eq_two (M : Type u)
    [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [SimplyConnectedSpace M]
    [TauCeti.FiniteCWType M] (hχ : TauCeti.eulerChar M = 2) :
    (∀ k : ℕ, k ≠ 0 → k ≠ 4 →
      IsZero (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} ℤ) k).obj
        (ModuleCat.of ℤ (ULift.{u} ℤ))).obj (TopCat.of M))) ∧
    Nonempty ((((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{u} ℤ) 4).obj
        (ModuleCat.of ℤ (ULift.{u} ℤ))).obj (TopCat.of M)) ≅ ModuleCat.of ℤ (ULift.{u} ℤ)) := by
  sorry

/-- **Homotopy four-sphere recognition.** A closed simply connected topological four-manifold
with Euler characteristic two is homotopy equivalent to `S⁴`, by the preceding homology
computation and AlgebraicTopology 8.7's `nonempty_homotopyEquiv_sphere_of_homologySphere`. -/
theorem nonempty_homotopyEquiv_sphere_four_of_eulerChar_eq_two (M : Type u)
    [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [SimplyConnectedSpace M]
    [TauCeti.FiniteCWType M] (hχ : TauCeti.eulerChar M = 2) :
    Nonempty (ContinuousMap.HomotopyEquiv M
      (Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1)) := by
  sorry

/-- **The four-dimensional topological Poincaré conjecture** (Freedman; Freedman–Quinn,
Corollary 7.1B, which is Corollary 7.2.1 in the 2013 reformat): a Hausdorff topological
four-manifold homotopy equivalent to `S⁴` is homeomorphic to it. This is the case `n = 4` of
the `proof_wanted` `ContinuousMap.HomotopyEquiv.nonempty_homeomorph_sphere` of Mathlib's
`Wanted/Geometry/Manifold/PoincareConjecture.lean`. Compactness is a consequence: a connected
noncompact four-manifold has `H₄ = 0`. -/
theorem nonempty_homeomorph_sphere_four (M : Type u) [TopologicalSpace M] [T2Space M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M]
    (e : ContinuousMap.HomotopyEquiv M
      (Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1)) :
    Nonempty (M ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1) := by
  sorry

/-- A closed simply connected topological four-manifold with Euler characteristic two is
homeomorphic to `S⁴`. -/
theorem nonempty_homeomorph_sphere_four_of_eulerChar_eq_two (M : Type u)
    [TopologicalSpace M] [T2Space M] [CompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [SimplyConnectedSpace M]
    [TauCeti.FiniteCWType M] (hχ : TauCeti.eulerChar M = 2) :
    Nonempty (M ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1) := by
  sorry

end HomotopyFourSphere

/-! ## Layer 8: Presentation realization, nonrecognition, exotic four-space and exotic four-spheres -/

/-- Every finite presentation is realized by the fundamental group of a closed,
connected, oriented smooth manifold in each dimension at least four
(Gompf–Stipsicz, Theorem 1.2.33). The equivalence retains the presentation marking. -/
theorem presentation_realization (n : ℕ) (hn : 4 ≤ n) (g r : ℕ)
    (rels : Fin r → FreeGroup (Fin g)) :
    ∃ (M : Type) (_ : TopologicalSpace M)
      (_ : ChartedSpace (EuclideanSpace ℝ (Fin n)) M),
      IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ∞ M ∧
      CompactSpace M ∧ T2Space M ∧ SecondCountableTopology M ∧ ConnectedSpace M ∧
      Nonempty (TauCeti.Manifold.Orientation 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) M (Fin n)) ∧
      ∃ x : M, Nonempty (FundamentalGroup M x ≃* PresentedGroup (Set.range rels)) := by
  sorry

/-- A smooth four-manifold exists that is homeomorphic, but not diffeomorphic,
to standard Euclidean four-space (Gompf, Theorem 1.2). -/
theorem exoticFourSpace_exists :
    ∃ (M : Type) (_ : TopologicalSpace M)
      (_ : ChartedSpace (EuclideanSpace ℝ (Fin 4)) M),
      IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) ∞ M ∧
      Nonempty (M ≃ₜ EuclideanSpace ℝ (Fin 4)) ∧
      IsEmpty (Diffeomorph 𝓘(ℝ, EuclideanSpace ℝ (Fin 4))
        𝓘(ℝ, EuclideanSpace ℝ (Fin 4)) M
        (EuclideanSpace ℝ (Fin 4)) ∞) := by
  sorry


/-! ## Layer 8, §8.4: exotic four-spheres and the smooth Poincaré conjecture -/

section ExoticFourSphere

/-- A smooth four-manifold `M` is an **exotic four-sphere** if it is homeomorphic, but not
diffeomorphic, to the unit sphere `S⁴ ⊆ ℝ⁵` with its standard smooth structure. -/
@[nolint unusedArguments]
def IsExoticFourSphere (M : Type*) [TopologicalSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M] : Prop :=
  Nonempty (M ≃ₜ Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1) ∧
    IsEmpty (M ≃ₘ⟮𝓡 4, 𝓡 4⟯ Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1)

/-- **The smooth four-dimensional Poincaré conjecture fails exactly when an exotic four-sphere
exists.** The smooth conjecture is Mathlib's
`ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere` in dimension four, for every Hausdorff
type. One direction uses only that a homeomorphism is a homotopy equivalence; the other uses
`nonempty_homeomorph_sphere_four`. -/
theorem exists_isExoticFourSphere_iff_not_nonemptyDiffeomorphSphere :
    (∃ (M : Type) (_ : TopologicalSpace M) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 4)) M)
      (_ : IsManifold (𝓡 4) ∞ M), IsExoticFourSphere M) ↔
    ¬ ∀ (M : Type) [TopologicalSpace M] [T2Space M],
      ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere M 4 := by
  sorry

/-- **Smooth recognition form.** An exotic four-sphere exists exactly when some closed simply
connected smooth four-manifold with Euler characteristic two is not diffeomorphic to `S⁴`. -/
theorem exists_isExoticFourSphere_iff_exists_eulerChar_eq_two :
    (∃ (M : Type) (_ : TopologicalSpace M) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 4)) M)
      (_ : IsManifold (𝓡 4) ∞ M), IsExoticFourSphere M) ↔
    ∃ (M : Type) (_ : TopologicalSpace M) (_ : ChartedSpace (EuclideanSpace ℝ (Fin 4)) M)
      (_ : IsManifold (𝓡 4) ∞ M) (_ : T2Space M) (_ : CompactSpace M)
      (_ : SimplyConnectedSpace M) (_ : TauCeti.FiniteCWType M),
      TauCeti.eulerChar M = 2 ∧
        IsEmpty (M ≃ₘ⟮𝓡 4, 𝓡 4⟯ Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1) := by
  sorry

end ExoticFourSphere

end

/-! ## Layer 5: the definite-form theorem for arbitrary fundamental group -/

section DefiniteForm

open Module

variable (M : Type) [TopologicalSpace M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
  [ChartedSpace (EuclideanSpace ℝ (Fin 4)) M] [IsManifold (𝓡 4) ∞ M]

/-- The intersection form of a closed oriented four-manifold on `H²(M; ℤ)`,
`(x, y) ↦ ⟨x ⌣ y, [M]⟩`, for the fundamental class of the homological orientation `o`. Torsion
classes lie in its radical. -/
noncomputable abbrev intersectionForm
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4) :
    LinearMap.BilinForm ℤ ((TopCat.of M).integralCohomology 2) :=
  o.cupPairing (finrank_euclideanSpace_fin (𝕜 := ℝ) (n := 4)) (ContinuousMap.id M) 2 rfl

/-- **The definite-form theorem for arbitrary fundamental group** (README §5.4). Let `M` be a
closed connected oriented smooth four-manifold, with no hypothesis on `π₁(M)`, and let `ε = ±1`.
If `ε` times the intersection form is positive semidefinite on `H²(M; ℤ)`, which by Poincaré
duality says that the form is definite of sign `ε` on `H²(M; ℤ)` modulo torsion, then the form
is diagonal: there is a surjective homomorphism `e : H²(M; ℤ) → ℤⁿ`, with `n = b₂(M)` the rank
of `H²(M; ℤ)`, such that `x·y = ε Σᵢ e(x)ᵢ e(y)ᵢ`. The kernel of `e` is then the torsion subgroup,
and `e` induces an isometry of `H²(M; ℤ)` modulo torsion with `ε` times the standard lattice. -/
theorem exists_surjective_intersectionForm_eq_sum
    (o : TauCeti.HomologicalOrientation M (EuclideanSpace ℝ (Fin 4)) 4)
    (ε : ℤ) (hε : ε = 1 ∨ ε = -1) (hdef : ∀ x, 0 ≤ ε * intersectionForm M o x x) :
    ∃ e : (TopCat.of M).integralCohomology 2 →ₗ[ℤ]
        (Fin (finrank ℤ ((TopCat.of M).integralCohomology 2)) → ℤ),
      Function.Surjective e ∧
        ∀ x y, intersectionForm M o x y = ε * ∑ i, e x i * e y i := by
  sorry

end DefiniteForm

end TauCetiRoadmap.FourManifolds
