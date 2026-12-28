# Roadmap: combinatorial Kazhdan–Lusztig polynomials of matroids

Construct the integer Kazhdan–Lusztig polynomial of a finite loopless
matroid from its lattice of flats and characteristic polynomials. Prove
existence, uniqueness, direct-sum and interval comparisons, then give
the inverse matroid K–L family, coefficient recurrences and formal
generating functions for uniform and braid matroids. Elias–Proudfoot–
Wakefield (EPW), §2 supplies P and the recurrences and generating
functions. BHMPW, printed p.5 and Remark 1.16, supplies the inverse-family
comparison. The polynomial of a braid matroid is its matroid
invariant; it does not identify the Coxeter K–L polynomials of the
symmetric group.

**Authorship and sources.** Jin-Cheng Guu (@jcguu95) selected the scope,
continuing the sol 6.1-assisted roadmap project. Codex assisted drafting
and source review. The mathematics comes from the cited public papers
and Stanley's textbook.

## Inputs, conventions and ownership

| Input | Supplier |
| --- | --- |
| Finite matroids, flat predicate/closure, ranks, restriction, contraction and direct sum | Mathlib Matroid API |
| Ranked upper-semimodular flat lattice, interval minors and simplification comparison | §0.1 here, using Mathlib IsFlat/closure |
| Integer characteristic polynomials and minor identities | TuttePolynomialAndArrangements §2.1 |
| Incidence algebra, integer Möbius function, interval/product invariance and Rota sign | Mathlib incidence algebra; MobiusFunctionsOfLattices §1 and §2.3, after §0.1 establishes its lattice hypotheses |
| Cycle matroids of finite simple graphs and rank/component identity | TuttePolynomialAndArrangements §4.1; §3.3 here owns the complete-graph flat/partition and characteristic-product comparisons |
| Set partitions, block multiplicities, binomial and Stirling numbers | Mathlib finite combinatorics and Stanley, EC1 |
| Polynomial and formal power-series coefficient operations | Mathlib Polynomial, LaurentPolynomial and PowerSeries |

Fix a loopless matroid M on a finite ground set E, with rank d. Its flats
form a finite ranked lattice L(M) with bottom ∅ and top E. For F≤G use
the interval minor `(M|G)/F`, with rank `rk G−rk F`, and prove its flat
lattice is the same ranked interval [F,G]. The minors at a flat remain
loopless. A nonempty loopless rank-zero matroid is not an input case.

EPW's names differ from the usual matroid operations: its localization
`M_F` means restriction `M|F`; its restriction `M^F` means contraction
`M/F`. Transport these actual operations and their ground sets explicitly.
Write `χ_M(t)=Σ_F μ(∅,F)t^(d−rk F)` with the supplier's normalization.

For a polynomial A of degree at most d, use Mathlib `Polynomial.reflect d`
for `rev_d A`, with coefficient
`[t^i]rev_d A=[t^(d−i)]A` for 0≤i≤d and zero above d. The shorthand
`t^d A(t⁻¹)` denotes this reversal, or its Laurent-polynomial image;
it is not substitution of an inverse into the ordinary polynomial ring.
Use coefficient inequalities `2i<d` for the strict half-degree bound.

This roadmap owns the matroid K–L polynomial, its interval-minor
comparison, inverse family and the stated combinatorial recurrences. Generic incidence,
characteristic-polynomial and matroid constructions retain their owners;
the flat-lattice/simplification and uniform-characteristic comparisons
required here are the targets of §§0.1 and 3.1.
KazhdanLusztigCombinatorics retains the Coxeter R/K–L families and Hecke
algebra comparisons. MatroidHodgeTheory retains its Chow-ring Hodge
theorems and characteristic-coefficient log-concavity.

## Layer 0: flat-lattice and simplification interfaces

### 0.1 The actual ranked flat lattice

