import Mathlib
import TauCeti.Algebra.Homology.DerivedCategory.Bounded.Basic
import TauCeti.CategoryTheory.Exact.ExtensionClosed

/-!
# Realization functors and simple-minded collections: target signatures

This file is not the roadmap. The roadmap is `README.md`, which carries every target, its API
and its Checks. This file prototypes some of the roadmap's central notions against the pinned
Mathlib and states some of its headline theorems with `sorry`, as suggested forms and as part of
the acceptance test of the finished roadmap. It is not an exhaustive checklist, and the names are
suggestions: the README fixes the mathematics, and an implementation may choose other names and
packaging when it states the same things.

Conventions (README, "Conventions"): `C` and `D` are pretriangulated categories in Mathlib's sense
with the octahedral axiom; t-structures are Mathlib's `TStructure`, cohomologically indexed, with
heart `t.heart = t.le 0 ⊓ t.ge 0`; a t-structure is bounded when every object satisfies
`t.bounded`; the extension closure of an object property is the least isomorphism-closed property
containing it and the zero objects that is closed under extensions in distinguished triangles; a
family generates when every object is zero or lies in Mathlib's `triangEnvelope` of its members
(the envelope of the empty family is empty, so the zero objects are added); filtered triangulated
categories follow Beilinson and Schnürer: decreasing filtrations, `s` raises the filtration index,
`DF(≥ 1) = s(DF(≥ 0))`, `α : 𝟭 ⟶ s` compatible with the shifts, and the axiom (fcat7) of
Schnürer's *Homotopy categories and idempotent completeness, weight structures and weight complex
functors*, §7.2, which the proof of triangulatedness of the realization functor uses.

Stated here:

* Dyer's exact structure on an extension-closed subcategory without negative self-extensions
  (Layer 0);

* simple-minded collections; the local theorem, that a family with the first four properties and
  no generation hypothesis is the set of simple objects of a bounded length heart on the extension
  closure of its shifts, which is its thick closure; and the theorem that a simple-minded
  collection is the set of simple objects of the finite-length heart of a bounded t-structure, the
  only t-structure whose heart contains it (Layer 1), with its converse;
* the count of a simple-minded collection in the bounded derived category of finitely generated
  modules over a finite-dimensional algebra (Layer 2);
* filtered triangulated categories in Beilinson's sense, the realization functor of a bounded
  t-structure with a filtered enhancement with its comparison of `Ext` groups in degrees at most
  two, and the effaceability criterion for it to be an equivalence (Layer 4).

Not statable at the pins, and not stated here:

* the dg description of Layer 3 (§3.3, with §§3.1–3.2): it needs the perfect derived category
  `Perf(E)` of a dg algebra as a triangulated category. Tau Ceti has dg categories, dg modules over
  a dg algebra and their quasi-isomorphisms, but neither the derived category of a dg algebra as a
  triangulated category nor its perfect part;
* the stable-hull universal property of `Dᵇ(A)`, the realization functor of a bounded t-structure
  on a stable ∞-category, and their multi-variable and monoidal forms (Layers 5 and 6): they need
  stable ∞-categories, exact functors between them, Verdier quotients and t-structures of stable
  ∞-categories, and ∞-operads. Tau Ceti has the dg nerve of a dg category and its quasicategory
  structure, and none of these.
-/

namespace TauCetiRoadmap.RealizationAndSimpleMindedCollections

open CategoryTheory Limits Pretriangulated Triangulated

universe w v u v' u' v₁ u₁

section Triangulated

variable {C : Type u} [Category.{v} C] [Preadditive C] [HasZeroObject C] [HasShift C ℤ]
  [∀ n : ℤ, (shiftFunctor C n).Additive] [Pretriangulated C] [IsTriangulated C]

/-- Layer 0: the extension closure of `P`, the least isomorphism-closed object property
containing `P` and the zero objects and closed under extensions in distinguished triangles. -/
def extensionClosure (P : ObjectProperty C) : ObjectProperty C :=
  sInf {Q | P ≤ Q ∧ Q.ContainsZero ∧ Q.IsClosedUnderIsomorphisms ∧ Q.IsTriangulatedClosed₂}

