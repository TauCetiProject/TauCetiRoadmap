module

import Mathlib.AlgebraicGeometry.Birational.Birational
import Mathlib.AlgebraicGeometry.IdealSheaf.Subscheme
import Mathlib.AlgebraicGeometry.Morphisms.Proper
import Mathlib.AlgebraicGeometry.Noetherian
import TauCeti.AlgebraicGeometry.Scheme.Regular.Scheme
import TauCeti.AlgebraicGeometry.Blowup.IdealSheaf
import TauCeti.RingTheory.RegularLocalRing.GRing
import TauCeti.RingTheory.RegularLocalRing.Locus

/-!
# Weak factorization of birational maps: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`,
together with the few definitions their statements need; the README carries every target, its API
and its checks.

Stated below:

* `exists_weakFactorization` (README 8.5): a proper birational map of separated regular
  Noetherian quasi-excellent ℚ-schemes has a weak factorization, respecting an open on which it is
  an isomorphism, with a projectivity index. Its statement uses `IsProperBirational` (README 0.1),
  `IsBlowupAlongRegularCentre`, the structure `WeakFactorization` and
  `WeakFactorization.IsProjectivityIndex` (README 0.4). A proper birational map is a Mathlib
  partial isomorphism `φ` whose graph closure is proper over both factors, and the open respected
  is the source of `φ`: README 0.4 explains why this is no restriction, every open on which the
  map is an isomorphism lying in the source of a partial isomorphism representing it.
  Quasi-excellence is written out in the hypotheses as in SchemeAndStackFoundations §0.21 (a
  G-ring, Tau Ceti's `TauCeti.Excellence.IsGRing`, all of whose finite type algebras have open
  regular locus, `TauCeti.Excellence.regularLocus`, on every affine open), and "ℚ-scheme" as
  "every residue field has characteristic zero".

Not statable at the pins:

* Functorial weak factorization of blowings up (README 8.4). Its objects carry a normal crossings
  divisor, its centres have normal crossings with the boundary in the étale-local sense of the
  README's Conventions, and its arrows are the regular surjective morphisms of schemes. Normal
  crossings divisors (SchemeAndStackFoundations §4.17) are not in Mathlib or Tau Ceti at the pins,
  and neither are regular morphisms of schemes (ResolutionOfSingularitiesCharacteristicZero §7.0):
  Tau Ceti has regular ring maps, `TauCeti.Excellence.RegularAlgebraMap`, but no scheme version.
* Toroidal weak factorization and its functorial form (README 7.2, 7.3). Toroidal schemes, their
  cone complexes and toroidal blow-ups (ToroidalEmbeddings) need log structures, which the pins
  lack.
* Torification (README 4.4) and toroidal quotients (README 3.3). Besides toroidal schemes they need
  the quotient `X ⫽ D_L` of a relatively affine action of the diagonalizable group `D_L` of a
  finitely generated abelian group `L`, the relative spectrum of the invariants of the direct image
  of `O_X`. Tau Ceti has diagonalizable group schemes, actions of group objects over a base,
  relative spectra of quasi-coherent algebras and of `ℕ`-graded ones, and quotients of schemes
  affine over a base by finite groups, but neither gradings of quasi-coherent algebras by an
  abelian group `L` nor the invariants of a quasi-coherent algebra under a group scheme action,
  so not this quotient.
* Luna's fundamental lemma for diagonalizable groups (README 2.3). Besides that quotient it needs
  the special orbits of an action and the first homology of the derived base change of the
  cotangent complex to a residue field.
-/

namespace TauCetiRoadmap.WeakFactorizationOfBirationalMaps

open CategoryTheory Limits AlgebraicGeometry

universe u

/-! ## Layer 0: Birational maps, blow-ups and weak factorizations -/

