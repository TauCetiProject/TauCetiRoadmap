# Roadmap: weak factorization systems, the small object argument and accessible weak factorization systems

**Summary.** This roadmap develops weak factorization systems to the point where they can be produced and
transported: by the small object argument in a locally presentable category, and by lifting along an
adjunction.

It builds on Mathlib's lifting properties, weak factorization systems and small object argument, and on Part
AccessibleLimits.

- **Lifting classes (Layer 1).** Monotonicity of generated classes, lifting classes along adjunctions, weak
  factorization systems on opposite, slice and product categories, and the two-variable calculus.
- **The small object argument (Layer 2).** Every small set of maps in a locally presentable category admits
  the small object argument, and the factorization functor is accessible.
- **Accessible weak factorization systems (Layer 3).** The definition, and the categories of cloven maps.
- **Lifting along adjunctions (Layer 4).** Left- and right-lifted weak factorization systems.

**Headline theorems.**
- A small set of maps in a locally presentable category admits the small object argument, and the weak
  factorization system it generates is accessible (§2.1, §3.2).
- An accessible weak factorization system lifts along every left adjoint and every right adjoint between
  locally presentable categories, and the lifted system is accessible (§4.2).

## How to read the build

Layer 1 completes Mathlib's calculus of lifting classes. Layer 2 proves the small object argument in the
generality in which it is used, and the accessibility of the functor it produces. Layer 3 defines accessible
weak factorization systems and studies the categories of maps equipped with a chosen lift against their own
factorization, which are categories of coalgebras and algebras for a copointed and a pointed endofunctor.
Layer 4 pulls these categories back along a functor and extracts a factorization from an adjoint; this is
the lifting theorem.

## Conventions

