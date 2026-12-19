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

It also computes the Picard crossed module of every braided pointed
fusion category, including degenerate quadratic forms, by finite
character-dual homomorphisms with an explicit nonadditive group law,
boundary and action. The computation retains the actual quadratic form,
not just its polar bicharacter, and supplies explicit kernel and cokernel
quotients.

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
*Needs:* TensorMoritaAndCentres Layers 0–2.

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
with its coherent product maps. Define the two α-induction functors
B→Fun_B(M,M) using braiding and inverse braiding, respectively. For
invertible M prove these are equivalences and define the induced braided
autoequivalence `∂_M=(α⁻_M)⁻¹ α⁺_M` for every braided B. Specify composition order and
prove the resulting Pic(B)→Aut_br(B) comparison is an isomorphism in
the nondegenerate case. Do not claim this is an isomorphism for arbitrary
braided B. *Needs:* 0.1–0.2 and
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
TensorMoritaAndCentres Layer 3; [ENO] Theorems 1.1 and 5.2.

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

### 1.7 Pointed invertibility and the subgroup/bilinear boundary

Let C=C(A,q) for any finite pre-metric group over k, without assuming
q nondegenerate. Use the modules M(B,β) of ConcreteFusionCategories
§2.3. Prove M(B,β) invertible iff β:B×B→k× is nondegenerate, by
comparing both α-induction maps and the module-autoequivalence exact
sequence. Nondegenerate β means b↦β(b,−) is an isomorphism B≃B̂;
it does not require β symmetric. Construct the invertible bimodule and
its inverse, not just a counting criterion.

Compute ∂M as the unique g∈O(A,q) satisfying g(a)−a∈B for all a
and β(b,g(a)−a)=b_q(b,a)⁻¹ for all b∈B,a∈A. Compare this with
g(B)=B, the identity action on A/B, and β(b,g(c))=β(c,b)⁻¹ on B.
Prove existence and uniqueness through the actual α-induction
equivalences and the centre comparison, including its tensor and unit
maps. Construct the action h(B,β)=(hB,hβ), with
(hβ)(x,y)=β(h⁻¹x,h⁻¹y), and prove boundary equivariance.

Source: [DN] §5.1, Proposition `B,beta`, Corollary `Alexei's list`
and its following alternative boundary formula.
*Needs:* §§0.4, 1.5; ConcreteFusionCategories §§2.3–2.4;
Mathlib finite groups and quotient groups.

### 1.8 Character-dual coordinates and the pointed Picard group law

Use Â and σ̃ from ConcreteFusionCategories §2.4. In Â's additive
notation define P(A,q) as homomorphisms f:Â→A such that
id_Â−σ̃f is an automorphism and φ(fφ)=q(fφ) for every φ.
Prove these conditions are equivalent to
α_f(a,φ)=(a+fφ,φ−σ̃fφ) being a Q-isometry fixing A⊕0 pointwise.
Prove every such Q-isometry has this form uniquely. Compare pointwise
fixing of the simple labels with an actual tensor trivialization on the
canonical C-image, using the braided gauge/abelian-cohomology theorem.
Preserving that subgroup only setwise is a different condition.

Prove P is a group with f⋄g=f+g−fσ̃g, identity 0, and inverse
−f(id_Â−σ̃f)⁻¹=(fσ̃−id_A)⁻¹f. Prove both endomorphisms used here
invertible, and prove the inverse equals the transpose f* under canonical
biduality. Establish α_(f⋄g)=α_f∘α_g, then the group isomorphism
P(A,q)≃Pic(C(A,q)) through §1.4's prescribed centre transport.
Construct the inverse maps with the balanced product comparison.

Source: [DN] §5.3, Proposition `alpha from f`, equations `our alpha`,
`introducing P(a,q)`, `diamond`, `f inverse`, Proposition
`P(A,q) is a group`, Corollary `P iso P`.
*Needs:* §1.4; ConcreteFusionCategories §§2.1, 2.4;
Mathlib homomorphisms, additive endomorphisms and finite group isometries.

### 1.9 The pointed crossed module and symmetric coordinates

Identify the two parameterizations of §§1.7–1.8 by
f:Â→B̂→B→A, where f(φ) is uniquely characterized by
β(x,fφ)=φ(x) for x∈B. Construct the reverse correspondence B=im f
and its nondegenerate β, proving independence of a chosen lift of a
character. Verify this is the same Φ(M) computed from the central
functor constraints, rather than an abstract bijection of finite sets.

Compute ∂f=id_A−fσ̃ and the action of h∈O(A,q):
{}^h f=h∘f∘h*, where h*:Â→Â is φ↦φ∘h. This is a well-typed
contravariant character map, not the inverse of h on A. Prove the
boundary and Peiffer laws and package the crossed-module isomorphism
with the categorical Picard construction. For nondegenerate q recover
P(A,q)≃O(A,q) with its explicit inverse.

