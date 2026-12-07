# Roadmap: homotopy theory of enriched categories and enriched diagrams

**Summary.** This roadmap builds the Dwyer–Kan model structure on the category of small categories
enriched in a monoidal model category `V`, describes its fibrant objects and fibrations, and builds the
model structures on categories of enriched diagrams.

It builds on Part MonoidalModelCategories and on the roadmap EnrichedCategories.

- **Fixed object sets (Layer 1).** `V`-categories with a given set of objects as monoids, with their model
  structure.
- **Dwyer–Kan equivalences (Layer 2).** Homotopically fully faithful and essentially surjective functors.
- **The Dwyer–Kan model structure (Layer 3).** Existence, generators, left properness, change of base.
- **Fibrant objects and fibrations (Layer 4).** Local fibrations, intervals, the invertibility hypothesis.
- **Enriched diagrams (Layer 5).** Projective and injective structures on `V`-functor categories and their
  invariance.

**Headline theorems.**
- For a combinatorial closed symmetric monoidal model category `V` satisfying the monoid axiom, the category
  of small `V`-categories has a combinatorial model structure whose weak equivalences are the Dwyer–Kan
  equivalences and whose trivial fibrations are the functors surjective on objects and locally trivial
  fibrations (§3.2).
- Under additional hypotheses on `V`, its fibrant objects are the locally fibrant `V`-categories and its
  fibrations are the local fibrations with the isomorphism lifting property (§4.2, §4.3).
- Simplicial sets satisfy those hypotheses: the model structure on simplicial categories (§4.4).
- For a `V`-model category `M` and a small `V`-category `C` with cofibrant hom objects, the projective model
  structure on `V`-functors `C ⥤ M` exists, and a Dwyer–Kan equivalence of such `C` induces a Quillen
  equivalence (§5.1, §5.3).

## How to read the build

Layer 1 treats `V`-categories on a fixed set of objects, which are monoids in a monoidal model category of
graphs, and reduces questions about `Cat(V)` to its fibers through the bifibration over sets. Layer 2
defines the weak equivalences. Layer 3 proves existence by the recognition theorem for cofibrantly
generated model structures; the one hard hypothesis is that pushouts of generating trivial cofibrations
are Dwyer–Kan equivalences, which is where the description of pushouts along free functors and the monoid
axiom enter. Layer 4 identifies fibrant objects and fibrations under two different sets of additional
hypotheses, and checks the second for simplicial sets. Layer 5 is independent of Layers 3 and 4 except for
its invariance statement.

## Conventions

