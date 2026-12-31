# Roadmap: Brownian loop occupation and Le Jan's isomorphism

**Summary.** How much time do all the loops in a Brownian loop soup spend
in a ball? In a bounded planar domain at positive intensity the raw answer
is infinite for every interior ball. Keep only durations between $1/(n+1)$
and $n+1$ and subtract the expected time. The resulting variables converge
in mean square. Construct this limit $X_\theta(f)$ on every bounded open
$D\subset\mathbb C$, for every bounded real Borel test $f$, at every
intensity $\theta\ge0$. Prove independence of the exhausting cutoffs and
compute the joint law through exponential moments.

Off the diagonal the kernel $q_D(x,y)$ on bounded opens is the mass of Brownian paths from $x$ to $y$ in
$D$, integrated over all positive durations with the heat density. In
the unit disk, for distinct interior points,
$$
 \pi q_D(x,y)=\log|1-\bar y x|-\log|x-y|.
$$
Take any centered Gaussian family $h$ indexed by the tests with covariance
kernel $\pi q_D$. Construct its Wick square by squaring cell averages,
subtracting their expectations and integrating against each test. Prove
Le Jan's isomorphism in the normalization of a field with unit logarithmic
singularity. At $\theta=1/2$,
$$
  (X_{1/2}(f))_f\ \stackrel{\rm law}=
  \left(\frac{1}{2\pi}\,{:h^2:}(f)\right)_f .
$$
Equality includes the joint law on every finite family of tests. The
soup and Gaussian field can live on different probability spaces.

PlanarBrownianLoopSoup supplies the physical clock, integrated bridges
and Poisson law. Tau Ceti supplies the Poisson integral formulas and
constructs Gaussian fields from a covariance. Layer 1 computes arc and loop moments and identifies the
kernel. Its positive formulas apply also on unbounded open sets. Layer 2
centers the soup, Layer 3 squares the field, and Layer 4 compares laws.

## Conventions

- Use the oriented loops, positive duration $T$ and measure $\Lambda_D$
  of [PlanarBrownianLoopSoup](../PlanarBrownianLoopSoup/README.md).
  The generator is $\Delta/2$, the area measure is ordinary Lebesgue
  measure, and the rooted density is $dx\,dt/(2\pi t^2)$. Keep direction
  when forgetting the starting time. Write $Q_D(x,y)$ for the integrated
  arc measure and $M_D(x,y)=Q_D(x,y)(\mathrm{all})$ in $[0,\infty]$.
  For a loop or arc $p$, put $A_f(p)=\int_0^{T(p)} f(p(s))\,ds$.
- Use [Suggested.lean](Suggested.lean) for proposed signatures. We import
  the loop roadmap's definitions to keep its actual measurable spaces.
  This README specifies the mathematics. Steps without a literature
  locator below give our proof routes.
- From §1.3 onward $D$ is bounded and open unless indicated. It may be disconnected or
  empty. Take `Test` to be bounded Borel functions $\mathbb C\to\mathbb R$.
  Integrals use only restrictions to $D$. Write
  $B_D(K;f,g)=\iint_{D^2}f(x)g(y)K(x,y)\,dx\,dy$ (`pairing`).
  Every random coordinate is measurable. Mean-square limits are
  representatives on the given space, unique almost surely for each test.
  Use the evaluation σ-algebra for laws indexed by all tests.

## Layer 1: Marked paths and the potential kernel

### 1.1 Positive moments on every open set

Let $D$ be open, $x,y\in D$ and $g_1,\ldots,g_n$ nonnegative Borel
functions with values in $[0,\infty]$. Use `arcTime` for $A_g$ on arcs,
`occupation` for loops. Prove measurability and insensitivity to the two
endpoints of the time integral. Define `chainMass` for a list of marks by
$$
 C_{x,y}([])=M_D(x,y),\qquad
 C_{x,y}(g::L)=\int_D M_D(x,z)g(z)C_{z,y}(L)\,dz .
$$
Prove joint measurability in the endpoints and the chain identity
$$
 \int \prod_{i=1}^n A_{g_i}(p)\,Q_D(x,y)(dp)
   =\sum_{\sigma\in S_n} C_{x,y}([g_{\sigma(1)},\ldots,g_{\sigma(n)}])
