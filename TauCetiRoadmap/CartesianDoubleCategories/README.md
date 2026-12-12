# Roadmap: cartesian double categories, tabulators and Beck–Chevalley conditions

**Summary.** A pseudo double category `D` is *cartesian* when the diagonal `Δ : D ⥤ D × D` and
the functor to the terminal double category have right adjoints in the 2-category `DblCat` of
double categories, pseudo double functors and tight transformations, and *cocartesian* when
they have left adjoints. Build this theory: the unpacked description in terms of finite
products of objects and of loose arrows; cartesian equipments and their local finite products
`m ∧ n ≅ Δ_! ⊙ (m × n) ⊙ Δ^*` in each category `D(a, b)`; local finite coproducts in a
cocartesian equipment; tabulators and strong tabulators; unit-purity; the Beck–Chevalley
condition for pullback squares of tight arrows and its consequence for the comparison
`∐_{f,g} (h, k)^* ⟶ (u, v)^* ∐_{p,q}`; the span comparison functor `SpanDbl D₀ ⥤ D`; and the
calculus of commuter cells. The examples are relations, spans, cospans and profunctors.

The roadmap builds on [Equipments](../Equipments/README.md), which supplies pseudo double
categories, `DblCat` and its adjunctions, companions and conjoints, restriction and extension,
the functors `∐_{f,g} ⊣ (f, g)^*` and the four example double categories, and on Mathlib's
finite products, pullbacks and adjunctions. It feeds
[DoubleCategoriesOfRelations](../DoubleCategoriesOfRelations/README.md), which takes flat
cartesian equipments, local products, tabulators, unit-purity and the Frobenius comparison cell
and studies the case in which every object is discrete, and
[DoubleCategoricalQuantification](../DoubleCategoricalQuantification/README.md), which takes
local products and coproducts, both Beck–Chevalley conditions and commuter cells and proves
the laws of quantification along tight arrows.

Layer 0 defines cartesian and cocartesian double categories and their functors. Layer 1 treats
cartesian equipments and local products and coproducts. Layer 2 treats tabulators and
unit-purity. Layer 3 treats the Beck–Chevalley conditions. Layer 4 is the calculus of
commuters. Layer 5 verifies everything in the examples.

## Conventions

All conventions of [Equipments](../Equipments/README.md) are in force: tight arrows are the
morphisms of the Mathlib category on `D` and are drawn vertically; loose arrows `m : a ⇸ b` are
drawn horizontally; a cell `α : Cell m n f g` has boundary `(top, bottom, left, right)`; both
compositions are in diagrammatic order; tight composition of cells takes its composite frames
with proofs of the frame equalities. For `f : a ⟶ b` the companion is `f_! : a ⇸ b` and the
conjoint is `f^* : b ⇸ a`. `D(a, b)` is the category of loose arrows `a ⇸ b` and globular
cells, `(f, g)^* : D(c, d) ⥤ D(a, b)` is restriction and `∐_{f,g} : D(a, b) ⥤ D(c, d)` is
extension, for `f : a ⟶ c` and `g : b ⟶ d`. `D₀` is the tight category and `D₁` is the category
`LooseArrow D` of Equipments 0.2. "Flat" is `IsFlat` of Equipments 0.3.

**Products.** For objects `a`, `a'` the product in `D₀` is `a × a'` with projections `π₁`,
`π₂`, the diagonal is `Δ_a : a ⟶ a × a` and the map to the terminal object `1` is
`!_a : a ⟶ 1`. For loose arrows `m : a ⇸ b` and `m' : a' ⇸ b'` the product in `D₁` is
`m × m' : a × a' ⇸ b × b'`, with projection cells `Cell (m × m') m π₁ π₁` and
`Cell (m × m') m' π₂ π₂`. The terminal object of `D₁` is a loose arrow `I : 1 ⇸ 1`. Dually the
coproduct is `a + a'` with injections `ι₁`, `ι₂`, the codiagonal is `∇_a : a + a ⟶ a`, the
initial object is `0` with `¡_a : 0 ⟶ a`, and `m + m' : a + a' ⇸ b + b'`.

**Local structure.** For `m n : a ⇸ b`, `m ∧ n` and `⊤_{a,b}` are the binary product and the
terminal object of `D(a, b)`, and `m ∨ n` and `⊥_{a,b}` are the binary coproduct and the
initial object. These symbols are used whether or not `D` is flat.

**Translation from the sources.** Aleiferi [Al] composes loose arrows in applicative order,
calls tight arrows vertical and loose arrows horizontal, and writes `f_*` for the companion.
Lambert and Patterson [LP], Patterson [Pa] and Lambert [La22], [La26] use diagrammatic order.
Every formula below is stated in the conventions above with the types of its terms, and
docstrings record the source's form.

**Properties and data.** Being cartesian, having tabulators, being unit-pure and satisfying a
Beck–Chevalley condition are properties, stated as `Prop`-valued classes. Chosen products,
tabulators and local products are obtained from them by the usual choice, as Mathlib does for
`HasLimit`; structures carrying the universal property as data (`LooseProduct`, `LocalProduct`,
`LooseCoproduct`, `LocalCoproduct`, `Tabulator`) are provided so that examples can supply explicit choices.

**Names.** Names in code font that are not Mathlib or Tau Ceti declarations are proposed
names. Among them `Suggested.lean` declares `PseudoDoubleCategoryStruct`,
`PseudoDoubleCategory`, `Globular`, `Companion`, `Conjoint`, `LooseProduct`, `LocalProduct`,
`LooseCoproduct`, `LocalCoproduct`, `Tabulator`, `HasTabulators`, `IsUnitPure`, `IsInclusion`,
`HasBeckChevalley` and `IsCommuter`; the first five restate Equipments 0.1 and 2.1 with all
their laws, because that file cannot import the implementation of Equipments. It also declares
`Globular.IsInvertible` (a globular cell with a two-sided inverse), `Tabulator.strongCell` and
`Tabulator.IsStrong` (the comparison `l^* ⊙ r_! ⟶ m` of 2.2 and its invertibility),
`beckChevalleyCell` (the comparison `bc` of 3.1) and `slide` (the globular cell `α_!` of 4.1).
Its six theorems are:

- `exists_localProduct_of_looseProduct`, the formula for `m ∧ n` of 1.2;
- `exists_localCoproduct_of_looseCoproduct`, the formula for `m ∨ n` of 1.3;
- `mono_of_isInclusion`, the first half of item 1 of the theorem of 2.4;
- `isPullback_of_tabulator`, item 2 of the theorem of 3.2;
- `isInvertible_beckChevalleyCell_of_isStrong`, item 3 of the theorem of 3.2;
- `isCommuter_of_isInvertible`, the statement of 4.1 that an invertible cell is a commuter.

## Layer 0: cartesian and cocartesian double categories

### 0.1 Cartesian and precartesian double categories

Let `Δ : D ⥤ D × D` and `! : D ⥤ 1` be the strict double functors of Equipments 1.3. A pseudo
double category `D` is *cartesian* (`IsCartesian D`) when both of the following adjoints exist
in the 2-category `DblCat`, in the sense of Equipments 1.4:

- a right adjoint `× : D × D ⥤ D` of the diagonal, `Δ ⊣ ×` (the *binary products*);
- a right adjoint `I : 1 ⥤ D` of the functor to the terminal double category, `! ⊣ I` (the
  *terminal object*).

The definition asks for these two adjoints and for nothing else. A right adjoint is unique up
to unique isomorphism, so `IsCartesian D` is a property. Neither adjoint gives the other: the
empty double category has a right adjoint to `Δ` and none to `!`, and the double category of
commutative squares of a category with a terminal object and without binary products has a
right adjoint to `!` and none to `Δ`.

`D` is *precartesian* (`IsPrecartesian D`) when `Δ` and `!` both have right adjoints in
`DblCatLax`, so that `×` and `I` are lax double functors.

Say that `D` *has finite products of loose arrows over finite products of objects* when `D₀`
has finite products and, for one choice of a binary product cone `(a × a', π₁, π₂)` for each
pair of objects and of a terminal object `1`,

- for the chosen cones `(a × a', π₁, π₂)`, `(b × b', π₁, π₂)` and all
  loose arrows `m : a ⇸ b`, `m' : a' ⇸ b'` there are a loose arrow `m × m' : a × a' ⇸ b × b'`
  and cells `Cell (m × m') m π₁ π₁`, `Cell (m × m') m' π₂ π₂` forming a binary product cone in
  `D₁`: for every `p : c ⇸ d` and cells `α : Cell p m f g`, `α' : Cell p m' f' g'` there is a
  unique cell `Cell p (m × m') ⟨f, f'⟩ ⟨g, g'⟩` whose composites with the two projection cells
  are `α` and `α'`;
