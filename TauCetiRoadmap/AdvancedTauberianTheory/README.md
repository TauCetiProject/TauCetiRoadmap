# Roadmap: Mercerian and exponential Tauberian theorems

**Summary.** When does the ratio of a transform to its input determine a power
law? For the Mellin convolution of a nonnegative kernel $k$ with a nonnegative
function $f$, prove the Drasin–Shea theorem. Suppose $f$ is locally bounded,
zero near zero, eventually positive and has finite upper order $p$ in the
interior of the kernel's moment strip. Assume bounded decrease of $f$, or
a uniform lower bound under small dilations of the kernel. If
$(k\star f)(x)/f(x)\to c>0$, then both functions in the ratio vary regularly
with index $p$, and $c=\int_0^\infty k(u)u^{-p}\,du/u$.

Also prove three exponential Tauberian equivalences for a nonzero positive
measure $\mu$ on the half-line. Fix $B>0$ and a regularly varying scale
$\phi(t)$ of index $a$. Write $U(x)$ for the mass up to $x$ and take
$\kappa=-1$, except when $0<a<1$, when $U(x)$ is the mass above $x$
and $\kappa=1$. Assume $M(s)=\int e^{\kappa s y}\,\mu(dy)$ is finite
for $s>0$. Put $\eta=1$ for $a>1$ and $\eta=-1$ for $a<1$, excluding
$a=0,1$. Then $\log U(\phi(t))\sim\eta Bt$ with eventual positive mass
if and only if for every $z>0$,
$$
  \frac{\log M(zt/\phi(t))}{t}\ \longrightarrow\
  \max_{v>0}(\eta B v+\kappa z v^a).
$$
It suffices to know this limit at $z=1$. These are the theorems of
Kohlbecker ($a>1$), Kasahara ($0<a<1$) and de Bruijn ($a<0$).

The Mellin convolution and logarithmic substitutions are in Tau Ceti.
InfinitelyDivisibleLawsAndTriangularArrays supplies the first-order
vocabulary and the cumulative mass. StableLocalLimitTheorems supplies
the power bounds needed for integrable majorants. The exponential theorems
use Tau Ceti's Laplace transform and complement LargeDeviations by
recovering a moving tail from one transform of a possibly infinite measure.

Layer 1 sets up the direct estimate. Layers 2 and 3 recover growth bounds
and identify all possible normalized limits in the converse. Layer 4
uses the same first-order scale calculus in a separate argument by tilting.

## Conventions

Scalar functions are real on $\mathbb R$. Measurability means Borel
measurability. Assume it for the inputs to transforms and for scales.
Multiplicative arguments are positive. Limits are at positive infinity.
Write $RV_p$ for `IsRegularlyVarying p`, which requires eventual
positivity and pointwise ratio limits. Measurability is separate.
Real powers use real exponents. The integrals are Lebesgue integrals.
Prototypes use short names in a local namespace. Use descriptive names
under `TauCeti` in the library.

## Layer 1: Mellin convolution on a strip

### 1.1 Sign and convergence

For real $k$ write
$$
 m(r)=\int_0^\infty u^{-r}k(u)\,\frac{du}{u},
 \qquad (k\star f)(x)=\int_0^\infty k(u) f(x/u)\,\frac{du}{u}.
$$
Use the real parts of Mathlib's `mellin` at **$-r$** and Tau Ceti's
`mellinConv`, after embedding the inputs in $\mathbb C$. Prove the
displayed real integral identities under absolute convergence, using
the real-power formula for complex powers on the positive axis.
The prototype proves `measurable_conv`. For measurable $k,f$ the function `conv k f`
is measurable on the whole line by parameter integration of the
jointly measurable complex integrand, including the default value
at any point of divergence.

