# Roadmap: type-A double affine Hecke algebras and Macdonald comparison

**Summary.** Construct generic GL_N DAHA, its Laurent polynomial representation
and PBW basis, commuting Y-operators, nonsymmetric eigenfunctions and their
symmetrization to the supplied Macdonald P-functions. Prove evaluation duality,
closed product formulas and the Ram–Yip expansion with explicit normalization.

## Conventions

K=Q(q,v), q,v algebraically independent, t=v². Finite T_i have eigenvalues t,-1,
while Macdonald2003's normalized generator has eigenvalues v,-v^{-1}.
N≥2 for the cyclic T-presentation; N=1 is the quantum torus treated separately.
Weights are Z^N for GL_N. This roadmap does not claim all root data, unequal
parameters, roots of unity, positive-characteristic or analytic-unitary DAHA.

## Layer 1: presentation, polynomial action and PBW

### 1.1 The cyclic presentation

Start with AffineHeckePolynomialRepresentations' X,T generators and adjoin a unit π such that

`πX_iπ^{-1}=X_(i+1)` (i<N), `πX_Nπ^{-1}=q^{-1}X_1`,
`πT_iπ^{-1}=T_(i+1)` (i<N-1), `π²T_(N-1)π^{-2}=T_1`.

Construct the initial algebra and prove equivalence with the extended double
affine braid quotient. Retain GL_N's central lattice direction when adapting
Macdonald's root-data presentation. For N=2 the last relation is π²T_1=T_1π²;
do not silently interpret an empty cyclic list as imposing T_1=1.
(Macdonald2003 §§3.4–3.5,4.7; the cyclic GL_N translation is owned here.)
*Needs:* AffineHeckePolynomialRepresentations §§1.1–1.2, its normalization and lattice adapters.

### 1.2 Laurent polynomial representation and commuting Y's

Use the supplied Demazure–Lusztig T-action, and
`(πf)(x_1,…,x_N)=f(x_2,…,x_N,q^{-1}x_1)`.
Set ω=π^{-1}, and for prose indices1≤i≤N define

`Y_i=t^{i-N} T_i⋯T_(N-1) ω T_1^{-1}⋯T_(i-1)^{-1}`.

Prove Y_i commute, T_i^{-1}Y_iT_i^{-1}=t^{-1}Y_(i+1), distant commutation,
and Y_i(1)=t^{1-i}. Prove faithfulness and the actual PBW basis X^λT_wY^μ.
The powers of t are part of the convention, not optional scalar normalizations.
(Macdonald2003 §§4.6–4.7, especially (4.7.4)–(4.7.5), after the explicit
cyclic and lattice adapters.) *Needs:* §1.1; AffineHeckePolynomialRepresentations §1.3.

### Examples

For N=1, Yf(x)=f(qx) and YX=qXY. This GL_1 quantum torus is not root type A_1.
For N=2, Y_1=t^{-1}T_1ω and Y_2=ωT_1^{-1}; Y_1(1)=1,Y_2(1)=t^{-1}.
The operator `t^{r(N-1)}e_r(Y)` on symmetric polynomials equals D_N^r;
at N=2,r=2 its value on1 is t. Rank-one root A_1 has a different lattice
and is compared only through a stated adapter, not by reusing the GL_1 example.

## Layer 2: nonsymmetric eigenfunctions and the symmetric comparison

### 2.1 Orders, intertwiners and E_a

For a,b∈Z^N of the same total degree, let w_a be the shortest permutation
with w_a(a^+)=a, where a^+ is decreasing. Define b≺a when b^+<a^+ in
dominance, or when b^+=a^+ and w_b>w_a in Bruhat order. Different total
degrees are incomparable. Prove the negative-weight/inverse-lattice adapter
to Macdonald2003 (2.7.5), whose source weights are -a; the finite-order direction
here is explicit rather than inferred from a name. Define

`l'_a(i)=#{j<i:a_j≥a_i}+#{j>i:a_j>a_i}`.