- for the chosen terminal object `1` there is a loose arrow `I : 1 ⇸ 1` that is terminal in
  `D₁`.

When `srcTgt : D₁ ⥤ D × D` is an isofibration, in particular in an equipment, the two
conditions then hold for every binary product cone and every terminal object of `D₀`, by
transport along the comparison isomorphisms.

**Main theorem.** (1) `D` is precartesian iff it has finite products of loose arrows over
finite products of objects. In that case `D₁` has finite products and `src`, `tgt` preserve
them; conversely, if `srcTgt : D₁ ⥤ D × D` is an isofibration, in particular if `D` is an
equipment, then `D` is precartesian iff `D₀` and `D₁` have finite products and `src` and `tgt`
preserve them. (2) A precartesian `D` is cartesian iff the four canonical globular cells

```text
(m × m') ⊙ (n × n') ⟶ (m ⊙ n) × (m' ⊙ n')        U_{a × a'} ⟶ U_a × U_{a'}
I ⊙ I ⟶ I                                         U_1 ⟶ I
```

are invertible, for `m : a ⇸ b`, `n : b ⇸ c`, `m' : a' ⇸ b'`, `n' : b' ⇸ c'`; that is, iff
loose composition `comp : D₁ ×_D D₁ ⥤ D₁` and `unit : D ⥤ D₁` preserve finite products.

Prove both implications of (1) and of (2). From an adjunction, Equipments 1.4 gives
adjunctions `Δ ⊣ ×` on `D₀` and on `D₁` carried to one another by `src` and `tgt`, hence the
product cones; the comparison cells of the lax functor `×` are the four cells displayed, by
uniqueness of maps into a product. In the other direction, define `×` on loose arrows and cells
by the universal property, define its lax comparison cells to be the displayed cells, verify
naturality and the three lax functor axioms by uniqueness of maps into a product in `D₁`, and
verify that the projections and diagonals are tight transformations satisfying the triangle
identities. The source writes only the first direction and cites Grandis for the second.

**API.**

- `prodFunctor : D × D ⥤ D` and `terminalFunctor : 1 ⥤ D` with their adjunctions; the
  projection and diagonal tight transformations; the diagonal cell
  `Cell m (m × m) Δ_a Δ_b` and the cell `Cell m I !_a !_b` for `m : a ⇸ b`.
- Pairing of cells into a product, with `simp` lemmas for composition with projections and
  uniqueness; `(α × α')` for cells, functorial for tight composition, and compatible with
  loose composition through the comparison cells.
- Symmetry, associativity and unit isomorphisms `m × m' ≅ m' × m`,
  `(m × m') × m'' ≅ m × (m' × m'')`, `m × I ≅ m` as invertible cells over the corresponding
  isomorphisms of `D₀`.
- In a cartesian double category, `×` induces a pseudofunctor
  `LooseBicat D × LooseBicat D ⥤ LooseBicat D` by Equipments 1.5.
- `D₀` is cartesian monoidal in the sense of Mathlib's `CartesianMonoidalCategory` for any
  choice of products, and so is `D₁`.

**Checks.**

- The double category of commutative squares of a category `C` is cartesian iff `C` has finite
  products.
- The double category on `Discrete PUnit` of a monoidal category `C` (Equipments 0.5) is
  precartesian
  iff `C` has finite products, and cartesian iff moreover the tensor product
  `C × C ⥤ C` preserves finite products and the unit object is terminal. For a cartesian
  monoidal category it is cartesian; for abelian groups with the tensor product it is
  precartesian and not cartesian.
- `Dˡᵒᵖ` is cartesian when `D` is.
- In a cartesian double category `U_a × U_{a'} ≅ U_{a × a'}` and the projection cell
  `Cell (U_a × U_{a'}) (U_a) π₁ π₁` corresponds under this isomorphism to `unitCell π₁`.

*Needs:* Equipments 0.2, 0.4, 1.1–1.4; Mathlib `Limits.HasFiniteProducts`,
`Limits.PreservesFiniteProducts`, `Limits.BinaryFan`, `Limits.IsTerminal`,
`CartesianMonoidalCategory`. *Reference:* [Al, Definitions 4.1.1 and 4.2.1,
Propositions 4.1.2, 4.2.2 and 4.2.3]; [LP, Definition 4.1 and Proposition 4.2].

### 0.2 Cartesian double functors

A lax double functor `F : D ⥤ E` between precartesian double categories is *cartesian* when the
canonical tight transformations `F (x × y) ⟶ F x × F y` and `F 1 ⟶ 1`, defined on objects and
on loose arrows as the mates of the identity `Δ ⋙ (F × F) = F ⋙ Δ`, are isomorphisms.
Prove that this holds iff the functors `F₀ : D₀ ⥤ E₀` and `F₁ : D₁ ⥤ E₁` preserve finite
products.

**API.** Identities and composites of cartesian lax double functors are cartesian; the
sub-2-categories of `DblCat` and `DblCatLax` on cartesian double categories and cartesian
functors; a right adjoint in `DblCatLax` is cartesian; the functors `×` and `I` of a cartesian
double category are cartesian; an equivalence of double categories transports and reflects
cartesianness.

**Checks.**

- The double functor `SpanDbl (Type u) ⥤ RelDbl` of Equipments Layer 4 is cartesian.
- For a functor `F : C ⥤ C'` preserving finite limits between categories with finite limits,
  the induced pseudo double functor `SpanDbl C ⥤ SpanDbl C'` is cartesian.

*Needs:* 0.1; Equipments 1.1–1.4; Mathlib `mateEquiv`, `PreservesFiniteProducts`.
*Reference:* [LP, Definition 5.1].

### 0.3 Cocartesian double categories

`D` is *cocartesian* (`IsCocartesian D`) when `Δ` and `!` have left adjoints
`+ : D × D ⥤ D` and `∅ : 1 ⥤ D` in `DblCat`. Prove that `D` is cocartesian iff `Dᵗᵒᵖ` is
cartesian, and obtain the unpacked form from 0.1: `D₀` has finite coproducts, loose arrows have
coproducts `m + m' : a + a' ⇸ b + b'` and an initial loose arrow `0 ⇸ 0` lying over coproduct
cocones of objects, and the canonical cells

```text
(m ⊙ n) + (m' ⊙ n') ⟶ (m + m') ⊙ (n + n')        U_a + U_{a'} ⟶ U_{a + a'}
```

and their nullary analogues are invertible. The lax version, with left adjoints in
`DblCatOplax`, is *precocartesian*. Transport the API of 0.1 and 0.2 through the tight
opposite: copairing of cells, the codiagonal cell `Cell (m + m) m ∇_a ∇_b`, the cell from the
initial loose arrow, and cocartesian double functors.

A double category may be both cartesian and cocartesian. No compatibility between the two
structures is part of the definitions; distributivity of products over coproducts is a
separate hypothesis wherever it is used.

**Checks.**

- If `D` is cocartesian then `Dˡᵒᵖ` is cocartesian.
- The double category on `Discrete PUnit` of a monoidal category `C` is cocartesian iff `C`
  has finite coproducts, the tensor functor `C × C ⥤ C` preserves them and the unit object is initial.

*Needs:* 0.1, 0.2; Equipments 0.4. *Reference:* [La26, Definition 12.1 and Remark 12.2].

### Examples

- Commutative squares in a category with finite products.
- The double category of a cartesian monoidal category.
- `RelDbl`, `SpanDbl C`, `CospanDbl C` and `ProfDbl`, treated in Layer 5.

### Dependencies

Equipments Layers 0 and 1; Mathlib `HasFiniteProducts`, `HasFiniteCoproducts`,
`PreservesFiniteProducts`, `CartesianMonoidalCategory`, `mateEquiv`.

## Layer 1: cartesian equipments

A *cartesian equipment* is a cartesian double category that is an equipment (Equipments 3.2);
a *cocartesian equipment* is a cocartesian one.

### 1.1 Products of cartesian cells, companions and conjoints

