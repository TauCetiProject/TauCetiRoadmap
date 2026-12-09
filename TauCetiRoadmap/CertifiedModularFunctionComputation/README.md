# Roadmap: certified Fourier collocation for modular functions

**Summary.** Construct explicit analytic error bounds for Fourier collocation of already existing vector-valued modular functions. The resulting certificates prove injectivity of a selected coefficient map and conditional coefficient enclosures. They reuse the Fourier estimates of CertifiedFourierApproximation, the carrier of QSeriesPartitionsAndMockModularForms, and verified finite linear systems. A separate dimension lower bound or existence theorem is required to construct a basis or realize prescribed data. The zero-dimensional coefficient space is a separate trivial case.

## Conventions

Let `d≥1` and `ρ : SL₂(ℤ) → GL_d(ℂ)` be an independently established representation, `k ≥ 0` an integer, and `F(γτ)=(cτ+d)^k ρ(γ)F(τ)`. Work in a fixed basis with `ρ(T)=diag(exp(2πi r_i))`, real `0≤r_i<1`. The chosen coordinate norm is the maximum norm; put `s=‖ρ(S)⁻¹‖∞`. No unitary condition for S in this basis is presumed. Central compatibility is required on the actual value span as in VectorValuedModularFunctions §1.2.

Assume F is holomorphic on the upper half-plane and has the locally uniformly convergent shifted expansions at every positive height

`F_i(τ)=Σ_(n≥n₀,i) a_i(n) exp(2πi(n+r_i)τ)`.

Fix the integer lower bounds independently for the whole space under consideration. The carrier, cusp growth and expansion theorem are consumed from QSeriesPartitionsAndMockModularForms §§8.1, 8.4a and VectorValuedModularFunctions §§1.1, 2.1. All Fourier integrals below use the periodic gauge and period one. Allow negative actual exponents in the retained finite part.

## Layer 1: a norm bound from automorphy and Fourier tails

### 1.1 Horocycle supremum and coefficient bound

Choose `0<y₀<√3/2`. Continuity and the unit-modulus T eigenvalues make

`M₀(F)=max_(x∈[-1/2,1/2]) ‖F(x+iy₀)‖∞`

finite. Fourier coefficient extraction on the periodic gauge gives

`|a_i(n)| ≤ M₀(F) exp(2π(n+r_i)y₀)`.

The supremum depends on F and is not an independently computed certificate input. Supply uniform convergence on the integration line and justify coefficient extraction; an L² expansion alone does not supply this assertion.

*Needs:* CertifiedFourierApproximation §1.1; compactness and continuity; the stated shifted-expansion supplier.

### 1.2 Explicit tail and retained coefficient scaling

Set `r₀=y₀/(1/4+y₀²)` and choose `y₀<y_s<min(r₀,√3/2)`. Choose finite cutoffs `N_i>n₀,i` with `N_i+r_i≥0`, and let `I={(i,n):n₀,i≤n<N_i}`. Define

`u_i(n)=a_i(n) exp(-2π(n+r_i)y_s)` for `(i,n)∈I`.

For any `h>y₀` define

`δ_i(h)=exp(-2π(N_i+r_i)(h-y₀))/(1-exp(-2π(h-y₀)))`, `δ(h)=max_i δ_i(h)`.

The discarded tail at any height at least h has norm at most `δ(h) M₀(F)`. Prove the geometric summation, uniform convergence on closed regions above h, and monotonicity using `N_i+r_i≥0`. Increasing cutoffs decreases these particular tail bounds; it does not by itself prove that a later finite minor is well conditioned.

For each retained exponent `t=n+r_i`, put

`β_i(n)=max(exp(-2πt(r₀-y_s)), exp(-2πt(1/y₀-y_s)))`,

`A=max_i Σ_(n₀,i≤n<N_i) β_i(n)`.

The two endpoints are needed because retained exponents may be negative. The S-image of `x+iy₀`, with `|x|≤1/2`, has height in `[r₀,1/y₀]`. Thus its retained finite sum has norm at most `A‖u‖∞`.

*Needs:* §1.1; CertifiedFourierApproximation's geometric tail estimates; elementary complex exponential and finite-sum inequalities.

### 1.3 Global bound in terms of retained coefficients

