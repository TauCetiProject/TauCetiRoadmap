# Roadmap: finite Collatz parity itineraries and descent certificates

**Summary.** The shortcut Collatz map sends an even natural number to its half and an odd
natural number to `(3*n+1)/2`. For an affine family of seeds with an odd multiplier, every
prescribed finite pattern of odd positions occurs exactly once as the parameter ranges through
one interval of length `2^j`, where `j` is the number of steps. A finite product estimate then
turns a sufficiently low number of odd steps into a certified visit below a cutoff. Combined
with a checked table for positive seeds below 500, it gives a stopping deadline for each seed
that satisfies two explicit finite inequalities. The roadmap builds on Mathlib's natural-number
division and powers, finite-set cardinality and powersets, and iteration of functions.

## Conventions

- The maps act on `ℕ`. Write `S(n) = n/2` for even `n` and `S(n) = (3*n+1)/2` for odd `n`.
  The ordinary map `T` has the same even branch and sends an odd `n` to `3*n+1`.
- `S^[j] x` and `T^[j] x` are the iterates using `Function.iterate`. The initial seed occurs at
  time 0. A prefix of length `j` records the parity of the inputs at times `0 ≤ i < j`.
- `P(j,x)` is the subset of `Finset.range j` consisting of odd shortcut input positions.
  Write `O(j,x) = P(j,x).card`. A visit by time `j` allows the endpoint at time `j`.
  State products and comparisons over naturals, with no logarithms or division of estimates.

## Layer 1: parity itineraries of affine families

### 1.1 Cardinality and recurrence of odd positions

Define `shortcut`, `ordinary`, `parityPositions` (`P`) and `oddCount` (`O`) as above. Prove
`O(0,x) = 0` and `O(j+1,x) = O(j,x) + (if S^[j] x is odd then 1 else 0)`.
Equivalently, dropping the first state gives `O(j+1,x) = (if x is odd then 1 else 0) +
O(j,S(x))`. Establish `O(j,x) ≤ j` from the inclusion `P(j,x) ⊆ Finset.range j`.

**Checks.** For seed 3 the first three shortcut inputs are `3,5,8`, so `P(3,3) = {0,1}`.
For length zero `P(0,x) = ∅` for every seed.

*Needs:* Mathlib `Function.iterate`, `Function.iterate_succ_apply`, `Finset.range`,
`Finset.filter` and `Finset.card`.

### 1.2 Affine parity bijection

For natural `j,a,b` with `b % 2 = 1`, prove `affine_parity_positions_bijOn`. The map
`q ↦ P(j,a+b*q)` is a bijection from `Finset.range (2^j)` to the powerset of
`Finset.range j`. To prove injectivity, the first parity determines the parity of `q`.
After fixing that bit, taking one step expresses the result as an affine family in `q/2`
whose slope is `b` or `3*b`, and induction applies. The two finite sets have the same
cardinality, giving surjectivity. The case `a=0,b=1` gives the classical parity coding.

**Checks.** At `j=2,a=0,b=1`, parameters `0,1,2,3` give respectively `∅,{0},{1},{0,1}`.
At `j=1,a=0,b=2`, both permitted parameters give `∅`, so oddness of the slope matters.

*Needs:* 1.1, Mathlib `Finset.powerset`, `Finset.card_powerset`, `Finset.surjOn_of_injOn_of_card_le`
and natural division and remainder by two.

## Layer 2: finite orbit estimates and clocks

### 2.1 Ordinary time of a shortcut prefix

Prove `ordinary_prefix`, the identity `T^[j + O(j,x)] x = S^[j] x`. An even shortcut
takes one ordinary step. An odd shortcut takes two since `3*n+1` is even for odd `n`.
In particular the ordinary time of the endpoint is at most `2*j`.

**Checks.** For `x=3,j=2`, the shortcut endpoint is 8 at ordinary time 4. For `j=0`
the two endpoints are the unchanged seed.

*Needs:* 1.1, Mathlib `Function.iterate_add_apply`.

### 2.2 Integer product estimate

For natural `M,x,j`, prove `shortcut_envelope` under the hypothesis `M ≤ S^[i] x` for
every `i < j`. Its conclusion is

`S^[j] x * (2^j * M^O(j,x)) ≤ x * (3*M+1)^O(j,x)`.

At an even input `y`, double the next state to get `y`. At an odd input `y ≥ M`, use
`2*M*S(y) = M*(3*y+1) ≤ (3*M+1)*y`. Accumulate these comparisons along the finite prefix.

**Checks.** For `M=x=3,j=2` the comparison is `288 ≤ 300`. Taking `M=6` with the same
seed and length would produce the false comparison `1152 ≤ 1083`, illustrating the cutoff
hypothesis.

*Needs:* 1.1, Mathlib natural powers and multiplication inequalities.

### 2.3 A dyadic cutoff criterion

Let `M,p,q,k,x` be natural numbers. If `2*(3*M+1)^p ≤ 2^q*M^p`, `x < M*2^k`, and
`O(q*k,x) ≤ p*k`, prove that `S^[i] x < M` for some `i ≤ q*k`. If every state through
the endpoint were at least `M`, apply 2.2 at `j=q*k` and raise the factor comparison to
the `k`-th power. Multiply the product estimate by `M^(p*k-O(q*k,x))`, use
`M ≤ 3*M+1`, and cancel the positive factor `(3*M+1)^(p*k)` to obtain `2^k*S^[q*k] x ≤ x`.
This contradicts the strict seed bound.

