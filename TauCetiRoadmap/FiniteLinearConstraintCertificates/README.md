# Roadmap: finite linear-constraint certificates

**Summary.** This roadmap builds exact checkers for supplied rational linear-constraint
witnesses and complete enumeration of a **specified bounded finite integer
system**. Its main result is a transport theorem, including conditional coverage of actual-object parameter keys: checked bounds and checked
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

### 3.4 Uniform actual-object inclusion and boundedness gates

#### 1. An actual-object relation suffices

Let X be any type, `Adm : X → Prop`, and let `key : X → (Fin d → ℝ)`.
For finitely many selected rows let `a_j : X → ℂ`. Supply rational affine data
`q_jk,v_j,δ_j,e_jk`, with `δ_j≥0` and `e_jk≥0`. Put

`ell_j(p)=Σ_k q_jk p_k+v_j`.

Assume, for every F satisfying Adm, that its actual key p is nonnegative,
`Re(a_j(F))≥0`, and

`‖a_j(F)-(ell_j(p):ℂ)‖≤δ_j+Σ_k e_jk p_k`.

The error estimate is uniform over all such actual F, independently of a
parameter box. It need not define a coefficient function at unrealizable keys,
prove that every key is realized, or assume key injectivity. The stronger
orthant-indexed hypothesis in existing §3.3 remains a valid sufficient special
case; this relative formulation avoids demanding an unnecessary existence theorem.

Real-part contraction gives `Re(a_j(F))≤ell_j(p)+δ_j+Σ_k e_jk p_k`.
Combining with nonnegativity and rearranging gives

`-Σ_k(q_jk+e_jk)p_k≤v_j+δ_j`.

Thus A has row `A_jk=-(q_jk+e_jk)`, and b has entry `v_j+δ_j`.
Add explicit rows `-p_k≤0` and any separately proved exact equalities `E p=f`.
Every admissible actual object's key satisfies this same rational-data system
cast to ℝ. No reverse inclusion, integrality, zero imaginary part or realizability
of an outer feasible key follows.

The argument uses only the error estimate at the actual key being considered.
An estimate valid solely inside a proposed box cannot establish this global
inclusion unless membership in that box is independently proved first.

**Controls.** An empty admissible family makes inclusion vacuous, without
implying that its outer system is empty. Two distinct actual objects with the
same key can both satisfy the inclusion; injectivity is a separate interface.
For the supplied scalar family `g(p)=1-3p/4`, `ell(p)=1-p` and error p/4 on
p≥0, the row is `3p/4≤1`; the feasible endpoint p=4/3 must be retained.

#### 2. Complete bound witnesses for the resulting system

For each coordinate t independently check the existing upper-witness identities

`λ≥0`, `λA+μE=e_t`, `λb+μf≤u_t`,

and the corresponding identities with objective `-e_t` to obtain a lower bound
`l_t≤p_t`. Equality multipliers have either sign. This is the exact system after
the error relaxation, not its unrelaxed center. Under p≥0 the added `-p_t≤0`
row itself supplies a lower witness with bound zero; a tighter lower bound
requires its own valid witness.

Existing §1.2 proves these bounds over the real realization. Existing §2.1
then gives an integer box for keys independently known to be integers, using
exact ceiling/floor or outward integer endpoints. Bounds are required for
every coordinate before finite coverage may be claimed. An empty box with
valid global bounds implies no admissible integer key, not malformed input.

The error estimates and bound certificates are independent logical inputs.
No optimizer output, approximate dual vector or unproved claim of boundedness
can replace the exact identities and inequalities.

#### 3. Recession witnesses and an honest unknown outcome

For this exact rational outer system a supplied recession certificate consists
of rational p₀,d and a coordinate t with

`A p₀≤b`, `E p₀=f`, `A d≤0`, `E d=0`, `d_t>0`.

For every real s≥0, `p₀+s d` satisfies the real outer system and its t-coordinate
tends to +∞. When nonnegative-coordinate rows are present, `A d≤0` includes
`d≥0`. A negative d_t yields the corresponding lower unbounded direction.
The feasible base point is essential: a direction alone does not prove that
the polyhedron is nonempty or unbounded.

Such a positive-direction certificate contradicts every valid finite upper
witness for e_t: taking its exact coefficient identity against d gives
`d_t=λ(A d)+μ(E d)≤0`. This elementary contradiction is a consumer of the
existing dual identities, not linear-programming duality or an existence claim.

Unboundedness concerns the outer relaxation. It does not prove infinitely
many admissible actual objects or that any point of this ray is realized.
It also does not imply that tightening a particular numerical certificate
will necessarily remove the ray. Better precision is not a termination theorem.

A checker may report one of the following only with the corresponding data:

- **Bounded:** complete exact coordinate upper/lower witnesses.
- **Infeasible:** an accepted existing zero-objective negative-value witness.
- **Outer-unbounded:** a checked feasible base point and recession direction.
- **Unknown:** no sufficient checked certificate; no finite coverage conclusion.

These are sound outcomes for supplied certificates. They do not assert that
an algorithm must find one of the first three in finite time. Different
coordinate directions may be represented by separate recession certificates.
Bounds on an empty feasible set can coexist with an infeasibility certificate;
the labels are not a claim of mutually exclusive mathematical properties.
A reporting policy can prioritize infeasibility. In dimension zero the bounds
are an empty family and the box has one empty key; there is no recession
coordinate, and constant constraints decide whether that key is feasible.

**Controls.** For p≥0 with no upper row, p₀=0,d=1 gives a positive ray. The
equation p=0 rejects d=1 via E d≠0. The empty system `0*p≤-1,p≥0` admits
the direction d=1 in its homogeneous inequalities but has no feasible base
point; checking d alone must not label it unbounded.
For `p≤1`, the proposed d=1 fails A d≤0. A valid upper witness and a valid
positive recession witness for the same system and coordinate cannot coexist.

## Layer 4: actual-key candidate-superset completeness

### 4.1 Actual objects and an independently integral key

Let X be a type of actual objects, Adm : X → Prop their specified admissibility
predicate, and key : X → (ι → ℤ), with finite coordinate type ι. Require
`Adm F → ∀ t, 0 ≤ key F t`. The integer-valued type represents an independently
proved integrality theorem: an adapter from real/complex Fourier coefficients
must prove integrality and equality to this key. A narrow enclosure is not that
proof. Fix every representation, basis, weight, cusp, exponent gauge, pole bound,
normalization and coefficient-index convention used to define X and key.

No injectivity or surjectivity of key is required for candidate coverage. In
particular distinct F may have the same key. If later identification of objects
is requested, consume a separately applicable uniqueness theorem, such as
VectorValuedModularFunctions §3.2 under its unitary weight-zero hypotheses,
or an independently injective selected coefficient map. The exponent-dependent
principal map of PrincipalPartsOfVectorValuedModularForms is not automatically
the augmented actual-nonpositive-exponent key. Neither theorem realizes every
integer vector as an object.

For finitely many tested rows j, let z_j : X → ℂ be true coefficients or other
specified actual scalar quantities, and assume `Adm F → 0 ≤ Re(z_j F)`.
Let q_jt,v_j,δ_j,e_jt be rational numbers with δ_j,e_jt ≥ 0. With
`p=(key F : ι → ℝ)`, require the proved pointwise bound for EVERY admissible F:

`‖z_j F - (Σ_t q_jt*p_t + v_j : ℂ)‖ ≤ δ_j + Σ_t e_jt*p_t`.

The quantifier has no prior parameter box. Different objects having the same
key need not have the same z_j. Thus this input deliberately avoids assuming a
globally defined coefficient function on every real key. The elementary
pointwise inequality of FiniteLinearConstraintCertificates §3.3 applies to
each actual F, without inventing a realization of arbitrary parameters.
The separately drafted actual-form affine enclosure adapter may supply this
bound only after its analytic and exact coordinate hypotheses are checked.

For optional equality rows require actual exact identities `E p=f`, with
rational matrix E and rational f. Do not turn a nonzero interval width into
an equality, a zero imaginary part, or integrality.

### 4.2 Exact rational outer inclusion

Define A_jt=−(q_jt+e_jt), b_j=v_j+δ_j and add the rows −p_t≤0.
Include only the independently proved equality rows. Let P be this complete
specified rational system `A x≤b, E x=f`. Its real-cast version is P_R.

For every admissible F, the real-part norm comparison gives
`0≤Re(z_j F)≤Σ_t(q_jt+e_jt)p_t+v_j+δ_j`, hence p∈P_R.
Since p is the cast of key F and ALL defining data are rational, ordered-field
cast reflection gives `(key F : ι → ℚ)∈P`. FiniteLinearConstraintCertificates
§§1.1,3.3 supply this algebra, including the sign of each outward row.

This is inclusion of actual keys in an outer feasible set. It does not give
equality with the actual key set. Extra outward rows are legitimate only with
their own proof for every admissible F; an unsupported row can lose an object.

### 4.3 Supplied dual bounds and exact integer box

For EVERY coordinate t supply checked rational upper witnesses for e_t and
−e_t, as in FiniteLinearConstraintCertificates §§1.2,2.1. Inequality
multipliers are nonnegative; equality multipliers have unrestricted sign;
the coefficient identity and value comparison use exact rational arithmetic.
Alternatively the lower endpoint is zero from the explicitly included
nonnegativity row. Let resulting rational bounds be l_t≤x_t≤u_t on P.

