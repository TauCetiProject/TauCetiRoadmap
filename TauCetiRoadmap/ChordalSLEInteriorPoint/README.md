# Roadmap: chordal SLE at an interior point

**Summary.** Fix $z=x+iy$ in the upper half-plane and run chordal
Schramm–Loewner evolution from zero towards infinity with $\kappa>0$.
How long does $z$ remain in the domain, and which side of the path
does it see? Prove that its lifetime is infinite almost surely exactly
for $\kappa\le4$. Its limiting conformal radius in the remaining
domain is positive almost surely exactly for $\kappa<8$.

For $0<\kappa<8$ the trace stays a positive distance from this fixed
point almost surely. For $4<\kappa<8$ the point is therefore swallowed
without being visited. Prove that the whole trace has area zero, and
that the probability of passing to the left of $z$ is
$$
 \frac{\displaystyle\int_{-\infty}^{x/y}(1+u^2)^{-4/\kappa}\,du}
      {\displaystyle\int_{-\infty}^{\infty}(1+u^2)^{-4/\kappa}\,du}.
$$
Here we read the side just before the lifetime. Continue the tip to
infinity by the hyperbolic geodesic in the remaining domain. Passage
to the left means that eventually $z$ is connected to the far positive
end of the line of height one in the complement of the curve and this
continuation. At four the probability is $1-\arg(z)/\pi$.

For $\kappa>8$ prove that the trace reaches the fixed point at its
lifetime and that the relative hull has no unvisited points at any
finite time. At eight prove that for almost every driver these trace conclusions
hold for every continuous tip of that driver.

ChordalSchrammLoewnerEvolution supplies the half-plane flow, its
lifetime, and the continuous trace away from eight. StochasticCalculus
supplies integration, Brownian clocks and martingale convergence.
Layer 1 changes time using the height of the mark. Layer 2 computes
the side probabilities and the two thresholds, and gives a radius
transform at four. Layer 3 turns these facts into statements about paths.

## Conventions

- Use the driver space, half-plane $\mathbb H$, maps $g_t$ and relative
  hulls of ChordalSchrammLoewnerEvolution. Thus $\dot g_t=2/(g_t-W_t)$
  and half-plane capacity is $2t$. The law `sle κ` is that of
  $W=\sqrt\kappa B$ for a standard Brownian motion. Work with the
  ambient-null augmentation and its right-continuous hull on the
  original Borel path space. When a result requires completion,
  transport it back on measurable versions.
- Write $T=T_z$ for `life W z`. All time limits at $T$ are from
  $0\le t<T$, including $t\to\infty$ when $T=\infty$ (`before`).
  In that case the filter is `atTop` (`before_top`).
  Use $D_t=\{w\in\mathbb H:t<T_w\}$ and $F_t(u)=g_t^{-1}(u+W_t)$.
  A trace here satisfies the locally uniform tip condition `IsTip`.
  For deterministic drivers it starts at $W_0$.
- Fix the point **before** drawing the sample unless a statement says
  otherwise. In particular a null event depending on $z$ cannot be
  discarded for all $z$. [Suggested.lean](Suggested.lean) gives
  interfaces. RS and S refer to the sources in References.

## Layer 1: the clocks of a marked point

### 1.1 Height and conformal radius

