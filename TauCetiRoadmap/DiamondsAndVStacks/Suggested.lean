import Mathlib
import TauCeti.Topology.Spectral.ProConstructible
import TauCeti.Topology.Spectral.WLocal
import TauCeti.RingTheory.Huber.Basic
import TauCeti.RingTheory.Huber.Pair
import TauCeti.AlgebraicGeometry.AdicSpace.Spa.Basic

/-!
# Diamonds and v-stacks: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`: Hochster's theorem and spectral
submersions (D0); split-cover cohomology (D1); the Berkovich spectrum as the maximal Hausdorff
quotient of `Spa` and components of compact-group quotients (D5); and seminormal rings,
subintegral maps and the existence of seminormalizations (D6.9).

The following headline theorems are not statable at the pins and are README targets only.
[ECD] Theorem 1.5, `Y_ét ≃ Y^◇_ét` for an analytic adic space over `ℤ_p`, lacks diamonds, small
v-stacks and `Spd`. Affinoidness of totally disconnected perfectoid spaces (D1.3, [ECD] Lemma 7.5)
lacks perfectoid spaces. Automatic flatness and faithful flatness of `R⁺/ϖ → S⁺/ϖ` (D1.6, [ECD]
Proposition 7.23) lacks the perfectoid Tate predicate. The v-topology, the singleton v-cover
criterion, the v-sheaf property and subcanonicity of `O` and the v-sheaf property of `T̲`
(D2.2, D2.7, D3.10, [ECD] Theorem 8.7) lack perfectoid spaces. The degree-zero comparison and the
affinoid v-acyclicity of `O` on the `κ`-small v-site (D2.7, D2.8, [ECD] Theorem 1.2 and
Proposition 8.8) lack perfectoid spaces and `κ`-smallness. The almost acyclicity of `O⁺` in [ECD]
Theorem 1.2 lacks the integral structure sheaf and the almost category over a perfectoid base. Full
faithfulness of diamondification on seminormal rigid spaces (D6.9) lacks rigid spaces, their
seminormalization and the diamond functor. The ring-level seminormalization functor `A ↦ A^sn`
with its unit lacks a construction at the pins; its existence and universal property are stated
below without a chosen carrier.
-/
noncomputable section

namespace TauCetiRoadmap.DiamondsAndVStacks

open CategoryTheory Topology TauCeti TauCeti.Huber TauCeti.ValuationSpectrum

universe u

/-! ## Layer D0: spectral, categorical and size foundations -/

/-- **Hochster's theorem**: a topological space is spectral exactly when it is homeomorphic to the
prime spectrum of a commutative ring (ECD Theorem 2.2 (i)⇔(ii), p. 10). -/
theorem spectralSpace_iff_nonempty_homeomorph_primeSpectrum (X : Type u) [TopologicalSpace X] :
    SpectralSpace X ↔ ∃ (A : Type u) (_ : CommRing A), Nonempty (X ≃ₜ PrimeSpectrum A) := sorry

