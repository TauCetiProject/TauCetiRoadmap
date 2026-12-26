# Roadmap: concrete fusion categories and their module categories

**Summary.** This roadmap turns pointed, braided pointed,
Tambara–Yamagami and group-theoretical fusion categories into usable
constructions with classification and module-category interfaces. Over an
algebraically closed field of characteristic zero, indecomposable module
categories over Vec_G^ω are classified by subgroup/cochain algebra objects
with the corrected conjugation relation. Tambara–Yamagami categories are
classified by a finite abelian group, a nondegenerate symmetric bicharacter
and a scalar τ with τ²=|A|⁻¹. Group-theoretical categories are realized
as bimodules over the subgroup algebras in pointed categories, with their
Morita witnesses retained.

PivotalSpherical supplies Vec_G^ω and Frobenius–Perron dimensions.
InductionRestriction supplies projective representations and twisted group
algebras. FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres
supply internal algebras, module reconstruction and dual categories.
The direct Tambara–Yamagami normal-form classification here is upstream
of the extension roadmap's obstruction-theoretic interpretation. Layers 0–1 treat pointed
categories and their modules, Layer 2 braided pointed categories,
Layer 3 Tambara–Yamagami categories, and Layer 4 group-theoretical
categories and their module comparisons.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The original roadmap draft was developed with
**sol 6.1**, using **the textbooks and papers cited in References** as
mathematical sources.

## Conventions

k is algebraically closed of characteristic zero; G is finite, and A is
finite abelian. Categories are finite semisimple k-linear with simple
unit unless specified as module categories. Use additive notation for A
and multiplicative notation for G. Vec_G^ω has simple objects δ_g,
`δ_g⊗δ_h=δ_{gh}`, and associator multiplication by a normalized
3-cocycle ω(g,h,l). For a normalized 2-cochain ψ, use
(dψ)(g,h,l)=ψ(h,l)ψ(g,hl)/(ψ(gh,l)ψ(g,h)).
Thus the algebra with product `e_g e_h=ψ(g,h)e_{gh}` on `⊕_{h∈H}δ_h`
requires dψ=(ω|_H)⁻¹. All inverse/cochain conventions must be
transported when using a source with the opposite associator.

Left algebra modules form right module categories: `V⋅X=V⊗X`.
Their simple degrees are indexed by right cosets H\G. Right algebra
modules form left module categories, indexed by left cosets G/H.
For a right C-module M, Fun_C(M,M) has ordinary functor composition;
the bimodule realization has the reversed tensor product indicated by
TensorMoritaAndCentres. Do not use the same symbol for this reversal and
for reversing a braiding.

## Layer 0: pointed categories and cochain transport

### 0.1 Group-graded carriers and change of associator

Consume the Vec_G^ω construction of PivotalSpherical Layer 8. Extend its
API to graded morphisms, finite sums and tensor support. Consume
inverse-degree duals and their evaluation/coevaluation scalars from
PivotalSpherical §8.1, and the invertible-group identification from §9.1.
Use `TauCeti.frobeniusPerronDim`, as consumed in PivotalSpherical §6.3, to obtain `FPdim(Vec_G^ω)=|G|`.
For an isomorphism f:G→G′ and a cochain trivializing the difference
between ω and f*ω′, construct the monoidal equivalence with its explicit
tensorator and prove the converse classification. Include monoidal
natural-isomorphism/gauge equivalence. The identity-f case is already
PivotalSpherical §8.1. *Needs:* PivotalSpherical §§6.3, 8.1, 9.1.
Source: [EGNO] Proposition 2.6.1; the group-isomorphism transport is
its explicit graded-carrier extension here.

### 0.2 Tensor functors and fibre functors of pointed categories