/-- Layer 0: the objects isomorphic to `(S i)⟦n⟧` for some index `i` and some `n ∈ I`. -/
def shifts {ι : Type w} (S : ι → C) (I : Set ℤ) : ObjectProperty C :=
  fun X ↦ ∃ (i : ι) (n : ℤ), n ∈ I ∧ Nonempty (X ≅ (S i)⟦n⟧)

/-- Layer 0: the heart of `t` is a length category: every object is Artinian and Noetherian. -/
def HasLengthHeart (t : TStructure C) : Prop :=
  ∀ X : t.heart.FullSubcategory, IsArtinianObject X ∧ IsNoetherianObject X

/-- Layer 1 (Koenig–Yang, Definition 3.2, there for finite collections; here for an arbitrary
index type): no maps to negative shifts, Schur orthogonality in degree zero, and generation of `C`
as a thick subcategory, which contains the zero objects, so that the empty family generates the
zero category. -/
structure IsSimpleMinded {ι : Type w} (S : ι → C) : Prop where
  not_isZero : ∀ i, ¬ IsZero (S i)
  hom_shift_neg_eq_zero : ∀ (i j : ι) (m : ℤ), m < 0 → ∀ f : S i ⟶ (S j)⟦m⟧, f = 0
  hom_eq_zero_of_ne : ∀ i j : ι, i ≠ j → ∀ f : S i ⟶ S j, f = 0
  isIso_of_ne_zero : ∀ (i : ι) (f : S i ⟶ S i), f ≠ 0 → IsIso f
  generates : ∀ X : C, IsZero X ∨ (ObjectProperty.ofObj S).triangEnvelope X

/-- Layer 1, §1.4, the local theorem (Schnürer, *Simple-minded subcategories and t-structures*,
Theorem 4.4): for a family with the first four properties of `IsSimpleMinded` and no generation
hypothesis, the extension closure `E` of all its shifts is its thick closure and a triangulated
subcategory, and carries a bounded t-structure with length heart whose aisle, coaisle and heart are
the extension closures of the nonnegative, nonpositive and zeroth shifts, and whose simple objects
are exactly the members of the family. -/
theorem exists_tStructure_on_extensionClosure {ι : Type w} (S : ι → C)
    (h0 : ∀ i, ¬ IsZero (S i))
    (hneg : ∀ (i j : ι) (m : ℤ), m < 0 → ∀ f : S i ⟶ (S j)⟦m⟧, f = 0)
    (hne : ∀ i j : ι, i ≠ j → ∀ f : S i ⟶ S j, f = 0)
    (hiso : ∀ (i : ι) (f : S i ⟶ S i), f ≠ 0 → IsIso f) :
    (∀ X : C, extensionClosure (shifts S Set.univ) X ↔
      IsZero X ∨ (ObjectProperty.ofObj S).triangEnvelope X) ∧
    ∃ (_ : (extensionClosure (shifts S Set.univ)).IsTriangulated)
      (t : TStructure (extensionClosure (shifts S Set.univ)).FullSubcategory),
      (∀ X, t.bounded X) ∧ HasLengthHeart t ∧
      (∀ X, t.le 0 X ↔ extensionClosure (shifts S (Set.Ici 0)) X.obj) ∧
      (∀ X, t.ge 0 X ↔ extensionClosure (shifts S (Set.Iic 0)) X.obj) ∧
      (∀ X, t.heart X ↔ extensionClosure (shifts S {0}) X.obj) ∧
      ∃ (hE : ∀ i, extensionClosure (shifts S Set.univ) (S i)) (hS0 : ∀ i, t.heart ⟨S i, hE i⟩),
        (∀ i, Simple (⟨⟨S i, hE i⟩, hS0 i⟩ : t.heart.FullSubcategory)) ∧
        ∀ X : t.heart.FullSubcategory, Simple X → ∃ i, Nonempty (X.obj.obj ≅ S i) := by
  sorry

