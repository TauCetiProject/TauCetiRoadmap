# Roadmap: tensor endomorphism localizations

**Summary.** Let X be a nonzero object of a braided fusion category over
the complex numbers, with FPdim(X)² an integer. This roadmap constructs
a nonzero finite-dimensional vector space W and injective unital algebra
maps from End(Xⁿ) to End(Wⁿ), in every degree, compatible with tensor
products. Their normalized matrix traces equal the normalized
Frobenius–Perron traces. In particular, the image R of the braiding of
X with itself is an invertible Yang–Baxter operator. The local braid
representations on Wⁿ and the categorical braid representations on Xⁿ
have the same kernels in the complex braid-group algebras.

Writing FPdim(X)=a√s with a,s positive integers and s squarefree, the
construction gives dim(W)=a FPdim(⟨X⊗X̄⟩). It also determines the least
dimension obtainable by its regular-object method, without claiming a
minimum over all localizations. If the input category is unitary, the
construction preserves adjoints and R is unitary. X need not be simple.

FiniteTensorAndExactModuleCategories supplies the finite linear models,
duality and FP dimensions. BasedRingsAndFusionGradings supplies the
positive character and integral arithmetic. CategoricalOperatorAlgebras
supplies C*-categories and unitary tensor duality. The resulting
local-operator and kernel library is an input to braid-image questions;
localization does not itself imply finite braid images.

Layer 0 fixes operators, kernels, positive powers and dimension arithmetic.
Layer 1 constructs the auxiliary regular object and the intertwining
isomorphism. Layer 2 iterates that single isomorphism and proves tensor
and trace compatibility. Layer 3 constructs localizations and controls
their dimensions. Layer 4 gives the unitary realization.

## Conventions

Use Mathlib Category, Preadditive, Linear ℂ, MonoidalCategory,
BraidedCategory, rigid categories, Iso, biproducts, Karoubi, ModuleCat,
LinearMap, LinearEquiv, TensorProduct and AlgHom. Objects of C are not
vector spaces: K⊙U denotes the finite copower of U by a complex vector
space K. PivotalSpherical §6.5 supplies this finite copower and its
basis-independent comparison. Construct here only the additional tensor,
endomorphism-algebra and Hilbert-space comparisons used below.
All printed tensor formulas carry native associators and unitors.

Write Xⁿ=X⊗ⁿ, X⁰=1, and X̄ for a chosen left dual. Fusion means finite,
split semisimple, rigid, complex linear, with simple tensor unit.
d_U=FPdim(U)>0 for nonzero U; D_A=Σ_i d_i² is the FP dimension of
a fusion subcategory A. For u∈End(U), u_i is the induced operator on
Hom(i,U). Define Tr_FP,U(u)=Σ_i d_i Tr(u_i). This trace uses no pivotal
structure. An integral object means its FP dimension is an integer;
an integral category has integral simple-object dimensions.

Use `TauCeti.BraidGroup n` and its complex monoid algebra. Categorical
braid generators act by c_X,X on adjacent factors; local generators
act by R on adjacent factors of Wⁿ. Their kernels are kernels of the
linear algebra representations ℂ[Bₙ]→End, not just group kernels.
Degree zero is ℂ and its maps are the unit maps.

