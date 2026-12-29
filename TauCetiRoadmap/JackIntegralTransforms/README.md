# Roadmap: Jack insertions and Dunkl–Laplace transforms

Construct the type-A Dunkl polynomial operators and analytic kernel, then prove
Jack-inserted Selberg integrals and Macdonald's Dunkl–Laplace transform identity.
The scalar Selberg/Aomoto, Laguerre and Hermite integrals belong to
SpecialFunctionsGamma §10; the Jack basis and its regular positive-parameter
specialization belong to MacdonaldPolynomials §3. They are inputs here.

## Conventions

Use n≥1, type A_(n−1) acting on all n coordinates, and real multiplicity k>0,
with Jack index α=1/k. P_λ is the monic symmetric Jack polynomial. Preserve the
central coordinate and ordinary Lebesgue measure on the positive orthant.
For x with positive coordinates set Δ(x)=∏_i x_i and
`ω_k(x)=∏_(i<j)|x_i-x_j|^(2k)`, `μ₀=k(n−1)`.
The coordinate product Δ is distinct from the Vandermonde appearing in ω.
Polynomial Dunkl algebra holds for every complex k. Analytic
kernel and Jack integral assertions below use k>0 throughout.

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
Extend the same formula to smooth functions on S_n-invariant open sets and
to holomorphic functions on complex invariant open sets; the divided difference
extends across x_i=x_j. Prove commutation and equivariance on these domains
and the product rule for a symmetric factor. Laurent polynomials use the
nonzero-coordinate domain; coordinate powers use the positive orthant.

Define `Poly`, `PolyFrac`, `embed`, `dunklFraction` and
`DunklCondition` on existing carriers; `exists_unique_dunkl`, `dunkl_commute`
and `dunkl_equivariant` give actual operator targets. Consume native
`MvPolynomial.pderiv`, coordinate renaming and fraction-field inclusions.
The divided-difference normalization can be compared with
AffineHeckePolynomialRepresentations §1.3, but no affine or p-adic algebra
is a dependency of this construction.

### 1.1a Jack norm, evaluation and one-box Pieri

For real α>0, in the stable Jack power-sum pairing
⟨p_μ,p_ν⟩_α=δ_μν z_μ α^ℓ(μ), define
c_λ(α)=∏_(s∈λ)(αa(s)+l(s)+1),
c′_λ(α)=∏_(s∈λ)(α(a(s)+1)+l(s)).
Prove ⟨P_λ,P_λ⟩_α=c′_λ/c_λ and
P_λ(1^n)=∏_(s∈λ)(n+αa′(s)−l′(s))/c_λ for ℓ(λ)≤n.
The pairing here is the stable symmetric-function pairing, not the finite-
variable torus inner product. Finite-variable evaluation is its specialization.

For λ obtained from μ by adjoining one cell (i,j), let C\R consist of the
cells of μ in column j outside row i. Put
b_ν(s)=(αa_ν(s)+l_ν(s)+1)/(αa_ν(s)+l_ν(s)+α).
Prove e₁P_μ=Σ_(λ/μ one cell) ψ′_(λ/μ)P_λ, with
ψ′_(λ/μ)=∏_(s∈C\R)b_λ(s)/b_μ(s).
All denominators are positive. This roadmap owns these Jack-specific targets;
the q,t Pieri theorem is not silently treated as a Jack theorem.

Use J_λ=c_λP_λ and Stanley's norm/leading coefficient identities to adapt
his one-row Pieri at r=1 (J_(1)=p₁=e₁). Macdonald VI.10 gives the same
hook norm/evaluation and normalization. Prove the monomial coefficients of
P_λ are nonnegative for α>0 (Macdonald (10.15)); this positivity, together
with the norm, gives the C-normalization and convergence bounds of §1.2.

*Needs:* MacdonaldPolynomials §3 for the monic basis, regularity and positive
pairing; finite partition arms/legs and symmetric-function specialization.
Sources: Stanley 1989 Theorems 5.4,5.6,5.8,6.1 (printed pp. 94–98, with 6.1's
proof following); Macdonald VI.10 (10.15)–(10.16),(10.20)–(10.22),
printed pp. 379–381. Norm, evaluation and Pieri are owned here.

### 1.1b Nonsymmetric Jack proof inputs

For κ,η let η⁺ be the sorted partition and w_η the shortest permutation
sending η⁺ to η. Set κ≺η when κ⁺ is strictly below η⁺ in partition
dominance, or κ⁺=η⁺ and w_η is strictly below w_κ in Bruhat order.
Construct the monic E_η, η∈ℕⁿ, triangular in this composition order, as
joint eigenfunctions of A_j=x_jD_j+k(1−n)+kΣ_(i>j)s_ij, with
eigenvalues η̄_j=η_j−k#{i<j:η_i≥η_j}−k#{i>j:η_i>η_j}.
Prove uniqueness and the following identities, extending to η∈ℤⁿ by shifts:

- Δ^p E_η=E_(η+p·1) for integer p whenever defined.
- E_η(1/z)=E_(−η^R)(z^R) for nonzero coordinates.
- ΦE_η=E_(Φη), with Φf(z)=z_n f(z_n,z₁,…,z_(n−1))
  and Φη=(η₂,…,η_n,η₁+1).
- x_nD_n E_η=(η̄_n+k(n−1))E_η.
- For η_i<η_(i+1), E_(s_iη)=d_i^η E_η+s_iE_η with the
  intertwiner scalar d_i^η=−k/(η̄_i−η̄_(i+1)). The gap is
  nonzero under η_i<η_(i+1). Baker–Forrester Lemma 2.1 writes the
  eigenvalue gap δ_i,η at scale α=1/k; solving its lower-entry
  formula gives precisely this sign. Their Lemma 2.2 gives Φ.
- P_λ/P_λ(1)=1/n! Σ_σ E_η(σz)/E_η(1), for η⁺=λ.

These are required proof inputs of §2.2, not an optional DAHA adapter.
Every composition is generated from zero by Φ and increasing-entry swaps
(Brennecken–Rösler Lemma 3.4). This gives the induction for Theorem 3.3.
In its raising step η*=−η^R+p implies
η̄*_n=p−η₁−k(n−j), where j−1=#{ℓ>1:η₁<η_ℓ}.
Hence −μ−p+η̄*_n+k(n−1)=−(μ+η₁−k(j−1)), exactly the
new Pochhammer factor. In the proof of Theorem 3.3, Case 2, use p−η₁ and k(n−1);
the printed p+η₁ and n−1 are misprints, as is the label “Proposition 3.1”.

*Needs:* 1.1, 1.1a, composition dominance, permutation actions and Laurent
polynomials. Source: Brennecken–Rösler v2 §3 definitions,(3.3),
Lemma 3.1, Lemma 3.4, Theorem 3.3 proof; Baker–Forrester 1998 §2.

### 1.2 Dunkl and Bessel kernels

For k>0 construct the entire E_k(z,x), with
D_i^x E_k(z,x)=z_iE_k(z,x), E_k(z,0)=1, and prove uniqueness.
Prove E(z,x)=E(x,z), E(sz,x)=E(z,sx), E(σz,σx)=E(z,x),
and E(z,x+s·1)=exp(sΣz_i)E(z,x). Construct the positive intertwining
measure supported on conv(S_n x), giving E(x,z)=∫exp⟨ξ,z⟩dμ_x(ξ)
for real x and complex z. This implies positivity on real inputs.
Define J_k(z,x)=1/n! Σ_σ E_k(z,σx).

For x in the positive orthant, a∈ℝⁿ and Re z≥a, prove
|E_k(−z,x)|≤exp(−‖x‖₁ min_i a_i), also for J_k.
Define L_k f(z)=∫_(0,∞)^n f(x)E_k(−z,x)ω_k(x)dx.
For f locally integrable with respect to ω_k dx, if
∫|f(x)|E_k(−x,a)ω_k(x)dx<∞, prove L_k f is holomorphic on
Re z>a and p(−D)L_k f=L_k(pf) for every polynomial p.
In particular |f(x)|≤C exp(s‖x‖₁) gives existence on Re z>s.
The local-integrability hypothesis excludes an uncontrolled singularity at 0.



Define the real-polynomial Dunkl pairing [p,q]_k=(p(D)q)(0). Prove
symmetry, positive definiteness for k>0 and Jack orthogonality of its
S_n-invariant part (distinct partitions are orthogonal). This is distinct
from the stable power-sum pairing of §1.1a. Prove the symmetric Jack expansion
`J_k(z,x)=Σ_λ C_λ(z)C_λ(x)/(|λ|! C_λ(1^n))` with locally uniform convergence.
The C-normalization is `Σ_(|λ|=m)C_λ(x)=p₁(x)^m`;
`C_λ=u_λP_λ`, `u_λ=m!/∏_(s∈λ)(a(s)+1+k l(s))`.
Prove this adapter from §1.1a and the supplied Jack basis, with positive nonzero
C_λ(1^n). The coefficient of p₁^m in J_λ is 1 (Macdonald (10.29));
expanding p₁^m in the orthogonal basis with §1.1a's norm yields
u_λ=α^m m!/c′_λ. Do not identify monic P, integral J and C normalizations.