For every finite matroid M, construct the subtype of sets F satisfying
`M.IsFlat F`, ordered by inclusion. Reuse `M.subtypeClosure` and the
generic fixed-point lattice of its closure operator on subsets of M.E,
and identify those fixed points with this flat subtype. Its meet is
intersection, its join is
`M.closure (F∪G)`, bottom is `M.closure ∅` and top is M.E. Prove that this
is a finite lattice, graded by `rk F=(M.eRk F).toNat`, with strict inclusion
of flats strictly increasing rank and covers increasing rank by one.
Prove upper semimodularity from the matroid rank inequality. Supply its
locally finite order; the characteristic-polynomial comparison is consumed
after this lattice construction in §1.1. When M is loopless the bottom is ∅.
These are constructions on the actual flat predicate, not assumed lattice
instances. They supply the hypotheses of MobiusFunctionsOfLattices §2.3.

For F≤G, construct the rank-preserving order isomorphism between [F,G]
and the flat lattice of `(M↾G)／F`; compare nested minor maps and their
actual ground sets. For direct sums, construct the product flat-lattice
isomorphism and additive rank comparison for arbitrary subsets of the two ground sets. A contraction by a flat is
loopless on its resulting ground set; restrictions of loopless matroids
remain loopless. Retain empty ground and rank-zero intervals.

Define parallelism on nonloop ground elements here by `e∥f ↔ e∈M.closure {f}`. Prove symmetry and the equivalence-class laws on those nonloops.
Construct a simplification by removing loops and choosing one representative
from each nonloop parallel class, then restricting to that ground subset.
Prove it is simple and its flat lattice is rank-preservingly isomorphic to
L(M): the forward map intersects a flat with the selected representatives,
and the inverse takes closure in M. Different choices give equivalent flat
lattices. Apply K–L invariance only to loopless M and its loopless
simplification, or state explicitly how loops are handled; the unconstrained
values of a total P family on looped matroids are not uniqueness targets.

*Needs:* Mathlib `Matroid.IsFlat`, `Matroid.closure`, finite rank, restriction,
contraction; the parallel relation and simplification are constructed here;
generic finite order/GradeOrder/incidence APIs;
The lattice construction uses the closure/rank APIs independently of
characteristic polynomials. TuttePolynomialAndArrangements §2.1 supplies
the Whitney/flat formula only after these comparisons.
The particular flat lattice, minor/simplification and rank comparisons
are owned here, before the cancellation and K–L recursion.

## Layer 1: construction and uniqueness

### 1.1 The characteristic-polynomial cancellation

For positive-rank M prove

`Σ_F rev_(rk F)(χ_(M|F)) · χ_(M/F)=0`.

Expand both characteristic polynomials on the same flat intervals,
reorder the finite sum over A≤F≤B and apply the Möbius inverse identity
on [A,B]. The remaining sum is `t^d Σ_A μ(∅,A)=0`. For rank zero,
the corresponding sum is 1. All ranks and exponents are those of the
actual interval minors. Source: EPW Lemma 2.1, printed p. 5.

*Needs:* §0.1’s actual interval/minor flat lattice; TuttePolynomialAndArrangements §2.1; integer Möbius left/right cancellation.

### 1.2 The integer polynomial

Construct a family `P_M∈ℤ[t]` satisfying the following conditions on every
finite loopless M; prove its values are unique on loopless matroids:

- At rank zero, `P_M=1`.
- At positive rank d, `[t^i]P_M=0` whenever `2i≥d`.
- `rev_d P_M=Σ_F χ_(M|F)P_(M/F)`.

Induct on rank; every nonempty flat gives a lower-rank contraction.
Put `R_M=Σ_(F≠∅) χ_(M|F)P_(M/F)`. Prove `deg R_M≤d` and
`rev_d R_M=−R_M` by the induction hypotheses, the interval-minor
comparison and 1.1. Define the coefficients of P_M by
`[t^i]P_M=−[t^i]R_M` for `2i<d`, and zero otherwise. Check all
coefficients of `rev_d P_M−P_M=R_M`; when d is even, its middle
coefficient vanishes by torsion-freeness of ℤ. Disjoint lower and upper
degree supports give uniqueness. This constructs integer coefficients
without a positivity hypothesis or division by two.

