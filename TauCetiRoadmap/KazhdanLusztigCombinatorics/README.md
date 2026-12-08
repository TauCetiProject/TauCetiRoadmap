# Roadmap: combinatorial Kazhdan–Lusztig and R-polynomials

Construct the R and Kazhdan–Lusztig polynomial families of a Coxeter system,
their descent recursions, distinguished-subexpression and Bruhat-path
interpretations, and a nonrecursive lattice-path formula. The scope is
combinatorial: it does not include cells, W-graph representations, category O,
Soergel modules or intersection cohomology.

## Conventions

Use an actual `CoxeterSystem M W`, its simple reflections, native length and
right descents. Products of words are read from left to right. Consume `CoxeterSystem.BruhatLE` and its native
subword criterion, including independence from the chosen reduced expression. Write `d(u,v)=ℓ(v)-ℓ(u)` only for comparable elements.
Polynomials have integer coefficients and indeterminate q.

The expression `q^d P(1/q)` means the bounded polynomial reciprocal
`Σ_(i=0)^d [q^i]P · q^(d-i)`. Degree bounds justify this interpretation;
no negative-power formal power series is assumed. Bruhat intervals and their
directed paths are finite even if W is infinite.

## Layer 1: the two polynomial families

### 1.1 Bruhat intervals and descent infrastructure

Use native `CoxeterSystem.BruhatLE`, its subword characterization, lifting
property and strict length comparison. Derive finite intervals and the
incidence/Möbius facts needed for the R/P families. The native `Bruhat`
abbreviation refers to that existing relation, not a second construction.
Consume `CoxeterSystem.length`, `IsReduced`, `IsRightDescent` and their
length laws. Exchange/Matsumoto facts used in the polynomial existence proof
must be supplied explicitly; they are not consequences of naming a length API.

*Needs:* TauCeti Coxeter Bruhat/subword/lifting declarations, Mathlib Coxeter
systems, finite sublists and group products. Source: Björner–Brenti,
Theorem 2.2.2 and the lifting property. Native target: `interval_finite`.

### 1.2 R-polynomial existence, uniqueness and recursion

Prove the unique family with zero outside Bruhat order, `R_(u,u)=1`, and,
for a right descent s of v,

`R_(u,v)=R_(us,vs)` if s is a right descent of u;
`R_(u,v)=q R_(us,vs)+(q-1)R_(u,vs)` otherwise.

Uniqueness is induction on `ℓ(v)`; existence must also prove consistency
between descent choices. Use Coxeter braid/exchange relations in that proof.
Prove that comparable R-polynomials are monic of degree `d(u,v)`, with
constant coefficient `(-1)^d`. The signed coefficients of R are expected.

*Needs:* 1.1 and integer polynomial arithmetic. Source: Theorem 5.1.1 and
Proposition 5.1.3, pp. 132–133. Native: `RConditions`, `exists_unique_R`.

### 1.3 Kazhdan–Lusztig existence and uniqueness

Prove the unique family with support on comparable pairs, diagonal one,
`2 deg P_(u,v)<d(u,v)` for `u<v`, and
`q^d P_(u,v)(1/q)=Σ_(u≤a≤v) R_(u,a)P_(a,v)`.
Construct the family by polynomial truncation and prove that the upper
coefficients satisfy the same reciprocal relation; merely computing the
lower coefficients does not establish existence. Prove `P_(u,v)(0)=1`
using the Eulerian Möbius identity for Bruhat intervals.

Derive the right-descent recurrence of Theorem 5.1.7. Its μ-coefficient
extracts degree `(ℓ(vs)-ℓ(z)-1)/2`; only the parity-compatible terms
with nonzero μ contribute. Prove this before representing half-exponents
as natural integers.

*Needs:* 1.1–1.2, finite incidence convolution and polynomial truncation.
Sources: Theorem 5.1.4, Proposition 5.1.5 and Theorem 5.1.7, pp. 133–136.
Native: `reciprocal`, `intervalConvolution`, `PConditions`,
`exists_unique_P`, `P_constant`.

## Layer 2: positive R enumerators

### 2.1 The tilde-R normalization

Construct `R̃_(u,v)∈ℕ[q]` with diagonal one, zero outside the order, and
right-descent recursion `R̃_(us,vs)` or `R̃_(us,vs)+q R̃_(u,vs)`.
Prove `R_(u,v)(v²)=v^d R̃_(u,v)(v-v⁻¹)` as a Laurent-polynomial identity.
Here v is a fresh indeterminate; it is not an element of W. Establish degree,
parity and the equivalence with the original R family.