$$
(`arc_moments`). Prove the loop identity for one distinguished mark $u$
of the same kind (`loop_moments`)
$$
 \int A_u(\ell)\prod_{i=1}^n A_{g_i}(\ell)\,\Lambda_D(d\ell)
 =\int_D u(x)\sum_{\sigma\in S_n}
 C_{x,x}([g_{\sigma(1)},\ldots,g_{\sigma(n)}])\,dx .
$$
Use extended nonnegative integrals throughout, including $0\cdot\infty=0$.
Allow $n=0$, repeated tests and coincident endpoints.

Expand the product on the time cube. Discard its null diagonals and
partition by the order of the labels. On one simplex cut at the first
mark using `bridge_split`. Both pieces must stay in $D$. Integrate the
mark position, replace total time and cut time by the two durations
with Jacobian one, and shift the remaining times by the cut time.
Induction yields the chain in this order. Use finite duration windows
for the kernels and Tonelli, then monotone convergence. For loops
move the distinguished mark to the root by `mark_root`. The resulting
path is a closed arc, so apply the arc identity with $y=x$.

*Needs:* PlanarBrownianLoopSoup §§1.1, 2.1, 2.3. Mathlib Tonelli, finite products and change of variables.

**Checks.** With two labels on an arc the two orders give two terms,
even for identical tests. With two labels in total on a loop there is
one order after the root, giving PlanarBrownianLoopSoup §3.1 with loop
test one. No reversal factor occurs.

### 1.2 Pointwise bridge masses

Use `q` for the real representative $q_D=M_D.\mathrm{toReal}$.
Prove $M_D(x,x)=\infty$ for $x\in D$, hence $q_D(x,x)=0$
(`mass_diagonal`). A bridge from $x$ back to $x$ stays in any fixed
interior ball about $x$ with probability tending to one as its duration
decreases to zero, by scaling and boundedness of each continuous noise
path. The remaining density $1/(2\pi t)$ has divergent integral.

Write $H$ for the open upper half-plane and $p_t$ for the free heat
kernel. For every $t>0$ and $x,y\in H$ prove
$$
 \mathrm{weighted}(t,x,y)(\mathrm{stays}(H))
   =p_t(x,y)-p_t(x,\bar y)
$$
(`halfPlane_weight`). Reflect the imaginary increments after first
hitting zero. Apply Brownian restart at the minimum of this hitting
time and $t$. Symmetry of the new increments and independence of the
real coordinate preserve the law. This involution exchanges paths
reaching the line and ending above it with paths ending below it. Use the fixed-time
bridge disintegration for almost every endpoint at each fixed $x,t$.
The conditional survival probability depends only on the terminal
height, and coupling by the same bridge makes it nondecreasing there.
Thus its almost everywhere value $1-\exp(-2\Im x\Im y/t)$ holds at
every positive height by squeezing between nearby heights.

In Lean `heat` takes values in $[0,\infty]$. Its two finite
values are in decreasing order since $|x-y|<|x-\bar y|$, so truncated
subtraction agrees with the real difference. For $x\ne y$ integrate
this equality to give (`heat_halfPlane`)
$$
 M_H(x,y)=\frac1\pi\log\frac{|x-\bar y|}{|x-y|}.
$$
Indeed, for $a=|x-y|^2/2<b=|x-\bar y|^2/2$, expand
$e^{-a/t}-e^{-b/t}=\int_a^b e^{-r/t}\,dr/t$. Tonelli and substitution
in the inner time integral give $\log(b/a)/(2\pi)$.

For every biholomorphic $\phi:D\to V$ take total masses in `Q_transport`
to obtain $M_D(x,y)=M_V(\phi x,\phi y)$ for **every** interior pair.
In particular, transport first from the disk by $z\mapsto i(1+z)/(1-z)$.
Taking the ratio in the half-plane formula cancels the denominators.
Prove finiteness off the diagonal and $\pi q_{\mathbb D}(x,y)=G(x,y)$
(`heat_disk`), with $G$ given by the display in the summary and set
to zero on the diagonal as a real representative (`diskGreen`).
Use $2\pi$ times Tau Ceti's unit disk Green kernel off the diagonal.
Expand the two Newtonian kernels to check the logarithms (`disk_formula`).
Then for any Riemann map $\phi:D\to\mathbb D$ prove
$\pi q_D(x,y)=G(\phi x,\phi y)$ off the diagonal (`heat_mapped`).
This covers every simply connected proper open plane domain. In a
chain these real formulas apply away from consecutive coincidences.
The positive formulas retain the raw masses everywhere.

