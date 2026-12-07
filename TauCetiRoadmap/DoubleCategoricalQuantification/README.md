# Roadmap: quantification and modality in double categories of relations

**Summary.** Build right adjoints to restriction in an equipment, and derive the universal
quantifiers, necessity operators, exponentials and first-order logic that they give in a double
category of relations. In an equipment, restriction of loose arrows along a pair of tight
arrows is substitution and its left adjoint, extension, is existential quantification. A right
adjoint to restriction is a *dependent product*, and in a double category of relations `D`
that has them:

- relational division, the query "all `x` related to every element of a list", is a
  restriction followed by a dependent product;
- for a loose arrow `r : x ⇸ y` the possibility operator `◇_r = r ⊙ −` on predicates has a
  necessity operator `□_r` computed from the tabulator of `r` and a dependent product, with
  `◇_{r°} ⊣ □_r`;
- if `D` also has strong tabulators then every hom-category `D(x, y)` is cartesian closed, with
  `m ⊃ p = ∏_{d,c} (U ⊃ (d, c)^* p)` for the tabulator `(d, c)` of `m`;
- if `D` is also cocartesian and its products distribute over its coproducts globally, then
  meets distribute over joins in every `D(x, y)`;
- consequently the source–target functor of `D` is a regular, coherent or first-order fibration
  in the sense of Jacobs, according to the structure assumed, and `D` interprets first-order
  logic, the modal axiom (K) and the description logic of attributive concept languages.

The results are those of Lambert [La26]; where a statement or proof here differs from the
source, the subsection says how.

The roadmap is the last of a chain. Pseudo double categories, restriction, extension and the
model of relations between types come from [Equipments](../Equipments/README.md). Cartesian and
cocartesian structure, local products and coproducts, tabulators and the Beck–Chevalley
conditions come from [CartesianDoubleCategories](../CartesianDoubleCategories/README.md).
Double categories of relations, the converse of a loose arrow, the modular laws and Frobenius
reciprocity come from [DoubleCategoriesOfRelations](../DoubleCategoriesOfRelations/README.md)
and [BicategoriesOfRelations](../BicategoriesOfRelations/README.md). The classes of fibrations
and the soundness theorem for predicate logic come from
[LogicFibrations](../LogicFibrations/README.md). What is new here is everything that involves a
right adjoint to restriction, global distributivity, and the assembly of the results into
statements about fibrations.

Layer 0 treats predicates, possibility and adjoint modalities, which need no right adjoints.
Layer 1 defines dependent products and their Beck–Chevalley condition and treats relational
division and data instances. Layer 2 constructs necessity from tabulators. Layer 3 proves local
cartesian closure. Layer 4 treats negation and distributivity. Layer 5 states the fibrational
results, the modal axioms and the interpretation of description logic.

## Conventions

**Inherited conventions.** Terminology, the frame order of cells, diagrammatic composition and
the notation `f_!`, `f^*`, `(f, g)^*`, `∐_{f,g}`, `D(a, b)`, `U_a`, `⊙` are those of
[Equipments](../Equipments/README.md). For `f : a ⟶ x`, `g : b ⟶ y`, `n : x ⇸ y` and
`m : a ⇸ b`,

```text
(f, g)^* n = f_! ⊙ n ⊙ g^* : a ⇸ b          ∐_{f,g} m = f^* ⊙ m ⊙ g_! : x ⇸ y
```

and `∐_{f,g} ⊣ (f, g)^*`. Lambert writes "arrow" for a tight arrow and "proarrow" for a loose
arrow.

**Standing hypotheses.** A *double category of relations* is the structure of
DoubleCategoriesOfRelations 0.1: a flat cartesian equipment in which every object is
discrete. Flatness makes every `D(x, y)` a thin category. Unit-purity is not part of that
definition (DoubleCategoriesOfRelations 1.5) and is named as a hypothesis where it is used,
which is exactly where pullback squares are required to satisfy Beck–Chevalley. In a thin
category the roadmap writes `m ≤ n` for the existence of a globular cell and `m ≅ n` for
`m ≤ n` and `n ≤ m`; equalities between loose arrows in [La26] are isomorphisms in this sense,
and every statement below is stated and proved up to isomorphism. Where a hom-category is not
assumed thin, as in 4.1 and 5.3, `m ≤ n` still asserts only that a globular cell `m ⇒ n`
exists. Each subsection names the hypotheses it uses. Statements that hold in every equipment
or every cartesian equipment are stated at that generality.

**Double ologs.** A *double olog* is a small double category of relations
(DoubleCategoriesOfRelations 5.1); [La26] adds that it is finitely presented. No definition or
theorem of [La26] uses smallness or a presentation, and the model `RelDbl` of relations
between types is not small. The roadmap therefore states everything for double categories of
relations and uses the adjectives of [La26] for the
additional structure: a *`∏`-double category of relations* (1.2) is what [La26] calls a
`∏`-double olog when it is small, and an *FOML double category of relations* (5.2) is an FOML
double olog when it is small.

**Predicates.** `1` is the terminal object of the tight category and `!_x : x ⟶ 1` the unique
arrow. A *predicate* on `x` is a loose arrow `x ⇸ 1`; `Pred x := D(x, 1)`. For a tight arrow
`f : a ⟶ x`, the roadmap abbreviates the one-sided functors on predicates as

```text
f^* := (f, 𝟙)^* : Pred x ⥤ Pred a      ∐_f := ∐_{f,𝟙} : Pred a ⥤ Pred x      ∏_f := ∏_{f,𝟙}
```

so `f^* φ ≅ f_! ⊙ φ` and `∐_f ψ ≅ f^* ⊙ ψ`, the second `f^*` being the conjoint. The context
always separates the functor `f^*` on predicates from the conjoint loose arrow `f^*`.

**Local structure.** `m ∧ n` and `⊤` are the binary product and terminal object of `D(x, y)`
in a cartesian equipment, `m ∨ n` and `⊥` the binary coproduct and initial object in a
cocartesian equipment (CartesianDoubleCategories 1.2, 1.3), written `⊤_{x,y}` and `⊥_{x,y}`
when the endpoints are not clear. DoubleCategoriesOfRelations writes `⊤m` with one loose
argument for a tabulator; this roadmap names tabulators by their object `T` and legs `(d, c)`.
The exponential of `p` by `m` in `D(x, y)` is written `m ⊃ p`; Lambert also writes `p^m` and
`m ⇒ p`.

**Converse.** `r° : y ⇸ x` is the converse, or reverse, of `r : x ⇸ y` in a double category
of relations (DoubleCategoriesOfRelations 1.2). Lambert writes `r†` for the extension of the
loose identity of the tabulator along its legs in exchanged order; `r† ≅ r°` by
DoubleCategoriesOfRelations 1.2 (see 2.2).

**The model.** `RelDbl` is the double category of types, functions and relations of Equipments
4.1. A predicate on `X` in `RelDbl` is a relation `X → PUnit → Prop`, identified with a subset
of `X`.

**Running example.** Several Checks use the relation `R` of divisibility, `R x y ↔ x ∣ y`,
between the four-element type `X₀ = {1, 2, 3, 5}` and the three-element type `Y₀ = {4, 6, 9}`,
and the subset `S` of `Y₀`:

```text
R = { (1, 4), (1, 6), (1, 9), (2, 4), (2, 6), (3, 6), (3, 9) }          S = {4, 6}
```

The element `1` is related to everything, `2` to exactly the elements of `S`, `3` to one
element of `S` and one outside it, and `5` to nothing.

**Names.** Names in code font that are not Mathlib or Tau Ceti declarations are proposed names.
`Suggested.lean` declares `depProd`, `gc_bicompl_depProd`, `u_le_of_le_l`,
`u_le_u_u_of_l_l_le`, `depProd_iff_mem_kernImage`, `inf_le_iff_le_pi`, `map_himp_of_frobenius`,
`u_himp_le` and `l_inf_u_le`; the subsections that they belong to name them.

## Layer 0: predicates, possibility and adjoint modalities

### 0.1 Predicates

For an equipment `D` with a terminal object in its tight category, define `Pred x := D(x, 1)`
and, for a tight arrow `φ : s ⟶ y`, the *predicate of `φ`*

```text
φ̂ := φ^* ⊙ (!_s)_! : y ⇸ 1,
```

the conjoint of `φ` followed by the companion of `s ⟶ 1`. Equivalently `φ̂ = ∐_φ ((!_s)_!)`,
and `φ̂` is the extension of `U_s` along `(φ, !_s)`.

**API.**

- `Pred` is a pseudofunctor `Dᵒᵖ ⥤ Cat` by `f ↦ f^*`, the restriction of the pseudofunctor of
  Equipments 3.4 to pairs `(f, 𝟙_1)`, and `∐_f ⊣ f^*`.
- In a cartesian equipment `(!_x)_!` is the terminal object `⊤` of `Pred x`, so
  `φ̂ ≅ ∐_φ ⊤`.
- `(ψ ≫ φ)^ ≅ ∐_φ ψ̂`, and `(𝟙_y)^ ≅ ⊤`.
- For a pseudo double functor `F` between equipments that preserves the terminal object,
  `F φ̂ ≅ (F φ)^`.

**Checks.**

- In `RelDbl`, `φ̂ = Set.range φ`, `f^* φ = f ⁻¹' φ` and `∐_f ψ = f '' ψ`.
- In `RelDbl`, `φ̂` and `ψ̂` are isomorphic for `φ : Bool → PUnit` and `ψ : PUnit → PUnit`.
  The predicate of an arrow does not determine the arrow, and `φ` is not assumed monic.

*Needs:* Equipments 3.2, 3.4; CartesianDoubleCategories 1.2.
*Reference:* [La26, Construction 5.1].

### 0.2 Possibility

For a loose arrow `r : x ⇸ y` of an equipment define the *possibility* functor

```text
◇_r := r ⊙ − : Pred y ⥤ Pred x.
```

For a tight arrow `φ : s ⟶ y` define also the predicate obtained by a restriction followed by
an extension,

```text
∐_{𝟙,!_s} ((𝟙, φ)^* r) : x ⇸ 1,
```

and the canonical globular cell from it to `r ⊙ φ̂` induced by the opcartesian cell of the
extension. Prove that this cell is invertible in every equipment: with restrictions and
extensions computed by companions and conjoints (Equipments 3.2), both sides are composites of
`r`, `φ^*` and `(!_s)_!`, and the comparison is the composite of an associator with the
isomorphisms `(𝟙)_! ≅ U ≅ (𝟙)^*`. The source leaves the proof as an exercise; the statement
needs neither cartesian structure nor `φ` monic.

