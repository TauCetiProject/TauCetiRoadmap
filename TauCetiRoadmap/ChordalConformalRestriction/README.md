# Roadmap: chordal conformal restriction

**Summary.** Grow a chordal Schramm–Loewner curve $\gamma$ from zero
to infinity in the upper half-plane $\mathbb H$. Remove a bounded
half-plane hull $K$ away from zero, and let $\Phi$ map the remaining
domain onto $\mathbb H$ with $\Phi(z)=z+O(1/z)$ at infinity.
For $\mathrm{SLE}_{8/3}$ prove
$$
 \mathbb P(\gamma\cap K=\varnothing)=\Phi'(0)^{5/8}.
$$
Given avoidance, applying $\Phi-\Phi(0)$ and using half-plane capacity
time again restores the original curve law.

For $0<\kappa\le8/3$ draw an independent Brownian loop soup of
multiplier $\lambda$ and put
$$
 b=\frac{6-\kappa}{2\kappa},\qquad
 \lambda=\frac{(8-3\kappa)(6-\kappa)}{4\kappa}.
$$
Require the curve to avoid $K$ and **no single loop to meet both**
$K$ and the curve. Prove that this event has probability $\Phi'(0)^b$
and that the same change of space and time restores the
$\mathrm{SLE}_\kappa$ law of the curve under this conditioning.
At $\kappa=2$, both $b$ and $\lambda$ are one. At $8/3$ the soup is empty.

Layer 1 constructs removal maps of general hulls. Layer 2 computes
the change of time and driving coordinate. Layer 3 counts loops that
meet two sets, using interior Brownian bridges. Layer 4 proves the
change of probability measure up to and including the terminal event.
Layer 5 derives both restriction laws. The curve and soup constructions
come from ChordalSchrammLoewnerEvolution and PlanarBrownianLoopSoup.
The first two sections of PlanarLoopSoupIsomorphism
supply the occupation moments and half-plane kernel. A curve can meet
a loop while the loop spends zero time on it. We first use moments
to count visits to open sets, then shrink those sets to the obstacle.

## Conventions

- Use the chordal roadmap's `halfPlane`, `Driver`, `g`, `hull`, `IsTip`
  and `sle`. Its clock has expansion $g_t(z)=z+2t/z+O(|z|^{-2})$.
  Under `sle` the driver is $W=\sqrt\kappa B$. Work at each fixed
  parameter, with the usual augmentation for stochastic calculus.
  The phrase “to infinity” names the target of the chordal chain.
- Use the oriented loops modulo starting time, with physical duration,
  of the soup roadmap. The generator is $\Delta/2$ and the bridge
  density for loops is $d^2z\,dt/(2\pi t^2)$. The multiplier acts on
  that measure. At multiplier zero the intensity is zero even on sets
  of infinite loop mass.
- Integrals of real random variables use completed versions when needed.
  Laws on the continuous path spaces use their Borel structures.
  All statements about analytic functions outside their specified sets
  concern only the indicated local extensions.
- [Suggested.lean](Suggested.lean) gives proposed signatures. BN, LSW,
  L and LM refer to the sources at the end.

## Layer 1: removing an obstacle

### 1.1 Free boundary intervals and normalization

A hull (`IsHull`) is a compact $K$ equal to the closure of
$K\cap\mathbb H$ for which $D=\mathbb H\setminus K$ is simply
connected. It is `Admissible` when $0\notin K$. Include the empty
hull. Construct the conformal bijection $G_K:D\to\mathbb H$ with
$$
 G_K(z)=z+a(K)/z+O(|z|^{-2}).
$$
Prove its uniqueness, the inverse expansion with $-a(K)$, and
analytic, injective reflection through every open real interval
missing $K$, with strictly positive derivative there. Prove continuity
and agreement of the inverse through the image intervals. The
interfaces `Removes`, `dataFor`, `removeHull` and `capacity` specify
these data. The choice of an ambient representative off the domain
and free real germs carries no information.

Here is a route for rough hulls (BN §§3.1–3.3). Double the source
through just one free interval, using its conjugate below. Prove
simple connectivity by taking a strip with a continuous positive
half-width less than its distance to the ends and
to the obstacle. The strip retracts to the interval. Its upper
and lower halves are contractible. Glue it to each simply connected
side along the corresponding half. Normalize a disk map at a point
of the interval with positive real derivative. Uniqueness gives
conjugation symmetry, so the upper side maps onto the upper half-disk.
Map that half-disk onto $\mathbb H$ by a fractional linear map to
a quadrant followed by squaring. This chart continues through the
interval and has nonzero derivative there.

Use this construction in the coordinate $-1/z$ at infinity. Send
the boundary image of zero to infinity and fix slope one and constant
term zero by real affine normalization of the Laurent expansion.
At another free interval compare charts by a half-plane automorphism.
There can be no pole there, since the normalized inverse tends to
infinity at infinity. The automorphism formula also gives uniqueness
under the normalization. Glue the reflected maps, using conjugation
on the entire lower copy of $D$.