**Checks.** Take `M=2,p=0,q=k=1`. Seed 2 satisfies the hypotheses and visits 1 after one step.
Seed 4 meets the odd-count bound and first reaches 2, so the strict seed bound matters.

*Needs:* 2.2, Mathlib monotonicity and cancellation for natural multiplication and powers.

## Layer 3: certified finite descent and stopping deadlines

### 3.1 Explicit cutoff and strict descent

Prove the integer inequality `2*1501^756 ≤ 2^1200*500^756` and its extension
`2*(3*M+1)^756 ≤ 2^1200*M^756` for every `M ≥ 500`. The latter follows from
`500*(3*M+1) ≤ 1501*M`, raising to power 756 and cancelling the positive factor `500^756`.

Prove `dyadic_window_forces_below`: when `x < 500*2^k` and `O(1200*k,x) ≤ 756*k`,
there is `i ≤ 1200*k` with `S^[i] x < 500`. Separately prove `positive_window_forces_descent`:
if `500 ≤ x`, `0 < k`, and `O(1200*k,x) ≤ 756*k`, then there is `i ≤ 1200*k` with
`S^[i] x < x`. In the second result use `M=x` in 2.3.

**Checks.** With `x=512` and `k=1`, the first nine shortcut inputs are even and the
remaining 1191 inputs alternate starting at 1, so the odd count is 596. The first step already
visits 256. At `k=0`, strict descent by time zero is impossible even though the empty prefix
satisfies the odd-count bound.

*Needs:* 2.3.

### 3.2 Finite table and ordinary stopping deadline

Prove `shortcut_hits_one_below_500`: for `0 < x < 500` there is `i ≤ 129` with
`S^[i] x = 1`. Check the bounded table in the Lean kernel. The shortcut map preserves positivity
on positive starting points.

Prove `dyadic_window_hits_one_by`: if `0 < x`, `x < 500*2^k`, and
`O(1200*k,x) ≤ 756*k`, then some `m ≤ 2400*k+258` satisfies `T^[m] x = 1`.
Compose the bounded visit from 3.1 and the bounded table hit, then use the ordinary-time
conversion and bound from 2.1.

**Checks.** Seed 3 hits 1 at shortcut time 5. Seed 512 satisfies the window hypotheses
with `k=1` and hits 1 at ordinary time 9, within the deadline of 2658.

*Needs:* 2.1, 3.1.

## Scope and ownership

This roadmap owns finite parity itineraries for the ordinary and shortcut maps, the integer
cutoff criterion, and the stated finite certificate clients. The angle is deterministic
finite arithmetic. The global claim that a qualifying window exists for every seed at least
500 remains open. Density theorems, the odd first-return map, and 2-adic conjugacy lie outside
the proposed development.

## Exact supplier contracts

### From Mathlib

- `Function.iterate`, `Function.iterate_succ_apply`, `Function.iterate_add_apply` for the
  native time and composition API.
- `Finset.range`, `Finset.filter`, `Finset.card`, `Finset.powerset`, and
  `Finset.card_powerset` for finite words and counting. Use
  `Finset.surjOn_of_injOn_of_card_le` for the passage from injectivity to surjectivity.
- Natural division and remainder by two, arithmetic inequalities and cancellation, and
  monotonicity in the base of natural powers for the endpoint estimate and cutoff.

## References

- R. Terras, *A stopping time problem on the positive integers*, Acta Arithmetica **30**
  (1976), 241–252. C. J. Everett, *Iteration of the number-theoretic function
  f(2n)=n, f(2n+1)=3n+2*, Advances in Mathematics **25** (1977), 42–45. Classical finite
  parity coding. [Terras](https://doi.org/10.4064/aa-30-3-241-252) ·
  [Everett](https://doi.org/10.1016/0001-8708(77)90087-1)
- K. G. Monks and J. Yazinski, *The autoconjugacy of the 3x+1 function*, Lemma 4.2.
  Multiplicative orbit estimates. [Paper](https://monks.scranton.edu/files/pubs/AutoConjV13.pdf#page=8)
- Ilakkuvaselvi Manoharan, Independent Researcher, Naperville, Illinois, USA. Prior Lean
  sources check `affine_parity_positions_bijOn` in 1.2, the prefix and product bounds in
  Layer 2, and the finite certificates in Layer 3. The open condition is recorded in the
  source with the exact implication it supports. [ORCID 0009-0008-8073-5416](https://orcid.org/0009-0008-8073-5416) ·
  [Affine bijection source](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/Residue27PrefixBounds.lean) ·
  [Affine source axiom report](https://github.com/ilakkmanoharan/open-math-agents/blob/b7983166c314fff20b22af2a330c5ac7be3a6d98/research/collatz-frontier-prefix-bounds/AXIOMS-PREFIX.txt) ·
  [Finite cutoff and deadlines source](https://github.com/ilakkmanoharan/open-math-agents/blob/7efdc657db82ff459b9a235f313c16913b88c6ac/research/collatz-odd-window/Formal/OddWindowArithmetic.lean) ·
  [Finite cutoff and deadlines axiom report](https://github.com/ilakkmanoharan/open-math-agents/blob/7efdc657db82ff459b9a235f313c16913b88c6ac/research/collatz-odd-window/Formal/AXIOMS-OddWindowArithmetic.txt)
