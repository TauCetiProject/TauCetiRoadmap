# Roadmap: subcritical Liouville quantum gravity area

**Summary.** How much area does a small disk have when nearby points see the same
random fluctuations at large scales? Start with a zero-boundary Gaussian free field
$h$ on a bounded simply connected plane domain $D$. It has no point values. Write
$h_r(z)$ for its average on a circle of radius $r$ about $z$, with the covariance
normalized to have singularity $-\log|z-w|$. For $0<\gamma<2$, prove that

$$
\mathbf 1_{\{\overline B(z,r)\subset D\}}\,
r^{\gamma^2/2}\exp(\gamma h_r(z))\,d^2z
\quad\longrightarrow\quad \mu_h(dz)
\qquad (r=2^{-n})
$$

weakly almost surely, including convergence of the total mass. The limit is a
measurable function of the field. Its mean density is the conformal radius raised to
$\gamma^2/2$. Almost surely it has no atoms, charges every nonempty open subset of
$D$ and gives full mass to points where $h_r(z)/\log(1/r)\to\gamma$ through **all**
positive radii. Lebesgue-typical points have limit zero.

A smooth Dirichlet orthonormal expansion gives the same random measure. Use that
identity to prove that for each conformal bijection $\psi:U\to D$ between such domains,
almost surely

