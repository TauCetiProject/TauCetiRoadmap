# Roadmap: finite linear-constraint certificates

**Summary.** This roadmap builds exact checkers for supplied rational linear-constraint
witnesses and complete enumeration of a **specified bounded finite integer
system**. Its main result is a transport theorem: checked bounds and checked
finite coverage imply coverage of that system's integer solutions. The generator
may be an external optimizer or search program; its correctness is never a
hypothesis of the checker theorem.

Completeness is relative to the specified finite constraints and certified
coordinate bounds. The interfaces below specify the finite systems and certificates precisely.

## Conventions

Use finite index types `ι` for coordinates, `ρ` for inequality rows and `σ` for
equality rows, with decidable equality. Data are
`A : Matrix ρ ι ℚ`, `b : ρ → ℚ`, `E : Matrix σ ι ℚ`, `f : σ → ℚ`.
The rational feasible set is

```
P = {x : ι → ℚ | (∀ r, ∑ j, A r j * x j ≤ b r)
                   ∧ (∀ s, ∑ j, E s j * x j = f s)}.
```

No nonnegativity of `x` is implicit; add rows `-x_j ≤ 0` when wanted.
Integer feasibility means feasibility after coordinatewise casting `ℤ → ℚ`.
A real realization uses the same data cast into `ℝ`; rational certificate
soundness transfers by the ordered field embedding. Empty row types and the
zero-dimensional coordinate type are allowed. Finite sums over empty types are
zero, so a zero-dimensional box contains the unique empty function, rather than
zero candidates. Contradictory constant constraints can make it infeasible.

## Layer 1: exact typed witnesses

### 1.1 Rational identities and feasible points

Implement finite exact evaluation of rational rows and certify
`checkFeasible x = true ↔ x ∈ P`. Identity checking uses exact rational equality,
not a tolerance or numerical rank. A proposed identity must carry all its finite
indices and coefficients; prove the computed vector equality is the stated
coordinatewise identity. Prove reindexing invariance under explicit equivalences
of the row and coordinate types. The mathematical core consumes typed rational
data. Any serialized-data adapter must reject malformed dimensions, invalid
rational encodings and incomplete index data before invoking it; a JSON field
saying `verified: true` is not a certificate.

*Route:* finite sums and decidable equality/order on `ℚ`. No separation,
compactness, rank hypothesis or optimizer is needed.

*Needs:* finite sums and rational equality/order; Mathlib
`LinearAlgebra/Matrix/DotProduct.lean`.

*Checks:* compare the full triangle system in the examples; change one row
coefficient and reject the old identity; include empty index types.

### 1.2 Upper-bound and infeasibility witnesses

For objective `c : ι → ℚ`, an upper witness consists of `λ : ρ → ℚ` and
`μ : σ → ℚ` satisfying

```
∀ r, 0 ≤ λ r
∀ j, (∑ r, λ r * A r j) + (∑ s, μ s * E s j) = c j
value = (∑ r, λ r * b r) + (∑ s, μ s * f s).
```

Equality multipliers `μ` are unrestricted in sign. Define a decidable validator
for precisely these conditions, and prove `checkUpper ... = true` implies
`∀ x ∈ P, ∑ j, c j * x j ≤ value`. A requested looser upper bound `u` also
requires the exact check `value ≤ u`. A lower bound is the upper-witness check
for `-c`, followed by sign reversal; do not silently reverse inequalities.

An infeasibility witness has the same conditions with `c = 0` and `value < 0`.
Prove acceptance implies `P = ∅`, since feasibility would give `0 ≤ value`.
A rational feasible point and an accepted infeasibility witness cannot coexist.
These are soundness statements for a given witness, not Farkas existence claims.
The mathematical existence of these witnesses belongs to the existing
finite-rational-polyhedron supplier cited in Ownership.

*Route:* multiply each inequality by its nonnegative multiplier, add the exact
equality identities, exchange finite sums, and substitute the coefficient
identity. This also proves real-realization soundness by casting each rational
identity and comparison. No assumption that `P` is nonempty is needed for
soundness; bounds on an empty set do not prove feasibility.

*Needs:* §1.1 and finite ordered-field sum inequalities.

*Checks:* the triangle, negative equality multiplier and contradictory
one-dimensional system below; reject a negative inequality multiplier.

## Layer 2: checked bounds and finite integer coverage

### 2.1 Coordinate bounds

