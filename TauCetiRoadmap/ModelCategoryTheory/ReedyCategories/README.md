# Roadmap: Reedy categories and Reedy model structures

**Summary.** This roadmap develops Reedy categories whose objects may have non-identity automorphisms, and
the model structures on diagrams indexed by them.

It builds on Mathlib's strict Reedy structures and on Parts WeakFactorizationSystems and ModelCategories.

- **Reedy categories (Layer 1).** The definition, factorization categories, strictness and dualizability.
- **Weighted colimits and the Leibniz calculus (Layer 2).** Weighted colimits by set-valued weights as
  bifunctors of weight and diagram, functor tensor products, and the two-variable calculus of weak
  factorization systems for them; weighted limits are Mathlib's, and weighted colimits as functors of the
  weight alone are Tau Ceti's.
- **Cell presentations (Layer 3).** Skeleta of the hom bifunctor, boundaries of representables, latching and
  matching objects, and the presentation of every map of diagrams as a composite of cells.
- **The strict case (Layer 4).** The Reedy model structure for a strict Reedy category and any model
  category.
- **Reedy weak factorization systems (Layer 5).** The projective and injective Reedy weak factorization
  systems for an accessible weak factorization system.
- **Reedy model structures (Layer 6).** The projective and injective Reedy model structures for an
  accessible model category, and Reedy Quillen bifunctors.

**Headline theorems.**
- Every map of diagrams indexed by a Reedy category is a transfinite composite of pushouts of Leibniz
  tensors of boundary inclusions with its relative latching maps (§3.3).
- For a strict Reedy category and any model category with the required limits and colimits, the Reedy model
  structure exists (§4.1).
- For a Reedy category and an accessible model category, the projective Reedy model structure exists when
  automorphisms act freely on degree-lowering maps, and the injective one when they act freely on
  degree-raising maps (§6.1).
- For a left Quillen bifunctor between accessible model categories that is the left adjoint of a two-variable
  adjunction, its functor tensor product over a dualizable Reedy category is a left Quillen bifunctor for the
  projective Reedy structure on one side and the injective Reedy structure on the other (§6.2).

## How to read the build

Layer 1 fixes the indexing categories. Layer 2 sets up the calculus in which everything is computed:
weighted colimits, and the Leibniz construction which turns a bifunctor into a bifunctor on arrows. Layer 3
filters the hom bifunctor of a Reedy category by degree; applying weighted colimits to this filtration
presents every diagram, and every map of diagrams, as built from cells indexed by degree, with attaching
data the relative latching maps. Layer 4 treats strict Reedy categories, where no hypothesis on the model
category is needed. Layer 5 defines the two Reedy weak factorization systems in the presence of
automorphisms and proves lifting and factorization from the cell presentation. Layer 6 adds the weak
equivalences.

## Conventions

