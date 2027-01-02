# Roadmap: adjoint functors and localizations of ∞-categories

**Summary.** This roadmap develops adjoint functors and localization for ∞-categories, modelled as quasicategories:
a functor is a map of simplicial sets and a natural transformation an edge of the functor ∞-category `Fun(C, D)`.
Natural transformations `η : id_C → G ∘ F` and `ε : F ∘ G → id_D` form an adjunction when the two triangle identities
hold up to homotopy, each witnessed by a 2-simplex of a functor ∞-category; the other descriptions of adjoints (in the
homotopy 2-category, by morphism spaces, by fibrations over `Δ[1]`, pointwise) are theorems. A map of simplicial sets
`F : C → D` is a localization at a set `W` of edges of `C` when, for every ∞-category `E`, precomposition with `F`
is an equivalence from `Fun(D, E)` onto the full subcategory of `Fun(C, E)` on the functors carrying `W` to
isomorphisms. All simplicial sets lie in one universe, and no finiteness or size hypothesis is imposed unless a
statement names one.

The headline theorems are these.

- For functors `F : C → D` and `G : D → C` of ∞-categories, natural transformations `η : id_C → G ∘ F` and
  `ε : F ∘ G → id_D` are compatible up to homotopy exactly when their homotopy classes form an adjunction in the
  homotopy 2-category of ∞-categories; so `F` has a right adjoint exactly when it is a left adjoint 1-morphism
  there.
- For a functor `F : C → D` of ∞-categories, the pairs `(G, η)` with `η : id_C → G ∘ F` the unit of an adjunction
  form a Kan complex which is either empty or contractible, and it is nonempty exactly when `F` has a right adjoint.
  The cores of the ∞-categories of functors `C → D` with a right adjoint and of functors `D → C` with a left
  adjoint are homotopy equivalent, by a map sending each functor to a right adjoint of it.
- A functor of ∞-categories has a fully faithful right adjoint exactly when it has a right adjoint and is a
  localization at some collection of morphisms. A collection `W` of morphisms of an ∞-category is the class of
  local equivalences of a reflective subcategory exactly when it contains the isomorphisms, has the
  two-out-of-three property, and every object maps by a morphism of `W` to an object that is local for `W`.
- Every simplicial set `S` receives a map `N(A) → S` from the nerve of a partially ordered set all of whose base
  changes are localizations, with `A` finite when `S` is finite. If a map of cocartesian fibrations carries
  cocartesian edges to cocartesian edges, is a localization on every fiber and lies over a localization of the
  bases, it is a localization of the total spaces at the union of the fiberwise collections and of the cocartesian
  edges lying over the collection of the base.

The roadmap is the fourth Part of the InfinityCategoryTheory family and builds on the first three:
InfinityCategoryFoundations supplies morphism spaces, the homotopy 2-category, initial and final objects and sizes;
CartesianFibrations supplies cartesian and cocartesian fibrations, transport and relative joins over `Δ[1]`;
Straightening supplies the ∞-category of ∞-categories and corepresentable functors. Mathlib supplies adjunctions in
bicategories and the strict bicategory of quasicategories, and Tau Ceti the localization of a simplicial set at a set
of edges with its existence and uniqueness. The family's index plans three later Parts on top of it:
LimitsAndKanExtensions (cofinality, through universally localizing maps), YonedaEmbedding (through short morphisms and
reflective subcategories of fibrations) and AccessibleAndPresentable (through reflective localizations and local
objects). The guide to the layers is below.

## How to read the build

Layer 1 completes the library's theory of adjunctions in bicategories. Layer 2 defines adjunctions of ∞-categories
and compares them with the homotopy 2-category; Layer 3 reads them through morphism spaces. Layers 4 to 6 treat
reflective subcategories, adjunctions as fibrations over `Δ[1]` (correspondences), the pointwise existence criterion
and the contractible space of adjoints. Layer 7 is the theorem on ∞-categories with short morphisms, which uses only
Layer 4. Layers 8 and 9 develop localizations of simplicial sets, reflective localizations and local objects; local
objects come after reflective localizations because their classification uses them. Layer 10 treats reflective
subcategories of fibrations; Layers 11 to 13 fiberwise localization, universally localizing morphisms and the poset
theorem. Every label is one definition, construction or theorem with its locator, its route and its *Needs:* line;
each layer ends with Examples and Dependencies. The headline theorems are §2.2.1, §6.2.2, §6.2.3, §9.1.3, §9.2.5,
§4.2.4, §5.1.3, §7.1.5, §11.1.4 and §13.2.4; `Suggested.lean` states each of them.

## Conventions

- **Terminology** is Kerodon's. An ∞-category is a simplicial set satisfying `SSet.Quasicategory`; a functor is a
  map of simplicial sets; `Fun(C, D)` is Mathlib's internal hom `(ihom C).obj D`, whose vertices are functors via
  `SSet.ihomObj₀Equiv`; a natural transformation is an edge of `Fun(C, D)` and an isomorphism of an ∞-category is an
  edge satisfying `SSet.Edge.IsEquivalence`. A morphism `h` is a composition of `f` and `g` when there is a 2-simplex
  with faces `(g, h, f)` (Mathlib `SSet.Edge.CompStruct`; Kerodon, Def. 1.4.4.1).
- **Composition and adjunction direction.** `G ∘ F` denotes "first `F`, then `G`", which is `F ≫ G` in Mathlib's
  diagrammatic order. In `F ⊣ G` the functor `F : C → D` is the left adjoint, the unit is `η : id_C → G ∘ F` and the
  counit is `ε : F ∘ G → id_D`; in Mathlib's `CategoryTheory.Bicategory.Adjunction F G` the unit is a 2-morphism
  `𝟙 C ⟶ F ≫ G`. Witness: for the inclusion `ι` of the partially ordered set `ℤ` into `ℝ`, the ceiling function is
  left adjoint to `ι` and the floor function is right adjoint, with unit `x ≤ ⌈x⌉`; the `ℤ`-reflection of `x = 1/2`
  is `1` and its `ℤ`-coreflection is `0`.
- **The homotopy 2-category.** Kerodon's `h₂QCat` is Mathlib's strict bicategory `SSet.QCat.bicategory`, whose
  hom-categories are the homotopy categories `hFun(C, D)` (Part InfinityCategoryFoundations §7.9.1). `[η]` denotes
  the homotopy class of a natural transformation, a 2-morphism there.
- **Morphism spaces.** `Hom_C(X, Y)` is the morphism space of Part InfinityCategoryFoundations §10.1 (Tau Ceti
  `SSet.mappingSpace`), a Kan complex for an ∞-category, taken up to homotopy equivalence; composition with a
  homotopy class `[u]` is the composition law of Part InfinityCategoryFoundations §10.4 (tag 01PQ), a morphism of
  the homotopy category `hKan` of Kan complexes.
- **Localization** always means Kerodon's: `F : C → D` exhibits `D` as a localization of `C` at a collection `W`
  of edges (Kerodon, Def. 6.3.1.9, tag 01MP). Tau Ceti's predicate is `SSet.IsLocalization F W`; its agreement with
  Kerodon's definition is §8.1.2. A functor with a fully faithful right adjoint is a reflective localization (HTT
  calls it a localization, Def. 5.2.7.2, p. 365). Witness that the notions differ: for the partially ordered set
  `{z < x, z < y}` and its map to `Δ[1]` sending `z, y ↦ 0` and `x ↦ 1`, the map is a localization at the edge
  `z ≤ y` (collapsing that edge, §8.2.2), and it has no right adjoint because the poset has no greatest element.
- **Fibrations.** `U`-cartesian and `U`-cocartesian edges, (locally) cartesian and cocartesian fibrations and
  covariant and contravariant transport are those of Part CartesianFibrations Layers 1–3, with Tau Ceti's carriers
  `SSet.Edge.IsCartesian`, `SSet.Edge.IsCoCartesian`, `SSet.CartesianFibration`, `SSet.CoCartesianFibration` and
  `SSet.CoCartesianTransport`. A bicartesian fibration is a map that is both a cartesian and a cocartesian fibration.
- **Duals.** In a monoidal category Kerodon's duality datum `(coev : 1 → Y ⊗ X, ev : X ⊗ Y → 1)` exhibits `Y` as a
  right dual of `X`; it is Mathlib's `CategoryTheory.ExactPairing Y X`, in which Mathlib calls `X` a right dual of
  `Y`. Witness: in Mathlib's monoidal category of endofunctors of `Type` (tensor `F ⊗ G = F ⋙ G`), the functor
  `X = (A → −)` with `ev : (A → −) ⋙ (− × A) → 𝟭` the evaluation `(f, a) ↦ f a` is a duality datum exhibiting
  `Y = (− × A)` as Kerodon's right dual of `X`, an `ExactPairing (− × A) (A → −)`; there is no
  `ExactPairing (A → −) (− × A)` for `A = Bool`, since `A → −` would then preserve the coproduct `Unit ⊔ Unit`,
  and `(Bool → Unit ⊔ Unit)` has four elements while `(Bool → Unit) ⊔ (Bool → Unit)` has two.
- **Sizes.** Simplicial sets are `SSet.{u}`; "small" means `u`-small (Part InfinityCategoryFoundations Layer 14). An
  ∞-category in `SSet.{u}` is locally small (Part InfinityCategoryFoundations §14.3.6), so the functors to `𝒮`
  corepresented by its objects exist (Part Straightening §5.7.9).
- **Locators and labels.** Kerodon is cited by the numbering of the PDF of 25 June 2026 with the stable tag, as in
  `(Kerodon, Prop. 6.2.5.4, tag 02FN)`; HTT by number and printed page. A statement here is labelled `L.S.K` (layer,
  section, position) and cited as `§L.S.K`. The other Parts of the family are cited by section and Kerodon tag, as
  `Part CartesianFibrations §3.1 (tag 01VS)`, or by label where the statement has no tag.
- **Carriers of the Lean statements.** A natural transformation from `F` to `G` in `Fun(C, D)` is a 1-simplex `η`
  of `(ihom C).obj D` whose faces `δ₁ η` and `δ₀ η` are the vertices of `F` and `G` under `SSet.ihomObj₀Equiv`;
  whiskering by a functor `H` is the image under postcomposition `(ihom C).map H` or under precomposition
  `(MonoidalClosed.pre H).app E`. The 2-morphism `[α]` of `SSet.QCat.bicategory` given by an edge `α` of `Fun(X, Y)`
  is `twoMorphismOfEdge α`, read through Tau Ceti's `SSet.QCat.homEquiv_eq_mk`. Composition of morphism spaces is
  Tau Ceti's `SSet.mappingSpace.comp`; precomposition with an edge `u : X → Y` is
  `precompMappingSpace u Z : Hom_C(Y, Z) → Hom_C(X, Z)`, and postcomposition with `u` is Tau Ceti's
  `SSet.rightMappingSpace.postcomp` on the right morphism spaces, a homotopy equivalent model; a homotopy equivalence
  of these Kan complexes is written as a weak homotopy equivalence (`SSet.IsWeakHomotopyEquivalence`), which is the
  same notion for Kan complexes. A full subcategory is `SSet.fullEnhancedSubcategory P` for a predicate `P` on
  vertices, and a collection of morphisms is a set of edges.

## Layer 1: Adjunctions in bicategories

