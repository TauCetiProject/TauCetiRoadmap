module

public import Mathlib.GroupTheory.Exponent
public import Mathlib.RepresentationTheory.Homological.ContCohomology.Sha
public import TauCeti.AlgebraicGeometry.AbelianVariety.Hom.BaseChange
public import TauCeti.RepresentationTheory.Homological.ContCohomology.SmoothDiscrete.Basic
public import TauCeti.NumberTheory.NumberField.Global.Places.Completion
public import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.NumberField
public import TauCeti.AlgebraicGeometry.EllipticCurve.Scheme.AbelianVariety
public import TauCeti.RepresentationTheory.Homological.ContCohomology.Functoriality
public import TauCeti.Algebra.Module.Torsion.TateModule
public import TauCeti.AlgebraicGeometry.AbelianVariety.End.Basic
public import TauCeti.AlgebraicGeometry.LineBundle.Ample
public import TauCeti.AlgebraicGeometry.PicardFunctor.Mumford

/-!
# Torsor points and pairing increments for Tate–Shafarevich classes: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few
definitions their statements need: the discrete Galois module of geometric points of a Tau Ceti
abelian variety and its Tate–Shafarevich group over all places (the carrier of
SelmerIwasawaCohomology §2.12a), the group of rational points, simplicity in the sense of
AbelianSchemesAndArithmeticModuli §A6.4 and geometric simplicity in the sense of SatoTateGroups
§8.3, symmetric principal polarisations through the pinned Mumford family into the rigidified
Picard functor, the five finiteness predicates of README 2.1, and the `p^∞` Selmer group in the
form of README 3.4(b).

In README order:

* README 1.4: for an abelian variety over a number field, Ш is finite exactly when it has finite
  exponent;
* README 2.1 and 2.2: the predicates (i) finiteness of every Ш, (ii) finite exponent of every Ш,
  (iii) the period bound for geometrically simple abelian varieties, (iv) the period bound for
  those with a symmetric principal polarisation and (v) the persistence form, and their
  equivalence;
* README 3.1(a): for an elliptic curve over a number field, Tau Ceti's Ш is finite exactly when it
  has finite exponent, exactly when Ш of the associated abelian variety is finite; README 3.1(b),
  finiteness given the period bound, follows from this and the equivalence of README 2.2 and is
  not restated;
* README 3.2(b): given the period bound, the `ℤ_p`-corank of the `p^∞` Selmer group, read as the
  rank of its Tate module, is the rank of the group of rational points.

The pinned Tau Ceti has no dual abelian variety, so the principal polarisations of README 2.1(iv)
and (v) are not written as isomorphisms `φ_L : A ≅ A^∨`. They are stated through the Mumford
family `TauCeti.GroupScheme.mumfordPicardMap`, the map from the points of `A` to its rigidified
Picard functor that underlies `φ_L`: for ample `L`, `φ_L` is an isomorphism exactly when this
family is injective on `T`-points for every `T` (README 2.1).

Not statable at the pins:

* README 3.2(a), (c) and (d): they are statements about the Kummer map
  `A(K) ⊗ ℚ_p/ℤ_p → Sel_(p^∞)(A/K)` and the finite-level Selmer groups `Sel_n(A/K)`, which rest on
  the Kummer connecting map of the points of an abelian variety; the pinned Tau Ceti has it for
  Weierstrass curves only.
-/
@[expose] public section

noncomputable section

namespace TauCetiRoadmap.TorsorPointsAndPairingIncrementsForTateShafarevichClasses

universe u

open CategoryTheory AlgebraicGeometry TauCeti.AlgebraicGeometry Opposite
open scoped MonObj

/-! ## Conventions: geometric points and the Galois module -/

/-- `Spec K̄` as a scheme over `Spec K`, for `K̄ = AlgebraicClosure K`. -/
abbrev specClosure (K : Type u) [Field K] : Over (Spec (CommRingCat.of K)) :=
  Over.mk (Spec.map (CommRingCat.ofHom (algebraMap K (AlgebraicClosure K))))

