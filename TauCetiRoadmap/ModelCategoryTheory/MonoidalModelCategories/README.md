# Roadmap: monoidal and enriched model categories

**Summary.** This roadmap develops model categories with a compatible monoidal structure, model categories
enriched over them, and the model structures on monoids, modules and commutative monoids.

It builds on Part ModelCategories, on the roadmap EnrichedCategories, and in its last layer on Parts
KanQuillen and ReedyCategories.

- **Quillen bifunctors (Layer 1).** Quillen adjunctions of two variables and their derived functors.
- **Monoidal model categories (Layer 2).** The pushout-product and unit axioms; the monoidal homotopy
  category.
- **Enriched model categories (Layer 3).** Model categories over a monoidal model category `V`.
- **Monoids and modules (Layer 4).** The monoid axiom; model structures on modules, monoids, bimodules and
  commutative monoids.
- **Simplicial model categories (Layer 5).** The case of simplicial sets; realization of simplicial
  objects.

**Headline theorems.**
- The homotopy category of a monoidal model category is closed monoidal, with tensor product the derived
  tensor product, and the homotopy category of a `V`-model category is a closed module over it (§2.3, §3.2).
- For a combinatorial symmetric monoidal model category satisfying the monoid axiom, modules over a monoid
  and monoids carry model structures with weak equivalences and fibrations detected on underlying objects
  (§4.2, §4.3).
- For a freely powered combinatorial symmetric monoidal model category, commutative monoids carry such a
  model structure (§4.5).
- The Kan–Quillen model structure is a symmetric monoidal model category, and the realization of a
  simplicial object of a simplicial model category computes its homotopy colimit on Reedy cofibrant
  objects (§5.1, §5.2).

## How to read the build

Layer 1 is the two-variable version of Part ModelCategories Layers 1 and 2. Layer 2 applies it to a tensor
product and derives the monoidal structure of the homotopy category from a derived bifunctor, which needs
no stability of weak equivalences under tensoring with arbitrary objects. Layer 3 does the same for an
action. Layer 4 transfers the model structure to categories of algebraic structures; the monoid axiom is
what controls pushouts of free maps when not every object is cofibrant. Layer 5 specializes to simplicial
sets.

## Conventions

