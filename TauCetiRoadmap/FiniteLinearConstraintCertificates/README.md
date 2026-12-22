# Roadmap: finite linear-constraint certificates

**Summary.** Complete rational upper/lower witnesses for every coordinate put
all integer solutions of the specified finite system `Ax≤b, Ex=f` in its integer
box (`integer_solution_mem_box`). For independently integral actual keys, a
uniform actual-object affine error bound and nonnegative actual real part imply
the rational outward row `−(q+e)·key≤v+δ` (`actual_relative_affine_outer`,
§§4.1–4.2). This specializes the real-key implication of §3.4 part 1 and reflects
the rational-to-real casts. Actual integer-key outer
inclusion, complete coordinate witnesses, an independently necessary key predicate Q
and exact filtered-box equality imply candidate inclusion
(`actual_key_mem_checked_candidates`); an explicit finite orbit cover then gives
representatives. These consume the existing witness soundness/Farkas declarations
in `TauCeti/Geometry/Convex/Cone/Farkas.lean`.

Completeness is relative to the specified finite constraints and certified
coordinate bounds. A candidate superset does not assert survivor realization
or actual-object existence. Validator equivalences are sanity checks on the
exact Bool/Prop interfaces; the two §4.6 targets compose the finite-box theorem.
The generic §4.8 equivalence is a separate conditional composition of supplied
no-loss, cover, action, injectivity and actual-lift hypotheses.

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

Define finite exact evaluation of rational rows and prove
`checkFeasible x = true ↔ x ∈ P`. Identity checking uses exact rational equality,
not a tolerance or numerical rank. A proposed identity must carry all its finite
indices and coefficients; prove the computed vector equality is the stated
coordinatewise identity. Prove reindexing invariance under explicit equivalences
of the row and coordinate types. All data have the specified finite types; the validator is equivalent to the
stated rational predicate.

*Route:* finite sums and decidable equality/order on `ℚ`. No separation,
compactness or rank hypothesis is needed.

*Needs:* finite sums and rational equality/order; Mathlib
`Data/Matrix/Mul.lean`.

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

Equality multipliers `μ` are unrestricted in sign. Define a decidable validator equivalent to precisely these conditions. Consume
`Matrix.vecMul_add_vecMul_dotProduct_le` to deduce
`∀ x ∈ P, ∑ j, c j * x j ≤ value`. A requested looser upper bound `u` also
requires the exact check `value ≤ u`. A lower bound is the upper-witness check
for `-c`, followed by sign reversal; do not silently reverse inequalities.

An infeasibility witness has the same conditions with `c = 0` and `value < 0`.
Consume `Matrix.not_exists_mulVec_le_and_mulVec_eq_iff` to deduce `P = ∅`;
feasibility would give `0 ≤ value`.
A rational feasible point and an accepted infeasibility witness cannot coexist.
These are soundness statements for a given witness, not Farkas existence claims.
`Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq` already gives
upper-witness existence on a nonempty system.
`Matrix.exists_mulVec_le_and_mulVec_eq_map_iff` already transfers feasibility
along an order-preserving field embedding. These are native suppliers, not
new targets here; no nonemptiness hypothesis is needed for witness soundness.

*Route:* the validator equivalence exposes the exact native witness hypotheses;
apply native soundness, then substitute the coefficient identity and value bound.
Its ordered-semiring formulation also applies to rational data cast into ℝ. No assumption that `P` is nonempty is needed for
soundness; bounds on an empty set do not prove feasibility.

*Needs:* §1.1; the four native declarations in From Tau Ceti below. Only the
validator equivalence and the concrete transport interface are owned here.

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
finite endpoints for **every** coordinate. The theorem requires a complete family of endpoint witnesses.

*Needs:* §1.2; integer-to-rational order preservation; exact ceiling/floor
or the explicit rational endpoint comparisons.

