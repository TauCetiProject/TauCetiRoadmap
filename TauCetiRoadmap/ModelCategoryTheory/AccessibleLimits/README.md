# Roadmap: limits of accessible categories

**Summary.** This roadmap proves that the basic 2-categorical limits of accessible categories are
accessible, with an explicit rank and with the presentable objects detected on underlying objects, and
draws the consequences the theory of weak factorization systems and model categories needs.

It builds on Mathlib's accessible and locally presentable categories.

- **Equifiers (Layer 1).** The equifier of two natural transformations between accessible functors.
- **Inserters (Layer 2).** The inserter of two accessible functors.
- **Pseudopullbacks and isofibrations (Layer 3).** Mathlib's `CategoricalPullback`; isofibrations; the
  strict pullback along an isofibration.
- **Diagram categories (Layer 4).** Functor categories from a small category.
- **Algebras and coalgebras (Layer 5).** Categories of (co)algebras for endofunctors, (co)pointed
  endofunctors and (co)monads.
- **Cardinal-free forms (Layer 6).** The limit theorem for accessible categories; preimages of accessibly
  embedded subcategories.
- **Locally presentable categories (Layer 7).** Completeness and the adjoint functor theorems.

**Headline theorems.**
- The equifier and the inserter of κ-accessible data are κ-accessible, and an object is κ-presentable
  exactly when its underlying object is (§1.2, §2.1).
- The pseudopullback of κ-accessible categories is κ-accessible (§3.1), and the strict pullback along an
  isofibration is equivalent to it (§3.2).
- The category of coalgebras for an accessible copointed endofunctor or comonad, and of algebras for an
  accessible pointed endofunctor or monad, is accessible (§5.2).
- The preimage of an accessible, accessibly embedded full subcategory under an accessible functor is
  accessible and accessibly embedded (§6.2).
- A locally presentable category is complete, and a functor from a locally presentable category to a
  locally small one is a left adjoint exactly when it preserves colimits (§7.1).

## How to read the build

Layers 1 and 2 are Positselski's two theorems, on equifiers and inserters; everything else is derived from
them and from products. Layer 3 obtains the pseudopullback as an inserter followed by an equifier,
introduces isofibrations and identifies strict pullbacks along them with pseudopullbacks. Layer 4 treats
functor categories the same way. Layer 5 expresses every category of algebras or coalgebras as an inserter
followed by a joint equifier. Layer 6 removes the cardinals by uniformization and deduces the preimage
theorem. Layer 7 is independent of Layers 1–6 and supplies the facts about locally presentable
categories that the later Parts use.

## Conventions

