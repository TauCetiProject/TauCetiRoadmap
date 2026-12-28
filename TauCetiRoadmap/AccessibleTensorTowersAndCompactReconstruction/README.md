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

Letters are fixed once: B_n is the braid group and PB_n the pure braid
group; B_fin is the finite core of §5.3; T is the transparent retract
of §3.2 and D_tr the transparent full subcategory of §5.1; Λ is the
dual candidate of §4.3.

TensorEndomorphismLocalizations owns the braid-image algebras A_n, the
kernel/image form of a localization, positive-power generation, the
sufficient construction and positive-power FP trace theory.
BraidImageFiniteness owns the braid representations on tensor powers.
UniversalAbelianTensorFactorizations owns the free hull and Serre
realization. GeometricBraidedFunctorsAndSemisimplicity owns general
braid-image semisimplicity, including semisimplicity of A_n.
ModularSchurWeyl owns the place-permutation commutant and its rank.
OcneanuRigidity §§4.1, 9.1 own the central-coefficient vanishing, and
§9.2 owns finiteness of tensor-functor classes; CategoricalOperatorAlgebras CA2c–CA2d
own the analytic reconstruction interfaces. This roadmap owns the
accessible algebras, the corners and words, the graded Serre
realization and its finite core, the compact adjoints and the endpoints
of Layer 7.

The reconstructed integer-graded category D may have infinitely many
simple classes or nonzero degrees. Its separately constructed degree-zero
finite core B_fin is where FP trace uniqueness is applied. Neither a
faithful functor to M nor finite-dimensional Hom spaces proves B_fin
finite.

## Layer 0: braid towers and actual trace data

### 0.1 Linear image algebras and tensor juxtaposition

Take the braid representations on tensor powers, with their Artin
relations and reparenthesisation transports, from BraidImageFiniteness
§0.1, and the unital image algebras A_n inside M_n, the
localization/image-kernel equivalence, its Φ_n for n≥1 and the
juxtaposition compatibility of those maps, from
TensorEndomorphismLocalizations §0.1.

The targets here are the degree-zero conventions and the block
comparisons the tower needs. Fix A₀=A₁=ℂ as the unit degrees of the
tower, construct Φ₀ on the zero-degree algebra and prove it agrees with
the juxtaposition unit. Prove injectivity of M_n⊗M_m→M_(n+m) by simple
multiplicity-space decompositions and nonvanishing of tensor products.
Construct the actual inclusion maps A_n⊆M_n and the coherent block
juxtaposition of the tower, and prove compatibility with block braids
and with the two parenthesizations using the canonical tensor
constraints. Reducible Y is allowed; A₁ need not equal End(Y).

Source: [GRR] §4.1, opening paragraph (unit degrees and tensor-product
injectivity), and §4.2, opening paragraph (Φ₀).

*Needs:* BraidImageFiniteness §0.1; TensorEndomorphismLocalizations §0.1;
FiniteTensorAndExactModuleCategories §§0.1–0.2;
Mathlib algebra images, tensor products and monoidal coherence.

### 0.2 Isotypic projectors and positive-power trace uniqueness

For each actual finite simple splitting V=⊕_S V_S⊗S, construct
z_(V,S) by the sum of all inclusion/retraction pairs. Prove independence,
naturality, orthogonality and the identity sum. Define q_V by summing
over all transparent S; identify it with z_(V,1) only for centre Vec,
and with z_(V,1)+z_(V,f) for centre sVec. Give faithful multiplicity
modules for M_n. Take positive-power generation of ⟨Y⟩, the normalized
FP trace on the End(Yⁿ) tower and its uniqueness among compatible
normalized positive traces from TensorEndomorphismLocalizations §0.2,
and prove here the bounded return shifts: for each simple S of M the
set {n : Hom(S,Yⁿ)≠0} is nonempty and has bounded gaps, with a bound
c(S) depending only on S. More precisely, choose a_S with
S*⊆Y^(a_S), prove r_(n+a_S)≥dim Hom(S,Yⁿ), and deduce
dⁿ≤(Σ_S FPdim(S))·max_S r_(n+a_S); this is the inequality used by
§2.1's limsup argument. Matrix traces on individual blocks are ordinary traces.

Sources: [GRR] §2.1 (isotypic projectors), Definition 4.9 (q_V),
Proposition 4.5, display (10) (bounded return shifts), and Lemma 2.5
(the imported positive trace uniqueness).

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