For each coordinate `j`, check upper witnesses for `e_j` and `-e_j` to obtain
rational bounds `l_j ≤ x_j ≤ u_j` for every feasible rational or real point.
Either transport these to integer bounds by exact ceiling/floor, or accept
integer endpoints `L_j, U_j` and check explicitly `L_j ≤ l_j`, `u_j ≤ U_j`.
Do not round an upper bound down or a lower bound up without the integer
ceiling/floor theorem. An accepted finite-coverage certificate requires two
finite endpoints for **every** coordinate. Missing bounds and an unbounded
search request yield no coverage theorem.

*Needs:* §1.2; integer-to-rational order preservation; exact ceiling/floor
or the explicit rational endpoint comparisons.

*Checks:* bounds `[0,2]` for both triangle coordinates; a missing endpoint
must prevent finite coverage.

### 2.2 Exhaustive enumeration of the specified system

Define the finite product of integer intervals
`B = ∏ j, Finset.Icc (L j) (U j)` and filter it by exact feasibility:
`S = {z ∈ B | (z : ι → ℚ) ∈ P}`. Prove

```
z ∈ S ↔ (z : ι → ℚ) ∈ P
```

under the checked global bounds. Thus `S` enumerates all and only integer
solutions of the exact finite input system. When a supplied candidate list `C`
is checked, require equality with this computed finset, not merely that every
listed candidate is feasible. Equivalently, check both containments, with the
box itself enumerated independently of `C`. Duplicate input candidates may be
normalized to a finset, but no missing candidate is accepted. If `L_j > U_j`,
that coordinate interval is empty; accepted global bounds then imply integer
infeasibility. Distinguish this from malformed data.

*Route:* membership in `Finset.pi` is coordinatewise interval membership;
coordinate-bound soundness gives inclusion of every feasible integer point in
`B`; `Finset.filter` then gives the equivalence. This theorem requires no
polyhedral integrality, vertex enumeration or integer-hull theorem. Enumeration
cost may be large; a timeout is not an accepted coverage certificate.

*Needs:* §2.1; Mathlib `Data/Finset/Pi.lean`, finite integer intervals and filter.

*Checks:* the six triangle points below; missing `(1,1)`; an empty interval;
zero coordinates and the rationally feasible system `x = 1/2`.

### 2.3 Finite permutation quotient coverage

Let `G` be a specified finite subgroup of `Equiv.Perm ι`, acting by
`(g • z)(j) = z(g⁻¹(j))`. Require a proof that it preserves `B` and feasibility.
For a finite set `R ⊆ S`, check
`∀ z ∈ S, ∃ r ∈ R, ∃ g ∈ G, g • r = z`. Prove every feasible integer solution
is represented by `R`. This is orbit **coverage**, without uniqueness. For
exactly one representative per orbit also require distinct representatives
are not in the same orbit. The finite subgroup membership/closure and action
must be established, rather than trusting an advertised group order or a list
of generators that was never closed. A generator-based implementation may use
an independently checked complete group enumeration.

*Route:* Layer 2.2 and finite orbit membership; transitivity/inverses of the
specified action establish the equivalence relation. The group can be trivial.
For an invariant predicate `Q`, prove `Q` on all feasible integer points from
`∀ r ∈ R, Q r` and `∀ g z, Q z ↔ Q (g • z)`; representatives alone do not
certify a non-invariant predicate. The action and its preservation proofs are explicit inputs.

*Needs:* §2.2; Mathlib `Algebra/Group/Action/Defs.lean`; finite permutation
subgroup and action data with the stated preservation proofs.

*Checks:* coordinate-swap coverage of the triangle; the same representative
list fails for the trivial group.

## Layer 3: residual-safe rational outer inequalities

### 3.1 Bounded coefficient perturbation

Accept an explicitly bounded real domain `D` with rational bounds
`L_j ≤ x_j ≤ U_j` for each `x ∈ D`. Given real coefficient data `a_j, β`,
rational approximations `q_j, v`, and certified rational radii `ε_j ≥ 0`,
`δ ≥ 0`, require
`|a_j - q_j| ≤ ε_j` and `|β - v| ≤ δ`. Define
`M_j = max(|L_j|, |U_j|)` and `R = ∑ j, ε_j * M_j`.
Prove, for `x ∈ D`,

```
∑ j, a_j*x_j ≤ β  →  ∑ j, q_j*x_j ≤ v + δ + R.
```

The right-hand side is a rational outer inequality, after casting to `ℝ`.
For an approximate equality use both outward inequalities (equivalently a
certified absolute residual bound). This layer consumes actual proofs of
coefficient/error bounds and a domain bound supplied by its caller. It does not
produce those proofs from floating-point output. The triangle inequality gives
the route: the discrepancy of the two linear forms is at most `R`, and
`β ≤ v + δ`. There is no analytic prerequisite for this finite estimate.

