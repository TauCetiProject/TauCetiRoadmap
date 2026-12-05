# Roadmap: pseudo double categories and equipments

**Summary.** Build the basic theory of pseudo double categories: a category of objects and
tight arrows, loose arrows composed up to coherent isomorphism, and cells with a tight arrow on
each side and a loose arrow above and below. Define lax, oplax and pseudo double functors and
tight transformations, and show that they form strict 2-categories. Define companions and
conjoints of tight arrows and prove the theorem of Shulman that for a pseudo double category the
following are equivalent: the source–target functor from loose arrows to pairs of objects is a
fibration; it is an opfibration; every tight arrow has a companion and a conjoint. A double
category with these properties is an *equipment* (a framed bicategory, a fibrant double
category). In an equipment the restriction of a loose arrow `n : c ⇸ d` along tight arrows
`f : a ⟶ c` and `g : b ⟶ d` is `f_! ⊙ n ⊙ g^*`, the extension of `m : a ⇸ b` along the same
arrows is `f^* ⊙ m ⊙ g_!`, the companion is left adjoint to the conjoint in the loose bicategory,
and extension is left adjoint to restriction between the categories of loose arrows with fixed
endpoints. The examples are relations between types, spans and cospans in a category, and
profunctors.

The roadmap builds on Mathlib's bicategories, pseudofunctors and fibered categories, and on the
strict double categories of [MatesDoubleCategories](../MatesDoubleCategories/README.md), which
embed here as the pseudo double categories whose coherence cells are identities. It feeds
[CartesianDoubleCategories](../CartesianDoubleCategories/README.md), which takes the 2-category
of double categories, the equipment calculus and the hom-categories and adds finite products,
coproducts and tabulators, and through it
[DoubleCategoriesOfRelations](../DoubleCategoriesOfRelations/README.md) and
[DoubleCategoricalQuantification](../DoubleCategoricalQuantification/README.md), which use
restriction and extension as substitution and existential quantification.

Layer 0 defines pseudo double categories, their categories of loose arrows, their loose
bicategories and their duals. Layer 1 defines double functors and transformations and the
2-categories they form. Layer 2 is the theory of companions and conjoints. Layer 3 defines
cartesian and opcartesian cells, proves the characterization of equipments and develops the
calculus of restriction and extension. Layer 4 constructs the examples.

## Conventions

**Terminology.** The strictly associative direction is *tight*; the weakly associative
direction is *loose*. A loose arrow is also called a proarrow. Shulman [Sh] says "vertical
arrow" and "horizontal 1-cell", Grandis–Paré [GP99] reverse the two words, and Lambert says
"arrow" and "proarrow"; the roadmap uses tight and loose throughout and docstrings record the
translation.

**Diagrams.** Loose arrows are drawn horizontally and point right; tight arrows are drawn
vertically and point down. A cell has boundary `(top, bottom, left, right)`, the order used by
MatesDoubleCategories:

```text
        m
   a ───⇸─── b
   │         │
 f │    α    │ g
   ↓         ↓
   c ───⇸─── d
        n
```

Here `m : a ⇸ b` and `n : c ⇸ d` are loose, `f : a ⟶ c` and `g : b ⟶ d` are tight, and
`α : Cell m n f g`. The arrows `f` and `g` are the *frames* of `α`. Both compositions are in
diagrammatic order: `f ≫ f'` for tight arrows, `m ⊙ m'` for loose arrows `m : a ⇸ b`,
`m' : b ⇸ c`. Tight composition of cells stacks them along a common loose arrow; loose
composition places them side by side along a common tight arrow.

**The tight category is the Mathlib category.** A pseudo double category is a structure on a
type `D` carrying `[Category D]`, whose morphisms are the tight arrows. Loose arrows are a
separate family `Loose a b`. Mathlib notation `⟶`, `≫`, `𝟙` always refers to tight arrows.
Loose identities are `looseId a` (written `U_a` in prose) and loose composition is `m ⊙ n`. The
bicategory of loose arrows lives on a one-field wrapper `LooseBicat D`, so that no second
`Quiver` instance is placed on `D`.

**Frames compose by supplied equalities.** Tight composition of `α : Cell m n f g` and
`β : Cell n p f' g'` has frames `f ≫ f'` and `g ≫ g'`, and the unit and associativity laws for
tight composition of cells compare cells whose frames are equal but not definitionally equal.
The composition operation therefore takes the composite frames as arguments together with
proofs:

```lean
vcomp (α : Cell m n f g) (β : Cell n p f' g') (hf : f ≫ f' = f'') (hg : g ≫ g' = g'') :
    Cell m p f'' g''
```

with the two proofs as auto-parameters discharged by the category automation. This is the
pattern Mathlib uses for pseudofunctors out of strict bicategories (`Pseudofunctor.mapComp'`).
No cast, `HEq` or `eqToHom` appears in the definition. A cell with both frames identities is
*globular*; with this convention the tight composite of two globular cells is again of type
`Cell m p (𝟙 a) (𝟙 b)`.

**Universes.** Objects, tight arrows, loose arrows and cells have independent universe
parameters `u`, `v`, `w`, `x`.

**Names.** Names in code font that are not Mathlib or Tau Ceti declarations are proposed names.
Those declared in `Suggested.lean` are `PseudoDoubleCategoryStruct`, `PseudoDoubleCategory`
with its operations and laws, `Globular`, `LooseArrow` with its morphisms `LooseArrow.Hom`,
`srcTgt`, `Companion`, `Conjoint`, `Restriction`, `Extension` and `IsEquipment`; in that file the two frame equalities of `vcomp`
are explicit arguments.

**Notation for an equipment.** For a tight arrow `f : a ⟶ b` the companion is
`f_! : a ⇸ b` and the conjoint is `f^* : b ⇸ a`. For loose arrows with fixed endpoints,
`D(a, b)` is the category whose objects are loose arrows `a ⇸ b` and whose morphisms are
globular cells. For `f : a ⟶ c` and `g : b ⟶ d`, restriction is the functor
`(f, g)^* : D(c, d) ⥤ D(a, b)` and extension is `∐_{f,g} : D(a, b) ⥤ D(c, d)`.

**Strength of functors.** "Double functor" without an adjective means pseudo double functor.
A lax double functor has comparison cells `F m ⊙ F n ⇒ F (m ⊙ n)` and `U_{F a} ⇒ F (U_a)`; an
oplax one has them reversed. It is *normal* when the unit comparison is invertible and *strict*
when both comparisons are identities.

## Layer 0: pseudo double categories

### 0.1 Data and axioms

A pseudo double category on a category `D` consists of the following.

- For objects `a b`, a type `Loose a b` of loose arrows.
- For `m : Loose a b`, `n : Loose c d`, `f : a ⟶ c`, `g : b ⟶ d`, a type `Cell m n f g`.
- Tight identity cells `cellId m : Cell m m (𝟙 a) (𝟙 b)` and tight composition `vcomp` as in the
  Conventions. These are unital and associative: for every choice of frame equalities the two
  sides of each law are equal cells.
- Loose identities `looseId a : Loose a a`, loose composition `m ⊙ n`, unit cells
  `unitCell f : Cell (looseId a) (looseId c) f f` for `f : a ⟶ c`, and loose composition of
  cells `hcomp α β : Cell (m ⊙ m') (n ⊙ n') f h` for `α : Cell m n f g`, `β : Cell m' n' g h`.
