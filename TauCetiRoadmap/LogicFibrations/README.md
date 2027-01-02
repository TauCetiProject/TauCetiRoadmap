# Roadmap: fibrations for predicate logic

**Summary.** Develop the fibred category theory that interprets predicate logic: for a
Grothendieck fibration `p : E ⥤ B`, the reindexing functors between fibres, the fibrewise
propositional structure they preserve, their left and right adjoints (existential and universal
quantification along a map of the base), the Beck–Chevalley condition and Frobenius reciprocity,
and fibred equality. On top of this come Jacobs's three classes of preorder fibrations over a base
with finite products: regular fibrations (truth, conjunction, equality and `∃`), coherent
fibrations (adding falsity and distributive disjunction) and first-order fibrations (adding
implication and `∀`).

The headline theorems are the mate correspondence between Beck–Chevalley for coproducts and for
products (2.3); the equivalence of Frobenius reciprocity with preservation of exponentials by
reindexing (2.5); Lawvere's formula `∃ i. (u(i) = j ∧ X(i))` for the left adjoint to reindexing
along an arbitrary map (3.3); the recognition of the three classes from coproducts along all maps
(4.2); the subobject, family and powerset fibrations as examples (Layer 5); and soundness of
regular, coherent and intuitionistic first-order logic (6.5).

The roadmap builds on Mathlib's fibered categories (`Functor.IsFibered`, `HasFibers`, cartesian
morphisms), which supply the fibrations and their fibres; on the roadmap FunctorOfPoints (its 1.1
and 1.2), whose targets are the reindexing functors of a choice of cartesian lifts, their identity
and composition isomorphisms with the coherence laws, cartesian functors over a fixed base and the
pseudofunctor of fibres, and which Layer 0 cites; on Mathlib's mate calculus for adjunctions; and
on Mathlib's regular categories and subobject lattices, which supply images, pullback of subobjects
and Frobenius reciprocity for the main example. The Beck–Chevalley identity for images in a regular
category and the regularity of `Type u`, used in 5.3, are targets of the roadmap
BicategoriesOfRelations (its 4.1 and 4.4) and are cited from it. This roadmap feeds the roadmap
DoubleCategoricalQuantification, which proves that the source–target fibration of a suitably
structured double category of relations is a regular, a coherent and a first-order fibration.

## Conventions

**Names.** Names in code font that are not Mathlib or Tau Ceti declarations are proposed names.
Those that `Suggested.lean` declares are declared there with the meaning given here.

**Fibrations.** A fibration is a functor `p : E ⥤ B` with Mathlib's `[p.IsFibered]`. Objects and
morphisms of `E` lie over objects and morphisms of `B` in the sense of Mathlib's `IsHomLift`. Do
not introduce a second definition of fibration or of cartesian morphism.

**Fibres.** Every definition and theorem is stated for an arbitrary `[HasFibers p]` instance, so
the fibre over `I` is `HasFibers.Fib p I` with its inclusion `HasFibers.ι I`. Mathlib's
`HasFibers.canonical p` recovers the literal fibres `Functor.Fiber p I`. For the Grothendieck
construction `∫ᶜ F` of a pseudofunctor, Mathlib's instance makes the fibre over `I` the category
`F.obj ⟨op I⟩` itself; Layer 5 depends on this. Write `E_I` for the fibre over `I`.

**Reindexing.** For `u : I ⟶ J` in `B`, the reindexing functor is `u^* : E_J ⥤ E_I`. It is
contravariant: `(u ≫ v)^* ≅ v^* ⋙ u^*` in Lean's diagrammatic order (first `v^*`, then `u^*`).
Reindexing is defined from a choice of cartesian lifts; no result may depend on the choice except
through the canonical isomorphisms of 0.1 and 0.2.

**Quantifiers.** A *coproduct along* `u : I ⟶ J` is a functor `∐_u : E_I ⥤ E_J` with an adjunction
`∐_u ⊣ u^*`. A *product along* `u` is a functor `∏_u : E_I ⥤ E_J` with `u^* ⊣ ∏_u`. Both are
data. In a preorder fibration they are written `∃_u` and `∀_u`.

**Squares.** A commuting square in the base is always drawn and named

```text
       v
   K ─────→ L
   │        │
 r │        │ s
   ↓        ↓
   I ─────→ J
       u
```

with `r ≫ u = v ≫ s`. It is a pullback square when Mathlib's `IsPullback r v u s` holds. Its
Beck–Chevalley comparison for coproducts uses coproducts along the vertical maps:
`∐_r v^* ⟶ u^* ∐_s`, between functors `E_L ⥤ E_I`. Its comparison for products uses products along
the horizontal maps: `s^* ∏_u ⟶ ∏_v r^*`, between functors `E_I ⥤ E_L`. The *transposed* square
exchanges `(r, s)` with `(v, u)`; it is a pullback square exactly when the original is.

**Base products.** Whenever the base is required to have finite products, they are chosen:
the hypothesis is Mathlib's `[CartesianMonoidalCategory B]`, with `I ⊗ J`, `fst I J`, `snd I J`,
`lift`, `toUnit` and the terminal object `𝟙_ B`. For `u : K ⟶ I`, the map written `u ⊗ 𝟙 J` is
Mathlib's `u ▷ J : K ⊗ J ⟶ I ⊗ J`. The *parametrised diagonal* is

```text
δ_{I,J} = lift (𝟙 (I ⊗ J)) (snd I J) : I ⊗ J ⟶ (I ⊗ J) ⊗ J,
```

and the plain diagonal is `Δ_J = lift (𝟙 J) (𝟙 J) : J ⟶ J ⊗ J`.

**Fibrewise structure.** Fibrewise limits and colimits are stated with Mathlib's
`HasFiniteProducts`, `HasFiniteCoproducts`, `PreservesFiniteProducts` and
`PreservesFiniteCoproducts`. Wherever a statement names a product of two objects of a fibre
(Frobenius, exponentials, the classes of Layer 4), the finite products of every fibre are chosen:
each fibre carries a `CartesianMonoidalCategory` instance, which
`CartesianMonoidalCategory.ofHasFiniteProducts` supplies when none is given. A fibre is
*cartesian closed* when Mathlib's `MonoidalClosed` holds for this structure. Binary products in a
fibre are written
`X × Y` in general and `X ∧ Y` in a preorder fibration; binary coproducts are `X + Y` and `X ∨ Y`;
the terminal and initial objects are `⊤` and `⊥`; the exponential is `X ⇒ Y`.

**Preorder fibrations.** A fibration is a *preorder fibration* when every fibre is thin
(`Quiver.IsThin`). Then `X ≤ Y` means that a morphism `X ⟶ Y` of the fibre exists, and `X ≈ Y`
that `X ≅ Y`. Fibres are not assumed skeletal: statements are about isomorphism in the fibre,
never equality of objects, unless the fibre is a partial order by construction (5.2, 5.3).

**Universes.** The base `B : Type u₁` with `Category.{v₁} B`, the total category `E : Type u₂` with
`Category.{v₂} E`, and the fibre universes of `HasFibers` are independent. Signatures of Layer 6
live in one further universe.

## Layer 0: reindexing

### 0.1 Reindexing functors

The pullback functors of a fibration, built from a choice of cartesian lifts, and their
independence of that choice up to coherent isomorphism are targets of FunctorOfPoints 1.1 and are
cited from it. This section states them in the form used below, for an arbitrary `HasFibers`
instance. For a fibration `p` with `[HasFibers p]` and `u : I ⟶ J`, `reindex p u : E_J ⥤ E_I` is
the pullback functor of the cartesian lifts chosen by the instance: on an object `Y` it is the
domain of the lift of `u` with codomain `Y`, taken in the fibre over `I` (Mathlib's
`HasFibers.mkPullback` and `HasFibers.pullbackMap`); on a morphism it is the unique vertical map
induced by the universal property of the lift (`HasFibers.inducedMap`). Write
`u̅_Y : u^* Y ⟶ Y` for the chosen cartesian lift (`reindexLift p u Y`), a morphism of `E` over
`u`, natural in `Y`. Prove that, under the comparison of fibres given by `HasFibers.canonical p`,
`reindex p u` is isomorphic to the pullback functor of FunctorOfPoints 1.1.

Prove the universal property in the form used everywhere below: for `X` over `I` and `Y` over `J`,
composition with `u̅_Y` is a bijection between morphisms `X ⟶ u^* Y` of `E_I` and morphisms
`X ⟶ Y` of `E` lying over `u`, natural in both variables.

**API.**

- `reindex p u` with its action on objects and morphisms, and `u̅_Y` with its `IsCartesian` (hence
  `IsStronglyCartesian`) instance and naturality in `Y`.
- The hom-set bijection, with both directions named, and its naturality squares.
- The comparison with the pullback functor of FunctorOfPoints 1.1, whose independence of the
  choice of lifts is cited from there.
- Independence of the `HasFibers` instance: for two instances, reindexing commutes with the
  comparison equivalences of fibres up to a canonical isomorphism.
- `reindex p u` is an equivalence when `u` is an isomorphism.
- The inclusion `HasFibers.ι I` of a fibre is faithful (Mathlib) and reflects isomorphisms: a
  morphism of `E_I` whose image in `E` is an isomorphism is an isomorphism. Mathlib has no such
  instance for `Fiber.fiberInclusion` or for `HasFibers.ι`; prove it for both.

**Checks.**

- For `u = 𝟙 I`, the cartesian lift `u̅_Y` is an isomorphism of `E`.
- For the projection `Prod.fst : B × C ⥤ B`, the fibre over `I` is equivalent to `C`, and under
  this equivalence every reindexing functor is isomorphic to the identity of `C`.

*Needs:* Mathlib `Functor.IsFibered`, `Functor.IsCartesian`, `Functor.IsStronglyCartesian`,
`HasFibers`, `HasFibers.mkPullback`, `HasFibers.pullbackMap`, `HasFibers.inducedMap`,
`HasFibers.Fib.hom_ext`, `HasFibers.Fib.isoMk`, `IsCartesian.ext`,
`IsStronglyCartesian.isIso_of_base_isIso`, `Functor.Fiber`; FunctorOfPoints 1.1.
*Reference:* Jacobs, §1.4 (cloven fibrations and reindexing).

### 0.2 Pseudofunctoriality

The identity and composition isomorphisms of the pullback functors with their unit and
associativity laws are targets of FunctorOfPoints 1.1, and the pseudofunctor
`LocallyDiscrete Bᵒᵖ ⥤ᵖ Cat` of fibres with its equivalence over `B` to the forgetful functor of
Mathlib's `Pseudofunctor.CoGrothendieck` is a target of FunctorOfPoints 1.2; all are cited from
there. Here they are named for an arbitrary `HasFibers` instance,

```text
reindexId p I       : (𝟙 I)^* ≅ 𝟭 E_I
reindexComp p u v   : (u ≫ v)^* ≅ v^* ⋙ u^*        for u : I ⟶ J, v : J ⟶ K
```

