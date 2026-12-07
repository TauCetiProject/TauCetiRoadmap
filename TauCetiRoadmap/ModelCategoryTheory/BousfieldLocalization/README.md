# Roadmap: left Bousfield localization and presentations of combinatorial model categories

**Summary.** This roadmap constructs the left Bousfield localization of a simplicial model category at a
set of maps, and proves that every combinatorial model category is Quillen equivalent to a localization
of a category of simplicial presheaves.

It builds on Parts ModelCategories, ReedyCategories, KanQuillen, MonoidalModelCategories and
EnrichedHomotopyTheory.

- **Local objects (Layer 1).** Local objects and local equivalences in a simplicial model category.
- **Localization (Layer 2).** Existence, universal property and classification of left Bousfield
  localizations.
- **Presentations (Layer 3).** Cosimplicial resolutions, the universal property of simplicial presheaves,
  and Dugger's theorem.

**Headline theorems.**
- For a left proper combinatorial simplicial model category and a small set `S` of cofibrations, the
  cofibrations and the `S`-local equivalences form a left proper combinatorial simplicial model structure
  whose fibrant objects are the fibrant `S`-local objects (§2.1).
- Every combinatorial model category is Quillen equivalent to a left Bousfield localization of the
  projective model structure on simplicial presheaves on a small category, hence to a left proper
  combinatorial simplicial model category (§3.3).

## How to read the build

Layer 1 defines local objects and local equivalences through derived mapping spaces and gives the lifting
criterion that turns locality into a right lifting property. Layer 2 builds the localized model structure
by Smith's theorem and proves the statements that make it usable. Layer 3 shows that a functor from a small
category to a model category extends, up to homotopy uniquely, to a left Quillen functor from simplicial
presheaves, and that for a combinatorial model category a suitable such functor becomes a Quillen
equivalence after localizing.

## Conventions

Locators such as (HTT, Prop. A.3.7.3) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§2.1.1` here and `Part BousfieldLocalization
§2.1.1` elsewhere, is one target.

- **The ambient category.** `A` is a simplicial model category in the sense of Part MonoidalModelCategories
  §3.1.1, with mapping spaces `Map(X, Y)`; `T` denotes a class of maps of `A` at which one localizes. The
  derived mapping space `RMap(X, Y)` is `Map(QX, RY)` for a cofibrant replacement `QX` and a fibrant
  replacement `RY`, an object of the homotopy category of simplicial sets.
  Check: for `A` simplicial sets, `RMap(X, Y)` is the internal hom into a Kan replacement of `Y`.
- **Local.** An object `Z` is *`T`-local* when `RMap(Y, Z) ⟶ RMap(X, Z)` is an isomorphism for every map
  `X ⟶ Y` of `T`; a map `f` is a *`T`-local equivalence* when `RMap(f, Z)` is an isomorphism for every
  `T`-local `Z`. Lean names carry the prefix `HomotopicalAlgebra`, for instance
  `HomotopicalAlgebra.IsLocalObject`, to keep them apart from Mathlib's `isLocal`.
  Check: for `T` empty every object is local and the local equivalences are the weak equivalences. For `A`
  simplicial sets, `n ≥ 1` and `T` the single map `∂Δ[n + 1] ⟶ Δ[0]`, a Kan complex `Z` is local exactly when
  `π m Z z` is trivial for all `m ≥ n` and all vertices `z`.
- **Localization of a model structure.** A model structure `A'` on the category underlying `A` is a
  *localization* of `A` when it has the same cofibrations and more weak equivalences. Its identity functor
  from `A` is then left Quillen. (HTT, §A.3.7.)
  Check: for sets, the injective–surjective structure is not a localization of the trivial one: the
  cofibrations differ.

## Layer 1: Local objects and local equivalences

### 1.1 Definitions

**1.1.1.** Define `T`-local objects and `T`-local equivalences as in the Conventions. Prove: both notions
depend only on the image of `T` in the homotopy category; local objects are closed under weak equivalence;
weak equivalences are local equivalences; local equivalences have two out of three and are stable under
retracts; a local equivalence between local objects is a weak equivalence. (HTT, §A.3.7, the definitions
before Lemma A.3.7.1.)

