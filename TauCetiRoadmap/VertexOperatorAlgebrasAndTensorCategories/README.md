# Roadmap: vertex operator algebras and their tensor categories

**Summary.** Build the representation theory of complex vertex operator algebras:
conformal and graded modules, contragredients and intertwining operators, Zhu algebras
and their representation correspondence, ordinary and logarithmic tensor products,
and the analytic transport and coherence that make these into tensor categories.

The ordinary endpoint is Huang's modular tensor-category theorem. Its hypotheses are
a simple complex VOA V with V_n=0 for n<0 and V_0=ℂ1, an isomorphism V′≅V of
V-modules, complete reducibility of every ℕ-gradable weak V-module, and finite
dimension of V/C₂(V). Construct the tensor product on ordinary modules, its braiding
and twist, contragredient rigidity, and the nondegenerate modular structure. The
finite simple family, finite fusion rules and analytic constructions are conclusions
to prove, not extra assumptions.

The logarithmic endpoint includes both the general HLZ construction under its full
strong-grading, closure and analytic hypotheses, and the actual braided tensor
category of all grading-restricted generalized modules of a C₂-cofinite,
nonnegatively graded complex VOA. Prove the required finite-generation, closure and
analytic suppliers. The latter construction is not conditional on having already
chosen tensor products, or on ordinary semisimplicity or positive conformal weights.

AffineLieAlgebras supplies canonical formal vertex algebras, field identities and
Fock/affine consumers. RepresentationTheory supplies Lie, enveloping and PBW theory.
ModularFormsPartII and the complex-analysis/ODE library supply the scalar analytic
infrastructure for genus-one functions. Mathlib category theory and PivotalSpherical
supply categorical structures. This roadmap builds the VOA-specific actions,
intertwiners, tensor constructions and comparison proofs between those suppliers.

Layers 0–1 build objects, modules and formal intertwiners; Layers 2–4 build Zhu
theory, induction and finite representation theory. Layer 5 builds genus-one
modularity and the rational-weight supplier. Layers 6–7 construct ordinary and
logarithmic products; Layers 8–9 prove analytic transport and braided coherence;
Layer 10 constructs Huang's modular tensor category. Independent branches use
their stated suppliers rather than waiting for the entire development.

**Authorship and sources.** Jin-Cheng Guu (@jcguu95) selected the scope,
continuing the sol 6.1-assisted roadmap project. Codex assisted drafting
and source review. The mathematics comes from the cited public papers and
textbooks; the Lean_VOA repositories below provide implementation material.

## Conventions

- The main VOA theory is over ℂ. Generic field, Fock and PBW suppliers retain their own
  ring/field hypotheses. Write Y(u,z)=Σ_n u_(n)z^(−n−1) and L(n)=ω_(n+1).
  All actions retain vacuum, translation, truncation and full Jacobi identities.
- General conformal VOAs have finite-dimensional integer weight pieces and grading
  bounded below. Nonnegative grading and CFT type are separate properties. V_0=ℂ1
  alone does not assert a nonzero vacuum; simple targets include nontriviality.
- Ordinary weights may be complex. Generalized weight spaces are the actual maximal
  generalized eigenspaces of L(0), not ordinary eigenspaces with another name.
  Distinguish per-coset lower truncation, a global lower bound on real parts, and
  support in one h+ℕ. Prove finite-coset and lower-bound comparisons when used.
- An admissible module has an ℕ-level internal grading, distinct from conformal
  eigenweights; finite pieces and scalar L(0) action are not part of that definition.
  Every reducibility predicate states its module and submodule classes explicitly.
- C₂(V)=spanℂ{u_(−2)v | u,v∈V}, using all states. Its Poisson quotient is not the
  higher Zhu algebra A₂(V). Positive-weight-only presentations require an equality
  proof before substitution, especially when V_0 is larger than ℂ1.
- Contragredients use restricted duals with the actual opposite-coordinate action.
  Self-duality means a V-module isomorphism. Invariant forms and that isomorphism
  are related by a theorem, not identified by terminology.
- For genus one, q=exp(2πiτ), the trace shift is L(0)−c/24, the square coordinate is
  e^z−1 and the square conformal vector is ω−(c/24)1. Keep the q^h prefactor for complex
  weights. The normalized derivative is (2πi)⁻¹d/dτ and the Serre derivative is
  qd/dq−kE₂/12.
- P(z) constructions specify z≠0, log branches, path homotopy classes, completed
  evaluations and generalized-weight projections. Keep every log power.
- Use canonical linear maps, submodules, quotients, direct sums, power series and
  category structures. Source reindexings and equivalences are proved on those
  carriers. A broader statement than a source theorem requires its own proof.

## Layer 0: conformal VOA foundations

**Needs:** AffineLieAlgebras' formal VA, Borcherds and reconstruction theory;
Mathlib linear algebra.

### 0.1

On the same formal VA carrier, construct conformal VOA data: ω, central charge,
all Virasoro relations, finite-dimensional integer weight pieces, internal
decomposition, grading bounded below, scalar L(0) action and the mode-degree laws.
Prove L(−1)=translation and its equivalence with the state-derivative law, reusing
native translation covariance. Supply extensionality and zero/negative-degree APIs.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 0.2

Separate general graded, nonnegatively graded, CFT-type and simple VOAs. Build
their forgetful maps and basic grading/translation/vacuum theory. State the precise
specialization at each subsequent theorem.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 0.2a Canonical conformal VOA data

On the canonical formal VA carrier of 0.1, prove the equivalence between
conformal VOA data and an integer-graded conformal vertex algebra with finite-
dimensional actual grading pieces, scalar L(0) action, all mode-degree laws
and one uniform integer lower bound. Preserve the vacuum, every integer
state product, translation, conformal vector, central charge and grading
submodules. The CFT specialization adds V_n=0 for n<0 and V_0=ℂ1;
nonzero vacuum is a separate hypothesis wherever needed.

Prove the field dictionary `mode(Y(u)) n=coeff(−n−1)(Y(u))`, its compatibility
with the canonical Laurent/field representation and the full all-state Jacobi
identity. The mutually inverse structure maps commute with the forgetful maps.
A conformal field datum lacking finite pieces or a uniform lower bound needs
both as explicit additional hypotheses; locality/creation data without
translation covariance additionally need the full covariance/Jacobi comparison.
Integer grading and finite pieces do not alone supply conformal data. Super
or complex-weight analogues retain their own parity and grading hypotheses.

For the finite-Laurent part of this field comparison, use the ordinary
coefficient family f:ℤ→M and the existing scoped AddMonoidAlgebra action
from `Mathlib.Algebra.MonoidAlgebra.PointwiseSMul`. Under Ring R,
AddCommGroup M and Module R M, take g:LaurentPolynomial R and reuse Tau Ceti's
existing scalar `LaurentPolynomial.derivative`. Prove, for every n:ℤ,

`(n+1:ℤ) • (g • f)(n+1) = (LaurentPolynomial.derivative g • f)n
  + (g • (fun i:ℤ => (i+1:ℤ) • f(i+1)))n`,

and its residue consequence

`(g • (fun i:ℤ => (i+1:ℤ) • f(i+1)))(−1)
  = −(LaurentPolynomial.derivative g • f)(−1)`.

Expand the existing finite coefficient formula and reindex its derivative
sum on all integers. The derivative support is contained in the translated
support of g; equality is unnecessary for constants or torsion-killed
coefficients. Only canonical integer scalars commute with the coefficient
action. No characteristic-zero, lower-bound, support condition on f, or
polynomial-action Module instance is required. No unconditional
R-linear-in-f bundle is asserted over noncommutative R.

Over ℂ, identify each finite scalar family with its Laurent polynomial,
and conversely recover the finite coefficient family of every Laurent
polynomial. Use `Finsupp.ofSupportFinite_coe` and the finite-support finsum
identity to identify original lpSMul with this action at every coefficient,
original deriv with the coefficient expression above, and original res
with evaluation at −1. Transport through the j=−n−1 field dictionary.
The generic Ring R law needs its independent finite-sum proof, rather
than a deduction from the complex specialization. This supplier proves
neither operator translation nor all-state Jacobi; Layer 2.1a's infinite
negative-binomial finite-contribution argument remains separate.

Dependency direction: existing scalar Laurent derivative and scoped
coefficient action → these two all-integer laws → the complete complex
lpSMul/deriv/res dictionary → the formal-field comparison. Reuse existing
carriers and scalar calculus.

Keep state differentiation `Y(Tu)=∂Y(u)` separate from operator translation
`[T,Y(u)]=∂Y(u)`. Vacuum, creation, regularity and all-state locality together
with the first law do not supply the second. For example, on ℂ[X] put
`D(p)=coeff(p,1)·X²` and let `Y(p,z)` multiply by `p+zD(p)`. Here D²=0 and D(1)=0,
all fields commute, and state differentiation and creation hold at every
coefficient. However `[D,Y(X)_(−1)]X=−X³`, while `(∂Y(X))_(−1)X=X³`.
For a source without a conformal state, require operator translation explicitly
or prove it from a specified stronger source contract before asserting the
formal-VA comparison and full Jacobi. For conformal data, retain the actual
zero-mode identity T=ω_(0), the state-derivative law `Y(ω_(0)u)=∂Y(u)`,
creation and all-state locality when deriving
operator translation; the weakened nonconformal contract is not substituted.

For the formal forgetful comparison, reuse the existing
`TauCeti.FormalVertexAxioms.Hom` from `TauCeti/Algebra/Vertex/Hom.lean`.
Prove that source complex-linear maps preserving the vacuum and every
exponent coefficient are in bijection with these native Hom objects:
`f(coeff_j(Y_A(a)) b)=coeff_j(Y_B(f(a))) f(b)` for all states a,b and all j∈ℤ,
with native mode n corresponding to j=−n−1. Both inverse maps keep the
same linear map; prove identity and composition compatibility as actual
Hom equalities. Reuse `Hom.map_translation` to preserve the intrinsic
translation operator. For the full conformal/graded comparison restrict
the maps to those preserving the specified conformal vector and grading;
a formal-VA Hom alone does not supply those additional properties.

For the two-variable formal-calculus comparison, reuse the canonical
formal-distribution carrier with coefficient c(p,q) at z^(−p−1)w^(−q−1).
For exponent-indexed families define, as comparison notation,
T₁ a(q)=a(−q−1) and T₂ f(p,q)=f(−p−1,−q−1). Prove these full coefficient
involutions conjugate multiplication by the difference of the two variables
and all its natural powers, including zero, with no sign reversal.

For every j∈ℕ and p,q∈ℤ, prove the ordinary/divided-power delta identity

`T₂(deltaDeriv j a)(p,q) = (j!:ℤ) • deltaTerm j (T₁ a)(p,q)`,

where the source ordinary derivative has coefficient
`(∏ i<j, (−m−1−i:ℤ)) • a(m+n+1+j)` at exponents m,n, and the native
term is `choose(p,j) • (T₁ a)(p+q−j)`. Preserve negative integer upper
indices. Identify the raw source recovered coefficient, evaluation at
first exponent −1 after j difference multiplications, by

`T₁(cCoeff j f) = residue ((mulSub^j)(T₂ f))`.

The raw cCoeff has no inverse factorial. Over a complex module, prove the
complete normalized expansion for every N∈ℕ:

`mulBySubPow N f = 0 →
  f = Σ_(j<N) deltaDeriv j ((j!:ℂ)⁻¹ • cCoeff j f)`.

For arbitrary coefficient families a,b and every N, prove equality of the
two finite ordinary-delta expansions iff a(j)=b(j) for every j<N. Prove
raw recovery of the j-th term as `(j!:ℤ) • a(j)` for j<N. Retain the
nonzero factorial and integer/complex scalar-action hypotheses used to
invert this factor; the native divided-power expansion and recovery
use only additive-group coefficients. Transport the complete native
expansion, residue-recovery and uniqueness APIs, including the empty N=0
sum. A finite prefix of coefficient equalities does not replace these
full-family statements.

For native complex fields A,B, compare their exponent coefficient families
by a(m)=A[[−m−1]] and b(n)=B[[−n−1]]. Retain pointwise lower truncation:
for each input vector v there is J such that a(m)v=0 for every m<J;
a cutoff uniform over all v is not required. Identify the reindexed source
commutator with the native commutatorDistribution at every pair of integer
modes. For every N∈ℕ, prove source difference-power annihilation iff native
IsLocalOfOrder of the same N; taking the existential quantifier gives the
complete mutual-locality comparison. Apply the normalized finite delta
expansion above to these actual field commutators, with the same raw
recovered coefficient and all integer mode identities, including N=0.

For a fixed scalar ε∈ℂ, the same distribution comparison and expansion
apply to A[[p]]B[[q]]−ε·B[[q]]A[[p]], with no ε≠0 or ε=±1 restriction.
This algebraic parameter does not itself introduce parity or a super-VA
structure. Compare the source two-variable normal-ordered family with
`if p<0 then A[[p]]B[[q]] else B[[q]]A[[p]]` at every p,q∈ℤ; p=0 is in
the reversed-product branch. The variables remain independent. Reuse the
native normalOrder field producer, normalOrderCoeff_apply and ncoeff_normalOrder.
For every n∈ℤ and every input vector v, prove its complete source dictionary:

`(normalOrder A B)[[n]]v
  = Σᶠ_(i∈ℕ) normalOrdered(a,b)(i,−n−i−1)v
    + Σᶠ_(i∈ℕ) normalOrdered(a,b)(−i−1,i−n)v`.

Prove finite support of both vector-valued summand families from the original
pointwise field truncation; finite support as endomorphism families is not
required. Use the existing native field construction and its lower-truncation
and bilinearity APIs. An arbitrary two-variable family does not acquire a
well-defined diagonal convolution without these finite-contribution proofs.

Compare the source uniform lower truncation `∃B, ∀m n, n<B → f(m,n)=0`
with the native condition that, for every m,n∈ℤ and N∈ℕ, there is K∈ℕ such
that `c(m+N−j,n+j)=0` for every natural j with K≤j. A source bound B supplies
the native tail bound −B on every antidiagonal after T₂.
Prove this implication and transport the all-N cancellation conclusion
under the original uniform source hypothesis and power annihilation.
The bare antidiagonal-tail condition need not imply uniform truncation;
this distinction concerns the support classes before imposing annihilation.

On the same native carrier, define substitution z=x+w by the total
coefficient formula `Σᶠ_(k∈ℕ) (−1)^k choose(p,k) • c(p−k,q+k)`.
Prove the complete exponent/mode substitution dictionary for all integers
p,q, identifying the source's integer-indexed binomial sum with the natural
sum, including its zero branch at negative lower indices. Prove additivity
under finite support of both weighted input families. Prove multiplication
by (z−w)^N becomes the coefficient shift p↦p+N for every N∈ℕ, using only
finite support of the final diagonal family c(p+N−k,q+k); derive this
support from the relevant eventual-zero bound. A total finsum alone does
not give unrestricted additivity. Reuse the existing canonical distribution,
residue, binomial/Pascal and finite-support APIs.

*Needs:* 0.1–0.2; AffineLieAlgebras' canonical all-state formal VA and
translation contracts; exact linear/field/grade comparison; Tau Ceti canonical
formal distributions, delta expansion, residue recovery, coefficientwise
vertex-operator locality and normal-order field producers; Tau Ceti
`LaurentPolynomial.derivative`; Mathlib's scoped convolution action of `R[ℤ]`
on `ℤ → M`, generalized integer binomial coefficients and finite-support sums.

### 0.3

Supply actual grading for canonical Heisenberg/Fock and affine vacuum
constructions, including zero spaces and degenerate forms. Conformal/Sugawara
extensions state their noncritical-level, nonzero-level or nondegeneracy hypotheses;
all-level grading does not assert an all-level conformal extension.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 0.3a Affine vacuum comparison

Compare the cyclic affine induced vacuum for the κ-central extension
with central generator acting by k and the canonical A6.2 vacuum for the
kκ-extension with central generator acting by 1, on their actual induced
module carriers. Construct mutually inverse maps
preserving the vacuum and every loop mode, with common central term
m k κ(x,y) δ_(m+n,0). Use the induced-module universal properties and PBW,
not division by k or an invertible central-generator rescaling. Extend
polynomial loop actions to completed positive loops by smoothness, proving
that each action on a fixed state is a finite sum and respects brackets.
Preserve the internal grading, finite pieces, negative-degree vanishing and
vacuum line. Compare all state fields and translation using A6.1's
uniqueness wherever the source supplies a full reconstruction. The canonical all-level reconstruction stays with A6.1–A6.2; its
comparison with a divided conformal field construction is restricted to
k+h≠0. Keep
k=0 and the zero Lie algebra in the underlying vacuum/grading comparison.

For the conformal branch, fix a finite-dimensional complex Lie
algebra, invariant form, finite basis with dual family, and explicit adjoint
Casimir identity Σ_a [x_a,[x^a,x]]=2h x. Nondegeneracy alone does not supply
that identity or identify h with a normalized dual Coxeter number. Under
k+h≠0 transport ω, c=k dim(g)/(k+h), every Virasoro mode and L(−1), and prove
that L(0) is the negative affine degree operator on the same grading.
Prove basis independence and the compatible form rescaling
(κ,k,h)↦(sκ,k/s,h/s) for s≠0, retaining the same kκ, conformal vector and
central charge. The generic affine construction and critical undivided
Sugawara state stay with A6.2; a total inverse at k=−h is not its conformal
extension. On a nonzero degree-one current state the zero divided candidate
fails the required L(0) grading law. The original degenerate-form Fock and
all-level branches of 0.3 remain separate from these conformal hypotheses.

*Needs:* 0.2a–0.3; AffineLieAlgebras A6.1–A6.2 and its actual PBW/vacuum
suppliers; canonical smooth actions, linear maps and grading. Maintained
AffineGeneral LieData, Currents, Grading, Assembly, SugawaraEnergy and
Virasoro at the recorded source pin provide proof provenance for these
comparisons, not a second supplier or completed native transport.

### 0.3b

Compare the canonical uncharged Fock carrier of A7.1 with the concrete
polynomial oscillator model. For finite-dimensional complex H, a chosen
basis b and any symmetric B, identify Sym(⊕_(n>0) H t^(−n)) with the polynomial
ring on variables X(i,a), i≥0, deg X(i,a)=i+1, preserving the vacuum and each
graded piece. Transport creation and contraction through the actual Gram
matrix of B. The normalized scalar-Gram oscillator model has B=kδ; identify it
with the general Fock carrier only under the explicit basis/form equality
B(x,y)=kΣ_a b(x)_a b(y)_a, preserving partially degenerate forms elsewhere. Prove all-mode and all-state
field comparison, and compare canonical translation with the polynomial
derivation T(X(i,a))=(i+1)X(i+1,a), using current covariance and reconstruction
uniqueness. This carrier/grading/translation comparison does not divide by k
and includes k=0 and rank zero. General characteristic-zero and arbitrary
symmetric-form constructions, including degenerate forms, remain A7.1's.

For B=kδ and k≠0, construct and identify the same conformal vector
ω=(1/(2k))Σ_a h_a(−1)^2 1, central charge dim H, every Virasoro mode, L(0)
and L(−1)=T. Over ℂ prove existence of a form-orthonormal basis for every
nondegenerate B to reach the k=1 model, and prove compatibility with form
isometries. The one-dimensional polynomial model uses an explicit
ℕ×Fin 1≃ℕ reindexing. For H=0 the Fock space is ℂ with vacuum 1, not the
zero vertex algebra; its conformal comparison is separate. For dim H>0,
k=0 the divided candidate is zero and fails L(0) on a nonzero degree-one
state. The full conformal VOA structure requires this nonzero-k argument;
current-only translation or all-level grading does not supply it.

*Needs:* 0.2a–0.3; AffineLieAlgebras A6.1 and A7.1; canonical symmetric
algebras, polynomial algebras, derivations, finite-dimensional form theory
and graded linear comparisons. Maintained HeisenbergNFock, HeisenbergNVertex,
HeisenbergNCentral, HeisenbergNVOA and the rank-one files at the recorded pin
are proof provenance; their source-to-canonical comparisons remain targets.

### 0.3c Positive-definite even lattice VOAs

Give the even positive-definite lattice example on the canonical
IntegralLattices carrier. Use that roadmap's 0A–0B and 1A rationalization /
restriction isometries to compare the abstract finite free ℤ-module
with its full embedded rational lattice. Preserve the integral bilinear form,
evenness, positive definiteness and rank; the conformal charge shift is the
half-norm B(α,α)/2, not the full norm. Build the same state carrier
Fock(H)⊗ℂ ℂ_ε[L], H=L⊗ℂ, as a linear space with the actual cocycle-twisted
charge operators; identify it with the polynomial rank-L Fock model tensored with the
finitely supported complex charge functions on L.
The untwisted group-algebra ring instance is not its twisted multiplication.
Use a real Gram frame C with CᵀC=G, then complexification, to identify charge
oscillators and their full commutator
[α(m),β(n)]=m B(α,β) δ_(m+n,0) id. Preserve the normalized cocycle and prove
its commutator sign from evenness. For lattice isometries or basis changes
construct the charge cochain t with
ε_old(α,β)t(α+β)=t(α)t(β)ε_new(φα,φβ), t(0)=1,
and the corresponding oscillator/charge-state map; equality of the two
chosen cocycles is not assumed.

Prove charge-field locality, all-state reconstruction, translation,
ω, every Virasoro mode and central charge rank L to the same canonical
carrier. For degree n prove the actual direct-sum decomposition over charges
α with B(α,α)/2≤n, whose α-summand is the oscillator piece of degree
n−B(α,α)/2. Use IntegralLattices' 2A bounded-norm finiteness, after its exact
rationalization comparison, for finite pieces and the vacuum line; the
bounded-norm theorem retains its supplier; it is not an additional
finitemodule assumption. Include rank zero, the empty
Gram frame and the trivial vacuum algebra. Include the A₁ lattice as a specialization of the actual locality
construction; the general construction retains evenness and positive
definiteness. No rationality,
module classification or genus-one modularity follows from this carrier
comparison alone.

*Needs:* 0.2a–0.3b; Tau Ceti `TauCeti.IntegralLattice.integralForm`,
`TauCeti.IntegralLattice.IsEven`, positive-definiteness,
`TauCeti.IntegralLattice.IsPosDef.finite_setOf_norm_le` and the rationalization and
restriction comparison `TauCeti.IntegralLattice.restrictFullIsometry`
(`TauCeti/LinearAlgebra/IntegralLattice/Restriction.lean`) of IntegralLattices
0A–0B, 1A and 2A; AffineLieAlgebras
A6.1 and A7.1; Mathlib tensor/group algebras, bilinear-form base change and
real Gram frames. The lattice-specific state-field and conformal comparisons
are owned here. Maintained Lattices, LatticeCocycle, LatticeOrthoFrame,
LatticeGenModule, LatticeGenWordFields, LatticeGenGrading and LatticeGenInstance
at the recorded pin are proof provenance, not a second canonical lattice
carrier. Generic lattice classification and packing theory remain with their
existing owners. Prove the canonical field, grading and scalar-extension
comparisons on these lattice constructions.

### 0.3d

On the exact graded linear carriers of 0.3a–0.3c, identify every
vacuum graded dimension, not only a finite prefix. Let Π(X) be the native
ordinary partition series of QSeriesPartitionsAndMockModularForms §3.5.
For rank-r Fock space prove Σ_n dim F_n X^n=Π(X)^r; for the affine vacuum
of a d-dimensional Lie algebra prove Σ_n dim Vκ_n X^n=Π(X)^d. Here d is
dim g, not rank g. Split the actual oscillator monomial multiplicities
by color into native partitions and use the graded monomial basis;
for the affine equality use the supplied PBW independence. A spanning
surjection alone proves only an upper bound. These underlying graded-space
identities include zero levels and degenerate forms, without asserting
that a divided conformal vector exists there.

For an even positive-definite lattice L of rank r, use 0.3c's actual
charge direct sum and prove, for every n≥0,

`dim(V_L)_n=Σ_(0≤j≤n) s_L(j) coeff_(n−j)(Π(X)^r)`,

where s_L(j) counts the finite shell B(α,α)=2j. Its full graded series is
Θ̂_L(X)Π(X)^r. Compare the same shells with ThetaSeries §§2.4 and 2.7's
rational/real model dictionary; do not construct another shell or lattice
comparison. Use the existing bounded-charge finiteness before the sum
and tensor dimension laws. The charge cocycle affects multiplication,
not the graded vector-space basis. Include rank zero, constant coefficient
1 and zero negative pieces. Π is the inverse of the positive Euler tail;
the full q-Pochhammer product at parameter 1 instead has zero constant
factor and cannot be used as its inverse.

*Needs:* 0.3a–0.3c; AffineLieAlgebras A6.2 and A7.1's PBW/Fock carriers;
QSeriesPartitionsAndMockModularForms §§1.4 and 3.5; ThetaSeries §§2.4 and
2.7; finite graded direct sums, symmetric-algebra/polynomial bases and
finite tensor-product dimension laws. The generic q-series, shell and
PBW theorems retain their owners; this item identifies actual VOA pieces.

### 0.3e

For the canonical positive-definite even Leech lattice Λ of rank 24, consume 0.3c's lattice vertex algebra V_Λ. Construct the chosen lift θ of lattice negation, its fixed-point vertex algebra U=(V_Λ)^+, the chosen θ-twisted module T and the specified lifted-involution plus eigenspace T^+. Give their actual linear inclusions, projections, involution eigenspaces, state actions and weight decompositions. The plus choice and its weight normalization are part of this construction; the ordinary lattice carrier alone does not identify the twisted sector.

On the canonical complex direct sum W=U⊕T^+, construct all integer state modes of the field

`Y_W((u,t),z)(v,s)=(Y_U(u,z)v+B(t,z)s, A(t,z)v+Y_T(u,z)s)`.

Here Y_T is the actual U-module field on T^+, A is the specified skew intertwiner T^+×U→T^+, and B is the genuine adjoint intertwiner T^+×T^+→U. Construct these intertwiners with their complete mode, pairing and normalization laws; retain the nonzero lowest-weight vacuum pairing in B. A square-zero substitution B=0 is a different extension. Set the vacuum to (1_U,0), conformal state to (ω_U,0), and translation to `L_U(−1)⊕L_T(−1)`. Prove full all-state truncation, vacuum/creation, translation, locality/Jacobi and conformal laws, not only generator or top-vector identities. Obtain the canonical CFT-type conformal vertex algebra on this same carrier with central charge 24.

Construct its actual internal integer grading as `W_n=U_n⊕(T^+)_[n]`, prove this is the selected constructed vertex algebra's grading, and identify the L(0) pieces. Equality of finranks alone does not identify these submodules. Prove negative pieces vanish, W_0=ℂ1, W_1=0, `dim W_2=196884`, and finite-dimensionality of every W_n. Prove simplicity using the actual mode-stable ideal correspondence and the genuine normalized adjoint-block pairing; it is not irreducibility of a low-weight representation or a finite geometric certificate. Any use of a construction with twisted-twisted locality or spanning as input retains those hypotheses until they are separately supplied.

Use the canonical normalized formal series E₄(X), Δ(X), and the unit D(X) defined by `Δ(X)=X D(X)` with D(0)=1. Set `C(X)=E₄(X)^3 D(X)⁻¹` and `S(X)=C(X)−744X`. Prove on the chosen actual grading

`(dimℂ W_n:ℂ)=coeff_n S` for every natural n.

The series S is the ordinary unprefactored graded-dimension series q(j−744), not j−744 or qj. Identify the exact lattice/twisted-sector formal coefficients and the actual selected grading before claiming this all-index identity.

For the analytic consumer only, use the same normalized analytic E₄, Δ and j on the upper half-plane and the exact formal coefficient dictionary. Consume the native complete HasSum of the q·j expansion and its formal identity `C_native·qExpansion(Δ)=X·qExpansion(E₄)^3`. Transport the formal series, cancel X coefficientwise and use D's actual unit inverse to prove `C_native=C`; then subtract 744X to prove complete HasSum of S at q=exp(2πiτ) to q(j(τ)−744). Formal identities or finite prefixes alone are not this HasSum.

Finally use 5.1's actual self-module trace and evaluator dictionary: h=0, c=24, α=h−c/24=−1 and `χ(−1+n)=coeff_n S` for every natural n, with all other unsupported labels treated by that dictionary. Prove the same vacuum trace has complete HasSum and equals j(τ)−744 by multiplication by the nonzero q⁻¹. This does not give arbitrary-insertion traces, strong rationality, module classification, genus-one sewing or an identification of the automorphism group with the Monster. It is a concrete example within the general VA/VOA scope, whose other hypotheses remain unchanged.

*Needs:* Rank24LatticeConstructions Layer 6 for the actual Leech lattice and its form-preserving scalar-extension comparison with Λ; 0.2a, 0.3c, the actual fixed/twisted-plus carrier and four-block intertwiners, their full locality/Jacobi and selected grading/ideal proofs; normalized formal/native E₄, Δ, j suppliers; 5.1 only for the analytic trace consumer. No dependency runs from the trace evaluator or geometry back to construction.

*Construction sources:* Huang, *A nonmeromorphic extension of the moonshine
module vertex operator algebra*, hep-th/9406190v7 (1995), §1.5 p. 10,
§3.4 pp. 22–23 Theorem 3.8, and §4.1 p. 24 Theorem 4.1 supply the
four-block candidate fields, four-sector intertwining algebra and restriction
route to the VOA on U⊕T⁺. The candidate-field definitions refer back to
Frenkel–Huang–Lepowsky, *On axiomatic approaches to vertex operator algebras
and modules*. Frenkel–Lepowsky–Meurman, *Vertex Operator Algebras and the
Monster* (1988), Chapters 9–13, supplies the lattice and twisted structures,
pairings, grading and original triality route. Prove the A/B normalization,
all-state locality/Jacobi, selected grading and simplicity comparisons on the
same canonical carrier. Huang's tensor-associativity route retains its
rationality, four-sector fusion, the condition that finitely generated
lower-truncated generalized modules are modules, and convergence/extension
inputs for intertwiner products and iterates. The four-block formula alone
does not give an unconditional VOA extension.


The associativity source denoted [H2] in Huang is q-alg/9505019v1,
Theorems 16.2–16.3 (manuscript pp. 44–52), under rationality, real-graded
irreducibles, the finitely generated lower-truncated generalized-module
condition, and convergence and extension for products or iterates.
The Virasoro source [H3] is q-alg/9505020v1, Theorem 3.5, Proposition 3.7
and Theorem 3.8 (manuscript pp. 18–20). Retain the specific convergence and finite-factor
proof obligations below.

For the §6 convergence supplier, retain the minimal-model singular-vector
and BPZ inputs, regular-singular continuation, and the all-state weight
induction. At the passage from (6.12) to (6.13), supply the actual
minimal-model collision-channel log-free theorem or a complete proof that
the collision logarithmic coefficients vanish. Regular singularity and
absence of logarithms at the original channel alone do not supply it:
log(1−w) is analytic near w=0 but has a logarithmic singularity at w=1.
No general regular-singular-to-log-free adapter is asserted here.

Lemma 6.1 and the displayed m=2 reductions must be transported through
the actual finite tensor-factor module and intertwiner dictionaries.
The tensor-product Hom-space comparison gives finite sums of factor
intertwiners; using one pure tensor requires the separately justified
minimal-model fusion multiplicity at most one. For finite sums, prove
absolute convergence term by term and combine the finite analytic
extensions on the same branches; add factor weights and extension
exponents, and retain a common lower bound from the finitely many terms.
Then establish the finite-factor induction for the specified 48-factor
frame, including its conformal-vector and restricted-dual comparisons.
Section 7 displays the m=2 finite-generation argument; its
FHL 4.7.4 decomposition and Dong–Mason/Li spanning inputs, the finite
fixed-weight count and the general finite-factor induction remain explicit
suppliers. These source steps do not prove all-state Jacobi, simplicity,
or the actual four-sector frame comparison. The external FHL, Dong–Mason/Li and FLM inputs remain independent
proof obligations.

The full twisted module has ground weight 3/2, and the chosen lift of θ
multiplies a vector with k oscillators by (−1)^(k+1). Hence T⁺ is integrally
graded with lowest weight 2. The full four-sector A/B fields use the branch
exp(πi); only after restriction to T⁺ compare Huang p. 10's formulas with −x.
Retain the full grading, simplicity, all-coefficient and same-vacuum trace
HasSum targets.


## Layer 1: modules, categories and contragredients

**Needs:** Native weak actions/morphisms/restrictions/quotients use the formal VA
without conformal data. Admissible, ordinary and generalized branches use 0.1–0.2.
Fock examples are consumers, not prerequisites of the general module API.

### 1.1 Weak, admissible and ordinary modules

Use full native weak actions. Admissible modules have internal ℕ-level grading
with u_(n)M(m)⊆M(m+wt(u)−n−1), negative levels zero. Ordinary modules have internal
L(0)-eigenspace decomposition; grading-restricted generalized modules have maximal
generalized-weight decomposition, finite pieces and per-coset lower truncation.
Construct all-mode-preserving maps, identities/composition, stable submodules,
restriction, quotients, generated modules and universal properties. Admissible
grading-compatible maps explicitly preserve levels; all-mode preservation alone
does not preserve an arbitrary chosen level grading.

For an admissible module N and zero-mode-stable S≤N(0), prove the generated
mode-stable submodule G is graded and G∩N(0)=S. Include S=0; this bottom-recovery
theorem needs neither C₂, finite pieces, semisimplicity nor PBW.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.2 Linear module categories and closure

Construct the linear/additive module categories and the ordinary-to-generalized
embedding. Prove all-mode maps preserve generalized weights. From local finiteness
of L(0), construct weight intersections for stable submodules and weight images for
quotients, preserving finite pieces and the existing lower bound. Do not add C₂ or
semisimplicity to this formal closure theory. Any local-finiteness supplier for a
general weak/admissible module states its own hypotheses.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.2a Pullback along conformal VOA isomorphisms

Let f:V≃W be a complex-linear isomorphism of canonical conformal vertex algebras preserving the vacuum, translation, every integer state product, conformal vector and each specified grading submodule. Pull back a weak W-module by `Y_(f*M)(v,z)=Y_M(f(v),z)`, retaining the same underlying vector space. Construct the inverse pullback along f⁻¹ and prove an equivalence of the actual weak-module categories whose map on morphisms is the same all-mode-preserving linear map. Prove identities, composition and the two inverse structure formulas. The integer mode/field dictionary is `Y_M(v,z)=Σ_(n∈ℤ)v_(n)^M z^(−n−1)`; mode-linear and formal-field presentations must have inverse maps preserving truncation, vacuum and full all-state module Jacobi, not only homogeneous-state formulas.

For a canonical formal vertex algebra A on V and a distinct module carrier M,
define a coefficient presentation P_A(M) as a complex-linear map from V to
ℤ-indexed families of endomorphisms of M. Write c_j(a) for its exponent-j
coefficient and a_(n)^M=c_(−n−1)(a) for its modes. Require pointwise lower
truncation: for each a,x there is J such that c_j(a)x=0 for every j<J.
Require c_0(𝟙)=id and c_j(𝟙)=0 for j≠0, and the following full all-state
module Jacobi identity for every a,b,x and ℓ,m,n∈ℤ:

Σ_(i∈ℤ)(−1)^i b(ℓ,i)·(a_(ℓ+m−i)^M b_(n+i)^M x
  −(−1)^ℓ b_(ℓ+n−i)^M a_(m+i)^M x)
=Σ_(i∈ℤ)b(m,i)·(a_(ℓ+i)b)_(m+n−i)^M x.

Here b(s,i)=0 for i<0; for i≥0 it is the generalized binomial
s(s−1)…(s−i+1)/i! in ℂ, with b(s,0)=1. The state product a_(ℓ+i)b
is that of A. Use the algebraic ℤ-indexed sum, and prove each summand
family has finite support before distributing or mapping sums: use pointwise
truncation on M for the commutator side and truncation of the state products
a_(ℓ+i)b in A for the iterate side. Truncation on M alone does not bound
the iterate family, whose state and mode both vary with i. No new imported source library is part of this definition.

