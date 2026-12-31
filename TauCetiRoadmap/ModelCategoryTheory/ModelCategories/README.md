# Roadmap: model categories, derived functors and existence theorems

**Summary.** This roadmap develops the general theory of model categories on top of Mathlib's localization
and derivability-structure machinery, and proves the existence theorems for model structures.

It builds on Mathlib's model categories and derived functors and on Parts AccessibleLimits and
WeakFactorizationSystems.

- **Derivability (Layer 1).** A model structure derives every functor that respects it; derived functors do
  not depend on the model structure.
- **Quillen functors (Layer 2).** Quillen adjunctions and equivalences and their derived adjunctions.
- **Homotopy colimits (Layer 3).** Homotopy colimit and limit cocones, homotopy cocartesian squares,
  properness.
- **Classes of model categories (Layer 4).** Cofibrantly generated, combinatorial and accessible model
  categories; Smith's recognition theorem; the canonical model structure on small categories.
- **Induced structures (Layer 5).** Left- and right-induced model structures.
- **Diagram categories (Layer 6).** Projective and injective model structures; homotopy Kan extensions.

**Headline theorems.**
- A left Quillen functor has an absolute left derived functor computed on cofibrant objects, and a Quillen
  adjunction induces an adjunction of derived functors (§1.1, §2.1).
- Pushouts of maps between cofibrant objects along cofibrations are homotopy cocartesian, and a model category
  whose objects are all cofibrant is left proper (§3.3).
- In a combinatorial model category the weak equivalences form an accessible, accessibly embedded
  subcategory of the arrow category (§4.1).
- Smith's recognition theorem (§4.2).
- For an accessible model category, a left- or right-induced model structure along an adjunction with
  locally presentable source exists exactly when the acyclicity condition holds (§5.1).
- For an accessible model category and every small category, the projective and injective model structures
  on the diagram category exist (§6.1).

## How to read the build

Layer 1 is the bridge to Mathlib: a functor that sends trivial cofibrations between cofibrant objects to
weak equivalences is derived by the cofibrant objects, and the resulting derived functor is a property of
the weak equivalences alone. Layer 2 specializes this to Quillen adjunctions. Layer 3 defines homotopy
colimit cocones by a universal property in the homotopy category of diagrams, shows that any model
structure on diagrams for which the colimit functor is left Quillen computes them, and develops the case of
squares. Layer 4 introduces the three classes of model categories for which existence theorems hold and
proves Smith's theorem. Layer 5 transports model structures along adjunctions. Layer 6 applies Layer 5 to
diagram categories and returns to Layer 3 with the homotopy colimit and limit functors, computed by
cofibrant and fibrant replacement of diagrams, and homotopy Kan extensions.

## Conventions

Locators such as (Cisinski, Def. 2.3.20) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§3.1.1` here and `Part ModelCategories
§3.1.1` elsewhere, is one target.

- **Categories with weak equivalences.** A pair `(C, W)` of a category and a `MorphismProperty`. Its
  homotopy category is any functor `L : C ⥤ D` with `L.IsLocalization W`; statements do not depend on the
  choice. For a model category `W` is `weakEquivalences C`.
  Check: for sets with `W` the bijections the identity functor is a localization; for sets with `W` all
  maps the functor to the terminal category is one.
- **Model categories.** Mathlib's `HomotopicalAlgebra.ModelCategory`: finite limits and colimits, two weak
  factorization systems, two out of three; factorizations are not functorial. A statement that needs more
  carries the hypothesis. A model structure is a term `MC : ModelCategory C`; existence theorems produce a
  term with stated classes and place no instance.
  Check: finite sets with bijections as weak equivalences and all maps as cofibrations and fibrations form
  a model category with no infinite coproducts.
- **The two model structures on sets used in Checks.** *Trivial*: weak equivalences the bijections, all maps
  cofibrations and fibrations. *Injective–surjective*: all maps weak equivalences, cofibrations the
  injections, fibrations the surjections.
- **Diagram categories.** For a small category `J`, `J ⥤ C` carries the levelwise weak equivalences
  `W.functorCategory J`. The constant-diagram functor `C ⥤ (J ⥤ C)` preserves weak equivalences and induces
  a functor between homotopy categories, written `Ho(const)`.
- **Derived functors.** Mathlib's `Functor.IsLeftDerivedFunctor LF α W` for `α : L ⋙ LF ⟶ F`: `LF` is a right
  Kan extension of `F` along the localization. The *total* left derived functor of `F : C ⥤ C'` between
  categories with weak equivalences is a left derived functor of `F ⋙ L'`.
  Check: for the trivial structure every functor is its own derived functor. For sets with all maps weak
  equivalences and `F` the endofunctor sending the empty set to itself and every other set to a point, the
  left derived functor along the localization to the terminal category is the limit of `F`, the empty
  set; the right derived functor is its colimit, a point.
- **Sizes.** Small sets of maps, local presentability and accessibility are measured in a universe `w`, as
  in Part WeakFactorizationSystems.
- **Directions.** *Left-induced* along a left adjoint `V : K ⥤ M`: cofibrations and weak equivalences of `K`
  are the maps that `V` sends to such. *Right-induced* along a right adjoint `U : C ⥤ M`: fibrations and weak
  equivalences of `C` are the maps that `U` sends to such. (HKRS, Def. 2.1.3.)
  Check: the projective structure on `J ⥤ C` is right-induced along restriction to the objects of `J`, and
  the injective structure is left-induced along the same functor, which is both a left and a right
  adjoint.

## Layer 1: Model structures as derivability structures

### 1.1 Deriving functors

**1.1.1.** Prove: let `C` be a model category, `(E, W_E)` a category with weak equivalences that contain the
identities and satisfy two out of three, and `F : C ⥤ E` a functor sending trivial cofibrations between
cofibrant objects into `W_E`. Then `F` sends weak equivalences between cofibrant objects into `W_E`; in
particular, `(CofibrantObject.localizerMorphism C).Derives (F ⋙ L_E)`. Dually for trivial fibrations between
fibrant objects and `FibrantObject.localizerMorphism`. (Cisinski, Prop. 2.2.7; Hovey, Lemma 1.1.12.)

*Proof route.* K. Brown's argument through Mathlib's `CofibrantBrownFactorization`.

*Needs:* Mathlib `CofibrantBrownFactorization`, `LocalizerMorphism.Derives`.

**1.1.2.** Prove: in the situation of §1.1.1, `F ⋙ L_E` has a pointwise left derived functor with respect to
the weak equivalences of `C`; a pair `(LF, α)` is a left derived functor exactly when `α` is an isomorphism
on cofibrant objects; and for every functor `G` out of the homotopy category of `E`, `LF ⋙ G` is a left
derived functor of `F ⋙ L_E ⋙ G`. Dually for right derived functors, computed on fibrant objects.
(Cisinski, Prop. 2.3.3, Cor. 2.3.4.)

*Needs:* §1.1.1; Mathlib `Derives.hasPointwiseLeftDerivedFunctor`, `Derives.isLeftDerivedFunctor_iff_isIso`
and their duals; Tau Ceti `LocalizerMorphism.Derives.isLeftDerivedFunctor_comp`,
`LocalizerMorphism.Derives.isRightDerivedFunctor_comp`.

**1.1.3.** Prove: for model categories `C`, `C'`, `C''` and functors `F : C ⥤ C'`, `F' : C' ⥤ C''` that
preserve cofibrant objects and trivial cofibrations between them, the composite of the total left derived
functors is a total left derived functor of `F ⋙ F'`. (Cisinski, Prop. 2.3.6; Hovey, Thm 1.3.7.)

*Needs:* §1.1.2.

**1.1.4.** Prove: for a model category `C` and `L : C ⥤ H` with `L.IsLocalization (weakEquivalences C)`, a
map `f` of `C` is a weak equivalence exactly when `L.map f` is an isomorphism. (Cisinski, Cor. 2.2.19;
Hovey, Thm 1.2.10 (iv), for the implication from `L.map f` invertible.)

*Proof route.* Cofibrant and fibrant replacement and two out of three reduce to a map `f` between bifibrant
objects. The bifibrant objects compute the localization (Mathlib `BifibrantObject.localizerMorphism` is a
localized equivalence, and `BifibrantObject.toHoCat` is a localization), so `L.map f` is invertible exactly
when `f` is a homotopy equivalence. A homotopy equivalence between bifibrant objects is a weak equivalence:
factor it as a trivial cofibration followed by a fibration `p`, and exhibit `p` as a retract of a weak
equivalence (Hovey, Prop. 1.2.8).

*Needs:* Mathlib `BifibrantObject.HoCat`, `BifibrantObject.toHoCat` with `toHoCat.IsLocalization`,
`BifibrantObject.localizerMorphism` with `IsLocalizedEquivalence`.

### 1.2 Independence of the model structure

