# Roadmap: order and chain polytopes

For a finite poset, construct its two integral polytopes, Stanley's transfer
map, their lattice-point generating functions and their linear-extension
volume formula. Main SymmetricFunctions §5.2 already owns P-partitions and
their fundamental theorem; those statements are inputs here.

## Conventions

Let `P` be a finite partially ordered set with `n` elements. Functions in
`O(P)` are weakly increasing, with values in `[0,1]`. Functions in `C(P)`
are nonnegative, with sum at most one on every chain. A chain is a subset
whose elements are pairwise comparable; the empty chain contributes zero.
Coordinate volume is product Lebesgue measure on `ℝ^P`. For lattice counts
use the full coordinate lattice `ℤ^P`, including the dimension-zero case.

Write `Ω(P,m)` for the number of weakly increasing maps to `[m]`, and
`e(P)` for the number of linear extensions. A natural labeling is an
order-preserving bijection to `[n]`; descents refer to the label word of a
linear extension. The main P-partition convention is weakly increasing;
Gessel's historical survey instead uses weakly decreasing maps, so its
formulas are consumed through the opposite-poset adapter.

## Layer 1: finite-order geometry

### 1.1 The two polytopes and their vertices

Construct `orderPolytope` and `chainPolytope` as compact convex sets given
by their finite inequalities. Prove full dimension `n`; the irredundant
order facets come from minimal/maximal coordinates and cover relations,
and the chain facets from coordinates and maximal chains. Identify order
vertices with indicator functions of filters, and chain vertices with
indicator functions of antichains. Construct the filter/minimal-antichain
bijection; equal vertex counts do not imply equal face lattices.

*Needs:* Mathlib finite orders, convexity, coordinate inequalities and
finite subsets. Source: Stanley, Definition 1.1, Corollary 1.3,
Definition 2.1 and Theorem 2.2, printed pp. 10–13.

### 1.2 Transfer and its inverse

Define `φ(f)(x)=f(x)-max({0}∪{f(y):y<x})`. On an order-polytope point this
is the cover-predecessor formula, with `φ(f)(x)=f(x)` at a minimal element.
Define `ψ(g)(x)` as the maximum sum on a chain ending at `x`. Prove both
membership statements and both inverse identities. Prove continuity and
piecewise linearity by restricting to coordinate-order cells.

The zero endpoint is essential: the minimum in the printed Definition 3.1
has no value at a minimal element unless that endpoint convention is made
explicit. The native `transfer` uses a nonempty finite set with zero
inserted, and `inverseTransfer` uses a nonempty set of chain sums.

*Needs:* 1.1, finite maxima and induction over a finite poset. Source:
Stanley, Definition 3.1 and Theorem 3.2, p. 14.
Native targets: `transfer_mem`, `inverseTransfer_mem`,
`inverseTransfer_transfer` and `transfer_inverseTransfer`.

### 1.3 Integral denominators and small checks

For each positive integer `m`, prove that `mf` has integral coordinates
if and only if `mφ(f)` does; prove the reverse statement using `ψ`.
The native target is `transfer_integral`. Handle `m=0` separately when
counting dilates. For an antichain both maps are the identity. For a chain
`x<y`, transfer is `(f(x),f(y)-f(x))`, and its inverse is partial summation.
The empty poset has one point in each polytope.

*Needs:* 1.2 and finite integral maxima. Source: Theorem 3.2(b), p. 14.

## Layer 2: generating functions and volume

### 2.1 Lattice-point equality and the order polynomial

Construct the lattice-point bijection and prove for every `m≥0`
`L_O(P)(m)=L_C(P)(m)=Ω(P,m+1)`. Identify the right-hand count with the
bounded specialization of main SymmetricFunctions §5.2. Derive, for any
natural labeling, the formal identity
`Σ_(m≥0) L_O(P)(m) z^m = (Σ_(w∈LE(P)) z^des(w))/(1-z)^(n+1)`.
The same numerator holds for the chain polytope; prove independence from
the chosen natural labeling through the lattice count.

*Needs:* 1.3, main SymmetricFunctions §5.2 and formal power series.
Sources: Stanley, Theorem 4.1, p. 15; Gessel's survey, §2 equations
(2.1)–(2.3), with the opposite-poset/endpoint conventions above.

### 2.2 Coordinate cells and volume

Select the unit-cube coordinate-order cells indexed by linear extensions,
using main TopologicalCombinatorics §1.1's Kuhn cells. Prove they cover
`O(P)` and overlap only on lower-dimensional boundaries. Their individual
coordinate volumes are `1/n!`, so prove
`vol(O(P))=vol(C(P))=e(P)/n!`; transfer is unimodular on each selected
cell. This is a specialized transfer/cell comparison, not another general
triangulation or general Ehrhart theorem.

*Needs:* 1.2, 2.1, main TopologicalCombinatorics §1.1, finite measure
additivity and null hyperplanes. Source: Stanley, Corollary 4.2, p. 15.

### 2.3 Comparability invariants

Prove the chain polytope depends only on the comparability graph. Deduce
that the order polynomial and linear-extension number agree for two
posets with the same comparability graph. For the fence, derive the
coordinate-volume generating function `Σ_(n≥0) vol(C(F_n)) z^n=sec(z)+tan(z)`
from the Euler-number/linear-extension comparison. Construct the
alternating-permutation recurrence used here; prove its formal
differential equation and identify the solution with `sec(z)+tan(z)`.
The analytic/formal series adapter is explicit.

*Needs:* 2.1–2.2, finite permutation counts and formal differential equations.
Source: Stanley, Example 4.3 and Corollaries 4.4–4.5, pp. 15–16.

## Ownership and native boundaries

Main SymmetricFunctions §§5.1–5.3 owns QSym, P-partitions and their
linear-extension expansion. SymbolicMethodAndCombinatorialClasses owns
general generating-function constructions. Main TopologicalCombinatorics
owns the ambient Kuhn triangulation. EulerianPosetsAndCdIndex and
MobiusFunctionsOfLattices own incidence zeta polynomials and Möbius
invariants; their chain counts are different from the maps counted by
`Ω(P,m)`. General lattice triangulation/index reduction remains with
UnimodularTriangulationsAndKnudsenMumfordWaterman. None is reproposed.

The native file states the transfer headline on existing carriers.
Lattice-count, triangulation and volume bridges remain constructions of
Layer 2. Its `sorry` goals are specifications, not proofs.

## References and credits

- R. P. Stanley, *Two poset polytopes*, Discrete & Computational Geometry
  1 (1986), 9–23, Definitions 1.1, 2.1, 3.1; Theorems 2.2, 3.2, 4.1;
  Corollaries 1.3, 4.2, 4.4–4.5.
- I. M. Gessel, *A historical survey of P-partitions*,
  [arXiv:1506.03508](https://arxiv.org/abs/1506.03508), §2.

Jin-Cheng Guu; the sol 6.1-assisted original roadmap campaign;
AI-assisted follow-up; the Stanley and Gessel sources above.
