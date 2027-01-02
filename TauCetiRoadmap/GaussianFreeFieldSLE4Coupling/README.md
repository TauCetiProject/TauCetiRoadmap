# Roadmap: coupling the planar Gaussian free field and chordal SLE at four

**Summary.** Couple a planar Gaussian free field (GFF) on the unit
disk with chordal Schramm–Loewner evolution (SLE) of parameter four
from $-1$ to $1$. Give the field boundary values $-\pi/2$ on the
upper semicircle and $+\pi/2$ on the lower one, with unit coefficient
of the logarithmic covariance singularity.

Prove that there is a **unique joint law** with the following rule.
Stop the driving path at any almost surely finite stopping time in its
own filtration. Given that past, the field has harmonic mean with the
same two heights on the two sides of the growing curve, and covariance
given by the Green kernel of the remaining domain. The rule applies
to every smooth test compactly supported in the original disk,
including tests crossing the curve. Determine also the conditional
characteristic function given the entire driving path.

ChordalSchrammLoewnerEvolution supplies the flow, driver and simple
trace. ChordalSLEInteriorPoint gives survival of each fixed interior
point at four and the limiting sides. PlanarGaussianFreeField supplies
Green energy, distribution-valued realizations and smooth Dirichlet
bases. StochasticCalculus supplies continuous martingale calculus.
Layer 1 puts all observations on one fixed disk. Layer 2 shows how
loss of covariance exactly compensates the motion of the mean.
Layer 3 constructs consistent finite-horizon laws. Layer 4 obtains
one coupling for all stopping times and reads its terminal law.

## Conventions

- Use the disk $D=\{|z|<1\}$, planar area $dz$ and real tests
  $f\in C_c^\infty(D)$ (`DiskTest`). Write
  $c(z)=i(1+z)/(1-z)$ for the chart to $\mathbb H$.
  The half-plane driver $W=2B$ for standard Brownian motion $B$
  has law `sle 4`, denoted $P$. Use $\dot g_t=2/(g_t-W_t)$.
- On `Driver` use the raw natural filtration $\mathcal F_t$
  (`brownianFiltration`). Work in its usual augmentation for calculus.
  Stopping times take values in $[0,\infty]$. Use time zero to
  evaluate formulas on the exceptional event of infinite time.
- The sample space `Sample` is the product of `Driver` and the space
  of real distributions on $D$ with its evaluation σ-algebra.
  Its second coordinate $h$ is centered. The field with boundary
  values is $\Phi(f)=h(f)+\int_D f(z)(\pi/2-\arg c(z))\,dz$
  (`pairing`). Thus the sign on the disk is fixed by the image of
  $-i$ under $c$, which is $1$.
- Use [Suggested.lean](Suggested.lean) for the precise tests and laws.
  SS denotes Schramm and Sheffield in References. Their Green kernel
  has coefficient $1/(2\pi)$. Multiplying their field by $\sqrt{2\pi}$
  turns the positive boundary height $\sqrt{\pi/8}$ into $\pi/2$.

## Layer 1: observations on the disk

### 1.1 The slit chart and the Green kernel

For a continuous driver and $t\ge0$ put
$$
 U_t=\{z\in D:t<T_{c(z)}\},\qquad Z_t(z)=g_t(c(z))-W_t,\qquad
 \psi_t=c^{-1}\circ Z_t .
$$
Here $T$ is the half-plane lifetime. Prove that $U_t$ is bounded,
open and simply connected and that $\psi_t:U_t\to D$ is a conformal
bijection (`chart_spec`). Define
$$
 m_t(z)=\pi/2-\arg Z_t(z),\qquad
 G_t(z,w)=\log\frac{|Z_t(z)-\overline{Z_t(w)}|}{|Z_t(z)-Z_t(w)|}.
$$
Set `height` and `kernelAt` to zero when a required point is outside
$U_t$, and set the kernel to zero on the diagonal in area integrals.
Prove joint Borel measurability in driver, time and marks, continuity
on survival away from poles, and dependence only on the driver up
to $t$ by the flow theorem. For $W_0=0$ the initial height is the
one in the conventions.

