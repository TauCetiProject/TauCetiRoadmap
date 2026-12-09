# Roadmap: modular covariant differential equations

**Summary.** This roadmap supplies the modular-covariant differential interfaces
for finite-dimensional vector-valued modular forms: componentwise Serre
derivatives, preservation of specified cusp conditions, iteration with changing
weights, modular Wronskians on the actual value span, and cofactor annihilators.
Its general monic equations have meromorphic coefficients. Holomorphic
coefficient equations require separate cancellation and cusp hypotheses.

The scalar Serre derivative and ordinary complex ODE theory are existing
suppliers. The new work attaches their exact interfaces to modular carriers,
weights, cusp expansions and determinant multipliers.

## Conventions

Use integral weight `k ∈ ℤ`, a finite-index subgroup `Γ ≤ SL₂(ℤ)` and a
finite-dimensional complex representation `ρ : Γ → GL(V)`. A weakly holomorphic
vector form is the integral-weight specialization of
QSeriesPartitionsAndMockModularForms §8.1: holomorphic on the upper half-plane,
automorphic under `F(γτ)=(cτ+d)^kρ(γ)F(τ)`, with the specified finite principal
parts at every cusp. All cusp slashes are weight-only; representation values
outside Γ are never evaluated. At a cusp δ∞, transport Γ and ρ to
`δ⁻¹Γδ` and use `F_c = F ∣[k] δ`.

The scalar normalized derivative is
`D=(2πi)⁻¹d/dτ`, and `∂_k = D-(k/12)E₂`. Use the native scalar
`Derivative.serreDerivative` vocabulary and convention. In a chosen basis of V,
`∂_k F` means applying this scalar operation to each coordinate. A positive
integer strict cusp width is h, with `q_h=exp(2πiτ/h)`; it is not the weight.

For the bundled weak-form map and every shifted Laurent coefficient statement,
assume the translation action is semisimple at every cusp and choose its
eigenbasis at each cusp. Componentwise and slash covariance statements alone
do not require this semisimplicity hypothesis. Its exponents `r_j ∈ ℂ` satisfy
`exp(2πi r_j)` equal to the eigenvalue and `0 ≤ Re(r_j)<1`. Real shifts are not
assumed unless an invariant positive Hermitian form is supplied. Fractional
powers mean `exp(2πi r_jτ/h)`; they are not branches of `q_h^r` on a punctured
disk. Jordan/logarithmic expansions remain with their existing supplier.
For a complex actual exponent, “negative” means that its real part is negative;
vanishing and boundedness are separate cusp conditions at real part zero.

Gannon's primary statement is for the full modular group and admissible
multiplier systems. The full-group integral-weight specialization is established
first. Subgroup statements below have explicit proofs by scalar slash covariance
and transported cusp coordinates; they are not quotations of a broader theorem.

## Layer 1: componentwise covariance and cusp preservation

### 1.1 Linear and intertwiner transport

Prove that coordinatewise `∂_k` is independent of the chosen basis. If a constant
complex linear map `P : V →ₗ[ℂ] W` intertwines ρ and σ, then
`∂_k(P ∘ F)=P ∘ ∂_k F`. Preserve addition and scalar multiplication. For a
holomorphic scalar function f and holomorphic F, prove

`∂_(a+k)(fF)=(∂_a f)F+f(∂_k F)`.

These are finite-sum adapters to the native scalar linearity and Leibniz laws.
No scalar derivative or vector automorphic carrier is reconstructed.

*Needs:* Mathlib `Derivative.serreDerivative_add`, `serreDerivative_smul`,
`serreDerivative_mul`, `serreDerivative_mdifferentiable`; finite basis and
linear-map arithmetic; QSeriesPartitionsAndMockModularForms §8.1.

**Checks.** Projection to a summand commutes with ∂; a noninvertible intertwiner
is allowed. At k=0, the derivative of a constant vector is zero. The scalar
Leibniz rule uses the sum of weights, not two applications of ∂ at the same weight.

### 1.2 Modular and cusp slash covariance

