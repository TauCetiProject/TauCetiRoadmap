# Roadmap: matroid intersection cohomology and K–L positivity

Construct the canonical combinatorial intersection cohomology module of a
finite loopless matroid. Prove its joint decomposition, Poincare duality,
Lefschetz, Hodge–Riemann and no-socle package, then identify its generator
quotient with the same integer Kazhdan–Lusztig polynomial supplied by
MatroidKazhdanLusztigPolynomials. The result applies without a realizability
hypothesis. It adds augmented Chow/IH interfaces to the existing ordinary
matroid Hodge foundations.

**Authorship and sources.** Jin-Cheng Guu (@jcguu95) selected the scope,
continuing the sol 6.1-assisted roadmap project. Codex assisted drafting
and source review. The mathematics is supplied by the cited public papers.

## Conventions and supplier ownership

Fix a finite loopless matroid M on E of rank d, over rational coefficients.
Use real scalar extension for strict positivity and Hodge signatures.
Write A(M) for its ordinary Chow ring, C(M) for its augmented Chow ring,
H(M) for the graded Mobius algebra, and IH(M) for the augmented intersection
cohomology module. The ordinary companion modules are IHord(M) and Jord(M).
Use M|F for restriction and M/F for contraction throughout; the source
superscript/subscript names differ from EPW's names.

| Input | Existing supplier |
| --- | --- |
| Actual finite matroid, flat lattice, ranks, deletion, minors and simplification | Mathlib Matroid API and MatroidOptimization |
| Integer characteristic polynomial and minor comparisons | TuttePolynomialAndArrangements §§2.1–2.2 |
| Finite incidence/Mobius cancellation | Mathlib incidence algebra and MobiusFunctionsOfLattices |
| Ordinary Chow ring, degree and minor/flip interfaces | MatroidZetaFunctions §2.2 |
| Ordinary ample classes, primitive decomposition, HL/HR and characteristic-coefficient log-concavity | MatroidHodgeTheory |
| The integer EPW polynomial P_M with rankzero/half-degree/recursion and interval invariance | MatroidKazhdanLusztigPolynomials §1.2 |
| Graded algebra/modules, finite-dimensional duality and polynomial coefficients | Mathlib |

This topic owns the augmented ring, its graded H embedding, the new minor
maps and canonical IH modules, and the IH-to-same-EPW comparison. Ordinary
Chow/Hodge and characteristic coefficients retain their suppliers. The
KL Z-polynomial below is not a motivic, local or global matroid zeta
function. Existing ordinary Hodge results remain upstream; do not add a
backedge from their theorem to IH/KL positivity.

## Layer 1: augmented ring and graded maps

### 1.1 The same augmented Chow ring and degree

Construct
 C(M)=Q[y_i,x_F (F proper, including empty)]/
 (y_i−Σ_(i∉F)x_F; x_F x_G for incomparable F,G; y_i x_F for i∉F).
Use its actual graded quotient, not an arbitrary algebra with matching
dimensions. Prove basis-independent y_F=product_(i∈I)y_i for a basis I of F,
dependent products zero, and y_i squared zero. Construct the top degree
map C^d(M)→Q, normalized to 1 on maximal augmented-cone monomials;
prove it is well-defined, an isomorphism, and C^k=0 for k>d. Identify
C/(y_i) with the same supplied A(M), whose top degree is d−1 when E
is nonempty. At E empty, C=Q in degree zero; keep this endpoint separate.

Construct H with flat basis y_F in degree rkF, product y_F y_G=y_(F∨G)
if ranks add and zero otherwise. Prove its injective graded algebra map
into C, including the top-degree y_E using degree(y_E)=1. Prove the
positive-degree ideal m is nilpotent and H/m=Q. The incidence algebra's
ordinary join or convolution product does not replace this product.

*Needs:* the finite matroid and ordinary Chow suppliers.
*Sources:* BHM20 §§1.2, 2.3–2.5, Lemma2.9, Propositions2.8/2.10/2.15,
Definition2.12; BHMPW §§2.1–2.2.

### 1.2 Actual restriction/contraction and Gysin interfaces

For each proper F construct the graded algebra pullback
 C(M)→A(M/F) tensor C(M|F),
and its degree-one C(M)-module pushforward psi_F whose lifted monomial
formula multiplies by x_F. Fix the action via the pullback, degree
adjunction, projection formula and composition formulas. Injection of
psi_F requires Poincare duality of both minor factors; expose this
conditional premise before using smaller-matroid induction.

