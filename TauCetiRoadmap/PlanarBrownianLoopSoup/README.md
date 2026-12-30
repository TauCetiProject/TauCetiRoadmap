# Roadmap: planar Brownian loop measure and loop soup

**Summary.** Take a planar Brownian bridge from $z$ back to $z$ in time
$t>0$. Integrate its probability law against $d^2z\,dt/(2\pi t^2)$ and
keep the paths contained in an open set $D\subseteq\mathbb C$. Forget
where on the path the clock started, retaining the duration and direction
of travel. Construct the resulting σ-finite Brownian loop measure
$\Lambda_D$ and prove conformal invariance. A holomorphic bijection
$\phi:D\to V$ sends $\Lambda_D$ to $\Lambda_V$ when the image of a
path $\ell$ runs on the clock $\int_0^s|\phi'(\ell(r))|^2\,dr$.

For each finite $\theta\ge0$, construct the Poisson collection of loops
of intensity $\theta\Lambda_D$. It obeys the same conformal invariance.
Keeping just the loops contained in a fixed open $U\subseteq D$ gives
a soup in $U$, independent of the discarded collection. In a bounded
region only finitely many loops contained there have diameter above
any given positive threshold, almost surely. For $\theta>0$ every
nonempty open subset of $D$ contains infinitely many loops almost surely.

Tau Ceti supplies the real bridge, Wiener measure, Poisson laws and
measurable enumeration of points. StochasticCalculus supplies the
planar Brownian change of clock. The resulting collection, with
measurable traces and finite cutoffs, gives the input for studying
clusters of intersecting loops. Layer 1 builds the space of loops
and deterministic time changes. Layer 2 builds the measures from
bridges. Layer 3 marks two times on a loop to prove conformal
invariance. Layer 4 constructs and transports the soup.

## Conventions

- Use standard planar Brownian motion, generator $\Delta/2$, with
  independent standard real coordinates. Write $dx$ for area on $\mathbb C$.
  The time coordinate of a path is its physical duration. The argument
  of its continuous function is a fraction in $I=[0,1]$.
- $D,U,V$ are open in the plane, possibly empty, disconnected or
  unbounded. Conformal bijections are ambient functions with
  `DifferentiableOn ℂ φ D` and `BijOn φ D V`. Values off the source are
  arbitrary. Extend spatial weights involving $\phi$ or $\phi'$ by zero
  there when a globally measurable test is needed.
- Tests in integral identities are Borel with values in $[0,\infty]$.
  Use the convention $0\cdot\infty=0$. All measures use their indicated
  σ-algebras. The space of measures carries the evaluation σ-algebra.
- [Suggested.lean](Suggested.lean) illustrates the targets. The README
  defines them. LW refers to the version in References.

## Layer 1: Paths and loops

### 1.1 Roots and oriented loops

Use `Arc` for a real number $T$ paired with a continuous map $p:I\to
\mathbb C$. On $T>0$ evaluate at time $s$ by clipping $s/T$ to $I$
(`atTime`). Define `stays D` by $p(I)\subseteq D$. Join consecutive
positive-duration arcs with matching endpoints in physical time
(`join`). Prove the evaluation formulas on both subintervals, associativity
and the trace union identity. Prove measurability of these operations
and openness of `stays D`. In the prototype `path` gives zero for a
discontinuous candidate and `root` gives a constant unit-duration loop
for an invalid arc. Verify that every use on admissible inputs has the
specified path and duration.

Take `Root` to be the subspace with $T>0$ and $p(0)=p(1)$. Move the
root by $u\in I$ via $p(v)\mapsto p(\{u+v\})$, with braces denoting
fractional part (`shift_eval`). Prove continuity jointly in the rooted
path and shift by periodic extension, and the action law modulo one.
Use its compact orbits as `Loop`, with quotient map `unroot` and final
σ-algebra. Use a structure for a single orbit. This avoids inheriting
the membership σ-algebra on sets of roots. Prove that equality is
exactly cyclic equivalence
(`unroot_eq_iff`), and prove the measurable factorization criterion for
invariant observables.