Construct the monic triangular eigenfunction E_a with
`Y_iE_a=q^{a_i}t^{-l'_a(i)}E_a`. Prove the rank-one and cyclic intertwiner
recurrences, regularity at generic parameters, uniqueness and norm recurrence.
For a=0 the eigenvalues are t^{1-i}. At N=2,
`E_(0,1)=x_2`, `E_(1,0)=x_1+q(t-1)/(qt-1)x_2`; these fix the order,
the q-shift and the Y normalization simultaneously. The cyclic scalar and
source-order adapters remain owned proof obligations. (Macdonald2003 (2.7.5),
§§5.2,5.4,5.6.) *Needs:* §§1.1–1.2; finite Bruhat
order and the owned affine-order adapter.

### 2.2 Symmetrizers and P_λ

Prove the finite Hecke symmetrizer projects to symmetric Laurent polynomials,
compute its nonzero generic normalization, and identify the normalized
symmetrization of E_λ with MacdonaldPolynomials §1.2's P_λ. Establish the
operator comparison `D_N^r=t^{r(N-1)}e_r(Y)` on the symmetric subspace before
using eigenvalue uniqueness. Shift negative dominant weights by a determinant
power, recording its q-eigenvalue. (Macdonald2003 §§5.3–5.5,5.7.)
*Needs:* §2.1; MacdonaldPolynomials §§1.1–1.2; finite Hecke symmetrizer.

## Layer 3: evaluation duality and product formulas

### 3.1 Anti-duality and normalized evaluation

Prove the anti-isomorphism φ(X_i)=Y_i^{-1}, φ(Y_i)=X_i^{-1}, φ(T_i)=T_i,
fixing q,t, by checking the defining relations. Construct the evaluation
pairing at X_i=t^{i-1} and prove its compatibility with φ. Derive normalized
evaluation symmetry in the inverse points `(q^{-μ_i}t^{i-1})_i`; translate,
using simultaneous q,t inversion from MacdonaldPolynomials §2.1 and homogeneity,
to the usual points `(q^{μ_i}t^{N-i})_i`. Explicitly, for partitions λ,μ of
length≤N and x_ν=(q^{ν_i}t^{N-i})_i,

`P_λ(x_μ)/P_λ(x_0)=P_μ(x_λ)/P_μ(x_0)`.

Prove the generic denominators nonzero before forming these ratios.
(Macdonald2003 §3.5,§4.7 duality,§5.3 evaluation; Macdonald1995 VI.6.)
*Needs:* §§1.2,2.2; MacdonaldPolynomials §2.1.

### 3.2 Principal evaluation, Pieri and stable Hall norms

With a,l the arm and leg lengths, a'=j-1,l'=i-1 and n(λ)=Σ(i-1)λ_i,
prove

`P_λ(1,t,…,t^{N-1})=t^{n(λ)}∏_{s∈λ}(1-q^{a'(s)}t^{N-l'(s)})/(1-q^{a(s)}t^{l(s)+1})`.

Derive `e_r P_μ=Σ_λ ψ'_(λ/μ)P_λ`, summing over vertical r-strips, with
`ψ'_(λ/μ)=∏_(s∈C_(λ/μ)\R_(λ/μ)) b_λ(s)/b_μ(s)`, where C and R are,
respectively, the columns and rows intersecting λ\μ. The local ratio is
`b_λ(s)=(1-q^{a(s)}t^{l(s)+1})/(1-q^{a(s)+1}t^{l(s)})`, with the
convention b_λ(s)=1 outside λ. Use
the adjoint recurrences with the supplied stable Hall form to prove

`⟨P_λ,P_λ⟩_{q,t}=∏_{s∈λ}(1-q^{a(s)+1}t^{l(s)})/(1-q^{a(s)}t^{l(s)+1})`.

