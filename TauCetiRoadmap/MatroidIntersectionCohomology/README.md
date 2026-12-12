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
| Actual finite matroid, flat lattice, ranks, deletion, minors and simplification | Mathlib Matroid API; MatroidKazhdanLusztigPolynomials §0.1 (ranked flat lattice, interval minors and simplification) |
| Integer characteristic polynomial | TuttePolynomialAndArrangements §2.1 |
| Flat intervals as the flats of (M|G)/F | MatroidKazhdanLusztigPolynomials §0.1 |
| Left finite incidence/Mobius cancellation | Mathlib `IncidenceAlgebra.sum_Icc_mu_left` |
| Ordinary Chow presentation and perfect pairing | MatroidZetaFunctions §2.2 |
| Normalized ordinary degree and specialized star pullback | MatroidHodgeTheory §§3.1,1.3 |
| Ordinary ample classes, primitive decomposition and HL/HR | MatroidHodgeTheory §2.2 |
| Characteristic-coefficient log-concavity | MatroidHodgeTheory §3.2 |
| The integer EPW polynomial P_M with rank zero/half-degree/recursion and interval invariance | MatroidKazhdanLusztigPolynomials §1.2 |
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
`C(M)=Q[y_i,x_F (F proper, including empty)]/`
`(y_i−Σ_(i∉F)x_F; x_F x_G for incomparable F,G; y_i x_F for i∉F).`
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

*Needs:* Mathlib finite matroids/flats; MatroidKazhdanLusztigPolynomials §0.1 (ranked flat lattice, interval minors and simplification); MatroidZetaFunctions §2.2 (ordinary presentation/perfect pairing), MatroidHodgeTheory §3.1 (normalized ordinary degree).
*Sources:* BHM20 §§1.2, 2.3–2.5, Lemma 2.9, Propositions 2.8/2.10/2.15,
Definition 2.12; BHMPW §§2.1–2.2.

### 1.2 Actual restriction/contraction and Gysin interfaces

For each proper flat F (empty included) construct the graded algebra pullback
`C(M)→A(M/F) tensor C(M|F),`
and its degree-one C(M)-module pushforward psi_F whose lifted monomial
formula multiplies by x_F. Fix the action via the pullback, degree
adjunction, projection formula and composition formulas. Injection of
psi_F requires Poincare duality of both minor factors; expose this
conditional premise before using smaller-matroid induction.

For every flat F, E included, separately construct C(M)→C(M/F) and its degree-rkF pushforward multiplying
by y_F. Prove degree adjunction and psi phi=multiplication by y_F. The
opposite composition is zero only for rkF>0. At F empty both maps are
identity. BHM20 Proposition 2.24 states vanishing without the necessary restriction to nonempty F.
Its injection requires PD of C(M/F). At F=E, retain C(M/E)=Q and the rank-d shift.

For nonempty proper F add the ordinary pair
`phiOrd_F:A(M)→A(M/F) tensor A(M|F)` and
`psiOrd_F:A(M/F) tensor A(M|F)→A(M)` of degree one.
Consume the specialized star pullback of MatroidHodgeTheory §1.3. On a flat
generator x_G its value is `1 tensor x_G` for G<F,
`x_(G\F) tensor 1` for G>F, zero for incomparable G, and
`−1 tensor alpha_(M|F)−beta_(M/F) tensor 1` for G=F.
Construct psiOrd on lifted monomials by multiplying by x_F. Prove its
module-homomorphism/projection law, injection (using the minor ordinary
PD inputs), `psiOrd_F phiOrd_F(a)=x_F a`, and
`deg_M psiOrd_F=deg_(M/F) tensor deg_(M|F)`; also prove degree adjunction.

Keep all three Gysin constructions and their shifts distinct. Prove the
ordinary as well as augmented incomparable-zero, nested-minor and
self-pairing compatibilities of BHMPW Lemmas 2.16–2.18, with the exact
ordinary/augmented factor identifications. These are the maps used in the
orthogonality and action-closure proofs of §2.1.