- Functoriality: `unitCell (𝟙 a) = cellId (looseId a)`, `unitCell` sends tight composites to
  tight composites, `hcomp (cellId m) (cellId m') = cellId (m ⊙ m')`, and the interchange law
  `hcomp (vcomp α α') (vcomp β β') = vcomp (hcomp α β) (hcomp α' β')`.
- Globular isomorphisms `associator m n p : (m ⊙ n) ⊙ p ≅ m ⊙ (n ⊙ p)`,
  `leftUnitor m : looseId a ⊙ m ≅ m`, `rightUnitor m : m ⊙ looseId b ≅ m`, each given as a pair
  of mutually inverse globular cells. They are natural with respect to all cells, not only
  globular ones: for `α : Cell m n f g` the square formed by `leftUnitor m`, `leftUnitor n`,
  `hcomp (unitCell f) α` and `α` commutes, and similarly for the other two.
- The pentagon and triangle identities for globular cells.

The class `PseudoDoubleCategoryStruct` carries the operations, with each coherence isomorphism
given by two cells (`leftUnitor`, `leftUnitorInv`, and so on), and `PseudoDoubleCategory`
extends it by the axioms as `Prop`-valued fields: `id_vcomp`, `vcomp_id`, `vcomp_assoc`,
`unitCell_id`, `unitCell_comp`, `hcomp_cellId`, `interchange`, the six inverse laws, the three
naturality laws `leftUnitor_naturality`, `rightUnitor_naturality`, `associator_naturality`,
`pentagon` and `triangle`. Every statement of this roadmap about a pseudo double category is
about this lawful class.

This is Shulman's definition [Sh, Definition 2.1] with the two categories `D₀`, `D₁` and the
functors between them unpacked. The printed text of [Sh, Definition 2.1] has `R(M ⊙ N) = RM`;
the correct equation is `R(M ⊙ N) = RN`.

**API.**

- Extensionality for cells in the frames: `Cell.congr` transporting a cell along equalities of
  its two frames, with lemmas showing that `vcomp` and `hcomp` do not depend on the equality
  proofs supplied and that transport commutes with both compositions. Every subsequent statement is
  phrased through `vcomp` with explicit frame equalities, never through `Cell.congr` applied to
  a composite.
- Globular cells: the type `Globular m n := Cell m n (𝟙 a) (𝟙 b)`, its identity and
  composition, and whiskering of a globular cell by a loose arrow on either side.
- Invertible cells: a cell `α : Cell m n f g` with `f`, `g` isomorphisms is invertible when it
  has a two-sided inverse `Cell n m f⁻¹ g⁻¹` for `vcomp`; inverses are unique; globular
  isomorphisms are the case of identity frames.
- Simp lemmas for the unit, associativity and interchange laws and for naturality of the three
  coherence isomorphisms against arbitrary cells.

**Checks.**

- In a grid of four cells, the two orders of pasting agree and have frames the two tight
  composites.
- `hcomp (unitCell f) (unitCell f)` corresponds to `unitCell f` under the unitors of
  `looseId a` and `looseId c`.
- `leftUnitor (looseId a)` and `rightUnitor (looseId a)` are equal globular cells.

*Needs:* Mathlib `Category`. *Reference:* [Sh, Definition 2.1]; [GP99, §1].

### 0.2 The category of loose arrows

Define the category `LooseArrow D` (written `D₁`): an object is a triple `(a, b, m)` with
`m : Loose a b`, and a morphism `(a, b, m) ⟶ (c, d, n)` is a triple `(f, g, α)` with
`α : Cell m n f g`, composed by `vcomp`. Define the functors

```text
src tgt : D₁ ⥤ D        srcTgt : D₁ ⥤ D × D        unit : D ⥤ D₁
comp : D₁ ×_D D₁ ⥤ D₁
```

where `D₁ ×_D D₁` is the category of composable pairs, defined directly as a structure and not
as a pullback in `Cat`. Prove `unit ⋙ src = 𝟭`, `unit ⋙ tgt = 𝟭` and the corresponding
equations for `comp` as equalities of functors that hold by `rfl` on objects and morphisms.
Show that the coherence isomorphisms are natural isomorphisms of functors into `D₁` whose
components are sent to identities by `src` and `tgt`.

Conversely, give the constructor `PseudoDoubleCategory.ofInternal` from categories `D₀`, `D₁`,
functors `src`, `tgt`, `unit`, `comp` and natural isomorphisms as in [Sh, Definition 2.1], and
prove that applying 0.2 to the result returns the input up to an isomorphism of categories over
`D₀ × D₀`.

**API.** The fiber `Fiber srcTgt (a, b)` is equivalent to the category of 0.3; morphisms of
`D₁` lying over `(f, g)` are the cells with frames `(f, g)`; `IsHomLift` instances for them.

**Checks.**

- A morphism of `D₁` is an isomorphism iff its two frames are isomorphisms and its cell is
  invertible in the sense of 0.1.
- For the terminal double category, `D₁` is the terminal category.

*Needs:* 0.1; Mathlib `Functor.IsHomLift`, `Functor.Fiber`. *Reference:* [Sh, Definition 2.1].

### 0.3 Hom-categories and the loose bicategory

For objects `a b`, the category `D(a, b)` (Lean `LooseHom a b`) has loose arrows as objects and
globular cells as morphisms. Loose composition is a functor
`D(a, b) × D(b, c) ⥤ D(a, c)`. Define the wrapper `LooseBicat D` and give it a Mathlib
`Bicategory` instance whose hom-categories are the `D(a, b)`, with whiskering by `hcomp` with
identity cells and with the associator and unitors of 0.1.

A pseudo double category is *flat* (`IsFlat`) when every `Cell m n f g` is a subsingleton. In a
flat double category every `D(a, b)` is thin (`Quiver.IsThin`), and `m ≤ n` abbreviates
`Nonempty (Globular m n)`.

**API.** Isomorphisms in `D(a, b)` are the globular isomorphisms; adjunctions and equivalences
between loose arrows are those of `LooseBicat D` (Mathlib `Bicategory.Adjunction`,
`Bicategory.Equivalence`); the bicategorical coherence tactic applies to equations of globular
cells.

**Checks.**

- `LooseBicat D` is `Bicategory.Strict` when the coherence isomorphisms of `D` are identity
  cells.
- In a flat double category any two parallel globular isomorphisms are equal, and every diagram
  of cells with fixed boundary commutes.

*Needs:* 0.1, 0.2; Mathlib `Bicategory`. *Reference:* [Sh, §2].

### 0.4 Duals, products and the terminal double category

Construct, with their coherence data:

- the tight opposite `Dᵗᵒᵖ`, reversing tight arrows and the tight direction of cells;
- the loose opposite `Dˡᵒᵖ`, with `Loose a b` replaced by `Loose b a` and the loose direction of
  cells reversed;
- the product `D × E` of two pseudo double categories;
- the terminal double category on `Discrete PUnit`.

**API.** `(Dᵗᵒᵖ)ᵗᵒᵖ`, `(Dˡᵒᵖ)ˡᵒᵖ` and the commutation of the two duals, as isomorphisms of double
categories (1.1); projections and pairing for the product; `LooseBicat (Dˡᵒᵖ)` is the opposite
bicategory of `LooseBicat D` in the sense of Mathlib's `Bicategory.Opposites`;
`LooseArrow (D × E)` is the product of the two categories of loose arrows.

