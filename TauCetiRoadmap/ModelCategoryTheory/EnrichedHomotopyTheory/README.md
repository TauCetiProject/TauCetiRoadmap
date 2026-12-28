# Roadmap: homotopy theory of enriched categories and enriched diagrams

**Summary.** This roadmap builds the Dwyer–Kan model structure on the category of small categories
enriched in a monoidal model category `V`, describes its fibrant objects and fibrations, and builds the
model structures on categories of enriched diagrams.

It builds on Part MonoidalModelCategories and on the roadmap EnrichedCategories. The base `V` is general
enough for differential graded categories; at `V` simplicial sets its model structures are those that
GeneralizedCohomology plans on its own Kan–Quillen base.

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
- Under additional hypotheses on `V`, its fibrant objects are the locally fibrant `V`-categories (§4.2,
  §4.3); when `V` is excellent and its monoidal structure is Cartesian, its fibrations with fibrant target
  are the local fibrations with the isomorphism lifting property (§4.3).
- Simplicial sets satisfy those hypotheses: the model structure on simplicial categories (§4.4).
- For a combinatorial `V`-model category `M` and a small `V`-category `C` with cofibrant hom objects, the
  projective model structure on `V`-functors `C ⥤ M` exists, and a Dwyer–Kan equivalence of such `C`
  induces a Quillen equivalence (§5.1, §5.3).

## How to read the build

Layer 1 treats `V`-categories on a fixed set of objects, which are monoids in a monoidal model category of
graphs, and reduces questions about `Cat(V)` to its fibers through the bifibration over sets. Layer 2
defines the weak equivalences. Layer 3 proves existence by the recognition theorem for cofibrantly
generated model structures; the one hard hypothesis is that pushouts of generating trivial cofibrations
are Dwyer–Kan equivalences, which is where the description of pushouts along free functors and the monoid
axiom enter. Layer 4 identifies fibrant objects and fibrations under two different sets of additional
hypotheses, and checks the second for simplicial sets. Layer 5 uses only §2.2.1 of the earlier layers, in
its invariance statement.

## Conventions

