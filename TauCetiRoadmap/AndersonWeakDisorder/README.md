# Roadmap: Weak disorder for the lattice Anderson model

**Summary.** Add a small random diagonal potential to the adjacency operator on the integer lattice. In dimensions at least three, independent site values with a common bounded, compactly supported density give purely absolutely continuous spectrum on an explicit open interval near the lower edge of the free spectrum. For every fixed sufficiently small positive coupling, almost surely every scalar spectral measure is absolutely continuous on this interval, and the spectral measure at the origin charges each nonempty open subinterval. With a fixed support radius and density bound the coupling threshold can be chosen before the law.

The key probabilistic question is how to reveal a site value in stages while dividing the conditional variance by four at each step. Binary digits do this for a uniform law. For a general density, split off an arbitrarily small component and construct a filtration for the rest. The key spectral question is how an estimate on only half the sites of a finite torus can imply absolute continuity for every vector on the infinite lattice.

This builds on **SchrodingerOperatorsAndSpectralTypes** for projection-valued measures and spectral types, on **Tau Ceti’s complex analysis library** for the representation of functions with positive imaginary part, and on **Mathlib’s probability library** for product laws, conditioning and martingales. The variance construction, the finite matrix comparison and the elimination of singular mass are useful separately.

Layer 1 fixes the operator and the measure conventions. Layer 2 builds the single-site experiment. Layer 3 constructs measurable finite-volume certificates. Layer 4 transfers them to the infinite lattice. Layer 5 restores the original distribution and proves the two interval theorems.

## Conventions

Write $X_d=\mathbb Z^d$, with nearest-neighbour steps $\pm e_j$, and use the counting-measure Hilbert space $\ell^2(X_d;\mathbb C)$. Inner products are linear in the second slot. The Hamiltonian is $H=A+\lambda V$, with **positive** adjacency $A$ and real diagonal $V$. Write $\delta_x$ for the unit vector at $x$. Use $G(z)=(H-z)^{-1}$ for $\operatorname{Im}z>0$. Thus $\operatorname{Im}G(z)\ge0$. This is the negative of the resolvent with denominator $z-H$.

For $d\ge3$ and $0<e<1/100$ put

$$
I_d(e)=
\begin{cases}
-6+(e/2,e) & d=3,\\
-2d+(1/200,1/100) & d\ge4 .
\end{cases}
$$

The translate $I_d(e)+s$ adds $s$ to *both* endpoints. Denote the class of Borel probability laws $\mu$ with $\mu([-R,R])=1$ and $\mu\le B\,dx$ by $\mathcal D(R,B)$, for finite $R,B>0$. A standardized law has mean zero and variance one. All assertions involving a coupling and an almost-sure event fix the coupling first.

## Layer 1: Laws, operators and spectral data

### 1.1 Bounded densities and normalization

Prove that domination by $B\,dx$ is equivalent to the existence of a Lebesgue density bounded by $B$ almost everywhere. For $\mu\in\mathcal D(R,B)$ with mean $a$ and variance $\sigma^2$, prove
$1/(32B^2)\le\sigma^2\le R^2$. Bound the probability of $|V-a|<1/(4B)$ by $1/2$. Show that $(V-a)/\sigma$ has a law in $\mathcal D(8\sqrt{2}RB,RB)$ and that $H=A+\lambda\sigma V_{\rm std}+\lambda a\,1$.

*Needs:* Mathlib measure theory and integration.

**Check.** The class is empty if $2RB<1$. At equality it consists of the uniform law on $[-R,R]$.

### 1.2 The lattice operator and its finite restrictions

Construct the bounded self-adjoint operator
$(H_W u)(x)=\sum_j(u(x+e_j)+u(x-e_j))+W(x)u(x)$
for bounded real $W$. Prove uniqueness from this equation, the norm bound $2d+\|W\|_\infty$, translation covariance, and existence on a measurable full-measure set for the independent product model. Prove measurability of the matrix coefficients of the resolvent at nonreal arguments using the bounded configuration space. Transport the resulting events to arbitrary measurable independent realizations via the joint law.

Construct the periodic version on $(\mathbb Z/L\mathbb Z)^d$ and the compression obtained by deleting a site. Conjugation by $(-1)^{\sum_j x_j}$ reverses the sign of the hopping on the lattice and on every even torus. It leaves all diagonal resolvent entries unchanged.