Locators such as (GKR, Thm 2.6, p. 6) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§4.2.1` here and `Part
WeakFactorizationSystems §4.2.1` elsewhere, is one target.

- **Lifting classes.** For a class `W` of maps, `W.llp` is the class of maps with the left lifting property
  against `W` and `W.rlp` the class with the right lifting property (Mathlib). The class *generated* by `I` is
  `I.rlp.llp`; no separate notion of weakly saturated class is introduced. Its closure properties are
  Mathlib's: `W.llp` is stable under small coproducts (`llp_isStableUnderCoproductsOfShape`), and
  `I.rlp.llp` contains the coproducts, pushouts, transfinite composites and retracts of maps of `I`
  (`coproducts_le_llp_rlp`, `pushouts_le_llp_rlp`, `transfiniteCompositions_le_llp_rlp`,
  `retracts_le_llp_rlp`), with `I.rlp.llp.rlp = I.rlp` (`rlp_llp_rlp`).
  Check: in sets, for `I` the single map `∅ ⟶ ∗`, `I.rlp` is the class of surjections and `I.rlp.llp` the
  class of injections; for `I` the single map `∗ ⊔ ∗ ⟶ ∗`, `I.rlp` is the class of injections and
  `I.rlp.llp` the class of surjections.
- **Weak factorization system.** A pair of classes with Mathlib's `IsWeakFactorizationSystem L R`:
  `L.rlp = R`, `R.llp = L`, and every map factors. (GKR, Def. 2.1, p. 5.)
  Check: on sets (injections, surjections) and (surjections, injections) are weak factorization systems;
  (bijections, all maps) is one; (injections, injections) is not, since the map `∗ ⊔ ∗ ⟶ ∗` does not factor.
- **Functorial factorization.** Mathlib's `MorphismProperty.FunctorialFactorizationData L R`, with middle
  object functor `Z : Arrow C ⥤ C` and natural maps `i : left ⟶ Z`, `p : Z ⟶ right`. It induces endofunctors
  `Lfun`, `Rfun` of `Arrow C` with `Lfun f = i_f`, `Rfun f = p_f`, a copoint `ε : Lfun ⟶ 𝟭` with components
  `(𝟙, p_f)` and a point `η : 𝟭 ⟶ Rfun` with components `(i_f, 𝟙)`. (GKR, (2.10), p. 7.)
  Check: for the factorization `X ⟶ X ⊔ Y ⟶ Y` of maps of sets, `Lfun f` is the coproduct inclusion and
  `Rfun f = (f, 𝟙)`; this realizes (injections, surjections), and a map `f` is a retract of `Lfun f` exactly
  when it is injective.
- **Sizes.** A small set of maps is a `MorphismProperty` with `IsSmall.{w}`; locally presentable means
  `IsLocallyPresentable.{w}`; accessible functors are `Functor.IsAccessible.{w}`.
- **Directions of lifting along adjunctions.** Let `(L, R)` be a weak factorization system on `M`. For a left
  adjoint `V : K ⥤ M`, the *left-lifted* pair on `K` is `(L.inverseImage V, (L.inverseImage V).rlp)`. For a
  right adjoint `U : C ⥤ M`, the *right-lifted* pair on `C` is `((R.inverseImage U).llp, R.inverseImage U)`.
  (GKR, (2.2), p. 5.)
  Check: for `U` the forgetful functor from groups to sets and (injections, surjections) on sets, the
  right-lifted right class is the class of surjective homomorphisms and the left class contains the
  inclusion of the trivial group into a free group. For `V` the free group functor from sets to groups and
  the weak factorization system on groups generated by `1 ⟶ ℤ`, the left-lifted left class is the class of
  maps of sets whose image under `V` is a retract of an inclusion `G ⟶ G ∗ F` with `F` free; it contains
  every injection.

## Layer 1: Lifting classes

### 1.1 Closure properties

**1.1.1.** Prove: if `I ≤ J.rlp.llp` then `I.rlp.llp ≤ J.rlp.llp`. (Standard.)

*Needs:* Mathlib `le_llp_iff_le_rlp`, `antitone_llp`.

**1.1.2.** Prove: for an adjunction `F ⊣ G` and a class `I` in the source of `F`,
`(I.map F).rlp = (I.rlp).inverseImage G` and `(I.rlp.llp).map F ≤ (I.map F).rlp.llp`. (Standard.)

*Needs:* Mathlib `Adjunction.hasLiftingProperty_iff`.

**1.1.3.** Prove: a weak factorization system `(L, R)` on `C` induces one on `Cᵒᵖ`, on `Over X` and `Under X`
with the classes created by the forgetful functor, and on a product of categories. A functorial
factorization realizes at most one weak factorization system: its classes are the retracts of the maps
`Lfun f`, respectively `Rfun f`. (GKR, Def. 2.1 and footnote 3, pp. 5–6.)

*Needs:* Mathlib `IsWeakFactorizationSystem`, `RetractArgument.lean`.

### 1.2 The two-variable calculus

**1.2.1.** Prove: let `F : C₁ ⥤ C₂ ⥤ C₃` be part of an adjunction of two variables, and `I₁`, `I₂`, `K`
classes of maps of `C₁`, `C₂`, `C₃` such that the pushout-product of a map of `I₁` with a map of `I₂` lies
in `K.rlp.llp`. Then the pushout-product of a map of `I₁.rlp.llp` with a map of `I₂.rlp.llp` lies in
`K.rlp.llp`. (Hovey, Lemma 4.2.4; Riehl, Lemma 3.10 and Rem. 3.11.)

*Proof route.* Hovey's: transpose twice through the pullback-hom.

*Needs:* Mathlib `rlp_llp_rlp`, `ParametrizedAdjunction.hasLiftingProperty_iff`, `Functor.PushoutObjObj`.

**Checks.**

- For the product of sets and `I₁ = I₂ = {∅ ⟶ ∗}`, the pushout-product of the generator with itself is
  `∅ ⟶ ∗`, and §1.2.1 gives that the pushout-product of two injections is an injection.
- The hypothesis is on generators only: for `I₁ = {∅ ⟶ ∗}`, `I₂ = {∗ ⊔ ∗ ⟶ ∗}` the pushout-product is
  `∗ ⊔ ∗ ⟶ ∗`, and the conclusion says that the pushout-product of an injection with a surjection is a
  surjection.

### Dependencies

Mathlib.

## Layer 2: The small object argument

### 2.1 Locally presentable categories

**2.1.1.** Prove: in a locally presentable category every small set `I` of maps has
`HasSmallObjectArgument` (in `Suggested.lean`, `hasSmallObjectArgument_of_isLocallyPresentable`). (HTT,
Prop. A.1.2.5; Beke, Prop. 1.3.)

*Proof route.* Choose a regular κ for which the sources of the maps of `I` are κ-presentable; then
`IsCardinalForSmallObjectArgument I κ` holds, the preservation clause being κ-presentability of the sources
applied to κ-indexed chains.

*Needs:* Mathlib `IsCardinalForSmallObjectArgument`, `IsCardinalPresentable`, `IsLocallyPresentable`.

**2.1.2.** Prove: for `I` small in a locally presentable category, `(I.rlp.llp, I.rlp)` is a weak
factorization system, whose left class is described by Mathlib's `llp_rlp_of_hasSmallObjectArgument`.
(Standard.)

*Needs:* §2.1.1; Mathlib `llp_rlp_of_hasSmallObjectArgument`, `HasFunctorialFactorization`.

**2.1.3.** Prove: for `I` small in a locally presentable category there is a functorial factorization for
`(I.rlp.llp, I.rlp)` whose middle-object functor `Arrow C ⥤ C` is accessible. (Rosický, Rem. 4.2 (2).)

*Proof route.* For the cardinal κ of §2.1.1, one step of the small object argument is a pushout of a
coproduct indexed by the squares from maps of `I`; the set of such squares is a κ′-accessible functor of the
arrow, for a regular κ′ ≥ κ for which the sources and targets of the maps of `I` are κ′-presentable; the
iteration of length κ is then a colimit of κ′-accessible functors.

*Needs:* §2.1.1; Mathlib `SmallObject.functor`, `SmallObject.iteration`, the accessibility of `Arrow C`.

**2.1.4.** Prove: in a locally presentable category, if the sources and targets of the maps of a small set
`I` are κ-presentable, for a regular cardinal κ, there is a functorial factorization for
`(I.rlp.llp, I.rlp)` whose middle-object functor preserves κ-filtered colimits; in particular it preserves
filtered colimits when they are finitely presentable. (HTT, Prop. A.1.2.5, with its proof.)

*Needs:* §2.1.3.

**Checks.**

- On sets with `I = {∅ ⟶ ∗}` the factorization at κ = ℵ₀ sends `f : X ⟶ Y` to an injection followed by a
  surjection; its middle object after one step is `X ⊔ Y`, which is already a factorization, and the
  functor `f ↦ X ⊔ Y` preserves filtered colimits.
- Smallness of `I` is sufficient, not necessary: the class of all maps between sets of a given universe has
  `I.rlp` the bijections and `I.rlp.llp` all maps, a weak factorization system that is realized by the
  functorial factorization `f = f ≫ 𝟙` although `I` is not small.

### Dependencies

Mathlib.

## Layer 3: Accessible weak factorization systems

### 3.1 The pointed and copointed endofunctors of a factorization

**3.1.1.** Define, for `FunctorialFactorizationData L R` on `C`, the endofunctors `Lfun`, `Rfun` of `Arrow C`
with their copoint `ε` and point `η` of the Conventions (in `Suggested.lean`, `lFun F`, `rFun F`, `copoint F`
and `point F`). (GKR, (2.10), p. 7.)

**3.1.2.** Prove: a functorial factorization, for classes not assumed to form a weak factorization system,
realizes a weak factorization system exactly when every `Lfun f` admits a coalgebra structure for `(Lfun, ε)`
and every `Rfun f` an algebra structure for `(Rfun, η)`. (GKR, Lemma 3.1, p. 10, after Rosický–Tholen,
Thm 2.4.)

*Needs:* §3.1.1, §1.1.3; Part AccessibleLimits §5.1.2.

### 3.2 Accessibility

**3.2.1.** Define: a weak factorization system `(L, R)` on a locally presentable category is *accessible* when
it has a functorial factorization whose middle-object functor `Arrow C ⥤ C` is accessible. This is a
property of the pair of classes (in `Suggested.lean`, `IsAccessibleWFS`). (GKR, Def. 2.4, pp. 5–6; Rosický,
Def. 4.1.)

**3.2.2.** Prove: the weak factorization system generated by a small set of maps in a locally presentable
category is accessible (in `Suggested.lean`, `isAccessibleWFS_of_isSmall`). (Rosický, Rem. 4.2 (2); GKR,
p. 3.)

*Needs:* §2.1.2, §2.1.3.

**3.2.3.** Prove: accessible weak factorization systems are stable under small products of categories and
under passage to `Over X` and `Under X`. (Standard.)

*Needs:* §1.1.3, §3.2.1; Mathlib accessibility of `Over`, `Under`.

### 3.3 Cloven maps

**3.3.1.** Define `Clov(L)` as the category of coalgebras for `(Lfun, ε)` and `Clov(R)` as the category of
algebras for `(Rfun, η)`. An object of `Clov(L)` is a map `f : A ⟶ B` with `s : B ⟶ Z f` such that
`f ≫ s = i_f` and `s ≫ p_f = 𝟙`; an object of `Clov(R)` is `g : C ⟶ D` with `r : Z g ⟶ C` such that
`i_g ≫ r = 𝟙` and `r ≫ g = p_g`. (GKR, Def. 2.8, p. 6.)

*Needs:* §3.1.1; Part AccessibleLimits §5.1.2.

**3.3.2.** Prove: for an accessible weak factorization system, `Clov(L)` and `Clov(R)` are locally
presentable; `Clov(L) ⥤ Arrow C` is a left adjoint isofibration whose image is the class `L`; `Clov(R) ⥤
Arrow C` is a right adjoint isofibration whose image is the class `R`. (GKR, Lemma 2.11, p. 7.)

*Proof route.* Accessibility of both categories by Part AccessibleLimits §6.1.1; the coalgebra category has
colimits created by the forgetful functor and the algebra category has limits, so each is locally
presentable by Part AccessibleLimits §7.1.3 and the adjoints exist by §7.1.2. The image statements are the
retract argument.

*Needs:* §3.3.1; Part AccessibleLimits §5.1.3, §6.1.1, §7.1.2, §7.1.3.

**3.3.3.** Prove: for a weak factorization system `(L, R)` with a functorial factorization, a cloven `L`-map
`(f, s)` and a map `g` of `L` composable with it, `f ≫ g` has a cloven structure `t` such that `(𝟙, g)` is a
morphism `(f, s) ⟶ (f ≫ g, t)` of `Clov(L)`. Dual statement for `R`. (GKR, Lemma 2.12, pp. 7–8.)

*Proof route.* GKR's: `t` is a lift of `g` against `p_{f ≫ g}`, which exists because `L ≤ R.llp`.

*Needs:* §3.3.1.

**Checks.**

- For the factorization `X ⟶ X ⊔ Y ⟶ Y` on sets, a cloven structure on `f` is a map `s : Y ⟶ X ⊔ Y` over `Y`
  extending the inclusion on the image of `f`; it exists exactly when `f` is injective, and is unique then.
  The objects of `Clov(L)` are the injections, and its morphisms are the pullback squares between them: a
  square `(u, v)` commutes with the cloven structures exactly when `v` sends the complement of the image of
  `f` into that of `f'`, which fails for the square from `∅ ⟶ ∗` to `𝟙 : ∗ ⟶ ∗`. A cloven structure on `g`
  is a section of `g`; `Clov(R)` is the category of surjections with a chosen section, its morphisms the
  squares `(u, v)` with `s ≫ u = v ≫ s'`. Neither forgetful functor is full.