**API.**

- `◇` is functorial in both arguments, and pseudofunctorial in `r`:
  `◇_{U_x} ≅ 𝟭`, `◇_{r ⊙ s} ≅ ◇_s ⋙ ◇_r`, with the coherence inherited from the loose
  bicategory.
- `◇_{f_!} ≅ f^*` and `◇_{f^*} ≅ ∐_f` for a tight arrow `f`.
- The isomorphism `∐_{𝟙,!} ((𝟙, φ)^* r) ≅ ◇_r φ̂`, natural in `r`.
- In a flat equipment, `◇_r` is monotone in `r` and in the predicate.

**Checks.**

- In `RelDbl`, `◇_r φ = {x | ∃ y, r x y ∧ y ∈ φ}`. With the relation written as a subset of
  the product this is Mathlib's `SetRel.preimage r φ`, and `◇_{r ⊙ s} ≅ ◇_s ⋙ ◇_r` is
  `SetRel.preimage_comp`.
- For the running example, `◇_R S = {1, 2, 3}`: `5` divides no element of `S`.
- In the double category of spans in `Type`, `◇_r` applied to the predicate of `φ : S → Y` is
  the span `X ← {(e, s) | tgt e = φ s} → PUnit`, where `e` ranges over the apex of `r`.

*Needs:* 0.1; Equipments 0.3, 2.3, 3.2, 3.3.
*Reference:* [La26, Construction 5.1, Proposition 5.2, Definition 5.3, and the display
opening §8]; [Sh, §4].

### 0.3 One-sided quantification

For a tight arrow `h : z ⟶ w` and an object `x` of an equipment, the adjunction
`∐_{𝟙,h} ⊣ (𝟙, h)^*` between `D(x, z)` and `D(x, w)` is postcomposition with the companion and
the conjoint:

```text
− ⊙ h_! ⊣ − ⊙ h^*.
```

Prove this, and the mirror statement `h^* ⊙ − ⊣ h_! ⊙ −` between `D(z, y)` and `D(w, y)`, as
instances of Equipments 3.4 and directly from `h_! ⊣ h^*` in the loose bicategory, and prove
that the two descriptions agree.

In a flat equipment the adjunction is the two-way rule `∐_{𝟙,h} m ≤ n ↔ m ≤ n ⊙ h^*`. For
`h = !_z` it is the rule for the existential quantifier over `z`.

**API.**

- `Cell m n (𝟙) h ≃ (m ⊙ h_! ⟶ n) ≃ (m ⟶ n ⊙ h^*)`.
- The existential quantifier `∃_z := − ⊙ (!_z)_! : D(x, z) ⥤ Pred x` and its right adjoint
  `− ⊙ (!_z)^*`.

**Checks.**

- In `RelDbl`, `∃_Z m = {x | ∃ z, m x z}`, and `φ ⊙ (!_Z)^* = {(x, z) | x ∈ φ}`.
- For the running example, `∃` applied to `R` is `{1, 2, 3}`, and applied to the converse of
  `R` is all of `Y₀`.

*Needs:* Equipments 2.3, 3.4.
*Reference:* [La26, Discussion 5.4]; [Sh, Theorem 4.1 and §5].

### 0.4 Adjoint modalities

For `r : x ⇸ y` in an equipment, an *adjoint modality* on `r` is a right adjoint
`□ : Pred x ⥤ Pred y` of `◇_r`. Lambert calls `□` *reverse necessity*, because it carries
predicates on the source of `r` to predicates on its target.

Let `D` be flat and `r : x ⇸ x` a *preorder*: `U_x ≤ r` and `r ⊙ r ≤ r`
(BicategoriesOfRelations 3.1). Prove:

1. `φ ≤ ◇_r φ` and `◇_r ◇_r φ ≤ ◇_r φ`, so `◇_r` is a closure operator;
2. for an adjoint modality `□` on `r`: `□ φ ≤ φ` and `□ φ ≤ □ □ φ`, so `□` is an interior
   operator and `□ □ φ ≅ □ φ`;
3. for every `r`, with no hypothesis beyond the adjunction: `φ ≤ □ ◇_r φ` and
   `◇_r □ ψ ≤ ψ`, the unit and counit.

The source states the second inequality of (2) as `□ □ ≤ □`; that inequality follows from
`□ ≤ 𝟭` alone, and the comonad law is the one stated here.

**API.**

- The structure of an adjoint modality, and uniqueness of `□` up to unique isomorphism.
- The order-theoretic form of (2) for a Galois connection on a preorder, to which the flat case
  reduces: `u_le_of_le_l` and `u_le_u_u_of_l_l_le` of `Suggested.lean`.
- The monad on `Pred x` of a preorder `r` in a general equipment, with unit and multiplication
  induced by the cells `U_x ⇒ r` and `r ⊙ r ⇒ r` of a monoid in the loose bicategory, and the
  comonad structure on `□`.

**Checks.**

- In `RelDbl` every `r` has an adjoint modality, `□ φ = {y | ∀ x, r x y → x ∈ φ}`.
- In `RelDbl` with `r` the order `≤` on `ℕ`: `◇_r {0} = {0}`, `□ {0} = {0}` and `□ {1} = ∅`,
  the last because `0 ≤ y` for every `y` and `0 ∉ {1}`.
- Symmetry of `r` is not used in (3): in `RelDbl` with `r` the order `≤` on `ℕ`,
  `φ ≤ □ ◇_r φ` and `◇_r □ ψ ≤ ψ` hold for all `φ`, `ψ`.

*Needs:* 0.2; BicategoriesOfRelations 3.1; Mathlib `Adjunction`, `GaloisConnection`,
`ClosureOperator`.
*Reference:* [La26, Definition 8.1, Proposition 8.2, Remark 8.3].

### Examples

- `RelDbl`: all of 0.1–0.4, with the formulas of the Checks proved as `Iff` statements about
  relations.
- The double category of spans in a category with pullbacks and a terminal object: 0.1–0.3.
- The running example: the three existential queries `∃` of `R`, `∃` of the converse of `R`,
  and `◇_R S`; compare the figure in [La26, §4].

### Dependencies

Layer 0 needs Equipments Layers 0, 2 and 3 and 4.1–4.2, the terminal object and local terminal
of CartesianDoubleCategories 0.1 and 1.2, and the definition of a preorder in
BicategoriesOfRelations 3.1. It uses no right adjoint to restriction.

## Layer 1: dependent products

### 1.1 Right adjoints to restriction

Let `D` be an equipment, `f : a ⟶ x` and `g : b ⟶ y`. A *dependent product along `(f, g)`* is
a right adjoint

```text
∏_{f,g} : D(a, b) ⥤ D(x, y)        (f, g)^* ⊣ ∏_{f,g}
```

so that globular cells `f_! ⊙ m ⊙ g^* ⇒ s` correspond naturally to globular cells
`m ⇒ ∏_{f,g} s`. `D` *has dependent products* when every pair of tight arrows has one.

Prove the elementary characterization: `(f, g)^*` has a right adjoint iff for every
`s : a ⇸ b` there are a loose arrow `∀_{f,g} s : x ⇸ y` and a globular cell
`ε_s : (f, g)^* (∀_{f,g} s) ⇒ s` such that every globular cell `ξ : (f, g)^* m ⇒ s` is
`(f, g)^* ξ̂ ≫ ε_s` for a unique globular cell `ξ̂ : m ⇒ ∀_{f,g} s`. Naturality of `ε` is a
consequence.

**API.**

- The data `HasDependentProduct f g` (a chosen right adjoint with its adjunction) and the
  property that all exist; uniqueness of `∏_{f,g}` up to unique isomorphism.
- `∏_{𝟙,𝟙} ≅ 𝟭` and `∏_{h ≫ f, k ≫ g} ≅ ∏_{h,k} ⋙ ∏_{f,g}`, the conjugates of the
  pseudofunctoriality isomorphisms of restriction, making `(f, g) ↦ ∏_{f,g}` a pseudofunctor
  `D × D ⥤ Cat`.
- In a cartesian equipment `∏_{f,g}` preserves `∧` and `⊤`. When `∏_{f,g}` exists,
  `(f, g)^*` preserves all colimits that exist in `D(x, y)`; in a cocartesian equipment it
  preserves `∨` and `⊥`.
- The one-sided forms `∏_{f,𝟙}` and `∏_{𝟙,g}`, with `∏_{f,g} ≅ ∏_{f,𝟙} ⋙ ∏_{𝟙,g}`.
- In a flat equipment, the two-way rule `(f, g)^* m ≤ s ↔ m ≤ ∏_{f,g} s`.
- A double category of relations with division (DoubleCategoriesOfRelations 4.1) has dependent
  products: `∏_{f,𝟙} s ≅ s / f_!`, `∏_{𝟙,g} s ≅ s ∖ g^*` and `∏_{f,g} s ≅ (s / f_!) ∖ g^*`.

**Checks.**

- `RelDbl` has dependent products:
  `∏_{f,g} s = {(x, y) | ∀ a b, f a = x → g b = y → s a b}`. In Mathlib's terms restriction
  `(f, g)^* n` is `Function.bicompl n f g`, extension `∐_{f,g} m` is `Relation.Map m f g`, and
  `∐_{f,g} ⊣ (f, g)^*` is `Relation.map_le_iff_le_bicompl`. With relations written as subsets
  of the product, restriction is `Set.preimage (Prod.map f g)`, the dependent product is
  `Set.kernImage (Prod.map f g)` and `(f, g)^* ⊣ ∏_{f,g}` is `Set.preimage_kernImage`. The
  curried form of the dependent product, beside `Function.bicompl` and `Relation.Map`, is
  `depProd` of `Suggested.lean`, with `depProd_iff_mem_kernImage` and `gc_bicompl_depProd`.
- In `RelDbl`, on predicates `∏_f ψ = Set.kernImage f ψ = {y | ∀ a, f a = y → a ∈ ψ}`, with
  `∐_f ⊣ f^* ⊣ ∏_f` given by `Set.image_preimage` and `Set.preimage_kernImage`, and for
  `m : X ⇸ Y`, `∏_{𝟙,!_Y} m = {x | ∀ y, m x y}`.