Prove the two-carrier field dictionary between this coefficient map and
`V →ₗ[ℂ] VertexOperator ℂ M`, preserving every coefficient, pointwise
truncation and the vacuum law. A dictionary only on V acting on itself
does not establish this comparison. Prove the structure bijection between
P_A(M) and the existing `TauCeti.FormalVertexAxioms.WeakModule A M`.
Call its forward map Φ_A. The Jacobi parameters (ℓ,m,n) correspond to
native (m,n,r)=(m,ℓ,n): the commutator sum is native's right side and
the iterate sum its left side. Prove the binomial comparison with the
integer `Ring.choose` coefficient embedded in ℂ, the exact integer-sign
comparison and scalar-action compatibility, reindexing ℤ through ℕ by
negative-index vanishing. Preserve full Jacobi rather than locality.
Prove both complete structure inverse laws and all-mode morphism transport.
This fixed-A structure bijection is distinct from category transport along
an arbitrary canonical VOA isomorphism.

For B in P_A(M), define its stable subspaces as those linear P≤M preserved
by every coefficient c_j(a), equivalently by every mode a_(n)^M. Prove the
carrier-preserving bijection with the existing native stable subspaces
`{p : Submodule ℂ M // (Φ_A B).IsStable p}`. Use
`TauCeti.FormalVertexAxioms.WeakModule.restrict` to construct the complete
restricted weak module. Prove that forward transport recovers that entire
record and that inclusion intertwines every state and integer mode with
the original subspace inclusion linear map. Translate irreducibility and
complemented-submodule predicates by quantifying over these same stable
subspaces. This does not by itself transport an ordinary grading, prove
complete reducibility, or construct generalized modules.

The conformal-vector hypothesis makes the transported L(0) exactly the original operator. Prove preservation of its actual eigenspaces and maximal generalized eigenspaces. Restrict the equivalence to admissible modules only with their specified ℕ-level decompositions and level-preserving maps, and to ordinary or generalized modules only with the same stated finite-piece, support and lower-truncation conditions. Do not replace maximal generalized eigenspaces by arbitrary chosen summands, or a global real-part bound by mere per-coset truncation. Prove finite-support projection naturality for the matched decompositions.

Transport stable, generated and quotient submodules by the identity on underlying linear subspaces and the displayed all-mode equation. For any finite homogeneous lowest-weight generating family, prove preservation of its weights and generation predicate without deriving irreducibility, finite generation of arbitrary modules or complete reducibility. For the matched finite-piece classes prove compatibility with 1.3's restricted dual, its pairing/opposite-coordinate action and restricted double-dual map. This is formal transport, not tensor rigidity.

*Needs:* 0.1–0.2, 1.1–1.3 and canonical VA isomorphisms, submodules, quotients and restricted duals. It precedes finite C₂ theory and tensor-product existence.

### 1.2b Actual ordinary weight spaces and exactness

For an ordinary canonical V-module M, prove that every all-mode map commutes with L(0), hence preserves actual eigenspaces M_α. Give inverse descriptions of its morphisms as all-mode linear maps and as such maps with the redundant actual-weight preservation property; prove identity/composition and the underlying linear formulas. This does not make all-mode maps preserve an arbitrary admissible level grading.

For every mode-stable submodule P≤M, prove homogeneity by polynomial isolation of the finitely many L(0) eigenvalues in each vector's support. Construct the restricted weak action on P and the quotient action on M/P with
`Y_(M/P)(v)_n(qx)=q(Y_M(v)_n x)` for all states v, modes n and representatives x. Truncation and finite Jacobi support justify the quotient identities. Prove the internal decompositions `P_α=P∩M_α` and `(M/P)_α=q(M_α)`, finite pieces, and inheritance of each actual support/lower-bound condition. A distributive submodule lattice is not a homogeneity proof.

Prove inclusion/projection squares, the quotient universal property against every weak target, and the naturality of weight projections. Construct stable kernels, images and generated submodules; prove `0→P→M→M/P→0` is short exact on the underlying vector spaces and in the canonical ordinary category. For an arbitrary sequence of ordinary all-mode maps identify exactness with actual range=kernel and prove exactness at each weight, including the finite-dimensional rank identity. No rationality, C₂, induction or tensor existence is used. Generalized/per-coset closure remains the separate target of 1.2.

*Needs:* §1.2; the prerequisites at the start of this layer.

### 1.2c

For a morphism i:U→V of canonical vertex algebras, define restriction of every weak V-module by `Y_(Res_i M)(u,z)=Y_M(i(u),z)`. Prove vacuum, translation, truncation and all-state Jacobi; construct the identity-on-linear-map restriction functor and its identity/composition comparisons. Prove compatibility with stable submodules, quotients, inclusions/projections and their universal-map squares. For ordinary restriction require i to preserve the conformal vector: then L(0), actual weight subspaces, finite pieces and existing support/lower bounds are unchanged. A different conformal vector needs a separate weight comparison. This constructs restriction of an existing weak action, not a new module from arbitrary local fields or exactness of a chosen complex.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.3

Construct the restricted dual M′=⊕_α(M_[α])* and its contragredient action,
transpose maps and natural restricted double-dual isomorphism. Prove the full
pairing identity using e^(zL(1))(−z^(−2))^L(0), Jacobi and truncation for all states,
and identity/composition/adjunction/naturality laws. Finite-piece nilpotence supplies
generalized dual closure, without a global uniform exponent. Relate actual module
self-duality to fully invariant, nondegenerate bilinear forms, using both-sided
separation and weightwise finite-dimensional duality rather than reflexivity of
the whole infinite-dimensional space. Finite-generation closure of the dual has
its separate finite-theory supplier; restricted double duality is not tensor rigidity.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.3a

Prove the canonical ordinary and generalized contragredient comparison
with the trivial auxiliary-grading specialization of HLZ I, Definitions 2.25/2.32,
Theorem 2.34 and equation (2.102). Retain finite maximal weight pieces,
per-coset lower truncation and the separate global lower-bound property.
Use L(1)-local nilpotence on V for the opposite-coordinate state expansion;
the finite-piece L(0) Jordan nilpotence on M is a different input. Prove
the actual restricted-dual submodule is stable under every mode, has the
claimed maximal generalized weights and retains each stated support bound.

For an all-mode map f:M→N, construct f′:N′→M′ by
⟨f′λ,x⟩=⟨λ,fx⟩. Prove identity and reversed-composition laws, and
δ_M:M→M′′ by ⟨δ_Mx,λ⟩=⟨λ,x⟩. Prove δ_M is an all-mode isomorphism
and δ_N∘f=f′′∘δ_M. Obtain its inverse from weightwise finite-dimensional
duality, with finite-support pairing on direct sums. The full product dual
or reflexivity of the infinite-dimensional carrier is not substituted.

For any fully invariant, weight-orthogonal, nondegenerate form on the
canonical ordinary module, construct an actual all-mode self-duality
isomorphism using its finite weight pairings. A linear equivalence alone
is not a module self-duality theorem.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.3b

For a short exact sequence in the finite-piece categories covered by
1.2b and 1.3a, prove contragredient exactness in the reversed order:
`0→C′→B′→A′→0` from `0→A→B→C→0`. Use the actual transpose module maps,
finite-dimensional dual exactness at every weight and finite-support direct
sum lifts; do not replace the restricted dual with the full product dual.
Prove naturality with the source/canonical comparison and the double-dual
maps. The required ordinary/generalized closure and support bounds retain
their 1.3a hypotheses. This formal exactness statement gives no tensor duality
or rigidity by itself.

*Needs:* §§1.2b, 1.3a; the prerequisites at the start of this layer.

### 1.4

For ordinary and grading-restricted generalized modules, prove finite
generation implies finite weight cosets, and prove the lower-bound equivalences
for finite cosets. Distinguish local nilpotence of L(1), local nilpotence of each
L(0) Jordan part, and a per-object uniform Jordan exponent. Supply the uniform
exponent under its actual hypotheses. Arbitrary weak modules acquire the needed
weight decomposition through 4.1, rather than as an assumption here.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.5

For pairwise-local native complex fields on M, build the local-system VA and
its full weak action on the original M. Use the generated submodule of finite
nth-product words containing identity and generators; prove closure under all
integer products and derivative. Prove its field inclusion preserves every state
product and gives full Jacobi on M. Do not assume a vacuum or vacuum generation
on M, faithfulness, or an extra translation on M; its adjoint module is not a
substitute. Smooth current representations with their residue-commutator law are
worked consumers of this construction.
Source: Li, Theorem 3.2.10 and Corollary 3.2.11. Use the purely even
specialization and the vacuum/truncation/Jacobi weak-action convention here;
Li separately distinguishes modules carrying an additional translation d.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.6 Intertwining operators and transformations

First build full FHL ordinary intertwiners and complete logarithmic operators
directly on their actual module carriers, before comparing their field and
coefficient presentations in 1.6b. Construct their linear spaces,
pre/postcomposition, skew and contragredient transformations, weight shifts,
truncation and derivative laws. Their logarithmic coefficients are indexed by complex
mode exponent and natural log degree, finite log polynomials for each
input pair/exponent, integer-translate truncation uniform in log degree,
L(−1) derivative and full Jacobi. Prove their linear space, finite-support
identities, weight/log-degree laws, pre/postcomposition, and the linear
vacuum-coefficient equivalence with actual all-mode Hom. Local log-degree
bounds use finite generalized pieces, not a uniform exponent on the whole module.
The ordinary/logarithmic presentation comparison is a later target of 1.6b,
not an input to these operator and transformation constructions.


**Exact branch and restricted-dual transformations.** Refine 1.6 on its
actual ordinary/generalized modules and full coefficient families; these
are formal transformations, not tensor-product or convergence assertions.
For a specified complex ζ, substitute xᵃ by exp(aζ)xᵃ and log x by
log x+ζ in Y(w₁,exp(ζ)x)w₂. This depends on ζ, not merely exp(ζ).
For r∈ℤ put ζ_r=(2r+1)πi and construct

`Ω_r(Y)(w₂,x)w₁=exp(xL₃(−1))Y(w₁,exp(ζ_r)x)w₂`.

Prove Ω_r gives a linear equivalence I(W₁,W₂;W₃)≃I(W₂,W₁;W₃)
with inverse Ω_(−r−1), preserving full Jacobi, derivative, and the
Möbius bracket/auxiliary grading when applicable. In the ordinary
mode convention of 1.6a its coefficient at m is

`Σ_(j≥0) (L₃(−1)^j/j!) exp(−(m+j+1)ζ_r)Y_(m+j)(w₁,w₂)`.

Prove this sum is finite from per-input integer-translate truncation;
L₃(−1) need not be locally nilpotent. In the logarithmic case also
transport the finite binomial log shift, using truncation uniform in
log degree. Prove the general double-skew law
Ω_sΩ_r(Y)=Y(·,exp(2πi(r+s+1))x), retaining that specified branch;
it is not generally the identity. Ordinary log-zero does not imply
integral exponents.

For the strongly graded, grading-compatible setting of 1.3 and 1.6,
with finite generalized-weight pieces and the stated weight lower
truncation (trivial auxiliary grading in the ordinary specialization),
construct A_r(Y):I(W₁,W₂;W₃)→I(W₁,W₃′;W₂′) through the actual
restricted-dual pairing:

`⟨A_r(Y)(w₁,x)w₃′,w₂⟩=⟨w₃′,Y(exp(xL₁(1))exp(ζ_r L₁(0))x^(−2L₁(0))w₁,x⁻¹)w₂⟩`.

At x⁻¹ substitute log x by −log x. Prove each coefficient belongs
to the restricted dual and has a finite log polynomial, independently
of the evaluation vector w₂, using the finite weight piece and lower
truncation. Preserve full Jacobi, derivative, Möbius brackets and
grading compatibility. With 1.3's actual bidual isomorphisms, prove
A_(−r−1)A_r=Id and A_sA_r(Y)(w₁,x)=
Y(exp(2πi(r+s+1)L₁(0))w₁,x); the latter retains generalized
Jordan parts. These transformations require no C₂-cofiniteness,
rationality or already constructed braided tensor category.

For 0.3e, regard its actual U-module field Y_T as I(U,T⁺;T⁺).
Identify the skew block with Ω₀(Y_T). To identify the adjoint block,
supply actual all-mode isomorphisms ι_T:T⁺≃(T⁺)′ and
ι_U:U≃U′ from the specified nondegenerate bilinear pairings,
with evaluation conventions ι_T(s)(v)=⟨v,s⟩_T and
ι_U(v)(u)=⟨u,v⟩_U. Prove B=ι_U⁻¹ A_(−1)(Ω₀(Y_T))(·,x)ι_T
by transporting the L(−1)/L(1) adjoint relation and the exact branch.
The resulting pairing is the one in Huang p. 10: pair
Y_T(u,−x⁻¹)exp(xL(1))(−x²)^(−L(0))t against
exp(x⁻¹L(1))s. The last exponential acts on the second input s.
Retain the full twisted-sector branch before the integer-graded
T⁺ restriction. This conditional comparison neither supplies the
pairing/module isomorphisms nor proves a nonzero chosen normalization,
four-block locality/Jacobi, simplicity or an analytic trace identity.

*Source/Needs:* HLZ II, 1012.4196v2 (11 May 2012), equations
(3.76)–(3.88), Propositions 3.44 and 3.46 and Remarks 3.45/3.47,
pp. 27–37. The source supplies the logarithmic extensions
of the FHL ordinary transformations. Reuse 1.3/1.3a–b restricted
duals, the full logarithmic fields/coefficients constructed directly in
this section, 1.6a for the ordinary coefficient specialization, and the
formal exponential,
branch and finite-support dictionaries; 0.3e owns its actual A/B
normalization consumer. These connecting/native proofs remain targets.

*Needs:* §§1.3, 1.3a, 1.3b, 1.6a; the prerequisites at the start of this layer.

### 1.6a

On the canonical conformal vertex algebra V of 0.1 and ordinary modules A,B,C of 1.2, construct the linear space I(A,B;C) of full FHL intertwining operators. Its coefficients are complex-bilinear maps Y_n(a,b), n∈ℂ, with convention Y_n(a,b) z^(-n-1). Require per-input/per-exponent-coset integer-translate truncation, the L(−1) derivative equation and the complete all-state coefficient Jacobi identity. Prove finite support of each Jacobi sum from the applicable module and intertwiner truncation, before using finite-sum transport. For homogeneous inputs of weights α,β, derive that Y_n(a,b) has weight α+β−n−1. A single exponent coset or a uniform real-part cutoff is not an added defining axiom.

For a canonical conformal vertex algebra isomorphism f:V≃W and actual all-mode module isomorphisms e_A,e_B,e_C intertwining the pulled-back actions, prove a linear equivalence of these intertwiner spaces. Its coefficient formula is

`Y_n(a,b) ↦ e_C(Y_n(e_A⁻¹a,e_B⁻¹b))`.

Prove preservation of every Jacobi coefficient, derivative and truncation, together with identity and composition. Define precomposition by all-mode maps in both inputs and postcomposition in the output, and prove three-variable naturality. These constructions use the full field and every state, rather than a commutator-only condition.

Prove the canonical vacuum-coefficient linear equivalence `I(V,A;B) ≃ Hom_V(A,B)`, taking Y to `Y_(-1)(1,−)`. Its inverse sends an all-mode map g to `g∘Y_A`; embed the integer module modes in the complex-indexed family by setting every nonintegral mode to zero. Prove the vacuum modes other than −1 vanish, the image is an all-mode map, and both inverse laws. Retain zero modules and zero morphisms. Numerical fusion multiplicity requires separate finite-dimensionality of the actual intertwiner space. This formal theorem does not require a tensor product or analytic convergence. The complete logarithmic extension and ordinary log-zero comparison remain 1.6 and 1.6b, with local generalized-weight bounds rather than a global Jordan exponent.

*Needs:* §1.2; the prerequisites at the start of this layer.

### 1.6b

Prove the natural equivalence between the full logarithmic field
operators of 1.6 and their complex-mode/log-degree coefficient families on
the same generalized modules. For every complex mode n and
natural log degree k preserve `Y_(n,k)(x,y) z^(-n-1)(log z)^k`, linearity,
per-input/exponent finite log polynomials, integer-translate truncation
uniform in k, the coupled derivative equation and complete Jacobi identity.
Use actual maximal generalized L(0) eigenspaces in the graded comparison;
an arbitrary chosen grading of a weak module does not supply that property.
Prove finite-support transport and naturality under all-mode maps in both
inputs and the output, including identity and composition.

On inputs of generalized weights a,b, compare every coefficient in weight
a+b−n−1. Transport the finite-weight nilpotent Jordan bounds giving a local
log-degree cutoff for each input/output weight triple. Neither finite total
module dimension nor a single global Jordan exponent is assumed here.
Compare the ordinary log-zero inclusion and prove its image characterization
under the matched ordinary hypotheses; log-zero injectivity alone is not
an existence theorem for an arbitrary proposed zeroth-mode family.
In particular, prove here that the ordinary intertwiners of 1.6a embed as
log-degree-zero operators; this comparison is not used to construct the
operators or transformations in 1.6.
The conformal specialization derives the sl(2) brackets from full Jacobi;
the general Möbius variant retains them as separate defining conditions.
Source: HLZ II Definition 3.10 and Remarks 3.11–3.13 and Definition 3.14, with trivial auxiliary
grading here. General strong-grading compatibility remains part of 9.1.

*Needs:* §§1.6, 1.6a; the prerequisites at the start of this layer.

### 1.7

For z≠0 and a specified logarithm branch, construct weight completions,
the algebraic-dual P(z) action on (A⊗ℂB)*, its compatibility condition and
local grading restriction. Prove the full weak action on each compatible
graded submodule and its actual inclusion into the dual space. Prove
reconstruction/evaluation correspondences with full logarithmic intertwiners
for every target, before asserting finite dimension or a tensor universal
object. The maximal finitely generated compatible object is constructed in 7.2.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 1.7a

On the canonical generalized modules of 1.2–1.3, define the completion
`M̄ = ∏_(c∈ℂ) M_[c]`, its homogeneous projections and its pairing with the
restricted dual `M′ = ⊕_(c∈ℂ) M_[c]*`. Pairing is finite because the dual
vector has finite weight support; the completion is not the module's direct
sum. Construct the completion map induced by each actual all-mode module
map and prove projection, pairing, identity and composition formulas.

For a chosen ℓ with exp(ℓ)=z≠0, construct the canonical completed
evaluation map from the logarithmic coefficient family. On homogeneous x∈A_[a], y∈B_[b], its c
component is exactly

`exp(ℓ(c−a−b)) Σ_(k<K) ℓ^k Y_(a+b−c−1,k)(x,y)`.

Prove existence and independence of the finite cutoff K from 1.6b's local
Jordan bounds, then extend by finite input decomposition. At ℓ=0 this is
the zeroth log coefficient at mode a+b−c−1. Prove evaluation injectivity,
but also the full P(z) Jacobi and conformal bracket conditions before
calling the completed bilinear map a P(z)-intertwining map.
Compare actual L(0) exponentials, including nilpotent parts, on modules
and completion. Prove the exact branch transport

`I_(ℓ+s)(x,y) = exp(sL(0)) I_ℓ(exp(−sL(0))x, exp(−sL(0))y)`.

For exp(s)=1 this compares branches at the same z; in general it changes
the point to exp(ℓ+s). Prove naturality in both inputs and output on the
completed carriers. This algebraic scaling identity does not establish
path-homotopy parallel transport, convergence, associativity or coherence.

*Needs:* §§1.2–1.3, 1.6b; the prerequisites at the start of this layer.

### 1.7b

For canonical generalized modules A,B,R, construct the algebraic tensor dual `(A⊗ℂB)*` with the P(1) opposite-coordinate field of 1.7. Specify stability, lower truncation and full P(1) compatibility separately. On each stable compatible subspace, prove the all-state vacuum and complete Jacobi identities and the actual weak-module inclusion into the algebraic dual. Do not infer local grading restriction, finite generalized pieces or maximal finite generation from weak compatibility alone. The nonnegative CFT state grading gives a finite L(1) opposite-state tower; the general bounded-below integer-graded case retains its own truncation proof.

For an all-mode map `ψ:R→(A⊗ℂB)*` satisfying the full compatibility and truncation conditions, use the actual weight projections and restricted-dual pairing of 1.3 to define zeroth modes F_n with target R′. For homogeneous x∈A_[a], y∈B_[b], the value belongs to R′_[a+b−n−1] and pairs with r∈R_[a+b−n−1] as ψ(r)(x⊗y). Extend by finite input weight decompositions. Define the defect

`D_n(F)=L(0)F−F(L(0)·,·)−F(·,L(0)·)+(n+1)F`.

Prove this equals the nilpotent Jordan defect on the specified actual generalized-weight blocks. Reconstruct every complex-mode and natural-log coefficient by

`Y_(n,k)=(k!)⁻¹ D_n^k(F_n)`.

Use finite-dimensional actual generalized pieces, the local Jordan bounds and the stated lower truncation hypotheses to prove finite log polynomials for each input/exponent and integer-translate truncation uniform in k. A global real-part lower bound may prove a specialization, but the general per-coset endpoint retains its independent truncation argument. Full compatibility must yield the complete Jacobi family and the coupled base derivative

`F_n(L(−1)x,y)=−n F_(n−1)(x,y)+D_(n−1)(F_(n−1))(x,y)`.

From these equations prove the full logarithmic intertwiner axioms, not merely existence of proposed zeroth modes or a chosen lift. Conversely, pair every full logarithmic intertwiner with the actual restricted dual to obtain a stable, truncated, fully compatible all-mode map. Using the contragredient transpose and actual double-dual module isomorphism, prove both inverse laws, linearity and naturality in all three variables. Keep the finite-piece and supported-dual hypotheses needed for that double-dual identification; arbitrary algebraic-dual elements are not automatically restricted-dual vectors.

Transport the correspondence to every z≠0 and chosen logarithm ℓ with exp(ℓ)=z by 1.7a's completed evaluation and exact branch formula. Prove the P(z) Jacobi and conformal bracket conditions in both directions, retaining the full HLZ III Definition 4.2, equations (4.15)/(4.18), Proposition 4.8 and Remark 4.11 with trivial auxiliary grading here. The target quantifies over every module satisfying these conditions. It precedes tensor existence: Proposition 4.17 additionally uses an actual universal P(z)-tensor product, and no finite collection of targets replaces that property or Layer 7 closure.

*Needs:* §§1.3, 1.7, 1.7a; the prerequisites at the start of this layer.

## Layer 2: Zhu algebras

**Needs:** The applicable grading, translation and Jacobi suppliers in 0.1–0.2,
and canonical quotient/algebra APIs. Top-space actions additionally use 1.1.
Category linearity, contragredients and Fock examples are not prerequisites of the
product and quotient laws.

### 2.1

For homogeneous u, define
u*v=Res_z((1+z)^wt(u)Y(u,z)v/z) and
u∘v=Res_z((1+z)^wt(u)Y(u,z)v/z²); extend linearly by internal decomposition.
Define O(V)=span{u∘v} and A(V)=V/O(V) on the canonical submodule quotient.
Prove equality with any derivative-span presentation used by a proof source.
For a negative weight, use truncation to justify the finite residue sum; the
nonnegative binomial cutoff cannot silently replace it.

**Check:** For homogeneous u, creation gives u*1=u and
u∘1=(L(−1)+L(0))u. In the circle residue, the only surviving terms are
u_(−2)1+wt(u)u_(−1)1. An exponent wt(u)−1 or denominator z in the
circle product fails this check.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 2.1a

On a canonical integer-graded conformal vertex algebra V, let * and ∘ be precisely the residue products of 2.1. Define the derivative-product subspace

`O_D(V)=span{((L(−1)+L(0))u)*v : u,v∈V}`.

For every homogeneous u of integer weight w, prove the exact vector identity

`((L(−1)+L(0))u)*v = u∘v`.

Use translation covariance, formal residue integration by parts and the binomial identity with circle denominator z². For negative w the binomial series is infinite, but lower truncation leaves finitely many contributing modes for each u,v; prove that finiteness rather than substituting a nonnegative cutoff. For nonnegative CFT weights, prove agreement with the finite sum `Σ_(i=0)^w binom(w,i) u_(i−2)v`. Extend to arbitrary generators by the actual finite homogeneous decomposition and prove both inclusions `O_D(V)=O(V)`.

For any canonical conformal vertex algebra isomorphism e preserving the integer grading, vacuum, translation and all products, prove it transports both residue products and both spans. Descend to the quotient linear equivalence `A(V)≃A(W)` with formula `[u]↦[e(u)]`, commuting with the quotient projections and with identity and composition. Do not assume ring laws before 2.2. The CFT finite-cutoff specialization does not replace the general negative-weight residue and span proofs. Keep the higher products and O_n relations of 2.4 as separate full targets; this equality concerns O_0 only.

*Needs:* §2.1; the prerequisites at the start of this layer.

### 2.2

Prove the necessary O(V) relations, two-sided ideal laws, associativity,
vacuum unit and central conformal class. Construct the actual ring/ℂ-algebra
structures, not a record assuming ideal or associator laws.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 2.2a

On the canonical quotient `A(V)=V/O(V)` of 2.1, prove the left and right ideal laws for *, associativity modulo O(V), vacuum unit and central conformal class. Construct its actual complex-algebra structure from those proofs, with representative product `[u][v]=[u*v]` and scalar map `c↦[c1]`; a record assuming the ideal or associator laws is not that construction.

For any canonical conformal vertex algebra isomorphism e preserving the applicable grading, upgrade 2.1a's quotient linear equivalence to a complex-algebra equivalence. Prove its representative formula `[u]↦[e(u)]` preserves product, unit, scalar map and conformal class, and commutes with quotient projection, identity and composition. Qualify the finite residue, commutator and iterate steps used in every descended product and associator.

Treat homogeneous nonnegative state degrees as a CFT specialization of the general theorem. A proof which removes negative homogeneous source degrees by positivity does not establish the general negative-weight ideal and associator laws; retain those arguments independently. This construction uses neither module induction or classification nor a tensor product. Do not substitute O_0 ideal laws for the full O_n, *_n and level maps of 2.4.

*Needs:* §§2.1, 2.1a; the prerequisites at the start of this layer.

### 2.3

Define Ω_n(M) by annihilation under homogeneous u_(m) whenever m≥wt(u)+n,
n∈ℕ. Give Ω_0 the action o(u)=u_(wt(u)−1), prove A(V)-module laws, annihilation
and morphism functoriality. Compare ordinary lowest eigenspaces and admissible
level-zero spaces with their exact hypotheses, keeping zero spaces/modules.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 2.3a

For a canonical ordinary V-module M with actual L(0)-eigenspace decomposition and a specified h∈ℂ such that `M_[a]≠0 ⇒ a=h+n` for some n∈ℕ, prove that the actual eigenspace M_[h] lies in Ω_0(M) by the all-mode weight shift and lowering argument. The support premise allows zero M and zero M_[h]. On this subspace define zero modes by `o(u)=u_(wt(u)−1)` for homogeneous u and extend using finite state decomposition.

Prove zero modes preserve M_[h], annihilate O(V), satisfy `o(u*v)=o(u)o(v)` and take the vacuum to the identity. Descend to a genuine complex A(V)-module on M_[h], including the scalar tower. For a canonical conformal vertex algebra isomorphism e_V and an all-mode module isomorphism e_M preserving the specified conformal action, restrict it to the actual bottom isomorphism e_h and prove

`e_h([u]·x)=[e_V(u)]·e_h(x)`.

Prove the corresponding naturality for arbitrary all-mode maps between modules with the same specified bottom eigenvalue; comparison of different support origins must be separately stated. Zero modules, zero bottom spaces and zero maps are retained.

This is an action theorem on a specified actual bottom eigenspace. The support condition alone does not prove `Ω_0(M)=M_[h]`: higher-weight primitive vectors or reducible summands may contribute. Equality, admissible level-zero comparison and general multi-coset actions require their own stated hypotheses and proofs. In particular an all-mode map need not preserve an arbitrary chosen admissible grading. The general Ω_0 action remains 2.3; the full Ω_n action, its stable Ω_(n−1) and quotient action with Ω_(−1)=0 remain 2.4. Layer 3 continues to require the universal induction property for every admissible or weak target in its specified class, exact bottom relations, kernel and inverse laws; a bottom action theorem does not establish reconstruction or that universal property.

*Needs:* §2.3; the prerequisites at the start of this layer.

### 2.4

For the general integer-graded conformal VOAs of 0.1, construct DLM
higher Zhu algebras A_n(V).
For homogeneous u, define u∘_n v as the residue of
(1+z)^(wt(u)+n)Y(u,z)v/z^(2n+2), and define u*_n v as
Σ_(m=0)^n (−1)^m binom(n+m,n) Res_z((1+z)^(wt(u)+n)Y(u,z)v/z^(n+m+1)).
O_n is spanned by the circle products and (L(−1)+L(0))u. Prove the full
product/circle relations, unit, associativity, central conformal class,
maps A_n→A_(n−1) for n≥1, and
the actual zero-mode A_n(V) action on Ω_n(W), its stable Ω_(n−1)(W)
subspace and the induced action on Ω_n/Ω_(n−1), with Ω_(−1)=0 at n=0.
The full Ω_n action is needed for higher universal induction; a quotient
action alone is not that supplier. Prove the stated level-n correspondence; A_0 alone
does not replace the higher-level conditions.
Source: Dong–Li–Mason, equations (2.1)–(2.2) and Theorem 2.3;
Huang, 0712.4109v1, Theorem 3.3 for the full Ω_n action.

*Needs:* The prerequisites at the start of this layer suffice for this section.

## Layer 3: mode Lie algebra, induction and correspondence

**Needs:** Native mode-derivative quotient/bracket from AffineLieAlgebras A8.1,
conformal/graded suppliers, 1.1, Layer 2 and the relevant canonical PBW theory.

### 3.0 Canonical algebraic mode Lie algebra

Use the canonical algebraic mode-derivative quotient and bracket on the
complex formal VA carrier. Supply its integer grading, degree-zero map to Zhu,
positive/negative pieces, parabolic action and relative induction. Prove the
extension to general bounded-below integer-graded conformal VOAs and its
restriction comparison with AffineLieAlgebras A8.1, whose mode/enveloping
functor is stated for nonnegatively graded V. Ungraded weak-module
representations do not already supply these interfaces.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 3.0a

On 3.0's canonical mode-derivative quotient `g(V)`, retain generator `[v⊗t^m]` of degree `wt(v)−m−1` and the relations forced by translation, the full mode commutator and vacuum. For every weak V-module construct its representation sending this generator to v_(m). Prove derivative/bracket well-definedness from translation, truncation and all-state Jacobi, the full module-iterate identity, and naturality on all-mode maps; no admissible or ordinary grading is assumed.

For a specified parabolic Lie subalgebra P and a P-module U, construct relative induction `I(U)=U(g(V))⊗_(U(P))U` with its actual map `ι_U(u)=[1⊗u]`. Prove agreement between Lie-generator balancing and full enveloping balancing by word induction. Establish the relative PBW bottom injection and a left inverse when the matching PBW hypotheses supply it; a chosen bottom projection is an input until its existence is proved. Then form the quotient by all VOA module-Jacobi defects on every induced vector, prove invariance/well-defined all-mode action, and identify the bottom and internal grading only after proving defect disjointness/bottom survival and the matching grading conditions. Weak-modulehood alone is not bottom survival or admissible grading.

For every weak target W and specified P-linear map φ:U→W, assuming its exact vacuum, iterate and generator-intertwining conditions, construct the unique all-mode map `φ̄` from the Jacobi-defect quotient to W with `φ̄(ι_U(u))=φ(u)` for every u∈U. Prove balancing, defect vanishing, all-state/all-mode intertwining, uniqueness by actual induction generation, and naturality in U and W. Agreement only at one vector does not mean agreement on every bottom.

In the CFT specialization identify this induced construction with the canonical Dong–Jiang object `M(U)(n)=A_(n,0)(V)⊗_(A(V))U`: supply both structure maps, bottom formulas, inverse laws and naturality. Bimodule ideals, associativity, balancing, defect quotient and bottom survival are separate suppliers. An every-vector Jacobi-defect quotient is not identified with a bottom-generated defect quotient without proving equality. This comparison does not change the earlier formal quotient-module target 1.2b.

For n≥0 take the specified P_n of the higher mode/parabolic construction and its deep ideal `D_n=⊕_(p>n)g(V)_(−p)`. In U(P_n) form the left ideal generated by D_n and the vacuum generator `1_(−1)−1`, and the quotient `F_n`; prove the ideal is two-sided using the deep Lie-ideal and central-vacuum properties. Give F_n its left parabolic action and cyclic vector `[1]`. For every weak target W and `w∈Ω_n(W)` of 2.4 construct the P_n-map `F_n→W` sending `[1]` to w, proving all the stated annihilator/vacuum relations and uniqueness from cyclic generation. Map this through the same induced Jacobi-defect quotient to obtain a weak module G_n and vector v_n with a forward all-mode map G_n→W sending v_n to w. Prove its bottom formula and naturality for every weak target, not only admissible or ordinary targets.

Keep the additional representing assertion explicit: to conclude `Hom_V(G_n,W)≃Ω_n(W)` prove `v_n∈Ω_n(G_n)`, exact evaluation range and uniqueness from the full generated bottom. Existence of a forward map alone does not prove this bijection. The free vector is not a prescribed A_n-module E; 3.4a retains its A_n action, balancing and weight/bottom hypotheses. Neither construction gives a finite-length projective object or an essential epimorphism in 4.3b. Those covers remain independent prerequisites of 7.2a.

*Needs:* §§1.2b, 2.4, 3.0; the prerequisites at the start of this layer.

### 3.1

Construct universal admissible induction from A(V)-modules and its canonical
irreducible quotient for simple input. Prove the bottom-space and universal
properties; zero input yields the zero module, not a nonzero bottom.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 3.1a

On the canonical carriers of 3.0a and the actual algebra comparison of
2.2a, construct the induction functor U↦M(U) for every A(V)-module U,
including U=0. Prove the admissible level-zero identification `M(U)(0)≃U`,
its A(V)-action, generation by that level and compatibility with input
maps, identity and composition. Prove `M(0)≃0`; a realized nonzero
lowest-weight bundle is only the nonzero specialization of this functor.
Do not identify admissible levels with finite-dimensional conformal
eigenspaces or assert `Ω_0(M(U))=M(U)(0)`.

For every weak target W and every A(V)-map `φ:U→Ω_0(W)`, construct the
unique all-mode map `φ̄:M(U)→W` restricting to φ on the canonical bottom.
Prove the natural linear equivalence

`Hom_V(M(U),W) ≃ Hom_(A(V))(U,Ω_0(W))`.

On a homogeneous v of weight d in the level-n balanced piece, the formula
is `φ̄([v]⊗u)=v_(d−n−1)φ(u)`; the vacuum at n=0 gives φ(u).
Prove quotient descent, balancing and all-state mode preservation, then
uniqueness from actual generation. This universal property includes every
weak target W; any separately constructed admissibly graded specialization
must agree with it on their common domain.
Source: Dong–Jiang math/0601626v2, Lemma 4.1, Corollary 4.2,
Theorem 4.13 and Corollary 4.14, specialized to level zero. Keep its higher
level nonfactoring restriction in 3.4; no A_(−1) is introduced at zero.
Zero input is handled directly, without a nonzero-bottom conclusion.

*Needs:* §§2.2a, 3.0a; the prerequisites at the start of this layer.

### 3.2

Prove bottom simplicity, recovery and the injective correspondence using
actual generated submodules. Prove uniqueness of the irreducible module from its
bottom before using existence of every abstract simple input.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 3.2a

