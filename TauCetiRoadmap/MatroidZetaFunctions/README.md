# Roadmap: initial matroids, motivic zeta functions and finite flag formulas

Construct maximum-weight initial matroids and their generating functions; prove
finite rational expressions for global, local and reduced matroid zeta functions,
the reduced functional equation and topological specialization. All zeta targets
use a finite nonempty ground set, without a realizability assumption.

## Existing foundations and conventions

| Foundation | Existing owner consumed here |
| --- | --- |
| Bases, independence, exchange, restriction, contraction, duality, rank and flats | Mathlib Matroid API; main MatroidOptimization |
| Tutte/rank generating polynomial, deletion–contraction, basis/independent-set counts | main TuttePolynomialAndArrangements §§1.1–1.5 |
| Characteristic polynomial, lattice Möbius expression and broken circuits | main TuttePolynomialAndArrangements §§2.1–2.2 |
| Weighted greedy/exchange and polyhedral optimization | main MatroidOptimization |
| General incidence zeta/Möbius inversion and lattice examples | existing finite-poset APIs; MobiusFunctionsOfLattices |

These foundations are the user's basic matroid and generating-function inventory;
this roadmap adds zeta-specific constructions and adapters, rather than a second
Tutte/greedy/incidence theory. The motivic zeta below is different from incidence
zeta and the characteristic/Tutte polynomials.

Write r=rk(M), χ_M(q) for the supplied characteristic polynomial and
`χ̄_M(q)=χ_M(q)/(q-1)`. If M has a loop, χ_M and these zeta functions vanish.
Weights maximize basis weight, rather than minimizing it. For integer w define
`wt_M(w)=max_(B base)Σ_(e∈B)w_e`; M_w has exactly the maximizing bases and the
same ground set, including elements becoming loops. Constant shifts preserve
M_w and change wt by c r. For quotient weights modulo Z·1, use the unique
representative with minimum coordinate zero before taking wt or |w|.

## Layer 1: initial matroids and zeta series

### 1.1 Maximum-weight initial matroid

Prove the nonempty family of maximizing bases satisfies basis exchange, construct
M_w, and prove constant-shift invariance. Identify the loopless-weight locus with
the Bergman fan using the maximum convention and construct its flag subdivision.
For a strict chain F of nonminimal flats containing E, prove
`M_F=⊕_(F∈F) M|F/predecessor_F(F)` on the successive ground-set differences.
The predecessor of the first flat is cl(∅). For flags omitting E, adjoin E when
forming the direct-sum decomposition.

Native `basisWeight`, `InitialBase`, `exists_initial_base`,
`initial_base_exchange`, `exists_initial_matroid` and `initial_base_shift`
use the actual Mathlib Matroid and `Matroid.ExchangeProperty`. Finiteness is of
the ambient type; the zeta construction subsequently restricts to M.E, so no
coordinates outside the ground set enter the series.

*Needs:* native finite matroids and basis exchange; supplied restrictions,
contractions, ranks and flats. Source: Jensen–Kutler–Usatine Definition 2.5
and Proposition 2.9; the flag/fan and weight-convention adapters are owned here.

### 1.2 Actual series and their coefficient bounds

Construct power series with coefficients in Z[q,q⁻¹]:

`Z_M(q,T)=Σ_(w∈N^E)χ_(M_w)(q) q^(-r-wt_M(w)) T^|w|`,
`Z_M^0(q,T)=Σ_(w∈Z_>0^E)χ_(M_w)(q) q^(-r-wt_M(w)) T^|w|`,
`Z̄_M(q,T)=Σ_(v∈Z^E/Z·1)χ̄_(M_v)(q) q^(-(r-1)-wt_M(v)) T^|v|`.

For each coefficient prove finiteness from the coordinate sum and nonnegativity
of the normalized representative. Construct the quotient normalization before
summing; wt is not intrinsically a function of an unnormalized quotient class.
Prove the global/local/reduced relationships of Proposition 3.3. No arbitrary
analytic convergence is required for these formal power series.

*Needs:* §1.1; supplied characteristic polynomial; Laurent coefficient rings,
formal power series and finite integer sums. These actual series constructions
are new targets; no opaque zeta-function variable is assumed in the native file.

## Layer 2: rationality, duality and specialization

### 2.1 Finite flag expansion

Let N(M) be all finite strict chains of nonminimal flats, including the empty
chain, N*(M) those containing E and N°(M) those omitting E. Construct the
loopless initial matroid for each flag and prove χ_(M_F) is divisible by
`(q-1)^|F|`; use reduced χ̄ for flags in N°(M).
With `A_F=(q-1)q^(-rk F)T^|F|/(1-q^(-rk F)T^|F|)`, prove

