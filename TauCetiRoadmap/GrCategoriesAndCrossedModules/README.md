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
DiagrammaticCoherence supplies general monoidal strictification.
Tau Ceti supplies `TauCeti.CrossedModule`, its
underlying quotient groupoid, kernel/cokernel comparisons and induced functors. These are ordinary categorical groups, distinct from
the categorical 2-group of bimodule categories, equivalences and natural
isomorphisms in FusionExtensionsAndBrauerPicard. Layer 0 develops the
intrinsic invariants, Layer 1 the cocycle models and classification, and
Layer 2 the crossed-module comparison.

## Conventions

Use Mathlib's `Category`, `Groupoid`, `MonoidalCategory`, `Functor.Monoidal`
and `NatTrans.IsMonoidal`. There is no coefficient field, finiteness or
linearity assumption. Object and Hom universes are independent. For the
cohomology comparison lift G and A to a common universe w using ULift,
with w=max(u,v), G′=ULift.{v} G and A′=ULift.{u} A,
and use Rep.{w} (ULift.{w} ℤ) G′ with carrier A′. CohomologyOfGroups
§6.1 supplies the normalized complex and its natural quasi-isomorphism
to inhomogeneous cochains. Define H³(G,A) through this lifted coefficient
complex and the pointwise cochain comparison; prove naturality and
independence of further universe enlargement. For small G,A give the
native groupCohomology comparison for Rep.{0} ℤ G. Do not apply that
small-universe API to independent arbitrary universes. A
tensor-invertibility witness consists of Y and isomorphisms X⊗Y≅𝟙 and
Y⊗X≅𝟙; it is not an equality of objects. A Gr-category is this property on
a monoidal groupoid, not a replacement category structure.
`IsGrCategory` states this tensor-invertibility property on the native
monoidal groupoid, with actual inverse-object isomorphisms.

Write G multiplicatively, A additively, and use a left G-action on A by
automorphisms. Associators point (X⊗Y)⊗Z→X⊗(Y⊗Z). Cocycle models use
normalized inhomogeneous cochains. Morphisms of models have tensorators
F(X)⊗F(Y)→F(X⊗Y).
Strictness means structural maps are the transports of object equalities,
not a demand for Lean definitional equality. A strict monoidal groupoid
need not have inverses as equalities of objects.

**Comparison with source 2-categories.** For EGNO Definitions
2.12.1–2.12.2 use native `Bicategory` and `Bicategory.Strict`.
The Hom categories supply vertical composition and identities; two
whiskerings and `whisker_exchange` supply horizontal composition and
interchange. In native diagrammatic order `f ≫ h` is source `h∘f`.
For source 2-cells α:f→g and β:h→i, their horizontal composite
β∘α is `whiskerLeft f β ≫ whiskerRight α i`, equally
`whiskerRight α h ≫ whiskerLeft g β`.
The native associator `(f ≫ g) ≫ h → f ≫ (g ≫ h)` therefore has
the source direction `h∘(g∘f)→(h∘g)∘f`; its direction must be
checked after translating composition. Native left/right unitors give
`f∘id_A→f` and `id_B∘f→f`, respectively. The weak structure
starts with `CategoryStruct` on objects and 1-cells. Its additional
`Bicategory.Strict` equalities and `eqToIso` coherence maps induce
the native `StrictBicategory.category` on those 1-cells. Thus the
source five strict axioms are compared with both the Hom-category
laws and the strict coherence data, not just the category of 1-cells.
These are native convention comparisons; the monoidal strictification
and crossed-module equivalences keep their separate targets.

## Layer 0: categorical groups and intrinsic invariants

### 0.1 Invertibility and equivalences

Develop tensor-invertibility, uniqueness of inverses up to isomorphism,
closure under tensor and isomorphism, and preservation/reflection by strong
monoidal equivalences. Reuse
`MonoidalCategory.tensorRightEquivalenceOfIso` for right tensoring;
construct the left-tensoring equivalence and compare inverse choices.
Use Tau Ceti's monoidal core before restricting to the tensor-invertible
full subgroupoid.
For a Gr-category give inverse-object choices compatible with evaluation
and coevaluation, satisfying both triangles, and show independence of the
choices up to the resulting comparison. Restrict a monoidal category to
its tensor-invertible objects and isomorphisms, and construct its Gr-category
structure. EGNO Definitions 2.11.1 and 2.11.4 state these notions for
rigid categories through evaluation and coevaluation. Prove agreement
with the two-sided-inverse definition here through the exact-pairing
and triangle comparison above. Proposition 2.11.3 supplies closure under
tensor and duals, and its proof supplies the evaluation-to-two-sided-inverse
direction. The converse, constructing an exact pairing from two-sided
inverse isomorphisms, is a target here, not attributed to that proposition;
printed pages 43–44.

