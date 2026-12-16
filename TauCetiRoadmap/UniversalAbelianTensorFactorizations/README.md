# Roadmap: universal abelian tensor factorizations

**Summary.** An additive functor F from a small additive category D to
an abelian category C has a universal abelian factorization
D→A(F)→C. The realization A(F)→C is faithful and exact, but need
not be full. This roadmap constructs the free abelian hull, its
Serre-kernel quotient, the universal property on functors and natural
transformations, and their compatible multilinear and tensor structures.
No faithful finite-dimensional vector-space functor on C is assumed.

If D is monoidal, C is monoidal with tensor product exact in each
variable, and F is additive strong monoidal, A(F) is monoidal with
biexact tensor product. Compatible braidings lift, including their
inverses and hexagons. Finite-support group gradings and compatible
natural idempotents also lift. When the realized tensor unit is simple,
the tensor unit of A(F) is simple. These statements do not assert that
A(F) is fusion, semisimple, rigid or finite.

Mathlib's RightFreyd construction supplies an additive quotient and
cokernels; its Serre-class localization supplies the quotient API.
MotivesAndAlgebraicCycles builds the different, finite-vector-space
diagram realization; the general construction here also applies when
the target is a fusion category without such a fiber functor. The
resulting library supplies the abelian stage of relative tensor
reconstruction and accessible braid-tower constructions.

Layer 0 constructs the additive presentation model and free abelian
hull. Layer 1 forms the Serre factorization and its functoriality.
Layer 2 lifts multilinear exact functors and monoidal coherence.
Layer 3 treats gradings, natural idempotents, generation and simple units.

## Conventions

Use Mathlib Category, Preadditive, additive functors, finite biproducts,
Arrow, Opposite, FunctorCategory, NatTrans, NatIso, Abelian, exact
functors, ObjectProperty, localization functors and native monoidal
structures. An additive category is preadditive with finite biproducts.
Use small skeletons and explicit universe enlargement for presheaves.
The realizing abelian category can be larger than D. Equivalences and
universal comparisons are natural isomorphisms, not literal equality
of chosen functors or categories.

For the linear version fix a commutative ring R and use R-linear
categories and functors, with presheaves in ModuleCat R. The underlying
additive construction uses abelian-group-valued presheaves. Construct
the scalar action and verify the comparison rather than identifying
the additive and linear hulls without a functor.

Write R(D) for finitely presented additive presheaves on D and
L(D)=R(Dᵒᵖ)ᵒᵖ. A presentation has the form
Hom(−,D₁)→Hom(−,D₀)→P→0. In the linear version these are
linear Hom presheaves. Write Ab(D)=L(R(D)) and j:D→Ab(D).
The letter R in R(D) denotes the right construction, independently of
the scalar ring. The native RightFreyd quotient of Arrow D is a
presentation model to be compared with R(D).

For additive F:D→C with C abelian, write F⁰:Ab(D)→C for its
exact extension. Set S_F={U | F⁰(U) is zero}, use its native Serre
object property, and set A(F)=Ab(D)/S_F. Write π:D→A(F) for
the composite and I:A(F)→C for the faithful exact realization.
F itself is not required faithful; when it is faithful, π is faithful.

Strong monoidal data include structural isomorphisms and units.
Tensor exactness is exactness in each variable on the realizing abelian
categories. Braided does not mean symmetric. A G-grading means finite
direct-sum support in a discrete family of full additive subcategories,
with zero cross-degree Hom and tensor sending degrees g,h to gh.
The group G need not be finite.

## Layer 0: additive presentations and the free hull

### 0.1 The native right presentation category

Use CategoryTheory.Preadditive.RightFreyd and its quotient from Arrow D.
Construct the functor taking an arrow to the cokernel of its additive
Yoneda map. Prove that right homotopy is exactly the relation identifying
maps of presentations, and obtain an additive equivalence with R(D).
Give the object, arrow, composition and zero formulas, the fully faithful
Yoneda embedding of D, and independence from presentation choices.

Compare the native cokernel candidates with presheaf cokernels.
For an additive D→C with C abelian, construct its right-exact
extension to R(D) by cokernels of the realized presentations, including
natural transformations. Prove presentation independence and the
right-exact universal property. Obtain the left-exact dual statement.
Construct finite biproducts, weak-kernel presentations where needed,
and L(D) by opposites, with the corresponding map formulas. RightFreyd
is not declared abelian merely because it has cokernels.
In the linear version show the homotopy relation is stable under scalar
multiplication and construct the R-linear quotient and comparison.

*Needs:* Mathlib Preadditive.RightFreyd, its Homotopy and RightFreyd
modules, additive Yoneda, functor categories, Arrow, finite biproducts,
ModuleCat and native categorical quotients.

### 0.2 The free abelian hull and exact universal property