Source: [GRR] Definition 4.1 and Proposition 4.2.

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

Source: [GRR] Proposition 4.3.

*Needs:* §§0.1, 1.1; Mathlib ordinary matrix trace, Kronecker products
and finite-dimensional rank of idempotents.

## Layer 2: semisimplicity, growth and transparent recovery

### 2.1 Full braid blocks and exponential growth

Take semisimplicity of A_n, its faithful semisimple module and its
matrix blocks with their central idempotents from
GeometricBraidedFunctorsAndSemisimplicity §4.1, which obtains them from
the pure-braid multiplicity modules by finite-index ascent, not from
A_n being a subalgebra of M_n; restrict them to the meridian groups by
InductionRestriction §5.2: these meridian subgroups are normal but need
not have finite index. For b_n the largest
dimension of a simple A_n-module and d=FPdim(Y), prove
lim b_n^(1/n)=d and lim(dim A_n)^(1/n)=d². The upper bounds are
b_n²≤dim A_n≤Σ_S(dim V_(n,S))²≤d^(2n).
For r_k=dim Hom(1,Y^k)>0, cable S_t on Hom(1,Y^k)^⊗t. Take the
place-permutation action on H^⊗t for an r-dimensional H, its
orbit-indicator commutant basis and the resulting rank
dim End_(S_t)(H^⊗t)=binomial(t+r²−1,r²−1) from ModularSchurWeyl
Layer 0 and `TauCeti.SchurAlgebra.finrank`, rewritten by
`Nat.multichoose_eq`. Prove here, for H^⊗t=⊕_j m_j U_j with pairwise
inequivalent simple S_t-modules, that Σ_j m_j² equals that rank, and
deduce max_j dim U_j ≥ r^t/binomial(t+r²−1,r²−1). At r=r_k this gives
b_(kt)≥r_k^t/binomial(t+r_k²−1,r_k²−1).
Use §0.2's bounded return shifts to prove the limsup r_n^(1/n)=d; pass
from subsequences to the full limits using monotonicity of b_n.

Source: [GRR] Lemma 4.4 and Proposition 4.5.

*Needs:* §§0.1–0.2; GeometricBraidedFunctorsAndSemisimplicity §§0.1, 3.3, 4.1;
InductionRestriction §5.2;
ModularSchurWeyl Layer 0; Tau Ceti `SchurAlgebra.finrank`;
Mathlib polynomial growth estimates and `Nat.multichoose_eq`.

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

Source: [GRR] Lemmas 4.6–4.8, Theorem 4.10 and Theorem 1.4.

*Needs:* §§0.2, 1.1, 2.1; BraidedFusionAndModularData §1.2;
Mathlib normal subgroup representation images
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

Source: [GRR] Proposition 2.2; EGNO Theorem 8.23.3 and Definition
8.23.4 (printed p. 250), Proposition 8.23.8 (printed p. 251), with
finite J and the fully faithful central Tannakian embedding. The
supplied quotient is the actual right Fun(J,ℂ)-module category,
and Q is its braided free-module functor.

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

Source: [GRR] Theorem 1.3 and §5.1.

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

Source: [GRR] Lemma 5.1.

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

Source: [GRR] Lemma 5.3.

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

Source: [GRR] Proposition 5.5.

*Needs:* §3.3; UniversalAbelianTensorFactorizations §§0.1–0.2, 1.1–1.2,
2.1–2.2, 3.1–3.3; Mathlib finite direct sums.

### 4.2 Positive rational rank on all reconstructed degrees

Under a localization let w=dim W>0. Build the faithful positive-corner
functor p↦im Θ_n(p), without a braiding assertion. At each fixed
degree use a common auxiliary e for a basis of E_n to show that this
functor and the total-multiplicity realization have the same Serre
kernel: both are faithful modules over a finite-dimensional semisimple
image algebra after adding e. Extend their stage functors through the
same abelian quotient. For a degree-ℓ object Q represented at stage t,
set ν(Q)=w^(−ℓ)w_T^(−t) dim Ω_(ℓ,t)(Q_t), w_T=dim ω₊(T)>0.
Prove exact stage comparisons, positivity on nonzero objects, additive
short-exact-sequence and multiplicative tensor laws, and independence
of presentation. Use the exact lifts of the stage inclusions from
UniversalAbelianTensorFactorizations §1.2 and the finitely presented
hulls of its §0.2, and prove here that every
object, morphism and isomorphism in a fixed-degree filtered quotient
is represented at a finite common stage. Transport inverse equations
to a later common stage. Under stabilization by T prove
dim Ω_(ℓ,t+1)(D_(t+1))=w_T dim Ω_(ℓ,t)(D_t), so that the
factor w_T^(−t) cancels; then compare arbitrary presentations through
a common stage. These comparisons are targets here, not Mathlib APIs.
Obtain ν:K₀(D)→ℚ with ν(1)=1 and
ν(ι(p))=w^(−n)rank Θ_n(p). Do not call D a fusion category.