each characterised by compatibility with the cartesian lifts: the composite
`u^* v^* Z ⟶ v^* Z ⟶ Z` of cartesian lifts equals `reindexComp` followed by the cartesian lift of
`u ≫ v`. Under the comparison of 0.1 they correspond to the isomorphisms of FunctorOfPoints 1.1,
from which their coherence laws follow.

For an equality `h : u = u'` of base maps give `reindexCongr h : u^* ≅ u'^*` and its compatibility
with `reindexComp`, so that a commuting square `r ≫ u = v ≫ s` yields the isomorphism

```text
reindexSquare w : u^* ⋙ r^* ≅ s^* ⋙ v^*        (functors E_J ⥤ E_K)
```

which is the input to every Beck–Chevalley comparison.

**API.**

- `reindexId`, `reindexComp`, `reindexCongr`, `reindexSquare`, each with its characterisation by
  cartesian lifts, and the correspondence of `reindexId` and `reindexComp` with the isomorphisms
  of FunctorOfPoints 1.1.
- Pasting: `reindexSquare` of a horizontal or vertical pasting of two commuting squares is the
  corresponding pasting of the two `reindexSquare` isomorphisms.

**Checks.**

- `reindexSquare` of the square with `r = v = 𝟙 I` and `u = s` is the identity isomorphism of
  `u^* ⋙ (𝟙 I)^*` up to `reindexCongr`.
- For `∫ᶜ F` with Mathlib's `HasFibers` instance, `reindex (forget F) u` is isomorphic to
  `(F.map u.op.toLoc).toFunctor`, and `reindexComp` corresponds to `F.mapComp` (5.1 proves the
  full comparison).

*Needs:* 0.1; FunctorOfPoints 1.1 and 1.2; Mathlib `Pseudofunctor`, `LocallyDiscrete`,
`Pseudofunctor.CoGrothendieck`, `Pseudofunctor.CoGrothendieck.forget`.
*Reference:* Jacobs, §1.4 and §1.10 (indexed categories and the Grothendieck construction).

### 0.3 Preorder fibrations

Define `IsPreorderFibration p`: every fibre is thin. Prove that for a fibration this is equivalent
to `p.Faithful`, and that it does not depend on the `HasFibers` instance. In a preorder fibration,
`u^*` is monotone, all coherence isomorphisms of 0.2 are unique, and an adjunction `F ⊣ G` between
fibres is the same as the Galois-connection condition `F X ≤ Y ↔ X ≤ G Y`.

Construct the *posetal reflection*: the functor `Bᵒᵖ ⥤ PartOrd` sending `I` to the
antisymmetrization of the preorder of objects of `E_I` and `u` to the map induced by `u^*`. It is a
strict functor because isomorphic objects are identified.

**API.**

- `IsPreorderFibration`, `isPreorderFibration_iff_faithful`.
- The preorder on objects of a fibre, `≤` and `≈`, monotonicity of `u^*`, and
  `u^* v^* Z ≈ (u ≫ v)^* Z`.
- Adjunctions between thin fibres from and to Galois connections.
- The posetal reflection as a functor `Bᵒᵖ ⥤ PartOrd`.

**Checks.**

- The codomain fibration of `Type` (5.4) is a fibration and is not a preorder fibration, since
  its fibre over `PUnit` is equivalent to `Type`.
- Thin fibres do not imply `IsFibered`: the inclusion of the discrete category on two objects
  into the walking arrow is faithful with thin fibres and has no cartesian lift of the
  non-identity arrow.

*Needs:* 0.1, 0.2; Mathlib `Quiver.IsThin`, `Antisymmetrization`, `PartOrd`, `GaloisConnection`.
*Reference:* Jacobs, §1.3 (examples of fibred preorders).

### 0.4 Morphisms of fibrations

A *morphism of fibrations* from `p : E ⥤ B` to `p' : E' ⥤ B'` is a pair of functors `H : E ⥤ E'`
and `K : B ⥤ B'` with `H ⋙ p' = p ⋙ K` such that `H` sends cartesian morphisms to cartesian
morphisms. It induces fibre functors `H_I : E_I ⥤ E'_{K I}` and canonical isomorphisms

```text
H_J ⋙ (K u)^* ≅ u^* ⋙ H_I        for u : I ⟶ J
```

compatible with `reindexId` and `reindexComp`. Define identity and composite morphisms. Over a
fixed base with `K = 𝟭 B`, a morphism of fibrations is a cartesian functor over `B`, a target of
FunctorOfPoints 1.1 cited from there; this section adds the varying base.

Define change of base: for a fibration `p : E ⥤ B` and a functor `K : A ⥤ B`, the pullback
`K^* p` is a fibration over `A` whose fibre over `a` is `E_{K a}` and whose reindexing along `f` is
reindexing along `K f`; the projection `K^* E ⥤ E` is a morphism of fibrations over `K`.

**API.**

- The structure of a morphism of fibrations, the fibre functors, the reindexing comparison and
  its coherence with 0.2, identity and composition.
- Change of base, its `IsFibered` and `HasFibers` instances, and its universal property among
  morphisms of fibrations over `K`.
- A morphism of fibrations with `K` an equivalence and every `H_I` an equivalence has `H` an
  equivalence.

**Checks.**

- For `K = 𝟭 B`, the fibre functors `H_I` of a morphism of fibrations are the functors on fibres
  of the cartesian functor of FunctorOfPoints 1.1, under the comparison of 0.1.
- Change of base of a preorder fibration is a preorder fibration.

*Needs:* 0.1–0.3; FunctorOfPoints 1.1; Mathlib `BasedCategory`, `BasedFunctor`.
*Reference:* Jacobs, §1.5 (change of base) and §1.7 (categories of fibrations).

### Examples

- For any category `C`, the functor `C ⥤ Discrete PUnit` is a fibration with one fibre,
  and every definition of Layers 1–2 reduces to the corresponding structure on `C`.

### Dependencies

FunctorOfPoints 1.1 and 1.2; Mathlib's `CategoryTheory/FiberedCategory/` and
`CategoryTheory/Bicategory/Grothendieck.lean`, `Order/Antisymmetrization.lean`,
`Order/Category/PartOrd.lean`.

## Layer 1: fibrewise propositional structure

### 1.1 Fibred finite products

`p` has *fibred finite products* when every fibre has finite products and every reindexing functor
preserves them. Record the canonical isomorphisms `u^* ⊤ ≅ ⊤` and `u^* (X × Y) ≅ u^* X × u^* Y`
and their naturality.

When the base has chosen finite products and `p` has fibred finite products, the total category
`E` has finite products and `p` preserves them: the terminal object is `⊤` over `𝟙_ B`, and for
`X` over `I` and `Y` over `J`,

```text
X ⊠ Y = (fst I J)^* X × (snd I J)^* Y        over I ⊗ J.
```

Conversely `X × Y ≅ Δ_I^* (X ⊠ Y)` for `X`, `Y` over `I`.

**API.**

- The class `HasFibredFiniteProducts p`, the comparison isomorphisms, and invariance under the
  choice of `HasFibers` instance.
- Finite products in `E`, preservation by `p`, and the two formulas above as isomorphisms.
- A morphism of fibrations *preserves fibred finite products* when every `H_I` preserves finite
  products.

**Checks.**

- For the projection `B × C ⥤ B` with `B` nonempty, fibred finite products exist if and only if
  `C` has finite products.
- In the family fibration of a meet-semilattice with top (5.2), `X ⊠ Y` over `I × J` is
  `(i, j) ↦ X i ⊓ Y j`.

*Needs:* 0.1, 0.2; Mathlib `HasFiniteProducts`, `PreservesFiniteProducts`,
`CartesianMonoidalCategory`.
*Reference:* Jacobs, §1.8 (fibred products and exponents) and §9.2 (products in total categories).

### 1.2 Fibred finite coproducts and distributivity

`p` has *fibred finite coproducts* when every fibre has finite coproducts and every reindexing
functor preserves them. Fibred finite products and coproducts are *distributive* when in every
fibre the canonical map

```text
(X × Y) + (X × Z) ⟶ X × (Y + Z)
```

is an isomorphism and so is the nullary map `⊥ ⟶ X × ⊥`. In a preorder fibration the first is the
inequality `X ∧ (Y ∨ Z) ≤ (X ∧ Y) ∨ (X ∧ Z)`, and the second always holds.

**API.**

- `HasFibredFiniteCoproducts p`, the comparison isomorphisms `u^* ⊥ ≅ ⊥` and
  `u^* (X + Y) ≅ u^* X + u^* Y`.
- `IsFibrewiseDistributive p`, with the binary clause stated by Mathlib's
  `IsCartesianDistributive` for the cartesian monoidal structure on each fibre determined by its
  finite products, and its preorder form.
- In a preorder fibration with fibred finite products and distributive fibred finite coproducts,
  the posetal reflection of each fibre is a bounded distributive lattice and every reindexing map
  is a bounded lattice homomorphism.

**Checks.**

- A fibre that is cartesian closed with finite coproducts is distributive, including `X × ⊥ ≅ ⊥`.
- The five-element lattices `M₃` and `N₅`, as one-fibre preorder fibrations over the terminal
  category, have fibred finite products and coproducts and are not distributive.

*Needs:* 1.1; Mathlib `HasFiniteCoproducts`, `PreservesFiniteCoproducts`,
`IsCartesianDistributive`, `DistribLattice`.
*Reference:* Jacobs, §1.8 and §4.2.

### 1.3 Fibred exponentials

`p` is a *fibred cartesian closed category* when it has fibred finite products, every fibre is
cartesian closed, and every reindexing functor preserves exponentials: the canonical map

```text
u^* (Y ⇒ Z) ⟶ (u^* Y ⇒ u^* Z),
```

the transpose of `u^* (Y ⇒ Z) × u^* Y ≅ u^* ((Y ⇒ Z) × Y) ⟶ u^* Z`, is an isomorphism for all
`Y`, `Z` over `J`; it is Mathlib's `expComparison (reindex p u) Y` at `Z`. In a preorder
fibration that also has fibred finite coproducts, the posetal
reflection of each fibre is then a Heyting algebra and reindexing is a Heyting homomorphism.

**API.**

- The class of fibred cartesian closed categories, the comparison map and its naturality.
- In the preorder case, `X ∧ Y ≤ Z ↔ X ≤ Y ⇒ Z` in every fibre and `u^* (Y ⇒ Z) ≈ u^* Y ⇒ u^* Z`.
- Negation `¬ X = X ⇒ ⊥` in a fibre with exponentials and an initial object, with
  `X ∧ ¬ X ≈ ⊥` and `u^* (¬ X) ≈ ¬ u^* X` when `u^*` preserves `⊥` and `⇒`.

**Checks.**