*Needs:* PlanarBrownianLoopSoup §§2.1, 3.2. StochasticCalculus §§1.3–1.4, 6.1. Tau Ceti Brownian restart. Tau Ceti Cayley and Riemann maps and planar Green kernel. Mathlib Tonelli.

**Check.** At $i,2i$ in $H$ the mass is $\log(3)/\pi$. The inverse
Cayley coordinates are $0,1/3$, giving the same number.

### 1.3 Duration and signed occupation on bounded sets

Prove that some $c>0$ satisfies (`duration_bound`)
$$
 \int T^2 e^{cT}\,d\Lambda_D<\infty .
$$
Up to time one the square cancels the inverse square in the rooted
measure. For $t>1$, retain only survival until $t/2$. Integrating the
second half of the bridge costs at most
$\sup_y p_{t/2}(y,x)/p_t(x,x)=2$ relative to Brownian motion. The
survival probability through $k$ whole units is at most $(1-p)^k$,
where $p>0$ is the probability of a unit-time displacement larger than
a bound for the diameter of $D$. Use independent increments and choose
$c$ small enough to preserve this geometric decay at half time.

Deduce measurability and finite mass of $E_n=\{1/(n+1)\le T\le n+1\}$
(`window`). Construct signed $A_f$ by positive and negative parts
(`timeIn`). Prove measurability, linearity, $|A_f|\le\|f\|_\infty T$
using a pointwise supremum, and square integrability (`timeIn_bounds`).
For every ball $U\subseteq D$ of positive radius, prove (`truncated_ball`)
$\int\min(1,A_{1_U})\,d\Lambda_D=\infty$. Restrict the root to the
concentric half-ball and use the small-time survival bound from §1.2
uniformly there. Durations less than one contribute $t$ on survival.
This last divergence statement applies even on unbounded open sets.

*Needs:* §1.2. PlanarBrownianLoopSoup §§1.1, 2.1–2.2. StochasticCalculus §§1.3–1.4. Tau Ceti stopped bridge density.

### 1.4 Two marks and square integrability

Prove symmetry of $M_D$ by reversing the bridge. Its centered noise has
the same Gaussian covariance under time reversal. For distinct interior
points $M_D$ is finite by comparison with an enclosing disk, using
§1.2 and inclusion of the containment events. Apply the two-mark
formula with both tests one. The left side is the integral of $T^2$.
The right side is the integral of $M_D(x,y)^2$ over $D^2$. Thus the
mass is finite almost everywhere and $q_D\in L^2(D^2)$ (`bridge_mass`).
Prove for any tests $f,g$ (`two_times`)
$$
 \int A_f A_g\,d\Lambda_D=B_D(q_D^2;f,g).
$$
Apply the same identity to the four sign choices. The estimate just
proved controls each term and licenses conversion to real integrals.

*Needs:* §§1.2–1.3. PlanarBrownianLoopSoup §§2.1, 3.1. Tau Ceti unit bridge reversal.

### 1.5 Cycles of every length

For $m\ge2$ write $C_m(K,f)$ for
$$
 \int_{D^m}\prod_{i=1}^m f(x_i)K(x_i,x_{i+1})\,dx_1\cdots dx_m,
 \qquad x_{m+1}=x_1 .
$$
The Lean argument $k$ of `cycleInt` means $m=k+2$. Prove integrability
and the identity (`cycle_moment`)
$$
 \int A_f^m\,d\Lambda_D=(m-1)!\,C_m(q_D,f).
$$
First take $|f|$ in §1.1. The left side is finite by §1.3. Each pair
of consecutive coordinates has product area law up to the mass of
the remaining factors, so the exceptional sets in §1.4 can be
removed. Expand signs by multilinearity. Fixing one of the $m$ labels
leaves exactly $(m-1)!$ orders.

*Needs:* §§1.1, 1.3–1.4. Mathlib product integration.

**Check.** At order three the multiplier is two, from the two
possible orders of the last two marks.

## Layer 2: The compensated soup

### 2.1 Construction, cutoff independence and covariance

