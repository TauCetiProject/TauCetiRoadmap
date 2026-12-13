# Roadmap: Special Functions of Matrix Argument: Riesz Distributions and Fractional Integrals

**Summary.** On the cone of positive definite real symmetric or complex Hermitian `m × m` matrices,
this roadmap builds fractional calculus, for both fields at once. It defines the Cayley operator
`Δ(∂)`, the determinant of the matrix of partial derivatives, computes its symbol and proves the
Bernstein identity `Δ(∂) Δ^s = ∏ⱼ (s + θ (j − 1)) Δ^(s − 1)` for every complex `s`. It proves the
convolution law of the Riesz densities `Δ^(a − h)/Γ_m(a)`, the semigroup law and Laplace
multiplier of the Riemann–Liouville integral of the cone, and the action of the Kober integrals of
both kinds on powers of the determinant. It continues the Riesz densities to an entire family of
distributions `R_a` with `Δ(∂) R_a = R_(a − 1)`, `R_0 = δ` and support in the closed cone, and
extends the Riemann–Liouville integral to every complex order, with `I^0 = id`,
`I^a I^b = I^(a + b)` and `Δ(∂) I^a = I^(a − 1)`. It ends with Gindikin's theorem: `R_a` is a
positive measure exactly for `a` in `{0, θ, …, θ (m − 1)} ∪ (θ (m − 1), ∞)`, at the discrete
points it is the image of Lebesgue measure on rectangular matrices under the Gram map, carried by
the matrices of the corresponding rank, and its closed support is the set of positive
semidefinite matrices of at most that rank.

The roadmap is a synthesis of several sources: Faraut and Korányi for the Bernstein identity, the
Riesz distributions and the positivity theorem, Gindikin for the Riemann–Liouville operators of a
homogeneous cone and the positivity set, Herz for the Riemann–Liouville integral of the real cone,
and Mathai, Mathai–Haubold and Mathai–Provost–Haubold for the Kober integrals in both fields. It
consumes the gamma, beta and Laplace integrals of the cone from the roadmap
GammaBetaAndLaplaceIntegralsOnMatrixCones and the mean and determinant moments of real Wishart laws
from [StandardDistributions][SD], uses Tau Ceti's Capelli identity in a second proof of the complex
Bernstein identity, and compares its rank statements with the Gaussian Gram law of
StandardDistributions. The scalar case `m = 1` is classical fractional calculus, which the roadmap
FractionalCalculusAndMittagLeffler develops on the half-line.

[SD]: ../StandardDistributions/README.md
[IWM]: ../RiemannHypothesisForDirichletLFunctions/IntegralWeylModulesOfGeneralLinearGroups/README.md

## How to read the build

Layer 1 is differential calculus on `Herm 𝕜 m`: the operator `Δ(∂)` on functions, its symbol, and
the Bernstein identity, proved through the Laplace transform for both fields and, over `ℂ`, also
from the Capelli identity. Layer 2 is classical integration, in the range where the kernels are
locally integrable: the convolution law of Riesz densities from the beta integral, the semigroup
law and Laplace multiplier of the Riemann–Liouville integral, and the Kober integrals of powers.
Layer 3 continues the Riesz densities to distributions by applying `Δ(∂)` to `R_(a + k)` and
proves the continuation is consistent, entire, shifted by `Δ(∂)`, equal to `δ` at `0` and
supported in the closed cone. Layer 4 uses Layer 3 to define the Riemann–Liouville integral of
every complex order on smooth functions supported in a translate of the closed cone and proves
its group law; this is the form in which the convolution law `R_a * R_b = R_(a + b)` of
distributions is stated here, since Mathlib has no convolution of distributions. Layer 5 is
positivity: the Gram measures at the points `a = θ j`, their rank and support, the moments of the
Riesz probability laws, and Gindikin's theorem.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Field and carrier.** As in GammaBetaAndLaplaceIntegralsOnMatrixCones (*Conventions*), whose
  definitions are copied verbatim into `Suggested.lean` with a docstring naming the owner: `𝕜`
  is `ℝ` or `ℂ` through `[RCLike 𝕜]`, `θ = d/2` is `theta 𝕜`, `Herm 𝕜 m` is the real space of
  self-adjoint matrices with the Frobenius structure of the Tau Ceti scope
  `TauCeti.SelfAdjointMatrix`, `n = m + θ m (m − 1)` is `coneDim 𝕜 m` and `h = 1 + θ (m − 1)` is
  `dimDivRank 𝕜 m`. We write `r = θ (m − 1) = h − 1`; "Re a > r" is the range in which
  `Δ^(a − h)` is locally integrable near the boundary of the cone.
- **Cone, powers, pairing, measure.** `posCone 𝕜 m`, `coneInterval X`, `hdet X = Δ(X)`,
  `leadingMinor X k = Δ_k(X)`, `detPow X a = Δ(X)^a` (through the real logarithm; off the cone its
  values are of no use), `pairing S X = Re tr(S X)`, `etr X = exp(−tr X)`, the coordinate measure
  `coordVolume 𝕜 m = dX`, the cone gamma function `coneGamma 𝕜 m a = Γ_m(a)`, the tube point
  `tubePoint S T = S + iT`, the tube logarithm `tubeLogDet`, the Laplace transform `laplace`, its
  absolute convergence `Damped` and the cone convolution `coneConv`, all copied.
- **Normalization.** The Riesz density `rieszDensity a` is `Δ(X)^(a − h)/Γ_m(a)` on the cone and
  `0` off it. Its Laplace transform is `Δ(S)^(−a)`. Because the gamma function and the density are
  integrals against the same measure, `R_a` does not depend on the normalization of Lebesgue
  measure: it is the `R_a` of Faraut–Korányi, who use the trace-form volume.
- **Cayley operator.** `symDir i j` is the self-adjoint matrix `(E_ij + E_ji)/2` (`E_ii` on the
  diagonal) and `skewDir i j` is `(i E_ij − i E_ji)/2` (`0` over `ℝ` and on the diagonal), both as
  `selfAdjointPart ℝ` of a matrix unit. `partialD i j f` is the derivative of `f` along
  `symDir i j` plus `i` times the derivative along `skewDir i j`. For `i ≠ j`, in the coordinates
  `x_ij = u + iv` of the entry `x_ij` itself (above or below the diagonal), it is
  `(∂_u + i∂_v)/2`: the holomorphic `∂/∂z_ji` restricted to self-adjoint matrices. Over `ℝ` it is
  `∂_u/2`, and on the diagonal `∂/∂x_ii`. `cayley f` is `Σ_σ sign(σ) ∏ᵢ partialD i (σ i)` applied
  to `f`, the operator `Δ(∂/∂x)` of Faraut–Korányi, Chapter VII, characterized by
  `Δ(∂) e^⟨Y, X⟩ = Δ(Y) e^⟨Y, X⟩` for the pairing `⟨Y, X⟩ = Re tr(Y X)`.