*Checks:* bounds `[0,2]` for both triangle coordinates; the theorem has a bound for every coordinate.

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
normalized to a finset, but no missing candidate is accepted. If `L_j > U_j`, that interval is empty and the global bounds imply integer
infeasibility.

*Route:* membership in `Fintype.piFinset` is coordinatewise interval membership;
coordinate-bound soundness gives inclusion of every feasible integer point in
`B`; `Finset.filter` then gives the equivalence. This theorem requires no
polyhedral integrality, vertex enumeration or integer-hull theorem. 

*Needs:* §2.1; Mathlib `Data/Fintype/Pi.lean`, finite integer intervals and filter.

*Checks:* the six triangle points below; missing `(1,1)`; an empty interval;
zero coordinates and the rationally feasible system `x = 1/2`.

### 2.3 Finite permutation quotient coverage

Let G be a specified finite subgroup of `Equiv.Perm ι`, acting by
`permute g z j = z (g⁻¹ j)`. For a finite R require
`∀z∈S, ∃r∈R, ∃g∈G, permute g r=z`. This relation and §2.2 imply
that R covers every feasible integer point; forward coverage requires no
preservation hypothesis. An invariant predicate Q transfers from R to all
such points when `Q (permute g z) ↔ Q z` for every specified g,z.

For a quotient *inside S*, require feasibility preservation on B. Under the
complete bounds of §§2.1–2.2, every feasible integer point already belongs to B;
therefore every feasible translate returns to B, without global preservation of
the entire box. For an uncertified box, box preservation is a sufficient extra
hypothesis. R⊆S is needed for representatives to be inside this quotient, not for
the forward cover implication alone. Pairwise orbit inequivalence gives one
representative per orbit. G is the specified subgroup; its finiteness follows
from finite ι, without a separate finite-group hypothesis in the cover theorem.

*Needs:* §2.2; finite permutation subgroups and inverses;
Mathlib `Algebra/Group/Action/Basic.lean`, `arrowAction`, is the corresponding
function action and is a local instance there. The acceptance statements use
an explicit `permute` formula, so require no unstated global function-action instance.

*Checks:* coordinate-swap coverage of the triangle; the same four representatives
fail for the trivial group; forward cover versus stable quotient are distinct conclusions.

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
certified absolute residual bound). Coefficient/error bounds and an independently proved domain bound are
explicit hypotheses. The triangle inequality gives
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
nonnegative sum. This transport needs the nonnegative-parameter
hypothesis explicitly; the inequality is false for arbitrary signed p.
The global error estimate is an explicit hypothesis.

The row rearrangement itself uses only the given error inequality and
nonnegative actual real part. Nonnegative parameters are used for the additional
rows −p_k≤0 and the finite sup-norm-to-sum estimate. δ,e≥0 are conventions
for nonnegative error radii; multiplying the sup-norm estimate requires its
nonnegative coefficient c_j. They are not needed as
extra hypotheses for the single derived row. The integer-key declaration in
§§4.1–4.2 accordingly omits those three redundant sign binders.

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
orthant-indexed hypothesis in §3.3 remains a valid sufficient special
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

*Needs:* §1.1, finite real-part/norm inequalities and ordered-field sums; the
actual-object error and admissibility hypotheses stated here. No box bound is an input.

#### 2. Complete bound witnesses for the resulting system

For each coordinate t independently check the upper-witness identities

`λ≥0`, `λA+μE=e_t`, `λb+μf≤u_t`,

and the corresponding identities with objective `-e_t` to obtain a lower bound
`l_t≤p_t`. Equality multipliers have either sign. This is the exact system after
the error relaxation, not its unrelaxed center. Under p≥0 the added `-p_t≤0`
row itself supplies a lower witness with bound zero; a tighter lower bound
requires its own valid witness.

§1.2 supplies these bounds over the real realization. §2.1
then gives an integer box for keys independently known to be integers, using
exact ceiling/floor or outward integer endpoints. Bounds are required for
every coordinate before finite coverage may be claimed. An empty box with
valid global bounds implies no admissible integer key.

