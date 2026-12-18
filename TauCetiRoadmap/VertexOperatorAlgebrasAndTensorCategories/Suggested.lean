import Mathlib

/-!
# Vertex operator algebras and their tensor categories: target signatures

The roadmap is `README.md`; this file is not the roadmap. It records its headline
acceptance targets and the canonical objects their signatures require.
It is not an exhaustive checklist of the mathematics to develop.

Mathlib's `HVertexOperator` and `VertexOperator` describe formal fields.
TauCeti provides the formal vertex-algebra state carrier `FormalVertexAxioms`,
its morphisms and full weak modules, including mode-stable restriction, quotient
and pullback constructions. Reuse those existing library carriers. The headline
targets here still require canonical conformal VOA data, admissible/ordinary/
generalized module carriers and full intertwiner interfaces. The AffineLieAlgebras
roadmap's Suggested file remains a specification, rather than an extra import.
An arbitrary linear state-to-field map does not supply the required axioms.

The headline targets require the following canonical mathematical objects:

* Layers 0–1: conformal VOA construction, module categories, bottom recovery,
  contragredient closure and the local-system VA with its original-space action.
  These require the canonical formal VA with vacuum, translation and full Jacobi,
  full weak-module actions and their mode-preserving maps, integer conformal
  grading, and admissible/ordinary/generalized module carriers. The locality
  predicate on a pair of fields is not any of these carriers.
* Layers 2–3: associative Zhu and higher Zhu quotients, their top-space actions,
  and the induction/correspondence theorems. These require the conformal VOA and
  admissible-module carriers, canonical circle-product subspaces and quotient
  actions, and the graded mode-derivative quotient with its parabolic action.
  Existing Lie induction alone cannot name these VOA objects or hypotheses.
* Layer 4: the all-state C₂ Poisson quotient, the equivalence between
  grading-restricted generalized modules and finitely generated weak modules,
  and finite Zhu/Hom/fusion theory. The quotient laws need the full VA carrier;
  the finite-theory statements additionally need actual weak/generalized module
  carriers, C₂-cofiniteness and full ordinary/logarithmic intertwiner spaces.
  A raw span on an unconstrained state-to-field map would not state the Poisson
  theorem, and is not substituted for it here.
* Layer 5: Zhu trace modularity and the nonsemisimple rational-weight theorem.
  These require actual conformal modules, square-coordinate VOA actions,
  genus-one block/trace carriers, and the higher-Zhu pseudo-trace construction.
  A scalar modular-form or ODE statement does not name these trace families.
* Layers 6–7: the all-target ordinary fusion and logarithmic P(z) universal
  products. These require actual module categories, complete intertwiner spaces,
  generalized-weight completions and the compatible submodules of the algebraic
  dual of the tensor product, with their full VOA action. The ordinary tensor
  product of vector spaces is not the object in either universal property.
* Layers 8–9: multi-point convergence, analytic transport and the general HLZ
  braided coherence theorem, including the actual C₂-cofinite category.
  These require strongly graded VOA/module carriers, full logarithmic
  intertwiners, actual P(z)-products and their branch-dependent evaluations,
  expansion condition and multi-point regular-singular continuation interfaces.
  Existing abstract braided-category structures do not supply these inputs.
* Layer 10: Huang rigidity, ribbon coherence, nondegeneracy and the modular
  tensor category of ordinary modules. These require the actual ordinary-module
  category, constructed VOA fusion product, contragredient evaluation and
  coevaluation, analytic associativity, genus-one q-traces of intertwiner
  products, fusion diagonalization/nonzero fusing coefficients and the
  normalized genus-one/categorical S comparison.
  A theorem assuming an arbitrary rigid or modular category would not state
  Huang's construction for the VOA and its stated hypotheses.

No placeholder carrier, assumed tensor object, or admitted data definition is
introduced in place of these canonical objects. Their library construction is
part of the stated supplier contracts; target statements must use that construction.
-/

namespace TauCetiRoadmap.VertexOperatorAlgebrasAndTensorCategories

end TauCetiRoadmap.VertexOperatorAlgebrasAndTensorCategories
