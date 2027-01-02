# Roadmap: Weil–Petersson welding by matching boundary lengths

**Summary.** Suppose two copies of the real line carry length elements
$e^{u(x)}\,dx$ and $e^{v(y)}\,dy$. How should the upper and lower half-planes
be joined so that corresponding intervals have the same length?

For real measurable functions $u,v$ of finite homogeneous $H^{1/2}$ energy,
construct the unique increasing homeomorphism $h$ fixing zero such that

$$
 \int_a^b e^{u(x)}\,dx=\int_{h(a)}^{h(b)} e^{v(y)}\,dy \qquad(a<b).
$$

Prove that $h$ is locally absolutely continuous and quasisymmetric, and that
$\log h'=u-v\circ h$ almost everywhere has finite homogeneous $H^{1/2}$
energy. Show directly that the Beurling–Ahlfors extension has square-integrable
complex dilatation for hyperbolic area. This makes $h$ a Weil–Petersson
homeomorphism. Finally construct the conformal maps $f,g$ on the two sides,
with boundary values $f(x)=g(h(x))$. Their common boundary is a quasiline.
Fixing the images of $0,1,\infty$ under the upper chart gives uniqueness.

Tau Ceti supplies the fractional energy and a John–Nirenberg estimate.
PlanarQuasiconformalMaps supplies boundary extension, the calculus of
dilatations and removability across the real axis. TeichmullerGeometry supplies
the measurable Riemann mapping theorem on the plane. Layer 1 constructs the
length coordinates. Layer 2 shows how changes of variables act on boundary
energy. Layer 3 estimates the extension inside the half-plane. Layer 4 solves
the conformal welding problem.

## Conventions

- Use Lebesgue measure on $\mathbb R$ and Euclidean area $dA$ on $\mathbb C$.
  Write $\mathbb H^+$ and $\mathbb H^-$ for the open upper and lower half-planes,
  respectively. The hyperbolic area element is $dx\,dy/y^2$.
- Use real representatives and almost everywhere measurability for Lebesgue
  measure. Write $u_I=|I|^{-1}\int_I u$ and $\fint_I$ for the average over a
  bounded interval of positive length. Null modifications are immaterial.
  Retain additive constants.
- Use increasing order isomorphisms of $\mathbb R$, written `ℝ ≃o ℝ`.
  They are homeomorphisms. For $M\ge1$ use `IsQuasisymmetric M h` from
  PlanarQuasiconformalMaps. The ratio of lengths of the images of consecutive
  intervals of the same length lies in $[1/M,M]$.
- A Weil–Petersson boundary map here admits a quasiconformal self-map of
  $\mathbb H^+$ extending it whose complex dilatation $\mu=F_{\bar z}/F_z$
  satisfies $\int_{\mathbb H^+}|\mu|^2\,dA/y^2<\infty$.
  All area estimates use the square of the norm of the coefficient.
- VW denotes Viklund–Wang and STW denotes Shen–Tang–Wu, as listed below.

## Layer 1: the length coordinate

### 1.1 Homogeneous energy and oscillation

Use `energy` and `HasHalfEnergy` for
$$
 E(u)=\iint_{\mathbb R^2}\frac{|u(s)-u(t)|^2}{|s-t|^2}\,ds\,dt
 \quad\text{and}\quad u\text{ measurable a.e.},\ E(u)<\infty .
$$
Use `TauCeti.slobodeckijEnergy volume (1 / 2) 2`, with the integrand zero
on the diagonal. Prove that `HasHalfEnergy` is closed under addition, scalar
multiplication and almost everywhere equality. Prove invariance of $E$ under
affine changes of variable with nonzero slope. For every $u$ with
`AEMeasurable u volume` prove that $E(u)=0$ exactly when $u$ is almost
everywhere constant (`energy_zero_iff`). Measurability lets us pass from a
zero nonnegative integral to an almost everywhere zero integrand and then
take a section by Fubini. For $u$ of finite energy prove local square
integrability (`local_square`). On $I^2$,
$|s-t|\le |I|$, so Fubini gives a section $t$ with $u-u(t)\in L^2(I)$.