- In the powerset fibration (5.2), `A ⇒ B = Aᶜ ∪ B` and `f ⁻¹' (Aᶜ ∪ B) = (f ⁻¹' A)ᶜ ∪ f ⁻¹' B`.
- The *interior fibration*: over the walking arrow `0 ⟶ 1`, take the fibre `Opens ℝ` over `0`,
  the fibre `Set ℝ` over `1`, and reindexing along the arrow the interior map
  `Set ℝ → Opens ℝ`. It has fibred finite products and cartesian closed fibres, and it is not a
  fibred cartesian closed category: for `Y = {0}` and `Z = ∅`, the interior of `Y ⇒ Z = ℝ \ {0}`
  is `ℝ \ {0}`, while `interior Y ⇒ interior Z = ∅ ⇒ ∅ = ℝ`.

*Needs:* 1.1, 1.2; Mathlib `MonoidalClosed`, `CartesianMonoidalCategory`, `HeytingAlgebra`.
*Reference:* Jacobs, §1.8.

### Examples

- The subobject and codomain fibrations of a category with finite limits (5.3, 5.4).

### Dependencies

Layer 0; Mathlib's finite (co)products and their preservation, `CartesianMonoidalCategory`,
`MonoidalClosed`, `IsCartesianDistributive` and `Order/Heyting/Basic.lean`.

## Layer 2: quantification

### 2.1 Coproducts and products along a map

Define the structures `CoproductAlong p u` (a functor `∐_u : E_I ⥤ E_J` and an adjunction
`∐_u ⊣ u^*`) and `ProductAlong p u` (a functor `∏_u` and an adjunction `u^* ⊣ ∏_u`). Each is
unique up to a unique isomorphism compatible with the adjunctions. Maps `∐_u X ⟶ Y` in `E_J`
correspond to maps `X ⟶ u^* Y` in `E_I`, hence to maps `X ⟶ Y` of `E` over `u`. Prove: `p` has a
coproduct along `u` if and only if every object over `I` has a cocartesian lift of `u`, in the
sense of Mathlib's `IsCocartesian`, and `∐_u X` is then the codomain of that lift.

Composition: coproducts along `u` and `v` give a coproduct along `u ≫ v` with
`∐_{u ≫ v} ≅ ∐_u ⋙ ∐_v`; likewise for products. Along an isomorphism `u`, both `∐_u` and `∏_u`
are `(u⁻¹)^*`. Coproducts and products transfer along `reindexCongr`.

**API.**

- `CoproductAlong`, `ProductAlong`, their units and counits, uniqueness, composition, identities,
  the isomorphism case and transfer along equal maps.
- The comparison with cocartesian lifts.
- Preorder form: `∃_u X ≤ Y ↔ X ≤ u^* Y` and `u^* Y ≤ X ↔ Y ≤ ∀_u X`.
- `u^*` preserves all limits that exist when a coproduct along `u` exists, and all colimits when a
  product along `u` exists.

**Checks.**

- In the powerset fibration, `∃_f = Set.image f` and `∀_f = Set.kernImage f`, by
  `Set.image_preimage` and `Set.preimage_kernImage`.
- For `f : Empty → Unit`, `∀_f ∅ = Set.univ` and `∃_f ∅ = ∅`, so `∀_f X ≤ ∃_f X` fails.
- In the codomain fibration (5.4), `∐_u` is composition with `u`.

*Needs:* 0.1, 0.2; Mathlib `Adjunction`, `Functor.IsCocartesian`, `GaloisConnection`.
*Reference:* Jacobs, §1.9 (fibred coproducts and products).

### 2.2 The Beck–Chevalley condition

For a commuting square `r ≫ u = v ≫ s` with coproducts `∐_r` and `∐_s`, define the
*Beck–Chevalley comparison*

```text
bc_∐ : v^* ⋙ ∐_r ⟶ ∐_s ⋙ u^*        (functors E_L ⥤ E_I; on objects ∐_r v^* X ⟶ u^* ∐_s X)
```

as the mate of the inverse of `reindexSquare` under `∐_r ⊣ r^*` and `∐_s ⊣ s^*`: on `X` over `L`
it is the transpose of `v^* X ⟶ v^* s^* ∐_s X ≅ r^* u^* ∐_s X`, where the first map is `v^*` of
the unit.
With products `∏_u` and `∏_v`, define likewise

```text
bc_∏ : ∏_u ⋙ s^* ⟶ r^* ⋙ ∏_v        (functors E_I ⥤ E_L; on objects s^* ∏_u Y ⟶ ∏_v r^* Y).
```

The square *satisfies Beck–Chevalley* for coproducts, respectively products, when the comparison
is an isomorphism. This does not depend on the chosen adjoints.

For a family of squares, `p` *has coproducts satisfying Beck–Chevalley* for the family when every
vertical map of every square in the family has a coproduct and every square satisfies
Beck–Chevalley for coproducts; `p` *has products satisfying Beck–Chevalley* for the family when
every horizontal map has a product and every square satisfies Beck–Chevalley for products. Three
families are used: all pullback squares; the *projection squares*
`fst K J ≫ u = (u ⊗ 𝟙 J) ≫ fst I J` for `u : K ⟶ I`, whose vertical maps are the projections
`r = fst K J` and `s = fst I J`; and the *diagonal squares* of 3.1.

**API.**

- `CoproductAlong.bcMap`, `ProductAlong.bcMap`, the predicates, and independence of the choice of
  adjoints.
- Pasting: if two vertically or horizontally adjacent squares satisfy Beck–Chevalley, so does
  their pasting; the comparison of the pasting is the pasting of the comparisons.
- A commuting square in which both vertical maps, or both horizontal maps, are isomorphisms
  satisfies Beck–Chevalley for coproducts and for products whenever the adjoints exist.
- Preorder form: Beck–Chevalley for coproducts is `u^* ∃_s X ≤ ∃_r v^* X`, the other inequality
  being automatic; for products it is `∀_v r^* Y ≤ s^* ∀_u Y`.
- A morphism of fibrations *preserves coproducts along* `u` when the canonical map
  `∐_{K u} H_I X ⟶ H_J ∐_u X` is an isomorphism; dually for products, with
  `H_J ∏_u X ⟶ ∏_{K u} H_I X`.

**Checks.**

- In the powerset fibration every pullback square of types satisfies
  `r '' (v ⁻¹' X) = u ⁻¹' (s '' X)`.
- For a non-injective `f : I → J`, the commuting square with `r = v = 𝟙 I` and `u = s = f` is not
  a pullback square and fails Beck–Chevalley: the comparison at `X` is the inclusion
  `X ⊆ f ⁻¹' (f '' X)`, which is strict for `X = {i}` when `f i = f i'` and `i ≠ i'`.
- The projection squares are pullback squares.

*Needs:* 0.2, 2.1; Mathlib `mateEquiv`, `TwoSquare`, `IsPullback`.
*Reference:* Jacobs, §1.9.

### 2.3 Mates: coproducts against products

For one commuting square with all four adjoints (`∐_r`, `∐_s`, `∏_u`, `∏_v`), the functors
`v^* ⋙ ∐_r` and `∐_s ⋙ u^*` are left adjoint to `r^* ⋙ ∏_v` and `∏_u ⋙ s^*` respectively, and
`bc_∐` and `bc_∏` are conjugate under these adjunctions: `bc_∐` is a mate of the inverse of
`reindexSquare`, `bc_∏` is the mate of the same transformation under the other pair of
adjunctions, and Mathlib's `iterated_mateEquiv_conjugateEquiv` identifies the iterated mate with
the conjugate. Hence

```text
bc_∐ is an isomorphism  ↔  bc_∏ is an isomorphism.
```

Both sides concern the same square: coproducts along its vertical maps, products along its
horizontal maps. Consequently, if `p` has coproducts along every map satisfying Beck–Chevalley for
all pullback squares, and products along every map, then the products satisfy Beck–Chevalley for
all pullback squares; and conversely with the roles exchanged.

**API.**

- The conjugacy statement and the equivalence
  `isIso_coproduct_bcMap_iff_isIso_product_bcMap`.
- The two global corollaries for the family of all pullback squares.

**Checks.**

- In the powerset fibration, the product form of Beck–Chevalley for a pullback square is
  `s ⁻¹' (Set.kernImage u Y) = Set.kernImage v (r ⁻¹' Y)`.
- Applied to a projection square, the theorem relates coproducts along the projections
  `fst K J`, `fst I J` to products along `u` and `u ⊗ 𝟙 J`, not to products along the projections.
  Beck–Chevalley for simple products (2.6) is the statement for the transposed projection squares;
  it follows from Beck–Chevalley for coproducts along `u` and `u ⊗ 𝟙 J` in those transposed
  squares, not from Beck–Chevalley for simple coproducts.

*Needs:* 2.2; Mathlib `conjugateEquiv`, `conjugateIsoEquiv`, `Adjunction.comp`,
`iterated_mateEquiv_conjugateEquiv`, `conjugateEquiv_iso`, `conjugateEquiv_of_iso`.
*Reference:* Jacobs, §1.9.

### 2.4 Frobenius reciprocity

Assume chosen finite products in the fibres over `I` and `J` and a coproduct along `u : I ⟶ J`.
The *Frobenius comparison* is

```text
frob : ∐_u (u^* Y × X) ⟶ Y × ∐_u X        for X over I, Y over J,
```

whose first component is the transpose of the projection `u^* Y × X ⟶ u^* Y` and whose second
component is `∐_u` of the projection to `X`. It is Mathlib's `frobeniusMorphism` for the
adjunction `∐_u ⊣ u^*`, a natural transformation in `X` for each `Y`. The coproduct *satisfies
Frobenius* when `frob` is an isomorphism for all `X`, `Y`. In a preorder fibration this is
`Y ∧ ∃_u X ≤ ∃_u (u^* Y ∧ X)`, the other inequality being automatic.

**API.**

- `CoproductAlong.frobeniusMap`, its naturality in `Y`, the predicate
  `CoproductAlong.IsFrobenius`, and independence of the choice of coproduct and of the chosen
  finite products.
- Frobenius is stable under composition of maps and holds along isomorphisms.
- Preorder form and the symmetric variant `∃_u (X ∧ u^* Y) ≈ ∃_u X ∧ Y`.

**Checks.**

- In the powerset fibration, `f '' (f ⁻¹' B ∩ A) = B ∩ f '' A` (`Set.image_preimage_inter`).
- The variant without reindexing fails: for `f : Bool → Unit`,
  `f '' ({true} ∩ {false}) = ∅` while `f '' {true} ∩ f '' {false} = Set.univ`.
- For a regular category, Mathlib's `Regular.exists_inf_pullback_eq_exists_inf` is Frobenius for
  the subobject fibration (5.3).

*Needs:* 1.1, 2.1; Mathlib `frobeniusMorphism`.
*Reference:* Jacobs, §1.9; Lawvere 1970.

### 2.5 Frobenius and exponentials

Assume fibred finite products, cartesian closed fibres over `I` and `J`, and a coproduct along
`u : I ⟶ J`. Then the following are equivalent:

1. the coproduct along `u` satisfies Frobenius;
2. `u^*` preserves exponentials, that is, `u^* (Y ⇒ Z) ⟶ (u^* Y ⇒ u^* Z)` is an isomorphism for
   all `Y`, `Z` over `J`.

