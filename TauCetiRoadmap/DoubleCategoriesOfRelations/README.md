# Roadmap: double categories of relations

**Summary.** A *double category of relations* is a flat cartesian equipment in which every
object is discrete: for the diagonal `Δ : x ⟶ x × x` the loose arrows `Δ^* ⊙ Δ_!` and
`δ₁_! ⊙ δ₂^*` from `x × x` to itself are isomorphic, where `δ₁` and `δ₂` are the two tight
arrows `x × x ⟶ x × (x × x)` that repeat the second and the first coordinate. This is the
double-categorical form of the bicategories of relations of Carboni and Walters, with the
functions kept as tight arrows. The roadmap proves that the loose bicategory of a double
category of relations is a bicategory of relations; constructs the reverse `r°` of a loose
arrow and the equivalence of the double category with its loose opposite; proves the modular
laws and Frobenius reciprocity, the statement that extension along a pair of tight arrows
commutes with meets against a restricted loose arrow; and determines when the tight 2-category
is locally discrete. For a regular category `E` it constructs the double category `Rel(E)`
whose loose arrows `A ⇸ B` are the subobjects of `A × B`, verifies every axiom for it, and
proves the characterization of Lambert: a double category of relations whose tabulators exist,
are strong and monic, and induce equivalences `D(A, B) ≃ Sub(A × B)` has a regular tight
category `D₀`, and is equivalent to `Rel(D₀)`. It then treats division of loose arrows, which
corresponds to universal quantification along tight arrows; powers, which correspond to
`D₀` being a topos; and double ologs, the small double categories of relations used as
database schemas, with their instances in sets.

The roadmap builds on [Equipments](../Equipments/README.md) for pseudo double categories,
flatness, companions, conjoints, restriction and extension; on
[CartesianDoubleCategories](../CartesianDoubleCategories/README.md) for cartesian equipments,
local products, tabulators, unit-purity and the Beck–Chevalley conditions; and on
[BicategoriesOfRelations](../BicategoriesOfRelations/README.md) for the definition of a
bicategory of relations and its calculus, which Layer 1 transports along the loose bicategory.
It feeds [DoubleCategoricalQuantification](../DoubleCategoricalQuantification/README.md), which
adds right adjoints to restriction to the structure defined here and uses Frobenius
reciprocity, the modular laws, division and double ologs.

Layer 0 gives the definition, its equivalent forms and the morphisms. Layer 1 is the calculus
of the loose bicategory. Layer 2 treats tabulators and the comprehension scheme. Layer 3
constructs `Rel(E)` and proves the characterization theorems. Layer 4 treats division and
powers. Layer 5 treats double ologs and their instances.

## Conventions

The conventions of [Equipments](../Equipments/README.md) hold throughout: tight and loose
arrows, the cell boundary order `(top, bottom, left, right)`, diagrammatic order for both
compositions, `f_! : a ⇸ b` and `f^* : b ⇸ a` for the companion and conjoint of `f : a ⟶ b`,
`D(a, b)` for the category of loose arrows with fixed endpoints, and `(f, g)^*` and `∐_{f,g}`
for restriction and extension. The sources write loose composition as `⊗` or by juxtaposition,
some of them in applicative order; every formula here is restated in diagrammatic order with
the type of each loose arrow given.

**Flatness and the order.** Every double category in this roadmap is flat in the sense of
Equipments 0.3: for each frame there is at most one cell. Each `D(a, b)` is then a preorder,
`m ≤ n` means that there is a globular cell `m ⇒ n`, and `m ≅ n` means `m ≤ n` and `n ≤ m`.
Statements are made up to `≅`; no skeletality of the hom-preorders is assumed. In a flat double
category every equation between cells holds, so each coherence condition in this roadmap is an
obligation to construct a cell and never an obligation to prove an equation of cells.

**Products.** `x × y` is the product in the tight category with projections `π₁`, `π₂`; `1` is
the terminal object and `! : x ⟶ 1` the unique arrow; `Δ_x : x ⟶ x × x` is the diagonal;
`α : (x × y) × z ≅ x × (y × z)`, `λ : 1 × x ≅ x`, `ρ : x × 1 ≅ x` and `σ : x × y ≅ y × x` are
the canonical isomorphisms. For loose arrows `m : a ⇸ b` and `n : c ⇸ d` the product is
`m × n : a × c ⇸ b × d`. For parallel loose arrows `m, n : a ⇸ b` the local product is
`m ∧ n = Δ_! ⊙ (m × n) ⊙ Δ^* : a ⇸ b`, and `⊤_{a,b} = !_! ⊙ !^* : a ⇸ b` is the local
terminal (CartesianDoubleCategories 1.2).

**Tabulators.** For `m : a ⇸ b` the tabulator is an object `⊤m` with legs `l : ⊤m ⟶ a` and
`r : ⊤m ⟶ b` and a cell `U_{⊤m} ⇒ m` with frames `(l, r)`, universal among cells from unit
loose arrows to `m` (CartesianDoubleCategories 2.1). The symbol `⊤` with one loose argument is
always a tabulator; with two object subscripts it is the local terminal.

**Regular categories.** A regular category is a category with Mathlib's `CategoryTheory.Regular`
instance: finite limits, a coequalizer for every kernel pair, and regular epimorphisms stable
under pullback. `Sub(A)` is Mathlib's `Subobject A`.

**Names.** Names in code font that are not Mathlib or Tau Ceti declarations are proposed names.

## Layer 0: the definition

### 0.1 Double categories of relations

Let `D` be a flat cartesian equipment. For an object `x` put

```text
δ₁ = ⟨π₁, ⟨π₂, π₂⟩⟩ : x × x ⟶ x × (x × x)        δ₂ = ⟨π₁, ⟨π₁, π₂⟩⟩ : x × x ⟶ x × (x × x)
```

so that `δ₁ = 𝟙 × Δ` and `δ₂ = (Δ × 𝟙) ≫ α`. The object `x` is *discrete* when the Frobenius
equation holds:

```text
Δ^* ⊙ Δ_!  ≅  δ₁_! ⊙ δ₂^*        in D(x × x, x × x),
```

where `Δ^* : x × x ⇸ x`, `Δ_! : x ⇸ x × x`, `δ₁_! : x × x ⇸ x × (x × x)` and
`δ₂^* : x × (x × x) ⇸ x × x`. A *double category of relations* is a flat cartesian equipment in
which every object is discrete. The source writes the right-hand side as a composite of
products of loose arrows, `(U_x × Δ_!) ⊙ (Δ^* × U_x)` up to the associator; prove that the two
forms are isomorphic, using that the product functor preserves companions and conjoints
(Equipments 2.5).

Prove that the inequality `Δ^* ⊙ Δ_! ≤ δ₁_! ⊙ δ₂^*` holds in every flat cartesian equipment, as
the Beck–Chevalley comparison of Equipments 3.4 for the commutative square
`Δ ≫ δ₁ = Δ ≫ δ₂`, so that discreteness is the single inequality
`δ₁_! ⊙ δ₂^* ≤ Δ^* ⊙ Δ_!`.

**The reading of "locally posetal".** Lambert [La22, Definition 3.2] defines a double category
of relations as a locally posetal cartesian equipment with every object discrete, and does not
define "locally posetal". This roadmap reads it as flat. Hoshino and Nasu
[HN, Definition 4.1.7] separate two notions: a double category is *locally preordered* when
there is at most one cell for each frame, which is flatness, and *locally posetal* when it is
locally preordered and its tight 2-category (Equipments 3.6) is locally posetal, that is, two
parallel tight arrows `f, g` with `f_! ≅ g_!` are equal. By [HN, Lemma 4.1.9] a discrete
cartesian equipment is locally posetal in their sense if and only if it is locally preordered
and unit-pure. Unit-purity is therefore not part of the definition here; 1.5 proves this lemma
and shows that the difference between the two readings is exactly unit-purity.

**API.** `IsDiscrete x`; the class `IsDoubleCategoryOfRelations D` of double categories of
relations as a mixin on a flat cartesian equipment; `dupSnd x` and `dupFst x` for `δ₁` and
`δ₂`; discreteness is invariant under isomorphism of objects; the terminal
object is discrete; a product of discrete objects is discrete; discreteness transports along
equivalences of double categories.

**Checks.**

- In `RelDbl` (Equipments 4.1) both sides of the Frobenius equation at a type `X` are the
  relation `fun (a, b) (c, d) => a = b ∧ b = c ∧ c = d`.
- For a category `C` with finite limits, `SpanDbl C` (Equipments 4.2) is a cartesian equipment
  in which `Δ^* ⊙ Δ_! ≅ δ₁_! ⊙ δ₂^*` holds at every object, and it is flat only when every
  hom-set of `C` has at most one element; for `C = Type u` it is not a double category of
  relations.

*Needs:* [Equipments](../Equipments/README.md) 0.3, 2.5, 3.2, 3.4;
[CartesianDoubleCategories](../CartesianDoubleCategories/README.md) 0.1 and Layer 1.
*Reference:* [La22, Definition 3.2, equation (3.2)]; [HN, Definition 4.1.7, Lemma 4.1.9];
[CW, Definition 2.1].

### 0.2 Equivalent forms of discreteness

Prove, in a flat equipment, that every split monomorphism is an inclusion (Equipments 3.3): if
`s ≫ p = 𝟙`, then `s_! ≤ p^*` and `s^* ≤ p_!`, hence `s_! ⊙ s^* ≤ p^* ⊙ p_! ≤ U`. In particular,
in a flat cartesian equipment every diagonal is an inclusion, `Δ_! ⊙ Δ^* ≅ U_x`.