Show that $m_t$ is bounded harmonic on $U_t$ with boundary values
$-\pi/2,+\pi/2$ on the negative and positive rays in the $Z_t$
coordinate. This specifies sides even where the two banks of the
slit meet in ordinary Euclidean coordinates. Show that $G_t$ is the
unit-log Green kernel on distinct surviving points by mapping $w$
to zero in the disk. Prove $0\le G_t\le G_s\le G_D$ for $s\le t$
off the diagonal by applying Schwarz's lemma to the domain inclusion
in pointed charts. Here $G_D$ is the initial disk kernel.

Under $P$ prove `slit_trace`. Almost surely there is an injective
half-plane trace $\gamma$ satisfying `IsTip` and, for all $t$,
$$
 D\setminus U_t=D\cap c^{-1}(\gamma[0,t]).
$$
Use the relative hull identity and $c^{-1}(0)=-1$, which the open
disk omits. Prove `full_area`.
For almost every driver, area-almost every point of the disk belongs
to **every** $U_t$ at finite time. Use fixed-mark survival at four,
Tonelli and intersection over integer times. This conclusion allows
the exceptional set of points to depend on the driver.

*Needs:* ChordalSchrammLoewnerEvolution §§1.1–1.2, 2.1–2.2, 5.1–5.2, ChordalSLEInteriorPoint §2.2, PlanarGaussianFreeField §1.3, Mathlib Schwarz lemma, harmonic functions and Tonelli.

**Check.** At time zero with $W_0=0$, $c(0)=i$ and $c(1/2)=3i$.
The height at zero is zero and $G_0(0,1/2)=\log 2$.

### 1.2 Signed densities reaching the boundary

Define `meanAt` and `formAt` by
$$
 M_t(f)=\int_D f(z)m_t(z)\,dz,\qquad
 Q_t(f,k)=\int_{D^2} f(z)k(w)G_t(z,w)\,dz\,dw .
$$
Prove linearity of $M_t$ and symmetric bilinearity of $Q_t$. Work
also with real $L^2(D)$ densities. The restricted density on $U_t$
is a bounded linear functional on Dirichlet tests by Poincaré
and zero extension. Its squared dual norm for the energy
$(2\pi)^{-1}\int|\nabla u|^2$ is $Q_t(f,f)$ by Green duality.
Absolute integrability follows by applying this to $|f|+|k|$ on
the disk. Prove, for a disk constant $C$,
$$
 |M_t(f)|\le (\pi/2)|D|^{1/2}\|f\|_2,\qquad
 0\le Q_t(f,f)\le Q_s(f,f)\le C\|f\|_2^2\quad(s\le t).
$$
For `form_bounds` take any representatives satisfying `MemLp` of
exponent two on the disk. Use inclusion of the Dirichlet unit balls by
zero extension. Pointwise kernel ordering alone would leave a gap
for signed $f$. Identify $M_0$ with `initial` for $W_0=0$, and $Q_0$
with the GFF covariance `dualCov` on disk densities (`start`).

Fix a smooth Dirichlet orthonormal basis $(e_j)$ of the disk.
Prove `transported`, with
$$
 a_j(t,f)=\int_{U_t} f(z)e_j(\psi_t(z))\,dz,\qquad
 Q_t(f,k)=\sum_j a_j(t,f)a_j(t,k).
$$
For each driver and time, $e_j\circ\psi_t$ extended by zero is a
Dirichlet basis on $U_t$. Apply Parseval to the charge defined by the
restricted density and polarize. For every fixed density show joint
Borel measurability and causality of all these integrals using Borel
representatives and §1.1. Their values are independent of density
representatives. The scalar formula for `amplitude` keeps the domain
of the basis fixed as the driver varies.

*Needs:* §1.1, PlanarGaussianFreeField §§1.1–1.2, 2.3, 3.2, Mathlib parameter integrals and polarization.

**Check.** If the slit runs through the support of $f$, the
restriction to $U_t$ can fail to be compactly supported there. It
still represents a charge of norm at most $\sqrt C\|f\|_2$.

## Layer 2: the compensated mean

### 2.1 The bracket is the lost Green energy

For any disk tests $f,k$ prove the martingale identities
(`mean_martingales`) for
$$
 M_t(f),\qquad M_t(f)M_t(k)+Q_t(f,k).
$$
Show also that these processes are bounded and have almost surely
continuous paths. Prove strong progressiveness of the covariance
loss in the raw filtration.
Deduce $\langle M(f),M(k)\rangle_t=Q_0(f,k)-Q_t(f,k)$.
Use the following steps from SS, Lemmas 2.4–2.6.

