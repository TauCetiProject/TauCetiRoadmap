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

For a braided finite tensor category, without semisimplicity, it also
constructs the Picard crossed module and identifies it with braided centre
autoequivalences tensor-trivializable on the canonical copy of the category.
Its boundary is an isomorphism when the category is factorizable. These
finite Picard and centre comparisons are independent of the fusion
graded-extension classification.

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

The finite comparisons use the general dual/module and central-algebra
constructions of TensorMoritaAndCentres, the projective exactness theory of
FiniteTensorAndExactModuleCategories, and the finite centralizers and
factorization theorem of BraidedFusionAndModularData.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources. The finite Picard and centre additions were aided by
**Muse Spark and Codex**.

## Conventions

k is algebraically closed of characteristic zero, C is a fusion category,
and G is finite. A G-extension `E=⊕ E_g` (g∈G) has faithful grading and
an identified neutral tensor category E_e≃C. Equivalences preserve the
G labels and this neutral identification up to the specified comparison.
For fixed component bimodules and product systems the finer gauge
relations below retain those identifications. Unmarked tensor equivalence
has additional quotients by autoequivalences of G and C and is not the
same classification.

In §§0.4–0.5 and 1.3–1.6, C is instead a finite tensor category over the
same field, with simple unit, and is not assumed semisimple. Module
categories are finite, nonzero and exact; indecomposability is required
when their dual is asserted to have simple unit. Use the same invertible
bimodule and centre constructions at this generality, rather than a second
Picard or BrPic carrier. These sections do not extend the G-extension
classification to nonsemisimple categories.

For a left C-module M, its dual Fun_C(M,M) has ordinary composition as
tensor, hence the regular dual is C^rev. Here rev reverses tensor order,
not arrows. Algebra models use right modules. A tensor natural
isomorphism includes its unit and tensorator compatibilities; an
isomorphism of underlying functors does not suffice. Aut_br denotes the
group of braided strong monoidal autoequivalences up to such isomorphism,
with multiplication F∘G meaning first G, then F.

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

### 0.4 Finite one-sided modules and the invertibility criterion

For braided finite C, extend §§0.1–0.3 to finite exact modules using the
balanced products and duals of TensorMoritaAndCentres. Reuse that
roadmap's §1.3 for the actual α⁺ and α⁻ module constraints and tensorators.
With source associator a_(X,Y,m):X⋅(Y⋅m)→(X⊗Y)⋅m, the induced right
action is m⋅X=X⋅m: its associator uses a_(Y,X,m) followed by c_(Y,X),
and its middle constraint uses a_(X,Y,m), c_(X,Y), a_(Y,X,m)⁻¹.
Construct the induced bimodule functor on module functors and natural
transformations, its unit/product comparisons, and the coherent 2-functor
from left modules to one-sided bimodules. Characterize its essential image
by a natural comparison m⋅X≅X⋅m satisfying both one-sided coherence
diagrams, including unit compatibility.

Prove that a finite exact module is invertible as this bimodule iff both
α-induction functors C→Fun_C(M,M) are tensor equivalences. Construct its
inverse and balanced evaluation equivalences, and compare the criterion
with the dual/double-centralizer constructions. For a right-algebra model
M≃C_A, define the braided opposite multiplication μ_A∘c_(A,A), construct
the canonical algebra map A⊗A^op→A⊗A* using multiplication and evaluation,
and prove that it is an isomorphism iff A is Azumaya iff these induction
functors are equivalences. Prove Morita invariance of this criterion.
Construct C_A⊠_C C_B≃C_(A⊗B), where the tensor-product multiplication
crosses B past A by c_(B,A), and prove exactness of this algebra model
under the stated exactness hypotheses.

Source: [DN] §§2.7–2.9 and 3.1–3.2: equations (16)–(17),
Proposition 3.4, equation (27), Definition 3.5, and the paragraph after
Definition 3.5 reporting the Azumaya criterion of [OZ] Theorem 3.1.
*Needs:* TensorMoritaAndCentres §§0.1–0.2, 1.1–1.3, 2.1–2.2;
FiniteTensorAndExactModuleCategories §§1.1–1.2, 2.1–2.2, 3.2;
Mathlib braided monoidal categories, monoid objects and duality.