Source: [GRR] Proposition 5.6.

*Needs:* §§1.2, 3.3, 4.1; UniversalAbelianTensorFactorizations §§0.2, 1.1–1.2, 2.1;
Mathlib finite-dimensional rank.

### 4.3 Rigidity by a constructed image, not an assumed dual

Construct Λ=S*⊗L^(k−1) in degree −1, with L the degree-one generator
of §4.1, realized as S*⊗Y^(k−1), and actual maps
α:1→L⊗Λ, β:Λ⊗L→1 from the positive corner inclusions/retractions
and S cups/caps. Compute the two zigzag composites after realization.
For the composite a on Λ, whose realization is JK with J:F(L)*→F(Λ)
monic and K:F(Λ)→F(L)* epic, take the abelian image I=im a in D.
Use exactness to identify F(I) with F(L)*, with image factorization
Λ→I→Λ realized by K and J. Factor the cup through the inclusion
and descend the cap through the quotient:
α=(1_L⊗i_I)α_I and β=β_I(p_I⊗1_L).
Verify their realized duality maps and both triangles by faithfulness.
The composite JK need not be idempotent. Only in the additional case
of [GRR] Remark 5.9, where KJ is invertible, may polynomial
interpolation replace the abelian image by an idempotent splitting.
Produce the
left dual using the given braiding. Prove closure of duals under finite
sums, retracts, kernels and cokernels using exactness and finite length
under the faithful realization. Obtain rigidity of D and F with its
actual dual comparisons. A free abelian tensor hull alone is insufficient.

Source: [GRR] Proposition 5.8.

*Needs:* §§3.2–3.3, 4.1; Mathlib images, exact rigid functors and idempotents.

## Layer 5: balanced objects and the finite core

### 5.1 Transparent internal Homs and coefficient enrichment

In the Vec/sVec centre case let D_tr⊆D be the full subcategory of
objects whose realization is transparent. Construct the right adjoint
K(U)=im q_(F(U)) to its inclusion and internal Homs
K_(V,U)=K(V⊗U*). Give the actual rigidity/enrichment adjunction,
its evaluation, composition and tensor mates. Use the exact symmetric
fiber functor F|D_tr to construct the coefficient Hopf algebra, or Hopf
superalgebra with parity, on realized word morphisms. Prove the
finite-generation reduction by bounded word length in M, including
dual coefficient spaces. Identify even coinvariants with F Hom_D(U,V)
on the actual maps. Odd composition/interchange has the Koszul sign;
it is not ordinary ungraded coaction.

Source: [GRR] Lemma 6.3.

*Needs:* §§0.2, 2.3, 4.1, 4.3; TannakianCategories §§1.2, 2.2, 4.4;
FiniteTensorAndExactModuleCategories §3.1.

### 5.2 Balanced Z and one copy per constituent

Construct the algebra A=K_(L,L), its commuting left/right actions and
Z=L*⊗_A L in D₀, with the actual coequalizer, evaluation and tensor
constraints. Compute F(Z) by balanced matrix units: repeated copies
of a simple constituent of Y contribute one copy of T_i*⊗T_i,
not the square of its multiplicity. In sVec take the free action of the
transparent fermion f on simple classes from FusionArithmeticAndLifting
§2.2, which proves [EGNO] Proposition 9.15.4(i) over an algebraically
closed field of characteristic zero without choosing a pivotal or
balanced structure.
Retain one representative for the relevant fermion orbits; give the
full balancing formula and its parity.
Prove evaluation descends nontrivially to Z→1 and that F(Z) generates
M_ad. For simple Y identify A with the unit by faithfulness and
Z=L*⊗L. Existence of the nonzero map does not yet prove it splits.

Source: [GRR] Lemma 6.1.