*Needs:* Part MonoidalModelCategories §3.2.1, §5.1.2.

**1.1.2.** Prove: for a left proper simplicial model category, a cofibration `i : X ⟶ Y` is a `T`-local
equivalence exactly when `Map(Y, Z) ⟶ Map(X, Z)` is a trivial Kan fibration for every fibrant `T`-local
`Z`. (HTT, Lemma A.3.7.1.)

*Needs:* §1.1.1; Part KanQuillen §2.3.2; Part ModelCategories §3.3.1.

**1.1.3.** Prove: for `T` a set of cofibrations between cofibrant objects, a fibrant object `Z` is `T`-local
exactly when `Z ⟶ ∗` has the right lifting property against the pushout-products of the maps of `T` with the
boundary inclusions `∂Δ[n] ⊆ Δ[n]`.

*Needs:* §1.1.1; Part MonoidalModelCategories §3.1.1.

**1.1.4.** Prove: a simplicial adjunction `F ⊣ G` between simplicial model categories with left proper target
is a Quillen adjunction exactly when `F` preserves cofibrations and `G` preserves fibrant objects. (HTT,
Cor. A.3.7.2.)

*Needs:* §1.1.2; Part MonoidalModelCategories §3.3.1.

### Dependencies

Parts KanQuillen, MonoidalModelCategories.

## Layer 2: Left Bousfield localization

### 2.1 Existence

**2.1.1.** Prove: for a left proper combinatorial simplicial model category `A` and a small set `T` of
cofibrations, there is a model structure `T⁻¹A` on the same category with cofibrations those of `A` and
weak equivalences the `T`-local equivalences; it is combinatorial, simplicial and left proper, and its
fibrant objects are the fibrant `T`-local objects of `A`. (HTT, Prop. A.3.7.3.)

*Proof route.* HTT's: enlarge `T` by the pushout-products of §1.1.3 and a set of generating trivial
cofibrations; the small object argument gives an accessible functor `L` with a natural local equivalence
`X ⟶ L X` to a fibrant local object, and a map is a local equivalence exactly when `L` of it is a weak
equivalence; so the local equivalences are accessible and accessibly embedded; the cofibrations that are
local equivalences are stable under pushout and transfinite composition by §1.1.2; apply Smith's theorem.

*Needs:* §1.1.2, §1.1.3; Part ModelCategories §4.1.3, §4.2.2; Part WeakFactorizationSystems §2.1.3; Part
AccessibleLimits §6.2.1.

**2.1.2.** Prove: for `A` simplicial sets with the Kan–Quillen structure and `T` a small set of
monomorphisms, §2.1.1 holds with local objects and local equivalences tested on internal homs.

*Needs:* §2.1.1; Part MonoidalModelCategories §5.1.1.

**2.1.3.** Define: a model structure `A'` on the category underlying a model category `A` is a *localization*
of `A` when it has the same cofibrations and its weak equivalences contain those of `A`. Prove: the identity
functor is left Quillen from `A` to `A'`; every fibrant object of `A'` is fibrant in `A`; two localizations of
`A` with the same fibrant objects coincide; and `T⁻¹A` is a localization of `A`. (HTT, §A.3.7.)

*Needs:* §2.1.1; Part ModelCategories §2.1.1, §2.3.2.

### 2.2 Universal property and classification

**2.2.1.** Prove: for `A`, `T` as in §2.1.1, a left Quillen functor `F : A ⥤ B` is left Quillen from `T⁻¹A`
exactly when its left derived functor sends the maps of `T` to isomorphisms; for a simplicial Quillen
adjunction between left proper combinatorial simplicial model categories and a localization `A'` of `A`,
the adjunction is Quillen from `A'` exactly when the left derived functor inverts the weak equivalences of
`A'`. (HTT, Prop. A.3.7.9.)

*Needs:* §2.1.1, §1.1.4.

**2.2.2.** Prove: every combinatorial localization of a left proper combinatorial simplicial model category
`A` is `T⁻¹A` for a small set `T` of cofibrations, and `T⁻¹A = T'⁻¹A` exactly when the `T`-local and
`T'`-local objects of the homotopy category coincide. (HTT, Prop. A.3.7.4.)