For the canonical admissible induced module M(U), generated by its identified level-zero A(V)-module U, let J(U) be the sum of all graded mode-stable submodules whose level-zero intersection is zero. Prove that the sum is mode-stable and graded, that its intersection with level zero is zero, and that it is maximal in that specified class. Do not replace the class by arbitrary ungraded subspaces. Define `L(U)=M(U)/J(U)` and prove its actual bottom formula and quotient universal properties.

For a nonzero simple A(V)-module U, prove L(U) is irreducible in the precise admissible/weak correspondence class and retains U as normalized bottom. For every irreducible admissible target W generated by its normalized nonzero bottom and an A(V)-isomorphism `U≃W(0)`, construct the induced map, prove surjectivity, identify its kernel with J(U), and produce the actual all-mode quotient isomorphism L(U)≃W and bottom formula. State grade preservation of the induced map or prove it from the matching grading/weight hypotheses; all-mode preservation by itself does not preserve an arbitrary level grading. Ordinary matched realizations retain the actual bottom injection/PBW, scalar L(0) and finite-weight hypotheses.

Prove simplicity of the bottom of every nonzero irreducible target in this correspondence class without adding semisimplicity of A(V). Both directions require the generation/kernel recovery theorem. An isomorphism of bottoms does not identify arbitrary induced modules with their irreducible quotients.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 3.3

Prove induction for arbitrary A(V)-modules and the full correspondence
between simple A(V)-modules and irreducible admissible V-modules, with the
normalized nonzero bottom. Its C₂-cofinite ordinary specialization is constructed in
4.2a after the spanning and finite-piece suppliers.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 3.3a

Construct the zero-inclusive induction functor for all A(V)-modules, with M(0)=0, then restrict the irreducible realization to nonzero simple A(V)-modules. On canonical isomorphism classes prove the bijection between all such simple inputs and irreducible admissible V-modules with normalized nonzero bottom: every simple input has an actual realization, every target has simple bottom, and the two maps satisfy both inverse laws through 3.2a's recovery isomorphism. Normalize the lowest nonzero admissible level at zero; do not omit any irreducible admissible target because its initial chosen grading was shifted. An image-defined subset of realized bottoms is not the set of all abstract simple A(V)-modules.

The ordinary C₂-cofinite specialization additionally supplies scalar L(0), actual eigenspace decomposition, finite pieces and lower truncation for every newly constructed simple-input realization, through 4.1/4.2a. Transporting finite pieces from an already realized ordinary target does not prove them for every abstract simple input. Retain the PBW/bottom injection and all carried weight hypotheses. The general admissible correspondence does not acquire ordinary finiteness or semisimplicity assumptions. No induction functor into only nonzero realized bundles can include the zero input.

*Needs:* §3.2a; the prerequisites at the start of this layer.

### 3.4

Construct higher induction L_n, its canonical quotients and natural maps.
State each restriction of the higher correspondence explicitly: simple
A_n-modules must not factor through A_(n−1); nonzero admissible VOA objects have normalized nonzero level zero, must have
nonzero level n, and must be generated at level n. For decomposable input, state the
submodule condition rather than merely that the whole module does not factor.
Prove indecomposable induction and every-summand generation where used.

For the restricted general equivalence, use
Ω_j(L_n(U))=⊕_(k≤j)L_n(U)(k) for j=n,n−1, the nonfactoring submodule condition,
and the VOA-side condition w=0 iff its generated submodule misses level n.
Prove the natural unit/counit. With generation and Ω identities alone, prove
only the canonical quotient statement. At n=0, use A_0=A(V), Ω_(−1)=0
and the separate Zhu correspondence of 3.1–3.3; no algebra A_(−1) is used.
Treat zero objects explicitly;
do not claim an unrestricted equivalence for all indecomposable modules.
Source: Dong–Li–Mason, Theorem 4.9, with the corrected restrictions in
Barron–Vander Werf–Yang, Theorems 3.1/3.7/3.11 and Corollary 3.13.

*Needs:* §§3.1, 3.3; the prerequisites at the start of this layer.

### 3.4a

Separately construct the higher universal induced module M_n(E)
for an A_n(V)-module E, with its actual map E→Ω_n(M_n(E)) and
natural extension of A_n-maps E→Ω_n(W) to all-mode maps M_n(E)→W.
Compare the level-n parabolic/enveloping and VOA Jacobi-defect quotients
with the full Ω_n action of 2.4. Treat E=0 directly. This universal
induction is distinct from the restricted irreducible/indecomposable
L_n correspondence of 3.4; do not silently impose or discard its
nonfactoring, level and every-summand conditions.

For the selected finite-dimensional homogeneous projective input used
in 4.3b, prove the precise unit/bottom embedding, generalized grading,
finite-length and weight comparisons before invoking projectivity.
Do not assert nonzero bottom or a level-isomorphism for every abstract
input without the matching hypotheses. Source: Huang, 0712.4109v1,
Theorem 3.5/Remark 3.6, Propositions 3.7/3.21 and Corollary 3.17 and Theorem 3.22;
M_n there denotes the VOA quotient called barred M_n in DLM.
**Needs:** 2.4's actual Ω_n action and 3.0's higher parabolic/PBW
induction; finite-length specialization additionally uses 4.1.

## Layer 4: C₂ and finite representation theory

**Needs:** 4.0 uses a complex formal VA and its creation/translation/skew/full
mode identities, without conformal data or Zhu theory. Finite-Zhu and module
finiteness use Layers 1–2 and the indicated bottom/spectral suppliers. They do
not wait for unrestricted induction or an already constructed tensor product.

### 4.0 The C₂ Poisson quotient

Construct R_V=V/C₂(V), with [u][v]=[u_(−1)v] and
{[u],[v]}=[u_(0)v]. Prove translates and all u_(−m)v, m≥2, lie in C₂;
both-variable descent, bilinearity, commutative associative unital algebra laws,
Lie alternation/Jacobi and Leibniz. Use canonical algebra/Lie/Poisson APIs.
C₂ is not asserted stable under all modes. Build functoriality for native VA
morphisms, identity/composition and naturality. Graded specialization supplies
homogeneity, internal quotient grading, product degree and bracket degree −1.

Express C₂-cofiniteness by Module.Finite ℂ R_V. Prove the all-level
rank-one Heisenberg example is not C₂-cofinite by independence of the classes
of a_(−1)^n vacuum. This example is not a prerequisite of the raw quotient.

**Check:** For a commutative ℂ-algebra B with zero derivation, the canonical
commutative VA has C₂(B)=0, quotient algebra B and zero quotient bracket.
No conformal or finite-dimensional hypothesis is needed for this check.

For a weak module M, use C₁(M)=span{u_(−1)m: u homogeneous of positive
weight, m∈M} and C₂(M)=span{u_(−2)m: u∈V, m∈M}; state the hypotheses of
each cofiniteness implication. This C₁(M) convention is distinct from state
C₁(V) conventions involving translation. Quasi-finite-dimensionality means
that for every real R the sum of generalized-weight spaces with Re(α)≤R is
finite-dimensional. Prove it under the finite-coset/lower-bound hypotheses used.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 4.0a

Construct the Poisson trace quotient HP₀(R_V)=R_V/{R_V,R_V}, where
the denominator is the linear span of all brackets. It need not be an ideal,
so this is a quotient vector space, not an asserted quotient algebra. Prove
functoriality and the identification of its dual with Poisson traces. Prove
that C₂-cofiniteness implies finite-dimensional HP₀(R_V).

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 4.0b

For a finitely strongly generated complex VA, prove that R_V is a
finitely generated Poisson algebra. Define its associated affine variety
X_V=Specm(R_V) and quasi-lisseness by finitely many symplectic leaves; compare
this closed-point variety with the canonical affine-scheme representation
without conflating the two. Supply the Etingof–Schedler theorem: for a
finitely generated complex Poisson algebra R whose Specm has finitely many
symplectic leaves, dim_ℂ(R/{R,R}) is finite. Specialize it to R_V and feed 4.0a.
The geometric theorem, strong-generation bridge and leaf/closed-point
comparison remain explicit suppliers, not consequences of the maintained
finite-dimensionality predicate. Source: Arakawa–Kawasetsu, Definition 2.1
and Theorem 2.2. This geometric route does not require tensor products.

*Needs:* §4.0a; the prerequisites at the start of this layer.

### 4.0c

Construct the canonical decreasing Li filtration for any complex formal
VA and weak module M: E_p(M) is spanned by
u¹_(−1−k₁)⋯uʳ_(−1−kᵣ)m with all k_i≥0 and Σk_i≥p, using all states
and m∈M; set E_p(M)=M for p≤0. For V use its adjoint module. Prove
decreasingness, translation E_p(V)→E_(p+1)(V), and the mode estimates
u_(n)E_s(M)⊆E_(r+s−n−1)(M) for u∈E_r(V), with the stronger
E_(r+s−n)(M) bound for n≥0. Prove E₁(M)=C₂(M), not merely an inclusion.

On gr_E(V)=⊕_(p≥0)E_p(V)/E_(p+1)(V), descend the (−1)-product to a
commutative unital associative algebra, translation to a derivation of degree 1,
and the nonnegative products to a Poisson vertex algebra. Its n-th product
has Li degree r+s−n; negative target degrees are zero. Prove eventual mode
truncation, sesquilinearity, Leibniz, skew and Jacobi on the actual quotients.
If using λ-brackets, prove [a_λb]=Σ_(n≥0)λ^n(a_(n)b)/n! and its
compatibility with the mode identities; truncation makes this a polynomial.
Identify Li degree zero with R_V as a Poisson algebra using the descended
(−1)-product and zero mode. This degree is distinct from conformal weight 0.
Build naturality for VA morphisms and the induced gr_E(V)-module action on
gr_E(M). Source: Li, Definition 2.7, Proposition 2.11, Theorem 2.12,
Proposition 2.13, Corollary 3.6 and Proposition 3.8.

In the matched conformally graded CFT specialization, construct the fixed-weight
bigrading of the same Li associated graded. Product adds Li and conformal
degrees, translation shifts both by 1, and the n-th Poisson mode has conformal
degree N+M−n−1. Prove the degree-zero identification with R_V preserves
algebra and bracket operations, including conformal weight zero. Finite
weight slices are a specialization, not a hypothesis of the generic Li
filtration theorem. Use 0.2a's canonical field/mode dictionary and the
shared Poisson-vertex APIs on the same carrier.

*Needs:* §0.2a; the prerequisites at the start of this layer.

### 4.0d

Construct the natural differential-algebra map
arcAlgebra ℂ R_V→gr_E(V), sending the order-r jet of [u] to
∂^r([u])/r!. Consume [JetSchemesAndArcSpaces](../JetSchemesAndArcSpaces/README.md)
0.2,1.1–1.5,2.4 for
Hasse–Schmidt jets, arbitrary-algebra arc direct limits and translation.
Prove the source/target presentation and coordinate normalization, relation
descent and naturality; a finite-jet algebra map is not an asserted
differential map on a fixed truncation. On the arc algebra construct or
consume the generic Poisson-vertex extension of the base Poisson algebra:
order-zero zero-products are the base brackets, positive products vanish,
and translation/Leibniz determine derivative and polynomial products.
Prove well-definedness on presentation relations and compatibility of the
arc-to-Li map on all products, not just on generators. The source
InfiniteLiPoisson.lean comparison takes a supplied arc Poisson-vertex
structure and its normalization; it does not itself prove this generic
existence theorem. Generic jet/arc constructions remain on their canonical
supplier carriers; this target owns their VOA comparison.

Prove gr_E(V) is generated as a differential algebra by Li degree zero,
using Li Lemma 4.2 and Corollary 4.3. Deduce the generic arc-to-Li map is
surjective over ℂ, without a C₂-cofiniteness or classical-freeness assumption.
Treat injectivity/classical freeness as a separate theorem for each stated
class of VOAs. A presentation map or a Hilbert-series bound does not establish
it. For a finite graded dimension argument supply a proved graded surjection,
finite pieces, matching bidegrees and equality of dimensions. Source
ClassicalFreeness.lean constructs the presentation map; inspect the separate
generation and no-extra-relations providers before specializing it.

*Needs:* §4.0c; JetSchemesAndArcSpaces §§0.2, 1.1–1.5, 2.4;
the prerequisites at the start of this layer.

### 4.0e

Construct the full Li associated-graded module and its natural quotient comparisons.

For every complex formal vertex algebra V and actual weak module M, construct gr_E(M)=⊕_(p≥0)E_p(M)/E_(p+1)(M) over the existing gr_E(V), using 4.0c's all-state decreasing Li filtration. Prove the associative-module action [u]·[m]=[u_(−1)m] at degree r+s and the nonnegative vertex-Lie modes [u]_(n)[m]=[u_(n)m] at degree r+s−n. Negative graded pieces are zero. Establish representative independence using both Li mode bounds, unit/associativity, eventual truncation, the state-translation derivative law, the vertex-Lie commutator and the compatibility with associative multiplication. Use Li Definition 2.3's vertex-Poisson module convention. M needs no additional translation operator; a module-side sesquilinearity/derivation axiom requiring such an operator is a separate strengthened structure, not supplied by arbitrary weak modules. State any extra modern Poisson-vertex module convention and prove its comparison separately.

Identify the degree-zero associative R_V-module with Q_M=M/C₂(M), using E₁(M)=C₂(M). Descend the zero-mode Lie action on Q_M and prove its Poisson-module Leibniz/compatibility identities. Compare both actual quotient actions with gr_E(M)'s degree-zero action. Do not assert C₂(M) stable under every VOA mode. Positive nonnegative products at Li degree zero vanish in the associated graded; this does not say the original higher VOA modes vanish.

Every actual module morphism preserves E_p by its all-state mode formula; construct the graded morphism, identity/composition and naturality of the quotient/module actions. For an invariant K≤M and q:M→M/K, prove E_p(M/K)=q(E_p(M)) for all p by lifting each finite negative-mode word. Give K the induced filtration F_pK=K∩E_p(M). Prove the graded sequence 0→gr_F(K)→gr_E(M)→gr_E(M/K)→0 exact degreewise, and natural for the actual inclusion/projection and all graded module modes. Intrinsic E_p(K)⊆F_pK, but equality is an additional strictness theorem; do not claim 0→gr_E(K)→gr_E(M) always exact. Construct the comparison gr_E(K)→gr_F(K), retaining its possible kernel. A module isomorphism preserves intrinsic Li filtration in both directions.

Check the strictness boundary on the commutative differential-algebra VA of R=ℂ[x] with D=x·d/dx, its multiplication module M=R and the invariant submodule K=xR. Here the actual fields are Y_M(a,z)m=(exp(zD)a)m. The negative-two action is D(a)m, so E₁(M)=xR while intrinsic E₁(K)=x²R and K∩E₁(M)=xR. Thus degree-zero gr_E(K)=xR/x²R is nonzero, but its inclusion-induced map to gr_E(M)_0=R/xR is zero. This explicitly rules out a general injectivity claim for the intrinsic associated-graded map. No module-side translation or conformal structure is used.

Needs: 1.1–1.2's all-state subquotient/morphism structures and 4.0c's actual quotient mode bounds. No conformal weights, C₂-cofiniteness, finite pieces, semisimplicity, tensor objects or independent translation on M. Generic vertex-Poisson APIs retain canonical ownership; this target owns the VA/module comparison. Source: Li Definitions 2.2–2.3, Proposition 2.13, Corollary 3.6. The filtration-exactness comparison is a formal quotient deduction, not a separate exactness theorem attributed to Li.

*Needs:* §§1.1–1.2, 4.0c; the prerequisites at the start of this layer.


### 4.0f

Prove degree-zero generation and the uniform all-C_n cofiniteness consequence.

For the same arbitrary V, M, prove gr_E(M) is generated as an associative gr_E(V)-module by Q_M in degree zero. For p≥1 use E_p(M)=span{u_(−2−i)m : 0≤i≤p−1,m∈E_(p−1−i)(M)} and the exact quotient identity [u_(−2−i)m]=∂^(i+1)[u]/(i+1)!·[m]. Induction yields the natural graded surjection gr_E(V)⊗_(R_V)Q_M→gr_E(M), with [a]⊗[m]↦[a]·[m]. The balanced tensor product has its actual R_V action and Q_M has degree zero. Prove balancing, naturality and surjectivity; retain its kernel and do not claim freeness or a vertex-Poisson module structure on this tensor presentation without a separate construction. Source: Li Lemma 4.2 and equation 4.7.

Under the two hypotheses dimℂ(V/C₂(V))<∞ and dimℂ(M/C₂(M))<∞, derive finite-dimensional Li graded pieces and finite-dimensional M/E_p(M) for every p. For n≥2 set b_n=1+(n−2)·2^(n−2), and prove the safe positive bound E_(b_n)(M)⊆C_n(M), hence the inclusion for every p≥b_n by decreasingness. Retain C_n(M)⊆E_(n−1)(M), and treat n=2 using E₁(M)=C₂(M). Use Li Lemma 2.9 to replace positive Li pieces by nonempty words with every excess k_i≥1. For these words either some k_i≥n−1 or, since all k_i≤n−2 and their sum exceeds (n−2)·2^(n−2), there are at least 2^(n−2) positive-excess factors; apply Li Proposition 3.4 and its stability/reordering lemmas. Li v1 equation 3.12 prints a threshold 0 at n=2; do not infer E₀(M)=M⊆C₂(M) from that unqualified endpoint. Its proof uses a nonempty positive-excess word, which covers positive Li degree. The safe positive threshold and separate E₁ comparison retain the all-n conclusion without that false zero-degree claim. Thus dimℂ(M/C_n(M))<∞ for every n≥2. State C_n(M)=span{u_(−n)m} with all u∈V,m∈M. Provide the analogous adjoint result for V. These are Li Propositions 4.4–4.5, valid for arbitrary VA/weak modules under their stated cofiniteness assumptions. A hypothesis on V alone does not supply module C₂-cofiniteness. Use 4.1 only to derive the independent module cofiniteness input in its selected VOA finite-theory application, and retain general all-state/zero-conformal-weight representatives.

Acceptance: full graded-module actions/morphism naturality, intrinsic-versus-induced filtration comparison and exact quotient sequence, natural degree zero-generated surjection, and all-n cofiniteness with exact filtration indices. The adjoint/weak-module generic routes precede the conformal/Huang and tensor branches. Existing arc-to-Li/classical-freeness targets remain separate; no claimed injectivity/freeness or global module translation is introduced.

*Needs:* §§4.0c, 4.0e; the prerequisites at the start of this layer.


### 4.1

For a C₂-cofinite nonnegatively graded VOA, prove finite Zhu dimension,
finitely many ordinary simple types, finite length, finite generation and the
needed module-cofiniteness results. Prove both directions between all
grading-restricted generalized modules and finitely generated weak modules.
Do not start that equivalence by assuming finite generation.

The forward route uses finite Zhu conformal roots and a finite weight detector:
if every strict stable P<Q differs on a finite set S of finite weight pieces,
bound composition length by Σ_(α∈S)dim M_[α]. Construct the ordinary cyclic
submodule and show its modes exhaust the cyclic span. The reverse route proves
generalized grading, finite pieces and lower bounds for arbitrary finitely
generated weak modules through genuine spanning and finite-length induction.
These routes do not require semisimplicity or finite total dimension.
Source: McRae, Proposition 2.11 and §2.3; use the nonnegative grading and
module conventions stated there rather than silently restricting to CFT type.

For general nonnegative grading, retain zero-weight homogeneous C₂
representatives in strict-decrease spanning/counting and C_m quotient proofs.
Use word length to control same-weight steps; lower-weight replacement errors
need not preserve length. A CFT positive-generator proof does not supply the
general zero-weight case. Supply the separate arbitrary-weak spectral/global
bound theorem when used, without adding finite generation as a premise.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 4.2a

Under C₂-cofiniteness, construct the ordinary Zhu realization of each
simple A(V)-module, with finite pieces using actual spanning, PBW and spectral suppliers. Supply the all-state
finite homogeneous C_m quotients needed in this proof, m≥2; positive-generator
arguments are only their CFT specialization. Compare this with the unrestricted
admissible realization of 3.3. Nonsemisimple conformal-class action on
a general A(V)-module does not produce an ordinary realization.

*Needs:* §3.3; the prerequisites at the start of this layer.

### 4.2b

Prove the complete-reducibility/rationality comparisons actually used and
the higher-Zhu semisimple characterization with all n conditions.
Source: Dong–Li–Mason, Theorems 4.10–4.11. Semisimplicity of A_0 alone
is not substituted for the all-n characterization.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 4.2c

Under the quasi-lisse conformal hypotheses of Arakawa–Kawasetsu
Theorem 4.1, prove finitely many isomorphism classes of simple ordinary
modules. Construct the filtered Zhu algebra and the Poisson surjection
R_V→gr A(V), inherit finite symplectic leaves on its associated variety,
and supply the filtered-quantization finite-simple-representation theorem
used there (Etingof–Schedler Theorem 1.4). Combine it with the actual ordinary
Zhu correspondence. This quantization supplier is distinct from 4.0a's
finite-dimensional HP₀ theorem. Preserve ordinary semisimple L(0), finite
weight pieces and lower truncation on each weight coset; do not infer
rationality, finite length of every weak module, or tensor rigidity.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 4.3 Actual Hom and intertwiner finiteness

Prove ordinary Hom finiteness by a realized eigenvector evaluation,
mode-stable kernel and finite target weight piece. Supply finite simple types,
split decompositions and bounded multiplicities separately. Prove logarithmic
fusion finiteness before constructing tensor products: finite exceptional
input weights, Artinian no-high-submodule bounds, finite low target weights
and local log-degree bounds give a finite evaluation injection. Derive
categorical Hom finiteness from the vacuum-intertwiner equivalence and
compatible-Hom bounds from the actual compatible inclusion of 1.7. Supply dual
finite generation/enough-injectives when required; do not assume finiteness
of the future tensor object.

*Needs:* §1.7; the prerequisites at the start of this layer.

### 4.3a

For a canonical CFT-type C₂-cofinite VOA V, and three grading-restricted generalized V-modules A,B,C whose actual underlying weak actions are finitely generated, prove finite dimension of the full space `LogIntertwining_V(A,B;C)` of 1.6b, with all complex modes and every logarithmic power. A chosen grading must agree with actual maximal generalized L(0)-eigenspaces; finite-length weak modules enter this statement only after supplying that grading, lower truncation, finite pieces and finite generation. These are independent suppliers, not consequences of the desired fusion-finiteness conclusion.

Also prove the finite-data criterion on canonical carriers. Require finite input weight sets F₁,F₂ such that outside them the actual input weight spaces lie in their C₂ parts; a real threshold b such that any stable output submodule with all projections at real weights below b zero is zero; and a finite F₃ containing all nonzero output weights with real part below b. For each triple (α₁,α₂,α₃) derive the needed uniform logarithmic-degree cutoff from the actual generalized-weight nilpotence/truncation inputs. Restriction of an operator at mode `α₁+α₂−α₃−1` and those log degrees defines a linear evaluation map into the finite product of bilinear maps `A_[α₁]×B_[α₂]→C_[α₃]`. Prove its injectivity by C₂ reduction, full logarithmic Jacobi/derivative identities and the stable-image argument: vanishing of the finite restrictions forces every mode/log coefficient to vanish. Finite restrictions alone do not give injectivity without these hypotheses.

Use 4.1 to derive the finite-generation/length premises for the selected canonical category. Retain its independent general nonnegative-grading proof; the CFT/global-real-bound specialization above does not replace that broader branch. When the target is a finitely generated restricted contragredient, first identify its actual restricted dual. Transfer finiteness to P(z)-maps through 1.7's full all-log reconstruction equivalence, not merely the log-zero part. No future tensor object, analytic convergence or semisimplicity is assumed. *Needs:* 0.1–0.2, 1.2–1.3, 1.6b–1.7, 4.1 and 4.3's finite evaluation suppliers. Source: Huang 0712.4109v1 Proposition 4.4, with category hypotheses explicitly retained and derived through Proposition 4.1.

### 4.3b

Construct actual projective covers for the simple modules needed in
7.2's logarithmic category. For each simple L, construct an object P_L
of the same finite-length category and an essential surjection p_L:P_L→L.
Prove its lifting property against every epimorphism in that category;
an abstract finite-type count or enough injectives is not this supplier.
For the Huang route, retain C₁-cofiniteness and an integer N>0 bounding
differences of real lowest weights, together with finite-dimensional
A_N(V). Select the finite-dimensional homogeneous projective A_N(V)-module
E whose weight is the lowest weight of the specified irreducible L.
Construct E by decomposing the finite-dimensional regular A_N-module
into indecomposable projective summands and comparing the generalized
eigenspaces of its central conformal class. Select a summand with nonzero
map to L's lowest-weight piece and prove that map is surjective. These
finite-algebra construction and weight comparisons belong to this target;
an unnamed projective-cover theorem is not supplied as an extra premise.
Construct its actual higher universal induction M_N(E) from 3.4a,
then prove finite length and the
full-category lifting and cover properties. Consume 3.3's actual induction
only for its level-zero specialization; the cover construction uses
2.4's higher algebra/Ω_N action, 3.4a's M_N(E) and 4.1's
spectral/finite-length suppliers. Theorem 3.22's projectivity applies to
that selected E, not every projective A_N-module. Do not identify M_N(E)
with the restricted L_N(E) of 3.4 without its separate comparisons.
On the positive-energy C₂
specialization derive these assumptions, rather than add them silently
to the general nonnegative endpoint. Covers here precede tensor existence.
**Needs:** 2.4, 3.4–3.4a's exact higher universal induction and domain
comparisons, 4.1's category/weight suppliers and canonical finite-dimensional
algebra/linear-map structures; no Layer 7 object.
Source: Huang, 0712.4109v1, Theorems 3.22–3.23 and Proposition 4.1.

### 4.3c

Establish the actual finite abelian category and its finite algebra comparison.

For the category C of grading-restricted generalized modules with actual all-mode morphisms, prove essential smallness, ℂ-linearity and the abelian axioms using actual kernels, cokernels, finite biproducts and image/coimage comparisons of 1.1–1.2. Every such construction must remain in C with maximal generalized weights and the stated support/lower bounds. An additive carrier or a collection of finite-length modules alone is not an abelian-category instance.

Under Huang 0712.4109v1 Theorem 3.24's hypotheses — state C₁-cofiniteness, a positive integer N bounding the absolute differences of real lowest weights of irreducibles, and finite-dimensional A_N(V) — derive finite length, finitely many simple isomorphism classes, finite-dimensional actual Hom spaces and enough projectives. Do not import Section 4's additional R-grading/module C₁ condition into 3.24. For the positive-energy C₂ specialization derive the required hypotheses by Proposition 4.1. Preserve 4.1's independent general nonnegative endpoint and its category comparison.

For Hom finiteness, decompose a finite generating family into finitely many actual homogeneous components, using invariance of the mode-generated submodule under L(0) and polynomial generalized-weight projection. Evaluation on those chosen generators embeds Hom_C(M,N) linearly into the finite product of N_[α] at the generator weights. Prove injectivity using all-mode preservation and generation, and finite-dimensionality using the actual target weight pieces. The alternative primary proof uses quasi-finite-dimensional restrictions below a real bound R; retain that hypothesis when using that proof. Do not assume every Hom is finite merely because each weight piece is finite.

Use 4.3b's simple projective covers and finite-length induction to construct an epimorphism from a finite direct sum of these covers to every object. For an extension 0→K→M→L→0 with L simple, lift the cover P_L→L through M→L, combine it with a previously constructed projective epimorphism onto K, and prove the combined map surjects onto M. Then P=⊕_i P_i is a projective generator; prove epimorphisms from finite direct sums of P and faithfulness of Hom(P,-), not just nonvanishing on simple objects. The source family is finite and chosen up to actual module isomorphism; no single-copy epimorphism P→M is asserted for every M.

Consume the generic finite-algebra comparison of FiniteTensorAndExactModuleCategories §0.1, without redefining its progenerator equivalence. This target owns its actual VOA specialization, ℂ-linearity, finite-dimensional algebra E=End_C(P), and the comparison of finite-length objects, all-mode morphisms, projectives and essential epimorphisms. Hom(P,M) is a right E-module by precomposition, f·a=f∘a; identify multiplication/composition conventions and the opposite algebra before using a left-module implementation. The finite algebra model is a consequence of the finite abelian structure, not a prerequisite used to circularly prove the VOA projective covers.

Needs: 1.1–1.2's actual abelian/weight closure, 4.1's length/types, 4.3b's covers, finite biproducts/linear Hom; FiniteTensorAndExactModuleCategories 0.1 only for the final generic finite-algebra equivalence. No tensor object, semisimplicity, simple vacuum, rigidity or analytic convergence is used. Acceptance: actual category instances, finite generator-evaluation injection, finite-sum projective epimorphisms, finite algebra and natural equivalence on the same module/morphism carriers. Source: Huang 0712.4109v1 Theorem 3.24; finite algebra supplier EGNO §1.8/DSPS Proposition 1.4 as qualified by its canonical owner.

*Needs:* §§1.1–1.2, 4.1, 4.3b; the prerequisites at the start of this layer.


## Layer 5: genus-one Zhu theory

**Needs:** Conformal/ordinary modules and Zhu theory, the used growth and
finite-family suppliers, and modular forms/complex-analysis/ODE APIs.
Ordinary traces do not depend on logarithmic coherence.
The ordinary branch 5.2–5.3 also uses the complete-reducibility comparison
of 4.2b; the nonsemisimple branch 5.4–5.5 has its separate higher-Zhu suppliers.

### 5.1 Square-bracket coordinates and traces

Construct square-bracket coordinates, graded traces, formal block
identities, all-state coefficient growth and analytic block inclusion,
retaining complex weights and q^h.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 5.1a

Build the fixed-primary Arakawa–Kawasetsu common-MLDE route using 4.0a,
without requiring the C₂/rationality branch 5.2. For a matched CFT-type VOA V
with finite-dimensional HP₀(R_V), fix a square-bracket primary state a of
integer weight Δ. Construct C[E₄,E₆], its exact modular grading, the
homogeneous square-bracket relation module and the common monic L[−2]
relation. Prove finite generation of the relation quotient, the Noetherian
step and the primary-insertion unitriangular Serre conversion. Use the
canonical scalar Serre derivative θ_k=(2πi)⁻¹d/dτ−kE₂/12 and iterates
θ_Δ^(i)=θ_(Δ+2i−2)⋯θ_Δ, with θ_Δ^(0)=id. Obtain an order s≥1 and
coefficients p_i∈M_(2(s−i))(SL₂(ℤ)) such that every eligible analytic
one-point block F satisfies, on the upper half-plane,

θ_Δ^(s)(F(a,τ))+Σ_(i<s)p_i(τ)θ_Δ^(i)(F(a,τ))=0.

Choose s and all p_i after a and before F. Prove the structural grading,
vacuum-weight and Serre-closure statements on the canonical CFT VOA and
its relation quotient. The fixed-primary and finite-dimensional HP₀
hypotheses remain; this is not arbitrary-state primary conversion.

*Needs:* §4.0a; the prerequisites at the start of this layer.

### 5.1b

For a quasi-lisse CFT-type VOA, use 4.0b and the ordinary-module trace
identity/convergence suppliers to place each actual trace with insertion a
in the common MLDE of 5.1a. Match the all-mode module, weight spaces,
zero-mode insertion and exp(2πi(h−c/24)τ) prefactor. Prove the formal trace
annihilates the square-bracket relations, convergence on the upper half-plane
and normal convergence on compact subsets after removing the exponential
prefactor, with the remaining power series holomorphic on |q|<1. For support
in several weight cosets, supply its finite decomposition and sum the actual
trace blocks; a single h+ℕ support is not assumed for every ordinary module.
A total tsum or a formal recurrence is insufficient. For the
vacuum insertion obtain the weight-zero character equation. Source:
Arakawa–Kawasetsu Proposition 5.2, Lemmas 5.3–5.6 and Theorems 5.1/5.7.
Their conical fractional-grading setting requires a separate extension of
the maintained integer-graded comparison. Ordinary traces lie in the common
solution space; neither equality with that space nor SL₂-stability follows
from this statement. Those are separate trace-span/transformation targets.

*Needs:* §§4.0b, 5.1a; the prerequisites at the start of this layer.

### 5.1c

Compare ordinary-module contragredient traces coefficientwise before
using any analytic evaluation. For homogeneous v∈V_k and each ordinary
weight α, write T_M(v,α)=tr_(M_α)(o_M(v)). Using 1.3's evaluation pairing,
the actual finite weight block and the opposite-coordinate mode formula,
prove

T_(M′)(v,α)=(-1)^k Σ_(j≥0)(1/j!)T_M(L(1)^jv,α).

The sum is finite by local nilpotence on V. The general graded VOA uses its
actual nilpotence cutoff; a CFT-specific cutoff k.toNat+1 requires its
matched nonnegative grading hypothesis. For quasi-primary v, L(1)v=0 reduces this to
T_(M′)(v,α)=(-1)^k T_M(v,α). This is a coefficient identity; the arbitrary-insertion analytic
comparison still requires the complete convergence hypotheses below.
Here k and L(1) use the original conformal grading. Supply 5.1's
square-coordinate comparison before combining this identity with 5.1a's
square-bracket primary MLDE; the two primary conditions are distinct.

For the vacuum obtain dim(M′_α)=dim(M_α), equality of the formal graded
dimensions and the same c/24-shifted character coefficients. Prove equality
of complete trace evaluations on each shared convergence domain using 5.1's
growth and HasSum suppliers. Preserve the same q variable and exponential
prefactor, and justify the finite-tower/sum interchange. Character equality
does not identify the modules. A generalized or pseudo-trace counterpart
requires its own Jordan/functional comparison; the ordinary source theorem
does not supply it by renaming weights.

*Needs:* §§1.3, 5.1, 5.1a; the prerequisites at the start of this layer.

### 5.1d

For an actual short exact sequence `0→A→B→C→0` of ordinary modules
over the same VOA, use 1.2b to prove exactness of every finite weight block.
For each state v, the all-mode maps intertwine the zero modes and preserve
the invariant subspace; prove
`tr_(B_α)(o_B(v))=tr_(A_α)(o_A(v))+tr_(C_α)(o_C(v))`.
The vacuum gives the dimension identity and coefficientwise graded-character
additivity with the same α and c/24 shift. Prove the arbitrary-insertion
trace identity on these same finite weight blocks; a dimension identity
alone is not the trace argument.

On a shared convergence domain, prove equality of the complete analytic
one-point evaluations using 5.1's summability/HasSum suppliers and the same
exponential normalization. Preserve finite weight-coset decompositions;
ordinary finite-dimensional pieces do not themselves supply convergence.
Exactness here is the actual input sequence, not rationality, a splitting,
an assumed resolution, or an equality of characters from which exactness
could be inferred.

*Needs:* §§1.2b, 5.1; the prerequisites at the start of this layer.

### 5.1e

Build the source-qualified ordered-spanning-to-character interface on
1.1–1.2's actual ordinary modules. Fix h∈ℂ, a finite homogeneous family
of generators of positive integer weights w_i≥1 and a finite homogeneous
bottom family u_j∈M_(h+β_j), with β_j∈ℕ. Require that the actual ordered
negative-mode monomials span M, including their all-mode module action and
weight identity. Repeated modes are allowed. Match each source weight block
with the canonical complex weight block by a linear equivalence preserving
its index, finite dimension and zero-mode action; compare c, h and the
exponential gauge α=h−c/24. Identical formal coefficients without these
maps do not provide this transport.

For multiplicities μ_(i,m)∈ℕ of finite support, the ordered monomial acting
on u_j has weight `h+β_j+Σ_(i,m)μ_(i,m)(w_i+m)`. Define its mode-depth
size `|μ|=Σ_(i,m)μ_(i,m)(m+1)`. Since w_i≥1, size is at most the weighted
increment. Project the homogeneous spanning family to M_(h+n); monomials
of another weight project to zero. Restriction to the finite box of g colors
and depths 1,…,n is injective on |μ|≤n, including n=0. With b bottom
vectors and p_g(n) the cumulative number of colored multiplicities of total
size at most n, prove the actual finite-dimensionality and all-index bound

