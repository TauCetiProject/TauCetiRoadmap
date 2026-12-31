module

public import Mathlib.CategoryTheory.Limits.Preserves.Basic
public import Mathlib.CategoryTheory.Monoidal.Braided.Basic
public import Mathlib.CategoryTheory.Monoidal.Preadditive
public import Mathlib.CategoryTheory.Preadditive.Yoneda.Basic
public import Mathlib.CategoryTheory.Shift.CommShiftTwo
public import Mathlib.CategoryTheory.Triangulated.Functor
public import Mathlib.CategoryTheory.Triangulated.Generators
public import Mathlib.CategoryTheory.Triangulated.Triangulated
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.Topology.Spectral.Basic
public import TauCeti.CategoryTheory.Monoidal.Scalar
public import TauCeti.CategoryTheory.Triangulated.LocalizingClosure

/-!
# Tensor-triangular geometry, a dictionary: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Stated here:

* Layer 2 (README §2.1(iii)): the Balmer spectrum `Spc C` of the prime thick ⊗-ideals
  (`IsThickTensorIdeal`) is a spectral space (`spectralSpace_spc`).
* Layer 3 (README §3.2(i)–(ii)): sending a prime `P` to the endomorphisms of the unit whose cone
  lies outside `P` is a continuous map from `Spc C` to the prime spectrum of the central ring
  `CentralRing C` (`exists_continuous_comparisonMap`).
* Layer 5 (README §5.3(ii), (iv)): in a triangulated category with coproducts, a set of compact
  objects gives every object a localization triangle, built without a representability theorem
  (`exists_triangle_localizingClosure`), and the compact objects of the localizing subcategory it
  generates are those of its thick closure (`localizingClosure_iff_triangEnvelope`).

These statements use only what Balmer's definition of a tensor triangulated category asks: a
triangulated category with a symmetric monoidal structure whose tensor product is additive and
exact in each variable, the exactness read through a `Functor.CommShift₂Int` structure on the
tensor bifunctor. The further compatibilities of the associator, unitors and symmetry with the
shift that README §1.1 adds are not needed for them and are not encoded.

Not statable at the pins:

* The graded comparison maps `ρ_φ` of a family of invertible objects and the comparison maps of
  central 2-rings (README §3.2). Mathlib's `ProjectiveSpectrum` is the spectrum of relevant
  homogeneous primes of an `ℕ`-graded commutative ring; there is no homogeneous spectrum of a
  monoid-graded `ε`-commutative ring (README §0.1), no graded ring structure on
  `⨁ₘ Hom(𝟙, φ(m))` (Mathlib's `ShiftedHom` composes but forms no graded ring), and no graded
  commutative 2-rings (README §0.2).
* Central localization and restriction to quasi-compact opens (README §§4.1–4.2). `Spc` asks one
  type to carry a pretriangulation and a monoidal structure. At the pins the pretriangulation of a
  Verdier quotient lives on the localized category `MorphismProperty.Localization` and the
  localized monoidal structure on the type synonym `LocalizedMonoidal`, which carries no shift and
  no pretriangulation; no single type carries both, and Mathlib has no `MorphismProperty.IsMonoidal`
  instance for `ObjectProperty.trW` of a ⊗-ideal. The clause "as tensor-triangulated categories"
  needs in addition a shift commutation of the localized tensor product
  (`Functor.CommShift₂Int`), which the pins lack.
* Everything stated on the spectrum of the compact objects of a big category: the smashing and
  finite localizations of README §6.3, the Balmer–Favi support formula of README §7.1(iv),
  stratification (README §7.2), cohomological stratification (README §8.3) and cosupport (README
  Layer 9). `Spc` itself applies to Mathlib's `ObjectProperty.FullSubcategory` of a property with
  `ObjectProperty.IsTriangulated` and `ObjectProperty.IsMonoidal` instances, but the pins have
  neither instance for the compact objects (their thickness is DGAInfinity §5.6, their closure
  under ⊗ README §6.1(iii)), and they have none of the notions these statements are written in:
  compactly and rigidly-compactly generated categories (README §§5.1, 6.1), Thomason subsets of a
  spectral space, the finite localizations at Thomason subsets with their idempotent triangles,
  whose existence is itself a theorem (README §§5.3, 6.3), and the Balmer–Favi idempotents and
  support built from them (README §7.1). Stating these theorems would mean encoding those layers
  here.
* The ring actions of README Layer 8: they take values in the graded centre `Z*(T)` of a
  triangulated category (LocalizationOfDGCategories §0.3), which the pins do not have.
-/

@[expose] public section

open CategoryTheory Limits MonoidalCategory Pretriangulated Opposite

universe v u

namespace TauCetiRoadmap.TensorTriangularGeometryDictionary

/-! ## Layer 1: Tensor-triangulated categories and their ideals -/

/-- A **thick ⊗-ideal** (README §1.3; Balmer2005 Def 1.2): a triangulated subcategory (containing
zero, stable under the shifts and closed under extensions), closed under direct summands, and
containing `X ⊗ Y` whenever it contains `Y`. Closure under direct summands includes closure under
isomorphisms. -/
structure IsThickTensorIdeal {C : Type u} [Category.{v} C] [HasZeroObject C] [Preadditive C]
    [HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]
    [MonoidalCategory C] (P : ObjectProperty C) : Prop where
  isTriangulated : P.IsTriangulated
  isStableUnderRetracts : P.IsStableUnderRetracts
  tensor_mem (X : C) {Y : C} : P Y → P (X ⊗ Y)

/-! ## Layer 2: The Balmer spectrum -/

/-- The **Balmer spectrum** (README §2.1; Balmer2005 Def 2.1): the thick ⊗-ideals `P` different
from the whole category such that `X ⊗ Y ∈ P` forces `X ∈ P` or `Y ∈ P`. -/
structure Spc (C : Type u) [Category.{v} C] [HasZeroObject C] [Preadditive C] [HasShift C ℤ]
    [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C] [MonoidalCategory C] where
  /-- The objects of the prime. -/
  carrier : ObjectProperty C
  isThickTensorIdeal : IsThickTensorIdeal carrier
  ne_top : carrier ≠ ⊤
  mem_or_mem {X Y : C} : carrier (X ⊗ Y) → carrier X ∨ carrier Y

/-- The topology of the Balmer spectrum (README §2.1; Balmer2005 Def 2.1): it is generated by the
sets `U(X) = {P | X ∈ P}`, the complements of the supports `supp(X)`. -/
instance {C : Type u} [Category.{v} C] [HasZeroObject C] [Preadditive C] [HasShift C ℤ]
    [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C] [MonoidalCategory C] :
    TopologicalSpace (Spc C) :=
  TopologicalSpace.generateFrom (Set.range fun X : C ↦ {P : Spc C | P.carrier X})

/-- **The Balmer spectrum is a spectral space** (README §2.1(iii); Balmer2005 Prop 2.9,
Prop 2.14, Cor 2.15, Prop 2.18). The hypotheses are those of a tensor triangulated category in
Balmer's sense: a triangulated category with a symmetric monoidal structure whose tensor product
is additive and exact in each variable. -/
theorem spectralSpace_spc {C : Type u} [Category.{v} C] [HasZeroObject C] [Preadditive C]
    [HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C] [IsTriangulated C]
    [MonoidalCategory C] [MonoidalPreadditive C] [SymmetricCategory C]
    [(curriedTensor C).CommShift₂Int]
    [∀ X : C, ((curriedTensor C).obj X).IsTriangulated]
    [∀ X : C, ((curriedTensor C).flip.obj X).IsTriangulated] :
    SpectralSpace (Spc C) := by
  sorry

/-! ## Layer 3: Central rings and comparison maps -/

/-- The **central ring** `R_C = End(𝟙)` (README §3.1; Balmer2010 Def 2.1): Mathlib's
endomorphism ring of the unit, with multiplication by composition. -/
abbrev CentralRing (C : Type u) [Category.{v} C] [Preadditive C] [MonoidalCategory C] : Type v :=
  End (𝟙_ C)

/-- The central ring is commutative: endomorphisms of the unit commute (Eckmann–Hilton, Tau Ceti
`TauCeti.scalar_comm`). -/
instance {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C] :
    CommRing (CentralRing C) where
  __ := (inferInstance : Ring (End (𝟙_ C)))
  mul_comm a b := End.homEquiv.injective (TauCeti.scalar_comm b.asHom a.asHom)

/-- **The comparison map to the central ring** (README §3.2(i)–(ii); Balmer2010 Def 5.1, Thm 5.3,
Cor 5.6). In a tensor triangulated category in Balmer's sense, there is a continuous map
`ρ : Spc C → Spec R_C` sending a prime `P` to the ideal of the endomorphisms `f` of the unit whose
cone does not lie in `P`; the cone of `f` is the third object of any distinguished triangle on
`f`. In particular that set of endomorphisms is a prime ideal. -/
theorem exists_continuous_comparisonMap {C : Type u} [Category.{v} C] [HasZeroObject C]
    [Preadditive C] [HasShift C ℤ] [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C]
    [IsTriangulated C] [MonoidalCategory C] [MonoidalPreadditive C] [SymmetricCategory C]
    [(curriedTensor C).CommShift₂Int]
    [∀ X : C, ((curriedTensor C).obj X).IsTriangulated]
    [∀ X : C, ((curriedTensor C).flip.obj X).IsTriangulated] :
    ∃ ρ : Spc C → PrimeSpectrum (CentralRing C), Continuous ρ ∧
      ∀ (P : Spc C) (f : 𝟙_ C ⟶ 𝟙_ C) (Z : C) (g : 𝟙_ C ⟶ Z) (h : Z ⟶ (𝟙_ C)⟦(1 : ℤ)⟧),
        Triangle.mk f g h ∈ distTriang C →
          ((End.of f : CentralRing C) ∈ (ρ P).asIdeal ↔ ¬ P.carrier Z) := by
  sorry

/-! ## Layer 5: Compactly generated triangulated categories and Bousfield localization -/

/-- **Localization at a set of compact objects** (README §5.3(ii); Neeman1992 Construction 1.6,
Lemma 1.7). Let `T` be a triangulated category with coproducts indexed by `Type v`, and `G` a
family, indexed by `ι : Type v`, of compact objects: `Hom(G i, -)`, as a functor to abelian groups,
preserves coproducts. Every object `X` sits in a distinguished triangle `S → X → L → S⟦1⟧` with `S`
in the localizing subcategory generated by the family and `L` right orthogonal to every shift of
every `G i`. The route builds `L` as a homotopy colimit, so no representability theorem is used. -/
theorem exists_triangle_localizingClosure {T : Type u} [Category.{v} T] [HasZeroObject T]
    [Preadditive T] [HasShift T ℤ] [∀ n : ℤ, (shiftFunctor T n).Additive] [Pretriangulated T]
    [IsTriangulated T] [HasCoproducts.{v} T] {ι : Type v} (G : ι → T)
    (hG : ∀ (i : ι) (J : Type v),
      PreservesColimitsOfShape (Discrete J) (preadditiveCoyoneda.obj (op (G i))))
    (X : T) :
    ∃ (S L : T) (a : S ⟶ X) (b : X ⟶ L) (c : L ⟶ S⟦(1 : ℤ)⟧),
      Triangle.mk a b c ∈ distTriang T ∧ (ObjectProperty.ofObj G).localizingClosure S ∧
        ∀ (i : ι) (n : ℤ) (f : (G i)⟦n⟧ ⟶ L), f = 0 := by
  sorry

/-- **The compact objects of a localizing subcategory generated by compact objects** (README
§5.3(iv); Neeman1992 Lemma 2.2). With `T` and a nonempty family `G` of compact objects as in
`exists_triangle_localizingClosure`, a compact object of `T` lies in the localizing subcategory
generated by the family exactly when it lies in its thick closure, Mathlib's `triangEnvelope`:
the smallest triangulated subcategory closed under direct summands containing the family. The
family is nonempty because `triangEnvelope` of the empty family is empty, while the localizing
subcategory it generates contains `0`. -/
theorem localizingClosure_iff_triangEnvelope {T : Type u} [Category.{v} T] [HasZeroObject T]
    [Preadditive T] [HasShift T ℤ] [∀ n : ℤ, (shiftFunctor T n).Additive] [Pretriangulated T]
    [IsTriangulated T] [HasCoproducts.{v} T] {ι : Type v} [Nonempty ι] (G : ι → T)
    (hG : ∀ (i : ι) (J : Type v),
      PreservesColimitsOfShape (Discrete J) (preadditiveCoyoneda.obj (op (G i))))
    (X : T)
    (hX : ∀ J : Type v, PreservesColimitsOfShape (Discrete J) (preadditiveCoyoneda.obj (op X))) :
    (ObjectProperty.ofObj G).localizingClosure X ↔ (ObjectProperty.ofObj G).triangEnvelope X := by
  sorry

end TauCetiRoadmap.TensorTriangularGeometryDictionary
