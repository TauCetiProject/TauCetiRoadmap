# Roadmap: Critical branching random walks

**Summary.** Consider a discrete-generation branching random walk on the line
started at zero. Each particle produces an independent copy of a family of
displacements $(X_i)$ with law $L$. The family may be empty or countably
infinite. Siblings may be dependent and may coincide. Write $V(u)$ for the
position of a particle. Assume the mean number of children exceeds one and

$$
\mathbb E\sum_i e^{-X_i}=1,\qquad
\mathbb E\sum_i X_i e^{-X_i}=0,\qquad
0<\sigma^2=\mathbb E\sum_i X_i^2e^{-X_i}<\infty .
$$

At this boundary the additive martingale $W_n=\sum_{|u|=n}e^{-V(u)}$
vanishes in the limit. The signed derivative martingale
$D_n=\sum_{|u|=n}V(u)e^{-V(u)}$ converges almost surely to a finite
nonnegative $D_\infty$. Put $Y=\sum_i e^{-X_i}$ and
$Z=\sum_i X_i^+e^{-X_i}$. Chen's criterion for a nonzero limit with
positive probability is

$$
\mathbb E\big[Y(\log^+Y)^2+Z\log^+Z\big]<\infty .
$$

When it holds, the limit has infinite mean, is positive almost surely
on survival, and the Seneta–Heyde scaling is

$$
\sqrt n\,W_n \ \longrightarrow\ \sqrt{\frac{2}{\pi\sigma^2}}\,D_\infty
\quad\text{in probability}.
$$

BranchingRandomWalks supplies the family field, the exponentially biased
line of descent and the vanishing of $W_n$. RandomWalksConditionedToStayPositive
supplies the renewal function and the occupation estimates for the walk
seen along a surviving line. KestenStigumAndCriticalBranching relates growth
under a change of law to loss of mass under the original law.

Layer 1 moves the barrier below the whole tree to prove convergence of
$D_n$. Layer 2 describes every family along the renewal-biased spine.
Layer 3 tests its large families and proves the criterion. Layer 4 first
proves convergence in mean with killing, then removes the barrier.

## Conventions

- Use the countable optional slots, positive address letters, generation
  $G_n$, product field $P$ and filtration $\mathcal F_n$ of BranchingRandomWalks.
  All sums over children omit absent slots. For a vertex $u$, $u_j$ is
  its ancestor at depth $j$. Reproduction at $u$ is still unseen at time $|u|$.
- Write $m(t)=\mathbb E\sum e^{-tX_i}$ and $\psi(t)=\log m(t)$ on
  $0<m(t)<\infty$. Use the assumptions in the summary, called (B), except
  when obtaining them by normalization. The probability law
  $\mu(dz)=e^{-z}\mathbb E\sum_i\delta_{X_i}(dz)$ is the tilt at one.
  We record supercriticality explicitly for the branching theorems. It also
  follows by integrating $e^z\ge1+z$ under the nonconstant centered tilt,
  with strict inequality away from zero.
  Write (L) for the two logarithmic moments together, with $\log^+0=0$.
- The barrier includes zero. For increments of law $\mu$, let $q_n(a)$ be
  the probability of staying nonnegative for $n$ steps starting at $a\ge0$.
  Write $R$ for the renewal function of **strict descending** ladder depths,
  $d$ for their first mean depth, and $\theta=d\sqrt{2/(\pi\sigma^2)}$.
  Thus $R(0)=1$, $R=0$ on negative arguments and $R(x)/x\to1/d$.
  Put $h(x)=e^{-x}R(x)$. Constants in bounds may depend on $L$.
- Keep nonnegative sums in $[0,\infty]$ until finiteness is established.
  For signed sums prove absolute convergence. All random variables used
  with a variable starting height must be jointly measurable in that height
  and the sample field. Use the same field for all starts.

## Layer 1: The boundary and a lower barrier

### 1.1 Normalize the tilt and construct the signed martingale

Start with any admissible $t$, supercritical reproduction, square
integrable tilted displacement and $t\psi'(t)=\psi(t)$. Here $\psi'$ is
the signed moment of BranchingRandomWalks §4.1. Then $t\ne0$, since at zero the equality would force the mean count
to equal one. Replace each present
displacement by $tX_i+\psi(t)$. Prove (B) for the resulting law, the
pushforward identities for the tilted step and the field, and equality of
the new $W_n$ with the original $W_n(t)$ under this coupling. Indeed, the new
weight is exactly $e^{-tX_i}/m(t)$. The new step has mean zero. Zero variance
would force every present normalized displacement to vanish almost surely,
contradicting unit expected weight and supercriticality.

