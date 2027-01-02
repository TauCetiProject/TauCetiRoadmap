# Roadmap: enriched categories

**Summary.** This roadmap develops the theory of categories enriched in a monoidal category `V`: functor
categories and the Yoneda lemma, tensors and cotensors, weighted limits and colimits, Kan extensions, and
the category of small `V`-categories.

It builds on Mathlib's enriched categories, on Tau Ceti's category of enriched categories and tensor
product of enriched categories, and, for local presentability, on ModelCategoryTheory, Part
AccessibleLimits.

- **The 2-category of `V`-categories (Layer 1).** Natural transformations, underlying categories, tensor
  product and opposite, change of base, adjunctions and equivalences.
- **Representables (Layer 2).** `V` as a `V`-category, representable functors, the weak Yoneda lemma.
- **Functor categories (Layer 3).** Ends, the `V`-category of `V`-functors, the Yoneda lemma.
- **Tensors and cotensors (Layer 4).** Tensored and cotensored `V`-categories and closed actions of `V`.
- **Weighted limits and colimits (Layer 5).**
- **Kan extensions (Layer 6).** Pointwise Kan extensions and the adjoints of restriction.
- **Small `V`-categories (Layer 7).** `V`-graphs, free `V`-categories, colimits and local presentability.
- **Instances (Layer 8).** Ordinary, simplicial, linear and differential graded categories.

**Headline theorems.**
- For a small `V`-category `C` and `V` symmetric monoidal closed and complete, `V`-functors `C ⥤ D` form a
  `V`-category, and the Yoneda lemma holds in it (§3.2, §3.3).
- A tensored and cotensored `V`-category is the same as a category with a closed action of `V` (§4.2).
- For a tensored, cotensored `V`-category with small limits and colimits, restriction of diagrams along a
  `V`-functor between small `V`-categories has both `V`-adjoints, computed pointwise (§6.2).
- For `V` cocomplete with `⊗` cocontinuous in each variable, the category of small `V`-categories is
  cocomplete, and it is locally presentable when `V` is moreover locally presentable (§7.2).

## How to read the build

Layers 1 and 2 need no limits in `V` and collect the 2-categorical vocabulary. Layer 3 builds the functor
`V`-category by ends in `V`; it is the foundation of Layers 5 and 6. Layer 4 is independent of Layer 3
except for its last section. Layer 5 defines weighted limits by representability in `V` and reduces them to
conical limits and cotensors. Layer 6 computes Kan extensions by weighted colimits. Layer 7 studies the
ordinary category of all small `V`-categories. Layer 8 identifies the general notions with the ones in the
libraries for particular `V`.

## Conventions

