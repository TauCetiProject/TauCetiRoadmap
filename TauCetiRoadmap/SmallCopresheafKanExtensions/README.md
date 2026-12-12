# Roadmap: Left Kan extension of small copresheaves

**Summary.** Let $L\colon C\to D$ be a functor between locally small categories. Whenever the ambient left Kan extension functor for set-valued copresheaves is available, it sends small copresheaves to small copresheaves and sends $C(c,-)$ to a copresheaf canonically isomorphic to $D(L(c),-)$. For a small source $C$, the lifted Kan extension is left adjoint to restriction from small copresheaves on $D$. It preserves finite limits when the pointwise Kan extension is available and each comma category $(L\downarrow d)$ is filtered.

This roadmap uses [Small copresheaves and admissible restriction](../SmallPresheaves/README.md) for the full subcategory, and Mathlib's [Kan extension](https://github.com/leanprover-community/mathlib4/tree/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/CategoryTheory/Functor/KanExtension) and [filtered-colimit exactness](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/CategoryTheory/Limits/FilteredColimitCommutesFiniteLimit.lean) for the ambient construction. The first layer lifts the Kan functor to small copresheaves. The second identifies its small-source adjunction and proves the finite-limit assertion.

## Conventions

Copresheaves are covariant functors into $\mathbf{Set}_w$. The bases share hom universe $w$ and may have independently large object universes. In the small-source results, both the objects and the morphisms of $C$ are in universe $w$. The comma category at $d$ has objects $(c,L(c)\to d)$.

## Layer 1: Closure under left Kan extension

### 1.1 Comparison on corepresentables

Assume the ambient left Kan extension functor along $L$ exists. For each $c\in C$, the transformation from $C(c,-)$ to $D(L(c),L(-))$ given by $L$ on hom sets exhibits $D(L(c),-)$ as the left Kan extension of $C(c,-)$. The canonical comparison from the chosen ambient extension to $D(L(c),-)$ transposes to that transformation under the original Kan unit.

*Needs:* Mathlib's covariant Yoneda lemma and left Kan extension universal property.

### 1.2 Lift the ambient Kan functor

Using the ambient Kan/restriction adjunction, apply the left Kan functor to a small presentation and use §1.1 on each generator. The result is small. Lift the ambient functor to a functor $\mathcal P(C)\to\mathcal P(D)$ whose composite with the target inclusion agrees with the ambient functor on objects and natural transformations.

*Needs:* Mathlib's Kan/restriction adjunction and full-subcategory lifts; SmallPresheaves §§1.1, 2.1; §1.1.

## Layer 2: The small-source adjunction and finite limits

### 2.1 Adjunction with restriction on a small source

For small $C$, each comma category $(L\downarrow d)$ is $w$-small, so small colimits in $\mathbf{Set}_w$ supply pointwise left Kan extensions for all copresheaves on $C$. Using the ambient Kan extension functor, the lifted functor has source $[C,\mathbf{Set}_w]$. Construct the adjunction to precomposition $\mathcal P(D)\to[C,\mathbf{Set}_w]$ using the ambient Kan hom equivalence. This retains its naturality in both variables. When the ambient Kan functor is fully faithful, the lifted one is fully faithful.

*Needs:* Mathlib's small colimits in types, Kan hom equivalence, and full-subcategory lifts; SmallPresheaves §§1.1, 2.2; §1.2.

### 2.2 Pointwise Kan extension and left exactness

Assume that a pointwise left Kan extension is available for each $C\to\mathbf{Set}_w$. Evaluation of the ambient Kan functor at $d$ is naturally isomorphic, in the copresheaf argument, to precomposition with $(L\downarrow d)\to C$ followed by taking the colimit. If every $(L\downarrow d)$ is filtered, this composite preserves finite limits. Evaluation detects finite-limit preservation in the ambient functor category, and the fully faithful inclusion of $\mathcal P(D)$ reflects those limits. Hence the lifted Kan functor preserves finite limits.

*Needs:* Mathlib's pointwise left Kan extension, filtered colimits of types, evaluation, and reflection of limits by fully faithful functors; §2.1.

## Scope and ownership

The interface covers ordinary set-valued Kan extensions and their restriction to the full subcategories of small copresheaves. The roadmap supplies the small-copresheaf restriction of the adjunction and the stated sufficient condition for left exactness.

## Exact supplier contracts

### From SmallPresheaves

Use `SmallCopresheaves` and its full inclusion (§1.1), closure under small colimits (§2.1), and the presentation theorem on a small base (§2.2). The presentation data and morphisms are shared with that roadmap.

### From Mathlib

Use `Functor.lan`, `Functor.lanUnit`, `Functor.lanAdjunction`, `Functor.leftKanExtensionObjIsoColimit`, and `coyonedaEquiv`. The pointwise comparison in §2.2 packages the objectwise Mathlib isomorphisms into a natural isomorphism in the functor being extended.

## References

- Ivan Di Liberti, [*Towards Higher Topology*](https://arxiv.org/abs/2009.14145), §2.2.
- Saunders Mac Lane, *Categories for the Working Mathematician*, 2nd ed., Chapter X.
