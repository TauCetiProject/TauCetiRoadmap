# Roadmap: exact certificates for modular-data classification

Build Lean-checkable arithmetic and search certificates for low-rank modular
data, beginning with exact candidate checks and then proving completeness of
precisely delimited searches. Classifying a surviving list and proving that
every admissible datum occurs in that list are separate mathematical targets.

The broad source is Ng–Rowell–Wen, *Classification of modular data up to
rank 12*. Its rank-12 result retains possible exceptions at levels 5, 7 and
14, excluded only through a finite search bound. The integral source,
Alekseyev–Bruns–Palcoux–Petrov, has an August 2026 version through rank 13.
These have different hypotheses; neither is silently substituted for the other.

## Conventions and classes

Use raw `S`, with unit index zero, `S_00=θ_0=1`, dimensions `d_i=S_0i`,
and `D²=Σ_i d_i conj(d_i)`. Twists form diagonal `T`. Charge conjugation
is a specified involutive permutation fixing the unit. The core identities
are symmetry of S, `SS†=D²I`, `S²=D²C` and `(ST)³=p⁺S²`, with
`p⁺=Σ_i d_i²θ_i`. Dimensions are real and nonzero. Positive dimensions
are an additional restriction when selecting the unitary positive class.

The raw twist order, the level of a linear SL₂(Z) lift, and the projective
order are distinct. The source's Proposition II.4 introduces a central-charge
scalar and twelve character choices; its lifted level lies between the raw
order and twelve times that order in the divisibility sense. Record each
choice rather than identifying normalized and raw matrices.

Define Verlinde coefficients by
`N_ij^k=D⁻²Σ_l S_li S_lj conj(S_lk)/d_l`.
Require explicit nonnegative integer witnesses. The broad source's balancing
identity uses `Σ_k N_ij^k(θ_iθ_j/θ_k)d_k`; preserve this convention in
`SourceBalancing`. The categorical monodromy convention of
BraidedFusionAndModularData needs a proved inverse-twist/S adapter before
category-derived data are inserted. Numerical data do not certify a category
realization, and equal numerical data do not establish category equivalence.

Equivalence of raw candidates uses permutations preserving the unit and
simultaneously relabeling S, T and charge conjugation. Changes of linear
SL₂(Z) lift are recorded separately. Fix the cyclotomic embedding and distinguish
Galois-related candidates from relabeling-equivalent ones unless a theorem for
the chosen classification explicitly identifies them.

## Layer 1: exact arithmetic and candidate verification

### 1.1 Cyclotomic representatives

Represent entries by rational polynomials modulo `Φ_N`, with `N>0`.
Construct a canonical remainder checker, prove soundness at a primitive
complex root of unity and completeness using irreducibility over Q.
Conjugation is represented by substitution `X↦X^(N-1)`; prove it evaluates
to complex conjugation. Require inverse certificates for every denominator;
clearing denominators without nonzero witnesses is insufficient.

Use native `Polynomial ℚ`, cyclotomic polynomials, `CyclotomicField N ℚ`
and complex embeddings. Floating approximations display candidates but do
not discharge equality, sign or nonzero goals. For real positivity, construct
exact algebraic isolation/sign certificates or a source-specific exact formula.

*Needs:* Mathlib polynomial division, cyclotomic irreducibility, primitive roots,
number-field embeddings and real algebraic signs. Native: `evaluate`,
`remainderZero`, `conjugateRepresentative`, `remainder_sound`,
`remainder_complete`, `conjugate_evaluate`, `inverse_sound`.

### 1.2 Core identities and fusion witnesses

Check raw normalization, symmetry, charge conjugation, finite-order twists,
orthogonality and the modular relation using coordinatewise remainder
certificates. Compute exact Verlinde expressions and verify their integer
witnesses. Derive associativity and the unit rule from diagonalization,
instead of trusting a numerical multiplication-table computation.

Then add source-specific balancing, cyclotomic integrality, Galois symmetry
and Frobenius–Schur indicator tests with their proved hypotheses. The core
record is deliberately smaller than the source's entire admissibility list.
Its physical central-charge conditions presented as conjectures or observations
must remain optional filters, not unconditional exclusion lemmas.

*Needs:* 1.1, native finite matrices and sums. Source: Ng–Rowell–Wen,
Proposition II.1. Native: `matrix_certificate_sound`, `NumericalInput`,
`dimensions`, `dimensionSquared`, `gaussPlus`, `chargeMatrix`, `verlinde`,
`CoreConditions`, `SourceBalancing`, `verlinde_associative`.