*Needs:* §§4.3, 5.1; FusionArithmeticAndLifting §2.2;
TensorMoritaAndCentres §0.1;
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
Davydov–Yetter 2-cocycle with central coefficient f, and take the
positive-degree cohomology vanishing from OcneanuRigidity §§3.1, 4.1
and 9.1. By §5.2, Hom(f⊗X,X)=0 on every simple X, hence the
degree-one cochain space Nat(f⊗id,id) is zero. Consequently every
2-cocycle is zero, before the balancing calculation. This uses the
specified central coefficients and the complex fusion hypotheses;
it does not consume §9.2's chosen-balanced-twist variant.
Prove that characters/odd distributions detect the
full coinvariant condition. Obtain
F Hom_D(U,V)=Hom_M(F(U),F(V))^Γ and coherent equivariant structures.
Embed the additive retract/tensor category B_fin=⟨1,Z,Z*⟩ fully
faithfully into (M_ad)^Γ. Prove B_fin fusion, semisimplicity and finite
simple classes; the nonzero Z→1 now splits. Do not infer finiteness
solely from F:D→M being faithful or dominant.

Source: [GRR] Lemma 6.4 and Proposition 6.5.

*Needs:* §§5.1–5.2; OcneanuRigidity §§3.1, 4.1, 9.1–9.2;
TensorGroupActionsAndEquivariantization §§0.1, 1.1;
TannakianCategories §§1.2, 4.4; Mathlib Hopf coefficient coalgebras.

### 5.4 Finite-core trace equality and numerical necessity

On End_(B_fin)(Zⁿ) build the normalized positive traces from ν and from
FPdim_M∘F, on the same finite simple decompositions. Prove their
compatibility, then use positive-power trace uniqueness and a projector
onto a unit summand of Z to deduce FPdim_M(F(Z))=ν(Z)∈ℚ.
Use §5.2's distinct-constituent/fermion-orbit formula to prove each
required squared simple FP dimension is integral: give the algebraic
integer and Galois absolute-value argument, not a numerical approximation.
Prove weak integrality of M and then of C using
FPdim(C)=|J|FPdim(M). This proof allows reducible generators and
has no assumption A_n=M_n.

Source: [GRR] Proposition 7.1 and Lemma 2.4.

*Needs:* §§0.2, 2.3, 4.2, 5.2–5.3;
BasedRingsAndFusionGradings §§3.1–3.3;
Mathlib algebraic integers and conjugate spectral bounds.

## Layer 6: adjoints and compact reconstruction

### 6.1 Accessible adjoints from inverse braids

Fix a unital intermediate tower A_n⊆Ã_n⊆M_n with Ã₀=ℂ and
Ã_n⊗Ã_m⊆Ã_(n+m). Assume each Ã_n is a finite-dimensional
C*-algebra, all original braids are unitary, and juxtaposition
preserves adjoints. On A_n the restriction is
(Σ a_βρ(β))†=Σ conjugate(a_β)ρ(β⁻¹); verify tensor compatibility
there by inverting juxtaposed braids. Define exactly
H_n={x∈M_n : x⊗e∈Ã_(n+m) for some m≥0 and 0≠e=e²∈Ã_m}.
Extend the adjoints uniquely to this accessible closure by factorization
(x⊗e)†=x†⊗e†, contracting a nonzero rigidity map against a
separating functional in the ambient category. No ambient positive
categorical trace is assumed. Prove conjugate linearity, involutivity,
reversed multiplication and tensor compatibility with a common e.
Replace e by the support projection of ee†; prove ep=p and embed
H_n by x↦x⊗p into the positive finite-dimensional corner.
Transport its C*-norm and prove independence. Extend to the finite
matrix corners and realize all original braids as unitary morphisms.
For Ã_n=A_n this gives H_n=E_n. It makes no uniqueness assertion
about an arbitrary admissible H_n from §3.1 or an arbitrary extension
to all of End(Yⁿ).

Source: [GRR] Proposition 8.3.

*Needs:* §§0.1, 1.1, 3.1; CategoricalOperatorAlgebras CA1a;
Mathlib finite-dimensional C*-algebras and support projections.

### 6.2 Positive rectangular norms and unitary duality