Automorphy under S gives

`M₀(F) ≤ σ(A‖u‖∞ + δ(r₀)M₀(F))`, where `σ=y₀^(-k)s`.

If an exact real inequality certificate proves `σδ(r₀)<1`, set

`B=σA/(1-σδ(r₀))`.

Then `M₀(F)≤B‖u‖∞`. This uses `|x+iy₀|^(-k)≤y₀^(-k)` and explains the hypothesis `k≥0`. It is a proved inequality for every member of the specified existing function space, not a numerical supremum estimate for one sampled function.

*Needs:* §§1.1–1.2; independently proved S automorphy; induced matrix norm.

**Checks.** Negative retained exponents use the endpoint `1/y₀`. The denominator must be strictly positive. Finite order of T alone does not establish S automorphy.

## Layer 2: the finite collocation equation with an analytic residual

### 2.1 Sample points and finite matrix

Choose an integer `J≥1` with `J≥max_i(N_i-n₀,i)` and set `x_j=-1/2+j/J`, `τ_j=x_j+iy_s`, `z_j=-1/τ_j`, for `0≤j<J`. Let

`F_i^I(z)=Σ_(n₀,i≤n<N_i) u_i(n) exp(2πi(n+r_i)Re z) exp(-2π(n+r_i)(Im z-y_s))`.

Define a finite matrix V on retained coefficient vectors by

`(Vu)_(i,n)=(1/J)Σ_j exp(-2πi(n+r_i)x_j) [τ_j^(-k)ρ(S)⁻¹ F^I(z_j)]_i`,

and `L=Id-V`. The finite Fourier extraction of `F^I(τ_j)` is exactly `u_i(n)`: in a fixed component, all retained integer indices have difference of magnitude less than J. Fractional shifts cancel in that extraction. Preserve the specified sample origin; no unrecorded DFT phase convention is introduced.

*Needs:* SamplingAndDiscreteFourierAnalysis §1.1; CertifiedFourierApproximation §§2.1–2.2; finite-character orthogonality.

### 2.2 Rigorous residual bound

Put `r_s=y_s/(1/4+y_s²)>y₀` and `σ_s=y_s^(-k)s`. The left sampled tail is bounded by `δ(y_s)M₀(F)`; the pulled-back tail is bounded by `σ_s δ(r_s)M₀(F)`. Therefore the actual retained coefficients satisfy

`Lu=E`, `‖E‖∞≤η M₀(F)`, `η=δ(y_s)+σ_s δ(r_s)`.

Derive this from the exact transformation law and the full series before replacing either side by a finite sum. The residual includes both discarded tails. The estimate can be sharpened row by row, but a smaller numerical residual is not substituted for this proved uniform error bound.

*Needs:* §§1.2, 2.1; norm of a finite average; exact S law.

## Layer 3: coefficient-map injectivity and conditional enclosures

### 3.1 A certified finite minor

Partition I into free positions P and dependent positions D. Choose rows R with `|R|=|D|`, and put `M=L[R,D]`, `C=L[R,P]`. Independently certify M invertible and bounds

`‖M⁻¹‖∞≤b`, `‖M⁻¹C‖∞≤c`.

Consume IntervalArithmeticAndVerifiedEnclosures §5.1 and CertifiedFourierApproximation §§3.1–3.2 for residual/Neumann certificates and complex-to-real norm transport. If the certificate uses rational interval entries, it must enclose the actual exponential and matrix entries and prove the norm inequalities for that entire family. A floating-point inverse, rank estimate or generator's Boolean flag is insufficient.

*Needs:* §2.1; the named verified-linear-system suppliers. No new generic interval arithmetic or inversion algorithm is introduced.

### 3.2 Injectivity and finite-dimensionality

Write `p=u|P`, `v=u|D`. From the selected rows,

`v=-M⁻¹Cp+M⁻¹E|R`.

Combining the residual and global norm bounds gives

`‖u‖∞≤max(1,c)‖p‖∞+bηB‖u‖∞`.

If `κ=bηB<1`, conclude

`‖u‖∞≤max(1,c)/(1-κ) ‖p‖∞`.

