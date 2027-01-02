module

public import Mathlib.AlgebraicGeometry.Morphisms.FlatRank
public import TauCeti.AlgebraicGeometry.AbelianScheme.AbelianVariety
public import TauCeti.AlgebraicGeometry.Cohomology.Module.Base
public import TauCeti.AlgebraicGeometry.Frobenius.Twist
public import TauCeti.AlgebraicGeometry.LineBundle.Functoriality
public import TauCeti.CategoryTheory.Monoidal.Cartesian.CommGrp

/-!
# Abelian duality and lifting, part I: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions their
statements need, all with real bodies on native carriers: groups over a base `S` are group objects
of Mathlib's `Over S`, whose cartesian monoidal structure is the fibre product over `S`; abelian
schemes and abelian varieties are Tau Ceti's `AbelianScheme` and `AbelianVariety`; line-bundle
classes are Tau Ceti's `LineBundleClass` with its pullback; cohomology is Tau Ceti's
`Scheme.Modules.Cohomology`; Frobenius twists and the iterated relative Frobenius are Tau Ceti's.

Headline theorems stated here (README section, Lean name):

* 1.2, `finrank_cohomology_one_eq_dim`: `h¹(A, O_A) = dim A` for every abelian variety over a field.
* 2.4, the dual over a field, through the universality of 2.4 (characterisation), which for a
  biadditive class is duality: `exists_dual` ((existence), (pair), (dim) and (universal)),
  `isUniversalPairing_swap` ((swap)), `exists_polarisation` ((polar)) and
  `isUniversalPairing_of_baseChange` ((descent)); on `IsBiadditive` and `pairingBaseChange` (1.1 (b)),
  `fibreAt` (Conventions) and `IsUniversalPairing` (2.4).
* 3.5 (b′), `exists_verschiebung_adjunction`, and 3.5 (c′), `exists_verschiebung_isogeny`: the
  adjunction of Frobenius and Verschiebung for a biadditive class, and the degree `p^(ng)` of the
  Verschiebung of an abelian scheme of relative dimension `g`, over every base of characteristic `p`.
* 3.7 (b), `isClopen_dualityLocus`: the duality locus of a biadditive class on two abelian schemes is
  open and closed, and over it every base change is a dual pair (`IsDualPair`, 1.1 (b)).

Not statable at the pins, with the carrier each lacks:

* 3.6 (e), the two extension criteria: biextensions of commutative group schemes by `𝔾_m`, data made of
  a line bundle with two partial composition laws (AbelianSchemesAndArithmeticModuli §A2.12), and their
  row extensions, commutative group schemes realising the frames of a line bundle as a
  `𝔾_m`-torsor. The pins have line-bundle classes and the frame torsor of an invertible sheaf, not
  these structures.
* 2.4 (comparison), and the last clause of 1.1 (e): the dual abelian scheme `A^∨` with its Poincaré
  bundle and dual homomorphisms (AbelianSchemesAndArithmeticModuli §A2.2), absent at the pins.

Abelian schemes are commutative (AbelianSchemesAndArithmeticModuli §A1.2 (2)); the statements that
use the commutative group structure take it as the instance argument `IsCommMonObj`. No weakened
substitute, bounded stand-in or data definition is stated in place of a statement that is not
statable.
-/

@[expose] public section

open CategoryTheory Limits MonoidalCategory CartesianMonoidalCategory AlgebraicGeometry
open scoped MonObj

universe u

namespace TauCetiRoadmap.AbelianDualityAndLifting

open TauCeti.AlgebraicGeometry

noncomputable section

/-! ## Layer 1: Groups over a base, pairings and `h¹` -/