Under (B), prove integrability of the absolute derivative sum at each
generation by many-to-one with the absolute endpoint. Prove that $D_n$
is a mean-zero martingale. The expected contribution from a parent at
$y$ is $e^{-y}\mathbb E\sum_i(y+X_i)e^{-X_i}=ye^{-y}$.
No differentiability on an interval is needed. By the boundary equality,
Biggins's test fails. Prove that almost surely $W_n\to0$, the minimum
tends to $+\infty$ in the extended reals, and all positions in the whole
tree have a common finite lower bound. Indeed each weight is bounded by
$W_n$ on the simultaneous finiteness event and the sequence is bounded.
See [BK] §5 and [BM] (1.1)–(1.2).

*Needs:* BranchingRandomWalks §§1.1–1.2, §§2.1–2.3, §3.1, §§4.1–4.2; RandomWalksConditionedToStayPositive §1.1; Mathlib product measures, integration and conditional expectation.

**Check.** For $t<0$ the same normalization works. It reverses positional
order. Using $tX_i-\psi(t)$ instead gives expected weight $m(t)^2$.

### 1.2 The two killed sums

For $a\ge0$ set $y_u=a+V(u)$. Retain $u$ precisely when $y_{u_j}\ge0$
for every $0\le j\le |u|$. Write $G_n(a)$ for this set at generation $n$.
Prove joint measurability, generation adaptedness and, for Borel $g\ge0$,

$$
\mathbb E\sum_{u\in G_n(a)} e^{-y_u}g(y_u)
 =e^{-a}\int g(y)\,K_n(a,dy),
$$

where $K_n$ is the killed walk kernel. Apply path many-to-one to the
barrier indicator times the endpoint test, identifying the first $n$
coordinates of the product increments with the finite product. The Lean
version takes the positive part of any real test.

Call the sums for $g=1,R$ respectively $U_n(a),H_n(a)$. Prove simultaneous
finiteness in $n$ at each start, with expectations $e^{-a}q_n(a),h(a)$.
From the one-step harmonic identity and branching prove that $H_n(a)$ is
a nonnegative martingale. Prove almost sure convergence at each fixed $a$
to an integrable $H_\infty(a)$. Use the real conversion of the extended
lower limit to get a jointly measurable version. Set both sums and the
limit to zero for negative starts. Compare [A] (5.1), where the factor
$e^{-a}$ is omitted.

*Needs:* §1.1; BranchingRandomWalks §1.2, §2.2; RandomWalksConditionedToStayPositive §1.1, §1.3, §2.1; Mathlib nonnegative integration and martingale convergence.

**Check.** For $a\ge0$ the time-zero sums are $e^{-a}$ and $h(a)$. A path
$0,-1,1$ relative to the root contributes nothing at $a=0$ even though
its endpoint is positive. At $a=1$ it contributes $e^{-2}$ to $U_2(1)$.

### 1.3 Convergence of the derivative martingale

Prove almost sure convergence of $D_n$ to a measurable finite nonnegative
limit $D_\infty$. On a common event of probability one, for **every** $a\ge0$
such that no particle ever goes below $-a$, prove

$$
D_\infty=d e^a H_\infty(a).
$$

First intersect the convergence events of §1.2 over nonnegative integer
starts. Choose an integer high enough to retain the entire tree. For any
fixed $0<\delta<1/d$, eventually all the positions $y_u$ at level $n$ are
so large that $R(y_u)$ lies between $(1/d\pm\delta)y_u$. Thus $e^a H_n(a)$
is between the same multiples of $D_n+aW_n$. This works on empty generations
as well. Squeeze and let $\delta$ decrease to zero. Once $D_n$ converges,
the same pathwise bounds prove the identity for every admissible real
start without an uncountable intersection. Use the lower limit of
the positive parts for a global version of $D_\infty$.
This is the finite-variance case of [BK] Theorem 5.1 and §11.1.

*Needs:* §§1.1–1.2; RandomWalksConditionedToStayPositive §1.3; Mathlib limits and measurability of lower limits.

## Layer 2: Families along the conditioned spine

### 2.1 Change the law of the family-slot pairs