1. For a fixed $z$ apply Itô to $\log Z_t(z)$ on the upper branch.
   The drift from $2/Z_t$ cancels the Itô correction for $W=2B$,
   so $dm_t(z)=2\Im(1/Z_t(z))\,dB_t$. Localize on compact subsets
   of the half-plane. Each fixed point survives forever almost surely.
2. For distinct $z,w$ differentiate the two log moduli. The real
   driving terms cancel in each difference and
   $$
    \partial_t G_t(z,w)=-4\Im(1/Z_t(z))\Im(1/Z_t(w)).
   $$
   Thus $m_t(z)m_t(w)+G_t(z,w)$ is a local martingale, bounded
   in absolute value by $\pi^2/4+G_D(z,w)$. The bound depends on
   the pair and is integrable against $|f(z)k(w)|\,dz\,dw$.
3. Test the fixed-mark martingale identities on each past event and
   integrate by ordinary Fubini, discarding the area-null diagonal.
   Use `full_area` and dominated convergence for path continuity.
   For raw progressiveness on $[0,r]$ evaluate the jointly Borel
   formulas on the path held constant after $r$, which is measurable
   at $r$ by evaluation on a countable dense set. This also gives
   raw adaptation. The processes have the same
   martingale identities in the usual augmentation by the preceding
   calculation. On that space the increasing continuous compensator
   for the square is unique by §1.2 and bracket uniqueness. Polarize.

*Needs:* §§1.1–1.2, ChordalSLEInteriorPoint §2.2, StochasticCalculus §§0.2–0.4, 1.3, 2.4, 3.3–3.4, 4.1, 4.3, 5.1, Mathlib Fubini and dominated convergence.

**Check.** Starting at $z=0,w=1/2$ gives Brownian coefficients
$-2,-2/3$. The kernel derivative is $-4/3$, exactly the opposite
of their product.

### 2.2 The conditional characteristic function

For each test $f$ prove `characteristic_martingale` for
$$
 C_t(f)=\exp\{i M_t(f)-Q_t(f,f)/2\}.
$$
In the augmented filtration take the continuous local martingale
$M(f)$ and continuous finite-variation coordinate $Q(f,f)$, using
adapted continuous versions agreeing off one exceptional event for
this fixed test. Itô's formula on real and imaginary parts gives cancellation
between $-d\langle M(f)\rangle/2$ and $-dQ(f,f)/2$. The modulus is
at most one by positivity. Thus the local martingale is a martingale
and restricting its past events gives the raw assertion.

For every raw stopping time $\tau$ prove literal $\mathcal F_\tau$
measurability of $C_\tau(f)$ with the convention at infinity.
First $\tau$ is Borel by its sublevel events. The totalized value
is therefore Borel as well. On $\{\tau\le r\}$ evaluate the Borel
formula on the path held constant from $r$ on and the measurable
time $\tau\wedge r$. By §2.1 this proves the stopped measurability
criterion. Use the same argument for $M_\tau,Q_\tau$.
Almost sure path continuity alone would give a weaker version claim.

*Needs:* §§1.1–1.2, 2.1, StochasticCalculus §§0.4, 2.4, 5.1, Mathlib stopped σ-algebras and complex exponential.

## Layer 3: coupling on finite intervals

### 3.1 Realize one field for a given horizon

For $T\ge0$ construct a joint probability $J_T$ on `Sample`
with driver marginal $P$ and centered GFF second coordinate.
Require the following rule (`AtStop`) for every raw stopping time
$\tau\le T$ almost surely under $P$ and every disk test $f$:
$C_\tau(f)$ is $\mathcal F_\tau$-measurable and
$$
 \int_{\{W\in A\}}\exp(i\Phi(f))\,dJ_T
   = \int_A C_\tau(f)\,dP,\qquad A\in\mathcal F_\tau.
$$
This defines `Through T`. By taking all real linear combinations of
a finite list of tests one gets the joint conditional Gaussian law
with mean $M_\tau$ and covariance $Q_\tau$. The rule specifies a
conditional expectation for each test. It needs no common exceptional
set indexed by uncountably many stops or tests.

Prove `finite_horizon` by the following construction.

1. Sample the full driver and an independent zero-boundary GFF on
   the fixed disk. Use its independent standard normal Dirichlet
   coordinates $\xi_j$ in the basis of §1.2. For each $f\in L^2(D)$
   construct $Y_T(f)=\sum_j \xi_j a_j(T,f)$ in mean square on
   this product space. Independence gives the expected squared tail
   of the coefficients as the squared error. It tends to zero by
   Parseval and the deterministic bound $Q_0(f,f)$.