*Needs:* §1.1 finite linear forms; absolute-value triangle inequalities and
finite sums over ordered fields. Domain bounds and coefficient-error proofs
are explicit hypotheses.

*Checks:* the one-dimensional outward residual example below, including
its inward-rounding counterexample.

### 3.2 Inclusion transport

An outer relaxation only proves inclusion of the original feasible set in the
rational relaxation. It may include extra candidates; their exclusion requires
additional exact predicates and proofs supplied by the caller. A bound proved
only on the relaxation cannot be used circularly as the hypothesis establishing
that same relaxation's validity on an unbounded domain. Use an independently
certified initial domain, or check a separate simultaneous implication proof.

*Needs:* §3.1 and set inclusion/transitivity; the initial domain bound is
an explicit hypothesis independent of the derived relaxation.

*Checks:* a rational relaxation may contain points violating the original
constraint; never infer the reverse inclusion from §3.1.

### 3.3 Global affine uncertainty for nonnegative parameters

Let `p : ι → ℝ` satisfy `∀ k, 0 ≤ p k`. For each of finitely many rows j,
let `g_j : (ι → ℝ) → ℝ` be a true coefficient function and let rational
`q_jk`, `v_j`, `δ_j`, `e_jk` satisfy `δ_j ≥ 0`, `e_jk ≥ 0`. Write
`ell_j(p)=Σ_k q_jk*p_k+v_j`. Require the **global input hypothesis**

```
∀ p ≥ 0, |g_j(p)-ell_j(p)| ≤ δ_j + Σ_k e_jk*p_k.
```

All rational data in this formula are cast to ℝ. The hypothesis holds on the
entire nonnegative orthant; it is not an error estimate obtained only after
assuming a finite parameter box. Prove the necessary outer inequality

```
p ≥ 0 ∧ g_j(p) ≥ 0  →  -Σ_k (q_jk+e_jk)*p_k ≤ v_j+δ_j.
```

*Route:* the absolute-error inequality gives
`g_j(p) ≤ ell_j(p)+δ_j+Σ_k e_jk*p_k`. Combine this with `0 ≤ g_j(p)`,
expand the affine expression, and rearrange. Thus every true feasible p
satisfies the rational row `A_jk=-(q_jk+e_jk)`, `b_j=v_j+δ_j`.
Include the explicit rows `-p_k ≤ 0` for nonnegativity and any independently
proved exact equality rows `E p=f`. This proves inclusion in the resulting
rational outer system; it does not prove the converse or equality with the
true feasible set.

For complex true coefficients `z_j(p)`, assume instead
`‖z_j(p)-(ell_j(p):ℂ)‖ ≤ δ_j+Σ_k e_jk*p_k` globally for p≥0, together
with the true constraint `Re(z_j(p)) ≥ 0`. First prove
`|Re(z_j(p))-ell_j(p)| ≤ ‖z_j(p)-(ell_j(p):ℂ)‖`, then apply the real
inequality above. Nonnegativity of a complex norm is not a substitute for
the real-part constraint. If the true condition also requires zero imaginary
part, that condition remains an independent input; the real-part relaxation
does not establish it.

If an input error estimate uses a nonnegative rational constant `c_j` times the finite
sup norm of p, prove `‖p‖∞ ≤ Σ_k p_k` **under p≥0** before taking
`e_jk=c_j`. Each `|p_k|=p_k` and each coordinate is bounded by that
nonnegative sum. This optional transport needs the nonnegative-parameter
hypothesis explicitly; the inequality is false for arbitrary signed p.
The global error proof itself is supplied by the caller, not inferred from
floating-point output or an unverified finite sample.

Now consume §1.2's supplied upper witness for a coordinate t of this exact
rational outer system: check `λ ≥ 0`, unrestricted equality multipliers μ,
`λA+μE=e_t`, and `λb+μf ≤ u`. Its real-cast soundness and the inclusion
just proved give `p_t ≤ u` for every true feasible p, **without a prior
boundedness assumption**. The lower bound is already `p_t ≥ 0`. If checked
finite upper bounds exist for all coordinates, §2.1 can produce an integer
box for independently known integer parameters, and §2.2 enumerates the outer
system in that box. The uncertainty hypothesis alone does not assert that
such upper witnesses exist or that the outer system is bounded.

