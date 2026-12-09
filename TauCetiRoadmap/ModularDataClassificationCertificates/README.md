# Roadmap: low-rank modular-data classification

**Summary.** Prove numerical Verlinde associativity, the twelve linear
SL₂(ℤ) lifts and their level/Galois restrictions, the integral squared-Egyptian-
fraction reduction, and classification by simultaneous relabeling. Concrete
classification targets are rank one, the eight rank-two raw data below, and
the rank 3–12 lists of Ng–Rowell–Wen. The rank-twelve theorem has an explicit
exceptional-level hypothesis. Numerical classification does not establish
categorification or equivalence of tensor categories.

## Conventions

Use raw S with unit 0, S₀₀=θ₀=1, real nonzero dᵢ=S₀ᵢ, D²=Σdᵢ²>0,
T=diag(θ), an involution i↦i* fixing 0, and Cᵢⱼ=δᵢ,ⱼ*.
Require S symmetric, SS†=D²I, S²=D²C, and (ST)³=p⁺S²,
where p±=Σdᵢ²θᵢ^(±1). Raw order N=ord(T), projective order, and the
level n=ord(ρ(t)) of a normalized linear lift are distinct integers.

Nᵢⱼᵏ=D⁻²Σₗ SₗᵢSₗⱼconj(Sₗₖ)/dₗ. The source's balancing is
Sᵢⱼ=ΣₖNᵢⱼᵏ(θᵢθⱼ/θₖ)dₖ. Raw equivalence is simultaneous relabeling
by σ fixing 0: S′_(σi,σj)=Sᵢⱼ, θ′_(σi)=θᵢ, and (σi)*′=σ(i*).
Fix the complex cyclotomic embedding. Galois conjugation and a change of linear
lift are not included in this equivalence.

## Layer 1: numerical data and admissibility

### 1.1 Cyclotomic arithmetic

For N>0 and a primitive root ζ, evaluation identifies ℚ[X]/(Φ_N) with
ℚ(ζ); zero evaluation is equivalent to divisibility by Φ_N. Conjugation
is ζ↦ζ⁻¹. A denominator represented by p is invertible exactly when
its residue is nonzero. Use Mathlib `CyclotomicField N ℚ`, polynomial
division, `Polynomial.cyclotomic_eq_minpoly_rat` and `minpoly.dvd_iff`.
These are arithmetic suppliers rather than new headline targets.

*Needs:* Mathlib cyclotomic fields, primitive roots, embeddings and matrices.
Source: Ng–Rowell–Wen v2, Proposition II.1 items 4,6–7.

### 1.2 Admissibility and numerical fusion

Define `NRWAdmissible` by **all ten items of Proposition II.1**, adopting:

- Symmetric S; diagonal unitary T of exact order N with θ₀=1.
- S₀₀=1, real nonzero dimensions, positive D, SS†=D²I, S²=D²C,
  C²=I and Tr(C)>0.
- Cyclotomic-integral entries in ℚ(ζ_N); all Sᵢⱼ/dⱼ algebraic integers;
  some column has all ratios real and ≥1.
- p⁺/p⁻ a root of unity, p⁺=D exp(2πic/8) for c∈ℚ,
  and (ST)³=p⁺S².
- Cyclotomic integrality of D, D⁵/N and D/dᵢ.
- Prime divisors of N equal those of norm(D²) and norm(D); those of
  norm(D/dᵢ) are a subset. Here norm is the product of the distinct
  Galois conjugates, as in II.1 footnote4.
- Nonnegative integer Verlinde coefficients with Nᵢⱼ⁰=Cᵢⱼ.
- For m>0, νₘ(i)=D⁻²ΣⱼₖNⱼₖⁱ dⱼθⱼᵐ conj(dₖθₖᵐ) a cyclotomic integer
  with conductor dividing m and N; ν₁(i)=δᵢ₀; ν₂(i)=0 for i≠i*
  and ±1 otherwise.
- The inverse-twist balancing identity above.

These bullets group source matrix clauses; the definition is the conjunction
of **items 1–10**, stronger than native `CoreConditions`. The physical
central-charge equations (9)–(12) following the proposition are excluded:
the source labels them conjectures/observations. Classification also uses
the lift/Galois predicate of §2.1:
`FullAdmissible := NRWAdmissible ∧ LiftConditions`.