Hoshino and Nasu call an object `x` of a cartesian equipment discrete when three pullback
squares of tight arrows satisfy the internal Beck–Chevalley condition
(CartesianDoubleCategories 3.1): the square exhibiting `x` as the pullback of `Δ` along `Δ`,
and the two orientations of the square exhibiting `x`, with `Δ` and `Δ`, as the pullback of
`δ₁` and `δ₂`. Prove that the first condition is the statement that `Δ` is an inclusion, that
the second is the Frobenius equation of 0.1, and that the third, `Δ^* ⊙ Δ_! ≅ δ₂_! ⊙ δ₁^*`,
follows from the second by conjugating with the companions of `σ : x × x ≅ x × x` and of the
isomorphism of `x × (x × x)` that reverses the three coordinates. Conclude that in a flat
cartesian equipment the definition of 0.1 and the definition of Hoshino and Nasu agree.

**Checks.**

- In `RelDbl` the diagonal of `X` is injective, and `Δ_! ⊙ Δ^*` is equality on `X`.
- In a flat equipment a tight arrow with a retraction is an inclusion, and a tight arrow with a
  section is a cover.

*Needs:* 0.1; Equipments 2.3, 3.3; CartesianDoubleCategories 3.1. *Reference:*
[La22, Corollary 3.4]; [HN, Definition 3.1.7, Remark 3.1.8].

### 0.3 Morphisms

A morphism of double categories of relations is a cartesian double functor: a pseudo double
functor that preserves finite products in the sense of CartesianDoubleCategories Layer 0. Prove
that such a functor `F` preserves companions, conjoints, restrictions and extensions
(Equipments 2.5, 3.5), local products and local terminals, the Frobenius equation, and the
reverse of 1.2: `F (r°) ≅ (F r)°`. Define the 2-category `DblRel` as the full sub-2-category of
the 2-category of cartesian equipments on the double categories of relations, with cartesian
double functors and tight transformations. Record the lax variant: a normal lax double functor that
preserves finite products strictly on objects and tight arrows and whose comparison
`F m × F n ⇒ F (m × n)` is invertible. Normality is part of the variant. The right adjoint `G`
of 3.4 is of this kind when `D` there is cartesian and satisfies conditions 1–3 of 3.4.

**Checks.**

- The identity functor and composites of cartesian double functors are cartesian.
- An equivalence of double categories between flat cartesian equipments is cartesian, so that
  being a double category of relations is invariant under equivalence.

*Needs:* 0.1; Equipments 1.1–1.4, 2.5, 3.5; CartesianDoubleCategories Layer 0.
*Reference:* [La22, §2]; [LP, §2].

### Examples

- `RelDbl.{u}` is a double category of relations.
- The double category whose objects are setoids, whose tight arrows are the functions that
  respect the equivalence relations, whose loose arrows `X ⇸ Y` are the relations saturated for
  the two equivalence relations, and whose cells are implications, is a double category of
  relations. Two distinct tight arrows that are pointwise equivalent have isomorphic
  companions, so it is not unit-pure.
- The terminal double category is a double category of relations.

### Dependencies

Equipments Layers 0–3; CartesianDoubleCategories Layers 0, 1 and 3.1.

## Layer 1: the loose bicategory

Throughout this layer `D` is a double category of relations and `LooseBicat D` its loose
bicategory (Equipments 0.3), whose hom-categories are preorders.

### 1.1 The loose bicategory is a bicategory of relations

Prove that `LooseBicat D` is a locally posetal cartesian bicategory and a bicategory of
relations in the sense of BicategoriesOfRelations 1.1, 2.1 and 2.2. The source states this with
a sketch of the proof. The obligations are:

1. the pseudo double functor `× : D × D ⥤ D` and the object `1` induce, by Equipments 1.5, a
   pseudofunctor `LooseBicat D × LooseBicat D ⥤ LooseBicat D`, and the companions `α_!`, `λ_!`,
   `ρ_!`, `σ_!` are equivalences that are pseudonatural in loose arrows: for `m : a ⇸ b` and
   `n : c ⇸ d`, `(m × n) ⊙ σ_! ≅ σ_! ⊙ (n × m)` in `D(a × c, d × b)`, and likewise for `α`, `λ`
   and `ρ`; each isomorphism is obtained from the invertible cell component of the tight
   natural isomorphism by Equipments 2.4 and CartesianDoubleCategories 4.1 and 4.2; the
   pentagon, triangle and hexagon isomorphisms and `σ_! ⊙ σ_! ≅ U` follow from the
   corresponding equations of tight arrows by functoriality of companions;
2. each object `x` carries the comonoid `(Δ_x)_! : x ⇸ x × x`, `(!_x)_! : x ⇸ 1`, which is
   coassociative, counital and cocommutative up to isomorphism because the tight arrows satisfy
   the corresponding equations and companions are functorial (Equipments 2.2);
3. `(Δ_x)_!` and `(!_x)_!` are maps, with right adjoints `Δ_x^*` and `!_x^*` (Equipments 2.3);
4. every loose arrow `p : x ⇸ y` is a lax comonoid homomorphism: `p ⊙ Δ_! ≤ Δ_! ⊙ (p × p)` in
   `D(x, y × y)` and `p ⊙ !_! ≤ !_!` in `D(x, 1)`, from the cells of the tight transformations
   `Δ` and `!` at `p`;
5. items 1–4 are the whole of the definition of BicategoriesOfRelations 1.1. Prove that the
   local meet and top of BicategoriesOfRelations 1.2 for this structure are the local product
   `m ∧ n` and local terminal `⊤_{a,b}` of CartesianDoubleCategories 1.2, and that the
   projections of BicategoriesOfRelations 1.1 are `π₁_!` and `π₂_!`, so that
   `m × n ≅ (π₁_! ⊙ m ⊙ π₁^*) ∧ (π₂_! ⊙ n ⊙ π₂^*)` in `D(a × c, b × d)`;
6. every object is discrete in the sense of BicategoriesOfRelations 2.1: the law there reads
   `Δ^* ⊙ Δ_! ≅ δ₂_! ⊙ δ₁^*`, the third condition of 0.2, and its mirrored form is the
   Frobenius equation of 0.1.

Every result of BicategoriesOfRelations Layers 0–3 then applies to `LooseBicat D`. The
remaining sections of this layer restate the ones used downstream in double-categorical terms.

**API.** The instance of the structures of BicategoriesOfRelations 1.1 and 2.2 on
`LooseBicat D`; a cartesian double functor induces a pseudofunctor (BicategoriesOfRelations
0.4) that preserves the tensor, the diagonals and the terminal 1-cells up to isomorphism; the
construction is compatible with identities and composition of cartesian double functors.

**Checks.**

- For `RelDbl` the resulting structure is the bicategory of relations on types with the
  cartesian product of types as tensor.
- In `RelDbl`, `p ⊙ Δ_! ≤ Δ_! ⊙ (p × p)` reads `p x y ∧ y = y' → p x y ∧ p x y'`, and the
  reverse inequality holds exactly when `p` is single-valued.

*Needs:* 0.1, 0.2; Equipments 0.3, 1.5, 2.2–2.4; CartesianDoubleCategories 1.2, 4.1, 4.2;
[BicategoriesOfRelations](../BicategoriesOfRelations/README.md) 0.1, 0.4, 1.1, 1.2, 2.1, 2.2.
*Reference:* [La22, Proposition 3.1 and the paragraph after Definition 3.2];
[CW, §1, Theorem 1.6, Definition 2.1].

### 1.2 The reverse

For an object `a` put

```text
η_a = !^* ⊙ Δ_! : 1 ⇸ a × a            ε_a = Δ^* ⊙ !_! : a × a ⇸ 1.
```

For `r : a ⇸ b` define the *reverse* `r° : b ⇸ a` as the composite

```text
r° = (ρ⁻¹)_! ⊙ (U_b × η_a) ⊙ (α⁻¹)_! ⊙ ((U_b × r) × U_a) ⊙ (ε_b × U_a) ⊙ λ_!
```

through `b × 1`, `b × (a × a)`, `(b × a) × a`, `(b × b) × a` and `1 × a`. Here `η_a` and `ε_a`
are the unit and counit of BicategoriesOfRelations 2.3, and this composite is the mirrored
formula of BicategoriesOfRelations 2.4, isomorphic to the involution defined there. Prove:

- the triangle isomorphisms for `η_a` and `ε_a`, so that every object is its own dual in
  `LooseBicat D` (compact closure);
- `(−)°` is monotone, `r°° ≅ r`, `(r ⊙ s)° ≅ s° ⊙ r°`, `(U_a)° ≅ U_a`, `(m ∧ n)° ≅ m° ∧ n°`,
  `(⊤_{a,b})° ≅ ⊤_{b,a}`, `(m × n)° ≅ m° × n°`;
- for a tight arrow `f : a ⟶ b`, `(f_!)° ≅ f^*` and `(f^*)° ≅ f_!`. The proof: `(−)°` reverses
  adjunctions, a map `g` in a bicategory of relations has right adjoint `g°`, and right
  adjoints are unique up to isomorphism, so `(f_!)° ≅ f^*` from `f_! ⊣ f^*`;
- a cell with boundary `(m, n, f, g)` exists if and only if a cell with boundary
  `(m°, n°, g, f)` exists.

Assemble these into a pseudo double functor `(−)° : D ⥤ Dˡᵒᵖ` that is the identity on objects
and tight arrows, and prove that it is an equivalence of double categories whose
pseudo-inverse is the same construction on `Dˡᵒᵖ`. The source [HN, Proposition 3.1.15] states
the equivalence for discrete cartesian equipments that need not be flat and leaves the
coherence conditions to the reader; here flatness reduces the obligations to the existence of
the cells listed above, and each of them is to be constructed.

When `m : a ⇸ b` has a strong tabulator with legs `l : ⊤m ⟶ a` and `r : ⊤m ⟶ b`, so that
`m ≅ l^* ⊙ r_!` (CartesianDoubleCategories 2.2), prove `m° ≅ r^* ⊙ l_!`. This follows from the
rules above. The source [La22, Proposition 10.3] takes the right-hand side as the definition of
the reverse and does not verify the identities; this roadmap defines the reverse without
tabulators and proves the formula.

