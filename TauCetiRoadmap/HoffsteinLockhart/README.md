# Roadmap: Hoffstein–Lockhart for holomorphic forms of level one

**Summary.** For every $\varepsilon>0$ there is a constant $C_\varepsilon>0$
such that every holomorphic Hecke cusp form $f$ of even weight $k\ge12$ for
$\mathrm{SL}_2(\mathbb Z)$, of Petersson norm one, satisfies
\[
 |a_f(1)|\sqrt{\frac{\Gamma(k)}{(4\pi)^k}}\le C_\varepsilon k^\varepsilon .
\]
Here $a_f(1)$ is the coefficient of $e^{2\pi i z}$. The two main intermediate
results are an exact Rankin residue formula and a uniform lower bound for
the finite adjoint value at one. The proof uses the symmetric fourth power
to exclude exceptional zeros in this family.

**GL2AutomorphicRepresentationsAndTransfer** supplies the adelic realization.
**AutomorphicGaloisRepresentations** supplies temperedness at primes.
**ModularityAndLanglandsExtensions** supplies cuspidal symmetric powers and
**AutomorphicLFunctionsAndLocalFactors** their standard functional equations.
Layer 1 identifies the classical coefficients and the lifts. Layer 2 unfolds
the Petersson integral. Layer 3 develops local estimates for analytic functions
and applies them to the two lifts. Layer 4 proves the coefficient bounds.

## Conventions

