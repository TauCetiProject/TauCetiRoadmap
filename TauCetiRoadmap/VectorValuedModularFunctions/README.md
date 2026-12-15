# Roadmap: finite-dimensional vector-valued modular functions

**Summary.** This roadmap supplies integral-weight specializations and comparison tools for holomorphic vector-valued functions on the upper half-plane. It reuses the automorphic spaces of QSeriesPartitionsAndMockModularForms §8.1 and their cusp expansions in §8.4a. The targets include central compatibility on the actual value subspace, invariant Hermitian transport, representation-dependent coefficient bounds and lower-weight vanishing, fixed-basis nonnegative-coefficient rigidity, uniqueness from augmented principal parts in unitary weight zero, and reduction to scalar finite-coefficient comparison when a congruence kernel is independently known.

## Conventions

Let `V` be any finite-dimensional complex vector space, including the zero space. Let `Γ ≤ SL₂(ℤ)` have finite index, `ρ : Γ → GL(V)` be a representation, and `k ∈ ℤ`. The equation is

`F(γτ) = (cτ+d)^k ρ(γ)F(τ)`.

The weight-only cusp slash at `δ ∈ SL₂(ℤ)` is `(cδτ+dδ)^(-k) F(δτ)`. Its representation is transported to `δ⁻¹Γδ`; it never evaluates `ρ(δ)` unless ρ extends to that element. A cusp width `w > 0` is a strict width, so the transported group contains `T^w`. Put `q_w = exp(2πiτ/w)`.

## Layer 1: local integral-weight specialization

### 1.1 Holomorphic specialization and scalar agreement

Use the holomorphic exponential-growth subspace of QSeriesPartitionsAndMockModularForms §8.1 with the displayed integral slash. Require a uniform exponential bound on a cusp period at every cusp. Its finite principal parts use QSeriesPartitionsAndMockModularForms §8.4a. For the trivial one-dimensional representation identify it with `TauCeti.IsWeakForm Γ k`; imposing boundedness at every cusp identifies the native `ModularForm Γ k`, and vanishing gives the native cusp space.

The specialization must preserve equality of functions, sums, scalar multiplication, subgroup restriction, and intertwiners. An intertwiner `P : V →ₗ[ℂ] W` satisfies `P ρ(γ) = σ(γ) P` and sends F to `P ∘ F`; it need not be invertible. An invertible P gives change of basis and transports every cusp condition.

*Needs:* QSeriesPartitionsAndMockModularForms §8.1; TauCeti `IsWeakForm`, `isWeakForm_iff_meromorphicAt_cuspFunction`, `exists_modularForm_coe_eq_iff` in `NumberTheory/ModularForms/WeakForm.lean`.

**Checks.** Zero qualifies in every dimension and weight. Trivial representation, weight zero and `F=1` is holomorphic and not cuspidal. `Δ⁻¹` is a scalar weak form of weight -12, not bounded at infinity.

### 1.2 Central compatibility on the value span

If `-I ∈ Γ`, the equation implies `ρ(-I) F(τ) = (-1)^k F(τ)` for every τ. Let `U` be the complex span of all values of F. Prove U is ρ-stable and `ρ(-I)|_U = (-1)^k id_U`. Do not require F to span V. If ρ(-I) is scalar with the wrong sign, F is zero; if it has a compatible summand, a nonzero form can take values in that summand.

*Needs:* §1.1; finite-dimensional linear algebra.

**Checks.** `F=(1,0)` of weight zero for `ρ=1⊕σ` may have a one-dimensional value span. A nonzero weight-one form needs central sign -1 on its value span. Zero remains valid even if the central equation has no nonzero solutions.

### 1.3 Invariant Hermitian forms and stable subspaces

Supply a positive-definite Hermitian form H on V with `H(ρ(γ)v,ρ(γ)u)=H(v,u)` for every γ. Such data are an assumption for a general representation. If the image of ρ is finite, consume `ContRepresentation.exists_isUnitary_congr_of_finite`, `ContRepresentation.inner_gramOperator_eq_inv_mul_sum` and the invariant positive Gram operator from `ContRepresentation.isUnitarizable` for the finite image group. Choose a fixed inner-product model and discrete topology on that finite group; establish the representation/continuity dictionary and pull the resulting invariant form back along Γ→ρ(Γ). The native finite average is not a new construction target here.

For a ρ-stable U, restrict H to U and prove its orthogonal complement is stable. Orthogonal projection to U is an intertwiner. For an isomorphism P transport H by `H'(x,y)=H(P⁻¹x,P⁻¹y)`; invariance and positivity are preserved. Quotient transport uses the canonical identification `V/U ≅ U^⊥`. Distinguish conjugate and dual representations: the identification supplied by H is conjugate-linear on V, or complex-linear from the conjugate space to the dual.

*Needs:* §1.1; native `RepresentationTheory/Compact/Finite.lean` and `Compact/Unitarizable.lean` for the named finite-group theorems; finite-image representation/continuous-model and pullback adapters; finite-dimensional Hermitian algebra.

**Checks.** Trivial representation admits every positive-definite H. The matrix `diag(2,1/2)` cannot preserve a positive-definite H, because it has an eigenvalue of modulus 2. Finite-image averaging works even if the initial H is not invariant.