*Needs:* §1.1, Mathlib bounded operators and product measures.

**Check.** At $L=2$ the two steps along one axis reach the same neighbour. The corresponding matrix entry is $2$.

### 1.3 Scalar measures and purity on an interval

For a bounded self-adjoint $H$ identify its normalized projection-valued measure $P$ by the scalar moment identities $\int t^k\,d\nu_u=\operatorname{Re}\langle u,H^ku\rangle$, where $\nu_u=P.\mathrm{diag}(u)$. Prove uniqueness using support in $[-\|H\|,\|H\|]$ from the even moments, polynomial approximation and polarization. Derive the integral formula for $G$ with the sign above.

For an open interval $J$, show that $\nu_u|_J\ll dx$ for every $u$ iff $P(J)$ has range in the absolutely continuous subspace. Prove that testing the lattice basis suffices, by applying the projections of Lebesgue-null Borel subsets of $J$ to a total set. If additionally $\nu_{\delta_0}$ charges every open subinterval, deduce $J\subseteq\sigma(H)$ and $J\subseteq\sigma_{\rm ac}(P)$ and exhibit a nonzero vector with globally absolutely continuous measure.

*Needs:* §1.2, SchrodingerOperatorsAndSpectralTypes §§1.1–1.2, SchrodingerOperatorsAndSpectralTypes §§1.4–1.5.

**Check.** The direct sum of multiplication by the coordinate on $L^2([0,1])$ and a one-dimensional eigenvalue at $1/2$ has absolutely continuous spectrum containing $(0,1)$. It fails the restriction test on that interval.

## Layer 2: Revealing one site with prescribed variance

### 2.1 Pruning and correcting three moments

Given a standardized $\mu\in\mathcal D(L,D)$ and any $0<p<1$, construct standardized bounded-density probability laws $\rho,\tau$ with $\mu=(1-p)\rho+p\tau$. On a common half-open interval enclosing $[-L,L]$, every positive-mass dyadic cell $C$ of depth $n$ must satisfy $\rho(C)\ge c|C|/(n+1)^2$ for some $c=c(L,D,p)>0$.

Prune cells below a small multiple of this bound in reverse depth order and pass to decreasing limits. Bound the total lost mass by the sum of the depth budgets. For the surviving restriction $\nu$ of mass at least $3/4$, prove a lower bound uniform in $\nu$ on the Gram form of $(1,x,x^2)$ on the unit coefficient sphere. Use the density bound and the fact that a nonzero quadratic has finitely many zeros. Correct the mass and first two moments by multiplying $\nu$ by a quadratic weight in $[(1-p)/2,1]$ to obtain $(1-p)\rho\le\mu$.

*Needs:* §1.1, Mathlib compactness and finite-dimensional linear algebra.

### 2.2 Finite posterior laws and a uniform stream

Realize $X\sim\rho$ on a stream of independent uniforms on $[0,1]$. For $\mathcal F_n$ generated by the first $n$ coordinates, construct finite-valued posterior laws $\rho_n$ with barycentre $\rho$ and with the conditional integral identity for every bounded Borel test function. At depth $n$, each posterior has variance $4^{-n}$ and support in a cell of length at most $C(n+1)^2 2^{-n}$. For occupied children with normalized restrictions $\rho_0,\rho_1$, write the current state as $q\rho_0+(1-q)\rho_1$. Its variance is concave in $q$. Split $q$ into a convex combination of the endpoints of the superlevel interval for variance $4^{-(n+1)}$. Keep endpoints at the target variance and descend into a child for a larger-variance endpoint. If only one child is occupied, descend there directly. Verify the barycentre and termination using the shrinking cell lengths. Prove that the nested supports determine a measurable limit whose conditional laws are the constructed posteriors.

For $M_n=\mathbb E[X\mid\mathcal F_n]$ and $D_{n+1}=M_{n+1}-M_n$ deduce $M_0=0$ and almost surely

$$
\operatorname{Var}(X\mid\mathcal F_n)=4^{-n},\qquad
\mathbb E[D_{n+1}\mid\mathcal F_n]=0,\qquad
\mathbb E[D_{n+1}^2\mid\mathcal F_n]=\tfrac34\,4^{-n}.
$$