**API.** `cup a`, `cap a` and `reverse r` for `η_a`, `ε_a` and `r°`. The mirror-image composite
`(λ⁻¹)_! ⊙ (η_a × U_b) ⊙ α_! ⊙ (U_a × (r × U_b)) ⊙ (U_a × ε_b) ⊙ ρ_! : b ⇸ a` is isomorphic
to `r°`; the transpose `r ↦ r̂ = (r × U_b) ⊙ ε_b` of BicategoriesOfRelations 2.5, with inverse
built from `η_b`, is an equivalence of
preorders `D(a, b) ≃ D(a × b, 1)` compatible with restriction along tight arrows; the same
for `D(a, b) ≃ D(1, a × b)`.

**Checks.**

- In `RelDbl`, `r° = Function.swap r`, `η_a` is `fun _ (x, y) => x = y`, and the equivalence
  `D(a, b) ≃ D(a × b, 1)` sends `r` to `fun (x, y) _ => r x y`.
- `(f_! ⊙ f^*)° ≅ f_! ⊙ f^*` and `(f^* ⊙ f_!)° ≅ f^* ⊙ f_!`.

*Needs:* 1.1; Equipments 0.4, 1.4, 2.3; CartesianDoubleCategories 2.2;
[BicategoriesOfRelations](../BicategoriesOfRelations/README.md) 2.3 (compact closure), 2.4
(the involution), 2.5 (the transpose) and 3.1 (the right adjoint of a map `g` is `g°`, and the
involution preserves local meets and tops).
*Reference:* [HN, Definition 3.1.11, Remark 3.1.12, Proposition 3.1.13, Proposition 3.1.15,
Corollary 3.1.17, Lemmas 3.1.19 and 3.1.20]; [La22, Proposition 10.3];
[La26, Lemma 10.1]; [CW, Theorem 2.4].

### 1.3 The modular laws

Prove, for a tight arrow `f : a ⟶ b`:

- for `m : a ⇸ c` and `n : b ⇸ c`, `(f^* ⊙ m) ∧ n ≅ f^* ⊙ (m ∧ (f_! ⊙ n))` in `D(b, c)`;
- for `p : c ⇸ a` and `q : c ⇸ b`, `(p ⊙ f_!) ∧ q ≅ (p ∧ (q ⊙ f^*)) ⊙ f_!` in `D(c, b)`.

In each case the inequality `≥` holds in every flat cartesian equipment, from the counit
`f^* ⊙ f_! ≤ U_b` and the universal property of the local product. The inequality `≤` is the
content. Derive it from the two inequalities

```text
Δ_! ⊙ (f^* × U_b)  ≤  f^* ⊙ Δ_! ⊙ (U_a × f_!)        in D(b, a × b),
(f_! × U_b) ⊙ Δ^*  ≤  (U_a × f^*) ⊙ Δ^* ⊙ f_!        in D(a × b, b),
```

which are the two sliding inequalities of BicategoriesOfRelations 3.2 at `r = f^*` and at
`r = f_!`, together with `m ∧ n = Δ_! ⊙ (m × n) ⊙ Δ^*`. Prove
also the modular law for arbitrary loose arrows `r : a ⇸ b`, `s : b ⇸ c`, `t : a ⇸ c`:

```text
(r ⊙ s) ∧ t  ≤  r ⊙ (s ∧ (r° ⊙ t))        (r ⊙ s) ∧ t  ≤  (r ∧ (t ⊙ s°)) ⊙ s        in D(a, c),
```

and show that the two laws for tight arrows are the cases `r = f^*` and `s = f_!`, by 1.2.
The second proof of the tight-arrow laws, from the Beck–Chevalley condition for pullbacks
[HN, Proposition 3.1.10], is not required.

**Checks.**

- In `RelDbl` the first law reads: `(∃ x, f x = y ∧ m x z) ∧ n y z` if and only if
  `∃ x, f x = y ∧ m x z ∧ n (f x) z`.
- For arbitrary `r`, `s`, `t` in `RelDbl` the first general law,
  `(r ⊙ s) ∧ t ≤ r ⊙ (s ∧ (r° ⊙ t))`, is a strict inequality when `X` has two elements, `Y`
  and `Z` have one, `r` and `s` are the top relations and `t` holds at exactly one element of
  `X`: the left side holds at exactly one pair and the right side at both. For the same data
  both sides of the second general law hold at exactly one pair.

*Needs:* 1.1, 1.2; CartesianDoubleCategories 1.2;
[BicategoriesOfRelations](../BicategoriesOfRelations/README.md) 3.2 (the sliding inequalities
and the modular law).
*Reference:* [La22, equation (2.1), Lemma 2.9, Remark 2.10, Corollary 3.3];
[HN, Definition 3.1.9, Proposition 3.1.10]; [La26, Proposition 10.2];
[CW, Theorem 2.4, Remark 2.9(ii)].

### 1.4 Frobenius reciprocity

For tight arrows `f : x ⟶ z` and `g : y ⟶ w` and loose arrows `m : x ⇸ y` and `p : z ⇸ w`,
CartesianDoubleCategories 1.4 constructs in every cartesian equipment the comparison

```text
∐_{f,g} (m ∧ (f, g)^* p)  ⟶  (∐_{f,g} m) ∧ p        in D(z, w),
```

where `(f, g)^* p = f_! ⊙ p ⊙ g^* : x ⇸ y` and `∐_{f,g} m = f^* ⊙ m ⊙ g_! : z ⇸ w`. Prove
that in a double category of relations it is invertible. By flatness it suffices to prove the
reverse inequality, which is the chain

```text
(f^* ⊙ m ⊙ g_!) ∧ p  ≤  f^* ⊙ ((m ⊙ g_!) ∧ (f_! ⊙ p))
                     ≤  f^* ⊙ (m ∧ (f_! ⊙ p ⊙ g^*)) ⊙ g_!,
```

the first step being the first modular law of 1.3 for `f`, with `m ⊙ g_! : x ⇸ w` and
`p : z ⇸ w`, and the second the second modular law for `g`, with `m : x ⇸ y` and
`f_! ⊙ p : x ⇸ w`, followed by monotonicity of `f^* ⊙ −`. The printed proof in the source has
`m ⊙ g^*` in the middle term, which does not typecheck; `m ⊙ g_!` is meant.

**API.** The one-sided forms for `(f, 𝟙)` and `(𝟙, g)`; naturality of the isomorphism in `m`
and `p`; compatibility with composition of pairs of tight arrows.

**Checks.**

- In `RelDbl` both sides are `fun z w => (∃ x y, f x = z ∧ g y = w ∧ m x y) ∧ p z w`.
- With `m = ⊤_{x,y}` the statement reads `∐_{f,g} ((f, g)^* p) ≅ (∐_{f,g} ⊤_{x,y}) ∧ p`.

*Needs:* 1.3; Equipments 3.4; CartesianDoubleCategories 1.4. *Reference:*
[La26, Construction 10.3, Proposition 10.4].

### 1.5 Unit-purity

For parallel tight arrows `f, g : a ⟶ b` write `f ≈ g` when there is a cell
`U_a ⇒ U_b` with frames `(f, g)`; equivalently `U_a ≤ f_! ⊙ g^*`, equivalently `g_! ≤ f_!`.
Prove:

- `≈` is reflexive and transitive in every flat equipment, and is preserved by composition on
  both sides;
- in a double category of relations `≈` is symmetric, by applying `(−)°` of 1.2 to the cell
  and using `(U_a)° ≅ U_a`; hence `f ≈ g` if and only if `f_! ≅ g_!`, and the tight 2-category
  of Equipments 3.6 is locally an equivalence relation [HN, Lemma 3.1.16];
- a double category of relations is unit-pure (CartesianDoubleCategories 2.3) if and only if
  `≈` is equality, if and only if it is locally posetal in the sense of Hoshino and Nasu
  [HN, Lemma 4.1.9].

Unit-purity is thus an additional property of a double category of relations. It does not
follow from the existence of strong tabulators, as the setoid example shows; it follows from
the subobject comprehension scheme (2.3).

**Checks.**

- `RelDbl` is unit-pure: a cell `U_X ⇒ U_Y` with frames `(f, g)` is a proof that
  `x = x' → f x = g x'`, which holds exactly when `f = g`.
- In the setoid example of Layer 0, `f ≈ g` is pointwise equivalence, which is symmetric and is
  not equality.

*Needs:* 1.2; Equipments 3.6; CartesianDoubleCategories 2.3. *Reference:*
[HN, Lemma 3.1.16, Definition 4.1.7, Lemma 4.1.9]; [La22, Definition 4.3, Lemma 7.4].

### 1.6 Companions are maps and comonoid homomorphisms

For a tight arrow `f : a ⟶ b`, `f_!` is a map in `LooseBicat D` with right adjoint `f^*`
(Equipments 2.3), and `f^* ≅ (f_!)°` by 1.2. CartesianDoubleCategories 4.3 proves that in
every cartesian equipment `f_!` is a comonoid homomorphism: the canonical globular cells
`f_! ⊙ (Δ_b)_! ⟶ (Δ_a)_! ⊙ (f_! × f_!)` in `D(a, b × b)` and `f_! ⊙ (!_b)_! ⟶ (!_a)_! ⊙ I` in
`D(a, 1)` are invertible. This section uses that theorem and does not prove it again. The
targets here are the statements specific to a double category of relations. Prove the converse
supplied by BicategoriesOfRelations 3.1 through 1.1: a loose arrow of `D` is a map if and only
if it is a comonoid homomorphism in the sense of CartesianDoubleCategories 4.3. Define the
functor from the tight category of `D` to the category
`Map(LooseBicat D)` of BicategoriesOfRelations 0.3, whose morphisms are isomorphism classes of
maps, `f ↦ f_!`; it is faithful if and only if `D` is unit-pure, by 1.5.

**Checks.**

- In `RelDbl` a relation is a map if and only if it is the graph of a function, and the functor
  `f ↦ f_!` is an equivalence onto the category of maps.
- In the setoid example the functor is full and is not faithful.

