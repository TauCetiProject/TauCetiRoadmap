module

public import Mathlib.AlgebraicGeometry.Sites.Etale
public import Mathlib.CategoryTheory.Abelian.GrothendieckCategory.HasExt
public import Mathlib.CategoryTheory.Sites.SheafCohomology.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import TauCeti.AlgebraicGeometry.Morphisms.Projective.Basic
public import TauCeti.AlgebraicGeometry.Sites.Etale.ExtensionByZero
public import TauCeti.AlgebraicGeometry.Sites.Etale.Pullback
public import TauCeti.CategoryTheory.Sites.SheafCohomology.Pullback

/-!
# Twisted bundles and hermitian pencils, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It is the roadmap's acceptance test: it
states the roadmap's headline theorems that are statable against the pinned Mathlib and Tau Ceti,
each with `sorry`, together with the few definitions they need.

Relative classes. For an open `U ⊆ X` with inclusion `j`, the group
`H^i(X, X ∖ U; ℤ/n) = H^i(X, j_! j^* ℤ/n)` is formed with Tau Ceti's extension by zero
`AlgebraicGeometry.Scheme.Hom.smallEtaleExtensionByZero`, and pullback of étale cohomology along a
morphism of schemes with Tau Ceti's `CategoryTheory.Sheaf.H.pullback` along
`AlgebraicGeometry.Scheme.Hom.smallEtalePullback`. The pins have no inverse of the base-change
morphism of extension by zero, so the pullback `f^*` of relative classes along a map of pairs is not
formed here. The canonical morphism `pairExchange f U n : j_{V!} j_V^* ℤ/n ⟶ f^*(j_{U!} j_U^* ℤ/n)`,
`V = f⁻¹(U)`, is built from the adjunction `j_{V!} ⊣ j_V^*` and isomorphisms the pins have; it is an
isomorphism (both sides have stalk `ℤ/n` at the points of `V` and `0` elsewhere). So "`v = f^*u` for
some `u`" is the statement `IsPairPullback f U v`: the image of `v` under `pairExchange` is the
pullback of some `u`.

Stated below:

* the descent of curve-zero classes along a finite map of pairs (README 18.2), and its form over an
  algebraic closure of a finite field (README 18.1);
* the extension of the classes of a marked fibre over a cover of a curve (README 19.2), and its form
  over an algebraic closure of a finite field at prime-power levels (README 19.1).

Headline theorems that are not statable at the pins, and the carrier each lacks:

* README 22.4, the depth statement: its conclusion, that the dilated divisor echoes the dilatation
  along the bad fibres (README 22.1), is the bijectivity of restriction
  `H^q_S(Y; ℤ/n) → H^q_{S ∩ E}(E; ℤ/n)` along a closed immersion `E → Y`. The pins give cohomology
  with supports on each small étale site (`CategoryTheory.Sheaf.relativeH'` for the open immersion
  of the complement), but no map between the supported cohomology of `Y` and of a closed subscheme.
  The dilatations themselves (README 21.1, SchemeAndStackFoundations §5.14) would be statable on
  invertible sheaves and total spaces; their existence is a statement of SchemeAndStackFoundations,
  not a headline here.
* README 23.3 and 23.4, the travel statement: it needs the flags, split flags and panels of
  RankGapsOnThickCrosses §§1.1 and 1.2, which are not at the pins, and the paths, dilated families,
  evaluations and travels of README 20.1–20.4 built on them.
* README 25.1, the geometric deformation statement: it needs panels, the deformation data of
  README 24.1 built on them, and the Kummer class `c₁` of TwistedBundlesAndHermitianPencils §1.1 (for
  the lattice clause of README 24.2, which the pins lack: TwistedBundlesAndHermitianPencils
  Conventions (vi)).
-/

@[expose] public section

universe u

open CategoryTheory CategoryTheory.Limits AlgebraicGeometry

namespace TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII

/-! ## Conventions: relative classes of pairs, and curves -/

/-- **Conventions (i).** The constant sheaf `ℤ/n` on the small étale site of `X`. -/
noncomputable abbrev constantZMod (X : Scheme.{u}) (n : ℕ) :
    Sheaf X.smallEtaleTopology AddCommGrpCat.{u} :=
  (constantSheaf X.smallEtaleTopology AddCommGrpCat.{u}).obj (AddCommGrpCat.of (ULift (ZMod n)))