For σ̃=0 express P by skew bicharacters
b(φ,ψ)=ψ(fφ) on Â with characteristic element q∈Â:
b(φ,ψ)b(ψ,φ)=1 and b(φ,φ)=b(φ,q). Construct the complete finite
elementary-divisor presentation: on generators e_i of orders n_i, the
entries b_ij satisfy b_ij^(n_i)=b_ij^(n_j)=1,
b_ij b_ji=1 and b_ii=∏_j b_ij^(q_j), where q=Σ_j q_j e_j.
Prove these generator relations are sufficient, yield the correct P
group law, and are independent of decomposition. For q=1 recover
alternating bicharacters and H²(Â,k×). Retain the diagonal condition
for symmetric non-Tannakian categories, rather than replacing it by
alternation.

Source: [DN] §§5.3–5.4, Remark `comparing 2 parameterizations`, equation
` f from B, beta`, equations `partial`, `action`, and the symmetric
examples following `P iso P`.
*Needs:* §§0.5, 1.5, 1.7–1.8; ConcreteFusionCategories §2.4;
CohomologyOfGroups §6.1; Tau Ceti crossed-module API.

**Checks.** For sVec, A=C₂ and q(1)=−1, P=C₂ and ∂ is trivial.
For A=C₄ and q(a)=(−1)^a, P=1. Their order-two q characters are,
respectively, a direct summand and not a direct summand in Â; the
diagonal relation must distinguish these cases. For an odd cyclic
Tannakian example P=1.

### 1.10 Pointed transparent induction and exact cokernel quotients

Let R=rad(b_q). Prove the induction
j:Pic(C(R,q|_R))→ker ∂ is an isomorphism in these pointed categories.
In P coordinates, j is restriction Â→R̂ followed by f_R:R̂→R
and inclusion in A. Construct its inverse from fσ̃=0: using the
transpose/inverse identity also prove σ̃f=0, then descend f through
Â/Ann(R)≃R̂. Prove both comparisons and naturality. This is a pointed
strengthening of §1.6, not a claim for arbitrary braided categories.

Construct G=O(A,q), I=im(∂:P→G), and the restriction homomorphism
ρ:G→O(R,q|_R). Prove I normal and I≤ker ρ. Compute coker ∂=G/I
and ker(G/I→O(R,q|_R))≃ker ρ/I, obtaining the exact sequence
1→ker ρ/I→G/I→im ρ→1. No surjectivity onto O(R,q|_R) is assumed.
Provide a terminating finite-coordinate construction of P, I, G, the
restriction map, equivalence classes and quotient multiplication for any
finite A, using the complete conditions of §§1.8–1.9. It must output
the actual image and kernel, not replace ker ρ/I by a guessed Hom group.
Choose a primitive 2N-th root for N the exponent of A, prove q's values
are 2N-th roots and all character values are N-th roots, and code the
finite scalar equations in ZMod(2N). Give the root-choice and
elementary-divisor transport comparisons; no enumeration of k× is used.

For A=C₄, q(a)=i^(a²), compute R={0,2}, q|_R=1,
P={0,1} in cyclic character coordinates, ∂P={1,3}=O(A,q), and
coker ∂=1. Meanwhile Hom(A/R,R)≃C₂. This controls the quotient
calculation even with a Tannakian transparent centre. Derive all these
values from the character/α_f formulas and compare with the categorical
centre and induction maps.

Source: [DN] §5.5, Proposition `Ker partial`, the formula for j, and
the canonical cokernel restriction from §4.3. The exact quotient here
follows the actual boundary image; `ext`'s stronger Hom-group
identification is not a target.
*Needs:* §§1.6, 1.8–1.9; ConcreteFusionCategories §§2.2, 2.4;
Mathlib finite groups, homomorphism kernels/images and quotient groups.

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
and §§3.1–3.2 for braided centre transport. The stronger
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

### Finite and pointed Picard suppliers

The finite sections §§0.4–0.5 and 1.3–1.6 are specified in PR #6860
at `b6fbffa8ed79179560134604073677cac54460f4`. The pointed consumer
sections here reuse those constructions and prove their explicit coordinate
comparisons. ConcreteFusionCategories §§2.3–2.4 are added in this same
change and supply the module parameters, character duality, centre Q,
transpose and canonical embeddings. Its scalar convention is explicitly
converted before computing β or α-induction.

## References

- [ENO] P. Etingof, D. Nikshych, V. Ostrik, *Fusion categories and homotopy
  theory*, Quantum Topol. 1 (2010), 209–273, arXiv:0909.3140:
  Theorems 1.1/5.2 (centre comparison), §§3–6 (bimodules), §7
  (categorical 2-groups and crossed extensions), §8 (algebraic obstruction
  proof), §§9.2/10 (TY and Lagrangian calculations).

- [DN] A. Davydov, D. Nikshych, *The Picard crossed module of a braided
  tensor category*, arXiv:1202.0061, §2.9, Theorem 4.3, Lemma 4.4,
  Remark 4.5 and Corollary 4.6.
  For the pointed computation use
  [arXiv:1202.0061v1](https://arxiv.org/abs/1202.0061v1), §§5.1–5.5
  and the specific source labels in §§1.7–1.10. The quadratic and
  boundary conditions are retained in every finite quotient computation.
