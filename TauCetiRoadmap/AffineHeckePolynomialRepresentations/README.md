# Roadmap: affine Hecke polynomial representations and type-A normalization

**Summary.** Supply the Laurent polynomial representation and localized
intertwiners of the generic GL_N affine Hecke algebra, with explicit finite
Hecke and Bernstein normalization adapters. SmoothRepresentationsOfLocalGroups
SR.1.5 already owns the generic affine algebra, integral Bernstein/PBW theorem
and centre; these are consumed, not reproposed. DAHA is downstream.

## Conventions

For the generic results work over K=Q(v), with t=v². Basic presentation and PBW
also hold over a commutative ring with v a unit. Native finite generators U_i
satisfy U_i²=(v-v^{-1})U_i+1; our T_i=vU_i satisfy
T_i²=(t-1)T_i+t. This is an explicit adapter to
`TauCeti.TypeAHeckeAlgebra R v N` from TypeAHeckeAlgebras §1.1, whose parameter
is called q there. That finite parameter is renamed v here; DAHA's q is a
different parameter. Prose uses 1≤i<N; Lean uses Fin (N-1) / the N=n+1 adapter.
Laurent monomials X^λ have λ∈Z^N and commute.

## Layer 1: supplied affine algebra and the polynomial model

### 1.1 Exact generic supplier and GL_N adapter

Consume SmoothRepresentationsOfLocalGroups SR.1.5 `iwahori-matsumoto`,
`bernstein-presentation` and `iwahori-hecke-centre`: its generic quotient over
Z[v,v^{-1}], actual extended-affine basis, integral Bernstein lattice embedding,
finite-Hecke tensor/PBW decomposition and generic centre. It explicitly owns
these generic assertions as well as the p-adic specialization. The generic
algebra does not require choosing a local field with residue size v².

Own the GL_N coordinate adapter X_*(T)=Z^N, W=S_N, finite parameter v and
T_i=vU_i. For the supplier's positive coroot e_i-e_(i+1) set
`X_i=θ_(-e_i)`, not θ_(e_i). Prove this inverse-lattice convention transforms the supplier's Bernstein
relation into `T_iX_iT_i=tX_(i+1)`. Retain the central coordinate (1,…,1);
do not replace Z^N by the sum-zero SL_N root lattice. Finite reduced words and
basis remain with TypeAHeckeAlgebras §1.1. *Needs:* the three SR.1.5 targets;
main TypeAHeckeAlgebras §1.1; native cocharacters/permutations and scalar extension.

### 1.2 Generator dictionary, not a second PBW theorem

Record the supplied algebra A_N by commuting units X_j, the finite Hecke T_i,
finite braid/distant relations, `T_iX_iT_i=tX_(i+1)` and distant cross relations.
Its basis X^λT_w, the finite and lattice injections, and the universal property
are the transported SR.1.5 interfaces from §1.1. Own only the coordinate and
normalization equivalence preserving these literal generators and basis vectors.
`Suggested.lean` records the input relations without pretending the future
supplier quotient is already implemented. The polynomial action below must
factor through that supplied quotient, rather than introducing another opaque
algebra with the same abstract basis cardinality. (Macdonald2003 §§4.1–4.3
for the polynomial-side dictionary.) *Needs:* §1.1.

### 1.3 Polynomial representation and Bernstein relation

On R[X_1^{±1},…,X_N^{±1}] define

`T_i f = t f + ((tX_i-X_(i+1))/(X_i-X_(i+1)))(s_i f-f)`.

Prove the quotient is Laurent polynomial, the Hecke and cross relations hold,
and derive the general Bernstein relation for X^λ. The formula is evaluated
by divided differences; diagonal substitutions are made only after cancellation.
Prove faithfulness for the generic field by independence of the permutation
operators. Prove t=1 recovers the usual permutation/multiplication action
of the semidirect-product group algebra.
(Macdonald §4.3, basic representation and its independence proof, with the
X-versus-Y dual-lattice adapter stated.) *Needs:* §1.2; fraction fields and
Laurent divided differences. `Suggested.lean` first states the polynomial
version, then the README's integral-weight extension constructs the Laurent one.

### Examples

T_i(1)=t, T_i(X_i)=X_(i+1), and
T_i(X_(i+1))=tX_i+(t-1)X_(i+1). These distinguish this operator from the
opposite Bernstein convention. N=1 gives R[X_1^{±1}]. At t=1 the abstract
algebra is the group algebra of Z^N⋊S_N, with its usual PBW basis.