The error estimates and bound certificates are independent logical inputs.
The complete exact identities and inequalities are hypotheses.

*Needs:* §1.2 native witness soundness, §2.1 and the outer inclusion in part 1.
Every coordinate requires its bound identity and endpoint comparison.

#### 3. Feasible base points and recession alternatives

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
native dual identities, not linear-programming duality or an existence claim.

Unboundedness concerns the outer relaxation. It does not prove infinitely
many admissible actual objects or that any point of this ray is realized.
It also does not imply that tightening a particular numerical certificate
will necessarily remove the ray. Better precision is not a termination theorem.

The three mathematical implications are separate: complete coordinate witnesses
bound every feasible point; a zero-objective witness with negative value proves
emptiness; a feasible base point and a positive recession direction prove an
unbounded coordinate. Bounds on an empty set can coexist with an infeasibility
witness. These supplied-certificate implications do not assert that a certificate
exists in every case. In dimension zero the box contains one empty function;
constant constraints determine feasibility and there is no recession coordinate.

*Needs:* §1.2 native witness soundness; finite matrix algebra and ordered-field
arithmetic. The base point and homogeneous direction conditions are explicit hypotheses.

**Controls.** For p≥0 with no upper row, p₀=0,d=1 gives a positive ray. The
equation p=0 rejects d=1 via E d≠0. The empty system `0*p≤-1,p≥0` admits
the direction d=1 in its homogeneous inequalities but has no feasible base
point; a direction alone therefore does not prove unboundedness.
For `p≤1`, the proposed d=1 fails A d≤0. A valid upper witness and a valid
positive recession witness for the same system and coordinate cannot coexist.

## Layer 4: actual-key candidate-superset completeness

### 4.1 Actual objects and an independently integral key

Let X be any type, Adm : X→Prop, key : X→(ι→ℤ). Require nonnegativity
of every admissible key. Its integer-valued type expresses independently proved
integrality; no enclosure establishes it. No injectivity, realization at every
key, or coefficient function on the whole orthant is required. Nonnegativity is
used for the separately included −p_t≤0 rows, not the raw affine-row implication.

For every admissible F let p be the real cast of key F. Supply complex quantities
z_j(F), rational affine data q_jt,v_j, and nonnegative rational δ_j,e_jt, with
`Re(z_j(F))≥0` and
`‖z_j(F)-(Σ_t q_jt p_t+v_j : ℂ)‖≤δ_j+Σ_t e_jt p_t`.
The hypothesis holds for every admissible F without a prior parameter box.
Two objects with the same key may have different z_j. Exact equality rows
`E p=f` are separate assumptions.

*Needs:* §3.4 part 1 (the actual-object relation); independently specified X,
Adm, key and their integrality/nonnegativity/equality facts. The whole-orthant
function hypothesis of §3.3 is a stronger special case, not required here.

### 4.2 Rational outer inclusion

Put A_jt=−(q_jt+e_jt), b_j=v_j+δ_j; include the nonnegativity rows
−p_t≤0 and the proved equality rows. The relative estimate in §3.4 part 1
gives p in the real-cast outer system. Since key and all defining data are
rational, cast reflection gives `(key F : ι→ℚ)∈P` for every admissible F.
This is forward inclusion only; every further row needs its own admissibility proof.
`actual_relative_affine_outer` is the integer-key affine-row declaration of
§§4.1–4.2: it specializes §3.4 part 1 to the real cast of `key : X → ι → ℤ`
and reflects the resulting row back to ℚ. It does not state the more general
real-key implication of §3.4 part 1 as a separate Lean declaration.

