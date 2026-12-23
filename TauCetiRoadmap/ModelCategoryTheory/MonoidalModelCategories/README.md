# Roadmap: monoidal and enriched model categories

**Summary.** This roadmap develops model categories with a compatible monoidal structure, model categories
with a compatible action of them, and the model structures on monoids, modules and commutative monoids.

It builds on Part ModelCategories, on the roadmap EnrichedCategories, and for simplicial model categories
on Parts KanQuillen and ReedyCategories. GeneralizedCohomology §G2.11 plans the simplicial-set cases of §5.1.1
and §3.3.2 for its own Kan–Quillen structure; "Scope and ownership" says how the two relate.

- **Quillen bifunctors (Layer 1).** Quillen adjunctions of two variables and their derived functors.
- **Monoidal model categories (Layer 2).** The pushout-product and unit axioms; the monoidal homotopy
  category.
- **Enriched model categories (Layer 3).** Model categories over a monoidal model category `V`.
- **Monoids and modules (Layer 4).** The monoid axiom; model structures on modules, monoids, bimodules and
  commutative monoids.
- **Simplicial model categories (Layer 5).** The case of simplicial sets; realization of simplicial
  objects; homotopy colimits as functor tensor products with Reedy cofibrant weights.

**Headline theorems.**
- The homotopy category of a monoidal model category is closed monoidal, with tensor product the derived
  tensor product, and the homotopy category of a `V`-model category is a closed module over it (§2.3, §3.2).
- For a combinatorial monoidal model category, modules over a monoid that is cofibrant or under the monoid
  axiom, and monoids when every object is cofibrant or the category is symmetric with the monoid axiom,
  carry model structures with weak equivalences and fibrations detected on underlying objects (§4.2, §4.3).
- For a freely powered combinatorial symmetric monoidal model category with cofibrant unit, commutative
  monoids carry such a model structure (§4.5).
- The Kan–Quillen model structure is a symmetric monoidal model category, and the realization of a
  simplicial object of an accessible simplicial model category computes its homotopy colimit on Reedy
  cofibrant objects; more generally, for a dualizable Reedy category and an accessible `V`-model category
  over an accessible `V` with cofibrant unit, the functor tensor product with an injective Reedy cofibrant
  weight levelwise weakly equivalent to the unit computes homotopy colimits of projective Reedy cofibrant
  diagrams (§5.1, §5.2).

## How to read the build

Layer 1 is the two-variable version of Part ModelCategories Layers 1 and 2. Layer 2 applies it to a tensor
product and derives the monoidal structure of the homotopy category from a derived bifunctor, which needs
no stability of weak equivalences under tensoring with arbitrary objects. Layer 3 does the same for an
action of `V`; for `V` cochain complexes over a commutative ring it covers model categories with a
compatible differential graded enrichment. Layer 4 transfers the model structure to categories of
algebraic structures; the monoid axiom is what controls pushouts of free maps when not every object is
cofibrant. Layer 5 specializes to simplicial sets, and then returns to a general `V` to compute homotopy
colimits of diagrams indexed by a Reedy category by weights that are Reedy cofibrant replacements of the
unit, of which the realization of simplicial objects is the case of `Δ[•]`.

## Conventions