Choose finite integer endpoints L_t,U_t. Either use
L_t=ceil(l_t), U_t=floor(u_t), with the integer rounding theorem, or check
the weaker safe comparisons `(L_t:ℚ)≤l_t` and `u_t≤(U_t:ℚ)`.
Define `B=∏_t Finset.Icc L_t U_t`. Then `Adm F → key F∈B`.
Every coordinate requires its finite endpoints. No error estimate, outer
inclusion, optimizer result or partial set of dual witnesses asserts that
the remaining endpoints exist. An inconsistent box can certify emptiness only
after the global bound proof; malformed encodings are rejected separately.

### 4.4 Exhaustive checker contract

Let `S={p∈B | (p:ι→ℚ)∈P}` using the complete exact feasibility checker.
Consume FiniteLinearConstraintCertificates §2.2 to obtain
`p∈S ↔ (p:ι→ℚ)∈P`, under the checked global endpoints.
An untrusted generator proposes a finite candidate set C. Acceptance requires
`C=S`, not just `C⊆S`. Both containments are decidable over the independently
constructed finite box; duplicate list entries may normalize to a finset.

A certificate-oriented equivalent checker may avoid requiring the generator
to perform the traversal, but the checker still accounts for EVERY p∈B:

- Check each p∈C lies in B and satisfies every inequality and equality.
- For every p∈B\C check a concrete exclusion: a named inequality row with
  exact value greater than b_j, or an equality row with exact unequal value.
- Validate the complete coordinate and row types and every claimed index.

The two checks imply C=S.

Additional exact predicates Q_j on keys are permitted only with separate proofs `Adm F → Q_j(key F)` and exact deciders. Replace S by the independently computed filter of B satisfying P and every Q_j, and account for every omitted point by a proved failure of P or one Q_j. The same forward no-loss proof then applies to actual keys; this variant is not completeness for all integer points of P alone. A predicate on actual objects does not descend to keys without its own theorem.

 Row exclusion soundness is direct rational order and
equality. There is no accepted 'not visited', missing record, timeout, residual
tolerance, advertised candidate count or generator assertion. A compressed
coverage certificate needs an additional exact partition/cover theorem and
sound exclusion for each covered cell; it is outside this bounded target.

Conclusion: `Adm F → key F∈C`. This finite superset theorem is complete for
actual objects even when C contains vectors that no admissible object realizes.
It supplies no decision procedure for additional untested or all-degree
conditions. If C is empty, it does prove `¬∃F, Adm F` by the forward inclusion.

### 4.5 Checked finite orbit coverage

For the existing supplier's immediate scope, use a specified finite subgroup
G≤Equiv.Perm ι and the action `(g•p)_t=p_(g⁻¹t)`. Prove it preserves B and
the restricted predicate `∀p∈B, p∈P ↔ g•p∈P`, including equality rows.
Global preservation of P is a stronger sufficient hypothesis, as in the
existing supplier. Exact row identities may prove that stronger hypothesis;
complete finite checks on B prove only the restricted predicate needed here.
Neither an advertised group order nor an
unclosed generator list establishes the finite subgroup or action law.
For the unfiltered case, these hypotheses make C=S stable under G. If §4.4 adds necessary key predicates Q_j, also require preservation on B of the full predicate `p∈P ∧ ∀j, Q_j(p)` (for example, each Q_j is invariant on B∩P). Preservation of P alone does not make a Q-filtered S stable. Without this extra hypothesis an explicitly checked orbit-cover relation may still prove forward coverage, but no quotient of the filtered set is inferred. Choose R⊆C and check

`∀p∈C, ∃r∈R, ∃g∈G, g•r=p`.

FiniteLinearConstraintCertificates §2.3 yields
`Adm F → ∃r∈R, ∃g∈G, g•r=key F`.
This retains the orbit of every actual key. It does not say r itself is
realized. To assert that, separately supply an action on X preserving Adm,
the group law, and `key(g•F)=g•key F`. Applying g⁻¹ to F then realizes r.
To obtain one representative per key orbit also check pairwise orbit
inequivalence of distinct r∈R. To classify actual objects one still needs key
injectivity or the appropriate equivalence version. A non-permutation action
requires a separately proved adapter and is not silently covered by §2.3.

An exact predicate Q on keys transfers from R to all actual keys only when
`Q(g•p)↔Q(p)` is proved for the specified action. A non-invariant predicate
must be checked on every relevant orbit element. Actual-object predicates do
not descend to keys without an independent factorization or realization proof.

### 4.6 End-to-end theorem and proof route

Proposed interface `actual_key_mem_checked_candidates` takes the actual-key
integrality/nonnegativity and analytic row proofs, exact equality proofs,
complete dual endpoint certificates, and C=S checker acceptance. It concludes
`∀F, Adm F → key F∈C` by outer inclusion → integer cast → box → filter → C.