Let $B$ be the product law of independent pairs $(F_j,I_j)$, each with
law $e^{-X_i(f)}L(df)$ at occupied slot $i$. Write $\mathcal G_n$ for
the first $n$ pairs, $S_j=a+\sum_{k<j}X_{I_k}(F_k)$ and
$C_n=\{\min_{j\le n}S_j\ge0\}$. For $a\ge0$ construct the unique
probability law $Q_a$ on infinite pair sequences with

$$
Q_a(A)=\mathbb E_B[1_A1_{C_n}R(S_n)/R(a)],\qquad A\in\mathcal G_n .
$$

Use the one-pair law multiplied by $R(x+X_i)/R(x)$ at height $x\ge0$.
The kernel is measurable and normalized by harmonicity. Use the ordinary
pair law at negative histories to define it everywhere. Iterate by
Ionescu–Tulcea, with the first pair drawn at $a$. Telescoping gives the
prefix laws, hence uniqueness. Prove that the height path has precisely
the Doob law of the conditioned walk by comparing prefix laws. In
particular all selected slots exist and the heights stay nonnegative
simultaneously. Compare [C] (2.7)–(2.8), which uses strict survival.

*Needs:* §1.2; BranchingRandomWalks §3.3; RandomWalksConditionedToStayPositive §§2.1–2.2; Mathlib trajectory measures and cylinder uniqueness; Tau Ceti Markov path law.

### 2.2 Insert the pairs into a field

Take an independent ordinary field and use the insertion of
BranchingRandomWalks §3.3. On $\mathcal F_n$ prove that the resulting
field has density $H_n(a)/h(a)$ under $Q_a$, and density $e^aU_n(a)$
when the pair measure is $B$ restricted to $C_n$ without renormalizing.
More precisely, for a specified selected address $u$ of length $n$,
the two densities with that selection imposed are

$$
1_{\{u\in G_n(a)\}}\frac{h(y_u)}{h(a)},\qquad
1_{\{u\in G_n(a)\}} e^{-V(u)}.
$$

Weight the ordinary marked identity by the corresponding prefix factor
and sum over addresses. An event in the full presampled past after
insertion depends only on the ordinary field and the first $n$ pairs.
The second measure has mass $q_n(a)$.

*Needs:* §1.2, §2.1; BranchingRandomWalks §3.4; Mathlib integration of measurable densities.

### 2.3 Reproduction on and off the spine

At height $x\ge0$ write $T_x(f)=\sum_i h(x+X_i(f))$.
Prove that under $Q_a$, conditionally on $\mathcal G_j$, the next
family has density $T_{S_j}/h(S_j)$ relative to $L$. Sum the slot
kernel of §2.1. This gives finiteness almost surely at each sampled
height, as $\mathbb E_L T_x=h(x)$.

For fixed pairs integrate out the ordinary field. In the next two
identities use the extended sums before conversion to real values. At any horizon $n$
with $C_n$ and valid selections, the conditional mean of $H_n(a)$ is
$h(S_n)$ plus the sum of $h(S_j+X_i(F_j))$ over $j<n$ and all
unselected occupied siblings $i\ne I_j$. For $U_n(a)$ replace the
terminal term by $e^{-S_n}$ and each sibling term at nonnegative height
$y$ by $e^{-y}q_{n-j-1}(y)$, zero otherwise. Prove both identities by
partitioning the generation at the first deviation from the spine.
The subfields at these disjoint addresses have ordinary product law.
Finite-horizon absolute continuity in §2.2 and Fubini give the real versions
for almost every sequence under $Q_a$ and under $B$ restricted to $C_n$.
In particular
the first mean is at most $h(S_n)+\sum_{j<n}T_{S_j}(F_j)$.
See [BM] Lemma 4.1.

*Needs:* §1.2, §§2.1–2.2; BranchingRandomWalks §1.2, §§3.3–3.4; Mathlib product integration and countable summation.

**Check.** At $n=1$ the first conditional mean is exactly $T_a(F_0)$.
Counting the selected child again as a sibling adds $h(S_1)$.

## Layer 3: Chen's criterion

### 3.1 A summable family bound

Let $A=Y+Z$. Prove $Y,Z$ finite almost surely and integrable under $L$
using the first tilted moment. Under (L) prove

$$
\mathbb E_{Q_a}\sum_{j\ge0}\min(1,e^{-S_j/4} A(F_j))<\infty,
\qquad
\lim_{a\to\infty}\mathbb E_{Q_a}\sum_{j\ge0}\min(1,e^{-S_j/4} A(F_j))=0 .
$$