*Needs:* 1.1, 1.2, 1.5; Equipments 2.2, 2.3; CartesianDoubleCategories 4.3;
[BicategoriesOfRelations](../BicategoriesOfRelations/README.md) 0.3, 1.3, 3.1.
*Reference:* [La22, Corollary 3.5, Remark 3.6]; [CW, Lemma 2.5].

### Examples

- In `RelDbl`: reverse is `Function.swap`, the modular laws and Frobenius reciprocity are the
  displayed first-order equivalences, and maps are graphs of functions.
- In `Rel(E)` of Layer 3 the reverse of a subobject of `A × B` is its image under
  `σ : A × B ≅ B × A`.

### Dependencies

Layer 0; Equipments Layers 0–3; CartesianDoubleCategories Layers 1 and 2 and 4.1–4.3;
BicategoriesOfRelations Layers 0–3.

## Layer 2: tabulators and comprehension

Throughout this layer `D` is a double category of relations.

### 2.1 Tabulators in a double category of relations

Assume `D` has tabulators (CartesianDoubleCategories 2.1). Since `D` is flat, the universal
property is one-dimensional: tight arrows `t ⟶ ⊤m` correspond bijectively to pairs
`(u : t ⟶ a, v : t ⟶ b)` for which a cell `U_t ⇒ m` with frames `(u, v)` exists.

CartesianDoubleCategories 2.1 states, and this section uses without a second proof, that in a
flat double category the legs of a tabulator are jointly monic, so that
`⟨l, r⟩ : ⊤m ⟶ a × b` is a monomorphism; that in a precartesian equipment a tabulator of
`m ∧ n` is a pullback of the tabulators of `m` and `n` over `a × b` and a tabulator of
`⊤_{a,b}` is `a × b`; and that a tabulator of a restriction `(f, g)^* n` is the limit of the
diagram `a ⟶ c ⟵ ⊤n ⟶ d ⟵ b`. The targets of this section are the statements specific to a
double category of relations. Prove:

- `⊤` is a functor `D(a, b) ⥤ MonoOver (a × b)` and descends to a monotone map
  `⊤ : D(a, b) → Sub(a × b)`, which preserves binary meets and the top element by the cited
  statements;
- `⊤(U_a)` is `a` with legs `(𝟙, 𝟙)` if and only if the relation `≈` of 1.5 is equality on
  tight arrows with codomain `a`;
- `⊤((f, g)^* n) ⟶ a × b` is the pullback of `⊤n ⟶ c × d` along `f × g : a × b ⟶ c × d`, from
  the cited limit formula;
- `⊤(m°)` is `⊤m` with its two legs exchanged, by the last item of 1.2.

A tabulator is *strong* when `m ≅ l^* ⊙ r_!`, equivalently when the tabulating cell is
opcartesian (CartesianDoubleCategories 2.2). Lambert [La22, Definition 4.8] calls a cartesian
equipment *functionally complete* when it has tabulators, every tabulator is strong, and
`(l_! ⊙ l^*) ∧ (r_! ⊙ r^*) ≅ U_{⊤m}` for every tabulator, which says that `⟨l, r⟩` is an
inclusion; when `D` is unit-pure with strong tabulators this last clause follows from the
monicity of `⟨l, r⟩`, by 2.2. CartesianDoubleCategories 2.4 uses the name for strong tabulators
with jointly monic legs, which `D` has as soon as its tabulators are strong. This is not the
functional completeness of Carboni and Walters
[CW, §3], which is a condition on a bicategory of relations stated with maps in
place of tight arrows and is defined in BicategoriesOfRelations 5.1; the two are compared in
[HN, Remark 4.3.2]. Prove that if `D` is unit-pure and has strong
tabulators, then `LooseBicat D` is functionally complete in the sense of
BicategoriesOfRelations 5.1, in the form: every `r : x ⇸ 1` is isomorphic to `l^* ⊙ !_!` for a
tight arrow `l` with `l_! ⊙ l^* ≅ U`; here `l` is the first leg of `⊤r`, and 2.2 is used.

**Checks.**

- In `RelDbl`, `⊤m` is `{p : X × Y // m p.1 p.2}` with the two projections, every tabulator is
  strong, and under `Types.subobjectEquivSet` the map `⊤ : D(X, Y) → Sub(X × Y)` sends `m` to
  the set `{p | m p.1 p.2}`.
- In the setoid example `⊤(U_a)` is the set of pairs of equivalent elements of `a`, with the
  equivalence relation induced from `a × a`.

*Needs:* Layer 0; 1.2; CartesianDoubleCategories 2.1, 2.2, 2.4; BicategoriesOfRelations 5.1;
Mathlib `MonoOver`, `Subobject`.
*Reference:* [La22, Definitions 4.1, 4.5 and 4.8, Proposition 4.7]; [GP99, §5];
[HN, Definition 2.1.14, Remark 4.3.2].

### 2.2 Inclusions and monomorphisms

CartesianDoubleCategories 2.4 proves, for every unit-pure equipment, that each inclusion
(Equipments 3.3) is a monomorphism of the tight category, and that with strong tabulators each
monomorphism is an inclusion. This roadmap does not prove these again. For a double category
of relations `D` they read:

- if `D` is unit-pure, every inclusion is a monomorphism of the tight category;
- if `D` is unit-pure and has strong tabulators, the inclusions are exactly the monomorphisms.

The target specific to this roadmap is the clause of Lambert's functional completeness. Prove:
if `D` is unit-pure and has strong tabulators, then for a tabulator with legs `l : ⊤m ⟶ a` and
`r : ⊤m ⟶ b`,

```text
(l_! ⊙ l^*) ∧ (r_! ⊙ r^*)  ≅  U_{⊤m}        in D(⊤m, ⊤m).
```

The proof: with `j = ⟨l, r⟩ : ⊤m ⟶ a × b`, the left side is isomorphic to the kernel
`j_! ⊙ j^*`, because `U_{a × b} ≅ U_a × U_b` (CartesianDoubleCategories 0.1) and a product of
cartesian cells is cartesian (CartesianDoubleCategories 1.1); `j` is a
monomorphism by 2.1, hence an inclusion by the cited theorem.

The source [La22, Lemma 4.6] has full faithfulness of the unit functor, which is unit-purity, as
the hypothesis of both of its parts, and strong tabulators as the additional hypothesis of the
second; these are the hypotheses of CartesianDoubleCategories 2.4 and of the two items above.

**Checks.**

- In `RelDbl` inclusions are the injective functions, which are the monomorphisms of `Type u`.
- In the setoid example the identity function from a two-element set with the discrete
  equivalence relation to the same set with the total one is a monomorphism and is not an
  inclusion.

*Needs:* 2.1, 1.5; Equipments 3.3; CartesianDoubleCategories 0.1, 1.1, 1.2, 2.3, 2.4.
*Reference:*
[La22, Lemma 4.6, Proposition 4.7].

### 2.3 The subobject comprehension scheme

Assume `D` has tabulators. For a monomorphism `⟨u, v⟩ : s ⟶ a × b` the loose arrow
`u^* ⊙ v_! : a ⇸ b` is the extension of `U_s` along `(u, v)`. Prove that
`s ↦ u^* ⊙ v_!` is a monotone map `Sub(a × b) → D(a, b)` left adjoint to `⊤` as a Galois
connection: `u^* ⊙ v_! ≤ m` if and only if `s ≤ ⊤m`. Prove that the following are equivalent:

1. `⊤ : D(a, b) → Sub(a × b)` is an equivalence of preorders for all `a`, `b`;
2. every tabulator is strong, and every monomorphism `⟨u, v⟩ : s ⟶ a × b` is a tabulator of
   `u^* ⊙ v_!`.

`D` has a *subobject comprehension scheme* (`HasSubobjectComprehension D`) when these hold. The Galois connection and the
equivalence of 1 and 2 use only that `D` is a flat equipment with tabulators whose tight
category has binary products. Prove, under the same hypotheses, that a subobject comprehension
scheme implies unit-purity: for `f ≈ g : a ⟶ b` one has `g_! ≤ f_!` (1.5); the monomorphisms
`⟨𝟙, g⟩` and `⟨𝟙, f⟩ : a ⟶ a × b` have extensions `g_!` and `f_!`; an equivalence of preorders
reflects the order, so `⟨𝟙, g⟩ ≤ ⟨𝟙, f⟩` in `Sub(a × b)`; the comparison `φ : a ⟶ a` satisfies
`φ = 𝟙` and `φ ≫ f = g`, hence `f = g`.

**API.** Under a subobject comprehension scheme: `⊤` preserves and reflects local products,
restriction corresponds to pullback of subobjects, extension along `(f, g)` corresponds to
`Subobject.exists (prod.map f g)` once images exist (3.3), and reverse corresponds to
`Subobject.map σ`.

**Checks.**

- `RelDbl` has a subobject comprehension scheme.
- The setoid example has tabulators and they are strong, and it has no subobject comprehension
  scheme: for a setoid `a` whose equivalence relation is not equality, the diagonal subobject
  of `a × a` and the subobject of equivalent pairs are distinct and both have `U_a` as
  extension.

*Needs:* 1.5, 2.1, 2.2; Equipments 3.1, 3.4. *Reference:* [La22, equation (8.1), Lemma 8.1,
Definition 8.2, Lemma 7.4].

### 2.4 Pullbacks and the Beck–Chevalley condition

Assume `D` is unit-pure with strong tabulators. For a cospan of tight arrows `h : a ⟶ c`,
`e : b ⟶ c`, prove that the tabulator of `h_! ⊙ e^* : a ⇸ b` with its legs is a pullback of
`h` and `e` in the tight category, and that every pullback square of tight arrows satisfies
the internal Beck–Chevalley condition; both are instances of CartesianDoubleCategories 3.2.
Deduce that the tight category has finite limits: it has finite products because `D` is
cartesian, and equalizers are pullbacks of diagonals.

**Checks.**