- The identity factorization `f = 𝟙 ≫ f` has `Clov(L)` the isomorphisms with their inverses and `Clov(R)`
  all maps.

### Dependencies

Layers 1, 2; Part AccessibleLimits.

## Layer 4: Lifting along adjunctions

### 4.1 Lifted cloven maps

**4.1.1.** Define, for a weak factorization system `(L, R)` on `M`, the left-lifted pair along a left adjoint
and the right-lifted pair along a right adjoint as in the Conventions. Prove
`(L.inverseImage V).rlp.llp = L.inverseImage V` for a left adjoint `V` and
`(R.inverseImage U).llp.rlp = R.inverseImage U` for a right adjoint `U`, so that each lifted pair is a weak
factorization system as soon as it has factorizations. (GKR, (2.2), p. 5.)

*Proof route.* For `V ⊣ G`, `L = R.llp` gives `L.inverseImage V = (R.map G).llp` by §1.1.2 in the opposite
categories, and `W.llp.rlp.llp = W.llp`; dually for `U`, from `R = L.rlp`.

*Needs:* §1.1.2; Mathlib `llp_rlp_llp`, `rlp_llp_rlp`.

**4.1.2.** Prove: for an accessible weak factorization system on `M` and a left adjoint `V : K ⥤ M` between
locally presentable categories, the strict pullback of `Clov(L) ⥤ Arrow M` along `Arrow K ⥤ Arrow M` is
locally presentable, and its projection to `Arrow K` is a left adjoint isofibration whose image is
`L.inverseImage V`. (GKR, (2.13) and Lemma 2.14 (1), p. 8.)