Locators such as (Kelly, §3.7) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§4.2.1`, is one target.

- **The base.** `V` is a monoidal category, never assumed Cartesian. Layer 1 needs `V` monoidal only,
  braided for tensor products and opposites and symmetric where §1.2.1 says so. Layer 7 needs `V`
  monoidal with the colimit hypotheses each target states. Layers 2–6 and 8 take `V` symmetric monoidal
  closed (Mathlib `SymmetricCategory`, `MonoidalClosed`), the setting of Kelly from §1.6 on, in which
  `Cᵒᵖ`, `Cᵒᵖ ⊗ C` and the functor `V`-categories are formed; from Layer 3 on `V` has the small limits
  used, and from Layer 4 on small colimits.
  Check: sets, simplicial sets, modules over a commutative ring and cochain complexes of such modules are
  symmetric monoidal closed, complete and cocomplete; the last two are not Cartesian, and the last gives
  differential graded categories.
- **Order of composition.** Mathlib's `eComp : (X ⟶[V] Y) ⊗ (Y ⟶[V] Z) ⟶ (X ⟶[V] Z)` is diagrammatic, and all
  formulas follow it.
  Check: for `V` abelian groups and a one-object `V`-category with endomorphism group `R`, `eComp` sends
  `r ⊗ s` to the endomorphism "first `r`, then `s`".
- **Sizes.** A `V`-category has a type of objects in a universe `u` and hom objects in `V`; it is *small*
  when its objects form a small type relative to the limits `V` has. Functor `V`-categories `[C, D]` are
  formed for small `C`.
- **`V`-natural transformations.** A `V`-natural transformation `F ⟶ G` between `V`-functors is a family of
  maps `𝟙_ V ⟶ (F X ⟶[V] G X)` with the `V`-naturality square (Kelly, (1.7)), for `V` monoidal. In Lean it is
  `CenterUnitGradedNatTrans V F G`, Mathlib's `GradedNatTrans` at the unit `𝟙_ (Center V)` of the Drinfeld
  center, whose half-braiding is given by the unitors (§1.1.1). Mathlib's `EnrichedNatTrans F G` is a natural
  transformation `F.forget ⟶ G.forget` of the underlying ordinary functors, and so are the morphisms of
  Mathlib's category `EnrichedFunctor.category` and the 2-cells of Mathlib's bicategory structure on
  `EnrichedCat V`; none of these is used for `V`-natural transformations.
  Check: for `V` cochain complexes over a field `k`, a `V`-natural transformation has components closed of
  degree 0 commuting with all morphisms of every degree, while a natural transformation of underlying
  functors commutes only with the closed degree 0 morphisms. For `A = k[x]/(x²)` with `x` in degree 1 and
  zero differential, `B = M₂(k) ⊗ A`, both one-object, and `F : A ⥤ B` sending `x` to `e₁₁ ⊗ x`, the
  natural transformations `F.forget ⟶ F.forget` are all of `M₂(k)`, and the `V`-natural ones `F ⟶ F`
  are the diagonal matrices.
- **Tensors and cotensors.** `K ⊙ X` and `K ⋔ X` denote the tensor and the cotensor of an object `X` of a
  `V`-category by an object `K` of `V`: `(K ⊙ X ⟶[V] Y) ≅ (ihom K).obj (X ⟶[V] Y) ≅ (X ⟶[V] K ⋔ Y)`.
  Check: in `V` itself `K ⊙ X = K ⊗ X` and `K ⋔ X = (ihom K).obj X`; in simplicial sets `Δ[1] ⋔ X` is the
  path object.

## Layer 1: The 2-category of `V`-categories

### 1.1 Functors and natural transformations

**1.1.1.** Define, for `V` monoidal, `CenterUnitGradedNatTrans V F G` as Mathlib's
`GradedNatTrans (𝟙_ (Center V)) F G`, its identity `CenterUnitGradedNatTrans.id` with components `eId`, its
vertical composite (Kelly, (1.8)) with components `CenterUnitGradedNatTrans.vcompApp`, and its whiskerings
`CenterUnitGradedNatTrans.whiskerLeft` and `CenterUnitGradedNatTrans.whiskerRight` by `V`-functors on either
side (Kelly, (1.9)). Prove: the components of the vertical composite are `V`-natural
(`CenterUnitGradedNatTrans.vcompApp_naturality`); these make `V`-categories,
`V`-functors and `V`-natural transformations a strict 2-category, a `Bicategory.Strict` instance on a type
synonym of Mathlib's `EnrichedCat V` with the same objects and 1-cells; for braided `V`,
`CenterUnitGradedNatTrans V F G` and Tau Ceti's `UnitGradedNatTrans F G` have the same components and are in
bijection, compatibly with `UnitGradedNatTrans.id` and `UnitGradedNatTrans.comp`. (Kelly, §1.2.)

*Needs:* Mathlib `GradedNatTrans`, `Center`, `EnrichedCat`, `Bicategory.Strict`; Tau Ceti
`UnitGradedNatTrans`.

**1.1.2.** Prove: the underlying-category construction (`ForgetEnrichment` on objects,
`EnrichedFunctor.forget` on 1-cells) is a 2-functor from the 2-category of §1.1.1 to categories; a `V`-natural
transformation has an underlying natural transformation
`CenterUnitGradedNatTrans.toEnrichedNatTrans : CenterUnitGradedNatTrans V F G → EnrichedNatTrans F G` with the
same components, which for braided `V` agrees with Tau Ceti's `UnitGradedNatTrans.toOrdinary` under §1.1.1;
this passage is injective (`CenterUnitGradedNatTrans.toEnrichedNatTrans_injective`), and bijective when
`𝟙_ V` is a separator (Mathlib `IsSeparator`; `CenterUnitGradedNatTrans.toEnrichedNatTrans_bijective`).
(Kelly, §1.3.)

*Needs:* §1.1.1; Mathlib `ForgetEnrichment`, `EnrichedFunctor.forget`, `EnrichedNatTrans`, `IsSeparator`;
Tau Ceti `UnitGradedNatTrans.toOrdinary`.

### 1.2 Tensor product, opposite, change of base

**1.2.1.** Prove, for braided `V`: the tensor product of `V`-categories is functorial in both variables.
Prove, for symmetric `V`: it is symmetric and associative up to isomorphism with unit the one-object
`V`-category on `𝟙_ V`, and the opposite is an involution compatible with it. (Kelly, §1.4.)

*Needs:* Tau Ceti `tensorEnrichedCategory`; Mathlib `Enriched/Opposite.lean`.

**1.2.2.** Prove: change of base along a lax monoidal functor `V ⥤ W` is a 2-functor from `V`-categories to
`W`-categories, compatible with composition of lax monoidal functors and with underlying categories; a
monoidal adjunction induces a 2-adjunction. (HTT, Rem. A.1.4.3, for the construction on `V`-categories;
Kelly, Introduction and §1.3, for the underlying-category 2-functor, the case `W` sets; the rest is
standard.)

*Needs:* §1.1.1; Mathlib `TransportEnrichment`.

### 1.3 Adjunctions and equivalences

**1.3.1.** Define `V`-adjunctions and `V`-equivalences as adjunctions and equivalences (Mathlib
`Bicategory.Adjunction`, `Bicategory.Equivalence`) in the strict 2-category of §1.1.1, and `V`-fully faithful
functors (`IsEnrichedFullyFaithful`: `F.map X Y` is an isomorphism for all `X`, `Y`; Kelly, §1.2). Prove: the
underlying functor of a `V`-fully faithful `V`-functor is fully faithful
(`IsEnrichedFullyFaithful.full_and_faithful_forget`; Kelly, §1.3); a `V`-functor is a `V`-equivalence exactly
when it is `V`-fully faithful and essentially surjective on underlying categories. (Kelly, §1.11, where the
quasi-inverse is obtained from §2.2.1 for closed `V`; for `V` monoidal it is built directly, conjugating the
inverse hom maps by chosen isomorphisms of underlying categories from each object to one in the image.)

*Needs:* §1.1.1, §1.1.2.

**Checks.**

- For `V` sets all notions reduce to the ordinary ones through Mathlib's `enrichedCategoryTypeEquivCategory`.
- For `V` abelian groups, a `V`-functor between one-object `V`-categories is a ring homomorphism, and it is
  a `V`-equivalence exactly when it is an isomorphism. So Morita equivalent rings need not be
  `V`-equivalent as one-object categories: a field `k` and the matrix ring `M₂(k)` are Morita equivalent
  and not isomorphic.

### Dependencies

Mathlib, Tau Ceti.

## Layer 2: Closed `V` and representable functors

### 2.1 Representables

**2.1.1.** Construct, for `V` symmetric monoidal closed: the `V`-functors `C(X, −) : C ⥤ V` and
`C(−, X) : Cᵒᵖ ⥤ V`, and the hom `V`-functor `Cᵒᵖ ⊗ C ⥤ V`; prove their compatibility with Mathlib's
`eHomFunctor` on underlying categories. (Kelly, §1.6, §1.8.)

*Needs:* §1.2.1; Mathlib `MonoidalClosed.enrichedCategorySelf`.

**2.1.2.** Define extraordinary `V`-natural families `K ⟶ T(X, X)` and `T(X, X) ⟶ K` for `T : Cᵒᵖ ⊗ C ⥤ V`,
and prove their composition calculus with ordinary `V`-natural transformations. (Kelly, §1.7.)

*Needs:* §1.1.1, §1.2.1; Mathlib `MonoidalClosed.enrichedCategorySelf`.

### 2.2 The weak Yoneda lemma

**2.2.1.** Prove: for a `V`-functor `F : C ⥤ V` and an object `X`, `V`-natural transformations
`C(X, −) ⟶ F` are in bijection with maps `𝟙_ V ⟶ F X`. Hence the representing object of a representable
`V`-functor is unique up to unique isomorphism; a `V`-adjunction `L ⊣ R` between `L : C ⥤ D` and
`R : D ⥤ C` is the same as a family of isomorphisms `(L X ⟶[V] Y) ≅ (X ⟶[V] R Y)` that is `V`-natural in
both variables; and a `V`-functor `G : D ⥤ C` has a left `V`-adjoint exactly when each `C(X, G −)` is
representable. (Kelly, §§1.9–1.11.)

*Needs:* §2.1.1, §1.3.1.

### Dependencies

Layer 1.

## Layer 3: Ends and functor categories

### 3.1 Ends in `V`

**3.1.1.** Define the end of a `V`-functor `T : Cᵒᵖ ⊗ C ⥤ V`, for small `C`, as a universal extraordinary
`V`-natural family, and construct it as an equalizer of products of internal homs. Prove Fubini and the
interchange of ends with `(ihom K).obj`. (Kelly, §2.1.)

*Needs:* §2.1.2; Mathlib `end_`.

### 3.2 The functor `V`-category

**3.2.1.** Construct, for a small `V`-category `C` and a `V`-category `D`, the `V`-category `[C, D]` on a type
synonym of `EnrichedFunctor V C D`, with hom objects the ends of `D(F X, G X)`. Prove: its underlying
category is the category of `V`-functors and `V`-natural transformations of §1.1.1; evaluation is a
`V`-functor `[C, D] ⊗ C ⥤ D`. For `V` with small coproducts, define the free `V`-category on an ordinary
small category `J`: its objects are those of `J`, its hom objects the copowers `J(i, j) · 𝟙_ V` (the
coproduct of copies of `𝟙_ V` indexed by `J(i, j)`), and its composition is induced by that of `J`, through
`(J(i, j) · 𝟙_ V) ⊗ (J(j, l) · 𝟙_ V) ≅ (J(i, j) × J(j, l)) · 𝟙_ V`, since `⊗` preserves coproducts in each
variable for closed `V`. Prove: for `C` this free `V`-category and `D` an `EnrichedOrdinaryCategory`, `[C, D]`
is `J ⥤ D` with Mathlib's `enrichedHom`. (Kelly, §2.2, §2.5.)

*Needs:* §3.1.1, §1.1.1; Mathlib `Enriched/FunctorCategory.lean`, `EnrichedOrdinaryCategory`.

**3.2.2.** Prove the isomorphism of `V`-categories `[C ⊗ D, E] ≅ [C, [D, E]]`, natural in the three
variables. (Kelly, §2.3.)

*Needs:* §3.2.1, §1.2.1.

### 3.3 The Yoneda lemma

**3.3.1.** Prove: for `F : C ⥤ V` and an object `X` of a small `V`-category `C`, the hom object
`[C, V](C(X, −), F)` is isomorphic to `F X`, `V`-naturally in `X` and `F`; the Yoneda embedding
`Cᵒᵖ ⥤ [C, V]` is `V`-fully faithful. (Kelly, §2.4.)

*Needs:* §3.2.1, §2.2.1.

**Checks.**

- For `V` sets, `[C, D]` is the functor category and §3.3.1 is the Yoneda lemma.
- For `V` cochain complexes, the degree 0 cycles of the hom complex of `[C, D]` are the `V`-natural
  transformations of the Conventions.

### Dependencies

Layers 1, 2.

## Layer 4: Tensors and cotensors

### 4.1 Definitions

**4.1.1.** Define `HasTensor K X`, `HasCotensor K X` and the classes `HasTensors V C`, `HasCotensors V C` by
the representability statements of the Conventions. Prove: tensors and cotensors are unique up to unique
isomorphism and functorial in both variables; `V` has both; `Cᵒᵖ` has tensors exactly when `C` has
cotensors; `(K ⊗ L) ⊙ X ≅ K ⊙ (L ⊙ X)` and `𝟙_ V ⊙ X ≅ X`. (Kelly, §3.7; HTT, §A.1.4.)

*Needs:* §2.2.1.

### 4.2 Closed actions

**4.2.1.** Prove: for a `V`-category `C` with tensors and cotensors, the underlying category carries a left
action of `V` (Mathlib `MonoidalLeftAction`) by tensors, each `− ⊙ X` has a right adjoint `C(X, −)` and each
`K ⊙ −` a right adjoint `K ⋔ −`. Conversely, a category with a left action of `V` such that each `− ⊙ X`
and each `K ⊙ −` has a right adjoint is the underlying category of a tensored and cotensored `V`-category,
unique up to isomorphism; the two constructions are inverse. (Hovey, Defs 4.1.6, 4.1.12, 4.1.13; Kelly,
§1.11, §3.7.)

*Needs:* §4.1.1, §1.3.1.

**4.2.2.** Prove: for `V`-categories with tensors, a `V`-functor `F` has natural comparison maps
`K ⊙ F X ⟶ F (K ⊙ X)`; an ordinary functor between underlying categories with such maps, compatible with the
action, underlies a unique `V`-functor; a `V`-functor between tensored and cotensored `V`-categories whose
underlying functor has a left adjoint has a left `V`-adjoint exactly when it preserves cotensors. (Kelly,
(3.14) for colimits, with §3.7, for the first clause; standard, for the second; Kelly, Thm 4.85, for the
last.)

*Needs:* §4.2.1.

**4.2.3.** Prove: for small `C` and `D` with tensors or cotensors, `[C, D]` has them levelwise. (Kelly,
§3.3, for weighted limits and colimits existing pointwise, of which cotensors and tensors are cases by
§3.7.)

*Needs:* §3.2.1, §4.1.1.

**Checks.**

- The category of groups, enriched in sets, has tensors `K ⊙ G` the `K`-fold free product and cotensors the
  `K`-fold product.
- For `V` abelian groups and `C` the one-object category on a ring `R`, the tensor `ℤ/2 ⊙ ∗` exists exactly
  when `Hom(ℤ/2, R)` is isomorphic to `R` as a module over `R`, which fails for `R = ℤ`.

### Dependencies

Layers 1, 2; §4.2.3 uses Layer 3.

## Layer 5: Weighted limits and colimits

### 5.1 Definitions

**5.1.1.** Define, for a weight `W : J ⥤ V` on a small `V`-category `J` and `F : J ⥤ C`, the weighted limit
`{W, F}` by `C(X, {W, F}) ≅ [J, V](W, C(X, F −))`, and the weighted colimit `W ∗ F` for `W : Jᵒᵖ ⥤ V` dually.
Prove: uniqueness, functoriality in `W` and `F`, and the Yoneda isomorphisms `{J(j, −), F} ≅ F j`,
`J(−, j) ∗ F ≅ F j`. (Kelly, §3.1.)

*Needs:* §3.2.1, §3.3.1.

**5.1.2.** Prove: cotensors, tensors, ends and coends in a `V`-category, and conical limits and colimits,
are weighted limits and colimits; the conical ones agree with Mathlib's `HasConicalLimit`. (Kelly, §3.7,
§3.8, §3.10.)

*Needs:* §5.1.1, §4.1.1.

### 5.2 Calculus

**5.2.1.** Prove: weighted limits are preserved by representables and by right `V`-adjoints; weighted limits
in `[C, D]` are computed levelwise; iterated weighted limits satisfy Fubini; `W ↦ {W, F}` sends weighted
colimits of weights to weighted limits. (Kelly, §3.2, §3.3.)

*Needs:* §5.1.1.

**5.2.2.** Prove: a `V`-category with cotensors and conical limits of small shapes has all small weighted
limits, with `{W, F}` the end of `W j ⋔ F j`; dually for colimits. (Kelly, §3.10.)

*Needs:* §5.1.2, §5.2.1.

**5.2.3.** Prove: for `V` sets, weighted limits are Mathlib's unenriched weighted limits and conical limits
are limits. (Kelly, §3.4.)

*Needs:* §5.1.1, §5.1.2; Mathlib `WeightedCone`, `HasWeightedLimit`, `enrichedCategoryTypeEquivCategory`.

**Checks.**

- In simplicial sets, enriched over themselves, the limit of a cospan weighted by `Δ[0] ⟶ Δ[1] ⟵ Δ[0]` is
  the homotopy pullback built from the path object; the conical limit is the pullback.
- Conical limits do not suffice: in a `V`-category without cotensors, `{W, F}` for `J` a point and `W = K`
  is the cotensor `K ⋔ F`.

### Dependencies

Layers 1–4.

## Layer 6: Kan extensions

### 6.1 Pointwise Kan extensions

**6.1.1.** Define the left Kan extension of `F : C ⥤ D` along `u : C ⥤ C'` by the weighted colimits
`C'(u −, c') ∗ F`, and the right Kan extension dually. Prove: when these exist they are Kan extensions in
the 2-category of `V`-categories; for `u` `V`-fully faithful the unit is an isomorphism. (Kelly, §4.1,
§4.2, §4.3.)

