# Roadmap: Chern–Simons matrix integrals and torus-knot invariants

**Summary.** In three-dimensional Chern–Simons theory on the three-sphere, partition functions and
torus-knot/link Wilson-loop expectation values reduce to finite-dimensional Gaussian matrix
integrals with hyperbolic-sine Vandermonde weights, originally obtained from surgery and
quantum-group invariants by Lawrence–Rozansky and Mariño and derived by localization by
Beasley–Witten, Beasley, and Kapustin–Willett–Yaakov. This roadmap develops the
finite-dimensional theory of these $SU(2)$ and $U(N)$ matrix integrals over both Euclidean real
parameters and rotated steepest-descent contours, evaluates them in closed form without
fractional-power branch cuts, and proves their exact agreement with the Jones, Alexander
(Melvin–Morton–Rozansky), modular $(S, T)$, colored Reshetikhin–Turaev, and $\mathfrak{sl}_N$
HOMFLY invariants of torus knots and the Hopf link.

The headline theorems are these.

- *Exact $SU(2)$ Seifert integral, multi-component link insertions, unknot invariance, and mirror
  symmetry.* For integers $p, q \ge 1$, $d \ge 1$, colors $n_1, \dots, n_d \ge 1$, complex coupling
  $g_s \neq 0$, and contour angle $\theta \in \mathbb{R}$ with
  $\operatorname{Re}(e^{2i\theta}/g_s) > 0$, the one-dimensional Seifert partition integral
  $Z_{p,q}(g_s; \theta)$ and $d$-component Wilson-loop integral
  $W_{p,q}^{(n_1, \dots, n_d)}(g_s; \theta)$ are absolutely Lebesgue integrable,
  $Z_{p,q}(g_s; \theta) \neq 0 \iff e^{g_s} \neq 1$, every single-knot unknot presentation $(1, q)$
  or $(p, 1)$ evaluates after canonical framing to $[n]_v$ at $v = e^{-g_s/2}$, and mirror torus
  knots $T(p, -q)$ on the rotated ray $\theta + \pi/2$ invert the quantum parameter $v \mapsto v^{-1}$.
- *Morton's colored torus-knot formula and Laurent polynomiality.* For all $p, q, n \ge 1$, the
  canonically framed expectation value $\langle W_n(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta)$
  equals Morton's finite sum in integer powers of $v = e^{-g_s/2}$ (avoiding all complex branch
  cuts), which is unconditionally a Laurent polynomial $\widetilde{M}_{p,q}^{(n)} \in \mathbb{Z}[v, v^{-1}]$.
  When $\gcd(p, q) = 1$, $[n]_v$ divides $\widetilde{M}_{p,q}^{(n)}$ in $\mathbb{Z}[v, v^{-1}]$,
  yielding the reduced colored invariant $\widehat{M}_{p,q}^{(n)} \in \mathbb{Z}[t, t^{-1}]$ at
  $t = v^2 = e^{-g_s}$.
- *Equivalence with the Jones polynomial of torus knots.* For coprime $p, q \ge 1$,
  $\operatorname{Re}(e^{2i\theta}/g_s) > 0$, and $e^{2 g_s} \neq 1$, the unknot-normalized
  fundamental ($n = 2$) expectation value equals the Jones polynomial of the closed torus braid
  $T(p, q)$ (and its mirror $T(p, -q)$ on the rotated ray $\theta + \pi/2$) at $t = e^{-g_s}$,
  agreeing with both the Temperley–Lieb Markov trace (up to the exact sign of the loop value
  $\delta = -[2]_v$) and the diagram Jones polynomial. Along the physical steepest-descent ray
  $g_s = -2\pi i / (k + 2)$, $\theta = -\pi/4$ (respectively $+\pi/4$ for $T(p, -q)$), this holds
  for every integer level $k \ge 1$ at $t = e^{2\pi i/(k+2)}$.
- *Melvin–Morton–Rozansky semiclassical limit and Hopf-link modular data.* For coprime
  $p, q \ge 1$, every complex $u$ with $\operatorname{Re}(u) > 0$, and any fixed angle
  $\theta \in \mathbb{R}$ with $\operatorname{Re}(e^{2i\theta}/u) > 0$,
  $$\lim_{n \to \infty} \widehat{W}_{p,q}^{(n)}\!\left(\frac{u}{n}; \theta\right) = \frac{\sinh(pu/2)\sinh(qu/2)}{\sinh(u/2)\sinh(pqu/2)} = \frac{1}{\Delta_{T(p,q)}(e^u)},$$
  where $\Delta_{T(p,q)}$ is the Conway-normalized Alexander polynomial. At $d = 2$, $p = q = 1$,
  the Hopf-link integral $W_{1,1}^{(a+1, b+1)}$ at physical level $\ell = k + 2$ matches the
  unnormalized and normalized type-$A_1$ modular $S$-matrices ($S_{ab}$ and
  $\widetilde{S}_{ab} = \sqrt{2/\ell}\sin((a+1)(b+1)\pi/\ell)$) and inverse ribbon twists $T_{aa}$,
  with exact $S^3$ partition normalization
  $Z_{1,1}(-2\pi i / \ell; -\pi/4) = -4\pi i\, e^{-\pi i/4} e^{-\pi i/\ell}\, \widetilde{S}_{00}$.
- *$U(N)$ matrix model, general Schur Wilson loops, colored RT, and $\mathfrak{sl}_N$ HOMFLY.* For
  $N, p, q \ge 1$ and any partition $\lambda$ of length $\ell(\lambda) \le N$, the $N$-dimensional
  Seifert matrix integral $Z_{U(N)}(p, q; g_s; \theta)$ and general Schur-polynomial Wilson loop
  $W_{U(N)}^\lambda(p, q; g_s; \theta)$ evaluate in closed form by the Weyl denominator, a
  self-contained complex Andréief determinant identity, and finite Adams operations $c_{\lambda, p}^\mu$,
  with $p \mid \kappa_\mu$ (for the quadratic Casimir $\kappa_\mu$) preserving branch-cut-free
  integer powers of $v = e^{-g_s/2}$. At $N = 2$, center-of-mass separation recovers $Z_{p,q}$ and
  (after the exact $U(1)$ shift $e^{\frac{(n-1)^2}{4} pq g_s}$ on the unframed ratio cancels under
  canonical framing) $\langle W_n(T(p,q)) \rangle_{\mathrm{can}}$ identically for *all* $n \ge 1$. For coprime
  $p, q \ge 1$, $N \ge 2$, and $\ell(\lambda) \le N - 1$, the unknot-normalized expectation value
  matches the colored Reshetikhin–Turaev invariant at $Q = e^{-g_s}$, and at $\lambda = (1)$
  matches the $\mathfrak{sl}_N$ specialization of the reduced HOMFLY polynomial of the closed torus
  braid (and its diagram HOMFLY polynomial).

This roadmap builds on Mathlib's Gaussian integration, dominated convergence, and Laurent
polynomials, on Tau Ceti's knot-theory library (braid groups, Temperley–Lieb Jones trace, quantum
integers, and reduced HOMFLY polynomial), and on `GeometricTopology` (torus-knot Jones/Alexander
and diagram HOMFLY bridges), `QuantumGroupModularData` (type-$A_1$ modular $(S, T)$ data), and
`DAHAQuantumInvariants` (colored Reshetikhin–Turaev torus-knot invariants).

Layer 1 develops rotated complex Gaussian integrals, the $SU(2)$ Seifert and multi-component
Wilson-loop integrals, nonvanishing criteria, unknot framing invariance, and mirror symmetry.
Layer 2 proves the branch-cut-free Morton evaluation, universal and coprime reduced Laurent
polynomiality, and the coprime fundamental specialization at Euclidean couplings and physical
integer levels. Layer 3 bridges the $SU(2)$ matrix integral to the Jones trace and diagram Jones
polynomial, proves the Melvin–Morton–Rozansky Alexander limit, and connects the Hopf link and
$S^3$ partition integral to type-$A_1$ modular data. Layer 4 constructs the $U(N)$ Seifert matrix
integral and general Schur-polynomial Wilson loops via finite Adams operations and Andréief,
proves the all-$n$ $N = 2$ reduction to $SU(2)$, and proves the colored RT and $\mathfrak{sl}_N$
HOMFLY comparisons.

## Conventions

1. **Contour, coupling, variables, and mirror sign.** Fix a coupling $g_s \in \mathbb{C}^\times$,
   integers $p \ge 1$ and $q \in \mathbb{Z} \setminus \{0\}$, and a contour rotation angle
   $\theta \in \mathbb{R}$ parametrizing the ray $\Gamma_\theta = e^{i\theta}\mathbb{R}$ under the
   strict convergence condition $\operatorname{Re}(e^{2i\theta}/(pq g_s)) > 0$ (equivalently
   $\operatorname{Re}(e^{2i\theta}/g_s) > 0$ when $q \ge 1$, and
   $\operatorname{Re}(e^{2i\theta}/g_s) < 0$ when $q \le -1$). For fixed $g_s$, the admissible rays
   for $T(p, q)$ and its mirror $T(p, -q)$ are mutually exclusive and related by the quarter-turn
   $\theta \mapsto \theta + \pi/2$, which preserves
   $\operatorname{Re}(e^{2i(\theta + \pi/2)} / (p(-q)g_s)) = \operatorname{Re}(e^{2i\theta}/(pq g_s)) > 0$.
   Set
   $$v := e^{-g_s/2}, \qquad t := v^2 = e^{-g_s}.$$
   All Laurent-polynomial identities are expressed in integer powers (`zpow`) of $v$ or $t$, never
   via complex fractional powers `Complex.cpow`, so every theorem holds without branch-cut
   restrictions on $\operatorname{Im}(g_s)$.
2. **Physical integer-level Stokes rays.** At integer level $k \in \mathbb{N}$ (with $SU(2)$ dual
   Coxeter shift $\ell := k + 2$), take $g_s = -2\pi i / \ell$. For positive torus knots $T(p, q)$
   ($p, q \ge 1$), take $\theta = -\pi/4$, so $e^{2i\theta}/g_s = \ell/(2\pi) > 0$, giving
   $v = e^{\pi i / \ell}$ and $t = e^{2\pi i / \ell}$. For mirror torus knots $T(p, -q)$
   ($p, q \ge 1$) at the same $g_s$, take $\theta = +\pi/4$.