When p=0, all retained coefficients vanish, hence `M₀(F)=0` and F vanishes by the holomorphic identity theorem. The map from the specified function space to its free coefficient vector is linear and injective. First infer finite-dimensionality from this injection, then prove `dimℂ V≤|P|`. No prior finite-dimensionality or equality of dimensions is presumed.

*Needs:* §§1.3, 2.2, 3.1; identity theorem; finite-dimensional linear algebra.

### 3.3 Conditional coefficient enclosure

For every existing F with the specified free vector p,

`‖v+M⁻¹Cp‖∞≤bηB max(1,c)/(1-κ) ‖p‖∞`.

Other finite coefficients may be extracted at a higher sampling height using CertifiedFourierApproximation with the proved M₀ bound. Unscale coefficients with the explicit exponential factor. Enclosing an already independently known integer coefficient in an interval containing one integer identifies it; the same interval does not prove integrality of an otherwise unknown real or complex coefficient.

Neither injectivity nor enclosure proves that arbitrary p is realizable, that the function-space dimension equals |P|, or that a proposed finite series has modularity. Those are independent existence or dimension-lower-bound obligations.

*Needs:* §§1.2, 1.3, 2.2, 3.1–3.2; CertifiedFourierApproximation coefficient extraction and unscaling; independently proved integrality if integer identification is requested.

**Checks.** If P is empty and the full minor certificate satisfies κ<1, the specified function space is zero. A contradictory nonzero known form refutes the certificate assumptions or their verification. Empty D is allowed with the empty inverse and residual conventions. An undecided strict inequality yields no conclusion.

## Dependency DAG and ownership

`QSeries carrier/expansion + VectorValuedModularFunctions specialization → Layer 1`.

`Layer 1 + SamplingAndDiscreteFourierAnalysis finite identities → Layer 2`.

`Layer 2 + IntervalArithmeticAndVerifiedEnclosures §5.1 + CertifiedFourierApproximation norm adapters → Layer 3`.

PrincipalPartsOfVectorValuedModularForms may later supply existence or dimension lower bounds. It is not a prerequisite for this injectivity theorem. FiniteLinearConstraintCertificates may consume proved outward coefficient constraints and an independently bounded domain; a collocation certificate alone does not establish boundedness of a relaxed polyhedron. Generic DFT, geometric estimates, matrix inversion, integer enumeration and modular-group representations retain their existing owners.

## Mathematical interface prototypes

| Proposed interface | Exact input and conclusion |
| --- | --- |
| `horocycle_bound_from_retained` | Exact automorphy, fixed pole bounds, σδ<1 → M₀≤B‖u‖ |
| `collocation_residual_bound` | Convergent full shifted series and exact S law → Lu=E with uniform ηM₀ bound |
| `free_coefficients_injective` | Actual minor inverse bound and κ<1 → injectivity and dimension upper bound |
| `dependent_coefficients_enclosed` | Same data and an existing F → explicit enclosure relative to its free coefficients |

These are specification signatures, not claims of existing Lean declarations. All stages remain mathematical implementation targets; docs-only hosted CI does not prove them.

## Sources and provenance

- D. Berghaus, H. Monien and D. Radchenko, *On the computation of modular forms on noncongruence subgroups*, [arXiv:2207.13365](https://arxiv.org/abs/2207.13365), §3.1: Fourier collocation and its numerical formulation. The paper explicitly warns that choosing truncation from asymptotic estimates at machine precision is non-rigorous; Remark 3.2 calls a second-height check heuristic. The uniform inequalities above are explicit proof targets derived from automorphy and Fourier extraction, not asserted as that paper's certified theorem. Its PSL₂ conventions do not replace the SL₂ representation assumed here.
- T. Magnusson and M. Raum, *On the Computation of General Vector-valued Modular Forms*, [arXiv:2202.06676](https://arxiv.org/abs/2202.06676): a separate algebraic computation route for weight at least two and congruence-kernel representations. Those hypotheses and that algorithm do not supply this analytic collocation certificate or arbitrary finite-image membership.
- Public textbooks and the existing roadmap supplier contracts provide the complex analysis, Fourier identities and finite linear algebra consumed above. Scope and publication are directed by Jin-Cheng Guu (@jcguu95), continuing the original Sol 6.1 roadmap campaign with current Codex (GPT-6) drafting and source review.