- The double category of spans in `Type` has dependent products: `D(X, Y)` is the slice of
  `Type` over `X × Y`, restriction is pullback, and `∏_{f,g}` is the dependent product of
  families of types along `f × g`.
- Dependent products are not computed by composition with a loose arrow: in `RelDbl`, for
  `f : Bool → PUnit`, `∏_f {true} ∨ ∏_f {false} = ∅` and `∏_f ({true} ∨ {false}) = ⊤`, whereas
  every functor `k ⊙ −` between hom-categories of `RelDbl` preserves `∨`.
- The double category of relations in compact Hausdorff spaces does not have dependent
  products: with `e : 1 ⟶ ℕ ∪ {∞}` the point at infinity of the one-point compactification,
  `e^*` on predicates, which are the closed subsets, sends the join of the closed points `{n}`,
  the whole space, to `⊤`, and each `{n}` to `⊥`.

*Needs:* Equipments 3.4; Mathlib `Adjunction`, `Adjunction.adjunctionOfCostructuredArrowTerminals`,
`isLeftAdjoint_iff_hasTerminal_costructuredArrow`, `conjugateEquiv`.
*Reference:* [La26, opening of §6, Proposition 6.1, Remark 6.2]; Mac Lane [ML, §IV.1,
Theorem 2].

### 1.2 The Beck–Chevalley condition for dependent products

Consider a pair of commutative squares of tight arrows, as in Equipments 3.4:

```text
        h                    k
   a' ────→ a           b' ────→ b
   │        │           │        │
 f │        │ p       g │        │ q
   ↓        ↓           ↓        ↓
   x' ────→ x           y' ────→ y
        u                    v
```

When the dependent products exist, define the comparison
`(u, v)^* ∏_{p,q} s ⟶ ∏_{f,g} (h, k)^* s` for `s : a ⇸ b` as the mate of the
pseudofunctoriality isomorphism `(f, g)^* (u, v)^* ≅ (h, k)^* (p, q)^*`. Dependent products
*satisfy Beck–Chevalley* when this comparison is invertible for every pair of pullback squares.

Prove the mate theorem: the comparison for `∏` on a pair of squares is the conjugate, under
`∐ ⊣ (−)^* ⊣ ∏`, of the comparison `∐_{h,k} (f, g)^* ⟶ (p, q)^* ∐_{u,v}` for `∐` on the
transposed pair of squares. Hence if `D` has dependent products and extensions satisfy
Beck–Chevalley for every pair of pullback squares (CartesianDoubleCategories 3.3), then
dependent products satisfy Beck–Chevalley, the transpose of a pullback square being a pullback
square.

A *`∏`-double category of relations* is a double category of relations with dependent products
satisfying Beck–Chevalley. Prove: a unit-pure double category of relations with strong
tabulators and dependent products is a `∏`-double category of relations, and its extensions
satisfy Beck–Chevalley for every pair of pullback squares. The proof is
CartesianDoubleCategories 3.2 (3) and 3.3 followed by the mate theorem. The tight category is
not assumed to have pullbacks; the condition quantifies over the squares that are pullbacks.

[La26, Lemma 7.1] states the last result without the hypothesis of unit-purity, deriving it
from discreteness by [HN, Lemma 4.1.9], which concerns equipments that are flat and unit-pure
(DoubleCategoriesOfRelations 1.5); here unit-purity is a hypothesis, which holds whenever
there is a subobject comprehension scheme (DoubleCategoriesOfRelations 2.3).

**API.**

- The comparison cell, its naturality in `s`, its compatibility with pasting of squares, and
  the mate theorem as an instance of LogicFibrations 2.3 for the source–target fibration.
- The class of `∏`-double categories of relations and the theorem for strong tabulators.
- Beck–Chevalley for `∐` as a rewrite rule in a flat equipment:
  `∐_{f,g} ((h, k)^* m) ≅ (u, v)^* (∐_{p,q} m)`.

**Checks.**

- `RelDbl` is a unit-pure `∏`-double category of relations with strong tabulators.
- In `RelDbl` the comparison for `∏` can fail to be invertible on a commutative square that is
  not a pullback. Take the left square with `a' = x' = x = PUnit`, `a = Bool`,
  `h : PUnit → Bool` constant at `true`, `f = u = 𝟙` and `p = !`, and the right square of
  identities on `PUnit`. For a predicate `s` on `Bool`,
  `(u, 𝟙)^* ∏_{p,𝟙} s = {⋆ | true ∈ s ∧ false ∈ s}` and `∏_{f,𝟙} (h, 𝟙)^* s = {⋆ | true ∈ s}`.
- [La26, Example 7.3]: for a relation `M` from individuals to clans, a function `L` from clans
  to factions and a faction `e : PUnit → Faction`, with `C_e` the fibre of `L` over `e` and
  `i : C_e → Clan` its inclusion, the pair consisting of the identity square on individuals and
  the pullback square `(i, !, L, e)` gives
  `(𝟙, e)^* (∐_{𝟙,L} M) ≅ ∐_{𝟙,!} ((𝟙, i)^* M)`: both sides are
  `{x | ∃ c, M x c ∧ L c = e}`.

*Needs:* 1.1; Equipments 3.4; CartesianDoubleCategories 2.2, 2.3, 3.1–3.3;
DoubleCategoriesOfRelations 1.5, 2.3; LogicFibrations 2.2, 2.3; Mathlib `mateEquiv`,
`conjugateEquiv`, `IsPullback`.
*Reference:* [La26, Definition 6.3, Remark 6.4, Lemma 7.1, Remark 7.2, Example 7.3];
[Al, §5.2, Proposition 5.2.3]; [HN, Lemma 4.1.9];
[Ja, §1.9].

### 1.3 Relational division

For `r : x ⇸ y` and `φ : s ⟶ y` in an equipment with a terminal object and dependent products,
define the *division of `r` by `φ`*

```text
r ÷ φ := ∏_{𝟙,!_s} ((𝟙, φ)^* r) : x ⇸ 1,
```

a restriction followed by a dependent product, the universal counterpart of
`∐_{𝟙,!_s} ((𝟙, φ)^* r) ≅ ◇_r φ̂` in 0.2.

**API.**

- Functoriality: `r ÷ φ` is covariant in `r`, and `r ÷ (ψ ≫ φ) ≅ ∏_{𝟙,!} ((𝟙, ψ)^* ((𝟙, φ)^* r))`.
- The universal property in a flat equipment: `p ≤ r ÷ φ ↔ p ⊙ (!_s)^* ≤ r ⊙ φ^*`.
- `r ÷ φ ≤ ◇_r φ̂` whenever `(!_s)^* ⊙ (!_s)_! ≅ U_1`, that is, whenever `!_s` is a cover
  (Equipments 3.3).
- In a double category of relations with division (DoubleCategoriesOfRelations 4.1),
  `r ÷ φ ≅ r ∖ (φ̂)°`, the right division of `r` by the converse `(φ̂)° : 1 ⇸ y` of the
  predicate of `φ`.

**Checks.**

- In `RelDbl`, `r ÷ φ = {x | ∀ s, r x (φ s)}`. This is Codd's division of `r` by the unary
  relation `Set.range φ`.
- For the running example with `φ` the inclusion of `S`: `R ÷ φ = {1, 2}`, the elements
  dividing every element of `S`.
- For the running example, `∏_{𝟙,!} R = {1}`, the elements dividing every element of `Y₀`, and
  `∏_{𝟙,!} R° = ∅`, because `5` divides no element of `Y₀`.
- In `RelDbl` with `s` empty, `r ÷ φ = ⊤` and `◇_r φ̂ = ⊥`, so the inequality
  `r ÷ φ ≤ ◇_r φ̂` requires the cover hypothesis.

*Needs:* 1.1, 0.2; Equipments 3.3; DoubleCategoriesOfRelations 4.1.
*Reference:* [La26, §2, the composite displayed before Example 6.5, Example 6.5, Remark 6.7];
Codd [Co].

### 1.4 Data instances

Let `D` be a `∏`-double category of relations. For a cartesian double functor
(CartesianDoubleCategories 0.2) `I : D ⥤ E` into an equipment with dependent products, define
the canonical comparison
`I (∏_{f,g} s) ⟶ ∏_{I f, I g} (I s)`, the transpose of the image of the counit under the
isomorphism `I ((f, g)^* m) ≅ (I f, I g)^* (I m)` of Equipments 3.5. `I` *preserves dependent
products* when the comparison is invertible. A *data instance* of `D` is an instance
`I : D ⥤ RelDbl` in the sense of DoubleCategoriesOfRelations 5.1, a strict cartesian double
functor that preserves tabulators when `D` has them, that preserves dependent products. The
definition of an instance does not use smallness of `D`.

Prove that a data instance induces a morphism of fibrations between the source–target
fibrations (LogicFibrations 0.4) that preserves reindexing, coproducts along every map and
products along every map, and that it commutes with `◇` (0.2), with division (1.3) and with
the predicate of an arrow (0.1).

**API.**

- The comparison cell and the property; closure under composition and identity.
- Preservation of `∐`, `(f, g)^*`, `∧`, `⊤`, `◇_r`, `φ̂` by every cartesian double functor
  between equipments, and of `∏` and `÷` by data instances.

**Checks.**

- The identity of `RelDbl` is a data instance.
- Preservation of dependent products is not automatic. The double functor
  `P : RelDbl ⥤ RelDbl` sending `X` to `Bool → X`, a function to postcomposition and a relation
  `r` to `{(u, v) | ∀ b, r (u b) (v b)}` is cartesian and pseudo. For `f : PUnit → Bool`
  constant at `true`, `g = 𝟙_PUnit` and `s = ⊥ : PUnit ⇸ PUnit`: `∏_{f,g} s = {(false, ⋆)}`,
  so `P (∏_{f,g} s)` contains `(u, v)` only for `u` constant at `false`, while
  `∏_{P f, P g} (P s)` contains `(u, v)` for every `u` that is not constant at `true`.

*Needs:* 1.2; Equipments 3.5; CartesianDoubleCategories 0.2; DoubleCategoriesOfRelations 0.3,
5.1; LogicFibrations 0.4, 2.2.
*Reference:* [La26, Definition 6.6]; Lambert–Patterson [LP, §3].

### Examples

- `RelDbl` with the formula of 1.1, proved by exhibiting the two-way rule.
- The running example: the two universal queries of the third Check of 1.3 and the division of
  the second, beside the existential three of Layer 0 and necessity in 2.2; compare the figure
  in [La26, §4].