2. The map $f\mapsto Y_T(f)+M_T(f)-\operatorname{initial}(f)$ is
   linear into the product $L^2$ with bounded operator norm by §1.2.
   The last term is deterministic, equal to $M_0(f)$ when $W_0=0$.
   Apply `realize_distribution` to get a measurable random distribution
   realizing it almost surely for each test. This is the second
   coordinate $h$. Push forward together with $W$. This step keeps
   one distribution even when a test crosses the slit.
3. Given the full driver, the finite sum has characteristic function
   $\exp(-\sum_{j<n}a_j(T,f)^2/2)$. Integrate against driver events
   and pass to the limit by mean-square convergence on one side,
   bounded convergence on the other. The deterministic shift in
   $\Phi$ gives $C_T(f)$. For the marginal, take expectations and
   use §2.2 at time zero. After removing the initial shift the
   characteristic function is $\exp(-Q_0(f,f)/2)$. For all linear
   combinations this identifies the centered GFF finite-dimensional
   laws by §1.2, hence `IsGFF`.
4. For earlier stops and $A\in\mathcal F_\tau$, first restrict
   to $A\cap\{\tau\le T\}\in\mathcal F_T$. Round $\tau\wedge T$
   upwards on nested finite partitions of $[0,T]$. Intersect the
   event with each time cell and use the martingale identity there.
   These events are measurable at the right endpoints by the stopped
   σ-algebra criterion. Now use boundedness and almost sure continuity
   to recover the formula at $\tau$. Include zero as a separate atom.

*Needs:* §§1.2, 2.2, PlanarGaussianFreeField §§2.1–2.3, Mathlib product measures, Gaussian characteristic functions, bounded linear maps and completeness of $L^2$.

**Check.** At $T=0$, $\psi_0$ is the identity almost surely and
the series has coefficients $\int_D f e_j$. The second coordinate
has the unshifted disk GFF law and is independent of the full
driver in this particular construction.

### 3.2 Freeze the path and keep the field

Write $F_s(W,h)=(W_{\cdot\wedge s},h)$ (`freeze`). Prove
`consistency`. For any laws satisfying `Through` at horizons $s\le t$,
their images under $F_s$ coincide. Test the first coordinate against
arbitrary Borel events on the frozen path. They give events in
$\mathcal F_s$. Test finitely many field evaluations against arbitrary
real linear combinations, using the rule at deterministic $s$ and
removing the initial shift. Uniqueness of characteristic functions
for finite measures in Euclidean space gives equality on cylinders,
then on the product σ-algebra. This leaves the dependence between
the field and the driving increments after $s$ unspecified.

For a choice of laws $J_n$ at all integer horizons prove
`extend_windows`. There is a unique joint probability $J$ with
$(F_n)_*J=(F_n)_*J_n$ for every $n$. Use the following construction.

- Fix a disk basis and write $b(h)$ for the sequence of Dirichlet
  coordinates of $h$. Take a single measurable reconstruction $R$
  with $R(b(h))=h$ almost surely under the canonical disk GFF law.
  This works for every $J_n$ since all second marginals coincide.
- Use the Polish coordinate space
  `Driver × (ℕ → ℝ)`. For a finite nonempty set of integers with
  maximum $m$, take the joint law under $J_m$ of all requested
  pairs $(W_{\cdot\wedge n},b(h))$. Use the point mass for the
  empty product. The frozen consistency above proves projectivity.
  Take a projective limit on the countable product.
- Almost surely all sequences agree and each path is constant
  after its index and agrees with all later paths up to that index.
  These are countably many Borel conditions with probability one.
  Glue the paths on this event, using the path of index $\lceil t\rceil$
  at $t$, and set the path to zero off the event. Prove continuity
  from compatibility and measurability by rational evaluations.
  Apply $R$ to the sequence at index zero. Each frozen pair now has
  the required joint law by the reconstruction identity.
- For uniqueness, finite driver evaluations and any field cylinder
  are visible at some integer time. Use the generating π-system.

*Needs:* §3.1, PlanarGaussianFreeField §§2.1, 2.3, Mathlib uniqueness of characteristic functions, continuous paths, projective limits and measure extensionality.

## Layer 4: a single law on the whole path

### 4.1 Every almost surely finite stop

