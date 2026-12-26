# Roadmap: bicategories of relations

**Summary.** Build the theory of locally posetal cartesian bicategories and of
bicategories of relations in the sense of Carboni and Walters, together with the
standard model: the bicategory `Rel(E)` of relations in a regular category `E`.

A *cartesian bicategory* is a bicategory whose hom-categories are preorders, with
a symmetric tensor product and, on every object, a diagonal and a terminal
1-cell that have right adjoints and make every 1-cell a lax comonoid
homomorphism. An object is *discrete* when its diagonal satisfies the Frobenius
law, and a *bicategory of relations* is a cartesian bicategory in which every
object is discrete. The headline theorems are:

- in a cartesian bicategory every hom-preorder has finite meets, computed by the
  diagonals, and the tensor product is the cartesian product on the category of
  maps;
- a bicategory of relations is compact closed with every object self-dual, so it
  carries an involution `r ↦ r°` that reverses composition, and transposition
  gives an equivalence of preorders between 1-cells `X ⟶ Y` and 1-cells
  `X ⊗ Y ⟶ I`;
- for a map `f` the involution computes the right adjoint, comparable maps are
  isomorphic, and the modular law `(r ≫ s) ∧ t ≤ (r ∧ (t ≫ s°)) ≫ s` holds;
- for a regular category `E`, relations in `E` form a bicategory of relations
  whose maps are exactly the graphs of morphisms of `E`;
- a bicategory of relations in which every 1-cell into the unit has a tabulation
  is biequivalent, in the sense defined in 0.4, to `Rel(E)` for the regular
  category `E` of its maps.

The roadmap builds on Mathlib's bicategories and their adjunctions, and on
Mathlib's regular categories and subobject lattices, which supply images, their
stability under pullback and Frobenius reciprocity. It feeds
the roadmap DoubleCategoriesOfRelations, whose loose bicategories are
bicategories of relations in the sense defined here, and the roadmap
DoubleCategoricalQuantification, which uses the involution, the transpose and
the modular law.

Layer 0 sets up bicategories with thin hom-categories, their maps and the
category of maps. Layer 1 defines cartesian bicategories and derives local meets
and products of maps. Layer 2 adds discreteness and derives compact closure, the
involution and the transpose. Layer 3 is the calculus of relations: maps, the
modular law and the allegory laws. Layer 4 constructs `Rel(E)`. Layer 5 treats
tabulations and the characterisation of `Rel(E)`.

## Conventions

**Universes.** A bicategory is `B : Type u` with `[Bicategory.{w, v} B]`, as in
Mathlib. A regular category is `E : Type u` with `[Category.{v} E]` and Mathlib's
`[Regular E]`.

**Composition.** Composition of 1-cells is in diagrammatic order, written
`r ≫ s` for `r : X ⟶ Y` and `s : Y ⟶ Z`, as in Mathlib. Carboni and Walters
write composition in applicative order, so their `s r` is `r ≫ s` here, and each
of their displayed laws is transcribed accordingly.

**Locally posetal means locally thin.** The roadmap's bicategories are Mathlib
bicategories in which any two parallel 1-cells have at most one 2-cell between
them (`IsLocallyThin` in `Suggested.lean`). For parallel 1-cells, `r ≤ s` means
`Nonempty (r ⟶ s)`. This preorder is a scoped instance, never a global one,
because Mathlib's `Cat` is a bicategory whose 1-cells must not acquire an order.
The hom-preorders are not assumed antisymmetric: the loose bicategory of a double
category has composites defined only up to isomorphism, and it must be an
example. Consequently a law that the literature states as an equation between
1-cells is stated here as an isomorphism `r ≅ s`, equivalently as the pair
`r ≤ s` and `s ≤ r`. Equality of 1-cells is asserted only for bicategories whose
hom-preorders are partial orders, such as `Rel(E)`.

**Maps.** A *map* is a 1-cell `f` with a right adjoint, Mathlib's
`Bicategory.IsLeftAdjoint f`. Its right adjoint is written `f^*` and is
`Bicategory.rightAdjoint f` when no adjunction has been chosen. Adjunctions are
Mathlib's `Bicategory.Adjunction`, written `f ⊣ g`.