Locators such as (Hovey, Def. 4.2.6) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§4.3.1` here and `Part
MonoidalModelCategories §4.3.1` elsewhere, is one target.

- **Pushout-product.** For a bifunctor `F : C₁ ⥤ C₂ ⥤ C₃` and maps `i : A ⟶ B`, `j : X ⟶ Y`, `i □ j` is the map
  from the pushout of `F(B, X)` and `F(A, Y)` over `F(A, X)` to `F(B, Y)`; Mathlib's `Functor.PushoutObjObj`.
  Check: for the product of sets, `(∅ ⟶ ∗) □ (∅ ⟶ ∗)` is `∅ ⟶ ∗` and `(∅ ⟶ ∗) □ (∗ ⊔ ∗ ⟶ ∗)` is `∗ ⊔ ∗ ⟶ ∗`.
- **Monoidal model category.** Hovey's: a closed monoidal category with a model structure such that `⊗` is a
  Quillen bifunctor and the unit axiom holds: for a cofibrant replacement `Q𝟙 ⟶ 𝟙` of the unit and every
  cofibrant `X`, `Q𝟙 ⊗ X ⟶ X` and `X ⊗ Q𝟙 ⟶ X` are weak equivalences. The unit axiom holds automatically when
  the unit is cofibrant, which is the definition of HTT (Def. A.3.1.2) and Higher Algebra (§4.1.7); that
  case is the class `[IsCofibrant (𝟙_ V)]`.
  Check: sets with the injective–surjective structure and the product; modules over a field with the
  trivial structure. Cochain complexes over a commutative ring with the projective structure have a
  cofibrant unit. Sets with cofibrations the surjections and all maps weak equivalences satisfy the
  pushout-product axiom, since a pushout-product of surjections is a surjection, and have a non-cofibrant
  unit; the unit axiom holds because every map is a weak equivalence.
- **Closedness.** A monoidal category is closed here when both `X ⊗ −` and `− ⊗ X` have right adjoints; for a
  symmetric monoidal category this is Mathlib's `MonoidalClosed`.
- **`V`-model category.** A category `M` that is tensored and cotensored over `V` in the sense of
  EnrichedCategories §4.2.1, with a model structure such that the tensor `V × M ⥤ M` is a Quillen bifunctor
  and `Q𝟙 ⊙ X ⟶ X` is a weak equivalence for cofibrant `X`. (Hovey, Def. 4.2.18.)
  Check: `V` over itself; for `V` sets with the trivial structure every model category with small coproducts
  and products.
- **Sizes.** As in Part ModelCategories.

## Layer 1: Quillen bifunctors

### 1.1 Definition and criteria

**1.1.1.** Define: an adjunction of two variables between model categories is a *Quillen adjunction of two
variables* when its left adjoint is a left Quillen bifunctor in the sense of Part ModelCategories §2.4.1.
Prove the equivalent forms through the two pullback-homs: the pullback-hom of a cofibration and a fibration
is a fibration, trivial if either map is. (Hovey, Def. 4.2.1, Lemma 4.2.2, Rem. 4.2.3; HTT, Def. A.3.1.1.)

*Needs:* Part ModelCategories §2.4.1; Mathlib `ParametrizedAdjunction.hasLiftingProperty_iff`.

**1.1.2.** Prove: for cofibrantly generated `C₁`, `C₂` with generators `I₁`, `J₁`, `I₂`, `J₂`, an adjunction of
two variables is Quillen exactly when `I₁ □ I₂` consists of cofibrations and `I₁ □ J₂`, `J₁ □ I₂` of trivial
cofibrations. (Hovey, Cor. 4.2.5.)

*Needs:* §1.1.1; Part WeakFactorizationSystems §1.2.1.

**1.1.3.** Prove: a left Quillen bifunctor has a left derived bifunctor computed on pairs of cofibrant
objects, and a Quillen adjunction of two variables induces an adjunction of two variables between homotopy
categories. (Hovey, Prop. 4.3.1.)

*Needs:* §1.1.1; Part ModelCategories §1.3.1.

**Checks.**

- The product of sets is a left Quillen bifunctor for the injective–surjective structure in both variables
  and target, and for the trivial structure.
- The product of sets is not a left Quillen bifunctor from two copies of the injective–surjective structure
  to the trivial structure: `(∅ ⟶ ∗) □ (∅ ⟶ ∗)` is `∅ ⟶ ∗`, which would have to be a bijection, the first
  factor being a trivial cofibration.

### Dependencies

Parts WeakFactorizationSystems, ModelCategories.

## Layer 2: Monoidal model categories

### 2.1 Definitions

**2.1.1.** Define monoidal model categories and symmetric monoidal model categories as in the Conventions,
with `IsCofibrant (𝟙_ V)` as a separate class. Prove: the unit axiom follows from a cofibrant unit and does
not depend on the cofibrant replacement; it is equivalent to: `X ⟶ (ihom Q𝟙).obj X` is a weak equivalence for
fibrant `X`. (Hovey, Def. 4.2.6, Lemma 4.2.7; HTT, Def. A.3.1.2, Rem. A.3.1.3.)

*Needs:* §1.1.1.

**2.1.2.** Prove: in a monoidal model category the cofibrant objects are closed under `⊗`, and `X ⊗ −`,
`− ⊗ X` preserve weak equivalences between cofibrant objects for cofibrant `X`; if the unit is cofibrant the
cofibrant objects form a monoidal subcategory. (Higher Algebra, Ex. 4.1.7.6.)

*Needs:* §2.1.1; Part ModelCategories §1.1.1.

**2.1.3.** Define monoidal Quillen adjunctions: a Quillen adjunction whose left adjoint is monoidal and
sends `Q𝟙 ⟶ 𝟙` to a weak equivalence; and weak monoidal ones, where the right adjoint is lax monoidal and
the induced oplax comparison maps of the left adjoint are weak equivalences on cofibrant objects. Prove
that they compose. (Hovey, Def. 4.2.16; Schwede–Shipley, *Equivalences of monoidal model categories*,
Def. 3.6.)

### 2.2 The pushout-product on arrows

**2.2.1.** Prove: in a monoidal category with pushouts preserved by `⊗` in each variable, the pushout-product
is a monoidal structure on the arrow category, symmetric when `⊗` is, with unit the map from the initial
object to the unit; Mathlib's instance is the Cartesian case. (Hovey, text after Def. 4.2.6; Higher
Algebra, Notation 4.1.8.10.)

*Needs:* Mathlib `Monoidal/PushoutProduct.lean`, `Monoidal/Arrow.lean`.

### 2.3 The homotopy category

**2.3.1.** Prove: the homotopy category of a monoidal model category is closed monoidal, symmetric when `V`
is, with tensor product the left derived bifunctor of `⊗`, internal homs the right derived functors of the
internal homs, and unit the image of the unit; the localization functor is lax monoidal, and monoidal on
cofibrant objects. (Hovey, Thm 4.3.2.)

*Proof route.* Hovey's: associativity and unit constraints are derived from those of `V` on cofibrant
objects; the unit axiom gives the unit isomorphisms.

*Needs:* §1.1.3, §2.1.2; Mathlib `IsLeftDerivedFunctor₂`.

**2.3.2.** Prove: if weak equivalences are stable under tensoring with every object on either side, the
monoidal structure of §2.3.1 is Mathlib's `LocalizedMonoidal`. A monoidal Quillen adjunction induces a
monoidal adjunction between homotopy categories.

*Needs:* §2.3.1, §2.1.3.

**Checks.**

- In cochain complexes of abelian groups with the projective structure, tensoring with `ℤ/2` does not
  preserve the quasi-isomorphism from the free resolution `ℤ ⟶ ℤ` of `ℤ/2` to
  `ℤ/2`, so `IsMonoidal` fails and §2.3.2 does not apply, while §2.3.1 gives the derived tensor product.
- Sets with all maps weak equivalences and cofibrations the surjections: the unit `∗` is not cofibrant,
  `Q𝟙 = ∅`, and the unit axiom asks `∅ × X ⟶ X` to be a weak equivalence for cofibrant `X`, that is for
  `X = ∅`; it holds.

### Dependencies

Layer 1; Part ModelCategories.

## Layer 3: Model categories over a monoidal model category

### 3.1 Definition and equivalent forms

**3.1.1.** Define `V`-model categories as in the Conventions, and the *simplicial model categories* as the
case `V` simplicial sets with the Kan–Quillen structure. Prove the equivalent forms: the pullback-power of a
cofibration of `V` and a fibration of `M` is a fibration, trivial if either is; the same for the enriched
hom of a cofibration and a fibration of `M`. (Hovey, Def. 4.2.18; HTT, Def. A.3.1.5, Rem. A.3.1.6.)

*Needs:* §1.1.1; EnrichedCategories §4.2.1.

**3.1.2.** Prove: `V` is a `V`-model category; the opposite of a `V`-model category is one for symmetric `V`;
`Over` and `Under` categories and products of `V`-model categories are `V`-model categories; change of base
along a monoidal Quillen adjunction `V ⇄ W` makes a `W`-model category a `V`-model category.

*Needs:* §3.1.1, §2.1.3; EnrichedCategories §1.2.2.

### 3.2 Homotopy categories and mapping objects

**3.2.1.** Prove: the homotopy category of a `V`-model category `M` is tensored, cotensored and enriched over
the homotopy category of `V`, by the derived functors; for cofibrant `X` and fibrant `Y` the hom object
`M(X, Y)` represents the derived enriched hom, and maps from the unit to it in the homotopy category of `V`
are the maps from `X` to `Y` in the homotopy category of `M`. (Hovey, Thm 4.3.4; HTT, Rem. A.3.1.8 for
simplicial sets.)

*Needs:* §1.1.3, §2.3.1, §3.1.1.

**3.2.2.** Prove: a map `f` between cofibrant objects of a `V`-model category is a weak equivalence exactly
when `M(f, Y)` is an isomorphism in the homotopy category of `V` for every fibrant `Y`.

*Needs:* §3.2.1.

### 3.3 Enriched Quillen adjunctions

**3.3.1.** Define a `V`-Quillen adjunction: a Quillen adjunction between `V`-model categories that is a
`V`-adjunction. Prove: a Quillen adjunction whose right adjoint is a `V`-functor is a `V`-Quillen adjunction
exactly when the comparison maps `K ⊙ F X ⟶ F(K ⊙ X)` are isomorphisms. (HTT, Rem. A.3.1.9.)

*Needs:* §3.1.1; EnrichedCategories §1.3.1, §4.2.2.

**3.3.2.** Prove: for a Quillen adjunction `F ⊣ G` between `V`-model categories with `G` a `V`-functor and
comparison maps weak equivalences on cofibrant objects, the adjunction is a Quillen equivalence exactly
when the induced functor between homotopy categories, enriched over the homotopy category of `V`, is an
equivalence of enriched categories. (HTT, Prop. A.3.1.10, Cor. A.3.1.12.)

*Needs:* §3.2.1, §3.3.1; Part ModelCategories §2.2.1.

**Checks.**

- A model category with small coproducts and products is a model category over sets with the trivial
  structure, and its enriched hom is its hom set.
- Cochain complexes over a commutative ring `R`, with the projective structure, are a model category over
  themselves, and the mapping object of §3.2.1 from a cofibrant `X` computes `RHom`.

### Dependencies

Layers 1, 2; EnrichedCategories.

## Layer 4: The monoid axiom, monoids and modules

### 4.1 The monoid axiom

**4.1.1.** Define: a monoidal model category satisfies the *monoid axiom* when every map of the class
generated, under pushouts, transfinite composition and retracts, by the maps `X ⊗ f` and `f ⊗ X` with `f` a
trivial cofibration and `X` an arbitrary object, is a weak equivalence. Prove: it holds when every object is
cofibrant; for cofibrantly generated `V` it may be tested on `f` in a generating set. (Schwede–Shipley,
Def. 3.3, Lemma 3.5 (2); Higher Algebra, Def. 4.1.8.1, Rem. 4.1.8.2.)

*Needs:* §2.1.1; Part WeakFactorizationSystems §1.1.1.

**4.1.2.** Prove, for a symmetric monoidal model category with the monoid axiom: the class of §4.1.1 is
stable under tensoring with any object and under pushout-product. (Higher Algebra, Lemma 4.1.8.11.)

*Needs:* §4.1.1, §2.2.1.

**4.1.3.** Prove: for two maps of cofibrations between cofibrant objects that are levelwise weak
equivalences, the induced map of pushout-products is a levelwise weak equivalence of cofibrations between
cofibrant objects. (Higher Algebra, Lemma 4.1.8.12.)

*Needs:* §2.1.2; Part ModelCategories §3.2.5.

### 4.2 Modules

**4.2.1.** Prove: for a combinatorial monoidal model category `V` and a monoid `A` such that either `A` is
cofibrant as an object or `V` satisfies the monoid axiom, the category of left `A`-modules has a
combinatorial model structure right-induced from `V`; when `V` is symmetric and satisfies the monoid axiom
and `A` is commutative, it is a monoidal model category under `⊗_A` satisfying the monoid axiom. (Schwede–Shipley, Thm 4.1 (1), (2).)

*Proof route.* Right induction along the forgetful functor, whose left adjoint is `A ⊗ −`; acyclicity is the
monoid axiom, or the pushout-product axiom when `A` is cofibrant.

*Needs:* §4.1.1; Part ModelCategories §5.1.3.

**4.2.2.** Prove: for monoids `A`, `B` that are cofibrant as objects of a combinatorial monoidal model
category, the category of `A`–`B`-bimodules has the right-induced model structure and its forgetful functor
is both left and right Quillen. (Higher Algebra, Prop. 4.3.3.15.)

*Needs:* Part ModelCategories §5.1.3.

**4.2.3.** Prove: for a combinatorial model category `M` and a monad on `M` whose underlying functor is a
left adjoint and left Quillen, the category of algebras has the right-induced model structure, and its
forgetful functor preserves colimits. (Higher Algebra, Rem. 4.3.3.16.)

*Needs:* Part ModelCategories §5.1.3; Part AccessibleLimits §5.2.2.

**4.2.4.** Prove: for an accessible `V`-model category `M` that is closed monoidal, with cofibrant unit of
`V`, and a monoid `A` of `M` such that every right `A`-module receives a weak equivalence from a module
whose underlying object is cofibrant, the category of right `A`-modules has the model structure
left-induced from `M`. (HKRS, Thm 2.2.3.)

*Needs:* Part ModelCategories §5.2.1.

### 4.3 Monoids

**4.3.1.** Prove: for a combinatorial monoidal model category `V` such that either every object is cofibrant,
or `V` is symmetric and satisfies the monoid axiom, the category of monoids in `V` has a combinatorial model
structure right-induced from `V`, and every cofibration of monoids whose source is cofibrant in `V` is a
cofibration in `V`. (Schwede–Shipley, Thm 4.1 (3); Higher Algebra, Prop. 4.1.8.3 (1), (2).)

*Proof route.* The underlying map of a pushout of monoids along a free map on `i : K ⟶ L` is a sequential
composite whose `n`-th step is a pushout of a pushout-product of `n` copies of `i` tensored with copies of
the source monoid; apply §4.1.2 or the pushout-product axiom.

*Needs:* §4.1.1, §4.1.2; Part ModelCategories §5.1.3; Part AccessibleLimits §5.2.2.

**4.3.2.** Prove: if every object of `V` is cofibrant and weak equivalences of `V` are stable under filtered
colimits, the model category of monoids is left proper. (Higher Algebra, Prop. 4.1.8.3 (4).)

*Needs:* §4.3.1, §4.1.3.

**4.3.3.** Prove: for `V` as in §4.3.1 and a commutative monoid `R`, the category of `R`-algebras has the
right-induced model structure; a weak equivalence of monoids `A ⟶ B` induces a Quillen equivalence between
module categories provided that, for every cofibrant right `A`-module `N`, the functor `N ⊗_A −` preserves
weak equivalences of left `A`-modules. (Schwede–Shipley, Thms 4.1 (3), 4.3.)

*Needs:* §4.2.1, §4.3.1; Part ModelCategories §2.2.1.

### 4.4 Sifted homotopy colimits

**4.4.1.** Prove: for `V` combinatorial monoidal such that every object is cofibrant, or `V` symmetric with
the monoid axiom, left proper with cofibrations generated by cofibrations between cofibrant objects: for a
small category `J` such that homotopy colimits over `J` in `V` commute with the derived tensor product in
each pair of variables and constant diagrams have homotopy colimit their value, the forgetful functor from
monoids to `V` preserves cocones exhibiting homotopy colimits over `J`. (Higher Algebra, Lemma 4.1.8.13, the
model-categorical part of its proof.)

*Needs:* §4.3.1, §4.1.3; Part ModelCategories §3.1.4, §6.1.2, §6.2.2.

### 4.5 Commutative monoids

**4.5.1.** Define, for a combinatorial symmetric monoidal model category: the iterated pushout-product
`∧ⁿ(f)` with its action of the symmetric group; `f` is a *power cofibration* when each `∧ⁿ(f)` is a
cofibration for the projective structure on objects with an action of the symmetric group on `n` letters;
`V` is *freely powered* when it satisfies the monoid axiom, is left proper with cofibrations generated by
cofibrations between cofibrant objects, and every cofibration is a power cofibration. (Higher Algebra,
Notation 4.5.4.1, Def. 4.5.4.2, Rems 4.5.4.3–4.5.4.5.)

*Needs:* §2.2.1, §4.1.1; Part ModelCategories §6.1.2.

**4.5.2.** Prove: the external pushout-product of projective cofibrations of diagram categories is a
projective cofibration; for a power cofibration `f` the induced map on symmetric powers
`Symⁿ(Y; X) ⟶ Symⁿ(Y)` is a cofibration, and a weak equivalence if `f` is one and `n > 0`. (Higher Algebra,
Lemmas 4.5.4.10, 4.5.4.11.)

*Needs:* §4.5.1, §1.1.2; Part ModelCategories §6.1.3.

**4.5.3.** Prove: for a freely powered combinatorial symmetric monoidal model category, the category of
commutative monoids has a combinatorial model structure right-induced from `V`. (Higher Algebra,
Prop. 4.5.4.6.)

*Needs:* §4.5.2, §4.1.1; Part ModelCategories §5.1.3; Part AccessibleLimits §5.2.2.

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
filtered colimits, and the monoid axiom holds. (HTT, Ex. A.3.1.4; Hovey, Prop. 4.2.8.)

*Needs:* §1.1.2, §4.1.1; Mathlib `SSet.anodyneExtensions_pushoutObjObjι`; Part KanQuillen §1.2.1, §1.2.2,
§2.3.2, §3.3.2.

**5.1.2.** Prove: in a simplicial model category, for cofibrant `X` and fibrant `Y` the mapping simplicial
set is a Kan complex whose `π₀` is the set of maps in the homotopy category; a map between cofibrant
objects is a weak equivalence exactly when it induces weak homotopy equivalences on mapping spaces into
every fibrant object. (HTT, Rem. A.3.1.8.)

*Needs:* §3.2.1, §3.2.2, §5.1.1; Part KanQuillen §1.3.2.

**5.1.3.** Prove the recognition theorem: let `M` be a category enriched, tensored and cotensored over
simplicial sets with a model structure in which every object is cofibrant and weak equivalences are stable
under filtered colimits. Then `M` is a simplicial model category exactly when the pushout-product of a
monomorphism of simplicial sets with a cofibration is a cofibration and `Δ[n] ⊙ X ⟶ X` is a weak equivalence
for all `X` and `n`. (HTT, Prop. A.3.1.7.)

*Needs:* §3.1.1, §5.1.1; Part ModelCategories §3.2.5, §3.3.1.

**5.1.4.** Prove: in a simplicial model category the full simplicial subcategory of fibrant-cofibrant
objects has Kan complexes as mapping spaces, and a map between fibrant-cofibrant objects is a weak
equivalence exactly when it is a simplicial homotopy equivalence, that is, has an inverse up to homotopies
given by maps from `Δ[1] ⊙ X`. (HTT, Rem. A.3.1.8.)

*Needs:* §5.1.2, §3.1.1; Part ModelCategories §2.3.1.

### 5.2 Realization of simplicial objects

**5.2.1.** Prove: the cosimplicial simplicial set `Δ[•]` is Reedy cofibrant and weakly equivalent to the
constant cosimplicial object at a point; so for a simplicial model category `M` with small colimits the
realization `X ↦ Δ[•] ⊗_Δ X` of simplicial objects is left Quillen for the Reedy structure. (HTT,
Exs A.2.9.28, A.2.9.29; Riehl, Ex. 5.12.)

*Needs:* §5.1.1, §3.1.1; Part ReedyCategories §4.1.3, §4.2.1, §4.2.2.

**5.2.2.** Prove: for a simplicial model category with the projective structure on simplicial objects, there
is a natural map in the homotopy category from the homotopy colimit of a simplicial object to its
realization, an isomorphism for Reedy cofibrant simplicial objects. (HTT, Cor. A.2.9.30.)

*Needs:* §5.2.1; Part ModelCategories §3.1.4, §6.1.2.

**5.2.3.** Prove: the realization of a bisimplicial set, as a simplicial object in simplicial sets, is its
diagonal, every bisimplicial set is Reedy cofibrant, and so the diagonal exhibits the homotopy colimit of a
simplicial object in simplicial sets. (HTT, Exs A.2.9.21, A.2.9.31.)

*Needs:* §5.2.2; Part KanQuillen §1.4.3; Part ReedyCategories §4.2.3; Tau Ceti `SimplicialObject.diag`.

**Checks.**

- `Δ[1] ⊗ Δ[1]` with its boundary: the pushout-product of `∂Δ[1] ⊆ Δ[1]` with itself is the inclusion of the
  boundary of the square.
- The realization of the constant simplicial object at `X` is `X`, and its homotopy colimit is `X` since
  the simplex category has a contractible nerve; §5.2.2 is the identity in this case.

### Dependencies

Layers 1–4; Parts ReedyCategories, KanQuillen.

## Downstream consumers

Part EnrichedHomotopyTheory uses Layers 1–4 and §5.1. Part BousfieldLocalization uses Layer 3 and Layer 5.
DerivedModuleAlgebra and DGAInfinity apply §4.2.1, §4.3.1 and §4.5.3 to chain complexes.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's pushout-product and pullback-hom constructions
with their lifting adjunction, `MonoidalClosed`, monoid, module and commutative monoid objects, left derived
bifunctors, localized monoidal categories; Mathlib's pushout-product theorem for anodyne extensions.

Not in this roadmap: enriched category theory itself (EnrichedCategories); model structures on categories
of enriched categories and on enriched diagram categories (Part EnrichedHomotopyTheory); model structures on
chain complexes, differential graded algebras and modules, which are instances of Layer 4 owned by
DerivedModuleAlgebra and DGAInfinity.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory/Limits/Shapes/Pullback/PullbackObjObj.lean`: `Functor.PushoutObjObj`,
  `Functor.PullbackObjObj`. `CategoryTheory/Monoidal/PushoutProduct.lean`: `MonoidalCategory.pushoutProduct`,
  `pullbackHom`. `CategoryTheory/LiftingProperties/ParametrizedAdjunction.lean`,
  `LiftingProperties/PushoutProduct.lean`.
