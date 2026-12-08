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
to classify equivariant simple objects. SheafTheoreticSmithTheory §7.3 supplies the underlying category of
equivariant objects. Layer 0 constructs coherent tensor actions;
Layer 1 builds equivariantization and crossed products; Layer 2 constructs
and inverts de-equivariantization; Layer 3 gives the braided G-crossed
comparison and its centralizer consequences.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources.

## Conventions

G is a finite group, multiplication is ordered gh. General action and
abelian-category constructions are over an algebraically closed field k of
arbitrary characteristic; fusion and inverse-construction results in
Layers 2–3 use characteristic zero. General finite tensor categories are
not assumed semisimple. A coherent action consists of exact k-linear strong
monoidal autoequivalences T_g, monoidal isomorphisms
`η_{g,h}`: T_g T_h → `T_{gh}`, and a unit comparison T_e → Id. The tensorator
of T_g points `T_g(X) ⊗ T_g(Y) → T_g(X ⊗ Y)`.
Source: [EGNO] Definitions 2.7.1–2.7.2 and 4.15.1. Composition of natural
transformations is written right-to-left.

An equivariant object has u_g: T_g(X) → X with
u_g T_g(u_h) = `u_{gh}` `η_{g,h,X}` and the specified unit condition.
All comparisons retain this coherence data, not just a homomorphism into
isomorphism classes of autoequivalences. Central structures on A are
written γ_X: X ⊗ A → A ⊗ X; converting a right A-action ρ_X to a left
action uses ρ_X γ_X⁻¹. Compare explicitly with the orientation of the
existing Drinfeld-centre API: for central A its native
`HalfBraiding.β X` points `A⊗X≅X⊗A`, so `γ_X=(β X).inv`.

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
*Needs:* `CategoryTheory.Functor.Monoidal`, natural isomorphisms and
`CategoryTheory.NatTrans.IsMonoidal`. Source: [EGNO] Definitions
2.7.1 and 4.15.1; [DGNO] §4.2.1.

### 0.2 Actions on algebra objects and modules

Transport algebra objects, their module categories and internal Homs by a
strong monoidal action. For a G-equivariant algebra A, construct the
induced action on right A-modules, including its tensor comparison when
A is central commutative. Identify equivariant A-modules with modules over
the corresponding algebra in C^G. Supply the forgetful comparisons and
extension/restriction of scalars under equivariant algebra maps.
Construct equivariant structures on module functors between the resulting
module categories: action-intertwining natural isomorphisms must respect
the module-functor tensor comparison and the action coherence of 0.1.
Supply their transformations, composition and identity, and prove
compatibility with extension/restriction of scalars. These equivariant
module-functor refinements are constructed here, using the supplier’s
underlying module-functor structures.
*Needs:* 0.1 and FiniteTensorAndExactModuleCategories §§1.1–1.2, 3.1.
Source: [DGNO] §4.2.4, applied to equivariant algebra/module objects;
the internal-Hom comparison follows by the representability in that supplier.

## Layer 1: equivariant objects and crossed products

### 1.1 The equivariantization category

Consume the equivariant-object and morphism category of
SheafTheoreticSmithTheory §7.3, comparing its action coherence to 0.1.
Extend this existing category to `C^G` as a tensor category. Construct limits and colimits used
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
when C is not semisimple. *Needs:* Layer 0,
SheafTheoreticSmithTheory §7.3, FiniteTensorAndExactModuleCategories
§§0.1–0.3, 0.5. Source: [EGNO] Definition 4.15.1, Proposition 8.23.1
and Exercise 6.1.10(ii); [DGNO] Theorem 4.18(iii) and Proposition 4.26
for the fusion specialization. The general finite proof uses induction
and its adjoints with the weighted regular element, without averaging.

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
*Needs:* 1.1, CohomologyOfGroups Layer 6 scalar cochains/extension factor sets and
RepresentationTheory/InductionRestriction Layer 7.
Source: [EGNO] Remark 4.15.8 and Proposition 4.15.9.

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
*Needs:* 1.1 and TensorMoritaAndCentres §§1.1–1.2, 2.1–2.2, 3.2.
Source: [EGNO] Definition 4.15.5 and Example 7.12.25.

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
*Needs:* Layer 0, 1.1, TensorMoritaAndCentres §§0.1–0.2 and
FiniteTensorAndExactModuleCategories §0.5. Source: [EGNO] Theorem
8.23.3 and Definition 8.23.4; [DGNO] §4.2.4. This is tensor over
the algebra object A; it is distinct from balanced products of categories.

### 2.2 The recovered action and inverse equivalences

Right translations of Fun(G,k) induce the coherent action on D_G by
twisting module structures. Specify the inverse in the pullback so
T_g T_h ≅ `T_{gh}`; prove coherence and monoidality. Construct
D ≃ (D_G)^G via free modules with their regular equivariant structures,
and (C^G)_G ≃ C, compatibly with the given G-actions and central Rep(G)
embeddings. Extend these comparisons to intertwining tensor functors and
transformations, producing the inverse 2-equivalences with the marked
embedding retained. *Needs:* 2.1; [EGNO] Theorem 8.23.3, Remark 8.23.5;
[DGNO] Theorem 4.18 and Proposition 4.19.

## Layer 3: braided G-crossed structures

### 3.1 Definition and equivariantization

