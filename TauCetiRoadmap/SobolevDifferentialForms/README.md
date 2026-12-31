# Roadmap: Sobolev spaces of differential forms and the L² de Rham complex

**Summary.** Mixed formulations, Maxwell's equations and Hodge Laplacians use spaces of differential
forms in which only the exterior derivative, not the full gradient, need be square integrable. In
dimension at least two, `sign x₁ dx₁` has weak exterior derivative zero although it has no weak
derivative. This roadmap builds the Sobolev theory of differential forms on a Euclidean domain, the
L² de Rham complex with its Hodge decomposition, and Picard's compactness theorem on bounded
Lipschitz domains.

Forms are real valued on an open set `Ω ⊆ ℝⁿ` with Lebesgue measure, and `1 ≤ p ≤ ∞`, with `p = ∞`
included unless a statement says `p < ∞`. Covectors carry the Gram inner product
`⟪α, β⟫ = ∑_I α(e_I) β(e_I)` over the standard basis, not Mathlib's operator norm; the two norms
differ for `k ≥ 2`. The space `WᵖΛᵏ(Ω)` consists of the `Lᵖ` forms of degree `k` whose weak exterior
derivative, defined by duality, is again in `Lᵖ`. With the graph norm it is a Banach space, with
Hilbert case `HΛᵏ(Ω) := W²Λᵏ(Ω)`. For `p < ∞`, the space `WᵖΛᵏ₀(Ω)` of forms with zero boundary
values is the closure of the test forms.

The first main theorem is abstract. Let `d₀ : W₀ → W₁` and `d₁ : W₁ → W₂` be closed, densely defined
operators between real Hilbert spaces, with the range of `d₀` inside the kernel of `d₁`. Then `W₁`
is the orthogonal sum of the closures of the ranges of `d₀` and of `d₁*` and the harmonic space
`ker d₁ ∩ ker d₀*`. The range of `d₁` is closed exactly when some constant `c` gives
`‖u‖ ≤ c ‖d₁ u‖` for every `u` in the domain of `d₁` orthogonal to its kernel. If the intersection
of the domains of `d₁` and `d₀*`, with its graph norm, embeds compactly into `W₁`, the ranges of
`d₀` and `d₁` are closed and the harmonic space is finite dimensional.

The second says that the L² de Rham complex is a Hilbert complex in this sense, with `d` defined on
`HΛᵏ(Ω)` and also on `HΛᵏ₀(Ω)`. Let `H*Λᵏ(Ω)` be the `L²` forms whose Hodge star lies in `HΛⁿ⁻ᵏ(Ω)`,
and `H*Λᵏ₀(Ω)` those with Hodge star in `HΛⁿ⁻ᵏ₀(Ω)`. The adjoint of `d` on `HΛᵏ⁻¹₀(Ω)` is the
codifferential `δ` on `H*Λᵏ(Ω)`, and the adjoint of `d` on `HΛᵏ⁻¹(Ω)` is `δ` on `H*Λᵏ₀(Ω)`. So the
dual of each complex is the codifferential complex of the other.

The third is Picard's theorem: on a bounded Lipschitz domain, `HΛᵏ₀(Ω) ∩ H*Λᵏ(Ω)` and
`HΛᵏ(Ω) ∩ H*Λᵏ₀(Ω)` embed compactly into `L²Λᵏ(Ω)`. With the first theorem, both complexes then have
closed ranges and finite-dimensional harmonic spaces. The Poincaré inequality `‖u‖ ≤ c ‖du‖` holds
on `HΛᵏ(Ω) ∩ (ker d)ᗮ` and on `HΛᵏ₀(Ω) ∩ (ker d)ᗮ` with a non-explicit constant, and the abstract
Hodge Laplacian is well posed. On a plane annulus, the harmonic `1`-forms of the complex on `HΛᵏ`
form a space of dimension one containing `dθ`.

The roadmap builds on Tau Ceti's Gram inner product and Hodge star of alternating forms. In degree
zero `WᵖΛ⁰(Ω)` is the scalar Sobolev space `W^{1,p}(Ω)`, with the same norm; that space, Lipschitz
domains and Rellich's theorem are specified by the PDE roadmap and already in Tau Ceti. Gauss–Green
with the outward normal and traces of BV functions come from the GeometricMeasureTheory roadmap.
FiniteElementExteriorCalculus uses the weak complex for conforming assembly and Hodge approximation.

The first layer fixes the pointwise geometry and `d` on test forms, and the second defines the weak
exterior derivative. The third builds the spaces, their zero-boundary versions and the adjoints of
`d`. The fourth shows that pullback by a `C¹` diffeomorphism `Φ` with `DΦ` and `DΦ⁻¹` bounded, or a bi-Lipschitz
homeomorphism, preserves `WᵖΛᵏ`, with norm bounds, and commutes with `d`. The fifth relates the spaces to the
boundary through Gauss–Green: traces, Green's formula and gluing. The sixth proves the abstract
theorems and applies them. The seventh reduces a Lipschitz domain to the cube `Q = (0,1)ⁿ` by
bi-Lipschitz pullback, which puts a weight into the codifferential; the sixth layer's
weight-independence theorem removes it. On `Q`, the Gaffney identity puts the coefficients of every
form in `HΛᵏ₀ ∩ H*Λᵏ` into `W^{1,2}(Q)`, and Rellich's theorem concludes.

## Conventions

- **Setting.** `n : ℕ`, `E := EuclideanSpace ℝ (Fin n)`, Lebesgue measure; `Ω :
  TopologicalSpace.Opens E`,
  bounded where stated. A `k`-form is a function `E → Covector n k`, with conditions on `Ω`.
- **Exponents.** `p : ℝ≥0∞` with `[Fact (1 ≤ p)]`, as for `TauCeti.W1p`; every statement covers `p =
  ∞` unless
  it says `p < ∞`. In exponents `1/p` is `0` at `p = ∞`.
- **Orientation and volume.** `vol` sends the wedge of the standard basis to `1`. This is
  `Orientation.volumeForm` of the standard orientation, by `Orientation.volumeForm_robust`, exactly
  and not up
  to a factor.