For the same finite-energy $u$, write $V_I(u)=\fint_I |u-u_I|^2$. Prove
$$
 V_I(u)=\frac{1}{2|I|^2}\int_{I^2}|u(s)-u(t)|^2\,ds\,dt
 \le \frac12\int_{I^2}\frac{|u(s)-u(t)|^2}{|s-t|^2}\,ds\,dt .
$$
In particular the mean absolute deviation on any interval is at most
$\sqrt{E(u)/2}$. Prove the same estimate in the one-coordinate cube model
of Tau Ceti's BMO seminorm by identifying $x$ with the constant function on
a singleton. The sup norm gives the same intervals and normalized averages.

*Needs:* Tau Ceti fractional Sobolev energy and bounded mean oscillation, Mathlib change of variables, Tonelli and Cauchy–Schwarz.

**Check.** The nonzero constant $c$ has zero energy and lies outside
$L^2(\mathbb R)$. Adding $c$ preserves energy (`energy_add_const`)
and multiplies lengths by $e^c$.

### 1.2 Arbitrary exponential moments of the oscillation

Assume `HasHalfEnergy u`. For every $p>0$ prove `exponential_average`.
There exists $C(u,p)<\infty$
such that for every $I$ the integrand is integrable and
$$
 \fint_I e^{p|u-u_I|}\le C(u,p).
$$
For $N>0$ let $v_N$ be $u$ clipped to $[-N,N]$ and $w_N=u-v_N$.
The operation taking a number to its excess over its clipping is
$1$-Lipschitz. Thus $E(w_N)\to0$ by dominated convergence. Choose $N$
so that $12p\sqrt{E(w_N)/2}\le\log 2$. Apply the one-dimensional
John–Nirenberg bound to $w_N$ using §1.1. The clipped part costs at most
$e^{2pN}$, giving $C(u,p)=2e^{2pN}$. This proves the bound at every scale
with the same constant. Compare VW §2, equation (2.4).

Define `lengthMeasure` by the density $e^u$. Deduce local finiteness,
equivalence with Lebesgue measure, absence of atoms, positive mass on every
nonempty open interval, and
$$
 e^{u_I}\le\fint_I e^u\le C(u,1)e^{u_I}.
$$
For adjacent equal intervals $I,J$ the differences of their averages from the
average on the union are bounded by twice its mean absolute deviation. Deduce
uniform comparison of their lengths for this measure, in both directions.

*Needs:* §1.1, Tau Ceti John–Nirenberg exponential average, Mathlib dominated convergence, Jensen's inequality and measures with density.

### 1.3 Coordinates and inverses

Assume `HasHalfEnergy u` as in §1.2. Define `coord` by the oriented integral
$U(x)=\int_0^x e^{u(t)}\,dt$.
Prove `length_coordinate`. This gives an increasing quasisymmetric
homeomorphism fixing zero and $U'=e^u$ almost everywhere. Prove local
absolute continuity in both directions, including
$(U^{-1})'=e^{-u\circ U^{-1}}$ almost everywhere. Establish `Nonsingular`,
which requires null preimages for both maps.

Here is a route to surjectivity that uses the whole line. On the positive ray
compare $[0,R]$ and $[R,2R]$ by §1.2. The mass up to $2R$ is at least
$1+1/M$ times that up to $R$ for a fixed comparison constant $M$.
Iterate and do the same on the negative ray. For absolute continuity of
the inverse, push the length measure through $U$. It agrees with Lebesgue
measure on bounded intervals by construction and hence on Borel sets.
Use equivalence of the two measures for null sets. Integrating
$e^{-u\circ U^{-1}}$ on $[U(a),U(b)]$ gives $b-a$, which also identifies
the derivative. Compare VW Lemma 2.4 for infinite mass on both rays.