*Needs:* Mathlib monoidal categories, groupoids, full subcategories and
`ExactPairing`.

**Checks.** In a discrete monoidal category from a monoid, invertible
objects are its units, not every element. In finite-dimensional vector
spaces, the invertible objects have dimension one; the zero object fails.

### 0.2 Components, unit automorphisms and their action

Use Mathlib's monoid `Skeleton C`, `Skeleton.monoidHom` and
`Skeleton.mulEquiv` for object classes and their functoriality; construct
its group inverse without a braiding. Use
`TauCeti.commGroupAutTensorUnit` for A=Aut(𝟙) and
`TauCeti.scalar_comm` for the unit/interchange identity. Define the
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
In §1.1's model L_g(a)=a and R_g(a)=g·a; thus L_g⁻¹R_g gives g·a.
The reversed composite would give g⁻¹·a. For C₃ acting on ℤ² by
g(x,y)=(-y,x-y), the forward action sends (1,0) to (0,1), while the
inverse sends it to (-1,-1).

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
Read the degree-three equation and coboundaries through the normalized
complex of CohomologyOfGroups §6.1, with the common-universe coefficient
lift from the Conventions and its pointwise comparison. Include the native
`groupCohomology` comparison for `Rep.{0} ℤ G` in the small case.

*Needs:* §0.2; CohomologyOfGroups §6.1; Mathlib `groupCohomology`,
`Rep`, `ULift`, abelian groups and group actions.

**Checks.** α=0 gives the split model. For G=A=ℤ/2 with trivial action,
using additive labels 0,1 and their product in 𝔽₂, α(g,h,k)=ghk is
normalized and satisfies the cocycle equation; its value at
(1,1,1) distinguishes it from the split cohomology class. Forgetting the
G-action still preserves interchange, but changes the extracted action:
id_g⊗a=a′⊗id_g gives a′=a rather than a′=g·a. For the sign action
of C₂ on ℤ, the nontrivial element acting on a=1 must give −1, not 1.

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
For arbitrary Gr-categories, `isEquivalence_of_bijective` states that a
strong monoidal functor bijective on object classes and on endomorphisms
of the unit is an equivalence. Prove the intrinsic criterion through the
Hom torsors under Aut(𝟙), and compare it with the model criterion above.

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
Baez–Lauda, arXiv v3 Theorem 43 and Corollary 44 for the classification, with their
skeletal and strict comparisons.

*Needs:* §§0.1–0.2, 1.1–1.2; DiagrammaticCoherence §0.4;
CohomologyOfGroups §6.1.

**Checks.** The two G=A=ℤ/2 models above are inequivalent with the fixed
invariants. A Gr-category is equivalent to a simultaneously skeletal and
strict model exactly when its associator class vanishes. With additive
labels 0,1 for G=A=C₂ and α(g,h,k)=ghk, every normalized two-cochain
has δb(1,1,1)=0 whereas α(1,1,1)=1; no normalized tensorator removes
this class. General strictification alone does not contradict this test.

## Layer 2: crossed-module comparisons

### 2.1 The monoidal quotient groupoid

Use the datum `M : TauCeti.CrossedModule H G`, with boundary
∂:H→G and action `M.act`, satisfying ∂(g·h)=g∂(h)g⁻¹ and
∂(h)·h′=hh′h⁻¹. Equip the native `M.QuotientCategory` with tensor,
using `QuotientCategory.objEquiv`, `homEquiv`, `homMk` and `label`.
In these coordinates the objects are g∈G and arrows (h,g):g→∂(h)g.
The native `label_comp` gives (k,∂(h)g)∘(h,g)=(kh,g); define tensor
by (h,g)⊗(k,g′)=(h(g·k),gg′). Prove interchange from Peiffer, give
strict associativity/unit transports and inverse objects, and establish the
Gr-category structure on this same underlying groupoid.
`exists_monoidal` fixes the unit coordinate 1 and requires the associator
and both unitors to have label 1, in addition to the object/arrow tensor
formulas. Merely constraining the latter two would admit a different H³
class and would not specify this strict crossed-module construction.

