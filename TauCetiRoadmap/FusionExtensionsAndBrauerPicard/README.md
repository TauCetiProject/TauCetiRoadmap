# Roadmap: fusion extensions and the Brauer–Picard categorical 2-group

**Summary.** This roadmap constructs the Brauer–Picard categorical 2-group
of a fusion category and classifies its faithful finite-group graded
extensions by invertible bimodule categories and two successive
cohomological obstructions. Over an algebraically closed field of
characteristic zero, BrPic(C) is isomorphic to the group of braided tensor
autoequivalences of Z(C). A proposed homomorphism G→BrPic(C) admits
systems of products precisely when its O₃ class vanishes; a chosen system
admits a pentagon-coherent associator precisely when its O₄ class vanishes.
The choices are H² and H³ torsors, respectively, rather than canonically
chosen cohomology classes.

TensorMoritaAndCentres supplies exact bimodule categories, balanced
products and centre transport. CohomologyOfGroups supplies cochains,
cohomology with nontrivial coefficient actions. This roadmap constructs
the classification torsor actions using the existing group-action vocabulary.
TensorGroupActionsAndEquivariantization supplies coherent actions and
G-crossed structures. ConcreteFusionCategories supplies pointed and
pre-metric coordinates for explicit Brauer–Picard computations.
Layer 0 builds the categorical 2-groups, Layer 1 the centre and metric
comparisons, Layer 2 the O₃/product theory, Layer 3 the O₄/associator
classification, and Layer 4 braided crossed extensions and concrete
applications.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources.

## Conventions

k is algebraically closed of characteristic zero, C is a fusion category,
and G is finite. A G-extension `E=⊕_{g∈G}E_g` has faithful grading and
an identified neutral tensor category E_e≃C. Equivalences preserve the
G labels and this neutral identification up to the specified comparison.
For fixed component bimodules and product systems the finer gauge
relations below retain those identifications. Unmarked tensor equivalence
has additional quotients by autoequivalences of G and C and is not the
same classification.

Bimodule products are M⊠_C N, with associator given by the balanced
universal property. A central invertible object acts on a bimodule via
its central structure. Write Z_inv=Inv(Z(C)), the abelian group of
isomorphism classes of invertible objects of the braided centre. A
homomorphism c:G→BrPic(C) induces the coefficient action on Z_inv
by conjugation on regular-bimodule autoequivalences as constructed
in 0.2. Section 1.1 identifies it with centre transport. k× has trivial
G-action. Use normalized multiplicative cochains and translate to the
existing additive cohomology API through Additive(k×) and Additive(Z_inv).

The Brauer–Picard categorical 2-group has objects invertible C-bimodule
categories, 1-morphisms bimodule equivalences and 2-morphisms natural
isomorphisms. Its connected-component group is BrPic(C); its next two
homotopy groups are Z_inv and k×. This bookkeeping does not require
formalizing arbitrary spaces or a general homotopy classification theorem.
The construction below uses the algebraic proof of [ENO] §8.

## Layer 0: invertible bimodules and categorical 2-groups

### 0.1 Invertibility and transport

Define an invertible C-D bimodule by a D-C inverse with equivalences
M⊠_D N≃C and N⊠_C M≃D as regular bimodules. Prove uniqueness of
inverse up to bimodule equivalence, the coherent unit and associativity
laws, opposite/dual realizations and composition. Keep the bimodule
structure in the equivalences; an equivalence of underlying finite
abelian categories alone is insufficient. Construct transport along
Morita witnesses and its effect on invertible bimodules.
*Needs:* TensorMoritaAndCentres Layer 0, §§1.1–1.2, 2.1–2.2.

### 0.2 BrPic and the regular bimodule's automorphisms

Construct BrPic(C) as equivalence classes of invertible C-C bimodules,
its multiplication, identity, inverse and invariance under Morita
transport. Build the categorical 2-group with equivalences and natural isomorphisms,
then its categorical 1-group truncation by identifying isomorphic
1-morphisms, as well as
its group of components. Identify bimodule autoequivalences of the
regular bimodule with invertible central objects. Identify automorphisms
of the identity bimodule equivalence with k×, using End(1)=k.
Prove these identifications natural under conjugation by invertible
bimodules; this supplies the coefficient action used in Layer 2.
*Needs:* 0.1 and TensorMoritaAndCentres §§0.2, 3.1.
Source: [ENO] §4.1 and Proposition 7.1 (proof in §7.2).

### 0.3 Picard groups of braided categories

