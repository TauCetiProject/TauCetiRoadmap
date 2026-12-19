# Roadmap: Small copresheaves on accessible categories

**Summary.** On a locally small accessible category, a covariant set-valued functor is a small copresheaf if and only if it is accessible. The pointwise small limit of a diagram of such functors is again small, so the full subcategory of small copresheaves has small limits computed pointwise. Accessible functors between accessible bases induce precomposition functors on the small-copresheaf categories.

This roadmap uses [Small copresheaves and admissible restriction](../SmallPresheaves/README.md) for the underlying full subcategory and Mathlib's [presentable categories](https://github.com/leanprover-community/mathlib4/tree/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/CategoryTheory/Presentable) for accessible functors, uniformization of regular cardinals, and closure under suitable limits. The first layer builds a presentation from a small system of generators and relations. The second characterizes accessibility and proves the limit and precomposition results.

## Conventions

The base categories may have large object types. The hom sets and the values of the copresheaves lie in universe $w$. Accessibility, the regular cardinals, and small diagram shapes are taken relative to $w$. The size bound for a limit shape uses its type of arrows.

## Layer 1: Small presentations of accessible copresheaves

### 1.1 Presentation from small covers and relations

Give a $w$-small family of generators consisting of elements in the values of a copresheaf. Require all elements at any object to be images of generators along arrows. For each pair of generators, give a small family of relations, each consisting of arrows to a common object where the two images agree. Require every equality between images of the generators to factor through one of these relations. The resulting multispan diagram of corepresentables has a colimiting cocone to the original copresheaf.

*Needs:* Mathlib's multispans, covariant Yoneda, and colimiting cocones; SmallPresheaves §1.1.

### 1.2 An accessible copresheaf admits such a presentation

Uniformize the accessibility ranks of the base, the functor, and the value category to a common regular cardinal. Use a small dense family of presentable objects of the base. Elements at these objects supply the generators, and the relations use common stages in their filtered presentations. Thus every accessible copresheaf on an accessible base admits a small presentation.

*Needs:* Mathlib's uniformization of accessible functors, presentable generators, and filtered colimits in types; §1.1.

## Layer 2: Characterization, limits, and restriction

### 2.1 Smallness if and only if accessibility

On an accessible base, corepresentables are accessible. A small colimit of accessible copresheaves is accessible, by choosing one regular cardinal simultaneously for the members of the diagram and commuting colimits with colimits. Every small copresheaf is thus accessible. The reverse implication is §1.2.

*Needs:* Mathlib's small-family uniformization, accessibility of corepresentables in accessible categories, and pointwise colimits; SmallPresheaves §1.1; §1.2.

### 2.2 Pointwise small limits

Choose a common regular cardinal $\kappa$ at which the functors in the diagram are accessible and for which the arrow set of the indexing category has cardinality less than $\kappa$. The commutation of $\kappa$-filtered colimits with limits of this shape shows that the pointwise limit is accessible. The characterization gives closure of small copresheaves under all these limits. The full subcategory inherits the limits and its inclusion preserves them. The latter can be detected by evaluation at objects of the base, corepresented in the full subcategory by the corresponding corepresentables.

*Needs:* Mathlib's accessible functors and small limits, pointwise limits, and preservation of limits by represented functors; SmallPresheaves §1.1; §2.1.

### 2.3 Accessible precomposition

For accessible bases $X,Y$ and accessible $f\colon X\to Y$, the restriction of each $Y(y,-)$ along $f$ is accessible. The characterization turns it into a small copresheaf and the corepresentable test supplies the restriction functor $\mathcal P(Y)\to\mathcal P(X)$.

*Needs:* Mathlib's accessibility of corepresentables and closure of accessible functors under composition; SmallPresheaves §§3.1–3.2; §2.1.

## Scope and ownership

The interface concerns ordinary set-valued copresheaves and accessibility relative to a common hom, value, and index universe. The resulting limit and restriction theorems use the common category of small copresheaves.

## Exact supplier contracts

### From SmallPresheaves

Use `SmallCopresheafPresentation`, `IsSmallCopresheaf`, the full inclusion (§1.1), and `pAdmissible_iff_corepresentables` and the associated restriction functor (§§3.1–3.2).

### From Mathlib

Use `MultispanShape`, `MultispanIndex`, `IsAccessibleCategory`, `Functor.IsAccessible`, `IsCardinalAccessibleCategory.uniformization_of_small`, and `Functor.isCardinalAccessible_of_isLimit`. These provide the small diagram shapes and the cardinal bounds for the pointwise constructions. The interface supplied here turns those hypotheses into actual presentations and limit closure of the small-copresheaf category.

## References

- Jiří Adámek and Jiří Rosický, *Locally Presentable and Accessible Categories*, Chapter 2.
- Brian Day and Stephen Lack, [*Limits of small functors*](https://arxiv.org/abs/math/0610439), §§1–2.
- Ivan Di Liberti, [*Towards Higher Topology*](https://arxiv.org/abs/2009.14145), Corollary 2.2.7 and Proposition 2.2.14.
