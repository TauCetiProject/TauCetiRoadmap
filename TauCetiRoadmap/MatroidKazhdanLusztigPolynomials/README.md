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
and source review. The mathematics comes from the cited public paper
and Stanley's textbook.

## Inputs, conventions and ownership

| Input | Supplier |
| --- | --- |
| Finite matroids, flats, ranks, restriction, contraction, simplification and direct sum | Mathlib Matroid API and MatroidOptimization |
| Integer characteristic polynomials and minor identities | TuttePolynomialAndArrangements §§2.1–2.2 |
| Incidence algebra, integer Möbius function, interval/product invariance | Mathlib incidence algebra and MobiusFunctionsOfLattices §1 |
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

For a polynomial A of degree at most d, let `rev_d A` have coefficient
`[t^i]rev_d A=[t^(d−i)]A` for 0≤i≤d and zero above d. The shorthand
`t^d A(t⁻¹)` denotes this reversal, or its Laurent-polynomial image;
it is not substitution of an inverse into the ordinary polynomial ring.
Use coefficient inequalities `2i<d` for the strict half-degree bound.

This roadmap owns the matroid K–L polynomial, its interval-minor
comparison, inverse family and the stated combinatorial recurrences. Generic incidence,
characteristic-polynomial and matroid constructions retain their owners.
KazhdanLusztigCombinatorics retains the Coxeter R/K–L families and Hecke
algebra comparisons. MatroidHodgeTheory retains its Chow-ring Hodge
theorems and characteristic-coefficient log-concavity.

## Layer 1: construction and uniqueness

### 1.1 The characteristic-polynomial cancellation

For positive-rank M prove

`Σ_F rev_(rk F)(χ_(M|F)) · χ_(M/F)=0`.

Expand both characteristic polynomials on the same flat intervals,
reorder the finite sum over A≤F≤B and apply the Möbius inverse identity
on [A,B]. The remaining sum is `t^d Σ_A μ(∅,A)=0`. For rank zero,
the corresponding sum is 1. All ranks and exponents are those of the
actual interval minors. Source: EPW Lemma 2.1, printed pp.5–6.

### 1.2 The integer polynomial

Construct a unique family `P_M∈ℤ[t]` satisfying:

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
Source: EPW Theorem 2.2 and its proof, printed p.6; the invariance and
interval comparisons are derived targets using that uniqueness.

## Layer 2: products and basic coefficients

### 2.1 Direct sums and Boolean matroids

Prove `P_(M₁⊕M₂)=P_M₁P_M₂` using the actual product of flat lattices,
product characteristic polynomial, lower-rank recursion and uniqueness.
Retain rank-zero factors and the empty direct sum. Compute the single-element
rank-one polynomial directly from 1.2, then deduce `P_M=1` for Boolean
matroids.
Source: EPW Proposition 2.7 and Corollary 2.10, printed pp.7–8.

### 2.2 Constant and linear terms

Prove `[t^0]P_M=1`, hence `P_M=1` at ranks at most two. For d≥1 let W_(i,j) count flat pairs F≤G of ranks
i,j. Prove `[t^1]P_M=W_(0,d−1)−W_(0,1)` by the defining recursion,
with the rank-one and rank-two boundary counts checked explicitly.
At rank zero the linear coefficient is zero. Use the same interval
counts to derive higher coefficients recursively; each accepted formula
must retain its index/rank range. These are integer coefficient statements.
Source: EPW Propositions 2.11–2.12, printed pp.8–9.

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
same inverse family as BHMPW's Remark1.16 and its displayed definition,
without importing a separate unspecified computation or positivity premise.

At t=0 prove `Q(F,G)(0)=(−1)^(rkG−rkF)μ(F,G)`. Matroid flat lattices
need not be Eulerian, so this constant need not be 1: `U_(2,3)` has
`P=1`, `Q=2`; `U_(3,4)` has `P=1+2t`, `Q=3+2t`. Rota's sign theorem
supplies nonnegativity of the constant term. Prove direct-sum
multiplicativity from the product flat lattice and incidence inverse;
Boolean and rank-zero matroids have Q=1. These do not assert all
coefficients are nonnegative. Such positivity uses additional IH/Rouquier
input, while Coxeter inverse K–L has its own Bruhat/Eulerian supplier.

*Needs:* §1.2's actual interval EPW family, §2.1's product lattice and
integer incidence/Möbius suppliers; no IH-positivity backedge.
*Sources:* BHMPW arXiv:2010.06088v2, printed p.5 and Remark1.16 pp.12–13.
Finite inversion, coefficient bounds and the reciprocity adapter are
explicit derived targets. GX20's original proof is not newly qualified.