In a cartesian equipment the product `α × α'` of cartesian cells is cartesian and the product
of opcartesian cells is opcartesian, because `× : D × D ⥤ D` is a pseudo double functor
between equipments (Equipments 3.5). In a precartesian equipment the product of cartesian
cells is cartesian. Consequently, in a cartesian equipment, for tight arrows `f : a ⟶ c`,
`f' : a' ⟶ c'`, `g : b ⟶ d`, `g' : b' ⟶ d'` and loose arrows `n : c ⇸ d`, `n' : c' ⇸ d'`, `m : a ⇸ b`,
`m' : a' ⇸ b'`, there are canonical globular isomorphisms

```text
(f × f')_! ≅ f_! × f'_!  : a × a' ⇸ c × c'        (f × f')^* ≅ f^* × f'^*  : c × c' ⇸ a × a'
(f × f', g × g')^* (n × n') ≅ (f, g)^* n × (f', g')^* n'
∐_{f × f', g × g'} (m × m') ≅ ∐_{f,g} m × ∐_{f',g'} m'
```

natural in the loose arrows and compatible with the functoriality isomorphisms of
Equipments 2.2; the third holds in every precartesian equipment, and the other three use
`U_c × U_{c'} ≅ U_{c × c'}`. Dually, in a cocartesian equipment coproducts of cartesian and of opcartesian
cells are cartesian and opcartesian, and the same four isomorphisms hold with `+`.

**Projections commute with products.** In a cartesian equipment, for `m : a ⇸ x` and an object
`b`, with projections `π₁ : a × b ⟶ a` and `π₁' : x × b ⟶ x`, there are globular isomorphisms

```text
(m × U_b) ⊙ (π₁')_! ≅ (π₁)_! ⊙ m  : a × b ⇸ x        (π₁)^* ⊙ (m × U_b) ≅ m ⊙ (π₁')^*  : a ⇸ x × b
```

and the same for second projections and `U_b × m`. In the terms of Layer 4 the projection cell
`Cell (m × U_b) m π₁ π₁'` is a commuter and a cocommuter. The proof factors the projection
cell as `cellId m × unitCell !_b` followed by the unit isomorphism `m × I ≅ m`.

**Checks.**

- `(Δ_a)_! ⊙ (π₁)_! ≅ U_a` and `(π₁)^* ⊙ (Δ_a)^* ≅ U_a`.
- In `RelDbl` the product of the graphs of `f` and `f'` is the graph of `Prod.map f f'`.

*Needs:* 0.1; Equipments 2.2, 2.5, 3.2, 3.5. *Reference:* [Al, Lemmas 4.3.1 and 4.3.5];
[LP, Lemma 4.13].

### 1.2 Local finite products

**Theorem.** In a precartesian equipment every `D(a, b)` has finite products, given for
`m n : a ⇸ b` by

```text
m ∧ n  :=  (Δ_a, Δ_b)^* (m × n)  ≅  (Δ_a)_! ⊙ (m × n) ⊙ (Δ_b)^*  : a ⇸ b
⊤_{a,b} :=  (!_a, !_b)^* I       ≅  (!_a)_! ⊙ I ⊙ (!_b)^*        : a ⇸ b
```

with projections the composites of the cartesian cell `Cell (m ∧ n) (m × n) Δ_a Δ_b` with the
projection cells of `m × n`. In a cartesian equipment `⊤_{a,b} ≅ (!_a)_! ⊙ (!_b)^*`.

Prove the universal property, which the sources state without verification, in the following
form: for every `p : c ⇸ d` and tight arrows `f : c ⟶ a`, `g : d ⟶ b`, composition with the
projections is a bijection

```text
Cell p (m ∧ n) f g  ≃  Cell p m f g × Cell p n f g
```

and `Cell p ⊤_{a,b} f g` has exactly one element. The case `f = 𝟙`, `g = 𝟙` is the statement
that `m ∧ n` and `⊤_{a,b}` are a product and a terminal object of `D(a, b)`. The proof is the
chain `Cell p (m ∧ n) f g ≃ Cell p (m × n) (f ≫ Δ_a) (g ≫ Δ_b) ≃ Cell p m f g × Cell p n f g`,
whose first step is the universal property of the cartesian cell and whose second is the
universal property of the product in `D₁`.

**Converse.** For an equipment `D` the following are equivalent: `D` is precartesian; `D₀` has
finite products and every `D(a, b)` has finite products. Given the second, the product of
`m : a ⇸ b` and `m' : a' ⇸ b'` is

```text
m × m'  :=  (π₁, π₁)^* m ∧ (π₂, π₂)^* m'  : a × a' ⇸ b × b'
```

and the terminal object of `D₁` is `⊤_{1,1}`. Hence an equipment is cartesian iff `D₀` has
finite products, every `D(a, b)` has finite products, and the four comparison cells of 0.1 for
the functors so defined are invertible.

**API.** `LocalProduct m n` as a structure carrying the bijection above as data;
`HasLocalFiniteProducts D`; instances of Mathlib `HasFiniteProducts` on `D(a, b)`; in a flat
double category `m ∧ n` is the infimum and `⊤_{a,b}` the top element of the preorder on loose
arrows `a ⇸ b`; the globular cells `(m ∧ n) ⊙ p ⟶ (m ⊙ p) ∧ (n ⊙ p)` and
`p ⊙ (m ∧ n) ⟶ (p ⊙ m) ∧ (p ⊙ n)`.

**Checks.**

- In `RelDbl`, `m ∧ n = fun x y => m x y ∧ n x y` and `⊤ = fun _ _ => True`.
- In `SpanDbl C`, the local product of two spans from `a` to `b` is their product in the slice
  over `a × b`, and `⊤_{a,b}` is the span `a ← a × b → b`.
- In `SpanDbl C`, `U_a ∧ U_a ≅ U_a` for every `a`, and the diagonal `m ⟶ m ∧ m` of a span `m`
  is invertible iff the legs of `m` are jointly monic.

*Needs:* 0.1, 1.1; Equipments 3.1–3.4; Mathlib `HasFiniteProducts`. *Reference:*
[Al, Propositions 3.4.13, 3.4.16 and 4.3.2, Corollary 4.3.3]; [La22, Lemma 2.7]; [La26, §9].
The universal property with arbitrary frames is that of [Pa2, Example 6.10].

### 1.3 Local finite coproducts

**Theorem.** In a precocartesian equipment every `D(a, b)` has finite coproducts, given for
`m n : a ⇸ b` by

```text
m ∨ n  :=  ∐_{∇_a, ∇_b} (m + n)  ≅  (∇_a)^* ⊙ (m + n) ⊙ (∇_b)_!  : a ⇸ b
⊥_{a,b} :=  ∐_{¡_a, ¡_b} (O)     ≅  (¡_a)^* ⊙ O ⊙ (¡_b)_!        : a ⇸ b
```

where `O : 0 ⇸ 0` is the initial loose arrow; in a cocartesian equipment `O ≅ U_0` and
`⊥_{a,b} ≅ (¡_a)^* ⊙ (¡_b)_!`. For every `p : c ⇸ d`, `f : a ⟶ c`, `g : b ⟶ d`, composition
with the injections is a bijection

```text
Cell (m ∨ n) p f g  ≃  Cell m p f g × Cell n p f g
```

and `Cell ⊥_{a,b} p f g` has exactly one element. Give the proof in full; it is the proof of
1.2 applied to `Dᵗᵒᵖ`, under which restrictions become extensions (Equipments 3.2), and the
only written source states the result in one line.

**API.** `LocalCoproduct m n`, `HasLocalFiniteCoproducts D`, Mathlib `HasFiniteCoproducts` on
`D(a, b)`; in a flat double category `m ∨ n` is the supremum and `⊥_{a,b}` the bottom element;
`m + m' ≅ ∐_{ι₁,ι₁} m ∨ ∐_{ι₂,ι₂} m'`; the globular cells
`(m ⊙ p) ∨ (n ⊙ p) ⟶ (m ∨ n) ⊙ p` and `(p ⊙ m) ∨ (p ⊙ n) ⟶ p ⊙ (m ∨ n)`.

**Checks.**

- In `RelDbl`, `m ∨ n = fun x y => m x y ∨ n x y` and `⊥ = fun _ _ => False`.
- In `CospanDbl C` the local coproduct of two cospans from `a` to `b` is their coproduct in the
  coslice under `a + b`.

*Needs:* 0.3, 1.1, 1.2; Equipments 0.4, 3.2–3.4; Mathlib `HasFiniteCoproducts`. *Reference:*
[La26, Lemma 12.3].

### 1.4 Reindexing and the Frobenius comparison cell

For `f : a ⟶ c`, `g : b ⟶ d` in an equipment with local finite products, the right adjoint
`(f, g)^* : D(c, d) ⥤ D(a, b)` preserves them: the canonical cells