3. **$SU(2)$ Weyl characters and quantum integers.** For $n \in \mathbb{N}$ (dimension of the
   irreducible representation $V_n$, spin $j = (n - 1)/2$; $n = 1$ trivial, $n = 2$ fundamental),
   use the division-free sums
   $$\chi_n(z) := \sum_{m=0}^{n-1} e^{((n : \mathbb{Z}) - 1 - 2m) z}, \qquad [n]_v := \sum_{m=0}^{n-1} v^{2m - ((n : \mathbb{Z}) - 1)}.$$
   Thus $\chi_1(z) = 1$, $\chi_2(z) = 2\cosh z$, $[1]_v = 1$, and $[2]_v = v + v^{-1} = 2\cosh(g_s/2)$.
4. **$SU(2)$ Seifert and multi-component Wilson-loop integrals.** For $p \ge 1$,
   $q \in \mathbb{Z} \setminus \{0\}$, and a finite list of colors $\mathbf{n} = (n_1, \dots, n_d)$
   ($d \ge 1$, $n_r \ge 1$), define
   $$Z_{p,q}(g_s; \theta) := e^{i\theta} \int_{-\infty}^{\infty} \exp\!\left(-\frac{e^{2i\theta} y^2}{p q g_s}\right) \cdot 4\sinh\!\left(\frac{e^{i\theta} y}{p}\right)\sinh\!\left(\frac{e^{i\theta} y}{q}\right)\, dy,$$
   $$W_{p,q}^{(n_1, \dots, n_d)}(g_s; \theta) := e^{i\theta} \int_{-\infty}^{\infty} \exp\!\left(-\frac{e^{2i\theta} y^2}{p q g_s}\right) \cdot 4\sinh\!\left(\frac{e^{i\theta} y}{p}\right)\sinh\!\left(\frac{e^{i\theta} y}{q}\right) \prod_{r=1}^d \chi_{n_r}\!\left(e^{i\theta} y\right)\, dy.$$
   The single-knot case $d = 1$ is written $W_{p,q}^{(n)}(g_s; \theta)$; the $2$-component Hopf link
   at $(p, q) = (1, 1)$ with alcove labels $a, b \in \mathbb{N}$ ($n_1 = a + 1$, $n_2 = b + 1$) is
   $W_{1,1}^{(a+1, b+1)}(g_s; \theta)$. For a single knot $T(p, q)$, removing the Seifert framing
   factor $e^{pq \cdot C_2(V_n) g_s}$ with $C_2(V_n) = (n^2 - 1)/4$ defines
   $$\langle W_n(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta) := e^{-\frac{(n : \mathbb{Z})^2 - 1}{4} p q g_s} \cdot \frac{W_{p,q}^{(n)}(g_s; \theta)}{Z_{p,q}(g_s; \theta)},$$
   $$\widehat{W}_{p,q}^{(n)}(g_s; \theta) := \frac{\langle W_n(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta)}{\langle W_n(T(1, \operatorname{sgn} q)) \rangle_{\mathrm{can}}(g_s; \theta)},$$
   where using $\operatorname{sgn} q \in \{\pm 1\}$ ensures the unknot denominator converges on the
   exact same admissible ray $\theta$ for both $q \ge 1$ and $q \le -1$ (and evaluates identically
   to $[n]_v = [n]_{v^{-1}}$ in both cases).
   For $d \ge 2$ components, removing the product of Seifert self-framing factors
   $\prod_{r=1}^d e^{\frac{n_r^2 - 1}{4} pq g_s}$ removes *self*-framing only (leaving mutual
   linking writhe intact; for the Hopf link $H_{a,b}$, this is the standard zero-self-framed link
   normalization matching the modular $S$-matrix). Every theorem dividing by $Z_{p,q}$ carries
   `exp g_s ≠ 1`; every theorem dividing by $\langle W_n(T(1, \operatorname{sgn} q)) \rangle_{\mathrm{can}}$
   carries `[n]_v ≠ 0` (at $n = 2$, given `exp g_s ≠ 1`, equivalently `exp (2 * g_s) ≠ 1`).
5. **$U(N)$ Seifert integral and general Schur-polynomial Wilson loops.** For $N \ge 1$, $p \ge 1$,
   and $q \in \mathbb{Z} \setminus \{0\}$, set $a_N := e^{2i\theta}/(2pq g_s)$ (note
   $a_N = \frac{1}{2} a_{SU(2)}$ where $a_{SU(2)} = e^{2i\theta}/(pq g_s)$) and Weyl vector
   $\rho_i := (N + 1)/2 - i$ for $i \in \{1, \dots, N\}$ ($\|\rho\|^2 = N(N^2 - 1)/12$). Define
   $$Z_{U(N)}(p, q; g_s; \theta) := \frac{e^{i N \theta}}{N!} \int_{\mathbb{R}^N} \prod_{i=1}^N \frac{dy_i}{2\pi}\; e^{-a_N \sum_{i=1}^N y_i^2} \prod_{1 \le i < j \le N} 4\sinh\!\left(\frac{e^{i\theta}(y_i - y_j)}{2p}\right)\sinh\!\left(\frac{e^{i\theta}(y_i - y_j)}{2q}\right).$$
   A *partition of length at most $N$* is a nonincreasing tuple
   $\lambda = (\lambda_1 \ge \dots \ge \lambda_N \ge 0)$ in $\mathbb{N}^N$, with size
   $|\lambda| := \sum_{i=1}^N \lambda_i$ and quadratic Casimir invariant
   $$\kappa_\lambda := \sum_{i=1}^N \lambda_i(\lambda_i - 2i + 1) = 2 \sum_{\square \in \lambda} (a'(\square) - l'(\square)), \qquad C_2^{U(N)}(\lambda) := \frac{1}{2}\left(\kappa_\lambda + N|\lambda|\right).$$
   Its $N$-variable Schur polynomial $s_\lambda(x_1, \dots, x_N) \in \mathbb{Z}[x_1, \dots, x_N]$ is
   defined by the bialternant identity
   $$\Delta(x)\, s_\lambda(x) = \det\!\left(x_j^{\lambda_i + N - i}\right)_{1 \le i, j \le N}, \qquad \Delta(x) := \prod_{1 \le i < j \le N} (x_i - x_j).$$
   The colored $U(N)$ Wilson-loop integral $W_{U(N)}^\lambda(p, q; g_s; \theta)$ inserts
   $s_\lambda(e^{e^{i\theta} y_1}, \dots, e^{e^{i\theta} y_N})$ into the integrand of $Z_{U(N)}$,
   and the canonically framed expectation value is
   $$\langle W_\lambda^{U(N)}(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta) := e^{-pq\, C_2^{U(N)}(\lambda)\, g_s} \cdot \frac{W_{U(N)}^\lambda(p, q; g_s; \theta)}{Z_{U(N)}(p, q; g_s; \theta)}.$$
   At the fundamental partition $\lambda = (1, 0, \dots, 0)$, $s_\square(x) = \sum_{r=1}^N x_r$,
   $|\square| = 1$, $\kappa_\square = 0$, and $C_2^{U(N)}(\square) = N/2$.
6. **Tau Ceti knot-theory and modular-data bridges.** In Tau Ceti, `TauCeti.BraidGroup p` is the
   $p$-strand braid group with Artin generators `TauCeti.BraidGroup.sigma (i : Fin (p - 1))`; its
   total space `TauCeti.MarkovBraid` stores `predStrands = p - 1` and
   `braid : BraidGroup (predStrands + 1)`. For $p \ge 1$ and $q \in \mathbb{Z}$, the torus braid on
   $p$ strands with $q$ twists is $\gamma_p^q := (\sigma_0 \sigma_1 \cdots \sigma_{p-2})^q \in B_p$
   (with $\gamma_1^q = 1 \in B_1$; for $q < 0$, $\gamma_p^q$ is conjugate via the Garside half-twist
   $\Delta_p$ to the mirror braid replacing $\sigma_i \mapsto \sigma_i^{-1}$, so its `jonesTrace`
   and `reducedHomfly` equal those of the mirror knot $T(p, q)$). At $a = e^{g_s/4}$, Tau Ceti's
   loop value is `TauCeti.TemperleyLieb.jonesDelta a = -(a² + a⁻²) = -[2]_v`, so
   `TauCeti.MarkovBraid.jonesTrace` carries a minus sign relative to
   $\langle W_2(T(p,q)) \rangle_{\mathrm{can}}$, while the quotient by `jonesDelta` agrees with
   $\widehat{W}_{p,q}^{(2)}$ with no sign flip. Tau Ceti's `TauCeti.MarkovBraid.reducedHomfly`
   satisfies $a P(L_+) - a^{-1} P(L_-) = z P(L_0)$ with $P(\text{unknot}) = 1$ (whose skein relation
   implies the mirror symmetry $P_{\overline{L}}(a, z) = P_L(a^{-1}, -z)$); its $\mathfrak{sl}_N$
   specialization
   `TauCeti.KnotTheory.homflySpecialization` substitutes $a \mapsto q^N$, $z \mapsto q - q^{-1}$,
   and setting $q = v^{-1} = e^{g_s/2}$ matches the canonically framed, unknot-normalized
   fundamental $U(N)$ matrix integral identically (with $g_s \mapsto -g_s$ sending
   $(a, z) \mapsto (a^{-1}, -z)$). For modular data at level $k \in \mathbb{N}$ ($\ell = k + 2$),
   `QuantumGroupModularData §4.3` defines `Labels k = Fin (k + 1)`,
   $S_{ab} = \sin((a+1)(b+1)\pi/\ell)/\sin(\pi/\ell)$,
   `normalizedS k a b` $= \texttt{sMat}_{ab} = \sqrt{2/\ell}\sin((a+1)(b+1)\pi/\ell)$, and
   `inverseTwist k a` $= T_{aa} = e^{-\pi i a(a+2)/(2\ell)}$.

## Layer 1: Rotated complex Gaussian integrals and the SU(2) Seifert integral

### 1.1 Complex Gaussian integrals on rotated rays