For abelian H,G and trivial action, compare with the additive two-term
complex d:A→B after converting the groups by Multiplicative. Tau Ceti's
`AddMonoidHom.QuotientGroupoid` already has addition of object coordinates
and arrow labels, zero-labelled associator/unitors, a symmetric structure
and a PicardGroupoid instance. Construct the coordinate equivalence and
its monoidal comparison; reuse that abelian model and its component map.

Reuse `isomorphismClassesEquiv` and `autMulEquiv` for the
component/cokernel and automorphism/kernel identifications. Extend them
to the group structure on §0.2 components and identify its induced action
with the action of coker(∂) on ker(∂). Reuse `CrossedModule.Hom.functor`,
`kerMap` and `cokerMap`; equip the induced functors with tensor/unit
comparisons and prove compatibility with the intrinsic invariants.

*Needs:* §§0.1–0.2; the Tau Ceti crossed-module and quotient
category APIs listed below; Mathlib semidirect products.

**Checks.** ∂=id with conjugation gives one component and zero unit
automorphisms; H=1 gives the discrete group G; G=1 requires H abelian and
gives its one-object categorical group. For trivial boundary and action
on H=G=C₂, using additive coordinates 0,1, the cocycle α(g,h,k)=ghk has the same object/arrow tensor
formulas but a nonidentity associator at (1,1,1); it is excluded by the
coherence-label conditions. The identity map on S₃ with trivial
action fails Peiffer and is excluded.

### 2.2 Group objects in groupoids and the extracted class

Construct `brownSpencer`, the equivalence between `TauCeti.CrossedModuleCat`
and `Grp Cat` using Mathlib's cartesian monoidal Cat. First prove
`groupObject_isGroupoid`: every internal group in Cat has an underlying
groupoid, so no restricted full subcategory is needed. For an arrow f:x→y,
the arrow-group product id_x·f⁻¹·id_y has source y and target x; interchange
makes it the categorical inverse. Distinguish the arrow-group inverse
f⁻¹ from the categorical inverse being constructed. Use native
crossed-module Hom maps and group-object homomorphisms. Compare
the internal group maps with the object and arrow groups, and prove
source, target, identity and composition are compatible homomorphisms.
In the reverse construction take G to be the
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

*Needs:* §§1.3, 2.1; CohomologyOfGroups §6.1; Mathlib kernels,
quotient groups, groupoids, cartesian monoidal `Cat` and group objects.

## Scope and ownership

This roadmap owns ordinary Gr-category invariants, cocycle models and
equivalence classification, and monoidal crossed-module comparisons.
The Tau Ceti library keeps the crossed-module datum and underlying quotient
groupoid; SchemeAndStackFoundations §1.24 records related scope. FusionExtensionsAndBrauerPicard keeps its bimodule
categorical 2-groups and O₃/O₄ extension obstructions. Braided/Picard
groupoid classification, topological realizations and Picard stacks are
outside this scope. General strictification belongs to DiagrammaticCoherence.
The converse realization of every Gr-category by a crossed module needs
a strict categorical-group model with object and arrow groups; ordinary
monoidal strictification alone does not supply it. That converse is
outside this roadmap's Layer 2, which gives the crossed-module-to-Gr
comparison and the Brown–Spencer internal-group equivalence.

## Exact supplier contracts

### From Mathlib

Use `Category`, `Groupoid`, `MonoidalCategory`, `ExactPairing`, strong
monoidal functors, `NatTrans.IsMonoidal`, group quotients, kernels,
semidirect products and `groupCohomology`. `Skeleton C`,
`Skeleton.monoidHom` and `Skeleton.mulEquiv` supply the component
monoid and its functoriality; cartesian monoidal `Cat` supplies internal
group objects. The group inverse without braiding, invariant action and
skeletal classification are constructed here.
`Mathlib/CategoryTheory/Monoidal/Cartesian/Cat.lean` supplies cartesian
monoidal Cat; `Mathlib/CategoryTheory/Monoidal/Grp.lean` supplies
`CategoryTheory.Grp`, its morphisms and Category instance. The Brown–Spencer
signature uses these actual bundled categories.

### From CohomologyOfGroups