**1.2.1.** Prove: let `MC`, `MC'` be two model structures on `C` with the same weak equivalences, and `F`
satisfy the hypothesis of §1.1.1 for `MC`. Then a left derived functor of `F ⋙ L_E` computed with `MC` is
a left derived functor for the weak equivalences of `MC'`; if `F` satisfies the hypothesis for `MC'` as
well, the two derived functors agree by a unique isomorphism compatible with the counits, and the counit
is invertible on the objects cofibrant for either structure.

*Proof route.* `IsLeftDerivedFunctor` mentions only the weak equivalences; uniqueness of right Kan
extensions.

*Needs:* §1.1.2.

**1.2.2.** Prove: for a model category `C`, the inclusion of bifibrant objects into cofibrant objects is a
right derivability structure and into fibrant objects a left derivability structure.

*Needs:* Mathlib `BifibrantObject.ιCofibrantObjectLocalizerMorphism`,
`BifibrantObject.ιFibrantObjectLocalizerMorphism`, `IsRightDerivabilityStructure.mk'`,
`IsLeftDerivabilityStructure.mk'`.

### 1.3 Two variables

**1.3.1.** Prove: let `C₁`, `C₂` be model categories and `F : C₁ ⥤ C₂ ⥤ E` a bifunctor to a category with
weak equivalences as in §1.1.1 such that `F(X, −)` and `F(−, Y)` send trivial cofibrations between cofibrant
objects into `W_E` for cofibrant `X`, `Y`. Then `F` is derived by the product of the cofibrant derivability
structures, and has a left derived bifunctor computed on pairs of cofibrant objects. (Cf. Hovey,
Prop. 4.3.1, for Quillen adjunctions of two variables.)

*Needs:* §1.1.1; Mathlib product derivability structures, `IsLeftDerivedFunctor₂`; Tau Ceti
`LocalizerMorphism.Derives.isLeftDerivedFunctor₂_comp`.

**Checks.**

- On bounded-below cochain complexes of abelian groups with Mathlib's model structure every object is
  cofibrant, so a functor satisfying the hypothesis of §1.1.1 preserves all weak equivalences and is its
  own left derived functor. The functor `Hom(ℤ/2, −)` applied degreewise does not preserve the
  quasi-isomorphism from `ℤ` to `ℚ ⟶ ℚ/ℤ`; it satisfies the dual hypothesis, and its right derived functor
  is computed on fibrant objects.
- §1.2.1 for the two structures on sets with all maps weak equivalences, one with cofibrations the
  injections and one with all maps cofibrations: a derived functor computed with either is the same Kan
  extension along the functor to a point.

### Dependencies

Mathlib, Tau Ceti.

## Layer 2: Quillen functors

### 2.1 Quillen adjunctions

**2.1.1.** Define: a functor between model categories is *left Quillen* when it preserves cofibrations and
trivial cofibrations and *right Quillen* when it preserves fibrations and trivial fibrations; an adjunction
`F ⊣ G` is a *Quillen adjunction* (a class on the term of type `F ⊣ G`) when `F` is left Quillen. Prove the
equivalent forms: `G` right Quillen; `F` preserves cofibrations and `G` fibrations. (Cisinski, Def. 2.3.7,
Rem. 2.3.8; Hovey, Def. 1.3.1, Lemma 1.3.4.)

*Needs:* Mathlib `Adjunction.hasLiftingProperty_iff`.

**2.1.2.** Prove: identities and composites of Quillen adjunctions are Quillen; the opposite of a Quillen
adjunction is one; a Quillen adjunction induces Quillen adjunctions on `Over` and `Under` categories; for a
map `x : X ⟶ X'` of a model category `C`, pushout along `x` and composition with `x` form a Quillen
adjunction between `Under X` and `Under X'`. Here `Over X` and `Under X` carry Mathlib's model structures
`ModelCategory.over` and `ModelCategory.under`, whose weak equivalences, cofibrations and fibrations are the
maps that the forgetful functor sends to such. (Standard.)

*Needs:* §2.1.1; Mathlib `ModelCategory.over`, `ModelCategory.under`, the model structure on `Cᵒᵖ`.

**2.1.3.** Prove: for a Quillen adjunction the total left derived functor of `F` and the total right derived
functor of `G` exist and are adjoint, by an adjunction whose unit and counit are compatible with those of
`F ⊣ G` (Mathlib `Adjunction.derived`). (Cisinski, Thm 2.3.9; Hovey, Lemma 1.3.10.)

*Needs:* §1.1.2, §2.1.1; Mathlib `Adjunction.derived`.

**2.1.4.** Prove: an adjunction `F ⊣ G` between model categories is a Quillen adjunction exactly when `F`
preserves cofibrations and `G` preserves fibrations between fibrant objects. (Hirschhorn, Prop. 8.5.4;
Joyal–Tierney, *Quasi-categories vs Segal spaces*, Prop. 7.15.)

*Needs:* §2.1.1, §1.1.1, §1.1.4.

### 2.2 Quillen equivalences

**2.2.1.** Define: a Quillen adjunction is a *Quillen equivalence* when the localizer morphism from the
cofibrant objects of the source to the target induced by `F` is a localized equivalence. Prove the
equivalence with each of: the derived adjunction is an equivalence; for cofibrant `X` and fibrant `Y` a map
`F X ⟶ Y` is a weak equivalence exactly when its adjunct is; the derived unit and counit conditions.
(HTT, Prop. A.2.5.1; Hovey, Def. 1.3.12, Prop. 1.3.13, Cor. 1.3.16.)

*Needs:* §1.1.1, §1.1.4, §2.1.1, §2.1.3; Mathlib `IsLocalizedEquivalence`.

**2.2.2.** Prove: Quillen equivalences satisfy two out of three among composable Quillen adjunctions, and
the identity adjunction between two model structures with the same weak equivalences, when it is Quillen, is
a Quillen equivalence. (Hovey, Cor. 1.3.15; the identity clause follows from §2.2.1.)

*Needs:* §2.2.1.

### 2.3 Homotopy extension and uniqueness

**2.3.1.** Prove: for a cofibration `i : A ⟶ B` between cofibrant objects, a fibrant `X`, a map `f : A ⟶ X`
and a map `B ⟶ X` in the homotopy category restricting to the class of `f`, there is `g : B ⟶ X` in that
class with `i ≫ g = f`. Dual statement. (HTT, Prop. A.2.3.1.)

*Needs:* Mathlib `bijective_leftHomotopyClassToHom`, `Cylinder`.

**2.3.2.** Prove: two model structures on a category with the same cofibrations and the same fibrant objects
have the same weak equivalences, hence coincide. (Joyal, *The theory of quasi-categories and its
applications*, Prop. E.1.10.)

*Proof route.* The trivial fibrations are determined by the cofibrations, hence so are the cylinders whose
inclusion is a cofibration and whose projection is a trivial fibration; for a cofibrant source and a
fibrant target any one of these cylinders detects the homotopy relation on maps. A map between cofibrant
objects is a weak equivalence exactly when it induces bijections on homotopy classes of maps into every
fibrant object, by §1.1.4 and the Yoneda lemma in the homotopy category, and every map is connected to one
between cofibrant objects by trivial fibrations.

*Needs:* §1.1.4; Mathlib `bijective_leftHomotopyClassToHom`, `Cylinder`.

### 2.4 Quillen bifunctors

**2.4.1.** Define: a bifunctor `F : C₁ ⥤ C₂ ⥤ C₃` between model categories is a *left Quillen bifunctor* when
it preserves initial objects in each variable (`F(∅, Y)` and `F(X, ∅)` are initial for all `X`, `Y`) and the
pushout-product (Mathlib `Functor.PushoutObjObj`) of a cofibration of `C₁` with a cofibration of `C₂` is a
cofibration, and a trivial cofibration if one of the two is. Prove: for cofibrant `X` the functor `F(X, −)`
is left Quillen in the sense of preserving cofibrations and trivial cofibrations, and symmetrically; `F`
satisfies the hypothesis of §1.3.1. (Hovey, Def. 4.2.1; HTT, Def. A.3.1.1, whose condition (b), preservation
of small colimits in each variable, implies the condition on initial objects and holds for the left adjoint
of an adjunction of two variables.)

*Proof route.* For `∅ ⟶ X` and `j : K ⟶ L` the source of the pushout-product is the pushout of `F(X, K)`
along the map from the initial object `F(∅, K)` to `F(∅, L)`, which is initial too, so the pushout-product is
`F(X, j)`.

*Needs:* §1.3.1, §2.1.1.

**Checks.**

- The identity adjunction from the trivial structure on sets to the structure on sets with all maps weak
  equivalences and cofibrations and the isomorphisms as fibrations is Quillen: every map goes to a
  cofibration and every bijection to a trivial cofibration. It is not a Quillen equivalence: the derived
  functor is the functor from sets to a point.
- Neither identity functor between the trivial and the injective–surjective structures on sets is left
  Quillen: the first sends the cofibration `∗ ⊔ ∗ ⟶ ∗` to a map that is not injective, the second sends the
  trivial cofibration `∅ ⟶ ∗` to a map that is not a bijection.
