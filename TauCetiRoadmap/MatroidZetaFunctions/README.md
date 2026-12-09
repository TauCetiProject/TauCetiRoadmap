# Roadmap: initial matroids, motivic zeta functions and finite flag formulas

Construct maximum-weight initial matroids and their generating functions; prove
finite rational expressions for global, local and reduced matroid zeta functions,
the reduced functional equation and topological specialization. All zeta targets
use a finite nonempty ground set, without a realizability assumption.

## Existing foundations and conventions

| Foundation | Existing owner consumed here |
| --- | --- |
| Bases, independence, exchange, restriction, contraction, duality, rank and flats | Mathlib Matroid API; MatroidOptimization |
| Tutte/rank generating polynomial, deletion–contraction, basis/independent-set counts | TuttePolynomialAndArrangements §§1.1–1.5 |
| Characteristic polynomial, lattice Möbius expression and broken circuits | TuttePolynomialAndArrangements §§2.1–2.2 |
| Weighted greedy/exchange and polyhedral optimization | MatroidOptimization |
| General incidence zeta/Möbius inversion and lattice examples | Mathlib `IncidenceAlgebra` and `IncidenceAlgebra.mu` |

These foundations supply the basic matroid and generating-function theory;
this roadmap adds the zeta-specific constructions and adapters. The motivic zeta below is different from incidence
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

Consume maximum-weight bases and their existence from MatroidOptimization
§1.1, and symmetric exchange from its §1.2. `InitialBase` is exactly that
supplier's `IsMaxWeightBase` for integer weights on a finite type;
`basisWeight` is its finite-sum specialization. They are repeated in the
Lean file because a roadmap’s declarations cannot be imported.
This roadmap owns the exchange theorem for the maximizing family, its
matroid M_w on the same ground set and constant-shift invariance.

Define the Bergman fan as `{w : M_w is loopless}`. For a flag F of
nonminimal flats let `σ_F=Σ_(F∈F) R_≥0·1_F` and define M_F to be
the common value of M_w for w in relint(σ_F), proving independence
of w first. This definition retains every element of E, including loops.
For **loopless M**, identify the supports of the flag fans with the
nonnegative Bergman fan and its minimum-zero boundary. For a flag
containing E prove
`M_F=⊕_(F∈F) M|F/predecessor_F(F)` on successive differences;
the first predecessor is ∅ in this loopless case. Adjoin E for flags
omitting E. Do not use this direct-sum formula to redefine M_F when
M has loops: every M_w then retains those loops.

`initial_base_exchange`, `exists_initial_matroid` and `initial_base_shift`
use Mathlib's actual Matroid and `Matroid.ExchangeProperty`. Finiteness
is of the ambient type; the zeta series subsequently uses only M.E.

*Needs:* MatroidOptimization §§1.1–1.2; native finite matroids,
restrictions, contractions, ranks and flats. Source: [JKU] Definitions
2.5–2.8, Theorem 2.7 and Proposition 2.9. The fan/flag adapters and
maximizing-family matroid construction are owned here.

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
initial matroid M_F of §1.1 for each flag. It is loopless when M is
loopless; when M has a loop, every M_F has a loop and both sides of
each formula below are zero. Prove χ_(M_F) is divisible by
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

For **loopless M**, construct the finite matroid Chow ring with generators for nonempty proper flats,
incomparability relations and equal coordinate linear sums. Prove its Hilbert
series equals the flag Poincaré polynomial of [JKU] Theorem 1.7, and establish the
needed Poincaré duality with top degree r−1, still for loopless M. Compare this proper-flat
presentation with the source Definition 4.3 by eliminating its ground-set
generator x_E using the atom linear relations; source cohomological degree
2 is recorded as degree 1 in the Hilbert series. The Chow-ring construction and
duality are proved here as follows. Use the monomial basis of [FY] §3
Corollary 1 for the maximal building set: monomials supported on nested
sets with `0<m(F)<rk(F)-rk(predecessor F)`. Prove its basis theorem
via the defining Gröbner relations, then follow [JKU] §4.1 to identify
the flag Hilbert series. For integral perfect pairings use [AHK] Theorem
6.19 with the full order filter; its rank parameter is rk(M)−1 here.
Construct the order-filter rings, pullback and Gysin maps, decomposition
and rank/filter induction of [AHK] §6. This owns the required ring,
basis and duality proofs, without requiring the later hard Lefschetz or
Hodge–Riemann theorems. Then prove

`Z̄_M(q⁻¹,T⁻¹)=q^(r-1)Z̄_M(q,T)`.

This identity is in the rational-function field, after §2.1. It is not an operation
of replacing T by T⁻¹ inside the original formal power-series ring. Realizability
is not imposed to import geometric Poincaré duality. If M has a loop,
the functional equation is separately the identity `0=0`; no Chow
Hilbert-series or perfect-pairing assertion is made for that case.

*Needs:* §2.1, constructed matroid Chow ring/Hilbert series and its duality.
Source: Jensen–Kutler–Usatine Theorem 1.6 and §4–§5, using the matroid
Poincaré-duality theorem [AHK] Theorem 6.19 and monomial basis [FY]
§3 Corollary 1. This roadmap proves these required inputs and their
presentation/degree adapters; geometric realizations are supplementary.

### 2.3 Topological specialization and minor recurrence