Prove invariance under ranked flat-lattice isomorphisms, hence under
matroid isomorphism and simplification. Apply the same construction to
every interval minor and compare nested restriction/contraction maps.
Source: EPW Theorem 2.2 and its proof, printed p. 6; the invariance and
interval comparisons are derived targets using that uniqueness.

The acceptance module defines `charPoly` by the supplied Whitney finite sum
and `IsKL` by rank-zero normalization, strict half-degree support and the
same flat restriction/contraction reflection identity. It states
`exists_isKL` and `isKL_unique`; the latter compares values only at loopless
M. Apply TuttePolynomialAndArrangements §2.1’s Whitney-to-flat theorem
on the actual flat lattice and minor intervals constructed in §0.1 before
identifying this predicate with the displayed recursion. The characteristic
comparison retains that supplier; the lattice/minor dictionary is owned here.
*Needs:* §0.1, §1.1, TuttePolynomialAndArrangements §2.1 and Mathlib
`Polynomial.reflect`, finite flat sets, restriction/contraction and rank.

## Layer 2: products and basic coefficients

### 2.1 Direct sums and Boolean matroids

First prove `χ_(M₁⊕M₂)=χ_M₁χ_M₂` here from the Whitney finite-subset
formula of TuttePolynomialAndArrangements §2.1 and §0.1's additive rank
comparison: every subset of the sum ground set uniquely splits into subsets
of the two factors, so both the sign and the rank-complement exponent add
and the finite sum factorizes. Retain loops, empty grounds and rank-zero
factors in this characteristic identity. The native `charPoly_sum` target
states it on the actual `Matroid.sum` and supplied Whitney interface.

Then prove `P_(M₁⊕M₂)=P_M₁P_M₂` for loopless factors using the actual
product of flat lattices, this characteristic identity, lower-rank recursion
and uniqueness.
Retain rank-zero factors and the empty direct sum. Compute the single-element
rank-one polynomial directly from 1.2, then deduce `P_M=1` for Boolean
matroids.
Source: EPW Proposition 2.7 and Corollary 2.10, printed pp.7–8.

*Needs:* §0.1’s product flat lattice and additive rank comparison, §1.2’s uniqueness and TuttePolynomialAndArrangements §2.1’s Whitney formula; the characteristic product is proved here, retaining loops and empty/rank-zero factors.

### 2.2 Constant and linear terms

Prove `[t^0]P_M=1`, hence `P_M=1` at ranks at most two. For d≥1 let W_(i,j) count flat pairs F≤G of ranks
i,j. Prove `[t^1]P_M=W_(0,d−1)−W_(0,1)` by the defining recursion,
with the rank-one and rank-two boundary counts checked explicitly.
At rank zero the linear coefficient is zero. Define `w_(0,2)=Σ_(rk F=2)μ(∅,F)`. For d≥3 prove

`[t²]P_M=w_(0,2)−W_(1,d−1)+W_(0,d−2)−W_(d−3,d−2)+W_(d−3,d−1)`.

At d≤4 the quadratic coefficient vanishes by the strict half-degree bound;
at ranks three/four the displayed flat-count expression must therefore
vanish as well. At d=0,1,2 use that zero coefficient directly. All other
coefficients are determined by §1.2's coefficientwise recursion, with its
explicit range `2i<d`; no unstated higher-coefficient formula is assumed.
Source: EPW Propositions 2.11–2.12 and 2.16, printed pp. 8–10.

*Needs:* §1.2’s coefficient recursion and §0.1’s ranked flat-pair counts.

### 2.3 The inverse matroid K–L family

On the same finite ranked flat lattice set
`f(F,G)=P_((M|G)/F)` for F≤G, with diagonal 1. Let `B=f−δ` in the
integer polynomial incidence algebra. For every interval [F,G], prove
`B^{*m}(F,G)=0` when `m>rkG−rkF`, since each contributing chain has m
strict rank-increasing edges. Construct `J=f⁻¹=Σ_m(−1)^m B^{*m}` by
finite intervalwise telescoping, and prove both convolution inverses.
Generic incidence inversion retains its supplier.