/-- A partial isomorphism `φ` of schemes, an isomorphism between dense opens, is a *proper
birational map* (README 0.1; Abramovich–Karu–Matsuki–Włodarczyk, Definition 1.5.3;
Abramovich–Temkin 2019, §1.6) when the closure of its graph in `X × Y` is proper over both
factors. The closure is the scheme-theoretic image of the morphism from the source of `φ` to
`X × Y` given by the inclusion and `φ`; for `X` reduced and Noetherian and `Y` separated it is the
closure of the graph with its reduced structure. -/
def IsProperBirational {X Y : Scheme.{u}} (φ : X.PartialIso Y) : Prop :=
  IsProper ((prod.lift φ.source.ι (φ.iso.hom ≫ φ.target.ι)).imageι ≫ prod.fst) ∧
    IsProper ((prod.lift φ.source.ι (φ.iso.hom ≫ φ.target.ι)).imageι ≫ prod.snd)

/-- A morphism `f : V ⟶ W` is the *blow-up of `W` along a regular centre disjoint from* a subset
`S` of `W` (README 0.2, 0.4) when, up to an isomorphism over `W`, it is the blow-up of `W` along
the ideal sheaf of a regular closed subscheme whose support does not meet `S`. The empty centre
(the unit ideal) is allowed and gives an isomorphism. -/
def IsBlowupAlongRegularCentre {V W : Scheme.{u}} (f : V ⟶ W) (S : Set W) : Prop :=
  ∃ (Z : W.IdealSheafData) (e : V ≅ Z.blowup), e.hom ≫ Z.blowupToBase = f ∧
    TauCeti.AlgebraicGeometry.IsRegular Z.subscheme ∧ Disjoint (Z.support : Set W) S

/-- A *weak factorization* of a partial isomorphism `φ : X₁ ⇢ X₂` respecting its source `U`
(README 0.4; Abramovich–Karu–Matsuki–Włodarczyk, Theorem 0.3.1, conditions (1)–(3);
Abramovich–Temkin 2019, §1.2, conditions (1)–(3)): a chain `V 0, …, V l` of separated regular
Noetherian schemes with `V 0 ≅ X₁` and `V l ≅ X₂`, each containing `U` as a dense open, compatibly
with `φ` at the two ends, such that for every `i` one of `V i`, `V (i + 1)` is, compatibly with the
inclusions of `U`, the blow-up of the other along a regular closed subscheme disjoint from `U`. The
birational maps `V i ⇢ V (i + 1)` are the identity of `U`, so their composite is `φ`. -/
structure WeakFactorization {X₁ X₂ : Scheme.{u}} (φ : X₁.PartialIso X₂) where
  /-- The number `l` of steps. -/
  length : ℕ
  /-- The schemes `V 0, …, V l` of the chain. -/
  V : Fin (length + 1) → Scheme.{u}
  /-- Every term is regular. -/
  isRegular (i : Fin (length + 1)) : TauCeti.AlgebraicGeometry.IsRegular (V i)
  /-- Every term is Noetherian. -/
  isNoetherian (i : Fin (length + 1)) : IsNoetherian (V i)
  /-- Every term is separated. -/
  isSeparated (i : Fin (length + 1)) : (V i).IsSeparated
  /-- The inclusion of the source `U` of `φ` into each term. -/
  ι (i : Fin (length + 1)) : φ.source.toScheme ⟶ V i
  /-- `U` is an open of each term. -/
  isOpenImmersion (i : Fin (length + 1)) : IsOpenImmersion (ι i)
  /-- `U` is dense in each term. -/
  isDominant (i : Fin (length + 1)) : IsDominant (ι i)
  /-- The first term is `X₁`. -/
  first : V 0 ≅ X₁
  /-- The inclusion of `U` into the first term is its inclusion into `X₁`. -/
  ι_first : ι 0 ≫ first.hom = φ.source.ι
  /-- The last term is `X₂`. -/
  last : V (Fin.last length) ≅ X₂
  /-- The inclusion of `U` into the last term is `φ` followed by the inclusion of its target. -/
  ι_last : ι (Fin.last length) ≫ last.hom = φ.iso.hom ≫ φ.target.ι
  /-- Each step or its inverse is a blow-up along a regular centre disjoint from `U`. -/
  step (i : Fin length) :
    (∃ f : V i.castSucc ⟶ V i.succ, ι i.castSucc ≫ f = ι i.succ ∧
        IsBlowupAlongRegularCentre f (Set.range (ι i.succ))) ∨
      ∃ f : V i.succ ⟶ V i.castSucc, ι i.succ ≫ f = ι i.castSucc ∧
        IsBlowupAlongRegularCentre f (Set.range (ι i.castSucc))