/-- **1.1 (b).** A class `P` on `G ×_S H` is biadditive: `P(x + x′, y) = P(x, y) + P(x′, y)` and
`P(x, y + y′) = P(x, y) + P(x, y′)`, written for the universal sections, that is
`(m × 1)^* P = p₁₃^* P + p₂₃^* P` on `G ×_S G ×_S H` and `(1 × m)^* P = p₁₂^* P + p₁₃^* P` on
`G ×_S H ×_S H`, line-bundle classes being written multiplicatively. -/
def IsBiadditive {S : Scheme.{u}} {G H : Over S} [GrpObj G] [GrpObj H]
    (P : LineBundleClass (G ⊗ H).left) : Prop :=
  LineBundleClass.pullback (μ[G] ▷ H).left P =
      LineBundleClass.pullback (fst G G ▷ H).left P *
        LineBundleClass.pullback (snd G G ▷ H).left P ∧
    LineBundleClass.pullback (G ◁ μ[H]).left P =
      LineBundleClass.pullback (G ◁ fst H H).left P *
        LineBundleClass.pullback (G ◁ snd H H).left P

/-- **1.1 (b).** The base change `P_T` of a class `P` on `G ×_S H` along `u : T ⟶ S`: its pullback
along the morphism `G_T ×_T H_T ⟶ G ×_S H` whose components are the projections `G_T ⟶ G` and
`H_T ⟶ H`, the counit of the adjunction `Over.map u ⊣ Over.pullback u`. -/
def pairingBaseChange {S T : Scheme.{u}} (u : T ⟶ S) {G H : Over S}
    (P : LineBundleClass (G ⊗ H).left) :
    LineBundleClass ((Over.pullback u).obj G ⊗ (Over.pullback u).obj H).left :=
  LineBundleClass.pullback
    (lift ((Over.map u).map (fst _ _) ≫ (Over.mapPullbackAdj u).counit.app G)
      ((Over.map u).map (snd _ _) ≫ (Over.mapPullbackAdj u).counit.app H)).left P

/-- **Conventions.** The abelian variety over a field `K` obtained from an abelian scheme `A` over `S`
by base change along `v : Spec K ⟶ S`; for `v` the residue field of a point `s` it is the fibre
`A_s`. -/
abbrev fibreAt {S : Scheme.{u}} (A : AbelianScheme S) {K : Type u} [Field K]
    (v : Spec (.of K) ⟶ S) : AbelianVariety K :=
  (A.baseChange v).toAbelianVariety

/-- **1.2.** For every abelian variety `A` over a field `k`, `h¹(A, O_A) = dim A`: the dimension of
`H¹(A, O_A)` over `k` is the dimension of `A`. -/
theorem finrank_cohomology_one_eq_dim (k : Type u) [Field k] (A : AbelianVariety k) :
    (Module.finrank k
      (Scheme.Modules.Cohomology (InvertibleSheaf.trivial A.toScheme).obj 1) : WithBot ℕ∞) =
      A.dim := by
  sorry

/-! ## Layer 2: Isogenies and duality over a field -/

/-- **2.4.** A class `P` on `A ×_k D`, for abelian varieties `A`, `D` over a field `k`, is universal:
for every abelian variety `B` over `k` and every biadditive class `Q` on `A ×_k B` there is exactly
one homomorphism `g : B → D` with `(1 × g)^* P = Q`. For a biadditive `P` this is duality of `A` and
`D` by `P` (README 2.4 (characterisation)). -/
def IsUniversalPairing {k : Type u} [Field k] {A D : AbelianVariety k}
    (P : LineBundleClass (A.toOver ⊗ D.toOver).left) : Prop :=
  ∀ (B : AbelianVariety k) (Q : LineBundleClass (A.toOver ⊗ B.toOver).left), IsBiadditive Q →
    ∃! g : B.toOver ⟶ D.toOver, IsMonHom g ∧ LineBundleClass.pullback (A.toOver ◁ g).left P = Q

/-- **2.4 (existence), (pair), (dim), (universal).** Every abelian variety `A` over a field has a
dual: an abelian variety `D` of the same dimension with a biadditive universal class on `A × D`, the
biadditivity coming from (pair). -/
theorem exists_dual (k : Type u) [Field k] (A : AbelianVariety k) :
    ∃ (D : AbelianVariety k) (P : LineBundleClass (A.toOver ⊗ D.toOver).left),
      IsBiadditive P ∧ IsUniversalPairing P ∧ D.dim = A.dim := by
  sorry

