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

The native file defines `Poly`, `PolyFrac`, `embed`, `dunklFraction` and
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
his one-row Pieri at r=1 (J_(1)=αp₁). Macdonald VI.10 gives the same
hook norm/evaluation and normalization. Prove the monomial coefficients of
P_λ are nonnegative for α>0 (Macdonald (10.15)); this positivity, together
with the norm, gives the C-normalization and convergence bounds of §1.2.

*Needs:* MacdonaldPolynomials §3 for the monic basis, regularity and positive
pairing; finite partition arms/legs and symmetric-function specialization.
Sources: Stanley1989 Theorems5.4,5.6,5.8,6.1 (printed94–98, with6.1's
proof following); Macdonald VI.10 (10.15)–(10.16),(10.20)–(10.22),
printed379–381 (PDF390–392). Norm, evaluation and Pieri are owned here.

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
  nonzero under η_i<η_(i+1). Baker–Forrester Lemma2.1 writes the
  eigenvalue gap δ_i,η at scale α=1/k; solving its lower-entry
  formula gives precisely this sign. Their Lemma2.2 gives Φ.
- P_λ/P_λ(1)=1/n! Σ_σ E_η(σz)/E_η(1), for η⁺=λ.

These are required proof inputs of §2.2, not an optional DAHA adapter.
Every composition is generated from zero by Φ and increasing-entry swaps
(Brennecken–Rösler Lemma3.4). This gives the induction for Theorem3.3.
In its raising step η*=−η^R+p implies
η̄*_n=p−η₁−k(n−j), where j−1=#{ℓ>1:η₁<η_ℓ}.
Hence −μ−p+η̄*_n+k(n−1)=−(μ+η₁−k(j−1)), exactly the
new Pochhammer factor. The printed p+η₁ on v2 page12 is a sign error;
page11 also misprints k(n−1) as n−1 and calls Lemma3.1 a proposition.

*Needs:* 1.1,1.1a, composition dominance, permutation actions and Laurent
polynomials. Source: Brennecken–Rösler v2 §3 definitions,(3.3),
Lemma3.1, Lemma3.4, Theorem3.3 proof; Baker–Forrester1998 §2.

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
For f locally integrable with respect to ω_k dx, if
∫|f(x)|E_k(−x,a)ω_k(x)dx<∞, prove L_k f is holomorphic on
Re z>a and p(−D)L_k f=L_k(pf) for every polynomial p.
In particular |f(x)|≤C exp(s‖x‖₁) gives existence on Re z>s.
The local-integrability hypothesis excludes an uncontrolled singularity at 0.

For Re μ>μ₀ and Re z_i>0, prove
∫ E_k(−z,x)Δ(x)^(μ−μ₀−1)ω_k(x)dx
=Γ_n(k;μ·1)Δ(z)^(−μ).
This general-z λ=0 formula is Rösler2020 Theorem5.2, not just its
diagonal Laguerre specialization. Its proof uses the locally convergent Jack
1F0 binomial formula Σ_λ[a]_λ^k C_λ(w)/|λ|!=Δ(1−w)^(−a),
termwise integration near z=1, then holomorphic continuation. That binomial
formula and domination estimate are explicit additional owned inputs here.
Rösler's Γ_n omits d_n; the convention of this roadmap includes it.


Construct the positive Dunkl pairing and the symmetric Jack expansion
`J_k(z,x)=Σ_λ C_λ(z)C_λ(x)/(|λ|! C_λ(1^n))` with locally uniform convergence.
The C-normalization is `Σ_(|λ|=m)C_λ(x)=p₁(x)^m`;
`C_λ=u_λP_λ`, `u_λ=m!/∏_(s∈λ)(a(s)+1+k l(s))`.
Prove this adapter from §1.1a and the supplied Jack basis, with positive nonzero
C_λ(1^n). The coefficient of p₁^m in J_λ is1 (Macdonald (10.29));
expanding p₁^m in the orthogonal basis with §1.1a's norm yields
u_λ=α^m m!/c′_λ. Do not identify monic P, integral J and C normalizations.

*Needs:* §1.1; MacdonaldPolynomials §3 for Jack polynomials, their positive
specialization; §1.1a–1.1b; existing multivariate holomorphy and measure theory.
Kernel construction, bounds and Dunkl pairing are new obligations here.
Sources: Opdam1993 Proposition6.7 for the normalized exponential kernel;
Rösler1999 Theorems1.1–1.2, Proposition5.1, Corollary5.3
for positivity/convex support; Rösler2020 §2, Lemma3.1, Lemma3.3,
Example3.4 and Theorem5.2; Brennecken–Rösler Lemmas6.1–6.2.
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
norm/evaluation (10.16),(10.20); Rösler2020 Theorem5.2 proof.