**Checks.** For C=Vec_k, a finite exact module is semisimple; the
indecomposable case is Vec_k and the boundary is trivial. Both induction
functors exist for a noninvertible exact module, but need not be
equivalences. The general construction gives no braiding on M itself and
requires no commutative algebra model for an arbitrary invertible M.

### 0.5 The finite Picard crossed module

Construct Pic(C), its product, identity and inverse from §0.4. For an
invertible module put ∂_M=(α⁻_M)⁻¹∘α⁺_M, with chosen quasi-inverse and
unit/counit comparisons; prove independence on the group of classes.
Construct the action of
g∈Aut_br(C) by the twisted module with action X⋅_g m=g⁻¹(X)⋅m,
including equivalence transport and product comparisons.

Prove ∂(_g M)=g∂_M g⁻¹ as tensor autoequivalences. Construct the natural maps
φ_X:A⊗X≅∂_A(X)⊗A for an exact Azumaya model A, with their right
A-module, tensor and unit compatibilities. Prove φ_B is an algebra
isomorphism A⊗B≃∂_A(B)⊗A and use §0.4's product comparison to obtain
the associated equivalence of algebra-module categories. These targets
construct the tensor boundary and the identities used for Peiffer;
the braided homomorphism and crossed-module structure are targets of §1.5.

Source: [DN] §§3.2–3.3: equations (28)–(29), Lemma 3.6 and (30),
Proposition 3.7, Definition 3.8 and Theorem 3.10, including (36).
*Needs:* §0.4; Mathlib quotient groups and group actions.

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
truncations and its identification of the Z_inv coefficient action. *Needs:* §§0.1–0.2 and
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

### 1.3 The finite BrPic–centre comparison with its inverse

Use the invertible-bimodule constructions of §§0.1–0.2 at the finite
tensor generality fixed in Conventions. For an invertible C-bimodule M
construct the braided equivalences
a_M,b_M:Z(C)→Fun_(C⊠C^rev)(M,M) from left and right central actions,
and Φ(M)=b_M⁻¹∘a_M. Keep the opposite-tensor adapters and actual
half-braidings. Construct Φ(M⊠_C N)≅Φ(M)∘Φ(N) and its coherent unit
and associativity comparisons. Construct its action on bimodule
equivalences and natural isomorphisms, prove independence on classes, and
identify the regular bimodule's automorphisms used in the group action.

For F∈Aut_br(Z(C)), transport the canonical commutative algebra R(𝟙)
to L=F⁻¹(R(𝟙)). Use the maximal two-sided-ideal quotient Δ of the
forgotten algebra from TensorMoritaAndCentres §3.3, whose simple-algebra
theorem proves exactness. Reconstruct the invertible bimodule Ψ(F) with
both actions and prove Φ(Ψ(F))≅F and Ψ(Φ(M))≃M with their tensor and
bimodule comparisons. An unspecified Morita witness with equal centres
is insufficient. Transporting an exact action along a forgetful tensor
functor does not by itself prove exactness of its restriction. Prove that
this simple-quotient construction retains the prescribed centre
autoequivalence. Conclude BrPic(C)≅Aut_br(Z(C)), natural under Morita
transport. This finite target is the group comparison, rather than an
assertion of equivalence of higher categorical groups.

Source: [DN] §4.1, Theorem 4.1 with equations (37)–(44), and
(46)–(48); the exact-algebra reconstruction uses the [CSZ]/[OU] route
specified in TensorMoritaAndCentres §3.3.
*Needs:* §§0.1–0.2; TensorMoritaAndCentres §§2.2, 3.1–3.3;
FiniteTensorAndExactModuleCategories §§0.5, 3.1–3.2.

### 1.4 Tensor-trivializable centre autoequivalences and the Picard image