/-- **Conventions (i).** For an open `U ⊆ X` with inclusion `j : U ⟶ X`, the coefficient sheaf
`j_! j^* ℤ/n` of the pair `(X, X ∖ U)`, whose cohomology is the relative group
`H^i(X, X ∖ U; ℤ/n)` of TwistedBundlesAndHermitianPencils §4.3. -/
noncomputable abbrev pairCoefficients {X : Scheme.{u}} (U : X.Opens) (n : ℕ) :
    Sheaf X.smallEtaleTopology AddCommGrpCat.{u} :=
  (U.ι.smallEtaleExtensionByZero AddCommGrpCat.{u}).obj
    ((U.ι.smallEtalePullback AddCommGrpCat.{u}).obj (constantZMod X n))

/-- **Conventions (i).** The map `π : H^i(X, X ∖ U; ℤ/n) → H^i(X; ℤ/n)` induced by the counit
`j_! j^* ℤ/n ⟶ ℤ/n` of the adjunction `j_! ⊣ j^*`. -/
noncomputable def pairToAbsolute {X : Scheme.{u}} (U : X.Opens) (n i : ℕ) :
    (pairCoefficients U n).H i →+ (constantZMod X n).H i :=
  Sheaf.H.map ((U.ι.smallEtaleExtensionByZeroAdjunction AddCommGrpCat.{u}).counit.app
    (constantZMod X n)) i

/-- **Conventions (i).** The pullback `f^* : H^i(Y; G) → H^i(X; f^*G)` of étale cohomology along a
morphism of schemes `f : X ⟶ Y`, for an abelian sheaf `G` on the small étale site of `Y`: the
pullback along the exact inverse image `f^*`, with the identification `f^*ℤ ≅ ℤ` of constant
sheaves. -/
noncomputable def etalePullbackH {X Y : Scheme.{u}} (f : X ⟶ Y)
    (G : Sheaf Y.smallEtaleTopology AddCommGrpCat.{u}) (i : ℕ) :
    G.H i →+ ((f.smallEtalePullback AddCommGrpCat.{u}).obj G).H i :=
  Sheaf.H.pullback (f.smallEtalePullback AddCommGrpCat.{u})
    (f.smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).inv G i

/-- **Conventions (vii).** For a morphism `f : X ⟶ Y`, an open `U ⊆ Y` and `V = f⁻¹(U)`, the
canonical morphism `j_{V!} j_V^* ℤ/n ⟶ f^*(j_{U!} j_U^* ℤ/n)`. It is the transpose, under the
adjunction `j_{V!} ⊣ j_V^*`, of the composite of the identifications
`j_V^* ℤ/n ≅ ℤ/n ≅ (f|_V)^* ℤ/n ≅ (f|_V)^* j_U^* j_{U!} j_U^* ℤ/n ≅ j_V^* f^* j_{U!} j_U^* ℤ/n`,
the last one along the square `f|_V ≫ j_U = j_V ≫ f`. It is an isomorphism: both sides have stalk
`ℤ/n` at the geometric points of `V` and `0` at the others. -/
noncomputable def pairExchange {X Y : Scheme.{u}} (f : X ⟶ Y) (U : Y.Opens) (n : ℕ) :
    pairCoefficients (f ⁻¹ᵁ U) n ⟶
      (f.smallEtalePullback AddCommGrpCat.{u}).obj (pairCoefficients U n) :=
  (((f ⁻¹ᵁ U).ι.smallEtaleExtensionByZeroAdjunction AddCommGrpCat.{u}).homEquiv _ _).symm
    (((f ⁻¹ᵁ U).ι.smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).hom ≫
      ((f ∣_ U).smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).inv ≫
      ((f ∣_ U).smallEtalePullback AddCommGrpCat.{u}).map
        ((U.ι.smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).inv ≫
          ((U.ι.smallEtaleExtensionByZeroCompSmallEtalePullbackIso AddCommGrpCat.{u}).app
            ((U.ι.smallEtalePullback AddCommGrpCat.{u}).obj (constantZMod Y n))).inv) ≫
      (Scheme.Hom.smallEtalePullbackSquareIso f U.ι (f ∣_ U) (f ⁻¹ᵁ U).ι AddCommGrpCat.{u}
        (morphismRestrict_ι f U)).hom.app (pairCoefficients U n))