- In `RelDbl`, `⊤(h_! ⊙ e^*)` is `{p : A × B // h p.1 = e p.2}`.
- For a pullback square `u ≫ h = v ≫ e` the Beck–Chevalley isomorphism reads
  `u^* ⊙ v_! ≅ h_! ⊙ e^*` in `D(a, b)`.

*Needs:* 2.1, 2.2; CartesianDoubleCategories 3.1, 3.2. *Reference:* [La22, Definition 7.1,
Lemma 7.2, Lemma 9.3]; [Al, Proposition 5.2.3]; [HN, Definitions 3.1.1 and 3.1.2].

### Examples

- `RelDbl` and `Rel(E)` (Layer 3) are functionally complete in the sense of Lambert and have
  subobject comprehension schemes.
- The setoid example separates strong tabulators from the comprehension scheme and from
  unit-purity.

### Dependencies

Layers 0 and 1; Equipments Layer 3; CartesianDoubleCategories Layers 2 and 3;
BicategoriesOfRelations 5.1; Mathlib
`Subobject`, `MonoOver`, `IsPullback`.

## Layer 3: relations in a regular category

### 3.1 The double category `Rel(E)`

Let `E` be a regular category. Define `Rel(E)`: the tight category is `E`; `Loose A B` is
`Subobject (A ⨯ B)`; a cell with boundary `(R, S, f, g)` is a proof of
`R ≤ (Subobject.pullback (prod.map f g)).obj S`; the loose identity of `A` is the diagonal
subobject; the composite of `R : A ⇸ B` and `S : B ⇸ C` is

```text
R ⊙ S = ∃_{⟨π_A, π_C⟩} (⟨π_A, π_B⟩^* R ⊓ ⟨π_B, π_C⟩^* S)        over A × (B × C),
```

with `∃` Mathlib's `Subobject.exists` and `^*` `Subobject.pullback`; equivalently the image in
`A × C` of the pullback over `B` of representing monomorphisms. These are the relations,
identities and composition of BicategoriesOfRelations 4.1, which proves associativity and
unitality as equalities of subobjects, from the Beck–Chevalley equality for `Subobject.exists`
along pullback squares established there and `Regular.exists_inf_pullback_eq_exists_inf`.
Prove that loose composition is monotone and compatible with cells with arbitrary frames, so
that `Rel(E)` is a flat pseudo double category whose coherence cells are identities.

**API.** Composition computed on representatives; the equivalence of `Loose A B` with
jointly monic spans modulo isomorphism; a regular functor `E ⥤ E'` (finite-limit preserving and
preserving regular epimorphisms) induces a strict double functor `Rel(E) ⥤ Rel(E')`, and this
is a 2-functor on the 2-category of regular categories, regular functors and natural
transformations.

**Checks.**

- For `E = Type u`, under `Types.subobjectEquivSet` the composite is relational composition.
- For `f : A ⟶ B` and `g : B ⟶ C` the composite of the subobjects `⟨𝟙, f⟩ : A ⟶ A × B` and
  `⟨𝟙, g⟩ : B ⟶ B × C` is the subobject `⟨𝟙, f ≫ g⟩ : A ⟶ A × C`. This fixes diagrammatic
  order: with the two factors exchanged the composite is typable only when `A = C`.

*Needs:* Equipments 0.1, 0.3; BicategoriesOfRelations 4.1; Mathlib `CategoryTheory.Regular`,
`Regular.strongEpiMonoFactorisation`, `Regular.exists_inf_pullback_eq_exists_inf`,
`Subobject.exists`, `Subobject.existsPullbackAdj`, `Subobject.pullback`, `Subobject.mk`.
*Reference:* [La22, Definition 2.1, Example 2.3]; [HN, Definition 3.2.1, Example 3.2.7].

### 3.2 `Rel(E)` is a double category of relations

Prove:

- `Rel(E)` is an equipment: `f_!` is the subobject `⟨𝟙, f⟩ : A ⟶ A × B` and `f^*` is
  `⟨f, 𝟙⟩ : A ⟶ B × A`; restriction is `Subobject.pullback (prod.map f g)` and extension is
  `Subobject.exists (prod.map f g)`;
- it is cartesian: the product of `R : A ⇸ B` and `S : C ⇸ D` is the subobject of
  `(A × C) × (B × D)` obtained from `R × S` by the middle-four interchange; the local product is
  `⊓` of subobjects and the local terminal is the top subobject;
- every object is discrete. The source does not verify the Frobenius equation for `Rel(E)`;
  the proof computes both sides as the subobject `⟨Δ, Δ⟩ : A ⟶ (A × A) × (A × A)`, the right
  side through the pullback of `δ₁` and `δ₂`;
- it is unit-pure: a cell between diagonals with frames `(f, g)` gives `f = g`;
- inclusions are the monomorphisms and covers are the regular epimorphisms of `E`;
- it has tabulators: the tabulator of `R` is the object `(R : E)` with the two components of
  `R.arrow`; they are strong; `⊤ : Rel(E)(A, B) → Sub(A × B)` is the identity, so `Rel(E)` has
  a subobject comprehension scheme;
- every pullback square of `E` satisfies the internal Beck–Chevalley condition, and the modular
  law of 1.3 for tight arrows is the Frobenius reciprocity of `E`,
  `Regular.exists_inf_pullback_eq_exists_inf`;
- every map of `LooseBicat (Rel(E))` is isomorphic to `f_!` for a unique `f`.

Construct the equivalence of double categories `Rel(Type u) ≃ RelDbl.{u}` that is the identity
on the tight category and is `Types.subobjectEquivSet` on loose arrows. The instance
`Regular (Type u)` is supplied by BicategoriesOfRelations 4.4.

**Checks.**

- In `Rel(E)`, `f_! ⊙ f^*` is the kernel pair of `f` as a subobject of `A × A`, and
  `f^* ⊙ f_!` is the image of `⟨f, f⟩ : A ⟶ B × B`.
- `LooseBicat (Rel(E))` is the bicategory `Rel(E)` of BicategoriesOfRelations 4.1, the
  structure of 1.1 is the one constructed in BicategoriesOfRelations 4.3, and `f_!` is the
  graph of `f` of BicategoriesOfRelations 4.2.

*Needs:* 3.1; Layers 0–2; Equipments 3.2, 3.3; CartesianDoubleCategories Layers 0–3; Mathlib
`Types.subobjectEquivSet`, `Subobject.pullback_top`, the lattice structure of
`Mathlib/CategoryTheory/Subobject/Lattice.lean`;
[BicategoriesOfRelations](../BicategoriesOfRelations/README.md) 4.1–4.4. *Reference:* [La22, Lemmas 2.8, 2.9 and 4.2, Example 4.4]; [HN, Example 3.2.7].

### 3.3 Regularity of the tight category

Let `D` be a double category of relations with a subobject comprehension scheme (2.3); in
particular `D` has tabulators, they are strong, and `D` is unit-pure. This differs from the
printed statement of [La22, Theorem 9.4], which names only "cartesian" as hypothesis: the
hypotheses here are the standing hypotheses of the section that contains it, and the proof uses
all of them. Prove:

- the tight category `D₀` has finite limits (2.4);
- every tight arrow `f : a ⟶ b` factors as a cover followed by an inclusion: the inclusion
  `i` is the first leg of the tabulator of `f^* ⊙ !_! : b ⇸ 1`, the subobject of `b ≅ b × 1`
  corresponding to this loose arrow under 2.3; `f` factors through `i` by the universal
  property of the tabulator, and the factor is a cover;
- covers are the regular epimorphisms of `D₀`: a cover is the coequalizer of its kernel pair,
  and conversely;
- covers are stable under pullback, by the Beck–Chevalley condition of 2.4.

Conclude that `D₀` is a regular category, as an instance of `CategoryTheory.Regular`.

**Checks.**

- For `D = Rel(E)` the factorization is the regular-epi–mono factorization of `E`.
- In `D`, a tight arrow is an isomorphism if and only if it is a cover and an inclusion.

*Needs:* Layer 2; Equipments 3.3; Mathlib `CategoryTheory.Regular`, `IsRegularEpi`,
`StrongEpiMonoFactorisation`. *Reference:* [La22, Lemmas 9.1 and 9.3, Theorem 9.4,
Lemma 10.1].

### 3.4 The comparison adjunction

Let `D` be a flat double category whose tight category `D₀` is regular. Define on loose arrows
`F : Rel(D₀) → D`, `F(s) = u^* ⊙ v_!` for a subobject `⟨u, v⟩ : s ⟶ a × b`, when `D` is an
equipment, and `G : D → Rel(D₀)`, `G(m) = ⊤m`, when `D` has tabulators with `⟨l, r⟩` monic.
Prove the theorem of Lambert in the following form: there is an adjunction `F ⊣ G` in which
`F : Rel(D₀) ⥤ D` is an oplax double functor and `G : D ⥤ Rel(D₀)` is a normal lax double
functor, both the identity on objects and tight arrows (Equipments 1.4), if and only if

1. `D` is a unit-pure equipment,
2. `D` has tabulators and each `⟨l, r⟩ : ⊤m ⟶ a × b` is monic, and
3. for every regular epimorphism `e` of `D₀` the cell `unitCell e` is opcartesian, that is,
   `e` is a cover.

In that case `F` and `G` are isomorphic to the functors given on loose arrows by the two
formulas above, and `F` is normal. This differs from the printed statement of
[La22, Theorem 6.5], which does not ask that `G` be normal: the necessity of conditions 1–3 is
[La22, Lemma 6.1], whose hypothesis is a normalized adjunction, and without normality of `G`
condition 1 is not necessary, as the last Check shows.