- [La26, Example 7.3] as the third Check of 1.2.

### Dependencies

Layer 1 needs Layer 0, Equipments 3.4–3.5, CartesianDoubleCategories 0.2 and Layers 2 and 3,
DoubleCategoriesOfRelations 0.3, 1.5, 2.3, 4.1 and 5.1, and LogicFibrations 0.4 and 2.1–2.3.

## Layer 2: necessity from tabulators

Throughout this layer `D` is a cartesian equipment and `r : x ⇸ y` has a strong tabulator
`(d, c) : T ⟶ x × y` (CartesianDoubleCategories 2.1, 2.2), so `r ≅ d^* ⊙ c_!`, the extension
of `U_T` along `(d, c)`.

### 2.1 Possibility through the tabulator

Prove `◇_r ≅ c^* ⋙ ∐_d` as functors `Pred y ⥤ Pred x`: for a predicate `φ`,

```text
∐_d (c^* φ) ≅ d^* ⊙ c_! ⊙ φ ≅ r ⊙ φ.
```

With 0.2 this identifies three constructions of possibility: composition with `r`,
substitution and quantification along the legs of the tabulator, and, for the predicate of an
arrow, restriction followed by extension.

**API.** The natural isomorphism, and its naturality in `r` with respect to cells between
loose arrows with strong tabulators.

**Checks.**

- In `RelDbl`, `T = {p : X × Y // r p.1 p.2}`, `c^* φ = {t | t.1.2 ∈ φ}` and
  `∐_d (c^* φ) = {x | ∃ y, r x y ∧ y ∈ φ}`.
- In spans in `Type` every loose arrow is its own strong tabulator and the isomorphism is the
  identity of pullbacks.

*Needs:* 0.2; CartesianDoubleCategories 2.1, 2.2.
*Reference:* [La26, Definitions 8.4 and 8.5, Remark 8.6, Lemma 8.7].

### 2.2 Necessity

Assume in addition dependent products along `(d, 𝟙)` and `(c, 𝟙)`. Define

```text
□_r := c^* ⋙ ∏_d : Pred y ⥤ Pred x          r† := c^* ⊙ d_! : y ⇸ x
```

and the four operators

```text
◇_r  ≅ c^* ⋙ ∐_d : Pred y ⥤ Pred x          □_r  = c^* ⋙ ∏_d : Pred y ⥤ Pred x
◇_r† ≅ d^* ⋙ ∐_c : Pred x ⥤ Pred y          □_r† := d^* ⋙ ∏_c : Pred x ⥤ Pred y.
```

Prove `◇_r ⊣ □_r†` and `◇_r† ⊣ □_r`, by composing `∐_d ⊣ d^*` with `c^* ⊣ ∏_c` and
`∐_c ⊣ c^*` with `d^* ⊣ ∏_d`. So `□_r†` is an adjoint modality on `r` in the sense of 0.4, and
`□_r` is, up to unique isomorphism, the right adjoint of `r† ⊙ −`; in particular it does not
depend on the choice of tabulator.

In a double category of relations, `r† ≅ r°` by DoubleCategoriesOfRelations 1.2, and by its
2.1 the tabulator of `r°` is the tabulator of `r` with its legs exchanged, so that the operator
`□_{r°}` built from the tabulator of `r°` is the operator `□_r†` above.

**API.**

- The four functors, the two adjunctions, and `□_r` as the right adjoint of `◇_{r°}`.
- `□_r` preserves `∧` and `⊤`; `◇_r` preserves `∨` and `⊥` when `D` is cocartesian.
- For a tight arrow `f`, `□_{f_!} ≅ f^*`, so that `□_{f_!} ≅ ◇_{f_!}`, and `□_{f^*} ≅ ∏_f`.
- In a double category of relations with division (DoubleCategoriesOfRelations 4.1),
  `□_r φ ≅ φ / r°`, with no use of tabulators.
- `□_{r ⊙ s} ≅ □_s ⋙ □_r` when all the operators are defined, the conjugate of
  `◇_{(r ⊙ s)°} ≅ ◇_{r°} ⋙ ◇_{s°}`.
- Data instances that preserve tabulators commute with all four operators.

**Checks.**

- In `RelDbl`, `□_r φ = {x | ∀ y, r x y → y ∈ φ}` and `□_r† ψ = {y | ∀ x, r x y → x ∈ ψ}`.
  With the relation written as a subset of the product, `□_r` is Mathlib's `SetRel.core r`,
  `◇_{r°}` is `SetRel.image r`, the adjunction `◇_{r°} ⊣ □_r` is `SetRel.image_core_gc`, and
  the API bullets on `∧`, `⊤` and composites are `SetRel.core_inter`, `SetRel.core_univ` and
  `SetRel.core_comp`.
- For the running example, `□_R S = {2, 5}`: the elements all of whose multiples in `Y₀` lie in
  `S`, which holds of `5` vacuously. Compare `R ÷ S = {1, 2}` (1.3): division quantifies over
  `S`, necessity over the elements related to `x`.
- In `RelDbl`, `□_r ⊤ = ⊤`, and `□_r ⊥ = {x | ¬ ∃ y, r x y}`.

*Needs:* 2.1, 1.1; DoubleCategoriesOfRelations 1.2, 2.1, 4.1; Mathlib `Adjunction.comp`.
*Reference:* [La26, Definition 8.8, Remark 8.9, Lemma 8.10, Example 8.11]; Hermida [He, §3].

### 2.3 Modal laws

Let `D` be a double category of relations with strong tabulators and dependent products, and
`r : x ⇸ x`.

1. The axioms (B) hold for the pairs of 2.2: `φ ≤ □_r† ◇_r φ`, `◇_r □_r† ψ ≤ ψ`,
   `ψ ≤ □_r ◇_r† ψ`, `◇_r† □_r φ ≤ φ`.
2. If `r` is a preorder then so is `r†`, and `◇_r`, `◇_r†` are closure operators and `□_r`,
   `□_r†` interior operators (0.4).
3. If `r` is symmetric, `r° ≤ r`, then `r† ≅ r`, `◇_r ≅ ◇_r†`, `□_r ≅ □_r†` and
   `◇_r ⊣ □_r`. For an equivalence relation `r` the pair `(◇_r, □_r)` satisfies the laws of
   (1) and (2), which are the laws T, 4 and B of the modal system S5.

**Checks.**

- In `RelDbl` with `r` the order `≤` on `ℕ`: `◇_r {n} = {m | m ≤ n}`, `□_r {m | m ≥ n} =
  {m | m ≥ n}`, and `□_r ◇_r {n} = ∅` for every `n`, so `{n} ≤ □_r ◇_r {n}` fails and
  `◇_r ⊣ □_r` fails for a preorder that is not symmetric, while `◇_r† ⊣ □_r` holds.
- In `RelDbl` with `r` an equivalence relation, `◇_r φ` is the saturation of `φ` and `□_r φ`
  the union of the classes contained in `φ`.

*Needs:* 2.2, 0.4; BicategoriesOfRelations 3.1.
*Reference:* [La26, Lemma 8.10, Remark 8.12, Remark 8.3].

### Examples

- `RelDbl`: the four operators, with the formulas above.
- The running example: the necessity query `□_R S`; compare the figure in [La26, §4].
- A Kripke frame `(W, r)` is an object of `RelDbl` with a loose endomorphism; a valuation of a
  propositional letter is a predicate on `W`, and `◇_r`, `□_r` are the Kripke semantics of the
  modal operators.

### Dependencies

Layer 2 needs Layers 0 and 1, CartesianDoubleCategories 2.1–2.2 and
DoubleCategoriesOfRelations 1.2, 2.1 and 4.1.

## Layer 3: local cartesian closure

### 3.1 Exponentiable loose arrows

In a cartesian equipment, the product of `m, n : x ⇸ y` in `D(x, y)` is
`m ∧ n ≅ (Δ_x, Δ_y)^* (m × n) ≅ Δ_! ⊙ (m × n) ⊙ Δ^*` (CartesianDoubleCategories 1.2). A loose
arrow `m : x ⇸ y` is *exponentiable* when `m ∧ − : D(x, y) ⥤ D(x, y)` has a right adjoint
`m ⊃ −`. A cartesian equipment is *locally cartesian closed* when every loose arrow is
exponentiable.

**API.**

- The property and the chosen exponential; in a flat equipment the two-way rule
  `m ∧ n ≤ p ↔ n ≤ m ⊃ p`.
- Exponentiable loose arrows are closed under `∧` and contain `⊤`:
  `(m ∧ m') ⊃ p ≅ m ⊃ (m' ⊃ p)` and `⊤ ⊃ p ≅ p`.
- In a flat locally cartesian closed cartesian equipment that is also cocartesian, the order
  quotient of each `D(x, y)` is a Heyting algebra.

**Checks.**

- `RelDbl` is locally cartesian closed, `m ⊃ p = {(x, y) | m x y → p x y}`.
- The double category of spans in `Type` is locally cartesian closed: `D(X, Y)` is the slice
  of `Type` over `X × Y`.

*Needs:* CartesianDoubleCategories 1.2, 1.3; Mathlib `HeytingAlgebra`.
*Reference:* [La26, Definition 9.1, Example 9.2]; [Al, Proposition 4.3.2].

### 3.2 Identity loose arrows are exponentiable

Let `D` be a double category of relations. For `m : x ⇸ y` define the *transpose*

```text
m̂ := (m × U_y) ⊙ Δ_y^* ⊙ (!_y)_! : x × y ⇸ 1
```

By DoubleCategoriesOfRelations 1.2 and BicategoriesOfRelations 2.5, `m ↦ m̂` is an equivalence
`D(x, y) ≌ Pred (x × y)` that preserves `∧` and `⊤` and is compatible with restriction:
`((f, g)^* n)^ ≅ (f × g)^* n̂`. It is the transpose of the loose bicategory
(DoubleCategoriesOfRelations 1.1), whose counit at `y` is `Δ_y^* ⊙ (!_y)_!`. Prove:

1. `(U_x)^ ≅ Δ_x^* ⊙ (!_x)_! ≅ ∐_{Δ_x} ⊤`;
2. for `p : x ⇸ x`, by Frobenius reciprocity (DoubleCategoriesOfRelations 1.4) applied to
   `∐_{Δ_x}`,

   ```text
   (p ∧ U_x)^ ≅ p̂ ∧ ∐_{Δ_x} ⊤ ≅ ∐_{Δ_x} (Δ_x^* p̂ ∧ ⊤) ≅ ∐_{Δ_x} (Δ_x^* p̂);
   ```