/-- **Conventions (vii).** For a morphism `f : X ⟶ Y` and an open `U ⊆ Y`, so that `f` is a map of
pairs `(X, X ∖ f⁻¹(U)) → (Y, Y ∖ U)` whose boundary is the whole preimage of the boundary, the class
`v ∈ H^i(X, X ∖ f⁻¹(U); ℤ/n)` is the pullback `f^*u` of a class `u ∈ H^i(Y, Y ∖ U; ℤ/n)`: the
image of `v` under the isomorphism `pairExchange f U n` is the pullback of `u` along `f`. -/
def IsPairPullback {X Y : Scheme.{u}} (f : X ⟶ Y) (U : Y.Opens) {n i : ℕ}
    (v : (pairCoefficients (f ⁻¹ᵁ U) n).H i) : Prop :=
  ∃ w : (pairCoefficients U n).H i,
    etalePullbackH f (pairCoefficients U n) i w = Sheaf.H.map (pairExchange f U n) i v

/-- **Conventions (ii).** `sC : C ⟶ Spec k` makes `C` a *curve over `k`*: smooth of relative
dimension one, projective and connected (so nonempty), as in TwistedBundlesAndHermitianPencils
Conventions (ii). -/
def IsCurve {k : Type u} [Field k] {C : Scheme.{u}} (sC : C ⟶ Spec (.of k)) : Prop :=
  SmoothOfRelativeDimension 1 sC ∧ TauCeti.AlgebraicGeometry.IsProjective sC ∧ ConnectedSpace C

/-- **Conventions (ii).** A class `y ∈ H^i(X; ℤ/n)` of a `k`-scheme `sX : X ⟶ Spec k` *vanishes on
curves*: `h^*y = 0` in `H^i(C; ℤ/n)` for every `k`-morphism `h : C ⟶ X` from a curve `C` over `k`,
the pullback read through the identification `h^*ℤ/n ≅ ℤ/n`. -/
def VanishesOnCurves {k : Type u} [Field k] {X : Scheme.{u}} (sX : X ⟶ Spec (.of k)) {n i : ℕ}
    (y : (constantZMod X n).H i) : Prop :=
  ∀ (C : Scheme.{u}) (sC : C ⟶ Spec (.of k)) (h : C ⟶ X), IsCurve sC → h ≫ sX = sC →
    Sheaf.H.map (h.smallEtalePullbackConstantSheafIso AddCommGrpCat.{u} _).hom i
      (etalePullbackH h (constantZMod X n) i y) = 0

/-! ## Layer 1: transport of relative classes along finite maps and marked covers -/

/-- **README 17.1.** For a curve `sS : S ⟶ Spec k`, an open `U ⊆ S` and a `k`-point `φ` of `S`, a
*cover of `(S, U)` marked over `φ`*: a curve `B` over `k`, a `k`-morphism `f : B ⟶ S` that is
finite, flat, surjective and étale over `U`, an open `W ⊆ B` and a `k`-point `m` of `W` with
`f(m) = φ` and `W = f⁻¹(U) ∪ {m}`. -/
structure MarkedCover {k : Type u} [Field k] {S : Scheme.{u}} (sS : S ⟶ Spec (.of k))
    (U : S.Opens) (φ : Spec (.of k) ⟶ S) where
  /-- The covering curve. -/
  B : Scheme.{u}
  /-- The structure morphism of the covering curve. -/
  sB : B ⟶ Spec (.of k)
  isCurve : IsCurve sB
  /-- The covering map. -/
  f : B ⟶ S
  comp_sS : f ≫ sS = sB
  isFinite : IsFinite f
  flat : Flat f
  surjective : Surjective f
  etale : Etale (f ∣_ U)
  /-- The open set `W = f⁻¹(U) ∪ {m}`. -/
  W : B.Opens
  /-- The marked point, a `k`-point of `W`. -/
  m : Spec (.of k) ⟶ W.toScheme
  m_comp : m ≫ W.ι ≫ f = φ
  coe_W : (W : Set B) = (f ⁻¹ᵁ U : Set B) ∪ Set.range (m ≫ W.ι)

/-- **README 17.2.** The marked cover `c` *extends `(X, Z, p)` at level `n`*, for `p : X ⟶ S` and the
pair `(X, Z)` with open complement `O = X ∖ Z`: with `X_W = X ×_S W`, its boundary `Z_W` the preimage
of `Z`, and the fibre `X_m = X_W ×_W m` with boundary the preimage `Z_m` of `Z_W`, restriction
`H²(X_W, Z_W; ℤ/n) → H²(X_m, Z_m; ℤ/n)` is onto: every class of `(X_m, Z_m)` is the pullback of a
class of `(X_W, Z_W)` along the inclusion of the fibre, read through `pairExchange`. -/
def MarkedCover.Extends {k : Type u} [Field k] {S : Scheme.{u}} {sS : S ⟶ Spec (.of k)}
    {U : S.Opens} {φ : Spec (.of k) ⟶ S} (c : MarkedCover sS U φ) {X : Scheme.{u}} (p : X ⟶ S)
    (O : X.Opens) (n : ℕ) : Prop :=
  ∀ v, IsPairPullback (pullback.fst (pullback.snd p (c.W.ι ≫ c.f)) c.m)
    (pullback.fst p (c.W.ι ≫ c.f) ⁻¹ᵁ O) (n := n) (i := 2) v