*Needs:* §1.1; MacdonaldPolynomials §3 for Jack polynomials, their positive
specialization; §1.1a–1.1b;
existing multivariate holomorphy and measure theory.
Kernel construction, bounds and Dunkl pairing are new obligations here.
Sources: Opdam 1993 Proposition 6.7 for the normalized exponential kernel;
Rösler 1999 Theorems 1.1–1.2, Proposition 5.1, Corollary 5.3
for positivity/convex support; Rösler 2020 §2, Lemma 3.1, Lemma 3.3,
Example 3.4, Lemma 5.1 and Theorem 5.2; Brennecken–Rösler Lemmas 6.1–6.2.
Use πx=x−(Σx_i/n)·1. Prove the type-A central adapter
E_all(z,x)=exp((Σz_i)(Σx_i)/n)E_essential(πz,πx);
the root/reflection part acts only on the sum-zero space.

Prove the Jack Cauchy identity from the orthogonal basis and its closed norm:
Σ_λ P_λ(x)Q_λ(y)=∏_(i,j)(1−x_i y_j)^(−k), with Q=P/norm.
Specializing y=1^m and using §1.1a's evaluation yields the 1F0 identity
at a=km. Every homogeneous coefficient is a polynomial in a, so equality
at infinitely many such m proves it for all a∈ℂ. Absolute convergence near
zero follows from positivity and Σ_|λ|=d C_λ(|w|)=(Σ|w_i|)^d:
choose A≥1 with A≥|a−k(j−1)| for all j; then |[a]_λ^k|≤(A)_d.
The majorant Σ_d (A)_d/d! (Σ|w_i|)^d converges for Σ|w_i|<1.
This supplies the binomial and domination inputs of the λ=0 transform.
Source: Macdonald VI.10 Cauchy specialization (10.3)–(10.4),
norm/evaluation (10.16),(10.20); Rösler 2020 Theorem 5.2 proof.

### 1.2a General-z scalar Dunkl–Laplace transform

For Re μ>μ₀ and Re z_i>0, prove
∫ E_k(−z,x)Δ(x)^(μ−μ₀−1)ω_k(x)dx
=Γ_n(k;μ·1)Δ(z)^(−μ).
This general-z λ=0 formula is Rösler 2020 Theorem 5.2, not just its
diagonal Laguerre specialization. Its proof uses the locally convergent Jack
1F0 binomial formula Σ_λ[a]_λ^k C_λ(w)/|λ|!=Δ(1−w)^(−a),
termwise integration near z=1, then holomorphic continuation. The inserted Laguerre integral of §2.1a evaluates every Jack term; the
binomial formula and domination estimate of §1.2 justify the summation.
The proof order is §2.1 → §2.1a → §1.2a → §2.2.
Rösler's Γ_n omits d_n; the convention of this roadmap includes it.


*Needs:* §1.2 kernel bounds, holomorphic continuation and Jack binomial
majorant; §2.1–2.1a for the inserted Laguerre coefficients.

## Layer 2: concrete integral-transform identities

### 2.1 Jack-inserted Selberg integral

For a,b∈ℂ with Re a>0, Re b>0, real k>0, and λ of length≤n, prove integrability and

`∫_[0,1]^n P_λ(x)∏_i x_i^(a-1)(1-x_i)^(b-1)ω_k(x) dx`
`=S_n(a,b,k) P_λ(1^n) [a+(n-1)k]_λ^k/[a+b+2(n-1)k]_λ^k`.

Here S_n is the scalar Selberg product from SpecialFunctionsGamma §10.2.
Use the following owned interlacing inputs for a dimension-induction proof;
the one-box Pieri rule alone is not claimed to close the insertion argument.
For 0<x₁<⋯<x_n and ℓ(λ)<n, put
A_(λ,n,k)=∏_(i=1)^(n−1)Γ(λ_i+(n−i+1)k)/[Γ(λ_i+(n−i)k)Γ(k)].
Prove the Okounkov–Olshanski formula
P_λ(x)=A_(λ,n,k)∏_(i<j)(x_j−x_i)^(1−2k)
·∫_(x₁<y₁<x₂<⋯<y_(n−1)<x_n)P_λ(y)
  ∏_(i<j)(y_j−y_i)∏_(i,j)|y_i−x_j|^(k−1)dy.
This is Warnaar Theorem 4, the q→1, t=q^k limit of Okounkov
Theorem I (3.2); prove the limiting/intertwining and leading-coefficient
argument here from the Jack characterization, with endpoint estimates.
The normalization is the reciprocal beta product, not P_λ(1^n).