3. hence, if `D` has dependent products along `(Δ_x, 𝟙)`, the functor `− ∧ U_x` on `D(x, x)`
   has the right adjoint `U_x ⊃ n`, the loose arrow whose transpose is `∏_{Δ_x} (Δ_x^* n̂)`.

In particular every identity loose arrow of a `∏`-double category of relations is
exponentiable.

**API.**

- Compatibility of the transpose with extension: `(∐_{f,g} m)^ ≅ ∐_{f × g} m̂`.
- The three statements, and the two-way rule `p ∧ U_x ≤ n ↔ p ≤ U_x ⊃ n`.

**Checks.**

- In `RelDbl`, `m̂ = {(x, y) | m x y}`, `p ∧ U = {(a, b) | a = b ∧ p a a}`,
  `Δ^* n̂ = {a | n a a}`, `∏_Δ ψ = {(a, b) | a = b → a ∈ ψ}` and
  `U ⊃ n = {(a, b) | a = b → n a b}`.
- In `RelDbl`, `U ⊃ ⊥ = {(a, b) | a ≠ b}`.
- The computation of [La26] writes the transpose of `p ∧ U_x` as
  `(Δ_! × U) ⊙ (p × U × U) ⊙ (Δ^* × U) ⊙ Δ^* ⊙ (!_x)_!` and reduces it by coassociativity and
  discreteness to `Δ^* ⊙ Δ_! ⊙ (p × U) ⊙ Δ^* ⊙ (!_x)_!`; in `RelDbl` both are
  `{(a, b) | a = b ∧ p a a}`.

*Needs:* 3.1, 1.1; DoubleCategoriesOfRelations 1.1, 1.2, 1.4; BicategoriesOfRelations 2.5.
*Reference:* [La26, Lemma 11.1]; [CW, Theorem 2.4].

### 3.3 The exponential through the tabulator

Let `D` be a double category of relations and `m : x ⇸ y` a loose arrow with a strong
tabulator `(d, c) : T ⟶ x × y`. Assume dependent products along `(d, c)` and along
`(Δ_T, 𝟙)`. Prove, for `n, p : x ⇸ y`:

```text
m ∧ n ≅ ∐_{d,c} (U_T ∧ (d, c)^* n)          m ⊃ p ≅ ∏_{d,c} (U_T ⊃ (d, c)^* p)
```

where the second formula defines a right adjoint of `m ∧ −`. The proof is the chain

```text
m ∧ n ≅ (∐_{d,c} U_T) ∧ n ≅ ∐_{d,c} (U_T ∧ (d, c)^* n)                 (strength, Frobenius)
m ∧ n ≤ p  ↔  U_T ∧ (d, c)^* n ≤ (d, c)^* p                            (∐ ⊣ restriction)
           ↔  (d, c)^* n ≤ U_T ⊃ (d, c)^* p                            (3.2)
           ↔  n ≤ ∏_{d,c} (U_T ⊃ (d, c)^* p)                           (restriction ⊣ ∏).
```

Conclude: a `∏`-double category of relations with strong tabulators is locally cartesian
closed. Lambert writes `m^*(n)` for `(d, c)^* n`, `∐_m` and `∏_m` for `∐_{d,c}` and
`∏_{d,c}`.

**API.**

- The two isomorphisms and the adjunction `m ∧ − ⊣ m ⊃ −`, with the hypotheses exactly those
  above, so that the theorem applies arrow by arrow.
- The order-theoretic core as a lemma about Galois connections between meet-semilattices:
  given `ex ⊣ re ⊣ pi`, an element `u` with `ex (u ⊓ re n) = ex u ⊓ n` for all `n`, and a
  right adjoint `h` of `− ⊓ u`, the map `p ↦ pi (h (re p))` is right adjoint to `ex u ⊓ −`.
  This is `inf_le_iff_le_pi` of `Suggested.lean`.
- Consistency: in a unit-pure `D`, where the tabulator of `U_x` is `(𝟙, 𝟙) : x ⟶ x × x`
  (CartesianDoubleCategories 2.3), the formula for `m = U_x` returns `U_x ⊃ p` of 3.2.

**Checks.**

- In `RelDbl`: `(d, c)^* p = {(t, t') | p t.1.1 t'.1.2}`,
  `U_T ⊃ (d, c)^* p = {(t, t') | t = t' → p t.1.1 t.1.2}`, and
  `∏_{d,c}` of it is `{(x, y) | ∀ t, d t = x → c t = y → p x y} = {(x, y) | m x y → p x y}`.
- In `RelDbl`, `∐_{d,c} (U_T ∧ (d, c)^* n) = {(x, y) | m x y ∧ n x y}`.
- Without the intersection with `U_T` the formula is false: in `RelDbl`,
  `∐_{d,c} ((d, c)^* n) = {(x, y) | n x y ∧ (∃ y', m x y') ∧ (∃ x', m x' y)}`, which for
  `X = Y = Bool`, `m = U` and `n = ⊤` is `⊤`, while `m ∧ n = U`.

*Needs:* 3.2, 1.1; CartesianDoubleCategories 2.2, 2.3; DoubleCategoriesOfRelations 1.4.
*Reference:* [La26, Theorem 11.2 and Remark 11.4]; compare [Ja, Proposition 10.5.4] for closed
comprehension categories.

### 3.4 Stability under restriction

Let `D` be a locally cartesian closed double category of relations. Prove that restriction
preserves exponentials: for tight arrows `f`, `g` the canonical cell

```text
(f, g)^* (m ⊃ p) ⟶ (f, g)^* m ⊃ (f, g)^* p
```

is invertible. The proof is the standard one from Frobenius reciprocity for `∐_{f,g}`
(DoubleCategoriesOfRelations 1.4): the two functors of `p` are the right adjoints of
`n ↦ m ∧ ∐_{f,g} n` and `n ↦ ∐_{f,g} ((f, g)^* m ∧ n)`, which are isomorphic. The source
attributes the preservation to Beck–Chevalley; the condition that it is equivalent to is
Frobenius reciprocity (LogicFibrations 2.5).

**API.**

- The comparison cell and its invertibility.
- The order-theoretic form, for a Galois connection `ex ⊣ re` between generalized Heyting
  algebras with `ex (n ⊓ re m) = ex n ⊓ m`: `re (m ⇨ p) = re m ⇨ re p`. This is
  `map_himp_of_frobenius` of `Suggested.lean`.

**Checks.**

- In `RelDbl` both sides are `{(a, b) | m (f a) (g b) → p (f a) (g b)}`.

*Needs:* 3.1; DoubleCategoriesOfRelations 1.4; LogicFibrations 2.5.
*Reference:* [La26, Corollary 11.3]; [Ja, §1.9].

### Examples

- `RelDbl`: 3.1–3.4 with the formulas above. [La26, Example 9.2] is the first Check of 3.1
  together with the first Check of 3.3.
- The identity exponential on a two-element type: `U ⊃ ⊥` is the relation "different".

### Dependencies

Layer 3 needs Layer 1, CartesianDoubleCategories 1.2, 2.2 and 2.3, DoubleCategoriesOfRelations
1.1, 1.2 and 1.4, BicategoriesOfRelations 2.5 and LogicFibrations 2.5. It does not use Layer 2.

## Layer 4: disjunction, negation and distributivity

### 4.1 Negation

A *cocartesian* double category of relations is a double category of relations that is a
cocartesian double category (CartesianDoubleCategories 0.3): the diagonal and the functor to
the terminal double category have left adjoints `+` and `∅` in the 2-category of double
categories, pseudo double functors and tight transformations. Local coproducts are
`m ∨ n ≅ ∐_{∇,∇} (m + n)` and `⊥ ≅ ∐_{¡,¡} U_∅` (CartesianDoubleCategories 1.3), with
`∇_x : x + x ⟶ x` the codiagonal and `¡_x : ∅ ⟶ x` the initial arrow.

In a locally cartesian closed cartesian equipment whose hom-categories have initial objects,
define *negation* `¬ p := p ⊃ ⊥` on each `D(x, y)`.

**API.**

- `¬` is a contravariant functor, `p ∧ ¬ p ≅ ⊥`, `p ≤ ¬ ¬ p`, `¬ ¬ ¬ p ≅ ¬ p`,
  `¬ (p ∨ q) ≅ ¬ p ∧ ¬ q`.
- Restriction commutes with negation when it preserves `⊥` (4.4) and exponentials (3.4).

**Checks.**

- In `RelDbl`, `¬ p = {(x, y) | ¬ p x y}`.
- For the running example, with `e : PUnit → Y₀` the element `9`:
  `(𝟙, e)^* (¬ R) = {2, 5}`, the elements that do not divide `9`, and
  `(𝟙, e)^* (¬ R) ≅ ¬ ((𝟙, e)^* R)`; and `R ⊙ ¬ ê`, which is `◇_R (¬ ê)`, is `{1, 2, 3}`, the
  elements dividing some element other than `9`.
- For the running example, with `t` the element `4`:
  `(𝟙, t)^* R ∧ ¬ ((𝟙, e)^* R) = {2}` and `(𝟙, t)^* R ∨ (𝟙, e)^* R = {1, 2, 3}`. Compare the
  queries of [La26, Examples 12.5 and 12.6].
- `¬ ¬ p ≅ p` is not a law: in the flat cartesian equipment with one object, one tight arrow
  and loose arrows the elements of the three-element chain `0 < h < 1` with `⊙ = ∧`, which is
  locally cartesian closed with local initial object `0`, `¬ h = 0` and `¬ ¬ h = 1`.

*Needs:* 3.1, 3.4; 4.4, which does not use 4.1; CartesianDoubleCategories 0.3, 1.3.
*Reference:* [La26, Definition 12.1, Remark 12.2, Lemma 12.3, Definition 12.4, Examples 12.5
and 12.6]; Patterson [Pa23].

### 4.2 Global distributivity

Let `D` be a double category that is cartesian and cocartesian. The categories `D₀` of objects
and tight arrows and `D₁` of loose arrows and cells have finite products and coproducts, and
source and target preserve them. Define the canonical comparisons

