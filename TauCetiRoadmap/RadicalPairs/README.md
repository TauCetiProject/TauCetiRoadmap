# Roadmap: Ordered blocks of integer radicals

**Summary.** How many consecutive radicals determine a positive integer?
The [OpenAI release of 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026)
includes effective bounds for $abc$ and truncated heights [O, V].
The $abc$ bound provides a numerical input to the length problem.
The truncated height inequality enters the two-position classification in [H].

For positive starts $x<y$, the two sequences of radicals first disagree
at an index at most $y-x$, with indices starting at zero. A complete
finite set of collisions at length three therefore determines the
least distinguishing length. Under rational $abc$ this set is finite.
A supplied multiplier for the exponent $3/2$ gives an explicit cutoff
for a certified search.

Mathlib supplies radicals, prime factors and least-witness search.
Tau Ceti supplies logarithmic bounds for prime divisors and the
rational $abc$ interface. The arithmetic reduction uses the positive
integer form of that interface.

Layer 1 relates blocks to their prime supports and proves gap bounds.
Layer 2 computes first disagreements and proves minimality.
Layer 3 enumerates collisions under a given cutoff.
Layer 4 derives a cutoff from an $abc$ multiplier.

## Conventions

Starts, lengths, cutoffs and indices are natural numbers. Theorems about starts
require positivity. Indices begin at zero, and length zero gives the empty
function. Use the existing radical of a natural number, written $R(n)$, and a
computable product for evaluation. Count an unordered collision once by imposing
$x<y$. All logarithms are natural.

[Suggested.lean](Suggested.lean) gives forms for the block, the prime
divisibility argument and bounded enumeration. The prose specifies
the targets.

## Layer 1: Ordered blocks and common primes

### 1.1 Evaluation and equality

Define $B_k(n)(i)=R(n+i)$ on `Fin k`. Use the product of the elements of
`(n + i.val).primeFactors` for the evaluation.

Prove the evaluation formula with `UniqueFactorizationMonoid.radical`. Prove that
$B_k(x)=B_k(y)$ for positive starts if and only if every prime divides $x+i$
exactly when it divides $y+i$, for each $i<k$. Show that equality of blocks of
length $k$ implies equality at every shorter length. Prove that equality at length
$k+1$ is equivalent to equality at length $k$ together with equality at index $k$.

*Needs:* Mathlib natural prime factors, radicals and function extensionality.

*Check:* The products $2\cdot3$ and $3\cdot4$ both have radical 6, but
$B_2(2)=(2,3)$ and $B_2(3)=(3,2)$.

### 1.2 Common support bound

For $0<x<y$ and $B_k(x)=B_k(y)$, let $S$ be the union of the prime supports of
$x+i$ over $i<k$. Prove that the corresponding union for $y$ is equal to $S$, that
$S\subseteq (y-x).\mathrm{primeFactors}$, and that $\prod_{p\in S}p\mid y-x$.
Prove the logarithmic estimates

$$
|S|\log 2\ \leq\ \sum_{p\in S}\log p\ \leq\ \log(y-x).
$$

Each prime in the sum occurs once, even when it divides several entries.

*Needs:* §1.1, Tau Ceti prime divisor bounds.

## Layer 2: First disagreement and least length

### 2.1 A bounded first disagreement

For $0<x<y$, define $f(x,y)$ to be the least natural $i$ with $R(x+i)\ne R(y+i)$.
Give the total function value zero off this domain. Prove existence,
$f(x,y)\le y-x$, and $B_k(x)=B_k(y)\iff k\le f(x,y)$ on the stated domain.

For the bound, put $d=y-x$ and $i=d-((x-1)\bmod d)$. Then $1\le i\le d$, and
$x+i>1$ is congruent to 1 modulo $d$. Any prime divisor of $x+i$ fails to divide
$y+i$. This handles $d=1$ as well.

*Needs:* §1.1, Mathlib prime divisors of naturals, Euclidean division and least-witness search.

*Check:* $f(2,8)=2$. The first two radicals agree, and the next values have
radicals 2 and 10.

### 2.2 The exact reduction

Say that length $k$ distinguishes starts if `Set.InjOn (block k) (Set.Ioi 0)`.
Show this is equivalent to $f(x,y)<k$ for every $0<x<y$. For any finite set $T$ of
pairs of naturals satisfying

$$
(x,y)\in T \iff 0<x<y\ \land\ B_3(x)=B_3(y),
$$

prove that the following executable value is the least distinguishing length,
using `IsLeast` and `Finset.sup` with empty supremum zero.

$$
L(T)=\max\left(3,\ \sup_{(x,y)\in T}(f(x,y)+1)\right).
$$