Build a reusable complex Gaussian contour-integral API extending Mathlib's real and complex
Gaussian integrals. For $a, b \in \mathbb{C}$ with $\operatorname{Re}(a) > 0$, prove absolute
Lebesgue integrability of $y \mapsto \exp(-a y^2 + b y)$ on $\mathbb{R}$ and establish the exact
evaluation
$$\int_{-\infty}^{\infty} e^{-a y^2 + b y}\, dy = \left(\frac{\pi}{a}\right)^{\!1/2} e^{b^2 / (4a)},$$
using the principal square root on the open right half-plane $\operatorname{Re}(a) > 0$, together
with nonvanishing of the prefactor and continuity/holomorphicity in $(a, b)$. Prove linearity over
finite exponential polynomials $y \mapsto e^{-a y^2} \sum_{j \in s} c_j e^{b_j y}$ and prove both
forms of contour-rotation invariance for fixed $g_s \in \mathbb{C}^\times$:

1. **Single-integral invariance on connected components:** On any connected component of
   $\{\theta \in \mathbb{R} : \operatorname{Re}(e^{2i\theta}/g_s) > 0\}$ (intervals of length
   $\pi/2$ modulo $\pi$), $e^{i\theta} \int_{\mathbb{R}} e^{-e^{2i\theta} y^2/g_s} \sum_j c_j e^{b_j e^{i\theta} y}\, dy$
   is constant in $\theta$, and shifting $\theta \mapsto \theta + \pi$ negates the integral.
2. **Unconditional ratio invariance:** For *any* two admissible angles $\theta_1, \theta_2 \in \mathbb{R}$
   with $\operatorname{Re}(e^{2i\theta_k}/g_s) > 0$ (regardless of connected component), the ratio of
   two rotated exponential-polynomial Gaussian integrals (with nonvanishing denominator) is
   unconditionally independent of $\theta$.
3. **Mirror quarter-turn symmetry:** Replacing $(g_s, \theta) \mapsto (-g_s, \theta + \pi/2)$
   preserves $\operatorname{Re}(e^{2i\theta}/g_s) > 0$ and maps $e^{2i\theta}/g_s$ identically to
   itself.

*Needs:* Mathlib `MeasureTheory.Integrable`, `integral_gaussian_complex`
(`Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral`), and `integral_cexp_quadratic`
(`Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform`).

**Checks.**
- *Real positive axis.* At $\theta = 0$, $a > 0$, $b = 0$, the formula specializes to $\sqrt{\pi / a}$
  (by evaluation).
- *Stokes rays.* At $g_s = -2\pi i / (k + 2)$, $\theta = -\pi/4$ gives
  $\operatorname{Re}(e^{2i\theta}/g_s) = (k + 2)/(2\pi) > 0$, and $\theta + \pi/2 = +\pi/4$ gives
  $\operatorname{Re}(e^{2i(\theta+\pi/2)}/(-g_s)) = (k + 2)/(2\pi) > 0$ for every $k \in \mathbb{N}$.
- *Sign flip under $\theta \mapsto \theta + \pi$.* Shifting $\theta$ by $\pi$ leaves $a = e^{2i\theta}/(pq g_s)$
  unchanged while negating $e^{i\theta}$; both $Z_{p,q}$ and $W_{p,q}^{(n_1, \dots, n_d)}$ negate,
  so every ratio $W / Z$ is unconditionally invariant across all admissible $\theta \in \mathbb{R}$.

### 1.2 The SU(2) Seifert partition integral and multi-component Wilson-loop integrals

Define `su2Character`, `quantumNat` (and prove its bridge `quantumNat n v = TauCeti.quantumInteger v n`
for $v \neq 0$, $v^2 \neq 1$), `su2PartitionIntegral` ($Z_{p,q}$), and the multi-component
`su2MultiWilsonIntegral` ($W_{p,q}^{(n_1, \dots, n_d)}$, with single-knot specialization
`su2WilsonIntegral` at $d = 1$) for $p \ge 1$, $q \in \mathbb{Z} \setminus \{0\}$, and
$\mathbf{n} : \mathrm{List}\,\mathbb{N}$. Whenever $\operatorname{Re}(e^{2i\theta}/(pq g_s)) > 0$:

1. Prove Lebesgue integrability of the integrands of $Z_{p,q}(g_s; \theta)$ and
   $W_{p,q}^{(n_1, \dots, n_d)}(g_s; \theta)$.
2. Prove the closed-form partition-integral evaluation, with $a := e^{2i\theta}/(pq g_s)$:
   $$Z_{p,q}(g_s; \theta) = 2 e^{i\theta} \left(\frac{\pi}{a}\right)^{\!1/2} e^{\frac{p^2 + q^2}{4pq} g_s} \left(e^{g_s/2} - e^{-g_s/2}\right).$$
3. Prove the exact nonvanishing criterion: $Z_{p,q}(g_s; \theta) \neq 0 \iff e^{g_s} \neq 1$.
   Deduce in particular $Z_{p,q}(g_s; 0) \neq 0$ for all real $g_s > 0$ ($q \ge 1$), and
   $Z_{p,q}(-2\pi i / (k + 2); -\pi/4) \neq 0$ for every $k \in \mathbb{N}$ ($q \ge 1$; and at
   $\theta = +\pi/4$ for $q \le -1$).
4. Prove the symmetry $Z_{p,q}(g_s; \theta) = Z_{q,p}(g_s; \theta)$ and
   $W_{p,q}^{(n_1, \dots, n_d)}(g_s; \theta) = W_{q,p}^{(n_1, \dots, n_d)}(g_s; \theta)$ (for
   $p, q \ge 1$), permutation invariance in $(n_1, \dots, n_d)$, the trivial-representation
   identity $W_{p,q}^{(1)}(g_s; \theta) = Z_{p,q}(g_s; \theta)$ (and dropping any $1$ from
   $\mathbf{n}$), and unconditional independence of $W_{p,q}^{(n_1, \dots, n_d)} / Z_{p,q}$ from
   the admissible contour angle $\theta$.

*Needs:* §1.1; Tau Ceti `TauCeti.QuantumGroups.QuantumInteger.Basic`.

**Checks.**
- *Vanishing partition integral at $e^{g_s} = 1$.* At $g_s = 2\pi i$ with $\theta = \pi/4$ and
  $p, q \ge 1$, $\operatorname{Re}(e^{2i\theta}/(pq g_s)) = 1/(2\pi pq) > 0$ so the integral
  converges, yet $e^{g_s} = 1$ and $Z_{p,q}(2\pi i; \pi/4) = 0$ (confirming `exp g_s ≠ 1` is
  genuinely necessary).
- *Trivial representation.* For all $p \ge 1$, $q \in \mathbb{Z} \setminus \{0\}$, and
  $e^{g_s} \neq 1$, $W_{p,q}^{(1)}(g_s; \theta) / Z_{p,q}(g_s; \theta) = 1$, and
  $W_{p,q}^{(n_1, \dots, n_d, 1)} = W_{p,q}^{(n_1, \dots, n_d)}$.

### 1.3 Canonical framing, unknot invariance, and mirror symmetry

Define the canonically framed single-knot expectation value
$\langle W_n(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta)$ and the unknot-normalized invariant
$\widehat{W}_{p,q}^{(n)}(g_s; \theta)$. Prove:

1. **Exact cancellation of Gaussian prefactors:** For $p \ge 1$, $q \in \mathbb{Z} \setminus \{0\}$,
   $n \ge 1$, $\operatorname{Re}(e^{2i\theta}/(pq g_s)) > 0$, and $e^{g_s} \neq 1$, the common
   prefactor $2 e^{i\theta}(\pi/a)^{1/2} e^{\frac{p^2 + q^2}{4pq} g_s}$ cancels identically from
   $\langle W_n(T(p,q)) \rangle_{\mathrm{can}}$, leaving a rational function of $v = e^{-g_s/2}$
   unconditionally independent of $\theta$.
2. **All Seifert unknot presentations:** For every $q \in \mathbb{Z} \setminus \{0\}$ and $n \ge 1$
   (and symmetrically for $(p, 1)$ with $p \ge 1$), prove by telescoping of the finite sum that
   $$\langle W_n(T(1, q)) \rangle_{\mathrm{can}}(g_s; \theta) = [n]_v, \qquad \langle W_n(T(p, 1)) \rangle_{\mathrm{can}}(g_s; \theta) = [n]_v.$$
   Hence $\widehat{W}_{1,q}^{(n)}(g_s; \theta) = \widehat{W}_{p,1}^{(n)}(g_s; \theta) = 1$ whenever
   $[n]_v \neq 0$.
3. **Quantum-dimension nonvanishing:** Prove $[n]_v \neq 0 \iff e^{n g_s} \neq 1$ (given
   $e^{g_s} \neq 1$). Specialize to $n = 2$ ($[2]_v \neq 0 \iff e^{2 g_s} \neq 1$, holding for all
   real $g_s > 0$ and all physical levels $k \ge 1$) and to the integrable alcove
   $1 \le n \le k + 1$ at level $k$.
4. **Mirror symmetry for $T(p, -q)$:** For all $p, q, n \ge 1$, $\operatorname{Re}(e^{2i\theta}/g_s) > 0$,
   and $e^{g_s} \neq 1$, prove (noting that both sides share the convergent Gaussian coefficient
   $e^{2i(\theta + \pi/2)}/(-pq g_s) = e^{2i\theta}/(pq g_s)$ with positive real part)
   $$\langle W_n(T(p, -q)) \rangle_{\mathrm{can}}(g_s; \theta + \pi/2) = \langle W_n(T(p, q)) \rangle_{\mathrm{can}}(-g_s; \theta + \pi/2),$$
   and hence $\widehat{W}_{p, -q}^{(n)}(g_s; \theta + \pi/2) = \widehat{W}_{p, q}^{(n)}(-g_s; \theta + \pi/2)$
   whenever $[n]_v \neq 0$ (inverting $v \mapsto v^{-1}$ and $t \mapsto t^{-1}$).

*Needs:* §1.2.

**Checks.**
- *Level $k = 0$ boundary degeneracy.* At $g_s = -\pi i$, $\theta = -\pi/4$, $Z_{1,1} \neq 0$ while
  $\langle W_2(T(1,1)) \rangle_{\mathrm{can}} = [2]_i = i + i^{-1} = 0$, confirming that
  $1 \le k$ (and `exp (2 * g_s) ≠ 1`) cannot be dropped at $n = 2$.