**Checks.**

- A cell `Cell m n f g` of `D` is a cell with boundary `(n, m, f, g)` in `Dᵗᵒᵖ` and with
  boundary `(m, n, g, f)` in `Dˡᵒᵖ`, each read in the opposite categories.

*Needs:* 0.1–0.3; Mathlib `Bicategory.Opposites`, `Bicategory.Product`.

### 0.5 Strict double categories and monoidal categories

Show that a strict double category in the sense of MatesDoubleCategories M1.1, with one of its
two edge categories designated tight, gives a pseudo double category whose coherence
isomorphisms are identity cells, and that every pseudo double category with identity coherence
cells arises this way. Show that a monoidal category `C` is the same as a pseudo double
category on `Discrete PUnit`: loose arrows are objects of `C`, cells are morphisms, `⊙` is the
tensor product. The tight category must be discrete: on a one-object category with a
non-identity endomorphism the cells with that frame are additional data.

**API.** The comparison is functorial: strict double functors of MatesDoubleCategories M1.1
give strict double functors in the sense of 1.1, and lax monoidal functors correspond to lax
double functors between the associated double categories.

**Checks.**

- For the double category of commutative squares of a category `C`, the loose bicategory is
  `LocallyDiscrete C` up to the evident strict equivalence.
- Under the monoidal correspondence, `LooseBicat` is Mathlib's `Bicategory` on a single object
  with endomorphism category `C`.

*Needs:* 0.1–0.3; [MatesDoubleCategories](../MatesDoubleCategories/README.md) M1.1; Mathlib
`MonoidalCategory`, `MonoidalSingleObj`. *Reference:* [Sh, §2].

### Examples

- The terminal double category.
- The double category of commutative squares in a category.
- The double category on `Discrete PUnit` of a monoidal category.

### Dependencies

Mathlib `Category`, `Bicategory`, `Bicategory.Strict`, `Bicategory.Opposites`,
`Bicategory.Product`, `MonoidalCategory`, `Functor.Fiber`; MatesDoubleCategories M1.1.

## Layer 1: double functors and transformations

### 1.1 Lax, oplax and pseudo double functors

A lax double functor `F : D ⥤ E` consists of a functor on tight categories, maps of loose
arrows `Loose a b → Loose (F a) (F b)` and of cells preserving frames, strictly compatible with
tight identities and composition of cells, together with globular comparison cells

```text
mapComp m n : F m ⊙ F n ⇒ F (m ⊙ n)        mapUnit a : U_{F a} ⇒ F (U_a)
```

natural in all cells and satisfying the associativity and two unit axioms of a lax monoidal
functor. An oplax double functor has the comparison cells reversed. A pseudo double functor is
a lax one whose comparison cells are invertible; give the constructors from lax and from oplax
data with invertible comparisons and show that they agree. `Normal` means `mapUnit` is
invertible, `Strict` means both comparisons are identity cells.

**API.**

- Identity and composition for each of the four strengths, with the category laws as equalities
  after extensionality.
- The induced functor `LooseArrow D ⥤ LooseArrow E`, commuting with `src` and `tgt` on the
  nose, and the induced functors `D(a, b) ⥤ E(F a, F b)`.
- Isomorphisms of double categories: strict double functors with a strict two-sided inverse.
- A lax double functor preserves invertible cells; a pseudo double functor preserves globular
  isomorphisms and adjunctions and equivalences between loose arrows.

**Checks.**

- The identity functor of a category with pullbacks induces a normal oplax double functor
  between span double categories built with two different choices of pullback, and it is
  pseudo (4.2).
- A lax monoidal functor that is not strong gives a lax double functor that is not pseudo.

*Needs:* Layer 0. *Reference:* [Sh, Definition 6.1]; [GP99, §§1, 7].

### 1.2 Tight transformations

For lax double functors `F G : D ⥤ E`, a tight transformation `τ : F ⟶ G` is a natural
transformation of the underlying functors of tight categories together with, for each loose
`m : a ⇸ b`, a cell `τ m : Cell (F m) (G m) (τ a) (τ b)`, natural in cells and compatible with
`mapComp` and `mapUnit`:

```text
vcomp (mapComp_F m n) (τ (m ⊙ n)) = vcomp (hcomp (τ m) (τ n)) (mapComp_G m n)
vcomp (mapUnit_F a) (τ (U_a))     = vcomp (unitCell (τ a)) (mapUnit_G a).
```

The same definition is used between oplax double functors, with the comparison cells reversed.

**API.** Identity, composition, whiskering by a double functor on either side, the interchange
law, extensionality; a tight transformation is an isomorphism iff every `τ a` is an isomorphism
and every `τ m` is an invertible cell; the induced natural transformation between the functors
`LooseArrow D ⥤ LooseArrow E`.

*Needs:* 1.1. *Reference:* [Sh, Definition 6.15].

### 1.3 The 2-categories of double categories

Bundle pseudo double categories as `DblCat`. Give `DblCat` a Mathlib `Bicategory` instance with
pseudo double functors as 1-cells and tight transformations as 2-cells, and prove
`Bicategory.Strict`. Do the same with lax double functors (`DblCatLax`) and with oplax double
functors (`DblCatOplax`). Construct the strict pseudofunctors from `DblCat` to each of these and
the 2-functors

```text
tight : DblCat ⥤ Cat        looseArrow : DblCat ⥤ Cat
```

sending `D` to its tight category and to `D₁`.

**API.** Finite products in `DblCat`: the terminal double category and `D × E` of 0.4 have the
universal property with respect to pseudo double functors and tight transformations, as an
isomorphism of hom-categories; the diagonal `Δ : D ⥤ D × D` and the functor to the terminal
double category are strict.

**Checks.**

- Restricted to double categories on `Discrete PUnit`, `DblCatLax` is the 2-category of monoidal
  categories, lax monoidal functors and monoidal natural transformations.

*Needs:* 1.1, 1.2; Mathlib `Bicategory.Strict`, `Cat`. *Reference:* [Sh, Proposition 6.17 and
the paragraph after it].

### 1.4 Adjunctions and equivalences of double categories

An adjunction `F ⊣ G` in `DblCat` is an adjunction in the Mathlib bicategory of 1.3. Prove the
unpacked form: it is a pair of ordinary adjunctions `F₀ ⊣ G₀` on tight categories and
`F₁ ⊣ G₁` on categories of loose arrows, whose units and counits are carried to one another by
`src` and `tgt`, and whose units and counits are tight transformations. Define an
*oplax–lax adjunction* between an oplax double functor `F : D ⥤ E` and a lax double functor
`G : E ⥤ D` by the same unpacked data, with the comparison cells of `F` and `G` required to be
mates of one another under `F₁ ⊣ G₁`, and prove doctrinal adjunction: a pseudo double functor
`G` whose functors `G₀` and `G₁` have left adjoints compatible with `src` and `tgt` has an oplax
left adjoint, and that left adjoint is pseudo iff the mates of the comparison cells of `G` are
invertible.

An equivalence of double categories is an equivalence in `DblCat`. Prove that a pseudo double
functor `F` is part of an equivalence iff its functors `F₀` on tight categories and `F₁` on
categories of loose arrows are part of equivalences of categories whose inverse functors, units
and counits are carried to one another by `src` and `tgt`; this is the unpacked form of
[Sh, Theorem 7.8]. The criterion by hom-categories needs restrictions along isomorphisms and is
3.5.