Define `Strip k p` by measurability and absolute convergence at $p-h,p+h$
for some $h>0$ in this sign convention. Prove `signed_strip`, including
for signed $k$. With $K(s)=e^{-ps}k(e^s)$ there is an $h>0$ with
$\int e^{h|s|}|K(s)|\,ds<\infty$ and
$m(p+r)=\int e^{-rs}K(s)\,ds$ for $|r|\le h$, with absolute convergence
and continuity in $r$ on the closed interval. Split at zero and use
the two endpoint integrals as majorants.
For $k\ge0$ on the positive axis and $m(p)>0$, prove `moment_strip`:
$m$ is strictly convex on an open interval about $p$ and differentiable
at $p$. Integrate strict convexity at every $s\ne0$, and differentiate
under the integral with a smaller strip. The exponential substitution also
gives
$$
 e^{-ps}(k\star f)(e^s)=(K*Q)(s),\qquad Q(s)=e^{-ps}f(e^s),
$$
where $*$ denotes additive convolution.

*Needs:* Tau Ceti Mellin convolution and logarithmic substitution; Mathlib Mellin convergence, parametric integrals and convexity.

**Check.** For $k=1_{[1,\infty)}$, $m(p)=1/p$ for $p>0$. Using the
opposite sign would give a divergent integral.

### 1.2 The Abelian implication

Define `LeftPower f p` by measurability and $|f(x)|\le C_b x^p$
on every $(0,b]$ for some $C_b>0$. This includes exact powers
and functions with `Cut f`, meaning measurable, eventually positive,
bounded on each $(0,b]$ and zero on some $(0,a)$. Define `Ratio k f c` by
absolute convergence of the convolution at every positive $x$ and
$(k\star f)(x)/f(x)\to c$.

Prove `abelian`. Under `Strip k p`, `LeftPower f p` and $f\in RV_p$,
one has `Ratio k f (moment k p)` and `LeftPower (conv k f) p`,
including for signed kernels and zero moment. Compare [BGT, Theorem 4.1.6].
Indeed Potter bounds give, for every $\varepsilon>0$, a $C>0$ with
$$
 |f(xu)|\le C f(x) u^p\max(u^\varepsilon,u^{-\varepsilon})
       \quad(x\text{ sufficiently large},\ u>0). \tag{1}
$$
For $xu$ bounded above by a fixed $b$, use the left-end bound and
$f(x)x^{-p+\varepsilon}\to\infty$, by reverse Potter with half the slack.
Indeed $u^{-\varepsilon}\ge(x/b)^\varepsilon$. Now dominate the integrand
at $u^{-1}$ by the strip moments with $\varepsilon<h$.

For absolute convergence at every positive $x$ and preservation of the
left-end bound, combine polynomial growth at infinity with the assumption
near zero to get $|f(y)|\le C y^p(1+y^{h/2})$ for all $y>0$.
Thus for $0<x\le b$, the integrand divided by $x^p$ is bounded absolutely
by $C |k(u)|u^{-p}(1+(b/u)^{h/2})$ against $du/u$. Apply §1.1.
When $m(p)>0$, regular variation of the output now permits iteration.

*Needs:* §1.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4; Mathlib dominated convergence.

**Check.** For $k(u)=u e^{-u}$ and $f(x)=x^{1/2}1_{[1,\infty)}(x)$
on the positive ray, the convolution equals
$x^{1/2}\int_0^x u^{-1/2}e^{-u}\,du$. It satisfies `LeftPower`
at index $1/2$ and is positive everywhere on that ray. In particular
the cutoff in `Cut` would fail for the output.

## Layer 2: Growth from a ratio limit

### 2.1 Two kinds of Pólya peaks

For an eventually positive function, without a measurability requirement,
write `Upper f r` when
$f(y)/f(x)\le C(y/x)^r$ for some $C>0$ and all $y\ge x\ge X>0$.
Define `Lower f r` by the reverse inequality with some positive constant.
Bounded decrease (`BD`) means $f(xu)\ge d f(x)$ for some $d>0$,
all large $x$ and $1\le u\le2$. Prove it equivalent to a lower bound
at some exponent by iterating on dyadic intervals.

