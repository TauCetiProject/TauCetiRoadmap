# Infinity-category theory

A connected family of roadmaps for the theory of ∞-categories, modeled as quasicategories (Mathlib's
`SSet.Quasicategory`). Its scope is that of Lurie's *Kerodon*, chapters 3 to 9, with what they use from chapters 1 and
2, in Kerodon's terminology: Kan complexes and the homotopy theory of ∞-categories, fibrations and their
classification, adjunctions and localizations, limits and Kan extensions, the Yoneda embedding, and accessible and
presentable ∞-categories. Each subdirectory is a self-contained roadmap: a definitive `README.md` plus a
`Suggested.lean` of target signatures. This page is the index and the map of how they fit together. It owns no
mathematics of its own.

Within each member, every statement to prove, define or construct carries a label `X.Y.Z` — its layer, its section
within the layer, then its position within that section — and a single labeled statement, cited as
`Part CartesianFibrations §2.2.3`, is one target. Each member orders its layers by what its main theorems need.
Statements are located by their number in the Kerodon PDF of 25 June 2026 together with their stable tag, as in
(Kerodon, Prop. 4.3.6.1, tag 018F).

## The roadmaps

They are listed in dependency order: each consumes only roadmaps above it, Mathlib, Tau Ceti, the
[ModelCategoryTheory](../ModelCategoryTheory/README.md) family, the
[EnrichedCategories](../EnrichedCategories/README.md) roadmap, and the statements of the AlgebraicTopology roadmap, of
GeneralizedCohomology §2.1 and of the CharacteristicClasses roadmap named in each member's supplier contracts.

1. [**InfinityCategoryFoundations**](InfinityCategoryFoundations/README.md) (Kerodon, chapters 3 and 4 except Prop.
4.9.8.10 and Variant 4.9.8.11, with the material of chapters 1 and 2 they use): the homotopy coherent nerve; Kan
complexes, homotopy pullback and pushout squares, truncations and Postnikov towers; ordinary categories, bicategories
and the Duskin nerve; inner, left and right fibrations; joins and slices; the comparison with topological spaces;
isomorphisms and isofibrations; the Joyal model structure; equivalences; minimal ∞-categories, categorical pullback
and pushout squares and relative exponentiation; the covariant and contravariant model structures; morphism spaces,
oriented fiber products and the comparison with homotopy coherent nerves; truncated objects and local truncations;
full, faithful and essentially surjective functors, the recognition of equivalences and the Quillen equivalence with
simplicial categories; homotopy `n`-categories and the canonical factorization; size conditions. 2.
[**CartesianFibrations**](CartesianFibrations/README.md) (Kerodon, §5.1–§5.3, §5.6.7, Ex. 5.6.1.9, Prop. 4.9.8.10,
Variant 4.9.8.11): cartesian and cocartesian edges and fibrations and exponentiation; locally cartesian fibrations,
fiberwise equivalences and equivalences over a base; covariant transport, fibrations over `Δ[1]` and the homotopy
transport representation; fibrations over ordinary categories and the weighted nerve; marked simplicial sets and the
cocartesian and cartesian model structures; exponentiability, base change and extension; discrete fibrations,
parametrized transport, path fibrations and minimal fibrations. 3. [**Straightening**](Straightening/README.md)
(Kerodon, §5.4–§5.6 except §5.6.7 and Ex. 5.6.1.9, parts of §2.3–§2.4 on Duskin nerves, strict bicategories and
homotopy coherent nerves, Constr. 8.1.0.1, §8.1.1, Prop. 8.1.2.1, Cor. 8.1.2.3, parts of §8.6.7–§8.6.8;
Cisinski–Nguyen):
∞-bicategories and homotopy coherent nerves of categories enriched in ∞-categories; the ∞-category `QC`; ∞-categories
of elements, transport witnesses and the universality theorem classifying cocartesian fibrations, with its
consequences; the universal cocartesian fibration of Cisinski and Nguyen, univalence and directed univalence; twisted
arrows, the opposition functor and the classification of cartesian fibrations. 4. **AdjunctionsAndLocalizations**
(planned; Kerodon, chapter 6): adjunctions in 2-categories; adjoint functors between ∞-categories, reflective
subcategories and local objects; localizations, reflective, fiberwise and universal localizations. 5.
**LimitsAndKanExtensions** (planned; Kerodon, chapter 7): limits and colimits and their relative forms; cofinality and
Quillen's Theorem A; Kan extensions; limits and colimits of spaces and of ∞-categories; homotopy limits and colimits;
products, pullbacks, equalizers and sequential limits; universality of colimits and descent; the functorial form of
straightening. 6. **YonedaEmbedding** (planned; Kerodon, chapter 8): twisted arrow constructions beyond those of
Straightening, and cospans; couplings and their representability; Yoneda's lemma, profunctors and Hom-functors;
cocompletion; retracts and idempotents; conjugate and dual fibrations; fiberwise cocompletions. 7.
**AccessibleAndPresentable** (planned; Kerodon, chapter 9): filtered ∞-categories; finitary functors and compact
objects; Ind-completions; compact generation and accessibility; presentable ∞-categories, the adjoint functor theorem
and Bousfield localization; factorization systems.

Every roadmap uses all the roadmaps before it.

## Scope and boundaries

- **Sources.** Statements are located in Kerodon. Where Higher Topos Theory states a more general result, it is cited
  as well and the more general statement is the target.
- **Model structures.** The general theory of model categories, the theorem producing a model structure from a
  cylinder and a class of anodyne extensions, and the Kan–Quillen model structure belong to the ModelCategoryTheory
  family. The Joyal, covariant, contravariant, cocartesian and cartesian model structures are built here as instances
  (Parts InfinityCategoryFoundations and CartesianFibrations), by the cylinder constructions of Cisinski and Nguyen.
- **GeneralizedCohomology.** GeneralizedCohomology §2.11 plans the quasicategorical foundations of its stable
  enhancements and cites Parts InfinityCategoryFoundations, CartesianFibrations and Straightening for the statements
  they share; marked straightening as a Quillen equivalence and the equivalence with `Fun(S, Cat∞)` natural in the
  base are targets of that item, and each Part's "Scope and ownership" says how its statements relate to it.
- **No ∞-operads.** Every result here can be stated and proved without the theory of ∞-operads.
- **No applications.** Topological and geometric uses of the theory belong to the roadmaps that need them.