- For Mathlib's model structure on bounded-below cochain complexes and an exact functor between abelian
  categories with enough injectives that has an exact left adjoint, the induced adjunction on complexes is
  Quillen; if the functor is an equivalence it is a Quillen equivalence.

### Dependencies

Layer 1.

## Layer 3: Homotopy colimits and homotopy cocartesian squares

### 3.1 Homotopy colimit cocones

**3.1.1.** Define: for a category with weak equivalences `(C, W)`, a small category `J` and `F : J ⥤ C`, a
cocone `c` over `F` with point `X` *exhibits `X` as a homotopy colimit of `F`* when, for every object `Y` of
the homotopy category of `C`, composition with the image of `c` is a bijection from maps `L X ⟶ Y` to maps
`L_J F ⟶ Ho(const) Y` in the homotopy category of `J ⥤ C`. Dually a cone exhibits a homotopy limit. The
property does not depend on the chosen localizations.

**3.1.2.** Prove: the property of §3.1.1 is invariant under replacing `F` by a levelwise weakly equivalent
diagram and the cocone by the transported one, and under composing the cocone with a weak equivalence out of
its point; a cocone with point `X` exhibiting a homotopy colimit and another cocone with point `X'` exhibiting
one determine an isomorphism between `L X` and `L X'` compatible with the cocones.

*Needs:* §3.1.1.

**3.1.3.** Prove: suppose `C` has colimits of shape `J`, `colim : (J ⥤ C) ⥤ C` composed with `L` has a left
derived functor `Lcolim`, with `α : L_J ⋙ Lcolim ⟶ colim ⋙ L`, for the levelwise weak equivalences, and
`Lcolim` is left adjoint to `Ho(const)` by an adjunction compatible with `colim ⊣ const`: for every diagram
`F`, its unit at `L_J F` followed by `Ho(const)` applied to `α_F` is the image of the unit
`F ⟶ const (colim F)`, as for Mathlib `Adjunction.derived`. Then `c` exhibits `X` as a homotopy colimit
exactly when the induced map `Lcolim F ⟶ L X`, `α_F` followed by the image of `colim F ⟶ X`, is an
isomorphism. (Cisinski, Def. 2.3.20, with 2.3.14.)

*Needs:* §3.1.1; Mathlib `IsLeftDerivedFunctor`, `Adjunction.derived`.

**3.1.4.** Prove: if `J ⥤ C` has a model structure `M_J` whose weak equivalences are the levelwise ones and
for which `colim ⊣ const` is a Quillen adjunction, the hypothesis of §3.1.3 holds, and `c` exhibits `X` as a
homotopy colimit exactly when for some, equivalently every, weak equivalence `F' ⟶ F` with `F'` cofibrant in
`M_J` the induced map `colim F' ⟶ X` is a weak equivalence. (Cisinski, Ex. 2.3.21.)

*Needs:* §1.1.4, §2.1.3, §3.1.3.

**3.1.5.** Prove: a left Quillen functor `Φ : C ⥤ C'` between model categories that preserves the initial
object and colimits of shape `J` (for instance a left adjoint), in the presence of model structures as in
§3.1.4 on `J ⥤ C` and `J ⥤ C'` for which postcomposition with `Φ` is left Quillen and whose cofibrant
diagrams are levelwise cofibrant, as for the projective structures, sends a cocone with cofibrant point `X`
on a levelwise cofibrant diagram `F` that exhibits a homotopy colimit to one that exhibits a homotopy
colimit.

*Proof route.* As `Φ` preserves the initial object, postcomposition with `Φ` preserves cofibrant objects,
and so does `colim`, a left Quillen left adjoint. Take a weak equivalence `F' ⟶ F` with `F'` cofibrant.
Then `F' ⋙ Φ` is cofibrant, and `F' ⋙ Φ ⟶ F ⋙ Φ` is a levelwise weak equivalence by §1.1.1, as `F'` and
`F` are levelwise cofibrant. Up to the isomorphism `colim (F' ⋙ Φ) ≅ Φ (colim F')`, which holds
because `Φ` preserves colimits of shape `J`, the induced map `colim (F' ⋙ Φ) ⟶ Φ X` is the image under `Φ`
of `colim F' ⟶ X`. That map is a weak equivalence between cofibrant objects by §3.1.4, so its image is a
weak equivalence by §1.1.1. Conclude by §3.1.4.

*Needs:* §1.1.1, §3.1.4.

**Checks.**

- For sets with the trivial structure a cocone exhibits a homotopy colimit exactly when it is a colimit
  cocone.
- For the injective–surjective structure on sets and `J` the empty category, the cocone on the empty
  diagram with point `X` exhibits a homotopy colimit for every `X`, the homotopy category being a point,
  although only `X = ∅` is a colimit.
- Definition §3.1.1 does not ask `C` to have colimits: for finite sets with the trivial structure and `J` an
  infinite discrete category on one-point sets, no cocone exhibits a homotopy colimit.

### 3.2 Squares and sequences

**3.2.1.** Prove: for any model category `C`, the categories of arrows, of spans and of commutative squares
in `C` carry the projective model structure, with levelwise weak equivalences and fibrations; a map of
arrows `f ⟶ g` is a cofibration exactly when its source component and the map from the pushout to the
target of `g` are cofibrations; a span is cofibrant exactly when its three objects are cofibrant and its
two legs are cofibrations. (Cisinski, Props 2.3.11, 2.3.12, Rem. 2.3.24.)

*Needs:* Mathlib `ModelCategory.mk'`.

**3.2.2.** Define: a commutative square is *homotopy cocartesian* when it exhibits its terminal corner as a
homotopy colimit of the span formed by the other three corners, and *homotopy cartesian* dually.
(Cisinski, Def. 2.3.22.)

**3.2.3.** Prove: a pushout square in which all maps are cofibrations between cofibrant objects is homotopy
cocartesian; a square is homotopy cocartesian exactly when it is isomorphic in the homotopy category of
squares to such a pushout square, and exactly when its transpose is. (Cisinski, Ex. 2.3.23, Rem. 2.3.24,
Prop. 2.3.25.)

*Needs:* §3.1.2, §3.1.4, §3.2.1, §3.2.2.

**3.2.4.** Prove: a square with two parallel weak equivalences is homotopy cocartesian; in a homotopy
cocartesian square, if a map out of the initial corner is a weak equivalence, so is the parallel map into the
terminal corner; the pasting law: of two squares sharing an edge, if the one containing the initial corner of
the composite rectangle is homotopy cocartesian, the other is homotopy cocartesian exactly when the composite
rectangle is. (Cisinski, Prop. 2.3.26, for the first assertion.)

*Needs:* §1.1.4, §3.1.2, §3.2.3.

**3.2.5.** Prove the gluing lemma for cofibrant spans: a map of spans of cofibrant objects whose legs are
all cofibrations and whose three components are weak equivalences induces a weak equivalence of pushouts.
The form in which only the legs toward one side are cofibrations is §3.3.5. (Cisinski, Cor. 2.3.17.)

*Proof route.* These spans are the cofibrant objects of the projective structure on spans of §3.2.1, for
which `colim` is left Quillen, its right adjoint `const` preserving levelwise fibrations and trivial
fibrations; apply §1.1.1.

*Needs:* §1.1.1, §2.1.1, §3.2.1.

**3.2.6.** Prove: for a model category `C` with small colimits and a small nonempty well-ordered set `T`,
the projective model structure on `T ⥤ C` exists, with cofibrant objects the diagrams `X` whose maps from
the colimit over `s < t` to `X t` are cofibrations; a levelwise weak equivalence between such diagrams
induces a weak equivalence of colimits. (Cisinski, Prop. 2.3.13, Cors 2.3.18, 2.3.19; Hovey, Thm 5.1.3 for
direct categories.)

*Needs:* §1.1.1, §3.1.4; Mathlib `ModelCategory.mk'`.

**3.2.7.** Prove the dual statements for homotopy cartesian squares: a pullback square in which all maps are
fibrations between fibrant objects is homotopy cartesian; a square is homotopy cartesian exactly when its
transpose is; a square with two parallel weak equivalences is homotopy cartesian; in a homotopy cartesian
square, if a map into the terminal corner is a weak equivalence, so is the parallel map out of the initial
corner; the pasting law: of two squares sharing an edge, if the one containing the terminal corner of the
composite rectangle is homotopy cartesian, the other is homotopy cartesian exactly when the composite
rectangle is; invariance under levelwise weak equivalence of squares; and the dual of §3.2.5 for cospans
of fibrant objects whose legs are fibrations. (Cisinski, Def. 2.3.22, Props 2.3.25, 2.3.26, Cor. 2.3.17,
dualized.)

*Needs:* §3.1.2, §3.2.2–§3.2.5; Mathlib model structure on `Cᵒᵖ`.

### 3.3 Properness