/-- The automorphism `Spec σ` of `Spec K̄` over `Spec K` induced by an element `σ` of the absolute
Galois group `G_K = Field.absoluteGaloisGroup K`. -/
def specGalois {K : Type u} [Field K] (σ : Field.absoluteGaloisGroup K) :
    specClosure K ⟶ specClosure K :=
  (algSpec (CommRingCat.of K)).map (CommAlgCat.ofHom
      (AlgEquiv.toAlgHom (σ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K))).op

/-- The geometric points `A(K̄)` of an abelian variety `A` over `K`: the morphisms
`Spec K̄ → A` over `Spec K`, written additively, with the group law of `A`
(HeightsRationalPointsAndObstructions §1.0a, over `L = K̄`). This carrier, `specClosure`,
`specGalois` and the instances below are adapted from the statement file `ShaAV.lean` of OAI26CC. -/
def GeometricPoints {K : Type u} [Field K] (A : AbelianVariety K) : Type u :=
  Additive (specClosure K ⟶ A.toOver)

namespace GeometricPoints

variable {K : Type u} [Field K] (A : AbelianVariety K)

/-- The group law of `A` on geometric points, commutative by rigidity. -/
instance : AddCommGroup (GeometricPoints A) := by unfold GeometricPoints; infer_instance

/-- The geometric points carry the discrete topology. -/
instance : TopologicalSpace (GeometricPoints A) := ⊥

/-- The topology on geometric points is discrete. -/
instance : DiscreteTopology (GeometricPoints A) := ⟨rfl⟩

/-- The Galois action `σ · P = P ∘ Spec σ` on geometric points: `σ` acts on the coordinates of a
point. It is a left action by group automorphisms. -/
instance : DistribMulAction (Field.absoluteGaloisGroup K) (GeometricPoints A) where
  smul σ P := Additive.ofMul (specGalois σ ≫ Additive.toMul P)
  one_smul P := by
    have h : specGalois (1 : Field.absoluteGaloisGroup K) = 𝟙 _ := by
      unfold specGalois
      exact (algSpec (CommRingCat.of K)).map_id _
    change Additive.ofMul (specGalois 1 ≫ Additive.toMul P) = P
    rw [h, Category.id_comp]
    rfl
  mul_smul σ τ P := by
    have h : specGalois (σ * τ) = specGalois σ ≫ specGalois τ :=
      (algSpec (CommRingCat.of K)).map_comp
        (CommAlgCat.ofHom (AlgEquiv.toAlgHom (σ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K))).op
        (CommAlgCat.ofHom (AlgEquiv.toAlgHom (τ : AlgebraicClosure K ≃ₐ[K] AlgebraicClosure K))).op
    change Additive.ofMul (specGalois (σ * τ) ≫ Additive.toMul P) =
      Additive.ofMul (specGalois σ ≫ specGalois τ ≫ Additive.toMul P)
    rw [h, Category.assoc]
  smul_zero σ := by
    change Additive.ofMul (specGalois σ ≫ (1 : specClosure K ⟶ A.toOver)) = Additive.ofMul 1
    rw [MonObj.comp_one]
  smul_add σ P Q := by
    change Additive.ofMul (specGalois σ ≫ (Additive.toMul P * Additive.toMul Q)) =
      Additive.ofMul ((specGalois σ ≫ Additive.toMul P) * (specGalois σ ≫ Additive.toMul Q))
    rw [MonObj.comp_mul]

end GeometricPoints

/-- The discrete Galois module `A(K̄)` as a topological representation of `G_K` over `ℤ`. Every
geometric point is defined over a finite extension of `K`, so the action is smooth; this is a
property of the module, not part of its construction. -/
def galoisModule {K : Type u} [Field K] (A : AbelianVariety K) :
    TopRep.{u} ℤ (Field.absoluteGaloisGroup K) :=
  TauCeti.ofDiscreteModule ℤ (Field.absoluteGaloisGroup K) (GeometricPoints A)