- *Unknot at $n = 3$, $q = 5$.* $\langle W_3(T(1, 5)) \rangle_{\mathrm{can}}(g_s; 0) = v^{-2} + 1 + v^2$
  for all real $g_s > 0$.
- *Mirror trefoil at physical level $k = 3$.* At $g_s = -2\pi i / 5$, $\theta = +\pi/4$,
  $\widehat{W}_{2, -3}^{(2)}(-2\pi i / 5; +\pi/4) = t^{-1} + t^{-3} - t^{-4}$ ($t = e^{2\pi i / 5}$),
  the complex conjugate of $\widehat{W}_{2, 3}^{(2)}(-2\pi i / 5; -\pi/4)$.

## Layer 2: Morton's colored torus-knot sum and the Jones specialization

### 2.1 Branch-cut-free evaluation against Morton's finite sum

Define Morton's algebraic torus-knot sum as a Laurent-rational expression in integer powers (`zpow`)
of $v \in \mathbb{C}^\times$ (with $v^2 \neq 1$):
$$M_{p,q}^{(n)}(v) := \frac{1}{v - v^{-1}} \sum_{m=0}^{n-1} v^{pq(n - 1 + 2m(n - 1 - m))} \left( v^{(p - q)(2m - (n - 1)) + 1} - v^{(p + q)(2m - (n - 1)) - 1} \right).$$
Prove:

1. **Exact matrix-integral evaluation:** For all $p, q, n \ge 1$, $\operatorname{Re}(e^{2i\theta}/g_s) > 0$,
   and $e^{g_s} \neq 1$,
   $$\langle W_n(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta) = M_{p,q}^{(n)}(e^{-g_s/2}), \qquad \langle W_n(T(p,-q)) \rangle_{\mathrm{can}}(g_s; \theta + \pi/2) = M_{p,q}^{(n)}(e^{g_s/2}).$$
2. **Universal Laurent polynomiality and symmetry:** For **all** $p, q, n \ge 1$ (without requiring
   coprimality), prove $M_{p,q}^{(n)}(v) = M_{q,p}^{(n)}(v)$ and prove that $v - v^{-1}$ divides
   the numerator in $\mathbb{Z}[v, v^{-1}]$ (every summand vanishes at $v = 1$, and at $v = -1$ the
   two exponents differ by $2q(2m - (n-1)) - 2 \in 2\mathbb{Z}$), yielding a canonical Laurent
   polynomial $\widetilde{M}_{p,q}^{(n)} \in \mathbb{Z}[v, v^{-1}]$ whose evaluation at $e^{-g_s/2}$
   equals $\langle W_n(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta)$ whenever $e^{g_s} \neq 1$.
3. **Coprime reduced Laurent polynomiality:** For **coprime** $p, q \ge 1$ and all $n \ge 1$, prove
   that $[n]_v$ divides $\widetilde{M}_{p,q}^{(n)}(v)$ in $\mathbb{Z}[v, v^{-1}]$ and that the
   quotient $\widehat{M}_{p,q}^{(n)} := \widetilde{M}_{p,q}^{(n)} / [n]_v$ has exclusively even
   powers of $v$, hence defines a canonical Laurent polynomial in $\mathbb{Z}[t, t^{-1}]$ at
   $t = v^2 = e^{-g_s}$. Prove divisibility by $[n]_v$ by verifying vanishing at every $v$ whose
   square $v^2$ is a primitive $d$-th root of unity ($d \mid n$, $d \ge 2$ — equivalently every
   primitive $r$-th root of unity with $r \mid 2n, r \ge 3$, covering both $\Phi_d$ and $\Phi_{2d}$
   for odd $d$) via the Chinese Remainder Theorem when $d$ shares prime factors with both $p$ and
   $q$ (e.g., $p = 2, q = 3, n = 6, d = 6$, where the two sub-sums vanish independently).
4. **Color $n = 3$ Rosso–Jones cross-check:** Compute
   $\widehat{M}_{2,3}^{(3)}(t) = t^2 + t^5 - t^7 + t^8 - t^9 - t^{10} + t^{11}$ ($t = v^2$) and
   verify its agreement with Rosso–Jones's Adams-operation formula
   $t^{12}(t^{-9}[5]_v - t^{-3}[3]_v + [1]_v) / [3]_v$.

*Needs:* §1.3; Mathlib `LaurentPolynomial`.

**Checks.**
- *Non-coprime counterexample 1 ($T(2,2)$).* At $p = q = 2, n = 2$,
  $\widetilde{M}_{2,2}^{(2)}(v) = 1 + v^2 + v^4 - v^6 \in \mathbb{Z}[v, v^{-1}]$ IS a Laurent
  polynomial, yet $\widetilde{M}_{2,2}^{(2)}(v)/[2]_v = v(1 + v^2 + v^4 - v^6)/(1 + v^2)$ has a
  genuine pole at $v^2 = -1$ ($1 - 1 + 1 + 1 = 2 \neq 0$), confirming that `Nat.Coprime p q` is
  specifically needed for divisibility by $[n]_v$ (not by $v - v^{-1}$).
- *Non-coprime counterexample 2 ($T(3,3)$).* At $p = q = 3, n = 2$, $\widetilde{M}_{3,3}^{(2)}(v)/[2]_v$
  simplifies to $t^2(1 + t^2 - t^4)$, which evaluates to $1$ at $t = 1$ rather than $(-2)^{3-1} = 4$
  (the value of the Jones polynomial of a $3$-component link at $t = 1$).
- *No branch-cut restriction.* At $p = q = 1, n = 2, g_s = -2\pi i + 1, \theta = 0$, both sides
  equal $e^{-\pi i + 1/2} + e^{\pi i - 1/2} = -(e^{1/2} + e^{-1/2})$.

### 2.2 The fundamental specialization for coprime torus knots

Specialize §2.1 to the fundamental representation $n = 2$ for coprime $p, q \ge 1$.

1. **Exact polynomial divisibility in $\mathbb{Z}[t]$:** Prove that for coprime $p, q \ge 1$,
   $(p - 1)(q - 1)$ is even and $1 - t^2$ divides $1 - t^{p+1} - t^{q+1} + t^{p+q}$ in
   $\mathbb{Z}[t]$, defining the integral polynomial $P^{\mathrm{Jones}}_{p,q} \in \mathbb{Z}[t]$
   satisfying $(1 - t^2) P^{\mathrm{Jones}}_{p,q}(t) = t^{(p-1)(q-1)/2}(1 - t^{p+1} - t^{q+1} + t^{p+q})$.
2. **Matrix-integral evaluation (positive and mirror):** For coprime $p, q \ge 1$,
   $\operatorname{Re}(e^{2i\theta}/g_s) > 0$, and $e^{2 g_s} \neq 1$, prove
   $$\widehat{W}_{p,q}^{(2)}(g_s; \theta) = P^{\mathrm{Jones}}_{p,q}(e^{-g_s}) = t^{\frac{(p-1)(q-1)}{2}} \frac{1 - t^{p+1} - t^{q+1} + t^{p+q}}{1 - t^2}\Bigg|_{t = e^{-g_s}},$$
   and on the mirror ray $\theta + \pi/2$,
   $\widehat{W}_{p,-q}^{(2)}(g_s; \theta + \pi/2) = P^{\mathrm{Jones}}_{p,q}(e^{g_s})$.
3. **Physical-level specialization:** For coprime $p, q \ge 1$ and every integer level $k \ge 1$,
   deduce
   $$\widehat{W}_{p,q}^{(2)}\!\left(-\frac{2\pi i}{k + 2}; -\frac{\pi}{4}\right) = P^{\mathrm{Jones}}_{p,q}\!\left(e^{\frac{2\pi i}{k + 2}}\right), \qquad \widehat{W}_{p,-q}^{(2)}\!\left(-\frac{2\pi i}{k + 2}; +\frac{\pi}{4}\right) = P^{\mathrm{Jones}}_{p,q}\!\left(e^{-\frac{2\pi i}{k + 2}}\right).$$

*Needs:* §2.1.

**Checks.**
- *Right-handed trefoil.* $P^{\mathrm{Jones}}_{2,3}(t) = t + t^3 - t^4$, separating $T(2,3)$ from
  the unknot ($1$) at $g_s = 1$ (and at $k = 3$, $t = e^{2\pi i/5}$).
- *Cinquefoil and $(3,4)$ torus knot.* $P^{\mathrm{Jones}}_{2,5}(t) = t^2 + t^4 - t^5 + t^6 - t^7$
  and $P^{\mathrm{Jones}}_{3,4}(t) = t^3 + t^5 - t^8$.

## Layer 3: SU(2) topological and modular bridges

### 3.1 Torus braid closures and comparison with the Jones trace

Connect the fundamental $SU(2)$ matrix integral of Layer 2 directly to Tau Ceti's knot invariants.
For $p \ge 1$ and $q \in \mathbb{Z}$, define the torus braid word
$w_{p,q} : \texttt{TauCeti.BraidWord}\;p$ representing
$\gamma_p^q := (\sigma_0 \sigma_1 \cdots \sigma_{p-2})^q \in \texttt{TauCeti.BraidGroup}\;p$ (empty
word when $p = 1$, repeating the step word $(\sigma_0 \sigma_1 \cdots \sigma_{p-2})$ $|q|$ times
for $q \ge 0$, and repeating its reversed formal inverse
$(\sigma_{p-2}^{-1} \cdots \sigma_1^{-1} \sigma_0^{-1})$ $|q|$ times for $q < 0$, matching
`TauCeti.BraidWord.toBraid_reverse_map_neg` so that $w_{p,q}.\mathrm{toBraid} = \gamma_p^q$ in
`TauCeti.BraidGroup p`) and its
`TauCeti.MarkovBraid` representative $\beta_{p,q} = \langle p - 1, \gamma_p^q \rangle$.