Locators such as (Riehl, Cor. 8.6, p. 34) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§6.1.3` here and `Part ReedyCategories
§6.1.3` elsewhere, is one target.

- **Reedy category.** A small category `A` with a degree function on objects, valued in a well-ordered type
  with a least element and a successor function, as for Mathlib's `ReedyStructure` (Riehl takes `ω` and notes
  that another ordinal changes nothing), and wide subcategories `A→` of *degree-increasing* and `A←` of
  *degree-decreasing* maps such that: isomorphisms preserve the degree and non-invertible maps of `A→`, of
  `A←`, strictly raise, lower, it; `A→ ∩ A←` is the class of isomorphisms; every map factors as a map of `A←`
  followed by a map of `A→`, uniquely up to isomorphism. (Riehl, Def. 4.1, p. 13.)
  Check: the simplex category with monomorphisms and epimorphisms; a group, as a category with one object,
  with both classes all maps; the category of finite sets `{1, …, n}` and all maps, with injections and
  surjections. In the last, the factorization of a constant map `{1, 2} ⟶ {1, 2}` is unique and the
  factorization of the identity is unique only up to the swap.
- **Strict.** A Reedy category is *strict* when its only isomorphisms are identities; factorizations are
  then unique. This is HTT's Def. A.2.9.1 and the notion formalized by Mathlib's `ReedyStructure W₁ W₂ α`,
  with `W₁ = A←` and `W₂ = A→`.
  Check: the simplex category is strict; a non-trivial group is not; a category equivalent to a strict
  Reedy category with two isomorphic objects is a Reedy category and is not strict.
- **Dualizability.** `(D←)`: for `f` in `A←` and an isomorphism `θ`, `f ≫ θ = f` implies `θ = 𝟙`. `(D→)`: for
  `f` in `A→` and an isomorphism `θ`, `θ ≫ f = f` implies `θ = 𝟙`. A Reedy category is *dualizable* when both
  hold. (Riehl, Def. 8.2, p. 32.) The two are separate predicates, `ActsFreelyOnDecreasing` and
  `ActsFreelyOnIncreasing`. Berger–Moerdijk's "generalized Reedy category" is a Reedy category satisfying
  `(D←)`.
  Check: finite sets satisfy both. The orbit category of a non-trivial finite group `G`, with objects `G/H`,
  degree `|H|` and every map degree-increasing, is a Reedy category satisfying `(D←)` and not `(D→)`: the
  map `G/1 ⟶ G/G` is fixed by precomposition with every automorphism of `G/1`. (Berger–Moerdijk, 1.8 (e);
  Shulman, Ex. 8.24.)
- **Diagrams and variance.** Diagrams are covariant functors `A ⥤ M`. `A^a` is the covariant representable
  `A(a, −)` and `A_a` the contravariant one `A(−, a)`. `G` is the groupoid of isomorphisms of `A` and `G(n)`
  its part in degree `n`.
- **The target.** `M` is a category with small limits and colimits; in Layers 5 and 6 it carries an accessible
  weak factorization system or an accessible model structure, so that the projective and injective structures
  on `M^G` exist (§2.2.1; Part ModelCategories §6.1.2 for model structures). (Riehl, p. 3.)
- **Weighted colimits and limits.** For `W : Aᵒᵖ ⥤ Type` and `X : A ⥤ M`, `W ∗_A X` is the coend of
  `W(a) · X(a')`, with `·` the copower by a set. For a bifunctor `⊗ : K × L ⥤ M`, `W : Aᵒᵖ ⥤ K` and
  `X : A ⥤ L`, the *functor tensor product* `W ⊗_A X` is the coend of `W(a) ⊗ X(a')`; `W ∗_A X` is the case
  of the copower `Set × M ⥤ M`. For `W : A ⥤ Type`, `{W, X}_A` is Mathlib's weighted limit
  `W.weightedLimObjObj X`, the limit of `X` over the category of elements of `W`. (Riehl, Defs 2.6, 2.7,
  Rem. 2.13.)
  Check: `A_a ∗_A X = X(a)`, `{A^a, X}_A = X(a)`; for `W` constant at a point, `W ∗_A X` is the colimit of
  `X` and `{W, X}_A` its limit.

## Layer 1: Reedy categories

### 1.1 The structure

**1.1.1.** Define the structure `ReedyData W₁ W₂ α` on a category, in the shape of Mathlib's
`ReedyStructure` and with the same order instances on `α` (`LinearOrder`, `OrderBot`, `SuccOrder`,
`WellFoundedLT`): a degree function to `α`, the degree conditions of the Conventions for `W₁ = A←` and
`W₂ = A→`, and existence of factorizations with uniqueness up to an isomorphism of the middle object
compatible with both maps. (Riehl, Def. 4.1, p. 13.)

**1.1.2.** Prove: the opposite of a Reedy category is one, with the two classes exchanged; a category
equivalent to a Reedy category is one; finite coproducts of Reedy categories with degrees in the same `α`
are Reedy categories; a finite product of Reedy categories is one, with degree in the lexicographic
product of the degree orders, and with degree the sum when all degrees are in `ℕ`. (Riehl, Rem. 4.3;
Berger–Moerdijk, Rem. 1.3 and p. 6.)

**1.1.3.** Prove: for a map `f`, the category of factorizations of `f` is connected; for each `n` the full
subcategory of factorizations through an object of degree at most `n` is empty or connected; the least `n`
for which it is non-empty is the degree of the middle object of a Reedy factorization, called the degree
of `f`; and every factorization through an object of that degree is a Reedy factorization. (Riehl,
Lemma 4.4, pp. 14–15.)

**1.1.4.** Prove: a Reedy category in which every isomorphism is an identity carries Mathlib's
`ReedyStructure` with the same degree function (`ReedyData.exists_reedyStructure`), in which factorizations
are unique; and every `ReedyStructure` is a `ReedyData` with the same degree function
(`ReedyData.exists_of_reedyStructure`). (Riehl, Def. 4.1.)

*Needs:* §1.1.1; Mathlib `ReedyStructure`.

**1.1.5.** Define the predicates `(D←)` and `(D→)`, `ActsFreelyOnDecreasing` and `ActsFreelyOnIncreasing`.
Prove: `A` satisfies `(D←)` exactly when `Aᵒᵖ` satisfies `(D→)`; a strict Reedy category satisfies both; under
`(D←)` the isomorphism comparing two factorizations of a map is unique. (Riehl, Def. 8.2; Berger–Moerdijk,
Rem. 1.2.)

**1.1.6.** Construct the Reedy structures of the Checks of the Conventions: on the simplex category through
§1.1.4, on a groupoid, on finite sets, on finite sets and injections, and the two structures on the orbit
category of a finite group, with degree the index and all maps degree-decreasing, and with degree the order
and all maps degree-increasing. (Riehl, p. 32; Berger–Moerdijk, 1.8.)

**Checks.**

- In finite sets, with degree the cardinality, the map `{1, 2} ⟶ {1}` has degree 1: it factors through
  `{1}` in exactly one way and through no object of smaller degree, while it factors through `{1, 2}` in
  four ways, each connected to the first by a map of factorizations.
- A groupoid with two objects of the same degree and an isomorphism between them is a Reedy category in
  which the factorization of that isomorphism is not unique.

### Dependencies

Mathlib.

## Layer 2: Weighted colimits and the Leibniz calculus

### 2.1 Weighted colimits and limits

**2.1.1.** Define, for `M` with small colimits, the weighted colimit `W ∗_A X` and, for a bifunctor
`⊗ : K × L ⥤ M`, the functor tensor product `W ⊗_A X` of the Conventions, as bifunctors
`(Aᵒᵖ ⥤ Type) × (A ⥤ M) ⥤ M` and `(Aᵒᵖ ⥤ K) × (A ⥤ L) ⥤ M`. The first is assembled from Tau Ceti's
weighted colimits, read with `C = Aᵒᵖ`: its value at `(W, X)` is the colimit of `X` over the category of
elements of `W` (`Functor.Elements.colimitWithWeight`), and its value on a map of weights and a map of
diagrams is `Functor.Elements.mapWeightedColimit` along the identity functor, whose identity and
composition laws are `mapWeightedColimit_id` and `mapWeightedColimit_comp`. Prove: this bifunctor is the
coend of the Conventions; `W ∗_A X` is cocontinuous in `X`, and `W ⊗_A X` is cocontinuous in each variable
when `⊗` is; `A_a ∗_A X = X(a)`; `W ∗_A −` is left adjoint to the functor sending `m` to the diagram
`a ↦ m^{W(a)}`, and for `W : A ⥤ Type` the weighted limit `{W, −}_A` is right adjoint to the functor
sending `m` to `a ↦ W(a) · m`. The weighted limit, its functoriality in both variables, its value at
representable weights and its turning colimits of weights into limits are Mathlib's
(`Functor.weightedLimObjObj`, `Limits.weightedLim`, `Limits.weightedLimObjCoyonedaObjIso`, and the
instances of `Weighted/PreservesLimit.lean`). (Riehl, Defs 2.6, 2.7, Ex. 2.9, Rems 2.12, 2.13.)

*Needs:* Mathlib `coend`, `Functor.weightedLimObjObj`, `Limits.weightedLim`; Tau Ceti
`Functor.Elements.colimitWithWeight`, `Functor.Elements.mapWeightedColimit`.

**2.1.2.** Prove Fubini for weighted colimits: for `M` with small colimits, small categories `A` and `B`,
weights `W : Bᵒᵖ ⥤ Type` and `V : Aᵒᵖ × B ⥤ Type`, and `X : A ⥤ M`, there is an isomorphism
`(W ∗_B V) ∗_A X ≅ W ∗_B (V ∗_A X)`, natural in `W`, `V` and `X`. Here `W ∗_B V : Aᵒᵖ ⥤ Type` is the
weighted colimit of `V` read as a diagram `B ⥤ (Aᵒᵖ ⥤ Type)`, and `V ∗_A X : B ⥤ M` sends `b` to
`V(−, b) ∗_A X`. For `B` the terminal category and `W` a set `U` it reads `(U × V) ∗_A X ≅ U · (V ∗_A X)`.
The isomorphism extends to the Leibniz products of §2.3.1: `(w ∗̂_B v) ∗̂_A f ≅ w ∗̂_B (v ∗̂_A f)` for maps
`w : W ⟶ W'`, `v : V ⟶ V'` and `f : X ⟶ Y`. (Riehl, proof of Cor. 4.21, p. 19; Prop. 2.4 (i), p. 5, for the
Leibniz form.)

*Needs:* §2.1.1, §2.3.1.

### 2.2 Projective and injective weak factorization systems

**2.2.1.** Prove: for an accessible weak factorization system `(L, R)` on a locally presentable `M` and a
small category `A`, the projective weak factorization system on `A ⥤ M`, with right class the levelwise
`R`-maps, and the injective one, with left class the levelwise `L`-maps, exist and are accessible. If
`(L, R)` is generated by a small set `I`, the projective one is generated by the maps `A^a · i`. (Riehl,
Ex. 3.7, pp. 9–10.)

*Needs:* Part WeakFactorizationSystems §1.1.3, §3.2.1, §3.2.3, §4.2.3, §4.2.4.

### 2.3 The Leibniz construction

**2.3.1.** Define, for a bifunctor `⊗ : K × L ⥤ M` with `M` having pushouts, the Leibniz bifunctor `⊗̂` on
arrow categories (Mathlib's `Functor.PushoutObjObj`), and dually for a bifunctor contravariant in one variable
with pullbacks. Define, with respect to weak factorization systems on `K`, `L`, `M`: a *left Leibniz
bifunctor*, a bifunctor between categories with small colimits that preserves small colimits in each variable
and whose Leibniz tensor sends pairs of left maps to left maps; and a *Leibniz two-variable adjunction*, a
two-variable adjunction whose left adjoint is a left Leibniz bifunctor, with its equivalent forms for the two
Leibniz homs. Dually, define a *right Leibniz bifunctor* `{−, −} : Kᵒᵖ × M ⥤ L`, with `K` having small
colimits and `L`, `M` small limits, sending colimits of `K` and limits of `M` to limits, whose Leibniz
cotensor sends a left map and a right map to a right map. (Riehl, Def. 2.1, Prop. 2.4, Defs 3.8, 3.9,
Lemma 3.10.)

*Needs:* Part WeakFactorizationSystems §1.2.1.

**2.3.2.** Prove: the copower `Set × M ⥤ M` is a Leibniz two-variable adjunction for (injections,
surjections) on sets and any weak factorization system on `M`. (Riehl, Lemma 3.13.)

**2.3.3.** Prove: for an accessible weak factorization system on a locally presentable `M` and a small
category `B`, the functor tensor product `Set^{Bᵒᵖ} × M^B ⥤ M` is Leibniz for the projective weak
factorization system on `Set^{Bᵒᵖ}` and the injective one on `M^B`, and for the injective one on
`Set^{Bᵒᵖ}` and the projective one on `M^B`; the weighted colimit `Set^{Aᵒᵖ × B} × M^A ⥤ M^B` inherits the
corresponding statements. Layers 5 and 6 use the case of the groupoids `G(n)`. (Riehl, Prop. 3.16,
Cor. 3.17.)

*Needs:* §2.2.1, §2.3.1, §2.3.2.

**Checks.**

- For a group `G`, a map of right `G`-sets is a projective left map for (injections, surjections) exactly
  when it is injective and `G` acts freely on the complement of its image. (Shulman, Lemma 8.4.)
- The Leibniz tensor of `∅ ⟶ S` with `i : X ⟶ Y` is the coproduct of copies of `i` indexed by `S`.

### Dependencies

Part WeakFactorizationSystems; Tau Ceti.

## Layer 3: Cell presentations

### 3.1 Skeleta and boundaries

**3.1.1.** Define the `n`-skeleton `sk_n A` of the hom bifunctor `A(−, −) : Aᵒᵖ × A ⥤ Type`: the maps of
degree at most `n`, and `sk_{<n} A`, the maps of degree less than `n`, which is the union of the `sk_m A`
for `m < n`. For an object `a` of degree `n`, define the boundaries `∂A^a = sk_{<n} A(a, −)` and
`∂A_a = sk_{<n} A(−, a)`. Prove: the complement of `∂A^a` in `A^a` is the set of maps of `A→` with source `a`,
and the complement of `∂A_a` in `A_a` the set of maps of `A←` with target `a`. (Riehl, Defs 4.6, 4.9,
Lemma 4.11.)

*Needs:* §1.1.3.

**3.1.2.** Prove: the boundary inclusions are functorial in isomorphisms of `a`, and assemble into maps
`∂A^n ⟶ A^n` in `Set^{G(n)ᵒᵖ × A}` and `∂A_n ⟶ A_n` in `Set^{Aᵒᵖ × G(n)}`. (Riehl, Rems 4.10, 4.19,
Notation 6.1.)

**3.1.3.** Prove: for an object `a` of degree `n`, the category of maps of `A→` into `a` from objects of
degree less than `n` is final in the category of all maps into `a` from objects of degree less than `n`,
and dually for `A←`. Hence `∂A_a ∗_A X` is the colimit of `X` over the non-invertible maps of `A→` into `a`,
and `{∂A^a, X}_A` the limit over the non-invertible maps of `A←` out of `a`. In `Suggested.lean` these
indexing categories are the full subcategories `latchingIndex` of `Over a` and `matchingIndex` of
`Under a`. (Berger–Moerdijk, Lemma 6.2, Lemmas 4.4, 4.7.)

*Needs:* §1.1.3, §3.1.1.

**3.1.4.** Prove: the square with corners the Leibniz product over `G(n)` of `∂A^n ⟶ A^n` and `∂A_n ⟶ A_n`,
the product `A^n ×_{G(n)} A_n`, `sk_{<n} A` and `sk_n A`, with the last map composition, is a pushout and a
pullback in `Set^{Aᵒᵖ × A}`. (Riehl, Prop. 4.13, p. 16.)

*Proof route.* The square is a pullback by §3.1.1, and the map from `A^n ×_{G(n)} A_n` to `sk_n A` is
injective on the complement of the Leibniz product: two factorizations of a map of degree `n` through
objects of degree `n` are Reedy factorizations and differ by an isomorphism, by §1.1.3. The Leibniz product
is a subobject of `A^n ×_{G(n)} A_n`, since orbits of a `G(n)`-stable subset inject.

*Needs:* §1.1.3, §3.1.1, §3.1.2.

**3.1.5.** Prove: `A(−, −)` is the colimit of its skeleta, so `∅ ⟶ A(−, −)` is the transfinite composite,
indexed by the degrees `n`, of the inclusions `sk_{<n} A ⟶ sk_n A`, each a pushout of the Leibniz product of
§3.1.4, naturally in functors that preserve the degree and the two classes. (Riehl, Thm 4.15, Rem. 4.16.)

*Needs:* §3.1.4.

### 3.2 Latching and matching objects

**3.2.1.** Define, for `X : A ⥤ M` and an object `a`: the latching object `L_a X = ∂A_a ∗_A X`, the matching
object `M_a X = {∂A^a, X}_A`, the latching map `L_a X ⟶ X(a)` and the matching map `X(a) ⟶ M_a X`; for a map
`f : X ⟶ Y`, the relative latching map from the pushout of `X(a)` and `L_a Y` over `L_a X` to `Y(a)`, the
Leibniz weighted colimit of the boundary inclusion with `f`, and the relative matching map dually. (Riehl,
Defs 4.17, 4.18.) `Suggested.lean` writes the latching and matching maps in the colimit and limit forms of
§3.1.3, as `latchingMap` and `matchingMap`.

*Needs:* §2.1.1, §2.3.1, §3.1.1.

**3.2.2.** Prove: latching and matching objects, and relative latching and matching maps, are functors to
`M^{G(n)}` and to its arrow category; the composite `L_a X ⟶ X(a) ⟶ M_a X` is natural, and is induced by
composition `∂A_n ∗ ∂A^n ⟶ A`. For `A` the opposite of the simplex category, the matching map at `[n + 1]`
of a simplicial object is Tau Ceti's `SimplicialObject.matchingMap n`, up to the isomorphism of matching
objects given by `SimplicialObject.isLimitMatchingCone`. (Riehl, Def. 6.2, Rem. 6.3, Lemma 6.5; Riehl,
Ex. 6.13 for the simplex category.)

*Needs:* §3.1.2, §3.1.3, §3.2.1; Tau Ceti `SimplicialObject.matchingMap`,
`SimplicialObject.isLimitMatchingCone`.

**Checks.**

- For the simplex category and a cosimplicial object `X`, `L_{[1]} X` is `X([0]) ⊔ X([0])` and `M_{[1]} X`
  is `X([0])`; for a simplicial object, viewed as a diagram on the opposite, the latching object in degree
  1 is `X_0` and the matching object `X_0 × X_0`.
- For a group `G` every latching object is initial and every matching object terminal.

### 3.3 The cell presentation of a map

**3.3.1.** Prove: for `f : X ⟶ Y` in `A ⥤ M`, with `sk_n X = sk_n A ∗_A X` and `sk_{<n} X = sk_{<n} A ∗_A X`,
the map `f` is the transfinite composite, indexed by the degrees `n`, of the maps from the pushout of `X` and
`sk_{<n} Y` over `sk_{<n} X` to the pushout of `X` and `sk_n Y` over `sk_n X`, and the `n`-th of these is a
pushout of the Leibniz tensor over `G(n)` of `∂A^n ⟶ A^n` with the relative latching map of `f` in degree `n`.
Dually `f` is the limit of a tower whose layers are pullbacks of Leibniz cotensors of `∂A_n ⟶ A_n` with the
relative matching maps. (Riehl, Notation 4.20, Cor. 4.21, Rem. 4.24.)

*Needs:* §2.1.2, §3.1.5, §3.2.1; Tau Ceti `Functor.Elements.isColimitMapCoconeColimitWithWeight`.

**3.3.2.** Prove the inductive extension: a diagram on the objects of degree at most `n` extending a given
diagram `X` on the objects of degree less than `n` is the same as an object `X_n` of `M^{G(n)}` with a
factorization `L_n X ⟶ X_n ⟶ M_n X` of the natural map; and the same for morphisms. (Berger–Moerdijk, §5,
proof of Thm 1.6; HTT, Cor. A.2.9.15 for strict Reedy categories.)

*Needs:* §3.1.3, §3.2.2.

**3.3.3.** Prove: at an object `x`, the cell of §3.3.1 in degree `n` is an identity when the degree of `x` is
less than `n`, and is the coproduct of an identity with the relative latching map of `f` at `x`, hence a
pushout of it, when it equals `n`; under `(D→)`, when the degree of `x` exceeds `n`, it is a pushout of a
coproduct of relative latching maps of `f` indexed by orbit representatives of maps of `A→` into `x` from
objects of degree `n`. (Riehl, Rem. 8.1, (8.4), p. 33.)

*Needs:* §3.3.1, §1.1.5.

**Checks.**

- For the simplex category, `x = [1]` and `n = 1`, the maps `[1] ⟶ [1]` of degree 0 are the two constant
  maps, so the cell at `[1]` is the coproduct of the identity of `Y([1]) ⊔ Y([1])` with the relative
  latching map of `f` at `[1]`. For `f` the identity of a cosimplicial set `Y` with `Y([1])` finite and
  non-empty, the source of the cell has three times as many elements as that of the relative latching map,
  so the two are not isomorphic arrows.

### Dependencies

Layers 1, 2; Tau Ceti.

## Layer 4: The strict case

### 4.1 The Reedy model structure

**4.1.1.** Define, for a strict Reedy category `A`, a category `M` with small limits and colimits and a weak
factorization system `(L, R)` on `M`, the *Reedy pair* `(L[A], R[A])` on `A ⥤ M`: the maps whose relative
latching maps are in `L`, and the maps whose relative matching maps are in `R`. For a model category `M`,
define the Reedy cofibrations (relative latching maps are cofibrations), Reedy fibrations (relative
matching maps are fibrations) and levelwise weak equivalences of `A ⥤ M`; in `Suggested.lean`,
`reedyCofibrations` and `reedyFibrations`. (Riehl, Def. 5.1; HTT, Prop. A.2.9.19.)

**4.1.2.** Prove: a Reedy cofibration is a levelwise weak equivalence exactly when its relative latching
maps are trivial cofibrations, and dually. (Riehl, Prop. 5.4, Lemma 5.7; HTT, Prop. A.2.9.19 (WC), (WF).)

*Needs:* §3.3.1, §3.3.3.

**4.1.3.** Prove: for any weak factorization system on `M` the Reedy pair of §4.1.1 is a weak factorization
system on `A ⥤ M`; for a model category `M` the Reedy cofibrations, Reedy fibrations and levelwise weak
equivalences form a model structure on `A ⥤ M` (`exists_reedy_modelCategory`). (Riehl, Lemmas 5.2, 5.3,
Thm 5.8, p. 22; HTT, Prop. A.2.9.19; Hovey, Thm 5.2.5.)

*Proof route.* Lifting from §3.3.1 by transposing each cell; factorization by induction on the degree
through §3.3.2.

*Needs:* §2.3.2, §3.3.1, §3.3.2, §4.1.2; Mathlib `ModelCategory.mk'`.

**4.1.4.** Prove: if every map of `A` is degree-increasing the Reedy structure is the projective one, and if
every map is degree-decreasing it is the injective one; in general Reedy cofibrations are levelwise
cofibrations and Reedy fibrations levelwise fibrations. (HTT, Ex. A.2.9.22, Rem. A.2.9.23; Riehl,
Prop. 6.14 for trivial `G`.)

*Needs:* §4.1.3.

**4.1.5.** Prove: restriction of diagrams to the objects of degree at most `n` is left and right Quillen for
the Reedy structures, so its left adjoint is left Quillen and its right adjoint right Quillen; the
`n`-skeleton `sk_n X = sk_n A ∗_A X` is the composite of restriction with its left adjoint; for a Reedy
cofibrant `X` the maps `sk_m X ⟶ sk_n X ⟶ X` are Reedy cofibrations between Reedy cofibrant objects.
(Berger–Moerdijk, Lemma 6.4, Prop. 6.5.)

*Needs:* §3.1.5, §3.3.1, §4.1.3; Part ModelCategories §2.1.1; Tau Ceti
`Functor.LeftExtension.weightedPresheafIso`.

### 4.2 Bifunctors, colimits and realization

**4.2.1.** Prove: let `A` be a strict Reedy category, `K`, `L`, `M` categories with small limits and
colimits, and `⊗ : K × L ⥤ M` a left Leibniz bifunctor (§2.3.1) for weak factorization systems on `K`, `L`
and `M`. Then the functor tensor product `K^{Aᵒᵖ} × L^A ⥤ M` is a left Leibniz bifunctor for the Reedy
pairs of §4.1.1 on `K^{Aᵒᵖ}` and `L^A` and the given weak factorization system on `M`. In particular:
(i) for any weak factorization system on `M`, the weighted colimit `Set^{Aᵒᵖ} × M^A ⥤ M`, the case of the
copower `Set × M ⥤ M` with (injections, surjections) on sets (§2.3.2), is a left Leibniz bifunctor, and the
weighted limit `(Set^A)ᵒᵖ × M^A ⥤ M` is dually a right Leibniz bifunctor, for the Reedy pairs; (ii) for a
left Quillen bifunctor `K × L ⥤ M` (Part ModelCategories §2.4.1) between model categories with small
limits and colimits that preserves small colimits in each variable, the functor tensor product is a left
Quillen bifunctor for the Reedy structures. (Riehl, Def. 3.9, Ex. 3.12, Thm 5.9, Cor. 5.10; HTT,
Def. A.3.1.1, Prop. A.2.9.26.)

*Proof route.* Riehl's: by §3.3.1 both arguments are cell complexes of Leibniz tensors of boundary
inclusions with relative latching maps, and the Leibniz functor tensor product of two boundary inclusions
is a monomorphism, to which §2.3.2 applies. For (ii), a left Quillen bifunctor that preserves colimits in
each variable is a left Leibniz bifunctor for the two weak factorization systems of each model category,
and §4.1.2 identifies the Reedy pair for (trivial cofibrations, fibrations) with the Reedy trivial
cofibrations; preservation of initial objects follows from cocontinuity, §2.1.1.

*Needs:* §2.1.1, §2.3.1, §2.3.2, §3.3.1, §4.1.2, §4.1.3; Part ModelCategories §2.4.1.

**4.2.2.** Prove, for a strict Reedy category `A` and a model category `M` with small limits and colimits: the
weighted colimit by a Reedy cofibrant weight is left Quillen for the Reedy structure, and the weighted limit
by one is right Quillen (a weight is Reedy cofibrant when it is a left object of the Reedy pair of §4.1.1 for
(injections, surjections)). The constant weight on `Aᵒᵖ` is Reedy cofibrant exactly when for each object `a`
the category of non-identity degree-decreasing maps out of `a` is empty or connected; then `colim : (A ⥤ M) ⥤
M` is left Quillen for the Reedy structure, and Reedy cofibrant diagrams compute homotopy colimits. Dually for
`lim` and the degree-increasing maps into `a`. (Riehl, Cors 5.10, 5.11, Ex. 5.13.)

*Proof route.* For the first sentence, §4.2.1 (i) applied to `∅ ⟶ W` and to the two weak factorization
systems of `M`, with §4.1.2 for the trivial cofibrations.

*Needs:* §4.1.2, §4.2.1; Part ModelCategories §2.1.1, §3.1.4.

**4.2.3.** Prove: for `A` the opposite of the simplex category and `M` a presheaf category with an accessible
model structure whose cofibrations are the monomorphisms, the Reedy and injective structures on simplicial
objects of `M` coincide. (HTT, Ex. A.2.9.21 for `M` simplicial sets; Riehl, Ex. 6.13 for `M` sets.)

*Proof route.* Latching objects in a presheaf category are computed objectwise, so a map `f` of simplicial
objects of `M` is a Reedy cofibration exactly when, at each object `c` of the site, the map of simplicial
sets `f(c)` is a Reedy left map for (injections, surjections), that is a monomorphism (Riehl, Ex. 6.13).
So the Reedy cofibrations are the levelwise monomorphisms, which are the injective cofibrations; the weak
equivalences of both structures are levelwise.

*Needs:* §4.1.1, §4.1.3; Part ModelCategories §6.1.2.

**Checks.**

- For the category with objects `0, 1, 2`, maps `0 ⟶ 1` and `0 ⟶ 2`, degrees `1, 0, 2`: Reedy cofibrant
  diagrams are the spans of cofibrant objects whose leg `X(0) ⟶ X(2)` is a cofibration, and `colim` is left
  Quillen. With degrees `0, 1, 2` the structure is the projective one of Part ModelCategories §3.2.1.
- For cosimplicial objects in any model category `colim` is left Quillen for the Reedy structure: the
  surjections out of `[n]` form a connected category for `n ≥ 1` and an empty one for `n = 0`. For
  simplicial objects the constant weight is not Reedy cofibrant: in the opposite of the simplex category
  the degree-decreasing maps out of `[1]` are the two cofaces `[0] ⟶ [1]`, which form a disconnected
  category. Whether `colim` is left Quillen then depends on `M`. For `M` the sets with cofibrations the
  injections, fibrations the surjections and all maps weak equivalences, it is not: `colim` sends the
  Reedy cofibration `∂Δ[1] ⟶ Δ[1]` to the map from two points to one. For `M` the terminal category it is.

### Dependencies

Layers 1–3; Part ModelCategories; Tau Ceti.

## Layer 5: Reedy weak factorization systems

### 5.1 Definition, lifting and factorization

**5.1.1.** Define, for an accessible weak factorization system `(L, R)` on `M` and a Reedy category `A`: the
*projective Reedy* pair, whose right maps are those whose relative matching maps are in `R` and whose left
maps are those whose relative latching maps, as maps of `M^{G(n)}`, are projective left maps for every `n`;
and the *injective Reedy* pair, whose left maps have relative latching maps in `L` and whose right maps
have relative matching maps that are injective right maps of `M^{G(n)}`. (Riehl, Def. 6.7, pp. 25–26.)

*Needs:* §2.2.1, §3.2.2.

**5.1.2.** Prove: for any weak factorization systems on the categories `M^{G(n)}`, the maps whose relative
latching maps are left maps lift against the maps whose relative matching maps are right maps. (Riehl,
Lemma 6.8.)

*Needs:* §2.3.3, §3.3.1.

**5.1.3.** Prove: every map of `A ⥤ M` factors as a projective Reedy left map followed by a projective Reedy
right map, and as an injective Reedy left map followed by an injective Reedy right map; so both pairs are
weak factorization systems. (Riehl, Lemma 6.9.)

*Needs:* §3.3.2, §5.1.2.

**5.1.4.** Prove: if `(L, R)` is generated by a small set `J`, the projective Reedy weak factorization system
is generated by the Leibniz tensors of the boundary inclusions `∂A^a ⟶ A^a` with the maps of `J`. (Riehl,
Lemma 6.10.)

*Needs:* §5.1.3; Part WeakFactorizationSystems §1.1.2.

### 5.2 Levelwise properties

**5.2.1.** Prove: for a projective Reedy left map `f`, each component, each latching map and each relative
latching map of `f` is in `L`; for an injective Reedy right map the dual statement with `R`. (Riehl,
Prop. 6.14.)

*Needs:* §3.3.3, §2.3.3.

**5.2.2.** Prove: under `(D→)`, the components and latching maps of an injective Reedy left map are in `L`;
under `(D←)`, the components and matching maps of a projective Reedy right map are in `R`. (Riehl,
Prop. 8.3.)

*Needs:* §3.3.3, §1.1.5.

**5.2.3.** Prove: for a Leibniz two-variable adjunction `⊗ : K × L ⥤ M` (§2.3.1) for accessible weak
factorization systems on locally presentable `K`, `L`, `M`, and a Reedy category `A`, the functor tensor
product `K^{Aᵒᵖ} × L^A ⥤ M` is a Leibniz two-variable adjunction for the projective Reedy weak factorization
system on `K^{Aᵒᵖ}` and the injective Reedy one on `L^A`, and for the injective Reedy one on `K^{Aᵒᵖ}` and
the projective Reedy one on `L^A`. In particular the weighted colimit, the case of the copower with
(injections, surjections) on sets (§2.3.2), is Leibniz for these two pairings, and the weighted limit for
the pairings (projective Reedy, projective Reedy) and (injective Reedy, injective Reedy) on weights and
diagrams. (Riehl, Thms 7.1, 7.3.)

*Needs:* §2.3.1, §2.3.2, §2.3.3, §3.3.1, §5.1.3.

**Checks.**

- For `A` a group `G` the projective Reedy weak factorization system on `M^G` is the projective one and the
  injective Reedy one the injective one.
- For `A` strict both pairs coincide with the Reedy pair of Layer 4.

### Dependencies

Layers 1–3; Part WeakFactorizationSystems.

## Layer 6: Reedy model structures

### 6.1 The model structures

**6.1.1.** Define, for an accessible model category `M` and a Reedy category `A`: projective Reedy
cofibrations and trivial cofibrations as the left maps of §5.1.1 for (cofibrations, trivial fibrations)
and (trivial cofibrations, fibrations), and projective Reedy trivial fibrations and fibrations as the
right maps for the same pairs; likewise the injective Reedy ones; weak equivalences are levelwise. In
`Suggested.lean` the projective Reedy fibrations are `reedyFibrations` and the injective Reedy
cofibrations `reedyCofibrations`, the other classes being determined by these and the weak equivalences.
(Riehl, Def. 6.7, Cor. 8.6.)

*Needs:* §5.1.1; Part ModelCategories §4.1.1.

**6.1.2.** Prove: under `(D←)`, a projective Reedy cofibration is a levelwise weak equivalence exactly when
it is a projective Reedy trivial cofibration, and a projective Reedy fibration is one exactly when it is a
projective Reedy trivial fibration. Under `(D→)` the same for the injective Reedy classes. (Riehl,
Prop. 8.5; Berger–Moerdijk, Lemmas 5.2–5.5, Prop. 5.6 for the projective case.)

*Proof route.* Riehl's proof of Prop. 8.5 assumes both halves: it reduces the projective cofibration
statement to injective Reedy cofibrations, whose latching maps are cofibrations by §5.2.2 under `(D→)`.
Under `(D←)` argue as follows. A projective Reedy trivial cofibration is a projective Reedy cofibration, and
is a levelwise weak equivalence by §5.2.1 for (trivial cofibrations, fibrations). Conversely, let `f` be a
projective Reedy cofibration and a levelwise weak equivalence. By induction on the degree of `a`, the latching
map `L_a f` is a trivial cofibration: by the proof of §5.2.1 it is a composite of pushouts of the Leibniz
weighted colimits of the inclusions `(∂A^k)(a) ⟶ A^k(a)` with the relative latching maps of `f` in degrees `k`
below that of `a`, and these are trivial cofibrations by §2.3.3 for (trivial cofibrations, fibrations) and
the induction hypothesis. The relative latching map at `a` is then a weak equivalence, by pushout and
two-out-of-three, hence a projective trivial cofibration of `M^{G(n)}` (Part ModelCategories §6.1.2). This
uses no freeness (Berger–Moerdijk, Lemma 5.3). A projective Reedy trivial fibration is a levelwise weak
equivalence by §5.2.2 under `(D←)`. Conversely, factor a projective Reedy fibration `g` that is a levelwise
weak equivalence, by §5.1.3, as a projective Reedy cofibration `i` followed by a projective Reedy trivial
fibration; then `i` is a levelwise weak equivalence, so a projective Reedy trivial cofibration, and `g` is a
retract of the second factor. Under `(D→)` the injective half exchanges the roles: the cofibration
statement is Riehl's argument, with §5.2.2 for the components and latching maps of injective Reedy
cofibrations and §3.3.3 for the induction; an injective Reedy trivial fibration is a levelwise weak
equivalence by §5.2.1, and the factorization argument above gives the converse.

*Needs:* §2.3.3, §3.3.1, §3.3.3, §5.1.3, §5.2.1, §5.2.2; Part ModelCategories §6.1.2.

**6.1.3.** Prove: for an accessible model category `M` and a Reedy category `A` satisfying `(D←)`, the
projective Reedy model structure on `A ⥤ M` exists (`exists_projectiveReedy_modelCategory`); for `A`
satisfying `(D→)`, the injective Reedy model structure exists (`exists_injectiveReedy_modelCategory`).
(Riehl, Cor. 8.6, p. 34; Berger–Moerdijk, Thm 1.6; Shulman, Rem. 8.10.)

*Needs:* §5.1.3, §6.1.2; Mathlib `ModelCategory.mk'`.

**6.1.4.** Prove: if every map of `A` is degree-increasing the projective Reedy structure is the projective
structure, and `colim` is left Quillen for it; the identity is left Quillen from the projective structure
to the projective Reedy one and from the latter to the injective structure; restriction to the objects of
degree at most `n` is left and right Quillen. (Berger–Moerdijk, Cor. 1.7, Lemma 6.4.)

*Needs:* §6.1.3, §5.2.1, §5.2.2; Part ModelCategories §2.1.1, §6.1.2.

### 6.2 Quillen bifunctors

**6.2.1.** Prove: for a dualizable Reedy category `A` and an accessible model category `M`, the weighted
colimit by a weight that is a projective Reedy left object of `Set^{Aᵒᵖ}` for (injections, surjections) is
left Quillen for the injective Reedy structure on `A ⥤ M`, and by an injective Reedy left object for the
projective Reedy structure; dually for weighted limits. (Riehl, Thm 9.1.)

*Needs:* §5.2.3, §6.1.3; Part ModelCategories §2.1.1.

**6.2.2.** Prove: for a left Quillen bifunctor `V × M ⥤ N` between accessible model categories that is the
left adjoint of a two-variable adjunction, and a dualizable Reedy category `A`, the functor tensor product
`V^{Aᵒᵖ} × M^A ⥤ N` is a left Quillen bifunctor for the projective Reedy structure on one side and the
injective Reedy structure on the other. (Riehl, Lemma 3.10, Ex. 3.12, Thms 7.1, 9.2.)

*Needs:* §2.1.1, §5.2.3, §6.1.2, §6.1.3; Part ModelCategories §2.4.1.

**6.2.3.** Prove: for a dualizable Reedy category `A` whose constant weight is an injective Reedy left object,
the colimit cocone of a projective Reedy cofibrant diagram in an accessible model category exhibits a homotopy
colimit. For a dualizable Reedy category `A`, a bifunctor `V × M ⥤ N` as in §6.2.2 and a weight `W` in
`V^{Aᵒᵖ}` that is projective, respectively injective, Reedy cofibrant, the functor tensor product `W ⊗_A −`
sends levelwise weak equivalences between injective, respectively projective, Reedy cofibrant diagrams to weak
equivalences. (Riehl, Thm 9.1 (ii), Cor. 9.3 (i), (ii), Ex. 9.4.)

*Proof route.* The first statement is §6.2.1 for the constant weight with Part ModelCategories §3.1.4. For
the second, §6.2.2 and Part ModelCategories §2.4.1 make `W ⊗_A −` preserve cofibrations and trivial
cofibrations, and K. Brown's lemma concludes.

*Needs:* §6.2.1, §6.2.2; Part ModelCategories §1.1.1, §2.4.1, §3.1.4.

**Checks.**

- For the orbit category of a non-trivial finite group with degree the order and all maps degree-increasing,
  `(D←)` holds and §6.1.3 gives the projective structure on diagrams; `(D→)` fails, and the injective Reedy
  structure of §6.1.3 is not asserted.
- For a group `G`, regarded as a dualizable Reedy category, the constant weight is an injective Reedy left
  object and is a projective Reedy left object only when `G` is trivial; §6.2.1 then says that the orbit
  functor is left Quillen for the projective structure on `M^G`.

### Dependencies

Layers 1–5; Part ModelCategories.

## Downstream consumers

Part KanQuillen uses §3.2.1, §4.1.3, §4.1.5 and §4.2.3 for diagonals of bisimplicial sets. Part
MonoidalModelCategories uses §4.1.3, §4.1.4, §4.2.1, §4.2.3, §5.2.2, §6.1.3, §6.1.4 and §6.2.3 for the
realization of simplicial objects and homotopy colimits by Reedy cofibrant weights. Part BousfieldLocalization
uses §4.1.3 and §4.2.1 for cosimplicial resolutions and the functors they induce on simplicial presheaves.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's `HomotopicalAlgebra.ReedyStructure` with its degree
calculus and `SimplexCategory.reedyStructure`; Mathlib's ends and coends; Mathlib's weighted limits by
set-valued weights; pointwise Kan extensions; Tau Ceti's matching maps of simplicial objects; Tau Ceti's
colimits weighted by set-valued weights as functors of the weight, with their maps along a map of weights
and a map of diagrams, their cocontinuity in the weight, and a pointwise left Kan extension along a
functor `u : A ⥤ B` as the weighted colimit by `B(u −, −)`.

GeneralizedCohomology §G2.11 plans, for Mathlib's `ReedyStructure` and diagrams in the Bergner model
structure and its projective diagram models, the Reedy model structures and the latching and matching
objects; these are instances of §4.1.3 and §3.2.1.

Terminology and notation are those of Riehl's *Inductive presentations of generalized Reedy categories*,
and so is the presentation of diagrams and their maps through the cell decomposition of the hom bifunctor
(Layer 3). Two steps that Riehl delegates are made targets with Berger–Moerdijk as their source: §3.1.3 and
§3.3.2.

Not in this roadmap: Eilenberg–Zilber and elegant Reedy categories; enriched Reedy categories;
`V`-model categories (Part MonoidalModelCategories), and with them the identification of weighted colimits
by Reedy cofibrant weights levelwise weakly equivalent to the unit with homotopy colimits, which is Part
MonoidalModelCategories §5.2.4; and the realization of simplicial objects in a simplicial model category
(Part MonoidalModelCategories §5.2.1–§5.2.3).

## Exact supplier contracts

### From Mathlib

- `AlgebraicTopology/Reedy/Basic.lean`: `HomotopicalAlgebra.ReedyStructure`, `ReedyStructure.op`, `degHom`,
  `mapFactorizationData`. `AlgebraicTopology/Reedy/SimplexCategory.lean`: `SimplexCategory.reedyStructure`.
- `CategoryTheory/Limits/Shapes/End.lean`: `Limits.end_`, `Limits.coend`, `HasEnd`, `HasCoend`.
- `CategoryTheory/Limits/Weighted/HasWeightedLimit.lean`: `Limits.HasWeightedLimit`, `Limits.WeightedCone`,
  `Functor.weightedLimObjObj`, `Functor.weightedLimObj`, `Limits.weightedLim`,
  `Limits.weightedLimObjCoyonedaObjIso`. `CategoryTheory/Limits/Weighted/PreservesLimit.lean`: the instances
  by which `Functor.weightedLimFlipObj` and `Limits.weightedLim` send colimits of weights to limits.
- `CategoryTheory/Functor/KanExtension/`: `Functor.lan`, `Functor.ran`, pointwise Kan extensions.
- `CategoryTheory/Limits/Shapes/Pullback/PullbackObjObj.lean`: `Functor.PushoutObjObj`,
  `Functor.PullbackObjObj`. `CategoryTheory/Core.lean`: `Core`, the groupoid of isomorphisms.
- `HomotopicalAlgebra.ModelCategory`, `ModelCategory.mk'`, `MorphismProperty.IsWeakFactorizationSystem`.

### From Tau Ceti

- `TauCeti/AlgebraicTopology/SimplicialObject/Matching.lean`: `CategoryTheory.SimplicialObject.matchingMap`,
  `matchingCone`, `isLimitMatchingCone`, `matchingObjectZeroIso`, the matching map of a simplicial object
  through its coskeleton; §3.2.2 identifies it with the matching map of §3.2.1 for the opposite of the
  simplex category.
- `TauCeti/CategoryTheory/Elements/WeightedColimit/Basic.lean`:
  `CategoryTheory.Functor.Elements.colimitWithWeight`, for `P : Cᵒᵖ ⥤ M` the colimit of `P` over the
  opposite of the category of elements of a weight `C ⥤ Type w`, as a functor of the weight, and
  `isColimitMapCoconeColimitWithWeight`, that it sends pointwise colimits of weights to colimits. With
  `C = Aᵒᵖ` the first is `W ↦ W ∗_A X` for a fixed diagram `X : A ⥤ M` (§2.1.1), and the second is its
  cocontinuity in the weight (Riehl, Def. 2.6 (ii)), used in §3.3.1.
- `TauCeti/CategoryTheory/Elements/WeightedColimit/BaseChange.lean`:
  `CategoryTheory.Functor.Elements.mapWeightedColimit`, the map of weighted colimits induced by a map of
  weights and a map of presheaves along a base functor, with `mapWeightedColimit_id` and
  `mapWeightedColimit_comp`; along the identity functor these are the maps and the functor laws of the
  bifunctor of §2.1.1.
- `TauCeti/CategoryTheory/Elements/WeightedPresheaf.lean`:
  `CategoryTheory.Functor.LeftExtension.weightedPresheafIso`, a pointwise left Kan extension of
  `P : Cᵒᵖ ⥤ M` along `F.op`, for `F : C ⥤ D`, is, naturally in the object `X` of `D`, the colimit of `P`
  weighted by `D(X, F −)`. With `C = Aᵒᵖ`, `D = Bᵒᵖ` and `F = u.op` this is a pointwise left Kan extension
  along `u : A ⥤ B` as the weighted colimit by `B(u −, −)` (Riehl, Ex. 2.11).

### From TauCetiRoadmap.ModelCategoryTheory, Part WeakFactorizationSystems

§1.1.2 (lifting classes along adjunctions), §1.1.3 (weak factorization systems on products of categories),
§1.2.1 (two-variable calculus), §3.2.1 (accessible weak factorization systems), §3.2.3 (accessible weak
factorization systems on products of categories), §4.2.3 (lifting theorem), §4.2.4 (generators of
right-lifted systems).

### From TauCetiRoadmap.ModelCategoryTheory, Part ModelCategories

§1.1.1 (K. Brown's lemma), §2.1.1 (Quillen functors), §2.4.1 (left Quillen bifunctors), §3.1.4 (homotopy
colimits computed by a model structure on diagrams), §3.2.1 (the projective structure on spans, in a Check),
§4.1.1 (accessible model categories), §6.1.2 (projective and injective structures).

## References

- **Riehl.** Emily Riehl, *Inductive presentations of generalized Reedy categories*, preprint, 15 February
  2017, [author's page](https://emilyriehl.github.io/files/generalized-reedy.pdf). Statement numbers and pages
  are those of this version. Def. 2.1, Prop. 2.4, Defs 2.6, 2.7, Exs 2.9, 2.11, Rems 2.12, 2.13; Exs 3.7,
  3.12, Defs 3.8, 3.9, Lemmas 3.10, 3.13, Prop. 3.16, Cor. 3.17; Def. 4.1, Rem. 4.3, Lemma 4.4, Defs 4.6, 4.9,
  Rem. 4.10, Lemma 4.11, Prop. 4.13, Thm 4.15, Rem. 4.16, Defs 4.17, 4.18, Notation 4.20, Cor. 4.21, Rem.
  4.24; Def. 5.1, Lemmas 5.2, 5.3, Prop. 5.4, Lemma 5.7, Thms 5.8, 5.9, Cors 5.10, 5.11, Ex. 5.13; Notation
  6.1, Def. 6.2, Rem. 6.3, Lemma 6.5, Def. 6.7, Lemmas 6.8–6.10, Ex. 6.13, Prop. 6.14; Thms 7.1, 7.3; Rem.
  8.1, Def. 8.2, Props 8.3, 8.5, Cor. 8.6; Thms 9.1, 9.2, Cor. 9.3, Ex. 9.4.
- **Berger–Moerdijk.** Clemens Berger and Ieke Moerdijk, *On an extension of the notion of Reedy category*,
  Math. Z. 269 (2011), 977–1004, [arXiv:0809.3341](https://arxiv.org/abs/0809.3341). Statement numbers are
  those of arXiv version 1 (19 September 2008). Rems 1.2, 1.3, Thm 1.6, Cor. 1.7, Examples 1.8; Lemmas 4.4,
  4.7; Lemmas 5.2–5.5, Prop. 5.6; Lemmas 6.2, 6.4, Prop. 6.5.
- **Shulman.** Michael Shulman, *Reedy categories and their generalizations*,
  [arXiv:1507.01065](https://arxiv.org/abs/1507.01065). Lemma 8.4, Rem. 8.10, Ex. 8.24.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Def. A.2.9.1,
  Cor. A.2.9.15, Prop. A.2.9.19, Exs A.2.9.21, A.2.9.22, Rem. A.2.9.23, Prop. A.2.9.26, Def. A.3.1.1.
- **Hovey.** Mark Hovey, *Model Categories*, Mathematical Surveys and Monographs 63, American Mathematical
  Society, 1999. Thm 5.2.5.