*Needs:* §5.1.1.

### 6.2 Adjoints of restriction

**6.2.1.** Prove: for a `V`-functor `u : C ⥤ C'` between small `V`-categories and `D` with small weighted
colimits, restriction `u^* : [C', D] ⥤ [C, D]` has a left `V`-adjoint `u_!` given by §6.1.1; with small
weighted limits it has a right `V`-adjoint `u_*`; `u_!` and `u_*` are `V`-fully faithful when `u` is.
(Kelly, §4.4.)

*Needs:* §6.1.1, §5.2.2, §3.2.1.

**6.2.2.** Prove: for a small `V`-category `C`, `[Cᵒᵖ, V]` is the free `V`-cocompletion: for cocomplete `D`,
left Kan extension along the Yoneda embedding is an equivalence of ordinary categories from the
underlying category of `[C, D]` to the category of cocontinuous `V`-functors `[Cᵒᵖ, V] ⥤ D` and `V`-natural
transformations. Every `V`-functor `Cᵒᵖ ⥤ V` is the colimit of representables weighted by
itself. (Kelly, §4.4.)

*Needs:* §6.2.1, §3.3.1.

### Dependencies

Layers 1–5.

## Layer 7: The category of small `V`-categories

### 7.1 Graphs and free categories

**7.1.1.** Define `V`-graphs with a fixed or varying set of objects, the forgetful functor from small
`V`-categories, and its left adjoint, the free `V`-category on a `V`-graph, for `V` with coproducts
preserved by `⊗` in each variable. Prove: the forgetful functor is monadic. (Muro, §2, (2.5), for a fixed
set of objects; the varying case is standard.)