/-- Layer 1, §1.4: a simple-minded collection is the set of simple objects of the length heart of
a bounded t-structure, whose aisle, coaisle and heart are extension closures of shifts. -/
theorem exists_tStructure_of_isSimpleMinded {ι : Type w} (S : ι → C) (hS : IsSimpleMinded S) :
    ∃ t : TStructure C, (∀ X, t.bounded X) ∧ HasLengthHeart t ∧
      t.le 0 = extensionClosure (shifts S (Set.Ici 0)) ∧
      t.ge 0 = extensionClosure (shifts S (Set.Iic 0)) ∧
      t.heart = extensionClosure (shifts S {0}) ∧
      ∃ hS0 : ∀ i, t.heart (S i),
        (∀ i, Simple (⟨S i, hS0 i⟩ : t.heart.FullSubcategory)) ∧
        ∀ X : t.heart.FullSubcategory, Simple X → ∃ i, Nonempty (X.obj ≅ S i) := by
  sorry

/-- Layer 1, §1.4: there is at most one t-structure whose heart contains every member of a
simple-minded collection; no boundedness is assumed. -/
theorem tStructure_eq_of_isSimpleMinded {ι : Type w} (S : ι → C) (t₁ t₂ : TStructure C)
    (hS₁ : ∀ i, t₁.heart (S i)) (hS₂ : ∀ i, t₂.heart (S i)) (hS : IsSimpleMinded S) :
    t₁ = t₂ := by
  sorry

/-- Layer 1, §1.5: the simple objects of a bounded length heart, one in each isomorphism class,
form a simple-minded collection. -/
theorem isSimpleMinded_of_hasLengthHeart (t : TStructure C) (ht : ∀ X, t.bounded X)
    (hlen : HasLengthHeart t) {ι : Type w} (S : ι → t.heart.FullSubcategory)
    (hsimple : ∀ i, Simple (S i))
    (hall : ∀ X : t.heart.FullSubcategory, Simple X → ∃ i, Nonempty (X ≅ S i))
    (hinj : ∀ i j, Nonempty (S i ≅ S j) → i = j) :
    IsSimpleMinded (fun i ↦ (S i).obj) := by
  sorry

/-- Layer 0, §0.3: in a bounded length heart, membership in the aisle is detected by maps into
negative shifts of simple objects. -/
theorem le_zero_iff_of_hasLengthHeart (t : TStructure C) (ht : ∀ X, t.bounded X)
    (hlen : HasLengthHeart t) (X : C) :
    t.le 0 X ↔ ∀ (L : t.heart.FullSubcategory), Simple L → ∀ (m : ℤ), m < 0 →
      ∀ f : X ⟶ L.obj⟦m⟧, f = 0 := by
  sorry

/-- Layer 0, §0.6 (Dyer, *Exact subcategories of triangulated categories*, Theorem 2.1(a)): a full
additive extension-closed subcategory with no maps `X → Y[-1]` between its objects carries an
exact structure whose conflations are the sequences that extend to distinguished triangles. -/
theorem exists_exactStructure_of_extensionClosed (P : ObjectProperty C) [P.ContainsZero]
    [P.IsClosedUnderIsomorphisms] [P.IsClosedUnderBinaryProducts] [P.IsTriangulatedClosed₂]
    (hP : ∀ ⦃X Y : C⦄, P X → P Y → ∀ f : X ⟶ Y⟦(-1 : ℤ)⟧, f = 0) :
    ∃ E : TauCeti.ExactStructure P.FullSubcategory, ∀ S : ShortComplex P.FullSubcategory,
      E.Conflation S ↔ ∃ h : S.X₃.obj ⟶ S.X₁.obj⟦(1 : ℤ)⟧,
        Triangle.mk S.f.hom S.g.hom h ∈ distTriang C := by
  sorry

end Triangulated

section FiniteDimensionalAlgebra