Indeed $R(x)$ is comparable to $1+x$ on $[0,\infty)$, so

$$
T_x/h(x)\le C(Y+Z/(1+x)),\qquad T_x\le C e^{-x/2} A .
$$

By §2.3 it suffices to apply the conditioned walk occupation bound to the
nonincreasing function
$f(x)=C\,\mathbb E_L[(Y+Z/(1+x))\min(1,e^{-x/4}A)]$ on $x\ge0$.
Extend it constantly to the left. Prove $\int_0^\infty x f(x)\,dx<\infty$
by splitting the inner integral at $4\log^+ A$. The resulting bound is a
constant times the expectation of
$Y(1+(\log^+ A)^2)+Z(1+\log^+ A)$.
For the first term use $A\le 2\max(1,Y)^2$ when $Z\le Y^2$, and
$Y\le\sqrt Z$ otherwise, bounding $\sqrt Z(1+(\log^+(2Z))^2)$ by
$C(1+Z)$ in the latter case for $Z\ge1$. For $Z<1$ there, $A\le2$.
Interchange $Y,Z$ for the second term with a single logarithm.
This gives the bound used in [BM] (5.16)–(5.18) by direct integration.

*Needs:* §1.1, §§2.1–2.3; RandomWalksConditionedToStayPositive §1.3, §4.5; Mathlib Tonelli and elementary exponential integrals.

### 3.2 Large families when a moment fails

If (L) fails, prove $\limsup_j T_{S_j}(F_j)=+\infty$ almost surely
under each $Q_a$. Here is a route to the necessity in [C] §3.2 that
uses closed survival throughout.

Fix an integer $b\ge1$. Given the first $j$ pairs with height $x=S_j$,
the chance of $T_x(F_j)\ge b$ is
$\mathbb E_L[(T_x/h(x))1_{\{T_x\ge b\}}]$.
Write $Y_-(x)=\sum_{X_i<-x/2}e^{-X_i}$. The lower bound on $R$ gives

$$
T_x/h(x)\ge c\big(Y-Y_-(x)+Z/(1+x)\big).
$$

For the first term retain the steps at least $-x/2$, for the second
retain the positive steps, and halve the smaller constant. For a large
enough constant $K$, the conditional probability has each of the
following lower bounds with a sufficiently small $c>0$.

$$
c\big(\mathbb E[Y\,1_{\{Y\ge Kbe^x\}}]-2\mathbb E Y_-(x)\big),
\qquad
\frac{c}{1+x}\mathbb E[Z\,1_{\{Z\ge Kbe^x\}}].
$$

For the first, on $Y\ge 2Y_-(x)$ retain at least half the total, and
charge the complementary event to $2Y_-(x)$. For the second use
$T_x\ge c'e^{-x}Z$. All three functions before subtraction are
nonnegative, bounded and nonincreasing. The error has finite integral
against $x\,dx$ by the negative tilted second moment. By Tonelli the
two positive integrals diverge exactly when the corresponding moments
fail. For the second use $\int_0^r x/(1+x)\,dx=r-\log(1+r)$ with
$r=\log^+(Z/(Kb))$. The occupation test therefore gives divergence of
the conditional probability sum. Apply Lévy's conditional Borel–Cantelli
lemma with the event revealed at step $j+1$, and intersect over $b$.

*Needs:* §1.1, §§2.1–2.3, §3.1; RandomWalksConditionedToStayPositive §1.3, §4.5; Mathlib Tonelli and `ae_mem_limsup_atTop_iff`.

### 3.3 Mean preservation at a barrier

For every $a\ge0$ prove that $H_n(a)$ is uniformly integrable exactly
under (L). In that case prove convergence in $L^1$ and
$\mathbb E H_\infty(a)=h(a)$. Otherwise prove $H_\infty(a)=0$ almost surely.

Under (L), §3.1 gives almost sure summability of $T_{S_j}(F_j)$ under
$Q_a$. Only finitely many caps can be active and each family mass
is finite. The terminal term in §2.3 is bounded since $h$ is bounded.
Thus, given the pairs, the conditional means at all horizons are bounded
by one finite random variable. By conditional Markov and bounded
convergence the probabilities of $H_n(a)>K$ under the inserted law tend
to zero uniformly in $n$ as $K\to\infty$. By §2.2 these probabilities
are precisely the original weighted tails divided by $h(a)>0$.