Give a measurable section and prove `StandardBorelSpace Loop`
(`exists_section`, `loop_standardBorel`). Equip the Polish space of
roots with a compatible complete metric. Distance to the orbit from
each member of a fixed dense sequence is measurable by a countable
infimum over shifts. At step $k\ge0$ choose the first sequence member
at distance below $2^{-k}$ from the orbit and, for $k>0$, within
$3\cdot2^{-k}$ of the preceding choice. Approximate a nearest point
to justify existence. The measurable limit lies in the orbit. Its
range is the Borel fixed set of the section composed with `unroot`.

Prove that `duration`, `trace`, its diameter, the event `inside D`
of trace containment, and the occupation integral
$A_g(\ell)=T\int_I g(p(u))\,du$ (`occupation`) descend measurably
(`loop_observables`). Use `compactTrace` with the Hausdorff Borel
structure. The underlying set is `trace` (`coe_compactTrace`). Uniform
convergence of rooted paths gives Hausdorff convergence of their images.
For occupation use invariance of Lebesgue measure under a cyclic shift.
The arbitrary `rep` in orbit-invariant formulas needs no measurability
assumption. Prove $A_1=T$ and the formulas on every representative.

*Needs:* Tau Ceti Borel structure on nonempty compact sets, Mathlib continuous maps, Polish and standard Borel spaces, compact sets with the Hausdorff metric, measurable limits and parameter integrals.

**Checks.** On the family of constant loops at zero with durations
$T>0$, the event $T<1$ is measurable. Under the σ-algebra generated
only by membership of individual roots, each membership test on this
family would single out at most one duration. This would give only
the countable–cocountable σ-algebra there.

The paths $u\mapsto e^{2\pi iu}$ and $u\mapsto e^{-2\pi iu}$
of duration one have the same trace and different orbits. A shift
matching their values at zero would be integral and fails at $1/4$.

### 1.2 Change of clock

For holomorphic injective $\phi$ on $D$ and an arc therein of duration
$T>0$, set
$$
 C_p(u)=T\int_0^u|\phi'(p(v))|^2\,dv.
$$
Prove this clock increases strictly and continuously from zero to
$S=C_p(1)>0$. The image arc has duration $S$ and path
$v\mapsto\phi(p(C_p^{-1}(vS)))$ (`clock_spec`). The derivative modulus
has a positive minimum and finite maximum on the trace. Prove
measurability of `sendArc`, extended by the identity outside admissible
arcs, using clock comparisons at rational arguments to retrieve the
inverse. Prove it commutes with joining (`transport_join`).

