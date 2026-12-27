# Roadmap: Exponential functionals of Lévy processes

**Summary.** How large can the lifetime in Lamperti's representation be?
Let $X$ be a real càdlàg Lévy process starting at zero. Kill it independently
at rate $k\ge0$, with lifetime $T$ infinite at rate zero. Assume $k>0$ or
$X_t\to-\infty$ almost surely. For
$I=\int_0^T e^{X_t}\,dt$ prove that $E I^p<\infty$ for $p>0$ exactly when
$E e^{pX_1}<e^k$. At such orders and for complex $z$ with $\Re z=p$,
prove $E I^z=z E I^{z-1}\int_0^\infty e^{-kt}E e^{zX_t}\,dt$.
When $-X$ is a subordinator construct a positive factor independent
of $I$ whose product with $I$ is standard exponential. For standard
Brownian motion $B$, $X_t=2(B_t-at)$, $a>0$, and $k=0$, prove that
$(2I)^{-1}$ has gamma law of shape $a$ and rate one.

Suppose $b>0$ is a Cramér root, meaning $E e^{bX_1}=e^k$, and the
driver has a finite exponential moment of some higher order. Assume
that for each real $u\ne0$ there is some $t>0$ with
$E e^{(b+iu)X_t}\ne e^{kt}$. This time may depend on $u$.
Finiteness of $I$ follows automatically under these assumptions. Prove

$$
\lim_{x\to\infty} x^b P(I>x)=
\frac{E I^{b-1}}{E[X_1 e^{bX_1-k}]} \in (0,\infty).
$$

PositiveSelfSimilarMarkovProcesses supplies the integral and its lifetime
interpretation. LevyProcesses supplies small-time estimates. Layer 1
controls small values, Layer 2 computes the transform, Layer 3 identifies
distributions by moments, and Layer 4 extracts the tail using the
Wiener–Ikehara theorem in Tau Ceti.

## Conventions

Let $Q$ be the law of $X$ on the space $D$ of real càdlàg paths on the
nonnegative half-line, with its coordinate σ-algebra. Work under the
product of $Q$ and `killLaw k`. Write $\mu$ for the law of $I$, and
$\psi(r)=\log E e^{rX_1}-k$ only when $E e^{rX_1}<\infty$ (`HasExp`).
Assert `HasMoment` before using real moments, or use extended nonnegative
integrals. Take $x^z=\exp(z\log x)$ for $x>0$. The Mellin transform
$M(s)=E I^{s-1}$ has $M(1)=1$. Bertoin and Yor use $-X$ as their driver.

## Layer 1: Splitting at a deterministic time

### 1.1 The perpetuity equation

Under the standing assumption (`FiniteRegime`) prove joint measurability
by integrating the measurable path evaluation against time, and prove
$0<I<\infty$ almost surely (`finite_positive`) before using `toReal`
in `law`. For $k>0$
use boundedness on compact intervals and $0<T<\infty$ almost surely.
Otherwise use the perpetual integral criterion. For any deterministic
$t\ge0$ put

$$
B_t=\int_0^{T\wedge t} e^{X_s}\,ds,\qquad
A_t=\mathbf1_{T>t} e^{X_t},\qquad R_t=I-B_t.
$$

