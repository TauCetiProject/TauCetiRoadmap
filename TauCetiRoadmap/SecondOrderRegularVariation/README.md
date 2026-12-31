# Roadmap: Second-order regular variation

**Summary.** Suppose a measurable, eventually positive function $F$ has the expansion
$$
  \frac{F(tx)}{F(t)}
   =x^\alpha\{1+A(t)K_\rho(x)+o(A(t))\},\qquad
  K_\rho(x)=\int_1^x u^{\rho-1}\,du
$$
for each fixed $x>0$ as $t\to\infty$. The auxiliary $A$ is measurable,
eventually of one strict sign and tends to zero. This condition measures the
leading error when a power law is used to extrapolate from $t$ to $tx$.
It forces $\rho\le0$ and regular variation of $|A|$ with index $\rho$.
The case $\rho=0$ gives $K_0(x)=\log x$.
Show also that every pointwise limit of $(F(tx)/F(t)-x^\alpha)/A(t)$
on $x>0$ which is not identically zero has this form after rescaling
$A$ by a nonzero constant.

Prove local uniformity, a two-sided Drees bound after a single change of
auxiliary, and an integral representation. If $b=\alpha+\theta$, weighted
integration against $s^{\theta-1}ds$ replaces $\alpha$ by $b$ and $A$ by
$b A/(b+\rho)$, both for a locally integrable primitive with $b+\rho>0$
and for a tail with $b<0$. Prove converses from the corresponding ratios.
If $\alpha>0$ and $F$ is nondecreasing on a half-line, both generalized
inverses have indices $1/\alpha,\rho/\alpha$, even with jumps.

InfinitelyDivisibleLawsAndTriangularArrays supplies the first-order
uniform convergence theorem. StableLocalLimitTheorems supplies Potter
bounds. For example, these rates describe the error of inverting a tail
to obtain a norming sequence as in RenewalTheoryInInfiniteMean §1.2,
provided the tail satisfies the stronger expansion above.

Layer 1 identifies the parameters. Layer 2 makes the estimates uniform
over the multipliers needed for integration in Layer 3 and inversion in Layer 4.

## Conventions

All functions have type $\mathbb R\to\mathbb R$ and are used on positive
arguments unless stated otherwise. Measurable means Borel measurable.
Write $V\in RV_p$ for the eventually positive first-order predicate
`IsRegularlyVarying p V` of InfinitelyDivisibleLawsAndTriangularArrays §6.1.
All limits are at positive infinity. Write $B\sim A$ for $B/A\to1$ when
$A$ is eventually nonzero. Real powers are used throughout.
The symbols $F,A,\alpha,\rho$ are quantified anew in each statement.
Use the namespace `TauCeti` for the library and descriptive names for the
prototypes' short local symbols.

## Layer 1: Indices and auxiliary functions

### 1.1 Recovery of the first-order laws

Define `rate` as $K_\rho(x)=(x^\rho-1)/\rho$ for $\rho\ne0$, $\log x$ otherwise.
Prove $K_\rho(xy)=K_\rho(x)+x^\rho K_\rho(y)$ on positive arguments,
continuity there and $K_\rho(2)>0$. Define `SignedNull` by the three conditions
on $A$ in the summary, and `Second α ρ F A` by the hypotheses in its first
paragraph, with the displayed expansion read as a limit after division by
$A(t)$ [HX, Definition 2.2, with positive $F$ on a tail and measurable
null auxiliary]. Prove `indices`, the conclusions $F\in RV_\alpha$,
$|A|\in RV_\rho$ and $\rho\le0$.

For the proof put $L(t)=F(t)t^{-\alpha}$ and
$S_t(x)=(L(tx)/L(t)-1)/A(t)$. The first ratio limit follows from
$A(t)\to0$. For fixed $x,y>0$ one has eventually
$$
 S_t(xy)= S_t(x)+ \frac{L(tx)A(tx)}{L(t)A(t)} S_{tx}(y).
$$
Taking $y=2$ recovers $A(tx)/A(t)\to x^\rho$, including its sign.
Prove `SignedNull.index_nonpos` separately from `SignedNull A` and
$|A|\in RV_\rho$. If $\rho>0$, iteration at $x=2$ gives geometric
growth of $|A|$ on a dyadic sequence, contradicting nullity.

Prove `characterize`. With the same assumptions of measurability and
eventual positivity on $F$ and `SignedNull A`, suppose instead that
$(F(tx)/F(t)-x^\alpha)/A(t)\to h(x)$ for every $x>0$, with $h(y)\ne0$
at some $y>0$. Then for some $\rho\le0$ and $c\ne0$,
$h(x)=c x^\alpha K_\rho(x)$ for all $x>0$, and $F$ has the second-order
law with auxiliary $cA$.