1. **Comparison with Tau Ceti's Temperley–Lieb Jones trace:** Consuming the closed torus-knot
   Jones formula of `GeometricTopology §4.11` together with
   `TauCeti.BraidWord.jonesTrace_toBraid_eq_eval₂_jonesPolynomial`, prove for coprime $p, q \ge 1$,
   $\operatorname{Re}(e^{2i\theta}/g_s) > 0$, and $e^{g_s} \neq 1$:
   $$\langle W_2(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta) = -\,\texttt{TauCeti.MarkovBraid.jonesTrace}\;\beta_{p,q}\;\left(e^{g_s/4}\right),$$
   and for the mirror torus knot $T(p, -q)$ on the rotated ray $\theta + \pi/2$:
   $$\langle W_2(T(p,-q)) \rangle_{\mathrm{can}}(g_s; \theta + \pi/2) = -\,\texttt{TauCeti.MarkovBraid.jonesTrace}\;\beta_{p,-q}\;\left(e^{g_s/4}\right).$$
2. **Comparison with the normalized Jones polynomial:** Adding $e^{2 g_s} \neq 1$, prove
   $$\widehat{W}_{p,q}^{(2)}(g_s; \theta) = \frac{\texttt{TauCeti.MarkovBraid.jonesTrace}\;\beta_{p,q}\;\left(e^{g_s/4}\right)}{\texttt{TauCeti.TemperleyLieb.jonesDelta}\;\left(e^{g_s/4}\right)} = \texttt{LaurentPolynomial.eval₂}\;\mathbb{Z}\to\mathbb{C}\;\left(e^{-g_s/2}\right)\;\left(w_{p,q}.\mathrm{closure}.\mathrm{jonesPolynomial}\right),$$
   together with its mirror counterpart at $(p, -q)$ on $\theta + \pi/2$.
3. **Physical-level bridge:** Specialize (1) and (2) to $g_s = -2\pi i / (k + 2)$, $\theta = -\pi/4$
   (and $\theta = +\pi/4$ for $T(p, -q)$) for all $k \ge 1$.

*Needs:* §2.2; GeometricTopology §4.11; Tau Ceti `TauCeti.KnotTheory.TemperleyLieb`,
`TauCeti.KnotTheory.BraidWord.Jones`.

**Checks.**
- *Direct trefoil check without `GeometricTopology §4.11`.* On $\beta_{2,3} = \langle 1, \sigma_0^3 \rangle$,
  `TauCeti.MarkovBraid.jonesTrace_sigma_pow_three` (and on the diagram side
  `TauCeti.normalizedKauffmanBracket_rightHandedTrefoilPDCode`) gives $t + t^3 - t^4$ after
  dividing by `jonesDelta`, agreeing directly with $\widehat{W}_{2,3}^{(2)}(g_s; \theta)$ and
  with $-\langle W_2(T(2,3))\rangle_{\mathrm{can}} / \delta$.
- *Sign check on the unknot.* At $p = q = 1$, $\langle W_2(T(1,1))\rangle_{\mathrm{can}} = +[2]_v$,
  while `jonesTrace` gives `jonesDelta (exp (g_s / 4)) = -[2]_v`, verifying the minus sign in (1).

### 3.2 The Melvin–Morton–Rozansky semiclassical limit

Prove the exact Melvin–Morton–Rozansky (MMR) theorem for torus knots directly from the colored
matrix integral and Morton's sum (§2.1), bridging the large-color semiclassical regime to the
Alexander polynomial of `GeometricTopology §4.11`.

1. **Exact double-scaling limit for all $\operatorname{Re}(u) > 0$:** For coprime $p, q \ge 1$, any
   complex $u \in \mathbb{C}$ with $\operatorname{Re}(u) > 0$, and any fixed angle
   $\theta \in \mathbb{R}$ with $\operatorname{Re}(e^{2i\theta}/u) > 0$ (equivalently
   $\operatorname{Re}(e^{2i\theta}/(u/n)) > 0$ for all $n \ge 1$), prove
   $$\lim_{n \to \infty} \widehat{W}_{p,q}^{(n)}\!\left(\frac{u}{n}; \theta\right) = \frac{\sinh(pu/2)\sinh(qu/2)}{\sinh(u/2)\sinh(pqu/2)}.$$
   Prove this from §2.1 rather than naive integral dominated convergence (whose shifted Gaussian
   creates a non-integrable $y = 0$ pole and diverges at $p = 1$): cancelling $(v - v^{-1})$
   against $(v - v^{-1})[n]_v = v^n - v^{-n}$ and folding $m \leftrightarrow n - 1 - m$ rewrites
   $\widehat{W}_{p,q}^{(n)}(u/n; \theta)$ as a finite sum whose $k$-th term ($0 \le k \le (n-1)/2$)
   decays with exponent $-pq\,\operatorname{Re}(u)\,k(n - 1 - k)/n \le -\frac{1}{2} pq\,\operatorname{Re}(u)(k - 1)$
   and is therefore uniformly dominated by the convergent geometric series
   $C \sum_{k \ge 0} e^{-\frac{1}{2} pq\,\operatorname{Re}(u)\,k}$, so
   `tendsto_tsum_of_dominated_convergence` yields the exact limit across the entire open right
   half-plane $\operatorname{Re}(u) > 0$.
2. **Identification with the reciprocal Conway-normalized Alexander polynomial:** Consuming the
   torus-knot Alexander polynomial of `GeometricTopology §4.11` (which is stated there up to units
   $\pm t^k$), fix its unique Conway normalization $\Delta_{T(p,q)}(t) = \frac{(t^{pq/2} - t^{-pq/2})(t^{1/2} - t^{-1/2})}{(t^{p/2} - t^{-p/2})(t^{q/2} - t^{-q/2})}$
   satisfying $\Delta_{T(p,q)}(t^{-1}) = \Delta_{T(p,q)}(t)$ and $\Delta_{T(p,q)}(1) = 1$ (agreeing
   with the $a = 1$ specialization of `GeometricTopology §4.6`), and prove that for all coprime
   $p, q \ge 1$ and $\operatorname{Re}(u) > 0$,
   $$\lim_{n \to \infty} \widehat{W}_{p,q}^{(n)}\!\left(\frac{u}{n}; \theta\right) = \frac{1}{\Delta_{T(p,q)}(e^u)}.$$

*Needs:* §2.1; GeometricTopology §§4.6, 4.11; Mathlib `tendsto_tsum_of_dominated_convergence`.

**Checks.**
- *Unknot ($p = 1$).* For $p = 1, q \ge 1$, $\widehat{W}_{1,q}^{(n)}(u/n; \theta) = 1$ identically
  for every $n \ge 1$, and $\frac{\sinh(u/2)\sinh(qu/2)}{\sinh(u/2)\sinh(qu/2)} = 1 = 1/\Delta_{\text{unknot}}(e^u)$.
- *Trefoil ($T(2,3)$).* $\frac{\sinh(u)\sinh(3u/2)}{\sinh(u/2)\sinh(3u)} = \frac{1}{e^u - 1 + e^{-u}} = \frac{1}{\Delta_{T(2,3)}(e^u)}$,
  which is finite on $\operatorname{Re}(u) > 0$ and has simple poles on the imaginary axis at
  $u = \pm i\pi/3$ ($\operatorname{Re}(u) > 0$ is a sufficient convergence region for the
  dominated-convergence proof, not a sharp domain of convergence).
- *Real positive axis.* Taking $\theta = 0$ and $u > 0$ gives the purely Euclidean limit
  $\lim_{n \to \infty} \widehat{W}_{p,q}^{(n)}(u/n; 0) = 1/\Delta_{T(p,q)}(e^u)$.

### 3.3 The Hopf link and type-A1 modular data

Specialize the $2$-component Seifert integral of §1.2 to the positive Hopf link
$(p, q) = (1, 1)$, $d = 2$, and connect it to the type-$A_1$ modular data of
`QuantumGroupModularData §4.3`.

1. **Exact Hopf-link evaluation:** For all $a, b \in \mathbb{N}$ ($n_1 = a + 1$, $n_2 = b + 1$),
   $\operatorname{Re}(e^{2i\theta}/g_s) > 0$, and $e^{g_s} \neq 1$, define the zero-self-framed
   Hopf-link expectation value
   $$\langle H_{a,b} \rangle_{\mathrm{can}}(g_s; \theta) := e^{-\frac{a(a+2) + b(b+2)}{4} g_s} \cdot \frac{W_{1,1}^{(a+1, b+1)}(g_s; \theta)}{Z_{1,1}(g_s; \theta)},$$
   and prove the closed-form identity
   $$\langle H_{a,b} \rangle_{\mathrm{can}}(g_s; \theta) = \frac{\sinh\!\left(\frac{(a+1)(b+1) g_s}{2}\right)}{\sinh\!\left(\frac{g_s}{2}\right)}.$$
2. **Bridge to `QuantumGroupModularData §4.3` at integer level $k \in \mathbb{N}$ ($\ell = k + 2$):**
   On the physical Stokes ray $g_s = -2\pi i / \ell$, $\theta = -\pi/4$, for all alcove labels
   $a, b \in \{0, \dots, k\}$ (`QuantumGroupModularData.Labels k`), prove:
   - $\langle H_{a,b} \rangle_{\mathrm{can}}(-2\pi i / \ell; -\pi/4) = \frac{\sin((a+1)(b+1)\pi/\ell)}{\sin(\pi/\ell)} = S_{ab} = \frac{\texttt{normalizedS}\;k\;a\;b}{\texttt{normalizedS}\;k\;0\;0}$;
   - The Hopf-link Seifert self-framing factor equals the product of inverse twists:
     $e^{\frac{a(a+2) + b(b+2)}{4} (-2\pi i / \ell)} = \texttt{inverseTwist}\;k\;a \cdot \texttt{inverseTwist}\;k\;b$;
   - Exact $S^3$ partition-function and unnormalized Hopf-link normalizations to `normalizedS`:
     $$Z_{1,1}\!\left(-\frac{2\pi i}{\ell}; -\frac{\pi}{4}\right) = -4\pi i\, e^{-\pi i/4} e^{-\pi i/\ell}\, \texttt{normalizedS}\;k\;0\;0,$$
     $$W_{1,1}^{(a+1, b+1)}\!\left(-\frac{2\pi i}{\ell}; -\frac{\pi}{4}\right) = -4\pi i\, e^{-\pi i/4} e^{-\pi i/\ell}\, (\texttt{inverseTwist}\;k\;a)\,(\texttt{inverseTwist}\;k\;b)\,(\texttt{normalizedS}\;k\;a\;b).$$