On the rational series subalgebra generated by the A_F, construct the algebraic
specialization q→1, T=q^(-s), with
`(q-1)q^bT^a/(1-q^bT^a) ↦ 1/(a s-b)`.
Prove it is well-defined by the following algebraic construction, and
define Z_M^top in Q(s). Put q=1+h and T=(1+h)^(-s) in
Q(s)((h)), using generalized binomial series. For a>0, the denominator
`1-(1+h)^(b-a s)` has leading term `(a s-b)h`, which is nonzero.
The localization universal property therefore gives a well-defined map
from the rational series algebra. Each displayed generator is regular
in h; taking its constant term gives `1/(a s-b)`. Prove the binomial
multiplication identities, regularity and independence from a rational
presentation before taking constant terms. This is an independent
construction of the arithmetic specialization quoted by [JKU] §7 from
[CLNS] Chapter 7 Proposition 3.1.4; the book is a secondary citation,
not an assumed formalization supplier. From §2.1 obtain

`Z_M^top(s)=Σ_(F∈N*(M)) [χ_(M_F)/(q-1)^|F|]_(q=1) ∏_(F∈F)1/(|F|s+rk F)`.

Prove equality of global and local specializations and the recurrence

`Z_M^top(s)=[χ̄_M(1)+Σ_(F proper nonminimal flat)χ̄_(M/F)(1) Z_(M|F)^top(s)]/(|E|s+r)`.

For loopless M, prove here the two characteristic-polynomial identities
χ̄_M(q)=[r]_q−Σ_(F nonempty proper flat)χ̄_(M/F)(q),
Σ_(F nonempty proper flat)|F|χ̄_(M/F)(q)=|E|[r−1]_q,
where [r]_q=1+q+⋯+q^(r−1) and [0]_q=0.
Derive the first from the flats formula of TuttePolynomialAndArrangements
§2.1 and Mathlib incidence Möbius inversion, and the second by summing the
same inversion identity over rank-one closures cl(e). This roadmap proves both.
Source: [JKU] Proposition 2.2 and Corollaries 2.3–2.4.
Use them to prove regularity at s=0, `Z_M^top(0)=1` and
`(Z_M^top)'(0)=-|E|`. These are rational-function evaluation/derivative statements,
not numerical limits without removable-singularity proofs. Compare with van der
Veer's lattice definition only for the simple-matroid scope of the source.

*Needs:* §2.1, proved polynomial divisibility; TuttePolynomialAndArrangements
§2.1 for the characteristic flats formula, Mathlib incidence Möbius inversion,
the two identities proved above, and rational differentiation. Source: Theorem 1.11,
Proposition 7.1, Corollary 7.2 and Theorem 1.10 of Jensen–Kutler–Usatine.

### Checks

For loopless rank-one U_(1,m), m≥1, check
`Z_M=(q-1)q⁻¹/(1-q⁻¹T^m)`, `Z̄_M=1`, and `Z_M^top=1/(1+m s)`.
For `U_(1,1) ⊕ loop` on {e,l}, every M_w and M_F retains l, so
all characteristic coefficients and zeta functions are zero. Deleting l
inside the flag decomposition would incorrectly give a nonzero answer.
A constant shift c preserves M_w and changes wt by c r. For `U_(2,2)`,
check `Z_M=((q−1)q⁻¹/(1−q⁻¹T))²`,
`Z̄_M=q⁻¹(q−1)(1+q⁻¹T)/(1−q⁻¹T)` and
`Z_M^top=1/(s+1)²`. For `U_(2,3)`, check
`Z_M^top=(2−s)/((s+1)(3s+2))`, with value 1 and derivative −3
at zero. The distinct-zeta/equal-characteristic example is [JKU] §8.
The zeta invariant does not classify matroids up to isomorphism.

## Sources and ownership

The arithmetic/combinatorial targets work for nonrealizable finite matroids.
Arrangement motives and wonderful-model comparisons are supplementary interpretations,
not dependencies of the zeta construction. Generic characteristic/Tutte, greedy,
incidence-Möbius and arrangement theorems remain with their existing owners.

- [JKU] D. Jensen, M. Kutler, J. Usatine, *The motivic zeta functions of a matroid*,
  [arXiv:1910.01291v1](https://arxiv.org/abs/1910.01291v1), Definitions 1.1, 2.5–2.8,
  Theorem 2.7 and Proposition 2.9, Theorems 1.6, 1.10–1.12, 3.1 and §7.
  All locators refer to v1. The published JLMS version has DOI
  10.1112/jlms.12386; its theorem numbering has not been checked.
- [AHK] K. Adiprasito, J. Huh, E. Katz, *Hodge theory for combinatorial
  geometries*, Annals of Mathematics 188 (2018), 381–452;
  [arXiv:1511.02888v2](https://arxiv.org/abs/1511.02888v2), §6,
  Theorem 6.19 (integral Poincaré duality), proved with Theorem 6.18
  through Lemmas 6.20–6.21 (the latter gives the injectivity/independence step).
- [FY] E. M. Feichtner, S. Yuzvinsky, *Chow rings of toric varieties
  defined by atomic lattices*, Inventiones Mathematicae 155 (2004),
  515–536; [arXiv:math/0305142v2](https://arxiv.org/abs/math/0305142v2),
  §3 Corollary 1 (integral monomial basis).
- [CLNS] A. Chambert-Loir, J. Nicaise, J. Sebag, *Motivic Integration*,
  Progress in Mathematics 325, Birkhäuser 2018, Chapter 7 Proposition
  3.1.4, cited through [JKU] §7 for the specialization morphism.
  Section 2.3 gives its independent formal-series construction.

## Construction interfaces

The native initial-matroid signatures use existing carriers and repeat
only the maximum-weight predicate needed from MatroidOptimization.
The matroid M_w needs its exchange theorem before its definition; the
pinned libraries have no matroid characteristic polynomial. Flag cones,
localized zeta series, Chow rings and specialization carriers must be
constructed before their full native statements. All goals marked
`sorry` are unproved specifications.

## Authorship and sources

Authorship: Jin-Cheng Guu, with sol 6.1 assistance for the original roadmap
campaign. Mathematical sources: the articles and explicitly qualified
textbook citation above.