Locators such as (Muro, Thm 1.1) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§3.2.1` here and `Part
EnrichedHomotopyTheory §3.2.1` elsewhere, is one target.

- **The base.** `V` is a closed symmetric monoidal model category in the sense of Part
  MonoidalModelCategories §2.1.1, combinatorial, satisfying the monoid axiom, unless a statement says
  otherwise. `Cat(V)` is the category of small `V`-categories and `V`-functors: Mathlib's
  `CategoryTheory.EnrichedCat V` with Tau Ceti's `CategoryTheory.EnrichedCat.category`. `Cat_S(V)` is its
  fiber over a set `S` of objects.
  Check: simplicial sets with the Kan–Quillen structure; sets with the trivial structure, for which `Cat(V)`
  is the category of small categories.
- **Components.** `π₀ : V ⥤ Set` is the functor of maps from the unit in the homotopy category of `V`. It is
  lax symmetric monoidal through the derived tensor product, so a `V`-category `C` has a category `π₀ C`
  with the same objects. (Muro, §1.)
  Check: for simplicial sets `π₀` is the set of components and `π₀ C` is Tau Ceti's
  `TauCeti.SimplicialHomotopyCategory C`; for cochain complexes of modules over a commutative ring `R`
  with the projective structure, `π₀` is the zeroth cohomology and `π₀ C` is Tau Ceti's
  `TauCeti.DGHomotopyCategory` of a differential graded category.
- **Local properties.** A `V`-functor is a *local fibration*, *local weak equivalence*, and so on, when it
  has the property on each hom object; a `V`-category is *locally fibrant* or *locally cofibrant* when its
  hom objects are. (Muro, Def. 4.3.)
- **Dwyer–Kan equivalence.** A local weak equivalence `f` such that `π₀ f` is essentially surjective. (Muro,
  §1.)
  Check: for sets with the trivial structure these are the equivalences of categories; the inclusion of one
  object into the simplicial category with two objects, all hom objects `Δ[0]`, is one, and the inclusion
  into the discrete category on two objects is not. For cochain complexes of `R`-modules with the
  projective structure they are the quasi-equivalences of differential graded categories, Tau Ceti's
  `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`.
- **Diagrams.** For a small `V`-category `C` and a `V`-model category `M`, `[C, M]` is the `V`-category of
  `V`-functors of EnrichedCategories §3.2.1, whose underlying category has the `V`-functors as objects and the
  `V`-natural transformations (`CenterUnitGradedNatTrans`), not Mathlib's `EnrichedNatTrans`, as morphisms;
  weak equivalences and the two kinds of levelwise classes are defined objectwise.

## Layer 1: Categories with a fixed set of objects

### 1.1 Graphs and monoids

**1.1.1.** Prove: for a set `S`, the category of `V`-graphs on `S` with matrix multiplication is a
combinatorial monoidal model category for the componentwise structure, satisfying the monoid axiom when `V`
does. It is not symmetric in general: for `S` with two elements and `V` sets it is not braided. (Muro, §3;
EnrichedCategories §7.1.2.)

*Needs:* Part MonoidalModelCategories §2.1.1, §4.1.1; EnrichedCategories §7.1.1, §7.1.2.

**1.1.2.** Prove: `Cat_S(V)` has a combinatorial model structure with weak equivalences and fibrations the
local ones, right-induced from graphs; its generating cofibrations and trivial cofibrations are the free
`V`-functors on those of `V` placed at pairs of objects. (Muro, §3, Prop. 4.4; Schwede–Shipley, Thm 4.1 for
one object; Dwyer–Kan, §7 for simplicial sets.)

*Proof route.* The argument of Part MonoidalModelCategories §4.3.1 in the non-symmetric monoidal category of
graphs, with the monoid axiom of `V` applied componentwise.

*Needs:* §1.1.1; Part MonoidalModelCategories §4.1.2, §4.3.1; Part ModelCategories §5.1.3;
EnrichedCategories §7.1.1.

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

Parts MonoidalModelCategories, ModelCategories; EnrichedCategories.

## Layer 2: Dwyer–Kan equivalences

### 2.1 Components

**2.1.1.** Construct the lax symmetric monoidal structure on `π₀ : V ⥤ Set` and the functor `C ↦ π₀ C` from
`Cat(V)` to small categories. Prove: it commutes with λ-filtered colimits for every large enough regular
cardinal λ, and sends local weak equivalences that are bijective on objects to isomorphisms. (Muro, §1,
proof of Prop. 4.11.)

*Needs:* Part MonoidalModelCategories §2.3.1; EnrichedCategories §1.2.2, §7.2.1.

**2.1.2.** Define *equivalences* in a `V`-category: maps `𝟙 ⟶ C(x, y)` in `V` whose class is an isomorphism of
`π₀ C`. Prove: for locally fibrant `C` and cofibrant unit every isomorphism of `π₀ C` is represented by one.
(HTT, Def. A.3.2.9, Rem. A.3.2.10.)

*Needs:* §2.1.1.

### 2.2 The class

**2.2.1.** Define Dwyer–Kan equivalences as in the Conventions. Prove: two out of three, stability under
retracts, and that `π₀` of a Dwyer–Kan equivalence is an equivalence of categories; a local trivial
fibration surjective on objects is one. (Muro, §1, Cor. 4.8; HTT, Def. A.3.2.1.)

*Needs:* §2.1.1.

**2.2.2.** Prove: for `V` simplicial sets with the structure of Part MonoidalModelCategories §5.1.1, `π₀ C`
is isomorphic, by the identity on objects, to Tau Ceti's `TauCeti.SimplicialHomotopyCategory C`, so a
simplicial functor `F` is a Dwyer–Kan equivalence exactly when each map of mapping spaces is a weak
homotopy equivalence of Part KanQuillen and `F.mapHomotopyCategory` is essentially surjective.

*Proof route.* Maps from `Δ[0]` to a simplicial set `X` in the homotopy category are the components of a
Kan replacement of `X`, a fibrant replacement, whose fibrant objects are the Kan complexes by Part
KanQuillen §2.3.2; these components are those of `X` by Part KanQuillen §1.3.2.

*Needs:* §2.2.1; Part MonoidalModelCategories §5.1.1; Part KanQuillen §1.3.2, §2.3.2; Tau Ceti
`TauCeti.SimplicialHomotopyCategory`, `CategoryTheory.EnrichedFunctor.mapHomotopyCategory`.

**2.2.3.** Prove: Dwyer–Kan equivalences are stable under filtered colimits when weak equivalences of `V`
are, and form an accessible, accessibly embedded subcategory of the arrow category of `Cat(V)`. (HTT,
Rem. A.3.2.3.)

*Needs:* §2.1.1; Part ModelCategories §4.1.3; Part AccessibleLimits §6.2.1; EnrichedCategories §7.2.1,
§7.2.2.

### Dependencies

Parts MonoidalModelCategories, ModelCategories, AccessibleLimits, KanQuillen; EnrichedCategories.

## Layer 3: The Dwyer–Kan model structure

### 3.1 Generators

**3.1.1.** Define the set `I′`: the free `V`-functors `[1]_K ⟶ [1]_L` on generating cofibrations `K ⟶ L` of
`V`, together with `∅ ⟶ [0]_V`. Prove: `I′.rlp` is the class of local trivial fibrations surjective on
objects; a map of `I′.rlp.llp` factors as a cocartesian lift of an injection of object sets followed by a
cofibration of a fiber. (Muro, (4.7), Props 4.4, 4.6, Cors 4.8, 4.9; HTT, proof of Prop. A.3.2.4.)

*Needs:* §1.1.2; EnrichedCategories §7.2.3.

**3.1.2.** Define a `V`-interval: a `V`-category on `{0, 1}` in which `0` and `1` are isomorphic in `π₀`; and a
generating set of intervals: a set `G` of intervals such that for every `V`-category `K` and distinct
objects `x`, `y` of `K` isomorphic in `π₀ K` some `V`-functor from a member of `G` to `K` sends `0` to `x`
and `1` to `y`. Prove: a generating set of intervals exists. (Muro, Def. 4.10, Prop. 4.11.)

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
adjoint is change of base, and which is a Quillen equivalence when `V ⇄ W` is. (HTT, Rem. A.3.2.6, for
bases in which every object is cofibrant and weak equivalences are stable under filtered colimits;
Berger–Moerdijk, Cor. 1.14 and the remark after it, under the hypotheses of §4.2.1.)

*Proof route.* The left adjoint sends the maps of `I′` to cofibrations, since it preserves the unit, and the
free functors on generating trivial cofibrations to free functors on trivial cofibrations. It sends each
`θ_G` to a local weak equivalence, because the hom objects of the cofibrant `V`-categories involved are
cofibrant (§1.1.3) and a left Quillen functor preserves weak equivalences between cofibrant objects; and
to a functor essentially surjective on `π₀`, because the derived functor of the left adjoint is monoidal
and agrees with it on cofibrant objects, so that it induces a functor `π₀ C ⟶ π₀ F(C)`, the identity on
objects, for `C` with cofibrant hom objects. For the Quillen equivalence, the hom objects of a cofibrant
`V`-category are cofibrant and those of a fibrant `W`-category are fibrant, since every fibration is a
local fibration (§3.2.2); compare hom objects through the Quillen equivalence `V ⇄ W`, and `π₀` through
the induced monoidal equivalence of homotopy categories.

*Needs:* §3.2.2, §3.1.3, §1.1.3; Part MonoidalModelCategories §2.1.3, §2.3.2; Part ModelCategories §1.1.1,
§2.1.1, §2.2.1; EnrichedCategories §1.2.2.

**Checks.**

- For sets with the trivial structure §3.2.2 is the canonical model structure on small categories of Part
  ModelCategories §4.3.2:
  cofibrations the functors injective on objects, fibrations the isofibrations; the only interval needed is
  the category with two objects and one isomorphism between them, and `θ` is the inclusion of an object in
  it.
- The map `∅ ⟶ [0]_V` is needed in `I′`: without it `I′.rlp` would contain the functor from the empty
  category to `[0]_V`.

### Dependencies

Layers 1, 2; Parts ModelCategories, MonoidalModelCategories; EnrichedCategories.

## Layer 4: Fibrant objects and fibrations

### 4.1 Local fibrations and isomorphism lifting

**4.1.1.** Define: a `V`-functor `f : C ⟶ D` has the *isomorphism lifting property* when `π₀ f` is an
isofibration of categories: every isomorphism of `π₀ D` out of the image of an object lifts to an
isomorphism of `π₀ C` out of that object. (HTT, Defs A.3.2.7, A.3.2.9.)

**4.1.2.** Prove: every fibration of §3.2.2 is a local fibration, and every fibrant `V`-category is locally
fibrant. (Muro, §1, Rem. 10.3.)

*Needs:* §3.2.2, §3.1.3.

### 4.2 The canonical structure through intervals

**4.2.1.** Prove: suppose in addition that the unit of `V` is cofibrant, `V` is right proper and weak
equivalences of `V` are stable under filtered colimits. Call a `V`-category on `{0, 1}` that is cofibrant
in its fiber and weakly equivalent there to the `V`-category with two objects and all hom objects the unit
a *Berger–Moerdijk interval*. Then there is a set `G` of Berger–Moerdijk intervals that is generating in
the sense that every Berger–Moerdijk interval is a retract, in `Cat_S(V)` for `S = {0, 1}`, of the target
of a trivial cofibration there out of a member of `G` (a notion different from that of §3.1.2); the
fibrant objects of §3.2.2 are the locally fibrant `V`-categories; the fibrations are the local fibrations
with the right lifting property against the inclusions `[0]_V ⟶ H` of either endpoint of every
Berger–Moerdijk interval `H`; a fibration whose target is locally fibrant has the isomorphism lifting
property; and the model structure is right proper. (Berger–Moerdijk, Defs 1.1, 1.2, 1.11, Prop. 1.4,
Lemma 1.12, Thm 1.10, §2.2, Lemma 2.3, Def. 2.18, Props 2.20, 2.24.)

*Proof route* for the isomorphism lifting property. For a fibration `F : C ⟶ D` with `D` locally fibrant, an
isomorphism of `π₀ D` out of `F(x)` is represented by an equivalence of `D` (§2.1.2); by the coherence
axiom (Berger–Moerdijk, Def. 2.18, Prop. 2.24) it extends to a functor from a Berger–Moerdijk interval,
which lifts along `F` starting at `x`.

*Needs:* §3.2.2, §4.1.1, §4.1.2, §2.1.2, §1.1.3.

### 4.3 The invertibility hypothesis

**4.3.1.** Suppose every object of `V` is cofibrant and weak equivalences of `V` are stable under filtered
colimits. Let `[1]^∼_V` be the `V`-category with two objects and all hom objects the unit, and
`[1]_𝟙 ⟶ E ⟶ [1]^∼_V` a factorization of the inclusion into a cofibration followed by a Dwyer–Kan
equivalence. For a morphism `f` of a `V`-category `C`, classified by `[1]_𝟙 ⟶ C`, write
`C⟨f⁻¹⟩ = C ⊔_{[1]_𝟙} [1]^∼_V` and `C[f⁻¹] = C ⊔_{[1]_𝟙} E`. Define: `V` satisfies the *invertibility
hypothesis* when `C ⟶ C⟨f⁻¹⟩` is a Dwyer–Kan equivalence for every cofibration `[1]_𝟙 ⟶ C` classifying an
equivalence `f` (§2.1.2). Prove: the canonical map `C[f⁻¹] ⟶ C⟨f⁻¹⟩` is a Dwyer–Kan equivalence when
`[1]_𝟙 ⟶ C` is a cofibration, and `C ↦ C[f⁻¹]` preserves Dwyer–Kan equivalences under `[1]_𝟙`. Hence the
invertibility hypothesis holds exactly when `C ⟶ C[f⁻¹]` is a Dwyer–Kan equivalence for every `V`-category
`C` and equivalence `f` of `C`; the condition does not depend on `E`; and it suffices to test fibrant `C`.
(HTT, Notation A.3.2.11, Def. A.3.2.12, Rems A.3.2.13, A.3.2.14.)

*Needs:* §3.2.2, §3.3.1, §2.1.2.

**4.3.2.** Prove: suppose every monomorphism of `V` is a cofibration, cofibrations of `V` are stable under
products, weak equivalences of `V` are stable under filtered colimits, the invertibility hypothesis holds
(`V` is *excellent*), and the monoidal structure is the Cartesian one. Then a `V`-category is fibrant
exactly when it is locally fibrant, and a `V`-functor into a fibrant `V`-category is a fibration exactly
when it is a local fibration with the isomorphism lifting property. (HTT, Def. A.3.2.16, Thm A.3.2.24, Lemma
A.3.2.26.)

*Needs:* §4.1.1, §4.1.2, §4.3.1, §3.3.1.

**4.3.3.** Prove: let `T : V ⟶ W` be a monoidal left Quillen functor between bases in which every
monomorphism is a cofibration, cofibrations are stable under products and weak equivalences are stable
under filtered colimits, with symmetric monoidal structures that need not be Cartesian. If `V` satisfies the
invertibility hypothesis, so does `W`. (HTT, Lemma A.3.2.20.)

*Needs:* §3.3.2, §4.3.1, §4.1.2.

### 4.4 Simplicial categories

**4.4.1.** Prove: for `V` simplicial sets and a morphism `f` of degree 0 of a simplicial category `C`, the
simplicial category `C⟨f⁻¹⟩` of §4.3.1 is `C` with `f` inverted in each simplicial degree: its objects are
those of `C`, and its category of `n`-simplices is the localization of the category of `n`-simplices of `C`
at the degenerate image of `f`. (Dwyer–Kan, §§4–5; HTT, Def. A.3.2.12 for `C⟨f⁻¹⟩`.)

*Proof route.* Simplicial categories with a fixed set of objects are simplicial objects in categories with
that set of objects, and their colimits are computed in each simplicial degree.

*Needs:* §4.3.1; EnrichedCategories §7.1.2, §7.2.1.

**4.4.2.** Prove: for a simplicial category `C` that is free in each simplicial degree with degeneracies
preserving generators, and `f` a degree 0 generator that is an equivalence, `C ⟶ C⟨f⁻¹⟩` is a Dwyer–Kan
equivalence. (Dwyer–Kan, §6.)

*Proof route.* Dwyer–Kan's: the nerves of the hom categories in each degree form bisimplicial sets, and the
comparison is a levelwise weak homotopy equivalence; conclude by the diagonal theorem.

*Needs:* §4.4.1; Part KanQuillen §1.4.3.

**4.4.3.** Prove: simplicial sets with the structure of Part MonoidalModelCategories §5.1.1 satisfy the
hypotheses of §4.3.2. Hence the model structure on simplicial categories: weak equivalences the Dwyer–Kan
equivalences, fibrant objects the simplicial categories with Kan complexes as mapping spaces, and
fibrations with fibrant target the local Kan fibrations with the isomorphism lifting property. (HTT,
Ex. A.3.2.18; Bergner, Thm 1.1.)

*Proof route.* The hypotheses other than invertibility are Part MonoidalModelCategories §5.1.1, the
cofibrations being the monomorphisms. For invertibility, by §4.3.1 it suffices that `C ⟶ C[f⁻¹]` is a
Dwyer–Kan equivalence, and `C` may be replaced by a cell complex of `I′` relative to `[1]_𝟙`. Such a cell
complex is free in each simplicial degree with degeneracies preserving generators, `f` among them:
degreewise, as in the proof route of §4.4.1, a cell `[1]_{∂Δ[n]} ⟶ [1]_{Δ[n]}` attaches in degree `m` the
free arrows indexed by `Δ[n]_m ∖ ∂Δ[n]_m`, a set that degeneracies preserve. Conclude by §4.4.2 and §4.4.1,
with the canonical map of §4.3.1.

*Needs:* §4.3.1, §4.3.2, §4.4.1, §4.4.2, §3.1.1; Part MonoidalModelCategories §5.1.1; Part KanQuillen
§2.3.2.

### 4.5 Homotopy limits of enriched categories

**4.5.1.** Prove, for excellent `V` (every monomorphism a cofibration, cofibrations stable under products,
weak equivalences stable under filtered colimits, and the invertibility hypothesis of §4.3.1), with no
further condition on the monoidal structure (it need not be Cartesian): if a cone of `V`-functors `f_j : C ⟶ C_j` over a diagram
`J ⥤ Cat(V)` exhibits `C` as a homotopy limit, then for every pair of objects `x`, `y` of `C` the induced
cone exhibits `C(x, y)` as a homotopy limit of the hom objects `C_j(f_j x, f_j y)` in `V`. (HTT,
Prop. A.3.2.27.)

*Needs:* §3.2.2, §4.3.1; Part ModelCategories §3.1.1, §6.2.2.

**4.5.2.** Prove, for excellent `V` as in §4.5.1: given `V`-functors `D ⟶ C ⟶ lim C_j` whose composite
exhibits `D` as a homotopy limit of the diagram, the second functor exhibits `C` as a homotopy limit exactly
when it does so on every hom object as in §4.5.1. (HTT, Cor. A.3.2.28.)

*Needs:* §4.5.1, §2.2.1.

**Checks.**

- For sets with the trivial structure §4.2.1 and §4.3.2 both say that every category is fibrant and that
  the fibrations are the isofibrations.
- Abelian groups with the trivial model structure and the tensor product are excellent (HTT, Ex. A.3.2.19)
  and not Cartesian; the construction of path categories in the proof of
  §4.3.2 uses the diagonal of an object of `V`.

### Dependencies

Layers 1–3; Parts ModelCategories, MonoidalModelCategories, KanQuillen; EnrichedCategories.

## Layer 5: Enriched diagram categories

### 5.1 The projective structure

**5.1.1.** Prove: let `M` be a cofibrantly generated `V`-model category with small limits and colimits and
generating sets `I`, `J`, and `C` a small `V`-category. Suppose that the free maps `C(c, −) ⊙ i` and
`C(c, −) ⊙ j` of `[C, M]`, for objects `c` of `C`, `i` in `I` and `j` in `J`, admit the small object
argument, and that the relative cell complexes of the free maps on `J` are levelwise weak equivalences. Then
`[C, M]` has the projective model structure, with levelwise weak equivalences and fibrations, cofibrantly
generated by the free maps on `I` and on `J`, and it is a `V`-model category. The hypotheses hold when the
hom objects of `C` are cofibrant and `M` is combinatorial. (Guillou–May, Def. 4.31, Thm 4.32; HTT,
Prop. A.3.3.2, Rems A.3.3.4, A.3.3.5, for excellent `V`.)

*Needs:* Part ModelCategories §5.1.3; Part MonoidalModelCategories §3.1.1; EnrichedCategories §3.2.1,
§4.2.3.

**5.1.2.** Prove: if tensoring with each hom object of `C` preserves cofibrations of `M`, projective
cofibrations are levelwise cofibrations. (Guillou–May, Thm 4.32, last assertion.)

*Needs:* §5.1.1.

### 5.2 The injective structure and functoriality

**5.2.1.** Prove: for an accessible `V`-model category `M` and a small `V`-category `C` such that tensoring with
each hom object of `C` preserves cofibrations of `M`, `[C, M]` has the injective model structure, with
levelwise cofibrations and weak equivalences, and it is accessible. (HTT, Prop. A.3.3.2, for excellent `V`
and combinatorial `M`.)

*Proof route.* Left induction along restriction `u^*` to the discrete `V`-category on the objects of `C`,
which has both adjoints (EnrichedCategories §6.2.1); `[C, M]` is the category of algebras for an accessible
monad on a power of `M`, hence accessible. Acyclicity: the left adjoint `u_!` sends a family of
cofibrations `(i_c)` to the levelwise coproduct of the maps `C(c, d) ⊙ i_c`, a levelwise cofibration by the
hypothesis; so a map with the right lifting property against all levelwise cofibrations has, by
adjunction, its image under `u^*` a family of trivial fibrations, and is a levelwise weak equivalence.

*Needs:* Part ModelCategories §5.1.2; Part AccessibleLimits §5.2.2; EnrichedCategories §6.2.1.

**5.2.2.** Prove: for a `V`-functor `u : C ⟶ C'`, `u_! ⊣ u^*` is a Quillen adjunction for projective structures
and `u^* ⊣ u_*` for injective ones, and both are `V`-Quillen adjunctions; a `V`-Quillen adjunction `M ⇄ M'`
induces Quillen adjunctions on diagram categories. (HTT, Props A.3.3.6, A.3.3.7, for excellent `V`.)