### 1.4 Explicit weighted-norm certificates in compatible coordinates

The Hermitian form needed for a weight-k family may be supplied directly on
a fixed stable compatible subspace U containing all its values; an unused
ambient summand need not be unitary. In weight zero the canonical choice is
`U=ker(ρ(-I)-I)` when `-I∈Γ`; otherwise take `U=V`. Supply its exact inclusion J, restricted representation and
chosen coordinates. If an ambient H is available, `H_U=J* H J`; otherwise
supply invariant positive-definite H_U itself. Here * denotes conjugate transpose.
No form is required to span U, and J need not be square.

In nonzero dimension d, independently certify Hermitian quadratic-form bounds
`0<m≤M`, `mI≤H_U≤MI`. With `‖x‖_H=sqrt(x*H_U x)`, prove

`sqrt(m)‖x‖∞≤‖x‖_H≤sqrt(Md)‖x‖∞`.

This follows from Euclidean/infinity comparison and the stated quadratic-form
inequalities. The same constants transport pointwise and supremum estimates.
There is no substitution of H_U by I or use of a nominal eigenvalue estimate.
Rational weakened constants need their own positive-denominator checks.

For an invertible coordinate change P, transport H_U to
`H'=(P⁻¹)*H_U P⁻¹`; then

`sqrt(m)/‖P‖∞ · ‖x'‖∞≤‖x'‖_H'≤sqrt(Md)‖P⁻¹‖∞ · ‖x'‖∞`.

Use actual complex induced row-sum norms and separately checked bounds.
For a rectangular inclusion, either certify the bounds on J*H J directly or
supply `ell‖x‖₂≤‖Jx‖₂≤L‖x‖₂`, giving m_U=m ell² and M_U=M L².
An inverse of an ambient rectangular inclusion is not introduced. Dimension
zero has only the zero vector and all norms vanish. Callers who pass to real
coordinates may use CertifiedFourierApproximation §3.1's explicit comparison
constants; realification is an optional consumer and is not an input here.

*Needs:* §§1.2–1.3; exact stable-subspace/basis transport; native Hermitian
quadratic forms, adjoints and finite-dimensional norm comparison. The bounds
and exact representation/inclusion data are certificate inputs.

**Checks.** With H=diag(1,9), P=diag(1,3) gives H'=I; replacing H by I
before transport changes the estimates. A nonunitary odd ambient summand
does not invalidate a supplied invariant H_U on the even subspace. A singular
H_U cannot furnish m>0 or the inverse norm comparison.

### 1.5 Representation-dependent coefficient growth and lower weights

For Γ=SL₂(ℤ), fix one finite-dimensional representation ρ. Prove that
there exists A_ρ≥0, depending only on ρ, such that for every integer weight
k and actual holomorphic form F with complete rational entire expansions,
the coefficients are `O(n^(k+2A_ρ))`. Use the full expansion dictionary of
§3.3 without its coefficient-nonnegativity hypothesis. If every constant coefficient
vanishes, prove the stronger `O(n^(k/2+A_ρ))` bound. Also prove `F=0` when
`k<−2A_ρ`. Supply all-degree versions with `(1+n)` and an enlarged constant,
retaining n=0. These are the integral-weight specializations of the
Knopp–Mason (2003) coefficient theorem and Lemma 4.1. No coefficient positivity,
congruence kernel, independent components or ambient finite-image premise
is imposed. The polynomial bounds do not apply directly to weak forms with
a pole.

Construct the quantitative adapters on the existing carriers as follows.
For R=ρ(T), let W be the sum of the ordinary eigenspaces with root-of-unity
eigenvalues. Choose a positive Hermitian form on W making R unitary and
extend it to V. This choice depends on ρ, not F. For U the span of actual
values, full covariance makes U stable, and the supplied periods give
`R^N|U=id` for their common multiple N. Separability gives U⊆W. Only T
acts unitarily on this actual subspace; no invariant Hermitian form for the
whole representation is assumed. Supply `L≥1`, `C_-≥1` bounding ρ(S) and
ρ(−I) in this fixed Hermitian model and put `A_ρ=log L/(2 log2)`.

For `γ=[[a,b],[c,d]]`, define `μ=a²+b²+c²+d²`. Prove a decomposition into
integral T powers, one central sign and at most `1+log|c|/log2` S factors
when c≠0; c=0 has none. Use integer nearest quotients with
`|a−qc|≤|c|/2`, the new bottom entry of `S T^(−q)γ`, and induction on |c|.
The count excludes the unbounded T exponents. Deduce
`‖ρ(γ)|U‖≤C_- L μ^A_ρ`. For each left ⟨T⟩ coset, construct a representative
M by subtracting a nearest multiple of the bottom row from the top row.
The determinant identity gives `μ(M)≤(9/4)(c²+d²)`.

Use Mathlib's standard modular fundamental-domain cover. For z=x+iv in
that domain, prove `c²+d²≤2|cz+d|²`; for y=Im(Mz), retain the c=0 branch
and prove `v≤y+1/y`. Complete expansions supply bounds on the domain,
or exponential cusp decay. Consume the native compact-domain bound rather
than rebuilding its compactness argument. For `σ=k/2+A_ρ`, transport to
an all-height cusp bound `‖F(τ)‖≤C_F y^(−σ)`. In the entire case, σ≥0
gives `‖F(τ)‖≤C_F(1+y^(−2))^σ`; σ<0 instead uses v≥√3/2 and gives
`‖F(τ)‖≤C_F y^(−σ)`. Do not raise the upper bound for v to a negative
power without reversing the inequality.

Use native scalar period/q-expansion coefficient extraction in each original
component and identify its coefficients with the supplied complete sums.
For n≥1, height y=1/n gives the polynomial bounds. For σ<0, hold each n
fixed and let y→0⁺ to prove that every coefficient, including zero, vanishes;
full expansion gives F=0. Norm, basis and period comparison constants are
retained. The scalar Hecke theorems remain native, and do not supply a scalar
modular transformation law for an arbitrary component of a nonunitary ρ.

Existence of a representation-dependent metric and analytic bound is
distinct from a numerical certificate. Explicit H, L, C_-, component norms
and cusp/domain bounds make these estimates quantitative. Rank alone does
not bound these inputs or all representations and pole lifts. All coefficient
integrality and nonnegativity requirements remain separate.

*Needs:* §1.1 and value-span stability in §1.2; §1.3's native finite-group
unitarization on the finite cyclic action on W, with its exact restriction
and positive extension; integer division and SL₂ matrix algebra; Mathlib
`ModularGroup.exists_smul_mem_fd`, `three_le_four_mul_im_sq_of_mem_fd`, and
`exists_bound_fundamental_domain_of_isBigO`; native
`UpperHalfPlane.qExpansion_coeff_eq_exp_mul_fourierCoeffOn` and the exact
same-function coefficient dictionary. Full expansions are inputs as in
§3.3; its rigidity conclusion is not a prerequisite. No reverse edge from
coefficient arithmetic or a desired classification supplies them.

**Checks.** c=0, |c|=1, negative c and half-integer quotient ties retain
their actual matrix factorizations. The zero representation space has only
zero forms. Scalar E₄ and Δ give the classical polynomial exponents with
A_ρ=0; a weak form with a pole is outside the entire bound. Unused ambient
Jordan directions do not change the finite-order conclusion on U. Neither
this bound nor its constants classify the allowed representations.


## Layer 2: semisimple shifted Fourier and Laurent coordinates

### 2.1 Fixed cusp expansion

At a chosen cusp let M be the action of `T^w`. Assume M is semisimple. Choose its eigenbasis and, for each eigenvalue, its unique logarithmic exponent `r_j ∈ ℂ` with `exp(2πi r_j)` that eigenvalue and `0 ≤ Re(r_j) < 1`. A holomorphic cusp slash with uniform exponential growth has

`F_j(τ) = exp(2πi r_j τ/w) ∑_(n ≥ n₀,j) a_j(n) exp(2πi n τ/w)`.

The Laurent sum converges locally uniformly in a sufficiently high half-plane and determines the function there, then on the connected upper half-plane by analytic continuation. The integer lower bounds are componentwise and can be chosen uniformly because V is finite dimensional. The ordinary Laurent series is that of the periodic gauge `exp(-2πi r_j τ/w)F_j(τ)`. Fractional powers always mean the displayed τ-exponential; no branch of `q_w^r` is chosen on the punctured disc.

This is a specialization of QSeriesPartitionsAndMockModularForms §8.4a (Knopp–Mason §2.2, Lemma 2.1, Theorem 2.2 and Lemma 2.3 for the expansion/Jordan conventions), not a new general expansion theorem. Semisimplicity eliminates Jordan polynomials. Unitarity from §1.3 implies `r_j ∈ [0,1)` is real; without it r_j may be complex, and finite order is not inferred. Intertwiners act on coefficients in matching eigenspaces; changing width or cusp uses the explicit supplier transport, not an unqualified equality of coefficient lists.

*Needs:* §1.1; QSeriesPartitionsAndMockModularForms §8.1 local holomorphic Laurent construction and §8.4a holomorphic specialization.

**Checks.** M=i has shift 1/4. M=2 has shift `-i log(2)/(2π)` and is outside the unitary subcase. M=`[[1,1],[0,1]]` has the solution `(τ/w,1)` and is outside the semisimple statement. For M=1 the shift is zero and the coefficient at exponent zero is the ordinary constant coefficient.

### 2.2 A shared finite augmented principal key

Specialize to the full modular group, weight zero and a fixed compatible
subspace U with an invariant positive-definite Hermitian form. Choose the
translation eigenbasis on U, with real `0≤r_i<1`, and uniform lower indices
n₀,i for the actual functions in the family. These conditions need not hold
on an unused ambient summand. Define

`K={(i,n):n₀,i≤n and n+r_i≤0}`, `key(F)=(a_i(n))_((i,n)∈K)`.

This is a finite linear coordinate map. At r_i=0 it includes n=0; at r_i>0
its last index is n=-1. Thus it includes every actual nonpositive exponent,
including actual exponent zero. An arbitrary gauge's n=0 is not automatically
an actual constant. Under §3.2's unitary weight-zero hypotheses, equal keys
imply equal actual functions: their difference has no negative exponents and
is an invariant constant, and its actual-zero coefficient kills that constant.
Component functions need not be independent and the key need not be surjective.

For the exponent-dependent principal map set c_i=0 when r_i=0 and c_i=-1
otherwise, and λ_i=r_i+c_i. Its coefficients satisfy `b_i(m)=a_i(m+c_i)`.
Then m≤0 is exactly n≤c_i, the above actual-nonpositive key. Degree zero of
P_λ includes a negative actual exponent r_i-1 when r_i>0. This is an exact
reindexing to PrincipalPartsOfVectorValuedModularForms' conventions, not a
claim that this λ is bijective or that arbitrary principal data are realized.

At general weight or complex shifts, use an independently injective finite
coefficient map or a chosen bijective P_λ with its exact gauge and lower cutoff.
Unitary weight-zero uniqueness is not transferred to general weight. For a
subgroup, the negative principal parts must cover all cusp classes as in §3.2;
a full-group one-cusp argument does not replace them.

The key consists of complex coefficients. Let L be a finite parameter index
set, let p∈ℂ^L and independently supply `key(F)=C_key p+k₀`, where
`C_key:ℂ^L→ℂ^K` is a complex-linear map and k₀∈ℂ^K contains every fixed
normalization contribution. For any subset P⊆K, let
`R_P:ℂ^K→ℂ^P` be coordinate restriction. For a supplied invertible diagonal
map `D:ℂ^P→ℂ^P`, define `u_P(F)=D R_P key(F)`. Prove the exact identity

`u_P(F)=(D R_P C_key)p+D R_P k₀`.

This is finite linear algebra conditional on the actual family's displayed
key identity; key injectivity does not supply that parameterization. Additional
real or nonnegative integer restrictions on p are independent family data.
A consumer chooses D, including any height scaling, and proves its own
coefficient relations for positions outside K. Its analytic error enclosures,
minor invertibility and contraction inequalities are independent of this
identity. No reverse dependency on CertifiedModularFunctionComputation is
introduced.

**Local integer-lift and diagonal-coordinate transport.** This local paragraph consumes §2.1 at a fixed positive strict width w with complex shifts; it does not require the unitary weight-zero hypotheses of shared-key injectivity. Write `F_j(τ)=exp(2πi r_jτ/w)h_j(q_w)` for the actual cusp monodromy. Replacing r_j by r_j+m_j gives `h'_j=q_w^(-m_j)h_j` and `a'_j(n)=a_j(n+m_j)`, preserving actual exponent and every explicit cutoff, including exponent zero.

For diagonal monodromies M,M' with those exact eigenvalue exponents, a supplied constant map P with `PM=M'P` has zero entries across unequal eigenvalues. At each nonzero entry, exponential periodicity gives an integer `d_lj=r_j-s_l`. Finite summation and §2.1 coefficient uniqueness give `h'_l=Σ_j P_lj q_w^(d_lj)h_j` and `a'_l(n)=Σ_j P_lj a_j(n-d_lj)`, omitting zero entries. P need not be invertible; repeated eigenvalues may mix. This section owns the local transport theorem; no generator-extension theorem or numerical near-zero test is used.

*Needs:* §§1.2–1.4, 2.1; finite index arithmetic, complex exponential periodicity and finite-dimensional coordinate restriction/composition.

The equal-key injectivity statement alone additionally uses §§3.1–3.2. The local integer-lift transport uses §2.1 and coefficient uniqueness, and the affine projection identity uses only finite linear algebra. The scaled-coordinate analytic consumer and its minor checks belong to CertifiedModularFunctionComputation §3.5.

**Checks.** Constants 0 and 1 have identical strictly negative parts and are
separated by the actual-zero coordinate. In the trivial representation, λ=-1
puts the actual constant at gauge index +1 and P_λ misses it; a general gauge
cannot borrow the canonical key's injectivity. The zero compatible subspace
has only the zero function and an empty key. Ambient coefficient relations
do not become independent free parameters.

## Layer 3: weight-zero principal-part uniqueness

### 3.1 Holomorphic unitary weight-zero forms are constant

The native acceptance signature is `bounded_unitary_weight_zero_is_invariant_constant` in Suggested.lean, with all-cusp boundedness as its input.

Let k=0 and assume positive-definite invariant H. If F has no negative actual exponents at every cusp in the unitary expansions of §2.1, prove F is constant with value in `V^Γ`. In particular if every cusp limit is zero, F is zero.

Prove the bounded weight-zero argument locally here, using the scalar holomorphic maximum-modulus principle rather than presuming a vector or subharmonic API. The invariant continuous function `u=H(F,F)` descends to the coarse quotient. At each cusp, its unitary expansion gives a limit `H(v_c,v_c)`, with `v_c` in the fixed space of the cusp translation; positive actual exponents decay. Thus u extends continuously to the compactified quotient and attains a maximum.

If a maximum occurs in the open quotient, choose a lift τ₀ and `v=F(τ₀)`. For nonzero v the scalar holomorphic function `H(F(τ),v)` (with H linear in its first argument) has modulus at most `H(v,v)` by Cauchy–Schwarz and maximality, attaining this value at τ₀. Scalar maximum modulus makes it constant locally. Equality in Cauchy–Schwarz then gives `F=v` locally. If the maximum occurs at a cusp, use its slash and limit v. Since `Mv=v` and M is unitary, `H(F_c(τ),v)` is w-periodic, bounded and holomorphic. It descends through q_w and extends holomorphically at zero by the scalar removable-singularity theorem; its value there is `H(v,v)`. The same argument makes F constant locally in the cusp slash. At weight zero this gives constancy of the original F. Zero maximum implies F=0. Analytic continuation and the automorphy equation finish the assertion, including `v ∈ V^Γ`.

This owns the precise norm descent, cusp limit, scalar-functional extension, and Cauchy–Schwarz equality adapters. It needs neither a new subharmonic carrier nor an unverified vector maximum principle. Finite-index cusp compactness comes from the image of Γ in PSL₂(ℝ); Γ with -I absent has the same image quotient, and weight-zero central compatibility ensures the norm descent.

*Needs:* §§1.3, 2.1; FuchsianOrbifolds §§3.3–3.5 (cusp neighborhoods, q-coordinate and bounded holomorphic extension), §§4.1–4.3 (compact connected quotient and its atlas); `TauCeti.ModularGroup.isCofinite_psl2zToPSL2RRange` and `Subgroup.isCofinite_iff_isCofinite_and_finiteIndex` after exact containment/discrete-image/finite-index transport to the effective PSL₂ subgroup; scalar maximum modulus, Cauchy–Schwarz equality and holomorphic identity. Cofiniteness gives finite area, not compactness of the uncompactified quotient; the Fuchsian compactification inputs remain necessary.

**Checks.** The trivial representation has the full space of constant solutions. Nonunitary representations are excluded; no assertion that all their bounded weight-zero forms are constant is made. A constant for a representation is allowed exactly when its value is invariant under Γ.

### 3.2 Augmented principal part, including exponent zero

Define the polar part at each cusp to comprise the coefficients with actual exponent `n+r_j < 0`. In this layer r_j is real and each such list is finite. Fix one cusp and append its coefficient vector at actual exponent zero (in the M=1 eigenspace). Equality of all polar parts and of this one constant vector implies equality of two unitary weakly holomorphic weight-zero forms for the same ρ.

Proof: their difference has no negative exponent at any cusp; §3.1 makes it a Γ-invariant constant. Its exponent-zero coefficient at the chosen cusp is exactly this constant, transported by the specified cusp convention, so it is zero. For the full modular group there is one cusp class: its polar part together with exponent zero is enough. This is uniqueness, not existence or surjectivity for arbitrary principal-part data.

Gannon §3.2, equation (23) and Theorem 3.2 define exponent-dependent `P_λ`; it takes the indices `n ≤ 0` after a chosen gauge. It is not silently identified with the negative actual-exponent list used here. This distinction prevents a shift-dependent loss of constants.

*Needs:* §3.1; §2.1.

**Checks.** Constants 0 and 1 for the trivial representation have the same strictly negative part and are distinguished by exponent zero. If the trivial summand is absent, `V^Γ=0` and all-cusp polar parts alone are injective. No prescribed polar part is asserted realizable.

### 3.3 Nonnegative-coefficient rigidity without unitarity

Specialize §1.1 to Γ=SL₂(ℤ) and any integer weight k. In a fixed component
basis, supply, for every τ in the upper half-plane, the complete convergent expansions

`F_j(τ)=Σ_(n≥0)a_j(n)exp(2πi nτ/N_j)`, with `N_j≥1`.

Require every a_j(n) to be real and nonnegative, for every component and
every n. Prove that if every a_j(0)=0, then F=0. At weight zero, without
that vanishing premise, prove F is constant with value in V^ρ. These are
the integral-weight specializations of Knopp–Mason 2003 Lemma 4.2, printed
pp. 123–124. No unitarity, congruence kernel, component independence or
full-value-span premise is imposed.

For the cuspidal conclusion, complete expansions at i/y give exponential
decay as y→0⁺ after the actual S transformation; the fixed matrix and weight
factor preserve that limit. Nonnegative full sums give
`0≤F_j(iy₀)≤F_j(iy)` for `0<y<y₀`, hence vanish on the positive imaginary
axis. Holomorphic identity then gives F=0 on the whole upper half-plane.
For weight zero, prove that `(2πi)⁻¹F′` is a weight-two form for the same
representation, with coefficients `(n/N_j)a_j(n)` and zero constant terms.
Apply the cuspidal conclusion and the connected-domain constant theorem.
All derivative, complete-sum and same-representation comparisons are targets.

The fixed basis and all-degree nonnegativity are essential; arbitrary basis
changes or a finite coefficient prefix do not supply them. Entire rational
nonnegative exponents are required, so weak forms with a pole and logarithmic
expansions are outside this statement. This supplies neither integrality nor
an existence or classification theorem. Translation-period information acts
on the actual value span; no conclusion about an unused ambient summand is
needed. The supplied expansions do not require semisimplicity of an unused
ambient monodromy; §2.1 may construct them only when its own hypotheses hold.

*Needs:* §1.1; the supplied full rational entire expansions, with the
QSeriesPartitionsAndMockModularForms §8.4a coefficient dictionary wherever
its hypotheses apply; native
scalar holomorphic differentiation, coefficient uniqueness and identity
theorem; exact full-sum comparison and exponential decay. This branch is
independent of §§1.3, 3.1–3.2 and the congruence/Sturm branch.

**Checks.** A nonnegative invariant constant is allowed at weight zero.
E₄ has nonnegative coefficients and positive weight, and is not cuspidal.
The nonconstant weak weight-zero j function has a pole and does not qualify.
The empty component family gives the zero function. Positivity in another
basis is a different hypothesis.


## Layer 4: scalar finite-coefficient comparison adapter

### 4.1 Independently proved congruence kernel

Let k be any integer and independently supply `N ≥ 1` with `Γ(N) ≤ Γ` and `ρ|_Γ(N)=1`. For a fixed basis and each component of F-G, the transformation law is scalar weight k on Γ(N). Supply bounds at every cusp: at a cusp of strict width w the scalar Laurent exponents are at least `-p_c`, with `p_c ≥ 0`. Let m≥0 satisfy `m w ≥ p_c` at every cusp and `K=k+12m ≥ 0`.

Then `h_j=Δ^m(F_j-G_j)` is a native scalar modular form of weight K on Γ(N). Prove the local adapter that Δ has order w in the cusp parameter `q_w` and leading coefficient 1, using the native identity `Δ ∣[12] δ = Δ`, the first q coefficient of Δ and period-change substitution. Δ has no zeros on the upper half-plane. All-cusp bounds, not just a bound at infinity, justify its holomorphy at the cusps. Use native weak-form pole clearing and its modular-form conversion.

*Needs:* §1.1; TauCeti `IsWeakForm.mul`, `isWeakForm_discriminant_zpow`, `isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow`, `exists_modularForm_coe_eq_iff`; `ModularForm.discriminant_slash` (TauCeti MulDiscriminant), `ModularForm.discriminant_qExpansion_coeff_one` (Mathlib Discriminant, at width one), the discriminant cusp order/nonvanishing inputs, and exact period-change substitution. The coefficient-one fact alone is not an arbitrary-width order theorem.

### 4.2 Finite test with an explicit width

The native acceptance signature is `compare_via_scalar_sturm` in Suggested.lean. Its hypotheses are the scalar-slash automorphy equation for ρ, component holomorphy, all-cusp exponential growth, independently proved kernel containment, and all-cusp boundedness of `Δ^m(F-G)`. The kernel condition derives the native component weak-form predicates; they are not redundant extra assumptions.

Put `I=[SL₂(ℤ):Γ(N)]`, let w∞ be its strict width at infinity, and set `B=(K I).toNat/12` (a natural number; for K≥0 this is floor(K I/12)). Here w∞=N by `CongruenceSubgroup.strictWidthInfty_Gamma` in `Mathlib/NumberTheory/ModularForms/Cusps.lean`, for the image of Γ(N) in GL₂(ℝ) used by Sturm. The native lemma identifies the actual strict width; a period N alone does not identify a subgroup's smallest strict width. If every coefficient of every h_j through degree B is zero in `q_(w∞)`, the native finite-index Sturm bound gives h_j=0, hence F=G. The bound is deliberately the scalar supplier's bound in its strict-width convention; no stronger rescaled bound is presumed.

To test F-G directly, it suffices to compare each component's scalar Laurent coefficients for integer `ℓ ≤ (B:ℤ)-(m:ℤ)w∞`. All-cusp pole clearing implies the difference has zero coefficients below `-m w∞`, so the native headline requires comparison only on the finite interval `-m w∞ ≤ ℓ ≤ (B:ℤ)-(m:ℤ)w∞`. The subtraction is in ℤ, so a negative cutoff is not replaced by zero. In the product with Δ^m, every contribution to a degree ≤B uses such an ℓ, and Δ^m has order `m w∞`. Write the original strict width at infinity as w and the restricted width as `w∞=t w`, with positive integer t. Kernel containment gives `M^t=1`, hence `t r_j∈ℤ` for the real normalized shifts. The conversion is `ℓ=t(n+r_j)`: the coefficient in eigencomponent j is supported on `ℓ≡t r_j (mod t)`, with zeros in the other positions. A fixed basis is obtained by the specified finite change-of-basis matrix. These rules precede the scalar coefficient comparison.

*Needs:* §4.1; Mathlib `CongruenceSubgroup.strictWidthInfty_Gamma` in `NumberTheory/ModularForms/Cusps.lean`; `ModularForm.sturm_bound_finiteIndex_SL2Z` in TauCeti `NumberTheory/ModularForms/SturmBound.lean`; `TauCeti.UpperHalfPlane.laurentQExpansion_mul` and `laurentQExpansion_pow`, with each factor meromorphic at its cuspFunction zero at the same positive strict width; exact Laurent convolution and q-expansion comparison.

**Checks.** With k=0, trivial ρ and holomorphic cusps, m=0 and B=0, so the constant coefficient is required. An infinity-only pole bound is insufficient when another cusp has an uncleared pole. Finite image, finite order of ρ(T), or unitarity alone does not supply a congruence kernel. The Γ(N) index and strict width must be attached to the same subgroup.

## Examples

1. For trivial ρ, `F=1`, k=0, all polar coefficients vanish and the exponent-zero coefficient is 1. This tests §§1.1, 3.2 and 4.2.
2. The standard scalar form `E₄=1+240q+2160q²+…` has k=4 and trivial ρ; it specializes the native scalar carrier and coefficient comparison.
3. The multiplier of `η²` gives a nontrivial one-dimensional example at k=1: `η(τ)²=q^(1/12)∏_(n≥1)(1-q^n)²=q^(1/12)(1-2q-q²+…)`, `ρ(T)=exp(πi/6)` and `ρ(-I)=-1`. For integral weight this multiplier is a group character. It satisfies the general central compatibility and shifted expansion, although ModularFormsPartII §7.3's central-trivial specialization excludes it. Its full transformation law follows by squaring the supplied eta law. This example invokes neither weight-zero uniqueness nor an unproved congruence-kernel assertion.

## Mathematical interfaces

Suggested.lean states the bounded unitary weight-zero theorem, the native scalar-Sturm comparison, §1.5’s representation-dependent coefficient growth with its cuspidal and lower-weight clauses, and §3.3’s nonnegative cuspidal vanishing and weight-zero invariant constancy. The remaining proposed interfaces are described below in prose; their function spaces are the QSeries specialization fixed above.

| Proposed interface | Mathematical input/output |
| --- | --- |
| `representation_dependent_coefficient_growth` (§1.5) | Fixed ρ and complete actual rational entire expansions → one A_ρ for all weights/forms, the cuspidal bound and lower-weight vanishing |
| `nonneg_cuspidal_vanishes`, `nonneg_weight_zero_is_invariant_constant` (§3.3) | Complete nonnegative entire coefficients → zero if cuspidal, invariant constant at weight zero; no unitarity premise |
| central on value span | Automorphy, `-I∈Γ` → stability of U and `ρ(-I)|U=(-1)^k id` |
| weighted norm comparison | Supplied positive H_U and certified mI≤H_U≤MI → explicit infinity/Hermitian constants, in the fixed compatible coordinates |
| actual nonpositive key injective | Fixed full-group unitary weight-zero family and pole cutoff → finite augmented key injectivity, preserving actual exponent zero |
| transport invariant hermitian | Invariant positive H and invertible intertwiner P → positive invariant H' for the conjugated representation |
| augmented principal part injective | Weight zero, invariant positive H → injectivity of all-cusp polar data plus one actual-exponent-zero vector |
| `compare_via_scalar_sturm` | Kernel containment, all-cusp pole bounds, clearing m and coefficients through the explicit B → equality of F and G |

## Dependency DAG

`QSeriesPartitionsAndMockModularForms §8.1 + native scalar WeakForm → §1.1 → §1.2`.

`§1.1 + native finite-group unitarization and finite-image pullback + Hermitian algebra → §1.3 → §1.4`.

`§1.1 + QSeriesPartitionsAndMockModularForms §8.4a holomorphic specialization → §2.1`.

`§1.3 + §2.1 + FuchsianOrbifolds §§3.3–3.5, 4.1–4.3 + scalar maximum modulus → §3.1 → §3.2`.

`§1.1 + independently supplied congruence kernel + all-cusp pole bounds + native Δ/WeakForm → §4.1 → §4.2 (native Sturm/Laurent)`.

The §4 branch is independent of §3 and of unitarity. Minimal scalar differential operators and the general existence problem for vector-valued forms are owned elsewhere and are not prerequisites here. Mathlib `Derivative.normalizedDerivOfComplex`, `Derivative.serreDerivative` and `Derivative.serreDerivative_slash_equivariant` remain the scalar calculus suppliers; this roadmap does not redefine them.

The §3.3 nonnegative-coefficient branch uses §1.1, supplied full rational entire expansions and native scalar holomorphic calculus. It is independent of the Hermitian and scalar-Sturm branches and supplies no all-coefficient integrality theorem.

Section 1.5 uses value-span and finite cyclic Hermitian transport, elementary SL₂ arithmetic, native modular-domain bounds and scalar full coefficient extraction. Its supplied rational entire expansions do not require §3.3 rigidity, a congruence kernel or any coefficient admissibility conclusion.

The finite key definition uses §2.1; its weight-zero injectivity uses §3.2. Neither depends on collocation. The coordinate-projection affine identity of §2.2 is self-contained finite linear algebra: CertifiedModularFunctionComputation §3.5 owns its analytic scaled-coordinate consumer and independent minor checks. No reverse proof edge from that consumer establishes this key.

## Scope and ownership

QSeriesPartitionsAndMockModularForms owns the general finite-dimensional carrier, the metaplectic cover, general logarithmic cusp expansions and their functoriality. Here integral weight pulls back ρ to the inverse-image subgroup of that cover; its kernel acts trivially. No second automorphic carrier is introduced. ModularFormsPartII §§7.3,7.5–7.8 retains its narrower full-group specialization with `ρ(-I)=1`, semisimple `ρ(T)`, continuation spaces and minimal scalar operators. Its odd-weight vanishing conclusion belongs to that central-trivial specialization; it is not imposed on all representations here. Scalar weak forms, modular forms, Laurent series, Sturm bounds and Serre derivatives remain native suppliers.


## Exact supplier contracts

| Supplier | Contract consumed | Boundary |
| --- | --- | --- |
| QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | General carrier and holomorphic fixed-cusp expansion | Local integral specialization only; no new harmonic or metaplectic carrier |
| ModularFormsPartII §§7.3,7.5–7.8 (ownership boundary, not an input) | Central-trivial semisimple specialization and continuation interfaces | No new minimal scalar operator or existence theorem |
| FuchsianOrbifolds §§3.3–3.5, 4.1–4.3 | q-charts, bounded scalar holomorphic extension and compact quotient | Norm descent and maximum-modulus adapters are proved in §3.1 here |
| TauCeti WeakForm | Scalar weak forms, all-cusp pole clearing and modular-form conversion | No duplicate scalar carrier |
| TauCeti SturmBound | `sturm_bound_finiteIndex_SL2Z`, integer bound `(K*Γ.index).toNat/12` in strict-width q-coordinate | Finite comparison after independent kernel and all-cusp bound inputs |
| TauCeti QExpansion/Laurent | Native Laurent product and comparison with analytic q-expansion | Shift-to-scalar coordinate adapter belongs to §4.2 here |
| Native finite-group representation theory | `ContRepresentation.exists_isUnitary_congr_of_finite`, `inner_gramOperator_eq_inv_mul_sum`, `isUnitarizable` | Only finite-image pullback/model and stable-subspace/norm transport are new here |
| Mathlib Derivative (ownership boundary, not an input) | Normalized/Serre derivative and scalar slash covariance | No duplicate derivative calculus |

## References

- Terry Gannon, *The theory of vector-valued modular forms for the modular group*, [arXiv:1310.4458v1](https://arxiv.org/abs/1310.4458v1), §2 (multiplier/exponent conventions), §3.2, equation (23) and Theorem 3.2 (pp.10–11), and §3.5 (p.24, unitary boundary). Theorem 3.2 concerns exponent-dependent principal parts and does not assert that canonical exponents are always bijective. The constant warning is explicitly illustrated on p.11. Section 3.1 here gives its own bounded weight-zero argument and claims no general existence theorem from this source.
- Marvin Knopp and Geoffrey Mason, *Logarithmic vector-valued modular forms*, [arXiv:0910.3976v1](https://arxiv.org/abs/0910.3976v1), §2.2, Lemma 2.1 (p.4), Theorem 2.2 and Lemma 2.3 (p.5), and equations (12)–(13) (p.6): convergent holomorphic expansions with polynomial/logarithmic Jordan terms. Section 2.1 uses these expansion conventions (Knopp–Mason Lemma 2.1, Theorem 2.2 and Lemma 2.3); its exponential-growth cutoff remains an explicit additional input. The lower-truncated cusp condition is specified in §2.3 (p.6). Finite lower bounds in §2.1 here come from its explicit exponential-growth hypothesis and the QSeries supplier, not from unrestricted holomorphy alone.
- Marvin Knopp and Geoffrey Mason, *On vector-valued modular forms and their Fourier coefficients*, Acta Arithmetica 110.2 (2003), 117–124, [DOI](https://doi.org/10.4064/aa110-2-2), the coefficient theorem (p.118), its proof (pp.121–123), Lemma 4.1 (p.123) and Lemma 4.2 (pp. 123–124). The source uses entire rational-power expansions (pp.117–118). Sections 1.5 and 3.3 use the integral-weight, multiplier-free specializations, with the explicit SL₂ nearest-quotient and same-function adapters stated here. Neither statement supplies the separate 2004 Poincaré-series existence theorem.
- Fred Diamond and Jerry Shurman, *A First Course in Modular Forms*, GTM 228, Springer (2005), §§1.2 and 2.4, [DOI](https://doi.org/10.1007/b138781): scalar modular forms and cusp conventions, as cited by the native WeakForm supplier.
- F. Calegari, V. Dimitrov and Y. Tang, *The unbounded denominators conjecture*, JAMS 38 (2025), 627–702, [DOI](https://doi.org/10.1090/jams/1053), Definition 7.3.1 and Remark 7.3.2 (pp.688–689), for the existing narrower vector-valued specialization and induction convention.
- TauCetiRoadmap `QSeriesPartitionsAndMockModularForms` §§8.1, 8.4a; `ModularFormsPartII` §§1.1,1.4,7.3,7.5–7.8; `ModularForms` §0.2 for the eta multiplier and its squared character; `FuchsianOrbifolds` §§3.3–3.5, 4.1–4.3 for cusp compactification and local bounded extension.

The finite-group suppliers are `TauCeti/RepresentationTheory/Compact/Finite.lean`
and `TauCeti/RepresentationTheory/Compact/Unitarizable.lean`. Their unitarization
and averaging are native; the finite-image model, pullback and compatible-coordinate
transport are the adapters here.

The shared-key branch §2.2 uses §3.2 only for its injectivity conclusion.
Norm witnesses §1.4 and exact key extraction feed optional affine-enclosure
consumers; actual existence and all-degree coefficient admissibility remain
separate. Section 2.1 and finite coefficient arithmetic/exponential periodicity
feed §2.2 local gauge transport. Generator-certificate roadmaps may consume
this transport but are not prerequisites.