Note explicitly: for $d \ge 2$ multi-component torus links, Seifert self-framing removes only the
self-framing of each component and retains mutual linking writhe (for instance, at $a = b = 1$,
$\langle H_{1,1} \rangle_{\mathrm{can}} = v^{-3} + v^{-1} + v + v^3$, whereas
`TauCeti.MarkovBraid.jonesTrace` on $\sigma_0^2$ equals $+t^{3/2} \langle H_{1,1} \rangle_{\mathrm{can}}$
and the diagram Jones polynomial of the positive Hopf link is
$V_{H_+}(t) = -t^{1/2} - t^{5/2} = -t^{3/2} \langle H_{1,1} \rangle_{\mathrm{can}} / [2]_v$,
carrying an extra $t^{3/2}$ from linking number $+1$). This section therefore bridges $H_{a,b}$ to
modular data rather than asserting a multi-component `jonesTrace` equality.

*Needs:* §1.2; QuantumGroupModularData §4.3.

**Checks.**
- *Unit row ($a = 0$).* $\langle H_{0, b} \rangle_{\mathrm{can}}(g_s; \theta) = [b + 1]_v$, which
  at $g_s = -2\pi i/\ell$ equals $d_b = \sin((b+1)\pi/\ell)/\sin(\pi/\ell) = S_{0b}$ (and
  $S_{00} = 1$, distinct from $\texttt{normalizedS}\;k\;0\;0 = \sqrt{2/\ell}\sin(\pi/\ell)$).
- *Level $k = 0$ ($\ell = 2$).* At $a = b = 0$, $\texttt{normalizedS}\;0\;0\;0 = 1$,
  $\texttt{inverseTwist}\;0\;0 = 1$, and $Z_{1,1}(-\pi i; -\pi/4) = -4\pi i e^{-\pi i/4}(-i) = -4\pi e^{-\pi i/4}$
  (verified by direct Gaussian integration).

## Layer 4: The U(N) Chern–Simons matrix model, colored RT, and sl_N HOMFLY

### 4.1 Weyl-denominator and Andréief evaluation of the U(N) partition integral

Construct the $N$-dimensional $U(N)$ Seifert matrix integral $Z_{U(N)}(p, q; g_s; \theta)$ on
$\mathbb{R}^N$ with $a_N := e^{2i\theta} / (2pq g_s)$ ($\operatorname{Re}(a_N) > 0$). Keep the
finite-dimensional complex Andréief proof self-contained here (without depending on
`RandomMatrices §8.2`).

1. **Weyl denominator and complex Andréief determinant identity:** Prove the $A_{N-1}$ Weyl
   denominator identity
   $$\prod_{1 \le i < j \le N} 2\sinh\!\left(\frac{u_i - u_j}{2}\right) = \sum_{\sigma \in S_N} \operatorname{sgn}(\sigma) \prod_{i=1}^N e^{\rho_{\sigma(i)} u_i}, \qquad \rho_i = \frac{N + 1}{2} - i,$$
   and the finite-dimensional complex Andréief identity for $N$-fold integrals of products of two
   $N \times N$ determinants of integrable functions.
2. **Integrability and closed-form evaluation:** For $N \ge 1$, $p \ge 1$,
   $q \in \mathbb{Z} \setminus \{0\}$, and $\operatorname{Re}(e^{2i\theta}/(pq g_s)) > 0$, prove
   Lebesgue integrability of the integrand of $Z_{U(N)}$ on $\mathbb{R}^N$ and evaluate:
   $$Z_{U(N)}(p, q; g_s; \theta) = \left(\frac{e^{i\theta} (\pi / a_N)^{1/2}}{2\pi}\right)^{\!N} e^{\frac{p^2 + q^2}{2pq} g_s \|\rho\|^2} \prod_{1 \le i < j \le N} 2\sinh\!\left(\frac{(j - i) g_s}{2}\right),$$
   with $\|\rho\|^2 = N(N^2 - 1)/12$. (Note that comparing $(-q, g_s, \theta + \pi/2)$ against
   $(q, -g_s, \theta + \pi/2)$ preserves $a_N$, the prefactor, and the $\|\rho\|^2$ exponent
   identically while multiplying the hyperbolic-sine product by $(-1)^{\binom{N}{2}}$, which
   cancels in ratios $W_{U(N)}^\lambda / Z_{U(N)}$.) Deduce the exact nonvanishing criterion:
   $Z_{U(N)}(p, q; g_s; \theta) \neq 0 \iff \forall m \in \{1, \dots, N - 1\},\; e^{m g_s} \neq 1$.
3. **$N = 2$ center-of-mass reduction to $SU(2)$:** Under the linear change of variables
   $y_1 = y_{\mathrm{cm}} + x$, $y_2 = y_{\mathrm{cm}} - x$ (Jacobian $2$, cancelling $1/2!$), prove
   $$Z_{U(2)}(p, q; g_s; \theta) = \frac{e^{i\theta} (\pi / a_{SU(2)})^{1/2}}{(2\pi)^2}\, Z_{p,q}(g_s; \theta).$$

*Needs:* §1.2; Mathlib `MeasureTheory.integral_prod`, `Matrix.det`, `Equiv.Perm.sign`.

**Checks.**
- *$N = 1$ base case.* $Z_{U(1)}(p, q; g_s; \theta) = e^{i\theta}(\pi / a_1)^{1/2} / (2\pi)$ with
  $\|\rho\|^2 = 0$ and empty product $1$.
- *$N = 2$ factor check.* Comparing the general formula at $N = 2$ ($\|\rho\|^2 = 1/2$,
  $a_2 = \frac{1}{2} a_{SU(2)}$) with $Z_{p,q}$ confirms the exact factor $(a_2)^{-1} = 2 a_{SU(2)}^{-1}$
  (ruling out the $2^{N/2}$ mis-scaling of $a_2$ vs. $a_{SU(2)}$).

### 4.2 General U(N) Schur-polynomial Wilson loops via finite Adams operations

Develop the colored $U(N)$ Wilson-loop integral $W_{U(N)}^\lambda(p, q; g_s; \theta)$ for every
partition $\lambda = (\lambda_1 \ge \dots \ge \lambda_N \ge 0)$ of length $\ell(\lambda) \le N$,
without requiring infinite-variable symmetric functions.

1. **Finite Adams operations and branch-cut-free Casimir divisibility:** Define the finite
   $N$-variable Schur polynomial $s_\lambda(x_1, \dots, x_N)$ by the bialternant identity and
   define the finite Adams expansion coefficients $c_{\lambda, p}^\mu \in \mathbb{Z}$ by
   $$s_\lambda\!\left(x_1^p, \dots, x_N^p\right) = \sum_{\mu \vdash p|\lambda|,\; \ell(\mu) \le N} c_{\lambda, p}^\mu\, s_\mu(x_1, \dots, x_N)$$
   (equivalently $\Delta(x)\, s_\lambda(x^p) = \sum_\mu c_{\lambda, p}^\mu \det(x_j^{\mu_i + N - i})$).
   Prove the elementary divisibility lemma: for every $\mu$ with $c_{\lambda, p}^\mu \neq 0$,
   $$p \mid \kappa_\mu.$$
   (Proof: every surviving alternant satisfies $\mu + \rho = \tau(p w + \rho)$ for a weight
   $w \in \mathbb{Z}^N$ of $V_\lambda$ with $\sum w_i = |\lambda|$ and $\tau \in S_N$, whence
   $\|\tau(pw + \rho)\|^2 = \|pw + \rho\|^2$ gives
   $\kappa_\mu = \|\mu + \rho\|^2 - \|\rho\|^2 - Np|\lambda| = p(p\|w\|^2 + \sum_{i=1}^N w_i(1 - 2i)) \in p\mathbb{Z}$.)
   Consequently $e^{\frac{q}{2p} \kappa_\mu g_s} = v^{-q(\kappa_\mu / p)}$ is always an integer
   power (`zpow`) of $v = e^{-g_s/2}$ with no complex branch cuts.
2. **Exact Rosso–Jones / Mariño matrix-integral evaluation:** For all $N, p, q \ge 1$,
   $\ell(\lambda) \le N$, $\operatorname{Re}(e^{2i\theta}/g_s) > 0$, and
   $\forall m \in \{1, \dots, N - 1\},\; e^{m g_s} \neq 1$, prove by Andréief's identity (§4.1)
   $$\langle W_\lambda^{U(N)}(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta) = v^{pq \kappa_\lambda + Nq(p - 1)|\lambda|} \sum_{\mu \vdash p|\lambda|,\; \ell(\mu) \le N} c_{\lambda, p}^\mu\, v^{-q(\kappa_\mu / p)}\, s_\mu\!\left(e^{\rho_1 g_s}, \dots, e^{\rho_N g_s}\right),$$
   together with the mirror identity $\langle W_\lambda^{U(N)}(T(p,-q)) \rangle_{\mathrm{can}}(g_s; \theta + \pi/2) = \langle W_\lambda^{U(N)}(T(p,q)) \rangle_{\mathrm{can}}(-g_s; \theta + \pi/2)$.
3. **All-$n$ $U(2) \to SU(2)$ center-of-mass reduction:** At $N = 2$ and $\lambda = (n - 1, 0)$
   ($n \ge 1$, where $C_2^{U(2)}((n-1,0)) = n(n-1)/2 = C_2^{SU(2)}(V_n) + (n-1)^2/4$), prove
   $$\frac{W_{U(2)}^{(n-1, 0)}(p, q; g_s; \theta)}{Z_{U(2)}(p, q; g_s; \theta)} = e^{+\frac{(n - 1)^2}{4} p q g_s}\, \frac{W_{p,q}^{(n)}(g_s; \theta)}{Z_{p,q}(g_s; \theta)},$$
   so that $\langle W_{(n-1, 0)}^{U(2)}(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta) = \langle W_n(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta)$
   for **every** $n \ge 1$.