**3.3.1.** Define `IsLeftProper`: the pushout of a weak equivalence along a cofibration is a weak
equivalence; and `IsRightProper` dually. Prove: `C` is right proper exactly when `Cᵒᵖ` is left proper;
properness passes to `Over` and `Under` categories. (HTT, Def. A.2.4.1.)

*Needs:* Mathlib `ModelCategory.over`, `ModelCategory.under`, the model structure on `Cᵒᵖ`.

**3.3.2.** Prove: in any model category, the pushout of a weak equivalence between cofibrant objects along a
cofibration is a weak equivalence, and every pushout square of a map between cofibrant objects along a
cofibration is homotopy cocartesian. Hence a model category in which every object is cofibrant is left
proper. (Cisinski, Prop. 2.3.27, Cor. 2.3.28; HTT, Prop. A.2.4.2.)

*Proof route.* Cisinski's. For `x : X ⟶ X'`, pushout along `x` is left adjoint to composition with `x`,
`x^* : Under X' ⥤ Under X`; this is a Quillen adjunction (§2.1.2), with derived adjunction
`Lx_! ⊣ Ho(x^*)` (§2.1.3). The cofibrant objects of `Under X` are the cofibrations `X ⟶ Y`, and the derived
unit at such an object is the image of the map `Y ⟶ Y'` of the pushout square (§1.1.2); by §1.1.4 these
maps are all weak equivalences exactly when `Lx_!` is fully faithful. The functor `x^*` preserves and
detects weak equivalences, and every map of the homotopy category of `Under X'` is isomorphic to the image
of a map between bifibrant objects, so `Ho(x^*)` is conservative by §1.1.4; hence `Lx_!` is fully faithful
exactly when the derived adjunction is an equivalence. Choosing the homotopy categories, `x ↦ Ho(x^*)` is a
functor from `C` to the opposite of the category of categories, in a larger universe, and isomorphism
classes of functors, in which the equivalences are the isomorphisms. It sends trivial cofibrations to
equivalences, pushouts of trivial cofibrations being trivial cofibrations, so by Brown's lemma (§1.1.1) it
sends weak equivalences between cofibrant objects to equivalences. For the second assertion factor the map
between cofibrant objects as a cofibration followed by a weak equivalence. The square is then the pasting
of two pushout squares: the first is homotopy cocartesian by §3.2.3, and the second, whose two parallel
maps are weak equivalences by the first assertion, by §3.2.4; paste by §3.2.4.

*Needs:* §1.1.1, §1.1.2, §1.1.4, §2.1.2, §2.1.3, §3.2.3, §3.2.4; Mathlib `BifibrantObject.toHoCat`.

**3.3.3.** Prove: in a left proper model category every pushout square one of whose legs is a cofibration is
homotopy cocartesian. (HTT, Prop. A.2.4.4.)

*Needs:* §3.1.2, §3.2.3, §3.2.4, §3.3.1.

**3.3.4.** Prove: in any model category the pullback of a weak equivalence between fibrant objects along a
fibration is a weak equivalence and the square is homotopy cartesian; in a right proper model category
every pullback square one of whose legs is a fibration is homotopy cartesian. (Cisinski, Prop. 2.3.27,
Cor. 2.3.28, dualized; HTT, Prop. A.2.4.4.)

*Needs:* §3.2.7, §3.3.1–§3.3.3.

**3.3.5.** Prove the gluing lemma: a map of spans of cofibrant objects whose legs toward one side are
cofibrations and whose three components are weak equivalences induces a weak equivalence of pushouts;
dually for cospans of fibrant objects whose legs toward one side are fibrations. (Cisinski, Cor. 2.3.29.)

*Proof route.* By §3.3.2 both pushout squares are homotopy cocartesian. By §3.1.2 the cocone of the second
pushout, composed with the map of spans, exhibits its point as a homotopy colimit of the first span. The
map of pushouts is compatible with the two cocones on the first span, so its image in the homotopy category
is the isomorphism of §3.1.2, and it is a weak equivalence by §1.1.4. The dual statement is the first one
for `Cᵒᵖ`.

*Needs:* §1.1.4, §3.1.2, §3.3.2; Mathlib the model structure on `Cᵒᵖ`.

**Checks.**

- Pushing weak equivalences along arbitrary maps fails: in bounded-below cochain complexes of abelian
  groups, with `D` the complex `ℤ = ℤ` in degrees `n`, `n + 1` and `S` the complex `ℤ` in degree `n`, the
  pushout of the quasi-isomorphism `D ⟶ 0` along the projection `D ⟶ S`, which is not a monomorphism, is
  `S ⟶ 0`, which is not a quasi-isomorphism.
- The square with corners `S ⟵ 0 ⟶ 0` and terminal corner `S` is a pushout along a cofibration and is
  homotopy cocartesian; the square `0 ⟵ S ⟶ 0` with terminal corner `0` is a pushout and is not homotopy
  cocartesian: the homotopy pushout is the shift of `S`.

### Dependencies

Layers 1, 2.

## Layer 4: Cofibrantly generated, combinatorial and accessible model categories

### 4.1 The three classes

**4.1.1.** Define: a model category is *cofibrantly generated* by small sets `I`, `J` (data) when `I` and `J`
admit the small object argument, the cofibrations are `I.rlp.llp` and the trivial cofibrations
`J.rlp.llp`; *combinatorial* when it is cofibrantly generated and locally presentable; *accessible* when it
is locally presentable and both of its weak factorization systems are accessible. Prove: combinatorial
implies accessible. (Hovey, Def. 2.1.17; HTT, Def. A.2.6.1; HKRS, Def. 3.1.6, Cor. 3.1.7; Rosický,
Def. 5.1.)

*Needs:* Part WeakFactorizationSystems §3.2.1, §3.2.2.

**4.1.2.** Prove: in an accessible model category, for functorial factorizations of its two weak
factorization systems with accessible middle-object functors (§4.1.1), the functors `Arrow C ⥤ Arrow C`
giving the two factors are accessible, and so are the induced functorial cofibrant and fibrant
replacements `C ⥤ C`. (Standard.)

*Needs:* §4.1.1.

**4.1.3.** Prove: in a combinatorial model category the weak equivalences, the fibrations and the trivial
fibrations form accessible, accessibly embedded replete full subcategories of the arrow category. (HTT,
Cor. A.2.6.8.)

*Proof route.* A combinatorial model category `C` is locally presentable, so `Arrow C` is accessible and
every object of `C` is presentable. The fibrations are the maps with the right lifting property against `J`,
and the trivial fibrations against `I` (§4.1.1). A map `p : X ⟶ Y` has the right lifting property against
`i : A ⟶ B` exactly when the map of sets `Hom(B, X) ⟶ Hom(B, Y) ×_{Hom(A, Y)} Hom(A, X)` is surjective. As
`A` and `B` are presentable and pullbacks of sets commute with filtered colimits, the assignment of this map
to `p` is an accessible functor `Arrow C ⥤ Arrow (Type w)`. The surjections form an accessible, accessibly
embedded replete full subcategory of `Arrow (Type w)` (a Check of Part AccessibleLimits §6.2), so each class
is the intersection, over `i` in the small set `J` or `I`, of preimages of the surjections under accessible
functors, accessible and accessibly embedded by Part AccessibleLimits §6.2.1 and §6.2.2. A map is a weak
equivalence exactly when the second factor of its (trivial cofibration, fibration) factorization, chosen
functorial with accessible factor functors (§4.1.2), is a trivial fibration, so the weak equivalences are
the preimage of the trivial fibrations under an accessible functor.

*Needs:* §4.1.1, §4.1.2; Part AccessibleLimits §6.2.1, §6.2.2, and the surjections of `Arrow (Type w)`
(a Check of its §6.2); Mathlib `Comma.isCardinalAccessibleCategory` (the instance for `Arrow`).

**4.1.4.** Prove the recognition theorem for cofibrantly generated model structures: for a category with
small limits and colimits, a class `W` with two out of three and stable under retracts, and small sets `I`,
`J` admitting the small object argument with `J.rlp.llp ≤ W ⊓ I.rlp.llp`, `I.rlp ≤ W ⊓ J.rlp` and one of `W
⊓ I.rlp.llp ≤ J.rlp.llp`, `W ⊓ J.rlp ≤ I.rlp`, there is a model structure cofibrantly generated by `I`, `J`
with weak equivalences `W`. (Hovey, Thm 2.1.19, whose hypothesis on `J` asks only the relative `J`-cell
complexes to lie in `W ⊓ I.rlp.llp`.)

*Needs:* Mathlib `ModelCategory.mk'`; Part WeakFactorizationSystems §1.1.1.

**Checks.**

- The trivial structure on sets is combinatorial with `I` the two maps `∅ ⟶ ∗` and `∗ ⊔ ∗ ⟶ ∗` and `J`
  empty. The injective–surjective structure is combinatorial with `I = J = {∅ ⟶ ∗}`.
