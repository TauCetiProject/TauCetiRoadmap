# Infinity-category theory

A connected family of roadmaps for the theory of ∞-categories, modeled as quasicategories (Mathlib's
`SSet.Quasicategory`). Its scope is that of Lurie's *Kerodon*, chapters 3 to 9, in Kerodon's terminology: Kan
complexes and the homotopy theory of ∞-categories, fibrations and their classification, adjunctions and
localizations, limits and Kan extensions, the Yoneda embedding, and accessible and presentable ∞-categories.
Each subdirectory is a self-contained roadmap: a definitive `README.md` plus a `Suggested.lean` of target
signatures. This page is the index and the map of how they fit together. It owns no mathematics of its own.

Within each member, every statement to prove, define or construct carries a label `X.Y.Z` — its layer, its
section within the layer, then its position within that section — and a single labeled statement, cited as
`Part CartesianFibrations §2.2.3`, is one target. Each member orders its layers by what its main theorems need.
Statements are located by their number in the Kerodon PDF of 25 June 2026 together with their stable tag, as in
(Kerodon, Prop. 4.3.6.1, tag 018F).

## The roadmaps

They are listed in merge order: each consumes only roadmaps above it, Mathlib, Tau Ceti, the
[ModelCategoryTheory](../ModelCategoryTheory/README.md) family and the
[EnrichedCategories](../EnrichedCategories/README.md) roadmap.

1. [**InfinityCategoryFoundations**](InfinityCategoryFoundations/README.md) (Kerodon, chapters 3 and 4): Kan
   complexes, homotopy pullback and pushout squares, truncations and the comparison with topological spaces;
   inner, left and right fibrations; joins and slices; isomorphisms and isofibrations; the Joyal model
   structure; equivalences, categorical pullback and pushout squares and relative exponentiation; the covariant
   and contravariant model structures; morphism spaces, oriented fiber products and the comparison with
   homotopy coherent nerves; truncated objects and higher homotopy categories; full, faithful and essentially
   surjective functors and the Quillen equivalence with simplicial categories; size conditions.
2. [**CartesianFibrations**](CartesianFibrations/README.md) (Kerodon, §5.1–§5.3): cartesian and cocartesian
   edges and fibrations and exponentiation; locally cartesian fibrations, fiberwise equivalences and equivalences
   over a base; covariant transport and fibrations over `Δ[1]`; fibrations over ordinary categories and the
   weighted nerve; marked simplicial sets and the cocartesian and cartesian model structures; exponentiability,
   base change and extension; discrete fibrations, the homotopy transport representation, path fibrations and
   minimal fibrations.
3. [**Straightening**](Straightening/README.md) (Kerodon, §5.4–§5.6, §8.1, §8.6.7–§8.6.8; Cisinski–Nguyen):
   ∞-bicategories and homotopy coherent nerves of categories enriched in ∞-categories; the ∞-categories `𝒮` and
   `QC`; ∞-categories of elements, transport witnesses and the universality theorem classifying cocartesian
   fibrations, with its consequences; the universal cocartesian fibration of Cisinski and
   Nguyen, univalence and directed univalence; twisted arrows, the opposition functor and the classification of
   cartesian fibrations.
4. **AdjunctionsAndLocalizations** (Kerodon, chapter 6): adjunctions in 2-categories; adjoint functors between
   ∞-categories, reflective subcategories and local objects; localizations, reflective, fiberwise and universal
   localizations.
5. **LimitsAndKanExtensions** (Kerodon, chapter 7): limits and colimits and their relative forms; cofinality and
   Quillen's Theorem A; Kan extensions; limits and colimits of spaces and of ∞-categories; homotopy limits and
   colimits; products, pullbacks, equalizers and sequential limits; universality of colimits and descent; the
   functorial form of straightening.
6. **YonedaEmbedding** (Kerodon, chapter 8): twisted arrows and cospans; couplings and their representability;
   Yoneda's lemma, profunctors and Hom-functors; cocompletion; retracts and idempotents; conjugate and dual
   fibrations; fiberwise cocompletions.
7. **AccessibleAndPresentable** (Kerodon, chapter 9): filtered ∞-categories; finitary functors and compact objects;
   Ind-completions; compact generation and accessibility; presentable ∞-categories, the adjoint functor theorem and
   Bousfield localization; factorization systems.

Every roadmap uses all the roadmaps before it.

## Scope and boundaries

- **Kerodon is the reference.** Higher Topos Theory is cited where its statement is more general than
  Kerodon's, and then the more general statement is the target.
- **Model structures.** The general theory of model categories, the theorem producing a model structure from a
  cylinder and a class of anodyne extensions, and the Kan–Quillen model structure belong to the
  ModelCategoryTheory family. The Joyal, covariant, contravariant, cocartesian and cartesian model structures
  are built here as instances (Parts InfinityCategoryFoundations and CartesianFibrations), following Cisinski
  and Nguyen.
- **GeneralizedCohomology.** Its item §2.11 plans the quasicategorical foundations of its stable enhancements and
  cites Parts InfinityCategoryFoundations, CartesianFibrations and Straightening for the statements they share;
  marked straightening as a Quillen equivalence and the equivalence with `Fun(S, Cat∞)` natural in the base are
  targets of that item, and each Part's "Scope and ownership" says how its statements relate to it.
- **No ∞-operads.** Every result here can be stated and proved without the theory of ∞-operads.
- **No applications.** Topological and geometric uses of the theory belong to the roadmaps that need them.