The proof of necessity: a cell `U_a ⇒ U_b` with frames `(f, g)`, composed with the unit
comparison `F(U_a) ⇒ U_a` of `F`, corresponds under the adjunction to a cell
`U_a ⇒ G(U_b) ≅ U_b` of `Rel(D₀)` with frames `(f, g)`, which exists only when `f = g`; the unit
of the adjunction at `U_a` gives `U_a ⇒ F(U_a)`, so `F` is normal; `f_!` and `f^*` are `F` of
the subobjects `⟨𝟙, f⟩` and `⟨f, 𝟙⟩`; the subobject `G(m)` is a tabulator of `m`; and the oplax
comparison of `F` at the composite `e^* ⊙ e_! = U_b` of `Rel(D₀)` gives `U_b ≤ e^* ⊙ e_!` in
`D`. For sufficiency, `F` is oplax by condition 3, `G` is lax by condition 2 and normal by
unit-purity (CartesianDoubleCategories 2.3). The source uses the phrase "monic tabulators" both
for condition 2 and for the monicity of the legs separately; condition 2 is the one that the
proof uses.

Then prove that the following are equivalent for such `D`:

1. there is an adjunction `F ⊣ G` as above that is an adjoint equivalence of double
   categories;
2. conditions 1–3 above hold, every tabulator is strong, and every monomorphism
   `⟨u, v⟩ : s ⟶ a × b` is a tabulator of `u^* ⊙ v_!`;
3. `D` is an equipment, regular epimorphisms are covers, and `D` has a subobject comprehension
   scheme (2.3, whose definition and whose proof of unit-purity apply to flat equipments).

**Checks.**

- For `D = Rel(E)` both `F` and `G` are the identity.
- For `D = SpanDbl E`, which is not flat, the statement does not apply; the comparison with
  spans is the subject of [Al] and is outside this roadmap.
- Negative control for normality. Let `D` have tight category `Type u`, exactly one loose
  arrow `a ⇸ b` for each pair of objects and exactly one cell for each frame. `D` is a flat
  equipment, the tabulator of `a ⇸ b` is `a × b` with its projections, and every unit cell is
  opcartesian, so conditions 2 and 3 hold. `F` sending every relation to the one loose arrow
  and `G` sending `a ⇸ b` to the top subobject of `a × b` form an adjunction of an oplax and a
  lax double functor over the identity. `G` is not normal, since `G(U_a)` is the top subobject
  of `a × a`, and `D` is not unit-pure, since a cell `U_a ⇒ U_b` with frames `(f, g)` exists
  for `f ≠ g`.

*Needs:* 3.1, 3.2, Layer 2; Equipments 1.1, 1.4, 3.3; CartesianDoubleCategories 2.1–2.4.
*Reference:* [La22, Lemmas 6.1–6.3, Proposition 6.4, Theorem 6.5, Lemmas 7.3 and 7.4,
Theorem 7.5, Lemma 8.1, Theorem 8.3].

### 3.5 The characterization theorem

Prove: a double category `D` is equivalent to `Rel(E)` for a regular category `E` if and only
if `D` is a double category of relations with a subobject comprehension scheme; in that case
`E ≃ D₀` and the equivalence is `F ⊣ G` of 3.4. The forward implication is 3.2 together with
invariance under equivalence (0.3). For the converse, 3.3 gives regularity of `D₀` and the
identification of regular epimorphisms with covers, and 3.4 gives the equivalence. The full
list of hypotheses of the converse is: flat, cartesian, equipment, every object discrete,
tabulators exist and are strong, and `⊤ : D(a, b) → Sub(a × b)` is an equivalence; monicity
of `⟨l, r⟩` and unit-purity are consequences (2.1, 2.3). The source states only the converse as
a theorem.

Prove the comparison theorem of Hoshino and Nasu restricted to the conditions in scope here:
for a double category `D` the following are equivalent:

1. `D` is equivalent to `Rel(E)` for a regular category `E`;
2. `D` is a flat, unit-pure, discrete cartesian equipment with a comprehension scheme for
   monomorphisms in the sense of [HN, Definition 3.2.10].

Deduce that for a unit-pure double category of relations the comprehension scheme of Hoshino
and Nasu for monomorphisms holds if and only if the subobject comprehension scheme of 2.3
holds. Prove that the 2-functor `E ↦ Rel(E)` of 3.1, from the 2-category of regular
categories, regular functors and natural transformations to the full sub-2-category of
`DblRel` on the double categories of relations with a subobject comprehension scheme, has the
following two properties, which together say that it is a biequivalence of 2-categories:

- every object of the codomain is equivalent, as a double category, to `Rel(E)` for a regular
  category `E` (the first theorem of this section);
- for regular categories `E` and `E'` the functor from the category of regular functors
  `E ⥤ E'` and natural transformations to the category of cartesian double functors
  `Rel(E) ⥤ Rel(E')` and tight transformations is an equivalence of categories.

For the second property: the tight part `H₀` of a cartesian double functor
`H : Rel(E) ⥤ Rel(E')` preserves the terminal object, covers and inclusions, and preserves
pullbacks because a commutative square `u ≫ h = v ≫ e` of `E` is a pullback exactly when
`u^* ⊙ v_! ≅ h_! ⊙ e^*` and `(u_! ⊙ u^*) ∧ (v_! ⊙ v^*) ≅ U`; so `H₀` is a regular functor, and
`H ≅ Rel(H₀)` because every loose arrow is `l^* ⊙ r_!` for its tabulator. A tight
transformation `Rel(K) ⟶ Rel(K')` is a natural transformation `K ⟶ K'`, its cell components
being unique by flatness. The statement on objects is [La22, Theorem 10.2]; the statement on
hom-categories is this roadmap's own and is in none of the sources.

**Checks.**

- `RelDbl.{u}` is equivalent to `Rel(Type u)`.
- The setoid example is not equivalent to `Rel(E)` for any regular `E`, since it is not
  unit-pure; its loose bicategory is biequivalent, in the sense of BicategoriesOfRelations 0.4,
  to that of `RelDbl`.

*Needs:* 3.1–3.4; 0.3; BicategoriesOfRelations 0.4. *Reference:* [La22, Theorem 10.2];
[HN, Definition 3.2.10, Theorem 4.2.9 (i), (iv)]; [CW, Theorem 3.5].

### Examples

- `Rel(E)` for `E` the category of types, of finite types, of groups, of modules over a ring,
  and of sheaves on a site, each of which is regular; the roadmap requires the `Regular`
  instance only for `Type u`.
- A preorder with finite meets, regarded as a category `E`, is regular, and the preorder of
  loose arrows `a ⇸ b` of `Rel(E)` is the down-set of `a ⊓ b` modulo isomorphism.

### Dependencies

Layers 0–2; Equipments Layers 0–3; CartesianDoubleCategories Layers 0–3;
BicategoriesOfRelations Layer 4; Mathlib
`CategoryTheory.Regular`, `Subobject`, `MonoOver`, `Types.subobjectEquivSet`.

## Layer 4: division and powers

### 4.1 Division

A double category of relations `D` has *division* (`HasDivision D`) when for every
`p : a ⇸ b` and every object `c` the monotone map `p ⊙ − : D(b, c) → D(a, c)` has a right adjoint `(−) / p`:
`p ⊙ n ≤ q` if and only if `n ≤ q / p`, for `n : b ⇸ c` and `q : a ⇸ c`. The definition uses
only loose composition and the order, and `HasDivision` is stated for every pseudo double
category. Prove:

- right division: with `q ∖ p := (q° / p°)°`, `− ⊙ p ⊣ (−) ∖ p`, so that `LooseBicat D` is a
  closed bicategory;
- each `D(a, b)` is a Heyting semilattice: with `m̂, n̂ : a × b ⇸ 1` the transposes of
  `m, n : a ⇸ b` (1.2) and `c = U_{a × b} ∧ (m̂ ⊙ m̂°) : a × b ⇸ a × b`, one has
  `c ⊙ k ≅ m̂ ∧ k` for every `k : a × b ⇸ 1` by the modular law, and `m ⇒ n` is the loose
  arrow whose transpose is `n̂ / c`;
- for a tight arrow `f : a ⟶ b` and `q : b ⇸ c`, `q / f^* ≅ f_! ⊙ q` in `D(a, c)`, which holds
  in every flat equipment; `(−) / f_!` is right adjoint to the restriction functor
  `f_! ⊙ − : D(b, c) → D(a, c)`.

**Checks.**

- In `RelDbl`, `(q / p) y z ↔ ∀ x, p x y → q x z`.
- `q / U_a ≅ q` and `q / (p ⊙ p') ≅ (q / p) / p'`.

*Needs:* Layer 1. *Reference:* [La22, Definition 11.1]; [FS, §II, 2.31].

### 4.2 Division and universal quantification

Let `D` be a double category of relations with a subobject comprehension scheme, so that
`D ≃ Rel(D₀)` with `D₀` regular (3.5). This differs from the printed statement of
[La22, Theorem 11.2], which omits the comprehension scheme although its proof uses the
equivalence of 3.5. Prove that `D` has division if and only if for every tight arrow
`f : x ⟶ y` the functor `Subobject.pullback f : Sub(y) ⥤ Sub(x)` has a right adjoint `∀_f`.
In one direction `∀_f` is `(−) / f_!` under `Sub(x) ≃ D(x, 1)`. In the other, for `p : a ⇸ b`
with tabulator legs `l : ⊤p ⟶ a`, `r : ⊤p ⟶ b` and `q ∈ Sub(a × c)`,

```text
q / p = ∀_{r × 𝟙} ((l × 𝟙)^* q)        in Sub(b × c).
```

Prove that `D₀` is a logos, a regular category whose subobject posets have finite unions and
whose pullback functors on subobjects have right adjoints, if and only if `D` has division and
each `D(a, b)` has finite joins.

**Checks.**

- For `D = RelDbl` and `f : X → Y`, `∀_f S = {y | ∀ x, f x = y → x ∈ S}`.
- In `Rel(E)` for `E` the category of types the displayed formula gives the formula of 4.1.

*Needs:* 4.1, 3.5, 2.3; Mathlib `Subobject.pullback`, `Subobject.existsPullbackAdj`.
*Reference:* [La22, Theorem 11.2]; [FS, §I, 7 and §II, 2.32].

### 4.3 Powers

