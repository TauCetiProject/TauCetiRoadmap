module

public import Mathlib
public import TauCeti.Algebra.AlgebraicGroup.Fppf.Quotient.Homogeneous.Scheme.Map
public import TauCeti.Algebra.AlgebraicGroup.GeneralLinear.Pinning.Basic
public import TauCeti.Algebra.AlgebraicGroup.Pinning.Basic
public import TauCeti.Algebra.Coalgebra.Comodule.Abelian
public import TauCeti.Algebra.Coalgebra.Comodule.Dual
public import TauCeti.Algebra.Coalgebra.Comodule.EnoughInjectives
public import TauCeti.Algebra.Coalgebra.Comodule.Induced.Adjunction
public import TauCeti.Algebra.Coalgebra.Comodule.ScalarExtension
public import TauCeti.Algebra.Coalgebra.Comodule.TensorProduct
public import TauCeti.Algebra.Homology.DerivedCategory.RightDerivedFunctor.LongExactSequence
public import TauCeti.Algebra.Homology.ModuleCat.FlatCycles
public import TauCeti.Algebra.Homology.ModuleCat.FlatQuotient
public import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.FlatBaseChange
public import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.ProjectionFormula
public import TauCeti.AlgebraicGeometry.Cohomology.HigherDirectImage.Quasicoherent
public import TauCeti.AlgebraicGeometry.Descent.QuasicoherentSheaf.Separated
public import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Invertible
public import TauCeti.AlgebraicGeometry.EffectiveCartierDivisor.Section
public import TauCeti.AlgebraicGeometry.IdealSheaf.Power
public import TauCeti.AlgebraicGeometry.LineBundle.Dual
public import TauCeti.AlgebraicGeometry.LineBundle.Power
public import TauCeti.AlgebraicGeometry.NormalCone.Pullback
public import TauCeti.AlgebraicGeometry.ProjectiveBundle.Projection
public import TauCeti.AlgebraicGeometry.VectorBundle.Determinant.Pullback
public import TauCeti.AlgebraicGeometry.VectorBundle.InternalHom.Basic
public import TauCeti.AlgebraicGeometry.VectorBundle.SymmetricPower.Basic
public import TauCeti.CategoryTheory.Abelian.RightDerived
public import TauCeti.Data.Nat.Choose.Digits
public import TauCeti.LinearAlgebra.RootSystem.Component.Basic
public import TauCeti.LinearAlgebra.RootSystem.Dominance
public import TauCeti.LinearAlgebra.RootSystem.Inversions.DominantChamber
public import TauCeti.LinearAlgebra.RootSystem.Inversions.Length
public import TauCeti.LinearAlgebra.RootSystem.Weyl.Vector
public import TauCeti.NumberTheory.ModularForms.BinaryForms
public import TauCeti.RingTheory.Flat.Extensions
public import TauCeti.RingTheory.Idempotents.Connected.Spectrum

/-!
# The Borel–Weil–Bott theorem for flag bundles: suggested targets

**This file is not the roadmap and is not exhaustive.** The definitive document is `README.md`. The
statements here suggest Lean forms for particular milestones. Discharging them finishes neither a
layer nor the roadmap. The open targets are the theorems whose proof is `sorry`. The other theorems
are proved here. Some are targets of the roadmap that are short or follow from open ones, and the
rest support the statements. The examples at the end test conventions and small values.

* Layer 0: direct images on a flat cover and along a composite, pairings, the diagonal of a relative
  curve, the connecting map of a section, complexes of flat modules, `R^i ind` for comodules over
  flat coalgebras, weights shifted by `ρ` and the binary copairing. The sheaf of differentials of
  `p` appears as the conormal sheaf of its diagonal, because
  `AlgebraicGeometry.Scheme.relativeDifferentials` has an affine base.
* Layer 1: `ℙ¹`-fibrations and fiber degree, direct images by degree, duality, the map of a kernel
  on `X ×_Y X` with its criterion and the map `θ` as a special case, the reflection, and the top
  direct images on a projective bundle.
* Layer 2: `R^i ind` against the cohomology of the quotient, and base change.
* Layer 3: the projection `G/B⁻ ⟶ G/P_α` is a `ℙ¹`-fibration.
* Layer 4: the numbers `D` and `D⁻`, the shift, Bott's theorem, minimal weights and sharpness.
* Layer 5: induction in two steps through a parabolic subgroup, and representations of `B⁻` with
  singular weights.
* Layer 7: `p`-small weights, the top cohomology, simple induced modules and the decomposition
  theorem over a local ring.

The statements about a split reductive group concern `𝒫 = G` over a connected affine base. The
group, its torus and its Borel subgroup come from `TauCeti.Pinning`. The pinning is
called `P`, so the parabolic subgroup `P` of the roadmap is called `Q` here. The root pairing is a
variable, tied to the group by `IsNegativeBorel`. Cohomology appears as `R^i ind`, which is the
cohomology of `G/B⁻` by §2.5. Weights are characters of the torus and are written additively.

An isomorphism in the form `Nonempty (_ ≅ _)` does not record naturality. The roadmap asks for it.

Not prototyped here:

* The base change of the isomorphism for one nonzero row (§0.2).
* Linearized modules (§0.6), the quotient `𝒫/H` of a torsor (§0.7), and parabolic subgroups over `ℤ`
  (§0.9).
* The connecting maps and the transpose of the pairing (§0.3), the sign of the exchange of factors
  and the base change of the connecting map of a section (§0.4), and the statement about
  `H^i(X, F)` in §0.5.
* The normalization of the trace (§1.2), duality in any rank (§1.3), the naturality and base change
  of `θ` and its comparison with `Γ^d W ⟶ Sym^d W` (§1.4), equivariance (§1.5), and the Koszul
  complex, naturality and the comparison with the trace (§1.6).
* §§2.1–2.4, the complex of §2.6, and §§2.5–2.6 for a torsor or with coefficients in a sheaf
  `𝓔(V)`. They need the functor from representations to modules on the base of a torsor, which is
  AutomorphicBundles §0.4.
* §3.1, and the line bundles `𝓛(λ)` with their fiber degrees in §3.2. They need the same functor,
  and the scheme of parabolic subgroups from SchubertGeometry §1.0.
* Bott's theorem for a torsor over a scheme (§§4.2–4.5 and 5.2), for the same reason, and the scalar
  between two reduced words (§4.4).
* The Levi torsor (§5.1), the character formula, complexes and `Ext` (§5.3), and groups that are not
  split (§5.4). The last needs the scheme of parabolic subgroups and representations of a group
  scheme over a scheme.
* Layer 6, which compares with other roadmaps.
* The canonical map `Δ ⟶ ∇`, the decomposition theorem over a general base, the equivalence and
  lifting (§7.2), and the description of all lattices (§7.3).
-/

public section

namespace TauCetiRoadmap.HomogeneousBorelWeilBott

open CategoryTheory
open scoped TensorProduct

universe u v w

attribute [local instance] RootPairing.flip_isReduced

/-! ## Layer 0: direct images (§§0.1–0.4) -/

section FlatCover

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {X Y : Scheme.{u}} (p : X ⟶ Y) (M : X.Modules) (q : ℕ)

/-- The formation of `R^q p_* M` commutes with every base change `Y' ⟶ Y` (§0.1). -/
def CommutesWithBaseChange : Prop :=
  ∀ ⦃Y' : Scheme.{u}⦄ (g : Y' ⟶ Y),
    IsIso ((higherDirectImageBaseChange (Limits.pullback.condition (f := p) (g := g)) q).app M)