Take a Poisson random measure $N$ of intensity $\theta\Lambda_D$ with
$\theta\ge0$. Prove that for $\theta>0$ almost surely every interior
ball of positive radius has infinite total occupation (`raw_diverges`). Apply the
Poisson integrability dichotomy to §1.3 and use a countable base of
balls and monotonicity.

For a measurable set $E$ of finite loop mass form (`centered`)
$$
 X_E(f)=\int_E A_f\,dN-\theta\int_E A_f\,d\Lambda_D .
$$
Each integral exists almost surely by Cauchy–Schwarz and Campbell's
formula. Prove measurability and square integrability and show
$$
 \mathbb E X_E(f)=0,\quad
 \mathbb E[X_E(f)X_F(g)]=\theta\int_{E\cap F}A_f A_g\,d\Lambda_D .
$$
Apply the Poisson covariance identity to the two truncated integrands.
For the same test the squared distance between the variables is
$\theta\int_{E\triangle F} A_f^2\,d\Lambda_D$. Deduce convergence
in $L^2$ along the windows $E_n$ of §1.3 (`occupation_exists`).
Select measurable representatives $X_\theta(f)$ on this same
probability space (`IsOccupationField`). For every increasing sequence
of measurable finite-mass sets covering up to a $\Lambda_D$-null set,
prove the same limit (`occupation_exhaustion`) by dominated convergence
of the squared distances. Prove uniqueness per test and linearity in
$L^2$ by passing the finite identities to the limit. Prove
(`occupation_covariance`)
$$
 \mathbb E X_\theta(f)=0,\qquad
 \operatorname{Cov}(X_\theta(f),X_\theta(g))=\theta B_D(q_D^2;f,g).
$$
Changing a test on an area-null set in $D$ gives the same limit almost surely.

*Needs:* §§1.3–1.4. PlanarBrownianLoopSoup §4.1.
Tau Ceti Poisson integrability dichotomy, Campbell formula and covariance. Mathlib completeness of $L^2$.

**Checks.** At intensity zero each coordinate vanishes almost surely.
For $E\subset F$
the centered sum on $F\setminus E$ is orthogonal to the one on $E$,
including for different tests. The diameter cutoffs of
PlanarBrownianLoopSoup §4.1 give the same limit as duration cutoffs.

### 2.2 The exponential moments of occupation

For each test prove finiteness of the moment generating function near
zero and the absolutely convergent expansion (`occupation_cgf`)
$$
 \log\mathbb E e^{tX_\theta(f)}
 =\theta\int(e^{tA_f}-1-tA_f)\,d\Lambda_D
 =\theta\sum_{m\ge2}\frac{t^m}{m} C_m(q_D,f).
$$
On $E_n$ the truncated integrand is bounded with support of finite
mass. Apply the finite-window Poisson exponential formula and subtract
the mean. For $2|t|\|f\|_\infty<c$, the remainders for both $t$ and
$2t$ are bounded by a constant times $T^2e^{cT}$ by the exponential
series starting at degree two. Hence the exponentials at $t$ have
bounded second moments. Use convergence in probability and uniform
integrability for the expectations, then absolute convergence under
the integral and §1.5 for the series. In particular the cumulant of
order $m\ge2$ is $\theta(m-1)!\,C_m(q_D,f)$ by power series differentiation.

*Needs:* §§1.3, 1.5, 2.1. Tau Ceti finite-window Poisson exponential moments. Mathlib uniform integrability and power series.

## Layer 3: Integrated Gaussian squares

### 3.1 Existence of the Gaussian test family

Put $K=\pi q_D$. Require a centered jointly Gaussian family $h(f)$,
with measurable coordinates and covariance $B_D(K;f,g)$ (`IsTestField`).
Prove that the matrix of this pairing on all tests is positive
semidefinite (`pairing_posSemidef`), then construct the coordinate
law (`testField_exists`). For any realization prove linearity into
$L^2$, invariance under area-almost everywhere equality on $D$ and
$$
 \mathbb E h(f)^2\le\|K\|_{L^2(D^2)}\|f\|_{L^2(D)}^2 .
$$
Indeed, the variance of a linear relation is zero by bilinearity,
and the bound follows from Cauchy–Schwarz.

For positivity let $p^D_t(x,y)$ be the mass of `weighted` at time
$t>0$ restricted to arcs staying in $D$. Prove measurability and
symmetry by bridge reversal and use `bridge_split` at $t/2$ to write
$$
 p^D_t(x,y)=\int_D p^D_{t/2}(x,z)p^D_{t/2}(y,z)\,dz .