## Layer 3: uniform and braid matroids

### 3.1 Uniform coefficient recursion

For m≥0 and d≥1 take `U_(d,m+d)` and write its polynomial as P_(m,d).
Proper flats of rank k<d are k-element sets; their restriction is Boolean
and their contraction is `U_(d−k,m+d−k)`. Use these actual minors and
the supplied uniform characteristic polynomial in 1.2.

For coefficients `c_(m,d)^i=[t^i]P_(m,d)` with `2i<d`, derive

`c_(m,d)^i = (−1)^i binom(m+d,i)`

`  + Σ_(0≤j<i) Σ_(2j+1≤k≤i+j)`

`      (−1)^(i+j+k) multinom(m+d; m+k,i+j−k,d−i−j) c_(m,k)^j`.

All indices of the inner coefficient have k>2j; invalid multinomial
parts contribute zero. Outside `2i<d`, set the coefficient to zero
by 1.2, rather than apply this displayed low-degree formula. In particular
P_(m,1)=P_(m,2)=1. For d≥3 its linear coefficient is
`binom(m+d,m+1)−(m+d)`. The source's Proposition 2.19 prints an
unrestricted index statement; the accepted target here includes the
half-degree range. For example, m=d=i=1 is outside that range: P_(1,1)
has linear coefficient zero, while that formula's unrestricted right side
is −1. No corrected source edition is asserted.
Source: EPW Proposition 2.19 and Corollary 2.20, printed pp.11–12;
the range-qualified formula is derived from 1.2's uniform-flat recursion.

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

### 3.3 Braid matroids and set-partition series

For n≥1 let M_n be the graphic matroid of K_n, of rank n−1, and put
P_n=P_(M_n). Its flat lattice is the set-partition lattice. For block-size
partition λ of n, prove the restriction is the direct sum of the M_(λ_i)
and the contraction simplifies to M_(ℓ(λ)). The block multiplicity m(λ)
counts actual set partitions of that type. Deduce

`t^(n−1)P_n(t⁻¹) = Σ_(λ⊢n) m(λ) P_(ℓ(λ))(t)`

`  · ∏_(1≤j<λ₁)(t−j)^(λ^T_(j+1))`.

Prove the corresponding formal generating-function identity for
`Ψ(t,u)=Σ_(n≥1)P_n(t)u^(n−1)` by summing these finite recurrences.
Compare it with EPW Proposition 2.27's divided-derivative expression:
interpret `∂_u^k/k!` as the Hasse derivative, handle the empty auxiliary
partition term as Ψ, and prove only finitely many other partitions
contribute to each u-coefficient. The auxiliary P_0=0 in that expression
is a summation convention, not the K–L polynomial of a rank-zero matroid.
Also derive the linear coefficient `S(n,2)−S(n,n−1)` and the stated
Whitney-number/Stirling comparisons on their valid ranges.
Source: EPW §2.5, Lemma 2.23, Corollary 2.24 and Proposition 2.27,
printed pp.13–15, with 1.2's simplification invariance proved first.

## Acceptance and dependencies

Acceptance requires the actual minor/flat isomorphisms, Möbius
cancellation, full integer recursion and degree condition, uniqueness,
and each product/coefficient/formal-series identity on its stated range.
Check empty ground set, rank one/two, Boolean matroids, parallel elements
and contraction followed by simplification. Exact small controls include
`P_(U_(3,4))=1+2t`, `P_(U_(4,5))=1+5t` and `P_(M₄)=1+t`.
Finite computations are controls, not proofs of the general targets.

The dependency order is the supplied matroid/minor/characteristic and
incidence interfaces → 1.1 → 1.2 → Layer 2 → Layer 3. The generating
functions consume the actual recursively constructed polynomials.
No native implementation or Lean verification is included in this
prose-only roadmap. The general coefficient-positivity and geometric
interpretation results have their own hypotheses and proof prerequisites;
they are not consequences of the integer recursion above.

## References

- B. Elias, N. Proudfoot and M. Wakefield, *The Kazhdan–Lusztig polynomial
  of a matroid*, [arXiv:1412.7408v2](https://arxiv.org/abs/1412.7408v2),
  dated 5 May 2016, §2, printed pp.5–15. The specified results use the
  finite loopless scope and the original minor notation translated above.
- R. P. Stanley, *Enumerative Combinatorics*, volume 1, second edition,
  Chapter 3, for finite ranked posets, incidence/Möbius inversion and
  partition-lattice counting. Generic results are consumed from their
  existing roadmap and Mathlib suppliers.