For an actual complex coefficient a(F), a complex affine enclosure needs an
explicit real-projection adapter. Put z(F)=(Re(a(F)):ℂ). If its rational-complex
centre (each coefficient lies in ℚ+iℚ) is Σ_t C_t p_t+c, put
q_t=Re(C_t), v=Re(c). Then
`‖z(F)-(Σ_t q_t p_t+v:ℂ)‖ = |Re(a(F)-(Σ_t C_t p_t+c))|`
is at most the original complex error norm. Thus the same error radius gives
the row above, provided Re(a(F))≥0 is independently proved. Keep the same
integer key, coefficient position and fixed gauge (the normalization in which
a(F) is read). The scalar observer is the complex quantity z(F) to which
the row is applied; changing it retains the actual modular function. Using a(F) itself with the projected
centre requires a real original centre or a separate Im(a(F))=0 proof;
otherwise the same-radius inference is invalid.

The complex affine enclosure is a hypothesis of §4.1. An error budget
of the form δ+Σ_t e_t p_t requires nonnegative parameters and must hold
without a previously imposed box. Signed keys require a separately
proved absolute-value budget or another exact encoding. Neither this projection
nor the enclosure establishes integrality or nonnegativity.

An integer-key control is q=−1, v=1, δ=0, e=1/2, p=2 and z=0.
The error norm is 1≤e p, and the outward row p/2≤1 holds, whereas omitting
the error term would incorrectly require p≤1.

*Needs:* §§1.1, 3.4 part 1; rational-to-real ordered-field cast reflection.

### 4.3 Complete endpoint witnesses

For every t supply upper witnesses for e_t and −e_t, including nonnegative
inequality multipliers, unrestricted equality multipliers, exact coefficient
identities and outward endpoint comparisons. The lower endpoint zero can also
come from the included nonnegativity row. Choose integer L_t,U_t by valid
ceiling/floor transport or safe comparisons `(L_t:ℚ)≤l_t` and `u_t≤(U_t:ℚ)`.
Then every admissible key belongs to B. An inconsistent box proves no admissible
integer key only after these global bounds are established.

*Needs:* §§1.2, 2.1, 4.2. Every coordinate's finite bounds are explicit inputs.

### 4.4 Exact finite equality and necessary-key filters

Let `S={p∈B | (p:ι→ℚ)∈P}`. For a supplied finite C require `C=S`.
An equivalent condition is: every point of C lies in B and satisfies P, and
for every p∈B\C an inequality row fails strictly or an equality row fails.
These are finite rational predicates, and together they imply C=S.

With a decidable predicate Q on keys, independently prove `Adm F→Q(key F)`
and instead use `S_Q={p∈B | (p:ι→ℚ)∈P ∧ Q p}`. Its equality with C is
likewise equivalent to inclusion plus, at each omitted box point, failure of
P or Q. This variant covers actual keys but does not enumerate all integer
points of P alone. A predicate on objects needs a factorization theorem to
become a predicate on keys.

*Needs:* §§2.2, 4.3; exact finite equality/filter and decidable rational order;
for the Q branch, its independent necessary-key theorem.

### 4.5 Forward orbit cover and stable quotients

Use G≤Equiv.Perm ι and `permute g p t=p(g⁻¹t)`. With the explicit
cover `∀p∈C, ∃r∈R, ∃g∈G, permute g r=p`, every admissible key has a
representative. Forward coverage itself needs no preservation assumption.

To describe a quotient of C, require R⊆C and preservation of the full predicate
`p∈P ∧ Q p` at points of B. With §4.3's complete bounds, a translate satisfying P
is an integer point of P and therefore lies in B. Thus full P∧Q preservation
suffices for stability of C, even when the entire outward box is not preserved.
Preservation of P alone is insufficient for a Q-filtered set. For the unfiltered
case take Q=True. Pairwise orbit inequivalence gives one representative per key orbit.

For an uncertified box, `checkedCandidates_stable` retains box preservation as
an explicit sufficient assumption. `checkedCandidates_stable_of_completeBounds`
states the stronger certified-box composition, using no separate box-preservation
hypothesis. Neither theorem weakens the full P∧Q requirement.

