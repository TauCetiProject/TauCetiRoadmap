# Roadmap: finite-dimensional vector-valued modular functions

**Summary.** This roadmap supplies integral-weight specializations and comparison tools for holomorphic vector-valued functions on the upper half-plane. It reuses the automorphic spaces of QSeriesPartitionsAndMockModularForms §8.1 and their cusp expansions in §8.4a. The new targets are central compatibility on the actual value subspace, invariant Hermitian transport, uniqueness from augmented principal parts in unitary weight zero, and reduction to scalar finite-coefficient comparison when a congruence kernel is independently known.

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

Supply a positive-definite Hermitian form H on V with `H(ρ(γ)v,ρ(γ)u)=H(v,u)` for every γ. Such data are an assumption for a general representation. If the image of ρ is finite, construct H by averaging any positive-definite Hermitian form over that finite image; the summation is finite, preserves positivity, and needs no compact-group integration theorem.

For a ρ-stable U, restrict H to U and prove its orthogonal complement is stable. Orthogonal projection to U is an intertwiner. For an isomorphism P transport H by `H'(x,y)=H(P⁻¹x,P⁻¹y)`; invariance and positivity are preserved. Quotient transport uses the canonical identification `V/U ≅ U^⊥`. Distinguish conjugate and dual representations: the identification supplied by H is conjugate-linear on V, or complex-linear from the conjugate space to the dual.

*Needs:* §1.1; native finite-dimensional inner-product and linear-map constructions.

**Checks.** Trivial representation admits every positive-definite H. The matrix `diag(2,1/2)` cannot preserve a positive-definite H, because it has an eigenvalue of modulus 2. Finite-image averaging works even if the initial H is not invariant.

## Layer 2: semisimple shifted Fourier and Laurent coordinates

### 2.1 Fixed cusp expansion

At a chosen cusp let M be the action of `T^w`. Assume M is semisimple. Choose its eigenbasis and, for each eigenvalue, its unique logarithmic exponent `r_j ∈ ℂ` with `exp(2πi r_j)` that eigenvalue and `0 ≤ Re(r_j) < 1`. A holomorphic cusp slash with uniform exponential growth has

`F_j(τ) = exp(2πi r_j τ/w) ∑_(n ≥ n₀,j) a_j(n) exp(2πi n τ/w)`.

The Laurent sum converges locally uniformly in a sufficiently high half-plane and determines the function there, then on the connected upper half-plane by analytic continuation. The integer lower bounds are componentwise and can be chosen uniformly because V is finite dimensional. The ordinary Laurent series is that of the periodic gauge `exp(-2πi r_j τ/w)F_j(τ)`. Fractional powers always mean the displayed τ-exponential; no branch of `q_w^r` is chosen on the punctured disc.

This is a specialization of QSeriesPartitionsAndMockModularForms §8.4a, not a new general expansion theorem. Semisimplicity eliminates Jordan polynomials. Unitarity from §1.3 implies `r_j ∈ [0,1)` is real; without it r_j may be complex, and finite order is not inferred. Intertwiners act on coefficients in matching eigenspaces; changing width or cusp uses the explicit supplier transport, not an unqualified equality of coefficient lists.

*Needs:* §1.1; QSeriesPartitionsAndMockModularForms §8.1 local holomorphic Laurent construction and §8.4a holomorphic specialization.

**Checks.** M=i has shift 1/4. M=2 has shift `-i log(2)/(2π)` and is outside the unitary subcase. M=`[[1,1],[0,1]]` has the solution `(τ,1)` and is outside the semisimple statement. For M=1 the shift is zero and the coefficient at exponent zero is the ordinary constant coefficient.

## Layer 3: weight-zero principal-part uniqueness

### 3.1 Holomorphic unitary weight-zero forms are constant

Let k=0 and assume positive-definite invariant H. If F has no negative actual exponents at every cusp in the unitary expansions of §2.1, prove F is constant with value in `V^Γ`. In particular if every cusp limit is zero, F is zero.

Prove the bounded weight-zero argument locally here, using the scalar holomorphic maximum-modulus principle rather than presuming a vector or subharmonic API. The invariant continuous function `u=H(F,F)` descends to the coarse quotient. At each cusp, its unitary expansion gives a limit `H(v_c,v_c)`, with `v_c` in the fixed space of the cusp translation; positive actual exponents decay. Thus u extends continuously to the compactified quotient and attains a maximum.

