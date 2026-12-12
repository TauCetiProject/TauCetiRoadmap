# Roadmap: Small copresheaves and admissible restriction

**Summary.** For a possibly large locally small category $X$, form the full subcategory $\mathcal P(X)$ of covariant set-valued functors that admit small colimit presentations by corepresentables. Precomposition along $f\colon X\to Y$ restricts to $\mathcal P(Y)\to\mathcal P(X)$ exactly when the copresheaves $Y(y,f(-))$ are small for all $y\in Y$. The restricted functor acts by whiskering on natural transformations and preserves small colimits.

- [Mathlib's covariant Yoneda embedding](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/CategoryTheory/Yoneda.lean) supplies the generators and identifies their maps into a copresheaf with its elements.
- [Mathlib's functor-category limits and colimits](https://github.com/leanprover-community/mathlib4/tree/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/CategoryTheory/Limits/FunctorCategory) supply pointwise colimits and colimit preservation by evaluation and precomposition.
- [Mathlib's object properties](https://github.com/leanprover-community/mathlib4/tree/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/CategoryTheory/ObjectProperty) supply the full subcategory and the interface for closure under colimits.
- [Tau Ceti's ind-objects](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/CategoryTheory/Presentable/Ind.lean) use filtered presentations. The colimit shapes here range over all small categories.
- [Tau Ceti's small-cover sites](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/CategoryTheory/Sites/CofinalSmallCovers.lean) use small cofinal families of covers for sheaf constructions. The smallness here concerns a presentation of an individual covariant functor by corepresentables.

The first layer builds presentations and proves local smallness. The second establishes closure under small colimits and compares the construction with the whole functor category on a small base. The third proves the corepresentable test and constructs restriction.

## Conventions

The object types of $X$ and $Y$ have independent universes. Their morphisms and the values of the copresheaves lie in the same universe $w$. A small indexing category has objects and morphisms in $w$. The corepresentable at $x$ is the covariant functor $X(x,-)$, and the functor of corepresentables has source $X^{\mathrm{op}}$.

## Layer 1: Presentations and local smallness

### 1.1 Small copresheaves

A presentation of $F\colon X\to\mathbf{Set}_w$ consists of a small category $J$, a diagram $J\to X^{\mathrm{op}}$, and a colimiting cocone from the associated diagram of corepresentables to $F$. The property of being a small copresheaf is existence of such a presentation. It is invariant under natural isomorphism. Each corepresentable has a one-object presentation. The category $\mathcal P(X)$ is the full subcategory on this property.

*Needs:* Mathlib's covariant Yoneda embedding, colimiting cocones, and full subcategories of object properties.

### 1.2 Local smallness

If $F$ has a small presentation, the natural transformations $F\to G$ form a $w$-small type for every $G\colon X\to\mathbf{Set}_w$. Restrict a transformation along each presentation leg and use covariant Yoneda to record its value in a small product. The colimit universal property makes this assignment injective. In particular, $\mathcal P(X)$ is locally small at $w$.

*Needs:* Mathlib's covariant Yoneda equivalence and smallness under injection; §1.1.

## Layer 2: Small colimits and small bases

### 2.1 Closure under small colimits

For a small diagram of small copresheaves, its colimit in the functor category is small. Choose a presentation for each diagram object. The total presentation has objects given by pairs of an outer index and an inner index. Its arrows pair an outer arrow with an arrow between the corresponding corepresentables, subject to compatibility with the presentation legs. A map from a corepresentable into a presented functor factors through one generator by covariant Yoneda and pointwise surjectivity of the colimit injections taken jointly. This supplies the lifts over outer arrows needed to descend a cocone to the outer diagram. Consequently $\mathcal P(X)$ has small colimits and the inclusion preserves them. These colimits are computed pointwise.

*Needs:* Mathlib's pointwise colimits, joint surjectivity of colimit maps in types, and closure under colimits in full subcategories; §1.1.

### 2.2 Comparison on a small base

When $X$ is small at $w$, the category-of-elements density cocone gives a small presentation of every copresheaf. The original inclusion $\mathcal P(X)\to[X,\mathbf{Set}_w]$ is then an equivalence. Its inverse retains the underlying functor and each original natural transformation.

*Needs:* Mathlib's category-of-elements density cocone and comparison of shrunken and ordinary corepresentables; §§1.1 and 2.1.

## Layer 3: Admissibility of precomposition

### 3.1 Corepresentable test

A functor $f\colon X\to Y$ is $\mathcal P$-admissible if $F\circ f$ is small for every $F\in\mathcal P(Y)$. This is equivalent to requiring $Y(y,f(-))$ to be small for every $y\in Y$. The forward direction uses the smallness of corepresentables. In the reverse direction, precomposition carries a small presentation of $F$ to a small colimit of the restricted corepresentables, so closure under small colimits applies. Identities and composites are admissible. Every functor with small source is admissible.

*Needs:* Mathlib's precomposition functor and its preservation of pointwise colimits; §§1.1, 2.1, and 2.2.

### 3.2 Restriction functor

For an admissible $f\colon X\to Y$, restriction is a functor $\mathcal P(Y)\to\mathcal P(X)$. It sends $F$ to $F\circ f$ and a natural transformation $\alpha\colon F\to G$ to the whiskered natural transformation with components $\alpha_{f(x)}$. It commutes with the full inclusions and preserves small colimits.

*Needs:* Mathlib's whiskering and reflection of colimits by fully faithful functors; §§1.1, 2.1, and 3.1.

## Worked examples

- The small-source result applies even when $Y$ has a large object type.
- For a discrete category $X$ on a type that is large at $w$, take the unique functor to the terminal category. The terminal corepresentable restricts to the constant singleton copresheaf on $X$. A small diagram of corepresentables has support on a small family of objects, so that restriction is outside $\mathcal P(X)$. This is a mathematical check of the large-base distinction.

## Scope and ownership

This roadmap develops ordinary set-valued copresheaves, arbitrary small colimits, and admissible restriction. The presentation data and full subcategory supply the common interface for [left Kan extensions](../SmallCopresheafKanExtensions/README.md) and [accessible copresheaves](../AccessibleCopresheaves/README.md).

## Exact supplier contracts

### From Mathlib

| Milestone | Existing supplier | Interface provided here |
| --- | --- | --- |
| §1.1 | `CategoryTheory.coyoneda`, `Limits.Cocone` and `Limits.IsColimit`, `ObjectProperty.FullSubcategory` and `ObjectProperty.ι` | `SmallCopresheafPresentation`, `IsSmallCopresheaf`, `SmallCopresheaves`, `smallCopresheavesInclusion` |
| §1.2 | `coyonedaEquiv`, `small_of_injective`, `LocallySmall` | `small_natTrans_of_smallCopresheaf`, `smallCopresheaves_locallySmall` |
| §2.1 | `Types.jointly_surjective_of_isColimit`, `ObjectProperty.IsClosedUnderColimitsOfShape` and the full-subcategory colimit instances | `isSmallCopresheaf_of_isColimit`, `smallCopresheaves_hasColimits`, `smallCopresheavesInclusion_preservesColimits` |
| §2.2 | `Functor.Elements.isColimitShrinkCoyonedaCocone`, `shrinkCoyonedaIsoCoyoneda` | `isSmallCopresheaf_of_smallBase`, `smallBaseCompletionEquivalence` |
| §§3.1–3.2 | `Functor.whiskeringLeft`, `Functor.whiskerLeft`, `preservesColimits_of_reflects_of_preserves` | `PAdmissible`, `pAdmissible_iff_corepresentables`, `pAdmissible_of_smallBase`, `smallCopresheafRestriction`, `smallCopresheafRestriction_preservesColimits` |

The interface uses Mathlib at the Tau Ceti Roadmap pin. The two neighboring Tau Ceti developments supply context for the proposed API.

## References

- Brian Day and Stephen Lack, [*Limits of small functors*](https://arxiv.org/abs/math/0610439), §§1–2.
- Ivan Di Liberti, [*Towards Higher Topology*](https://arxiv.org/abs/2009.14145), Definition 2.2.4 and §2.2.1.