Prove the height estimates
$\Im G_K^{-1}(z)\ge\Im z$ and $\Im G_K(w)\le\Im w$ for $z\in\mathbb H$,
$w\in D$, by applying Schwarz–Pick to the inverse with second point
$iy$ and sending $y$ to infinity. In particular $a(K)\ge0$
(`removal`). Show $G_\varnothing=\mathrm{id}$ on $\mathbb H$.
Under $z\mapsto x+rz$ with $x$ real and $r>0$ the map conjugates
and capacity scales by $r^2$.

*Needs:* Tau Ceti two-set van Kampen criterion, normalized Riemann maps, uniqueness up to disk automorphisms, Cayley maps and Schwarz–Pick, Mathlib homotopy, analytic continuation and Laurent expansions.

### 1.2 Composition, boundary distortion and convergence

For $K\subseteq L$ hulls put $B=\overline{G_K((L\setminus K)\cap\mathbb H)}$.
Prove $B$ is a hull, $G_L=G_B\circ G_K$ on the common domain and
$a(L)=a(K)+a(B)$ (`add_capacity`). Boundedness follows from
the inverse expansion. Use the homeomorphism on the remaining
open set to identify its image complement. Prove the same formula
for two disjoint hulls whenever their union is a hull.

Use the Schwarzian $Sf=f'''/f'-\tfrac32(f''/f')^2$ and prove
$0<G_K'(x)\le1$, $SG_K(x)\le0$ at every free real point
(`at_mark`). The upper bound follows from the heights. For
$f=G_K^{-1}$ expand $y|f'(u+iy)|\le\Im f(u+iy)$ to third order
at $u=G_K(x)$ to get $Sf(u)\ge0$. Use the Schwarzian chain rule.
The prototype's `schwarz` takes the real part of the scalar formula
in ConformalMappingPartII §2.1 to avoid importing its unrelated
uniformization targets. Check equality at these real germs.

For $K$ in the closed disk of radius $r$ about a real $x$, expand
$G_K(z)-z=\sum_{j\ge1}a_j/(z-x)^j$ by reflection. On the semicircle
of radius $R>r$, the sine coefficients of $\Im(z-G_K(z))$ are
$a_j/R^j$. The height estimates and
$|\sin(j\theta)|\le j\sin\theta$ give
$$
 0\le a_1=a(K)\le R^2,\qquad |a_j|\le j\,a_1 R^{j-1}.
$$
Deduce that only the empty hull has zero capacity. For hulls
shrinking to $x$ deduce $G_K(z)-z=a(K)/(z-x)+o(a(K))$
uniformly on compact sets off $x$.

Prove continuity of capacity and locally uniform convergence of maps
and all derivatives on the common interior and free reflected
neighborhoods when nonempty hulls converge in Hausdorff distance to
a hull. Apply Montel on compact exhaustions after mapping the target
to a disk. Apply it also to inverses. The exterior bounds give
normalization and exclude constant limits (use the local inverse
near infinity uniformly, by Rouché on large circles). An inverse
limit omits **every** $z\in K\cap\mathbb H$. Otherwise take omitted
points $z_n\in K_n$ tending to $z$ and apply Rouché on a small circle
around a preimage of $z$. This includes slits of empty interior. Pass to both compositions. On reflected
disks the exponentials $\exp(iG_K)$ are locally bounded above and
away from zero by the height estimates. Recover derivatives by
logarithmic differentiation and recover values using an interior
anchor. The shrinking estimate covers vanishing initial slits.

*Needs:* §1.1, ConformalMappingPartII §§2.1–2.2, Tau Ceti infinitesimal Schwarz–Pick, Montel and Rouché, Mathlib sine orthogonality and Cauchy estimates.

## Layer 2: changing the domain of a chain

### 2.1 Removal in either order

A `Slit` is a continuous injective path $\gamma$ from zero in
$\overline{\mathbb H}$ with all positive-time points interior.
Assume a continuous driver $W$ has this tip, with relative
hull $\gamma(0,t]$ at every time (`Driven`). The time-zero tip limit gives
$W_0=\gamma(0)=0$ since $g_0$ is the identity. Use a fixed admissible
$K$ and write $\Phi=G_K$, $\phi=\Phi-\Phi(0)$ (`chart`).
Let $\tau$ be first contact with $K$, with value infinity if
there is none. For $t<\tau$ (`Safe`) set
$$
 A_t=\overline{g_t(K\cap\mathbb H)},\quad h_t=G_{A_t},\quad
 J_t=\overline{\phi(\gamma(0,t])},\quad s(t)=a(J_t)/2.
$$
Here `moved`, `h` and `clock` include the real boundary images.
In particular $J_0$ is empty. The deterministic real survival
criterion applies since the closure of each finite slit meets the
real line only at zero. Thus $g_t$ extends across the real part
of $K$. Its maximal ODE flow on $\mathbb C$ gives those real
values. Continuity on $K$ and $\overline{K\cap\mathbb H}=K$ imply
$A_t=g_t(K)$, compact and avoiding $W_t$. Using the closure in
`moved` makes the construction depend only on interior values.

Prove that a finite slit with its base is a hull. For connectedness
use the reflected arc and folding argument in the chordal roadmap
§5.2. For simple connectivity, the lower closed half-plane together
with the slit is connected and unbounded. It lies in the unbounded
component of the complement of any compact subset of the remaining
domain. In particular every component of the complement of the
remaining domain itself is unbounded. Apply the filled-hull criterion.
Repeat this argument for the
image slit. Deduce by $\Phi$ and $g_t$ that the union of the
obstacle with the original closed slit and the image obstacle $A_t$
are hulls. On their common domain prove (`removal_order`)
$$
 G_{J_t}(\phi(z))=h_t(g_t(z))-\Phi(0),\qquad
 2s(t)+a(K)=2t+a(A_t).
$$
Use §1.2 and the chordal normalization. This proves the lower clock
bound $s(t)\ge t-a(K)/2$. Prove continuity of all
these maps with time before contact, including the reflected jets
of $h_t$ near $W_t$, by continuous dependence on the compact
surviving obstacle and §1.2.

*Needs:* §§1.1–1.2, ChordalSchrammLoewnerEvolution §§1.1–1.4, 5.2, Tau Ceti filled-hull criterion.

### 2.2 Capacity speed and driving coordinate

Prove $s'(t)=d_t^2$ for $d_t=h_t'(W_t)$ (`clock_deriv`), with a
right derivative at zero. Hence $0<s'\le1$ and $s(t)\le t$,
completing `clock_bounds`. For fixed $z$ in the evolving domain prove
$$
 \partial_t h_t(z)=\frac{2d_t^2}{h_t(z)-h_t(W_t)}
                       -\frac{2h_t'(z)}{z-W_t}.
$$
The singularity at the driver is removable. These are fixed-space
derivatives, also on a small reflected disk. In particular if
$e_t=h_t''(W_t)$ and $j_t=h_t'''(W_t)$ the partial time derivatives
of $h_t,h_t'$ evaluated there (`moving_jets`) are $-3e_t$ and
$e_t^2/(2d_t)-4j_t/3$.