Prove spectral diagonalization gives associativity and the unit rule under
exactly S₀₀=1, symmetric S, dₗ≠0 and SS†=D²I. Both associativity sides
reduce to D⁻²ΣₗSₗᵢSₗⱼSₗₖconj(Sₗₘ)/dₗ²; integer witnesses give the
unital fusion rule. Twists and a twist-order parameter are unnecessary.
Prove raw relabeling is an equivalence relation.

*Needs:* 1.1, Mathlib matrices/sums. Source: Proposition II.1 items 1–10.
Native: `NumericalInput`, `dimensions`, `dimensionSquared`, `gaussPlus`,
`chargeMatrix`, `verlinde`, `CoreConditions`, `SourceBalancing`,
`SpectralConditions`, `verlinde_associative`, `RawEquivalent`,
`rawEquivalent_equivalence`. Full admissibility needs number-field norms,
indicator/conductor and lift/Galois carriers beyond the native core.

### 1.3 Categorical convention comparison

For categorical data with the same real dimensions, fusion coefficients and
unitary twists θ, prove S_raw=conj(S_cat), where S_cat is the trace-of-double-
braiding matrix. Its convention uses T_cat=diag(θ⁻¹); T_raw=diag(θ).
Conjugating its τ⁻ relation gives (S_raw T_raw)³=p⁺S_raw².
This is conditional on those categorical inputs and does not imply realization.

*Needs:* 1.2; BraidedFusionAndModularData §§2.2,3.1–3.2 for categorical
balancing, trace S, twists and Gauss sums. Source: II.1 item10.

**Check.** For ℤ/3, ω=exp(2πi/3), Sᵢⱼ=ω^(ij), θ=(1,ω,ω),
i*=−i. Then S₁₁=ω, p⁺=1+2ω=i√3, Verlinde is the group law, and
(ST)³=p⁺S². Keeping S and inverting θ fails this relation; categorical
S₁₁=ω². The semion has real S and does not distinguish the two S conventions.

## Layer 2: classification reductions

### 2.1 Linear lifts, Galois symmetry and levels

For each admissible datum choose the twelve linearizations of Proposition II.4,
including the corresponding central-charge/character choices. Prove its
**items 1–13**: representation relations, congruence property, conductor/level
restrictions N|n|12N, cyclotomic entry/column restrictions and signed-permutation
Galois identities. Define `LiftConditions` as existence of these twelve lifts
satisfying those thirteen source clauses. In particular the Galois matrix is
a signed permutation, with its level-dependent exponents as in that proposition.
Prove the Cauchy prime restriction of II.1 item7 for this class.

State §III's congruence-irreducible decomposition and basis-change equations
as reductions: every FullAdmissible datum gives those equations; a surviving
solution must still satisfy full admissibility. Conjectural central-charge
filters do not enter exhaustiveness.

*Needs:* 1.1–1.2, SL₂(ℤ) representations, congruence quotients and cyclotomic
Galois actions, owned here. Source: Proposition II.4 items1–13 and §III.

### 2.2 Integral dimension types

For an integral half-Frobenius fusion ring with positive dimensions dᵢ,
d₀=1, D²=Σdᵢ² and dᵢ²|D², write D²=q s², q squarefree, s>0.
Then dᵢ|s, sᵢ=s/dᵢ∈ℕ₊, sᵢ|s and q=Σᵢ1/sᵢ².
Sort s₁≥⋯≥s_r, so s₁=s. Removing the k denominators equal to 1
gives q−k=Σ_remaining1/sᵢ²≤(r−k)/4. Conversely adjoining k unit
terms recovers the original identity. The bound q≤r/4 requires excluding
unit denominators.

For a nonpointed integral fusion ring, with dᵢ>1, let
Zᵢ={j≠0 | N_(i,i*)^j≠0} and gᵢ=gcd{dⱼ | j∈Zᵢ}.
Prove dᵢ²≡1 mod gᵢ and gcd(dᵢ,gᵢ)=1 (Lemma5.3).
For a nontrivial perfect integral fusion ring (the unit is its only
one-dimensional basis element), let Z′ᵢ={j≠0 | dⱼ<dᵢ²}.
Prove gcd{dⱼ | j∈Z′ᵢ}=1, hence gcd(d₁,…,d_(r−1))=1
(Proposition5.4). These are ring-level type restrictions.