## Layer 2: concrete integral-transform identities

### 2.1 Jack-inserted Selberg integral

For a,b∈ℂ with Re a>0, Re b>0, real k>0, and λ of length≤n, prove integrability and

`∫_[0,1]^n P_λ(x)∏_i x_i^(a-1)(1-x_i)^(b-1)ω_k(x) dx`
`=S_n(a,b,k) P_λ(1^n) [a+(n-1)k]_λ^k/[a+b+2(n-1)k]_λ^k`.

Here S_n is the scalar Selberg product from SpecialFunctionsGamma §10.2.
Prove the Jack insertion by its Pieri/differential recurrences and boundary
estimates; the scalar λ=0 and column/Aomoto cases are consumed checks, not
new foundations. The restriction k>0 gives a regular Jack index; the a,b domain is the
complex holomorphic domain of the supplied Selberg formula. Source: Kadell's theorem as stated
in Forrester–Warnaar (2.46), with Jack α=1/k.

*Needs:* supplied scalar Selberg/Aomoto and Gamma identities; supplied Jack
basis; §1.1a for Jack Pieri/norm/evaluation; existing integrability and integration-by-parts APIs.

### 2.2 Macdonald's Laplace-transform identity

For k>0, `Re μ>μ₀`, and `Re z_i>0` for every i, prove absolute convergence and

`∫_(0,∞)^n J_k(-z,x)P_λ(x)Δ(x)^(μ-μ₀-1)ω_k(x) dx`
`=Γ_n(k;λ+μ·1) P_λ(1/z)Δ(z)^(-μ)`.

First prove `P_λ(D)Δ(x)^(-μ)=(-1)^|λ|[μ]_λ^k P_λ(1/x)Δ(x)^(-μ)`;
use the required §1.1b composition induction, then §1.2's general-z
λ=0 transform, its polynomial differentiation identity and symmetrization.

This is Brennecken–Rösler Theorems 3.3 and 3.5, including the d_n factor.
Macdonald's older manuscript calls it Conjecture (C); that manuscript supplies
historical notation, while the 2022 paper supplies the proof. For n=1 the
formula is the ordinary Gamma–Laplace integral, supplied by SpecialFunctionsGamma §10.3.

*Needs:* Layer 1; supplied Gamma/Jack facts; full kernel bounds and dominated
convergence. The analytic kernel and operator action on coordinate powers
are the required carriers for this headline. Kadell needs P_λ; Laplace
needs both P_λ and E_k. These are absent in the pinned compiled libraries.

## Checks

D₁x₁=1+k(n−1), D₁x₂=−k. At n=2,
C_(2)+C_(1,1)=(m_(2)+2k/(1+k)m_(1,1))+2/(1+k)e₂=p₁².
At z=s·1, s>0, λ=0, the Laplace formula is the supplied
Laguerre–Selberg integral; d_n(k)=∏Γ(1+jk)/Γ(1+k) is essential.

## Scope, references and credits

No new scalar Selberg theorem, p-adic analysis, all-root-data Dunkl theory,
Hankel inversion or full pFq convergence classification is included. These
targets require substantive kernel and integrability development.
The native polynomial operator statements use real existing carriers; the
analytic headlines remain explicit constructions in this README, without an
opaque kernel standing in for them. `sorry` declarations are unproved roadmap targets.

- R. P. Stanley, *Some combinatorial properties of Jack symmetric functions*,
  Adv. Math.77 (1989),76–115, Theorems5.4,5.6,5.8,6.1.
- I. G. Macdonald, *Symmetric Functions and Hall Polynomials*, 2nd ed.,
  VI.10 (10.15)–(10.22), printed379–381; owner's copy used.
- T. H. Baker, P. J. Forrester, *Nonsymmetric Jack polynomials and integral
  kernels*, Duke Math. J.95 (1998),1–50, §2.
- E. M. Opdam, *Dunkl operators, Bessel functions and the discriminant
  of a finite Coxeter group*, Compositio Math.85 (1993),333–373,
  Definition6.1, Proposition6.7, PDF19–21.
- M. Rösler, *Positivity of Dunkl's intertwining operator*, Duke Math. J.98
  (1999),445–463, Theorems1.1–1.2, Proposition5.1, Corollary5.3.
- M. Rösler, *Riesz distributions and the Laplace transform in the Dunkl
  setting of type A*, J. Funct. Anal.278 (2020),108506; author's revised
  January3,2020 version, Lemmas3.1,3.3, Theorem5.2,
  [public author PDF](https://math.uni-paderborn.de/fileadmin-eim/mathematik/AG_Harmonische_Analysis/Publications_Roesler/Dunkl_Riesz_revised_mod.pdf).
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