Also prove the Dixon–Anderson interlacing integral for Re a_j>0:
∫_(y≺x)∏_(i<j)(y_j−y_i)∏_(i,j)|y_i−x_j|^(a_j−1)dy
=[∏_j Γ(a_j)/Γ(Σ_j a_j)]∏_(i<j)(x_j−x_i)^(a_i+a_j−1).
A route is the positive-residue simplex change of variables for
∏(z−y_i)/∏(z−x_j), its Vandermonde Jacobian and the Dirichlet integral.
Apply it with outer points (0,y₁,…,y_(n−1),1) and exponents
(a,k,…,k,b) after swapping the interlacing integrals. For the ordered
chamber integral I_(λ,n), this gives the explicit dimension recurrence
I_(λ,n)(a,b,k)=I_(λ,n−1)(a+k,b+k,k)
·Γ(a)Γ(b)/Γ(a+b+(n−1)k)
·∏_(i=1)^(n−1)Γ(λ_i+(n−i+1)k)/Γ(λ_i+(n−i)k).
First remove λ_n by P_λ=Δ^λ_n P_(λ−λ_n·1) and shift a accordingly;
then use the recurrence and the n=1 beta integral. Restore the chamber
factor n! and §1.1a's principal evaluation to get the displayed formula.
Prove absolute integrability/Fubini first, and continue in complex a,b.
The scalar λ=0 and column/Aomoto cases are supplied checks. The restriction k>0 gives a regular Jack index; the a,b domain is the
complex holomorphic domain of the supplied Selberg formula. Source: Kadell's theorem as stated
in Forrester–Warnaar (2.46), with Jack α=1/k; Warnaar 2007
Theorems 3–4 and the complete proof of Theorem 3; Okounkov 1997/1998
§3, Theorem I (3.2) and Proposition 3.10 for the interlacing normalization.

*Needs:* supplied scalar Selberg/Aomoto, Beta/Dirichlet and Gamma identities; supplied Jack
basis; §1.1a for Jack norm/evaluation; the interlacing inputs constructed
above; existing integrability, change-of-variables and Fubini APIs.

### 2.1a Jack-inserted Laguerre integral

For real k>0, Re μ>μ₀ and every partition λ with ℓ(λ)≤n, prove absolute
convergence and
∫_(0,∞)^n P_λ(x)e^(−Σx_i)Δ(x)^(μ−μ₀−1)ω_k(x)dx
=Γ_n(k;μ·1)[μ]_λ^k P_λ(1^n).
Deduce this from §2.1 with a=μ−μ₀ by y=x/b and real b→∞.
Homogeneity contributes b^(−|λ|), the denominator Pochhammer is
asymptotic to b^|λ|, and Gamma ratios satisfy Γ(b+x)/Γ(b+y)∼b^(x−y).
Prove a uniform integrable majorant before dominated convergence, using
(1−x/b)^(b−1)≤e^(−x/2) for b≥2 on 0≤x<b and a polynomial bound
for P_λ; handle the Vandermonde and orthant boundary with Re μ>μ₀.
The limiting scalar is d_n(k)∏_j Γ(μ−k(j−1)). This input precedes
§1.2a's general-z transform and does not use §2.2.

*Needs:* §2.1; homogeneity of the supplied Jack basis; Gamma-ratio
asymptotics, orthant integrability and dominated convergence.
Source: Rösler 2020 Lemma 5.1 and its Kadell-to-Laguerre limit discussion.

### 2.2 Macdonald's Laplace-transform identity

For k>0, `Re μ>μ₀`, and `Re z_i>0` for every i, prove absolute convergence and

`∫_(0,∞)^n J_k(-z,x)P_λ(x)Δ(x)^(μ-μ₀-1)ω_k(x) dx`
`=Γ_n(k;λ+μ·1) P_λ(1/z)Δ(z)^(-μ)`.

First prove `P_λ(D)Δ(x)^(-μ)=(-1)^|λ|[μ]_λ^k P_λ(1/x)Δ(x)^(-μ)`;
use the required §1.1b composition induction, then §1.2a's general-z
λ=0 transform, §1.2's polynomial differentiation identity and symmetrization.

This is Brennecken–Rösler Theorems 3.3 and 3.5, including the d_n factor.
Macdonald's older manuscript calls it Conjecture (C); that manuscript supplies
historical notation, while the 2022 paper supplies the proof. For n=1 the
formula is the ordinary Gamma–Laplace integral: SpecialFunctionsGamma
§10.3 supplies z=1, real positive z follows by scaling, and complex Re z>0
follows by §1.2 holomorphic continuation.

*Needs:* Layer 1 including §1.2a, §2.1–2.1a; supplied Gamma/Jack facts; full kernel bounds and dominated
convergence. The analytic kernel and operator action on coordinate powers
are the required carriers for this headline. Kadell needs P_λ; Laplace
needs both P_λ and E_k.

### 2.3 Injectivity and inversion of the same Dunkl–Laplace transform