The comparison map of (2) is Mathlib's `expComparison (reindex p u) Y`, and the equivalence is
Mathlib's `frobeniusMorphism_iso_of_expComparison_iso` and
`expComparison_iso_of_frobeniusMorphism_iso` applied to the adjunction `∐_u ⊣ u^*`: the two
comparison maps are conjugate (`frobeniusMorphism_mate`). The target here is the statement for
`CoproductAlong`, not a second proof. Corollary: in a fibred cartesian closed category every
coproduct along a map satisfies Frobenius.

**API.**

- The equivalence, with both implications named, and the corollary.
- Preorder form: Frobenius for `∃_u` holds if and only if `u^* Y ⇒ u^* Z ≤ u^* (Y ⇒ Z)` for all
  `Y`, `Z`.

**Checks.**

- In the family fibration of a frame (5.2) both sides hold, the first by `inf_iSup_eq`.
- In the interior fibration of 1.3 the coproduct along the non-identity arrow exists and is the
  inclusion `Opens ℝ → Set ℝ`, and both sides fail: Frobenius at `X = ℝ`, `Y = {0}` compares
  `interior {0} ∩ ℝ = ∅` with `{0} ∩ ℝ = {0}`, and 1.3 shows that the interior map does not
  preserve `⇒`.

*Needs:* 1.3, 2.4; Mathlib `expComparison`, `frobeniusMorphism_mate`,
`frobeniusMorphism_iso_of_expComparison_iso`, `expComparison_iso_of_frobeniusMorphism_iso`.
*Reference:* Jacobs, §1.9; Lawvere 1970.

### 2.6 Simple quantification

Over a base with chosen finite products, `p` has *simple coproducts* when it has coproducts along
every projection `fst I J : I ⊗ J ⟶ I` satisfying Beck–Chevalley for the projection squares, and
*simple products* when it has products along every projection satisfying Beck–Chevalley for the
transposed projection squares, in which the projections are the horizontal maps. Write
`∐_{(I,J)}` and `∏_{(I,J)}`. Simple coproducts *satisfy Frobenius* when each coproduct along a
projection does.

Prove that coproducts along all maps satisfying Beck–Chevalley for all pullback squares give simple
coproducts, and the same for products, and that the definitions are invariant under the symmetry
`I ⊗ J ≅ J ⊗ I`, so that `p` equally has coproducts and products along every `snd I J`, satisfying
Beck–Chevalley for the corresponding squares.

**API.**

- The two structures, their Beck–Chevalley isomorphisms
  `u^* ∐_{(I,J)} X ≅ ∐_{(K,J)} (u ⊗ 𝟙 J)^* X` and `u^* ∏_{(I,J)} X ≅ ∏_{(K,J)} (u ⊗ 𝟙 J)^* X`
  for `u : K ⟶ I`.
- The two implications from general to simple quantification and the `snd` variants.
- A morphism of fibrations over a finite-product-preserving `K` *preserves simple coproducts*
  (respectively *simple products*) when it preserves coproducts (products) along every projection,
  using the comparison `K (I ⊗ J) ≅ K I ⊗ K J`.

**Checks.**

- In the powerset fibration, `∃_{(I,J)} X = {i | ∃ j, (i, j) ∈ X}` and
  `∀_{(I,J)} X = {i | ∀ j, (i, j) ∈ X}`.
- With `J = Empty`, `∀_{(I,J)} ∅ = Set.univ`.

*Needs:* 2.2–2.4; Mathlib `CartesianMonoidalCategory`.
*Reference:* Jacobs, §1.9.

### Examples

- Composition in the codomain fibration (5.4) and images in the subobject fibration of a regular
  category (5.3) are coproducts along every map, with Beck–Chevalley for all pullback squares
  and Frobenius.

### Dependencies

Layers 0 and 1; Mathlib `CategoryTheory/Adjunction/Mates.lean`,
`CategoryTheory/Monoidal/Closed/Functor.lean`, `IsPullback`,
`CategoryTheory/FiberedCategory/Cocartesian.lean`.

## Layer 3: equality

### 3.1 Fibred equality

Over a base with chosen finite products, `p` *has equality* when it has a coproduct
`Eq_{I,J} : E_{I ⊗ J} ⥤ E_{(I ⊗ J) ⊗ J}` along every parametrised diagonal `δ_{I,J}`, satisfying
Beck–Chevalley for the *diagonal squares*

```text
δ_{K,J} ≫ ((u ⊗ 𝟙 J) ⊗ 𝟙 J) = (u ⊗ 𝟙 J) ≫ δ_{I,J}        for u : K ⟶ I,
```

whose vertical maps are `r = δ_{K,J}` and `s = δ_{I,J}`. They are pullback squares. With fibred
finite products, equality *satisfies Frobenius* when each `Eq_{I,J}` does. Prove that coproducts
along all maps satisfying Beck–Chevalley for all pullback squares (and Frobenius) give equality
(satisfying Frobenius).

**API.**

- The structure, the Beck–Chevalley isomorphism
  `((u ⊗ 𝟙 J) ⊗ 𝟙 J)^* Eq_{I,J} X ≅ Eq_{K,J} (u ⊗ 𝟙 J)^* X`, the Frobenius isomorphism, and the
  proof that the diagonal squares are pullback squares.
- The implication from general coproducts.
- A morphism of fibrations over a finite-product-preserving `K` *preserves equality* when it
  preserves the coproducts along every `δ_{I,J}`.

**Checks.**

- In the powerset fibration, `Eq_{I,J} X = {((i, j), j') | (i, j) ∈ X ∧ j = j'}`.
- `δ_{I,J}` is a split monomorphism with retraction `fst (I ⊗ J) J`. In a preorder fibration
  with fibred finite products and equality satisfying Frobenius, the unit
  `X ≤ δ_{I,J}^* Eq_{I,J} X` is an isomorphism (3.2).

*Needs:* 2.2, 2.4.
*Reference:* Jacobs, §3.4.

### 3.2 The equality predicate

In a preorder fibration with fibred finite products and equality satisfying Frobenius, define the
*equality predicate* `Eq(J)` over `J ⊗ J` as the coproduct of `⊤` along the diagonal `Δ_J`,
obtained from `Eq_{𝟙_ B, J}` by transport along the isomorphism `𝟙_ B ⊗ J ≅ J`. With
`a = fst (I ⊗ J) J`, `b = lift (a ≫ fst I J) (snd (I ⊗ J) J)` and
`e = lift (a ≫ snd I J) (snd (I ⊗ J) J)`, maps from `(I ⊗ J) ⊗ J` to `I ⊗ J`, `I ⊗ J` and `J ⊗ J`
respectively, prove:

- *Formula.* `Eq_{I,J} X ≈ a^* X ∧ e^* Eq(J)`.
- *Reflexivity.* `⊤ ≤ Δ_J^* Eq(J)`.
- *Symmetry.* `Eq(J) ≤ (β_ J J).hom^* Eq(J)` for the symmetry `β_ J J` of `J ⊗ J`.
- *Transitivity.* `π₁₂^* Eq(J) ∧ π₂₃^* Eq(J) ≤ π₁₃^* Eq(J)` over `(J ⊗ J) ⊗ J`.
- *Replacement.* `a^* X ∧ e^* Eq(J) ≤ b^* X` for `X` over `I ⊗ J`.
- *Functionality.* `Eq(I) ≤ (u ⊗ u)^* Eq(J)` for `u : I ⟶ J`.
- *Products.* `Eq(I ⊗ J)` is the conjunction of the reindexings of `Eq(I)` and `Eq(J)` along the
  two maps `(I ⊗ J) ⊗ (I ⊗ J) ⟶ I ⊗ I` and `⟶ J ⊗ J`, and `Eq(𝟙_ B) ≈ ⊤`.
- *Unit.* `X ≈ δ_{I,J}^* Eq_{I,J} X`.

Define the equality of two parallel maps `u, v : I ⟶ J` as `Eq(u, v) = (lift u v)^* Eq(J)` over
`I`, and prove `⊤ ≤ Eq(u, u)`, hence `Eq(u, v) ≈ ⊤` when `u = v`.

**API.**

- `Eq(J)`, `Eq(u, v)` and the eight statements above, each as a named lemma.
- Preservation of `Eq(J)` by a morphism of fibrations that preserves equality and `⊤`.

**Checks.**

- In the powerset fibration `Eq(J) = {(j, j') | j = j'}` and `Eq(u, v) = {i | u i = v i}`.
- In the family fibration of a frame `H` (5.2), `Eq(J)(j, j') = ⨆ (_ : j = j'), ⊤`, which is `⊤`
  or `⊥`; so `Eq(u, v) ≈ ⊤` does not imply `u = v` when `H` is the one-element frame.
- In the subobject fibration of a category with finite limits, `Eq(J)` is the diagonal subobject
  of `J ⊗ J` and `Eq(u, v)` is the equalizer of `u` and `v`; here `Eq(u, v) = ⊤` if and only if
  `u = v`.

*Needs:* 3.1, 0.3, 1.1.
*Reference:* Jacobs, §3.4; Lawvere 1970.

### 3.3 Lawvere's formula for coproducts along arbitrary maps

In a preorder fibration with fibred finite products, simple coproducts and equality, both
satisfying Frobenius, define for `u : I ⟶ J` and `X` over `I`

```text
∃_u X = ∐_{snd} ( (fst I J)^* X ∧ (lift (fst I J ≫ u) (snd I J))^* Eq(J) )        over J,
```

where `∐_{snd}` is the simple coproduct along `snd I J : I ⊗ J ⟶ J` (2.6). Prove `∃_u ⊣ u^*`, so
that `p` has coproducts along every map, and that these coproducts satisfy Frobenius. On the
projections and parametrised diagonals they agree with the given structure, hence satisfy
Beck–Chevalley for the projection squares and the diagonal squares. Exchanging the factors of
the base product gives the equivalent form
`∃_u X ≈ ∐_{(J,I)} ( (snd J I)^* X ∧ (lift (snd J I ≫ u) (fst J I))^* Eq(J) )`, a simple
coproduct along `fst J I`, which is the form stated in `Suggested.lean`. Beck–Chevalley for all
pullback squares is not asserted here: it is a separate hypothesis in 4.2 and is proved
separately for each example of Layer 5.

**API.**

- The functor `∃_u`, the adjunction, Frobenius, and the agreement `∃_{fst I J} ≈ ∐_{(I,J)}` and
  `∃_{δ_{I,J}} ≈ Eq_{I,J}`.
- Functoriality `∃_{u ≫ v} ≈ ∃_u ⋙ ∃_v`.

**Checks.**

- In the powerset fibration the formula reads `{j | ∃ i, i ∈ X ∧ u i = j} = u '' X`.
- For `u = 𝟙 I` the formula gives `∃_{𝟙 I} X ≈ X`, since both `∃_{𝟙 I}` and the identity are left
  adjoint to `(𝟙 I)^* ≅ 𝟭`.