Assume throughout §§6.2–6.3 that every braid algebra A_n of Y carries
a C*-structure in which the braid generators are unitary, equivalently
that every Hom(S,Yⁿ) has a B_n-invariant positive-definite Hermitian
form, as in [GRR] Theorem 8.1. First prove the generator change of
[GRR] Lemma 8.2: choose split
inclusions of each dual simple into a positive power of Y. Bend them
to inject each simple multiplicity module into a unit-channel module,
cable each word of simples into a power of Y, and pull back invariant
forms for pure braids. Take orthogonal sums over words and average over
PB_n∖B_n, whose index is n!, to obtain braid-invariant forms for
V=⊕_i S_i, one copy of every simple of M. Put
e_i:V→V for its summand idempotents, e_word=⊗ e_i and
Ã_n=⟨im(ℂ[B_n]→End(Vⁿ)),e_word⟩. From a braid-invariant
Hermitian form obtain (v,w)₁=Σ_word(e_word v,e_word w).
The braids permute word projections, so this form is invariant and
all e_word are orthogonal. Verify juxtaposition on both sets of
generators and apply §6.1 to this Ã-tower.

Construct p=q_(V²)Σ_i e_i⊗e_(i*) in H₂. By §5.2 the fermion
does not occur in S_i⊗S_i*, so p selects exactly the unit isotypic
part; it is central and self-adjoint. Put P_i=(e_i⊗e_(i*))p and
Π=⊗_i P_i in H_h, h=2|I|. Each im P_i and im Π is a copy of 1.
Invert Π as in §3.3, with V,H in place of Y,E. For
n−ha=m−hc and t≥max(a,c), keep the actual rectangular corner
(1_(V^m)⊗Π^(t−c))H_N(1_(V^n)⊗Π^(t−a)),
N=n+h(t−a)=m+h(t−c). Its adjoint exchanges the two corners;
stabilization x_t↦x_t⊗Π is an injective *-homomorphism and isometric.
Use unitary block braids for the tensor comparisons. Prove complete
Hom norms, the C*-identity and monoidal adjoints, then take finite
sums and orthogonal subobjects.

For the summand L_i corresponding to S_i, let Q_i⊆L_i⊗L_(i*)
be selected by P_i. Since ⊗_i Q_i is inverted, Q_i is invertible.
Set R_i=L_(i*)⊗Q_i⁻¹ and construct the nonzero cup
v_i:1→L_i⊗R_i and cap u_i=v_i†c_(R_i,L_i). Their realizations
are nonzero scalar multiples of the simple duality maps. Rescale
the cap and verify both triangles by faithfulness. These duals and
the inverted Π generate a rigid C*-tensor category U with faithful
dominant braided realization F:U→M. This construction separates
the unit from f; it does not assume general transparent retracts
or the algebraic zigzag composites of §4.3 are orthogonal projections.

Source: [GRR] Lemmas 8.2 and 8.4 and Proposition 8.5.

*Needs:* §§0.2, 2.2–2.3, 3.3, 5.2, 6.1; InductionRestriction Layer 2;
CategoricalOperatorAlgebras CA1a, CA2a.

### 6.3 Recover all morphisms by the symmetric-kernel crossed product

Under §6.2's braid-invariant positive-form hypothesis, for U and F
constructed there prove normality: if a simple R has a unit
constituent in F(R), then F(R) is a sum of units. Use the monodromy
defect, bending, simplicity and splitting to show R is transparent.
Apply symmetric C*-category reconstruction to U′ and prove that an
odd simple cannot have an even unit constituent under F, using the
permutation-statistics relations. The kernel K therefore has an
ordinary Hilbert fiber functor F|K, with compact group G. Construct the
crossed product U⋊K and its dagger/norm and actual Hom contractions.
For CA2c's extension property fix the monoidal trivialization
F|K≅Hom_M(1,F(−))⊗1_M given by evaluation. Retain this chosen
trivialization in every factorization and comparison; dimensions alone
do not determine the extension. On a simple γ∈K send a pure tensor
u⊗v to F(u)(v⊗1), with the tensor constraints of F.
Apply CA2c's underlying complex-linear extension here: M has not yet
been given a C*-structure, so F is not assumed to be a unitary functor
into M. Its given braiding and naturality with v:1→F(γ) give
`c_(F(γ),F(ρ))(v⊗1)=1⊗v`, the mixed compatibility needed for the
tensor contraction ([GRR] Lemma 8.6, equation (18), pp. 36–37).
Prove its realization is full on maps from 1, then on every Hom by
rigidity. Take sums/retracts to obtain the full unitary realization of M
with the original braiding: first obtain the complex-linear braided
equivalence, then transport the dagger and Hom norms from U⋊K to M.
Return to C by coherent equivariantization;
unitarize the action and every tensorator by the compact/finite-group
comparison, rather than assume the original F is already full.

