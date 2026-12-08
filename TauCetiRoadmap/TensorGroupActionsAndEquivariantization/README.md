# Roadmap: tensor group actions, equivariantization and de-equivariantization

**Summary.** This roadmap builds coherent finite-group actions on tensor
categories, their categories of equivariant objects and crossed products, and
the inverse de-equivariantization construction. Over an algebraically closed
field of characteristic zero, a fusion category with a central embedding of
Rep(G), fully faithful after forgetting the centre, is the equivariantization
of a fusion category with a G-action. In the braided setting the correct
inverse object is a braided G-crossed category; an ordinary braiding on the
inverse is obtained when Rep(G) lies in the Müger centre.

FiniteTensorAndExactModuleCategories supplies finite abelian categories and
exact module categories. TensorMoritaAndCentres supplies balanced products,
central algebras and Morita transport. BraidedFusionAndModularData supplies
braided fusion categories and centralizers; CohomologyOfGroups and
InductionRestriction supply the projective stabilizer representations used
to classify equivariant simple objects. Layer 0 constructs coherent actions;
Layer 1 builds equivariantization and crossed products; Layer 2 constructs
and inverts de-equivariantization; Layer 3 gives the braided G-crossed
comparison and its centralizer consequences.

## Conventions

G is a finite group, multiplication is ordered gh. General action and
abelian-category constructions are over an algebraically closed field k of
arbitrary characteristic; fusion and inverse-construction results in
Layers 2–3 use characteristic zero. General finite tensor categories are
not assumed semisimple. A coherent action consists of exact k-linear strong
monoidal autoequivalences T_g, monoidal isomorphisms
η_{g,h}: T_g T_h → T_{gh}, and a unit comparison T_e → Id. The tensorator
of T_g points T_g(X) ⊗ T_g(Y) → T_g(X ⊗ Y). Composition of natural
transformations is written right-to-left.

An equivariant object has u_g: T_g(X) → X with
u_g T_g(u_h) = u_{gh} η_{g,h,X} and the specified unit condition.
All comparisons retain this coherence data, not just a homomorphism into
isomorphism classes of autoequivalences. Central structures on A are
written γ_X: X ⊗ A → A ⊗ X; converting a right A-action ρ_X to a left
action uses ρ_X γ_X⁻¹. Compare explicitly with the orientation of the
existing Drinfeld-centre API.

## Layer 0: coherent actions and transport

### 0.1 Action objects, morphisms and equivalences

Construct the action category using existing functor, natural isomorphism
and monoidal-functor structures. State and prove the associativity and unit
diagrams for η, the compatibility with each tensorator, and the action on
morphisms. An action-intertwining tensor functor F has isomorphisms
F T_g → S_g F satisfying the η and unit diagrams. Supply transformations,
composition, equivalences, restriction along group homomorphisms and
transport along tensor equivalences. A braided action requires every T_g
to preserve the specified braiding; a pivotal action requires preservation
of the specified pivotal structure, not mere preservation of dual objects.

### 0.2 Actions on algebra objects and modules

Transport algebra objects, their module categories and internal Homs by a
strong monoidal action. For a G-equivariant algebra A, construct the
induced action on right A-modules, including its tensor comparison when
A is central commutative. Identify equivariant A-modules with modules over
the corresponding algebra in C^G. Supply the forgetful comparisons and
extension/restriction of scalars under equivariant algebra maps.
*Needs:* 0.1 and algebra/module interfaces of FiniteTensorAndExactModuleCategories.

## Layer 1: equivariant objects and crossed products

### 1.1 The equivariantization category

Define equivariant morphisms and C^G. Construct limits and colimits used
for its abelian structure on the underlying category, then the tensor
product, unit, left and right duals with equivariant structures. Prove
that the forgetful functor U: C^G → C is exact, faithful and strong
monoidal. Construct induction I(X)=⊕_g T_g(X) and both adjunctions with U,
with the action on summands dictated by η. Prove finiteness for finite C,
including enough projectives. Prove semisimplicity when C is semisimple
and |G| is invertible in k by averaging a splitting.