Construct the canonical braided embeddings i₊:C→Z(C) and
i₋:C̄→Z(C), where C̄ has inverse braiding, with the explicit conversion
from the tensor-opposite convention. Define F to be tensor-trivializable
on an embedding i when there exists a natural isomorphism i⋙F≅i whose
hom is monoidal (`TrivializableOn` in `Suggested.lean`). Form the subgroup
Aut_br(Z(C);C₊) of classes admitting
such a trivialization, proving identity, product, inverse and independence
of representatives. A chosen trivialization is not part of a group element.
Prove that i₋'s image centralizes i₊'s image and is its full centralizer.

For one-sided M, compare a_M and b_M on C₊ as tensor functors to show
Φ(M) lies in this subgroup. Conversely reconstruct Ψ(F) from §1.3 and
a tensor trivialization on C₊; construct the comparison m⋅X≅X⋅m and
prove both one-sided diagrams and unit compatibility. Verify the
comparison descends to the exact simple-quotient model and is independent
of its choices. Obtain Pic(C)≅Aut_br(Z(C);C₊), with the balanced product
comparison and inverse, rather than merely membership of its image.

Source: [DN] Definition 2.1 and §4.2, equations (50)–(54), (56),
and Theorem 4.3.
*Needs:* §1.3; BraidedFusionAndModularData §§5.1, 5.4–5.5;
Mathlib monoidal natural transformations and full subcategories.

**Checks.** Objectwise isomorphisms F(iX)≅iX with no tensorator/unit
compatibility do not define this subgroup. Ordinary natural isomorphisms
are likewise insufficient. The identity and composites admit actual
monoidal trivializations; the inverse uses a monoidal equivalence with
monoidal unit and counit, not two unrelated monoidal functors. The four
basic API signatures in `Suggested.lean` are sanity checks of
`TrivializableOn` using Mathlib's monoidal natural-transformation instances;
they do not express the Picard–centre comparison theorem.

### 1.5 Boundary restriction, crossed-module comparison and factorization

An F tensor-trivializable on C₊ preserves its centralizer C₋. Restrict
F to C₋ and convert the reverse-braiding/tensor convention explicitly to
define the homomorphism Σ:Aut_br(Z(C);C₊)→Aut_br(C). Prove ΣΦ=∂
by identifying the two restrictions of a_M,b_M with α⁺_M,α⁻_M.
This proves braidedness and the product law of the tensor boundary from
§0.5. Prove `(∂_M)·N≃M⊠_C N⊠_C M⁻¹`, where `(∂_M)·N` is N
twisted by ∂_M, using §0.5's algebra isomorphism and §0.4's
balanced-product comparison. Lift g to its
canonical braided centre autoequivalence g̃ and construct the conjugation
action F↦g̃Fg̃⁻¹. Prove Φ(_g M)=g̃Φ(M)g̃⁻¹, hence complete the
crossed-module packaging and the isomorphism
(Aut_br(C),Pic(C),∂)≅(Aut_br(C),Aut_br(Z(C);C₊),Σ).

If C is factorizable, use the actual braided equivalence C⊠C̄≃Z(C)
to prove Σ is an isomorphism, constructing its inverse and tensor
comparisons. Deduce Pic(C)≅Aut_br(C). Derive the equivalent hypothesis
C'≃Vect_fd(k) from the finite factorization theorem of
BraidedFusionAndModularData §5.4; a fusion S-matrix criterion does not
supply this nonsemisimple statement.

Source: [DN] §4.3, Lemmas 4.4 and 4.7, Corollaries 4.8–4.9,
Remark 4.5 (braidedness), and Corollary 4.6 (factorizability).
*Needs:* §§0.5, 1.4; BraidedFusionAndModularData §5.4;
Tau Ceti `TauCeti.Algebra.Category.CrossedModuleCat.Basic`.

### 1.6 Transparent induction and the kernel/cokernel maps