Define `Q(F,G)=(−1)^(rkG−rkF)J(F,G)` and `Q_M=Q(∅,E)`. For F<G prove

`Q(F,G)=Σ_(F=F₀<⋯<Fₘ=G)(−1)^(rkG−rkF+m) ∏ᵢ P_((M|Fᵢ)/Fᵢ₋₁)`.

The rank sign is multiplicative, so both signed convolution identities
characterize Q. Prove integer coefficients, ranked-interval invariance,
and the strict coefficient bound `2n≥rkG−rkF ⇒ [t^n]Q(F,G)=0` for F<G.
For each strict chain the product has `2n≤rkG−rkF−m`; handle zero products
and cancellations coefficientwise. At equal endpoints Q=1.

With `κ(F,G)=χ_((M|G)/F)`, prove reversal is a convolution automorphism
on the degree-bounded incidence algebra. From `bar f=κ*f` and
`bar κ*κ=δ`, use inverse uniqueness to obtain `bar J=J*bar κ` and
`bar Q=Q*ε(bar κ)`, where ε is the multiplicative rank sign. This gives

`(−t)^d Q_M(t⁻¹)=Σ_F (−1)^rkF Q_(M|F)(t) t^(d−rkF) χ_(M/F)(t⁻¹)`.

Each t⁻¹ expression means polynomial reversal or its Laurent image.
Prove this rank-zero/strict-half-degree/reciprocity characterization is
unique by rank induction on proper-flat restrictions. It identifies the
same inverse family as BHMPW's Remark 1.16 and its displayed definition,
without importing a separate unspecified computation or positivity premise.

At t=0 prove `Q(F,G)(0)=(−1)^(rkG−rkF)μ(F,G)`. Matroid flat lattices
need not be Eulerian, so this constant need not be 1: `U_(2,3)` has
`P=1`, `Q=2`; `U_(3,4)` has `P=1+2t`, `Q=3+2t`. Rota's sign theorem in MobiusFunctionsOfLattices §2.3, using §0.1's
upper-semimodular ranked lattice, supplies nonnegativity of the constant term. Prove direct-sum
multiplicativity from the product flat lattice and incidence inverse;
Boolean and rank-zero matroids have Q=1. These do not assert all
coefficients are nonnegative. Such positivity uses additional IH/Rouquier
input, while Coxeter inverse K–L polynomials are outside this roadmap.

*Needs:* §1.2's actual interval EPW family, §2.1's product lattice and
integer incidence/Möbius suppliers and MobiusFunctionsOfLattices §2.3;
no IH-positivity backedge.
*Sources:* BHMPW arXiv:2010.06088v2, printed p. 5 and Remark 1.16, pp. 12–13.
Finite inversion, coefficient bounds and the reciprocity adapter are
explicit derived targets. BHMPW credits [GX20] for the three-condition
characterization; its use here is through the stated BHMPW comparison.

## Layer 3: uniform and braid matroids

### 3.1 Uniform coefficient recursion

For m≥0 and d≥1 define `U_(d,m+d)` on an (m+d)-element ground set,
with independent sets exactly the subsets of cardinality at most d.
Construct this matroid and prove its flat, rank and minor comparisons here;
write its polynomial as P_(m,d).
Proper flats of rank k<d are k-element sets; their restriction is Boolean
and their contraction is `U_(d−k,m+d−k)`. Use these actual minors and
the following uniform characteristic-polynomial target in §1.2:

`χ_(U_(d,m+d))(t)=Σ_(0≤i<d)(−1)^i binom(m+d,i)(t^(d−i)−1)`.

Prove this formula from the actual uniform flats and Whitney/flat
characteristic formula, for d≥1 and m≥0. The rank-zero loopless case has
empty ground and χ=1; a rank-zero uniform matroid on positive ground has
loops and Whitney χ=0, so it is outside this displayed formula.

For coefficients `c_(m,d)^i=[t^i]P_(m,d)` with `2i<d`, derive

`c_(m,d)^i = (−1)^i binom(m+d,i)`