variable [QuasiCompact p] [QuasiSeparated p] [M.IsQuasicoherent]
  {ι : Type v} {Y' : ι → Scheme.{u}} (c : ∀ i, Y' i ⟶ Y) [∀ i, Flat (c i)]
  (hc : Sieve.ofArrows Y' c ∈ Scheme.fpqcTopology Y)

include hc

/-- A higher direct image vanishes if and only if it vanishes on a flat cover (§0.1). -/
theorem isZero_higherDirectImage_iff_of_fpqc :
    Limits.IsZero ((p.higherDirectImage q).obj M) ↔
      ∀ i, Limits.IsZero (((Limits.pullback.snd p (c i)).higherDirectImage q).obj
        ((Scheme.Modules.pullback (Limits.pullback.fst p (c i))).obj M)) := by
  have hiso (i : ι) :=
    (IsPullback.of_hasPullback p (c i)).isIso_higherDirectImageBaseChange_app q M
  constructor
  · intro h i
    have := hiso i
    exact ((Scheme.Modules.pullback (c i)).map_isZero h).of_iso
      (asIso ((higherDirectImageBaseChange (IsPullback.of_hasPullback p (c i)).w q).app M)).symm
  · intro h
    have := Scheme.Hom.isQuasicoherent_higherDirectImage p M q
    rw [Limits.IsZero.iff_id_eq_zero]
    refine Scheme.Modules.Hom.ext_of_fpqc _ _ c hc fun i ↦ ?_
    have := hiso i
    exact ((h i).of_iso (asIso ((higherDirectImageBaseChange
      (IsPullback.of_hasPullback p (c i)).w q).app M))).eq_of_src _ _

/-- Finite local freeness of a higher direct image can be checked on a flat cover (§0.1). The
roadmap also transfers the rank, which this form does not record. -/
theorem isFiniteLocallyFree_higherDirectImage_iff_of_fpqc :
    Scheme.Modules.isFiniteLocallyFree Y ((p.higherDirectImage q).obj M) ↔
      ∀ i, Scheme.Modules.isFiniteLocallyFree (Y' i)
        (((Limits.pullback.snd p (c i)).higherDirectImage q).obj
          ((Scheme.Modules.pullback (Limits.pullback.fst p (c i))).obj M)) := by
  sorry

/-- If on every member of a flat cover the formation of `R^q p_* M` commutes with every base change,
then it does so on `Y` (§0.1). The base changes `Y'' ⟶ Y` are not assumed flat. -/
theorem commutesWithBaseChange_of_fpqc
    (h : ∀ i, CommutesWithBaseChange (Limits.pullback.snd p (c i))
      ((Scheme.Modules.pullback (Limits.pullback.fst p (c i))).obj M) q) :
    CommutesWithBaseChange p M q := by
  sorry

end FlatCover

section OneRow

variable {A B C : Type*} [Category* A] [Category* B] [Category* C]
  [Abelian A] [Abelian B] [Abelian C]
  [HasInjectiveResolutions A] [HasInjectiveResolutions B]

/-- If only one right derived functor `R^a F` is nonzero on `M`, then `R^{n+a}(G ∘ F)` is
`R^n G (R^a F)` on `M`, and the lower derived functors of the composite vanish (§0.2). The
roadmap also asks for naturality in `M`, which `Nonempty` does not record. -/
theorem rightDerived_comp_of_one_row (F : A ⥤ B) (G : B ⥤ C) [F.Additive] [G.Additive]
    [Limits.PreservesFiniteLimits F] [Limits.PreservesFiniteLimits G]
    (hF : ∀ I : A, Injective I → ∀ q, Limits.IsZero ((G.rightDerived (q + 1)).obj (F.obj I)))
    (a : ℕ) (M : A) (hM : ∀ q, q ≠ a → Limits.IsZero ((F.rightDerived q).obj M)) :
    (∀ n, Nonempty (((F ⋙ G).rightDerived (n + a)).obj M ≅
      (G.rightDerived n).obj ((F.rightDerived a).obj M))) ∧
    ∀ n < a, Limits.IsZero (((F ⋙ G).rightDerived n).obj M) := by
  sorry

end OneRow

section SchemeOneRow

open AlgebraicGeometry TauCeti.AlgebraicGeometry

/-- One nonzero row for direct images (§0.2). There is no flatness, finiteness or quasi-coherence
hypothesis, because the direct image of an injective module is flasque. -/
theorem higherDirectImage_comp_of_one_row {X Y S : Scheme.{u}} (p : X ⟶ Y) (g : Y ⟶ S)
    (M : X.Modules) (a : ℕ) (hM : ∀ q, q ≠ a → Limits.IsZero ((p.higherDirectImage q).obj M)) :
    (∀ n, Nonempty (((p ≫ g).higherDirectImage (n + a)).obj M ≅
      (g.higherDirectImage n).obj ((p.higherDirectImage a).obj M))) ∧
    ∀ n < a, Limits.IsZero (((p ≫ g).higherDirectImage n).obj M) := by
  sorry

end SchemeOneRow

section Pairing

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {X Y : Scheme.{u}} (f : X ⟶ Y)

/-- The pairing `E ⊗ R^q f_* N ⟶ R^q f_* P` of a map `E ⟶ f_* L` and a pairing `L ⊗ N ⟶ P`, for `E`
finite locally free (§0.3). For `f_* L` finite locally free take `E = f_* L`. It is built from the
projection formula. The roadmap constructs it for every module in place of `E`. -/
noncomputable def higherDirectImagePairing (E : FiniteLocallyFreeSheaf Y) {L N P : X.Modules}
    (e : E.obj ⟶ (Scheme.Modules.pushforward f).obj L) (μ : L ⊗ N ⟶ P) (q : ℕ) :
    E.obj ⊗ (f.higherDirectImage q).obj N ⟶ (f.higherDirectImage q).obj P :=
  (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.app N ≫
    (f.higherDirectImage q).map
      ((eqToHom (FiniteLocallyFreeSheaf.pullback_obj_obj f E) ≫
        ((Scheme.Modules.pullbackPushforwardAdjunction f).homEquiv _ _).symm e) ▷ N ≫ μ)

/-- Naturality of the pairing in `N ⟶ N'` and `P ⟶ P'` (§0.3). -/
theorem higherDirectImagePairing_naturality (E : FiniteLocallyFreeSheaf Y) {L N P N' P' : X.Modules}
    (e : E.obj ⟶ (Scheme.Modules.pushforward f).obj L) (μ : L ⊗ N ⟶ P) (μ' : L ⊗ N' ⟶ P')
    (α : N ⟶ N') (β : P ⟶ P') (h : μ ≫ β = L ◁ α ≫ μ') (q : ℕ) :
    higherDirectImagePairing f E e μ q ≫ (f.higherDirectImage q).map β =
      E.obj ◁ (f.higherDirectImage q).map α ≫ higherDirectImagePairing f E e μ' q := by
  have hn : E.obj ◁ (f.higherDirectImage q).map α ≫
      (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.app N' =
      (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.app N ≫
        (f.higherDirectImage q).map (((FiniteLocallyFreeSheaf.pullback f).obj E).obj ◁ α) :=
    (FiniteLocallyFreeSheaf.higherDirectImageTensorLeftIso f E q).hom.naturality α
  -- Move `α` through the projection formula, and collect each side under one direct image.
  rw [higherDirectImagePairing, higherDirectImagePairing, ← Category.assoc (E.obj ◁ _), hn]
  simp only [Category.assoc, ← Functor.map_comp]
  -- What is left is the square `h` and the exchange of the two whiskerings.
  rw [h, whisker_exchange_assoc]

end Pairing

section Diagonal

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {X Y : Scheme.{u}} (p : X ⟶ Y) [IsSeparated p] [SmoothOfRelativeDimension 1 p]

/-- The diagonal of a separated smooth relative curve is a relative effective Cartier divisor for
the second projection (§0.4). -/
theorem isRelativeEffectiveCartier_ker_diagonal :
    (Limits.pullback.diagonal p).ker.IsRelativeEffectiveCartier (Limits.pullback.snd p p) :=
  Scheme.Hom.isRelativeEffectiveCartier_ker_of_smoothOfRelativeDimension _
    (Limits.pullback.diagonal_snd p)

/-- A section `s` of `p` is the pullback of the diagonal along `x ↦ (x, s (p x))` (§0.4). -/
theorem isPullback_section_diagonal {p : X ⟶ Y} (s : Y ⟶ X) (hs : s ≫ p = 𝟙 Y) :
    IsPullback s s (Limits.pullback.lift (𝟙 X) (p ≫ s) (by simp [hs]))
      (Limits.pullback.diagonal p) := by
  refine IsPullback.of_isLimit' ⟨by apply Limits.pullback.hom_ext <;> simp [reassoc_of% hs]⟩
    (Limits.PullbackCone.IsLimit.mk _ (fun c ↦ c.fst ≫ p) (fun c ↦ ?_) (fun c ↦ ?_)
      fun c m h₁ _ ↦ by rw [← h₁, Category.assoc, hs, Category.comp_id])
  all_goals
    have h₁ : c.fst = c.snd := by
      simpa using c.condition =≫ Limits.pullback.fst p p
    have h₂ : c.fst ≫ p ≫ s = c.snd := by
      simpa using c.condition =≫ Limits.pullback.snd p p
  · rw [Category.assoc, h₂, h₁]
  · rw [Category.assoc, h₂]

/-- The conormal algebra of a section is the pullback of that of the diagonal (§0.4). In degree one
this is `s^* Ω_p ≅ s^* 𝒪(-s)`, with `Ω_p` in the form of the conormal sheaf of the diagonal. -/
theorem isIso_normalConeAlgebraPullbackHom_section (s : Y ⟶ X) [IsImmersion s]
    (hs : s ≫ p = 𝟙 Y) :
    IsIso (Scheme.Hom.normalConeAlgebraPullbackHom (isPullback_section_diagonal s hs)) := by
  sorry

/-- The residue sequence `0 ⟶ Ω_p ⟶ Ω_p(s) ⟶ s_* 𝒪_Y ⟶ 0` of a section (§0.4). The term `Ω_p(s)` is
specified by `Ω_p(s) ⊗ 𝒪(-s) ≅ Ω_p`. The roadmap fixes the maps, which this form does not. -/
theorem exists_residue_sequence (s : Y ⟶ X) (hs : s ≫ p = 𝟙 Y) :
    ∃ S : ShortComplex X.Modules, S.ShortExact ∧
      Nonempty (S.X₁ ≅ (Limits.pullback.diagonal p).conormal.obj) ∧
      Nonempty (S.X₂ ⊗ s.ker.sheaf ≅ (Limits.pullback.diagonal p).conormal.obj) ∧
      Nonempty (S.X₃ ≅ (Scheme.Modules.pushforward s).obj (𝟙_ _)) := by
  sorry

end Diagonal

section SectionConnecting

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {P Z : Scheme.{u}} {f : P ⟶ Z} (s : Z ⟶ P) [IsClosedImmersion s]

/-- For the ideal `J` of a closed immersion `s`, the composite `E ⊗ J ⟶ E ⟶ s_* s^* E` is zero
(§0.4). -/
theorem whiskerLeft_sheafιUnit_ker_comp_unit (E : P.Modules) :
    (E ◁ s.ker.sheafιUnit ≫ (ρ_ E).hom) ≫
      (Scheme.Modules.pullbackPushforwardAdjunction s).unit.app E = 0 := by
  sorry

/-- The sequence `0 ⟶ E ⊗ J ⟶ E ⟶ s_* s^* E ⟶ 0` of a closed immersion `s` with ideal `J` is exact
for every vector bundle `E` (§0.4). -/
theorem shortExact_restriction (E : P.Modules) [E.IsLocallyFree] [E.IsFiniteType] :
    (ShortComplex.mk _ _ (whiskerLeft_sheafιUnit_ker_comp_unit s E)).ShortExact := by
  sorry

variable {s} (hs : s ≫ f = 𝟙 Z)

/-- *The connecting map of a section* (§0.4). Let `s` be a section of any morphism `f` that is a
closed immersion with ideal `J`. The direct image of `0 ⟶ E ⊗ J ⟶ E ⟶ s_* s^* E ⟶ 0` along `f`
gives `s^* E ⟶ R¹f_* (E ⊗ J)`. -/
noncomputable def sectionConnecting (E : P.Modules) [E.IsLocallyFree] [E.IsFiniteType] :
    (Scheme.Modules.pullback s).obj E ⟶ (f.higherDirectImage 1).obj (E ⊗ s.ker.sheaf) :=
  (Scheme.Modules.pushforwardComp s f ≪≫ Scheme.Modules.pushforwardCongr hs ≪≫
      Scheme.Modules.pushforwardId Z).inv.app ((Scheme.Modules.pullback s).obj E) ≫
    f.higherDirectImageZeroIso.inv.app _ ≫
      (Scheme.Modules.pushforward f).rightDerivedδ (shortExact_restriction s E) 0 1

/-- The connecting map of a section is an isomorphism if `f_* E` and `R¹f_* E` vanish (§0.4). -/
theorem isIso_sectionConnecting (E : P.Modules) [E.IsLocallyFree] [E.IsFiniteType]
    (h₀ : Limits.IsZero ((f.higherDirectImage 0).obj E))
    (h₁ : Limits.IsZero ((f.higherDirectImage 1).obj E)) : IsIso (sectionConnecting hs E) := by
  have h := shortExact_restriction s E
  have : Mono ((Scheme.Modules.pushforward f).rightDerivedδ h 0 1) :=
    ((Scheme.Modules.pushforward f).rightDerived_exact₃ h 0 1 rfl).mono_g (h₀.eq_of_src _ _)
  have : Epi ((Scheme.Modules.pushforward f).rightDerivedδ h 0 1) :=
    ((Scheme.Modules.pushforward f).rightDerived_exact₁ h 0 1 rfl).epi_f (h₁.eq_of_tgt _ _)
  have : IsIso ((Scheme.Modules.pushforward f).rightDerivedδ h 0 1) := isIso_of_mono_of_epi _
  rw [sectionConnecting]
  infer_instance

/-- The connecting map of a section is natural in the vector bundle (§0.4). -/
theorem sectionConnecting_naturality {E F : P.Modules} [E.IsLocallyFree] [E.IsFiniteType]
    [F.IsLocallyFree] [F.IsFiniteType] (a : E ⟶ F) :
    (Scheme.Modules.pullback s).map a ≫ sectionConnecting hs F =
      sectionConnecting hs E ≫ (f.higherDirectImage 1).map (a ▷ s.ker.sheaf) := by
  sorry

end SectionConnecting

/-! ### Complexes of flat modules (§0.5) -/

section FlatComplexes

open Limits

variable {R : Type u} [CommRing R]

/-- In a bounded-above complex of modules, flat terms and flat homology above degree `i` make the
cycle cokernel `K_i / Z_i(K)`, that is the boundaries in degree `i + 1`, flat (§0.5). -/
theorem flat_cokernel_iCycles_of_flat_homology
    (K : CochainComplex (ModuleCat.{v} R) ℤ) (n i : ℤ) [K.IsStrictlyLE n]
    (hX : ∀ j, i < j → Module.Flat R (K.X j)) (hH : ∀ j, i < j → Module.Flat R (K.homology j)) :
    Module.Flat R (cokernel (K.iCycles i) : ModuleCat.{v} R) := by
  obtain ⟨m, hm⟩ : ∃ m : ℕ, n < i + 1 + m := ⟨(n - i).toNat, by omega⟩
  have key (h : Module.Flat R (K.cycles (i + 1))) :
      Module.Flat R (cokernel (K.iCycles i) : ModuleCat.{v} R) := by
    have := hH (i + 1) (by omega)
    exact (K.flat_cycles_iff_flat_cokernel_iCycles_of_flat_homology i (i + 1) (by simp)).1 h
  refine key ?_
  clear key
  induction m generalizing i with
  | zero =>
    have : Subsingleton (K.X (i + 1)) := ModuleCat.subsingleton_of_isZero
      (K.isZero_of_isStrictlyLE n (i + 1) (by omega))
    have : Subsingleton (K.cycles (i + 1)) :=
      ((ModuleCat.mono_iff_injective (K.iCycles (i + 1))).1 inferInstance).subsingleton
    infer_instance
  | succ m ih =>
    have := hX (i + 1) (by omega)
    have := hH (i + 1 + 1) (by omega)
    have := ih (i + 1) (fun j hj ↦ hX j (by omega)) (fun j hj ↦ hH j (by omega)) (by omega)
    have := (K.flat_cycles_iff_flat_cokernel_iCycles_of_flat_homology (i + 1) (i + 1 + 1)
      (by simp)).1 this
    exact K.flat_cycles_of_flat_X_of_flat_cokernel (i + 1)

/-- In a bounded-above complex of modules with flat terms in degrees at least `i` and flat homology
above `i`, the cycles in degree `i` are flat (§0.5). -/
theorem flat_cycles_of_flat_homology
    (K : CochainComplex (ModuleCat.{v} R) ℤ) (n i : ℤ) [K.IsStrictlyLE n]
    (hX : ∀ j, i ≤ j → Module.Flat R (K.X j)) (hH : ∀ j, i < j → Module.Flat R (K.homology j)) :
    Module.Flat R (K.cycles i) := by
  have := hX i le_rfl
  have := flat_cokernel_iCycles_of_flat_homology K n i
    (fun j hj ↦ hX j hj.le) hH
  exact K.flat_cycles_of_flat_X_of_flat_cokernel i

/-- In a bounded-above complex whose terms and homology in degrees above `i` are flat, homology in
degree `i` commutes with every base change (§0.5). -/
theorem homologyBaseChange_bijective_of_flat_homology
    (K : CochainComplex (ModuleCat.{u} R) ℤ) (n i : ℤ) [K.IsStrictlyLE n]
    (hX : ∀ j, i < j → Module.Flat R (K.X j)) (hH : ∀ j, i < j → Module.Flat R (K.homology j))
    (S : Type u) [CommRing S] [Algebra R S] :
    Function.Bijective (K.homologyBaseChange (i := i) (CochainComplex.prev ℤ i)
      (CochainComplex.next ℤ i) S) := by
  have := hX (i + 1) (by omega)
  have := hH (i + 1) (by omega)
  have := flat_cokernel_iCycles_of_flat_homology K n (i + 1)
    (fun j hj ↦ hX j (by omega)) (fun j hj ↦ hH j (by omega))
  -- `K_{i+1} / im d_i` is an extension of `K_{i+1} / Z_{i+1}` by `H^{i+1}`, and both are flat.
  have : Module.Flat R (K.X (i + 1) ⧸ LinearMap.range (K.d i (i + 1)).hom) := by
    let d := (K.d i (i + 1)).hom
    let e := (K.d (i + 1) (i + 1 + 1)).hom
    have hde : LinearMap.range d ≤ LinearMap.ker e := by
      rintro _ ⟨x, rfl⟩
      exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.d_comp_d i (i + 1) (i + 1 + 1))) x
    have hr : LinearMap.range (K.iCycles (i + 1)).hom = LinearMap.ker e := by
      refine le_antisymm ?_ fun x hx ↦
        ⟨K.moduleCatCyclesMk x (i + 1 + 1) (CochainComplex.next ℤ (i + 1)) hx, ?_⟩
      swap
      · exact K.iCycles_moduleCatCyclesMk (i + 1) x (i + 1 + 1) (CochainComplex.next ℤ (i + 1)) hx
      rintro _ ⟨x, rfl⟩
      exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (K.iCycles_d (i + 1) (i + 1 + 1))) x
    have : Module.Flat R (K.X (i + 1) ⧸ LinearMap.ker e) :=
      hr ▸ Module.Flat.of_linearEquiv
        (ModuleCat.cokernelIsoRangeQuotient (K.iCycles (i + 1))).symm.toLinearEquiv
    have := Module.Flat.of_linearEquiv (HomologicalComplex.homologyLinearEquiv K
      (i := i) (j := i + 1) (k := i + 1 + 1) (by simp) (by simp)).symm
    refine Function.Exact.flat_of_injective_of_surjective
      (f := ((LinearMap.ker e).map (LinearMap.range d).mkQ).subtype)
      (g := Submodule.factor hde) ?_ (Submodule.injective_subtype _)
      (Submodule.factor_surjective hde)
    rw [LinearMap.exact_iff, Submodule.range_subtype, Submodule.factor, Submodule.ker_mapQ,
      Submodule.comap_id]
  exact K.homologyBaseChange_bijective_of_flat_quotient _ _ S

end FlatComplexes

/-! ### Induction in all degrees (§0.8) -/

section Induction

open TauCeti

attribute [local instance] Comodule.cofree

variable {R : Type u} [CommRing R]
  {C D : Type u} [AddCommGroup C] [Module R C] [Coalgebra R C] [Module.Flat R C]
  [AddCommGroup D] [Module R D] [Coalgebra R D] [Module.Flat R D]

/-- The right derived functors `R^i ind` of cotensor induction along a map of flat coalgebras
(§0.8). -/
noncomputable abbrev derivedInduction (f : C →ₗc[R] D) (i : ℕ) :
    ComoduleCat.{u, u, u} R D ⥤ ComoduleCat.{u, u, u} R C :=
  (ComoduleCat.inducedFunctor f).rightDerived i

instance additive_cofreeFunctor : (ComoduleCat.cofreeFunctor.{u, u, u} R D).Additive :=
  (ComoduleCat.cofreeAdjunction R D).right_adjoint_additive

/-- Tensoring with a flat coalgebra is exact. -/
instance preservesHomology_cofreeFunctor :
    (ComoduleCat.cofreeFunctor.{u, u, u} R D).PreservesHomology := by
  apply Functor.preservesHomology_of_map_exact
  intro S hS
  apply (S.map (ComoduleCat.cofreeFunctor R D)).comoduleCat_exact_iff_function_exact.mpr
  exact Module.Flat.rTensor_exact D (f := S.f.hom) (g := S.g.hom)
    ((ShortComplex.ShortExact.moduleCat_exact_iff_function_exact S).mp hS)

/-- Induction of a cofree comodule is cofree, naturally in all linear maps of coefficients. -/
noncomputable def inducedCofreeIso (f : C →ₗc[R] D) :
    ComoduleCat.cofreeFunctor.{u, u, u} R D ⋙ ComoduleCat.inducedFunctor f ≅
      ComoduleCat.cofreeFunctor R C :=
  Adjunction.rightAdjointUniq
    ((ComoduleCat.inducedAdjunction f).comp (ComoduleCat.cofreeAdjunction R D))
    (ComoduleCat.cofreeAdjunction R C)

/-- Cofree comodules are acyclic for induction, over every commutative ring (§0.8). The module `M`
need not be injective. -/
theorem isZero_derivedInduction_succ_cofree (f : C →ₗc[R] D) (M : ModuleCat.{u} R) (i : ℕ) :
    Limits.IsZero ((derivedInduction f (i + 1)).obj (ComoduleCat.cofree R D M)) := by
  have : (ComoduleCat.cofreeFunctor.{u, u, u} R D).PreservesInjectiveObjects :=
    ⟨fun {X} _ ↦ Injective.injective_of_adjoint (ComoduleCat.cofreeAdjunction R D) X⟩
  exact ((ComoduleCat.cofreeFunctor.{u, u, u} R C).isZero_rightDerived_succ M i).of_iso
    ((Functor.rightDerivedCompIso (ComoduleCat.cofreeFunctor.{u, u, u} R C) (𝟭 _)
      (ComoduleCat.cofreeFunctor.{u, u, u} R D) (ComoduleCat.inducedFunctor f)
      (Functor.rightUnitor _ ≪≫ (inducedCofreeIso f).symm) (i + 1)).app M).symm

/-- *Transitivity* (§0.8). If only `R^a ind` along `g` is nonzero on `V`, then the derived functors
of induction along the composite are those along `f`, applied to `R^a ind V` and shifted by `a`. -/
theorem derivedInduction_comp_of_one_row {E : Type u} [AddCommGroup E] [Module R E] [Coalgebra R E]
    [Module.Flat R E] (f : C →ₗc[R] D) (g : D →ₗc[R] E) (a : ℕ) (V : ComoduleCat.{u, u, u} R E)
    (hV : ∀ q, q ≠ a → Limits.IsZero ((derivedInduction g q).obj V)) :
    (∀ n, Nonempty ((derivedInduction (g.comp f) (n + a)).obj V ≅
      (derivedInduction f n).obj ((derivedInduction g a).obj V))) ∧
    ∀ n < a, Limits.IsZero ((derivedInduction (g.comp f) n).obj V) := by
  sorry

/-- *Flat base change* (§0.8): `A ⊗ R^i ind V ≅ R^i ind (A ⊗ V)` for a flat `R`-algebra `A`. -/
theorem nonempty_flatBaseChange_derivedInduction_iso (f : C →ₗc[R] D) (A : Type u) [CommRing A]
    [Algebra R A] [Module.Flat R A] (V : ComoduleCat.{u, u, u} R D) (i : ℕ) :
    Nonempty ((ComoduleCat.baseChange R _ A).obj ((derivedInduction f i).obj V) ≅
      (derivedInduction (Coalgebra.TensorProduct.map (.id A A) f) i).obj
        ((ComoduleCat.baseChange R _ A).obj V)) := by
  sorry

/-- *Tensor identity* (§0.8): `M ⊗ R^i ind V ≅ R^i ind (M ⊗ V)` for a representation `M` of the
larger group that is flat over `R`. On the right `M` is restricted along `f`. -/
theorem nonempty_tensor_derivedInduction_iso {C D : Type u} [CommRing C] [HopfAlgebra R C]
    [Module.Flat R C] [CommRing D] [HopfAlgebra R D] [Module.Flat R D] (f : C →ₐc[R] D)
    (M : Type u) [AddCommGroup M] [Module R M] [Comodule R C M] [Module.Flat R M]
    (V : ComoduleCat.{u, u, u} R D) (i : ℕ) :
    letI : Comodule R D M := Comodule.Corestrict f.toCoalgHom
    letI : Comodule R D (M ⊗[R] V) := Comodule.tensor R D M V
    letI : Comodule R C (M ⊗[R] (derivedInduction f.toCoalgHom i).obj V) :=
      Comodule.tensor R C M _
    Nonempty (ComoduleCat.of R C (M ⊗[R] (derivedInduction f.toCoalgHom i).obj V) ≅
      (derivedInduction f.toCoalgHom i).obj (ComoduleCat.of R D (M ⊗[R] V))) := by
  sorry

end Induction

/-! ### Weights and binomial coefficients (§§0.10–0.11) -/

section Weights

open TauCeti RootPairing

variable {ι M N : Type*} [AddCommGroup M] [AddCommGroup N] (P : RootPairing ι ℤ M N) (b : P.Base)

/-- The integer `n_β(x) = ⟨x, β^∨⟩ + ht(β^∨)` (§0.10). The height is that of the coroot. If `ρ` is
defined, this is `⟨x + ρ, β^∨⟩`. -/
noncomputable def shiftedPairing (x : M) (i : ι) : ℤ := P.coroot' i x + b.flip.height i

variable [Finite ι] [P.IsCrystallographic] [P.IsReduced]

/-- `2 n_β(x) = ⟨2x + 2ρ, β^∨⟩` (§0.10). -/
theorem two_mul_shiftedPairing (x : M) (i : ι) :
    2 * shiftedPairing P b x i = P.coroot' i ((2 : ℤ) • x + twoWeylVector P b) := by
  rw [map_add, map_smul, coroot'_twoWeylVector_eq_two_mul_height_flip, shiftedPairing, mul_add,
    smul_eq_mul, Int.cast_id]

/-- The dot action on `M` without division by two: `w • x = w x - ∑ β`, over the positive roots `β`
with `w⁻¹ β` negative (§0.10). Later versions of Tau Ceti than the pinned one have it as
`RootPairing.latticeDotAction`, which then replaces this definition. -/
noncomputable def latticeDotAction (w : P.weylGroup) (x : M) : M :=
  w • x - ∑ i ∈ inversionsFinset P b w⁻¹, P.root i

omit [P.IsCrystallographic] [P.IsReduced] in
/-- `2 (w • x) + 2ρ = w (2x + 2ρ)` (§0.10). -/
theorem two_smul_latticeDotAction_add (w : P.weylGroup) (x : M) :
    (2 : ℤ) • latticeDotAction P b w x + twoWeylVector P b =
      w • ((2 : ℤ) • x + twoWeylVector P b) := by
  have h := smul_twoWeylVector_sub_twoWeylVector P b w
  rw [smul_add, smul_comm w (2 : ℤ) x, latticeDotAction, smul_sub, sub_eq_iff_eq_add.mp h, neg_smul]
  abel

/-- `n_{wβ}(w • x) = n_β(x)` (§0.10). -/
theorem shiftedPairing_latticeDotAction (w : P.weylGroup) (x : M) (i : ι) :
    shiftedPairing P b (latticeDotAction P b w x) (P.weylGroupToPerm w i) =
      shiftedPairing P b x i := by
  have h := two_mul_shiftedPairing P b (latticeDotAction P b w x) (P.weylGroupToPerm w i)
  rw [two_smul_latticeDotAction_add, RootPairing.coroot'_weylGroupToPerm_smul,
    ← two_mul_shiftedPairing] at h
  omega

/-- The dot reflection `x ↦ x - n_β(x) β` (§0.10). For `β` simple this is `x - (⟨x, β^∨⟩ + 1) β`. -/
noncomputable def dotReflection (i : ι) (x : M) : M := x - shiftedPairing P b x i • P.root i

/-- The reflection in any root `β` acts by `s_β • x = x - n_β(x) β` (§0.10). -/
theorem latticeDotAction_ofIdx (i : ι) (x : M) :
    latticeDotAction P b (RootPairing.weylGroup.ofIdx P i) x = dotReflection P b i x := by
  have : Module.IsReflexive ℤ M := .of_isPerfPair P.toLinearMap
  refine smul_right_injective M (two_ne_zero : (2 : ℤ) ≠ 0) (add_right_cancel
    (b := twoWeylVector P b) ?_)
  simp only
  rw [two_smul_latticeDotAction_add, RootPairing.weylGroup.ofIdx_smul,
    RootPairing.Equiv.reflection_smul,
    RootPairing.reflection_apply, ← two_mul_shiftedPairing, dotReflection, mul_smul, smul_sub]
  abel

omit [Finite ι] [P.IsCrystallographic] [P.IsReduced] in
/-- At a simple root, `n_α(x) = ⟨x, α^∨⟩ + 1` (§0.10). -/
theorem shiftedPairing_of_mem_support {i : ι} (hi : i ∈ b.support) (x : M) :
    shiftedPairing P b x i = P.coroot' i x + 1 := by
  rw [shiftedPairing, show b.flip.height i = 1 from b.flip.height_one_of_mem_support hi]

omit [Finite ι] [P.IsCrystallographic] [P.IsReduced] in
/-- `x` is fixed by the dot reflection in `β` if and only if `n_β(x) = 0` (§0.10). -/
theorem dotReflection_eq_self_iff (i : ι) (x : M) :
    dotReflection P b i x = x ↔ shiftedPairing P b x i = 0 := by
  have : Module.IsReflexive ℤ M := .of_isPerfPair P.toLinearMap
  rw [dotReflection, sub_eq_self, smul_eq_zero, or_iff_left (P.ne_zero i)]

/-- The step of the Borel–Weil–Bott algorithm (§0.10): if `α` is simple and `n_α(x) < 0`, the set of
positive roots with `n_β < 0` loses `α`, and the rest is moved by `s_α`. -/
theorem setOf_shiftedPairing_dotReflection_neg {i : ι} (hi : i ∈ b.support) (x : M)
    (hx : shiftedPairing P b x i < 0) :
    {j | b.IsPos j ∧ shiftedPairing P b (dotReflection P b i x) j < 0} =
      P.reflectionPerm i '' ({j | b.IsPos j ∧ shiftedPairing P b x j < 0} \ {i}) := by
  have key (j : ι) : shiftedPairing P b (dotReflection P b i x) (P.reflectionPerm i j) =
      shiftedPairing P b x j := by
    rw [← latticeDotAction_ofIdx, ← RootPairing.weylGroupToPerm_ofIdx_apply,
      shiftedPairing_latticeDotAction]
  have hself : ∀ j, P.reflectionPerm i (P.reflectionPerm i j) = j := fun j ↦ by simp
  -- The simple root itself leaves the set: its shifted pairing becomes `-n_α(x) > 0`.
  have hne : ¬ shiftedPairing P b (dotReflection P b i x) i < 0 := by
    rw [shiftedPairing_of_mem_support P b hi] at hx ⊢
    rw [dotReflection, shiftedPairing_of_mem_support P b hi, map_sub, map_smul,
      RootPairing.root_coroot'_eq_pairing, P.pairing_same, smul_eq_mul]
    omega
  ext j
  simp only [Set.mem_ofPred_eq, Set.mem_image, Set.mem_sdiff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨hj, hn⟩
    have hji : j ≠ i := fun h ↦ hne (h ▸ hn)
    refine ⟨P.reflectionPerm i j, ⟨⟨hj.reflectionPerm hi hji, ?_⟩, ?_⟩, hself j⟩
    · rwa [← key, hself]
    · exact reflectionPerm_ne_of_mem_posRoots P b hi ((mem_posRoots P b j).2 hj)
  · rintro ⟨k, ⟨⟨hk, hn⟩, hki⟩, rfl⟩
    exact ⟨hk.reflectionPerm hi hki, by rwa [key]⟩

/-- `w • x` is dominant if and only if `2 (w • x) + 2ρ` lies in the open dominant chamber. -/
theorem latticeDotAction_mem_dominantChamber_iff (w : P.weylGroup) (x : M) :
    latticeDotAction P b w x ∈ dominantChamber P b ↔
      (2 : ℤ) • latticeDotAction P b w x + twoWeylVector P b ∈ openDominantChamber P b := by
  rw [mem_dominantChamber, mem_openDominantChamber]
  refine forall₂_congr fun i hi ↦ ?_
  have h := two_mul_shiftedPairing P b (latticeDotAction P b w x) i
  have hht : b.flip.height i = 1 := b.flip.height_one_of_mem_support hi
  rw [shiftedPairing, hht] at h
  omega

/-- A regular weight has a unique dominant dot conjugate (§0.10). -/
theorem existsUnique_latticeDotAction_mem_dominantChamber (x : M)
    (hx : ∀ i, shiftedPairing P b x i ≠ 0) :
    ∃! w : P.weylGroup, latticeDotAction P b w x ∈ dominantChamber P b := by
  have hopen (w : P.weylGroup) : latticeDotAction P b w x ∈ dominantChamber P b ↔
      w • ((2 : ℤ) • x + twoWeylVector P b) ∈ openDominantChamber P b := by
    rw [latticeDotAction_mem_dominantChamber_iff, two_smul_latticeDotAction_add]
  have hreg : IsRegularWeight P ((2 : ℤ) • x + twoWeylVector P b) := by
    refine (isRegularWeight_iff P _).2 fun i ↦ ?_
    rw [← two_mul_shiftedPairing]
    have := hx i
    omega
  have := P.finite_weylGroup_of_base b
  obtain ⟨w, hw⟩ := exists_mem_dominantChamber_of_finite_weylGroup P b
    ((2 : ℤ) • x + twoWeylVector P b)
  have hw' := mem_openDominantChamber_of_isRegularWeight P b hw
    ((isRegularWeight_smul P w _).2 hreg)
  refine ⟨w, (hopen w).2 hw', fun v hv ↦ ?_⟩
  have h : v * w⁻¹ = 1 := eq_one_of_smul_mem_dominantChamber P b (v * w⁻¹) hw' (by
    rw [mul_smul, inv_smul_smul]
    exact openDominantChamber_subset_dominantChamber P b ((hopen v).1 hv))
  exact mul_inv_eq_one.1 h

/-- If `w • x` is dominant, the inversions of `w` are the positive roots with `n_β(x) < 0`, so there
are `ℓ(w)` of them by `TauCeti.length_weylCoxeterSystem_eq` (§0.10). -/
theorem inversions_eq_of_latticeDotAction_mem_dominantChamber (w : P.weylGroup) (x : M)
    (hw : latticeDotAction P b w x ∈ dominantChamber P b) :
    inversions P b w = {i | b.IsPos i ∧ shiftedPairing P b x i < 0} := by
  have hopen := (latticeDotAction_mem_dominantChamber_iff P b w x).1 hw
  ext i
  rw [mem_inversions, Set.mem_ofPred_eq]
  refine and_congr_right fun _ ↦ ?_
  have h := two_mul_shiftedPairing P b (latticeDotAction P b w x) (P.weylGroupToPerm w i)
  rw [shiftedPairing_latticeDotAction] at h
  constructor
  · intro hneg
    have := coroot'_neg_of_mem_negRoots P b hopen ((mem_negRoots P b _).2 hneg)
    omega
  · intro hneg hpos
    have := coroot'_pos_of_mem_posRoots P b hopen ((mem_posRoots P b _).2 hpos)
    omega

end Weights

section Copairing

open TauCeti

variable (R : Type*) [CommRing R]

/-- The binary copairing `(x ⊗ y - y ⊗ x) ^ d` in `Sym W ⊗ Sym W` (§0.11). -/
theorem tmul_sub_tmul_swap_pow {W : Type*} [AddCommGroup W] [Module R W] (x y : W) (d : ℕ) :
    (SymmetricAlgebra.ι R W x ⊗ₜ[R] SymmetricAlgebra.ι R W y -
        SymmetricAlgebra.ι R W y ⊗ₜ[R] SymmetricAlgebra.ι R W x) ^ d =
      ∑ i ∈ Finset.range (d + 1), ((-1) ^ i * (d.choose i : R)) •
        ((SymmetricAlgebra.ι R W x ^ (d - i) * SymmetricAlgebra.ι R W y ^ i) ⊗ₜ[R]
          (SymmetricAlgebra.ι R W x ^ i * SymmetricAlgebra.ι R W y ^ (d - i))) := by
  rw [sub_eq_neg_add, add_pow]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [neg_pow (SymmetricAlgebra.ι R W y ⊗ₜ[R] SymmetricAlgebra.ι R W x),
    Algebra.TensorProduct.tmul_pow, Algebra.TensorProduct.tmul_pow,
    mul_comm (SymmetricAlgebra.ι R W x ^ i), ← Algebra.TensorProduct.tmul_mul_tmul]
  rw [mul_smul, Nat.cast_smul_eq_nsmul, nsmul_eq_mul]
  rcases Nat.even_or_odd i with h | h
  · rw [h.neg_one_pow, h.neg_one_pow, one_smul]
    ring
  · rw [h.neg_one_pow, h.neg_one_pow, neg_one_smul]
    ring

/-- The binary copairing is perfect if and only if all `binom(d, i)` are invertible (§0.11). Tau
Ceti's `binaryFormDual` is the map that it gives for a free module with basis `x, y`, up to the sign
`(-1) ^ d`. -/
theorem bijective_binaryFormDual_iff (d : ℕ) :
    Function.Bijective (binaryFormDual R d) ↔ ∀ i ≤ d, IsUnit (d.choose i : R) := by
  have key (φ) (j : Fin (d + 1)) : (binaryFormMonomialBasis R d).repr (binaryFormDual R d φ) j =
      (-1 : R) ^ (d - j) * (d.choose j : R) * φ (binaryFormMonomialBasis R d (Fin.rev j)) := by
    simp [binaryFormDual_apply, Finsupp.single_apply]
  constructor
  · rintro ⟨-, h⟩ i hi
    obtain ⟨φ, hφ⟩ := h (binaryFormMonomialBasis R d ⟨i, Nat.lt_succ_of_le hi⟩)
    have h₁ := key φ ⟨i, Nat.lt_succ_of_le hi⟩
    rw [hφ, Module.Basis.repr_self, Finsupp.single_eq_same] at h₁
    exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_left (h₁ ▸ isUnit_one))
  · intro h
    refine ⟨binaryFormDual_injective fun j hj ↦ (h j hj).isRegular, fun f ↦ ?_⟩
    have hu (j : Fin (d + 1)) : IsUnit ((-1 : R) ^ (d - j) * (d.choose j : R)) :=
      (isUnit_one.neg.pow _).mul (h _ (Nat.lt_succ_iff.mp j.isLt))
    refine ⟨(binaryFormMonomialBasis R d).constr R fun i ↦
      Ring.inverse ((-1 : R) ^ (d - (Fin.rev i : ℕ)) * (d.choose (Fin.rev i) : R)) *
        (binaryFormMonomialBasis R d).repr f (Fin.rev i), ?_⟩
    refine (binaryFormMonomialBasis R d).ext_elem fun j ↦ ?_
    rw [key, Module.Basis.constr_basis, Fin.rev_rev,
      ← mul_assoc, Ring.mul_inverse_cancel _ (hu j), one_mul]

/-- All binomial coefficients `binom(d, i)` with `d < m` are invertible if and only if `(m - 1)!` is
(§0.11). -/
theorem forall_isUnit_choose_iff (m : ℕ) (hm : 1 ≤ m) :
    (∀ d < m, ∀ i ≤ d, IsUnit (d.choose i : R)) ↔ IsUnit ((m - 1).factorial : R) := by
  constructor
  · intro h
    obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by omega⟩
    rw [Nat.add_sub_cancel]
    clear hm
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.factorial_succ, Nat.cast_mul]
      refine IsUnit.mul ?_ (ih fun d hd ↦ h d (by omega))
      simpa using h (n + 1) (by omega) 1 (by omega)
  · intro h d hd i hi
    exact isUnit_of_dvd_unit (Nat.cast_dvd_cast
      ((Dvd.intro_left _ ((Nat.choose_mul_factorial_mul_factorial hi).symm.trans
        (by rw [mul_assoc, mul_comm])).symm).trans
        (Nat.factorial_dvd_factorial (by omega : d ≤ m - 1)))) h

/-- Over a field of characteristic `p`, all `binom(d, i)` with `i ≤ d` are invertible if and only if
`d + 1 = c p ^ r` with `1 ≤ c < p` (§0.11). -/
theorem forall_isUnit_choose_iff_of_charP (k : Type*) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p]
    (d : ℕ) : (∀ i ≤ d, IsUnit (d.choose i : k)) ↔
      ∃ c r : ℕ, 1 ≤ c ∧ c < p ∧ d + 1 = c * p ^ r := by
  have hp : p.Prime := Fact.out
  simp only [isUnit_iff_ne_zero, ne_eq, CharP.cast_eq_zero_iff k p, Nat.forall_not_dvd_choose_iff]
  constructor
  · rintro ⟨a, ha, m, h⟩
    rcases (Nat.succ_le_of_lt ha).lt_or_eq with h' | h'
    · exact ⟨a + 1, m, by omega, h', h⟩
    · exact ⟨1, m + 1, le_rfl, hp.one_lt, by rw [h, one_mul, pow_succ', ← h']⟩
  · rintro ⟨c, r, hc, hc', h⟩
    exact ⟨c - 1, by omega, r, by rw [h, Nat.sub_add_cancel hc]⟩

end Copairing

/-! ## Layer 1: `ℙ¹`-fibrations -/

section VanishingOrder

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory

variable {X : Scheme.{u}}

/-- A map of modules `u : A ⟶ B` *vanishes exactly on* the ideal `I` if it is an isomorphism
`A ≅ B ⊗ I` followed by the inclusion `B ⊗ I ⟶ B` (§1.4). For `I = J ^ d`, with `J` the ideal of the
diagonal, `u` vanishes exactly to order `d` on the diagonal. -/
def VanishesExactlyOn {A B : X.Modules} (u : A ⟶ B) (I : X.IdealSheafData) : Prop :=
  ∃ e : A ≅ B ⊗ I.sheaf, e.hom ≫ B ◁ I.sheafιUnit ≫ (ρ_ B).hom = u

variable (M : X.Modules) {I J : X.IdealSheafData}

variable (J) in
/-- The module `M(nD) = M ⊗ (J ^ n)^∨`, for the ideal `J` of an effective Cartier divisor `D`
(§1.4). -/
noncomputable def twistPoles (n : ℕ) : X.Modules := M ⊗ (ihom (J ^ n).sheaf).obj (𝟙_ X.Modules)

/-- For the ideal `I` of an effective Cartier divisor, `𝒪_X ≅ I^∨ ⊗ I`. -/
noncomputable def dualTensorIso (hI : I.IsEffectiveCartier) :
    𝟙_ X.Modules ≅ (ihom I.sheaf).obj (𝟙_ X.Modules) ⊗ I.sheaf :=
  (show I.sheaf ⊗ (ihom I.sheaf).obj (𝟙_ X.Modules) ≅ 𝟙_ X.Modules from
    InvertibleSheaf.evaluationDualIsoSheaf ⟨I.sheaf, hI.isInvertible_sheaf⟩).symm ≪≫ β_ _ _

variable (hJ : J.IsEffectiveCartier)

include hJ in
/-- `M(nD)` is locally free if `M` is. -/
theorem isLocallyFree_twistPoles [M.IsLocallyFree] (n : ℕ) : (twistPoles M J n).IsLocallyFree := by
  have : SheafOfModules.isInvertible X (J ^ n).sheaf :=
    (TauCeti.isEffectiveCartier_pow hJ n).isInvertible_sheaf
  have : ((ihom (J ^ n).sheaf).obj (𝟙_ X.Modules)).IsLocallyFree :=
    Scheme.Modules.isLocallyFree_of_isInvertible _
  exact TauCeti.SheafOfModules.isLocallyFree_tensorObj (R := X.sheaf) (M := M)

include hJ in
/-- `M(nD)` is of finite type if `M` is. -/
theorem isFiniteType_twistPoles [M.IsFiniteType] (n : ℕ) : (twistPoles M J n).IsFiniteType := by
  have : SheafOfModules.isInvertible X (J ^ n).sheaf :=
    (TauCeti.isEffectiveCartier_pow hJ n).isInvertible_sheaf
  have : ((ihom (J ^ n).sheaf).obj (𝟙_ X.Modules)).IsFiniteType :=
    InvertibleSheaf.isFiniteType_obj ⟨_, inferInstance⟩
  exact Scheme.Modules.isFiniteType_tensorObj M _

/-- The map `M ⟶ M((d + 1)D) ⊗ J` given by the `d`-th power of the canonical section of `𝒪(D)`
(§1.4). -/
noncomputable def canonicalSectionPow (d : ℕ) : M ⟶ twistPoles M J (d + 1) ⊗ J.sheaf :=
  (ρ_ M).inv ≫ M ◁ (dualTensorIso (TauCeti.isEffectiveCartier_pow hJ (d + 1))).hom ≫
    (α_ M _ (J ^ (d + 1)).sheaf).inv ≫
      twistPoles M J (d + 1) ◁ (J ^ (d + 1)).sheafHomOfLE (J.pow_le_self d.succ_ne_zero)

/-- The map `M ⟶ M((d + 1)D) ⊗ J` vanishes exactly on `J ^ d` (§1.4). -/
theorem vanishesExactlyOn_canonicalSectionPow (d : ℕ) :
    VanishesExactlyOn (canonicalSectionPow M hJ d) (J ^ d) := by
  sorry

end VanishingOrder

section ProjectiveLineFibration

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory
open TauCeti.AlgebraicGeometry.ProjectiveBundles

variable {X Y : Scheme.{u}} (p : X ⟶ Y)

/-- A flat cover of `Y` on which `p` becomes the projective bundle of a bundle of rank two (§1.1).
-/
structure ProjectiveLineTrivialization where
  /-- The index type of the cover. -/
  ι : Type u
  /-- The members of the cover. -/
  base : ι → Scheme.{u}
  /-- The maps of the cover. -/
  map (i : ι) : base i ⟶ Y
  flat (i : ι) : Flat (map i)
  mem_fpqcTopology : Sieve.ofArrows base map ∈ Scheme.fpqcTopology Y
  /-- The bundles of rank two. -/
  bundle (i : ι) : FiniteLocallyFreeSheaf.FixedRank (base i) 2
  /-- The projections from the projective bundles to `X`. -/
  total (i : ι) : projectiveBundle (base i) (bundle i).obj.obj ⟶ X
  isPullback (i : ι) :
    IsPullback (total i) (projectiveBundle.projection (base i) (bundle i).obj.obj) p (map i)

/-- A `ℙ¹`-fibration (§1.1). -/
class IsProjectiveLineFibration : Prop extends QuasiCompact p, QuasiSeparated p where
  nonempty_trivialization : Nonempty (ProjectiveLineTrivialization p)

/-- `L` has fiber degree `d`: on some flat cover that trivializes `p` it becomes `𝒪(d)` (§1.1). -/
def HasFiberDegree (L : X.Modules) (d : ℤ) : Prop :=
  ∃ t : ProjectiveLineTrivialization p, ∀ i, Nonempty ((Scheme.Modules.pullback (t.total i)).obj L ≅
    (projectiveBundle.twistingSheaf (t.base i) (t.bundle i).obj.obj d).obj)

variable {p} in
/-- A trivialization is enough for a `ℙ¹`-fibration (§1.1). Quasi-compactness and
quasi-separatedness descend from the cover. -/
theorem IsProjectiveLineFibration.of_trivialization (t : ProjectiveLineTrivialization p) :
    IsProjectiveLineFibration p := by
  sorry

/-- The trivialization of a projective bundle by the identity cover (§1.1). -/
noncomputable def projectiveBundleTrivialization (W : FiniteLocallyFreeSheaf.FixedRank Y 2) :
    ProjectiveLineTrivialization (projectiveBundle.projection Y W.obj.obj) where
  ι := PUnit
  base _ := Y
  map _ := 𝟙 Y
  flat _ := inferInstance
  mem_fpqcTopology := by
    have h : Sieve.ofArrows (fun _ : PUnit.{u + 1} ↦ Y) (fun _ ↦ 𝟙 Y) = ⊤ :=
      Sieve.id_mem_iff_eq_top.1 (Sieve.ofArrows_mk _ _ PUnit.unit)
    exact h ▸ GrothendieckTopology.top_mem _ Y
  bundle _ := W
  total _ := 𝟙 _
  isPullback _ := .of_horiz_isIso ⟨by simp⟩

/-- The projective bundle of a bundle of rank two is a `ℙ¹`-fibration (§1.1). -/
instance isProjectiveLineFibration_projection (W : FiniteLocallyFreeSheaf.FixedRank Y 2) :
    IsProjectiveLineFibration (projectiveBundle.projection Y W.obj.obj) where
  nonempty_trivialization := ⟨projectiveBundleTrivialization W⟩

/-- On a projective bundle, `𝒪(d)` has fiber degree `d` (§1.1). -/
theorem hasFiberDegree_twistingSheaf (W : FiniteLocallyFreeSheaf.FixedRank Y 2) (d : ℤ) :
    HasFiberDegree (projectiveBundle.projection Y W.obj.obj)
      (projectiveBundle.twistingSheaf Y W.obj.obj d).obj d :=
  ⟨projectiveBundleTrivialization W, fun _ ↦ ⟨(Scheme.Modules.pullbackId _).app _⟩⟩

variable {p} in
/-- The fiber degree depends only on the isomorphism class of the module (§1.1). -/
theorem HasFiberDegree.of_iso {L L' : X.Modules} {d : ℤ} (h : HasFiberDegree p L d) (e : L ≅ L') :
    HasFiberDegree p L' d := by
  obtain ⟨t, ht⟩ := h
  exact ⟨t, fun i ↦ (ht i).map fun f ↦ ((Scheme.Modules.pullback (t.total i)).mapIso e).symm ≪≫ f⟩

/-- The relative canonical module `ω` of `p`, as the conormal sheaf of the diagonal (§0.4). -/
noncomputable abbrev canonicalModule : X.Modules := (Limits.pullback.diagonal p).conormal.obj

section BaseChange

variable {p} {X' Y' : Scheme.{u}} {p' : X' ⟶ Y'} {a : X' ⟶ X} {c : Y' ⟶ Y}

/-- `ℙ¹`-fibrations are stable under base change (§1.1). -/
theorem IsProjectiveLineFibration.of_isPullback (h : IsPullback a p' p c)
    [IsProjectiveLineFibration p] : IsProjectiveLineFibration p' := by
  sorry

/-- Fiber degrees are stable under base change (§1.1). -/
theorem HasFiberDegree.of_isPullback (h : IsPullback a p' p c) {L : X.Modules} {d : ℤ}
    (hL : HasFiberDegree p L d) :
    HasFiberDegree p' ((Scheme.Modules.pullback a).obj L) d := by
  sorry

end BaseChange

variable [IsProjectiveLineFibration p]

/-- A `ℙ¹`-fibration is proper (§1.1). -/
theorem isProper_of_isProjectiveLineFibration : IsProper p := by
  sorry

instance : IsProper p := isProper_of_isProjectiveLineFibration p

/-- A `ℙ¹`-fibration is smooth of relative dimension one (§1.1). -/
theorem smoothOfRelativeDimension_of_isProjectiveLineFibration : SmoothOfRelativeDimension 1 p := by
  sorry

instance : SmoothOfRelativeDimension 1 p := smoothOfRelativeDimension_of_isProjectiveLineFibration p

/-- `ω` has fiber degree `-2` (§1.1). -/
theorem hasFiberDegree_canonicalModule : HasFiberDegree p (canonicalModule p) (-2) := by
  sorry

variable {p} {L : X.Modules}

/-- *Fiber criterion* (§1.1). A line bundle has fiber degree `d` if and only if it is `𝒪(d)` on
every projective line over a field that is a base change of `p`. -/
theorem hasFiberDegree_iff_forall_field (hL : SheafOfModules.isInvertible X L) (d : ℤ) :
    HasFiberDegree p L d ↔ ∀ (K : Type u) [Field K]
      (W : FiniteLocallyFreeSheaf.FixedRank (Spec (.of K)) 2)
      (a : projectiveBundle (Spec (.of K)) W.obj.obj ⟶ X) (c : Spec (.of K) ⟶ Y),
      IsPullback a (projectiveBundle.projection (Spec (.of K)) W.obj.obj) p c →
        Nonempty ((Scheme.Modules.pullback a).obj L ≅
          (projectiveBundle.twistingSheaf (Spec (.of K)) W.obj.obj d).obj) := by
  sorry

/-- The fiber degree is unique if `Y` is not empty (§1.1). -/
theorem HasFiberDegree.unique [Nonempty Y] {d d' : ℤ} (h : HasFiberDegree p L d)
    (h' : HasFiberDegree p L d') : d = d' := by
  sorry

/-- Fiber degrees add under tensor products (§1.1). The two covers may be different. -/
theorem HasFiberDegree.tensor {K : X.Modules} {d d' : ℤ} (h : HasFiberDegree p L d)
    (h' : HasFiberDegree p K d') : HasFiberDegree p (L ⊗ K) (d + d') := by
  sorry

/-- Fiber degrees change sign under duals (§1.1). -/
theorem HasFiberDegree.of_tensor_iso_unit {K : X.Modules} {d : ℤ} (h : HasFiberDegree p L d)
    (e : L ⊗ K ≅ 𝟙_ X.Modules) : HasFiberDegree p K (-d) := by
  sorry

/-- A line bundle of fiber degree `0` is pulled back from its direct image, which is a line bundle
(§1.1). -/
theorem HasFiberDegree.isIso_counit (h : HasFiberDegree p L 0) :
    SheafOfModules.isInvertible Y ((Scheme.Modules.pushforward p).obj L) ∧
      IsIso ((Scheme.Modules.pullbackPushforwardAdjunction p).counit.app L) := by
  sorry

/-- Direct images in fiber degree `d ≥ 0` (§1.1). -/
theorem HasFiberDegree.higherDirectImage_of_nonneg {d : ℕ} (h : HasFiberDegree p L d) :
    (∃ E : FiniteLocallyFreeSheaf.FixedRank Y (d + 1),
      Nonempty ((Scheme.Modules.pushforward p).obj L ≅ E.obj.obj)) ∧
    ∀ q, Limits.IsZero ((p.higherDirectImage (q + 1)).obj L) := by
  sorry

/-- All direct images vanish in fiber degree `-1` (§1.1). -/
theorem HasFiberDegree.isZero_higherDirectImage (h : HasFiberDegree p L (-1)) (q : ℕ) :
    Limits.IsZero ((p.higherDirectImage q).obj L) := by
  sorry

/-- Direct images in fiber degree `-d - 2`, for `d ≥ 0` (§1.1). -/
theorem HasFiberDegree.higherDirectImage_of_neg {d : ℕ} (h : HasFiberDegree p L (-d - 2)) :
    (∃ E : FiniteLocallyFreeSheaf.FixedRank Y (d + 1),
      Nonempty ((p.higherDirectImage 1).obj L ≅ E.obj.obj)) ∧
    ∀ q, q ≠ 1 → Limits.IsZero ((p.higherDirectImage q).obj L) := by
  sorry

/-- The direct images of a line bundle with a fiber degree commute with every base change (§1.1). -/
theorem HasFiberDegree.commutesWithBaseChange {d : ℤ} (h : HasFiberDegree p L d) (q : ℕ) :
    CommutesWithBaseChange p L q := by
  sorry

variable (p) in
/-- There are no direct images above degree one (§1.1). -/
theorem isZero_higherDirectImage_of_two_le (F : X.Modules) [F.IsQuasicoherent] (q : ℕ)
    (hq : 2 ≤ q) : Limits.IsZero ((p.higherDirectImage q).obj F) := by
  sorry

variable (p) in
/-- *Rank-two models* (§1.1): `p` is a projective bundle if and only if `X` has a line bundle of odd
fiber degree. -/
theorem exists_iso_projection_iff :
    (∃ W : FiniteLocallyFreeSheaf.FixedRank Y 2,
      Nonempty (Over.mk p ≅ Over.mk (projectiveBundle.projection Y W.obj.obj))) ↔
    ∃ (L : X.Modules) (d : ℤ), Odd d ∧ HasFiberDegree p L d := by
  sorry

variable (p) in
/-- The trace `R¹p_* ω ≅ 𝒪_Y` (§1.2). The roadmap fixes this isomorphism by the residue sequence of
the diagonal and proves that it is natural. This form records neither. -/
theorem nonempty_higherDirectImage_canonicalModule_iso :
    Nonempty ((p.higherDirectImage 1).obj (canonicalModule p) ≅ 𝟙_ Y.Modules) := by
  sorry

/-- *Duality* (§1.3). Let `L` have fiber degree `d ≥ 0` and `A` fiber degree `-2`, and let `N` be
`L^∨ ⊗ A`, given by an isomorphism `L ⊗ N ≅ A`. Then the pairing `p_* L ⊗ R¹p_* N ⟶ R¹p_* A` induces
an isomorphism `R¹p_* N ⟶ Hom(p_* L, R¹p_* A)`. The bundle `E` is `p_* L`. -/
theorem HasFiberDegree.isIso_curry_higherDirectImagePairing {d : ℕ} (hL : HasFiberDegree p L d)
    {N A : X.Modules} (hA : HasFiberDegree p A (-2)) (μ : L ⊗ N ≅ A) (E : FiniteLocallyFreeSheaf Y)
    (e : E.obj ≅ (Scheme.Modules.pushforward p).obj L) :
    IsIso (MonoidalClosed.curry (higherDirectImagePairing p E e.hom μ.hom 1)) := by
  sorry

section Kernel

variable (p) {N : X.Modules} (B : (Limits.pullback p p).Modules) [B.IsLocallyFree]
  [B.IsFiniteType]

/-- *The map of a kernel on `X ×_Y X`* (§1.4). Let `J` be the ideal of the diagonal `δ` and `B` a
vector bundle for which the connecting map `δ^* B ⟶ R¹pr₂_* (B ⊗ J)` of §0.4 is an isomorphism. A
map `u : pr₁^* N ⟶ B ⊗ J` gives
`p^* R¹p_* N ⟶ R¹pr₂_* pr₁^* N ⟶ R¹pr₂_* (B ⊗ J) ≅ δ^* B`, and this is the adjoint map
`R¹p_* N ⟶ p_* δ^* B`. -/
noncomputable def diagonalTransform
    (hB : IsIso (sectionConnecting (Limits.pullback.diagonal_snd p) B))
    (u : (Scheme.Modules.pullback (Limits.pullback.fst p p)).obj N ⟶
      B ⊗ (Limits.pullback.diagonal p).ker.sheaf) :
    (p.higherDirectImage 1).obj N ⟶ (Scheme.Modules.pushforward p).obj
      ((Scheme.Modules.pullback (Limits.pullback.diagonal p)).obj B) :=
  (Scheme.Modules.pullbackPushforwardAdjunction p).homEquiv _ _
    ((higherDirectImageBaseChange (Limits.pullback.condition (f := p) (g := p)) 1).app N ≫
      ((Limits.pullback.snd p p).higherDirectImage 1).map u ≫
        inv (sectionConnecting (Limits.pullback.diagonal_snd p) B))

variable {p B} {d : ℕ} (hN : HasFiberDegree p N (-d - 2))
  {u : (Scheme.Modules.pullback (Limits.pullback.fst p p)).obj N ⟶
    B ⊗ (Limits.pullback.diagonal p).ker.sheaf}
  (hu : VanishesExactlyOn u ((Limits.pullback.diagonal p).ker ^ d))

include hN hu

/-- If `N` has fiber degree `-d - 2` and `u : pr₁^* N ⟶ B ⊗ J` vanishes exactly on `J ^ d`, then `B`
has fiber degree `-1` for `pr₂` (§1.4). -/
theorem HasFiberDegree.hasFiberDegree_snd_of_vanishesExactlyOn :
    HasFiberDegree (Limits.pullback.snd p p) B (-1) := by
  sorry

/-- If `N` has fiber degree `-d - 2` and `u : pr₁^* N ⟶ B ⊗ J` vanishes exactly on `J ^ d`, then the
connecting map `δ^* B ⟶ R¹pr₂_* (B ⊗ J)` of §0.4 is an isomorphism, because `B` has fiber degree
`-1` for `pr₂` (§1.4). -/
theorem HasFiberDegree.isIso_sectionConnecting :
    IsIso (sectionConnecting (Limits.pullback.diagonal_snd p) B) := by
  sorry

/-- *The criterion* (§1.4). If `N` has fiber degree `-d - 2` and `u : pr₁^* N ⟶ B ⊗ J` vanishes
exactly on `J ^ d`, then `R¹p_* N ⟶ p_* δ^* B` is an isomorphism if and only if every `binom(d, i)`
is invertible on `Y`. -/
theorem HasFiberDegree.isIso_diagonalTransform_iff :
    IsIso (diagonalTransform p B (hN.isIso_sectionConnecting hu) u) ↔
      ∀ i ≤ d, IsUnit (d.choose i : Γ(Y, ⊤)) := by
  sorry

end Kernel

section Theta

variable (p) in
omit [IsProjectiveLineFibration p] in
/-- The ideal of the diagonal is the ideal of an effective Cartier divisor (§0.4). A `ℙ¹`-fibration
satisfies the hypotheses on `p` by §1.1. -/
theorem isEffectiveCartier_ker_diagonal [IsSeparated p] [SmoothOfRelativeDimension 1 p] :
    (Limits.pullback.diagonal p).ker.IsEffectiveCartier :=
  (isRelativeEffectiveCartier_ker_diagonal p).isEffectiveCartier

variable (p) in
/-- The bundle `B = pr₁^* N((d + 1)δ)` on `X ×_Y X` (§1.4). -/
noncomputable abbrev diagonalPoles (N : X.Modules) (d : ℕ) : (Limits.pullback p p).Modules :=
  twistPoles ((Scheme.Modules.pullback (Limits.pullback.fst p p)).obj N)
    (Limits.pullback.diagonal p).ker (d + 1)

/-- For `N = L ⊗ ω^{d+1}`, the restriction of `pr₁^* N((d + 1)δ)` to the diagonal is `L` (§1.4). The
roadmap fixes this isomorphism by the isomorphism `𝒪(-δ)|_δ ≅ ω` of §0.4. -/
theorem nonempty_pullback_diagonal_diagonalPoles_iso {N : X.Modules} [N.IsLocallyFree]
    [N.IsFiniteType] (d : ℕ) (e : N ≅ L ⊗ TauCeti.tensorPow (canonicalModule p) (d + 1)) :
    Nonempty ((Scheme.Modules.pullback (Limits.pullback.diagonal p)).obj (diagonalPoles p N d) ≅
      L) := by
  sorry

variable {N : X.Modules} [N.IsLocallyFree] [N.IsFiniteType] {d : ℕ}
  (hN : HasFiberDegree p N (-d - 2))
  (e : (Scheme.Modules.pullback (Limits.pullback.diagonal p)).obj (diagonalPoles p N d) ≅ L)

/-- *The map `θ_L : R¹p_* (L ⊗ ω^{d+1}) ⟶ p_* L`* (§1.4). For `N` of fiber degree `-d - 2` and an
isomorphism `e : δ^*(pr₁^* N((d + 1)δ)) ≅ L`, this is the map `R¹p_* N ⟶ p_* L` of the kernel
`pr₁^* N ⟶ pr₁^* N(dδ)` given by the `d`-th power of the canonical section of `𝒪(δ)`. It depends on
`e`. The roadmap's `θ_L` is the case `N = L ⊗ ω^{d+1}`, with the `e` given by the isomorphism
`𝒪(-δ)|_δ ≅ ω` of §0.4. -/
noncomputable def theta :
    (p.higherDirectImage 1).obj N ⟶ (Scheme.Modules.pushforward p).obj L :=
  have := isLocallyFree_twistPoles
    ((Scheme.Modules.pullback (Limits.pullback.fst p p)).obj N) (isEffectiveCartier_ker_diagonal p)
    (d + 1)
  have := isFiniteType_twistPoles
    ((Scheme.Modules.pullback (Limits.pullback.fst p p)).obj N) (isEffectiveCartier_ker_diagonal p)
    (d + 1)
  diagonalTransform p (diagonalPoles p N d)
      (hN.isIso_sectionConnecting
        (vanishesExactlyOn_canonicalSectionPow _ (isEffectiveCartier_ker_diagonal p) d))
      (canonicalSectionPow _ (isEffectiveCartier_ker_diagonal p) d) ≫
    (Scheme.Modules.pushforward p).map e.hom

/-- `θ_L` is an isomorphism if and only if every `binom(d, i)` is invertible on `Y` (§1.4). -/
theorem isIso_theta_iff : IsIso (theta hN e) ↔ ∀ i ≤ d, IsUnit (d.choose i : Γ(Y, ⊤)) := by
  have := isLocallyFree_twistPoles
    ((Scheme.Modules.pullback (Limits.pullback.fst p p)).obj N) (isEffectiveCartier_ker_diagonal p)
    (d + 1)
  have := isFiniteType_twistPoles
    ((Scheme.Modules.pullback (Limits.pullback.fst p p)).obj N) (isEffectiveCartier_ker_diagonal p)
    (d + 1)
  rw [theta, isIso_comp_right_iff]
  exact hN.isIso_diagonalTransform_iff
    (vanishesExactlyOn_canonicalSectionPow _ (isEffectiveCartier_ker_diagonal p) d)

end Theta

variable {S : Scheme.{u}} (g : Y ⟶ S)

/-- In fiber degree `-1` all direct images along `g ∘ p` vanish (§1.5). -/
theorem HasFiberDegree.isZero_higherDirectImage_comp (h : HasFiberDegree p L (-1)) (q : ℕ) :
    Limits.IsZero (((p ≫ g).higherDirectImage q).obj L) := by
  obtain ⟨h₁, -⟩ := higherDirectImage_comp_of_one_row p g L 0 fun q _ ↦
    h.isZero_higherDirectImage q
  obtain ⟨e⟩ := h₁ q
  exact ((g.higherDirectImage q).map_isZero (h.isZero_higherDirectImage 0)).of_iso e

/-- *The reflection* (§1.5): `R^{q+1}(gp)_* (L ⊗ ω^{d+1}) ≅ R^q(gp)_* L` and
`(gp)_* (L ⊗ ω^{d+1}) = 0`. The roadmap also proves naturality and equivariance. -/
theorem HasFiberDegree.higherDirectImage_comp_reflection {d : ℕ} (h : HasFiberDegree p L d)
    (hd : ∀ i ≤ d, IsUnit (d.choose i : Γ(Y, ⊤))) :
    (∀ q, Nonempty (((p ≫ g).higherDirectImage (q + 1)).obj
        (L ⊗ TauCeti.tensorPow (canonicalModule p) (d + 1)) ≅
      ((p ≫ g).higherDirectImage q).obj L)) ∧
    Limits.IsZero (((p ≫ g).higherDirectImage 0).obj
      (L ⊗ TauCeti.tensorPow (canonicalModule p) (d + 1))) := by
  sorry

end ProjectiveLineFibration

section ProjectiveBundle

open AlgebraicGeometry TauCeti.AlgebraicGeometry MonoidalCategory
open TauCeti.AlgebraicGeometry.ProjectiveBundles TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf
open TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle

variable {Y : Scheme.{u}}

/-- Multiplication `𝒪(m) ⊗ 𝒪(n) ≅ 𝒪(k)` for `m + n = k` on a projective bundle (§1.6). For
`k = m + n` the pinned Tau Ceti has it as `projectiveBundle.twistingSheafTensorProductIso`, in
`TauCeti/AlgebraicGeometry/ProjectiveBundle/TwistingSheaf.lean`, which this file does not import.
There the source is `TauCeti.SheafOfModules.tensorProduct` of the two sheaves in place of `⊗`, and
the scheme, `W`, `m` and `n` are explicit arguments. -/
noncomputable def twistingSheafMulIso (W : Y.Modules) [W.IsQuasicoherent] {m n k : ℤ}
    (h : m + n = k) :
    (twistingSheaf Y W m).obj ⊗ (twistingSheaf Y W n).obj ≅ (twistingSheaf Y W k).obj :=
  (InvertibleSheaf.tensorProductObjIso _ _).symm ≪≫
    eqToIso (InvertibleSheaf.tensorProduct_obj _ _) ≪≫
    CommMon.relativeProjTwistingSheafTensorProductIso _ m n (fun U hU ↦
      Proj.iSup_basicOpen_eq_top_of_adjoin_eq_top _ (CommMon.isGeneratedInDegreeOne_iff.mp
        (isGeneratedInDegreeOne_gradedSymmetricAlgebra ⟨W, inferInstance⟩) U hU)) ≪≫
    eqToIso (by rw [h]; rfl)

/-- The canonical map `Sym^d W ⟶ π_* 𝒪(d)` (§1.6). Later versions of Tau Ceti than the pinned one
have the isomorphism as `projectiveBundle.symmetricPowerIsoPushforwardTwistingSheaf`. -/
noncomputable def symmetricPowerToPushforward (W : FiniteLocallyFreeSheaf Y) (d : ℕ) :
    ((FiniteLocallyFreeSheaf.symmetricPower Y d).obj W).obj ⟶
      (Scheme.Modules.pushforward (projection Y W.obj)).obj (twistingSheaf Y W.obj d).obj :=
  eqToHom (FiniteLocallyFreeSheaf.symmetricPower_obj_obj d W) ≫
    (eqToIso (gradedSymmetricAlgebra_obj_obj_X ⟨W.obj, inferInstance⟩ d).symm).hom ≫
      ((gradedSymmetricAlgebra Y).obj ⟨W.obj, inferInstance⟩).obj.relativeProjToTwistingSheaf rfl

/-- The multiplication `Sym^d W ⊗ R^q π_* 𝒪(m) ⟶ R^q π_* 𝒪(k)` for `d + m = k` (§1.6). -/
noncomputable def symmetricPowerPairing (W : FiniteLocallyFreeSheaf Y) (d : ℕ) {m k : ℤ}
    (h : d + m = k) (q : ℕ) :
    ((FiniteLocallyFreeSheaf.symmetricPower Y d).obj W).obj ⊗
        ((projection Y W.obj).higherDirectImage q).obj (twistingSheaf Y W.obj m).obj ⟶
      ((projection Y W.obj).higherDirectImage q).obj (twistingSheaf Y W.obj k).obj :=
  higherDirectImagePairing (projection Y W.obj) _ (symmetricPowerToPushforward W d)
    (twistingSheafMulIso W.obj h).hom q

/-- *Duality on a projective bundle* (§1.6). For `W` of rank `r + 1` and `d ≥ 0`, multiplication
identifies `R^r π_* 𝒪(-(r + 1) - d)` with `Hom(Sym^d W, R^r π_* 𝒪(-(r + 1)))`. -/
theorem isIso_curry_symmetricPowerPairing {r : ℕ} (W : FiniteLocallyFreeSheaf.FixedRank Y (r + 1))
    (d : ℕ) : IsIso (MonoidalClosed.curry (symmetricPowerPairing W.obj d
      (by ring : (d : ℤ) + (-(r + 1) - d) = -(r + 1)) r)) := by
  sorry

/-- *The top twist* (§1.6): `R^r π_* 𝒪(-(r + 1)) ≅ (det W)^∨` for `W` of rank `r + 1`. The roadmap
constructs it from the Koszul complex and proves that it is natural. This form records neither. -/
theorem nonempty_higherDirectImage_top_iso {r : ℕ}
    (W : FiniteLocallyFreeSheaf.FixedRank Y (r + 1)) :
    Nonempty (((projection Y W.obj.obj).higherDirectImage r).obj
        (twistingSheaf Y W.obj.obj (-(r + 1))).obj ≅
      (((determinant Y (r + 1)).obj W).dual).obj) := by
  sorry

end ProjectiveBundle

/-!
## Layer 2: induction from a subgroup

These are the parts of §§2.5–2.6 that involve only `R^i ind` and the quotient scheme, and not the
sheaf of a representation on the quotient.
-/

section Homogeneous

open TauCeti AlgebraicGeometry MonoidalCategory CommHopfAlgCat TauCeti.CommHopfAlgCat

variable {R : Type u} [CommRing R] {H : CommHopfAlgCat.{u} R}

/-- Restriction of functions from an affine group `G` to a closed subgroup, as a map of coalgebras.
Here `H = O(G)`, and the ideal `I` defines the subgroup. -/
noncomputable abbrev restriction (I : HopfIdeal R H) : H →ₗc[R] CommHopfAlgCat.quotient H I :=
  (CommHopfAlgCat.mkQuotient H I).hom.toCoalgHom

/-- The representation of rank one with character `χ`: the module `R` with coaction `a ↦ a ⊗ χ`. -/
noncomputable def characterComodule {C : Type u} [AddCommGroup C] [Module R C] [Coalgebra R C]
    (χ : GroupLike R C) : ComoduleCat.{u, u, u} R C :=
  letI := Comodule.groupLike (R := R) (C := C) (M := R) χ
  .of R C R

variable [Module.Flat R H] (I : HopfIdeal R H) [Module.Flat R (CommHopfAlgCat.quotient H I)]
  {X : Over (Spec (CommRingCat.of R))}
  (e : fppfHomogeneousQuotient H I ≅ CommAlgCat.pointsSheaf X)

include e

/-- If the quotient `X` of `G` by the subgroup is affine, induction is exact (§2.5, first Check). -/
theorem isZero_derivedInduction_succ_of_isAffine [IsAffine X.left]
    (V : ComoduleCat.{u, u, u} R (CommHopfAlgCat.quotient H I)) (i : ℕ) :
    Limits.IsZero ((derivedInduction (restriction I) (i + 1)).obj V) := by
  sorry

/-- The cohomology of `𝒪` on the quotient is `R^i ind` of the trivial representation (§2.5 for
`V = R`). This is an isomorphism of modules on the base. The roadmap proves it for every
representation `V`, with its associated sheaf, and compares the actions of `G`. -/
theorem nonempty_higherDirectImage_unit_iso (i : ℕ) :
    Nonempty ((X.hom.higherDirectImage i).obj (𝟙_ X.left.Modules) ≅
      tilde (R := CommRingCat.of R) (ModuleCat.of R
        ((derivedInduction (restriction I) i).obj (characterComodule 1)))) := by
  sorry

/-- *Base change* (§2.6). If `V` and the `R^j ind V` with `j > i` are flat over `R`, then
`A ⊗ R^i ind V ≅ R^i ind (A ⊗ V)` as representations over `A`, for every `R`-algebra `A`. The scheme
`X` is only needed for a bound on the degrees. -/
theorem nonempty_baseChange_derivedInduction_iso
    (V : ComoduleCat.{u, u, u} R (CommHopfAlgCat.quotient H I)) [Module.Flat R V] (i : ℕ)
    (hV : ∀ j, i < j → Module.Flat R ((derivedInduction (restriction I) j).obj V))
    (A : Type u) [CommRing A] [Algebra R A] :
    Nonempty ((ComoduleCat.baseChange R _ A).obj ((derivedInduction (restriction I) i).obj V) ≅
      (derivedInduction (Coalgebra.TensorProduct.map (.id A A) (restriction I)) i).obj
        ((ComoduleCat.baseChange R _ A).obj V)) := by
  sorry

end Homogeneous

/-! ## Layer 3: rank-one projections of `G/B⁻` -/

section SplitReductive

open TauCeti RootPairing AlgebraicGeometry CommHopfAlgCat TauCeti.CommHopfAlgCat

variable {R : Type u} [CommRing R] {H : CommHopfAlgCat.{u} R}
  [Algebra.FiniteType R H] [Algebra.Smooth R H] [ConnectedSpace (PrimeSpectrum R)] {r : ℕ}
  (P : Pinning R H r)

/-- Restriction of functions from the Borel subgroup to the torus, as a map of coalgebras. -/
noncomputable def torusRestriction : CommHopfAlgCat.quotient H P.borel →ₗc[R]
    MonoidAlgebra R (Multiplicative (ULift.{u} (Fin r) →₀ ℤ)) :=
  (liftQuotient P.borel P.torus.coordinateMap fun x hx ↦
    (P.torus.mem_definingIdeal x).1 (P.borel_le_torus hx)).hom.toCoalgHom

/-- The character `χ` of the Borel subgroup restricts to the character `x` of the torus. -/
def HasWeight (χ : GroupLike R (CommHopfAlgCat.quotient H P.borel))
    (x : ULift.{u} (Fin r) →₀ ℤ) : Prop :=
  torusRestriction P χ.val = MonoidAlgebra.single (Multiplicative.ofAdd x) 1

/-- Every character of the torus extends uniquely to a character of the Borel subgroup (§0.9). For
the parabolic subgroup of a cocharacter this is `BialgHom.parabolicCharacterEquivLevi`, in later
versions of Tau Ceti than the pinned one. -/
theorem existsUnique_hasWeight (x : ULift.{u} (Fin r) →₀ ℤ) :
    ∃! χ : GroupLike R (CommHopfAlgCat.quotient H P.borel), HasWeight P χ x := by
  sorry

instance flat_quotient_borel : Module.Flat R (CommHopfAlgCat.quotient H P.borel) :=
  have := P.isBorel.smooth
  inferInstance

variable {ι N : Type*} [AddCommGroup N] {Φ : RootPairing ι ℤ (ULift.{u} (Fin r) →₀ ℤ) N}
  (b : Φ.Base)

/-- `Φ` is the root datum of the split reductive group, and `b` is the base for which the Borel
subgroup of `P` is `B⁻`: its roots are the negative ones. The second condition says that coroots are
orthogonal to the characters of the whole group. It determines the coroots if the roots do not span
the characters of the torus. Such a `Φ` and `b` exist for every pinning, by ReductiveGroups §§7.2
and 9D. -/
structure IsNegativeBorel : Prop where
  isPositiveRoot_iff (x : ULift.{u} (Fin r) →₀ ℤ) :
    P.torus.IsPositiveRoot P.borel x ↔ ∃ i, b.IsPos i ∧ x = -Φ.root i
  coroot'_eq_zero (χ : GroupLike R H) (x : ULift.{u} (Fin r) →₀ ℤ)
    (h : P.torus.coordinateMap.hom χ.val = MonoidAlgebra.single (Multiplicative.ofAdd x) 1)
    (i : ι) :
    Φ.coroot' i x = 0

variable {P b} [Finite ι] [Φ.IsCrystallographic] [Φ.IsReduced]
  (hb : IsNegativeBorel P b)

include hb

/-- The projection `G/B⁻ ⟶ G/P_α` is a `ℙ¹`-fibration (§3.2 for `𝒫 = G`). The subgroup `P_α` is
given by an ideal `J`: it is smooth, contains `B⁻`, and has the simple root `α` as its only root
besides those of `B⁻`. -/
theorem isProjectiveLineFibration_fppfHomogeneousQuotientSchemeMap {i : ι} (hi : i ∈ b.support)
    {J : HopfIdeal R H} (hJ : J ≤ P.borel) (hJs : Algebra.Smooth R (CommHopfAlgCat.quotient H J))
    (hJi : ∀ x, P.torus.IsPositiveRoot J x ↔ P.torus.IsPositiveRoot P.borel x ∨ x = Φ.root i)
    {X Y : Over (Spec (CommRingCat.of R))}
    (eX : fppfHomogeneousQuotient H P.borel ≅ CommAlgCat.pointsSheaf X)
    (eY : fppfHomogeneousQuotient H J ≅ CommAlgCat.pointsSheaf Y) :
    IsProjectiveLineFibration (fppfHomogeneousQuotientSchemeMap H hJ eX eY).left := by
  sorry

end SplitReductive

/-! ## Layer 4: Bott's theorem for line bundles -/

section Admissible

open TauCeti RootPairing

/-- The product of the binomial coefficients `binom(n - 1, i)`, `0 ≤ i < n` (§4.1). -/
def binomialProduct (n : ℕ) : ℕ := ∏ i ∈ Finset.range n, (n - 1).choose i

variable {ι M N : Type*} [AddCommGroup M] [AddCommGroup N] (P : RootPairing ι ℤ M N) (b : P.Base)
  [Finite ι] [P.IsCrystallographic] [P.IsReduced]

/-- `n_{s_α β}(x) = n_β(x) - ⟨α, β^∨⟩ n_α(x)` (§0.10). For `α = β` this is `n_{-β}(x) = -n_β(x)`. -/
theorem shiftedPairing_reflectionPerm (x : M) (i j : ι) :
    shiftedPairing P b x (P.reflectionPerm i j) =
      shiftedPairing P b x j - P.pairing i j * shiftedPairing P b x i := by
  have h := two_mul_shiftedPairing P b x (P.reflectionPerm i j)
  rw [P.coroot'_reflectionPerm, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, reflection_apply,
    map_sub, map_smul, ← two_mul_shiftedPairing, ← two_mul_shiftedPairing,
    root_coroot'_eq_pairing, smul_eq_mul] at h
  linarith

/-- If `x` is dominant, then `n_β(x) > 0` for every positive root `β` (§0.10). -/
theorem shiftedPairing_pos {x : M} (hx : x ∈ dominantChamber P b) {i : ι} (hi : b.IsPos i) :
    0 < shiftedPairing P b x i :=
  add_pos_of_nonneg_of_pos (coroot'_nonneg_of_mem_posRoots P b hx ((mem_posRoots P b i).2 hi))
    (b.flip.isPos_iff.1 ((Base.isPos_flip_iff P b i).2 hi))

/-- The number `D(x)` (§4.1). A weight `x` is *admissible* over `R` if `D(x)` is a unit in `R`. -/
noncomputable def weightProduct (x : M) : ℕ :=
  ∏ i ∈ posRootsFinset P b, binomialProduct (shiftedPairing P b x i).natAbs

open scoped Classical in
/-- The number `D⁻(x)`: the factors of `D(x)` for the positive roots `β` with `n_β(x) < 0` (§4.1).
-/
noncomputable def negWeightProduct (x : M) : ℕ :=
  ∏ i ∈ posRootsFinset P b with shiftedPairing P b x i < 0,
    binomialProduct (shiftedPairing P b x i).natAbs

omit [P.IsCrystallographic] [P.IsReduced] in
/-- `D⁻(x)` divides `D(x)` (§4.1). -/
theorem negWeightProduct_dvd_weightProduct (x : M) :
    negWeightProduct P b x ∣ weightProduct P b x := by
  classical exact Finset.prod_dvd_prod_of_subset _ _ _ (Finset.filter_subset _ _)

/-- `D⁻(x) = 1` if `x` is dominant (§4.1). -/
theorem negWeightProduct_of_mem_dominantChamber {x : M} (hx : x ∈ dominantChamber P b) :
    negWeightProduct P b x = 1 := by
  classical
  refine Finset.prod_eq_one fun i hi ↦ ?_
  rw [Finset.mem_filter, mem_posRootsFinset, mem_posRoots] at hi
  exact absurd hi.2 (shiftedPairing_pos P b hx hi.1).le.not_gt

variable (R : Type*) [CommRing R]

/-- The product of the `binom(n - 1, i)` is a unit if and only if each of them is (§4.1). -/
theorem isUnit_binomialProduct_iff (n : ℕ) :
    IsUnit (binomialProduct n : R) ↔ ∀ i < n, IsUnit ((n - 1).choose i : R) := by
  simp [binomialProduct, IsUnit.prod_iff]

/-- The dot action does not change `D` (§4.1). -/
theorem weightProduct_latticeDotAction (w : P.weylGroup) (x : M) :
    weightProduct P b (latticeDotAction P b w x) = weightProduct P b x := by
  classical
  have := Fintype.ofFinite ι
  have key (y : M) : weightProduct P b y ^ 2 =
      ∏ i, binomialProduct (shiftedPairing P b y i).natAbs := by
    rw [← Finset.prod_filter_mul_prod_filter_not Finset.univ (b.IsPos ·), sq, weightProduct]
    have hpos : posRootsFinset P b = Finset.univ.filter (b.IsPos ·) := by ext; simp
    rw [hpos]
    congr 1
    refine Finset.prod_nbij' (fun i ↦ P.reflectionPerm i i) (fun i ↦ P.reflectionPerm i i)
      (by simp) (by simp) (by simp) (by simp) fun i _ ↦ ?_
    rw [shiftedPairing_reflectionPerm, P.pairing_same, ← Int.natAbs_neg]
    congr 2
    ring
  refine Nat.pow_left_injective (n := 2) two_ne_zero ?_
  simp only [key]
  refine Fintype.prod_equiv (P.weylGroupToPerm w).symm _ _ fun i ↦ ?_
  rw [← shiftedPairing_latticeDotAction P b w x, Equiv.apply_symm_apply]

omit [P.IsCrystallographic] [P.IsReduced] in
/-- `D(x)` is a unit if `(m - 1)!` is, for an integer `m ≥ 1` with `|n_β(x)| ≤ m` for all `β`
(§4.1). -/
theorem isUnit_weightProduct_of_isUnit_factorial {x : M} {m : ℕ} (hm : 1 ≤ m)
    (hx : ∀ i, b.IsPos i → |shiftedPairing P b x i| ≤ m) (h : IsUnit ((m - 1).factorial : R)) :
    IsUnit (weightProduct P b x : R) := by
  rw [weightProduct, Nat.cast_prod, IsUnit.prod_iff]
  intro i hi
  have hi' := abs_le.1 (hx i (by simpa using hi))
  refine (isUnit_binomialProduct_iff R _).2 fun j hj ↦ ?_
  exact (forall_isUnit_choose_iff R m hm).2 h _ (by omega) j (by omega)

omit [P.IsCrystallographic] [P.IsReduced] in
/-- `D⁻(x)` is a unit if `(m - 1)!` is, for an integer `m ≥ 1` with `n_β(x) ≥ -m` for all positive
roots `β` (§4.1). There is no condition on the positive values. -/
theorem isUnit_negWeightProduct_of_isUnit_factorial {x : M} {m : ℕ} (hm : 1 ≤ m)
    (hx : ∀ i, b.IsPos i → -(m : ℤ) ≤ shiftedPairing P b x i)
    (h : IsUnit ((m - 1).factorial : R)) : IsUnit (negWeightProduct P b x : R) := by
  classical
  rw [negWeightProduct, Nat.cast_prod, IsUnit.prod_iff]
  intro i hi
  rw [Finset.mem_filter, mem_posRootsFinset, mem_posRoots] at hi
  have hi' := hx i hi.1
  refine (isUnit_binomialProduct_iff R _).2 fun j hj ↦ ?_
  exact (forall_isUnit_choose_iff R m hm).2 h _ (by omega) j (by omega)

omit [P.IsCrystallographic] [P.IsReduced] in
/-- Over a field of characteristic `p`, `D(x)` is invertible if and only if every `|n_β(x)|` is `0`
or `c p ^ r` with `1 ≤ c < p` (§4.1). -/
theorem isUnit_weightProduct_iff_of_charP (k : Type*) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p]
    (x : M) : IsUnit (weightProduct P b x : k) ↔ ∀ i, b.IsPos i → shiftedPairing P b x i = 0 ∨
      ∃ c r : ℕ, 1 ≤ c ∧ c < p ∧ (shiftedPairing P b x i).natAbs = c * p ^ r := by
  rw [weightProduct, Nat.cast_prod, IsUnit.prod_iff]
  refine forall_congr' fun i ↦ ?_
  rw [mem_posRootsFinset, mem_posRoots, isUnit_binomialProduct_iff]
  refine imp_congr_right fun _ ↦ ?_
  rcases Nat.eq_zero_or_pos (shiftedPairing P b x i).natAbs with h | h
  · simp [Int.natAbs_eq_zero.1 h]
  · rw [or_iff_right (by omega), ← Nat.sub_add_cancel h,
      ← forall_isUnit_choose_iff_of_charP k p, Nat.add_sub_cancel]
    simp only [Nat.lt_succ_iff]

/-- One step of the algorithm (§4.1): if `α` is simple and `n_α(x) < 0`, then `D⁻(x)` is the product
of `D⁻(s_α • x)` and the `binom(d, i)`, `0 ≤ i ≤ d`, for `d = -n_α(x) - 1`. -/
theorem negWeightProduct_eq_mul {i : ι} (hi : i ∈ b.support) (x : M)
    (hx : shiftedPairing P b x i < 0) :
    negWeightProduct P b x = negWeightProduct P b (dotReflection P b i x) *
      binomialProduct (shiftedPairing P b x i).natAbs := by
  classical
  have h := setOf_shiftedPairing_dotReflection_neg P b hi x hx
  have h₁ : (posRootsFinset P b).filter (shiftedPairing P b (dotReflection P b i x) · < 0) =
      (((posRootsFinset P b).filter (shiftedPairing P b x · < 0)).erase i).map
        (P.reflectionPerm i).toEmbedding := by
    refine Finset.coe_injective ?_
    rw [Finset.coe_map, Finset.coe_erase, Finset.coe_filter, Finset.coe_filter]
    simp only [mem_posRootsFinset, mem_posRoots]
    exact h
  have hmem : i ∈ (posRootsFinset P b).filter (shiftedPairing P b x · < 0) := by
    simp [hx, b.isPos_of_mem_support hi]
  rw [negWeightProduct, negWeightProduct, h₁, Finset.prod_map, ← Finset.prod_erase_mul _ _ hmem]
  congr 1
  refine Finset.prod_congr rfl fun j _ ↦ ?_
  rw [Equiv.coe_toEmbedding, ← latticeDotAction_ofIdx, ← RootPairing.weylGroupToPerm_ofIdx_apply,
    shiftedPairing_latticeDotAction]

end Admissible

/-! ### Bott's theorem on `G/B⁻` (§§4.2–4.5) -/

section Bott

open TauCeti RootPairing AlgebraicGeometry CommHopfAlgCat TauCeti.CommHopfAlgCat

variable {R : Type u} [CommRing R] {H : CommHopfAlgCat.{u} R}
  [Algebra.FiniteType R H] [Algebra.Smooth R H] [ConnectedSpace (PrimeSpectrum R)] {r : ℕ}
  {P : Pinning R H r} {ι N : Type*} [AddCommGroup N]
  {Φ : RootPairing ι ℤ (ULift.{u} (Fin r) →₀ ℤ) N} {b : Φ.Base}
  [Finite ι] [Φ.IsCrystallographic] [Φ.IsReduced] (hb : IsNegativeBorel P b)

include hb

/-- *The shift* (§4.2). Let `α` be simple and `d = ⟨x, α^∨⟩ ≥ 0`, with every `binom(d, i)` a unit in
`R`. Then `R^{q+1} ind (s_α • x) ≅ R^q ind x` and `ind (s_α • x) = 0`. -/
theorem derivedInduction_dotReflection {i : ι} (hi : i ∈ b.support)
    {x : ULift.{u} (Fin r) →₀ ℤ} {d : ℕ} (hd : Φ.coroot' i x = d)
    (hR : ∀ j ≤ d, IsUnit (d.choose j : R))
    {χ ψ : GroupLike R (CommHopfAlgCat.quotient H P.borel)} (hχ : HasWeight P χ x)
    (hψ : HasWeight P ψ (dotReflection Φ b i x)) :
    (∀ q, Nonempty ((derivedInduction (restriction P.borel) (q + 1)).obj (characterComodule ψ) ≅
      (derivedInduction (restriction P.borel) q).obj (characterComodule χ))) ∧
    Limits.IsZero ((derivedInduction (restriction P.borel) 0).obj (characterComodule ψ)) := by
  sorry

/-- Bott's theorem for a singular weight `x` (§§4.2 and 4.5): if `D⁻(x)` is a unit in `R`, all
`R^q ind x` vanish. -/
theorem isZero_derivedInduction_of_singular {x : ULift.{u} (Fin r) →₀ ℤ}
    (hD : IsUnit (negWeightProduct Φ b x : R)) (hx : ∃ i, shiftedPairing Φ b x i = 0)
    {χ : GroupLike R (CommHopfAlgCat.quotient H P.borel)} (hχ : HasWeight P χ x) (q : ℕ) :
    Limits.IsZero ((derivedInduction (restriction P.borel) q).obj (characterComodule χ)) := by
  sorry

/-- Bott's theorem for a regular weight `x` (§4.5): if `D⁻(x)` is a unit in `R` and `w • x` is
dominant, then `R^q ind x` is `ind (w • x)` for `q = ℓ(w)` and zero otherwise. The length of `w` is
the number of its inversions. The isomorphism is one of representations of the group. -/
theorem derivedInduction_of_latticeDotAction_mem_dominantChamber {x : ULift.{u} (Fin r) →₀ ℤ}
    (hD : IsUnit (negWeightProduct Φ b x : R)) {w : Φ.weylGroup}
    (hw : latticeDotAction Φ b w x ∈ dominantChamber Φ b)
    {χ ψ : GroupLike R (CommHopfAlgCat.quotient H P.borel)} (hχ : HasWeight P χ x)
    (hψ : HasWeight P ψ (latticeDotAction Φ b w x)) :
    (∀ q, q ≠ (inversionsFinset Φ b w).card →
      Limits.IsZero ((derivedInduction (restriction P.borel) q).obj (characterComodule χ))) ∧
    Nonempty ((derivedInduction (restriction P.borel) (inversionsFinset Φ b w).card).obj
      (characterComodule χ) ≅
        (ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule ψ)) := by
  sorry

/-- *Dominant weights* (§4.5): `R^q ind x = 0` for `q > 0` and `x` dominant, with no condition on
`R`. -/
theorem isZero_derivedInduction_succ_of_mem_dominantChamber {x : ULift.{u} (Fin r) →₀ ℤ}
    (hx : x ∈ dominantChamber Φ b) {χ : GroupLike R (CommHopfAlgCat.quotient H P.borel)}
    (hχ : HasWeight P χ x) (q : ℕ) :
    Limits.IsZero ((derivedInduction (restriction P.borel) (q + 1)).obj (characterComodule χ)) := by
  have h : latticeDotAction Φ b 1 x = x := by simp [latticeDotAction]
  have hD : IsUnit (negWeightProduct Φ b x : R) := by
    simp [negWeightProduct_of_mem_dominantChamber Φ b hx]
  exact (derivedInduction_of_latticeDotAction_mem_dominantChamber hb hD (w := 1) (h.symm ▸ hx) hχ
    (h.symm ▸ hχ)).1 _ (by simp)

/-- `ind x` is free of finite rank over `R`, and it is zero if and only if `x` is not dominant
(§§4.3 and 4.5). -/
theorem finite_free_and_isZero_iff_induced_characterComodule {x : ULift.{u} (Fin r) →₀ ℤ}
    {χ : GroupLike R (CommHopfAlgCat.quotient H P.borel)} (hχ : HasWeight P χ x) :
    Module.Finite R ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule χ)) ∧
    Module.Free R ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule χ)) ∧
    (Limits.IsZero ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule χ)) ↔
      x ∉ dominantChamber Φ b) := by
  sorry

/-- *Minimal weights* (§4.5). Let `x` be dominant with no smaller dominant weight, for example
`x = 0`. Then the conclusion of Bott's theorem holds for every `w • x`, with no condition on `R`.
The degree is `ℓ(w⁻¹) = ℓ(w)`. -/
theorem derivedInduction_latticeDotAction_of_minimal {x : ULift.{u} (Fin r) →₀ ℤ}
    (hx : x ∈ dominantChamber Φ b) (hmin : ∀ y ∈ dominantChamber Φ b, Φ.rootLE b y x → y = x)
    (w : Φ.weylGroup) {χ ψ : GroupLike R (CommHopfAlgCat.quotient H P.borel)}
    (hχ : HasWeight P χ x) (hψ : HasWeight P ψ (latticeDotAction Φ b w x)) :
    (∀ q, q ≠ (inversionsFinset Φ b w).card →
      Limits.IsZero ((derivedInduction (restriction P.borel) q).obj (characterComodule ψ))) ∧
    Nonempty ((derivedInduction (restriction P.borel) (inversionsFinset Φ b w).card).obj
      (characterComodule ψ) ≅
        (ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule χ)) := by
  sorry

omit hb in
/-- *Sharpness in length one* (§4.5). Over a field `k` let `x` be regular, with `α` the only
positive root for which `n_α(x) < 0`. If `R¹ ind x ≅ ind (s_α • x)` as representations, then `D⁻(x)`
is invertible in `k`. -/
theorem isUnit_negWeightProduct_of_iso {k : Type u} [Field k] {H : CommHopfAlgCat.{u} k}
    [Algebra.FiniteType k H] [Algebra.Smooth k H] {P : Pinning k H r} (hb : IsNegativeBorel P b)
    {x : ULift.{u} (Fin r) →₀ ℤ} (hx : ∀ j, shiftedPairing Φ b x j ≠ 0) {i : ι}
    (hi : ∀ j, b.IsPos j ∧ shiftedPairing Φ b x j < 0 ↔ j = i)
    {χ ψ : GroupLike k (CommHopfAlgCat.quotient H P.borel)} (hχ : HasWeight P χ x)
    (hψ : HasWeight P ψ (dotReflection Φ b i x))
    (e : (derivedInduction (restriction P.borel) 1).obj (characterComodule χ) ≅
      (ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule ψ)) :
    IsUnit (negWeightProduct Φ b x : k) := by
  sorry

end Bott

/-! ## Layer 5: parabolic quotients -/

section Parabolic

open TauCeti RootPairing AlgebraicGeometry CommHopfAlgCat TauCeti.CommHopfAlgCat

variable {R : Type u} [CommRing R] {H : CommHopfAlgCat.{u} R}
  [Algebra.FiniteType R H] [Algebra.Smooth R H] [ConnectedSpace (PrimeSpectrum R)] {r : ℕ}
  {P : Pinning R H r} {ι N : Type*} [AddCommGroup N]
  {Φ : RootPairing ι ℤ (ULift.{u} (Fin r) →₀ ℤ) N} {b : Φ.Base}
  [Finite ι] [Φ.IsCrystallographic] [Φ.IsReduced] (hb : IsNegativeBorel P b)

include hb

/-- Let `Q` be a parabolic subgroup that contains `B⁻`, called `P` in the roadmap, and let `x` be
dominant for its Levi quotient. Then `R^q ind_Q^G (ind_{B⁻}^Q x) ≅ R^q ind_{B⁻}^G x` (§5.2 for
`𝒫 = G`). A smooth subgroup that contains `B⁻` is parabolic. The simple roots of the Levi quotient
are those whose root space lies in `Lie Q`. -/
theorem nonempty_derivedInduction_parabolic_iso {Q : HopfIdeal R H} (hQ : Q ≤ P.borel)
    [Algebra.Smooth R (CommHopfAlgCat.quotient H Q)] {x : ULift.{u} (Fin r) →₀ ℤ}
    (hx : ∀ i ∈ b.support, P.torus.IsPositiveRoot Q (Φ.root i) → 0 ≤ Φ.coroot' i x)
    {χ : GroupLike R (CommHopfAlgCat.quotient H P.borel)} (hχ : HasWeight P χ x) (q : ℕ) :
    Nonempty ((derivedInduction (restriction Q) q).obj
        ((ComoduleCat.inducedFunctor (quotientMapOfLe H hQ).hom.toCoalgHom).obj
          (characterComodule χ)) ≅
      (derivedInduction (restriction P.borel) q).obj (characterComodule χ)) := by
  sorry

omit hb in
/-- *Representations of higher rank* (§5.3 for the Borel subgroup). Let `k` be a field and `V` a
finite-dimensional representation of `B⁻`. If every weight `x` of `V` is singular and `D⁻(x)` is
invertible in `k`, then `R^q ind V = 0` for all `q`. In characteristic zero the condition on `D⁻(x)`
always holds. -/
theorem isZero_derivedInduction_of_forall_singular {k : Type u} [Field k]
    {H : CommHopfAlgCat.{u} k} [Algebra.FiniteType k H] [Algebra.Smooth k H] {P : Pinning k H r}
    (hb : IsNegativeBorel P b)
    (V : ComoduleCat.{u, u, u} k (CommHopfAlgCat.quotient H P.borel)) [Module.Finite k V]
    (hV : ∀ x : ULift.{u} (Fin r) →₀ ℤ,
      DiagonalizableGroup.weightSpace V (torusRestriction P) (Multiplicative.ofAdd x) ≠ ⊥ →
        (∃ i, shiftedPairing Φ b x i = 0) ∧ IsUnit (negWeightProduct Φ b x : k)) (q : ℕ) :
    Limits.IsZero ((derivedInduction (restriction P.borel) q).obj V) := by
  sorry

end Parabolic

/-! ## Layer 7: Representations with small weights -/

section Small

open TauCeti RootPairing

variable {ι M N : Type*} [AddCommGroup M] [AddCommGroup N] (P : RootPairing ι ℤ M N) (b : P.Base)
  [Finite ι] [P.IsCrystallographic] [P.IsReduced]

/-- A weight `x` is *`p`-small* if it is dominant and `n_β(x) ≤ p` for every positive root `β`
(§7.2). -/
def IsPSmall (p : ℕ) (x : M) : Prop :=
  x ∈ dominantChamber P b ∧ ∀ i, b.IsPos i → shiftedPairing P b x i ≤ p

/-- A `p`-small weight is admissible over every field of characteristic `p` (§7.2). -/
theorem IsPSmall.isUnit_weightProduct (k : Type*) [Field k] (p : ℕ) [Fact p.Prime] [CharP k p]
    {x : M} (hx : IsPSmall P b p x) : IsUnit (weightProduct P b x : k) := by
  have hp : p.Prime := Fact.out
  refine isUnit_weightProduct_of_isUnit_factorial P b k hp.one_le (fun i hi ↦ ?_) ?_
  · rw [abs_of_pos (shiftedPairing_pos P b hx.1 hi)]
    exact hx.2 i hi
  · rw [isUnit_iff_ne_zero, ne_eq, CharP.cast_eq_zero_iff k p, hp.dvd_factorial]
    have := hp.one_le
    omega

/-- A dominant weight below a `p`-small weight is `p`-small (§7.2). -/
theorem IsPSmall.of_rootLE {p : ℕ} {x y : M} (hx : IsPSmall P b p x) (hy : y ∈ dominantChamber P b)
    (hyx : P.rootLE b y x) : IsPSmall P b p y := by
  refine ⟨hy, fun i hi ↦ ?_⟩
  have : Nonempty ι := ⟨i⟩
  -- A positive root with the largest value of `n(y)` pairs nonnegatively with every simple root.
  obtain ⟨j, hj⟩ := Finite.exists_max (shiftedPairing P b y)
  have hpos (k : ι) (hk : k ∈ b.support) : 0 ≤ P.pairing k j := by
    have h := hj (P.reflectionPerm k j)
    rw [shiftedPairing_reflectionPerm] at h
    exact nonneg_of_mul_nonneg_left (by linarith)
      (shiftedPairing_pos P b hy (b.isPos_of_mem_support hk))
  have hj' : b.IsPos j := by
    by_contra h
    have h₁ := shiftedPairing_pos P b hy ((isPos_reflectionPerm_self_iff_mem_negRoots P b j).2
      ((mem_negRoots P b j).2 h))
    have h₂ := shiftedPairing_pos P b hy hi
    rw [shiftedPairing_reflectionPerm, P.pairing_same] at h₁
    linarith [hj i]
  obtain ⟨f, hf⟩ := (mem_posRootCone P b).1 ((P.rootLE_iff_sub_mem_posRootCone b).1 hyx)
  have h₃ : 0 ≤ P.coroot' j (x - y) := by
    rw [hf, map_sum]
    refine Finset.sum_nonneg fun k hk ↦ ?_
    rw [map_nsmul, root_coroot'_eq_pairing]
    exact nsmul_nonneg (hpos k hk) _
  have h₄ := hx.2 j hj'
  have h₅ := hj i
  rw [map_sub] at h₃
  simp only [shiftedPairing] at h₄ h₅ ⊢
  linarith

/-- The inequality behind the bound `p ≥ dim V` (§7.3). Let the root system be irreducible and let
`x` be dominant and not orthogonal to all coroots. Then `⟨x + ρ, β^∨⟩ ≤ 1 + ∑_{γ > 0} ⟨x, γ^∨⟩` for
every positive root `β`. The right side is a lower bound for `dim ∇(x)`. Irreducibility is stated by
components, because `RootPairing.IsIrreducible` never holds over `ℤ`. -/
theorem shiftedPairing_le_one_add_sum [Subsingleton P.Component] {x : M}
    (hx : x ∈ dominantChamber P b) (hx' : ∃ i, P.coroot' i x ≠ 0) (i : ι) (hi : b.IsPos i) :
    shiftedPairing P b x i ≤ 1 + ∑ j ∈ posRootsFinset P b, P.coroot' j x := by
  sorry

end Small

section SmallRepresentations

open TauCeti RootPairing AlgebraicGeometry CommHopfAlgCat TauCeti.CommHopfAlgCat

variable {r : ℕ} {ι N : Type*} [AddCommGroup N]
  {Φ : RootPairing ι ℤ (ULift.{u} (Fin r) →₀ ℤ) N} {b : Φ.Base}
  [Finite ι] [Φ.IsCrystallographic] [Φ.IsReduced]

section Field

variable {k : Type u} [Field k] {H : CommHopfAlgCat.{u} k} [Algebra.FiniteType k H]
  [Algebra.Smooth k H] {P : Pinning k H r} (hb : IsNegativeBorel P b)
  {x : ULift.{u} (Fin r) →₀ ℤ} {χ : GroupLike k (CommHopfAlgCat.quotient H P.borel)}

include hb

/-- The top cohomology is a Weyl module (§7.1): for `x` dominant and `w₀` the longest element,
`R^N ind (w₀ • x)` is the dual of `ind (-w₀ x)`, where `N` is the number of positive roots. Here `x`
need not be admissible. The representation `ind (-w₀ x)` is finite-dimensional by
§4.5. -/
theorem nonempty_derivedInduction_top_iso_dual (hx : x ∈ dominantChamber Φ b) {w₀ : Φ.weylGroup}
    (hw₀ : ∀ i, b.IsPos i → ¬ b.IsPos (Φ.weylGroupToPerm w₀ i))
    {ψ : GroupLike k (CommHopfAlgCat.quotient H P.borel)}
    (hχ : HasWeight P χ (latticeDotAction Φ b w₀ x))
    (hψ : HasWeight P ψ (-(w₀ • x))) [Module.Finite k
      ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule ψ))] :
    letI := Comodule.dual k H
      ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule ψ))
    Nonempty ((derivedInduction (restriction P.borel) (posRootsFinset Φ b).card).obj
      (characterComodule χ) ≅ .of k H (Module.Dual k
        ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule ψ)))) := by
  sorry