*Needs:* 2.6, 3.2.
*Reference:* Lawvere 1970; Jacobs, §3.4 and §4.3.

### 3.4 Eq-fibrations

An *Eq-fibration* is a preorder fibration over a base with chosen finite products that has fibred
finite products and equality satisfying Frobenius. Define morphisms of Eq-fibrations (morphisms of
fibrations with `K` preserving finite products, preserving fibred finite products and equality).
Every regular fibration (4.1) is an Eq-fibration.

**API.**

- The class `IsEqFibration p` and the structure of morphisms; forgetful maps from the classes of
  4.1.

**Checks.**

- The family fibration of a meet-semilattice with top and bottom over `Type` is an Eq-fibration,
  with `Eq_{I,J} X ((i, j), j') = X (i, j)` if `j = j'` and `⊥` otherwise. Frobenius holds because
  `y ⊓ ⊥ = ⊥`.
- Without a bottom element there is no equality: for `H = WithTop ℤ`, which has finite meets and
  no least element, `Fam(H)` has fibred finite products, and reindexing along the diagonal of
  `Bool` has no left adjoint, since its value at an off-diagonal point would be a least element
  of `H`.

*Needs:* 3.1, 3.2.
*Reference:* Jacobs, §§3.4–3.5.

### Examples

- In the codomain fibration `Eq_{I,J}` is composition with `δ_{I,J}` (5.4).
- In the powerset fibration, replacement reads: if `(i, j) ∈ X` and `j = j'` then `(i, j') ∈ X`.

### Dependencies

Layers 0–2; Mathlib `CategoryTheory/Monoidal/Cartesian/Basic.lean`.

## Layer 4: regular, coherent and first-order fibrations

### 4.1 The three classes

Let `p` be a preorder fibration over a base with chosen finite products.

- `p` is a **regular fibration** when it has fibred finite products, equality satisfying Frobenius,
  and simple coproducts satisfying Frobenius.
- `p` is a **coherent fibration** when it is a regular fibration with fibred finite coproducts
  that are distributive (1.2).
- `p` is a **first-order fibration** when it is a coherent fibration that is a fibred cartesian
  closed category (1.3) and has simple products.

Beck–Chevalley is part of "equality", "simple coproducts" and "simple products" as defined in 2.6
and 3.1. Define the corresponding morphisms: a morphism of fibrations with `K` preserving finite
products that preserves fibred finite products, equality and simple coproducts (regular);
additionally fibred finite coproducts (coherent); additionally exponentials and simple products
(first-order).

Basic theory:

- A regular fibration is an Eq-fibration and has coproducts along every map satisfying Frobenius
  (3.3).
- Distributivity and Frobenius are redundant in the first-order case: a preorder fibration with
  fibred finite products, fibred finite coproducts, fibred exponentials, equality, simple
  coproducts and simple products is first-order, by 1.2's first Check and 2.5.
- In a first-order fibration, products exist along every map `u : I ⟶ J`, by
  `∀_u X = ∏_{snd} ( (lift (fst I J ≫ u) (snd I J))^* Eq(J) ⇒ (fst I J)^* X )`, with
  `u^* ⊣ ∀_u`.
- The posetal reflection of a coherent fibration is a functor from `Bᵒᵖ` to bounded distributive
  lattices, and of a first-order fibration a functor to Heyting algebras.
- Change of base along a finite-product-preserving functor between categories with chosen finite
  products preserves each class.

**API.**

- `IsRegularFibration`, `IsCoherentFibration`, `IsFirstOrderFibration`, with the structure data
  (the chosen adjoints) kept separate from the property classes, and the three kinds of morphism.
- The five statements above.
- The posetal reflections as functors `Bᵒᵖ ⥤ BddDistLat` and `Bᵒᵖ ⥤ HeytAlg`.

**Checks.**

- In the powerset fibration the formula for `∀_u` reads
  `{j | ∀ i, u i = j → i ∈ X} = Set.kernImage u X`.
- The family fibration of the five-element lattice `N₅` (5.2) has fibred finite products and
  coproducts, equality satisfying Frobenius, and coproducts along every map satisfying
  Beck–Chevalley for all pullback squares. Frobenius for `Bool → Unit` is the law
  `y ⊓ (a ⊔ b) = (y ⊓ a) ⊔ (y ⊓ b)`, which fails in `N₅`. So it is not a regular fibration, and
  Frobenius for simple coproducts is not a consequence of the other clauses.

*Needs:* Layers 1–3.
*Reference:* Jacobs, Definition 4.2.1.

### 4.2 Recognition from coproducts along all maps

Let `p` be a preorder fibration over a base with chosen finite products, with fibred finite
products.

1. If `p` has coproducts along every map of the base, satisfying Frobenius, and satisfying
   Beck–Chevalley for every pullback square of the base, then `p` is a regular fibration.
2. If moreover `p` has distributive fibred finite coproducts, then `p` is a coherent fibration.
3. If `p` has coproducts along every map of the base satisfying Beck–Chevalley for every pullback
   square, fibred finite coproducts, fibred exponentials, and products along every map of the
   base, then `p` is a first-order fibration, and its products satisfy Beck–Chevalley for every
   pullback square. Frobenius and distributivity are not hypotheses of (3): they follow from the
   fibred exponentials, as in 4.1.

The base is not assumed to have pullbacks: the hypotheses quantify over the squares for which
`IsPullback` holds. The proof of (1) is 2.6 and 3.1; of (3), 2.5 for Frobenius, 1.2's first Check
for distributivity, and 2.3 for Beck–Chevalley of the products.

The theorem is applied to fibrations over a product base `B₁ × B₂`. Mathlib has the monoidal
structure `prodMonoidal` on a product of monoidal categories and no `CartesianMonoidalCategory`
instance for it; construct that instance for categories `B₁`, `B₂` with chosen finite products.
Then a pullback square of `B₁ × B₂` is a pair of pullback squares, and the projections and
parametrised diagonals are pairs of projections and of parametrised diagonals.

**API.**

- The three implications as named theorems.
- `CartesianMonoidalCategory (B₁ × B₂)` extending `prodMonoidal`; `IsPullback` in `B₁ × B₂` is
  componentwise; and `fst`, `snd`, `lift`, `δ` of `B₁ × B₂` are componentwise.

**Checks.**

- The powerset fibration over `Type × Type` obtained by change of base along
  `(I, J) ↦ I × J` is a first-order fibration by (3); its fibre over `(I, J)` is the lattice of
  relations from `I` to `J`.
- The hypothesis "for every pullback square" cannot be weakened to "for every commuting square":
  2.2's second Check is a commuting square in `Type` failing Beck–Chevalley in the powerset
  fibration, which satisfies the hypotheses of (3).

*Needs:* 4.1, 2.3, 2.6, 3.1; Mathlib `CategoryTheory/Products/Basic.lean`, `prodMonoidal`,
`IsPullback`.
*Reference:* Jacobs, Definition 4.2.1 and §4.2.

### Examples

- Regular: the subobject fibration of the category of groups is a regular fibration that is not
  coherent, since its fibre over the Klein four-group is not distributive (5.3).
- Coherent: the subobject fibration of the category of compact Hausdorff spaces is a coherent
  fibration that is not first-order: its fibre over `[0, 1]` is the lattice of closed subsets,
  which has no exponential `{0} ⇒ ∅`, because every `[1/n, 1]` meets `{0}` in `∅` and their
  supremum `[0, 1]` does not.
- First-order: the powerset fibration; the subobject fibration of a Heyting category.

### Dependencies

Layers 0–3; Mathlib `Order/Category/HeytAlg.lean`, `Order/Category/BddDistLat.lean`.

## Layer 5: examples

### 5.1 Indexed categories and indexed preorders

For a pseudofunctor `F : LocallyDiscrete Bᵒᵖ ⥤ᵖ Cat`, Mathlib proves that
`Pseudofunctor.CoGrothendieck.forget F` is a fibration and gives the `HasFibers` instance with
fibre `F.obj ⟨op I⟩`. Prove that under this instance reindexing along `u` is isomorphic to
`(F.map u.op.toLoc).toFunctor`, with `reindexId` and `reindexComp` corresponding to `F.mapId` and
`F.mapComp`. Consequently every structure of Layers 1–4 on `forget F` is given by the same
structure stated directly on the categories `F.obj ⟨op I⟩` and functors `F.map`. Provide these
transfer lemmas for: fibred finite products and coproducts, distributivity, fibred exponentials,
`CoproductAlong`, `ProductAlong`, Beck–Chevalley, Frobenius.

Specialise to a functor `P : Bᵒᵖ ⥤ Preord`: define the preorder fibration `∫ P` over `B`, with
fibre `P I`, and the constructors

```text
IsRegularFibration.ofIndexedPreorder, IsCoherentFibration.ofIndexedPreorder,
IsFirstOrderFibration.ofIndexedPreorder
```

whose hypotheses are order-theoretic: meets, joins, Heyting implication, Galois connections
`∃_u ⊣ P u ⊣ ∀_u`, and the Beck–Chevalley and Frobenius inequalities.

**API.**

- The reindexing comparison and the transfer lemmas.
- `∫ P` for `P : Bᵒᵖ ⥤ Preord`, its `IsFibered`, `HasFibers` and `IsPreorderFibration` instances,
  and the three constructors.
- A natural transformation `P ⟶ P'` induces a morphism of fibrations over `𝟭 B`; a functor
  `K : A ⥤ B` gives the change of base `∫ (K.op ⋙ P)`.

**Checks.**

- For `P` constant at a preorder `H`, `∫ P` is isomorphic over `B` to the projection `B × H ⥤ B`.
- The fibre of `∫ P` over `I` is definitionally `P.obj (op I)` under the supplied `HasFibers`
  instance.

*Needs:* Layers 0–4; Mathlib `Pseudofunctor.CoGrothendieck`, its `IsFibered` and `HasFibers`
instances in `Mathlib/CategoryTheory/FiberedCategory/Grothendieck.lean`, `Preord`.
*Reference:* Jacobs, §1.10.

### 5.2 Family fibrations and the powerset fibration

For a preorder `H`, the *family fibration* `Fam(H)` over `Type u` is `∫ P` for
`P I = (I → H)` with the pointwise order and reindexing by precomposition. Prove:

- If `H` is a meet-semilattice with top, `Fam(H)` has fibred finite products.
- If `H` is a complete lattice, `Fam(H)` has coproducts and products along every map, with

  ```text
  (∃_u X) j = ⨆ i, ⨆ (_ : u i = j), X i        (∀_u X) j = ⨅ i, ⨅ (_ : u i = j), X i,
  ```

  both satisfying Beck–Chevalley for every pullback square of types.
- If `H` is a frame (`Order.Frame`), the coproducts satisfy Frobenius, the fibres are Heyting
  algebras with pointwise implication preserved by reindexing, and `Fam(H)` is a first-order
  fibration, by 4.2.