- Cofibrant generation is data: the injective–surjective structure is also generated by `I = J` the set of
  inclusions `{1, …, m} ⊆ {1, …, n}`.

### 4.2 Smith's recognition theorem

**4.2.1.** Define the solution-set condition for a class `W` at a set of maps `I`: for each `i` in `I` there
is a small set `W_i ≤ W` such that every commutative square from `i` to a map of `W` factors through a map of
`W_i`. Prove: an accessible, accessibly embedded `W` satisfies it at every small set. (Beke, Def. 1.5,
Prop. 1.15.)

*Needs:* Mathlib solution-set condition for accessible functors.

**4.2.2.** Prove Smith's theorem: let `C` be locally presentable, `W` a class with two out of three and
stable under retracts, and `I` a small set of maps such that `I.rlp ≤ W`, the class `I.rlp.llp ⊓ W` is stable
under pushouts and transfinite composition, and `W` satisfies the solution-set condition at `I`. Then there
is a combinatorial model structure on `C` with weak equivalences `W`, cofibrations `I.rlp.llp` and
fibrations `(I.rlp.llp ⊓ W).rlp`. (Beke, Thm 1.7; HTT, Prop. A.2.6.10, which asks `W` to be accessible,
giving the solution-set condition by §4.2.1.)

*Proof route.* Beke's: the solution sets give, by two small object arguments, a small set `J` of maps of
`I.rlp.llp ⊓ W` such that every map of `W` factors as a `J`-cell map followed by a map of `I.rlp`; then
`J.rlp.llp = I.rlp.llp ⊓ W` by the retract argument, and §4.1.4 applies.

*Needs:* §4.1.4, §4.2.1; Part WeakFactorizationSystems §2.1.1, §2.1.2; Part AccessibleLimits §7.1.1.

**4.2.3.** Prove the pseudo-generating form: let `C` be locally presentable and `I`, `Λ ≤ I.rlp.llp` small
sets whose sources `A` are cofibrant, that is, the map from the initial object to `A` is in `I.rlp.llp`.
Call a map `f` a weak equivalence when there is a square from `f` to a map `f'` of `I.rlp` whose horizontal
maps are transfinite composites of pushouts of maps of `Λ`. If this class has two out of three and is stable
under retracts, and its intersection with `I.rlp.llp` is stable under pushouts and transfinite composition,
then there is a combinatorial model structure with these weak equivalences and cofibrations `I.rlp.llp`, and
its trivial fibrations are `I.rlp`. (Simpson, Thm 9.9.7 of the arXiv version, Thm 8.7.3 in print.)

*Proof route.* Simpson's. A map of `I.rlp` is a weak equivalence, through the square with
identity horizontal maps. For a large enough regular cardinal `κ`, every weak equivalence is a
`κ`-filtered colimit in the arrow category of weak equivalences between `κ`-presentable objects, by
presenting the horizontal maps of its square as `κ`-filtered colimits of transfinite composites of
pushouts of maps of `Λ` between `κ`-presentable objects (Simpson, Lemma 9.9.1, Prop. 9.9.3). The maps of
`I` being `κ`-presentable in the arrow category, this gives the solution-set condition at `I`, and §4.2.2
applies; its trivial fibrations are `I.rlp.llp.rlp = I.rlp`.

*Needs:* §4.2.1, §4.2.2; Part WeakFactorizationSystems §1.1.1.

**4.2.4.** Prove the left proper form: let `C` be locally presentable, `W` a class containing the
isomorphisms, with two out of three, stable under filtered colimits and generated under filtered colimits
in the arrow category by a small subset, and `I` a small set of maps such that `I.rlp ≤ W` and, in every
vertical composite of two pushout squares whose top map is in `I` and whose lower left vertical map is in
`W`, the lower right vertical map is in `W`. Then there is a left proper combinatorial model structure with
weak equivalences `W` and cofibrations `I.rlp.llp`. (HTT, Def. A.2.6.12, Prop. A.2.6.15.)

*Proof route.* The class of maps along whose pushouts `W` is preserved contains `I` and is closed under the
operations generating `I.rlp.llp`; this gives the stability hypothesis of §4.2.2 and left properness; the
hypothesis on `W` gives accessibility, so §4.2.1 applies.

*Needs:* §4.2.1, §4.2.2, §3.3.1; Part WeakFactorizationSystems §2.1.2.

**Checks.**

- For `W` the bijections of sets and `I` the two maps of the first Check of §4.1, §4.2.2 gives the trivial
  structure; with `I = {∅ ⟶ ∗}` alone the hypothesis `I.rlp ≤ W` fails, surjections not being bijections.
- For `W` all maps and `I = {∅ ⟶ ∗}`, §4.2.2 gives the injective–surjective structure.

### 4.3 The canonical model structure on small categories

**4.3.1.** Prove: the category `Cat` of small categories is locally finitely presentable, and the
categories with finitely many objects and morphisms are finitely presentable in it; in particular the
empty category, the point, the two-point discrete category, the arrow `[1]`, the parallel pair, and the
category with two objects and one isomorphism between them. (Standard.)

*Proof route.* Filtered colimits in `Cat` are computed on the sets of objects and of morphisms, filtered
colimits of sets commuting with the finite limit of composable pairs; a functor out of a finite category is
a finite family of objects and morphisms subject to finitely many equations, hence factors, essentially
uniquely, through a stage of a filtered colimit. The arrow `[1]` is a strong generator: a monomorphism of
`Cat` through which every functor out of `[1]` factors is bijective on morphisms. Conclude with the
colimits in `Cat`.

*Needs:* Mathlib colimits in `Cat`, `IsCardinalLocallyPresentable.iff_exists_isStrongGenerator`.

**4.3.2.** Prove: the category of small categories has a combinatorial model structure whose weak
equivalences are the equivalences of categories, whose cofibrations are the functors injective on objects
and whose fibrations are the isofibrations; it is generated by the functors from the empty category to the
point, from the two-point discrete category to `[1]`, from the parallel pair to `[1]`, and by the inclusion of
an object in the category with two objects and one isomorphism; every object is cofibrant and fibrant, and
it is left and right proper. (Joyal–Tierney, *Strong stacks and classifying spaces*, the model structure on
internal categories, for the topos of sets; Rezk, *A model category for categories*, the main theorem.)

*Needs:* §4.1.4, §4.3.1, §3.3.1, §3.3.2, §3.3.4; Part WeakFactorizationSystems §2.1.1; Part AccessibleLimits
§3.2.1.

### Dependencies

Layers 1–3; Parts AccessibleLimits, WeakFactorizationSystems.

## Layer 5: Induced model structures

### 5.1 The acyclicity theorem

**5.1.1.** Prove: let `M` be a model category and `U : C ⥤ M` a right adjoint such that both weak
factorization systems of `M` have right-liftings along `U`, with `C` having finite limits and colimits. The
right-induced model structure on `C` exists exactly when every map with the left lifting property against
the maps that `U` sends to fibrations is sent by `U` to a weak equivalence. Dually for a left adjoint
`V : K ⥤ M`: the left-induced structure exists exactly when every map with the right lifting property against
the maps that `V` sends to cofibrations is sent by `V` to a weak equivalence. (HKRS, Prop. 2.1.4; GKR,
Prop. 2.3.)

*Needs:* Mathlib `ModelCategory.mk'`; Part WeakFactorizationSystems §1.1.3, §4.1.1.

**5.1.2.** Prove the acyclicity theorem: for an accessible model category `M` and adjunctions as in §5.1.1
with `C`, `K` locally presentable, the induced structures exist exactly when the acyclicity conditions hold,
and they are accessible. (GKR, Cor. 2.7; HKRS, Cor. 3.3.4.)

*Needs:* §5.1.1, §4.1.1; Part WeakFactorizationSystems §4.2.3; Part AccessibleLimits §7.1.1.

**5.1.3.** Prove: for `M` combinatorial with generators `I`, `J` and `F ⊣ U`, `C` locally presentable, a
right-induced structure is combinatorial with generators `I.map F`, `J.map F`. For `M` cofibrantly generated
and `C` with small limits and colimits such that `I.map F` and `J.map F` admit the small object argument,
the right-induced structure exists exactly when `U` sends `(J.map F).rlp.llp` into weak equivalences.
(Hovey, Thm 2.1.19; Berger–Moerdijk, §2.5; Crans, the transfer theorem along a right adjoint.)

*Needs:* §4.1.4, §5.1.1; Part WeakFactorizationSystems §1.1.2, §4.2.4.

### 5.2 Criteria for acyclicity

**5.2.1.** Prove the cylinder criterion: for an accessible `M` and a left adjoint `V : K ⥤ M` with `K` locally
presentable, the left acyclicity condition holds if every object `X` of `K` has a map `QX ⟶ X` sent by `V` to
a weak equivalence with `V(QX)` cofibrant, every map of `K` lifts to these, and the fold map of each `QX`
factors as a map sent by `V` to a cofibration followed by one sent to a weak equivalence. (HKRS,
Thm 2.2.1.)