/-- A spectral submersion is a surjective spectral map which detects openness of subsets
whose preimages are quasicompact open (Arc Definition 2.14; README D0.11). -/
def IsSpectralSubmersion {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Function.Surjective f ∧ IsSpectralMap f ∧
    ∀ U : Set Y, IsOpen (f ⁻¹' U) → IsCompact (f ⁻¹' U) → IsOpen U

/-- For spectral spaces it suffices to test descent of quasicompact openness on constructible
subsets (Arc Remark 2.15; README D0.11). -/
theorem IsSpectralSubmersion.iff_constructible {X Y : Type u} [TopologicalSpace X]
    [SpectralSpace X] [TopologicalSpace Y] [SpectralSpace Y] (f : X → Y) :
    IsSpectralSubmersion f ↔ Function.Surjective f ∧ IsSpectralMap f ∧
      ∀ U : Set Y, @IsClopen Y (constructibleTopology Y) U →
        IsOpen (f ⁻¹' U) → IsCompact (f ⁻¹' U) → IsOpen U := sorry

/-- Spectral submersions between spectral spaces compose (Arc Definition 2.14; README D0.11). -/
theorem IsSpectralSubmersion.comp {X Y Z : Type u} [TopologicalSpace X] [SpectralSpace X]
    [TopologicalSpace Y] [SpectralSpace Y] [TopologicalSpace Z] [SpectralSpace Z]
    {f : X → Y} {g : Y → Z} (hg : IsSpectralSubmersion g) (hf : IsSpectralSubmersion f) :
    IsSpectralSubmersion (g ∘ f) := sorry

/-- A small cofiltered limit of spectral submersions, with spectral transition maps, is a
spectral submersion (Arc Lemma 2.17, topological argument; README D0.12). -/
theorem isSpectralSubmersion_limMap {I : Type u} [SmallCategory I] [IsCofiltered I]
    (F G : I ⥤ TopCat.{u}) (η : F ⟶ G)
    [∀ i, SpectralSpace (F.obj i)] [∀ i, SpectralSpace (G.obj i)]
    (hF : ∀ ⦃i j⦄ (f : i ⟶ j), IsSpectralMap (F.map f).hom)
    (hG : ∀ ⦃i j⦄ (f : i ⟶ j), IsSpectralMap (G.map f).hom)
    (hη : ∀ i, IsSpectralSubmersion (η.app i).hom) :
    IsSpectralSubmersion (Limits.limMap η).hom := sorry

/-! ## Layer D1: disconnected perfectoid spaces -/

/-- For a spectral space, split open covers, unique closed points in components, surjectivity
of global sections on epimorphisms, and vanishing of positive abelian sheaf cohomology are
equivalent (ECD Lemma 7.2, with the set-valued epimorphism criterion; README D1.2). -/
theorem splitCoverCharacterisation (X : TopCat.{u}) [SpectralSpace X]
    [HasSheafify (Opens.grothendieckTopology X) AddCommGrpCat.{u}]
    [HasExt.{u} (Sheaf (Opens.grothendieckTopology X) AddCommGrpCat.{u})] :
    List.TFAE [
      OpenCoversSplit X,
      ∀ x : X, ∃! y : X, y ∈ connectedComponent x ∧ IsClosed {y},
      ∀ (F G : Sheaf (Opens.grothendieckTopology X) (Type u)) (f : F ⟶ G),
        Epi f → Function.Surjective (f.hom.app (Opposite.op ⊤)),
      ∀ (F G : Sheaf (Opens.grothendieckTopology X) AddCommGrpCat.{u}) (f : F ⟶ G),
        Epi f → Function.Surjective (f.hom.app (Opposite.op ⊤)),
      ∀ (F : Sheaf (Opens.grothendieckTopology X) AddCommGrpCat.{u}) (n : ℕ),
        Subsingleton (Sheaf.H.{u} F (n + 1)),
      ∀ F : Sheaf (Opens.grothendieckTopology X) AddCommGrpCat.{u},
        Subsingleton (Sheaf.H.{u} F 1)] := sorry

/-! ## Layer D5: spatial geometry and Hausdorff reduction -/

/-- The normalised *Berkovich spectrum* of a topological ring `R` at `ϖ`: continuous
nonarchimedean multiplicative seminorms `α` with `α ϖ = 1/2`, with the topology of pointwise
convergence (ECD Definition 13.7, p. 79; for a Tate ring continuity is boundedness). -/
def BerkovichSpectrum (R : Type u) [CommRing R] [TopologicalSpace R] (ϖ : R) : Type u :=
  {α : MulRingSeminorm R // Continuous α ∧ IsNonarchimedean (α : R → ℝ) ∧ α ϖ = 1 / 2}

instance (R : Type u) [CommRing R] [TopologicalSpace R] (ϖ : R) :
    TopologicalSpace (BerkovichSpectrum R ϖ) :=
  TopologicalSpace.induced (fun α : BerkovichSpectrum R ϖ ↦ (α.1 : R → ℝ)) inferInstance

/-- **The Berkovich spectrum is the maximal Hausdorff quotient of `Spa`** (ECD Proposition 13.9,
p. 79). For a complete Hausdorff Tate ring `R` with a ring of integral elements `R⁺` and a
pseudouniformiser `ϖ`, the maximal Hausdorff quotient of `Spa(R, R⁺)` is the normalised Berkovich
spectrum, which is compact Hausdorff. -/
theorem nonempty_t2Quotient_spa_homeomorph {R : Type u} [CommRing R] [UniformSpace R]
    [IsUniformAddGroup R] [IsTopologicalRing R] [IsTateRing R] [CompleteSpace R] [T2Space R]
    (P : Pair R) {ϖ : R} (hϖ : IsPseudoUniformizer ϖ) :
    CompactSpace (BerkovichSpectrum R ϖ) ∧ T2Space (BerkovichSpectrum R ϖ) ∧
      Nonempty (T2Quotient (spa P.plus) ≃ₜ BerkovichSpectrum R ϖ) := sorry

/-- **Components of a quotient by a compact group** (GLX Lemma 3.2, corrected; the spectral case of
README §D5.16). For a compact group acting continuously on a spectral space, two points have the
same component in the orbit space iff one lies in the component of a translate of the other. -/
theorem connectedComponents_mk_quotient_eq_iff {G X : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [TopologicalSpace X] [SpectralSpace X]
    [MulAction G X] [ContinuousSMul G X] (x y : X) :
    ConnectedComponents.mk (Quotient.mk (MulAction.orbitRel G X) x) =
        ConnectedComponents.mk (Quotient.mk (MulAction.orbitRel G X) y) ↔
      ∃ g : G, ConnectedComponents.mk (g • x) = ConnectedComponents.mk y := sorry

/-! ## Layer D6: affine inputs for seminormal rigid geometry -/

/-- Seminormality is reducedness together with unique square–cube lifting: `x² = y³`
has a unique root `z` with `x = z³` and `y = z²` (Stacks 0EUL, 0EUQ). -/
def IsSeminormalRing (A : Type u) [CommRing A] : Prop :=
  IsReduced A ∧ ∀ x y : A, x ^ 2 = y ^ 3 → ∃! z : A, x = z ^ 3 ∧ y = z ^ 2

/-- A subintegral map is integral, bijective on prime spectra, and an isomorphism on
all induced residue fields (KL16 Lemma 1.4.5, p. 20; Stacks 0CND). -/
def IsSubintegral {R S : Type u} [CommRing R] [CommRing S] (f : R →+* S) : Prop :=
  f.IsIntegral ∧ Function.Bijective (PrimeSpectrum.comap f) ∧
    ∀ q : PrimeSpectrum S,
      Function.Bijective (Ideal.ResidueField.map (q.asIdeal.comap f) q.asIdeal f rfl)

/-- Maps into a seminormal ring extend uniquely across a subintegral map
(Stacks 0CND, 0EUR; KL16 Definition 1.4.1 and Lemma 1.4.5). -/
theorem subintegral_lift {R S T : Type u} [CommRing R] [CommRing S] [CommRing T]
    (f : R →+* S) (hf : IsSubintegral f) (hT : IsSeminormalRing T) (g : R →+* T) :
    ∃! l : S →+* T, l.comp f = g := sorry

/-- A subintegral map from a seminormal ring to a reduced ring is bijective
(Stacks 0H3G). -/
theorem subintegral_bijective_of_seminormal {R S : Type u} [CommRing R] [CommRing S]
    [IsReduced S] (f : R →+* S) (hf : IsSubintegral f) (hR : IsSeminormalRing R) :
    Function.Bijective f := sorry

/-- Every commutative ring admits a subintegral map to a seminormal ring
(Stacks 0EUR(3)–(4)); the codomain has the same universe as the source. -/
theorem exists_seminormalization (A : Type u) [CommRing A] :
    ∃ B : CommRingCat.{u}, ∃ f : A →+* B, IsSeminormalRing B ∧ IsSubintegral f := sorry

end TauCetiRoadmap.DiamondsAndVStacks