Locators such as (Pos, Thm 4.1, p. 9) refer to the editions listed under [References](#references).

Every statement to prove, define or construct carries a label `X.Y.Z` — its section, then its position
within that section — and a single labeled statement, cited as `§2.1.1` here and `Part AccessibleLimits
§2.1.1` elsewhere, is one target.

- **Universes and sizes.** Categories are `C : Type u` with `Category.{v} C`; presentability is measured in
  a universe `w`: `κ : Cardinal.{w}` with `Fact κ.IsRegular`, Mathlib `IsCardinalPresentable X κ`,
  `IsCardinalAccessibleCategory C κ`, `Functor.IsCardinalAccessible F κ` (F preserves κ-filtered
  colimits), `Functor.PreservesCardinalPresentable F κ`. A category or a set is κ-small when Mathlib's
  `HasCardinalLT` holds for its objects and arrows, or its elements.
  Check: the category of sets in `Type w` is κ-accessible for every regular κ, a set is κ-presentable
  exactly when it has fewer than κ elements, and the functor `X ↦ X × X` is ℵ₀-accessible and preserves
  κ-presentable objects for every κ; the functor `X ↦ X^ℕ` preserves ℵ₁-filtered colimits and does not
  preserve ℵ₀-filtered ones.
- **Chains.** For an infinite cardinal `λ`, a λ-indexed chain in `C` is a functor `λ.ord.ToType ⥤ C`. The
  standing hypothesis of Layers 1–5, written `(κ, λ)`, is: `κ` regular, `λ < κ` infinite, the categories
  are κ-accessible and have colimits of λ-indexed chains, and the functors preserve κ-filtered colimits
  and colimits of λ-indexed chains.
  Check: for `κ = ℵ₁`, `λ = ℵ₀` the hypothesis on a functor says it preserves ℵ₁-filtered colimits and
  sequential colimits; `X ↦ X^ℕ` on sets satisfies the first and fails the second.
- **Which functor preserves presentable objects.** In an inserter or an equifier of `F, G : K ⥤ L` only
  the source functor `F` is asked to preserve κ-presentable objects. (Pos, Rem. 9.3, p. 28.)
  Check: coalgebras for an endofunctor `T` are the inserter of `(𝟭, T)` and algebras the inserter of
  `(T, 𝟭)`; for `T = (−)^ℕ` on sets and `κ = ℵ₁`, the identity preserves ℵ₁-presentable objects and `T`
  does not, since `2^ℕ` is uncountable.
- **Subcategories.** A full subcategory is an `ObjectProperty`; it is *replete* when closed under
  isomorphism (`ObjectProperty.IsClosedUnderIsomorphisms`). It is *accessibly embedded* when it is closed
  under κ-filtered colimits for some regular κ (Mathlib
  `ObjectProperty.IsClosedUnderCardinalFilteredColimits`), and *accessible* when its `FullSubcategory` is
  an accessible category.
  Check: in abelian groups the torsion-free groups are accessible and accessibly embedded. In sets the
  finite sets are closed under ℵ₁-filtered colimits, so accessibly embedded, but not under filtered
  colimits, since ℕ is the union of its finite subsets; so the regular cardinal cannot be fixed at ℵ₀.
- **Pseudopullback.** The pseudopullback of `F : A ⥤ B`, `G : C ⥤ B` is Mathlib's
  `Limits.CategoricalPullback F G`, whose objects are triples `(a, c, F a ≅ G c)`. The *strict* pullback
  has objects the pairs with `F a = G c`.
  Check: for `F = G` the inclusion of one object into the groupoid with two isomorphic objects and no
  non-identity automorphisms, the strict pullback and the pseudopullback are both a point; for `F`, `G`
  the inclusions of the two different objects the strict pullback is empty and the pseudopullback is a
  point. Neither inclusion is an isofibration.

## Layer 1: Preliminaries and equifiers

### 1.1 Directed colimits of a set of presentable objects

**1.1.1.** Prove: let `K` be κ-accessible and `S` a set of κ-presentable objects. The full subcategory
`lim→ S` of objects that are κ-filtered colimits of objects of `S` is closed under κ-filtered colimits in
`K`, is κ-accessible, and its κ-presentable objects are the retracts in `K` of objects of `S`. An object
`E` lies in `lim→ S` exactly when every map from a κ-presentable object of `K` to `E` factors through an
object of `S`. (Pos, Prop. 1.2, p. 6.)

*Proof route.* Positselski's: for `E` satisfying the factorization condition, the canonical diagram of `E`
over `S` is cofinal in its canonical diagram over all κ-presentable objects.

*Needs:* Mathlib `Presentable/Dense.lean`, `Functor.Final`.

**1.1.2.** Prove: for regular `λ ≤ κ`, a λ-accessible category has colimits of λ-indexed chains, and a
λ-accessible functor preserves κ-filtered colimits and colimits of λ-indexed chains.

*Proof route.* A κ-filtered category is λ-filtered; the ordinal `λ` is a λ-directed poset because `λ` is
regular, so a λ-indexed chain is a λ-filtered diagram. (Implicit in Pos, the deduction of Cor. 9.2
from Thm 9.1, p. 28.)

*Needs:* Mathlib `IsCardinalFiltered`, `isCardinalFiltered_preorder`.

**1.1.3.** Prove: a product of fewer than κ κ-accessible categories is κ-accessible, and a family is
κ-presentable exactly when each component is. (Pos, Prop. 2.1, p. 7.)

*Proof route.* κ-filtered colimits commute with κ-small products of sets, and a κ-small product of
κ-filtered categories is κ-filtered.

*Needs:* Mathlib `IsCardinalFiltered`, `HasCardinalLT`.

**Checks.**

- Without the bound on the index set the description of presentable objects fails: in a countable product
  of copies of the category of sets the family of one-point sets is not finitely presentable, since its
  hom functor is a countable product of hom functors, although every component is finitely presentable.

### 1.2 Equifiers

**1.2.1.** Define, for functors `F, G : K ⥤ L` and natural transformations `φ, ψ : F ⟶ G`, the equifier
`equifier φ ψ : ObjectProperty K` of the objects `X` with `φ.app X = ψ.app X`, and the joint equifier of a
family of such pairs.

**1.2.2.** Prove: the equifier is replete, is closed under every colimit that `F` preserves and under
every limit that `G` preserves.

**1.2.3.** Prove: under `(κ, λ)`, if `F` preserves κ-presentable objects, every map in `K` from a
κ-presentable object to an object of the equifier factors through an object of the equifier that is
κ-presentable in `K`. (Pos, Prop. 3.2, pp. 7–8.)

*Proof route.* Positselski's: write the target as a κ-filtered colimit of κ-presentable objects and build a
λ-indexed chain along which `φ` and `ψ` are successively equalized; its colimit is κ-presentable, being a
κ-small colimit of κ-presentable objects, and `F` of it is the colimit of the chain of images.

*Needs:* §1.2.1; Mathlib `isCardinalPresentable_of_isColimit`, `Presentable/Dense.lean`.

**1.2.4.** Prove: under `(κ, λ)` with `F` preserving κ-presentable objects, the equifier is κ-accessible,
an object of it is κ-presentable exactly when it is κ-presentable in `K`, and the inclusion preserves
κ-filtered colimits and colimits of λ-indexed chains. (Pos, Thm 3.1, p. 7.)

*Proof route.* §1.1.1 with `S` the κ-presentable objects of `K` lying in the equifier, and §1.2.3.

*Needs:* §1.1.1, §1.2.2, §1.2.3.

**1.2.5.** Prove the same for the joint equifier of fewer than κ pairs. (Pos, Rem. 3.3, pp. 8–9.)

*Needs:* §1.1.3, §1.2.4.

**Checks.**

- For `F = G = 𝟭` on sets, `φ = 𝟙` and `ψ = 𝟙` the equifier is everything. For `K` the category of sets
  with an endomorphism, `F = G` the forgetful functor, `φ` the endomorphism and `ψ` the identity, the
  equifier is the category of sets, embedded as the sets with identity endomorphism.
- In §5.2.1 the source functors of the equifiers are forgetful functors of `Inserter (𝟭 _) T`, which
  preserve κ-presentable objects by §2.1.4, and the target functors involve `T`, which need not; so the
  asymmetric hypothesis is the one used. (Pos, Rem. 9.3, p. 28.)

### Dependencies

Mathlib.

## Layer 2: Inserters

### 2.1 The inserter of two accessible functors

**2.1.1.** Prove: if `K` and `L` have κ-filtered colimits, `F` and `G` preserve them and `F X` is
κ-presentable, then `(X, ψ)` is κ-presentable in `Inserter F G` whenever `X` is κ-presentable. (Pos,
Prop. 4.2, pp. 9–10; the hypotheses are the standing assumptions of Pos, §4, p. 9.)

*Proof route.* The hom set out of `(X, ψ)` is an equalizer of hom sets out of `X` and out of `F X`, and
κ-filtered colimits commute with equalizers.

*Needs:* Mathlib `Inserter`, `Inserter.proj`.

**2.1.2.** Prove the chain-construction lemma: under `(κ, λ)` with `F` preserving κ-presentable objects,
for `(K, φ)` in the inserter, κ-presentable `S`, `T`, maps `S ⟶ T ⟶ K` and `σ : F S ⟶ G T` compatible with
`φ`, there are `(U, ψ)` in the inserter with `U` κ-presentable, a map `(U, ψ) ⟶ (K, φ)` and a map `T ⟶ U`
over `K` such that `ψ` restricted to `F S` is `σ` followed by `G T ⟶ G U`. (Pos, Lemma 4.5, pp. 10–13.)

*Needs:* §2.1.1; Mathlib `isCardinalPresentable_of_isColimit`.

**2.1.3.** Prove: for `(K, φ)` in the inserter, the category of objects of the inserter with κ-presentable
underlying object over `(K, φ)` is κ-filtered, and its projection to the canonical diagram of `K` is
final. (Pos, Props 4.3, 4.4, pp. 10, 13–16.)

*Needs:* §2.1.2; Mathlib `Functor.Final`, `IsCardinalFiltered`.

**2.1.4.** Prove: under `(κ, λ)` with `F` preserving κ-presentable objects, `Inserter F G` is
κ-accessible, `(X, ψ)` is κ-presentable exactly when `X` is, and `Inserter.proj` preserves κ-filtered
colimits and colimits of λ-indexed chains, is conservative and preserves and reflects κ-presentable
objects. (Pos, Thm 4.1, p. 9.)

*Needs:* §2.1.1, §2.1.3; Mathlib `Inserter/Limits.lean`.

**2.1.5.** Prove the same for the joint inserter of fewer than κ pairs of functors. (Pos, Rem. 4.6,
p. 17.)

*Needs:* §1.1.3, §2.1.4.

**2.1.6.** Prove the universal property: functors `X ⥤ Inserter F G` are equivalent to pairs of a functor
`H : X ⥤ K` and a natural transformation `H ⋙ F ⟶ H ⋙ G`.

**Checks.**

- For `F = G = 𝟭` on sets the inserter is the category of sets with an endomorphism; `(X, f)` is finitely
  presentable in it exactly when it is finitely presented as a module over the free monoid on one
  generator, which for `X` finite holds and for `(ℕ, successor)` holds although `ℕ` is infinite. So the
  description "presentable exactly when the underlying object is" requires `κ` uncountable.
- The comma category of two functors is the inserter of the two composites on a product, and for it
  Mathlib's `Comma.isCardinalAccessibleCategory` needs no chain hypothesis.

### Dependencies

Layer 1 (§1.1.3).

## Layer 3: Pseudopullbacks and isofibrations

### 3.1 Pseudopullbacks

**3.1.1.** Prove: under `(κ, λ)`, if `F : A ⥤ B` and `G : C ⥤ B` both preserve κ-presentable objects, then
`CategoricalPullback F G` is κ-accessible, a triple `(a, c, θ)` is κ-presentable exactly when `a` and `c`
are, and both projections preserve κ-filtered colimits, colimits of λ-indexed chains and κ-presentable
objects. (Pos, Cor. 5.1, p. 17.)

*Proof route.* The inserter of `(a, c) ↦ (F a, G c)` and `(a, c) ↦ (G c, F a)` gives quadruples
`(a, c, θ', θ'')`; the joint equifier of the two composites with identities gives the triples with `θ'`
invertible.

*Needs:* §1.1.3, §1.2.5, §2.1.4; Mathlib `CategoricalPullback`.

**3.1.2.** Prove the same for the iso-inserter of `P, Q : H ⥤ G`, the category of pairs
`(h, P h ≅ Q h)`. (Pos, Rem. 5.2, pp. 18–19.)

*Needs:* §3.1.1.

### 3.2 Isofibrations

**3.2.1.** Define `Functor.IsIsofibration P` for `P : E ⥤ B`: for every object `e` and isomorphism `P e ≅ b`
there are an isomorphism `e ≅ e'` and an equality `P e' = b` carrying the first to the second. Prove:
isomorphisms of categories, composites and base changes of isofibrations are isofibrations; inclusions of
replete full subcategories, `Inserter.proj`, the projections of a categorical pullback, and the forgetful
functors of §5.1 are isofibrations.

**3.2.2.** Prove: for an isofibration `P : E ⥤ B` and any `F : A ⥤ B`, the functor from the strict
pullback of categories to `CategoricalPullback F P` sending `(a, e)` to `(a, e, 𝟙)` is an equivalence,
compatible with the projections to `A` and `E`. (Joyal–Street, Thm 1; used at GKR, proof of Lemma 2.14,
p. 8.)

*Proof route.* The functor is fully faithful for any `P`; essential surjectivity lifts the isomorphism
`θ` through `P`.

*Needs:* §3.2.1; Mathlib `CategoricalPullback`, `Cat/Limit.lean`.

**Checks.**

- The inclusion of one object into the groupoid with two isomorphic objects is not an isofibration, and
  for the two different inclusions the comparison of §3.2.2 is the functor from the empty category to
  a point.
- The forgetful functor from groups to sets is an isofibration: a bijection out of the underlying set of
  a group transports the group structure.

### Dependencies

Layers 1, 2.

## Layer 4: Diagram categories

### 4.1 Functor categories

**4.1.1.** Prove: under `(κ, λ)`, for a κ-small category `C` and a κ-accessible `K` with colimits of
λ-indexed chains, `C ⥤ K` is κ-accessible and a functor is κ-presentable exactly when all its values
are. (Pos, Thm 6.1, p. 19.)

*Proof route.* The joint inserter of "source" and "target" from the product over objects to the product
over arrows gives families of maps; the joint equifier over composable pairs and over objects gives the
functors.

*Needs:* §1.1.3, §1.2.5, §2.1.5.

**Checks.**

- For `C` the category with two objects and one arrow, §4.1.1 recovers Mathlib's accessibility of
  `Arrow K`, which holds for every regular κ without the chain hypothesis.
- The bound on `C` is needed for the description of presentable objects: for `C` a discrete category with
  ℵ₁ objects, `K` sets, `κ = ℵ₁` and `λ = ℵ₀`, the constant functor at a point is not ℵ₁-presentable,
  being the ℵ₁-directed union of the functors that are a point on countably many objects and empty
  elsewhere, none of which receives a map from it.

### Dependencies

Layers 1, 2.

## Layer 5: Algebras and coalgebras

### 5.1 The categories

**5.1.1.** Construct equivalences, over the base category, `Endofunctor.Algebra T ≌ Inserter T (𝟭 _)` and
`Endofunctor.Coalgebra T ≌ Inserter (𝟭 _) T`.

**5.1.2.** Define the category `PointedEndofunctor.Algebra R η` of algebras for a pointed endofunctor
`(R, η : 𝟭 ⟶ R)`: algebras `(X, a : R X ⟶ X)` of the endofunctor with `η_X ≫ a = 𝟙`; and dually
`CopointedEndofunctor.Coalgebra L ε` for `(L, ε : L ⟶ 𝟭)`. Identify each with an equifier in the
corresponding inserter, and identify `Monad.Algebra` and `Comonad.Coalgebra` with joint equifiers of two
pairs.

**5.1.3.** Prove: the forgetful functors of all six categories are faithful, conservative isofibrations;
on the coalgebra side they create the colimits that exist in the base, on the algebra side the limits.
(GKR, proof of Lemma 2.11, p. 7.)

*Needs:* §3.2.1; Mathlib `Inserter/Limits.lean`, `Monad/Limits.lean`.

### 5.2 Accessibility

**5.2.1.** Prove: under `(κ, λ)` for an endofunctor `T` of `K`, the categories of coalgebras for `T`, for
a copointed structure on `T`, and for a comonad structure on `T` are κ-accessible with colimits of
λ-indexed chains, a coalgebra is κ-presentable exactly when its underlying object is, and the forgetful
functor preserves κ-filtered colimits and colimits of λ-indexed chains.

*Proof route.* The inserter of `(𝟭, T)` by §2.1.4, whose source functor is the identity, followed by the
joint equifier of §5.1.2 by §1.2.5, whose source functors are the forgetful functor and, for the
coassociativity, the forgetful functor again.

*Needs:* §1.2.5, §2.1.4, §5.1.2.

**5.2.2.** Prove: under `(κ, λ)`, if moreover `T` preserves κ-presentable objects, the same holds for the
categories of algebras for `T`, for a pointed structure on `T`, and for a monad structure on `T`. (AR,
Thm 2.78 is the cardinal-free form.)

*Proof route.* The inserter of `(T, 𝟭)`, followed by the joint equifier whose source functors are the
forgetful functor `U` for the unit law and `U ⋙ T ⋙ T` for the associativity; both preserve κ-presentable
objects by §2.1.4 and the hypothesis on `T`.

*Needs:* §1.2.5, §2.1.4, §5.1.2.

**Checks.**

- For `T = (−)^ℕ` on sets, `κ = ℵ₁`, `λ = ℵ₀`, the hypothesis of §5.2.1 fails only through sequential
  colimits; for `T = (−) × A` every hypothesis holds and coalgebras are sets with a map to `A` and an
  endomorphism.
- For the list monad on sets, §5.2.2 gives that a monoid is ℵ₁-presentable exactly when it is countable.

### Dependencies

Layers 1, 2 and §3.2.1.

## Layer 6: Cardinal-free forms

### 6.1 The limit theorem

**6.1.1.** Prove: for accessible categories and accessible functors, the inserter, the equifier, the
pseudopullback and the categories of (co)algebras of Layer 5 for accessible (co)pointed endofunctors and
(co)monads are accessible, and their projections and forgetful functors are accessible. (Pos,
Cor. 9.2, p. 28; Makkai–Paré, Thm 5.1.6.)

*Proof route.* Choose a regular `λ` for which all the categories and functors involved are
λ-accessible; by §1.1.2 they have and preserve colimits of λ-indexed chains. Mathlib's uniformization,
applied to the finite family of functors, gives `κ` sharply above `λ` for which the categories are
κ-accessible and the source functors preserve κ-presentable objects, so `(κ, λ)` holds.

*Needs:* §1.1.2, §1.2.4, §2.1.4, §3.1.1, §5.2.1, §5.2.2; Mathlib
`IsCardinalAccessibleCategory.uniformization_of_small`, `Cardinal.SharplyLT`.

### 6.2 Preimages of accessibly embedded subcategories

**6.2.1.** Prove: let `F : K ⥤ M` be an accessible functor between accessible categories and `P` a replete
full subcategory of `M` that is accessible and accessibly embedded. Then the preimage of `P` under `F` is
accessible and accessibly embedded in `K`. (AR, Rem. 2.50; HTT, Prop. A.2.6.5 and Cor. A.2.6.7 are the
case of presentable categories.)

*Proof route.* The preimage is the strict pullback of the inclusion of `P`, an isofibration, along `F`;
apply §3.2.2, then §6.1.1 for the pseudopullback, then invariance under equivalence.

*Needs:* §3.2.2, §6.1.1; Mathlib `Equivalence.isAccessibleCategory`.

**6.2.2.** Prove: the intersection of a small family of accessible, accessibly embedded replete full
subcategories of an accessible category is accessible and accessibly embedded.

*Needs:* §6.2.1, §1.1.3.

**Checks.**

- In the arrow category of sets, the bijections and the surjections each form an accessible, accessibly
  embedded replete full subcategory; the bijections are the preimage of the surjections under the functor
  sending a map `f : X ⟶ Y` to the diagonal `X ⟶ X ×_Y X`, intersected with the surjections.
- Repleteness is needed: a non-replete full subcategory has a preimage that depends on the choice of
  objects in each isomorphism class.

### Dependencies

Layers 1–5.

## Layer 7: Locally presentable categories

### 7.1 Completeness and adjoint functor theorems

**7.1.1.** Prove: a locally presentable category has all small limits. (AR, Cor. 1.28.)

*Proof route.* A locally κ-presentable category is equivalent to a reflective subcategory of the category
of presheaves on its κ-presentable objects, closed under κ-filtered colimits; reflective subcategories of
complete categories are complete.

*Needs:* Mathlib `IsCardinalLocallyPresentable.iff_exists_isStrongGenerator`, `Presentable/Dense.lean`,
`hasLimits_of_reflective`.

**7.1.2.** Prove: a functor from a locally presentable category to a locally small category is a left
adjoint exactly when it preserves small colimits; a functor between locally presentable categories is a
right adjoint exactly when it is accessible and preserves small limits; a right adjoint between locally
presentable categories is accessible. (AR, Thm 1.66.)

*Proof route.* For the right adjoint, Mathlib's solution-set condition for accessible functors and the
general adjoint functor theorem, with §7.1.1. For the left adjoint, let `F : C ⥤ D` preserve colimits
and let `A` be the small dense subcategory of κ-presentable objects of `C`. For `d` in `D` let `c_d` be
the colimit in `C` of the small diagram of pairs `(a, F a ⟶ d)` with `a` in `A`; since `F` preserves
it there is a map `F c_d ⟶ d`, and every `F c ⟶ d` factors through it because `c` is the colimit of
its canonical diagram over `A`. Of `D` this uses only that it is locally small, so that the diagram
is small. This is the solution-set condition for `F.op`, and the general adjoint functor theorem
applies to `F.op` because `Cᵒᵖ` is complete; `Adjunction.unop` returns the adjunction.

*Needs:* §7.1.1; Mathlib `SolutionSetCondition.lean`,
`isRightAdjoint_of_preservesLimits_of_solutionSetCondition`, `Presentable/Dense.lean`, `Adjunction.unop`,
`Adjunction.isCardinalPresentable_leftAdjoint_obj`.

**7.1.3.** Prove: an accessible category is complete exactly when it is cocomplete. (AR, Cor. 2.47.)

*Proof route.* A cocomplete accessible category is locally presentable, hence complete by §7.1.1. For
the converse, let `C` be κ-accessible and complete; the restricted Yoneda functor from `C` to presheaves
on its κ-presentable objects is fully faithful, preserves limits and κ-filtered colimits, so it satisfies
the solution-set condition and has a left adjoint by the general adjoint functor theorem. So `C` is
reflective in a cocomplete category, hence cocomplete.

*Needs:* §7.1.1; Mathlib `SolutionSetCondition.of_isCardinalAccessible`,
`isRightAdjoint_of_preservesLimits_of_solutionSetCondition`, `Presentable/Dense.lean`,
`Presentable/Presheaf.lean`, `hasColimits_of_reflective`.

**7.1.4.** Prove: for a small category `C` and a locally presentable `K`, `C ⥤ K` is locally presentable.

*Needs:* §7.1.1; Mathlib `Presentable/Presheaf.lean`.

**Checks.**

- The category of fields is accessible and has neither an initial object nor binary products, so §7.1.1
  needs cocompleteness.
- The inclusion of abelian groups into groups preserves limits and filtered colimits, so §7.1.2 gives it a
  left adjoint, the abelianization. The contravariant power set functor from sets to the opposite of the
  category of sets preserves colimits and is a left adjoint; its target is locally small but not locally
  presentable, which is why the left-adjoint half of §7.1.2 asks only for a locally small target.

### Examples

- The category of small categories is the category of algebras for a finitary monad on graphs. By §5.2.2
  it is ℵ₁-accessible with ℵ₁-presentable objects the countable categories; it is complete because
  the forgetful functor to graphs creates limits (§5.1.3), hence cocomplete by §7.1.3, hence locally
  ℵ₁-presentable.

### Dependencies

Mathlib.

## Downstream consumers

Part WeakFactorizationSystems uses §3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1, §7.1.2 and §7.1.3. Part
ModelCategories uses §3.2.1, §5.2.1, §5.2.2, §6.2.1, §6.2.2, §7.1.1, §7.1.3 and §7.1.4. Part
CylinderModelStructures uses §7.1.2; Part MonoidalModelCategories uses §5.2.2; Part
EnrichedHomotopyTheory uses §5.2.2 and §6.2.1; Part BousfieldLocalization uses §6.2.1. The roadmap
EnrichedCategories uses §5.2.2. The roadmap AlgebraicWeakFactorizationSystems uses §3.2.2, §5.1.2, §5.1.3,
§6.1.1 and §7.1.2–§7.1.4.

## Scope and ownership

Already in the library, cited and not planned: Mathlib's `IsCardinalAccessibleCategory`,
`IsCardinalLocallyPresentable`, accessible functors, `Cardinal.SharplyLT`, uniformization, the
accessibility of comma, arrow, over and under categories, the solution-set condition for accessible
functors, reflective accessibly embedded subcategories, `CategoricalPullback` with its universal property,
`Inserter` with its limits and colimits, `Endofunctor.Algebra`, `Monad.Algebra`; Tau Ceti's equivalence
invariance of categorical pullbacks.

Not in this roadmap: weak factorization systems and the small object argument (Part
WeakFactorizationSystems); accessible classes of weak equivalences (Part ModelCategories §4.1); enriched
accessibility.

## Exact supplier contracts

### From Mathlib

- `CategoryTheory/Presentable/`: `IsCardinalPresentable`, `isCardinalPresentable`,
  `Functor.IsCardinalAccessible`, `Functor.IsAccessible`, `Functor.PreservesCardinalPresentable`,
  `IsCardinalFiltered`, `IsCardinalFiltered.exists_cardinal_directed`, `HasCardinalFilteredGenerator`,
  `IsCardinalAccessibleCategory`, `IsAccessibleCategory`, `IsCardinalLocallyPresentable`,
  `IsLocallyPresentable`, `IsCardinalLocallyPresentable.iff_exists_isStrongGenerator`,
  `isCardinalPresentable_of_isColimit` (κ-small colimits of κ-presentable objects),
  `Cardinal.SharplyLT` with `SharplyLT.of_pow_lt`, `SharplyLT.exists_of_small`,
  `IsCardinalAccessibleCategory.uniformization`, `uniformization_of_small`, `uniformization_pair`,
  `Comma.isCardinalAccessibleCategory` with the instances for `Arrow`, `Over`, `Under`,
  `Adjunction.isCardinalPresentable_leftAdjoint_obj`, `Adjunction.isCardinalLocallyPresentable`,
  `Equivalence.isLocallyPresentable`, `Equivalence.isAccessibleCategory`,
  `MorphismProperty.isLocallyPresentable_isLocal`, the solution-set condition for accessible functors
  (`SolutionSetCondition.lean`), the κ-presentable objects of `Type w` (`Type.lean`), presheaf categories
  under `HasPullbacks` (`Presheaf.lean`), and the canonical κ-filtered diagram of κ-presentable objects
  over an object (`Dense.lean`).
- `CategoryTheory/Limits/Shapes/Pullback/Categorical/Basic.lean`: `Limits.CategoricalPullback`, `π₁`, `π₂`,
  `CategoricalPullback.functorEquiv`, `CatCommSq`.
- `CategoryTheory/Inserter/`: `Inserter F G`, `Inserter.proj`, `Inserter.τ`, limits and colimits in
  `Inserter F G` (`Limits.lean`).
- `CategoryTheory/Endofunctor/Algebra.lean`: `Endofunctor.Algebra`, `Endofunctor.Coalgebra`, their
  forgetful functors. `CategoryTheory/Monad/`: `Monad.Algebra`, `Comonad.Coalgebra`, `Monad.forget`,
  creation of limits by `Monad.forget`.
- `CategoryTheory/ObjectProperty/`: `ObjectProperty`, `FullSubcategory`, `inverseImage`,
  `IsClosedUnderIsomorphisms`, `IsClosedUnderColimitsOfShape`, `IsClosedUnderCardinalFilteredColimits`.
  `CategoryTheory/Adjunction/AdjointFunctorTheorems.lean`: the general adjoint functor theorem.
  `CategoryTheory/Adjunction/Opposites.lean`: `Adjunction.unop`. `CategoryTheory/Category/Cat/Limit.lean`:
  limits in `Cat`.

### From Tau Ceti

- `TauCeti/CategoryTheory/Limits/Shapes/Pullback/Categorical/Equivalence.lean`:
  `CategoricalPullback.sndEquiv`, `CategoricalPullback.isEquivalence_π₂`.

### From TauCetiRoadmap

None.

## References

- **Pos.** Leonid Positselski, *Notes on limits of accessible categories*, arXiv:2310.16773,
  [arXiv](https://arxiv.org/abs/2310.16773). Statement numbers and pages are those of the arXiv version.
  Prop. 1.2 (p. 6); Prop. 2.1 (p. 7); Thm 3.1, Prop. 3.2, Rem. 3.3 (pp. 7–9); Thm 4.1, Props 4.2–4.4,
  Lemma 4.5, Rem. 4.6 (pp. 9–17); Cor. 5.1, Rem. 5.2 (pp. 17–19); Thm 6.1 (p. 19); Cor. 9.2,
  Rem. 9.3 (p. 28).
- **AR.** Jiří Adámek and Jiří Rosický, *Locally presentable and accessible categories*, London Math.
  Soc. Lecture Note Series 189, Cambridge University Press, 1994. Cor. 1.28 (completeness), Thm 1.66
  (adjoint functor theorem), Cor. 2.47, Rem. 2.50, Thm 2.78; cited by locator only.
- **Makkai–Paré.** Michael Makkai and Robert Paré, *Accessible categories: the foundations of categorical
  model theory*, Contemporary Mathematics 104, American Mathematical Society, 1989. Thm 5.1.6 (the limit
  theorem); cited by locator only.
- **Joyal–Street.** André Joyal and Ross Street, *Pullbacks equivalent to pseudopullbacks*, Cahiers Topologie
  Géom. Différentielle Catég. 34 (1993), 153–156,
  [Numdam](https://www.numdam.org/item/CTGDC_1993__34_2_153_0/). Thm 1.
- **GKR.** Richard Garner, Magdalena Kędziorek and Emily Riehl, *Lifting accessible model structures*,
  J. Topol. 13 (2020), 59–76, [arXiv:1802.09889](https://arxiv.org/abs/1802.09889). Statement numbers and
  pages are those of the arXiv version. Lemma 2.11 (p. 7), Lemma 2.14 (p. 8).
- **HTT.** Jacob Lurie, *Higher Topos Theory*, author's PDF, version of 9 April 2017,
  [math.ias.edu/~lurie/papers/HTT.pdf](https://www.math.ias.edu/~lurie/papers/HTT.pdf). Prop. A.2.6.5,
  Cor. A.2.6.7.