```text
(f, g)^* (p ∧ q) ⟶ (f, g)^* p ∧ (f, g)^* q        (f, g)^* ⊤_{c,d} ⟶ ⊤_{a,b}
```

are invertible, and under 1.2 they are the pseudofunctoriality isomorphisms of restriction for
`f ≫ Δ_c = Δ_a ≫ (f × f)` combined with 1.1. Dually `∐_{f,g}` preserves local finite
coproducts.

For `m : a ⇸ b` and `p : c ⇸ d` construct the *Frobenius comparison cell*

```text
frob : ∐_{f,g} (m ∧ (f, g)^* p) ⟶ (∐_{f,g} m) ∧ p        in D(c, d)
```

as the pairing of `∐_{f,g}` applied to the first projection with the transpose under
`∐_{f,g} ⊣ (f, g)^*` of the second projection. Prove that it is natural in `m` and `p`, that
it is compatible with composition of pairs `(f, g)`, and that under the formulas of
Equipments 3.4 and 1.2 it is a globular cell

```text
f^* ⊙ (m ∧ (f_! ⊙ p ⊙ g^*)) ⊙ g_!  ⟶  (f^* ⊙ m ⊙ g_!) ∧ p.
```

Its invertibility is a property of particular equipments and is established in
DoubleCategoriesOfRelations.

**Checks.**

- In `RelDbl` both sides of `frob` are `fun z w => ∃ x y, f x = z ∧ g y = w ∧ m x y ∧ p z w`.
- For `f = 𝟙`, `g = 𝟙` the cell `frob` is the identity up to the isomorphisms
  `∐_{𝟙,𝟙} ≅ 𝟭 ≅ (𝟙, 𝟙)^*`.

*Needs:* 1.1–1.3; Equipments 3.4; Mathlib `Adjunction.homEquiv`, right adjoints preserve
limits. *Reference:* [La26, Construction 10.3].

### Examples

- Local products and coproducts of relations are intersections and unions.
- Local products of spans are fiber products of apexes over `a × b`.

### Dependencies

Layer 0; Equipments Layers 2 and 3; Mathlib `HasFiniteProducts`, `HasFiniteCoproducts`,
`Adjunction`.

## Layer 2: tabulators and unit-purity

### 2.1 Tabulators

A *tabulator* of a loose arrow `m : a ⇸ b` is an object `T` with tight arrows `l : T ⟶ a`,
`r : T ⟶ b` and a cell `τ : Cell (U_T) m l r` such that for every object `h`, tight arrows
`f : h ⟶ a`, `g : h ⟶ b` and cell `θ : Cell (U_h) m f g` there is a unique `u : h ⟶ T` with
`u ≫ l = f`, `u ≫ r = g` and `vcomp (unitCell u) τ = θ`. This is the one-dimensional universal
property. `HasTabulators D` asserts that every loose arrow has a tabulator; prove that it
holds iff `unit : D ⥤ D₁` has a right adjoint.

**API.**

- The structure `Tabulator m`; uniqueness up to unique isomorphism commuting with the legs and
  the cells; the functor `tab : D₁ ⥤ D` and the adjunction `unit ⊣ tab`; the natural
  transformations `tab ⟶ src` and `tab ⟶ tgt` given by the legs.
- Tabulators of restrictions: if `(T, l, r, τ)` tabulates `n : c ⇸ d` and
  `f : a ⟶ c`, `g : b ⟶ d`, then an object `P` with arrows `P ⟶ T`, `P ⟶ a`, `P ⟶ b` tabulates
  a restriction of `n` along `(f, g)` iff it is a limit of the diagram
  `a ⟶ c ⟵ T ⟶ d ⟵ b`.
- In a precartesian equipment, a tabulator of `m ∧ n` is a pullback of the tabulators of `m`
  and `n` over `a × b`, and a tabulator of `⊤_{a,b}` is a product `a × b` with its projections.
- In a flat double category the legs of a tabulator are jointly monic. A tabulator is *monic*
  when its legs are jointly monic.

**Checks.**

- In `RelDbl` the tabulator of `m` is the subtype `{p : X × Y // m p.1 p.2}`.
- In `SpanDbl C` the tabulator of a span is its apex with its two legs; it is monic iff the
  legs are jointly monic.

*Needs:* Equipments 0.2, 3.1; 1.2; Mathlib `Adjunction`, `Functor.IsRightAdjoint`,
`IsPullback`. *Reference:* [GP99, §5.3]; [Al, Definition 5.1.1]; [La22, Definition 4.1];
[HN, Definition 2.1.14]; [La26, Definition 8.4].

### 2.2 Strong tabulators

In an equipment, a tabulator `(T, l, r, τ)` of `m : a ⇸ b` is *strong* when the globular cell

```text
l^* ⊙ r_!  ⟶  m        (l^* : a ⇸ T,  r_! : T ⇸ b)
```

corresponding to `τ` under `Cell (U_T) m l r ≃ (∐_{l,r} U_T ⟶ m)` and
`∐_{l,r} U_T ≅ l^* ⊙ r_!` is invertible. Explicitly, with `ε` the counit of `l^*` and `ε'`
the counit of `r_!`, it is the cell `hcomp (hcomp ε τ) ε'` from `(l^* ⊙ U_T) ⊙ r_!` to
`(U_a ⊙ m) ⊙ U_b`, composed with unitors on both sides. Prove that it is invertible iff `τ` is
opcartesian.
`HasStrongTabulators D` asserts that every loose arrow has a strong tabulator.

**API.** A strong tabulator exhibits `m` as the extension of `U_T` along `(l, r)`; strongness
is invariant under isomorphism of tabulators; for a strong tabulator and any `p : a ⇸ b`,
`(m ⟶ p) ≃ Cell (U_T) p l r`.

**Checks.**

- Tabulators in `RelDbl` and in `SpanDbl C` are strong.
- In `CospanDbl (Type u)` the cospan `∅ → PUnit ← ∅` has tabulator `∅`, and it is not strong:
  `l^* ⊙ r_!` is the cospan with apex `∅`.

*Needs:* 2.1; Equipments 3.1–3.4. *Reference:* [Al, the paragraph after Definition 5.1.1,
printed p. 96]; [La22, Definition 4.5];
[HN, Definition 2.1.14]; [La26, Definition 8.5 and Remark 8.6].

### 2.3 Unit-purity

`D` is *unit-pure* (`IsUnitPure D`) when `unit : D ⥤ D₁` is full: every cell
`α : Cell (U_a) (U_b) f g` has `f = g` and `α = unitCell f`. Since `unit` is faithful, it is
then fully faithful.

**Theorem.** For an equipment `D` the following are equivalent.

1. `D` is unit-pure.
2. The tight 2-category of Equipments 3.6 is locally discrete: every globular cell
   `g_! ⟶ f_!` between companions of parallel tight arrows has `f = g` and is the identity.
3. Every globular cell `f^* ⟶ g^*` between conjoints of parallel tight arrows has `f = g`
   and is the identity.

The equivalences are the sliding bijections
`Cell (U_a) (U_b) f g ≃ (g_! ⟶ f_!) ≃ (f^* ⟶ g^*)` of Equipments 2.4 composed with unitors,
which send `unitCell f` to identities.

**API.**

- In a unit-pure equipment `f_! ≅ g_!` implies `f = g`, so `f ↦ f_!` is injective on
  isomorphism classes; a flat equipment is unit-pure iff `f_! ≤ g_!` implies `f = g`.
- In a unit-pure double category, a tabulator of `U_a` is `a` with both legs `𝟙 a`.
- In a cartesian double category the projection cells of `U_a × U_x` and the diagonal cell of
  `U_a` are `unitCell π₁`, `unitCell π₂` and `unitCell Δ_a` up to the isomorphism
  `U_a × U_x ≅ U_{a × x}` of 0.1.
- The middle projection. In a unit-pure cartesian equipment, for `m : a ⇸ x` let
  `M := U_a × m × U_x : a × a × x ⇸ a × x × x` and let `π₂` denote the middle projections
  `a × a × x ⟶ a` and `a × x × x ⟶ x`. The globular cell
  `∐_{π₂,π₂} M ⟶ m` induced by the projection cell `Cell M m π₂ π₂` has a section, built from
  the diagonal cell `Cell m (m × m × m) Δ Δ` and the isomorphism
  `m × m × m ≅ (U_a × U_a × m) ⊙ M ⊙ (m × U_x × U_x)`. Hence in a flat unit-pure cartesian
  equipment the projection cell `Cell M m π₂ π₂` is opcartesian.