Construct Ab(D)=L(R(D)), prove it is abelian, and compare with R(L(D)).
Use the cokernels of R(D) to obtain weak kernels in R(D)ᵒᵖ;
prove the weak-kernel criterion for the finitely presented presheaf
category to be abelian, and apply it to R(R(D)ᵒᵖ).
Give the canonical fully faithful additive embedding j and the presentation
of every object needed for kernel/cokernel generation. Prove the Freyd
universal property: restriction along j is an equivalence between exact
functors Ab(D)→C and additive functors D→C for every abelian C.
Construct the extension first by cokernels on R(D), then by kernels
of copresentations on L(R(D)); prove the resulting functor is exact
and independent of both presentation choices.
Include natural transformations, identity, composition and the marked
comparison on j. Construct actual extensions and prove their independence
from finite presentations; do not merely name a universal category.

Obtain the transformation statement through the abelian arrow/functor
category, and prove compatibility with opposites. Supply the linear
version, including its universal property for R-linear functors and
transformations. Construct scalar multiplication from the natural
endomorphisms r·id on the source, extend them using the transformation
universal property, and prove the module and composition laws by
uniqueness. Compare with R-linear presheaves. The scalar action must
preserve all quotient relations.

*Needs:* §0.1; Mathlib abelian functor categories, kernels, cokernels,
images and exactness; the weak-kernel and finite-presentation arguments
constructed in this section.

**Check.** Ab(C) need not be C for abelian C. Restriction being an
equivalence would make every additive functor out of C exact; testing
Hom(C₀,−) detects a nonprojective C₀. The free hull and the particular
Serre factorization A(id_C) are different constructions.

## Layer 1: realization and functoriality

### 1.1 Serre-kernel factorization

For additive F:D→C construct F⁰ using §0.2 and prove S_F is a
Serre class. Use Mathlib's SerreClassLocalization to construct A(F),
its abelian structure and exact quotient, and the faithful exact I with
Iπ≃F. Prove faithfulness by the zero-kernel criterion for exact functors,
with the corresponding morphism and zero-object statements.

For any factorization D→B→C with B abelian and B→C faithful exact,
construct the unique faithful exact comparison A(F)→B with its marked
natural isomorphisms. Express uniqueness as the equivalence of the
appropriate marked functor groupoids, including transformations.
Prove faithfulness of π when F is faithful, transport under equivalences
of representations, and idempotence of the universal factorization.
I is not assumed full.

*Needs:* §0.2; Mathlib ObjectProperty.IsSerreClass,
Abelian.SerreClass.Localization, its abelian quotient and exact-functor
universal property.

### 1.2 Compatible functors, transformations and adjunctions

Given F_i:D_i→C_i, an additive a:D₁→D₂, an exact
b:C₁→C₂ and a specified natural isomorphism bF₁≃F₂a,
construct the exact lift A(F₁)→A(F₂). Lift compatible pairs of
natural transformations and prove uniqueness with the prescribed
realizations, identity and composition. Do not assert the lift is
faithful unless the input and realization hypotheses justify it.

For compatible adjunctions on both levels, lift the units and counits
and prove their triangles; obtain equivalence transport as a special
case. Construct families of lifts indexed by an additive category,
including naturality in both the parameter and representation variables.
This family result is used for multilinear extension.

*Needs:* §§0.2, 1.1; Mathlib natural transformations, adjunctions,
functor categories and equivalences.

## Layer 2: multilinear exact and tensor structure

### 2.1 Multilinear lifting between realizations

For F_i:D_i→C_i and F:D→C, take a multi-additive
a:D₁×⋯×Dₙ→D, a multi-exact b:C₁×⋯×Cₙ→C, and
a natural isomorphism b(F₁,…,Fₙ)≃Fa. Construct the multi-exact
lift A(F₁)×⋯×A(Fₙ)→A(F), with the prescribed isomorphism
after applying the realization. Prove uniqueness, transformations,
permutations of variables, substitutions and coherence of composites.

Follow the family-of-lifts construction, switching variables and
using generation under kernels/cokernels to prove exactness. Give the
argument for all finite arities. Do not assume that the category of
exact functors is abelian, or that an arbitrary additive tensor product
becomes biexact on its free hull without the realizing multi-exact data.

*Needs:* §§1.1–1.2; Mathlib finite products of categories and exactness
of functors in one fixed variable.

### 2.2 Monoidal, braided and linear coherence

Let D be additive monoidal, C abelian monoidal with biexact tensor,
and F additive strong monoidal. Apply §2.1 to the product and lift
the unit, associator and unitors. Prove pentagon and triangle, make
π and I strong monoidal, and prove the tensor product on A(F) is
biexact. Give transport under strong monoidal equivalences.

For a compatible braiding on D and C lift both the braiding and its
inverse using the transformation theorem. Prove naturality and both
hexagons by faithful realization. Lift symmetry only when it is part
of the input. In the R-linear version, prove the tensor and all
comparisons are R-linear. Specify which duality maps are supplied by
an input and which are not; rigidity is not automatic.

*Needs:* §§1.1–1.2, 2.1; Mathlib MonoidalCategory, strong monoidal
functors, NatTrans.IsMonoidal and BraidedCategory.

## Layer 3: gradings, idempotents and generation

### 3.1 Finite-support grading through the factorization

