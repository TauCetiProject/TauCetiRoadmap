# Roadmap: order and chain polytopes

For a finite poset, construct its two integral polytopes, Stanley's transfer
map, their lattice-point generating functions and their linear-extension
volume formula. P-partitions, their decomposition over the linear extensions
and the order polynomial are those of LabelledPosetsAndRankSelection §§1.1–1.2
and 2.2; those statements are inputs here.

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
linear extension. The convention of LabelledPosetsAndRankSelection §1.1 is weakly increasing;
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

For every integer `m≥0`, prove that `mf` has integral coordinates
if and only if `mφ(f)` does; prove the reverse statement using `ψ`.
The target is `transfer_integral`; at `m=0` both sides hold with integer zero.
For an antichain both maps are the identity. For a chain
`x<y`, transfer is `(f(x),f(y)-f(x))`, and its inverse is partial summation.
The empty poset has one point in each polytope.

*Needs:* 1.2 and finite integral maxima. Source: Theorem 3.2(b), p. 14.

## Layer 2: generating functions and volume

### 2.1 Lattice-point equality and the order polynomial

Construct the lattice-point bijection and prove for every `m≥0`
`L_O(P)(m)=L_C(P)(m)=Ω(P,m+1)`. Identify the right-hand count with the
following finite set of LabelledPosetsAndRankSelection §§1.1–1.2: for a natural
labeling γ, `Ω(P,m)` counts `(P,γ)`-partitions with values below m, and the
decomposition of §1.2 there splits that set over the linear extensions. Derive,
for any natural labeling, from the generating function of the order polynomial
in §2.2 there when `n≥1`, and directly when `n=0`, the formal identity
`Σ_(m≥0) L_O(P)(m) z^m = (Σ_(w∈LE(P)) z^des(w))/(1-z)^(n+1)`.
The same numerator holds for the chain polytope; prove independence from
the chosen natural labeling through the lattice count.

*Needs:* 1.3, LabelledPosetsAndRankSelection §§1.1–1.2, 2.2 and formal power series.
Sources: Stanley, Theorem 4.1, p. 15; Gessel's survey, §2 equations
(2.1)–(2.3), with the opposite-poset/endpoint conventions above.

### 2.2 Coordinate cells and volume

Choose an identification of P with Fin n. For each permutation word w
define the unit-cube cell `0≤f(w_1)≤⋯≤f(w_n)≤1`. Own the sorting proof
that these n! cells cover the cube, and select the words that are linear
extensions to cover O(P). Prove that distinct selected cells meet only
on null coordinate-equality hyperplanes. Own their coordinate volume
`1/n!` and its determinant/finite-additivity argument. For comparison
with TopologicalCombinatorics §1.1, take N=n in its partial-sum coordinates,
base z=(0,1,…,n−1), and translate z_i to f_i=z_i−i: the n! cells in
that translated cube are the sorting cells above. For n=0 both models
are a singleton. This supplier gives finite grid cells; the real-cell
comparison, cube cover and volumes are proved here. Hence prove
`vol(O(P))=vol(C(P))=e(P)/n!`; transfer is unimodular on each selected
cell. This is a specialized transfer/cell comparison, not another general
triangulation or general Ehrhart theorem.

*Needs:* 1.2, 2.1, TopologicalCombinatorics §1.1, finite measure
additivity and null hyperplanes. Source: Stanley, Corollary 4.2, p. 15.

### 2.3 Comparability invariants

Prove the chain polytope depends only on the comparability graph. Deduce
that the order polynomial and linear-extension number agree for two
posets with the same comparability graph. For the fence, derive the
coordinate-volume generating function `Σ_(n≥0) vol(C(F_n)) z^n=sec(z)+tan(z)`
by proving that the fence linear extensions correspond to alternating
permutations, so `e(F_n)=E_n` and `vol(C(F_n))=E_n/n!`. Consume the Euler
zigzag recurrence, enumeration and formal sec+tan identity from
ClassicalArithmeticCompletion §§2.4,2.29–2.30; its §2.49 supplies the
analytic identity on |z|<π/2. Those general Euler-number results are not proved
again here. For the fence `a<b>c`, check
`vol(C)=∫_0^1(1−t)²dt=1/3=E_3/3!`.

*Needs:* 2.1–2.2; ClassicalArithmeticCompletion §§2.4,2.29–2.30,2.49;
the fence/alternating-permutation bijection just specified.
Source: Stanley, Example 4.3 and Corollaries 4.4–4.5, pp. 15–16.

## Ownership and native boundaries

LabelledPosetsAndRankSelection §§1.1–1.2 and 2.2 owns linear extensions,
`(P,γ)`-partitions, their decomposition over the linear extensions and the order
polynomial. SymmetricFunctions §§5.1–5.3 owns QSym and the expansion of the
quasisymmetric generating function of a labelled poset; it is not used here.
SymbolicMethodAndCombinatorialClasses owns general generating-function constructions.
TopologicalCombinatorics owns the simplex-grid Kuhn subdivision; §2.2 owns its real unit-cube
adapter. ClassicalArithmeticCompletion §§2.4,2.29–2.30,2.49 owns Euler-number recurrence,
alternating-permutation enumeration and the formal/analytic sec+tan identities.
EulerianPosetsAndCdIndex and MobiusFunctionsOfLattices own incidence zeta polynomials and Möbius
invariants; their chain counts are different from the maps counted by `Ω(P,m)`. General lattice
triangulation/index reduction remains with UnimodularTriangulationsAndKnudsenMumfordWaterman.

The target signatures state both lattice counts, the order-polytope volume
and equality of the two volumes, as well as the transfer identities on
existing carriers. The descent-series identity is described in §2.1;
its label-word and descent-polynomial adapters are not defined in `Suggested.lean`.
The real sorting-cell comparison is a construction target of §2.2. All `sorry`
goals are unproved specifications.

## References and credits

- R. P. Stanley, *Two poset polytopes*, Discrete & Computational Geometry
  1 (1986), 9–23, Definitions 1.1, 2.1, 3.1; Theorems 2.2, 3.2, 4.1;
  Corollaries 1.3, 4.2, 4.4–4.5.
- I. M. Gessel, *A historical survey of P-partitions*,
  [arXiv:1506.03508](https://arxiv.org/abs/1506.03508), §2.

Jin-Cheng Guu; the sol 6.1-assisted original roadmap campaign;
AI-assisted follow-up; the Stanley and Gessel sources above.