For every `γ ∈ Γ`, prove
`(∂_k F)(γτ)=(cτ+d)^(k+2)ρ(γ)(∂_k F)(τ)`.
For `δ ∈ SL₂(ℤ)` prove
`(∂_k F) ∣[k+2] δ = ∂_k(F ∣[k] δ)` using the weight-only slash.
For the full modular group this is the componentwise form of Gannon §2.4,
equation (15). For a subgroup, apply the native scalar slash covariance to each
coordinate and combine the constant matrix coefficients using §1.1. The same
proof applies to an arbitrary cusp representative without evaluating ρ(δ).

If `-I ∈ Γ`, central compatibility on the actual value span is preserved because
`(-1)^(k+2)=(-1)^k`. No compatibility condition is imposed on an unused ambient
summand merely to establish this assertion about F.

*Needs:* §1.1; Mathlib `Derivative.serreDerivative_slash_equivariant`;
QSeriesPartitionsAndMockModularForms §8.1 integral slash specialization.

### 1.3 Shifted coefficient rule and finite principal parts

At a semisimple cusp, suppose
`F_c,j(τ)=exp(2πir_jτ/h) Σ_(n≥n₀,j) a_j(n)q_h^n`, with normal convergence
on compact subsets of a sufficiently high half-plane. The E₂ series in this
coordinate is
`E₂=1-24 Σ_(m≥1)σ₁(m)q_h^(hm)`.
Prove normal convergence of the differentiated series on smaller compact sets
and the coefficient formula

`b_j(n)=((n+r_j)/h-k/12)a_j(n)
          +2k Σ_(m≥1, n-hm≥n₀,j) σ₁(m)a_j(n-hm)`.

The inner sum is finite for fixed n; coefficients below n₀,j are zero.
The factor `1/h` comes from `D q_h^(n+r_j)=((n+r_j)/h)q_h^(n+r_j)`.
Thus ∂ creates no exponents below the previous lower integer bound. If no
negative actual exponents occur initially, their absence is preserved. It may
fill a missing coefficient within the retained negative range. This proves
finite-principal-part preservation at each cusp and, under semisimplicity of
translation at every cusp, yields the bundled map from weight-k weak forms
to weight-(k+2) weak forms in that specified subspace.

For the unitary subcase, prove preservation of holomorphic and cusp conditions:
actual exponents are real, nonnegative exponents remain nonnegative, and strict
positive exponents remain strict positive. If boundedness at actual exponent
zero is specified for a complex shift, check it separately; a complex exponent
of real part zero has no automatic limiting constant. The general weak-form map
requires finite principal parts, not an assertion of such limits.

Route: use the exact supplier Laurent expansion; choose nested compact annuli
inside its domain for Cauchy estimates and termwise differentiation, then the
normally convergent E₂ product. Repeat the argument at every transported cusp.
For scalar bounded forms consume the native `serreDerivativeMF`, rather than
reproving its scalar cusp theorem.

*Needs:* §§1.1–1.2; QSeriesPartitionsAndMockModularForms §§8.1, 8.4a
holomorphic semisimple specialization; Mathlib Taylor/Laurent termwise
differentiation and normally convergent products;
`EisensteinSeries.hasSum_qExpansion_E2` in
`Mathlib/NumberTheory/ModularForms/EisensteinSeries/E2/Summable.lean`;
`Derivative.serreDerivativeMF`, `Derivative.isBoundedAtImInfty_serreDerivative`.

**Checks.** At h=2 a mode of exponent n+r contributes `(n+r)/2`, not n+r.
For the scalar Δ of weight 12, `∂₁₂Δ=0`. A negative-range gap may be filled:
for an exact weight-four expansion with `a(-2)=1`, `a(-1)=0`, h=1 and r=0,
the coefficient formula gives `b(-1)=8`. A cusp form has no constant term
created by the E₂ convolution. Semisimple complex nonunitary shifts are allowed
for finite-principal-part preservation; no unitary conclusion is inferred.

## Layer 2: weight-indexed iterates and effective rank

### 2.1 Iterates with their exact weights

Define `∂_k^[0]F=F` and
`∂_k^[j+1]F=∂_(k+2j)(∂_k^[j]F)`.
Prove its weight is k+2j with the same representation, its coordinate and
intertwiner laws, and
`∂_(k+2a)^[b](∂_k^[a]F)=∂_k^[a+b]F`.
Maintain the chosen cusp lower bounds by §1.3. Show the triangular identity
`∂_k^[j]F=D^jF+Σ_(t<j)p_j,t D^tF`, where p_j,t are holomorphic scalar
functions built recursively from E₂ and its derivatives. The leading coefficient
is one; this is the exact determinant comparison used in Layer 3.