For a homomorphism f:G→G′, classify tensor functors on the simple
objects by normalized 2-cochains solving the pentagon comparison
between ω and f*ω′, modulo normalized 1-cochains. Their existence is a
cohomological condition; the H² torsor statement applies only when this
condition holds. For f:G→1, show a fibre functor on Vec_G^ω exists iff
[ω]=1 in H³(G,k×). No nontrivial associator is erased by the ordinary
vector-space forgetful functor. *Needs:* 0.1 and CohomologyOfGroups §6.1;
ordinary reconstruction is consumed from
NonsymmetricTannakaReconstruction §§2.1–2.4.
Source: [EGNO] Proposition 2.6.1 and its normalized cochain proof.

## Layer 1: subgroup algebras and pointed module classification

### 1.1 The algebra A(H,ψ) and its modules

For H≤G and normalized ψ with dψ=ω|_H⁻¹, construct the algebra
`A(H,ψ)=⊕_{h∈H}δ_h` and its multiplication, unit and separability.
Construct left modules as graded vector spaces with projective H-action,
including every associator scalar in the action relation. Show their
right Vec_G^ω-module category M(H,ψ) is indecomposable and has one
simple object for each right coset H\G. Supply explicit free modules,
coset representatives, action maps and change-of-representative
isomorphisms. Their module associator is inherited from Vec_G^ω.
The category's rank is [G:H], not the number of irreducible ordinary
H-representations.
*Needs:* 0.1–0.2, FiniteTensorAndExactModuleCategories §1.2,
transported from its right-algebra-module/left-category-action convention
through the monoidal-opposite comparison in its Conventions.
Source: [EGNO] Example 9.7.2; [Natale] §1 and §2.1.

### 1.2 Exhaustion and the corrected equivalence relation

Prove every indecomposable semisimple right Vec_G^ω-module category is
M(H,ψ). Recover H as the stabilizer of a chosen simple module object,
and ψ from its action isomorphisms; prove the cocycle equation, change
of object and change of choices. Module-category equivalence is
algebra conjugacy under the inner tensor autoequivalences
Ad_g(X)=δ_g⊗X⊗δ_g⁻¹, with their associator and duality tensorators,
as in [Natale] Theorem 1.2.

In coordinates, M(H,ψ) and M(L,ξ) are equivalent iff there is g∈G
with H=gLg⁻¹ and the normalized 2-cocycle on L
ξ⁻¹ ψ^g Ω_g⁻¹ is cohomologically trivial, where
ψ^g(x,y)=ψ(gxg⁻¹,gyg⁻¹) and

Ω_g(x,y)=ω(gxg⁻¹,gyg⁻¹,g)ω(g,x,y)/ω(gxg⁻¹,g,y).

Prove dΩ_g=ω/(ω^g), so the displayed product is a 2-cocycle under
our dψ=ω⁻¹ convention. Derive it from the monoidal inner-action
comparison and construct the algebra/module equivalences from a
trivializing 1-cochain. [Natale] uses associator ω⁻¹, so its cocycle
parameter is the inverse of ours; this accounts for Ω_g⁻¹ here.
Bare conjugation of ψ is correct for ω=1 and fails in general
([Natale] Example 3.6). More generally it is sufficient when the
restricted correction Ω_g is a coboundary. For cyclic subgroups
`H²(L,k×)=0`, so the full cocycle criterion reduces to conjugacy of
subgroups; this does not assert that the restricted Ω_g is a cocycle.
*Needs:* 1.1, FiniteTensorAndExactModuleCategories §§3.1–3.2,
CohomologyOfGroups §6.1 normalized scalar cochains.
Source: [Natale] Theorem 1.1, (3.1), Lemma 3.2 and Theorem 1.2.

### 1.3 Module functors and bimodule coordinates

For two pairs (H,ψ),(L,ξ), identify module functors between their module
categories with the appropriate (A(L,ξ),A(H,ψ))-bimodules. Classify the
simple bimodules by double cosets L\G/H and irreducible projective
representations of L∩gHg⁻¹. Derive the multiplier from the two algebra
actions and ω, prove representative-change invariance, and construct
composition via `⊗_{A(H,ψ)}`. Provide the summand/intertwiner maps as well
as the classification. *Needs:* 1.1–1.2, InductionRestriction Layer 7 and
TensorMoritaAndCentres §0.2. Source: [Natale] §2.1 and
[EGNO] Example 9.7.4, with projective stabilizer representations.