Indeed $L$ is still slowly varying, and $S_t(x)\to q(x)=h(x)/x^\alpha$.
Use the same identity at this $y$ to get a limit of $A(tx)/A(t)$ for
every $x>0$, hence also of $|A(tx)|/|A(t)|$. The supplier's ratio
characterization makes it $x^\rho$. Thus $q(xy)=q(x)+x^\rho q(y)$.
For $\rho\ne0$ swap $x,y$ to solve for $q$. For $\rho=0$ the function
$q$ is measurable on the positive ray by taking integer $t\to\infty$.
Apply the ratio characterization again to $\exp q$, extended by one
elsewhere. Its ratio limit is $\exp q(x)$, so $q(x)=c\log x$.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays §6.1; Mathlib real powers and logarithms.

### 1.2 Identifiability and stability

Prove the following for `Second α ρ F A`.

* `unique`. A second description with parameters $\beta,\sigma,B$ has
  $\beta=\alpha$, $\sigma=\rho$, $B\sim A$.
* `changeAux`. Every measurable $B\sim A$ gives a second description
  with the same indices.
* `tilt`. Multiplication by $t^p$ for any real $p$ changes just the first
  index, to $\alpha+p$ [HX, Proposition 2.3].
* `Second.rpow`. For $p\ne0$, $F^p$ has first index $p\alpha$ and
  auxiliary $pA$, with second index unchanged. In particular the
  reciprocal reverses the signs of $\alpha$ and $A$.
* `Second.of_rel_error`. A measurable $G$ with $G/F=1+o(A)$ satisfies
  the same law, in particular after a measurable change on an initial ray.
* `witnesses`. Every real $\alpha$ and $\rho\le0$ occur.

Compare the first-order limits at 2, then the second-order limits there.
The latter give a positive finite limiting ratio for $B/A$. Apply §1.1 to
both auxiliaries to identify their indices, then the ratio must be 1.
For outer powers differentiate at $x^\alpha>0$. For perturbations use
$A(tx)/A(t)\to x^\rho$ to transfer the error at $tx$ to the scale at $t$.
The other stability rules follow by substitution. For existence
take $L(t)=1+t^\rho$ and $A(t)=\rho t^\rho/(1+t^\rho)$ for $\rho<0$,
or $L(t)=\log t$, $A(t)=1/\log t$ for $\rho=0$, with $F(t)=t^\alpha L(t)$.
Both have $S_t(x)=K_\rho(x)$ exactly for $t>1$, $x>0$.

*Needs:* §1.1.

**Check.** An eventual exact power $c t^\alpha$, $c>0$, gives $S_t(2)=0$
and has no such finite second index.

## Layer 2: Compact and global uniformity

### 2.1 Moving multipliers

Prove `compact`. For `Second α ρ F A` the quotients
$(F(tx)/F(t)-x^\alpha)/A(t)$ converge to $x^\alpha K_\rho(x)$
uniformly on every $[a,b]$ with $a>0$, trivially if $b<a$.

Here is a direct proof. Test arbitrary sequences $t_n\to\infty$ and
$x_n\in[a,b]$. By Egorov, $S_{t_n}$ on $[a,2b]$ and $S_{t_nx_n}$ on
$[1,2]$ converge uniformly off sets of lengths less than $a/4$ and
$1/4$ respectively. Choose $y_n\in[1,2]$ outside the second set with
$x_n y_n$ outside the first. Its forbidden lengths total at most $1/2$.
In §1.1's identity the coefficient of $S_{t_nx_n}(y_n)$ differs from
$x_n^\rho$ by $o(1)$ by first-order uniformity for $L$ and $|A|$.
All signs stabilize uniformly since $t_nx_n\ge a t_n$.
Subtract the identity for $K_\rho$, using boundedness on $[1,2]$,
and multiply by the bounded $x_n^\alpha$.

*Needs:* §1.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1; Mathlib Egorov and dilation of volume.

### 2.2 The limiting constant

For $\rho<0$, measurable $F$, `SignedNull A` and $|A|\in RV_\rho$,
prove `expansion`. The second-order condition is equivalent to existence of
$c>0$ with
$$
          (F(t)/(c t^\alpha)-1)/A(t)\longrightarrow 1/\rho .
$$
Compare [HX, Corollary 3.4].