*Needs:* §5.1.1, §5.2.1; EnrichedCategories §6.2.1; Part MonoidalModelCategories §3.3.1.

### 5.3 Invariance

**5.3.1.** Prove: for a Dwyer–Kan equivalence `u : C ⟶ C'` between small `V`-categories with cofibrant hom
objects, and a combinatorial `V`-model category `M`, `u_! ⊣ u^*` is a Quillen equivalence for the projective
structures. (HTT, Prop. A.3.3.8, for excellent `V`.)

*Proof route.* The derived unit is an isomorphism on the generators `C(c, −) ⊙ K` because `u` is a local
weak equivalence, hence on all cofibrant objects by cell induction; `u^*` detects weak equivalences up to
the isomorphisms of `π₀ C'` supplied by essential surjectivity.

*Needs:* §5.1.1, §5.2.2, §2.2.1; Part ModelCategories §2.2.1; Part MonoidalModelCategories §3.2.2.

**5.3.2.** Prove: for `C` the free `V`-category on an ordinary small category `J`, `[C, M]` with its projective
and injective structures is `J ⥤ M` with those of Part ModelCategories §6.1.2. (HTT, Rem. A.3.3.11.)

*Needs:* §5.1.1, §5.2.1; Part ModelCategories §6.1.2; EnrichedCategories §3.2.1.