The bicategorical theory of Kerodon §6.1 is largely in Mathlib: adjunctions `CategoryTheory.Bicategory.Adjunction` with
`Bicategory.IsLeftAdjoint` and `Bicategory.IsRightAdjoint`, adjuncts (`Bicategory.Adjunction.homEquiv₁`,
`Bicategory.Adjunction.homEquiv₂`), mates and conjugates (`Bicategory.mateEquiv`, `Bicategory.conjugateEquiv`,
`Bicategory.conjugateIsoEquiv`, which give the uniqueness of adjoints up to isomorphism, Kerodon Prop. 6.1.3.4, tag
02D8), composition (`Bicategory.Adjunction.comp`, Kerodon Constr. 6.1.5.1 to Cor. 6.1.5.9), adjunctions as absolute Kan
extensions and lifts (`Bicategory.Adjunction.isAbsoluteLeftKan`, `Bicategory.Adjunction.isAbsoluteLeftKanLift`,
`Bicategory.LeftExtension.IsAbsKan.adjunction`, `Bicategory.LeftLift.IsAbsKan.adjunction`), the image of an adjunction
under a pseudofunctor (`Pseudofunctor.mapAdjunction`, Kerodon Exercise 6.1.1.6) and exact pairings in monoidal
categories (`ExactPairing`, `tensorLeftHomEquiv`, `rightDualIso`). Tau Ceti adds the adjunctions induced on
hom-categories by pre- and postcomposition (`Bicategory.Adjunction.precomp`, `Bicategory.Adjunction.postcomp`) and the
reflection of adjunctions along locally fully faithful pseudofunctors (`Pseudofunctor.liftAdjunction`,
`Pseudofunctor.adjunctionEquiv`). This layer states the complement that the later layers use: the recognition of units
and counits by their adjuncts (§1.1), the characterization of the other units of an adjoint pair (§1.2), the recognition
of invertible counits (§1.3), and the monoidal forms of §1.1 (§1.4). Throughout, `ℬ` is a bicategory in Mathlib's sense,
`f : C ⟶ D` and `g : D ⟶ C` are 1-morphisms, and composition is written diagrammatically as in Mathlib (`f ≫ g` is
Kerodon's `g ∘ f`).

### 1.1 Units, counits and adjuncts

**1.1.1.** Define units and counits of adjunctions (Kerodon, Def. 6.1.2.10, tag 02CZ; Def. 6.1.2.14, tag 02D3). A
2-morphism `η : 𝟙 C ⟶ f ≫ g` is the unit of an adjunction between `f` and `g` if there is an adjunction
`adj : Bicategory.Adjunction f g` with unit `η`; a 2-morphism `ε : g ≫ f ⟶ 𝟙 D` is the counit of an adjunction if
there is one with counit `ε`. API:
- `f` is a left adjoint (`Bicategory.IsLeftAdjoint f`) if and only if some `η` is the unit of an adjunction between `f`
  and some `g`;
- invariance under isomorphism: if `η` is a unit and `β : g ≅ g′` is an isomorphism of 1-morphisms, then
  `η ≫ f ◁ β.hom` is a unit for `f` and `g′` (Kerodon, Rem. 6.1.1.5, tag 02CL);
- passage to the 1-cell opposite `ℬᵒᵖ` (`Bicategory.Opposite.bicategory`) exchanges the roles of `f`
  and `g` and sends units to units (Kerodon, Rem. 6.1.1.3, tag 02CJ); passage to the 2-cell dual (Tau Ceti
  `TauCeti.Bicategory.Co`) exchanges units and counits (Kerodon, Rem. 6.1.1.4, tag 02CK);
- for categories, `η` is the unit of an adjunction in the bicategory `Cat` if and only if it is the unit of a Mathlib
  `CategoryTheory.Adjunction` (`CategoryTheory.Adjunction.ofCat`, `CategoryTheory.Adjunction.toCat`; Kerodon, Ex.
  6.1.1.2, tag 02CH).

*Needs:* Mathlib `CategoryTheory.Bicategory.Adjunction`, `Bicategory.IsLeftAdjoint`,
`CategoryTheory.Adjunction.ofCat`, `CategoryTheory.Adjunction.toCat`, `Bicategory.Opposite.bicategory`; Tau Ceti
`TauCeti.Bicategory.Co`.

**1.1.2.** Prove the recognition of units by right adjuncts (Kerodon, Prop. 6.1.2.9, tag 02CY; Constr. 6.1.2.1,
tag 02CQ). For `η : 𝟙 C ⟶ f ≫ g` the following are equivalent: (1) for every object `T` and 1-morphisms `c : T ⟶ C`,
`d : T ⟶ D`, the right-adjunct map `(c ≫ f ⟶ d) → (c ⟶ d ≫ g)`, which sends `β` to the composite of
`c ◁ η` with `β ▷ g` and the coherence isomorphisms, is a bijection; (2) the pair `(f, η)` is an absolute left Kan
lift of `𝟙 C` along `g`; (3) `η` is the unit of an adjunction. Moreover the counit `ε` of an adjunction with unit `η`
is unique. The route: (3) ⇒ (1) is `Bicategory.Adjunction.homEquiv₂`; (1) ⇔ (2) is the definition of an absolute
Kan lift unwound with `T` and `c` varying; (2) ⇒ (3) is `Bicategory.LeftLift.IsAbsKan.adjunction`, whose unit is `η`; for
uniqueness, both counits are the preimage, under the right-adjunct map at `T = D`, `c = g`, `d = 𝟙 D`, of the inverse
left unitor `(λ_ g).inv : g ⟶ 𝟙 D ≫ g` (Kerodon's `ρ_g⁻¹`, Ex. 6.1.2.3, tag 02CS). For categories, (1) at `T` the
terminal category is the bijectivity of `Hom_D(F X, Y) → Hom_C(X, G Y)` (Kerodon, Variant 6.1.2.11, tag 02D0).

*Needs:* §1.1.1; Mathlib `Bicategory.Adjunction.homEquiv₂`, `CategoryTheory.Bicategory.LeftLift`,
`Bicategory.LeftLift.IsAbsKan.adjunction`, `Bicategory.Adjunction.isAbsoluteLeftKanLift`.

**1.1.3.** Prove the recognition of counits (Kerodon, Prop. 6.1.2.13, tag 02D2; Variant 6.1.2.12, tag 02D1). For
`ε : g ≫ f ⟶ 𝟙 D` the following are equivalent: (1) for all `T`, `c : T ⟶ C`, `d : T ⟶ D` the left-adjunct map
`(c ⟶ d ≫ g) → (c ≫ f ⟶ d)` is a bijection; (2) for all `T`, `c : C ⟶ T`, `d : D ⟶ T` the map
`(c ⟶ f ≫ d) → (g ≫ c ⟶ d)` sending `γ` to the composite of `g ◁ γ`, the associator and `ε ▷ d` is a bijection; (3) `ε`
is the counit of an adjunction; and then the unit is unique. The route: (3) ⇒ (1), (2) are
`Bicategory.Adjunction.homEquiv₂` and `Bicategory.Adjunction.homEquiv₁`; (1) ⇒ (3) is §1.1.2 in the 2-cell dual; (2) ⇒
(3) is the absolute left Kan extension form (`Bicategory.LeftExtension.IsAbsKan.adjunction`) in the 2-cell dual.

*Needs:* §1.1.1, §1.1.2; Mathlib `Bicategory.Adjunction.homEquiv₁`, `Bicategory.LeftExtension.IsAbsKan.adjunction`; Tau
Ceti `TauCeti.Bicategory.Co`.

### 1.2 Uniqueness of adjoints

**1.2.1.** Prove the characterization of the other units and counits (Kerodon, Cor. 6.1.3.3, tag 02D7; Cor. 6.1.3.7, tag
02DB; Prop. 6.1.3.1, tag 02D5; Variant 6.1.3.2, tag 02D6). Let `adj : f ⊣ g` with unit `η` and counit `ε`. (1) For every
`g′ : D ⟶ C` and `η′ : 𝟙 C ⟶ f ≫ g′` there is a unique `β : g ⟶ g′` with `η′ = η ≫ f ◁ β`, and `η′` is the unit of an
adjunction between `f` and `g′` if and only if `β` is an isomorphism. (2) For every `g′` and `ε′ : g′ ≫ f ⟶ 𝟙 D` there
is a unique `γ : g′ ⟶ g` with `ε′ = γ ▷ f ≫ ε`, and `ε′` is a counit if and only if `γ` is an isomorphism. (3), (4) The
same for another 1-morphism `f′ : C ⟶ D`: for `η′ : 𝟙 C ⟶ f′ ≫ g` there is a unique `β : f ⟶ f′` with
`η′ = η ≫ β ▷ g`, and `η′` is a unit if and only if `β` is an isomorphism; dually, for `ε′ : g ≫ f′ ⟶ 𝟙 D` there is a
unique `γ : f′ ⟶ f` with `ε′ = g ◁ γ ≫ ε`, and `ε′` is a counit if and only if `γ` is an isomorphism. The
route: existence and uniqueness of `β` say that `(g, η)` is initial among pairs `(g′, η′)`, which is
`Bicategory.Adjunction.isAbsoluteLeftKan`; if `η′` is a unit, `(g′, η′)` is initial too, so `β` is an isomorphism;
conversely transport the adjunction along `β` (§1.1.1). (3) is (1) in the 1-cell opposite
(`Bicategory.Opposite.bicategory`), which exchanges `f` and `g` and keeps the unit `η`; (2) is (3) in the 2-cell dual
(Tau Ceti `TauCeti.Bicategory.Co`), where the adjunction is one between `g` and `f` with unit `ε`; and (4) is (2) in the
1-cell opposite.

*Needs:* §1.1.1; Mathlib `Bicategory.Adjunction.isAbsoluteLeftKan`, `CategoryTheory.Bicategory.LeftExtension`,
`Bicategory.Opposite.bicategory`; Tau Ceti `TauCeti.Bicategory.Co`.

**1.2.2.** Construct the equivalence between left and right adjoints (Kerodon, Notation 6.1.3.5, tag 02D9; Notation
6.1.3.8, tag 02DC). For objects `C`, `D` of `ℬ` let `LHom(C, D)` be the full subcategory of the hom-category `C ⟶ D` on
the 1-morphisms with a right adjoint and `RHom(D, C)` the full subcategory of `D ⟶ C` on the 1-morphisms with a left
adjoint. Choosing an adjunction for each object, conjugation (`Bicategory.conjugateEquiv`) defines functors
`LHom(C, D) ⥤ RHom(D, C)ᵒᵖ`, `f ↦ fᴿ`, and `RHom(D, C)ᵒᵖ ⥤ LHom(C, D)`, `g ↦ gᴸ`, which form an equivalence of
categories; a different choice of adjunctions gives an isomorphic functor. The route: functoriality and the inverse laws
are `Bicategory.conjugateEquiv_comp`, `Bicategory.conjugateEquiv_id` and `Bicategory.conjugateIsoEquiv`; independence of
choices is §1.2.1.

*Needs:* §1.2.1; Mathlib `Bicategory.conjugateEquiv`, `Bicategory.conjugateEquiv_comp`,
`Bicategory.conjugateEquiv_id`, `Bicategory.conjugateIsoEquiv`, `CategoryTheory.ObjectProperty.FullSubcategory`.

### 1.3 Adjoints of equivalences and invertible counits

**1.3.1.** Prove the adjunction criterion for equivalences (Kerodon, Prop. 6.1.4.1, tag 02DE; Cor. 6.1.4.2, tag 02DF;
Cor. 6.1.4.4, tag 02DH). (1) If `f` or `g` is an equivalence in `ℬ`, then `η : 𝟙 C ⟶ f ≫ g` is the unit of an
adjunction if and only if it is an isomorphism. (2) Every quasi-inverse of an equivalence is both a left and a right
adjoint of it. (3) For an adjunction `(η, ε)` between `f` and `g` the following are equivalent: `f` is an
equivalence; `g` is an equivalence; `η` and `ε` are both isomorphisms. The route: for (1) from right to left, a
quasi-inverse of `f` is isomorphic to `g` through `η`, so an isomorphism `ε` exists and
`Bicategory.Equivalence.mkOfAdjointifyCounit` keeps the unit `η`; from left to right, `η` and the unit of the adjoint
equivalence are both units for `f`, so they differ by an isomorphism (§1.2.1); (2) is `Bicategory.Equivalence.adj`
and its version in the 1-cell opposite; (3) applies (1) in `ℬ` and in its 2-cell dual.

*Needs:* §1.1.1, §1.2.1; Mathlib `Bicategory.Equivalence`, `Bicategory.Equivalence.mkOfAdjointifyCounit`,
`Bicategory.Equivalence.adj`, `Bicategory.Opposite.bicategory`; Tau Ceti `TauCeti.Bicategory.Co`.

**Checks.**
- An adjunction whose unit is invertible while its counit is not (Kerodon, Warning 6.1.4.5, tag 02DJ): in `Cat`, the
  inclusion of the full subcategory `{1}` of the poset `[1] = {0 < 1}` is right adjoint to the constant functor
  `[1] → {1}`, with unit `0 ≤ 1` not invertible and counit the identity; dually the inclusion of `{0}` is left
  adjoint to the constant functor with invertible unit. Neither functor is an equivalence, which a version of (3)
  asking only one of `η`, `ε` to be invertible gets wrong.

**1.3.2.** Prove the recognition of units with fully faithful right adjoint (Kerodon, Prop. 6.1.4.6, tag 02DK). Let
`η : 𝟙 C ⟶ f ≫ g` be such that the whiskerings `η ▷ f : 𝟙 C ≫ f ⟶ (f ≫ g) ≫ f` and
`g ◁ η : g ≫ 𝟙 C ⟶ g ≫ f ≫ g` are isomorphisms, and such that postcomposition with `g`,
`(T ⟶ D) ⥤ (T ⟶ C)`, is fully faithful for every object `T`. Then `η` is the unit of an adjunction whose counit is an
isomorphism. The route (Kerodon's): define `ε` as the unique 2-morphism with `ε ▷ g` the composite of
`(g ◁ η)⁻¹` with the associator and the unitors, using full faithfulness at `T = D`; verify the two triangle
identities, the second by faithfulness; `ε` is invertible because `ε ▷ g` is and postcomposition with `g` is fully
faithful, hence conservative.

*Needs:* §1.1.1; Mathlib `CategoryTheory.Bicategory.postcomp`, `CategoryTheory.Functor.FullyFaithful`.

**1.3.3.** Prove the characterization of invertible counits (Kerodon, Prop. 6.1.4.7, tag 02DL). For an adjunction
`(η, ε)` between `f` and `g` the following are equivalent: (1) `ε` is an isomorphism; (1′) the 1-morphism
`g ≫ f : D ⟶ D` is an equivalence of `ℬ`; (2) `η ▷ f` and `g ◁ η` are isomorphisms and postcomposition with `f`,
`(T ⟶ C) ⥤ (T ⟶ D)`, is essentially surjective for every object `T`; (2′) `g ◁ η` is an isomorphism and the composite
of postcomposition with `g` and with `f`, `(T ⟶ D) ⥤ (T ⟶ D)`, is essentially surjective for every `T`; (3)
postcomposition with `g`, `(T ⟶ D) ⥤ (T ⟶ C)`, is fully faithful for every `T`; (3′) postcomposition with `g`,
`(D ⟶ D) ⥤ (D ⟶ C)`, is fully faithful. Part of the target is the lemma it uses for (1′) ⇒ (1) (Kerodon,
Prop. 2.1.5.23, tag 02AQ, read in the opposite monoidal category): in a monoidal category, a comonoid object whose
underlying object is invertible has an invertible counit. The route: (1) ⇒ (1′) is immediate; (1′) ⇒ (1) because
`g ≫ f` is a comonoid of the monoidal category `D ⟶ D` with counit `ε`; (1) ⇒ (2) ⇒ (2′) ⇒ (3) as in Kerodon, using
§1.1.2 for (2′) ⇒ (3); (3) ⇒ (3′) is the case `T = D`; (3′) ⇒ (1) and (1) ⇒ (3) because the counit of the adjunction
of hom-categories `postcomp f ⊣ postcomp g` (Tau Ceti `Bicategory.Adjunction.postcomp`) at `d : T ⟶ D` is `d ◁ ε`
up to the associator and the right unitor (Tau Ceti `Bicategory.Adjunction.postcomp_counit_app`), so that it is
invertible exactly when postcomposition with `g` is fully faithful
(`CategoryTheory.Adjunction.counit_isIso_of_R_fully_faithful`, `CategoryTheory.Adjunction.fullyFaithfulROfIsIsoCounit`).

*Needs:* §1.1.2, §1.3.2; Tau Ceti `Bicategory.Adjunction.postcomp`, `Bicategory.Adjunction.postcomp_counit_app`;
Mathlib `CategoryTheory.Adjunction.counit_isIso_of_R_fully_faithful`,
`CategoryTheory.Adjunction.fullyFaithfulROfIsIsoCounit`, `CategoryTheory.Functor.FullyFaithful`.

### 1.4 Duality in monoidal categories

The monoidal statements are the case of §1.1 for the one-object bicategory of a monoidal category (Mathlib
`CategoryTheory.MonoidalSingleObj`; Kerodon, Rem. 6.1.6.2, tag 02E0), with the convention for duals fixed above.

**1.4.1.** Prove the recognition of evaluation maps (Kerodon, Prop. 6.1.6.5, tag 02E3; Def. 6.1.6.6, tag 02E4;
Variant 6.1.6.7, tag 02E5; Def. 6.1.6.8, tag 02E6; Def. 6.1.6.9, tag 02E7). Let `𝒞` be a monoidal category and
`ev : X ⊗ Y ⟶ 𝟙` a morphism. The following are equivalent: (1) for all objects `A`, `B` the map
`(A ⟶ Y ⊗ B) → (X ⊗ A ⟶ B)`, `φ ↦ (X ◁ φ) ≫ α⁻¹ ≫ (ev ▷ B) ≫ λ`, is bijective; (2) for all `A`, `B` the map
`(A ⟶ B ⊗ X) → (A ⊗ Y ⟶ B)` built in the same way from `ev` is bijective; (3) there is `coev : 𝟙 ⟶ Y ⊗ X` with
`(coev, ev)` a duality datum, that is an instance `ExactPairing Y X` with evaluation `ev`. The dual statement holds
for `coev : 𝟙 ⟶ Y ⊗ X` (Variant 6.1.6.7). An object `X` is right dualizable if it has a right dual in this sense and
left dualizable symmetrically (Def. 6.1.6.9); invertible objects are dualizable (Kerodon, Ex. 6.1.6.10, tag 02E8).
The route: (3) ⇒ (1), (2) is `tensorLeftHomEquiv` and `tensorRightHomEquiv`. In `MonoidalSingleObj 𝒞` composition
is the tensor product in the same order, so `ev` is a counit `g ≫ f ⟶ 𝟙` with `g = X` and `f = Y`; then (1) ⇒ (3)
is §1.1.3 (2) ⇒ (3) there, and (2) ⇒ (3) is §1.1.3 (1) ⇒ (3).

*Needs:* §1.1.3; Mathlib `CategoryTheory.MonoidalSingleObj`, `CategoryTheory.ExactPairing`,
`CategoryTheory.tensorLeftHomEquiv`, `CategoryTheory.tensorRightHomEquiv`.

**1.4.2.** Define weak duals and compare them with duals (Kerodon, Def. 6.1.6.13, tag 02EB; Rem. 6.1.6.14, tag 02EC;
Prop. 6.1.6.15, tag 02ED). A morphism `ev : X ⊗ Y ⟶ 𝟙` exhibits `Y` as a weak right dual of `X` if for every object
`W` the map `(W ⟶ Y) → (X ⊗ W ⟶ 𝟙)`, `φ ↦ (X ◁ φ) ≫ ev`, is bijective; it exhibits `X` as a weak left dual of `Y`
symmetrically. API: a weak right dual is unique up to unique isomorphism compatible with `ev` (Rem. 6.1.6.14). Prove:
if `ev` exhibits `Y` as a right dual of `X` (§1.4.1) it exhibits `Y` as a weak right dual, and the converse holds
when `X` is right dualizable; symmetrically for left duals. The route: the forward direction is §1.4.1 (1) with
`B = 𝟙`; for the converse compare with a right dual `(Y′, ev′)` through the unique `u : Y′ ⟶ Y` with
`ev′ = (X ◁ u) ≫ ev`, which is invertible by the universal property of both (Mathlib `rightDualIso` for the uniqueness
of right duals).

*Needs:* §1.4.1; Mathlib `CategoryTheory.rightDualIso`, `CategoryTheory.HasRightDual`.

**Checks.**
- The witness of the Conventions: `(A → −)` with the evaluation `ev` is a duality datum exhibiting `(− × A)` as its
  right dual in Kerodon's sense, an `ExactPairing (− × A) (A → −)`; reading Kerodon's convention as
  `ExactPairing (A → −) (− × A)` fails for `A = Bool`, since a left adjoint `Bool → −` would preserve the coproduct
  `Unit ⊔ Unit` (four elements against two).

### Examples

- For the partially ordered sets `ℤ ⊆ ℝ` the pair `(⌈−⌉, ι)` is an adjunction in `Cat` with unit `x ≤ ⌈x⌉`. For a
  monotone `g′ : ℤ → ℝ` with `x ≤ g′(⌈x⌉)` for every real `x`, §1.2.1 (1) gives `β : ι ≤ g′` (take `x = n`), and these
  inequalities are the unit of an adjunction `⌈−⌉ ⊣ g′` exactly when `g′ = ι`, the only monotone map isomorphic to `ι`
  in a poset; `g′(n) = n + 1` satisfies the inequality and is no right adjoint, since `1/2 ≤ g′(0) = 1` while
  `⌈1/2⌉ = 1 ≰ 0`.
- In a monoidal category with an invertible object `L` and inverse `L⁻¹`, the isomorphism `L ⊗ L⁻¹ ≅ 𝟙` is the
  evaluation of a duality datum (§1.4.1); in `Vect_k` a finite-dimensional space `V` and the pairing
  `V ⊗ V* → k` give `V*` as a right dual, and for `V` of infinite dimension the pairing exhibits `V*` as a weak right
  dual which is not a right dual (Kerodon, Exercise 6.1.6.12, tag 02EA; Warning 6.1.6.16, tag 02EE).

### Dependencies

This layer uses only Mathlib and Tau Ceti. §1.2 uses §1.1; §1.3 uses §1.1 and §1.2; §1.4 uses §1.1. Layer 2 uses
§1.1, §1.2 and §1.3 through the comparison with `h₂QCat`; Layer 4 uses §1.3.2 and §1.3.3; Layer 9 uses §1.3.3.

## Layer 2: Adjunctions of ∞-categories and the homotopy 2-category

This layer defines adjunctions of ∞-categories (§2.1) and identifies them with adjunctions in the homotopy
2-category `h₂QCat = SSet.QCat.bicategory` (§2.2.1), which carries the results of Layer 1 to ∞-categories: opposites,
composition, uniqueness, equivalences and the 2-functoriality of functor ∞-categories (§2.2). §2.3 compares an
adjunction with the induced adjunction of homotopy categories. Throughout, `C`, `D`, `E` are ∞-categories and
`F : C → D`, `G : D → C` functors.

### 2.1 Units and counits of adjunctions of ∞-categories

**2.1.1.** Define compatibility up to homotopy (Kerodon, Def. 6.2.1.1, tag 02EK; Rem. 6.2.1.5, tag 02EP). Natural
transformations `η : id_C → G ∘ F` (an edge of `Fun(C, C)`) and `ε : F ∘ G → id_D` (an edge of `Fun(D, D)`) are
compatible up to homotopy if (Z1) the identity of `F` is a composition, in `Fun(C, D)`, of `F η : F → F ∘ G ∘ F` with
`ε F : F ∘ G ∘ F → F`, and (Z2) the identity of `G` is a composition, in `Fun(D, C)`, of `η G` with `G ε`; that is,
there are 2-simplices of `Fun(C, D)` and `Fun(D, C)` with these boundaries. Here `F η` is the image of `η` under
postcomposition `Fun(C, C) → Fun(C, D)` with `F`, and `η G` its image under precomposition `Fun(C, C) → Fun(D, C)` with
`G`. Define `CompatibleUpToHomotopy F G η ε` for maps of simplicial sets `F : C → D`, `G : D → C` and 1-simplices
`η` of `Fun(C, C)` and `ε` of `Fun(D, D)`: the faces of `η` are the vertices of `id_C` and `G ∘ F`, those of `ε` the
vertices of `F ∘ G` and `id_D`, and there are 2-simplices of `Fun(C, D)` and `Fun(D, C)` with the boundaries (Z1)
and (Z2), whose third edges are the degenerate edges at `F` and at `G`. API: the condition depends only on the
homotopy classes `[η]`, `[ε]` (Kerodon, Rem. 6.2.1.6, tag 02EQ), and replacing `ε` by a homotopic transformation
preserves it.

*Needs:* Mathlib `CategoryTheory.MonoidalClosed.pre`, `CategoryTheory.ihom`, `SSet.Edge.CompStruct`; Tau Ceti
`SSet.ihomObj₀Equiv`, `SSet.HomotopyCategory.homMk_eq_homMk_iff`.

**2.1.2.** Define units, counits and adjoint functors (Kerodon, Def. 6.2.1.2, tag 02EL; Notation 6.2.1.3, tag 02EM).
`η` is the unit of an adjunction between `F` and `G` if some `ε` is compatible with it up to homotopy, and `ε` is the
counit of an adjunction if some `η` is; `F` is left adjoint to `G` (and `G` right adjoint to `F`) if some unit
`η : id_C → G ∘ F` exists. `LFun(C, D) ⊆ Fun(C, D)` is the full subcategory (`SSet.fullEnhancedSubcategory`) on the
functors admitting a right adjoint, and `RFun(D, C) ⊆ Fun(D, C)` the full subcategory on those admitting a left
adjoint. In Lean: `IsAdjunctionUnit F G η` says that some `ε` satisfies `CompatibleUpToHomotopy F G η ε`;
`IsLeftAdjointTo F G` that some `η` satisfies `IsAdjunctionUnit F G η`; `HasRightAdjoint F` and `HasLeftAdjoint G`
that some `G`, respectively some `F`, makes `IsLeftAdjointTo F G` hold; and `leftAdjointFunctors C D` and
`rightAdjointFunctors D C` are `LFun(C, D)` and `RFun(D, C)`. API:
- `F` is left adjoint to `G` if and only if some counit `ε : F ∘ G → id_D` exists;
- `LFun(C, D)` and `RFun(D, C)` are replete: a functor isomorphic in `Fun(C, D)` to a left adjoint is a left
  adjoint; this is proved in §2.2.2 (1), after the comparison with `h₂QCat`;
- opposites (Kerodon, Rem. 6.2.1.7, tag 02ER): `η` is a unit for `F` and `G` if and only if `ηᵒᵖ : Gᵒᵖ ∘ Fᵒᵖ → id`
  is a counit exhibiting `Gᵒᵖ` as left adjoint to `Fᵒᵖ`, through `Fun(C, D)ᵒᵖ ≅ Fun(Cᵒᵖ, Dᵒᵖ)`.

*Needs:* §2.1.1; Tau Ceti `SSet.fullEnhancedSubcategory`; Mathlib `SSet.opFunctor`.

**Checks.**
- The unit direction: for the nerves of `ℤ ⊆ ℝ`, `N(⌈−⌉)` is left adjoint to `N(ι)` with unit the edge
  `x ≤ ⌈x⌉` of `Fun(N(ℝ), N(ℝ))`, and `N(⌊−⌋)` is not left adjoint to `N(ι)`: the would-be unit `x ≤ ⌊x⌋` fails
  at `x = 1/2`.

### 2.2 Comparison with the homotopy 2-category

**2.2.1.** Prove the comparison with `h₂QCat` (Kerodon, Rem. 6.2.1.4, tag 02EN). For functors `F : C → D`,
`G : D → C` of ∞-categories and natural transformations `η : id_C → G ∘ F`, `ε : F ∘ G → id_D`, the pair `(η, ε)` is
compatible up to homotopy if and only if there is an adjunction `Bicategory.Adjunction F G` in
`SSet.QCat.bicategory` with unit `[η]` and counit `[ε]`. Hence `η` is the unit of an adjunction if and only if `[η]`
is the unit of an adjunction in `h₂QCat` (§1.1.1), and `F` admits a right adjoint if and only if
`Bicategory.IsLeftAdjoint F`. In Lean these are `compatibleUpToHomotopy_iff_exists_adjunction`, for `η` and `ε`
given as edges between the vertices of the functors and `[η] = twoMorphismOfEdge η`, and
`hasRightAdjoint_iff_isLeftAdjoint`. The route: the hom-categories of
`SSet.QCat.bicategory` are the homotopy categories `hFun(C, D)` and its whiskering is the composition
`Fun(D, E) × Fun(C, D) → Fun(C, E)` on homotopy classes (Part InfinityCategoryFoundations §7.9.1); a composition in
the sense of Def. 1.4.4.1 is an equality of composites in the homotopy category (Mathlib
`SSet.HomotopyCategory.homMk_comp_homMk` and its converse for ∞-categories, Tau Ceti
`SSet.HomotopyCategory.homMk_eq_homMk_iff`), and the unitors and associator of the strict bicategory are identities.

*Needs:* §2.1.1, §2.1.2; Part InfinityCategoryFoundations §7.9.1 (tags 02BZ, 02C0); Mathlib `SSet.QCat.bicategory`,
`SSet.QCat.strictBicategory`, `CategoryTheory.Bicategory.Adjunction`; Tau Ceti `SSet.QCat.homEquiv_eq_mk`,
`SSet.QCat.homotopyCategoryFunctor`, `SSet.HomotopyCategory.homMk_surjective`; Part InfinityCategoryFoundations §7.9.3
(tag 02C2) and Tau Ceti `Pseudofunctor.adjunctionEquiv` (used by the Check only).

**Checks.**
- For categories `𝒜`, `ℬ` and functors `F`, `G` between them, natural transformations `η`, `ε` form an adjunction
  in Mathlib's sense (`CategoryTheory.Adjunction`) if and only if `N(η)` and `N(ε)` are compatible up to homotopy
  (Kerodon, Ex. 6.2.1.9, tag 02ET): the nerve is a locally fully faithful strict pseudofunctor `Cat → h₂QCat` (Part
  InfinityCategoryFoundations §7.9.3, tag 02C2), so `Pseudofunctor.adjunctionEquiv` applies. For `ℤ ⊆ ℝ` it gives the
  adjunction `N(⌈−⌉) ⊣ N(ι)` from the adjunction of posets.

**2.2.2.** Prove the formal consequences (Kerodon, Rem. 6.2.1.6, tag 02EQ; Rem. 6.2.1.8, tag 02ES; Rem. 6.2.1.19,
tag 02F3). (1) If `ε` and `ε′` are both compatible with `η`, they are homotopic, and if `G` and `G′` are both right
adjoint to `F` they are isomorphic in `Fun(D, C)`. The unit condition is invariant under isomorphism: if `η` is a
unit for `F` and `G` and `α : F → F′`, `β : G → G′` are isomorphisms of `Fun(C, D)` and `Fun(D, C)`, the composite of
`η` with `β ∗ α : G ∘ F → G′ ∘ F′` is a unit for `F′` and `G′`; in particular `LFun(C, D)` and `RFun(D, C)` are
replete. (2) If `F ⊣ G` and `F′ ⊣ G′` with `F′ : D → E`, then `F′ ∘ F ⊣ G ∘ G′`, with unit and counit the
contractions of Kerodon Constr. 6.1.5.1 and 6.1.5.7. (3) Choosing a right adjoint `Fᴿ` for each left adjoint gives an
equivalence of homotopy categories `hLFun(C, D) ≃ hRFun(D, C)ᵒᵖ`. The route: §2.2.1 with §1.1.2 for (1), and with
the invariance of units under isomorphism of §1.1.1 (in `h₂QCat` and in its 1-cell opposite) for its invariance
clause; `Bicategory.Adjunction.comp` for (2), and §1.2.2 in `h₂QCat` for (3), whose hom-categories are `hFun(C, D)`;
the full subcategories `LFun(C, D)` have homotopy categories the full subcategories of `hFun(C, D)` on the left
adjoints.

*Needs:* §1.1.1, §1.1.2, §1.2.2, §2.1.2, §2.2.1; Mathlib `Bicategory.Adjunction.comp`, `Bicategory.conjugateIsoEquiv`.

**2.2.3.** Prove the comparison with homotopy inverses (Kerodon, Rem. 6.2.1.10, tag 02EU; Ex. 6.2.1.11, tag 02EV;
Rem. 6.2.1.12, tag 02EW). (1) If `F ⊣ G`, then `F` and `G` are simplicial homotopy inverses of one another in the
sense of Part InfinityCategoryFoundations §1.1 (tag 00U2); in particular they are homotopy equivalences of
simplicial sets. (2) If `F` is an equivalence of ∞-categories with homotopy inverse `G`, every isomorphism
`η : id_C → G ∘ F` of `Fun(C, C)` is the unit of an adjunction, so `G` is both a left and a right adjoint of `F`.
(3) A map of Kan complexes admits a right adjoint if and only if it is a homotopy equivalence. The route: (1) a
natural transformation is a map `C × Δ[1] → C`, which is a simplicial homotopy; (2) is §1.3.1 in `h₂QCat`, the
equivalences of `h₂QCat` being the equivalences of ∞-categories (Part InfinityCategoryFoundations §7.9.1, tag 01DY);
(3) combines (1) and (2) with Part InfinityCategoryFoundations §7.9.5 (tag 01E2).

*Needs:* §1.3.1, §2.2.1; Part InfinityCategoryFoundations §1.1 (tag 00U2), §7.9.1 (tag 01DY), §7.9.5 (tag 01E2);
Tau Ceti `SSet.QCat.IsCategoricalEquivalence`, `SSet.QCat.isCategoricalEquivalence_iff_exists_equivalence`.

**2.2.4.** Prove that functor ∞-categories carry adjunctions to adjunctions (Kerodon, Exercise 6.1.1.6, tag 02CM,
applied to the strict 2-functors `Fun(K, −)` and `Fun(−, E)` of `h₂QCat`). Let `(η, ε)` be compatible up to homotopy for
`F ⊣ G`. (1) For every simplicial set `K`, postcomposition gives an adjunction `F_* ⊣ G_*` between `Fun(K, C)` and
`Fun(K, D)`, with unit `η_*` and counit `ε_*`. (2) For every ∞-category `E`, precomposition with `G`,
`G^* : Fun(C, E) → Fun(D, E)`, is left adjoint to precomposition with `F`, `F^* : Fun(D, E) → Fun(C, E)`, with unit
`H ↦ H η : H → H ∘ G ∘ F` and counit `K ↦ K ε : K ∘ F ∘ G → K`. (3) Passing to opposites exchanges (1) and (2) for left
and right adjoints. The route: `Fun(K, −)` and `Fun(−, E)` are enriched functors of the `SSet`-enriched category of
∞-categories, hence strict 2-functors of `h₂QCat` (covariant, respectively contravariant on 1-morphisms and covariant on
2-morphisms), and a strict 2-functor carries adjunctions to adjunctions (`Pseudofunctor.mapAdjunction`, in the 1-cell
opposite for `Fun(−, E)`); conclude with §2.2.1. `Fun(K, C)` is an ∞-category for every simplicial set `K` (Part
InfinityCategoryFoundations §5.2).

*Needs:* §2.2.1; Part InfinityCategoryFoundations §5.2, §7.9.1 (tag 01HA); Mathlib
`Pseudofunctor.mapAdjunction`, `Bicategory.Opposite.bicategory`, `SSet.QCat.catEnrichedOrdinaryCategory`.

### 2.3 Homotopy categories and invertible loci

**2.3.1.** Prove that an adjunction restricts to an equivalence on its invertible loci (Kerodon, Prop. 6.2.1.13,
tag 02EX). Let `(η, ε)` be compatible up to homotopy, `C′ ⊆ C` the full subcategory on the objects `X` with `η_X`
an isomorphism and `D′ ⊆ D` the full subcategory on the objects `Y` with `ε_Y` an isomorphism. Then `F` and `G`
restrict to functors `C′ → D′` and `D′ → C′` which are homotopy inverse. The route (Kerodon's): (Z1) evaluated at
`X ∈ C′` gives `[ε_{F X}] ∘ [F(η_X)] = id` in `hD`, so `ε_{F X}` is a left homotopy inverse of the isomorphism
`F(η_X)`, hence its inverse and an isomorphism;
the restricted `η` and `ε` are isomorphisms vertexwise, hence natural isomorphisms (Part InfinityCategoryFoundations
§7.2, tag 01DK).

*Needs:* §2.1.1; Part InfinityCategoryFoundations §7.2 (tag 01DK), §7.3 (tag 01DY); Tau Ceti
`SSet.fullEnhancedSubcategory`.

**2.3.2.** Prove that units are detected on homotopy categories when a right adjoint exists (Kerodon,
Prop. 6.2.1.14, tag 02EY; Cor. 6.2.1.15, tag 02EZ). Let `F` admit a right adjoint, `G : D → C` any functor and
`η : id_C → G ∘ F`. Then `η` is the unit of an adjunction if and only if the induced natural transformation
`id_{hC} → hG ∘ hF` is the unit of an adjunction of homotopy categories (Mathlib `CategoryTheory.Adjunction`). In
particular, if `F ⊣ G`, then `hF ⊣ hG`. The route: the homotopy category is a strict 2-functor `h₂QCat → Cat`
(Tau Ceti `SSet.QCat.homotopyCategoryFunctor` on hom-categories) and carries adjunctions to adjunctions; for the
converse, write `η = η′ ≫ F ◁ γ` with `η′` the unit for a chosen right adjoint (§1.2.1); the image of `γ` in
`Fun(hD, hC)` is invertible, so `γ` is invertible vertexwise, hence an isomorphism of `Fun(D, C)` (Part
InfinityCategoryFoundations §7.2, tag 01DK), and §1.2.1 concludes.

*Needs:* §1.2.1, §2.2.1; Part InfinityCategoryFoundations §7.2 (tag 01DK), §7.9.4 (tag 01P0); Mathlib
`SSet.hoFunctor`, `Pseudofunctor.mapAdjunction`; Tau Ceti `SSet.QCat.homotopyCategoryFunctor`; §2.2.3 (used by the
Check only).

**Checks.**
- The hypothesis that `F` has a right adjoint cannot be dropped (Kerodon, Warning 6.2.1.16, tag 02F0): for an
  Eilenberg–MacLane Kan complex `X = K(ℤ, 2)` with a vertex `x`, the maps `F : Δ[0] → X` and `G : X → Δ[0]` induce
  equivalences of homotopy categories (`hX` is a groupoid with one isomorphism class and trivial automorphism groups,
  since `π₁(X, x) = 0`), so the identity is the unit of an adjunction `hF ⊣ hG`; but `F` is not left adjoint to `G`,
  since by §2.2.3 it would be a homotopy equivalence and `π₂(X, x) = ℤ ≠ 0`.

### Examples

- For a category `𝒜` with a terminal object `t`, the projection `N(𝒜) → Δ[0]` has the right adjoint `Δ[0] → N(𝒜)`
  choosing `t`; for `𝒜 = [1]`, `t = 1`, the unit is the edge `0 ≤ 1` at `0` and the identity at `1`.
- An equivalence `N(𝒜) → N(ℬ)` induced by an equivalence of categories has its quasi-inverse as left and right
  adjoint (§2.2.3).
- For the inclusion `ι : ℤ → ℝ`, `Fun(K, N(ℤ)) ⊆ Fun(K, N(ℝ))` has the left adjoint `N(⌈−⌉)_*` for every `K`
  (§2.2.4 (1)).

### Dependencies

Layer 1 (§1.1, §1.2, §1.3) through §2.2.1. Part InfinityCategoryFoundations: §1.1 (tag 00U2), §5.2, §7.2 (tag
01DK), §7.3, §7.9.1, §7.9.3, §7.9.4, §7.9.5. Mathlib `SSet.QCat.bicategory` and its enrichment; Tau Ceti's homotopy
category API for quasicategories.

## Layer 3: Adjunctions through morphism spaces

This layer reads a unit through the morphism spaces of Part InfinityCategoryFoundations Layer 10. Its converse
(§6.1.2) needs the correspondences of Layer 5.

### 3.1 The morphism-space equivalences of a unit

**3.1.1.** Prove that a unit induces homotopy equivalences of morphism spaces (Kerodon, Prop. 6.2.1.17, tag 02F1). Let
`η : id_C → G ∘ F` be the unit of an adjunction. For all objects `X` of `C` and `Y` of `D` the composite
`Hom_D(F X, Y) → Hom_C(G F X, G Y) → Hom_C(X, G Y)` of the action of `G` on morphism spaces with precomposition by
`[η_X]` is an isomorphism of `hKan`. Moreover, for any `η : id_C → G ∘ F`, the induced natural transformation
`id_{hC} → hG ∘ hF` is the unit of an adjunction of homotopy categories exactly when the maps of `π₀` of these
composites are bijective (Kerodon, the discussion before Prop. 6.2.1.17, through Variant 6.1.2.11). The route
(Kerodon's): an isomorphism of `hKan` is detected by `π₀ Fun(T, −)` for Kan complexes `T`; for the constant diagrams at
`F X` and `Y`, `Fun(T, Hom_D(F X, Y)) ≅ Hom_{Fun(T, D)}(F X, Y)` (Part InfinityCategoryFoundations §10.1.1, tag 01JA),
and under this identification the map is the right-adjunct map of §1.1.2 (1) in `h₂QCat` for `c` and `d` the constant
functors on `T`, a bijection by §2.2.1.

*Needs:* §1.1.2, §2.2.1; Part InfinityCategoryFoundations §10.1 (tags 01J5, 01JA, 01JD), §10.4 (tags 01PQ, 01TP);
Tau Ceti `SSet.mappingSpace`; Mathlib `SSet.KanComplex`.

**3.1.2.** Prove that right adjoints preserve truncated objects (Kerodon, Cor. 6.2.1.21, tag 06T9). If `G : D → C`
admits a left adjoint, then for every integer `n` it carries `n`-truncated objects of `D` (Part
InfinityCategoryFoundations §11.2, tag 05EC) to `n`-truncated objects of `C`. The route: `Hom_C(X, G Y)` is homotopy
equivalent to `Hom_D(F X, Y)` (§3.1.1), and `n`-truncatedness of Kan complexes (Part InfinityCategoryFoundations
§3.3.9, tag 054P) is invariant under homotopy equivalence (Part InfinityCategoryFoundations §3.3.10, tag 06QJ).

*Needs:* §3.1.1; Part InfinityCategoryFoundations §3.3.9 (tag 054P), §3.3.10 (tag 06QJ), §11.2 (tag 05EC).

### Examples

- For `ι : N(ℤ) → N(ℝ)` with left adjoint `N(⌈−⌉)`, the morphism spaces are empty or contractible, and §3.1.1 is
  the equivalence `⌈x⌉ ≤ n ⇔ x ≤ n`.
- In the ∞-category `𝒮` of spaces the truncation `π_{≤n}` is left adjoint to the inclusion of `n`-truncated spaces
  (§4.4.2), and §3.1.2 recovers that the inclusion preserves `n`-truncated objects.

### Dependencies

Layers 1 and 2 (§1.1.2, §2.2.1). Part InfinityCategoryFoundations §3.3, §10.1, §10.4, §11.2.

## Layer 4: Reflective subcategories

This layer characterizes the full subcategories whose inclusion has a left adjoint (§4.2.4) and the functors with a
fully faithful right adjoint (§4.3). The notion is defined pointwise, by reflections (§4.1); a functorial choice of
reflections is produced by a cocartesian fibration over `Δ[1]` (§4.2.2). Throughout, `C` is an ∞-category and
`C′ ⊆ C` a full subcategory, that is a `SSet.fullEnhancedSubcategory` of `C`.

### 4.1 Local equivalences and reflections

**4.1.1.** Define local and colocal equivalences (Kerodon, Def. 6.2.2.1, tag 05YR; Warning 6.2.2.2, tag 05YS). A
morphism `u : X → Y` of `C` is a `C′`-local equivalence if for every object `Z` of `C′` precomposition with `[u]`,
`Hom_C(Y, Z) → Hom_C(X, Z)`, is a homotopy equivalence; it is a `C′`-colocal equivalence if it is a
`C′ᵒᵖ`-local equivalence of `Cᵒᵖ`, that is postcomposition `Hom_C(W, X) → Hom_C(W, Y)` is a homotopy equivalence
for every `W` in `C′`. For `C′ = SSet.fullEnhancedSubcategory P`, `IsLocalEquivalence P u` says that
`precompMappingSpace u Z` is a weak homotopy equivalence for every `Z` with `P Z`, and `IsColocalEquivalence P u`
that Tau Ceti's postcomposition `SSet.rightMappingSpace.postcomp W u` is one for every `W` with `P W`. API:
- isomorphisms are local equivalences, and a local equivalence between objects of `C′` is an isomorphism (Kerodon,
  Rem. 6.2.2.4, tag 05YU);
- two-out-of-three: in a 2-simplex with edges `u`, `v`, `w = v ∘ u`, if two of them are local equivalences, so is
  the third (Kerodon, Rem. 6.2.2.5, tag 05YV);
- the property depends only on the homotopy class of `u`, and is invariant under equivalences of ∞-categories
  carrying `C′` to a full subcategory with the same replete closure.

*Needs:* Part InfinityCategoryFoundations §10.1 (tag 01J5), §10.4 (tags 01PQ, 01TP), §7.2 (tag 01H3); Tau Ceti
`SSet.fullEnhancedSubcategory`, `SSet.mappingSpace`.

**Checks.**
- For `ℤ ⊆ ℝ`, the morphism `1/2 ≤ 1` is a `ℤ`-local equivalence (`⌈1/2⌉ = ⌈1⌉`) and not a `ℤ`-colocal equivalence
  (`⌊1/2⌋ = 0 ≠ 1 = ⌊1⌋`): the two notions differ, and a definition symmetric in the two variances is wrong.

**4.1.2.** Define reflections and reflective subcategories (Kerodon, Def. 6.2.2.6, tag 02F6; Rem. 6.2.2.7, tag 02F7).
A morphism `u : X → Y` exhibits `Y` as a `C′`-reflection of `X` if `Y` lies in `C′` and `u` is a `C′`-local
equivalence; `u` exhibits `X` as a `C′`-coreflection of `Y` if `X` lies in `C′` and `u` is a `C′`-colocal
equivalence. `C′` is reflective if every object of `C` has a `C′`-reflection, coreflective if every object has a
`C′`-coreflection; in Lean, `IsReflective P` and `IsCoreflective P` for `C′ = SSet.fullEnhancedSubcategory P`. API:
- `C′ ⊆ C` is reflective if and only if `C′ᵒᵖ ⊆ Cᵒᵖ` is coreflective (Rem. 6.2.2.7);
- a reflection is unique up to isomorphism: if `u : X → Y` is a reflection and `w : X → Z` with `Z` in `C′`, then
  `w ≃ v ∘ u` for a morphism `v : Y → Z` unique up to homotopy, and `v` is an isomorphism exactly when `w` is a
  reflection (Kerodon, Rem. 6.2.2.8, tag 02F8);
- for `X` in `C′`, `u : X → Y` exhibits `Y` as a `C′`-reflection of `X` if and only if `u` is an isomorphism and `Y`
  lies in `C′`; dually for coreflections of an object of `C′` (Kerodon, Ex. 6.2.2.9, tag 02F9, where the condition
  on `Y`, part of the definition, is left implicit; it is automatic when `C′` is replete);
- if `C` has a final object, the full subcategory of final objects is reflective and every morphism is a local
  equivalence for it (Kerodon, Ex. 6.2.2.10, tag 02SS).

*Needs:* §4.1.1; Part InfinityCategoryFoundations §10.1 (tags 01JB, 01JD), §11.3 (tag 02HM).

**Checks.**
- `ℚ ⊆ ℝ` is not reflective: a reflection of `√2` would be a least rational number `≥ √2`. `ℤ ⊆ ℝ` is reflective
  with reflection `x ≤ ⌈x⌉`, and coreflective with coreflection `⌊x⌋ ≤ x`.
- The condition on the target of a reflection is needed when `C′` is not replete: for `C` the nerve of the groupoid
  with two isomorphic objects `a`, `b` and one morphism between any two objects, and `C′ = {a}`, the isomorphism
  `a → b` is a `C′`-local equivalence but does not exhibit `b` as a `C′`-reflection of `a`, since `b ∉ C′`; the
  identity of `a` does.

**4.1.3.** Prove the lifting criterion for local equivalences (Kerodon, Prop. 6.2.2.15, tag 03XA). For a morphism
`f : X → Y` of `C` the following are equivalent: (1) `f` is a `C′`-local equivalence; (2) for every `Z` in `C′` the
restriction map `C_{f/} ×_C {Z} → C_{X/} ×_C {Z}` is a homotopy equivalence of Kan complexes; (3) the restriction
map `C_{f/} ×_C C′ → C_{X/} ×_C C′` is an equivalence of ∞-categories; (4) that map is a trivial Kan fibration; (5)
for `n ≥ 2` every map `Λ[n, 0] → C` carrying the initial edge to `f` and the vertices `i ≥ 2` into `C′` extends to
`Δ[n]`. Here `C_{f/}` is Tau Ceti's `SSet.coslice` of `f : Δ[1] → C`. The route (Kerodon's): (1) ⇔ (2) is the
description of precomposition through coslices (Part InfinityCategoryFoundations §10.4.9, tag 02LL); (2) ⇔ (3) is the
fiberwise criterion for equivalences of left fibrations (Part CartesianFibrations §2.3, tags 0285, 028C); the map is
a left fibration (Part InfinityCategoryFoundations §5.6, tag 018K), hence an isofibration, so (3) ⇔ (4) (Part
InfinityCategoryFoundations §7.6, tag 01G7); (4) ⇔ (5) unwinds the join–slice adjunction.

*Needs:* §4.1.1; Part InfinityCategoryFoundations §5.6 (tag 018K), §7.6 (tag 01G7), §10.4.9 (tag 02LL); Part
CartesianFibrations §2.3 (tags 0285, 028C); Tau Ceti `SSet.coslice`, `SSet.coslice.restrictionMap`.

**4.1.4.** Prove that reflections lift to slices (Kerodon, Cor. 6.2.2.16, tag 04JD; Cor. 6.2.2.17, tag 04JE). Let
`q : K → C′` be a diagram. (1) A morphism of `C_{/q}` whose image in `C` is a `C′`-local equivalence is a
`C′_{/q}`-local equivalence of `C_{/q}`. (2) If `C′` is reflective in `C`, then `C′_{/q}` is reflective in `C_{/q}`.
The route: by §4.1.3 (4), slices of the trivial Kan fibration of §4.1.3 are trivial Kan fibrations (Part
InfinityCategoryFoundations §5.6, tag 01NT); for (2) lift a reflection through the same trivial Kan fibration.

*Needs:* §4.1.3; Part InfinityCategoryFoundations §5.6 (tag 01NT); Tau Ceti `SSet.slice`.

### 4.2 Reflection functors and left adjoints of inclusions

**4.2.1.** Define reflection functors (Kerodon, Def. 6.2.2.19, tag 02FB; Rem. 6.2.2.20, tag 02FC; Rem. 6.2.2.21,
tag 05YW). For a functor `L : C → C` and a natural transformation `η : id_C → L`, `η` exhibits `L` as a
`C′`-reflection functor if every `η_X` exhibits `L(X)` as a `C′`-reflection of `X`; dually for coreflection functors
`ε : L → id_C`. API: such an `L` factors through `C′`; a morphism `f` of `C` is a `C′`-local equivalence if and only
if `L(f)` is an isomorphism (Rem. 6.2.2.21), by the commutative square formed by `η` on `f` and two-out-of-three
(§4.1.1).

*Needs:* §4.1.1, §4.1.2; Part InfinityCategoryFoundations §7.2 (tag 01DK).

**4.2.2.** Prove the existence of reflection functors (Kerodon, Lemma 6.2.2.22, tag 02FD). `C′` is reflective if and
only if there are a functor `L : C → C′` and `η : id_C → L` exhibiting `L` as a `C′`-reflection functor. The route
(Kerodon's): let `E ⊆ C × Δ[1]` be the full subcategory on the objects `(X, i)` with `X ∈ C′` when `i = 1`; an edge
`(X, 0) → (Y, 1)` of `E` is cocartesian over `Δ[1]` exactly when it exhibits `Y` as a reflection of `X` (Part
CartesianFibrations §1.2.3, tag 01TQ), so `E → Δ[1]` is a cocartesian fibration if `C′` is reflective, and a
covariant transport functor along `0 → 1` with its witness gives `L` and `η` (Part CartesianFibrations §3.1.6, tag
01VS).

*Needs:* §4.2.1; Part CartesianFibrations §1.2.3 (tag 01TQ), §1.3.1 (tag 01UA), §3.1.3 (tag 019N), §3.1.6 (tag 01VS).

**4.2.3.** Prove the comparison of reflection functors with left adjoints (Kerodon, Prop. 6.2.2.23, tag 02FE; HTT,
Prop. 5.2.7.4, p. 365). Let `ι : C′ → C` be the inclusion, `L : C → C′` a functor and `η : id_C → ι ∘ L`. The
following are equivalent: (1) `η` is the unit of an adjunction `L ⊣ ι`; (2) `η` exhibits `L` as a `C′`-reflection
functor; (3) for every `X` the morphism `L(η_X)` is an isomorphism of `C′`, and `η_X` is an isomorphism for `X` in
`C′`. Moreover, if they hold, every counit `ε : L ∘ ι → id_{C′}` compatible with `η` is an isomorphism of
`Fun(C′, C′)`. The route (Kerodon's): (1) ⇒ (2) by §3.1.1; (2) ⇒ (3) by the naturality square of `η` on `η_X` and the
bijections of `π₀` of morphism spaces; (3) ⇒ (1) because the whiskerings `L η` and `η ι` are then isomorphisms
vertexwise, hence isomorphisms (Part InfinityCategoryFoundations §7.2, tag 01DK), and `ι` is fully faithful, so
§1.3.2 applies in `h₂QCat`.

*Needs:* §1.3.2, §2.2.1, §3.1.1, §4.2.1; Part InfinityCategoryFoundations §7.2 (tag 01DK), §10.1 (tag 01JD), §12.1
(tag 01JH); Tau Ceti `SSet.IsFullyFaithful`.

**4.2.4.** Prove that the reflective subcategories are those with a left adjoint inclusion (Kerodon, Prop. 6.2.2.18,
tag 02FA; HTT, Prop. 5.2.7.8, p. 367). The inclusion `ι : C′ → C` admits a left adjoint if and only if `C′` is
reflective, and a right adjoint if and only if `C′` is coreflective. In Lean these are
`hasLeftAdjoint_ι_iff_isReflective` and `hasRightAdjoint_ι_iff_isCoreflective`, for
`C′ = SSet.fullEnhancedSubcategory P` with its inclusion `SSet.Subcomplex.ι`. The route: §4.2.3 and §4.2.2; the
coreflective case by passing to opposites (§2.1.2).

*Needs:* §2.1.2, §4.2.2, §4.2.3.

### 4.3 Fully faithful adjoints

**4.3.1.** Prove the characterizations of a fully faithful right adjoint (Kerodon, Cor. 6.2.2.25, tag 02FF; Rem.
6.2.2.26, tag 04JF). For `G : D → C` the following are equivalent: (1) `G` is fully faithful and its essential
image is reflective; (2) `G` is fully faithful and admits a left adjoint `F`; (3) there are `F : C → D` and a
natural isomorphism `ε : F ∘ G → id_D` which is the counit of an adjunction; (4) `G` admits a left adjoint `F` with
`F ∘ G` an equivalence of ∞-categories. If `η` is the unit of such an adjunction, an object `X` of `C` lies in the
essential image of `G` if and only if `η_X` is an isomorphism (Rem. 6.2.2.26). The route (Kerodon's): a fully
faithful functor is an equivalence onto its essential image (Part InfinityCategoryFoundations §12.3, tag 01K0), so
(1) ⇔ (2) is §4.2.4; (2) ⇒ (3) is the last clause of §4.2.3; (3) ⇒ (2) by §2.3.1; (3) ⇔ (4) is §1.3.3 (1) ⇔ (1′) in
`h₂QCat`.

*Needs:* §1.3.3, §2.2.1, §2.3.1, §4.2.3, §4.2.4; Part InfinityCategoryFoundations §12.1 (tags 01JH, 06S2), §12.3 (tag
01K0).

**4.3.2.** Prove the recognition of equivalences by conservative functors (Kerodon, Cor. 6.2.2.27, tag 03UZ).
`F : C → D` is an equivalence of ∞-categories if and only if it is conservative and admits a fully faithful right
adjoint. The route: by §4.3.1 choose a counit isomorphism `ε`; (Z1) shows that `F(η_X)` is an isomorphism for every
`X`, hence `η_X` is, hence `η` is a natural isomorphism (Part InfinityCategoryFoundations §7.2, tag 01DK).

*Needs:* §4.3.1; Part InfinityCategoryFoundations §7.2 (tag 01DK), §12.1.7 (tag 01JN).

**4.3.3.** Prove the recognition of reflection functors (Kerodon, Cor. 6.2.2.28, tag 02FG; Exercise 6.2.2.29, tag 02FH;
HTT, Prop. 5.2.7.4, p. 365). For `L : C → C` and `η : id_C → L` the following are equivalent: (1) for every `X` the
morphisms `L(η_X)` and `η_{L X}` are isomorphisms; (2) there is a full subcategory `C′ ⊆ C` for which `η` exhibits
`L` as a `C′`-reflection functor. Then `C′` can be taken to be the replete full subcategory of objects isomorphic to
some `L(X)`, and it is the only replete such subcategory. The route: (2) ⇒ (1) is §4.2.3; for (1) ⇒ (2) take that
`C′` and apply §4.2.3 (3) ⇒ (2).

*Needs:* §4.2.3; Part InfinityCategoryFoundations §7.2 (tag 01H3).

**Checks.**
- For `ℝ` and `L = ⌈−⌉` with `η : x ≤ ⌈x⌉`, condition (1) holds and `C′ = ℤ`; for `L(x) = x + 1` with `η : x ≤ x + 1`,
  `η_{L X}` is not an isomorphism, and indeed no full subcategory has `x ↦ x + 1` as reflection functor.

### 4.4 Reflective subcategories of spaces and of ∞-categories

**4.4.1.** Prove that `𝒮` is reflective and coreflective in `QC` (Kerodon, Ex. 6.2.2.3, tag 05YT; Ex. 6.2.2.11, tag
02ST; Ex. 6.2.2.24, tag 02SU). Regard the ∞-category of spaces `𝒮` as the full subcategory of `QC` (Part Straightening
§3.1) on the Kan complexes. A functor `F : C → D` of small ∞-categories is an `𝒮`-local equivalence of `QC` if and
only if it is a weak homotopy equivalence of simplicial sets, and an `𝒮`-colocal equivalence if and only if
`C^≃ → D^≃` is a homotopy equivalence. Consequently `C → Ex^∞(C)` exhibits `Ex^∞(C)` as an `𝒮`-reflection of `C`, the
inclusion `C^≃ ⊆ C` exhibits `C^≃` as an `𝒮`-coreflection, and the inclusion `𝒮 ⊆ QC` has both a left and a right
adjoint. The route: the morphism spaces of `QC` are the cores `Fun(C, D)^≃` (Part Straightening §3.1, tags 020D,
020F); for a Kan complex `X`, `Fun(D, X)^≃ = Fun(D, X)` and `Fun(X, C)^≃ = Fun(X, C^≃)` (Part
InfinityCategoryFoundations §7.2.13, tag 01DA, whose form on vertices is Tau Ceti `SSet.coreHomEquiv`); then the
definition of weak homotopy equivalence (Tau Ceti
`SSet.IsWeakHomotopyEquivalence`) and `C → Ex^∞(C)`, a weak homotopy equivalence into a Kan complex (ModelCategoryTheory,
Part KanQuillen §2.2.2, §2.2.3; Kerodon, Prop. 3.3.6.7, tag 00ZH).

*Needs:* §4.1.1, §4.1.2, §4.2.4; Part Straightening §3.1 (tags 0209, 020D, 020F); Part InfinityCategoryFoundations
§7.2.13 (tag 01DA); ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3; Tau Ceti `SSet.coreHomEquiv`,
`SSet.IsWeakHomotopyEquivalence`, `SSet.core`.

**4.4.2.** Prove that truncations are reflections (Kerodon, Ex. 6.2.2.12, tag 05Q6; Variant 6.2.2.13, tag 05Q7). (1)
For a map of Kan complexes `f : X → Y` and an integer `n`, `f` exhibits `Y` as an `n`-truncation of `X` (`Y`
`n`-truncated and `f` `(n + 1)`-connective) if and only if it exhibits `Y` as an `𝒮_{≤n}`-reflection of `X` in `𝒮`, where
`𝒮_{≤n}` is the full subcategory of `n`-truncated Kan complexes; so `𝒮_{≤n}` is reflective. (2) For `n ≥ −1` a
functor `C → D` of small ∞-categories exhibits `D` as a local `(n − 1)`-truncation of `C` if and only if it exhibits
`D` as a `QC_{≤n}`-reflection of `C` in `QC`, where `QC_{≤n}` is the full subcategory of locally `(n − 1)`-truncated
∞-categories; so `QC_{≤n}` is reflective, with reflections `C → h_{≤n}(C)`. The route: the characterization of
`n`-truncations by mapping into truncated Kan complexes (Part InfinityCategoryFoundations §3.3.19, tag 055H) for (1), and
of local `(n − 1)`-truncations by their universal property (Part InfinityCategoryFoundations §12.3, tag 058M; §13.1,
tags 058S, 059P) for (2), each read through the morphism spaces of `𝒮` and `QC` (Part InfinityCategoryFoundations
§10.5, tag 01LE; Part Straightening §3.1).

*Needs:* §4.1.2; Part InfinityCategoryFoundations §3.3.19 (tag 055H), §10.5 (tag 01LE), §12.3 (tag 058M), §13.1 (tags
058S, 059P); Part Straightening §3.1 (tags 020D, 020F).

### Examples

- `ℤ ⊆ ℝ` is reflective and coreflective; `ℚ ⊆ ℝ` is neither (§4.1.2 Checks).
- The full subcategory `{1} ⊆ N([1])` is reflective with reflection functor the constant functor at `1` and unit
  `0 ≤ 1`; `{0} ⊆ N([1])` is coreflective. The inclusion of `{1}` is fully faithful with left adjoint the constant
  functor, and the counit is the identity (§4.3.1 (3)).
- The full subcategory of final objects of an ∞-category with a final object is reflective (§4.1.2).

### Dependencies

Layers 1–3 (§1.3.2, §1.3.3, §2.1.2, §2.2.1, §2.3.1, §3.1.1). Part InfinityCategoryFoundations §3.3, §5.6, §7.2, §7.6,
§10.1, §10.4, §10.5, §11.3, §12.1, §12.3, §13.1. Part CartesianFibrations §1.2.3, §1.3.1, §2.3, §3.1.3, §3.1.6.
Part Straightening §3.1. ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3.

## Layer 5: Correspondences

An adjunction between ∞-categories is presented by a fibration over `Δ[1]` that is both cartesian and cocartesian:
the covariant transport is the left adjoint and the contravariant transport the right adjoint. This is HTT's
definition of an adjunction (HTT, Def. 5.2.2.1, p. 340), here a theorem (§5.1.3). Over an arbitrary base it becomes
the statement that a cocartesian fibration with right adjoint transports is cartesian (§5.2.2), which rests on the
comparison of locally cartesian and cartesian edges in a cocartesian fibration (§5.2.1).

### 5.1 Fibrations over `Δ[1]`

**5.1.1.** Prove that the fibers of a fibration over `Δ[1]` are reflective and coreflective (Kerodon, Lemma 6.2.5.1,
tag 02FK; Cor. 6.2.5.2, tag 02FL; Rem. 6.2.5.3, tag 02FM). Let `U : E → Δ[1]` be a functor of ∞-categories with fibers
`E₀`, `E₁`. (1) A morphism `f : X → Y` exhibits `X` as an `E₀`-coreflection of `Y` if and only if `X ∈ E₀` and `f` is
`U`-cartesian; it exhibits `Y` as an `E₁`-reflection of `X` if and only if `Y ∈ E₁` and `f` is `U`-cocartesian. (2)
`U` is a cartesian fibration if and only if `E₀ ⊆ E` is coreflective, and a cocartesian fibration if and only if
`E₁ ⊆ E` is reflective. (3) If `U` is a cocartesian fibration and `η : id_E → L` exhibits `L : E → E₁` as an
`E₁`-reflection functor, the restriction of `η` to `E₀` witnesses `L|_{E₀}` as given by covariant transport along
`0 → 1`; dually for cartesian fibrations, coreflections and contravariant transport. The route: (1) is the criterion
of Part CartesianFibrations §1.2.3 (tag 01TQ) for the poset `[1]`, the morphism spaces into the other fiber being
empty; (2) and (3) follow with §4.2.2.

*Needs:* §4.1.2, §4.2.1, §4.2.2; Part CartesianFibrations §1.2.3 (tag 01TQ), §1.3.1 (tag 01UA), §3.1.3 (tag 019N),
§3.1.8 (tag 01VN).

**5.1.2.** Prove that transport along a bicartesian fibration over `Δ[1]` is adjoint (Kerodon, Prop. 6.2.5.4, tag
02FN; in HTT it is the definition of an adjunction, Def. 5.2.2.1, read with the correspondence associated to a
functor, Rem. 5.2.1.6, p. 340). Let `U : E → Δ[1]` be a cocartesian fibration of ∞-categories and `F : E₀ → E₁` a
functor given by covariant transport along `0 → 1`. Then `F` admits a right adjoint if and only if `U` is a cartesian
fibration, and then every functor given by contravariant transport along `0 → 1` is a right adjoint of `F`. The route
(Kerodon's): if `U` is also cartesian, `F` is isomorphic to `L ∘ ι₀` with `L ⊣ ι₁` (§5.1.1, §4.2.3), and `ι₀` has the
right adjoint `L′` (the `E₀`-coreflection functor), so `F` has the right adjoint `L′ ∘ ι₁` (§2.2.2 (2)), a
contravariant transport functor (§5.1.1 (3)); a functor isomorphic to a right adjoint is one (§2.2.2 (1)), and any two
contravariant transport functors are isomorphic (Part CartesianFibrations §3.1.9, tag 019X). Conversely, given a
counit `ε`, the composite `G(Z) → F(G(Z)) → Z` of the cocartesian edge at `G(Z)` with `ε_Z` is `U`-cartesian, by
§3.1.1 and the criterion of Part CartesianFibrations §1.2.3.

*Needs:* §2.1.2, §2.2.2, §3.1.1, §4.2.3, §5.1.1; Part CartesianFibrations §1.2.3 (tag 01TQ), §3.1.6 (tag 01VS), §3.1.9
(tag 019X).

**5.1.3.** Prove that adjunctions are bicartesian fibrations over `Δ[1]` (HTT, Def. 5.2.2.1, p. 340; Prop. 5.2.2.8, p.
343; Kerodon, Prop. 6.2.5.4, tag 02FN, with Part CartesianFibrations §3.2). For functors `F : C → D` and `G : D → C` of
∞-categories the following are equivalent: (1) `F` is left adjoint to `G`; (2) there are a cartesian and cocartesian
fibration `U : M → Δ[1]`, equivalences of ∞-categories `i₀ : C → M₀` and `i₁ : D → M₁`, and maps `h : C × Δ[1] → M`,
`h′ : D × Δ[1] → M` over `Δ[1]` with `h|_{C × {0}} = i₀`, `h|_{C × {1}} = i₁ ∘ F`, every edge `h|_{{c} × Δ[1]}`
`U`-cocartesian, `h′|_{D × {1}} = i₁`, `h′|_{D × {0}} = i₀ ∘ G` and every edge `h′|_{{d} × Δ[1]}` `U`-cartesian. In (2)
the fibration can be taken to be the relative join `C ⋆_D D` along `F` and `id_D`, with `i₀`, `i₁` the inclusions; any
two such fibrations are equivalent over `Δ[1]` compatibly with `i₀` and `i₁`. In Lean,
`isLeftAdjointTo_iff_exists_bicartesianFibration` states (1) ⇔ (2), with `M₀` and `M₁` the fibers (Tau Ceti
`SSet.fiber`) of `U` over the two vertices of `Δ[1]` and `i₀`, `i₁` categorical equivalences in the sense of Tau Ceti's
`SSet.QCat.IsCategoricalEquivalence`; the clauses on the relative join and on uniqueness stay in this section, the
pinned libraries having no relative join. The route: (1) ⇒ (2): the relative join is a cocartesian fibration with
covariant transport `F` (Part CartesianFibrations §3.2.10, tag 024J), hence cartesian by §5.1.2, and its contravariant
transport is isomorphic to `G` by §5.1.2 and §2.2.2 (1), so a witness `h′` exists (Part CartesianFibrations §3.1.9, tag
019X). (2) ⇒ (1): transport `F` and `G` along the equivalences `i₀`, `i₁` and apply §5.1.2 and §2.2.3 (2), §2.2.2 (2).
The uniqueness is Part CartesianFibrations §3.2.15 (tag 024P).

*Needs:* §2.2.2, §2.2.3, §5.1.2; Part CartesianFibrations §3.1.6 (tag 01VS), §3.1.9 (tag 019X), §3.2.1 (tag 0242),
§3.2.10 (tag 024J), §3.2.15 (tag 024P); Tau Ceti `SSet.CartesianFibration`, `SSet.CoCartesianFibration`,
`SSet.CoCartesianTransport`.

**Checks.**
- For `⌈−⌉ ⊣ ι` between `ℝ` and `ℤ`, the relative join is the nerve of the poset `ℝ ⊔ ℤ` with `x ≤ n` for `x ∈ ℝ`,
  `n ∈ ℤ` exactly when `x ≤ n`; the cocartesian lift of `x` is `x ≤ ⌈x⌉` and the cartesian lift of `n` is `n ≤ n`,
  recovering `⌈−⌉` and `ι` as the two transports. For the functor `{1} : Δ[0] → Δ[1]`, which has no right adjoint, the
  relative join is `Δ[0] ⋆_{Δ[1]} Δ[1]`, the poset `{a, 0, 1}` with `0 ≤ 1` and `a ≤ 1`, `a` and `0` incomparable, and
  `0` has no cartesian lift.

### 5.2 Fibrations over an arbitrary base

**5.2.1.** Prove that locally cartesian edges of a cocartesian fibration are cartesian (Kerodon, Lemma 6.2.5.6, tag
05Q8). Let `U : E → C` be a cocartesian fibration of simplicial sets and `g : Y → Z` an edge of `E`. Then `g` is
`U`-cartesian if and only if it is locally `U`-cartesian. This is the statement Part CartesianFibrations assigns to
this Part. The route (Kerodon's): reduce to `C = Δ[n]` (Part CartesianFibrations §1.1.4, tag 01TE); for `X` over
`i ≤ U(Y)` choose a cocartesian edge `f : X → X′` into the fiber over `U(Y)`; precomposition with `[f]` identifies
`Hom_E(X′, −)` with `Hom_E(X, −)` on the targets `Y`, `Z` (Part CartesianFibrations §1.2.3, tag 01TQ), and the
morphism-space criterion for locally cartesian edges (Part CartesianFibrations §1.2.12, tag 01U8) gives the
criterion for cartesian edges (Part CartesianFibrations §1.2.1, tag 01TL).

*Needs:* Part CartesianFibrations §1.1.4 (tag 01TE), §1.2.1 (tag 01TL), §1.2.3 (tag 01TQ), §1.2.7 (tag 01TX), §1.2.12
(tag 01U8), §1.3.1 (tag 01UA).

**Checks.**
- The hypothesis that `U` be cocartesian cannot be dropped: for the poset `{x, y, z}` with `x < z`, `y < z` over
  `[2]` by `x ↦ 0`, `y ↦ 1`, `z ↦ 2`, the nerve is an inner fibration over `Δ[2]`, the edge `y → z` is locally
  cartesian (over `{1 < 2}` the fibers are points), and it is not cartesian: `Hom(x, y)` is empty while
  `Hom(x, z) ×_{Hom(0, 2)} Hom(0, 1)` is a point. This `U` is not cocartesian, `x` having no lift of `0 → 1`.

**5.2.2.** Prove that cocartesian fibrations with right adjoint transport are cartesian (Kerodon, Cor. 6.2.5.5, tag
06MB; Prop. 6.2.5.7, tag 02FP). Let `U : E → C` be an inner fibration of simplicial sets. (1) `U` is a locally
cocartesian fibration whose covariant transport functors `e_! : E_C → E_{C′}` all admit right adjoints if and only if
it is a locally cartesian fibration whose contravariant transport functors `e^* : E_{C′} → E_C` all admit left
adjoints. (2) The same holds for cocartesian and cartesian fibrations, without "locally" on either side. (3) In
either case `e_! ⊣ e^*` for every edge `e : C → C′`. The route: (1) reduces to `C = Δ[1]` (Part CartesianFibrations
§2.1.1, tag 01UX), where it is §5.1.2 and its dual; for (2), by §5.2.1 every locally cartesian edge of a cocartesian
fibration is cartesian, so such a `U` is cartesian exactly when it is locally cartesian, and dually.

*Needs:* §5.1.2, §5.2.1; Part CartesianFibrations §2.1.1 (tag 01UX), §3.1.3 (tag 019N), §3.1.8 (tag 01VN).

### Examples

- The projection `N([1] × [1]) → N([1])` onto the second factor is a cartesian and cocartesian fibration with both
  transports the identity, which is self-adjoint (§5.1.2).
- For `G` a group, the projection `N(BG) × Δ[1] → Δ[1]` is bicartesian; its transports are the identity of `N(BG)`.

### Dependencies

Layers 2–4 (§2.1.2, §2.2.2, §2.2.3, §3.1.1, §4.1.2, §4.2.1–§4.2.3). Part CartesianFibrations §1.1.4, §1.2, §1.3.1,
§2.1.1, §3.1, §3.2.

## Layer 6: Local existence and the space of adjoints

This layer proves the pointwise existence criterion for adjoints (§6.1), with the converse of §3.1.1, and the
uniqueness of adjoints up to a contractible space of choices (§6.2). The contractibility rests on one observation:
a unit is an initial object of the ∞-category of pairs `(G, η)` (§6.2.1), and initial objects form a contractible Kan
complex.

### 6.1 Pointwise existence

**6.1.1.** Prove the local existence criterion (Kerodon, Prop. 6.2.6.1, tag 02FV). `G : D → C` admits a left adjoint
if and only if for every object `X` of `C` there are an object `Y` of `D` and `u : X → G(Y)` such that for every `Z`
the composite `Hom_D(Y, Z) → Hom_C(G Y, G Z) → Hom_C(X, G Z)` is a homotopy equivalence. Dually, `F : C → D` admits a
right adjoint if and only if for every object `Y` of `D` there are `X` in `C` and `v : F(X) → Y` such that every
composite `Hom_C(Z, X) → Hom_D(F Z, F X) → Hom_D(F Z, Y)` is a homotopy equivalence. The route (Kerodon's): the
relative join `C ⋆_C D` along `id_C` and `G` is a cartesian fibration over `Δ[1]` with contravariant transport `G`
(Part CartesianFibrations §3.2.11, tag 024K); `u` is an edge from `X` to `Y` there, cocartesian exactly under the
stated condition (Part CartesianFibrations §1.2.3, tag 01TQ, with §3.2.7, tag 024F, for the morphism spaces); so the
condition makes the fibration cocartesian, and §5.1.2 applies. Necessity is §3.1.1. The dual form follows by passing
to opposites (§2.1.2).

*Needs:* §2.1.2, §3.1.1, §5.1.2; Part CartesianFibrations §1.2.3 (tag 01TQ), §3.2.7 (tag 024F), §3.2.11 (tag 024K).

**6.1.2.** Prove the morphism-space characterization of units (Kerodon, Cor. 6.2.6.5, tag 02FX; HTT, Prop. 5.2.2.8,
p. 343). For `F : C → D`, `G : D → C` and `η : id_C → G ∘ F` the following are equivalent: (1) `η` is the unit of an
adjunction; (2) for all `X` in `C` and `Y` in `D` the composite `Hom_D(F X, Y) → Hom_C(X, G Y)` of §3.1.1 is a
homotopy equivalence; (3) `F` admits a right adjoint and these composites are bijective on `π₀`. The route: (1) ⇒ (2)
is §3.1.1; (2) ⇒ (3) by the dual form of §6.1.1: for `Y` in `D` take `X = G(Y)` and `v : F(G Y) → Y` a preimage of the
component of `id_{G Y}` under the equivalence of (2) at `(G Y, Y)`; by the naturality of `η` the composite of
`Hom_C(Z, G Y) → Hom_D(F Z, Y)` (compose with `v` after `F`) with the equivalence `Hom_D(F Z, Y) → Hom_C(Z, G Y)` of (2)
is homotopic to the identity, so the first map is a homotopy equivalence; (3) ⇒ (1): the induced transformation of
homotopy categories is a unit (§1.1.2 for `Cat`, Kerodon Variant 6.1.2.11), so §2.3.2 applies.

*Needs:* §1.1.2, §2.3.2, §3.1.1, §6.1.1; Part InfinityCategoryFoundations §10.4 (tag 01PQ).

**6.1.3.** Prove the existence criteria through initial objects and corepresentability (Kerodon, Cor. 6.2.6.2, tag
02J9; Rem. 6.2.6.3, tag 038S; Cor. 6.2.6.4, tag 02FW; HTT, Prop. 5.2.4.2, p. 350, in its left fibration form). For
`G : D → C` the following are equivalent: (1) `G` admits a left adjoint; (2) for every left fibration `C̃ → C` such
that `C̃` has an initial object, `D ×_C C̃` has an initial object; (3) for every object `X` of `C`, `D ×_C C_{X/}` has an
initial object; (4) for every corepresentable `hKan`-enriched functor `λ : hC → hKan`, the composite `λ ∘ hG` is
corepresentable (Part Straightening §5.7.3); (5) for every corepresentable functor `λ : C → 𝒮`, the composite
`λ ∘ G` is corepresentable (Part Straightening §5.7.1). If they hold, `F(X)` is the image in `D` of an initial object
of `D ×_C C_{X/}`. For ordinary categories, (1) ⇔ the corepresentability of `Z ↦ Hom(X, G Z)` for every `X`
(Cor. 6.2.6.4). The route (Kerodon's): (1) ⇔ (4) is §6.1.1 read through Part Straightening §5.7.3; (2) ⇒ (3) since
`C_{X/}` has the initial object `id_X`; (3) ⇒ (4) and (5) ⇒ (2) by the identification of corepresentability with
initial objects of left fibrations (Part Straightening §5.7.8, tag 02J8, with the transport representations of Part
Straightening §4.2.1 and Part CartesianFibrations §7.3, tag 02GX); (4) ⇒ (5) by Part Straightening §5.7.4 (tag 038H).

*Needs:* §6.1.1; Part Straightening §4.2.1 (tag 028V), §5.7.1 (tag 038A), §5.7.3 (tag 02FR), §5.7.4 (tag 038H), §5.7.8
(tag 02J8), §5.7.9 (tag 038J); Part CartesianFibrations §7.3 (tag 02GX); Part InfinityCategoryFoundations §5.6 (tag
018K), §11.3 (tag 02HM).

**6.1.4.** Prove that adjoints pass to slices (Kerodon, Cor. 6.2.6.6, tag 02KD). If `G : D → C` admits a left adjoint
and `u : K → D` is a diagram, the induced functor `D_{/u} → C_{/(G ∘ u)}` admits a left adjoint. Dually, if
`F : C → D` admits a right adjoint and `u : K → C` is a diagram, the induced functor `C_{u/} → D_{(F ∘ u)/}` admits a
right adjoint. The route: by §6.1.3 (3) it suffices that for every object `X̃` of `C_{/(G ∘ u)}`, with image `X` in
`C`, the fiber product `D_{/u} ×_{C_{/(G ∘ u)}} (C_{/(G ∘ u)})_{X̃/}` has an initial object; it is the slice
`(D ×_C C_{X/})_{/ũ}` over the diagram `ũ : K → D ×_C C_{X/}` that `u` and `X̃` determine, and the initial object of
`D ×_C C_{X/}` given by §6.1.3 (3) lifts to an initial object of that slice (Part InfinityCategoryFoundations
§11.3.11, tag 02HG, its dual form). The dual statement follows by passing to opposites (§2.1.2), which exchange
slices and coslices (Tau Ceti `SSet.coslice.opSliceIso`).

*Needs:* §2.1.2, §6.1.3; Part InfinityCategoryFoundations §11.3.11 (tag 02HG); Tau Ceti `SSet.slice`,
`SSet.coslice`, `SSet.coslice.opSliceIso`; §2.2.1 and §3.1.1 (used by the Check only).

**Checks.**
- Right adjoints need not pass to coslices. Let `D = {⊥, d, e, x, y}` be the poset with `⊥` least and `d, e < x, y`,
  `d`, `e` incomparable and `x`, `y` incomparable, let `C = [1] = {0 < 1}`, and let `G` send `⊥, d ↦ 0` and
  `e, x, y ↦ 1`. Then `N(G)` has the left adjoint `N(F)` with `F(0) = ⊥` and `F(1) = e`, the least element of
  `G⁻¹(1)` (§2.2.1, Checks). At the vertex `u = d` the slice functor `{⊥, d} → {0}` has the left adjoint `0 ↦ ⊥`, as
  the theorem says, while the coslice functor `D_{d/} = {d, x, y} → C_{0/} = [1]` has none: by §3.1.1 on `π₀`, a
  left adjoint `F′` would satisfy `F′(1) ≤ z` exactly when `1 ≤ G(z)`, that is for `z ∈ {x, y}`, so `F′(1)` would be
  a least element of `{x, y}`. The dual form at `u = 1` holds: `C_{1/} = {1} → D_{e/} = {e, x, y}` has the right
  adjoint constant at `1`.

### 6.2 The space of adjoints

For functors `F : C → D` of ∞-categories, let `A_F` be the ∞-category of pairs `(G, η)` with `G : D → C` and
`η : id_C → G ∘ F`: the comma simplicial set `Fun(D, C) ×_{Fun(C, C)} Fun(C, C)_{id_C/}` of precomposition with `F`
under the vertex `id_C` (Tau Ceti `SSet.comma`), equivalent to the oriented fiber product
`{id_C} ×⃗_{Fun(C, C)} Fun(D, C)` (Part InfinityCategoryFoundations §10.3.9, tag 01KU). Dually `B_G`, for `G : D → C`,
is the comma of postcomposition `G ∘ − : Fun(C, D) → Fun(C, C)` under `id_C`, the ∞-category of pairs `(F, η)`.
For a vertex `p` of a comma `A ×_B B_{b/}`, the edge of `B` from `b` that `p` carries (the `η` of a pair) is
`commaEdge i b p`, read through Tau Ceti's `SSet.comma.toCoslice`, `SSet.coslice.homEquiv` and
`SSet.join.stdSimplexIso`.

**6.2.1.** Prove that units are initial objects (no numbered statement in the sources; Kerodon, Cor. 6.1.3.3, tag
02D7, is its homotopy-category shadow). (1) If `(G, η)` is an object of `A_F` with `η` the unit of an adjunction, it is
an initial object of `A_F`. (2) If `F` admits a right adjoint, an object `(G, η)` of `A_F` is initial if and only if
`η` is the unit of an adjunction. (3) The same two statements hold for `B_G` and units `η` exhibiting `F` as a left
adjoint of `G`. The route: the morphism space of `A_F` from `(G, η)` to `(G′, η′)` is the homotopy fiber over `η′` of the
composite `Hom_{Fun(D, C)}(G, G′) → Hom_{Fun(C, C)}(id_C, G′ ∘ F)` (precompose with `F`, then compose with `[η]`): this
is the coslice form of Part InfinityCategoryFoundations §10.4.10 (tag 02R3), transported along the pullback square
defining the comma, whose vertical maps are left fibrations (Part InfinityCategoryFoundations §5.6, tag 018K), so that
its squares of morphism spaces are homotopy pullback squares (Part InfinityCategoryFoundations §12.1.8, tag 046S, with
§12.1.9, tag 05P5). These composites are the morphism-space maps of §3.1.1 for the adjunction `G^* ⊣ F^*` of §2.2.4 (2)
with `E = C`, hence homotopy equivalences; so the fibers are contractible and `(G, η)` is initial (Part
InfinityCategoryFoundations §11.3.1, tag 02H7). For (2), two initial objects are isomorphic, and a pair isomorphic in
`A_F` to a unit is a unit (§1.2.1 through §2.2.1). For (3) use §2.2.4 (1) with `K = C`.

*Needs:* §1.2.1, §2.2.1, §2.2.4, §3.1.1; Part InfinityCategoryFoundations §5.6 (tag 018K), §10.3.9 (tag 01KU), §10.4.10
(tag 02R3), §11.3.1 (tag 02H7), §11.3.9 (tag 02HN), §12.1.8 (tag 046S), §12.1.9 (tag 05P5); Tau Ceti `SSet.comma`.

**Checks.**
- The right-adjoint hypothesis in (2) is needed: for `F : Δ[0] → Δ[1]` the vertex `1`, `A_F` is a point, so its unique
  object `(const, id)` is initial, but `id` is not a unit, since a counit `F ∘ G → id_{Δ[1]}` would need an edge
  `1 → 0` of `Δ[1]`.

**6.2.2.** Prove that the choices of a right adjoint with its unit form a contractible space (no numbered statement
in the sources; Kerodon, Warning 6.2.1.20, tag 02F4, and HTT, Rem. 5.2.2.2, p. 340, assert it informally, and the proof
is the route through §6.2.1 below). For a functor `F : C → D` of ∞-categories, the full simplicial subset
`A_F^{unit} ⊆ A_F` on the pairs `(G, η)` with `η` the unit of an adjunction is either empty or a contractible Kan
complex; it is nonempty if and only if `F` admits a right adjoint. The same holds for the pairs `(G, ε)` with `ε` a
counit, in the comma of postcomposition with `F` over `id_D` (the slice form), and dually, for `G : D → C`, for the
pairs `(F, η)` in `B_G` and `(F, ε)`. In Lean, `rightAdjointsWithUnit F` is `A_F^{unit}` and
`leftAdjointsWithUnit G` is the full simplicial subset of `B_G` on the pairs `(F, η)` with `η` a unit;
`rightAdjointsWithUnit_contractible` and `leftAdjointsWithUnit_contractible` state that each is a Kan complex, empty
or weakly contractible, and nonempty exactly when the adjoint exists. The counit forms are these statements for the
opposite ∞-categories. The route: if `F` has a right adjoint,
`A_F^{unit}` is the full subcategory of initial objects of `A_F` (§6.2.1), which is empty or a contractible Kan
complex (Part InfinityCategoryFoundations §11.3.8, tag 02HM); otherwise it is empty. The counit and left-adjoint
forms follow by passing to opposites (§2.1.2) and from §6.2.1 (3).

*Needs:* §2.1.2, §6.2.1; Part InfinityCategoryFoundations §11.3.8 (tag 02HM); Tau Ceti `SSet.fullEnhancedSubcategory`,
`SSet.IsWeaklyContractible`; Mathlib `SSet.KanComplex`.

**Checks.**
- The space of right adjoints alone is not contractible. Let `G₀` be a group with nontrivial centre, for instance
  `ℤ/2`, and `C = D = N(BG₀)`, `F = id`. The right adjoints of `F` are the functors isomorphic to `id`, and the full
  subcategory of `Fun(N(BG₀), N(BG₀))^≃ ≅ N(Fun(BG₀, BG₀)^≃)` on them is the component of `id`, a groupoid with one
  isomorphism class whose automorphism group is the group of natural automorphisms of `id_{BG₀}`, the centre
  `Z(G₀) = ℤ/2`; its `π₁` is `ℤ/2 ≠ 0`. The pairs `(G, η)` form a contractible Kan complex by §6.2.2.

**6.2.3.** Prove that the cores of left and right adjoints are homotopy equivalent (a consequence on cores of the
equivalence `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` of HTT, Prop. 5.2.6.2, p. 360; on `π₀`, a consequence of the equivalence of
homotopy categories of Kerodon, Rem. 6.2.1.19, tag 02F3). Let `Adj(C, D)` be the full simplicial subset of
`(Fun(C, D) × Fun(D, C)) ×_{Fun(C, C)} Fun(C, C)_{id_C/}` (the pullback of the coslice along `(F, G) ↦ G ∘ F`) on the
triples `(F, G, η)` with `η` a unit. The projections `Adj(C, D)^≃ → LFun(C, D)^≃` and `Adj(C, D)^≃ → RFun(D, C)^≃` are
trivial Kan fibrations; hence there is a homotopy equivalence `LFun(C, D)^≃ ≃ RFun(D, C)^≃` carrying each functor to a
right adjoint of it, which on `π₀` is the bijection of §2.2.2 (3). In Lean,
`exists_homotopyEquiv_core_leftAdjointFunctors` states the homotopy equivalence of the cores of
`leftAdjointFunctors C D` and `rightAdjointFunctors D C` (Tau Ceti `SSet.core`, with Mathlib's `SSet.Homotopy`) and that
it carries each functor to a right adjoint of it. The route: `Adj(C, D) → LFun(C, D)` is an isofibration (the projection
to `Fun(C, D) × Fun(D, C)` is a left fibration, the projection to `Fun(C, D)` an isofibration, and the unit condition is
invariant under isomorphism, §2.2.2 (1)), so it induces a Kan fibration of cores (Part InfinityCategoryFoundations
§7.2.20, tag 01F4; Tau Ceti `SSet.CategoricalFibration.fibration_core_map`); its fiber over `F` is `A_F^{unit}`, a Kan
complex, contractible by §6.2.2; a Kan fibration with contractible fibers is a trivial Kan fibration (Part
InfinityCategoryFoundations §1.3.15, tag 00ZP). The same with `B_G` for the second projection.

*Needs:* §2.1.2, §2.2.2, §6.2.2; Part InfinityCategoryFoundations §1.3.15 (tag 00ZP), §5.6 (tag 018K), §7.1 (tag 01H0),
§7.2.20 (tag 01F4); Tau Ceti `SSet.core`, `SSet.coslice`, `SSet.CategoricalFibration.fibration_core_map`.

### Examples

- For `ι : N(ℤ) → N(ℝ)` the left adjoint `N(⌈−⌉)` with its unit is the unique object of `B_ι^{unit}` up to a unique
  isomorphism: the morphism spaces of `Fun(N(ℝ), N(ℤ))` are empty or contractible.
- For an equivalence of ∞-categories `F`, `A_F^{unit}` is the space of quasi-inverses with an invertible unit
  (§2.2.3 (2)).

### Dependencies

Layers 1–5 (§1.1.2, §1.2.1, §2.1.2, §2.2.1–§2.2.4, §2.3.2, §3.1.1, §5.1.2). Part InfinityCategoryFoundations §1.3.15,
§5.6, §7.1, §7.2, §10.3, §10.4, §11.3, §12.1. Part CartesianFibrations §1.2.3, §3.2.7, §3.2.11, §7.3. Part
Straightening §4.2.1, §5.7.

## Layer 7: ∞-categories with short morphisms

This layer proves that an ∞-category is generated, up to inner anodyne extension, by a class of "short" morphisms
through which every morphism factors universally (§7.1.5). It generalizes the statement that the inclusion of a
directed graph into the nerve of its path category is inner anodyne, and the planned Part YonedaEmbedding of the
family would use it (Kerodon §8.5 cites Thm 6.2.7.10). It uses reflective subcategories through the lifting criterion
§4.1.3. Throughout, `C` is an ∞-category and `S` a collection of morphisms of `C`.

### 7.1 Classes of short morphisms

**7.1.1.** Define optimal factorizations (Kerodon, Def. 6.2.7.1, tag 03XC; Ex. 6.2.7.2, tag 03XE; Ex. 6.2.7.3, tag
03XF). An `S`-optimal factorization of `f : X → Z` is a 2-simplex of `C` with edges `g : X → Y`, `s : Y → Z` and `f`,
with `s ∈ S`, such that, writing `g̃ : X̃ → Ỹ` for the corresponding morphism of the slice `C_{/Z}`, composition with
`g̃` induces homotopy equivalences `Hom_{C/Z}(Ỹ, Ỹ′) → Hom_{C/Z}(X̃, Ỹ′)` for every object `Ỹ′` of `C_{/Z}` given by a
morphism `s′ : Y′ → Z` of `S`. The objects of `C_{/Z}` are the morphisms of `C` with target `Z`: in Lean,
`sliceEdge Z p` is the morphism `X → Z` carried by an object `p` of `C_{/Z}` (Tau Ceti's slice over the vertex `Z`, read
through `SSet.slice.homEquiv`). API: for the nerve of a category, an `S`-optimal factorization is a factorization
`f = s ∘ g` with `s ∈ S`, universal among such factorizations (Ex. 6.2.7.2).

*Needs:* Part InfinityCategoryFoundations §10.1 (tag 01J5), §10.4 (tag 01PQ); Tau Ceti `SSet.slice`,
`SSet.slice.homEquiv`, `SSet.join.stdSimplexIso`.

**7.1.2.** Define classes of short morphisms and the simplicial subset they span (Kerodon, Def. 6.2.7.4, tag 03XG;
Rem. 6.2.7.5, tag 03XH; Notation 6.2.7.6, tag 03XJ; Rem. 6.2.7.7, tag 03XK; Rem. 6.2.7.8, tag 03XL; Rem. 6.2.7.9, tag
03XM). `S` is a class of short morphisms for `C` if (1) it contains every identity; (2) in a 2-simplex with edges
`f″ : X → Y`, `f′ : Y → Z` and `f : X → Z`, if `f` and `f′` are in `S` then so is `f″`; (3) every morphism has an
`S`-optimal factorization; (4) every morphism is a composite of morphisms in `S`, that is, the long edge of an
`n`-simplex whose spine has its edges in `S` (Notation 6.2.7.12). `C^short ⊆ C` is the simplicial subset of the
simplices `σ` with `σ(i) → σ(j)` in `S` for all `i ≤ j`, which is the largest simplicial subset of `C` all of whose edges
lie in `S`. In Lean, `IsShortMorphismClass S` states (1)–(4), with (3) in the form of Rem. 6.2.7.9: for every object
`Z` the full subcategory of the slice `C_{/Z}` on the objects `p` with `sliceEdge Z p` in `S` is reflective
(`IsReflective`, §4.1.2); and `shortSubcomplex S` is `C^short`, written as that largest simplicial subset. API:
- `S` is closed under homotopy (Rem. 6.2.7.5);
- a simplex lies in `C^short` exactly when every `σ(i) → σ(n)` is in `S` (Rem. 6.2.7.7);
- for every object `Z`, `C^short_{/Z}` is the full subcategory of `C_{/Z}` on the morphisms of `S`, and condition (3)
  is equivalent to the reflectivity of these full subcategories for all `Z` (Rem. 6.2.7.8, Rem. 6.2.7.9).

*Needs:* §4.1.2, §7.1.1; Tau Ceti `SSet.slice`, `SSet.fullEnhancedSubcategory`, the quasicategory structure on the
slices of a quasicategory (`SSet.slice.quasicategory`); Mathlib `SSet.Subcomplex`, `SimplexCategory.mkOfLe`,
`SimplexCategory.mkOfSucc`.

**Checks.**
- `C^short` is not an ∞-category unless `S` contains every morphism (Rem. 6.2.7.8): for `C = Δ[2]` and `S` the
  identities with the edges `0 → 1` and `1 → 2`, `C^short` is the spine `Δ[1] ∪_{Δ[0]} Δ[1]`, in which the inner horn
  `Λ[2, 1]` has no filler.
- `C^short` contains every simplex whose edges all lie in `S`, not only the simplices generated by the edges of `S`:
  for `C = Δ[2]` and `S` all morphisms, `C^short = Δ[2]` with its nondegenerate 2-simplex, while the simplicial subset
  generated by the edges is `∂Δ[2]`, whose inclusion into `Δ[2]` is not inner anodyne since `∂Δ[2]` is not weakly
  contractible (Tau Ceti `SSet.not_isWeaklyContractible_boundary_two`); with that variant §7.1.5 would fail.

**7.1.3.** Define the length of a morphism and prove its behaviour under optimal factorization (Kerodon, Notation
6.2.7.12, tag 03XQ; Lemma 6.2.7.13, tag 03XR). The `S`-length `ℓ(f)` is the least `n` such that `f` is the long edge
of an `n`-simplex whose spine lies in `C^short`; `ℓ(f) = 0` exactly for identities and `ℓ(f) ≤ 1` exactly for
`f ∈ S`. For a 2-simplex with edges `g`, `s ∈ S` and `f`: (a) if `ℓ(f) ≥ 1` then `ℓ(g) ≤ ℓ(f)`; (b) if `ℓ(f) ≥ 2`
and the factorization is `S`-optimal then `ℓ(g) = ℓ(f) − 1`. The route is Kerodon's simultaneous induction on
`ℓ(f)`.

*Needs:* §7.1.2.

**7.1.4.** Define priorities and construct the elementary expansions (Kerodon, Notation 6.2.7.14, tag 03XT; Lemma
6.2.7.15, tag 03XU). The priority `pr(σ)` of an `n`-simplex is the least `p` with `σ(q) → σ(n)` in `S` for
`p ≤ q ≤ n`; it is `0` exactly on `C^short`. There is a function `σ ↦ σ⁺` from the `n`-simplices not in `C^short` to
`(n + 1)`-simplices satisfying Kerodon's conditions (1)–(4): the face formulas `d_{pr(σ)}(σ⁺) = σ` and
`d_i(σ⁺) = (d_{i−1}σ)⁺` for `pr(σ) < i ≤ n`, compatibility with degeneracies, `(τ⁺)⁺ = s_p(τ⁺)` for `pr(τ) = p > 0`,
and `S`-optimality of the last 2-dimensional face when `pr(σ) = n`. The route is Kerodon's construction by induction
on dimension, using §4.1.3 (5) for the reflective subcategories `C^short_{/Z} ⊆ C_{/Z}` and the right anodyne
inclusions of Part InfinityCategoryFoundations §5.6 (tag 02LJ).

*Needs:* §4.1.3, §7.1.2, §7.1.3; Part InfinityCategoryFoundations §5.6 (tag 02LJ).

**7.1.5.** Prove the theorem on short morphisms (Kerodon, Thm 6.2.7.10, tag 03XN). If `S` is a class of short
morphisms for `C`, the inclusion `C^short ⊆ C` is inner anodyne. In Lean this is
`innerAnodyneExtensions_shortSubcomplex_ι`, with Mathlib's `SSet.innerAnodyneExtensions`. The route (Kerodon's):
filter `C` by priority and dimension, `C^short = C_{≤0} ⊆ C_{≤1} ⊆ ⋯`, and show each step is a transfinite composite
of pushouts of inner horn inclusions, attaching the simplices `σ⁺` of §7.1.4 along a well-ordering (Part
InfinityCategoryFoundations §14.0, `WellFounded.exists_well_order_ge`; Kerodon, Prop. 4.9.1.35, tag 03QV) and using the
pushout criterion of Part InfinityCategoryFoundations §1.1 (tag 03X4); §7.1.3 guarantees that the attached horns are
inner.

*Needs:* §7.1.3, §7.1.4; Part InfinityCategoryFoundations §1.1 (tag 03X4), §5.2 (tag 01BP), §14.0 (tag 03QV); Mathlib
`SSet.innerAnodyneExtensions`.

**Checks.**
- Paths in a graph (Kerodon, Ex. 6.2.7.11, tag 03XP): for a directed graph `G` and `C = N(Path[G])` with `S` the
  identities and the indecomposable morphisms, `S` is a class of short morphisms and `C^short = G`, so §7.1.5 says
  that `G ⊆ N(Path[G])` is inner anodyne. For `G` a single edge, `C = Δ[1]` and `C^short = C`; for `G` the path with
  two edges, `C = Δ[2]` and `C^short` is the spine, and the inclusion of the spine into `Δ[2]` is the inner horn
  inclusion `Λ[2, 1] ⊆ Δ[2]`.

### Examples

- For any ∞-category `C`, the class of all morphisms is a class of short morphisms with `C^short = C`.
- For the nerve of the poset `[n]`, the identities and the morphisms `i → i + 1` form a class of short morphisms
  whose `C^short` is the spine of `Δ[n]` (§7.1.5 recovers that spine inclusions are inner anodyne).

### Dependencies

Layer 4 (§4.1.2, §4.1.3). Part InfinityCategoryFoundations §1.1, §5.2, §5.6, §10.1, §10.4, §14.0.

## Layer 8: Localizations of simplicial sets

Tau Ceti owns the definition of the localization of a simplicial set at a set of edges, `SSet.IsLocalization`, its
existence (`SSet.exists_isLocalization`, with the relative forms `SSet.exists_isLocalization_innerFibration` and
`SSet.exists_isLocalization_innerFibration_of_degenerate`), its construction by attaching walking equivalences
(`SSet.equivalenceAttachment`), its uniqueness (`SSet.IsLocalization.exists_isCategoricalEquivalence`), its invariance
(`SSet.IsLocalization.iff_of_isEquivalence`, `SSet.IsLocalization.comp_iff`), the case of the empty set of edges
(`SSet.isLocalization_empty_iff`), the example `Δ[1] → Δ[0]` (`SSet.stdSimplex.isLocalization_isTerminalObj₀_from`,
Kerodon Ex. 6.3.1.14, tag 01MT) and the comparison with localizations of homotopy categories
(`SSet.IsLocalization.isLocalization_mapHomotopyCategory`, Kerodon Rem. 6.3.1.18, tag 01MV, and Ex. 6.3.1.19, tag
01MW). This layer identifies it with Kerodon's definition (§8.1.2) and proves the rest of its basic theory. Throughout,
`F : C → D` is a map of simplicial sets and `W` a set of edges of `C`.

### 8.1 The universal property

**8.1.1.** Prove the elementary properties of the ∞-categories of functors inverting `W` (Kerodon, Notation 6.3.1.1,
tag 01MF; Ex. 6.3.1.3, tag 01MH; Ex. 6.3.1.4, tag 01MJ; Ex. 6.3.1.5, tag 01MK; Ex. 6.3.1.6, tag 01ML; Rem. 6.3.1.7, tag
01MM; Rem. 6.3.1.8, tag 01MN). For an ∞-category `E`, Kerodon's `Fun(C[W⁻¹], E)` is Tau Ceti's
`SSet.functorsInverting W E`. Prove: it is replete in `Fun(C, E)`; it is all of `Fun(C, E)` when `W` consists of
degenerate edges or when `E` is a Kan complex; for `C = Δ[1]` and `W` its nondegenerate edge it is `Isom(E)` (Tau Ceti
`SSet.isom`); for a simplicial set `B` the isomorphism
`Fun(C, Fun(B, E)) ≅ Fun(B, Fun(C, E))` restricts to `Fun(C[W⁻¹], Fun(B, E)) ≅ Fun(B, Fun(C[W⁻¹], E))`; and for an
ordinary category `𝒜`, `Fun(C[W⁻¹], N(𝒜))` is isomorphic to the nerve of the category of functors `hC ⥤ 𝒜` inverting
the classes `[W]`, that is to `N(Fun(W⁻¹hC, 𝒜))` for Mathlib's localization `W⁻¹hC`. The route: the pointwise
criterion for isomorphisms (Part InfinityCategoryFoundations §7.2, tag 01DK); every edge of a Kan complex is an
isomorphism; Part InfinityCategoryFoundations §7.9.4 for nerves.

*Needs:* Part InfinityCategoryFoundations §7.2 (tags 01DK, 02BY), §7.9.4 (tag 01P0); Tau Ceti `SSet.functorsInverting`,
`SSet.Edge.isEquivalence_of_kanComplex`, `SSet.isEquivalence_ihomHoFunctor_nerve`; Mathlib
`CategoryTheory.MorphismProperty.Localization`.

**8.1.2.** Prove the agreement with Kerodon's definition and its characterizations (Kerodon, Def. 6.3.1.9, tag 01MP;
Rem. 6.3.1.10, tag 01MQ; Prop. 6.3.1.13, tag 01MS). The following are equivalent: (0) `SSet.IsLocalization F W`; (1)
for every ∞-category `E`, precomposition `Fun(D, E) → Fun(C, E)` is fully faithful with essential image
`Fun(C[W⁻¹], E)` (Kerodon's definition); (2) for every ∞-category `E`, precomposition lands in `Fun(C[W⁻¹], E)` and is
an equivalence onto it; (3) for every `E`, it lands there and induces a homotopy equivalence of cores
`Fun(D, E)^≃ → Fun(C[W⁻¹], E)^≃`; (4) for every `E`, it lands there and induces a bijection
`π₀(Fun(D, E)^≃) → π₀(Fun(C[W⁻¹], E)^≃)`. The route: (0) ⇔ (2) because Tau Ceti's first clause (every edge of `W` is
inverted in `hD`) follows from (2) applied to `E = N(hD)` and the unit `D → N(hD)`, and its equivalences are those of
Part InfinityCategoryFoundations §7.3; (1) ⇔ (2) by repleteness (§8.1.1) and Part InfinityCategoryFoundations §12.3
(tag 01K0); (2) ⇒ (3) ⇒ (4) by taking cores and `π₀`; (4) ⇒ (2) by applying (4) to `Fun(B, E)` for every simplicial set
`B` with §8.1.1, and the characterization of equivalences by `π₀` of cores of functor ∞-categories (Part
InfinityCategoryFoundations §7.3, tag 01E8).

*Needs:* §8.1.1; Part InfinityCategoryFoundations §7.3 (tags 01DY, 01E8), §7.9.4 (tag 01P0), §12.3 (tag 01K0); Tau Ceti
`SSet.IsLocalization`, `SSet.QCat.IsCategoricalEquivalence`.

**8.1.3.** Prove the formal properties of localizations (Kerodon, Ex. 6.3.1.12, tag 01MR; Rem. 6.3.1.15, tag 05ZC;
Rem. 6.3.1.16, tag 038T; Rem. 6.3.1.17, tag 01MU; Rem. 6.3.1.20, tag 01MX). (1) If `W` consists of degenerate edges,
`F` is a localization at `W` if and only if it is a categorical equivalence of simplicial sets. (2) A coproduct of
localizations `F_i : C_i → D_i` at `W_i` is a localization at `⋃ W_i`. (3) If `F` is a localization at `W` and
`U : ℰ → E` an isofibration of ∞-categories, then for every map `D → E` precomposition with `F` is fully faithful from
`Fun_{/E}(D, ℰ)` to `Fun_{/E}(C, ℰ)` with essential image the maps inverting `W`. (4) A localization is a weak
homotopy equivalence. (5) For `G : D → E`, any two of: `F` is a localization at `W`; `G ∘ F` is a localization at
`W`; `G` is a categorical equivalence of simplicial sets; imply the third. The route: (1) is §8.1.2 (2) with Part
InfinityCategoryFoundations §7.7.5 (tag 01EF); (2) because `Fun` turns coproducts into products; (3) by Part
InfinityCategoryFoundations §8.2.16 (tag 01HK); (4) by §8.1.1 with `E` a Kan complex and the definition of weak
homotopy equivalence (Tau Ceti `SSet.IsWeakHomotopyEquivalence`); (5) from §8.1.2 (2) and two-out-of-three for
equivalences of ∞-categories, extending Tau Ceti's `SSet.IsLocalization.comp_iff`, which treats a categorical
equivalence between ∞-categories.

*Needs:* §8.1.1, §8.1.2; Part InfinityCategoryFoundations §7.7.5 (tag 01EF), §7.9.8, §8.2.16 (tag 01HK); Tau Ceti
`SSet.IsLocalization.comp_iff`, `SSet.IsWeakHomotopyEquivalence`.

**8.1.4.** Prove the description of localizations at all edges (Kerodon, Prop. 6.3.1.21, tag 01MY). Let `D` be an
∞-category and `W` the set of all edges of `C`. Then `F` is a localization at `W` if and only if `D` is a Kan complex
and `F` is a weak homotopy equivalence. The route (Kerodon's): if `D` is a Kan complex, `Fun(D, E)^≃ = Fun(D, E^≃)`
(Part InfinityCategoryFoundations §7.2.13, tag 01DA) and similarly for `C`, so §8.1.2 (3) is the definition of a weak
homotopy equivalence; conversely compare with the Kan replacement `D → Ex^∞(D)`, a weak homotopy equivalence into a Kan
complex (ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3), using §8.1.3 (4), (5) and that an ∞-category
equivalent to a Kan complex is one (Part InfinityCategoryFoundations §7.9.8).

*Needs:* §8.1.2, §8.1.3; ModelCategoryTheory, Part KanQuillen §2.2.2, §2.2.3; Part InfinityCategoryFoundations
§7.2.13 (tag 01DA), §7.9.8; Tau Ceti `SSet.IsWeakHomotopyEquivalence`; Part InfinityCategoryFoundations §11.3.15
(used by the Check only).

**Checks.**
- The nerve of the poset `ℕ` localizes at all its edges to `Δ[0]` (it has an initial vertex, so it is weakly
  contractible, Part InfinityCategoryFoundations §11.3.15), while `∂Δ[2] → Δ[0]` is not a localization at all edges,
  `∂Δ[2]` not being weakly contractible (Tau Ceti `SSet.not_isWeaklyContractible_boundary_two`).

**8.1.5.** Prove transitivity and saturation (Kerodon, Prop. 6.3.1.22, tag 02LS; Cor. 6.3.1.23, tag 02LT). (1) If
`F : C → C′` is a localization at `W` and `F′ : C′ → C″` a localization at `F(W′)`, then `F′ ∘ F` is a localization at
`W ∪ W′`. (2) If `F` is a localization at `W` and `F(w)` is degenerate for every `w ∈ W′`, then `F` is a localization
at `W ∪ W′`. The route (Kerodon's): the square of restriction functors between the ∞-categories of functors inverting
the marked edges is a pullback along isofibrations (§8.1.1), so equivalences pass across it (Part
InfinityCategoryFoundations §8.2.17, tag 01HJ); (2) is (1) with §8.1.3 (1).

*Needs:* §8.1.1, §8.1.2, §8.1.3; Part InfinityCategoryFoundations §8.2.17 (tag 01HJ).

### 8.2 Existence, explicit models and size

**8.2.1.** Prove the pushout criterion (Kerodon, Prop. 6.3.2.4, tag 05ZD). Given a commutative square with top map
`F₀ : C₀ → D₀`, a localization at `W₀`, left map `T : C₀ → C`, bottom map `F : C → D` and right map `D₀ → D`, the
square is a categorical pushout square (Part InfinityCategoryFoundations §8.2) if and only if `F` is a localization at
`T(W₀)`. The route (Kerodon's): apply `Fun(−, E)` and compare with the pullback square of functors inverting the
marked edges, using Part InfinityCategoryFoundations §8.2 (tags 033J, 033M, 033R) for categorical pullback squares.

*Needs:* §8.1.1, §8.1.2; Part InfinityCategoryFoundations §8.2.10 (tag 033J), §8.2.12 (tag 033M), §8.2.14 (tags 033P,
033R), §8.2 (categorical pushout squares, tag 01F7).

**8.2.2.** Prove that collapsing edges in general position is a localization (Kerodon, Cor. 6.3.2.5, tag 05ZG; Ex.
6.3.2.6, tag 03E4). Let `D` be the quotient of `C` collapsing every edge of `W`, the pushout of `∐_{w ∈ W} Δ[1] → C`
along `∐ Δ[1] → ∐ Δ[0]`. If `∐_{w ∈ W} Δ[1] → C` is a monomorphism, the quotient map `C → D` is a localization at
`W`. In particular collapsing one edge with distinct endpoints is a localization at that edge. The route: the
pushout along a monomorphism is a categorical pushout square (Part InfinityCategoryFoundations §8.2.31, tag 01FJ),
and §8.2.1 with `Δ[1] → Δ[0]` (Tau Ceti `SSet.stdSimplex.isLocalization_isTerminalObj₀_from`) and §8.1.3 (2).

*Needs:* §8.1.3, §8.2.1; Part InfinityCategoryFoundations §8.2.31 (tags 01FF, 01FJ); Tau Ceti
`SSet.stdSimplex.isLocalization_isTerminalObj₀_from`; §8.1.4 (used by the Check only).

**Checks.**
- The monomorphism hypothesis is needed: collapsing the only edge of the circle `Δ[1]/∂Δ[1]` gives `Δ[0]`, but by
  §8.1.4 the localization of the circle at its edge, which is all its edges, is a Kan complex weakly equivalent to the
  circle, whose fundamental group is `ℤ`, so it is not `Δ[0]`.

**8.2.3.** Prove that the quotient `Q` of `Δ[3]` is contractible (Kerodon, Cor. 6.3.2.7, tag 05ZJ; Cor. 6.3.2.8, tag
05ZK). Let `Q` be the quotient of `Δ[3]` collapsing the edges `0 → 2` and `1 → 3`. Then `Q → Δ[0]` is a categorical
equivalence, and the edge `e : Δ[1] → Q` given by `1 → 2` exhibits `Q` as a localization of `Δ[1]` at its nondegenerate
edge. The route (Kerodon's): `Δ[3] → Q` is a localization at the two collapsed edges (§8.2.2), and `Δ[3] → Δ[0]` a
localization at all edges (§8.1.4); these agree, a functor to an ∞-category inverting the two collapsed edges inverting
every edge by the two-out-of-six property of isomorphisms (Part Straightening §1.4.2, tag 0051), so §8.1.3 (5) applies.

*Needs:* §8.1.3, §8.1.4, §8.2.2; Part Straightening §1.4.2 (tag 0051).

**8.2.4.** Construct the explicit localization (Kerodon, Cor. 6.3.2.9, tag 05ZL; Rem. 6.3.2.10, tag 05ZN). The pushout
`D` of `∐_{w ∈ W} Δ[1] → C` along `∐ e : ∐ Δ[1] → ∐ Q` receives a localization `C → D` at `W`; if `C` is κ-small for
an infinite cardinal κ, so is `D` (`Q` has eleven nondegenerate simplices). The route: §8.2.1 with §8.2.3 and §8.1.3
(2), the square being a categorical pushout because `e` is a monomorphism (Part InfinityCategoryFoundations §8.2.31).

*Needs:* §8.1.3, §8.2.1, §8.2.3; Part InfinityCategoryFoundations §8.2.31 (tag 01FJ), §14.1.2 (tag 03S6).

**8.2.5.** Prove the functorial existence of localizations (Kerodon, Prop. 6.3.2.11, tag 05ZP). There is a functor from
the category of pairs `(C, W)`, with morphisms the maps carrying marked edges to marked edges, to the arrow category
of `SSet.{u}`, sending `(C, W)` to a localization `C → C[W⁻¹]` at `W` with `C[W⁻¹]` an ∞-category, which preserves
filtered colimits. The route: the construction of §8.2.4 is functorial and commutes with colimits; follow it by the
functorial replacement by an ∞-category through an inner anodyne map, which commutes with filtered colimits (Part
InfinityCategoryFoundations §5.2.3, tag 01BQ), and use that a localization followed by an inner anodyne map is a
localization (Tau Ceti `SSet.IsLocalization.comp_innerAnodyneExtensions`).

*Needs:* §8.2.4; Part InfinityCategoryFoundations §5.2.3 (tag 01BQ); Tau Ceti
`SSet.IsLocalization.comp_innerAnodyneExtensions`.

**8.2.6.** Prove that filtered colimits of localizations are localizations (Kerodon, Cor. 6.3.2.12, tag 05ZQ). If
`G : D → E` is the colimit in the arrow category of a filtered diagram of localizations `G_α : D_α → E_α` at `S_α`,
with transition maps carrying `S_α` into `S_β`, then `G` is a localization at the image of `⋃ S_α`. The route
(Kerodon's): compare with the functorial localizations of §8.2.5 and use that filtered colimits of categorical
equivalences are categorical equivalences (Part InfinityCategoryFoundations §13.3.7, tag 06T2) and §8.1.3 (5).

*Needs:* §8.1.3, §8.2.5; Part InfinityCategoryFoundations §13.3.7 (tags 06T2, 01HH).

**8.2.7.** Prove that localizations of small ∞-categories are small (Kerodon, Prop. 6.3.2.13, tag 05ZR). For an
uncountable cardinal κ and an essentially κ-small ∞-category `C`, every localization of `C` is essentially κ-small.
The route: reduce to κ-small `C` (Part InfinityCategoryFoundations §14.2.2), compare with the localization of §8.2.4,
which is κ-small, by the uniqueness of localizations (Tau Ceti `SSet.IsLocalization.exists_isCategoricalEquivalence`),
after following it by an inner anodyne map to a κ-small ∞-category (Part InfinityCategoryFoundations §14.2.4, tag
03SN, which needs κ uncountable), the composite being again a localization (Tau Ceti
`SSet.IsLocalization.comp_innerAnodyneExtensions`).

*Needs:* §8.2.4; Part InfinityCategoryFoundations §14.2.2, §14.2.4 (tag 03SN); Tau Ceti
`SSet.IsLocalization.exists_isCategoricalEquivalence`, `SSet.IsLocalization.comp_innerAnodyneExtensions`.

### 8.3 Products and naturality

**8.3.1.** Prove that localizations are stable under products (Kerodon, Prop. 6.3.4.6, tag 02LV). If `F` is a
localization at `W` and `K` a simplicial set, `K × C → K × D` is a localization at the edges `(e′, e″)` with `e′`
degenerate and `e″ ∈ W`. The route: `Fun(K × D, E) ≅ Fun(D, Fun(K, E))`, with the functors inverting the marked edges
corresponding by the pointwise criterion (Part InfinityCategoryFoundations §7.2, tag 01DK).

*Needs:* §8.1.1, §8.1.2; Part InfinityCategoryFoundations §7.2 (tag 01DK).

**8.3.2.** Prove the naturality of the universal property in the target (no numbered statement in the sources; Kerodon,
Prop. 6.3.1.13, tag 01MS, is its componentwise form). Let `F : C → D` be a localization at `W` with `C`, `D` in
`SSet.{u}`. The assignments `E ↦ Fun(D, E)` and `E ↦ Fun(C[W⁻¹], E)` are simplicial functors from the simplicial
category `QCat` of ∞-categories (Part Straightening §3.1.1) to itself, acting on the Kan complexes
`Fun(E, E′)^≃` by postcomposition, and precomposition with `F` is a simplicial natural transformation between them.
Its image under the homotopy coherent nerve is an isomorphism `Fun(D, −) ≅ Fun(C[W⁻¹], −)` of the ∞-category
`Fun(QC, QC)`. The route: postcomposition preserves the functors inverting `W` and commutes strictly with
precomposition, which gives the simplicial natural transformation; its components are equivalences of ∞-categories
(§8.1.2), so Part Straightening §7.0.1 applies.

*Needs:* §8.1.2; Part Straightening §3.1.1 (tag 0209), §7.0.1 (tags 00L4, 00KZ); Mathlib
`CategoryTheory.EnrichedFunctor`.

### Examples

- `Δ[1] → Δ[0]` is a localization at the nondegenerate edge and not at the empty set (Tau Ceti
  `SSet.stdSimplex.isLocalization_isTerminalObj₀_from`, `SSet.stdSimplex.not_isLocalization_isTerminalObj₀_from_empty`).
- For the poset `{z < x, z < y}` the map to `Δ[1]` with `z, y ↦ 0`, `x ↦ 1` is a localization at `z ≤ y` (§8.2.2); it
  has no right adjoint (Conventions), so localizations need not be reflective.
- `K × Δ[1] → K × Δ[0] = K` is a localization at the edges `(k, w)` with `k` degenerate (§8.3.1).

### Dependencies

Tau Ceti's localization of simplicial sets. Part InfinityCategoryFoundations §5.2.3, §7.2, §7.3, §7.7.5, §7.9, §8.2,
§11.3.15, §12.3, §13.3.7, §14.1.2, §14.2. Part Straightening §1.4.2, §3.1.1, §7.0.1. ModelCategoryTheory, Part KanQuillen
§2.2.2, §2.2.3.

## Layer 9: Reflective localizations and local objects

This layer compares localizations with reflective subcategories (§9.1) and classifies reflective subcategories by
their local equivalences (§9.2). Throughout, `C` and `D` are ∞-categories.

### 9.1 Localization functors and reflective localizations

**9.1.1.** Define localization functors (Kerodon, Def. 6.3.3.1, tag 04JG; Prop. 6.3.3.3, tag 04JH). A functor
`F : C → D` is a localization functor if it is a localization at some collection of morphisms. Prove: `F` is a
localization functor if and only if it is a localization at the collection `W_F` of all morphisms `w` with `F(w)` an
isomorphism; in Lean `W_F` is `invertedEdges F`. The route: a localization at `W′` has `W′ ⊆ W_F`, and the functors
inverting `W_F` form a full subcategory of those inverting `W′` containing the image of precomposition.

*Needs:* §8.1.1, §8.1.2; §8.1.4 (used by the Check only).

**Checks.**
- For a Kan complex `C`, the projection `C → Δ[0]` is a localization functor exactly when `C` is contractible (Kerodon,
  Rem. 6.3.3.2, tag 06TD, through §8.1.4 and the description of `W_F` as all edges): it is one for `C = Δ[0]` and not for
  a Kan complex weakly equivalent to `∂Δ[2]` (Tau Ceti `SSet.not_isWeaklyContractible_boundary_two`), although both
  projections are essentially surjective and full on homotopy categories.

**9.1.2.** Define reflective localization functors (Kerodon, Def. 6.3.3.4, tag 02G9; Rem. 6.3.3.5, tag 04JJ; Rem.
6.3.3.6, tag 04JK; HTT, Def. 5.2.7.2, p. 365). `F : C → D` is a reflective localization functor if it admits a fully
faithful right adjoint. API: equivalently, some counit `ε : F ∘ G → id_D` is an isomorphism, or `F` has a right adjoint
`G` with `F ∘ G` an equivalence (§4.3.1); the essential image of `G` is then reflective; and for a unit `η`, every
`F(η_X)` is an isomorphism (Rem. 6.3.3.6).

*Needs:* §4.3.1; Tau Ceti `SSet.IsFullyFaithful`.

**9.1.3.** Prove that reflective localizations are the localization functors with a right adjoint (Kerodon, Prop.
6.3.3.7, tag 04JL; Rem. 6.3.3.8, tag 05ZS; Variant 6.3.3.9, tag 04JR; HTT, Prop. 5.2.7.12, p. 368). For `F : C → D` the
following are equivalent: (1) `F` admits a fully faithful right adjoint; (2) `F` is a localization functor and admits
a right adjoint. If they hold, `F` is a localization at `W_F`. Dually, `F` admits a fully faithful left adjoint if and
only if it is a localization functor with a left adjoint. In Lean these are `exists_fullyFaithful_rightAdjoint_iff`,
`isLocalization_invertedEdges_of_fullyFaithful_rightAdjoint` and `exists_fullyFaithful_leftAdjoint_iff`, with full
faithfulness Tau Ceti's `SSet.IsFullyFaithful` and localization Tau Ceti's `SSet.IsLocalization`. The route: (2) ⇒
(1): precomposition with a localization is fully faithful on homotopy categories (Tau Ceti
`SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp`), which is condition (3) of §1.3.3 in the 1-cell opposite
of `h₂QCat` (`Bicategory.Opposite.bicategory`), so the counit is invertible, and §4.3.1 applies. (1) ⇒ (2):
with `G` and an invertible counit, precomposition with `G` is inverse on `π₀` of cores to precomposition with `F`,
because every `η_X` lies in `W_F` (§9.1.2); conclude by §8.1.2 (4). The dual form passes to opposites (§2.1.2).

*Needs:* §1.3.3, §2.1.2, §2.2.1, §4.3.1, §8.1.2, §9.1.1, §9.1.2; Part InfinityCategoryFoundations §7.2 (tag 01DK); Tau
Ceti `SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp`; Mathlib `Bicategory.Opposite.bicategory`.

**9.1.4.** Prove that reflection functors are reflective localizations (Kerodon, Ex. 6.3.3.11, tag 04JM; Rem.
6.3.3.12, tag 04JN; Rem. 6.3.3.13, tag 04JP). (1) If `C′ ⊆ C` is reflective and `L : C → C′` a reflection functor,
`L` is a reflective localization and a localization at the `C′`-local equivalences. (2) Every reflective localization
`F : C → D` is, up to the equivalence of `D` with the essential image of its right adjoint, of this form. (3) If `F` is
a reflective localization, `G : D → E` is a reflective localization if and only if `G ∘ F` is. The route: §4.2.3 and
§9.1.3 with §4.2.1 for (1); §4.3.1 for (2); for (3), "only if" is §2.2.2 (2) with the full faithfulness of composites
(Part InfinityCategoryFoundations §12.1). For "if", let `H` be a fully faithful right adjoint of `G ∘ F`, with unit
`η′` and counit `ε′`. As `F` is a localization functor (§9.1.3), precomposition with `F` is fully faithful on the
homotopy categories of functor ∞-categories (Tau Ceti `SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp`),
so `F η′ : F → F ∘ H ∘ G ∘ F` is `μ F` for some `μ : id_D → F ∘ H ∘ G`. The pair `(μ, ε′)` is compatible up to
homotopy: (Z1) for `G` becomes, after precomposition with `F`, (Z1) for `G ∘ F` and `H`, and precomposition with `F`
is faithful; (Z2) for `F ∘ H` is `F` applied to (Z2) for `G ∘ F` and `H`, since `μ (F ∘ H) = (μ F) H`. So `F ∘ H` is
right adjoint to `G` with the counit `ε′`, which is invertible (§9.1.2), and `F ∘ H` is fully faithful (§4.3.1).

*Needs:* §2.2.1, §2.2.2, §4.2.1, §4.2.3, §4.3.1, §9.1.2, §9.1.3; Part InfinityCategoryFoundations §12.1 (tag 01JH);
Tau Ceti `SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp`; §8.1.3, §8.1.5, §8.2.2, §9.1.1 and Part
InfinityCategoryFoundations §7.6.2 (used by the Checks only).

**Checks.**
- Composites of localization functors need not be localization functors (Kerodon, Warning 6.3.3.14, tag 04JQ), while
  composites of reflective localizations are (§9.1.4 (3)): this tells (3) apart from its analogue for arbitrary
  localization functors. Let `C` be the nerve of the poset `p < q > r < s` and `φ : C → Δ[2]` the map with `p ↦ 0`,
  `q, r ↦ 1`, `s ↦ 2`. Collapsing `r < q` gives the spine `Λ[2, 1]` (§8.2.2), whose inclusion into `Δ[2]` is inner
  anodyne, hence a categorical equivalence (Part InfinityCategoryFoundations §7.6.2), so `φ` is a localization at
  `r < q` (§8.1.3 (5)). Let `L : Δ[2] → E′` be a localization at `0 → 2`. Among the nondegenerate edges of `C`,
  `L ∘ φ` inverts only `r < q`: `L` inverts neither `0 → 1` nor `1 → 2`, since every functor to an ∞-category inverting
  `0 → 2` factors through `L` up to isomorphism, and the nerve of the functor from `[2]` to the bicyclic monoid
  `⟨x, y | y x = 1⟩`, a category with one object, with `0 → 1 ↦ x` and `1 → 2 ↦ y` sends `0 → 2` to `y x = 1` while
  neither `x` nor `y` is invertible (`x y ≠ 1`). If
  `L ∘ φ` were a localization functor, it would be a localization at `W_{L∘φ}` (§9.1.1), as `φ` is (§8.1.5 (2)), and
  `L` would be a categorical equivalence (§8.1.3 (5)) although it inverts the non-invertible edge `0 → 2` of `Δ[2]`.
- A localization functor can be reflective and coreflective with different essential images of its two adjoints
  (Kerodon, Warning 6.3.3.10, tag 04JS): `N([1]) → Δ[0]` has the right adjoint `1` and the left adjoint `0`.

### 9.2 Local objects and localizing collections

**9.2.1.** Define local objects (Kerodon, Def. 6.2.3.1, tag 02FZ; Ex. 6.2.3.2, tag 04KH; Rem. 6.2.3.3, tag 02G1; Rem.
6.2.3.4, tag 05YX; Rem. 6.2.3.5, tag 04KJ; Rem. 6.2.3.6, tag 05YY; Rem. 6.2.3.7, tag 04KR; Rem. 6.2.3.8, tag 02G2). For
a morphism `w : X → Y` of `C`, an object `Z` is `w`-local if precomposition `Hom_C(Y, Z) → Hom_C(X, Z)` with `[w]` is a
homotopy equivalence, and `w`-colocal if postcomposition `Hom_C(Z, X) → Hom_C(Z, Y)` is; for a collection `W`, `W`-local
means `w`-local for all `w ∈ W`; in Lean, `IsLocalObject W Z` asks that `precompMappingSpace w Z` be a weak homotopy
equivalence for every edge `w` of `W`. API: every object is local for an isomorphism; `W`-local objects of `C` are the
`W`-colocal objects of `Cᵒᵖ`; the `W`-local objects span a replete full subcategory; `Z` is `w`-local if and only if the
morphism spaces of `C_{X/}` from `w` to the objects over `Z` are contractible (Part InfinityCategoryFoundations
§10.4.10, tag 02R3); every object of `C′` is `W`-local if and only if every morphism of `W` is a `C′`-local equivalence;
the morphisms for which a fixed object is local contain the isomorphisms and satisfy two-out-of-three; and a morphism of
`W` between `W`-local objects is an isomorphism.

*Needs:* §4.1.1; Part InfinityCategoryFoundations §10.1 (tags 01J5, 01JB), §10.4 (tags 01PQ, 02R3).

**9.2.2.** Prove that the essential image of a right adjoint of a localization consists of the local objects
(Kerodon, Prop. 6.2.3.9, tag 06TA; Cor. 6.2.3.10, tag 06TB). (1) If `F : C → D` is a localization at `W` with a right
adjoint `G`, then `G` is fully faithful and its essential image is the full subcategory of `W`-local objects. (2) If
`C′ ⊆ C` is reflective and `W` the collection of `C′`-local equivalences, the `W`-local objects are the objects
isomorphic to an object of `C′`; if `C′` is replete it is the full subcategory of `W`-local objects. The route
(Kerodon's): full faithfulness is §9.1.3; `X` is in the essential image if and only if `η_X` is an isomorphism
(§4.3.1), if and only if composition with `η_X` is an equivalence on morphism spaces, which factors through `F` and
§3.1.1; (2) is (1) for a reflection functor (§9.1.4 (1)).

*Needs:* §3.1.1, §4.3.1, §9.1.3, §9.1.4, §9.2.1.

**9.2.3.** Define localizing collections (Kerodon, Def. 6.2.3.11, tag 02G0; Ex. 6.2.3.12, tag 05Z0; Rem. 6.2.3.13, tag
05ZT). A collection `W` of morphisms of `C` is localizing if (1) it contains every isomorphism; (2) it has the
two-out-of-three property for 2-simplices; (3) every object `X` admits a morphism `w : X → Y` in `W` with `Y`
`W`-local. It is colocalizing if (1), (2) and (3′) hold, (3′) asking for `w : Y → X` in `W` with `Y` `W`-colocal.
In Lean, `IsLocalizing W` is the conjunction of (1), (2) and (3), with (2) stated for the three edges of every
2-simplex. API:
for a reflective `C′ ⊆ C` the `C′`-local equivalences form a localizing collection; for a reflective localization `F`,
`W_F` is localizing (Rem. 6.2.3.13, through §4.2.1 and §9.1.4 (2)).

*Needs:* §4.1.1, §4.1.2, §4.2.1, §9.1.4, §9.2.1.

**Checks.**
- On the poset `ℝ`, the collection `W = {x ≤ y : ⌈x⌉ = ⌈y⌉}` is localizing, with `W`-local objects exactly `ℤ` (a
  non-integer `c` is not local for `c ≤ ⌈c⌉`); the collection `W′ = {x ≤ y : ⌊x⌋ = ⌊y⌋}` satisfies (1) and (2), has no
  `W′`-local object (a real `c` is not local for `c ≤ c + δ` with `⌊c + δ⌋ = ⌊c⌋`), so it is not localizing, and it is
  colocalizing with `W′`-colocal objects `ℤ`. A definition of "localizing" by (1) and (2) alone would accept `W′`.

**9.2.4.** Prove the recognition lemma for local equivalences (Kerodon, Lemma 6.2.4.1, tag 05Z1). Let `C′ ⊆ C` be a full
subcategory and `W` a collection of morphisms such that (0) every morphism of `W` is a `C′`-local equivalence; (1)
`W` contains the isomorphisms; (2⁻) in a 2-simplex with edges `u`, `v`, `w = v ∘ u` and `v ∈ W`, `u ∈ W` if and only
if `w ∈ W`; (3) every `X` admits `u : X → Y` in `W` with `Y` in `C′`. Then `C′` is reflective in `C` and `W` is the
collection of `C′`-local equivalences. The route is Kerodon's, using §4.1.1 and the factorization of §4.1.2.

*Needs:* §4.1.1, §4.1.2.

**9.2.5.** Prove the characterization of localizing collections (Kerodon, Prop. 6.2.3.14, tag 05Z2). For a collection
`W` of morphisms of `C` the following are equivalent: (a) the full subcategory `C′` of `W`-local objects is
reflective and `W` is the collection of `C′`-local equivalences; (b) `W` is the collection of local equivalences of
some reflective subcategory; (c) `W` is localizing; (d) `W` satisfies (1), (2⁻) and (3) of §9.2.4 with `C′` the
`W`-local objects. In Lean this is `isLocalizing_tfae`. The route: (a) ⇒ (b) and (c) ⇒ (d) are immediate, (b) ⇒ (c)
is §9.2.3, and (d) ⇒ (a) is §9.2.4, whose hypothesis (0) holds by §9.2.1.

*Needs:* §9.2.1, §9.2.3, §9.2.4.

**9.2.6.** Prove the classification of reflective subcategories (Kerodon, Cor. 6.2.3.15, tag 02G8; Cor. 6.2.3.16, tag
06TC; Notation 6.2.3.17, tag 02G4; Warning 6.2.3.18, tag 02G6). (1) Sending a localizing collection `W` to the full
subcategory of `W`-local objects is a bijection from localizing collections of morphisms of `C` to replete reflective
subcategories of `C`, with inverse `C′ ↦` the `C′`-local equivalences. (2) If `W` is localizing and `C′` its local
objects, `C′` is reflective, the inclusion has a left adjoint `L`, a morphism `w` is in `W` if and only if `L(w)` is an
isomorphism, and `L` is a localization at `W`; the full subcategory `C′` is written `C[W⁻¹]`. (3) If `W` is both
localizing and colocalizing, the full subcategories of `W`-local and of `W`-colocal objects are both equivalent to
`C[W⁻¹]` through a localization `C → C[W⁻¹]`, and they need not coincide. The route: §9.2.5 with §9.2.2 (2) for (1);
§4.2.4, §4.2.1 and §9.1.4 (1) for (2); (3) by restricting a localization functor to the two full subcategories and
§9.1.3 in its two variances.

*Needs:* §4.2.1, §4.2.4, §9.1.3, §9.1.4, §9.2.2, §9.2.5.

**Checks.**
- For `C = N([1])` and `W` all morphisms, `W` is localizing and colocalizing; the `W`-local objects are `{1}` and the
  `W`-colocal objects `{0}`: two different full subcategories, both equivalent to `Δ[0]` (Warning 6.2.3.18).

### Examples

- On `ℝ`, the reflective subcategory `ℤ` corresponds under §9.2.6 to the localizing collection
  `{x ≤ y : ⌈x⌉ = ⌈y⌉}`.
- For an ∞-category with a final object, the collection of all morphisms is localizing and its local objects are the
  final objects (§4.1.2).

### Dependencies

Layers 1–8 (§1.3.3, §2.1.2, §2.2.1, §2.2.2, §3.1.1, §4.1–§4.3, §8.1.1–§8.1.5, §8.2.2). Part InfinityCategoryFoundations
§7.2, §7.6.2, §10.1, §10.4, §12.1. Tau Ceti `SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp`.

## Layer 10: Reflective subcategories of fibrations

This layer produces reflective subcategories of the total space of a cocartesian or cartesian fibration, from a
reflective subcategory of the base (§10.1.1) or from reflective subcategories of the fibers (§10.1.2, §10.1.3), and
applies this to oriented fiber products (§10.1.4, §10.1.5). The planned Part YonedaEmbedding of the family would use
§10.1.1 (Kerodon §8.6 cites Prop. 6.2.4.2). The tool is the recognition lemma §9.2.4. Throughout, `U : E → C` is a
functor of ∞-categories and `E_C` denotes the fiber over an object `C`.

### 10.1 Stability under fibrations

**10.1.1.** Prove that reflective subcategories pull back along cocartesian fibrations (Kerodon, Prop. 6.2.4.2, tag
02SV). Let `U` be a cocartesian fibration and `C′ ⊆ C` reflective. Then `E′ = C′ ×_C E` is reflective in `E`, and a
morphism `w` of `E` is an `E′`-local equivalence if and only if it is `U`-cocartesian and `U(w)` is a `C′`-local
equivalence. The route (Kerodon's): apply §9.2.4 to the collection `W` of such morphisms. Condition (0) holds because
for `U`-cocartesian `w` the square of morphism spaces over `C` is a homotopy pullback (Part CartesianFibrations §1.2.1,
tag 01TL, cocartesian form) and its lower map is an equivalence (Part InfinityCategoryFoundations §2.1.13); (1) by
Part CartesianFibrations §1.1.3 (tag 01TB) and §4.1.1; (2⁻) by Part CartesianFibrations §1.2.4 (tag 01TS) and §4.1.1;
(3) by lifting a reflection of `U(X)` to a cocartesian edge.

*Needs:* §4.1.1, §4.1.2, §9.2.4; Part CartesianFibrations §1.1.3 (tag 01TB), §1.2.1 (tag 01TL), §1.2.4 (tag 01TS), §1.3.1
(tag 01UA); Part InfinityCategoryFoundations §2.1.13, §10.4.5 (tag 01PK).

**10.1.2.** Prove that fiberwise reflective subcategories assemble along cocartesian fibrations (Kerodon, Prop. 6.2.4.3,
tag 05Z4; Rem. 6.2.4.4, tag 05Z5). Let `U` be a cocartesian fibration and `E′ ⊆ E` a full subcategory such that (a)
each `E′_C` is reflective in `E_C` and (b) each covariant transport functor `f_! : E_C → E_D` carries
`E′_C`-local equivalences to `E′_D`-local equivalences. Then `E′` is reflective in `E`, every `E′_C`-reflection in
`E_C` is an `E′`-reflection, and a morphism `w : X → Z` with factorization `X → X′ → Z`, the first edge
`U`-cocartesian and the second in `E_{U(Z)}`, is an `E′`-local equivalence if and only if `U(w)` is an isomorphism and
the second edge is an `E′_{U(Z)}`-local equivalence. The route (Kerodon's): fix `Z ∈ E′`; the comparison of morphism
spaces is a map of Kan fibrations over `Hom_C(C, D)`, so it suffices to compare fibers (Part
InfinityCategoryFoundations §1.3.13), which reduces to `C = Δ[1]`; there the covariant transport and (b) conclude
(Part CartesianFibrations §1.2.3, tag 01TQ; §3.1.6, tag 01VS).

*Needs:* §4.1.1, §4.1.2; Part CartesianFibrations §1.2.3 (tag 01TQ), §1.2.9 (tag 01U5), §3.1.6 (tag 01VS); Part
InfinityCategoryFoundations §1.3.13 (tag 00ZN), §10.1.9, §10.4.5 (tag 01PK).

**10.1.3.** Prove the counterpart for cartesian fibrations (Kerodon, Prop. 6.2.4.5, tag 05Z6; Warning 6.2.4.6, tag
05Z7; Rem. 6.2.4.7, tag 05Z8). Let `U` be a cartesian fibration and `E′ ⊆ E` a full subcategory such that (a) each
`E′_C` is reflective in `E_C` and (b) for each `f : C → D` some contravariant transport functor `f^* : E_D → E_C`
carries `E′_D` into `E′_C` (for replete `E′` then every one does). Then `E′` is reflective in `E`, every
`E′_C`-reflection is an `E′`-reflection, and a morphism `w : X → Z` with factorization `X → Y → Z`, the first edge in
`E_{U(X)}` and the second `U`-cartesian, is an `E′`-local equivalence if and only if `U(w)` is an isomorphism and the
first edge is an `E′_{U(X)}`-local equivalence. The route: as in §10.1.2, with a `U`-cartesian lift of `Z` into `E′_C`.

*Needs:* §4.1.1, §4.1.2, §10.1.2; Part CartesianFibrations §1.2.3 (tag 01TQ), §3.1.9 (tag 019X).

**10.1.4.** Prove that homotopy fiber products are reflective in oriented fiber products (Kerodon, Cor. 6.2.4.8, tag
05Z9). Let `F₀ : C₀ → C` be a cocartesian fibration, `F₁ : C₁ → C` a functor and `E = C₀ ×⃗_C C₁` the oriented fiber
product (Part InfinityCategoryFoundations §10.3.1). Then the homotopy fiber product `C₀ ×^h_C C₁` (Part
InfinityCategoryFoundations §2.1.2, read as the full subcategory of `E` on the objects whose arrow is an isomorphism)
is reflective in `E`, and a morphism of `E` is a local equivalence for it if and only if its image in `C₀` is
`F₀`-cocartesian and its image in `C₁` is an isomorphism. The route (Kerodon's): the projection `E → C₁` is a
cocartesian fibration (Part CartesianFibrations §7.4.3, tag 0478); its fiber over an object `Y` of `C₁` is the pullback
along `F₀` of the oriented fiber product `C ×⃗_C {F₁ Y}`, which has a final object, its full subcategory of final objects
being the homotopy fiber product `C ×^h_C {F₁ Y}` (Part InfinityCategoryFoundations §11.3.12, tag 02J2), hence
reflective (§4.1.2); apply §10.1.1 to each fiber and assemble with §10.1.2, covariant transport along `C₁` preserving the
local equivalences because the projection to `C₀` carries cocartesian edges to isomorphisms (Part CartesianFibrations
§7.4.3).

*Needs:* §4.1.2, §10.1.1, §10.1.2; Part CartesianFibrations §7.4.3 (tag 0478); Part InfinityCategoryFoundations §2.1.2
(tag 010B), §10.3.1 (tag 01KF), §11.3.12 (tag 02J2).

**10.1.5.** Prove the case of left fibrations and of arrow ∞-categories (Kerodon, Cor. 6.2.4.9, tag 05ZA; Ex. 6.2.4.10,
tag 05ZB). If in §10.1.4 `F₀` is a left fibration, then for a morphism `w` of `E` the following are equivalent: `w` is
a local equivalence for `C₀ ×^h_C C₁`; its image in `C₁` is an isomorphism; `w` is cartesian for the projection
`E → C₀`. In particular `Isom(C)` is reflective and coreflective in `Fun(Δ[1], C)`, a morphism being a local equivalence
for it exactly when its image under evaluation at `1` is an isomorphism, and a colocal equivalence exactly when its
image under evaluation at `0` is. The route: §10.1.4 with Part CartesianFibrations §1.1.1 (every edge of a left
fibration is cocartesian) and §7.4.3.

*Needs:* §10.1.4; Part CartesianFibrations §1.1.1 (tag 01T7), §7.4.3 (tag 0478); Tau Ceti
`SSet.isom`.

### Examples

- For the cocartesian fibration `N([1]) × C → N([1])` and the reflective subcategory `{1} ⊆ N([1])`, §10.1.1 gives
  `{1} × C` reflective in `N([1]) × C`, with reflection `(0, X) → (1, X)`.
- `Isom(C) ⊆ Fun(Δ[1], C)`: the reflection of `f : X → Y` is the square from `f` to `id_Y` (§10.1.5).

### Dependencies

Layers 4 and 9 (§4.1.1, §4.1.2, §9.2.4). Part CartesianFibrations §1.1, §1.2, §1.3.1, §3.1.6, §3.1.9, §7.4.3. Part
InfinityCategoryFoundations §1.3.13, §2.1, §10.1, §10.3, §10.4, §11.3.

## Layer 11: Fiberwise localization

This layer proves that localizations of the fibers of a cocartesian fibration and of its base assemble into a
localization of the total space (§11.1.4), generalizing the fiberwise equivalence theorem of Part CartesianFibrations
§2.2.3. Throughout, `U : E → C` and `U′ : E′ → C′` are cocartesian fibrations of simplicial sets, whose fibers are
∞-categories.

### 11.1 Localization along cocartesian fibrations

**11.1.1.** Prove the fiberwise criterion over a fixed base (Kerodon, Prop. 6.3.4.2, tag 02LW). Let `F : E → E′` be a
map over `C` (so `C′ = C`) carrying `U`-cocartesian edges to `U′`-cocartesian edges, such that each map of fibers
`F_C : E_C → E′_C` is a localization at a collection `W_C`. Then `F` is a localization at `⋃_C W_C`. The route
(Kerodon's): for an ∞-category `D`, `Fun(E′, D)` and `Fun(E, D)` are the ∞-categories of sections of the relative
exponentials `B′ = Fun(E′/C, D)` and `B = Fun(E/C, D)` (Part InfinityCategoryFoundations §8.3.10, tag 046N), which are
cartesian fibrations over `C` with fibers `Fun(E′_C, D)` and `Fun(E_C, D)` (Part CartesianFibrations §6.1.6, tag 0472);
precomposition `G : B′ → B` preserves cartesian edges and lands in the full simplicial subset `B₀` of fiberwise
`W_C`-inverting functors, which is a cartesian fibration with the same cartesian edges (Part CartesianFibrations
§1.3.12, tag 02R5) because contravariant transport preserves it (Part CartesianFibrations §6.1.7, tag 0473; §7.3.3,
tag 02RR); `G : B′ → B₀` is a fiberwise equivalence, hence an equivalence over `C` (Part CartesianFibrations §2.3.10, tag
028B), and taking sections concludes with §8.1.2.

*Needs:* §8.1.1, §8.1.2; Part CartesianFibrations §1.3.12 (tag 02R5), §2.3.10 (tag 028B), §6.1.6 (tag 0472), §6.1.7
(tag 0473), §7.3.3 (tag 02RR); Part InfinityCategoryFoundations §8.3.10 (tag 046N).

**11.1.2.** Prove that cocartesian fibrations with weakly contractible fibers are localizations (Kerodon, Cor. 6.3.4.3,
tag 02LY). If every fiber `E_C` is weakly contractible, then `U` is a localization at the edges of `E` with degenerate
image in `C`. The route: §11.1.1 for the square with `F = U`, `E′ = C`, each `E_C → {C}` being a localization at all
morphisms by §8.1.4.

*Needs:* §8.1.4, §11.1.1; Tau Ceti `SSet.IsWeaklyContractible`.

**11.1.3.** Prove base change of localizations along cocartesian fibrations (Kerodon, Prop. 6.3.4.4, tag 038W; Cor.
6.3.4.5, tag 038X). Let the square with `F : E → E′` over `F̄ : C → C′` be a pullback, with `U`, `U′` cocartesian
fibrations, and let `F̄` be a localization at `W`. Then `F` is a localization at the `U`-cocartesian edges lying over
`W`; when `U`, `U′` are left fibrations, at `U⁻¹(W)`. The route (Kerodon's): replace `C′` by an ∞-category through an
inner anodyne map (Part InfinityCategoryFoundations §5.2.3, tag 01BQ), extend `U′` along it (Part CartesianFibrations
§6.3.1, tag 029E) and use that the inclusion of total spaces is a categorical equivalence (Part CartesianFibrations
§6.1.4, tag 025H) with §8.1.3 (5); then identify `Fun(E′, D)` and `Fun(E, D)` with sections of the cartesian fibration
`Fun(E′/C′, D) → C′` over `C′` and over `C` (Part CartesianFibrations §6.1.6, tag 0472), in which the images of the
marked edges are cartesian over isomorphisms, hence isomorphisms (Part CartesianFibrations §1.1.3, tag 01TB), and apply
the relative form §8.1.3 (3). For left fibrations every edge is cocartesian (Part CartesianFibrations §1.3.9, tag 01UM).

*Needs:* §8.1.3; Part CartesianFibrations §1.1.3 (tag 01TB), §1.3.9 (tag 01UM), §6.1.4 (tag 025H), §6.1.6 (tag 0472),
§6.3.1 (tag 029E); Part InfinityCategoryFoundations §5.2.3 (tag 01BQ), §8.3.10 (tag 046N).

**11.1.4.** Prove the fiberwise localization theorem (Kerodon, Thm 6.3.4.1, tag 038U). Let a commutative square of
simplicial sets have top map `F : E → E′`, bottom map `F̄ : C → C′` and vertical maps the cocartesian fibrations `U`,
`U′`, such that `F` carries `U`-cocartesian edges to `U′`-cocartesian edges, each map of fibers
`F_C : E_C → E′_{F̄(C)}` is a localization at a collection `W_C` of morphisms of `E_C`, and `F̄` is a localization at a
collection `W` of edges of `C`. Then `F` is a localization at `W⁻ ∪ W⁺`, where `W⁻ = ⋃_C W_C` and `W⁺` is the set of
`U`-cocartesian edges `e` with `U(e) ∈ W`. In Lean this is `isLocalization_of_fiberwise`, with fibers Tau Ceti's
`SSet.fiber`, `F_C = fiberMap U U′ F F̄ sq C` the map of fibers that the commuting square `sq` induces (through
Tau Ceti's `SSet.fiber.lift`), `W⁻` the image of the `W_C` in `E` and cocartesian edges Tau Ceti's
`SSet.Edge.IsCoCartesian`. The route (Kerodon's): factor `F`
through `C ×_{C′} E′`; the projection `C ×_{C′} E′ → E′` is a localization by §11.1.3 and `E → C ×_{C′} E′` by §11.1.1,
and the composite is a localization at the union by §8.1.5 (1), after checking that the edges `(e, f)` with `e ∈ W` and
`f` cocartesian are, up to isomorphism in `Fun_{/C}(Δ[1], C ×_{C′} E′)`, images of edges of `W⁺`.

*Needs:* §8.1.5, §11.1.1, §11.1.3; Part CartesianFibrations §1.3.3 (tag 01UF); §8.1.3 and Part CartesianFibrations
§2.2.3 (used by the Check only).

**Checks.**
- With `C = C′`, `F̄ = id` and `W = ∅` the theorem is §11.1.1; with all `F_C` equivalences and `F̄` an equivalence it
  recovers the fiberwise equivalence theorem (Part CartesianFibrations §2.2.3), by §8.1.3 (1).

### Examples

- If `U : E → C` is the pullback of a left fibration `U′ : E′ → C′` along a localization `C → C′` at `W`, then
  `E → E′` is a localization at `U⁻¹(W)` (§11.1.3).
- The projection `C × K → C` for a weakly contractible simplicial set `K` is a localization at the edges with
  degenerate image in `C`: `K → Δ[0]` is a localization at all edges (§8.1.4), and §8.3.1 takes the product with `C`.
  When `K` is an ∞-category the projection is a cocartesian fibration with fibers `K`, and §11.1.2 gives the same.

### Dependencies

Layer 8 (§8.1.1–§8.1.5, §8.3.1). Part CartesianFibrations §1.1.3, §1.3.3, §1.3.9, §1.3.12, §2.2.3, §2.3.10, §6.1.4,
§6.1.6, §6.1.7, §6.3.1, §7.3.3. Part InfinityCategoryFoundations §5.2.3, §8.3.10.

## Layer 12: Universally localizing morphisms

Localizations are not stable under base change; the maps all of whose base changes are localizations are universally
localizing. This layer proves their closure properties: base change, composition, filtered colimits and gluing along
monomorphisms (§12.1). The planned Part LimitsAndKanExtensions of the family would use them for cofinality (Kerodon,
Cor. 7.2.1.11 and 7.2.1.12).

### 12.1 Universally localizing morphisms

**12.1.1.** Define universally localizing morphisms (Kerodon, Def. 6.3.5.1, tag 02M0; Ex. 6.3.5.2, tag 047T; Rem.
6.3.5.6, tag 02M3; Rem. 6.3.5.7, tag 02M4; Rem. 6.3.5.8, tag 02M5). A map `f : X → S` of simplicial sets is
universally localizing if for every map `S′ → S` the projection `S′ ×_S X → S′` is a localization at some set of edges;
in Lean, `IsUniversallyLocalizing f`, with the projection Mathlib's `CategoryTheory.Limits.pullback.snd`.
API: universally localizing maps are stable under base change; they are weak homotopy equivalences (§8.1.3 (4)); a
cocartesian fibration with weakly contractible fibers is universally localizing (§11.1.2); `X → Δ[0]` is universally
localizing if and only if `X` is weakly contractible (§8.1.4 and §8.3.1).

*Needs:* §8.1.3, §8.1.4, §8.3.1, §11.1.2; Tau Ceti `SSet.IsLocalization`, `SSet.IsWeaklyContractible`.

**Checks.**
- `Δ[n] → Δ[0]` is universally localizing (`Δ[n]` is weakly contractible), and `∂Δ[2] → Δ[0]` is not (Tau Ceti
  `SSet.not_isWeaklyContractible_boundary_two`), although it is surjective; so surjectivity (§12.1.6) is not sufficient.

**12.1.2.** Prove the gluing criterion for localizations (Kerodon, Prop. 6.3.5.3, tag 01N7). In a commutative cube whose
back face, with maps `G : C₀₁ → C₀`, `H : C₀₁ → C₁`, `H′ : C₀ → C` and `G′ : C₁ → C`, is a categorical pushout square,
and whose maps `F₀₁`, `F₀`, `F₁` to the front face `D₀₁ → D₀, D₁ → D` are localizations at `W₀₁`, `W₀ ⊇ G(W₀₁)` and
`W₁ ⊇ H(W₀₁)`, the front face is a categorical pushout square if and only if `F : C → D` is a localization at the union
of the images `H′(W₀)` and `G′(W₁)`. The route (Kerodon's):
for an ∞-category `E`, the cores of the functor ∞-categories form homotopy pullback squares (Part
InfinityCategoryFoundations §8.2), so do their summands on the functors inverting the marked edges (Part
InfinityCategoryFoundations §2.1.21, tag 01GN), and §8.1.2 (3) with homotopy invariance (Part InfinityCategoryFoundations
§2.1.19, tag 0111) concludes.

*Needs:* §8.1.1, §8.1.2; Part InfinityCategoryFoundations §2.1.19 (tag 0111), §2.1.21 (tag 01GN), §8.2 (tag 01F7).

**12.1.3.** Prove the criteria for universally localizing morphisms (Kerodon, Prop. 6.3.5.4, tag 02M1; Cor. 6.3.5.5,
tag 02M2). For `f : X → S` and `T → S` let `W_T` be the edges of `T ×_S X` with degenerate image in `T`. The following
are equivalent: (1) for every `T → S`, `T ×_S X → T` is a localization at `W_T`; (2) `f` is universally localizing; (3)
for every simplex `Δ[n] → S`, `Δ[n] ×_S X → Δ[n]` is a localization at some set of edges; (4) the same at `W_{Δ[n]}`. In
particular a universally localizing `f` is a localization at the edges with degenerate image. The route (Kerodon's): (3)
⇒ (4) by §8.1.5 (2), the isomorphisms of `Δ[n]` being identities; (4) ⇒ (1) by reducing to finite `T` with §8.2.6 and
inducting on the skeletal cell structure (Mathlib `SSet.relativeCellComplex`; Kerodon, Prop. 1.1.4.12, tag 001B), each
cell attached along a pushout of `∂Δ[n] ⊆ Δ[n]`, using §12.1.2 and Part InfinityCategoryFoundations §8.2.31 (tag 01FF).

*Needs:* §8.1.5, §8.2.6, §12.1.2; Part InfinityCategoryFoundations §8.2.31 (tag 01FF), §6.1 (finite simplicial sets);
Mathlib `SSet.relativeCellComplex`, `SSet.skeleton`.

**12.1.4.** Prove the section criterion (Kerodon, Prop. 6.3.5.9, tag 04JT). If `f : X → S` has a section `u` and `u ∘ f`
lies in the connected component of `id_X` in `Fun_{/S}(X, X)`, then `f` is universally localizing. The route: the
hypothesis is stable under base change, so by §12.1.3 it suffices that `f` is a localization at the edges with degenerate
image; on `π₀` of cores (§8.1.2 (4)) injectivity comes from `u` and surjectivity from the edges of `Fun_{/S}(X, X)`,
which are carried to isomorphisms by every `W`-inverting functor.

*Needs:* §8.1.2, §12.1.3; Tau Ceti `SSet.ihomOver`.

**12.1.5.** Prove that boundary inclusions are not weak homotopy equivalences (no numbered statement in Kerodon; used in
the proof of Kerodon, Prop. 6.3.5.10, through `H_n(Δ[n], ∂Δ[n]; ℤ) ≅ ℤ`). For every `n ≥ 0` the simplicial set `∂Δ[n]` is
not weakly contractible, so `∂Δ[n] ⊆ Δ[n]` is not a weak homotopy equivalence. This statement belongs with the homotopy
theory of Kan complexes of Part InfinityCategoryFoundations Layer 6, which does not state it, and is stated here. The
route: for `n = 0, 1`, `∂Δ[n]` is empty or has two components (`π₀`); for `n ≥ 2`, the realization of `∂Δ[n]` is the
boundary of the topological `n`-simplex (Tau Ceti `SSet.isClosedEmbedding_toTop_map_boundary_ι`,
`SSet.range_toTopHomeo_comp_toTop_map_boundary_ι`), homeomorphic to the sphere `S^{n−1}` by radial projection from the
barycentre (Tau Ceti `TauCeti.standardCellSphereToOrderedSimplexBoundary`, from the unit sphere of the sup norm on
`ℝ^n` onto the boundary of the ordered standard simplex), which is not contractible (Tau Ceti
`TauCeti.not_contractibleSpace_sphere`, for any finite-dimensional real normed space); a weakly contractible
simplicial set has a contractible realization (Part InfinityCategoryFoundations §6.2.3, tag 0142, and §6.2.10, tag 012Z:
the unit `X → Sing|X|` is a weak homotopy equivalence and the homotopy category of Kan complexes is that of spaces of CW
type, so the realization of a weak homotopy equivalence `X → Δ[0]` is a homotopy equivalence). The case
`n = 2` is Tau Ceti `SSet.not_isWeaklyContractible_boundary_two`.

*Needs:* Part InfinityCategoryFoundations §6.2.3 (tag 0142), §6.2.10 (tag 012Z); Tau Ceti
`SSet.isClosedEmbedding_toTop_map_boundary_ι`, `SSet.range_toTopHomeo_comp_toTop_map_boundary_ι`,
`TauCeti.standardCellSphereToOrderedSimplexBoundary`, `TauCeti.not_contractibleSpace_sphere`,
`SSet.not_isWeaklyContractible_boundary_two`, `SSet.IsWeaklyContractible`.

**12.1.6.** Prove that universally localizing morphisms are surjective (Kerodon, Prop. 6.3.5.10, tag 02M6). If `f : X → S`
is universally localizing, every simplex of `S` lifts to a simplex of `X`. The route (Kerodon's): if `σ : Δ[n] → S` does
not lift, no simplex of `Δ[n] ×_S X` maps onto `Δ[n]` (a lift of `σ ∘ α` for a surjection `α` would give a lift of `σ`
through a section of `α`), so `∂Δ[n] ×_S X = Δ[n] ×_S X`; both projections are weak homotopy equivalences (§12.1.1), so
`∂Δ[n] ⊆ Δ[n]` would be one, contradicting §12.1.5.

*Needs:* §12.1.1, §12.1.5.

**12.1.7.** Prove that universally localizing morphisms compose (Kerodon, Prop. 6.3.5.11, tag 02M7; Cor. 6.3.5.12, tag
02M8). If `f : X → Y` and `g : Y → Z` are universally localizing, so is `g ∘ f`; and if `f : X → S` is universally
localizing and `K` is weakly contractible, `X × K → X → S` is universally localizing. The route (Kerodon's): after base
change to `Z′ → Z`, the image under `f′` of the edges with degenerate image in `Z′` is the set of edges of `Y′` with
degenerate image in `Z′`, by surjectivity (§12.1.6); then §12.1.3 for `f′` and `g′` and transitivity §8.1.5 (1); the
second statement reduces to `X = Δ[0]` by base change and §12.1.1.

*Needs:* §8.1.5, §12.1.1, §12.1.3, §12.1.6.

**12.1.8.** Prove that universally localizing morphisms are closed under filtered colimits (Kerodon, Prop. 6.3.5.13, tag
02M9). The class of universally localizing morphisms is closed under filtered colimits in the arrow category of
`SSet.{u}`. The route: §12.1.3 (1) and §8.2.6.

*Needs:* §8.2.6, §12.1.3.

**12.1.9.** Prove that universally localizing morphisms glue along monomorphisms (Kerodon, Prop. 6.3.5.14, tag 02MA). In
a commutative cube whose front and back faces are pushout squares of simplicial sets with `S₀₁ → S₀` and `X₀₁ → X₀`
monomorphisms, if `f₀₁`, `f₀` and `f₁` are universally localizing, so is `f`. The route: base change preserves the
hypotheses, so by §12.1.3 it suffices that `f` is a localization at the edges with degenerate image; the faces are
categorical pushout squares (Part InfinityCategoryFoundations §8.2.31, tag 01FF) and §12.1.2 applies.

*Needs:* §12.1.2, §12.1.3; Part InfinityCategoryFoundations §8.2.31 (tag 01FF).

### Examples

- A trivial Kan fibration is universally localizing: it has a section `u` with `u ∘ f` homotopic to `id` over the base
  (§12.1.4).
- The projection `X × K → X` for a weakly contractible `K` is universally localizing (§12.1.7).

### Dependencies

Layers 8 and 11 (§8.1.1–§8.1.5, §8.2.6, §8.3.1, §11.1.2). Part InfinityCategoryFoundations §2.1, §6.1, §6.2, §8.2. Tau
Ceti's realization of simplicial sets and spheres; Mathlib's skeletal cell structure.

## Layer 13: Subdivision, nonsingular simplicial sets and posets

This layer proves that every simplicial set receives a universally localizing map from the nerve of a partially ordered
set (§13.2.4). The first step is that the last vertex map of the subdivision is universally localizing (§13.1.1); the
second replaces an arbitrary simplicial set by a nonsingular one (§13.2.3), whose subdivision is the nerve of a poset.

### 13.1 Subdivision

**13.1.1.** Prove that the last vertex map is universally localizing (Kerodon, Prop. 6.3.6.2, tag 02ME; Rem. 6.3.6.3, tag
02MF). For every simplicial set `S`, the last vertex map `λ_S : Sd(S) → S` (Mathlib `SSet.sd`, Tau Ceti
`TauCeti.SSet.lastVertex`) is universally localizing; in particular it is a weak homotopy equivalence. The route
(Kerodon's): by §12.1.8 reduce to finite `S`, and by §12.1.9 along the skeletal cell structure, `Sd` preserving
colimits and monomorphisms, to `S = Δ[n]`; there `Sd(Δ[n]) = N(Chain[n])` (Mathlib `SSet.stdSimplex.sdIso`; Part
InfinityCategoryFoundations §1.3) and `λ` is the nerve of `max : Chain[n] → [n]`, which has the section `i ↦ {0, …, i}`
with a natural transformation from the identity of `Chain[n]` to the composite over `[n]`, so §12.1.4 applies.

*Needs:* §12.1.4, §12.1.8, §12.1.9; Part InfinityCategoryFoundations §1.3; Mathlib `SSet.sd`, `SSet.stdSimplex.sdIso`,
`SSet.relativeCellComplex`; Tau Ceti `TauCeti.SSet.lastVertex`, `TauCeti.SSet.lastVertex_stdSimplex`; §8.2.2 (used by
the Check only).

**Checks.**
- For `S = Δ[1]`, `Sd(Δ[1])` is the nerve of `{0} ⊂ {0, 1} ⊃ {1}` and `λ` sends `{0} ↦ 0`, `{1}, {0, 1} ↦ 1`; it is a
  localization at the edge `{1} ⊂ {0, 1}`, the only nondegenerate edge with degenerate image, and indeed collapsing that
  edge gives `Δ[1]` (§8.2.2), while the edge `{0} ⊂ {0, 1}` maps to the nondegenerate edge of `Δ[1]`.

**13.1.2.** Prove that the category of simplices maps universally to the subdivision (Kerodon, Variant 6.3.6.4, tag 04JU;
Cor. 6.3.6.5, tag 04JV). For every simplicial set `S`, the comparison `ψ_S : N(Δ_S) → Sd(S)` (Part
InfinityCategoryFoundations §1.3.6) and the composite `λ_S ∘ ψ_S : N(Δ_S) → S` are universally localizing. The route:
`S ↦ N(Δ_S)` preserves colimits (Kerodon, Variant 3.3.3.20, tag 04HQ), so as in §13.1.1 reduce to `Δ[n]`, where
`ψ` is the nerve of `α ↦ im(α)`, which has a section with a natural transformation from the identity over `Sd(S)`
(§12.1.4); the composite by §12.1.7.

*Needs:* §12.1.4, §12.1.7, §12.1.8, §12.1.9, §13.1.1; Part InfinityCategoryFoundations §1.3.6 (tags 04HN, 04HQ).

### 13.2 Nonsingular simplicial sets and posets

**13.2.1.** Prove the closure properties of nonsingular simplicial sets (Kerodon, Rem. 6.3.6.10, tag 02ML; Rem.
6.3.6.11, tag 02MM; Rem. 6.3.6.12, tag 02MN; Lemma 6.3.6.15, tag 02MR). Nonsingular simplicial sets are Mathlib's
`SSet.Nonsingular` (Kerodon, Def. 6.3.6.6, tag 02MG); Mathlib proves that nerves of partial orders, standard simplices
and subcomplexes of nonsingular simplicial sets are nonsingular (Kerodon, Ex. 6.3.6.8, tag 02MJ; Rem. 6.3.6.9, tag
02MK). Prove: a union of nonsingular simplicial subsets is nonsingular; the join of two nonsingular simplicial sets is
nonsingular, in particular the cone `S▷`; a limit of nonsingular simplicial sets is nonsingular; and for nonsingular
`S`, with `A` the poset of simplicial subsets of `S` isomorphic to a standard simplex, `N(A) ≅ Sd(S)`. The route: a
simplex is nondegenerate in a union exactly when it is in a member; the join by the description of its simplices; limits
by Kerodon's argument through products of standard simplices, nerves of products of posets; `N(A) ≅ Sd(S)` from the
identification of `A` with the category of nondegenerate simplices and Part InfinityCategoryFoundations §1.3.7 (tag
00YL).

*Needs:* Part InfinityCategoryFoundations §1.3.7 (tag 00YL), §5.5 (joins); Mathlib `SSet.Nonsingular`,
`SSet.Nonsingular.of_mono`.

**13.2.2.** Prove the poset theorem for nonsingular simplicial sets (Kerodon, Cor. 6.3.6.13, tag 02MP). If `S` is
nonsingular, there are a poset `A` and a universally localizing map `N(A) → S`. The route: §13.1.1 and §13.2.1.

*Needs:* §13.1.1, §13.2.1.

**13.2.3.** Prove the existence of nonsingular resolutions (Kerodon, Prop. 6.3.6.14, tag 02MQ; Rem. 6.3.6.16, tag 02MT).
For every simplicial set `S` there is a universally localizing map `S̃ → S` with `S̃` nonsingular, and `S̃` can be taken
finite when `S` is finite. The route (Kerodon's): construct nonsingular `S̃_k → sk_k(S)` by induction on `k`, attaching
to `S̃_{k−1}` along `T̃₀ = T₀ ×_{sk_{k−1} S} S̃_{k−1}`, with `T = ∐ Δ[k]` over the nondegenerate `k`-simplices and
`T₀ = ∐ ∂Δ[k]`, the products with the cone `T̃₀▷`; the maps are universally localizing by §12.1.7 and §12.1.9 (the cone
being weakly contractible, Part InfinityCategoryFoundations §11.3.15), and nonsingular by §13.2.1; pass to the colimit
by §12.1.8.

*Needs:* §12.1.7, §12.1.8, §12.1.9, §13.2.1; Part InfinityCategoryFoundations §11.3.15; Mathlib `SSet.skeleton`,
`SSet.relativeCellComplex`.

**13.2.4.** Prove that every simplicial set is a universal localization of the nerve of a poset (Kerodon, Thm 6.3.6.1, tag
02MD; Variant 6.3.6.17, tag 02MU). For every simplicial set `S` there are a partially ordered set `A` and a universally
localizing map `N(A) → S`; if `S` is finite, `A` can be taken finite. In Lean these are
`exists_isUniversallyLocalizing_nerve` and `exists_isUniversallyLocalizing_nerve_of_finite`, with Mathlib's `nerve`
and `SSet.Finite`. The route:
compose §13.2.3 with §13.2.2 for `S̃`, by §12.1.7; for finite `S` the resolution is finite and so is the poset of its
simplices.

*Needs:* §12.1.7, §13.2.2, §13.2.3; §12.1.3 and §13.1.1 (used by the Checks only).

**Checks.**
- Every ∞-category `C` is a localization of the nerve of a partially ordered set: by §13.2.4 and §12.1.3, at the edges
  with degenerate image in `C`.
- For `S = Δ[n]`, already nonsingular, `A` can be taken to be `Chain[n]` (§13.1.1).

### Examples

- The circle `Δ[1]/∂Δ[1]` is singular (its nondegenerate edge is not a monomorphism); §13.2.3 resolves it by a finite
  nonsingular simplicial set and §13.2.4 presents it as a universal localization of a finite poset.
- For a poset `P`, `N(P)` is nonsingular and `Sd(N(P))` is the nerve of the poset of nonempty finite chains of `P`.

### Dependencies

Layer 12 (§12.1.3, §12.1.4, §12.1.7–§12.1.9), Layer 8 (§8.2.2). Part InfinityCategoryFoundations §1.3, §5.5, §11.3.15.
Mathlib `SSet.sd`, `SSet.Nonsingular`, `SSet.relativeCellComplex`; Tau Ceti `TauCeti.SSet.lastVertex`.

## Downstream consumers

- The planned Part LimitsAndKanExtensions of the family index would use adjunctions (Layers 2, 3, 6) for the
  preservation of limits by adjoints and the Kan extension adjunction, and universally localizing maps (§12.1,
  §13.2.4) for cofinality (Kerodon, Cor. 7.2.1.11, tag 02NA; Cor. 7.2.1.12, tag 02NB).
- The planned Part YonedaEmbedding of the family index would use the theorem on short morphisms (§7.1.5; Kerodon
  §8.5) and the stability of reflective subcategories under cocartesian fibrations (§10.1.1; Kerodon §8.6), and would
  state the equivalence of ∞-categories `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` on top of §2.2.2 (3) and §6.2.3.
- The planned Part AccessibleAndPresentable of the family index would use reflective subcategories, reflective
  localizations and local objects (Layers 4 and 9).

## Scope and ownership

This roadmap owns adjoint functors between ∞-categories, defined by units and counits compatible up to homotopy (the
form by the mapping-space pairing is GeneralizedCohomology §2.11's, below), and localization in Kerodon's sense: the
complement of the library's bicategorical theory of adjunctions (Layer 1), adjunctions of ∞-categories with their
comparison with `h₂QCat` (Layers 2 and 3), reflective subcategories (Layer 4), correspondences (Layer 5), the local
existence criterion and the space of adjoints (Layer 6), ∞-categories with short morphisms (Layer 7), the theory of
localizations of simplicial sets beyond Tau Ceti's (Layer 8), reflective localizations and local objects (Layer 9),
reflective subcategories of fibrations (Layer 10), fiberwise localization (Layer 11), universally localizing morphisms
(Layer 12) and the poset theorem (Layer 13). The index of the InfinityCategoryTheory family and its Parts
InfinityCategoryFoundations, CartesianFibrations and Straightening refer to this roadmap as the planned fourth Part
AdjunctionsAndLocalizations (Kerodon, chapter 6); the roadmap of that name in the HTT-based family, below, is a
different text. Under that name Part CartesianFibrations assigns to this roadmap the statement that locally
cartesian edges of a cocartesian fibration are cartesian (§5.2.1; Kerodon, Lemma 6.2.5.6, tag 05Q8). The
non-contractibility of `∂Δ[n]` (§12.1.5) belongs with the homotopy theory of Kan complexes of Part
InfinityCategoryFoundations, which does not state it; it is stated here, where it is first used.

Already in the libraries, and cited above rather than restated:
- Mathlib: the strict bicategory `SSet.QCat.bicategory` of ∞-categories; adjunctions in bicategories
  (`CategoryTheory.Bicategory.Adjunction`, `Bicategory.IsLeftAdjoint`, `Bicategory.IsRightAdjoint`; Kerodon, Def.
  6.1.1.1, tag 02CG), adjuncts (`Bicategory.Adjunction.homEquiv₁`, `Bicategory.Adjunction.homEquiv₂`; Kerodon §6.1.2),
  mates and conjugates (`Bicategory.mateEquiv`, `Bicategory.conjugateEquiv`, `Bicategory.conjugateIsoEquiv`; Kerodon,
  Prop. 6.1.3.4, tag 02D8), composition (`Bicategory.Adjunction.comp`; Kerodon, Constr. 6.1.5.1, Prop. 6.1.5.3, Cor.
  6.1.5.4–6.1.5.9), adjoint equivalences (`Bicategory.Equivalence`), adjunctions as absolute Kan extensions and lifts,
  the image of an adjunction under a pseudofunctor (`Pseudofunctor.mapAdjunction`), exact pairings and duals in monoidal
  categories (`ExactPairing`, `HasRightDual`, `rightDualIso`, `tensorLeftHomEquiv`), subdivision `SSet.sd` and
  nonsingular simplicial sets `SSet.Nonsingular` (Kerodon, Def. 6.3.6.6, tag 02MG; Ex. 6.3.6.8, tag 02MJ; Rem. 6.3.6.9,
  tag 02MK).
- Tau Ceti: the localization of a simplicial set at a set of edges (`SSet.functorsInverting`, `SSet.IsLocalization`,
  `SSet.exists_isLocalization`, `SSet.exists_isLocalization_innerFibration`, `SSet.equivalenceAttachment`,
  `SSet.IsLocalization.exists_isCategoricalEquivalence`, `SSet.isLocalization_empty_iff`,
  `SSet.IsLocalization.isLocalization_mapHomotopyCategory`), which is Kerodon's Def. 6.3.1.9 (tag 01MP), Prop. 6.3.2.1
  (tag 01N0), Rem. 6.3.2.2 (tag 01N1) and Rem. 6.3.1.18 (tag 01MV), and with it the comparison with Mathlib's
  localizations of categories; the adjunctions of hom-categories induced by an adjunction
  (`Bicategory.Adjunction.precomp`, `Bicategory.Adjunction.postcomp`) and the reflection of adjunctions along locally
  fully faithful pseudofunctors (`Pseudofunctor.liftAdjunction`); the last vertex map `TauCeti.SSet.lastVertex`.

Boundaries with the planned later Parts of the family index, none of which is consumed here. The index plans limits,
colimits, Kan extensions, cofinality and Theorem A, including the preservation of limits by adjoints and the Kan
extension adjunction, as Part LimitsAndKanExtensions. It plans the Yoneda embedding, presheaves, Hom-functors,
profunctors and idempotent completion as Part YonedaEmbedding, which is also the place of the equivalence of
∞-categories `LFun(C, D) ≃ RFun(D, C)ᵒᵖ` with its naturality (Kerodon, Cor. 8.3.4.10, tag 04B7; HTT, Prop. 5.2.6.2,
p. 360): both sources prove it through the Yoneda embedding, and Part YonedaEmbedding would consume this roadmap
(§7.1.5, §10.1.1), so the equivalence is stated here only on homotopy categories (§2.2.2 (3)) and on cores (§6.2.3). It
plans accessible and presentable ∞-categories, the adjoint functor theorem, localization at a set of morphisms of a
presentable ∞-category and factorization systems as Part AccessibleAndPresentable.

Further subjects lie outside this roadmap, and no section here states them: `Pr^L ≃ (Pr^R)ᵒᵖ` and localizations of
presentable ∞-categories; left exact localizations; mates, Beck–Chevalley conditions and adjointable squares of
∞-categories, of which EnhancedDerivedSheaves §E3.4 states the coherent mate of a square of adjunctions of
∞-categories and its Beck–Chevalley condition; relative adjunctions and adjunctions in families, of which
GeneralizedCohomology §2.11 constructs relative adjunctions over a simplicial base; relative ∞-categories, the
localization functor from relative ∞-categories to ∞-categories, calculus of fractions and localization in families;
derived functors and underlying ∞-categories of model categories; the comparison of adjunctions of ∞-categories with
Mathlib's adjunctions of categories, beyond the nerve Check of §2.2.1; homotopy coherent adjunctions and monads;
duality in monoidal ∞-categories; and monoidal localization.

The HTT-based InfinityCategoryTheory family has a roadmap AdjunctionsAndLocalizations on the same subject (adjunctions
in `SSet.QCat.bicategory`, correspondences, reflective localizations, `C[W⁻¹]`) built on that family's foundations.
This roadmap owns the results the two state in common: the agreement of the definitions of adjunction (HTT, Prop.
5.2.2.8; §5.1.3, §6.1.2), the representability criterion for adjoints (HTT, Prop. 5.2.4.2; §6.1.3), the
characterization of localization functors (HTT, Prop. 5.2.7.4; §4.2.3, §4.3.3), reflective subcategories as the full
subcategories with a left adjoint inclusion (HTT, Prop. 5.2.7.8; §4.2.4), reflective localizations as localizations
(HTT, Prop. 5.2.7.12; §9.1.3) and the theory of the localization at a collection of morphisms beyond Tau Ceti's
(Layer 8). That roadmap is not a supplier here: it rests on the HTT-based family's own Parts
InfinityCategoryFoundations, CartesianFibrations and LimitsAndKanExtensions, not on the Parts cited above, and it uses
Kan extensions, which the index of this roadmap's family plans in Part LimitsAndKanExtensions, after this roadmap.

Neighbouring roadmaps that use the same notions and consume no section here: EnhancedDerivedSheaves §E0.3 and §E3.4
(relative localization at a set of edges, which it takes from BordismFormalGroups F6.5, and `SSet.QCat.bicategory`
with its mates; neighbours of Layers 8 and 2); LocalizationOfDGCategories, which draws its boundary for the
localization of an ∞-category at a collection of morphisms against the HTT-based family's AdjunctionsAndLocalizations
(its §2.4), the notion being the one of Layer 8 above, Tau Ceti's `SSet.IsLocalization`; and PresentableNCategories,
which compares its homotopy bicategory of presentable categories with `SSet.QCat.bicategory`, whose adjunctions §2.2.1
identifies with adjunctions of ∞-categories (a neighbour of Layer 2).

Boundary with GeneralizedCohomology §2.11. Its paragraph "Coherent model diagrams and stable enhancements" plans
statements that coincide with targets here. GeneralizedCohomology §2.11 owns each of them in its own form; the
sections named below are kept variants, each differing as its clause says, and this roadmap does not consume §2.11:
- "adjunctions by the representable mapping-space pairing, unit, counit, triangle comparisons and contractible space
  of choices" is §2.11's in that form. §2.1.2 defines adjunctions instead by units and counits compatible up to
  homotopy, with the unit direction of the Conventions; §3.1.1 and §6.1.2 are the bridge, `η : id_C → G ∘ F` being
  such a unit exactly when the maps `Hom_D(F X, Y) → Hom_C(X, G Y)` built from `G` and `[η_X]` are homotopy
  equivalences; §6.2.2 is the contractibility of the pairs `(G, η)` of the comma `A_F` with `η` such a unit;
- "a fully faithful right adjoint exhibits localization" (HTT, Prop. 5.2.7.12, p. 368) is §2.11's in its form, which
  identifies the functors out of the target with the functors inverting the unit maps. §9.1.3 is the variant for
  localization in Kerodon's sense (Tau Ceti `SSet.IsLocalization`) at the collection `W_F` of morphisms carried to
  isomorphisms, which contains the unit maps, and adds the converse: a localization functor with a right adjoint has a
  fully faithful right adjoint;
- the relative localization `(C, W)` by the categorical homotopy pushout with its functor-space universal property:
  the construction and its universal property are already Tau Ceti's `SSet.equivalenceAttachment` and
  `SSet.exists_isLocalization`, and the explicit models §8.2.2–§8.2.4 are this roadmap's; its preservation of colimits
  of relative diagrams is §2.11's, and §8.2.5, §8.2.6 are the variant for filtered colimits only;
- the Dwyer–Kan (hammock) localization and accessible presheaf localizations are not in this roadmap.

## Exact supplier contracts

### From Mathlib

- `SSet.QCat`, `SSet.QCat.bicategory`, `SSet.QCat.strictBicategory`, `SSet.QCat.catEnrichedOrdinaryCategory`
  (`Mathlib/AlgebraicTopology/Quasicategory/StrictBicategory.lean`): the 1-morphisms are the functors and the
  hom-categories are the homotopy categories `hFun(C, D)`, with whiskering induced by composition of functor
  ∞-categories.
- `CategoryTheory.Bicategory.Adjunction`, `Bicategory.IsLeftAdjoint`, `Bicategory.IsRightAdjoint`,
  `Bicategory.Adjunction.homEquiv₁`, `Bicategory.Adjunction.homEquiv₂`, `Bicategory.Adjunction.comp`,
  `Bicategory.mateEquiv`, `Bicategory.conjugateEquiv`, `Bicategory.conjugateEquiv_comp`, `Bicategory.conjugateEquiv_id`,
  `Bicategory.conjugateIsoEquiv`, `Bicategory.Equivalence`, `Bicategory.Equivalence.mkOfAdjointifyCounit`,
  `Bicategory.Equivalence.adj`, `CategoryTheory.Adjunction.ofCat`, `CategoryTheory.Adjunction.toCat`
  (`Mathlib/CategoryTheory/Bicategory/Adjunction/`).
- `Bicategory.Adjunction.isAbsoluteLeftKan`, `Bicategory.Adjunction.isAbsoluteLeftKanLift`,
  `Bicategory.LeftExtension.IsAbsKan.adjunction`, `Bicategory.LeftLift.IsAbsKan.adjunction`,
  `CategoryTheory.Bicategory.LeftLift`, `CategoryTheory.Bicategory.LeftExtension`
  (`Mathlib/CategoryTheory/Bicategory/Kan/Adjunction.lean`, `Mathlib/CategoryTheory/Bicategory/Extension.lean`): units
  of adjunctions are absolute Kan extensions and lifts, and absolute ones give adjunctions with the given unit.
- `Pseudofunctor.mapAdjunction`, the 1-cell opposite bicategory `Bᵒᵖ` (`Bicategory.Opposite.bicategory`),
  `CategoryTheory.Bicategory.postcomp`, `CategoryTheory.MonoidalSingleObj`.
- `CategoryTheory.ExactPairing`, `CategoryTheory.HasRightDual`, `CategoryTheory.rightDualIso`,
  `CategoryTheory.tensorLeftHomEquiv`, `CategoryTheory.tensorRightHomEquiv`
  (`Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean`): `ExactPairing X Y` has coevaluation `𝟙 ⟶ X ⊗ Y` and evaluation
  `Y ⊗ X ⟶ 𝟙`.
- `CategoryTheory.Adjunction.counit_isIso_of_R_fully_faithful`, `CategoryTheory.Adjunction.fullyFaithfulROfIsIsoCounit`,
  `CategoryTheory.Functor.FullyFaithful`, `CategoryTheory.MorphismProperty.Localization`,
  `CategoryTheory.EnrichedFunctor`, `CategoryTheory.ObjectProperty.FullSubcategory`.
- `CategoryTheory.ihom`, `CategoryTheory.MonoidalClosed.pre`, `SSet.opFunctor`, `SSet.hoFunctor`, `SSet.Edge.CompStruct`,
  `SSet.HomotopyCategory.homMk_comp_homMk`, `SSet.innerAnodyneExtensions`, `SSet.KanComplex`
  (`Mathlib/AlgebraicTopology/SimplicialSet/KanComplex.lean`).
- `SSet.sd`, `SSet.stdSimplex.sdIso` (`Mathlib/AlgebraicTopology/SimplicialSet/Subdivision.lean`); `SSet.Nonsingular`,
  `SSet.Nonsingular.of_mono` (`Mathlib/AlgebraicTopology/SimplicialSet/Nonsingular.lean`); `SSet.skeleton`,
  `SSet.relativeCellComplex` (`Mathlib/AlgebraicTopology/SimplicialSet/Skeleton.lean`).
- For the Lean statements: `SSet.Edge`, `SSet.Edge.mk'`, `SSet.Edge.IsEquivalence`, `SSet.HomotopyCategory.homMk`,
  `CategoryTheory.CatEnrichedOrdinary.Hom` (the 2-morphisms of `SSet.QCat.bicategory`), `SSet.const`, `SSet.ι₀`,
  `SSet.ι₁`, `SSet.stdSimplex.obj₀Equiv` (the vertices of `Δ[1]`), `SSet.Homotopy` (a map `X ⊗ Δ[1] ⟶ Y` between
  two maps), `SSet.Finite`, `CategoryTheory.nerve` of a partially ordered set, the pullback projection
  `CategoryTheory.Limits.pullback.snd`, `SSet.Subcomplex` with its complete lattice structure, and the edges
  `SimplexCategory.mkOfLe`, `SimplexCategory.mkOfSucc` of a simplex.

### From Tau Ceti

- Localization (`TauCeti/AlgebraicTopology/Quasicategory/Localization.lean` and `Localization/`):
  `SSet.functorsInverting`, `SSet.IsLocalization` (a map sending `W` to isomorphisms of `hD` with precomposition a
  categorical equivalence onto `SSet.functorsInverting W E` for every quasicategory `E`),
  `SSet.IsLocalization.fullyFaithfulMapHomotopyCategoryPreApp`, `SSet.IsLocalization.comp_iff`,
  `SSet.IsLocalization.iff_of_isEquivalence`, `SSet.IsLocalization.isLocalization_mapHomotopyCategory`,
  `SSet.IsLocalization.comp_innerAnodyneExtensions`, `SSet.IsLocalization.exists_isCategoricalEquivalence`,
  `SSet.equivalenceAttachment`, `SSet.exists_isLocalization`, `SSet.exists_isLocalization_innerFibration`,
  `SSet.exists_isLocalization_innerFibration_of_degenerate`, `SSet.isLocalization_empty_iff`,
  `SSet.stdSimplex.isLocalization_isTerminalObj₀_from`, `SSet.stdSimplex.not_isLocalization_isTerminalObj₀_from_empty`.
- Quasicategories: `SSet.QCat.IsCategoricalEquivalence`, `SSet.QCat.isCategoricalEquivalence_iff_exists_equivalence`,
  `SSet.QCat.homotopyCategoryFunctor`, `SSet.QCat.homEquiv_eq_mk`, `SSet.IsFullyFaithful`,
  `SSet.fullEnhancedSubcategory`, `SSet.mappingSpace`, `SSet.Edge.isEquivalence_of_kanComplex`, `SSet.ihomObj₀Equiv`,
  `SSet.HomotopyCategory.homMk_surjective`, `SSet.HomotopyCategory.homMk_eq_homMk_iff`,
  `SSet.isEquivalence_ihomHoFunctor_nerve`, `SSet.core`, `SSet.coreHomEquiv`,
  `SSet.CategoricalFibration.fibration_core_map`, `SSet.slice` with `SSet.slice.homEquiv` (maps into a slice as maps out
  of a join) and `SSet.slice.quasicategory` (slices of a quasicategory are quasicategories), `SSet.coslice`,
  `SSet.coslice.restrictionMap`,
  `SSet.coslice.opSliceIso` (the coslice as the opposite of the slice of the opposite), `SSet.comma` (the comma
  simplicial set `A ×_B B_{b/}`) with `SSet.comma.π` and `SSet.comma.toCoslice`, `SSet.coslice.homEquiv` (maps into a
  coslice as maps out of a join), `SSet.join.stdSimplexIso` (`Δ[0] ⋆ Δ[0] ≅ Δ[1]`), `SSet.ihomOver`, `SSet.isom`.
- Morphism spaces: `SSet.mappingSpace` with `SSet.mappingSpace.obj₀Equiv` (its vertices are the edges) and the
  composition `SSet.mappingSpace.comp` (`TauCeti/AlgebraicTopology/Quasicategory/MappingSpace/Composition.lean`: a
  chosen section of the restriction of triangles to their spine followed by the long edge, unique up to homotopy,
  sending two edges to a composite of them); `SSet.rightMappingSpace.postcomp` (postcomposition with an edge on right
  morphism spaces, `TauCeti/AlgebraicTopology/Quasicategory/Postcomposition.lean`).
- Fibrations: `SSet.CartesianFibration`, `SSet.CoCartesianFibration`, `SSet.CoCartesianTransport`,
  `SSet.Edge.IsCartesian`, `SSet.Edge.IsCoCartesian`; fibers `SSet.fiber` (the simplices sent to degeneracies of a
  vertex) with `SSet.fiber.lift`, `SSet.fiber.ι_comp` and the instance making the fiber of an inner fibration a
  quasicategory (`TauCeti/AlgebraicTopology/SimplicialSet/Fiber.lean`).
- Homotopy theory: `SSet.IsWeakHomotopyEquivalence` (bijections on `π₀ Fun(−, Z)` for Kan complexes `Z`),
  `SSet.IsWeaklyContractible`, `SSet.not_isWeaklyContractible_boundary_two`,
  `SSet.isClosedEmbedding_toTop_map_boundary_ι`, `SSet.range_toTopHomeo_comp_toTop_map_boundary_ι`,
  `TauCeti.standardCellSphereToOrderedSimplexBoundary`, `TauCeti.not_contractibleSpace_sphere`.
- Bicategories: `Bicategory.Adjunction.precomp`, `Bicategory.Adjunction.postcomp` with its counit
  `Bicategory.Adjunction.postcomp_counit_app` (at `d` it is `d ◁ ε` between the associator and the right unitor),
  `Pseudofunctor.liftAdjunction`, `Pseudofunctor.adjunctionEquiv`, `TauCeti.Bicategory.Co` (the 2-cell dual).
- Subdivision: `TauCeti.SSet.lastVertex`, `TauCeti.SSet.lastVertex_stdSimplex`.

### From TauCetiRoadmap.InfinityCategoryFoundations

Part InfinityCategoryFoundations of the family, cited by section and tag: §1.1 (homotopies and homotopy inverses, tags
00U2, 03X4), §1.3 (subdivision and `ψ_X`, §1.3.6, §1.3.7; the fiberwise criteria §1.3.13, §1.3.15), §2.1 (homotopy fiber
products and homotopy pullback squares, §2.1.2, §2.1.13, §2.1.19, §2.1.21), §3.3.9, §3.3.10 (truncated Kan complexes and their homotopy invariance), §3.3.19 (`n`-truncations), §5.2 (inner
anodyne maps, the functorial factorizations §5.2.2, §5.2.3), §5.5 and §5.6 (joins, slices and coslices, tags 018K, 01NT,
02LJ), §6.1 (finite simplicial sets), §6.2.3 and §6.2.10 (comparison with spaces), §7.1–§7.3 (isofibrations, cores and the
pointwise criterion tag 01DK, equivalences tags 01DY, 01E8), §7.6 (tag 01G7, §7.6.2), §7.7.5, §7.9 (`hQCat`, `h₂QCat` as
`SSet.QCat.bicategory`, nerves of categories, §7.9.1–§7.9.5, §7.9.8), §8.2 (categorical pullback and pushout squares,
§8.2.10–§8.2.17, §8.2.31), §8.3.10 (relative exponentials), §10.1 (morphism spaces, tags 01J5, 01JA, 01JB, 01JD), §10.3
(oriented fiber products, §10.3.1, §10.3.9), §10.4 (composition law tag 01PQ, §10.4.9, §10.4.10), §10.5, §11.2–§11.3
(truncated, final and initial objects, §11.3.1, §11.3.8, §11.3.9, §11.3.11, §11.3.12, §11.3.15), §12.1 and §12.3
(fully faithful functors, essential images, tags 01JH, 01JN, 01K0, 058M; the homotopy fiber product criteria §12.1.8,
§12.1.9), §13.1 and §13.3.7 (homotopy `n`-categories, filtered colimits of categorical equivalences), Layer 14 (sizes,
§14.0, §14.1.2, §14.2.2, §14.2.4, §14.3.6). Assumed: the statements as labelled there, for ∞-categories in
`SSet.{u}`.

### From TauCetiRoadmap.CartesianFibrations

Part CartesianFibrations of the family: §1.1.1, §1.1.3, §1.1.4 (cartesian edges), §1.2.1, §1.2.3, §1.2.4, §1.2.7,
§1.2.9, §1.2.12 (morphism-space criteria and locally cartesian edges), §1.3.1, §1.3.3, §1.3.9, §1.3.12 (cartesian
fibrations), §2.1.1 (locally cartesian fibrations), §2.2.3, §2.3 (equivalences over a base, tags 0285, 028B, 028C),
§3.1.3, §3.1.6, §3.1.8, §3.1.9 (covariant and contravariant transport), §3.2.1, §3.2.7, §3.2.10, §3.2.11, §3.2.15
(relative joins and mapping cylinders over `Δ[1]`), §6.1.4, §6.1.6, §6.1.7 (exponentiability and relative exponentials),
§6.3.1 (extension of cocartesian fibrations), §7.3 (parametrized and enriched homotopy transport, tags 02GX, 02RR),
§7.4.3 (projections of oriented fiber products). Assumed: the statements as labelled there.

### From TauCetiRoadmap.Straightening

Part Straightening of the family: §1.4.2 (two-out-of-six for isomorphisms), §3.1 (`QCat`, `QC` and their morphism
spaces, tags 0209, 020D, 020F), §4.2.1 (covariant transport representations), §5.7.1, §5.7.3, §5.7.4, §5.7.8, §5.7.9
(corepresentable functors and initial objects of left fibrations), §7.0.1 (natural transformations of homotopy coherent
nerves induced by simplicial natural transformations).

### From TauCetiRoadmap.ModelCategoryTheory

Part KanQuillen of the ModelCategoryTheory family: §2.2.2 and §2.2.3 (`Ex^∞(X)` is a Kan complex and `X → Ex^∞(X)` is a
monomorphism and a weak homotopy equivalence).

## References

- [Kerodon] J. Lurie, *Kerodon: an online resource for homotopy-coherent mathematics*, kerodon.net, PDF of 25 June 2026:
  chapter 6 (§6.1–§6.3), with Def. 1.4.4.1, Prop. 2.1.5.23, Prop. 1.1.4.12, Prop. 3.3.6.7 and
  Prop. 4.9.1.35 for inputs, and Cor. 8.3.4.10 for the boundary with Part YonedaEmbedding.
- [HTT] J. Lurie, *Higher Topos Theory*, Annals of Mathematics Studies 170, Princeton University Press, 2009; revised
  version of April 9, 2017 on the author's page: Rem. 5.2.1.6, Def. 5.2.2.1 and Rem. 5.2.2.2 (p. 340), Prop. 5.2.2.8
  (p. 343), Prop. 5.2.4.2 (p. 350), Prop. 5.2.6.2 (p. 360), Def. 5.2.7.2 and Prop. 5.2.7.4 (p. 365), Prop. 5.2.7.8 (p.
  367), Prop. 5.2.7.12 (p. 368).
