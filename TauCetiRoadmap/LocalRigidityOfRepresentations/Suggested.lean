module

public import Mathlib
public import TauCeti.Algebra.AlgebraicGroup.Tangent.Adjoint
public import TauCeti.Geometry.Lie.Adjoint.Derivation
public import TauCeti.Topology.Algebra.PointTopology.Basic
public import TauCeti.Topology.Algebra.Group.Cocompact

/-!
# Local rigidity of representations: target signatures

The roadmap is `README.md`, which is definitive; this file is not the roadmap. Its signatures are
suggested forms, not an exhaustive checklist: it states the roadmap's headline theorems against the
pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions they need, each
with a real body on a carrier that exists at the pins.

Carriers. An affine group scheme over a commutative ring `k` is Tau Ceti's: a commutative Hopf
`k`-algebra `A`; its points with values in `B` are the convolution group
`WithConv (A →ₐ[k] B)`; its Lie algebra is the module of counit derivations
`Derivation k A (Bialgebra.CounitAlgebra k A k)`, on which the points act by Tau Ceti's
`Derivation.adRepresentation`. A real Lie group is Mathlib's `LieGroup 𝓘(ℝ, E) ∞ G` with Mathlib's
Lie algebra `LeftInvariantDerivation`, on which `G` acts by Tau Ceti's `TauCeti.Lie.Ad`. Group
cohomology is Mathlib's `groupCohomology`, with `cocycles₁`, `coboundaries₁` and `H1`.

Headline theorems stated here:
* the dual-number lifts of a homomorphism `ρ : Γ → G(k)` are the `1`-cocycles of `Γ` in the Lie
  algebra twisted by `Ad ∘ ρ`, conjugation by the tangent kernel moving a cocycle by a coboundary
  (§1.2, §1.3);
* Weil's lemma on the image of a map into a common level set (§2.1), in the chart form;
* Weil's local rigidity theorem for real Lie groups (§2.3);
* local rigidity for the points of a smooth affine group over a complete nontrivially normed field
  of characteristic zero (§3.3);
* the rationality of representations with open orbit into the real or complex points of an affine
  algebraic group over a number field (§3.4);
* Weil's vanishing theorem `H¹(Γ, 𝔤) = 0` for uniform lattices in semisimple Lie groups without
  compact or three-dimensional factors, and for irreducible uniform lattices when `𝔤` is not
  `𝔰𝔩₂(ℝ)` (§4.6), and the resulting local rigidity of the inclusion (§4.7).

Headline theorems of the README that are not statable at the pins, and what each lacks:
* the scheme forms of §1.4 and Layer 3 (`Hom(Γ, G)` smooth at `ρ`, the orbit morphism open at `ρ`,
  the converse in characteristic zero): the pins have no representation scheme `Hom(Γ, G)`, which is
  SurfaceGroupCharacterVarieties §4.1;
* the submanifold statement of §2.3: the pins have no embedded submanifolds of a product of Lie
  groups;
* Weil's vanishing theorem in its density form (§4.6, Raghunathan's Theorem 7.65): the pins attach
  no connected normal subgroup of `G` to an ideal of its Lie algebra;
* the rationality of uniform lattices (§4.7 (b)): the pins have no Lie group structure on the real
  points of an algebraic group;
* the harmonic-form steps of Layer 4 (§§4.2–4.5): the pins have no flat vector bundle over
  `Γ \ G / K` and no Laplacian on its forms.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.LocalRigidityOfRepresentations

open scoped Manifold ContDiff Topology
open groupCohomology TauCeti

/-! ## Layer 1: tangent spaces of representation functors -/

section Tangent

universe u

variable {k : Type u} [CommRing k] {A : Type u} [CommRing A] [HopfAlgebra k A]
  {Γ : Type u} [Group Γ]

/-- The adjoint representation `Ad ∘ ρ` of `Γ` on the Lie algebra of the affine group scheme
`Spec A`, for a homomorphism `ρ : Γ → G(k)`. -/
abbrev adRep (ρ : Γ →* WithConv (A →ₐ[k] Bialgebra.CounitAlgebra k A k)) :
    Representation k Γ (Derivation k A (Bialgebra.CounitAlgebra k A k)) :=
  (Derivation.adRepresentation k).comp ρ