Separately construct C(M)→C(M/F) and its degree-rkF pushforward multiplying
by y_F. Prove degree adjunction and psi phi=multiplication by y_F. The
opposite composition is zero only for rkF>0. At F empty both maps are
identity; do not copy the source's unqualified zero-composition sentence.
Its injection requires PD of C(M/F). Keep the two Gysin constructions
and their degree shifts distinct. Prove nested-minor compatibility and
all actual tensor-factor identifications.

*Needs:* §1.1 and ordinary minor maps/PD.
*Sources:* BHM20 Propositions2.17–2.25; BHMPW §§2.2–2.3.

### 1.3 Deletion decomposition and augmented Hodge supplier

Construct theta_i:C(M\i)→C(M), x_F↦x_F+x_(F∪i), with nonflat target
labels zero. For S_i={F proper subset E\i: F,F∪i are M-flats}, including
empty F when allowed, prove the semismall direct-sum module decomposition
 C(M)=image(theta_i) plus directsum_F x_(F∪i)image(theta_i).
For a coloop, add x_(E\i)image(theta_i). Identify each actual summand
with its shifted minor tensor module. Distinct summands are orthogonal
except the first two in the coloop case; those have the required perfect
cross pairing. Prove theta injectivity and full PD using smaller-ground
induction, not the current ring's PD as an input.

Prove the augmented degree-d PD/HL/HR theorem for the source's strictly
convex Boolean/stellahedral classes; retain ordinary degree-d−1 companion
inputs and source endpoint conventions. This ample cone is not yet the
positive H-degree-one cone used for IH. Supply the actual cone comparison
and deformation steps downstream rather than asserting they coincide.

*Needs:* §§1.1–1.2 and ordinary Hodge foundations.
*Sources:* BHM20 Theorems1.2–1.3, Propositions3.4–3.5 and §4.

## Layer 2: canonical IH modules and joint induction

### 2.1 Recursive ordinary companions and augmented IH

For positive rank define IHord inside A(M) as the orthogonal complement
of the sum over nonempty proper F of
 psi_F(Jord(M/F) tensor A(M|F)).
Define Jord^k=IHord^k for 2k≤d−2, and
 Jord^k=beta^(2k−d+2) IHord^(d−k−2) for 2k≥d−2.
Prove consistency at the common boundary and specify zero graded pieces.
Rankone gives Jord=0, ranktwo gives Jord=Q. Every contraction in these
proper-flat terms has positive lower rank; no Jord of an empty rankzero
matroid is needed.

Define IH(M) inside C(M) as the orthogonal complement of
 sum_(F proper) psi_F(Jord(M/F) tensor C(M|F)).
This sum includes empty F. The tensor order is contraction first,
restriction second. Define the IHcircle and marked-element ordinary
companions needed in the induction, with their actual Hcircle/Hi actions.
These modules are submodules, not presumed subalgebras. Their pairings
use products in ambient C or A. Prove grading, action closure and minor
compatibility before their Hodge statements. Do not define IH merely by
choosing an indecomposable summand containing H; indecomposability is a
later theorem.

*Needs:* §1.2 and ordinary PD/graded orthogonal-complement operations.
*Sources:* BHMPW Definitions3.1–3.4, Lemmas3.5–3.7.

### 2.2 Joint decomposition, no-socle and Hodge package

Prove the canonical direct-sum decompositions, no-socle, PD, HL and HR
for augmented, IHcircle and ordinary companions by the joint
smaller-ground induction of BHMPW Theorem3.17. Implement its graded
partial statements, deletion, local/minor and deformation interfaces;
retain the induction DAG rather than treating the simultaneous conclusions
as independent assumptions.

For IH and each 0≤2k≤d, PD pairs IH^k with IH^(d−k), HL multiplies by
ell^(d−2k), and HR makes (−1)^k degree(ell^(d−2k)ab) positive definite
on the kernel of ell^(d−2k+1). Here ell is a strictly positive combination
of rank-one y_F. Establish the rational-to-real convention explicitly.
No-socle means soc_H(IH)^k=0 for 2k≤d, for positive rank. Use PD to
identify the dual of the generator quotient IH/mIH with the appropriate
socle pieces and derive (IH/mIH)^k=0 for 2k≥d. This quotient bound is
not the definition of the no-socle condition.