For braided fusion B, equip a B-module with the right action induced by
the braiding and define the Picard categorical 2-group of invertible
B-modules under balanced products. Construct the comparison to BrPic(B)
with its coherent product maps. Consume the two α-induction functors
B→Fun_B(M,M) and their general bimodule-action comparisons from
TensorMoritaAndCentres §1.3, using braiding and inverse braiding, respectively. For
invertible M prove these are equivalences and define the induced braided
autoequivalence `∂_M=(α⁻_M)⁻¹ α⁺_M` for every braided B. Specify composition order and
prove the resulting Pic(B)→Aut_br(B) comparison is an isomorphism in
the nondegenerate case. Do not claim this is an isomorphism for arbitrary
braided B. *Needs:* 0.1–0.2; TensorMoritaAndCentres §1.3;
BraidedFusionAndModularData §§0.1–0.2, 1.2 over algebraically closed
characteristic-zero k. Source: [DN] §2.9, Theorem 4.3, Lemma 4.4,
Remark 4.5 and Corollary 4.6. The latter proves the isomorphism
under factorizability; [ENO] §5 alone is not its proof.

## Layer 1: centres and pointed computations

### 1.1 BrPic as braided automorphisms of the centre

Construct the homomorphism
BrPic(C)→Aut_br(Z(C))
by centre transport along a bimodule, retaining the natural monoidal
comparison of compositions. Prove it is an isomorphism: construct a
bimodule from a braided centre autoequivalence, prove invertibility,
and establish both inverse comparisons. The group statement requires
full faithfulness of the categorical transport on equivalences, not
merely the assertion that equal centres imply existence of some Morita
witness. Prove the equivalence of the associated categorical 1-group
truncations and its identification of the Z_inv coefficient action. *Needs:* Layer 0 and
TensorMoritaAndCentres §§3.1–3.3; [ENO] Theorems 1.1 and 5.2.

### 1.2 Pointed metric coordinates and Lagrangian correspondences

For finite abelian A, identify `Z(Vec_A)` with the pointed category on
`A⊕A*` and `q(a,χ)=χ(a)`, where `A*=Hom(A,k×)`. Identify its braided
autoequivalences with metric isometries and prove
`BrPic(Vec_A)≅O(A⊕A*,q)`. The quadratic form, rather than its
bicharacter alone, is required in even order. Source: [ENO] Corollary 1.2.

Construct the category Lag of finite metric groups, with morphisms
formal nonnegative-integer combinations of Lagrangian subgroups of
`(E₁⊕E₂,q₁⁻¹⊕q₂)`. Relational composition is weighted by the number
of intermediate elements; prove associativity with that multiplicity.
Prove the equivalence between the category of finite abelian groups with
`Vec_A–Vec_B` bimodule-category equivalence classes as morphisms and
the full subcategory of Lag on hyperbolic metric groups `A⊕A*`.
This assertion concerns untwisted pointed categories and hyperbolic
metric groups, not arbitrary pointed or braided categories.
Isomorphisms in Lag are exactly graphs of metric isometries.
*Needs:* 1.1, ConcreteFusionCategories §§0.1–0.2, 1.1–1.3, 2.1–2.2 and
finite abelian duality. Source: [ENO] Lemma 10.1, Proposition 10.2,
Proposition 10.3, Theorem 10.4 and Corollary 10.5 in §§10.1–10.3.

## Layer 2: product systems and the first obstruction

### 2.1 Components of a faithful grading

For a G-extension E, prove each E_g is an invertible C-bimodule and
`E_g⊠_C E_h→E_{gh}` is an equivalence, not merely a tensor functor.
Identify the component map c:G→BrPic(C) and its neutral component.
Conversely choose representatives M_g of a homomorphism c, M_e=C,
and bimodule equivalences `m_{g,h}:M_g⊠_C M_h→M_{gh}`, normalized
at e. Construct the direct-sum finite semisimple category and the
bilinear homogeneous tensor products. *Needs:* Layer 0 and balanced
products; [ENO] Theorem 6.1 and §8.3.

### 2.2 O₃ and systems of products

Compare `m_{gh,l}(m_{g,h}⊠id)` and `m_{g,hl}(id⊠m_{h,l})` with the
balanced associator. Their defect is a bimodule autoequivalence of
`M_{ghl}`; transport it to Z_inv through 0.2. Use that conjugation
coefficient action to prove the normalized 3-cocycle identity. Its
comparison with centre transport, including composition order, is
proved in 1.1; it is not needed to construct O₃ here. Define
O₃(c)∈H³(G,Z_inv), prove independence of representatives/product
choices and naturality under group restriction and Morita transport.

O₃(c)=1 iff one can choose products with natural associativity
isomorphisms, without yet imposing the pentagon. Given one such product
system, classify all product systems up to the fixed-component gauge
relation as a torsor over H²(G,Z_inv). Construct the action by twisting
`m_{g,h}` with central invertible objects, prove freeness and transitivity,
and show why no preferred origin exists before choosing a product
system. *Needs:* 2.1, 0.2 and cohomology; [ENO] 8.3–8.5.