Give the canonical tensor embedding Rep_k(G) → C^G via V ⊗ 1 and its
braided lift to Z(C^G). Prove full faithfulness when End_C(1)=k and
identify its composite with U with the ordinary vector-space forgetful
functor followed by V ↦ V ⊗ 1. For finite tensor C, prove
FPdim(C^G)=|G| FPdim(C), using the general projective-weighted FP dimension
when C is not semisimple. *Needs:* Layer 0, finite-category reconstruction
and general finite FP dimension from TensorFibreFunctorsAndReconstruction.

### 1.2 Simple objects and stabilizer cocycles

For fusion C with |G| invertible, choose a representative X of a G-orbit
of simple objects and its stabilizer G_X. Form the central extension
whose elements are pairs (g, v: T_g X ≅ X), with product induced by η.
Classify simple equivariant objects over the orbit by irreducible
representations of this extension on which k× acts by its defining
scalar character. Choosing the maps v produces a normalized scalar
2-cocycle; prove change-of-choice invariance and identify the corresponding
projective representations, with the multiplier orientation derived from
the equivariance equation. The dimension formula is
FPdim(Y)=[G:G_X] dim_k(V) FPdim(X).
Supply decomposition and induction maps, not just a numerical bijection.
*Needs:* 1.1, CohomologyOfGroups and InductionRestriction Layer 7.

### 1.3 Crossed products and the Morita comparison

Define C ⋊ G as the finite direct-sum category with objects in homogeneous
components (X,g) and tensor
(X,g) ⊗ (Y,h)=(X ⊗ T_g(Y),gh).
Construct the associator from η and the tensorators, duals and its faithful
G-grading. Prove FPdim(C ⋊ G)=|G| FPdim(C). Equip C with the actions
making it a Morita witness between C^G and C ⋊ G, state their handedness,
and prove the two dual-category comparisons, including any reversed
tensor product forced by ordinary endofunctor composition. Derive
Z(C^G) ≃ Z(C ⋊ G) by braided Morita transport.
*Needs:* 1.1 and TensorMoritaAndCentres Layers 1–3.

## Layer 2: inverse equivariantization

### 2.1 Central regular algebras and balanced tensor products

Let D be fusion and j: Rep_k(G) → Z(D) braided strong monoidal, with
U_Z j fully faithful. Set A=j(Fun(G,k)), with pointwise multiplication.
Prove A is connected, commutative in Z(D), and separable. Define D_G to
be right A-modules in D. Its tensor product is ⊗_A using the left action
ρ γ⁻¹, and its unit is A. Construct the associator, unit and duals and
prove D_G is fusion. The free module functor D → D_G is dominant strong
monoidal and FPdim(D_G)=FPdim(D)/|G|. Do not infer tensor structure from
an arbitrary inclusion Rep(G) → D without its central lift.
*Needs:* Layer 0, 1.1 and mixed algebra/balanced products of TensorMoritaAndCentres.

### 2.2 The recovered action and inverse equivalences

Right translations of Fun(G,k) induce the coherent action on D_G by
twisting module structures. Specify the inverse in the pullback so
T_g T_h ≅ T_{gh}; prove coherence and monoidality. Construct
D ≃ (D_G)^G via free modules with their regular equivariant structures,
and (C^G)_G ≃ C, compatibly with the given G-actions and central Rep(G)
embeddings. Extend these comparisons to intertwining tensor functors and
transformations, producing the inverse 2-equivalences with the marked
embedding retained. *Needs:* 2.1; [EGNO] 8.23 and [DGNO] §4.2.

## Layer 3: braided G-crossed structures

### 3.1 Definition and equivariantization

A braided G-crossed fusion category has a G-grading (not required faithful),
an action T_g sending C_h to C_{ghg⁻¹}, and natural isomorphisms
c_{X,Y}: X ⊗ Y → T_g(Y) ⊗ X for X in C_g. Use the equivariance and
two crossed hexagon diagrams of [EGNO] Definition 8.24.1, with the
correct tensorator indices of the authors' errata. Construct their
coherence, extension over finite sums of homogeneous objects, transport
and morphism API. The neutral component is braided and the restricted
G-action on it is braided.

Construct the ordinary braiding on C^G by applying c_{X,Y} then
u_g^Y ⊗ id_X on each homogeneous summand X in C_g. Prove naturality,
equivariance and both ordinary hexagons. This gives a braided fusion
category with the canonical Tannakian subcategory Rep(G).
*Needs:* Layers 0–1, graded finite-sum APIs and braided monoidal categories.