At E empty, H=C=IH=Q and P=Z=1; PD/HL/HR/decomposition are tautological,
no-socle is false, and IHcircle/IHord are not defined. Keep this branch
out of positive-rank no-socle induction. Ordinary companions use degree
d−1, beta and their own primitive/perturbed classes.

*Needs:* Layer1, §2.1 and finite-dimensional graded duality.
*Sources:* BHMPW Definitions3.9/3.13–3.16, Theorem3.17, Remark3.18;
proof §§5–12, especially §12; Theorem1.5 and Proposition1.6.

## Layer 3: the same polynomial and nonnegativity

### 3.1 The actual graded filtration and Z characterization

Construct the finite m-adic filtration of IH. Prove, for every k, the
canonical graded minor isomorphism
 m^k IH/m^(k+1)IH ≅ directsum_(rkF=k)(IH(M/F)/m_F IH(M/F))[-k],
where a contraction degree j appears in degree j+k. Construct the flat
upper-ideal submodules and stalk/costalk quotients: identify m^k IH with
the rank-at-least-k upper-ideal submodule, construct the natural maps from
each rank-k flat quotient, and prove their direct sum is an isomorphism.
Use graded dimension additivity on the actual flat filtration together
with BHMPW Lemmas5.7/6.2(1) and Proposition5.9(1), including the same minor
and shift comparisons. A bare equality of dimensions does not supply
these canonical maps. Prove finite exact sequence dimension additivity
on these same modules. Then
 Hilbert(IH)=Σ_F t^rkF Hilbert(IH(M/F)/m_F IH(M/F)).

For the supplied EPW family define Z_M=Σ_F t^rkF P_(M/F). Prove
Σ_(F≤G) chi_[F,G]=t^rkG using left Mobius cancellation. Apply the EPW
recursion to all contraction minors, reorder finite sums, and deduce
rev_d Z_M=Z_M. Prove the alternate rankzero/strict-half-degree/palindromic-Z
characterization is unique by lower-rank induction. This identifies the
same EPW family, not a second polynomial with merely matching examples.

*Needs:* §2.2, actual minor maps, EPW §1.2 and incidence cancellation.
*Sources:* BHMPW Proposition1.7, proof §12.3; BV20 Lemma2.1/Theorem2.2;
the EPW-to-Z finite cancellation is an explicit derived adapter.

### 3.2 Coefficient equality and positivity

Using PD, the quotient degree bound, rankzero and §3.1, prove
 P_M(t)=Σ_k dim_Q(IH^k/(mIH)^k)t^k,
 Z_M(t)=Σ_k dim_Q IH^k t^k.
Conclude every coefficient of P_M is a nonnegative integer. HL also
implies unimodality of Z_M via the same graded dimensions. Do not identify
Hilbert(IH) with P_M or replace quotient/minor isomorphisms by numeric
dimension checks. Retain all degrees, rankzero and every finite loopless M.

*Needs:* §§2.2 and 3.1.
*Sources:* BHMPW Theorems1.2(1)/1.8 and their introduction proof, pp7–8.

## Acceptance and limits

Acceptance requires the actual rings/modules, complete dependency-ordered
joint induction, finite graded filtration, and all-degree equality with
the supplied EPW polynomial. Source review or finite numerical checks
alone do not discharge these targets. Generic graded linear algebra and
ordinary matroid/Hodge suppliers retain their owners. Equivariant KL,
inverse-matroid KL, top-heavy order matchings and realizable-variety
interpretations are separate topics.

This submission is a roadmap specification. No native implementation or
Lean proof is included. Native transport and the transitive induction
proofs remain unverified. Sources were qualified at the cited definition,
statement and selected proof scopes; a complete line-by-line audit of
all 95 pages of BHMPW is not claimed.

## Public sources

- BHM20: Braden–Huh–Matherne–Proudfoot–Wang, *A semi-small decomposition
  of the Chow ring of a matroid*, arXiv:2002.03341v2, 14 October2020.
- BHMPW: the same authors, *Singular Hodge theory for combinatorial
  geometries*, arXiv:2010.06088v2, 28 December2020.
- BV20: Braden–Vysogorets, *Kazhdan–Lusztig polynomials of matroids under
  deletion*, Electronic Journal of Combinatorics27(1) (2020), P1.17, §2.2.
- EPW: Elias–Proudfoot–Wakefield, *The Kazhdan–Lusztig polynomial of a
  matroid*, arXiv:1412.7408v2, §2.