- `Eq(J)(j, j') = ⨆ (_ : j = j'), ⊤`.

The *powerset fibration* is `Fam(Prop)`, with fibre over `I` identified with `Set I`, reindexing
`Set.preimage`, `∃_u = Set.image u` and `∀_u = Set.kernImage u`. Prove these identifications and
that the powerset fibration is a first-order fibration in which every fibre is a complete Boolean
algebra.

**API.**

- `Fam(H)` and the four statements; the functoriality `Fam(H) ⟶ Fam(H')` in monotone maps, which
  is a morphism of coherent fibrations when `H ⟶ H'` is a frame homomorphism (finite meets and
  arbitrary joins), and of first-order fibrations when it also preserves implication and arbitrary
  meets.
- The powerset fibration, its identification with `Set`, and the formulas for `∧`, `∨`, `⇒`, `∃`,
  `∀`, `Eq`.

**Checks.**

- `Set.image_preimage : GaloisConnection (Set.image f) (Set.preimage f)` and
  `Set.preimage_kernImage : GaloisConnection (Set.preimage f) (Set.kernImage f)` are the two
  adjunctions.
- Frobenius needs the frame law: for `H = N₅` and `u : Bool → Unit` it fails (4.1's second Check).
- `∀_u` over an empty fibre: for `u : Empty → Unit`, `(∀_u X) () = ⊤`.

*Needs:* 5.1, 4.2; Mathlib `Order.Frame`, `iSup_inf_eq`, `inf_iSup_eq`, `Set.image`,
`Set.preimage`, `Set.kernImage`, `Set.image_preimage`, `Set.preimage_kernImage`,
`Set.image_preimage_inter`.
*Reference:* Jacobs, §1.2 and §4.2 (family fibrations); Lawvere 1970.

### 5.3 Subobject fibrations

For a category `C` with pullbacks, `X ↦ Subobject X` with `Subobject.pullback` is a functor
`Cᵒᵖ ⥤ PartOrd` (by `Subobject.pullback_id` and `Subobject.pullback_comp`); the *subobject
fibration* `Sub(C)` is its `∫`. Prove:

- If `C` has finite limits, `Sub(C)` has fibred finite products (`⊤`, `⊓`, with
  `Subobject.pullback_top` and `Subobject.inf_pullback`) and is an Eq-fibration, with `Eq_{I,J}`
  composition with `δ_{I,J}` and `Eq(u, v)` the equalizer subobject.
- If `C` is regular (Mathlib's `Regular`), `Sub(C)` has coproducts along every map, given by
  `Subobject.exists` with `Subobject.existsPullbackAdj`; they satisfy Beck–Chevalley for every
  pullback square, by the Beck–Chevalley equality of BicategoriesOfRelations 4.1 and the transfer
  lemma of 5.1, and Frobenius, by `Regular.exists_inf_pullback_eq_exists_inf`. Hence `Sub(C)` is
  a regular fibration. The equality of subobjects itself is not proved here.
- Define `IsCoherentCategory C`: `C` is regular, every `Subobject X` has a least element and
  binary suprema, and every `Subobject.pullback f` preserves them. Then `Sub(C)` is a coherent
  fibration; distributivity is derived from Frobenius and pullback-stability, not assumed.
- Define `IsHeytingCategory C`: `C` is coherent and every `Subobject.pullback f`, as a monotone
  map, has an upper adjoint `∀_f`. Then every `Subobject X` is a Heyting algebra with
  `A ⇒ B = ∀_a (a^* B)` for `a` the arrow of `A`, pullback preserves `⇒`, and `Sub(C)` is a
  first-order fibration.
- `Type u` is a Heyting category, its regularity being `Regular (Type u)` of
  BicategoriesOfRelations 4.4, and `Types.subobjectEquivSet` extends to an isomorphism of
  first-order fibrations between `Sub(Type u)` and the powerset fibration.

**API.**

- `Sub(C)`, the classes `IsCoherentCategory` and `IsHeytingCategory`, the four theorems, and the
  comparison with the powerset fibration.
- The Beck–Chevalley comparison of 2.2 for `Sub(C)`, `C` regular, is an isomorphism for every
  `IsPullback r v u s`. Under the comparison of 5.1 this is the equality
  `(Subobject.pullback u).obj ((Subobject.exists s).obj A) =
  (Subobject.exists r).obj ((Subobject.pullback v).obj A)`, which is BicategoriesOfRelations 4.1
  with `f = s`, `g = u`, `f' = v`, `g' = r`.
- A functor preserving finite limits and regular epimorphisms between regular categories induces
  a morphism of regular fibrations.

**Checks.**

- In `Sub(Type)`, `Subobject.exists f` corresponds to `Set.image f` under
  `Types.subobjectEquivSet`.
- The fibre of `Sub(GrpCat)` over the Klein four-group is the lattice `M₃`, which is not
  distributive, so `Sub(GrpCat)` is not fibrewise distributive.
- For a monomorphism `f`, `Subobject.exists f = Subobject.map f` (`Subobject.exists_iso_map`), so
  `∃_f A` is `A` composed with `f`.

*Needs:* 5.1, 4.2; BicategoriesOfRelations 4.1 (the Beck–Chevalley equality) and 4.4
(`Regular (Type u)`); Mathlib `Subobject`, `Subobject.pullback`, `Subobject.exists`,
`Subobject.existsPullbackAdj`, `Subobject.pullback_top`, `Subobject.inf_pullback`,
`MonoOver.exists`, `Regular`, `Regular.exists_inf_pullback_eq_exists_inf`,
`Types.subobjectEquivSet`.
*Reference:* Jacobs, §4.4 and §4.5 (subobject fibrations); Mathlib's `Regular` follows Gran 2021.

### 5.4 The codomain fibration

For a category `C` with pullbacks, the codomain functor `Arrow.rightFunc : Arrow C ⥤ C` is a
fibration whose cartesian morphisms are the pullback squares. Give the `HasFibers` instance with
fibre `Over I`, and prove that reindexing along `u` is isomorphic to `Over.pullback u`. Then:

- Coproducts exist along every map, `∐_u = Over.map u` with `Over.mapPullbackAdj`; they satisfy
  Beck–Chevalley for every pullback square and Frobenius.
- With finite limits, the codomain fibration has fibred finite products.
- A product along `u` exists if and only if `Over.pullback u` has a right adjoint; an instance of
  Mathlib's `ExponentiableMorphism u` supplies one.
- The codomain fibration of `Type` is not a preorder fibration.
- The inclusion `Sub(C) ⟶ Arrow C` is a morphism of fibrations over `𝟭 C` preserving fibred
  finite products; in a regular category it has a fibrewise left adjoint, the image.

**API.**

- The `IsFibered` and `HasFibers` instances for `Arrow.rightFunc`, the reindexing comparison, and
  the five statements.

**Checks.**

- The coproduct of `⊤` along `Δ_J` in the codomain fibration is `Δ_J : J ⟶ J ⊗ J` as an object of
  `Over (J ⊗ J)`, and its image in `Sub(C)` is the diagonal subobject of 3.2.
- For `C = Type` and families `X` over `I`, `Y` over `J`, both sides of Frobenius at `u : I → J`
  are isomorphic over `J` to the type `Σ i, Y (u i) × X i` with the map `u ∘ Sigma.fst`.

*Needs:* Layers 0–3; Mathlib `Arrow`, `Arrow.rightFunc`, `Over`, `Over.map`, `Over.pullback`,
`Over.mapPullbackAdj`, `ExponentiableMorphism`.
*Reference:* Jacobs, §1.1 (the codomain fibration) and §1.9.

### Examples

- The powerset fibration is the fibrewise image of the codomain fibration of `Type`.
- For a topological space `T`, `Fam(Opens T)` is a first-order fibration. For `T = ℝ` its fibre
  over the one-point type is not Boolean: `¬ ¬ X ≈ X` fails for `X = Ioo 0 1 ∪ Ioo 1 2`, where
  `¬ ¬ X = Ioo 0 2`.

### Dependencies

Layers 0–4; Mathlib's `Subobject`, `Regular`, `Over`, `Arrow`, `ExponentiableMorphism`,
`Order.Frame`, `Set.image` and `Preord` files listed in the supplier contracts; for 5.3,
BicategoriesOfRelations 4.1 and 4.4.

## Layer 6: predicate logic and soundness

### 6.1 Signatures, terms and formulas

A *many-sorted signature* `σ` has a type of sorts, for each list of sorts `dom` and sort `cod` a
type of function symbols `σ.Fn dom cod`, and for each list `dom` a type of relation symbols
`σ.Rel dom`. A *context* `Γ` is a list of sorts; variables are positions `i : Fin Γ.length`, of
sort `Γ.get i`. Terms `Term σ Γ s` are variables and applications of function symbols. Formulas
`Formula σ Γ` are generated by: relation symbols applied to terms; equality `t = t'` of terms of
the same sort; `⊤`; `φ ∧ ψ`; `∃ φ` for `φ : Formula σ (s :: Γ)`, binding the head variable; `⊥`;
`φ ∨ ψ`; `φ ⇒ ψ`; and `∀ φ` for `φ : Formula σ (s :: Γ)`.

The *regular* formulas use only relation symbols, equality, `⊤`, `∧`, `∃`. The *coherent* formulas
add `⊥` and `∨`. All formulas are *first-order*.

Define weakening and simultaneous substitution of terms for variables, on terms and formulas, with
the identity, composition and weakening laws, and prove that both fragments are closed under
substitution.

**API.**

- `Signature`, `Term`, `Formula`, `Formula.IsRegular`, `Formula.IsCoherent`, and the
  implication from regular to coherent.
- Renaming and substitution with their functor laws; closure of the fragments.
- Derived connectives `¬ φ = φ ⇒ ⊥` and `φ ⇔ ψ`.

**Checks.**

- Substituting the identity substitution is the identity; substitution commutes with `∃` after
  weakening the substitution under the binder.
- `∃ x. (x = x)` is regular; `∀ x. ⊤` is first-order and not coherent.

*Needs:* Mathlib `List`, `Fin`.
*Reference:* Jacobs, §4.1.

### 6.2 Deduction

Define, by one inductive family indexed by the fragment, the *sequents* `φ ⊢_Γ ψ` (formulas `φ`,
`ψ` in the context `Γ`) derivable in regular logic, coherent logic and intuitionistic first-order
logic with equality. The rules are:

- identity, cut, and substitution of terms in a derivable sequent;
- `⊤`-introduction; the two-way rule for `∧`;
- the two-way rule for `∃`: `∃ φ ⊢_Γ ψ` if and only if `φ ⊢_{s :: Γ} ψ↑`, where `ψ↑` is the
  weakening of `ψ`;
- Frobenius: `(∃ φ) ∧ ψ ⊢_Γ ∃ (φ ∧ ψ↑)`;
- equality: reflexivity `⊤ ⊢_Γ t = t` and replacement `(t = t') ∧ φ[t] ⊢_Γ φ[t']` for
  `φ : Formula σ (s :: Γ)` and terms `t`, `t'` of sort `s` in `Γ`;
- for coherent logic, `⊥`-elimination, the two-way rule for `∨`, and distributivity
  `φ ∧ (ψ ∨ χ) ⊢_Γ (φ ∧ ψ) ∨ (φ ∧ χ)`;
- for first-order logic, the two-way rules for `⇒` (`φ ∧ ψ ⊢ χ` iff `φ ⊢ ψ ⇒ χ`) and for `∀`
  (`ψ↑ ⊢_{s :: Γ} φ` iff `ψ ⊢_Γ ∀ φ`).

A derivation in a fragment only mentions formulas of that fragment. Prove the admissible rules
used in practice: symmetry and transitivity of equality, congruence of function and relation
symbols, monotonicity of every connective, and in first-order logic the derivability of Frobenius
and distributivity from the rules for `⇒`.

**API.**

- The inductive derivability relation, the inclusion of regular derivations in coherent ones and
  of coherent ones in first-order ones.
- The admissible rules above.

**Checks.**

- `φ ⊢_Γ ∃ φ'` whenever `φ` is `φ'` with a term substituted for the bound variable.
- In the empty signature with one sort `s`, the sequent `∀ ⊤ ⊢_[] ∃ ⊤` in the empty context
  (both quantifiers binding a variable of sort `s`) is not derivable: it fails in the structure
  of 6.5's second Check, so by soundness it has no derivation. The empty context matters: for
  `Γ = [s]` the sequent `∀ φ ⊢_Γ ∃ φ` is derivable, by substituting the variable of `Γ` for the
  bound one.
- For a signature with a relation symbol `R` of empty arity, excluded middle `⊤ ⊢ R ∨ ¬ R` is
  not derivable, by soundness in `Fam(Opens ℝ)` (6.5's third Check).

*Needs:* 6.1.
*Reference:* Jacobs, §4.1 and §4.2.

### 6.3 Structures and interpretation

A *structure* `M` for `σ` in a fibration `p` over a base with chosen finite products assigns an
object `M s` of `B` to each sort, a map `M f : ⟦dom⟧ ⟶ M cod` to each function symbol, and an
object `M R` of the fibre over `⟦dom⟧` to each relation symbol, where `⟦Γ⟧` is formed by recursion
on the list with `⟦[]⟧ = 𝟙_ B` and `⟦s :: Γ⟧ = M s ⊗ ⟦Γ⟧`.

Interpret terms as maps `⟦t⟧ : ⟦Γ⟧ ⟶ M s` (projections and composites with pairings) and formulas
as objects `⟦φ⟧` of the fibre over `⟦Γ⟧`:

```text
⟦R(t₁, …, tₙ)⟧ = ⟨⟦t₁⟧, …, ⟦tₙ⟧⟩^* (M R)        ⟦t = t'⟧ = Eq(⟦t⟧, ⟦t'⟧)
⟦⊤⟧ = ⊤        ⟦φ ∧ ψ⟧ = ⟦φ⟧ ∧ ⟦ψ⟧        ⟦⊥⟧ = ⊥        ⟦φ ∨ ψ⟧ = ⟦φ⟧ ∨ ⟦ψ⟧
⟦φ ⇒ ψ⟧ = ⟦φ⟧ ⇒ ⟦ψ⟧
⟦∃ φ⟧ = ∐ along snd (M s) ⟦Γ⟧ of ⟦φ⟧        ⟦∀ φ⟧ = ∏ along snd (M s) ⟦Γ⟧ of ⟦φ⟧.
```

Regular formulas are interpreted in a regular fibration, coherent formulas in a coherent
fibration, and all formulas in a first-order fibration; the interpretation is one recursive
definition taking the fragment's structure as hypothesis. A sequent `φ ⊢_Γ ψ` *holds* in `M` when
`⟦φ⟧ ≤ ⟦ψ⟧` in the fibre over `⟦Γ⟧`.

**API.**

- `Structure σ p`, `⟦Γ⟧`, `⟦t⟧`, `⟦φ⟧` for the three fragments, and the satisfaction relation.
- Transport of a structure along a morphism of regular (coherent, first-order) fibrations, with
  `H ⟦φ⟧_M ≈ ⟦φ⟧_{H M}` up to the product comparison of `K`.

**Checks.**

- In the powerset fibration with a one-sorted signature, `⟦φ⟧` in the context of length `n` is the
  set of tuples satisfying `φ` in the usual Tarski sense; for single-sorted signatures this agrees
  with Mathlib's `FirstOrder.Language.BoundedFormula.Realize` under the evident translation of
  syntax.
- `⟦x = x⟧ ≈ ⊤` in every structure, by 3.2.

*Needs:* 6.1, 4.1, 3.2, 2.6.
*Reference:* Jacobs, §4.3.

### 6.4 The substitution lemma

For a substitution `θ` from `Γ` to `Γ'` (a term of `Γ` for each variable of `Γ'`), with
interpretation `⟦θ⟧ : ⟦Γ⟧ ⟶ ⟦Γ'⟧`:

```text
⟦t[θ]⟧ = ⟦θ⟧ ≫ ⟦t⟧        ⟦φ[θ]⟧ ≈ ⟦θ⟧^* ⟦φ⟧.
```

The formula case uses, for each connective, that reindexing preserves it: fibred finite products
and coproducts, fibred exponentials, Beck–Chevalley for the `snd` variants of the projection
squares (for `∃`) and of the transposed projection squares (for `∀`). The atomic and equality
cases are pseudofunctoriality of reindexing (0.2), since `⟦t = t'⟧` is itself a reindexing of
`Eq(M s)`. Weakening is the case of a projection.

**API.**

- The two statements, and the special cases of weakening and of substituting one term for the
  head variable.

**Checks.**

- For `φ = ∃ ψ` and `θ` a weakening, the lemma is exactly the Beck–Chevalley isomorphism of a
  projection square of 2.6, in its `snd` variant.

*Needs:* 6.3, 2.6, 3.1, 3.2.
*Reference:* Jacobs, §4.3.

### 6.5 Soundness

*Theorem.* Let `M` be a structure for `σ` in a regular fibration. Every sequent derivable in
regular logic holds in `M`. The same holds for coherent logic in a coherent fibration and for
first-order logic in a first-order fibration.

The proof is by induction on derivations: the substitution rule by 6.4, the `∃` rule by the
adjunction for simple coproducts and 6.4 for weakening, the Frobenius rule by 2.4, the equality
rules by reflexivity and replacement in 3.2, reindexed along the map
`lift (lift (𝟙 ⟦Γ⟧) ⟦t⟧) ⟦t'⟧ : ⟦Γ⟧ ⟶ (⟦Γ⟧ ⊗ M s) ⊗ M s` and transported along the symmetry
`M s ⊗ ⟦Γ⟧ ≅ ⟦Γ⟧ ⊗ M s`, distributivity by 1.2, and the `⇒` and `∀` rules by 1.3 and the
adjunction for simple products.

Corollary: a morphism of regular (coherent, first-order) fibrations preserves the validity of
regular (coherent, first-order) sequents.

**API.**

- The three soundness theorems and the corollary.

**Checks.**

- In the powerset fibration soundness specialises to: a derivable sequent `φ ⊢_Γ ψ` satisfies
  `∀ tuple, φ holds → ψ holds` in every set-valued structure.
- In the powerset fibration with the sort interpreted by `Empty`, the sequent `∀ ⊤ ⊢_[] ∃ ⊤`
  in the empty context fails: `⟦∀ ⊤⟧ = Set.univ` and `⟦∃ ⊤⟧ = ∅` over the one-point type.
- In `Fam(Opens ℝ)` with a relation symbol `R` of empty arity interpreted by `Ioo 0 1` over the
  one-point type, `⊤ ⊢ R ∨ ¬ R` fails: `Ioo 0 1 ⊔ (Ioo 0 1 ⇒ ⊥)` omits the points `0` and `1`.

*Needs:* 6.2–6.4, 4.1.
*Reference:* Jacobs, §4.3.

### Examples

- For a group, viewed as a structure in the powerset fibration for the signature of groups, the
  regular sequent `x · y = x · z ⊢ y = z` holds.
- In `Sub(C)` for a regular category `C`, a structure for the signature with one sort and one
  binary relation symbol is an object with a subobject of its square, and the regular sequent
  expressing transitivity holds exactly when the relation is transitive in the sense of internal
  relations.

### Dependencies

Layers 0–5; Mathlib `ModelTheory/Syntax.lean` and `ModelTheory/Semantics.lean` for the comparison
Check of 6.3 only.

## Downstream consumers

- The roadmap DoubleCategoricalQuantification applies 4.2 to
  the source–target functor `⟨src, tgt⟩ : D₁ ⥤ D₀ × D₀` of a locally posetal cartesian equipment,
  whose fibre over `(x, y)` is the hom-preorder `D(x, y)` and whose reindexing along `(f, g)` is
  restriction. It uses 0.3, 0.4, 1.1–1.3, 2.1–2.6, 3.1, 3.4, 4.1, 4.2 and 6.5.
- Any roadmap on the internal logic of regular categories, pretoposes or toposes can take the
  subobject fibration of 5.3 and the soundness theorem of 6.5 as its starting point.

## Scope and ownership

The implementation belongs in `TauCeti/CategoryTheory/FiberedCategory/`, with the logic of Layer 6
in `TauCeti/CategoryTheory/FiberedCategory/Logic/` and the examples next to the structures they
instantiate. Names in `Suggested.lean` illustrate interfaces, not mandated spellings.

This roadmap owns everything specified in Layers 0–6 except what is cited from FunctorOfPoints
and BicategoriesOfRelations, including the classes `IsCoherentCategory` and `IsHeytingCategory`
and the `CartesianMonoidalCategory` instance on a product category.

It does not own:

- Completeness theorems, classifying (syntactic) fibrations, and the internal language of a
  fibration. Soundness is the only metatheorem here.
- Comprehension categories, display-map and type-theoretic fibrations, fibrations for polymorphic
  or dependent type theory, and the interpretation of dependent type theory. These belong to a
  roadmap on the categorical semantics of type theory; nothing in this roadmap depends on them.
- Higher-order logic, toposes and triposes, beyond `Type` as an example of a Heyting category.
- Opfibrations and bifibrations as a subject: cocartesian lifts appear only in 2.1's comparison.
- The fibrations of algebraic topology. Hurewicz, Serre and Kan fibrations are a different
  notion and share no declarations with this roadmap.
- The pullback functors of a fibration, their identity and composition isomorphisms with the
  coherence laws, their independence of the choice of lifts, cartesian functors over a fixed base,
  and the pseudofunctor of fibres with its comparison with `Pseudofunctor.CoGrothendieck`. These
  are targets of FunctorOfPoints (1.1 and 1.2); 0.1, 0.2 and 0.4 cite them.
- The Beck–Chevalley equality for `Subobject.exists` and `Subobject.pullback` along a pullback
  square of a regular category, and the instance `Regular (Type u)`. Both are targets of
  BicategoriesOfRelations (4.1 and 4.4); 5.3 cites them.

Layer 5.1 uses Mathlib's contravariant `Pseudofunctor.CoGrothendieck`, which is the form Mathlib
proves fibered, and not the covariant `Grothendieck F` of a functor `F : D ⥤ Cat`.

## Exact supplier contracts

### From Mathlib

- `Mathlib/CategoryTheory/FiberedCategory/HomLift.lean` supplies `Functor.IsHomLift` and its
  domain, codomain and factorisation lemmas.
- `Mathlib/CategoryTheory/FiberedCategory/Cartesian.lean` supplies `Functor.IsCartesian`,
  `Functor.IsStronglyCartesian`, the induced maps `IsCartesian.map` and
  `IsStronglyCartesian.map` with their uniqueness lemmas, and `IsCartesian.domainUniqueUpToIso`.
  `Cocartesian.lean` supplies the dual `Functor.IsCocartesian` and
  `Functor.IsStronglyCocartesian`.
- `Mathlib/CategoryTheory/FiberedCategory/Fibered.lean` supplies `Functor.IsPreFibered`,
  `Functor.IsFibered`, `IsPreFibered.pullbackObj`, `IsPreFibered.pullbackMap` and
  `IsFibered.pullbackPullbackIso`. It supplies no reindexing functor; FunctorOfPoints 1.1
  builds one, and 0.1 states it for an arbitrary `HasFibers` instance.
- `Mathlib/CategoryTheory/FiberedCategory/Fiber.lean` supplies `Functor.Fiber`,
  `Fiber.fiberInclusion`, `Fiber.homMk` and `Fiber.inducedFunctor`. `HasFibers.lean` supplies
  the class `HasFibers` with `Fib`, `ι`, `comp_const`, the instance `HasFibers.canonical`,
  `HasFibers.mkPullback`, `HasFibers.pullbackMap`, `HasFibers.inducedMap` and
  `HasFibers.fiber_factorization`.
- `Mathlib/CategoryTheory/FiberedCategory/BasedCategory.lean` supplies `BasedCategory` and
  `BasedFunctor`, compared with morphisms of fibrations in 0.4.
- `Mathlib/CategoryTheory/Bicategory/Grothendieck.lean` supplies
  `Pseudofunctor.CoGrothendieck` (notation `∫ᶜ F`) and its `forget`;
  `Mathlib/CategoryTheory/FiberedCategory/Grothendieck.lean` supplies the instance
  `IsFibered (forget F)`, the fibre inclusion `ι F S` and the `HasFibers (forget F)` instance
  with fibre `F.obj ⟨op S⟩`.
- `Mathlib/CategoryTheory/Adjunction/Mates.lean` supplies `TwoSquare`-based `mateEquiv` with its
  pasting lemmas `mateEquiv_vcomp`, `mateEquiv_hcomp`, `mateEquiv_square`, and `conjugateEquiv`
  with `conjugateEquiv_comp`, `conjugateEquiv_iso`, `conjugateEquiv_of_iso` and the isomorphism
  form `conjugateIsoEquiv`, and `iterated_mateEquiv_conjugateEquiv`, which identifies an iterated
  mate with a conjugate. These carry 2.2 and 2.3.
- `Mathlib/CategoryTheory/Monoidal/Closed/Functor.lean` supplies, for a functor `F` between
  categories with chosen finite products and a left adjoint `L ⊣ F`, the Frobenius morphism
  `frobeniusMorphism F h A`, the exponential comparison `expComparison F A`, their conjugacy
  `frobeniusMorphism_mate`, and `frobeniusMorphism_iso_of_expComparison_iso` and
  `expComparison_iso_of_frobeniusMorphism_iso`. These carry 2.4 and 2.5.
- `Mathlib/CategoryTheory/Limits/Shapes/Pullback/IsPullback/Defs.lean` supplies `IsPullback`.
- `Mathlib/CategoryTheory/Monoidal/Cartesian/Basic.lean` supplies `CartesianMonoidalCategory`
  with `fst`, `snd`, `lift`, `toUnit`; `Mathlib/CategoryTheory/Monoidal/Closed/Basic.lean`
  supplies `MonoidalClosed`, which with `CartesianMonoidalCategory` is Mathlib's notion of
  cartesian closed category (`Monoidal/Closed/Cartesian.lean` holds the lemmas specific to that
  case); `Mathlib/CategoryTheory/Distributive/Cartesian.lean` supplies `IsCartesianDistributive`;
  `Mathlib/CategoryTheory/Monoidal/Category.lean` supplies `prodMonoidal`.
- `Mathlib/CategoryTheory/Limits/Shapes/FiniteProducts.lean` and
  `Mathlib/CategoryTheory/Limits/Preserves/Finite.lean` supply `HasFiniteProducts`,
  `HasFiniteCoproducts`, `PreservesFiniteProducts`, `PreservesFiniteCoproducts`.
- `Mathlib/CategoryTheory/Subobject/Basic.lean` supplies `Subobject`, `Subobject.pullback`,
  `Subobject.pullback_id`, `Subobject.pullback_comp`, `Subobject.exists`,
  `Subobject.existsPullbackAdj`, `Subobject.exists_iso_map`; `Subobject/Lattice.lean` supplies the
  lattice structure, `Subobject.pullback_top` and `Subobject.inf_pullback`;
  `Subobject/MonoOver.lean` supplies `MonoOver`, `MonoOver.pullback`, `MonoOver.exists`,
  `MonoOver.existsPullbackAdj`; `Subobject/Types.lean` supplies `Types.subobjectEquivSet`.
- `Mathlib/CategoryTheory/RegularCategory/Basic.lean` supplies `Regular`, its strong-epi–mono
  factorisations, stability of regular epimorphisms under base change, and Frobenius reciprocity
  `Regular.exists_inf_pullback_eq_exists_inf`. It has no Beck–Chevalley equality for
  `Subobject.exists`, no instance `Regular (Type u)` and no interpretation of regular logic; the
  first two come from BicategoriesOfRelations, and 5.3 and 6.5 provide the third.
- `Mathlib/CategoryTheory/Comma/Arrow.lean` supplies `Arrow` and `Arrow.rightFunc`;
  `Mathlib/CategoryTheory/Comma/Over/Basic.lean` supplies `Over.map`;
  `Mathlib/CategoryTheory/Comma/Over/Pullback.lean` supplies `Over.pullback` and
  `Over.mapPullbackAdj`;
  `Mathlib/CategoryTheory/LocallyCartesianClosed/ExponentiableMorphism.lean` supplies
  `ExponentiableMorphism`, a class over `ChosenPullbacksAlong`.
- `Mathlib/Data/Set/Operations.lean` supplies `Set.image`, `Set.preimage`, `Set.kernImage`;
  `Mathlib/Data/Set/Image.lean` supplies `Set.image_inter_preimage` and
  `Set.image_preimage_inter`; `Mathlib/Data/Set/Lattice/Image.lean` supplies the Galois
  connections `Set.image_preimage` and `Set.preimage_kernImage`;
  `Mathlib/Order/CompleteBooleanAlgebra.lean` supplies `Order.Frame` with `iSup_inf_eq` and
  `inf_iSup_eq`; `Mathlib/Order/Category/{Preord,PartOrd,BddDistLat,HeytAlg}.lean` supply the
  order categories; `Mathlib/Order/Antisymmetrization.lean` supplies the posetal reflection of a
  preorder.
- `Mathlib/ModelTheory/Syntax.lean` and `Semantics.lean` supply single-sorted first-order syntax
  and Tarski semantics, used only for the comparison Check of 6.3. Layer 6's syntax is
  many-sorted and is defined here.

All missing infrastructure specified above is Tau Ceti work. Where Mathlib provides a matching
interface, in particular a reindexing functor for `IsFibered` or a notion of coherent or Heyting
category, use Mathlib's and do not duplicate it.

### From Tau Ceti

- `TauCeti/CategoryTheory/Adjunction/Mates.lean` supplies `mateEquiv_adjunction_id` (the mate
  across identity adjunctions), `homEquiv_conjugateEquiv` (the conjugate in terms of the hom-set
  bijections) and `app_comp_map_hom_app_of_mateEquiv`, `app_comp_map_inv_app_of_mateEquiv`, used
  for the pasting statements of 2.2.

Tau Ceti has no directory `TauCeti/CategoryTheory/FiberedCategory/`. The statements about
fibres and reindexing in Layer 0 are targets of this roadmap, except those cited from
FunctorOfPoints below.

### From FunctorOfPoints

- 1.1: for a functor with `Functor.IsFibered`, the pullback functors between fibres supplied by a
  choice of cartesian lifts, their identity and composition isomorphisms with the coherence laws,
  independence of the choice of lifts up to coherent isomorphism, and cartesian functors over the
  base. Used in 0.1, 0.2 and 0.4.
- 1.2: the category-valued pseudofunctor on `Bᵒᵖ` (Mathlib's `LocallyDiscrete Bᵒᵖ ⥤ᵖ Cat`) given
  by a choice of cartesian lifts, and its equivalence over the base with the forgetful functor of `Pseudofunctor.CoGrothendieck`,
  compatible with cartesian functors. Cited in 0.2; Layers 1–6 do not depend on it.

### From BicategoriesOfRelations

- 4.1: the Beck–Chevalley equality
  `(Subobject.pullback g).obj ((Subobject.exists f).obj a) =
  (Subobject.exists g').obj ((Subobject.pullback f').obj a)` for a pullback square
  `f' ≫ f = g' ≫ g` of a regular category. 4.4: `Regular (Type u)`. Both are used in 5.3 only;
  Layers 0–4 and 6 do not depend on them.

## References

1. B. Jacobs, *Categorical Logic and Type Theory*, Studies in Logic and the Foundations of
   Mathematics 141, Elsevier, 1999. Cited by section; the only item number used is
   Definition 4.2.1 (regular, coherent and first-order fibrations).
2. F. W. Lawvere, *Equality in hyperdoctrines and comprehension schema as an adjoint functor*, in
   Applications of Categorical Algebra, Proc. Sympos. Pure Math. 17, AMS, 1970, pp. 1–14. The
   source of equality as a left adjoint to reindexing along diagonals, of Frobenius reciprocity,
   and of the formula of 3.3.
3. F. W. Lawvere, *Adjointness in foundations*, Dialectica 23 (1969), 281–296; Reprints in Theory
   and Applications of Categories 16 (2006), 1–16. Quantifiers as adjoints to substitution.
4. M. Gran, *An introduction to regular categories*, in New Perspectives in Algebra, Topology and
   Categories, Coimbra Mathematical Texts 1, Springer, 2021. The reference followed by Mathlib's
   `Regular`.
5. A. Grothendieck and M. Raynaud, *Revêtements étales et groupe fondamental (SGA 1)*, Exposé VI,
   [arXiv:math/0206203](https://arxiv.org/abs/math/0206203). The definitions of cartesian morphism
   and fibered category followed by Mathlib.
