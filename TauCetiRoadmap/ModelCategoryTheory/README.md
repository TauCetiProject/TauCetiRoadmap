# Model category theory

A connected family of roadmaps for the model-categorical foundations of homotopy theory, downstream of
Mathlib's model categories (`HomotopicalAlgebra.ModelCategory`), its localization and derivability-structure
machinery, its small object argument and its accessible categories. Each
subdirectory is a self-contained roadmap: a definitive `README.md` plus a `Suggested.lean` of target
signatures. This page is the index. It owns no mathematics of its own.

Within each member, every statement to prove, define or construct carries a label `X.Y.Z` — its section,
then its position within that section — and a single labeled statement, cited as `Part KanQuillen §2.2.2`,
is one target.

## The roadmaps

They are listed in merge order: each consumes only roadmaps above it, Mathlib, Tau Ceti and the roadmaps named
in its own supplier contracts.

1. [**AccessibleLimits**](AccessibleLimits/README.md): equifiers, inserters and pseudopullbacks of accessible
   categories are accessible, with explicit ranks and presentable objects detected on underlying objects;
   isofibrations and the comparison of strict pullbacks with pseudopullbacks; diagram categories; categories
   of algebras and coalgebras for endofunctors, pointed endofunctors and monads; preimages of accessibly
   embedded subcategories; completeness and the adjoint functor theorems for locally presentable categories.
2. [**WeakFactorizationSystems**](WeakFactorizationSystems/README.md): the calculus of lifting classes; the
   small object argument for a small set in a locally presentable category and the accessibility of its
   factorization functor; accessible weak factorization systems, cloven maps, and the theorem that
   accessible weak factorization systems lift along left and right adjoints; algebraic weak factorization
   systems and Garner's small object argument.
3. [**ModelCategories**](ModelCategories/README.md): model structures as derivability structures; Quillen
   functors, adjunctions and equivalences with their derived functors; homotopy colimit and limit cocones,
   homotopy cocartesian squares and properness; cofibrantly generated, combinatorial and accessible model
   categories; Smith's recognition theorem; left- and right-induced model structures and the acyclicity
   theorem; projective and injective model structures on diagram categories and homotopy Kan extensions.
4. [**ReedyCategories**](ReedyCategories/README.md): Reedy categories whose objects may have automorphisms;
   weighted colimits and the Leibniz calculus; latching and matching objects and the cell presentation of a
   diagram; the strict Reedy model structure; the projective and injective Reedy weak factorization systems
   and model structures on diagrams in an accessible model category; Reedy Quillen bifunctors.
5. [**CylinderModelStructures**](CylinderModelStructures/README.md): exact cylinders and classes of left and
   right anodyne extensions on a locally presentable category with a cofibrantly generated weak factorization
   system; the model structure they determine; its slices; final and initial maps; proper and smooth maps.
6. [**KanQuillen**](KanQuillen/README.md): the Kan–Quillen model structure on simplicial sets as an instance
   of Part CylinderModelStructures; Kan's `Ex^∞`, right properness and the identification of the fibrations
   with the Kan fibrations; homotopy groups, the long exact sequence and Whitehead's theorem; connectivity,
   diagonals of bisimplicial sets and hypercovers; Postnikov towers and Eilenberg–MacLane complexes; the
   comparison of its weak equivalences with the realization weak equivalences (Layer 6).
7. [**MonoidalModelCategories**](MonoidalModelCategories/README.md): Quillen bifunctors; monoidal model
   categories with the unit axiom and their homotopy categories; model categories enriched over a monoidal
   model category; the monoid axiom and model structures on monoids, modules and commutative monoids;
   simplicial model categories, the realization of simplicial objects and homotopy colimits by Reedy
   cofibrant weights.
8. [**EnrichedHomotopyTheory**](EnrichedHomotopyTheory/README.md): Dwyer–Kan equivalences of categories
   enriched in a monoidal model category; the Dwyer–Kan model structure on small enriched categories, its
   fibrant objects and fibrations; projective and injective model structures on enriched diagram categories
   and their invariance.

## Scope and boundaries

- **Homotopy invariants are stated on a category with weak equivalences.** Homotopy categories are
  localizations in Mathlib's sense, derived functors are Mathlib's, and a model structure is a hypothesis
  that supplies a derivability structure. Part ModelCategories Layer 1 sets this up and every later Part
  follows it.
- **Topological realization only in a final comparison.** Part KanQuillen builds the Kan–Quillen model
  structure for `SSet.IsWeakHomotopyEquivalence` without geometric realization; its standalone last layer
  (Part KanQuillen §6.1.1) proves that these are exactly the maps whose geometric realization is a weak
  homotopy equivalence, so that its model structure is GeneralizedCohomology §G2.1's
  `kanQuillen_modelCategory`. No other target of the family uses that comparison. All other comparisons
  with topological spaces belong to GeneralizedCohomology and AlgebraicTopology.
- **No model structures on chain complexes.** Model structures on chain complexes, differential graded
  modules and differential graded algebras are outside this family; neither DerivedModuleAlgebra nor
  DGAInfinity constructs them. A roadmap constructing them applies the existence theorems of Parts
  ModelCategories and MonoidalModelCategories.