/-- If `x` is dominant and admissible over the field `k`, the representation `ind x` is simple
(§7.1). The roadmap proves that it is absolutely simple. -/
theorem isSimpleOrder_subcomodule_induced (hx : x ∈ dominantChamber Φ b)
    (hD : IsUnit (weightProduct Φ b x : k)) (hχ : HasWeight P χ x) :
    IsSimpleOrder (Subcomodule k H
      ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule χ))) := by
  sorry

/-- The lower bound `1 + ∑_{β > 0} ⟨x, β^∨⟩ ≤ dim ind x` for a dominant weight `x` (§7.3). -/
theorem one_add_sum_le_finrank_induced (hx : x ∈ dominantChamber Φ b) (hχ : HasWeight P χ x) :
    1 + ∑ j ∈ posRootsFinset Φ b, Φ.coroot' j x ≤ (Module.finrank k
      ((ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule χ)) : ℤ) := by
  sorry

end Field

attribute [local instance] Abelian.hasFiniteBiproducts in
/-- *Decomposition over a local ring* (§7.2). Let `V` be a representation on a free module of finite
rank. Suppose that every dominant weight below a dominant weight of `V` is admissible. Then `V` is a
finite direct sum of representations `ind x` with `x` dominant. This contains the cases of a field
and of a discrete valuation ring (§7.3). Over a general base the multiplicities are vector bundles.
-/
theorem exists_iso_biproduct_induced {R : Type u} [CommRing R] [IsLocalRing R]
    {H : CommHopfAlgCat.{u} R} [Algebra.FiniteType R H] [Algebra.Smooth R H]
    {P : Pinning R H r} (hb : IsNegativeBorel P b)
    (V : ComoduleCat.{u, u, u} R H) [Module.Finite R V] [Module.Free R V]
    (hV : ∀ x ∈ dominantChamber Φ b, DiagonalizableGroup.weightSpace V
        P.torus.coordinateMap.hom.toCoalgHom (Multiplicative.ofAdd x) ≠ ⊥ →
      ∀ y ∈ dominantChamber Φ b, Φ.rootLE b y x → IsUnit (weightProduct Φ b y : R)) :
    ∃ (n : ℕ) (χ : Fin n → GroupLike R (CommHopfAlgCat.quotient H P.borel)),
      (∀ j, ∃ x ∈ dominantChamber Φ b, HasWeight P (χ j) x) ∧
      Nonempty (V ≅ ⨁ fun j ↦
        (ComoduleCat.inducedFunctor (restriction P.borel)).obj (characterComodule (χ j))) := by
  sorry