/-- The inclusion `G(k) → G(k[ε])` of the constant points. -/
abbrev constPoints :
    WithConv (A →ₐ[k] Bialgebra.CounitAlgebra k A k) →*
      WithConv (A →ₐ[k] DualNumber (Bialgebra.CounitAlgebra k A k)) :=
  AlgHom.mapValue (TrivSqZeroExt.inlAlgHom k (Bialgebra.CounitAlgebra k A k)
    (Bialgebra.CounitAlgebra k A k))

/-- The dual-number lifts of `ρ`: homomorphisms `Γ → G(k[ε])` reducing to `ρ`. -/
def DualNumberLifts (ρ : Γ →* WithConv (A →ₐ[k] Bialgebra.CounitAlgebra k A k)) :
    Set (Γ →* WithConv (A →ₐ[k] DualNumber (Bialgebra.CounitAlgebra k A k))) :=
  {σ | (TauCeti.dualNumberReduction k A k).comp σ = ρ}

/-- **The tangent space of a representation functor** (§§1.2–1.3). The dual-number lifts of `ρ`
correspond to the `1`-cocycles of `Γ` in the Lie algebra twisted by `Ad ∘ ρ`; the constant lift
goes to `0`, and two lifts are conjugate by an element of the tangent kernel exactly when their
cocycles differ by a coboundary. -/
theorem exists_dualNumberLifts_equiv_cocycles₁
    (ρ : Γ →* WithConv (A →ₐ[k] Bialgebra.CounitAlgebra k A k)) :
    ∃ e : DualNumberLifts ρ ≃ cocycles₁ (Rep.of (adRep ρ)),
      (∀ h : (constPoints (k := k) (A := A)).comp ρ ∈ DualNumberLifts ρ, e ⟨_, h⟩ = 0) ∧
      ∀ σ τ : DualNumberLifts ρ,
        (∃ t ∈ TauCeti.tangentKer k A k,
            τ.1 = (MulAut.conj t).toMonoidHom.comp σ.1) ↔
          ((e σ : Γ → Derivation k A (Bialgebra.CounitAlgebra k A k)) - e τ) ∈
            coboundaries₁ (Rep.of (adRep ρ)) := by
  sorry

end Tangent

/-! ## Layer 2: Weil's lemma and local rigidity for real Lie groups -/

section WeilLemma

variable {𝕜 : Type*} [RCLike 𝕜]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E] [FiniteDimensional 𝕜 E]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] [FiniteDimensional 𝕜 F]
  {ι : Type*} {W : ι → Type*} [∀ i, NormedAddCommGroup (W i)] [∀ i, NormedSpace 𝕜 (W i)]

/-- **Weil's lemma** (§2.1), chart form. Let `f : E → F` be `C¹` near `a`, and `Fᵢ : F → Wᵢ`
`C¹` near `f a` with `Fᵢ ∘ f` constant equal to `cᵢ`. If the common kernel of the differentials
`dFᵢ(f a)` is the image of `df(a)`, then `f` maps every neighbourhood of `a` onto a neighbourhood of
`f a` in the common level set `⋂ᵢ Fᵢ⁻¹(cᵢ)`. -/
theorem weil_lemma (f : E → F) (Φ : ∀ i, F → W i) (c : ∀ i, W i) (a : E)
    (hf : ContDiffAt 𝕜 1 f a) (hΦ : ∀ i, ContDiffAt 𝕜 1 (Φ i) (f a))
    (hcomp : ∀ i x, Φ i (f x) = c i)
    (hLM : (⨅ i, LinearMap.ker (fderiv 𝕜 (Φ i) (f a) : F →ₗ[𝕜] W i)) = LinearMap.range (fderiv 𝕜 f a : E →ₗ[𝕜] F)) :
    ∀ U ∈ 𝓝 a, ∃ V ∈ 𝓝 (f a), {y ∈ V | ∀ i, Φ i y = c i} ⊆ f '' U := by
  sorry

end WeilLemma

/-- The topology of pointwise convergence on `Hom(Γ, G)`, induced from the product topology on
`Γ → G`; it is SurfaceGroupCharacterVarieties §4.2's `pointwiseTopology`. -/
@[instance_reducible]
def homTopology (Γ G : Type*) [Group Γ] [Group G] [TopologicalSpace G] :
    TopologicalSpace (Γ →* G) :=
  TopologicalSpace.induced (fun ρ : Γ →* G ↦ (ρ : Γ → G)) inferInstance