*Proof route.* By §3.3.2 the pullback is along an isofibration, so it is equivalent to the pseudopullback
(Part AccessibleLimits §3.2.2), which is accessible (§6.1.1 there); colimits are created over `Arrow K`
because `V` preserves them and `Clov(L)` has them created; then the adjoint functor theorem.

*Needs:* §3.3.2; Part AccessibleLimits §3.2.2, §6.1.1, §7.1.2.

**4.1.3.** Prove the dual: for a right adjoint `U : C ⥤ M` between locally presentable categories, the strict
pullback of `Clov(R) ⥤ Arrow M` along `Arrow C ⥤ Arrow M` is locally presentable and its projection is a
right adjoint isofibration with image `R.inverseImage U`. (GKR, Lemma 2.14 (2), p. 8.)

*Proof route.* As for §4.1.2, the pullback is accessible. Limits are created over `Arrow C`, which is complete
(Part AccessibleLimits §7.1.1), because `U` preserves them and `Clov(R)` has them created; so the pullback is
accessible and complete, hence locally presentable by Part AccessibleLimits §7.1.3, and the adjoint functor
theorem gives the left adjoint.

*Needs:* §3.3.2; Part AccessibleLimits §3.2.2, §6.1.1, §7.1.1, §7.1.2, §7.1.3.