- **Codifferential.** On `k`-forms, `δ := (−1)^{n(k+1)+1} ⋆ d ⋆`, equivalent to `⋆δω = (−1)^k d⋆ω`
  (Arnold–Falk–Winther 2006, (2.7)).
- **Lean names.** The names below live in `TauCetiRoadmap.SobolevDifferentialForms` in
  `Suggested.lean`.

## Layer 1: pointwise geometry and test forms

### 1.1 Covectors

Mathlib's norm on `E [⋀^Fin k]→L[ℝ] ℝ` is the operator norm, which is not a Hilbert norm, so the Hilbert
structure lives on a type wrapper: `Covector n k` is a one-field structure around `E [⋀^Fin k]→L[ℝ] ℝ` in the
shape of Mathlib's `WithLp`, with `toCovector` and `ofCovector`. It carries the `NormedAddCommGroup`,
`InnerProductSpace ℝ` and `FiniteDimensional ℝ` instances induced by the musical map
`Covector.toExteriorPower` into `⋀[ℝ]^k E`, which is `TauCeti.alternatingFormEquiv` inverted, so its inner
product is `TauCeti.alternatingFormInner`. It is injective (`injective_toExteriorPower`).

`LᵖΛᵏ(Ω) := Lp (Covector n k) p (volume.restrict Ω)`, a Banach space, and a Hilbert space for `p = 2`.

Its API: the musical map is a surjective isometry; for the standard orthonormal basis
`⟪α, β⟫ = ∑_I α(e_I) β(e_I)` (`TauCeti.alternatingFormInner_eq_sum`); every linear isometry of `E` acts
isometrically; a two-sided comparison with the operator norm, with constants in `n, k`.

*Needs:* Tau Ceti `TauCeti.alternatingFormEquiv`, `TauCeti.alternatingFormInner`; Mathlib
`LinearMap.BilinForm.bijective_exteriorPower`.

**Checks.**

- `n = 4`, `k = 2`, `α = e¹∧e² + e³∧e⁴`: Gram norm `√2`, operator norm `1`, so the two norms differ
  for `k ≥ 2`.
- `k = 1`: `⟪α, β⟫ = ∑ᵢ α(eᵢ) β(eᵢ)` is the Euclidean dual pairing, and the two norms coincide.
- `k = 0`: one term, `α() β()`. `k > n`: the sum is empty and `Covector n k` is zero.

### 1.2 The Hodge star and the codifferential

The star `⋆ : Covector n k ≃ₗᵢ[ℝ] Covector n l` for `k + l = n` is `Orientation.formHodgeStar` of the standard
orientation of `E`, transported along §1.1, whose laws are `Orientation.wedge_formHodgeStar_apply`,
`Orientation.formHodgeStar_formHodgeStar` and `Orientation.alternatingFormInner_formHodgeStar`. On forms it acts
pointwise. On a smooth `k`-form, `δ` is the codifferential of the Conventions.

*Needs:* §1.1; Tau Ceti `Orientation.formHodgeStar`; Mathlib `Orientation.volumeForm_robust`.

**Checks.**

- `n = 2`, `k = 1`: `⋆e₁ = e₂`, `⋆e₂ = −e₁`, so `⋆⋆ = −1 = (−1)^{1·1}`.
- `n = 2`, `k = 1`: `δ(f dx₁ + g dx₂) = −(∂₁f + ∂₂g)`.
- `vol(e₁, …, eₙ) = 1` for the standard basis, and `⟪vol, vol⟫ = 1` in the Gram inner product.

### 1.3 `d` on test forms

`TestFunction.extDerivCLM` is `d` on `𝓓(Ω, E [⋀^Fin k]→L[ℝ] ℝ)`, with `d ∘ d = 0`
(`TestFunction.extDerivCLM_extDerivCLM`). Through `ofCovector`, which is a linear homeomorphism in finite
dimension, it acts on `𝓓(Ω, Covector n k)`. Define the test-form codifferential `δ` from §1.2, and prove the adjointness
`∫ ⟪dφ, ψ⟫ = ∫ ⟪φ, δψ⟫` on test forms (Arnold–Falk–Winther 2006, (2.8)).

*Needs:* §1.1, §1.2; Tau Ceti `TestFunction.extDerivCLM`.

**Checks.**

- `k = 0`, `φ` a bump on `ℝ`: `dφ = φ′ dx`, `δ(ψ dx) = −ψ′`, and adjointness is integration by
  parts.
- `k = n`: `d = 0`, since the target `Covector n (n+1)` is zero.
- `n = 2`, `k = 0`: `ddφ = (∂₁∂₂φ − ∂₂∂₁φ) dx₁∧dx₂ = 0`.

### Examples

`ℝ²` with `α = dx₁`, `⋆α = dx₂`, and `d` on test functions and test `1`-forms.

### Dependencies

Mathlib's exterior powers and `extDeriv`; Tau Ceti's Gram inner product and Hodge star of
alternating forms.

## Layer 2: the weak exterior derivative

### 2.1 Definition

`HasWeakExtDerivOn Ω u w`, for `u, w` locally integrable on `Ω`: for every `ψ ∈ 𝓓(Ω, ℝ)` and `v :
Fin (k+1) → E`,
`∫ ψ x · w x v = − ∑ j, (−1)^j ∫ u x (Fin.removeNth j v) · fderiv ℝ ψ x (v j)`.

Its API: uniqueness a.e.; linearity; agreement with Mathlib's `extDeriv` for `C¹` forms; if
`TauCeti.HasWeakFDerivOn volume Ω u U` then `HasWeakExtDerivOn Ω u w` with `w` the alternatization
of `U` by
`ContinuousAlternatingMap.alternatizeUncurryFin`, the two being equivalent for `k = 0`; the
equivalent duality
formulation against the test forms of §1.3 through `δ`; locality (restriction to open subsets and
gluing over an open
cover).