`a_n=dim_ℂ M_(h+n) ≤ b p_g(n)`, for every n∈ℕ.

The bottom family need not be a basis. This is the VOA-owned dimension
comparison, not a numerical coefficient estimate or an assertion that every
ordinary module already has the required spanning data.

Use a proved all-index colored-count bound
`p_g(n)t^n≤exp(g t/(1−t)^2)` for 0<t<1 as the explicit arithmetic input
to the convergence adapter. Its source proof uses finite multiplicity boxes,
finite products of geometric sums and exponential bounds; no new partition
carrier or infinite-product construction is introduced here. Keep that
arithmetic lemma independent of module carriers. For each R>1 obtain
`a_n≤C_R R^n`, with `C_R=max(1,b exp(g R/(R−1)^2))`. At g=0 the count
is 1; at b=0 all weight pieces vanish; retain a_0 in all comparisons.

For q=exp(2πiτ), prove complete summability at every τ∈ℍ and normal
convergence on compact subsets of |q|<1 after removing the exponential
prefactor. For a compact radius r<1 choose 1<R<1/r and dominate by the
geometric series C_R(Rr)^n, treating r=0 separately. Obtain the actual
function `exp(2πiατ)Σ_(n≥0)(a_n:ℂ)q^n` and its complete HasSum identity,
then compare it with 5.1's vacuum trace in the same gauge. Single h+ℕ
support is required to identify the whole graded character; otherwise retain
the exact weight-coset decomposition. Natural coefficients and this
convergence statement supply neither arbitrary-insertion trace-norm bounds
nor global S covariance or candidate realization.

For the C₂-cofinite adjoint specialization retain the nonzero vacuum. For
the module specialization retain the conformal weight and finite homogeneous
bottom family generating by the stated negative modes. Ordinary irreducibility
does not replace that generation hypothesis. Removing it needs the separate
finite absorption of bounded nonnegative modes from the module spanning
argument. Non-strict ordered spanning is sufficient for this growth branch;
it does not supply the strict mode bounds used for C_m-cofiniteness or higher
Zhu finite-dimensionality in Layer 4.


**Canonical irreducible C₂-cofinite refinement.** For an actual ordinary
irreducible module over a C₂-cofinite VOA, construct a realized lowest
weight h and natural-shift support on that same module, then a finite
negative-mode generating seed family. Establish these claims through the
actual module/weight/action comparison before applying the source proofs;
C₂-cofiniteness alone is not a substitute for this comparison.

For the same canonical module with its realized h, assume a finite seed
family B generates by the specified negative-mode words and its nonzero
weight components have degrees h+β, β∈ℕ. Prove there is a finite
homogeneous family bot_j at h+β_j generating by those same words.
Use the actual internal direct-sum decomposition, project every seed to
its finitely many weight pieces and omit zeros. Prove generation of the
new family before applying the all-index dimension/growth theorem;
preserve carrier, module action, conformal weight and gauge α=h−c/24.
The finite family need not be linearly independent. This is the canonical
homogenization and growth adapter; its source expression is recorded below.

**Proof provenance for this refinement.** On the same-universe source
ordinary carrier M, fix `N:OrdVModule W M`, C₂-cofiniteness and
`N.IsIrreducible`. Reuse
the maintained `IrrModule` bundle and `IrrModule.toIrrLWModule`:
the underlying carrier, ordinary structure and irreducibility witness are
unchanged, with `toIrrLWModule_isMod` proved by rfl in the source. Use that
bundle's own chosen lowest weight h, together with its matching `isLow` and
nonzero realized-bottom witnesses, to obtain the same `HasConformalWeight`.
If an already fixed realized lowest weight h₀ is used, prove h=h₀ from
the two natural-shift support statements; do not assert equality of two
independent choices. The grading, vacuum trace and α=h−c/24 remain on the
same actual module, without a scalar or module-equivalence change.

`VOA.Huang.BuhlSpanning.exists_finite_lwGenerated_of_irreducibleLW`
(BuhlSpanningMain.lean) then supplies
a finite seed set B with `LWGenerated` on that same carrier. This is an
existing finite-absorption theorem; its existence construction is not owned
again by this roadmap. B is not supplied as a homogeneous family, so the
source expression for the canonical homogeneous adapter above is

`B.Finite ∧ LWGenerated N.toWeakModule B ∧ HasConformalWeight N h
 → ∃ finite homogeneous bot_j∈N.weight(h+β_j), β_j∈ℕ,
      LWGenerated N.toWeakModule (range bot)`.

Decompose each finite seed into its finitely many actual weight components
using the internal direct sum. Omit zero components; their finite union
B′ spans B, and `HasConformalWeight` gives a natural degree β_j for every
nonzero component. Enumerate this family with a finite index, allowing
duplicate values or use the finite image. Prove generation transport before
applying the source finite-bottom growth theorem: `B⊆span B′` gives
`B⊆Gfil B′ 0`; induct on each admissible negative-mode word using
`Gfil_prepend` and `Gfil_antitone` to remain in `Gfil B′ 0`. The defining
word span gives `Gfil B 0≤Gfil B′ 0`, hence `LWGenerated` transfers.
Do not use a closure lemma whose premise already assumes `LWGenerated B′`.

The resulting finite homogeneous family is the input of
`VOA.subexponentialCoeffs_of_C2Cofinite` (BuhlSpanningC2.lean),
with its exact conformal
weight, degree, membership and generation hypotheses. The original positive
generator/ordered-span comparisons and 4.1's actual mode transport remain
required where used. This irreducible C₂ branch does not remove the explicit
generation hypotheses for arbitrary ordinary modules, generalize the bundle
to a different carrier universe, or establish arbitrary-insertion growth,
S covariance or candidate realization. The adapter and full canonical native
transport remain proof obligations.

Source proof material at maintained Lean_VOA pin
`72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1`: Rationality.lean's `IrrModule`;
LowestWeightExistence.lean's `toIrrLWModule` and same-structure theorem;
BuhlSpanningMain.lean's finite irreducible lowest-weight generation;
LiFiltration.lean's `mem_Gfil_of_mem_B`, `Gfil_prepend` and `Gfil_antitone`;
and the finite-bottom module theorem in BuhlSpanningC2.lean. Reuse the actual
direct-sum decomposition suppliers when implementing the homogeneous adapter.
Original Fedor K. Popov/Apache 2.0 attribution is retained. Source theorem
bodies are proof provenance, not independent maintained-closure validation.

**Needs:** 1.1–1.2's actual module, grading and finite weight-block comparisons;
4.1's ordered-spanning construction with the stated positive-generator and
finite-bottom hypotheses; the explicit all-index colored-count lemma;
finite homogeneous-span projection, geometric summability and normal power
series convergence. The numerical radius-majorant specialization remains
with CertifiedModularFunctionComputation §4.2; this interface adds no reverse
dependency on that consumer. Proof material: maintained
Characters/Modularity/GrowthBound.lean's `PBWSpanningData`,
`finrank_weight_le_of_pbw` and `subexponentialCoeffs_of_pbw`,
ConvergenceBridge.lean's `qSummable_gradedDim`, and BuhlSpanningC2.lean's
separate adjoint and finite-bottom module results. Compare their exact
hypotheses rather than transporting their names or file-level status labels.
The source proof hypotheses and canonical carrier/trace transport are separate required comparisons.

### 5.1f

Build a separate C₂ formal-block-system route for arbitrary-insertion
coefficient growth, starting with the matched CFT-type source specialization.
Let S be the actual linear formal one-point trace with shifted coefficient
support α+ℕ. Prove its square-bracket vanishing, negative-mode relation and
q-derivative identities using the canonical zero modes, finite weight-block
traces and truncation. Retain the finite cutoffs in every mode sum. A linear
map called a block or a total finite-sum operation does not supply these
identities. Compare vacuum grading zero with the canonical VOA axioms.

Over the ring of the exact Eisenstein coefficient series, construct the
formal relation quotient and prove its C₂ finite generation. Push its finite
generating family to the actual block-value span and prove q-derivative
stability, including the product rule. Extend coefficients to power series
whose coefficient norms are subexponential. Obtain a finite generating
family y and a matrix A(q) over that ring, with `qD(y)=A(q)y`, and express
every S(v) as a finite power-series combination of y. This is a generating
family, not an asserted free basis. Prove each ring/series action and shifted
coefficient comparison on the existing carriers.

For coefficient sequences z_k(n) of y and a_kl(j) of A, prove the exact system

`(α+n)z_k(n)=Σ_l Σ_(0≤j≤n)a_kl(j)z_l(n−j)`.

Assume or supply the proved all-index subexponential norms of every a_kl.
Set `Z_n=Σ_k‖z_k(n)‖`, `B_j=Σ_(k,l)‖a_kl(j)‖` and K=B_0. Derive

`(‖α+n‖−K)Z_n ≤ Σ_(m<n)B_(n−m)Z_m`.

Since ‖α+n‖−K tends to infinity, use a geometric majorant after an explicit
finite cutoff to prove subexponential growth of every z_k. Retain all finite
initial and resonant indices; no inversion of α+n−A(0) is assumed. Finite
normally convergent convolutions and sums transfer the bound to every
S(v)(α+n), giving complete analytic one-point evaluations and compact normal
convergence as in 5.1e. Coefficient norms are used here; a bound for natural
vacuum dimensions alone does not bound an arbitrary insertion.

This route uses formal-block finite generation, not the finite bottom-family
hypothesis of 5.1e's module-PBW route. It neither proves that module generation
hypothesis nor converts arbitrary states by a square-bracket-primary
unitriangular formula. The primary common-MLDE branch 5.1a and the general
nonnegative/zero-weight spanning branch retain their own hypotheses.
**Needs:** 0.2a's conformal/field comparison, 5.1's exact square-bracket trace
relations, C₂ formal relation finite generation and Eisenstein-series
coefficient growth; finite q-system majorants and normal convolutions.
Source proof material: FormalBlockFinite.lean's `fg_blockSpan`,
BlockSystem.lean's `exists_system_matrix`, SystemGrowth.lean's
`subexponential_of_system`, and BlockGrowth.lean's `onePointSubexp_of_c2`.
Their carrier, finite-sum and source-hypothesis comparisons are explicit
transport obligations; source file-level status labels are not verification.

### 5.1g

Transport the translation law to complete actual functions with each
module's own exponent. For a finite ordinary-module family M_i, fix
α_i=h_i−c/24 and the proved support h_i+ℕ. Use 5.1e or 5.1f to define
`F_i(v,τ)=exp(2πiα_iτ)Σ_(n≥0)c_(i,v,n)q(τ)^n` with its complete HasSum.
For the vacuum use the actual natural dimension coefficients. At τ↦τ+1,
q is unchanged and the prefactor gives

`F_i(v,τ+1)=exp(2πiα_i)F_i(v,τ)`.

Prove the integer-translation versions and finite-family diagonal T law.
Different α_i remain separate throughout; repeated T eigenvalues and linear
relations among the functions are allowed. Complex α_i do not imply unit-circle
T eigenvalues. Any real/rational-exponent or finite-image conclusion needs
its own theorem. A formal translation identity for a total tsum supplies
an actual analytic transformation only after the complete convergence and
trace comparison. For T the weight automorphy factor is 1; the general
weight-k slash law remains separate.

If a full representation is independently supplied with this diagonal T
value, compare its actual group homomorphism and chosen basis with the
VVMF carrier. A multiplicative unital map from a group to square matrices
has unit images; prove the exact GL lift and coefficient/basis maps.
The T law alone neither constructs S nor proves the actual S transformation.
Full trace-span stability, independence and S covariance remain with 5.3,
and are not inferred from S/T relations or the translation subgroup.
**Needs:** 5.1e/5.1f's complete evaluations, exact exponent/support maps,
complex exponential periodicity, finite sums and representation-unit
transport. 
### 5.1h

Transport the complete analytic evaluator and formal-block equations on
one fixed actual module at a time. Set α=h−c/24 and let S(v) be the canonical
linear formal one-point trace. Supply its α+ℕ coefficient support and the
all-insertion coefficient-norm bounds from 5.1f. With c_(v,n)=S(v)(α+n), prove
that the complete HasSum evaluation is the same function as 5.1g's F(v,τ).
Use α for each module separately. Define its zero extension to ℂ outside
Im(z)>0 and prove local eventual equality with the upper-half-plane
function before comparing derivatives. No holomorphy across the real
boundary is required.

For every positive half-plane cutoff δ and each v, bound the unprefactored
terms by C(s·r)^n, where r=exp(−2πδ), 1<s and s·r<1. Retain the polynomial
factors n^k in the summable derivative majorants. On a compact subset of ℍ,
bound the entire exponential prefactor as well; a complex α gives no global
horizontal-strip bound for that prefactor. Prove holomorphy and exact
termwise differentiation of the same function. In particular, with
(qDeriv S(v))(e)=e·S(v)(e), prove

`dF(v,z)/dz=2πi·Eval_α(qDeriv S(v),z)`.

The exponent α belongs in qDeriv; differentiating only Σ c_(v,n)q^n omits
the prefactor contribution. A formal derivative identity or a totalized
tsum alone is insufficient. For repeated derivatives retain the actual
polynomial-in-(α+n) coefficient and a proved normal majorant.

Transport the exact lower support and normally summable convolution maps:
With E_f(z)=Σ_(j≥0)f(j)q(z)^j, define the supported convolution by
`(qConv f S(v))(α+n)=Σ_(0≤j≤n) f(j)c_(v,n−j)`, zero off α+ℕ.
Prove Eval_α(qConv f (S(v)),z)=E_f(z)·Eval_α(S(v),z).
Terms below the supported progression vanish. Prove the
all-index convolution equality and its absolute-summability hypotheses,
including the exact Eisenstein normalization. Evaluation of finite sums and
linear combinations uses their summability proofs. For mode-index finsums,
prove an actual truncation cutoff first and reduce to the corresponding
finite sum; do not commute an unsupported total finsum with evaluation.

These maps must send the canonical formal vanishing, [−2] and ω/q-derivative
equations to the analytic block equations for this very S and F. Construct
the analytic block, its globally linear square-weight normal form and its
comparison on homogeneous states. Match the (2πi) factors, G₂ anomaly and
Serre-derivative weight. This supplies the analytic input consumed by 5.3a;
S-slash stability, trace spanning and independence retain their separate
proofs and hypotheses. It introduces no primary-state assumption and does
not replace the general zero-weight or logarithmic/pseudo-trace branches.
**Needs:** 5.1's actual formal trace relations, 5.1f's all-insertion norms,
5.1g's exact exponent/evaluation and the existing analytic carrier; normal
series differentiation, lower-support convolution and proved mode cutoffs.

### 5.1i

For the matched self-modules of 0.3a–0.3d, give complete HasSum
identities for the actual vacuum traces and their analytic functions.
At τ∈ℍ put q=exp(2πiτ). Prove the oscillator trace is the analytic
realization of Π^r, the affine trace that of Π^d, and the lattice trace
that of Θ̂_L Π^r. Use QSeriesPartitionsAndMockModularForms §3.5's ordinary
partition realization and ThetaSeries §§3.1 and 3.3's actual theta
convergence/coefficient identities after its §2.4 model comparison.
Absolute Cauchy products identify every coefficient of these same traces.
For compact sets choose |q|<ρ<1; the positive-coefficient series at ρ
dominates every fixed-order differentiated series. Prove local uniform
convergence, holomorphy and differentiation, with the actual exponential
gauge retained. No finite coefficient agreement replaces these identities.

At the conformal endpoints actually established in 0.3a–0.3c, compare
Mathlib's eta(τ)=exp(2πiτ/24)∏_(m≥1)(1−q^m), using its nonvanishing on ℍ:

- Fock of rank r: exp(−2πirτ/24)Σ_n dim F_n q^n=eta(τ)^(−r).
- Noncritical affine vacuum: exp(−2πicτ/24)Σ_n dim Vκ_n q^n
  =exp(2πi(d−c)τ/24)eta(τ)^(−d), with c=kd/(k+h).
- Even positive-definite lattice of rank r:
  exp(−2πirτ/24)Σ_n dim(V_L)_n q^n=Θ_L(τ)/eta(τ)^r.

Fractional shifts mean the displayed exponentials in τ, not principal
powers of q on the punctured disc. The affine correction d−c is necessary.
For positive-rank k=0 Fock or critical affine level retain 0.3d's graded
identity without claiming a divided conformal trace. Rank-zero Fock and
lattice give the unit trace1. Preserve arbitrary lattice rank: the theta
convergence/expansion supplier does not require its separate even-rank
automorphy hypothesis.

This comparison supplies no new C₂-cofiniteness, rationality, finite MLDE
or full-group trace-stability theorem. In particular a non-unimodular
lattice's vacuum theta series alone is not its whole coset representation;
actual coset modules and the separate theta automorphy/Weil comparisons
are required for that stronger endpoint. The positive-rank Heisenberg
identity likewise is not an application of the C₂/rational Zhu route 5.2.

*Needs:* 0.3a–0.3d, the matched self-module/grading comparisons of 1.2a–1.2b,
and 5.1's actual trace dictionary; QSeriesPartitionsAndMockModularForms
§§1.6 and 3.5; ThetaSeries §§2.4, 3.1 and 3.3; Mathlib ModularForm.eta,
eta_q_eq_pow and eta_ne_zero, finite products of absolutely summable
series and compact-radius derivative bounds. Generic analytic products
and lattice theta theory keep their owners; the same-trace comparisons
are owned here, without a reverse dependency on candidate certificates.

### 5.2

Let V be nonnegatively graded and C₂-cofinite, and assume every
ℕ-gradable weak V-module is completely reducible. Use 4.2b to obtain the
semisimplicity of A(V) required by Zhu's theorem. Choose the finite family
of irreducible ordinary V-modules up to isomorphism, whose existence is a
conclusion of Layers 3–4. For v∈V_[k] and q=exp(2πiτ), construct
Z_W(v,τ)=tr_W(o(v)q^(L(0)−c/24)), with o extended linearly in the original
weight decomposition. Construct the globally linear square-weight slash
action and finite one-point block space. Prove the all-state trace-span
and required independence/rank statements; fixed-v specializations may have
smaller rank and are not asserted to be linearly independent.

Source: Zhu, §5; Miyamoto, math/0209101v2, §1, explicitly states the
C₂-cofiniteness/semisimple-A(V) hypotheses and the irreducible ordinary family.

*Needs:* §4.2b; the prerequisites at the start of this layer.

### 5.3

Under exactly the hypotheses of 5.2, prove that for every v∈V_[k]
the span of the Z_W(v,τ) is stable under the weight-k SL₂(ℤ) slash action.
Construct the compatible module-family transformation matrices for all v.
Common MLDEs, slash membership or numerical matrices do not replace modular
transformation and trace-span conclusions.

**Check:** C₂-cofiniteness without semisimplicity does not imply that ordinary
traces span an SL₂(ℤ)-stable space. The nonsemisimple conclusion uses the
pseudo-trace space constructed in 5.4.

*Needs:* §5.2; the prerequisites at the start of this layer.

### 5.3a

Build the canonical-family analytic-modularity interface for the matched
CFT-type specialization. Assume C₂-cofiniteness and semisimplicity of A(V).
First construct Φ, the isomorphism classes of all irreducible ordinary
V-modules, and prove finite-dimensionality of A(V) and finiteness of Φ.
Use the intrinsic simplicity of each lowest-weight A(V)-module and the
proved relative-PBW bottom recovery to obtain an injective class map into
the finite simple-module classes of the Artinian Zhu algebra. This finiteness
argument does not itself require Zhu semisimplicity. Do not assume Φ finite
or replace abstract-simple coverage by an image-defined family.

Choose canonical representatives M_i and prove each has its actual lowest
conformal weight h_i. Prove this family covers every irreducible ordinary
module and compare its class/weight maps with 3.3a and 4.1. The ordinary
realization needs genuine strict-decrease spanning; the non-strict ordered
growth package of 5.1e does not supply it. Prove the relative-PBW bottom
map and projection on the regular Zhu module through 3.0a's canonical
induction quotient rather than assuming an unexplained projection.

Construct the actual square-weight one-point traces F_i(v,τ), with their
own α_i=h_i−c/24 and complete evaluations from 5.1f. Prove all-state trace
independence by lowest-coefficient/bottom-module separation. The needed
separation is for distinct modules of equal conformal weight; do not require
injective T eigenvalues. Equal T eigenvalues, weights differing by integers,
and linear relations among fixed-v characters remain allowed.

Prove the globally linear square-weight slash preserves the actual analytic
block conditions. Compare it with the pointwise weight-k slash on square-
homogeneous v∈V_[k]; do not substitute a nonlinear weight-selection rule
on arbitrary states. Use trace/block spanning and complete analytic equality
to obtain the S law, then the representation law and full SL₂(ℤ) covariance.
In the column-vector convention, construct ρ:SL₂(ℤ)→GL(ℂ^Φ) with

`F_i(v,γτ)=(c_γτ+d_γ)^k Σ_j ρ(γ)_ij F_j(v,τ)`.

Keep these same M_i, h_i and trace functions in the conclusion. State
ρ(T)_ij=δ_ij exp(2πi(h_i−c/24)). The representation must act on the actual
trace family, not an existentially unrelated family with the same cardinality.
Prove the matrix-hom unit lift, basis and row/column comparisons; Miyamoto's
§1 formula uses row vectors and the corresponding transposed matrix. The
all-state block independence does not assert independence for every fixed v.

**Needs:** 0.2a's CFT/conformal, field and module transport; 3.3a/4.1's
intrinsic simple-bottom correspondence, strict spanning and actual finite
family; finite-dimensional Artinian algebra and bottom recovery; 5.1f's
all-insertion convergence and 5.1g's exact exponentwise T law; globally linear
square-weight slash, analytic-block spanning and all-state trace independence.
The source specialization does not replace 5.2–5.3's original nonnegative-
graded/rationality branch or the higher/pseudo-trace branch 5.4–5.5. Prove the
specific complete-reducibility-to-Zhu-semisimplicity comparison in 4.2b before
using a rationality corollary; semisimplicity of A_0 is not asserted to prove
all higher-Zhu semisimplicity or tensor rigidity.


### 5.3b

Construct the all-state square-mode and globally linear slash
interfaces on the canonical VOA, retaining the nonnegative/CFT
specialization and the actual mode convention.
First extend the ordinary-homogeneous square-coordinate modes linearly over
the finite ordinary-weight decomposition of the first input. Prove equality
with the canonical all-state square mode; no single chosen ordinary weight
is assigned to a mixed state. Prove the full commutator

`[L[0],a[j]]=(L[0]a)[j]−(j+1)a[j]`.

For all square-homogeneous a∈V_[K], v∈V_[n] and every integer j, obtain
`a[j]v∈V_[K+n−j−1]`. Retain finite coefficient-collapse/truncation suppliers
when transferring the source proof. The earlier two-mode predicate with a
simultaneously ordinary- and square-homogeneous first input is a consequence,
not the full all-input statement. It does not suffice to extend slash to
arbitrary states. Prove the full all-input commutator and mode-degree law
before the mixed-state slash construction.

Construct the internal direct sum of natural square-weight eigenspaces,
including its actual finite-support decomposition maps and inverse laws.
Prove natural-weight spanning using the lower-bounded filtration and
L[0] triangularity; pairwise eigenspace independence alone is insufficient.
Retain the nonnegative-square-weight hypothesis explicitly. Preserve the separate
general integer-graded branch if natural-weight spanning is unavailable.
For each globally linear analytic block F define

`(F|γ)(v,τ)=Σ_k (c_γτ+d_γ)^(−k)F(v_[k],γτ)`.

The sum is finite for each v. Prove linearity in v and F, independence of
presentation, the homogeneous fixed-weight slash comparison, and identity,
composition and inverse laws with the chosen right-action/matrix convention.
A pointwise weight-selector slash on a mixed state is not this linear map.
Compare the actual shifted conformal vector ω−(c/24)1 and its square weight;
the ordinary ω is generally not square-homogeneous of weight two.

Using the all-input mode-weight law, prove preservation of holomorphy,
vanishing, [−2] and ω/Serre equations. Keep the exact G₂ normalization,
matching weights and finite mode tails. Prove analytic-block and corrected
square-block presentations agree on the same F and homogeneous inputs.
Restriction of the linear slash and pointwise slash to square-homogeneous
inputs agrees, so the latter restriction lies in the image of the actual
analytic-block space. This is the S-slash membership input of 5.3a; obtaining
trace spanning and the finite-family representation still requires 5.3a's
separate separation/spanning arguments.
**Needs:** 0.2a's conformal/grading and all-state field comparisons, 5.1's
square-coordinate coefficients and 5.1h's exact analytic blocks; direct-sum
maps, mode coefficient collapse, finite tails and Möbius/Serre covariance.

### 5.3c

Prove repeated-eigenvalue trace independence, spanning and
representation assembly on the actual complete family fixed in 5.3a. A family-size equality
alone does not establish coverage; retain its class bijection and actual h_i.
Within each common T-eigenvalue fibre prove h_j−h_i∈ℤ. Rebase a nonzero finite
trace combination to the least integer offset, with proved lower-support
vanishing, complete summability and shift identities. Extract its leading
coefficient from the same analytic functions. Do not identify this rebase
with a common evaluator chosen for every module outside that fibre.

Identify the leading coefficients with the actual bottom A(V)-module traces.
At the minimal offset the conformal weights are equal. Use finite-dimensional
simple bottoms and non-isomorphy at equal h to construct a separating vector
of V, with one nonzero bottom trace and all other bottom traces zero. Extend
vanishing on natural square-homogeneous inputs to all states using 5.3b's
finite decomposition. This proves fibre independence without injective
T eigenvalues; then prove all-state trace independence by the finite
T-eigenvalue separation argument. Integer-separated weights and dependent
fixed-v characters remain allowed. Bottom simplicity and finite dimensionality
are supplied theorems on these actual bottoms, not arbitrary carried data.

Independently prove the finite analytic-block rank bound ≤|Φ|. At the cusp,
compare the canonical block-relation quotient with A(V)/[A(V),A(V)] and
symmetric functionals. Use Zhu semisimplicity and the complete abstract-simple
realization/bottom correspondence for the actual |Φ| bound. Construct the
finite relation module over ℂ[E₄,E₆] and transport a cusp-spanning family to
an interior point via the proved specialization/Nakayama map. Prove that
interior data determine the same analytic blocks using the actual differential
relations and analytic uniqueness; evaluation at a point by itself is not
injective. Preserve all quotient, coefficient-ring and normalization maps.

Pass the bound through upper-half-plane and square-homogeneous restriction.
Take the ambient space to be the image of the actual analytic-block space;
do not enlarge it by arbitrary S-slashes and reuse the original rank bound.
The independent trace blocks lie in this ambient, and 5.3b proves their
S-slashes lie there. Rank ≤|Φ| now gives exact spanning coefficients for
every S-slash, so the same trace family satisfies an actual analytic S law.
This step uses complete function equality, not a numerical finite sample.

Combine that S law with 5.1g's exact T law and the automorphy cocycle to prove
existence of transformation matrices for every SL₂(ℤ) element. Use S,T monoid
generation or prove the needed inverse law; do not assume matrix invertibility
before independence. All-state independence gives uniqueness, hence
ρ(1)=I and ρ(γδ)=ρ(γ)ρ(δ). Prove inverse matrices and the GL lift, with the
same pinned M_i, h_i and F_i throughout. State the full covariance and exact
T diagonal. This analytic representation alone does not supply finite image,
unitarity, categorical fusion/Verlinde data or every axiomatic modular-data
condition; each further comparison keeps its own explicit hypotheses.
**Needs:** 3.3a/4.1's full family and bottom correspondence; 5.1h's complete
analytic trace and shifts; 5.3b's internal decomposition and slash membership;
simple-module trace separation, symmetric-quotient dimension, relation-module
finite generation and interior analytic uniqueness.

### 5.3d

Compare each actual trace-vector with the existing integral-weight
VVMF carriers, after 5.3a–5.3c have fixed the complete family and representation.
For a fixed square-homogeneous v∈V_[k], set F_v(τ)=(F_i(v,τ))_i. Transport
5.1h's component holomorphy to the native upper-half-plane manifold dictionary,
and identify the full weight-k scalar slash law with matrix multiplication
by this same ρ. For v=1 retain k=0 and the actual graded-dimension traces.
Do not replace the function by its formal coefficient list or a finite sample.

Prove the required exponential growth on every vertical strip above a
positive height. Use the all-index subexponential coefficient norms and
q-radius bound for the unprefactored sum; bound exp(2πiα_iτ) with the real
coordinate restricted to the given strip. This gives the exact growth
quantifiers of the weak-form carrier for complex α_i as well. For the full
modular group, each cusp slash is the fixed finite combination ρ(γ)F_v,
so transfer the all-cusp bounds with constants allowed to depend on γ.
Subgroup restriction retains the actual full-group supplier or an explicit
transported-cusp proof; it never evaluates a subgroup representation at an
outside element. Growth does not itself assert boundedness or cuspidality.

Let U_v be the span of all values of the actual trace function F_v(τ).
Apply VectorValuedModularFunctions §1.2 to its proved transformation law
to obtain ρ-stability and ρ(−I)|_(U_v)=(-1)^k id. Do not infer the scalar central equation on the whole
ambient module-index space from this one fixed-v trace. Choose exact finite
coordinates on U_v, including the zero-dimensional case, and transport the
representation, functions, inclusion and coefficients. Keep the original
module labels and their actual trace map: a smaller value span or equal
characters does not identify irreducible-module classes. A frame theorem
requiring scalar central compatibility may be applied to this restricted
representation only after these comparisons. For a fixed ambient carrier,
alternatively use K_k=ker(ρ(−I)−(-1)^k I), prove its stability and restrict
all weight-k trace values to it; no assumption that those values span K_k
is needed.

The source T matrix is diagonal with entries exp(2πiα_i). For each i set
λ_i=α_i−m_i with m_i∈ℤ and 0≤Re(λ_i)<1. Prove the periodic gauge is
q^(m_i)Σ_(n≥0)c_(i,v,n)q^n and its genuine Laurent coefficients agree with
the complete analytic function. Its lower integer cutoff is m_i; after any
basis or value-subspace change prove the intertwining and coefficient maps,
including finite sums that mix equal T eigenvalues with integer-separated
lifts. No coefficient at actual exponent zero is silently discarded.
Finite support of a formal principal part is not its analytic identification.
Finite family size supplies a per-object common lower cutoff, not a uniform
pole bound for unrestricted families or integer lifts.
For comparison of two functions, use one compatible stable subspace
containing both value spans, with the same representation and fixed gauge;
keys in unrelated reduced coordinates are not directly comparable.

This yields the general holomorphy/covariance/growth dictionary first.
ModularFormsPartII §7.3 additionally imposes ρ(−I)=I and semisimple T: use it
only in the matched central-trivial, even-weight subcase. An odd-weight
trace on its compatible value subspace needs the general QSeries carrier
or NativeWeak dictionary; §7.3's odd-weight-zero theorem is not a theorem
about that wider signed-central branch.
For PrincipalPartsOfVectorValuedModularForms, separately establish the exact
weak-form submodule, central-compatible coordinates, diagonal exponent and
actual inclusive principal map required by its headline. For the compatible-
weight weak frame in ModularCovariantDifferentialEquations §3.6, additionally
prove unit-modulus T eigenvalues; complex α_i alone does not give them.
For the bounded unitary weight-zero and finite equality branches in
VectorValuedModularFunctions, retain respectively an invariant positive
Hermitian form/all-cusp boundedness, or the independent congruence kernel,
pole clearing and exact strict-width coefficients. Finite image, real or
rational exponents, unitarity and congruence kernel are distinct theorems;
none is supplied merely by the analytic trace representation.
**Needs:** 5.1h's complete evaluations and growth; 5.3c's pinned GL action;
finite value-subspace/basis intertwiners, central parity, exact integer-lift
Laurent transport and the existing integral-weight VVMF dictionary.
Source consumers: VectorValuedModularFunctions §§1.1–1.4, 2.1 and 4.1;
PrincipalPartsOfVectorValuedModularForms' NativeWeak/CentralCompatible,
Exponent/gaugeCoeff/ExactPrincipalMap interfaces; ModularCovariantDifferentialEquations
§§1.1–1.3 and 3.6. The general carrier and cusp expansion ownership remain
with QSeriesPartitionsAndMockModularForms §§8.1/8.4a and
ModularFormsPartII §7.3. These are comparisons to their qualified interfaces, not imports of
another roadmap's acceptance file or claims that its targets are proved.


### 5.3e

Apply VectorValuedModularFunctions §§4.1–4.2 to the same actual
trace-vector functions of 5.3a–5.3d. Fix one common stable carrier, integral
weight k, representation, basis and gauge for F and G. Supply the trace-
specific comparison maps proving component holomorphy, covariance and
all-cusp growth on that carrier. Independently establish N≥1 with the
representation trivial on Γ(N), using 10.3c only after its projective-to-
linear/scalar comparisons. Finite image, finite T-order or rational weights
alone do not supply that hypothesis.

In the supplier's strict cusp coordinates verify each actual pole bound
p_c, choose its clearing exponent m with m w_c≥p_c and K=k+12m≥0, and
identify the exact coefficient maps for Δ^m(F-G). Apply its theorem with
I=[SL₂(ℤ):Γ(N)], actual strict width w∞=N and B=(K I).toNat/12.
Then equality of all complete component Laurent coefficients on
`-m w∞ ≤ ℓ ≤ (B:ℤ)-(m:ℤ)w∞` implies equality of the actual trace functions.
The generic all-cusp clearing, Sturm bound and finite-convolution sufficiency
are supplied there; this unit proves that the trace functions satisfy those
hypotheses and have those same coefficients. Keep both integer endpoints,
including a negative upper endpoint, and zeros below the lower endpoint.

For original module labels the conversion `ℓ=N(α_j+n)` requires the
independently kernel-qualified ambient diagonal trace representation.
Prove its actual coefficient map and zero off-support positions. If only
a common value-subspace kernel is known, first choose its actual T-eigenbasis
and transport the complete coefficients by 5.3d; do not infer an ambient
kernel. Apply the supplier's period-change rule `ℓ=t(n+r_j)` where needed,
with its exact M^t=1 and integer shift conclusions. Repeated eigenvalues,
integer-separated lifts and basis changes retain the same-function maps.

This gives finite equality of the complete traces, not module-class
identification, all-index integrality/nonnegativity, prescribed-principal-
part existence or VOA realization. The bounded unitary weight-zero branch
and general dictionary of 5.3d remain separate.
**Needs:** 5.3a–5.3d's actual evaluations/covariance/growth/coefficients;
VectorValuedModularFunctions §§4.1–4.2 and `compare_via_scalar_sturm`;
independent trace representation kernel, all-cusp bounds and exact
module-label/strict-width conversion. No reverse dependency into the
general trace dictionary is introduced.

### 5.4

Build the nonsemisimple rational-weight supplier used in 5.5. For a
one-point block, construct its lowest q/log coefficient as a symmetric linear
functional on a sufficiently high finite-dimensional A_n(V), with the central
nilpotent-polynomial relation. Prove annihilation of O_n(V), not just O_(n+1)(V).
Use its radical quotients and basic symmetric corners to construct the
interlocked generalized-Verma modules and their pseudo-traces; A_n(V) itself
is not assumed symmetric. Prove the one-point-block spanning theorem,
finite SL₂ orbit/generalized-character modularity, the ℂ[τ]-coefficient
ordinary-character description and rational-exponent arithmetic.