```text
γ_{x,y,z} : (x × y) + (x × z) ⟶ x × (y + z)                in D₀
Γ_{m,p,q} : (m × p) + (m × q) ⟶ m × (p + q)                in D₁, with frames γ, γ
δ_{x,y,z} : (x × y) + (x × z) ⟶ (x + x) × (y + z)          in D₀
```

and prove the identities of tight arrows

```text
δ ≫ (∇_x × 𝟙) = γ          (Δ_x + Δ_x) ≫ δ_{x,x,x} = Δ_{x+x}
(Δ_x + Δ_x) ≫ γ_{x,x,x} = Δ_{x+x} ≫ (∇_x × 𝟙)
δ_{x,x,x} ≫ (∇_x × ∇_x) = ∇_{x×x}.
```

`D` is *globally distributive* when every `Γ_{m,p,q}` is an isomorphism of `D₁`. Then every
`γ_{x,y,z}` is an isomorphism, `D₀` and `D₁` are distributive categories, and the family is an
invertible tight transformation between the two double functors `D × D × D ⥤ D`.

For an invertible `Γ_{m,p,q}` in an equipment prove that it is cartesian and opcartesian, so

```text
m × (p + q) ≅ ∐_{γ,γ} ((m × p) + (m × q)) ≅ γ^* ⊙ ((m × p) + (m × q)) ⊙ γ_!
```

and that its commuter and cocommuter cells are invertible (CartesianDoubleCategories 4.1).

**API.**

- The three comparisons as natural transformations and the four identities.
- The class of globally distributive double categories; the consequences for `D₀` and `D₁`,
  including strictness of the initial object and the fact that for every tight arrow
  `f : a ⟶ x` the square `(f + f, ∇_a, ∇_x, f)` is a pullback.

**Checks.**

- `RelDbl` is cocartesian with `+` the sum of types and of relations, and is globally
  distributive.
- The interchanger `δ` is not invertible: in `RelDbl` with `x = y = z = PUnit` it is a function
  from a two-element type to a four-element type. No argument may invert it.
- The comparison `γ` is defined in every category with finite products and coproducts and
  need not be invertible: in pointed sets, where the coproduct is the wedge sum, for `x` with
  three points and `y = z` with two points its source has eleven points and its target nine.

*Needs:* CartesianDoubleCategories 0.1, 0.3, 1.1, 4.1; Equipments 1.2, 3.1; Mathlib
`IsCartesianDistributive`, `HasStrictInitialObjects`.
*Reference:* [La26, Construction 13.1]; Patterson [Pa, Definition A.6, Lemma A.7], where the
cells are called commuters; [La26] writes "commutor".

### 4.3 Local distributivity

Let `D` be a cocartesian double category of relations that is globally distributive. Prove
that for `m, p, q : x ⇸ y`

```text
m ∧ (p ∨ q) ≅ (m ∧ p) ∨ (m ∧ q)
```

and `m ∧ ⊥ ≅ ⊥`. The proof of the first is the following chain of globular isomorphisms, with
`Δ` and `∇` indexed as the types require:

```text
m ∧ (p ∨ q)
  ≅ m ∧ ∐_{∇,∇} (p + q)                                                  (definition of ∨)
  ≅ ∐_{∇,∇} ((∇, ∇)^* m ∧ (p + q))                                       (Frobenius reciprocity)
  ≅ ∇^* ⊙ Δ_! ⊙ ((∇_! ⊙ m ⊙ ∇^*) × (p + q)) ⊙ Δ^* ⊙ ∇_!                   (definition of ∧)
  ≅ ∇^* ⊙ Δ_! ⊙ (∇ × 𝟙)_! ⊙ (m × (p + q)) ⊙ (∇ × 𝟙)^* ⊙ Δ^* ⊙ ∇_!         (× is a double functor)
  ≅ ∇^* ⊙ Δ_! ⊙ (∇ × 𝟙)_! ⊙ γ^* ⊙ ((m × p) + (m × q)) ⊙ γ_! ⊙ (∇ × 𝟙)^* ⊙ Δ^* ⊙ ∇_!     (4.2)
  ≅ ∇^* ⊙ (Δ + Δ)_! ⊙ ((m × p) + (m × q)) ⊙ (Δ + Δ)^* ⊙ ∇_!               (see below)
  ≅ ∇^* ⊙ ((m ∧ p) + (m ∧ q)) ⊙ ∇_!                                      (+ is a double functor)
  ≅ (m ∧ p) ∨ (m ∧ q).
```

The sixth step uses the identity `Δ ≫ (∇ × 𝟙) = (Δ + Δ) ≫ γ` of 4.2, functoriality of
companions and `γ_! ⊙ γ^* ≅ U`, which holds because `γ` is invertible:
`Δ_! ⊙ (∇ × 𝟙)_! ⊙ γ^* ≅ (Δ + Δ)_! ⊙ γ_! ⊙ γ^* ≅ (Δ + Δ)_!`, and dually on the right.

The proof printed in [La26, Theorem 13.2] replaces `(∇ × 𝟙)_! ⊙ γ^*` by `δ^*` and treats the
interchanger `δ` as invertible, which it is not (second Check of 4.2); the chain above uses
only the invertibility of `γ`. The same chain proves the binary statement, with globular
isomorphisms, in every cartesian and cocartesian equipment that is globally distributive and
satisfies Frobenius reciprocity for `∐_{∇,∇}`; state it at that generality and deduce the case of double categories of relations.
The nullary statement in a double category of relations is
`m ∧ ∐_{¡,¡} U_∅ ≅ ∐_{¡,¡} ((¡, ¡)^* m ∧ U_∅) ≤ ∐_{¡,¡} U_∅`,
by Frobenius reciprocity and monotonicity.

**API.**

- The theorem in the general form and its corollary; the nullary case.
- In a flat `D`, the order quotient of each `D(x, y)` is a bounded distributive lattice.

**Checks.**

- In `RelDbl` the two sides are `{(x, y) | m x y ∧ (p x y ∨ q x y)}`.
- `(∇ × 𝟙)_! ⊙ γ^* ≅ δ^*` fails in `RelDbl` for
  `x = y = z = PUnit`: the left side relates each of the four points of `(x + x) × (y + z)` to
  a point of `(x × y) + (x × z)`, and `δ^*` relates only the two points in the image of `δ`.

*Needs:* 4.2; DoubleCategoriesOfRelations 1.4; CartesianDoubleCategories 1.1–1.3; Equipments
2.2, 2.5.
*Reference:* [La26, Theorem 13.2, Remark 13.3]; compare [Ja, Proposition 9.2.3].

### 4.4 Restriction and local coproducts

Let `D` be a cocartesian cartesian equipment that is globally distributive, in which extensions
satisfy Beck–Chevalley for every pair of pullback squares (CartesianDoubleCategories 3.3).
Prove that restriction preserves local coproducts and local initial objects:

```text
(f, g)^* (p ∨ q) ≅ (f, g)^* p ∨ (f, g)^* q          (f, g)^* ⊥ ≅ ⊥.
```

The proof applies Beck–Chevalley to the pair of pullback squares `(f + f, ∇, ∇, f)` and
`(g + g, ∇, ∇, g)` of 4.2 and to the pair of squares exhibiting the initial object as strict.
When `D` has dependent products along `(f, g)` the statement holds with no further hypothesis
(1.1).

**Checks.**

- In `RelDbl`, `(f, g)^* (p ∨ q) = {(a, b) | p (f a) (g b) ∨ q (f a) (g b)}`.

*Needs:* 4.2; CartesianDoubleCategories 1.3, 3.3; 1.1.
*Reference:* [La26, Corollary 13.4], whose hypothesis that coproducts satisfy Beck–Chevalley
is used here.

### Examples

- `RelDbl`: negation, global and local distributivity.
- The running example: the compound queries of the second and third Checks of 4.1.
- Relations between finite types, the full sub-double category of `RelDbl` on the finite
  types, form a globally distributive cocartesian double category of relations.

### Dependencies

Layer 4 needs Layers 1 and 3 for negation and 4.4, and for 4.2–4.3 only
CartesianDoubleCategories Layers 0 and 1 and 4.1 and DoubleCategoriesOfRelations 1.4.

## Layer 5: fibrations of loose arrows and first-order modal logic

### 5.1 The source–target fibration of a double category of relations

For a flat cartesian equipment `D`, the functor `⟨src, tgt⟩ : D₁ ⥤ D₀ × D₀` is a preorder
fibration (Equipments 3.2, LogicFibrations 0.3) over a base with finite products, with fibre
`D(x, y)` over `(x, y)`, reindexing `(f, g)^*`, fibred finite products `∧`, `⊤`, and coproducts
`∐_{f,g}` along every map. Prove:

1. For every cartesian equipment, extensions satisfy Beck–Chevalley for the pairs of squares
   required of simple coproducts and of equality in LogicFibrations 2.6 and 3.1: the product
   squares `(u × 𝟙, fst, fst, u)` and the squares of parametrized diagonals. The proof is the
   interchange of `×` with `⊙` and preservation of companions and conjoints by `×`; it uses no
   tabulators.
2. For every double category of relations `D`, the source–target fibration is a regular
   fibration, by (1) and Frobenius reciprocity (DoubleCategoriesOfRelations 1.4). In
   particular it is an Eq-fibration, with equality predicate at `(x, y)` the loose arrow
   `∐_{Δ_x,Δ_y} ⊤ : x × x ⇸ y × y`.
3. If `D` moreover satisfies the internal Beck–Chevalley condition, in particular if it is
   unit-pure with strong tabulators, its coproducts satisfy Beck–Chevalley for every pair of
   pullback squares (CartesianDoubleCategories 3.2, 3.3) and LogicFibrations 4.2 (1) applies.
4. If `D` is a `∏`-double category of relations with strong tabulators, the fibration is a
   fibred cartesian closed category (3.3, 3.4).

[La26, Corollary 7.4] assumes Beck–Chevalley for all coproducts to obtain an Eq-fibration, and
[La26, Corollary 10.5] obtains a regular fibration from Frobenius reciprocity. By (1) the
instances of Beck–Chevalley that the two definitions require hold in every cartesian
equipment, so (2) has no hypothesis beyond the definition of a double category of relations.

**API.** The four theorems as instances of the classes of LogicFibrations 3.4, 4.1 and 1.3 for
`⟨src, tgt⟩`, together with the identification of the fibrational operations with the
double-categorical ones.

**Checks.**