/-- Layer 2, §2.1 (Koenig–Yang, Corollary 5.5 with Proposition 5.4, there for finite
collections): a simple-minded collection in the bounded derived category of finitely generated
modules over a finite-dimensional algebra has exactly as many members as the algebra has
isomorphism classes of simple modules; in particular it is finite. -/
theorem card_eq_of_isSimpleMinded (k : Type u) [Field k] (A : Type u) [Ring A] [Algebra k A]
    [FiniteDimensional k A] [IsNoetherianRing A] [HasDerivedCategory.{w} (FGModuleCat.{u} A)]
    {n : ℕ} (L : Fin n → FGModuleCat.{u} A) (hL : ∀ i, Simple (L i))
    (hLall : ∀ M : FGModuleCat.{u} A, Simple M → ∃ i, Nonempty (M ≅ L i))
    (hLinj : ∀ i j, Nonempty (L i ≅ L j) → i = j)
    {ι : Type w} (S : ι → DerivedCategory.Bounded (FGModuleCat.{u} A)) (hS : IsSimpleMinded S) :
    Nat.card ι = n ∧ Finite ι := by
  sorry

end FiniteDimensionalAlgebra

section Filtered

variable {DF : Type u₁} [Category.{v₁} DF] [Preadditive DF] [HasZeroObject DF] [HasShift DF ℤ]
  [∀ n : ℤ, (shiftFunctor DF n).Additive] [Pretriangulated DF] [IsTriangulated DF]

/-- Layer 4, §4.1 (Neeman, *Some new axioms for triangulated categories*, Definition 2.4; BBD,
1.1.11; Psaroudakis–Vitória, Remark 3.10): a morphism of triangles `φ : T₁ ⟶ T₂` is *middling
good* when it is the top half of a `3 × 3` diagram whose rows `T₁`, `T₂`, `T₃` and whose three
columns are distinguished, whose squares commute, and whose bottom right square anticommutes. -/
def IsMiddlingGood {T₁ T₂ : Triangle DF} (φ : T₁ ⟶ T₂) : Prop :=
  ∃ (T₃ : Triangle DF) (ψ : T₂ ⟶ T₃) (δ₁ : T₃.obj₁ ⟶ T₁.obj₁⟦(1 : ℤ)⟧)
    (δ₂ : T₃.obj₂ ⟶ T₁.obj₂⟦(1 : ℤ)⟧) (δ₃ : T₃.obj₃ ⟶ T₁.obj₃⟦(1 : ℤ)⟧),
    T₃ ∈ distTriang DF ∧
    Triangle.mk φ.hom₁ ψ.hom₁ δ₁ ∈ distTriang DF ∧
    Triangle.mk φ.hom₂ ψ.hom₂ δ₂ ∈ distTriang DF ∧
    Triangle.mk φ.hom₃ ψ.hom₃ δ₃ ∈ distTriang DF ∧
    T₃.mor₁ ≫ δ₂ = δ₁ ≫ T₁.mor₁⟦(1 : ℤ)⟧' ∧
    T₃.mor₂ ≫ δ₃ = δ₂ ≫ T₁.mor₂⟦(1 : ℤ)⟧' ∧
    T₃.mor₃ ≫ δ₁⟦(1 : ℤ)⟧' = -(δ₃ ≫ T₁.mor₃⟦(1 : ℤ)⟧')

