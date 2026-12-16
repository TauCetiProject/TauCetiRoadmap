# Roadmap: Gr-categories, their invariants and crossed modules

**Summary.** A Gr-category is a monoidal groupoid in which every object is
tensor-invertible. Its equivalence class is determined by a group G of
object classes, an abelian group A of automorphisms of the unit, the action
of G on A, and a cohomology class in H³(G,A). This roadmap constructs the
invariants, the skeletal model attached to a cocycle, and the classification,
including monoidal functors and their natural isomorphisms. It also equips
the quotient groupoid of a crossed module with its monoidal structure and
compares its invariants with this classification.

Mathlib supplies monoidal categories, groupoids and group cohomology.
DiagrammaticCoherence supplies general monoidal strictification;
The pinned Tau Ceti library already supplies `TauCeti.CrossedModule`, its
underlying quotient groupoid, kernel/cokernel comparisons and induced functors. These are ordinary categorical groups, distinct from
the categorical 2-group of bimodule categories, equivalences and natural
isomorphisms in FusionExtensionsAndBrauerPicard. Layer 0 develops the
intrinsic invariants, Layer 1 the cocycle models and classification, and
Layer 2 the crossed-module comparison.

## Conventions

Use Mathlib's `Category`, `Groupoid`, `MonoidalCategory`, `Functor.Monoidal`
and `NatTrans.IsMonoidal`. There is no coefficient field, finiteness or
linearity assumption. Object and Hom universes are independent. A
tensor-invertibility witness consists of Y and isomorphisms X⊗Y≅𝟙 and
Y⊗X≅𝟙; it is not an equality of objects. A Gr-category is this property on
a monoidal groupoid, not a replacement category structure.

Write G multiplicatively, A additively, and use a left G-action on A by
automorphisms. Associators point (X⊗Y)⊗Z→X⊗(Y⊗Z). Cocycle models use
normalized inhomogeneous cochains. Morphisms of models have tensorators
F(X)⊗F(Y)→F(X⊗Y). `rev` reverses tensor order; it does not reverse arrows.
Strictness means structural maps are the transports of object equalities,
not a demand for Lean definitional equality. A strict monoidal groupoid
need not have inverses as equalities of objects.

## Layer 0: categorical groups and intrinsic invariants

### 0.1 Invertibility and equivalences

Develop tensor-invertibility, uniqueness of inverses up to isomorphism,
closure under tensor and isomorphism, and preservation/reflection by strong
monoidal equivalences. Construct tensoring equivalences on each side.
For a Gr-category give inverse-object choices compatible with evaluation
and coevaluation, satisfying both triangles, and show independence of the
choices up to the resulting comparison. Restrict a monoidal category to
its tensor-invertible objects and isomorphisms, and construct its Gr-category
structure. Source: EGNO Definition 2.11.1, Proposition 2.11.3 and
Definition 2.11.4.

*Needs:* Mathlib monoidal categories, groupoids, full subcategories and
`ExactPairing`.

**Checks.** In a discrete monoidal category from a monoid, invertible
objects are its units, not every element. In finite-dimensional vector
spaces, the invertible objects have dimension one; the zero object fails.

### 0.2 Components, unit automorphisms and their action

Construct G as isomorphism classes of objects with tensor multiplication,
unit and inverse. Construct A=Aut(𝟙) with composition as its abelian group
law, proving commutativity by the unit/interchange argument. Define the
action of a class X on A as L_X⁻¹R_X, where
L_X(a)=λ_X.inv ≫ (a⊗id_X) ≫ λ_X.hom and
R_X(a)=ρ_X.inv ≫ (id_X⊗a) ≫ ρ_X.hom. Prove that L_X is an isomorphism
using an inverse of X, and prove independence of representatives and
inverse choices. The two scalar comparisons must not be identified.
Establish the action law and naturality under strong monoidal equivalences.

*Needs:* §0.1; Mathlib quotient types, `Aut` and group actions.

**Checks.** A one-object Gr-category has abelian automorphism group; an
arbitrary nonabelian one-object groupoid cannot receive this monoidal
structure. The discrete category of a group G has A=0 and components G.

## Layer 1: skeletal models and the classification

### 1.1 Normalized cocycles and model categories