$$
The quadratic form of this kernel is the integral of a square.
Integrate in time and multiply by $\pi$. All signed exchanges follow
from the same calculation with $|f|$ and integrability of $q_D$ on
$D^2$. Apply this to every finite linear combination of tests.
For a subset of the bounded tests dense in $L^2(D)$ (`DenseTests`),
extend any centered Gaussian family with this covariance on that
subset to all bounded tests on the same space (`testField_extend_of_dense`).
For an approximating sequence, apply the quadratic bound to the
difference of its **test functions**. The resulting bound controls the
variance of the difference of the two random variables by bilinearity
of the given covariance, even if the subset is not closed under
subtraction. Prove independence of the sequence, agreement almost
surely at each old coordinate and joint Gaussianity by convergence
of the characteristic functions of finite linear combinations.

*Needs:* §1.4. PlanarBrownianLoopSoup §2.1. Tau Ceti Gaussian fields with prescribed covariance. Mathlib completeness of $L^2$ and characteristic functions.

### 3.2 A partition-independent Wick square

A shrinking sequence consists of finite families $\mathcal P_n$ of
pairwise disjoint Borel cells of positive area in $D$ covering up to a
null set, with every cell diameter eventually at most $\varepsilon$
for each $\varepsilon>0$ (`Shrinking`). Prove existence by intersecting
half-open dyadic squares with $D$ and discarding zero-area cells
(`shrinking_exists`). The empty family works for empty $D$.

Set $h_A=h(1_A)/|A|$ for each cell. Form (`cellSquare`)
$$
 W_{\mathcal P}(f)=
 \sum_{A\in\mathcal P}\left(\int_A f(x)\,dx\right)
 \left(h_A^2-\mathbb E h_A^2\right).
$$
Prove that on the given Gaussian space there exists one family $W(f)$
of measurable representatives to which these sums converge in $L^2$
along every shrinking sequence (`IsWickSquare`, `wick_exists`).
This defines $:h^2:(f)$. Prove uniqueness per test, linearity into
$L^2$, invariance under area-almost everywhere equality and
(`wick_covariance`)
$$
 \mathbb E W(f)=0,\qquad
 \operatorname{Cov}(W(f),W(g))=2B_D(K^2;f,g).
$$

For two partitions let $K_{\mathcal P,\mathcal R}$ equal the average
of $K$ on each rectangle $A\times B$ and zero on the omitted set.
Prove the mixed covariance formula for the two sums, replacing $K$
in the last display by $K_{\mathcal P,\mathcal R}$. Indeed the average
is $\mathbb E[h_A h_B]$ and the covariance of the two squared variables
is twice its square, also in the degenerate Gaussian case. Rectangle
averaging contracts $L^2$ by Jensen. It converges in $L^2$ to the
identity as both meshes shrink, by density of continuous compactly
supported functions for restricted product area and uniform continuity
on the bounded closure. No refinement assumption is needed. The
squares converge in $L^1$ by Cauchy–Schwarz. The mixed covariance
therefore gives both the Cauchy property and independence of the
chosen partitions.

*Needs:* §3.1. Tau Ceti mixed Gaussian moments. Mathlib $L^2$ density and completeness.

**Check.** For the constant test one, a single cell of area $a$ contributes
$(h(1_A)^2-\mathbb E h(1_A)^2)/a$. Averaging the square of the integral
without first dividing the field by $a$ would give an extra factor $a^2$.

### 3.3 The exponential moments of the square

Prove finiteness near zero and the absolutely convergent expansion
(`wick_cgf`)
$$
 \log\mathbb E e^{tW(f)/(2\pi)}
  =\frac12\sum_{m\ge2}\frac{t^m}{m}C_m(q_D,f).
$$
Establish the following estimates and finite calculations as part of
the proof.

- For $m\ge2$ the absolute integral of a cycle with successive edge
  kernels $L_i\in L^2(D^2)$ and vertex weights $f$ is at most
  $\|f\|_\infty^m\prod_i\|L_i\|_2$. Absorb one weight into each edge.
  Integrating out a vertex composes two kernels with $L^2$ norm at
  most the product of their $L^2$ norms by Cauchy–Schwarz and Tonelli.
  Finish on two edges by Cauchy–Schwarz and use telescoping to deduce
  continuity in the kernels.
