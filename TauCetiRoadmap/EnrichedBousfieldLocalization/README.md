# Roadmap: tractable model categories and enriched left Bousfield localization

**Summary.** This roadmap formalizes Barwick's *On (enriched) left Bousfield localizations of model
categories*: tractable model categories, model structures on sections of diagrams of model categories,
left Bousfield localization of a left proper combinatorial model category that carries no simplicial
enrichment, the behaviour of fibrations under localization, and the left Bousfield localization of a model
category enriched over a tractable monoidal model category, with the local model structures on presheaves
as the main application.

It builds on Parts AccessibleLimits, WeakFactorizationSystems, ModelCategories, ReedyCategories, KanQuillen,
MonoidalModelCategories, EnrichedHomotopyTheory and BousfieldLocalization of the ModelCategoryTheory family.
Part BousfieldLocalization localizes simplicial model categories and leaves the non-simplicial and the
enriched cases out of its scope; they are Layers 3 and 5 here.

- **Tractable model categories (Layer 1).** Combinatorial model categories whose generating cofibrations
  have cofibrant domains; transfer and projective structures.
- **Sections (Layer 2).** Left and right Quillen presheaves, their categories of sections, and the
  injective and projective model structures on them.
- **Localization without a simplicial enrichment (Layer 3).** Homotopy function complexes, local objects,
  and Smith's existence theorem.
- **Fibrations (Layer 4).** Right proper subcategories and the recognition of fibrations of a localization.
- **Enriched localization (Layer 5).** Existence, universal property and monoidal structure.
- **Applications (Layer 6).** Homotopy images, the colimit resolution, homotopy limits of right Quillen
  presheaves, truncation, and local model structures on presheaves.

Headline theorems:

- A combinatorial model category is tractable as soon as its generating cofibrations can be chosen with
  cofibrant domains (§1.1.1).
- For a left proper combinatorial model category `M` and a small set `S` of maps, the model structure
  `L_S M` exists: its cofibrations are those of `M`, its weak equivalences the `S`-local equivalences, its
  fibrant objects the fibrant `S`-local objects; it is left proper and combinatorial, and tractable when `M`
  is (§3.3.1, §3.3.4).
- For a tractable monoidal model category `V`, a left proper tractable `V`-model category `M` and a small
  set `S` of maps, the enriched localization `L_{S/V} M` exists: it is a `V`-model category with the
  cofibrations of `M`, its fibrant objects are the fibrant objects `Z` for which `M(s, Z)` is a weak
  equivalence of `V` for the maps `s` of `S`, and it is initial among `V`-model categories under `M` in
  which `S` becomes invertible (§5.2.1, §5.2.2).
- For a small site `(C, τ)` and a left proper tractable monoidal model category `V` with cofibrant unit,
  `Cᵒᵖ ⥤ V` has a `V`-model structure with the projective cofibrations whose fibrant objects are the
  levelwise fibrant presheaves satisfying `τ`-descent (§6.6.2).

## Conventions