*Needs:* §§1.1–1.3; native scalar normalized derivative; finite recursion and
Leibniz rules. For explicit E₂ derivatives, consume the native Ramanujan formulas.

**Checks.** `∂_(k+2)∂_k` is the second iterate; `∂_k∂_k` is not. The identity
iterate has no extra cusp condition or derivative. Native `∂₄E₄=-E₆/3` and
`∂₆E₆=-E₄²/2` fix the normalization.

### 2.2 Actual value span

Let `U=span_C{F(τ):τ∈ℍ}` with `s=dim_C U`. Prove it is ρ-stable and that
every covariant derivative has values in U: annihilating coordinate functionals
remain zero after differentiation. Restrict ρ to U, then choose a basis of U.
Semisimplicity of each cusp translation restricts to U, so the same cusp
expansion specialization remains available there.
For s>0 the s component functions are linearly independent over C, by the
annihilator criterion. Rank s, not ambient dimension dim V, is used below.

If ρ on V is irreducible and F is nonzero, U=V; this is a sufficient condition
for full rank, not a prerequisite for the construction. Finite image does not
imply full value span. For s=0, F is zero; use the order-zero identity operator
whose only solution is zero, and the empty Wronskian 1.

*Needs:* §1.1; finite-dimensional linear algebra and differentiability of
constant linear functionals; QSeriesPartitionsAndMockModularForms §8.1.

**Checks.** For `F=(1,0,0)` in `1⊕σ`, s=1 and its ambient rank-three Wronskian
vanishes. A nonzero irreducible form has full rank without a finite-image
assumption. Zero is handled without assuming a nonzero Wronskian of positive rank.

## Layer 3: modular Wronskians and annihilators

### 3.1 Wronskian and multiplier

For s>0 and U-coordinates f₁,…,f_s, define the square matrix with rows indexed
by component and columns j=0,…,s-1 by `C_i,j=∂_k^[j]f_i`. Put W=det C.
Prove equality with the ordinary normalized-derivative Wronskian by §2.1's
unit-triangular column change. Prove

`W(γτ)=(cτ+d)^[s(k+s-1)] det(ρ|U)(γ) W(τ)`.

Each column contributes its own weight k+2j. Prove W is holomorphic on ℍ,
has finite principal parts at every cusp, and is not identically zero when the
component functions are independent. Nonzero does not mean nowhere zero.

For the last assertion, use a local analytic Wronskian lemma proved here for
these component functions: on a disk where f₁≠0 divide by f₁, remove the constant
column, and induct on the derivatives of f_i/f₁. A constant derivative relation
would integrate to a relation among `1,f₂/f₁,…,f_s/f₁`, contradicting independence.
The native holomorphic identity and derivative-constancy principles propagate
the contradiction. No generic ordinary differential-equation theory is added.
Source: Gannon Lemma 2.2(a), p.7.

*Needs:* §§1.2–1.3, 2.1–2.2; determinant multilinearity, matrix multiplication
and triangular determinants; scalar holomorphic identity and derivative-constancy
principles.

### 3.2 Cofactor operator with a fixed sign

Append the row `(y,∂_k y,…,∂_k^[s]y)` **after** the s component rows.
Define L_F y as this (s+1)-square determinant. Expansion in the last row gives
`L_F y=Σ_(l=0)^s h_l ∂_k^[l]y`, with `h_s=W`.
Prove h_l is holomorphic on ℍ and transforms with weight
`s(k+s+1)-2l` and multiplier det(ρ|U); its cusp principal part is finite.
Duplicate rows prove `L_F f_i=0` identically as analytic functions.

This convention is `(-1)^s` times Gannon's determinant with y in the first row.
With that first-row convention the leading cofactor is `(-1)^s W`, although
the prose following his equation (16) writes h_s=W. Specifying the last row
fixes the sign and leaves all annihilation and weight statements unchanged.
Source: Gannon Lemma 2.2(b), pp.7–8, equation (16).

*Needs:* §§2.1–2.2, 3.1; cofactor expansion and determinant with duplicate rows.