$$
\psi_*\mu_{h\circ\psi+Q\log|\psi'|}=\mu_h,\qquad
Q=\frac2\gamma+\frac\gamma2.
$$

PlanarGaussianFreeField supplies the distribution, its circle averages and the
transport of smooth bases. Tau Ceti's random measure library identifies mean measures.
Mathlib's conditional expectations let us compare two constructions on the same
samples. Layer 1 estimates changes of scale, Layer 2 builds the measure, Layer 3
identifies the basis limit and proves the coordinate rule, and Layer 4 samples the
field at an area-typical point.

## Conventions

- $D\subset\mathbb C$ is nonempty, open, bounded and simply connected. No boundary
  smoothness is assumed. The same conventions apply to $U$. Write $d^2z$ for
  Lebesgue measure, $R(z)$ for the conformal radius of $D$ at $z$ and $a=\gamma^2/2$.
  The deterministic measure $\nu_D$ has density $R^a$ on $D$ and vanishes elsewhere.
- Work on any probability space $(\Omega,\mathcal F,P)$ carrying the field.
  Use the jointly measurable version $H(\omega,z,r)=h_r(z)$ continuous almost surely
  on the admissible pairs. For $r_n=2^{-n}$ put $D_n=\{z:\overline B(z,r_n)\subset D\}$.
  Equivalently $\operatorname{dist}(z,D^c)>r_n$, since the distance to the
  nonempty closed complement is attained. These open sets increase to $D$.
  Outside $D_n$ the entire approximating density is zero.
- Measures on $D$ are represented on $\mathbb C$ with zero mass on $D^c$. For
  finite measures use the weak topology tested by bounded continuous real functions.
  Write $\lambda(f)=\int f\,d\lambda$. For locally finite measures **on $D$** use
  continuous tests with compact support in $D$. All random measures are measurable
  for Borel-set evaluations. Almost sure equality of measures means equality on
  one event for all Borel sets.
- The claims concern each fixed $\gamma$, basis and chart. The event for continuous
  shifts in §3.2 works simultaneously for every shift in a fixed chart.

## Layer 1: the cost of one change of scale

### 1.1 Circle approximation and first moment

Construct `radius`, `circleDensity`, `approx` and `reference`. Write $A_n$ for
the displayed density and $\mu_n=A_n\,d^2z$. Prove joint measurability, measurable
dependence of $\mu_n$ on the sample and almost sure finiteness for all $n$.
Compute the intensity of $\mu_n$ as $\nu_D|_{D_n}$ (`approx_intensity`). In
particular, $\nu_D$ is finite since $R\le\operatorname{diam}D$. At an admissible
point the variance is $\log(R(z)/r_n)$, so subtracting $\gamma^2/2$ times the
variance in the exponential instead gives mean density one there. Prove the
pointwise conversion by $R^a$.

Use `HasGaussianLaw.integral_exp` and Tonelli for the mean. Layer 4 also
needs the joint law under the same change of measure. For jointly Gaussian
$(X,Y)$ with $X$ centered and real and $Y$ finite dimensional, weighting by
$\exp(tX-t^2\operatorname{Var}(X)/2)$ changes the law of $Y$ to that of
$Y+t\operatorname{Cov}(Y,X)$. The proof of `gaussian_tilt` applies
`HasGaussianLaw.hasLaw_tilted` to each pair $(L(Y),tX)$ and uses
Cramér–Wold. This includes singular covariance. See BP Lemmas 2.2 and 2.5.

*Needs:* PlanarGaussianFreeField §1.3, §§4.1–4.2, Tau Ceti Gaussian tilting, Cramér–Wold and random measure intensity, Mathlib measurable densities and Gaussian laws.

**Check.** At the origin of the unit disk $A_0=0$ because the closed unit disk
does not fit. At $z=1/2$ and $r=1/4$ the mean is $(3/4)^a$, since $R=3/4$.

### 1.2 The truncated increment

Fix $\gamma<\alpha<Q$, possible exactly in the positive subcritical range.
For $z\in D_n$ write $r=r_n$, $G_z=\{h_r(z)\le\alpha\log(1/r)\}$ and
$\Delta_z=A_{n+1}(z)-A_n(z)$. Prove integrability of $\Delta_z$ and its
square by Gaussian exponential moments. Prove the following bounds with $C_0$
depending only on $D,\gamma,\alpha$, uniformly in $n$ and $z$ (`truncated_step`).

$$
\mathbb E[|\Delta_z|\mathbf 1_{G_z^c}]\le C_0 r^{(\alpha-\gamma)^2/2},
\qquad
\mathbb E[\Delta_z^2\mathbf 1_{G_z}]\le C_0 r^{a-\gamma\alpha}.
$$

Under either exponential tilt the coarse average has mean
$\gamma\log(R(z)/r)$ and unchanged variance. Bound the bad tail by exponential
Markov with parameter $\alpha-\gamma$. Including the mean density, the
two terms together cost at most $2R(z)^{\alpha^2/2}r^{(\alpha-\gamma)^2/2}$.
For the second bound write
$\Delta_z=A_n(z)(e^{\gamma(h_{r/2}(z)-h_r(z))-a\log 2}-1)$.
The parenthesis is independent of the coarse average, has mean zero and second
moment $2^{\gamma^2}-1$. Use $A_n\mathbf 1_{G_z}\le r^{a-\gamma\alpha}$ for
one factor and the first moment for the other. The prefactor is
$(2^{\gamma^2}-1)R(z)^a$. Thus with $B=\max(1,\operatorname{diam}D)$ take
$C_0=2B^{\alpha^2/2}+(2^{\gamma^2}-1)B^a$ (`truncationConstant`).
This choice works for every realization of the field law.

Write `keptStep` for $\Delta_z\mathbf 1_{G_z}$. For $z,w\in D_n$ with
$|z-w|>2r$ prove integrability and the cancellation (`separated_step`)
$\mathbb E[\Delta_z\Delta_w\mathbf 1_{G_z}\mathbf 1_{G_w}]=0$.
All four cross covariances of the two radii at the two centers agree. Joint
Gaussianity makes the increments independent of each other and of the pair of
coarse values. The same **coarse** event truncates both terms at a given center.
This is the cancellation behind BP §§2.2 and 2.5, Lemmas 2.6–2.7.

*Needs:* §1.1, PlanarGaussianFreeField §§4.1–4.3, Mathlib Gaussian independence and exponential moments.

### 1.3 Summable differences up to the boundary

Prove `summable_steps` with `stepBound`. For every deterministic Borel $|f|\le1$
the difference is integrable by §1.1 and satisfies

$$
\mathbb E|\mu_{n+1}(f)-\mu_n(f)|
\le b_n=C\left(r_n^{(\alpha-\gamma)^2/2}
+r_n^{(2+a-\gamma\alpha)/2}\right)+\nu_D(D_{n+1}\setminus D_n).
$$

On $D_n$ integrate the bad part in absolute value. For the good part expand
the second moment. By §1.2 and Cauchy–Schwarz the expected absolute product
is bounded by $C_0 r_n^{a-\gamma\alpha}$ on $D_n^2$, justifying Fubini.
Only pairs within $2r_n$ contribute to the signed integral, a region of product
area at most $4\pi r_n^2 |D|$. Take the square root. Both estimates hold with
$C=|D|C_0+\sqrt{4\pi|D|C_0}+1$ (`stepConstant`).
On the entering strip only the new density contributes. The strips are disjoint,
so their expected masses sum to at most $\nu_D(D)$. This last argument adapts
the interior estimates to arbitrary boundaries. Both exponents are positive.

*Needs:* §§1.1–1.2, Mathlib product integration and summable series.

**Check.** At $\gamma=\sqrt{8/3}$ choose $\alpha=9\gamma/8$.
Then $2+a-\gamma\alpha=1/3$. Dropping the truncation gives the exponent
$2-\gamma^2=-2/3$ in the second moment estimate.

## Layer 2: one finite random measure

### 2.1 Construction, measurability and intensity

Construct `IsArea`. Prove that one measurable function of the distribution realizes
the weak limit almost surely for every realization (`area_exists`). Prove
uniqueness up to almost sure equality (`area_unique`), including agreement for different regular
circle versions of the same field. Prove `area_intensity`,
$\mathbb E\mu_h(B)=\nu_D(B)$ for every Borel set $B$. In particular the limit
gives zero mass to $\partial D$ almost surely.

Work first on the compact closure. For a countable dense rational vector space of
continuous tests there, including $1$, §1.3 gives absolute summability of the
integrated differences almost surely and in mean. Extend on the common event
using the bound on total masses. Apply `LinearMap.exists_regular_integral_eq`
to the resulting positive linear functional on the compact closure. Take zero
off the measurable success set. The integrals of arbitrary continuous tests
are measurable by approximation. Use
`MeasureTheory.measurable_measure_of_measurable_integral_boundedContinuousFunction`
for the measure-valued map and the Borel structure on finite measures.
Passing expectations on continuous tests gives $\nu_D$, hence the boundary
assertion. Take zero also on the null event of boundary mass. Deduce weak
convergence on the open domain by cutting off outside an increasing family of
compact subsets and using convergence of total mass.

Carry out this construction on the canonical field law first. Compose its area
map with any realization of the field. The canonical circle process pulls back
to a version on that space. On a countable dense set of admissible pairs it
agrees almost surely with the given one by mean-square uniqueness, hence
everywhere on the admissible set by continuity. This proves the claimed
dependence on the field. See BP Theorem 2.1 and DS Proposition 1.1.

*Needs:* §1.3, PlanarGaussianFreeField §§2.1–2.2, §4.2, Tau Ceti compact Riesz representation, measurability and random measure intensity, Mathlib weak convergence of finite measures.

### 2.2 Borel tests and absence of atoms

For each fixed bounded Borel $f$ prove $\mu_n(f)\to\mu_h(f)$ almost surely
and in $L^1(P)$ (`test_limit`). In particular total masses are uniformly
integrable. Approximate $f$ by continuous functions in $L^1(\nu_D)$.
The intensity bounds give the same error bound in mean for every approximant
and the limit. Identify the almost sure limit supplied by §1.3. The exceptional
set can depend on $f$.

Prove that $\mu_h$ has no atoms almost surely. For any nonempty finite disjoint Borel
family $(B_i)$ prove

$$
\mathbb E\max_i |\mu_h(B_i)-\mu_n(B_i)|\le \sum_{j\ge n} b_j.
$$

Indeed assign independent uniform signs to the indicators of the sets and average
the §1.3 bound over the finite sign cube after telescoping. For each sample the
sign average of the absolute sum dominates each absolute coefficient, by
multiplying the sum by the corresponding sign before averaging. This argument
takes the maximum **before** expectation. Use finite half-open grid partitions of
a box containing $\overline D$ with mesh tending to zero. At fixed $n$, the
maximum cell mass of $\mu_n$ tends to zero by absolute continuity, also in mean
by domination by its total mass. Let $n$ tend to infinity in the bound. Along a
subsequence the maximum cell mass of $\mu_h$ tends to zero almost surely.
Each point lies in a cell at every level. This proves the diffuse part of
`diffuse_full` without a second moment of the limiting mass.

*Needs:* §§1.1, 1.3, 2.1, Mathlib regularity of finite Borel measures and dominated convergence.

**Check.** For a point $z$ fixed in advance the mean formula alone gives zero
mass to $\{z\}$. A Dirac mass at a uniformly random point of the unit disk has
that same property and is purely atomic.

## Layer 3: comparison on the same field

### 3.1 Orthogonal projections

For any fixed smooth compactly supported orthonormal basis $(e_j)_{j\ge0}$ of
the Dirichlet completion let $\xi_j$ be the corresponding standard normal
coefficients of $h$. Set $\mathcal F_m=\sigma(\xi_j:j<m)$ and

$$
P_m(dz)=\exp\left(\gamma\sum_{j<m}\xi_j e_j(z)
                    -a\sum_{j<m}e_j(z)^2\right)\nu_D(dz).
$$

Construct `observed` and `projection`. Prove finiteness, measurability and the
martingale property on each bounded Borel test. For each Borel $B$ prove
$P_m(B)=\mathbb E[\mu_h(B)\mid\mathcal F_m]$ almost surely
(`projection_condExp`), and prove $P_m\to\mu_h$ weakly almost surely
(`projection_limit`). This identifies the two limits and implies independence
of the choice of basis in the sense of almost sure agreement for any fixed pair.

At each fixed $z\in D_n$, `circle_projection` gives independent Gaussian
regression onto the first $m$ coefficients. Conditioning the circle density
therefore gives the displayed density with $e_j(z)$ replaced by its circle
average. Set this expression to zero outside $D_n$. Test the identity at each
center against an arbitrary event in $\mathcal F_m$, then apply Fubini to the
explicit jointly measurable formula. This avoids a common exceptional set over
all centers. Use `ae_eq_condExp_of_forall_setIntegral_eq` for the spatial integral.

At fixed $m$ an integrable multiple of
$\exp(\gamma\sum_{j<m}\|e_j\|_\infty|\xi_j|)$ dominates the conditional
densities relative to $\nu_D$. Apply dominated convergence and $L^1$
contraction of conditional expectation using §2.2. Bundle `observed` as an
increasing filtration. The reconstructed field agrees almost surely with $h$.
Compose it with the measurable area map from §2.1 to get test integrals
strongly measurable for the supremum of that filtration. Apply the upward
martingale theorem to these representatives and transfer by `condExp_congr_ae`.
Use the countable tests of §2.1. See BP Lemma 2.9 and DS Proposition 1.2.

*Needs:* §§2.1–2.2, PlanarGaussianFreeField §2.3, §4.4, Mathlib conditional expectation and martingale convergence.

**Check.** $P_0=\nu_D$. Conditioning uses the same finite list at every center.
The one-center Brownian filtration changes with the center and gives no such
spatial martingale argument.

### 3.2 Continuous shifts

For continuous $u:D\to\mathbb R$ construct $\mu_{h+u}=e^{\gamma u}\mu_h$
(`weight`) as a locally finite measure on $D$. Prove identity for zero, composition
under addition, measurability for fixed $u$, and finiteness exactly when the
weight is integrable (`finite_weight`). In particular $\int_D e^{\gamma u}\,d\nu_D<\infty$ suffices
for almost sure finiteness. Representatives off $D$ do not affect the result.
Prove `shifted_limit`. On the event of weak convergence the dyadic circles of
$h+u$ give this measure on compactly supported continuous tests for every such $u$.
For each test, all sufficiently small circles centered on its support stay
in a fixed compact subset of $D$. There $u$ is bounded and uniformly continuous.
Thus the shifted test integrals are eventually finite and the circle averages
of $u$ converge uniformly on the support. No bound on earlier integrals is needed.
For bounded $u$ extend the convergence to bounded continuous tests on $D$
(`bounded_shift_limit`). Indeed, cut off on a compact interior carrying all
but arbitrarily small limiting mass. Weak convergence controls the mass
lost by this continuous cutoff, and the shifted integrands are bounded by
$\|f\|_\infty e^{\gamma\|u\|_\infty}$ on $D$.
The local statement allows shifts unbounded at the boundary, as in DS Proposition 1.1.

*Needs:* §2.1, Mathlib weighted measures and circle averages.

### 3.3 Conformal coordinates

For a fixed holomorphic bijection $\psi:U\to D$ couple $k=h\circ\psi$ by
distributional pullback. Construct its own regular circle family on the same
probability space and its area $\mu_k$. Prove `coordinate_change`,

$$
\psi_*\bigl(|\psi'|^{2+a}\mu_k\bigr)=\mu_h
$$

almost surely. This includes finiteness of the weighted measure. In the notation
of §3.2 its field is $k+Q\log|\psi'|$, since $\gamma Q=2+a$.
Define this weighted pushforward as `chartPush`. Prove the identity chart
and the composition rule for each fixed composable pair (`chartPush_id`,
`chartPush_comp`) using the chain rule. It suffices that the input measure
is carried by the source domain, so values of the maps outside the
domains are irrelevant.

Use the transported basis $(e_j\circ\psi)$ and exactly the same $\xi_j$.
For every $m$ the projection densities match under change of variables because
$R_D(\psi z)=|\psi'(z)|R_U(z)$ and the real Jacobian is $|\psi'|^2$.
Pass to the limits on continuous tests supported compactly inside $D$. The
pullback of each support is compact in $U$, where the weight is bounded.
Equality of the resulting measures on the interiors gives equality on all
Borel sets. Use the measurable restrictions to the domains for pushforward.
This proves BP Theorem 2.8 in the direction of DS Proposition 2.1.

*Needs:* §§3.1–3.2, PlanarGaussianFreeField §1.3, §3.2, §4.2, Mathlib change of variables.

**Check.** Under $\psi(z)=2z$ from the unit disk to the disk of radius two the
mass multiplier is $2^{2+a}$, including the factor $2^a$ from the conformal
radius. A circle of radius $r$ maps to one of radius $2r$. Equality of the
raw approximations at equal radii would already fail here.

### 3.4 Full support

Prove the other assertion of `diffuse_full`. Almost surely every nonempty
relatively open subset of $D$ has positive mass. Fix one such set $V$ and
delete the first $m$ terms of each projection sum for indices $n\ge m$.
The resulting measures converge weakly almost surely to $\mu_h$ times a
strictly positive bounded continuous random factor with bounded inverse.
Weak convergence alone need not control mass on $V$. Test the limit on a countable family
of continuous nonnegative bumps exhausting $V$. Vanishing on $V$ is thus
measurable modulo null sets with respect to the remaining coefficients for
every $m$. It is independent of every finite initial segment and hence of
itself by reconstruction. The positive intensity excludes probability one.
Intersect over a countable base. Compare BP §2.2 and Theorem 2.1.

*Needs:* §§2.1, 3.1, PlanarGaussianFreeField §2.3, Mathlib independence and monotone convergence.

## Layer 4: a typical point of quantum area

### 4.1 The radial process under area weighting

Take $\rho>0$ and a continuous real $\chi$ compactly supported where the
closed $\rho$-disk fits. Set $W_t(z)=h_{\rho e^{-t}}(z)-h_\rho(z)$ for $t\ge0$.
For any finite list of nonnegative times and bounded continuous real function
$F$ of the corresponding vector, prove `rooted_increments`,

$$
\mathbb E\int\chi(z)F((W_t(z))_t)\,\mu_h(dz)
=\int\chi(z)\mathbb E F((W_t(z)+\gamma t)_t)\,\nu_D(dz).
$$

For $\chi\ge0$ and $\nu_D(\chi)>0$, normalize
$\chi(z)\mu_h(dz)P(d\omega)$ by $\nu_D(\chi)$ to obtain a probability on
field samples and points (`rooted_brownian`). Prove that $W$ under this law is Brownian motion
with drift $\gamma$. This weights the law of the field by $\mu_h(\chi)$ before
choosing the point.

View $\omega\mapsto\mu_h$ as a kernel $\kappa$. Its values are finite but
their masses need no uniform bound. Use `Kernel.isSFiniteKernel_of_isFiniteMeasure`
and weight `P ⊗ₘ κ` by $\chi(z)/\nu_D(\chi)$. The intensity identity in §2.1
gives total mass one.

For the approximation at a radius smaller than every radius in the list,
$\operatorname{Cov}(h_{r_n}(z),W_t(z))=t$ on the support. Apply the tilt of §1.1.
For almost every sample the spatial integrand, extended by zero off the window,
is continuous with compact support. Weak convergence works on that common event
even for this sample-dependent test. For passage of expectations, the masses
are bounded almost surely by the integrable random variable
$\mu_0(1)+\sum_n|\mu_{n+1}(1)-\mu_n(1)|$ from §§1.1 and 1.3. Apply dominated
convergence. Use continuous paths and rational times to identify the process.
See BP Lemma 2.5 and DS §3.3, Proposition 3.4.

*Needs:* §§1.1, 1.3, 2.1, PlanarGaussianFreeField §§4.2–4.3, Tau Ceti pointwise finite kernels, Mathlib kernel products and dominated convergence.

### 4.2 Thick points and singularity

Prove `typical_thickness`. Almost surely, for $\mu_h$-almost every $z$,

$$
\lim_{r\downarrow0}\frac{h_r(z)}{\log(1/r)}=\gamma.
$$

Prove the analogous almost sure limit zero for Lebesgue-almost every $z$ in
$D$ and conclude mutual singularity (`area_singular`). Apply
`ProbabilityTheory.IsBrownianReal.tendsto_div_atTop` to $B_t=W_t-\gamma t$
under the rooted law of §4.1. With $t=\log(\rho/r)$ we have
$\log(1/r)=t-\log\rho$. Since $B_t/t\to0$, the initial value $h_\rho(z)$
and the constant in the denominator disappear in the limit. The result holds
through all positive radii because the Brownian theorem uses continuous time.

On the common regularity event express the limit measurably using rational
radii. Remove the weight on $\{\chi>0\}$ and apply
`Measure.ae_ae_of_ae_compProd`. Countably many such positivity sets with
suitable $\rho$ cover $D$. For ordinary volume apply the same Brownian theorem
to `circle_brownian` at each fixed center, then use Tonelli. The two measurable
sets of thick points are disjoint since $\gamma>0$. See BP Theorem 2.4.

*Needs:* §4.1, PlanarGaussianFreeField §4.3, Tau Ceti Brownian strong law, Mathlib kernel products and Tonelli.

## Worked examples

**Disk mean.** In the unit disk $R(z)=1-|z|^2$. Thus
$\mathbb E\mu_h(D)=2\pi\int_0^1 r(1-r^2)^a\,dr=\pi/(1+a)$.
At $\gamma=\sqrt{8/3}$ this gives $3\pi/7$ (`disk_mean_check`).
Replacing the normalization by variance subtraction with Lebesgue reference
would give $\pi$. The parameter lies beyond the range of the untruncated
second moment method and inside the range of §1.3.

## Scope and ownership

This is the bulk area theory of the planar Dirichlet field for $0<\gamma<2$.
The scope ends at the coordinate rule, full support and the field viewed from
a typical point. General regularization independence for log-correlated fields,
critical chaos, boundary length, quantum distances and simultaneous limits of
raw circle approximations over all conformal charts lie outside it.

PlanarGaussianFreeField owns the field, its probability law and circle process.
SpatialPointProcessFoundations owns general random measure theory. Here the
output is a finite measure with Mathlib's weak topology. The random measure
arguments use the implemented intensity API directly. KPZUniversalityClassDictionary
explicitly leaves Gaussian multiplicative chaos over path measures outside its
scope. Here the reference measure is on a plane domain.

## Exact supplier contracts

### From PlanarGaussianFreeField

- §§1.3 and 2.1 give the radius, its bound and conformal change, and the unique
  distribution law with unit logarithmic strength.
- §§2.2–2.3 give mean-square pairings, a smooth test basis of the Dirichlet
  completion, independent standard normal coordinates and measurable recovery
  of the field from them. §3.2 transports the basis and identifies its
  coefficients under a distributional pullback along a holomorphic bijection.
- §§4.1–4.4 give jointly Gaussian circle values, the disjoint-disk and concentric
  covariances, a jointly measurable locally continuous version unique up to
  indistinguishability, the Brownian law in logarithmic radius and finite
  Gaussian regression onto the first basis coefficients. All uses here are on
  bounded simply connected domains and strictly interior circles.

### From Tau Ceti

- §1.1 uses `ProbabilityTheory.HasGaussianLaw.integral_exp`, `tilted_eq_withDensity`
  and `hasLaw_tilted`, then `MeasureTheory.Measure.ext_of_map_linearCombination`.
- §§1.1 and 2.1 use `MeasureTheory.Measure.intensity_apply` on measurable sets,
  `lintegral_intensity` for nonnegative tests and `integral_intensity` for tests
  integrable against the intensity. Establish measurability of the random
  measure first. Section 2.1 uses the compact Riesz theorem and the measurability
  criterion for integrals of bounded continuous functions named there.
- §4.1 uses `ProbabilityTheory.Kernel.isSFiniteKernel_of_isFiniteMeasure`.
  Section 4.2 uses `ProbabilityTheory.IsBrownianReal.tendsto_div_atTop` for
  Brownian motion indexed by nonnegative real time.

### From Mathlib

Use `MeasureTheory.FiniteMeasure.tendsto_iff_forall_integral_tendsto` for
weak convergence. In §3.1 use `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`,
`MeasureTheory.Integrable.tendsto_ae_condExp` and `MeasureTheory.condExp_congr_ae`.
For §§4.1–4.2 use `MeasureTheory.Measure.compProd_apply`, `lintegral_compProd`
and `ae_ae_of_ae_compProd` for the joint law before weighting.

## References

- BP. Nathanaël Berestycki and Ellen Powell, [*Gaussian free field and Liouville
  quantum gravity*](https://homepage.univie.ac.at/nathanael.berestycki/wp-content/uploads/2025/02/master.pdf#page=62),
  author manuscript of 31 January 2025, pp. 61–74. Theorems 2.1, 2.4 and 2.8,
  Lemmas 2.2, 2.5–2.7 and 2.9. The strip estimate, uniform Borel-test bound
  and finite-sign proof of diffuseness above give details for this cutoff.
- DS. Bertrand Duplantier and Scott Sheffield, [*Liouville quantum gravity and
  KPZ*](https://arxiv.org/pdf/0808.1560v2), version 2, Propositions 1.1–1.2,
  2.1 and 3.1–3.4. Our basis consists of smooth tests, and unbounded continuous
  shifts use interior compact tests.
- Leonardo Bonanno, [`anc_3_1`](https://github.com/leobon12/mating-of-trees-lean/blob/ad754a67694d42ffc87f592a79b8d4da14f44b59/MoT/Anc_3_1.lean#L36-L51)
  and [`A2a_of`](https://github.com/leobon12/mating-of-trees-lean/blob/ad754a67694d42ffc87f592a79b8d4da14f44b59/MoT/Sk03Bridge.lean#L56-L60).
  Compare the simultaneous chart rule for the smoothed construction with the
  dyadic circle comparison in a fixed chart.
- Scott Armstrong and Amélie Loher, DOZZ,
  [`admissibleLogRegularization_GMC_exists`](https://github.com/scottnarmstrong/DOZZ/blob/5d770d1a6d69fac6dbb63060e8a89861bf3ee330/DOZZ/Statements/GMC/AdmissibleLogRegularizationGMCExists.lean#L20-L28)
  and [`admissibleLogRegularization_GMC_coordinate_change`](https://github.com/scottnarmstrong/DOZZ/blob/5d770d1a6d69fac6dbb63060e8a89861bf3ee330/DOZZ/Statements/GMC/AdmissibleLogRegularizationGMCCoordinateChange.lean#L20-L35).
  Their transport hypothesis matches the reference measures and the fields at
  each cutoff. The projection comparison here handles the change in circle shape.
- Lattice-Probability, [`lqgMeasureExistenceLP_proved`](https://github.com/nitromannitol/Lattice-Probability/blob/41cecc2fa925319a5c756baa22d835fa443c0648/LatticeProb/LQG/MeasureConstruction/LQGMeasureExistenceProved.lean#L26-L35),
  treats a whole-plane field with a possible logarithmic singularity.