A braided G-crossed fusion category has a G-grading (not required faithful),
an action T_g sending C_h to `C_{ghg⁻¹}`, and natural isomorphisms
`c_{X,Y}`: X ⊗ Y → T_g(Y) ⊗ X for X in C_g. Use the equivariance and
two crossed hexagon diagrams of [EGNO] Definition 8.24.1, with the
correct tensorator indices of the authors' errata. Construct their
coherence, extension over finite sums of homogeneous objects, transport
and morphism API. The neutral component is braided and the restricted
G-action on it is braided.

Construct the ordinary braiding on C^G by applying `c_{X,Y}` then
u_g^Y ⊗ id_X on each homogeneous summand X in C_g. Prove naturality,
equivariance and both ordinary hexagons. This gives a braided fusion
category with the canonical Tannakian subcategory Rep(G).
*Needs:* Layers 0–1, Mathlib `CategoryTheory.HasFiniteBiproducts`
for extension over finite homogeneous sums and
`CategoryTheory.BraidedCategory` for the braided structure. The
G-graded category and crossed-braiding carrier are constructed here;
no pre-existing generic graded finite-sum interface is presumed.
Source: [EGNO] Definition 8.24.1 and Theorem 8.24.3;
[DGNO] Theorem 4.44 and §4.4.4.

### 3.2 De-equivariantization of a braided category

For a fully faithful braided embedding Rep(G) → D with D braided fusion,
construct the central lift, grading and crossed braiding on D_G and prove
the inverse equivalences of 2.2 are braided in the crossed sense. When
the embedding lands in D′, prove that `c_{M,N}` descends directly to an
ordinary braiding on M ⊗_A N and the recovered action is braided.
For the general embedding, the neutral component is the
de-equivariantization of the centralizer of Rep(G) in D. Prove the
G-grading is faithful if D is nondegenerate, and
D is nondegenerate iff the grading is faithful and (D_G)_e is
nondegenerate. The faithful-grading hypothesis is essential.
*Needs:* 2.1–2.2, 3.1 and centralizer/nondegeneracy results of
BraidedFusionAndModularData §§0.1–0.2, 1.2 over algebraically closed
characteristic-zero k; [EGNO] Proposition 8.23.8, Theorem 8.24.3;
[DGNO] Theorem 4.44 and Proposition 4.56(i)–(ii).

## Worked examples

- For the stabilizer extension acting on `Hom(Y,X)`, where Y is
  equivariant and X is the chosen simple, the action is
  `f ↦ v T_g(f) u_g⁻¹`. Replacing v by λv multiplies f by λ.
  On `Hom(X,Y)` the action `f ↦ u_g T_g(f) v⁻¹` instead
  multiplies by λ⁻¹. This fixes the central scalar character in 1.2.

- For the trivial Vec action, `u_g u_h=u_gh`; with tensorator the identity,
  the equation for equivariant tensor products is the ordinary tensor
  representation equation. This detects reversed multiplication of η.
- On Fun(G,k) write `r_g(f)(x)=f(xg)`. Then `r_g r_h=r_gh`.
  Pullback module actions along `r_g⁻¹` compose as `T_g T_h=T_gh`;
  using `r_g` instead produces the opposite action.
- In a pointed braided category, `γ_X` on degrees x,a is a nonzero
  scalar times the flip. The left action `ρ γ_X⁻¹` uses its inverse
  scalar. This example distinguishes the scalar from its inverse.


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
Homs from §§1.1–1.2, 3.1 support Layers 0–2. Its §0.5 supplies
general finite FP dimension. Equivariant module functors are owned here. Its finite
hypotheses must accompany C^G, and its module comparisons retain handedness.

### From TensorMoritaAndCentres

Use mixed bimodule products and balanced tensor over A, exact dual
categories and Morita centre transport in 1.3 and Layer 2. The regular
module dual is C^rev under ordinary endofunctor composition; convert that
orientation rather than silently identifying it with C.

### From SheafTheoreticSmithTheory

Section 7.3 supplies the underlying equivariant-object category and
morphisms. Layers 0–1 here add coherent tensor actions, monoidal and
rigid structures, induction and the finite/fusion hypotheses.

### From CohomologyOfGroups and InductionRestriction

Use scalar group cochains, coboundaries, extension equivalence and
projective/twisted-group-algebra representations for 1.2. Translate the
multiplicative coefficient k× to the existing additive cohomology API.

### From BraidedFusionAndModularData and PivotalSpherical

Use braidings, Müger centralizers and nondegeneracy in Layer 3;
no categorical global dimension is substituted for FP dimension.

### From ConcreteFusionCategories

Sections 2.1–2.2 supply the pointed/pre-metric classification for the
quotient example.

### From Mathlib and Tau Ceti

Reuse `CategoryTheory.Functor.Monoidal`,
`CategoryTheory.NatTrans.IsMonoidal`, functors, natural isomorphisms, limits, finite
biproducts and existing centre/graded-category carriers. Action coherence
is an extension of those structures, not a new dialect of tensor functors.
Use existing Representation and group algebra APIs for Rep_k(G).

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015: §§2.7, 4.15, 7.12, 8.23–8.24.
  Errata: https://math.mit.edu/~etingof/EGNOcorr.pdf; the correction to
  Definition 8.24.1 is applied to the crossed tensorator indices.
- [DGNO] V. Drinfeld, S. Gelaki, D. Nikshych, V. Ostrik, *On braided fusion
  categories I*, Selecta Math. 16 (2010), 1–119, arXiv:0906.0620,
  §§4.2–4.4 (equivariantization, de-equivariantization and crossed structures).