Source: [GRR] Lemma 8.6 and Theorem 8.1.

*Needs:* §§2.3, 6.2; CategoricalOperatorAlgebras CA2c, CA2d;
TensorGroupActionsAndEquivariantization §§0.1, 1.1, 2.2;
Mathlib finite-group averaging.

### 6.4 Compact images, cabling and invariant forms

For a tensor generator X≠0 prove equivalence of: unitarizability
of C=⟨X⟩; relative compactness of every B_n image in
End_C(Xⁿ)^×; relative compactness of every PB_n image on
Hom_C(1,Xⁿ). Prove the easy restrictions and the actual cabling
embedding of each simple multiplicity module into a sufficiently large
unit-channel pure-braid module, using §6.2's generator change,
dual-return degrees and finite-index ascent. For an H-invariant positive
Hermitian form b_H and H≤G of finite index, define
b(v,w)=∑_(r∈H\G)b_H(ρ(r)v,ρ(r)w), using right-coset representatives.
H-invariance removes dependence on representatives; right multiplication
r↦rg permutes H\G, proving G-invariance. Positivity follows from
the identity coset and positivity of every summand. Apply this to
H=PB_n≤B_n, whose index is n!, as in GRR Lemma 8.2 and
`TauCeti.BraidGroup.index_pureSubgroup`. Consume
InductionRestriction Layer 2's finite-coset carrier, without requiring
G finite or using a normalized sum over all of G.
For a compact closure K construct invariant
positive-definite Hermitian forms by normalized Haar integration
∫_K⟨gv,gw⟩₀ dg. Prove positivity, invariance and continuity, then
the inverse-braid C*-algebra condition and apply §§6.1–6.3.
Compactness is inside the invertible group, not merely bounded closure
in all endomorphisms. Every degree is quantified.

Source: [GRR] Lemma 8.2 and Corollary 8.10.

*Needs:* §§0.2, 6.1–6.3;
InductionRestriction Layer 2;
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

Source: [GRR] Theorems 1.1 and 1.2.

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

Source: [GRR] Corollary 8.7.

*Needs:* §§6.1–6.4, 7.1; TensorEndomorphismLocalizations §§3.1, 4.1;
CategoricalOperatorAlgebras CA2d.

### 7.3 Property F and weakly group-theoretical unitarity

If all braid representations of all objects have finite image,
construct invariant forms and prove unitarizability by §6.4, and obtain
the canonical positive pivotal structure of PivotalSpherical §6.3.
Derive weak integrality through §7.4: a finite subgroup is relatively
compact, and by §7.4 property F for C gives relatively compact braid
images in every scalar conjugate C^σ, which is that section's
hypothesis.
For a weakly group-theoretical fusion category C without a braiding,
take closure under centres from FusionArithmeticAndLifting §0.2
([EGNO] Proposition 9.8.4, p. 290), which owns the closure theorem.
Then apply the finite-image
theorem for weakly group-theoretical braided categories to Z(C),
unitarize that centre, and transport unitarity through the actual
regular-bimodule Morita witness and unitary module-category theorem.
Restrict from C⊠C^rev to C. Preserve the distinction between existence
of a unitary model and complete unitarity/uniqueness. Weak integrality
implying property F remains a conjecture, not an admitted theorem.

Sources: [GRR] Corollaries 8.8 and 8.9; Green–Nikshych,
arXiv:1911.02633v1, Theorem 7.2 (preprint pp. 16–17), including
its non-integral case. Consume this theorem from
WeaklyGroupTheoreticalBraidImages §§2.1–2.2, rather than rebuilding
the finite-image theorem here. The separate closure of the class
under centres remains FusionArithmeticAndLifting §0.2.

*Needs:* §§6.4, 7.4; WeaklyGroupTheoreticalBraidImages §§2.1–2.2;
FusionArithmeticAndLifting §0.2;
CategoricalOperatorAlgebras CA2a, CA2d;
TensorMoritaAndCentres §§1.1, 2.2, 3.1;
PivotalSpherical §6.3; Mathlib finite-group averaging.

### 7.4 Galois-compact weak integrality with all conjugates