Retain n≥1, k>0, the actual full kernel E_k and §1.2's transform L_k.
These are type-A Laplace targets; they do not assert Hankel inversion.

**Weighted Dunkl L¹ inversion target.** On all n real coordinates define
`ω_k(x)=∏_(i<j)|x_i−x_j|^(2k)`, `γ=k n(n−1)/2` and
`c_k=∫_Rⁿ exp(−||x||²/2)ω_k(x)dx=(2π)^(n/2)d_n(k)>0`.
For `F∈L¹(Rⁿ,ω_k dx)`, define the actual full-kernel transform

`F̂(y)=c_k⁻¹∫_Rⁿ F(x)E_k(−iy,x)ω_k(x)dx`.

Prove `|E_k(iy,x)|≤1` using §1.2's positive intertwining measure,
absolute existence and bounded continuity of F̂. If additionally
`F̂∈L¹(Rⁿ,ω_k dy)`, prove

`F(x)=c_k⁻¹∫_Rⁿ F̂(y)E_k(iy,x)ω_k(y)dy`

for ω_k dx-almost every x. The inverse integral gives a continuous
representative by dominated convergence; equality with an already continuous
F is pointwise because ω_k dx has full support. Arbitrary L¹ representatives
have only the almost-everywhere conclusion. In particular F̂=0 gives
injectivity, since the zero transform satisfies the extra L¹ premise.
Rösler 2020 §2, p. 5, recalls this theorem; Rösler's survey Definition 2.38
and Theorem 2.41(3), pp. 15–16, state it and attribute its proof to Dunkl
and de Jeu. The target is owned here, with the following explicit proof route.

For t>0, prove the Gaussian reproduction identity for
`Γ_k(t,x,z)=c_k⁻¹(2t)^(−γ−n/2)exp(−(||x||²+||z||²)/(4t))`
`·E_k(x/√(2t),z/√(2t))`, namely

`Γ_k(t,x,z)=c_k⁻²∫_Rⁿ exp(−t||y||²)E_k(ix,y)E_k(−iz,y)ω_k(y)dy`.

Establish positivity, mass one, weighted L¹ boundedness and the approximate
identity `H_tF→F` in weighted L¹ as t↓0, where
`H_tF(x)=∫Γ_k(t,x,z)F(z)ω_k(z)dz`. With the kernel bound and absolute
Fubini, obtain
`H_tF(x)=c_k⁻¹∫exp(−t||y||²)F̂(y)E_k(iy,x)ω_k(y)dy`.
If F̂ is L¹, dominated convergence makes this converge uniformly to the
inverse integral; weighted L¹ convergence and a subsequence identify that
same F almost everywhere. Derive the reproduction and mass-one inputs directly from survey
Proposition 2.37(2), printed pp. 14–15: apply its reproducing formula
at ia and −ib, then substitute u=√(2t)y in the integral. For the moments use
Proposition 2.37(1) with linear and quadratic polynomials to prove
`∫z Γ_k(t,x,z)ω_k(z)dz=x` and
`∫||z−x||² Γ_k(t,x,z)ω_k(z)dz=2t(n+2γ)`.
For every δ>0 this gives the uniform concentration bound
`∫_(||z−x||≥δ)Γ_k(t,x,z)ω_k(z)dz≤2t(n+2γ)/δ²`.
Positivity, kernel symmetry and mass one give weighted L¹ contractivity.
Prove the approximate identity first for compactly supported continuous
functions using uniform continuity, finite weighted measure on compact
sets and that concentration bound; use symmetry to bound the contribution
outside the enlarged support. Extend by density and contractivity to
weighted L¹. These are full proof targets, not an appeal to inversion.
Survey Definition 4.12 and Lemma 4.13, pp. 27–28, state the heat-kernel
facts, but the latter’s translation route uses inversion; the independent
inputs here are Proposition 2.37 and the stated moment/density arguments.
Theorem 4.15 cannot be used to prove its own prerequisite.
Alternatively follow the original de Jeu/Dunkl inversion proof. Ordinary
Fourier inversion alone does not supply either type-A route.

**Same-function vertical-line consumer.** Use scalar s∈R as the constant vector s·1. For f locally integrable
with respect to ω_k dx, require
`∫_(0,∞)^n |f(x)| exp(−sΣx_i) ω_k(x)dx<∞`.
Its zero-extension times `exp(−sΣx_i)` lies in L¹(Rⁿ,ω_k dx).
The central-coordinate kernel identity identifies its Dunkl Fourier
transform with `L_k f(s·1+iy)/c_k`, where
`c_k=∫_Rⁿ exp(−||x||²/2)ω_k(x)dx=(2π)^(n/2)d_n(k)`.