Source: Miyamoto, Propositions 4.4/4.5 and Lemma 5.7 supply the functional;
Theorem 3.10 supplies the symmetric corners; §4 and Theorem 5.5 supply
interlocked modules and spanning. Theorem 5.8, Proposition 5.9 and Corollary
5.10 supply the modular/character/arithmetic conclusions. Prove the adaptation
of Anderson–Moore Proposition 3 and Dong–Li–Mason Theorem 11.3 to the
ℂ[τ]-coefficient q-expansions used in Miyamoto's Corollary 5.10.
Preserve nonnegative grading and C₂ without adding CFT or semisimplicity.
This branch uses its actual higher-Zhu and generalized-grading prerequisites,
not ordinary finite Zhu alone.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 5.4a

Match the higher-Zhu coefficient, symmetric-corner construction and
actual pseudo-trace of the same block. For one Frobenius exponent sector fix
its branch and write, for every insertion v,
`S(v,τ) = q^r Σ_(j=0)^N (2πiτ)^j Σ_(m≥0) C_(j,m)(v) q^m`.
The C_(j,m) are globally linear in v. Prove a finite N uniform in v and in
the block family being reconstructed; nilpotence separately on each weight
space does not supply this bound. Normalize colliding exponent sectors
modulo integers before comparing their coefficients.

Apply Proposition 4.4 to the separately extracted log coefficients to
construct symmetric functionals on the actual A_m(V); Proposition 4.5 gives
`C_(j,m)((ω − (r+c/24+m))^(N−j+1) *_m v) = 0`.
Prove the O_m quotient factorization and the *_m symmetry with this same
index m. Lemma 5.7's O_(m+1) vanishing alone is not that quotient proof.
The central eigenvalue is `r+c/24+m`, not the q exponent `r+m`; the
nilpotent order depends on j. At the sufficiently high level used in 5.4,
identify which coefficient is being realized and prove its integer lift
and level/weight transport. A lowest coefficient and a high-level
coefficient cannot be interchanged without this comparison.

Apply Theorem 3.10 to the finite-dimensional coefficient algebra and its
symmetric functional. Construct its finite decomposition into pseudo-traces
on basic symmetric corners of factor rings, retaining the central
annihilator and handling zero functionals. This theorem does not assume
A_m(V) is symmetric or identify every functional with a single corner.
Construct the corresponding interlocked generalized-Verma modules with
the same functional, actual modes and grading. Prove the left/right module
convention comparison. For finite projective auxiliary-algebra weight
pieces with the specified symmetric functional, define the Hattori–Stallings
pseudo-trace by its dual-basis contraction, prove independence of the chosen
projective coordinates, and identify it with Miyamoto's interlocked trace
on the same modules. Regular-module realization of a symmetric functional
alone is insufficient. Compare their formal q/log
coefficients on every insertion and every index with evaluated convergent
pseudo-traces, using the same branch and c/24 normalization. A formal sum
or a new function with matching finitely many coefficients is insufficient.

For spanning, subtract the actual realized block, prove the leading
exponent strictly increases, and prove termination using the finite allowed
leading exponents and uniform log-degree bound in Theorem 5.5's argument.
Finitely many irreducible lowest weights alone do not bound all their
integer translates. Obtain the SL₂ action on the actual generalized-character
span as in Theorem 5.8; do not assume all named pseudo-traces are independent
or that ordinary characters alone are stable in the nonsemisimple case.
For Proposition 5.9 compare the finite ℂ[τ]-combination with ordinary
characters, including the `(2πiτ)^j/j!` factors, on all coefficients of the
same modules. Generalized-character coefficients need not be nonnegative.
Corollary 5.10's rationality requires its adapted arithmetic argument;
finite-dimensional Zhu algebras or a finite differential equation alone do
not prove rational roots.

The uniform block bound, actual analytic spanning and rationality are
separate targets on the canonical pseudo-trace family.
**Needs:** 2.4's higher-Zhu quotients; 3.4's actual higher induction; 4.1's
C₂ finite family; 5.1's formal Ward identities and analytic block evaluation;
finite projective/symmetric-functional and nilpotent pseudo-trace interfaces.
Preserve 5.4's nonnegative grading and C₂ assumptions; no semisimple or CFT
hypothesis is added. The analytic spanning, arithmetic and 5.5 real-weight
comparisons remain separate proof obligations.

### 5.5

Prove the real/rational-weight bridge used to apply HLZ's real-weight
theorem to the complex-weight C₂ category. Use genuine irreducible conformal
weights, their integer-translated support and 5.4's arithmetic supplier;
arbitrary roots of a finite-Zhu annihilating polynomial are not that theorem.

*Needs:* §5.4; the prerequisites at the start of this layer.

### 5.5a

Transport the actual real-weight and uniform-Jordan suppliers, retaining
their separate proofs. For a grading-restricted generalized module M, use
4.1's finite composition filtration and 4.2a's ordinary simple factors.
Prove generalized-weight exactness identifies its support with a subset of
the union of the factors' actual supports `h_i+ℕ`. Apply 5.4's arithmetic
to these genuine h_i, so every occurring weight is rational and hence real.
For a nonempty factor family obtain a global lower bound from `min_i h_i`;
an empty filtration gives M=0. Arbitrary finite-Zhu polynomial roots do not
replace the realized factors or prove this all-weight statement.

For the same M and actual generalized grading, set N=L(0)−L(0)_s.
Prove N commutes with every actual mode. If M is finitely generated under
those modes, choose finitely many generators, bound their local nilpotence
exponents by a common positive exponent, and prove ker(N^r) is mode-stable.
Generation gives N^r=0 on the whole original module. This algebraic theorem
needs neither C₂-cofiniteness nor real weights. Prove the resulting all-state
finite exponential and logarithmic-degree formulas with this same N, taking
r≥1 also for the zero module.

Prove finite length implies Noetherianity and finite generation over the
actual mode algebra. When C₂ theory is used to construct a generalized
grading, identify the original weak action and all modes before applying
this theorem. Layer 4 still owns finite length for every category object;
an unrelated newly constructed graded module does not supply that result.