- In a fixed partition let $V_{AB}=\mathbb E[h_Ah_B]/\pi$ and let $F$
  be diagonal with entries $\int_A f$. Write $R=V^{1/2}FV^{1/2}$.
  The vector of averages divided by $\sqrt\pi$ has the law of
  $V^{1/2}Z$ for independent standard normal coordinates $Z$, by
  Gaussian covariance uniqueness. Orthogonal diagonalization therefore
  gives $W_{\mathcal P}(f)/(2\pi)$ the law of
  $\frac12\sum_j\lambda_j(Z_j^2-1)$ for the real eigenvalues of $R$,
  without inverting $V$. This also covers zero eigenvalues and empty sums.
- Prove $\sum_j\lambda_j^m=\operatorname{tr}((FV)^m)
  =C_m(K_{\mathcal P,\mathcal P}/\pi,f)$ by trace cyclicity and
  expanding over the cells. In particular $\sum_j\lambda_j^2\le
  (\|f\|_\infty\|q_D\|_2)^2=:b^2$ uniformly in the partition.
  For $2|t|b<1$ use the one-degree chi-squared transform to sum
  $\frac12[-t\lambda_j-\log(1-t\lambda_j)]$ over $j$. Its series
  starts at degree two. The bound by $b^m$ on $\sum_j|\lambda_j|^m$
  follows from the second moment bound for the eigenvalues.
- At $t$ and $2t$ the resulting log transforms are uniformly bounded.
  Pass to the limit on the left using convergence in probability and
  uniform integrability. On the right use the cycle continuity estimate,
  rectangle approximation and the convergent geometric majorant.
  When $b=0$ the finite forms vanish almost surely and the limit does too.

*Needs:* §§1.5, 3.1–3.2. Tau Ceti Gaussian squares, chi-squared moments and Gaussian covariance uniqueness. Mathlib spectral theorem for real symmetric matrices, scalar logarithm series and uniform integrability.

**Check.** For a single eigenvalue $\lambda$, the variance of the
normalized centered form is $\lambda^2/2$ and its third cumulant
is $\lambda^3$. Changing the sign of the test reverses the third
cumulant.

## Layer 4: The isomorphism

### 4.1 Equality of laws

At $\theta=1/2$ prove (`leJan`)
$$
 (X_{1/2}(f))_{f\in\mathrm{Test}}\stackrel{\rm law}=
 (W(f)/(2\pi))_{f\in\mathrm{Test}} .
$$
The series of §§2.2 and 3.3 agree on a neighborhood of zero for
each fixed test. Exponentiate and apply uniqueness from a moment
generating function near zero to the two image probabilities (`one_test`). A
finite pointwise sum $g=\sum_i a_i f_i$ defines a bounded Borel
test (`combination`). Bound it by the sum of $|a_i|$ times the
individual bounds. Prove `projections` by passing the linear identities
for the finite soup windows and partition sums to their mean-square
limits. Each projection is almost surely the coordinate of $g$,
so the vector characteristic functions agree. Conclude by characteristic function
uniqueness and the generating cylinder sets. This yields Le Jan's
renormalized occupation identity (LJ, Theorem 26 and Corollary 27,
with one field) by finite matrices and cyclic integrals.

*Needs:* §§2.1–2.2, 3.2–3.3. Tau Ceti local moment determinacy. Mathlib characteristic functions and product σ-algebras.

### 4.2 The unit disk and the factor of π

For every centered Gaussian test family with covariance $B_{\mathbb D}(G;f,g)$,
construct its square by §3.2 and prove the full coordinate identity
(`leJan_disk_all`). Project it onto every finite family of tests
(`leJan_disk`). The two real kernels in §1.2 agree on the entire disk
product, including the diagonal where both are zero. Use this identity
inside the area integrals. The coordinate process of §3.1 realizes this
covariance.

For the zero-boundary Gaussian free field with unit logarithmic
singularity, start with smooth real tests compactly supported in the
disk (`smoothTests`). Tau Ceti's `TestFunction.exists_seq_tendsto_eLpNorm_sub`
gives the density in $L^2(\mathbb D)$ required by §3.1. The approximants
are continuous with compact support, hence bounded and Borel as required
by `Test`. Use `testField_extend_of_dense` to extend the field in mean
square to all bounded Borel tests on the original probability space,
then form its square by §3.2.