/-- A homomorphism is **locally rigid** if, for every neighbourhood `U` of `1`, the conjugates
`g ρ g⁻¹` with `g ∈ U` fill a neighbourhood of `ρ` in `Hom(Γ, G)` (§2.2). It implies Raghunathan's
Definition 6.5, that the conjugation orbit of `ρ` is open, and is equivalent to it when `G` is
locally compact, Hausdorff and σ-compact, for instance a Lie group with countably many connected
components (§2.2). -/
def IsLocallyRigid {Γ G : Type*} [Group Γ] [Group G] [TopologicalSpace G] (ρ : Γ →* G) : Prop :=
  ∀ U ∈ 𝓝 (1 : G), ∀ᶠ σ in @nhds _ (homTopology Γ G) ρ,
    ∃ g ∈ U, σ = (MulAut.conj g).toMonoidHom.comp ρ

section LieGroup

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  {Γ : Type} [Group Γ]

/-- The adjoint representation `Ad ∘ ρ` of `Γ` on the Lie algebra of a real Lie group. -/
def lieAdRep (ρ : Γ →* G) : Representation ℝ Γ (LeftInvariantDerivation I G) where
  toFun γ := (TauCeti.Lie.Ad (I := I) (ρ γ)).toLinearEquiv.toLinearMap
  map_one' := by ext; simp
  map_mul' _ _ := by ext; simp

/-- **Weil's local rigidity theorem** (§2.3). For a finitely generated group `Γ`, a real Lie group
`G` and `ρ : Γ → G` with `H¹(Γ, 𝔤_{Ad ∘ ρ}) = 0`, `ρ` is locally rigid. -/
theorem isLocallyRigid_of_subsingleton_H1 [Group.FG Γ] (ρ : Γ →* G)
    (h : Subsingleton (H1 (Rep.of (lieAdRep (I := I) ρ)))) : IsLocallyRigid ρ := by
  sorry

end LieGroup

/-! ## Layer 3: the algebraic form -/

section CompleteField

universe u

open TauCeti.PointTopology in
/-- **Local rigidity over a complete field** (§3.3). Let `k` be a complete nontrivially normed
field of characteristic zero, `A` the coordinate Hopf algebra of a smooth affine algebraic group
`G` over `k`, and `ρ : Γ → G(k)` with `Γ` finitely generated and `H¹(Γ, Lie(G)_{Ad ∘ ρ}) = 0`.
Then `ρ` is locally rigid for the point topology of `G(k)`. -/
theorem isLocallyRigid_points_of_subsingleton_H1
    {k : Type u} [NontriviallyNormedField k] [CompleteSpace k] [CharZero k]
    {A : Type u} [CommRing A] [HopfAlgebra k A] [Algebra.FiniteType k A] [Algebra.Smooth k A]
    {Γ : Type u} [Group Γ] [Group.FG Γ] (ρ : Γ →* WithConv (A →ₐ[k] k))
    (h : Subsingleton (H1 (Rep.of (adRep
      ((AlgHom.mapValue (Bialgebra.CounitAlgebra.algEquivSelf k A k).symm.toAlgHom).comp ρ))))) :
    IsLocallyRigid ρ := by
  sorry

open TauCeti.PointTopology in
/-- **Rationality of representations with open orbit** (§3.4; Raghunathan, Proposition 6.6). Let
`k` be a number field, `K` the field `ℝ` or `ℂ` with `k ⊆ K`, `A` the coordinate Hopf algebra of
an affine algebraic group `G` over `k`, `Γ` finitely generated, and `ρ : Γ → G(K)` whose
conjugation orbit is open in `Hom(Γ, G(K))` for the point topology of `G(K)`. Then there are a
number field `L` with `k ⊆ L ⊆ K` and `g ∈ G(K)` such that every `g ρ(γ) g⁻¹` is an `L`-point:
all its coordinates lie in `L`. -/
theorem exists_numberField_conj_of_isOpen_orbit
    {k K A Γ : Type*} [Field k] [NumberField k] [RCLike K] [Algebra k K]
    [CommRing A] [HopfAlgebra k A] [Algebra.FiniteType k A] [Group Γ] [Group.FG Γ]
    (ρ : Γ →* WithConv (A →ₐ[k] K))
    (hopen : @IsOpen _ (homTopology Γ (WithConv (A →ₐ[k] K)))
      (Set.range fun g : WithConv (A →ₐ[k] K) ↦ (MulAut.conj g).toMonoidHom.comp ρ)) :
    ∃ L : IntermediateField k K, FiniteDimensional k L ∧
      ∃ g : WithConv (A →ₐ[k] K), ∀ γ a, ((MulAut.conj g) (ρ γ)).ofConv a ∈ L := by
  sorry