*Needs:* §§1.1–1.2, PlanarQuasiconformalMaps §7.2, Mathlib interval integrals, absolute continuity and measure uniqueness.

**Check.** For $u=c$ we get $U(x)=e^c x$ on both rays (`coord_const`).
For the step function $\mathbf 1_{(0,\infty)}$, $E$ diverges already on
$(-1,1)^2$ by integration across the jump, even though its length map is
bi-Lipschitz.

**Check.** Dropping finite energy can invalidate both §§1.2 and 1.3.
For $u(x)=x$ the energy integrand is one off the diagonal, so $E(u)=\infty$.
On $I=[-R,R]$ with $R>0$ we have $u_I=0$. For fixed $p>0$ the average
of $e^{p|u-u_I|}$ is $(e^{pR}-1)/(pR)$, unbounded as $R$ grows.
The coordinate $U(x)=e^x-1$ has range $(-1,\infty)$.

### 1.4 Matching two lengths

For $u,v$ of finite energy set $U=\mathrm{coord}(u)$ and $V=\mathrm{coord}(v)$.
Prove that $h=V^{-1}\circ U$ is the unique map satisfying `Matches`
(`matching_exists`). The interval condition determines $V(h(x))=U(x)$
on both rays (`match_coord`). Conversely, recover the integral over any
interval by subtracting endpoint values (`coord_sub`).
Prove `matching_map`. It transports $e^u\,dx$
to $e^v\,dy$, is quasisymmetric, and has the two null-set properties and
local absolute continuity in both directions. For absolute continuity under
composition, disjoint intervals have disjoint image interiors by monotonicity.
Prove
$$
 h'(x)=e^{u(x)-v(h(x))}\quad\text{for a.e. }x .
$$
Differentiate $V\circ h=U$ where all three derivatives exist. The null
preimage property of $h$ permits evaluation of $V'$ at $h(x)$.

Prove the identity, inverse and composition laws for matching a sequence
of length measures with the same marked origin (`match_id`,
`match_inverse` and `match_trans`). If $|u|\le A$ and $|v|\le B$
almost everywhere, prove `bounded_matching` with lower and upper distance
factors $e^{-A-B},e^{A+B}$ directly on intervals.

*Needs:* §1.3, PlanarQuasiconformalMaps §7.2, Mathlib real differentiation and pushforwards.

**Check.** For constants $a,b$ the match is $h(x)=e^{a-b}x$.
If both measures are multiplied by the same positive constant then $h$
is unchanged. Without the marked origin even $u=v=0$ admits every translation.

## Layer 2: composition on the line

### 2.1 Recovering the energy from interval values

Use half-open intervals $I_{k,j}=2^{-k}[j,j+1)$ for integers $k,j$.
For a real array $a_{k,j}$ write $A_k(x)=a_{k,\lfloor 2^kx\rfloor}$
(`levelValue`) for its step function and put
$$
 D_k=\sum_j |a_{k,j+1}-a_{k,j}|^2,\qquad
 B_k=2^k\int_{\mathbb R}|A_{k+1}-A_k|^2 .
$$
Use `ℝ≥0∞` for $D_k$ (`horizontal`), $B_k$ (`vertical`), and **all**
sums and nonnegative integrals in this estimate, including the sum over
integer levels. Prove `dyadic_recovery`. For every a.e. measurable $w$
with $A_k\to w$ almost everywhere as $k\to+\infty$,
$$
 E(w)\le C\sum_{k\in\mathbb Z}(B_k+D_k)
$$
for an absolute finite constant $C$.

Indeed, telescope from level $k$ towards finer scales. Weighted
Cauchy–Schwarz bounds $|w-A_k|^2$ by
$(\sum_{j\ge0}2^{-j/2})\sum_{j\ge0}2^{j/2}|A_{k+j+1}-A_{k+j}|^2$.
Multiply by $2^k$, integrate and sum over $k$. The factor left on
$B_{k+j}$ is proportional to $2^{-j/2}$. Now split pairs according to
$2^{-k}\le |x-y|<2^{1-k}$. In each band compare $w(x),A_k(x),A_k(y),w(y)$.
The outside terms are paid for by the preceding estimate, since for fixed
$x$ the band has length $2^{1-k}$ in $y$. The two step values are separated
by at most two index steps. Each index difference appears in boundedly many
cell pairs, each of area $2^{-2k}$, which gives the $D_k$ bound.