The collision at $(2,8)$ supplies the lower bound 3 independently of the size of
$T$. Derive existence of a least length from mere finiteness of the set of all
length-three collisions.

*Needs:* §2.1, Mathlib finite suprema and order predicates.

*Check:* The function returns 3 on the empty set. Concluding that 3 suffices
globally requires the stated completeness premise.

## Layer 3: Certified bounded enumeration

### 3.1 Finite collisions

For all $k,X$, give an executable finite set $C(k,X)$ whose membership criterion
is exactly $0<x<y\le X$ and $B_k(x)=B_k(y)$. Establish that its cardinality equals
the `Set.ncard` of the pairs in that criterion. Prove that filtering $C(k,X)$ for
equality at index $k$ returns $C(k+1,X)$.

*Needs:* §1.1, Mathlib finite sets and cardinalities.

*Check:* $C(2,8)=\{(2,8)\}$, $C(3,8)=\varnothing$, and
$C(0,3)=\{(1,2),(1,3),(2,3)\}$.

### 3.2 Use of a proven cutoff

Assume $X$ satisfies $y\le X$ for every $0<x<y$ with $B_3(x)=B_3(y)$. Prove that
$L(C(3,X))$ is the least length distinguishing all positive starts. Keep this
bound as an explicit hypothesis.

*Needs:* §2.2, §3.1.

## Layer 4: A conditional cutoff for length three

### 4.1 The positive integer estimate

Given $K\in\mathbb N$, assume that for all positive integers $a,b,c$
with $a+b=c$ and $\gcd(a,b)=1$,

$$
c\le K R(abc)^{3/2}.
$$

For positive integers $A,D$ such that every prime divisor of $A(A+1)$
divides $D$, prove $A^2\le K^2D^3$. Apply the hypothesis to
$(a,b,c)=(A,1,A+1)$, square, and use
$R(A(A+1))\mid D$.

Prove separately that `TauCeti.AbcConjecture` implies existence of
such a natural $K$. Use the positive integer formulation with increment
$1/2$ and round the real multiplier up to a natural number.

*Needs:* Tau Ceti rational $abc$ and its positive integer formulation.

### 4.2 From a multiplier to the least length

For $0<x<y$ with $B_3(x)=B_3(y)$ put $A=y(y+2)$ and $D=y-x$.
The identity $A+1=(y+1)^2$ puts each prime divisor of $A(A+1)$
in the common support in §1.2. For every $K$ satisfying §4.1, prove

$$
y^4\le A^2\le K^2(y-x)^3\le K^2y^3.
$$

Conclude $y\le K^2$. Prove that $L(C(3,K^2))$ is the least
distinguishing length, and derive its existence assuming rational $abc$.
Keep the computation a function of $K$. The existential real
multiplier alone supplies no numerical value.

*Needs:* §1.2, §3.2, §4.1.

## Scope and ownership

The Erdős–Woods problem [W, Su] motivates the targets on ordered blocks of arbitrary
finite length, their elementary arithmetic, a certified finite search, and the
conditional reduction from $abc$. The family $x=2^h-2$, $y=2^h x$ for $h\ge 2$
in [E] and the extra pair $(75,1215)$ in [M] both give length-two collisions.
Theorems 5 and 6 of [L] distinguish equal product radicals from
position-by-position equality. This roadmap treats the second relation.

The finiteness implication from $abc$ at length three is classical [La].
The proof of Theorem 9.1 in [ST] uses the identity in §4.2 and the
divisibility argument in §1.2. Baker’s explicit conjecture gives a
contradiction there. The multiplier in §4.1 gives a finite cutoff here.
The cutoff determines a least length. The numerical value remains open. An empty scan without a proof of completeness cannot decide this question.

The downstream formalization uses the external proof sources [O, V].
In that project the effective $abc$ bound specializes to a multiplier in
§4.1. The truncated joint radical and curve estimates enter the separate
classification and counting argument. The preprint uses an additional
shift on a parametrized curve in §4.1 of [H]. The direct arithmetic
argument above uses only the consecutive shifts $0,1,2$.

Proofs of $abc$ or Vojta's inequality, the two-position classification,
the extraction of a complete family table, and the leading coefficient
in the counting asymptotic are outside these targets.

## Exact supplier contracts

### From Mathlib

- Use [prime factors](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Data/Nat/PrimeFin.lean)
  for `Nat.mem_primeFactors`.
- Use [radicals](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/RingTheory/Radical/NatInt.lean)
  for `Nat.radical_eq_prod_primeFactors` and `Nat.primeFactors_radical`.