/-- The Tate–Shafarevich group `Ш(A/K)` of an abelian variety over a number field: the classes of
`H¹(G_K, A(K̄))` whose restriction to the completion at every place, finite and infinite, vanishes
(SelmerIwasawaCohomology §2.12a, with Mathlib's `ContinuousCohomology.tateShafarevich` and the
completions `TauCeti.GlobalNumberFields.Place.Completion`). -/
def sha {K : Type u} [Field K] [NumberField K] (A : AbelianVariety K) :
    AddSubgroup (continuousCohomology (k := ℤ) (G := Field.absoluteGaloisGroup K) 1
      (galoisModule A)) :=
  ContinuousCohomology.tateShafarevich (K := K) (TauCeti.GlobalNumberFields.Place.Completion (K := K))
    (galoisModule A) 1

/-- The rational points `A(K)` of an abelian variety `A` over `K`: the morphisms `Spec K → A` over
`Spec K`, written additively (HeightsRationalPointsAndObstructions §1.0a, over `L = K`). -/
def RationalPoints {K : Type u} [Field K] (A : AbelianVariety K) : Type u :=
  Additive (Over.mk (Spec.map (CommRingCat.ofHom (algebraMap K K))) ⟶ A.toOver)

/-- The group law of `A` on rational points. -/
instance {K : Type u} [Field K] (A : AbelianVariety K) : AddCommGroup (RationalPoints A) := by
  unfold RationalPoints; infer_instance

/-! ## Layer 1: Exponent bounds for Tate–Shafarevich groups -/

/-- README 1.4: for an abelian variety over a number field, `Ш(A/k)` is finite exactly when some
`N ≥ 1` kills it. The input is the finiteness of every `Ш(A/k)[n]`, `n ≥ 1`
(SelmerIwasawaCohomology §2.12a). OAI26TSF, the paragraph after Theorem 1.1, p. 1. -/
theorem finite_sha_iff_exponentExists {k : Type u} [Field k] [NumberField k]
    (A : AbelianVariety k) : Finite (sha A) ↔ AddMonoid.ExponentExists (sha A) := by
  sorry

/-! ## Layer 2: The reduction to geometrically simple principally polarised varieties -/

/-- Simplicity of an abelian variety (AbelianSchemesAndArithmeticModuli §A6.4): `A` is not
zero-dimensional, and every abelian subvariety of `A`, a homomorphism `i : B ⟶ A` whose scheme
morphism is a closed immersion, is zero-dimensional or an isomorphism. -/
def IsSimple {K : Type u} [Field K] (A : AbelianVariety K) : Prop :=
  A.dim ≠ 0 ∧ ∀ (B : AbelianVariety K) (i : B ⟶ A),
    IsClosedImmersion (AbelianVariety.Hom.toSchemeHom i) → B.dim = 0 ∨ IsIso i

/-- Geometric simplicity: the base change to the algebraic closure is simple. Over a field of
characteristic zero this is the predicate of SatoTateGroups §8.3; the statements below use it
over number fields only. -/
def IsGeomSimple {K : Type u} [Field K] (A : AbelianVariety K) : Prop :=
  IsSimple (A.baseChange (AlgebraicClosure K))

/-- README 2.1(i), finiteness: `Ш(A/k)` is finite for every abelian variety `A` over every number
field `k` in the universe `u`; HeightsRationalPointsAndObstructions §6.5 states this conjecture. -/
def ShaFiniteness : Prop :=
  ∀ (k : Type u) [Field k] [NumberField k] (A : AbelianVariety k), Finite (sha A)

/-- README 2.1(ii), the exponent bound: `Ш(A/k)` has finite exponent for every abelian variety `A`
over every number field `k` in the universe `u`. -/
def ShaExponentBound : Prop :=
  ∀ (k : Type u) [Field k] [NumberField k] (A : AbelianVariety k),
    AddMonoid.ExponentExists (sha A)

