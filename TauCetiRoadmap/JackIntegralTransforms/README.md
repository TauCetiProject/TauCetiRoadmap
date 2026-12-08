# Roadmap: Jack insertions and Dunkl–Laplace transforms

Construct the type-A Dunkl polynomial operators and analytic kernel, then prove
Jack-inserted Selberg integrals and Macdonald's Dunkl–Laplace transform identity.
The scalar Selberg/Aomoto, Laguerre and Hermite integrals belong to main
SpecialFunctionsGamma §10; the Jack basis and its regular positive-parameter
specialization belong to MacdonaldPolynomials §3. They are inputs here.

## Conventions

Use n≥1, type A_(n−1) acting on all n coordinates, and real multiplicity k>0,
with Jack index α=1/k. P_λ is the monic symmetric Jack polynomial. Preserve the
central coordinate and ordinary Lebesgue measure on the positive orthant.
For x with positive coordinates set Δ(x)=∏_i x_i and
`ω_k(x)=∏_(i<j)|x_i-x_j|^(2k)`, `μ₀=k(n−1)`.
The coordinate product Δ is distinct from the Vandermonde appearing in ω.
Polynomial Dunkl algebra holds for every complex k. Positivity and analytic
kernel assertions below use k≥0; k=0 is the limiting α=∞ case, not α=0.

Define `Γ_n(k;λ)=d_n(k)∏_(j=1)^n Γ(λ_j-k(j-1))`,
`d_n(k)=∏_(j=1)^n Γ(1+jk)/Γ(1+k)` and
`[a]_λ^k=∏_(j=1)^n(a-k(j-1))_(λ_j)`.
These conventions match Brennecken–Rösler (3.7); the d_n factor is essential.
For complex z in the right half-plane, Δ(z)^(-μ) means the product of the
coordinate powers using their holomorphic right-half-plane logarithms.

## Layer 1: polynomial operators and the analytic kernel

### 1.1 Type-A Dunkl operators

Construct polynomial linear endomorphisms
`D_i f=∂_i f+kΣ_(j≠i)(f-s_(ij)f)/(x_i-x_j)`.
Prove polynomial cancellation, uniqueness, pairwise commutation and permutation
equivariance. The commutation proof uses the rank-two reflection identities,
not the commutation of ordinary partial derivatives alone. Construct the algebra
map p↦p(D) from this commuting family and its symmetric-factor product rule.

The native file defines `Poly`, `Rat`, `embed`, `dunklFraction` and
`DunklCondition` on existing carriers; `exists_unique_dunkl`, `dunkl_commute`
and `dunkl_equivariant` give actual operator targets. Consume native
`MvPolynomial.pderiv`, coordinate renaming and fraction-field inclusions.
The divided-difference normalization can be compared with
AffineHeckePolynomialRepresentations §1.3, but no affine or p-adic algebra
is a dependency of this construction.

### 1.2 Dunkl and Bessel kernels

For k≥0 construct the entire kernel E_k(z,x) characterized by
`D_i^x E_k(z,x)=z_i E_k(z,x)` and `E_k(z,0)=1`.
Prove existence, uniqueness, coordinate covariance, symmetry, positivity on
real inputs and bounds sufficient for the integrals in Layer 2. Define
`J_k(z,x)=(1/n!)Σ_(σ∈S_n)E_k(z,σx)`.

Construct the positive Dunkl pairing and the symmetric Jack expansion
`J_k(z,x)=Σ_λ C_λ(z)C_λ(x)/(|λ|! C_λ(1^n))` with locally uniform convergence.
The C-normalization is `Σ_(|λ|=m)C_λ(x)=p₁(x)^m`;
`C_λ=c_λP_λ`, `c_λ=m!/∏_(s∈λ)(a(s)+1+k l(s))`.
Prove this adapter from the supplied Jack basis, with positive nonzero
C_λ(1^n). Do not identify monic P, integral J and C normalizations.