Proposition5.2 excludes nontrivial perfect integral **fusion categories**
over ℂ of global FP dimension p^a q^b. It is not a general fusion-ring
exclusion: the source gives a perfect ring of dimension143 as a counterexample,
and leaves the 1-Frobenius extension open. Do not use it to exclude numerical
rings without proving its required categorical or restricted-class hypothesis.
The source's 10628 ring count through rank12 is reported provenance, not a
classification theorem target inferred from these criteria alone.

The integral modular-data targets are the FullAdmissible class of Layer3
with all dᵢ positive integers, using the source's exact modular-data lists.
The classification scope here is ranks1–12. The rank13 results of the
second paper provide provenance for its reductions and are not an added
classification target of this roadmap.

*Needs:* 1.2, positive integral dimensions, fusion rules, divisibility and
rational inequalities. Source: Alekseyev–Bruns–Palcoux–Petrov v10,
§4 Proposition4.1, §5, §§6.1–6.3, §7; §1 gives the 10628 claim.

## Layer 3: concrete classification statements

### 3.1 Ranks one and two

Rank one: every normalized raw datum satisfying CoreConditions is S=T=C=(1),
and conversely this datum satisfies CoreConditions for every N. Native:
`rankOneDatum`, `rank_one_classification`.

Rank two: every FullAdmissible datum is raw-equivalent to exactly one of these
eight members; each member is FullAdmissible. All have
S=[[1,d],[d,−1]], θ=(1,exp(2πih)), C=I:

| d | h |
|---|---|
| 1 | 1/4, 3/4 |
| (1+√5)/2 | 2/5, 3/5 |
| (1−√5)/2 | 1/5, 4/5 |
| −1 | 1/4, 3/4 |

Each h is a separate member. Positive dimensions keep only the first two
rows. Raw equivalence does not identify members by changing dimension signs.

*Needs:* 1.2,2.1. Source: Appendix G §1, PDF208–209, (1,1)–(3,2).

### 3.2 Ranks three through twelve

For r=3,…,11 let L_r contain all members (iGO,iMD) of Appendix G's
section labelled Rank r, including nonunitary/Galois members. Use exact
algebraic S and dimensions, rational spins exponentiated by exp(2πi·),
and duality from S²/D²; floating `df` values are not definitions.
Prove each member FullAdmissible, distinct members raw-inequivalent, and
every FullAdmissible rank-r datum raw-equivalent to a member.
Use Appendix G's numerical list, not Appendix F's positive/unitary list
or Table I's topological-order summary.

At rank12 define ExceptionalFree by **none of the twelve lifted levels**
being 5,7 or14. Filter Appendix G's Rank12 list by the same predicate.
The three classification conclusions then have hypotheses
FullAdmissible∧ExceptionalFree. This deliberately restricted statement
does not substitute raw N for a lifted level. Unrestricted rank12
classification additionally needs exclusion of unlisted admissible solutions
in those level branches; the source's bounded search is insufficient.

*Needs:* 1.2,2.1, exact Appendix G families and completeness/inequivalence
reductions; 2.2 for integral subcases. Source: v2 abstract, §III and
Appendix G §§2–11 (Rank3–Rank12).
The native file lacks these table families, full admissibility and lift
carriers. Its rank-one theorem does not replace higher-rank classification.

## Ownership, references and credits

Mathlib supplies cyclotomic fields and finite matrices. This roadmap owns
numerical admissibility, raw equivalence, linear lifts and numerical
classification reductions. BraidedFusionAndModularData supplies §1.3's
categorical inputs in one direction; generic categorical theorems remain there.

- Ng–Rowell–Wen, *Classification of modular data up to rank 12*,
  [arXiv:2308.09670v2](https://arxiv.org/abs/2308.09670v2),
  II.1,II.4, §III and Appendix G.
- Alekseyev–Bruns–Palcoux–Petrov, *Classification of integral modular data
  up to rank 13*, [arXiv:2302.01613v10](https://arxiv.org/abs/2302.01613v10),
  §§4–7.

Authorship: Jin-Cheng Guu, sol 6.1 for the original roadmap campaign,
AI-assisted review repair, and the cited classification papers.
These are unproved roadmap targets; no kernel-verified classification is claimed.