**Tensor.** The tensor of objects and of 1-cells is written `X ⊗ Y` and `r ⊗ s`,
and the unit object `I`. The structural equivalences are the associator
`α : (X ⊗ Y) ⊗ Z ⟶ X ⊗ (Y ⊗ Z)`, the unitors `λ : I ⊗ X ⟶ X` and
`ρ : X ⊗ I ⟶ X`, and the symmetry `σ : X ⊗ Y ⟶ Y ⊗ X`. These are equivalences
in `B` (Mathlib's `Bicategory.Equivalence`), not isomorphisms in a 1-category.
Mathlib's `MonoidalCategory` class does not apply, since `B` is a bicategory.

**Comonoids.** The diagonal is `Δ_X : X ⟶ X ⊗ X` with right adjoint `Δ_X^*`, and
the terminal 1-cell is `t_X : X ⟶ I` with right adjoint `t_X^*`. The lax
comonoid cells point in the direction

```text
r ≫ Δ_Y ≤ Δ_X ≫ (r ⊗ r)          r ≫ t_Y ≤ t_X          for every r : X ⟶ Y.
```

**Derived notation.** Local meet `r ∧ s`, local top `⊤`, the self-duality unit
`η_X : I ⟶ X ⊗ X` and counit `ε_X : X ⊗ X ⟶ I`, the involution `r°`, and the
transpose `r̂ : X ⊗ Y ⟶ I` are defined in 1.2, 2.3, 2.4 and 2.5 by explicit
formulas. Those formulas fix their orientation and are part of the
specification.

**Relations in a category.** A relation from `X` to `Y` in `E` is a subobject of
the product `X ⨯ Y`, with `X` the source. For `E = Type u`, the relation
`r : X ⟶ Y` holds of `(x, y)` when `x` is related to `y`, which matches
Mathlib's `RelCat` and `SetRel`.

**Checks in the standard model.** Layers 1–3 are about abstract bicategories, and
their Checks are abstract. The Checks that evaluate the definitions of those
layers in the bicategory of relations between types are collected in 4.4, after
that bicategory has been constructed.

**Names.** Lean names in this README and in `Suggested.lean` illustrate
interfaces; they are not mandated spellings. Names in code font that are not
Mathlib or Tau Ceti declarations are proposed names; `MapCat`, `MapCat.mk` and
`LocallyThinBiequivalence` are proposed names that `Suggested.lean` does not
declare.

## Layer 0: locally thin bicategories

### 0.1 Local thinness and the hom-preorders

Define the class of locally thin bicategories and the scoped preorder on
parallel 1-cells. Prove that whiskering is monotone: `r ≤ r'` and `s ≤ s'` give
`r ≫ s ≤ r' ≫ s'`. Prove that in a locally thin bicategory every diagram of
2-cells commutes, so the pentagon, triangle and naturality equations of any
structure built from 2-cells hold by `Subsingleton.elim`.

Give two constructors.

- *From preorders.* A type of objects, a quiver whose hom-types carry preorders,
  identities, a monotone composition, and inequalities in both directions for
  left unit, right unit and associativity, determine a locally thin bicategory
  whose 2-cells `r ⟶ s` are proofs of `r ≤ s`.
- *From an ordered category.* A category whose hom-types carry partial orders
  for which composition is monotone determines a locally thin bicategory that is
  strict (`Bicategory.Strict`) and whose hom-preorders are partial orders.

**API.**

- The class, the scoped preorder, `r ≅ s ↔ r ≤ s ∧ s ≤ r` as an equivalence
  between `Nonempty (r ≅ s)` and the two inequalities, and monotonicity of both
  whiskerings and of composition.
- Local thinness of the opposite bicategory, of a product of two locally thin
  bicategories (`Mathlib/CategoryTheory/Bicategory/Product.lean`), of an induced
  bicategory (`InducedBicategory.lean`) and of `LocallyDiscrete C`.
- Both constructors, with `simp` lemmas identifying the hom-preorder of the
  result with the given one.
- For hom-preorders that are partial orders: `r ≤ s → s ≤ r → r = s`.

**Checks.**

- `LocallyDiscrete C` is locally thin for every category `C`, and there `r ≤ s`
  holds iff `r = s`.
- `Cat` is not locally thin: the identity functor on the one-object category
  `SingleObj M` of a commutative monoid `M` with two distinct elements has two
  distinct natural endomorphisms.
- `FreeBicategory B` is locally thin, by Mathlib's coherence theorem.

*Needs:* Mathlib `Bicategory`, `Bicategory.Strict`, `Quiver.IsThin`,
`Preorder.smallCategory`.

### 0.2 Adjunctions and maps

In a locally thin bicategory an adjunction `f ⊣ g` is the pair of inequalities
`𝟙 ≤ f ≫ g` and `g ≫ f ≤ 𝟙`; the triangle identities hold automatically. Prove
this as an equivalence with `Nonempty (f ⊣ g)`. Prove that right adjoints are
unique up to isomorphism, that identities and equivalences are maps, and that
maps are closed under composition, using Mathlib's `Adjunction.id` and
`Adjunction.comp`.

Prove the two Galois connections attached to a map `f : X ⟶ Y` with right
adjoint `f^*`:

```text
r ≫ f ≤ s  ↔  r ≤ s ≫ f^*          f^* ≫ r ≤ s  ↔  r ≤ f ≫ s.
```

Consequently postcomposition with `f^*` and precomposition with `f` preserve
every meet that exists in the hom-preorders, and precomposition with `f^*` and
postcomposition with `f` preserve every join that exists.

**API.**

- `Nonempty (f ⊣ g) ↔ 𝟙 ≤ f ≫ g ∧ g ≫ f ≤ 𝟙` and a constructor of the
  adjunction from the two inequalities.
- Uniqueness of adjoints: `f ⊣ g` and `f ⊣ g'` give `g ≅ g'`, and dually.
- Monotonicity of taking adjoints: for maps `f` and `f'`, `f ≤ f'` iff
  `f'^* ≤ f^*`.
- The two Galois connections and the resulting preservation of meets and joins.

**Checks.**

- In `LocallyDiscrete C` a 1-cell is a map iff the underlying morphism of `C` is
  an isomorphism.
- For an equivalence `e`, both `e.hom ⊣ e.inv` and `e.inv ⊣ e.hom` hold.

*Needs:* 0.1; Mathlib `Bicategory.Adjunction`, `Bicategory.IsLeftAdjoint`,
`Bicategory.rightAdjoint`, `Bicategory.Equivalence`.

### 0.3 The category of maps

Define the category `Map(B)` (proposed name `MapCat B`): its objects are those of `B` and its
morphisms `X ⟶ Y` are isomorphism classes of maps `X ⟶ Y`. Composition and
identities are induced from `B`. When the hom-preorders of `B` are partial
orders the quotient is trivial; provide the resulting description of morphisms
as maps.

**API.**

- The category, the class `MapCat.mk f` of a map (a proposed name), `MapCat.mk f = MapCat.mk g ↔
  Nonempty (f ≅ g)`, and induction on morphisms by representatives.
- An isomorphism in `Map(B)` is the class of an equivalence in `B`, and every
  equivalence gives an isomorphism.

**Checks.**

- `Map(LocallyDiscrete C)` is isomorphic to the core of `C`.

*Needs:* 0.2.

### 0.4 Homomorphisms

Between locally thin bicategories, a pseudofunctor (Mathlib's `Pseudofunctor`)
is determined by an object map and monotone maps on hom-preorders that preserve
identities and composition up to isomorphism. Provide this constructor. Prove
that pseudofunctors preserve adjunctions and maps and so induce functors
`Map(B) ⥤ Map(B')`.

Define a *biequivalence* between locally thin bicategories `B` and `B'`
(a structure, proposed name `LocallyThinBiequivalence B B'`): pseudofunctors
`F : B ⥤ B'` and `G : B' ⥤ B` with, for every object `X` of `B` and `Y` of
`B'`, equivalences `e_X : G (F X) ⟶ X` in `B` and `e'_Y : F (G Y) ⟶ Y` in `B'`
(Mathlib's `Bicategory.Equivalence`) that are natural up to isomorphism in
every 1-cell: `G (F r) ≫ e_Y ≅ e_X ≫ r` for `r : X ⟶ Y` in `B` and
`F (G s) ≫ e'_Y ≅ e'_X ≫ s` for `s : X ⟶ Y` in `B'`. Because `B` and `B'` are
locally thin, no further condition on 2-cells is part of the definition. This
is the notion of biequivalence used in 2.2 and 5.2; biequivalences of
bicategories that are not locally thin are not defined in this roadmap. Say
that a pseudofunctor `F` *is a biequivalence* when it is the `F` of such a
structure.

Prove the criterion: a pseudofunctor `F : B ⥤ B'` between locally thin
bicategories is a biequivalence if and only if every object of `B'` is
equivalent to `F X` for some object `X` of `B` and, for all `X` and `Y`, the
monotone map `B(X, Y) → B'(F X, F Y)` is an equivalence of preorders, that is,
`F r ≤ F r' → r ≤ r'` and every `s : F X ⟶ F Y` is isomorphic to `F r` for some
`r`. In particular a pseudofunctor that is the identity on objects and an
equivalence on every hom-preorder is a biequivalence.

**API.**

- The constructor, the induced functor on categories of maps and its
  compatibility with identity and composite pseudofunctors.
- The structure of a biequivalence, the identity biequivalence, its symmetry
  and composition, and the criterion in both directions.
- A biequivalence preserves and reflects `≤` and isomorphism of 1-cells,
  adjunctions, maps and equivalences, and induces an equivalence of categories
  `Map(B) ≌ Map(B')`.

**Checks.**

- The pseudofunctor from the one-object bicategory of the preordered monoid
  `(Bool, &&)` to that of `(Prop, ∧)` sending `b` to `b = true` is a
  biequivalence.
- The pseudofunctor from `LocallyDiscrete (Discrete PUnit)` to
  `LocallyDiscrete (Discrete Bool)` that picks out `true` is an equivalence on
  every hom-preorder and is not a biequivalence.

*Needs:* 0.1–0.3; Mathlib `Pseudofunctor`, `Bicategory.Equivalence`.

### Examples

- For a preordered monoid `M` in which multiplication is monotone, the
  one-object locally thin bicategory with hom-preorder `M`; a map is an element
  `a` with some `b` satisfying `1 ≤ a * b` and `b * a ≤ 1`.
- `LocallyDiscrete C` for a category `C`.

### Dependencies

Mathlib bicategories, adjunctions in bicategories, pseudofunctors and thin
quivers.

## Layer 1: cartesian bicategories

### 1.1 The definition

A *cartesian structure* on a locally thin bicategory `B`
(`CartesianBicategory B`) consists of the following.

1. *Tensor.* An object `X ⊗ Y` for each pair of objects, a 1-cell `r ⊗ s` for
   each pair of 1-cells, monotone in both arguments, with
   `𝟙 ⊗ 𝟙 ≅ 𝟙` and `(r ≫ r') ⊗ (s ≫ s') ≅ (r ⊗ s) ≫ (r' ⊗ s')`; and a unit
   object `I`.
2. *Structural equivalences.* Equivalences `α`, `λ`, `ρ` and `σ` as in the
   Conventions, each natural up to isomorphism in every 1-cell, for example
   `((r ⊗ s) ⊗ t) ≫ α ≅ α ≫ (r ⊗ (s ⊗ t))` and `(r ⊗ s) ≫ σ ≅ σ ≫ (s ⊗ r)`.
   The two composites of the pentagon are isomorphic, as are the two sides of
   the triangle and of each hexagon, and `σ ≫ σ ≅ 𝟙`.
3. *Comonoids.* For every object `X`, 1-cells `Δ_X : X ⟶ X ⊗ X` and
   `t_X : X ⟶ I` with chosen right adjoints `Δ_X^*` and `t_X^*`, satisfying
   coassociativity `Δ ≫ (Δ ⊗ 𝟙) ≫ α ≅ Δ ≫ (𝟙 ⊗ Δ)`, the counit laws
   `Δ ≫ (t ⊗ 𝟙) ≫ λ ≅ 𝟙` and `Δ ≫ (𝟙 ⊗ t) ≫ ρ ≅ 𝟙`, and cocommutativity
   `Δ ≫ σ ≅ Δ`. The diagonals are compatible with the tensor:
   `Δ_{X ⊗ Y} ≅ (Δ_X ⊗ Δ_Y) ≫ m`, where
   `m : (X ⊗ X) ⊗ (Y ⊗ Y) ⟶ (X ⊗ Y) ⊗ (X ⊗ Y)` is the middle-four interchange
   equivalence
   `m := α_{X,X,Y⊗Y} ≫ (𝟙_X ⊗ (α_{X,Y,Y}^{-1} ≫ (σ_{X,Y} ⊗ 𝟙_Y) ≫ α_{Y,X,Y})) ≫ α_{X,Y,X⊗Y}^{-1}`.
4. *Lax naturality.* For every 1-cell `r : X ⟶ Y`, the inequalities
   `r ≫ Δ_Y ≤ Δ_X ≫ (r ⊗ r)` and `r ≫ t_Y ≤ t_X`.

Because `B` is locally thin, no equations between 2-cells are part of the
structure. The compatibility of the diagonals with the tensor in item 3 takes
the place of the requirement of [CW] that the comonoid structure with right
adjoints on each object is unique; it is what makes `X ⊗ Y` a product in
`Map(B)` (1.3) and what 1.4 uses to prove uniqueness. The corresponding
statements for the terminal 1-cells, `t_I ≅ 𝟙_I` and
`t_{X ⊗ Y} ≅ (t_X ⊗ t_Y) ≫ λ`, and `Δ_I ≫ λ ≅ 𝟙_I`, follow from items 1–4 and
are proved in 1.2 and 1.3. Package the tensor as a pseudofunctor `B × B ⥤ B`
on Mathlib's product bicategory.

A pseudofunctor `F : B ⥤ B'` between cartesian bicategories *preserves the
cartesian structure* when there are equivalences
`φ_{X,Y} : F X ⊗ F Y ⟶ F (X ⊗ Y)` and `φ_I : I ⟶ F I` in `B'` such that
`(F r ⊗ F s) ≫ φ ≅ φ ≫ F (r ⊗ s)` for all 1-cells `r` and `s`,
`Δ_{F X} ≫ φ_{X,X} ≅ F Δ_X` and `t_{F X} ≫ φ_I ≅ F t_X` for every object `X`,
and `F` carries each of `α`, `λ`, `ρ` and `σ` to the corresponding structural
equivalence of `B'` up to the isomorphisms that `φ` and `φ_I` induce, for
example `(φ_I ⊗ 𝟙) ≫ φ_{I,X} ≫ F λ_X ≅ λ_{F X}`.

**API.**

- Projections for every field, the tensor pseudofunctor, and monotonicity and
  congruence lemmas for `⊗` in each argument.
- Pseudofunctors preserving the cartesian structure: the identity, composites,
  and preservation of `Δ_X^*` and `t_X^*` up to isomorphism.
- `(r ⊗ 𝟙) ≫ (𝟙 ⊗ s) ≅ r ⊗ s ≅ (𝟙 ⊗ s) ≫ (r ⊗ 𝟙)`.
- The tensor of two maps is a map with `(f ⊗ g)^* ≅ f^* ⊗ g^*`; the structural
  equivalences, `Δ_X` and `t_X` are maps.
- The projections `p : X ⊗ Y ⟶ X`, defined as `(𝟙 ⊗ t_Y) ≫ ρ`, and
  `q : X ⊗ Y ⟶ Y`, defined as `(t_X ⊗ 𝟙) ≫ λ`, are maps, and `Δ ≫ p ≅ 𝟙`,
  `Δ ≫ q ≅ 𝟙`.

**Checks.**

- In the one-object bicategory of a bounded meet-semilattice `M`, with
  composition `⊓` and identity `⊤`, the choices `r ⊗ s := r ⊓ s`,
  `Δ = Δ^* = t = t^* = ⊤` and all structural equivalences `⊤` form a cartesian
  structure, and the lax naturality inequalities read `r ≤ r ⊓ r` and `r ≤ ⊤`.

*Needs:* Layer 0; Mathlib `Bicategory/Product.lean`.

*Reference:* [CW] Definitions 1.1 and 1.2 and Remark 1.3.

### 1.2 Local meets

Define, for parallel `r, s : X ⟶ Y`,

```text
r ∧ s := Δ_X ≫ (r ⊗ s) ≫ Δ_Y^*          ⊤ := t_X ≫ t_Y^*.
```

Prove that `r ∧ s` is the meet of `r` and `s` and that `⊤` is the greatest
element of the hom-preorder: `u ≤ r ∧ s ↔ u ≤ r ∧ u ≤ s` and `r ≤ ⊤`. Prove that
`t_X` is the greatest 1-cell `X ⟶ I` and that `𝟙_I` is the greatest 1-cell
`I ⟶ I`.

**API.**

- The two universal properties; commutativity, associativity and idempotence of
  `∧` up to isomorphism; monotonicity.
- Composition is lax for meets: `u ≫ (r ∧ s) ≤ (u ≫ r) ∧ (u ≫ s)` and
  `(r ∧ s) ≫ v ≤ (r ≫ v) ∧ (s ≫ v)`, with isomorphism when `u` is a map,
  respectively when `v` is a right adjoint, by 0.2.
- `(r ⊗ s) ∧ (r' ⊗ s') ≅ (r ∧ r') ⊗ (s ∧ s')`.
- The tensor is recovered from meets and projections:
  `r ⊗ s ≅ (p ≫ r ≫ p^*) ∧ (q ≫ s ≫ q^*)`.

**Checks.**

- `Δ_X ≫ Δ_X^* ≅ 𝟙_X`, because the left side is `𝟙 ∧ 𝟙`.
- `t_I ≅ 𝟙_I`, because both are the greatest 1-cell `I ⟶ I`.
- `⊤ ≫ ⊤ ≤ ⊤` as 1-cells `X ⟶ Z`, with isomorphism when the middle object is
  `I`.

*Needs:* 1.1.

*Reference:* [CW] Theorem 1.6(ii) and its proof, which gives the formulas for
`r ∧ s` and `⊤`.

### 1.3 Maps and products

Prove that every map `f : X ⟶ Y` is a strict comonoid homomorphism:
`f ≫ Δ_Y ≅ Δ_X ≫ (f ⊗ f)` and `f ≫ t_Y ≅ t_X`. Prove that `Map(B)` has finite
products: `I` is terminal, with `t_X` the unique map to it up to isomorphism,
and `X ⊗ Y` with the projections of 1.1 is a binary product, with pairing
`⟨f, g⟩ := Δ ≫ (f ⊗ g)`.

**API.**

- The two comonoid-homomorphism isomorphisms for maps.
- `Limits.HasFiniteProducts (MapCat B)`, with the product cone of `X` and `Y`
  identified with `X ⊗ Y`, `p`, `q`, and the terminal object with `I`.
- On maps, the structural equivalences are the canonical product comparison
  maps, and `Δ_X` is the diagonal `⟨𝟙, 𝟙⟩`.

**Checks.**

- For maps `f` and `g` with common source, `⟨f, g⟩ ≫ p ≅ f` and
  `⟨f, g⟩ ≫ q ≅ g`.
- `Δ_I` is an equivalence and `Δ_I ≫ λ ≅ 𝟙`, for the unitor `λ : I ⊗ I ⟶ I`.
- For arbitrary 1-cells `r` and `s` with common source,
  `Δ ≫ (r ⊗ s) ≫ p ≤ r` holds. It is strict in the meet-semilattice example of
  1.1 whenever `r ⊓ s < r`.

*Needs:* 1.1, 1.2, 0.3.

*Reference:* [CW] Definition 1.5, Remark 1.3 and Theorem 1.6(i) with its proof.

### 1.4 Characterisation and uniqueness

Prove the converse construction. Let `B` be a locally thin bicategory such that

1. `Map(B)` has finite products, with chosen terminal object `I`, products
   `X ⊗ Y` and projection maps `p`, `q`;
2. every hom-preorder has binary meets and a greatest element, and `𝟙_I` is the
   greatest 1-cell `I ⟶ I`;
3. the assignment `r ⊗ s := (p ≫ r ≫ p^*) ∧ (q ≫ s ≫ q^*)` preserves identities
   and composition up to isomorphism.

Then `B` carries a cartesian structure whose tensor, unit and comonoids are
these. Conversely every cartesian structure satisfies 1–3, by 1.2 and 1.3.
Prove that a cartesian structure is unique: any two cartesian structures on `B`
have equivalent tensor objects, isomorphic tensors of 1-cells after transport
along those equivalences, and isomorphic diagonals and terminal 1-cells.

**API.**

- The constructor from hypotheses 1–3 and the comparison of its output with a
  given cartesian structure.
- The uniqueness statement, in the form: the identity pseudofunctor of `B`
  preserves the cartesian structure in the sense of 1.1, from `B` with one
  cartesian structure to `B` with the other.

**Checks.**

- In the one-object bicategory of a preordered monoid `M`, with the monoid
  multiplication as composition, any cartesian structure forces `1` to be a
  greatest element and `a * b` to be a meet of `a` and `b`, for all `a` and
  `b`.

*Needs:* 1.1–1.3.

*Reference:* [CW] Theorem 1.6, whose items (i)–(iii) are hypotheses 1–3, and
the sentence after Definition 1.2 for uniqueness.

### Examples

- Every bounded meet-semilattice `M`, viewed as a one-object locally thin
  bicategory with composition `⊓` and identity `⊤`, is cartesian with tensor
  `⊓` on 1-cells.
- `Rel(E)` for a regular category `E` (Layer 4).

### Dependencies

Layer 0; Mathlib product bicategories and `Limits.HasFiniteProducts`.

## Layer 2: discrete objects and bicategories of relations

### 2.1 The Frobenius law

An object `X` of a cartesian bicategory is *discrete* when

```text
Δ_X^* ≫ Δ_X ≅ (Δ_X ⊗ 𝟙) ≫ α ≫ (𝟙 ⊗ Δ_X^*)
```

as 1-cells `X ⊗ X ⟶ X ⊗ X`. Prove that the inequality `≤` holds at every object
of every cartesian bicategory, from coassociativity and the adjunction
`Δ ⊣ Δ^*`, so discreteness is the reverse inequality. Prove that discreteness is
equivalent to the mirrored law
`Δ_X^* ≫ Δ_X ≅ (𝟙 ⊗ Δ_X) ≫ α^{-1} ≫ (Δ_X^* ⊗ 𝟙)`, using the symmetry.

**API.**

- `IsDiscreteObject X`, the automatic inequality, the equivalence of the two
  forms.
- `I` is discrete. If `X` and `Y` are discrete then `X ⊗ Y` is discrete.
- Discreteness is invariant under equivalence of objects.

**Checks.**

- The single object of the meet-semilattice example of 1.1 is discrete: both
  sides of the law are `⊤`.
- The law is not `Δ_X^* ≫ Δ_X ≅ 𝟙_{X ⊗ X}`. That statement is false for
  relations between types (4.4), whereas `Δ_X ≫ Δ_X^* ≅ 𝟙_X` holds at every
  object by 1.2.

*Needs:* Layer 1.

*Reference:* [CW] Definition 2.1(i) and Remark 2.2.

### 2.2 Bicategories of relations

A *bicategory of relations* is a cartesian bicategory in which every object is
discrete (`IsBicategoryOfRelations B`, a proposition about a cartesian
structure). Prove that the property transports along a biequivalence (0.4)
that preserves the cartesian structure (1.1): if `F : B ⥤ B'` is such a
pseudofunctor, then `B` is a bicategory of relations if and only if `B'` is.
Prove that a full sub-bicategory on a class of objects containing `I` and
closed under `⊗` is again a bicategory of relations.

**API.**

- The class; transport along biequivalences preserving the cartesian
  structure; full sub-bicategories.

*Needs:* 2.1, 0.4; Mathlib `InducedBicategory.lean`.

*Reference:* [CW] Definition 2.1(ii) and Remark 2.2.

### 2.3 Compact closure

In a bicategory of relations define, for every object `X`,

```text
η_X := t_X^* ≫ Δ_X : I ⟶ X ⊗ X          ε_X := Δ_X^* ≫ t_X : X ⊗ X ⟶ I.
```

Prove the two zigzag laws

```text
λ^{-1} ≫ (η_X ⊗ 𝟙) ≫ α ≫ (𝟙 ⊗ ε_X) ≫ ρ ≅ 𝟙_X
ρ^{-1} ≫ (𝟙 ⊗ η_X) ≫ α^{-1} ≫ (ε_X ⊗ 𝟙) ≫ λ ≅ 𝟙_X,
```

so every object is its own dual. Prove that `η` and `ε` are compatible with the
tensor: `η_{X ⊗ Y}` and `ε_{X ⊗ Y}` are obtained from `η_X ⊗ η_Y` and
`ε_X ⊗ ε_Y` by the middle-four interchange equivalence, and `η_I`, `ε_I` are the
unitor equivalences.

**API.**

- `η`, `ε`, both zigzag laws, `η_X ≫ σ ≅ η_X` and `σ ≫ ε_X ≅ ε_X`, and the
  tensor compatibilities.
- The right adjoint of the diagonal is recovered from the diagonal and the
  counit: `Δ_X^* ≅ (𝟙 ⊗ Δ_X) ≫ α^{-1} ≫ (ε_X ⊗ 𝟙) ≫ λ`.

**Checks.**

- In every cartesian bicategory, with `η` and `ε` defined by the same formulas,
  the left side of each zigzag law is `≥ 𝟙_X` at every object. The Frobenius law
  supplies the reverse inequality.
- `ε_I ≅ λ` and `η_I ≅ λ^{-1}` for the unitor `λ : I ⊗ I ⟶ I`.

*Needs:* 2.2.

*Reference:* [CW] Theorem 2.4.

### 2.4 The involution

For `r : X ⟶ Y` in a bicategory of relations define `r° : Y ⟶ X` by

```text
r° := λ^{-1} ≫ (η_X ⊗ 𝟙_Y) ≫ ((𝟙_X ⊗ r) ⊗ 𝟙_Y) ≫ α ≫ (𝟙_X ⊗ ε_Y) ≫ ρ.
```

Prove that `(-)°` is monotone and is an involution reversing composition:
`𝟙° ≅ 𝟙`, `(r ≫ s)° ≅ s° ≫ r°` and `r°° ≅ r`. It therefore gives a pseudofunctor
from `B` to its opposite that is the identity on objects and an equivalence of
hom-preorders.

**API.**

- Monotonicity; the three laws; `r ≤ s ↔ r° ≤ s°`.
- The mirrored formula using the second zigzag gives an isomorphic 1-cell.
- Sliding: `η_X ≫ (r ⊗ 𝟙_X) ≅ η_Y ≫ (𝟙_Y ⊗ r°)` for `r : X ⟶ Y`, and
  `(r ⊗ 𝟙_Y) ≫ ε_Y ≅ (𝟙_X ⊗ r°) ≫ ε_X`.
- Compatibility with the tensor: `(r ⊗ s)° ≅ r° ⊗ s°`.

**Checks.**

- In the meet-semilattice example of 1.1, `r° ≅ r` for every `r`.
- `(𝟙_X)° ≅ 𝟙_X` is exactly the first zigzag law of 2.3.

*Needs:* 2.3.

*Reference:* [CW] Theorem 2.4 and its proof.

### 2.5 The transpose

For `r : X ⟶ Y` define the transpose `r̂ := (r ⊗ 𝟙_Y) ≫ ε_Y : X ⊗ Y ⟶ I`, and for
`s : X ⊗ Y ⟶ I` define
`š := ρ^{-1} ≫ (𝟙_X ⊗ η_Y) ≫ α^{-1} ≫ (s ⊗ 𝟙_Y) ≫ λ : X ⟶ Y`. Prove that both
assignments are monotone and mutually inverse up to isomorphism, so they form an
equivalence between the hom-preorders `B(X, Y)` and `B(X ⊗ Y, I)`. Prove the
general closed structure of which this is the case `Z = I`: an equivalence of
preorders between `B(X ⊗ Y, Z)` and `B(X, Z ⊗ Y)`, natural in `X` and `Z`.

**API.**

- The two assignments, the two round-trip isomorphisms, and
  `r ≤ r' ↔ r̂ ≤ r̂'`.
- `(𝟙_X)̂ ≅ ε_X`; `(r ∧ r')̂ ≅ r̂ ∧ r̂'`; `⊤̂ ≅ ⊤`.
- Naturality: `(u ≫ r)̂ ≅ (u ⊗ 𝟙) ≫ r̂` and `(r ≫ v)̂ ≅ (𝟙 ⊗ v°) ≫ r̂`.
- The transpose of the converse: `(r°)̂ ≅ σ ≫ r̂`.

**Checks.**

- With `Y = I`, transposition `B(X, I) → B(X ⊗ I, I)` is precomposition with
  `ρ`.

*Needs:* 2.3, 2.4.

*Reference:* [CW] Theorem 2.4.

### Examples

- A bounded meet-semilattice as a one-object cartesian bicategory is a
  bicategory of relations: its single object is `I`, and `r° ≅ r` for every
  1-cell.
- `Rel(E)` for a regular category `E` (Layer 4).

### Dependencies

Layers 0 and 1; Mathlib induced bicategories.

## Layer 3: the calculus of relations

All statements in this layer are about a bicategory of relations.

### 3.1 Maps

Prove that for a map `f` the involution computes the right adjoint: `f° ≅ f^*`.
Hence a 1-cell `f` is a map iff `𝟙 ≤ f ≫ f°` and `f° ≫ f ≤ 𝟙`. Call `r` *total*
when `𝟙 ≤ r ≫ r°` and *single-valued* when `r° ≫ r ≤ 𝟙`. Prove

```text
r total          ↔  t_X ≤ r ≫ t_Y
r single-valued  ↔  Δ_X ≫ (r ⊗ r) ≤ r ≫ Δ_Y,
```

so a 1-cell is a map iff it is a strict comonoid homomorphism, sharpening 1.3.
Prove that the order on maps is discrete: for maps `f` and `g`, `f ≤ g` implies
`g ≤ f`. Consequently two maps are identified in `Map(B)` iff they are
comparable.

Define the dual notions *injective* (`r ≫ r° ≤ 𝟙`) and *surjective*
(`𝟙 ≤ r° ≫ r`), and the classes of endo-1-cells `r : X ⟶ X`: *reflexive*
(`𝟙 ≤ r`), *symmetric* (`r° ≤ r`), *transitive* (`r ≫ r ≤ r`), *preorder*
(reflexive and transitive) and *equivalence relation* (preorder and symmetric).

**API.**

- `f° ≅ f^*` for maps, and `f ⊣ f°`. In particular `Δ_X° ≅ Δ_X^*`,
  `t_X° ≅ t_X^*`, `η_X° ≅ ε_X`, and `e° ≅ e^{-1}` for every equivalence `e`.
- `(r ∧ s)° ≅ r° ∧ s°` and `⊤° ≅ ⊤`.
- The two characterisations above and the map criterion.
- Discreteness of the order on maps.
- `r` is total iff `r°` is surjective, and single-valued iff `r°` is injective.
  A map `f` that is injective and surjective is an equivalence with inverse
  `f°`.
- A symmetric `r` satisfies `r° ≅ r`. The classes of reflexive, symmetric and
  transitive 1-cells are closed under `∧` and `°`; `f ≫ f°` is an equivalence
  relation for every map `f`, and `f° ≫ f` is symmetric and transitive.

**Checks.**

- `t_X` is total and single-valued for every `X`, and `⊤ : X ⟶ I` is a map.
- In the meet-semilattice example of 1.1 the only map up to isomorphism is `⊤`,
  while every 1-cell is single-valued and injective.

*Needs:* Layer 2, 0.2, 0.3.

*Reference:* [CW] Lemma 2.5 and Corollary 2.6.

### 3.2 The modular law

Prove the two sliding inequalities, for every `r : X ⟶ Y`:

```text
Δ_X ≫ (r ⊗ 𝟙_X) ≤ r ≫ Δ_Y ≫ (𝟙_Y ⊗ r°)
(r ⊗ 𝟙_Y) ≫ Δ_Y^* ≤ (𝟙_X ⊗ r°) ≫ Δ_X^* ≫ r.
```

Derive both forms of the modular law, for `r : X ⟶ Y`, `s : Y ⟶ Z` and
`t : X ⟶ Z`:

```text
(r ≫ s) ∧ t ≤ (r ∧ (t ≫ s°)) ≫ s
(r ≫ s) ∧ t ≤ r ≫ (s ∧ (r° ≫ t)).
```

**API.**

- Both sliding inequalities and both modular laws.
- `r ≤ r ≫ r° ≫ r`.
- Reciprocity for maps: when `f` is a map,
  `(r ≫ f) ∧ t ≅ (r ∧ (t ≫ f°)) ≫ f` and
  `(f° ≫ s) ∧ t ≅ f° ≫ (s ∧ (f ≫ t))`.
- Dedekind's formula: `(r ≫ s) ∧ t ≤ (r ∧ (t ≫ s°)) ≫ (s ∧ (r° ≫ t))`.

**Checks.**

- With `s = 𝟙` the first modular law is an isomorphism `r ∧ t ≅ r ∧ t`, and
  with `r = 𝟙` the second is an isomorphism `s ∧ t ≅ s ∧ t`. With `s = 𝟙` the
  second reads `r ∧ t ≤ r ≫ (𝟙 ∧ (r° ≫ t))`, which is strict for relations
  between types when `r = ⊤ : Bool ⟶ Bool` and `t = 𝟙`.
- With `t = ⊤` the first modular law reads `r ≫ s ≤ (r ∧ (⊤ ≫ s°)) ≫ s`, which
  says that `r` may be restricted to the part of `Y` on which `s` is defined.

*Needs:* 2.4, 2.5, 3.1.

*Reference:* [CW] Theorem 2.4 for the two sliding inequalities and
Remarks 2.9(ii) for the modular law, stated there in the second form; [FS] for
the modular law in allegories.

### 3.3 Allegory laws

Define an *allegory structure* on a locally thin bicategory: binary meets in
every hom-preorder, and an identity-on-objects involution `(-)°` that is
monotone, reverses composition, satisfies `r°° ≅ r`, and satisfies the modular
law of 3.2. Define a *unit* of an allegory: an object `U` such that `𝟙_U` is the
greatest 1-cell `U ⟶ U` and every object has a total 1-cell to `U`.

Prove that every bicategory of relations is an allegory with unit `I`. Prove,
from the allegory laws alone, the consequences used in 3.1 and 3.2 that do not
mention the tensor: `r ≤ r ≫ r° ≫ r`, the map criterion
`f map ↔ 𝟙 ≤ f ≫ f° ∧ f° ≫ f ≤ 𝟙`, discreteness of the order on maps,
reciprocity for maps and Dedekind's formula. State them for allegories and
obtain the statements of 3.1 and 3.2 as instances.

**API.**

- The structure, the unit predicate, the instance for bicategories of relations.
- `(r ∧ s)° ≅ r° ∧ s°` in every allegory.

**Checks.**

- In an allegory with unit `U`, every hom-preorder `B(X, Y)` has a greatest
  element, namely `u_X ≫ u_Y°` for total `u_X : X ⟶ U` and `u_Y : Y ⟶ U`.

*Needs:* 3.1, 3.2.

*Reference:* [FS] Chapter 2.

### Examples

- In the meet-semilattice example of 1.1 every 1-cell is symmetric and
  transitive, and a 1-cell is reflexive iff it is isomorphic to `⊤`.
- For every map `f`, `f ≫ f°` is an equivalence relation on the source of `f`,
  its kernel.

### Dependencies

Layers 0–2.

## Layer 4: relations in a regular category

Throughout, `E` is a regular category in Mathlib's sense.

### 4.1 The bicategory `Rel(E)`

Prove the Beck–Chevalley property of direct images in `E`: for a pullback
square `IsPullback f' g' f g`, that is `f' ≫ f = g' ≫ g` with `f : X ⟶ Z`,
`g : Y ⟶ Z`, `f' : P ⟶ X` and `g' : P ⟶ Y`,

```text
(Subobject.pullback g).obj ((Subobject.exists f).obj a)
  = (Subobject.exists g').obj ((Subobject.pullback f').obj a)
```

for every subobject `a` of `X`. Together with Mathlib's Frobenius reciprocity
for regular categories this is the input to associativity. This roadmap is the
owner of this equality; it is stated for an arbitrary pullback square of an
arbitrary regular category so that every other use of it is an instance.

Define relations `X ⟶ Y` as `Subobject (X ⨯ Y)`. Define the identity relation
as the subobject represented by the diagonal `X ⟶ X ⨯ X`, and the composite of
`r : X ⟶ Y` and `s : Y ⟶ Z` by pulling `r` and `s` back to `X ⨯ (Y ⨯ Z)`,
intersecting, and taking the direct image along the projection to `X ⨯ Z`.
Prove that composition is monotone, associative and unital, as equalities of
subobjects. Package the result as a category on a type synonym for `E` whose
hom-types are these partial orders, and as the strict locally thin bicategory
that 0.1 builds from it.

**API.**

- The Beck–Chevalley equality.
- Relations, identity, composition; the composite described through any
  representing jointly monic spans: if `r` is represented by `⟨a, b⟩ : R ⟶ X ⨯ Y`
  and `s` by `⟨c, d⟩ : S ⟶ Y ⨯ Z`, then `r ≫ s` is the image of
  `R ×_Y S ⟶ X ⨯ Z`.
- The category and bicategory instances, with `r ≤ s` the order of
  `Subobject (X ⨯ Y)`.
- Binary meets and the greatest element of each hom-order are those of
  `Subobject (X ⨯ Y)`.

**Checks.**

- The identity relation is the subobject `Subobject.mk (prod.lift (𝟙 X) (𝟙 X))`
  and is not `⊤` unless `X` is subterminal.
- For the terminal object `⊤_ E`, relations `⊤_ E ⟶ ⊤_ E` form the lattice of
  subobjects of the terminal object.

*Needs:* 0.1; Mathlib `Regular`, `Subobject.exists`, `Subobject.pullback`,
`Subobject.existsPullbackAdj`, and the Frobenius reciprocity results of
`Mathlib/CategoryTheory/RegularCategory/Basic.lean`.

*Reference:* [CW] Example 1.4(i); [Gran, Theorem 2.3] for associativity of the
composition of relations in a regular category.

### 4.2 Graphs and maps

Define the graph of `f : X ⟶ Y` as the subobject of `X ⨯ Y` represented by
`prod.lift (𝟙 X) f`, and the converse `r^†` of a relation as its pullback along
the symmetry isomorphism of the product. Prove that graphs form an
identity-on-objects faithful functor from `E` to the underlying category of
`Rel(E)`, and that `graph f ⊣ (graph f)^†`. Prove that the maps of `Rel(E)` are
exactly the graphs: a relation `r : X ⟶ Y` is a map iff `r = graph f` for some
`f`, and that `f` is then unique. Conclude that `Map(Rel(E))` is isomorphic to
`E`.

**API.**

- `graph`, its functoriality, injectivity, and `graph f ≤ graph g → f = g`.
- The converse, with `(r ≫ s)^† = s^† ≫ r^†`, `r^†^† = r`, monotonicity.
- The adjunction, the classification of maps, and the isomorphism of
  categories.
- Every relation is `(graph a)^† ≫ graph b` for any jointly monic span
  `⟨a, b⟩` representing it.
- `f` is a monomorphism iff `graph f ≫ (graph f)^† = 𝟙`, and a regular
  epimorphism iff `(graph f)^† ≫ graph f = 𝟙`.

**Checks.**

- For `f : X ⟶ Y` and `r : Y ⟶ Z`, `graph f ≫ r` is the pullback of `r` along
  `prod.map f (𝟙 Z)`, with no image required.
- For `f : X ⟶ Y`, `(graph f)^† ≫ graph f` is the image of `prod.lift f f`, a
  subobject of the diagonal of `Y`, and `graph f ≫ (graph f)^†` is the kernel
  pair of `f` as a subobject of `X ⨯ X`.

*Needs:* 4.1, 0.2, 0.3.

*Reference:* [FSp, Lemmas 5.3 and 7.1] for the adjunction and the
classification of maps; [Gran, Lemma 3.1] for the characterisation of
monomorphisms and regular epimorphisms in the last API item, where composition
is written in applicative order.

### 4.3 `Rel(E)` is a bicategory of relations

Define the cartesian structure on `Rel(E)`: the tensor of objects is the
product in `E` and the unit is the terminal object; the tensor `r ⊗ s` of
relations is the meet of the pullbacks of `r` and `s` along the evident
projections `(X ⨯ X') ⨯ (Y ⨯ Y') ⟶ X ⨯ Y` and `⟶ X' ⨯ Y'`; the structural
equivalences, `Δ_X` and `t_X` are the graphs of the corresponding product
isomorphisms, the diagonal and the morphism to the terminal object. Prove that
this is a cartesian structure and that every object is discrete, so `Rel(E)` is
a bicategory of relations. Identify the derived structure: the local meet of 1.2
is the meet of subobjects, the involution of 2.4 is the converse of 4.2, and the
transpose of 2.5 is the pullback along the right unitor of the product.

**API.**

- The instances `CartesianBicategory` and `IsBicategoryOfRelations`.
- The three identifications, and `graph (prod.map f g) = graph f ⊗ graph g`.
- A regular functor (one preserving finite limits and regular epimorphisms)
  induces a pseudofunctor between the bicategories of relations that preserves
  the cartesian structure in the sense of 1.1 and commutes with graphs.

**Checks.**

- `ε_X` is the subobject of `(X ⨯ X) ⨯ ⊤_ E` corresponding to the diagonal of
  `X`.
- A relation `r : X ⟶ X` is reflexive in the sense of 3.1 iff the diagonal of
  `X` factors through it.

*Needs:* 4.1, 4.2, Layers 1 and 2.

*Reference:* [CW] Examples 1.4(i) and 2.3(i), which state the result without
proof; [FSp, Corollary 5.6 and Proposition 8.3].

### 4.4 Relations between types

Prove `Regular (Type u)`, and compare `Rel(Type u)` with
Mathlib's `RelCat`: an identity-on-objects isomorphism between the underlying
category of `Rel(Type u)` and `RelCat.{u}`, given on hom-types by
`Types.subobjectEquivSet` composed with the comparison between the categorical
product `X ⨯ Y` and `X × Y`. Prove that it is monotone in both directions, sends
the converse to `SetRel.inv`, the meet to intersection, and graphs to
`RelCat.graphFunctor`.

**API.**

- The isomorphism of categories and its four compatibilities.
- Membership lemmas: `(x, z) ∈ r ≫ s ↔ ∃ y, (x, y) ∈ r ∧ (y, z) ∈ s`;
  `((x, x'), (y, y')) ∈ r ⊗ s ↔ (x, y) ∈ r ∧ (x', y') ∈ s`;
  `(x, (y, y')) ∈ Δ ↔ x = y ∧ x = y'`.

**Checks.**

- For the relation `r : ℕ ⟶ ℕ` holding only of `(0, 1)` and the relation
  `s : ℕ ⟶ ℕ` holding only of `(1, 2)`, the composite `r ≫ s` holds only of
  `(0, 2)` and the composite `s ≫ r` is empty.
- A relation between types is a map iff it is the graph of a function, and the
  function is unique. It is total iff every `x` is related to some `y`, and
  single-valued iff every `x` is related to at most one `y`.
- Frobenius (2.1): both sides of the law at `X` relate `(a, b)` to `(c, d)` iff
  `a = b`, `a = c` and `b = d`. For `X = Bool`, `Δ^* ≫ Δ` does not relate
  `(true, false)` to itself, so it is not `𝟙`.
- Duality (2.3): `η_X` relates the point of `Unit` to exactly the pairs
  `(x, x)`, and `ε_X` relates exactly the pairs `(x, x)` to the point.
- Involution and transpose (2.4, 2.5): `r°` relates `y` to `x` iff `r` relates
  `x` to `y`, and `r̂` relates `(x, y)` to the point iff `r` relates `x` to `y`.
  On `Bool`, the relation holding only of `(false, true)` is not isomorphic to
  its converse.
- Top (3.1): `⊤ : X ⟶ Y` is total iff `Y` is nonempty or `X` is empty, and
  single-valued iff `Y` has at most one element or `X` is empty.
- Modular law (3.2): on `X = Y = Z = Bool` with `r = s = ⊤` and `t = 𝟙`, the
  left side of the first modular law is `𝟙` and the right side is `⊤`, so the
  inequality is strict.
- Meets (1.2): with `r : Unit ⟶ Bool` the top relation and `s, t : Bool ⟶ Unit`
  holding only of `true`, respectively only of `false`, `r ≫ (s ∧ t)` is empty
  while `(r ≫ s) ∧ (r ≫ t)` is `⊤`. Here `r` is not a map.
- Lax naturality (1.1): for `r : Unit ⟶ Bool` the top relation, `r ≫ Δ` relates
  the point to `(true, true)` and `(false, false)` only, while `Δ ≫ (r ⊗ r)`
  relates it to all four pairs.

*Needs:* 4.1–4.3; Mathlib `RelCat`, `SetRel`, `Types.subobjectEquivSet`.

### Examples

- `Rel(Type u)`, by 4.4.
- A meet-semilattice `P` with a greatest element, viewed as a category, is
  regular: every morphism is a monomorphism and the regular epimorphisms are the
  identities. A relation `X ⟶ Y` in `Rel(P)` is an element below `X ⊓ Y`, and
  composition is `⊓`.

### Dependencies

Layers 0–3; Mathlib regular categories, subobjects, images and `RelCat`.

## Layer 5: tabulations and the characterisation of `Rel(E)`

### 5.1 Tabulations

In a bicategory of relations, a *tabulation* of `r : X ⟶ I` is a map
`i : T ⟶ X` such that

```text
i ≫ i° ≅ 𝟙_T          i° ≫ t_T ≅ r.
```

Prove that a tabulation is unique up to a unique isomorphism of `Map(B)`
commuting with the maps to `X`, and that it has the universal property: a map
`f : Z ⟶ X` factors through `i` by a map iff `t_Z ≤ f ≫ r`, and the factorisation
is unique up to isomorphism. A bicategory of relations is *functionally
complete* when every 1-cell into `I` has a tabulation. Prove that in a
functionally complete bicategory of relations every `r : X ⟶ Y` is isomorphic to
`f° ≫ g` for maps `f : T ⟶ X` and `g : T ⟶ Y` with
`(f ≫ f°) ∧ (g ≫ g°) ≅ 𝟙_T`, obtained by tabulating the transpose `r̂`.

**API.**

- The predicate, uniqueness, the universal property, functional completeness.
- The span factorisation of every 1-cell and its uniqueness.
- A map `i` with `i ≫ i° ≅ 𝟙` represents a monomorphism of `Map(B)`. In a
  functionally complete bicategory of relations the converse holds.

**Checks.**

- In the bicategory of relations between types of 4.4, the tabulation of
  `r : X ⟶ Unit` is the inclusion of the subtype of those `x` related to the
  point.
- The full sub-bicategory of that bicategory on the types that are infinite or have
  exactly one element is a bicategory of relations, by 2.2, and is not
  functionally complete: a two-element subset of `ℕ` has no tabulation there.

*Needs:* Layers 2 and 3.

*Reference:* [CW] Definition 3.1, Lemma 3.3 and Corollary 3.4.

### 5.2 The characterisation theorem

Prove that `Rel(E)` is functionally complete for every regular category `E`,
the tabulation of a relation `X ⟶ ⊤_ E` being the graph of a representing
monomorphism. Prove the converse: if `B` is a functionally complete bicategory
of relations, then

1. `Map(B)` is a regular category;
2. the assignment sending a relation of `Map(B)` represented by a jointly monic
   span `⟨f, g⟩` to `f° ≫ g` is a well-defined identity-on-objects pseudofunctor
   `Rel(Map(B)) ⥤ B`;
3. this pseudofunctor is an equivalence on every hom-preorder, hence a
   biequivalence by the criterion of 0.4; it preserves the cartesian structure
   in the sense of 1.1; and it sends the graph of a morphism of `Map(B)`
   represented by a map `f` to a 1-cell isomorphic to `f`.

Combined with the isomorphism `E ≅ Map(Rel(E))` of 4.2, this says that the
constructions `E ↦ Rel(E)` and `B ↦ Map(B)` are mutually inverse on objects:
up to isomorphism of categories on regular categories, and up to biequivalence
preserving the cartesian structure on functionally complete bicategories of
relations.

**API.**

- Functional completeness of `Rel(E)`.
- Finite limits in `Map(B)`: products from 1.3, and equalizers and pullbacks
  from tabulations of meets.
- Regular epimorphisms of `Map(B)` are the classes of surjective maps; images
  are tabulations of `f° ≫ t`; stability under pullback.
- The pseudofunctor and the biequivalence.

**Checks.**

- For `B = Rel(E)`, the pseudofunctor `Rel(E) ⥤ Rel(Map(Rel(E)))` induced by
  the isomorphism `E ≅ Map(Rel(E))` of 4.2, followed by the biequivalence of
  item 3, is the identity on objects and sends every 1-cell `r` of `Rel(E)` to
  `r`.

*Needs:* 5.1, Layer 4, 0.4.

*Reference:* [CW] Theorem 3.5; [FSp, Proposition 5.5] for the functional
completeness of `Rel(E)`.

### Examples

- `Rel(Type u)` is functionally complete, and the theorem recovers `Type u` as
  its category of maps.

### Dependencies

Layers 0–4, including the biequivalences of 0.4 and the pseudofunctors
preserving the cartesian structure of 1.1.

## Downstream consumers

- DoubleCategoriesOfRelations proves that the loose bicategory of a double category of relations is a
  bicategory of relations in the sense of 2.2. It receives the
  definitions of Layers 1 and 2, the classification of maps in 3.1, the
  construction of `Rel(E)` in Layer 4 as its loose bicategory, and the
  characterisation of 5.2.
- DoubleCategoricalQuantification receives the involution of 2.4 and its value on maps (3.1), the transpose of
  2.5 with its formula `r̂ = (r ⊗ 𝟙) ≫ ε`, the two sliding inequalities and the
  modular laws of 3.2, and the classes of preorders and symmetric 1-cells of
  3.1, which it uses for Frobenius reciprocity, for exponentials of identity
  1-cells and for modal operators.

## Scope and ownership

The implementation belongs in
`TauCeti/CategoryTheory/Bicategory/LocallyThin/` (Layer 0),
`TauCeti/CategoryTheory/Bicategory/Relations/` (Layers 1–3 and 5) and
`TauCeti/CategoryTheory/RegularCategory/Rel/` (Layer 4).

This roadmap owns locally thin bicategories, their categories of maps and
biequivalences between them (0.4); cartesian structures on locally thin
bicategories; discrete objects and bicategories of relations; the involution,
transpose, modular law and allegory laws; relations in a regular category; and
the characterisation of `Rel(E)` by functional completeness.

It also owns two statements about regular categories that other roadmaps use:
the Beck–Chevalley equality
`(Subobject.pullback g).obj ((Subobject.exists f).obj a) =
(Subobject.exists g').obj ((Subobject.pullback f').obj a)` for a pullback
square `IsPullback f' g' f g` in a regular category (4.1), and the instance
`Regular (Type u)` (4.4). A roadmap that needs either one cites 4.1 or 4.4 and
does not prove it again.

It does not own the following.

- Cartesian bicategories whose hom-categories are not thin, in the sense of
  Carboni, Kelly, Walters and Wood [CKWW], with examples such as spans and
  profunctors. Their definition requires tensor products specified up to
  coherent 2-cells. They are outside this roadmap, and no existing roadmap
  plans them; the locally thin theory here is the special case.
- Biequivalences of bicategories that are not locally thin, and the
  tricategorical structure on bicategories. 0.4 defines biequivalences only
  between locally thin bicategories.
- Double categories, equipments, and double categories of relations, owned by
  DoubleCategoriesOfRelations and the roadmaps it cites.
- Tabular, power and division allegories beyond the laws of 3.3, and the
  interpretation of regular logic in a regular category.

## Exact supplier contracts

### From Mathlib

- `Mathlib/CategoryTheory/Bicategory/Basic.lean` and `Strict/Basic.lean` supply
  `Bicategory` and `Bicategory.Strict`.
- `Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean` supplies
  `Bicategory.Adjunction` with the notation `f ⊣ g`, `Adjunction.id`,
  `Adjunction.comp`, `Bicategory.Equivalence`, `Bicategory.IsLeftAdjoint`,
  `Bicategory.rightAdjoint`, `Adjunction.ofIsLeftAdjoint`, and the dual
  declarations for right adjoints.
- `Mathlib/CategoryTheory/Bicategory/Functor/Pseudofunctor.lean` supplies
  `Pseudofunctor`; `Product.lean` supplies the bicategory `B × C` with `fst`,
  `snd` and `swap`; `Opposites.lean` the 1-cell dual; `InducedBicategory.lean`
  full sub-bicategories; `LocallyDiscrete.lean` the locally discrete bicategory
  of a category.
- `Mathlib/CategoryTheory/Bicategory/Coherence.lean` supplies the thinness of
  the hom-categories of `FreeBicategory` (`locally_thin`), used in a Check of
  0.1.
- `Mathlib/CategoryTheory/RegularCategory/Basic.lean` supplies `Regular`,
  stability of regular epimorphisms under pullback, strong-epi-mono
  factorisations (`Regular.hasStrongEpiMonoFactorisations`),
  `Regular.frobeniusMorphism`, and Frobenius reciprocity for direct images
  (`Regular.exists_inf_pullback_eq_exists_inf`).
- `Mathlib/CategoryTheory/Subobject/Basic.lean` supplies `Subobject`,
  `Subobject.pullback`, `Subobject.exists`, `Subobject.existsPullbackAdj`,
  `Subobject.exists_comp` and the pullback-square lemmas for
  `Subobject.pullback`. `Subobject/Lattice.lean` supplies meets and the top
  element with `pullback_top`. `Subobject/MonoOver.lean` supplies
  `MonoOver.exists` and `MonoOver.pullback`. `Subobject/Types.lean` supplies
  `Types.subobjectEquivSet`.
- `Mathlib/CategoryTheory/Limits/Lattice.lean` supplies finite limits in a
  meet-semilattice with a greatest element, for the example of Layer 4.
- `Mathlib/CategoryTheory/Category/RelCat.lean` supplies `RelCat`, its `Hom`
  structure with `rel : SetRel X Y`, `RelCat.graphFunctor` and
  `RelCat.opEquivalence`.

At Mathlib commit `1b1ccf4b088b32fa3f23f2de1127433254a81e1e` these files contain
no Beck–Chevalley equality for `Subobject.exists` along pullback squares, no
instance of `Regular`, no bicategory of relations in a regular category, no
class of locally thin bicategories, and no notion of biequivalence. All of
these are targets of this roadmap, in 4.1, 4.4, 4.1, 0.1 and 0.4. Where Mathlib
has a matching declaration when a target is implemented, use it.

### From Tau Ceti

- `TauCeti/CategoryTheory/Thin.lean` supplies thinness of induced categories
  (`TauCeti.CategoryTheory.instIsThinInducedCategory`).
- `TauCeti/CategoryTheory/Subobject/FactorThru.lean` supplies
  `Subobject.factors_iff_existsUnique`, used in 4.1 and 4.2 to work with
  representing monomorphisms.

At Tau Ceti commit `2fd255d997f47c0b5d834ee416c7015d55444ce5` there is no
declaration of biequivalences of bicategories; the notion that 2.2 and 5.2 use
is the target of 0.4.

## References

- [CW] A. Carboni and R. F. C. Walters, *Cartesian bicategories I*, Journal of
  Pure and Applied Algebra 49 (1987), 11–32,
  [doi:10.1016/0022-4049(87)90121-6](https://doi.org/10.1016/0022-4049(87)90121-6).
  §1 is the source for Layer 1 (Definition 1.2 for the cartesian structure,
  Theorem 1.6 for its characterisation), §2 for Layers 2 and 3 (Definition 2.1
  for discreteness, Theorem 2.4 for compact closure and the involution,
  Lemma 2.5 and Corollary 2.6 for maps, Remarks 2.9(ii) for the modular law),
  and §3 for Layer 5 (Definition 3.1 for functional completeness, Theorem 3.5
  for the characterisation). `Rel(E)` appears there as Examples 1.4(i) and
  2.3(i), without proof. Composition there is in applicative order.
- [FS] P. J. Freyd and A. Scedrov, *Categories, Allegories*, North-Holland
  Mathematical Library 39, North-Holland, 1990. Chapter 2 is the source for the
  allegory laws of 3.3.
- [FSp] B. Fong and D. I. Spivak, *Regular and relational categories: Revisiting
  'Cartesian bicategories I'*, 2019,
  [arXiv:1909.00069v1](https://arxiv.org/abs/1909.00069v1). Proofs of the facts
  about `Rel(E)` that [CW] states as examples: Lemma 5.3 (the graph of a
  morphism is a left adjoint), Proposition 5.5 (tabulations in `Rel(E)`),
  Corollary 5.6 with Proposition 8.3 (`Rel(E)` is a bicategory of relations),
  and Lemma 7.1 (the maps of `Rel(E)` are the graphs).
- [CKWW] A. Carboni, G. M. Kelly, R. F. C. Walters and R. J. Wood, *Cartesian
  bicategories II*, Theory and Applications of Categories 19 (2008), 93–124,
  [arXiv:0708.1921](https://arxiv.org/abs/0708.1921). Cited only to delimit
  scope.
- [Gran] M. Gran, *An introduction to regular categories*, in *New Perspectives
  in Algebra, Topology and Categories*, Coimbra Mathematical Texts 1, Springer,
  2021, [arXiv:2004.08964](https://arxiv.org/abs/2004.08964). Mathlib's
  reference for regular categories. Theorem 2.3 is associativity of the
  composition of relations (4.1), and Lemma 3.1 characterises monomorphisms and
  regular epimorphisms by their graphs (4.2).