*Needs:* §1.1; MacdonaldPolynomials §3 for Jack polynomials, their positive
specialization and norm; existing multivariate holomorphy and measure theory.
Kernel construction, bounds and Dunkl pairing are new obligations here.
Source: Brennecken–Rösler §2, Lemmas 6.1–6.2 and symmetrization.

## Layer 2: concrete integral-transform identities

### 2.1 Jack-inserted Selberg integral

For real a,b,k>0 and λ of length≤n, prove integrability and

`∫_[0,1]^n P_λ(x)∏_i x_i^(a-1)(1-x_i)^(b-1)ω_k(x) dx`
`=S_n(a,b,k) P_λ(1^n) [a+(n-1)k]_λ^k/[a+b+2(n-1)k]_λ^k`.

Here S_n is the scalar Selberg product from SpecialFunctionsGamma §10.2.
Prove the Jack insertion by its Pieri/differential recurrences and boundary
estimates; the scalar λ=0 and column/Aomoto cases are consumed checks, not
new foundations. The safe positive domain is deliberately narrower than the
full complex analytic-continuation domain. Source: Kadell's theorem as stated
in Forrester–Warnaar (2.46), with Jack α=1/k.

*Needs:* supplied scalar Selberg/Aomoto and Gamma identities; supplied Jack
basis/Pieri; existing integrability and integration-by-parts APIs.

### 2.2 Macdonald's Laplace-transform identity

For k>0, `Re μ>μ₀`, and `Re z_i>0` for every i, prove absolute convergence and

`∫_(0,∞)^n J_k(-z,x)P_λ(x)Δ(x)^(μ-μ₀-1)ω_k(x) dx`
`=Γ_n(k;λ+μ·1) P_λ(1/z)Δ(z)^(-μ)`.

First prove `P_λ(D)Δ(x)^(-μ)=(-1)^|λ|[μ]_λ^k P_λ(1/x)Δ(x)^(-μ)`;
combine this with the kernel transform, justified differentiation under the
integral and symmetrization. The nonsymmetric E_η route of the source is an
optional proof adapter requiring its own basis; it is not an assumed supplier
from DAHA's q,t eigenfunctions.

This is Brennecken–Rösler Theorems 3.3 and 3.5, including the d_n factor.
Macdonald's older manuscript calls it Conjecture (C); that manuscript supplies
historical notation, while the 2022 paper supplies the proof. For n=1 the
formula is the ordinary Gamma–Laplace integral, already supplied by main.

*Needs:* Layer 1; supplied Gamma/Jack facts; full kernel bounds and dominated
convergence. The analytic kernel and operator action on coordinate powers
must be constructed before a native statement of this headline is published.

## Scope, references and credits

No new scalar Selberg theorem, p-adic analysis, all-root-data Dunkl theory,
Hankel inversion or full pFq convergence classification is included. These
first targets already require substantive kernel and integrability development.
The native polynomial operator statements use real existing carriers; the
analytic headlines remain explicit constructions in this README, without an
opaque kernel standing in for them. All sorry goals are pending proofs.

- P. J. Forrester and S. O. Warnaar, *The importance of the Selberg integral*,
  Bull. Amer. Math. Soc. 45 (2008), 489–534,
  [arXiv:0710.3981](https://arxiv.org/abs/0710.3981), (2.46).
- I. G. Macdonald, *Hypergeometric functions I*, manuscript of 1987–88 posted
  as [arXiv:1309.4568v1](https://arxiv.org/abs/1309.4568v1), Conjecture (C).
- D. Brennecken and M. Rösler, *Dunkl-Laplace transform and Macdonald's
  hypergeometric series*, [arXiv:2202.12164v2](https://arxiv.org/abs/2202.12164v2),
  Theorems 3.3 and 3.5, Lemmas 6.1–6.2.

Jin-Cheng Guu; the original sol 6.1-assisted roadmap campaign;
AI-assisted follow-up; the cited mathematical authors and textbook suppliers.