/-- Layer 4, §4.1 (Beilinson, Appendix, the definition of an f-category; Schnürer, *Homotopy
categories and idempotent completeness, weight structures and weight complex functors*,
Definition 6.1 and axiom (fcat7) of §7.2; Psaroudakis–Vitória, Definition 3.1 and Remark 3.10):
`(DF, DF(≥ 0), DF(≤ 0), s, α)` is a filtered triangulated category in the form of the README's
Convention 7. The last field is (fcat7): for a morphism `f : X ⟶ Y`, the morphism from the
truncation triangle `σ_{≥ 1} X → X → σ_{≤ 0} X` of `X` to `s` of that of `Y`, given by `α ∘ f` and
`α` composed with the induced maps of truncations, is middling good. -/
structure IsFilteredTriangulated (ge0 le0 : ObjectProperty DF) (s : DF ⥤ DF) [s.CommShift ℤ]
    [s.IsTriangulated] [s.IsEquivalence] (α : 𝟭 DF ⟶ s) [NatTrans.CommShift α ℤ] : Prop where
  ge0_isTriangulated : ge0.IsTriangulated
  le0_isTriangulated : le0.IsTriangulated
  /-- `DF(≥ 1) ⊆ DF(≥ 0)`, where `DF(≥ 1)` is the essential image of `DF(≥ 0)` under `s`. -/
  map_ge0_le : ge0.map s ≤ ge0
  /-- `DF(≤ 0) ⊆ DF(≤ 1)`. -/
  le0_le_map : le0 ≤ le0.map s
  /-- Every object lies in some `DF(≤ n)` and in some `DF(≥ -n)`. -/
  exhaustive : ∀ X : DF, ∃ (n : ℕ) (Y Z : DF), le0 Y ∧ ge0 Z ∧
    Nonempty (X ≅ Nat.iterate s.obj n Y) ∧ Nonempty (Nat.iterate s.obj n X ≅ Z)
  /-- `Hom(DF(≥ 1), DF(≤ 0)) = 0`. -/
  hom_eq_zero : ∀ ⦃X Y : DF⦄, ge0.map s X → le0 Y → ∀ f : X ⟶ Y, f = 0
  /-- Every object is an extension of an object of `DF(≤ 0)` by one of `DF(≥ 1)`. -/
  exists_triangle : ∀ X : DF, ∃ (A B : DF) (f : A ⟶ X) (g : X ⟶ B) (h : B ⟶ A⟦(1 : ℤ)⟧),
    Triangle.mk f g h ∈ distTriang DF ∧ ge0.map s A ∧ le0 B
  α_app_obj : ∀ X : DF, α.app (s.obj X) = s.map (α.app X)
  /-- For `X ∈ DF(≤ 0)` and `Y ∈ DF(≥ 0)`, composition with `α_Y` is a bijection
  `Hom(X, Y) → Hom(X, sY)` (Schnürer's (fcat6), with `Y` in place of `s⁻¹ Y`). -/
  bijective_comp_α : ∀ ⦃X Y : DF⦄, le0 X → ge0 Y →
    Function.Bijective (fun f : X ⟶ Y ↦ f ≫ α.app Y)
  /-- (fcat7): the morphism of truncation triangles induced by `α ∘ f` is middling good. -/
  isMiddlingGood : ∀ (T₁ T₂ : Triangle DF), T₁ ∈ distTriang DF → T₂ ∈ distTriang DF →
    ge0.map s T₁.obj₁ → le0 T₁.obj₃ → ge0.map s T₂.obj₁ → le0 T₂.obj₃ →
    ∀ (φ : T₁ ⟶ T₂) (ψ : T₁ ⟶ s.mapTriangle.obj T₂),
      ψ.hom₁ = φ.hom₁ ≫ α.app T₂.obj₁ → ψ.hom₂ = φ.hom₂ ≫ α.app T₂.obj₂ →
      ψ.hom₃ = φ.hom₃ ≫ α.app T₂.obj₃ → IsMiddlingGood ψ

variable {D : Type u'} [Category.{v'} D] [Preadditive D] [HasZeroObject D] [HasShift D ℤ]
  [∀ n : ℤ, (shiftFunctor D n).Additive] [Pretriangulated D] [IsTriangulated D]

/-- Layer 4, §4.1: a filtered enhancement of `D`: a filtered triangulated category with a fully
faithful triangulated functor from `D` onto `DF(≥ 0) ∩ DF(≤ 0)`. -/
structure IsFilteredEnhancement (ge0 le0 : ObjectProperty DF) (s : DF ⥤ DF) [s.CommShift ℤ]
    [s.IsTriangulated] [s.IsEquivalence] (α : 𝟭 DF ⟶ s) [NatTrans.CommShift α ℤ]
    (i : D ⥤ DF) [i.CommShift ℤ]
    [i.IsTriangulated] : Prop where
  isFilteredTriangulated : IsFilteredTriangulated ge0 le0 s α
  full : i.Full
  faithful : i.Faithful
  essImage_eq : i.essImage = ge0 ⊓ le0