/-- An index `i₀` is a *projectivity index* of a weak factorization of `φ : X₁ ⇢ X₂` (README 0.4;
Abramovich–Karu–Matsuki–Włodarczyk, Theorem 0.3.1, condition (5), there with projective morphisms;
Abramovich–Temkin 2019, §1.2, condition (5)): for `i ≤ i₀` the term `V i` is,
compatibly with the inclusions of `U`, the blow-up of `X₁` along an ideal sheaf that is the unit
ideal on `U`, and for `i₀ ≤ i` the blow-up of `X₂` along an ideal sheaf that is the unit ideal on
the image `φ(U)`. -/
def WeakFactorization.IsProjectivityIndex {X₁ X₂ : Scheme.{u}} {φ : X₁.PartialIso X₂}
    (F : WeakFactorization φ) (i₀ : Fin (F.length + 1)) : Prop :=
  (∀ i ≤ i₀, ∃ (J : X₁.IdealSheafData) (e : F.V i ≅ J.blowup),
      Disjoint (J.support : Set X₁) (φ.source : Set X₁) ∧
        F.ι i ≫ e.hom ≫ J.blowupToBase = φ.source.ι) ∧
    ∀ i, i₀ ≤ i → ∃ (J : X₂.IdealSheafData) (e : F.V i ≅ J.blowup),
      Disjoint (J.support : Set X₂) (φ.target : Set X₂) ∧
        F.ι i ≫ e.hom ≫ J.blowupToBase = φ.iso.hom ≫ φ.target.ι

/-! ## Layer 8: Weak factorization of blowings up and of proper birational maps -/

/-- **Weak factorization of proper birational maps** (README 8.5; Abramovich–Temkin 2019, §1.6
with Theorem 1.3.3 (1); Abramovich–Karu–Matsuki–Włodarczyk, Theorems 0.1.1 and 0.3.1, for
varieties). Let `X₁` and `X₂` be separated regular Noetherian quasi-excellent schemes over `ℚ`
and `φ : X₁ ⇢ X₂` a proper birational map. Then `φ` has a weak factorization respecting the source
of `φ`, with a projectivity index. Its terms are then also quasi-excellent, each being a blow-up of
`X₁` or of `X₂` along a coherent ideal. -/
theorem exists_weakFactorization {X₁ X₂ : Scheme.{u}}
    [TauCeti.AlgebraicGeometry.IsRegular X₁] [TauCeti.AlgebraicGeometry.IsRegular X₂]
    [IsNoetherian X₁] [IsNoetherian X₂] [X₁.IsSeparated] [X₂.IsSeparated]
    (hX₁ : ∀ U : X₁.affineOpens, TauCeti.Excellence.IsGRing Γ(X₁, U) ∧
      ∀ (B : Type u) [CommRing B] [Algebra Γ(X₁, U) B], Algebra.FiniteType Γ(X₁, U) B →
        IsOpen (TauCeti.Excellence.regularLocus B))
    (hX₂ : ∀ U : X₂.affineOpens, TauCeti.Excellence.IsGRing Γ(X₂, U) ∧
      ∀ (B : Type u) [CommRing B] [Algebra Γ(X₂, U) B], Algebra.FiniteType Γ(X₂, U) B →
        IsOpen (TauCeti.Excellence.regularLocus B))
    (hℚ₁ : ∀ x : X₁, CharZero (X₁.residueField x))
    (hℚ₂ : ∀ x : X₂, CharZero (X₂.residueField x))
    (φ : X₁.PartialIso X₂) (hφ : IsProperBirational φ) :
    ∃ (F : WeakFactorization φ) (i₀ : Fin (F.length + 1)), F.IsProjectivityIndex i₀ := by
  sorry

end TauCetiRoadmap.WeakFactorizationOfBirationalMaps