Bound both $|D_{n+1}|$ and $|X-M_n|$ by $C(n+1)^2 2^{-n}$ with $C$ depending only on $L,D,p$.

*Needs:* §2.1, Mathlib conditional expectation and independent product coordinates.

**Check.** For the uniform law on $[-\sqrt3,\sqrt3]$ take both components equal to the original law. Revealing the first $n$ binary digits of the rescaled value gives exactly the target variance.

### 2.3 Adaptive observations at many sites

Independently at each site draw a Bernoulli tag of parameter $p$, a mark of law $\tau$ and a uniform stream for $\rho$. Return the mark at tagged sites and the stream limit elsewhere. Prove the product-law identity for the returned values. For a finite history of adaptive queries prove by induction that unqueried independent coordinates retain their product law conditional on the retained history. Each query index must be measurable before its answer. Include independent random permutations and auxiliary signs, and keep the answers from rejected trials in the history. Deduce the conditional moment estimates for the next fresh coordinate at a selected site.

*Needs:* §2.2, Mathlib independence and conditional expectation.

**Check.** If the first attempted fair bit is rejected exactly when it is zero, the rejected bit is conditionally zero. A fresh bit still has conditional mean $1/2$.

## Layer 3: Finite-volume certificates

### 3.1 The event and its measurability

For a Hermitian matrix $H$ on $N$ sites, real energy $E$ and $\eta>0$, fix $b=(B_0,p_-,p_+,q_-)$ with $B_0\ge0$, $0<p_-\le p_+$ and $q_->0$. A certificate consists of a set $S$ with $2|S|\ge N$, a complex diagonal $r$ vanishing off $S$, and a two-sided inverse

$$
\widehat G=(H-E-\eta\operatorname{diag}r)^{-1}.
$$

Require $|r_i|\le B_0$, $p_-\le\operatorname{Im}r_i\le p_+$ and $\operatorname{Im}\widehat G_{ii}\ge q_-$ on $S$. For either hopping sign, prove the existence event Borel in the real site coordinates. For each fixed $S$ impose a lower bound $1/j$ on the determinant modulus, project a closed condition along the compact damping coordinates and take a countable union. Prove invariance under site permutations and diagonal unitary conjugation.

*Needs:* §1.2, Mathlib finite matrices and compact projection.

**Check.** For $H=E\,1$, $S$ all sites and $r_i=i$ (the imaginary unit), $\widehat G=i\,1/\eta$. For $H$ diagonal with an undamped entry equal to $E$, an inverse on the active block alone does not certify the full matrix.

### 3.2 Resolvent updates and the preliminary sweep

Use the periodic torus of side $L_m=4^{20m}$ and size $N=L_m^d$. For a standardized law and $0<g\le1/2$ put

$$
n_0=\lfloor\log_4(g^{-2})\rfloor,\quad
s_n=g^2 4^{n_0-n},\quad \eta=s_m,\quad t_n=s_n+\eta,\quad m\ge4n_0.
$$

At energy $E\in I_d(e)$ start with negative hopping and zero diagonal potential. Develop the homogeneous Fourier estimates for the periodic resolvent, including the small energy shell in dimension three. At scale $t$ write $G=(M-t\operatorname{diag}r)^{-1}$ for the current real symmetric matrix $M$ with energy subtracted. Put $h=\sqrt t\,G$, $F_{ij}=|h_{ij}|^2$, $K_{ij}=h_{ij}^2$, $p_i=\operatorname{Im}r_i$, $q_i=\operatorname{Im}G_{ii}$. Prove $Fp=q$, compute the Laplacian form $\operatorname{diag}(p_i q_i)-\operatorname{diag}(p)F\operatorname{diag}(p)$ and control its inverse on zero-sum charges. Establish the initial bounds used below, including $\|K\|\le1/10$ and the fourth-power row estimates. Treat the Schur inverse, the row identities and their restriction to surviving indices as separate matrix lemmas.

Choose a sufficiently small tag probability depending on the dimension. At $t=t_{n_0}$ insert the full values at accepted tagged sites and eliminate them. Record the following output of the preliminary sweep (Lemma 3 of the preprint).