- Use [least witnesses](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Data/Nat/Find.lean)
  for `Nat.find_spec` and `Nat.le_find_iff`.
- Use `Finset.sup`, `Set.InjOn` and `IsLeast` directly.

### From Tau Ceti

The [prime divisor bounds](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/PrimeFactors/Bounds.lean)
supply `Nat.sum_primeFactors_log_le` for the gap in §1.2. Restrict its sum by
nonnegativity. Each summand is at least $\log 2$.

The [rational $abc$ module](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/NumberTheory/AbcConjecture.lean)
supplies `TauCeti.AbcConjecture` and `TauCeti.abcConjecture_iff_nat`.
The latter uses positive coprime summands and an existential real
multiplier for each positive exponent increment.

## References

- [O] OpenAI, [*The abc conjecture*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/paper.pdf),
  11 December 2026 edition, [released 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026),
  [Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L128-L137). The exact multiplier in the companion project
  is defined by the [Lean cutoff](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Effective/Statement.lean#L26-L40).
  See [family 383](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/CONTENTS.md#family-383)
  and the [effective Lean bound](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/ABC/Effective/Main.lean#L56-L59).
  The companion module `ABCInput.lean` assembles the effective
  bound from its proof components.
- [V] OpenAI, [*Vojta’s conjecture and strong Bombieri–Lang*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf),
  11 December 2026 edition, [released 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026),
  [Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L253-L288). The companion module
  `Inputs.lean` uses, among other results, the
  [joint radical estimate](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Unbounded/LinearForms/Bounds.lean#L27)
  and the [curve height machine](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/lean/OAI/NumberTheory/Vojta/Unbounded/Four/CurveHeight/HeightMachine.lean#L17).
- [H] Adam Henriksson, [*Two consecutive radical equalities and a counting theorem*](https://doi.org/10.5281/zenodo.25138645),
  [preprint v1 and Lean sources](https://zenodo.org/records/25138645),
  12 December 2026. Sections 1 and 4.2 give the block problem and
  least-length reduction. Section 4.3 describes the classical family.
  The preprint credits GPT-6.3 Astra for the main AI contributions
  to the proof. In the companion project, `Length.lean` handles
  first disagreement, `Scan.lean` handles the two- and three-position
  searches, and `Consequence.lean` and `EffectiveLength.lean` supply
  the direct arithmetic route to the cutoff. The original contributions
  in the RadicalPairs project are licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
  The upstream Lean sources retain their own licenses.
- [E] P. Erdős, *Quelques problèmes de la théorie des nombres*,
  Problème 60, as discussed in [L, §1].
- [M] A. Makowski, *On a problem of Erdős*, L’Enseignement
  Mathématique 14 (1968), 193.
- [W] A. R. Woods, *Some problems in logic and number theory and
  their connections*, doctoral thesis, University of Manchester, 1981.
  See [L, §1] for the consecutive-block formulation.
- [La] M. Langevin, [*Cas d’égalité pour le théorème de Mason et
  applications de la conjecture (abc)*](https://www.persee.fr/doc/cras_0764-4442_1993_num_317_5_57389), C. R. Acad. Sci. Paris
  Sér. I Math. 317 (1993), 441–444.
- [ST] T. N. Shorey and R. Tijdeman, [*Arithmetic properties of
  blocks of consecutive integers*](https://arxiv.org/abs/1612.05438), §§7–9,
  [proof of Theorem 9.1](https://arxiv.org/pdf/1612.05438#page=13).
- [Su] S. Subburam and R. Thangadurai, [*On Erdős-Wood’s conjecture*](https://www.hri.res.in/~thanga/papers/paper42.pdf#page=1),
  introduction, Conjecture 1. This is the existential formulation in §2.2.
- [R] [*Erdős–Woods conjecture*](https://itsdavis.com/solved-conjectures/docs/erdos-woods-research/), *Solved conjectures*.
  The preprint cites these research notes for background on the curve
  obstruction and averaged counts.
- [L] N. Lebowitz-Lockard, [*On pairs of consecutive sequences with the same radicals*](https://arxiv.org/abs/2507.09899),
  2025, §1 and Theorems 5 and 6.


## Attribution and license

The mathematical inputs to the companion classification are the
[OpenAI release of 12 December 2026](https://github.com/openai/math/blob/main/history.md#december-12-2026),
in particular [O] and [V]. The examples here use Mathlib alone.
OpenAI Codex (GPT-6) assisted with the roadmap and the Lean examples.

Copyright © 2026 Adam Henriksson. Original material in this roadmap is
licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
The cited projects retain their respective licenses.