For σ∈Aut(ℂ), define C^σ to be the model obtained by applying σ
entrywise to the extracted F- and R-symbols of C, using
PresentationsOfMonoidalCategories §§0.2, 1.3, 2.2–2.3 and 4.1–4.2.
Prove that scalar conjugation carries the braid image of
every object of C in every degree onto the braid image of the
corresponding object of C^σ, so that a finite image stays finite and
property F for C gives relatively compact braid images in every C^σ.
If every conjugate C^σ has relatively compact braid
images in every degree, prove all C^σ unitarizable and hence
pseudo-unitary. Compare σ(dim C)=dim C^σ=FPdim C using the
same fusion rules and conjugated squared norms. Deduce that dim C
is fixed by every field automorphism, hence is a rational algebraic
integer and an integer; conclude weak integrality. Compact images
for one chosen complex embedding alone do not imply this all-conjugate
hypothesis or braid-image finiteness.

Source: [GRR] Remark 8.11.

*Needs:* §6.4; CategoricalOperatorAlgebras CA2a;
PresentationsOfMonoidalCategories §§0.2, 1.3, 2.2–2.3, 4.1–4.2;
PivotalSpherical §§6.1–6.3;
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
- The commutant rank of §2.1 at r=1 is binomial(t,0)=1 for every t.
  At r=2, t=2 it is binomial(5,3)=10, matching 3²+1² for the
  S₂-multiplicities 3 and 1 of H^⊗2=Sym²⊕Λ². At r=2, t=3 it is
  binomial(6,3)=20, matching 4²+2² for the multiplicities 4 and 2 of
  the trivial and standard S₃-modules; there the image of ℂ[S₃] has
  dimension 1+4=5, which is not its commutant, and
  max_j dim U_j=2≥2³/20.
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

- [GRR] Galindo, Rowell, Ruan,
  [*A proof of the localization conjecture for braided fusion categories*](https://arxiv.org/abs/2611.27972v2),
  version 2. Each section above carries its locator in that version.
- Godfard, arXiv:2507.06318v2, Theorem 1.1; Rowell–Wang,
  *Localization of unitary braid group representations*, Theorem 4.5.
- The exact abelian factorization and finite-stage comparisons used
  here are located in [GRR] Propositions 5.5–5.6; their general
  interface is owned by UniversalAbelianTensorFactorizations.
- ENO, *On fusion categories*, Theorem 2.31; EGNO §§3.5, 4.14,
  7.9, 7.13, 8.23, 9.4–9.5 and 9.8.
- [EGNO] Etingof, Gelaki, Nikshych, Ostrik, *Tensor Categories*, AMS 205
  (2015), equation (8.30), Lemma 8.10.5, Proposition 9.8.4 (p. 290)
  and Proposition 9.15.4(i) (p. 318), for the twist-free fermion input.
- Müger, *Galois theory for braided tensor categories and the modular closure*,
  arXiv:math/9812040v3, Definition 3.1, equations (3.4)–(3.7)
  (preprint p. 11), Lemma 3.10 (pp. 20–21), Definitions 3.11–3.12
  and Theorem 3.13 (pp. 21–22), for CA2c's actual crossed product
  and completion; Proposition 3.14 (pp. 22–23) gives choice
  independence. These are construction results, not the derived
  mixed-compatible extension property; §6 (p. 36) explicitly leaves
  a universal characterization of the modular closure open.
  [GRR] Lemma 8.6 gives the explicit consumer map.
- Galindo, *On braided and ribbon unitary fusion categories*,
  arXiv:1209.2022v3, Theorem 3.2 (preprint p. 4);
  Carpi–Gaudio–Giorgetti–Hillier, *Haploid algebras in C*-tensor
  categories and the Schellekens list*, arXiv:2211.12790v3,
  Corollary 3.8 (p. 15), for the initial module model;
  Galindo–Hong–Rowell, *Generalized and quasi-localizations of braid
  group representations*, arXiv:1105.5048v1, Theorem 5.3
  (pp. 17–18), for the dual after that model. These inputs are
  consumed through CategoricalOperatorAlgebras CA2d; Theorem 5.20
  (p. 23) is the stronger complete-unitarity result and is not needed
  for the unitarizability conclusion here.
- J. Green, D. Nikshych,
  [*On the braid group representations coming from weakly group-theoretical fusion categories*](https://arxiv.org/abs/1911.02633v1),
  Theorem 7.2 (preprint pp. 16–17).