## Layer 2: braided pointed examples and metric data

### 2.1 Abelian cocycles and quadratic forms

For abelian A, define an abelian 3-cocycle (ω,c) by the pentagon and two
braiding hexagons; c(a,b) is the scalar braiding on δ_a⊗δ_b.
Construct the braided category and its gauge equivalences. Define
q(a)=c(a,a), prove q(-a)=q(a) and
b_q(a,b)=q(a+b)/(q(a)q(b))=c(a,b)c(b,a) is a symmetric bicharacter.
Prove classification up to braided equivalence by the pre-metric group
(A,q), including existence of an abelian cocycle realizing q and the
kernel/gauge statement. This is the Eilenberg–Mac Lane abelian-cohomology
classification, not ordinary H³(A,k×) alone.
*Needs:* 0.1, braided scalar coherence and the abelian-cohomology
construction supplied as a target here; [EGNO] §8.4, especially Theorem 8.4.12.

### 2.2 Centralizers, quotients and canonical ribbon data

Identify the Müger centre with rad(b_q) and nondegeneracy with b_q
nondegenerate. A subgroup B is isotropic when q|_B=1. If B is isotropic and B⊂rad(b_q),
construct the braided quotient with group A/B and descended q; prove
well-definedness and identify its radical. An arbitrary isotropic subgroup
need not produce an ordinary braided quotient of all of A.
With the canonical dimension-one pivotal structure on the pointed
category, identify its ribbon twist with q. Compute the unnormalized
S-matrix b_q and dimension |A| using the conventions of
BraidedFusionAndModularData. *Needs:* 2.1,
BraidedFusionAndModularData §§0.1–0.2, 1.1–1.2, 2.1–2.2 for
centralizers and modular matrix APIs, and PivotalSpherical Layer 10
for the ribbon structure.

Source for the S-matrix/quotient comparisons: [EGNO] Example 8.13.5
and Example 8.23.7, Proposition 8.23.8.

### 2.3 Braided pointed modules and bilinear-form coordinates

For C=C(A,q) represented by an abelian cocycle (ω,c), convert the
subgroup/cochain modules of Layer 1 to left C-modules through the existing
right-algebra-module comparison. For a stabilizer B≤A and normalized γ
write the source convention
d_DNγ(x,y,z)=γ(x+y,z)γ(x,y)/(γ(x,y+z)γ(y,z))=ω(x,y,z).
This is the inverse of d in Conventions, hence dγ=ω⁻¹. Derive the
comparison with the algebra parameter ψ and module associator rather than
identifying their scalars without their chosen source/target maps.

Define β(x,y)=c(x,y)γ(x,y)/γ(y,x). Prove β is bimultiplicative,
β(x,x)=q(x), and β(x,y)β(y,x)=b_q(x,y). Prove independence under
normalized coboundaries and change of chosen simple module. Compare the
conjugation correction of §1.2 with the braided inner-action
trivialization; do not discard that correction merely because A is abelian.
Construct the bijection between indecomposable module-category classes
and pairs (B,β) with these conditions, including the converse cochain
construction and its uniqueness modulo coboundaries. Supply the exact
abelian-cohomology/ordinary-cohomology comparison at the middle term and
the fact that symmetric scalar 2-cocycles are coboundaries over k.
Here β need not be symmetric or alternating.

Construct the group of module autoequivalence classes and the exact
sequence 1→B̂→Aut_C(M(B,β))→A/B→1, with the character inclusion,
action on simple objects, and the two α-induction maps on B. Prove their
character formulas b↦β(b,−) and b↦β(−,b)⁻¹ with the induced
module-functor constraints and tensor comparisons.

Source: [DN] §5.1, equations (63)–(68), Proposition 5.1, Corollary 5.2,
Remark 5.3, Lemma 5.4 and the α-induction diagrams in the proof of
Proposition 5.5.
*Needs:* §§1.1–1.3, 2.1; CohomologyOfGroups §6.1;
TensorMoritaAndCentres §§0.2, 1.3; Mathlib finite groups and scalar characters.