*Needs:* §2.1.1.

**2.2.3.** Prove: the homotopy category of `T⁻¹A` is equivalent to the full subcategory of the homotopy
category of `A` on the `T`-local objects, and the derived functor of the identity `A ⥤ T⁻¹A` is left adjoint
to its inclusion.

*Needs:* §2.1.1; Part ModelCategories §2.1.3.

**Checks.**

- Localizing simplicial sets at the monomorphism `∂Δ[n + 2] ⊆ Δ[n + 2]`: the local objects are the Kan
  complexes whose homotopy groups vanish above degree `n`, and the localization functor is the Postnikov
  section of Part KanQuillen §5.1.2 up to weak equivalence.
- For `T` empty, `T⁻¹A` is `A`.

### Dependencies

Layer 1; Parts ModelCategories, WeakFactorizationSystems, AccessibleLimits.

## Layer 3: Presentations

### 3.1 Cosimplicial resolutions

**3.1.1.** Define, for a model category `M` with small limits, colimits and functorial factorizations and a
functor `γ : C ⥤ M` from a small category, a *cosimplicial resolution* of `γ`: a functor `Γ : C ⥤ (Δ ⥤ M)`
with a natural weak equivalence from `Γ(c)` to the constant cosimplicial object at `γ(c)`, each `Γ(c)` being
Reedy cofibrant. Prove: one exists, and any two are connected by a zigzag of weak equivalences. (Dugger,
*Universal homotopy theories*, Def. 3.2, Prop. 3.4.)

*Needs:* Part ReedyCategories §4.1.3.

**3.1.2.** Prove: for a simplicial model category `M` and `γ` with cofibrant values, `c ↦ (n ↦ Δ[n] ⊙ γ(c))` is
a cosimplicial resolution of `γ`.

*Needs:* §3.1.1; Part MonoidalModelCategories §5.2.1.

### 3.2 Universality of simplicial presheaves

**3.2.1.** Define `U C`, the category of simplicial presheaves on a small category `C` with the projective
model structure. Prove: it is a left proper combinatorial simplicial model category, and the representable
presheaves, regarded as discrete, are cofibrant. (Dugger, *Universal homotopy theories*, §2.)

*Needs:* Part ModelCategories §6.1.2, §6.1.3; Part EnrichedHomotopyTheory §5.1.1; Part
MonoidalModelCategories §5.1.1.

**3.2.2.** Prove: for a cosimplicial resolution `Γ` of `γ : C ⥤ M`, the functor `U C ⥤ M` sending `X` to the
coend of `X(c)_n · Γ(c)(n)` is left Quillen and its composite with the Yoneda embedding is `Γ(−)(0)`; it is
unique up to a zigzag of natural weak equivalences among left Quillen functors with this property.
(Dugger, *Universal homotopy theories*, Prop. 2.3.)

*Needs:* §3.1.1, §3.2.1; Part ReedyCategories §4.2.1.

### 3.3 Dugger's theorem

**3.3.1.** Prove: for a combinatorial model category `M` there are a regular cardinal `λ` and a small full
subcategory `C` of cofibrant `λ`-presentable objects such that `λ`-filtered colimits in `M` of cofibrant
objects exhibit homotopy colimits, and every object is a `λ`-filtered colimit of objects of `C`. (Dugger,
*Combinatorial model categories have presentations*, Props 2.3, 7.3.)

*Needs:* Part ModelCategories §4.1.2, §4.1.3, §6.2.2.

**3.3.2.** Prove: for `M`, `C` as in §3.3.1 and `L ⊣ R` the Quillen adjunction of §3.2.2 for the inclusion of
`C`, the derived counit `L(Q(R X)) ⟶ X` is a weak equivalence for every fibrant `X`, with `Q` a cofibrant
replacement in `U C`. (Dugger, *Combinatorial model categories have presentations*, Props 3.3, 4.7.)

*Needs:* §3.2.2, §3.3.1.