## Layer 3: associators and the second obstruction

### 3.1 O₄ and coherence

Fix a product system M after O₃ has vanished. Choose normalized
associativity isomorphisms `α_{g,h,l}`; compute the scalar defect of the
pentagon on four homogeneous components using the two paths in the
pentagon, with the orientation of [ENO] equation (58). Prove it is a
4-cocycle in k×, and that changing α by a 3-cochain changes it by the
corresponding coboundary. Define O₄(c,M)∈H⁴(G,k×), independent of
the associator choices. Record its dependence on the H² choice M;
vanishing of O₃ alone does not ensure vanishing of O₄.

Prove O₄(c,M)=1 iff the product admits a pentagon-coherent associator.
Construct unit constraints, rigidity and the fusion G-extension from
these data and verify its neutral identification. The component-level
natural isomorphisms alone do not supply a monoidal category.
*Needs:* Layer 2 and cohomology; [ENO] 8.6.

### 3.2 Classification and change of data

For fixed c and M with both obstructions zero, classify coherent
associators up to the fixed-product gauge relation as a torsor over
H³(G,k×). Its action multiplies the homogeneous associator by a scalar
3-cocycle; a coboundary gives an explicit grading-preserving tensor
equivalence with its tensorator. Prove freeness, transitivity and the
inverse extraction of (c,M,α) from an extension.

Package the classification as a groupoid of the component/product/
associator data, with equivalences and transformations. Identify its
objects with marked G-extensions, then describe how neutral tensor
autoequivalences and group relabelings act when forgetting markings.
A displayed pair of H²/H³ torsors for fixed lower-level data is not
itself a classification of all unmarked categories.
*Needs:* 3.1; [ENO] Theorem 1.3 and 8.8–8.9.

### 3.3 Quadratic variation of O₄

For the pointed braided category of invertible central objects, construct
the Pontryagin–Whitehead map
PW:H²(G,Z_inv)→H⁴(G,k×)
from a specified coherent braided G-action, braiding and associator
using [ENO] 8.7. For an extension component map c, fix a product
system M with O₃(c)=1; its coherences supply the action on the
invertible objects of Z(C). Thus the resulting map is PW_M, not
a map determined merely by the G-action on isomorphism classes. Prove its
well-definedness and quadratic polarization formula, with the bicharacter
induced by double braiding. Relate it, with the induced action coherence
retained, to changing the product system in O₄. This map need not be a
group homomorphism. *Needs:* Layers 1–3 and braided pointed/scalar
cohomology APIs; [ENO] Propositions 8.10, 8.12 and 8.15, including
O₄(c,LM)/O₄(c,M)=PW_M(L).

## Layer 4: crossed extensions and explicit families

### 4.1 Braided G-crossed extensions

Use the Picard categorical 2-group of 0.3 to classify faithful braided
G-crossed extensions of a braided fusion category B with identified
neutral component B. Specify the lift of G to that categorical 2-group,
its action on Inv(B), the O₃∈H³(G,Inv(B)) and O₄∈H⁴(G,k×)
obstructions, and the H²/H³ torsors after their vanishing. Construct the
crossed braiding and coherent action from the lift and prove the inverse
extraction. The ordinary BrPic extension classification lacks this
crossed braiding data. *Needs:* 0.3, the algebraic obstruction machinery
of Layers 2–3 and TensorGroupActionsAndEquivariantization Layer 3;
[ENO] Theorem 7.12 proves the categorical 2-group correspondence,
with crossed braiding extracted through (39). The O₃/O₄ and torsor
formulation is a target here: adapt the algebraic defect proof of
[ENO] §§8.3–8.9 to Pic(B), identify its higher groups as Inv(B), k×,
and retain the α-induction action on Inv(B). The source does not
state all of these crossed obstruction formulas directly.

### 4.2 Crossed products and Tambara–Yamagami extensions

For a coherent tensor G-action on C, identify the extension data of
C⋊G, prove its obstructions vanish with their displayed trivializations,
and relate its centre to C^G by TensorGroupActionsAndEquivariantization
§1.3. Source: [ENO] Remark 7.11; the explicit crossed-product
construction and Morita witness are supplied by that section.

For C=Vec_A and G=C₂, construct the component class associated with a
nondegenerate symmetric bicharacter χ. Identify the induced action on
A⊕A* with the swap after using χ:A≃A*. Use Shapiro's lemma to prove
H^i(C₂,A⊕A*)=0 for i>0 in this induced module. Compute
H⁴(C₂,k×)=0 and H³(C₂,k×)≅{±1}, then realize the two choices as
TY(A,χ,τ), τ²=|A|⁻¹, with the explicit comparison to
ConcreteFusionCategories 3.1. This calculation does not require its
classification theorem in 3.2. *Needs:* 1.2, Layers 2–3,
TensorGroupActionsAndEquivariantization §1.3, ConcreteFusionCategories
§3.1, CohomologyOfGroups §1.4 for Shapiro and Mathlib’s
`Rep.FiniteCyclicGroup` API for cyclic cohomology; [ENO] Example
9.4 in §9.2.