*Needs:* Tau Ceti `EnrichedCat.category`.

**7.1.2.** Prove, for `V` with small coproducts preserved by `⊗` in each variable: `V`-categories with
object set `S` are the monoids in the monoidal category of `S × S`-indexed families of objects of `V`
under matrix multiplication, and the functor from small `V`-categories to sets sending a category to its
objects is a fibration, with cartesian lifts the pullbacks of hom objects. Prove, for `V` cocomplete with
`⊗` cocontinuous in each variable: each fiber, the category of `V`-categories with object set `S`, is
cocomplete, with reflexive coequalizers computed on hom objects, because the free monoid exists and the
monad it defines preserves reflexive coequalizers; reindexing `f^*` along a map of sets `f : S ⟶ S'`
therefore has a left adjoint `f_!` by the adjoint lifting theorem, and the functor to sets is a
bifibration with cocartesian lifts `C ⟶ f_! C`. (Muro, §2 and Prop. 2.6, for `V` closed symmetric
monoidal; Dwyer–Kan, §7 for simplicial sets.)

*Needs:* §7.1.1; Mathlib `Mon`.

### 7.2 Colimits

**7.2.1.** Prove: for `V` cocomplete with `⊗` cocontinuous in each variable, the category of small
`V`-categories is cocomplete (`hasColimits_enrichedCat`); coproducts are disjoint unions; filtered colimits
are computed on objects and on hom objects. (Muro, §2, for `V` closed symmetric monoidal.)