Integrality of the true coefficients `g_j(p)`, imaginary-part conditions in
the complex case, and integrality of p must be proved separately whenever used. An enclosure
with nonzero width, or inclusion in a rational outer system, does not establish
any of them. Finite enumeration remains complete for the specified outer
constraints; deciding additional true constraints needs their own exact proofs.

*Needs:* §1.1 finite rational linear forms; real absolute-value inequalities,
complex real-part/norm comparison and finite nonnegative sums; §1.2's rational
upper-witness theorem and its real cast. The global error hypotheses and any
exact equalities are explicit inputs. No bound from §§2.1 or 3.1 is needed to
establish these outer rows.

*Checks:* on p≥0, take `ell(p)=1-p`, `g(p)=1-3p/4`, `δ=0`, `e=1/4`.
The global error is p/4, so g≥0 implies `(3/4)p ≤ 1`. An upper witness
with row multiplier 4/3 gives `p ≤ 4/3`; no starting box was assumed.
Replacing the outer row by `ell(p) ≥ 0` would wrongly exclude the feasible
endpoint p=4/3. With q=-1 and e=1, the derived row has zero coefficient and
does not supply an upper bound. A bound verified only on an assumed box cannot
serve as this global input. For a signed parameter p=-1, the sup-norm versus
sum inequality fails. A nonnegative real-part enclosure does not prove an
unknown imaginary-part condition or integrality.

## Exact examples and rejection controls

For `P = {(x,y) | -x ≤ 0, -y ≤ 0, x+y ≤ 2}` over `ℚ`, the upper witness for
`x` has multipliers `(0,1,1)`, giving `-y+(x+y)=x` and bound `2`. For `y`, use
`(1,0,1)`. Lower witnesses use the first two rows. The integer box is `[0,2]²`
and the accepted feasible set is exactly
`{(0,0),(0,1),(0,2),(1,0),(1,1),(2,0)}`. Coordinate swap preserves the system
and box; `{(0,0),(0,1),(0,2),(1,1)}` covers its four orbits.

For the equality system `x = 1`, the witness for `-x ≤ -1` uses equality
multiplier `-1`. A validator requiring `μ ≥ 0` would wrongly reject it. For
`x ≤ 0` and `x ≥ 1`, multipliers `(1,1)` give zero left-hand side and value
`-1`, certifying rational infeasibility. For `x = 1/2`, integer enumeration
can be empty although the rational feasible set is not.

Required controls: alter a coefficient identity or bound and reject; supply a
negative inequality multiplier and reject; omit `(1,1)` from the triangle's
candidate list and reject completeness; supply only the identity permutation
but the four swap representatives and reject orbit coverage; omit one
coordinate bound and return incomplete; submit malformed rational data and
reject decoding. Reordering rows with their coefficients must preserve results.
An empty-row one-dimensional system is unbounded and cannot pass finite
coverage; the zero-dimensional empty-row system has one solution. Unknown,
unbounded, incomplete, interrupted and tampered results never manufacture an
accepted proof. Each control tests the stated validation boundary, not the
correctness of a certificate generator.

For residual control, on `0 ≤ x ≤ 2`, let `q=1`, `v=1`, `ε=1/10`, `δ=0`.
Every inequality `a*x ≤ 1` with `|a-1| ≤ 1/10` implies `x ≤ 6/5`. The inward
replacement `x ≤ 1` is invalid: `a=9/10`, `x=10/9` satisfies the original.

## Dependency DAG and implementation files

Planned code belongs under
`TauCeti/Optimization/FiniteLinearConstraintCertificates/`:

| Module | Targets | Direct predecessors |
| --- | --- | --- |
| `Basic.lean` | finite system, exact identity/feasibility checks | Mathlib rational arithmetic, matrix sums |
| `Witness.lean` | upper/lower/infeasible witness soundness; casts | `Basic` |
| `Bounds.lean` | checked coordinate bounds, integer endpoint transport | `Witness`, Mathlib interval/order API |
| `Enumeration.lean` | box membership, exact candidate-set equality | `Bounds`, Mathlib finite products/filter |
| `OrbitCoverage.lean` | coverage and invariant-predicate transport | `Enumeration`, finite permutation actions |
| `OuterInequalities.lean` | finite residual estimate and inclusion | `Basic`, ordered-field absolute-value bounds |
| `AffineUncertainty.lean` | global nonnegative-parameter outer rows, real-part transport and supplied coordinate-bound transport | `Basic`, `Witness`, finite absolute-value/norm and nonnegative-sum inequalities |