The converse to the alternatization fails for `1 ≤ k ≤ n − 1`, with `n ≥ 2`: `sign x₁ dx₁ ∧ dx₂ ∧ ⋯
∧ dx_k` has weak
exterior derivative `0` and no weak derivative.

*Needs:* §1.1, §1.3; Tau Ceti `HasWeakFDerivOn`; Mathlib
`ContinuousAlternatingMap.alternatizeUncurryFin`.

**Checks.**

- `k = 0`, `v = (v₀)`: the identity is `∫ ψ w(v₀) = −∫ u ∂_{v₀}ψ`, the weak directional derivative.
- `k = 1`, smooth `u`, `v = (v₀, v₁)`: the right side is `∫ ψ [∂_{v₀} u(v₁) − ∂_{v₁} u(v₀)]`,
  Mathlib's `extDeriv`.
- `u = sign x₁ dx₁`, `n ≥ 2`: `du = ∂₁ sign(x₁) dx₁∧dx₁ = 0`, while `∂₁ sign x₁ = 2δ(x₁) ∉ L¹_loc`.

### 2.2 `d ∘ d = 0`

`HasWeakExtDerivOn.ae_eq_zero`: if `HasWeakExtDerivOn Ω u w` and `HasWeakExtDerivOn Ω w z` then `z =
0` a.e. Every weak
exterior derivative is therefore weakly closed.

*Needs:* §2.1.

**Checks.**

- `k = 0`, `u ∈ W^{1,1}_loc`: `∫ z(v₀, v₁) ψ = ∫ u (∂_{v₀}∂_{v₁} − ∂_{v₁}∂_{v₀}) ψ = 0`.
- `u` smooth: this is `extDeriv_extDeriv`.
- `k + 2 > n`: the target is zero and the conclusion is vacuous.

### 2.3 Leibniz rule with smooth factors

`d(φ ∧ u) = dφ ∧ u + (−1)^j φ ∧ du` for a smooth bounded `j`-form `φ` with bounded derivative, with
`ContinuousAlternatingMap.wedge`, Tau Ceti's wedge of forms, normalized by `1 / (k! l!)`.

*Needs:* §2.1; Tau Ceti `ContinuousAlternatingMap.wedge`.

**Checks.**

- `j = 0`: `d(φ u) = dφ ∧ u + φ du`.
- `φ = 1`: both sides are `du`.
- `n = 1`, `j = 0`, `u = x`, `φ = x`: `d(x²) = 2x dx`.

### Examples

`u = |x|` on `(−1,1)`, `du = sign x dx`, with `d(sign x dx) = 0` in top degree.

### Dependencies

Layer 1; Tau Ceti weak derivatives.

## Layer 3: the spaces `WᵖΛᵏ(Ω)`

### 3.1 Definition

`WᵖΛᵏ(Ω) := {u ∈ LᵖΛᵏ(Ω) | ∃ w ∈ LᵖΛᵏ⁺¹(Ω), HasWeakExtDerivOn Ω u w}` as the closed subspace of `Lᵖ`
jets valued in
`WithLp 2 (Covector n k × Covector n (k+1))`, with the graph norm, as `TauCeti.W1p`. It is a Banach
space; `d` is bounded
into `LᵖΛᵏ⁺¹(Ω)` with range in the kernel of `d` on `WᵖΛᵏ⁺¹(Ω)`. `HΛᵏ(Ω) := W²Λᵏ(Ω)` is a Hilbert
space with
`⟪u, v⟫ + ⟪du, dv⟫`.

*Needs:* §2.1, §2.2; Tau Ceti `W1p` as the pattern.

**Checks.**

- `Ω = (0,1)`, `k = 0`, `p = 2`, `u = x`: `‖u‖² = 1/3 + 1`.
- `u = 1_{(1/2,1)}`, `k = 0`: not in `W²Λ⁰`.
- `u = sign(x₁ − 1/2) dx₁` on the unit square, `k = 1`: in `HΛ¹` with `du = 0`.

### 3.2 Zero boundary values

For `p < ∞`, `WᵖΛᵏ₀(Ω)` is the closure of test forms and `HΛᵏ₀(Ω) := W²Λᵏ₀(Ω)`; `d` maps `WᵖΛᵏ₀`
into `WᵖΛᵏ⁺¹₀`; extension
by zero is an isometry `WᵖΛᵏ₀(Ω) → WᵖΛᵏ(E)` commuting with `d`.

*Needs:* §1.3, §3.1; Tau Ceti `Wkp0.extendByZeroₗᵢ` as the pattern.

**Checks.**

- `Ω = (0,1)`, `k = 0`: `x(1−x)` belongs and `1` does not.
- `Ω = (0,1)`, `k = 1 = n`: `HΛ¹₀ = L²Λ¹`, since test forms are dense in `L²`.
- `Ω = E`: `WᵖΛᵏ₀ = WᵖΛᵏ` by cutoff and mollification.

### 3.3 Density

For `p < ∞`, `C^∞(Ω) ∩ WᵖΛᵏ(Ω)` is dense in `WᵖΛᵏ(Ω)` for every open `Ω`, by the Meyers–Serrin
argument with mollification
commuting with `d` on interior subdomains.

*Needs:* §2.3, §3.1; Tau Ceti `Wkp.dense_contDiffOn_representatives` as the pattern.

**Checks.**

- `k = 0`: this is Meyers–Serrin.
- `u = sign(x₁) dx₁` on the unit ball: mollifiers in `x₁` converge in `HΛ¹` although `u` has no weak
  derivative.
- `p = ∞`, `k = 0`, `u = |x|`: no smooth approximation in norm, so `p < ∞` is load-bearing.

### 3.4 `d` as an unbounded operator and its adjoints