`  + Σ_(0≤j<i) Σ_(2j+1≤k≤i+j)`

`      (−1)^(i+j+k) multinom(m+d; m+k,i+j−k,d−i−j) c_(m,k)^j`.

All indices of the inner coefficient have k>2j; invalid multinomial
parts contribute zero. Outside `2i<d`, set the coefficient to zero
by 1.2, rather than apply this displayed low-degree formula. In particular
P_(m,1)=P_(m,2)=1. For d≥3 its linear coefficient is
`binom(m+d,m+1)−(m+d)`. The source's Proposition 2.19 prints an
unrestricted index statement; the formula here retains the
half-degree range. For example, m=d=i=1 is outside that range: P_(1,1)
has linear coefficient zero, while that formula's unrestricted right side
is −1. This is the printed source's missing range condition.
Source: EPW Proposition 2.19 and Corollary 2.20, printed pp.11–12;
the range-qualified formula is derived from 1.2's uniform-flat recursion.

*Needs:* The uniform carrier/flat/minor constructions here; §§0.1, 1.2 and 2.1; TuttePolynomialAndArrangements §2.1; finite binomial/multinomial identities.

### 3.2 Uniform generating function

For fixed m≥0 put `Φ_m(t,u)=Σ_(d≥1)P_(m,d)(t)u^d`. In
`ℤ[t,t⁻¹][[u]]` prove

`Φ_m(t⁻¹,tu) = (tu−u)/((1−tu+u)(1+u)^m)`

`  + (1−tu+u)^(−m−1) Φ_m(t,u/(1−tu+u))`.

Every inverted u-series has constant coefficient 1, and the substituted
u-series has constant coefficient zero. Prove coefficientwise finite
reindexing and the binomial-series identity. This is a formal identity;
no analytic convergence is required. Starting at d=1 avoids introducing
the looped uniform matroid `U_(0,m)` when m>0.
Source: EPW Proposition 2.21, printed pp.12–13.

*Needs:* §3.1’s recursion; PowerSeries unit inverses, zero-constant substitution and binomial-series identities.

### 3.3 Braid matroids and set-partition series

For n≥1 let K_n be the complete simple graph on an n-element vertex set.
Define M_n as its cycle matroid supplied by TuttePolynomialAndArrangements
§4.1, with rank n−1, and put P_n=P_(M_n). Construct the order isomorphism
from its actual flats to set partitions of the vertex set, with
`rk F=n−numberOfBlocks(F)`. Prove the characteristic-polynomial target

`χ_(M_n)(t)=∏_(1≤j≤n−1)(t−j)`.

Use TuttePolynomialAndArrangements §2.1’s characteristic formula on these
actual partition flats. For n=1 the edge ground is empty and χ=P=1.
For block-size partition λ of n, prove the restriction is the direct sum
of the M_(λ_i) and the contraction simplifies to M_(ℓ(λ)). Prove the
restriction’s characteristic product
`∏_i∏_(1≤j<λ_i)(t−j)=∏_(1≤j<λ₁)(t−j)^(λ^T_(j+1))`.
The block multiplicity m(λ) counts actual set partitions of that type. Deduce

`t^(n−1)P_n(t⁻¹) = Σ_(λ⊢n) m(λ) P_(ℓ(λ))(t)`

`  · ∏_(1≤j<λ₁)(t−j)^(λ^T_(j+1))`.

Set `Ψ(t,u)=Σ_(n≥1)P_n(t)u^(n−1)`. For a nonempty integer partition ν,
let ν̃ add one to each part, let ν^T be its transpose, and let m(ν̃) count
set partitions of the corresponding type. In `ℤ[t,t⁻¹][[u]]` prove

`Ψ(t⁻¹,tu)=Ψ(t,u)+Σ_(ν≠∅)m(ν̃)u^(|ν̃|−1)`

`  ·∏_(1≤j≤ν₁)(t−j)^(ν^T_j) ·D_u^(|ν̃|)(u^(|ν|+1)Ψ(t,u))`.