**3.3.3.** Prove: in the situation of §3.3.2 there is a small set `T` of maps of `U C` such that `L ⊣ R`
induces a Quillen equivalence between `T⁻¹(U C)` and `M`. (Dugger, *Combinatorial model categories have
presentations*, Def. 3.1, Prop. 3.2, Thm 1.1.)

*Needs:* §3.3.2, §2.1.1, §2.2.1; Part ModelCategories §2.2.1.

**3.3.4.** Prove: every combinatorial model category is Quillen equivalent to a left proper combinatorial
simplicial model category; if it is itself simplicial the Quillen equivalence of §3.3.3 may be taken
simplicial, using the resolution of §3.1.2. (Dugger, *Combinatorial model categories have presentations*,
Cor. 1.2; the proof of HTT, Prop. A.3.7.6.)

*Needs:* §3.3.3, §3.1.2.

**Checks.**

- For `M` simplicial sets with the Kan–Quillen structure, `C` the terminal category and `γ` the point, the
  resolution of §3.1.2 is `n ↦ Δ[n]`, `U C` is simplicial sets, and the functor of §3.2.2 is isomorphic to
  the identity.
- In §3.1.1 the degree 0 part `Γ(c)(0)` is cofibrant and weakly equivalent to `γ(c)`, and the coface maps
  `Γ(c)(0) ⟶ Γ(c)(n)` are weak equivalences.

### Dependencies

Layers 1, 2; Parts ModelCategories, ReedyCategories, MonoidalModelCategories, EnrichedHomotopyTheory.

## Downstream consumers

None in the ModelCategoryTheory family.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's orthogonality classes `MorphismProperty.isLocal`
and `ObjectProperty.isLocal` for ordinary categories and the reflectivity of small-orthogonality classes in
locally presentable categories. These are the 1-categorical notions; the notions of this roadmap are
homotopical and carry different names.

Not in this roadmap: right Bousfield localization; localization of model categories that are not
simplicial; localization of enriched categories.

## Exact supplier contracts

### From Mathlib

- `HomotopicalAlgebra.ModelCategory`; `SimplicialCategory`; `SSet.KanComplex`; `MonoidalClosed.pre`.
- `MorphismProperty.IsSmall`, `llp`, `rlp`; `IsLocallyPresentable`.
- `Functor.lan`; `Limits.coend`.
- `CategoryTheory/Localization/Bousfield.lean`: `ObjectProperty.isLocal`, named here only to be
  distinguished.

### From Tau Ceti

- `SSet.IsWeakHomotopyEquivalence`.

### From TauCetiRoadmap.EnrichedCategories

§4.2.1, §4.2.2 (tensors and cotensors), §6.2.1 (enriched Kan extensions).

### From TauCetiRoadmap.ModelCategoryTheory

- Part ModelCategories §2.1.1–§2.2.2, §3.1.4, §3.3.1, §4.1.1–§4.1.3, §4.2.2, §6.1.2, §6.1.3, §6.2.2.
- Part WeakFactorizationSystems §2.1.2, §2.1.3.
- Part ReedyCategories §4.1.3, §4.2.1.
- Part KanQuillen §1.2.1, §2.3.2.
- Part MonoidalModelCategories §3.1.1–§3.3.2, §5.1.1–§5.1.3, §5.2.1, §5.2.2.
- Part EnrichedHomotopyTheory §5.1.1, §5.2.2.

## References

- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). §A.3.7: Lemma A.3.7.1,
  Cor. A.3.7.2, Props A.3.7.3, A.3.7.4, A.3.7.9, and the proof of Prop. A.3.7.6.
- **Dugger I.** Daniel Dugger, *Universal homotopy theories*, Adv. Math. 164 (2001), 144–176,
  [arXiv:math/0007070](https://arxiv.org/abs/math/0007070). §2, Prop. 2.3, Def. 3.2, Prop. 3.4. Cited by
  locator.
- **Dugger II.** Daniel Dugger, *Combinatorial model categories have presentations*, Adv. Math. 164 (2001),
  177–201, [arXiv:math/0007068](https://arxiv.org/abs/math/0007068). Thm 1.1, Cor. 1.2, Prop. 2.3, Def. 3.1,
  Props 3.2, 3.3, 4.7, 7.3. Cited by locator.