An invariant predicate transfers from R to all actual keys. Realizing every
representative of an actual key requires a separate action on X preserving Adm
and intertwining key; applying the inverse to an actual F then realizes its
representative. This argument does not establish a lift for a representative
whose orbit contains no actual key: an empty admissible family can coexist
with nonempty R. Key injectivity or an equivalence theorem is also separate
from coverage.

*Needs:* §§2.3, 4.4; the specified finite subgroup and explicit cover. Only the
stable-quotient conclusion needs full P∧Q preservation, plus either complete
coordinate bounds or the separate uncertified-box preservation hypothesis.
R⊆C concerns the quotient interpretation; finite ι already makes G finite.

### 4.6 End-to-end theorem

`actual_key_mem_checked_candidates` is a composition target taking arbitrary X, Adm and an integer key,
actual-key outer inclusion, complete endpoint witnesses, a necessary Q, and
C equal to the exact filtered box. It concludes `∀F, Adm F→key F∈C`.
Its route is outer inclusion → bounds → box → P∧Q filter → C. The integer-key
`actual_relative_affine_outer` in §§4.1–4.2 supplies the affine inequality rows
when its hypotheses hold; other rows retain their independent admissibility proofs.

`actual_key_orbit_covered` is the subsequent composition with a specified subgroup, R and an
explicit orbit cover of C. It concludes
`∀F, Adm F→∃r∈R, ∃g∈G, permute g r=key F`.
Neither conclusion implies survivor realization, key injectivity or actual
object existence. If C is empty the first conclusion proves no admissible object.

*Needs:* §§4.2–4.5. These targets compose the actual hypotheses and finite
algebra above, without an analytic-reconstruction prerequisite.

### 4.7 Exact controls

Deleting (1,1) from the six triangle points violates C=S although all retained
points are feasible. The four swap representatives do not cover under the
trivial group. For x=1/2 the rational system is nonempty but its integer filter
is empty. In zero coordinates B contains one empty function; contradictory
constant rows can exclude it. An empty admissible family permits a nonempty
candidate superset; distinct objects can share a key.

For the triangle and the **uncertified** box [0,2]×[0,1], (2,0) belongs to
B∩P but its swap (0,2) is outside B: without complete bounds, feasibility
preservation alone does not give stability of the box filter. In contrast, the
**certified** outward box [0,2]×[0,3] contains all six integer triangle points;
swap does not preserve that entire box, but it preserves the candidate set.
The complete upper bound for y is 2≤3. These are different hypotheses.
A subgroup preserving P but not a necessary Q need not preserve its filtered
quotient. A row missing the outward error term may exclude an actual endpoint.

*Needs:* §§2.2–2.3, 3.4, 4.4–4.5 and the explicit examples below.

### 4.8 Actual finite-list equivalence

The preceding candidate-superset theorem has a one-way conclusion. For the
bidirectional theorem, C is the retained set after all independently sound
exclusions; it is not automatically the raw outward-polyhedron filter. Any
unrealizable key still in C prevents the complete lift/cover providers below
from holding and keeps this assembly obligation open. To obtain
an exact classification of actual objects, independently supply a genuine
G-action on X and on the integer keys, a predicate Target on X, finite key
sets C and R, and dependent actual lifts `lift(r,hr)` for every `hr:r∈R`.
The lift is not an arbitrary value at unrealizable keys.

Require: every target key lies in C; every c∈C equals g•r for some r∈R;
Target is stable under the actual action; the key is equivariant on Target;
and the key is injective on Target. For each representative, separately prove
`Target(lift(r,hr))` and `key(lift(r,hr))=r`. Then the acceptance target is

`Target(x) ↔ ∃ r, ∃ hr:r∈R, ∃ g:G, x=g•lift(r,hr)`.