Locators such as (Barwick, Thm 2.11) refer to the editions listed under [References](#references).
Statements are labeled and cited as in the ModelCategoryTheory family: `§3.3.1` here, `Part ModelCategories
§4.2.2` for a statement of a Part of that family. Names in code font that are neither Mathlib's nor a
supplier's are proposed names.

- **Model categories.** As in Part ModelCategories: Mathlib's `HomotopicalAlgebra.ModelCategory`; a model
  structure is a term, and existence theorems produce a term with stated classes. Combinatorial, accessible
  and cofibrantly generated are as in Part ModelCategories §4.1.1, left and right proper as in §3.3.1,
  Quillen adjunctions and equivalences as in §2.1.1 and §2.2.1. Sizes are measured in a universe `w`.
- **Tractable.** A model category is *tractable* when it is combinatorial and there are small sets `I`, `J`
  of maps with cofibrant domains such that the cofibrations are `I.rlp.llp` and the trivial cofibrations
  `J.rlp.llp`. (Barwick, Def. 1.3.)
  Check: the Kan–Quillen model structure is tractable, every simplicial set being cofibrant. More
  generally a combinatorial model category in which every object is cofibrant is tractable.
- **Localization of a model structure.** As in Part BousfieldLocalization §2.1.3: a model structure on the
  same category with the same cofibrations and more weak equivalences.
- **Homotopy function complexes.** For a model category `M` with small limits and colimits, an object `X`
  with a cosimplicial resolution `Γ` (Part BousfieldLocalization §3.1.1, for the functor from the one-object
  category picking `X`) and a fibrant object `Y`, `hMap_Γ(X, Y)` is the simplicial set `n ↦ M(Γⁿ, Y)`. By
  §3.1.1 its class `hMap(X, Y)` in the homotopy category of simplicial sets does not depend on `Γ`, and for
  arbitrary `Y` one takes a fibrant replacement.
  Check: for the trivial model structure on sets (weak equivalences the bijections, every map a cofibration
  and a fibration) the constant cosimplicial object is a resolution and `hMap(X, Y)` is the discrete
  simplicial set on the set of maps `X ⟶ Y`. For the Kan–Quillen structure, `hMap(X, Y)` is the class of the
  internal hom from `X` to a fibrant replacement of `Y` (§3.1.4).
- **Local objects and local equivalences.** For a class `S` of maps of `M`: an object `Z` is *`S`-local*
  when `hMap(B, Z) ⟶ hMap(A, Z)` is an isomorphism in the homotopy category of simplicial sets for every
  `A ⟶ B` in `S`; a map `A ⟶ B` is an *`S`-local equivalence* when `hMap(B, Z) ⟶ hMap(A, Z)` is an
  isomorphism for every `S`-local `Z`. (Barwick, Def. 2.6.)
  Check: for `S` empty every object is local and the local equivalences are the weak equivalences (§3.1.2).
  For simplicial sets and `S` the single map `∂Δ[n+1] ⟶ Δ[n+1]`, `n ≥ 1`, a Kan complex is local exactly
  when its homotopy groups vanish in degrees `≥ n` at every base point.
- **Quillen presheaves.** For a small category `K`, a *right* (respectively *left*) *Quillen presheaf* on
  `K` is a pseudofunctor `F : LocallyDiscrete Kᵒᵖ ⥤ᵖ Cat` together with a model structure on each category
  `F k` such that for every `f : ℓ ⟶ k` the functor `f* : F k ⥤ F ℓ` is right (respectively left) Quillen;
  in particular each `f*` has a left adjoint `f_!` (respectively a right adjoint `f_*`). It is combinatorial,
  tractable or left proper when every `F k` is. (Barwick, Def. 1.24, which uses strict functors; its
  footnote notes that examples are pseudofunctors.)
  Check: the constant pseudofunctor at a model category `M` is both a left and a right Quillen presheaf.
  For a model category `M` and a small subcategory `K` of `M`, `k ↦ Over k` with the pullback functors is a
  right Quillen presheaf on `K`.
- **Sections.** A *right section* of `F` is a family of objects `X k` of `F k` with maps
  `φ f : X ℓ ⟶ f* (X k)` for `f : ℓ ⟶ k`, such that `φ (𝟙 k)` is the component of the unit isomorphism
  `F.mapId` and `φ (g ≫ f)` is `φ g` followed by `g* (φ f)` and the component of `F.mapComp`. A *left
  section* is the same with maps `φ f : f* (X k) ⟶ X ℓ` and the cocycle identities reversed. Maps of sections
  are families of maps commuting with the `φ f`. The categories are `Sectᴿ F` and `Sectᴸ F`, with evaluation
  functors `E k` to `F k`. (Barwick, Def. 1.24, where the identity condition is left implicit and some
  indices are exchanged.)
  Check: for the constant pseudofunctor at `M`, `Sectᴿ F` is `K ⥤ M` and `Sectᴸ F` is `Kᵒᵖ ⥤ M`. For `K` the
  one-object, one-arrow category both are `F` of the object. A right section is the same thing as a functor
  `K ⥤ ∫ᶜ F` to Mathlib's `Pseudofunctor.CoGrothendieck` whose composite with `CoGrothendieck.forget` is
  the identity.
- **Monoidal and enriched model categories.** As in Part MonoidalModelCategories: monoidal model
  categories (§2.1.1, with the unit axiom, a cofibrant unit being the separate class `IsCofibrant (𝟙_ V)`),
  `V`-model categories (§3.1.1: a closed left action `⊙` that is a left Quillen bifunctor, with the unit
  condition), hom objects `M(X, Y)` and cotensors `K ⋔ X`. A *left Quillen `V`-functor* is a left Quillen
  functor with a `Functor.LeftLinear` structure. For maps `i : K ⟶ L` of `V` and `f : A ⟶ B` of `M`, `i □ f`
  is the pushout-product `K ⊙ B ⊔_{K ⊙ A} L ⊙ A ⟶ L ⊙ B`, and `I □ S` the class of all `i □ f` with `i` in
  `I`, `f` in `S`.
- **Enriched local objects.** For a `V`-model category `M` and a class `S` of maps: an object `Z` is
  *`(S/V)`-local* when the derived hom object (Part MonoidalModelCategories §3.2.1) carries every map of `S`
  to an isomorphism `RM(B, Z) ⟶ RM(A, Z)` of the homotopy category of `V`; a map is an *`(S/V)`-local
  equivalence* when the derived hom into every `(S/V)`-local object carries it to an isomorphism. (Barwick,
  Def. 3.17.)
  Check: for chain complexes over a field `k` acting on themselves and `S` the single map `0 ⟶ k`, an
  object is `(S/V)`-local exactly when it is acyclic, while it is `S`-local exactly when its homology
  vanishes in non-negative degrees; so the two notions differ.
- **Generation under homotopy colimits.** A class `G` of objects of a model category *generates it under
  homotopy colimits* when every class of objects that contains `G`, is closed under weak equivalence, and
  contains the point of every cocone exhibiting a homotopy colimit (Part ModelCategories §3.1.1) of a small
  diagram with values in the class, contains every object. (Barwick, Def. 1.3, where the colimits are
  filtered; the applications use only the closure property.)
  Check: the point generates simplicial sets under homotopy colimits; the representable functors generate
  the projective model structure on simplicial presheaves.
- **Homotopy monomorphisms.** A map `f : X ⟶ Y` of a model category is a *homotopy monomorphism* when the
  square with both maps out of `X` the identity and both maps into `Y` equal to `f` is homotopy cartesian
  (Part ModelCategories §3.2.2). (Barwick, Def. 2.36.)
  Check: for the trivial model structure on sets these are the injections. A map of Kan complexes is one
  exactly when it is a weak homotopy equivalence onto a union of path components.
- **Descent.** For a small category `C` with a Grothendieck topology `τ` and a model category `V` with
  small limits, a presheaf `F : Cᵒᵖ ⥤ V` *satisfies `τ`-descent* when for every object `X` and covering
  sieve `R` of `X` the cone with point `F X` over the restriction of a levelwise fibrant replacement of `F`
  to the opposite of the category of arrows of `R` (Mathlib's `Presieve.category`) exhibits a homotopy limit
  (Part ModelCategories §6.2.2). (Barwick, Def. 3.34; this is descent for covering sieves, not for
  hypercovers.)
  Check: for the trivial model structure on sets this is the sheaf condition `Presieve.IsSheaf`. For the
  trivial topology, whose only covering sieves are the maximal ones, every presheaf satisfies descent, the
  category of arrows of a maximal sieve having a terminal object.

## Layer 1: Tractable model categories

### 1.1 Generating sets with cofibrant domains

**1.1.1.** Define tractable model categories as in the Conventions. Prove: a combinatorial model category
is tractable as soon as there is a small set `I` of maps with cofibrant domains whose `I.rlp.llp` is the
class of cofibrations. (Barwick, Def. 1.3, Cor. 1.12.) In `Suggested.lean`, `IsTractableModel` and
`isTractableModel_of_generatingCofibrations`.

*Proof route.* Take a small set `J₀` of generating trivial cofibrations. For every commutative square from
a map `K ⟶ L` of `I` to a map `M ⟶ N` of `J₀`, factor `K ⟶ M` as a cofibration `K ⟶ M'` followed by a weak
equivalence, then `L ⊔_K M' ⟶ N` as a cofibration followed by a weak equivalence `N' ⟶ N`. The maps
`M' ⟶ N'` so obtained are trivial cofibrations with cofibrant domains, they form a small set `J`, and every
square from `I` to a weak equivalence factors through one of them, since it factors through `J₀` by the
solution-set lemma. That lemma then gives `J.rlp.llp` as the class of trivial cofibrations.

*Needs:* Part ModelCategories §4.1.1, §4.2.1; Part WeakFactorizationSystems §2.1.2.

**1.1.2.** Prove: a right-induced model structure (Part ModelCategories §5.1.3) along an adjunction `F ⊣ U`
from a tractable model category to a locally presentable category is tractable; so is a small product of
tractable model categories. (Barwick, Lemma 1.15.)

*Needs:* §1.1.1; Part ModelCategories §2.1.1, §5.1.3, §6.1.1.

**1.1.3.** Prove: a localization (Conventions) of a tractable model category that is combinatorial is
tractable. (Barwick, Prop. 2.15, for left Bousfield localizations.) In `Suggested.lean`,
`isTractableModel_of_cofibrations_eq`.

*Needs:* §1.1.1.

**Checks.**

- The trivial model structure on sets is tractable with `I` the maps `∅ ⟶ 1` and `1 ⊔ 1 ⟶ 1`.
- For a tractable `M` and an object `X`, `Under X` is tractable with generating cofibrations the maps
  `X ⊔ A ⟶ X ⊔ B` for `A ⟶ B` in `I`, whether or not `X` is cofibrant.

### 1.2 Diagram categories

**1.2.1.** Prove: for a tractable model category `M` and a small category `D`, the projective model
structure on `D ⥤ M` is tractable. (Barwick, Thm 1.17.)

*Needs:* §1.1.1; Part ModelCategories §6.1.2, §6.1.3.

**Checks.**

- The generating projective cofibrations `D(d, −) · i` have as domains coproducts of copies of the domain
  of `i`, which are cofibrant levelwise and projectively.

### Dependencies

Layer 1 uses Parts WeakFactorizationSystems and ModelCategories.

## Layer 2: Sections of Quillen presheaves

Throughout, `K` is a small category and `F` a combinatorial right or left Quillen presheaf on `K`
(Conventions).

### 2.1 Categories of sections

**2.1.1.** Define right and left Quillen presheaves and the categories `Sectᴿ F`, `Sectᴸ F` with their
evaluation functors, as in the Conventions. Prove: for a right Quillen presheaf, `Sectᴿ F` has small limits
and colimits and the evaluations `E k` preserve them; for a left Quillen presheaf the same holds for
`Sectᴸ F`. (Barwick, Def. 1.24.)

**2.1.2.** Prove: for a right Quillen presheaf, `E ℓ : Sectᴿ F ⥤ F ℓ` has a left adjoint `D ℓ` with
`E k (D ℓ A)` the coproduct of `f_! A` over the maps `f : ℓ ⟶ k`. For a left Quillen presheaf,
`E ℓ : Sectᴸ F ⥤ F ℓ` has a left adjoint whose value at `k` is the coproduct of `f* A` over the maps
`f : k ⟶ ℓ`, and a right adjoint whose value at `k` is the product of `f_* A` over the maps `f : ℓ ⟶ k`.
(Barwick, the proof of Thm 2.42, for `D`.)

*Needs:* §2.1.1.

**2.1.3.** Prove: `Sectᴿ F` and `Sectᴸ F` are locally presentable. (Barwick, Lemma 1.27.)

*Proof route.* The category of families `X k` with maps `φ f`, without the cocycle identities, is the
joint inserter of the two families of accessible functors `X ↦ X ℓ` and `X ↦ f* (X k)` from the product of
the `F k` to the `F ℓ`, indexed by the maps `f`; the sections are a joint equifier in it; both are
accessible, and §2.1.1 gives the colimits.

*Needs:* §2.1.1; Part AccessibleLimits §1.2.5, §2.1.5, §6.1.1, §7.1.2.

**2.1.4.** Prove: for a functor `a : L ⥤ K` of small categories, restriction along `a` from the sections of
`F` to the sections of the composite of `F` with `a` preserves small limits and colimits and has both
adjoints. (Barwick, Lemma 1.28.)

*Needs:* §2.1.1, §2.1.3; Part AccessibleLimits §7.1.2.

**Checks.**

- For the constant presheaf at `M`, `D ℓ A` is the functor `k ↦ K(ℓ, k) · A`.
- For `K` discrete, `Sectᴿ F` and `Sectᴸ F` are the product of the `F k`.

### 2.2 Model structures

**2.2.1.** Prove: for a combinatorial right Quillen presheaf `F`, `Sectᴿ F` has the *projective* model
structure, whose weak equivalences and fibrations are the maps that every `E k` sends to such. It is
combinatorial, generated by the maps `D k i` for `i` a generating cofibration or trivial cofibration of
`F k`; its cofibrations are levelwise cofibrations; it is tractable, left proper or right proper when every
`F k` is. (Barwick, Thm 1.30, Prop. 1.33.)

*Proof route.* Right-induce along the evaluations to the product of the `F k`. The acyclicity condition
holds because `E k (D ℓ j)` is a coproduct of maps `f_! j`, which are trivial cofibrations, and the `E k`
preserve pushouts and transfinite compositions.

*Needs:* §1.1.2, §2.1.1–§2.1.3; Part ModelCategories §3.3.1, §5.1.3, §6.1.1.

**2.2.2.** Prove: for a combinatorial left Quillen presheaf `F`, `Sectᴸ F` has the *injective* model
structure, whose weak equivalences and cofibrations are the maps that every `E k` sends to such. It is
combinatorial, and left proper or right proper when every `F k` is. (Barwick, Thm 1.32, Prop. 1.33.)

*Proof route.* Left-induce along the evaluations to the product of the `F k`, a left adjoint by §2.1.2. A
map with the right lifting property against the levelwise cofibrations has it against the images of the
generating cofibrations under the left adjoints of the `E k`, which are levelwise cofibrations because the
`f*` are left Quillen; so its components are trivial fibrations and the acyclicity condition of Part
ModelCategories §5.1.2 holds. A small generating set of levelwise cofibrations comes from the cardinality
argument of Simpson, Thm 8.9.2, carried out for sections.

*Needs:* §2.1.1–§2.1.3; Part ModelCategories §3.3.1, §4.2.2, §5.1.2, §6.1.1.

**2.2.3.** Prove: a strong transformation `Θ : F ⟶ G` of right Quillen presheaves with right Quillen
components induces, componentwise, a right Quillen functor `Sectᴿ F ⥤ Sectᴿ G` for the projective
structures, whose left adjoint is given componentwise by the left adjoints of the `Θ k`; the adjunction is
a Quillen equivalence when every component is. The same holds for left Quillen presheaves, left Quillen
components and the injective structures. (Barwick, Lemma 1.25, Prop. 1.34.)

*Needs:* §2.2.1, §2.2.2; Part ModelCategories §2.1.1, §2.2.1.

**Checks.**

- For the constant presheaf at `M` the structures of §2.2.1 and §2.2.2 are the projective structure on
  `K ⥤ M` and the injective structure on `Kᵒᵖ ⥤ M` of Part ModelCategories §6.1.2.
- For `K` the category with two objects and one non-identity arrow `ℓ ⟶ k`, a right section is a map
  `X ℓ ⟶ f* (X k)`, and it is projectively cofibrant exactly when `X ℓ` is cofibrant and `f_! (X ℓ) ⟶ X k` is
  a cofibration.

### Dependencies

Layer 2 uses Layer 1 and Parts AccessibleLimits and ModelCategories.

## Layer 3: Left Bousfield localization without a simplicial enrichment

Throughout, `M` is a model category with small limits, colimits and functorial factorizations, as every
accessible model category is (Part ModelCategories §4.1.2).

### 3.1 Homotopy function complexes

**3.1.1.** Define `hMap_Γ(X, Y)` as in the Conventions. Prove: it is a Kan complex for fibrant `Y`; a weak
equivalence of fibrant objects, and a levelwise weak equivalence of cosimplicial resolutions over a weak
equivalence of objects, induce weak homotopy equivalences; so `hMap` is a functor from the product of the
opposite of the homotopy category of `M` with the homotopy category of `M` to the homotopy category of
simplicial sets; and the set of path components of `hMap(X, Y)` is the set of maps from `X` to `Y` in the
homotopy category of `M`. (Barwick, Scholium 2.3, Notation 2.4, without the hammock localization;
Hirschhorn, Ch. 17.)

*Needs:* Part BousfieldLocalization §3.1.1; Part ReedyCategories §4.1.3, §4.2.2; Part ModelCategories
§1.1.1, §1.1.4.

**3.1.2.** Prove: a map `A ⟶ B` is a weak equivalence exactly when `hMap(B, Z) ⟶ hMap(A, Z)` is an
isomorphism for every fibrant `Z`, and exactly when `hMap(X, A) ⟶ hMap(X, B)` is one for every cofibrant
`X`. (Barwick, Lemma 2.5; Hirschhorn, Thm 17.7.7.)

*Needs:* §3.1.1.

**3.1.3.** Prove: for a Quillen adjunction `F ⊣ G` between model categories with small limits and
colimits, `F` carries a cosimplicial resolution of a cofibrant object to one of its image, and
`hMap(LF X, Y)` is naturally isomorphic to `hMap(X, RG Y)`. For a left Quillen bifunctor `⊗`, cofibrations
`i : K ⟶ L` and `f : A ⟶ B` between cofibrant objects and a fibrant `Z`, with `Hom(B, Z)` the right adjoint
of `− ⊗ B` at `Z`, the square of homotopy function complexes of `K ⊗ A`, `K ⊗ B`, `L ⊗ A`, `L ⊗ B` into `Z`
is homotopy cartesian exactly when `hMap(i □ f, Z)` is an isomorphism, and exactly when the square of
`hMap(L, −)` and `hMap(K, −)` applied to `Hom(B, Z) ⟶ Hom(A, Z)` is homotopy cartesian. (Hirschhorn, §17.4,
Prop. 17.4.16.)

*Needs:* §3.1.1; Part ModelCategories §2.1.1, §2.4.1.

**3.1.4.** Prove: for a simplicial model category, `hMap(X, Y)` is the class of the mapping space from a
cofibrant replacement of `X` to a fibrant replacement of `Y`. (Barwick, Scholium 2.3.)

*Needs:* §3.1.1; Part BousfieldLocalization §3.1.2.

**3.1.5.** Prove: for an accessible `M`, `hMap(−, Z)` carries a cocone exhibiting a homotopy colimit of a
small diagram to a cone exhibiting a homotopy limit of simplicial sets, and `hMap(X, −)` carries a cone
exhibiting a homotopy limit to one; in particular both carry homotopy cocartesian, respectively cartesian,
squares to homotopy cartesian squares. (Hirschhorn, §19.4.)

*Proof route.* Apply §3.1.3 to the Quillen adjunction between the projective structure on diagrams and
`M` given by the colimit and the constant diagram, and identify the homotopy function complex from a
diagram to a constant diagram with the homotopy limit of the levelwise complexes by resolving the diagram
projectively.

*Needs:* §3.1.3; Part ModelCategories §3.1.1, §3.2.2, §6.1.2, §6.2.2.

**Checks.**

- For the Kan–Quillen structure and `X` a point, `hMap(X, Y)` is the class of `Y`.
- For chain complexes over a field with quasi-isomorphisms, the homotopy groups of `hMap(X, Y)` at the
  zero map are the groups of chain homotopy classes of maps from `X` to the shifts of `Y`.

### 3.2 Local objects and local equivalences

**3.2.1.** Define `S`-local objects and `S`-local equivalences as in the Conventions. Prove: both depend
only on the image of `S` in the homotopy category of arrows; local objects are closed under weak
equivalence and under homotopy limits; weak equivalences and the maps of `S` are local equivalences; local
equivalences have two out of three and are stable under retracts; a local equivalence between local objects
is a weak equivalence; in a left proper combinatorial `M` the cofibrations that are local equivalences are
stable under pushout and transfinite composition. For a simplicial model category these are the notions of
Part BousfieldLocalization §1.1.1. (Barwick, Def. 2.6, Lemma 2.13, and the proof of Thm 2.11.)

*Needs:* §3.1.1, §3.1.2, §3.1.4, §3.1.5; Part ModelCategories §3.3.1, §3.3.3.

**3.2.2.** Prove: for a combinatorial `M` and a small `S`, the `S`-local objects form an accessible,
accessibly embedded full subcategory of `M`, and the `S`-local equivalences one of the category of arrows
of `M`. (Barwick, Lemmas 2.9, 2.10.)

*Proof route.* With accessible fibrant replacement and cosimplicial resolution functors, the functor
sending `Z` to the family of maps `hMap_Γ(B, RZ) ⟶ hMap_Γ(A, RZ)` is accessible, and the local objects are
the preimage of the weak homotopy equivalences. The local equivalences are closed under `κ`-filtered
colimits for large `κ` by §3.1.5 and are the preimage of the weak equivalences under an accessible
localization functor built from the local objects.

*Needs:* §3.1.5, §3.2.1; Part ModelCategories §4.1.2, §4.1.3; Part AccessibleLimits §6.2.1, §6.2.2; Part
BousfieldLocalization §3.3.1; Part KanQuillen §1.2.2.

**Checks.**

- For simplicial sets and `S` the map `∂Δ[1] ⟶ Δ[0]`, the local Kan complexes are the empty one and the
  weakly contractible ones, and a map is a local equivalence exactly when its source and target are both
  empty or both non-empty.

### 3.3 The localized model structure

**3.3.1.** Prove: for a left proper combinatorial model category `M` and a small set `S` of maps, there is a
model structure `L_S M` on the same category whose cofibrations are those of `M` and whose weak
equivalences are the `S`-local equivalences. It is left proper and combinatorial, and its fibrant objects
are the fibrant `S`-local objects of `M`. (Barwick, Thm 2.11, whose statement omits the left properness
used in its proof; Hirschhorn, Thm 3.3.19, Prop. 3.4.4.)

*Proof route.* Smith's theorem for the generating cofibrations of `M` and the class of local equivalences:
trivial fibrations of `M` are local equivalences, §3.2.1 gives the stability under pushout and transfinite
composition, §3.2.2 the solution-set condition.

*Needs:* §3.2.1, §3.2.2; Part ModelCategories §4.2.1, §4.2.2, §4.2.4.

**3.3.2.** Prove: `L_S M` is the smallest localization (Conventions) of `M` whose weak equivalences contain
`S`. For a Quillen adjunction `F ⊣ G` from `M` to a model category `N`, `F ⊣ G` is a Quillen adjunction from
`L_S M` exactly when the left derived functor of `F` sends the maps of `S` to isomorphisms, and exactly
when `G` sends fibrant objects to `S`-local objects. (Barwick, Def. 2.6, Lemma 2.7; Hirschhorn,
Thm 3.3.19.) In `Suggested.lean`, `exists_leftBousfieldLocalization` states §3.3.1 through the first
sentence.

*Needs:* §3.1.3, §3.3.1; Part ModelCategories §2.1.1, §2.1.4, §2.3.2.

**3.3.3.** Prove: an object is `S`-local exactly when one, equivalently every, fibrant replacement of it in
`M` is fibrant in `L_S M`; the trivial fibrations of `L_S M` are those of `M`; a fibration of `M` between
fibrant objects of `L_S M` is a fibration of `L_S M`; the homotopy category of `L_S M` is equivalent to the
full subcategory of the homotopy category of `M` on the `S`-local objects, with the derived identity functor
left adjoint to the inclusion. (Barwick, Def. 2.12, Lemma 2.13.)

*Needs:* §3.3.1, §3.3.2; Part ModelCategories §2.3.1.

**3.3.4.** Prove: `L_S M` is tractable when `M` is; and when `M` is a simplicial model category, `L_S M` is
the model structure of Part BousfieldLocalization §2.1.1 for a set of cofibrations representing `S`.
(Barwick, Prop. 2.15.)

*Needs:* §1.1.3, §3.2.1, §3.3.1; Part BousfieldLocalization §1.1.1, §2.1.1.

**Checks.**

- For the trivial model structure on sets and `S` the map `1 ⊔ 1 ⟶ 1`, the local objects are the sets with
  at most one element, and `L_S` has as weak equivalences the maps whose source and target are both empty
  or both non-empty.
- For `S` consisting of weak equivalences, `L_S M` is `M`.

### Dependencies

Layer 3 uses Layer 1 and Parts AccessibleLimits, ModelCategories, ReedyCategories, KanQuillen and
BousfieldLocalization.

## Layer 4: Fibrations in a localization

### 4.1 Right proper subcategories

Throughout, `M` is a model category and `E` an `ObjectProperty` of `M` closed under isomorphism.

**4.1.1.** Define: `E` is *stable under trivial fibrations* when the source of a trivial fibration with
target in `E` is in `E`; *partially left exact* when the pullback of a weak equivalence between objects of
`E` along a fibration between objects of `E` has its vertex in `E`; *admissibly left exact* when the same
holds for the pullback of an arbitrary map between objects of `E`; *right proper* when it is partially left
exact and those pullbacks of weak equivalences are weak equivalences. Prove: the fibrant objects are
admissibly left exact and right proper; the class of all objects is right proper exactly when `M` is.
(Barwick, Def. 2.17, Lemma 2.19; Hirschhorn, Prop. 13.1.2.)

*Needs:* Part ModelCategories §3.3.1, §3.3.4.

**4.1.2.** Prove: let `E`, `E'` be partially left exact, `F` a functor from the full subcategory on `E` to
`M` with a natural weak equivalence from the inclusion, carrying pullback squares along fibrations between
objects of `E` to pullback squares along fibrations. Then the objects `X` of `E` with `F X` in `E'` are
partially left exact, and right proper when `E'` is. (Barwick, Lemma 2.18, Cor. 2.20.)

*Needs:* §4.1.1.

**4.1.3.** Prove: let `E` be right proper and contain the fibrant objects. Every map of `E` factors as a
weak equivalence followed by a fibration through an object of `E`, and as a trivial cofibration followed by
a fibration through an object of `E` when `E` is stable under trivial fibrations. If `E` is moreover
admissibly left exact, pullback squares of objects of `E` along a fibration are homotopy cartesian.
(Barwick, Lemma 2.22, Cor. 2.23, without functoriality of the factorizations.)

*Needs:* §4.1.1; Part ModelCategories §3.2.2, §3.3.4.

**Checks.**

- For the Kan–Quillen structure and `E` all objects, §4.1.2 with `F` Kan's `Ex^∞` and `E'` the Kan complexes
  is the proof of right properness of Part KanQuillen §2.3.1.

### 4.2 Local objects and fibrations

Throughout, `M` is left proper and combinatorial, `S` is a small set of maps, `E` is right proper and
admissibly left exact and contains the fibrant objects, and `loc_E(S)` is the class of `S`-local objects of
`E`.

**4.2.1.** Prove: in `L_S M`, `loc_E(S)` contains the fibrant objects and is right proper and admissibly
left exact, so that pullback squares of objects of `loc_E(S)` along fibrations of `L_S M` are homotopy
cartesian in `L_S M`. If `E` is stable under trivial fibrations then so is `loc_E(S)`, and a map between
objects of `loc_E(S)` is a fibration of `L_S M` exactly when it is a fibration of `M`. In particular, for
`M` right proper, the `S`-local objects are right proper and admissibly left exact in `L_S M`. (Barwick,
Lemmas 2.25, 2.26, Cor. 2.27, Prop. 2.28, Cors 2.29, 2.30.)

*Needs:* §3.1.5, §3.3.1, §3.3.3, §4.1.3.

**4.2.2.** Prove: let `p : Y ⟶ X` be a fibration of `M` and consider commutative squares from `p` to a map
`p' : Y' ⟶ X'` between fibrant `S`-local objects whose two components `Y ⟶ Y'`, `X ⟶ X'` are `S`-local
equivalences. If `X` is in `E` and one such square is homotopy cartesian in `M`, then `p` is a fibration of
`L_S M`. If `X` is in `loc_E(S)` and `p` is a fibration of `L_S M`, then every such square is homotopy
cartesian in `M`. (Barwick, Prop. 2.32, where the replacement `p'` is fibrant in the localization.)

*Proof route.* Factor `p'` in `L_S M` and `X ⟶ X'` in `E`, respectively `loc_E(S)`, by §4.1.3, pull back, and
compare `Y` with the pullback over `X`. The second half uses that a weak equivalence of a localization
between objects fibrant in it is a weak equivalence of the original structure, applied to `Over X`.

*Needs:* §3.3.3, §4.1.3, §4.2.1; Part ModelCategories §3.2.2, §3.2.3, §3.3.1; Mathlib's model structure on
`Over`.

**Checks.**

- For `S` empty, §4.2.2 with `E` the fibrant objects says that a fibration of `M` with fibrant target is
  homotopy cartesian over any fibrant replacement of it.
- For simplicial sets, `E` all objects and `S` the map `∂Δ[3] ⟶ Δ[3]`, whose local Kan complexes are those
  with vanishing homotopy groups in degrees `≥ 2`, the projection `K(ℤ, 1) × K(ℤ, 2) ⟶ K(ℤ, 1)` between Kan
  complexes is a fibration of `M` with local target that is not a fibration of `L_S M`: its square to the
  identity of `K(ℤ, 1)` is not homotopy cartesian.

### Dependencies

Layer 4 uses Layer 3 and Parts ModelCategories and KanQuillen.

## Layer 5: Enriched left Bousfield localization

Throughout, `V` is a tractable monoidal model category, `M` a left proper tractable `V`-model category, and
`S` a small set of maps of `M`.

### 5.1 Enriched local objects

**5.1.1.** Define `(S/V)`-local objects and `(S/V)`-local equivalences as in the Conventions. Prove: both
depend only on the image of `S` in the homotopy category of arrows; weak equivalences are `(S/V)`-local
equivalences; a fibrant object `Z` is `(S/V)`-local exactly when `M(B, Z) ⟶ M(A, Z)` is a weak equivalence
of `V` for one, equivalently every, family of cofibrations `A ⟶ B` between cofibrant objects representing
`S`; for a cofibrant object `K` of `V` and a fibrant `(S/V)`-local `Z`, the cotensor `K ⋔ Z` is
`(S/V)`-local. (Barwick, Def. 3.17.)

*Needs:* Part MonoidalModelCategories §3.1.1, §3.2.1, §3.2.2.

**5.1.2.** Prove: let `I` be a set of generating cofibrations of `V` with cofibrant domains and `S'` a set
of cofibrations between cofibrant objects representing `S`. A fibrant object is `(S/V)`-local exactly when
it is `(I □ S')`-local in the sense of Layer 3, and a map is an `(S/V)`-local equivalence exactly when it is
an `(I □ S')`-local equivalence. (Barwick, the proof of Thm 3.18; Hirschhorn, Prop. 17.4.16, Def. 17.8.1,
Thm 17.8.18.)

*Proof route.* By §3.1.3, a fibrant `Z` is local for `i □ s` exactly when the square of `hMap(L, −)`,
`hMap(K, −)` on the fibration `M(s, Z)` between fibrant objects is homotopy cartesian. If this holds for all
`i` in `I` then `M(s, Z)` has the right lifting property up to homotopy against `I`, hence against `I` by
the homotopy extension property, the domains being cofibrant, and is a trivial fibration; the converse is
§3.1.2. For equivalences: by §5.1.1 the cotensors `K ⋔ Z` of a fibrant local `Z` are local, so `K ⊙ f` is an
`(I □ S')`-local equivalence for every `(I □ S')`-local equivalence `f` between cofibrant objects and every
cofibrant `K`, which by §3.1.2 in `V` says that `M(f, Z)` is a weak equivalence; the converse applies
`hMap` out of a cofibrant replacement of the unit and uses the unit condition.

*Needs:* §3.1.2, §3.1.3, §5.1.1; Part ModelCategories §2.3.1; Part MonoidalModelCategories §3.1.1.

**Checks.**

- For `V` simplicial sets and `I` the boundary inclusions, §5.1.2 says that `(S/V)`-local and `S`-local
  agree, the maps `∂Δ[n] ⊙ B ⊔ Δ[n] ⊙ A ⟶ Δ[n] ⊙ B` being `S`-local equivalences.

### 5.2 Existence and universal property

**5.2.1.** Prove: there is a model structure `L_{S/V} M` on the category of `M`, with the same action of
`V`, such that: it is a `V`-model category; its cofibrations are those of `M`; its weak equivalences are the
`(S/V)`-local equivalences; its fibrant objects are the fibrant `(S/V)`-local objects of `M`; it is left
proper and tractable. It is `L_{I □ S'} M` for `I`, `S'` as in §5.1.2. (Barwick, Thm 3.18, whose proof uses
the description of the weak equivalences before establishing it and whose conclusion (3.18.1) uses an
undefined term; the route here is that of §5.1.2.)

*Proof route.* Take `L_{I □ S'} M`, which is left proper and tractable by §3.3.1 and §3.3.4, with the
stated fibrant objects and weak equivalences by §5.1.2. The unit condition persists, the cofibrations and
cofibrant objects being unchanged and the weak equivalences enlarged. For the pushout-product axiom it
suffices, by the generator criterion, to treat `i` in `I` and `f` a generating trivial cofibration of the
localization with cofibrant domain; then `K ⊙ f` and `L ⊙ f` are local equivalences by §5.1.2, and `i □ f`
is one by two out of three and stability of local trivial cofibrations under pushout.

*Needs:* §1.1.1, §3.3.1, §3.3.4, §5.1.2; Part MonoidalModelCategories §1.1.2, §3.1.1.

**5.2.2.** Prove: `L_{S/V} M` is the smallest localization of `M` that is a `V`-model category for the same
action and whose weak equivalences contain `S`. For a `V`-model category `N` and a Quillen adjunction
`F ⊣ G` from `M` to `N` whose left adjoint is a left Quillen `V`-functor, `F ⊣ G` is a Quillen adjunction
from `L_{S/V} M` exactly when the left derived functor of `F` sends the maps of `S` to isomorphisms, and
exactly when `G` sends fibrant objects to `(S/V)`-local objects. (Barwick, Def. 3.14, Lemma 3.15, and the last paragraph of the proof of Thm 3.18.) In `Suggested.lean`,
`exists_enrichedLeftBousfieldLocalization` states §5.2.1 through the first sentence.

*Needs:* §3.3.2, §5.2.1.

**5.2.3.** Prove: the weak equivalences of `L_S M` are weak equivalences of `L_{S/V} M`; and for `V` the
Kan–Quillen model structure the two model structures coincide.

*Needs:* §3.3.2, §3.3.4, §5.2.2; Part BousfieldLocalization §2.1.1.

**Checks.**

- For chain complexes over a field acting on themselves and `S` the map `0 ⟶ k`, `L_{S/V} M` has all maps
  as weak equivalences, while `L_S M` does not (Conventions).
- For `S` empty, `L_{S/V} M` is `M`.

### 5.3 Monoidal structure

**5.3.1.** Prove: suppose moreover that `M` is a symmetric monoidal model category whose `V`-model structure
is induced by a monoidal left Quillen functor from `V` (Part MonoidalModelCategories §3.1.2), and that a
class `G` of cofibrant objects generates `M` under homotopy colimits and is such that the internal hom from
an object of `G` to a fibrant `(S/V)`-local object is `(S/V)`-local. Then `L_{S/V} M` is a symmetric monoidal
model category for the monoidal structure of `M`. (Barwick, Prop. 3.19.)

*Proof route.* The cofibrant objects `A` for which the internal hom from `A` to every fibrant local object
is local are closed under weak equivalence and homotopy colimits, by §3.2.1, so they are all cofibrant
objects; hence `A ⊗ f` is a local equivalence for cofibrant `A` and local trivial cofibrations `f` with
cofibrant domain, and the generator criterion applies as in §5.2.1.

*Needs:* §3.2.1, §5.2.1; Part MonoidalModelCategories §1.1.2, §2.1.1, §3.1.2.

**Checks.**

- For `M = V` the Kan–Quillen structure with the cartesian product, the hypothesis holds for every `S`
  with `G` the point, the internal hom from the point being the identity functor.

### Dependencies

Layer 5 uses Layers 1 and 3 and Parts ModelCategories, MonoidalModelCategories and BousfieldLocalization.

## Layer 6: Applications

### 6.1 Generation under homotopy colimits

**6.1.1.** Prove: a tractable model category with generating cofibrations `I` with cofibrant domains is
generated under homotopy colimits by the domains and codomains of `I`; a combinatorial model category is
generated under homotopy colimits by a small set of cofibrant objects. If `G` generates an accessible `M` under homotopy
colimits, a map `u` between fibrant objects is a weak equivalence as soon as `hMap(A, u)` is an isomorphism
for every `A` in `G`. (Barwick, Def. 1.3, Cor. 2.35.)

*Needs:* §3.1.2, §3.1.5; Part ModelCategories §3.1.1, §3.2.6, §3.3.5; Part BousfieldLocalization §3.3.1.

### 6.2 Homotopy images

**6.2.1.** Prove: for a left proper combinatorial model category `M` and a fibrant object `Y`, there is a
localization of the model structure of `Over Y` whose fibrant objects are the fibrations `X' ⟶ Y` that are
homotopy monomorphisms. Consequently every map `f : X ⟶ Y` factors as a cofibration `X ⟶ X'` followed by a
fibration `m : X' ⟶ Y` that is a homotopy monomorphism, such that for every homotopy monomorphism
`W ⟶ Y`, composition with `X ⟶ X'` is a bijection from the maps `m ⟶ (W ⟶ Y)` to the maps `f ⟶ (W ⟶ Y)` in
the homotopy category of `Over Y`. (Barwick, Def. 2.36, Thm 2.37, where the universal property is stated in
the homotopy category of `M` and is not determined by the statement.)

*Proof route.* Localize `Over Y` at the fold maps `g ⊔ g ⟶ g` for `g : A ⟶ Y` with `A` in a small set of
cofibrant objects generating `M` under homotopy colimits. A fibration `X' ⟶ Y` is local exactly when the
homotopy fibres of `hMap(A, X') ⟶ hMap(A, Y)` are empty or weakly contractible, which by §3.1.5 and §6.1.1
says that it is a homotopy monomorphism. The factorization is a fibrant replacement, and the universal
property is §3.3.3.

*Needs:* §3.1.5, §3.3.1, §3.3.3, §6.1.1; Part ModelCategories §3.2.2, §3.3.1; Mathlib's model structure on
`Over`.

**Checks.**

- For Kan complexes the factorization of `X ⟶ Y` is through the union of the path components of `Y` that
  meet the image.
- For the trivial model structure on sets it is the image factorization.

### 6.3 The colimit resolution

**6.3.1.** Prove: let `M` be left proper and combinatorial and `K` a small category such that for every
cofibrant object `Z` the identity cocone on the constant diagram exhibits `Z` as its homotopy colimit, as
when `K` has an initial or a terminal object. Then `K ⥤ M` has a localization of the projective structure
whose weak equivalences are the maps inverted by the left derived functor of the colimit and whose fibrant
objects are the levelwise fibrant diagrams isomorphic to a constant diagram in the homotopy category of
`K ⥤ M`; and the adjunction of the colimit and the constant diagram is a Quillen equivalence from it to `M`.
(Barwick, Prop. 2.39, which assumes neither left properness nor anything of `K`; for `K` discrete with two
objects the derived constant-diagram functor is not fully faithful.)

*Needs:* §3.1.3, §3.3.1–§3.3.3, §6.1.1; Part ModelCategories §2.2.1, §6.1.2, §6.1.4, §6.2.2, §6.2.5.

### 6.4 Homotopy limits of right Quillen presheaves

**6.4.1.** Prove: for a left proper combinatorial right Quillen presheaf `F` on a small category `K`, there
is a localization `Sectᴿ_holim F` of the projective structure of §2.2.1 whose fibrant objects are the
levelwise fibrant right sections `X` all of whose structure maps `φ f : X ℓ ⟶ f* (X k)` are weak
equivalences; its weak equivalences between fibrant objects are the levelwise weak equivalences. (Barwick,
Def. 2.41, Thm 2.42, with left properness added.)

*Proof route.* Localize at the maps `D k (f_! A) ⟶ D ℓ A` adjoint to the inclusion of `f_! A` in
`E k (D ℓ A)`, for `f : ℓ ⟶ k` and `A` in a small set of cofibrant objects generating `F ℓ` under homotopy
colimits. By §3.1.3 a fibrant section is local exactly when `hMap(A, φ f)` is an isomorphism for these `A`,
and §6.1.1 concludes.

*Needs:* §2.1.2, §2.2.1, §3.1.3, §3.3.1, §3.3.3, §6.1.1.

**Checks.**

- For the constant presheaf at `M` the fibrant objects are the levelwise fibrant diagrams `K ⥤ M` all of
  whose maps are weak equivalences.
- For `K` a group regarded as a category every right section has invertible structure maps, and
  `Sectᴿ_holim F` is the projective structure.

### 6.5 Truncation

**6.5.1.** Prove: for a left proper combinatorial simplicial model category `M` and an integer `n ≥ −1`,
there is a localization `M_{≤ n}` of `M`, again a left proper combinatorial simplicial model category, whose
fibrant objects are the fibrant objects `Z` such that the mapping space from every cofibrant object to `Z`
is `n`-truncated (`SSet.IsTruncated`, Part KanQuillen §5.1.1); and the identity is a left Quillen functor
from `M_{≤ n+1}` to `M_{≤ n}`. (Barwick, Def. 2.46, Prop. 2.47.)

*Proof route.* Localize at the maps `∂Δ[j+1] ⊙ A ⟶ A` for `j > n` and `A` in a small set of cofibrant
objects generating `M` under homotopy colimits. A Kan complex `T` is `n`-truncated exactly when
`T ⟶ Map(∂Δ[j+1], T)` is a weak homotopy equivalence for all `j > n`.

*Needs:* §3.1.4, §3.1.5, §6.1.1; Part BousfieldLocalization §2.1.1, §2.1.3; Part KanQuillen §5.1.1.

**Checks.**

- For the Kan–Quillen structure the fibrant objects of `M_{≤ n}` are the `n`-truncated Kan complexes, and
  for `n = −1` the empty and the weakly contractible ones.

### 6.6 Local model structures

Throughout, `C` is a small category with a Grothendieck topology `τ`, and `V` is a left proper tractable
monoidal model category with cofibrant unit; `y X · 𝟙` is the presheaf `Y ↦ C(Y, X) · 𝟙_ V`.

**6.6.1.** Prove: `Cᵒᵖ ⥤ V` with the levelwise action of `V` is a `V`-model category for the projective and
for the injective model structure; both are left proper, and the projective one is tractable. The injective
structure is a monoidal model category for the levelwise tensor product. The projective structure
satisfies the pushout-product axiom for the levelwise tensor product exactly when
`(y K × y L) · i` is a projective cofibration, respectively trivial cofibration, for all objects `K`, `L`
and all `i` in a set of generating cofibrations, respectively trivial cofibrations, of `V`; this holds when
`C` has binary products, and the projective structure is then a monoidal model category when `C` also has a
terminal object. (Barwick, Props 3.30–3.32, Cor. 3.33.)

*Needs:* §1.2.1; Part ModelCategories §6.1.2–§6.1.4; Part MonoidalModelCategories §1.1.2, §2.1.1, §3.1.1;
Part EnrichedHomotopyTheory §5.1.1, §5.2.1, §5.3.2.

**6.6.2.** Define `τ`-descent as in the Conventions. Prove: there is a localization of the projective
structure on `Cᵒᵖ ⥤ V`, the *`τ`-local projective* structure, that is a left proper tractable `V`-model
category and whose fibrant objects are the levelwise fibrant presheaves satisfying `τ`-descent; its weak
equivalences between fibrant objects are the levelwise weak equivalences. If the injective structure is
tractable, as when every object of `V` is cofibrant, the same holds for a localization of the injective
structure, the *`τ`-local injective* structure, with fibrant objects the injectively fibrant presheaves
satisfying `τ`-descent. (Barwick, Def. 3.34, Thm 3.36, with left properness of `V` added and tractability of
the injective structure made a hypothesis.)

*Proof route.* Localize, enriched over `V`, at the maps `R · 𝟙 ⟶ y X · 𝟙` for the covering sieves `R` of
`X`. The canonical cocone exhibits `R · 𝟙` as the homotopy colimit of the presheaves `y Y · 𝟙` over the
category of arrows of `R`: levelwise it is the homotopy left Kan extension of a constant diagram at the
cofibrant unit along a discrete opfibration whose fibres are disjoint unions of categories with initial
objects. So the derived hom from `R · 𝟙` to a levelwise fibrant `F` is the homotopy limit of `F` over the
arrows of `R`, and from `y X · 𝟙` it is `F X`.

*Needs:* §5.1.1, §5.2.1, §6.6.1; Part ModelCategories §6.2.2, §6.2.4, §6.2.5; Part MonoidalModelCategories
§3.2.1.

**6.6.3.** Prove: let `D` be a small category with a Grothendieck topology `υ` and `u : D ⥤ C` a functor.
Left Kan extension along `u` and restriction along `u` form a Quillen adjunction from the `υ`-local
projective structure on `Dᵒᵖ ⥤ V` to the `τ`-local projective structure on `Cᵒᵖ ⥤ V` exactly when
restriction along `u` carries levelwise fibrant presheaves satisfying `τ`-descent to presheaves satisfying
`υ`-descent. (Barwick, Prop. 3.37, for morphisms of sites.)

*Needs:* §5.2.2, §6.6.2; Part ModelCategories §6.2.1.

**6.6.4.** Prove: if `C` has finite products and `V` is symmetric, the `τ`-local projective structure is a
symmetric monoidal model category for the levelwise tensor product; so is the `τ`-local injective structure
when the injective structure is tractable. (Barwick, Thm 3.38.)

*Proof route.* §5.3.1 with `G` the presheaves `y W · Z` for `Z` a domain or codomain of a generating
cofibration of `V`. The internal hom from `y W · Z` to `F` is `X ↦ [Z, F (W × X)]`, and descent for it along
a covering sieve `R` of `X` is descent for `F` along the pullback of `R` to `W × X`, the functor `U ↦ W × U`
from the arrows of `R` to those of the pullback sieve having comma categories with initial objects.

*Needs:* §5.3.1, §6.1.1, §6.6.1, §6.6.2; Part ModelCategories §6.2.5.

**Checks.**

- For `V` the trivial model structure on sets with the cartesian product, both local structures have the
  isomorphisms as weak equivalences between fibrant objects, and the fibrant objects are the sheaves of
  sets.
- For `V` the Kan–Quillen structure and the trivial topology, the `τ`-local projective structure is the
  projective structure.
- For `u` the identity of `C` and `υ` a topology with fewer covering sieves than `τ`, §6.6.3 applies.
- For `C` the poset of open subsets of the two-point discrete space with its usual topology and `V` the
  Kan–Quillen structure, a levelwise fibrant presheaf `F` satisfies descent exactly when `F ∅` is weakly
  contractible and the whole space is carried to the homotopy product of the values at the two points.

### Dependencies

Layer 6 uses Layers 1, 2, 3 and 5 and Parts ModelCategories, KanQuillen, MonoidalModelCategories,
EnrichedHomotopyTheory and BousfieldLocalization.

## Downstream consumers

No roadmap cites this one.

## Scope and ownership

Owned here: tractable model categories; categories of sections of Quillen presheaves and their model
structures; homotopy function complexes of model categories without a simplicial enrichment, and the left
Bousfield localization built on them; right proper subcategories and the recognition of fibrations of a
localization; enriched left Bousfield localization; the applications of Layer 6.

Already owned elsewhere, cited and not planned: combinatorial and accessible model categories, Smith's
theorem, induced, projective and injective model structures (Part ModelCategories); cosimplicial
resolutions, left Bousfield localization of simplicial model categories and Dugger's presentation theorem
(Part BousfieldLocalization; Barwick, Def. 2.33, Thm 2.34); monoidal and `V`-model categories, derived hom
objects and the detection of weak equivalences by them (Part MonoidalModelCategories; Barwick, Defs 3.2,
3.10, Lemmas 3.4, 3.5, 3.12, Props 3.8, 3.11).

Not in this roadmap:

- Tractability of the injective model structure on a diagram category and of the injective model structure
  on left sections (asserted in Barwick, Thm 1.32). Simpson records, in the paragraph before §9.4 and in the
  remark after Lemma 15.4.2, that it is not known whether these have generating cofibrations with cofibrant
  domains. §2.2.2 is stated without it and §6.6.2, §6.6.4 take it as a hypothesis.
- The Postnikov model structure on towers, hypercompletion and their spectral analogues (Barwick, Props
  2.48, 2.51, Cor. 2.49, Def. 2.50, Lemma 2.52, Defs 3.22, 3.26, Props 3.23, 3.25, 3.27). The class of
  towers of (2.48.2) is not closed under homotopy pullback, so it is not the class of fibrant objects of a
  left Bousfield localization of the injective structure on towers: for simplicial sets the Postnikov tower
  of `K(ℤ, 2)` and the constant tower at a point satisfy (2.48.2), while the homotopy pullback of the point
  with itself over that tower, which is `K(ℤ, 1)` from level `2` on and a point below, does not, its map from level `2` to level `1` not being an
  isomorphism on fundamental groups.
- The identification of `Sectᴿ_holim` of the loop-space presheaf with a model category of spectra (Barwick,
  Example 2.43).
- The comparison of homotopy function complexes with the hammock localization (Barwick, Scholium 2.3, last
  two maps).
- The converse half of Barwick, Lemma 3.6, which needs a compatibility between the action of `V` and the
  tensor product of `M` that the source does not state.
- Right Bousfield localization and homotopy limits of left Quillen presheaves.
- Descent for hypercovers.

## Exact supplier contracts

### From Mathlib

- `HomotopicalAlgebra.ModelCategory`, `cofibrations`, `fibrations`, `weakEquivalences`,
  `trivialCofibrations`, `IsCofibrant`, `IsFibrant`; `ModelCategory.over`.
- `MorphismProperty.IsSmall`, `llp`, `rlp`; `IsLocallyPresentable`; `ObjectProperty`.
- `Pseudofunctor`, `LocallyDiscrete`, `Pseudofunctor.mapId`, `Pseudofunctor.mapComp`,
  `Pseudofunctor.StrongTrans`; `Pseudofunctor.CoGrothendieck` with `CoGrothendieck.forget`, named in a
  Check.
- `MonoidalCategory.MonoidalLeftAction` with `curriedAction`, `actionRight`; `Functor.LeftLinear`;
  `Functor.PushoutObjObj`.
- `GrothendieckTopology`, `Sieve`, `Presieve.category`, `Presieve.IsSheaf`.

### From Tau Ceti

At the pinned revision, under `TauCeti/AlgebraicTopology/SimplicialSet/`:

- `WeakHomotopyEquivalence.lean`: `SSet.IsWeakHomotopyEquivalence`, used through Part KanQuillen.

### From TauCetiRoadmap.ModelCategoryTheory, Part AccessibleLimits

§1.2.5 (joint equifiers), §2.1.5 (joint inserters), §6.1.1 (inserters and equifiers of accessible functors
are accessible), §6.2.1, §6.2.2 (preimages and intersections of accessibly embedded subcategories), §7.1.2
(adjoint functor theorems).

### From TauCetiRoadmap.ModelCategoryTheory, Part WeakFactorizationSystems

§2.1.2 (the small object argument).

### From TauCetiRoadmap.ModelCategoryTheory, Part ModelCategories

§1.1.1, §1.1.4 (K. Brown's lemma, weak equivalences detected in the homotopy category), §2.1.1, §2.1.4,
§2.2.1 (Quillen adjunctions and equivalences), §2.3.1 (homotopy extension), §2.3.2 (uniqueness of a model
structure), §2.4.1 (left Quillen bifunctors), §3.1.1 (homotopy colimits), §3.2.2, §3.2.3 (homotopy
cartesian squares), §3.2.6, §3.3.5 (gluing), §3.3.1, §3.3.3, §3.3.4 (properness), §4.1.1–§4.1.3, §4.2.1,
§4.2.2, §4.2.4 (combinatorial model categories, Smith's theorem), §5.1.2, §5.1.3 (induced structures),
§6.1.1–§6.1.4 (products, projective and injective structures), §6.2.1, §6.2.2, §6.2.4, §6.2.5 (Kan
extensions, homotopy limits and colimits).

### From TauCetiRoadmap.ModelCategoryTheory, Part ReedyCategories

§4.1.3 (the Reedy weak factorization systems), §4.2.2 (the Reedy model structure).

### From TauCetiRoadmap.ModelCategoryTheory, Part KanQuillen

§1.2.2 (the Kan–Quillen structure is combinatorial), §2.3.1 (right properness), §5.1.1
(`SSet.IsTruncated`).

### From TauCetiRoadmap.ModelCategoryTheory, Part MonoidalModelCategories

§1.1.2 (generator criterion for Quillen bifunctors), §2.1.1 (monoidal model categories), §3.1.1, §3.1.2
(`V`-model categories, change of base), §3.2.1, §3.2.2 (derived hom objects).

### From TauCetiRoadmap.ModelCategoryTheory, Part EnrichedHomotopyTheory

§5.1.1, §5.2.1, §5.3.2 (projective and injective structures on functor categories as `V`-model
categories).

### From TauCetiRoadmap.ModelCategoryTheory, Part BousfieldLocalization

§1.1.1 (local objects in a simplicial model category), §2.1.1 (the localization of a simplicial model
category), §2.1.3 (localizations of a model structure), §3.1.1, §3.1.2 (cosimplicial resolutions), §3.3.1
(filtered colimits and the canonical homotopy colimit).

## References

- **Barwick.** Clark Barwick, *On (enriched) left Bousfield localizations of model categories*,
  [arXiv:0708.2067v2](https://arxiv.org/abs/0708.2067v2). §1: Def. 1.3, Cor. 1.12, Lemma 1.15, Thm 1.17,
  Def. 1.24, Lemmas 1.25, 1.27, 1.28, Thms 1.30, 1.32, Props 1.33, 1.34. §2: Scholium 2.3, Notation 2.4,
  Lemma 2.5, Def. 2.6, Lemmas 2.7, 2.9, 2.10, Thm 2.11, Def. 2.12, Lemma 2.13, Prop. 2.15, Def. 2.17,
  Lemmas 2.18, 2.19, Cor. 2.20, Lemma 2.22, Cor. 2.23, Lemmas 2.25, 2.26, Cor. 2.27, Prop. 2.28,
  Cors 2.29, 2.30, Prop. 2.32, Def. 2.33, Thm 2.34, Cor. 2.35, Def. 2.36, Thm 2.37, Prop. 2.39, Def. 2.41,
  Thm 2.42, Example 2.43, Def. 2.46, Props 2.47, 2.48, Cor. 2.49, Def. 2.50, Prop. 2.51, Lemma 2.52. §3:
  Def. 3.2, Lemmas 3.4–3.6, Prop. 3.8, Def. 3.10, Prop. 3.11, Lemma 3.12, Def. 3.14, Lemma 3.15, Def. 3.17,
  Thm 3.18, Prop. 3.19, Defs 3.22, 3.26, Props 3.23, 3.25, 3.27, Props 3.30–3.32, Cor. 3.33, Def. 3.34,
  Thm 3.36, Prop. 3.37, Thm 3.38.
- **Hirschhorn.** Philip S. Hirschhorn, *Model Categories and Their Localizations*, Mathematical Surveys and
  Monographs 99, American Mathematical Society, 2003. Thm 3.3.19, Prop. 3.4.4, Prop. 13.1.2, Ch. 17, §17.4,
  Prop. 17.4.16, Thm 17.7.7, Def. 17.8.1, Thm 17.8.18, §19.4.
- **Simpson.** Carlos Simpson, *Homotopy Theory of Higher Categories*,
  [arXiv:1001.4071v1](https://arxiv.org/abs/1001.4071v1). Thm 8.9.2; the paragraph before §9.4; the remark
  after Lemma 15.4.2.