The last item is the part of [Al, Lemma 4.3.11] that holds. The lemma as printed asserts that
the projection cell is opcartesian in every unit-pure cartesian equipment. In
`SpanDbl (Type u)`, which is unit-pure and cartesian, the extension `∐_{π₂,π₂} M` of a span
with apex `s` is the span with apex `a × s × x`, and the comparison to `m` is the projection
`a × s × x ⟶ s`, which is not invertible when `s` is nonempty and `a` has two elements.

**Checks.**

- `RelDbl`, `SpanDbl C` and `CospanDbl C` are unit-pure.
- `ProfDbl` is not unit-pure: cells between unit profunctors with frames `F` and `G` are the
  natural transformations between `F` and `G`.
- The double category on `Discrete PUnit` of a monoidal category is unit-pure iff the unit
  object has no endomorphism other than the identity.

*Needs:* 0.1, 1.1, 2.1; Equipments 2.4, 3.6. *Reference:* [Al, Definition 4.3.7,
Remark 4.3.8, Examples 4.3.9 and 4.3.10, Lemma 4.3.11]; [La22, Definition 4.3];
[HN, Definition 4.1.1].

### 2.4 Inclusions, covers and monomorphisms

Recall from Equipments 3.3 that `f : a ⟶ b` is an inclusion when the unit
`U_a ⟶ f_! ⊙ f^*` is invertible, equivalently when `unitCell f` is cartesian, and a cover when
the counit `f^* ⊙ f_! ⟶ U_b` is invertible, equivalently when `unitCell f` is opcartesian.

**Theorem.** Let `D` be a unit-pure equipment.

1. Every inclusion is a monomorphism of `D₀` and every cover is an epimorphism.
2. If `D` has strong tabulators then every monomorphism of `D₀` is an inclusion, so the
   inclusions are exactly the monomorphisms.

For 1, if `u ≫ f = v ≫ f` then `unitCell (u ≫ f)` has frames `(u ≫ f, v ≫ f)` and factors
through the cartesian cell `unitCell f` as a cell `Cell (U_h) (U_a) u v`, so `u = v` by
unit-purity; the statement for covers is the same argument with opcartesian cells. For 2, the
cartesian cell `Cell (f_! ⊙ f^*) (U_b) f f` gives
`Cell (U_h) (f_! ⊙ f^*) u v ≃ Cell (U_h) (U_b) (u ≫ f) (v ≫ f)`, which by unit-purity has
exactly one element when `u ≫ f = v ≫ f` and is empty otherwise; for a monomorphism `f` the
condition is `u = v`, so `a` with both legs `𝟙 a` and the cell corresponding to `unitCell f`
is a tabulator of the kernel `f_! ⊙ f^*`; strongness gives
`f_! ⊙ f^* ≅ (𝟙 a)^* ⊙ (𝟙 a)_! ≅ U_a`, and this isomorphism is inverse to the unit.

**API.** An equipment is *functionally complete* (`IsFunctionallyComplete`) when it has
strong monic tabulators; a flat equipment with strong tabulators is functionally complete by
2.1. In a unit-pure equipment with strong tabulators, `f` is an inclusion iff `Mono f`, as a
`simp`-normal equivalence. Lambert [La22, Definition 4.8] states the condition on the legs
`l`, `r` of a tabulator `T` not as joint monicity but as `(l_! ⊙ l^*) ∧ (r_! ⊙ r^*) ≅ U_T`,
which says that `⟨l, r⟩ : T ⟶ a × b` is an inclusion; in a unit-pure cartesian equipment with
strong tabulators the two conditions are equivalent, by the theorem.

**Checks.**

- In `SpanDbl C` the inclusions are the monomorphisms and the covers are the isomorphisms.
- In `CospanDbl C` the inclusions are the isomorphisms and the covers are the epimorphisms;
  this is consistent with 2 because tabulators of cospans are not strong.

*Needs:* 2.1–2.3; Equipments 3.1–3.3; Mathlib `Mono`, `Epi`. *Reference:*
[La22, Lemma 4.6 and Definition 4.8]; [HN, Lemma 4.1.4 and Corollary 4.1.5].

### Examples

- Relations: tabulators are graphs, strong and monic; inclusions are injections.
- Spans: tabulators are apexes, strong, and monic only for jointly monic spans.

### Dependencies

Layers 0 and 1; Equipments Layers 2 and 3; Mathlib `Adjunction`, `IsPullback`, `Mono`, `Epi`.

## Layer 3: Beck–Chevalley conditions

### 3.1 The internal condition

Let `D` be an equipment and let

```text
        q
   P ────→ B
   │       │
 p │       │ g
   ↓       ↓
   A ────→ C
        f
```

be a commutative square of tight arrows, `p ≫ f = q ≫ g`. Its *comparison cell* is the
globular cell

```text
bc : p^* ⊙ q_!  ⟶  f_! ⊙ g^*        (p^* : A ⇸ P,  q_! : P ⇸ B,  f_! : A ⇸ C,  g^* : C ⇸ B)
```

obtained as the loose composite of the cell `Cell (p^*) (f_!) (𝟙 A) (p ≫ f)`, which is the
tight composite of the counit of `p^*` and the unit of `f_!`, with the cell
`Cell (q_!) (g^*) (q ≫ g) (𝟙 B)`, which is the tight composite of the counit of `q_!` and the
unit of `g^*`. It is the cell written `f^* ⊙ h_! ⇒ u_! ⊙ p^*` in Equipments 3.4, and it is the
mate of the isomorphism `p_! ⊙ f_! ≅ q_! ⊙ g_!` under the adjunctions `p_! ⊣ p^*` and
`g_! ⊣ g^*`. A commutative square is *Beck–Chevalley* when `bc` is invertible. `D` satisfies
the *internal Beck–Chevalley condition* (`HasBeckChevalley D`) when every pullback square of
`D₀` is Beck–Chevalley.

**API.** The transposed square has comparison `q^* ⊙ p_! ⟶ g_! ⊙ f^*`, and the class quantifies
over all pullback squares, so both hold; Beck–Chevalley squares paste in both directions;
a square with `p` and `g` isomorphisms is Beck–Chevalley; the comparison of the square
`(𝟙, 𝟙, f, f)` is the unit of `f_! ⊣ f^*`, so that square is Beck–Chevalley iff `f` is an
inclusion; consequently in an equipment with the internal condition every monomorphism is an
inclusion. Pseudo double functors preserve comparison cells.

**Checks.**

- In `RelDbl`, `p^* ⊙ q_!` is `fun a b => ∃ z, p z = a ∧ q z = b` and `f_! ⊙ g^*` is
  `fun a b => f a = g b`; a square is Beck–Chevalley iff the map from `P` to the pullback is
  surjective.
- In `SpanDbl C` a commutative square is Beck–Chevalley iff it is a pullback
  (Equipments 4.2).

*Needs:* Equipments 2.1–2.4, 3.3, 3.4; Mathlib `IsPullback`, `Bicategory.mateEquiv`.
*Reference:* [Al, Definition 5.2.1 and Example 5.2.2]; [La22, Definition 7.1];
[HN, Definitions 3.1.1 and 3.1.2, Lemma 3.1.6]; [La26, §7].

### 3.2 Pullbacks from tabulators

**Theorem.** Let `D` be an equipment, `f : A ⟶ C` and `g : B ⟶ C`.

1. For every object `h` and `u : h ⟶ A`, `v : h ⟶ B` there are bijections
   `Cell (U_h) (f_! ⊙ g^*) u v ≃ Cell (U_h) (U_C) (u ≫ f) (v ≫ g) ≃ ((v ≫ g)_! ⟶ (u ≫ f)_!)`,
   natural in `h`. Hence a tabulator `(T, l, r, τ)` of `f_! ⊙ g^*` has the one-dimensional
   universal property of a comma object of the cospan `(f, g)` in the tight 2-category of
   Equipments 3.6: tight arrows `h ⟶ T` correspond to triples `(u, v, σ)` with `σ` a 2-cell
   `v ≫ g ⟶ u ≫ f`.
2. If `D` is unit-pure, a tabulator `(T, l, r, τ)` of `f_! ⊙ g^*` makes
   `IsPullback l r f g` hold, and conversely every pullback of `f` and `g` carries a unique
   cell making it a tabulator of `f_! ⊙ g^*`. So a unit-pure equipment with tabulators has
   pullbacks in `D₀`.