**Checks.**

- For categories with pullbacks, an adjunction `L ⊣ R` with `L` preserving pullbacks induces an
  adjunction of span double categories (4.2) in `DblCat`.
- For the terminal double category `1`, the diagonal `1 ⥤ 1 × 1` is an isomorphism of double
  categories, and its inverse is both a left and a right adjoint of it in `DblCat`.

*Needs:* 1.3; Mathlib `Bicategory.Adjunction`, `CategoryTheory.Adjunction`,
`CategoryTheory.mateEquiv`. *Reference:* [GP04, §3] for oplax–lax adjunctions and
[GP04, §4.1 and Theorem 4.3] for adjunctions between pseudo double functors;
[Sh, Theorem 7.8 and §8].

### 1.5 Action on loose bicategories

A lax, oplax or pseudo double functor induces a lax functor, oplax functor or pseudofunctor
`LooseBicat D ⥤ LooseBicat E` in Mathlib's sense. A tight transformation whose components
`τ a` are identities induces an icon-like family of 2-cells, natural in globular cells; state
and prove this only in that case.

*Needs:* 1.1, 1.2, 0.3; Mathlib `LaxFunctor`, `OplaxFunctor`, `Pseudofunctor`. *Reference:*
[Sh, Remark 6.21].

### Examples

- The pseudo double functor between span double categories induced by a pullback-preserving
  functor, and the oplax one induced by an arbitrary functor (4.2).
- The strict double functor from commutative squares in `Type` to relations sending a function
  to its graph (4.1).

### Dependencies

Layer 0; Mathlib `Bicategory.Strict`, `Bicategory.Adjunction`, `LaxFunctor`, `OplaxFunctor`,
`Pseudofunctor`, `mateEquiv`.

## Layer 2: companions and conjoints

### 2.1 Definitions

A *companion* of a tight arrow `f : a ⟶ b` is a loose arrow `f_! : a ⇸ b` with cells

```text
counit : Cell f_! (U_b) f (𝟙 b)        unit : Cell (U_a) f_! (𝟙 a) f
```

such that `vcomp unit counit = unitCell f`, and such that `hcomp unit counit`, composed with
the inverse left unitor of `f_!` above and the right unitor of `f_!` below, is `cellId f_!`.
A *conjoint* of `f` is a loose arrow `f^* : b ⇸ a` with cells

```text
counit : Cell f^* (U_b) (𝟙 b) f        unit : Cell (U_a) f^* f (𝟙 a)
```

such that `vcomp unit counit = unitCell f`, and such that `hcomp counit unit`, composed with
the inverse right unitor of `f^*` above and the left unitor of `f^*` below, is `cellId f^*`.
`Companion f` and `Conjoint f` are structures carrying this data; `HasCompanions D` and
`HasConjoints D` assert that every tight arrow has one.

A conjoint of `f` in `D` is the same as a companion of `f` in `Dˡᵒᵖ`, and the same as a
companion of `f` regarded as an arrow of the opposite category in `Dᵗᵒᵖ`. Prove both
identifications as equivalences of types, and use them to obtain every statement about
conjoints from the corresponding statement about companions.

**Checks.**

- In commutative squares of a category, every tight arrow is its own companion, and a tight
  arrow has a conjoint iff it is an isomorphism.
- `looseId a` with unit cells is a companion and a conjoint of `𝟙 a`.

*Needs:* Layer 0. *Reference:* [Sh, Theorem 4.1(iii), equations (4.2)–(4.4)]; [GP04, §1.2].

### 2.2 Uniqueness and functoriality

Any two companions of `f` are isomorphic by a unique globular isomorphism commuting with units
and counits. If `f` and `g` have companions then `f_! ⊙ g_!` is a companion of `f ≫ g`. With
chosen companions, `f ↦ f_!` is a pseudofunctor `LocallyDiscrete D ⥤ LooseBicat D` that is the
identity on objects, and `f ↦ f^*` is a pseudofunctor from the opposite. Verify the
pseudofunctor coherence laws; [Sh, Proposition 4.16] states the result without proof.

**API.** `Companion.id`, `Companion.comp`, `Companion.uniqueUpToIso`, and for an equality
`f = g` the transport of a companion; the same for conjoints; the companion of an isomorphism
`e` is an adjoint equivalence in `LooseBicat D` with inverse the companion of `e⁻¹`, and it is
also a conjoint of `e⁻¹`.

**Checks.**

- For three composable tight arrows `f`, `g`, `h`, the two globular isomorphisms
  `(f ≫ g ≫ h)_! ≅ (f_! ⊙ g_!) ⊙ h_!` built from the comparisons, one through `(f ≫ g)_!` and
  one through `(g ≫ h)_!` followed by the inverse associator, are equal.
- The comparison for `𝟙 a ≫ f` agrees with the left unitor.
- In `RelDbl` (4.1) the comparison is the equivalence of `fun x z => g (f x) = z` with
  `fun x z => ∃ y, f x = y ∧ g y = z`.

*Needs:* 2.1; Mathlib `LocallyDiscrete`, `Pseudofunctor`. *Reference:* [Sh, Proposition 4.16].

### 2.3 The adjunction between companion and conjoint

If `f` has a companion and a conjoint then `f_! ⊣ f^*` in `LooseBicat D`, with unit
`hcomp unit_! unit^*` precomposed with a unitor and counit `hcomp counit^* counit_!`
postcomposed with a unitor. Conversely, given a companion `f_!` and a right adjoint `r` of
`f_!` in `LooseBicat D`, `r` is a conjoint of `f`; and given a conjoint and a left adjoint of
it, the left adjoint is a companion. So any two of the three pieces of data determine the
third.

**API.** For `h : z ⟶ w` with companion and conjoint, the adjunctions of functors

```text
(− ⊙ h_!) ⊣ (− ⊙ h^*) : D(x, z) ⇄ D(x, w)        (h^* ⊙ −) ⊣ (h_! ⊙ −) : D(z, y) ⇄ D(w, y)
```

*Needs:* 2.1, 2.2, 0.3; Mathlib `Bicategory.Adjunction`. *Reference:* [Sh, Proposition 5.3].

### 2.4 Sliding

Let `f : a ⟶ c` and `g : b ⟶ d` have companions and conjoints, `m : a ⇸ b`, `n : c ⇸ d`.
Construct bijections, natural in `m` and `n` with respect to globular cells, between

```text
Cell m n f g  ≃  Globular (m ⊙ g_!) (f_! ⊙ n)
              ≃  Globular m (f_! ⊙ n ⊙ g^*)
              ≃  Globular (f^* ⊙ m ⊙ g_!) n
              ≃  Globular (f^* ⊙ m) (n ⊙ g^*).
```

Prove that they are compatible with tight composition of cells (which corresponds to pasting
using 2.2) and with loose composition of cells. For adjunctions `m ⊣ m'` and `n ⊣ n'` between
loose arrows, with `m' : b ⇸ a` and `n' : d ⇸ c`, prove the framed mate correspondence between
cells `Cell m n f g` and globular cells `n' ⊙ f^* ⇒ g^* ⊙ m'` in `D(d, a)`: it is the fourth
bijection above followed by the mate bijection for `m ⊣ m'` and `n ⊣ n'`. For `f` and `g`
identities it is the bijection between globular cells `m ⇒ n` and `n' ⇒ m'`.