- At most $N/8$ sites are terminal. In the collapsed metric, an edge touching a terminal site has length zero and every other edge has length one. Distances after eliminating terminals are at least $0.98$ times the original distance minus $\lceil t^{-\nu}\rceil$, where $\delta=0.01$ and $\nu=10^{-5}\delta/d$.
- Active values are numerically zero. Coupled sites retain fresh inputs. Only failed tiles of side $4^{6n_0}$ may remain pending. Bound each tile’s conditional failure probability by $\exp(-4^{c n_0})$ for some $c>0$.
- On survivors the maximum fourth-power row sum of $h$ is $o(t^{1+\delta})$, the maximum $|G_{ii}-r_i|$ is $O(t^{0.42\delta})$ and the norm of $K$ increases by at most $t^{0.10\delta}$. The inverse form agrees with the initial form on zero extensions up to relative error $O(t^{0.10\delta})$.

Make the estimates uniform over $E$ and admissible $m$ as $n_0$ increases. Retain all observations required by §2.3 during any rollback. Prove a measurable reset of the damping to $r_i=G_{ii}$ at fixed scale, with change bounded by $t^{0.35\delta}$ in supremum norm, before the first ordinary sweep.

*Needs:* §2.3, §3.1, Mathlib finite Fourier analysis and linear algebra.

### 3.3 Ordinary sweeps, clearing and the last update

For $n_0\le n<m$ set $k=n-n_0$, $\theta=t_{n+1}/t_n$ and $w=1-\theta$. Split a site into two coordinates, eliminate the first and retain damping $t_{n+1}r$. Prove the physical increment is $gD_{k+1}$ and the normalized scalar $gD_{k+1}/\sqrt w$ has conditional mean zero, second moment $t_n$ and absolute value at most $C\sqrt{t_n}(1+\log(1/t_n))^2$. In preparatory updates use second moment $t-\eta$ where $\eta/t=O(t)$. Derive the stopped drift and quadratic variation bounds with this logarithmic loss. Prove the matrix martingale estimate used for the operator norm, with conditional variance and bounded jumps, and obtain failure probability at most $\exp(-t^{-c})$ for a fixed positive exponent at sufficiently small $t$.