/-- **2.4 (swap).** If `A`, `D` are in duality by a biadditive `P`, then `D`, `A` are in duality by
the transposed class `P^t`, the pullback of `P` along the exchange `D ×_k A ⟶ A ×_k D`. -/
theorem isUniversalPairing_swap {k : Type u} [Field k] {A D : AbelianVariety k}
    (P : LineBundleClass (A.toOver ⊗ D.toOver).left) (hP : IsBiadditive P)
    (hu : IsUniversalPairing P) :
    IsUniversalPairing (A := D) (D := A)
      (LineBundleClass.pullback (lift (snd D.toOver A.toOver) (fst D.toOver A.toOver)).left P) := by
  sorry

/-- **2.4 (polar).** If `A`, `D` are in duality by a biadditive `P`, every class `L` on `A` has a
homomorphism `f : A → D` satisfying the polarisation equation
`P(x, f y) = (x + y)^* L − x^* L − y^* L`, written for the universal sections: `(1 × f)^* P` is
`m^* L − p₁^* L − p₂^* L` on `A ×_k A`. -/
theorem exists_polarisation {k : Type u} [Field k] {A D : AbelianVariety k}
    (P : LineBundleClass (A.toOver ⊗ D.toOver).left) (hP : IsBiadditive P)
    (hu : IsUniversalPairing P) (L : LineBundleClass A.toScheme) :
    ∃ f : A.toOver ⟶ D.toOver, IsMonHom f ∧
      LineBundleClass.pullback (A.toOver ◁ f).left P =
        LineBundleClass.pullback μ[A.toOver].left L /
          (LineBundleClass.pullback (fst A.toOver A.toOver).left L *
            LineBundleClass.pullback (snd A.toOver A.toOver).left L) := by
  sorry

/-- **2.4 (descent).** For abelian varieties `A`, `D` over `k`, a biadditive `P` on `A × D` and a
field `K` over `k`: if `A_K`, `D_K` are in duality by `P_K`, then `A`, `D` are in duality by `P`. -/
theorem isUniversalPairing_of_baseChange {k : Type u} [Field k] {A D : AbelianVariety k}
    (P : LineBundleClass (A.toOver ⊗ D.toOver).left) (hP : IsBiadditive P)
    (K : Type u) [Field K] [Algebra k K]
    (hK : IsUniversalPairing
      (A := fibreAt (AbelianScheme.ofAbelianVariety A) (Spec.map (CommRingCat.ofHom (algebraMap k K))))
      (D := fibreAt (AbelianScheme.ofAbelianVariety D) (Spec.map (CommRingCat.ofHom (algebraMap k K))))
      (pairingBaseChange (Spec.map (CommRingCat.ofHom (algebraMap k K))) P)) :
    IsUniversalPairing P := by
  sorry

/-! ## Layer 3: Frobenius, biextensions and spreading over a base -/

/-- **3.5 (b′).** Over a scheme `S` with `p = 0`, for abelian schemes `A`, `D` and a biadditive `P`
on `A ×_S D`, the Verschiebung `V` of `D` along the `n`-fold Frobenius of `S` (the homomorphism with
`V ∘ F = pⁿ` on `D`, unique by README 3.5 (a)) satisfies `(1 × V)^* P = (F_A × 1)^* P′` on
`A ×_S D^(pⁿ)`, where `F_A` is the `n`-fold relative Frobenius of `A` and `P′` the base change of `P`
to `A^(pⁿ) ×_S D^(pⁿ)`. -/
theorem exists_verschiebung_adjunction {S : Scheme.{u}} (p : ℕ) [Fact p.Prime]
    (hS : (p : Γ(S, ⊤)) = 0) (n : ℕ) (A D : AbelianScheme S) [IsCommMonObj A.toOver]
    [IsCommMonObj D.toOver] (P : LineBundleClass (A.toOver ⊗ D.toOver).left)
    (hP : IsBiadditive P) :
    ∃ V : (Over.pullback (S.iterateFrobenius p hS n)).mapCommGrp.obj (CommGrp.mk D.toOver) ⟶
        CommGrp.mk D.toOver,
      Scheme.iterateRelativeFrobeniusCommGrpHom S p hS n (CommGrp.mk D.toOver) ≫ V =
        (p ^ n : ℕ) • 𝟙 (CommGrp.mk D.toOver) ∧
      LineBundleClass.pullback (A.toOver ◁ V.hom.hom.hom).left P =
        LineBundleClass.pullback
          ((Scheme.iterateRelativeFrobeniusCommGrpHom S p hS n (CommGrp.mk A.toOver)).hom.hom.hom ▷
            (Over.pullback (S.iterateFrobenius p hS n)).obj D.toOver).left
          (pairingBaseChange (S.iterateFrobenius p hS n) P) := by
  sorry