**Checks.**

- Under the first bijection, `unitCell f` corresponds to the unitor isomorphism
  `U_a ⊙ f_! ≅ f_! ⊙ U_c`.
- For `m = U_a`, `n = U_c` and `g = f`, the second bijection sends `unitCell f` to the unit
  of `f_! ⊣ f^*` up to unitors.

*Needs:* 2.1–2.3. *Reference:* [Sh, Proposition 5.5 and Appendix C].

### 2.5 Preservation by double functors

A normal lax double functor `F` sends a companion of `f` to a companion of `F f`, with unit and
counit the images of the unit and counit composed with `mapUnit` and its inverse; likewise for
conjoints and for normal oplax double functors. A tight transformation between normal lax
double functors is compatible with these companions: its cell at `f_!` corresponds under 2.4 to
the naturality square of `τ` at `f`.

**Checks.**

- A lax double functor that is not normal need not preserve companions: the lax monoidal
  functor from the terminal monoidal category picking a non-unit monoid.

*Needs:* 2.1, 1.1, 1.2. *Reference:* [Sh, §6, the paragraph after Example 6.4].

### Examples

- In relations between types (4.1), the companion of a function is its graph and the conjoint
  is the opposite of its graph.
- In spans (4.2), the companion of `f : a ⟶ b` is the span `a ← a → b` with legs `𝟙 a` and
  `f`, and the conjoint is `b ← a → a`.

### Dependencies

Layers 0 and 1; Mathlib `Bicategory.Adjunction`, `LocallyDiscrete`, `Pseudofunctor`.

## Layer 3: restrictions, extensions and equipments

### 3.1 Cartesian and opcartesian cells

A cell `α : Cell m n f g` is *cartesian* when the corresponding morphism of `D₁` is strongly
cartesian for `srcTgt : D₁ ⥤ D × D` in the sense of Mathlib's `IsStronglyCartesian`: every cell
`Cell p n (h ≫ f) (k ≫ g)` factors as `vcomp φ α` for a unique `φ : Cell p m h k`. It is
*opcartesian* when the morphism is strongly cocartesian. A *restriction* of `n` along `(f, g)`
is a loose arrow with a cartesian cell to `n` with frames `(f, g)`; an *extension* of `m` along
`(f, g)` is a loose arrow with an opcartesian cell from `m`. Package these as structures
`Restriction f n g` and `Extension f m g` carrying the factorization as data.

**API.** Cartesian cells compose, are stable under invertible cells, and an invertible cell is
cartesian; restrictions are unique up to unique globular isomorphism; a restriction along
`(𝟙, 𝟙)` is a globular isomorphism; restriction along `(h ≫ f, k ≫ g)` is the restriction along
`(h, k)` of the restriction along `(f, g)`. All of these are obtained from Mathlib's lemmas for
`IsStronglyCartesian` through 0.2, and dually for extensions through the tight opposite.

**Checks.**

- The counit cell of a companion is cartesian and its unit cell is opcartesian; the same holds
  for a conjoint.
- A cartesian cell with invertible frames is an invertible cell.

*Needs:* 0.2, 2.1; Mathlib `Functor.IsStronglyCartesian`, `Functor.IsStronglyCocartesian`.
*Reference:* [Sh, §4, before Theorem 4.1].

### 3.2 The characterization of equipments

**Main theorem.** For a pseudo double category `D` the following are equivalent.

1. `srcTgt : D₁ ⥤ D × D` is a fibration (`Functor.IsFibered`).
2. `srcTgt` is an opfibration, that is, the opposite functor is a fibration.
3. Every tight arrow has a companion and a conjoint.

Under 3, the cell obtained from `hcomp (hcomp counit_f (cellId n)) counit_g` by composing with
unitors is a cartesian cell `Cell (f_! ⊙ n ⊙ g^*) n f g`, and the cell obtained from
`hcomp (hcomp unit_f (cellId m)) unit_g` is an opcartesian cell
`Cell m (f^* ⊙ m ⊙ g_!) f g`. Under 1, the restriction of `U_c` along `(f, 𝟙 c)` is a companion
of `f` and the restriction along `(𝟙 c, f)` is a conjoint. The implication from 2 to 3 is the
implication from 1 to 3 applied to `Dᵗᵒᵖ`; write it out, since the source leaves it to duality.

`IsEquipment D` is the class asserting 3, as the conjunction of `HasCompanions` and
`HasConjoints`; the theorem supplies `IsFibered srcTgt` and its dual as instances. In
`Suggested.lean` the equivalences of 3 with 1 and with 2 are
`isEquipment_iff_isFibered_srcTgt` and `isEquipment_iff_isFibered_srcTgt_op`, and the two
formulas are `exists_restriction_of_companion_of_conjoint` and
`exists_extension_of_conjoint_of_companion`.

**API.** `restrict f n g : Loose a b`, `extend f m g : Loose c d` defined by the two formulas
with chosen companions and conjoints, their cartesian and opcartesian cells, and the
isomorphisms

```text
f_! ≅ restrict f (U_c) (𝟙 c) ≅ extend (𝟙 a) (U_a) f
f^* ≅ restrict (𝟙 c) (U_c) f ≅ extend f (U_a) (𝟙 a).
```

**Checks.**

- Commutative squares in a category `C` form an equipment iff `C` is a groupoid.
- The double category on `Discrete PUnit` of a monoidal category is an equipment.
- `Dᵗᵒᵖ` and `Dˡᵒᵖ` are equipments when `D` is, with companions and conjoints exchanged in
  `Dˡᵒᵖ` and with restrictions and extensions exchanged in `Dᵗᵒᵖ`.

*Needs:* 3.1, Layer 2; Mathlib `Functor.IsFibered`,
`Functor.IsFibered.of_exists_isStronglyCartesian`.
*Reference:* [Sh, Theorem 4.1, Definition 4.8, equations (4.9)–(4.12)]. In the Theory and
Applications of Categories version the definition is numbered 4.2 and the equations (10)–(13).

### 3.3 The calculus of restriction and extension

In an equipment prove, as globular isomorphisms natural in the loose arrows:

- `restrict f (m ⊙ n) g ≅ restrict f m (𝟙) ⊙ restrict (𝟙) n g` and the same for extensions;
- restriction along `(h ≫ f, k ≫ g)` is iterated restriction, compatibly with 2.2, and the same
  for extensions;
- for a tight arrow `f : a ⟶ b`, the *kernel* `f_! ⊙ f^* : a ⇸ a` is the restriction of `U_b`
  along `(f, f)` and the *cokernel* `f^* ⊙ f_! : b ⇸ b` is the extension of `U_a` along
  `(f, f)`. The arrow `f` is an *inclusion* when the unit `U_a ⇒ f_! ⊙ f^*` is invertible and a
  *cover* when the counit `f^* ⊙ f_! ⇒ U_b` is invertible.

**API.** Inclusions and covers are closed under composition and contain the isomorphisms; `f`
is an inclusion iff `unitCell f` is cartesian, and a cover iff `unitCell f` is opcartesian; `f`
is an inclusion iff the functor `− ⊙ f_!` is fully faithful on each `D(x, a)`.

**Checks.**

- In relations between types, inclusions are the injective functions and covers the surjective
  ones.
- In spans, covers are the isomorphisms and inclusions are the monomorphisms.