end CompleteField

/-! ## Layer 4: uniform lattices -/

section Lattice

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {G : Type} [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G]
  [FiniteDimensional ℝ (LeftInvariantDerivation I G)]

/-- The semisimple Lie algebra `𝔤` has no compact simple ideal and no three-dimensional simple
ideal: every simple ideal has dimension other than three and an element of positive Killing
square. -/
def NoCompactOrThreeDimFactors (𝔤 : Type*) [LieRing 𝔤] [LieAlgebra ℝ 𝔤] [Module.Finite ℝ 𝔤] :
    Prop :=
  ∀ J : LieIdeal ℝ 𝔤, IsAtom J →
    Module.finrank ℝ J ≠ 3 ∧ ∃ x ∈ J, 0 < killingForm ℝ 𝔤 x x

/-- **Weil's vanishing theorem** (§4.6; Raghunathan, Theorem 7.63). Let `G` be a connected real Lie
group with semisimple Lie algebra having no compact and no three-dimensional simple ideals, and `Γ`
a discrete subgroup with `G ⧸ Γ` compact. Then `H¹(Γ, 𝔤_{Ad}) = 0`. -/
theorem subsingleton_H1_ad_of_compactSpace_quotient [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (LeftInvariantDerivation I G)]
    (hfac : NoCompactOrThreeDimFactors (LeftInvariantDerivation I G))
    (Γ : Subgroup G) [DiscreteTopology Γ] [CompactSpace (G ⧸ Γ)] :
    Subsingleton (H1 (Rep.of (lieAdRep (I := I) Γ.subtype))) := by
  sorry

/-- **Weil's vanishing theorem for irreducible lattices** (§4.6; Raghunathan, Corollary 7.66). Let
`G` be a connected real Lie group whose semisimple Lie algebra has no compact simple ideal and is
not isomorphic to `𝔰𝔩₂(ℝ)`, and `Γ` a discrete subgroup with `G ⧸ Γ` compact that is irreducible:
its image is dense in `G ⧸ N` for every closed connected normal subgroup `N` other than `1` and
`G`. Then `H¹(Γ, 𝔤_{Ad}) = 0`. -/
theorem subsingleton_H1_ad_of_irreducible [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (LeftInvariantDerivation I G)]
    (hnc : ∀ J : LieIdeal ℝ (LeftInvariantDerivation I G), IsAtom J →
      ∃ x ∈ J, 0 < killingForm ℝ (LeftInvariantDerivation I G) x x)
    (hsl : IsEmpty (LeftInvariantDerivation I G ≃ₗ⁅ℝ⁆ LieAlgebra.SpecialLinear.sl (Fin 2) ℝ))
    (Γ : Subgroup G) [DiscreteTopology Γ] [CompactSpace (G ⧸ Γ)]
    (hirr : ∀ N : Subgroup G, N.Normal → IsClosed (N : Set G) → IsConnected (N : Set G) →
      N ≠ ⊥ → N ≠ ⊤ → Dense (Set.range fun γ : Γ ↦ (QuotientGroup.mk (γ : G) : G ⧸ N))) :
    Subsingleton (H1 (Rep.of (lieAdRep (I := I) Γ.subtype))) := by
  sorry

/-- **Local rigidity of uniform lattices** (§4.7; Weil). Under the hypotheses of
`subsingleton_H1_ad_of_compactSpace_quotient`, the inclusion `Γ → G` is locally rigid. -/
theorem isLocallyRigid_subtype_of_compactSpace_quotient [ConnectedSpace G]
    [LieAlgebra.IsSemisimple ℝ (LeftInvariantDerivation I G)]
    (hfac : NoCompactOrThreeDimFactors (LeftInvariantDerivation I G))
    (Γ : Subgroup G) [DiscreteTopology Γ] [CompactSpace (G ⧸ Γ)] :
    IsLocallyRigid Γ.subtype := by
  sorry

end Lattice

end TauCetiRoadmap.LocalRigidityOfRepresentations