`target_iff_orbit_of_verified_lift` is a generic **conditional composition**:
C and R are arbitrary finite sets, and the key action is an arbitrary
`MulAction`. Its signature does not require complete bounds,
`C = checkedCandidates …`, or the specified `permute` action, so this target
does not test the finite-box construction or prove any actual-object provider.
For a concrete instance, §§4.4–4.6 can supply no-loss and key cover only after
their bound, filter and action contracts are established and matched to this
instance. Every remaining provider is still independently required.

For the forward implication choose a covered key, transport its actual lift,
and apply restricted key injectivity. For the reverse implication use the
actual lift's Target witness and actual-action stability. This conditional
composition does not prove any of its providers. It assumes neither the
final equivalence nor key surjectivity onto every integer vector.

The group need not be finite for this equivalence. Empty R and empty X are
allowed by the dependent lift. R⊆C follows from the lift-key and no-loss
witnesses; it is not an extra forward-cover premise. Distinct representatives
can describe the same orbit unless pairwise orbit inequivalence is proved.
To identify an orbit quotient with the intended equivalence of actual objects,
prove that equivalence is exactly existence of an actual g-translate.

A symmetry of the outer polyhedron or of coefficient keys alone is not an
action on actual objects. Analytic reconstruction, full transformation laws,
normalization, all-index admissibility, multiplicity and actual-lift existence
remain independent downstream provider obligations. A fixed representation
also remains a relative classification unless a separate input-coverage
and exact input-transport theorem covers the stated larger allowed class.

*Needs:* native group-action laws and the independently supplied no-loss,
cover, stability, equivariance, restricted injectivity and actual-lift providers.
§§4.4–4.6 are a possible source of no-loss/key cover when their own hypotheses
and the action matching are established, not dependencies of the generic
composition statement. No reverse analytic dependency is introduced.
`target_iff_orbit_of_verified_lift` in Suggested.lean is a conditional
composition target; the actual-object providers are hypotheses.

### 4.9 Direct dependencies

The real-key implication in §3.4 part 1 specializes and cast-reflects in
§§4.1–4.2 to the integer-key `actual_relative_affine_outer`. Native rational
witness soundness in §1.2 feeds §4.3. §§2.2 and 2.3 feed exact filter equality
and orbit coverage. The actual carrier, integer key and pointwise error facts
are hypotheses, not names of further suppliers. No reverse dependency from
box enumeration to the global actual-relative error estimate is allowed.

*Needs:* §§1.1–1.2, 2.1–2.3, 3.4 and 4.1–4.6.

## Exact examples and controls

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

A negative inequality multiplier violates the upper-witness predicate; an
unrestricted negative equality multiplier is valid. Reindexing rows with their
coefficients preserves all predicates. An empty-row one-dimensional system has
no finite upper bound; the zero-dimensional empty-row system has one solution.
Every completeness conclusion requires the full stated hypotheses.

For residual control, on `0 ≤ x ≤ 2`, let `q=1`, `v=1`, `ε=1/10`, `δ=0`.
Every inequality `a*x ≤ 1` with `|a-1| ≤ 1/10` implies `x ≤ 6/5`. The inward
replacement `x ≤ 1` is invalid: `a=9/10`, `x=10/9` satisfies the original.

## Dependency DAG

Finite rational evaluation → validator equivalences → native witness transport
→ complete coordinate bounds → integer box/filter equality → orbit coverage.
Finite residual estimates (§3.1) need an independent initial bounded domain.
Global affine rows (§3.3) and actual-relative rows (§3.4) instead need their
explicit uniform error hypotheses and have no dependency on box bounds.
Their output feeds the native bound and finite-filter consumers. Recession
witnesses are a separate implication using a feasible base point, not a
prerequisite for finite bounds. Actual-key coverage composes only forward
inclusions; realization and key injectivity are independent conclusions.

## Scope and ownership