### 4.2 The lifting theorem

**4.2.1.** Prove: in the situation of §4.1.2, with `G` the right adjoint of the projection, the counit at a
map `f : X ⟶ Y` of `K` has, up to the canonical isomorphism on sources, the form `(𝟙_X, ρ_f)` from a lifted
cloven map `λ_f : X ⟶ E f` to `f`; this defines a factorization `f = λ_f ≫ ρ_f` functorial in `f`. Dual
statement in the situation of §4.1.3. (GKR, Prop. 2.15, p. 9.)

*Needs:* §4.1.2, §4.1.3.

**4.2.2.** Prove: the factorization of §4.2.1 is a functorial factorization for the left-lifted pair, which
is therefore a weak factorization system. Dual statement. (GKR, Prop. 2.17, pp. 9–10.)

*Proof route.* GKR's: §3.3.3 and the terminal property of the counit produce a retraction
`E ρ_f ⟶ E f`, from which every map of `L.inverseImage V` lifts against `ρ_f`.

*Needs:* §3.3.3, §4.2.1.

**4.2.3.** Prove the lifting theorem: an accessible weak factorization system on `M` admits a left-lifting
along every left adjoint `K ⥤ M` and a right-lifting along every right adjoint `C ⥤ M` with `K`, `C` locally
presentable, and both are accessible (in `Suggested.lean`, `isAccessibleWFS_leftLifted` and
`isAccessibleWFS_rightLifted`). (GKR, Thm 2.6, p. 6.)