Prove `peaks` [BGT, Theorem 2.5.2, existence]. Suppose at least one
upper or lower bound holds, but for every $\varepsilon>0$ both
`Upper f (r-ε)` and `Lower f (r+ε)` fail. For each $D>1$ and
$\eta>0$ there are arbitrarily large $x$ such that
$f(xu)\le(1+\eta)u^r f(x)$ throughout $[1/D,D]$. There are also
arbitrarily large, possibly different, $x$ with the reverse inequality
and factor $1-\eta$.

Here is a direct proof. Work on the log axis with $v(s)=e^{-rs}f(e^s)$
and $L=\log D$. A one-sided bound makes $v$ locally bounded above and
away from zero on a sufficiently late ray, by comparison with the
endpoints of each compact interval. It bounds either forward or backward
ratios above on distances at most $L$.

* If the upper peaks fail, from every sufficiently late point one can
  step a distance at most $L$ and gain a factor $1+\eta$ in $v$.
  Iterate until leaving the ray on the left. An infinite path tends to
  $+\infty$ by local boundedness.
* On an infinite path, compare crossings of levels $s<t$ far to the right
  of the start, $t-s>2L$. At the first crossing of $s$ choose the endpoint
  of the crossing step on the side where its value is bounded **below**
  by a constant times $v(s)$. At the first crossing of $t$ choose the
  endpoint bounded **above** by a constant times $v(t)$. At least
  $(t-s)/L-2$ gains separate them. For shorter distances, if forward
  ratios are bounded above, extend $t$ to $s+3L$ and use this bound
  three times from $t$ to $s+3L$. If backward ratios are bounded
  above, apply that bound directly in at most two steps. This proves
  a forbidden lower improvement.