Locators such as (Hovey, Def. 4.2.6) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§4.3.1` here and `Part
MonoidalModelCategories §4.3.1` elsewhere, is one target.

- **Model structures on sets used in Checks.** The *trivial* structure (weak equivalences the bijections,
  all maps cofibrations and fibrations) and the *injective–surjective* structure (all maps weak
  equivalences, cofibrations the injections, fibrations the surjections) are those of the Conventions of
  Part ModelCategories. The *surjective–injective* structure has all maps weak equivalences, cofibrations
  the surjections and fibrations the injections; a map lifts against all surjections exactly when it is
  injective.
- **Pushout-product.** For a bifunctor `F : C₁ ⥤ C₂ ⥤ C₃` and maps `i : A ⟶ B`, `j : X ⟶ Y`, `i □ j` is the map
  from the pushout of `F(B, X)` and `F(A, Y)` over `F(A, X)` to `F(B, Y)`; Mathlib's `Functor.PushoutObjObj`.
  Check: for the product of sets, `(∅ ⟶ ∗) □ (∅ ⟶ ∗)` is `∅ ⟶ ∗` and `(∅ ⟶ ∗) □ (∗ ⊔ ∗ ⟶ ∗)` is `∗ ⊔ ∗ ⟶ ∗`.
- **Left Quillen bifunctors.** Those of Part ModelCategories §2.4.1: the pushout-product of two
  cofibrations is a cofibration, trivial if one of the two is, and `F(∅, Y)`, `F(X, ∅)` are initial. Every
  bifunctor of this roadmap required to be a left Quillen bifunctor is a left adjoint in each variable, so
  it preserves small colimits in each variable, as HTT, Def. A.3.1.1 (b) asks. In `Suggested.lean`,
  `IsLeftQuillenBifunctor`, and `IsLeftQuillenBifunctor.cofibration_map`: the partial functor at a cofibrant
  object preserves cofibrations.
- **Closedness.** A monoidal category is closed here when both `X ⊗ −` and `− ⊗ X` have right adjoints; for a
  symmetric monoidal category this is Mathlib's `MonoidalClosed`.
- **Monoidal model category.** Hovey's: a closed monoidal category with a model structure such that `⊗` is a
  left Quillen bifunctor and the unit axiom holds: for a cofibrant replacement `Q𝟙 ⟶ 𝟙` of the unit and
  every cofibrant `X`, `Q𝟙 ⊗ X ⟶ X` and `X ⊗ Q𝟙 ⟶ X` are weak equivalences. (Hovey, Def. 4.2.6.) The unit
  axiom holds automatically when the unit is cofibrant, which is the definition of HTT (Def. A.3.1.2) and
  Higher Algebra (§4.1.7); that case is the class `[IsCofibrant (𝟙_ V)]`. In `Suggested.lean`,
  `IsMonoidalModelCategory`, with closedness carried by separate instances.
  Check: sets with the injective–surjective structure and the product; modules over a field with the
  trivial structure. Cochain complexes over a commutative ring with the projective structure have a
  cofibrant unit. Sets with the surjective–injective structure satisfy the pushout-product axiom, since a
  pushout-product of surjections is a surjection, and have a non-cofibrant unit; the unit axiom holds
  because every map is a weak equivalence.
- **`V`-model category.** For a monoidal model category `V`: a category `M` with a left action
  `⊙ : V × M ⥤ M` (Mathlib's `MonoidalLeftAction`) that is closed, each `K ⊙ −` having a right adjoint
  `K ⋔ −` and each `− ⊙ X` a right adjoint `M(X, −)`, with a model structure such that `⊙` is a left Quillen
  bifunctor and `Q𝟙 ⊙ X ⟶ X` is a weak equivalence for cofibrant `X`. (Hovey, Defs 4.1.6, 4.1.12,
  4.2.18, for right actions.) For `V` symmetric monoidal closed, closed actions of `V` are the tensored and
  cotensored `V`-categories, by EnrichedCategories §4.2.1. In `Suggested.lean`, `IsModelCategoryOver`.
  Check: `V` over itself (§3.1.2). For `V` sets with the trivial structure, acting by `S ⊙ X` the `S`-fold
  coproduct, a model category with small coproducts and products is a `V`-model category exactly when the
  codiagonal `Y ⊔_X Y ⟶ Y` of every cofibration `X ⟶ Y` is a cofibration: the cofibrations of the trivial
  structure are generated by `∅ ⟶ ∗`, whose pushout-product with `X ⟶ Y` is `X ⟶ Y`, and by the fold map
  `∗ ⊔ ∗ ⟶ ∗`, whose pushout-product with `X ⟶ Y` is that codiagonal. Sets with the trivial structure
  satisfy this; sets with the injective–surjective structure do not, the codiagonal of
  `∅ ⟶ ∗` being `∗ ⊔ ∗ ⟶ ∗`.
- **Sizes.** As in Part ModelCategories.

## Layer 1: Quillen bifunctors

### 1.1 Definition and criteria

**1.1.1.** Define: an adjunction of two variables (a pair of Mathlib `ParametrizedAdjunction`s `F ⊣₂ G` and
`F.flip ⊣₂ H`) between model categories is a *Quillen adjunction of two variables* when its left adjoint is
a left Quillen bifunctor. Prove the equivalent forms through the two pullback-homs: the pullback-hom of a
cofibration and a fibration is a fibration, trivial if either map is; and, for cofibrant `X`, the partial
left adjoint `F(X, −)` and its right adjoint form a Quillen adjunction, and symmetrically. (Hovey,
Def. 4.2.1, Lemma 4.2.2, Rem. 4.2.3; HTT, Def. A.3.1.1.)

*Needs:* Part ModelCategories §2.4.1; Mathlib `ParametrizedAdjunction.hasLiftingProperty_iff`.

**1.1.2.** Prove: for cofibrantly generated `C₁`, `C₂` with generators `I₁`, `J₁`, `I₂`, `J₂`, an adjunction of
two variables is Quillen exactly when `I₁ □ I₂` consists of cofibrations and `I₁ □ J₂`, `J₁ □ I₂` of trivial
cofibrations. (Hovey, Cor. 4.2.5.)

*Needs:* §1.1.1; Part WeakFactorizationSystems §1.2.1.

**1.1.3.** Prove: a Quillen adjunction of two variables induces an adjunction of two variables between the
homotopy categories, whose left adjoint is the left derived bifunctor of Part ModelCategories §1.3.1,
computed on pairs of cofibrant objects, and whose right adjoints are the right derived functors of the two
right adjoints, computed on pairs of a cofibrant and a fibrant object. (Hovey, Prop. 4.3.1.)

*Needs:* §1.1.1; Part ModelCategories §1.3.1, §2.1.3, §2.4.1.

**Checks.**

- The product of sets is a left Quillen bifunctor for the injective–surjective structure in both variables
  and target, and for the trivial structure.
- The product of sets is not a left Quillen bifunctor from two copies of the injective–surjective structure
  to the trivial structure: `(∅ ⟶ ∗) □ (∅ ⟶ ∗)` is `∅ ⟶ ∗`, which would have to be a bijection, the first
  factor being a trivial cofibration.
- The condition on initial objects is not implied by the pushout-product condition. For a functor
  `G : C₂ ⥤ C₃`, the bifunctor `(A, X) ↦ G(X)` has every pushout-product an isomorphism, the pushout of
  `G(Y) ⟵ G(X) ⟶ G(X)` along an identity being `G(Y)`; it preserves initial objects in the first variable
  only when every `G(X)` is initial. For `G` on sets with the injective–surjective structure sending `∅` to
  `∗ ⊔ ∗` and every other set to `∗`, the functor `G = F(∗, −)` sends the cofibration `∅ ⟶ ∗` to
  `∗ ⊔ ∗ ⟶ ∗`, which is not injective.

### Dependencies

Parts WeakFactorizationSystems, ModelCategories.

## Layer 2: Monoidal model categories

### 2.1 Definitions

**2.1.1.** Define monoidal model categories and symmetric monoidal model categories as in the Conventions,
with `IsCofibrant (𝟙_ V)` as a separate class. Prove: the unit axiom follows from a cofibrant unit and does
not depend on the cofibrant replacement; it is equivalent to: `X ⟶ Hom(Q𝟙, X)` is a weak equivalence for
fibrant `X`, for each of the two right adjoints `Hom(Q𝟙, −)` of `Q𝟙 ⊗ −` and `− ⊗ Q𝟙`. (Hovey, Def. 4.2.6,
Lemma 4.2.7; Hovey 1998, the text after Def. 1.2, for the equivalence; HTT, Def. A.3.1.2,
Rem. A.3.1.3.)

*Needs:* §1.1.1.

**2.1.2.** Prove: in a monoidal model category the cofibrant objects are closed under `⊗`, and `X ⊗ −`,
`− ⊗ X` preserve weak equivalences between cofibrant objects for cofibrant `X`; if the unit is cofibrant the
cofibrant objects form a monoidal subcategory. (Higher Algebra, Ex. 4.1.7.6.) In `Suggested.lean`, the
first assertion is `isCofibrant_tensor`.

*Needs:* §2.1.1; Part ModelCategories §1.1.1, §2.4.1.

**2.1.3.** Define monoidal Quillen adjunctions: a Quillen adjunction whose left adjoint is monoidal and
sends `Q𝟙 ⟶ 𝟙` to a weak equivalence; and weak monoidal ones: a Quillen adjunction whose right adjoint is
lax monoidal, such that the induced oplax comparison maps `F(X ⊗ Y) ⟶ F X ⊗ F Y` of the left adjoint are
weak equivalences for cofibrant `X`, `Y`, and the composite `F(Q𝟙) ⟶ F(𝟙) ⟶ 𝟙` is a weak equivalence.
Prove that each kind is closed under composition. (Hovey, Def. 4.2.16 and the text after it; Schwede–Shipley
II, Def. 3.6.)

*Needs:* §2.1.2; Part ModelCategories §2.1.1.

### 2.2 The pushout-product on arrows

**2.2.1.** Prove: in a monoidal category with pushouts and an initial object, both preserved by `⊗` in each
variable, the pushout-product is a monoidal structure on the arrow category, symmetric when `⊗` is, with
unit the map from the initial object to the unit; Mathlib's instance is the Cartesian closed case. This
holds in every closed monoidal category with pushouts and an initial object. (Higher Algebra, Notation
4.1.8.10; the unit and the hypotheses are proved here.)

*Needs:* Mathlib `Monoidal/PushoutProduct.lean`, `Monoidal/Arrow.lean`.

### 2.3 The homotopy category

**2.3.1.** Prove: the homotopy category of a monoidal model category is closed monoidal, symmetric when `V`
is, with tensor product the left derived bifunctor of `⊗`, internal homs the right derived functors of the
internal homs, and unit the image of the unit; the localization functor is lax monoidal, and monoidal on
cofibrant objects. (Hovey, Thm 4.3.2.) In `Suggested.lean`, `hasLeftDerivedFunctor₂_tensor` (the derived
bifunctor) and `exists_monoidalCategory_localization` (the closed monoidal structure, its tensor product and
its unit).

*Proof route.* Hovey's: associativity and unit constraints are derived from those of `V` on cofibrant
objects; the unit axiom gives the unit isomorphisms.

*Needs:* §1.1.3, §2.1.2; Mathlib `Functor.IsLeftDerivedFunctor₂`.

**2.3.2.** Prove: if weak equivalences are stable under tensoring with every object on either side, the
monoidal structure of §2.3.1 is Mathlib's `LocalizedMonoidal`. A monoidal Quillen adjunction induces a
monoidal adjunction between homotopy categories. (Hovey, Thm 4.3.3, for the second assertion; the first is
proved here from its *Needs:*.)

*Needs:* §2.3.1, §2.1.3; Mathlib `LocalizedMonoidal`, `MorphismProperty.IsMonoidal`.

**Checks.**

- In cochain complexes of abelian groups with the projective structure, tensoring with `ℤ/2` does not
  preserve the quasi-isomorphism from the free resolution `ℤ ⟶ ℤ` of `ℤ/2` to
  `ℤ/2`, so `IsMonoidal` fails and §2.3.2 does not apply, while §2.3.1 gives the derived tensor product.
- Sets with the surjective–injective structure: the unit `∗` is not cofibrant, `Q𝟙 = ∅`, and the unit
  axiom asks `∅ × X ⟶ X` to be a weak equivalence for cofibrant `X`, that is for `X = ∅`; it holds.

### Dependencies

Layer 1; Part ModelCategories.

## Layer 3: Model categories over a monoidal model category

### 3.1 Definition and equivalent forms

**3.1.1.** Define `V`-model categories as in the Conventions, and *simplicial model categories*: categories
with a closed left action of simplicial sets whose action bifunctor is a left Quillen bifunctor for the
Kan–Quillen structure (no unit condition is needed, the point being cofibrant). Prove the equivalent
forms: the pullback-power `L ⋔ X ⟶ K ⋔ X ×_{K ⋔ Y} L ⋔ Y` of a cofibration `K ⟶ L` of `V` and a fibration
`X ⟶ Y` of `M` is a fibration, trivial if either is; the same for the hom object
`M(B, X) ⟶ M(A, X) ×_{M(A, Y)} M(B, Y)` of a cofibration `A ⟶ B` and a fibration `X ⟶ Y` of `M`. (Hovey,
Def. 4.2.18, Lemma 4.2.2; HTT, Def. A.3.1.5, Rem. A.3.1.6.)

*Needs:* §1.1.1; Part KanQuillen §1.2.1; EnrichedCategories §4.2.1.

**3.1.2.** Prove: a monoidal model category `V` is a `V`-model category for the action by `⊗`; for symmetric
`V` the opposite of a `V`-model category is one, `V` acting by cotensors; a small product of `V`-model
categories with small limits and colimits is one; along a monoidal Quillen adjunction `V ⇄ W`, a `W`-model
category is a `V`-model category, `K` acting through the left adjoint. For `V` whose unit is terminal and
cofibrant, as for simplicial sets, `Over` and `Under` categories of a `V`-model category are `V`-model
categories, with `K ⊙ (X ⟶ Z)` the composite `K ⊙ X ⟶ K ⊙ Z ⟶ 𝟙 ⊙ Z ≅ Z` and `K ⊙ (X ⟶ A)` the pushout of
`K ⊙ A` along `K ⊙ X ⟶ 𝟙 ⊙ X ≅ X`, both through the map `K ⟶ 𝟙`. (Hovey, text after Def. 4.2.18 for change of
base and after Prop. 4.2.19 for opposites; the rest is proved here from its *Needs:*.)

*Proof route.* In `Over Z` the pushout-product of `i` in `V` and `j` in `M` has underlying map the
pushout-product in `M`; in `Under X` it is a pushout of the pushout-product in `M`. For change of base, the
unit condition follows from `F(Q𝟙) ⟶ 𝟙` being a weak equivalence out of a cofibrant object.

*Needs:* §3.1.1, §2.1.3; Part ModelCategories §2.1.2, §6.1.1; Mathlib `ModelCategory.over`.

### 3.2 Homotopy categories and mapping objects

**3.2.1.** Prove: the homotopy category of a `V`-model category `M` is a closed module over the homotopy
category of `V`, by the left derived bifunctor of `⊙` and the right derived functors of its right adjoints;
for `V` symmetric it is thereby tensored, cotensored and enriched over the homotopy category of `V`. For
cofibrant `X` and fibrant `Y` the hom object `M(X, Y)` represents the derived hom, and maps from the unit to
it in the homotopy category of `V` are the maps from `X` to `Y` in the homotopy category of `M`. (Hovey,
Thm 4.3.4 (1); HTT, Rem. A.3.1.8 for simplicial sets.) In `Suggested.lean`, `hasLeftDerivedFunctor₂_action`
(the derived bifunctor of `⊙`) and `exists_monoidalLeftAction_localization` (the closed module structure,
its tensor product and its action).

*Needs:* §1.1.3, §2.3.1, §3.1.1; EnrichedCategories §4.2.1.

**3.2.2.** Prove: a map `f` between cofibrant objects of a `V`-model category is a weak equivalence exactly
when `M(f, Y)` is an isomorphism in the homotopy category of `V` for every fibrant `Y`. (Proved here from
its *Needs:*: one direction is K. Brown's lemma, the other the Yoneda lemma in the homotopy category of
`M` through §3.2.1.)

*Needs:* §3.2.1; Part ModelCategories §1.1.1, §1.1.4.

### 3.3 Enriched Quillen adjunctions

**3.3.1.** Define a `V`-Quillen adjunction: a Quillen adjunction between `V`-model categories whose left
adjoint is a module functor for the actions (Mathlib's `Functor.LeftLinear`). (Hovey, text after
Def. 4.2.18.) For a Quillen adjunction `F ⊣ G` whose right adjoint is a `V`-functor, the *comparison maps*
`F(K ⊙ X) ⟶ K ⊙ F X` are adjoint to `K ⊙ X ⟶ K ⊙ G F X ⟶ G(K ⊙ F X)`, the unit followed by the map that the
enrichment of `G` provides (EnrichedCategories §4.2.2). Prove: for symmetric `V` the `V`-Quillen adjunctions
are the Quillen adjunctions that are `V`-adjunctions of the associated `V`-categories; a Quillen adjunction
whose right adjoint is a `V`-functor is a `V`-Quillen adjunction exactly when its comparison maps are
isomorphisms. (HTT, §A.3.1, the paragraph after Rem. A.3.1.8, for the "if" direction, where the comparison
maps are written in the direction `K ⊙ F X ⟶ F(K ⊙ X)`; the converse is EnrichedCategories §4.2.2.)

*Needs:* §3.1.1; EnrichedCategories §1.3.1, §2.2.1, §4.2.1, §4.2.2; Mathlib `Functor.LeftLinear`.

**3.3.2.** Prove: for symmetric `V` and a Quillen adjunction `F ⊣ G` between `V`-model categories with `G` a
`V`-functor and comparison maps `F(K ⊙ X) ⟶ K ⊙ F X` (§3.3.1) weak equivalences for cofibrant `K` and `X`,
the adjunction is a Quillen equivalence exactly when the induced functor between homotopy categories,
enriched over the homotopy category of `V` (§3.2.1), is an equivalence of enriched categories. (A variant of
HTT, Prop. A.3.1.10, which assumes every object of the source cofibrant and compares the enriched
categories of fibrant-cofibrant objects; the form here, on homotopy categories, follows the same argument.)
For `V` simplicial sets and every object of the source cofibrant, the comparison maps are weak equivalences
(HTT, Rem. A.3.1.9, for its maps `S ⊗ F X ⟶ F(S ⊗ X)`; the same induction on `K` applies to the maps of
§3.3.1), `G` sends fibrant-cofibrant objects to fibrant-cofibrant objects, and an equivalence of
the enriched homotopy categories is a Dwyer–Kan equivalence between the simplicial categories of
fibrant-cofibrant objects; this case is the enriched Quillen-equivalence criterion of GeneralizedCohomology
§G2.11.

*Needs:* §3.2.1, §3.3.1; Part ModelCategories §2.2.1.

**Checks.**

- Over sets with the trivial structure the hom object `M(X, Y)` is the hom set, and the pullback-power of
  §3.1.1 for the fold map `∗ ⊔ ∗ ⟶ ∗` and a fibration `p : E ⟶ B` is the diagonal `E ⟶ E ×_B E`. So the
  condition of the Conventions is equivalent to the diagonal of every fibration being a fibration. For the
  injective–surjective structure on sets the diagonal of the surjection `∗ ⊔ ∗ ⟶ ∗` is the map from two
  points to four, which is not surjective.
- Cochain complexes over a commutative ring `R`, with the projective structure, are a model category over
  themselves; their hom objects are the complexes of maps of the differential graded category of
  complexes, and the mapping object of §3.2.1 from a cofibrant `X` computes `RHom`.
- For `V` modules over a field `k` with the trivial structure, `Over k` has no closed action of `V`, so the
  restriction on the unit in §3.1.2 is needed: with a closed action, maps `X ⟶ Y` are the maps
  `k ⟶ M(X, Y)` of vector spaces and so always exist, whereas in `Over k` there is no map from `(k, 𝟙)` to
  `(0, 0)`.

### Dependencies

Layers 1, 2; Parts ModelCategories, KanQuillen; EnrichedCategories.

## Layer 4: The monoid axiom, monoids and modules

### 4.1 The monoid axiom

**4.1.1.** Define: a monoidal model category satisfies the *monoid axiom* when every map of the class
generated, under pushouts, transfinite composition and retracts, by the maps `X ⊗ f` and `f ⊗ X` with `f` a
trivial cofibration and `X` an arbitrary object, is a weak equivalence. Prove: it holds when every object is
cofibrant; for cofibrantly generated `V` with generating trivial cofibrations `J` it holds as soon as every
map of the class generated in the same way by the maps `X ⊗ j` and `j ⊗ X` with `j` in `J` is a weak
equivalence. (Schwede–Shipley, Def. 3.3, Lemma 3.5 (2); Higher Algebra, Def. 4.1.8.1, Rem. 4.1.8.2.) In
`Suggested.lean`, `MonoidAxiom`, whose generating maps `X ⊗ f` and `f ⊗ X` are `tensorTrivialCofibrations`.

*Proof route.* Each `X ⊗ −` preserves colimits, so it sends the retracts of transfinite composites of
pushouts of coproducts of maps of `J`, which are the trivial cofibrations, into the class generated by the
maps `X ⊗ j`.

*Needs:* §2.1.1; Part ModelCategories §4.1.1; Mathlib `llp_rlp_of_hasSmallObjectArgument`.

**4.1.2.** Prove, for a symmetric monoidal model category with the monoid axiom: the class of §4.1.1 is
stable under tensoring with any object and under pushout-product. (Higher Algebra, Lemma 4.1.8.11.)

*Needs:* §4.1.1, §2.2.1.

**4.1.3.** Prove: for two maps of cofibrations between cofibrant objects that are levelwise weak
equivalences, the induced map of pushout-products is a levelwise weak equivalence of cofibrations between
cofibrant objects. (Higher Algebra, Lemma 4.1.8.12.)

*Needs:* §2.1.2; Part ModelCategories §3.2.5.

### 4.2 Modules

**4.2.1.** Prove: for a combinatorial monoidal model category `V` and a monoid `A` such that either `A` is
cofibrant as an object or `V` satisfies the monoid axiom, the category of left `A`-modules (Mathlib's
`Mod V A`) has a combinatorial model structure right-induced along the forgetful functor; when `A` is
cofibrant its cofibrations are cofibrations of `V`. (Hovey 1998, Thm 2.1, Cor. 2.2; Schwede–Shipley,
Thm 4.1 (1).) Let moreover `V` be symmetric and `A` commutative. If `V` satisfies the monoid axiom, `⊗_A`
satisfies the pushout-product axiom and the monoid axiom (Schwede–Shipley, Thm 4.1 (2)). If `A` is cofibrant
in `V`, or `V` satisfies the monoid axiom and has a cofibrant unit, `A`-modules form a symmetric monoidal
model category under `⊗_A`. (Hovey 1998, Prop. 2.8.) In `Suggested.lean`, the first assertion is
`exists_modelCategory_mod`, with combinatorial model categories (Part ModelCategories §4.1.1) as
`IsCombinatorialModel`, and the last is `exists_isMonoidalModelCategory_mod`, for the balanced tensor
product of Tau Ceti's `Mod.monoidalCategory`.

*Proof route.* Right induction along the forgetful functor, whose left adjoint is `A ⊗ −`; acyclicity is the
monoid axiom, or the pushout-product axiom when `A` is cofibrant. The pushout-product axiom for `⊗_A` is
checked on the generators `A ⊗ i` by §1.1.2. For the unit axiom: if the unit of `V` is cofibrant, `A = A ⊗ 𝟙`
is a cofibrant module; if `A` is cofibrant, `A ⊗ Q𝟙 ⟶ A` is a cofibrant replacement of the unit `A` and
`(A ⊗ Q𝟙) ⊗_A M ≅ Q𝟙 ⊗ M`. Each category of algebras of this layer is locally presentable: it is the
category of algebras for an accessible monad on a locally presentable category, so it is accessible, and
complete because its forgetful functor creates limits, hence cocomplete. The monads `A ⊗ −`, `− ⊗ A` and
`A ⊗ − ⊗ B` of modules and bimodules, and the monad of §4.2.3, are left adjoints.

*Needs:* §4.1.1, §1.1.2; Part ModelCategories §5.1.3; Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1,
§7.1.3; Tau Ceti `Mod.monoidalCategory`, `Mod.symmetricCategory`.

**4.2.2.** Prove: for monoids `A`, `B` that are cofibrant as objects of a combinatorial monoidal model
category, the category of `A`–`B`-bimodules has the right-induced model structure and its forgetful functor
is both left and right Quillen. (Higher Algebra, Prop. 4.3.3.15.)

*Needs:* Part ModelCategories §5.1.3; Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1, §7.1.3.

**4.2.3.** Prove: for a combinatorial model category `M` and a monad on `M` whose underlying functor is a
left adjoint and left Quillen, the category of algebras has the right-induced model structure, and its
forgetful functor preserves colimits. (Higher Algebra, Rem. 4.3.3.16.)

*Needs:* Part ModelCategories §5.1.3; Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1, §7.1.3.

**4.2.4.** Prove: let `V` be a monoidal model category with cofibrant unit and `M` an accessible `V`-model
category that is closed monoidal, with natural isomorphisms `K ⊙ (X ⊗ Y) ≅ (K ⊙ X) ⊗ Y` compatible with the
associators and unitors of `⊙` and `⊗`, as when `V = M` or when `V` acts through a strong monoidal left
adjoint `L : V ⥤ M` by `K ⊙ X = L K ⊗ X`. For a monoid `A` of `M` whose right modules admit
underlying-cofibrant replacements — every right `A`-module `N` has a map of modules `ε_N : QN ⟶ N` that is a
weak equivalence in `M` with `QN` cofibrant in `M`, and every map of modules `f : N ⟶ N'` lifts to a map of
modules `Qf : QN ⟶ QN'` with `Qf ≫ ε_N' = ε_N ≫ f` — the category of right `A`-modules has the model structure
left-induced from `M`. (HKRS, Thm 2.2.3, whose proof uses the compatibility of `⊙` with `⊗`, and
Terminology 2.2.2.)