*Proof route.* The middle-object functor is the composite of `G`, the projection and the codomain functor;
`G` is accessible as a right adjoint between locally presentable categories.

*Needs:* §4.2.2; Part AccessibleLimits §7.1.2.

**4.2.4.** Prove: for `M` and `C` locally presentable, if the weak factorization system on `M` is generated
by a small set `I` and `F ⊣ U` with `U : C ⥤ M`, the right-lifted system on `C` is generated by `I.map F`.
(Standard.)

*Needs:* §1.1.2, §2.1.2.

**Checks.**

- Right-lifting (injections, surjections) from sets to groups along the forgetful functor gives the weak
  factorization system generated by `1 ⟶ ℤ`: right class the surjective homomorphisms, left class the
  retracts of inclusions `G ⟶ G ∗ F` with `F` free.

### Dependencies

Layers 1–3; Part AccessibleLimits.

## Downstream consumers

Part ModelCategories uses §1.1.1–§1.1.3, §2.1.1, §2.1.2, §3.2.1–§3.2.3, §4.1.1, §4.2.3 and §4.2.4. Part
ReedyCategories uses §1.1.2, §1.2.1, §3.2.1, §4.2.3 and §4.2.4. Part CylinderModelStructures uses §1.1.1,
§1.1.3 and §2.1.2. Part MonoidalModelCategories uses §1.2.1. Part BousfieldLocalization uses §2.1.2 and
§2.1.3. The roadmap AlgebraicWeakFactorizationSystems uses §3.1.1, §3.1.2, §3.2.1, §3.3.1, §3.3.2 and
§4.2.3.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's `MorphismProperty.llp` and `rlp` with their Galois
connection and stability properties, `IsWeakFactorizationSystem`, the retract argument,
`FunctorialFactorizationData`, `HasSmallObjectArgument` with the functorial factorization it produces and the
description of `I.rlp.llp` as retracts of transfinite composites of pushouts of coproducts,
`RelativeCellComplex`, the pushout-product and pullback-hom constructions with their lifting adjunction.

Not in this roadmap: model structures and the acyclicity condition (Part ModelCategories); the accessibility
of categories of algebras (Part AccessibleLimits); algebraic weak factorization systems, Garner's small
object argument for a small category of maps and the comparison of accessible weak factorization systems
with accessible algebraic ones (the roadmap AlgebraicWeakFactorizationSystems); enriched weak factorization
systems.

The removal of retracts from `I.rlp.llp` in an accessible category by cell trees (HTT, §A.1.5) is not part of
this roadmap: no statement here or downstream uses it.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory/MorphismProperty/LiftingProperty.lean`: `llp`, `rlp`, `gc_llp_rlp`, `le_llp_rlp`,
  `le_llp_iff_le_rlp`, `antitone_llp`, `antitone_rlp`, `rlp_llp_rlp`, `llp_rlp_llp`,
  `llp_isStableUnderCoproductsOfShape` and the instance `IsStableUnderCoproducts.{w} T.llp`,
  `pushouts_le_llp_rlp`, `coproducts_le_llp_rlp`, `retracts_le_llp_rlp`, `rlp_pushouts`, `rlp_coproducts`,
  `rlp_retracts`. `CategoryTheory/SmallObject/TransfiniteCompositionLifting.lean`:
  `transfiniteCompositions_le_llp_rlp`.
- `MorphismProperty/WeakFactorizationSystem.lean`: `IsWeakFactorizationSystem`, `mk'`.
  `MorphismProperty/RetractArgument.lean`: `RetractArrow.ofLeftLiftingProperty`,
  `RetractArrow.ofRightLiftingProperty`. `MorphismProperty/Factorization.lean`: `MapFactorizationData`,
  `HasFactorization`, `FunctorialFactorizationData`, `FunctorialFactorizationData.functorCategory`,
  `HasFunctorialFactorization`.