/-- **README 18.2, descent of curve-zero classes.** Let `k` be algebraically closed and `n ≥ 1`. Let
`P` be projective, integral and of dimension 2 over `k`, `Q` separated and of finite type over `k`,
and `f : P ⟶ Q` a finite `k`-morphism. Let `∂Q = Q ∖ U_Q` and `∂P = f⁻¹(∂Q)`, the image of a closed
immersion `ι : D ⟶ P` of an integral scheme of dimension 1, and let `V ⊆ Q` be an open set over
which `f` is an isomorphism, containing `f(x)` for some `x ∈ ∂P`. Then every
`v ∈ H²(P, ∂P; ℤ/n)` whose image `π(v) ∈ H²(P; ℤ/n)` vanishes on curves is `f^*u` for some
`u ∈ H²(Q, ∂Q; ℤ/n)`. The route uses proper excision (EtaleCohomologyFoundations §F.2.8) and
Noetherian induction, resolving only curves. -/
theorem isPairPullback_of_vanishesOnCurves (k : Type u) [Field k] [IsAlgClosed k]
    {P Q D : Scheme.{u}} (sP : P ⟶ Spec (.of k)) (sQ : Q ⟶ Spec (.of k))
    [TauCeti.AlgebraicGeometry.IsProjective sP] [IsIntegral P] (hP : topologicalKrullDim P = 2)
    [IsSeparated sQ] [LocallyOfFiniteType sQ] [QuasiCompact sQ]
    (f : P ⟶ Q) [IsFinite f] (hf : f ≫ sQ = sP) (UQ : Q.Opens)
    (ι : D ⟶ P) [IsClosedImmersion ι] [IsIntegral D] (hD : topologicalKrullDim D = 1)
    (hι : Set.range ι = ((f ⁻¹ᵁ UQ : P.Opens) : Set P)ᶜ)
    (V : Q.Opens) (hV : IsIso (f ∣_ V)) (x : P) (hx : x ∉ f ⁻¹ᵁ UQ) (hxV : f x ∈ V)
    (n : ℕ) (hn : 0 < n) (v : (pairCoefficients (f ⁻¹ᵁ UQ) n).H 2)
    (hv : VanishesOnCurves sP (pairToAbsolute (f ⁻¹ᵁ UQ) n 2 v)) :
    IsPairPullback f UQ v := by
  sorry

/-- **README 18.1, descent over an algebraic closure of a finite field.** The case of README 18.2
(`isPairPullback_of_vanishesOnCurves`) where `k` is algebraic over the prime field `𝔽_r` and `n` is
invertible in `k`: under the same hypotheses on `P`, `Q`, `f`, `∂P` and `V`, every curve-zero class
of `H²(P, ∂P; ℤ/n)` (TwistedBundlesAndHermitianPencils §4.4) is pulled back from `H²(Q, ∂Q; ℤ/n)`.
This is the form of the source collection's formal library. -/
theorem isPairPullback_of_vanishesOnCurves_of_isAlgebraic (k : Type u) [Field k] [IsAlgClosed k]
    (r : ℕ) [Fact r.Prime] [Algebra (ZMod r) k] [Algebra.IsAlgebraic (ZMod r) k]
    {P Q D : Scheme.{u}} (sP : P ⟶ Spec (.of k)) (sQ : Q ⟶ Spec (.of k))
    [TauCeti.AlgebraicGeometry.IsProjective sP] [IsIntegral P] (hP : topologicalKrullDim P = 2)
    [IsSeparated sQ] [LocallyOfFiniteType sQ] [QuasiCompact sQ]
    (f : P ⟶ Q) [IsFinite f] (hf : f ≫ sQ = sP) (UQ : Q.Opens)
    (ι : D ⟶ P) [IsClosedImmersion ι] [IsIntegral D] (hD : topologicalKrullDim D = 1)
    (hι : Set.range ι = ((f ⁻¹ᵁ UQ : P.Opens) : Set P)ᶜ)
    (V : Q.Opens) (hV : IsIso (f ∣_ V)) (x : P) (hx : x ∉ f ⁻¹ᵁ UQ) (hxV : f x ∈ V)
    (n : ℕ) (hn : (n : k) ≠ 0) (v : (pairCoefficients (f ⁻¹ᵁ UQ) n).H 2)
    (hv : VanishesOnCurves sP (pairToAbsolute (f ⁻¹ᵁ UQ) n 2 v)) :
    IsPairPullback f UQ v := by
  sorry