*Needs:* §1.1, MatroidHodgeTheory §§1.3 (specialized ordinary pullback),3.1 (degree), and MatroidZetaFunctions §2.2 (ordinary minor perfect pairings).
*Sources:* BHM20 Propositions 2.17–2.25, especially 2.20–2.22; BHMPW Definition 2.8, Proposition 2.9, Lemma 2.10, Proposition 2.11, Definition 2.12 and Lemmas 2.16–2.18.

### 1.3 Deletion decomposition and augmented Hodge supplier

Construct theta_i:C(M\i)→C(M), x_F↦x_F+x_(F∪i), with nonflat target
labels zero. For S_i={F proper subset E\i: F,F∪i are M-flats}, including
empty F when allowed, prove the semismall direct-sum module decomposition
`C(M)=image(theta_i) plus directsum_F x_(F∪i)image(theta_i).`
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

*Needs:* §§1.1–1.2, MatroidHodgeTheory §§2.2 (ordinary HL/HR),3.1 (normalized degree), and MatroidZetaFunctions §2.2 (ordinary pairing).
*Sources:* BHM20 Theorems 1.2–1.3, Propositions 3.4–3.5 and §4.

## Layer 2: canonical IH modules and joint induction

### 2.1 Recursive ordinary companions and augmented IH

For positive rank define IHord inside A(M) as the orthogonal complement
of the sum over nonempty proper F of
`psiOrd_F(Jord(M/F) tensor A(M|F)).`
Define Jord^k=IHord^k for 2k≤d−2, and
`Jord^k=beta^(2k−d+2) IHord^(d−k−2) for 2k≥d−2.`
Prove consistency at the common boundary and specify zero graded pieces.
Rank one gives Jord=0, rank two gives Jord=Q. Every contraction in these
proper-flat terms has positive lower rank; no Jord of an empty rank zero
matroid is needed.

Define IH(M) inside C(M) as the orthogonal complement of
`sum_(F proper) psi_F(Jord(M/F) tensor C(M|F)).`
This sum includes empty F. The tensor order is contraction first,
restriction second. For E nonempty, define Hcircle as the subalgebra of C
generated by all y_i and x_empty, and IHcircle as the orthogonal complement
of the sum above over nonempty proper F only. Define Hord as the subalgebra
of A generated by beta. For i in E define Hi as the subalgebra of A
generated by beta and x_{i}, taking x_{i}=0 if {i} is not a proper flat; define
IHord_i as the complement of the ordinary sum defining IHord with F={i}
omitted. If {i} is not a flat, IHord_i=IHord. Use these actual Hcircle,
Hord and Hi actions.
These modules are submodules, not presumed subalgebras. Their pairings
use products in ambient C or A. Prove grading, action closure and minor
compatibility before their Hodge statements. Do not define IH merely by
choosing an indecomposable summand containing H; indecomposability is a
later theorem.

*Needs:* §1.2's ordinary and augmented pairs, MatroidZetaFunctions §2.2 and MatroidHodgeTheory §3.1 (ordinary pairing/degree), and graded orthogonal-complement operations.
*Sources:* BHMPW Definition 3.1, Convention 3.2, Definitions 3.3–3.4, Lemmas 3.5–3.6 and Proposition 3.7.

### 2.2 Joint decomposition, no-socle and Hodge package

Prove the canonical direct-sum decompositions, no-socle, PD, HL and HR
for augmented, IHcircle and ordinary companions by the joint
smaller-ground induction of BHMPW Theorem 3.17. Implement its graded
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
out of positive-rank no-socle induction.

For E nonempty state each companion package separately:
- IHcircle: C decomposes as IHcircle plus the augmented summands over
  nonempty proper F; its Hcircle-socle vanishes for 2k≤d and its pairing
  has degree d. For every positive `y=Σ_i c_i y_i`, there exists epsilon>0
  such that HL and HR hold for `y−epsilon x_empty`, with primitive
  exponent d−2k+1. With PD, HR at its epsilon implies HL: a class killed
  by the HL power is primitive and has zero HR norm, so positivity makes
  it zero; PD gives equal source and target dimensions. Use that epsilon
  for both statements. The unperturbed y is not asserted to satisfy this package.
- IHord: A decomposes as IHord plus its ordinary summands over nonempty
  proper F; its Hord-socle vanishes for 2k≤d−2. Its pairing, HL and HR
  have degree d−1 and Lefschetz class beta, with primitive exponent d−2k.