*Proof route.* A colimit is computed in the fiber of §7.1.2 over the colimit of the sets of objects, after
pushing each `V`-category of the diagram forward by the cocartesian lifts of §7.1.2; the fibers are
cocomplete by §7.1.2.

*Needs:* §7.1.1, §7.1.2.

**7.2.2.** Prove, for `V` locally presentable with `⊗` cocontinuous in each variable (equivalently,
locally presentable and biclosed): the category of `V`-graphs with varying sets of objects is locally
presentable; the monad of §7.1.1 on it preserves filtered colimits; and the category of small
`V`-categories is locally presentable (`isLocallyPresentable_enrichedCat`). (Kelly–Lack, Prop. 4.4,
Thm 3.3 and Thm 4.5.)

*Proof route.* The monad is `T = F ⋙ U` for the free functor `F` and the forgetful functor `U` of §7.1.1; `F`
preserves colimits as a left adjoint and `U` preserves filtered colimits by §7.2.1, so `T` preserves filtered
colimits. Choose an uncountable regular `κ` for which `V` is locally κ-presentable, with `𝟙_ V` κ-presentable
and κ-presentable objects closed under `⊗` (Kelly–Lack, Prop. 2.4, whose proof allows `κ` to be taken
uncountable). Then `V`-graphs are locally κ-presentable, generated by the graphs with two objects and one
κ-presentable hom object (Kelly–Lack, Lemmas 4.2, 4.3). The κ-presentable `V`-graphs are those with fewer than
κ objects and κ-presentable hom objects: such a graph is a κ-small colimit of the generators and of a discrete
graph with fewer than κ objects, as in the proof of Kelly–Lack, Lemma 4.3; conversely the functor to sets
sending a graph to its objects preserves κ-presentable objects, since its right adjoint, the graph with all
hom objects terminal, preserves κ-filtered colimits, and a hom object of a κ-small colimit of generators is a
κ-small colimit of κ-presentable objects, so the same holds for its retracts. `T` preserves them: it keeps the
objects, and a free hom object is a countable coproduct, over path lengths, of coproducts of fewer than κ
tensor products of hom objects along paths, with `𝟙_ V` in length zero. So `(κ, ℵ₀)` holds, Part
AccessibleLimits §5.2.2 makes the algebras for `T`, which are the small `V`-categories by §7.1.1,
κ-accessible, and with §7.2.1 they are locally κ-presentable.