Locators such as (Muro, Thm 1.1) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§3.2.1` here and `Part
EnrichedHomotopyTheory §3.2.1` elsewhere, is one target.

- **The base.** `V` is a closed symmetric monoidal model category in the sense of Part
  MonoidalModelCategories §2.1.1, combinatorial, satisfying the monoid axiom, unless a statement says
  otherwise. `Cat(V)` is the category of small `V`-categories and `V`-functors (Tau Ceti
  `EnrichedCat.category`), `Cat_S(V)` its fiber over a set `S` of objects.
  Check: simplicial sets with the Kan–Quillen structure; sets with the trivial structure, for which `Cat(V)`
  is the category of small categories.
- **Components.** `π₀ : V ⥤ Set` is the functor of maps from the unit in the homotopy category of `V`. It is
  lax symmetric monoidal through the derived tensor product, so a `V`-category `C` has a category `π₀ C`
  with the same objects. (Muro, §1.)
  Check: for simplicial sets `π₀` is the set of components and `π₀ C` is Tau Ceti's
  `TauCeti.SimplicialHomotopyCategory`; for cochain complexes it is the zeroth cohomology and `π₀ C` is the
  homotopy category of a differential graded category.
- **Local properties.** A `V`-functor is a *local fibration*, *local weak equivalence*, and so on, when it
  has the property on each hom object; a `V`-category is *locally fibrant* or *locally cofibrant* when its
  hom objects are. (Muro, Def. 4.3.)
- **Dwyer–Kan equivalence.** A local weak equivalence `f` such that `π₀ f` is essentially surjective. (Muro,
  §1.)
  Check: for sets with the trivial structure these are the equivalences of categories; the inclusion of one
  object into the simplicial category with two objects, all hom objects `Δ[0]`, is one, and the inclusion
  into the discrete category on two objects is not.
- **Diagrams.** For a small `V`-category `C` and a `V`-model category `M`, `[C, M]` is the `V`-category of
  `V`-functors of EnrichedCategories §3.2.1, with underlying category the `V`-functors and `V`-natural
  transformations; weak equivalences and the two kinds of levelwise classes are defined objectwise.

## Layer 1: Categories with a fixed set of objects

### 1.1 Graphs and monoids

**1.1.1.** Prove: for a set `S`, the category of `V`-graphs on `S` with matrix multiplication is a
combinatorial monoidal model category for the componentwise structure, satisfying the monoid axiom when `V`
does; it is not symmetric. (Muro, §3; EnrichedCategories §7.1.2.)

*Needs:* Part MonoidalModelCategories §2.1.1, §4.1.1.

**1.1.2.** Prove: `Cat_S(V)` has a combinatorial model structure with weak equivalences and fibrations the
local ones, right-induced from graphs; its generating cofibrations and trivial cofibrations are the free
`V`-functors on those of `V` placed at pairs of objects. (Muro, §3, Prop. 4.4; Schwede–Shipley, Thm 4.1 for
one object; Dwyer–Kan, §7 for simplicial sets.)

*Proof route.* The argument of Part MonoidalModelCategories §4.3.1 in the non-symmetric monoidal category of
graphs, with the monoid axiom of `V` applied componentwise.

*Needs:* §1.1.1; Part MonoidalModelCategories §4.1.2, §4.3.1; Part ModelCategories §5.1.3.

**1.1.3.** Prove: for a map of sets `u : S ⟶ S'`, restriction `Cat_{S'}(V) ⥤ Cat_S(V)` is right Quillen, and its
left adjoint is given by the cocartesian lifts of the bifibration. A cofibrant object of `Cat_S(V)` has hom
objects that tensor cofibrations to cofibrations, and cofibrant hom objects when the unit of `V` is
cofibrant. (Muro, §2, §6, §7.)

*Needs:* §1.1.2; EnrichedCategories §7.1.2.

**Checks.**

- For `S` a point, §1.1.2 is the model structure on monoids of Part MonoidalModelCategories §4.3.1.
- For sets with the trivial structure every `V`-category is cofibrant and fibrant in its fiber and the weak
  equivalences of `Cat_S(V)` are the isomorphisms.

### Dependencies

Part MonoidalModelCategories; EnrichedCategories.

## Layer 2: Dwyer–Kan equivalences

### 2.1 Components

**2.1.1.** Construct the lax symmetric monoidal structure on `π₀ : V ⥤ Set` and the functor `C ↦ π₀ C` from
`Cat(V)` to small categories. Prove: it preserves products, commutes with λ-filtered colimits for every
large enough regular cardinal λ, and sends local weak equivalences that are bijective on objects to
isomorphisms. (Muro, §1, proof of Prop. 4.11.)

*Needs:* Part MonoidalModelCategories §2.3.1; EnrichedCategories §1.2.2.

**2.1.2.** Define *equivalences* in a `V`-category: maps `𝟙 ⟶ C(x, y)` in `V` whose class is an isomorphism of
`π₀ C`. Prove: for locally fibrant `C` and cofibrant unit every isomorphism of `π₀ C` is represented by one.
(HTT, Def. A.3.2.9.)

*Needs:* §2.1.1.

### 2.2 The class

**2.2.1.** Define Dwyer–Kan equivalences as in the Conventions. Prove: two out of three, stability under
retracts, and that `π₀` of a Dwyer–Kan equivalence is an equivalence of categories; a local trivial
fibration surjective on objects is one. (Muro, §1, Cor. 4.8; HTT, Def. A.3.2.1.)

*Needs:* §2.1.1.

**2.2.2.** Prove: for `V` simplicial sets, a simplicial functor is a Dwyer–Kan equivalence exactly when it
satisfies Tau Ceti's `EnrichedFunctor.IsDwyerKanEquivalence` with weak homotopy equivalences on mapping
spaces in the sense of Part KanQuillen.

*Needs:* §2.2.1; Part KanQuillen §1.3.2.

**2.2.3.** Prove: Dwyer–Kan equivalences are stable under filtered colimits when weak equivalences of `V`
are, and form an accessible, accessibly embedded subcategory of the arrow category of `Cat(V)`. (HTT,
Rem. A.3.2.3.)

*Needs:* §2.1.1; Part ModelCategories §4.1.3; Part AccessibleLimits §6.2.1.

### Dependencies

Layer 1.

## Layer 3: The Dwyer–Kan model structure

### 3.1 Generators

**3.1.1.** Define the set `I′`: the free `V`-functors `[1]_K ⟶ [1]_L` on generating cofibrations `K ⟶ L` of
`V`, together with `∅ ⟶ [0]_V`. Prove: `I′.rlp` is the class of local trivial fibrations surjective on
objects; a map of `I′.rlp.llp` factors as a cocartesian lift of an injection of object sets followed by a
cofibration of a fiber. (Muro, (4.7), Props 4.4, 4.6, Cors 4.8, 4.9; HTT, proof of Prop. A.3.2.4.)

*Needs:* §1.1.2; EnrichedCategories §7.2.3.

**3.1.2.** Define a `V`-interval: a `V`-category on `{0, 1}` in which `0` and `1` are isomorphic in `π₀`; and a
generating set of intervals. Prove: a generating set of intervals exists. (Muro, Def. 4.10, Prop. 4.11.)

*Needs:* §2.1.1; EnrichedCategories §7.2.2.

**3.1.3.** Define the set `J′`: the free `V`-functors on generating trivial cofibrations of `V`, together with,
for each interval `G` of a generating set, a functor `θ_G` from a cofibrant replacement of the endomorphism
monoid of `0` to a cofibrant replacement of `G` over it. Prove: each `θ_G` is a Dwyer–Kan equivalence and in
`I′.rlp.llp`, and `I′.rlp` is the class of maps of `J′.rlp` that are Dwyer–Kan equivalences. (Muro, (4.13),
Props 4.14, 4.16, Cor. 4.15.)

*Needs:* §3.1.1, §3.1.2, §1.1.3.

### 3.2 Existence

**3.2.1.** Prove: pushouts of the maps `θ_G` are Dwyer–Kan equivalences, and transfinite composites of
pushouts of maps of `J′` are Dwyer–Kan equivalences in `I′.rlp.llp`. (Muro, §5, §8, §9, Props 10.1, 10.2.)

*Proof route.* Muro's: the description of pushouts along free functors gives each hom object of the pushout
as a sequential colimit of pushouts of maps obtained from trivial cofibrations of `V` by tensoring with
hom objects; the monoid axiom makes them weak equivalences; essential surjectivity is preserved by §2.1.1.

*Needs:* §3.1.3; EnrichedCategories §7.2.3; Part MonoidalModelCategories §4.1.2.

**3.2.2.** Prove: `Cat(V)` has a combinatorial model structure with weak equivalences the Dwyer–Kan
equivalences and generating sets `I′`, `J′`; its trivial fibrations are the local trivial fibrations
surjective on objects, and its fibrations are local fibrations. (Muro, Thm 1.1; HTT, Prop. A.3.2.4 when
every object of `V` is cofibrant and weak equivalences are stable under filtered colimits.)

*Needs:* §3.1.1–§3.2.1; Part ModelCategories §4.1.4; EnrichedCategories §7.2.2.

**3.2.3.** Prove: a cofibration of `Cat(V)` between `V`-categories with cofibrant hom objects induces
cofibrations on hom objects when the unit of `V` is cofibrant; a cofibrant `V`-category is a retract of a
cell complex of maps of `I′`. (HTT, Rem. A.3.2.5; Muro, §6, §7.)

*Needs:* §3.2.2, §1.1.3.

### 3.3 Properness and change of base

**3.3.1.** Prove: if the unit of `V` is cofibrant, the pushout of a Dwyer–Kan equivalence between locally
cofibrant `V`-categories along a cofibration is a Dwyer–Kan equivalence; hence `Cat(V)` is left proper when
every object of `V` is cofibrant. (Muro, Thm 1.2, Cor. 1.3, Thm 12.1.)

*Needs:* §3.2.2, §3.2.3; Part ModelCategories §3.3.1.

**3.3.2.** Prove: a monoidal Quillen adjunction `V ⇄ W` between bases with cofibrant units induces a Quillen
adjunction `Cat(V) ⇄ Cat(W)`, whose left adjoint applies the left adjoint to hom objects and whose right
adjoint is change of base, and which is a Quillen equivalence when `V ⇄ W` is. (HTT, Rem. A.3.2.6; Muro,
Thm 1.4 and Prop. 1.5 treat weak monoidal Quillen adjunctions under further axioms.)

*Needs:* §3.2.2; Part MonoidalModelCategories §2.1.3; EnrichedCategories §1.2.2.

**Checks.**

- For sets with the trivial structure §3.2.2 is the canonical model structure on small categories of Part
  ModelCategories §4.3.2:
  cofibrations the functors injective on objects, fibrations the isofibrations; the only interval needed is
  the category with two objects and one isomorphism between them, and `θ` is the inclusion of an object in
  it.
- The map `∅ ⟶ [0]_V` is needed in `I′`: without it `I′.rlp` would contain the functor from the empty
  category to `[0]_V`.

### Dependencies

Layers 1, 2; Part ModelCategories; EnrichedCategories.

## Layer 4: Fibrant objects and fibrations

### 4.1 Local fibrations and isomorphism lifting

**4.1.1.** Define: a `V`-functor `f : C ⟶ D` has the *isomorphism lifting property* when `π₀ f` is an
isofibration of categories: every isomorphism of `π₀ D` out of the image of an object lifts to an
isomorphism of `π₀ C` out of that object. (HTT, Defs A.3.2.7, A.3.2.9.)

**4.1.2.** Prove: every fibration of §3.2.2 is a local fibration; if the unit is cofibrant, a fibration with
locally fibrant target has the isomorphism lifting property, and every fibrant `V`-category is locally
fibrant. (HTT, Thm A.3.2.24, "only if"; Muro, §1.)

*Needs:* §3.2.2, §2.1.2, §4.1.1.

### 4.2 The canonical structure through intervals

**4.2.1.** Prove: suppose in addition that the unit of `V` is cofibrant, `V` is right proper, weak
equivalences of `V` are stable under filtered colimits, and there is a
set of intervals that are cofibrant in their fiber, weakly equivalent there to the category with two
objects and all hom objects the unit, and generating among such. Then the fibrant objects of §3.2.2 are the
locally fibrant `V`-categories, the fibrations are the local fibrations with the right lifting property
against the inclusions `[0]_V ⟶ G` of an endpoint in those intervals, and the model structure is right
proper. (Berger–Moerdijk, Defs 1.1, 1.2, 1.11, Prop. 1.4, Thm 1.10, Props 2.20, 2.24.)

*Needs:* §3.2.2, §4.1.2, §1.1.3.

### 4.3 The invertibility hypothesis

**4.3.1.** Define `[1]^∼_V`: a cofibrant replacement, in the fiber over `{0, 1}` and under `[1]_𝟙`, of the
`V`-category with two objects and all hom objects the unit. `V` satisfies the *invertibility hypothesis*
when for every cofibration `[1]_𝟙 ⟶ C` selecting an equivalence of `C`, the pushout
`C ⟶ C ⊔_{[1]_𝟙} [1]^∼_V` is a Dwyer–Kan equivalence. Prove: the condition does not depend on the
replacement, and it suffices to test fibrant `C`. (HTT, Notation A.3.2.11, Def. A.3.2.12, Rems A.3.2.13,
A.3.2.14.)

*Needs:* §3.2.2, §2.1.2.

**4.3.2.** Prove: suppose every monomorphism of `V` is a cofibration, cofibrations of `V` are stable under
products, weak equivalences of `V` are stable under filtered colimits, the invertibility hypothesis holds
(`V` is *excellent*), and the monoidal structure is the Cartesian one. Then a `V`-category is fibrant
exactly when it is locally fibrant, and a `V`-functor into a fibrant `V`-category is a fibration exactly
when it is a local fibration with the isomorphism lifting property. (HTT, Def. A.3.2.16, Thm A.3.2.24, Lemma
A.3.2.26.)

*Needs:* §4.1.2, §4.3.1, §3.3.1.

**4.3.3.** Prove: a monoidal left Quillen functor between bases as in §4.3.2 without the invertibility
hypothesis transfers the invertibility hypothesis from its source to its target. (HTT, Lemma A.3.2.20.)

*Needs:* §3.3.2, §4.3.1.

### 4.4 Simplicial categories

**4.4.1.** Prove: for a simplicial category `C` that is a retract of a cell complex, and a morphism `f` among
its free generators in simplicial degree 0, the pushout of §4.3.1 is isomorphic to the simplicial category
obtained by inverting `f` in each simplicial degree. (Dwyer–Kan, §§4–5; HTT, Rem. A.3.2.14.)

*Needs:* §3.2.3; EnrichedCategories §7.2.3.

**4.4.2.** Prove: for a simplicial category `C` that is free in each simplicial degree with degeneracies
preserving generators, and `f` a degree 0 generator that is an equivalence, `C ⟶ C[f⁻¹]` is a Dwyer–Kan
equivalence. (Dwyer–Kan, §6.)

*Proof route.* Dwyer–Kan's: the nerves of the hom categories in each degree form bisimplicial sets, and the
comparison is a levelwise weak homotopy equivalence; conclude by the diagonal theorem.

*Needs:* §4.4.1; Part KanQuillen §1.4.3.

**4.4.3.** Prove: simplicial sets satisfy the hypotheses of §4.3.2. Hence the model structure on simplicial
categories: weak equivalences the Dwyer–Kan equivalences, fibrant objects the simplicial categories with
Kan complexes as mapping spaces, and fibrations between fibrant objects the local Kan fibrations with the
isomorphism lifting property. (HTT, Ex. A.3.2.18; Bergner, Thm 1.1.)

*Needs:* §4.3.2, §4.4.2; Part MonoidalModelCategories §5.1.1.

### 4.5 Homotopy limits of enriched categories

**4.5.1.** Prove, for `V` as in §4.3.2: if a cone of `V`-functors `f_j : C ⟶ C_j` over a diagram `J ⥤ Cat(V)`
exhibits `C` as a homotopy limit, then for every pair of objects `x`, `y` of `C` the induced cone exhibits
`C(x, y)` as a homotopy limit of the hom objects `C_j(f_j x, f_j y)` in `V`. (HTT, Prop. A.3.2.27.)

*Needs:* §4.3.2; Part ModelCategories §3.1.1, §6.2.2.

**4.5.2.** Prove, for `V` as in §4.3.2: given `V`-functors `D ⟶ C ⟶ lim C_j` whose composite exhibits `D` as a
homotopy limit of the diagram, the second functor exhibits `C` as a homotopy limit exactly when it does so
on every hom object as in §4.5.1. (HTT, Cor. A.3.2.28.)

*Needs:* §4.5.1, §2.2.1.

**Checks.**

- For sets with the trivial structure §4.2.1 and §4.3.2 both say that every category is fibrant and that
  the fibrations are the isofibrations.
- Abelian groups with the trivial model structure and the tensor product are excellent (HTT, Ex. A.3.2.19)
  and not Cartesian; the construction of path categories in the proof of
  §4.3.2 uses the diagonal of an object of `V`.

### Dependencies

Layers 1–3; Parts ModelCategories, KanQuillen.

## Layer 5: Enriched diagram categories

### 5.1 The projective structure

**5.1.1.** Prove: for a cofibrantly generated `V`-model category `M` with small limits and colimits and a
small `V`-category `C` such that the maps `C(c, c') ⊙ j` for generating trivial cofibrations `j` admit the
small object argument and their cell complexes are weak equivalences, `[C, M]` has the projective model
structure, cofibrantly generated by the maps `C(c, −) ⊙ i`, and it is a `V`-model category. The hypothesis
holds when the hom objects of `C` are cofibrant and `M` is combinatorial. (Guillou–May, Def. 4.31,
Thm 4.32; HTT, Prop. A.3.3.2, Rems A.3.3.4, A.3.3.5.)

*Needs:* Part ModelCategories §5.1.3; Part MonoidalModelCategories §3.1.1; EnrichedCategories §3.2.1,
§4.2.3.

**5.1.2.** Prove: if tensoring with each hom object of `C` preserves cofibrations of `M`, projective
cofibrations are levelwise cofibrations. (Guillou–May, Thm 4.32, last assertion.)

*Needs:* §5.1.1.

### 5.2 The injective structure and functoriality

**5.2.1.** Prove: for an accessible `V`-model category `M` and a small `V`-category `C` such that tensoring with
each hom object of `C` preserves cofibrations and trivial cofibrations of `M`, `[C, M]` has the injective
model structure, with levelwise cofibrations and weak equivalences, and it is accessible. (HTT,
Prop. A.3.3.2 for combinatorial `M` and `V` with all objects cofibrant.)

*Proof route.* Left induction along evaluation at all objects, whose left adjoint is a coproduct of tensors
by hom objects; `[C, M]` is the category of algebras for an accessible monad.

*Needs:* Part ModelCategories §5.1.2; Part AccessibleLimits §5.2.2; EnrichedCategories §6.2.1.

**5.2.2.** Prove: for a `V`-functor `u : C ⟶ C'`, `u_! ⊣ u^*` is a Quillen adjunction for projective structures
and `u^* ⊣ u_*` for injective ones, and both are `V`-Quillen adjunctions; a `V`-Quillen adjunction `M ⇄ M'`
induces Quillen adjunctions on diagram categories. (HTT, Prop. A.3.3.7, Rem. A.3.3.6.)

*Needs:* §5.1.1, §5.2.1; EnrichedCategories §6.2.1; Part MonoidalModelCategories §3.3.1.

### 5.3 Invariance

**5.3.1.** Prove: for a Dwyer–Kan equivalence `u : C ⟶ C'` between small `V`-categories with cofibrant hom
objects, and a combinatorial `V`-model category `M`, `u_! ⊣ u^*` is a Quillen equivalence for the projective
structures. (HTT, Prop. A.3.3.8.)

*Proof route.* The derived unit is an isomorphism on the generators `C(c, −) ⊙ K` because `u` is a local
weak equivalence, hence on all cofibrant objects by cell induction; `u^*` detects weak equivalences up to
the isomorphisms of `π₀ C'` supplied by essential surjectivity.

*Needs:* §5.1.1, §5.2.2, §2.2.1; Part ModelCategories §2.2.1; Part MonoidalModelCategories §3.2.2.

**5.3.2.** Prove: for `C` the free `V`-category on an ordinary small category `J`, `[C, M]` with its projective
and injective structures is `J ⥤ M` with those of Part ModelCategories §6.1.2. (HTT, Rem. A.3.3.11.)

*Needs:* §5.1.1, §5.2.1; EnrichedCategories §3.2.1.

**Checks.**

- For `C` with one object and endomorphism monoid `A`, `[C, V]` is the category of `A`-modules and §5.1.1 is
  Part MonoidalModelCategories §4.2.1 in the case of `A` cofibrant.
- Without cofibrancy of hom objects §5.1.2 fails: for cochain complexes over `ℤ` and `A = ℤ/2` in degree 0,
  the free module of rank one is projectively cofibrant and its underlying complex is not cofibrant.

### Dependencies

Layers 1–3; Parts ModelCategories, MonoidalModelCategories; EnrichedCategories.

## Downstream consumers

Part BousfieldLocalization uses §5.1.1 and §5.2.2. DGAInfinity applies §3.2.2, §4.2.1 and Layer 5 to
differential graded categories.

## Scope and ownership

Already in the library, cited and not planned: Tau Ceti's category `EnrichedCat.category` of small
`V`-categories, its homotopy category of a simplicial category and
`EnrichedFunctor.IsDwyerKanEquivalence`, and its quasi-equivalences of differential graded categories.

Not in this roadmap: enriched category theory, including colimits of `V`-categories and the description of
pushouts along free functors (EnrichedCategories, Layer 7); the verification of the hypotheses on `V` for
chain complexes and spectra, and hence the model structures on differential graded and spectral categories,
which are instances of §3.2.1 owned by DGAInfinity.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory/Enriched/`: `EnrichedCategory`, `EnrichedFunctor`, `TransportEnrichment`.
  `CategoryTheory/Monoidal/Mon.lean`: `Mon`.
- `HomotopicalAlgebra.ModelCategory`; `IsLocallyPresentable`.
- `AlgebraicTopology/SimplicialCategory/Basic.lean`: `SimplicialCategory`.

### From Tau Ceti

- `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`: `EnrichedCat.category`.
- `TauCeti/AlgebraicTopology/SimplicialCategory/HomotopyCategory.lean`: `TauCeti.SimplicialHomotopyCategory`,
  `EnrichedFunctor.mapHomotopyCategory`. `SimplicialCategory/DwyerKan.lean`:
  `EnrichedFunctor.IsDwyerKanEquivalence`.
- `TauCeti/CategoryTheory/DG/QuasiEquivalence.lean`: `EnrichedFunctor.IsQuasiEquivalence`.

### From TauCetiRoadmap.EnrichedCategories

§1.2.2 (change of base), §3.2.1 (functor `V`-categories), §4.2.3, §6.2.1 (adjoints of restriction), §7.1.1,
§7.1.2 (graphs, fixed object sets, the bifibration over sets), §7.2.1–§7.2.3 (colimits, local
presentability, pushouts along free functors).

### From TauCetiRoadmap.ModelCategoryTheory

- Part ModelCategories §2.2.1 (Quillen equivalences), §3.1.1, §6.2.2 (homotopy limits), §3.3.1 (properness),
  §4.1.4 (recognition theorem), §5.1.2, §5.1.3 (induced structures).
- Part AccessibleLimits §5.2.2.
- Part MonoidalModelCategories §2.1.1–§2.1.3, §2.3.1 (monoidal model categories), §3.1.1–§3.3.2 (`V`-model
  categories), §4.1.1, §4.1.2 (monoid axiom), §4.3.1 (monoids), §5.1.1 (simplicial sets).
- Part KanQuillen §1.4.3 (diagonals), §2.3.2.

## References

- **Muro.** Fernando Muro, *Dwyer–Kan homotopy theory of enriched categories*, J. Topol. 8 (2015), 377–413,
  [arXiv:1201.1575](https://arxiv.org/abs/1201.1575). Statement numbers are those of arXiv version 4.
  Thms 1.1, 1.2, 1.4, Cor. 1.3, Prop. 1.5; §2, §3; Def. 4.3, Props 4.4, 4.6, (4.7), Cors 4.8, 4.9, Def. 4.10,
  Prop. 4.11, (4.13), Prop. 4.14, Cor. 4.15, Prop. 4.16; §5–§9; Props 10.1, 10.2; Thm 12.1.
- **Berger–Moerdijk.** Clemens Berger and Ieke Moerdijk, *On the homotopy theory of enriched categories*,
  Q. J. Math. 64 (2013), 805–846, [arXiv:1201.2134](https://arxiv.org/abs/1201.2134). Defs 1.1, 1.2, 1.11,
  Thms 1.9, 1.10, Props 2.20, 2.24.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). §A.3.2: Def. A.3.2.1,
  Rem. A.3.2.3, Prop. A.3.2.4, Rems A.3.2.5, A.3.2.6, Defs A.3.2.7, A.3.2.9, Notation A.3.2.11, Def. A.3.2.12,
  Rems A.3.2.13, A.3.2.14, Def. A.3.2.16, Exs A.3.2.18, A.3.2.19, Lemma A.3.2.20, Thm A.3.2.24, Lemma A.3.2.26,
  Prop. A.3.2.27, Cor. A.3.2.28; §A.3.3: Prop. A.3.3.2, Rems A.3.3.4–A.3.3.6, Props A.3.3.7, A.3.3.8,
  Rem. A.3.3.11.
- **Guillou–May.** Bertrand Guillou and J. P. May, *Enriched model categories and presheaf categories*,
  New York J. Math. 26 (2020), 37–91, [arXiv:1110.3567](https://arxiv.org/abs/1110.3567). Def. 4.31,
  Thm 4.32.
- **Bergner.** Julia E. Bergner, *A model category structure on the category of simplicial categories*,
  Trans. Amer. Math. Soc. 359 (2007), 2043–2058, [arXiv:math/0406507](https://arxiv.org/abs/math/0406507).
  Thm 1.1; cited by locator only.
- **Dwyer–Kan.** W. G. Dwyer and D. M. Kan, *Simplicial localizations of categories*, J. Pure Appl. Algebra
  17 (1980), 267–284. §§4–7; cited by locator only.
- **Schwede–Shipley.** Stefan Schwede and Brooke Shipley, *Algebras and modules in monoidal model
  categories*, Proc. London Math. Soc. 80 (2000), 491–511. Thm 4.1; cited by locator only.