For a separate ordinary-family arithmetic route, retain natural-number
coefficients, nonzero leading coefficients, actual convergent HasSum
expansions and S-closure on the same ordinary functions, together with the
strong-rationality/PBW hypotheses of that route. It does not discharge
Miyamoto Corollary 5.10's adapted ℂ[τ]-coefficient argument for the
nonsemisimple branch; preserve that obligation in 5.4.
**Needs:** 1.2/1.3's all-mode and generalized-weight comparisons; 1.4's
Jordan/exponential interfaces; 4.1/4.2a's actual category and simple factors;
5.4's genuine arithmetic. **Feeds:** 7.3 and 8.2's real-weight/uniform-Jordan
requirements (HLZ I's account of Assumption 7.11). The analytic and ambient
hypotheses of HLZ VIII Theorem 12.15 remain 8.2/9.1 obligations. This neither
assumes semisimplicity of M nor adds CFT type to the nonnegative C₂ endpoint.

## Layer 6: ordinary fusion products

**Needs:** Ordinary actions/categories/duals from Layer 1, finite types and
split/intertwiner-finiteness from Layer 4, and the ordinary headline hypotheses.
Any different rationality predicate needs its proved comparison. General Zhu
realization is not an artificial prerequisite beyond those actual suppliers.

### 6.1

Use the ordinary intertwiners and transformations from 1.6 to construct
the finite fusion spaces and their category-level functoriality.

*Needs:* §1.6; the prerequisites at the start of this layer.

### 6.2

Construct T and an actual intertwiner Y such that
Hom_V(T,N)→Intertwining_V(A,B;N), f↦f∘Y, is a bijection for every ordinary
target N. Prove full-mode factorization, uniqueness and naturality.
Source: HLZ III, Definition 4.15 and Propositions 4.8/4.17 specify the
universal property and its intertwiner comparison. Construct existence from
the finite fusion spaces and split decomposition of 6.1 and Layer 4;
Proposition 4.17 alone assumes existence and does not supply it.

*Needs:* §6.1; the prerequisites at the start of this layer.

### 6.2a

Construct the ordinary fusion representing object on the canonical
ordinary category using 1.2a and 1.6a's all-mode naturality.
For fixed A,B, let R_i be a finite pairwise nonisomorphic family of simple
ordinary modules, and prove finite-dimensionality of every `I(A,B;R_i)`.
Choose finite bases b_(i,s). Construct the finite coordinate module
`T = ⊕_(i,s) R_i` and all-state intertwiner with `(i,s)` coordinate
`b_(i,s)_n(a,b)`. Identify the multiplicity factor intrinsically with
`I(A,B;R_i)*`; basis independence follows from the universal property.

To pass from the simple channels to every ordinary N, prove a finite split
presentation by the R_i: actual all-mode maps inc_j,proj_j satisfy
`Σ_j inc_j ∘ proj_j = id_N`. Repeated labels are allowed, and distinct
simple modules with equal lowest weights remain separate. Schur and the
chosen bases give channel uniqueness; the split identity gives existence
and uniqueness for N. These are module decomposition inputs, not an
assumed tensor-product field. Derive them and the finite bases from the
Layer 4 hypotheses for the headline endpoint. A different complete-
reducibility predicate or PBW-dependent finiteness route needs its exact
comparison with those canonical hypotheses.

For every target prove the natural linear equivalence
`Hom_V(T,N) ≃ I(A,B;N)`, with map `f ↦ f∘Y` on every complex mode.
Transport it through the matched categories to an actual canonical
representing object, then prove the unique module isomorphism between any
two such products carries all universal modes to each other. Input-map
functoriality, identity/composition laws and independence of family/basis
choices feed 6.3. For A=V, compare the product with the actual module-field
vacuum universal object. Analytic associativity and monoidal coherence
remain the later Layer 8–9 targets.

*Needs:* §§1.2a, 1.6a, 6.2; the prerequisites at the start of this layer.

### 6.3

Construct the tensor bifunctor, finite fusion decomposition and natural
comparisons of representative/basis choices. Algebraic fusion existence does
not assert analytic associativity.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 6.3a Canonical fusion bifunctor

Construct the canonical fusion bifunctor and its invariance under
ordinary-module equivalences. First fix a representing product P_(A,B) for every pair, as in
6.2–6.2a. Define f⊠g as the unique factor of Y_(A′,B′) precomposed by the
actual all-mode maps f:A→A′ and g:B→B′. Prove, for every complex mode n,

`(f⊠g)(Y^(A,B)_n(a,b)) = Y^(A′,B′)_n(f(a),g(b))`.

Use universal-mode extensionality to prove identity and simultaneous
composition, and construct the functor C×C→C. Prove additivity and complex
linearity in each input separately; scaling both maps by c gives c² times
the tensor map, so the functor is not declared jointly linear on the product
category. Prove tensoring a pair of module isomorphisms gives an isomorphism.
These algebraic constructions consume the chosen actual products; their
functor laws do not add a strong-rationality assumption. The existence
supplier for all products retains its own Layer 4 premises.

For canonical ordinary categories C and C′, let E:C→C′ be the complex-
linear module equivalence induced by the VA isomorphism of 1.2a, with
quasi-inverse Q and unit/counit preserving the
underlying all-state module maps. Define the transported product at A,B by
E(P_(Q(A),Q(B))); transport its universal intertwiner using the inverse
counit maps on A,B and 1.6a's natural all-mode intertwiner comparison.
Prove its universal property for every target in C_matched. Then construct
natural product isomorphisms
`E(P_(X,Y)) ≅ P_canonical(E(X),E(Y))`
and prove their squares commute with E(f⊠g) and the canonical tensor maps.
This equivalence initially concerns exactly the matched ordinary category.
Full coverage of the canonical ordinary category requires 1.2a's separate
object/grading/support realization theorem; a global-bound source carrier
is not silently equated with every per-coset-truncated module.

For two choices P and P′, use the unique isomorphism carrying every
universal mode to obtain a natural isomorphism of bifunctors, with
`η_(A′,B′) ∘ (f⊠_P g) = (f⊠_P′ g) ∘ η_(A,B)`.
Prove identity and composition of these choice comparisons by the same
mode extensionality, including zero products and repeated simple labels.
For the vacuum, compare E(V) with V′ and transport the
natural left unitor furnished by the actual module field. Preserve the
right-unit/skew comparison with its actual phase as in 9.2a; the right
unitor itself is algebraic, before the triangle and analytic coherence. Changing a basis,
representative family or quasi-inverse must preserve these universal maps.

Source: maintained TensorCatOrdinary, TensorCatBifunctor and TensorCatUnit,
using FusionProductUnique's lift, hom_ext and productIso_intertwiner.
The source tensorHom_intertwiner, tensorHom_id/comp, separate add/smul,
tensorChoiceNatIso and leftUnitorNatIso provide their actual proof material.
The source fusionChoice uses StronglyRational plus finite Φ; its PBW
specialization is a separately qualified existence route. Canonical transport
is an additional proof, and associativity/coherence remain Layers 8–9.
**Needs:** 1.2a's matched categories and underlying maps, 1.6a's natural
intertwiner comparison, and 6.2–6.2a's all-target representability.

## Layer 7: logarithmic P(z)-tensor products

**Needs:** Formal operators use conformal data and weak actions from Layers
0–1. Generalized-weight/log bounds use 1.2. Actual products use the required
Layer 4 finite, dual and compatible-Hom suppliers. Neither ordinary
semisimplicity nor Huang rigidity is a common prerequisite.

### 7.1a

Use the full logarithmic operators and vacuum-Hom equivalence of 1.6
and the completed P(z) evaluation/compatibility interfaces of 1.7.

*Needs:* §§1.6–1.7; the prerequisites at the start of this layer.

### 7.1b

Use the completed evaluations, P(z)-compatibility, grading restrictions
and actual inclusion/reconstruction of 1.7 in the finite construction of 7.2.

*Needs:* §1.7; the prerequisites at the start of this layer.

### 7.2

For a C₂-cofinite nonnegatively graded complex VOA and two
grading-restricted generalized modules A,B, prove finite generation, then
construct the maximal compatible module, restricted-dual tensor object T and
actual logarithmic intertwiner Y. Prove
Hom_V(T,N)≅LogIntertwining_V(A,B;N) naturally for every grading-restricted
generalized target N, with uniqueness for all modes/log powers. Target finite
generation is a conclusion of the category theorem, not a new hypothesis.
Prove the CFT specialization and its comparison with the general construction;
connect global-bound and per-coset module conventions by Layers 1 and 4.
Source: Huang, 0712.4109v1, Theorem 4.5 and Corollary 4.6 for compatible
object and tensor closure, Proposition 4.1 for the positive-energy C₂
specialization, and Corollary 3.9 only for quasi-finite dimensionality.
Retain the independent general nonnegative comparison and the selected
version's grading/finite-generation conventions.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 7.2a

Make the finite compatible-object argument of 7.2 explicit, using
4.3a's fusion finiteness and 4.3b's actual projective covers. For fixed
A,B and z≠0, let S_z be the sum inside the actual P(z)-algebraic tensor
dual of all compatible submodules belonging to the chosen finite-length
category. Transport each actual inclusion and pairing through 1.7;
finite sums remain compatible and in that category by independent closure.
Prove S_z itself has finite length and the required grading/bounds.

If it did not, construct a strict increasing chain of finite-length
submodules F₀<F₁<⋯ in S_z. Choose a simple quotient L of each
F_i/F_(i−1). Finitely many simple types give infinitely many indices
with the same L. For that subsequence take maps q_i:F_i→L killing
F_(i−1), and lift the fixed cover p:P_L→L to maps u_i:P_L→F_i.
Then u_i(P_L) is not contained in F_(i−1). After the actual inclusion
in the tensor dual and restricted-dual transposition, obtain genuine
P(z)-intertwining maps A⊗B→completion(P_L′). Prove independence of
these maps: in a finite relation use its largest nonzero chain index,
so earlier images lie in F_(i−1) and cannot cancel u_i modulo that
submodule. Apply 4.3a and 1.7 to the same P_L′ to contradict finite
dimension. Every quotient is a larger submodule modulo a smaller one;
fix this chain orientation throughout the argument.

Once S_z has finite length, prove its actual restricted dual T_z is
in the category, compare its canonical completed universal map, and
prove the all-target bijection
`Hom_V(T_z,N) ≃ P(z)Intertwining_V(A,B;N)`.
For each N use the compatible image of the actual transpose N′→S_z,
then restricted-dual biduality; prove naturality and uniqueness for
all modes/log degrees through 1.7's reconstruction. Derive finite
generation and the tensor-object closure of 7.3. A finite-dimensional
fusion space alone is not tensor existence, nor is the sum S_z already
an object without the finite-length/graded proof. This algebraic route
precedes the analytic and braided-category targets of Layers 8–9.
**Needs:** 1.3a/1.7's actual dual/action/compatibility comparisons,
4.1's finite types and submodule/finite-sum category closure, 4.3a–4.3b;
this is an internal refinement of 7.2, not a reverse dependency on 7.3.
Source: Huang, 0712.4109v1, Proposition 4.4, Theorem 4.5 and
Corollary 4.6; retain 4.1/0.2a's independent nonnegative weakening.

### 7.3

Prove actual tensor objects have finite generation/length, the used
module C₁/C₂-cofiniteness, finite cosets and uniform Jordan bounds. Prove
contragredient/image/finite-sum closure; these are producers, not assumed fields
in a tensor record.

*Needs:* §7.2; the prerequisites at the start of this layer.

### 7.3a

Prove right exactness of the actual representing P(z)-tensor bifunctor.

Fix z≠0 and the same branch and universal maps of 1.7/7.2. For a morphism f:A→B in the selected abelian category, let q:B→C be its actual cokernel. Prove
A⊠_z X→B⊠_z X→C⊠_z X→0
is right exact, and prove the corresponding sequence with X in the first variable. Construct the tensor maps by the same universal intertwining operators and prove identity/composition, ℂ-linearity and naturality in the fixed input and target. Derive finite biproduct preservation from the same full-operator decomposition.

For every target N, prove that precomposition with q identifies LogIntertwining_V(C,X;N) with the kernel of precomposition with f on LogIntertwining_V(B,X;N). An operator vanishing on f(A) factors uniquely through the actual quotient C=B/im(f). Descend every coefficient, every log power, all-state Jacobi, derivative, truncation and maximal generalized-weight conditions; check independence of quotient representatives. Transfer the exact sequence of operator spaces through 1.7's full branch-matched P(z) correspondence and 7.2's all-target representing bijection. Yoneda/cokernel uniqueness then identifies C⊠_z X with the actual cokernel of f⊠_z id_X, including the comparison of quotient projections. Repeat in the other input; do not use braiding to replace that proof before coherence exists.

Keep the selected category's subquotient closure and 7.2's actual representability as prerequisites. No numerical fusion formula, finite-dimensional log-zero restriction, analytic continuation, rigidity or flatness supplies this descent. The target proves right exactness only; preservation of kernels, tensoring projectives and rigid exactness require their separate later hypotheses/proofs. Theorem 3.24 establishes finite abelian structure and does not assert this tensor theorem. This is an owned formal quotient/universal-property deduction from 1.1–1.2, 1.6–1.7 and 7.2, not an additional source theorem attributed to Huang.

Acceptance: two actual cokernel-preservation comparisons, all-mode/log quotient descent, naturality and finite biproducts on canonical carriers. No assertion of full exactness or finite tensor category in the rigid sense is made before Layer 10.

*Needs:* §§1.1, 1.2, 1.6, 1.7, 7.2; the prerequisites at the start of this layer.


## Layer 8: analytic suppliers and transport

**Needs:** The selected intertwiners and actual products from Layers 1,6,7,
and canonical complex-analysis, series and ODE APIs.

### 8.1 Analytic matrix coefficients

Define matrix coefficients, convergence/expansion and branch-compatible
analytic continuation. Use the C₁-cofiniteness and quasi-finite-dimensionality
conventions of Layer 4 and prove the implications used by each selected category.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 8.2

For the trivial-strong-grading categories used by the ordinary and C₂
endpoints, establish the ambient category requirements of HLZ VI Assumption
10.1 from Layers 1–7, including product/contragredient closure, V∈C and the
real-weight/uniform-Jordan suppliers. Prove convergence and extension in each
of these two explicit cases: every object is C₁-cofinite and
quasi-finite-dimensional; or every object is an ordinary direct sum of the
finitely many C₁-cofinite irreducible types. Prove the expansion condition,
product/iterate comparison, configuration-space continuation,
regular-singular expansions and the full triple-intertwiner absolute
convergence required by HLZ VIII Assumption 12.2. Build the
required coefficient ODE, algebraic finiteness, Fuchsian and analytic-growth
suppliers. A scalar genus-one MLDE is not a multi-point convergence theorem.
Source: HLZ VIII Remark 12.3, with the ambient assumptions retained; its
sufficient conditions discharge both the expansion and triple analytic inputs.
For the ordinary specialization, Huang, math/0206206v3, Theorems
1.4/1.6, 2.3/2.5 and 3.5/3.7/3.9 supply the coefficient ODE and
convergence route; math/0303049v4, Theorem 7.2 supplies the headline
hypothesis bridge, including real weights.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 8.2a

Construct the ordinary four-point representability comparison on
6.3a's canonical products and maps. For X,Y,Z,T in that actual category,
let I=I(P_(X,Y),Z;T) and J=I(X,P_(Y,Z);T). Define their complete scalar
evaluations on homogeneous x,y,z and a functional supported on the actual
T-weight δ, at z₂=1, z₁=1+u, 0<u<1. Use one intermediate-weight index w:

`ev_iter(I)=Σ_w ℓ(I_(w+γ−δ−1)(Y^(X,Y)_(α+β−w−1)(x,y),z)) u^(w−α−β)`,
`ev_prod(J)=Σ_w ℓ(J_(α+w−δ−1)(x,Y^(Y,Z)_(β+γ−w−1)(y,z))) (1+u)^(δ−α−w)`.

Identify supported functionals with the matched restricted-dual weight
pieces. Prove the precise branch/positive-real power convention, weight
shifts and actual HasSum; coincident simple-channel weights are combined
at the same w. Three separate theorems are required for every ordinary
external quadruple: summability for all I,J and tests; injectivity of each
complete evaluation map; and equality of the two ranges in the same space
of scalar functions on all tests. Equal dimensions, finite samples or
separation of lowest weights do not supply these assertions.

For the finite-split route, use actual inc/proj maps in all four external
variables to construct components and prove finite reassembly on every
mode. Extend convergence and range equality from simple channels by finite
sums. Prove faithfulness by coefficient uniqueness on the complete analytic
functions, finite intermediate-channel decomposition and universal-mode
spanning; then reassemble to every reducible external module. Retain each
input to the coefficient uniqueness and finite-presentation arguments.
For the strongly rational PBW-relative specialization, retain the finite-Φ,
PBW and all-weight support hypotheses and compare them with Layer 4's
actual category/presentation and this section's analytic inputs. All three
complete analytic assertions still refer to these same canonical products;
a channelwise comparison alone does not supply that full comparison.

Under these proved inputs, form the linear comparison `R_T=ev_prod⁻¹ ev_iter`
on their common range. Prove output naturality by pulling back supported
functionals, and all three input naturality laws by pushing forward the
homogeneous vectors and using f⊠g. Via the two actual universal properties
obtain `Hom((X⊠Y)⊠Z,T) ≃ Hom(X⊠(Y⊠Z),T)`, natural in T. Apply the
explicit Yoneda construction to obtain the associator, and prove its
input naturality and its exact evaluation comparison before transporting it
to the canonical module category. Reassembly and every naturality law must
use the same analytic evaluation and the same choice of products.

Proof provenance: maintained TensorCatReducible and TensorCatFaithful
provide ordinary_fourPoint_convergence_range_pbw and
ordinaryFourPointInput_pbw on their strongly rational PBW-relative source
branch. Reuse those proof bodies through the actual category/product and
all-weight comparisons above; source predicate names are not the canonical
target objects. TensorCatTransport's earlier channelwise result is weaker.
Source: TensorCatEvaluation's FourPointTest and evaluation maps;
TensorCatNatural's ordinaryFourPointCompare_spec/output/inputs and
NaturalReassociation.associator_naturality; TensorCatReassociation's
homEquiv and actual associator construction. Those assembly theorems are
conditional on the three analytic inputs; the later PBW-relative providers
above discharge their source branch, not the canonical comparison by naming.
Five-point branch compatibility, pentagon, triangle and hexagons retain
Layer 9's separate statements and analytic suppliers.
**Needs:** 1.3a's matched duals, 6.2–6.3a's products/maps, Layer 4's actual
finite split presentations, and 8.1–8.2's coefficient/convergence/uniqueness
inputs.

The general logarithmic endpoint of Layers 7–9 is unchanged.

### 8.2b

Work on a canonical conformal V with C₂-cofiniteness and five grading-restricted generalized modules M₁,…,M₅ whose underlying weak modules are finitely generated. Use actual maximal generalized-weight spaces, the full logarithmic operators of 1.6 and supported-dual/completion dictionaries of 1.3/1.7; do not add CFT type or L(0)-semisimplicity. For the product take I₁ of type (M₁,M₅;M₄) and I₂ of type (M₂,M₃;M₅), actual input vectors x,y,z and a linear test f on M₄. For every complex a,b and natural log degrees k,l, prove absolute summability over n∈ℕ of the actual terms

`f(I₁_(a+n,k)(x,I₂_(b−n,l)(y,z))) z₁^(−a−n−1) z₂^(−b+n−1) (log z₁)^k(log z₂)^l`

on `0<|z₂|<|z₁|`, with a fixed compatible branch convention. For the iterate take I₃ of type (M₅,M₃;M₄) and I₄ of type (M₁,M₂;M₅), retaining the actual terms

`f(I₃_(a+n,k)(I₄_(b−n,l)(x,y),z)) z₂^(−a−n−1) z₀^(−b+n−1) (log z₂)^k(log z₀)^l`

on `0<|z₀|<|z₂|`. Their domains and mode/output roles are distinct. In the common configuration prove `z₀=z₁−z₂` and the precise compatible branch comparison rather than silently changing logarithms.

Extend the product summability to every integer translate of a selected exponent coset. Use the actual inner-operator truncation to shift its base, prove the shifted negative tail vanishes and reindex back to the original all-state coefficients. Do not require the original vectors homogeneous or supported in one coset. For a whole completed weight block, prove the needed finite decomposition into relevant cosets/log degrees and bounds uniform in the intermediate pieces that occur there. Prove the full joint norm sums and justified rearrangements before identifying HasSum with the canonical completed product or iterate. Individual-coset convergence or per-input finite log degree alone does not justify an unrestricted sum over cosets/log degrees.

For the local collision comparison, define the scalar coefficient series H(X)=Σ h_n X^n from precisely these actual modes on a specified block. Give the collision chart, its analytic change of variable, nonzero scalar prefactor and chosen logarithms explicitly. On the stated overlap domain prove that the original summed matrix coefficient equals the evaluation of H with that change of variable and prefactor. These data must be computed from the original coordinates and operators; do not choose an unrelated function or guess the ratio, exponential or collision coordinate.

Prove H has subexponential coefficient growth, for example from absolute summability at every point of its unit disk. Derive the actual monic differential relation for this H from the common multipoint coefficient system. Define its series differential operator by the explicit chart/prefactor conjugation of differentiation, and prove the conjugation formula on H and its iterates. Specify the rational coefficient expansions and their poles/regular-singular orders at the collision. After substituting the same chart, prove the evaluated matrix coefficient satisfies the resulting analytic ODE. A monic formal relation assumed for a generic series is a conditional analytic supplier, not a proof that the VOA coefficient series has that relation.

Under the resulting regular-singular hypotheses, construct a finite convergent logarithmic Frobenius expansion of that same function on the specified branch/overlap, with actual exponents, finite log powers and holomorphic coefficient series. Prove equality of the analytic function, not merely a formal expansion or existence of another ODE solution. When using a supplier which evaluates rational coefficients at exp(t), prove the exact identification with the original collision chart and every prefactor; its exponential variable does not by itself identify the VOA collision coordinate. The zero series and order-zero relation are retained (an order-zero relation forces H=0, and may be presented as a first-order zero equation).

Retain HLZ VII Theorems 11.6/11.8 and Remark 11.7 in their full stated classes. The C₁-cofinite/quasi-finite-dimensional branch requires those actual module properties or a proved implication from the selected C₂/finiteness branch. Its differential system is on the same actual multipoint coefficients over `ℂ[z_i^±1,(z_i−z_j)^−1]`, and regular singularity must yield the prescribed solution expansion form. The uniform log-power bound for a specified family requires finite generation of the coefficient image of T/J. Do not replace it by independent per-state ODEs or a pole bound alone.

Prove the full absolute convergence and multivalued continuation for arbitrary positive numbers of intertwiners, including the triple instance required by HLZ VIII Assumption 12.2. Compare actual generalized-weight projections and justify both double-sum orders. Product/iterate common-range equality, category expansion/realization, analytic continuation, parallel transport and associativity remain their separate obligations; a local two-intertwiner or collision equation does not prove triple/five-point sewing or coherence.

*Needs:* 1.3, 1.6–1.7, 4.1/5.5a's actual finite-weight/Jordan suppliers, 7.2–7.3's same products and finite generation, and 8.1's coefficient/ODE/regular-singular analytic APIs. **Feeds:** 8.3 and Layer 9. Preserve the general nonnegative C₂ endpoint and the full logarithmic category, rather than replacing them with a finite list of source modules or ordinary semisimple examples.


### 8.3

Construct products for every z≠0, parallel transport, homotopy
invariance and natural associativity/swap isomorphisms.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 8.3a

Construct and compare the actual P(z)-parallel-transport functors,
using 7.1b's full logarithmic correspondence and actual representing
products, not just a point-evaluation identity. Fix the stated full module
subcategory and products U_z=X⊠_(P(z))Y for every z≠0, with their universal
maps i_z:X⊗Y→completion(U_z). Retain the matching generalized-weight,
truncation and grading hypotheses. For γ:z₁→z₂ in ℂ× choose the target
branch ell₂ with exp(ell₂)=z₂, and lift γ backwards from ell₂ to determine
ell_γ at z₁. This endpoint-anchored convention fixes the transport direction.
Let Y₂ be the full logarithmic intertwiner corresponding to i_(z₂).
Construct I_γ(u⊗v)=Y₂(u,exp(ell_γ))v by the finite generalized-weight
point evaluation, and prove it is a P(z₁)-intertwining map in the specified
subcategory. Obtain the unique actual all-mode map

`T_γ:U_(z₁)→U_(z₂)`, with `completion(T_γ)∘i_(z₁)=I_γ`,

from the P(z₁) universal property. Prove the componentwise extension of
T_γ to completions and the displayed equality; a linear map on the full
completion alone is not the required module morphism. Universal factors
must be in the actual target category and preserve its auxiliary grading.

Prove identity, reversed-path inverse, and concatenation with their branch
conventions: if γ₁:z₁→z₂ and γ₂:z₂→z₃, then
T_(γ₁ followed by γ₂)=T_(γ₂)∘T_(γ₁). Prove fixed-endpoint homotopic paths
give equal maps by their equal lifted endpoint values and universal-map
extensionality. Do not identify arbitrary paths with the same endpoints.
For all-mode maps f:X→X′ and g:Y→Y′ prove

`(f⊠_(P(z₂))g)∘T_γ = T′_γ∘(f⊠_(P(z₁))g)`.

Establish the actual P(z)-bifunctor maps and their completion formulas
first. After matching the source/canonical categories, construct the
comparison isomorphisms E(U_z)≅E(X)⊠_(P(z))E(Y) from the same universal
intertwiners and prove they commute with T_γ for every path. Equality of
point-evaluation coefficients is not this natural category comparison.

Use the source-qualified branch shift on each actual generalized block:
with E_N(s)=exp(sL(0)),

`I_(ell+s)(u,v)=completion(E_(U_z)(s)) I_ell(E_X(−s)u,E_Y(−s)v)`.

For a vector of generalized weight α with (L(0)−α)^m x=0, construct
E_N(s)x=exp(sα)Σ_(j<m) s^j(L(0)−α)^j x/j! and compare the finite-support
assembly with the canonical completed evaluation. No diagonalizability,
uniform nilpotence bound on the whole module, or C₂ premise is added to
this block calculation. The source's finite weight pieces and global
lower bound remain explicit in its matched subcategory; the canonical
per-coset category retains its separate closure/correspondence suppliers.
For a loop of counterclockwise winding n, this endpoint-anchored lift has
ell_γ−ell₂=−2πin. Retain that sign and all nilpotent terms in the induced
monodromy. A loop need not act trivially, even when its endpoints coincide.

Use these same actual transport maps, tensor maps and normalized analytic
associators to compare the fixed-z monoidal structure with the vertex
P(z) structure. For braiding at z=1, keep HLZ's commutativity map from
X⊠_(P(1))Y to Y⊠_(P(−1))X and its subsequent transport along the specified
upper-half-plane path −1→1. For associativity, move the parameters into
|ζ₁|>|ζ₂|>|ζ₁−ζ₂|>0, apply 8.2's same geometric associator, and transport
back with the specified cut-plane branch choices; for the fixed-z endpoint
use the positive-real paths of HLZ §12.2. Prove independence of
admissible auxiliary points/paths through analytic continuation and the
already specified uniqueness, not by arbitrary equality of endpoint maps.
The nested tensor element at z₁=z₂=1 need not exist in the completion;
prove object-map comparisons on valid evaluation regions and separating
functionals instead. Keep both associator directions explicit.

For completed product/iterate scaling, cancel the intermediate conformal
exponentials componentwise before scalar summation. Prove the required
absolute convergence/HasSum separately before interpreting that identity
as equality of analytic blocks. A pointwise equality of total tsums does
not establish this convergence or the associator. Pentagon, triangle and
both hexagons retain Layer 9's full analytic hypotheses and proof targets.

Source: HLZ VIII 1110.1931v1 §12.2, pp. 13–16, Remark 12.11 and the
path-composition/homotopy argument in Theorem 12.15's proof; keep
Assumptions 10.1/12.1/12.2 as specified in 8.2 and 9.1 for the coherence
endpoint. Maintained LogTensorPzPointTransport and PointScaling supply
the actual finite-block L(0) identities; LogAssocCompletedScaling supplies
componentwise intermediate cancellation, not a path-indexed tensor map.
**Needs:** 1.2–1.4's exact generalized categories/closures and restricted
pairings; 1.7/7.1b's full P(z) correspondence; 7.2–7.3's actual product
existence for the stated specialization; 8.1–8.2's analytic/uniqueness
suppliers for associator compatibility; canonical paths, logarithm lifts
and natural module maps. This is the transport interface of 8.3, not a
new general tensor-category or covering-space owner.

## Layer 9: HLZ braided coherence

**Needs:** Actual products, module categories and Layer 8 analytic suppliers;
canonical monoidal/braided category APIs.

### 9.1

State the general HLZ input in full: abelian groups A≤Ã; a strongly
A-graded Möbius/conformal V; strongly Ã-graded modules/generalized modules and
compatible intertwiners; a full subcategory C of those objects; real weights
and a per-object exponent K>0 with (L(0)−L(0)_s)^K=0; closure under images,
contragredients, finite sums and P(z)-products for a nonzero z; V∈C; the
expansion condition and the full HLZ VIII §12 triple-intertwiner absolute
convergence, multivalued continuation and regular-singular conditions.
Source: HLZ VI Assumption 10.1 and HLZ VIII Assumptions 12.1–12.2.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 9.2

Under those hypotheses, construct unit, associator and braiding, prove
naturality, pentagon, triangle and both hexagons, giving an additive braided
monoidal category; when C is also abelian, give its braided tensor category.
Source: HLZ VIII Theorem 12.15.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 9.2a Canonical ordinary associator

Construct the canonical ordinary associator and unitors on the
representing products of 6.3a and 8.2a, and prove their coherence.
Fix the same representing products and the associator obtained from the
complete four-point range comparison. Fix the upper-half-plane
skew phase `c_n=exp(−πi(n+1))` and its inverse phase. In modes the skew is
`c_n Σ_(j≥0) ((−1)^j/j!) L(−1)^j Y_(n+j)` with the input vectors exchanged;
truncation makes this sum finite. Prove all-state naturality and preservation
of the full universal property, then identify the right unitor with the
skew module-field representing product. This step needs chosen products
and full skew identities, not an analytic associativity or rationality input.
The skew equivalence alone does not prove either hexagon.

For four homogeneous inputs of weights α,β,γ,δ, pair with an output
functional supported on weight ε. Use one common chart with positions
`1+s+r, 1+s, 1, 0`, where `0<r<s` and `s+r<1`, and principal positive-real
powers. Construct the actual three-intertwiner expansion at each of the
five bracketings. At every internal node use mode
`weight_left+weight_right−weight_output−1`; the two intermediate weights
are w₁,w₂, with ε at the root. The factors are:

| Bracketing | Internal weights | Scalar coordinate factor |
| --- | --- | --- |
| L=(((XY)Z)T) | w₁ on XY, w₂ on (XY)Z | r^(w₁−α−β) s^(w₂−w₁−γ) |
| I=((X(YZ))T) | w₁ on YZ, w₂ on X(YZ) | s^(w₁−β−γ) (s+r)^(w₂−α−w₁) |
| M=X((YZ)T) | w₁ on YZ, w₂ on (YZ)T | s^(w₁−β−γ) (1+s+r)^(ε−α−w₂) |
| R=X(Y(ZT)) | w₁ on ZT, w₂ on Y(ZT) | (1+s)^(w₂−β−w₁) (1+s+r)^(ε−α−w₂) |
| P=(XY)(ZT) | w₁ on XY, w₂ on ZT | r^(w₁−α−β) (1+s)^(ε−w₁−w₂) |

For a module map k from a bracketed object to the output module, write
A_b(k,d,w₁,w₂) for its paired nested coefficient times this factor. Identify
it with the canonical completed evaluation on the matched modules; a total
tsum definition alone is not that analytic identification. For every b,k,d
prove both norm-fiber bounds
`∀w₁, Summable (w₂↦‖A_b(k,d,w₁,w₂)‖)` and
`Summable (w₁↦Σ_w₂ ‖A_b(k,d,w₁,w₂)‖)`.
Use these bounds to prove joint summability on ℂ×ℂ and both Fubini orders.
Slice convergence alone does not bound the outer sum of norms. If the
headline's triple-convergence supplier is used instead, prove its exact
coordinate, support and absolute-sum transport to these coefficients.

Prove each four-point edge inside that same five-point function, using
8.2a's same normalized associator with the unaffected internal weight fixed.
The edges are L→I→M→R and L→P→R. In the last edge P→R the fixed ZT weight
moves from the second index to the first; prove the `(w₁,w₂)↦(w₂,w₁)`
exchange with the corresponding factor and the justified swapped Fubini order.
Prove injectivity of the complete L evaluation on all module maps k, using
coefficient uniqueness and nested universal-mode spanning. The two pentagon
paths then have equal evaluations by chaining the five edge identities;
faithfulness yields equality of the actual module maps, and the fourfold-mode
spanning theorem gives the full pentagon. The edge suppliers do not assume
the desired equality of paths.

For the triangle, prove both inverse unitors are the universal coefficient
at the vacuum vector and inner mode −1. The right-vacuum coefficient is
surjective because it is the inverse right unitor. Thus linear maps out of
`(X⊠V)⊠Y` are determined by the creation slice
`Y^((X,V),Y)_q(Y^(X,V)_(-1)(x,1),y)`.
For the same analytic associator a, prove on this slice that
`(id_X⊠l_Y) a_(X,V,Y)` gives `Y^(X,Y)_q(x,y)`. This reduced vacuum
creation compatibility is equivalent to the full triangle; a separately
chosen vacuum associator satisfying the triangle must first be proved equal
to the global analytic associator. No arbitrary vacuum-module vector or
independent inner mode is required by this reduced test.

Prove the full naturality, pentagon and triangle as equalities of the same
canonical module maps and instantiate the monoidal structure. The braiding,
both hexagons and the general logarithmic HLZ construction remain the
independent targets of 9.2–9.3. A conditional monoidal assembly does not
supply five-point sewing or vacuum creation compatibility.

**Needs:** 1.3a's matched supported duals; 1.6a's full skew comparison;
6.3a's actual bifunctor/category equivalence; 8.2a's normalized associator;
8.2/9.1's exact triple analytic suppliers and coefficient uniqueness.

### 9.2b Canonical ordinary braiding

Construct and compare the actual ordinary braiding, both hexagons and
their analytic suppliers, using the same products and normalized associator
as 6.3a, 8.2a and 9.2a. For an admissible phase p, require
`p(n+1)=−p(n)` and `p(n)≠0`. The universal property gives
`c^p_(X,Y):X⊠Y≅Y⊠X`, characterized at every complex mode by
`c^p_(X,Y) Y^(X,Y)_n(x,y) = Ω_p(Y^(Y,X))_n(x,y)`.
Prove naturality in both inputs and the inverse formula
`(c^p_(X,Y))⁻¹=c^(p⁻¹)_(Y,X)`. Double braiding acts on the same universal
coefficient by `p(n)^2`; for the upper phase this is `exp(−2πi(n+1))`.
Compare the actual vacuum unitors and prove `c_(X,V) ≫ l_X = r_X`.
These algebraic comparisons use the chosen full representing products;
they do not require an analytic hexagon hypothesis.

For the braided endpoint use precisely the two phases
`p_+(n)=exp(−πi(n+1))` and `p_−(n)=exp(πi(n+1))`.
An arbitrary admissible phase is not an allowed hexagon supplier: multiplying
p_+ by a constant changes the two sides by different powers of that constant.
For all ordinary X,Y,Z,T, take K of type `((Y⊠Z),X;T)`, M of type
`((Y⊠X),Z;T)` and G of type `(Y,(Z⊠X);T)`. If on all complete real
four-point tests `It(K)=Pr(G)` and
`It(M)=Pr(G∘(id_Y×c^p_(X,Z)))`, prove the exact identity
`Pr(Ω_p K)=It(M∘(c^p_(X,Y)×id_Z))`.
With the same evaluation associator and iterate faithfulness, prove that
this identity is equivalent to the forward hexagon as an equality of
module maps. Prove the reverse hexagon by inverting the forward hexagon
for the inverse phase, with the required argument permutation. Thus the
two phase identities provide both canonical hexagons; the equivalence is
an interface theorem, not itself a producer of either analytic identity.

Supply the following concrete half-plane theorem for every product J and
supported homogeneous four-point test d. Set
`P_J,d(ζ)=Σ_w c_w exp((δ−α−w) Log ζ)` on `|ζ|>1`.
For each sign s∈{−1,1}, construct one function Φ analytic on the whole open
half plane `s Im ζ>0`, agreeing with this exact absolutely convergent product
there when `|ζ|>1`. Retain the principal-log branch, the same supported
functional and all external weights. Reduce an arbitrary ordinary product
by finite simple presentations of all four external modules. For each
component prove the intermediate-weight support has finitely many disjoint
classes `r+ℕ`, no nonzero piece below r, and unique `(r,n)` coordinates.
Reindex the justified weight sum to the finite sum
`Σ_r exp((δ−α−r) Log ζ) G_r(1/ζ)`, where
`G_r(x)=Σ_(n≥0)c_(r+n)x^n` is the same product-coefficient series.
Produce its rational Fuchsian equation from the actual Huang product ODE,
with coefficients satisfying `(1−x)^b a_i(x)=p_i(x)` and p_i polynomial.
Continue each G_r to the appropriate half plane using Möbius charts and
the Frobenius fundamental system. Prove chart agreement on nonempty open
overlaps and hence one analytic function, then restore the finite external
sum and the exact original product on the common domain. A separately
chosen solution with the same differential equation is insufficient.

In the hexagon coordinate r with positions `1+r,1,0`, set κ=sπi,
`ℓ_K=κ−Log(1+r)` and `ℓ_M=Log r−Log(1+r)−κ`.
Compare the K-iterate, G-product, inner-braided product and M-iterate
expansions on their actual overlaps. Prove the inner-braiding translation
formula with its `Σ_j(−1)^j/j!` terms and the common weight factor;
supported-dual lower truncation makes the relevant translation sums finite.
The circle `|1+r|=1` and line `Re r=−1/2` meet at equilateral points where
none of these expansions converges. Use the proved half-plane continuation
of the same product to glue across this gap, preserving the phases and
coordinate factors. Derive both continued-iterate identities, then the
analytic identities and both hexagons. Local overlap equalities alone do
not close this cycle.

For the PBW-relative strongly rational specialization, prove the exact
canonical PBW comparison and all finite external/weight-class reassembly,
product ODE and chart-gluing hypotheses used above. Reuse its supplied
monoidal structure; its braiding must satisfy both hexagons for that same
associator. The specialization does not remove the general logarithmic
construction or original Huang hypotheses.
Transport the same monoidal structure, braiding and hexagon equalities
through the actual equivalence and all-mode product comparisons. This yields
the ordinary braided structure; rigidity, pivotal monoidality, ribbon,
nondegeneracy and the full logarithmic construction remain 9.3–10's targets.
**Needs:** 1.3a, 1.6a, 6.2a, 6.3a, 8.2a, 9.2a; full Huang product-ODE and
Frobenius suppliers in 8.2/9.1; canonical PBW comparison; canonical monoidal
and braided APIs. Sources: FHL skew symmetry; Huang convergence/extension;
HLZ VIII §12; the pinned maintained files named above.

### 9.3

For the C₂ category in Layer 7, prove every closure and analytic supplier
and the exact bridge to HLZ's real-weight category, then construct its actual
braided tensor category. Preserve the complex-weight definition. A conditional
assembly taking tensor existence or convergence as input does not discharge
this endpoint. Compare CFT and general nonnegative constructions.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 9.3a

Prove the logarithmic five-point joint-sum and analytic comparisons
on 9.3's same canonical completed coefficients. For the CFT-type
specialization, fix the actual canonical VOA with C₂-cofiniteness,
seven actual grading-restricted generalized modules, finite generation of
each underlying weak module, three specified logarithmic intertwining
operators, four homogeneous inputs with their actual complex weights,
and a scalar linear test on the output. For fixed a,b,c∈ℂ and k,l,j∈ℕ,
retain the actual modes (a+m,b−m+n,c−n), m,n∈ℕ. Prove joint norm summability of C_mn·t^m·u^n and both iterated-sum
orders for the actual product, pair and middle bracketings, consuming the
qualified source proofs only after identifying these canonical coefficients. Product requires ‖t‖<1 and ‖u‖<1; Pair and Mid require
‖t‖+‖t‖‖u‖<1 and ‖u‖<1. Do not replace the latter by the product polydisc.

Prove joint absolute convergence of the complete logarithmic polynomial
Σ_(k,l,j) e₁^k e₂^l e₃^j C_mn(k,l,j) on those same coefficients. The sum is finite by
common module-level log cutoffs from finite generation, uniform in m,n;
it is not a log-free truncation or a collection of statewise bounds.
Transport the qualified full-log Fubini proof through the exact coefficient
identities; this consumes an existing proof rather than re-proving its
source statement on a renamed source record.

Prove the transport identity to the canonical three-intertwiner scalar
block on a specified noncollision chart: identify the actual operators,
intermediate modules, input ordering, scalar test and all mode bases;
write the physical coordinates giving t,u, the complex-power prefactors
and compatible logarithms giving e₁,e₂,e₃. Prove that the complete
canonical series has the same HasSum after these substitutions. If its
indexing requires integer shifts, additional cosets or nonhomogeneous
inputs, first prove the corresponding truncation-shift identity including
finite correction terms, finite coset coverage and finite homogeneous
reassembly. A single fixed a,b,c series does not cover all these pieces.
Retain nonzero coordinate/power conditions in this transport even though
the source power series permits t=0 or u=0.

For Pair preserve its actual operator/input orientation; for Mid compare
its literal flipLogModes input with the canonical skew/braiding map,
including the prescribed path and phases. An input flip alone is not a
braiding theorem. On overlaps prove that the transported bracketings
continue the same analytic matrix coefficient. Then discharge the
five-tree comparisons, naturality and pentagon for 9.3's actual tensor
choices; separate convergence of three series does not prove equality,
and the ordinary finite-presentation route of 9.2a does not discharge
the generic logarithmic construction. For 9.3's general nonnegative VOA endpoint, separately prove the same
analytic results without imposing this specialization's CFT-type
hypotheses. If consuming the selected source proof, its actual source
structure includes CFT type even without a separate hCFT argument, so an
explicit source-to-canonical comparison and hypothesis weakening are needed.
Closure, the real-weight bridge,
global continuation and both hexagons remain the original independent
obligations.
**Needs:** 0.2a, 1.3a, 1.6a–1.7, 4.1, 5.5a, 7.2–7.3, 8.2b and 8.3a;
canonical completed scalar evaluation and the qualified joint/full-log
proof suppliers. Proof provenance: maintained Product, Pair and Mid give
the source joint norm sums and log-polynomial Fubini under the stated
CFT-type/category and finite-generation hypotheses. Their coefficient and
branch comparisons are the canonical targets above.
Source: HLZ VII Theorems 11.6/11.8 and
HLZ VIII Assumption 12.2; the latter's triple-convergence input must be
derived for the chosen category, not silently assumed in 9.3.

## Layer 10: Huang rigidity, ribbon and modularity

**Needs:** The ordinary headline hypotheses, Layer 6 and the ordinary
analytic/genus-one suppliers in Layers 5 and 8, the ordinary specialization
of 9.2, and canonical rigid/pivotal/ribbon APIs. Derive that specialization
with trivial strong grading and Jordan exponent K=1: 5.5 supplies real weights,
6 supplies ordinary product closure, and 8 supplies the required analytic
hypotheses. Its pentagon, triangle and hexagons precede rigidity.

### 10.0a

Under the ordinary headline hypotheses, construct the genus-one
q-traces of products of geometrically modified intertwining operators among
irreducible modules, including the two-intertwiner blocks used in the fusion
identities. Prove convergence in the ordered q-annuli, multivalued analytic
continuation on the punctured elliptic configuration space, the required
genus-one associativity identities and SL₂(ℤ) transformation laws. These are
blocks with intertwiner insertions, not merely traces of module zero modes.
Source: Huang, *Differential equations, duality and modular invariance*,
Theorems 3.9/4.1/4.2/4.3/5.4/7.3; Theorem 7.2 proves the required hypothesis
bridge from the headline's reducibility and C₂ conditions.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 10.0b

Use 10.0a and the genus-zero fusing/braiding transformations of Layers
8–9 to prove that the genus-one S action diagonalizes the fusion matrices.
With 0 denoting the vacuum type, prove S_0d≠0 and
N_ab^c=Σ_d S_ad S_bd (S⁻¹)_dc/S_0d. Prove that each vacuum/contragredient
fusing coefficient F_a used to normalize e_a=F_a⁻¹·hat_e_a is nonzero.
Source: Huang, *Vertex operator algebras and the Verlinde conjecture*,
Proposition 5.1, Theorem 5.2, Corollary 5.4 and Theorem 5.5.

*Needs:* §10.0a; the prerequisites at the start of this layer.

### 10.0c

Prove the geometric-insertion, product/iterate and vacuum-channel
identities for the canonical genus-one blocks before using 10.0b to
normalize duality. Retain the ordinary headline hypotheses;
the complete irredundant family, the specified vacuum identification,
actual fusion-product choice and the same associator of 9.2a–9.2b. This
roadmap owns the comparison; it consumes the actual analytic suppliers of
10.0a and the genus-zero transformations of Layers 8–9.

- Geometric insertion: identify the normalized positive-Virasoro coordinate
  conjugation of an intertwiner, on all three modules, with its independently
  defined substituted field. Compare it with Huang's insertion
  `Y(U(q_z)w,q_z)`, where `q_z=exp(2πiz)`, retaining the 2πi factors,
  inverse coordinate map and branch choices. Transported truncation,
  derivative, energy and Jacobi laws do not by themselves prove this
  equality. Establish it coefficientwise and then on the actual convergent
  blocks, with the same intertwiner and insertion states.
- Product/iterate transport: produce the product Euler system with one
  polynomial kernel family common to the finite channels, its degree bound
  `deg P_fgp≤c·p+d`, actual product summability, iterate weighted-sup bounds
  and the real-segment associativity identity. Use these analytic identities to derive the formal Laurent system for
  every traced level n. Identify its actual trace coefficients; existence
  of an abstract transport theorem is not a genus-one modularity proof.
  Prove the row coefficients are those of 10.0a's same analytic block;
  a matching recurrence for a separately chosen series is insufficient.
- Vacuum-channel transport: compute the actual B-cycle continuation of the
  two-intertwiner block and its S transformation on the same branch-normalized
  block space. Identify its transfer coefficients with the actual
  fusion-summand morphisms. Retain the nonzero scalar and every quantified actual fusion-channel
  transfer choice, rather than replacing its continuation identity by a
  numerical S-matrix relation alone. For every
  specified transfer choice and its actual transfer scalars β, produce Ω
  with Ω_0≠0 and `Σ_y S_xy·B_yz=Ω_x·S_xz`, where B is that choice's
  transfer matrix. For this continuation identity, construct
  the actual block space, its S-stable non-vacuum remainder R, independence
  of the vacuum-channel blocks modulo R, and `T_B S=S T_A` on those blocks.
  Prove the A/B continuation identities modulo R and retain the common
  nonzero B-cycle normalization κ; the abstract bridge yields Ω/κ, so
  compare this normalization before identifying its output with Ω above.
  Genus-zero
  coherence and finite Hom traces then identify the transfer matrix with
  the zigzag scalar times the actual fusion matrix; they allow that scalar
  to vanish before the independent genus-one argument is supplied.


For the canonical strongly rational and pseudo-unitary specialization, keep the actual four-point block family,
its analytic continuation data, the exhaustive module family, labels a,b,
vacuum v₀, actual transfer choice c and its scalars β. Prove that the
A-cycle scalar Ω_A has Ω_A(v₀)≠0 and the reversed-pair conjugation scalar
μ is nonzero; identify the final transfer eigenvalue by

`Ω_final(x)=exp(2πi·h_b)·Ω_A(x)/μ`,

and satisfies `Σ_y S_xy·B_yz=Ω_final(x)·S_xz` for every x,z. Identify β with the coefficients of the actual fusion-summand maps,
using their chosen retraction/section and the same A/B-cycle functions
on the canonical block space. Retain the phase,
nonzero denominator and common normalization through the transfer-matrix
and zigzag comparisons; do not equate Ω_A, Ω_final or a separately
normalized abstract eigenvalue without proving the intervening scalar
identity. This specialization requires strong rationality and pseudo-unitarity, the
PBW-dependent Zhu family, its actual analytic all-insertion modularity,
irredundancy, completeness and the specified vacuum-module equivalence.
The analytic four-point data, actual fusion choice and associator must
agree throughout. Prove the original Huang route under 10.0a/10.0b's
hypotheses separately. Neither route assumes already-established rigidity
or Verlinde.

The maintained conditional implication from vacuum-channel transport to
fusion eigenvalues, and its equivalence with fusion eigenvalues plus
nonzero zigzag, are comparison tools. They are not an independent producer
of vacuum-channel transport. Follow the acyclic order: actual analytic
blocks/continuation → vacuum-channel transport → nonzero zigzag and fusion
eigenvalues → normalized duality. Do not use 10.1's later rigidity or an
assumed Verlinde formula to discharge this route's prerequisite.

State the actual coordinate and trace equalities, all
summability/degree hypotheses and the full vacuum-channel quantifiers;
prove the source-to-canonical comparisons for the same blocks, module
family, fusion choice and associator. Preserve the separate one-point
zero-mode interfaces of 5.1–5.3 and the full logarithmic Layer 8/9 targets.
Source: Huang math/0303049v4, Theorems 4.1/4.3/7.2/7.3, and
math/0406291v3, Proposition 5.1 and Theorem 5.2, with their stated hypotheses.

*Needs:* §§5.1–5.3, 9.2a–9.2b, 10.0a–10.0b; the prerequisites at the start of this layer.

### 10.1 Actual rigid duality

Construct actual evaluation/coevaluation and both triangle identities,
left/right dualities and naturality, with contragredients as the specified duals.
Use the nonzero fusing coefficients proved in 10.0b to normalize the
evaluation maps. Source: Huang, math/0502533v2, §3 and Theorem 3.8.

*Needs:* §10.0b; the prerequisites at the start of this layer.

### 10.1a

Construct the actual canonical right and left dual pairings under
10.1's hypotheses, with the monoidal structure and associator of 9.2a–9.2b. For a complete,
irredundant family of actual irreducible modules with a specified vacuum
isomorphism, choose a label a and an actual isomorphism `M_a≅M_b'`.
Construct nonzero `ε:M_a⊠M_b→V` and `η:V→M_b⊠M_a` from the vacuum
fusion channels. Set X=M_b and Y=M_a. On this same pair define
`zig_X=l_X⁻¹ ≫ (η⊠id_X) ≫ a_(X,Y,X) ≫ (id_X⊠ε) ≫ r_X`,
`zig_Y=r_Y⁻¹ ≫ (id_Y⊠η) ≫ a_(Y,X,Y)⁻¹ ≫ (ε⊠id_Y) ≫ l_Y`.
Prove the exact equality `(zig_Y⊠id_X) ≫ ε=(id_Y⊠zig_X) ≫ ε`.
The genus-one input must show that this actual zig_X is nonzero: compare
vacuum S covariance, conjugation, channel S stability and channel
independence with 10.0a's geometrically modified blocks and the same
normalized four-point maps. A nonzero fusion multiplicity alone does not
prove nonzero zig_X.

By Schur write `zig_X=s id_X` and prove s≠0. Replacing η by s⁻¹η gives
zig_X=id; Schur makes zig_Y scalar, and the displayed snake equality with
ε≠0 forces its scalar to be 1. Thus construct the exact pairing, not merely
its existence dimension. Compare this rescaling with 10.0b/10.1's fusing
coefficient convention, including the chosen vacuum and intertwiner bases;
prove the equality of the resulting normalized maps rather than identify
the scalar s with a differently normalized F_a by naming.

For a finite biproduct `X=⊕_j X_j`, use `X*=⊕_j X_j*`, inclusions
`i_j:X_j→X`, `d_j:X_j*→X*` and projections `p_j:X→X_j`, `q_j:X*→X_j*`.
Use `η_X=Σ_j (i_j⊠d_j) η_j` and
`ε_X=Σ_j ε_j (q_j⊠p_j)` (function-composition notation).
Prove both snakes with the biproduct projection/inclusion identities and
separate linearity of tensor morphisms; include the empty sum/zero object.
Transport along each actual semisimple decomposition and prove the dual is
isomorphic to the restricted contragredient, with evaluation and
coevaluation preserved. Use uniqueness of right duals to identify the
induced dual morphism with the restricted transpose. Derive left duals
through the same braiding, then prove the analogous comparison and both
left snakes. Transport these exact pairings through 6.3a's actual monoidal
equivalence to obtain canonical right/left rigid structures.


**Needs:** 1.3a contragredient/all-state morphism comparisons; 6.2a/6.3a;
9.2a/9.2b; 10.0a/10.0b; finite biproduct and Schur APIs; the actual PBW, exhaustive Zhu-family and genus-one hypotheses
when the canonical strongly rational and pseudo-unitary specialization is used.

### 10.2 Canonical ribbon structure

Construct the canonical twist, balance, pivotal/ribbon coherence and
categorical dimension comparisons. Prove monoidality of the pivotal structure;
double-dual naturality alone does not supply it.

*Needs:* The prerequisites at the start of this layer suffice for this section.

### 10.2a

Construct the twist and double-dual comparisons on those actual rigid
objects in the canonical ordinary-module category. Use the internal weight
decomposition to define `θ_X|X_α=exp(2πiα) id`, with inverse scalar exp(−2πiα).
Prove every integer-weight mode commutes with this periodic diagonal map
and prove naturality on all module morphisms. On each homogeneous
universal coefficient, compare its output weight `α+β−n−1` and 9.2b's
double-braiding scalar exp(−2πi(n+1)); universal spanning proves the actual
balancing identity `θ_(X⊠Y)=(θ_X⊠θ_Y) ≫ c_(X,Y) ≫ c_(Y,X)`.
The categorical twist remains exp(2πih_i); character T additionally
contains exp(−2πic/24), as in 5.3d. Preserve this distinction in every
matrix comparison.

For any chosen right duals, compare the two right duals of X*: the given
X** and X with twisted swapped evaluation
`ε'_X=(θ_X⊠id_(X*)) ≫ c_(X,X*) ≫ ε_X`.
Construct `p_X:X≅X**` by uniqueness of the right dual and prove
`(p_X⊠id_(X*)) ≫ ε_(X*)=ε'_X`.
Prove transpose injectivity, all-morphism naturality and uniqueness of this
family under that evaluation identity. Compare to the canonical Drinfeld
and twist isomorphisms with the same direction and braiding convention.
The natural evaluation-defined family must also have tensor monoidality:
compare the canonical anti-monoidal dual comparison and resulting
`γ_(X,Y):X**⊠Y**≅(X⊠Y)**`, prove
`p_(X⊠Y)=(p_X⊠p_Y) ≫ γ_(X,Y)` and the corresponding unit identity,
using balancing and coherence of these same duality maps. Dimension
multiplicativity on labelled simples is not a substitute for these maps.

For twist-dual compatibility, compare the contragredient weight α piece
with the dual of the same weight α piece, without complex-conjugating α.
On each simple the twist of its actual dual is the same scalar exp(2πih).
Prove additivity and complex linearity of the categorical mate. A split
finite presentation with `Σ_j i_j p_j=id_X` then gives
`θ_(X*)=(θ_X)*` for every object. Compare any choice of right dual to the
contragredient pairing by uniqueness, including the counit of the actual
equivalence; prove the result for arbitrary chosen right duals, not only a
preferred object name. For the finite-split specialization use the canonical
strongly rational and pseudounitary hypotheses, and retain every actual
weight-space, splitting and comparison premise of that branch.

Build the canonical ribbon structure only after the tensor/unit pivotal
coherence and dual compatibility hold. Transport the same evaluation,
coevaluation, twist and pivotal maps; prove equality of the categorical
traces and dimensions under that comparison. Apply 10.2b's native
balanced-to-pivotal and ribbon-to-spherical producers after proving the
actual VOA twist/duality comparisons; do not duplicate those generic
constructions. Compare all canonical ribbon fields, including tensor/unit
coherence, and retain 10.2's original Huang hypotheses outside the
strongly rational/pseudounitary specialization.

**Proof provenance:** BraidRibbonTwist supplies the internal-weight twist
candidate; HuangRigidPivotal supplies its evaluation-defined naturality and
uniqueness. Its source PivotalStructure does not impose tensor monoidality.
HuangRigidTwistDual supplies the same-scalar, finite-split and model transport
route under its source Nice=StronglyRational∧PseudoUnitary hypotheses.
The source modelPivotal and HuangRigidAssembly uniqueness supply a candidate
for the canonical comparison, not the stronger monoidality field. Match the
source RibbonStructure field by field with the actual canonical ribbon API.
These source names identify proof material, not extra target carriers.
**Needs:** 9.2b actual braiding; 10.1/10.1a exact pairings; canonical
anti-monoidal dual and double-dual coherence; finite-split/all-weight APIs.

### 10.2b

Apply the native balanced-to-pivotal and ribbon-to-spherical producers to
the canonical category of ordinary VOA modules from 9.2b–10.1a. Prove that
10.2a's actual natural twist is a `BalancedCategory` structure with its
balancing and unit identities, and prove its right-dual compatibility as
`TauCeti.RibbonCategory`. Under the existing rigid structure, use
`TauCeti.pivotalOfBalanced` and
`TauCeti.sphericalCategory_pivotalOfBalanced` directly. The generic tensor,
unit and sphericality construction is supplied by these declarations.

Prove that the induced pivotal component is the same `p_X` constructed in
10.2a, using its exact evaluation identity and the native formula
`TauCeti.pivotalOfBalanced_pivotalIsoApp_hom`, namely `p_X=θ_X ≫ u_X`.
Compare chosen contragredient pairings with the native right duals by their
uniqueness. Compare the canonical anti-monoidal dual maps `δ_(X,Y)` and
`δ_1` with the evaluation-defined maps, retaining the inverse-monodromy
braiding convention. The native tensor/unit equations give, after these
comparisons,
`p_(X⊠Y)=(p_X⊠p_Y) ≫ δ_(Y*,X*) ≫ (δ_(X,Y)^(-1))*` and
`p_1=δ_1 ≫ (δ_1^(-1))*`.

Transport both native pivotal traces, unit endomorphism scalars and closed
diagrams through the actual braided monoidal equivalence of 6.3a/10.3a.
State finite-biproduct, complex-linearity and unit-scalar premises wherever
numerical trace consumers need them. The comparison retains the original
Huang endpoint without adding positive-weight or PseudoUnitary hypotheses.
It supplies no nondegeneracy, S normalization, Bantay formula or finite
exponent theorem by itself.

**Needs:** 9.2b, 10.1a/10.2a (actual rigid pairings and VOA twist),
6.3a (braided monoidal equivalence), 10.3a/10.3b (trace/orientation
comparisons); native `TauCeti.pivotalOfBalanced` in
`TauCeti/CategoryTheory/Monoidal/Pivotal/OfBalanced.lean` and
`TauCeti.sphericalCategory_pivotalOfBalanced` in
`TauCeti/CategoryTheory/Monoidal/Pivotal/Ribbon/Basic.lean`.

### 10.3 Categorical Hopf-link matrix

Construct the categorical Hopf-link matrix H using the duality and
ribbon structures of 10.1–10.2. Specify the contragredient labels and
index conversion in Huang's closed double-braiding diagram and prove
S_ab=S_00 H_ab in those conventions, with S_00≠0 from 10.0b. Thus the
analytic S agrees with the normalized categorical matrix, not the
unnormalized Hopf-link traces. Prove categorical nondegeneracy and construct
the intrinsic modular tensor category; use the already proved Verlinde
formula for the fusion consumers.
Source: Huang, math/0502533v2, §2 display s-form-3, Corollary 4.4 and
Theorems 4.5–4.6.
Do not add positive nonvacuum conformal weights or a
PseudoUnitary premise absent from Huang's stated theorem.

*Needs:* §§10.0b, 10.1–10.2; the prerequisites at the start of this layer.

### 10.3a

Construct a small braided model equivalent to the actual ordinary-
module category, preserving tensor maps, unit, braiding and conformal twist,
and prove its complete numerical comparison with 10.3. Fix the actual simple-label
isomorphisms, the contragredient permutation and that same equivalence.
With the canonical ribbon structure of 10.2a, compute the closed
double-braiding diagram using the specified evaluation and coevaluation;
prove transport of the diagram and scalar of the unit endomorphism.
Identify it with the normalized analytic S from 10.0–10.3 in one explicit
orientation, including all conjugation/dual-label conversions. Prove the
full matrix equality and S_00≠0; then derive determinant nonvanishing.

A pointwise disjunction `S_ab=S_00 S̃_ab` or
`S_ab=S_00 conj(S̃_ab)` does not choose one common orientation for the
whole matrix. Prove the coherent comparison before deriving nondegeneracy.
For the same labelled objects and one fixed pivotal structure, prove
qdim(X_a)=d_a and qdim(X_a⊠X_b)=d_a d_b from the actual trace calculations.
An equivalence between a residual condition and numerical modularity is a
consumer of that theorem, not its proof. Keep choices of right duals
explicit and compare them by their unique pairing maps. The original
Huang hypotheses remain; do not assume the sought modular structure or
add PseudoUnitary to obtain it.
**Needs:** 10.0a/10.0b, 10.1a, 10.2a; same-label structural comparison;
canonical ribbon traces and finite matrix APIs. Sources: the maintained
HuangRigid/RepPackaging files above and 10.3's cited Huang theorem.

### 10.3b

Prove the canonical quantum-dimension, fusion and S-symmetry
comparisons on 10.3a's same actual category and analytic family. Fix the
same complete actual
simple family, vacuum label 0, normalized analytic representation and
contragredient involution σ. Prove `σ²=id`, `σ(0)=0`,
`N_(b,y)^0=δ_(y,σ(b))` and `S²=C_σ` from the pinned all-insertion
modularity and actual vacuum fusion channels. Prove `S_(0,σ(b))=S_(0,b)`
and hence the same normalized vacuum-row dimension `d_(σ(b))=d_b`.
Use 5.3a's all-insertion trace identity on those same modules and
conformal weights to identify S with ρ(S). Equality of ordinary characters
alone does not identify a matrix when those characters have linear relations.

For the pair X=M_b, Y=M_(σ(b)), retain 10.1a's nonzero ε,η and its exact
zig-zag scalar s≠0. Construct a vacuum retraction π with `η ≫ π=id_V`.
Using these same universal intertwiners and the upper phase, prove
`Y^π=μ Ω₀(Y^ε)` with μ≠0. Universal spanning then gives
`π=μ(c_(X,Y) ≫ ε)` and `η ≫ c_(X,Y) ≫ ε=μ⁻¹ id_V`.
Compute the trace of the unique twist-pivotal candidate using the exact
pairing `(s⁻¹η,ε)`: for t_b=exp(2πih_b), its dimension is
`t_b s⁻¹ μ⁻¹`. Prove that this trace can be evaluated with any exact
pairing by the unique right-dual comparison, and transport the same
composite through the actual braided monoidal equivalence, including its
unit comparison. Scalars of End(V) must agree with scalars of End(1).

Keep the same μ explicit in the genus-one skew/conjugation identity;
an existential phase/eigenvalue record loses the required normalization.
For the same B-cycle transfer matrix B prove its vacuum row identity
`μ Σ_y S_(0,y) B_(y,z)=t_b exp(−2πih_0) S_(0,z)`.
Identify `B_(y,z)=s N_(b,y)^z` using those very ε,η and the same evaluation
associator, not independently normalized transfer data. Since h_0=0,
the z=0 identity, vacuum fusion and S_00≠0 give `μ s d_b=t_b`.
Thus the actual twist-pivotal dimension equals d_b, uniformly for any
choice of right duals. Construct the arbitrary-pairing and unit-scalar maps
and prove every vacuum-row, finite-insertion and analytic identity on
10.0–10.2a's same canonical family and normalized pairings.

Supply S symmetry without assuming the desired categorical S comparison.
Use the complex-linear rigid adjunction
`Hom(X_a⊠X_x,X_y)≃Hom(X_a,X_y⊠X_x*)` and the actual identification
`X_x*≅X_(σ(x))` to prove `N_(a,x)^y=N_(y,σ(x))^a`.
With commutativity this gives `N_(a,x)^y=N_(a,σ(y))^(σ(x))`.
For the finite matrices prove that common fusion eigenvectors, the vacuum
unit row, equality of vacuum row/column, this duality and `S²=C_σ` imply
`S_ab=S_ba`. Use the actual inverse `S⁻¹=S C_σ` and evaluate the left/right
eigenvector identities at the vacuum; include the complete label set.
These symmetry arguments use already established rigidity and analytic
fusion eigenvectors, not the numerical modularity conclusion.

Compare categorical fusion multiplicities with dimensions of the same
VOA intertwiner spaces, using the all-mode universal products, the actual
monoidal equivalence and semisimple Hom-dimension symmetry. For the same
pivotal trace prove cyclicity, invariance under isomorphism and finite
biproduct additivity, then
`qdim(X_a⊠X_b)=Σ_c N_(a,b)^c qdim(X_c)=d_a d_b`
from the analytic vacuum eigenvector. Separately retain 10.2a's pivotal
tensor/unit monoidality; this finite numerical equality does not replace it.
Prove the exact trace/decomposition identities and categorical balancing
`S̃_ab t_a t_b=Σ_c N_(a,b)^c t_c qdim(X_c)`.
The analytic balancing identity is
`S_00 Σ_c N_(a,b)^c t_c⁻¹ d_c=t_a⁻¹ t_b⁻¹ S_ab`.
Derive it from the same analytic fusion eigenvectors, S symmetry and
`T S T S T=S`, explicitly cancelling the common nonzero character factor
`T_0=exp(−2πic/24)` in `T_a=t_a T_0`.
Use the proved real conformal weights so `conj(t_a)=t_a⁻¹` and the proved
real dimensions qdim(X_c)=d_c. Compare the two balancing identities to
obtain the coherent full equality
`S_ab=S_00 conj(S̃_ab)` in the source orientation, for every a,b.
This is a single common orientation for the whole matrix, rather than
independent pointwise choices. Compare its closed diagram with 10.3's H_ab
and prove the exact orientation/dual-label conversion before asserting
that canonical normalized matrix equality.

Prove the full fusion-multiplicity, dimension-to-tensor and common-
orientation comparisons on these canonical objects. Retain 10.0–10.3's
original Huang hypotheses and the separate full logarithmic endpoint.
Any stronger source specialization must retain its additional hypotheses
when used as implementation material.
**Proof provenance:** the maintained dimension/symmetry producers and
SMatchInput residual equivalences are material for these same canonical
identities. Match their all-insertion family, pairings, phases, normalization
and real-weight hypotheses; a residual record does not prove the target.

**Needs:** 5.3a/5.3d pinning and T normalization; 5.5 real-weight suppliers;
10.0a/10.0b analytic fusion/genus-one identities; 10.1a exact pairings;
10.2a full canonical twist/pivotal comparison; 10.3a same-label diagrams;
finite linear algebra, rigid adjunction and trace APIs.

### 10.3c

Compare the actual Zhu representation with a strong spherical fusion
and modular realization. Use the same complete simple labels, vacuum,
ordinary-module braided monoidal equivalence and twist of 10.3a–10.3b,
with 10.2b's strong pivotal structure. Construct the finite semisimple
presentation, Hom finiteness and the linear isomorphism
`unitScalar:ℂ≃End(1)` with `unitScalar(z)=z id_1`; prove its inverse agrees
with the scalar used in 10.3b's trace. Identify the strong right trace with
the earlier same-pairing trace, not an unrelated pivotal dimension.
Prove both unit-scalar and same-pairing trace comparisons on this
actual model before numerical modular calculations.

Fix the actual contragredient involution σ. From the fusion eigenvectors,
S symmetry, S²=C_σ, the modular group relation and conjugated balancing,
prove `S_(σ(a),b)=conj(S_ab)` without assuming S unitarity as an extra
premise. Keep the common nonzero character factor T_0 in the group
relation; with t_a=exp(2πih_a), its scalar is T_0^(-3).
Prove the dual-simple isomorphism `X_a*≅X_(σ(a))` using the rigid Hom
adjunction and finite semisimple multiplicities. Define the categorical
matrix in the Ng–Schauenburg convention by the right trace of double
braiding of X_a* with X_b. Transport this diagram through that isomorphism
and prove `H^NS_ab=S̃_(σ(a),b)`, hence
`S_ab=S_00 H^NS_ab` from 10.3b's common conjugate orientation.
No reversal of the actual braiding or entrywise choice of orientation is
needed in this comparison. Prove categorical determinant nonvanishing
using S²=C_σ, C_σ²=I and S_00≠0. Construct the modular structure with
10.2b's same twist/pivotal compatibility and these exact diagrams.

For any representation datum on those same actual modules and conformal
weights, prove its all-insertion trace identity and identify its
representation as in 5.3a. After one explicit label equivalence obtain
`ρ(S)_ab=S_00 H^NS_ab`,
`ρ(T)_aa=T_0 θ_a`, and `ρ(T)_ab=0` for a≠b,
where T_0=exp(−2πic/24) and θ_a=exp(2πih_a).
Keep S_00 and T_0 as nonzero scalars; θ and the character T remain distinct.
Construct the charge-star, dual-label and full categorical comparison
on the small model with the exhaustive actual module data. Prove every
all-insertion premise and the representation witness. This does not
construct a VOA from proposed numerical matrices.

Only then consume independently proved categorical projective congruence,
linear lifting and Galois-twist theorems on exactly this modular structure.
Projective congruence alone gives scalar action, not a trivial linear
kernel. Compare the lifting's actual linear representation, level and
central scalar before claiming a congruence kernel or finite image.
For a finite T level and an invertible residue, retain the signed-permutation
row/column laws and the scaled square-Galois twist law, including its scalar
β, until the independent congruence/scalar-elimination argument proves the
stronger Galois word. State the conditional VOA transport of those categorical Galois laws
on the actual representation. The VOA model alone supplies neither
projective congruence, the linear lift nor the categorical Galois theorem.
These generic theorems remain with their canonical categorical/arithmetic
owners; this roadmap owns the actual VOA comparisons and consumers.
5.3e's congruence-dependent finite-equality branch may use the resulting
linear-kernel theorem after all its pole and coefficient hypotheses hold.
It is not needed for 5.3d's earlier holomorphy/covariance/growth dictionary.

Primary source: Dong–Lin–Ng, [*Congruence property in conformal field theory*](https://doi.org/10.2140/ant.2015.9.2121),
Algebra & Number Theory 9 (2015), Theorems 3.9–3.10, p. 2142,
under their stated (V1) simple self-dual CFT type and (V2) rational/C₂-cofinite
hypotheses. The journal's normalized-S comparison retains a ± sign and its
central-charge comparison is modulo 4; the early arXiv text's stronger
wording and different numbering do not upgrade these conclusions.
Preserve 10.0–10.3's original Huang scope and prove the comparison with
the canonical strongly rational/pseudounitary specialization under all
of its stated source-comparison hypotheses.
**Needs:** 5.3a/5.3d's actual trace pinning; 10.1a; 10.2b; 10.3a/10.3b;
canonical finite semisimple/strong ribbon APIs; independent categorical
projective congruence, exact linear lifting and Galois-twist suppliers only
for the indicated downstream branches.

### 10.4 Moderately rational conformal VOAs

On the canonical general integer-graded conformal VOA of 0.2a, define
moderately rational to mean simple, self-contragredient, rational and
C₂-cofinite. Rational means complete reducibility of admissible modules,
with their nonnegative level grading distinguished from actual conformal
weights. The carrier still has finite-dimensional integer weight spaces
and a uniform lower bound; neither nonnegative conformal grading nor
V₀=ℂ·1 is part of this predicate. Define regularity separately as complete
reducibility of every weak module into ordinary modules. Give transport
of these predicates under conformal-VOA isomorphisms, and prove the
strongly rational specialization implies moderately rational. Do not
identify rationality, regularity or modularity by definition. The term is
that of Creutzig–Gannon–Yang, arXiv:2611.41450v2, §1, where it is strong
rationality with CFT type weakened to an integer grading with
finite-dimensional pieces vanishing in sufficiently negative degree.

*Needs:* §§0.2, 0.2a, 1.1, 1.2, 1.2a, 1.3, 1.3a, 4.0;
Mathlib complex linear algebra.

## Worked examples and downstream consumers

- Adjoint/zero module morphisms, quotients and restricted duals; zero Zhu-module
  induction tests the bottom-space conventions.
- All-level Fock and affine grading, with conformal extensions under their own
  level/form assumptions.
- Vacuum intertwiners and tensor unitors; ordinary operators as log-degree-zero
  operators; local nilpotence versus a global Jordan exponent.
- Complex trace prefactors and coordinate normalizations, and whole traces versus
  samples from a single coset.
- For the trivial VOA ℂ1 with ω=0, A_n(V)=ℂ. A module concentrated at level zero
  has M(1)=0 and Ω_1=Ω_0=M: its n=1 Ω quotient is zero. This checks the
  level-generated restrictions in the higher correspondence and zero/sum cases.

## Scope and ownership

This roadmap owns conformal VOA representation theory, Zhu/induction theory,
intertwiners, VOA tensor/analytic/coherence constructions and their actual
categorical realizations. AffineLieAlgebras owns generic formal fields, its
reconstruction and Fock/affine constructions; this roadmap supplies their
conformal representation-theory consumers and proves cross-interface comparisons.
Generic algebraic/categorical infrastructure uses its canonical owners. Specific
VOA classification and large enumerative certificates are outside this scope;
general finiteness theorems needed above are included regardless of source filename.

## Exact supplier contracts

### From AffineLieAlgebras

[A6.1–A6.2](../AffineLieAlgebras/README.md) supply full native VA/weak-module
identities, reconstruction and vacuum/Fock fields; A8.1 supplies the canonical
mode-derivative quotient/bracket and relevant enveloping theory for
nonnegatively graded V. Layer 3.0 builds the general integer-graded extension
and its comparison with that specialization. A conformal
affine example does not supply general integer grading or ordinary/generalized
modules. Layers 0–1 build those missing interfaces. Layer 1.5 proves actual
all-state field-product preservation and the original-space action.

### From RepresentationTheory and the categorical library

[RepresentationTheory](../RepresentationTheory/README.md) organizes the Lie
representation-theory inputs. Its PBW contract consumes Tau Ceti's canonical
universal enveloping algebra, ordered PBW basis, symmetrization and filtration;
use those native producers directly. Use Mathlib linear maps, submodules, DirectSum/DFinsupp,
Module.Finite, Noetherian/Artinian/finite-length modules and canonical monoidal,
braided and rigid structures. [PivotalSpherical](../PivotalSpherical/README.md)
supplies generic pivotal/ribbon machinery, not VOA duality or analytic coherence.
Layer 10 supplies actual VOA evaluation/twist/balance and their component
comparisons. Use native `TauCeti.pivotalOfBalanced` and its component formula
from `TauCeti/CategoryTheory/Monoidal/Pivotal/OfBalanced.lean`, and
`TauCeti.sphericalCategory_pivotalOfBalanced` from
`TauCeti/CategoryTheory/Monoidal/Pivotal/Ribbon/Basic.lean`; generic
monoidality and sphericality retain these suppliers.

### From analytic and modular-form libraries

[ModularFormsPartII](../ModularFormsPartII/README.md) supplies the scalar modular
forms contract and points to Mathlib's `Derivative.normalizedDerivOfComplex` and
`Derivative.serreDerivative` APIs. Use those canonical differential operators directly. Mathlib complex analysis supplies
power-series/analytic functions and differentiation. Layers 5 and 8 build the
missing VOA coefficient ODE, convergence, regular-singular, block and
pseudo-trace connections explicitly. Neither a formal connection nor an MLDE
supplies the whole analytic tensor theorem.

### From IntegralLattices

[IntegralLattices](../IntegralLattices/README.md), native contracts 0A–0B,
1A and 2A, supplies the actual integral form, evenness/half-norm conventions,
`restrictFullIsometry`, rationalization/`ofIntegralForm` and positive-
definite bounded-norm finiteness. Use these carriers and isometries for
0.3c; positive definiteness, rather than mere nondegeneracy, justifies
finite charge shells. Lattice vertex fields remain this roadmap's targets.

### From Rank24LatticeConstructions

[Rank24LatticeConstructions](../Rank24LatticeConstructions/README.md)
Layer 6 owns the Golay Construction-B/odd-shift Leech lattice and its
evenness, unimodularity, positive definiteness, rank 24 and minimum 4.
At the native pin, `TauCeti.leechLattice` is an integral lattice in
`Fin 24 → ℚ`, with the halved dot product.
`TauCeti.isEven_leechLattice`, `TauCeti.isUnimodular_leechLattice`,
`TauCeti.isPosDef_leechLattice` and `TauCeti.finrank_leechLattice` are in
TauCeti/LinearAlgebra/IntegralLattice/Rank24/Leech/Basic.lean;
`TauCeti.minimum_leechLattice` and `TauCeti.vectorsOfNorm_two_leechLattice`
are in the adjacent Minimum.lean. Consume these results rather than rebuild
the lattice. For 0.3e prove the actual integral/rational/real/complex
form-preserving comparison with its selected Λ, including the half-norm
convention. This does not construct lattice or twisted vertex fields.

### From QSeriesPartitionsAndMockModularForms

[QSeriesPartitionsAndMockModularForms](../QSeriesPartitionsAndMockModularForms/README.md)
§§1.4, 1.6, 3.5 supplies formal Euler products, locally uniform finite-prefix
limits and the ordinary partition series for 0.3d. Its §§8.1, 8.4a supplies
the actual automorphic spaces, weight-only cusp slash and monodromy/Laurent
expansions used by 5.3d. Subgroup cusp slashes do not evaluate a representation
outside its domain. Use Mathlib `ModularForm.eta` and its nonvanishing and
expansion facts directly; the actual VOA graded-dimension and trace-series
comparisons remain here.

### From ThetaSeries

[ThetaSeries](../ThetaSeries/README.md) §§2.4, 2.7 supplies the rational/real
lattice dictionary and finite shell coefficients; §§3.1, 3.3 supplies actual
theta convergence and q-expansion identification. Use the half-norm/even-
lattice indexing to prove 0.3d's charge-series identity and the subsequent
actual character comparison. Generic shell and theta constructions retain
their supplier, including positive-definite and dual-coset hypotheses.

### From JetSchemesAndArcSpaces

[JetSchemesAndArcSpaces](../JetSchemesAndArcSpaces/README.md) §§0.2, 1.1–1.5, 2.4
supplies Hasse–Schmidt derivations, jet/arc algebras, their universal maps,
truncations, weight grading and canonical arc derivation. Use those actual
objects in 4.0d's Li associated-graded surjection and its differential-
algebra comparison. This requires no smoothness or classical-freeness
assumption; proving the map is an isomorphism remains a separate target.

### From FiniteTensorAndExactModuleCategories

[FiniteTensorAndExactModuleCategories](../FiniteTensorAndExactModuleCategories/README.md)
§0.1 supplies the finite algebra-model comparison through an actual
projective generator, its Hom functor, linear unit/counit and opposite-
algebra convention. Apply it only after the VOA category has the stated
finite-linear and enough-projective hypotheses, supplied by 4.1/7.2.
Neither C₂ terminology alone nor an arbitrary epimorphism gives a
projective cover. The generic finite-category model retains its owner.

### From VectorValuedModularFunctions

[VectorValuedModularFunctions](../VectorValuedModularFunctions/README.md)
§§1.1–1.4, 2.1 supplies integral-weight carriers, value-span central parity,
Hermitian transport and actual cusp coefficients. §§4.1–4.2 supplies
independent-kernel, all-cusp discriminant clearing and finite equality
through `compare_via_scalar_sturm`. For 5.3d–5.3e prove the actual trace
hypotheses, coefficient maps and module-label conversion. Use native
`ModularForm.sturm_bound_finiteIndex_SL2Z`, the strict-width theorem and
Laurent convolution through that supplier; do not reconstruct their proof.

### From ModularCovariantDifferentialEquations

[ModularCovariantDifferentialEquations](../ModularCovariantDifferentialEquations/README.md)
§§1.1–1.3 supplies the Serre operator's intertwiner/cusp/shifted-coefficient
maps; §3.6 supplies weak frames under compatible-central and unit-modulus
T hypotheses. Verify those hypotheses separately for the actual trace
representation. Complex trace exponents by themselves do not give unit-
modulus eigenvalues. These generic operators/frames retain their supplier.

### Native scalar eta and level-one inputs

Use Mathlib `ModularForm.eta` on the upper half-plane. For 0.3e use
`TauCeti.ModularForm.hasSum_qExpansion_qParam_mul_j` and
`TauCeti.ModularForm.qExpansion_qParam_mul_j_mul_qExpansion_discriminant`
from `TauCeti/Analysis/Complex/ModularForms/LevelOne/JInputs.lean`.
Those identify the actual complete q·j series and its discriminant product;
the VOA coefficients, shifted vacuum trace and same-function maps remain
this roadmap's obligations.

### Within this roadmap

- Formal weak-category and subquotient APIs in 1.1–1.2 precede finite C₂ theory.
  Restricted duality in 1.3 precedes tensor rigidity.
- Zhu products/relations give bottom actions. Bottom recovery and uniqueness
  precede unrestricted realization; zero input is preserved throughout.
- 4.1 proves finite-length/finite-generation and the zero-weight spanning
  suppliers. 1.6 plus these results gives pre-product fusion finiteness in 4.3;
  the tensor product is not one of its hypotheses.
- Vacuum-intertwiner/Hom equivalence and the actual compatible inclusion of 1.7 give
  the Hom bounds used in 7.2. Dual finite generation uses the proved dual closure.
- Ordinary genus-one traces are independent of logarithmic coherence. 5.4
  supplies the rational-weight bridge of 5.5 used in 9.3.
- 4.0a's Poisson trace quotient feeds 5.1a directly. The geometric leaf theorem
  of 4.0b supplies its finite-dimensionality for quasi-lisse VOAs. The separate
  filtered-Zhu quantization theorem feeds 4.2c; it is not needed to choose the
  common MLDE for already supplied analytic blocks. Actual ordinary trace
  inclusion in 5.1b still requires its convergence and module comparisons.
- 4.0c uses formal VA/weak-module identities and quotient APIs before Zhu
  induction or genus-one theory. 4.0d consumes canonical Hasse–Schmidt/arc
  suppliers and Li degree-zero generation. Classical freeness is downstream
  of its proved surjection and is not a prerequisite for the Li Poisson
  structure, C₂ quotient comparison, or common-MLDE branch.
- 1.3a's restricted-dual pairing and full action precede 5.1c's coefficient
  trace comparison. Analytic equality additionally needs complete convergence;
  neither step requires tensor rigidity, a quasi-lisse theorem or an assumed
  equality of modules having the same character.
- Genus-one intertwiner blocks and the Verlinde/nonzero-fusing suppliers of
  10.0 precede duality in 10.1. Categorical S identification follows duality.

### Secondary provenance

The original [Fedor-Popov/Lean_VOA](https://github.com/Fedor-Popov/Lean_VOA/tree/faedf8eb9e3fe275d3ac09e645aac694e496e965)
and its [jcguu95/Lean_VOA fork](https://github.com/jcguu95/Lean_VOA/tree/72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1)
are proof material for the canonical mathematical targets. Original-source
pointers below refer to faedf8eb9e3fe275d3ac09e645aac694e496e965; maintained
VOA/Maintained pointers refer to the fork at
72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1. Preserve Popov/Rastelli's authorship
and Apache-2.0 terms when adapting code, and follow source coordination.
These repositories are not extra required libraries. Prove all carrier,
reindexing and specialization maps on the canonical destination objects.

- Core VOA and Weak/Admissible/Ordinary/Log modules inform Layers 0–1.
  The source CFT carrier and global module lower bound do not replace general
  grading or per-coset conventions.
- ZhuAlgebra, ZhuRing/Residue/Instance, ZhuModule, DLM/PBW and finite-Zhu
  producers inform Layers 2–4. Derivative-span and circle-span equality is a
  target; an assumed ring-data record is not the quotient proof.
- C2Cofinite/PoissonDescent and HeisenbergC2 inform 4.0; BottomRecovery,
  strict-spanning and finite-window producers inform 3–4. Positive-generator
  CFT arguments supply their specialization, not the general zero-weight case.
- LogTensorIntertwining/Structure/Graded, finite fusion and compatible/P(z)
  constructions inform Layers 4 and 7–9. Inspect the theorem bodies and their
  transitive hypotheses; a named target Prop alone is not a proof supplier.
- Ordinary fusion, sewing/hexagon, rigidity and modularity producers inform
  Layers 5–10. Source StronglyRational uses its stated weak-complement notion;
  prove the comparison with this roadmap's reducibility hypothesis. Source
  Nice/PseudoUnitary rigidity has additional positive-weight premises;
  Layer 10 proves the stated Huang theorem without silently adding them.

### Maintained-source interfaces on the canonical roadmap

The maintained [jcguu95/Lean_VOA source](https://github.com/jcguu95/Lean_VOA/tree/72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1/VOA/Maintained)
at `72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1` provides the following
proof material for this roadmap. Preserve Popov/Rastelli's original provenance
and Apache 2.0 terms. Source definitions and proved theorem hypotheses must be
compared to the canonical targets; the source directory layout does not add
mathematical dependencies between layers or a third required library.

| Maintained area | Canonical targets and required comparison |
| --- | --- |
| Foundations | 0.1–0.2a: actual all-state field, conformal, grading and translation dictionary; retain the graded/CFT distinction |
| Modules | 1.1–1.2a and 3–4: all-mode maps, actual weight spaces, stable submodules and exact generation predicates |
| Zhu | 2–3: the actual O(V)/O_n(V) quotients, product and bottom action; compare source ring-data records with quotient constructions |
| Contragredient | 1.3: restricted direct-sum dual and opposite-coordinate pairing; preserve finite pieces and prove naturality |
| Intertwining | 1.6–1.7 and 6–7: all-state Jacobi/derivative, actual log coefficients and completed evaluations |
| Logarithmic | 1.1–1.4 and 7–9: maximal generalized weights, closure, log powers and explicitly matched lower bounds |
| TensorCategories | 6–10: actual representing products, analytic transport, associativity and hexagons, then duality and ribbon structure |
| Characters | 5 and 10: exact trace coefficients and q^(h−c/24), complete convergence, modular laws and categorical S/T comparisons |
| Examples | 0.3 and the worked examples: specialize the canonical structures with each level, form and grading hypothesis; examples do not supply the generic construction |

For 0.2a, the maintained Foundations names GradedVertexOperatorAlgebra,
VertexOperatorAlgebra, NearVOA, VertexAlgebra and PreVertexAlgebra indicate
proof material for the respective finite-piece/lower-bound/CFT/covariance
comparisons; the targets are the canonical structures described in 0.1–0.2a.
The maintained Foundations/Foundations FormalCalculus, Locality,
IteratedLaurent and Substitution files provide proof material for the ordinary
and divided-power delta, raw residue, uniform truncation and substitution
comparisons. In particular, Locality's cCoeff is raw recovery; its ordinary
expansion multiplies that family by an inverse factorial. Their complex-module
source declarations are not prescriptions for weaker native additive APIs.
For 10.2b, ZhuRepRibbonPivotal and NgSchauenburgDualCoherence provide source
proof material for pairing/coherence comparisons; the native generic producers
retain pivotal tensor/unit and sphericality ownership.

For 0.3a, the maintained affine Assembly/Sugawara branch has k+h≠0;
its proof material does not supply the all-level canonical reconstruction.
For 0.3b, HeisenbergN describes the scalar-Gram model B=kδ; the general
Fock theorem retains arbitrary symmetric forms. For 0.3c, LatticeFinite
and the general/A₁ constructors provide proof material for the bounded
charge and field-locality comparisons, with their respective hypotheses.

#### Module comparison proof material

The maintained fork jcguu95/Lean_VOA at immutable 72b113f is proof material related to the original Fedor-Popov repository, not an imported dependency or alternate target carrier. Keep exact names in the maintained-source subsection or source appendix only:

- For 1.2a: at immutable 72b113f, `VOA/Maintained/Modules/Modules/WeakModule.lean` supplies the presentation instance `VOA.WeakModule W M`, and `VOA/Maintained/Foundations/Foundations/FormalSeries.lean` supplies `VOA.FormalDist`. Its field is `V →ₗ[ℂ] VOA.FormalDist (Module.End ℂ M)`; the source uses `cbz` and `gBinom` for the binomial extended by zero to negative lower indices. Its `VOA.VertexOperatorAlgebra` is CFT-type. Compare its formal forgetful image with A, identify its complete record with P_A(M), and specialise Φ_A to this instance. `VOA.WeakModule.Submodule' B` is its stable-subspace record. These external names describe source proof material only; they are not TauCeti target types or required imports. Retain the full general canonical targets and prove both record inverses and every-mode morphism/restriction comparison.

- For 1.2a–c: external weak/OrdVModule morphisms, actual subtype/quotient and restriction implementations provide candidate proofs under their own grading/truncation bounds. A global real bound and a chosen generalized grading cannot replace per-coset/maximal-weight hypotheses. ZhuVermaAnArchVModQuot/Graded are formal quotient constructions; their path does not make Zhu correspondence a premise.
- For 3.0a: voaPBWBottomInjective/voaPBWBottomProjection, BottomProjection, IndBar and Dong–Jiang comparison files suggest implementations. Their PBW parameter, all-vector versus bottom-generated defect ideals and bottom survival must be matched to the canonical statements. ProjCoverWeakRep weakRep_actMode/weakRep_gen/weakRep_moduleIterate use every weak target. ProjCoverFreeParabolic defines the actual free parabolic quotient; exists_freeParabolic_lift and indBarHom give a forward map. ZhuVermaAnArchDLM3Admissible indBarLift_unique supplies uniqueness for a fixed parabolic map with every-bottom formula and full VHat intertwining. The displayed exists_universal_omegaN_vector does not itself assert v∈Ω_n(G) or unique evaluation map. These source facts are not projective-cover hypotheses.
- For 3.2a/3.3a: AModBottomEmbedding.universalMap/universalLinEquiv, forwardMapIrr/zhuBijective, djIrrRealization and pFiniteWeights are candidate recovery/ordinary packaging proofs. Their codomain and carried bottom/PBW/weight premises need the canonical theorem; they do not supply all simple-input finite pieces or zero-inclusive nonzero bundles by their names.
- For 4.3a: logFusionFiniteFact_of_c2Cofinite, LogTensorFinLength, evalMap and eq_zero_of_base are candidate proofs of the CFT/generalized finite-data specialization. Keep actual all-complex-mode/log-degree and stable-image hypotheses; earlier named-target comments do not decide later body content. Prove the canonical finite-data and source/canonical carrier comparisons before using these suppliers.

These notes preserve source pointers and hypotheses without making external records part of the mathematical specification. The canonical source/carrier comparisons and their full transitive hypotheses remain required.


#### Analytic and fusion implementation pointers

For 5.1a, choose s and all p_i after a and before F. Compare the actual functions,
relation quotient and weighted differential operators with maintained
Characters/Modularity/AKMLDE.lean (`MonicMLDEOn`) and
AKMLDEUnconditional.lean
(`IsSqPrimary.exists_monicMLDEOn_all_analyticBlocks_of_etingofFinite_uncond`).
The latter supplies its structural grading, vacuum-weight and Serre-closure
inputs for the source CFT VOA; prove their canonical transport rather than
adding them as unexplained target assumptions. The fixed-primary and
finite-dimensional HP₀ hypotheses remain. The source conclusion is not an
arbitrary-state primary conversion theorem.

For 5.1g, if a full representation is supplied with this diagonal T value, compare its
actual group homomorphism and chosen basis with the VVMF carrier. A source
homomorphism to square matrices has unit images because the domain is a
group; supply the exact lift to GL and coefficient/basis transport. The source
ModularData structure carries its S matrix and full representation; its T
proof does not construct them or prove the actual S transformation. Full
trace-span stability, independence and S covariance remain with 5.3, and
are not inferred from S/T algebraic relations or the translation subgroup.

For 5.1h, compare the complete HasSum evaluation with the same function F(v,τ) of 5.1g,
and with the source qEvalAt/qEvalC under ℍ→ℂ. Use α for each module separately.
The source anEval is a zero extension outside Im(z)>0; prove its equality
on this open set and its local eventual equality before transporting any
derivative. No equality or holomorphy across the real boundary is needed.

For 5.3a, compare the actual realized ordinary module and its class/weight maps with 3.3a and 4.1. The source
C₂ ordinary realization uses genuine strict-decrease spanning; the non-strict
ordered growth package of 5.1e does not supply it. Match the canonical
relative-PBW bottom map and projection on the regular Zhu module with the
source induction quotient, rather than carrying an unexplained projection.

For 5.3b, compare the source SqModeWeight.lean all-state square-mode weight
identity with the canonical state/action maps. Retain arbitrary states; a
conditional graded-block interface alone does not provide that comparison.

For 5.5a uniform nilpotence, for the same M and actual grading, compare canonical `L(0)−L(0)_s` with
maintained `LogVModule.L0nil`. At 72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1,
`VOA.LogTensor.Contra.L0nil_isNilpotent_of_finGen` in LogTensorUniformNil
already proves a single
power vanishes on the whole module. Its proof takes finitely many generators,
bounds their local nilpotence exponents by a maximum, and proves the kernel
of that power is stable under every actual mode. Finite generation then
makes this kernel the whole module. Consume this producer after the matched
finite-generation comparison; it does not require C₂ or real weights.
Prove the all-state finite exponential/log-degree transport with this same
nilpotent operator and choose a positive exponent also for the zero module.

`VOA.LogTensor.LogFin.finGen_of_isNoetherian` in LogTensorFinLength supplies
finite generation over
the actual mode algebra; finite length supplies Noetherianity.
`logOfFiniteLength` uses C₂ to construct the generalized grading. Compare
its underlying weak module and modes with the original M before applying
the uniform-bound theorem; a newly constructed LogVModule with an unmatched
weak action is not a supplier for M. Layer 4 must still prove the finite
length of every canonical category object rather than add it as a premise.
This source route is an existing algebraic producer, not a new assertion of
independent native closure validation.

For 5.5a ordinary arithmetic, the selected `AndersonMooreInput` in AndersonMoore.lean has Nat coefficients,
nonzero leading coefficients, actual convergent HasSum expansions and
ordinary S-closed functions; AndersonMooreMain supplies its theorem.
Match its strongly rational/PBW branch on the actual ordinary family.
It does not discharge Miyamoto Corollary 5.10's adapted ℂ[τ]-coefficient
argument for the nonsemisimple branch. Preserve that obligation in 5.4.

For 6.2a existence, retain the Layer 4 hypotheses. Compare the source
`StronglyRational` predicate with those canonical conditions and prove
the PBW-dependent finiteness implication when that branch is used.

For 5.1g, Source proof material: ZhuTheorem.lean's formal T results and
ModularData fields, and ConvergenceBridge.lean's `qEvalAt_translate` and
`zhu_modularity_T_pow_analytic`. No common evaluator start is imposed on
all modules, and no independent full modularity proof is claimed.


For 5.1h, Source proof material: QEvalHolomorphic.lean's hasDerivAt_qEvalC,
differentiableOn_qEvalC and qEvalC_coe; QEvalConv.lean's
qConv_apply_of_support/qEvalC_qConv; AnalyticBlock.lean's
anEval_eventuallyEq/anEval_deriv and isAnalyticBlock_of_isFormalBlock;
RhoS.lean's traceBlock_coe and BlockSpanning.lean's traceFun. Carrier and
normalization comparisons, full source closure and destination acceptance
proofs remain explicit obligations.


For 5.3a, Source proof material: `VOA.zhuModularity_canonical_of_C2Cofinite_semisimple`
in ZhuModularityCanonical.lean pins both the canonical family and its weights.
McRaeO1FinitePhi.lean supplies finite Φ without a semisimple-Zhu premise;
GNProp8Closure.lean supplies strict spanning and the explicit-projection
pinned theorem; GNProp8PBW.lean supplies the regular-bottom projection via
the relative-induction field of `VOA.pbw`. SqSlashBridge.lean supplies actual
S-slash membership, not the whole trace-spanning proof by itself. The
unpinned existential in ZhuModularityC2.lean is not a substitute for this
conclusion. Primary context: Miyamoto, math/0209101v2, §1, pp. 1–2.
Compare the full hypotheses of these source proof terms with the canonical
carrier/trace/representation transport before using them.


For 5.3b, Source proof material: SqModeLinear.lean's sqMode_of_mem_grading;
SqModeWeight.lean's Lsq_zero_sqMode_comm/sqMode_mem_sqWeightSpace;
SqWeightNat.lean's sqWeightSpace_nat_spans_top; SqGradedBlock.lean's
sqWeightSpaceNat_isInternal/sqBlockSlash_of_mem and presentation maps;
SqGradedBlockSlash.lean's IsSqGradedBlock.sqBlockSlash;
SqSlashBridge.lean's sqRestrict_sqBlockSlash_eq_blockSlash and
sqRestrict_blockSlash_mem_analyticBlocks. Full carrier comparisons and all imported source hypotheses remain separate
requirements.


For 5.3c, Source proof material: FibreIndependence.lean's
fibreIndependent_of_bottomSeparation, CharIndependenceAMod.lean's
exists_vector_trace_separating, ZhuBlockCount.lean's
finiteDimensional_and_finrank_analyticBlocks_le_card_Φ, SqAmbientRank.lean's
rank_map_sqRestrict_analyticBlocks_le, SlashAmbientObstruction.lean's
slashSpannedAtS_of_sqRank_le, TraceSpanningS.lean's traceSpanning_of_S and
BlockSpanning.lean's rho_unique/rhoOf_mul/modularRepOf. ZhuModularityFibre
and the canonical pinned leaf compose these interfaces; their complete imported-source hypotheses and canonical comparisons remain
separate requirements.


#### Modular realization implementation pointers

For 10.3a, compare the maintained structural realization and numerical residual
with the full theorem of 10.3. RepPackagingFrame constructs a small braided
model equivalent to actual ordinary modules, preserving tensor maps,
unit, braiding and the conformal twist.

For 10.3a residual, The source RepPackagingAssembly's SMatchInput permits for each entry
`S_ab=S_00·S̃_ab` or `S_ab=S_00·conj(S̃_ab)`; its quantifiers do not select
one common orientation for the entire matrix. This weaker consumer field
must be supplied by the coherent full comparison, not used to infer that
comparison or nondegeneracy. Its QDimMatchInput and QDimTensorInput concern
one fixed pivotal structure and its actual labelled objects; prove both
from the canonical trace calculation, not from unrelated numerical data.
HuangRigidAssembly reduces the residual to HuangModularityInput for the
unique twist-pivotal candidate, uniformly over choices of right duals.
That equivalence and huangRepInput_of_modularity consume the numerical
modularity theorem; they do not prove it. Qualify any later producer before
using it, without inferring source-wide absence from these assembly files.
Do not assume a positive modular-data record to prove existence of that
same record, or silently import Nice/PseudoUnitary into the general Huang
endpoint. Preserve 10.3's precise analytic/categorical normalization and
its original hypotheses throughout.

For 10.3b pinning, The source HuangModularityZhu transports a Zhu family with the same modules
and conformal weights and identifies its repS with D.S. Compare that
all-insertion pinning with 5.3a; equality of ordinary characters alone does
not identify a matrix when those characters have linear relations.

For 10.3b dimension, the actual twist-pivotal dimension above equals d_b, uniformly for
any choice of right duals. HuangModularityG1 proves the explicit vacuum
row and conjugation formula; HuangModularityQDim combines them with the
same-pairing trace and proves qdim_eq_d and huangQDimInput_holds.
HuangModularityDim supplies the arbitrary-pairing and unit-scalar transport.
Qualify every finite-insertion, analytic, family and source PBW input
before identifying these source formulas with 10.0–10.2a's canonical ones.

For 10.3b symmetry, HuangModularitySymm supplies tensorRightHomLinearEquiv, fus_dual,
symm_of_eigen_dual and S_symm. These use the already established rigidity
and analytic fusion eigenvectors, not the numerical modularity conclusion.

For 10.3b, compare HuangModularityTrace's trace/decomposition and categorical
balancing identities with the complete same-pivotal-trace identities stated in
10.3b, retaining its labelled family, normalization and duality conventions.

For 10.3b assembly, HuangModularityAssembly supplies fusionN_eq, the dimension-to-tensor
comparison and the common conjugate-branch proof; the later QDim/Symm
producers discharge its dimension/symmetry residuals in the source
Nice/IsModularData branch. The huangModularityInput_holds and huangRepInput_holds source assembly
theorems require the full source hypothesis,
label, trace and stronger canonical pivotal/ribbon comparisons. Retain
10.0–10.3's original Huang hypotheses outside Nice and the full logarithmic
endpoint. Keep the exact supplied-data and hypothesis contract throughout;
supply the complete imported-source hypotheses and canonical comparisons.

For 10.3c model, the source ZhuRepModel supplies modelSphericalFusion and both scalar/trace
comparisons in its stated Nice/actual-module-data branch.

For 10.3c, compare each Zhu datum on those same actual modules and conformal
weights with the all-insertion trace identity and representation pinning of
5.3a and 5.3d.

For 10.3c representation, ZhuRepSConj and ZhuRepModel have actual proof bodies for the charge-star,
dual-label and full categorical comparison; ZhuRepInput's zhu_rep_model
and zhuModularRepresentationInput_holds supply the representation witness.
Compare their canonical small model and every all-insertion premise; the
source assumes actual exhaustive module data, not arbitrary numerical
modular data. It does not construct a VOA from proposed matrices.

For 10.3c Galois, ZhuRepGalois proves this conditional VOA transport;
its NSGaloisTwistAll is a named unproved categorical contract. Do not infer
it, projective congruence or lifting from the proved VOA model alone.

#### Intertwiner and Zhu implementation pointers

For 1.4, distinguish state-VOA generation from module finite generation. At
maintained 72b113f, `VOA/Maintained/Modules/Modules/FiniteGenerationProof.lean` proves
`iterProdSpan_eq_top` for a homogeneous state set S satisfying
`span_ℂ(S) ⊔ O₂(W) = ⊤`; its finite-set specialization has the same spanning
premise. This is not the module finite-generation-to-weight-cosets theorem.
`VOA/Maintained/TensorCategories/Modules/LogTensorFinSpan.lean`, `exists_weight_cosets`,
requires both C₂-cofiniteness and finite generation of the original logarithmic
weak module. `VOA/Maintained/TensorCategories/Huang/LogHuangCosetBases.lean` retains those
premises when choosing lowest coset bases. These are source proof materials,
not canonical target types; do not add C₂-cofiniteness to 1.4 or treat the
C₂-dependent normal-word supplier as the unrestricted theorem.

The maintained `VOA/Maintained/Foundations/Dependencies/Classification/COne/PlusSplitCosets.lean`
provides the C₂-free intermediate suppliers: `spectralSubmodule` makes every
integer-translation-stable set of maximal generalized weights into a mode-algebra
submodule, and `cyclic_le_cosetBlock` places a generalized-weight generator's
cyclic submodule in its integer coset. These statements retain the source
CFT-type weak module and common state/module universe; they do not require a
global lower bound or C₂-cofiniteness. Compare their literal generalized-weight
blocks with the canonical ones and retain independent carrier universes in the
full adapter. They are source proof material, not destination target types.

`VOA/Maintained/TensorCategories/Modules/LogTensorAnnihilator.lean` defines `ModeStable` and
`Generates`: every mode-stable subspace containing the generators must be the
whole module. `VOA/Maintained/TensorCategories/Modules/LogTensorTargets.lean` defines `FinGen` by a finite such family;
this definition is not a finite-fusion theorem. The finite homogeneous-generator
supplier at the beginning of
`VOA/Maintained/TensorCategories/Modules/LogTensorFinSpan.lean` likewise has no C₂ premise.
These interfaces give the direct finite-union route in 1.4. Do not substitute
`VOA.Classification.COne.ABDWeakAdmissible.iSup_homogeneousDegreeSpan_eq_top`,
in `VOA/Maintained/Modules/Classification/COne/ABDWeakAdmissibleEigenCyclic.lean`:
that different degree-exhaustion supplier explicitly assumes C₂ and uses Buhl spanning.

The C₂-free comparison in 1.4 must instead establish finite homogeneous module
generators, integer weight shifts in their cyclic submodules, and finite-coset
coverage. Once finite-coset support is proved, a global real-part lower bound is
equivalent to lower truncation in every integer-translate coset. Together with
finite cosets and finite-dimensional weight pieces, these bounds give finite
weight windows below every specified real threshold. Per-coset truncation
alone does not provide a global bound when infinitely many cosets are allowed.
The maintained logarithmic record already assumes a global bound; it does not
by itself implement the more general per-coset category.

For 1.6a, the maintained 72b113f source Intertwining/Huang/Intertwining.lean gives complex modes, per-coset truncation and the full coefficient Jacobi family; FusionUnit.lean supplies pre/postcomposition and the vacuum-mode map. Its injectivity theorem is not by itself the complete canonical vacuum equivalence; prove the inverse using the actual module field. Source declaration names and body information are proof material, not external types required by the target.

For 1.7b, LogTensorPzCompatibleLift.lean uses the genuine contragredient and actual generalized-weight blocks. Its baseModes_isJacobi, baseModes_derivative_modeDefect and compatibleLogModes_isLogIntertwining assemble the full lift; LogTensorPzForwardCompatible.lean supplies forward truncation and full compatibility. Retain each source grading/lower-bound premise when adapting it. No assumed lift record replaces those proofs, and source bodies do not establish canonical per-coset or all-branch inverse laws automatically.

For 2.1a–2.3a, ZhuAlgebra/ZhuModule/ZhuRingResidue/ZhuRightIdeal/ZhuAssociator/ZhuRingInstance and ZeroModeMult are proof material at the maintained pin. The homogeneous derivative/circle identity zhuMul_L_base explicitly uses a natural weight. zhuRingData_holds assembles actual right-ideal and associator cores before instRingA/instAlgebraA; O_le_ker_rhoLW and rhoLW_zhuMul require the specified lowest-weight support condition, and moduleMh carries that condition explicitly. These source premises are not added to the more general canonical Zhu theorems, and source names actA/moduleMh/OrdVModule need not occur in those theorem statements.



For 1.6b and 1.7a–b, the maintained TensorCategories/Modules sources are
LogTensorIntertwining/Structure/Graded, LogTensorPzEvaluation/Reconstruction,
LogTensorPzBaseModes/LogLift/CompatibleLift, Action/ForwardCompatible/DoubleDual,
and PointEvaluation/PointTransport/PointScaling/PointPrecompose/PointPostcompose.
They supply full logarithmic carriers, concrete compatible-map reconstruction
and branch-dependent completed evaluation on their matched CFT/generalized
modules. Their finite-weight and global lower-bound hypotheses remain explicit.
The canonical two-sided correspondence, local grading and actual tensor
universal property are separate targets. The primary correspondence is HLZ
[II: 1012.4196v2](https://arxiv.org/abs/1012.4196v2), Definition 3.10, and
[III: 1012.4197v2](https://arxiv.org/abs/1012.4197v2), Definition 4.2,
equations (4.15)/(4.18), Proposition 4.8 and Remark 4.11.

For 3.0a–3.3a, qualify Zhu/Modules/ZhuVermaAnArchDLM3Induced,
ZhuVermaAnArchUnivMap/LUUniversal/DLM3PBWAxiom, ZhuBottomSimple,
ZhuVermaAnArchZhu534/LUBijection/LUFiniteWeights and the maintained
Foundations/Foundations/PBWTheorem/Induced source. Separate Lie induction,
Jacobi-defect quotient, bottom survival, the all-weak-target universal map
and abstract-simple realization. `ZhuInduced`/`ZhuInducedPointwise` supply
conditional realization records, not the zero-inclusive induction functor.
Source: Dong–Jiang, *Bimodules associated to vertex operator algebras*,
[math/0601626v2](https://arxiv.org/abs/math/0601626v2), Lemma 4.1,
Corollary 4.2, Theorem 4.13 and Corollary 4.14. The higher-level correspondence
retains 3.4's restrictions; source ordinary finiteness is a separate supplier.

For Characters, a matched ordinary module with support in h+ℕ has coefficients
`dim_ℂ N_(h+n)` and the exponential prefactor
`exp(2πi(h−c/24)τ)`. Prove equality of the actual weight dimensions and
complete HasSum evaluations using the exact module comparison. The source
`qEvalAt` is a total tsum definition; its summability and actual-function
identification are separate. Its C₂-to-growth module result retains a
conformal weight and a finite homogeneous lowest-weight generating family;
the adjoint result has a nonzero-vacuum premise. These are source inputs for
5.1, not an unconditional theorem for every ordinary module. Integer changes
of the evaluation start retain all removed finite coefficients; matching a
T eigenvalue modulo integers alone does not preserve the actual character.

For TensorCategories, compare actual representing objects and universal
intertwining maps before transporting associators, braidings, evaluation and
coevaluation. Coherence and rigidity must be transported as proved structures,
not just dimensions or matrices. Retain Layer10's original Huang hypotheses;
a source Nice/PseudoUnitary or positive-weight theorem does not strengthen
them by omission. The categorical twist is exp(2πih_i), while character
T includes −c/24; categorical S normalization and the fixed simple-label
transport are explicit comparison theorems, not equality by naming.

Selected source locators are Foundations/Core/VertexOperatorAlgebra.lean
(`GradedVertexOperatorAlgebra`, `VertexOperatorAlgebra`, `NearVOA`),
Foundations/Core/VertexAlgebra.lean (`PreVertexAlgebra`),
Foundations/Core/GenuineVertexAlgebra.lean (`VertexAlgebra` and the VOA
forgetful map), Characters/Modularity/GrowthBound.lean,
BuhlSpanningC2.lean and ConvergenceBridge.lean. Other area entries indicate
proof-material scope; individual theorem bodies and transitive hypotheses
still require their exact source hypotheses and canonical comparison before use. This supplement
adds the comparisons above while preserving all existing general and
logarithmic endpoints.

For 4.0a and 5.1a, also use Modules/Modules/PoissonTrace.lean,
Characters/Modularity/AKMLDE.lean, EisensteinSerreClosure.lean and
AKMLDEUnconditional.lean at the same maintained pin. Compare quotient maps,
coefficient weights and complete analytic evaluations. The source finite
Poisson-trace hypothesis is weaker than C₂-cofiniteness, but does not itself
formalize finite symplectic leaves. Foundations/Filtered/LiGradedAlgebra.lean
provides a bidegraded commutative algebra with translation derivation;
identify its fixed-weight direct sum with a canonical Li filtration before
using it as associated-graded data. A full vertex-Poisson or associated-variety
comparison requires its additional mode and filtration proofs, not just this
algebra structure.

For 4.0c–4.0d, LiPoissonVertexAlgebra.lean supplies the genuine graded
Poisson-vertex laws without classical freeness. LiC2Bridge.lean supplies
E₁=C₂ and degree-zero mode formulas, with their weight-edge hypotheses.
InfiniteLiPoisson.lean supplies an actual Poisson-vertex morphism from a
normalized source structure. Compare all quotient and jet maps, retaining
the divided-translation convention. The generic generation theorem is Li
Corollary 4.3; source support for a presentation-level map alone does not
replace it or an injectivity theorem.

For 1.3a and 5.1c, read Contragredient/Modules/Contragredient.lean,
ContragredientAction.lean, ContragredientTransport.lean,
ContragredientClose.lean, ContragredientCharacterClose.lean and
SelfDualContragredient.lean at the same maintained pin. The closed ordinary
module and `ModuleForm.contraEquiv` are actual action suppliers. Formal
graded-dimension equality and the linear `SelfContragredient` predicate
are weaker statements. Retain the quasi-primary hypothesis of the simple
one-point sign identity and build the full finite opposite-state tower for
arbitrary insertions. Generalized dual closure follows its own HLZ comparison.

For 1.6a and 6.2a, read Intertwining/Huang/Intertwining.lean,
FusionUnit.lean and FusionProductBasic, Semisimple, Universal,
Decomposition, Finiteness, Main and Unique at the same maintained pin.
`postcompose`, `existsUnique_factor`, `productOfFiniteTargets` and
`productIso_intertwiner` concern the full FHL modes and actual module maps.
`FiniteTargets` is the finite split identity for every ordinary target,
not merely an enumerated simple family. `nonempty_product` additionally
retains source strong rationality and finite irreducible classes; its
PBW-relative sibling is a separate specialization. These source bodies
provide comparison material, while their transitive finite-theory inputs
and the canonical transport proofs still require verification.

For 2.1a–2.3a, read Zhu/Modules/ZhuAlgebra.lean, ZhuModule.lean,
ZhuRing.lean, ZhuRingResidue.lean, ZhuRightIdeal.lean,
ZhuAssociator.lean and ZhuRingInstance.lean, together with
Modules/Modules/ZeroModeMult.lean, at the same maintained pin.
`zhuMul_L_base` supplies the homogeneous derivative/circle identity;
`zhuRingData_holds` assembles actual ideal/associator proofs;
`O_le_ker_rhoLW`, `rhoLW_zhuMul`, `actA` and `moduleMh` supply the
specified bottom action. Their CFT positivity and h+ℕ conditions remain
explicit. Prove that these maps and identities give the canonical Zhu quotient
and bottom action under the stated conditions.

For 1.2b–1.2c and 5.1d, read Modules/Modules/WeakModule.lean,
OrdSubmodule.lean, OrdinaryExact.lean, ModuleRestrict.lean and
ModuleRestrictOrd.lean at the same maintained pin. The formal quotient
providers are Zhu/Modules/ZhuVermaAnArchVModQuot.lean and
ZhuVermaAnArchVModQuotGraded.lean; the eigenvalue-isolation proof is in
ZhuVermaAnArchL0Semisimple.lean. Compare `quotient_action_mk`,
`quotient_weight`, `component_mem_of_invariant`, `weightProj_naturality`
and the actual short-exact weight identities. Reuse 1.3a's contragredient
providers for 1.3b. Source CFT/global-bound conditions and canonical
ordinary/generalized distinctions remain explicit. The finite-support assembly supplies comparison material; prove the
canonical module transport and actual analytic trace identities.

For 6.3a and 8.2a, the maintained TensorCatOrdinary/Bifunctor/Unit provide
actual ordinary categorical maps, separately linear tensor maps, choice
naturality and the vacuum left unit. TensorCatEvaluation/Natural/Reassociation
provide complete scalar-test comparison and Yoneda transport with explicit
analytic inputs. TensorCatReducible/Faithful additionally prove the
PBW-relative all-ordinary convergence/range/faithfulness branch; qualify the
actual finite external presentations and coefficient-uniqueness suppliers.
TensorCatCoherence's mode-spanning reductions consume a specified associator
and its five-point coefficient identities; they are separate from obtaining
an individual reassociation. This is proof material for the original
ordinary/logarithmic categorical targets, not a new owner or library.

For 9.2a, TensorCatSkewUnit and TensorCatVacuum supply the actual right unit,
its inverse vacuum coefficient, creation-slice spanning and the reduced
triangle equivalence. TensorCatFivePoint and TensorCatSewing provide the
five bracketings, both Fubini orders and the edge-to-pentagon calculation;
norm-fiber bounds, faithfulness and normalized fiber edges are their
explicit additional inputs. Canonical comparisons and the same associator
must be retained throughout. Monoidal packaging is downstream of those
identities, while both hexagons remain the independent braided target.

For 8.3a, read TensorCategories/Modules/LogTensorPzPointTransport and
LogTensorPzPointScaling, and TensorCategories/Huang/LogAssocCompletedScaling
at the maintained pin. Their completionL0exp, evaluatePoint_shift_transport
and completed product/iterate scaling identities retain every finite Jordan
contribution. They do not construct path-indexed P(z)-tensor morphisms or
prove summability of the scalar tsums. The canonical universal-property,
path-lift and analytic comparisons remain separate obligations.

For 10.0c, read Foundations/Dependencies/Huang/GenusOneIntCoordTransport
and GenusOneG1bTransport, and Characters/Huang/VerlindeTransportGenusZero
and VerlindeTransportHeadline, together with VerlindeTransportSplit, at the
maintained pin. The first separates
conjugated-mode laws from the independent substituted-field equality;
the second explicitly assumes the common Euler system, summability,
weighted-sup and associativity inputs. The latter files supply actual
genus-zero comparison material and conditional genus-one implications.
Their source statements do not discharge the canonical analytic producer
or the full carrier/field/hypothesis comparisons required here. Also
compare the later GenusOneG1fSubstitution, GenusOneG1fSkew,
GenusOneG1fSeparation, GenusOneG1eSharp, GenusOneG1dAssembly and
TensorCategories/Huang/HuangRigidG1 producers, and compare their theorem bodies and complete hypotheses rather
than relying on residual-input definitions alone.

For 9.3a, read TensorCategories/Huang/LogAssocFivePointProductConvergence,
LogAssocFivePointPairConvergence and LogAssocFivePointMidConvergence at
72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1. Their summable_*_double,
*_double_tsum_comm and summable_fullLog_*_double bodies supply the actual
fixed-base joint norm estimates, double Fubini and uniform finite-log-box
convergence under all seven finite-generation hypotheses and the source
VOA/CFT carrier of 0.2a. Pair and Mid
retain their stronger chart condition. The selected statements take an
arbitrary output linear test and arbitrary logarithm parameters; compare
them with the canonical restricted-dual tests and physical branches.
They do not themselves identify all cosets or the five canonical analytic
continuations. This roadmap owns those transports; no new VOA carrier
or joint-growth proof is introduced. Prove the canonical coset, branch and actual-function transports.

For 4.3a, read TensorCategories/Modules/LogTensorFinMain and
LogTensorFinLength at 72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1. The
logFusionFiniteFact_of_c2Cofinite theorem body supplies the following source
hypotheses; a named LogTensorTargets proposition alone does not supply them.
The proof
consumes finite input C₂-exception sets, the actual output no-high-stable-
submodule bound and finite low output weights. finiteDimensional_of_data
uses evalMap at α₁+α₂−α₃−1 and finite weight/log products; eq_zero_of_base
proves its all-mode uniqueness. These are actual full-operator finiteness
suppliers, not merely formal series or selected log-zero coefficients.
FiniteLength supplies a corollary for finite-length weak actions through
its constructed maximal-generalized grading and finite generation.
The source CFT carrier and global real-part lower bounds remain explicit;
prove the canonical equivalences with these hypotheses. Neither selected
finiteness theorem constructs the maximal
compatible object or projective covers of 7.2a.

#### Proof-material comparisons for the canonical targets in 1.3a, 3.1a, 4.0a, 4.0c, 5.1c, 5.1d and 5.4a

These are maintained Lean_VOA proof-material comparisons at
72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1. Preserve each source premise
and prove the canonical carrier, field, action and grading transports.
They do not replace any canonical target or discharge its omitted inputs.

For 1.3a compare the ordinary source's actual complex weight spaces,
DirectSum inclusions, evaluation pairing and twisted modes in
Contragredient/Modules/ContragredientClose.lean, including
`contragredientModule` and `contragredientJacobi_holds`. Its FHLGen proof
is ordinary, not a generalized-module provider. Compare
SelfDualContragredient.lean's `ModuleForm.contraEquiv` under a fully
invariant, weight-orthogonal, nondegenerate form, including the weightwise
bijection and all-mode action transport. `SelfContragredient` records a
linear equivalence; canonical self-duality requires a module equivalence.

For 3.1a compare `oLevUnivMap` and `oLevUnivMap_intertwine` on their
specified admissibly graded source target to the canonical weak-target
universal property. The source `AdmLev`/level-zero specialization does
not discharge the extension to every weak target's Ω_0; prove agreement
on their common domain with the canonical formula and generation law.

For 4.0a compare the actual bracket span and vector-space quotient with
Modules/Modules/PoissonTrace.lean's `HP₀` and `EtingofFinite`, transporting
finite-dimensionality along the resulting linear equivalence. The
`EtingofFinite` definition does not prove the geometric finite-leaf input.

For 4.0c compare the source vacuum-word filtration and fixed-weight
external direct sum with the canonical all-state Li filtration and its
CFT specialization. Use Foundations/Filtered/LiAssociatedGraded.lean,
LiGradedAlgebra.lean, LiPoissonVertexAlgebra.lean and LiC2Bridge.lean.
Preserve Li/conformal bidegrees and prove algebra/bracket compatibility
of the linear `liZerothQuotientEquivC2`, including conformal weight zero.
The finite weight slices do not restrict the generic Li theorem.

For 5.1c compare ContragredientCharacterClose.lean's finite CFT cutoff
k.toNat+1 and formal quasi-primary one-point formula with the canonical
ordinary contragredient trace identity. Arbitrary insertions and complete
analytic evaluations require their stated nilpotence and convergence
premises, with the same original/square-coordinate grading comparison.

For 5.1d compare `ShortExact.finrank_weight_eq` and `gradedDim_eq_add`
under the actual source/canonical module comparison. Those dimension
formulas alone do not prove the arbitrary-insertion zero-mode trace law
on finite weight blocks or its complete analytic evaluation.

For 5.4a compare LogarithmicPseudoTraceRealization's polynomial on each
exponent, finite auxiliary algebra, projective weight spaces, symmetric
functional and commuting modes. Its cutoff is supplied separately for
each weight. Compare LogarithmicPseudoTraceRecursion's formal block laws,
including its input a[-1] identity, to the canonical coefficient/corner
and same-module constructions. Identify the source Hattori–Stallings
pseudo-trace with Miyamoto's interlocked trace by the canonical dual-basis
contraction. These algebraic producers do not discharge the uniform block
bound, actual analytic spanning or rationality.

### Moonshine and logarithmic analytic construction provenance

For 0.3e's four-block route, use Huang hep-th/9406190v7 §1.5 p. 10's
A/B candidate fields, §3.4 Theorem 3.8's four-sector intertwining algebra,
and §4.1 Theorem 4.1's restriction to U⊕T⁺. The field definitions on p. 10
refer back to Frenkel–Huang–Lepowsky. Frenkel–Lepowsky–Meurman,
*Vertex Operator Algebras and the Monster* (1988), Chapters 9–13, still
supplies the lattice/twisted spaces, fields and pairings, grading and triality
route: Chapter 9 p. 255, Chapter 10 p. 297, Chapter 11 p. 341,
Chapter 12 p. 373 and Chapter 13 p. 417. Compare Theorem 3.8's tensor
associativity, rationality, four-sector fusion and convergence/extension
inputs with the same canonical construction. Field definitions and
restriction do not replace all-state closure, selected grading, simplicity
or complete formal-coefficient/analytic HasSum comparisons.

For 0.3e, maintained 72b VnatCarrier.lean defines the finite sum of the fixed lattice sector and the twisted plus sector, the vacuum/conformal vectors and the product grading. VnatAxioms.lean's mode_YN gives precisely the four blocks used above, with the genuine adjoint map. TopPairs.lean's topPairs_one supplies its triality premise to MainTopPairs; the final theorem gives a selected constructed object, while a separate grading identity is required when identifying its pieces with the product grading. Earlier VnatGenuine reconstruction retains locality/spanning inputs. These source declarations are proof material for the canonical construction, not library object names in its specification. Character/JFunction/CharacterDelta supply formal series material. Use the pinned native named JInputs HasSum/product statements rather than an old source line range.

For 8.2b, maintained LogHuangODEConvergence.lean proves the specified two-variable product/iterate norm summability for the five modules and underlying finite generation. LogAssocConvergence.lean shifts the selected integer coset by the inner truncation bound. LogHuangODEIterPointAnalytic.lean proves subexponential growth from unit-disk summability and derives an analytic equation and finite Frobenius expansion for its same specified series evaluator from an input monic relation. Its coefficients are evaluated at exp(t). These bodies do not by themselves identify that evaluator with the original multipoint matrix coefficient or establish whole-block reassembly. The direct imported definition of that evaluator, its differential operator and collision domain is not present in those three leaf files; the complete imported evaluator, differential operator and collision-domain definitions must be supplied and matched before applying the chart/prefactor theorem.


### Canonical rigidity construction provenance

HuangRigidAbstract proves snake_eval, scalar normalization and the explicit
finite-biproduct pairing; HuangRigidG1 supplies named genus-one channel
inputs and zigzagNonzeroInput_holds; HuangRigidOrdinary constructs the
family pairings, rightRigid_ordinary and structural-model transport.
RigidOrdinary uses the later proved braiding to construct two-sided rigidity.
This source branch assumes Nice=StronglyRational∧PseudoUnitary and uses
its PBW-dependent Zhu family and analytic modularity supplier. Compare every
premise before using it; it does not discharge 10.1 at the original Huang
hypotheses by omitting the extra condition. Retain the original general
10.0–10.1 targets and use their nonzero-fusing proof to supply any required
pairing step outside this specialization. Use the named genus-one theorem
body and its complete hypotheses, rather than an assembly record alone.

### Genus-one construction provenance

Compare the following actual producer bodies and their full premises with
the canonical genus-one inputs. GenusOneG1fSubstitution's `sandwich` proves
`C_N(Y_n(w,x))=bracketModes_n(C_P(w),C_Q(x))` for every insertion among
lowest-weight modules. Its `normalizedIntertwinerSubstitution_holds` equates
the independently constructed complex-power bracket modes with the
transported modes. The formal coefficient sums have finite support by
truncation; the proof uses square-energy grading and the strict lower-level
filtration, including modes whose output weight is outside the level coset.
Transport these equalities and the normalized variable back to the canonical
all-state intertwiner. This formal producer does not alone identify the
evaluated genus-one analytic blocks.

For the source Nice branch, track the following actual producer chain:

| Genus-one input | Maintained producer to compare |
| --- | --- |
| Vacuum S covariance | GenusOneG1eSharp/GenusOneG1eVacuum: sharp bracket expansion from substitution and the convergent Laurent expansion |
| Reversed-pair conjugation | GenusOneG1fSkew: nonzero vacuum-pairing proportionality, exact skew phase and vanishing traces of L[-1] images |
| Non-vacuum channel S stability | GenusOneG1eStability: the same sharp bracket input |
| Channel independence | GenusOneG1fSeparation: universal coefficient spanning, square-weight extraction, skew/braiding comparison and Zhu all-insertion trace independence |

GenusOneG1dAssembly combines these inputs by continuation across a period
cell, with the same transfer choices and nonzero normalization. HuangRigidG1 supplies all four input proofs, actual
`vacuumChannelTransportInput_holds` and `zigzagNonzeroInput_holds`.
Use its actual theorem body and all of its premises. Preserve
Nice=StronglyRational∧PseudoUnitary, the actual exhaustive Zhu family,
specified vacuum, PBW and analytic supplier premises in this comparison.
In particular the skew producer uses a contragredient-vacuum isomorphism;
do not omit that premise when transporting its one-dimensional pairing
argument. Prove the original Huang route under 10.0a/10.0b's hypotheses
separately, and retain its full multi-intertwiner analytic endpoint. Selected
source producer bodies do not certify their complete native closure or the
canonical transported proofs.

The maintained transport and vacuum-channel functions use OrdinaryFourPointInput,
VacuumChannelTransportInput and IsTransferScalar with their actual analytic
conditions. Compare those records with the same canonical four-point
blocks and fusion maps; their names are not additional canonical carriers.

### Ordinary pentagon and triangle provenance

Compare the source triple/fourfold mode-spanning maps, five-point evaluations,
unitors and the actual associator with the canonical ones using 6.3a's
all-mode natural product comparisons. Transport naturality, pentagon and
triangle as equalities of these same module maps; then instantiate the
canonical monoidal structure. The source monoidalCategoryOfModes consumes
those equalities. monoidalCategoryOfStronglyRationalSewing requires
FivePointSewingInput and VacuumCreationCompatibility in addition to its
four-point PBW-relative input. Supply the full canonical comparisons and
proof hypotheses for both additional inputs; the assembly files alone do
not provide them. The braiding, both hexagons and logarithmic HLZ
construction retain 9.2–9.3's full independent targets and suppliers.

Sources: maintained TensorCatSkewUnit/BraidingSkewJacobi for full skew and
right-unit naturality; TensorCatVacuum for creation and triangle reduction;
TensorCatFivePoint/Sewing for the common chart, five edges, norm-fiber/Fubini
criterion and conditional sewing assembly; TensorCatCoherence for nested
mode spanning and monoidal packaging. These source-to-canonical interfaces
refine the ordinary specialization of HLZ VIII §12, not its general
logarithmic hypotheses or an arbitrary associator family.


### Ordinary hexagon and continuation provenance

The maintained BraidRibbonBraiding supplies the actual algebraic maps,
naturality, inverse, monodromy and unit comparison. BraidRibbonHexagon
supplies analytic/forward equivalence and reverse-from-inverse. In addition
to the conditional assembly, the PBW-relative ordinary branch supplies
HexagonCloseResidual's productHalfPlaneContinuation_pbw, hexagonInput_pbw
and braidedCategory_stronglyRational_pbw. Their proof bodies use finite
external/weight-class reassembly, the Huang ODE and the chart continuation,
followed by HexagonCloseTranslate/Glue/Final. Compare these suppliers and
all their source hypotheses to the canonical objects before importing the
result. PentagonCloseMain likewise assembles named later five-point
summability, faithfulness, edge and vacuum suppliers for the same source
associator; 9.2a's conditional records are not a source-wide missingness claim.
Preserve the source PBW theorem with all its premises and prove the full
canonical carrier, coefficient, chart and analytic comparisons. The source
result alone does not discharge those canonical construction targets.

## References

- T. Creutzig, T. Gannon and J. Yang, *Classification and VOA reconstruction
  of braided fusion categories of type sl_N*, arXiv:2611.41450v2, §1.

- Y.-Z. Huang, “A theory of tensor products for module categories for a vertex operator algebra, IV,” Journal of Pure and Applied Algebra 100 (1995), 173–216; arXiv q-alg/9505019v1 (17 May 1995), Theorems 16.2–16.3, manuscript pp. 44–52.
- Y.-Z. Huang, “Virasoro vertex operator algebras, the (nonmeromorphic) operator product expansion and the tensor product theory,” Journal of Algebra 182 (1996), 201–234; arXiv q-alg/9505020v1 (17 May 1995), Theorem 3.5, Proposition 3.7 and Theorem 3.8, manuscript pp. 18–20.

- Huang, *Cofiniteness conditions, projective covers and the logarithmic
  tensor product theory*, [0712.4109v1](https://arxiv.org/abs/0712.4109v1),
  Proposition 3.8/Corollary 3.9 (quasi-finite dimensionality), Theorem 3.23
  (projective covers), Proposition 4.1 (positive-energy C₂ specialization),
  Proposition 4.4 (fusion finiteness), Theorem 4.5/Corollary 4.6
  (compatible-object/tensor closure), and Propositions 4.7–4.9/
  Theorems 4.10–4.11 (remaining logarithmic category suppliers).
  The selected version's positive energy includes V₀=ℂ1; the roadmap's
  general nonnegative endpoint retains its independent source comparison.


- Li, *Abelianizing vertex algebras*,
  [math/0409140v1](https://arxiv.org/abs/math/0409140v1), Definition 2.7,
  Proposition 2.11, Theorem 2.12, Proposition 2.13, Corollary 3.6,
  Proposition 3.8, Lemma 4.2 and Corollary 4.3. The generic decreasing
  filtration is distinct from the good increasing filtration of Theorem 2.5.

- Arakawa–Kawasetsu, *Quasi-lisse vertex algebras and modular linear
  differential equations*, [1610.05865v4](https://arxiv.org/abs/1610.05865v4),
  Definition 2.1, Theorems 2.2/4.1/5.1/5.7, Proposition 5.2 and Lemmas 5.3–5.6.
- Etingof–Schedler, *Poisson traces and D-modules on Poisson varieties*,
  Geom. Funct. Anal. 20(4) (2010), 958–987, with an appendix by Ivan Losev;
  finite Poisson traces and the filtered-quantization result cited separately
  in Arakawa–Kawasetsu Theorems 2.2 and 4.1.

- Zhu, *Modular invariance of characters of vertex operator algebras*, JAMS 9
  (1996), §§1–5.
- Frenkel–Lepowsky–Meurman, *Vertex Operator Algebras and the Monster*,
  Academic Press, 1988, first edition, Pure and Applied Mathematics 134,
  Chapters 9–13 (pp. 255, 297, 341, 373 and 417 respectively).
- Huang, *A nonmeromorphic extension of the moonshine module vertex operator
  algebra*, [hep-th/9406190v7](https://arxiv.org/abs/hep-th/9406190v7),
  15 June 1995; §1.5 p. 10 (four-block candidate fields), §3.4 pp. 22–23
  Theorem 3.8 (four-sector intertwining algebra), and §4.1 p. 24 Theorem 4.1
  (VOA restriction to U⊕T⁺). The original field definitions refer back to
  Frenkel–Huang–Lepowsky; external rationality, associativity and convergence
  inputs retain their complete hypotheses.
- Frenkel–Huang–Lepowsky, *On axiomatic approaches to vertex operator algebras
  and modules*, Mem. AMS 104 (1993), no. 494.
- Li, *Local systems of vertex operators, vertex superalgebras and modules*,
  [hep-th/9406185](https://arxiv.org/abs/hep-th/9406185),
  Theorem 3.2.10 and Corollary 3.2.11.
- Dong–Li–Mason, *Vertex operator algebras and associative algebras*,
  [q-alg/9612010](https://arxiv.org/abs/q-alg/9612010),
  equations (2.1)–(2.2), Theorems 2.3/4.9–4.11.
- Dong–Li–Mason, *Modular-invariance of trace functions in orbifold theory
  and generalized Moonshine*, Comm. Math. Phys. 214 (2000), 1–56,
  Theorem 11.3; its arithmetic argument is adapted to generalized characters
  in Miyamoto's Corollary 5.10.
- Anderson–Moore, *Rationality in conformal field theory*,
  Comm. Math. Phys. 117 (1988), 441–450, Proposition 3.
- Barron–Vander Werf–Yang, *Higher level Zhu algebras and modules for vertex
  operator algebras*, [1710.04767v2](https://arxiv.org/abs/1710.04767v2),
  Theorems 3.1/3.7/3.11, Proposition 3.9 and Corollary 3.13.
- Gaberdiel–Neitzke, *Rationality, quasirationality and finite W-algebras*,
  [hep-th/0009235v2](https://arxiv.org/abs/hep-th/0009235v2), Proposition 8 and
  Theorem 11; its CFT/positive-generator specialization is stated separately.
- Huang, *Rigidity and modularity of vertex tensor categories*,
  [math/0502533v2](https://arxiv.org/abs/math/0502533v2),
  Theorems 1.1/3.8/4.5/4.6 and Corollary 4.4.
- Huang, *Differential equations and intertwining operators*,
  [math/0206206v3](https://arxiv.org/abs/math/0206206v3),
  Theorems 1.4/1.6/2.3/2.5/3.5/3.7/3.9.
- Huang, *Differential equations, duality and modular invariance*,
  [math/0303049v4](https://arxiv.org/abs/math/0303049v4),
  Theorems 3.9/4.1/4.2/4.3/5.4/7.2/7.3.
- Huang, *Vertex operator algebras and the Verlinde conjecture*,
  [math/0406291v3](https://arxiv.org/abs/math/0406291v3),
  Proposition 5.1, Theorem 5.2, Corollary 5.4 and Theorem 5.5.
- Huang–Lepowsky–Zhang, logarithmic tensor-category theory:
  [I:1012.4193v7](https://arxiv.org/abs/1012.4193v7),
  Definitions 2.25/2.32, Theorem 2.34 and equation (2.102), with trivial auxiliary
  grading for the ordinary/generalized categories here;
  [II:1012.4196](https://arxiv.org/abs/1012.4196), Definition 3.10;
  [III:1012.4197](https://arxiv.org/abs/1012.4197),
  Definition 4.15 and Propositions 4.8/4.17;
  [VI:1012.4202](https://arxiv.org/abs/1012.4202), Assumption 10.1;
  [VII:1110.1929](https://arxiv.org/abs/1110.1929), §11;
  [VIII:1110.1931](https://arxiv.org/abs/1110.1931),
  Assumptions 12.1–12.2, Remark 12.3 and Theorem 12.15.
- Huang, *Cofiniteness conditions, projective covers and the logarithmic tensor
  product theory*, [0712.4109](https://arxiv.org/abs/0712.4109),
  Definition 2.5 and Corollary 3.9.
- McRae, *On rationality for C₂-cofinite vertex operator algebras*,
  [2108.01898v3](https://arxiv.org/abs/2108.01898v3), Definition 2.4 and
  Proposition 2.11.
- Miyamoto, *Modular invariance of vertex operator algebras satisfying
  C₂-cofiniteness*, [math/0209101v2](https://arxiv.org/abs/math/0209101v2),
  Lemmas 2.4/5.7, Theorems 2.5/2.7/3.10/5.5/5.8, Proposition 5.9 and
  Corollary 5.10.