Prove `coupling`. There is a unique probability $J$ with first
marginal $P$, centered disk GFF second coordinate and `AtStop` at
every raw driver stopping time finite $P$-almost surely (`IsCoupling`).

Use §§3.1–3.2. Recover the driver law by finite-dimensional
distributions and the field law already at zero. For
$A\in\mathcal F_\tau$ put $A_n=A\cap\{\tau\le n\}$. This belongs
both to $\mathcal F_n$ and to $\mathcal F_{\tau\wedge n}$ by the
definition of the stopped σ-algebra. Each $\mathcal F_n$ event is
unchanged by freezing at $n$, as is seen on generating evaluations.
Thus the integral involving $\Phi$ on $A_n$ agrees with that under
$J_n$. Use its rule at $\tau\wedge n$ and pass to the limit as
$n\to\infty$ by bounded convergence. Conversely each coupling
satisfies `Through` at all finite horizons. Use §3.2 for uniqueness.

*Needs:* §§2.2, 3.1–3.2, Mathlib bounded convergence and stopped σ-algebras.

**Check.** `through_of_coupling` uses the almost sure upper bound
on a stop to supply finiteness. It does not impose a deterministic
bound on the stopping times in `IsCoupling`.

### 4.2 Conditioning on the full driver

Define $m_\infty(z)$ by the limsup of $m_n(z)$ at integer times
(`lastHeight`). Prove `height_limit`. Almost surely for area-almost
every $z$ the full time limit exists and equals $+\pi/2$ or $-\pi/2$.
Use the angular limits at four, survival and Tonelli. The convergence
event can be tested at rational times on eternal survival.

For each fixed $z\in D$ prove `fixed_sign`. The positive sign has
probability $1-\arg c(z)/\pi$ and is almost surely equivalent to
$\arg Z_t(z)\to0$ as $t\to\infty$. Prove its equivalence almost
surely to `passesLeft` at $c(z)$ for any choice of trace satisfying
`IsTip` almost surely.
Indeed the point survives at every time almost surely, so the
guarded angle of ChordalSLEInteriorPoint equals $\arg Z_t(z)$
and `before_top` gives the same time filter. Apply its `passage`
to the eventual side of the vertical continuation.

For every driver prove `terminal_cov`. The decreasing extended
kernels have full time limit $G_\infty=\inf_n G_n$ (`lastKernel`).
By §1.2, $Q_\infty(f,f)=\inf_n Q_n(f,f)$ (`lastForm`) is the full
time limit of the diagonal forms. Polarize with $f+k$ and $f-k$ to
get the mixed limit `lastCov`. Identify it with the integral against
$G_\infty$ by dominated convergence. Prove that every finite matrix
of these values is positive semidefinite by testing real linear
combinations and passing the nonnegative quadratic forms to the limit.

For any Borel driver event $A$ prove `terminal`,
$$
 \int_{\{W\in A\}}\exp(i\Phi(f))\,dJ
   = \int_A \exp\left(i\int_D f(z)m_\infty(z)\,dz
                  -Q_\infty(f,f)/2\right)\,dP .
$$
First take an event in a fixed finite past and use the rule at every
later integer time. Pass to the limit by bounded convergence. Extend
to all driver events by the monotone class theorem. This gives
conditional Gaussian laws for all finite families of tests.

*Needs:* §§1.1–1.2, 4.1, ChordalSLEInteriorPoint §§1.1, 2.1–2.3, 3.2, Mathlib Tonelli, positive semidefinite matrices, dominated convergence and monotone classes.

## Worked examples

- For the deterministic driver identically zero, $Z_t(0)=i\sqrt{1-4t}$
  until $1/4$. A smooth bump positive at zero crosses the slit at
  $t=1/4$ and its restriction then fails to be a test on $U_t$.
  Nevertheless the amplitudes and the Green form of §1.2 are defined.
  This is a deterministic check of the formulas.
- Let $\tau$ be the first time $|W|$ reaches $1$, capped at $2$.
  The event $A=\{W_\tau>0\}$ belongs to $\mathcal F_\tau$. For a
  test $f$ radial about zero, $\int f m_0=0$ by reflection. On
  $A$ the integral of $\sin h(f)$ is therefore the integral of
  $e^{-Q_\tau(f,f)/2}\sin M_\tau(f)$ against $P$ on the same event.
  This checks a nonconstant stop and the shift convention.