Proposed interface `actual_key_orbit_covered` additionally takes the specified
finite action/preservation and accepted R⊆C/orbit coverage. It concludes
`∀F, Adm F → ∃r∈R, ∃g∈G, g•r=key F`.

These are short composition targets. Their proof obligations retain all actual
function, coordinate, index, norm, tail and strict-contraction assumptions from
the enclosure supplier. No generic Fourier/Neumann/enumeration theorem is rebuilt.

### 4.7 Exact controls and dependency boundaries

Use the existing triangle P: x,y≥0, x+y≤2, B=[0,2]^2. It has six integer
points; deleting (1,1) while keeping every listed point feasible must fail C=S.
For swap symmetry the four representatives (0,0),(0,1),(0,2),(1,1) cover;
the same four fail for the trivial group. Require symmetry to preserve the
actual chosen box, not just the rational inequalities.

For x=1/2 the real and rational system is feasible but S is empty; this does
not imply a real system is empty. For a single nonnegative unbounded coordinate
and no upper witness, no finite-coverage certificate is accepted. With zero
coordinates B contains the unique empty function and all constant rows must
still be checked. Contradictory constant rows exclude it. No coordinates means
there are no missing coordinate bounds, rather than zero candidate vectors.

If no admissible objects exist, all forward key coverage statements hold
vacuously even with a nonempty C. If two actual objects share a key, coverage
still holds and injectivity fails. If the subgroup preserves P but not B,
the restricted enumeration action is not the supplier's action. A false row
without the outward uncertainty term can exclude an actual endpoint.

DAG: actual carrier + fixed key + independently proved admissibility facts +
pointwise analytic enclosure → rational outer rows; outer rows + supplied dual
witnesses → complete integer endpoints; endpoints + exact finite traversal →
C=S; C=S + finite action/preservation + orbit check → R coverage.
The analytic row proof has no reverse dependence on the parameter box. The
key uniqueness/existence branches remain independent of finite enumeration.

### 4.8 Suppliers, source qualification and remaining obligations

- FiniteLinearConstraintCertificates §§1.1–1.2,2.1–2.3,3.3: exact row/witness
  validators, integer box/filter and finite permutation orbit coverage,
  pointwise real/complex outward inequality. These remain their existing owner.
- CertifiedModularFunctionComputation §§1.1–3.5 and CertifiedFourierApproximation:
  conditional full-series coefficient estimates, actual matrix entry enclosures,
  chosen minor inverse bounds and κ<1. They supply analytic hypotheses only
  after actual scaled-key coordinate transport and rational outward rounding.
- VectorValuedModularFunctions §3.2: optional augmented-principal uniqueness
  under its stated unitary weight-zero setting. ModularRepresentationCertificates
  supplies exact fixed representation/basis contracts; no second presentation
  or central or unitarity assumption is inferred here.
- PrincipalPartsOfVectorValuedModularForms: exponent-gauge principal maps and
  conditional reconstruction have distinct exact hypotheses; no trace-only
  bijectivity or automatic realization enters this theorem.

This composition consumes the named supplier contracts and makes
no additional primary-paper theorem claim. Public mathematical references
remain those precisely qualified in these supplier roadmaps. The independent
derived composition and checker contract above need only their supplied
statements and finite logic/order.

Implementation requires an exact actual-object key/index definition and its
independent integrality/nonnegativity proof, the uniform actual-form enclosure
adapter, every coordinate's accepted finite bound, complete checker input
validation, and the specified symmetry/preservation proofs. These are explicit
inputs/implementation targets, not requests to infer them from computation.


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
| `ActualOuter.lean` | §3.4 actual-object relative error → rational outer inclusion without realization at every p | `Basic`, `Witness`, supplied uniform actual-object inequalities |
| `RecessionWitness.lean` | §3.4 feasible base and exact homogeneous direction → outer unboundedness, not actual-family infinitude | `Basic`, finite matrix/order arithmetic |
| `ActualKeyCoverage.lean` | Layer 4 actual integer key → checked box/filter/orbit representative; optional proved necessary key predicates | `ActualOuter`, `Bounds`, `Enumeration`, `OrbitCoverage` |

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


`ActualOuter` has no edge from `Bounds`, `Enumeration` or survivor existence. Its certified outer rows feed the existing bound/filter consumers. `RecessionWitness` is an alternative supplied certificate outcome; it is not a prerequisite for coordinate bounds. `ActualKeyCoverage` only composes forward inclusions. Realization and key-injectivity remain separate suppliers.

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

The actual-object branch consumes uniform affine bounds from CertifiedModularFunctionComputation §3.5 when that source is used; the existing rational checker core does not depend on analytic reconstruction. Complete candidate coverage precedes survivor existence. Exact image equality additionally needs an actual admissible realization of every retained key, and distinguishing actual objects additionally needs the applicable key-injectivity or equivalence theorem.