Macdonald2003's finite constant-term norm is a different form. Own the
finite/stable comparison or the stable Pieri/duality argument; never cite its
finite norm as the stable hook formula without that bridge. Macdonald1995
VI.6 proves the symmetric evaluation (6.17), stable Hall norm (6.19) and
Pieri (6.24) formulas; these are not claimed conjectural. Its VI.9 finite
constant-term form and historical general-root conjectures are distinguished
and use the later proof route where required. (Macdonald1995 VI.6,VI.9;
Macdonald2003 §§5.3,5.6,5.8.)
*Needs:* §§2.2,3.1; MacdonaldPolynomials §§1.2,2.1–2.2. These formulas are not
incoming requirements for that roadmap's existence or Jack construction.

### 3.3 Alcove walks

Construct the signed folded alcove-walk data, root sequence and crossing/folding
weights on the affine word carrier. Prove the nonsymmetric E-expansion by
iterating the intertwiners, then obtain the symmetric formula via §2.2.
Verify q,t and monic normalization against rank-one and degree-two calculations;
do not identify Yip's thesis with the joint journal paper. (Ram–Yip,
arXiv:0803.1146v1, Theorem2.2 for intertwiner products, Theorem3.1 for
nonsymmetric and Theorem3.4 for symmetric alcove-walk formulas;
Yip2010 thesis, Chapter2 for the polynomial setup, as supplementary exposition.)
*Needs:* §§1.1,2.1–2.2. This result is downstream of DAHA and cannot be used to
construct the incoming Macdonald basis.

## Koornwinder comparison boundary

Sahi [1999, Introduction, printed pp.267–268] constructs the six-parameter
Koornwinder DAHA for nonreduced type `(C_N∨,C_N)`. Every symmetric Macdonald
polynomial of classical type A, B, C, D and the two BC families is obtained
from Koornwinder polynomials by a suitable limiting procedure; at `N=1` they
are Askey–Wilson polynomials. This is a polynomial limiting statement:
it does not by itself identify every DAHA as a quotient or specialization
of one fixed algebra, and it does not assert the exceptional-type cases.
A future algebra comparison must specify root/weight lattices, parameter
maps and any required limits before transporting the GL_N constructions.

## Ownership and dependencies

Incoming: AffineHeckePolynomialRepresentations §§1.1–1.3 and MacdonaldPolynomials §§1–2.
Outgoing: later representation-theoretic Macdonald trace formulas may consume
this comparison, but quantum-group reconstruction is not a supplier here.
No finite Gelfand/zonal theorem is used. All-root-data and unequal-parameter
versions require new root/lattice adapters; they are not implied by this GL_N
family. The Cherednik lecture excerpt's root-A_1 presentation is a convention
check, with q and lattice translations stated, not a proof of GL_N PBW.

## References

- S. Sahi, *Nonsymmetric Koornwinder polynomials and duality*,
  Annals of Mathematics150 (1999),267–282, arXiv:q-alg/9710032v2,
  Introduction pp.267–268 and §3 for the six-parameter DAHA.

- I. G. Macdonald, *Affine Hecke Algebras and Orthogonal Polynomials*, CUP2003,
  §§3.4–3.5,4.6–4.7,5.2–5.8, printed pp45–48,77–84,97–136.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.,1995,
  VI.6 and VI.9; used together with the later DAHA proof route.
- A. Ram and M. Yip, *A combinatorial formula for Macdonald polynomials*,
  arXiv:0803.1146v1 (2008), the retrieved version; its exact normalization is
  translated in §3.3 rather than replaced by a guessed later theorem number.
- M. Yip, *Combinatorics of Macdonald Polynomials*, Wisconsin–Madison PhD
  dissertation,2010, supplemental exposition, not the Ram–Yip paper.
- I. Cherednik, lecture excerpt “Double Affine Hecke Algebras and Macdonald
  Polynomials”, §5, Definition5.1 and PBW(5.22), hosted on Arun Ram's website;
  original author and host are distinguished.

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

Scope and publication: **Jin-Cheng Guu (@jcguu95)**. Original roadmap campaign:
**sol 6.1** assistance. Mathematical sources: **the textbooks and papers
cited in References**, with results attributed to their authors.