`OuterInequalities` has no dependency on enumeration or witness existence.
A caller may feed its proved rational relaxation into `Witness → Bounds →
Enumeration`. There is no reverse edge. The present DAG's soundness targets
use finite algebra alone; witness existence remains with existing suppliers.

The §3.3 branch establishes global outer rows using `Basic` and its explicit
global error inputs, then uses the independent `Witness` theorem to transport
coordinate bounds. `AffineUncertainty` never depends on `Bounds`, enumeration,
or §3.1's bounded-domain residual estimate. Its proved bounds may subsequently
be passed to the existing `Bounds` and `Enumeration` consumers. This direction
avoids deriving an error estimate from the very box it is meant to justify.


## Scope and ownership

The existing main roadmap
[TensorProductCombinatorics §1.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/0f321cb99e1ba9d81ee836ffa1f1e3981d5735b0/TauCetiRoadmap/TensorProductCombinatorics/README.md)
owns finite rational-polyhedron adapters, Fourier–Motzkin/equality elimination,
rational feasible witnesses, denominator clearing and the Farkas certificate
with unrestricted equality multipliers. Its §1.5 owns the specialized bounded
vector-partition fibre enumeration. We consume those mathematical interfaces;
we own a checker for supplied data and generic finite-box/orbit coverage.
[ConvexAnalysisAndDuality §§1.4, 5.3](https://github.com/TauCetiProject/TauCetiRoadmap/blob/0f321cb99e1ba9d81ee836ffa1f1e3981d5735b0/TauCetiRoadmap/ConvexAnalysisAndDuality/README.md)
owns Farkas' lemma and linear-programming duality. We neither reprove their
existence/completeness theorems nor require strong duality for witness soundness.

[IntegerPolyhedraAndTotalUnimodularity](https://github.com/TauCetiProject/TauCetiRoadmap/blob/0f321cb99e1ba9d81ee836ffa1f1e3981d5735b0/TauCetiRoadmap/IntegerPolyhedraAndTotalUnimodularity/README.md)
owns integral vertices and total unimodularity; no such hypothesis is needed
here. The open IntegerHullsAndChvatalGomoryCuts PR #4685 owns integer Farkas,
integer hulls, cuts and TDI; ParetoEfficiencyAndScalarization #4756 consumes
Farkas for scalarization. Neither is a dependency or an implementation target
here. The checker does not infer integer infeasibility from real infeasibility's
converse: an integer-empty system can have rational solutions.

## Exact supplier contracts

### From Mathlib

Use finite rational dot-product algebra from `LinearAlgebra/Matrix/DotProduct.lean`, matrix-vector evaluation through Mathlib matrix imports, dependent finite products from `Data/Finset/Pi.lean`, and permutation actions from `Algebra/Group/Action/Defs.lean`. Integer interval membership and rational-to-real order preservation provide the finite-box and cast adapters.

### From other roadmaps

TensorProductCombinatorics §1.3 supplies the finite rational-polyhedron and unrestricted equality-multiplier Farkas statements; ConvexAnalysisAndDuality §§1.4, 5.3 supplies general alternatives and duality. The supplied-witness soundness proofs here use finite algebra and do not require their existence statements.

## References

- Stephen Boyd and Lieven Vandenberghe, *Convex Optimization* (2004), public
  author-hosted book: <https://web.stanford.edu/~boyd/cvxbook/>. Bibliographic
  background on duality; only the public author page was read for this citation.
  The target is fully derived by the elementary finite-sum argument in §1.2;
  no theorem locator or strong-duality result from this book is used.
- Volker Kaibel, *Basic Polyhedral Theory*, arXiv:1001.2161,
  <https://arxiv.org/abs/1001.2161>. Theorem 1(i), read in the
  [public full-text rendering](https://ar5iv.labs.arxiv.org/html/1001.2161),
  states the alternative for `Ax ≤ b`: either feasibility or a nonnegative
  multiplier with `λᵀA = 0` and `λᵀb < 0`, but not both. We use its obstruction
  convention; the checker soundness proof above is elementary. Equality
  multipliers are handled by the exact `μE` identity; existence remains with
  the existing main supplier. Kaibel is a public survey, and the article
  attributes the classical alternative to Farkas and Minkowski.
- The main roadmap supplier statements linked above are the checked ownership
  source. Generic theory and specialized vector-partition counting stay with
  their existing owners.

Scope selected by Jin-Cheng Guu (@jcguu95), extending the original Sol 6.1-assisted roadmap work. Codex assistance supported drafting and source review; the mathematical sources are the public texts above.