For a group G, an abelian G-module A and normalized α:G³→A, require
g·α(h,k,l)−α(gh,k,l)+α(g,hk,l)−α(g,h,kl)+α(g,h,k)=0.
Construct the model with objects G, Hom(g,h) empty if g≠h, and
Aut(g)=A. Composition is addition, and tensor of automorphisms is
(g,a)⊗(h,b)=(gh,a+g·b). The unit is 1, unitors are zero and the
associator at (g,h,k) is α(g,h,k), transported along group associativity.
Prove bifunctoriality, naturality and that pentagon/triangle are exactly
the displayed cocycle/normalization conditions. Develop the model's
isomorphisms, inverse objects, component group and unit automorphisms.
Compare the cochain equation and coboundaries with native
`groupCohomology` using coefficients `Rep ℤ G` from the given action.

*Needs:* §0.2; Mathlib `groupCohomology`, `Rep`, abelian groups and group
actions. The normalized-cochain comparison is constructed here.

**Checks.** α=0 gives the split model. For G=A=ℤ/2 with trivial action,
using additive labels 0,1 and their product in 𝔽₂, α(g,h,k)=ghk is
normalized and satisfies the cocycle equation; its value at
(1,1,1) distinguishes it from the split cohomology class. Forgetting the
G-action in the tensor formula changes the interchange law for a nontrivial
action.

### 1.2 Functors, changes of cocycle and natural isomorphisms

Between models (G,A,α) and (G′,A′,α′), construct strong monoidal functors
from f:G→G′, an f-equivariant homomorphism φ:A→A′ and normalized
b:G²→A′ with δb=φα−f*α′, where
δb(g,h,k)=f(g)·b(h,k)−b(gh,k)+b(g,hk)−b(g,h).
Give the functor's maps and tensorator b and prove the equation from its
monoidal coherence diagram in the fixed orientation. Classify monoidal
natural isomorphisms by normalized one-cochains, deriving their coboundary
sign from the tensorator square. Show every strong monoidal functor is
monoidally isomorphic to a unit-normalized one, so normalization loses no
equivalence classes. Prove identity/composition formulas,
the equivalence criterion (f and φ are isomorphisms), and invariance of
the equivalence class under coboundary change of α.

*Needs:* §1.1; Mathlib strong monoidal functors and monoidal natural
transformations.

### 1.3 Extracting the cocycle and Sính's classification

Choose one representative per object class, a unit representative and
normalized tensor-comparison isomorphisms. Extract the associator cocycle,
prove its normalization and cocycle identity, and construct a strong
monoidal equivalence with its skeletal model. Prove that changing these
choices changes the cocycle by a coboundary. Establish the classification
by (G,A,action,[α]), modulo compatible isomorphisms of G and A transporting
the action and the cohomology class. Include the functor and transformation
classification of §1.2, not only a bijection of object classes.

Construct a strict monoidal model using general strictification and show
that its invariant is unchanged. Do not conclude that it is skeletal, or
that its objects form a group under equality. Source: EGNO Theorem 2.11.5;
Baez–Lauda, Theorem 43 and Corollary 44 for the classification, with their
skeletal and strict comparisons.

*Needs:* §§0.1–0.2, 1.1–1.2; DiagrammaticCoherence §0.4.

**Checks.** The two G=A=ℤ/2 models above are inequivalent with the fixed
invariants. A skeletal model with nonzero associator class cannot also be
strict with the same normalized skeletal presentation.

## Layer 2: crossed-module comparisons

### 2.1 The monoidal quotient groupoid

Use the implemented datum `M : TauCeti.CrossedModule H G`, with boundary
∂:H→G and action `M.act`, satisfying ∂(g·h)=g∂(h)g⁻¹ and
∂(h)·h′=hh′h⁻¹. Equip the existing `M.QuotientCategory` with tensor,
using `QuotientCategory.objEquiv`, `homEquiv`, `homMk` and `label`.
In these coordinates the objects are g∈G and arrows (h,g):g→∂(h)g.
The existing `label_comp` gives (k,∂(h)g)∘(h,g)=(kh,g); define tensor
by (h,g)⊗(k,g′)=(h(g·k),gg′). Prove interchange from Peiffer, give
strict associativity/unit transports and inverse objects, and establish the
Gr-category structure on this same underlying groupoid.

Reuse `isomorphismClassesEquiv` and `autMulEquiv` for the already proved
component/cokernel and automorphism/kernel identifications. Extend them
to the group structure on §0.2 components and identify its induced action
with the action of coker(∂) on ker(∂). Reuse `CrossedModule.Hom.functor`,
`kerMap` and `cokerMap`; equip the induced functors with tensor/unit
comparisons and prove compatibility with the intrinsic invariants.

*Needs:* §§0.1–0.2; the implemented Tau Ceti crossed-module and quotient
category APIs listed below; Mathlib semidirect products.