For any continuous real driver and $z\in\mathbb H$, on $[0,T)$ set
$$
 Z_t=X_t+iY_t=g_t(z)-W_t,\qquad \Theta_t=\arg Z_t\in(0,\pi),\qquad
 s(t)=\tfrac12\log(y/Y_t),\qquad R_t=\frac{2Y_t}{|g_t'(z)|}.
$$
Use `imagePoint`, `angle`, `heightTime` and `conformalRadius`, all
defined to be zero outside $D_t$. Prove joint continuity on survival,
dependence only on the stopped driver and joint Borel measurability
of these extensions (`observations`). Prove
that the filter `before` is nontrivial and that convergence there can
be checked along rational times for continuous real functions with a
specified finite limit. Use closed error bounds shrinking to zero.
Thus such limit events are measurable for a Borel family with variable
lifetime, by testing all rational times in the tail beyond some
rational lower bound strictly below $T$.

Identify $R_t$ as the modulus of the derivative at zero of a conformal
bijection of the disk onto $D_t$ taking zero to $z$. Compose the inverse
flow with a Möbius map. Prove $R_0=2y$, $s(0)=0$ and (`clock_rates`)
$$
 \dot s(t)=|Z_t|^{-2},\qquad
 \partial_t\log R_t=-4(\Im(1/Z_t))^2.
$$
Indeed $\dot Y_t=-2Y_t/|Z_t|^2$ and $\partial_t\log |g_t'(z)|=
-2\Re(1/Z_t^2)$. Include right derivatives at zero. Deduce strict
monotonicity in opposite directions and the measurable limit
$R_*=\inf_{t<T} R_t\ge0$ (`lastRadius`), also an infimum over
surviving rational times.

Prove `radius_criterion`. Positivity of $R_*$ is equivalent to one
disk of positive radius about $z$ lying in every $D_t$ for $t<T$.
An included disk gives a lower bound by Schwarz's lemma. Conversely
postcompose the disk parametrizations with the fixed Cayley map from
$\mathbb H$ to the disk sending $z$ to zero. These disk maps vanish at
zero and their derivatives have modulus at least $R_* /(2y)$. Taylor
coefficients are bounded by one by Cauchy's estimates, so on a small
circle the nonlinear remainder is bounded by twice the squared radius.
Choose that radius below $1/2$ and sufficiently small compared with the
derivative bound. Rouché applied to the linear term against the full
map minus a small target gives a common image disk. Pull back by the
fixed Cayley map.

*Needs:* ChordalSchrammLoewnerEvolution §§1.1–1.2, 2.1; Tau Ceti Rouché theorem, Mathlib Schwarz lemma, complex analytic functions, filters and parameter measurability.

**Check.** For the zero driver and $z=iy$ one gets $T=y^2/4$,
$Y_t=\sqrt{y^2-4t}$ and $R_t=2(y^2-4t)/y$. The radius decays linearly
at collision while the height decays as a square root.

### 1.2 Reaching every height time

Under `sle κ` prove $s(t)\uparrow\infty$ at $T$ almost surely. Construct
the inverse $t(s)$ as the infimum of surviving times with clock at
least $s$ (`physicalTime`). Prove `clock_exhaustion`, uniqueness,
continuity, strict increase, both inverse laws and
$$
 t'(s)=|Z_{t(s)}|^2,\qquad Y_{t(s)}=y e^{-2s}.
$$
Prove joint measurability using surviving rational times strictly
above the requested level, assigning zero to an empty infimum. Prove
the stopping time property in the augmented filtration at each level.

For a finite lifetime the claim follows from collision. To handle
infinite lifetime apply Itô to $\log Z$ on the upper branch:
$$
 d\log Z_t=(2-\kappa/2)Z_t^{-2}\,dt-\sqrt\kappa Z_t^{-1}\,dB_t.
$$
Construct stopped processes up to the minimum of $n$, first
$Y_t\le 1/n$ and first $|Z_t|\ge n$, starting at zero if already out.
These times increase to $T$ by continuity, collision and compactness.
All identities agree on overlaps. For a positive integer $m$ use
the continuous adapted clock $\min(s(t),m+1)$ before $T$, extended
by $m+1$ afterwards. Its first passage above $m$ is an extended
stopping time, infinite if the level is never reached. Use this
time to rule out a finite clock at infinite lifetime. The noise integrands
killed at this level and at $T$ have squared integrals at most
$\kappa m$ in each coordinate. Use the increasing stops to define
the predictable integrands and take their square-integrable limits.
The martingales converge at infinity and the drift is absolutely
integrable. On the event $T=\infty$, $\sup s(t)<m$ this would give a
finite limit for $\log Z_t$ and hence a strictly positive limit
for $\dot s(t)$, a contradiction. Take countably many $m$.

On the resulting full event the strict inverse of each capped clock
at levels through $m$ equals `physicalTime` by strict increase before
the cap. Thus `physicalTime` at each level is a finite stopping time
after ambient null augmentation. Write $\mathcal F$ for the
right-continuous hull of the augmented driver filtration. Take the
common full event on which the clock exceeds each positive integer
at some surviving rational time. Its complement is Borel and null,
hence belongs to $\mathcal F_0$. Set $\tau_s=t(s)$ on this full event
and $\tau_s=0$ on its complement for every $s$. These finite stopping
times are nondecreasing in $s$ on every path. No use of the empty-infimum
value enters the exhaustion argument.

*Needs:* §1.1, ChordalSchrammLoewnerEvolution §§1.1, 2.2, StochasticCalculus §§0.2–0.4, 1.3, 2.2–2.4, 3.3–3.4, 5.1, 7.1.

## Layer 2: the one-dimensional diffusion

### 2.1 Scale and passage to the two ends

In height time put $V_s=\operatorname{arsinh}(X_{t(s)}/Y_{t(s)})$
(`position`). Use the stopped driver filtration
$\mathcal G_s=\mathcal F_{\tau_s}$ from §1.2. Prove that $V$ is adapted
to it and construct a Brownian motion $\beta$ whose increments
$\beta_t-\beta_s$ are independent of $\mathcal G_s$ for $s\le t$.
Prove (`diffusion`)
$$
 dV_s=\sqrt\kappa\,d\beta_s+(4-\kappa/2)\tanh V_s\,ds,\qquad
 V_0=\operatorname{arsinh}(x/y).
$$
First apply Itô to $v_t=\operatorname{arsinh}(X_t/Y_t)$ in physical
time on the stopped intervals of §1.2. By S (2) the ratio has drift
$4(X_t/Y_t)|Z_t|^{-2}$ and noise coefficient $-\sqrt{\kappa}/Y_t$.
This gives
$$
 dv_t=(4-\kappa/2)\tanh(v_t)|Z_t|^{-2}\,dt
       -\sqrt\kappa\,|Z_t|^{-1}\,dB_t.
$$
Evaluate at $t(s)$ and substitute the clock in the ordinary drift
integral. The remaining noise is $\sqrt\kappa\,\beta_s$ with
$\beta_s=-\int_0^{t(s)}|Z_u|^{-1}\,dB_u$. At each fixed clock cap
the integral stopped there is bounded in mean square, so sampling at
$t(s)$ up to the cap gives a continuous martingale with bracket $s$.
Use sampling also on its square minus bracket, by uniform integrability
of the squared stopped martingale from its $L^2$ terminal value.
Patch integer caps and use Lévy's characterization in the filtration
at the inverse stopping times. Evaluate continuous adapted versions
of the integrals and the stopped coordinate $v$ at these times.
For literal adaptation of `position` use its Borel formula and the
ambient null sets. Keep this common filtration for the scale and
restart arguments.

For $0<\kappa<8$ prove that $V_s$ tends to one of $+\infty,-\infty$
almost surely. Its probability of tending to $+\infty$ is
$P_\kappa(z)$, the integral ratio in the summary (`passageProb`).
This is the event $\Theta_t\to0$ at $T$ (`toRight`). The other limit
gives $\Theta_t\to\pi$. Prove measurability and the probability
identity (`angle_law`), strict increase with $x/y$, positive dilation
invariance (`passage_order`) and $P_\kappa(-\bar z)=1-P_\kappa(z)$
(`reflected`).

Use scale $S(v)=\int_0^v(\cosh u)^{1-8/\kappa}\,du$.
For every $\kappa>0$ show $S(V_s)$ is a continuous local martingale
with bracket $\kappa\int_0^s S'(V_u)^2\,du$. Below eight it is bounded
and hence convergent with finite total bracket almost surely by the
stopped second moment identity. A limiting value in the interior
would force $V_s$ to converge to a finite point and the bracket to
diverge. Compute the terminal probabilities by expectation and
substitute $w=\sinh u$ in the scale integral, giving the density
$(1+w^2)^{-4/\kappa}$. Compare S (2)–(5).

*Needs:* §§1.1–1.2, StochasticCalculus §§1.3, 2.2–2.4, 3.3–3.4, 4.1, 5.1, 5.5, 7.1, Mathlib inverse hyperbolic functions and real integrals.

**Check.** Reflection gives probability $1/2$ anywhere on the positive
imaginary axis (`symmetric`). At eight the integral of the proposed
density over the whole line diverges logarithmically.

### 2.2 Lifetime and loss of radius

Prove both equivalences almost surely at each fixed $z$ (`phases`)
$$
 T=\infty\ \Longleftrightarrow\ \kappa\le4,\qquad
 R_*>0\ \Longleftrightarrow\ \kappa<8 .
$$
Use
$$
 t'(s)=y^2 e^{-4s}\cosh^2 V_s,\qquad
 \log (2y/R_{t(s)})=4\int_0^s(\cosh V_u)^{-2}\,du .
$$

- Below eight, §2.1, Brownian sublinear growth and Cesàro averaging
  give $|V_s|/s\to4-\kappa/2$. This gives a finite integral of inverse
  squared cosh and exponential rate $4-\kappa$ for $t'(s)$.
- At four the zero exponential rate leaves the lifetime undecided.
  By §1.2, $\log |Z_t|$ is a local martingale before $T$. Stop on
  reaching lower or upper levels $l<\log|z|<u$. The probability of
  reaching $l$ first is at most $(u-\log|z|)/(u-l)$ by stopping
  additionally at the localizing times and taking limits. At any
  finite collision the log tends to $-\infty$ with finite supremum.
  Send $l\to-\infty$ then take the union over integer $u$ to prove
  `survives_four`.
- At or above eight the drift of $V$ points inward or vanishes.
  On either side of zero compare with the Brownian increment since
  the last zero, or since time zero if there is none. Thus
  $|V_s|\le |V_0|+2\sqrt\kappa\sup_{u\le s}|\beta_u|=o(s)$ almost surely.
  The physical lifetime is finite. Since $S'\ge1$, the scale
  martingale is a Brownian motion on an unbounded clock, up to its
  initial value. It returns to zero at arbitrarily late times.
  Starting at successive zeros spaced at least a fixed small
  $\delta>0$ apart, the probability of staying within $[-1,1]$ for
  the next $\delta$ is bounded below conditionally by a positive
  constant. Use bounded drift, Brownian restart and a maximal bound
  for the Brownian increment. Iterated conditioning bounds the
  probability of $n$ consecutive failures by a geometric sequence.
  Infinitely many successes force the radius integral to diverge.

*Needs:* §§1.1–1.2, 2.1, StochasticCalculus §§1.4, 2.2–2.4, 4.1, 6.1–6.2, 7.2, Mathlib asymptotics and integration.

### 2.3 The angle clock at four

At $\kappa=4$ prove $P_4(z)=1-\arg z/\pi$ (`prob_four`) by integrating
the Cauchy density. By the logarithm equation the angle is a bounded
martingale with bracket $A_t=\log(2y/R_t)$. In this clock prove that
it is Brownian motion started at $\arg z$ and stopped on exiting
$(0,\pi)$ (`angleClock`, `exitAngle`, `angle_four`). Apply the
finite-clock representation to $\Theta_t-\arg z$ on the first
factor and continue after the terminal clock by the independent
second path on `(sle 4).prod (sle 1)`. The exit time equals $A_\infty$
by strict increase, survival at every finite physical time, continuity
and the two angular limits.

For $b\ge0$ prove (`radius_four`)
$$
 \mathbb E[(R_* /(2y))^b]=
 \frac{\cosh((\arg z-\pi/2)\sqrt{2b})}
      {\cosh((\pi/2)\sqrt{2b})}.
$$
Apply Itô to the cosh numerator at the moving angle, multiplied
by $e^{-bA_t}$. The drift cancels and the process is bounded.
Pass to the terminal value by dominated convergence.

*Needs:* §§1.1–1.2, 2.1–2.2, StochasticCalculus §§4.1, 5.1, 7.2, Mathlib arctangent and hyperbolic functions.

**Check.** At $z=i$ and $b=1/2$ the expectation is $1/\cosh(\pi/2)$.
Using only the height in place of the conformal radius would give zero.

## Layer 3: interpreting the trace

### 3.1 Missing, swallowing and reaching a point

For almost every driver prove `trace_phases` for every continuous tip
of that driver. The exceptional set can depend on $z$. For $\kappa<8$ the entire trace has positive distance from $z$.
For $\kappa\ge8$ it visits $z$ at $T$. Use the following implications.

- If $R_*>0$, a fixed open ball about $z$ lies in every $D_t$ before
  $T$. The previous trace misses this ball. At finite $T$, continuity
  still gives avoidance through $T$. Shrink the ball inside $\mathbb H$.
  It is connected and misses the trace through $T$, and its center
  is outside $D_T$. The whole ball therefore misses $D_T$ by generation.
  Every subsequent tip lies in $\overline{D_T}$ by nested domains
  and the inverse-map limits. This proves avoidance also afterwards.
- At finite $T$ with $R_*=0$, if $z$ is missed by the compact trace
  through $T$, a small disk about it avoids this trace. By connectedness
  and generation the disk would lie in every $D_t$ before $T$.
  Any visit must be at $T$ itself since $z$ survives earlier times.

Below eight prove `area_zero` for the range over all times. Take the
measurable tip and test incidence on each compact interval by infima
of distances at dense times including the endpoints. Integrate first
over drivers for fixed $z$ and use Tonelli, then tip uniqueness. The
trace lies in the closed upper half-plane and the real line is null.

At and above eight show simultaneously in $t$ that the relative hull
equals $\mathbb H\cap\gamma[0,t]$ (`no_pockets`) whenever a continuous
tip exists, almost surely. Intersect the fixed-point conclusions
on a countable dense set. A hull point off the compact trace would
give an open ball of such points by generation, contradicting the
dense set conclusion. For $\kappa>8$ the trace exists and its closure
is the closed upper half-plane almost surely (`dense_trace`). Use
the supplied existence for $\kappa\ne8$ and the finite-time visits
on the same countable dense set.

*Needs:* §§1.1, 2.2, ChordalSchrammLoewnerEvolution §§1.2–1.3, 4.3, 5.1–5.2, Mathlib compactness, connected components and Tonelli.

### 3.2 Which side contains the point?

For any driver admitting the continuous tip, $t<T$ and $0<a<\pi$,
continue the tip along the simple ray
$$
 \eta_{t,a}(r)=F_t(re^{ia}),\qquad 0<r<\infty
$$
(`ray`). Prove it tends to the tip at zero and escapes to infinity
(`ray_limits`), the latter by the inverse expansion. For the first limit apply Montel to
$u\mapsto F_t(r_n u)$ on $\mathbb H$ along any sequence $r_n\downarrow0$.
The reverse ODE bounds the images locally uniformly by a rectangle.
All subsequential limits agree with the tip on $i(0,\infty)$ and
hence everywhere. For $a=\pi/2$ this is the conformal image of the
vertical geodesic.

Define `onRight` by connectivity in
$\mathbb H\setminus(\gamma[0,t]\cup\eta_{t,a}((0,\infty)))$
to $R+i$ for every sufficiently large positive $R$.
Prove it is equivalent to $\Theta_t<a$ (`side_iff`). By generation,
any such connection stays in $D_t$. In centered coordinates the
remaining domain splits into two open sectors and the far positive
test point has angle tending to zero. The other sector connects to
$-R+i$. A point on the ray is in neither component. The same
description holds with any fixed positive test height.

For $0<\kappa<8$ prove that almost surely the side stabilizes as
$t\uparrow T$, uniformly for all angles in any compact subset
of $(0,\pi)$ (`stable_side`). Use §2.1. The curve passes to the left (`passesLeft`)
when the vertical continuation eventually puts $z$ on the right.
Prove the event is measurable in the completion and has probability
$P_\kappa(z)$ (`passage`) for any choice of trace satisfying `IsTip`
almost surely. It agrees
almost surely with the Borel angular event, so no measurability
assumption on a choice of connecting paths is involved. This specifies
passage also when the trace closes a pocket at a finite lifetime.

*Needs:* §§1.1, 2.1, 3.1, ChordalSchrammLoewnerEvolution §§1.2, 2.1, 5.1–5.2; Tau Ceti Montel theorem, Mathlib analytic identity principle and connected components.

## Worked examples

- At $z=1+i$ the probability at four is $3/4$. The probability of
  the opposite side is $1/4$. This distinguishes the orientation.
- At $\kappa=8/3$ the antiderivative of the scale density is
  $u/\sqrt{1+u^2}$, so $P_{8/3}(z)=(1+x/|z|)/2$. At $\kappa=6$
  the lifetime is finite, but the trace misses the point.
- The vertical slit at zero driver passes through $i$ and keeps
  angle $\pi/2$ until collision. This explains the strict
  positive-parameter hypothesis on the random phase statements.

## Scope and ownership

The scope is one interior mark, its conformal radius, and the side
read by continuation in the centered chart. The probability is
Schramm's normalized scale formula. S also uses winding of a closed
curve at large physical times. Transience of the trace, a comparison
with that winding convention, percolation limits and simultaneous
avoidance of all interior marks are outside the targets. The driver
statements at eight apply unconditionally. A trace
existence theorem at eight is separate.

ChordalSchrammLoewnerEvolution treats real marks, trace construction
away from eight and simplicity up to four. The present fixed-point
survival and area conclusions allow integration of observables at
interior marks without needing positive distance of a whole test
support from the growing hull.

## Exact supplier contracts

### From ChordalSchrammLoewnerEvolution

Use [§§1.1–1.3](../ChordalSchrammLoewnerEvolution/README.md#11-survival-dependence-and-collision)
for maximal lifetime, continuity on survival, collision, conformality,
spatial derivatives, nested domains and the expansions at infinity.
Sections 2.1–2.2 give inverse observations, causality and the driver
law. Section 4.3 gives the measurable tip at each $\kappa\ge0$
other than eight. Sections 5.1–5.2 identify the unbounded component
and path law, including deterministic generation from `IsTip`.

### From StochasticCalculus

Use [§§0.2–0.4](../StochasticCalculus/README.md) and §§1.3–1.4 for
the augmented filtration, adapted versions, `IsFilteredBrownian`
and sublinear growth. The signature of `diffusion` uses the three
conditions of [`IsFilteredBrownian`](../StochasticCalculus/Suggested.lean)
at revision `17c6c1f0d` explicitly on the driver space.
Sections 2.2–2.4, 3.3–3.4, 4.1, 5.1 and 5.5
supply sampling, maximal inequalities, continuous local martingales,
stopped integrals, brackets, open-domain Itô and Lévy characterization.
Sections 6.1–6.2 supply restart and real level hitting. Sections
7.1–7.2 give strict inverse clocks and Brownian representation
including the extension for finite terminal bracket. Apply §7.1
to the global capped clocks of §1.2 here.

### From Tau Ceti

Use `MeasureTheory.Filtration.ambientNullAugmentation` on the Borel
driver space before taking the right-continuous hull.
Apply `TauCeti.rouche_exists_eq_zero_iff` to a disk inside the unit
disk and `TauCeti.montel` to locally bounded holomorphic functions
on the half-plane.

### From Mathlib

Use `MeasureTheory.IsStoppingTime.measurableSpace` for the stopped
driver history. Use `Real.arsinh`, the upper-half-plane branch of the complex logarithm,
interval integrals, real powers, the Cauchy estimates, and
`connectedComponentIn` in the ordinary plane topology. Use Lebesgue
measure on $\mathbb C$ for area.

## References

- S. Oded Schramm, [*A percolation formula*, v2](https://arxiv.org/pdf/math/0107096#page=3),
  Theorem 2, Lemma 3 and equations (2)–(5), pp. 3–5.
  Start from the ratio in physical time in (2), p. 4. Section 2.1 here
  applies the inverse hyperbolic sine and then changes to height time.
  The integral form avoids hypergeometric continuation.
- RS. Steffen Rohde and Oded Schramm, [*Basic properties of SLE*, v4](https://arxiv.org/pdf/math/0106036v4#page=29),
  §6, Theorem 6.4 and Lemma 6.5 for swallowing. The no-pocket
  argument uses a countable dense set as in that proof.
- For the endpoint trace compare Leonardo Bonanno's
  [Lean statement at eight](https://github.com/leobon12/lean-formalizations/blob/bd7b80b59a02339db6a885f3b9e4f8a2eed80922/InteractingSLE/Frozen/SLE8/ContinuousTrace.lean#L22-L37).
  It gives a continuous trace by locally uniform convergence of the
  inverse maps at $iy$ as $y$ decreases to zero. Here the trace
  implications at eight assume `IsTip` in the chordal roadmap's own
  coordinates.