If (L) fails, the whole next generation includes every surviving child of
the distinguished parent. Under the inserted law, $H_{j+1}(a)$ is at least
$T_{S_j}(F_j)$ almost surely. Finiteness of the generation sums transfers
at each finite horizon by the density identity. Thus the densities have
infinite upper limit under that law. Apply the density dichotomy on the
full field to conclude that their almost sure limit under $P$ has zero
mean. Compare [BK] Theorem 2.1 and [C] Theorem 3.1.

*Needs:* §§1.1–1.2, §§2.1–2.3, §§3.1–3.2; BranchingRandomWalks §1.2; KestenStigumAndCriticalBranching §1.2; Mathlib uniform integrability, Markov's inequality and dominated convergence.

### 3.4 Removing the barrier and identifying the zero event

Prove [C] Theorem 1.1 with the zero event on the original genealogy.
Under (L) prove the first-generation decomposition
$H_\infty(a)=\sum_i H_\infty^{(i)}(a+X_i)$ for each fixed $a\ge0$,
with independent subtree fields independent of the family. For the
passage to the limit Fatou gives the inequality with the sum on the
right at most the left side. Equality follows from the matching means
$h(a)$ by §3.3 and harmonicity. For random child starts use joint
measurability and integrate first in the fresh field.

Multiply by $e^a$ and let $a$ run through the nonnegative integers.
Each $e^a H_\infty(a)$ is almost surely nondecreasing along this sequence, since the finite-generation sums after multiplication
are increasing. By §§1.1 and 1.3 these variables eventually equal
$D_\infty/d$. Apply the same argument conditionally to every child with
the shifted sequence $a+X_i$. Use monotone convergence of the series to
prove the countable identity

$$
D_\infty=\sum_i e^{-X_i}D_\infty^{(i)} .
$$

Also $\mathbb E D_\infty=d\lim_{a\to\infty}R(a)=\infty$.
Consequently the zero probability is below one and the smoothing identity
makes it a fixed point of the offspring generating function. Extinction
implies a zero limit, so these events agree almost surely. If (L) fails,
apply §3.3 at integer starts and §1.3 to get $D_\infty=0$ almost surely.
The identity then holds by countability. This route to [BK] (5.2) only
takes limits of nonnegative series.

*Needs:* §§1.1–1.3, §3.3; BranchingRandomWalks §§1.1–1.2, §1.4; RandomWalksConditionedToStayPositive §1.3, §2.1; Mathlib Fatou's lemma and monotone convergence.

## Layer 4: Seneta–Heyde scaling

Assume (L) for the tail estimate of §4.2 and for §§4.3–4.4. Write $c_\sigma=\sqrt{2/(\pi\sigma^2)}$.

### 4.1 Changing the conditioning horizon

For fixed $a\ge0$ let $B_n=B(\cdot\mid C_n)$. If $F_n$ is uniformly
bounded, $\mathcal G_n$-measurable and converges $Q_a$-almost surely
to a measurable $G$, prove
$\mathbb E_{B_n}F_n\to\mathbb E_{Q_a}G$. This version of [BM] Lemma 5.1
retains the whole family in each pair.

On $\mathcal G_n$ the density of $B_n$ relative to $Q_a$ is
$R(a)/(q_n(a)R(S_n))$ on surviving paths. Its second moment is

$$
\frac{R(a)}{q_n(a)^2}\int_{[0,\infty)} \frac{K_n(a,dy)}{R(y)} .
$$

Prove that this is bounded uniformly in $n$ for each fixed $a$.
Below $\sqrt n$ use the unit-window bound for $K_n$ and cancel the
factor $1+y$ against the lower bound on $R$, obtaining $O_a(n^{-1})$
after summation. Above $\sqrt n$ use $q_n(a)=O_a(n^{-1/2})$.
Use the survival equivalent in the denominator, treating $n=0$ separately.
For fixed $k$, the density on $\mathcal G_k$ relative to $B$ is
$1_{C_k}q_{n-k}(S_k)/q_n(a)$ for $n\ge k$. This converges to the
density of §2.1 also in $L^1$ by equality of the masses and dominated
convergence on the pointwise minimum. Compare $F_n$ with $F_k$ under
$B_n$ by Cauchy–Schwarz and use bounded convergence in $L^2(Q_a)$,
first taking $n\to\infty$, then $k\to\infty$.

*Needs:* §2.1; RandomWalksConditionedToStayPositive §1.1, §1.3, §3.1, §4.1; Mathlib Cauchy–Schwarz and dominated convergence.

### 4.2 A tail first moment