§6.1 supplies the normalized inhomogeneous cochain subcomplex and the
natural quasi-isomorphism of its inclusion, with compatible group and
coefficient maps. Section 1.1 applies it to degree three and supplies the
common-universe ULift comparison; it does not reconstruct normalization.

### From Tau Ceti monoidal categories

`TauCeti/CategoryTheory/Monoidal/Scalar.lean` supplies `TauCeti.scalar_comm`,
`TauCeti.commGroupAutTensorUnit` and both unitor scalar formulas.
`TauCeti/CategoryTheory/Monoidal/InvertibleObject.lean` supplies
`MonoidalCategory.tensorRightEquivalenceOfIso` and its Hom comparison.
`TauCeti/CategoryTheory/Monoidal/Core.lean` supplies the monoidal
isomorphism groupoid. `TauCeti.PicardGroupoid.pi0` supplies the symmetric
specialization; §0.2 constructs the group without symmetry.

### From DiagrammaticCoherence

Section 0.4 supplies the general list-model strictification and strong
monoidal equivalence. Section 1.3 here preserves the groupoid and
tensor-invertibility properties under that equivalence; it does not use
the geometric diagram layers.

### From the Tau Ceti crossed-module library

At the dependency pin
[`f98bd9c3c208db35fc8f57a4d28b8c152fb83008`](https://github.com/TauCetiProject/TauCeti/tree/f98bd9c3c208db35fc8f57a4d28b8c152fb83008),
use these native modules directly:

- [`TauCeti/Algebra/Group/CrossedModule/Basic.lean`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Group/CrossedModule/Basic.lean):
  `TauCeti.CrossedModule`, `ker_le_center`, `act_mem_ker`,
  `normal_range_boundary`, `Hom`, `Hom.kerMap` and `Hom.cokerMap`.
- [`TauCeti/Algebra/Group/CrossedModule/QuotientCategory.lean`](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Algebra/Group/CrossedModule/QuotientCategory.lean):
  the underlying `ActionCategory`, `objEquiv`, `homEquiv`, `homMk`,
  `label_comp`, `isomorphismClassesEquiv`, `autMulEquiv` and
  `CrossedModule.Hom.functor`, including its naturality results.
- `TauCeti/Algebra/Category/CrossedModuleCat/Basic.lean`:
  `TauCeti.CrossedModuleCat`, its Category instance, bundled Hom maps,
  `TauCeti.CrossedModuleCat.ker` to CommGrpCat and
  `TauCeti.CrossedModuleCat.coker` to GrpCat. These are the native source
  category and invariant functors for the Brown–Spencer comparison.
- `TauCeti/CategoryTheory/Groupoid/ActionCategory/TwoTermComplex/Monoidal.lean`:
  the monoidal, symmetric and Picard structures on
  `AddMonoidHom.QuotientGroupoid`, `label_tensorHom`,
  `label_associator_hom`, `label_leftUnitor_hom`, `label_rightUnitor_hom`
  and `pi0MulEquiv` in that namespace, reused by the abelian comparison.

Their group data have no
Galois, algebraic-group or finiteness hypotheses. Layer 2 adds the monoidal
structure and comparisons with the new Gr-category invariants and
classification; it does not reprove the underlying groupoid or its
kernel/cokernel identifications. SchemeAndStackFoundations §1.24 records
related crossed-module scope, but its semilinear descent layers are not
prerequisites here.

## References

- P. Etingof, S. Gelaki, D. Nikshych and V. Ostrik, *Tensor Categories*,
  AMS, 2015, §§2.11–2.12, especially Definition 2.11.4, Theorem 2.11.5
  and Definitions 2.12.1–2.12.2;
  Theorem 2.8.5 for general strictification.
- J. C. Baez and A. D. Lauda, *Higher-dimensional algebra V: 2-groups*,
  Theory and Applications of Categories 12 (2004), 423–491,
  [arXiv:math/0307200](https://arxiv.org/abs/math/0307200),
  Theorem 43 and Corollary 44 in arXiv:math/0307200v3. These locators
  use arXiv numbering; no claim about the journal's numbering is made.
- R. Brown and C. B. Spencer, *G-groupoids, crossed modules and the
  fundamental groupoid of a topological group*, Proceedings of the
  Koninklijke Nederlandse Akademie van Wetenschappen A 79 (1976), 296–302.