- `CategoryTheory/Monoidal/Closed/Basic.lean`: `MonoidalClosed`, `ihom`. `Monoidal/Mon.lean`, `Mod.lean`,
  `CommMon_.lean`: `MonObj`, `Mon`, `ModObj`, `Mod`, `CommMon`. `Monoidal/Braided/`: `BraidedCategory`,
  `SymmetricCategory`.
- `CategoryTheory/Functor/Derived/LeftDerivedTwo.lean`: `IsLeftDerivedFunctor₂`, `HasLeftDerivedFunctor₂`.
  `CategoryTheory/Localization/Monoidal/Basic.lean`: `LocalizedMonoidal`, `MorphismProperty.IsMonoidal`.
- `AlgebraicTopology/SimplicialSet/AnodyneExtensions/PushoutProduct.lean`:
  `SSet.anodyneExtensions_pushoutObjObjι`, `SSet.fibration_pullbackObjObjπ`.
  `AlgebraicTopology/SimplicialSet/PushoutProduct.lean`. `AlgebraicTopology/SimplicialCategory/`:
  `SimplicialCategory`.
- `HomotopicalAlgebra.ModelCategory` and the contract of Part ModelCategories.

### From Tau Ceti

- `TauCeti/CategoryTheory/Localization/DerivabilityStructure/Derives.lean`: `isLeftDerivedFunctor₂_comp`.
- `TauCeti/AlgebraicTopology/SimplicialObject/Bisimplicial.lean`: `SimplicialObject.diag`.