- For `RelDbl` the fibration is the change of base of the powerset fibration along
  `(X, Y) ↦ X × Y` (LogicFibrations 4.2), and the equality predicate at `(X, Y)` is
  `{((x, x'), (y, y')) | x = x' ∧ y = y'}`.
- In the double category of spans in `Type`, which is a cartesian equipment and is not flat,
  (1) holds and Frobenius reciprocity holds up to isomorphism of spans.

*Needs:* 3.3, 3.4; Equipments 3.2, 3.4; CartesianDoubleCategories 1.1, 1.2, 3.2, 3.3;
DoubleCategoriesOfRelations 1.4; LogicFibrations 0.3, 1.1, 1.3, 2.4, 2.6, 3.1, 3.4, 4.1, 4.2.
*Reference:* [La26, Corollary 7.4, Remark 7.5, Corollary 10.5, Corollary 11.3];
[Ja, §§3.4–3.5, Definition 4.2.1].

### 5.2 Coherent and first-order structure

1. Let `D` be a cocartesian double category of relations that is globally distributive and
   whose extensions satisfy Beck–Chevalley for every pair of pullback squares. Then the
   source–target fibration is a coherent fibration: fibred finite coproducts are 4.4 and their
   distributivity is 4.3.
2. An *FOML double category of relations* is a unit-pure double category of relations with
   dependent products and strong tabulators that is cocartesian and globally distributive.
   Prove that it is a `∏`-double category of relations (1.2), is locally cartesian closed
   (3.3), has local disjunction and negation (4.1), is locally distributive (4.3) and has the
   modal operators of 2.2 for every loose arrow.
3. The source–target fibration of an FOML double category of relations is a first-order
   fibration, by LogicFibrations 4.2 (3). Hence it interprets first-order predicate logic
   soundly (LogicFibrations 6.5), a formula in a context of two lists of sorts being
   interpreted as a loose arrow between the products of the interpretations of the sorts.
4. An *FOML data instance* is a data instance (1.4) that preserves tabulators and finite
   coproducts. It induces a morphism of first-order fibrations, and commutes with `∧`, `∨`,
   `⊃`, `¬`, `∐`, `∏`, `◇` and `□`.

[La26, §14] describes the structure as "dependent products, comprehension and distributive
coproducts"; the definition there asks for strong tabulators, which is what the proofs use.
Unit-purity is added here for the reason given in 1.2.

**Checks.**

- `RelDbl` is an FOML double category of relations and its identity functor is an FOML data
  instance.
- Relations between finite types form an FOML double category of relations, and the inclusion
  into `RelDbl` is an FOML data instance.
- The power functor `P` of 1.4 preserves tabulators and is not an FOML data instance.

*Needs:* 5.1, 4.1–4.4, 3.3, 2.2, 1.2, 1.4; LogicFibrations 1.2, 4.1, 4.2, 6.5.
*Reference:* [La26, Corollary 13.4, Definition 14.1, Corollary 14.2]; [Ja, Definition 4.2.1,
§4.3].

### 5.3 Modal axioms

Let `D` be a locally cartesian closed cartesian equipment and `□ : Pred y ⥤ Pred x` any right
adjoint, in particular `□_r` of 2.2. Prove, for predicates `φ`, `ψ` on `y`:

1. `□ φ ∧ □ ψ ≅ □ (φ ∧ ψ)` and `□ ⊤ ≅ ⊤`;
2. the axiom (K): `□ (φ ⊃ ψ) ≤ □ φ ⊃ □ ψ`;
3. necessitation: if `⊤ ≤ φ` then `⊤ ≤ □ φ`.

Dually, for a left adjoint `◇ : Pred x ⥤ Pred y` in a cocartesian equipment and predicates
`φ`, `ψ` on `x`, `◇ (φ ∨ ψ) ≅ ◇ φ ∨ ◇ ψ` and `◇ ⊥ ≅ ⊥`; and for an adjoint pair `◇ ⊣ □`, a
predicate `φ` on `x` and a predicate `ψ` on `y`, `◇ (φ ∧ □ ψ) ≤ ◇ φ ∧ ψ`.

In a flat equipment (2) and the last inequality are, on order quotients, `u_himp_le` and
`l_inf_u_le` of `Suggested.lean`.

Assemble: in an FOML double category of relations, for every loose endomorphism `r : x ⇸ x`
the operator `□_r` on `Pred x` satisfies (1)–(3); it also satisfies T and 4 when `r` is a
preorder, and B when `r` is moreover symmetric (2.3).

**Checks.**

- In `RelDbl` the converse of (K) fails: for `r = ⊤` on `Bool`, `φ = {true}` and `ψ = ∅`,
  `□_r φ ⊃ □_r ψ = ⊤` and `□_r (φ ⊃ ψ) = ∅`.
- In `RelDbl`, `□_r (φ ∨ ψ) ≤ □_r φ ∨ □_r ψ` fails for `r = ⊤` on `Bool`, `φ = {true}`,
  `ψ = {false}`.

*Needs:* 3.1, 2.2, 2.3; Mathlib `GaloisConnection.u_inf`, `GaloisConnection.l_sup`.
*Reference:* [La26, Proposition 14.3].

### 5.4 Description logic

Define the syntax of an *attributive concept language* over a signature of individual names
`O`, atomic concepts `A` and role names `R`: concepts are generated by `⊤`, `⊥`, atomic
concepts, `¬ C`, `C ⊓ D`, `C ⊔ D`, `∃ R.C` and `∀ R.C`.

An *interpretation in sets* is a set `X`, an element of `X` for each individual name, a subset
of `X` for each atomic concept and a relation on `X` for each role name; it extends to all
concepts by intersection, union, complement,
`⟦∃ R.C⟧ = {x | ∃ y, ⟦R⟧ x y ∧ y ∈ ⟦C⟧}` and `⟦∀ R.C⟧ = {x | ∀ y, ⟦R⟧ x y → y ∈ ⟦C⟧}`.

An *interpretation in an FOML double category of relations `D`* is an object `x`, a tight arrow
`1 ⟶ x` for each individual name, a predicate in `Pred x` for each atomic concept and a loose
arrow `x ⇸ x` for each role name; it extends to all concepts by

```text
⟦⊤⟧ = ⊤    ⟦⊥⟧ = ⊥    ⟦¬ C⟧ = ⟦C⟧ ⊃ ⊥    ⟦C ⊓ D⟧ = ⟦C⟧ ∧ ⟦D⟧    ⟦C ⊔ D⟧ = ⟦C⟧ ∨ ⟦D⟧
⟦∃ R.C⟧ = ◇_⟦R⟧ ⟦C⟧                        ⟦∀ R.C⟧ = □_⟦R⟧ ⟦C⟧.
```

The source assigns to a concept a monic arrow into `x` and applies the connectives of `Pred x`
to it; the two readings are related by `φ ↦ φ̂` (0.1) and the roadmap takes predicates, on
which the connectives are defined, as the values. The source assigns to an individual name an
arrow `u_a ⟶ x` from an unspecified object; the set semantics is the case `u_a = 1`.

Define satisfaction of the two kinds of axioms: a concept inclusion `C ⊑ D` holds when
`⟦C⟧ ≤ ⟦D⟧`; a concept assertion `C(a)` holds when `⊤ ≤ ⟦a⟧^* ⟦C⟧` in `Pred 1`; a role
assertion `R(a, b)` holds when `⊤ ≤ (⟦a⟧, ⟦b⟧)^* ⟦R⟧` in `D(1, 1)`.

Prove:

1. interpretations in `RelDbl` are the interpretations in sets, under the identification of
   `Pred X` with subsets of `X`;
2. an FOML data instance `I : D ⥤ RelDbl` sends an interpretation in `D` to an interpretation
   in sets with `I ⟦C⟧ ≅ ⟦C⟧_I` for every concept, and preserves satisfaction of inclusions and
   assertions;
3. the valid inclusions include `∀ R.(C ⊓ D) ≡ ∀ R.C ⊓ ∀ R.D`, `∃ R.(C ⊔ D) ≡ ∃ R.C ⊔ ∃ R.D`,
   `∃ R.C ⊓ ∀ R.D ⊑ ∃ R.(C ⊓ D)` and `∃ R.⊥ ≡ ⊥`, in every FOML double category of relations.

**API.**

- The inductive type of concepts, the two interpretation functions, the three satisfaction
  relations, and the three theorems.

**Checks.**

- For the running example on the disjoint union `X = X₀ ⊔ Y₀`, with a role `ρ` interpreted as
  `R`, which relates no element of `Y₀` to anything, and an atomic concept `Listed` interpreted
  as `S`: `⟦∃ ρ.Listed⟧ = {1, 2, 3}`, `⟦∀ ρ.Listed⟧` is `{2, 5}` together with all of `Y₀`,
  and `⟦∃ ρ.⊤ ⊓ ∀ ρ.Listed⟧ = {2}`.
- `∀ R.C ⊑ ∃ R.C` is not valid: in the running example with `C = Listed` it fails at `5` and
  at every element of `Y₀`, which are related to nothing.

*Needs:* 5.2, 5.3, 4.1, 2.2, 1.1, 0.1; DoubleCategoriesOfRelations 1.4.
*Reference:* [La26, Definitions 14.4 and 14.5, Remark 14.6]; Baader et al. [BCMNP].

### Examples

- `RelDbl` realizes every definition of the layer; its fibration is the fibration of relations
  between types.
- The description-logic knowledge base of the running example.
- Kripke semantics of K, S4 and S5 as the modal laws of 5.3 in `RelDbl`.

### Dependencies

Layer 5 needs Layers 0–4 and LogicFibrations Layers 1–4 and 6.5.

## Downstream consumers

- A roadmap on double-categorical database schemas and their query languages takes the
  operators of Layers 0–2 as its query primitives and the rewrite rules of 1.2
  (filter pushdown, [La26, Remark 7.2]) and DoubleCategoriesOfRelations 1.4 (join pushdown,
  [La26, Remark 10.6 and Example 10.7]) as its optimizations.
- A roadmap on the internal logic of relations in a regular, coherent or Heyting category
  obtains its double-categorical form from 5.1 and 5.2 applied to the double category of
  relations of DoubleCategoriesOfRelations Layer 3.
- Formalizations of modal and description logics can take 5.3 and 5.4 as a semantics that is
  independent of sets.

## Scope and ownership