**Checks.** For the trivial module stabilizer B=0 the module rank is
|A|. B=A gives rank one only when the required cochain exists. For
semion C(C₂,q), q(1)=i cannot be the diagonal of a bicharacter on C₂;
there is no such full-stabilizer module. On B×B, the α⁺ and α⁻
constraints agree exactly when b_q restricts to 1 on B×B, since their
ratio is β(a,b)β(b,a)=b_q(a,b). With ζ a primitive cube root, the
alternating β((a,b),(c,d))=ζ^(ad−bc) on B=A=C₃×C₃ has q=1 and gives
agreement. The symmetric β(x,y)=ζ^(xy) on B=A=C₃ has q(x)=ζ^(x²) and
gives distinct constraints ζ and ζ⁻¹ at (1,1).

### 2.4 Quadratic coordinates of a braided pointed centre

Use Mathlib's finite character duality Â=Hom(A,k×), perfect evaluation,
canonical biduality and extension of subgroup characters. Package
1→(A/B)̂→Â→B̂→1 with pullback along the quotient and restriction to B,
and construct transpose maps with reversed composition order. Use the
roots-of-unity instance over the algebraically closed characteristic-zero
field k for this duality.

Construct the braided equivalence Z(C(A,q))≃C(A⊕Â,Q), where
Q(a,φ)=φ(a)q(a), with central object (a,φ) having source half-braiding
X⊗a→a⊗X equal on degree x to c(x,a)φ(x). Convert explicitly to
the library's half-braiding orientation. Give tensorators, unit maps,
morphisms and inverse, and prove Q nondegenerate even when q is degenerate.
The polar pairing is
B_Q((a,φ),(a',φ'))=φ'(a)φ(a')b_q(a,a').
Define σ̃:A→Â by σ̃(a)(x)=b_q(a,x). Identify the two canonical
central images with a↦(a,1) and a↦(a,σ̃(a)⁻¹), preserving q and q⁻¹.
Prove the two images are each other's full centralizer for B_Q and have
intersection {(a,1) : a∈rad(b_q)}. Identify these with the corresponding
categorical centralizers and their common symmetric centre.

Source: [DN] §5.2, Proposition 5.8 and equations (69)–(70), Remark 5.9
and equation (71), and the two displayed embeddings after Remark 5.10.
*Needs:* §§2.1–2.2; TensorMoritaAndCentres §3.1;
Mathlib finite characters, monoidal centres and braided equivalences.

**Checks.** q=1 recovers the hyperbolic metric φ(a). For A=C₂,
q(1)=i, Q has values 1,1,i,−i. The statement concerns braided pointed
C(A,q): the centre of an arbitrary Vec_A^ω is not assumed pointed.

## Layer 3: Tambara–Yamagami categories

### 3.1 Construction and basic theory

For (A,χ,τ) with χ:A×A→k× a nondegenerate symmetric bicharacter
and τ²=|A|⁻¹, construct the skeletal category with simples A and m,
a⊗b=a+b, a⊗m=m=m⊗a, `m⊗m=⊕_{a∈A}a`.
Use the normalized associator of [TY] (the normal-basis table in [Siehler] §2.2): all-A, (a,b,m) and (m,a,b)
associators are identities, (a,m,b) is χ(a,b) id_m,
(m,a,m) acts by χ(a,x) on the x summand, (a,m,m) and (m,m,a)
are the corresponding translation reindexings of the A summands, and
(m,m,m) has matrix `(τ χ(x,y)⁻¹)_{x,y∈A}`.
Specify the source/target summand identifications with these reindexings,
then prove all pentagons, the unit constraints and naturality.

Construct duals a*=−a, m*=m, evaluations/coevaluations and the rigid
triangle identities. Prove the finite semisimple category is fusion,
FPdim(a)=1, FPdim(m)=√|A| and FPdim(C)=2|A|. Distinguish the positive
real √|A| from the field-valued parameter τ. Prove change-of-group
isometries produce tensor equivalences.
*Needs:* finite semisimple category and presentation APIs; χ orthogonality
and Fourier matrix inversion are elementary finite-sum targets here.

### 3.2 Classification and extension comparison

Prove directly that every fusion category with these fusion rules is
tensor equivalent to `TY(A,χ,τ)`, and parameter triples are equivalent
iff a group isomorphism preserves `χ` and `τ`. Use the normal-form
associator calculation, not an O₃/O₄ obstruction theorem. Include
trivial `A`, where the two signs retain their associator class.
Identify the faithful C₂-grading and its invertible `Vec_A` odd bimodule.
The later derivation of this classification from extension obstructions
has its sole owner in the extension roadmap; it is not a prerequisite here.
*Needs:* 3.1, TensorMoritaAndCentres §§0.1–0.2, 2.2.
Source: [TY] direct classification, [Siehler] §2.2; [ENO] Example 9.4
states the extension interpretation, which is not used for existence.

### 3.3 Module categories and fibre functor recognition

Let C=TY(A,χ,τ), D=Vec_A and σ be the odd component's action on
D-module categories by balanced tensor. Construct all indecomposable
C-modules using both subgroups of C₂, as follows.

For the trivial subgroup, induce an indecomposable pointed module N:
C⊠_D N. Prove indecomposability over C and identify its restriction as
N⊕σN. Classify these induced modules by the σ-orbits of the module
classes in Layer 1, including when N is σ-invariant.

For the full subgroup C₂, take N=M(H,ψ) that is σ-invariant. Choose
its algebra presentation A₀=k^ψ[H] in D. Define the parameter group
Λ of isomorphism classes of invertible A₀-bimodules supported in the
even or odd component, with product `⊗_{A₀}`; its neutral subgroup is
Γ, the invertible even bimodules. Construct
1→Γ→Λ→C₂→1. An extension requires a splitting, represented by an
invertible odd bimodule X with an isomorphism
`b:X⊗_{A₀}X→A₀`. Impose the associativity equation on three copies of
X, with the TY associator, and construct the algebra B=A₀⊕X. The
scalar defect of this equation must equal 1; its H³(C₂,k×) class is
the final module-extension obstruction. Quotient the parameters by
conjugation with Γ, bimodule isomorphisms of X and the corresponding
change of b. Construct the category of B-modules and identify its
restricted D-module with N. Prove this parametrization is exhaustive,
and give the intertwining/bimodule description of equivalences and
functors between these modules and the induced branch.

In coordinates, set ξ_ψ(a,b)=ψ(a,b)/ψ(b,a), R=rad(ξ_ψ), and
H⊥={a:χ(a,H)=1}. Compute σN=M(R⊥,ψ̃) via the projective
representation construction of [MM] §9.1; prove the stability criterion
and construct Γ,Λ and their multiplication explicitly from the graded
algebra actions in [MM] §§9.2–9.4. Compute the scalar defect using χ,
τ and the chosen b as in §9.5, rather than a sign function on the
arbitrary field k. Retain the pointed cocycle gauges of Layer 1.

Identify rank-one module categories with fibre functors: a choice of
linear equivalence N≃Vec transfers a left action to an exact faithful
strong monoidal functor C→Vec, and conversely. For the right-module
convention of Layer 1, first obtain C^rev→End(Vec) and use the
symmetric tensor reversal of Vec to produce C→Vec. Retain this
handedness comparison in the fibre-functor correspondence. Classify their changes
of equivalence and give the ordinary Hopf reconstruction comparison.
The nonintegral dimension test is a necessary obstruction, not a
sufficient fibre-functor existence criterion.
*Needs:* Layers 1 and 3.1, mixed balanced products/internal Homs and
[MM] Theorems 1–3, §§8–9. The C₂ induction and graded-algebra
extension interfaces just specified are built here.

## Layer 4: group-theoretical categories

### 4.1 Bimodule realization and Morita characterization

Define C(G,ω,H,ψ) as A(H,ψ)-bimodules in Vec_G^ω with balanced tensor
and unit A(H,ψ). Prove it is fusion and explicitly construct its Morita
witness with Vec_G^ω. Classify its simple objects by the double-coset
projective-representation data of 1.3; compute FP dimensions and
FPdim(C(G,ω,H,ψ))=|G|. Identify changes of algebra presentation that
produce tensor equivalences and the induced braided centre equivalences.
A fusion category is group-theoretical iff it is tensor equivalent to
such a bimodule category, equivalently Morita equivalent to a pointed
category. This is not a classification of all fusion categories.
*Needs:* Layer 1 and TensorMoritaAndCentres §§0.2, 2.2–3.2.
Source: [EGNO] Definition 9.7.1 and Example 9.7.4; [Natale] §2.1.

### 4.2 Module categories via the Morita witness

Transport all indecomposable modules and module functors along the
Morita witness of 4.1 and identify their algebra/bimodule realizations
using 1.3. Retain the equivalence data, so the classification does not
identify inequivalent module categories merely by equal rank. Rank-one
modules recover fibre functors when they exist, and their ordinary Hopf
reconstruction is supplied by NonsymmetricTannakaReconstruction.
*Needs:* 4.1 and the module 2-equivalence of TensorMoritaAndCentres §2.2,
transported to the right-module convention by the monoidal opposite.
Source: [EGNO] Theorem 7.12.16, applied to the Morita witnesses of 4.1.

## Worked examples

- H={1} gives the regular pointed module category of rank |G|; H=G
  gives rank one only when ω admits the required trivializing cochain.
- For ω=1, the module equivalence criterion reduces to conjugation of
  subgroups and cohomology classes of ψ. [Natale] Example 3.6 detects
  the missing inner-action cochain when ω is nontrivial.
- The braided pointed category on C₂ with q(1)=−1 is super vector spaces;
  its radical is all of C₂, but its nontrivial subgroup is not isotropic.
- TY(A,χ,τ) with |A| not a perfect square has nonintegral FPdim(m), so
  it cannot have a fibre functor to Vec. Its weak reconstruction remains
  available via its regular semisimple module category, using
  TensorFibreFunctorsAndReconstruction §§4.1–4.2.
- TY on C₂ has simples 1,a,m and m²=1+a: its FP dimensions are
  1,1,√2, not all integers. The two choices of τ are not identified.
- Vec_G and Rep(G) are group-theoretical and Morita equivalent; their
  centres agree although their tensor categories need not be equivalent.

## Scope and ownership

This roadmap owns concrete pointed/module classification, pre-metric
coordinates, TY constructions and module classification, and
group-theoretical bimodule presentations. Vec_G^ω's foundational carrier
and pivotal API remain in PivotalSpherical. General scalar cohomology,
projective representations, exact modules and Morita theory are consumed.
General fusion extension obstruction theory belongs to
FusionExtensionsAndBrauerPicard; general equivariantization belongs to
TensorGroupActionsAndEquivariantization. Higher-rank classification of
arbitrary fusion categories is outside this scope.

Sections 2.3–2.4 own braided pointed module coordinates and centre
realization. FusionExtensionsAndBrauerPicard §§1.7–1.10 own their
invertible-module restriction, Picard group law, boundary/action and
kernel/cokernel computation. Neither those consumers nor general
extension obstructions are inputs to the coordinate constructions here.

## Exact supplier contracts

### From PivotalSpherical and BraidedFusionAndModularData

Use Vec_G^ω, FP dimension, pivotal traces and braided nondegeneracy.
Layer 2 owns the abelian-cocycle/pre-metric coordinate classification and
its scalar realization; reuse the existing categorical centralizer APIs.

### From FiniteTensorAndExactModuleCategories and TensorMoritaAndCentres

Use FiniteTensorAndExactModuleCategories §§1.2, 3.1–3.2 for algebra
objects, internal Homs and semisimple reconstruction;
TensorMoritaAndCentres §§0.1–0.2, 2.2–3.2 for module-functor/bimodule
equivalence and tensor Morita witnesses in
Layers 1, 3 and 4. Apply the reversed-composition comparison explicitly.

### From CohomologyOfGroups and InductionRestriction

Use normalized scalar cocycles, trivializations, gauge and projective
representations/twisted group algebras. Their ordinary group algebra
results do not supply a coproduct on k^ψ[H] for general ψ.


### From NonsymmetricTannakaReconstruction and TensorFibreFunctorsAndReconstruction

Ordinary Hopf reconstruction consumes actual fibre functors from Layers
0, 3 and 4. TensorFibreFunctorsAndReconstruction §§4.1–4.2 supplies weak
reconstruction of the TY worked example through its regular semisimple
module category, after the fusion category has been constructed; neither recognition theorem is
used to assert existence of a fibre functor without an actual module.

### From Mathlib and Tau Ceti

Reuse Finite, Fintype, Finset, Finsupp, group/subgroup/quotient carriers,
Representation, group algebra, finite module, tensor and graded-category
interfaces. Scalar associators and algebra objects extend those carriers.

TensorMoritaAndCentres §1.3 supplies the two α-induction functors and their
natural transformations for a braided category acting on a finite exact
module. Section 2.3 computes their character constraints.

For §2.4 use Mathlib's [finite character duality][finite-duality], including
`CommGroup.forall_apply_eq_apply_iff` for separation,
`CommGroup.monoidHomMonoidHomEquiv` with
`CommGroup.apply_monoidHomMonoidHomEquiv` for biduality by evaluation,
`MonoidHom.domRestrict_surjective` for extension, and
`CommGroup.subgroupOrderIsoSubgroupMonoidHom` with
`CommGroup.card_domRestrictHom_ker` for annihilators. The [separably
closed field instance][closed-roots] supplies `HasEnoughRootsOfUnity` in characteristic
zero. Section 2.4 assembles the dual exact sequence and transpose API.

## References

- [EGNO] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*,
  AMS, 2015: Proposition 2.6.1, Theorem 7.12.16, Lemma 8.4.2,
  Theorems 8.4.9/8.4.12, Example 8.13.5, Example 8.23.7,
  Definition 9.7.1 and Examples 9.7.2/9.7.4;
  https://math.mit.edu/~etingof/EGNOcorr.pdf, p. 287 entries.
- [Natale] S. Natale, *On the equivalence of module categories over a
  group-theoretical fusion category*, SIGMA 13 (2017), 042,
  arXiv:1608.04435, Theorems 1.1–1.2 and Example 3.6.
- [TY] D. Tambara, S. Yamagami, *Tensor categories with fusion rules of
  self-duality for finite abelian groups*, J. Algebra 209 (1998),
  692–707, associator construction and classification.
- [MM] E. Meir, E. Musicantov, *Module categories over graded fusion
  categories*, J. Pure Appl. Algebra 216 (2012), 2449–2466,
  arXiv:1010.4333v2, using the second text (journal numbering) in
  the concatenated PDF: Theorems 1–3 and §§8–9, graded-module construction
  and TY module classification.
- [ENO] P. Etingof, D. Nikshych, V. Ostrik, *Fusion categories and homotopy
  theory*, Quantum Topol. 1 (2010), 209–273, arXiv:0909.3140, §9.2.

- [DN] A. Davydov, D. Nikshych, *The Picard crossed module of a braided
  tensor category*, Algebra & Number Theory 7 (2013), no. 6, 1365–1403,
  [doi:10.2140/ant.2013.7.1365](https://doi.org/10.2140/ant.2013.7.1365).
  Section and result numbers here follow
  [arXiv:1202.0061v1](https://arxiv.org/abs/1202.0061v1).

- [Siehler] J. Siehler, *Braided near-group categories*, arXiv:math/0011037,
  §2.2 for the TY associator table (braiding classification is not a target here).

[finite-duality]: https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/GroupTheory/FiniteAbelian/Duality.lean
[closed-roots]: https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/RingTheory/RootsOfUnity/AlgebraicallyClosed.lean