Shifting a rooted loop by $u$ shifts the image by $C_p(u)/S$. Use the
additivity of the clock across the join at time zero to prove this and
obtain the measurable `sendLoop` on orbits (`transport_measurable`).
Its trace is $\phi(p(I))$ on the source. Prove
$A_g(\phi_*\ell)=A_{|\phi'|^2(g\circ\phi)}(\ell)$ by substitution
(`transport_occupation`), extending the whole integrand by zero
outside $D$. Here $\phi_*$ on paths includes the clock.
Prove the identity, composition, inverse and restriction laws on the
corresponding paths and loops by the chain rule.

*Needs:* §1.1, Tau Ceti nonvanishing derivative and holomorphic inverse, Mathlib change of variables and parameter integrals.

**Check.** Dilation by $a\ne0$ multiplies duration by $|a|^2$ and
keeps the same normalized time argument along the image curve.

## Layer 2: Brownian bridges and loop measures

### 2.1 Bridges between two points

Write $b$ for a pair of independent standard unit bridges (`noiseLaw`),
viewed as a complex path. Give the bridge probability $P_t^{x,y}$ for
$t>0$ by the law of $x+u(y-x)+\sqrt t\,b(u)$ at fractions $u\in I$
with stored duration $t$ (`bridge`). Prove joint measurability, the
two endpoints almost surely (`bridge_endpoints`), and the finite
dimensional laws of the weighted bridge
$$
 W_t(x,y)=p_t(x,y)P_t^{x,y},\qquad
 p_t(x,y)=\frac{1}{2\pi t}\exp\left(-\frac{|x-y|^2}{2t}\right)
$$
(`weighted`, `heat`). For ordered distinct interior times the density
is the product of successive heat kernels from $x$ through the
observations to $y$, with each time difference in physical units.

Derive this for every endpoint pair by subtracting the linear
interpolation to the endpoint from Brownian motion. The residual is
Gaussian with the scaled bridge covariance, independent of the endpoint.
Factor the joint Gaussian density, extending equality from almost every
endpoint by continuity of the finite-dimensional densities. Deduce,
for $s,t>0$ and each $x,y$, that $W_{s+t}(x,y)$ is the integral over
$dz$ of the joining of $W_s(x,z)$ and $W_t(z,y)$ in product
(`bridge_split`). Test at finite times including the join and use
generation by evaluations. This includes $x=y$.

Integrate $W_t(x,y)$ over $dt$ on the positive half-line and restrict to
paths staying in $D$, obtaining $Q_D(x,y)$ (`Q`, LW §3.1.1). Prove
measurability in both endpoints and σ-finiteness (`measurable_Q`).
On durations in $[1/n,n]$, $n\ge1$, the mass is bounded by the integral
of $1/(2\pi t)$, uniformly in the endpoints. Use these pieces also for
measurability of iterated integrals with variable integrands. Prove
that almost every arc for this measure has the indicated endpoints,
positive duration and trace contained in $D$.
Prove the identity
$$
 \int dy\int Q_D(x,y)(dp)\,F(p)
 =\mathbb E_x\int_0^{\tau_D}F(B|_{[0,t]})\,dt
$$
(`bridge_disintegration`), where $\tau_D$ is first exit. Integrating
the fixed-time densities over the endpoint gives the initial segment
law (`segment` under `wienerPair`), and staying through time $t$ is
equivalent to $t<\tau_D$.

*Needs:* §1.1, Tau Ceti standard real bridge and Wiener law, Mathlib Gaussian vectors, independent increments, measure kernels and Tonelli.

### 2.2 The loop measure and its size

At each $t>0$ integrate $P_t^{x,x}$ over $dx$, packaging its closed
paths as roots and restricting to those in $D$ (`rootedAt`).
Integrate this measure against $dt/(2\pi t^2)$ (`times`) to obtain
`rooted D`. Push forward under `unroot` to obtain `Λ D` (LW (15)).
Prove these integral formulas from the product construction. Prove
restriction to `inside U` gives $\Lambda_U$ whenever $U\subseteq D$
(`loop_restrict`), including the analogous rooted result. Prove
convergence on all measurable sets along increasing open exhaustions by
compactness of each trace.

Almost every loop stays in $D$ and has positive diameter, by the
nondegenerate midpoint law. For $X$ the diameter of the unit planar
bridge prove $\mathbb E X^2<\infty$ (`diameter_moment`). Bound it by
a constant times the sum of the second moments of the two Brownian
coordinate suprema, using the $L^2$ maximal inequality first on finite
time grids and then continuity. For bounded $D$ and $\epsilon>0$ prove
$$
 \Lambda_D\{\operatorname{diam}\ell\ge\epsilon\}
 \le \frac{|D|\,\mathbb E X^2}{2\pi\epsilon^2}
$$
(`mass_large`). Keep the root in $D$, drop the containment condition
on the rest of the path, and integrate from $\epsilon^2/X^2$ upwards
for $X>0$. In particular the mass of loops hitting two Borel sets at
positive separation is finite in bounded $D$ when the hitting events
are measurable. Supply measurability for open and closed sets.

Prove σ-finiteness for all $D$ by using bounded balls and positive
diameter cutoffs, adding the exceptional null set. Prove infinite
total mass for nonempty $D$ (`loop_mass`). Restrict roots to a ball
whose concentric double lies inside $D$. By continuity the bridge
supremum is finite almost surely, so the probability of staying
inside is at least half uniformly there for small enough $t$.

*Needs:* §§1.1, 2.1, Tau Ceti martingale maximal inequality, Mathlib monotone convergence.

**Check.** For the full plane with the root retained, roots in a set
of finite area $a$ and durations at least $T>0$ have mass $a/(2\pi T)$.

### 2.3 Cyclic invariance and one marked time

Prove invariance of `rootedAt D t` under every fixed shift for every
$t>0$ (`reroot`). Start in the full plane. Include the root and all
observation times in cyclic order. The joint density with respect to
area at these vertices is the product of successive heat kernels,
including the closing edge, divided by $p_t(0,0)$. Refine the partition
to include both possible roots. Changing the first vertex cycles the
same factors. Integrating out extra vertices uses the heat semigroup
law. In the uniqueness argument for infinite measures include the
events that the root lies in a bounded ball. Both laws are finite on
each such event by the one-point formula. Finally restrict to the
shift-invariant containment event.

Deduce the identity (`mark_root`)
$$
 \int F(\ell)A_g(\ell)\,\Lambda_D(d\ell)
 =\int_D dx\,g(x)\int Q_D(x,x)(dp)\,F([p]).
$$
Here $[p]$ denotes `unroot (root p)` for a closed arc. Average
$g(p(u))$ over fractions $u$, moving each mark to time zero using
`reroot`. The factor $t$ in $A_g$ converts $dt/(2\pi t^2)$ into
$p_t(x,x)\,dt$. Apply Tonelli with the measurable bridge realization.
This is the change of root behind LW (16).

*Needs:* §§1.1, 2.1, 2.2, Mathlib Tonelli and uniqueness of σ-finite measures on generating families.

## Layer 3: Conformal invariance

### 3.1 Cutting at two marked times

Prove the two-mark formula (`two_marks`)
$$
\begin{aligned}
 &\int F(\ell)A_g(\ell)A_h(\ell)\,\Lambda_D(d\ell)\\
 &\quad=\int_D dx\int_D dy\,g(x)h(y)
 \int Q_D(x,y)(dp)\int Q_D(y,x)(dq)\,
 F([p\mathbin{\|}q]).
\end{aligned}
$$
The join $p\mathbin{\|}q$ follows $p$ first. Apply `mark_root` with
test $F A_h$. The second mark is integrated in physical time $s$
between zero and the total duration $t$. Drop the null endpoints.
At fixed $0<s<t$ apply `bridge_split` to the closed bridge of
duration $t$ with the test of its position at time $s$. Retain both
containment events since the join stays in $D$ exactly when both pieces
do. In the integral over $(s,t)$ substitute $(s,t-s)$ to get two
independent positive duration variables. All integrations use
nonnegative tests. This gives a route to LW Proposition 6 using only
transport at almost every pair of endpoints.

*Needs:* §§1.1, 2.1, 2.3, Mathlib Tonelli and change of variables.

**Check.** For $g=h=1$, the weight on the left is $T^2$. Both marks
are labelled. The elapsed time $s$ from the first mark in the
chosen time direction covers one full duration.

### 3.2 Transport between endpoints

For a conformal bijection $\phi:D\to V$ between **bounded** open
sets, fix $x\in D$. Prove for area-a.e. $y\in D$
$$
 (\phi_*)_\# Q_D(x,y)=Q_V(\phi(x),\phi(y))
$$
(`Q_transport`), where the outer pushforward acts on measures.
Apply the planar Brownian clock to the connected component of $x$.
Show the bijection carries this component onto the component of
$\phi(x)$. Both Brownian exits have finite expectation. Indeed a
unit-time displacement larger than the diameter has a fixed positive
probability and forces exit, giving a geometric bound at integer times.

Show the terminal clock equals image exit almost surely. Before that
clock the inverse-time path is Brownian in the image, continued past
finite lifetime on an extension as in StochasticCalculus §7.2.
Its exit cannot precede the terminal clock, which must therefore be
finite. If it is still interior at that time, continuity of the
inverse map gives an interior limit of the original path at exit.
This contradicts continuity and openness. This argument uses no
boundary extension of $\phi$.

Use `bridge_disintegration` in the image for a test $F$. Change
Brownian time back to source time. The segment up to image time
$C(t)$ is the transported source segment up to $t$, and the time
element becomes $|\phi'(B_t)|^2dt$. Apply the source disintegration.
Inserting an additional nonnegative test of the image endpoint gives
for every Borel $A\subseteq D$
$$
 \int_A |\phi'(y)|^2\int F(\phi_*p)\,Q_D(x,y)(dp)\,dy
 =\int_A |\phi'(y)|^2\int F(q)\,Q_V(\phi(x),\phi(y))(dq)\,dy
$$
by the area formula. The two sides are finite for $F\le1$ by the image exit bound. Extract
one full-measure set of $y$ for a countable generating intersection
system on arcs including the whole space. Cancel the positive Jacobian
and use uniqueness of finite measures there. Establish joint
measurability of the good-pair event by these same tests and finiteness.
Apply Fubini to obtain a full-area set of pairs where both orientations
work. The diagonal has area zero in the product.

*Needs:* §§1.2, 2.1, StochasticCalculus §7.2, Mathlib area formula for a differentiable injection, connected components, finite measures and Fubini.

### 3.3 Transport of loop measure

Prove $(\phi_*)_\#\Lambda_D=\Lambda_V$ for every conformal bijection
between open sets (`conformal_invariance`, LW Proposition 6).
In the bounded case apply `two_marks` from §3.1 with
$g=h=\mathbf{1}_D|\phi'|^2$ and the test $F\circ\phi_*$. These
weights are Borel on the whole plane by continuity on $D$ and
extension by zero outside $D$. The two occupation factors give
the square of the image duration. On the right use §3.2 on both
arcs, transport their join, and absorb the two weights into the area
elements for $\phi(x),\phi(y)$. The resulting expression is §3.1 on
$V$ with weights one. Thus both image-space measures agree after
multiplication by $T^2$. Test with $F/T^2$ to remove the weight.
Every loop has finite strictly positive duration.

Use the increasing exhaustion $D_n=D\cap B(0,n)\cap
\phi^{-1}(B(0,n))$ and its images for arbitrary open sets. Both
sequences are open by continuity on the domains of the bijection and
its inverse. Transport agrees on smaller domains and restriction
converges on all measurable sets. This includes the full plane and
handles the empty set by zero mass.

*Needs:* §§1.2, 2.2, 3.1, 3.2, Mathlib change of variables and monotone convergence.

## Layer 4: The Poisson collection

### 4.1 Existence, enumeration and cutoffs

For $\theta\in\mathbb R_{\ge0}$ use `intensity` $=\theta\Lambda_D$.
At index $n\ge0$ retain loops in $B(0,n+1)$ of diameter at least
$1/(n+1)$ (`cutoff`). Prove these sets increase, have finite intensity
by restriction and the diameter estimate, and cover up to zero
intensity (`finite_cutoffs`). Include their common omitted set in
a countable finite-mass cover of the entire loop space.

Construct the unique probability law on measures on loops under
which the identity is a Poisson random measure with this intensity
(`soup_exists`). For any realization $N$ on any probability space,
record the independent Poisson counts on disjoint measurable
finite-intensity sets and the a.s. infinite count on each fixed
infinite-intensity set. Prove a measurable enumeration by
$\mathbb N\to\operatorname{Option}(\mathrm{Loop})$, with missing
entries allowed, summing the Dirac masses of all present entries
with multiplicities (`soup_enumeration`).

On one event of probability one prove all entries have positive diameter
and stay in $D$, all cutoff counts are finite and the restrictions
increase to $N$ on every measurable set. Every bounded region and
positive diameter threshold fit within one such cutoff. On this same
event for $\theta>0$ every nonempty open $U\subseteq D$ contains
infinitely many loops. Use a countable base of balls contained in $D$,
each having infinite intensity by restriction. For $\theta=0$ the soup
is empty almost surely by its total count.

*Needs:* §§1.1, 2.2, Tau Ceti σ-finite Poisson law, count laws, integer-valued measures and measurable enumeration.

### 4.2 Restriction and conformal transport

For each fixed open $U\subseteq D$, prove that restricting $N$ to
`inside U` gives a soup in $U$ independent of the complementary
restriction (`soup_restriction`). Use the loop restriction identity
and independence on disjoint measurable sets of loops. For each
conformal bijection $\phi:D\to V$, push every entry through `sendLoop`
and prove the resulting random measure is a soup in $V$ of the same
multiplier (`soup_transport`). Apply Poisson mapping and §3.3. Give
the corresponding equalities of laws using uniqueness in §4.1.

*Needs:* §§1.2, 2.2, 3.3, 4.1, Tau Ceti mapping, restriction and independence of Poisson random measures.

**Check.** The trace of the unit circle meets $B(1,1/2)$ and fails
containment. A restriction to this ball discards the circle.

## Scope and ownership

This roadmap owns the planar bridge construction, time-shift quotient,
loop measures and the laws of their Poisson collections.
[SpatialPointProcessFoundations](../SpatialPointProcessFoundations/README.md)
§§5.1, 6.1 covers the general Poisson theory. Here the σ-finite
random-measure API suffices on the standard Borel loop space.
Cluster boundaries, conformal loop ensembles, restriction after
random exploration and identifications with field observables lie
outside the scope.

## Exact supplier contracts

### From StochasticCalculus

[StochasticCalculus](../StochasticCalculus/README.md) §7.2 supplies the
common inverse-clock theorem for a planar Brownian motion started in
a connected plane domain under a nonconstant holomorphic map. Use the
joint Brownian law up to the terminal clock, strict increase before
exit, and the independent continuation on a product extension for
finite clocks. Section 3.2 of this roadmap proves the exit identification
for bounded biholomorphic images and the integrated bridge comparison.

### From Tau Ceti

- Use `TauCeti.compactsMeasurableSpace` locally with
  `TauCeti.borelSpace_nonemptyCompacts` for the Hausdorff Borel
  structure on `TopologicalSpace.NonemptyCompacts ℂ`.
- Use `TauCeti.deriv_ne_zero_of_injOn` and
  `DifferentiableOn.invFunOn` on open sets, with holomorphicity and
  injectivity on the source.
- Use `TauCeti.wienerMeasure` with
  `TauCeti.isPreBrownianReal_eval_wienerMeasure` on continuous paths.
  Use `TauCeti.standardBrownianBridgeMeasure` with its Gaussian
  process, mean zero, covariance $\min(s,t)-st$ and endpoint laws.
  Apply `MeasureTheory.Martingale.eLpNorm_biSup_eNorm_le` at exponent
  two to the Brownian coordinate martingale on a countable dense
  subset of $[0,1]$ with terminal time one.
- Use `Measure.poissonLaw`, `Measure.isPoissonRandomMeasure_poissonLaw`
  and `IsPoissonRandomMeasure.hasLaw_poissonLaw` for σ-finite
  intensities. Use `IsPoissonRandomMeasure.map`, `.restrict` and
  `.indepFun_restrict` with the measurable transport and containment
  sets. Apply `.ae_isIntegerValued` on the countably generated loop
  space and `AEMeasurable.exists_ae_occurrence_enumeration_of_cover`
  with the standard Borel structure and the cover of §4.1.

### From Mathlib

Use continuous maps on the unit interval with the uniform topology,
`ContinuousMap.measurable_iff_eval` for path-valued maps, product
measures, integration of nonnegative measurable functions, Gaussian
laws, Lebesgue substitution and the real change of variables formula.
In dimension two identify multiplication by a complex derivative with
a real linear map of determinant $|\phi'|^2$.

## References

- **LW.** Gregory F. Lawler and Wendelin Werner,
  [The Brownian loop soup, arXiv v1](https://arxiv.org/pdf/math/0304419).
  Sections 3.1.1 and 3.2 give the interior path measures.
  Section 4.1, equations (15)–(16) and Proposition 6 give the loop
  measure, unit weights and conformal invariance. Page 21 describes
  the Poisson collection and independence under restriction.
- Gregory F. Lawler, [Brownian measures, §2, pp. 17–20](https://www.math.uchicago.edu/~lawler/brownmeasure.pdf#page=17),
  Proposition 2.1 and Theorem 1, for the change of root and its
  relation to the image clock.
- Nathanaël Berestycki and James Norris,
  [Lectures on Schramm–Loewner Evolution, 22 August 2023, §9.4](https://homepage.univie.ac.at/nathanael.berestycki/wp-content/uploads/2023/08/SLEvienna.pdf#page=105),
  equations (85)–(86) for loop measure and soup restriction. The
  Poisson multiplier here is their $\lambda/2$.