Indeed $\log L(2t)-\log L(t)\sim K_\rho(2) A(t)$.
Choose $2^\rho<r<1$, so $|A(2^jt)/A(t)|\le r^j$ for all large
$t$ and all $j\ge0$. This gives absolute convergence for the telescoped
logarithms starting at one fixed large point. By §2.1 on $[1,2]$ the
limit $\log c$ holds along the whole ray. Starting the telescoping at
arbitrary large $t$, divide by $A(t)$ and apply dominated convergence
for sums to obtain $(\log c-\log L(t))/A(t)\to K_\rho(2)/(1-2^\rho)$.
Exponentiate. Conversely, divide the expansions at $tx$ and $t$.
The expansion implies eventual positivity.

*Needs:* §1.1, §2.1; Mathlib dominated convergence for series.

### 2.3 A two-sided Drees inequality

Prove `drees`. For `Second α ρ F A` there is one measurable $B\sim A$
with $B=A$ if $\rho=0$ and $B(t)=\rho(1-c/L(t))$ eventually for some
$c>0$ if $\rho<0$, satisfying the following estimate.
For every $\varepsilon,\delta>0$ there is $T>0$ with $F(t)>0$,
$B(t)\ne0$ for $t\ge T$, and for $x>0$, $t,tx\ge T$,
$$
 \left|\frac{F(tx)/F(t)-x^\alpha}{B(t)}-x^\alpha K_\rho(x)\right|
 \le\varepsilon x^{\alpha+\rho}\max(x^\delta,x^{-\delta}).
$$
For $\rho<0$ use the constant from §2.2. The error equals $x^\alpha/|\rho|$ times
$|(L(tx)-c)/(L(t)-c)-x^\rho|$. By §2.2, $L-c$ has fixed strict
sign eventually and $|L-c|\in RV_\rho$. Use Potter with exponent
$\delta/2$ outside a sufficiently large compact interval in $(0,\infty)$,
and first-order uniformity inside.

For $\rho=0$, §2.1 bounds $S_s(y)$ on $[1/2,2]$ uniformly for large $s$.
Iterate §1.1 from 1 to $x$ by doublings with a last factor in $[1,2]$
or halvings with a last factor in $[1/2,1]$. Thus $tz\ge\min(t,tx)$
at every intermediate multiplier $z$. Potter for $L|A|\in RV_0$
bounds the coefficient by $C\max(z^{\delta/2},z^{-\delta/2})$.
A geometric sum gives $|S_t(x)|\le C'\max(x^{\delta/2},x^{-\delta/2})$.
This and the same bound on $|\log x|$ dispose of the two ends.
Use §2.1 on the remaining compact interval.

*Needs:* §§1.1–1.2, §§2.1–2.2; InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4.

**Check.** For $F(t)=t+1$ take $\alpha=1,\rho=-1$ and $A(t)=-1/t$.
The absolute error with $A$ is $|x-1|/(t+1)$, too large for
$\delta=1/2$ at fixed large $t$ as $x\to\infty$. With $B(t)=-1/(t+1)$ it is zero.

## Layer 3: Integration and representation

### 3.1 Weighted Karamata equivalences

Let $F$ be measurable and eventually positive, `SignedNull A`,
$|A|\in RV_\rho$ (so $\rho\le0$ by the dyadic argument of §1.1).
Put $b=\alpha+\theta$, $d=b/(b+\rho)$ and $w(s)=s^{\theta-1}F(s)$.
Define `weight`, `prim` and `tail` by $w$, $P(t)=\int_a^t w$
(for $t\ge a$) and $J(t)=\int_t^\infty w$ respectively. Use Lebesgue
integrals on $(a,t]$ and $(t,\infty)$, measurable as functions of $t$
by integration with a variable indicator. Prove [HX, Proposition 3.1]:

* `primitive_iff`. For $b+\rho>0$, $a\ge0$, $w$ integrable on
  $(a,t]$ for every $t>a$, `Second α ρ F A` iff
  $(t^\theta F(t)/P(t)-b)/A(t)\to d$.
  Prove also `Second.primitive`. Given the second-order law and just
  these exponent, cutoff and integrability conditions,
  $P$ satisfies `Second b ρ P (fun t ↦ d * A t)`.
* `tail_iff`. For $b<0$, `Second α ρ F A` iff $w$ is integrable
  on some tail and $(t^\theta F(t)/J(t)+b)/A(t)\to-d$.
  Prove also `Second.tail_law`. Given the second-order law and $b<0$,
  $J$ satisfies the same second-order law as above with $J$ in place of $P$.