`d` is a closed operator `LᵖΛᵏ(Ω) → LᵖΛᵏ⁺¹(Ω)` with domain `WᵖΛᵏ(Ω)` (`LinearPMap`,
`LinearPMap.IsClosed`), densely defined
for `p < ∞`. Define `H*Λᵏ(Ω) := {u ∈ L²Λᵏ(Ω) | ⋆u ∈ HΛⁿ⁻ᵏ(Ω)}` and `H*Λᵏ₀(Ω) := {u ∈ L²Λᵏ(Ω) | ⋆u ∈
HΛⁿ⁻ᵏ₀(Ω)}`, with the weak
`δ`. The adjoint of `d` with domain `HΛᵏ⁻¹₀(Ω)` is `δ` on `H*Λᵏ(Ω)`, and the adjoint of `d` with
domain `HΛᵏ⁻¹(Ω)` is `δ` on
`H*Λᵏ₀(Ω)` (Arnold–Falk–Winther 2006, (2.10)–(2.11); 2010, Theorem 4.1).

*Needs:* §1.2, §1.3, §3.2, §3.3; Mathlib `LinearPMap.adjoint`.

**Checks.**

- `Ω = (0,1)`, `k = 1`: `d` on `H¹₀` has adjoint `−d/dx` on `H¹`.
- `Ω = (0,1)`, `k = 1`: `d` on `H¹` has adjoint `−d/dx` on `H¹₀`.
- `Ω = E`: the two adjoints coincide.

### 3.5 Degree zero and top degree

`WᵖΛ⁰(Ω) = W^{1,p}(Ω)` with equal norms (with `TauCeti.W1p volume Ω p`), `WᵖΛ⁰₀(Ω) = W^{1,p}_0(Ω)`
for `p < ∞`
(with `TauCeti.W1p0`), and `WᵖΛⁿ(Ω) = LᵖΛⁿ(Ω)`.

*Needs:* §1.1, §2.1, §3.1, §3.2; Tau Ceti `W1p`, `W1p0`.

**Checks.**

- `Covector n 0 ≅ ℝ` and `Covector n 1 ≅ E` isometrically, with jets `WithLp 2` on both sides, so
  the norms are equal.
- `k = n`, `u ∈ L¹_loc`: `∑_j (−1)^j u_x(removeNth j v) ℓ(v_j) = (ℓ ∧ u_x)(v) = 0`, an `(n+1)`-form
  on `ℝⁿ`.
- `Ω = (0,1)`: `WᵖΛ¹ = Lᵖ`, while `sign(x − 1/2)` is not in `WᵖΛ⁰`.

### 3.6 Divergence in degree `n − 1`

For a field `g` with weak derivative `G` (`TauCeti.HasWeakFDerivOn volume Ω g G`), the weak divergence is
`x ↦ tr (G x)`, as in `HasWeakFDerivOn.integral_inner_gradient_eq_neg_integral_smul_trace`. Then the `(n−1)`-form
`⋆` of the `1`-form `x ↦ ⟪g x, ·⟫` has weak exterior derivative `tr G · vol`. The weak `d` in degree `n − 1` itself
needs no weak derivative of `g`.

*Needs:* §1.2, §2.1; Tau Ceti `HasWeakFDerivOn.integral_inner_gradient_eq_neg_integral_smul_trace`.

**Checks.**

- `n = 2`: `⋆g♭ = g₁ dx₂ − g₂ dx₁`, and `d⋆g♭ = (∂₁g₁ + ∂₂g₂) dx₁∧dx₂`.
- `n = 1`: `d(g) = g′ dx`.
- `g = id` on `ℝⁿ`: `tr G = n`.

### 3.7 Weak divergence without a full weak derivative