[TensorProductCombinatorics §1.3](../TensorProductCombinatorics/README.md)
plans finite rational-polyhedron interfaces and unrestricted equality-multiplier
Farkas theory; §1.5 owns specialized vector-partition fibres.
[ConvexAnalysisAndDuality §§1.4,5.3](../ConvexAnalysisAndDuality/README.md)
plans general alternatives/duality. Native Farkas declarations already supply
the witness statements used here. This roadmap owns validator equivalences,
finite-box/filter/orbit coverage and actual-relative forward transport.

[IntegerPolyhedraAndTotalUnimodularity](../IntegerPolyhedraAndTotalUnimodularity/README.md)
owns integral vertices and total unimodularity; no such hypotheses are used here.
IntegerHullsAndChvatalGomoryCuts owns integer hulls/cuts/TDI and
ParetoEfficiencyAndScalarization owns scalarization. They are scope boundaries,
not direct dependencies. Rational feasibility and integer feasibility differ.

## Exact supplier contracts

### From Tau Ceti

`TauCeti/Geometry/Convex/Cone/Farkas.lean`, namespace Matrix:

- `vecMul_add_vecMul_dotProduct_le`: supplied-witness soundness over an ordered
  semiring, finite coordinates and rows, λ≥0, actual inequalities and equalities;
  equality multipliers are arbitrary. It also applies after casting data to ℝ.
- `not_exists_mulVec_le_and_mulVec_eq_iff`: over a linearly ordered field,
  infeasibility iff a nonnegative inequality multiplier and unrestricted equality
  multiplier give zero combined coefficients and strictly negative value.
- `forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`: upper-witness existence
  over a linearly ordered field **with a nonempty solution set**.
- `exists_mulVec_le_and_mulVec_eq_map_iff`: feasibility transfer along a monotone
  ring homomorphism from a linearly ordered field into a nontrivial ordered
  semiring; rational–real feasibility is an instance.

These are library suppliers, not new generic theorem targets.

### From Mathlib

`Data/Matrix/Mul.lean` defines dotProduct, mulVec and vecMul;
`LinearAlgebra/Matrix/DotProduct.lean` supplies further dot-product lemmas.
`Data/Fintype/Pi.lean` defines `Fintype.piFinset` and its coordinatewise
membership theorem; `Data/Int/Interval.lean` provides finite integer intervals.
`Algebra/Group/Action/Basic.lean` defines `arrowAction`, with a local instance
there. Explicit permutation formulas in the acceptance statements avoid assuming
that action is globally installed. Finite rational order/equality, casts,
finite filters and subgroup inverses supply the remaining algebra.

## Downstream instances

The generic actual-object theorem takes its error and key facts as hypotheses.
Roadmaps whose results can instantiate those hypotheses include
CertifiedModularFunctionComputation §§1.1–3.5 (actual-form affine enclosures),
CertifiedFourierApproximation (coefficient bounds), VectorValuedModularFunctions
§3.2 (weight-zero unitary key uniqueness), ModularRepresentationCertificates
(fixed representation/basis contracts), and PrincipalPartsOfVectorValuedModularForms
(exponent-dependent principal parts and conditional reconstruction).
These are downstream instance references, not prerequisites of the finite theorem.
Their own analytic, coordinate, central, weight and exponent assumptions must
hold when an instance is supplied. Candidate coverage does not prove realization
of each retained key or distinguish actual objects sharing one key.

## References

- Volker Kaibel, *Basic Polyhedral Theory*, [arXiv:1001.2161](https://arxiv.org/abs/1001.2161),
  Theorem 1(i): feasibility or a nonnegative multiplier with λᵀA=0 and λᵀb<0,
  but not both. This is public survey background for the obstruction convention;
  exact equality-row and ordered-field variants are the native suppliers above.
- Stephen Boyd and Lieven Vandenberghe, *Convex Optimization* (2004),
  [public author-hosted book](https://web.stanford.edu/~boyd/cvxbook/), background
  on convex duality. No theorem from this book is a dependency of finite coverage.
- Finite-box, filter and orbit conclusions follow by the finite membership and
  native witness proof routes specified above, using elementary finite algebra.