*Needs:* §5.1.2.

**5.2.2.** Prove the path-object criterion: for a right adjoint `U : C ⥤ M` with the right-lifted weak
factorization systems, the right acyclicity condition holds if every object `X` of `C` has a map `X ⟶ RX`
sent by `U` to a weak equivalence with `U(RX)` fibrant, every map of `C` lifts to these, and the diagonal of
each `RX` factors as a map sent by `U` to a weak equivalence followed by one sent to a fibration. (HKRS,
Thm 2.2.1, by the dual argument; Berger–Moerdijk, §2.6.)

*Needs:* §5.1.1.

### 5.3 Algebras and coalgebras

**5.3.1.** Prove: for an accessible model category `M`, an accessible monad `T` and an accessible comonad
`P` on `M`, the categories of `T`-algebras and of `P`-coalgebras are locally presentable, so §5.1.2 applies
to their forgetful functors; given a distributive law of `P` over `T` and both induced structures, the
category of bialgebras carries the structures induced from algebras and from coalgebras. (HKRS,
Cor. 2.3.5.)

*Needs:* §5.1.2; Part AccessibleLimits §5.2.1, §5.2.2, §7.1.3.

**Checks.**

- Right induction from the injective–surjective structure on sets to groups along the forgetful functor
  exists by §5.1.3: all maps are weak equivalences, so acyclicity is vacuous; fibrations are the surjective
  homomorphisms.
- Right induction can fail. On `Set × Set` take the product of the trivial structure and the
  injective–surjective structure, and induce along the diagonal functor from sets, which is right adjoint
  to the coproduct. The induced weak equivalences are the bijections and the induced fibrations the
  surjections; the injections lift against the surjections and are not all bijections, so right acyclicity
  fails, and indeed bijections with surjections as fibrations are not part of a model structure.

### Dependencies

Layers 1–4; Parts AccessibleLimits, WeakFactorizationSystems.

## Layer 6: Diagram categories

### 6.1 Projective and injective model structures

**6.1.1.** Prove: a small product of model categories is a model category with componentwise classes; a
product of accessible ones is accessible.

*Needs:* §4.1.1; Part WeakFactorizationSystems §3.2.3.

**6.1.2.** Prove: for an accessible model category `M` and a small category `D`, the projective model
structure (levelwise weak equivalences and fibrations) and the injective model structure (levelwise weak
equivalences and cofibrations) on `D ⥤ M` exist and are accessible. (HKRS, Thm 3.4.1; HTT, Prop. A.2.8.2
for combinatorial `M`.)

*Proof route.* Restriction to the objects of `D` has a left adjoint and a right adjoint, the Kan
extensions. Right acyclicity: for `i` with the left lifting property against levelwise fibrations and `p` a
fibration of the product, the right Kan extension of `p` is levelwise a product of components of `p`, hence
a levelwise fibration, so the restriction of `i` lifts against every fibration and is a trivial cofibration.
Left acyclicity is dual, with coproducts of cofibrations.

*Needs:* §5.1.2, §6.1.1; Part AccessibleLimits §7.1.4; Mathlib `Functor.lan`, `Functor.ran`.

**6.1.3.** Prove: for a combinatorial `M` with generators `I_M`, `J_M`, the projective structure is
combinatorial with generators the maps `D(d, −) · i` for `d` in `D` and `i` in `I_M`, respectively `J_M`.
For a cofibrantly generated `M` with small limits and colimits such that these two sets of maps admit the
small object argument, the projective structure exists and is cofibrantly generated by them. (Hirschhorn,
Thm 11.6.1; HTT, Prop. A.2.8.2.)

*Needs:* §5.1.3.

**6.1.4.** Prove, for an accessible model category `M` and a small category `D`: projective cofibrations
are levelwise cofibrations and injective fibrations are levelwise fibrations; the identity is a left
Quillen equivalence from the projective to the injective structure; each of the two structures is left
proper when `M` is, and right proper when `M` is. (HTT, Rems A.2.8.4, A.2.8.5; the Quillen equivalence by
§2.2.2.)

*Needs:* §6.1.2, §2.2.2, §3.3.1.

### 6.2 Functoriality and homotopy Kan extensions

**6.2.1.** Prove: for `f : D ⥤ D'` between small categories and accessible `M`, `f_! ⊣ f^*` is a Quillen
adjunction for the projective structures and `f^* ⊣ f_*` for the injective ones; a Quillen adjunction
`M ⇄ M'` induces Quillen adjunctions on diagram categories for both structures. (HTT, Prop. A.2.8.7,
Rem. A.2.8.6.)

*Needs:* §6.1.2, §2.1.1.

**6.2.2.** Prove: for an accessible model category `M` and a small category `J`, `colim : (J ⥤ M) ⥤ M`
composed with a localization `L` of `M` has a left derived functor `Lcolim` for the levelwise weak
equivalences, left adjoint to `Ho(const)` by the adjunction derived from `colim ⊣ const` (§2.1.3), so the
hypothesis of §3.1.3 holds: `Lcolim` is the homotopy colimit functor on the homotopy category of `J ⥤ M`,
and a cocone on `F` with point `X`
exhibits a homotopy colimit exactly when the induced map `Lcolim F ⟶ L X` is an isomorphism. The colimit
cocone of a projectively cofibrant diagram exhibits a homotopy colimit, and every diagram `F` receives a
levelwise trivial fibration `F' ⟶ F` from a projectively cofibrant `F'`, so that `Lcolim F` is isomorphic to
`L (colim F')`. Dually, `lim` composed with the localization has a right derived functor `Rlim`, right adjoint
to `Ho(const)`, the homotopy limit functor; the limit cone of an injectively fibrant diagram exhibits a
homotopy limit, and every diagram `F` maps by a levelwise trivial cofibration `F ⟶ F''` to an injectively
fibrant `F''`, so that `Rlim F` is isomorphic to `L (lim F'')`. A cocone on `F` itself need not exhibit a
homotopy colimit (Checks below). (Cisinski, 2.3.14, Def. 2.3.20, Ex. 2.3.21; HTT, text after Prop. A.2.8.7 and
Rem. A.2.8.8, for homotopy limits in combinatorial `M`.)

*Proof route.* By §6.2.1 for the functor from `J` to the terminal category, `colim ⊣ const` is a Quillen
adjunction for the projective structure and `const ⊣ lim` for the injective one (§6.1.2). Apply §3.1.4 to
the projective structure, and to `Mᵒᵖ` with the model structure on `Jᵒᵖ ⥤ Mᵒᵖ` transported from the
opposite of the injective structure along `(J ⥤ M)ᵒᵖ ≌ Jᵒᵖ ⥤ Mᵒᵖ`. The replacements are the
factorizations of `∅ ⟶ F` in the projective structure and of `F ⟶ ∗` in the injective one; projective
trivial fibrations and injective trivial cofibrations are levelwise.

*Needs:* §2.1.3, §3.1.4, §6.1.2, §6.2.1; Mathlib the model structure on `Cᵒᵖ`, `ModelCategory.transport`.

**6.2.3.** Define: for a category with weak equivalences `(M, W)`, small categories `D`, `D'`, and
`f : D ⥤ D'`, `F : D ⥤ M`, `G : D' ⥤ M`, a map `F ⟶ f^* G` *exhibits `G` as a homotopy left Kan extension of
`F` along `f`* by the universal property of §3.1.1 with `Ho(f^*)` in place of `Ho(const)`; dually for right
Kan extensions. Prove, for an accessible model category `M`, the analogues of §3.1.2–§3.1.4 with the
projective and injective structures. (HTT, text after Prop. A.2.8.7, Rem. A.2.8.8.)

*Needs:* §1.1.4, §2.1.3, §3.1.1, §6.1.2, §6.2.1.

**6.2.4.** Prove the pointwise criterion, for an accessible model category `M` and small categories `D`,
`D'`: `F ⟶ f^* G` exhibits a homotopy left Kan extension exactly when for
every object `d'` of `D'` the induced cocone exhibits `G d'` as a homotopy colimit of `F` restricted to the
comma category `f ↓ d'`. Dual statement. (HTT, Prop. A.2.8.9.)

*Proof route.* The comma square is Guitart exact, and restriction along the projection of a comma category
of this form preserves projectively cofibrant diagrams.

*Needs:* §6.2.3; Mathlib `GuitartExact`.

**6.2.5.** Prove, for an accessible model category: if `J` has a terminal object `t`, a cocone on `F : J ⥤ M`
exhibits a homotopy colimit exactly when its component at `t` is a weak equivalence; restriction along a
functor `u : J' ⥤ J` that is a right adjoint preserves cocones exhibiting homotopy colimits; and if
`F ⟶ pr^* G` exhibits `G : J ⥤ M` as a homotopy left Kan extension of `F : J × J' ⥤ M` along the projection
`pr : J × J' ⥤ J`, then a cocone on `G` exhibits a homotopy colimit exactly when the composite cocone on `F`
does.