- IHord_i: for every ground element i, A decomposes as IHord_i plus the
  ordinary summands excluding F={i}. For i a non-coloop, the marked HL/HR
  byproducts have degree d−1 and class beta−x_{i}; preserve the source's
  zero convention. No new marked no-socle assertion is included.
- For augmented IH and i a non-coloop, the marked HL/HR byproducts use
  strictly positive combinations of y_j for j≠i and degree d.

Prove the marked statements first for a non-coloop without parallel
elements. BHMPW Corollary 9.7 supplies marked augmented HL in every
applicable degree; Corollary 9.9 supplies marked augmented HR only below
the middle degree. Complete the augmented HR route, including degree d/2,
by the following derived deformation argument after unmarked HL/HR is
available. For y'=sum_(j≠i)c_j y_j with every c_j>0, use L_t=y'+t y_i,
t≥0. Marked HL supplies the endpoint t=0 and unmarked HL supplies t>0.
PD and HL make the Lefschetz pairings nondegenerate along this continuous
family; their signatures and primitive dimensions remain constant.
Unmarked HR at t>0 therefore gives marked HR at t=0, including the
middle degree. This endpoint argument is a target to prove, not a claim
that Corollary 9.9 includes the middle degree. Use BHMPW §10 for the
ordinary marked companion. Treat parallel non-coloops by the explicit
module, degree and Lefschetz-class transports: ordinary §11.2 identifies
x_{i}=0 and IHord_i=IHord, reducing to ordinary HR; augmented §12.1
transfers the selected parallel case to M\i. Supply the positive-coefficient
and degree comparisons for that augmented transport. These adapters are
owned targets, not an assumed simplification theorem.

Keep the coloop modules and decomposition statements, but do not assert
these four marked HL/HR conclusions for coloops. As negative controls,
the Boolean rank-one augmented quotient is Q[y_i]/(y_i²), with IH=C and
marked class zero; its degree-one HL map from degree zero to one fails.
For the Boolean rank-two ordinary quotient A=Q[beta]/(beta²), x_i=beta
and IHord_i=A, so beta−x_i=0 and degree-one marked HL also fails. Their
HR forms are likewise degenerate. The full fifteen unmarked statements
remain for all finite loopless matroids, including coloops; the marked
byproducts do not replace or restrict that package.

For each pairing use the ambient C or A product and degree, and for a
family of duality degree D use `(-1)^k deg(L^(D−2k)ab)` on the kernel of
`L^(D−2k+1)`. Retain all fifteen unmarked statements in Theorem 3.17 and
the source's separate marked byproducts.

*Needs:* Layer 1, §2.1 and finite-dimensional graded duality.
*Sources:* BHMPW Definitions 3.9/3.13–3.16, Theorem 3.17, Remark 3.18;
proof §§5–12, especially §12; Theorem 1.5 and Proposition 1.6.

## Layer 3: the same polynomial and nonnegativity

### 3.1 The actual graded filtration and Z characterization

Construct the finite m-adic filtration of IH. Prove, for every k, the
canonical graded minor isomorphism
`m^k IH/m^(k+1)IH ≅ directsum_(rkF=k)(IH(M/F)/m_F IH(M/F))[-k],`
where a contraction degree j appears in degree j+k. Construct the flat
upper-ideal submodules and stalk/costalk quotients: identify m^k IH with
the rank-at-least-k upper-ideal submodule, construct the natural maps from
each rank-k flat quotient, and prove their direct sum is an isomorphism.
Use graded dimension additivity on the actual flat filtration together
with BHMPW Lemmas 5.7/6.2(1) and Proposition 5.9(1), including the same minor
and shift comparisons. A bare equality of dimensions does not supply
these canonical maps. Prove finite exact sequence dimension additivity
on these same modules. Then
`Hilbert(IH)=Σ_F t^rkF Hilbert(IH(M/F)/m_F IH(M/F)).`