/-- **README 19.2, extension over a marked cover.** Let `k` be algebraically closed and `n ≥ 1`
invertible in `k`. Let `S` be a curve over `k`, `U ⊆ S` open and `φ` a `k`-point of `S` outside `U`.
Let `p : X ⟶ S` be proper and smooth over `U`, and `(X, Z)` a pair with open complement
`O = X ∖ Z`, where `Z` is the image of a closed immersion `D ⟶ X` with `D ⟶ S` smooth over `U`.
Suppose that at a `k`-point `σ` of `U` the fibre has `X_σ ∖ Z_σ` affine and smooth of relative
dimension 2 over `k` (README 17.3). Then some cover of `(S, U)` marked over `φ` extends `(X, Z, p)`
at level `n`. -/
theorem exists_markedCover_extends (k : Type u) [Field k] [IsAlgClosed k]
    {S X D : Scheme.{u}} (sS : S ⟶ Spec (.of k)) (hS : IsCurve sS) (U : S.Opens)
    (φ : Spec (.of k) ⟶ S) (hφ : φ ≫ sS = 𝟙 _) (hφU : ∀ t, φ t ∉ U)
    (p : X ⟶ S) [IsProper p] (hp : Smooth (p ∣_ U)) (O : X.Opens)
    (ι : D ⟶ X) [IsClosedImmersion ι] (hι : Set.range ι = (O : Set X)ᶜ)
    (hD : Smooth ((ι ≫ p) ∣_ U))
    (σ : Spec (.of k) ⟶ S) (hσ : σ ≫ sS = 𝟙 _) (hσU : ∀ t, σ t ∈ U)
    (hσO : IsAffineOpen (pullback.fst p σ ⁻¹ᵁ O))
    (hσd : SmoothOfRelativeDimension 2 ((pullback.fst p σ ⁻¹ᵁ O).ι ≫ pullback.snd p σ))
    (n : ℕ) (hn : (n : k) ≠ 0) :
    ∃ c : MarkedCover sS U φ, c.Extends p O n := by
  sorry

/-- **README 19.1, extension over an algebraic closure of a finite field.** The case of README 19.2
(`exists_markedCover_extends`) where `k` is algebraic over the prime field `𝔽_r` and the level is a
power `ℓ^t` of a prime `ℓ` invertible in `k`: under the same hypotheses on `S`, `U`, `φ`, `p`, `D`
and the affine fibre, some cover of `(S, U)` marked over `φ` extends `(X, Z, p)` at level `ℓ^t`.
This is the form of the source collection's formal library. -/
theorem exists_markedCover_extends_of_isAlgebraic (k : Type u) [Field k] [IsAlgClosed k]
    (r : ℕ) [Fact r.Prime] [Algebra (ZMod r) k] [Algebra.IsAlgebraic (ZMod r) k]
    {S X D : Scheme.{u}} (sS : S ⟶ Spec (.of k)) (hS : IsCurve sS) (U : S.Opens)
    (φ : Spec (.of k) ⟶ S) (hφ : φ ≫ sS = 𝟙 _) (hφU : ∀ t, φ t ∉ U)
    (p : X ⟶ S) [IsProper p] (hp : Smooth (p ∣_ U)) (O : X.Opens)
    (ι : D ⟶ X) [IsClosedImmersion ι] (hι : Set.range ι = (O : Set X)ᶜ)
    (hD : Smooth ((ι ≫ p) ∣_ U))
    (σ : Spec (.of k) ⟶ S) (hσ : σ ≫ sS = 𝟙 _) (hσU : ∀ t, σ t ∈ U)
    (hσO : IsAffineOpen (pullback.fst p σ ⁻¹ᵁ O))
    (hσd : SmoothOfRelativeDimension 2 ((pullback.fst p σ ⁻¹ᵁ O).ι ≫ pullback.snd p σ))
    (ℓ : ℕ) (hℓ : ℓ.Prime) (hℓk : (ℓ : k) ≠ 0) (t : ℕ) :
    ∃ c : MarkedCover sS U φ, c.Extends p O (ℓ ^ t) := by
  sorry

end TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIII
