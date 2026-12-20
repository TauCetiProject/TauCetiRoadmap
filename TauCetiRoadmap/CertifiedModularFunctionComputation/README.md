# Roadmap: certified Fourier collocation for modular functions

**Summary.** For already existing vector-valued modular functions with exact automorphy and fixed pole bounds, construct uniform Fourier-collocation residual and coefficient error bounds. A selected minor with the stated inverse bounds and contraction κ<1 yields injectivity of a coefficient map and conditional enclosures. They reuse the Fourier estimates of CertifiedFourierApproximation, the carrier of QSeriesPartitionsAndMockModularForms, and verified finite linear systems. A separate dimension lower bound or existence theorem is required to construct a basis or realize prescribed data. The zero-dimensional coefficient space is a separate trivial case.

Here Fourier collocation means imposing the transformation law at finitely
many points of a horocycle; the cited numerical literature describes the
underlying construction as Hejhal's method. The targets here are exact uniform
inequalities for that finite system and for actual functions.

## Conventions

Let `d≥1` and `ρ : SL₂(ℤ) → GL_d(ℂ)` be an independently established representation, `k ≥ 0` an integer, and `F(γτ)=(c_γτ+d_γ)^k ρ(γ)F(τ)`, where c_γ,d_γ are the bottom-row entries of γ. Work in a fixed basis with `ρ(T)=diag(exp(2πi r_i))`, real `0≤r_i<1`. The chosen coordinate norm is the maximum norm; put `s=‖ρ(S)⁻¹‖∞`. No unitary condition for S in this basis is presumed. Central compatibility is required on the actual value span as in VectorValuedModularFunctions §1.2.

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

The general-height centred-period/real-gauge extraction adapter is owned
by this §1.1, consuming CertifiedFourierApproximation §1.1. The
height-1/2, empty-retained-part route of
PrincipalPartsOfVectorValuedModularForms §2.1d uses the corresponding
fixed-height origin identity and an all-integer-weight S-law bound.
Sections 1.1–1.3 here allow general y₀ and retained coefficients, with k≥0;
neither whole vanishing statement is asserted to follow from the other.
PrincipalPartsOfVectorValuedModularForms §2.1d proves the same period
translation for its own fixed-height use and does not depend on this
section. Each route applies CertifiedFourierApproximation §1.1 to its
actual periodic gauge; neither direct S-law vanishing nor retained-part
contraction is inferred from the other.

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

*Needs:* §1.1; CertifiedFourierApproximation §§1.2–1.3; elementary complex exponential and finite-sum inequalities.

### 1.3 Global bound in terms of retained coefficients

Automorphy under S gives

`M₀(F) ≤ σ(A‖u‖∞ + δ(r₀)M₀(F))`, where `σ=y₀^(-k)s`.

Under the exact inequality `σδ(r₀)<1`, set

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

For integer retained indices m,n, the exact character sum at this origin is

`(1/J)Σ_(0≤j<J) exp(2πi(m−n)(−1/2+j/J)) = (−1)^(m−n) [J divides m−n]`.

The retained-length hypothesis makes this 1 when m=n and 0 otherwise. It is
finite character orthogonality with an explicit origin phase, not Parseval.

*Needs:* SamplingAndDiscreteFourierAnalysis Conventions for the negative-
exponent unnormalized DFT; native finite cyclic-character orthogonality (`AddChar.sum_eq_ite`) and
the displayed origin-phase transport; CertifiedFourierApproximation §§2.1–2.2.

### 2.2 Rigorous residual bound

Put `r_s=y_s/(1/4+y_s²)>y₀` and `σ_s=y_s^(-k)s`. The left sampled tail is bounded by `δ(y_s)M₀(F)`; the pulled-back tail is bounded by `σ_s δ(r_s)M₀(F)`. Therefore the actual retained coefficients satisfy

`Lu=E`, `‖E‖∞≤η M₀(F)`, `η=δ(y_s)+σ_s δ(r_s)`.

Derive this from the exact transformation law and the full series before replacing either side by a finite sum. The residual includes both discarded tails. The estimate can be sharpened row by row, but a smaller numerical residual is not substituted for this proved uniform error bound.

*Needs:* §§1.2, 2.1; norm of a finite average; exact S law.

## Layer 3: coefficient-map injectivity and conditional enclosures

The row set is ℛ, the free coefficient vector is p_free, and the Taylor
radius in §3.4 is R_exp. Section 3.5 uses p for its independently specified
principal key, ε_T for matrix approximation error and d_T for its combined
bound. The tail δ(h) and output error δ_n have different stated meanings;
M₀(F) always denotes the horocycle supremum, never a matrix center.
Local letters are scoped by section: β_i(n) is the retained-mode endpoint
weight in §1.2, whereas ω_n is the output error accumulator in §3.5; Q_inv
is the approximate inverse in §3.4, q_alias the geometric ratio in §3.5,
and 𝒬_seed the extra predicate in §4.5. The exponent t of §1.2 differs from
the matrix bound t_T. N_exp denotes the Taylor-order role of §3.4; retained
cutoffs and finite-prefix lengths are separately specified. A,B,C in Layer 4
are formal-series variables local to their subsections, separate from the
analytic constants and selected matrix block in Layers 1–3. In §4.2,
r₀ and M are a local radius and majorant, not §1.2's S-image height or
§3.1's minor. In §4.7, Δ is the real exponent shift in t=n−Δ, not
§4.6's discriminant; p,q are real growth exponents, not the nome q, and
δ=a−b is the gap between exponential scales, not the tail δ(h).

### 3.1 A certified finite minor

Partition I into free positions P and dependent positions D. Choose rows ℛ with `|ℛ|=|D|`, and put `M=L[ℛ,D]`, `C=L[ℛ,P]`. Independently certify M invertible and bounds

`‖M⁻¹‖∞≤b`, `‖M⁻¹C‖∞≤c`.

Consume native `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` and CertifiedFourierApproximation §3.2 for direct complex residual bounds. The real-coordinate variant consumes IntervalArithmeticAndVerifiedEnclosures §5.1 and CertifiedFourierApproximation §3.1 for its norm transport. If the certificate uses rational interval entries, it must enclose the actual exponential and matrix entries and prove the norm inequalities for that entire family. A floating-point inverse, rank estimate or generator's Boolean flag is insufficient.

*Needs:* §2.1; native `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` in `TauCeti/Analysis/Matrix/ApproximateInverse.lean`; CertifiedFourierApproximation §3.2, with §3.1 and IntervalArithmeticAndVerifiedEnclosures §5.1 only for the real-coordinate variant.

### 3.2 Injectivity and finite-dimensionality

Write `p_free=u|P`, `v=u|D`. From the selected rows,

`v=-M⁻¹C p_free+M⁻¹E|ℛ`.

Combining the residual and global norm bounds gives

`‖u‖∞≤max(1,c)‖p_free‖∞+bηB‖u‖∞`.

If `κ=bηB<1`, conclude

`‖u‖∞≤max(1,c)/(1-κ) ‖p_free‖∞`.

When p_free=0, all retained coefficients vanish, hence `M₀(F)=0` and F vanishes by the holomorphic identity theorem. The map from the specified function space to its free coefficient vector is linear and injective. First infer finite-dimensionality from this injection, then prove `dimℂ V≤|P|`. No prior finite-dimensionality or equality of dimensions is presumed.

*Needs:* §§1.3, 2.2, 3.1; identity theorem; finite-dimensional linear algebra.

### 3.3 Conditional coefficient enclosure

For every existing F with the specified free vector p_free,

`‖v+M⁻¹C p_free‖∞≤bηB max(1,c)/(1-κ) ‖p_free‖∞`.

Other finite coefficients may be extracted at a higher sampling height using CertifiedFourierApproximation with the proved M₀ bound. Unscale coefficients with the explicit exponential factor. Enclosing an already independently known integer coefficient in an interval containing one integer identifies it; the same interval does not prove integrality of an otherwise unknown real or complex coefficient.

Neither injectivity nor enclosure proves that arbitrary p_free is realizable, that the function-space dimension equals |P|, or that a proposed finite series has modularity. Those are independent existence or dimension-lower-bound obligations.

*Needs:* §§1.2, 1.3, 2.2, 3.1–3.2; CertifiedFourierApproximation §§2.1–2.3 (coefficient extraction and unscaling); independently proved integrality if integer identification is requested.

**Checks.** If P is empty and the full minor certificate satisfies κ<1, the specified function space is zero. A contradictory nonzero known form refutes the certificate assumptions or their verification. Empty D is allowed with the empty inverse and residual conventions. The conclusion requires the stated strict inequality.

### 3.4 Enclosing actual collocation entries

Use fixed rational `y_s>0` and the rational sample origins of §2.1. Then
`τ_j` and `z_j=-1/τ_j` have exact rational real and imaginary parts;
`τ_j^(-k)` is also exact, since `τ_j≠0` and k is integral. Supply independently
proved rational intervals containing π, each r_i and the real and imaginary
parts of the **actual** matrix `ρ(S)⁻¹`. These are input enclosure proofs;
neither an approximate matrix nor advertised eigenvalues establish a representation.

For a complex rectangle Z with nonempty closed rational coordinate intervals, set
`R_exp=max(|Re endpoints|)+max(|Im endpoints|)`. Every z in Z satisfies `|z|≤R_exp`.
Choose an integer `N_exp≥1` with `2R_exp≤N_exp+1`, and set

`P_(N_exp)(z)=Σ_(0≤m<N_exp) z^m/m!`, `ε=2R_exp^N_exp/N_exp!`.

The existing native `Complex.exp_bound'` proves
`|exp z-P_(N_exp)(z)|≤ε` uniformly on Z. Evaluate the real and imaginary polynomial
parts of P_(N_exp) by the existing interval-expression operations. Widen each output
coordinate interval by ε to obtain a rectangle containing exp z for every z
in Z. Repeated variables may overestimate the enclosure but do not invalidate
inclusion. This consumes an existing Taylor remainder, not a new general
exponential or interval-evaluation theorem.

For a column `(a,m)` and row `(i,n)`, use the exact entry formula

`V_((i,n),(a,m))=(1/J)Σ_j τ_j^(-k)(ρ(S)⁻¹)_(i,a) exp(Φ_j)`,

`Φ_j=-2πi(n+r_i)x_j+2πi(m+r_a)Re z_j
      -2π(m+r_a)(Im z_j-y_s)`.

Enclose each Φ_j by rational real interval arithmetic, apply the uniform
exponential rectangle above, and form the finite products and average.
Complex multiplication is evaluated through its real and imaginary polynomial
identities. This produces enclosures for the actual V and `L=Id-V`, including
the selected M and C; it does not infer analytic automorphy from numerical entries.

To transport rectangles to induced complex infinity-norm bounds, choose a
rational complex center M_c. If coordinate errors are bounded by
`e^Re_ij,e^Im_ij≥0`, set `e_ij=e^Re_ij+e^Im_ij` and
`a=max_i Σ_j e_ij`. Then `|M-M_c|∞≤a`. Row sums, rather than the largest
entry error alone, are required. Supply a rational complex matrix Q_inv and exact
rational upper bounds `q≥|Q_inv|∞`, `r≥|I-Q_inv M_c|∞`. If

`θ=r+qa<1`,

the native `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` applies directly
over ℂ in the induced row-sum norm, giving nonsingularity and the residual
bound for every right-hand side. Its finite-dimensional induced-norm transport
gives `|M⁻¹|∞≤q/(1-θ)`; CertifiedFourierApproximation §3.2 consumes the same
native complex residual principle. No restriction of scalars is needed.
For the rational real-coordinate variant, IntervalArithmeticAndVerifiedEnclosures
§5.1 supplies the real induced-norm theorem and CertifiedFourierApproximation
§3.1 supplies the explicit realification constants. The ordinary real-coordinate
sup norm is not silently substituted for the original complex sup norm.
Bounds on C from its entry rectangles give `c=b|C|∞` as a sufficient bound
for `|M⁻¹C|∞`. All inequalities hold for every matrix in the supplied enclosure
family, so in particular for the actual collocation matrices.

The same exponential enclosure can certify real exponential factors in B and η.
Every quotient assumes a proved positive denominator and an enclosing interval
avoiding zero. No quotient bound is asserted without those hypotheses. Directed floating-point
rounding, when used, consumes the existing rounding contracts and preserves
these exact inclusions. No finite precision, runtime or successful strict test
is guaranteed for arbitrary input data.

*Needs:* §§1.2–1.3, 2.1–2.2 and the selected-matrix definitions of §3.1;
Mathlib `Complex.exp_bound'` and `exp_add` in `Analysis/Complex/Exponential.lean`,
`Real.pi_gt_d20` and `Real.pi_lt_d20` in `Analysis/Real/Pi/Bounds.lean`,
`Matrix.linfty_opNorm_def` and `linfty_opNorm_mulVec` in
`Analysis/Matrix/Normed.lean`; IntervalArithmeticAndVerifiedEnclosures §§1.1,
2.1–2.2, 4.1–4.2, 5.1; FloatingPointArithmetic §§1.1, 2.1;
native `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` in
`TauCeti/Analysis/Matrix/ApproximateInverse.lean`; CertifiedFourierApproximation
§3.2 for direct complex residual transport and §3.1 only for the
real-coordinate variant.

**Checks.** At z=0 the finite polynomial contains the constant term and the
exponential remainder is zero. The Taylor estimate assumes
`2R_exp≤N_exp+1`; a pair with `2R_exp>N_exp+1` does not meet it. An inverse bound assumes
`θ<1`, and `θ≥1` supplies no conclusion. If each of d
entries in a row has error e, the norm error bound is de, not e. Bounds on all
members of an enclosing family are sound even when most members do not arise
from representations; only the independently established actual representation
is used in the analytic conclusions.

### 3.5 Uniform affine coefficient enclosures in principal parameters

#### 1. Exact key embedding and existing analytic inputs

Fix the actual function space and all data of CertifiedModularFunctionComputation
§§1.1–3.4: exact automorphy, real normalized cusp shifts, k≥0, pole bounds,
y0,ys, retained indices I, scaled coefficient vector u, finite sampling matrix
L, partition I=P⊔D, selected square minor M and free block C. Keep its
two strict inequalities σδ(r0)<1 and κ=bηB<1, exact invertibility of M,
and induced complex-infinity bounds ‖M⁻¹‖≤b, ‖M⁻¹C‖≤c. All quantities
here are those supplier quantities; denote K=max(1,c)/(1−κ).

Let p∈ℝ^m be a specified nonnegative principal/normalization key of an
already existing F. Independently establish the exact coordinate embedding

`u_P(F)=G p+g0`, with fixed complex G and g0.

The embedding includes actual exponent indices, basis conversion, every
normalization contribution, and the scaling exp(−2π(n+r_i)ys). It is not
obtained by renaming the supplier's free vector p_free. If the key contains selected
unscaled coefficients, their scaling is part of G. If it omits a needed constant
mode, no such identity follows from polar uniqueness. A selected invertible
minor and this exact embedding are independent inputs, even when an augmented
principal map is already injective. No realization of arbitrary p is assumed.

Put T=−M⁻¹C. The supplier gives, for every such F,

`u_D=T u_P+e_D`, `‖e_D‖∞≤bηBK ‖u_P‖∞`,
`‖u‖∞≤K‖u_P‖∞`, `M0(F)≤BK‖u_P‖∞`.

These bounds are uniform over actual F with the chosen key and exact data;
they have no starting finite parameter box. Nonnegativity permits affine
columnwise bounds below, without an existence assumption for other keys.

#### 2. Rational finite reconstruction and error budget

Choose rational-complex matrices/vectors hatT,hatG,hatg (coordinates in ℚ+iℚ),
and checked nonnegative rational upper bounds

`‖T−hatT‖≤ε_T`, `‖hatT‖≤t_T`,
`‖g0‖∞≤μ0`, `‖G[:,j]‖∞≤μj`,
`‖g0−hatg‖∞≤γ0`, `‖G[:,j]−hatG[:,j]‖∞≤γj`.

Complex infinity induced norms are actual row-sum norms; realification uses
the same norm as IntervalArithmeticAndVerifiedEnclosures §5.1, or the explicit
√2 transport constants. CertifiedModularFunctionComputation
§3.4 supplies actual entry rectangles and family-wide minor inverse bounds.
One direct bound for ε_T is `ε_T≥b‖C+M hatT‖`: T−hatT=−M⁻¹(C+M hatT).
Its right side is certified for actual M,C, not just nominal matrices. Rational
rounding of inverses, inputs and products must enter the checked residual.

Since p≥0, `‖u_P‖∞≤μ0+Σ_j μj p_j` and
`‖u_P−(hatG p+hatg)‖∞≤γ0+Σ_j γj p_j`.
Assume a nonnegative rational d_T≥ε_T+bηBK. Define

`hatU_P=hatG`, `hatu0_P=hatg`,
`hatU_D=hatT hatG`, `hatu0_D=hatT hatg`,
`d0=max(γ0,d_T μ0+t_T γ0)`, `dj=max(γj,d_T μj+t_T γj)`.

Then the exact block identity and triangle inequality give

`‖u−(hatU p+hatu0)‖∞≤d0+Σ_j dj p_j`.

Indeed the dependent error is
`(T−hatT)u_P + hatT(u_P−hatG p−hatg)+e_D`.
Taking the maximum of block bounds controls the full vector. This includes
the analytic two-tail collocation residual through η and the inverse
certificate through b,ε_T; nominal finite fitting does not supply either.
Empty D uses the empty block and inverse conventions. Empty P with the strict
supplier certificate makes the actual function space zero; a nonzero assumed
form would contradict those hypotheses.

#### 3. Any specified finite output coefficient: sample, alias and tails

For an output coefficient a_i(n), assume n≥n0,i and choose h>y0 and J≥1
with J>n−n0,i. Use the specified sample origin x_j=−1/2+j/J. Set
w_n=exp(2π(n+r_i)h)>0 and q_alias=exp(−2πJ(h−y0))∈(0,1).
Define the exact finite linear functional on retained scaled u:

`H_n u=(w_n/J)Σ_j exp(−2πi(n+r_i)x_j) F_i^I(x_j+ih)`.

Every entry includes its height conversion from ys and its output unscaling
w_n. This may contain retained aliases; do not replace H_n by a selector
without the corresponding integer-index and DFT orthogonality proof.
For n within the retained interval, J at least its length makes it exactly
the unscaled coefficient selector. For general output n the finite sum
definition above remains valid.

Uniformly convergent full shifted series and finite character orthogonality
give the sampled full coefficient as a_i(n) plus terms with indices n+ℓJ.
The condition J>n−n0,i excludes all negative ℓ. The sample-origin phases
have modulus one. From the supplier's coefficient bound, the total alias
norm is at most

`M0(F) exp(2π(n+r_i)y0) q_alias/(1−q_alias)`.

Replacing the full sample by F^I contributes at most
`w_n δ_i(h) M0(F)`. Therefore the finite-row transport has the exact form

`a_i(n)=H_n u+ξ_n`,
`|ξ_n|≤t_n M0(F)`,
`t_n=w_n δ_i(h)+exp(2π(n+r_i)y0)q_alias/(1−q_alias)`.

These are safe possibly loose bounds. They separately include discarded
full-series sample tails and actual full-series DFT aliases. Both denominators
require h>y0. A different sample origin changes phases, not their modulus;
changing coordinate gauges still requires an explicit phase transport.
The coefficient may be below zero in actual exponent; the positive exponential
factors above retain that exponent and do not assume n+r_i≥0. Tail monotonicity
uses the original retained cutoff condition N_i+r_i≥0.

This derivation uses CertifiedFourierApproximation §§2.1–2.3 and the actual
shifted series supplier, not an assertion that finitely many samples determine
an arbitrary analytic function. If n<n0,i its coefficient is identically zero
under the stipulated expansion.

#### 4. Entry/sample rounding, unscaling and rational output centers

Choose a rational-complex row hatH_n and checked rational upper bounds
`‖H_n−hatH_n‖∞,op≤h_n`, `‖hatH_n‖∞,op≤v_n`.
CertifiedModularFunctionComputation §3.4's exponential polynomial/remainder
and interval suppliers enclose all finite sample entries, powers, constants
and w_n. Unscaling is included in this row enclosure: do not multiply a
rounded scale into the final output and silently drop its uncertainty.
For a row, the induced bound is the sum of coordinate modulus bounds,
not the maximum coordinate. The total row error includes finite-sum and
rational-product rounding; exact rational products have no rounding error.
There is no assumed oracle for exact function samples.

Define the exact rational-complex centers

`C_n=hatH_n hatU`, `c_n=hatH_n hatu0`.

Choose a nonnegative rational ω_n≥t_n BK+h_n K, using proved rational upper
bounds for B,K,t_n,h_n and positive-denominator hypotheses. Set

`δ_n=ω_n μ0+v_n d0`, `e_nj=ω_n μj+v_n dj`.

Then for every actual F with its independently specified p≥0,

`|a_i(n;F)−(C_n p+c_n)|≤δ_n+Σ_j e_nj p_j`.

Proof: write the difference as ξ_n+(H_n−hatH_n)u+
hatH_n(u−hatU p−hatu0), use §3.5, parts 1–3 and p≥0, and collect constants
and columns. This includes analytic truncation, full-series aliasing, finite
sample/entry and scaling rounding, minor residual and inverse uncertainty.
For finite output rows choose rational ε_n≥max(δ_n,max_j e_nj), with
the empty-column case ε_n≥δ_n. Then the same error is at most
`ε_n(1+Σ_j p_j)`. Neither formula is obtained only on a finite box.

For rational real centers supplied to FiniteLinearConstraintCertificates §3.4, part 1,
take Re(C_n), Re(c_n), and set the consumer coefficient
`a_j(F)=(Re(a_i(n;F)):ℂ)`. This real-valued coefficient, cast to ℂ,
has error at most the original complex modulus error. The necessary constraint is independently `Re(a_i(n;F))≥0`.
An unknown imaginary part, coefficient integrality or modular membership
is not proved by this reduction or by a small residual. Exact p integrality
is an additional caller theorem when integer candidate enumeration is used.

#### 5. Controls, DAG and supplier boundaries

At a retained target with sufficient J, exact DFT selector H_n verifies the
phase convention; the tail/alias bound may still be loose. At a nonretained
target, a too-small J can bring a large lower retained mode into the sample:
the negative-alias exclusion fails and the displayed alias bound cannot be used.
At h=y0, q_alias=1 and there is no geometric alias bound. Omitting the pulled-back
collocation tail underestimates η. A rounded w_n without its error changes
the final coefficient units. A nominal matrix residual that misses actual
entry intervals does not bound ε_T. κ≥1 supplies no K.

With G=g0=0 the supplier inequalities force F=0 under the strict certificate;
an independently nonzero form contradicts those combined assumptions. With a signed
key the nonnegative affine column sum is invalid; use Σ|p_j| instead, outside
this outer-orthant contract. A root of a finite determinant, sample matching
or principal-key uniqueness does not establish arbitrary-key realization.

DAG: exact actual carrier and series + independently exact key embedding;
original full-series tails/automorphy → B,η; actual entry enclosures → certified
minor b,c,ε_T → strict κ,K; exact embedding enclosures → μ,γ → d0,dj;
shifted Fourier extraction + output alias/sample tails → H_n,t_n;
output-entry/unscaling enclosures → hatH_n,h_n,v_n; all these → δ_n,e_nj;
then and only then actual positivity + integer key + supplied dual witnesses
may yield outer rows and a finite box. No reverse dependence on that box.

Consumption: §§1.1–3.4 supply automorphy,
two-tail residual, finite minor and entry enclosure contracts;
CertifiedFourierApproximation §§2.1–2.3 supplies shifted sample transport and
geometric alias estimates; finite character orthogonality is the native input
of §2.1; IntervalArithmeticAndVerifiedEnclosures §5.1
supplies the real-coordinate residual inverse bound; the direct complex form is
the native Tau Ceti theorem. No generic DFT, interval or Neumann owner
is duplicated. The bounded target is their actual-key affine transport.

Downstream consumer: FiniteLinearConstraintCertificates §3.4, part 1 uses the real-part
coefficient bound to form outward rational rows. That direction is
§3.5 → FiniteLinearConstraintCertificates; there is no reverse supplier edge.

The remaining qualified inputs are the actual coefficient/key position map,
exact G,g0 identity, all real/rational upper-bound checks and supplier hypotheses.
Their availability cannot be inferred from an approximate principal map. This
adapter is derived from the named supplier contracts;
it introduces no additional primary-source theorem claim.

*Needs:* §§1.1–3.4; CertifiedFourierApproximation §§2.1–2.3 for sample/alias
estimates and §3.2 for complex residual transport; VectorValuedModularFunctions
§2.2 for exact key positions and its separately proved coordinate embedding;
the stated rational bounds on G,g0,hatT,hatH_n and exact finite linear algebra.

## Layer 4: all-degree coefficient certificate consumers

### 4.1 Fixed coefficients and distinct predicates

Let X be an independently defined type of actual functions with a specified
admissibility/membership predicate. Fix every representation, weight, basis,
cusp, exponent lift, lower bound and scalar normalization. For each component
use the normally convergent expansion

`F_i(tau)=exp(2pi i (n0_i+r_i)tau) sum_(n>=0) c_i(n)q^n`.

The formal coefficient predicate is applied to this fixed ordinary factor.
Changing the exponent lift changes the integer label and must use the exact integer-lift transport of
VectorValuedModularFunctions §2.2. A component coefficient in one basis is not a
basis-independent invariant. Multiplying by a complex phase or rescaling a
function does not automatically preserve its coefficient integrality or sign.

Define separately:

- Integral: `forall i,n, exists z:Z, c_i(n)=(z:C)`.
- Nonnegative real: `forall i,n, Im(c_i(n))=0 and Re(c_i(n))>=0`.
- Nonnegative integral: `forall i,n, exists m:N, c_i(n)=(m:C)`.
- Strict positivity on a specified index set I_pos: the same natural
  witnesses satisfy `m>0` at every `(i,n) in I_pos`.

Nonnegative integral implies the first two; those two imply it using the
integer witness and ordered-field cast reflection. These are all-index
propositions. A finite prefix, a small residual or an interval around a natural
number supplies none of them without its exact integrality/equality premise.
A required zero coefficient is consistent with nonnegativity but incompatible
with strict positivity at that index. Zero functions satisfy the first three.

*Needs:* the actual fixed-gauge carrier and expansions from
QSeriesPartitionsAndMockModularForms §§8.1,8.4a and VectorValuedModularFunctions
§§1.1,2.1; exact chosen coefficient coordinates and scalar cast reflection.

### 4.2 Exact formal-to-analytic coefficient transport

Supply a formal series C_i over Z, N or an explicitly embedded coefficient
ring and an exact equality of its normally convergent complex realization to
the ordinary factor of the existing F_i on a nonempty cusp domain. Coefficient
uniqueness then identifies every c_i(n) with the corresponding cast formal
coefficient. Formal identities alone do not prove that their realization
converges, equals the actual F, is automorphic or has the prescribed rho.

The route uses QSeriesPartitionsAndMockModularForms §§8.1,8.4a and the
existing native Laurent holomorphic expansion and uniqueness suppliers. A normally convergent series can be compared on a cusp disk/annulus,
with the fixed exponential gauge stripped on the upper-half-plane cover.
Finite negative principal parts are tracked separately; a statement about the
ordinary nonnegative-degree factor does not erase them. No general analytic
infinite-product theorem, automorphic carrier or coefficient extractor is
reconstructed by this layer.

*Needs:* QSeriesPartitionsAndMockModularForms §§8.1,8.4a; existing fixed-gauge
VectorValuedModularFunctions §2.1; native formal coefficient maps and scalar
change; exact analytic equality and normal convergence as explicit inputs.

#### Same-object full-sum coefficient bridge

Fix h>0, R=exp(−2πh)>0, one actual component F, and one fixed exponent α.
Set q(τ)=exp(2πiτ) and G(τ)=exp(−2πiατ)F(τ). For sequences a_n,c_n∈ℂ,
require both complete identities
`HasSum (n↦a_n q(τ)^n) G(τ)` and
`HasSum (n↦c_n q(τ)^n) G(τ)` for every Imτ>h.
For every 0≤r<R supply the absolute-radius majorants
`Σ_n |a_n|r^n<∞` and `Σ_n |c_n|r^n<∞`.
Then prove a_n=c_n for every n, including n=0. A formal coefficient cast
from ℤ or ℕ is transported through this exact equality, not through rounding.
No modularity, existence or arithmetic premise is manufactured by the bridge.

An alternative elementary proof avoids introducing another analytic series evaluator.
Use only τ=i(−log q)/(2π), for real 0<q<R, to obtain the complete difference
sum zero. Fix 0<r₀<R and the finite M=Σ_k |a_k−c_k|r₀^k.
Induct on n. Once earlier differences vanish, dividing the full sum by q^n
and splitting its first n+1 terms gives, for 0<q≤r₀,
`|a_n−c_n|≤q r₀^(−n−1) Σ_(k>n)|a_k−c_k|r₀^k≤q r₀^(−n−1)M`.
The bound follows termwise from q^(k−n)≤q r₀^(k−n−1). Letting q decrease
to zero proves the n-th equality. All tails remain infinite, with exact
summability and nonzero-q division; a truncated residual is insufficient.
The equivalent analytic route compares two holomorphic power sums on the
punctured disk and uses their removable zero values and native series uniqueness.

On the upper-half-plane cover, fix an integer lower label L and the original
gauge F=q^λ Σ_(ℓ≥L)a^λ(ℓ)q^ℓ, with ℓ∈ℤ. Take α=λ+L and ordinary
coefficients b_n=a^λ(L+n). Negative gauge-index coefficients occur precisely
at n≥0 with L+n<0. If L≤0, degree-zero a^λ(0) occurs at n=−L; if L>0,
the original cutoff instead forces a^λ(0)=0. For the usual pole cutoff
L=−N with N∈ℕ, these positions are n=0,…,N−1 and n=N respectively.
The positive-lower-bound zero conditions and all these gauge coefficients are retained.
The inclusive P_λ principal part also retains ℓ=0; negative gauge index need
not mean negative actual exponent λ+ℓ.
All shifts, the component basis and normalization must match on both sides.
Two valid cusp heights may be replaced by their maximum. Finite same-grid
seed sums use complete HasSum linearity and the same coefficient equality;
seeds in another exponent grid require proved reindexing first.

Controls: F=1 with λ=0,N=1 gives α=−1 and ordinary G=q, not 1.
Two sequences agreeing only through B can still differ at B+1. A positive
formal Euler series without a positive convergence radius supplies neither
complete sum identity. Equality of the realized coefficients does not prove
that the function has a prescribed representation or that an arbitrary formal
sequence is realizable. Native sum/gauge/cast compositions remain obligations;
this is a specialization of existing uniqueness and finite-sum suppliers,
not another infinite-product or general Taylor-specialization construction.

#### Native Laurent convergence and the actual-function side

For the actual gauged function `f(τ)=exp(−2πiλτ)F(τ)`, separately
prove period 1 for `f ∘ UpperHalfPlane.ofComplex` and meromorphy of
`UpperHalfPlane.cuspFunction 1 f` at 0. The declaration
`TauCeti.UpperHalfPlane.hasSum_laurentQExpansion` in
`TauCeti/NumberTheory/ModularForms/QExpansion/Laurent.lean` then supplies
an eventual-atImInfty **complete ℤ-indexed HasSum to that same f**.
This is the actual-side expansion provider, not a new infinite-product
construction, a fixed chosen-height bound or a formal candidate's realization.
If meromorphy is obtained from growth, consume
`TauCeti.UpperHalfPlane.meromorphicAt_cuspFunction_of_isBigO_exp` in
`TauCeti/NumberTheory/ModularForms/QExpansion/Growth.lean`, with
its actual periodicity, eventual holomorphy and exponential-growth hypotheses.
Transport from the chosen native weak-form carrier to this scalar gauge
remains an explicit adapter; the formal prefix identities do not supply it.

For an actual pole cutoff N∈ℕ with cusp order≥−N, put `H=q^N f`.
`TauCeti.UpperHalfPlane.analyticAt_cuspFunction_qParam_pow_mul` in the
same `QExpansion/Laurent.lean` makes its cusp function analytic.
`TauCeti.UpperHalfPlane.laurentQExpansion_coeff_natCast_sub`, also in
that file, identifies
`a_n=coeff_(n−N)(laurentQExpansion 1 f)` with `coeff_n(qExpansion 1 H)`.
Use the existing Laurent vanishing below −N, injective `n↦n−N`
reindexing of complete sums and nonzero-q multiplication to obtain the
ordinary HasSum `Σ_n a_n q^n=H` sufficiently high. In particular n=N
retains gauge index 0, and n<N retain the negative gauge indices.
General positive lower cutoffs keep their separate vanishing/reindexing
conditions from the preceding block; this pole-clearing branch does not
replace them. The analytic Taylor-series supplier can provide smaller
cusp-disk convergence domains; radius and height witnesses are part of the analytic comparison.

The raw-function declaration
`TauCeti.UpperHalfPlane.qExpansion_coeff_unique` in
`TauCeti/NumberTheory/ModularForms/QExpansion/Basic.lean` consumes an
analytic cusp function and a complete HasSum **at every τ∈ℍ**. Do not
pass a cusp-only sum to that premise. One local-to-global adapter chooses
a vertical shift U>0 above both actual and formal sum thresholds, increasing
it if needed to fit an analytic cusp disk. Write `r=exp(−2πU)>0` and
`H_U(τ)=H(τ+iU)`. The exact identity `q(τ+iU)=r q(τ)` changes the two
coefficient sequences to `a_n r^n` and `cast(coeff_n C) r^n`, with full
HasSum to the same H_U for every τ∈ℍ. Prove the cusp-dilation comparison
and its analytic extension at 0, then invoke the native uniqueness theorem
twice and cancel nonzero r^n. H_U is a raw function used for coefficient
comparison; no new modular representation law is asserted for it.
The existing local `HasFPowerSeriesAt` uniqueness route is an alternative.

For the local alternative, retain the actual `H=q^N f` and prove that
`cuspFunction 1 H` agrees with a specified `ψ:ℂ→ℂ` on a punctured
neighbourhood of 0. Supply a positive-radius actual `HasFPowerSeriesAt`
for ψ at 0, with its specified complex coefficients; a formal sequence
alone does not supply this germ. In `QExpansion/Basic.lean`, reuse
`TauCeti.UpperHalfPlane.cuspFunction_eventuallyEq_nhds_of_continuousAt` to include
q=0, then `TauCeti.UpperHalfPlane.qExpansion_eq_taylorSeries`. Transport the
Taylor series by `TauCeti.taylorSeries_congr` and identify its coefficients
by `HasFPowerSeriesAt.coeff_taylorSeries`; these are existing suppliers,
not a new generic coefficient-uniqueness target. This local route does
not need a HasSum at every τ∈ℍ. Once this actual normalized cusp is
analytic, `TauCeti.UpperHalfPlane.laurentQExpansion_eq_of_analyticAt_qParam_pow_mul`
in `QExpansion/Laurent.lean` gives the Laurent shift by −N directly;
it supplies meromorphy and the necessary order bound internally.
Separate exact-pole-order or full-domain-sum premises are therefore
unnecessary for this branch. The actual punctured germ, radius, coefficient
casts and signed-index transport remain required; it does not replace
§4.2's same-object comparison or other cutoff branches.

Reuse the named Laurent, growth and raw q-expansion uniqueness
declarations above; complete signed-sum reindexing, cusp-dilation, height/radius,
scalar-cast and chosen-gauge transport are the consumer interfaces here.
Neither this provider nor a finite-prefix check supplies the formal-side
HasSum, integer coefficient identification, membership, reconstruction or
candidate coverage. The caller must independently provide the actual
product/quotient identity or another qualified formal realization.

*Needs:* §4.2's same-object/full-sum and signed-cutoff conventions; the named
native Laurent, growth and raw q-expansion uniqueness proofs; complete-sum
reindexing and scalar multiplication, nonzero complex powers, the actual
cusp-dilation/analyticity and exponential-gauge adapters. This refines the
existing coefficient bridge without adding another coefficient extractor
or a generic uniqueness proof target.

#### Constructive normal-majorants from colored finite prefixes

This specialization supplies the formal-C majorants required above; it does
not replace either complete HasSum identity to the same actual F. Let
C∈ℤ⟦X⟧ and b_m∈ℕ for m≥1 satisfy §4.3's inverse-prefix identity for
**every N and every n≤N**. Consume its all-n natural witnesses c_n,
including c_0=1, and the exact first N+1 coefficient identification with
`Π_(m=1..N)(1−X^m)^(-b_m)`. No m=0 factor is introduced.

For each fixed real `0≤r<1`, prove

`Summable(m≥1 ↦ b_m r^m) ⇔ Summable(n≥0 ↦ c_n r^n)`.

Under this summability premise define `S_r=Σ_(m≥1)b_m r^m` and
`H_r=Σ_(n≥0)c_n r^n`, and prove

`1+S_r≤H_r≤exp(S_r/(1−r))`.

The one-part contributions give c_m≥b_m. Conversely, the exact finite
prefix sum is at most the positive finite product evaluated at r. The bound
`−log(1−u)≤u/(1−u)`, with r^m≤r, bounds its logarithm by
`Σ_(m=1..N)b_m r^m/(1−r)≤S_r/(1−r)`. Bounded nonnegative partial sums
give summability and the bound. At r=0, S_0=0 and H_0=c_0=1.
This uses finite geometric products and constructs no analytic infinite-product
carrier or equality with a preassigned function.

If the colors are summable at a specified `0<ρ<1`, put
`M_ρ=exp(S_ρ/(1−ρ))`. For `0≤r<ρ` and every L∈ℕ prove

`Σ_(n≥L)c_n r^n≤M_ρ(r/ρ)^L`.

Use `(r/ρ)^n≤(r/ρ)^L` and H_ρ≤M_ρ. This is the uniform closed-radius-r
tail bound for the specified ℤ→ℂ coefficient cast, whose norm is c_n.
Summability at r alone supplies no larger ρ. At r=0 retain c_0=1 and treat
L=0 and L>0 with the usual power convention.

For an explicit sufficient input, supply A≥0,D∈ℕ with `b_m≤A·m^D` for
every m≥1. For `0≤ρ<1` put

`B(ρ)=A·D!·ρ/(1−ρ)^(D+2)`, `M(ρ)=exp(B(ρ))`.

Use `m^D≤D!·binom(m+D−1,D)` for m≥1 (D=0 gives1) and the existing
geometric/binomial-series identity to prove color summability and
`S_ρ≤A D!ρ/(1−ρ)^(D+1)`. Hence H_ρ≤M(ρ), c_nρ^n≤M(ρ), and the tail
above is at most `M(ρ)(r/ρ)^L`. The cusp radius `R=exp(−2πh)<1` admits
r<ρ<1 for every r<R. Polynomial growth is sufficient, not a restriction
on the general fixed-radius criterion or a claim about every candidate.

These results supply only the formal series' majorants. Actual expansion
majorants, both same-F HasSum identities, membership, reconstruction and
full input coverage remain separate. Finite same-grid seed sums use the
sum of their proved individual majorants, retaining exact multiplicities and
gauge transport. Basic finite coefficient counting stays with §4.3;
elementary log/binomial/sum-domination adapters stay here.

**Controls:** b_m=0 gives C=1. For b_m=1 choose A=1,D=0 and
`B=ρ/(1−ρ)^2`; this sufficient bound is not an asymptotic formula.
For b_m=2^(m²), c_m≥b_m makes c_m r^m fail to tend to zero for every r>0.
Arbitrary formal colors therefore need not have positive analytic radius.

#### Finite colored products, the same full series and actual HasSum

Use the preceding all-N formal prefix provider and natural coefficients c_n.
Fix `0<ρ<1` with the color sequence summable at ρ, and put
`M_ρ=exp(S_ρ/(1−ρ))`. Its bound `Σc_nρ^n≤M_ρ` gives the actual ordinary
series value `H(q)=Σ_(n≥0)(c_n:ℂ)q^n` and its complete HasSum for |q|≤ρ.
H is an ordinary complex function on that proved domain, not a second
automorphic carrier or a total-tsum assertion outside convergence.

Reuse `PowerSeries.evalAt_eq_ofScalarsSum` to identify this same H with
`p.sum`, where `p=FormalMultilinearSeries.ofScalars ℂ (n↦(c_n:ℂ))`.
Coefficient-norm summability gives `ρ≤p.radius`; the native
`p.hasFPowerSeriesOnBall` and `p.analyticOnNhd` give the actual power series
at 0 and analyticity on |q|<ρ, with its same all-n Taylor coefficients.
Boundary HasSum still uses the supplied absolute summability at ρ. These
reuse existing scalar-series/analytic-sum and native EvalAt/Taylor suppliers;
§4.2's actual-function and local-vs-global comparison inputs are retained.

For every finite set S of **positive** integers, let
`P_S(q)=Π_(m∈S)(1−q^m)^(-b_m)`. The denominators are nonzero for |q|≤ρ;
b_m=0 gives1 and the empty product is1. Compare the finite formal inverse
product with its finite geometric/Cauchy-sum evaluation, retaining its exact
natural coefficient sequence p_(S,n). ClassicalArithmeticCompletion §2.31
may supply the same finite quotient specialization with its nonvanishing
polynomial denominator; the generic Taylor theorem is not reimplemented.
The native finite geometric/Cauchy-sum APIs give an alternative comparison.

Prove `0≤p_(S,n)≤c_n` for every finite S and every n. A cutoff containing
S and n compares its colored occupations with the full finite prefix. If
S contains {1,…,N}, prove `p_(S,n)=c_n` for every n≤N; absent or extra
factors of weight>N are1 through degree N. Subtract the **complete**
series evaluations to obtain, for `0≤r<ρ`, uniformly for |q|≤r,

`|H(q)−P_S(q)|≤M_ρ(r/ρ)^(N+1)`.

Every finite superset of the cutoff set has this bound, so prove
`HasProd(m≥1 ↦ (1−q^m)^(-b_m)) H(q)` in the actual finite-subset atTop
filter. A sequential limit along ranges alone is insufficient. At |q|=ρ,
the absolute coefficient tail still proves the finite-net limit, with no
geometric rate claimed without a larger summable radius. At q=0 all
products and H are1. N=0 uses the empty cutoff and equality of constants.

For the same actual F, fixed exponentα and h>0 with
`R=exp(−2πh)<ρ`, independently supply for every Imτ>h

`HasProd(m≥1 ↦ (1−q(τ)^m)^(-b_m)) (exp(−2πiατ)F(τ))`.

The proved HasProd to H(q(τ)) and uniqueness then supply the complete
`HasSum(n↦(c_n:ℂ)q(τ)^n) (exp(−2πiατ)F(τ))`, with the preceding
all-radius majorants below R. This produces the formal-C side of the
same-object coefficient bridge from an independently proved **actual**
product provider. The other actual expansion/majorants, exact λ/L and
signed principal-coefficient transport, membership, full representation law,
reconstruction and input coverage remain independent. An actual product
formula is not inferred merely by naming F or its formal coefficients.

**Acceptance:** Prove the same formal/finite-evaluated coefficient maps,
finite-set domination/equality, complete sum subtraction and finite-net
HasProd with the explicit cutoff, then its same-F HasSum comparison.
Keep the q-product ownership of QSeriesPartitionsAndMockModularForms
§§1.4,3.5 and GeometryOfNumbersAndQuadraticArithmetic §4.3, and the generic
specialization ownership of ClassicalArithmeticCompletion; this is the bounded colored comparison
only. The standard b_m=1 partition product is a comparison to its existing
supplier. Arbitrarily rapid colors can have no positive radius. The actual-F
provider and formal realization remain separate mathematical inputs.

#### Evaluation-start shifts and the required finite correction

For a coefficient function χ:ℂ→ℂ and α∈ℂ, use the actual evaluation
`E_α(τ)=exp(2πiατ) Σ_(n≥0)χ(α+n)q(τ)^n`, with q(τ)=exp(2πiτ).
At each τ require the complete summability of the displayed sequence;
for uniform coefficient comparisons retain §4.2's radius majorants.
A total `tsum` definition is not a replacement for these hypotheses.

For m∈ℕ define the finite correction
`B_(α,m)(τ)=exp(2πiατ) Σ_(0≤n<m)χ(α+n)q(τ)^n`.
Prove, as an identity of actual functions on the stated cusp domain,

`E_α=B_(α,m)+E_(α+m)`.

Indeed the complete sum splits at m, its tail is
`q^m Σ_(n≥0)χ(α+m+n)q^n`, and
`exp(2πi(α+m)τ)=exp(2πiατ)q^m`. Tail summability follows by
finite removal and division by the nonzero q^m. This is exact infinite-tail
reindexing, not an approximation or a new formal-series realization.
Moving the evaluation start upwards therefore preserves E only if the
removed coefficients vanish; on an open cusp domain, equality of the two
E functions is equivalent to χ(α+n)=0 for every 0≤n<m, by finite polynomial
uniqueness. No modularity of the finite correction is asserted.

For a downward shift the corresponding identity is
`E_(α−m)=B_(α−m,m)+E_α`.
When only E_α was initially known summable, the new lower sequence is
summable because it adds finitely many coefficients and shifts that tail;
its absolute-radius majorants follow by the same finite-prefix argument
for 0<r<R, with the degree-zero value treated separately. Exact vanishing
of all newly added coefficients is sufficient, and necessary for equality
on the open domain. Such vanishing must come from the original support
condition, not from the value of a newly chosen exponent.

For the control χ(0)=1 and χ(z)=0 for z≠0, E_0=1 while E_1=0;
the missing constant is B_(0,1)=1. Moving down instead gives E_(−1)=1:
its ordinary coefficient sequence is (0,1,0,…), so the q^(−1) prefactor
cancels its degree-one term. This is an evaluation test, without asserting
that E_1 or a finite correction has the original representation law.
At m=0 the correction is empty and the identity is unchanged.

*Needs:* §4.2's same-object and signed-cutoff conventions; native
`HasSum.sum_range_add`, `summable_nat_add_iff` and
`Summable.sum_add_tsum_nat_add` for complete finite-prefix splitting;
integer complex-exponential periodicity and multiplication. Exact weight-piece
and coefficient maps are provided by VertexOperatorAlgebrasAndTensorCategories
§§1.1,5.1. Preserve
all original principal coefficients and constant modes when applying this
adapter; no principal-part reconstruction, pole bound or arbitrary candidate
realization follows from changing the evaluation start.

#### Actual ordinary-module graded-dimension specialization

Fix a vertex operator algebra V of central charge c∈ℂ and an ordinary
V-module N, using VertexOperatorAlgebrasAndTensorCategories §1.1's internal
L(0)-eigenspace decomposition. Assume each weight piece N_β is
finite-dimensional over ℂ.
Fix α∈ℂ and define the natural numbers

`a_n=dim_ℂ N_(α+n+c/24)`, for every n∈ℕ.

Define C∈ℕ⟦X⟧ by these dimensions and cast it to ℤ⟦X⟧ or ℂ⟦X⟧
coefficientwise. At α=h−c/24 these are dim N_(h+n). Identifying this one
progression with the whole graded dimension requires the explicit support
condition that every nonzero N_β has β∈h+ℕ. An arbitrary α or a module
with other weight cosets gives only a progression, not the full character.
The vacuum insertion has the dimension trace; an arbitrary inserted
one-point trace need not have natural coefficients. The graded-trace
construction and its c/24 normalization are owned by
VertexOperatorAlgebrasAndTensorCategories §§5.1–5.2; its separate modularity
hypotheses are not inferred from the growth assumption below.

**Explicit growth hypothesis.** For every real R>1 there is a real C_R>0
such that `a_n≤C_R R^n` for every n∈ℕ. This is a premise here, not a
claim about all ordinary modules or a theorem deduced from C₂-cofiniteness.
VertexOperatorAlgebrasAndTensorCategories §5.1 owns any proof providing
this growth premise from its exact module-theoretic hypotheses.

**Quantitative sufficient growth input and counting target.** Assume fixed
g,b∈ℕ with `a_n≤b p_g(n)` for every n∈ℕ, where p_g(n) counts
g-colored multiplicity functions at positive weights with total weight at
most n. This dimension comparison is an explicit premise here.
VertexOperatorAlgebrasAndTensorCategories §5.1 owns any proof of it from
its exact module-theoretic hypotheses; it is not inferred from ordinariness.

Let P_g(k) be the number of those multiplicity functions of exact weight k.
Then `p_g(n)=Σ_(k≤n)P_g(k)`. Own here the following elementary all-index
counting bound, including convergence of its generating product: for 0<t<1,

`p_g(n)t^n ≤ Σ_(k≤n)P_g(k)t^k ≤ Π_(m≥1)(1−t^m)^(−g) ≤ exp(g t/(1−t)^2)`.

The first inequality uses t^n≤t^k for k≤n. Finite products enumerate
multiplicities of bounded positive weights, with nonnegative coefficients;
their increasing limit supplies the full generating sum. For the final
bound use `−log(1−x)≤x/(1−x)` for 0≤x<1 and
`Σ_(m≥1)t^m/(1−t^m)≤t/(1−t)^2`. The summable logarithmic majorant
both proves product convergence and bounds its logarithm, before taking the
exponential. No module-theoretic spanning theorem is used in this counting
argument.

Taking t=1/R gives the explicit positive growth constant
`C_R=max(1,b exp(g R/(R−1)^2))` for every R>1. For 0<r<1 and
1<R<1/r, geometric summation consequently supplies
`Σ_n a_n r^n≤C_R/(1−Rr)`; at r=0 the sum is a_0≤b.
These bounds apply to the same actual weight spaces and all n, supplying
the radius majorants consumed below. They impose no effective bound on
central charge or pole order and prove no transformation law.

Any module-theoretic proof supplying the dimension premise must retain its
conformal-weight, homogeneous generation and other hypotheses. Adapting
such a proof requires a linear equivalence of each actual weight piece,
preserving its index and finite dimension. For g=0 the cumulative count
is 1 at every n; for b=0 the stipulated dimension bound forces every a_n=0.

For q(τ)=exp(2πiτ) and τ∈ℍ define the actual function

`F_N(τ)=exp(2πiατ) Σ_(n≥0) (a_n:ℂ) q(τ)^n`.

For each real 0<r<1 choose 1<R<1/r. The displayed growth premise bounds
`a_n r^n≤C_R(Rr)^n`, so the exact geometric series proves summability.
At r=0 only n=0 contributes. Thus `Σ_n a_n r^n<∞` for every 0≤r<1,
and |q(τ)|<1 supplies a complete HasSum for the defining series at every
τ∈ℍ. Cancellation of the nonzero exp(2πiατ) gives

`HasSum (n↦(a_n:ℂ)q(τ)^n) (exp(−2πiατ)F_N(τ))`.

For any strip height H>0 these radius sums give the majorants required
by §4.2 for 0≤r<exp(−2πH). Exact natural/integer coefficient casts
transfer both this HasSum and the majorants to C. No branch choice for
fractional powers is used: the prefactor is the displayed complex exponential.

For another actual component F in the same α gauge, lower cutoff and
normalization, require its complete HasSum with coefficients c_n, its radius
majorants, and F=F_N on the nonempty cusp domain. Section 4.2's same-object
bridge then gives `c_n=(coeff_n C:ℂ)` for every n, including zero.
Finite samples, a matching prefix, an indicial root or numerical S/T equality
do not give F=F_N. Conversely, complete coefficient equality and the two
HasSum identities give equality of the functions by uniqueness of sums.
Fixed-gauge reindexing and negative principal labels are those of §4.2.
This supplies all-degree naturality only for the matched actual module
function, with its independently proved growth and support inputs; it
neither realizes an arbitrary candidate nor proves its representation law.

*Needs:* VertexOperatorAlgebrasAndTensorCategories §1.1 for ordinary-module
weight spaces and §§5.1–5.2 for graded traces and normalization; finite
dimensionality of every N_β; either the explicit all-n growth premise, or
the stipulated dimension comparison `a_n≤b p_g(n)` together with this
section's all-index counting/product bound; §4.2's same-object coefficient bridge, geometric
summability, exact coefficient casts and fixed support/gauge transport.
C₂ finite generation, homogeneous generating families and their growth
consequences belong to that VOA roadmap's Layers 4–5, not this consumer.
Principal-part existence/kernel, effective pole bounds, enumeration and
candidate realization retain their separate owners and hypotheses.

### 4.3 Positive Euler-product sufficient route

Given `b_m:N` for every positive integer m, consider the formal product

`C(X)=product_(m>=1) (1-X^m)^(-b_m)`.

Construct the series over ℕ using `Nat.Partition.genFun` with
`f m l=Nat.multichoose (b m) l`. The values at m=0 or l=0 are ignored; only
positive parts and positive multiplicities enter the factors.
`Nat.Partition.hasProd_genFun` gives its coefficient-topology product
`Π_(m≥1)(1+Σ_(l≥1) multichoose(b_m,l)X^(ml))`. Its exact native context is a
commutative semiring R with a T2 topology and the power-series Pi topology;
take R=ℕ with the discrete topology. This is formal convergence, not complex
analytic convergence. Each coefficient is a finite sum of products in ℕ.

The bounded colored-factor adapter identifies a factor with b_m copies of
the geometric series, by finite convolution and weak-composition counting.
This proves the factor identity with `(1-X^m)^(-b_m)` after scalar change
to ℤ and multiplication by its finite denominator. At degree
n only factors with m<=n matter; factors of larger degree are 1 modulo X^(n+1).
Every retained exponent b_m is finite, but no bounded growth of b_m is assumed
for this formal statement. Each inverse factor is b_m copies of the geometric
series `sum_(l>=0)X^(m l)`. Its coefficients are nonnegative integers, as are
finite convolutions. Thus every stabilized coefficient of C is a natural
number, C(0)=1, and scalar change to Z/C preserves that coefficient identity.
For b_m>0 its degree-m*l coefficient counts weak compositions of l into b_m
parts; for b_m=0 the factor is 1. The binomial expression with b_m−1 applies only for b_m>0; the b_m=0
case has factor 1.

A native formal specification can consume the stabilized series C over ℤ
via the exact finite-prefix identities: for every N and every n≤N,

`coeff_n(C · Π_(m=1..N)(1-X^m)^(b_m)) = [n=0]`.

These prefix identities follow from the native generating-function product
and the colored-factor adapter by multiplication with the finite denominator: 
factors m>N have no nonconstant term of degree ≤N. The product is empty
at N=0. Prove C(0)=1 and every coefficient is a natural number. This is the
headline `natural_coefficients_of_colored_euler_product` in `Suggested.lean`;
its finite-prefix identities specify the same formal Euler product, without
introducing a second infinite-product construction or an analytic realization.

Equivalently, coefficient n counts the finite set of tuples of nonnegative
occupations of colors `(m,c)`, m<=n and c<b_m, whose weighted total is n.
This is a finite coefficient-counting adapter to the existing formal-product
supplier. There is no m=0 factor and no inverse of a zero constant series.
Negative or nonintegral b_m requires a different theorem and is not included.

For strict positivity at n, independently exhibit such an occupation. If
b_1>=1, one color of weight 1 gives a witness at every n, including the empty
occupation at n=0. Without that hypothesis strict positivity can fail: when
only even m have nonzero b_m, every odd coefficient is zero.

**Checks.** With `b_m=1` at every positive weight, the native construction uses
`f m l=Nat.multichoose 1 l=1`, so each partition contributes one to its
coefficient. After scalar change from ℕ to ℤ, this C is
`Nat.Partition.partCountGenFun (1 : ℤ)`. The pinned Tau Ceti theorem
`Nat.Partition.partCountGenFun_mul_formalQPochhammerTail`, specialized at
`a=1`, gives `C * formalQPochhammerTail 1 = 1`; its companion
`Nat.Partition.partCountGenFun_eq_invOfUnit_formalQPochhammerTail` identifies
the constant-one formal inverse. This control fixes parts at positive weights
starting with 1 and the empty partition's constant coefficient 1. It introduces
no weight-zero factor and supplies no analytic convergence or realization.

An analytic infinite-product equality to F and normal convergence must be
proved separately. Arbitrarily rapid b_m growth need not yield convergence
anywhere with 0<|q|<1. The formal stabilization theorem does not certify an
analytic product or membership from its coefficients.

*Needs:* `Nat.Partition.genFun`, `Nat.Partition.coeff_genFun` and
`Nat.Partition.hasProd_genFun` in `Mathlib/Combinatorics/Enumerative/Partition/GenFun.lean`
for the series and coefficient-topology product; finite geometric convolution
and `Nat.multichoose` weak-composition counting for the colored-factor adapter;
QSeriesPartitionsAndMockModularForms §1.4 and HabiroCyclotomicCompletions §1.1
for coefficientwise stabilization/scalar transport; QSeriesPartitionsAndMockModularForms §3.5 for the
ordinary partition specialization, with native
`Nat.Partition.partCountGenFun_mul_formalQPochhammerTail` at `a=1` and
`Nat.Partition.partCountGenFun_eq_invOfUnit_formalQPochhammerTail` in
`TauCeti/Combinatorics/Enumerative/Partition/WeightedGenFun.lean`;
ClassicalArithmeticCompletion §2.31 only
for its separate formal-to-analytic specialization when that input is used.

The generalized colored-factor coefficient/counting transport is the bounded
adapter, not ownership of another infinite-product construction.

#### Same-object complex-prefix arithmetic bridge

The integer-series theorem above does not assume an arbitrary complex
coefficient has an integral preimage. Add the following consumer statement.
Let E_b∈ℤ⟦X⟧ be the same stabilized colored Euler series and let
D_(b,N)=Π_(m=1..N)(1−X^m)^(b_m). For arbitrary A∈ℂ⟦X⟧, assume

`coeff_n(A · map(ℤ→ℂ,D_(b,N))) = [n=0]`

for every N∈ℕ and every n≤N. Prove

`A=map(ℤ→ℂ,E_b)`.

Hence every coefficient of A is the complex image of a natural number,
including constant coefficient 1. This is a conclusion about A; integrality
of its coefficients is not an input. It requires neither analytic convergence
nor an order on ℂ. Strict positivity still requires the independent occupation
witness above.

For the proof, map E_b's supplied prefix equations into ℂ and use strong
induction on n. At N=n, subtract the two degree-n Cauchy-product equations.
All antidiagonal terms with first index<n vanish by induction; the unique
(n,0) term is coeff_n(A)−coeff_n(map(E_b)), because D_(b,n)(0)=1.
This proves the equality at n, including n=0, and power-series extensionality
finishes. Derive the denominator's constant coefficient directly from its
finite-product definition; a private implementation lemma is not an exported
supplier. Scalar mapping then transports the natural witness of E_b.

For an actual normalized native Laurent series, bind A to that exact series
and independently prove these all-N equations for the same function, gauge,
width and coefficient indices. This proves all-index arithmetic once the
prefix provider is supplied; it does not construct that provider for every
input. Equations only through one finite N yield only the corresponding
finite prefix. When the equations concern a separately constructed integer
series instead, §4.2's actual-function comparison remains necessary.

The complex-prefix induction and same-actual normalized-series binding are
consumer adapters here; the original formal-product ownership and all-N
scope are retained.

*Needs:* the preceding stabilized E_b and its finite-prefix identities;
Mathlib coefficient mapping, finite Cauchy products, natural casts and
power-series extensionality.

### 4.4 Exact all-index recurrence sufficient routes

#### 1. Integral unit denominator

Let A,D be formal series over Z and D(0)=1 or -1. The native unit inverse gives
C=A/D over Z, so its complex realization has integral coefficients only after
§4.2's equality/analytic inputs. Equivalently,

`d0*c_n=a_n-sum_(1<=m<=n)d_m*c_(n-m)`.

This is native background: `PowerSeries.isUnit_iff_constantCoeff` and
`PowerSeries.coeff_invOfUnit` in `Mathlib/RingTheory/PowerSeries/Inverse.lean`
supply the unit inverse and recurrence. It is not a new implementation target. An integral
unit denominator proves no sign condition: `1/(1+X)=1-X+X^2-...` is integral
and fails nonnegativity. Positivity of D's coefficients is not the criterion.

#### 2. Positive geometric denominator

Let A,B be formal series over ℕ with B(0)=0, and embed them in ℤ⟦X⟧.
The headline `natural_coefficients_of_positive_geometric_denominator` assumes
the exact identity C(1−B)=A in ℤ⟦X⟧. For this unit quotient, the recurrence

`c_n=a_n+sum_(1<=m<=n)b_m*c_(n-m)`

has only previously established coefficients and nonnegative summands.
Its initial coefficient is c0=a0. Induction gives natural coefficients at
every degree. Consume the native formal unit identity and coefficient product
rule; §4.2 requires equality to the same actual function. The following
complete-quotient specialization supplies one sufficient analytic route.
Strict positivity still needs a witness of a positive summand: for example
c0>0 and b1>0 force c_n>0 at every n by induction. When A=0 all quotient coefficients are 0, so no unconditional strict-positivity
assertion is valid.

#### Complete positive-quotient realization and a certified radius

For the SAME A,B,C of part 2, fix 0<ρ<1 and require summability of
`a_n ρ^n` and `b_n ρ^n`. Define their complete sums Aρ,Bρ only under
these premises, and require Bρ<1. Then the natural coefficient witnesses
of C satisfy

`Summable (c_n ρ^n)` and `Hρ=sum_n c_n ρ^n=Aρ/(1−Bρ)`.

Indeed B(0)=0 makes `coeff_n(A B^k)=0` for k>n, so the finite geometric
identity gives `c_n=sum_(k<=n) coeff_n(A B^k)`. Each fixed k has complete
sum Aρ Bρ^k by finite Cauchy products. Rearrange the nonnegative double
sum only with the existing nonnegative-sum theorem, and prove finiteness
using Bρ<1 before converting to real summability. This is a whole-series
bound; a termwise estimate or a totalized divergent tsum is insufficient.

For every |q|≤ρ, norm domination supplies the complete sums A(q),B(q),
H(q), with `|B(q)|≤Bρ<1`. Complete Cauchy multiplication transports the
formal identity to `H(q)(1−B(q))=A(q)`, hence

`H(q)=A(q)/(1−B(q))`.

For 0≤r<ρ, every |q|≤r has the uniform inclusive-degree-N tail bound

`|H(q)−sum_(n<=N)c_n q^n|≤Hρ (r/ρ)^(N+1)`.

Absolute convergence also holds at |q|=ρ; no geometric rate there follows
without a larger qualifying radius. The tail bound uses the complete
nonnegative norm sum and introduces no extra geometric denominator.

To apply this to the existing component F and fixed α, independently
supply the EXACT actual identity
`exp(−2πiατ)F(τ)=A(q(τ))/(1−B(q(τ)))`, with the same complete sums
A,B and q(τ)=exp(2πiτ) on the stated cusp domain. The theorem then gives
the C-side complete HasSum to that same gauged F; restore α by scalar
multiplication. If §4.2 requires every radius r<R, supply a qualifying
ρ with r<ρ<R for every r<R, or one qualifying ρ≥R. One isolated ρ<R
proves no larger-domain statement. The other complete expansion, signed
principal-part/exponent transport, ambient modular membership, reconstruction
and input coverage remain independent obligations. A restricted cusp domain
needs its explicit restriction or identity-theorem comparison.

**Controls and effective witnesses.** At q=0, H(0)=A(0); B=0 gives H=A.
A=0 gives the zero series and no strict positivity. With A=1,B=2X the
formal natural coefficients are 2^n, but the series diverges at ρ=1/2
and ρ=3/4: Bρ<1 does not follow from formal nonnegativity. The positive
radius requirement excludes a vacuous q=0-only convergence claim.
Proved whole-sum bounds Aρ≤Ā and Bρ≤b̄<1 give
`Hρ≤Ā/(1−b̄)`; rational witnesses and radii give exact rational tail
bounds. Finite-polynomial A,B are an effective specialization, not a
restriction of the general theorem. A finite prefix cannot certify those
whole-sum bounds. Integrality/nonnegativity still come from part 2.

Consume native formal units, finite convolution, nonnegative double sums
and norm domination. ClassicalArithmeticCompletion §2.31 retains generic
analytic Taylor/quotient realization; this specialization supplies the
positive-coefficient quantitative radius and complete norm sum. Section 4.2
retains the actual carrier, expansion and coefficient-uniqueness suppliers.
No generic evaluator or recurrence-inference algorithm is added.

#### 3. General divisibility and resonant recurrences

For an integral denominator with nonzero d0 not a unit, require exact
`d0 divides a_n-sum_(m=1..n)d_m*c_(n-m)` at every degree, including n=0.
To deduce natural coefficients also require the quotient's nonnegativity
with the denominator's correct sign. Initial coefficients and divisibility
through a fixed cutoff do not supply the all-index induction step.

More generally, a prescribed coefficient recursion `ell_n*c_n=R_n` supplies
all-degree integrality only with exact integral initial/free data, a valid
all-index dependency order, exact integral R_n, and divisibility/sign witnesses
at every nonzero ell_n. At a zero ell_n, R_n must be exactly zero; the free
coefficient has its own integral/nonnegative witness and may face later
constraints. Complex/rational MLDE indicial denominators are not integers
merely because the leading exponents are roots of an indicial polynomial.
Clearing rational denominators requires explicit identities before invoking
integer divisibility. Neither resonance handling nor a finite recurrence fit
proves convergence, elliptic holomorphy or the prescribed S-law.

*Needs:* native formal-series units/convolution; exact finite sums, Z
arithmetic/divisibility and well-founded or ordinary natural induction;
PrincipalPartsOfVectorValuedModularForms §2.5 for its independently qualified
right-matrix recurrence when used, with all its actual-validation obligations.

No generic recurrence inference algorithm is introduced.

### 4.5 Natural multiplicity decomposition

Fix a finite exact seed family H_t with certified all-degree natural
coefficient series in the SAME specified coefficient coordinates. Supply
natural numbers m_t and an exact function/series identity

`F=sum_t m_t H_t`.

Finite coefficient linearity gives all-degree natural coefficients for F and
proves the supplied multiplicity decomposition. If only formal series equality
is supplied, §4.2's actual realization must still be checked. If seed
exponent grids differ, supply an exact common-grid/reindexing adapter before
adding coefficients; do not silently align fractional powers by their labels.

A multiplicity contract may additionally specify exact normalization or equality predicates 𝒬_seed(m); each must have its own checked proof. Natural multiplicities alone do not establish these extra predicates.

No linear independence of seeds is needed for this forward theorem. Repeated
or dependent seeds can give different multiplicity witnesses for the same F.
Uniqueness, recovering m from samples, and interpreting m as multiplicities
in any additional structure require their own exact independence/injectivity
or decomposition theorem. An integer solution of a finite coefficient system
or a nonnegative finite prefix does not certify the exact infinite identity.
A natural multiplicity vector is an input witness, not a consequence of a
numerical rank estimate. For vector-valued seeds, the fixed representation and
membership hypotheses must make their sum a member of the intended carrier.

**Controls.** H1=H2=1 gives distinct decompositions (1,0) and (0,1); forward
coefficient admissibility holds and uniqueness fails. Nonnegative integral
seeds with multiplicity -1 cannot use this natural-multiplicity theorem. A
nonzero positive seed times multiplicity 0 has zero output and no unconditional
strict positivity. Exact coefficient equality at every degree plus normal
convergence gives function equality; equality through N does not.

*Needs:* §§4.1–4.2; native finite coefficient linearity; the exact
same-grid seed/multiplicity identity and all-degree witnesses specified above.

### 4.6 All-degree integrality from exact arithmetic inputs

Fix the actual coefficient coordinates of §§4.1–4.2, including basis, cusp,
exponent lift, finite principal part and normalization. Write c_i(n) for the
ordinary nonnegative-degree factor. The target is

`∀i,n, ∃z:ℤ, c_i(n)=(z:ℂ)`.

This target is independent of §4.7's nonnegativity target. An error interval,
a nonnegative real value, or agreement with integer coefficients through a
cutoff does not imply integrality. When a formal argument is used, §4.2 must
separately identify its normally convergent realization with the actual
function in these exact coordinates.

#### 1. Integer coefficient lattices and formal products

Specify exact series H_1,…,H_s with all-degree integer coefficient witnesses,
and an exact same-grid expansion `C=Σ_j z_j H_j`, with z_j∈ℤ. Coefficient
linearity gives an integer witness at every degree. This gives an integer
coefficient ℤ-module; a lattice description additionally specifies its ℤ-basis
and rank. No positivity of the z_j or H_j is required. More
abstractly, an independently constructed ℤ-module L of series may be used
when every coefficient map restricts to `L→ℤ` and C∈L is proved. Membership
in a finite coefficient truncation of L is insufficient. If coordinates are
changed, prove that the change preserves the specified coefficient lattice;
an arbitrary complex or rational basis change need not preserve it.

Consume the existing formal-series unit inverse and finite convolution
suppliers. Products of integer series and inverses of integer series with
constant coefficient ±1 remain over ℤ. In particular, for arbitrary signed
integer exponents e_m at positive weights m≥1, the formal units
`(1-X^m)^(e_m)` have integer coefficients. At each degree n only the factors
m≤n contribute nonconstant terms, so their coefficientwise stabilized
product has integer coefficients. Integer powers here are powers of formal
units; they are not division by a series of constant coefficient zero.
This is a formal integrality route, including positive powers and inverse
powers; it does not assert a sign condition or analytic convergence. Exact
stabilization and scalar-change identities must be proved at every degree.

A quotient `A/D`, with A,D∈ℤ⟦X⟧ and D(0)=±1, uses precisely the native
unit theorem of §4.4. If D(0) is a nonzero nonunit, integrality instead needs
all-degree divisibility as below. If D(0)=0, first prove a valid cancellation
of a specified power of X and the resulting shifted quotient identity, or
use a separately justified Laurent-series statement. The native inverse
operation over a coefficient field for a zero-constant power series is not
that Laurent inverse.

#### Normalized actual scalar polynomial specialization

This specializes the existing arithmetic and actual-function providers to a
supplied finite expression; it does not reconstruct their scalar carriers or
products. Use width-one q=exp(2πiτ), the actual standard normalized E₄,E₆,
and the nowhere-zero discriminant, with complete identities
`E₄=1+240Σ_(n≥1)σ₃(n)q^n`, `E₆=1−504Σ_(n≥1)σ₅(n)q^n` and
`Δ=q U(q)^24`, where `U(q)=Π_(m≥1)(1−q^m)`.
Require the exact convergent product dictionary and the complete ordinary
partition realization `Σ_n p(n)q^n=U(q)^(-1)` on |q|<1.
These are identities of the same actual functions, not fitted coefficients.

For a finite expression `F=Σ_j z_j E₄^(a_j) E₆^(b_j) Δ^(-s_j)`, with
z_j∈ℤ and a_j,b_j,s_j∈ℕ, set S=max({s_j}∪{0}). Let A₄,A₆ be the
normalized integer coefficient series above and let P₂₄=Π^24, the finite
24th power of the existing natural partition series Π. The common-cutoff
series is `C=Σ_j z_j X^(S−s_j) A₄^(a_j) A₆^(b_j) P₂₄^(s_j)` over ℤ.
Absolute-radius majorants and finite Cauchy products give the complete
identity `q^S F=Σ_n (coeff_n C:ℂ)q^n`. Section 4.2 then identifies every
actual Laurent coefficient: at signed ℓ≥−S it is coeff_(ℓ+S) C, and below
−S it is zero. S is a guaranteed bound, not an exact valuation; empty
expressions and cancellation are retained. A higher lower label requires
proved zeros at every removed index. No ℤ-lattice follows just from a
coefficient-field preservation theorem.

For the sufficient subfamily with z_j∈ℕ and b_j=0, the same construction
is over ℕ and supplies nonnegative integral coefficients at all indices.
This does not give nonnegativity for arbitrary integer polynomials: E₆ has
coefficient −504 at q¹. For this sufficient route, a modular-weight claim assumes all supported
monomials have the same weight 4a_j+6b_j−12s_j, with the actual scalar
transformation and cusp-growth providers. Other expressions may establish
modular membership through separately proved relations or cancellation. Mixed-weight polynomials
still satisfy the arithmetic implication without a single-weight claim.
The existing standard j=E₄³/Δ has ordinary series C_j beginning 1+744X+⋯
at lower label −1; j−744 corresponds to C_j−744X. Its exceptional constant
cancellation preserves natural coefficients after the exact 744 equality;
arbitrary subtraction has no such consequence. This is a controlled actual
scalar family, not a spanning theorem for arbitrary prescribed representations
or an exhaustive catalogue. Normalization, full identities, finite-product
transport and native Laurent/cast assembly remain separately qualified inputs.

*Needs:* §§4.2–4.6; QSeriesPartitionsAndMockModularForms §3.5's independently
proved complete partition realization; `TauCeti.ModularForm.qExpansion_E₄_eq`
and `qExpansion_E₆_eq` in TauCeti/NumberTheory/ModularForms/LevelOne/QExpansion.lean;
`ModularForm.discriminant_eq_q_prod` and `discriminant_ne_zero` in
Mathlib/NumberTheory/ModularForms/Discriminant.lean; actual standard `j` in
TauCeti/Analysis/Complex/ModularForms/LevelOne/JInputs.lean. Complete function
identification, common-radius products, signed Laurent transport and coefficient
casts are required even when the source formulas are available. No new general
partition or weak-form construction is assigned by this specialization.

#### Actual integral lattices and finite arithmetic keys

Start with a specified actual complex space V, one fixed coefficient grid and
complete actual basis H_1,…,H_r. Independently prove every coefficient of every
H_j integral. For s selected coefficient maps form A∈M_(s,r)(ℤ). If an exact
integer matrix B∈M_(r,s)(ℤ) satisfies BA=I, then for an actual F∈V,
selected coefficients integral ⇔ its basis coordinates integral ⇔ all its
coefficients integral. Indeed y=Ax gives x=By; finite coefficient linearity
then gives every integer witness. A square unimodular A is a special case,
not a requirement to choose a unit minor. The hypothesis provides B; neither
finite dimension nor integer basis entries alone proves that such a B exists.
A finite prefix cannot establish the actual space/basis or full identities.

For square A with nonzero nonunit determinant D, selected integer y gives
membership in the specified lattice Σ_jℤH_j exactly when every coordinate
of adj(A)y is divisible by D. This need not characterize all integral-coefficient
functions: in V=ℂ·1 with basis H=2, actual F=1 is integral at every index
but fails membership in 2ℤ·1. Singular selected maps require their exact
kernel/image conditions. In the actual weight 12 basis (E₄³,Δ), selecting q⁰
and q² gives A=[[1,0],[179280,−24]], with determinant −24. Actual Δ/24 has
selected integral coefficients (0,−1), but its q¹ coefficient is 1/24.
Thus even an injective selected key inside a known actual modular-form space
needs the integer-left-inverse or exact residue qualification. All grids and
integer casts are retained.

**Consume the existing weight-zero principle.** Use actual standard j and a
function f:ℍ→ℂ that is holomorphic, invariant under the full SL₂(ℤ), and whose
period-one cusp function is meromorphic at zero. With an independently proved
pole bound N, the native level-one principle identifies the following:
coefficients at signed indices −N,…,0 are in the image of R;
f=P(j) for some P∈R[X] of degree at most N; and all Laurent coefficients
are in the image of R. Here R is a commutative ring with Algebra R ℂ, and
coefficients below −N are zero by the actual order bound. Degree zero is
included: this is physical exponent zero, at original label −λ in an
integer λ-gauge. For λ=−1 the actual constant √2 has zero coefficients
at every gauge label ℓ≤0, so those gauge principal data alone miss its
nonintegral physical constant. Taking R=ℤ gives exact integer casts. The native theorem proves
actual P(j), rather than just agreement of a finite formal series; uniqueness
uses injectivity of R→ℂ. This existing q-expansion principle is consumed,
not proposed again or extended to arbitrary weights or representations.

**Native-basis specialization for weights divisible by four.** For an actual
level-one scalar weak form of weight κ∈ℤ with 4∣κ and physical integer lower
exponent S, the existing holomorphic E₄/Δ basis and the integral lattice/pivot theorem of
ComputationalNumberTheory §§3.1, 3.3a yield the bounded-space basis
`G_t=E₄^((κ−12t)/4)Δ^t`, for integers S≤t≤floor(κ/12).
The E₄ exponent is nonnegative; the Δ exponent is signed. Choose one m∈ℕ with
m+S≥0 and K=κ+12m≥0. Clearing gives an actual member of M_K whose lower
coefficients below m+S vanish. In its native holomorphic basis indexed by b,
the unit-leading triangular coefficients force b<m+S coordinates to vanish;
dividing by Δ^m gives precisely t=b−m in the displayed interval. Exact actual
products, integer unit division and all-index generator integrality give every
G_t integral Laurent coefficients with leading q^t coefficient one.

Thus selected physical indices S,…,floor(κ/12) form a unit triangular key,
and, inside this independently known bounded actual space, their integrality
is equivalent to all-index integrality and integer coordinates in the given
basis. The dimension is max(0,floor(κ/12)−S+1); an empty interval forces the
zero space. For integer chosen exponent λ and lower gauge label L, S=λ+L;
the original selected labels are L,…,floor(κ/12)−λ. All positive-cutoff zeros
are retained. At κ=0 this matches the existing principal-part-plus-constant
principle. This is commentary on the cited scalar/lattice theorems under
the exact clearing, Laurent-product and gauge-transport hypotheses; no
separate scalar headline or new holomorphic lattice construction is assigned.

#### All-even-weight scalar specialization

For an even integer weight κ, choose ε∈{0,1} with 4∣(κ−6ε), and put
T_ε=floor((κ−6ε)/12). In the actual full-group scalar weak space with
physical coefficients zero below S∈ℤ, the proposed complete bounded basis is
`G_t=E₆^ε E₄^((κ−6ε−12t)/4)Δ^t`, for S≤t≤T_ε.
The E₄ exponent is a nonnegative integer; the Δ exponent is signed.
The E₄-only specialization above is ε=0, and does not justify ε=1 by itself.

Consume ComputationalNumberTheory §§3.1 and 3.3a for the actual integral
q-expansion lattice of M_K, its full integral pivot basis and the equivalence
between integral pivot coefficients and all-index integrality. The explicit
monomials E₆^ε E₄^aΔ^b with 4a+12b=K−6ε and a,b≥0 are one
unit-triangular basis of that same lattice, using its normalized generators
and dimension-compatible spanning argument. No second holomorphic integral
lattice or pivot-basis theorem is assigned here. The dimension is
max(0,floor((K−6ε)/12)+1); weight two has the empty basis. Negative
holomorphic weights are zero by the existing scalar theorem. These inputs
refer to the actual modular-form module, not a formal polynomial carrier.

Choose one m∈ℕ with m+S≥0 and K=κ+12m≥0. The exact actual weak-form clearing
supplier must place Δ^mF in this holomorphic space and transport every zero
below m+S. Low unit-triangular coefficients then force b<m+S coordinates to
vanish. Since ε is unchanged and floor((K−6ε)/12)=T_ε+m, dividing by Δ^m
recovers exactly t=b−m in [S,T_ε]. Actual Δ has no upper-half-plane zeros;
its cancellation and the complete Laurent product/order identities are retained.
This paragraph transports the cited holomorphic lattice through Δ^m to
the signed lower-cutoff space, retaining every low-zero and gauge condition.

ComputationalNumberTheory §§3.1 and 3.3a supply holomorphic generator
integrality and the integral-coordinate criterion. Together with integer
unit powers and the complete actual Laurent identities, their transport gives
every G_t integral coefficients, zero below t and coefficient one at t.
The selected physical indices S,…,T_ε form an integer unit-triangular key
for this transported lattice. Inside the independently established bounded
actual space, selected integrality, integer coordinates and all-index
integrality are equivalent. Its dimension is max(0,T_ε−S+1);
an empty interval forces the zero space only after the actual clearing/basis
argument. Negative T_ε is not replaced by zero.

For an integer chosen exponent λ and original lower label L, retain S=λ+L
and exactly the selected labels L,…,T_ε−λ. Every below-cutoff zero survives
clearing and gauge transport. At κ=2, T_ε=−1: S=0 gives the zero space,
while S=−1 gives G_(−1)=E₆E₄²/Δ. This actual function has leading coefficient
one at −1 and constant zero; G_(−1)/2 passes a constant-only integer check
but fails integrality at −1. At κ=14,S=0 the single basis member is E₆E₄²,
not a two-dimensional family. At κ=−10, T_ε=−2: S=−1 gives zero and S=−2
one member E₆E₄²/Δ². These cases retain the signed upper endpoint and genuine
weight-two exception. At κ=6,S=0, E₆ has selected coefficient one but its
q coefficient is −504, so the arithmetic key proves no all-tail sign condition.

*Needs:* ComputationalNumberTheory §§3.1, 3.3a (`integralModularLattice`,
`exists_integralModularBasis`) for the holomorphic lattice and pivot criterion;
the preceding actual integral-key and signed-product interfaces;
`ModularForm.dimension_level_one`, `levelOne_weight_two_rank_zero` and the
integer-weight finite-dimensional instance in
Mathlib/NumberTheory/ModularForms/LevelOne/DimensionFormula.lean;
`ModularForm.levelOne_neg_weight_rank_zero` in LevelOne/Basic.lean;
normalized actual E₄/E₆/Δ membership and all-index integer coefficients in
TauCeti/NumberTheory/ModularForms/LevelOne/QExpansion.lean; exact discriminant
clearing, no-zero cancellation, Laurent-order and chosen-gauge transport.
The scalar and holomorphic lattice suppliers retain their owners. Exact
weak-form clearing, Laurent products and chosen-gauge transport are hypotheses
of this scalar commentary, not additional headline declarations. This
transport neither constructs a general VVMF integral basis nor proves
positivity or a finite classification.

These are arithmetic implications. At weight 12 the actual Δ has nonnegative
selected coefficients (0,1) and nonnegative basis coordinates, but its q²
coefficient is −24. No sign or finite-catalogue theorem follows. General VVMFs and subgroup kernels require their own complete actual
integral basis and exact selected-key data; a coefficient-field basis is not
an integer lattice. Existing all-cusp integral modules retain their full cusp
conditions and are not replaced by a single-cusp selected-key claim.

*Needs:* §§4.2,4.6; ComputationalNumberTheory §§3.1, 3.3a for the
holomorphic integral lattice and pivot criterion; the existing
`TauCeti.ModularForm.exists_natDegree_le_and_aeval_j_eq`,
`exists_aeval_j_eq_iff` and `laurentQExpansion_coeff_mem_of_coeff_mem` in
TauCeti/NumberTheory/ModularForms/LevelOne/WeaklyHolomorphic.lean;
`ModularForm.existsUnique_finsupp_E₄_discriminant` in LevelOne/E4Discriminant.lean;
all-index normalized E₄/Δ coefficients and the [Ring R] discriminant division
suppliers in LevelOne/QExpansion.lean; exact actual Laurent order, product and
chosen-gauge transport; `Matrix.mulVec_mulVec`, `Matrix.one_mulVec`,
`Matrix.map_mul` and `RingHom.map_mulVec` in Mathlib/Data/Matrix/Mul.lean.
Existing scalar, coefficient-module and lattice
suppliers retain their ownership. No new general lattice construction is assigned.

#### 2. Variable-denominator recurrences and resonance

For an already specified coefficient sequence, prove an exact recurrence

`d_n c_i(n)=R_i,n(c(<n))`, with d_n∈ℤ.

A rational recurrence may be used only after exact nonzero denominator
clearing identifies this integer equation. The step must depend on strictly
earlier degrees, and its integer polynomial/finite-sum operations must send
integer earlier coefficients to an integer residual r_i,n. At every n with
d_n≠0, prove **all-n divisibility** `d_n∣r_i,n`. An exact quotient witness
`r_i,n=d_n z_i,n` and cancellation in ℂ then give c_i(n)=z_i,n. This includes
n=0; any initial coefficients not determined by such a step need their own
integer witnesses. No sign assumption on d_n is needed for integrality.

At d_n=0, the residual must be exactly zero. The equation then places no
integrality constraint on c_i(n): supply an independent integer witness for
that free/resonant coefficient and retain all later compatibility equations.
A nonzero residual rejects that extension. A zero residual alone proves
neither integrality of a free coefficient nor existence of a global solution.
The same separation applies to a matrix recurrence: the exact image/cokernel
obstruction and an integral lattice choice for the kernel must be supplied;
a singular matrix must not be replaced by an inverse.

For the scalar MLDE of ModularCovariantDifferentialEquations §3.5, the
coefficient `I_L(α+n)` is not automatically an integer or a unit. Its exact
coefficient-field arithmetic, denominator clearing, residual integrality,
all-n divisibility and every resonant free datum remain separate inputs.
A leading indicial root, a finite recurrence fit or a local Frobenius solution
does not establish these arithmetic inputs, convergence of a formal sequence,
or the prescribed global transformation laws.

*Needs:* §§4.1–4.4; native PowerSeries coefficient maps, finite convolution,
`PowerSeries.isUnit_iff_constantCoeff`, `PowerSeries.coeff_invOfUnit`,
`PowerSeries.mul_invOfUnit` and `PowerSeries.invOfUnit_mul` in
Mathlib/RingTheory/PowerSeries/Inverse.lean; exact ℤ-module maps,
integer divisibility and induction.
ModularCovariantDifferentialEquations §3.5 supplies its separately qualified
scalar coefficient equation when used, not an integer-divisibility theorem.
The lattice membership, product stabilization, scalar-change/actual equality,
denominator clearing, all-n divisibility and resonant-data providers are
hypotheses, proved separately for each stated actual sequence.

**Controls.** `1/(1+X)` has integer coefficients and alternating signs.
`1+X/2` has nonnegative real coefficients and fails integrality. For any
fixed B, `1+X^(B+1)/2` passes integer checks through B. At `2c_n=1`,
divisibility fails; at `0c_n=0`, c_n may be 1/2. A zero-constant denominator
such as X requires the exact index shift; the native coefficient-field inverse
operation in the PowerSeries carrier returns zero, not X⁻¹.

### 4.7 Nonnegativity from an exact prefix and an effective whole-tail bound

For the same fixed coordinates, prove reality independently and target

`∀i,n, Im(c_i(n))=0 ∧ 0≤Re(c_i(n))`.

Integrality is not a prerequisite for this real nonnegativity theorem and is
not a conclusion of it. Only after both independent targets hold may ordered
cast reflection supply the natural-number witnesses of §4.1.

For every component give an explicit cutoff B_i. For n<B_i, prove the actual
coefficients are nonnegative in the fixed coordinates by exact coefficient
identities or sound lower enclosures, together with their reality proof. For
every n≥B_i, independently establish a real main expression M_i(n), a
nonnegative effective error bound E_i(n), and

`|c_i(n)-(M_i(n):ℂ)|≤E_i(n)`, `E_i(n)≤M_i(n)`.

Real-part contraction gives `Re(c_i(n))≥M_i(n)-E_i(n)≥0`. The prefix and
whole-tail implications cover every n, including the boundary n=B_i.
Strict inequality M_i(n)>E_i(n) gives strict positivity only at those indices;
it does not strengthen a zero coefficient to a positive one.

The cutoff must come with a proof of the displayed domination for **every**
n≥B_i, using exact constants and the specified n-dependence. An unspecified
asymptotic threshold, domination at finitely many large n, or a numerical plot
does not provide an effective whole-tail theorem. Monotonicity or analytic
remainder comparisons must be proved on their actual domain; denominators,
exponent lifts and unscaling factors must retain their stated signs and bounds.

#### Main-term vanishing and cancellation

The leading contribution can vanish for a component or an infinite residue
class, or several contributions of equal growth can cancel. Group all terms
of that growth exactly before choosing a main term; an absolute-value upper
bound on individual contributions gives no positive lower bound on their sum.
For a proved exceptional set Z_i, separately establish either c_i(n)=0
throughout Z_i∩{n≥B_i}, or a different valid nonnegative lower bound there.
On its complement prove the main/error domination above. An infinite residue
class cannot be absorbed into the finite prefix. If the leading sum vanishes
but the coefficient is not proved zero, a next nonvanishing term and its full
remainder bound are needed. Zero main term with a positive error radius yields
only `Re(c_i(n))≥-E_i(n)` and supplies no nonnegativity conclusion.

The available Fourier inequalities in CertifiedFourierApproximation
§§1.1–1.3 and CertifiedModularFunctionComputation §§1.1–3.5 are absolute
upper bounds and conditional error bounds for already existing functions.
They do not supply a positive main term, its sign, or the whole-tail domination.
A particular asymptotic or exact-expansion provider must prove its coefficient
formula, all contributions of the same growth, effective error constants,
cutoff, and exceptional-set identities. Those providers are hypotheses;
none is inferred from the present Fourier bounds or from an MLDE recurrence.

*Needs:* §§4.1–4.2; exact actual coefficient identities and independently
proved reality; real-part/norm comparison and order; the effective main term,
whole-tail error, domination, cutoff and exceptional-set providers above.
§§1.1–3.5 may bound a specified residual only when its own hypotheses hold.
No integer-lattice, all-n divisibility, finite-candidate or reconstruction
conclusion is assumed in order to prove this nonnegativity theorem.

**Controls.** For any B, `1-X^(B+1)` passes a nonnegative prefix through B.
An identically zero component has no positive leading main term. A series
supported only at even degrees needs an exact odd-degree zero theorem, not
strict positivity at every degree. With M=0,E=1/10, a negative coefficient
-1/20 satisfies the error bound. With a cancelled leading sum, its unsigned
contributions cannot be added to create a positive main term.

The dependency directions are separate:

`exact lattice/product/recurrence arithmetic → all-degree integrality`;

`exact coefficient reality + exact prefix + effective whole-tail lower bound
→ all-degree real nonnegativity`;

`both conclusions → natural coefficient witnesses`.

Formal-to-actual transport remains an independently proved input when formal
series are used. FiniteLinearConstraintCertificates finite candidate inclusion
remains a downstream necessary
condition; candidate survival is not an all-degree arithmetic or tail provider.
External computation may produce exact witnesses or proposed cutoffs, but each
acceptance theorem must prove that accepted exact data imply its precisely
stated arithmetic or whole-tail bound. This soundness implication does not
assert that any actual sequence has such exact witnesses. The acceptance
and implication require kernel-checkable proofs. No all-n or whole-tail conclusion follows
from accepting a finite collection of sampled coefficient tests.


#### Explicit separated-scale whole-tail domination

The following sufficient branch supplies a concrete cutoff once an exact
coefficient-expansion provider has established the indicated bounds. It does
not replace the preceding general theorem or supply the main-term/error formula.
Let `A>0`, `B≥0`, `p,q,a,b∈ℝ`, `δ=a−b>0` and `N₀∈ℕ`. For every
`n≥N₀`, `n≥1`, require real `M(n)`, nonnegative `E(n)` and the actual inequalities

```
|c(n)−(M(n):ℂ)|≤E(n),
M(n)≥A n^p exp(a sqrt(n)),
E(n)≤B n^q exp(b sqrt(n)).
```

Real powers use the positive real base n. If `B>0`, put
`r=max(q−p,0)` and `L=max(log(B/A),0)`, and take the natural ceiling

```
N=ceil(max(N₀,1,(4r/δ)^4,(2(L+log(2))/δ)^2)).
```

Prove for **every** `n≥N` that `E(n)≤M(n)/2`, hence
`Re(c(n))≥M(n)/2>0`. No positivity assumptions on a, b, p or q are needed.
For `B=0`, the supplied nonnegative error is zero, so positivity holds for
all `n≥max(N₀,1)` without a logarithm of zero. The coefficient at n=0 is
an independent prefix check.

Here is the elementary effective comparison. For `t>0`, set `x=t^(1/4)`.
Then `log(t)=4log(x)≤4(x−1)≤x²=sqrt(t)`, using
`log(x)≤x−1` and `(x−2)²≥0`. For `t=sqrt(n)≥1`, the first cutoff gives
`(q−p)log(n)≤r log(n)≤2r sqrt(t)≤δt/2`. The second gives
`δt/2≥L+log(2)≥log(B/A)+log(2)`. Therefore

```
E(n)/M(n) ≤ (B/A) n^(q−p) exp(−δt)
           ≤ (B/A) exp(−δt/2) ≤ 1/2.
```

The lower bound on M makes it strictly positive before division. Real-part
contraction yields the claimed lower bound on the actual coefficient.
The real-to-natural ceiling and all-positive-base power comparisons are
proof obligations, rather than sampled checks at N or larger indices.

For finitely many residue classes, first group all equal-growth contributions
exactly, prove these bounds with `A>0` and `δ>0` in each nonexceptional class,
and take the finite maximum of their cutoffs. Exceptional classes still need
the preceding exact zero or alternative lower-bound theorem. A cancelled main
term, `A=0`, or `δ=0` cannot use this separated-scale branch. Other growth scales
remain covered by the general whole-tail statement. Reality and integrality
remain separate requirements; this argument provides no integer witness.

*Needs:* the independently proved actual expansion, real grouped main term,
uniform constants and error bounds; real log/exp/power inequalities, natural
ceilings and finite residue-class case splits. This quantitative deduction is owned here and consumes the independently
proved actual-function expansion and effective constants stated above.
Finite coefficient data alone do not supply its infinite-tail hypotheses.


#### Effective weight-zero Bessel and denominator-tail branch

This is a sufficient quantitative branch of the same whole-tail target. Fix
one actual component and its positive actual frequency `t=n−Δ>0`. A qualified
exact coefficient-expansion supplier must prove, for this same function,

```
c(n)=2π ∑j p_j sqrt(u_j/t) ∑c≥1 K_j(c,n)/c · I₁(4π sqrt(t u_j)/c),
```

with a nonempty finite polar set, `u_j>0`. Supply uniform bounds
`|K_j(c,n)|≤C_j c^(1−ε_j)` for every admitted n and `c≥2`, where
`C_j≥0`, `ε_j>0`, and `|K_j(1,n)|≤D_j`, `D_j≥0`.
These are independent hypotheses. Manschot–Moore, *A Modern Fareytail*,
arXiv:0712.0573v2, is a proposed source whose exact Appendix (A.3)–(A.5)
normalization, weight-zero hypotheses and multiplier restrictions remain
unverified against the original pages here. The displayed coefficient
identity and required Kloosterman bound are independently qualified supplier
inputs; this citation does not discharge them. Neither a formal
regularized series nor fixed-n convergence proves the displayed identity
for the selected actual function. The dual cusp obstruction and invariant
constant normalization remain separate inputs; this positive-frequency
branch does not determine the coefficient at zero.

Here `I₁(x)` means the existing `Real.besselI 1 x` from
`TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`. Consume
`Real.hasSum_besselI_natCast` at n=1 for its complete power series and
`Real.besselI_pos` at ν=1,x>0 for positivity. The existing
`Real.integral_exp_mul_cos_mul_cos` gives its circle-integral normalization;
no modified Bessel function or those supplier proofs are redefined here.
For `x>0`, derive the weighted semicircle integral and remaining bounds

```
I₁(x)=(x/π) ∫₋₁¹ exp(xs) sqrt(1−s²) ds,
0≤I₁(x)≤(x/2) exp(x),
x≥1 → I₁(x)≥exp(x−1)/(2π sqrt(2x)).
```

The upper bound uses the semicircle integral `π/2`. For the lower bound,
integrate only over `[1−1/x,1−1/(2x)]`: its length is `1/(2x)`,
`sqrt(1−s²)≥1/sqrt(2x)` and `exp(xs)≥exp(x−1)`.
The weighted integral follows from the native circle integral by symmetry,
integration by parts and the substitution s=cosθ. An alternative comparison
uses the existing Bessel power series and the moments
`∫₋₁¹ s^(2k) sqrt(1−s²) ds=π(2k)!/(2·4^k k!(k+1)!)`.
The weighted substitution/integration-by-parts, moment calculation and
integral/sum interchange are consumer targets; the Bessel series and
positivity are existing suppliers.

For `x_j=4π sqrt(tu_j)`, the complete `c≥2` remainder is absolutely bounded by

```
∑c≥2 |K_j(c,n)|/c · I₁(x_j/c)
 ≤ C_j x_j exp(x_j/2)/(2ε_j),
```

using `∑c≥2 c^(−1−ε_j)≤1/ε_j`. After multiplying by the original
prefactor its contribution is at most
`4π² |p_j| C_j u_j/ε_j · exp(2π sqrt(u_j) sqrt(t))`.
Absolute convergence of this series does not independently identify it
with the actual coefficient.

Put `U=max_j u_j`. In each admitted index class, first prove that
`H(n)=∑{j:u_j=U} p_j K_j(1,n)` is real and `H(n)≥h>0`.
Require actual coefficient reality independently. The grouped real main
`M(n)=2π H(n) sqrt(U/t) I₁(4π sqrt(tU))` then satisfies

```
M(n)≥A t^(−3/4) exp(a sqrt(t)),
A=h U^(1/4)/(exp(1) sqrt(8π)),  a=4π sqrt(U),
```

for `t≥1/(16π²U)`. Every lower polar `c=1` contribution has norm at most
`4π² |p_j| D_j u_j exp(4π sqrt(u_j) sqrt(t))`.
Take b to be the maximum of `2π sqrt(U)` and all `4π sqrt(u_j)` with
`u_j<U`; thus `b<a`, including when there are no lower polar terms. With

```
B=4π²(∑{j:u_j<U} |p_j|D_j u_j + ∑j |p_j|C_j u_j/ε_j),
```

the full remainder obeys `|c(n)−(M(n):ℂ)|≤B exp(b sqrt(t))`.
This supplies the preceding separated-scale inputs with `p=−3/4,q=0`;
it does not assume them as unexplained asymptotics.

The same real-variable comparison proves domination for every shifted
frequency `t≥T`, where, for `B>0`, `δ=a−b`, `L=max(log(B/A),0)`,

```
T=max(1,1/(16π²U),(3/δ)^4,(2(L+log(2))/δ)^2).
```

Hence every admitted integer `n≥max(0,ceil(Δ+T))` has
`Re(c(n))≥M(n)/2>0`. Treat `B=0` without `log(0)`.
For an entirely rational cutoff certificate, supply exact rational bounds
`0<A₀≤A`, `B≤B₀`, `0<δ₀≤δ`, `0<U₀≤U`, `Δ≤Δ₀`.
Set `L₀=max(B₀/A₀,1)` and
`T₀=max(1,1/(144U₀),(3/δ₀)^4,(2(L₀+1)/δ₀)^2)`.
Using `log(x)≤x−1`, `log(2)≤1` and `π≥3`, prove `T≤T₀` when `B>0`;
`max(0,ceil(Δ₀+T₀))` is then an exact rationally computable natural cutoff.
For `B=0` the same bound is sufficient without evaluating a logarithm.
These rational inequalities require exact witnesses, not floating-point rounding.
Keep the finite-prefix, support and zero-frequency identities, exact
coverage of the index classes and cancelled-main exceptions from the
general statement. A vanished grouped main still needs an exact zero
or next-scale theorem. No all-index integrality conclusion follows.

*Needs:* a qualified same-function expansion, uniform Kloosterman bounds,
real grouped-main identities and positive lower bounds, actual coefficient
reality; the named `Real.besselI`, `Real.hasSum_besselI_natCast`,
`Real.besselI_pos` and `Real.integral_exp_mul_cos_mul_cos` suppliers in
`TauCeti/Analysis/SpecialFunctions/Bessel/I.lean`; weighted semicircle
integral/moments, infinite-sum comparison, real powers and
ceilings, and full index-class coverage. This quantitative deduction is
owned here; it is not attributed as a general effective-tail theorem of
Manschot–Moore. General multipliers and other growth scales retain their
independent obligations.


#### Weight-zero zeta split with a linear denominator bound

An alternative sufficient branch avoids requiring a pointwise sublinear
Kloosterman bound at every denominator. Keep the same actual positive
frequency `t=n−Δ`, finite polar data and exact coefficient identity from the
preceding branch, interpreted as an increasing-denominator limit. Supply
the actual convergent limits

```
Z_j(n)=limL→∞ ∑1≤c≤L K_j(c,n)/c²,
|Z_j(n)|≤Z₀,j(1+t)  for every admitted t≥1,
|K_j(c,n)|≤C_j c  (c≥2),  |K_j(1,n)|≤D_j,
```

with nonnegative uniform constants. Meromorphic continuation named `Z_j`
is insufficient without its equality to this particular ordinary limit.
For the full modular group and a unitary multiplier, the linear bound has
the elementary counting input: at most `φ(c)≤c` double-coset terms, with
each matrix-entry norm at most one. Other groups require their own exact
count and constants.

Whalen, *Vector-Valued Rademacher Sums and Automorphic Integrals*,
arXiv:1406.0571v2, is a proposed source whose original statement and
claimed convergence/zeta estimates have not been independently verified
here. This branch requires the ordinary-limit and effective-bound suppliers
above as independent hypotheses; that citation does not discharge them.
Keep the intended normal finite-image unitary multiplier, diagonal
translations, exact width and fixed polar-frequency conventions explicit
in any proposed supplier, and check them against the actual original before
using it. In particular, no certified `Z₀,j` is supplied here.
Any local-uniform construction still requires an independent proof that
the selected function equals the resulting automorphic integral: shadow,
strict physical polar data, other cusps and invariant constants must be
matched through the independently owned actual-function interfaces.
This branch does not supply a general complex-T or nonunitary producer.

Set `R₁(x)=Real.besselI 1 x−x/2`. Its nonnegativity follows from the
native n=1 Bessel series after removing its first term. Prove the remaining
upper bound `R₁(x)≤x³ exp(x)/16` for `x>0`. In the Bessel integral, the constant
term gives `x/2` and the linear term integrates to zero. The remainder
inequality `|exp(xs)−1−xs|≤x²s² exp(x)/2` on `−1≤s≤1`, together with
the moment `∫₋₁¹ s² sqrt(1−s²) ds=π/8`, gives the displayed bound.

Split each **finite** denominator sum into the linear term and R₁ before
passing to its limit. The entire `c≥2` contribution is then

```
4π² p_j u_j (Z_j(n)−K_j(1,n))
 + 2π p_j sqrt(u_j/t) ∑c≥2 K_j(c,n)/c · R₁(4π sqrt(tu_j)/c).
```

Subtracting `K_j(1,n)` is necessary because the full c=1 Bessel term is
retained separately in the main/lower-polar expression. The higher-degree
series is absolutely convergent. Using `∑c≥2 c^(−3)≤1/2`, its norm is at
most `4π⁴ |p_j| C_j t u_j² exp(2π sqrt(u_j) sqrt(t))`.
For `t≥1` the linear zeta term has norm at most
`4π² |p_j|u_j(2Z₀,j+D_j)t`. No rearrangement of the full conditionally
convergent denominator sum is used.

Retain the same positive grouped main, actual coefficient reality,
`U,A,a,b` and main-validity condition from the preceding Bessel branch.
The full remainder now satisfies `|c(n)−(M(n):ℂ)|≤B t exp(b sqrt(t))`, with

```
B=4π² ∑j |p_j|u_j(2Z₀,j+D_j)
 +4π⁴ ∑j |p_j|C_j u_j²
 +4π² ∑{j:u_j<U} |p_j|D_j u_j.
```

Thus the separated-scale comparison applies with `p=−3/4,q=1`, giving
`r=7/4`. Replace `(3/δ)^4` by `(7/δ)^4` in T, and `(3/δ₀)^4` by
`(7/δ₀)^4` in its rational certificate T₀; all other threshold entries
are unchanged. The resulting exact ceiling controls **every** admitted
integer `n≥max(0,ceil(Δ+T))`. Handle `B=0` without `log(0)`.

If the zeta bound is stated in the integer label n instead, transport it
using `1+n≤(2+|Δ|)t` for `n≥0,t≥1`, and replace `2Z₀,j` by
`(2+|Δ|)Z₀,j`. Do not silently identify n with its actual frequency.
Keep exact class coverage, finite-prefix/support/zero-frequency identities,
cancelled-main zero or next-scale providers and independent integrality.

*Needs:* the same actual coefficient identity and convergent zeta limits;
effective all-index Z₀ bounds, exact linear-count constants and phases;
the same native `Real.besselI`/`Real.hasSum_besselI_natCast`/
`Real.besselI_pos`/`Real.integral_exp_mul_cos_mul_cos` suppliers; the owned
Bessel remainder/moment bounds, finite-sum splitting and limit transport;
the preceding main-term, real-power/ceiling and rational-witness suppliers.
This quantitative deduction is owned here; implicit asymptotic constants
do not supply its exact effective witnesses.

### 4.8 Finite filters and coverage remain one-way

If a genuine actual object has the all-degree predicates above, any tested
finite coefficient subset necessarily satisfies the corresponding checks.
A proved enclosure disjoint from all allowed coefficient values contradicts
the required coefficient predicate. An interval containing one integer identifies it only with
independently known integrality; it cannot prove integrality itself.

The downstream candidate-superset theorem of FiniteLinearConstraintCertificates
§4.6 may therefore retain every admissible object's
independently integral key while excluding candidates with a rigorously failed
finite necessary condition. A survivor need not have an actual realization,
all-degree coefficient positivity, a multiplicity decomposition, convergence
or modularity. Finitely many coefficient checks do not turn that superset into
an existence/classification theorem. A finite empty candidate superset may
exclude all actual objects only after the complete forward no-loss theorem.

**Controls.** For every fixed cutoff N, `1-X^(N+1)` has the same coefficients
through N as 1 but a negative later coefficient. `1+X^(N+1)/2` has the same
prefix and a nonintegral later coefficient. `1/(1+X)` separates integrality
from positivity. With all b_m=0, the Euler product is 1 and higher coefficients
are zero. A formal positive Euler series with no analytic realization proof
does not establish modular-function membership.

*Needs:* §§4.1–4.2; §§3.3,3.5 only when their proved enclosures supply a
necessary finite condition; independently known integrality for integer
identification; the separately established actual-object forward key map.

### 4.9 Ownership, sources and DAG

The coefficient proof routes above are elementary formal identities/induction,
explicitly derived here. Public QSeriesPartitionsAndMockModularForms §§1.4,3.5 already records the positive-tail
formal product and ordinary partition-series inverse, with qualified Pak2002
and its native `Nat.Partition.genFun`/`hasProd_genFun` suppliers. The independent-color series is constructed by native `Nat.Partition.genFun`
with its `hasProd_genFun` theorem as specified in §4.3; the bounded colored-factor
adapter then consumes finite convolution/counting and scalar-change contracts; no additional primary-paper
all-degree theorem is claimed. Generic products and analytic realization
remain with their existing owners. PrincipalPartsOfVectorValuedModularForms reconstruction
and exact monic equations provide actual functions only under their distinct
proof obligations; they do not imply arbitrary coefficient admissibility.

DAG: native formal series + qualified existing product/recurrence inputs ->
all-degree coefficient witnesses; those witnesses + exact analytic realization
-> actual fixed-gauge coefficient predicates. Certified seed membership +
natural m + exact sum identity -> multiplicity/forward admissibility.
Independently admissible actual objects -> necessary finite filters -> existing
no-loss candidate coverage. No edge goes from a finite survivor, guessed
multiplicity, indicial root or formal coefficient sequence to actual existence.

The ordinary-module instance in §4.2 uses the mathematical carriers of
VertexOperatorAlgebrasAndTensorCategories §1.1 and its graded-trace
normalization in §§5.1–5.2. Any sufficient C₂/generation theorem for the
explicit growth premise remains owned by that roadmap's Layers 4–5. The
external maintained source is provenance only; it defines no additional
carrier or supplier inside this consumer.

The level-one scalar specializations of §4.6 are commentary on the existing
scalar and ComputationalNumberTheory §§3.1, 3.3a lattice/pivot theorems, under
independently supplied exact discriminant clearing, Laurent and gauge transport.
They use existing scalar carriers and do not require a new VVMF carrier.
They are not separate scalar headline targets in `Suggested.lean`; the
holomorphic lattice and basis remain owned by ComputationalNumberTheory.

The two formal headline specifications in `Suggested.lean` are
`natural_coefficients_of_positive_geometric_denominator` and
`natural_coefficients_of_colored_euler_product`. The integral unit-denominator
fact is consumed from Mathlib. Further interfaces are the exact formal-to-actual
coefficient transport, admissibility of an exact natural seed sum, and the
necessity of finite filters for all-degree admissibility; these remain prose
specifications with the actual-carrier inputs stated above. Proof
obligations include every all-index induction step, exact scalar casts,
product stabilization/counting, convergence and actual-function equality,
plus strict positivity or decomposition uniqueness wherever requested.


## Dependency DAG and ownership

`QSeriesPartitionsAndMockModularForms §§8.1, 8.4a carrier/expansion + VectorValuedModularFunctions specialization → Layer 1`.

`Layer 1 + SamplingAndDiscreteFourierAnalysis finite identities → Layer 2`.

`Layer 2 + native Tau Ceti approximate-inverse theorem + CertifiedFourierApproximation §3.2 → Layer 3`.
The real-coordinate variant additionally consumes IntervalArithmeticAndVerifiedEnclosures §5.1 and CertifiedFourierApproximation §3.1.

Within Layer 3, §3.4 builds entry enclosures and verified minor bounds, which
can supply the hypotheses of §3.1; then `§3.1 → §3.2 → §3.3`. Section 3.4
uses the selected-matrix definitions, not the invertibility hypotheses or
injectivity/enclosure conclusions of §§3.1–3.3, so there is no reverse proof edge.

The affine transport §3.5 uses the exact key/free embedding of VectorValuedModularFunctions §2.2, plus the original analytic and minor hypotheses. It supplies actual-object error inputs to FiniteLinearConstraintCertificates; it has no reverse dependency on a parameter box. Layer 4 consumes exact formal/analytic identities and all-index algebraic proofs, not finite candidate survival. Its scalar §4.6 commentary consumes ComputationalNumberTheory §§3.1, 3.3a → holomorphic integral lattice/pivot criterion → independently qualified discriminant and signed-gauge transport. There is no reverse dependency on FiniteLinearConstraintCertificates.

The optional ordinary-module coefficient instance has the forward edge
`VertexOperatorAlgebrasAndTensorCategories §1.1/§5.1 trace + (explicit growth
inputs, or the explicit dimension comparison and §4.2's independent all-index
counting bound) → §4.2 radius majorants and same-object coefficient transport`.
It is not an input to Layers 1–3 or a new module-theoretic growth theorem in
this roadmap. The counting bound is owned here; a convergence adapter in
VertexOperatorAlgebrasAndTensorCategories may take it as an independent
arithmetic premise; it does not consume this roadmap. No reverse edge to the VOA finite-generation theory or to finite
candidate enumeration is introduced.

PrincipalPartsOfVectorValuedModularForms supplies existence or dimension lower bounds only under its independently established hypotheses. It is not a prerequisite for this injectivity theorem. FiniteLinearConstraintCertificates is a downstream consumer of proved outward coefficient constraints and an independently bounded domain; a collocation certificate alone does not establish boundedness of a relaxed polyhedron. Generic DFT, geometric estimates, matrix inversion, integer enumeration and modular-group representations retain their existing owners.

Planned modules under `TauCeti/NumberTheory/ModularForms/CertifiedComputation/` are `AffineCoefficients.lean` for §3.5, depending on the existing norm/collocation/minor stages and exact key transport, and `CoefficientAdmissibility.lean` for Layer 4, depending on formal-series suppliers and exact analytic realization. Neither depends on finite candidate enumeration or survivor existence. These are proposed files, not existing native APIs.

## Mathematical interface prototypes

| Proposed interface | Exact input and conclusion |
| --- | --- |
| horocycle bound from retained | Exact automorphy, fixed pole bounds, σδ<1 → M₀≤B‖u‖ |
| collocation residual bound | Convergent full shifted series and exact S law → Lu=E with uniform ηM₀ bound |
| free coefficients injective | Actual minor inverse bound and κ<1 → injectivity and dimension upper bound |
| dependent coefficients enclosed | Same data and an existing F → explicit enclosure relative to its free coefficients |
| actual coefficients affinely enclosed | Exact u_P=Gp+g₀, actual admissible F, full-series and minor bounds → rational center C_n p+c_n and error δ_n+Σ e_nj p_j, uniformly without a box |
| actual coefficients of formal realization | Exact normally convergent realization identity in a fixed gauge → equality at every coefficient |
| all degree coefficient witnesses | Qualified Euler-product or all-index recurrence data → the separately stated integral/natural/strict predicates |
| admissibility of exact natural seed sum | Exact natural multiplicities, certified seed membership and coefficient witnesses, same-grid sum identity → forward coefficient admissibility; additional predicates require their own witnesses |

These are prose mathematical interfaces. The two Layer 4 formal headlines
are stated in `Suggested.lean` with `sorry` placeholders. Scalar §4.6
is commentary on existing scalar/lattice theorems with the stated transport
hypotheses, not additional native headlines. The vector-valued actual-function
headlines require the imported vector-valued modular-function carrier and its
shifted coefficient map; no substitute carrier is defined here.

## Sources and provenance

- J. Manschot and G. W. Moore, *A Modern Fareytail*,
  [arXiv:0712.0573v2](https://arxiv.org/abs/0712.0573v2). The exact Appendix
  (A.3)–(A.5) coefficient normalization and weight-zero/multiplier hypotheses
  remain unverified against the original pages; their proposed supplier use
  requires those checks and the independently stated exact inputs.
- D. Whalen, *Vector-Valued Rademacher Sums and Automorphic Integrals*,
  [arXiv:1406.0571v2](https://arxiv.org/abs/1406.0571v2). The original source
  and the proposed convergence/zeta supplier use are unverified here.
  Normal-multiplier hypotheses and precise width/frequency conventions
  must be checked against the actual original; effective all-index constants
  and identification of the selected function remain independent obligations.

- D. Berghaus, H. Monien and D. Radchenko, *On the computation of modular forms on noncongruence subgroups*, [arXiv:2207.13365](https://arxiv.org/abs/2207.13365), §3.1: Hejhal’s method and its numerical formulation. Fourier collocation is the terminology defined here for the finite transformation-law equations. The paper explicitly warns that choosing truncation from asymptotic estimates at machine precision is non-rigorous; Remark 3.2 calls a second-height check heuristic. The uniform inequalities above are explicit proof targets derived from automorphy and Fourier extraction, not asserted as that paper's certified theorem. Its PSL₂ conventions do not replace the SL₂ representation assumed here.
- T. Magnusson and M. Raum, *On the Computation of General Vector-valued Modular Forms*, [arXiv:2202.06676](https://arxiv.org/abs/2202.06676): a separate algebraic computation route for weight at least two and congruence-kernel representations. Those hypotheses and that algorithm do not supply this analytic collocation certificate or arbitrary finite-image membership.
- Ordinary-module carriers and graded traces: VertexOperatorAlgebrasAndTensorCategories
  [§1.1 and §§5.1–5.2](https://github.com/TauCetiProject/TauCetiRoadmap/blob/main/TauCetiRoadmap/VertexOperatorAlgebrasAndTensorCategories/README.md).
  This is the specification and owner for §4.2's module/weight-space/trace
  inputs; growth from C₂ or finite generation belongs to its Layers 4–5.
- Secondary proof provenance for that instance:
  [jcguu95/Lean_VOA, maintained source](https://github.com/jcguu95/Lean_VOA/tree/72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1/VOA/Maintained),
  at commit 72b113f91d3cf4a9e9ea24ea5ab9a711db2a36a1.
  Relevant files are Characters/Modules/Character.lean,
  Characters/Modularity/ConvergenceBridge.lean, BuhlSpanningC2.lean,
  LowestWeightExistence.lean and LiFiltration.lean, and
  Foundations/Dependencies/Huang/BuhlSpanningMain.lean.
  The quantitative growth route above uses GrowthBound.lean's
  `VOA.pcountLe_mul_pow_le`, `VOA.finrank_weight_le_of_pbw` and
  `VOA.subexponentialCoeffs_of_pbw`, followed by ConvergenceBridge.lean's
  `VOA.qSummable_gradedDim`. BuhlSpanningC2.lean's
  `VOA.subexponentialCoeffs_of_C2Cofinite` retains its conformal-weight,
  finite homogeneous bottom-family and `LWGenerated` premises;
  `VOA.subexponentialCoeffs_adjoint_of_C2Cofinite` retains the nonzero vacuum.
  `qEvalAt` is defined using a total `tsum`; its definition alone is not a
  convergence proof. Use the summability theorem to obtain the complete
  HasSum and then the exact exponent/weight-piece comparison of §4.2.
  These files are proof material to adapt to the canonical destination
  carriers, not a third pinned library or definitions for this roadmap.
  File stems do not designate theorem namespaces. Source lowest-weight
  packaging and generation predicates require explicit comparison with
  ordinary-module irreducibility; no such comparison is assumed here.
  Preserve Fedor K. Popov's authorship and Apache 2.0 terms when adapting code.
- Public textbooks and the named roadmap supplier contracts provide the complex analysis, Fourier identities and finite linear algebra consumed above.
- Exact entry-enclosure suppliers: Mathlib
  [complex exponential](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Analysis/Complex/Exponential.lean),
  `Complex.exp_bound'` (the radius/order condition and rational remainder of §3.4);
  [π bounds](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Analysis/Real/Pi/Bounds.lean),
  `Real.pi_gt_d20`, `Real.pi_lt_d20`; and
  [matrix norms](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Analysis/Matrix/Normed.lean),
  `Matrix.linfty_opNorm_def`, `linfty_opNorm_mulVec`.
  IntervalArithmeticAndVerifiedEnclosures §§1.1, 2.1–2.2 and 4.1–4.2 supply
  exact/rounded real expression inclusions; FloatingPointArithmetic §§1.1,
  2.1 supply formats and directed roundings, not an automatically certified
  transcendental-function evaluator. The target here is their finite
  collocation-expression transport.

- Exact finite-prefix/tail interfaces:
  [Mathlib Topology/Algebra/InfiniteSum/NatInt.lean](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/Topology/Algebra/InfiniteSum/NatInt.lean):
  `HasSum.sum_range_add`, `summable_nat_add_iff` and
  `Summable.sum_add_tsum_nat_add` are the additive declarations generated
  from the corresponding product statements. The actual complex summability
  and nonzero exponential hypotheses remain in §4.2's evaluation-start adapter.

- Native formal-series interfaces:
  `PowerSeries.isUnit_iff_constantCoeff`, `PowerSeries.coeff_invOfUnit` in
  [PowerSeries/Inverse.lean](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/RingTheory/PowerSeries/Inverse.lean),
  and `PowerSeries.coeff_mul`, `PowerSeries.coeff_map` in
  [PowerSeries/Basic.lean](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/RingTheory/PowerSeries/Basic.lean).
- Native ordinary-partition control: the `a=1` specialization of
  `Nat.Partition.partCountGenFun_mul_formalQPochhammerTail` and its formal
  inverse companion in
  [Partition/WeightedGenFun.lean](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Combinatorics/Enumerative/Partition/WeightedGenFun.lean).
- Native complex matrix residual interface:
  `Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le` in
  [Matrix/ApproximateInverse.lean](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Matrix/ApproximateInverse.lean).


Scope and contributors: Jin-Cheng Guu; the original Sol 6.1-assisted roadmap
work; Codex; and the public mathematical sources cited above.