A double category of relations `D` has *powers* (`HasPowers D`) when for every object `a`
there are an object `P a` and a loose arrow `∈_a : P a ⇸ a` such that for every `R : x ⇸ a`
there is a unique tight arrow `χ_R : x ⟶ P a` with `R ≅ (χ_R, 𝟙)^* (∈_a) = (χ_R)_! ⊙ ∈_a`.
The definition uses only companions, loose composition and the order, and `HasPowers` is
stated for every equipment. Prove:

- `a ↦ P a` with `R ↦ χ_{∈_a ⊙ R} : P a ⟶ P b` for `R : a ⇸ b` is a functor from the category
  of objects and loose arrows modulo isomorphism to `D₀`, right adjoint to the functor
  `f ↦ f_!` from `D₀` to that category: the bijection is `D₀(x, P a) ≅ D(x, a)/≅`,
  `χ ↦ χ_! ⊙ ∈_a`, natural in `x`. Composed with `f ↦ f_!` it gives the covariant functor
  `f ↦ χ_{∈_a ⊙ f_!}` on `D₀`, and its value on conjoints gives the contravariant functor
  `f ↦ χ_{∈_b ⊙ f^*} : P b ⟶ P a`;
- a double category of relations with powers and a subobject comprehension scheme has
  division;
- for `D` a double category of relations with a subobject comprehension scheme, `D` has powers
  if and only if `D₀` has power objects (`HasPowerObjects D₀`): for each `a` an object `P a`
  and a subobject `∈_a` of `P a × a` such that every subobject of `x × a` is the pullback of
  `∈_a` along `χ × 𝟙` for a unique `χ : x ⟶ P a`. A category with finite limits and
  power objects is an elementary topos; conclude that such `D` are, up to equivalence, the
  double categories `Rel(E)` for `E` an elementary topos, and construct from the power object
  of `1` a subobject classifier, an instance of Mathlib's `HasSubobjectClassifier`.

The derivation of exponentials from power objects belongs to topos theory and is not required
here.

**Checks.**

- In `RelDbl`, `P X = Set X`, `∈_X` is `fun S x => x ∈ S`, and `χ_R x = {a | R x a}`; the
  right adjoint sends `R : X ⇸ Y` to `fun S => {y | ∃ x ∈ S, R x y}`.
- Under a subobject comprehension scheme, with `a = 1`, `P 1` classifies subobjects:
  `D(x, 1) ≃ Sub(x)` and `χ` is the classifying arrow; in `RelDbl`, `P 1 ≅ Prop`.

*Needs:* 4.1, 4.2, 3.5; Mathlib `HasSubobjectClassifier`, `Subobject.presheaf`.
*Reference:* [La22, Definition 11.4, Theorem 11.5].

### Examples

- `RelDbl` has division and powers.
- The setoid example of Layer 0 has powers, with `P a` the set of saturated subsets of `a` under
  equality, and is not unit-pure.
- `Rel(E)` for `E` the category of finite types has division and powers; for `E` the category
  of abelian groups it has neither, since the subobject lattices are not distributive.

### Dependencies

Layers 0–3; Mathlib `Subobject`, `HasSubobjectClassifier`.

## Layer 5: double ologs and instances

### 5.1 Double ologs

A *double olog* is a small double category of relations: its objects are the types of a
schema, its tight arrows the functional attributes, its loose arrows the relations and its
cells the constraints. A double olog *with tabulators* is one that has tabulators. An
*instance* of a double olog `D` is a strict double functor `I : D ⥤ RelDbl.{u}` that is
cartesian (0.3) and, when `D` is a double olog with tabulators, preserves tabulators: the
canonical map `I(⊤m) ⟶ ⊤(I m)` is a bijection. Define the category `Inst(D)` of instances and
tight transformations (Equipments 1.2), the pullback functor `Inst(D') ⥤ Inst(D)` along a
cartesian double functor `D ⥤ D'`, and prove that an instance preserves companions, conjoints,
restriction, extension, local products and reverse (0.3).

**API.** The component of a morphism of instances at each type; morphisms of instances are
determined by their components and commute with every attribute and preserve every relation;
the identity instance of `RelDbl`; evaluation of an instance at a cell is an implication
between relations on sets.

**Checks.**

- For the terminal double category there is, up to isomorphism, one instance.
- An instance sends a tight arrow `c : 1 ⟶ a` to an element of `I a`, since `I 1` is a
  one-element type.

*Needs:* 0.3; Equipments 1.1, 1.2, 4.1; CartesianDoubleCategories 0.2, 2.1. *Reference:*
[LP, §1, §2, Appendix A.1].

### 5.2 Queries

Prove the following formulas, each for an arbitrary double category of relations `D` and then
for the value of an instance `I` in `RelDbl`.

- *Truth values.* For `R : a ⇸ b` and constants `c : 1 ⟶ a`, `d : 1 ⟶ b`, the restriction
  `(c, d)^* R : 1 ⇸ 1` has instance the proposition `I R (I c) (I d)`.
- *Conjunction.* For `R, S : a ⇸ b`, `R ∧ S` is the restriction of `R × S : a × a ⇸ b × b`
  along `(Δ_a, Δ_b)`, with instance `fun x y => I R x y ∧ I S x y`.
- *Filter.* For `R : a ⇸ b` and a tight arrow `i : a' ⟶ a`, the restriction `(i, 𝟙)^* R` has
  instance `fun x y => I R (I i x) y`; for a constant `d : 1 ⟶ b`, `(𝟙, d)^* R : a ⇸ 1` has
  instance `fun x _ => I R x (I d)`.
- *Select.* For `R : a × b ⇸ c`, the extension `∐_{π₁, 𝟙} R : a ⇸ c` has instance
  `fun x z => ∃ y, I R (x, y) z`.
- *Inner join.* For `R : a × b ⇸ c` and `S : b ⇸ d`, the join `R ⋈ S : a × b ⇸ c × d` is the
  restriction of `R × S : (a × b) × b ⇸ c × d` along `(⟨𝟙, π₂⟩, 𝟙)`, with instance
  `fun (x, y) (z, w) => I R (x, y) z ∧ I S y w`.
- *Type creation.* In a double olog with tabulators, `⊤R` for `R : a ⇸ b` has instance
  `{p : I a × I b // I R p.1 p.2}`, with the legs as the two attributes.

**Checks.**

- For `R : a × b ⇸ c` and `p : a ⇸ c`,
  `∐_{π₁, 𝟙} (R ∧ (π₁, 𝟙)^* p) ≅ (∐_{π₁, 𝟙} R) ∧ p`: conjoining a condition on the retained
  columns commutes with select. This is Frobenius reciprocity (1.4) for `(π₁, 𝟙)`.
- `R ⋈ S` with `d = 1` and `S = ⊤_{b,1}` is isomorphic to `R ⊙ (ρ⁻¹)_!`.

*Needs:* 5.1; 1.4; Equipments 3.4; CartesianDoubleCategories 1.2, 2.1. *Reference:*
[LP, §2.2, §3, Appendix A.2].

### 5.3 Partial maps

A loose arrow `p : a ⇸ b` of a double category of relations is a *partial map* when
`p° ⊙ p ≤ U_b` in `D(b, b)`. Prove:

- if `D` is unit-pure and `p` has a tabulator with legs `l : ⊤p ⟶ a`, `r : ⊤p ⟶ b`, and `p` is
  a partial map, then `l` is a monomorphism. The proof: for `u, v : t ⟶ ⊤p` with
  `u ≫ l = v ≫ l`, the cells with frames `(u ≫ r, u ≫ l)` into `p°` and `(v ≫ l, v ≫ r)` into
  `p` compose to a cell `U_t ⇒ p° ⊙ p ≤ U_b` with frames `(u ≫ r, v ≫ r)`, so `u ≫ r = v ≫ r` by
  unit-purity and `u = v` by 2.1. The proof in the source forms a pullback of `l` along itself
  without establishing that it exists; the argument here does not use it;
- conversely, if `D` is unit-pure with strong tabulators and `l` is a monomorphism, then `p`
  is a partial map: `l` is an inclusion by 2.2, and
  `p° ⊙ p ≅ r^* ⊙ l_! ⊙ l^* ⊙ r_! ≅ r^* ⊙ r_! ≤ U_b`. [LP, Theorem A.1] is the first item
  only; this converse is this roadmap's own statement.

Define total loose arrows by `U_a ≤ p ⊙ p°`; partial maps and total loose arrows are the
single-valued and total 1-cells of BicategoriesOfRelations 3.1, by which `p` is a map if and
only if it is total and a partial map. Prove that when `p` has a strong tabulator, `p` is total if and only if
`l` is a cover; the forward direction uses `p ⊙ !_! ≅ l^* ⊙ !_!` and the first modular law of
1.3 for `l`.

**Checks.**

- In `RelDbl`, `p` is a partial map if and only if `∀ x y y', p x y → p x y' → y = y'`, and
  then the first projection of `{q : X × Y // p q.1 q.2}` is injective.
- In an instance, a partial map of the olog is sent to a single-valued relation.

*Needs:* 1.2, 1.3, 1.5, 1.6, 2.1, 2.2; BicategoriesOfRelations 3.1. *Reference:*
[LP, §2.2, Theorem A.1].

### Examples

- A double olog with types `Person`, `City`, an attribute `home : Person ⟶ City` and a
  relation `visited : Person ⇸ City`, with the constraint cell `home_! ≤ visited`; an instance
  is a pair of sets, a function and a relation containing its graph.
- For a regular category `E` that is small, `Rel(E)` is a double olog with tabulators and
  every regular functor `E ⥤ Type u` induces an instance.

### Dependencies

Layers 0–2; Equipments Layers 1 and 4; CartesianDoubleCategories Layers 1 and 2.

## Downstream consumers

- [DoubleCategoricalQuantification](../DoubleCategoricalQuantification/README.md) uses the
  definition (0.1), the modular laws (1.3) and Frobenius reciprocity (1.4) for its regular
  fibration of loose arrows; the reverse (1.2); tabulators, the conversion between
  monomorphisms and loose arrows and unit-purity (1.5, 2.1–2.4); division (4.1, 4.2) as the
  model for right adjoints to restriction; and double ologs, instances and queries (Layer 5)
  as the structures to which it adds universal quantification.
