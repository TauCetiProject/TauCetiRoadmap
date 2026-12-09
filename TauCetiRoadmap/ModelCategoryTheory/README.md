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