*Proof route.* HKRS's: by the compatibility, `K ⊙ N` is a right `A`-module for a right `A`-module `N`. For a
cylinder `𝟙 ⊔ 𝟙 ⟶ Cyl(𝟙) ⟶ 𝟙` of the unit in `V`, a cofibration followed by a weak equivalence between
cofibrant objects, and `N` with cofibrant underlying object, `N ⊔ N ⟶ Cyl(𝟙) ⊙ N ⟶ N` is a cylinder of `N` in
right `A`-modules: the first map is a cofibration of `M` by the pushout-product axiom, the second a weak
equivalence by K. Brown's lemma. The replacements `ε_N` and their lifts `Qf` are the first two hypotheses of
the cylinder criterion of Part ModelCategories §5.2.1, these cylinders of the `QN` the third; conclude by that
criterion.

*Needs:* §3.1.1; Part ModelCategories §1.1.1, §5.2.1; Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1,
§7.1.3.

**Checks.**

- When every object of `M` is cofibrant, `QN = N`, `ε_N = 𝟙` and `Qf = f` are underlying-cofibrant
  replacements, so §4.2.4 applies to every monoid of `M`. (HKRS, Thm 2.2.3.)

### 4.3 Monoids

**4.3.1.** Prove: for a combinatorial monoidal model category `V` such that either every object is cofibrant,
or `V` is symmetric and satisfies the monoid axiom, the category of monoids in `V` (Mathlib's `Mon V`) has a
combinatorial model structure right-induced along the forgetful functor. (Schwede–Shipley, Thm 4.1 (3);
Hovey 1998, Thm 3.1; Higher Algebra, Prop. 4.1.8.3 (1), (2).) Every cofibration of monoids whose source is
cofibrant in `V` is a cofibration in `V`. (Hovey 1998, Thm 3.3, last assertion, for `A = 𝟙` and symmetric
`V`; the proof route covers both cases.)

*Proof route.* The underlying map of a pushout of monoids `X ⟶ X'` along the free map on `i : K ⟶ L` is a
sequential composite whose `n`-th step is a pushout of a map obtained from the `n`-fold pushout-product of
`i` by tensoring with copies of `X`; apply §4.1.2 or the pushout-product axiom. When `X` is cofibrant and
`i` a cofibration, each step is a cofibration of `V` by the pushout-product axiom, which gives the last
assertion for the cell complexes of the free maps on generating cofibrations, and for their retracts.
`Mon V` is locally presentable as in §4.2.1: the free monoid monad `X ↦ ∐ₙ X^{⊗n}` preserves filtered
colimits, because `⊗` preserves colimits in each variable and the diagonal of a filtered category is
final; so does the free commutative monoid monad `X ↦ ∐ₙ Symⁿ(X)` of §4.5.3.

In `Suggested.lean`, `exists_modelCategory_mon_of_isCofibrant` and `exists_modelCategory_mon_of_monoidAxiom`
state the model structure in the two cases.

*Needs:* §4.1.1, §4.1.2, §2.2.1; Part ModelCategories §4.1.1, §5.1.3; Part AccessibleLimits §5.1.3,
§6.1.1, §7.1.1, §7.1.3.

**4.3.2.** Prove: if every object of `V` is cofibrant and weak equivalences of `V` are stable under filtered
colimits, the model category of monoids is left proper. (Higher Algebra, Prop. 4.1.8.3 (4).)

*Needs:* §4.3.1, §4.1.3; Part ModelCategories §3.3.1.

**4.3.3.** Prove: for a combinatorial symmetric monoidal model category `V` satisfying the monoid axiom and a
commutative monoid `R`, the category of `R`-algebras, the monoids in `R`-modules under `⊗_R`, has the
model structure right-induced from `V`. (Schwede–Shipley, Thm 4.1 (3); Hovey 1998, Thm 3.1.) For such `V`
and a weak equivalence of monoids `A ⟶ B`, suppose that for every cofibrant left `A`-module `N` the functor
`− ⊗_A N` sends weak equivalences of right `A`-modules to weak equivalences; then induction `B ⊗_A −` and
restriction form a Quillen equivalence between left `A`-modules and left `B`-modules. (Schwede–Shipley,
Thm 4.3.)

*Proof route.* For the first assertion, apply §4.3.1 to `R`-modules under `⊗_R`, a combinatorial model
category and a symmetric monoidal category in which `⊗_R` satisfies the pushout-product axiom and the monoid
axiom, by §4.2.1; §4.1.2 and the route of §4.3.1 use these two axioms but not the unit axiom, which §4.2.1
gives `R`-modules only when `R` or the unit of `V` is cofibrant. (Hovey 1998, proof of Thm 3.1.)

*Needs:* §4.2.1, §4.3.1; Part ModelCategories §2.2.1.

### 4.4 Sifted homotopy colimits

**4.4.1.** Prove: for `V` combinatorial monoidal with cofibrant unit such that every object is cofibrant, or
`V` symmetric with the monoid axiom, left proper with cofibrations generated by cofibrations between
cofibrant objects: for a small sifted category `J` (Mathlib's `IsSifted`) such that, for all diagrams
`X, Y : J ⥤ V` with cofibrant values, the canonical map from the homotopy colimit of `j ↦ X(j) ⊗ Y(j)` to the
derived tensor product of the homotopy colimits of `X` and `Y`, induced by the diagonal `J ⥤ J × J`, is an
isomorphism in the homotopy category of `V`, and constant diagrams have homotopy colimit their value, the
forgetful functor from monoids to `V` preserves cocones exhibiting homotopy colimits over `J`. (Higher
Algebra, Lemma 4.1.8.13, the model-categorical part of its proof.)

*Proof route.* Higher Algebra's: siftedness makes the forgetful functor preserve colimits over `J`; the
diagrams whose colimit cocone exhibits a homotopy colimit and whose terms and colimit are cofibrant are
closed under the operations of the filtration of §4.3.1, by §4.1.3 and the homotopical hypothesis on `J`;
conclude by cell induction on projectively cofibrant diagrams of monoids.

*Needs:* §4.3.1, §4.1.3; Part ModelCategories §3.1.4, §6.1.2, §6.2.2; Mathlib `IsSifted`.

### 4.5 Commutative monoids

**4.5.1.** Define, for a combinatorial symmetric monoidal model category with cofibrant unit: the iterated
pushout-product `∧ⁿ(f)` with its action of the symmetric group; `f` is a *power cofibration* when each
`∧ⁿ(f)` is a cofibration for the projective structure on objects with an action of the symmetric group on
`n` letters; `V` is *freely powered* when it satisfies the monoid axiom, is left proper with cofibrations
generated by cofibrations between cofibrant objects, and every cofibration is a power cofibration. (Higher
Algebra, Notation 4.5.4.1, Def. 4.5.4.2, Rems 4.5.4.3–4.5.4.5.)

*Needs:* §2.2.1, §4.1.1; Part ModelCategories §6.1.2.

**4.5.2.** Prove: the external pushout-product of projective cofibrations of diagram categories is a
projective cofibration; for a power cofibration `f` the induced map on symmetric powers
`Symⁿ(Y; X) ⟶ Symⁿ(Y)` is a cofibration, and a weak equivalence if `f` is one and `n > 0`. (Higher Algebra,
Lemmas 4.5.4.10, 4.5.4.11.)

*Needs:* §4.5.1, §1.1.2; Part ModelCategories §6.1.3.

**4.5.3.** Prove: for a freely powered combinatorial symmetric monoidal model category with cofibrant unit,
the category of commutative monoids has a combinatorial model structure right-induced from `V`. (Higher
Algebra, Prop. 4.5.4.6.)

*Needs:* §4.5.2, §4.1.1; Part ModelCategories §5.1.3; Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1,
§7.1.3.

**Checks.**

- Sets with the injective–surjective structure: every object is cofibrant, the monoid axiom holds, and
  §4.3.1 gives monoids with fibrations the surjective homomorphisms. Sets are not freely powered: for an
  injection `f : X ⟶ Y` that is not surjective, the complement of the image of `∧²(f)` consists of the pairs
  of elements outside `X` and contains pairs `(y, y)` fixed by the transposition. Freely powered is a
  sufficient condition only: the right-induced structure on commutative monoids exists here because every
  map is a weak equivalence.
- Cochain complexes over the field with two elements are not freely powered: for the acyclic complex with
  basis `x`, `dx`, the symmetric square has the class of `x²` in its cohomology.

### Dependencies

Layers 1–3; Parts ModelCategories, AccessibleLimits.

## Layer 5: Simplicial model categories

### 5.1 Simplicial sets

**5.1.1.** Prove: simplicial sets with the Kan–Quillen structure and the product form a symmetric monoidal
model category with cofibrant unit, in which every object is cofibrant, weak equivalences are stable under
filtered colimits, and the monoid axiom holds. So the simplicial model categories of §3.1.1 are the
`V`-model categories for `V` simplicial sets. (HTT, Ex. A.3.1.4; Hovey, Prop. 4.2.8.) In `Suggested.lean`,
`isMonoidalModelCategory_sSet` and `isCofibrant_and_monoidAxiom_sSet`, for every model structure on simplicial
sets with the monomorphisms as cofibrations and the Kan fibrations as fibrations. GeneralizedCohomology
§G2.11 plans the monoidal model axiom and the stability under filtered colimits for its structure
`kanQuillen_modelCategory`, which is such a model structure (see "Scope and ownership").

*Needs:* §1.1.2, §4.1.1; Mathlib `SSet.anodyneExtensions_pushoutObjObjι`; Part KanQuillen §1.2.1, §1.2.2,
§2.3.2, §3.3.2.

**5.1.2.** Prove: in a simplicial model category, for cofibrant `X` and fibrant `Y` the mapping simplicial
set is a Kan complex whose `π₀` is the set of maps in the homotopy category; a map between cofibrant
objects is a weak equivalence exactly when it induces weak homotopy equivalences on mapping spaces into
every fibrant object. (HTT, Rem. A.3.1.8, for the first assertion; the second is §3.2.2 for simplicial
sets.)

*Needs:* §3.2.1, §3.2.2, §5.1.1; Part KanQuillen §1.3.2.

**5.1.3.** Prove the recognition theorem: let `M` be a category enriched, tensored and cotensored over
simplicial sets with a model structure in which every object is cofibrant and weak equivalences are stable
under filtered colimits. Then `M` is a simplicial model category exactly when the pushout-product of a
monomorphism of simplicial sets with a cofibration is a cofibration and `Δ[n] ⊙ X ⟶ X` is a weak equivalence
for all `X` and `n`. (HTT, Prop. A.3.1.7.)

*Needs:* §3.1.1, §5.1.1; Part ModelCategories §3.3.1, §3.3.5; Part KanQuillen §2.3.2.

**5.1.4.** Prove: in a simplicial model category the full simplicial subcategory of fibrant-cofibrant
objects has Kan complexes as mapping spaces, and a map between fibrant-cofibrant objects is a weak
equivalence exactly when it is a simplicial homotopy equivalence, that is, has an inverse up to homotopies
given by maps from `Δ[1] ⊙ X`. (HTT, Rem. A.3.1.8, for the first assertion; the second is proved here: an
edge of the mapping space is a map from `Δ[1] ⊙ X`, so by §5.1.2 simplicial homotopy classes are the maps
of the homotopy category.)

*Needs:* §5.1.2, §3.1.1; Part ModelCategories §1.1.4.

### 5.2 Realization and weighted homotopy colimits

**5.2.1.** Prove: the cosimplicial simplicial set `Δ[•]` is Reedy cofibrant and weakly equivalent to the
constant cosimplicial object at a point; so for a simplicial model category `M` with small limits and
colimits the realization `X ↦ Δ[•] ⊗_Δ X` of simplicial objects, the functor tensor product for `⊙`, is left
Quillen for the Reedy structure. (HTT, Exs A.2.9.28, A.2.9.29; Riehl, Cor. 5.11, Ex. 5.12.)

*Proof route.* `⊙` preserves small colimits in each variable, being a left adjoint in each, so the functor
tensor product is a left Quillen bifunctor for the Reedy structures; fix its first argument at `Δ[•]`.

*Needs:* §5.1.1, §3.1.1; Part ReedyCategories §4.1.3, §4.2.1; Part ModelCategories §2.4.1.

**5.2.2.** Prove: for an accessible simplicial model category `M` with small limits and colimits, there is a
natural map in the homotopy category from the homotopy colimit of a simplicial object to its realization,
an isomorphism for Reedy cofibrant simplicial objects. (HTT, Cor. A.2.9.30, for combinatorial `M`.)

*Proof route.* HTT's: for a projectively cofibrant replacement `X' ⟶ X`, the homotopy colimit is
`colim X' = ∗ ⊗_Δ X'`, and `Δ[•] ⊗_Δ X' ⟶ ∗ ⊗_Δ X'` is a weak equivalence by the functor tensor product of
Part ModelCategories §6.2.6, projective on simplicial objects and injective on cosimplicial simplicial sets.
Projectively cofibrant objects are Reedy cofibrant, so for Reedy cofibrant `X` the map
`Δ[•] ⊗_Δ X' ⟶ Δ[•] ⊗_Δ X` is a weak equivalence by §5.2.1 and K. Brown's lemma.

*Needs:* §5.2.1; Part ModelCategories §1.1.1, §2.4.1, §3.1.4, §6.1.2, §6.2.2, §6.2.6; Part ReedyCategories
§4.1.4, §4.2.1.

**5.2.3.** Prove: the realization of a bisimplicial set, as a simplicial object in simplicial sets, is its
diagonal, every bisimplicial set is Reedy cofibrant, and so the map of §5.2.2 from the homotopy colimit of
a simplicial object in simplicial sets to its diagonal is an isomorphism in the homotopy category. (HTT,
Exs A.2.9.21, A.2.9.31.)

*Needs:* §5.2.2; Part KanQuillen §1.4.3; Part ReedyCategories §4.2.3; Tau Ceti `SimplicialObject.diag`.

**5.2.4.** Prove: let `V` be an accessible monoidal model category with cofibrant unit, `M` an accessible
`V`-model category with small limits and colimits, `A` a dualizable Reedy category, and `W : Aᵒᵖ ⥤ V` an
injective Reedy cofibrant weight with a map `W ⟶ 𝟙` to the constant weight at the unit that is a levelwise
weak equivalence. Then the functor tensor product `W ⊗_A −` for the action `⊙` sends levelwise weak
equivalences between projective Reedy cofibrant diagrams `A ⥤ M` to weak equivalences, and for a
projective Reedy cofibrant `X` the object `W ⊗_A X` is isomorphic, in the homotopy category of `M`, to the
homotopy colimit of `X` (Part ModelCategories §6.2.2). (Riehl, Cor. 9.3 (ii), for the first
assertion; HTT, Cor. A.2.9.30, for `V` simplicial sets and `A` the opposite of the simplex category, whose
proof gives the second.)

*Proof route.* The first assertion is Part ReedyCategories §6.2.3 for the action `⊙`, a left Quillen
bifunctor that is the left adjoint of a two-variable adjunction. For the second, HTT's: choose a weak
equivalence `X' ⟶ X` from a projectively cofibrant diagram; `X'` is projective Reedy cofibrant, and the
homotopy colimit of `X` is `colim X' ≅ 𝟙 ⊗_A X'`. The functor tensor product of Part ModelCategories
§6.2.6, injective on weights and projective on diagrams, makes `− ⊗_A X'` left Quillen, so by K. Brown's
lemma it sends `W ⟶ 𝟙`, a weak equivalence between levelwise cofibrant weights, to a weak equivalence;
`W` is levelwise cofibrant because injective Reedy cofibrations are levelwise cofibrations, `A` being
dualizable, and `𝟙` is cofibrant. So `W ⊗_A X` and the homotopy colimit are joined by the weak equivalences
`W ⊗_A X ⟵ W ⊗_A X' ⟶ 𝟙 ⊗_A X'`.

*Needs:* §3.1.1; Part ReedyCategories §5.2.2, §6.1.3, §6.1.4, §6.2.3; Part ModelCategories §1.1.1, §2.4.1,
§3.1.4, §6.1.2, §6.2.2, §6.2.6.

**Checks.**

- `Δ[1] ⊗ Δ[1]` with its boundary: the pushout-product of `∂Δ[1] ⊆ Δ[1]` with itself is the inclusion of the
  boundary of the square.
- For a cofibrant `X`, the constant simplicial object at `X` is Reedy cofibrant, its latching maps in
  positive degrees being identities; its realization is `X`, and its homotopy colimit is `X` since the
  simplex category has a contractible nerve; §5.2.2 is the identity in this case.
- For `A` the opposite of the simplex category, which is strict, hence dualizable with both Reedy
  structures equal to that of Part ReedyCategories §4.1.3, `V` simplicial sets and `W = Δ[•]` with its map to
  the point, §5.2.4 is the isomorphism of §5.2.2 on Reedy cofibrant simplicial objects. The constant weight
  at the point is levelwise weakly equivalent to the unit but is not Reedy cofibrant, so §5.2.4 does not
  apply to it: its latching map at `[1]` is the fold map `Δ[0] ⊔ Δ[0] ⟶ Δ[0]`.

### Dependencies

Layers 1–4; Parts ModelCategories, ReedyCategories, KanQuillen.

## Downstream consumers

Part EnrichedHomotopyTheory uses §2.1.1, §2.1.3, §2.3.1, §2.3.2, §3.1.1, §3.2.2, §3.3.1, §4.1.1, §4.1.2,
§4.2.1 (in a Check), §4.3.1 and §5.1.1. Part BousfieldLocalization uses §3.1.1, §3.1.2, §3.2.1, §3.3.1,
§5.1.1, §5.1.2 and §5.2.1.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's pushout-product and pullback-hom constructions
with their lifting adjunction, adjunctions of two variables, `MonoidalClosed`, monoidal actions and
linear functors, monoid, module and commutative monoid objects, left derived bifunctors, localized
monoidal categories; Mathlib's pushout-product theorem for anodyne extensions; Tau Ceti's balanced tensor
product of modules over a commutative monoid.

GeneralizedCohomology §G2.11 plans, for the Kan–Quillen structure `kanQuillen_modelCategory` of its §G2.1 and
by proofs specific to that base, the properties of an excellent model category: combinatoriality,
stability of monomorphisms under products, stability of weak equivalences under filtered colimits and the
monoidal model axiom. It also plans the enriched Quillen-equivalence criterion for simplicial model
categories over that base, for a Quillen adjunction whose right adjoint is a simplicial functor and whose
source has every object cofibrant (HTT, Prop. A.3.1.10). §5.1.1 is the same monoidal model axiom and
stability under filtered colimits, with the cofibrancy of every object and the monoid axiom, for the
structure of Part KanQuillen §1.2.1, proved from Part KanQuillen's own results; the two structures are the
same by Part KanQuillen §6.1.1, so one proof serves both, and the Lean statements of §5.1.1 apply to every
model structure with these cofibrations and fibrations. This roadmap keeps §5.1.1 because Parts
EnrichedHomotopyTheory and BousfieldLocalization use it for the structure of Part KanQuillen §1.2.1, whose
construction does not go through geometric realization. Combinatoriality is Part KanQuillen §1.2.2. §3.3.2 is
the criterion for a general symmetric `V`, on homotopy categories enriched over the homotopy category of `V`
and with weak equivalences as comparison maps; for `V` simplicial sets and every object of the source
cofibrant it is GeneralizedCohomology's criterion, as §3.3.2 says.

GeneralizedCohomology §G2.4 proves the pushout-product and monoid axioms for its symmetric spectra and
constructs the transferred model structures on its strict associative ring spectra and their modules, and
owns those instances; §4.2.1 and §4.3.1 are these transfers for every combinatorial monoidal model category
satisfying the hypotheses stated there.

Not in this roadmap: enriched category theory itself (EnrichedCategories); model structures on categories
of enriched categories and on enriched diagram categories (Part EnrichedHomotopyTheory). Model structures
on chain complexes, differential graded modules and differential graded algebras are outside this
roadmap; neither DerivedModuleAlgebra nor DGAInfinity constructs them. A roadmap constructing the projective
structure on chain complexes over a commutative ring, as a combinatorial symmetric monoidal model category
with cofibrant unit satisfying the monoid axiom, obtains from §4.2.1 and §4.3.1 the model structures on
differential graded modules and algebras, and from §4.5.3, over a ring containing the rationals, on
commutative differential graded algebras once it shows that chain complexes are freely powered there.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory/Limits/Shapes/Pullback/PullbackObjObj.lean`: `Functor.PushoutObjObj`,
  `Functor.PullbackObjObj`. `CategoryTheory/Monoidal/PushoutProduct.lean`:
  `MonoidalCategory.Arrow.pushoutProduct`, `MonoidalCategory.Arrow.pullbackHom`.
  `CategoryTheory/Monoidal/Arrow.lean`. `CategoryTheory/Adjunction/Parametrized.lean`:
  `ParametrizedAdjunction`. `CategoryTheory/LiftingProperties/ParametrizedAdjunction.lean`:
  `ParametrizedAdjunction.hasLiftingProperty_iff`.
- `CategoryTheory/Monoidal/Closed/Basic.lean`: `MonoidalClosed`, `ihom`. `CategoryTheory/Monoidal/Action/`:
  `MonoidalLeftAction`, `MonoidalLeftAction.curriedAction`, `Functor.LeftLinear`. `Monoidal/Mon.lean`,
  `Mod.lean`, `CommMon_.lean`: `MonObj`, `Mon`, `Mon.forget`, `ModObj`, `Mod`, `Mod.forget`, `CommMon`.
  `Monoidal/Braided/`: `BraidedCategory`, `SymmetricCategory`.
- `CategoryTheory/Functor/Derived/LeftDerivedTwo.lean`: `Functor.IsLeftDerivedFunctor₂`,
  `Functor.HasLeftDerivedFunctor₂`. `CategoryTheory/Localization/Monoidal/Basic.lean`: `LocalizedMonoidal`,
  `MorphismProperty.IsMonoidal`.
- `CategoryTheory/SmallObject/Basic.lean`: `llp_rlp_of_hasSmallObjectArgument`.
  `CategoryTheory/Limits/Sifted.lean`: `IsSifted`.
- `AlgebraicTopology/SimplicialSet/AnodyneExtensions/PushoutProduct.lean`:
  `SSet.anodyneExtensions_pushoutObjObjι`, `SSet.fibration_pullbackObjObjπ`.
  `AlgebraicTopology/SimplicialSet/PushoutProduct.lean`. `AlgebraicTopology/SimplicialCategory/`:
  `SimplicialCategory`.
- `HomotopicalAlgebra.ModelCategory`, `ModelCategory.over`, and the contract of Part ModelCategories.

### From Tau Ceti

- `TauCeti/AlgebraicTopology/SimplicialObject/Bisimplicial.lean`: `CategoryTheory.SimplicialObject.diag`.
- `TauCeti/CategoryTheory/Monoidal/Mod/Tensor.lean`, `Symmetric.lean`:
  `CategoryTheory.Mod.monoidalCategory`, `CategoryTheory.Mod.symmetricCategory`: the balanced tensor
  product `⊗_A` of modules over a commutative monoid, for a braided (for the second, symmetric) monoidal
  category with coequalizers in which `X ⊗ −` and `− ⊗ X` preserve colimits indexed by categories in
  `Type`.

### From TauCetiRoadmap.EnrichedCategories

§1.3.1 (`V`-adjunctions), §2.2.1 (`V`-adjunctions as `V`-natural hom isomorphisms), §4.2.1 (tensored and
cotensored `V`-categories as closed actions), §4.2.2 (comparison maps of `V`-functors).

### From TauCetiRoadmap.ModelCategoryTheory

- Part WeakFactorizationSystems §1.2.1 (two-variable calculus).
- Part AccessibleLimits §5.1.3, §6.1.1, §7.1.1, §7.1.3 (the forgetful functor of a category of algebras
  creates limits; algebras for an accessible monad form an accessible category; a locally presentable
  category is complete; a complete accessible category is cocomplete): together, the categories of
  algebras of Layer 4 are locally presentable.
- Part ModelCategories §1.1.1, §1.1.4 (K. Brown's lemma, saturation), §1.3.1 (derived bifunctors),
  §2.1.1–§2.1.3, §2.2.1 (Quillen adjunctions and equivalences, `Under` categories), §2.4.1 (left Quillen
  bifunctors), §3.1.4, §3.2.5 (homotopy colimits, gluing lemma for cofibrant spans), §3.3.1, §3.3.5
  (properness, gluing lemma), §4.1.1 (classes of model categories), §5.1.3, §5.2.1 (induced structures),
  §6.1.1–§6.1.3 (products and projective structures), §6.2.2, §6.2.6 (homotopy colimits, functor tensor
  products).
- Part ReedyCategories §4.1.3, §4.1.4, §4.2.1, §4.2.3, §5.2.2, §6.1.3, §6.1.4, §6.2.3 (strict Reedy
  structures, bifunctors, simplicial objects in presheaf categories; levelwise properties, projective and
  injective Reedy structures, homotopy invariance of weighted colimits).
- Part KanQuillen §1.2.1, §1.2.2, §1.3.2, §1.4.3, §2.3.2, §3.3.2.

## References

- **Hovey.** Mark Hovey, *Model Categories*, Mathematical Surveys and Monographs 63, American Mathematical
  Society, 1999. §4.1: Defs 4.1.6, 4.1.12; §4.2: Def. 4.2.1, Lemma 4.2.2, Rem. 4.2.3, Cor. 4.2.5, Def. 4.2.6,
  Lemma 4.2.7, Prop. 4.2.8, Def. 4.2.16, Def. 4.2.18, Prop. 4.2.19; §4.3: Prop. 4.3.1, Thms 4.3.2–4.3.4.
- **Hovey 1998.** Mark Hovey, *Monoidal model categories*, preprint, 1998,
  [arXiv:math/9803002](https://arxiv.org/abs/math/9803002). The text after Def. 1.2; Thm 2.1, Cor. 2.2,
  Prop. 2.8, Thms 3.1, 3.3.
- **Schwede–Shipley.** Stefan Schwede and Brooke Shipley, *Algebras and modules in monoidal model
  categories*, Proc. London Math. Soc. 80 (2000), 491–511,
  [arXiv:math/9801082](https://arxiv.org/abs/math/9801082). Def. 3.3, Lemma 3.5, Thms 4.1, 4.3. Statement
  numbers are those of the journal version; the arXiv version (v1) numbers the monoid axiom Def. 2.2, the
  lemma on generators Lemma 2.3, and the two theorems Thms 3.1 and 3.3. Its monoidal model categories
  (arXiv version, Def. 2.1) are symmetric and have no unit axiom.
- **Higher Algebra.** Jacob Lurie, *Higher Algebra*, author's PDF, version of 18 September 2017,
  [math.ias.edu/~lurie/papers/HA.pdf](https://www.math.ias.edu/~lurie/papers/HA.pdf). §4.1.7 (p. 485),
  Ex. 4.1.7.6; Def. 4.1.8.1, Rem. 4.1.8.2, Prop. 4.1.8.3, Notation 4.1.8.10, Lemmas 4.1.8.11–4.1.8.13;
  Prop. 4.3.3.15, Rem. 4.3.3.16; Notation 4.5.4.1, Def. 4.5.4.2, Rems 4.5.4.3–4.5.4.5, Prop. 4.5.4.6,
  Lemmas 4.5.4.10, 4.5.4.11.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Defs A.3.1.1, A.3.1.2,
  Rem. A.3.1.3, Ex. A.3.1.4, Def. A.3.1.5, Rem. A.3.1.6, Prop. A.3.1.7, Rem. A.3.1.8 and the paragraph after
  it, Rem. A.3.1.9, Prop. A.3.1.10; Exs A.2.9.21, A.2.9.28, A.2.9.29, A.2.9.31, Cor. A.2.9.30.
- **HKRS.** Kathryn Hess, Magdalena Kędziorek, Emily Riehl and Brooke Shipley, *A necessary and sufficient
  condition for induced model structures*, J. Topol. 10 (2017), 324–369,
  [arXiv:1509.08154](https://arxiv.org/abs/1509.08154). Thm 2.2.3.
- **Riehl.** Emily Riehl, *Inductive presentations of generalized Reedy categories*, preprint, 15 February
  2017, [author's page](https://emilyriehl.github.io/files/generalized-reedy.pdf). Cor. 5.11, Ex. 5.12,
  Cor. 9.3.
- **Schwede–Shipley II.** Stefan Schwede and Brooke Shipley, *Equivalences of monoidal model categories*,
  Algebr. Geom. Topol. 3 (2003), 287–334. Def. 3.6; cited by locator only.