**Forward route.** First-order Potter gives tail integrability when $b<0$.
Scale $s=tx$ and divide by $t^\theta F(t)$. Integrate §2.3 after
multiplication by $x^{\theta-1}$, using $0<\delta< b+\rho$ at zero
or $0<\delta< -b$ at infinity. The integral of $x^{b-1}K_\rho(x)$ is
$-1/(b(b+\rho))$ on $(0,1)$ and $1/(b(b+\rho))$ on $(1,\infty)$
in the respective regimes, also at $\rho=0$ by integration by parts.
For the primitive, omitting $s\le T$ costs $o(|A(t)|)$ in this scaled
integral, since $t^\theta F(t)|A(t)|$ has positive index $b+\rho$.
The leading power integral on $(0,T/t)$ also costs $o(|A(t)|)$,
since $t^b|A(t)|$ has the same positive index. These indices follow
by multiplying the defining ratio limits. Divergence at any positive
index $p$ follows by bounding the ratio at a fixed large point to the
value at $t$ by Potter with slack $p/2$.
Replace $B$ by $A$ after integration, then take reciprocals.

**Reverse route and new auxiliary.** Write $H=P$ or $J$ and
$R=t^\theta F/H$ or $-t^\theta F/H$ respectively. The ratio hypothesis
gives $R=b+dA+o(A)$, so $H>0$ on a tail. This also follows for a
forward implication by the preceding estimates. On each compact interval
in this ray, $H$ is a constant plus the primitive of $w$ or $-w$.
It is absolutely continuous, with the indicated derivative almost
everywhere. Its range lies in a compact subinterval of $(0,\infty)$,
where $\log$ is Lipschitz. Thus $\log H$ is absolutely continuous too,
with $(\log H)'=R/t$ almost everywhere by the chain rule. Integrate
from $t$ to $tx$ with orientation. First-order compact uniformity of
$|A|$ gives $\log(H(tx)/H(t))=b\log x+dA(t)K_\rho(x)+o(A(t))$.
Exponentiating proves the new law. Recover $F$ by multiplying the ratio
of $H$ by $x^{-\theta} R(tx)/R(t)$, using $d(1+\rho/b)=1$.

*Needs:* §§1.1–1.2, §2.3; InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4; Mathlib Lebesgue integration and absolute continuity.

**Checks.** With $F(t)=t+1$, $A(t)=-1/t$, $\theta=-2$,
$J(t)=1/t+1/(2t^2)$ and the limiting coefficient is $-1/2$.
At $\theta=0$ the missing endpoint $b+\rho=0$ gives $P(t)=t-1+\log t$
from $a=1$, and the normalized error diverges.

### 3.2 Eventual representation

For measurable $F$, `SignedNull A` and $|A|\in RV_\rho$, prove
`representation_iff`. The second-order law holds iff there exist $T,c>0$
and measurable $B$ with $B(t)/A(t)\to 1/(1-\rho)$ and, for every $t\ge T$,
$B(s)/s$ integrable on $(T,t]$ and
$$
 F(t)=c\,t^\alpha(1-B(t))\exp\left(\int_T^t B(s)\,\frac{ds}{s}\right).
$$
This is the tail construction of [HX, Theorem 3.2] with $\theta=-1-\alpha$,
stated on a ray to accommodate arbitrary initial values. Use §3.1's
$J$ for this $\theta$, set $B(t)=1-t^\theta F(t)/J(t)$ on the ray,
zero elsewhere, and integrate the logarithmic derivative of $tJ(t)$
as in §3.1, obtaining $c=TJ(T)$.
Conversely take ratios. First-order compact uniformity shows that the
integral from $t$ to $tx$ is $B(t)K_\rho(x)+o(B(t))$.
The prefactor $1-B$ contributes $-\rho B(t)K_\rho(x)+o(B(t))$.

*Needs:* §1.1, §3.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1; Mathlib fundamental theorem for absolutely continuous functions.

## Layer 4: Inversion

### 4.1 Generalized inverses

For `Second α ρ F A` with $\alpha>0$ and $F$ nondecreasing on $[a,\infty)$
define `upperInv` by $\inf\{t\ge a:F(t)>y\}$ and `lowerInv` by
$\inf\{t\ge a:F(t)\ge y\}$. Prove `inverse` for either choice $G$.
$G(y)\to\infty$, $(F(G(y))/y-1)/A(G(y))\to0$, and $G$ satisfies the
second-order condition with indices $1/\alpha,\rho/\alpha$ and auxiliary
$-A(G(y))/\alpha^2$.