### 1.3 Candidate manifests

For each source candidate record rank, raw order, lifted level, embedding,
exact entries, integer fusion witnesses, sign assumptions and the source
table locator. Provide reproducible machine-readable data and prove its
evaluation satisfies the selected admissibility predicate. Check representative
rank-one, pointed and nonintegral examples before importing large tables.
The source tables are inputs to certify, not already verified Lean results.

## Layer 2: search soundness and exhaustiveness

### 2.1 Finite representation and basis-change cases

Certify the allowed SL₂(Z) representation decompositions at a stated rank and
level, their character/lift choices and all unit-row and signed-permutation
cases. Prove the reduction from raw data to these cases. A basis change may
initially range over an infinite algebraic set; prove the exact equations and
finite reduction before claiming that enumeration is exhaustive.

Give every rejection an exact contradiction certificate: matrix identity,
nonintegral Verlinde coefficient, invalid duality or a proved sign/Galois
condition. Preserve branches that use conjectural physical filters separately.
Successful candidate certificates alone do not cover rejected or unvisited cases.

*Needs:* Layer 1, exact algebraic equations and the source's representation/level
reductions. Source: Ng–Rowell–Wen, §III and Proposition II.4. These bounds
and the basis-change elimination are constructions required by this roadmap.

### 2.2 Integral fusion-ring pipeline

For the integral class certify squared Egyptian-fraction bounds, candidate
dimension types, fusion-ring enumeration, associativity, duality and the
subsequent cyclotomic/self-transpose/modular-data filters. Preserve the distinction
between half-Frobenius rings, fusion rings and modular data throughout.

Import the exact enumerator output of Alekseyev–Bruns–Palcoux–Petrov and
produce rejection/coverage certificates independently of its GAP, Normaliz
and Sage execution. Its reported 10628 rings through rank 12 are source
claims, not a kernel-verified count. Require the complete enumerated manifest
and proof of the bounds before reproducing a classification count.

*Needs:* Layer 1, finite integer search, proved dimension bounds and certified
fusion-ring constraints. Source: arXiv:2302.01613v10, classification algorithm.

### 2.3 Completeness theorem with explicit envelope

For each rank/level/integrality envelope construct a finite representative
list, prove every list member is admissible, prove inequivalence, and prove
every admissible input is equivalent to a listed member. State the actual
bounds and which reductions justify them. A bounded theorem does not become
an unbounded classification when its search returns no new candidates.

## Layer 3: low-rank classifications and limitations

First complete smaller-rank and integral envelopes whose reduction certificates
are available. For the broad rank-12 goal retain the level 5/7/14 branches
until an unrestricted proof closes them. A conditional theorem must name
the unresolved branch assumptions; it must not be titled unconditional rank-12
classification. Integral rank-13 certification is a later, separately stated
extension of the integral pipeline.

Record categorification status and additional obstructions separately from
the numerical classification. A verified S/T candidate is not a verified
pentagon/hexagon solution or a unitary modular category.

## Ownership, references and credits

BraidedFusionAndModularData owns categorical S matrices, Verlinde, Gauss sums
and projective modular representations. This roadmap owns exact numerical
certificates, source-convention comparison, exhaustive search reductions and
the resulting concrete classification statements. It does not repropose the
generic categorical theorems. The numerical arithmetic layer works independently;
the categorical comparison consumes that supplier in one direction.

- S.-H. Ng, E. C. Rowell, X.-G. Wen, *Classification of modular data up to
  rank 12*, [arXiv:2308.09670](https://arxiv.org/abs/2308.09670), especially
  Proposition II.1, Proposition II.4 and §III.
- M. A. Alekseyev, W. Bruns, S. Palcoux, F. V. Petrov,
  *Classification of integral modular data up to rank 13*,
  [arXiv:2302.01613v10](https://arxiv.org/abs/2302.01613v10), August 2026.

Native signatures cover the exact arithmetic and numerical core. Full
classification requires the constructed manifests, equivalence and coverage
proofs; none is hidden behind an admitted finite-list statement. The `sorry`
targets are unproved specifications.

Jin-Cheng Guu; the original sol 6.1-assisted roadmap campaign;
AI-assisted follow-up; the cited classification papers and textbook suppliers.