*Needs:* §7.1.1, §7.2.1; ModelCategoryTheory, Part AccessibleLimits §5.2.2.

**7.2.3.** Define, for `V` with an initial object preserved by `⊗` in each variable and an object `K` of
`V`, the `V`-category `[1]_K` with objects `0`, `1`, hom objects `𝟙_ V`, `K`, the initial object and
`𝟙_ V`, and the one-object `V`-category `[0]_V` with endomorphism object `𝟙_ V`. Prove, for `V`
cocomplete with `⊗` cocontinuous in each variable: a pushout of a `V`-category `C` along
`[1]_K ⟶ [1]_L` induced by `K ⟶ L` has the objects of `C`, and each of its hom objects is a sequential
colimit of pushouts of maps built from `K ⟶ L` and hom objects of `C` by tensor products. (HTT, §A.3.2,
proof of Prop. A.3.2.4; Muro, §5.)

*Needs:* §7.2.1.

**Checks.**

- For `V` sets §7.2.2 gives that the category of small categories is locally presentable (it is in fact
  locally finitely presentable, which the uncountable `κ` of the route does not reach), and §7.2.3 that
  adjoining a morphism to a category produces words alternating new and old morphisms.
- For `V` abelian groups, `K = 0`, `L = ℤ` and `C` the one-object category on a ring `R` with both objects
  of `[1]_K` sent to its object, the pushout of §7.2.3 is the free product `R ∗ ℤ[x]` of rings, whose
  elements are sums of words `r₀ x r₁ ⋯ x rₙ`, filtered by the number of letters `x`; for `R = ℤ[t]` it is
  `ℤ⟨t, x⟩`, not `ℤ[t, x]`.

### Dependencies

Tau Ceti `EnrichedCat.category`; ModelCategoryTheory, Part AccessibleLimits (§7.2.2).

## Layer 8: Instances

### 8.1 Comparisons with existing notions

**8.1.1.** Prove: for `V` sets, `[C, D]` is the ordinary functor category, the tensor `K ⊙ X` and the
cotensor `K ⋔ X` are the coproduct and the product of copies of `X` indexed by `K`, and the Kan extensions
of §6.1.1 are Kan extensions in Mathlib's sense (`Functor.IsLeftKanExtension`,
`Functor.IsRightKanExtension`); weighted limits are §5.2.3.

*Needs:* §3.2.1, §4.1.1, §6.1.1; Mathlib `enrichedCategoryTypeEquivCategory`,
`Functor.IsLeftKanExtension`, `Functor.IsRightKanExtension`.

**8.1.2.** Prove: for `V` simplicial sets, `SSet` and `SimplicialObject D`, for `D` with the needed limits and
colimits, are tensored and cotensored over simplicial sets, compatibly with Mathlib's `SimplicialCategory`
instances.

*Needs:* §4.2.1; Mathlib `SimplicialCategory/SimplicialObject.lean`.

**8.1.3.** Prove: for `V` modules over a commutative ring `R`, `V`-categories with their underlying
categories are Mathlib's `Linear R` categories, and `V`-functors correspond to ordinary functors
`F` with both `F.Additive` and `F.Linear R`, so their hom maps are `R`-linear maps.
The determinant on the one-object categories with endomorphism rings `M₂(𝔽₂)` and `𝔽₂`
preserves multiplication, the identity and the two scalars, but `det(E₁₁) = det(E₂₂) = 0`
while `det(E₁₁ + E₂₂) = det(I) = 1`. Its hom map therefore fails to be additive.

*Needs:* §1.1.2; Mathlib `Preadditive`, `Linear`, `Functor.Additive`,
`Functor.Linear`, `Functor.mapLinearMap`.

**8.1.4.** For `V` cochain complexes of modules over a commutative ring `R`, a `V`-category structure is by
definition Tau Ceti's `DGCategory R`. Prove: the `V`-category `[C, D]` is isomorphic to Tau Ceti's
differential graded category on `DGFunctor R C D`, and §3.3.1 specializes to `TauCeti.dgYoneda`.

*Needs:* §3.2.1, §3.3.1; Tau Ceti `DGCategory`, the Koszul symmetry `koszulSymmetricCategory` and the
adjunctions `tensorLeftInternalHomComplexAdjunction`, from which the closed structure on cochain complexes
is assembled.

**8.1.5.** Prove: pointed simplicial sets, with the action of simplicial sets by Tau Ceti's
`TauCeti.PointedSSet.simplicialTensor` and its adjoints (`simplicialTensorHomEquiv`,
`homSimplicialCotensorEquiv`), are by §4.2.1 a tensored and cotensored `V`-category for `V` simplicial
sets, with cotensors `simplicialCotensor`. Prove: symmetric spectra, with the action of pointed
simplicial sets by `TauCeti.SymmetricSpectrum.levelSmash` and its right adjoint `mappingSpace`
(`levelSmashMappingSpaceAdjunction`), and with Tau Ceti's cotensors `TauCeti.SymmetricSpectrum.cotensor`,
right adjoint to the levelwise smash `levelSmashRight` (`levelSmashCotensorAdjunction`) and levelwise the
pointed mapping space (`cotensorLevelIso`), are by §4.2.1 a tensored and cotensored `V`-category for `V`
pointed simplicial sets, with hom objects `mappingSpace`; Tau Ceti's two-variable adjunctions
`levelSmashMappingSpaceAdjunction₂` and `levelSmashCotensorAdjunction₂` give the naturality in both
variables.