Use [`CuspForm`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/ModularForms/Basic.html#CuspForm)
and [`qExpansion`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/NumberTheory/ModularForms/QExpansion.html#UpperHalfPlane.qExpansion)
with period one. Use the full-level domain and `CuspForm.peterssonInnerFd`
with measure $dx\,dy/y^2$, of total volume $\pi/3$. Write $a(n)=a_f(n)$,
$e(z)=\exp(2\pi i z)$ and $N(f)^2=\int_{\mathcal F}|f(z)|^2 y^k\,dx\,dy/y^2$.
Use unitary Euler factors, so the functional equation exchanges $s$ and
$1-s$. All values at one below omit the factors at infinity. Use
$\Gamma_{\mathbb R}(s)=\pi^{-s/2}\Gamma(s/2)$ and
$\Gamma_{\mathbb C}(s)=2(2\pi)^{-s}\Gamma(s)$.

## Layer 1: classical and automorphic normalizations

### 1.1 The prime equations

For a nonzero $f$ as above with arbitrary norm, identify simultaneous
eigenvectors of the classical $T_p$ with solutions, for every prime $p$,
of
\[
 A_p a(m)=a(mp)+{\bf1}_{p\mid m}\,p^{k-1}a(m/p)\quad(m\ge0).
\]
Use the sum of the translates $f((z+b)/p)/p$ for $0\le b<p$ and the
term $p^{k-1}f(pz)$. Prove the coefficient formula in both directions
by summing the roots of unity and using uniqueness of the expansion.
Induction on positive indices gives $a(1)\ne0$, since otherwise every
coefficient vanishes. Prove invariance under nonzero scalar multiplication
of $\lambda(n)=a(n)n^{-(k-1)/2}/a(1)$ for $n\ge1$, multiplicativity on
coprime arguments and the recurrence
$\lambda(p^{j+2})=\lambda(p)\lambda(p^{j+1})-\lambda(p^j)$.
Extend to all Hecke indices by the prime-power recurrence and coprime
product formula for the triangular sums, proved by counting their
divisors. Identify $f/a(1)$ with the normalized newform at level one
using the empty oldspace.

*Needs:* Mathlib modular forms, q-expansions and roots of unity.

**Check.** The constant coefficient vanishes. At $m=1$ one obtains
$A_p=a(p)/a(1)$, while at $m=p$ one obtains $\lambda(p^2)=\lambda(p)^2-1$.

### 1.2 Local parameters

Identify the cuspidal representation of the normalized newform over
$\mathbb Q$. Its central character is trivial and it is unramified at every
finite place. Check that its positive lowest weight is $k$. Prove that its
Satake roots $\alpha_p,\alpha_p^{-1}$ sum to $\lambda(p)$ and have
absolute value one. Deduce reality, $|\lambda(p^j)|\le j+1$ by the geometric
sum including repeated roots, and $|\lambda(n)|\le d(n)$, where $d$ counts
positive divisors. Rule out CM by excluding a nontrivial quadratic
self-twist. At a ramified prime of the character the twisted unramified
parameter has nontrivial inertia. Prove that every quadratic extension
of $\mathbb Q$ has such a prime by the quadratic discriminant formula.

*Needs:* §1.1. GL2AutomorphicRepresentationsAndTransfer §R16.6.1. AutomorphicGaloisRepresentations §4.2. Mathlib quadratic fields.

### 1.3 The degree three and degree five functions

Verify regular algebraicity in the algebraic normalization and transport the
lifts back to the unitary normalization. For $j=1,2$ construct the cuspidal
symmetric powers of degrees $2j+1$. Identify their finite standard functions
$A_j$ with the products of
$\prod_{r=-j}^j(1-\alpha_p^{2r}p^{-s})^{-1}$. Show $A_1=L(s,\operatorname{Ad} f)$.
Prove absolute and locally uniform convergence of the products and their
logarithm series for $\Re s>1$, conjugation symmetry and nonvanishing there.
Compute the real Weil parameters by pairing opposite weights in
$\operatorname{Sym}^{2j}$ of the discrete series parameter. The middle
line has sign to the power $j$. Thus the infinite factor is
\[
 \Gamma_{\mathbb R}(s+(j\bmod 2))
 \prod_{\ell=1}^j\Gamma_{\mathbb C}(s+\ell(k-1)).
\]
Prove entireness, the self-dual functional equations with root numbers
of modulus one, and finite conductor one. Establish boundedness of the
completed functions on each fixed vertical strip for each $f$. In the
Godement–Jacquet integral take spherical data at all finite places. At infinity use
the newform matrix coefficient $\beta$ with $\beta(1)=1$ and the
polynomial times Gaussian Schwartz function $\Phi$ of Humphries,
Theorem 4.23. Verify its representation hypotheses and prove the local
integral evaluation with the indicated Haar normalization. Split the
determinant norm at one and use the dual integral on the small half.
On both large halves use an absolutely convergent real abscissa
sufficiently far to the right of the corresponding strip as a majorant. Include the evaluation
and strip estimate in this target.

*Needs:* §1.2. ModularityAndLanglandsExtensions §1.15. AutomorphicLFunctionsAndLocalFactors §AL.2.4.

**Check.** At $j=1$ the trace is $\lambda(p)^2-1$. At $j=2$ the middle
gamma factor is $\Gamma_{\mathbb R}(s)$.

## Layer 2: unfolding and residues

### 2.1 A real limit for the Eisenstein series

For real $1<s\le2$ define $E(z,s)$ by summing $y^s/|cz+d|^{2s}$ over primitive
rows modulo simultaneous sign. Prove convergence, invariance, the bijection
with left translation cosets modulo the center, and
\[
 \lim_{s\downarrow1}(s-1)E(z,s)=3/\pi,\qquad
 (s-1)E(z,s)\ll 1+y^2 \quad(z\in\mathcal F).
\]
Remove primitivity by multiplying by $\zeta(2s)$. The row at $c=0$ is
$\zeta(2s)y^s$. For each $c>0$ compare the sum over all $d$ with its
integral, splitting at the maximum of the summand. The error is at most
$2y^s(cy)^{-2s}$. Summing the integrals gives
$y^{1-s}\zeta(2s-1)\int_{\mathbb R}(1+t^2)^{-s}dt$.
Use the zeta residue, dominated convergence and $y\ge\sqrt3/2$ on the domain.

*Needs:* Mathlib modular group fundamental domain, Riemann zeta and real integration.

**Check.** The integral at one is $\pi$. The factor $1/2$ in the residue
of $\zeta(2s-1)$ is essential for the stated limit.

### 2.2 The Petersson identity

Unfold $\int_{\mathcal F} E(z,s)|f(z)|^2 y^k\,dx\,dy/y^2$ to the strip of
width one. Prove the tiling up to null sets from the fundamental domain
formula and invariance of hyperbolic measure. Use nonnegativity for
interchanging sums and integrals. On each horizontal line apply Parseval
to the absolutely convergent expansion. Evaluate the positive Mellin
integrals to obtain
\[
 \frac{\Gamma(k+s-1)|a(1)|^2}{(4\pi)^{k+s-1}}
 \sum_{n\ge1}\frac{\lambda(n)^2}{n^s}
 =
 \frac{\Gamma(k+s-1)|a(1)|^2}{(4\pi)^{k+s-1}}
 \frac{\zeta(s)A_1(s)}{\zeta(2s)} .
\]
For the Euler identity multiply the generating series of
$\lambda(p^a)^2$ by $(1-X)(1-\alpha_p^2X)(1-\alpha_p^{-2}X)$ and obtain
$1+X$ by recurrence. Justify convergence by the square of the divisor
bound and its local series. Prove exponential decay of $f$ on the cusp
from holomorphy and vanishing at $q=0$. Apply §2.1 and dominated convergence
after multiplication by $s-1$ to conclude
\[
 |a(1)|^2\frac{\Gamma(k)}{(4\pi)^k} A_1(1)=\frac{\pi}{2}N(f)^2 .
\]
Deduce positivity of $A_1(1)$ and check covariance under complex scaling.

*Needs:* §§1.1–1.3. §2.1. Tau Ceti Petersson integral. Mathlib Fourier series and gamma integrals.

## Layer 3: an effective neighborhood of one

### 3.1 Uniform polynomial bounds

Prove $|A_j(s)|\le(3k)^B$ for $|s-2|\le3/2$ with one absolute $B$.
Use the absolutely convergent product on $\Re s=2$, the functional
equation and gamma recurrence on $\Re s=-1$. The absolute ratio of
each pair of gamma factors on these lines is bounded by a fixed
power of $k+|s|+3$, including at reciprocal gamma zeros. Prove the
half-integer shift bounds for the real gamma factor by Stirling
outside a compact set and continuity inside. Bound the uncompleted
functions by an exponential in $|\Im s|$ for each $f$ on the strip
from §1.3 and reciprocal gamma estimates. Apply Phragmén–Lindelöf
after division by $(k+3+s)^M$ with fixed sufficiently large $M$.
Supply the strip lemma by applying the maximum principle on rectangles
with the extra multiplier $\exp(\eta s^2)$ and letting $\eta\downarrow0$.
To the right of the strip use absolute convergence.

*Needs:* §1.3. Mathlib complex gamma function, Stirling estimates and maximum principle.

### 3.2 Local logarithmic derivatives

For analytic $H$ on a neighborhood of $|s-2|\le3/2$ with $|H(2)|\ge1$
and $\sup|H|\le e^M$, prove that there are $O(M)$ zeros, counted with
multiplicity, in $|s-2|\le5/4$. For $|s-2|\le1$ away from zeros prove
\[
 H'(s)/H(s)=\sum_{|\rho-2|\le5/4}(s-\rho)^{-1}+O(M).
\]
Divide out those zeros by Blaschke factors for the radius $3/2$ disk.
Their boundary moduli are one and their central moduli are at most $5/6$.
Use the maximum principle at the center to count them. Construct an
analytic logarithm of the quotient in the open radius $5/4$ disk.
Prove the derivative bound there on radius one by applying Schwarz's
lemma after a disk automorphism and a half-plane to disk map to
$M-\log H_{\rm quotient}$. Include the case of zero real part by the
minimum principle. Bound the regular parts of the removed factors
individually. Also derive the Harnack upper ratio $(1+r)/(1-r)$ at
relative radius $r<1$ for the nonnegative real part of any holomorphic
function on a disk, by the same map.

*Needs:* Mathlib analytic orders of zeros, holomorphic functions on disks, Schwarz lemma and maximum principle.

**Check.** A zero of order three contributes three summands. A constant
of modulus one gives a zero derivative and permits $M=0$.

### 3.3 Excluding a real or complex exceptional zero

Set $D=\zeta^2 A_1^3 A_2$ and $H=(s-1)^2D$. Show that the coefficient of
$p^{-ms}/m$ in $\log D$ is
$(2+\alpha_p^{2m}+\alpha_p^{-2m})^2\ge0$. Thus $H(2)\ge1$ and
$D'(\sigma)/D(\sigma)\le0$ for real $\sigma>1$. Put $L=\log(3k)$.
Apply §§3.1–3.2 with $M=O(L)$, using boundedness of $(s-1)\zeta(s)$
on the disk. All the zeros have real part at most one. Their total
contribution in real part at $\sigma=1+a/L$ is at most $2L/a+CL$.
A zero of $A_1$ within $a/(10L)$ of one contributes at least
$3(0.9/1.1^2)L/a$ on its own, including its multiplicity in $H$.
Choose $0<a<1/10$ so that $2+Ca<3(0.9/1.1^2)$. Conclude that $A_1$
is zero free in that closed disk.

*Needs:* §§3.1–3.2. §1.3. Mathlib Riemann zeta residue.

**Check.** If $\alpha_p^{2m}=-1$ the local log coefficient vanishes.
The pole budget is two. Replacing the cube by a square would invalidate
the strict comparison.

### 3.4 Transport to the edge

Inside the disk of §3.3 take an analytic logarithm of $A_1$. Apply
the Harnack estimate with center $\sigma=1+a/(40L^2)$ and radius
$a/(20L)$ to $BL-\log|A_1|$. The point one is at relative distance
$1/(2L)$. The product gives $|A_1(\sigma)|\ge\zeta(\sigma)^{-3}$.
Use $\zeta(\sigma)\le1+1/(\sigma-1)$ and the Harnack ratio
$1+O(1/L)$ to prove $A_1(1)\gg L^{-6}$ with absolute constant.

*Needs:* §§3.1–3.3. §1.3. §2.2.

## Layer 4: the first Fourier coefficient

### 4.1 Uniform estimates

Combine the residue identity with §3.4. Prove the homogeneous bound
$|a(1)|\sqrt{\Gamma(k)/(4\pi)^k}\ll N(f)\log^3(3k)$ and the unit-norm
epsilon bound in the summary using $\log^3(3x)\ll_\varepsilon x^\varepsilon$
for $x\ge12$. Include the equivalent bounds for
$\rho_f(n)=a(n)n^{-(k-1)/2}\sqrt{\Gamma(k-1)/(4\pi)^{k-1}}$ for $n\ge1$.
In particular $|\rho_f(1)|^2\ll_\varepsilon N(f)^2 k^{-1+\varepsilon}$
by using $\varepsilon/2$ before squaring. The following Lean prototype
fixes the public statement with the prime equations expanded.

```lean
import Mathlib.NumberTheory.ModularForms.LevelOne.DimensionFormula
import TauCeti.NumberTheory.ModularForms.Petersson.Basic

open UpperHalfPlane
open scoped MatrixGroups ModularForm Modular Real

def HoffsteinLockhartLevelOne : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, 0 < C ∧
    ∀ k : ℤ, 12 ≤ k → Even k → ∀ f : CuspForm 𝒮ℒ k,
    f ≠ 0 →
    (∀ p : ℕ, p.Prime → ∃ a : ℂ, ∀ m : ℕ,
      a * (qExpansion 1 f).coeff m = (qExpansion 1 f).coeff (m * p) +
      if p ∣ m then (p : ℂ) ^ (k - 1) * (qExpansion 1 f).coeff (m / p) else 0) →
    Real.sqrt (CuspForm.peterssonInnerFd f f).re = 1 →
    ‖(qExpansion 1 f).coeff 1‖ *
      Real.sqrt (((k.toNat - 1).factorial : ℝ) / (4 * π) ^ k.toNat) ≤ C * (k : ℝ) ^ ε
```

*Needs:* §§1.1–1.2. §2.2. §3.4. Mathlib real powers and factorials.

**Check.** The quotient of the two squared first-coefficient scales
is $4\pi/(k-1)$. Multiplication by a scalar of modulus one preserves
the estimate.

## Scope and ownership

This roadmap covers level one over the rationals, holomorphic positive
even weights and the weight-uniform first coefficient. Its reusable parts
include the real Eisenstein limit, holomorphic residue formula and two
disk estimates. The Maass formula belongs to
AutomorphicLFunctionsAndLocalFactors §AL.3.16. The prime equations give
a test for the existing eigenform carriers. Keep those carriers and the
existing Petersson integral throughout.

## Exact supplier contracts

### From GL2AutomorphicRepresentationsAndTransfer

[§R16.6.1](../GL2AutomorphicRepresentationsAndTransfer/README.md) supplies the
primitive correspondence with conductor, central character, archimedean
discrete series and the normalized finite Whittaker coefficients.

### From AutomorphicGaloisRepresentations

[§4.2](../AutomorphicGaloisRepresentations/README.md) gives Ramanujan–Petersson
at every unramified finite place for the Hilbert eigenform over $\mathbb Q$.

### From ModularityAndLanglandsExtensions

[§1.15](../ModularityAndLanglandsExtensions/README.md) supplies cuspidal
symmetric powers of ranks three and five for non-CM regular algebraic
cuspidal representations over totally real fields, with their local parameters.

### From AutomorphicLFunctionsAndLocalFactors

[§AL.2.4](../AutomorphicLFunctionsAndLocalFactors/README.md) supplies the
global standard integrals, entireness and functional equation for the two
cuspidal lifts. The special archimedean computations belong to §1.3 here.

## References

* J. Hoffstein and P. Lockhart, [Coefficients of Maass forms and the Siegel
  zero](https://www.math.columbia.edu/~goldfeld/CoeffMaassForms.pdf),
  Annals of Mathematics 140 (1994), 161–181, Corollary 0.3 and the
  holomorphic remark on p. 164. See also the appendix by D. Goldfeld,
  J. Hoffstein and D. Lieman on the exceptional zero problem.
* H. Iwaniec and E. Kowalski, *Analytic Number Theory*, Chapters 5 and 14,
  for the log-derivative method and classical modular form conventions.
* P. Humphries, [Archimedean Newform Theory for GLₙ](https://doi.org/10.1017/S1474748024000227),
  Theorem 4.23, for the Godement–Jacquet local test vector.
* H. H. Kim, *Functoriality for the exterior square of GL4 and the symmetric
  fourth of GL2*, Journal of the American Mathematical Society 16 (2003),
  139–183, for the higher symmetric power used in this proof.