**Checks.**

- For `C` with one object and endomorphism monoid `A`, `[C, V]` is the category of `A`-modules and §5.1.1 is
  Part MonoidalModelCategories §4.2.1 in the case of `A` cofibrant.
- Without its hypothesis §5.1.2 fails: for cochain complexes over `ℤ` and `A = ℤ/2` in degree 0, tensoring
  with `A` does not preserve cofibrations, and the free module of rank one is projectively cofibrant while
  its underlying complex is not cofibrant.

### Dependencies

Layer 2; Parts ModelCategories, MonoidalModelCategories, AccessibleLimits; EnrichedCategories.

## Downstream consumers

Part BousfieldLocalization uses §5.1.1.

## Scope and ownership

- **Already in the library, cited and not planned.** Mathlib's `EnrichedCat V` of small `V`-categories;
  Tau Ceti's differential graded categories with their homotopy categories `TauCeti.DGHomotopyCategory` and
  quasi-equivalences `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`; the category structure
  `CategoryTheory.EnrichedCat.category`; the homotopy
  category `TauCeti.SimplicialHomotopyCategory` of a simplicial category with
  `CategoryTheory.EnrichedFunctor.mapHomotopyCategory`. The supplier contracts list the declarations.
  Tau Ceti's `CategoryTheory.EnrichedFunctor.IsDwyerKanEquivalence`
  (`TauCeti/AlgebraicTopology/SimplicialCategory/DwyerKan.lean`) asks for realization
  weak equivalences on mapping spaces; this roadmap does not use it, and its Dwyer–Kan equivalences of
  simplicial categories are those of §2.2.2, with the weak homotopy equivalences of Part KanQuillen.