*Needs:* §§1.2, 3.1–3.2, 4.1. Tau Ceti density of test functions in $L^2$ on open sets.

**Check.** On the soup side the covariance is $B_{\mathbb D}(G^2;f,g)/(2\pi^2)$.
On the field side the multiplier is $2/(2\pi)^2$. Replacing $1/(2\pi)$
by $1/2$ multiplies the covariance by $\pi^2$.

## Scope and ownership

The occupation identities with marked times and the pointwise kernels
apply before any boundedness hypothesis. In particular they let a
boundary restriction calculation compare cyclic products in two slit
domains, without subtracting diagonal Green masses. The remaining layers
concern finite-area integrals on bounded open sets, with uniform exit
estimates from boundedness.

PlanarBrownianLoopSoup owns loop construction, the one- and two-mark
decompositions, transport and the underlying soup law. This roadmap
owns the higher moment formulas, centering, integrated squares and
identity of laws. Its Gaussian input consists of actual random variables
on tests. A distributional construction of the planar field, field
decomposition and circle averages belong to
[PlanarGaussianFreeField](../PlanarGaussianFreeField/README.md).
On the disk, its `green_disk` (§1.2) agrees with `diskGreen` off
the diagonal. Its `test_cov` (§2.1) therefore gives exactly the
smooth-test covariance used in §4.2 here.
The construction of `IsTestField` in §3.1 applies on arbitrary
bounded open sets without a distribution-valued realization.
The isonormal powers in WienerChaosAndMalliavinCalculus §1.2 concern one
Gaussian variable at a time. Here the object is the limit of integrals
of centered squares. Cluster signs and cluster boundaries are outside the scope.

## Exact supplier contracts

### From PlanarBrownianLoopSoup