If a maximum occurs in the open quotient, choose a lift τ₀ and `v=F(τ₀)`. For nonzero v the scalar holomorphic function `H(F(τ),v)` (with H linear in its first argument) has modulus at most `H(v,v)` by Cauchy–Schwarz and maximality, attaining this value at τ₀. Scalar maximum modulus makes it constant locally. Equality in Cauchy–Schwarz then gives `F=v` locally. If the maximum occurs at a cusp, use its slash and limit v. Since `Mv=v` and M is unitary, `H(F_c(τ),v)` is w-periodic, bounded and holomorphic. It descends through q_w and extends holomorphically at zero by the scalar removable-singularity theorem; its value there is `H(v,v)`. The same argument makes F constant locally in the cusp slash. At weight zero this gives constancy of the original F. Zero maximum implies F=0. Analytic continuation and the automorphy equation finish the assertion, including `v ∈ V^Γ`.

This owns the precise norm descent, cusp limit, scalar-functional extension, and Cauchy–Schwarz equality adapters. It needs neither a new subharmonic carrier nor an unverified vector maximum principle. Finite-index cusp compactness comes from the image of Γ in PSL₂(ℝ); Γ with -I absent has the same image quotient, and weight-zero central compatibility ensures the norm descent.

*Needs:* §§1.3, 2.1; FuchsianOrbifolds §§3.3–3.5 (cusp neighborhoods, q-coordinate and bounded holomorphic extension), §§4.1–4.3 (compact connected quotient and its atlas); scalar maximum-modulus principle; Cauchy–Schwarz equality; holomorphic identity theorem.

**Checks.** The trivial representation has the full space of constant solutions. Nonunitary representations are excluded; no assertion that all their bounded weight-zero forms are constant is made. A constant for a representation is allowed exactly when its value is invariant under Γ.

### 3.2 Augmented principal part, including exponent zero

Define the polar part at each cusp to comprise the coefficients with actual exponent `n+r_j < 0`. In this layer r_j is real and each such list is finite. Fix one cusp and append its coefficient vector at actual exponent zero (in the M=1 eigenspace). Equality of all polar parts and of this one constant vector implies equality of two unitary weakly holomorphic weight-zero forms for the same ρ.

Proof: their difference has no negative exponent at any cusp; §3.1 makes it a Γ-invariant constant. Its exponent-zero coefficient at the chosen cusp is exactly this constant, transported by the specified cusp convention, so it is zero. For the full modular group there is one cusp class: its polar part together with exponent zero is enough. This is uniqueness, not existence or surjectivity for arbitrary principal-part data.

Gannon's exponent-dependent `P_λ` takes the indices `n ≤ 0` after a chosen gauge. It is not silently identified with the negative actual-exponent list used here. This distinction prevents a shift-dependent loss of constants.

*Needs:* §3.1; §2.1.

**Checks.** Constants 0 and 1 for the trivial representation have the same strictly negative part and are distinguished by exponent zero. If the trivial summand is absent, `V^Γ=0` and all-cusp polar parts alone are injective. No prescribed polar part is asserted realizable.

## Layer 4: scalar finite-coefficient comparison adapter

### 4.1 Independently proved congruence kernel

Let k be any integer and independently supply `N ≥ 1` with `Γ(N) ≤ Γ` and `ρ|_Γ(N)=1`. For a fixed basis and each component of F-G, the transformation law is scalar weight k on Γ(N). Supply bounds at every cusp: at a cusp of strict width w the scalar Laurent exponents are at least `-p_c`, with `p_c ≥ 0`. Let m≥0 satisfy `m w ≥ p_c` at every cusp and `K=k+12m ≥ 0`.

Then `h_j=Δ^m(F_j-G_j)` is a native scalar modular form of weight K on Γ(N). Prove the local adapter that Δ has order w in the cusp parameter `q_w` and leading coefficient 1, using the native identity `Δ ∣[12] δ = Δ`, the first q coefficient of Δ and period-change substitution. Δ has no zeros on the upper half-plane. All-cusp bounds, not just a bound at infinity, justify its holomorphy at the cusps. Use native weak-form pole clearing and its modular-form conversion.

*Needs:* §1.1; TauCeti `IsWeakForm.mul`, `isWeakForm_discriminant_zpow`, `isWeakForm_iff_exists_modularForm_coe_eq_mul_discriminant_pow`, `exists_modularForm_coe_eq_iff`; native `Δ ∣[12] δ = Δ`, its first q coefficient, and period-change substitution.