/-- Layer 4, §4.4 (BBD, §3.1 and Remark 3.1.17; Beilinson, Appendix; Psaroudakis–Vitória,
Theorem 3.11, with Theorem A.3 of its appendix by Cabezuelo Fernández and Schnürer for
triangulatedness, which uses (fcat7)): a bounded t-structure on `D` with a filtered enhancement
has a t-exact triangulated realization functor from the bounded derived category of its heart,
extending the inclusion of the heart, and inducing bijections `Extⁱ_A(X, Y) → Hom_D(X, Y[i])` for
`i ≤ 1` and injections for `i = 2`. -/
theorem exists_realization (A : Type u) [Category.{v} A] [Abelian A]
    [HasDerivedCategory.{w} A] (t : TStructure D) (ht : ∀ X, t.bounded X)
    (e : A ≌ t.heart.FullSubcategory)
    (ge0 le0 : ObjectProperty DF) (s : DF ⥤ DF) [s.CommShift ℤ] [s.IsTriangulated]
    [s.IsEquivalence] (α : 𝟭 DF ⟶ s) [NatTrans.CommShift α ℤ] (i : D ⥤ DF) [i.CommShift ℤ]
    [i.IsTriangulated] (hDF : IsFilteredEnhancement ge0 le0 s α i) :
    ∃ (F : DerivedCategory.Bounded A ⥤ D) (_ : F.CommShift ℤ) (_ : F.IsTriangulated),
      Nonempty (TauCeti.DerivedCategory.Bounded.singleFunctor A 0 ⋙ F ≅ e.functor ⋙ t.heart.ι) ∧
      F.TExact (DerivedCategory.TStructure.t : TStructure (DerivedCategory A)).onBounded t ∧
      ∀ (X Y : A) (n : ℤ),
        (n ≤ 1 → Function.Bijective
          (fun f : (TauCeti.DerivedCategory.Bounded.singleFunctor A 0).obj X ⟶
              ((TauCeti.DerivedCategory.Bounded.singleFunctor A 0).obj Y)⟦n⟧ ↦
            F.map f ≫ (F.commShiftIso n).hom.app _)) ∧
        (n = 2 → Function.Injective
          (fun f : (TauCeti.DerivedCategory.Bounded.singleFunctor A 0).obj X ⟶
              ((TauCeti.DerivedCategory.Bounded.singleFunctor A 0).obj Y)⟦n⟧ ↦
            F.map f ≫ (F.commShiftIso n).hom.app _)) := by
  sorry

/-- Layer 4, §4.5 (BBD, Proposition 3.1.16; Psaroudakis–Vitória, Theorem 3.11(iii)–(iv)): a
triangulated functor out of the bounded derived category of the heart, extending the inclusion of
the heart, is an equivalence exactly when the positive-degree maps between heart objects are
effaceable. -/
theorem isEquivalence_iff_effaceable (A : Type u) [Category.{v} A] [Abelian A]
    [HasDerivedCategory.{w} A] (t : TStructure D) (ht : ∀ X, t.bounded X)
    (e : A ≌ t.heart.FullSubcategory) (F : DerivedCategory.Bounded A ⥤ D) [F.CommShift ℤ]
    [F.IsTriangulated]
    (hF : Nonempty (TauCeti.DerivedCategory.Bounded.singleFunctor A 0 ⋙ F ≅
      e.functor ⋙ t.heart.ι)) :
    F.IsEquivalence ↔ ∀ (X Y : t.heart.FullSubcategory) (n : ℤ), 0 < n →
      ∀ f : X.obj ⟶ Y.obj⟦n⟧, ∃ (Y' : t.heart.FullSubcategory) (j : Y ⟶ Y'),
        Mono j ∧ f ≫ (shiftFunctor D n).map j.hom = 0 := by
  sorry

end Filtered

end TauCetiRoadmap.RealizationAndSimpleMindedCollections