For $a\ge0$ and $J_n(a)=\sqrt n\, U_n(a)$, prove
$\mathbb E U_n(a)=e^{-a}q_n(a)\le C h(a)/\sqrt{n+1}$ uniformly,
and $\mathbb E J_n(a)\to\theta h(a)$ at fixed $a$. These follow from
§1.2 and the survival theorem. Under (L), for every $\varepsilon>0$ prove

$$
\lim_{a\to\infty}\frac{1}{h(a)}
\limsup_{n\to\infty}\mathbb E[J_n(a)1_{\{J_n(a)\ge\varepsilon\}}]=0 .
$$

These are [BM] Propositions 3.1–3.2. By §2.2 the tail mean divided by $\mathbb E J_n(a)$ for $n>0$
is the probability of the tail after insertion using $B_n$.
Conditional Markov and §2.3 bound this probability by the $B_n$-mean of

$$
\min\left(1,\ \frac{\sqrt n\,e^{-S_n}}{\varepsilon}
 +\frac{C}{\varepsilon}\sum_{j<n}\sqrt{\frac n{n-j}}\,T_{S_j}(F_j)\right).
$$

Under $Q_a$ the terminal term tends to zero by logarithmic escape.
The sum over $j\le n/2$ tends to $\sum_{j\ge0}T_{S_j}(F_j)$ by
summability. For $n/2<j<n$ bound the sum by

$$
C\sup_{n/2<j<n}\sqrt n\,e^{-S_j/4}
\sum_{j\ge0}e^{-S_j/4} A(F_j).
$$

The supremum tends to zero by logarithmic escape. The series is almost
surely finite by §3.1, since finitely many capped terms can be restored.
Apply §4.1. The limiting expectation is bounded by a constant depending
on $\varepsilon,L$ times the expected sum of the **capped** costs in §3.1,
using subadditivity of $u\mapsto\min(1,u)$ on the half-line.
This tends to zero at high starts. Compare [BM] Lemmas 4.1–4.3 and
§5, claims a and b. Here the walk estimate handles the late times directly.

*Needs:* §1.2, §§2.1–2.3, §3.1, §4.1; RandomWalksConditionedToStayPositive §1.3, §3.1, §4.6; Mathlib Markov's inequality and dominated convergence.

### 4.3 Convergence in mean at a fixed barrier

For each $a\ge0$ prove $J_n(a)\to\theta H_\infty(a)$ in $L^1(P)$.
This intermediate conclusion uses the following truncation argument
after [BM] Proposition 3.2.

Fix $k$ and branch at $G_k(a)$. For $n>k$, write $J_n(a)$ as
$\sqrt{n/(n-k)}$ times a sum of conditionally independent copies of
$J_{n-k}(y_u)$ given $\mathcal F_k$. By §4.2 its conditional mean tends
in $L^1$ to $\theta H_k(a)$. For $n\ge2k$ dominate the sum of means
by $C H_k(a)$, including the case of countably many summands.

To bound deviations about this conditional mean, split each unscaled
summand $J_{n-k}(y_u)$ at $\varepsilon>0$. For the part below the
threshold, prove that the expected absolute centered sum is at most
$\sqrt{C\varepsilon h(a)}$ by adding conditional variances and applying
Cauchy–Schwarz. Indeed each second moment is at most $\varepsilon$ times
the first moment. Pass from finite sets of addresses by $L^1$ convergence
of the positive sums and their conditional means. For the remainder use
twice the sum of expected tail first moments. Write $r_\varepsilon(y)$
for their pointwise upper limit divided by $h(y)$ at $y\ge0$.
It is bounded, Borel and tends to zero at infinity. Reverse Fatou with
dominator $C 1_{\{u\in G_k(a)\}} h(y_u)$ on $P$ times counting measure,
of integral $C h(a)$, bounds the upper limit of the expected
tail sum by

$$
\mathbb E\sum_{u\in G_k(a)} h(y_u)r_\varepsilon(y_u)
   = h(a)\,\mathbb E_{Q_a} r_\varepsilon(S_k).
$$

Use §1.2 and the prefix density for the equality. The right side
vanishes as $k\to\infty$ by logarithmic escape and bounded convergence.
The factor $\sqrt{n/(n-k)}$ tends to one for fixed $k$. Take limits
in the order $n$, $k$, then $\varepsilon\downarrow0$, using §3.3 for
the convergence of $H_k(a)$ in mean.