Prove vertical-line injectivity: if `L_k f(s·1+iy)=0` for every real y,
then f=0 almost everywhere with respect to ω_k dx. If additionally
`y↦L_k f(s·1+iy)` lies in L¹(Rⁿ,ω_k dy), prove the zero-extension
has a continuous representative whose positive-orthant value is

`f₀(x)=exp(sΣx_i)/c_k² · ∫_Rⁿ L_k f(s·1+iy)E_k(iy,x)ω_k(y)dy`.

Prove absolute convergence, the central-shift/normalization comparison
and equality with the original function almost everywhere. Preserve
pointwise equality only for continuous representatives. This consumes the weighted Dunkl L¹ inversion target above on the same
zero-extension, with the factor c_k⁻¹ from each transform. The normalization
agrees with Rösler 2020 Theorem 3.6 and Corollary 3.7, printed p. 10.
With the averaged kernel J_k, arbitrary f is replaced by its S_n
average; injectivity on all nonsymmetric f is not asserted for J_k.

**Pointwise Post–Widder inversion.** Let f be measurable and bounded
on the positive orthant, and continuous at a specified ξ with every
ξ_i>0. For positive integers ν define `z_ν=ν/ξ` coordinatewise,
`μ_ν=ν+μ₀+1`, and `C_ν(ξ)=Δ(z_ν)^μ_ν/Γ_n(k;μ_ν·1)`.
Here Δ is the coordinate product, and its power is positive-real.
Prove the exact limit

`f(ξ)=lim_(ν→∞) (−1)^(nν) C_ν(ξ) ((Δ(D))^ν L_k f)(z_ν)`.

Use `Δ(D)=D₁⋯D_n` on the actual holomorphic transform, with §1.1's
commuting operators and removable divided differences. Positive ν
avoids evaluation at the boundary z=0. The ξ_i need not be distinct;
retain the coincident-coordinate extension rather than discarding those
points. This is Brennecken–Rösler v2 Theorem7.1, printed pp.25–27.

For an explicit finite-moment proof route on these same carriers,
construct the probability measures on Rⁿ supported in the orthant,

`dm_ν(x)=C_ν(ξ) E_k(−z_ν,x)Δ(x)^ν ω_k(x)dx`.

Use §1.2a to prove total mass one. First add the nonsymmetric adapter
of §2.2, Brennecken–Rösler Theorem3.5(1): the same full-kernel integral
with E_η in place of P_λ equals
`Γ_n(k;η⁺+μ·1)E_η(1/z)Δ(z)^(−μ)`.
Its proof uses the explicit nonsymmetric operator identity
`E_η(D)Δ(x)^(−μ)=(−1)^|η|[μ]_(η⁺)^k E_η(1/x)Δ(x)^(−μ)`
on the S_n-invariant domain where every x_i≠0, with logarithm branches
compatible with coordinate permutations (in particular, a single branch
on each sign component of Δ(x)), from Brennecken–Rösler Theorem 3.3(1).
The identity is linear in Δ^(−μ), so an S_n-invariant locally constant
branch multiplier preserves it. Prove the corresponding holomorphic
extension on each compatible complex logarithm domain used by the adapter.
The Laplace adapter retains §2.2's
`k>0`, `Re μ>μ₀` and `Re z_i>0` for every i. Polynomial differentiation
of the same scalar transform and
`Γ_n(k;μ·1)[μ]_(η⁺)^k=Γ_n(k;η⁺+μ·1)` give the displayed identity.
It does not follow merely by reversing symmetrization. Then prove

`∫ E_η(x)dm_ν(x)=[μ_ν]_(η⁺)^k/ν^|η| · E_η(ξ)`.

The multiplier is the finite product
`∏_(j=1)^n ∏_(a=0)^(η⁺_j−1)(1+(1+k(n−j)+a)/ν)`.
Prove its limit is one for every fixed η. Establish that the real
monic E_η of degrees at most two give the triangular basis of real
polynomials of those degrees on §1.1b's actual carrier. The exact
moments then yield `∫||x−ξ||²dm_ν→0`. Chebyshev's inequality gives
concentration in every ξ-neighbourhood; splitting the bounded integral
into that neighbourhood and its complement proves `∫f dm_ν→f(ξ)`.
Finally `p(−D)L_k f=L_k(pf)` with p=Δ^ν supplies the displayed
Post–Widder operator and sign. Prove all absolute-integrability and
same-function identities, not just convergence of separately selected
moments. This is a direct proof route for the same theorem; the source
proves it differently, as described below.