4. **Colored unknot evaluation and fundamental Weyl-ratio corollary:** Prove
   $\langle W_\lambda^{U(N)}(T(1, q)) \rangle_{\mathrm{can}}(g_s; \theta) = s_\lambda(e^{\rho_1 g_s}, \dots, e^{\rho_N g_s}) = \dim_v(V_\lambda)$
   for all $N, q \ge 1$ and $\ell(\lambda) \le N$. Specializing to $\lambda = (1, 0, \dots, 0)$
   (where $s_\square(x) = \sum_{r=1}^N x_r$ and $c_{\square, p}^\mu$ is supported on hooks), deduce
   the direct Weyl-ratio closed form
   $$\langle W_{\square}^{U(N)}(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta) = e^{-\frac{N - 1}{2} p q g_s} \sum_{r=1}^N e^{q g_s \rho_r} \prod_{j \neq r} \frac{\sinh\!\left(\frac{(j - r + p) g_s}{2}\right)}{\sinh\!\left(\frac{(j - r) g_s}{2}\right)},$$
   and $\langle W_{\square}^{U(N)}(T(1, q)) \rangle_{\mathrm{can}}(g_s; \theta) = [N]_v$.

*Needs:* §4.1, §1.3; Mathlib `MvPolynomial`, `Matrix.det`.

**Checks.**
- *$N = 1$ abelian Wilson loop.* At $N = 1$, $\lambda = (k)$, $C_2^{U(1)}((k)) = k^2/2$, and
  $\langle W_{(k)}^{U(1)}(T(p,q)) \rangle_{\mathrm{can}} = 1$ for all $p, q \ge 1$ and $k \in \mathbb{N}$.
- *$N = 2$, $n = 3$ ($\lambda = (2, 0)$) on $T(2,3)$.* $C_2^{U(2)}((2,0)) = 3$, $U(1)$ shift is
  $e^{pq g_s}$, and $\langle W_{(2,0)}^{U(2)}(T(2,3)) \rangle_{\mathrm{can}}$ equals
  $\widetilde{M}_{2,3}^{(3)}(e^{-g_s/2})$.
- *Fundamental $T(2,3)$ at $N = 3$.* Dividing $\langle W_{\square}^{U(3)}(T(2,3)) \rangle_{\mathrm{can}}$
  by $[3]_v$ gives $t^3(t + t^{-1}) - t^6 = t^2 + t^4 - t^6$ at $t = e^{-g_s}$ (with the $r = 3$
  term vanishing identically).
- *Symmetric square $\lambda = (2, 0, 0)$ at $N = 3$, $p = 2$.* All 3 surviving partitions
  $\mu \in \{(4,0,0), (2,2,0), (3,1,0)\}$ satisfy $2 \mid \kappa_\mu$ ($\kappa = 12, 0, 4$, with
  Adams coefficients $+1, +1, -1$).

### 4.3 Bridges to colored RT and reduced HOMFLY at sl_N specializations

Connect the colored $U(N)$ matrix integral of §4.2 to `DAHAQuantumInvariants §2.3` (`RT_red`) and
to Tau Ceti's reduced HOMFLY polynomial `TauCeti.MarkovBraid.reducedHomfly` via
`GeometricTopology §4.6`.

1. **Colored Reshetikhin–Turaev comparison (`DAHAQuantumInvariants §2.3`):** For coprime
   $p, q \ge 1$, $N \ge 2$, any partition $\lambda$ with $\ell(\lambda) \le N - 1$ ($\lambda_N = 0$),
   $\operatorname{Re}(e^{2i\theta}/g_s) > 0$, $\forall m \in \{1, \dots, N - 1\}, e^{m g_s} \neq 1$,
   and $s_\lambda(e^{\rho_1 g_s}, \dots, e^{\rho_N g_s}) \neq 0$, define the unknot-normalized
   colored invariant
   $$\widehat{W}_{U(N)}^\lambda(p, q; g_s; \theta) := \frac{\langle W_\lambda^{U(N)}(T(p,q)) \rangle_{\mathrm{can}}(g_s; \theta)}{s_\lambda(e^{\rho_1 g_s}, \dots, e^{\rho_N g_s})}.$$
   Consuming the closed colored torus-knot RT formula of `DAHAQuantumInvariants §2.3`, prove that
   $\widehat{W}_{U(N)}^\lambda(p, q; g_s; \theta)$ equals `RT_red(T(p,q), V_λ)` evaluated at
   $Q = e^{-g_s}$ (noting that the $SU(N)$ vs. $U(N)$ ribbon-twist shift $|\lambda|^2/N$ cancels
   identically because $|\mu|^2/(pN) = p|\lambda|^2/N$, and that shifting
   $\lambda \mapsto \lambda + c \cdot \mathbf{1}$ leaves the canonically framed
   $\langle W_\lambda^{U(N)} \rangle_{\mathrm{can}}$ and $\widehat{W}_{U(N)}^\lambda$ strictly
   invariant — only the unframed ratio $W_{U(N)}^\lambda / Z_{U(N)}$ carries a $U(1)$ determinant
   shift).
2. **Uncolored $\mathfrak{sl}_N$ reduced HOMFLY comparison (`DAHAQuantumInvariants §2.3` + pinned Tau Ceti):**
   Specialize (1) to $\lambda = (1, 0, \dots, 0)$ (requiring $\forall m \in \{1, \dots, N\}, e^{m g_s} \neq 1$
   so $[N]_v \neq 0$). Own the fundamental-representation bridge identifying
   `DAHAQuantumInvariants §2.3`'s `RT_red(T(p,q), V_□)` at $Q = e^{-g_s}$ with Tau Ceti's
   normalized Jimbo reduced trace on $\beta_{p,q}$ at $q = Q^{-1/2} = e^{g_s/2}$, and combine it
   with Tau Ceti's pinned braid-level identification
   `TauCeti.MarkovBraid.homflySpecialization_reducedHomfly` /
   `eval₂_reducedHomfly_eq_eval₂_jimboReducedLaurent` (combining `GeometricTopology §4.6`'s
   diagram-HOMFLY / `jimboWeightedTrace` specialization with
   `homflySpecialization_reducedHomfly` and `homflySpecialization_jointly_injective` for the
   further bridge to the diagram HOMFLY polynomial on oriented PD-codes) to prove that
   $\widehat{W}_{U(N)}^{\square}(p, q; g_s; \theta)$ equals the evaluation of
   `TauCeti.MarkovBraid.reducedHomfly ℚ β_{p,q}` at $a = e^{N g_s / 2}$,
   $z = e^{g_s / 2} - e^{-g_s / 2}$. Own proving the braid-inversion mirror relation
   $(a, z) \mapsto (a^{-1}, -z)$ for `reducedHomfly` via `TauCeti.MarkovBraid.eq_of_skein`
   (`TauCeti.KnotTheory.Markov.Skein`), and deduce the corresponding mirror identity on
   $\theta + \pi/2$ identifying $\widehat{W}_{U(N)}^{\square}(p, -q; g_s; \theta + \pi/2)$ with
   `TauCeti.MarkovBraid.reducedHomfly ℚ β_{p,-q}` at the same $(a, z)$.
3. **$N = 2$ consistency:** Verify that setting $N = 2$, $\lambda = (1, 0)$ recovers §3.1 via
   `TauCeti.MarkovBraid.jonesDelta_mul_eval₂_reducedHomfly_jones` (noting explicitly that at
   $A = e^{g_s/4}$, `jonesDelta_mul_eval₂_reducedHomfly_jones` evaluates `reducedHomfly` at
   $a = A^4 = e^{g_s}$ and $z = A^{-2} - A^2 = -(e^{g_s/2} - e^{-g_s/2})$, which agrees with
   $+z$ on coprime torus knots precisely because a $1$-component knot has exclusively even powers
   of $z$ in `reducedHomfly`).

*Needs:* §4.2, §3.1; DAHAQuantumInvariants §2.3; GeometricTopology §4.6; Tau Ceti
`TauCeti.KnotTheory.Homfly.Reduced`, `TauCeti.KnotTheory.Homfly.Specialization`,
`TauCeti.KnotTheory.Homfly.Jones`, `TauCeti.KnotTheory.Jimbo.ReducedTrace`,
`TauCeti.KnotTheory.Markov.Skein`.

**Checks.**
- *Trefoil HOMFLY for all $N \ge 2$.* Evaluating `reducedHomfly` of $T(2,3)$ ($a^{-2}(2 + z^2) - a^{-4}$)
  at $a = q^N$, $z = q - q^{-1}$ with $q = e^{g_s/2}$ gives $t^N(t + t^{-1}) - t^{2N}$ ($t = e^{-g_s}$),
  matching §4.2 at $N = 2$ ($t + t^3 - t^4$) and $N = 3$ ($t^2 + t^4 - t^6$), while mirror
  $T(2, -3)$ gives $t^{-N}(t + t^{-1}) - t^{-2N}$ under $(a, z) \mapsto (a^{-1}, -z)$.
- *Colored $N = 3$, $\lambda = (2, 0, 0)$ on $T(2,3)$.* Evaluating §4.2's Adams sum and
  `DAHAQuantumInvariants §2.3`'s `RT_red` at $Q = e^{-g_s}$ gives the same value.

## Scope and ownership

- **Explicit boundary with physical QFT derivations.** This roadmap formalizes the *finite-dimensional*
  Gaussian matrix integrals on $S^3$, their analytic continuation along rotated rays, and their
  exact identities with Morton's formula, the Jones and Alexander polynomials, type-$A_1$ modular
  data, colored Reshetikhin–Turaev invariants, and $\mathfrak{sl}_N$ HOMFLY polynomials. It does **not**
  formalize:
  - the infinite-dimensional Chern–Simons functional path integral on $S^3$ (Witten 1989);
  - infinite-dimensional non-abelian or supersymmetric localization reducing the path integral to
    the Cartan matrix integral (Beasley–Witten 2005, Kapustin–Willett–Yaakov 2010, Beasley 2013);
  - infinite-dimensional Morse/Lefschetz-thimble decomposition of the Chern–Simons functional
    (Witten 2011);
  - large-$N$ 't Hooft spectral curves and Eynard–Orantin topological recursion
    (Brini–Eynard–Mariño 2012).
- **Out of scope.** Two natural extensions lie outside this roadmap to keep the focus on torus
  knots and links in $S^3$:
  - *Stieltjes–Wigert orthogonal polynomials and log-normal random-matrix ensembles* (applicable
    only to the unknot $(1, 1)$ at real $g_s > 0$, involving moment-indeterminacy subtleties and
    bridging `SpecialFunctionsOrthogonalPolynomialsGeneral` and `RandomMatrices`).
  - *Seifert manifold quantum invariants* (lens spaces $L(p, 1)$, $3$-fiber Seifert homology
    spheres $\Sigma(p_1, p_2, p_3)$, Mordell integrals with $\sinh(y)$ denominators, false theta
    functions, and GPPV $\widehat{Z}$ $q$-series).