/-- README 2.1(iii), the period bound: `Ш(X/F)` has finite exponent for every geometrically simple
abelian variety `X` over every number field `F` in the universe `u`. -/
def PeriodBound : Prop :=
  ∀ (F : Type u) [Field F] [NumberField F] (X : AbelianVariety F), IsGeomSimple X →
    AddMonoid.ExponentExists (sha X)

/-- A line bundle `L` on `A` defines a symmetric principal polarisation (README 2.1 and the
Conventions): `L` is ample, `[−1]^*L ≅ L`, and the Mumford family of `L` is injective on
`T`-points for every scheme `T` over `K`. The Mumford family is the natural transformation from the
points of `A` to its Picard functor rigidified along the unit sending `a : T ⟶ A` to the normalised
class of `t_a^*L_T ⊗ L_T⁻¹`; it underlies the Mumford map `φ_L : A → A^∨` of
AbelianSchemesAndArithmeticModuli §A2.3. For ample `L` the map `φ_L` is an isogeny, and the
injectivity says that its kernel `K(L)` is trivial, that is, that `φ_L` is an isomorphism. -/
def IsSymmetricPrincipal {K : Type u} [Field K] {A : AbelianVariety K}
    (L : InvertibleSheaf A.toScheme) : Prop :=
  (LineBundleClass.mk L).IsAmple ∧
    LineBundleClass.pullback (AbelianVariety.Hom.toSchemeHom (A.mulBy (-1)))
      (LineBundleClass.mk L) = LineBundleClass.mk L ∧
    ∀ T : Over (Spec (CommRingCat.of K)),
      Function.Injective ((TauCeti.GroupScheme.mumfordPicardMap (G := A.toOver) L).app (op T))

/-- README 2.1(iv), the principally polarised period bound: `Ш(X/F)` has finite exponent for every
geometrically simple abelian variety `X` over every number field `F` in the universe `u` that
carries a line bundle over `F` defining a symmetric principal polarisation. -/
def PrincipalPeriodBound : Prop :=
  ∀ (F : Type u) [Field F] [NumberField F] (X : AbelianVariety F) (L : InvertibleSheaf X.toScheme),
    IsGeomSimple X → IsSymmetricPrincipal L → AddMonoid.ExponentExists (sha X)