*Needs:* §1.2, §2.1, §3.3, §4.2; BranchingRandomWalks §1.2; RandomWalksConditionedToStayPositive §4.6; Mathlib conditional expectation, independent second moments, Cauchy–Schwarz and Fatou's lemma.

### 4.4 Scaling without killing

Prove $\sqrt n W_n\to c_\sigma D_\infty$ in probability, both under $P$
and under $P$ conditioned on survival. For each integer $a\ge0$, on the
event that every particle stays at or above $-a$, one has
$e^a U_n(a)=W_n$ simultaneously almost surely and
$e^a\theta H_\infty(a)=c_\sigma D_\infty$. Bound the probability of a
deviation by the probability of leaving the barrier plus the deviation
probability from §4.3 with fixed multiplier $e^a$. Send $n$ to infinity,
then $a$ to infinity. Survival has positive probability. See [AS]
Theorem 1.1 and [BM] Theorem 1.1.

*Needs:* §§1.1–1.3, §3.4, §4.3; BranchingRandomWalks §1.4; Mathlib convergence in measure and conditional probability.

**Check.** The ladder-depth mean cancels since $\theta=d c_\sigma$.
Convergence in mean without killing would contradict
$\mathbb E[\sqrt n W_n]=\sqrt n$.

## Worked example

Take the family of twins in BranchingRandomWalks §4.2. With
$\ell=\log 2$, the pair is at $-\ell$ with probability $1/8$,
at $\ell$ with probability $1/2$, and otherwise absent.
The mean count is $5/4$. The negative and positive families contribute
$4/8$ and $1/2$ to the expected weight. Thus the tilted steps are
fair signs times $\ell$, $\sigma^2=\ell^2$, $d=\ell$ and
$R(x)=1+\lfloor x/\ell\rfloor$ for $x\ge0$. Both log moments are finite.

At $a=0$ only the positive family survives the first step. On that event
$U_1(0)=1$ and $H_1(0)=2$. Under $Q_0$ it is chosen with probability
one. Under $Q_\ell$ the negative family is chosen with probability
$1/4$, since its endpoint is exactly zero and $R(0)=1$.
The derivative $D_1$ takes values $-4\ell,\ell,0$ in the three cases,
whereas its limit is nonnegative. The scaling coefficient is
$\sqrt{2/\pi}/\ell$. This example tests multiplicities, killing at a
tie, and the difference between $\theta$ and $c_\sigma$.

## Scope and ownership

BranchingRandomWalks owns the original field, path identities, exponential
spine, additive martingale and speed. Here the critical parameter refers to
the exponential tilt of a supercritical tree. The renewal function, Doob
chain and integral test for its occupation sums belong to
RandomWalksConditionedToStayPositive. This roadmap supplies the coupling
of that chain to **whole families**, the criterion for derivative mass and
the two scalings. For a harmonic path weight normalized to one, our marked
law at a barrier is characterized by the fixed-address identity of §2.2
with weight $1_{\{u\in G_n(a)\}}e^{-V(u)}R(y_u)/R(a)$.
Thus any construction with this identity has the same joint law on fields
and slots, by determination on cylinders. Branching at stopping lines,
extreme positions beyond escape, and the almost sure upper fluctuations
of $\sqrt n W_n$ lie outside this scope.

### Prior Lean work