**Checks.** For s=1, `L_F y=f₁∂_k y-(∂_k f₁)y`. The first-row determinant
has the opposite sign. The leading weight is `s(k+s-1)` and the coefficient of
the l-th iterate has weight `s(k+s+1)-2l`; the determinant multiplier occurs once.

### 3.3 Meromorphic monic equation

Since W is not identically zero, define meromorphic quotients `b_l=h_l/W`
for l<s. Prove their scalar modular weights are `2(s-l)` with trivial
multiplier and their cusp expansions are meromorphic Laurent expansions.
On `Ω={τ∈ℍ:W(τ)≠0}`, the monic equation

`∂_k^[s]y+Σ_(l<s)b_l∂_k^[l]y=0`

annihilates every component. State the same identity meromorphically with
its domain convention. Zeros of W may be poles of b_l; no holomorphic coefficient
theorem follows from independence alone.

*Needs:* §3.2; scalar meromorphic quotient and identity principles; cusp Laurent
division and determinant-multiplier cancellation.

### 3.4 Holomorphic refinement under cancellation hypotheses

For each l<s require, at every zero z of W in ℍ, a neighborhood and a
holomorphic g_l,z satisfying `h_l=Wg_l,z` there. This is a local divisibility
condition, equivalently sufficient vanishing order. It proves b_l extends
holomorphically across every such zero. Also require boundedness of b_l at
every cusp in the scalar strict-width coordinate. Conclude b_l is a native
scalar modular form of weight `2(s-l)` on Γ.

If W has no zeros in ℍ, only the interior cancellation condition is automatic;
cusp boundedness remains required. Gannon p.21's cyclic class separately
assumes holomorphic scalar coefficients in the graded ring m. It is an example
of the refined setting, not a universal conclusion of Lemma 2.2.

*Needs:* §3.3; scalar removable-singularity and weak-form-to-modular-form
interfaces (`TauCeti.IsWeakForm` and `exists_modularForm_coe_eq_iff`); the stated local divisibility and all-cusp boundedness hypotheses.

**Checks.** Division by a nonzero analytic function can introduce poles.
For `F=E₄`, s=1, `b₀=E₆/(3E₄)` by the native Serre formula; the exact scalar
level-one identity has an interior pole under exact inputs `E₄(z)=0` and `E₆(z)≠0`.
This conditional negative control uses exact scalar inputs, not approximate zeros;
independence in rank one does not certify holomorphic coefficients.

## Layer 4: regular-domain solution comparison

Choose a point τ₀ in Ω and a disk B about it with closure contained in Ω.
On B the b_l are holomorphic. Expand the covariant iterates into ordinary
derivatives, with leading coefficient `(2πi)^(-s)`, and form the ordinary
first-order companion system. Prove the jet coordinate change is triangular
and invertible, and identify its initial data with
`(y(τ₀),∂_k y(τ₀),…,∂_k^[s-1]y(τ₀))`.

Consume the existing complex linear-system existence and uniqueness theorem.
Because W(τ₀)≠0, the jets of f₁,…,f_s form a basis, so every holomorphic
solution on B is a unique constant linear combination of them. On an open
connected regular domain, two globally defined holomorphic solutions with
equal initial jets agree by the supplier uniqueness/identity theorem.
This does not assert global existence on a punctured domain or trivial monodromy.

An exact analytic identity or convergent-series identity is needed to assert
annihilation. Matching a finite Fourier prefix to a proposed equation provides
finite algebraic evidence, not `L_F F=0`. The finite initial jet uniqueness test
above applies only after both functions are proved solutions of the exact ODE.

*Needs:* §§2.1, 3.3; native Tau Ceti `Analysis/ODE/Complex/LinearSystem.lean`,
`exists_hasFPowerSeriesOnBall_hasDerivAt_clm_apply_add` and
`eqOn_of_hasDerivAt_clm_apply_add`; ordinary companion-matrix arithmetic.

**Checks.** At s=1, exact solutions of the first-order equation are determined
by their value at a regular point. A polynomial or convergent series with an
added sufficiently high q-power shares a finite prefix but need not be a
solution. A zero of W is excluded from the initial-point theorem.

## Ownership and dependency DAG