On an oriented open subset `Ω` of `ℝⁿ`, `n ≥ 1`, take a locally integrable vector field `g`
and locally integrable scalar `f`. Prove that `d(⋆g♭) = f vol` weakly if and only if `g`
has weak divergence `f`. The theorem
[`Orientation.hasWeakExtDerivOn_covectorHodgeStar_iff_hasWeakDivergenceOn`](https://github.com/TauCetiProject/TauCeti/blob/38ecd6e11b535a4ee1ec5b05e4ee2c1908dacd99/TauCeti/Analysis/Sobolev/DifferentialForm/Divergence.lean)
realizes this equivalence. Identify the scalar tests in both directions. Since
`dφ ∧ ⋆g♭ = ⟪∇φ, g⟫ vol`, the weak exterior equation on every smooth compactly supported
scalar `φ` reads `∫_Ω f φ = −∫_Ω ⟪g, ∇φ⟫`. This recovers §3.6 when the full derivative exists.

*Needs:* §1.2, §2.1; IncompressibleFluids §1.1; Tau Ceti `HasWeakDivergenceOn`.

**Checks.** On `(−1,1)²` take `g(x,y) = (0, sign x)`. Its divergence and the weak exterior
derivative of `−sign(x) dx` vanish. The distributional x-derivative of its second component
is twice line measure on the vertical axis.

### Examples

`Ω = (0,1)`, with `WᵖΛ⁰ = W^{1,p}`, `WᵖΛ¹ = Lᵖ`, and `d` the derivative.

### Dependencies

Layers 1 and 2; Tau Ceti `W1p`, `W1p0`.

## Layer 4: pullback and change of variables

### 4.1 Pullback

For a `C¹` diffeomorphism `Φ : Ω' → Ω` with `‖DΦ‖, ‖DΦ⁻¹‖ ≤ L`, the pullback `Φ^* u` maps `WᵖΛᵏ(Ω)`
to `WᵖΛᵏ(Ω')`, commutes with
the weak `d`, and has explicit norm bounds in `n, k, p, L`. For affine `F x = B x + b` with `B`
invertible:
`‖F^* u‖_{LᵖΛᵏ(F⁻¹ Ω)} ≤ ‖B‖^k |det B|^{−1/p} ‖u‖_{LᵖΛᵏ(Ω)}`.

The same holds for a bi-Lipschitz homeomorphism `Φ : Ω' → Ω` with Lipschitz constants `≤ L` for `Φ`
and `Φ⁻¹`, with `DΦ` defined
a.e. by Rademacher's theorem: `Φ^*` maps `WᵖΛᵏ(Ω)` to `WᵖΛᵏ(Ω')` and, for `p < ∞`, `WᵖΛᵏ₀(Ω)` to
`WᵖΛᵏ₀(Ω')`, commutes with the
weak `d`, and has norm bounds in `n, k, p, L`. Picard, Chapter 3, pp. 161–162, proves `p = 2`; the
`Lᵖ` case is this roadmap's, by the same estimate: pointwise `|Φ^* u| ≤ L^k |u ∘ Φ|` and the change of
variables with `|det DΦ| ≥ L^{−n}` a.e.

*Needs:* §3.1, §3.2, §3.3; Mathlib Rademacher's theorem and change of variables; Tau Ceti `W1p.compL` for
`k = 0`.

**Checks.**

- `B = 2·Id`, any `u`: `(F^* u)(x) = 2^k u(2x + b)`, and `‖F^* u‖_p = 2^k 2^{−n/p} ‖u‖_p`, an
  equality.
- `Φ = id`: the identity.
- `k = 0`, `Φ(x) = 2x`, `u = x`: `F^* u = 2x`, with `d(F^* u) = F^*(du) = 2 dx`.

### Examples

Affine maps of the cube `Q = (0,1)ⁿ`, and the map `(s, t) ↦ (s, t − |s|)` onto a half-space.

### Dependencies

Layer 3; Mathlib's Rademacher theorem.

## Layer 5: traces, Green's formula and gluing

### 5.1 Tangential trace of continuous forms

For a bounded Lipschitz domain `Ω` and a form `u` continuous on `closure Ω`, the tangential trace
`tr u` on `frontier Ω` is the
restriction of `u x` to the approximate tangent space, defined `μHE[n−1]`-a.e. through the outward
normal of G6.

*Needs:* §1.1; Tau Ceti `Set.IsLipschitzDomainWith`; GeometricMeasureTheory Layer 6.

**Checks.**

- `Ω = (0,1)²`, `u = dx₂`: on `{0} × (0,1)`, `tr u = dx₂`; on `(0,1) × {0}`, `tr u = 0`.
- `k = 0`: the trace is the restriction.
- `k = n`: the trace vanishes, as the tangent space has dimension `n − 1`.

### 5.2 Green's formula

For `u` a `k`-form and `φ` an `(n−k−1)`-form, both Lipschitz on `closure Ω` of a bounded Lipschitz
domain:
`∫_Ω du ∧ φ + (−1)^k ∫_Ω u ∧ dφ = ∫_{∂Ω} tr u ∧ tr φ` (the boundary integral against `μHE[n−1]` and
the outward normal), from
G6's integration by parts applied to the components (Arnold–Falk–Winther 2006, §2).

*Needs:* §2.3, §3.1, §5.1; GeometricMeasureTheory Layer 6.

**Checks.**

- `n = 1`, `k = 0`, `Ω = (0,1)`, `u = x`, `φ = 1`: `1 + 0 = [x]₀¹ = 1`.
- `n = 2`, `k = 0`, `φ = g♭` rotated: the divergence theorem.
- Compactly supported `u` in `Ω`: the boundary term vanishes, recovering §1.3's adjointness.

### 5.3 Weak characterization of zero trace

For bounded Lipschitz `Ω` and `p < ∞`: `u ∈ WᵖΛᵏ₀(Ω)` if and only if `u ∈ WᵖΛᵏ(Ω)` and
`∫_Ω du ∧ φ + (−1)^k ∫_Ω u ∧ dφ = 0` for every `(n−k−1)`-form `φ` smooth on a neighbourhood of
`closure Ω`, not necessarily compactly supported in `Ω`.

*Needs:* §3.2, §3.3, §5.2; Tau Ceti `W1p.ker_frontierTrace` for `k = 0`.

**Checks.**

- `Ω = (0,1)`, `k = 0`, `u = x(1−x)`: `[x(1−x) φ]₀¹ = 0` for every `φ`.
- `u = 1`, `φ = x`: `0 + 1 ≠ 0`, so `u` is excluded.
- `k = n`: the identity is empty, since `φ` has negative degree, and `WᵖΛⁿ₀ = Lᵖ`.

### 5.4 Gluing across interfaces

Let `Ω` be open and `Ω₁, …, Ω_m ⊆ Ω` pairwise disjoint bounded Lipschitz domains with `Ω ⊆ ⋃ closure
Ωᵢ`. Let `u ∈ LᵖΛᵏ(Ω)` be
Lipschitz on each `closure Ωᵢ`, as a restriction. Then `u ∈ WᵖΛᵏ(Ω)`, with weak derivative the
piecewise classical `du` a.e., if and
only if on every shared boundary piece `frontier Ωᵢ ∩ frontier Ωⱼ ∩ Ω` the tangential traces from
`Ωᵢ` and `Ωⱼ` agree `μHE[n−1]`-a.e.
For `k = 0`, with §3.5, a function Lipschitz on each piece is in `W^{1,p}(Ω)` if and only if its
traces agree on interfaces, from G6's
BV gluing and `W1p.frontierTrace`.

*Needs:* §3.5, §5.1, §5.2; GeometricMeasureTheory Layer 6.

**Checks.** With `Ω₁ = (−1,0) × (0,1)`, `Ω₂ = (0,1) × (0,1)`, and `Ω` the interior of their closure:

- `u = sign(x₁) dx₁`: tangential traces are both `0` on the interface, and `u ∈ HΛ¹(Ω)` with `du =
  0`.
- `u = sign(x₁) dx₂`: tangential part jumps, `du` has a singular part, and `u ∉ HΛ¹(Ω)`.
- `k = 0`, `u = |x₁|` belongs and `u = sign x₁` does not.

### Examples

The two half-cubes of §5.4 in dimension `3`, with `dx₁`, `dx₂` and piecewise constant coefficients.

### Dependencies

Layers 1 to 3; Tau Ceti's Lipschitz domains and trace; GeometricMeasureTheory G6.

## Layer 6: the L² de Rham complex as a Hilbert complex

### 6.1 Abstract Hilbert complexes

For closed densely defined `d₀ : W₀ →ₗ.[ℝ] W₁`, `d₁ : W₁ →ₗ.[ℝ] W₂` between Hilbert spaces with
`rangePMap d₀ ≤ kerPMap d₁`
(Arnold–Falk–Winther 2010, §3.1.3, (14)–(16); 2006, Theorems 2.1–2.3 and (2.18); Brüning–Lesch as a
work), with
`harmonic d₀ d₁ := kerPMap d₁ ⊓ kerPMap d₀*`, prove:

- `hodge_decomposition`: `W₁ = closure (range d₀) ⊕ harmonic d₀ d₁ ⊕ closure (range d₁*)`,
  orthogonally;
- `isClosed_range_iff_poincare`: `range d₁` is closed if and only if `‖u‖ ≤ c ‖d₁ u‖` for `u ∈ dom
  d₁ ∩ (ker d₁)ᗮ`;
- `CompactProperty.isClosed_range`: if `dom d₁ ∩ dom d₀*`, with its graph norm, embeds compactly
  into `W₁`, the ranges of `d₀` and
  `d₁` are closed and the harmonic space is finite dimensional;
- `compactProperty_iff_weight` (Picard, Lemma 2, p. 157; Lim–Sprekeler–Waurick, Theorem 2.11): for a
  bounded, self-adjoint,
  uniformly positive `ε` on `W₁`, the compactness property holds for `d₀*` if and only if it holds
  for the adjoint
  `d₀*_ε = d₀* ∘ ε` of `d₀` with respect to `⟪ε ·, ·⟫`. The proof compares the two orthogonal
  decompositions
  `W₁ = closure (range d₀) ⊕ ker d₀*` and its `ε` version; Lim–Sprekeler–Waurick prove one
  direction, and the same statement for
  `ε⁻¹` gives the other;
- the dual complex, and the abstract Hodge Laplacian and its well-posedness when the ranges are
  closed and the harmonic spaces are
  finite dimensional.

*Needs:* Mathlib `LinearPMap`, `LinearPMap.IsClosed`, `LinearPMap.adjoint`.

**Checks.**

- `W₀ = 0`: the harmonic space is `ker d₁`, and the decomposition is `W₁ = 0 ⊕ ker d₁ ⊕ (ker d₁)ᗮ`.
- `d₁` diagonal on `ℓ²` with entries `1/m`: bounded, injective, with non-closed range, and no
  Poincaré constant.
- `ε = Id` and `ε = 2·Id`: both domains agree, so the weight statement is immediate.

### 6.2 The L² de Rham complex

`L²Λ⁰ → L²Λ¹ → ⋯ → L²Λⁿ` with domains `HΛᵏ(Ω)`, and the version with domains `HΛᵏ₀(Ω)`, are Hilbert
complexes; the dual complex of each is
the codifferential complex of the other, through §3.4.

*Needs:* §3.1, §3.2, §3.4, §6.1.

**Checks.** On `Ω = (0,1)`:

- domains `HΛᵏ`: `d` from `H¹` onto `L²`, with harmonic spaces of dimension `1, 0`, the constants in
  degree `0`;
- domains `HΛᵏ₀`: `d` from `H¹₀` onto mean-zero functions, with harmonic spaces of dimension `0, 1`,
  the constants in degree `1`;
- the dual of the first complex is the second, by §3.4.

### Examples

The interval of §6.2, and the operator `d₀ = 0`, `d₁ = id` on a Hilbert space.

### Dependencies

Layer 3; Mathlib's `LinearPMap`.

## Layer 7: compactness and closed range on bounded Lipschitz domains

The proof is Picard's: reduce to a model domain by a partition of unity and bi-Lipschitz pullback,
absorb the weight by §6.1, and prove the
model case by `H¹` regularity and Rellich. The model domain is `Q := (0,1)ⁿ`, this roadmap's choice
following Lim–Sprekeler–Waurick, where the
`H¹` regularity has an elementary proof by Fourier sine and cosine series.

### 7.1 Gaffney on the cube

Every `u ∈ HΛᵏ₀(Q) ∩ H*Λᵏ(Q)` has coefficients `u(e_I)` in `W^{1,2}(Q)` (`TauCeti.W1p volume Q 2`),
with
`∑_I ‖∇ u(e_I)‖² = ‖du‖² + ‖δu‖²` (Lim–Sprekeler–Waurick, Theorem 4.10, for `k = 1`; the general `k`
is this roadmap's, with the same
proof). The forms whose coefficient `u(e_I)` is a product of cosines in the directions of `I` and
sines in the others, so that the tangential part
vanishes on every face, span a common core for `d` on `HΛᵏ₀(Q)` and `δ` on `H*Λᵏ(Q)`; on that core
the identity follows by integrating by parts,
and it extends by closedness. Hence `HΛᵏ₀(Q) ∩ H*Λᵏ(Q) ↪ L²Λᵏ(Q)` is compact, by `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith` applied to each coefficient.

*Needs:* §3.2, §3.4; Tau Ceti `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith`.

**Checks.**

- `n = 2`, `k = 1`, `a₁ = cos(πm₁x₁) sin(πm₂x₂)`, `a₂ = sin(πm₁′x₁) cos(πm₂′x₂)`: the difference of
  the two sides is
  `2∫(∂₁a₁ ∂₂a₂ − ∂₁a₂ ∂₂a₁)`, a boundary term that vanishes on all four sides.
- `k = 0`: `H¹₀(Q)` with the identity `‖∇u‖² = ‖du‖²`.
- `k = n`: `H¹(Q)` through `⋆`, with `δ` the gradient.

### 7.2 Lipschitz charts are bi-Lipschitz cubes

Every chart region of a domain satisfying `Set.IsLipschitzDomainWith`, the part of an open product cylinder above
a Lipschitz graph, is the image of `Q` under a
bi-Lipschitz homeomorphism of `E`, with constants in terms of the chart's Lipschitz constant and
dimensions. Every bounded Lipschitz domain is covered by
finitely many open sets `Uᵢ` such that each `Uᵢ ∩ Ω` is a bi-Lipschitz image of `Q`.

*Needs:* Tau Ceti `Set.IsLipschitzDomainWith`.

**Checks.**

- Graph `ξ = 0`: the map is affine.
- Graph `ξ = |s|`: `(s, t) ↦ (s, t − |s|)` is bi-Lipschitz with constant bounded by `2`.
- `Ω = Q`: `Q` is its own image under the identity.

### 7.3 Compact embedding (Picard)

For a bounded Lipschitz domain `Ω`, `HΛᵏ₀(Ω) ∩ H*Λᵏ(Ω) ↪ L²Λᵏ(Ω)` is compact.

- Multiplication by a smooth partition of unity subordinate to §7.2's cover
  (`IsLipschitzDomainWith.exists_contDiff_partitionOfUnity`) is bounded on `HΛᵏ₀ ∩
  H*Λᵏ` (§2.3 for `d`, and through `⋆` for `δ`), which reduces
  the claim to a single `Uᵢ ∩ Ω`.
- The bi-Lipschitz pullback (§4.1) maps `HΛᵏ₀(Uᵢ ∩ Ω)` onto `HΛᵏ₀(Q)` and turns `δ` into a weighted
  codifferential, with weight `±⋆Φ^*⋆(Φ^*)⁻¹`, bounded and
  uniformly positive (Picard, Chapter 3, p. 162).
- §6.1's weight independence removes the weight, and §7.1 concludes.

*Needs:* §2.3, §3.4, §4.1, §6.1, §7.1, §7.2.

**Checks.**

- `k = 0`: `HΛ⁰₀ ∩ H*Λ⁰ = H¹₀`, compact into `L²` by Rellich.
- `k = n`: `HΛⁿ₀ ∩ H*Λⁿ ≅ H¹(Ω)`, as `d = 0` on `n`-forms, compact by `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith`.
- `Ω = Q`: this is §7.1, with no pullback.

### 7.4 Consequences

- Dual boundary conditions: `HΛᵏ(Ω) ∩ H*Λᵏ₀(Ω) ↪ L²Λᵏ(Ω)` is compact, by applying `⋆` to §7.3 in
  degree `n − k` (Picard, (2.3), p. 157).
- Weighted versions: both embeddings stay compact with `δ` taken with respect to any bounded,
  symmetric, uniformly positive measurable weight `ε`.
- On a bounded Lipschitz domain, both complexes of §6.2 have closed ranges and finite-dimensional
  harmonic spaces, the Poincaré inequality `‖u‖ ≤ c ‖du‖`
  holds on `HΛᵏ(Ω) ∩ (ker d)ᗮ` and on `HΛᵏ₀(Ω) ∩ (ker d)ᗮ` with a non-explicit constant, and the
  abstract Hodge Laplacian is well posed.

*Needs:* §6.1, §6.2, §7.3.

**Checks.**

- `Ω = (0,1)`: the harmonic spaces of §6.2, of dimensions `1, 0` and `0, 1`, are finite.
- `Ω` an annulus in `ℝ²`, `k = 1`, domains `HΛᵏ`: the harmonic space contains `dθ`, of dimension
  `1`.
- `ε = Id`: the weighted version is §7.3.

### Examples

The unit square with `k = 1`, and the annulus, using §7.4.

### Dependencies

Layers 2 to 6; Tau Ceti's Lipschitz domains and Rellich.

## Downstream consumers

FiniteElementExteriorCalculus §§1.1 and 3.2 use the Gram fibre, weak derivative and gluing theorem
for assembly. Its §3.3 uses the weak divergence equivalence of §3.7 here, its §6.3 uses weak
pullback for smoothing and its §§7.1 and 7.3 use Hodge theory and finite-dimensional harmonics
for cohomology and convergence. MixedAndNonconformingFiniteElements §8.1 uses the continuous
Poincaré inequality from §7.4 of this roadmap.

## Scope and ownership

This roadmap owns, for real-valued forms on open subsets of `EuclideanSpace ℝ (Fin n)`:

- Layer 1: the type `Covector n k` carrying the Gram inner product, `LᵖΛᵏ(Ω)`, the star and
  codifferential on it, and the adjointness of `d` and `δ` on test forms;
- Layers 2 and 3: the weak exterior derivative, `WᵖΛᵏ(Ω)`, `WᵖΛᵏ₀(Ω)`, `H*Λᵏ(Ω)`, the adjoints of
  `d`, density,
  the degree-zero and top-degree identifications, and the weak divergence link;
- Layer 4: pullback under `C¹` diffeomorphisms and bi-Lipschitz maps;
- Layer 5: tangential traces, Green's formula, the zero-trace characterization and gluing;
- Layer 6: abstract Hilbert complexes and the L² de Rham complex;
- Layer 7: the Gaffney identity on the cube, Lipschitz charts as bi-Lipschitz cubes, Picard's
  compactness and
  its consequences.

It leaves to named owners:

- the Gram inner product on alternating maps, their identification with exterior powers and the
  pointwise Hodge star to Tau Ceti;
- scalar Sobolev spaces, Lipschitz domains, the scalar trace and Rellich to PDE Lane A, implemented in
  Tau Ceti;
- Gauss–Green, BV traces and BV gluing to GeometricMeasureTheory G6;
- smooth forms and `extDeriv` to Mathlib, and forms on manifolds to DifferentialGeometry.

It does not contain the L² theory on Riemannian manifolds; the identification of the harmonic spaces
on a
Lipschitz domain with de Rham cohomology; boundary conditions on a part of the boundary; regularized
Poincaré
and Bogovskiĭ operators and explicit Poincaré constants; vector-field proxies (`H(curl)`, `H(div)`)
and Piola
transforms; the `Lᵖ` Hodge decomposition and closed range for `p ≠ 2`; fractional trace spaces; or
approximation
of forms by piecewise polynomial forms.

## Exact supplier contracts

### From Mathlib

All at the pinned Mathlib; file paths under `Mathlib/`.

- `extDeriv`, `extDeriv_extDeriv` (`Analysis/Calculus/DifferentialForm/Basic.lean`);
  `ContinuousAlternatingMap.alternatizeUncurryFin`
  (`Analysis/Normed/Module/Alternating/Uncurry/Fin.lean`).
- `exteriorPower.alternatingMapLinearEquiv` (`LinearAlgebra/ExteriorPower/Basic.lean`);
  `LinearMap.BilinForm.exteriorPower`, `LinearMap.BilinForm.bijective_exteriorPower`
  (`LinearAlgebra/ExteriorPower/BilinForm.lean`); the inner product on `⋀[ℝ]^k E`,
  `exteriorPower.inner_ιMulti_ιMulti`, `OrthonormalBasis.exteriorPower`
  (`Analysis/InnerProductSpace/ExteriorPower.lean`).
- `Orientation.volumeForm_robust` (`Analysis/InnerProductSpace/Orientation.lean`).
- `LinearPMap`, `LinearPMap.IsClosed` (`Topology/Algebra/Module/LinearPMap.lean`),
  `LinearPMap.adjoint`,
  `LinearPMap.IsFormalAdjoint` (`Analysis/InnerProductSpace/LinearPMap.lean`).
- `Lp`, `WithLp`, Rademacher's theorem, mollification and the Lebesgue change of variables.

### From Tau Ceti

All on Tau Ceti's main branch, which `Suggested.lean` does not import; file paths under `TauCeti/Analysis/`.

- `TauCeti.alternatingFormEquiv`, `TauCeti.alternatingFormInner`, `TauCeti.alternatingFormInner_eq_sum`
  (`InnerProductSpace/AlternatingForm.lean`).
- `Orientation.formHodgeStar`, `Orientation.wedge_formHodgeStar_apply`,
  `Orientation.alternatingFormInner_formHodgeStar`, `Orientation.formHodgeStar_formHodgeStar`
  (`InnerProductSpace/HodgeStar/AlternatingForm.lean`).
- `TestFunction.extDerivCLM`, `TestFunction.extDerivCLM_apply`, `TestFunction.extDerivCLM_extDerivCLM`
  (`Distribution/TestFunction/ExtDeriv.lean`); `TestFunction.divergenceCLM`
  (`Distribution/TestFunction/Divergence.lean`).
- `TauCeti.HasWeakFDerivOn`, `TauCeti.HasWeakLineDerivOn` (`Sobolev/WeakDeriv/Basic.lean`);
  `HasWeakFDerivOn.integral_inner_gradient_eq_neg_integral_smul_trace`
  (`Sobolev/WeakDeriv/Divergence.lean`).
- `TauCeti.W1p`, with jets `WithLp 2 (ℝ × E)` (`Sobolev/W1p/Basic.lean`); `TauCeti.W1p0`
  (`Sobolev/W1p/Zero.lean`); `W1p.compL` (`Sobolev/W1p/ChangeOfVariables.lean`).
- `Wkp.dense_contDiffOn_representatives` (`Sobolev/Wkp/MeyersSerrin.lean`) and
  `Wkp0.extendByZeroₗᵢ` (`Sobolev/Wkp/Extension.lean`), as patterns for §3.2 and §3.3.
- `Set.IsLipschitzDomainWith` (`Sobolev/LipschitzDomain/Basic.lean`);
  `IsLipschitzDomainWith.exists_contDiff_partitionOfUnity` (`Sobolev/LipschitzDomain/PartitionOfUnity.lean`);
  `W1p.isCompactOperator_valueL_of_isLipschitzDomainWith`
  (`Sobolev/LipschitzDomain/RellichKondrachov.lean`); `W1p.frontierTrace`, `W1p.ker_frontierTrace`
  (`Sobolev/LipschitzDomain/Trace/Frontier.lean`).

The pointwise Gram inner product and Hodge star are used with `V = E` and the standard orientation.
`Orientation.formHodgeStar` is Mathlib's `exteriorPower.hodgeStar` on `⋀ᵏ V`, transported to alternating
forms along `TauCeti.alternatingFormEquiv`.

### From TauCetiRoadmap.PDE

Lane A.6 owns the Lipschitz, trace and Rellich declarations above, and the normalized Hausdorff measure
`μHE[n−1]` on the frontier. Tau Ceti states them on open subsets of `WithLp 2 (ℝ × E')`. On `E`, a **bounded
Lipschitz domain** for `n ≥ 1` means the image of such a bounded set under a linear isometry onto `E`, with
`finrank ℝ E' = n − 1`, and those theorems are transported along the isometry.

### From TauCetiRoadmap.GeometricMeasureTheory

G6: Gauss–Green with the outward normal, BV traces, integration by parts with the trace term on Lipschitz
domains, and gluing across a Lipschitz interface.

### From TauCetiRoadmap.IncompressibleFluids

Use its §1.1 definition of weak divergence by scalar test functions in §3.7 here, as
implemented by `TauCeti.HasWeakDivergenceOn` with Lebesgue measure.

## References

- D. N. Arnold, R. S. Falk, R. Winther, *Finite element exterior calculus, homological techniques,
  and applications*, Acta Numerica 15 (2006), §2–3 (locators as
  given above); *Finite element exterior calculus: from Hodge theory to numerical stability*, Bull.
  AMS 47 (2010), arXiv:0906.4325v3, §3.1.3 and Theorem 4.1.
- J. Brüning, M. Lesch, *Hilbert complexes*, J. Funct. Anal. 108 (1992): the general framework,
  cited as a work.
- R. Picard, *An elementary proof for a compact imbedding result in generalized electromagnetic
  theory*, Math. Z. 187 (1984), 151–164: Lemma 2 and (2.3), p. 157;
  Chapter 3, pp. 161–162, whose model domain is the unit ball.
- Z. Lim, T. Sprekeler, M. Waurick, *Revisiting Picard's proof of the Picard–Weber–Weck selection
  theorem*, arXiv:2608.31054v1: Theorem 2.11 (weight independence, one
  direction), Theorem 4.10 (the Gaffney equality on the cube, vector fields).