### From TauCetiRoadmap.EnrichedCategories

§1.2.2 (change of base), §1.3.1 (`V`-adjunctions), §4.1.1, §4.2.1, §4.2.2 (tensors, cotensors, closed
actions), §8.1.2 (simplicial sets).

### From TauCetiRoadmap.ModelCategoryTheory

- Part WeakFactorizationSystems §1.2.1 (two-variable calculus).
- Part ModelCategories §1.1.1, §1.3.1 (deriving functors and bifunctors), §2.1.1–§2.2.2 (Quillen
  adjunctions and equivalences), §2.3.1 (homotopy extension), §2.4.1 (left Quillen bifunctors), §3.1.4, §3.2.5 (homotopy colimits, gluing lemma), §3.3.1 (properness),
  §4.1.1 (classes of model categories), §5.1.2, §5.1.3 (induced structures), §6.1.2, §6.1.3 (projective
  structures).
- Part ReedyCategories §4.1.3, §4.2.1, §4.2.2 (strict Reedy structures and bifunctors).
- Part KanQuillen §1.2.1, §1.2.2, §1.3.1, §1.4.3, §2.3.1, §2.3.2, §3.3.2.

## References

- **Hovey.** Mark Hovey, *Model Categories*, Mathematical Surveys and Monographs 63, American Mathematical
  Society, 1999. §4.1: Defs 4.1.6, 4.1.12, 4.1.13; §4.2: Def. 4.2.1, Lemma 4.2.2, Rem. 4.2.3, Lemma 4.2.4,
  Cor. 4.2.5, Def. 4.2.6, Lemma 4.2.7, Prop. 4.2.8, Def. 4.2.16, Def. 4.2.18; §4.3: Prop. 4.3.1, Thms 4.3.2,
  4.3.4.