### 4.2 Finite test with an explicit width

Put `I=[SL₂(ℤ):Γ(N)]`, let w∞ be its strict width at infinity, and set `B=floor(K I/12)`. If every coefficient of every h_j through degree B is zero in `q_(w∞)`, the native finite-index Sturm bound gives h_j=0, hence F=G. The bound is deliberately the scalar supplier's bound in its strict-width convention; no stronger rescaled bound is presumed.

To test F-G directly, it suffices to compare each component's scalar Laurent coefficients for all integer `ℓ ≤ B-m w∞`; only finitely many are needed because of the pole bound. In the product with Δ^m, every contribution to a degree ≤B uses such an ℓ, and Δ^m has order `m w∞`. Write the original strict width at infinity as w and the restricted width as `w∞=t w`, with positive integer t. Kernel containment gives `M^t=1`, hence `t r_j∈ℤ` for the real normalized shifts. The conversion is `ℓ=t(n+r_j)`: the coefficient in eigencomponent j is supported on `ℓ≡t r_j (mod t)`, with zeros in the other positions. A fixed basis is obtained by the specified finite change-of-basis matrix. These rules precede the scalar coefficient comparison.

*Needs:* §4.1; `ModularForm.sturm_bound_finiteIndex_SL2Z` in TauCeti `NumberTheory/ModularForms/SturmBound.lean`; native Laurent multiplication and q-expansion comparison.

**Checks.** With k=0, trivial ρ and holomorphic cusps, m=0 and B=0, so the constant coefficient is required. An infinity-only pole bound is insufficient when another cusp has an uncleared pole. Finite image, finite order of ρ(T), or unitarity alone does not supply a congruence kernel. The Γ(N) index and strict width must be attached to the same subgroup.

## Examples

1. For trivial ρ, `F=1`, k=0, all polar coefficients vanish and the exponent-zero coefficient is 1. This tests §§1.1, 3.2 and 4.2.
2. The standard scalar form `E₄=1+240q+2160q²+…` has k=4 and trivial ρ; it specializes the native scalar carrier and coefficient comparison.
3. The multiplier of `η²` gives a nontrivial one-dimensional example at k=1: `η(τ)²=q^(1/12)∏_(n≥1)(1-q^n)²=q^(1/12)(1-2q-q²+…)`, `ρ(T)=exp(πi/6)` and `ρ(-I)=-1`. For integral weight this multiplier is a group character. It satisfies the general central compatibility and shifted expansion, although ModularFormsPartII §7.3's central-trivial specialization excludes it. Its full transformation law follows by squaring the supplied eta law. This example invokes neither weight-zero uniqueness nor an unproved congruence-kernel assertion.

## Mathematical interface prototypes

These are specification signatures, not names of existing Lean declarations. Their spaces are the QSeries specialization fixed above.

| Proposed interface | Mathematical input/output |
| --- | --- |
| `central_on_value_span` | Automorphy, `-I∈Γ` → stability of U and `ρ(-I)|U=(-1)^k id` |
| `transport_invariant_hermitian` | Invariant positive H and invertible intertwiner P → positive invariant H' for the conjugated representation |
| `augmented_principal_part_injective` | Weight zero, invariant positive H → injectivity of all-cusp polar data plus one actual-exponent-zero vector |
| `compare_via_scalar_sturm` | Kernel containment, all-cusp pole bounds, clearing m and coefficients through the explicit B → equality of F and G |

## Dependency DAG

`QSeriesPartitionsAndMockModularForms §8.1 + native scalar WeakForm → §1.1 → §1.2`.

`§1.1 + finite-dimensional Hermitian algebra → §1.3`.

`§1.1 + QSeriesPartitionsAndMockModularForms §8.4a holomorphic specialization → §2.1`.

`§1.3 + §2.1 + FuchsianOrbifolds §§3.3–3.5, 4.1–4.3 + scalar maximum modulus → §3.1 → §3.2`.

`§1.1 + independently supplied congruence kernel + all-cusp pole bounds + native Δ/WeakForm → §4.1 → §4.2 (native Sturm/Laurent)`.

The §4 branch is independent of §3 and of unitarity. Minimal scalar differential operators and the general existence problem for vector-valued forms are owned elsewhere and are not prerequisites here. Mathlib `Derivative.normalizedDerivOfComplex`, `Derivative.serreDerivative` and `Derivative.serreDerivative_slash_equivariant` remain the scalar calculus suppliers; this roadmap does not redefine them.