The source paper instead uses its full nonsymmetric kernel series and
Dunkl Lévy continuity (Lemma7.2, citing Rösler–Voit1998). If that route
is selected, prove those inputs and choose the fixed integer majorant
index strictly greater than `max_i ξ_i||z||_∞`; a boundary equality
can destroy exponential decay. Keep the multiplier as the exact Gamma
ratio and the scaled finite product above. The alternative Lévy theorem
requires its own complete source proof.

**Acceptance:** prove the weighted Dunkl L¹ transform and inversion target
above, including its reproduction/approximate-identity inputs or a complete
primary proof; then weighted vertical-line injectivity and its stated
Fourier-inversion consumer, then the full bounded-function pointwise
Post–Widder theorem with all kernel, operator, Gamma and moment
comparisons. For n=1 this specializes to the classical Post–Widder
formula with Γ(ν+1); compare
`TauCeti.integral_gammaMeasure_eq_smul_iteratedDeriv` in
`TauCeti/Analysis/LaplaceTransform/PostWidder.lean` at a=ν/ξ>0 and k=ν.
Retain its eventual `HasLaplace f z (F z)` near a, complex normed-space and
scalar/cast premises. This native one-variable integral identity does not
prove the full type-A pointwise theorem.
*Needs:* §§1.1–1.2a,2.2 and its specified nonsymmetric adapter;
the weighted Dunkl L¹ inversion target and its exact Gaussian reproduction,
weighted approximate identity, full-support and continuity inputs;
SpecialFunctionsGamma §10.3 (Mehta's integral at c=k), finite
real-polynomial bases and measure concentration. Generic scalar integrals remain with SpecialFunctionsGamma.
The type-A Dunkl Fourier and specialized probability comparisons are
owned here, downstream of the Jack/kernel and inserted-integral inputs.
They introduce no reverse edge into the earlier transform identities.

## Checks

D₁x₁=1+k(n−1), D₁x₂=−k. At n=2,
C_(2)+C_(1,1)=(m_(2)+2k/(1+k)m_(1,1))+2/(1+k)e₂=p₁².
At z=s·1, s>0, λ=0, the Laplace formula is the supplied
Laguerre–Selberg integral; d_n(k)=∏Γ(1+jk)/Γ(1+k) is essential.

## Normalization control

At n=1 (where k does not enter) prove `c_k=√(2π)`,
`Γ_k(t,x,z)=(4πt)^(−1/2)exp(−(x−z)²/(4t))`, and
`c_k⁻²=1/(2π)` for the composed inversion constant. The transform itself
uses c_k⁻¹; the normalization of c_k uses exp(−||x||²/2).
The centered second moment is 2t, as required by the general moment target.

## Scope, references and credits

Historical motivation: Jack's 1970 publisher synopsis says that an attempt to
evaluate integral (5), using an orthogonal-matrix decomposition, led to his
parameter-dependent invariant polynomials. His 1972 publisher synopsis
identifies the 1970 §5 definition of pre-zonal polynomials by a surface integral.
Koornwinder's 2010 review (p. 2) connects this work to multivariate statistics
and integrals over matrix spaces, calling the family J_λ^(α). Like the two
publisher synopses, it specifies no normalization or partitionwise comparison
with Jack's original polynomials. These accounts alone do not identify the
original polynomials with the monic P, integral J or C used here.
The original equation (5), its domain, measure and normalization are outside
this roadmap; an additional original-Jack integral target would require them.
The concrete
Dunkl–Laplace targets above retain their stated modern proof sources.

Rösler's survey *Dunkl operators: theory and applications*,
arXiv:math/0210366v1 (2002), gives further context. Its §2.3 discusses
the Fischer/Dunkl pairing and Gaussian integral context; §2.6 defines the
Fourier-type Dunkl transform on all real coordinates, and Examples 3.5(3)
connects nonsymmetric Jack polynomials to generalized Hermite systems.
That Fourier-type transform is distinct from the positive-orthant
Dunkl–Laplace transform in §2.2 here. Its Theorem 2.41
is stated without proof and refers to primary sources. Definition 2.38
and Theorem 2.41(3) give §2.3's weighted L¹ inversion statement, whose
proof is required there. Parts (1) and (2), the Schwartz homeomorphism and
Plancherel statements, remain supplementary context unless separately targeted. The survey does not discuss Jack's original integral (5)
or its normalization.


No new scalar Selberg theorem, p-adic analysis, all-root-data Dunkl theory,
Hankel inversion or full pFq convergence classification is included. These
targets require substantive kernel and integrability development.


- H. Jack, *A class of symmetric polynomials with a parameter*,
  Proc. Roy. Soc. Edinburgh A 69 (1970), 1–18,
  [DOI:10.1017/S0080454100008517](https://doi.org/10.1017/S0080454100008517),
  cited for its publisher synopsis only.
- H. Jack, *A Surface Integral and Symmetric Functions*,
  Proc. Roy. Soc. Edinburgh A 69 (1972), 347–364,
  [DOI:10.1017/S0080454100008815](https://doi.org/10.1017/S0080454100008815),
  cited for its publisher synopsis only.
- T. H. Koornwinder, *Review of “Jack, Hall-Littlewood and Macdonald
  polynomials”, V. B. Kuznetsov and S. Sahi (eds.)*,
  [public review](https://staff.fnwi.uva.nl/t.h.koornwinder/art/review/JackHallLittlewoodReview.pdf),
  preprint March 5, 2010, pp. 1–2 for historical context.
- R. P. Stanley, *Some combinatorial properties of Jack symmetric functions*,
  Adv. Math. 77 (1989), 76–115, Theorems 5.4,5.6,5.8,6.1.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.,
  VI.10 (10.15)–(10.22), printed pp. 379–381.
- T. H. Baker, P. J. Forrester, *Nonsymmetric Jack polynomials and integral
  kernels*, Duke Math. J. 95 (1998), 1–50, §2.
- E. M. Opdam, *Dunkl operators, Bessel functions and the discriminant
  of a finite Coxeter group*, Compositio Math. 85 (1993), 333–373,
  Definition 6.1, Proposition 6.7, pp. 350–352.
- M. Rösler, *Dunkl operators: theory and applications*,
  [arXiv:math/0210366v1](https://arxiv.org/abs/math/0210366v1) (2002),
  §§2.3, 2.6 and Examples 3.5(3), pp. 7–9, 15–16, 20–21;
  Proposition 2.19 and the Macdonald-type formula (2.5), pp. 8–9,
  supply the polynomial pairing identity. From (2.5), Proposition 2.37,
  pp. 14–15, proves the reproducing formulas used for the independent
  heat-kernel route; part (2) supplies reproduction and mass one, and
  part (1) supplies the linear and quadratic moment inputs.
  Definition 2.38/Theorem 2.41(3) state weighted L¹ inversion without proof;
  Definition 4.12/Lemma 4.13, pp. 27–28, state heat-kernel inputs.
  Theorem 4.15 uses inversion and is not its independent proof.
- M. Rösler, *Positivity of Dunkl's intertwining operator*, Duke Math. J. 98
  (1999), 445–463, Theorems 1.1–1.2, Proposition 5.1, Corollary 5.3.
- M. Rösler, *Riesz distributions and the Laplace transform in the Dunkl
  setting of type A*, J. Funct. Anal. 278 (2020), 108506; author's revised
  January 3, 2020 version, §2 p. 5, Lemmas 3.1, 3.3, 5.1, Theorem 5.2,
  Theorem 3.6 and Corollary 3.7 p. 10,
  [public author PDF](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG_Harmonische_Analysis/Publications_Roesler/Dunkl_Riesz_revised_mod.pdf).
- P. J. Forrester and S. O. Warnaar, *The importance of the Selberg integral*,
  Bull. Amer. Math. Soc. 45 (2008), 489–534,
  [arXiv:0710.3981](https://arxiv.org/abs/0710.3981), (2.46).
- S. O. Warnaar, *On the generalised Selberg integral of Richards and Zheng*,
  [arXiv:0708.3107v1](https://arxiv.org/abs/0708.3107v1), Theorems 3–4
  and proof of Theorem 3.
- A. Okounkov, *(Shifted) Macdonald polynomials: q-integral representation
  and combinatorial formula*, Compositio Math. 112 (1998), 147–182,
  [arXiv:q-alg/9605013v2](https://arxiv.org/abs/q-alg/9605013v2),
  §3 Theorem I (3.2), Proposition 3.10 and the Jack limiting adapter.
- I. G. Macdonald, *Hypergeometric functions I*, manuscript of 1987–88 posted
  as [arXiv:1309.4568v1](https://arxiv.org/abs/1309.4568v1), Conjecture (C).
- D. Brennecken and M. Rösler, *Dunkl-Laplace transform and Macdonald's
  hypergeometric series*, [arXiv:2202.12164v2](https://arxiv.org/abs/2202.12164v2),
  Theorems 3.3 and 3.5, Lemmas 6.1–6.2, Theorem 7.1 and Lemma 7.2.
- M. de Jeu, *The Dunkl transform*, Invent. Math. 113 (1993), 147–162,
  alternative proof of Dunkl inversion.
- M. Rösler and M. Voit, *Markov processes related with Dunkl operators*,
  Adv. Appl. Math. 21 (1998), 575–643, alternative Lévy-continuity proof
  provenance cited by Brennecken–Rösler Lemma 7.2.

Authorship: Jin-Cheng Guu, sol 6.1, and the cited textbooks and mathematical sources.