- **Non-overlap with existing roadmaps.**
  - `GeometricTopology §§4.6, 4.11` owns smooth torus knots `TauCeti.torusKnot`, their ambient
    isotopy with closed braids, the closed torus-knot Jones and Alexander polynomials (§4.11), and
    the `homflySpecialization` / `jimboWeightedTrace` identification (§4.6); Layer 3 and §4.3
    consume these rather than reproving them.
  - `QuantumGroupModularData §4.3` owns the categorical construction and modular identities of the
    type-$A_1$ matrices `normalizedS` and `inverseTwist`; §3.3 proves only that the Hopf-link and
    $S^3$ Seifert Gaussian integrals evaluate to them.
  - `DAHAQuantumInvariants §2.3` owns the quantum-group/Hecke construction of colored torus-knot
    Reshetikhin–Turaev invariants `RT_red`; §4.2 evaluates the $U(N)$ matrix integral into the
    finite Adams sum and §4.3 bridges that sum to `RT_red`.
  - `RandomMatrices §8.2` owns orthogonal-polynomial ensembles and real-line Andréief for random
    matrices; §4.1 proves its own self-contained complex-contour Andréief identity and creates no
    dependency on `RandomMatrices`.

## Exact supplier contracts

### From Mathlib

- `Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral` and
  `Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform`: complex Gaussian integration
  `integral_gaussian_complex`, `integral_cexp_quadratic`, and `MeasureTheory.Integrable`.
- `Mathlib.Analysis.Normed.Group.Tannery`: root-namespace `tendsto_tsum_of_dominated_convergence`
  for dominated convergence of series in the Melvin–Morton–Rozansky limit (§3.2).
- `Mathlib.Algebra.Polynomial.Laurent` and `Mathlib.Algebra.MvPolynomial.Basic`: `LaurentPolynomial`,
  `LaurentPolynomial.eval₂`, and multivariate polynomials for finite-variable Schur polynomials.
- `Mathlib.LinearAlgebra.Matrix.Determinant.Basic` and `Mathlib.GroupTheory.Perm.Sign`:
  determinants and permutation signs for the Weyl denominator, bialternant Schur polynomials, and
  Andréief identities.

### From Tau Ceti

- `TauCeti.QuantumGroups.QuantumInteger.Basic`: `TauCeti.quantumInteger`, bridged to the
  division-free `quantumNat`.
- `TauCeti.GroupTheory.SpecificGroups.Braid.Basic` and `TauCeti.GroupTheory.SpecificGroups.Braid.Word`:
  `TauCeti.BraidGroup`, `TauCeti.BraidGroup.sigma`, `TauCeti.BraidWord`, and
  `TauCeti.BraidWord.toBraid_reverse_map_neg`.
- `TauCeti.KnotTheory.BraidWord.PDCode`: braid-word closure `TauCeti.BraidWord.closure`.
- `TauCeti.KnotTheory.Markov.Basic` and `TauCeti.KnotTheory.Markov.Skein`: `TauCeti.MarkovBraid`
  and `TauCeti.MarkovBraid.eq_of_skein`.
- `TauCeti.KnotTheory.TemperleyLieb`: `TauCeti.TemperleyLieb.jonesDelta`,
  `TauCeti.MarkovBraid.jonesTrace`, and `TauCeti.MarkovBraid.jonesTrace_sigma_pow_three`.
- `TauCeti.KnotTheory.BraidWord.Jones`, `TauCeti.KnotTheory.PDCode.Jones.Basic`, and
  `TauCeti.KnotTheory.PDCode.Trefoil`: `TauCeti.BraidWord.jonesTrace_toBraid_eq_eval₂_jonesPolynomial`,
  `jonesPolynomial`, and `TauCeti.normalizedKauffmanBracket_rightHandedTrefoilPDCode`.
- `TauCeti.KnotTheory.Jimbo.ReducedTrace`, `TauCeti.KnotTheory.Homfly.Reduced`,
  `TauCeti.KnotTheory.Homfly.Specialization`, and `TauCeti.KnotTheory.Homfly.Jones`:
  `TauCeti.MarkovBraid.jimboReducedTrace`, `TauCeti.MarkovBraid.jimboReducedLaurent`,
  `TauCeti.MarkovBraid.reducedHomfly`, `TauCeti.KnotTheory.homflySpecialization`,
  `TauCeti.KnotTheory.homflySpecialization_jointly_injective`,
  `TauCeti.MarkovBraid.homflySpecialization_reducedHomfly`,
  `TauCeti.MarkovBraid.eval₂_reducedHomfly_eq_eval₂_jimboReducedLaurent`,
  and `TauCeti.MarkovBraid.jonesDelta_mul_eval₂_reducedHomfly_jones`.

### From GeometricTopology

- `GeometricTopology §4.6`: identification of the diagram HOMFLY polynomial on oriented PD-codes
  with `jimboWeightedTrace` at all $\mathfrak{sl}_N$ specializations `homflySpecialization` (which,
  combined with Tau Ceti's `homflySpecialization_reducedHomfly` and
  `homflySpecialization_jointly_injective`, bridges diagram HOMFLY to `reducedHomfly`, and whose
  $a = 1$ specialization gives the Conway-normalized Alexander polynomial), consumed in §§3.2 and
  4.3.
- `GeometricTopology §4.11`: closed torus-knot Jones polynomial formula
  $(1 - t^2) V_{T(p,q)}(t) = t^{(p-1)(q-1)/2}(1 - t^{p+1} - t^{q+1} + t^{p+q})$ and torus-knot
  Alexander polynomial (up to units $\pm t^k$; Conway normalization is fixed in §3.2) for coprime
  $p, q \ge 1$ on the closure of the torus braid $\gamma_p^q$, consumed in §§3.1–3.2.

### From QuantumGroupModularData

- `QuantumGroupModularData §4.3`: type-$A_1$ finite modular data at level $k \in \mathbb{N}$
  ($\ell = k + 2$): `Labels k`, $S_{ab} = \sin((a+1)(b+1)\pi/\ell)/\sin(\pi/\ell)$,
  `normalizedS k a b` $= \sqrt{2/\ell}\sin((a+1)(b+1)\pi/\ell)$, and
  `inverseTwist k a` $= e^{-\pi i a(a+2)/(2\ell)}$, consumed in §3.3.

### From DAHAQuantumInvariants

- `DAHAQuantumInvariants §2.3`: closed colored Reshetikhin–Turaev torus-knot formula
  `RT_red(T(p,q), V_λ)` for coprime $p, q \ge 1$, $N \ge 2$, and $\ell(\lambda) \le N - 1$,
  consumed in §4.3 (the $\lambda = (1)$ bridge from `RT_red(T(p,q), V_□)` to Tau Ceti's normalized
  Jimbo reduced trace is owned by §4.3(2)).

## References

- V. F. R. Jones, *Hecke algebra representations of braid groups and link polynomials*,
  Ann. of Math. **126** (1987), 335–388 (Proposition 11.9, Equation 12.1).
- L. H. Kauffman, *State models and the Jones polynomial*, Topology **26** (1987), 395–407.
- E. Witten, *Quantum field theory and the Jones polynomial*, Commun. Math. Phys. **121** (1989),
  351–399.
- N. Reshetikhin and V. G. Turaev, *Invariants of 3-manifolds via link polynomials and quantum
  groups*, Invent. Math. **103** (1991), 547–597.
- M. Rosso and V. F. R. Jones, *On the invariants of torus knots derived from quantum groups*,
  J. Knot Theory Ramifications **2** (1993), 97–112.
- P. M. Melvin and H. R. Morton, *The coloured Jones function*,
  Commun. Math. Phys. **169** (1995), 501–520.
- H. R. Morton, *The coloured Jones function and Alexander polynomial for torus knots*,
  Math. Proc. Camb. Phil. Soc. **117** (1995), 129–135 (Theorem 1 / Equation 2).
- D. Bar-Natan and S. Garoufalidis, *On the Melvin–Morton–Rozansky conjecture*, Invent. Math.
  **125** (1996), 103–133.
- L. Rozansky, *The universal $R$-matrix, Burau representation, and the Melvin–Morton expansion of
  the colored Jones polynomial*, Adv. Math. **134** (1998), 1–31 (`arXiv:q-alg/9604005`).
- R. Lawrence and L. Rozansky, *Witten–Reshetikhin–Turaev invariants of Seifert manifolds*,
  Commun. Math. Phys. **205** (1999), 287–314.
- M. Mariño, *Chern–Simons theory, matrix integrals, and perturbative three-manifold invariants*,
  Commun. Math. Phys. **253** (2005), 25–49 (`arXiv:hep-th/0207096`).
- C. Beasley and E. Witten, *Non-Abelian localization for Chern–Simons theory*,
  J. Diff. Geom. **70** (2005), 183–323 (`arXiv:hep-th/0503126`).
- X.-S. Lin and H. Zheng, *On the Hecke algebras and the colored HOMFLY polynomial*, Trans. Amer.
  Math. Soc. **362** (2010), 1–18 (`arXiv:math/0601267`).
- A. Kapustin, B. Willett, and I. Yaakov, *Exact results for Wilson loops in superconformal
  Chern–Simons theories with matter*, JHEP **1003** (2010), 089 (`arXiv:0909.4559`).
- C. Beasley, *Localization for Wilson loops in Chern–Simons theory*,
  Adv. Theor. Math. Phys. **17** (2013), 1–240 (`arXiv:0911.2687`).
- E. Witten, *Analytic continuation of Chern–Simons theory*,
  AMS/IP Stud. Adv. Math. **50** (2011), 347–446 (`arXiv:1001.2933`).
- S. Stevan, *Chern–Simons invariants of torus links*,
  Ann. Henri Poincaré **11** (2010), 1201–1224 (`arXiv:1003.2861`).
- A. Brini, B. Eynard, and M. Mariño, *Torus knots and mirror symmetry*,
  Ann. Henri Poincaré **13** (2012), 1873–1910 (`arXiv:1105.2012`).