## Scope and ownership

QSeriesPartitionsAndMockModularForms owns the general finite-dimensional carrier, the metaplectic cover, general logarithmic cusp expansions and their functoriality. Here integral weight pulls back ρ to the inverse-image subgroup of that cover; its kernel acts trivially. No second automorphic carrier is introduced. ModularFormsPartII §§7.3–7.8 retains its narrower full-group specialization with `ρ(-I)=1`, semisimple `ρ(T)`, continuation spaces and minimal scalar operators. Its odd-weight vanishing conclusion belongs to that central-trivial specialization; it is not imposed on all representations here. Scalar weak forms, modular forms, Laurent series, Sturm bounds and Serre derivatives remain native suppliers.

Every milestone is a specification to implement.

## Exact supplier contracts

| Supplier | Contract consumed | Boundary |
| --- | --- | --- |
| QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | General carrier and holomorphic fixed-cusp expansion | Local integral specialization only; no new harmonic or metaplectic carrier |
| ModularFormsPartII §§7.3–7.8 | Central-trivial semisimple specialization and continuation interfaces | No new minimal scalar operator or existence theorem |
| FuchsianOrbifolds §§3.3–3.5, 4.1–4.3 | q-charts, bounded scalar holomorphic extension and compact quotient | Norm descent and maximum-modulus adapters are proved in §3.1 here |
| TauCeti WeakForm | Scalar weak forms, all-cusp pole clearing and modular-form conversion | No duplicate scalar carrier |
| TauCeti SturmBound | `sturm_bound_finiteIndex_SL2Z`, integer bound `(K*Γ.index).toNat/12` in strict-width q-coordinate | Finite comparison after independent kernel and all-cusp bound inputs |
| TauCeti QExpansion/Laurent | Native Laurent product and comparison with analytic q-expansion | Shift-to-scalar coordinate adapter belongs to §4.2 here |
| Mathlib Derivative | Normalized/Serre derivative and scalar slash covariance | No duplicate derivative calculus |

## References and attribution

- Terry Gannon, *The theory of vector-valued modular forms for the modular group*, [arXiv:1310.4458v1](https://arxiv.org/abs/1310.4458v1), §2 (multiplier/exponent conventions), §3.2, equation (23) and Theorem 3.2 (pp.10–11), and §3.5 (p.24, unitary boundary). Theorem 3.2 concerns exponent-dependent principal parts and does not assert that canonical exponents are always bijective. The constant warning is explicitly illustrated on p.11. Section 3.1 here gives its own bounded weight-zero argument and claims no general existence theorem from this source.
- Marvin Knopp and Geoffrey Mason, *Logarithmic vector-valued modular forms*, [arXiv:0910.3976v1](https://arxiv.org/abs/0910.3976v1), §2.2, Lemma 2.1 (p.4), Theorem 2.2 and Lemma 2.3 (p.5), and equations (12)–(13) (p.6): convergent holomorphic expansions with polynomial/logarithmic Jordan terms. The lower-truncated cusp condition is specified in §2.3 (p.6). Finite lower bounds in §2.1 here come from its explicit exponential-growth hypothesis and the QSeries supplier, not from unrestricted holomorphy alone.
- Fred Diamond and Jerry Shurman, *A First Course in Modular Forms*, GTM 228, Springer (2005), §§1.2 and 2.4, [DOI](https://doi.org/10.1007/b138781): scalar modular forms and cusp conventions, as cited by the native WeakForm supplier.
- F. Calegari, V. Dimitrov and Y. Tang, *The unbounded denominators conjecture*, JAMS 38 (2025), 627–702, [DOI](https://doi.org/10.1090/jams/1053), Definition 7.3.1 and Remark 7.3.2 (pp.688–689), for the existing narrower vector-valued specialization and induction convention.
- TauCetiRoadmap `QSeriesPartitionsAndMockModularForms` §§8.1, 8.4a; `ModularFormsPartII` §§1.1, 1.4, 7.3–7.8; `ModularForms` §0.2 for the eta multiplier and its squared character; `FuchsianOrbifolds` §§3.3–3.5, 4.1–4.3 for cusp compactification and local bounded extension.

Scope selected by Jin-Cheng Guu (@jcguu95), extending the original Sol 6.1-assisted roadmap work. Codex assistance supported drafting and source review; mathematical sources are the public texts and library interfaces above.
