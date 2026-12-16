# Accessible tensor towers and compact reconstruction

## Summary

Construct enough morphisms from the braid-image algebras of an arbitrary
nonzero object in a complex braided fusion category to prove localization
necessity and compact reconstruction. A localization implies weak
integrality of the generated category; for a simple object, combine this
with the constructive sufficient theorem to obtain localization iff
FPdim(X)²∈ℤ. Independently of localization, relatively compact braid
images of a tensor generator characterize unitarizability. Include the
unitary-localization criterion and property F's necessary consequences.
The weak-integral property-F converse is not a conclusion.

The main source is Galindo–Rowell–Ruan, *A proof of the localization
conjecture for braided fusion categories*, arXiv:2611.27972v2, §§2–8.
Build actual image algebras, accessible morphisms, corners, exact
realizations, adjoints and finite cores. Replacing braid-image algebras
by full tensor-power endomorphism algebras changes the theorem.

## Conventions and ownership

Work over ℂ with split finite simple families, finite-dimensional Hom
spaces, bilinear tensor, rigid duals and a simple unit. No pivotal,
spherical or unitary structure is assumed for the first five layers.
Let M=⟨Y⟩ for Y≠0 and set Y⁰=1, M_n=End_M(Y^⊗n),
A_n=im(ℂ[B_n]→M_n), A₀=A₁=ℂ. Write q_V for the projector
onto the entire transparent part of V, not one selected unit copy.
Use actual finite sums of all simple isotypic components.

A localization consists of nonzero finite-dimensional W and an
invertible Yang–Baxter operator R on W⊗W, with equal kernels of the
two linear ℂ[B_n] representations in every degree. Its image-algebra
embeddings Φ_n preserve juxtaposition, because the same R gives
all degrees. Equality of group kernels alone does not express this.
The original localization need not be unitary.

Transparent means belonging to the Müger centre. After maximal central
Tannakian de-equivariantization the centre is Vec or sVec. In sVec
keep the central fermion f, even morphisms, signed symmetry and odd
coefficient directions. Reverse tensor products, duals and actions have
explicit coherence maps. All matrix-corner indices and word degrees
remain part of the definitions.

TensorEndomorphismLocalizations owns the sufficient construction and
positive-power FP trace theory. UniversalAbelianTensorFactorizations
owns the free hull and Serre realization. GeometricBraidedFunctorsAndSemisimplicity
owns general braid-image semisimplicity. SchurWeyl §8.4, OcneanuRigidity
§9.2 and CategoricalOperatorAlgebras CA2c–CA2d supply the missing
commutant bound, finite tensor-functor and analytic reconstruction
interfaces in the same PR. This roadmap owns the complete consumer.

The reconstructed integer-graded category D may have infinitely many
simple classes or nonzero degrees. Its separately constructed degree-zero
finite core B is where FP trace uniqueness is applied. Neither a
faithful functor to M nor finite-dimensional Hom spaces proves B finite.

### Supplier publication status

This specification was checked against roadmap main
15084650b35ddc2e12d94804032ddfcc1f7ac7a4. Its proposed suppliers are
roadmap targets, not completed Lean implementations:

| Supplier | Ownership and publication |
| --- | --- |
| TensorEndomorphismLocalizations | Sufficient construction and positive traces, [PR #6764](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6764) |
| UniversalAbelianTensorFactorizations | Free hull and Serre tensor lifting, [PR #6766](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6766) |
| GeometricBraidedFunctorsAndSemisimplicity | Pure/full braid semisimplicity, [PR #6773](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6773) |
| InductionRestriction §5.4 | Finite-index and normal-subgroup transport, [PR #6769](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6769) |
| WeaklyGroupTheoreticalBraidImages | Actual all-object finite images, [PR #6700](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6700) |
| BasedRingsAndFusionGradings | Square dimensions and weak integrality, [PR #6418](https://github.com/TauCetiProject/TauCetiRoadmap/pull/6418) |
| SchurWeyl §8.4, OcneanuRigidity §9.2, CategoricalOperatorAlgebras CA2c–CA2d | New supplier sections in this PR |

The source proof and the newly added analytic suppliers still require
mathematical review. The matrix prototypes in `Suggested.lean` are
admitted interface targets; they do not assert a formalized proof of
the localization conjecture or compact reconstruction.

## Layer 0: braid towers and actual trace data

### 0.1 Linear image algebras and tensor juxtaposition

Construct the braid representations on tensor powers and the unital
complex image algebras A_n inside M_n, with actual inclusion maps,
unit degrees and coherent block juxtaposition. Prove injectivity of
M_n⊗M_m→M_(n+m) by simple multiplicity-space decompositions and
nonvanishing of tensor products. Give the localization/image-kernel
equivalence and its Φ_n, including n=0. Prove compatibility with
block braids and the two parenthesizations using the canonical tensor
constraints. Reducible Y is allowed; A₁ need not equal End(Y).

*Needs:* TensorEndomorphismLocalizations §0.1;
FiniteTensorAndExactModuleCategories §§0.1–0.2;
Mathlib algebra images, tensor products and monoidal coherence.

### 0.2 Isotypic projectors and positive-power trace uniqueness

For each actual finite simple splitting V=⊕_S V_S⊗S, construct
z_(V,S) by the sum of all inclusion/retraction pairs. Prove independence,
naturality, orthogonality and the identity sum. Define q_V by summing
over all transparent S; identify it with z_(V,1) only for centre Vec,
and with z_(V,1)+z_(V,f) for centre sVec. Give faithful multiplicity
modules for M_n and prove positive-power generation, with bounded
return shifts for every simple. Reuse the normalized FP trace on the
actual End(Yⁿ) tower and its uniqueness among compatible normalized
positive traces. Matrix traces on individual blocks are ordinary traces.

*Needs:* §0.1; TensorEndomorphismLocalizations §0.2;
FiniteTensorAndExactModuleCategories §0.5;
Mathlib finite bases, finite sums and finite-dimensional linear maps.

## Layer 1: accessible endomorphisms and localization extension

### 1.1 The accessible algebra, common denominators and cancellation

Define E_n⊆M_n by x∈E_n iff x⊗e∈A_(n+m) for some m≥0
and nonzero idempotent e∈A_m. Build it as an actual unital subalgebra.
For any finite family in possibly different degrees construct one
common nonzero auxiliary idempotent by tensoring and block permutation.
Prove scalar, addition and multiplication closure, A_n⊆E_n,
juxtaposition E_n⊗E_m⊆E_(n+m), and independence of parenthesization.
If x⊗p∈E_(n+m) for a nonzero accessible idempotent p∈E_m,
prove x∈E_n by composing its auxiliary idempotents. Derive faithful
tensor cancellation. This construction and its closure laws require no
localization or initial ribbon structure.

*Needs:* §0.1; Mathlib subalgebras, idempotents and block permutations.

### 1.2 Unique ordinary-partial-trace extension

For a localization extend Φ_n uniquely to injective unital algebra
maps Θ_n:E_n→End(Wⁿ), preserving juxtaposition. For x⊗e∈A_(n+m),
set Θ_n(x)=(id⊗Tr)(Φ_(n+m)(x⊗e))/Tr(Φ_m(e)).
Prove that a nonzero idempotent matrix has positive integral rank and
its ordinary complex trace equals that rank, so the denominator is
nonzero. Compare two choices using
Φ(f⊗x)⊗Φ(e)=Φ(f)⊗Φ(x⊗e), then close each outer block.
Prove the factorization Φ(x⊗e)=Θ_n(x)⊗Φ(e), independence,
linearity, multiplication, unit, faithfulness and tensor compatibility.
Give the same entrywise maps on finite matrix algebras over E_n.
Do not divide by a categorical trace, which need not be positive.

*Needs:* §§0.1, 1.1; Mathlib ordinary matrix trace, Kronecker products
and finite-dimensional rank of idempotents.

## Layer 2: semisimplicity, growth and transparent recovery

### 2.1 Full braid blocks and exponential growth

Apply the general geometric theorem to every pure-braid multiplicity
module, then finite-index ascent to B_n and normal-subgroup restriction
to the meridian groups. Prove A_n semisimple via a faithful direct sum
of these modules, not by being a subalgebra of M_n. For b_n the largest
dimension of a simple A_n-module and d=FPdim(Y), prove
lim b_n^(1/n)=d and lim(dim A_n)^(1/n)=d². The upper bounds are
b_n²≤dim A_n≤Σ_S(dim V_(n,S))²≤d^(2n).
For r_k=dim Hom(1,Y^k)>0, cable S_t on Hom(1,Y^k)^⊗t and
use the actual SchurWeyl commutant polynomial to prove
b_(kt)≥r_k^t/binomial(t+r_k²−1,r_k²−1).
Prove bounded return shifts and the limsup r_n^(1/n)=d; pass from
subsequences to the full limits using monotonicity of b_n.

*Needs:* §§0.1–0.2; GeometricBraidedFunctorsAndSemisimplicity §§0.1, 3.3, 4.1;
InductionRestriction §5.4;
SchurWeyl §8.4; Mathlib polynomial growth estimates.

### 2.2 Meridian decay and one common central idempotent

Define the colored meridian normal subgroup N_m⊲PB_(m+1) and its
fixed subobjects K_m(S) in S⊗Y^m for each actual simple S.
Prove K_m(S)=S⊗Y^m for transparent S. For nontransparent S,
build the strict contraction estimate from monodromy, finite simple
splittings and the semisimple normal-subgroup actions. Compare its
exponential decay to §2.1's maximal-block growth and construct a
single nonzero central idempotent e∈A_m excluding every nontransparent
fixed block. Realize the trivial N_m-block by a∈ℂ[N_m] and prove
(1_V⊗e)ρ_V(a)=q_V⊗e for every V by naturality on all simple
inclusions. Cable the V strand to Y^k to obtain q_k⊗e∈A_(k+m)
for every k, so q_k∈E_k with the same e. All contractions are open
strand composites; no Kirby colour or pivotal trace is assumed.

*Needs:* §§0.2, 1.1, 2.1; Mathlib normal subgroup representation images
and finite semisimple block idempotents.

### 2.3 Central de-equivariantization and preserved braid kernels

For C=⟨X⟩ choose its maximal central Tannakian subcategory Rep(J)
and construct Q:C→M=C_J. Prove M has centre Vec or sVec,
Q(X)=Y≠0 generates it and FPdim(C)=|J|FPdim(M).
Construct the coherent faithful braided realization and prove that
the linear braid-image kernels, their juxtaposition and every given
localization are preserved. A faithful tensor functor does not identify
the full End(Xⁿ) with End(Q(X)ⁿ). Prove the corresponding compact
braid-algebra input transport, with actual multiplicity spaces and
unitary-representation forms, before the analytic reconstruction.

*Needs:* §0.1; TensorGroupActionsAndEquivariantization §§1.1, 2.1–2.2, 3.2;
TannakianCategories §4.4; BraidedFusionAndModularData §1.2;
FiniteTensorAndExactModuleCategories §0.5.

## Layer 3: corners, transparent denominators and words

### 3.1 Abstract admissible towers and the positive corner category

For A_n⊆H_n⊆M_n assume juxtaposition, q_n∈H_n and cancellation
against every nonzero H_m-idempotent with transparent image. State
these as explicit algebra/inclusion equations. Construct the additive
Karoubi category P₊ with formal degrees n≥0, no maps between distinct
degrees and Hom(p,q)=q Mat_(c×b)(H_n)p for idempotent matrices
p,q. Composition is multiplication; tensor is coherent block
juxtaposition. Build the faithful braided realization p↦im(p) in M,
and compress q_n to every corner. Verify these hypotheses for H_n=E_n
using §§1.1 and 2.2, independently of localization.

*Needs:* §§0.1, 1.1, 2.2; Mathlib additive Karoubi completion and matrices.

### 3.2 Transparent dual denominators and actual cups/caps

Choose k so every simple constituent of Y* occurs in Y^(k−1), and
put S=(Y^k,q_k), with nonzero unit summand. In the symmetric centre
construct a nonzero retract T of S^a such that T⊗S* is represented
by a positive corner in degree k(a−1). Use the first vanishing
permutation relation and a nonzero predecessor, proving the relevant
factorial-versus-matrix dimension bound, to build T and the actual
coevaluation/evaluation composites. Prove they lie in the prescribed
corners and satisfy the two triangles after faithful realization.
Construct independent permutations of the S* factors and T factors
on every required tensor power. Treat signed super permutations and
the possible zero parity dimension without replacing ordinary dimension
by a superdimension denominator.

*Needs:* §§0.2, 3.1; TannakianCategories §4.4;
Mathlib finite permutation algebras and factorial growth.

### 3.3 Rectangular words and stabilization-independent morphisms

Let v be a word with h copies of Y and r copies of S*, of degree
ℓ=h−kr. For t≥r construct ξ_(v,t):|v|⊗T^t≃C_t(v),
where C_t(v)=Y^h⊗(S*⊗T)^r⊗T^(t−r), a positive corner of
degree ℓ+kat. For equal degrees define actual morphisms u by
ξ_(v′,t)(u⊗1_(T^t))ξ_(v,t)⁻¹ lying in the prescribed corner;
give zero maps between distinct degrees. Prove independence of t
using nonzero transparent cancellation, finite linear closure, identities
and vertical composition. For tensor products reorder the two T lists
by explicit transparent braids and prove super interchange, associativity,
units and both braiding hexagons. Take the additive Karoubi envelope P
and build its faithful braided realization extending P₊. Lift all q_V
and the cups/caps of S, preserving every copy of a transparent simple.

*Needs:* §§3.1–3.2; Mathlib integer degrees and monoidal coherence.

## Layer 4: abelian reconstruction, local rank and rigidity

### 4.1 The actual Serre factorization and integer grading

Form D=Ab(P)/ker(F_P⁰) using the canonical free abelian hull of
the actual faithful realization. Construct its faithful exact F:D→M,
biexact tensor, braided coherence and simple unit. Prove
D=⊕_(ℓ∈ℤ)D_ℓ by finite-support degree decomposition of both the
free hull and Serre kernel. Lift the natural transparent projector and
prove generation by images of P under finite sums, kernels and
cokernels. Construct the generating object L with F(L)=Y. This step
does not yet give rigidity, finiteness or fullness of F.

*Needs:* §3.3; UniversalAbelianTensorFactorizations §§0.1–0.2, 1.1–1.2,
2.1–2.2, 3.1–3.3; Mathlib finite direct sums.

### 4.2 Positive rational rank on all reconstructed degrees

Under a localization let w=dim W>0. Build the faithful positive-corner
functor p↦im Θ_n(p), without a braiding assertion. At each fixed
degree use a common auxiliary e for a basis of E_n to show that this
functor and the total-multiplicity realization have the same Serre
kernel: both are faithful modules over a finite-dimensional semisimple
image algebra after adding e. Extend their stage functors through the
same abelian quotient. For a degree-ℓ object represented at stage t,
set ν(D)=w^(−ℓ)w_T^(−t) dim Ω_(ℓ,t)(D_t), w_T=dim ω₊(T)>0.
Prove exact stage comparisons, positivity on nonzero objects, additive
short-exact-sequence and multiplicative tensor laws, and independence
of presentation. Obtain ν:K₀(D)→ℚ with ν(1)=1 and
ν(ι(p))=w^(−n)rank Θ_n(p). Do not call D a fusion category.

*Needs:* §§1.2, 3.3, 4.1; UniversalAbelianTensorFactorizations §§1.1, 2.1;
Mathlib finite-dimensional rank and filtered presentation comparisons.

### 4.3 Rigidity by a constructed image, not an assumed dual

Construct B=S*⊗Y^(k−1) in degree −1 and actual maps
α:1→L⊗B, β:B⊗L→1 from the positive corner inclusions/retractions
and S cups/caps. Compute the two zigzag composites after realization.
For the possibly nonidentity composite p on B, construct its image in
D, split its induced idempotent and prove it is the right dual of L,
with the evaluation and coevaluation through that image. Produce the
left dual using the given braiding. Prove closure of duals under finite
sums, retracts, kernels and cokernels using exactness and finite length
under the faithful realization. Obtain rigidity of D and F with its
actual dual comparisons. A free abelian tensor hull alone is insufficient.

*Needs:* §§3.2–3.3, 4.1; Mathlib images, exact rigid functors and idempotents.

## Layer 5: balanced objects and the finite core

### 5.1 Transparent internal Homs and coefficient enrichment

In the Vec/sVec centre case let T⊆D be the full subcategory of
objects whose realization is transparent. Construct the right adjoint
K(U)=im q_(F(U)) to its inclusion and internal Homs
K_(V,U)=K(V⊗U*). Give the actual rigidity/enrichment adjunction,
its evaluation, composition and tensor mates. Use the exact symmetric
fiber functor F|T to construct the coefficient Hopf algebra, or Hopf
superalgebra with parity, on realized word morphisms. Prove the
finite-generation reduction by bounded word length in M, including
dual coefficient spaces. Identify even coinvariants with F Hom_D(U,V)
on the actual maps. Odd composition/interchange has the Koszul sign;
it is not ordinary ungraded coaction.

*Needs:* §§0.2, 2.3, 4.1, 4.3; TannakianCategories §§1.2, 2.2, 4.4;
FiniteTensorAndExactModuleCategories §3.1.

### 5.2 Balanced Z and one copy per constituent

Construct the algebra A=K_(L,L), its commuting left/right actions and
Z=L*⊗_A L in D₀, with the actual coequalizer, evaluation and tensor
constraints. Compute F(Z) by balanced matrix units: repeated copies
of a simple constituent of Y contribute one copy of T_i*⊗T_i,
not the square of its multiplicity. In sVec prove the transparent
fermion acts freely on simples and retain one representative for the
relevant fermion orbits; give the full balancing formula and its parity.
Prove evaluation descends nontrivially to Z→1 and that F(Z) generates
M_ad. For simple Y identify A with the unit by faithfulness and
Z=L*⊗L. Existence of the nonzero map does not yet prove it splits.

*Needs:* §§4.3, 5.1; TensorMoritaAndCentres §0.1;
Mathlib relative algebra tensor products and finite matrix units.

### 5.3 Finite invariant Hom model and equivariantization embedding

For words in Z,Z* prove the coefficient action factors through one
finite group Γ. A character whose tensor autoequivalence of M is
isomorphic to the identity acts trivially on these Hom spaces: use the
balancing map π₀ and the formula
η_(F(Z))π₀=π₀(g*⁻¹⊗g)=π₀ to eliminate the comparison ambiguity.
Use finite π₀ Aut_⊗(M), and prove odd primitive derivations act
trivially on the balanced words in the super case, with their actual
Leibniz signs. Identify their tensor defect as the identity functor's
Davydov–Yetter 2-cocycle with central coefficient f; use coefficient
vanishing and Nat(f⊗id,id)=0 before the balancing calculation.
Prove that characters/odd distributions detect the
full coinvariant condition. Obtain
F Hom_D(U,V)=Hom_M(F(U),F(V))^Γ and coherent equivariant structures.
Embed the additive retract/tensor category B=⟨1,Z,Z*⟩ fully
faithfully into (M_ad)^Γ. Prove B fusion, semisimplicity and finite
simple classes; the nonzero Z→1 now splits. Do not infer finiteness
solely from F:D→M being faithful or dominant.

*Needs:* §§5.1–5.2; OcneanuRigidity §9.2;
TensorGroupActionsAndEquivariantization §§0.1, 1.1;
TannakianCategories §§1.2, 4.4; Mathlib Hopf coefficient coalgebras.

### 5.4 Finite-core trace equality and numerical necessity

On End_B(Zⁿ) build the normalized positive traces from ν and from
FPdim_M∘F, on the same finite simple decompositions. Prove their
compatibility, then use positive-power trace uniqueness and a projector
onto a unit summand of Z to deduce FPdim_M(F(Z))=ν(Z)∈ℚ.
Use §5.2's distinct-constituent/fermion-orbit formula to prove each
required squared simple FP dimension is integral: give the algebraic
integer and Galois absolute-value argument, not a numerical approximation.
Prove weak integrality of M and then of C using
FPdim(C)=|J|FPdim(M). This proof allows reducible generators and
has no assumption A_n=M_n.

*Needs:* §§0.2, 2.3, 4.2, 5.2–5.3;
BasedRingsAndFusionGradings §§3.1–3.3;
Mathlib algebraic integers and conjugate spectral bounds.

## Layer 6: adjoints and compact reconstruction

### 6.1 Accessible adjoints from inverse braids

Assume each braid algebra has a finite-dimensional C*-structure
with (Σ a_βρ(β))†=Σ conjugate(a_β)ρ(β⁻¹).
Prove juxtaposition preserves this adjoint. Extend it uniquely to
accessible H_n by factorization
(x⊗e)†=x†⊗e†, contracting a nonzero rigidity map against a
separating functional in the ambient category. No ambient positive
categorical trace is assumed. Prove conjugate linearity, involutivity,
reversed multiplication and tensor compatibility with a common e.
Replace e by the support projection of ee†; prove ep=p and embed
H_n by x↦x⊗p into the positive finite-dimensional corner.
Transport its C*-norm and prove independence. Extend to the finite
matrix corners and realize all original braids as unitary morphisms.

*Needs:* §§0.1, 1.1, 3.1; CategoricalOperatorAlgebras CA1a;
Mathlib finite-dimensional C*-algebras and support projections.

### 6.2 Positive rectangular norms and unitary duality

Repeat the transparent-denominator construction with orthogonal
projections, and equip rectangular word Hom spaces with adjoints by
conjugating their same-stage corner representatives. Stabilization
tensors with a nonzero orthogonal projection and hence is isometric.
Prove complete finite-dimensional Hom norms, the C*-identity, positive
composition, monoidal adjoints and unitary braiding. Construct the actual
dual of the generator as a positive image/retract using the open cup/cap
composites. Give a rigid C*-tensor category U with faithful dominant
braided realization F:U→M. Positive forms chosen independently on
End(Yⁿ) do not establish these tensor and rectangular comparisons.

*Needs:* §§3.2–3.3, 4.3, 6.1; CategoricalOperatorAlgebras CA1a, CA2a.

### 6.3 Recover all morphisms by the symmetric-kernel crossed product

For U and F in §6.2 prove normality: if a simple R has a unit
constituent in F(R), then F(R) is a sum of units. Use the monodromy
defect, bending, simplicity and splitting to show R is transparent.
Apply symmetric C*-category reconstruction to U′ and prove that an
odd simple cannot have an even unit constituent under F, using the
permutation-statistics relations. The kernel K therefore has an
ordinary Hilbert fiber functor, with compact group G. Construct the
crossed product U⋊K and its dagger/norm and actual Hom contractions.
Prove its realization is full on maps from 1, then on every Hom by
rigidity. Take sums/retracts to obtain the full unitary realization of M
with the original braiding. Return to C by coherent equivariantization;
unitarize the action and every tensorator by the compact/finite-group
comparison, rather than assume the original F is already full.

*Needs:* §§2.3, 6.2; CategoricalOperatorAlgebras CA2c, CA2d;
TensorGroupActionsAndEquivariantization §§0.1, 1.1, 2.2;
Mathlib finite-group averaging.

### 6.4 Compact images, cabling and invariant forms

For a tensor generator X≠0 prove equivalence of: unitarizability
of C=⟨X⟩; relative compactness of every B_n image in
End_C(Xⁿ)^×; relative compactness of every PB_n image on
Hom_C(1,Xⁿ). Prove the easy restrictions and the actual cabling
embedding of each simple multiplicity module into a sufficiently large
unit-channel pure-braid module, including dual-return degrees and
finite-index ascent. For a compact closure K construct invariant
positive-definite Hermitian forms by normalized Haar integration
∫_K⟨gv,gw⟩₀ dg. Prove positivity, invariance and continuity, then
the inverse-braid C*-algebra condition and apply §§6.1–6.3.
Compactness is inside the invertible group, not merely bounded closure
in all endomorphisms. Every degree is quantified.

*Needs:* §§0.2, 6.1–6.3;
InductionRestriction §5.4;
CategoricalOperatorAlgebras CA2a, CA2d;
Mathlib compact group closures, Haar probability and finite-dimensional forms.

## Layer 7: full theorem endpoints and applications

### 7.1 Arbitrary-object necessity and the simple localization equivalence

For every nonzero X in a complex braided fusion category, a
localization of its linear braid representations implies ⟨X⟩ is weakly
integral by the complete accessible/finite-core construction. For
simple X, combine this with the constructive sufficient theorem to
prove localization iff FPdim(X)²∈ℤ, and in a unitary category the
same iff for unitary localization. State the actual W,R and all
linear-kernel equations in the existence conclusion. No sufficient
criterion for every reducible X is inferred from weak integrality.

*Needs:* §§1.2, 2.1–2.3, 3.1–3.3, 4.1–4.3, 5.1–5.4;
TensorEndomorphismLocalizations §§3.1, 4.1;
BasedRingsAndFusionGradings §§3.1–3.3.

### 7.2 Unitarization and unitary-localization criterion

For simple X in an arbitrary complex braided fusion category prove
existence of a unitary localization iff FPdim(X)²∈ℤ and ⟨X⟩ is
unitarizable. A given unitary localization supplies inverse-braid
adjoints; the converse transports the constructive sufficient model
through the unitary equivalence. The new local R may differ from a
prescribed nonunitary localization. For any nonzero X with a unitary
localization prove unitarizability of its generated category, with
actual coherent tensor equivalence and original braiding.

*Needs:* §§6.1–6.4, 7.1; TensorEndomorphismLocalizations §§3.1, 4.1;
CategoricalOperatorAlgebras CA2d.

### 7.3 Property F and weakly group-theoretical unitarity

If all braid representations of all objects have finite image,
construct invariant forms and prove unitarizability by §6.4. Obtain the
canonical positive pivotal structure and verify Li–Ruan's positivity
on every nonzero object of C′∩C_ad before deriving weak integrality.
For a weakly group-theoretical fusion category without a braiding,
apply the existing finite-image theorem to its Drinfeld centre,
unitarize that centre, and transport unitarity through the actual
regular-bimodule Morita witness and unitary module-category theorem.
Restrict from C⊠C^rev to C. Preserve the distinction between existence
of a unitary model and complete unitarity/uniqueness. Weak integrality
implying property F remains a conjecture, not an admitted theorem.

*Needs:* §6.4; WeaklyGroupTheoreticalBraidImages §§2.1–2.2;
CategoricalOperatorAlgebras CA2a, CA2d;
TensorMoritaAndCentres §§1.1, 2.2, 3.1;
PivotalSpherical §§6.2, 10.1; Mathlib finite-group averaging.

### 7.4 Galois-compact weak integrality with all conjugates

Construct finite coefficient models and scalar-conjugate braided
categories. If every conjugate C^σ has relatively compact braid
images in every degree, prove all C^σ unitarizable and hence
pseudo-unitary. Compare σ(dim C)=dim C^σ=FPdim C using the
same fusion rules and conjugated squared norms. Deduce that dim C
is fixed by every field automorphism, hence is a rational algebraic
integer and an integer; conclude weak integrality. Compact images
for one chosen complex embedding alone do not imply this all-conjugate
hypothesis or braid-image finiteness.

*Needs:* §6.4; PivotalSpherical §§6.1–6.2;
Mathlib scalar extension, algebraic integers and field automorphisms.

## Checks

- For Y=1⊕U with U nontransparent, each braid fixes the diagonal
  one-U inclusion and the all-unit inclusion, while q_k acts by 0
  and 1 respectively. Construct these actual maps and prove q_k∉A_k.
  It belongs to E_k only after the common auxiliary-idempotent theorem.
- A₁=ℂ for reducible Y; the full End(Y) generally has more blocks.
  The general-object theorem retains that difference.
- Ordinary rank of a nonzero matrix idempotent is positive even when
  it is not self-adjoint; a categorical or super trace can vanish.
- For r=1 the Schur commutant polynomial is 1; for r=2,t=2 it is
  binomial(5,3)=10, with tensor decomposition multiplicities 3 and 1.
- Repeated constituents of Y are counted once after balancing, and
  the super case uses free fermion orbits rather than duplicated labels.
- D can have infinitely many degrees; the finite Γ-equivariant core
  construction supplies the actual finite simple family used by traces.
- The prescribed nonunitary R is not silently made unitary. The
  unitary-localization theorem constructs a model after tensor transport.
- sVec keeps its fermion, signed permutation statistics and even
  coinvariants. The symmetric-kernel crossed product uses ordinary
  Hilbert fibers only after the bosonic kernel is proved.

## References

- Galindo–Rowell–Ruan,
  [*A proof of the localization conjecture for braided fusion categories*](https://arxiv.org/abs/2611.27972v2),
  `prop:tower`, `prop:trace`,
  `prop:growth`, `thm:accessible-center`, `thm:reconstruction`,
  `prop:general-relative-abelian`, `prop:general-rational-dimension`,
  `prop:general-rigidity`, `lem:balanced`, `prop:finite-core`,
  `prop:trace-equality`, `thm:compact`, `cor:compact-images`,
  `cor:local-unitary`, `cor:compact-F` and `cor:compact-wgt`.
- Godfard, arXiv:2507.06318v2, Theorem 1.1; Rowell–Wang,
  *Localization of unitary braid group representations*, Theorem 4.5.
- Terenzi, arXiv:2401.13583, exact abelian factorization and multilinear
  tensor lifting; Deligne, *Catégories tannakiennes*, Theorem 8.17 and §8.19.
- ENO, *On fusion categories*, Theorem 2.31; EGNO §§3.5, 4.14,
  7.9, 7.13, 8.23, 9.4–9.5 and 9.8.
- Doplicher–Roberts, *A new duality theory for compact groups*, §7;
  Müger, *Galois theory for braided tensor categories and the modular closure*.
- Galindo, *On braided and ribbon unitary fusion categories*, Theorem 3.2;
  Carpi–Gaudio–Giorgetti–Hillier, Corollary 3.8;
  Galindo–Hong–Rowell, Theorems 5.3 and 5.20.
- Li–Ruan, arXiv:2611.06505, Theorem 1.1 with its positive pivotal
  hypothesis; Green–Nikshych, finite-image theorem for weakly
  group-theoretical braided fusion categories, Theorem 7.2.