- At $z=-i/2$ one has $c(z)=(4+3i)/5$. The positive terminal height
  has probability $1-\arctan(3/4)/\pi$. Its expectation after
  including both signs is $\pi/2-\arctan(3/4)$, the initial height.
  These are values of the harmonic profile. The distribution $h$
  is only evaluated on tests.

## Scope and ownership

The joint-law result fixes the SLE marginal and uses stopping times
of the driver alone. At deterministic times its covariance agrees
with the Dirichlet projection onto the remaining domain. Applying
a deterministic-domain Markov property to a random slit would
require proof of precisely the conditional law at issue here.
The argument supplies that law by the compensated mean and the
construction on finite intervals.

Measurable recovery of the curve from the field, characterization
of an unknown driving process, decomposition into random terminal
components and convergence of discrete interfaces are separate
questions. In particular uniqueness of the joint law alone does
not imply recovery.

## Exact supplier contracts

### From ChordalSchrammLoewnerEvolution

Use [§§1.1–1.2](../ChordalSchrammLoewnerEvolution/README.md#11-survival-dependence-and-collision)
for lifetime, continuity on survival, nested domains and conformal
bijections. Sections 2.1–2.2 give causal maps and the Brownian
driver law. Sections 5.1–5.2 identify the slit with the simple
trace at four in the half-plane.

### From ChordalSLEInteriorPoint

Use §1.1 for `before_top` and §2.2 for `survives_four` at each fixed
point with positive imaginary part. Sections 2.1–2.3 give the two limiting angles and
the probability of angle zero at four. Section 3.2 identifies the
side with passage by the vertical continuation. These conclusions
use the same half-plane lifetime and law `sle 4`.

### From PlanarGaussianFreeField

Use [§§1.1–1.3](../PlanarGaussianFreeField/README.md#11-energy-and-linear-charges)
for Poincaré control, signed $L^2$ density duality and the pointed
disk formula. Sections 2.1–2.3 supply `realize_distribution` on a
bounded open set, uniqueness of the GFF law, a smooth basis and
`basis_expansion` including reconstruction almost surely. Section
3.2 transports bases along each fixed conformal bijection. The
measurability in the driver is proved in §1.2 here.

### From StochasticCalculus

Use [§§0.2–0.4](../StochasticCalculus/README.md) for augmentation,
versions and stopping, §1.3 for Brownian motion in a filtration,
§§2.4, 3.3–3.4 for localization and stochastic integrals, and
§§4.1, 4.3, 5.1 for brackets, covariation and Itô on open sets.
Use the continuous local martingale and finite-variation version
in §5.1 for the exponential in §2.2 here.

### From Mathlib

Use `MeasureTheory.IsStoppingTime.measurableSpace` and the measurable
set criterion for its events, `MeasureTheory.Measure.ext_of_charFun`
on real Euclidean spaces for finite measures and
`MeasureTheory.isProjectiveLimit_projectiveLimit` on the Polish
coordinate space of §3.2. No Polish structure on the full space of
distributions is required.

## References

- SS. Oded Schramm and Scott Sheffield,
  [*A contour line of the continuum Gaussian free field*, v1, §2.2](https://arxiv.org/pdf/1008.2447v1#page=15),
  Lemmas 2.4–2.7, pp. 15–19. Equations (2.2)–(2.6) give the
  point and integral identities. Lemma 2.7 constructs the field
  using terminal components. Sections 3–4 here instead use
  finite-horizon laws and consistency. Compare also §2.1,
  Propositions 2.1–2.3 on projections, and Theorem 1.3 on recovery.
- Leonardo Bonanno, `lean-formalizations`, revision
  `bd7b80b59a02339db6a885f3b9e4f8a2eed80922`,
  [`exists_isOptionalHullCoupling`](https://github.com/leobon12/lean-formalizations/blob/bd7b80b59a02339db6a885f3b9e4f8a2eed80922/InteractingSLE/Frozen/Spec/exists_isOptionalHullCoupling.lean#L28-L42)
  and [`IsOptionalHullCoupling`](https://github.com/leobon12/lean-formalizations/blob/bd7b80b59a02339db6a885f3b9e4f8a2eed80922/InteractingSLE/Frozen/Spec/IsOptionalHullCoupling.lean#L72-L80).
  Compare the stopped characteristic-function clause there for tests
  supported away from the hull. Here the law lives on the fixed disk
  distribution space and includes crossing tests at four.