## Layer 2: centre and principal series

### 2.1 The supplied centre in the polynomial model

Consume SR.1.5 `iwahori-hecke-centre` and own its normalization/localization
and faithfully flat characteristic-zero field descent to the generic GL_N field:
Z(A_N)=K[X_1^{±1},…,X_N^{±1}]^{S_N}. This descent uses the finite set of
algebra generators and their commutator kernels, not arbitrary-ring centre
base change. Prove its action in the polynomial
representation is multiplication by the corresponding symmetric Laurent
polynomial. Own the localization identification with
K[e_1,…,e_(N-1),e_N^{±1}] using the symmetric-polynomial fundamental theorem;
do not repropose the generic centre theorem or arbitrary-ring centre base change.
*Needs:* §§1.1–1.3; SR.1.5 centre; Mathlib/SymmetricFunctions fundamental theorem.

### 2.2 Principal series and localized intertwiners

For a lattice character ξ:Z^N→K^×, construct A_N⊗_{K[Z^N]}K_ξ, prove its
dimension N!, and compute its joint lattice weights. With r_i=X_i/X_(i+1),
localize at 1-r_i and define `Φ_i=T_i-(t-1)/(1-r_i)`. Prove
`Φ_i f=(s_i f)Φ_i` and
`Φ_i²=(t r_i-1)(r_i-t)/(r_i-1)²`, together with braid identities.
If ξ_i/ξ_j∉{1,t,t^{-1}} for every i≠j, prove the principal series is
irreducible using its distinct lattice weights and invertible intertwiners.
This is a stated sufficient regular locus, not a full reducibility criterion.
Reducibility at
resonant characters is not classified in this first roadmap. Use the
Bernstein rank-one calculation, not DAHA nonsymmetric polynomials.
(Macdonald §§4.2–4.3, with the localized rank-one calculation supplied here.)
*Needs:* §§1.2–1.3; native tensor products / scalar extension.

## Ownership and source translation

Main TypeAHeckeAlgebras owns the finite Hecke tower, Specht modules, traces,
Jucys–Murphy elements and positive quotients; none is reproposed here.
SmoothRepresentationsOfLocalGroups SR.1.5 owns the generic lattice extension,
Bernstein/PBW and centre. This roadmap owns their GL_N normalization adapters,
Laurent action, localized intertwiners and generic affine principal-series model. DoubleAffineHeckePolynomialRepresentations
consumes §§1.1–1.3. There is no incoming Macdonald or DAHA dependency. The SR.1.5 generic
construction is an incoming supplier, and is distinguished from its p-adic
specialization; this roadmap does not import SR.4 spherical comparisons.
Macdonald's 2003 notation H uses the affine group W and Y-lattice; the
X-lattice here is obtained by his dual-root-data correspondence, followed by
the explicit GL_N central extension. The source is not claimed to state our
literal GL_N presentation without these adapters.

## References

- I. G. Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials*, Cambridge
  Tracts in Mathematics157, Cambridge University Press, 2003, Chapters2–4;
  §§3.1–3.3,4.1–4.3, printed pp37–44,55–68. The owner's PDF title and contents
  were checked; its filename uses a singular title but the book title is plural.
- Main TypeAHeckeAlgebras §1.1, the native finite normalization and basis.

## Supplier baseline and native statements

Roadmap suppliers were read at main commit `ee5214c45779e73a3a2f136fbff00bdb3e4561f0`. The elaboration baseline is
different: TauCetiRoadmap `0898bafcac6cb467e8f9775b52a8e06bd8201d92`, TauCeti
`2fd255d997f47c0b5d834ee416c7015d55444ce5`, Mathlib
`1b1ccf4b088b32fa3f23f2de1127433254a81e1e`, Lean 4.36.0-rc2.
An accepted roadmap target is not automatically an implemented declaration.
`Suggested.lean` gives actual definitions and statable goals on native carriers;
goals with `sorry` are specifications, not proved results. Elaboration is checked
on OD only, with the exact receipt recorded in the PR description.

## Authorship and sources

Scope and publication: **Jin-Cheng Guu (@jcguu95)**. This supplements the owner's
roadmap campaign originally drafted with **sol 6.1**; this supplement was prepared
with AI assistance and checked against the textbooks and papers listed below.
The sol 6.1 credit describes the campaign's recorded drafting provenance; it is
not an assertion about the runtime model of every subsequent revision. Mathematical
results are attributed to the textbook and paper authors.