Direct route. $F$ diverges by §1.1 and monotone dyadic growth, so the sets
are nonempty and $G$ is nondecreasing, measurable and divergent.
For $v=G(y)$ large, $F(v(1-A(v)^2))\le y\le F(v(1+A(v)^2))$.
By §2.1 both bounds divided by $F(v)$ are $1+o(A(v))$.
Thus $F(G(xy))/F(v)\to x$, which by comparison at fixed multipliers
on either side of $z_0=x^{1/\alpha}$ gives $z=G(xy)/v\to z_0$.
Compact uniformity for $|A|$ now gives $A(vz)/A(v)\to z_0^\rho$.
The previous $o(A)$ control at both levels strengthens the ratio limit to
$x+o(A(v))$. By §2.1,
$(z^\alpha-x)/A(v)\to -x K_\rho(z_0)$.
Apply the derivative of the positive inverse power at $x$ and use
$K_{\rho/\alpha}(x)=\alpha K_\rho(z_0)$.

For example, let $D$ be a positive nonincreasing tail on $[a,\infty)$
with `Second (-α) ρ D A`, $\alpha>0$. Use §1.2 at $p=-1$ and the
lower inverse of $1/D$. For $y>0$ it is
$G(y)=\inf\{t\ge a:D(t)\le 1/y\}$. Its auxiliary is
$A(G(y))/\alpha^2$, and $yD(G(y))=1+o(A(G(y)))$.

*Needs:* §§1.1–1.2, §2.1; InfinitelyDivisibleLawsAndTriangularArrays §6.1; Mathlib order completeness and real derivatives.

**Check.** $F(t)=t+1$ gives $G(y)=y-1$ eventually. Its correction has
positive sign, while the original auxiliary is negative.

## Scope and ownership

This roadmap owns the normalized ratio error at finite second index and
its calculus. First-order variation stays with the suppliers below.
The additive theory of de Haan classes for general functions, convergence
of random normings and statistical estimators are outside this scope.

Two independent Lean developments cover parts. At
[lean-extremevaluetheory 9718823](https://github.com/lambdaclass/lean-extremevaluetheory/blob/97188239f14f8c367e4bb7b7af61d78b87c14825/ExtremeValueTheory/RegularVariation/SecondOrder.lean),
`IsSecondOrderRegularlyVarying` takes regular variation of $|A|$ as data
and `exists_bound` controls logarithmic increments on $x\ge1$.
At [PaperLib a83cc06](https://github.com/google-deepmind/formal-papers/blob/a83cc06f548cf3e81555fba2de928e8d66fbe8e5/PaperLib/Analysis/Asymptotics/SecondOrderVariation.lean),
`HasSecondOrderRegularVariation.eventually_uniform_bound` treats $\rho<0$
and `inv_of_sandwich` assumes a sandwich for a reciprocal inverse.
Here the uniform relative-error estimate and direct generalized inversion
both include $\rho=0$, and the inverse sandwich is derived.

## Exact supplier contracts

### From InfinitelyDivisibleLawsAndTriangularArrays

§6.1 supplies the first-order predicate (copied in the prototype),
`exists_rpow_of_tendsto_div` for measurable eventually positive functions
whose ratios have a finite limit at every positive multiplier, and
uniform convergence for measurable regularly varying functions on compact
intervals inside $(0,\infty)$, used for $L$, $|A|$ and $|L-c|$ as applicable.

### From StableLocalLimitTheorems

§1.4 supplies `potter_bound` for measurable regularly varying functions,
on all pairs of sufficiently large arguments with arbitrary positive
slack and a finite multiplicative constant.

### From Mathlib

Use `MeasureTheory.tendstoUniformlyOn_of_ae_tendsto` on bounded intervals,
dominated convergence, measurability of parameter integrals, calculus
of real powers and `AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`.
For the logarithmic integrations in §3.1 and §3.2 use
`IntervalIntegrable.absolutelyContinuousOnInterval_intervalIntegral`,
`IntervalIntegrable.ae_hasDerivAt_integral`,
`LipschitzOnWith.comp_absolutelyContinuousOnInterval` and `HasDerivAt.log`.

## References

* HX. U. Horst and W. Xu, [Second-Order Regular Variation and Second-Order
  Approximation of Hawkes Processes](https://arxiv.org/pdf/2311.02655v3),
  version 3, Definition 2.2, Propositions 2.3 and 3.1, Theorem 3.2 and
  Corollary 3.4. Sections 1, 2 and 4 above give direct arguments.