Control the Schur updates to preserve the inverse-form estimates and damping bounds, to return the lag to $O(t^{0.42\delta})$ and the fourth-power row sums below $(\theta t)^{1+\delta}$. For pending sites, group nearby failures at stage $j$ using distance at most $4^{8j}$. Complete their unrevealed diagonal entries measurably. Use atomlessness to discard the zero determinants of the nontrivial diagonal polynomials. Prove that the probability of a pending site after $J_0=\lfloor m/2\rfloor$ is at most $N\exp(-4^{c'J_0})$ for some $c'>0$ by counting histories of failed components.

At $t_m=2\eta$ use $\sqrt 2 g(X-M_{m-n_0})$. Verify conditional variance $2\eta$ and install the true remaining potential. Prove that the final compression agrees with the full inverse by transitivity of Schur complementation, at least half the sites survive and their imaginary diagonal has a strictly positive common lower bound.

*Needs:* §2.2, §2.3, §3.2, Tau Ceti scalar martingale concentration.

**Check.** $1/4\le\theta\le5/8$ and $w t_n=3s_n/4$. The full remainder has variance $4^{-(m-n_0)}$. Using only the next increment would leave a quarter of that variance unrevealed.

### 3.4 The periodic theorem

For $d\ge3$, $0<e<1/100$ and a standardized bounded compactly supported density, prove there exists $0<c\le1/2$ such that for every $0<g<c$ there is **one** tuple $b$ with

$$
\forall E\in I_d(e),\qquad
\lim_{m\to\infty}\mu^{\otimes N}\{V:H_{m,gV}\text{ has a certificate at }(E,s_m,b)\}=1 .
$$

Here $H_{m,gV}$ uses positive hopping and the original site samples. Prove the limit by combining the pending-site estimate with the late-trial bound $C(m+1)N\exp(-4^{cJ_0})$. Push success down to the original product law using measurability and remove the hopping sign by parity. Deduce probability at least $1/2$ for all $m\ge m_0(E)$. For standardized laws with fixed support and density bounds prove that $c$ can be chosen uniformly, tracking the constants from Layer 2.

*Needs:* §1.2, §2.3, §3.1, §3.3.

## Layer 4: From finite certificates to spectral purity

### 4.1 One-site averaging and the resonant rank bound

For real diagonal parameter $s$ at one site and all other coordinates fixed, derive $G_{xx}^{(s)}(z)=(s-F(z))^{-1}$ where $F(z)=z+\langle v,(H^{(x)}-z)^{-1}v\rangle$ and $v$ is the hopping vector. For $\operatorname{Im}z>0$ prove $\operatorname{Im}F(z)>0$ and the integral of $\operatorname{Im}G_{xx}^{(s)}(z)$ over real $s$ is $\pi$. By Poisson inversion, averaging the scalar spectral measure against a density bounded by $M$ gives a measure dominated by $M\,dx$. Prove this for both the finite and infinite operators. On the torus deduce $\mathbb E\operatorname{rank} Q\le2M\epsilon\eta N$ for the spectral projection $Q$ on $[E-\epsilon\eta,E+\epsilon\eta]$. For actual site values $gV$ take $M=B/g$.

*Needs:* §1.3, Tau Ceti Herglotz–Nevanlinna representation.

### 4.2 Comparing dampings without conditioning on success

For fixed $E$ discard the null event that $H_m-E$ or one of its nonempty principal submatrices is singular. On the certificate event, let $S_0$ be the Schur complement onto the active sites. For $c=\min(p_-,q_-)$ and $C=\max(1,B_0)$, dissipativity and the resolvent identity give $\eta\|(S_0-i\eta)^{-1}\delta_j\|^2\ge c/[C(1+(C+1)/c)^2]$ for every active $j$. Compress $(H_m-E)^{-1}$ to the active sites, compare with the compression after removing $Q$ and apply $f(u)=u/(1-i\eta u)$. Bound the difference in rank by $\operatorname{rank} Q$ and in norm by $2/\eta$. Prove that for a constant $\beta>0$ depending only on the certificate bounds, $0<\epsilon\le1$, $q_i^{(m)}=\operatorname{Im}(H_m-E-i\eta)^{-1}_{ii}$ and $\Phi(u)=\min(2(1+\epsilon^{-2})u,\beta)$,

$$
\frac1N\sum_i\Phi(q_i^{(m)})\ge
\frac\beta2\,\mathbf1_{\rm certificate}-\frac8{\eta N}\operatorname{rank}Q .
$$

Use the unconditional rank bound and translation invariance with $\epsilon=\min(1,\beta/(128M))$ to get $\mathbb E\Phi(q_0^{(m)})\ge\beta/8$ for sufficiently large $m$.

*Needs:* §3.4, §4.1.

### 4.3 Boundary values and propagation to all sites

Couple the finite and infinite configurations on a common central cube. Prove by conjugation with a truncated exponential weight and a boundary resolvent identity that the diagonal error is bounded by $C_dL_m^{d-1}\eta^{-2}\exp(-c_d\eta L_m)$, which tends to zero at $\eta=s_m$. Establish finite boundary limits of the matrix elements for almost every energy by scalar representation and polarization. Bounded convergence applied to $\Phi$ gives positive probability of a positive imaginary boundary value at the origin for almost every fixed energy in the window.

Show that each off-diagonal entry is of bounded type and is nonzero almost everywhere on the boundary. Its first nonzero coefficient at infinity counts shortest paths up to sign. Use boundary uniqueness, Fubini, the countability of site pairs and ergodicity of the independent shift to get positivity at some site almost surely. For each pair $x\ne y$, condition off $x$ and prove by the rank-one formula that at most one value of the diagonal at $x$ can give $q_x>0$ and $q_y=0$ when the cross entry is nonzero. Atomlessness propagates positivity to every site.

*Needs:* §1.2, §4.1, §4.2, Mathlib ergodic theory and complex analysis.

### 4.4 Removing singular mass

For almost every complementary configuration at $x$, construct the Borel set of energies in $I_d(e)$ where the cavity function $F$ has a finite boundary value with positive imaginary part. Use rational heights and continuity to express boundary convergence measurably. Prove this set has full Lebesgue measure using §4.3, Fubini and the one-site formula. On it the diagonal Green function has finite boundary values for **every** $s$. Deduce absolute continuity there by a Poisson integral covering argument. Its complement depends only on the other sites, so §4.1 gives zero spectral mass there for almost every $s$.

Intersect over the sites and apply the total-set criterion. Identify the density at the origin almost everywhere with $\pi^{-1}\operatorname{Im}G_{00}(E+i0)$ and obtain strictly positive mass on every nonempty open subinterval on the same event.

*Needs:* §1.3, §4.1, §4.3.

**Check.** The measure $1_{(0,1)}\,dx+\delta_{1/2}$ has positive density almost everywhere on $(0,1)$ and still has singular mass. The averaging step is essential.

## Layer 5: The interval theorems

### 5.1 A fixed site distribution

For each $d\ge3$, $0<e<1/100$ and bounded compactly supported density $\mu$, prove there exists $\lambda_*(d,\mu,e)>0$ such that for each fixed $0<\lambda<\lambda_*$, almost surely on any realization of the independent field, with $J=I_d(e)+\lambda a_\mu$,

$$
J\subseteq\sigma(H),\qquad P(J)\ell^2(X_d)\subseteq\mathcal H_{\rm ac}(H),\qquad
\nu_{\delta_0}((a,b))>0\quad(a<b,\ (a,b)\subseteq J).
$$

Restore scale, sign and mean in the scalar measures as well as in the spectrum. For $J=(\alpha,\beta)$ apply $t\mapsto\max(0,\min(t-\alpha,\beta-t))$ to $\delta_0$ by functional calculus to give a nonzero vector with globally absolutely continuous spectral measure.

*Needs:* §1.1, §1.2, §1.3, §4.4.

### 5.2 A uniform threshold

Fix $d\ge3$, $0<e<1/100$ and $R,B>0$. Prove there exists $\lambda_*(d,R,B,e)>0$ such that for **every** $\mu\in\mathcal D(R,B)$ and each fixed $0<\lambda<\lambda_*$ the entire conclusion of §5.1 holds. Take the standardized threshold $c$ of §3.4 for the bounds in §1.1 and use $c/R$. The starting volume, the certificate bounds and the full-measure event may depend on the law. Keep the energy dependence of the starting volume and the coupling dependence of the event explicit.

*Needs:* §1.1, §3.4, §5.1.

## Worked examples

- For the uniform distribution on $[-1,1]$ the mean is zero, the variance is $1/3$ and the standardized coupling is $\lambda/\sqrt3$. For actual site values uniform on $[a,b]$ take coupling $(b-a)/2$ against the uniform law on $[-1,1]$ and translate the band by $(a+b)/2$.
- Density $1/2$ on $[-2,-1]\cup[1,2]$, zero elsewhere, gives a symmetric law in $\mathcal D(2,1/2)$ with a gap in its support. The same threshold works for every other law in that class.
- For $d=3$ and $e=1/200$ the unshifted band is $(-6+1/400,-6+1/200)$. At $d=4$ it is $(-8+1/200,-8+1/100)$, independently of $e$.

## Scope and ownership

This roadmap owns the bounded lattice model, the finite posterior construction, adaptive site observations, periodic certificates, finite-to-infinite comparison and the uniform weak-disorder result. Develop the matrix estimates and averaging lemmas with general finite index sets or distinguished unit vectors wherever the lattice is unused. Keep their general statements independent of a particular decomposition algorithm.

The abstract spectral theorem, the spectral subspaces and their interval criteria remain with **SchrodingerOperatorsAndSpectralTypes** and its suppliers. This roadmap supplies the bounded-operator moment identification and the specific transfer from lattice basis vectors. Continuum models, unbounded site distributions, singular site laws, localization and mobility edges are outside its scope.

The reference development is evidence for the proof strategy. The interfaces above are intended for the current Tau Ceti library. No copying of the reference proof tree or change to a supplier’s API is required.

## Exact supplier contracts

### From Mathlib

Use the counting-space `lp` construction with exponent two, bounded complex linear maps, finite Hermitian matrices, spectral calculus, Lebesgue decomposition, finite and countable product measures, independence and conditional expectation. Use the existing analytic, finite Fourier and ergodic infrastructure. Prove the independent-shift ergodicity instance, the quantitative Fourier estimates, the matrix concentration bound and the boundary estimates here wherever the available general theorems stop short.

### From SchrodingerOperatorsAndSpectralTypes

Use §1.1 for normalized vector measures with the resolvent identity and unitary transport, §1.2 for the type projections, §1.4 for the absolutely continuous subspace and §1.5 for the interval criterion. Pass a bounded self-adjoint operator to the everywhere-defined partial operator. Multiply the supplier’s resolvent by $-1$ before using the Green function formulas in this roadmap.

### From Tau Ceti’s spectral library

Use `TauCeti.Analysis.InnerProductSpace.ProjValMeasure.Basic` for `TauCeti.ProjValMeasure ℝ H`, `P.diag u` and `P.proj B hB`. Use the sibling modules `SpectralType` and `AcSpectrum` for the absolutely continuous subspace and `P.acSpectrum volume`. The latter’s `subset_acSpectrum_iff_of_isOpen` identifies inclusion on open sets. Separately prove the stronger all-vector restriction assertion in §1.3.

### From Tau Ceti’s complex analysis and probability libraries

Use `TauCeti.Analysis.Complex.Pick.Nevanlinna` for `TauCeti.exists_isFiniteMeasure_eq_nevanlinnaKernel_add`. Derive the boundary and spectral averaging statements in Layer 4 for the specified transforms. Use `TauCeti.Probability.Moments.Bernstein.Freedman` for `TauCeti.Probability.freedman` in scalar estimates. The operator-norm estimates in §3.3 require a separate matrix argument.

## References

1. Adam Henriksson, [*Random Schrödinger operators and the existence of absolutely continuous spectrum in the Anderson model*](https://zenodo.org/records/25510154), preprint and Lean formalization (2026). Lemma 2 gives the representation, Lemmas 3–4 control the sweeps, Proposition 5 gives the finite-volume theorem, and Theorem 1 and Corollary 6 give the interval results.
2. OpenAI, [*Absolutely continuous spectrum for weak-disorder Anderson models in dimensions at least three*](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/Absolutely-Continuous-Spectrum-for-Weak-Disorder-Anderson-Models-in-Dimensions-at-Least-Three-September-23-2026/paper.pdf), 23 September 2026, especially Sections 3–9. [Certificate definitions and supporting Lean sources](https://github.com/openai/math/tree/adc7f1241b42e322a6451854ab7e4b4c146bf78a/lean).
3. Yao Xu, [*anderson-ac-lean4*](https://github.com/cadamcat/anderson-ac-lean4/tree/27247591f6ccabad193e530c2babcffe4fc7fd96), formalization for uniform disorder. The proof adapts this work under the [Apache License 2.0](https://github.com/cadamcat/anderson-ac-lean4/blob/27247591f6ccabad193e530c2babcffe4fc7fd96/LICENSE), including material from [LeanPool and Spectra](https://github.com/LeanPool/lean-pool/tree/e41941e04db5ee7cce773e64203765566b04a416) and [Tau Ceti](https://github.com/TauCetiProject/TauCeti/tree/1892f4f4d83ca0f67f88a6add28b2cea82747f32).
4. Barry Simon, *Schrödinger operators in the twenty-first century*, Mathematical Physics 2000, pp. 283–288, Example 2.1 and Problem 1.
5. B. Simon and T. Wolff, *Singular continuous spectrum under rank one perturbations and localization for random Hamiltonians*, Comm. Pure Appl. Math. 39 (1986), 75–90. J. A. Tropp, *Freedman’s inequality for matrix martingales*, Electron. Commun. Probab. 16 (2011), 262–270.

In the accompanying Lean archive, §3.4 corresponds to `Anderson.raw_proposition_five`, §5.1 to `Anderson.ac_interval` and §5.2 to `Anderson.corollary_six`. The archive’s `Verification/Statements.lean` shows when the coupling threshold and certificate bounds are chosen. The full fixed-law statement includes the translated endpoints and the positive origin mass.

## Versions

[v1](https://zenodo.org/records/25262470) · [v2](https://zenodo.org/records/25422745) · [v3](https://zenodo.org/records/25437845) · [v4](https://zenodo.org/records/25507150) · [v5](https://zenodo.org/records/25508446) · [v6](https://zenodo.org/records/25510154)