- **Schwede–Shipley.** Stefan Schwede and Brooke Shipley, *Algebras and modules in monoidal model
  categories*, Proc. London Math. Soc. 80 (2000), 491–511,
  [arXiv:math/9801082](https://arxiv.org/abs/math/9801082). Def. 3.3, Lemma 3.5, Thms 4.1, 4.3. Cited by
  locator.
- **Higher Algebra.** Jacob Lurie, *Higher Algebra*, author's PDF, version of 18 September 2017,
  [math.ias.edu/~lurie/papers/HA.pdf](https://www.math.ias.edu/~lurie/papers/HA.pdf). §4.1.7 (p. 485),
  Ex. 4.1.7.6; Def. 4.1.8.1, Rem. 4.1.8.2, Prop. 4.1.8.3, Notation 4.1.8.10, Lemmas 4.1.8.11–4.1.8.13;
  Prop. 4.3.3.15, Rem. 4.3.3.16; Notation 4.5.4.1, Def. 4.5.4.2, Rems 4.5.4.3–4.5.4.5, Prop. 4.5.4.6,
  Lemmas 4.5.4.10, 4.5.4.11.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Defs A.3.1.1, A.3.1.2,
  Rem. A.3.1.3, Ex. A.3.1.4, Def. A.3.1.5, Rem. A.3.1.6, Prop. A.3.1.7, Rems A.3.1.8, A.3.1.9, Prop. A.3.1.10,
  Cor. A.3.1.12; Exs A.2.9.21, A.2.9.28, A.2.9.29, A.2.9.31, Cor. A.2.9.30.
- **HKRS.** Kathryn Hess, Magdalena Kędziorek, Emily Riehl and Brooke Shipley, *A necessary and sufficient
  condition for induced model structures*, J. Topol. 10 (2017), 324–369,
  [arXiv:1509.08154](https://arxiv.org/abs/1509.08154). Thm 2.2.3.
- **Riehl.** Emily Riehl, *Inductive presentations of generalized Reedy categories*, preprint, 15 February
  2017. Ex. 5.12.
- **Schwede–Shipley II.** Stefan Schwede and Brooke Shipley, *Equivalences of monoidal model categories*,
  Algebr. Geom. Topol. 3 (2003), 287–334. Def. 3.6; cited by locator only.