## Worked examples

- BrPic(Vec)=1 and Inv(Z(Vec))=1. Its marked G-extensions are Vec_G^ω
  with associator classes in H³(G,k×); O₃ and O₄ vanish, while the
  H³ freedom remains.
- For C₂ and algebraically closed k of characteristic zero, the two
  classes in H³(C₂,k×) distinguish the pointed sign associators.
- Nontrivial c can induce a nontrivial action on Inv(Z(C)); replacing
  this by trivial coefficients changes the first obstruction group.
- For A=C₂, the TY extension has FPdim(m)=√2 and dimension 4;
  the swap action on A⊕A* detects why the H² torsor is trivial in
  this example despite the nonzero coefficient group.
- A braided B with nontrivial Müger centre cannot use the
  nondegenerate Pic(B)≅Aut_br(B) identification without its hypothesis.
- A central pointed category in even order distinguishes q from b_q;
  preserving a bicharacter alone is insufficient for the metric
  automorphism calculation.

## Scope and ownership

This roadmap owns invertible bimodule/Picard categorical 2-groups, their
centre comparisons, pointed metric computations, fusion and braided
crossed extension obstructions and their classification. Balanced tensor
and general categorical Morita theory belong to TensorMoritaAndCentres.
Coherent actions and de-equivariantization belong to
TensorGroupActionsAndEquivariantization. Concrete TY construction and
its module classification belong to ConcreteFusionCategories.
Topological classifying spaces and a general higher-homotopy library
are not required to discharge the algebraic targets.

## Exact supplier contracts

### From TensorMoritaAndCentres

Use §§0.1–0.2, 2.1 for mixed balanced bimodule products,
§§1.1–1.2, 2.2 for inverse witnesses and the module 2-equivalence,
§1.3 for the two induction functors of a braided action on a nonzero exact
module and their left/right action comparison,
and §§3.1–3.3 for braided centre transport. Their equivalence for invertible
modules is proved in §0.3 here. The stronger
categorical 1-group truncation/full-faithfulness argument for 1.1 is a target
here; do not infer it solely from existence of a Morita witness with given centres.

### From CohomologyOfGroups

Use §6.1 for normalized cochains with a specified action, H²/H³/H⁴
and coboundaries, and §1.4 for Shapiro’s lemma. Finite cyclic
calculations use Mathlib’s `Rep.FiniteCyclicGroup` API. Twisted coefficients
on Inv(Z(C)) are required for O₃; k× coefficients for O₄ are trivial.
Torsor actions use the existing group-action/torsor vocabulary.

### From ConcreteFusionCategories

Layers 0–2 supply Vec_A, abelian cocycles, pre-metric quadratic forms
and their braided classification for 1.2. Its independent TY construction
3.1 supplies the example comparison in 4.2. Its later classification
3.2 proves direct normal-form classification without this roadmap.
The obstruction-theoretic interpretation is owned only by 4.2 here;
there is no reverse supplier edge.

### From TensorGroupActionsAndEquivariantization

Use §0.1 for coherent actions, §1.3 for crossed products and their
Morita witness, and §§3.1–3.2 for braided G-crossed categories
and crossed hexagons in Layer 4.
That roadmap uses general Morita theory but not this obstruction
classification to build its actions or inverse equivariantization.

### From BraidedFusionAndModularData and Mathlib/Tau Ceti

Use the centre's braided carrier and BraidedFusionAndModularData
§§0.1–0.2, 1.2 for centralizers and nondegeneracy over algebraically
closed characteristic-zero k,
existing module functors, natural isomorphisms, monoidal structures,
balanced universal properties, quotient groups, group actions and scalar
cohomology carriers. New categorical 2-group structures extend this data;
no placeholder Prop field replaces their pentagon laws.

## References

- [ENO] P. Etingof, D. Nikshych, V. Ostrik, *Fusion categories and homotopy
  theory*, Quantum Topol. 1 (2010), 209–273, arXiv:0909.3140:
  Theorems 1.1/5.2 (centre comparison), §§3–6 (bimodules), §7
  (categorical 2-groups and crossed extensions), §8 (algebraic obstruction
  proof), §§9.2/10 (TY and Lagrangian calculations).

- [DN] A. Davydov, D. Nikshych, *The Picard crossed module of a braided
  tensor category*, arXiv:1202.0061, §2.9, Theorem 4.3, Lemma 4.4,
  Remark 4.5 and Corollary 4.6.