Use [§1.1](../PlanarBrownianLoopSoup/README.md#11-roots-and-oriented-loops)
for the quotient, `atTime`, `occupation` and `duration`. Use §§2.1–2.3
for `weighted`, `Q`, endpoint laws, the fixed-time split, `Λ`, support,
σ-finiteness and `mark_root`. Use §3.1 (`two_marks`) at loop test one
and §3.2 (`Q_transport`) for every interior pair. Section 4.1 gives
`intensity`, existence and finite-mass cutoffs at every multiplier. Use multiplier
one for the exhaustion under $\Lambda_D$.

### Brownian paths

For [StochasticCalculus §§1.3–1.4](../StochasticCalculus/README.md#13-filtered-laws)
use the Tau Ceti results `isFilteredPreBrownianReal_natural` and
`map_prodMk_eq_compProd_brownianBridgeKernel` in
`ProbabilityTheory.IsPreBrownianReal`. PlanarBrownianLoopSoup §2.1
uses two independent copies for the fixed-time disintegration.
For restart in StochasticCalculus §6.1, apply
`TauCeti.IsLevyProcessInLaw.of_isPreBrownianReal` and `strongMarkov`
to the continuous imaginary coordinate in its natural filtration.
Derive the reflected endpoint law in §1.2 here. The maximum law in
StochasticCalculus §6.2 alone would give only a marginal.
Use `TauCeti.IsBrownianBridge.map_stopAt_eq_withDensity` at time
$1/2$ in unit time for §1.3. The density is at most $\sqrt2$ per
coordinate. Use `TauCeti.IsBrownianBridge.comp_symm` for §1.4.

### Poisson integral formulas

The Poisson formulas of [ShotNoiseAndCampbellTheorem §§1.4–1.7](../ShotNoiseAndCampbellTheorem/README.md#14-integrability)
are available directly in Tau Ceti. For the exponential moment in §2.2
we only use the bounded finite-window case described in its §1.5.

### From Tau Ceti

- Use `TauCeti.bijOn_I_mul_one_add_div_one_sub_ball` for the Cayley
  bijection and `TauCeti.exists_bijOn_ball_differentiableOn_invFunOn`
  on proper simply connected open sets. Use `TauCeti.planarGreenKernel_comm`,
  `TauCeti.planarGreenKernel_def` and `TauCeti.planarNewtonianKernel_def`
  for the factor $2\pi$ in the unit disk.
- For §4.2 use [`TestFunction.exists_seq_tendsto_eLpNorm_sub`](https://github.com/TauCetiProject/TauCeti/blob/cfcbe3fbcc2f79cbc65825f61a23f7f969c61212/TauCeti/Analysis/Distribution/TestFunction/Lp.lean#L503)
  with ambient Lebesgue area on $\mathbb C$, open set $\mathbb D$, real
  values, $p=2$ and smoothness order `⊤`. The norm uses area restricted
  to the disk. Taking a term with error below each positive tolerance
  gives `DenseTests` for `smoothTests`.
- The concrete Poisson API under `TauCeti.Probability.IsPoissonRandomMeasure`
  includes `isProbabilityMeasure`, `ae_lintegral_eq_top` for divergence,
  `ae_integrable`, `integrable_integral`, `integral_integral`,
  `memLp_two_integral`, `covariance_integral`, `integrable_exp_mul_integral`
  and `mgf_integral`. The last two take a pointwise bound and finite
  intensity of the support.
- Use `TauCeti.exists_isGaussianProcess_coord` for a positive semidefinite
  test covariance and `TauCeti.map_eq_of_isGaussianProcess` for Gaussian
  law uniqueness with measurable coordinates.
  `ProbabilityTheory.HasGaussianLaw.covariance_sub_sq_sub_sq` and
  `memLp_sq` give the finite square estimates.
  `TauCeti.Probability.gaussianReal_map_sq` and `mgf_id_chiSquaredMeasure`
  give $\mathbb E e^{sZ^2}=(1-2s)^{-1/2}$ for $s<1/2$ and standard
  normal $Z$. Use `TauCeti.Measure.ext_of_mgf` for laws agreeing in
  exponential moments on a neighborhood of zero.

### From Mathlib

Use `Measure.pi`, Tonelli, Fubini, dominated convergence, finite
permutations, `MemLp`, `eLpNorm` and completeness of `Lp`. Use the
density of continuous compactly supported functions for finite Radon
measures in §3.2. Use `IsGaussianProcess`, `covariance`,
`Matrix.PosSemidef`, matrix square roots, orthogonal diagonalization,
`integrableExpSet`, `cgf` and `Measure.ext_of_charFun`.

## References

- **LJ.** Yves Le Jan, [*Markov loops and renormalization*, arXiv:0802.2478v3](https://arxiv.org/pdf/0802.2478v3#page=38),
  §9, pp. 36–39, Theorem 26 and Corollary 27. The source uses a regularized
  determinant for the compensated transform and a sum of independent
  Gaussian squares at half-integer intensities. Here the comparison
  uses power series, one field, and arbitrary shrinking cell partitions.
  For the Wick square, the two Gaussian pairings in §3.2 give the
  covariance kernel $2K^2$ for a field with kernel $K$, correcting
  the exponent and factor on p. 36. Two corrections apply just before
  Theorem 26 (p. 38). The variance includes the intensity factor
  $\theta$ (§2.1). For nonnegative $f$ the log Laplace transform uses
  $+\theta\int(e^{-A_f}+A_f-1)\,d\Lambda_D$, with the sign in §2.2.
- **ALS.** Juhan Aru, Titus Lupu and Avelio Sepúlveda,
  [*The first passage sets of the 2D Gaussian free field: convergence and isomorphisms*, arXiv:1805.09204v1](https://arxiv.org/pdf/1805.09204v1#page=15),
  pp. 12–15, especially Proposition 3.7. Their planar clock uses generator
  $\Delta$ and their Gaussian covariance matches its occupation kernel.
  By the generator in §3.4 (p. 12), duration $t$ there corresponds to
  $2t$ for our generator $\Delta/2$, correcting the time change in
  footnote 2 on p. 13. With covariance $q_D$ the coefficient of
  the Wick square is $1/2$. Rescaling the field by $\sqrt\pi$ gives §4.2.
- For comparison, the Lean development of Le Jan's *Loop clusters on
  complete graphs* uses a Green matrix on a finite state space
  ([`Papers.arxiv_2504_16976.greenMatrix_def`](https://github.com/google-deepmind/formal-papers-2025/blob/2b76adaaed316373e74e4d8467083fc1f8d8b6c7/arxiv/2504.16976/Papers/arxiv_2504_16976/LoopMeasure.lean#L120)).
  This specification treats continuous planar paths.