The operator R is a LinearEquiv on W⊗W. Adopt the Mathlib
[Yang–Baxter interface design](https://github.com/leanprover-community/mathlib4/blob/d5a9bc081af9d03c93256a937993e1224b38935a/Mathlib/LinearAlgebra/TensorProduct/YangBaxter.lean):
`LinearMap.YangBaxterEquation R.toLinearMap` uses `rTensorMid` and
`lTensorMid` with `TensorProduct.assoc`. These four names, including
`BraidedVectorSpace`, are proposed APIs for §0.1, absent from the pinned
Mathlib. The design does not require invertibility for a braided vector
space; require invertibility additionally here. Build this interface in
§0.1 with the cited shape.

Ordinary operator composition applies the rightmost operator first.
In native category notation f≫g applies f first. A localization is
actual W,R and the kernel identities, not a proof-valued name for
an unspecified construction. The vector-space dimension is an integer
and w=dim(W)>0.

## Layer 0: operators, traces and arithmetic

### 0.1 Yang–Baxter operators and braid-image kernels

Reuse the categorical tensor-power representation and structural
transport from BraidImageFiniteness §0.1. Build the local Bₙ
representation of an invertible Yang–Baxter operator,
including distant commutation, the adjacent braid relation, inverses and
tensor juxtaposition. Construct the linear extension ℂ[Bₙ]→End(Xⁿ)
of the supplied categorical representation. Define its image Aₙ as
an actual subalgebra of End(Xⁿ), and localization by equal algebra kernels
in every degree n≥1 (Galindo–Rowell–Ruan, Definition 2.1;
Galindo–Hong–Rowell, Definition 1.2).

Prove the quotient/image universal property: equality of the kernels
is equivalent to an injective unital algebra map Aₙ→End(Wⁿ)
intertwining every braid. Construct the map and inverse kernel
implications, with uniqueness. Prove juxtaposition compatibility of
these maps from their agreement on braid words and linear spans.
Provide transport under braided equivalences, conjugation on W and
changes of parenthesization. Do not require Aₙ=End(Xⁿ). This is the
quotient formulation of Galindo–Hong–Rowell, Proposition 4.12, also
explained after Galindo–Rowell–Ruan, Definition 2.1. The auxiliary
`image_factor_of_equal_kernel` in `Suggested.lean` records the
equal-kernel-to-faithful-image-map implication, not the localization
construction or the entire universal property.

*Needs:* BraidImageFiniteness §0.1; Mathlib TensorProduct, LinearEquiv,
AlgHom and monoid algebras; Tau Ceti braid groups and braided categories;
the upstream-shaped Yang–Baxter and local-representation APIs constructed here.

**Check.** For X=1, W=ℂ and R=1 give the augmentation quotient
in every degree. Equality of group kernels is insufficient: for B₂≃ℤ,
the characters σ↦ζ and σ↦ζ², with ζ a primitive cube root of unity,
both have group kernel 3ℤ. Their algebra kernels differ, since σ−ζ
vanishes in the first representation and not the second.

### 0.2 Positive-power generation, copowers and FP traces

Construct the fusion subcategory ⟨X⟩ and prove that each of its simples
occurs in a positive power of X. Include dual closure of the subcategory
of summands of finite sums of positive powers, so that this is not a
generation convention silently excluding duals (Galindo–Rowell–Ruan
§2.1; EGNO Corollary 4.11.4, p. 80). Use the finite copower K⊙U and its
basis-independent comparison from PivotalSpherical §6.5. Build its evaluation
maps and the additional tensor comparisons
U⊗(K⊙V)≃K⊙(U⊗V)≃(K⊙U)⊗V, together with the natural algebra identification
End(K⊙U)≃End(K)⊗End(U). For U nonzero, prove injectivity of T↦T⊙1_U
and of tensoring endomorphisms by 1_U.

Construct Tr_FP and its cyclicity, direct-sum and tensor identities,
independence of simple representatives and decompositions, positivity
on nonzero idempotents and normalized trace compatibility on End(Xⁿ).
Prove uniqueness of the family of normalized traces that is nonnegative
on idempotents and compatible with right tensoring
by 1_X. State this on the full endomorphism tower, and prove it by the
primitive fusion matrix and Perron character on the grading components.
For a periodic tensor generator, choose h with 1 a summand of Xʰ,
prove primitivity on the subcategory generated by Xʰ, and recover all
degrees by restriction from multiples of h. Do not assume the original
fusion matrix is primitive on the entire simple set. Deduce strict
positivity of the resulting FP trace on nonzero idempotents
(Galindo–Rowell–Ruan, Lemma 2.5).

*Needs:* PivotalSpherical §6.5;
FiniteTensorAndExactModuleCategories §§0.1–0.2, 0.5;
BasedRingsAndFusionGradings §§1.1–1.2, 3.1–3.2.

### 0.3 Integral summands and the regular category

Prove that every simple summand of an object of integer FP dimension
has integer FP dimension, using the algebraic-integer/Perron conjugate
argument of EGNO Lemma 3.5.6, p. 59. This is a fusion-ring lemma
belonging to BasedRingsAndFusionGradings, Layer 3: its proof is shared
with that layer’s square-class argument, rather than duplicated. Apply
it to tensor powers of X⊗X̄ (Galindo–Rowell–Ruan, Lemma 2.3):
if d_X²∈ℤ, then A=⟨X⊗X̄⟩ is integral. Use braiding to show that
T⊗T̄ occurs in a power of X⊗X̄ whenever T occurs in Xⁿ, hence every
simple of ⟨X⟩ has integer squared dimension and ⟨X⟩ is weakly integral.

For d_X=a√s construct the actual regular object
`H=⊕_{i∈Irr(A)} d_i i`. Prove `H⊗U≃d_U H≃U⊗H` for U∈A,
with multiplicities derived by rigidity and the positive character
(EGNO Proposition 3.3.6; Galindo–Rowell–Ruan §3.1).
Here d_U H denotes an integer number of copies, not real scalar
multiplication of an object. Prove D_A is a positive integer.

*Needs:* §0.2; BasedRingsAndFusionGradings §§1.2, 3.3;
Mathlib algebraic integers, rational squarefree factorization and
finite integer multiplicities.

## Layer 1: auxiliary objects and matrix blocks

### 1.1 The auxiliary regular object

Put N=H⊗X̄. Prove N⊗X≃a²s H. For every simple Y in N compute
[N:Y]=d_Y d_X and show that d_Y/√s is rational. Prove d_Y² is a
rational algebraic integer and hence integral; the denominator argument
with s squarefree shows d_Y/√s is an integer. Deduce that every
multiplicity in N is divisible by as.

Construct M by dividing those integer multiplicities, with as M≃N.
Prove M≠0, M⊗X≃aH and M⊗U≃d_U M for every U∈A.
Supply explicit isomorphisms from split decompositions and show how
different choices are related, rather than using literal equality of
objects. In particular, M need not be simple
(Galindo–Rowell–Ruan, Lemma 3.2).

*Needs:* §§0.2–0.3.

### 1.2 The local intertwining isomorphism

Set U=M⊗X and, for `i∈Irr(A)`, `K_i=Hom(i,U)` and `L_i=ℂ^{d_i}`.
Here every `d_i` is a positive integer and `dim K_i=a·d_i>0`, since
U≃aH. Put `W=⊕_{i∈Irr(A)} K_i⊗L_i` and define π:End(U)→End(W)
by `π(t)=⊕_{i∈Irr(A)} t_i⊗1_{L_i}`. Prove π is injective, unital
and an algebra map, and dim(W)=d_U=aD_A>0
(Galindo–Rowell–Ruan §3.2).

Choose η_i:L_i⊙M≃M⊗i using §1.1 and use the evaluation isomorphism
δ:⊕_i K_i⊙i≃U to construct η:W⊙M≃M⊗U. Prove
η⁻¹(1_M⊗t)η=π(t)⊙1_M for every t∈End(U). Develop the
copower/tensor naturality needed for this identity on all matrix blocks.
There are no zero K_i blocks for this index set. This identity, rather
than dimension equality alone, is the input to the all-degree
construction (Galindo–Rowell–Ruan, Lemma 3.3, equation (4)).

*Needs:* §§0.2, 1.1.

## Layer 2: the coherent endomorphism tower

### 2.1 Iteration and scalar factorization

Starting with α₀=1_M, iterate the single η on the last M factor to
construct `αₙ:Wⁿ⊙M≃M^{n+1}⊗Xⁿ`. Prove the block identity
`αₙ₊ₖ=(1_{M^k}⊗αₙ⊗1_{X^k})(1_{W^n}⊙αₖ)`, with the copower
commutations and associators inserted.

For u∈End(Xⁿ), prove that the conjugated operator
`αₙ⁻¹(1_{M^{n+1}}⊗u)αₙ` is uniquely `Φₙ(u)⊙1_M`.
It a priori lies in End(Wⁿ)⊗End(M), so scalar factorization on M
must be proved. Separate α₁=η, define
`βₙ=αₙ₋₁⊗1_X:W^{n−1}⊙U≃Mⁿ⊗Xⁿ`, and write
`βₙ⁻¹(1_{M^n}⊗u)βₙ=Σ_j b_j⊗t_j`.
Then construct Φₙ(u)=Σ_j b_j⊗π(t_j) and prove independence of
the chosen sum using §1.2. Prove Φₙ is an injective unital AlgHom
(Galindo–Rowell–Ruan, proof of Theorem 3.1, equations (5)–(6)).

*Needs:* §§0.2, 1.2.

### 2.2 Tensor compatibility and normalized trace

Use the block identity, not separate choices of αₙ, to prove
Φₙ₊ₖ(u⊗v)=Φₙ(u)⊗Φₖ(v) for all n,k≥0. Give the left/right
inclusion identities and all coherence comparisons. Use §0.2's
uniqueness to show
Tr(Φₙ(u))/wⁿ=Σ_i d_i Tr(u_i)/d_Xⁿ.
Prove the same statement on idempotents and finite matrices over the
tower. Record how choices of η and decompositions change the realization;
the existence and trace claims do not assert one canonical R
(Galindo–Rowell–Ruan, Theorem 3.1, equation (2) and Lemma 2.5).

*Needs:* §§0.2, 2.1.

## Layer 3: localizations and dimension controls

### 3.1 The local braid realization

Set R=Φ₂(c_X,X). Prove it is invertible, satisfies the native
Yang–Baxter equation and realizes every adjacent generator on Wⁿ.
Injectivity of Φₙ gives equal algebra kernels, hence a localization
of X with w=aD_A (Galindo–Rowell–Ruan, Theorem 3.1). Prove the
restriction to Aₙ realizes its actual image algebra even if the braid image does not span End(Xⁿ).

For each simple i occurring in Xⁿ, compute the multiplicity of the
simple End(Xⁿ)-module Hom(i,Xⁿ) in Wⁿ as wⁿ d_i/d_Xⁿ.
Show these expressions are positive integers by evaluating a minimal
idempotent of the matrix block. Distinguish these full-endomorphism
module multiplicities from the simple-module decomposition of Aₙ.

*Needs:* §§0.1, 2.1–2.2.

**Check.** For a pointed simple X the construction gives w=1 and a
scalar R equal to c_X,X. For the Ising simple of dimension √2,
A has dimension 2 and the method gives w=2. These checks require no
claim that the entire Ising category has an ordinary vector-space
fiber functor.

### 3.2 Least dimension within the regular-object construction

Write M=gM₀, where g is the gcd of its nonzero simple multiplicities.
Prove g divides a. Classify the nonzero P with P⊗X∈A and
P⊗U≃d_U P for every U∈A: they are precisely the positive integer
multiples of M₀. Construct their realizations by the same procedure
and prove the least resulting local-space dimension is (a/g)D_A.

Prove the classification by first showing P⊗X≃kH with k a positive
integer, then comparing the multiplicities of P⊗X⊗X̄ with N.
Use gcd primitivity to turn the resulting rational proportionality into
an integer. Do not claim this is the least dimension of every possible
Yang–Baxter localization (Galindo–Rowell–Ruan, Proposition 3.4,
equation (7)).

*Needs:* §§1.1–1.2, 2.1–2.2, 3.1.

## Layer 4: unitary realizations

### 4.1 Unitary local spaces and adjoint preservation

For a unitary fusion category, give K_i the inner product
p†q=⟨p,q⟩1_i and L_i its standard inner product. Prove the
evaluation map δ is unitary for orthonormal simple inclusions. Choose
each η_i unitary by polar decomposition, so η and every αₙ are
unitary (Galindo–Rowell–Ruan, Lemma 3.3 and Theorem 3.1).
Construct the finite copower Hilbert structure and prove
compatibility with orthogonal sums, tensor products and adjoints.

Deduce Φₙ(u†)=Φₙ(u)† and that R is unitary, using unitarity of
the braiding on a unitary fusion category. Consume from
CategoricalOperatorAlgebras, layer CA2, the theorem that every given braiding
of a unitary fusion category is unitary against the native C*-tensor
interfaces (Galindo, Theorem 3.2, with the corrected proof in
arXiv:1209.2022v3). The theorem is proved once in that analytic home;
this section applies it to the already constructed maps.
Transport the construction along a tensor equivalence
from a unitarizable input category, carrying the braiding explicitly.

*Needs:* §§1.2, 2.1–2.2, 3.1;
CategoricalOperatorAlgebras §§CA1a, CA2a;
Mathlib finite-dimensional inner-product spaces and polar decomposition.

## Scope and ownership

This roadmap owns the constructive sufficient localization theorem,
its full endomorphism-tower realization, kernel/image APIs, normalized
traces and the regular-method dimension controls. CategoricalOperatorAlgebras,
layer CA2, owns the braiding-unitarity theorem consumed by §4.1. PivotalSpherical
§6.5 owns finite copowers and their basis-independent comparison; this roadmap
owns the additional tensor, endomorphism and Hilbert comparisons needed by
the localization construction. It does not require
semisimplicity of the braid-image subalgebras.

BraidImageFiniteness owns the categorical braid representation and its
group-image transport; this roadmap reuses them and adds local operators
and algebra-image kernels. It and WeaklyGroupTheoreticalBraidImages retain
their finite-image results. The general localization necessity theorem,
accessible endomorphisms, relative abelian reconstruction and compact
braid-image recognition are distinct scopes. They are not inputs here.
The weak-integral property-F converse is an open question, not a target
asserting a known theorem. Nichols algebras, generalized localization
and physical implementations are outside this scope.

## Exact supplier contracts

### From BraidImageFiniteness

§0.1 supplies the categorical tensor-power braid representation,
structural conjugacy and its braided-functor transport. This roadmap
constructs its complex linear extension, algebra image, equal-kernel
localization and the local Yang–Baxter representation, and does not
consume the supplier's finite-group theorems.

### From FiniteTensorAndExactModuleCategories

§§0.1–0.2 supply finite split linear models, duality, exact tensoring,
finite-dimensional Hom and decomposition transport. §0.5 supplies
the positive FP character, duality, multiplicativity and regular-element
comparisons. This roadmap constructs the integral regular object and
the coherent local realization.

### From BasedRingsAndFusionGradings

§§1.1–1.2 supply Perron characters and algebraic-integer arithmetic;
§§3.1–3.2 supply grading components and universal grading for the
periodic trace argument. §3.3 supplies square classes. The integral
summand lemma belongs to the supplier’s Layer 3 and shares its proof
with the square-class argument; §0.3 gives its precise statement and
constructs the application to ⟨X⊗X̄⟩. Use one fusion-ring proof.

### From CategoricalOperatorAlgebras

CA1a supplies native C*-categories, dagger, positivity and unitary
arrows. CA2a supplies unitary tensor categories and duality. Layer CA2 supplies
unitarity of every given braiding on a unitary fusion category. Layer 4
constructs the finite-copower Hilbert comparisons, unitary η and the
adjoint-preserving tower maps, then consumes that theorem for the final braiding step.

### From PivotalSpherical

§6.5 supplies finite copowers and their basis-independent comparison. This
roadmap adds the evaluation and tensor comparisons, the endomorphism-algebra
identification, the injectivity statements and the Hilbert structures needed
by the coherent tower; it does not construct a second copower API.

### From Mathlib and Tau Ceti

Use tensor products, matrices, LinearEquiv, AlgHom ranges/kernels,
finite biproducts, simple families and the native braid presentation.
Adopt the Yang–Baxter interface design linked in the Conventions. Missing
shape-compatible operator and braid APIs are built in §0.1, not assumed to be supplied
by a future Mathlib merge. Tau Ceti's SplitK0, fusion matrices and
frobeniusPerronDim connect the categorical and based-ring carriers.

## References

- Etingof, Gelaki, Nikshych and Ostrik, *Tensor Categories*, AMS,
  Mathematical Surveys and Monographs 205, 2015: §§3.3, 3.5, 4.5,
  4.11, 4.14 and 9.6; Proposition 3.3.6 (regular element), Lemma 3.5.6,
  p. 59 (integral summands), Corollary 4.11.4, p. 80 (tensor
  subcategories), and Definition 9.6.1, p. 285 (integrality).
- Galindo, Rowell and Ruan, *A proof of the localization conjecture for
  braided fusion categories*, [arXiv:2611.27972v2](https://arxiv.org/abs/2611.27972v2),
  15 December 2026, an unrefereed preprint: Definition 2.1; §2.1;
  Lemmas 2.3 and 2.5; Lemmas 3.2 and 3.3; Theorem 3.1,
  equations (2), (5) and (6); Proposition 3.4, equation (7).
  Layers 1–3 specify independent implementations of its regular-object,
  intertwiner and coherent-tower arguments. Its arXiv distribution
  license is the perpetual non-exclusive license, not an open reuse
  license; no source code or prose from the preprint is incorporated.
- Galindo, Hong and Rowell, *Generalized and quasi-localizations of
  braid group representations*, International Mathematics Research
  Notices, 2013; source [arXiv:1105.5048v1](https://arxiv.org/abs/1105.5048v1),
  Definition 1.2 and Proposition 4.12.
- Galindo, *On braided and ribbon unitary fusion categories*, Canadian
  Mathematical Bulletin 57 (2014), 506–510, Theorem 3.2; use
  [arXiv:1209.2022v3](https://arxiv.org/abs/1209.2022v3),
  6 December 2024, for the corrected proof, which does not identify the
  unitary centre with the ordinary centre as equal subcategories.