- **GeneralizedCohomology §G2.11.** GeneralizedCohomology §G2.11 plans, for the Kan–Quillen base of its
  §G2.1 (whose weak equivalences are the realization weak equivalences) and by proofs specific to that
  base, the model structure on simplicial categories with its left properness, the excellence of the base,
  the invertibility property and the local description of fibrations, and the projective and injective
  structures on simplicial diagram categories with their invariance under Dwyer–Kan equivalences; it
  assumes no general base. This roadmap proves these statements for a general base `V`, so that they apply
  to differential graded and other enriched categories. At `V` simplicial sets with Part KanQuillen's
  structure they are §4.4.3 and Layer 5, which describe the same model structures as GeneralizedCohomology
  §G2.11, the two Kan–Quillen structures being the same (Part KanQuillen §6.1.1); §4.4.1 and §4.4.2 are
  the simplicial input of §4.4.3. The further simplicial
  material of GeneralizedCohomology §G2.11 (the coherent nerve, the enriched Yoneda embedding, localization)
  is not in this roadmap; §4.4.3 describes fibrations only into fibrant targets, and Bergner's
  characterization for every target is GeneralizedCohomology's.
- **Not in this roadmap.** Enriched category theory, including colimits of `V`-categories and the
  description of pushouts along free functors (EnrichedCategories, Layer 7). The verification that a base
  other than sets and simplicial sets satisfies the hypotheses of §3.2.2, §4.2.1 or §4.3.2, and hence the
  model structures on differential graded and on spectral categories as instances of §3.2.2. The model
  structure on differential graded categories is stated in §1.3 of the roadmap LocalizationOfDGCategories;
  DGAInfinity uses quasi-equivalences of differential graded categories and states no model structure. The
  model structure on spectral categories is not a target here.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory/Enriched/Basic.lean`: `EnrichedCategory`, `eId`, `eComp`, `EnrichedFunctor`.
  `Enriched/EnrichedCat.lean`: `EnrichedCat`.
- `AlgebraicTopology/ModelCategory/Basic.lean`: `HomotopicalAlgebra.ModelCategory`.
- `AlgebraicTopology/SimplicialSet/PiZero.lean`: `SSet.π₀`. `KanComplex.lean`: `SSet.KanComplex`.
  `CategoryWithFibrations.lean`: the scoped fibrations of `SSet.modelCategoryQuillen`.

### From Tau Ceti

At the pinned revision:

- `TauCeti/CategoryTheory/DG/HomotopyCategory.lean`: `TauCeti.DGHomotopyCategory`.
  `DG/QuasiEquivalence.lean`: `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`.
- `TauCeti/CategoryTheory/Enriched/EnrichedCat.lean`: `CategoryTheory.EnrichedCat.category`, from
  `CategoryTheory.EnrichedCat.bicategory.strict`.
- `TauCeti/AlgebraicTopology/SimplicialCategory/HomotopyCategory.lean`: `TauCeti.SimplicialHomotopyCategory`,
  `CategoryTheory.EnrichedFunctor.mapHomotopyCategory`.
- `TauCeti/AlgebraicTopology/SimplicialSet/WeakHomotopyEquivalence.lean`:
  `SSet.IsWeakHomotopyEquivalence`, the weak homotopy equivalences of Part KanQuillen.

### From TauCetiRoadmap.EnrichedCategories

§1.2.2 (change of base), §3.2.1 (functor `V`-categories), §4.2.3 (levelwise tensors), §6.2.1 (adjoints of
restriction), §7.1.1, §7.1.2 (graphs, fixed object sets, the bifibration over sets), §7.2.1–§7.2.3
(colimits, local presentability, pushouts along free functors).

### From TauCetiRoadmap.ModelCategoryTheory

- Part ModelCategories §1.1.1 (K. Brown's lemma), §2.1.1, §2.2.1 (Quillen adjunctions and equivalences),
  §3.1.1, §6.2.2 (homotopy limits), §3.3.1 (properness), §4.1.3 (accessibility of weak equivalences), §4.1.4
  (recognition theorem), §4.3.2 (small categories), §5.1.2, §5.1.3 (induced structures), §6.1.2 (diagram
  categories).
- Part AccessibleLimits §5.2.2 (algebras for accessible monads), §6.2.1 (preimages of accessible
  subcategories).
- Part MonoidalModelCategories §2.1.1, §2.1.3, §2.3.1, §2.3.2 (monoidal model categories and their homotopy
  categories), §3.1.1, §3.2.2, §3.3.1 (`V`-model categories), §4.1.1, §4.1.2 (monoid axiom), §4.2.1
  (modules), §4.3.1 (monoids), §5.1.1 (simplicial sets).
- Part KanQuillen §1.3.2 (components), §1.4.3 (diagonals), §2.3.2 (fibrations), §6.1.1 (agreement with the
  Kan–Quillen structure of GeneralizedCohomology, in Scope and ownership).

## References

- **Muro.** Fernando Muro, *Dwyer–Kan homotopy theory of enriched categories*, J. Topol. 8 (2015), 377–413,
  [arXiv:1201.1575](https://arxiv.org/abs/1201.1575). Statement numbers are those of arXiv version 4.
  §1, Thms 1.1, 1.2, Cor. 1.3; §2, §3; Def. 4.3, Props 4.4, 4.6, (4.7), Cors 4.8, 4.9, Def. 4.10, Prop. 4.11,
  (4.13), Prop. 4.14, Cor. 4.15, Prop. 4.16; §5–§9; Props 10.1, 10.2, Rem. 10.3; Thm 12.1.
- **Berger–Moerdijk.** Clemens Berger and Ieke Moerdijk, *On the homotopy theory of enriched categories*,
  Q. J. Math. 64 (2013), 805–846, [arXiv:1201.2134](https://arxiv.org/abs/1201.2134). Statement numbers are
  those of arXiv version 3. Defs 1.1, 1.2, Prop. 1.4, Thm 1.10, Def. 1.11, Lemma 1.12, Cor. 1.14 and the
  remark after it; §2.2, Lemma 2.3, Def. 2.18, Props 2.20, 2.24.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). §A.3.2: Def. A.3.2.1,
  Rem. A.3.2.3, Prop. A.3.2.4, Rems A.3.2.5, A.3.2.6, Defs A.3.2.7, A.3.2.9, Rem. A.3.2.10, Notation
  A.3.2.11, Def. A.3.2.12, Rems A.3.2.13, A.3.2.14, Def. A.3.2.16, Exs A.3.2.18, A.3.2.19, Lemma A.3.2.20,
  Thm A.3.2.24, Lemma A.3.2.26, Prop. A.3.2.27, Cor. A.3.2.28; §A.3.3: Prop. A.3.3.2, Rems A.3.3.4, A.3.3.5,
  Props A.3.3.6, A.3.3.7, A.3.3.8, Rem. A.3.3.11.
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