3. If `D` is unit-pure and the tabulator of `f_! ⊙ g^*` is strong, then the pullback square is
   Beck–Chevalley: the strongness isomorphism `l^* ⊙ r_! ≅ f_! ⊙ g^*` is the comparison `bc`
   of 3.1. So a unit-pure equipment with strong tabulators has pullbacks and satisfies the
   internal Beck–Chevalley condition.

The first bijection in 1 is the universal property of the cartesian cell
`Cell (f_! ⊙ g^*) (U_C) f g`, since `f_! ⊙ g^* ≅ (f, g)^* U_C`. In 3, any two globular cells
`l^* ⊙ r_! ⟶ f_! ⊙ g^*` are equal, because they correspond to cells
`Cell (U_T) (f_! ⊙ g^*) l r` and by 1 and unit-purity there is exactly one of those.

Statements 2 and 3 assume unit-purity. [La22, Lemma 7.2] states 3 for every equipment with
strong tabulators and proves it by reference to [Al, Proposition 5.2.3], which assumes
unit-purity; the statement here keeps that hypothesis, and the second Check below shows that 2
fails without it.

**Checks.**

- In `RelDbl` the tabulator of `fun a b => f a = g b` is the usual pullback of types.
- In `ProfDbl` the tabulator of `F_! ⊙ G^*` is a comma category and not the pullback of
  categories.

*Needs:* 2.1–2.3, 3.1; Equipments 3.2, 3.6; Mathlib `IsPullback`, `HasPullbacks`.
*Reference:* [Al, Proposition 5.2.3]; [La22, Lemma 7.2]; [HN, Lemma 4.1.2 and
Corollary 4.1.3]. The last is stated without proof.

### 3.3 The external condition

Let `D` be an equipment and consider commutative squares of tight arrows

```text
        h                    k
   a' ────→ a           b' ────→ b
   │        │           │        │
 f │        │ p       g │        │ q
   ↓        ↓           ↓        ↓
   x' ────→ x           y' ────→ y
        u                    v
```

as in Equipments 3.4, with the comparison
`β_m : ∐_{f,g} ((h, k)^* m) ⟶ (u, v)^* (∐_{p,q} m)` for `m : a ⇸ b`.

By Equipments 3.4, under the formulas `∐_{f,g} n = f^* ⊙ n ⊙ g_!` and
`(h, k)^* m = h_! ⊙ m ⊙ k^*` the cell `β_m` is

```text
f^* ⊙ h_! ⊙ m ⊙ k^* ⊙ g_!  ⟶  u_! ⊙ p^* ⊙ m ⊙ q_! ⊙ v^*,
```

the loose composite of the comparison `f^* ⊙ h_! ⟶ u_! ⊙ p^*` of the first square (3.1 with
legs `f`, `h` over `u`, `p`), the identity of `m`, and the comparison
`k^* ⊙ g_! ⟶ q_! ⊙ v^*` of the transpose of the second square (3.1 with legs `k`, `g` over
`q`, `v`). This identification is a target of Equipments 3.4; it is cited here and not proved
again.

**Theorem.** If the two comparison cells are invertible then `β_m` is invertible for every
`m`, and `β` is a natural isomorphism. In particular, in an equipment with the internal
Beck–Chevalley condition, `β` is invertible whenever both squares are pullbacks; this is the
*external Beck–Chevalley condition*.

The proof applies the identification of Equipments 3.4 and the fact that loose composition of
cells preserves invertible globular cells, which follows from functoriality of `hcomp` and the
interchange law (Equipments 0.1). The source asserts the statement in one sentence, without the
identification.

**API.** The same statement for the comparison `∐_{h,k} ((f, g)^* n) ⟶ (p, q)^* (∐_{u,v} n)`
with `n : x' ⇸ y'`, which uses the two squares in the other orientation; the special cases in
which one of the two squares has identities for `g`, `k`, `q`, `v`, giving
`∐_{f,𝟙} ((h, 𝟙)^* m) ≅ (u, 𝟙)^* (∐_{p,𝟙} m)`; the class `HasExternalBeckChevalley D` and the
instance deriving it from `HasBeckChevalley D`.

**Checks.**

- In `RelDbl` with both squares pullbacks, both sides of `β_m` are
  `fun z w => ∃ s t, p s = u z ∧ q t = v w ∧ m s t`.
- In `SpanDbl C` with both squares pullbacks, `β_m` is the canonical isomorphism between two
  limits of the same diagram.

*Needs:* 3.1; Equipments 2.4, 3.3, 3.4. *Reference:* [La26, Lemma 7.1].

### 3.4 The span comparison functor

Let `D` be an equipment whose tight category has pullbacks. Construct the normal oplax double
functor

```text
C : SpanDbl D₀ ⥤ D
```

that is the identity on objects and tight arrows, sends a span `a ←l─ s ─r→ b` to
`l^* ⊙ r_! ≅ ∐_{l,r} U_s`, and sends a morphism of spans to the cell induced by the universal
property of the opcartesian cell `Cell (U_s) (l^* ⊙ r_!) l r`. For composable spans
`(l₁, r₁)` and `(l₂, r₂)` with pullback legs `p`, `q` over `r₁`, `l₂`, the oplax comparison is

```text
(p ≫ l₁)^* ⊙ (q ≫ r₂)_!  ≅  l₁^* ⊙ p^* ⊙ q_! ⊙ r₂_!  ⟶  l₁^* ⊙ r₁_! ⊙ l₂^* ⊙ r₂_!
```

with the second cell the comparison `bc` of 3.1 whiskered on both sides. Prove the oplax
functor axioms, that `C` is pseudo iff `D` satisfies the internal Beck–Chevalley condition,
and the converse of the construction: a pseudo double category `D` whose tight category has
pullbacks is an equipment iff the identity of `D₀` extends to a normal oplax double functor
`SpanDbl D₀ ⥤ D`.

**API.** `C` preserves companions and conjoints and opcartesian cells; a tabulator of `m` with
legs `(l, r)` gives a cell `C (l, r) ⟶ m`, invertible iff the tabulator is strong; for a
functor of equipments preserving pullbacks of tight arrows, the comparison functors commute up
to canonical isomorphism.

**Checks.**

- For `D = SpanDbl E` the functor `C` is isomorphic to the identity.
- For `D = RelDbl` the functor `C` is the image double functor of Equipments Layer 4, and it
  is pseudo.

*Needs:* 3.1, 2.2; Equipments 1.1, 2.5, 3.2–3.5, 4.2. *Reference:* [Al, Proposition 5.2.5 and
Corollary 5.2.6]; [Ni, §§3–5].

### Examples

- Pullback squares of types are Beck–Chevalley in relations and in spans.
- A pullback square of types is Beck–Chevalley in cospans only when it is also a pushout.

### Dependencies

Layers 0–2; Equipments Layers 2–4; Mathlib `IsPullback`, `HasPullbacks`, `mateEquiv`.

## Layer 4: commuters

### 4.1 Sliding and commuters

Let `α : Cell m n f g` with `m : a ⇸ b`, `n : c ⇸ d`, `f : a ⟶ c`, `g : b ⟶ d`. When `f` and
`g` have companions, the first bijection of Equipments 2.4 gives the globular cell

```text
α_! : m ⊙ g_! ⟶ f_! ⊙ n,
```

the composite of `hcomp (hcomp unit_f α) counit_g` with unitors. When they have conjoints, the
last bijection gives

```text
α^* : f^* ⊙ m ⟶ n ⊙ g^*.
```

The cell `α` is a *commuter* when `α_!` is invertible and a *cocommuter* when `α^*` is
invertible. The two properties are independent, and neither depends on the choice of
companions or conjoints. When `f` and `g` have both, `α_!` and `α^*` are mates under
`f_! ⊣ f^*` and `g_! ⊣ g^*`.

**Theorem.** An invertible cell (Equipments 0.1) whose frames have companions is a commuter,
and one whose frames have conjoints is a cocommuter. The inverse of `α_!` is `(α⁻¹)^*` formed
with the companions `f_!`, `g_!` regarded as conjoints of `f⁻¹`, `g⁻¹` (Equipments 2.2); verify
the two composites, which the source leaves to the reader.

**Checks.**

- `unitCell f` is a commuter and a cocommuter, with `(unitCell f)_!` the unitor isomorphism
  `U_a ⊙ f_! ≅ f_! ⊙ U_c`.
- In `SpanDbl C`, a cell given by a morphism of apexes `s ⟶ t` over `(f, g)` is a commuter iff
  the square formed with the left legs and `f` is a pullback, and a cocommuter iff the square
  formed with the right legs and `g` is a pullback.