- `MorphismProperty/Limits.lean`, `TransfiniteComposition.lean`, `Retract.lean`, `IsSmall.lean`, `Basic.lean`:
  `pushouts`, `coproducts`, `retracts`, `transfiniteCompositions`, `IsStableUnderCobaseChange`,
  `IsStableUnderTransfiniteComposition`, `IsStableUnderRetracts`, `IsSmall`, `MorphismProperty.map`,
  `MorphismProperty.inverseImage`.
- `CategoryTheory/SmallObject/`: `HasSmallObjectArgument`, `IsCardinalForSmallObjectArgument`,
  `SmallObject.functorialFactorizationData`, `llp_rlp_of_hasSmallObjectArgument`,
  `SmallObject.functor` (one step), `SmallObject.iteration`.
- `CategoryTheory/LiftingProperties/`: `HasLiftingProperty`, `Adjunction.hasLiftingProperty_iff`,
  `ParametrizedAdjunction.hasLiftingProperty_iff`. `Limits/Shapes/Pullback/PullbackObjObj.lean`:
  `Functor.PushoutObjObj`, `Functor.PullbackObjObj`, `Functor.leibnizPushout`.
- `CategoryTheory/Presentable/`: as in Part AccessibleLimits, in particular the accessibility of `Arrow C`.
- `CategoryTheory/Monad/`: `Monad`, `Comonad`, `Monad.Algebra`, `Comonad.Coalgebra`.

### From Tau Ceti

None.

### From TauCetiRoadmap.ModelCategoryTheory, Part AccessibleLimits

- §3.2.2 (strict pullbacks along isofibrations).
- §5.1.2, §5.1.3 (algebras for pointed endofunctors and monads, coalgebras; their forgetful functors).
- §6.1.1 (accessibility of inserters, equifiers and pseudopullbacks, hence of categories of algebras and
  coalgebras).
- §7.1.1 (completeness), §7.1.2 (adjoint functor theorems), §7.1.3 (an accessible category is complete
  exactly when it is cocomplete).

## References

- **GKR.** Richard Garner, Magdalena Kędziorek and Emily Riehl, *Lifting accessible model structures*,
  J. Topol. 13 (2020), 59–76, [arXiv:1802.09889](https://arxiv.org/abs/1802.09889). Statement numbers and
  pages are those of the arXiv version. Defs 2.1, 2.4, 2.8; (2.2), (2.10), (2.13); Lemmas 2.11, 2.12, 2.14;
  Props 2.15, 2.17; Thm 2.6; Lemma 3.1.
- **Rosický.** Jiří Rosický, *Accessible model categories*, Appl. Categ. Structures 25 (2017), 187–196,
  [arXiv:1503.05010](https://arxiv.org/abs/1503.05010). Def. 4.1, Rem. 4.2.
- **Beke.** Tibor Beke, *Sheafifiable homotopy model categories*, Math. Proc. Cambridge Philos. Soc. 129
  (2000), 447–475, [arXiv:math/0102087](https://arxiv.org/abs/math/0102087). Prop. 1.3.
- **Hovey.** Mark Hovey, *Model Categories*, Mathematical Surveys and Monographs 63, American Mathematical
  Society, 1999. Lemma 4.2.4.
- **Riehl.** Emily Riehl, *Inductive presentations of generalized Reedy categories*, preprint, 15 February
  2017, [author's page](https://emilyriehl.github.io/files/generalized-reedy.pdf). Lemma 3.10, Rem. 3.11.
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Prop. A.1.2.5.
- **Rosický–Tholen.** Jiří Rosický and Walter Tholen, *Lax factorization algebras*, J. Pure Appl. Algebra
  175 (2002), 355–382. Thm 2.4, cited through GKR, Lemma 3.1.