The implementation belongs in `TauCeti/CategoryTheory/DoubleCategory/Quantification/`, with the
relation model in `TauCeti/CategoryTheory/DoubleCategory/Examples/`. Names in `Suggested.lean`
illustrate interfaces and are not mandated spellings. The model uses Mathlib's operators on
relations listed in the supplier contract, and adds to them only `depProd`, the curried form of
`Set.kernImage (Prod.map f g)`.

This roadmap owns: predicates of an equipment and the possibility operators; adjoint
modalities; dependent products, their Beck–Chevalley condition and `∏`-double categories of
relations; relational division; data instances preserving dependent products; necessity from
tabulators and the modal laws; exponentiable loose arrows and local cartesian closure;
negation; global distributivity and the local distributivity theorem; FOML double categories
of relations; the identification of the source–target fibration as a regular, coherent or
first-order fibration; the syntax and both semantics of attributive concept languages.

It does not own: equipments, restriction and extension (Equipments); cartesian and cocartesian
double categories, local products and coproducts, the Frobenius comparison cell, tabulators,
unit-purity, the internal and external Beck–Chevalley conditions for extensions, and commuter
cells (CartesianDoubleCategories); double categories of relations, the converse, the modular
laws and Frobenius reciprocity, which are [La26, Lemma 10.1, Proposition 10.2, Construction
10.3 and Proposition 10.4] (DoubleCategoriesOfRelations and BicategoriesOfRelations); the
classes of fibrations and the soundness theorem (LogicFibrations).

[La26, §15] is a prospectus on loose compactness and contains no numbered statement; nothing
in this roadmap depends on it. Division, the right adjoints of `r ⊙ −` and `− ⊙ r` for
arbitrary loose `r`, is DoubleCategoriesOfRelations Layer 4; this roadmap assumes only right
adjoints to restriction, obtains the right adjoints of Layer 2 from tabulators, and records
the comparison with division in 1.1, 1.3 and 2.2.

## Exact supplier contracts

### From Mathlib

- `Mathlib/CategoryTheory/Adjunction/Basic.lean` supplies `Adjunction`, `Adjunction.comp`,
  `Functor.IsLeftAdjoint`, `Functor.IsRightAdjoint`; `Adjunction/Unique.lean` supplies
  uniqueness of adjoints; `Adjunction/Mates.lean` supplies `mateEquiv` and `conjugateEquiv`;
  `Adjunction/Comma.lean` supplies `adjunctionOfCostructuredArrowTerminals` and
  `isLeftAdjoint_iff_hasTerminal_costructuredArrow`, used in 1.1.
- `Mathlib/Order/GaloisConnection/Defs.lean` supplies `GaloisConnection`, with
  `GaloisConnection.monotone_u` and `GaloisConnection.compose`;
  `Mathlib/Order/GaloisConnection/Basic.lean` supplies `GaloisConnection.l_sup` and
  `GaloisConnection.u_inf`; `Mathlib/Order/Closure.lean` supplies `ClosureOperator`;
  `Mathlib/Order/Heyting/Basic.lean` supplies `HeytingAlgebra` and `himp`, used for the order
  quotients of flat hom-categories.
- `Mathlib/CategoryTheory/Limits/Shapes/Pullback/IsPullback/Defs.lean` supplies `IsPullback`;
  `Mathlib/CategoryTheory/Limits/Shapes/StrictInitial.lean` supplies
  `HasStrictInitialObjects`; `Mathlib/CategoryTheory/Distributive/Cartesian.lean` supplies
  `IsCartesianDistributive`, used in 4.2.
- `Mathlib/Basic/Rel.lean` supplies, for a relation `R : SetRel α β` given as a subset of
  `α × β`: `SetRel.inv`, `SetRel.comp`, `SetRel.preimage` (the value of `◇_r` in `RelDbl`),
  `SetRel.image` (the value of `◇_{r°}`), `SetRel.core` (the value of `□_r`),
  `SetRel.image_subset_iff` and `SetRel.image_core_gc` (the adjunction `◇_{r°} ⊣ □_r`),
  `SetRel.preimage_comp`, `SetRel.preimage_union`, `SetRel.core_comp`, `SetRel.core_inter` and
  `SetRel.core_univ`.
- `Mathlib/Logic/Relation.lean` supplies `Relation.Map`, the value of `∐_{f,g}` in `RelDbl`,
  and `Relation.map_le_iff_le_bicompl`, the adjunction `∐_{f,g} ⊣ (f, g)^*`;
  `Mathlib/Logic/Function/Defs.lean` supplies `Function.bicompl`, the value of `(f, g)^*`.
- `Mathlib/Data/Set/Operations.lean` supplies `Set.kernImage`, the value of `∏_f` on
  predicates of `RelDbl`; `Mathlib/Data/Set/Lattice/Image.lean` supplies `Set.image_preimage`
  and `Set.preimage_kernImage`, the adjunctions `∐_f ⊣ f^* ⊣ ∏_f` on predicates. For
  relations written as subsets of the product, `Set.preimage (Prod.map f g)` and
  `Set.kernImage (Prod.map f g)` are the values of `(f, g)^*` and `∏_{f,g}`, and
  `Set.preimage_kernImage` is `(f, g)^* ⊣ ∏_{f,g}`.

Beyond these Mathlib has no curried form of the dependent product `∏_{f,g}` beside
`Function.bicompl` and `Relation.Map`, no division of relations, no double categories and no
description logic.

### From Equipments

- 0.3: hom-categories `D(x, y)` and flatness. 2.2, 2.3, 2.5: functoriality of companions and
  conjoints, `f_! ⊣ f^*`, preservation by double functors. 3.2: restrictions and extensions
  by companions and conjoints. 3.3: inclusions and covers. 3.4: `∐_{f,g} ⊣ (f, g)^*`, the
  pseudofunctors of restriction and extension, and the Beck–Chevalley comparison. 3.5: double
  functors between equipments. 4.1–4.2: `RelDbl` and spans.

### From CartesianDoubleCategories

- 0.1–0.3: cartesian double categories, cartesian double functors and cocartesian double
  categories. 1.1: products of companions and conjoints. 1.2: local products. 1.3: local
  coproducts. 1.4: the Frobenius comparison cell. 2.1–2.3: tabulators, strong tabulators and
  unit-purity. 3.1–3.3: internal and external Beck–Chevalley for extensions and the theorem
  for unit-pure equipments with strong tabulators. 4.1: commuter and cocommuter cells.

### From DoubleCategoriesOfRelations

- 0.1, 0.3: the definition and its morphisms. 1.1: the loose bicategory is a bicategory of
  relations. 1.2: the reverse, its values on companions and conjoints, and transposes. 1.3:
  the modular laws. 1.4: invertibility of the Frobenius comparison. 1.5: unit-purity. 2.1,
  2.3: tabulators and the subobject comprehension scheme. 4.1: division. 5.1: double ologs and
  instances.

### From BicategoriesOfRelations

- 2.5: the transpose. 3.1: preorders and symmetric 1-cells in a bicategory of relations.

### From LogicFibrations

- 0.3, 0.4: preorder fibrations and their morphisms. 1.1–1.3: fibred products, coproducts and
  exponentials. 2.1–2.6: quantification, Beck–Chevalley, mates, Frobenius. 3.1, 3.4: equality
  and Eq-fibrations. 4.1, 4.2: the three classes and the recognition theorem. 6.5: soundness.

## References

- [La26] M. Lambert, *Quantification in double-categorical database schemas*,
  [arXiv:2608.00913v2](https://arxiv.org/abs/2608.00913v2). Numbered items share one counter
  per section; the roadmap cites them by that number.
- [La22] M. Lambert, *Double categories of relations*, Theory and Applications of Categories 38
  (2022), no. 33, 1249–1283. [arXiv:2107.07621v2](https://arxiv.org/abs/2107.07621v2).
- [LP] M. Lambert and E. Patterson, *Representing knowledge and querying data using
  double-functorial semantics*, Proceedings of the Seventh International Conference on Applied
  Category Theory (ACT 2024), EPTCS 429 (2025), 174–189.
  [arXiv:2403.19884](https://arxiv.org/abs/2403.19884).
- [Al] E. Aleiferi, *Cartesian double categories with an emphasis on characterizing spans*,
  PhD thesis, Dalhousie University, 2018. [arXiv:1809.06940](https://arxiv.org/abs/1809.06940).
- [HN] K. Hoshino and H. Nasu, *Double categories of relations relative to factorisation
  systems*, Applied Categorical Structures 33 (2025), no. 2.
  [arXiv:2310.19428v3](https://arxiv.org/abs/2310.19428v3). Item numbers are those of the arXiv
  version.
- [Pa] E. Patterson, *Transposing cartesian and other structure in double categories*, Journal
  of Pure and Applied Algebra 230 (2026), no. 4, 108233.
  [arXiv:2404.08835v3](https://arxiv.org/abs/2404.08835v3).
- [Pa23] E. Patterson, *Structured and decorated cospans from the viewpoint of double category
  theory*, Proceedings of the Sixth International Conference on Applied Category Theory (ACT
  2023), EPTCS 397 (2023). [arXiv:2304.00447](https://arxiv.org/abs/2304.00447).
- [Sh] M. Shulman, *Framed bicategories and monoidal fibrations*, Theory and Applications of
  Categories 20 (2008), no. 18, 650–738. [arXiv:0706.1286v2](https://arxiv.org/abs/0706.1286v2).
- [CW] A. Carboni and R. F. C. Walters, *Cartesian bicategories I*, Journal of Pure and Applied
  Algebra 49 (1987), 11–32.
- [Ja] B. Jacobs, *Categorical Logic and Type Theory*, Studies in Logic and the Foundations of
  Mathematics 141, Elsevier, 1999. Cited by section, and by item number only for Definition
  4.2.1 and for Propositions 9.2.3 and 10.5.4 as cited in [La26].
- [ML] S. Mac Lane, *Categories for the Working Mathematician*, 2nd edition, Graduate Texts in
  Mathematics 5, Springer, 1998.
- [He] C. Hermida, *A categorical outlook on relational modalities and simulations*,
  Information and Computation 209 (2011), no. 12, 1505–1517.
- [Co] E. F. Codd, *Relational completeness of data base sublanguages*, IBM Research Report
  RJ987, San Jose, 1972.
- [BCMNP] F. Baader, D. Calvanese, D. L. McGuinness, D. Nardi and P. F. Patel-Schneider (eds.),
  *The Description Logic Handbook: Theory, Implementation, and Applications*, 2nd edition,
  Cambridge University Press, 2010.