| Supplier | Consumed contract | Boundary |
| --- | --- | --- |
| QSeriesPartitionsAndMockModularForms §§8.1, 8.4a | Automorphic carriers and exact holomorphic cusp expansions | No second multiplier carrier or logarithmic expansion theorem |
| Mathlib `NumberTheory/ModularForms/Derivative.lean` and `RamanujanFormula.lean` | Scalar Serre covariance, linearity, Leibniz, bounded scalar cusp preservation and explicit E₂/E₄/E₆ identities | Componentwise and weak vector cusp adapters only are new |
| ModularFormsPartII §§7.6–7.8 | Weight-zero local system, component continuation span and minimal ordinary operator in x | No local-system descent, minimal ordinary operator or rationality claim added here |
| ModularFormsPartII §§7.9–7.12 | Arithmetic descent, weight normalization and congruence conclusions under their stated arithmetic hypotheses | No arithmetic monodromy or congruence-kernel conclusion inferred from an MLDE |
| Tau Ceti complex linear ODE systems | Ordinary-point analytic existence and uniqueness | Only covariant-to-companion and jet adapters are owned here |

Build `1.1 → 1.2 → 1.3 → 2.1`; independently `1.1 → 2.2`.
Then `2.1+2.2+1.2+1.3 → 3.1 → 3.2 → 3.3 → 3.4`.
Layer 4 consumes `2.1+3.3` and the existing ordinary ODE supplier. Holomorphic
refinement is not needed for regular-point uniqueness. No reverse edge uses
sample fitting or solution existence to prove coefficient holomorphy.

## Mathematical interface prototypes

| Proposed interface | Exact specification |
| --- | --- |
| `covariantDerivative_intertwiner` | Constant intertwiner and holomorphic F → componentwise derivative commutes with it |
| `covariantDerivative_weak_cusp` | Semisimple cusp expansion, strict integer width and finite principal part → stated b_j(n) and preserved lower bound |
| `covariantIterate_weight` | j-th weight-changing iterate → weight k+2j, same restricted representation |
| `wronskian_effective_weight` | Actual value span of positive dimension s → W of weight s(k+s-1), multiplier det(ρ restricted to U), W not identically zero |
| `cofactor_annihilator` | Last-row convention → exact analytic annihilation and leading coefficient W |
| `monic_coefficients_meromorphic` | W not identically zero → meromorphic b_l of scalar weight 2(s-l) |
| `monic_coefficients_holomorphic` | Local divisibility at all W zeros and boundedness at all cusps → native scalar modular forms |
| `regular_jet_solution_compare` | Exact equation and regular-point jets → local unique comparison through the ordinary supplier |

These are mathematical interface specifications. Existing native declarations
remain the suppliers; the new names describe the bounded adapters to implement.

## References

- Terry Gannon, *The theory of vector-valued modular forms for the modular group*,
  [arXiv:1310.4458v1](https://arxiv.org/abs/1310.4458v1), Definition 2.1–2.2,
  pp.5–6; §2.4 equation (15), Lemma 2.2(a)–(b), pp.7–8 and equation (16);
  the separately described cyclic class on p.21. Full-group primary statements
  and direct subgroup adapters are distinguished above.
- Geoffrey Mason, *Vector-valued modular forms and linear differential
  operators*, International Journal of Number Theory 3 (2007), 377–390,
  cited by Gannon as reference [24], is bibliographic background. This roadmap's
  source statements use the directly read Gannon edition; no unchecked Mason
  proof is treated as an implementation receipt.
- Mathlib's scalar derivative and Ramanujan-formula sources, and the existing
  Tau Ceti complex linear-system source, supply the native interfaces named
  above. The determinant and cusp adapters are specified with explicit proof
  routes, not treated as already formalized because their source gives a sketch.
  See the fixed Mathlib sources
  [Derivative.lean](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/NumberTheory/ModularForms/Derivative.lean),
  [RamanujanFormula.lean](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/NumberTheory/ModularForms/RamanujanFormula.lean),
  [E2/Summable.lean](https://github.com/leanprover-community/mathlib4/blob/9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52/Mathlib/NumberTheory/ModularForms/EisensteinSeries/E2/Summable.lean),
  and the Tau Ceti
  [complex linear-system source](https://github.com/TauCetiProject/TauCeti/blob/a76c352bdc18d47c5e5c740c18f398d1015b675f/TauCeti/Analysis/ODE/Complex/LinearSystem.lean).