*Needs:* 3.2. *Reference:* [Sh, Corollary 4.13]; [HN, Definition 3.1.3];
[La22, Definition 2.4].

### 3.4 Substitution and quantification along tight arrows

In an equipment, for `f : a ⟶ c` and `g : b ⟶ d`, restriction and extension are functors

```text
(f, g)^* : D(c, d) ⥤ D(a, b)        ∐_{f,g} : D(a, b) ⥤ D(c, d)
```

with `∐_{f,g} ⊣ (f, g)^*`. Prove that the adjunction is the composite of the adjunctions of
2.3, that `(f, g) ↦ (f, g)^*` is a pseudofunctor `LocallyDiscrete (D × D)ᵒᵖ ⥤ Cat` and
`(f, g) ↦ ∐_{f,g}` a pseudofunctor `LocallyDiscrete (D × D) ⥤ Cat`, and that the first is the
pseudofunctor of fibers of the fibration `srcTgt` under the equivalence of 0.2. Hom-sets across
a pair of tight arrows are computed by either functor:
`Cell m n f g ≃ (m ⟶ (f, g)^* n) ≃ (∐_{f,g} m ⟶ n)`.

For a commutative square of tight arrows in each coordinate,

```text
        h                    k
   a' ────→ a           b' ────→ b
   │        │           │        │
 f │        │ p       g │        │ q
   ↓        ↓           ↓        ↓
   x' ────→ x           y' ────→ y
        u                    v
```

construct the canonical Beck–Chevalley comparison
`∐_{f,g} ((h, k)^* m) ⟶ (u, v)^* (∐_{p,q} m)` for `m : a ⇸ b` as the mate of the
pseudofunctoriality isomorphism. Prove that under the formulas `∐_{f,g} n ≅ f^* ⊙ n ⊙ g_!` and
`(h, k)^* m ≅ h_! ⊙ m ⊙ k^*` of 3.2 it is the loose composite of the comparison cell
`f^* ⊙ h_! ⇒ u_! ⊙ p^*` of the first square, the identity of `m`, and the comparison cell
`k^* ⊙ g_! ⇒ q_! ⊙ v^*` of the second square (2.4). This roadmap constructs
the comparison; conditions under which it is invertible are the subject of
CartesianDoubleCategories Layer 3.

**Checks.**

- In relations between types, `(f, g)^* S = {(x, y) | S (f x) (g y)}` and
  `∐_{f,g} R = {(z, w) | ∃ x y, f x = z ∧ g y = w ∧ R x y}`.
- `∐_{𝟙,𝟙}` and `(𝟙, 𝟙)^*` are naturally isomorphic to the identity functor.

*Needs:* 3.2, 3.3, 2.3; Mathlib `Adjunction.comp`, `mateEquiv`, `Pseudofunctor`.
*Reference:* [Sh, Theorem 4.1 and §5]; Lambert, [La26, Discussion 5.4].

### 3.5 Double functors between equipments

A lax double functor between equipments preserves cartesian cells, and an oplax one preserves
opcartesian cells; a pseudo double functor preserves both, and therefore commutes with
restriction and extension up to canonical isomorphism. Give the proof for oplax functors in
full; the source treats it by duality. A lax functor has comparison cells
`F (restrict f n g) ≅ restrict (F f) (F n) (F g)`, by uniqueness of restrictions (3.1), and
these are natural and compatible with 3.3; normality is used only for the compatibility with
2.5.

If `D` and `E` are equivalent in `DblCat` (1.4), `E` is an equipment and every tight
isomorphism of `D` has a companion, then `D` is an equipment. Proof: with `F : D ⥤ E`,
`G : E ⥤ D` and the tight transformation `η : 𝟭 ≅ F ⋙ G` of the equivalence, a tight arrow
`f : a ⟶ b` of `D` is `η_a ≫ G (F f) ≫ η_b⁻¹`; `G` sends a companion of `F f` to a companion of
`G (F f)` (2.5), the two isomorphisms have companions by hypothesis, and companions compose
(2.2). Conjoints follow in the same way, since a companion of an isomorphism `e` is a conjoint
of `e⁻¹` (2.2). The hypothesis on tight isomorphisms is needed (first Check). A pseudo double
functor `F : D ⥤ E` between equipments is part of an equivalence (1.4) iff its tight functor is
an equivalence of categories and each `D(a, b) ⥤ E(F a, F b)` is an equivalence
[Sh, Corollary 7.9, with Propositions 7.5 and 7.7]; both implications use restriction along
isomorphisms, and neither implication holds for arbitrary pseudo double categories.

Define the sub-2-categories of `DblCat`, `DblCatLax` and `DblCatOplax` on the equipments.

**Checks.**

- The equipment property is not invariant under equivalence. Let `D` have two objects `a`, `a'`,
  exactly one tight arrow between any two objects, the loose arrows `U_a` and `U_{a'}` only, and
  exactly one cell `Cell U_x U_y f f` for each tight arrow `f : x ⟶ y`. Then `D` is a strict
  double category equivalent in `DblCat` to the terminal double category, which is an
  equipment, and `D` is not an equipment: the tight isomorphism `a ⟶ a'` has no companion,
  since there is no loose arrow from `a` to `a'`.
- A pseudo double functor between equipments is a morphism of fibrations and of opfibrations
  from `srcTgt` to `srcTgt`.

*Needs:* 3.2, 1.1, 1.4, 2.5. *Reference:* [Sh, Proposition 6.8, Definitions 6.14–6.16,
Proposition 6.17, Theorem 7.8, Corollary 7.9]. In the Theory and Applications of Categories
version Proposition 6.8 is numbered 6.4.

### 3.6 Proarrow equipments

A *proarrow equipment* in the sense of [Sh, Definition C.1] (Axioms 2–4 of [Wo]; [Wo] also asks
that `M` be biclosed) is a pseudofunctor `K ⥤ M` of bicategories that is
the identity on objects, locally fully faithful, and sends every 1-cell to a 1-cell with a
right adjoint. From an equipment `D` construct the strict bicategory `K` with the objects and
tight arrows of `D` and with 2-cells `f ⟶ g` the globular cells `f_! ⇒ g_!`, and show that
`K ⥤ LooseBicat D` is a proarrow equipment. Conversely, from a proarrow equipment with `K`
strict construct an equipment whose cells `Cell m n f g` are the 2-cells
`m ⊙ g_! ⟶ f_! ⊙ n` of `M`. Prove the axioms of 0.1 for it, including associativity of tight
composition of cells and interchange. Prove the two round trips. Starting from an equipment
`D`, the equipment constructed from `K ⥤ LooseBicat D` is isomorphic to `D` by an isomorphism
of double categories that is the identity on objects and tight arrows. Starting from a proarrow
equipment `K ⥤ M` with `K` strict and with constructed equipment `D'`, there are pseudofunctors
from the tight 2-category of `D'` to `K` and from `LooseBicat D'` to `M`, each the identity on
objects and on 1-cells and bijective on 2-cells. This last condition, a pseudofunctor that is
the identity on objects and an isomorphism on each hom-category, is the comparison of
bicategories used in this roadmap; it is stated in these terms wherever it occurs, and no
general notion of biequivalence is needed. The source asserts that the two constructions are
inverse up to isomorphism and gives only a sketch of the converse construction.