- In `RelDbl`, `α` is a commuter iff `∀ x w, n (f x) w → ∃ y, m x y ∧ g y = w`.

*Needs:* Equipments 0.1, 2.1–2.4. *Reference:* [Pa, Lemmas A.3 and A.4, Remark A.5,
Definition A.6, Lemma A.7].

### 4.2 Functoriality and naturality of sliding

Prove, for cells whose frames have chosen companions, with the companion of a composite chosen
to be the composite of the companions:

1. *Loose composition.* For `α : Cell m n f g` and `β : Cell m' n' g h`,
   `(hcomp α β)_!` is the composite
   `m ⊙ m' ⊙ h_! ⟶ m ⊙ g_! ⊙ n' ⟶ f_! ⊙ n ⊙ n'` of `m ⊙ β_!` and `α_! ⊙ n'`.
2. *Tight composition.* For `α : Cell m m' f g` and `α' : Cell m' m'' f' g'`,
   `(vcomp α α')_!` is the composite
   `m ⊙ g_! ⊙ g'_! ⟶ f_! ⊙ m' ⊙ g'_! ⟶ f_! ⊙ f'_! ⊙ m''` of `α_! ⊙ g'_!` and `f_! ⊙ α'_!`.
   The source omits this proof; give it, by inserting the identity
   `vcomp unit counit = unitCell` of the companion of `g` between the two cells.
3. *Cells between companions.* For `h : x ⟶ y`, `h' : x' ⟶ y'`, `f : x ⟶ x'`, `g : y ⟶ y'`
   there is a bijection `Cell (h_!) (h'_!) f g ≃ Cell (U_x) (U_{y'}) (f ≫ h') (h ≫ g)`,
   compatible with tight and with loose composition of cells. When `h ≫ g = f ≫ h'` the cell
   corresponding to the unit cell of the common composite is a commuter if `f` and `g` have
   companions. In a unit-pure double category the right-hand side is the type of proofs of
   `f ≫ h' = h ≫ g`.
4. *Naturality.* For `α : Cell m n f g` and globular cells `γ : m' ⟶ m`, `δ : n ⟶ n'`, the cell
   `(vcomp γ (vcomp α δ))_!` is the composite `(γ ⊙ g_!) ≫ α_! ≫ (f_! ⊙ δ)` in the category of
   loose arrows from the source of `m` to the target of `n`.

Consequently commuters are closed under loose composition, under tight composition, and under
composition with globular isomorphisms, and the same holds for cocommuters by passing to
`Dˡᵒᵖ`. A tight transformation `τ` between normal lax double functors has `τ (f_!)` a commuter
whenever the components of `τ` have companions, and `(τ (f_!))_!` is the canonical isomorphism
between the two companions of `F f ≫ τ = τ ≫ G f`.

**Checks.**

- With the companion of an identity chosen to be the loose identity, `(cellId m)_!` is the
  composite of unitors `m ⊙ U_b ≅ m ≅ U_a ⊙ m`.
- In a flat equipment all four statements hold without computation, and a cell is a commuter
  iff `f_! ⊙ n ≤ m ⊙ g_!`.

*Needs:* 4.1; Equipments 2.2, 2.4, 2.5. *Reference:* [Pa, Lemmas A.8–A.12 and Lemma 2.11].

### 4.3 Comonoid homomorphisms

In a cartesian double category a loose arrow `m : a ⇸ b` is a *comonoid homomorphism* when the
diagonal cell `Cell m (m × m) Δ_a Δ_b` and the cell `Cell m I !_a !_b` are commuters, that is,
when the canonical globular cells

```text
m ⊙ (Δ_b)_! ⟶ (Δ_a)_! ⊙ (m × m)        m ⊙ (!_b)_! ⟶ (!_a)_! ⊙ I
```

are invertible; it is a *monoid homomorphism* when the two cells are cocommuters.

**Theorem.** In a cartesian equipment every companion `f_!` is a comonoid homomorphism and
every conjoint `f^*` is a monoid homomorphism. The proof applies the last statement of 4.2 to
the tight transformations `Δ` and `!`, using `f_! × f_! ≅ (f × f)_!` from 1.1.

**API.** Comonoid homomorphisms contain the loose identities and are closed under loose
composition and under products; for a comonoid homomorphism `m : a ⇸ b` and `p q : b ⇸ c` the
canonical cell `m ⊙ (p ∧ q) ⟶ (m ⊙ p) ∧ (m ⊙ q)` of 1.2 is invertible when `D` is a cartesian
equipment.

**Checks.**

- In `RelDbl` a relation is a comonoid homomorphism iff it is the graph of a function, and a
  monoid homomorphism iff its opposite is.
- In `SpanDbl (Type u)` a span is a comonoid homomorphism iff its left leg is a bijection.

*Needs:* 4.1, 4.2, 1.1, 1.2. *Reference:* [Pa, Definition 4.2, Proposition 4.3 and
Remark 4.4].

### Examples

- The projection cells of 1.1 are commuters and cocommuters.
- The cartesian cell `Cell (f_! ⊙ n) n f 𝟙` of a restriction along `(f, 𝟙)` is a commuter, and
  the cartesian cell `Cell (n ⊙ g^*) n 𝟙 g` of a restriction along `(𝟙, g)` is a cocommuter.

### Dependencies

Layers 0 and 1; Equipments Layer 2.

## Layer 5: examples

### 5.1 Relations

`RelDbl.{u}` is a cartesian and cocartesian equipment. The product of `m : X ⇸ Y` and
`m' : X' ⇸ Y'` is `fun p q => m p.1 q.1 ∧ m' p.2 q.2`, the terminal loose arrow is the total
relation `fun _ _ => True` on `PUnit`, the coproduct is the relation on sums relating `inl x`
to `inl y` when `m x y`, `inr x'` to `inr y'` when `m' x' y'`, and nothing else, and the initial loose arrow is
the relation on `PEmpty`. It is flat and unit-pure, has strong monic tabulators, satisfies the
internal and external Beck–Chevalley conditions, and `(f, g)^*` preserves local coproducts.

**Checks.** Each formula recorded as a Check for `RelDbl` in Layers 1–4, proved by unfolding;
`m ∧ (n ∨ p) = (m ∧ n) ∨ (m ∧ p)`.

*Needs:* Layers 0–4; Equipments 4.1.

### 5.2 Spans

For a category `C` with finite limits, `SpanDbl C` is a cartesian equipment: the product of
spans is the span of products, and the comparison cells of 0.1 are invertible because finite
products commute with pullbacks. It is unit-pure, has strong tabulators, satisfies both
Beck–Chevalley conditions, and its span comparison functor is isomorphic to the identity.
`SpanDbl (Type u)` is also cocartesian, with coproducts of spans computed on apexes.

**Checks.**

- `SpanDbl C` is flat iff `C` is thin, so the local products of 1.2 are not infima in general.
- The tabulator of `⊤_{a,b}` is `a × b`.

*Needs:* Layers 0–4; Equipments 4.2; Mathlib `HasFiniteLimits`. *Reference:* [Al,
Proposition 4.2.7, Examples 4.3.9 and 5.2.2]; [LP, Example 4.6].

### 5.3 Cospans

For a category `C` with finite colimits, `CospanDbl C` is a cocartesian equipment, by 5.2
applied to `Cᵒᵖ` and the isomorphism of Equipments 4.3. It is unit-pure. If `C` has pullbacks
it has tabulators, the tabulator of `a → s ← b` being the pullback, and `l^* ⊙ r_!` is then the
pushout cospan `a → a ⊔_T b ← b`. If `C` has finite products, `CospanDbl C` is precartesian.

**Checks.**

- `CospanDbl (Type u)` is precartesian and not cartesian: for the cospan `m : ∅ ⇸ ∅` with apex
  `PUnit`, the apex of `(m × m) ⊙ (m × m)` has two elements and the apex of
  `(m ⊙ m) × (m ⊙ m)` has four.
- `CospanDbl (Type u)` does not satisfy the internal Beck–Chevalley condition: the square with
  `P = A = B = ∅` and `C = PUnit` is a pullback and its comparison is not invertible.

*Needs:* Layers 0–3; Equipments 4.3; Mathlib `HasFiniteColimits`.

### 5.4 Profunctors

`ProfDbl.{u}` is a cartesian equipment: the product of profunctors is the pointwise product
over the product categories, and the comparison cells of 0.1 are invertible because coends
commute with finite products in `Type u`. It is not flat and not unit-pure, it has tabulators
(the two-sided category of elements), and the tabulator of `F_! ⊙ G^*` is a comma category.