For the supplied EPW family define Z_M=Σ_F t^rkF P_(M/F). Prove
Σ_(F≤G) chi_[F,G]=t^rkG using left Mobius cancellation. Apply the EPW
recursion to all contraction minors, reorder finite sums, and deduce
rev_d Z_M=Z_M. Prove the alternate rank zero/strict-half-degree/palindromic-Z
characterization is unique by lower-rank induction. This identifies the
same EPW family, not a second polynomial with merely matching examples.

*Needs:* §2.2, §1.2 (all-flat contraction pair, E included), MatroidKazhdanLusztigPolynomials §§0.1 (flat intervals),1.2 (EPW recursion), and Mathlib `IncidenceAlgebra.sum_Icc_mu_left`.
*Sources:* BHMPW Proposition 1.7, proof §12.3; BV20 Lemma 2.1/Theorem 2.2;
the EPW-to-Z finite cancellation is an explicit derived adapter.

### 3.2 Coefficient equality and positivity

Using PD, the quotient degree bound, rank zero and §3.1, prove
`P_M(t)=Σ_k dim_Q(IH^k/(mIH)^k)t^k,`
`Z_M(t)=Σ_k dim_Q IH^k t^k.`
Conclude every coefficient of P_M is a nonnegative integer. HL also
implies unimodality of Z_M via the same graded dimensions. Do not identify
Hilbert(IH) with P_M or replace quotient/minor isomorphisms by numeric
dimension checks. Retain all degrees, rank zero and every finite loopless M.

*Needs:* §§2.2 and 3.1.
*Sources:* BHMPW Theorems 1.2(1)/1.8 and their introduction proof, pp. 7–8.

## Acceptance and limits

Acceptance requires the actual rings/modules, complete dependency-ordered
joint induction, finite graded filtration, and all-degree equality with
the supplied EPW polynomial. Source review or finite numerical checks
alone do not discharge these targets. Generic graded linear algebra and
ordinary matroid/Hodge suppliers retain their owners. Equivariant KL,
inverse-matroid KL, top-heavy order matchings and realizable-variety
interpretations are separate topics.

Suggested.lean defines `ProperFlat`, `GroundElement`, `AugPolynomial`,
`xPoly`, `yPoly`, `elementRelation` and `augmentedIdeal` for the actual
presentation of §1.1; `AugChow`, `yClass` and `piece` are its quotient,
element classes and monomial-degree spans. `yClass_sq_zero` is a defining-
relation sanity check for every finite matroid; it does not test
looplessness or the full Hodge construction. `piece_eq_bot_above_rank`
and `augmented_poincare_duality` state above-rank vanishing and degree-d
pairing targets for loopless matroids. Finite-dimensionality of each
`piece` follows already from its finite degree-q monomial spanning set;
the perfect pairing is the substantive assertion of the latter target.

`charPoly` and `IsKL` repeat the integer polynomial interface of
MatroidKazhdanLusztigPolynomials §1.2, consuming the Whitney-to-flat adapter
of TuttePolynomialAndArrangements §2.1. `kl_coeff_nonneg` states the
all-degree conclusion of §3.2 on that same recursively characterized
family, without requiring an IH carrier in its signature. `klZ` and
`klZ_coeff_mono` likewise state the same Z-polynomial and its coefficient
monotonicity to the middle. These are unproved specifications, not
alternative definitions of the desired positive family.

The recursively constructed IH families, the §2.2 joint package and the
two §3.2 graded-dimension equalities still need IH module carriers before
they can be stated in this file. Acceptance includes those constructions,
the entire joint induction and the coefficient comparison, not merely
quotient identities or dimensions. Every native theorem body remains
unproved; source review and hosted elaboration do not discharge it.

## Public sources

- BHM20: Braden–Huh–Matherne–Proudfoot–Wang, *A semi-small decomposition
  of the Chow ring of a matroid*, arXiv:2002.03341v2, 14 October 2020.
- BHMPW: the same authors, *Singular Hodge theory for combinatorial
  geometries*, arXiv:2010.06088v2, 28 December 2020.
- BV20: Braden–Vysogorets, *Kazhdan–Lusztig polynomials of matroids under
  deletion*, Electronic Journal of Combinatorics 27(1) (2020), P1.17, §2.2.
- EPW: Elias–Proudfoot–Wakefield, *The Kazhdan–Lusztig polynomial of a
  matroid*, arXiv:1412.7408v2, §2.