Here D_u^k is the Hasse derivative, given coefficientwise by binomial
coefficients; it does not divide in ℤ. The empty auxiliary partition
contributes Ψ(t,u), by cancellation of its formal u⁻¹u factor. The
nonempty sum has nonnegative u powers, and only finitely many partitions
contribute to each coefficient. Prove the identity by the finite braid
recurrences, with exact derivative/substitution conventions. Auxiliary
P_0=0 is a summation convention, not the polynomial of a rank-zero matroid.

For `0≤i≤j≤n−1` prove `W_(i,j)=S(n,n−i)S(n−i,n−j)` by counting a set
partition into n−i blocks and then its coarsening into n−j blocks. Derive
`[t]P_n=S(n,2)−S(n,n−1)` for n≥2, with n=1 coefficient zero.
These are the actual Whitney/Stirling comparisons used by the recurrence.
Source: EPW §2.5, Lemma 2.23, Corollary 2.24 and Proposition 2.27,
printed pp.13–15, with 1.2's simplification invariance proved first.

*Needs:* TuttePolynomialAndArrangements §§4.1 and 2.1; the partition-flat/characteristic-product targets here; §§0.1, 1.2 and 2.1; finite Stirling and Hasse identities.

## Required identities and dependencies

Prove the actual minor/flat isomorphisms, Möbius
cancellation, full integer recursion and degree condition, uniqueness,
and each product/coefficient/formal-series identity on its stated range.
Check empty ground set, rank one/two, Boolean matroids, parallel elements
and contraction followed by simplification. Exact small controls include
`P_(U_(3,4))=1+2t`, `P_(U_(4,5))=1+5t` and `P_(M₄)=1+t`.
Finite computations are controls, not proofs of the general targets.

The dependency order is the supplied matroid/minor/characteristic and
incidence interfaces → Layer 0 (§0.1) → 1.1 → 1.2 → Layer 2 → Layer 3. The generating
functions consume the actual recursively constructed polynomials.
Suggested.lean gives the concrete Whitney characteristic polynomial,
the loopless IsKL and IsInvKL conditions and their existence/uniqueness
targets (`exists_isKL`, `isKL_unique`, `exists_isInvKL` and
`isInvKL_unique`), plus `isKL_sum` for the type-sum `M.sum N`, with
families on all three ambient types. The same-ambient `disjointSum`
requires an explicit disjoint-ground hypothesis and its transport. The incidence-inverse construction still needs §0.1's
ordered locally finite flat carrier; the three-condition characterization
does not assume that order instance. Section 3.3 consumes the cycle
matroid from TuttePolynomialAndArrangements §4.1 and owns its actual
partition-flat and characteristic-product comparisons. The general coefficient-positivity and geometric
interpretation results have their own hypotheses and proof prerequisites;
they are not consequences of the integer recursion above.

## References

- B. Elias, N. Proudfoot and M. Wakefield, *The Kazhdan–Lusztig polynomial
  of a matroid*, [arXiv:1412.7408v2](https://arxiv.org/abs/1412.7408v2),
  dated 5 May 2016, §2, printed pp.5–15. The specified results use the
  finite loopless scope and the original minor notation translated above.
- T. Braden, J. Huh, J. P. Matherne, N. Proudfoot and B. Wang,
  *Singular Hodge theory for combinatorial geometries*,
  [arXiv:2010.06088v2](https://arxiv.org/abs/2010.06088v2), printed p. 5
  and Remark 1.16, pp. 12–13, for the inverse-family characterization.
- [GX20] A. L. L. Gao and M. H. Y. Xie, *The inverse Kazhdan–Lusztig
  polynomial of a matroid*,
  [arXiv:2007.15349](https://arxiv.org/abs/2007.15349), 2020, cited by
  BHMPW for that characterization.
  The comparison above uses BHMPW's statement and the explicit incidence
  derivation, rather than an additional result from the original GX20 paper.
- R. P. Stanley, *Enumerative Combinatorics*, volume 1, second edition,
  Chapter 3, for finite ranked posets, incidence/Möbius inversion and
  partition-lattice counting. Generic results are consumed from their
  existing roadmap and Mathlib suppliers.