**Checks.**

- The local product of 1.2 in `ProfDbl` is the pointwise product of profunctors.
- For the terminal category `1`, cells `Cell (U_1) (U_C) x y` with frames picking objects
  `x`, `y` of `C` are the morphisms between `x` and `y`.

*Needs:* Layers 0–3; Equipments 4.4; Mathlib `Profunctor`, `Profunctor.comp`.
*Reference:* [Al, Example 4.3.10].

### Examples

- The table of properties: relations (cartesian, cocartesian, flat, unit-pure, strong
  tabulators, Beck–Chevalley), spans (cartesian, unit-pure, strong tabulators,
  Beck–Chevalley), cospans (cocartesian, unit-pure, tabulators), profunctors (cartesian,
  tabulators).

### Dependencies

Layers 0–4; Equipments Layer 4; Mathlib `HasFiniteLimits`, `HasFiniteColimits`, `Profunctor`.

## Downstream consumers

- [DoubleCategoriesOfRelations](../DoubleCategoriesOfRelations/README.md) uses cartesian
  double categories and functors (0.1, 0.2), cartesian equipments and local products (Layer 1
  and 1.2), the Frobenius comparison cell (1.4), tabulators and strong tabulators (2.1, 2.2),
  unit-purity (2.3), inclusions and monomorphisms (2.4), the internal Beck–Chevalley condition
  and pullbacks from tabulators (3.1, 3.2) and the calculus of commuters (4.1, 4.2).
- [DoubleCategoricalQuantification](../DoubleCategoricalQuantification/README.md) uses
  cartesian and cocartesian double categories and cartesian functors (0.1–0.3), local products
  and coproducts (1.1–1.3), tabulators and strong tabulators (2.1, 2.2), unit-purity (2.3), the
  Beck–Chevalley conditions (3.1–3.3) and commuter and cocommuter cells (4.1).
- [Equipments](../Equipments/README.md) is a supplier; its 1.4 points to the adjoint `×` of
  0.1 here, and its 3.4 points to Layer 3 here for invertibility of its comparison.

## Scope and ownership

The implementation belongs in `TauCeti/CategoryTheory/DoubleCategory/`, with Layer 0 under
`DoubleCategory/Cartesian/`, Layer 1 under `DoubleCategory/Cartesian/Local/`, Layer 2 under
`DoubleCategory/Tabulator/`, Layer 3 under `DoubleCategory/BeckChevalley/`, Layer 4 under
`DoubleCategory/Commuter/`, and the verifications of Layer 5 beside the example files of
Equipments. Names in `Suggested.lean` illustrate interfaces and are not mandated spellings; the
implementation uses the pseudo double categories, companions and conjoints of Equipments in
place of the copies that file carries.

This roadmap owns cartesian, precartesian and cocartesian double categories and their
functors, local finite products and coproducts, the Frobenius comparison cell as a
construction, one-dimensional tabulators, unit-purity, the internal and external
Beck–Chevalley conditions, the span comparison functor and commuters. It does not own: pseudo
double categories, equipments and the example double categories (Equipments); discrete
objects, the modular law, invertibility of the Frobenius cell and double categories of
relations of a regular category (DoubleCategoriesOfRelations); right adjoints to restriction
and the laws of quantification (DoubleCategoricalQuantification); locally posetal cartesian
bicategories (BicategoriesOfRelations).

The following are outside this roadmap, and no target here depends on them: Eilenberg–Moore
objects for copointed endomorphisms and the characterization of span double categories
[Al, §§3.3, 5.1, 5.3], whose Theorem 5.3.2 holds only with the additional hypothesis recorded
in [HN, Remark 4.3.21]; the two-dimensional universal property of tabulators and general
double limits; lax and iso-strong finite products indexed by spans and the double category of
families [Pa2]; protransformations, modifications and the transposition theorems of
[Pa, §§2–4] other than the statements of Layer 4; general cartesian bicategories and the
passage from a cartesian equipment to one.

## Exact supplier contracts

### From Mathlib

- `Mathlib/CategoryTheory/Limits/Shapes/FiniteProducts.lean`,
  `BinaryProducts/BinaryProducts.lean`, `BinaryProducts/BinaryFan.lean`, `Terminal.lean` and
  `IsTerminal.lean` supply `HasFiniteProducts`, `HasFiniteCoproducts`, `BinaryFan`,
  `prod.lift`, `coprod.desc`, `Limits.diag`, `Limits.codiag`, `IsTerminal`, `IsInitial`.
- `Mathlib/CategoryTheory/Limits/Preserves/Finite.lean` supplies `PreservesFiniteProducts` and
  `PreservesFiniteCoproducts`; `Mathlib/CategoryTheory/Adjunction/Limits.lean` supplies
  preservation of limits by right adjoints.
- `Mathlib/CategoryTheory/Limits/Shapes/Pullback/HasPullback.lean`,
  `Pullback/IsPullback/Defs.lean` and `Pullback/IsPullback/Basic.lean` supply `HasPullbacks`,
  `IsPullback`, `IsPushout` and their pasting lemmas; `Pullback/Mono.lean` supplies the kernel
  pair characterization of monomorphisms.
- `Mathlib/CategoryTheory/Adjunction/Basic.lean` and `Adjunction/Mates.lean` supply
  `Adjunction`, `Adjunction.homEquiv`, `Functor.IsRightAdjoint` and `mateEquiv`;
  `Mathlib/CategoryTheory/Bicategory/Adjunction/Mate.lean` supplies `Bicategory.mateEquiv`.
- `Mathlib/CategoryTheory/Monoidal/Cartesian/Basic.lean` supplies
  `CartesianMonoidalCategory`.
- `Mathlib/CategoryTheory/EpiMono.lean` supplies `Mono` and `Epi`.
- `Mathlib/CategoryTheory/Profunctor/Basic.lean` and `Comp.lean` supply the profunctors of 5.4.

Mathlib has no double categories and none of the notions owned here. If Mathlib adopts a
definition of pseudo double category, this roadmap follows Equipments onto it.

### From Tau Ceti

No Tau Ceti file outside the implementation of Equipments is consumed directly.

### From Equipments

- 0.1–0.4: pseudo double categories, `D₁`, `D(a, b)`, `IsFlat`, the duals `Dᵗᵒᵖ`, `Dˡᵒᵖ`,
  products and the terminal double category.
- 1.1–1.5: lax, oplax and pseudo double functors, tight transformations, `DblCat`,
  `DblCatLax`, `DblCatOplax`, finite products in `DblCat`, the unpacked form of adjunctions and
  doctrinal adjunction, and the action on loose bicategories.
- 2.1–2.5: companions, conjoints, their functoriality, `f_! ⊣ f^*`, sliding, and preservation
  by normal lax functors.
- 3.1–3.6: cartesian and opcartesian cells, the characterization of equipments, the formulas
  for restriction and extension, inclusions and covers, `∐_{f,g} ⊣ (f, g)^*` with its
  comparison cell and the expression of that cell through the comparison cells of the two
  squares, preservation by double functors, and the tight 2-category.
- 4.1–4.4: `RelDbl`, `SpanDbl C`, `CospanDbl C`, `ProfDbl` and the double functors between
  them.

## References

- [Al] E. Aleiferi, *Cartesian double categories with an emphasis on characterizing spans*,
  PhD thesis, Dalhousie University, 2018.
  [arXiv:1809.06940v1](https://arxiv.org/abs/1809.06940v1).
- [LP] M. Lambert and E. Patterson, *Cartesian double theories: a double-categorical framework
  for categorical doctrines*, Advances in Mathematics 444 (2024), 109630.
  [arXiv:2310.05384v3](https://arxiv.org/abs/2310.05384v3).
- [Pa] E. Patterson, *Transposing cartesian and other structure in double categories*,
  Journal of Pure and Applied Algebra 230 (2026), no. 4, 108233.
  [arXiv:2404.08835v3](https://arxiv.org/abs/2404.08835v3). Item numbers are those of version
  3; earlier versions number the appendix differently.
- [Pa2] E. Patterson, *Products in double categories, revisited*,
  [arXiv:2401.08990v2](https://arxiv.org/abs/2401.08990v2).
- [GP99] M. Grandis and R. Paré, *Limits in double categories*, Cahiers de Topologie et
  Géométrie Différentielle Catégoriques 40 (1999), no. 3, 162–220.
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