/-- README 2.1(v), the persistence form: for every geometrically simple abelian variety `X` over a
number field `F` in the universe `u` that carries a line bundle over `F` defining a symmetric
principal polarisation, there is a finite extension `F′` of `F` (a number field that is an
`F`-algebra) with `Ш(X_{F′}/F′)` finite. Equivalently, no such `X` has infinite Tate–Shafarevich
group over every finite extension of `F`. -/
def NoPersistentInfiniteSha : Prop :=
  ∀ (F : Type u) [Field F] [NumberField F] (X : AbelianVariety F) (L : InvertibleSheaf X.toScheme),
    IsGeomSimple X → IsSymmetricPrincipal L →
      ∃ (F' : Type u) (_ : Field F') (_ : NumberField F') (_ : Algebra F F'),
        Finite (sha (X.baseChange F'))

/-- README 2.2: finiteness of every Tate–Shafarevich group, finite exponent of every
Tate–Shafarevich group, the period bound for geometrically simple abelian varieties, the period
bound for those among them with a symmetric principal polarisation, and the persistence form are
equivalent, in every universe. OAI26TSF, Lemma 1.3 and its proof, p. 3. -/
theorem shaFiniteness_tfae :
    List.TFAE [ShaFiniteness.{u}, ShaExponentBound.{u}, PeriodBound.{u},
      PrincipalPeriodBound.{u}, NoPersistentInfiniteSha.{u}] := by
  sorry

/-! ## Layer 3: Descent at prime powers and consequences of the period bound -/

/-- README 3.1(a): for an elliptic curve over a number field, Tau Ceti's `Ш(W/K)` is finite
exactly when it has finite exponent, exactly when the Tate–Shafarevich group of the abelian
variety `W.toAbelianVariety` is finite. -/
theorem weierstrass_sha_tfae {K : Type u} [Field K] [NumberField K] (W : WeierstrassCurve K)
    [W.IsElliptic] :
    List.TFAE [Finite W.sha, AddMonoid.ExponentExists W.sha,
      Finite (sha W.toAbelianVariety)] := by
  sorry

/-- The `p`-primary torsion `A[p^∞]` of the geometric points. -/
abbrev primaryPoints {K : Type u} [Field K] (A : AbelianVariety K) (p : ℕ) :
    AddSubgroup (GeometricPoints A) :=
  AddCommGroup.primaryComponent (GeometricPoints A) p

namespace primaryPoints

variable {K : Type u} [Field K] (A : AbelianVariety K) (p : ℕ)

/-- The Galois action preserves `A[p^∞]`: an automorphism of the group of geometric points
preserves orders. -/
instance : DistribMulAction (Field.absoluteGaloisGroup K) (primaryPoints A p) where
  smul σ x := ⟨σ • (x : GeometricPoints A), by
    obtain ⟨k, hk⟩ := AddCommGroup.mem_primaryComponent.mp x.2
    exact AddCommGroup.mem_primaryComponent.mpr ⟨k, by rw [smul_comm, hk, smul_zero]⟩⟩
  one_smul x := Subtype.ext (one_smul _ (x : GeometricPoints A))
  mul_smul σ τ x := Subtype.ext (mul_smul σ τ (x : GeometricPoints A))
  smul_zero σ := Subtype.ext (smul_zero σ)
  smul_add σ x y := Subtype.ext (smul_add σ (x : GeometricPoints A) y)

end primaryPoints

/-- The inclusion `A[p^∞] → A(K̄)` of discrete Galois modules. -/
def primaryInclusion {K : Type u} [Field K] (A : AbelianVariety K) (p : ℕ) :
    TauCeti.ofDiscreteModule ℤ (Field.absoluteGaloisGroup K) (primaryPoints A p) ⟶ galoisModule A :=
  TauCeti.ofDiscreteModuleMap (primaryPoints A p).subtype.toIntLinearMap (fun _ _ => rfl)

/-- The `p^∞` Selmer group `Sel_(p^∞)(A/K)`: the classes of `H¹(G_K, A[p^∞])` whose image in
`H¹(G_K, A(K̄))` lies in `Ш(A/K)`, that is, whose restriction to the completion at every place
vanishes in the cohomology of `A` (README 3.4(b)). -/
def pSelmer {K : Type u} [Field K] [NumberField K] (A : AbelianVariety K) (p : ℕ) :
    AddSubgroup (continuousCohomology (k := ℤ) (G := Field.absoluteGaloisGroup K) 1
      (TauCeti.ofDiscreteModule ℤ (Field.absoluteGaloisGroup K) (primaryPoints A p))) :=
  (sha A).comap (TauCeti.ContinuousCohomology.coeffMap (primaryInclusion A p) 1).hom.toAddMonoidHom

/-- README 3.2(b), through the Tate module: if the period bound holds in the universe of `K`, then
for every abelian variety `A` over the number field `K` and every prime `p`, the `ℤ_p`-rank of the
Tate module of `Sel_(p^∞)(A/K)`, which is the `ℤ_p`-corank of `Sel_(p^∞)(A/K)`, equals the rank
of `A(K)`. OAI26TSF, Corollary 1.8, p. 14. -/
theorem finrank_tateModule_pSelmer_of_periodBound (h : PeriodBound.{u}) {K : Type u} [Field K]
    [NumberField K] (A : AbelianVariety K) (p : ℕ) [Fact p.Prime] :
    Module.finrank ℤ_[p] (TauCeti.TateModule p (pSelmer A p)) =
      Module.finrank ℤ (RationalPoints A) := by
  sorry

end TauCetiRoadmap.TorsorPointsAndPairingIncrementsForTateShafarevichClasses