end SmallRepresentations

/-! ## Checks -/

section Checks

open TauCeti RootPairing

/-- §1.4: in characteristic `2` all `binom(3, i)` are invertible, although `3! = 0`, and
`binom(2, 1)` is not. -/
example : (∀ i ≤ 3, IsUnit (Nat.choose 3 i : ZMod 2)) ∧
    ¬ ∀ i ≤ 2, IsUnit (Nat.choose 2 i : ZMod 2) := by
  simp only [isUnit_iff_ne_zero]
  decide

/-- §4.1: `binomialProduct 3 = 2` and `binomialProduct 4 = 9`. For `SL₂` these are the numbers `D`
of the weights `2` and `3`. So in characteristic `2` the second is admissible and the first is
not. -/
example : binomialProduct 3 = 2 ∧ binomialProduct 4 = 9 := by decide

variable {ι M N : Type*} [AddCommGroup M] [AddCommGroup N] (P : RootPairing ι ℤ M N) (b : P.Base)
  [Finite ι] [P.IsCrystallographic] [P.IsReduced]

omit [Finite ι] [P.IsCrystallographic] [P.IsReduced] in
/-- §4.1: `s_α • 0 = -α` for `α` simple. No half sum of roots is needed. -/
theorem dotReflection_zero {i : ι} (hi : i ∈ b.support) : dotReflection P b i 0 = -P.root i := by
  simp [dotReflection, shiftedPairing_of_mem_support P b hi]