*Needs:* §1.1, Mathlib nonnegative integration, Cauchy–Schwarz and geometric sums.

**Check.** Let $a_{k,j}=\mathbf1_{j\ge0}$. Every $A_k$ equals the indicator
of the nonnegative ray. Then $B_k=0$ and $D_k=1$ at every level. Both
the sum and $E(w)$ are infinite. A real-valued `tsum` would give zero
for this divergent series.

### 2.2 Quasisymmetric pullback

For each $M\ge1$ obtain one $C_M<\infty$ such that
$$
 E(w\circ h)\le C_M E(w)
$$
for every $M$-quasisymmetric $h$ with null preimages of null sets and every
$w$ of finite energy (`energy_comp`). Prove well-definedness on a.e.
classes under this hypothesis. Compare VW Lemma 2.3. We use ordinary
representatives and state the null-set assumption explicitly.

Apply §2.1 with $a_{k,j}$ the unweighted Lebesgue average of $w$ on
$h(I_{k,j})$. At a Lebesgue point $y=h(x)$ of $w$, the image cell $J$
containing $y$ shrinks to it by continuity of $h$. Its mean of
$|w-w(y)|$ is at most twice the mean on the ball centered at $y$ with
radius $|J|$, since only endpoints can escape this ball. This works even
at a left endpoint. Pull back the exceptional set using nonsingularity.
Each parent average is a convex combination of its
two child values, so $B_k\le D_{k+1}$.