`Z_M=q^(-r)Σ_(F∈N(M)) [χ_(M_F)/(q-1)^|F|]∏_(F∈F)A_F`,
`Z_M^0=q^(-r)Σ_(F∈N*(M)) [χ_(M_F)/(q-1)^|F|]∏_(F∈F)A_F`,
`Z̄_M=q^(-(r-1))Σ_(F∈N°(M)) [χ̄_(M_F)/(q-1)^|F|]∏_(F∈F)A_F`.

The quotients in brackets are polynomials, proved before specialization. Denominator
series have constant term one. Identify their formal expansions with the actual
series of §1.2 using the unimodular flag cones, then deduce rationality in q,T.
Do not assume a geometric log resolution for nonrealizable matroids.

*Needs:* Layer 1, lattice flag combinatorics and finite geometric series.
Source: Jensen–Kutler–Usatine Theorem 3.1, with χ versus χ̄ distinguished.

### 2.2 Reduced functional equation

Construct the finite matroid Chow ring with generators for nonempty proper flats,
incomparability relations and equal coordinate linear sums. Prove its Hilbert
series equals the flag Poincaré polynomial used in the source, and establish the
needed Poincaré duality with top degree r−1. Compare this proper-flat
presentation with the source Definition 4.3 by eliminating its ground-set
generator x_E using the atom linear relations; source cohomological degree
2 is recorded as degree 1 in the Hilbert series. The Chow-ring construction and
duality require a source-specific proof; ordinary lattice reciprocity alone is
insufficient. Then prove

`Z̄_M(q⁻¹,T⁻¹)=q^(r-1)Z̄_M(q,T)`.

This identity is in the rational-function field, after §2.1. It is not an operation
of replacing T by T⁻¹ inside the original formal power-series ring. Realizability
is not imposed to import geometric Poincaré duality.

*Needs:* §2.1, constructed matroid Chow ring/Hilbert series and its duality.
Source: Jensen–Kutler–Usatine Theorem 1.6 and §4–§5, using the matroid
Poincaré-duality theorem. This ring and the required duality are owned here
unless a separately verified existing supplier is substituted.

### 2.3 Topological specialization and minor recurrence

On the rational series subalgebra generated by the A_F, construct the algebraic
specialization q→1, T=q^(-s), with
`(q-1)q^bT^a/(1-q^bT^a) ↦ 1/(a s-b)`.
Prove it is well-defined and define Z_M^top in Q(s). From §2.1 obtain

`Z_M^top(s)=Σ_(F∈N*(M)) [χ_(M_F)/(q-1)^|F|]_(q=1) ∏_(F∈F)1/(|F|s+rk F)`.

Prove equality of global and local specializations and the recurrence

`Z_M^top(s)=[χ̄_M(1)+Σ_(F proper nonminimal flat)χ̄_(M/F)(1) Z_(M|F)^top(s)]/(|E|s+r)`.

For loopless M prove regularity at s=0, `Z_M^top(0)=1` and
`(Z_M^top)'(0)=-|E|`. These are rational-function evaluation/derivative statements,
not numerical limits without removable-singularity proofs. Compare with van der
Veer's lattice definition only for the simple-matroid scope of the source.

*Needs:* §2.1, proved polynomial divisibility, Möbius identities of supplied
characteristic polynomials and rational differentiation. Source: Theorem 1.11,
Proposition 7.1, Corollary 7.2 and Theorem 1.10 of Jensen–Kutler–Usatine.

### Checks

For loopless rank-one U_(1,m), m≥1, check
`Z_M=(q-1)q⁻¹/(1-q⁻¹T^m)`, `Z̄_M=1`, and `Z_M^top=1/(1+m s)`.
Also check a looped matroid gives zero, constant weight shifts, Boolean matroids,
and a pair with equal characteristic polynomial but distinct zeta functions.
The zeta invariant does not classify matroids up to isomorphism.

## Sources and ownership

The arithmetic/combinatorial targets work for nonrealizable finite matroids.
Arrangement motives and wonderful-model comparisons are supplementary interpretations,
not dependencies of the zeta construction. Generic characteristic/Tutte, greedy,
incidence-Möbius and arrangement theorems remain with their existing owners.
The MobiusFunctionsOfLattices citation supplies optional lattice examples; no new
open-PR dependency is required by the core, which uses existing inversion APIs.

- D. Jensen, M. Kutler, J. Usatine, *The motivic zeta functions of a matroid*,
  [arXiv:1910.01291v1](https://arxiv.org/abs/1910.01291v1), Definitions 1.1, 2.5,
  Proposition 2.9, Theorems 1.6, 1.10–1.12, 3.1 and §7.
- The source's §4–§5 provides the explicit Chow-ring/Hilbert-series route;
  its matroid-duality input is not claimed already implemented in Lean.

Native initial-matroid statements use existing carriers. Zeta series, flag carriers,
Chow ring and specialization must be constructed before their full native statements
can be supplied. All sorry goals are unproved specifications.

Jin-Cheng Guu; the original sol 6.1-assisted roadmap campaign;
AI-assisted follow-up; the cited mathematical sources and textbook suppliers.