- **Distributions.** Distributions are Mathlib's `𝓓'(Ω, ℂ)` on the open set `Ω = ⊤`, with real
  test functions `𝓓(Ω, ℝ)`. `Distribution.ofFun ⊤ f (coordVolume 𝕜 m) ⊤` is the distribution of
  `f`, `Distribution.lineDerivCLM v` is the derivative along `v` (with the sign
  `T ↦ −T(∂_v φ)`), `Distribution.mapCLM` applies a real linear map to the values, and
  `Distribution.dsupport` is the support. `partialDist` and `cayleyDist` are `partialD` and
  `cayley` on distributions, built from these. Every `R_a` is tempered (Faraut–Korányi, Theorem
  VII.2.2 (i), p. 132), but Mathlib builds a tempered distribution from a measure only with an
  instance of temperate growth, or from a function only in some `L^p`, which the Riesz density is
  not; so `R_a` could not be defined in `𝓢'` without a `sorry`. In `𝓓'` the constructor `ofFun`
  takes any function (`Distribution.ofFun_apply` evaluates it for locally integrable ones) and
  `lineDerivCLM` needs no proof.
- **Riesz distributions.** `rieszShift 𝕜 m a = ⌈h − Re a⌉₊` is the least `k ∈ ℕ` with
  `Re a + k ≥ h`, and `rieszDist a` is `Δ(∂)^k` applied to the distribution of
  `rieszDensity (a + k)` for this `k`. This definition has no `sorry`; consistency with every
  other admissible `k` is the target `rieszDist_eq_pow`.
- **Fractional integrals.** `rlInt a f = coneConv (rieszDensity a) f` is
  `Γ_m(a)⁻¹ ∫_(0<Y<X) Δ(X − Y)^(a − h) f(Y) dY`, the Riemann–Liouville integral of the first kind
  of Mathai–Provost–Haubold (5.7.12), p. 372. `koberLeft u a f` and `koberRight u a f` are the
  Kober (Erdélyi–Kober) integrals of the first and second kinds, `K⁺_(u,a)` and `K⁻_(u,a)` below.
  `IsConeSupported f` says that `f` is smooth (`ContDiff ℝ ∞`; in Mathlib
  `ContDiff ℝ ⊤` would mean analytic, and an analytic function supported in `X₀ + Ω̄` is `0`) with
  support in `X₀ + Ω̄` for some `X₀`, and
  `rlOp a f` is the Riemann–Liouville integral of complex order `a` on such `f`.
- **Gram measures.** `gramH A` is `Aᴴ A` for `A : Fin j → Fin m → 𝕜` and `gramMeasure 𝕜 m j` is
  `π^(−θ j m)` times the image of Lebesgue measure on `j × m` matrices under `gramH`.
- **Junk values.** Bochner integrals are evaluated only where they converge absolutely, and the
  integrability is a conjunct of the statement where it is not automatic. `rieszDensity a` is
  used as a function only for `Re a > r`; for other `a`, `coneGamma` may vanish and Mathlib's
  `x / 0 = 0` makes the density `0`. `rieszDist` never evaluates a non-integrable density, since
  `Re (a + k) ≥ h > r`. Laplace transforms of measures are stated with `∫⁻`.
- **Coverage.** `Suggested.lean` states the headlines that carry a Lean name, each with every
  conclusion attached to it here; it is not an exhaustive acceptance test, and the other
  headlines (the corollaries named in the text) are targets of the same standing, stated in
  prose.

## Layer 1: the Cayley operator

### 1.1 Definition and symbol

- **The symbol** (`cayley_exp_pairing`): for all `Y, X` in `Herm 𝕜 m`,
  `Δ(∂) e^⟨Y, X⟩ = Δ(Y) e^⟨Y, X⟩` (Faraut–Korányi, p. 125, the characterization of `p(∂/∂x)`).
- `partialD i j` applied to `e^⟨Y, ·⟩` multiplies it by the entry `Y_ij`: the derivative along
  `symDir i j` is `Re Y_ij` and along `skewDir i j` is `Im Y_ij`.
- **The leading-block operators** (prose target). For `0 ≤ k ≤ m` the operator
  `Δ_k(∂) = Σ_(σ ∈ S_k) sign(σ) ∏_(i<k) partialD i (σ i)`, the Cayley operator of the leading
  `k × k` block (`Δ_0(∂) = 1`, `Δ_m(∂) = Δ(∂)`), has symbol `Δ_k(∂) e^⟨Y, X⟩ = Δ_k(Y) e^⟨Y, X⟩`,
  where `Δ_k(Y)` is the leading `k × k` minor of `Y`.

*Proof route.* The derivative of `X ↦ e^⟨Y, X⟩` along `V` is `⟨Y, V⟩ e^⟨Y, X⟩`, and
`⟨Y, symDir i j⟩ = Re Y_ij`, `⟨Y, skewDir i j⟩ = Im Y_ij` because `Y` is self-adjoint. Each
`partialD` multiplies by `Y_ij`, and the alternating sum over permutations is the Leibniz formula
for `det Y`, whose real part is `Δ(Y)`. The same argument over `S_k` gives the symbol of
`Δ_k(∂)`.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones (*Conventions*); Mathlib `selfAdjointPart`,
`fderiv`.

**Checks.**
- `m = 1`: `cayley f = f′` and `Δ(∂) e^(yx) = y e^(yx)`.
- `skewDir i j = 0` over `ℝ` and for `i = j`; over `ℂ` and `i ≠ j` it is nonzero, so the real case
  is not the complex one with `Im = 0` dropped by hand.
- `m = 2`, `𝕜 = ℝ`, `Y = ((1.3, 0.7), (0.7, −0.4))`, `X = ((0.5, 0.2), (0.2, −0.3))`: both sides
  of the symbol identity are `−2.886227629` (symbolic differentiation).
- `m = 2`, `𝕜 = ℂ`, `Y = ((1.3, 0.7 + 0.4i), (0.7 − 0.4i, −0.4))`,
  `X = ((0.5, 0.2 + 0.1i), (0.2 − 0.1i, −0.3))`: both sides are `−3.621918105`.
- `m = 3`, `𝕜 = ℂ`, `Y` with diagonal `(1.1, 0.9, 1.3)` and `Y₁₂ = 0.1 + 0.05i`,
  `Y₁₃ = 0.2 − 0.1i`, `Y₂₃ = −0.3 + 0.2i`, `X` with diagonal `(0.5, −0.3, 0.4)` and
  `X₁₂ = 0.2 − 0.1i`, `X₁₃ = 0.1 + 0.3i`, `X₂₃ = 0.2i`: both sides are `2.595239426`.
- Negative control: with the direction `E_ij + E_ji` instead of `(E_ij + E_ji)/2`, the real
  `m = 2` operator `∂₁₁∂₂₂ − ∂₁₂²` has symbol `y₁₁y₂₂ − 4y₁₂²`, not `Δ(Y)`, and applied to `Δ^s`
  it gives `s(s x₁₁x₂₂ + 2x₁₁x₂₂ + (1 − 4s) x₁₂²) Δ^(s − 2)`, not a multiple of `Δ^(s − 1)`.

### 1.2 The Bernstein identity

- **The Bernstein identity** (`cayley_detPow`): for every complex `s` and `X` in the cone,
  `Δ(∂) Δ^s(X) = ∏ⱼ (s + θ (j − 1)) Δ(X)^(s − 1)`, the product over `j = 1, …, m`
  (Faraut–Korányi, Proposition VII.1.4, p. 125, with the Bernstein polynomial
  `b(λ) = λ(λ + d/2) ⋯ (λ + (r − 1) d/2)`).
- **The operator on a Laplace transform** (`cayley_laplace`): if the Laplace integral of `f`
  converges absolutely at every point of the cone, then so does that of `Δ f`, and at real points
  `Δ(∂_S) 𝓛f(S) = (−1)^m 𝓛(Δ f)(S)` (Faraut–Korányi, pp. 125–126, the property of the Laplace
  transform used in the proof of Proposition VII.1.4).

*Proof route.* `cayley_laplace`: differentiate under the integral sign; absolute convergence at
`S − εI` dominates `|X|^m e^(−⟨S, X⟩)` near `S`, and the symbol of 1.1 at `Y = −X` gives the
factor `Δ(−X) = (−1)^m Δ(X)`. `cayley_detPow`: for real `a > r` and `S` in the cone the transform
of `Δ^(a − h)` at `S` is `Γ_m(a) Δ(S)^(−a)` (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3, with
`tubeLogDet (tubePoint S 0) = log Δ(S)`), and that of `Δ^(a + 1 − h)` is `Γ_m(a + 1) Δ(S)^(−a−1)`;
both converge absolutely at every `S` in the cone, by the convergence criterion of §3.1 of that
roadmap at `S = I` and the congruence `X ↦ L X Lᴴ` of its §2.2 with `S⁻¹ = L Lᴴ`.
By `cayley_laplace`, `Δ(∂_S) Δ(S)^(−a) = (−1)^m Γ_m(a + 1)/Γ_m(a) Δ(S)^(−a−1)`, and the
recurrence `Γ_m(a + 1) = Γ_m(a) ∏ⱼ (a − θ (j − 1))` (§3.1 of the same roadmap) gives the identity
at `s = −a`, since `(−1)^m ∏ⱼ (−s − θ (j − 1)) = ∏ⱼ (s + θ (j − 1))`. For fixed `X`, the chain
rule writes `Δ(∂) Δ^s(X) / Δ(X)^(s − 1)` as a polynomial in `s` of degree at most `m` whose
coefficients are polynomials in the derivatives of `Δ` at `X` divided by powers of `Δ(X)`, so the
identity on the half-line `s < −r` holds for every complex `s`.

*Remark (a second route over `ℂ`).* For natural `s`, then all `s` by the same polynomial argument:
for a polynomial `F` on all complex `m × m` matrices, `partialD i j` of the restriction of `F` is
the restriction of `∂F/∂z_ji`, so `cayley` is `det(∂)` on restrictions, and the Capelli identity
applied to `det(z)^s`, on which the polarisation operators `E_ab` act as `s δ_ab`, gives
`det(∂) det^s = s(s + 1) ⋯ (s + m − 1) det^(s − 1)`. This uses the Capelli identity, which is
Tau Ceti's `Matrix.quantumMinor_mulLeft_X_mul_transpose_pderiv_eq_mulLeft_det_comp_columnDet`
(`TauCeti/Algebra/Lie/GeneralLinear/QuantumMinor/Capelli.lean`) and a step of
IntegralWeylModulesOfGeneralLinearGroups §3.1; the Laplace route above does not.

*Needs:* 1.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1, 4.3; Mathlib
`hasFDerivAt_integral_of_dominated_of_fderiv_le`.

**Checks.**
- `m = 1`: `(d/dx) x^s = s x^(s − 1)`.
- `m = 2`, `𝕜 = ℝ`: `(∂₁₁∂₂₂ − ¼∂₁₂²) Δ^s = s (s + ½) Δ^(s − 1)` symbolically in `s`; at `s = 1`,
  `Δ(∂) Δ = 3/2`.
- `m = 2`, `𝕜 = ℂ`: `Δ(∂) Δ^s = s (s + 1) Δ^(s − 1)` symbolically; at `s = 1` and `s = 2` the values
  `2` and `6 Δ` are the Capelli values `1·2` and `2·3` of IntegralWeylModulesOfGeneralLinearGroups
  §3.1 (whose `K = 2` check is `det(∂) det = 2`).
- `m = 3`, `𝕜 = ℝ`, `s = 0.7 + 0.3i`, at `X` with diagonal `(2, 1.5, 1.8)` and `X₁₂ = 0.3`,
  `X₁₃ = −0.2`, `X₂₃ = 0.4`: both sides are `0.2757006575 + 0.9769803895i`.
- `m = 3`, `𝕜 = ℂ`, `s = 0.7 + 0.3i`, at `X` with the same diagonal and `X₁₂ = 0.3 + 0.1i`,
  `X₁₃ = −0.2 + 0.25i`, `X₂₃ = 0.4 − 0.15i`: both sides are `0.9183845215 + 2.0573255871i`.
- Negative control: the complex identity with the real product `s (s + ½)` fails at `s = 1`
  (`2 ≠ 3/2`); `θ` must be `d/2` of the field.

## Layer 2: Riesz integrals, Riemann–Liouville and Kober integrals

### 2.1 Riesz densities

- **The convolution law of Riesz densities** (`coneConv_rieszDensity`): for `Re a, Re b > r`
  and every `X` in `Herm 𝕜 m`, `Y ↦ R_a(X − Y) R_b(Y)` is integrable on `0 < Y < X` and
  `R_a * R_b = R_(a + b)` (Faraut–Korányi, Theorem VII.2.2 (ii), p. 133).
- The Laplace transform of `rieszDensity a` on the tube is `Δ(Z)^(−a)`, that is
  `exp(−a tubeLogDet (tubePoint S T))`, for `Re a > r` (Faraut–Korányi, Corollary VII.1.3,
  pp. 124–125).

*Proof route.* Off the cone both sides vanish, since `coneInterval X` is empty when `X` is not
positive definite. On the cone, the vector beta integral with constant exponents `p = a`, `q = b`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2, with integrability from its unscaled form and the
congruence of §2.2) gives `Γ_m(a) Γ_m(b)/Γ_m(a + b) Δ(X)^(a + b − h)`; the generalized power with
constant exponent is `detPow`. The transform is §4.3 of the same roadmap divided by `Γ_m(a)`, which
does not vanish for `Re a > r`.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.2, 4.3.

**Checks.**
- `m = 1`: `R_a(x) = x^(a − 1)/Γ(a)` on `(0, ∞)`, and `∫₀^x R_a(x − y) R_b(y) dy` at `a = 1.4`,
  `b = 0.7`, `x = 1.7` is `1.71301219366033`, the value of `R_(2.1)(1.7)`
  (adaptive quadrature).
- `rieszDensity a X = 0` for `X` not positive definite, and the Laplace transform at `S = I` is
  `1`.
- Negative control: with Faraut–Korányi's gamma function `2^((n − m)/2) Γ_m(a)` against the
  coordinate measure, the transform at `S = I` is `2^(−(n − m)/2)`, which is `1/√2` at `m = 2`,
  `𝕜 = ℝ`: measure and gamma function must be normalized together.

### 2.2 The Riemann–Liouville integral

- **The semigroup law** (`rlInt_add`): for `Re a, Re b > r` and `f` integrable on every interval
  `0 < Y < X` of the cone, for almost every `X` in the cone the integral defining `I^a (I^b f)(X)`
  converges absolutely and `I^a I^b f(X) = I^(a + b) f(X)` (Herz, p. 487, citing Gårding;
  Mathai–Provost–Haubold, Exercise 5.7.3, p. 378, for the Weyl integral of the real cone).
- **The Laplace multiplier** (`laplace_rlInt`): for `Re a > r`, if the Laplace integral of `f`
  converges absolutely at `S` then so does that of `I^a f`, and
  `𝓛(I^a f)(S + iT) = Δ(S + iT)^(−a) 𝓛f(S + iT)` (Gindikin 1964, Proposition 3.1, p. 33, in Fourier
  form; Faraut–Korányi, Corollary VII.1.3, pp. 124–125).
- `I^a (R_b) = R_(a + b)` is 2.1; in particular `I^a 1 = Γ_m(h)/Γ_m(a + h) Δ^a` (take `b = h`).

*Proof route.* `rlInt_add`: Tonelli on `|R_a(X − Y)| |R_b(Y − Z)| |f(Z)|` over `0 < Z < Y < X`,
with the inner integral in `Y` evaluated by 2.1 at `Re a`, `Re b`, gives
`∫_(0<Z<X) |f(Z)| R_(Re a + Re b)(X − Z) dZ` up to a constant; this is finite for almost every `X`
(again by Tonelli over an interval `0 < X < X₁`), and Fubini with 2.1 gives the law.
`laplace_rlInt`: the convolution theorem (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.4) with the
transform of 2.1; `Damped (rieszDensity a) S` holds by the convergence criterion of §3.1 of that
roadmap at `S = I` and the congruence of its §2.2.

*Needs:* 2.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.1, 4.4; Mathlib
`MeasureTheory.integral_prod`, `MeasureTheory.lintegral_prod`.

**Checks.**
- `m = 1`: `rlInt a f` is Tau Ceti's `TauCeti.fractionalIntegral` at real `a > 0` for `f`
  supported in `[0, ∞)`, and `rlInt_add` is the classical semigroup law, which
  FractionalCalculusAndMittagLeffler §1.1 states on the half-line.
- `m = 2`, `𝕜 = ℝ`, `X = ((2, 0.5), (0.5, 1))`, `a = 2.6`: quasi-Monte Carlo quadrature of
  `Δ(X)^(−a) I^a 1 (X)` gives `0.034996`, and `Γ₂(3/2)/Γ₂(4.1) = 0.034997`.
- Negative control: the scalar value `Γ(1)/Γ(1 + a) = 0.26903` (the formula without `h`) is
  wrong at `m = 2`.
- Negative control: the hypothesis `Re a > r` cannot be weakened to `Re a > 0`: at `m = 2`,
  `𝕜 = ℝ`, `a = ½ = r`, the kernel is `Δ(X − Y)^(−1)` and `∫_(0<Y<I) Δ(I − Y)^(−1) dY` diverges
  (the beta value `Γ₂(p)Γ₂(h)/Γ₂(p + h)` has a pole at `p = ½` through `Γ(p − ½)`).

### 2.3 Kober integrals

For `X` in the cone,
`K⁺_(u,a) f(X) = Δ(X)^(−u−a) Γ_m(a)⁻¹ ∫_(0<Y<X) Δ(Y)^u Δ(X − Y)^(a − h) f(Y) dY` and
`K⁻_(u,a) f(X) = Δ(X)^u Γ_m(a)⁻¹ ∫_(Y>X) Δ(Y)^(−u−a) Δ(Y − X)^(a − h) f(Y) dY` (Mathai 2014, (1.2)
and (1.1), p. 313, complex, in this order; Mathai 2024, (5.1)–(5.4), pp. 26–27, real and complex;
Mathai–Provost–Haubold, (5.7.5), p. 368, (5.7.11), p. 371, (5.7a.5), p. 375, and (5.7a.10), p. 377;
Mathai–Haubold 2008, Definitions 2.6.1 and 2.6.2, p. 112, at `m = 1`).

- **Kober integral of the first kind on powers** (`koberLeft_detPow`): for `Re a > r`,
  `Re (u + s + h) > r` and `X` in the cone, the integrand is integrable and
  `K⁺_(u,a) Δ^s = Γ_m(u + s + h)/Γ_m(u + s + h + a) Δ^s` (Mathai 2014, §3, special case 1,
  p. 317, complex).
- **Kober integral of the second kind on powers** (`koberRight_detPow`): for `Re a > r`,
  `Re (u − s) > r` and `X` in the cone, the integrand is integrable and
  `K⁻_(u,a) Δ^s = Γ_m(u − s)/Γ_m(u − s + a) Δ^s` (Mathai 2014, §3, p. 317, complex, with
  `γ = −s`).
- `K⁺_(u,a) f = Δ^(−u−a) I^a (Δ^u f)`, so 2.2 transfers to `K⁺`.

*Proof route.* First kind: the vector beta integral of GammaBetaAndLaplaceIntegralsOnMatrixCones
§3.2 with constant exponents `p = u + s + h`, `q = a` gives
`Γ_m(u + s + h) Γ_m(a)/Γ_m(u + s + h + a) Δ(X)^(u + s + a)`. Second kind: the substitution
`Y = X^(1/2)(I + T)X^(1/2)` (congruence, §2.2 of that roadmap, Jacobian `Δ(X)^h`) turns the integral
into `Δ(X)^(s − u) ∫_Ω Δ(T)^(a − h) Δ(I + T)^(−(a + u − s)) dT`, the beta integral of the second
kind (§3.3) with parameters `a` and `u − s`.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones §§2.2, 3.2, 3.3.

**Checks.**
- `m = 1`: at `x = 1.7`, `a = 1.4`, `u = 0.3`, `s = 0.6`, quadrature gives
  `K⁺ x^s = 0.492773371573`, the value of `Γ(u + s + 1)/Γ(u + s + 1 + a) x^s`; at `u = 1.1`,
  `s = 0.2`, `K⁻ x^s = 1.018481135826`, the value of `Γ(u − s)/Γ(u − s + a) x^s` (Mathai–Haubold
  2008, Theorems 2.6.1 and 2.6.2, pp. 112–113, in Mellin form).
- `m = 2`, `𝕜 = ℝ`, `X = ((2, 0.5), (0.5, 1))`: `K⁺` at `(u, a, s) = (0.3, 2.6, 0.9)` gives
  `0.0041463069` against `0.0041463074`; `K⁻` at `(4, 2.6, 0.5)` gives `0.00100276964` against
  `0.00100276962`.
- `m = 2`, `𝕜 = ℂ`, `X = ((2, 0.5 + 0.3i), (0.5 − 0.3i, 1))`: `K⁺` at `(0.3, 3.2, 0.9)` gives
  `3.92360 × 10⁻⁴` against `3.92362 × 10⁻⁴`; `K⁻` at `(5, 3.2, 0.5)` gives `4.34955 × 10⁻⁵` against
  `4.34954 × 10⁻⁵`.
- Negative control: with `v = u + s` in place of `u + s + h` the first-kind value is `1.2593` at
  `m = 1` and `0.157` at `m = 2`, `𝕜 = ℝ`, both wrong; for the second kind `v = u + s` gives
  `3.08 × 10⁻⁴` instead of `1.003 × 10⁻³`.
- `m = 1`, `u = 0`: `K⁻_(0,a) f = W^a(x^(−a) f)` for Tau Ceti's Weyl integral
  `TauCeti.weylFractionalIntegral`.

## Layer 3: Riesz distributions

### 3.1 The Cayley operator on distributions

- **Compatibility** (`cayleyDist_ofFun`): for `f` of class `C^m`, `cayleyDist` applied to the
  distribution of `f` is the distribution of `cayley f` (continuous, so locally integrable).
- `cayleyDist` maps distributions supported in a closed set to distributions supported in it.

*Proof route.* `partialDist i j` of the distribution of `f` is the distribution of `partialD i j f`
for `f` of class `C^1`, by integration by parts against test functions (each
`Distribution.lineDerivCLM` contributes `−T(∂_v φ)`, and `∫ (∂_v f) φ = −∫ f ∂_v φ` for compactly
supported `φ`); compose over the permutation terms. The support statement is
`Distribution.dsupport_lineDerivOp_subset` and the same argument for `mapCLM`.

*Needs:* 1.1; Mathlib `Distribution.ofFun`, `Distribution.ofFun_apply`,
`Distribution.lineDerivCLM`, `Distribution.mapCLM`, `Distribution.dsupport`.

**Checks.**
- `m = 1`: `cayleyDist T = T′`.
- `m = 1`: on `T = 1_(x>0)`, `cayleyDist T = δ`: `−∫₀^∞ φ′ = φ(0)`, value `1` for
  `φ(t) = e^(−t²) cos t`.
- `m = 0`: `cayleyDist` is the identity (one permutation, empty product).
- Negative control: without Mathlib's sign, `T ↦ T(∂_v φ)`, the same computation gives `−δ`.

### 3.2 Continuation, shift, `R_0 = δ` and support

- **Consistency** (`rieszDist_eq_pow`): for every `k ∈ ℕ` with `Re (a + k) > r`,
  `R_a = Δ(∂)^k R_(a + k)`; with `k = 0` and `Re a > r`, `R_a` is the distribution of the Riesz
  density (Faraut–Korányi, proof of Theorem VII.2.2, part (a), p. 133).
- **The shift** (`cayleyDist_rieszDist`): `Δ(∂) R_a = R_(a − 1)` for every complex `a`
  (Faraut–Korányi, Theorem VII.2.2 (ii), p. 133).
- **Holomorphy** (`differentiable_rieszDist`): `a ↦ R_a(φ)` is entire for every test function `φ`
  (Faraut–Korányi, Theorem VII.2.2 (i), p. 132; Gindikin 1964, Theorem 3.1, p. 31).
- **The Dirac mass** (`rieszDist_zero`): `R_0 = δ` (Faraut–Korányi, Theorem VII.2.2 (ii), p. 133).
- **Support** (`dsupport_rieszDist`): `R_a` is supported in the closed cone (Faraut–Korányi,
  p. 132, after Proposition VII.2.1).
- **The Fourier–Laplace formula** (prose target): for `S` in the cone, a real test function `ψ`
  and every complex `a`, `R_a(e^(−⟨S, ·⟩) ψ) = ∫ 𝓕ψ(ξ) Δ(S − 2πiξ)^(−a) dξ`, with Mathlib's
  normalization `𝓕ψ(ξ) = ∫ e^(−2πi⟨X, ξ⟩) ψ(X) dX` for the Frobenius inner product of the carrier
  and its trace-form volume, and `Δ(S − 2πiξ)^(−a) = exp(−a tubeLogDet (tubePoint S (−2πξ)))`. The
  integrand is bounded by `C (1 + ‖ξ‖)^N |𝓕ψ(ξ)|`, where `C` and `N` depend on `a` and on a compact
  set containing `S` but not on `ψ` (Faraut–Korányi, proof of Theorem VII.2.2, part (b), p. 133;
  Gindikin 1964, Proposition 3.1, p. 33, at a general base point).
- Corollaries: `R_1` is a fundamental solution, `Δ(∂) R_1 = δ` (Faraut–Korányi, Theorem VII.2.2
  (iii), p. 133); at `m = 1`, `R_(−k)` is the `k`-th derivative of `δ`.

*Proof route.* The key step is `cayleyDist (R_b) = R_(b − 1)` as distributions of functions when
`Re b > r + 1`. For `Re b > h + m` the density is of class `C^m` on all of `Herm 𝕜 m`, since
`Δ^(b − h)` and its derivatives of order `< m` vanish on the boundary of the cone, so 3.1 and 1.2
give it. Both sides, evaluated at a fixed test function, are holomorphic in `b` on the half-plane
`Re b > r + 1` (differentiation under the integral; `1/Γ_m` is entire), so the identity theorem
extends the equality to that half-plane. Induction on `k` gives `rieszDist_eq_pow`, and
`cayleyDist_rieszDist` follows by using the shift `k + 1` for `a − 1`. For holomorphy, on the
half-plane `Re a > h − k` the formula with fixed `k` gives `R_a(φ) = (−1)^(m k) ∫ R_(a+k) Δ(∂)^k φ`,
holomorphic there, and these half-planes cover `ℂ`. Fourier–Laplace formula: `e^(−⟨S, ·⟩) ψ` is a
test function; write `ψ(X) = ∫ e^(2πi⟨X, ξ⟩) 𝓕ψ(ξ) dξ` (Fourier inversion). For `Re a > r`, Fubini
and the transform of the density on the tube (2.1, at the point `S − 2πiξ`) give the formula. With
`τ` the eigenvalues of `S^(−1/2) T S^(−1/2)`, `|Δ(S − iT)| = Δ(S) ∏ |1 − iτ|` lies between `Δ(S)`
and `Δ(S) (1 + ‖S⁻¹‖ ‖T‖)^m`, and the argument of `Δ(S − iT)` is at most `m π/2` in absolute value,
which gives the bound; so the right side is entire in `a`, and holomorphy of both sides extends the
formula to all `a`. `R_0 = δ`: the formula at `S = I`, `a = 0`, with `ψ = e^(tr X) φ`, gives
`∫ 𝓕ψ = ψ(0) = φ(0)`. Support: the distribution of the density vanishes off the closed cone and
`cayleyDist` preserves supports (3.1).

*Needs:* 1.2, 2.1, 3.1; Mathlib `Distribution.delta`, `Distribution.dsupport_delta`,
`FourierTransform.fourier`, `MeasureTheory.Integrable.fourierInv_fourier_eq`,
`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`,
`hasFDerivAt_integral_of_dominated_of_fderiv_le`.

**Checks.**
- `m = 1`: `rieszShift ℝ 1 0 = 1`.
- `m = 1`: `R_0 = (d/dx) 1_(x>0) = δ`, value `1` on `φ(t) = e^(−t²) cos t`.
- `m = 1`: `R_(−1)(φ) = ∫₀^∞ φ″ = −φ′(0)`, both `0` for this even `φ`.
- `m = 1`, Fourier–Laplace formula at `S = 1`, `a = 1`:
  `∫₀^∞ e^(−x) ψ(x) dx = ∫ 𝓕ψ(ξ)/(1 − 2πiξ) dξ`, since `∫₀^∞ e^(−(1 − 2πiξ)x) dx = 1/(1 − 2πiξ)`.
- `m = 1`: `(d/dx) R_a = R_(a − 1)` at `a = 2.3`, `x = 0.8`: both `1.0420935766`.
- `rieszShift`: over `ℝ` at `m = 2` (`h = 3/2`) it is `2` at `a = 0`, `0` at `a = 2`, and `1` at
  `a = 1`, where `k = 0` is also admissible (`Re a = 1 > r = ½`); `rieszDist_eq_pow` covers both.
- `m = 0`: `Herm 𝕜 0` is a point and the density is `1`.
- `m = 0`: `R_a = δ` for every `a`, consistent with `rieszDist_zero`.
- Negative control: the density formula at `a = 0` is the zero function, because Mathlib's
  `Γ(0) = 0` and `x / 0 = 0`; the continuation is needed to get `δ`.

## Layer 4: the Riemann–Liouville integral of complex order

### 4.1 Definition and consistency

- **Consistency** (`rlOp_eq_iterate`): for `f` with `IsConeSupported f` and every `k ∈ ℕ` with
  `Re (a + k) > r`, `I^a f(X) = ∫_Ω (Δ(∂)^k f)(X − Y) R_(a + k)(Y) dY`; with `k = 0` and
  `Re a > r` this is the classical integral `∫_Ω f(X − Y) R_a(Y) dY` (Gindikin 1964, Definition
  3.1 and Theorem 3.1, p. 31, adapted by reflection: Gindikin's operators act on rapidly
  decreasing functions and integrate over `λ + V`; Faraut–Korányi, p. 132, M. Riesz's operators).
- `I^a f(X) = R_a(χ f(X − ·))` for any test function `χ` equal to `1` near the compact set where
  `Y` and `X − Y − X₀` are both in the closed cone (real and imaginary parts separately).

*Proof route.* For fixed `X` the function `Y ↦ f(X − Y)` is smooth and vanishes unless `Y ≤ X − X₀`,
so on the closed cone it has compact support; multiplying by `χ` makes it a test function, and the
integral against `R_(a + k)` is the pairing of 3.2, which is independent of `k` by
`rieszDist_eq_pow`, after `k` integrations by parts.

*Needs:* 3.2.

**Checks.**
- `m = 1`: for `f` smooth and supported in `[x₀, ∞)`,
  `I^a f(x) = Γ(a)⁻¹ ∫_(x₀)^x (x − t)^(a − 1) f(t) dt` for `a > 0` (the Riemann–Liouville
  integral with lower limit `x₀`), and `I^(−1) f = f′`.
- `X = X₀`, `m ≥ 1`: `I^a f(X₀) = 0`, since `X₀ − Y − X₀ = −Y` is in the closed cone only for
  `Y = 0`. (At `m = 0` the cone is a point and `I^a f = f`, as in 3.2.)
- Negative control, `m ≥ 1`: for `f = 1` on all of `Herm 𝕜 m` (not cone-supported) the integral
  `∫_Ω R_a(Y) dY` diverges for every `a` with `Re a > r`, so the support condition is needed.

### 4.2 Group law and shift

- **`I^0` is the identity** (`rlOp_zero`) (Gindikin 1964, (3.24), p. 35, and Proposition 3.3,
  pp. 36–37, adapted by reflection).
- **The group law** (`rlOp_add`): `I^b f` is again smooth and supported in `X₀ + Ω̄`, and
  `I^a I^b f = I^(a + b) f` for all complex `a, b` (Faraut–Korányi, Theorem VII.2.2 (ii),
  `R_a * R_b = R_(a + b)`, p. 133; Gindikin 1964, (3.23), p. 35, and Proposition 3.3, pp. 36–37,
  adapted by reflection).
- **The shift** (`cayley_rlOp`): `Δ(∂) I^a f = I^a Δ(∂) f = I^(a − 1) f` (Herz, p. 487, citing
  Gårding, for `D I^δ = I^(δ − 1)`).
- Corollaries: `I^(−k) = Δ(∂)^k` on the class, and `I^a` is a bijection of the class with inverse
  `I^(−a)`.

*Proof route.* `rlOp_zero` is `rieszDist_zero` through 4.1. `cayley_rlOp`: differentiate under the
integral in the formula of 4.1 (the integrand has compact support in `Y`), which gives
`I^a Δ(∂) f`, and use `rieszDist_eq_pow` with one more shift. `rlOp_add`: smoothness and support
are differentiation under the integral and the cone inequality `X − Y − X₀ ≥ 0`, `Y ≥ 0`. The law,
in four steps. (1) For `Re a, Re b > r`, Fubini and 2.1. (2) For fixed `b` with `Re b > r`, both
sides are `R_a` applied to a fixed function (4.1), so holomorphy in `a` (3.2) extends the law to
all `a`. (3) For fixed `a`, choose `k` with `Re (a + k) > r`; by `cayley_rlOp` and
`rlOp_eq_iterate` the left side is `∫_Ω I^(b − k) f(X − Y) R_(a + k)(Y) dY`. On a half-plane
`Re b > h − k′`, the formula of 4.1 with fixed `k′` writes `I^b f(Z)` as a parameter integral whose
integrand is holomorphic in `b`, compactly supported in `Y` for `Z` in a compact set, and bounded
by an integrable function locally uniformly in `(b, Z)` (since `|Δ^(b+k′−h)| = Δ^(Re b+k′−h)` and
`1/Γ_m` is continuous); so `(b, Z) ↦ I^b f(Z)` is holomorphic in `b` and locally bounded, and the
left side is holomorphic in `b`. (4) The right side is holomorphic in `b` by step (3) with `a = 0`
replaced by `a + b`, that is, by 4.1 and 3.2; the identity theorem in `b` gives the law for all
`a, b`. No two-variable argument is needed.

*Needs:* 2.1, 3.2, 4.1.

**Checks.**
- `m = 1`: `I^(−1) I^1 f = f` (`(d/dx) ∫_(x₀)^x f = f`) and `I^1 I^(−1) f = f` because `f(x₀) = 0`.
- `m = 1`, `f(x) = e^(−1/x)` for `x > 0` and `0` otherwise (smooth, supported in `[0, ∞)`):
  `I^½ I^½ f(1)` and `I^1 f(1) = ∫₀¹ e^(−1/t) dt` are both `0.148495506776`
  (adaptive quadrature).
- Negative control: `Δ(∂) I^a = I^(a + 1)` (the wrong direction) fails at `m = 1`, `a = 1`:
  `(d/dx) ∫_(x₀)^x f = f ≠ I^2 f`.

## Layer 5: Gindikin's positivity theorem and rank

### 5.1 Gram measures at the discrete points

- **`R_(θ j)` is a Gram measure** (`rieszDist_theta_mul`): for every `j ∈ ℕ` the Gram measure
  `π^(−θ j m) (A ↦ Aᴴ A)_* dA` on `j × m` matrices is locally finite and represents `R_(θ j)`
  (Faraut–Korányi, Proposition VII.2.4 and Lemma VII.2.5, p. 135, with `N = d j m`, and
  Proposition VII.2.3, p. 134).
- **Rank** (`ae_rank_gramMeasure`): almost every matrix for the Gram measure has rank `min(j, m)`
  (Faraut–Korányi, Proposition VII.2.3, p. 134: the orbit of rank `j − 1` is null).
- **Support** (`support_gramMeasure`): the closed support is the set of positive semidefinite
  matrices of rank at most `j` (Faraut–Korányi, Proposition VII.2.3, p. 134).
- For `j ≥ m` the Gram measure is `R_(θ j)` with its density, the polar coordinates of
  GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5; for `j = 0` it is `δ`.

*Proof route.* Representation: for a test function `φ = e^(−tr X) ψ`, Fourier inversion of `ψ` and
Fubini give `∫ φ d(Gram) = ∫ 𝓕ψ(ξ) π^(−θ j m) ∫ e^(−⟨I − 2πiξ, Aᴴ A⟩) dA dξ`; the inner integral is
a product of `j` Gaussian integrals in the rows of `A`, equal to `π^(θ j m) Δ(I − 2πiξ)^(−θ j)`
(first at real points by `integral_gaussian`, then by holomorphy in `ξ` on the tube), and the
Fourier–Laplace formula of 3.2 at `S = I`, `a = θ j` gives the same value. For general `𝕜`, `volume`
on `Fin j → Fin m → 𝕜` is the product of `measureSpaceOfInnerProductSpace` on `𝕜`, found through the
real inner product space structure of `RCLike`; at `𝕜 = ℂ` it is Lebesgue measure in the real and
imaginary parts (`Complex.volume_preserving_equiv_real_prod`), and the Gaussian integrals of the
rows are computed through that identification. Local finiteness: `‖Aᴴ A‖ ≤ R` bounds `‖A‖`. Rank:
Lebesgue measure on `j × m` matrices gives full rank almost surely (Tau Ceti
`MeasureTheory.Measure.ae_rank_eq_min`) and `rank (Aᴴ A) = rank A` (Mathlib
`Matrix.rank_conjTranspose_mul_self`). Support: Lebesgue measure has full support, so the support of
the image is the closure of the range of `gramH` (Tau Ceti
`MeasureTheory.Measure.support_map_eq_closure_range`); the range is the closed set of positive
semidefinite matrices of rank at most `j` (diagonalize and take `j` scaled eigenvector rows; Mathlib
`Matrix.posSemidef_conjTranspose_mul_self`).

*Remark.* Over `ℝ` the rank and support agree with those of the Gaussian Gram law of
StandardDistributions §6.4, whose exact rank and support are Tau Ceti's
`TauCeti.Probability.ae_rank_eq_wishartGramMeasure` and
`TauCeti.Probability.support_wishartGramMeasure_of_posDef`; that law differs from the Gram measure
by the density `e^(−tr X)` and a constant; the statement for `j ≥ m` is also the polar coordinates
of GammaBetaAndLaplaceIntegralsOnMatrixCones §3.5.

*Needs:* 3.2; Mathlib `integral_gaussian`, `MeasureTheory.Measure.support`,
`Matrix.rank_conjTranspose_mul_self`, `Matrix.posSemidef_conjTranspose_mul_self`; Tau Ceti
`MeasureTheory.Measure.ae_rank_eq_min`, `MeasureTheory.Measure.support_map_eq_closure_range`.

**Checks.**
- `m = 2`, `j = 1`, `𝕜 = ℝ`, `S = ((1.3, 0.4), (0.4, 0.9))`: Gauss–Hermite quadrature of
  `∫ e^(−tr(S Aᵀ A)) dA` gives `3.126001527 = π Δ(S)^(−½)`.
- `m = 2`, `j = 1`, `𝕜 = ℂ`, `S = ((1.3, 0.4 + 0.2i), (0.4 − 0.2i, 0.9))`: it gives
  `10.17484990 = π² Δ(S)^(−1)`.
- Negative control: the constant `π^(j m)` instead of `π^(θ j m)` over `ℝ` gives `9.82` instead of
  `3.126`.
- `j = 0`: `Fin 0 → Fin m → 𝕜` is a point and the Gram measure is `δ`, matching `rieszDist_zero`.
- `m = 2`, `𝕜 = ℝ`, `j = 1`: the Monte Carlo mean of `x₁₁` under the Gram law tilted by
  `e^(−tr X)` is `0.502`, against `θ = ½` from 5.2.
- `m = 2`, `𝕜 = ℝ`, `j = 1`: the Monte Carlo mean of `Δ` is `0.000`, against `0` from 5.2 (rank
  one).

### 5.2 Moments and Gindikin's theorem

- **Moments of the Riesz probability laws** (`integral_leadingMinor_rieszDensity`): for
  `Re a > r` and `0 ≤ k ≤ m`, `∫ e^(−tr X) Δ_k(X) R_a(X) dX = ∏_(i<k) (a − θ i)`.
- **The representing measure** (`lintegral_exp_pairing_of_rieszDist_eq`): if a locally finite
  measure `μ` represents `R_a` for real `a`, then `μ` is carried by the closed cone and
  `∫ e^(−⟨S, X⟩) dμ = Δ(S)^(−a)` for `S` in the cone (Faraut–Korányi, p. 137, the paragraph
  before Theorem VII.3.1).
- **Gindikin's theorem** (`rieszDist_eq_measure_iff`): for `m ≥ 1` and real `a`, `R_a` is
  represented by a locally finite measure if and only if `a = θ j` for some `0 ≤ j ≤ m − 1` or
  `a > θ (m − 1)` (Faraut–Korányi, Theorem VII.3.1, p. 137; Gindikin 1975, Theorem 1 and the
  example after it, p. 50).
- Corollaries: at `S = I`, `e^(−tr X) μ` is a probability measure; the moments `∏_(i<k) (a − θ i)`
  hold for the representing measure at every `a` of the set; and the law `e^(−tr X) R_a` is a
  probability measure exactly on this set.

*Proof route.* Moments: the generalized power with exponents `a + 1` in the first `k` places and `a`
after is `Δ_k Δ^a`, so the gamma integral (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1) gives
`Γ_m` of that vector over `Γ_m(a)`, which telescopes to `∏_(i<k) Γ(a + 1 − θ i)/Γ(a − θ i)`.
Representing measure: support from `dsupport_rieszDist` and the regularity of locally finite
measures on `Herm 𝕜 m`. Transform: fix `S` in the cone and a test function `χ` with `0 ≤ χ ≤ 1` and
`χ = 1` near `0`, and put `ψ_R = χ(·/R)`, so `𝓕ψ_R(ξ) = R^n 𝓕χ(Rξ)` with `n` the real dimension.
Then `∫ e^(−⟨S, X⟩) ψ_R dμ` tends to `∫ e^(−⟨S, X⟩) dμ` by monotone convergence (along `R = 2^k` for
a radially decreasing `χ`), while by the Fourier–Laplace formula of 3.2 it equals
`∫ 𝓕χ(η) Δ(S − 2πiη/R)^(−a) dη`, which tends to `χ(0) Δ(S)^(−a) = Δ(S)^(−a)` by dominated
convergence, with the bound of 3.2 uniform in `R ≥ 1`. Sufficiency: 5.1 for `a = θ j`, the density
for `a > r`. Necessity (a route through moments, not that of Faraut–Korányi, who induct on the rank
with Theorem VII.3.2 and Lemma VII.3.3, p. 138): if `μ` represents `R_a`, apply `Δ_k(−∂_S)` at
`S = I` to `∫ e^(−⟨S, X⟩) dμ = Δ(S)^(−a)`, with `Δ_k(∂)` the leading-block operator of 1.1
(differentiation under the integral, `μ` carried by the closed cone; by the symbol of 1.1,
`Δ_k(−∂_S)` multiplies `e^(−⟨S, X⟩)` by `Δ_k(X)`); the left side is `∫ e^(−tr X) Δ_k dμ ≥ 0` since
`Δ_k ≥ 0` on positive semidefinite matrices; the right side is a polynomial in `a` (chain rule),
equal to `∏_(i<k) (a − θ i)` for `a > r` by the moments, hence for all `a`. If `a < 0`, `k = 1`
gives `a ≥ 0`, a contradiction; if `θ (j − 1) < a < θ j` with `1 ≤ j ≤ m − 1`, then `k = j + 1 ≤ m`
gives a product with exactly one negative factor.

*Needs:* 1.1 (for `Δ_k(∂)` on the leading block), 3.2 (with the Fourier–Laplace formula), 5.1;
GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1.

**Checks.**
- Monte Carlo moments of the Gram law (`a = θ ν`) tilted by `e^(−tr X)`, over `ℝ`, `m = 3`, `a = 2`:
  `(E Δ₁, E Δ₂, E Δ₃) = (2.004, 3.002, 3.019)` against `(2, 3, 3)`.
- The same over `ℂ`, `m = 3`, `a = 4`: `(4.001, 12.009, 23.984)` against `(4, 12, 24)`.
- Comparison with StandardDistributions §§6.4–6.5: over `ℝ` the law `e^(−tr X) R_(n/2)` is the
  Wishart law with `n` degrees of freedom and scale `S = I/2`. Its mean `n S` has `(1, 1)` entry
  `n/2`, the `k = 1` moment `a` (§6.4); its determinant moment (§6.5)
  `2^m det(S) Γ_m(n/2 + 1)/Γ_m(n/2)` is `∏_(i<m) (n/2 − i/2)`, the `k = m` moment. At `m = 3`,
  `n = 4` both give `2` and `3`.
- `m = 1`: the set is `[0, ∞)`, and `R_a = x^(a − 1)/Γ(a) dx` for `a > 0`, `δ` at `0`.
- Negative control (the gap): over `ℝ`, `m = 3`, `a = 0.7 ∈ (½, 1)`, the moments are
  `(0.7, 0.14, −0.042)`, so `R_(0.7)` is not a positive measure although `a > 0`; over `ℂ`, `m = 3`,
  `a = 1.4 ∈ (1, 2)` gives `Δ₃`-moment `−0.336`.
- Negative control: without `[NeZero m]` the theorem fails at `m = 0`, where `R_a = δ` for every
  `a`, while the right side is false (`Fin 0` is empty and `θ (0 − 1) < a` fails for `a ≤ −θ`).

## Downstream consumers

- The Euler-type integral representations of HypergeometricFunctionsOfMatrixArgument and
  GaussAndConfluentFunctionsOfMatrixArgument, and Bessel functions of matrix argument, can use the
  Riemann–Liouville and Kober integrals (2.2, 2.3) and the Laplace multiplier (2.2); neither of
  those roadmaps consumes this one.
- Matrix-variate distributions and latent roots can use the Riesz probability laws, their moments
  and Gindikin's set (5.2), and the Gram measures with their rank and support (5.1) for singular
  Wishart laws in both fields.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here and every statement of `Suggested.lean` is proved.

Owned here: the Cayley operator on functions and distributions and the Bernstein identity
(Layer 1, 3.1); the Riesz densities as a convolution family and the Riemann–Liouville integral of
the cone in the classical range (2.1, 2.2); the Kober integrals of both kinds and their action on
powers (2.3); the Riesz distributions with their continuation, shift, value at `0` and support
(3.2); the Riemann–Liouville integral of complex order and its group law (Layer 4); Gram measures
on `Herm 𝕜 m`, the moments of the Riesz laws and Gindikin's theorem (Layer 5).

**Not owned here.**
- The carrier, the coordinate measure, the gamma and beta integrals, polar coordinates, the
  Laplace transform with holomorphy, uniqueness and the transform of powers, and the cone
  convolution with its convolution theorem are GammaBetaAndLaplaceIntegralsOnMatrixCones
  (*Conventions* and Layers 2–4); this roadmap copies its definitions and consumes §§2.2, 3.1,
  3.2, 3.3, 3.5, 4.3 and 4.4.
- The Capelli identity for a general `K × K` matrix is in Tau Ceti
  (`Matrix.quantumMinor_mulLeft_X_mul_transpose_pderiv_eq_mulLeft_det_comp_columnDet`) and is a
  step of [IntegralWeylModulesOfGeneralLinearGroups][IWM] §3.1; a remark in 1.2 uses it for a
  second proof in the complex model.
- The real Gaussian Gram law is [StandardDistributions][SD] §6.4, whose exact rank and support are
  Tau Ceti's `TauCeti.Probability.ae_rank_eq_wishartGramMeasure` and
  `TauCeti.Probability.support_wishartGramMeasure_of_posDef`; here they are a check of the real
  case of 5.1, which is owned for both fields.
- The mean and the real-power determinant moments of the real Wishart law are StandardDistributions
  §6.4 (mean) and §6.5 (determinant moments). At scale `I/2` they are the `k = 1` and `k = m` cases
  of the moments of 5.2 over `ℝ` for `a = n/2 > r`; the target `integral_leadingMinor_rieszDensity`
  covers every leading minor, both fields and complex `a`, and 5.2 compares the overlap with
  §§6.4–6.5 in a Check.
- The scalar Riemann–Liouville and Weyl integrals are in Tau Ceti
  (`TauCeti.fractionalIntegral`, `TauCeti.weylFractionalIntegral`); the scalar fractional calculus
  of the half-line, with Caputo derivatives and Mittag-Leffler functions, belongs to
  FractionalCalculusAndMittagLeffler. Here `m = 1` is a check.
- Zonal polynomials of matrix argument and their Laplace and beta integrals are
  ZonalPolynomialsOfMatrixArgument and are not used here.

## Exact supplier contracts

### From Mathlib

- `Distribution.ofFun`, `Distribution.ofFun_apply` (requires local integrability),
  `Distribution.lineDerivCLM`, `Distribution.mapCLM`, `Distribution.delta`,
  `Distribution.dsupport`, `Distribution.dsupport_delta`, `TestFunction`: distributions on an open
  subset of a finite-dimensional real normed space (3.1, 3.2).
- `selfAdjointPart`, `fderiv`: the directions and partial derivatives of 1.1.
- `hasFDerivAt_integral_of_dominated_of_fderiv_le`: differentiation under the integral (1.2, 3.2,
  4.2).
- `FourierTransform.fourier`, `MeasureTheory.Integrable.fourierInv_fourier_eq`: the Fourier
  transform and Fourier inversion (3.2, 5.1, 5.2).
- `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`: the identity theorem (1.2, 3.2, 4.2).
- `MeasureTheory.integral_prod`, `MeasureTheory.lintegral_prod`: Fubini and Tonelli (2.2, 4.2).
- `Complex.Gamma_add_one`, `integral_gaussian`: the gamma recurrence and Gaussian integrals (5.1,
  5.2).
- `MeasureTheory.Measure.support`, `Matrix.rank_conjTranspose_mul_self`,
  `Matrix.posSemidef_conjTranspose_mul_self`: support of a measure and Gram matrices (5.1).

### From Tau Ceti

- `Matrix.quantumMinor_mulLeft_X_mul_transpose_pderiv_eq_mulLeft_det_comp_columnDet`
  (`TauCeti/Algebra/Lie/GeneralLinear/QuantumMinor/Capelli.lean`): the Capelli identity
  `det(x) det(∂) = ` the column-ordered Capelli determinant of the polarisation operators, for a
  `K × K` matrix of variables over a commutative ring (used only in the remark of 1.2).
- `MeasureTheory.Measure.ae_rank_eq_min`
  (`TauCeti/MeasureTheory/Measure/Matrix/Basic.lean`): a matrix with an absolutely continuous law
  has full rank almost surely (5.1).
- `MeasureTheory.Measure.support_map_eq_closure_range`
  (`TauCeti/MeasureTheory/Measure/Support.lean`): the support of a continuous image of a
  full-support measure (5.1).
- `TauCeti.Probability.wishartGramMeasure`, `TauCeti.Probability.ae_rank_eq_wishartGramMeasure`,
  `TauCeti.Probability.support_wishartGramMeasure_of_posDef`
  (`TauCeti/Probability/Distributions/Wishart/`): the real Gaussian Gram law, in a remark of 5.1.
- `TauCeti.fractionalIntegral` (`TauCeti/Analysis/MellinTransform/FractionalIntegral.lean`) and
  `TauCeti.weylFractionalIntegral` (`TauCeti/Analysis/Calculus/WeylFractionalIntegral.lean`): the
  scalar integrals, as checks at `m = 1` (2.2, 2.3).
- `Matrix.selfAdjointConjugate`, `MeasureTheory.lintegral_comp_selfAdjointConjugate`
  (`TauCeti/LinearAlgebra/Matrix/Hermitian/Congruence.lean`,
  `TauCeti/MeasureTheory/Measure/HermitianMatrix/Jacobian.lean`): congruence, through
  GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2 (2.3).

### From GammaBetaAndLaplaceIntegralsOnMatrixCones

- *Conventions*: the definitions `Herm`, `theta`, `coneDim`, `dimDivRank`, `posCone`,
  `coneInterval`, `hdet`, `leadingMinor`, `detPow`, `pairing`, `etr`, `coordVolume`,
  `coneGammaVec`, `coneGamma`, `toComplex`, `tubePoint`, `tubeLogDet`, `laplace`, `Damped` and
  `coneConv`, and the instance `hermFiniteDimensional` (verbatim copies).
- §2.2: the congruence change of variables for `coordVolume` (2.1, 2.3).
- §3.1: the gamma integral `∫ etr X Δ_s(X) d_*X = Γ_m(s)` for `Re sⱼ > θ (j − 1)`, and the
  recurrence `Γ_m(a + 1) = Γ_m(a) ∏ⱼ (a − θ (j − 1))` for `a` off the points `θ (j − 1)` (1.2,
  2.2, 5.2).
- §3.2: the vector beta integral on `0 < Y < X` for `X` in the cone and `Re pⱼ, Re qⱼ > θ (j − 1)`,
  with integrability from the unscaled form (2.1, 2.3).
- §3.3: the beta integral of the second kind for `Re a, Re b > θ (m − 1)` (2.3).
- §3.5: polar coordinates of `l × m` matrices for `l ≥ m` (5.1, `j ≥ m`).
- §4.3: the transform of `Δ^(a − h)` on the tube, `Γ_m(a) exp(−a tubeLogDet (S + iT))`, for `S` in
  the cone and `Re a > θ (m − 1)` (1.2, 2.1, 3.2).
- §4.4: the convolution theorem, for `f` and `g` with absolutely convergent Laplace integrals at
  `S` (2.2).

### From [StandardDistributions][SD]

- §6.4: the real Gaussian Gram law (the remark of 5.1) and the mean of the real Wishart law (a
  Check of 5.2).
- §6.5: the determinant moments of the real Wishart law (a Check of 5.2).

## Beyond this roadmap

- Vector-indexed Riesz distributions `R_s`, `s ∈ ℂ^m`, and Gindikin's full theorem on their
  positivity (Faraut–Korányi, Theorem VII.2.6, p. 136, and Theorem VII.3.2, p. 138; Gindikin 1975,
  Theorem 1).
- Convolution of distributions as an operation on `𝓓'`, which Mathlib does not have; here the
  convolution law is the group law of Layer 4.