*Needs:* 1.2, Laurent polynomials and coefficient comparison. Sources:
Propositions 5.3.1–5.3.2, pp. 140–141.

### 2.2 Distinguished subexpressions

For a reduced word of length r, a mask selects either its simple reflection
or the identity at each position. A mask is distinguished when every omitted
reflection is not a right descent of the preceding selected product.
For masks whose product is u, prove
`R̃_(u,v)=Σ_mask q^(r-number_of_selected_positions)`.
Selected positions are not the length of the resulting product: cancellation
can occur. Prove the prefix bijections used by the descent recursion.

*Needs:* 1.1, 2.1, finite Boolean masks and word prefixes. Source:
Proposition 5.3.6 and Theorem 5.3.7, pp. 145–147.

### 2.3 Reflection orders and increasing paths

Construct a reflection order from a total order on positive roots satisfying
the convex betweenness condition; prove existence and the upper/lower
simple-reflection conjugation laws. In type A, roots `(i,j)` identify with
transpositions; lexicographic order provides the explicit examples.
The directed Bruhat graph has edges `x→xt` for reflections t with
`ℓ(x)<ℓ(xt)`, including jumps larger than one, not only Hasse covers.

Prove `R̃_(u,v)=Σ_Δ q^length(Δ)` over increasing-label paths from u to v.
Show independence from the reflection order by comparison with 2.1.
Construct the root/reflection-order interface here; general Coxeter geometry
is not silently supplied by the native length declarations.

*Needs:* 1.1, 2.1, positive-root/reflection comparison and finite paths.
Sources: §5.2, pp. 137–139; Theorem 5.3.4, pp. 141–144.

## Layer 3: nonrecursive KL combinatorics and certificates

### 3.1 Chains and truncation

For a strict chain C from u to v, construct its chain R-polynomial by
successive multiplication and strict-half-degree truncation. Prove
`P_(u,v)-q^d P_(u,v)(1/q)=Σ_C (-1)^length(C) R_C`.
Truncate below `d/2` to obtain the nonrecursive P formula. This chain
enumerator is different from the increasing-path enumerator of Layer 2.

*Needs:* 1.3 and finite chains. Sources: (5.28)–(5.29), Theorem 5.5.2
and Corollary 5.5.3, pp. 152–154.

### 3.2 Lattice paths and descent compositions

Construct the Ψ and Υ polynomials from ±1 lattice paths, with the negative
set prescribed by reversed composition partial sums. Prove their
inclusion-exclusion identity and truncation recurrence. A Bruhat path Δ
has composition C given by its label descents. Prove
`P_(u,v)-q^d P_(u,v)(1/q)=Σ_Δ q^((d-length(Δ))/2) Υ_(C(Δ))(q)`.
The exponent is a nonnegative integer: every reflection edge changes length
by a positive odd number. Prove the parity and bound before the formula.

*Needs:* 2.3, 3.1, finite lattice paths and compositions. Sources: §5.4,
pp. 149–152; Theorem 5.5.7, pp. 156–157.

### 3.3 Verified finite computations

Construct exact recurrence certificates with reduced-word and interval
witnesses, and prove that replay agrees with the unique R/P families.
Check S₃: all comparable P are one and
`R_(123,321)=q³-2q²+2q-1`, `R̃_(123,321)=q³+q`.
Check S₄: `P_(2134,4231)=P_(1324,3412)=1+q`.
General coefficient positivity of KL polynomials and combinatorial invariance
of arbitrary intervals are not claimed as consequences of these formulas.

## Ownership, references and credits

TypeAHeckeAlgebras owns the generic type-A algebra, basis and trace; this
roadmap consumes it only for optional type-A algebra comparisons and owns
the R/P and path combinatorics. QuantumGroupsAtRootsOfUnity's
representation-theoretic KL applications are outside scope. General incidence
algebras and Möbius constructions stay with their existing owners; the
specific Bruhat and polynomial adapters are constructed here.

Björner–Brenti, *Combinatorics of Coxeter Groups* (2005), Chapters 2 and 5,
especially §§5.1–5.5. The native signatures use real Coxeter systems and
polynomial carriers; the additional enumerators are constructions of the
README, and `sorry` goals are unproved specifications.

Jin-Cheng Guu; the original sol 6.1-assisted roadmap campaign;
AI-assisted follow-up; the Björner–Brenti textbook.