*Needs:* §4.2.1; Tau Ceti `PointedSSet.simplicialTensor`, `simplicialCotensor`, `simplicialTensorHomEquiv`,
`homSimplicialCotensorEquiv`, `SymmetricSpectrum.levelSmash`, `mappingSpace`,
`levelSmashMappingSpaceAdjunction`, `levelSmashRight`, `cotensor`, `levelSmashCotensorAdjunction`,
`cotensorLevelIso`, `levelSmashMappingSpaceAdjunction₂`, `levelSmashCotensorAdjunction₂`.

### Dependencies

Layers 1–6.

## Downstream consumers

ModelCategoryTheory, Part MonoidalModelCategories uses §1.3.1, §2.2.1, §4.2.1 and §4.2.2; Part
EnrichedHomotopyTheory uses §1.2.2, §3.2.1, §4.2.3, §6.2.1, §7.1.1, §7.1.2 and §7.2.1–§7.2.3; Part
BousfieldLocalization uses §4.2.1, §4.2.2 and §6.2.2.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's `EnrichedCategory`, `EnrichedFunctor`,
`GradedNatTrans`, the Drinfeld center, `TransportEnrichment`, `ForgetEnrichment`, `EnrichedOrdinaryCategory`
with `eHomFunctor`, the opposite `V`-category for braided `V`, the type `EnrichedCat V` of `V`-categories,
the enriched hom of ordinary functors into an enriched ordinary category, conical limits,
`MonoidalClosed.enrichedCategorySelf`, `SimplicialCategory`, `Linear`, monoidal actions, bicategorical
adjunctions and equivalences; Tau Ceti's unit-graded natural transformations for braided `V`,
`tensorEnrichedCategory`, its tensors and cotensors of pointed simplicial sets and of symmetric spectra with
their two-variable adjunctions, its library of differential graded categories, and its category
`EnrichedCat.category` of `V`-categories and `V`-functors.
Mathlib's `EnrichedNatTrans`, its category `EnrichedFunctor.category` and its bicategory structure on
`EnrichedCat V` have the natural transformations of underlying functors as morphisms and 2-cells; the
`V`-natural transformations and their strict 2-category are built here (§1.1.1).