Prove `split_law`. The triple $(B_t,A_t,R_t)$ has the same law as
$(B_t,A_t,A_t I')$ for an independent copy $I'$ on a product space.
Show that $(X_{s\wedge t})_{s\ge0}$ and $(X_{t+s}-X_t)_{s\ge0}$ are
independent. Check finite cylinders using independent increments and
$X_0=0$ almost surely, then extend by a π–λ argument on the coordinate
σ-algebra. On survival, shift the increments and subtract $t$ from
$T$, preserving infinity. The restriction of the killing law to
$(t,\infty]$ is $e^{-kt}$ times its translate by $t$, also for $k=0$.
On death both residuals vanish. At $t=1$ deduce the perpetuity equation
$I\stackrel{d}=B_1+A_1 I'$.

For $a>0$ show that multiplication of path values by $a$ preserves
the Lévy property and `FiniteRegime` in both directions. Check
`exponential a w e = exponential 1 (multiplyPath a w) e` by evaluation
after proving the scaled path càdlàg (`scaled_driver`). From the
supplier's pathwise identity deduce `lifetime_law`. For start $x>0$
the Lamperti lifetime is positive and finite almost surely, with
law $x^a I(aX)$, where the killing rate is unchanged. For power one
this gives $xI$.

*Needs:* PositiveSelfSimilarMarkovProcesses §§4.1–4.3, SkorokhodSpace §§1.4–1.5, LevyProcesses §1.1, Mathlib product measures.

**Check.** For $X=0$, $k>0$, the law is exponential of rate $k$.
On $T\le1$ the multiplier vanishes even though $e^{X_1}=1$.

### 1.2 Small values without a moment assumption on the driver

Prove `small_ball`, $P(I\le x)\le Cx$ for every $x>0$ and some finite
$C>0$. Put $h=2ex$. If $T>h$ and $X$ stays above $-1$ up to $h$, then
$I\ge2x$. Killing by $h$ has probability at most $kh$. For small $h$
prove

$$
P\left(\inf_{0\le t\le h} X_t<-1\right)
\le 2P(X_h<-1/2)=O(h).
$$

On a dyadic subdivision, condition on the first grid point strictly
below $-1$. The remaining independent increment is at most $1/2$
with probability at least $1/2$, uniformly in the remaining time by
stochastic continuity at zero. Take increasing unions using right
continuity and include the endpoint. Majorize the terminal indicator
by a bounded continuous cutoff equal to one below $-1/2$ and zero
above $-1/4$. Apply the Lévy small-time limit. Enlarge $C$ for the
remaining $x$. By layer cake deduce `negative_fractional`,
$E I^r<\infty$ for $-1<r\le0$.

*Needs:* §1.1, LevyProcesses §§1.1–1.2, 2.1, Mathlib layer cake.

**Check.** The rate-$k$ exponential example has infinite first inverse
moment, so the open endpoint matters.

## Layer 2: Mellin transforms

### 2.1 The exact positive moment range

First prove `finite_of_exp`. For $p>0$ the condition $E e^{pX_1}<e^k$
implies the standing finiteness assumption. Only $k=0$ needs proof.
Choose $c>0$ with $\psi(p)+pc<0$. On a dyadic mesh of $[n,n+1]$ use
the maximal inequality for the nonnegative supermartingale $e^{pX_t}$.
The probability of exceeding $e^{-pcn}$ is bounded by
$e^{n(\psi(p)+pc)}$, uniformly in the mesh. Use right continuity and
Borel–Cantelli to obtain $X_t\to-\infty$ almost surely.

Under the standing assumption prove `moment_iff` for $p>0$.
If $E I^p<\infty$, the split at one and
$B_1>0$ give $E I^p>E A_1^p E I^p$ by independence, so
$E e^{pX_1}<e^k$. Conversely, for $0\le t\le h<T$ the path $R_t$
is continuous, bounded below by $R_h>0$, and has right derivative
$-e^{X_t}$ for $t<h$ by right continuity. In real time apply
`intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le` to $R_t^p$.
Its right derivative is bounded and measurable there, since $X$ is
bounded on the compact interval. Then let $h$ tend to $T$ from below.
Since $R_t\downarrow0$, Tonelli and §1.1 on survival give

$$
E I^p=p\int_0^\infty e^{-kt} E[e^{pX_t}]\, E I^{p-1}\,dt.
$$

Take the integrand zero after death before taking expectations, even
for $p<1$. Under the strict condition the time factor integrates to
$1/(-\psi(p))$. For $0<p\le1$ use §1.2. For $p>1$ descend by one,
using Hölder to retain the strict condition at smaller positive orders.
This proves finiteness at orders $p$ and $p-1$ and the real recursion
`real_step`, $E I^p=p E I^{p-1}/(-\psi(p))$, including
an integrable endpoint of the driver transform if the inequality there
is strict.

*Needs:* §§1.1–1.2, PositiveSelfSimilarMarkovProcesses §6.2, Mathlib discrete supermartingales, Borel–Cantelli, the fundamental theorem of calculus for right derivatives and Tonelli.

### 2.2 Complex orders

For any $p>0$ satisfying §2.1 prove `mellin_analytic` on
$0<\Re s<1+p$ by applying complex moment generating function theory to
$\log I$. For $z$ with $\Re z=p$ put

$$
m_t(z)=e^{-kt}E e^{zX_t},\qquad m(z)=m_1(z),\qquad
V_t(z)=\int_0^t m_r(z)\,dr .
$$

Prove measurability in $t$, $m_{s+t}=m_s m_t$, and
$|m_t(z)|\le e^{t\psi(p)}$. Repeat the derivative argument of §2.1
for $R_t^z$ on survival. Absolute integrability follows from the real
calculation multiplied by $|z|/p$. At any fixed $t>0$, split the time
integral into intervals of length $t$ and sum the geometric series
with ratio $m_t(z)$ to obtain `mellin_step`

$$
M(z+1)=\frac{zV_t(z)M(z)}{1-m_t(z)}.
$$

Prove `transform_analytic`. Both $m_t$ and $V_t$ are holomorphic
wherever the real part lies in the interior of the exponential moment
domain. For $V_t$ apply the same
complex transform theorem to the finite measure obtained by integrating
the time-$r$ laws against $e^{-kr}\,dr$ on $[0,t)$. The bound
at each real order remains valid even when $\psi$ is nonnegative.

*Needs:* §2.1, Mathlib `complexMGF`, Fubini and geometric series.

**Check.** If $X_t=-dt$ for $d>0$, $k=0$, then
$V_t(z)=(1-e^{-dtz})/(dz)$ for $\Re z>0$. The recurrence gives
$M(z+1)=M(z)/d$ as required by $I=1/d$.

## Layer 3: Distributional identities

### 3.1 The independent factor for subordinators

If $S=-X$ is nondecreasing almost surely, write
$\phi(p)=-\psi(p)=k-\log E e^{-pS_1}$. On the positive ray prove
positivity, monotonicity and concavity. In the unkilled case $S_1$
cannot vanish almost surely by the standing assumption and stationary
increments. For $n\ge0$ put $d_n=\prod_{j=1}^n\phi(j)$.
Prove `subordinator_moments` and `bertoin_yor_factor` (BY, Theorem 2)

$$
E I^n=n!/d_n,\qquad E H^n=d_n,\qquad IH\ \sim\ \mathrm{Exp}(1)
$$

for a unique positive law of $H$ realized independently of $I$.
The first identity is immediate by recursion. For existence construct
independent $G_j$ for $1\le j\le N$ with laws given by pushing
$\phi(j)e^{-kt-jS_t}\,dt\,dQ$ forward by $e^{-S_t}$. Normalize by
integrating in time. Then $E G_j^n=\phi(j)/\phi(j+n)$, so

$$
E\left[\left(\phi(N)\prod_{j=1}^N G_j\right)^n\right]
=d_n\prod_{j=1}^n\frac{\phi(N)}{\phi(N+j)}\longrightarrow d_n.
$$

Use concavity to squeeze the ratios between $N/(N+j)$ and one.
The first moment gives tightness. Along a weakly convergent subsequence
use the uniform bound at order $n+1$ to pass order $n$ by truncation.
The limit is nonnegative. Prove `unique_of_factorial_bound`, which says that
two nonnegative probability laws with equal integer moments bounded by
$n!C^n$ for some $C>0$ are equal. Expand the exponential near zero,
justify convergence by the bound, then use analytic continuation of
the complex transform to the imaginary axis and characteristic function
uniqueness. Apply it to $I$, the
limit law and their independent product, using
$\phi(1)^n\le d_n\le n!\phi(1)^n$. Direct integration identifies the
product with the standard exponential, excluding mass at zero.

*Needs:* §2.1, LevyProcesses §§3.1–3.2, Mathlib Prokhorov compactness, complex transforms and exponential distribution.

**Check.** For $S_t=dt$ with $d>0$ and $k=0$, $H$ is $d$ times a
standard exponential. If $S=0$ and $k>0$, then $H=k$ almost surely.

### 3.2 The inverse moments

Let $k=0$, $E|X_1|<\infty$, $E X_1<0$ and $E e^{-rX_1}<\infty$
for all $r>0$. Prove $X_t\to-\infty$ almost surely. Apply the strong
law at integer times. For the fluctuations within a unit interval prove
$P(\sup_{t\le1}|X_t|>u)\le2P(|X_1|>u-C)$ for a fixed sufficiently
large $C$ by the grid argument in §1.2. Càdlàg paths are bounded on
the unit interval, so take $C$ with $P(\sup_{t\le1}|X_t|\le C)>1/2$.
The supremum is integrable. Apply Borel–Cantelli to the oscillations
from each integer start at levels $\epsilon n$.

Prove `inverse_moments`, the real-order form of the recursion leading
to BY, Theorem 3. For $r>0$ with $E I^{-r}<\infty$, integrate the
right derivative of $R_t^{-r}$ up to time one as in §2.1.
Using §1.1 at both sides gives

$$
(e^{\psi(-r)}-1)E I^{-r}
=r\left(\int_0^1 e^{t\psi(-r)}\,dt\right) E I^{-r-1}.
$$

Thus $E I^{-r-1}=\psi(-r) E I^{-r}/r$ is finite. Start with $0<r<1$.
As $r\downarrow0$, dominated convergence gives $E I^{-r}\to1$ and
$\psi(-r)/r\to-E X_1$, using a negative exponential moment to dominate
the left tail. On the other side the already finite moment of order
$-3/2$ dominates near zero, giving $E I^{-1}=-E X_1$. Iterate for all
negative real orders.

*Needs:* §§1.1–1.2, §2.1, PositiveSelfSimilarMarkovProcesses §6.2, Mathlib strong law, Borel–Cantelli and Tonelli.

### 3.3 Dufresne's identity

Suppose $X_1$ is normal with mean $-2a$ and variance $4$ for $a>0$,
and $k=0$. This includes $X_t=2(B_t-at)$ for standard Brownian motion.
Then $\psi(-r)=2r(a+r)$. Prove `dufresne`, namely that $(2I)^{-1}$
has gamma law of shape $a$ and rate one (BY, (16), p. 200). Its integer
moments are $\prod_{j=0}^{n-1}(a+j)$ by §3.2. Integrate the gamma
density to get the same moments, bounded by $n!\max(1,a)^n$.

*Needs:* §§3.1–3.2, Mathlib Gaussian transform, gamma density and gamma function recursion.

**Check.** For $a=1$, $(2I)^{-1}$ is standard exponential, and
$P(I>x)=1-e^{-1/(2x)}$ for $x>0$. In particular $E I$ diverges.

## Layer 4: The Cramér tail

### 4.1 From a Mellin boundary value to a strict tail

Prove `tail_of_boundary` for **any** probability law $\mu$ on the
positive ray with $M(s)=\int x^{s-1}\,\mu(dx)$. Assume $b,c>0$,
finite moments at every order $0<p<b$, and a continuous extension of

$$
M(z+1)-\frac{bc}{b-z}
$$

from $0<\Re z<b$ to $0<\Re z\le b$ (`Boundary`). Then
$x^b\mu((x,\infty))\to c$. Prove the following passage to the
Dirichlet series version of Wiener–Ikehara.

1. For $n\ge1$ put $a_n=\int_{[n,n+1)}x^{b+1}\,\mu(dx)$ and set
   $a_0=0$. Prove absolute convergence of
   $F(s)=\sum_{n\ge1}a_n n^{-s}$ on $\Re s>1$ by
   $\lfloor x\rfloor\ge x/2$ for $x\ge1$ and the moment hypothesis.
2. On $1<\Re s<1+b$, write $z=b+1-s$. Subtract $M(z+1)$ from
   $F(s)$. The missing integral over $(0,1)$ is continuous up to
   $\Re s=1$. So is the rounding error, since on $x\ge1$
   $|\lfloor x\rfloor^{-s}-x^{-s}|\le C x^{-\Re s-1}$ locally
   uniformly in $s$. Integrate the derivative on the rounding interval.
   After weighting, dominate by a constant times $1+x^p$ for a fixed
   $\max(0,b-1)<p<b$. Thus $F(s)-bc/(s-1)$ extends continuously to
   the whole closed half-plane $\Re s\ge1$, using the series itself
   away from this strip.
3. Apply `TauCeti.LSeries.wienerIkehara` to obtain
   $\sum_{1\le n\le y}a_n\sim bc\,y$. With
   $U(y)=\int_{[1,y]} x^{b+1}\,\mu(dx)$, sandwich $U(y)$ between
   the sums at $y-1$ and $y$. For $y\ge1$ use Tonelli to prove

$$
\mu((y,\infty))=-y^{-b-1}U(y)
+(b+1)\int_y^\infty U(t)t^{-b-2}\,dt.
$$

Apply upper and lower linear bounds $(bc\pm\epsilon)t$ for large $t$.
The limiting coefficient is $-bc+(b+1)bc/b=c$. The two terms cancel
the contribution of any atom at $y$.

*Needs:* Tau Ceti Wiener–Ikehara for nonnegative Dirichlet coefficients, Mathlib dominated convergence, Tonelli and real power integrals.

### 4.2 The constant at the critical order

Assume `Cramer` as in the summary, so $m(b)=1$. Prove
$m(p)<1$ for $0<p<b$ by convexity. If $k=0$, equality inside
would force $X_1=0$ almost surely. By stationary independent increments
each increment of length $1/n$ would be constant zero, since independent
real variables with constant sum are constant. Right continuity would give
the zero process, excluded by nonresonance.
Apply §2.1 at an interior order to obtain the finiteness assumption.
Use a chord to deduce
$m'(b)=E[X_1 e^{bX_1-k}]>0$ (`slope`). Check differentiation by
domination with the higher exponential moment and a smaller positive
one. This also proves integrability of the slope integrand. Since
$m_t(b)=1$ for every $t$, $V_1(b)=1$.

Prove `cramer_tail`. In §2.2, $M(z)$ is analytic near the line
$\Re z=b$ by taking a subcritical $p$ with $1+p>b$. The same holds
for each $m_t,V_t$ by the extra moment. At any $b+iu$ with $u\ne0$
choose a witness $t>0$ for which $1-m_t(b+iu)\ne0$. Use that fixed
horizon in §2.2 throughout a neighborhood where the denominator stays
nonzero. At $b$ use horizon one. There $1-m(z)$ has a simple zero.
Factor it locally as $(b-z)g(z)$ with $g(b)=m'(b)$ and subtract
$bM(b)/(m'(b)(b-z))$ to remove the singularity. The local extensions of
the corrected transform agree on overlaps in the closed strip by
continuity from its dense interior. This supplies §4.1 with
$c=M(b)/m'(b)>0$, including when $b<1$. Deduce `lifetime_tail` for
start $x>0$ and power one by multiplying the constant by $x^b$.

For comparison, Méjane's Theorem 1.1 assumes a nonarithmetic time-one
law without killing and gives a positive constant. Here even a lattice
time-one law may satisfy the hypothesis because the witnessing time
can vary with the frequency.

*Needs:* §§1.1, 2.1–2.2, 4.1, PositiveSelfSimilarMarkovProcesses §6.2, Mathlib analytic functions and convexity.

**Check.** For §3.3 with $a=1$ the root is $b=1$ and $m'(1)=2$,
so the limit is $1/2$, agreeing with the direct exponential tail.
For $X_t=dt$, $d,k>0$, $b=k/d$ is a root and $m(b+2\pi i/d)=1$.
Yet $m_t(b+iu)=e^{iudt}$ equals $-1$ at $t=\pi/(d|u|)$ for every
nonzero $u$. Here $I=(e^{dT}-1)/d$ has tail $(1+dy)^{-b}$ at $y>0$.
Integrating its density with $v=dy/(1+dy)$ gives $E I^{b-1}=d^{1-b}$,
so the predicted constant $d^{-b}$ agrees with the exact tail.
In contrast, a Poisson counting process of rate one killed at rate
$e^b-1$ has $m_t(b+2\pi i)=1$ for all $t$.

## Scope and ownership

The integral, killing, Lamperti correspondence and pathwise lifetime
identity belong to PositiveSelfSimilarMarkovProcesses. This roadmap owns
the pushed-forward lifetime law, distributional identities, tail limits
and the continuous-to-discrete argument in §4.1.
It does not require a key renewal theorem, a general implicit renewal
theorem or factorization at extrema. Extensions to arithmetic tails or
a critical exponent without any higher exponential moment are outside
scope.

The Lean proofs in PaperLib of the [shift and splitting formulas](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Probability/LevyProcess/ExponentialFunctional.lean)
and [Bertoin–Yor inverse moments](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Probability/LevyProcess/BertoinYorIdentity.lean)
are relevant to §§1.1 and 3.2 after reversing the sign of the driver.
In particular compare `integral_inv_pow_expFunctional_eq` for integer
orders. These are external references. The target uses Tau Ceti path laws,
real orders and the same killed integral across all four layers.

## Exact supplier contracts

### From Mathlib and Tau Ceti

Use Mathlib `intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le`
for real and complex powers, `complexMGF`, `analyticOnNhd_complexMGF` and
`Measure.ext_of_charFun`, the strong law, weak compactness for
tight laws on the real line, and `gaussianReal`, `gammaMeasure` and
`expMeasure`. Tau Ceti gives `Cadlag`, `nnvolume`, `IsLevyProcess`
and `TauCeti.LSeries.wienerIkehara` in
`TauCeti.NumberTheory.LSeries.WienerIkehara.SharpCutoff`. The last
takes nonnegative coefficients, a Dirichlet sum on $\Re s>1$ and a
continuous correction on $\Re s\ge1$ with a specified real residue.

### From SkorokhodSpace

SkorokhodSpace §§1.4–1.5 give joint evaluation and shifts on $D$.

### From LevyProcesses

LevyProcesses §§1.1–1.2 give independent stationary increments,
stochastic continuity and the time-one triplet. §2.1 gives the small-time
limit for bounded continuous functions vanishing near zero. §§3.1–3.2
give the subordinator definition and Laplace transform.

### From PositiveSelfSimilarMarkovProcesses

PositiveSelfSimilarMarkovProcesses §§4.1–4.3 supply `killLaw`,
`exponential`, the perpetual integral criterion and the lifetime formula.
§6.2 gives `psi` and the killed real transform at arbitrary times for
a finite exponential moment. The prototype imports these definitions.
After importing it, use
`attribute [local instance] TauCetiRoadmap.PositiveSelfSimilarMarkovProcesses.coordSpace`
to activate the same measurable space on `TauCeti.Cadlag ℝ`.
The SkorokhodSpace prototype has its own carrier. For implementation,
identify paths through evaluations, then use its §1.4 equality of
the Borel and coordinate σ-algebras to transport laws.

## References

- **BY.** J. Bertoin and M. Yor,
  [*Exponential functionals of Lévy processes*](https://arxiv.org/abs/math/0511265),
  Probability Surveys 2 (2005), 191–212, Theorems 2–3 and (16).
- O. Méjane, [*Cramér's estimate for the exponential functional of a Lévy process*](https://arxiv.org/abs/math/0211409),
  Theorem 1.1, p. 2 of the preprint.