- [BicategoriesOfRelations](../BicategoriesOfRelations/README.md) is a supplier and not a
  consumer; 1.1 and 3.2 provide its examples from double categories.

## Scope and ownership

The implementation belongs in `TauCeti/CategoryTheory/DoubleCategory/Relations/`, with `Rel(E)`
under `DoubleCategory/Examples/RegularRel/` and double ologs under `DoubleCategory/Olog/`.
Names in `Suggested.lean` illustrate interfaces and are not mandated spellings. That file
restates the classes of Equipments and CartesianDoubleCategories that its statements need,
because it cannot import them; those copies are not targets of this roadmap.

This roadmap owns: discreteness of objects in a flat cartesian equipment and the definition of
a double category of relations; the reverse and the equivalence with the loose opposite; the
modular laws and Frobenius reciprocity in double-categorical form; the subobject comprehension
scheme; the double category `Rel(E)` of a regular category and its characterization; division
and powers; double ologs, instances and the query formulas.

It does not own: pseudo double categories, companions, restriction and extension (Equipments);
cartesian equipments, local products, tabulators and their general properties, unit-purity,
the comparison of inclusions with monomorphisms, the Beck–Chevalley conditions in general and
comonoid homomorphisms (CartesianDoubleCategories); the definition and internal calculus of bicategories of
relations and the theorem that the maps of a functionally complete bicategory of relations
form a regular category (BicategoriesOfRelations); right adjoints to restriction, the regular
and first-order fibrations of loose arrows and every result of [La26] other than Lemma 10.1,
Proposition 10.2 and Proposition 10.4 (DoubleCategoricalQuantification).

Outside this roadmap, and not used by any target here: double categories of relations relative
to a general factorisation system, including [HN, Theorem 3.3.20]; Cauchy completeness and
Cauchisation of equipments, including the conditions of [HN, Theorem 4.2.9] that mention them;
regular equipments in the sense of Schultz [La22, Definition 10.4, Proposition 10.6]; the
characterization of double categories of spans [Al, Theorem 5.3.2], whose statement requires
the correction recorded in [HN, Remark 4.3.21]; non-flat discrete cartesian equipments; and the
derivation of the full structure of an elementary topos from power objects.

## Exact supplier contracts

### From Mathlib

- `Mathlib/CategoryTheory/RegularCategory/Basic.lean` supplies `CategoryTheory.Regular`,
  `Regular.strongEpiMonoFactorisation`, `Regular.hasStrongEpiMonoFactorisations`,
  `Regular.regularEpiOfExtremalEpi`, `Regular.frobeniusMorphism` and
  `Regular.exists_inf_pullback_eq_exists_inf`. It has no instance for `Type u`;
  BicategoriesOfRelations 4.4 supplies one.
- `Mathlib/CategoryTheory/Subobject/Basic.lean` supplies `Subobject`, `Subobject.mk`,
  `Subobject.arrow`, `Subobject.pullback`, `Subobject.map`, `Subobject.exists`,
  `Subobject.existsPullbackAdj` and `Subobject.exists_iso_map`;
  `Subobject/Lattice.lean` supplies the order structure, `⊤`, `⊥`, `⊓`, `⊔` and
  `Subobject.pullback_top`; `Subobject/MonoOver.lean` supplies `MonoOver`,
  `MonoOver.pullback`, `MonoOver.map`, `MonoOver.exists` and `MonoOver.existsPullbackAdj`;
  `Subobject/Types.lean` supplies `Types.subobjectEquivSet`.
- `Mathlib/CategoryTheory/Subobject/Classifier/Defs.lean` supplies `Subobject.Classifier`,
  `HasSubobjectClassifier` and `SubobjectRepresentableBy`, used in 4.3. Mathlib has no power
  objects and no definition of elementary topos at the pin; 4.3 defines power objects
  (`HasPowerObjects`).
- `Mathlib/Logic/Relation.lean` supplies `Relation.Comp`, used for `RelDbl`;
  `Mathlib/CategoryTheory/Category/RelCat.lean` supplies `RelCat`.
- `Mathlib/CategoryTheory/Limits/Shapes/BinaryProducts.lean` supplies `prod.lift`, `prod.map`,
  `diag`, `prod.associator` and `prod.braiding`.

Mathlib has no double categories and no bicategories of relations.

### From Tau Ceti

No declaration of Tau Ceti is used. Tau Ceti has no pseudo double categories and no
biequivalences; 3.5 states its last theorem without them.

### From Equipments

- Layer 0 supplies pseudo double categories, flatness and the hom-preorders (0.3), the loose
  opposite `Dˡᵒᵖ` and products (0.4).
- Layer 1 supplies lax, oplax and pseudo double functors, tight transformations, adjunctions
  between an oplax and a lax double functor and equivalences (1.1–1.4), and the action on loose
  bicategories (1.5).
- Layer 2 supplies companions, conjoints, their functoriality, `f_! ⊣ f^*`, sliding and
  preservation (2.1–2.5).
- Layer 3 supplies equipments, kernels, inclusions and covers (3.3), `∐_{f,g} ⊣ (f, g)^*` and
  the Beck–Chevalley comparison (3.4), functors between equipments (3.5) and the tight
  2-category (3.6).
- Layer 4 supplies `RelDbl` (4.1) and `SpanDbl` (4.2).

### From CartesianDoubleCategories

- Layer 0 supplies cartesian double categories with the isomorphism `U_a × U_b ≅ U_{a × b}`
  (0.1) and cartesian double functors (0.2).
- Layer 1 supplies cartesian equipments (its opening definition), products of cartesian cells
  (1.1), local products and local terminals (1.2) and the Frobenius comparison cell (1.4).
- Layer 2 supplies tabulators, joint monicity of their legs in a flat double category and the
  tabulators of local products and of restrictions (2.1), strong tabulators (2.2), unit-purity
  (2.3) and the comparison of inclusions with monomorphisms (2.4); consumed in 2.1 and 2.2,
  which cite these statements and do not prove them again.
- Layer 3 supplies the internal Beck–Chevalley condition (3.1) and its derivation from strong
  tabulators together with the construction of pullbacks (3.2).
- Layer 4 supplies the passage from invertible cells and tight natural isomorphisms to
  isomorphisms of loose arrows (4.1, 4.2), consumed in 1.1, and comonoid homomorphisms with the
  theorem that every companion is one (4.3), consumed in 1.6.

### From BicategoriesOfRelations

- 0.1 supplies locally thin bicategories and their hom-preorders, 0.3 the category `Map(B)`
  and 0.4 pseudofunctors and biequivalences between locally thin bicategories; consumed in
  1.1, 1.6 and a Check of 3.5.
- 1.1 supplies the definition of a cartesian structure, 1.2 local meets and the recovery of
  the tensor from them, 1.3 the statement that maps are comonoid homomorphisms; consumed in
  1.1 and 1.6.
- 2.1 supplies discrete objects and the two forms of the Frobenius law, 2.2 bicategories of
  relations; consumed in 1.1.
- 2.3 supplies compact closure with `η` and `ε`, 2.4 the involution and 2.5 the transpose;
  consumed in 1.2 and 4.1.
- 3.1 supplies `f° ≅ f^*` for a map `f`, `(r ∧ s)° ≅ r° ∧ s°`, total and single-valued
  1-cells and the characterization of maps as comonoid homomorphisms; consumed in 1.2, 1.6
  and 5.3.
- 3.2 supplies the two sliding inequalities and the modular laws; consumed in 1.3.
- 4.1 supplies relations in a regular category, their composition with its associativity and
  unitality, and the Beck–Chevalley equality for `Subobject.exists`; 4.2 graphs and the
  classification of maps; 4.3 the cartesian structure on `Rel(E)`; 4.4 the instance
  `Regular (Type u)`; consumed in 3.1 and 3.2.
- 5.1 supplies tabulations and functional completeness in the sense of Carboni and Walters;
  consumed in 2.1.

## References

- [La22] M. Lambert, *Double categories of relations*, Theory and Applications of Categories 38
  (2022), no. 33, 1249–1283. [arXiv:2107.07621v2](https://arxiv.org/abs/2107.07621v2). Loose
  composition is written `⊗` there.
- [HN] K. Hoshino and H. Nasu, *Double categories of relations relative to factorisation
  systems*, Applied Categorical Structures 33 (2025), no. 2.
  [arXiv:2310.19428v3](https://arxiv.org/abs/2310.19428v3). Item numbers are those of the arXiv
  version.
- [LP] M. Lambert and E. Patterson, *Representing knowledge and querying data using
  double-functorial semantics*, Electronic Proceedings in Theoretical Computer Science 429
  (2025), 174–189. [arXiv:2403.19884](https://arxiv.org/abs/2403.19884).
- [La26] M. Lambert, *Quantification in double-categorical database schemas*,
  [arXiv:2608.00913v2](https://arxiv.org/abs/2608.00913v2).
- [CW] A. Carboni and R. F. C. Walters, *Cartesian bicategories I*, Journal of Pure and Applied
  Algebra 49 (1987), no. 1–2, 11–32. Item numbers are those cited by [La22] and [La26];
  other locators are by section.
- [Al] E. Aleiferi, *Cartesian double categories with an emphasis on characterizing spans*,
  PhD thesis, Dalhousie University, 2018.
  [arXiv:1809.06940v1](https://arxiv.org/abs/1809.06940v1).
- [GP99] M. Grandis and R. Paré, *Limits in double categories*, Cahiers de Topologie et
  Géométrie Différentielle Catégoriques 40 (1999), no. 3, 162–220.
- [FS] P. J. Freyd and A. Scedrov, *Categories, Allegories*, North-Holland Mathematical
  Library 39, North-Holland, 1990. The locators are those given in [La22, §11].