Not in this roadmap: model structures on enriched categories and on enriched diagram categories
(ModelCategoryTheory, Parts MonoidalModelCategories and EnrichedHomotopyTheory); the theory specific to
differential graded and `A∞`-categories (DGAInfinity); density, sketches and locally bounded categories;
enriched bicategories. For `V` sets, the weighted colimit of §5.1.1 is the coend `W ∗_A X` that
ModelCategoryTheory, Part ReedyCategories §2.1.1 defines for ordinary categories; that Part owns the
set-weighted colimits, and this roadmap the enriched ones. GeneralizedCohomology §G2.11 plans, for `V`
simplicial sets only, the local presentability of the category of simplicial categories by free
composition on enriched graphs, and left properness of its model structure by the word filtration of
pushouts of free cells; §7.2.2 and §7.2.3 prove the local presentability and the filtration for every `V`
satisfying their hypotheses, and Part EnrichedHomotopyTheory uses them for its general base. The enriched
diagram foundations of GeneralizedCohomology §G2.11 plan, for a small simplicial category of indices, the
simplicial functor category with its agreement with Mathlib's `enrichedHom` on ordinary indices, the
enriched Yoneda embedding and the enriched Kan-extension adjunctions, which §3.2.1, §3.3.1 and §6.2.1 state
for every `V`.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory/Enriched/Basic.lean`: `EnrichedCategory`, `eId`, `eComp`, `EnrichedFunctor`,
  `EnrichedFunctor.comp`, `EnrichedFunctor.forget`, `GradedNatTrans`, `EnrichedNatTrans`,
  `EnrichedFunctor.category`, `TransportEnrichment`, `ForgetEnrichment`,
  `enrichedCategoryTypeEquivCategory`. `Enriched/Ordinary/Basic.lean`: `EnrichedOrdinaryCategory`,
  `eHomEquiv`, `eHomFunctor`. `Enriched/Opposite.lean`. `Enriched/EnrichedCat.lean`: `EnrichedCat`.
  `Enriched/FunctorCategory.lean`: `enrichedHom`, `functorEnrichedHom`.
  `Enriched/Limits/HasConicalLimits.lean`: `HasConicalLimit`, `HasConicalLimitsOfShape`.
- `CategoryTheory/Monoidal/Center.lean`: `Center`. `CategoryTheory/Bicategory/Strict/Basic.lean`:
  `Bicategory.Strict`. `CategoryTheory/Bicategory/Adjunction/Basic.lean`: `Bicategory.Adjunction`,
  `Bicategory.Equivalence`. `CategoryTheory/Generator/Basic.lean`: `IsSeparator`.
- `CategoryTheory/Monoidal/Closed/`: `MonoidalClosed`, `ihom`, `MonoidalClosed.enrichedCategorySelf`.
  `CategoryTheory/Monoidal/Action/`: `MonoidalLeftAction`. `CategoryTheory/Monoidal/Mon.lean`: `MonObj`,
  `Mon`.
- `CategoryTheory/Limits/Shapes/End.lean`: `end_`, `coend`.
  `CategoryTheory/Limits/Weighted/HasWeightedLimit.lean`: `WeightedCone`, `HasWeightedLimit`.
  `CategoryTheory/Functor/KanExtension/Basic.lean`: `Functor.IsLeftKanExtension`,
  `Functor.IsRightKanExtension`.
- `AlgebraicTopology/SimplicialCategory/Basic.lean`: `SimplicialCategory`. `CategoryTheory/Linear/Basic.lean`:
  `Linear`. `CategoryTheory/Linear/LinearFunctor.lean`: `Functor.Linear`, `Functor.mapLinearMap`.
  `CategoryTheory/Preadditive/Basic.lean`: `Preadditive`.
  `CategoryTheory/Preadditive/AdditiveFunctor.lean`: `Functor.Additive`.
- `CategoryTheory/Presentable/`: `IsLocallyPresentable`.

### From Tau Ceti

- `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`: `CategoryTheory.EnrichedCat.category`, from
  `CategoryTheory.EnrichedCat.bicategory.strict`.
- `TauCeti/CategoryTheory/Enriched/NaturalTransformation.lean`: `TauCeti.UnitGradedNatTrans`,
  `UnitGradedNatTrans.id`, `UnitGradedNatTrans.comp`, `UnitGradedNatTrans.toOrdinary`.
- `TauCeti/CategoryTheory/Enriched/TensorProduct.lean`: `TauCeti.tensorEnrichedCategory`.
- `TauCeti/CategoryTheory/DG/`: `TauCeti.DGCategory`, `TauCeti.DGFunctor` with its `DGCategory` instance
  (`DG/Functor/Category.lean`), `TauCeti.dgYoneda`; used in Layer 8 only.
- `TauCeti/Algebra/Homology/Monoidal/Braiding.lean`: `TauCeti.koszulSymmetricCategory`.
  `TauCeti/Algebra/Homology/InternalHomComplex/Adjunction.lean`:
  `TauCeti.tensorLeftInternalHomComplexAdjunction`. Neither library has a `MonoidalClosed` instance on
  cochain complexes: §8.1.4 assembles it from these adjunctions and forms `[C, D]` with the Koszul symmetry.
  Used in §8.1.4 only.
- `TauCeti/AlgebraicTopology/SimplicialSet/Pointed/Tensor.lean`: `TauCeti.PointedSSet.simplicialTensor`,
  `simplicialCotensor`, `simplicialTensorHomEquiv`, `homSimplicialCotensorEquiv`.
  `TauCeti/AlgebraicTopology/Spectra/MappingSpace.lean`: `TauCeti.SymmetricSpectrum.levelSmash`,
  `mappingSpace`, `levelSmashMappingSpaceAdjunction`. `TauCeti/AlgebraicTopology/Spectra/Cotensor.lean`:
  `TauCeti.SymmetricSpectrum.cotensor`, `levelSmashRight`, `levelSmashCotensorAdjunction`,
  `cotensorLevelIso`. `TauCeti/AlgebraicTopology/Spectra/Tensor.lean`:
  `TauCeti.SymmetricSpectrum.levelSmashMappingSpaceAdjunction₂`, `levelSmashCotensorAdjunction₂`. Used in
  §8.1.5 only.

### From TauCetiRoadmap.ModelCategoryTheory

Part AccessibleLimits §5.2.2 (accessibility of categories of algebras), for §7.2.2.

## References

- **Kelly.** G. M. Kelly, *Basic Concepts of Enriched Category Theory*, Reprints in Theory and Applications
  of Categories 10 (2005), [TAC reprint](http://www.tac.mta.ca/tac/reprints/articles/10/tr10.pdf).
  Introduction, §§1.2–1.11 with (1.7)–(1.9), §§2.1–2.5, §§3.1–3.4 with (3.14), §3.7, §3.8, §3.10, §§4.1–4.4,
  Thm 4.85. Cited by section, equation and theorem number.
- **Hovey.** Mark Hovey, *Model Categories*, Mathematical Surveys and Monographs 63, American Mathematical
  Society, 1999. Defs 4.1.6, 4.1.12, 4.1.13.
- **Kelly–Lack.** G. M. Kelly and Stephen Lack, *V-Cat is locally presentable or locally bounded if V is so*,
  Theory Appl. Categ. 8 (2001), 555–575,
  [journal copy](http://www.tac.mta.ca/tac/volumes/8/n23/8-23abs.html). Prop. 2.4, Thm 3.3, Lemmas 4.2,
  4.3, Prop. 4.4, Thm 4.5.
- **Muro.** Fernando Muro, *Dwyer–Kan homotopy theory of enriched categories*, J. Topol. 8 (2015), 377–413,
  [arXiv:1201.1575](https://arxiv.org/abs/1201.1575). §2 with (2.5) and Prop. 2.6, §5.
- **Dwyer–Kan.** W. G. Dwyer and D. M. Kan, *Simplicial localizations of categories*, J. Pure Appl. Algebra
  17 (1980), 267–284. §7; cited by locator only.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Rem. A.1.4.3, §A.1.4,
  §A.3.2.