- The quaternionic model and the exceptional cone of `3 × 3` octonionic matrices, and abstract
  symmetric cones (Faraut–Korányi, Chapter VII in general).
- The Riesz distributions in the Dunkl setting for a general Jack parameter (Rösler), in
  eigenvalue form. JackIntegralTransforms §1.2a has the Dunkl–Laplace transform of the density in
  its absolutely convergent range (Rösler 2020, Theorem 5.2); the continuation to distributions and
  its positivity set are beyond this roadmap.
- Index laws of the Kober integrals (`K⁺_(u,a) K⁺_(u+a,b) = K⁺_(u,a+b)` and the second-kind
  analogue), which hold on powers by 2.3 but whose matrix form for general `f` is not proved in the
  sources read.
- Fractional derivatives of Caputo type and matrix-argument Mittag-Leffler functions.

## Prior formalization

The Lean project [lean-SFMAT](https://github.com/bjbraams/lean-SFMAT) (Apache 2.0), commit
`2e824fb`, works with real symmetric matrices. It states the Cayley operator identity
(`SFMAT/GammaBeta/Differentiation.lean`), the Riesz convolution (`SFMAT/GammaBeta/Integrals.lean`,
`SFMAT/Laplace/Analysis.lean`), the Kober integrals of powers (`SFMAT/Laplace/Powers.lean`) and
Gindikin's characterization in probability form (`SFMAT/Distributions/Characterization.lean`),
but proves none of these targets without `sorry`.

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `a598bd8b`,
proves in `DLMF/MatrixArgument/`, of the topics of this roadmap, only the convolution theorem of
the Laplace transform, which GammaBetaAndLaplaceIntegralsOnMatrixCones owns (§4.4); nothing on the
Cayley operator, Riesz distributions, Kober integrals or positivity.

## References

The locators refer to these editions; page numbers are printed page numbers.

- J. Faraut and A. Korányi, *Analysis on Symmetric Cones*, Oxford Mathematical Monographs, Oxford
  University Press, 1994.
- S. G. Gindikin, Analysis in homogeneous domains, *Russian Mathematical Surveys* 19 (1964),
  no. 4, 1–89 (English translation).
- S. G. Gindikin, Invariant generalized functions in homogeneous domains, *Functional Analysis and
  Its Applications* 9 (1975), 50–52 (English translation).
- C. S. Herz, Bessel functions of matrix argument, *Annals of Mathematics* 61 (1955), 474–523.
- A. M. Mathai, Evaluation of matrix-variate gamma and beta integrals as multiple integrals and
  Kober fractional integral operators in the complex matrix-variate case, *Applied Mathematics
  and Computation* 247 (2014), 312–318.
- A. M. Mathai, An overview of recent developments on functions of matrix argument, *Journal of
  the Ramanujan Society of Mathematics and Mathematical Sciences* 11 (2024), no. 2, 1–38.
- A. M. Mathai and H. J. Haubold, *Special Functions for Applied Scientists*, Springer, 2008.
- A. M. Mathai, S. B. Provost and H. J. Haubold, *Multivariate Statistical Analysis in the Real
  and Complex Domains*, Springer, 2022 (open access).