* If every path exits, start at $t$ and follow it down to $s$, choosing
  the endpoint of the crossing bounded above by a constant times $v(s)$.
  This works also for short distances and gives a forbidden upper improvement.
  Apply the argument to $1/v$ for the other kind of peaks, using
  $1/(1+\eta')\ge1-\eta$ with sufficiently small $\eta'>0$.

*Needs:* Mathlib exponential and logarithm, real inequalities and recursion on natural numbers.

### 2.2 Determination of the moment

Define `OrderAtTop f p` by $f(x)\le x^{p+\varepsilon}$ eventually
and $f(x)\ge x^{p-\varepsilon}$ arbitrarily far out for each $\varepsilon>0$.
This says $\limsup \log f(x)/\log x=p$ when $f$ is eventually positive.

Use `Data k f p c` for the following hypotheses throughout §§2.2–3.3:

* `Strip k p` and `Cut f`, both inputs nonnegative on the positive axis,
  `OrderAtTop f p` and $(k\star f)(x)/f(x)\to c>0$.
* Either `BD f` or `LowerDilation k`, meaning $k(xu)\ge d k(x)$ for
  some $d>0$ and **every** $x>0$, $1\le u\le2$.

Prove `integrable_conv`. Under `Strip k p`, `Cut f` and `OrderAtTop f p`
alone, absolute convergence holds at every $x>0$. The last paragraph of
§1.2 applies because eventual positivity and the order bound give the
required polynomial estimate. Thus `Data k f p c` implies `Ratio k f c`.
Prove `identify`, namely $c=m(p)$. In the kernel alternative use
commutativity to get the same lower dilation for the convolution.
The swapped integral converges for large $x$ since its value then
equals the strictly positive convolution, ruling out the default zero.
Comparison with $cf$ on a ray implies bounded decrease of $f$.
Order excludes an improved upper or lower exponent at $p$. Use the
lower peaks of §2.1 on $[1/n,n]$ with errors tending to zero. Integration
there and monotone exhaustion give $c\ge m(p)$.

For the other direction use continuity from `signed_strip` of §1.1,
which needs no positivity of $m(p)$. $Q$ is zero sufficiently far left,
locally bounded, and $\limsup_{s\to\infty}s^{-1}\log Q(s)=0$.
If $c>c'>m(p)$ take $r>0$ small enough that both $m(p\pm r)<c'$.
For $s$ large, $K*Q\ge c'Q$. Choose $C$ so that
$V(s)=Ce^{-rs}+\varepsilon e^{rs}$ dominates $Q$ on the entire
remaining left ray, independently of $\varepsilon>0$.
The supremum $M$ of $Q/V$ is finite. On the right,
$Q/V\le M\max(m(p-r),m(p+r))/c'$, so $M\le1$.
Letting $\varepsilon\downarrow0$ contradicts the upper order.

*Needs:* §§1.1–1.2, §2.1; Tau Ceti commutativity of Mellin convolution; Mathlib monotone convergence.

### 2.3 The power envelope

Prove `bounds`, inequality (1) (`Envelope f p`), from `Data k f p c`.
The route below spells out the control required before dominated
convergence in §3.2. It adapts the smoothing in [BGT, pp. 269–271].

Work in logarithmic coordinates with $M(r)=m(p+r)$.
An upper bound at slope $r$ means $Q(s+t)\le C e^{rt}Q(s)$
for all $t\ge0$, $s$ large. Lower bounds have the analogous meaning.
For every sufficiently small $r>0$ with $M(r)>c$, an upper bound at
$r$ must hold. Otherwise §2.1 gives lower peaks there (a lower bound
at any positive slope contradicts upper order zero), yielding $M(r)\le c$.
Likewise $r<0$ and $M(r)>c$ force a lower bound at $r$.
If $M'(0)=0$ strict convexity gives both sides.

Otherwise let $\sigma$ be the sign of $M'(0)$, choose $0<\lambda<h/2$
within the strip, and form
$$
 G(s)=\int_0^\infty e^{-\lambda v}Q(s-\sigma v)\,dv .
$$
Prove the following intermediate conclusions as part of this target.

1. $G$ is finite, locally bounded, eventually positive, of upper order
   zero on the log axis and $Q(s)\le C G(s)$ eventually. For the upper
   order bound use $Q(s)\le C_\delta e^{\delta s}$ on the whole line
   for $0<\delta<\lambda$. For comparison integrate on $[0,1]$ using the
   upper bound for $Q$ when $\sigma=1$ and the lower when $\sigma=-1$.
   This also gives the lower witnesses for the order.
2. $(K*G)/G\to c$. Commute smoothing with convolution by Tonelli.
   Future smoothing uses only large arguments. For past smoothing the
   fixed initial part contributes $O(e^{-\lambda s})$ to either integral:
   $K*Q$ is bounded on left rays by the exponential estimate in step 1
   and the moment strip. Also $e^{\lambda s}G(s)\to\infty$ by integrating
   $e^{\lambda u}Q(u)$ on unit intervals to the right of large order
   witnesses and using bounded decrease.
3. For $s$ large and all $t\ge0$,
   $G(s+\sigma t)\ge e^{-\lambda t}G(s)$, and
   $G(s+\sigma t)\le C_\delta e^{\delta t}G(s)$ for any small $\delta>0$.
   Split at $t$ and bound the added piece by the known directional
   bound for $Q$ and step 1 while the segment stays above a threshold
   $X$. For future smoothing with $s-t<X$, use boundedness on the left
   ray and $G(X)>0$ to get $G(s-t)\le C G(X)\le C'_\delta e^{\delta t}G(s)$.
   For past smoothing the first inequality applies to $G(s-t)$ and
   $G(s)$ even when $s-t<X$. Thus for all $v\in\mathbb R$,
   $G(s-v)/G(s)\le C e^{\lambda |v|}$.
4. For small $r$ of sign $-\sigma$, $M(r)<c$. If $\sigma=1$ and a
   lower bound at $r$ fails, the upper peaks of §2.1 applied to
   $x\mapsto G(\log x)$ at $r$ force $c\le M(r)$, using step 3
   to discard both tails of the integral. The upper bound at smaller
   slopes is impossible by order. When $\sigma=-1$ the same argument
   rules out failure of an upper bound at $r$. Thus $G$ has both bounds
   with arbitrarily small slack.
5. Now $G(s)\le C Q(s)$ on a ray. In past smoothing truncate at a large
   fixed $D$. The remainder $e^{-\lambda D}G(s-D)$ is at most $G(s)/2$
   by step 4, and bounded decrease controls $Q(s-v)$ by $C_D Q(s)$
   on $[0,D]$. In future smoothing do this at $s-D$, with remainder
   $e^{-\lambda D}G(s)$, then compare $G(s)$ with $G(s-D)$.
   Transfer the two bounds back to $Q$ and use the cutoff to cover
   early arguments as in §1.2.

*Needs:* §§1.1–1.2, §§2.1–2.2; Mathlib Tonelli and dominated convergence.

## Layer 3: Rigidity and the Mercerian theorem

### 3.1 Rigidity on the line

Prove `rigid`. For a probability density $K$ on the real line with
$\int e^{h|y|}K(y)\,dy<\infty$ for some $h>0$, every continuous
nonnegative $H=K*H$ satisfying $H(s)\le C_\varepsilon e^{\varepsilon |s|}$
for every $\varepsilon>0$ is constant.

Use independent $Y_i$ with density $K$ and $S_n=\sum_{i=1}^nY_i$.
For fixed $s$ the weight $W_n=H(s-S_n)$ has expectation $H(s)$
by iteration. By symmetry and the same identity, for each Borel set $E$,
the expectation of $W_n$ times the empirical frequency of $E$ equals
$\mathbb E[H(s-Y_1)1_E(Y_1)]$. The frequency deviates from its mean by
more than $\delta>0$ with probability at most $2e^{-c_\delta n}$
by Hoeffding. The second moment of $W_n$ is bounded by
$C_\varepsilon^2 e^{2\varepsilon |s|}(\mathbb E e^{2\varepsilon|Y_1|})^n$.
Choose $\varepsilon$ so the last base is less than $e^{c_\delta}$.
Cauchy–Schwarz and then $\delta\downarrow0$ give the same expectation
as $H(s)\mathbb P(Y_1\in E)$. Thus $H(s-y)=H(s)$ almost surely in $y$
under $K(y)\,dy$. Intersect over rational $s$, then use continuity.
The resulting measurable set of periods has full probability under this
density, hence positive Lebesgue measure. Its difference set contains
a neighborhood of zero by Steinhaus. Every real number is a finite sum
of these small periods.

*Needs:* Mathlib finite products, independence, Hoeffding's inequality for bounded variables, dominated convergence and Steinhaus's theorem.

### 3.2 Compactness of profiles

Prove `profile` under `Data k f p c`. For each sequence $x_n\to\infty$
extract a subsequence along which
$$
 H_n(s)=e^{-ps} f(x_n e^s)/f(x_n)
$$
converges uniformly on compact intervals to a continuous nonnegative $H$
with $H(0)=1$, every exponential bound of §3.1 and $H=(K/c)*H$ with
$K$ from §1.1.

Use §2.3 to bound $H_n$ by $C_\varepsilon e^{\varepsilon |s|}$,
eventually in $n$ for each $\varepsilon$. On each compact interval the
difference between $K*H_n$ and $cH_n$ tends uniformly to zero by the
ratio hypothesis. The convolutions are equicontinuous there. For $|s|\le R$
truncate the integral $\int K(s-y)H_n(y)\,dy$ to $|y|\le M$ with $M>R$.
The omitted part has $|s-y|\ge M-R$ and tends uniformly to zero as
$M\to\infty$ by a strip moment. On the remaining interval bound $H_n$
uniformly and use $\int |K(y-h)-K(y)|\,dy\to0$ as $h\to0$.
This follows by continuity of composition in $L^1$ with measure-preserving
translations, writing the distance as the integral of the pointwise distance.
Arzelà–Ascoli on increasing compact intervals and diagonal selection
give the claim after dividing by $c$ and passing the convolution to the
limit by dominated convergence. This procedure allows discontinuous $f$.

*Needs:* §1.1, §§2.2–2.3; Mathlib Arzelà–Ascoli, continuity of translation and dominated convergence.

### 3.3 Drasin–Shea

Prove `drasin_shea` [BGT, Theorem 5.2.1]. Under `Data k f p c`,
$c=m(p)$ and both $f,k\star f$ belong to $RV_p$.
The normalized kernel in §3.2 is a probability density by §2.2.
Apply §3.1 to identify every extracted profile as 1. The subsequence
criterion yields the ratio limits of $f$, and multiplication by the
convergent positive transform ratio yields those of $k\star f$.

Prove `power_pair` as a model for every real $p$ and $c>0$.
Set $f(x)=x^p1_{[1,\infty)}(x)$ (`cutPow p`) and
$k(u)=c u^{p-1}1_{[1,\infty)}(u)$. Then `Data k f p c` holds with
moment strip radius $1/2$. For $x\ge1$ the convolution ratio is
$c(1-1/x)$ by integrating $cu^{-2}$ from 1 to $x$.

*Needs:* §1.1, §2.2, §§3.1–3.2; InfinitelyDivisibleLawsAndTriangularArrays §6.1; Mathlib real power integrals.

**Check.** For $f(x)=x^p1_{[1,\infty)}(x)$ with $p>0$ and §1.1's
kernel, the convolution for $x\ge1$ is $(x^p-1)/p$. The cutoff changes
the finite answer but preserves the limit $1/p$.

## Layer 4: Exponential Tauberian equivalences

### 4.1 The three scales

Use a nonzero measure $\mu$ on $\mathbb R_{\ge0}$ and measurable
$\phi\in RV_a$. Let $B>0$. Define `Regime` and `ScaleData` by the table
and finiteness of $M(s)=\int e^{\kappa s y}\,\mu(dy)$ for every $s>0$,
expressed by integrability. This is `TauCeti.laplaceTransform μ (-κ*s)`.
Its defining identity holds at every real argument, including the negative
parameters in Kasahara's case. The prototype proves the sign check
`tilted_eq_integral`. For $s>0$ this integral is strictly positive by the
nonzero measure assumption. It is nondecreasing for $\kappa=1$ and
nonincreasing for $\kappa=-1$ by comparison of integrable kernels.

| Regime | $a$ | $U(x)$ | $\eta$ | $\kappa$ |
|---|---|---|---|---|
| Kohlbecker | $a>1$ | $\mu[0,x]$ | $+1$ | $-1$ |
| Kasahara | $0<a<1$ | $\mu(x,\infty)$ | $-1$ | $+1$ |
| de Bruijn | $a<0$ | $\mu[0,x]$ | $-1$ | $-1$ |

The assumption ensures finite mass on compact sets and total finite
mass in Kasahara's case. Define `saddle` and `price` by
$$
 q(z)=(|a|z/B)^{1/(1-a)},\qquad H(z)=\eta B q(z)(1-1/a).
$$
Prove `optimum`. On $z>0$, $H(z)$ is the maximum over $v>0$ of
$\eta Bv+\kappa z v^a$, attained uniquely at $q(z)>0$, and
$H'(z)=\kappa q(z)^a$. Differentiate the strictly concave objective.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4; Tau Ceti Laplace transform; Mathlib real calculus.

### 4.2 Concentration under the tilt

Put $r(t)=t/\phi(t)$ and define `tilted` as $M(zr(t))$. Under
`ScaleData` prove `tilted_tendsto_iff_one`. The limit
$\log M(r(t))/t\to H(1)$ is equivalent to
$\log M(zr(t))/t\to H(z)$ for every $z>0$.
Assuming the limit at 1, prove `concentrate`:
for every $z,\varepsilon>0$, under the probability with density
$e^{\kappa z r(t)y}/M(zr(t))$ relative to $\mu$ at large $t$, the mass
of $|y/\phi(t)-q(z)^a|\ge\varepsilon$ tends to zero.

First $r(vt)/r(t)\to v^{1-a}$. Squeeze $zr(t)$ between $r(vt)$ at
two fixed $v$ straddling $z^{1/(1-a)}$, then use monotonicity of $M$
and let the bracket shrink. This yields $\log M(zr(t))/t\to H(z)$.
Apply exponential Markov bounds to $\kappa y/\phi(t)$ under the tilt
with parameters $\pm ht$ for small $0<h<z$. The limiting logarithmic
bounds divided by $t$ are $H(z\pm h)-H(z)\mp hH'(z)-h\varepsilon$,
both strictly negative for sufficiently small $h$.

*Needs:* §4.1; Mathlib integration and derivatives.

### 4.3 The three equivalences

Prove `exponential_iff`. Under `ScaleData`,
$$
 U(\phi(t))>0\ \text{eventually},\quad
 \frac{\log U(\phi(t))}{t}\to\eta B
 \quad\Longleftrightarrow\quad
 \forall z>0,\quad\frac{\log M(zr(t))}{t}\to H(z).
$$
These are [BGT, Theorems 4.12.1, 4.12.7 and 4.12.9] in scale
coordinates. For de Bruijn put $t$ equal to the reciprocal of the
source's vanishing speed parameter. No inverse scale or continuity of
$\phi$ is required.

**From masses.** The log mass at $x\phi(t)$ divided by $t$ tends to
$\eta B x^{1/a}$ for fixed $x>0$, by bracketing with $\phi(vt)$.
Restriction to the defining event of that mass gives the lower bound
$\eta B x^{1/a}+\kappa zx$. Maximize with $x=v^a$. For the upper bound
partition a compact range of $y/\phi(t)$ inside $(0,\infty)$ into finitely
many short bands $(l,u]$. Use the mass at $u$ for a cumulative and at $l$
for a tail, and the maximum of the exponential on the band. Finite sums
cost just the logarithm of their count. Let the mesh vanish.

* Near zero use the cumulative at the upper endpoint for negative tilt.
  Its limiting rate tends to zero in Kohlbecker's case, below $H(z)$,
  and to $-\infty$ in de Bruijn's. For positive tilt use the total mass.
* For de Bruijn the contribution beyond $R$ is at most
  $e^{-zRt/2}M(zr(t)/2)$, where the second factor is bounded.
  For Kohlbecker choose $1/a<p<1$. Potter's lower bound gives
  $\phi(tx^p)\ge x\phi(t)$ uniformly at large $t,x$.
  Thus $\log U(x\phi(t))\le 2Btx^p$. For Kasahara choose $1<p<1/a$.
  The upper bound gives $\phi(tx^p)\le x\phi(t)$ and
  $U(x\phi(t))\le e^{-Btx^p/2}$. In each use slack with
  $p(a-\delta)>1$ or $p(a+\delta)<1$ respectively.
  On dyadic bands $(x,2x]$ these estimates give upper bounds
  $e^{-ztx/2}$ or $e^{-Btx^p/4}$ for large $x$, summable with
  logarithmic rate tending to $-\infty$ as the first endpoint increases.

**From transforms.** Taking $z=B/|a|$ puts the saddle at 1.
The transform bounds the mass by $M(zr(t))e^{-\kappa zt}$, giving
the upper rate. Move $z$ so that $q(z)^a$ is just inside the desired
event, below 1 for the cumulative and above 1 for the upper tail.
By §4.2 an interval of radius $\varepsilon$ there, contained in the
event, has tilted probability tending to 1. Removing the tilt gives
eventual positivity and lower rate at least
$H(z)-\kappa z q(z)^a-z\varepsilon$. Send $\varepsilon$ to zero and
then the saddle to 1.

**Models.** Prove `mass_model` for every regime, admissible $a$ and $B>0$.
With $\phi(t)=t^a$ there exists a measure satisfying `ScaleData` and
$U(x)=\exp(\eta B x^{1/a})$ for all $x>0$. Use density
$(B/|a|)x^{1/a-1}\exp(\eta B x^{1/a})$ on the positive ray and
add a unit atom at zero in Kohlbecker's case only. Integrate the
derivative on compact intervals and pass to the endpoint to get the
mass formula, including finite mass near zero. In the transform the
exponent $\kappa s x+\eta B x^{1/a}$ is bounded above by a negative
multiple of $x$ for sufficiently large $x$, so all required integrals converge.

*Needs:* §§4.1–4.2; StableLocalLimitTheorems §1.4; Mathlib fundamental theorem of calculus, densities, exponential integrability, geometric series and logarithms.

**Checks.** With $B=1,\phi(t)=t^a$ the choices $a=2,1/2,-1$ give
$H(1)=1/4,1/4,-2$ respectively. A unit atom at zero in the de Bruijn
case gives normalized log transform zero and violates the mass condition.

## Scope and ownership

The targets concern powers recovered from a convolution ratio and
logarithmic equivalents for half-line measures. Mellin transforms,
weighted spaces and inversion belong to AnalyticNumberTheoryPartIII
and MellinTransformOnWeightedSpaces. The first-order Laplace mass theorem
belongs to InfinitelyDivisibleLawsAndTriangularArrays. This roadmap does
not assert a large deviation principle for a family of measures, nor
a converse for signed Mellin kernels. Its two arguments use direct
estimates in place of a general Wiener division theory.

## Exact supplier contracts

### From InfinitelyDivisibleLawsAndTriangularArrays

§6.1 supplies the first-order predicate and §6.4 the real cumulative mass
of a measure on the nonnegative half-line, both copied in the prototype.

### From StableLocalLimitTheorems

§1.4 provides Potter's two-power bound on every pair of sufficiently
large arguments for measurable regularly varying functions. Interchange
the arguments for the lower bound.

### From Tau Ceti and Mathlib

Use `TauCeti.mellinConv`, `TauCeti.mellinConv_comm_of_pos` and
`TauCeti.mellinConv_exp_neg_eq_convolution` from
`TauCeti.Analysis.MellinTransform.Convolution`, `TauCeti.laplaceTransform`
and its equality for every real argument `TauCeti.laplaceTransform_apply`
from `TauCeti.Analysis.CompletelyMonotone.Laplace.Representation`,
and Mathlib's `mellin`, `MellinConvergent`, exponential substitution,
finite product measures, Hoeffding bound for independent bounded sums,
compactness for equicontinuous families and translation in $L^1$.
For §3.1 use `ProbabilityTheory.iIndepFun_pi` on a finite product.
Apply `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` to
indicators and `ProbabilityTheory.HasSubgaussianMGF.measure_sum_ge_le_of_iIndepFun`
to the centered variables and their negatives. Finish with
`MeasureTheory.Measure.sub_mem_nhds_zero_of_addHaar_pos`. For §3.2 use
`BoundedContinuousFunction.arzela_ascoli`, `Continuous.compMeasurePreservingLp`
and `MeasureTheory.L1.dist_eq_integral_dist`.

## References

* BGT. N. H. Bingham, C. M. Goldie and J. L. Teugels,
  [Regular Variation](https://doi.org/10.1017/CBO9780511721434), Cambridge
  University Press, 1987, Theorems 2.5.2, 4.1.6, 4.12.1, 4.12.7,
  4.12.9 and 5.2.1. Sections 2.2 and 3 give alternative proofs of the
  moment identification and rigidity steps.