*Proof route.* For the last clause, `colim` over `J × J'` is the composite of `pr_!` and `colim` over `J`,
both left Quillen for the projective structures (§6.2.1), so by §1.1.3 `Lcolim` over `J × J'` is the
composite of `L pr_!` and `Lcolim` over `J`. The map from `Lcolim F` to the point of the composite cocone
is then `Lcolim (L pr_! F) ⟶ Lcolim G`, an isomorphism by §6.2.3, followed by the map from `Lcolim G` to the
point of the cocone on `G`.

*Needs:* §1.1.3, §6.2.2, §6.2.3, §6.2.4.

**6.2.6.** Prove: for a left Quillen bifunctor `⊗ : C₁ ⥤ C₂ ⥤ C₃` that is the left adjoint of an
adjunction of two variables, between accessible model categories with small colimits, and a small category
`D`, the functor tensor product `C₁^{Dᵒᵖ} × C₂^D ⥤ C₃`, the coend of `X(d) ⊗ Y(d')`, is a left Quillen
bifunctor for the projective structure on one side and the injective structure on the other. (HTT,
Rem. A.2.9.27.)

*Proof route.* For the projective structure on `C₂^D`, the injective case being symmetric, through the
adjunction of two variables, which needs no generators: the functor tensor product is the left adjoint of
an adjunction of two variables, so it preserves initial objects in each variable, and its pullback-hom
of an injective cofibration `i` of `C₁^{Dᵒᵖ}` and a fibration `p` of `C₃` is, at `d`, the pullback-hom of
`i(d)` and `p`. By Mathlib `ParametrizedAdjunction.hasLiftingProperty_iff`, a projective
cofibration `j` gives `i □ j` lifting against `p` exactly when `j` lifts against that pullback-hom. Since
injective cofibrations are levelwise, each `i(d)` is a cofibration, and §2.4.1 with the same lemma makes
the pullback-hom of `i(d)` and `p` a fibration, trivial if `i` or `p` is; projective cofibrations lift
against levelwise trivial fibrations and projective trivial cofibrations against levelwise fibrations.

*Needs:* §2.4.1, §6.1.2; Mathlib `coend`, `ParametrizedAdjunction.hasLiftingProperty_iff`,
`Functor.PullbackObjObj`.

**Checks.**

- For `D` the category with one object and endomorphism monoid a group `G`, and `M` sets with the trivial
  structure, the projective and injective structures coincide. For `M` the injective–surjective structure,
  a `G`-set is projectively cofibrant exactly when `G` acts freely on it, and every `G`-set is injectively
  cofibrant.
- A cocone on a diagram need not exhibit its homotopy colimit, though a cofibrant replacement's colimit
  cocone does. In bounded-below cochain complexes of abelian groups, with cofibrations the monomorphisms
  and the projective structure on spans of §3.2.1 (this category is not locally presentable, so `Lcolim`
  here is that of §3.1.4), take the span `0 ⟵ S ⟶ 0`, `S` the complex `ℤ` in degree
  `n`. Every cocone on it factors through the colimit cocone with point `0`, so its map from `Lcolim`
  factors through `L 0 = 0`. The span `D' ⟵ S ⟶ D'`, with `D'` the complex `ℤ = ℤ` in degrees `n − 1`, `n`
  containing `S` in degree `n`, is projectively cofibrant and maps to `0 ⟵ S ⟶ 0` by a levelwise
  quasi-isomorphism; its colimit `D' ⊔_S D'` has `ℤ ⊕ ℤ` in degree `n − 1`, `ℤ` in degree `n` and
  differential the sum, so its only cohomology is `ℤ` in degree `n − 1`: `Lcolim` is the shift of `S`,
  which is not `0`.
- For `D` the arrow category the projective cofibrant objects are the cofibrations between cofibrant
  objects and the injective fibrant objects the fibrations between fibrant objects; in simplicial sets with
  cofibrations the monomorphisms, the arrow `Δ[0] ⊔ Δ[0] ⟶ Δ[0]` is injectively cofibrant and not
  projectively cofibrant.

### Dependencies

Layers 1–5; Parts AccessibleLimits, WeakFactorizationSystems.

## Downstream consumers

Part ReedyCategories uses §1.1.1, §2.1.1, §2.4.1, §3.1.4, §3.2.1, §4.1.1 and §6.1.2. Part
CylinderModelStructures uses §2.1.1, §2.3.2, §3.3.2, §4.1.1 and §4.2.3. Part KanQuillen uses §2.1.1, §2.3.2,
§3.1.4, §3.2.2–§3.2.4, §3.2.6, §3.3.1, §3.3.2, §3.3.4, §3.3.5, §4.1.1, §6.1.3 and §6.2.2. Part
MonoidalModelCategories uses §1.1.1, §1.1.4, §1.3.1, §2.1.1–§2.1.3, §2.2.1, §2.4.1, §3.1.4, §3.2.5, §3.3.1,
§3.3.5, §4.1.1, §5.1.3, §5.2.1, §6.1.1–§6.1.3, §6.2.2 and §6.2.6. Part EnrichedHomotopyTheory uses §1.1.1,
§2.1.1, §2.2.1, §3.1.1, §3.3.1, §4.1.3, §4.1.4, §4.3.2, §5.1.2, §5.1.3, §6.1.2 and §6.2.2. Part
BousfieldLocalization uses §1.1.1, §1.1.4, §2.1.1, §2.1.3, §2.1.4, §2.2.1, §2.3.2, §2.4.1, §3.1.1, §3.1.4,
§3.2.6, §3.3.1, §3.3.5, §4.1.1–§4.1.3, §4.2.1, §4.2.2, §6.1.2–§6.1.4 and §6.2.2.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's `HomotopicalAlgebra.ModelCategory` with `mk'`, its
model structures on `Cᵒᵖ`, `Over X` and `Under X` and its transport along equivalences; cylinders, path
objects, homotopy relations and the fundamental lemma; the homotopy categories of cofibrant, fibrant and
bifibrant objects; the left derivability structure of cofibrant objects and the right derivability structure
of fibrant objects; Mathlib's localizer morphisms, derivability structures, pointwise and total derived
functors, derived functors of bifunctors, derived adjunctions, Guitart exact squares; Tau Ceti's absoluteness
of derived functors computed by a derivability structure (see "From Tau Ceti").

The roadmap GeneralizedCohomology (stage G2) constructs the model structures it uses on pointed simplicial
sets `Under Δ[0]` and on symmetric spectra, and owns those instances; Mathlib's `ModelCategory.under` is the
model structure on `Under X` for every model category, and §6.1.2 the projective and injective structures for
every accessible model category.

Not in this roadmap: Reedy model structures (Part ReedyCategories); model structures built from cylinders
(Part CylinderModelStructures); monoidal and enriched model categories (Part MonoidalModelCategories); left
Bousfield localization (Part BousfieldLocalization).

## Exact supplier contracts

### From Mathlib

- `AlgebraicTopology/ModelCategory/`: `ModelCategory`, `ModelCategory.mk'`, `CategoryWithCofibrations`,
  `CategoryWithFibrations`, `CategoryWithWeakEquivalences`, `cofibrations`, `fibrations`, `weakEquivalences`,
  `trivialCofibrations`, `trivialFibrations`, `IsCofibrant`, `IsFibrant`, `CofibrantObject`, `FibrantObject`,
  `BifibrantObject`, `ModelCategory.over`, `ModelCategory.under`, the instance on `Cᵒᵖ`,
  `ModelCategory.transport`; `Cylinder`, `PathObject`, `LeftHomotopyRel`, `RightHomotopyRel`,
  `leftHomotopyRel_iff_rightHomotopyRel`; `CofibrantBrownFactorization`, `FibrantBrownFactorization`;
  `bijective_leftHomotopyClassToHom`; `BifibrantObject.HoCat`, `BifibrantObject.toHoCat` with
  `toHoCat.IsLocalization`; `CofibrantObject.localizerMorphism` with its `IsLocalizedEquivalence` and
  `IsLeftDerivabilityStructure` instances; `FibrantObject.localizerMorphism` with
  `IsRightDerivabilityStructure`; `BifibrantObject.localizerMorphism` and the two inclusions of bifibrant
  objects with `IsLocalizedEquivalence`.
- `CategoryTheory/Localization/`: `Functor.IsLocalization`, `LocalizerMorphism`,
  `LocalizerMorphism.localizedFunctor`, `IsLocalizedEquivalence`, `LeftResolution`, `RightResolution`,
  `IsLeftDerivabilityStructure`, `IsRightDerivabilityStructure`, `IsLeftDerivabilityStructure.mk'`,
  `IsRightDerivabilityStructure.mk'`, the
  product of derivability structures, `LocalizerMorphism.Derives`,
  `Derives.hasPointwiseLeftDerivedFunctor`, `Derives.isLeftDerivedFunctor_iff_isIso` and duals,
  `Adjunction.localization`.