Let C' be the finite symmetric centre. Construct the induction homomorphism
j:Pic(C')→Pic(C), M↦C⊠_(C')M, with its exactness, invertibility,
unit/product comparisons and algebra model C_A for A in C'. Prove that
α⁺ and α⁻ agree on this model through transparency of A, including
tensor and unit comparisons, so j lands in ker ∂. For any invertible
C-module prove that the restrictions of α⁺ and α⁻ to C' agree as tensor
functors. Conclude that ∂_M is tensor-trivializable on C'. Construct
restriction Aut_br(C)→Aut_br(C'), prove image ∂ is killed, and use its
normality, which follows from the equivariance law
`∂(_g M)=g∂_M g⁻¹` of §0.5, to obtain coker ∂→Aut_br(C').
Indeed, conjugation by g sends ∂_M to the boundary of the twisted module
_g M. The Peiffer identity of §1.5 instead identifies the action of a
boundary with conjugation in Pic(C). Prove naturality under braided
equivalences.

Identify ker ∂ via §1.5 with the subgroup of Aut_br(Z(C)) admitting
tensor trivializations separately on C₊ and C₋. Supply the induced
restriction and intersection maps, with their actual monoidal natural
isomorphisms. These statements do not assert that j is injective or
surjective, or form an exact sequence. Independent trivializations on
two subcategories are not silently identified with a trivialization on
their join: such a strengthening needs a compatible descent construction
over their common symmetric centre.

Source: [DN] §4.4, equations (61)–(62), and the first restriction
characterization in the proof of Proposition 4.10; normality uses
Definition 3.8, equation (33), and Remark 3.9 in §3.3.
*Needs:* §§0.4–0.5, 1.4–1.5; BraidedFusionAndModularData §5.1;
TensorMoritaAndCentres §2.1; Mathlib quotient groups.

**Checks.** For symmetric C, α⁺=α⁻ for every invertible module and
∂ is trivial, so coker ∂=Aut_br(C). For the symmetric pointed category
C(ℤ/3,q=1), Pic(C) is trivial whereas Aut_br(C)=Aut(ℤ/3) has order 2,
so ∂ is not surjective. The Picard computation uses [DN] Corollary 5.14
and Example 5.16(ii): alternating bicharacters on the cyclic dual group
are trivial; the autoequivalence computation uses Example 2.2. This
witness shows that the factorizability hypothesis in §1.5 cannot be
dropped. For C=Vec_k, which is symmetric and factorizable, the two groups
and kernel are trivial.

## Layer 2: product systems and the first obstruction

### 2.1 Components of a faithful grading

For a G-extension E, prove each E_g is an invertible C-bimodule and
`E_g⊠_C E_h→E_(gh)` is an equivalence, not merely a tensor functor.
Identify the component map c:G→BrPic(C) and its neutral component.
Conversely choose representatives M_g of a homomorphism c, M_e=C,
and bimodule equivalences `m_(g,h):M_g⊠_C M_h→M_(gh)`, normalized
at e. Construct the direct-sum finite semisimple category and the
bilinear homogeneous tensor products. *Needs:* §§0.1–0.2 and balanced
products; [ENO] Theorem 6.1 and §8.3.

### 2.2 O₃ and systems of products

Compare `m_(gh,l)(m_(g,h)⊠id)` and `m_(g,hl)(id⊠m_(h,l))` with the
balanced associator. Their defect is a bimodule autoequivalence of
`M_(ghl)`; transport it to Z_inv through 0.2. Use that conjugation
coefficient action to prove the normalized 3-cocycle identity. Its
comparison with centre transport, including composition order, is
proved in 1.1; it is not needed to construct O₃ here. Define
O₃(c)∈H³(G,Z_inv), prove independence of representatives/product
choices and naturality under group restriction and Morita transport.

O₃(c)=1 iff one can choose products with natural associativity
isomorphisms, without yet imposing the pentagon. Given one such product
system, classify all product systems up to the fixed-component gauge
relation as a torsor over H²(G,Z_inv). Construct the action by twisting
`m_(g,h)` with central invertible objects, prove freeness and transitivity,
and show why no preferred origin exists before choosing a product
system. *Needs:* 2.1, 0.2 and cohomology; [ENO] 8.3–8.5.

## Layer 3: associators and the second obstruction

### 3.1 O₄ and coherence

Fix a product system M after O₃ has vanished. Choose normalized
associativity isomorphisms `α_(g,h,l)`; compute the scalar defect of the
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
group homomorphism. *Needs:* §§1.1–1.2, 2.1–2.2, 3.1–3.2 and braided pointed/scalar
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

Sections 0.4–0.5 and 1.3–1.6 own the general finite Picard/BrPic
comparison and crossed module. TensorMoritaAndCentres §1.3 owns the
general α-induction functors, and §§3.1–3.3 own central-algebra and
exact-simple-quotient reconstruction. BraidedFusionAndModularData
§§5.1, 5.4–5.5 own finite centralizers and factorization. The finite
comparison here identifies the prescribed centre autoequivalence and
the one-sided Picard image; it does not duplicate those supplier theorems.
The higher homotopy and fusion extension-classification comparisons belong
to BrauerPicardHomotopyAndExtensionClassification, not to these finite
sections.

## Exact supplier contracts

### From TensorMoritaAndCentres

Use §§0.1–0.2, 2.1 for mixed balanced bimodule products,
§§1.1–1.2, 2.2 for inverse witnesses and the module 2-equivalence,
and §§3.1–3.2 for braided centre transport. The stronger
categorical 1-group truncation/full-faithfulness argument for 1.1 is a target
here; do not infer it solely from existence of a Morita witness with given centres.

For the finite sections use §1.3's α⁺/α⁻ formulas and one-sided action,
§2.1's coherent balanced products, and §3.3's exact simple quotient of
the forgotten central algebra. Sections 1.3–1.4 here prove preservation of
the specified centre equivalence and descent of the one-sided comparison.
The general α-induction formulas are the targets of
TensorMoritaAndCentres §1.3; citing this supplier does not claim that
its proof is already in the library.

### From FiniteTensorAndExactModuleCategories

Use §§0.5, 1.1–1.2, 2.1–2.2, 3.1–3.2 for finite module/algebra
models, projective exactness, module functor exactness, and reconstruction.
The finite Picard sections retain the simple-unit and nonzero-module
hypotheses; semisimple dimension formulas are not used for their generality.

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

Use BraidedFusionAndModularData §§5.1, 5.4–5.5 for finite transparent
subcategories, the two canonical images in Z(C), their centralizers and
factorization, including the explicit reverse-braiding adapter. These
sections are real supplier targets, not claims of completed library proofs. Use Mathlib
`CategoryTheory.NatTrans.IsMonoidal` and `CategoryTheory.Equivalence.IsMonoidal`
for the unit/tensor compatibility of trivializations and inverses.

## References

- [ENO] P. Etingof, D. Nikshych, V. Ostrik, *Fusion categories and homotopy
  theory*, Quantum Topol. 1 (2010), 209–273, arXiv:0909.3140:
  Theorems 1.1/5.2 (centre comparison), §§3–6 (bimodules), §7
  (categorical 2-groups and crossed extensions), §8 (algebraic obstruction
  proof), §§9.2/10 (TY and Lagrangian calculations).

- [DN] A. Davydov, D. Nikshych, *The Picard crossed module of a braided
  tensor category*, [arXiv:1202.0061v1](https://arxiv.org/abs/1202.0061v1),
  §§2.7–2.9, 3.1–3.3 and 4.1–4.4. The finite targets cite the numbered
  equations and results in this arXiv v1 PDF; these locators are not
  claims about the numbering of another edition. Work over the stated
  algebraically closed characteristic-zero field; no semisimplicity is assumed in these sections.

- [OZ] F. Van Oystaeyen, Y. H. Zhang, *The Brauer group of a braided
  monoidal category*, Journal of Algebra 202 (1998), 96–128,
  DOI: [10.1006/jabr.1997.7295](https://doi.org/10.1006/jabr.1997.7295),
  Theorem 3.1, as reported in [DN] §3.2. This citation uses [DN]'s
  statement of the criterion, rather than a separate proof from [OZ].
  The construction and proof of the Azumaya characterization are targets of §0.4, not an assumed library instance.