Define the *tight 2-category* of an equipment to be `K`. It is locally discrete exactly when
`unit : D ⥤ D₁` is full on cells between unit loose arrows with given frames; this condition is
studied as unit-purity in CartesianDoubleCategories 2.3.

**Checks.**

- For profunctors (4.4), cells `U_C ⇒ U_D` with frames `(F, G)` correspond bijectively to
  natural transformations between `F` and `G`, in the same direction for all `F` and `G`, so
  the tight 2-category is isomorphic to the 2-category of categories, functors and natural
  transformations or to its dual on 2-cells.
- For relations between types, the tight 2-category is locally discrete.

*Needs:* 3.2, 2.2–2.4; Mathlib `Pseudofunctor`, `Bicategory.Strict`. *Reference:*
[Sh, Definition C.1, Propositions C.2 and C.3]; [Wo].

### Examples

- Restriction and extension in relations, spans, cospans and profunctors, computed in Layer 4.
- The double category of commutative squares of a groupoid is an equipment in which every
  restriction is an isomorphism.

### Dependencies

Layers 0–2; Mathlib `Functor.IsFibered`, `IsStronglyCartesian`, `IsStronglyCocartesian`,
`Adjunction.comp`, `mateEquiv`, `Pseudofunctor`.

## Layer 4: examples

### 4.1 Relations between types

`RelDbl.{u}`: the tight category is `Type u`; `Loose X Y` is `X → Y → Prop`; a cell with
boundary `(R, S, f, g)` is a proof of `∀ x y, R x y → S (f x) (g y)`; loose composition is
relational composition and the loose identity is equality. It is flat, its coherence
isomorphisms exist by propositional reasoning, and it is an equipment with companion
`fun x y => f x = y` and conjoint `fun y x => f x = y`.

**API.** `LooseBicat RelDbl` has as its hom-preorders the pointwise order on relations; the
category obtained from it by identifying isomorphic 1-cells is Mathlib's `RelCat`, and the
companion pseudofunctor of 2.2 induces `RelCat.graphFunctor`; `RelDblˡᵒᵖ ≅ RelDbl` by
`Function.swap`, an isomorphism of double categories that is the identity on tight arrows.

**Checks.**

- `f_! ⊙ f^*` is `fun x x' => f x = f x'` and `f^* ⊙ f_!` is `fun y y' => y = y' ∧ y ∈ Set.range f`.
- The formulas of 3.4 for `(f, g)^*` and `∐_{f,g}`.

*Needs:* Layers 0–3; Mathlib `RelCat`, `Relation.Comp`.

### 4.2 Spans

For a category `C` with pullbacks, `SpanDbl C`: the tight category is `C`; a loose arrow
`a ⇸ b` is a span `a ← s → b`; a cell with frames `(f, g)` is a morphism of apexes commuting
with the legs and the frames; loose composition is by pullback. It is an equipment:
restriction along `(f, g)` is the limit of the evident diagram, extension is composition of the
legs with `f` and `g`.

**API.** `LooseBicat (SpanDbl C)` is compared with Mathlib's `SpanBicat C ⊤ ⊤`
(`Bicategory/Span/Basic.lean`) by a pseudofunctor that is bijective on objects, sending `a` to
the object of `SpanBicat C ⊤ ⊤` with underlying object `a`, and an isomorphism on each
hom-category; the
construction is built through the projection and lifting API of that file
(`πₗ`, `πᵣ`, `compLift`, `isLimitCompPullbackCone`), so that it does not depend on how
pullbacks are chosen. A functor `F : C ⥤ C'` induces a normal oplax double functor, pseudo iff
`F` preserves pullbacks; a natural transformation induces a tight transformation; this is a
2-functor from categories with pullbacks to `DblCatOplax`.

**Checks.**

- The comparison cell `f^* ⊙ h_! ⇒ u_! ⊙ p^*` of 3.4 for a commutative square in `C` is
  invertible iff the square is a pullback.
- `SpanDbl (Type u)` is not flat: the span `PUnit ← Bool → PUnit` has four globular
  endomorphisms, the four functions `Bool → Bool`. The span `Bool ← Bool × Bool → Bool` given
  by the two projections has only the identity.
- Adjunctions in `LooseBicat (SpanDbl (Type u))` are, up to isomorphism, the pairs
  `f_! ⊣ f^*`.

*Needs:* Layers 0–3; Mathlib `SpanBicat`, `HasPullbacks`. *Reference:* [Sh, Examples 2.4,
4.15, 5.6(ii), 6.4, 6.20]. In the Theory and Applications of Categories version the first is
Example 2.3.

### 4.3 Cospans

For a category `C` with pushouts, `CospanDbl C` is defined directly, with loose arrows the
cospans `a → s ← b` and loose composition by pushout, and is proved isomorphic to the tight
opposite of `SpanDbl Cᵒᵖ`. It is an equipment; the companion of `f : a ⟶ b` is the cospan with
legs `f` and `𝟙 b`. Extension is by pushout along the frames and restriction is precomposition
of the legs.

**Checks.**

- In `CospanDbl (Type u)`, the loose composite of the cospans `X → X ⊔ Y ← Y` and
  `Y → Y ⊔ Z ← Z` given by coproduct inclusions has apex isomorphic to `X ⊔ Y ⊔ Z`.

*Needs:* 4.2, 0.4; Mathlib `HasPushouts`. *Reference:* Niefield, [Ni, Example 2.7 and §3].

### 4.4 Profunctors

`ProfDbl.{u}`: the tight category is `Cat.{u, u}`; loose arrows are Mathlib profunctors with
values in `Type u`; globular cells are natural transformations; a cell with frames `(F, G)`
from `P` to `Q` is a natural transformation `P ⟶ Q.whiskerLeft₂ F G`; loose composition is
`Profunctor.comp`, and the coherence isomorphisms are `Profunctor.associator`,
`Profunctor.leftUnitor`, `Profunctor.rightUnitor`. Its loose bicategory is Mathlib's
`ProfCat.{u, u}`. Fix the orientation of loose arrows so that `Loose C D` is
`Profunctor.{u} C D` and `⊙` is `Profunctor.comp` in the order of its arguments, and record in
the docstring which of `Functor.toProfunctor` and `Functor.toProfunctorRev` is then the
companion and which the conjoint. It is an equipment and is not flat.

**Checks.**

- The companion and conjoint of the identity functor are both `Profunctor.id`.
- For a functor `F`, the unit `U ⇒ F_! ⊙ F^*` is invertible iff `F` is fully faithful.
- `ProfDbl` is not flat: the globular endomorphisms of `Profunctor.id` on the one-object
  category of a monoid `M` are the central elements of `M`, so there is more than one exactly
  when the centre of `M` is nontrivial, as for `M = ℕ`.

*Needs:* Layers 0–3; Mathlib `Profunctor`, `Profunctor.comp`, `ProfCat`. *Reference:*
[Sh, Examples 2.6, 4.15]. In the Theory and Applications of Categories version the first is
Example 2.5.

### Examples

- The graph double functor from commutative squares in `Type u` to `RelDbl`.
- The pseudo double functor `SpanDbl (Type u) ⥤ RelDbl` sending a span to the relation
  `fun x y => ∃ s, l s = x ∧ r s = y`; it is pseudo, and it is the left adjoint of an oplax–lax
  adjunction (1.4) whose right adjoint sends a relation `R` to the span
  `X ← {p : X × Y // R p.1 p.2} → Y`.