### 3.2 De-equivariantization of a braided category

For a fully faithful braided embedding Rep(G) → D with D braided fusion,
construct the central lift, grading and crossed braiding on D_G and prove
the inverse equivalences of 2.2 are braided in the crossed sense. When
the embedding lands in D′, prove that c_{M,N} descends directly to an
ordinary braiding on M ⊗_A N and the recovered action is braided.
For the general embedding, the neutral component is the
de-equivariantization of the centralizer of Rep(G) in D. Prove the
G-grading is faithful if D is nondegenerate, and
D is nondegenerate iff the grading is faithful and (D_G)_e is
nondegenerate. The faithful-grading hypothesis is essential.
*Needs:* 2.1–2.2, 3.1 and centralizer/nondegeneracy results of
BraidedFusionAndModularData; [EGNO] 8.23–8.24, [DGNO] §4.

## Worked examples

- Trivial action on Vec gives Vec^G ≃ Rep(G) and Vec ⋊ G ≃ Vec_G;
  the Morita comparison recovers their braided-equivalent centres.
- In characteristic p dividing |G|, Vec^G remains finite tensor but is not
  fusion. This detects an unjustified averaging or semisimplicity claim.
- A weak action on Vec with its monoidal coherence retained gives the
  ordinary Rep(G) case; stabilizer multipliers in a general C cannot be
  discarded merely because each T_g is isomorphic to a chosen functor.
- De-equivariantizing Rep(G) by its own standard embedding gives Vec.
- For a pre-metric group (B,q) and an isotropic subgroup H inside the
  radical of its bicharacter, the ordinary braided quotient has underlying
  group B/H and the descended quadratic form. It need not be nondegenerate.
- A noncentral Tannakian subcategory in a nondegenerate braided category
  gives a faithful crossed grading, rather than an ordinary braiding on all
  of D_G. Compare the neutral centralizer explicitly.

## Scope and ownership

This roadmap owns coherent tensor actions, equivariantization, crossed
products, inverse de-equivariantization and braided G-crossed comparisons.
It consumes projective representation theory and centralizer theory;
classification of graded extensions by O₃/O₄ belongs to
FusionExtensionsAndBrauerPicard. Full Tannakian recognition, super
categories and Deligne's theorem belong to TannakianCategories. No theorem
here identifies an arbitrary symmetric subcategory with Rep(G).

## Exact supplier contracts

### From FiniteTensorAndExactModuleCategories

Finite algebra models, exact module categories, algebra objects, internal
Homs and equivariant module functors support Layers 0–2. Its finite
hypotheses must accompany C^G, and its module comparisons retain handedness.

### From TensorMoritaAndCentres

Use mixed bimodule products and balanced tensor over A, exact dual
categories and Morita centre transport in 1.3 and Layer 2. The regular
module dual is C^rev under ordinary endofunctor composition; convert that
orientation rather than silently identifying it with C.

### From TensorFibreFunctorsAndReconstruction

Use its finite nonnegative Grothendieck-ring character and projective-weighted
FPdim(C) for nonsemisimple equivariantization in 1.1. This is an earlier
independent input; reconstruction here uses no equivariantization result.

### From CohomologyOfGroups and InductionRestriction

Use scalar group cochains, coboundaries, extension equivalence and
projective/twisted-group-algebra representations for 1.2. Translate the
multiplicative coefficient k× to the existing additive cohomology API.

### From BraidedFusionAndModularData and PivotalSpherical

Use braidings, Müger centralizers and nondegeneracy in Layer 3.
Pointed/pre-metric examples use their classification and dimension theory;
no categorical global dimension is substituted for FP dimension.

### From Mathlib and Tau Ceti

Reuse MonoidalFunctor, MonoidalNatIso, Functor, NatIso, limits, finite
biproducts and existing centre/graded-category carriers. Action coherence
is an extension of those structures, not a new dialect of tensor functors.
Use existing Representation and group algebra APIs for Rep_k(G).

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015: §§2.7, 4.15, 7.12, 8.23–8.24, with the authors' errata.
- [DGNO] V. Drinfeld, S. Gelaki, D. Nikshych, V. Ostrik, *On braided fusion
  categories I*, Selecta Math. 16 (2010), 1–119, arXiv:0906.0620,
  §§4.2–4.4 (equivariantization, de-equivariantization and crossed structures).