Here is a way to prove the small-increment assertion in LSW (5.1).
Let $B$ be the closed increment removed after $g_t$ over
$[t,t+\delta]$, and $C=h_t(B)$. The restart rectangle shows
$B$ shrinks to $W_t$. The image shrinks to $h_t(W_t)$.
Its capacity is $2(s(t+\delta)-s(t))$. On a fixed small circle
about $W_t$ use $h_{t+\delta}\circ G_B=G_C\circ h_t$ and §1.2 to get
$$
 h_{t+\delta}(z)-h_t(z)=
 \frac{a(C)}{h_t(z)-h_t(W_t)}
 -\frac{2\delta h_t'(z)}{z-W_t}+o(a(C)+\delta).
$$
On every lower half-disk here and below evaluate the explicit
reflection $z\mapsto\overline{h_u(\bar z)}$ of an upper map $h_u$.
It agrees with the free real germs by uniqueness. Off those germs
the ambient representative need not agree. The left side is
holomorphic throughout the disk for all small $\delta$. Integrating gives $0=a(C)/d_t-2\delta d_t+o(a(C)+\delta)$,
hence the speed. Use the same expansion on interior compacts and
Cauchy's formula inside the circle. Continuous right derivatives
give the differentiability assertions.

Differentiate the composition from §2.1. In time $s(t)$ the image
driver is $h_t(W_t)-\Phi(0)$ (`image_driver`). On each safe interval
extend this driver constantly afterwards. ODE uniqueness puts the
complement of the image slit inside its survival domain. The common
map is onto $\mathbb H$ on the former and injective on the latter,
so these domains coincide. When the image driver also has a simple
generating trace the initial arcs agree at all times and hence the
tips agree, by injectivity.

*Needs:* §§1.2, 2.1, ChordalSchrammLoewnerEvolution §§1.1–1.3, Mathlib complex circle integrals and real calculus.

### 2.3 Measurable clocks and paths

On global avoidance the clock is a strictly increasing bijection of
$[0,\infty)$ by the two bounds, and its inverse is continuous. Prove
there is a Borel map $F$ of continuous paths such that
$F(\gamma)(s(t))=\phi(\gamma(t))$ on every such driven slit
(`Reparametrizes`, `image_path`). Prove the stopped version too,
extended constantly after the final image time, determined by the
original stopped path. A measurable choice need only agree where
specified. No limit of the original path at infinity is assumed.

Use compact-open paths (`Path`). On safe slit segments the image
compact set varies continuously with the segment at positive times.
At zero use the shrinking estimate. For evaluations of the time
inverse take infima over rational times and use continuous evaluation
at that inverse. For the stopped version include the final time in
the search and cap the target time at the final clock. Assemble from
rational evaluations by the Borel inverse of the evaluation embedding.
For a continuous observable on a metric subspace with Polish target,
obtain a Borel version on the ambient space by extending preimages
of countable basic open sets, selecting approximations of precision
$2^{-n}$ and defaulting where the sequence fails to converge. This
also gives joint Borel versions of the precontact jets as functions
of time and stopped driver, by compact survival and §1.2.
Treat $K=\varnothing$ directly.

*Needs:* §§1.2, 2.1–2.2, ChordalSchrammLoewnerEvolution §§1.1, 2.1, Mathlib compact-open topology and standard Borel spaces.

## Layer 3: loops meeting both the obstacle and the growing slit

### 3.1 With two interior endpoints

For sets $K,L$ let `joins` be the loops whose compact trace meets
each. Prove measurability for compact sets and for a fixed compact
$K$ and the whole range of a variable continuous path
(`measurable_joins`), including the loop mass as a function of
the path. Use the Hausdorff compact trace and integer time horizons.
A meeting at any finite curve time counts. Taking the closure of the
infinite range could add spurious meetings.

Fix a driven slit through $T<\tau$. Write $D_s=\mathbb H\setminus
\gamma[0,s]$, $f_s=g_s-W_s$, $F_s=f_s^{-1}$. On distinct interior
marks put $G_s(z,w)=Q_{D_s}(z,w)(1)$, the mass of timed arcs, and
$p_s(z)=-\Im(1/f_s(z))$ (`potential`, `pole`). Prove
$$
 G_s(z,w)=\frac{1}{\pi}\log
 \left|\frac{g_s(z)-\overline{g_s(w)}}{g_s(z)-g_s(w)}\right|,
 \qquad -\partial_s G_s(z,w)=\frac4\pi p_s(z)p_s(w).
$$
Here `domain W s` is the surviving part of $\mathbb H$ by definition.
Both marks are interior. Use PlanarLoopSoupIsomorphism §§1.1–1.2
in the proof of this layer. Its `UpperHalfPlane.upperHalfPlaneSet`
and the curve roadmap's `halfPlane` both mean $\{z:0<\Im z\}$.
Take total masses in `Q_transport` using `transport_measurable`. Apply
the half-plane bridge formula at the two distinct images. Differentiate the
two differences using the uncentered maps (`potential_deriv`).

For nonempty $K$ take a bounded open neighborhood $U$ of $K$ with
$U\cap\mathbb H\subset D_T$ and $0<r<q<\rho$ such that
$|f_s(z)|>\rho$ throughout $U\cap\overline{\mathbb H}$ for $s\le T$.
This follows from compact survival and separation from the pole,
including the real points. On $(0,\pi)$ put $d\nu_a(\theta)=
\sin\theta\,d\theta/a$. Construct the finite kernel on timed arcs (`bridgeMixture`)
$$
 C_s=\frac4\pi\int Q_{D_s}
   (F_s(r e^{i\theta}),F_s(q e^{i\psi}))\,d\nu_r(\theta)\,d\nu_q(\psi).
$$
Use the jointly continuous inverse and restrict the fixed
half-plane bridge kernel by the jointly Borel containment condition.
Prove $C_s(1)=2/q^2$ (`mixture_mass`). Indeed for $|f_s(w)|>r$ the integral of
$G_s(F_s(r e^{i\theta}),w)$ against $\nu_r$ is $p_s(w)$.
This first sine coefficient follows by expanding the half-plane
logarithms. Integrate once more with $f_s(w)=qe^{i\psi}$.

*Needs:* §§2.1–2.2, ChordalSchrammLoewnerEvolution §§1.1–1.2, 2.1, PlanarBrownianLoopSoup §§1.1–1.2, 2.1, 2.2, 3.2, PlanarLoopSoupIsomorphism §1.2, Mathlib power series and parameter integrals.

### 3.2 The first intersection in curve time

Prove the finite-time identity (`loop_interaction`, LM (25))
$$
 \Lambda_{\mathbb H}(\mathrm{joins}(K,\gamma[0,T]))
 =L_T,\qquad
 L_T=-\frac13\int_0^T S h_s(W_s)\,ds
$$
(`interaction`). Subtraction gives the mass of loops meeting $K$
whose first intersection in **curve time** lies in $(a,b]$,
$0\le a\le b\le T$. For $T=0$ or $K=\varnothing$ check the identity
directly. The following proof uses only interior arc measures.

1. For open $B\subseteq U\cap\mathbb H$ write $X$ for time spent
   in $B$ along a loop or arc. For each integer $n\ge2$ the loop
   integral of $X^n$ in $D_s$ equals $(n-1)!$ times the integral of
   $\prod_{i=1}^n G_s(z_i,z_{i+1})$ over $B^n$, $z_{n+1}=z_1$.
   Distinctness holds off product-area null sets. The integral is
   finite by $G_s\le G_0$, the arithmetic-geometric mean inequality
   on the $n$ factors and local integrability of powers of the
   logarithm on bounded sets.
2. Subtract the cycles at $0,T$ by loop restriction. Differentiate
   pointwise off the diagonals, integrate in time and apply Tonelli
   to the nonnegative terms. Cyclic rotation identifies all $n$ cuts.
   Thus the integral of $X^n$ among half-plane loops hitting the slit is
   $$
    \frac{4n!}{\pi}\int_0^T\!\int_{B^n}
    p_s(z_1)\Big(\prod_{i<n}G_s(z_i,z_{i+1})\Big)p_s(z_n)
    \,d\mathbf z\,ds
    =\int_0^T C_s(X^n)\,ds .
   $$
   Use the ordered arc formula and the two separate first sine
   integrals for the equality on the right. Bound both sides by
   $4n!T|B|M^{n-1}/(\pi\rho^2)$ where
   $M=1+\sup_{z\in B}\int_B G_0(z,w)\,dw<\infty$ for nonempty $B$.
3. On each side weight by $X^2$ and push forward by $X$.
   These finite measures on the real line have all moments equal
   and a common positive exponential moment by the bound. The shift
   from $n$ to $n+2$ costs only a quadratic factor in the exponential
   series. Apply finite-measure moment determinacy. Integrate $1_{x>0}/x^2$ (zero at zero) to obtain equality
   of the unweighted hit masses. Visiting an open set is equivalent
   to positive occupation for positive durations. Shrink open distance
   collars of $K$ inside $U$, intersected with $\mathbb H$. Compact
   traces give actual hits of $K$ in the limit. The first mass is
   bounded by $2T/q^2$, justifying continuity from above even when
   $K$ is a thin slit.
4. Evaluate $C_s(\text{hit }K)$ (`mixture_hit`). Write $H(u)=h_s(W_s+u)$,
   $u=re^{i\theta}$, $v=qe^{i\psi}$. By arc restriction and transport
   the integrand before angular averaging is
   $G_0(u,v)-G_0(H(u),H(v))$. Reflection gives a univalent extension
   of $H$ to the disk of radius $\rho$. The inner sine integral is
   $$
    \Im\left(\frac{H'(0)}{H(v)-H(0)}-\frac1v\right).
   $$
   Indeed a harmonic function on the upper disk vanishing on the
   diameter has sine integral $\pi/2$ times its inward normal derivative
   at zero, by odd reflection. Both poles lie outside the inner
   disk in the source coordinate. The bracket has a removable
   singularity with constant $-H''(0)/(2H'(0))$ and linear coefficient
   $-SH(0)/6$. The outer sine integral extracts $\pi/2$ times that
   coefficient. Multiply by $4/\pi$ to obtain $-S h_s(W_s)/3$.
   Integrate in $s$. This argument identifies the stated hit mass
   without identifying laws of entire rooted loops with laws of arcs.

*Needs:* §§1.2, 2.1, 3.1, PlanarBrownianLoopSoup §§2.2, 3.2, PlanarLoopSoupIsomorphism §§1.1–1.2, Tau Ceti moment determinacy with exponential bounds, Mathlib Tonelli and power series.

**Check.** At time zero take the vertical slit $[1,1+i]$. Near zero
$h_0(x)=1-\sqrt{(1-x)^2+1}$. Thus $h_0''/h_0'=-1/2$ and
$h_0'''/h_0'=-3/4$ at zero. The initial loop mass rate is
$-S h_0(0)/3=3/8$ for every $0<r<q<1$. The total bridge mass
$2/q^2$ varies with $q$.

### 3.3 Poisson avoidance

Take $0<\kappa\le8/3$ and the `multiplier` $\lambda$ of the summary.
For each path let $m$ be the mass of joining loops for the
**intensity** $\lambda\Lambda_{\mathbb H}$, using $0\cdot\infty=0$.
Set
$$
 Z(\gamma)=1_{\{\gamma\cap K=\varnothing\}}e^{-m},
 \qquad e^{-\infty}=0
$$
(`weight`). For any independent soup with this intensity prove that
the event of the summary is measurable and its section at every fixed
path has probability $Z(\gamma)$ (`void_weight`).

Use the increasing finite cutoffs of the soup roadmap. On the full
event where all their counts are finite and they exhaust the atoms,
zero counts on their intersections with joining loops mean precisely
that no loop joins. For the Borel representative `clear` require
finite cutoff counts and zero intersection counts at each cutoff.
For each cutoff use the measurable kernel obtained by restricting
a variable measure to the cutoff and replacing it by zero when its
cutoff mass is infinite. This permits joint integration of the
path-dependent test against a finite kernel. Apply the Poisson zero
count formula at finite mass and take decreasing limits. On safe
paths use §3.2 through each finite time and take increasing loop masses.

*Needs:* §§3.1–3.2, PlanarBrownianLoopSoup §§4.1–4.2, Tau Ceti Poisson count laws, Mathlib measure kernels and monotone convergence.

## Layer 4: changing the curve law

### 4.1 A bounded density before contact

Use any measurable trace realization (`Realizes`). Prove existence
(`realize`) by combining the chordal trace and simplicity results.
Use its continuous adapted version in the augmented filtration.
For each deterministic time the vertical limit is determined by the
stopped driver. For a fixed $t$ recover the stopped continuous driver
from its rational evaluations by the Borel inverse of the evaluation
embedding. Use the same argument for the trace through $t$, from the
vertical limits at rational times and continuity. This gives versions
in the raw past for the stopped trace, survival and the density at $t$.
Use completion and continuity for adaptation of the entire process.
Prove $\tau$ is a stopping time. Use the precontact versions in §2.3.

Use $b$ (`exponent`) from the summary and put $c=b(3\kappa-8)=-2\lambda$.
Check `poisson_range` and `parameters` before using the nonnegative
multiplier. For $t<\tau$ prove
$$
 d(h_t(W_t))=\sqrt\kappa\,d_t\,dB_t+(\kappa/2-3)e_t\,dt,
 \qquad
 \frac{d(d_t^b)}{d_t^b}=\sqrt\kappa b(e_t/d_t)\,dB_t+
       \frac{c}{6}S h_t(W_t)\,dt.
$$
For the second identity first derive drift $e_t^2/(2d_t)+
(\kappa/2-4/3)j_t$ and noise coefficient $\sqrt\kappa e_t$ for $d_t$.
The resulting relative drift of $d_t^b$ cancels the logarithmic
derivative of $\exp(-\lambda L_t)$ (`drift`).

Justify Itô's formula for these **random** functions. On a fixed
rational disk of reflection approximate the Cauchy formulas for $h_t$
and $h_t'$ at $W_t$ by contour sums. Use $\overline{h_t(\bar z)}$
on the lower semicircle as in §2.2. Each coefficient at a contour
point is adapted with continuously differentiable time dependence
by §2.2. Apply finite-dimensional Itô to its product with the
appropriate reciprocal power of the distance in complex coordinates
to $W_t$. Stop while the driver remains in a smaller disk and the
contour functions and time derivatives stay bounded. For the power
and quotient rules also stop at $d_t\le 1/M$ for rational $M>1$,
starting with $d_t>1/M$. The function $x\mapsto x^b$ is smooth on
this localized positive range. Pass to the
limit by ordinary dominated convergence and stopped Itô isometry.
Cover the precontact interval by these local identities. Start at
rational times on events measurable there, use rational bounds and
stop on losing the separation or bounds. The countable identities
agree by continuity and give the formula on each compact interval
before contact by localization.

Show $M_t=d_t^b\exp(-\lambda L_t)$ takes values in $(0,1]$ before
contact, with
$$
 dM_t=M_t\eta_t\,dB_t,\qquad \eta_t=\sqrt\kappa b e_t/d_t.
$$
For $n\ge1$ stop at $T_n$, the minimum of $n$, first distance to
$K$ at most $1/n$ and first $|\eta_t|\ge n$. Omit distance stops
for an empty obstacle. Use time zero when necessary. These stops
are before contact and increase to $\tau$. Prove $M_{t\wedge T_n}$
is a martingale. The definition `density` fills in zero at and
after contact, to be justified by the next section.

*Needs:* §§1.2, 2.2–2.3, 3.2, ChordalSchrammLoewnerEvolution §§2.1–2.2, 4.3, 5.2, StochasticCalculus §§0.2–0.4, 1.3, 2.4, 3.3–3.4, 4.1, 4.3, 5.1–5.2, 5.4.

### 4.2 Terminal weight and image law

Prove `density_limit`, convergence of the density to $Z$ as time tends
to infinity, and `terminal`. For every $t$ the density, zero after contact,
represents the conditional expectation of $Z$ given the driver through
$t$. In particular $\mathbb E Z=M_0=\Phi'(0)^b>0$ (`mass`).
Prove `tilted_law`, that weighting by $Z/M_0$ and applying the
path transformation of §2.3 gives the original SLE law. Compare L,
Theorem 10. The following route uses only bounded densities before
normalization.

1. By sampling, $M_{T_n}$ is a bounded martingale in the stopped
   σ-algebras. Let $Y$ be its almost sure and mean-square limit.
   The measures $Q=Y P/M_0$ and $Q_n=M_{T_n}P/M_0$ on Wiener space
   agree on $\mathcal F_{T_n}$. In fact $M_t\to Y$ as $t\uparrow\tau$
   along the entire precontact interval. Apply Doob's squared maximal
   inequality to the difference of the processes stopped at $T_m$
   and $T_n$ for $m>n$, with bound $4\mathbb E|M_{T_m}-M_{T_n}|^2$.
   Let $m$ increase, then choose a summable subsequence in $n$.
2. Under $Q_n$ on $[0,n]$ the process
   $B_t-\int_0^{t\wedge T_n}\eta_u\,du$ is Brownian. In the
   image driving coordinate the drift cancels since $\kappa b=3-\kappa/2$.
   Its stopped bracket is $\kappa s(t\wedge T_n)$. Freeze after $n$.
   Apply Dambis–Dubins–Schwarz with independent continuation to get,
   on an extension, a standard $\mathrm{SLE}_\kappa$ path $\beta_n$
   matching the centered image curve through $s_n=s(T_n)$. Use
   §§2.2–2.3 and simplicity under the equivalent stopped tilt.
   No independence of $\beta_n$ and $s_n$ is needed.
3. On finite hitting $0<s(\tau-)\le\tau$. For $0<\delta<N$ and
   $\epsilon>0$ bound
   $$
    Q(\delta\le s_n\le N,\ \mathrm{dist}(\gamma(T_n),K)<\epsilon)
      \le \mathbb P(\mathrm{dist}(\phi^{-1}(\beta[\delta,N]),K)
                     <\epsilon)
   $$
   with $\beta$ a standard SLE. The left event is stopped-measurable,
   so use $Q_n$ and step 2. The right side tends to zero by compactness
   of the inverse image of a compact interior trace segment.
   On finite contact choose rational $\delta,N$ strictly straddling
   the limiting clock. For every $\epsilon$ the event on the left
   then occurs eventually. Fatou and a countable union show that
   $Q(\tau<\infty)=0$, so $Y=0$ there almost surely under $P$.
4. On avoidance, $s(t)\to\infty$ and
   $\int_0^\infty(1-d_t^2)\,dt\le a(K)/2$. Along some sequence tending
   to infinity $d_t\to1$. Use step 1 and monotone convergence of
   $L_t$ to identify $Y=Z$, treating $\lambda=0$ directly.
   For a fixed $t$ test against past events intersected with
   $\{t<T_n\}$. Sampling and passage to the limit give the stated
   conditional expectation since the limit vanishes on contact.
   Stopped driver and Brownian histories generate the same completed
   past for $\kappa>0$.
5. For each $R>0$ compare bounded measurable tests of the image
   stopped at $s_n\wedge R$ using $Q$ and $Q_n$. The stopped paths
   are measurable at $T_n$. Replacing the stopped $\beta_n$ by its
   restriction to $[0,R]$ costs at most twice the test bound times
   $Q(s_n<R)$, which tends to zero by steps 3–4. Conclude by
   determination of the path law on bounded intervals.

*Needs:* §§2.1–2.3, 3.2–3.3, 4.1, ChordalSchrammLoewnerEvolution §5.2, StochasticCalculus §§2.2–2.3, 5.4, 7.1–7.4, Mathlib bounded martingale convergence.

## Layer 5: restriction laws

### 5.1 The ordinary curve at eight thirds

Prove `restriction`. At $\kappa=8/3$ the weight is exactly the
indicator of avoidance. Thus the probability is $\Phi'(0)^{5/8}$
and the pushforward of the restricted path measure is that scalar
times the original path measure. Equivalently, given avoidance,
$\gamma$ has the law of the image by $\phi^{-1}$ of a fresh SLE,
with capacity parametrization restored (`inverse_law`). For the inverse
transformation first apply $\phi^{-1}$, using its local continuation
at zero. Parametrize by the capacities of the resulting initial slits
as in §2.3. On images of avoiding driven slits this recovers the
original path since the original capacity at time $t$ is $2t$.
The forward law gives full measure to paths where this works.

For nested admissible hulls $K\subseteq L$ put
$B=\overline{\phi_K((L\setminus K)\cap\mathbb H)}$. The inverse
chart near zero shows $0\notin B$. By §1.2 the charts compose and
their derivative powers multiply (`successive`). On paths avoiding
$K$, avoiding $L$ is equivalent to the image avoiding $B$, since
the image path after time zero lies in the open half-plane. Apply
the single-removal identity twice. Compare LSW Theorem 6.1.

*Needs:* §§1.2, 2.3, 3.3, 4.2.

**Check.** For the slit from $1$ to $1+i$, near zero
$\Phi(x)=1-\sqrt{(x-1)^2+1}$ by the vertical slit solution.
Hence $\Phi'(0)=1/\sqrt2$ and the probability is $2^{-5/16}$.

### 5.2 The curve and its incident loops

For each $0<\kappa\le8/3$ let $\mu$ be the curve law. Prove
`decorated_restriction`. For any independent soup of the specified
intensity the probability of the event in the summary is $\Phi'(0)^b$.
Under its restriction the image curve measure is $\Phi'(0)^b\mu$.
Integrate out the soup by §3.3, then use §4.2. State the conclusion
both for the product of laws and for independent realizations on
a common probability space (`decorated_restriction_indep`). In the
latter case measurability and independence identify the joint law
with the product. Pull the event and image test back along the pair.

*Needs:* §§2.3, 3.3, 4.2, PlanarBrownianLoopSoup §4.1, Mathlib product integration and independence.

**Checks.** With the same vertical slit and $\kappa=2$ the probability
is $1/\sqrt2$, including the independent multiplier-one soup.
For $K=\varnothing$ the clock and chart are identities and both
events have probability one. At $\kappa=4$ the formal value of
$\lambda$ is $-1/2$, so the stated Poisson interpretation ends before
that value. The totalized nonnegative part in Lean is used only
where the formula is nonnegative.

## Scope and dependencies

The conclusion describes the conditional law of the curve. Directly
incident loops enter through the avoidance test. No cluster exploration, uniqueness
classification of restriction measures, lattice limit or unbounded
positive-central-charge tilt is included.

- [ChordalSchrammLoewnerEvolution](../ChordalSchrammLoewnerEvolution/README.md)
  supplies the driver, maximal flow, restart, real closure criterion,
  measurable inverse observations and the simple trace on a single
  full-measure event at fixed parameter. General removal maps and
  the change of driving coordinate are constructed here.
- [PlanarBrownianLoopSoup](../PlanarBrownianLoopSoup/README.md)
  supplies the compact trace, weighted arc kernels, restriction and
  transport at all interior pairs, loop restriction, finite cutoffs
  and Poisson laws. PlanarLoopSoupIsomorphism §§1.1–1.2 supplies the
  ordered arc and cyclic loop occupation integrals and the half-plane
  Green formula with pole coefficient $1/\pi$.
- Apply `TauCeti.simplyConnectedSpace_of_interior_union` on the doubled
  open set, adjoining one side to the strip at a time.
  Use `TauCeti.riemannMapping_normalized` and
  `TauCeti.exists_eqOn_unitDiscStandardAutomorphismFormula_comp`
  with the Cayley maps. Use `TauCeti.pseudoHyperbolicExpr_map_le`,
  `TauCeti.norm_deriv_div_one_sub_norm_sq_le`, `TauCeti.montel` and
  `TauCeti.rouche` on open domains or interior disks as appropriate.
  Use `Path.isConnected_compl_range_of_injective` for planar arcs and
  `TauCeti.isSimplyConnected_of_filledHull_subset` on connected opens.
  For finite measures weighted by squared occupation use
  `TauCeti.Measure.ext_of_forall_integral_pow_eq_of_exists_integrable_exp`.
  [ConformalMappingPartII](../ConformalMappingPartII/README.md)
  supplies the scalar Schwarzian and chain rule.
- [StochasticCalculus](../StochasticCalculus/README.md) supplies
  stopping, continuous martingale integration, Itô, the stopped
  density change and continuation at finite quadratic variation.
  Prove the moving holomorphic field calculation and the terminal
  identification here.

## References

- BN. N. Berestycki and J. Norris, [*Lectures on Schramm–Loewner
  evolution*](https://homepage.univie.ac.at/nathanael.berestycki/wp-content/uploads/2023/08/SLEvienna.pdf#page=30),
  §§3–4, for normalization, capacity and growth.
- LSW. G. Lawler, O. Schramm and W. Werner, [*Conformal restriction:
  the chordal case*](https://arxiv.org/pdf/math/0209343#page=19),
  §§2, 5–6, for the change of maps, derivative martingales and restriction.
- L. Gregory F. Lawler, [*SLE in a smaller domain*](https://www.math.uchicago.edu/~lawler/slepaper.pdf#page=37),
  §5, in particular Theorem 10. Translate capacity rate $2/\kappa$
  with a unit variance driver by running its clock to $\kappa t$.
- LM. Gregory F. Lawler, [*Defining SLE in multiply connected domains with the Brownian loop measure*](https://www.math.uchicago.edu/~lawler/annulus.pdf#page=19),
  (16), (19), (22), (24)–(25). The rate for capacity $at$ is
  $-aS/6$. See also [*Brownian measures*, Proposition 2.3 and
  Corollary 2.7](https://www.math.uchicago.edu/~lawler/brownmeasure.pdf#page=21).
  For the factor of two in the loop-soup convention see
  [T. Lupu, p. 2](https://arxiv.org/pdf/1408.1045#page=2).