- `CategoryTheory/Functor/Derived/`: `IsLeftDerivedFunctor`, `IsRightDerivedFunctor`,
  `HasLeftDerivedFunctor`, `HasPointwiseLeftDerivedFunctor`, `totalLeftDerived`, `IsLeftDerivedFunctor₂`,
  `HasLeftDerivedFunctor₂`, `Adjunction.derived`.
- `CategoryTheory/GuitartExact/`: `TwoSquare.GuitartExact`, the comma-square and base-change statements.
- `CategoryTheory/LiftingProperties/Adjunction.lean`: `Adjunction.hasLiftingProperty_iff`.
  `CategoryTheory/LiftingProperties/ParametrizedAdjunction.lean`:
  `ParametrizedAdjunction.hasLiftingProperty_iff`.
  `CategoryTheory/Limits/Shapes/Pullback/PullbackObjObj.lean`: `Functor.PushoutObjObj`,
  `Functor.PullbackObjObj`. `CategoryTheory/Limits/Shapes/End.lean`: `coend`.
- `CategoryTheory/Category/Cat/Colimit.lean`: colimits in `Cat`. `CategoryTheory/Presentable/`:
  `IsCardinalLocallyPresentable.iff_exists_isStrongGenerator`, the solution-set condition for accessible
  functors (`SolutionSetCondition.lean`), `Comma.isCardinalAccessibleCategory` with the instance for `Arrow`.
- `CategoryTheory/MorphismProperty/`: `functorCategory`, `HasTwoOutOfThreeProperty`, and the contract of
  Part WeakFactorizationSystems.
- `CategoryTheory/Functor/KanExtension/`: `Functor.lan`, `Functor.ran`, `lanAdjunction`, `ranAdjunction`,
  pointwise Kan extensions. `CategoryTheory/Limits/Final.lean`: `Functor.Final`, `Functor.Initial`.
- `Algebra/Homology/ModelCategory/Injective.lean`: the model structure on `CochainComplex.Plus C` for an
  abelian category with enough injectives, used in Checks.

### From Tau Ceti

- At the pinned revision:
  `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean`, with
  `CategoryTheory.LocalizerMorphism.Derives.isLeftDerivedFunctor_comp`,
  `CategoryTheory.LocalizerMorphism.Derives.isRightDerivedFunctor_comp` (§1.1.2) and
  `CategoryTheory.LocalizerMorphism.Derives.isLeftDerivedFunctor₂_comp` (§1.3.1).

### From TauCetiRoadmap.ModelCategoryTheory, Part AccessibleLimits

§3.2.1 (isofibrations), §5.2.1, §5.2.2 (accessibility of categories of coalgebras and algebras), §6.2.1
(preimages of accessibly embedded subcategories), §6.2.2 (small intersections of them) with the accessibility
of the surjections of `Arrow (Type w)` (a Check of §6.2), §7.1.1 (completeness), §7.1.3 (an accessible
category is complete exactly when it is cocomplete), §7.1.4 (functor categories).

### From TauCetiRoadmap.ModelCategoryTheory, Part WeakFactorizationSystems

§1.1.1–§1.1.3 (lifting classes), §2.1.1, §2.1.2 (small object argument), §3.2.1–§3.2.3 (accessible weak
factorization systems), §4.1.1 (lifted pairs), §4.2.3, §4.2.4 (lifting theorem).

## References

- **Cisinski.** Denis-Charles Cisinski, *Higher Categories and Homotopical Algebra*, Cambridge Studies in
  Advanced Mathematics 180, Cambridge University Press, 2019,
  [author's PDF](https://cisinski.app.uni-regensburg.de/CatLR.pdf). Prop. 2.2.7, Cor. 2.2.19; §2.3:
  Props 2.3.3, 2.3.6, Cor. 2.3.4, Def. 2.3.7, Rem. 2.3.8, Thm 2.3.9, Props 2.3.11–2.3.13, 2.3.14,
  Cors 2.3.17–2.3.19, Def. 2.3.20, Ex. 2.3.21, Def. 2.3.22, Ex. 2.3.23, Rem. 2.3.24, Props 2.3.25–2.3.27,
  Cors 2.3.28, 2.3.29.
- **Hovey.** Mark Hovey, *Model Categories*, Mathematical Surveys and Monographs 63, American Mathematical
  Society, 1999. Lemma 1.1.12; Prop. 1.2.8, Thm 1.2.10; §1.3: Def. 1.3.1, Lemma 1.3.4, Thm 1.3.7,
  Lemma 1.3.10, Def. 1.3.12, Prop. 1.3.13, Cors 1.3.14–1.3.16; Def. 2.1.17, Thm 2.1.19; Prop. 4.3.1;
  Thm 5.1.3.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Prop. A.2.3.1,
  Def. A.2.4.1, Props A.2.4.2, A.2.4.4, Prop. A.2.5.1, Def. A.2.6.1, Cor. A.2.6.8, Prop. A.2.6.10,
  Def. A.2.6.12, Prop. A.2.6.15, Prop. A.2.8.2, Rems A.2.8.4–A.2.8.6, Prop. A.2.8.7, Rem. A.2.8.8,
  Prop. A.2.8.9, Rem. A.2.9.27, Def. A.3.1.1.
- **HKRS.** Kathryn Hess, Magdalena Kędziorek, Emily Riehl and Brooke Shipley, *A necessary and sufficient
  condition for induced model structures*, J. Topol. 10 (2017), 324–369,
  [arXiv:1509.08154](https://arxiv.org/abs/1509.08154). Def. 2.1.3, Prop. 2.1.4, Thm 2.2.1, Cor. 2.3.5,
  Def. 3.1.6, Cor. 3.1.7, Cor. 3.3.4, Thm 3.4.1.
- **GKR.** Richard Garner, Magdalena Kędziorek and Emily Riehl, *Lifting accessible model structures*,
  J. Topol. 13 (2020), 59–76, [arXiv:1802.09889](https://arxiv.org/abs/1802.09889). Prop. 2.3, Cor. 2.7.
- **Rosický.** Jiří Rosický, *Accessible model categories*, Appl. Categ. Structures 25 (2017), 187–196,
  [arXiv:1503.05010](https://arxiv.org/abs/1503.05010). Def. 5.1.
- **Beke.** Tibor Beke, *Sheafifiable homotopy model categories*, Math. Proc. Cambridge Philos. Soc. 129
  (2000), 447–475, [arXiv:math/0102087](https://arxiv.org/abs/math/0102087). Def. 1.5, Thm 1.7, Prop. 1.15.
- **Simpson.** Carlos Simpson, *Homotopy Theory of Higher Categories*, New Mathematical Monographs 19,
  Cambridge University Press, 2012, [arXiv:1001.4071](https://arxiv.org/abs/1001.4071). Lemma 9.9.1,
  Prop. 9.9.3 and Thm 9.9.7 of the arXiv version; Thm 9.9.7 is Thm 8.7.3 of the printed book.
- **Berger–Moerdijk.** Clemens Berger and Ieke Moerdijk, *Axiomatic homotopy theory for operads*, Comment.
  Math. Helv. 78 (2003), 805–831, [arXiv:math/0206094](https://arxiv.org/abs/math/0206094). §2.5, §2.6;
  cited by locator only.
- **Joyal.** André Joyal, *The theory of quasi-categories and its applications*, lecture notes, CRM
  Barcelona, 2008. Prop. E.1.10, as cited in Muro, §1; cited by locator only.
- **Muro.** Fernando Muro, *Dwyer–Kan homotopy theory of enriched categories*, J. Topol. 8 (2015), 377–413,
  [arXiv:1201.1575](https://arxiv.org/abs/1201.1575). §1, for Joyal's Prop. E.1.10.
- **Joyal–Tierney.** André Joyal and Myles Tierney, *Strong stacks and classifying spaces*, in Category
  Theory (Como, 1990), Lecture Notes in Math. 1488, Springer, 1991, cited for its model structure on
  internal categories, for the topos of sets; *Quasi-categories vs Segal spaces*, Contemp. Math. 431 (2007),
  Prop. 7.15.
- **Rezk.** Charles Rezk, *A model category for categories*, unpublished note; its main theorem, the model
  structure on `Cat`.
- **Crans.** Sjoerd E. Crans, *Quillen closed model structures for sheaves*, J. Pure Appl. Algebra 101
  (1995), 35–57; its transfer theorem for cofibrantly generated model structures along a right adjoint.
- **Hirschhorn.** Philip S. Hirschhorn, *Model Categories and Their Localizations*, Mathematical Surveys and
  Monographs 99, American Mathematical Society, 2003. Prop. 8.5.4, Thm 11.6.1; cited by locator only.
- **KM.** Bruno Kahn and Georges Maltsiniotis, *Structures de dérivabilité*, Adv. Math. 218 (2008),
  1286–1318. The source of Mathlib's derivability structures.