For D=⊕_{g∈G}D_g with zero cross-degree Hom, prove
Ab(D)≃⊕_g Ab(D_g) through its exact universal property.
Show S_F is componentwise: an object with finite homogeneous support
is killed precisely when every homogeneous summand is killed.
Construct A(F)≃⊕_g A(F|_{D_g}) with its finite-support decomposition,
degree projections and functoriality. F need not give a grading of C.

If tensor on D adds/multiplies degrees, use biexactness and generation
to prove the same tensor rule on A(F). Give comparison under group
homomorphisms and opposites. For G=ℤ retain all nonzero degrees; this
construction does not turn an infinite graded category into a finite one.

*Needs:* §§0.2, 1.1, 2.2; Mathlib discrete families, finite biproducts
and finitely supported functions.

### 3.2 Compatible natural idempotents

For natural endomorphisms e of id_D and p of id_C with e²=e,
p²=p and F(e_D)=p_{F(D)}, lift e to id_{A(F)} so that its
realization is p restricted to I. Prove idempotence, naturality,
uniqueness, splitting, image/kernel decomposition and compatibility
with the representation transformations of §1.2.

When tensor compatibility or a homogeneous degree rule is specified
for the input pair, prove the corresponding rule for the lift. Do not
require an arbitrary natural idempotent to be monoidal. Include the
zero and identity idempotents. This supplies lifting of a compatible
transparent-summand projector; proving that projector belongs to a
particular input category belongs to its reconstruction consumer.

*Needs:* §§1.1–1.2, 2.2, 3.1; Mathlib abelian images and splittings
of idempotents.

### 3.3 Generation and the simple tensor unit

Prove that the image of π generates A(F) under finite sums, kernels
and cokernels, through the free-hull universal property and the exact
quotient. Develop the principle that exact functors and transformations
are determined by their restrictions and marked realization on these
generators, retaining the hypotheses needed for existence of a lift.

If the realized tensor unit is simple and nonzero, prove the tensor unit
of A(F) is simple using the faithful exact I. Prove zero-object reflection,
reflection of monomorphisms, epimorphisms and isomorphisms, and its use
in checking triangles of actual lifted duality maps. Neither faithfulness
nor generation implies fullness, semisimplicity or a finite set of simples.

*Needs:* §§0.2, 1.1, 2.2, 3.1–3.2; Mathlib Simple, exact functors
and abelian subobjects.

## Scope and ownership

This roadmap owns the general free abelian hull and Serre-kernel
factorization, compatible exact and multilinear lifting, tensor coherence,
finite-support gradings and natural idempotents. It reuses the native
RightFreyd and Serre localization APIs, rather than replacing them.

MotivesAndAlgebraicCycles §5.2 retains its finite-dimensional diagram
coalgebra realization. A comparison when a finite-vector-space fiber
is present can use both constructions; the hypothesis is not imposed
on the general theorem here. No coalgebra or fiber-functor reconstruction
is needed to construct A(F).

Relative braid-tower consumers construct their rectangular categories,
transparent projectors and duality maps before invoking this library.
They prove rigidity and identify finite cores afterward. This roadmap
does not depend on localization necessity, compact reconstruction,
Godfard semisimplicity, or a fusion classification theorem.

## Exact supplier contracts

### From Mathlib

Preadditive.FreydCategory.Homotopy and RightFreyd give the right
homotopy quotient, its fully faithful additive embedding and cokernel
candidates. §0.1 constructs its finite-presentation comparison and
§0.2 the two-stage free hull.

Abelian.SerreClass.Localization supplies the Serre localization,
its abelian structure, calculus of fractions and fully faithful
whiskering on exact functors. §1.1 supplies the particular kernel class,
realization and universal marked factorization. Use native additive
Yoneda, ModuleCat, abelian functor categories and categorical exactness.

### Relation to MotivesAndAlgebraicCycles

§5.2 has the finite-dimensional vector-space diagram factorization.
It is a neighboring construction, not a prerequisite for §1.1. The
general theorem here keeps its realizing abelian category arbitrary.

## References

- Luca Terenzi, *On the functoriality of universal abelian factorizations*,
  arXiv:2401.13583: Section 1, Theorem 1.2, Definition 1.8 and the
  universal-factorization proposition; Sections 2–3 for functoriality;
  Section 4 for multi-exact and tensor lifting. Source labels
  `thm_A(D)`, `defn:A(beta)`, `prop:A(beta)`, `prop:lift-multiex`,
  `prop:lift-multinat`, `prop:lift-ETS` and `lem:lift-ac` identify
  the precise constructions.
- Peter Freyd, *Representations in abelian categories*, Proceedings
  of the 1965 La Jolla conference, published 1966, pp. 95–120,
  Theorem 4.1, the free abelian category construction used by Terenzi.
- Sebastian Posur, *A constructive approach to Freyd categories*,
  the reference for Mathlib's right-homotopy presentation model.
- Galindo, Rowell and Ruan, *A proof of the localization conjecture
  for braided fusion categories*, arXiv:2611.27972v2, Section 5,
  rectangular morphisms and universal abelian factorization.

Prepared aided by Muse Spark and Codex.