**Checks.** ∂=id with conjugation gives one component and zero unit
automorphisms; H=1 gives the discrete group G; G=1 requires H abelian and
gives its one-object categorical group. The identity map on S₃ with trivial
action fails Peiffer and is excluded.

### 2.2 Group objects in groupoids and the extracted class

Construct the Brown–Spencer comparison between crossed modules and
group objects in groupoids. In the reverse construction take G to be the
object group and H the kernel of the source homomorphism on the arrow
group; boundary is target restricted to H, and the action is conjugation by
identity arrows. Prove Peiffer from interchange and give both natural
inverse comparisons on objects and maps.

For the Gr-category of §2.1 extract the normalized H³(coker∂,ker∂) class
using representatives and lifts of the multiplication discrepancy; prove
choice independence through §1.3. Preserve the distinction between an
isomorphism of crossed modules and a monoidal equivalence of their
categorical groups. No classification of crossed modules up to isomorphism
by only these invariants is claimed.

*Needs:* §§1.3, 2.1; Mathlib kernels, quotient groups and groupoids.

## Scope and ownership

This roadmap owns ordinary Gr-category invariants, cocycle models and
equivalence classification, and monoidal crossed-module comparisons.
The Tau Ceti library keeps the crossed-module datum and underlying quotient
groupoid; SchemeAndStackFoundations §1.24 is its related existing roadmap. FusionExtensionsAndBrauerPicard keeps its bimodule
categorical 2-groups and O₃/O₄ extension obstructions. Braided/Picard
groupoid classification, topological realizations and Picard stacks are
outside this scope. General strictification belongs to DiagrammaticCoherence.

## Exact supplier contracts

### From Mathlib

Use `Category`, `Groupoid`, `MonoidalCategory`, `ExactPairing`, strong
monoidal functors, `NatTrans.IsMonoidal`, group quotients, kernels,
semidirect products and `groupCohomology`. These foundations do not by
themselves supply the invariant action or the skeletal classification.

### From DiagrammaticCoherence

Section 0.4 supplies the general list-model strictification and strong
monoidal equivalence. Section 1.3 here preserves the groupoid and
tensor-invertibility properties under that equivalence; it does not use
the geometric diagram layers.

### From the implemented Tau Ceti crossed-module library

At the dependency pin
[`f98bd9c3c208db35fc8f57a4d28b8c152fb83008`](https://github.com/TauCetiProject/TauCeti/tree/f98bd9c3c208db35fc8f57a4d28b8c152fb83008),
use these existing modules directly:

- [`TauCeti/Algebra/Group/CrossedModule/Basic.lean`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Group/CrossedModule/Basic.lean):
  `TauCeti.CrossedModule`, `ker_le_center`, `act_mem_ker`,
  `normal_range_boundary`, `Hom`, `Hom.kerMap` and `Hom.cokerMap`.
- [`TauCeti/Algebra/Group/CrossedModule/QuotientCategory.lean`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Group/CrossedModule/QuotientCategory.lean):
  the underlying `ActionCategory`, `objEquiv`, `homEquiv`, `homMk`,
  `label_comp`, `isomorphismClassesEquiv`, `autMulEquiv` and
  `CrossedModule.Hom.functor`, including the existing naturality results.

These are implementations, not future targets. Their group data have no
Galois, algebraic-group or finiteness hypotheses. Layer 2 adds the monoidal
structure and comparisons with the new Gr-category invariants and
classification; it does not reprove the underlying groupoid or its
kernel/cokernel identifications. SchemeAndStackFoundations §1.24 records
related crossed-module scope, but its semilinear descent layers are not
prerequisites here.

## References

- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  AMS, 2015, §2.11, especially Definition 2.11.4 and Theorem 2.11.5;
  Theorem 2.8.5 for general strictification.
- J. C. Baez and A. D. Lauda, *Higher-dimensional algebra V: 2-groups*,
  Theory and Applications of Categories 12 (2004), 423–491,
  [arXiv:math/0307200](https://arxiv.org/abs/math/0307200),
  Theorem 43 and Corollary 44.
- R. Brown and C. B. Spencer, *G-groupoids, crossed modules and the
  fundamental groupoid of a topological group*, Proceedings of the
  Koninklijke Nederlandse Akademie van Wetenschappen A 79 (1976), 296–302.
- Prior roadmap proposal [#1521](https://github.com/TauCetiProject/TauCetiRoadmap/pull/1521),
  HomotopyTheoryOfCategories Layer 12: closed without merging. This roadmap
  independently specifies its narrower categorical-group subject, cites
  that prior scope and uses current suppliers; it does not import its code.