For consecutive cells with images $J,J'$ use
$$
 |w_J-w_{J'}|^2\le
 \frac{1}{|J||J'|}\int_{J\times J'}|w(s)-w(t)|^2\,ds\,dt.
$$
For each $s<t$ there is at most one contributing pair per level.
Its first length $L=|J|$ satisfies $L\ge(t-s)/(1+M)$ and the prefactor is
at most $M/L^2$. The images of cells containing $s$ are nested, and every
child has length at most $M/(1+M)$ times the parent's length. Sum backwards
from the finest contributing level to bound the sum of prefactors by
$C'_M/(t-s)^2$. Integrate by Tonelli. The argument works on the whole
line, including pairs on opposite sides of zero.

*Needs:* §2.1, PlanarQuasiconformalMaps §7.2, Mathlib Lebesgue differentiation and quasi-measure-preserving maps.

### 2.3 Log derivatives and the group law

For $u,v$ of finite energy and their matching $h$ from §1.4, prove
`matching_log` using §2.2. In particular,
$$
 E(\log h')\le 2E(u)+2 C_M E(v)
$$
for any quasisymmetry constant $M$ of the matching. This supplies the
boundary regularity in VW Proposition 2.5 by an interval argument.

For an increasing homeomorphism define `HasFiniteLogDerivative` by local
absolute continuity, positive derivative almost everywhere, and finite
energy of its log derivative. Require positivity explicitly since the
library logarithm is total. Show that every such map is a translate of
the coordinate associated with its log derivative (`log_coordinate`), by the
fundamental theorem on compact intervals. Deduce quasisymmetry, local absolute
continuity of the inverse and the two null-set properties. Check the
identity (`log_id`) and prove group closure (`log_group`), including the a.e. rules
$$
 \log(h^{-1})'=-(\log h')\circ h^{-1},\qquad
 \log(k\circ h)'=\log h'+(\log k')\circ h .
$$
Use §2.2 again for the inverse and the composite.

*Needs:* §§1.1, 1.3–1.4, 2.2, Mathlib absolute continuity and the chain rule.

## Layer 3: a Weil–Petersson extension

### 3.1 Interval variance and hyperbolic area

For $z=x+iy\in\mathbb H^+$ set $I_z=(x-y,x+y)$ and
$V(z)=V_{I_z}(u)$ (`oscillation`). Prove measurability and the identity
(`hyperbolicIntegral`, `oscillation_integral`)
$$
 \int_{\mathbb H^+} V(z)\,\frac{dx\,dy}{y^2}=\frac16 E(u).
$$
Assume `HasHalfEnergy u`. Writing $V(z)=(u^2)_{I_z}-(u_{I_z})^2$ gives
continuity for $y>0$ from the continuous primitives of $u$ and $u^2$
in §1.1. Use the double-integral formula of §1.1 and Tonelli.
For $s\ne t$ put $d=|s-t|$. The set of centers $x$
whose radius-$y$ interval contains both points has length $(2y-d)_+$,
so its contribution to the kernel is
$$
 \int_{d/2}^\infty \frac{2y-d}{8y^4}\,dy=\frac{1}{6d^2}.
$$
The diagonal is null. The constant uses both orders of the pair in $E$.

*Needs:* §1.1, Mathlib product integration, change of coordinates on the complex plane and interval integrals.

### 3.2 Estimating the Beurling–Ahlfors coefficient

Assume `HasFiniteLogDerivative h` as in §2.3. Put $w=\log h'$ and let
$F=\mathrm{BA}(h)$ be the
Beurling–Ahlfors extension of PlanarQuasiconformalMaps §7.2. Prove
`coeff_bound` for `extensionCoeff`. There is one finite $C(w)>0$ with
$$
 |\mu_F(z)|^2\le C(w)V_{I_z}(w) \qquad(z\in\mathbb H^+).
$$

For clarity, prove the following derivative formulas at **every** $z$ in
the upper half-plane. Write $a(t)=e^{w(x+ty)}$ and integrate in $t$ over
$[-1,1]$.
$$
 F_x=\tfrac12\int a+i\int\mathrm{sgn}(t)a,\qquad
 F_y=\tfrac12\int ta+i\int |t|a .
$$
Rewrite the extension using primitives of $h$, differentiate the endpoints,
and use absolute continuity and integration by parts on each half interval.
This avoids differentiating an a.e. derivative under a parameter integral.
In particular $\Re F_z\ge\tfrac12\fint_{I_z} e^w\ge e^{w_{I_z}}/2$.
In $F_{\bar z}$ the weight of $a(t)$ is
$(1/4-|t|/2)+i(\mathrm{sgn}(t)/2+t/4)$. Its integral is zero and
its norm is at most one. Subtract $e^{w_{I_z}}$ and bound the numerator by
$2\fint_{I_z}|e^w-e^{w_{I_z}}|$. Divide by the lower bound. Now use
$|e^s-1|\le |s|e^{|s|}$, Cauchy–Schwarz and §1.2 with $p=2$.
This gives $C(w)=16C(w,2)$ in terms of the exponential bound of §1.2.

*Needs:* §§1.2, 2.3, 3.1, PlanarQuasiconformalMaps §7.2, Tau Ceti classical Wirtinger derivatives, Mathlib absolute continuity and integration by parts.

**Check.** For $h(x)=ax+b$ with $a>0$, $F_x=a$ and $F_y=ia$, so
$\mu_F=0$. Halving the imaginary part of the extension would give
$\mu_F=1/3$ even for the identity.

### 3.3 Integrable dilatation

Use `dilatationEnergy` for the integral of $|\mu|^2$ against hyperbolic
area. Integrate the pointwise estimate with the **same** constant
(`dilatation_le`). Prove `wp_extension`. The specified extension is quasiconformal
with coefficient `extensionCoeff` and its dilatation energy is bounded by
$C(w)E(w)/6$. Identify the coefficient in the weak equation with the quotient
in §3.2 by classical differentiability and the positive lower bound for
$\Re F_z$. This proves the sufficient condition of STW Theorem 1.2 with a
specified witness. The pointwise estimate and the variance calculation
are the proposed route here.

*Needs:* §§3.1–3.2, PlanarQuasiconformalMaps §§2.1–2.2, 7.2, Mathlib comparison of nonnegative integrals.

## Layer 4: joining the two half-planes

### 4.1 The normalized welding problem

Define `Welds` for an increasing homeomorphism $h$ and two maps $f,g$ on
the closed upper and lower half-planes, respectively. Require continuity
and injectivity on each closed half-plane, holomorphicity in the interiors,
disjoint images of the interiors and the union of the two closed-side images
equal to the plane. Impose
$$
 f(x)=g(h(x))\quad(x\in\mathbb R),\qquad f(0)=0,\quad f(1)=1.
$$
Prove that every quasisymmetric $h$ has such a solution and that any two
solutions agree on their respective closed sides (`weld_quasisymmetric`).
Prove that the charts extend at infinity by infinity (`weld_atInfinity`)
and that the common
boundary is a quasiline (`IsQuasiline`, `seam_quasiline`), meaning the
image of the real line by a quasiconformal homeomorphism of the plane.
After adjoining infinity this gives a Jordan curve on the sphere and the
two open images are its complementary components. This is the normalization
in VW §2, p. 9.

Here are intermediate targets for the construction.

1. Reflect the Beurling–Ahlfors extension of $h$ to the lower half-plane,
   $H(z)=\overline{\mathrm{BA}(h)(\bar z)}$. Prove that $H$ and its inverse
   extend to mutually inverse maps of the closed lower half-plane. One
   route glues the extension and its reflection by the real values. The
   resulting continuous bijection of the plane is quasiconformal by
   removability across the real axis and is a homeomorphism. The coefficient
   below is the conjugate of the upper coefficient at $\bar z$.
2. Solve the plane Beltrami equation fixing $0,1$ with coefficient zero
   above and on the line and $\mu_H$ below. Call the solution $\Phi$.
   Take $f=\Phi$ above and $g=\Phi\circ H^{-1}$ below. The composition is
   conformal by equality of the two dilatations on the lower half-plane.
   The boundary values match, and $\Phi(\mathbb R)$ is the seam.
3. For any solution glue $f$ above to $g\circ H$ below. This map is
   continuous and bijective by the matching, injectivity, separation and
   covering conditions. Off the real line it has the same coefficient
   as $\Phi$. Apply removability to this **source** line, then uniqueness
   for the normalized plane solution. This proves agreement on both closed
   sides. Properness of the plane homeomorphisms gives the assertion at
   infinity. No length bound on the image seam enters this argument.

*Needs:* PlanarQuasiconformalMaps §§2.1–2.3, 3.2, 6.1, 7.2, TeichmullerGeometry §7.4, Mathlib topology of homeomorphisms and one-point compactification.

### 4.2 Welding the prescribed measures

For $u,v$ of finite energy, prove `weld_lengths` by applying §4.1 to the
matching of §1.4 with the extension
bound of §3.3. Give the boundary a measure by pushing the first length
through $f|_{\mathbb R}$. Prove `weld_measure`. The same measure is obtained by pushing
the second through $g|_{\mathbb R}$. Prove local finiteness by properness
and identify its support with the quasiline. This is a prescribed length
on the boundary. Its definition makes no reference to Euclidean arclength.

*Needs:* §§1.4, 2.3, 3.3, 4.1, Mathlib measure composition and support.

## Worked examples

- For constants $a,b$ take $f(z)=z$ above and $g(z)=e^{b-a}z$ below.
  The seam is the real line with density $e^a$ in its usual coordinate.
  The lower chart fixes $1$ only when $a=b$.
- Take $u(x)=\log(1+c(1-|x|)_+)$ with $c>0$ and $v=0$. This bounded
  compactly supported Lipschitz function has finite energy by splitting
  pairs at distance one. For $0\le x\le1$ the match is
  $h(x)=x+c(x-x^2/2)$ and for $x\ge1$ it is $x+c/2$. Extend by oddness.
  In particular $h(1)=1+c/2$ despite $f(1)=1$. This tests the distinction
  between fixing the charts and fixing the matching.

## Scope and ownership

The targets here are homogeneous boundary energy on the real line, mass
matching, the finite-energy estimate for the explicit extension and the
normalized conformal welding. PlanarQuasiconformalMaps owns the general
extension and the quasiconformal calculus. TeichmullerGeometry owns the
plane existence theorem. The converse characterization of arbitrary
Weil–Petersson boundary values, Loewner loop energy, universal Liouville
action and stochastic boundary measures are outside this scope.

## Exact supplier contracts

### From Tau Ceti

- `TauCeti.slobodeckijEnergy_def` and `TauCeti.slobodeckijEnergy_congr_ae`
  supply the product integral and representative independence in §1.1.
- `TauCeti.setLAverage_exp_mul_norm_sub_setAverage_ball_le_two_of_bmoSeminorm_le`
  applies on a finite product of real lines with Haar measure. For a singleton
  index its smallness hypothesis is $12pM\le\log 2$ for a BMO bound $M$.
- `TauCeti.wirtingerDeriv` and `TauCeti.conjWirtingerDeriv` evaluated at
  the vector $1$ give the classical derivatives used in §3.2.

### From Mathlib

Use `AbsolutelyContinuousOnInterval` and its `integral_deriv_eq_sub`,
`QuasiMeasurePreserving.ae` for almost everywhere substitution, interval
averages, Lebesgue differentiation, product integration and the topology
of order isomorphisms and plane homeomorphisms.

### From PlanarQuasiconformalMaps

- Section 7.2 gives the interval criterion, closure under composition and
  inverse, and the explicit extension as a quasiconformal diffeomorphism
  with boundary limits. We use its exact formula.
- Sections 2.1–2.3 give regularity, the coefficient calculus and conformality
  of the transition map of two quasiconformal solutions with the same coefficient.
- Sections 3.2 and 6.1 give uniqueness for the sphere normalization and
  removal of a closed set of sigma-finite length for a continuous injection,
  including reflection across the real line.

### From TeichmullerGeometry

Section 7.4 gives `measurable_riemann_mapping` for an a.e. strongly measurable
coefficient of essential supremum strictly below one, with a plane
homeomorphism fixing zero and one. Its support can be unbounded.
To pass from the supplied local $L^2$ bounds on $U(z)v$ to the operator
norm condition of PlanarQuasiconformalMaps, use
$\|U(z)\|\le |U(z)1|+|U(z)i|$ in the real basis $1,i$.
Conversely $\lvert U(z)v\rvert\le\|U(z)\|\lvert v\rvert$.
Use these bounds on compact sets and local square integrability on the
plane in both directions.

## References

- VW. Fredrik Viklund and Yilin Wang, [Interplay between Loewner and Dirichlet
  energies via conformal welding and flow-lines](https://arxiv.org/pdf/1903.08525v2#page=8),
  arXiv v2, 30 January 2020, §2, Lemmas 2.3–2.4, equations (2.4) and (2.6),
  Proposition 2.5. We give routes using dyadic averages and truncation for
  the real-line estimates.
- STW. Yuliang Shen, Shuan Tang and Li Wu, [Weil–Petersson and little
  Teichmüller spaces on the real line](https://www.acadsci.fi/mathematica/Vol43/ShenTangWu.html),
  Annales Academiæ Scientiarum Fennicæ Mathematica 43 (2018), pp. 935–943,
  [p. 936](https://www.acadsci.fi/mathematica/Vol43/vol43pp0935-0943.pdf#page=2).
  Theorem 1.2 gives sufficiency and Theorem 1.3 gives the converse.
  Their squared seminorm in (1.1) is $E(u)/(4\pi^2)$. On the upper
  half-plane, (2.1) gives metric density $1/(2y)$, so their hyperbolic
  area is one quarter of ours. Both conventions give the same finiteness
  conditions.