/-- **3.5 (c′).** Over a scheme `S` with `p = 0`, the Verschiebung of an abelian scheme `A` of
relative dimension `g` along the `n`-fold Frobenius of `S` (the homomorphism `V` with `V ∘ F = pⁿ`
on `A`, unique by README 3.5 (a)) is an isogeny of degree `p^(ng)`: finite, flat and surjective, of
rank `p^(ng)` at every point. -/
theorem exists_verschiebung_isogeny {S : Scheme.{u}} (p : ℕ) [Fact p.Prime]
    (hS : (p : Γ(S, ⊤)) = 0) (n g : ℕ) (A : AbelianScheme S) [IsCommMonObj A.toOver]
    [SmoothOfRelativeDimension g A.toOver.hom] :
    ∃ V : (Over.pullback (S.iterateFrobenius p hS n)).mapCommGrp.obj (CommGrp.mk A.toOver) ⟶
        CommGrp.mk A.toOver,
      Scheme.iterateRelativeFrobeniusCommGrpHom S p hS n (CommGrp.mk A.toOver) ≫ V =
        (p ^ n : ℕ) • 𝟙 (CommGrp.mk A.toOver) ∧
      IsFinite V.hom.hom.hom.left ∧ Flat V.hom.hom.hom.left ∧ Surjective V.hom.hom.hom.left ∧
      V.hom.hom.hom.left.finrank = fun _ ↦ p ^ (n * g) := by
  sorry

/-- **1.1 (b).** A dual pair `(A, D, P)` over `S`: `P` is biadditive and, for every field `K` and
every `v : Spec K ⟶ S`, the base changes `A_K`, `D_K` are in duality by `P_K`, written as the
universality of `P_K` (README 2.4 (characterisation)). -/
def IsDualPair {S : Scheme.{u}} (A D : AbelianScheme S)
    (P : LineBundleClass (A.toOver ⊗ D.toOver).left) : Prop :=
  IsBiadditive P ∧ ∀ (K : Type u) [Field K] (v : Spec (.of K) ⟶ S),
    IsUniversalPairing (A := fibreAt A v) (D := fibreAt D v) (pairingBaseChange v P)

/-- **3.7 (b).** For abelian schemes `A`, `D` over a scheme `S` and a biadditive `P` on `A ×_S D`,
the duality locus, the set of points `s` at which the fibres `A_s`, `D_s` are in duality by `P_s`,
is open and closed, and every base change of `(A, D, P)` along a morphism with image in it is a
dual pair. -/
theorem isClopen_dualityLocus {S : Scheme.{u}} (A D : AbelianScheme S)
    (P : LineBundleClass (A.toOver ⊗ D.toOver).left) (hP : IsBiadditive P) :
    IsClopen {s : S | IsUniversalPairing (A := fibreAt A (S.fromSpecResidueField s))
        (D := fibreAt D (S.fromSpecResidueField s)) (pairingBaseChange (S.fromSpecResidueField s) P)} ∧
      ∀ (T : Scheme.{u}) (v : T ⟶ S),
        (∀ t : T, v.base t ∈ {s : S | IsUniversalPairing (A := fibreAt A (S.fromSpecResidueField s))
          (D := fibreAt D (S.fromSpecResidueField s))
          (pairingBaseChange (S.fromSpecResidueField s) P)}) →
        IsDualPair (A.baseChange v) (D.baseChange v) (pairingBaseChange v P) := by
  sorry

end

end TauCetiRoadmap.AbelianDualityAndLifting