/-- §0.10: `n_β(0)` is the height of the coroot and not of the root. In type `B₂` let `α` be the
long simple root and `β` the short one. The short root `γ = α + β` has height `2`, but
`γ^∨ = 2 α^∨ + β^∨`, so `n_γ(0) = 3`. -/
example {i j k : ι} (hi : i ∈ b.support) (hj : j ∈ b.support)
    (hk : P.root k = P.root i + P.root j) (hk' : P.coroot k = 2 • P.coroot i + P.coroot j) :
    b.height k = 2 ∧ shiftedPairing P b 0 k = 3 := by
  have h₁ := b.height_add_zsmul (i := i) (j := j) (k := k) (z := 1) (by rw [hk, one_smul])
  have h₂ := b.flip.height_add_zsmul (i := j) (j := i) (k := k) (z := 2) (by
    -- The roots of `P.flip` are the coroots of `P`, by definition.
    change P.coroot k = P.coroot j + (2 : ℤ) • P.coroot i
    rw [hk']
    module)
  have hi' : b.flip.height i = 1 := b.flip.height_one_of_mem_support hi
  have hj' : b.flip.height j = 1 := b.flip.height_one_of_mem_support hj
  rw [b.height_one_of_mem_support hi, b.height_one_of_mem_support hj] at h₁
  rw [hi', hj'] at h₂
  simp [shiftedPairing, h₁, h₂]

open AlgebraicGeometry TauCeti.AlgebraicGeometry TauCeti.AlgebraicGeometry.ProjectiveBundles in
/-- §1.1: `𝒪(-1)` on a bundle of projective lines has no direct images. -/
example {Y : Scheme.{u}} (W : FiniteLocallyFreeSheaf.FixedRank Y 2) (q : ℕ) :
    Limits.IsZero (((projectiveBundle.projection Y W.obj.obj).higherDirectImage q).obj
      (projectiveBundle.twistingSheaf Y W.obj.obj (-1)).obj) :=
  (hasFiberDegree_twistingSheaf W (-1)).isZero_higherDirectImage q

/-- `B⁻` against `B⁺`: the Borel subgroup in Tau Ceti's standard pinning of `GL_{r+1}` is upper
triangular, with the roots `ε_i - ε_j` for `i < j`. In `IsNegativeBorel` it needs the base opposite
to the usual one, for which a weight is dominant if its entries increase. -/
example {R : Type u} [CommRing R] [Nontrivial R] [ConnectedSpace (PrimeSpectrum R)] (r : ℕ)
    (p : GeneralLinear.DiagonalRootIndex.{u} (r + 1)) :
    (GeneralLinear.standardPinning R r).torus.IsPositiveRoot
        (GeneralLinear.standardPinning R r).borel
        ((GeneralLinear.diagonalRootDatum (r + 1)).root p) ↔ p.val.1.down < p.val.2.down := by
  rw [GeneralLinear.standardPinning_torus, GeneralLinear.standardPinning_borel]
  exact GeneralLinear.isPositiveRoot_diagonalRoot_iff_lt p

variable {R : Type u} [CommRing R] {H : CommHopfAlgCat.{u} R} [Algebra.FiniteType R H]
  [Algebra.Smooth R H] [ConnectedSpace (PrimeSpectrum R)] {r : ℕ} {G : Pinning R H r}
  {N' : Type*} [AddCommGroup N'] {Φ : RootPairing ι ℤ (ULift.{u} (Fin r) →₀ ℤ) N'} {b' : Φ.Base}
  [Φ.IsCrystallographic] [Φ.IsReduced]

/-- §4.5: `R¹ ind (-α) ≅ ind 0` for `α` simple, over every `R`. With `B⁺` in place of `B⁻`, or with
the opposite sign in the shift, the weight on the left would be `α`. -/
example (hb : IsNegativeBorel G b') {i : ι} (hi : i ∈ b'.support)
    {χ ψ : GroupLike R (CommHopfAlgCat.quotient H G.borel)} (hχ : HasWeight G χ 0)
    (hψ : HasWeight G ψ (-Φ.root i)) :
    Nonempty ((derivedInduction (restriction G.borel) 1).obj (characterComodule ψ) ≅
      (derivedInduction (restriction G.borel) 0).obj (characterComodule χ)) :=
  (derivedInduction_dotReflection hb hi (d := 0) (by simp) (by simp) hχ
    (by rwa [dotReflection_zero Φ b' hi])).1 0

end Checks

end TauCetiRoadmap.HomogeneousBorelWeilBott