### Dependencies

Layers 0–3; Mathlib `RelCat`, `SpanBicat`, `Profunctor`, `ProfCat`, `HasPullbacks`,
`HasPushouts`.

## Downstream consumers

- [CartesianDoubleCategories](../CartesianDoubleCategories/README.md) uses `DblCat` and
  adjunctions in it (1.3, 1.4), products of double categories (0.4), the equipment calculus
  (3.2–3.4) and the Beck–Chevalley comparison of 3.4.
- [DoubleCategoriesOfRelations](../DoubleCategoriesOfRelations/README.md) uses flatness (0.3),
  the loose bicategory, companions and conjoints, inclusions and covers (3.3), and `RelDbl` as
  its first model.
- [DoubleCategoricalQuantification](../DoubleCategoricalQuantification/README.md) uses the
  functors `∐_{f,g} ⊣ (f, g)^*` of 3.4 as existential quantification and substitution and asks
  for right adjoints of `(f, g)^*`.
- [MatesDoubleCategories](../MatesDoubleCategories/README.md) is a supplier (0.5) and not a
  consumer: its mates isomorphism is stated for strict and represented implicit double
  categories and does not use equipments.

## Scope and ownership

The implementation belongs in `TauCeti/CategoryTheory/DoubleCategory/`, with the pseudo double
category files under `DoubleCategory/Pseudo/`, equipments under `DoubleCategory/Equipment/` and
the four examples under `DoubleCategory/Examples/`. Names in `Suggested.lean` illustrate
interfaces and are not mandated spellings.

This roadmap owns pseudo double categories with a strict tight direction, their functors and
tight transformations, companions, conjoints, restrictions, extensions, equipments and the four
examples. It does not own: strict double categories, doubly weak double categories and mates
(MatesDoubleCategories); finite products and coproducts in double categories, tabulators,
unit-purity and Beck–Chevalley conditions (CartesianDoubleCategories); double categories of
relations in a regular category (DoubleCategoriesOfRelations). Monoids and modules in an
equipment, monoidal and symmetric monoidal double categories, closed equipments with their
coextensions, virtual double categories, loose transformations and modifications, and double
limits other than those named above are outside this roadmap; no target here depends on them.

## Exact supplier contracts

### From Mathlib

- `Mathlib/CategoryTheory/Bicategory/Basic.lean`, `Strict/Basic.lean`, `Opposites.lean`,
  `Product.lean`, `SingleObj.lean`, `LocallyDiscrete.lean` supply `Bicategory`,
  `Bicategory.Strict`, opposite and product bicategories, the one-object bicategory of a
  monoidal category and `LocallyDiscrete`.
- `Mathlib/CategoryTheory/Bicategory/Functor/Lax.lean`, `Oplax.lean`, `Pseudofunctor.lean`,
  `StrictPseudofunctor.lean` supply `LaxFunctor`, `OplaxFunctor`, `Pseudofunctor` with
  `mapId'` and `mapComp'`, and strict pseudofunctors.
- `Mathlib/CategoryTheory/Bicategory/Adjunction/Basic.lean` supplies `Bicategory.Adjunction`,
  its composition and `Bicategory.Equivalence`; `Adjunction/Mate.lean` supplies
  `Bicategory.mateEquiv`.
- `Mathlib/CategoryTheory/FiberedCategory/HomLift.lean`, `Cartesian.lean`, `Cocartesian.lean`,
  `Fibered.lean`, `Fiber.lean` supply `Functor.IsHomLift`, `IsCartesian`,
  `IsStronglyCartesian`, `IsCocartesian`, `IsStronglyCocartesian`, `Functor.IsPreFibered`,
  `Functor.IsFibered` with `Functor.IsFibered.of_exists_isStronglyCartesian`, and
  `Functor.Fiber`. Mathlib has
  no class for opfibrations; 3.2 states condition 2 for the opposite functor.
- `Mathlib/CategoryTheory/Bicategory/Span/Basic.lean` supplies `SpanBicat` and the pullback
  proxy API used in 4.2.
- `Mathlib/CategoryTheory/Profunctor/Basic.lean`, `Comp.lean`, `Bicategory.lean` supply
  `Profunctor`, `Profunctor.id`, `Profunctor.comp`, the coherence isomorphisms,
  `Functor.toProfunctor`, `Functor.toProfunctorRev` and `ProfCat`.
- `Mathlib/CategoryTheory/Category/RelCat.lean` supplies `RelCat` and `RelCat.graphFunctor`.

Mathlib has no double categories and no biequivalences of bicategories. If Mathlib adopts a
definition of pseudo double category, Tau Ceti adopts it and re-expresses this roadmap's API on
it.

### From Tau Ceti

- `TauCeti/CategoryTheory/Bicategory/Strict/Pseudofunctor.lean` supplies the
  compatibility of `Pseudofunctor.isoMapOfCommSq` with pasting of commutative squares, for
  pseudofunctors out of a strict bicategory; it is used in 3.4 for the isomorphisms that the
  pseudofunctors `(f, g) ↦ (f, g)^*` and `(f, g) ↦ ∐_{f,g}` assign to commutative squares of
  tight arrows.

Adjunctions and mates in a bicategory (2.3, 2.4) are those of Mathlib's
`Bicategory/Adjunction/Basic.lean` and `Adjunction/Mate.lean`, listed above.

### From MatesDoubleCategories

- M1.1 supplies strict double categories, strict double functors and double isomorphisms. This
  roadmap consumes them in 0.5 and adds nothing to that roadmap's definitions.

## References

- [Sh] M. Shulman, *Framed bicategories and monoidal fibrations*, Theory and Applications of
  Categories 20 (2008), no. 18, 650–738. [arXiv:0706.1286v2](https://arxiv.org/abs/0706.1286v2).
  Item and equation numbers are those of the arXiv version, where items and displayed equations
  share one counter per section; the published version numbers them separately, and the
  differences are noted where an item is cited.
- [GP99] M. Grandis and R. Paré, *Limits in double categories*, Cahiers de Topologie et
  Géométrie Différentielle Catégoriques 40 (1999), no. 3, 162–220.
- [GP04] M. Grandis and R. Paré, *Adjoint for double categories*, Cahiers de Topologie et
  Géométrie Différentielle Catégoriques 45 (2004), no. 3, 193–240.
- [Wo] R. J. Wood, *Abstract proarrows I*, Cahiers de Topologie et Géométrie Différentielle
  Catégoriques 23 (1982), no. 3, 279–290.
- [Ni] S. Niefield, *Span, cospan, and other double categories*, Theory and Applications of
  Categories 26 (2012), no. 26, 729–742. [arXiv:1201.3789](https://arxiv.org/abs/1201.3789).
- [HN] K. Hoshino and H. Nasu, *Double categories of relations relative to factorisation
  systems*, Applied Categorical Structures 33 (2025), no. 2.
  [arXiv:2310.19428v3](https://arxiv.org/abs/2310.19428v3). Item numbers are those of the arXiv
  version.
- [La22] M. Lambert, *Double categories of relations*, Theory and Applications of Categories 38
  (2022), no. 33, 1249–1283. [arXiv:2107.07621v2](https://arxiv.org/abs/2107.07621v2).
- [La26] M. Lambert, *Quantification in double-categorical database schemas*,
  [arXiv:2608.00913v2](https://arxiv.org/abs/2608.00913v2).