- [Random Trees in Lean v1.1.0, `ae_tendsto_criticalDaryDerivativeMartingale` and companions](https://github.com/igor-kortchemski/random-trees-lean/blob/099711584b85c3fbd80ed0601fe9f370fe074f5f/BGW/BranchingRandomWalk/CriticalDaryDerivativeMartingale.lean#L307-L326)
  proves convergence, positivity and failure of integrability for a
  fixed-arity shared-shift model. In its coordinates the signed sum uses
  $-V e^{\rho V}$. Using $-\rho V$ as position multiplies that sum by $\rho$.
- Wang Yiyang's BranchingProcess identifies a harmonic spine with a
  Markov path in [`treeKernel_statePath`](https://github.com/maix00/BranchingProcess/blob/3688735bb86ef3b5299c3dccae7bf5de68092db8/BranchProc/Probability/BranchingProcess/Spine/Tree/PathLaw.lean#L67-L76)
  and gives a sufficient spine series test in
  [`uniformIntegrable_totalWeight_of_spineSeries`](https://github.com/maix00/BranchingProcess/blob/3688735bb86ef3b5299c3dccae7bf5de68092db8/BranchProc/Probability/BranchingProcess/Spine/LocalBias/Density/UniformIntegrability.lean#L53-L63).
  Here the series is analyzed under the renewal bias of an actual
  displacement family, in both directions of the moment test.

## Exact supplier contracts

### From BranchingRandomWalks

- §§1.1–1.2 use §§1.1–1.2 and §§2.1–2.3 there. At any admissible
  tilt the weighted intensity of ancestral paths is the partial-sum law
  of independent tilted steps. At tilt one, (B) gives unit mass.
  Each nonempty generation has an attained minimum almost surely.
  The same full-field branching property supplies independent ordinary
  fields at deterministic depths in §§2.3, 3.4 and 4.3.
- §1.1 uses §3.1 and §§4.1–4.2 there. Square integrability gives the
  absolute tilted first moment. The mean log weight is zero, excluding
  uniform integrability and giving a zero limit almost surely.
- §§2.1–2.3 use §§3.3–3.4 there, specifically the pair law, insertion
  into an independent field, independence off the selected ray and
  the joint identity on the complete generation past.
- §3.3 uses §1.2 there for generation of the full σ-algebra.
  §§3.4 and 4.4 use §1.4 there for positive survival probability and
  uniqueness of the generating function fixed point below one.

### From RandomWalksConditionedToStayPositive

- §§1.1–1.3 and §2.1 use §§1.1, 1.3 and 2.1–2.2 there for the
  centered finite-variance law $\mu$. Use closed survival including ties,
  the killed kernels, positivity and linear growth of $R$ on $[0,\infty)$,
  its slope, harmonicity and the Doob prefix law from any $a\ge0$.
- §§3.1–3.2 and 3.4 use the same renewal bounds and harmonicity.
  §4.5 there supplies the occupation test at arbitrary starts, including
  the decay of the finite expectation at large starts.
- §§4.1–4.2 use §§1.1, 1.3 and 3.1 there for positive finite-horizon
  survival, $\sqrt n q_n(a)\to\theta R(a)$ and the uniform upper bound.
  §4.1 there gives the closed unit-window estimate
  $K_n(a,[r,r+1])\le C(1+a)(1+r)n^{-3/2}$ for $n\ge1$, $a,r\ge0$.
  §§4.2–4.3 use §4.6 there for eventual escape above $c\log n$ for all $c>0$.

### From KestenStigumAndCriticalBranching

§3.3 uses §1.2 there with first measure the inserted field law, second
measure $P$, generating filtration $\mathcal F_n$ and extended densities
from §2.2. Infinite upper limit almost surely for the first law implies
zero integral of the upper limit for the second.

### From Mathlib and Tau Ceti

Use product measures, `Measure.withDensity`, nonnegative sums, conditional
expectation and convergence of nonnegative martingales. For §2.1 use
`ProbabilityTheory.Kernel.trajMeasure` and the prefix recursion of
`TauCeti.Probability.markovChainLaw`. For §3.2 use
`MeasureTheory.ae_mem_limsup_atTop_iff`. The last layer uses conditional
probability on events of positive probability, second moments of finite
independent sums, `eLpNorm` at one and `TendstoInMeasure` on probability spaces.

## References

- [BK] J. D. Biggins and A. E. Kyprianou,
  [Measure change in multitype branching](https://warwick.ac.uk/fac/sci/statistics/staff/academic-research/kyprianou/BK2004.pdf),
  Adv. Appl. Probab. 36 (2004), Theorem 2.1, §5, Theorem 5.1 and §11.1.
- [C] X. Chen, [A necessary and sufficient condition for the non-trivial limit of the derivative martingale in a branching random walk](https://arxiv.org/abs/1402.5864v1),
  v1, (1.3)–(1.8), Theorem 1.1, (2.7)–(2.8), Proposition 2.6 and §3.
- [A] É. Aïdékon, [Convergence in law of the minimum of a branching random walk](https://arxiv.org/abs/1101.1810v6),
  v6, §5, (5.1), for the truncation.
- [AS] É. Aïdékon and Z. Shi, [The Seneta–Heyde scaling for the branching random walk](https://arxiv.org/abs/1102.0217v4),
  v4, Theorem 1.1, p. 4.
- [BM] P. Boutaud and P. Maillard, [A revisited proof of the Seneta-Heyde norming for branching random walks under optimal assumptions](https://arxiv.org/abs/1902.05330v3),
  v3, Theorem 1.1, Propositions 3.1–3.2, §§4–5.
