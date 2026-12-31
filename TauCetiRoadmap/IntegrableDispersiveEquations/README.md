# Roadmap: Integrable dispersive equations

**Summary.** Build the inverse scattering transform on the line and use it to solve the
Korteweg–de Vries equation (KdV) `∂ₜu + ∂ₓ³u = 6u∂ₓu` and the cubic Schrödinger equation (NLS)
for Schwartz data. The scattering theory is that of the Schrödinger operator `−∂ₓ² + q` with a real
potential `q` such that `∫(1 + |x|)|q(x)| dx < ∞`, and that of the Zakharov–Shabat system
`v′ = [[−iζ, q], [r, iζ]]v` with integrable `q` and `r`. Its data are the reflection coefficient,
the eigenvalues and the norming constants. The potential is recovered from them by the
Gelfand–Levitan–Marchenko equations, which are linear integral equations.

The headline theorems are:

- **Direct and inverse scattering.** The map from a real potential `q` with `∫(1 + |x|)|q| < ∞` to
  its scattering data is injective. Its image is described by explicit conditions on the reflection
  coefficient, the eigenvalues and the norming constants, and `q` is recovered from them by solving
  the Marchenko equation (Faddeev, Marchenko, Deift and Trubowitz).
- **Trace formulas.** For real `q ∈ 𝓢(ℝ)`, the integrals `∫q`, `∫q²`, `∫(q_x² + 2q³)`, … are
  explicit sums over the eigenvalues plus integrals of `log(1 − |R(k)|²)` against powers of `k`.
- **KdV by inverse scattering.** Along a Schwartz solution of KdV the eigenvalues of
  `−∂ₓ² + u(t)` do not move, and the reflection coefficient and the norming constants evolve by
  explicit exponential factors. So the solution is the potential reconstructed from the evolved
  data. Reflectionless data give the N-solitons, which split as `t → ±∞` into single solitons with
  explicit phase shifts.
- **Conservation laws.** Along Schwartz solutions, KdV has infinitely many conserved quantities, the
  integrals of a sequence of polynomials in `u` and its derivatives. They Poisson commute for
  Gardner's bracket, and they generate the KdV hierarchy.
- **NLS by inverse scattering.** For Schwartz data of the defocusing equation, and for Schwartz data
  of the focusing equation whose coefficient `a` has no real zeros and only simple zeros, the
  solution is reconstructed from scattering data that evolve by explicit factors. The one-eigenvalue
  reflectionless solutions of the focusing equation are the travelling sech solitons, and the
  N-eigenvalue ones are the N-solitons.

The roadmap uses **DiracScatteringAndNonlinearFourierTransform** for linear differential equations
with integrable coefficients and for outer functions on the half-plane,
**SchrodingerOperatorsAndSpectralTypes** for the min–max principle and the self-adjoint operator
`−∂ₓ² + q`, **FourierRestrictionSpacesAndKdV** for the Schwartz solutions of KdV and NLS, and
**NonlinearSchrodingerEquations** for the Galilean transformation.
**SolitaryWavesAndBlowUp** supplies the standing waves `√(2ω) sech(√ω x)e^{iωt}`, which here arise
as the simplest reflectionless solutions.

Layer 1 has the Lax pairs and the isospectral property of KdV. Layers 2 to 5 are the scattering
theory of `−∂ₓ² + q`: Jost solutions, bound states and trace formulas, the Marchenko equation, and
the characterization of the scattering data. Layers 6 and 7 solve KdV by inverse scattering and
derive its conservation laws and its Hamiltonian structure. Layers 8 and 9 do the same for the
Zakharov–Shabat system and NLS.

## Conventions

- **Potentials.** `L¹₁` is the space of measurable `q : ℝ → ℝ` with
  `‖q‖_{1,1} = ∫(1 + |x|)|q(x)| dx < ∞`. Layers 2–7 take real potentials in `L¹₁`. Put
  `τ₀(x) = ∫_x^∞ |q|` and `τ₁(x) = ∫_x^∞ (y − x)|q(y)| dy`, which are finite for `q ∈ L¹₁`.
- **The equation.** The Schrödinger equation is `−f″ + qf = k²f` with `k ∈ ℂ`. For a locally
  integrable `q`, a solution is a function `f` such that `f` and `f′` are absolutely continuous on
  every compact interval and the equation holds almost everywhere. Equivalently, `(f, f′)` solves
  the linear system `Y′ = [[0, 1], [q − k², 0]]Y` in the sense of
  DiracScatteringAndNonlinearFourierTransform §1.2. The Wronskian is `W(f, g) = fg′ − f′g`.
- **Half-planes.** `ℂ₊ = {Im k > 0}` and `ℂ₋ = {Im k < 0}`; `ℂ̄₊` and `ℂ̄₋` are their closures. The
  spectral parameter of Layers 2–7 is `k`, that of Layers 8–9 is `ζ`.
- **Jost solutions.** For `q ∈ L¹₁` and `k ∈ ℂ̄₊`, `f₊(·, k)` is the solution with
  `f₊(x, k) = e^{ikx}(1 + o(1))` as `x → +∞`, and `f₋(·, k)` is the solution with
  `f₋(x, k) = e^{−ikx}(1 + o(1))` as `x → −∞` (§2.2). Put `m±(x, k) = e^{∓ikx}f±(x, k)`.
- **Scattering coefficients.** For real `k ≠ 0` the transmission coefficient `T(k)` and the
  reflection coefficients `R₊(k)` (from the right) and `R₋(k)` (from the left) are defined by
  `T(k)f₋(x, k) = f₊(x, −k) + R₊(k)f₊(x, k)` and `T(k)f₊(x, k) = f₋(x, −k) + R₋(k)f₋(x, k)`. Then
  `W(f₋(·, k), f₊(·, k)) = 2ik/T(k)`. As `x → +∞`, `T(k)f₋(x, k) = e^{−ikx} + R₊(k)e^{ikx} + o(1)`:
  a wave `e^{−ikx}` coming from the right is reflected with amplitude `R₊(k)` and transmitted with
  amplitude `T(k)`.
- **Bound states and norming constants.** The bound states are the zeros `iκ₁, …, iκ_N` of
  `k ↦ W(f₋(·, k), f₊(·, k))` in `ℂ₊`, ordered by `κ₁ > κ₂ > ⋯ > κ_N > 0` (§3.1). The norming
  constants are `c±,j = (∫f±(x, iκ_j)² dx)^{−1/2} > 0`. The right scattering data of `q` are
  `S₊(q) = (R₊; κ₁, …, κ_N; c₊,₁, …, c₊,N)`, and the left ones `S₋(q)` use `R₋` and `c₋,j`.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πixξ}f(x) dx`, with inverse `𝓕⁻`. Scattering
  formulas use the frequency `k`, and `(2π)^{−1}∫ g(k)e^{ikx} dk` means `𝓕⁻[ξ ↦ g(2πξ)](x)`, the
  `L²` transform when `g ∈ L²(ℝ)`.
- **The equations.** As in FourierRestrictionSpacesAndKdV, (KdV) is `∂ₜu + ∂ₓ³u = 6u∂ₓu` for real
  `u`, (mKdV) is `∂ₜv + ∂ₓ³v = 6μv²∂ₓv` for real `v`, and that roadmap's cubic Schrödinger equation
  is `i∂ₜu + ∂ₓ²u = μ|u|²u`, with `μ ∈ {1, −1}`. Layers 8–9 write NLS as
  `i∂ₜq + ∂ₓ²q = 2σ|q|²q` with `σ ∈ {1, −1}` (defocusing for `σ = 1`, focusing for `σ = −1`): then
  `u = √2 q` solves the equation of FourierRestrictionSpacesAndKdV with `μ = σ`. A **Schwartz
  solution** is one in the sense of FourierRestrictionSpacesAndKdV §5.2: a map `u : ℝ → 𝓢(ℝ)`,
  continuous into the Schwartz space, that satisfies the equation at every point.
- **The Zakharov–Shabat system.** For `q, r : ℝ → ℂ`, (ZS) is `v′ = U v` with
  `U = [[−iζ, q], [r, iζ]]`, `v : ℝ → ℂ²`. The reduction `r = σq̄` gives NLS, and `r = σq` with real
  `q` gives mKdV. The Jost solutions and the scattering data of Layer 8 follow Ablowitz and Segur
  (1981), §1.3.
- **Sources.** Sources with other normalizations are restated in these conventions. Faddeev (1964)
  and Marchenko (1986) write `−y″ + q(x)y = k²y`, and Deift and Trubowitz (1979) write
  `−ψ″ + qψ = k²ψ` as here; their reflection coefficients from the right agree with `R₊`. Their
  Wronskians, `[f, g] = f′g − fg′` in Faddeev and in Deift and Trubowitz and `W{f, g}` in Marchenko,
  are `−W(f, g)`. Deift and Trubowitz's `f₁`, `f₂`, `R₁`, `R₂` are `f₊`, `f₋`, `R₊`, `R₋`, their
  `c_j` is `c₊,j²`, and their kernels are `B(x, y) = 2K₊(x, x + 2y)` and `Ω(y) = 2F₊(2y)` (§4.1,
  §4.2). For Layers 8–9, Faddeev and Takhtajan (1987) use the parameter `λ = 2ζ`, and Zakharov and
  Shabat (1972) write the focusing equation as `iu_t + u_xx + κ|u|²u = 0`.
- **In `Suggested.lean`.** `IsSchwartzKdVSolution` and `IsSchwartzNLSSolution` are the Schwartz
  solutions of (KdV) and of (NLS) with parameter `μ`, for all times. `laxL` and `laxB` are `L_u` and
  `B_u` of §1.1, and `IsL2Eigenvalue` says that `E` is an eigenvalue of `−∂ₓ² + V` with an
  eigenfunction in `C²(ℝ) ∩ L²(ℝ)`. `IsL11` is `L¹₁`, `volterraKernel` is `D_k` of §2.2,
  `IsJostVolterra` and `IsJostVolterraLeft` are the Volterra equations of `m₊` and `m₋`, and
  `jostPlus` and `jostMinus` are `f₊` and `f₋`. `wronskianAt` is `W`, `transmission` and
  `reflectionPlus` are `T` and `R₊`, and `boundStates` is the set of the `κ_j`. `marchenkoKernel` is
  the kernel `F(·; t)` of §6.2, and `IsMarchenkoSolution` is the Marchenko equation of §4.3.
  `nSolitonMatrix` and `nSolitonPosition` are the matrix `A` of §6.3 and the positions of §6.4, and
  `sigmaPoly` gives the polynomials `σ_n` of §7.1. `IsZSJost` is the pair of Volterra equations of
  `M` and `N` in §8.1, `zsJost` chooses their bounded solutions, and `zsA` and `zsB` are `a` and `b`
  for `r = σq̄`. `nlsSolitonVec` and `nlsSolitonMatrix` are `γ` and `Γ` of §9.4.

## Layer 1: Lax pairs and isospectrality

### 1.1 The Lax pair of KdV

For a function `u` of `x` put `L_u = −∂ₓ² + u` and `B_u = −4∂ₓ³ + 6u∂ₓ + 3u_x`. Prove that for
`u ∈ C³(ℝ)` and `φ ∈ C⁵(ℝ)`, real or complex, `B_u(L_uφ) − L_u(B_uφ) = (6uu_x − u_xxx)φ` at every
point (`laxB_laxL_sub_laxL_laxB`). So the commutator `[B_u, L_u]` is the operator of multiplication
by `6uu_x − u_xxx`, and a function `u(t, x)` that is three times continuously differentiable in `x`
and differentiable in `t` solves (KdV) exactly when `∂ₜL_u = [B_u, L_u]` on `C⁵(ℝ)`.

This is the pair of Lax (1968), (1.14)–(1.16), pp. 470–471, in the present units. Lax's (1.16) sets
`B = 24B₁` and prints `[B, D] = K(u)`, with `D` a misprint for `L`; in fact `[24B₁, L] = −K(u)`, and
the pair that agrees with Lax's (1.14) and (1.15) is `−4B₁`. In the present units the pair is also
Marchenko (1986), (4.1.3)–(4.1.4), p. 308, and Ablowitz and Segur (1981), (1.2.24a), p. 14, with
`q = −u`. Route: expand both sides with Leibniz's rule. The terms in `φ‴`, `φ″` and `φ′` cancel.

**Checks.**

- For real `u`, `B_u` is skew-symmetric on `𝓢(ℝ)`: `∫(B_uφ)ψ = −∫φ(B_uψ)`. This is the role of the
  term `3u_x`. Without it, `[−4∂ₓ³ + 6u∂ₓ, L_u]φ = (6uu_x − 4u_xxx)φ − 6u_xxφ′`, which contains a
  derivative of `φ`.
- For constant `u = c`, both sides vanish. The constant functions solve (KdV).

*Needs:* nothing beyond Mathlib's `iteratedDeriv` and the product rule.

### 1.2 The zero-curvature form

For `q, r : ℝ² → ℂ` that are smooth in `(t, x)` and `ζ ∈ ℂ`, put `U = [[−iζ, q], [r, iζ]]`. Prove
the following identities of matrix-valued functions of `(t, x, ζ)`, where
`Z(V) = U_t − V_x + [U, V]`.
- **(NLS).** For `V = [[A, B], [C, −A]]` with `A = −2iζ² − iqr`, `B = 2ζq + iq_x` and
  `C = 2ζr − ir_x`, `Z(V)` has diagonal entries `0` and off-diagonal entries
  `q_t − iq_xx + 2iq²r` and `r_t + ir_xx − 2iqr²`.
- **(mKdV).** For `A = −4iζ³ − 2iζqr + (q_x r − qr_x)`, `B = 4ζ²q + 2iζq_x − q_xx + 2q²r` and
  `C = 4ζ²r − 2iζr_x − r_xx + 2qr²`, `Z(V)` has diagonal entries `0` and off-diagonal entries
  `q_t + q_xxx − 6qrq_x` and `r_t + r_xxx − 6qrr_x`.

So `Z(V) = 0` for all `ζ` exactly when `(q, r)` solves the corresponding system. Under the reduction
`r = σq̄` with `σ ∈ {1, −1}` the first system is `i∂ₜq + ∂ₓ²q = 2σ|q|²q`. Under `r = σq` with real
`q` the second is (mKdV) with `μ = σ`. Under `r = −1` the second is (KdV) for `u = −q`. These are
the equations of Ablowitz, Kaup, Newell and Segur (1974), (2.2)–(2.10), pp. 256–259, and Ablowitz
and Segur (1981), (1.6.10)–(1.6.13), p. 55, in the present signs, and of Zakharov and Shabat (1972),
(5) and (8), pp. 62–63, for the focusing case. Ablowitz and Segur (1981), (1.2.11)–(1.2.12), p. 12,
write NLS with the opposite sign of `t`.

Route: multiply out the matrices.

**Checks.**

- The sech soliton of §9.3, `q = 2η sech(2η(x − x₀ + 4ξt))e^{−2iξx + 4i(η² − ξ²)t + iφ₀}`, solves
  `i∂ₜq + ∂ₓ²q + 2|q|²q = 0`, so `Z(V) = 0` for `r = −q̄`.
- In the (mKdV) case the term `q_x r − qr_x` vanishes under the reduction `r = σq`, but under
  `r = −1` it equals `−q_x`. It is needed for general `(q, r)`, and in particular for `r = −1`: with
  the opposite sign the `(1, 2)` entry acquires `4q(rq_x − qr_x)`, which is `−4qq_x` for `r = −1`.

*Needs:* nothing beyond Mathlib's derivatives.

### 1.3 Isospectrality

Let `u` be a Schwartz solution of (KdV) (FourierRestrictionSpacesAndKdV §5.2). For each `t`, `u(t)`
is bounded and vanishes at infinity, so the operator `H(t) = −∂ₓ² + u(t)` of
SchrodingerOperatorsAndSpectralTypes §4.4 is self-adjoint on `H²(ℝ)` with essential spectrum
`[0, ∞)`. Let `μ_n(t)` be its min–max values (SchrodingerOperatorsAndSpectralTypes §1.6). Prove that
`μ_n(t)` does not depend on `t`, for every `n ≥ 1`. Hence the eigenvalues of `H(t)` below `0`, with
their multiplicities, do not depend on `t`. In the form of `Suggested.lean`
(`isL2Eigenvalue_iff_of_isSchwartzKdVSolution`): for all `t, s` and `λ ∈ ℝ`, the equation
`−ψ″ + u(t)ψ = λψ` has a nonzero solution `ψ ∈ C²(ℝ) ∩ L²(ℝ)` exactly when `−ψ″ + u(s)ψ = λψ` has
one.

Lax (1968), Theorem 1.1, p. 472, derives isospectrality from the Lax pair by a unitary family `U(t)`
with `L(t) = U(t)L(0)U(t)^{−1}`, and assumes that the equation `∂ₜU = B_{u(t)}U` has such a
solution. Gardner, Greene, Kruskal and Miura (1974), Theorem 2.1, pp. 104–105, derive it directly
from the equation of the eigenfunctions, for rapidly decreasing solutions. Own route, by the min–max
principle, which uses only §1.1:
- *Lipschitz bound.* For `s` and `t` in a compact interval `J`, `H(s) ≤ H(t) + ‖u(s) − u(t)‖_∞` in
  the form order, so `|μ_n(s) − μ_n(t)| ≤ ‖u(s) − u(t)‖_∞ ≤ C_J|s − t|` by the form-order corollary
  of §1.6 there. The constant is the supremum of `|∂ₜu| = |6uu_x − u_xxx|` over `J × ℝ`, which is
  finite because `u` is continuous into `𝓢(ℝ)`.
- *Simple eigenvalues.* An eigenfunction `ψ ∈ H²` for `λ < 0` satisfies `ψ″ = (u(t) − λ)ψ`, so it is
  smooth with all derivatives in `L²`, and its real and imaginary parts are eigenfunctions. Two real
  eigenfunctions for the same `λ` have constant Wronskian (Tau Ceti's
  `TauCeti.wronskian_eq_of_hasDerivAt`), which tends to `0` at infinity. So they are proportional.
  Hence `μ₁(t) < ⋯ < μ_n(t)` whenever `μ_n(t) < 0`.
- *The commutator vanishes on eigenfunctions.* For a real eigenfunction `ψ` of `H(t)` with
  eigenvalue `λ`, `B_{u(t)}ψ ∈ H²` and §1.1 gives
  `∫(6uu_x − u_xxx)ψ² = ⟨(BL − LB)ψ, ψ⟩ = λ⟨Bψ, ψ⟩ − ⟨Bψ, Lψ⟩ = 0`, with `L = H(t)`, `B = B_{u(t)}`,
  because `L` is symmetric.
- *A one-sided bound.* Let `μ_n(t) = λ < 0`, and let `ψ₁, …, ψ_n` be real orthonormal eigenfunctions
  for `μ₁(t), …, μ_n(t)`. Put `δ = u(s) − u(t)` and `g = λ − μ_{n−1}(t) > 0` (no `g` if `n = 1`).
  The span of the `ψ_j` is a trial space for `H(s)`, so `μ_n(s)` is at most the maximum of
  `⟨H(s)φ, φ⟩` over its unit vectors. For `φ = aψ_n + χ` with `χ ⊥ ψ_n` this is at most
  `λ − g‖χ‖² + |a|²∫δψ_n² + (2‖χ‖ + ‖χ‖²)‖δ‖_∞`. Since `∂ₜu = 6uu_x − u_xxx` is continuous into
  `𝓢(ℝ)`, `δ = (s − t)∂ₜu(t) + o(|s − t|)` uniformly in `x`, so by the previous step
  `∫δψ_n² = o(|s − t|)`, and maximizing over `‖χ‖` gives `μ_n(s) ≤ μ_n(t) + o(|s − t|)` as `s → t`.
- *Conclusion.* On the open set `O = {t : μ_n(t) < 0}` the function `μ_n` is Lipschitz, and at each
  point where it is differentiable the one-sided bound makes the right derivative at most `0` and
  the left derivative at least `0`. So its derivative vanishes almost everywhere on `O`, and `μ_n`
  is constant on each component of `O`. At a finite endpoint of a component, continuity would give a
  negative value, which is excluded. So `O` is empty or all of `ℝ`, and `μ_n` is constant.

**Checks.**

- The one-soliton `u = −2κ²sech²(κ(x − 4κ²t − x₀))` of §6.3 has, for every `t`, the single
  eigenvalue `−κ²`, with eigenfunction `sech(κ(x − 4κ²t − x₀))`.
- Isospectrality is a property of (KdV), not of every flow of potentials: the dilations
  `u(t, x) = e^{2t}u₀(e^t x)` multiply every eigenvalue by `e^{2t}`, because `−∂ₓ² + u(t)` is
  unitarily equivalent to `e^{2t}(−∂ₓ² + u₀)`.

*Needs:* §1.1; SchrodingerOperatorsAndSpectralTypes §1.6 and §4.4; FourierRestrictionSpacesAndKdV
§5.2; Tau Ceti's `TauCeti.wronskian_eq_of_hasDerivAt`.

### Examples

The acceptance examples of this layer are the one-soliton of (KdV), the sech soliton of the focusing
cubic Schrödinger equation, and the dilations of a potential.

### Dependencies

SchrodingerOperatorsAndSpectralTypes §1.6 and §4.4; FourierRestrictionSpacesAndKdV §5.2. From Tau
Ceti, the Wronskian of a second-order equation.

## Layer 2: Jost solutions and direct scattering

### 2.1 Solutions for integrable potentials

Let `q` be complex valued and integrable on every compact interval, and let `k ∈ ℂ`. Prove the
following.
- For every `x₀ ∈ ℝ` and `(a, b) ∈ ℂ²` there is exactly one solution with `f(x₀) = a` and
  `f′(x₀) = b`. For fixed `x`, `f(x)` and `f′(x)` are entire functions of `k`, jointly continuous in
  `(x, k)`.
- The Wronskian of two solutions is constant. Two solutions are linearly dependent exactly when
  their Wronskian is `0`.

Route: the system `Y′ = [[0, 1], [q − k², 0]]Y` has an integrable coefficient whose operator norm is
at most `1 + |q| + |k|²`, and it is entire in `k`. DiracScatteringAndNonlinearFourierTransform §1.2
gives the solutions, §1.6 their holomorphic dependence on `k`, and §1.4 (Liouville's formula, the
coefficient has trace `0`) the constant Wronskian, which is the determinant of the matrix with
columns `(f, f′)` and `(g, g′)`.

**Checks.**

- For `q = 0` the solutions are `e^{±ikx}`, and `W(e^{−ikx}, e^{ikx}) = 2ik`.
- Agreement with Tau Ceti: for continuous real `q`, real `k²` and real solutions with continuous
  second derivative, constancy of the Wronskian is `TauCeti.wronskian_eq_of_hasDerivAt` for the
  equation `f″ = (q − k²)f`.

*Needs:* DiracScatteringAndNonlinearFourierTransform §§1.2–1.4 and §1.6.

### 2.2 The Jost solutions

Let `q ∈ L¹₁` and `k ∈ ℂ̄₊`. Put `D_k(s) = (e^{2iks} − 1)/(2ik)` for `k ≠ 0` and `D₀(s) = s`. Prove
the following.
- **The Volterra equation.** The equation `m₊(x, k) = 1 + ∫_x^∞ D_k(y − x)q(y)m₊(y, k) dy` has
  exactly one solution `m₊(·, k)` that is bounded on every half-line `[a, ∞)`
  (`existsUnique_isJostVolterra`). The function `f₊(x, k) = e^{ikx}m₊(x, k)` solves the equation
  `−f″ + qf = k²f`, and `m₊′(x, k) = −∫_x^∞ e^{2ik(y − x)}q(y)m₊(y, k) dy`.
- **Bounds.** `|D_k(s)| ≤ min(s, 1/|k|)` for `s ≥ 0`. There is a constant `C`, depending only on
  `‖q‖_{1,1}`, with
  `|m₊(x, k) − 1| ≤ C(1 + max(−x, 0))(1 + |k|)^{−1}∫_x^∞(1 + |y|)|q(y)| dy` for all `x` and all
  `k ∈ ℂ̄₊`. For `k ≠ 0`, `|m₊(x, k) − 1| ≤ (τ₀(x)/|k|)exp(τ₀(x)/|k|)`.
- **Dependence on `k`.** For fixed `x`, `m₊(x, ·)` is holomorphic in `ℂ₊` and continuous on `ℂ̄₊`,
  and `m₊(x, k) → 1` as `|k| → ∞` in `ℂ̄₊`, uniformly for `x ≥ a`. For real `q`,
  `m₊(x, −k̄) = conj m₊(x, k)`.
- **Characterization.** For `k ∈ ℂ̄₊ \ {0}`, `f₊(·, k)` is the only solution with
  `e^{−ikx}f(x) → 1` as `x → +∞`. For `k = 0`, `f₊(·, 0)` is the only solution with `f(x) → 1` and
  `f′(x) → 0` as `x → +∞`.
- **The left solutions.** `m₋(x, k)` and `f₋(x, k) = e^{−ikx}m₋(x, k)` are defined in the same way
  from `m₋(x, k) = 1 + ∫_{−∞}^x D_k(x − y)q(y)m₋(y, k) dy`, whose solution is the one bounded on
  every half-line `(−∞, a]` (`existsUnique_isJostVolterraLeft`). They are the functions above for
  the potential `q(−·)`, evaluated at `−x`.

These are Deift and Trubowitz (1979), Lemma 2.1 and Remarks 1–2, pp. 130–131, and Marchenko (1986),
Lemma 3.1.3, pp. 179–181. Faddeev (1964), (1.5)–(1.8), p. 316, states the bound without the factor
`1 + max(−x, 0)`, which Deift and Trubowitz show to be needed. Route: Picard iteration on `[a, ∞)`.
With `|D_k(y − x)| ≤ y − x` and `(y − x)(1 + max(−y, 0)) ≤ (1 + max(−x, 0))(1 + |y|)` for `y ≥ x`,
induction carries the weight `1 + max(−x, 0)` through the iteration: the `n`-th iterate is at most
`(1 + max(−x, 0))(∫_x^∞(1 + |y|)|q(y)| dy)ⁿ/n!`, and with `|D_k| ≤ 1/|k|` it is at most
`(τ₀(x)/|k|)ⁿ/n!`. Combining the two bounds gives the factor `(1 + |k|)^{−1}`. Each iterate is
holomorphic in `ℂ₊` and continuous on `ℂ̄₊`, and the series converges locally uniformly. Uniqueness:
the difference `d` of two solutions bounded on `[a, ∞)` satisfies
`|d(x)| ≤ ∫_x^∞(y − x)|q(y)||d(y)| dy`, and iteration gives `d = 0`. The equation follows by
differentiating the Volterra equation twice. For the characterization, for real `k ≠ 0` the
Wronskian of `f₊(·, −k)` and `f₊(·, k)`, computed as `x → +∞` from the formula for `m₊′`, is
`2ik ≠ 0`, so every solution is `αf₊(·, k) + βf₊(·, −k)`, and `e^{−ikx}f → 1` forces `α = 1`,
`β = 0`; for `k ∈ ℂ₊` the second solution grows like `e^{−ikx}`.

The half-line Volterra equation is not DiracScatteringAndNonlinearFourierTransform §1.2, which is
stated on compact intervals: the bounds here are uniform on `[a, ∞)` and in `k`.

**Checks.**

- `q = 0`: `m₊ ≡ 1`.
- `q = −2 sech²x`: `m₊(x, k) = (k + i tanh x)/(k + i)` and `m₋(x, k) = (k − i tanh x)/(k + i)`
  (`isJostVolterra_poschlTeller`).
- The factor `1 + max(−x, 0)` is needed at `k = 0`. For `q = c·1_{[0,1]}` with `c > 0`,
  `f₊(x, 0) = cosh(√c(x − 1))` on `[0, 1]` and `f₊(x, 0) = cosh √c − x√c sinh √c` for `x ≤ 0`, which
  grows linearly as `x → −∞`.
- The derivative `m₊′` need not decay in `k`. For `q(y) = y^{−1/2}` on `(0, 1)` and `q = 0`
  elsewhere, `m₊′(0, k) = −2∫₀¹e^{2iks²} ds + O(1/k)`, which has size `(π/(2k))^{1/2}(1 + o(1))` as
  `k → +∞`. So no bound `|m₊′(x, k)| ≤ C/(1 + |k|)` holds for all `q ∈ L¹₁`, although Deift and
  Trubowitz (1979), Lemma 2.1(iii)–(iv), p. 131, state one. Nothing in this roadmap uses such a
  bound.

*Needs:* §2.1.

### 2.3 Scattering coefficients

Let `q ∈ L¹₁` be real. Prove the following for real `k ≠ 0`.
- `W(f₊(·, −k), f₊(·, k)) = 2ik` and `W(f₋(·, k), f₋(·, −k)) = 2ik`, so each pair is a basis of the
  solutions, and `f±(x, −k) = conj f±(x, k)`.
- There are unique `T(k)`, `R₊(k)` and `R₋(k)` with the scattering relations of the Conventions.
  They satisfy `W(f₋(·, k), f₊(·, k)) = 2ik/T(k) ≠ 0`, `|T(k)|² + |R±(k)|² = 1`
  (`normSq_transmission_add_normSq_reflectionPlus`), `T(−k) = conj T(k)`, `R±(−k) = conj R±(k)` and
  `T(k)conj R₊(k) + R₋(k)conj T(k) = 0`.
- **Integral formulas.** `1/T(k) = 1 − (2ik)^{−1}∫q(y)m₋(y, k) dy`,
  `R₊(k)/T(k) = (2ik)^{−1}∫e^{−2iky}q(y)m₋(y, k) dy` and
  `R₋(k)/T(k) = (2ik)^{−1}∫e^{2iky}q(y)m₊(y, k) dy`.
- **Continuation.** `W(k) = W(f₋(·, k), f₊(·, k))` is holomorphic in `ℂ₊` and continuous on `ℂ̄₊`.
  So `T = 2ik/W` is meromorphic in `ℂ₊`, and `T(k) = 1 + (2ik)^{−1}∫q + o(1/|k|)` as `|k| → ∞` in
  `ℂ̄₊`. On the real line, `R±(k) = o(1/|k|)` as `|k| → ∞`.

These are Faddeev (1964), (1.12)–(1.27), pp. 318–320, and Deift and Trubowitz (1979), §2.3 and
Theorem 2.1 I, II, IV and VI, pp. 143–150, whose `R₁` and `R₂` are `R₊` and `R₋`. Route: write
`f₋(·, k) = αf₊(·, −k) + βf₊(·, k)`. Conjugation and `W(f₋(·, k), f₋(·, −k)) = 2ik` give
`|α|² − |β|² = 1`, so `T = 1/α` and `R₊ = β/α`. The integral formulas follow from the Wronskian of
`f₋` with `e^{±ikx}`, computed from the Volterra equation of `m₋`, and the asymptotics from the
bounds of §2.2 and the Riemann–Lebesgue lemma.

**Checks.**

- `q = 0`: `T = 1`, `R± = 0`.
- `q = −2 sech²x`: `T(k) = (k + i)/(k − i)`, `R± = 0`. The integral formulas hold:
  `∫e^{−2iky}sech²y(k − i tanh y) dy = 0`, and `1 − (2ik)^{−1}∫(−2 sech²y)(k − i tanh y)/(k + i) dy`
  is `(k − i)/(k + i)`.
- The first Born approximation: to first order in `q`,
  `R₊(k) = (2ik)^{−1}∫e^{−2iky}q(y) dy`. A convention that writes the relation for `f₋(·, −k)`,
  `T(−k)f₋(·, −k) = f₊(·, k) + R₊(−k)f₊(·, −k)`, and calls `R₊(−k)` the reflection coefficient gives
  instead `−(2ik)^{−1}∫e^{2iky}q(y) dy`, the transform at `+2k`.

*Needs:* §2.2.

### Examples

The acceptance examples of this layer are the free potential, the potential `−2 sech²x`, and the
square barrier `c·1_{[0,1]}`.

### Dependencies

DiracScatteringAndNonlinearFourierTransform §§1.2–1.4 and §1.6. From Mathlib, Volterra iteration
by dominated convergence and the Riemann–Lebesgue lemma.

## Layer 3: bound states, low energy, the trace formula and rapidly decreasing potentials

### 3.1 Bound states and norming constants

Let `q ∈ L¹₁` be real. Prove the following.
- The zeros of `W` in `ℂ̄₊ \ {0}` lie on the positive imaginary axis, and there are finitely many,
  `iκ₁, …, iκ_N` with `κ₁ > ⋯ > κ_N > 0`. Each is a simple zero.
- For `λ = −κ²` with `κ > 0`, the equation `−f″ + qf = λf` has a nonzero solution in `L²(ℝ)` exactly
  when `W(iκ) = 0`, and then every such solution is a multiple of `f₊(·, iκ)`, which is real. For
  `λ ≥ 0` there is no nonzero solution in `L²(ℝ)`.
- At `iκ_j`, `f₋(·, iκ_j) = γ_j f₊(·, iκ_j)` with `γ_j` real and nonzero. Then
  `Ẇ(iκ_j) = 2iκ_j∫f₋f₊ dx`, where `Ẇ = dW/dk`, and
  `Res_{k = iκ_j} T = i(∫f₊(x, iκ_j)f₋(x, iκ_j) dx)^{−1} = ic₊,j²/γ_j`. Also
  `c₋,j = c₊,j/|γ_j|`.
- If moreover `q` is bounded and vanishes at infinity, the eigenvalues of the self-adjoint operator
  `−∂ₓ² + q` of SchrodingerOperatorsAndSpectralTypes §4.4 are exactly `−κ₁², …, −κ_N²`, each
  simple.

These are Deift and Trubowitz (1979), Theorem 2.1 III, pp. 146–148, and Marchenko (1986),
(3.5.10)–(3.5.12) and Lemma 3.5.2, pp. 286–289, with the proof of finiteness in §3.5, Problem 1,
pp. 300–302. Faddeev (1964) prints the derivative of `1/T` (Theorem 1.1, p. 321) and the residue
((2.4), p. 323) with the opposite sign, a slip that starts in the derivative equation on p. 320,
printed with `+2ky` for `−2ky`; for `q = −2 sech²x` the residue is `2i` (Checks below). Route:
- *Location.* If `W(k) = 0` with `k ∈ ℂ₊`, then `f₊(·, k)` decays at both ends with its derivative.
  Integrating `W(f, f̄)′ = (k² − k̄²)|f|²` gives `k² ∈ ℝ`, so `k ∈ iℝ₊`. On `ℝ \ {0}`, `W ≠ 0` by
  §2.3.
- *Finiteness.* There are at most `1 + ∫|x||q(x)| dx` zeros (Deift and Trubowitz 1979, p. 149). A
  zero `iκ` of `m₊(0, ·)` is a Dirichlet eigenvalue `−κ²` of the half-line `(0, ∞)`, and there are
  at most `∫_0^∞ y|q(y)| dy` of them (Bargmann's bound; Deift and Trubowitz 1979, Lemma 2.2 and
  Remark 4, pp. 136–137). The same holds on `(−∞, 0)`, and by Sturm comparison the bound states of
  the line interlace with the union of the two Dirichlet spectra, so there is at most one more of
  them.
- *Simplicity and residues.* Differentiating the equation in `k` gives
  `W(f₋, ∂ₖf₊)′ = −2kf₋f₊` and `W(∂ₖf₋, f₊)′ = 2kf₋f₊`. At `iκ_j` the first Wronskian vanishes at
  `+∞` and the second at `−∞`, so `Ẇ(iκ_j) = 2iκ_j∫f₋f₊ = 2iκ_jγ_j/c₊,j² ≠ 0`, because `f₊` is real.
  Then `Res T = 2i·iκ_j/Ẇ(iκ_j) = −2κ_j/Ẇ(iκ_j) = ic₊,j²/γ_j`.
- *Operators.* For bounded `q`, an eigenfunction of the operator of §4.4 there is in `H²(ℝ)`, so it
  is a solution in the sense of the Conventions, and conversely.

**Checks.**

- `q = −2 sech²x`: one bound state, `κ₁ = 1`, with `f₊(x, i) = ½ sech x`, `f₋(x, i) = ½ sech x`,
  `γ₁ = 1`, `c₊,₁² = 2` and `Res_{k = i}T = 2i`. For the translate `q = −2 sech²(x − x₀)`,
  `γ₁ = e^{2x₀}`, `c₊,₁² = 2e^{2x₀}`, and the residue is still `2i`.
- `q = −λ(λ + 1)sech²x` with `λ > 0` has the bound states `κ = λ − n` for integers
  `0 ≤ n < λ`; these are the Pöschl–Teller potentials. For `λ = 1` this is the previous check.
- For `q ≥ 0` there are no bound states, since `∫|f′|² + ∫q|f|² = λ∫|f|²` forces `λ ≥ 0`.

*Needs:* §§2.2–2.3; SchrodingerOperatorsAndSpectralTypes §4.4.

### 3.2 Low energy

Let `q ∈ L¹₁` be real. Prove the following.
- **A lower bound.** There is a constant `C`, depending only on `‖q‖_{1,1}`, with
  `2|k| ≤ |T(k)|(2|k| + C)` for all `k ∈ ℂ̄₊` other than the `iκ_j`. In particular `T(k) ≠ 0` for
  `k ∈ ℂ̄₊ \ {0}`, and `|R±(k)|² ≤ 1 − 4k²/(2|k| + C)²` for real `k ≠ 0`.
- **Continuity of `k/T`.** `k/T(k) = W(k)/(2i)` extends continuously to `ℂ̄₊`.
- **Generic case.** If `W(0) ≠ 0`, then `T(k) = 2ik/W(0) + o(k)` as `k → 0` in `ℂ̄₊`, and
  `R±(k) → −1` as `k → 0` in `ℝ`.
- **Exceptional case.** If `W(0) = 0`, then `f₋(·, 0) = γ₀f₊(·, 0)` with real `γ₀ ≠ 0`, and
  `f₊(·, 0)` is bounded. If moreover `∫(1 + x²)|q(x)| dx < ∞`, then `T` and `R±` extend continuously
  to `k = 0` with `T(0) = 2γ₀/(1 + γ₀²)`, `R₊(0) = (γ₀² − 1)/(1 + γ₀²)` and
  `R₋(0) = (1 − γ₀²)/(1 + γ₀²)`.

These are Deift and Trubowitz (1979), Theorem 2.1 V, p. 147, with its proof on pp. 147–148 and
Remark 9, pp. 152–153, and Marchenko (1986), pp. 293–294 and §3.5, Problem 3, pp. 303–304. Two slips
in the sources. Deift and Trubowitz's Remark 9 defines `ν = ∫q(t)m₊(t, 0) dt` and also prints
`ν = [f₁(x, 0), f₂(x, 0)]`, which has the wrong sign: `[f₁, f₂](0) = W(0) = −ν`; the dichotomy
`ν = 0` or `ν ≠ 0` is unaffected. Marchenko's Problem 3 prints `r⁺(0) = tanh γ⁺` and
`r⁻(0) = −tanh γ⁺`; in Marchenko's own notation the values are `r⁺(0) = −tanh γ⁺` and
`r⁻(0) = tanh γ⁺`, so the printed ones exchange `R₊(0)` and `R₋(0)`. For `q ∈ L¹₁` alone the sources
leave continuity at `0` open in the exceptional case (Deift and Trubowitz 1979, Remark 5.5, p. 216);
Faddeev (1964), Theorem 2.1, p. 323, asserts it but proves only the generic case (p. 322). Nothing
below uses it. Route:
- *Lower bound.* `W(k) = 2ik − ∫q(y)m₋(y, k) dy` by §2.3, and `|m₋(y, k)| ≤ C′(1 + |y|)` by §2.2, so
  `|W(k)| ≤ 2|k| + C`. Then `T = 2ik/W` and unitarity give the rest.
- *Generic case.* `W` is continuous with `W(0) ≠ 0`, and
  `2ikR₊(k)/T(k) = ∫e^{−2iky}q(y)m₋(y, k) dy → ∫q(y)m₋(y, 0) dy = −W(0)` by dominated convergence.
- *Exceptional case.* For `q ∈ L¹₂ = {∫(1 + x²)|q| < ∞}`, `∂ₖm±(x, k)` is continuous up to `k = 0`
  with the bound `C(1 + x²)` (Deift and Trubowitz 1979, Lemma 2.1 and Remark 3, p. 131). So
  `W(k)/k → Ẇ(0)`, which is not `0` because `|T| ≤ 1` on `ℝ`, and `2ikR₊/T` has a derivative at `0`.
  The values at `0` follow from the scattering relations at `k = 0`: `T(0)` and `R±(0)` are real by
  symmetry, `R₋(0) = −R₊(0)`, `T(0)γ₀ = 1 + R₊(0)` and `T(0) = γ₀(1 + R₋(0))`.

**Checks.**

- `q = 0`: exceptional with `γ₀ = 1`, `T(0) = 1` and `R±(0) = 0`.
- `q = −2 sech²x`: exceptional with `f₊(x, 0) = tanh x`, `f₋(x, 0) = −tanh x`, `γ₀ = −1`,
  `T(0) = −1` and `R±(0) = 0`.
- `q = c·1_{[0,1]}` with `c > 0`: `f₊(·, 0)` grows linearly as `x → −∞` (§2.2), so `W(0) ≠ 0` and
  `R±(k) → −1` as `k → 0`. The barrier reflects all waves of low energy.

*Needs:* §§2.2–2.3.

### 3.3 The dispersion relation and the first trace formula

Let `q ∈ L¹₁` be real, with bound states `iκ_j`. Put `h(k) = log|T(k)| = ½log(1 − |R₊(k)|²)` for
real `k ≠ 0`. Prove the following.
- `h ∈ L¹(ℝ)`.
- `|T(k)| ≤ Π_j|k + iκ_j|/|k − iκ_j|` for `k ∈ ℂ₊` other than the `iκ_j`.
- On `ℂ₊`, `T(k) = Π_j (k + iκ_j)/(k − iκ_j) · O⁰_h(k)`, where
  `O⁰_h = exp(S⁰[h])` is the outer function normalized at infinity of
  DiracScatteringAndNonlinearFourierTransform §2.8, `S⁰[h](k) = (πi)^{−1}∫h(s)/(s − k) ds`.
- **The first trace formula.** `∫q dx = −4Σ_j κ_j − π^{−1}∫log(1 − |R₊(k)|²) dk`
  (`integral_eq_trace_formula`, which also records that there are finitely many `κ_j`).

The representation of `T` is Faddeev (1964), pp. 323–324, Deift and Trubowitz (1979), Lemma 2.5,
pp. 153–156, and Marchenko (1986), (3.5.25), p. 293, proved in §3.5, Problem 2, pp. 302–303. The
trace formula is the first of the family of Zakharov and Faddeev (1971), §3, pp. 25–26, which
Layer 7 proves in full; Faddeev (1964), (1.27), p. 320, and Deift and Trubowitz (1979), p. 150, give
the coefficient `(2i)^{−1}∫q` of `1/k` in `T` that it rests on. Route:
- *Integrability.* Near `k = 0`, `|T(k)| ≥ c|k|` by §3.2, so `h` has at most a logarithmic
  singularity. At infinity `|R₊(k)| = o(1/|k|)` by §2.3, so `h = O(|R₊|²)` is integrable.
- *Upper bound.* As in Marchenko (1986), (3.5.41) in §3.5, Problem 1, pp. 300–302. Put
  `g(k) = T(k)Π_j (k − iκ_j)/(k + iκ_j)`. If `q` vanishes outside a bounded interval, then
  `q ∈ L¹₂`, so `g` is continuous on `ℂ̄₊` by §3.2; since `|g| = |T| ≤ 1` on `ℝ` and `g → 1` at
  infinity, the maximum principle gives `|g| ≤ 1` on `ℂ₊`. In general the truncations
  `q_n = q1_{[−n, n]}` tend to `q` in `L¹₁`, so their Wronskians `W_n` tend to `W` locally
  uniformly on `ℂ₊` (the Volterra equation of §2.2 depends continuously on `q`). As in the route
  of §3.2, `|W_n(k) − 2ik| ≤ C` with one `C` for all `n`, since `‖q_n‖_{1,1} ≤ ‖q‖_{1,1}`. So the
  zeros of `W_n` in `ℂ₊`, at most `1 + ∫|x||q(x)| dx` of them (§3.1), lie in `|k| ≤ C/2`. By
  Hurwitz's theorem, for large `n` each `iκ_j` is the limit of exactly one of them and the others
  tend to `0`, where their factors `|k + iκ|/|k − iκ|` tend to `1`. Let `n → ∞` in
  `|T_n(k)| ≤ Π_j|k + iκ_{n,j}|/|k − iκ_{n,j}|`.
- *Representation (own route).* `g` is holomorphic and zero-free in `ℂ₊`, continuous on `ℂ̄₊ \ {0}`,
  tends to `1` at infinity, and `|g| = |T|` on `ℝ`. Since `ℂ₊` is convex, `g` has a holomorphic
  logarithm `log g` that tends to `0` at infinity: integrate `g′/g` along a horizontal and then a
  vertical segment, which does not depend on the path by Cauchy's theorem for rectangles. Cauchy's
  integral formula for `log g` on the rectangles `[−A, A] × [δ, A]` follows from the same theorem
  applied to the difference quotient `(log g(s) − log g(k))/(s − k)`. Apply it at `k` and, with
  value `0`, at `k̄`; let `δ → 0`, which dominated convergence allows because `c|k| ≤ |g(k)| ≤ 1`
  near `0` (§3.2 and the upper bound), so the singularity at `0` is at most logarithmic, and then
  `A → ∞`, using `log g = O(1/|k|)`. Adding the first identity to the conjugate of the second gives
  `log g(k) = (πi)^{−1}∫log|g(s)|/(s − k) ds = S⁰[h](k)`, which by §2.8 there is the outer function
  normalized at infinity.
- *Trace formula.* Expand at `k = iy`, `y → ∞`: `log T(k) = (2ik)^{−1}∫q + o(1/|k|)` by §2.3,
  `Σ_j log((k + iκ_j)/(k − iκ_j)) = 2iΣ_jκ_j/k + O(|k|^{−3})`, and
  `S⁰[h](k) = −(πik)^{−1}∫h + o(1/|k|)`. Compare the coefficients of `1/k`.

**Checks.**

- `q = −2 sech²x`: `∫q = −4 = −4κ₁`, and `R₊ = 0`.
- `q = U₀ sech²x` with `U₀ < 1/4`: here
  `|R₊(k)|² = cos²(π√(1/4 − U₀))/(sinh²(πk) + cos²(π√(1/4 − U₀)))`, the bound states are
  `κ = √(1/4 − U₀) − 1/2 − n > 0`, and `∫q = 2U₀`. For `U₀ = 0.2` (no bound state), `U₀ = −1`
  (`κ₁ = (√5 − 1)/2`) and `U₀ = −3.7` (two bound states), the right side equals `2U₀` to twelve
  digits under numerical integration.
- The sign of the integral term is forced: for `q ≥ 0`, `q ≠ 0`, there is no bound state and
  `∫q > 0`, while `log(1 − |R₊|²) < 0`.

*Needs:* §§2.2–2.3 and §§3.1–3.2; DiracScatteringAndNonlinearFourierTransform §2.8.

### 3.4 Rapidly decreasing potentials

Let `q ∈ 𝓢(ℝ)` be real. Prove the following.
- For fixed `x`, `m±(x, ·)` is smooth on `ℝ`, and each derivative in `k` is bounded on
  `[a, ∞) × ℝ` (for `m₊`) and on `(−∞, a] × ℝ` (for `m₋`).
- `R₊` and `R₋` are in `𝓢(ℝ)` (Deift and Trubowitz 1979, Remark 12, p. 160).
- `W` is smooth on `ℝ`, and `T` is smooth on `ℝ \ {0}`, and on `ℝ` when `W(0) ≠ 0`.

Route: differentiate the Volterra equations in `k`; the derivative of order `j` satisfies a Volterra
equation whose inhomogeneous term involves `∫(1 + |y|)^j|q(y)| dy`. Decay of `R±` and of its
derivatives follows from the integral formulas of §2.3 by integration by parts in `y`, using that
the `x`-derivatives of `m±` are bounded. At `k = 0`, use the low-energy description of §3.2.

**Checks.**

- `q = −2 sech²x` gives `R± = 0`, and `T(k) = (k + i)/(k − i)` is smooth on `ℝ`, although
  `W(0) = 0`.
- For `q = c·1_{[0,1]}`, which is integrable with compact support but not smooth, `R₊(k)` decays
  only like `1/k²` (Born approximation: `(2ik)^{−1}c(1 − e^{−2ik})/(2ik)`).

*Needs:* §§2.2–2.3 and §3.2.

### Examples

The acceptance examples of this layer are the Pöschl–Teller potentials `−λ(λ + 1)sech²x`, the
potentials `U₀ sech²x`, and the square barrier.

### Dependencies

Layer 2; SchrodingerOperatorsAndSpectralTypes §4.4; DiracScatteringAndNonlinearFourierTransform
§2.8. From Mathlib, Cauchy's integral theorem for rectangles.

## Layer 4: the Marchenko equation

### 4.1 Transformation operators

Let `q ∈ L¹₁` be real. Prove the following.
- **Representation.** There is a unique continuous function `K₊` on `{(x, y) : y ≥ x}` with
  `|K₊(x, y)| ≤ ½τ₀((x + y)/2)exp(τ₁(x) − τ₁((x + y)/2))` such that
  `f₊(x, k) = e^{ikx} + ∫_x^∞ K₊(x, y)e^{iky} dy` for all `x ∈ ℝ` and `k ∈ ℂ̄₊`.
- **Diagonal.** `K₊(x, x) = ½∫_x^∞ q(s) ds`. So `x ↦ K₊(x, x)` is absolutely continuous and
  `q(x) = −2 d/dx K₊(x, x)` for almost every `x`.
- **Derivatives.** The first partial derivatives of `K₊` exist almost everywhere and satisfy
  `|∂ⱼK₊(x, y) + ¼q((x + y)/2)| ≤ ½τ₀(x)τ₀((x + y)/2)exp(τ₁(x) − τ₁((x + y)/2))` for `j = 1, 2`.
- **The left kernel.** In the same way `f₋(x, k) = e^{−ikx} + ∫_{−∞}^x K₋(x, y)e^{−iky} dy`, with
  `K₋(x, x) = ½∫_{−∞}^x q(s) ds`, so `q(x) = 2 d/dx K₋(x, x)`. `K₋` is the kernel `K₊` of the
  potential `q(−·)`, with `K₋(x, y)` equal to that kernel at `(−x, −y)`.

These are Marchenko (1986), Lemmas 3.1.1 and 3.1.2, pp. 174–179, on half-lines, and (3.5.3), p. 284,
for the line, and Deift and Trubowitz (1979), Lemma 2.3, pp. 137–138, whose kernel is
`B(x, y) = 2K₊(x, x + 2y)`. The bound of Marchenko's display on p. 284 for the derivatives of `K±`
is misprinted; the bound above is Marchenko's (3.1.15), p. 178. Route: put
`H(u, v) = K₊(u − v, u + v)`. The representation holds exactly when
`H(u, v) = ½∫_u^∞ q + ∫_u^∞ ∫_0^v q(α − β)H(α, β) dβ dα` for `v ≥ 0` (Marchenko (3.1.12)–(3.1.13),
pp. 175–176). Successive approximations converge, with the `n`-th term at most
`½τ₀(u)(τ₁(u − v) − τ₁(u))ⁿ/n!`, which gives the bound. The integral equation depends only on `q` on
`[u − v, ∞)`, so the half-line proof applies on every half-line `[a, ∞)`, where
`∫_a^∞(y − a)|q(y)| dy < ∞`. Inserting the representation into the Volterra equation of §2.2 and
comparing Fourier transforms in `y` identifies it with `f₊`.

**Checks.**

- `q = 0`: `K± = 0`.
- `q = −2 sech²x`: `K₊(x, y) = −e^{−y}sech x` and `K₋(x, y) = −e^{y}sech x`. Then
  `e^{ikx} + ∫_x^∞ K₊(x, y)e^{iky} dy = e^{ikx}(k + i tanh x)/(k + i)` (§2.2),
  `K₊(x, x) = −(1 − tanh x) = ½∫_x^∞ q`, and both diagonal formulas return `q`. The bound on `K₊`
  holds with equality on the diagonal, since `q ≤ 0`.
- The opposite sign in the left formula, `q = −2 d/dx K₋(x, x)` as printed in Marchenko (1986),
  Lemma 3.5.3, p. 291, returns `2 sech²x` instead of `−2 sech²x` here.

*Needs:* §2.2.

### 4.2 The Marchenko equation

Let `q ∈ L¹₁` be real, with right scattering data `S₊(q) = (R₊; κ₁, …, κ_N; c₊,₁, …, c₊,N)`. Put
`F₊(x) = Σ_j c₊,j² e^{−κ_j x} + (2π)^{−1}∫R₊(k)e^{ikx} dk`, where the integral is the `L²` transform
of the Conventions. Prove the following.
- `F₊` is real. On every half-line `[a, ∞)` it is absolutely continuous, with
  `∫_a^∞|F₊(x)| dx < ∞` and `∫_a^∞(1 + |x|)|F₊′(x)| dx < ∞`.
- **The Marchenko equation.** For every `x`,
  `K₊(x, y) + F₊(x + y) + ∫_x^∞ K₊(x, s)F₊(s + y) ds = 0` for all `y > x`.
- **Comparison with `q`.** For every `a` there is a constant `C(a)` with
  `|q(x) − 4F₊′(2x)| ≤ C(a)τ₀(x)²` for almost every `x ≥ a`.
- **The left equation.** With `F₋(x) = Σ_j c₋,j² e^{κ_j x} + (2π)^{−1}∫R₋(k)e^{−ikx} dk`, the kernel
  `K₋` satisfies `K₋(x, y) + F₋(x + y) + ∫_{−∞}^x K₋(x, s)F₋(s + y) ds = 0` for all `y < x`, and
  `F₋` has the properties above on every half-line `(−∞, a]`.

These are Marchenko (1986), (3.5.15)–(3.5.19′), pp. 289–290, Faddeev (1964), (3.10)–(3.13) and
Theorem 3.1, pp. 326–328, and Deift and Trubowitz (1979), Theorem 4.7, p. 199, whose kernel is
`Ω(y) = 2F₊(2y)`. Marchenko's (3.5.18) prints `K⁺(x + y)` for `K⁺(x, y)`. Faddeev's (3.11) has the
wrong bound-state term, and the definition `s₂₁(k) = ∫F₁(t)e^{2ikt} dt` that it uses (pp. 325, 328
and 331) has the opposite sign in the Fourier transform; Deift and Trubowitz (1979),
p. 123, have the normalization used here. Route:
- *The equation.* For real `k ≠ 0`, `(T(k) − 1)f₋(x, k) = f₊(x, −k) + R₊(k)f₊(x, k) − f₋(x, k)`.
  Multiply by `(2π)^{−1}e^{iky}` with `y > x` and integrate in `k`. By §4.1 the right side gives
  `K₊(x, y) + F_R(x + y) + ∫_x^∞ K₊(x, s)F_R(s + y) ds`, where `F_R` is the reflection part of `F₊`.
  The left side extends to `ℂ₊` with poles at the `iκ_j`, where `T` has residue `ic₊,j²/γ_j` and
  `f₋ = γ_j f₊` (§3.1). Closing the contour in `ℂ₊` by Jordan's lemma, which uses `T − 1 = O(1/|k|)`
  (§2.3) and the bound `|T(k)| ≤ Π_j|k + iκ_j|/|k − iκ_j|` of §3.3, so that `T` is bounded near `0`,
  gives minus the bound-state part of the equation.
- *Regularity.* For fixed `x`, the equation is a Volterra equation for `s ↦ F₊(s)` on `[2x, ∞)`,
  read from infinity: `F₊(x + y) = −K₊(x, y) − ∫_x^∞ K₊(x, s)F₊(s + y) ds`. The bounds of §4.1 give
  `|F₊(2x) + K₊(x, x)| ≤ Cτ₀(x)τ₁(x)` and, differentiating, the comparison with `q`. The weighted
  bound follows, because `xτ₀(x)² ≤ ‖q‖_{1,1}τ₀(x)` for `x ≥ 0` and `∫_a^∞ τ₀ = τ₁(a)`.

**Checks.**

- `q = −2 sech²x`: `F₊(x) = 2e^{−x}`, and `K₊(x, y) = −e^{−y}sech x` solves the equation. The left
  data give `F₋(x) = 2e^{x}`, which `K₋(x, y) = −e^{y}sech x` solves. Here
  `4F₊′(2x) − q(x) = −16e^{−4x} + O(e^{−6x})` and `τ₀(x)² = 16e^{−4x} + O(e^{−6x})` as `x → +∞`, so
  the comparison with `q` is sharp up to the constant; the next term is
  `4F₊′(2x) − q(x) + (∫_x^∞ q)² = O(e^{−6x})`, as in Marchenko (1986), (3.2.21), p. 210.
- To first order in `q`, `K₊(x, y) = −F₊(x + y)`, and with the Born approximation of §2.3,
  `F₊′(x) = ¼q(x/2)`, so `q(x) = 4F₊′(2x)` to first order. A normalization with `R₊(−k)` in place of
  `R₊(k)` gives `−q(−x)` instead.
- `F₊` determines `q` on `[a, ∞)` from its values on `[2a, ∞)` alone (§4.3); with `F₊ = 0` on
  `[2a, ∞)`, `q = 0` on `[a, ∞)`.

*Needs:* §§2.2–2.3, §§3.1–3.3 and §4.1.

### 4.3 Solvability and reconstruction

Let `R : ℝ → ℂ`, `κ₁ > ⋯ > κ_N > 0` and `c₁, …, c_N > 0` satisfy:
- (M1) `R` is continuous on `ℝ \ {0}`, `R(−k) = conj R(k)`, `|R(k)| < 1` for `k ≠ 0`, and
  `R ∈ L²(ℝ)`;
- (M2) `F(x) = Σ_j c_j² e^{−κ_j x} + (2π)^{−1}∫R(k)e^{ikx} dk` is absolutely continuous on every
  `[a, ∞)`, with `∫_a^∞|F| < ∞` and `∫_a^∞(1 + |x|)|F′(x)| dx < ∞`.

Prove the following.
- **Unique solvability.** For every `x ∈ ℝ` the equation
  `K(x, y) + F(x + y) + ∫_x^∞ K(x, s)F(s + y) ds = 0`, `y > x`, has exactly one solution
  `K(x, ·) ∈ L¹(x, ∞)`. It is continuous and bounded in `y`.
- **Reconstruction.** `x ↦ K(x, x)` is absolutely continuous, and `q(x) = −2 d/dx K(x, x)` satisfies
  `∫_a^∞(1 + |x|)|q(x)| dx < ∞` for every `a`. For `k ∈ ℂ̄₊`,
  `f(x, k) = e^{ikx} + ∫_x^∞ K(x, y)e^{iky} dy` solves `−f″ + qf = k²f` and is the Jost solution of
  §2.2: `e^{−ikx}f(x, k)` satisfies the Volterra equation of `m₊` on every half-line `[a, ∞)`.
- **Inversion.** For real `q ∈ L¹₁` and `(R, κ, c) = S₊(q)`, the solution `K` is the kernel `K₊` of
  §4.1, and `q = −2 d/dx K₊(x, x)`. In particular `S₊(q)` determines `q` almost everywhere
  (`ae_eq_of_scatteringData_eq`).
- The same holds for the left equation of §4.2 on half-lines `(−∞, a]`, with `q = 2 d/dx K(x, x)`.

These are Marchenko (1986), Lemma 3.5.3, pp. 291–292, Faddeev (1964), Theorems 3.2 and 3.3 and
(3.30)–(3.35), pp. 331–333, and Deift and Trubowitz (1979), pp. 213–215. Marchenko's Lemma 3.5.3
prints `q⁻ = −2 d/dx K⁻(x, x)` for the left equation; the sign is `+` (§4.1, Checks). Route:
- *Fredholm alternative.* `F` is bounded and integrable on `[2x, ∞)`, so
  `Ω_x g(y) = ∫_x^∞ F(s + y)g(s) ds` is a compact operator on `L¹(x, ∞)` (Marchenko (1986),
  Lemma 3.3.1, p. 219). By Mathlib's `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`,
  `I + Ω_x` is invertible as soon as `g + Ω_x g = 0` forces `g = 0`.
- *Positivity.* Since `F` is real, it suffices to take `g` real. A solution `g ∈ L¹` of the
  homogeneous equation is bounded, so it lies in `L²(x, ∞)`. With `G(k) = ∫g(s)e^{iks} ds`,
  `0 = ⟨g + Ω_x g, g⟩ = (2π)^{−1}∫|G|² + Σ_j c_j²(∫g(s)e^{−κ_j s} ds)² + (2π)^{−1}∫R(k)G(k)² dk`.
  Since `|G(k)²| = |G(k)|²`, the right side is at least `(2π)^{−1}∫(1 − |R|)|G|²`, so `G = 0`.
- *Regularity and the equation.* Own route: for `F` with two derivatives satisfying the bounds of
  (M2), differentiate the equation and use uniqueness to get `(∂ₓ² − ∂_y²)K = q(x)K` with
  `q = −2 d/dx K(x, x)`, and hence the equation for `f`. In general, mollify `F`: for smooth
  `ρ_ε ≥ 0` of integral `1`, `F ∗ ρ_ε` is the function of the data with reflection coefficient
  `R(k)∫ρ_ε(s)e^{−iks} ds` and coefficients `c_j²∫e^{κ_j s}ρ_ε(s) ds`, which still satisfy (M1)–(M2)
  because `|∫ρ_ε(s)e^{−iks} ds| ≤ 1`. The solutions converge in the norms of (M2), and the Volterra
  equation passes to the limit. The weighted bound on `q` is the comparison of §4.2 read backwards:
  `|q(x) − 4F′(2x)| ≤ C(a)(∫_{2x}^∞|F′|)²`.
- *Inversion.* By §4.2, `K₊(x, ·)` solves the equation built from `S₊(q)`, and the solution is
  unique.

**Checks.**

- The data `(0; κ; c)` with one eigenvalue: `F(x) = c²e^{−κx}` and
  `K(x, y) = −c²e^{−κ(x + y)}/(1 + c²e^{−2κx}/(2κ))`, so
  `q = −2κ²sech²(κ(x − x₀))` with `x₀ = (2κ)^{−1}log(c²/(2κ))`. For `κ = 1`, `c² = 2` this is
  `−2 sech²x`.
- Positivity needs positive coefficients `c_j²`: for `F(x) = −c²e^{−κx}` the homogeneous equation on
  `L¹(x, ∞)` has the nonzero solution `e^{−κs}` at the `x` where `c²e^{−2κx} = 2κ`.

*Needs:* §2.2 and §§4.1–4.2. From Mathlib, the Fredholm alternative for compact operators and
Plancherel's theorem.

### Examples

The acceptance examples of this layer are the free potential, the one-eigenvalue reflectionless
data, and the first-order (Born) approximation.

### Dependencies

Layers 2 and 3. From Mathlib, the Fredholm alternative
(`IsCompactOperator.hasEigenvalue_or_mem_resolventSet`), the `L²` Fourier transform and Plancherel's
theorem.

## Layer 5: characterization of the scattering data

Let `R : ℝ → ℂ`, `κ₁ > ⋯ > κ_N > 0` and `c₁, …, c_N > 0`. Put `h = ½log(1 − |R|²)` and
`T_S(k) = Π_j (k + iκ_j)/(k − iκ_j) · O⁰_h(k)` for `k ∈ ℂ₊` (§3.3). The conditions on `(R; κ; c)`
are:
- (D1) `R` is continuous on `ℝ \ {0}`, `R(−k) = conj R(k)`, there is `C > 0` with
  `|R(k)| ≤ 1 − Ck²/(1 + k²)` for `k ≠ 0`, and `R(k) = O(1/|k|)` as `|k| → ∞`;
- (D2) `x ↦ (2π)^{−1}∫R(k)e^{ikx} dk` is absolutely continuous, and its derivative `Φ₊` satisfies
  `∫_a^∞(1 + |x|)|Φ₊(x)| dx < ∞` for every `a`;
- (D3) `k ↦ k/T_S(k)` extends continuously to `ℂ̄₊`, and `(k/T_S(k))(R(k) + 1) → 0` as `k → 0` in
  `ℝ`;
- (D4) with `R₋ = −conj(R)T_S/conj T_S` on `ℝ \ {0}`, `x ↦ (2π)^{−1}∫R₋(k)e^{−ikx} dk` is absolutely
  continuous, and its derivative `Φ₋` satisfies `∫_{−∞}^a(1 + |x|)|Φ₋(x)| dx < ∞` for every `a`.

### 5.1 Necessary conditions

Let `q ∈ L¹₁` be real, with right data `S₊(q) = (R₊; κ; c₊)`, and let `T` be its transmission
coefficient. Prove that `S₊(q)` satisfies the conditions (D1)–(D4) above. In particular:
- `R₊` is continuous on `ℝ \ {0}`, `R₊(−k) = conj R₊(k)`, `R₊(k) = O(1/|k|)` as `|k| → ∞`, and there
  is `C > 0` with `|R₊(k)| ≤ 1 − Ck²/(1 + k²)` for real `k ≠ 0`.
- `T` is the function `T_S` built above from `|R₊|` and the `κ_j`.
- `R₋ = −conj(R₊)T/conj T` on `ℝ \ {0}`, and `c₋,j² = −(Res_{k = iκ_j}T)²/c₊,j²`.

Route: §2.3 for the symmetries and the decay, §3.2 for the bound near `k = 0` (with
`1 − |R₊|² = |T|²`) and for the continuity of `k/T`, §3.3 for `T = T_S`, §4.2 for the weighted
bounds on `F₊` and `F₋`. The relations between left and right data follow from
`T conj R₊ + R₋ conj T = 0` (§2.3) and from `Res T = ic₊,j²/γ_j` and `c₋,j = c₊,j/|γ_j|` (§3.1).

**Checks.**

- `q = −2 sech²(x − x₀)`: `T(k) = (k + i)/(k − i)`, `Res_{k = i}T = 2i`, `c₊,₁² = 2e^{2x₀}`, and
  `−(2i)²/c₊,₁² = 2e^{−2x₀} = c₋,₁²`.
- The lower bound of §3.2 is a real condition. Deift and Trubowitz (1979), Remark 5.5, pp. 215–216,
  take the transmission coefficient `T` of a potential `q ≥ 0` in `C_c^∞`, which has no bound states
  and `T(0) = 0`, and the data `t = T³`, `r₊ = R₊(1 + |T|² + |T|⁴)^{1/2}`, `r₋ = −conj(r₊)t/conj t`.
  These satisfy unitarity, `|t|² + |r±|² = 1`, and all the conditions of Faddeev (1964),
  Theorem 3.4, including `r±(0) = −1`, but `t(k)` vanishes like `k³` at `0`, which §3.2 excludes.

*Needs:* Layers 2–4.

### 5.2 Sufficiency

Let `(R; κ; c)` satisfy (D1)–(D4). Prove that there is exactly one real `q ∈ L¹₁` with
`S₊(q) = (R; κ; c)`, and that it is `q = −2 d/dx K(x, x)` for the solution `K` of §4.3. With §5.1,
the map `S₊` is a bijection from the real potentials in `L¹₁` onto the data satisfying (D1)–(D4).

This is Marchenko (1986), Theorem 3.5.1, pp. 294–295, with its proof on pp. 295–300, restated in the
present notation. As printed, its first condition reads "`r⁺(λ) = r⁺(−λ)`", without the conjugation,
and the constant `C` is not quantified. Deift and Trubowitz (1979), Theorem 5.3, p. 212,
characterize the data of real potentials with `∫(1 + x²)|q| < ∞` and no bound states, and Remark 5.5
there explains why the characterization of Faddeev (1964), Theorem 3.4, pp. 335–336, is incomplete:
its condition at `k = 0` does not control the order of the zero of `T`, and the proof of Lemma 3.1
there, p. 335, divides by `T` near `k = 0`. The bound in (D1), which near `k = 0` says
`|T_S(k)| ≥ c|k|` (Deift and Trubowitz's condition (2) in Remark 5.5, pp. 215–216), and the
condition (D3) at `k = 0` close this gap. Route:
- *The two half-lines.* (D1) and (D2) give (M1) and (M2) of §4.3 for `(R; κ; c)`, since `R ∈ L²` and
  `(2π)^{−1}∫R(k)e^{ikx} dk = −∫_x^∞ Φ₊` once it tends to `0` at `+∞`. So §4.3 gives `q₊` on every
  `[a, ∞)` with its Jost solution `f₊`. The left data are `(R₋; κ; c₋)` with
  `c₋,j² = −(Res_{iκ_j}T_S)²/c_j²`; (D1) and (D4) give the left form of (M1)–(M2), and §4.3 gives
  `q₋` on every `(−∞, a]` with its Jost solution `f₋`.
- *The scattering relations.* Show `T_S f₋(x, k) = f₊(x, −k) + R(k)f₊(x, k)` and
  `T_S f₊(x, k) = f₋(x, −k) + R₋(k)f₋(x, k)` for real `k ≠ 0`, and `f₋(·, iκ_j) = γ_j f₊(·, iκ_j)`
  with `Res_{iκ_j}T_S = ic_j²/γ_j`. For fixed `x`, the differences of the two sides are boundary
  values of functions holomorphic in `ℂ₊` that vanish at infinity, and a Liouville argument in `ℂ₊`
  shows they vanish (Marchenko (1986), (3.5.27)–(3.5.39), pp. 296–300). (D3) controls these
  functions near `k = 0`.
- *Conclusion.* Both `f₊(·, k)` and `f₊(·, −k)` are combinations of `f₋(·, ±k)`, so they solve both
  equations, and `q₊ = q₋` on `ℝ`. This `q` lies in `L¹₁`, its Jost solutions are `f±`, and its
  right data are `(R; κ; c)`. Uniqueness is §4.3.

**Checks.**

- The free data `(0; ∅; ∅)`: `T_S = 1`, and `q = 0`.
- The data `(0; κ; c)` give `q = −2κ²sech²(κ(x − x₀))`, `x₀ = (2κ)^{−1}log(c²/(2κ))` (§4.3), whose
  transmission coefficient `(k + iκ)/(k − iκ)` is `T_S`.
- For data of potentials, (D3) holds in both cases of §3.2: in the generic case `k/T_S → W(0)/(2i)`
  and `R + 1 → 0`, and in the exceptional case `k/T_S → 0` and `R` is bounded.
- The data `(r₊; ∅; ∅)` of Deift and Trubowitz in §5.1 satisfy (D2) but neither (D1) nor (D3):
  `1 − |r₊|² = |t|² = |T|⁶` vanishes like `k⁶` at `0`, so `|r₊(k)| ≤ 1 − Ck²/(1 + k²)` fails near
  `0`; and their `T_S` is `t = T³`, so `k/t(k)` is unbounded near `0`.

*Needs:* §§3.2–3.3, §4.3 and §5.1; DiracScatteringAndNonlinearFourierTransform §2.8.

### 5.3 Left and right data, translations and reflections

Let `q ∈ L¹₁` be real. Prove the following.
- The right data `S₊(q)` determine the left data `S₋(q)` by §5.1, and conversely; either determines
  `q`.
- For `x₀ ∈ ℝ`, the potential `q(· − x₀)` has `T` unchanged, `R₊(k)e^{−2ikx₀}`, `R₋(k)e^{2ikx₀}`,
  `c₊,j²e^{2κ_j x₀}` and `c₋,j²e^{−2κ_j x₀}`.
- The potential `q(−·)` has `T` unchanged, and its right data are the left data of `q`.

Route: the Jost solutions of `q(· − x₀)` are `e^{±ikx₀}f±(x − x₀, k)`, and those of `q(−·)` are
`f∓(−x, k)`; insert these into the scattering relations and the definition of the norming
constants.

**Checks.**

- `q = −2 sech²(x − x₀)`: `c₊,₁² = 2e^{2x₀}` and `c₋,₁² = 2e^{−2x₀}`, as in §3.1.
- The first Born approximation `R₊(k) = (2ik)^{−1}∫e^{−2iky}q(y) dy` of §2.3 acquires the factor
  `e^{−2ikx₀}` under translation.

*Needs:* §§2.2–2.3, §3.1 and §5.1.

### Examples

The acceptance examples of this layer are the free data, the one-eigenvalue reflectionless data with
their translates, and the counterexample of Deift and Trubowitz to Faddeev's condition at `k = 0`.

### Dependencies

Layers 2–4; DiracScatteringAndNonlinearFourierTransform §2.8.

## Layer 6: KdV by inverse scattering

### 6.1 Evolution of the scattering data

Let `u` be a Schwartz solution of (KdV). For each `t` let `T(·, t)`, `S₊(u(t))` and `S₋(u(t))` be
the scattering coefficients and data of `u(t)`. Prove the following.
- `T(k, t) = T(k, 0)`, so the bound states `iκ_j` and their number do not depend on `t`.
- `R₊(k, t) = R₊(k, 0)e^{8ik³t}` and `c₊,j(t)² = c₊,j(0)²e^{8κ_j³t}`.
- `R₋(k, t) = R₋(k, 0)e^{−8ik³t}` and `c₋,j(t)² = c₋,j(0)²e^{−8κ_j³t}`.

`Suggested.lean` states the laws for `T` and `R₊` (`scatteringCoeff_of_isSchwartzKdVSolution`) and
for the bound states and `c₊,j` (`normingConstant_of_isSchwartzKdVSolution`).

These are Gardner, Greene, Kruskal and Miura (1974), Theorem 2.2, (2.21)–(2.23), p. 105, whose `c_m`
is `c₊,j`, and Marchenko (1986), p. 325 and (4.2.10), which prints `m_k⁺(0)` for `m_k⁺(0)²`.
Zakharov and Faddeev (1971), (5), p. 19, give the right-data law for their left data; the left law
is the one above. Route:
- *Regularity.* Since `t ↦ ∂ₜu(t) = 6u∂ₓu − ∂ₓ³u` is continuous into `𝓢(ℝ)`, `t ↦ u(t)` is
  continuously differentiable into every weighted space `L¹((1 + |x|)^m dx)`, and by the Volterra
  equations of §2.2 so are `m±(x, k; t)`, with derivatives in `t` that vanish as `x → ±∞`.
- *The Jost solutions move by `B`.* Differentiating `(L_{u(t)} − k²)f₊ = 0` in `t` and using §1.1
  gives `(L_{u(t)} − k²)(∂ₜf₊ − B_{u(t)}f₊) = 0`. As `x → +∞`,
  `∂ₜf₊ − B_{u(t)}f₊ = −4ik³e^{ikx} + o(1)`, so `∂ₜf₊ = B_{u(t)}f₊ − 4ik³f₊`, and in the same way
  `∂ₜf₋ = B_{u(t)}f₋ + 4ik³f₋`.
- *The coefficients.* Differentiate `T f₋(·, k) = f₊(·, −k) + R₊f₊(·, k)` in `t` and insert these
  equations. The terms with `B` cancel, and `∂ₜT f₋ = (∂ₜR₊ − 8ik³R₊)f₊`. Since `f₋` and `f₊` are
  independent, `∂ₜT = 0` and `∂ₜR₊ = 8ik³R₊`.
- *The norming constants.* The `κ_j` are constant by §1.3. At `k = iκ_j`,
  `∂ₜf₊ = B_{u(t)}f₊ − 4κ_j³f₊`, and `B_{u(t)}` is skew-symmetric, so
  `d/dt ∫f₊² = −8κ_j³∫f₊²`. The left data follow from §5.1.

**Checks.**

- The one-soliton `u = −2κ²sech²(κ(x − 4κ²t − x₀))` has `c₊(t)² = 2κe^{2κx₀ + 8κ³t}` (§3.1, §5.3),
  in agreement with the law above.
- To first order in `u`, `R₊(k, t) = (2ik)^{−1}∫e^{−2iky}u(t, y) dy`, and the Fourier transform of
  the linear equation `∂ₜu + ∂ₓ³u = 0` at frequency `2k` is multiplied by `e^{8ik³t}`.
- A law `c₊(t)² = c₊(0)²e^{−8κ³t}` would move the one-soliton to the left, against the sign of
  (KdV).

*Needs:* §1.1, §1.3, §§2.2–2.3, §3.1 and §5.1; FourierRestrictionSpacesAndKdV §5.2.

### 6.2 The solution by inverse scattering

Let `u₀ ∈ 𝓢(ℝ)` be real, with `S₊(u₀) = (R; κ; c)`, and let `u` be the Schwartz solution of (KdV)
with `u(0) = u₀` (FourierRestrictionSpacesAndKdV §5.2). Put
`F(x; t) = Σ_j c_j²e^{8κ_j³t − κ_j x} + (2π)^{−1}∫R(k)e^{8ik³t + ikx} dk`. Prove that for every
`t ∈ ℝ`:
- `(Re^{8ik³t}; κ; c_je^{4κ_j³t})` satisfies (D1)–(D4) of Layer 5;
- `u(t, x) = −2 d/dx K(x, x; t)`, where `K(x, ·; t)` is the solution of the Marchenko equation of
  §4.3 with `F(·; t)` (`exists_isMarchenkoSolution_of_isSchwartzKdVSolution`).

These are Gardner, Greene, Kruskal and Miura (1974), §2.4, (2.24)–(2.26), p. 106, and Marchenko
(1986), (4.2.10′)–(4.2.12), p. 325. Both state the recipe for a solution that is assumed to exist
and decay; Marchenko, pp. 326–328, shows conversely that the recipe solves (KdV) when `F` satisfies
(4.2.18), which Marchenko states holds for compactly supported smooth initial data. Route: by §6.1,
`S₊(u(t))` is the evolved data, which therefore satisfies (D1)–(D4) by §5.1, and §4.3 recovers
`u(t)` from it. The existence of `u` is FourierRestrictionSpacesAndKdV §5.2, so no converse is
needed.

**Checks.**

- `u₀ = −2 sech²x`: `F(x; t) = 2e^{8t − x}`, and the reconstruction is `−2 sech²(x − 4t)`.
- For small `u₀`, the reconstruction to first order is the solution of `∂ₜu + ∂ₓ³u = 0`, by the
  Checks of §4.2 and §6.1.

*Needs:* §4.3, §§5.1–5.2 and §6.1; FourierRestrictionSpacesAndKdV §5.2.

### 6.3 Reflectionless potentials and N-solitons

Let `κ₁ > ⋯ > κ_N > 0` and `c₁, …, c_N > 0`. Let `A(t, x)` be the `N × N` matrix with entries
`A_{jl} = c_jc_l e^{4(κ_j³ + κ_l³)t − (κ_j + κ_l)x}/(κ_j + κ_l)`, and put
`u(t, x) = −2∂ₓ² log det(I + A(t, x))`. Prove the following.
- `A(t, x)` is a positive semidefinite Gram matrix, so `det(I + A) ≥ 1`.
- `u` is a Schwartz solution of (KdV) (`isSchwartzKdVSolution_nSoliton`). For every `t`, `u(t)` is
  reflectionless, its bound states are `iκ₁, …, iκ_N`, and `c₊,j(t)² = c_j²e^{8κ_j³t}`.
- Every real `q ∈ L¹₁` with `R₊ ≡ 0` is `u(0)` for its own `κ_j` and `c_j = c₊,j`.
- For `N = 1`, `u(t, x) = −2κ²sech²(κ(x − 4κ²t − x₀))` with `x₀ = (2κ)^{−1}log(c²/(2κ))`.
- `∫u(t, x) dx = −4Σ_jκ_j`.

These are Gardner, Greene, Kruskal and Miura (1974), Theorems 3.1–3.3, pp. 111–112, Marchenko
(1986), (4.2.19)–(4.2.20), pp. 329–330, and Deift and Trubowitz (1979), Theorem 3.6 and Remark 3.3,
pp. 176–180. The one-soliton is Gardner, Greene, Kruskal and Miura (1974), (3.1), p. 107, with
`a = 2κ`. Route:
- *Gram matrix.* `A_{jl} = ∫_x^∞ φ_j(s)φ_l(s) ds` with `φ_j(s) = c_je^{4κ_j³t − κ_j s}`.
- *Marchenko.* For the data `(0; κ; c̃)` with `c̃_j = c_je^{4κ_j³t}` the kernel of §4.3 is degenerate,
  and `K(x, y; t) = −Σ_j c̃_jψ_j(x)e^{−κ_j y}` with `(I + A)ψ = E`, `E_j = c̃_je^{−κ_j x}`. Since
  `∂ₓA = −EEᵀ`, Jacobi's formula gives `K(x, x; t) = −Eᵀ(I + A)^{−1}E = ∂ₓ log det(I + A)`. So
  `u(t)` is the potential of these data, which satisfy (D1)–(D4) of Layer 5.
- *Schwartz solution.* `u(0)` and its derivatives decay like `e^{−2κ_N|x|}`, so `u(0) ∈ 𝓢(ℝ)`. By
  §6.2 the Schwartz solution with this initial value is the reconstruction from the evolved data,
  which is `u(t)`.
- *Every reflectionless potential.* By §4.3 a potential is determined by its data.
- *Integral.* The trace formula of §3.3 with `R₊ = 0`.

**Checks.**

- `N = 1`, `κ = 1`, `c² = 2`: `u(0) = −2 sech²x` (§3.1).
- `N = 2`, `κ = (2, 1)`: with the constants of `u(0) = −6 sech²x`,
  `u = −12(3 + 4cosh(2x − 8t) + cosh(4x − 64t))/(3cosh(x − 28t) + cosh(3x − 36t))²` (Gardner,
  Greene, Kruskal and Miura 1974, p. 108). At `t = 0` the identities `3cosh x + cosh 3x = 4cosh³x`
  and `3 + 4cosh 2x + cosh 4x = 8cosh⁴x` give `−6 sech²x`, a Pöschl–Teller potential of §3.1.
- With `N = 2` the formula solves (KdV) exactly, by direct differentiation.

*Needs:* §3.1, §3.3, §4.3, §5.2 and §6.2; FourierRestrictionSpacesAndKdV §5.2; Tau Ceti's
`Matrix.hasFDerivAt_det`.

### 6.4 Separation into solitons

Let `u` be the N-soliton of §6.3. For `j = 1, …, N` put `x_j⁰ = (2κ_j)^{−1}log(c_j²/(2κ_j))`,
`x_j⁺ = x_j⁰ + κ_j^{−1}Σ_{l < j}log((κ_l − κ_j)/(κ_l + κ_j))` and
`x_j⁻ = x_j⁰ + κ_j^{−1}Σ_{l > j}log((κ_j − κ_l)/(κ_j + κ_l))`. Prove that
`sup_x |u(t, x) − Σ_j(−2κ_j²sech²(κ_j(x − 4κ_j²t − x_j^±)))| → 0` as `t → ±∞`. So each soliton moves
with speed `4κ_j²`, and the collisions shift it by `x_j⁺ − x_j⁻ = κ_j^{−1}(Λ_j⁺ − Λ_j⁻)`, with
`Λ_j⁺ = Σ_{l > j}log((κ_j + κ_l)/(κ_j − κ_l))` and `Λ_j⁻ = Σ_{l < j}log((κ_l + κ_j)/(κ_l − κ_j))`.
`Suggested.lean` states the two limits (`tendstoUniformly_nSoliton_atTop`,
`tendstoUniformly_nSoliton_atBot`), with the positions `nSolitonPosition`.

This is Gardner, Greene, Kruskal and Miura (1974), Theorem 3.7, (3.55), p. 122. Ablowitz and Segur
(1981), (1.4.41)–(1.4.44), p. 41, print the shift with the opposite sign. Lax (1968), Theorem 2.1,
p. 485, proves that two-soliton solutions separate, without the shift. Route: near the curve
`x = 4κ_j²t`, the diagonal entries `A_{ll}` with `l < j` tend to `∞` as `t → +∞` and to `0` as
`t → −∞`, and those with `l > j` do the opposite: the faster solitons are ahead after the collisions
and behind before them. Factoring the large entries out of `det(I + A)` with the Cauchy determinant
`det(1/(κ_a + κ_b)) = Π_{a < b}(κ_a − κ_b)²/Π_{a, b}(κ_a + κ_b)` leaves, up to factors `e^{α + βx}`
with `α` and `β` independent of `x`, which `∂ₓ² log` annihilates, and up to relative errors that
tend to `0` near the curve, the one-soliton determinant `1 + c_j²e^{8κ_j³t − 2κ_j x}/(2κ_j)` with
`c_j²` multiplied by `Π_{l < j}((κ_l − κ_j)/(κ_l + κ_j))²` as `t → +∞` and by
`Π_{l > j}((κ_j − κ_l)/(κ_j + κ_l))²` as `t → −∞`. Away from all the curves, `u` is exponentially
small.

**Checks.**

- `N = 2`, `κ = (2, 1)`: the faster soliton moves forward by `½log 3 ≈ 0.549` and the slower one
  back by `log 3 ≈ 1.099` (Gardner, Greene, Kruskal and Miura 1974, p. 122, check these
  numerically).
- `Σ_jκ_j(x_j⁺ − x_j⁻) = 0`. Since `d/dt ∫xu dx = −3∫u² dx` and `∫u² dx` does not depend on `t`
  (integrate `2u∂ₜu` by parts), `∫xu dx` is affine in `t`; it equals
  `−4Σ_jκ_j(4κ_j²t + x_j^±) + o(1)` at the two ends, so the two constant terms agree.

*Needs:* §6.3.

### Examples

The acceptance examples of this layer are the one-soliton, the two-soliton `u(0) = −6 sech²x`, and
the first-order (Airy) approximation.

### Dependencies

Layers 1–5; FourierRestrictionSpacesAndKdV §5.2. From Tau Ceti, Jacobi's formula.

## Layer 7: conservation laws, Gardner's bracket and the KdV hierarchy

### 7.1 The asymptotic expansion of `log T`

Define polynomials `σ_n` in `q` and its derivatives by `σ₁ = q` and
`σ_{n+1} = −∂ₓσ_n − Σ_{m=1}^{n−1}σ_mσ_{n−m}`. So `σ₂ = −q′`, `σ₃ = q″ − q²`, `σ₄ = −q‴ + 4qq′` and
`σ₅ = q⁗ − 6qq″ − 5q′² + 2q³`. Let `q ∈ 𝓢(ℝ)` be real. Prove the following.
- For `|k|` large in `ℂ̄₊`, `f₊(x, k) = exp(ikx − ∫_x^∞ χ(y, k) dy)`, where `χ = ∂ₓ log m₊` satisfies
  the Riccati equation `∂ₓχ + 2ikχ + χ² = q`, and for every `N`,
  `χ(x, k) = Σ_{n=1}^N σ_n(x)(2ik)^{−n} + O(|k|^{−N−1})` uniformly in `x`. For `k ∈ ℂ₊` the
  remainder is integrable in `x`, and in each sector `{Im k ≥ ε|k|}`, `ε > 0`, its `L¹` norm is
  `O(|k|^{−N−1})`.
- For `k ∈ ℂ₊` with `|k|` large, `log T(k) = ∫χ(x, k) dx`, and for every `N`,
  `log T(k) = Σ_{n=1}^N (2ik)^{−n}∫σ_n dx + O(|k|^{−N−1})` as `|k| → ∞` in each sector
  `{Im k ≥ ε|k|}`.
- Each `σ_{2n}` is the derivative of a polynomial in `q` and its derivatives, so `∫σ_{2n} = 0`.

These are Zakharov and Faddeev (1971), (27), p. 26, and Marchenko (1986), §4.2, Problem 1, p. 330,
whose recursion prints `σ_j` for `σ_l` in the sum, and in the opposite sign of `q`, Ablowitz and
Segur (1981), (1.6.14)–(1.6.16), pp. 55–56. Route:
- *Riccati.* For `|k| ≥ k₀`, `m₊` has no zeros by §2.2, so `χ` is defined, and `f″ = (q − k²)f`
  turns into the Riccati equation. Comparing coefficients of `(2ik)^{−n}` gives the recursion.
- *Remainder.* The difference `ρ_N` between `χ` and the truncated sum satisfies
  `∂ₓρ_N + 2ikρ_N = E_N − ρ_N(2χ_N + ρ_N)` with `E_N = O(|k|^{−N})` in every weighted norm, and
  `ρ_N(x) = ∫_x^∞ e^{2ik(y − x)}(…)(y) dy` is bounded by a Volterra argument.
- *`log T`.* For `Im k > 0` and `|k| ≥ k₀`, the Volterra equation of §2.2 and dominated convergence
  give `m₊(x, k) → 1 − (2ik)^{−1}∫q m₊ dy` as `x → −∞`, because `D_k(y − x) → −(2ik)^{−1}`. Since
  also `m₊′(x, k) → 0`, the Wronskian with `f₋ ~ e^{−ikx}` at `−∞` shows that this limit is
  `W(k)/(2ik) = 1/T(k)` (§2.3). So `1/T = exp(−∫χ)`.
- *Even terms.* With `χ = χ_odd + χ_even` in powers of `k`, the Riccati equation gives
  `2χ_even = −∂ₓ log(1 + χ_odd/(ik))` termwise.

**Checks.**

- `q = −2κ²sech²(κx)`: `log T = log((k + iκ)/(k − iκ)) = 2iκ/k − (2i/3)κ³/k³ + O(k^{−5})`, and
  `∫σ₁ = −4κ`, `∫σ₃ = −∫q² = −(16/3)κ³` give the same two terms.
- The recursion with `σ_{n−l}σ_n` in place of `σ_{n−l}σ_l`, as printed in Marchenko, gives
  `σ₃ = q″ + qq′`, which fails the Riccati equation at order `(2ik)^{−2}`.

*Needs:* §§2.2–2.3 and §3.4.

### 7.2 The trace formulas

Let `q ∈ 𝓢(ℝ)` be real, with bound states `iκ_j` and reflection coefficient `R₊`. Prove that for
every `n ≥ 0`,
`∫σ_{2n+1} dx = −(2^{2n+2}/(2n + 1))Σ_jκ_j^{2n+1} − ((−1)ⁿ2^{2n}/π)∫k^{2n}log(1 − |R₊(k)|²) dk`. For
`n = 0, 1, 2` this reads `∫q = −4Σκ_j − π^{−1}∫log(1 − |R₊|²)`,
`∫q² = (16/3)Σκ_j³ − (4/π)∫k²log(1 − |R₊|²)` and
`∫(q′² + 2q³) = −(64/5)Σκ_j⁵ − (16/π)∫k⁴log(1 − |R₊|²)`. `Suggested.lean` states every `n`
(`integral_sigma_eq_trace_formula`) and, as an instance, the case `n = 1`
(`integral_sq_eq_trace_formula`).

These are Zakharov and Faddeev (1971), (25) and p. 26, and Ablowitz and Segur (1981), (1.6.22),
p. 57, in the opposite sign of `q`. Gardner, Greene, Kruskal and Miura (1974), (3.27), p. 115, use
the inequality `∫q² ≥ (16/3)Σκ_j³` that the case `n = 1` gives. Route: expand both sides of the
representation of §3.3 at `k = iy`, `y → ∞`. The Blaschke factors give
`Σ_j log((k + iκ_j)/(k − iκ_j)) = Σ_m (2/(2m + 1))Σ_j(iκ_j/k)^{2m+1}`. The function
`h = ½log(1 − |R₊|²)` is even, integrable, and decays faster than every power by §3.4, so
`S⁰[h](k) = −(πi)^{−1}Σ_m k^{−2m−1}∫s^{2m}h(s) ds + O(|k|^{−N})`. Compare with §7.1.

**Checks.**

- `q = −2κ²sech²(κx)`: `R₊ = 0`, and `∫q = −4κ`, `∫q² = 16κ³/3`, `∫(q′² + 2q³) = −64κ⁵/5`.
- `q = U₀sech²x` with `U₀ ∈ {0.2, −0.5, −1, −2, −3.7}`, with `|R₊|²` and the `κ_j` as in §3.3: the
  three formulas hold to twelve digits under numerical integration.
- For `q ≥ 0` there are no bound states, and `n = 1` gives `∫q² = −(4/π)∫k²log(1 − |R₊|²)`.
- For the N-soliton `u` of §6.3, `R₊ = 0` and the case `n = 1` gives
  `∫u(t, x)² dx = (16/3)Σ_jκ_j³`.

*Needs:* §§3.3–3.4 and §7.1; DiracScatteringAndNonlinearFourierTransform §2.8.

### 7.3 Infinitely many conserved quantities

For real `q ∈ 𝓢(ℝ)` put `H_n(q) = (−1)ⁿ∫σ_{2n+1}(q) dx`. Then `H₀ = ∫q`, `H₁ = ∫q²`,
`H₂ = ∫(q′² + 2q³)` and `H₃ = ∫(q″² + 10qq′² + 5q⁴)`. Let `u` be a Schwartz solution of (KdV).
For `n = 1, 2`, FourierRestrictionSpacesAndKdV §5.1 shows that `H_n(u(t))` does not depend on `t`.
Prove that `H_n(u(t))` does not depend on `t` for every other `n ≥ 0`. `Suggested.lean` states
every `n` (`integral_sigma_eq_of_isSchwartzKdVSolution`) and, as an instance, the case `n = 3`
(`integral_kdvH3_eq_of_isSchwartzKdVSolution`).

These are the conservation laws of Miura, Gardner and Kruskal (1968), pp. 1205–1206, in other units,
and of Zakharov and Faddeev (1971), pp. 18 and 26. Route: `T(·, t)` does not depend on `t` by §6.1,
and the `H_n` are, up to constants, the coefficients of its expansion in §7.1. Alternatively, by
§7.2 they depend only on the `κ_j` and on `|R₊|`, which §6.1 shows are constant.

**Checks.**

- `H₃` is conserved, while `∫(q″² + 10qq′² − 5q⁴)` is not; Tao (2006), (4.7), p. 199, prints the
  `q⁴` term with this wrong sign.
- For the N-soliton of §6.3, `H_n = (−1)^{n+1}(2^{2n+2}/(2n + 1))Σ_jκ_j^{2n+1}` (§7.2 with
  `R₊ = 0`).

*Needs:* §6.1, §7.1 and §7.2; FourierRestrictionSpacesAndKdV §5.1.

### 7.4 Gardner's bracket and the KdV hierarchy

A **local functional** is `F(q) = ∫P(q, q′, …, q^{(m)}) dx` on real `q ∈ 𝓢(ℝ)`, for a polynomial `P`
with `P(0) = 0`. Its variational derivative is `δF/δq = Σ_j(−∂ₓ)^j(∂P/∂q^{(j)})`, and Gardner's
bracket is `{F, G} = ∫(δF/δq)∂ₓ(δG/δq) dx`. Put `G_n = δH_n/δq` and `𝒦 = −∂ₓ³ + 4q∂ₓ + 2q′`. Prove
the following.
- **Variations.** For `k ∈ ℂ₊` other than the `iκ_j`, and `v ∈ 𝓢(ℝ)` real,
  `d/dε log T[q + εv](k)|_{ε = 0} = ∫v(x)f₊(x, k)f₋(x, k) dx/W(k)`.
- **Lenard's recursion.** `G₀ = 1`, `G₁ = 2q`, `G₂ = 6q² − 2q″`,
  `G₃ = 20q³ − 20qq″ − 10q′² + 2q⁗`, and `∂ₓG_{n+1} = 𝒦G_n` for every `n ≥ 0`.
- **Involution.** `{H_m, H_n} = 0` for all `m, n ≥ 0`, and `{H₀, F} = 0` for every local functional
  `F`.
- **Hamiltonian form.** (KdV) is `∂ₜu = ∂ₓ(δ(½H₂)/δu)`. For each `n`, if `u : ℝ → 𝓢(ℝ)` is
  continuously differentiable with `∂ₜu = ∂ₓG_n(u)`, then every `H_m(u(t))` is constant. The flows
  `∂ₜu = ∂ₓG_n(u)` form the KdV hierarchy: `n = 1` is translation and `n = 2` is twice (KdV).

These are Gardner (1971), (5) and (14), pp. 1548–1549, and the theorem (27), p. 1550, on the circle
and in other units; Zakharov and Faddeev (1971), (6)–(7), p. 19, on the line; and Gardner, Greene,
Kruskal and Miura (1974), (3.20), p. 114, and §5, pp. 130–132, for the recursion, whose `A_n` are
multiples of the `G_n`. The involution on the line is an own route, because Gardner's proof is for
periodic functions. Route:
- *Variations.* `W[q + εv]` is differentiable in `ε`, with `d/dε W = −∫v f₋f₊` by variation of
  constants, and `T = 2ik/W`.
- *Recursion.* For two solutions `f, g` of `−f″ + qf = k²f`, a direct computation gives
  `𝒦(fg) = 4k²∂ₓ(fg)`. So `g_k = f₊f₋/W` satisfies `𝒦g_k = 4k²∂ₓg_k`. The proof of §7.1 applies to
  the complex potentials `q + εv`, `|ε| ≤ 1`, with a remainder that is bounded uniformly in `ε` and
  holomorphic in `ε`, so by Cauchy's estimate the variation may be taken term by term: in each
  sector `{Im k ≥ ε₀|k|}`,
  `∫v g_k = (2ik)^{−1}Σ_{n ≤ N}(2k)^{−2n}∫vG_n + O(|k|^{−2N−3})` for every real `v ∈ 𝓢(ℝ)`. Pair
  `𝒦g_k = 4k²∂ₓg_k` with `v`, use the skew-symmetry of `𝒦` and `∂ₓ`, and compare coefficients:
  `∂ₓG₀ = 0` and `∂ₓG_{n+1} = 𝒦G_n`.
- *Involution.* `∂ₓ` and `𝒦` are skew-symmetric for the pairing `∫fg`. So
  `{H_m, H_n} = ∫G_m𝒦G_{n−1} = −∫(𝒦G_m)G_{n−1} = {H_{m+1}, H_{n−1}}`. Repeating reaches
  `{H_j, H_j}`, which is `0` since `∂ₓ` is skew, or `{H_j, H_{j+1}} = ∫G_j𝒦G_j = 0`.
- *Flows.* `d/dt H_m(u(t)) = ∫G_m∂ₜu = {H_m, H_n}`.

**Checks.**

- The recursion for `n = 0, 1, 2` produces `G₁`, `G₂` and `G₃` above, which are the variational
  derivatives of `H₁`, `H₂` and `H₃`.
- `q = −2 sech²x`: `f₊f₋/W = (2ik)^{−1}(1 − sech²x/(k² + 1))`, whose expansion
  `(2ik)^{−1}(1 − sech²x/k² + sech²x/k⁴ − ⋯)` matches `G₀ = 1`, `G₁ = −4 sech²x` and
  `G₂ = 16 sech²x`.
- The one-soliton profile `Q = −2κ²sech²(κx)` is a critical point of `H₂ + 4κ²H₁`:
  `G₂(Q) + 4κ²G₁(Q) = 0`, which is the travelling-wave equation `3Q² − Q″ = −4κ²Q`.

*Needs:* §7.1 and §7.3.

### Examples

The acceptance examples of this layer are the one-soliton, the potentials `U₀ sech²x`, and the first
four conserved quantities.

### Dependencies

Layers 2–6; FourierRestrictionSpacesAndKdV §5.1; DiracScatteringAndNonlinearFourierTransform §2.8.

## Layer 8: the Zakharov–Shabat system on the line

### 8.1 Jost solutions

Let `q, r ∈ L¹(ℝ)` be complex valued, put `Q = [[0, q], [r, 0]]`, and write `|v| = |v₁| + |v₂|` for
`v ∈ ℂ²`. Prove the following.
- **Jost solutions.** For `ζ ∈ ℂ̄₊` the equations
  `M(x, ζ) = (1, 0) + ∫_{−∞}^x diag(1, e^{2iζ(x − y)})Q(y)M(y, ζ) dy` and
  `N(x, ζ) = (0, 1) − ∫_x^∞ diag(e^{2iζ(y − x)}, 1)Q(y)N(y, ζ) dy` have unique bounded solutions,
  and `|M(x, ζ)|` and `|N(x, ζ)|` are at most `exp(∫(|q| + |r|))`. For fixed `x` they are
  holomorphic in `ℂ₊` and continuous on `ℂ̄₊`. The functions `φ(x, ζ) = e^{−iζx}M(x, ζ)` and
  `ψ(x, ζ) = e^{iζx}N(x, ζ)` solve (ZS), and they are its only solutions with
  `e^{iζx}φ(x, ζ) → (1, 0)` as `x → −∞` and `e^{−iζx}ψ(x, ζ) → (0, 1)` as `x → +∞`.
- **The conjugate solutions.** In the same way, for `ζ ∈ ℂ̄₋` there are unique solutions `φ̄(·, ζ)`
  and `ψ̄(·, ζ)` with `e^{−iζx}φ̄(x, ζ) → (0, −1)` as `x → −∞` and `e^{iζx}ψ̄(x, ζ) → (1, 0)` as
  `x → +∞`, holomorphic in `ℂ₋` and continuous on `ℂ̄₋`.
- **Scattering coefficients.** The determinant of two solutions is constant. Put
  `a(ζ) = det(φ, ψ)` for `ζ ∈ ℂ̄₊`, `ā(ζ) = det(φ̄, ψ̄)` for `ζ ∈ ℂ̄₋`, and, for real `ξ`,
  `b(ξ) = det(ψ̄, φ)` and `b̄(ξ) = det(φ̄, ψ)`. Then `φ = aψ̄ + bψ` and `φ̄ = −āψ + b̄ψ̄` on `ℝ`, and
  `a(ξ)ā(ξ) + b(ξ)b̄(ξ) = 1`.
- **Limits.** `a(ζ) → 1` as `|ζ| → ∞` in `ℂ̄₊`, `ā(ζ) → 1` as `|ζ| → ∞` in `ℂ̄₋`, and `b(ξ)` and
  `b̄(ξ)` tend to `0` as `|ξ| → ∞`. If `q, r ∈ 𝓢(ℝ)`, then
  `a(ζ) = 1 − (2iζ)^{−1}∫qr + O(|ζ|^{−2})` as `|ζ| → ∞` in `ℂ̄₊`.

These are Ablowitz and Segur (1981), (1.3.1)–(1.3.12), pp. 15–18, and Ablowitz, Kaup, Newell and
Segur (1974), (3.1)–(3.4), p. 260, and (4.8)–(4.11), pp. 266–268. Faddeev and Takhtajan (1987), ch.
I, (5.21)–(5.25), p. 42, use the parameter `λ = 2ζ`. Route: Picard iteration, as in §2.2. For
`ζ ∈ ℂ̄₊` the factors `e^{2iζ(x − y)}` with `y < x` and `e^{2iζ(y − x)}` with `y > x` have modulus at
most `1`, and the `n`-th iterate is at most `(∫(|q| + |r|))ⁿ/n!`. The constancy of determinants is
DiracScatteringAndNonlinearFourierTransform §1.4, since the coefficient of (ZS) has trace `0`. The
limits follow from the Riemann–Lebesgue lemma applied to the iterates, and the expansion of `a` from
one integration by parts in `M₂(y, ζ) = ∫_{−∞}^y e^{2iζ(y − s)}r(s)M₁(s, ζ) ds`.

**Checks.**

- `q = r = 0`: `φ = (1, 0)e^{−iζx}`, `ψ = (0, 1)e^{iζx}`, `a = ā = 1` and `b = b̄ = 0`.
- A constant potential on an interval. For `q = c` on `[0, 1]`, `q = 0` elsewhere, and `r = σq̄`,
  put `ω = (ζ² − σ|c|²)^{1/2}`. Then `a(ζ) = e^{iζ}(cos ω − iζω^{−1}sin ω)` and
  `b(ξ) = σc̄e^{−iξ}ω^{−1}sin ω`, and `|a(ξ)|² − σ|b(ξ)|² = 1`. These agree with numerical
  integration of (ZS), for `σ = ±1`, to thirty digits.
- `a(ζ) = 1 − (2iζ)^{−1}∫qr + ⋯` is the first-order term of the second iterate. With the opposite
  sign the mass formula of §8.2 would give `∫|q|² < 0` for the one-soliton.

*Needs:* §2.2; DiracScatteringAndNonlinearFourierTransform §1.2, §1.4 and §1.6.

### 8.2 Reductions and scattering data

Let `q ∈ L¹(ℝ)` and `r = σq̄` with `σ ∈ {1, −1}`. Prove the following.
- **Symmetry.** If `v` solves (ZS) at `ζ`, then `(v̄₂, σv̄₁)` solves it at `ζ̄`. Hence
  `ψ̄(x, ζ) = (conj ψ₂(x, ζ̄), σ conj ψ₁(x, ζ̄))`, `ā(ζ) = conj a(ζ̄)` and `b̄(ξ) = −σ conj b(ξ)`, and
  `|a(ξ)|² − σ|b(ξ)|² = 1` for real `ξ`. Put `ρ(ξ) = b(ξ)/a(ξ)` where `a(ξ) ≠ 0`.
- **Defocusing.** If `σ = 1`, then `|a| ≥ 1` on `ℝ`, `a` has no zeros in `ℂ̄₊`, and
  `sup_ℝ |ρ| < 1`.
- **Focusing.** Let `σ = −1`. A point `ζ ∈ ℂ₊` is an eigenvalue, that is, (ZS) has a nonzero
  solution in `L²(ℝ)` at `ζ`, exactly when `a(ζ) = 0`. Then `φ(·, ζ) = b_ζψ(·, ζ)` for a number
  `b_ζ ≠ 0`. The zeros of `a` in `ℂ₊` form a bounded set, which can accumulate only at points of
  `ℝ`.
- **Condition (A).** `q` satisfies condition (A) when `a` has no zeros on `ℝ` and its zeros
  `ζ_j = ξ_j + iη_j` in `ℂ₊` are simple. Then there are finitely many, `ζ₁, …, ζ_N`, and the norming
  constants are `C_j = b_{ζ_j}/a′(ζ_j)`. The scattering data of `q` are
  `(ρ; ζ₁, …, ζ_N; C₁, …, C_N)`, with `N = 0` when `σ = 1`.
- **Dispersion relation and mass.** If `q ∈ 𝓢(ℝ)` satisfies (A), then for `ζ ∈ ℂ₊`
  `a(ζ) = Π_j(ζ − ζ_j)/(ζ − ζ̄_j) · exp(−(2πi)^{−1}∫log(1 − σ|ρ(s)|²)(s − ζ)^{−1} ds)`, and
  `∫|q|² = −(σ/π)∫log(1 − σ|ρ(ξ)|²) dξ + 4Σ_jη_j`.
- **Real potentials.** If `q` and `r` are real valued, with any relation between them, then
  `a(−ζ̄) = conj a(ζ)`, so the zeros of `a` are symmetric about the imaginary axis.

These are Ablowitz and Segur (1981), (1.3.13)–(1.3.15) and p. 20, Ablowitz, Kaup, Newell and Segur
(1974), (4.21)–(4.29), pp. 270–271, Faddeev and Takhtajan (1987), ch. I, (5.44)–(5.46), p. 45, and
(6.19)–(6.23) and condition (A), pp. 49–50, and, for the mass formula, Ablowitz and Segur (1981),
(1.6.21b), pp. 56–57, and Zakharov and Shabat (1972), §8, p. 68. Faddeev and Takhtajan call (A)
generic. Route:
- *Symmetry.* Direct substitution, and uniqueness of the Jost solutions.
- *Defocusing.* With `J₃ = diag(1, −1)`, `(ZS)` reads `iJ₃(v′ − Qv) = ζv`, and for `r = q̄` the
  operator `iJ₃(∂ₓ − Q)` is symmetric on `H¹(ℝ; ℂ²)`. An eigenvalue in `ℂ₊` would be real. On `ℝ`,
  `|a|² = 1 + |b|² ≥ 1`, and `|ρ|² = 1 − |a|^{−2}`; since `a` is continuous with limit `1`, `|a|` is
  bounded and `sup|ρ| < 1`.
- *Focusing.* At a zero, `φ` and `ψ` are dependent; `φ` decays at `−∞` and `ψ` at `+∞`. The zeros
  are isolated in `ℂ₊`, and `a → 1` at infinity.
- *Finiteness.* Under (A) the zeros cannot accumulate at `ℝ` or at infinity.
- *Dispersion relation.* `a(ζ)Π_j(ζ − ζ̄_j)/(ζ − ζ_j)` has no zeros in `ℂ̄₊`, tends to `1` at
  infinity, and has modulus `|a|` on `ℝ`, with `log|a|² = −log(1 − σ|ρ|²)` integrable. It is the
  outer function of DiracScatteringAndNonlinearFourierTransform §2.8 with this modulus, as in §3.3.
  Comparing the term in `ζ^{−1}` with §8.1 gives the mass.
- *Real potentials.* `conj v(·, −ζ̄)` solves (ZS) at `ζ` when `v` solves it at `−ζ̄`.

Zakharov and Shabat (1972), p. 63 and p. 67, state that for real `q` the zeros of `a` lie on the
imaginary axis. This is false: the symmetry only pairs `ζ` with `−ζ̄`, and the second Check below is
a real potential with zeros off the axis. Ablowitz, Kaup, Newell and Segur (1974), p. 268, and
Ablowitz and Segur (1981), p. 19, derive finiteness of the zeros from finite moments of `q` and `r`,
through analyticity of `a` across `ℝ`; finite moments give only smoothness of `a` on `ℝ`. Under (A)
finiteness holds as above.

**Checks.**

- The one-soliton of §9.3 has `ρ = 0`, `a(ζ) = (ζ − ζ₁)/(ζ − ζ̄₁)` and `∫|q|² = 4η₁`.
- Real breather data. The reflectionless data with `σ = −1`, `ζ₁ = 0.6 + 0.5i`, `ζ₂ = −0.6 + 0.5i`,
  `C₁ = 0.8 + 0.5i` and `C₂ = −C̄₁` make the function `F` of §8.3 real, and the potential of §8.4 is
  real: numerically `q(−1.3) ≈ 1.1986`, `q(0.9) ≈ −1.2368`, with imaginary parts below `10^{−30}`.
  The zeros `±0.6 + 0.5i` are not on the imaginary axis.
- To second order in `q`, `∫|q|² = π^{−1}∫|ρ|² dξ` is Plancherel's theorem, because
  `b(ξ) = σ∫q̄(y)e^{−2iξy} dy` to first order.
- Dictionary with DiracScatteringAndNonlinearFourierTransform. For `σ = 1` and `q` supported in
  `[0, T]`, put `w(x) = diag(e^{iζx}, e^{−iζx})φ(x, ζ)`. Then `w` solves the system of that
  roadmap's scattering functions (its Conventions) for the potential `q̄` and `z = −ζ`, with
  `w(0) = (1, 0)`. Hence `a(ξ) = conj a_D(T, −ξ)` and `b(ξ) = b_D(T, −ξ)`, where `a_D` and `b_D` are
  its scattering functions for `q̄`. For a constant `q = c` on `[0, 1]` and `ξ = 0` this gives
  `a = cosh|c|` and `b = c̄|c|^{−1}sinh|c|`, as there.

*Needs:* §3.3 and §8.1; DiracScatteringAndNonlinearFourierTransform §2.8.

### 8.3 The triangular representation and the Gelfand–Levitan–Marchenko equations

Let `q, r ∈ 𝓢(ℝ)`. Prove the following.
- **Triangular representation.** There are kernels `K(x, ·)` and `K̄(x, ·)` from `[x, ∞)` to `ℂ²`,
  smooth on `{(x, y) : y ≥ x}` and rapidly decreasing in `y` with all their derivatives, such that
  `ψ(x, ζ) = (0, 1)e^{iζx} + ∫_x^∞ K(x, s)e^{iζs} ds` for `ζ ∈ ℂ̄₊` and
  `ψ̄(x, ζ) = (1, 0)e^{−iζx} + ∫_x^∞ K̄(x, s)e^{−iζs} ds` for `ζ ∈ ℂ̄₋`. On the diagonal,
  `K₁(x, x) = −½q(x)`, `K̄₂(x, x) = −½r(x)` and `K₂(x, x) = K̄₁(x, x) = ½∫_x^∞ qr`.
- **Regularity of the data.** `b, b̄ ∈ 𝓢(ℝ)`, and `a − 1` and `ā − 1` are smooth on `ℝ` with all
  derivatives bounded. So `b/a ∈ 𝓢(ℝ)` if `a` has no zeros on `ℝ`, and `b̄/ā ∈ 𝓢(ℝ)` if `ā` has
  none.
- **The equations.** Suppose that `a` has no zeros on `ℝ` and finitely many zeros `ζ₁, …, ζ_N` in
  `ℂ₊`, all simple, and that `ā` has no zeros on `ℝ` and finitely many zeros `ζ̄₁, …, ζ̄_N̄` in `ℂ₋`,
  all simple. Let `C_j` be the norming constants of §8.2 and `C̄_j = b̄_j/ā′(ζ̄_j)`, where
  `φ̄(·, ζ̄_j) = b̄_jψ̄(·, ζ̄_j)`. Put
  `F(x) = (2π)^{−1}∫(b/a)(ξ)e^{iξx} dξ − iΣ_jC_je^{iζ_jx}` and
  `F̄(x) = (2π)^{−1}∫(b̄/ā)(ξ)e^{−iξx} dξ + iΣ_jC̄_je^{−iζ̄_jx}`. Then for `y > x`
  `K̄(x, y) + (0, 1)F(x + y) + ∫_x^∞ K(x, s)F(s + y) ds = 0` and
  `K(x, y) − (1, 0)F̄(x + y) − ∫_x^∞ K̄(x, s)F̄(s + y) ds = 0`.
- **The reduced equation.** If `r = σq̄`, then `K̄(x, y) = (conj K₂(x, y), σ conj K₁(x, y))`,
  `F̄ = −σ conj F`, and `K₁(x, ·)` solves `K₁(x, ·) − σΩ_x*Ω_xK₁(x, ·) = −σ conj F(x + ·)` on
  `L²(x, ∞)`, where `(Ω_xg)(y) = ∫_x^∞ F(y + s)g(s) ds`.

These are Ablowitz and Segur (1981), (1.3.17)–(1.3.29b), pp. 20–24, Ablowitz, Kaup, Newell and Segur
(1974), (4.38)–(4.43), p. 273, Zakharov and Shabat (1972), (19)–(20), pp. 64–65, and Faddeev and
Takhtajan (1987), ch. II, (4.12)–(4.18), p. 116, with `λ = 2ζ`, their `c_j = 2C_j` and their
`ω = F`. The regularity of `b` is Faddeev and Takhtajan (1987), ch. I, (6.14)–(6.16) and the remark
after (6.18), p. 48: `b` is the Fourier transform of a function `β`, which is in `𝓢(ℝ)` when `q` and
`r` are. Zakharov and Shabat (1972), (19), print the discrete term of `F` without the factor `−i`,
which matters when continuous and discrete data are both present. Ablowitz, Kaup, Newell and Segur
(1974) derive the equations for compactly supported potentials. Route:
- *Kernels.* Insert the representation into (ZS). The coefficients of `e^{iζx}` give the diagonal
  values, and the remaining terms give the Goursat system `∂ₓK₁ − ∂_sK₁ = qK₂`,
  `∂ₓK₂ + ∂_sK₂ = rK₁` on `s ≥ x`, which has a unique solution that decays as `s → ∞`, by Picard
  iteration along the characteristics. The diagonal value of `K₂` follows from
  `d/dx K₂(x, x) = r(x)K₁(x, x)`.
- *Data.* Faddeev and Takhtajan's formula (6.14) writes `β` through the kernels, and its decay and
  smoothness follow from those of `K` and `K̄`.
- *Equations.* For real `ξ`, `φ(x, ξ)/a(ξ) = ψ̄(x, ξ) + ρ(ξ)ψ(x, ξ)`. The function
  `ζ ↦ (φ(x, ζ)/a(ζ) − (1, 0)e^{−iζx})e^{iζy}` is meromorphic in `ℂ₊` with simple poles at the
  `ζ_j`, where its residues are `C_jψ(x, ζ_j)e^{iζ_jy}`, and it decays, for `y > x`, as `|ζ| → ∞`.
  Take `(2π)^{−1}∫dξ` of both sides, insert the representation, and close the contour in `ℂ₊`.
- *Reduction.* The symmetry of §8.2 and uniqueness of the kernels give the relation between `K̄` and
  `K`, and then `C̄_j = −σ conj C_j`. Inserting the first component of the first equation into the
  first component of the second gives the reduced equation.

**Checks.**

- `q = r = 0`: `K = K̄ = 0`, `F = F̄ = 0`.
- To first order in `(q, r)`, `b(ξ) = ∫r(y)e^{−2iξy} dy` and `b̄(ξ) = −∫q(y)e^{2iξy} dy`, so
  `F(2x) = ½r(x)` and `F̄(2x) = −½q(x)`. The equations then give `K₁(x, x) = F̄(2x) = −½q(x)` and
  `K̄₂(x, x) = −F(2x) = −½r(x)`, in agreement with the diagonal values.
- For `r = −q̄`, `K₂(x, x) = −½∫_x^∞ |q|²`, which is Zakharov and Shabat (1972), p. 65.

*Needs:* §§8.1–8.2.

### 8.4 Solvability and reconstruction

Let `q ∈ 𝓢(ℝ)` and `r = σq̄`, and let `q` satisfy (A) if `σ = −1`. Prove the following for every
`x ∈ ℝ`.
- `Ω_x` is a bounded operator on `L²(x, ∞)`.
- If `σ = −1`, then `I + Ω_x*Ω_x ≥ I`. If `σ = 1`, then `N = 0`, `‖Ω_x‖ ≤ sup_ℝ|ρ| < 1`, and
  `I − Ω_x*Ω_x ≥ (1 − sup_ℝ|ρ|²)I`. In both cases the reduced equation of §8.3 has exactly one
  solution in `L²(x, ∞)`, which is `K₁(x, ·)`.
- `q(x) = −2K₁(x, x)`. So `q` is determined by its scattering data `(ρ; ζ_j; C_j)`.

The positivity arguments are Ablowitz and Segur (1981), (1.3.30a–d), pp. 24–25, where `+Re` in
(1.3.30d) is a misprint for `+2Re`, which the next line uses. Ablowitz, Kaup, Newell and Segur
(1974), (4.51)–(4.64), pp. 275–277, impose the extra condition `∫|q| < 0.523` in the defocusing
case. It is not needed: their bound (4.64) is derived from the focusing relation, while
`|a|² − |b|² = 1` makes (4.63) hold. Faddeev and Takhtajan (1987), ch. II, the theorem on
pp. 118–119, prove unique solvability in the Wiener ring, but only without discrete spectrum ("for
simplicity"). Own route, which needs no compactness:
- *Boundedness.* By the Cauchy–Schwarz inequality, `‖Ω_x‖²` is at most
  `∫_x^∞∫_x^∞ |F(y + s)|² ds dy = ∫_{2x}^∞(u − 2x)|F(u)|² du`. This is finite: `ρ ∈ 𝓢(ℝ)` by
  §8.3, and the discrete terms of `F` decay exponentially at `+∞`.
- *Invertibility.* A bounded self-adjoint operator `A` with `⟨Ag, g⟩ ≥ c‖g‖²` for some `c > 0` is
  invertible: it is injective with closed range, and the orthogonal complement of its range is `0`.
- *Focusing.* `⟨(I + Ω*Ω)g, g⟩ = ‖g‖² + ‖Ωg‖²`.
- *Defocusing.* Here `F = 𝓕⁻[ξ ↦ ρ(2πξ)]` in the convention of the Conventions. So
  `Ω_xg(y) = (2π)^{−1}∫ρ(ξ)e^{iξy}(∫_x^∞ g(s)e^{iξs} ds) dξ`, the composition of a reflection, a
  Fourier multiplier by `ρ` and a restriction to `(x, ∞)`, and `‖Ω_x‖ ≤ sup|ρ|`.
- *Uniqueness.* By §8.3, `K₁(x, ·)` solves the reduced equation, and the solution is unique. The
  diagonal value of §8.3 gives `q`.

**Checks.**

- The one-soliton: for `F(x) = −iCe^{iζ₁x}` the reduced equation with `σ = −1` has a solution of
  rank one, and `−2K₁(x, x)` is the sech soliton of §9.3 at `t = 0`.
- For small `q`, `K₁(x, x) = −σ conj F(2x) + O(q³)`, and `F(2x) = (σ/2)q̄(x)` to first order, so
  `−2K₁(x, x) = q(x)` to first order.
- Without (A) the reduced equation can still be solvable, but `F` then needs the contributions of
  multiple or real zeros; such data are not covered here.

*Needs:* §§8.2–8.3. From Mathlib, Plancherel's theorem.

### Examples

The acceptance examples of this layer are the constant potential on an interval, the one-soliton of
the focusing equation, the real breather data, and the first-order (Born) approximation.

### Dependencies

Layers 2 and 3 (§2.2 and §3.3); DiracScatteringAndNonlinearFourierTransform §1.2, §1.4, §1.6 and
§2.8. From Mathlib, the Riemann–Lebesgue lemma and Plancherel's theorem.

## Layer 9: the cubic Schrödinger equation by inverse scattering

### 9.1 Evolution of the scattering data

Let `σ ∈ {1, −1}` and let `q` be a Schwartz solution of `i∂ₜq + ∂ₓ²q = 2σ|q|²q`, that is,
`u = √2 q` is a Schwartz solution of (NLS) with `μ = σ` (FourierRestrictionSpacesAndKdV §5.2). Put
`r = σq̄`, and let `a(·, t)`, `b(·, t)`, `ζ_j(t)` and `C_j(t)` be the data of `q(t)`. Prove the
following.
- `a(ζ, t) = a(ζ, 0)` for `ζ ∈ ℂ̄₊`. So condition (A), the zeros `ζ_j` and their number do not depend
  on `t`.
- `b(ξ, t) = b(ξ, 0)e^{4iξ²t}`, `ρ(ξ, t) = ρ(ξ, 0)e^{4iξ²t}` and, under (A),
  `C_j(t) = C_j(0)e^{4iζ_j²t}`.

`Suggested.lean` states the laws for `a` and `b` (`zsData_of_isSchwartzNLSSolution`).

These are Zakharov and Shabat (1972), (12)–(13), p. 63, and Ablowitz, Kaup, Newell and Segur (1974),
(3.5)–(3.8), p. 261, with `A_−(ζ) = −2iζ²` from (3.27). Ablowitz and Segur (1981), (1.4.6a) and
(1.4.7), pp. 28–31, use (1.2.11), which is the present equation with the opposite sign of `t`.
Faddeev and Takhtajan (1987), ch. I, (7.10)–(7.11), p. 53, write `e^{−iλ²t}`: there `λ = 2ζ` and
their spectral problem has `q = √κ ψ̄`, which solves the present equation with `t` reversed. Route,
as in §6.1:
- *The Jost solutions move by `V`.* Let `V` be the matrix of §1.2 for `q(t)` and `r = σq̄(t)`. Since
  `t ↦ q(t)` is continuously differentiable into `𝓢(ℝ)`, so are `M` and `N` into bounded functions.
  The zero-curvature identity of §1.2 shows that `∂ₜψ − Vψ` solves (ZS). As `x → +∞`,
  `V → diag(−2iζ², 2iζ²)`, so `∂ₜψ = Vψ − 2iζ²ψ`, and in the same way
  `∂ₜφ = Vφ + 2iζ²φ` and `∂ₜψ̄ = Vψ̄ + 2iζ²ψ̄`.
- *The coefficients.* Differentiate `φ = aψ̄ + bψ` in `t`. The terms with `V` cancel, and
  `∂ₜaψ̄ + (∂ₜb − 4iζ²b)ψ = 0`. At a zero, `φ = b_jψ` gives `∂ₜb_j = 4iζ_j²b_j` in the same way, and
  `a′(ζ_j)` does not depend on `t`.

**Checks.**

- The one-soliton of §9.3 has `C(t) = Ce^{4iζ₁²t}`, so `|C(t)| = |C|e^{−8ξ₁η₁t}` and its centre
  `(2η₁)^{−1}log(|C(t)|/(2η₁))` moves with velocity `−4ξ₁`, as the formula of §9.3 does.
- To first order, `ρ(ξ) = σ conj 𝓕q₀` evaluated at frequency `2ξ`, in the convention
  `∫q(y)e^{iky} dy` (§8.2), and the factor `e^{4iξ²t}` is the linear Schrödinger propagator
  `e^{−ik²t}` at `k = 2ξ` after conjugation.

*Needs:* §1.2, §6.1 and §§8.1–8.3; FourierRestrictionSpacesAndKdV §5.2.

### 9.2 The solution by inverse scattering

Let `σ ∈ {1, −1}` and `q₀ ∈ 𝓢(ℝ)`, satisfying (A) if `σ = −1`, with data `(ρ; ζ_j; C_j)`. Let `q` be
the Schwartz solution with `q(0) = q₀` (FourierRestrictionSpacesAndKdV §5.2, for `u = √2 q`). Put
`F(x; t) = (2π)^{−1}∫ρ(ξ)e^{4iξ²t + iξx} dξ − iΣ_jC_je^{4iζ_j²t + iζ_jx}`. Prove that for every `t`
and `x`, `q(t, x) = −2K₁(x, x; t)`, where `K₁(x, ·; t)` is the solution of the reduced equation of
§8.3 with `F(·; t)`.

This is Zakharov and Shabat (1972), §2, pp. 64–65, and Ablowitz and Segur (1981), §1.4, pp. 28–31.
Faddeev and Takhtajan (1987), ch. II, §3, p. 113, state global unique solvability of the
initial-value problem in the Schwartz class, with (A) if `κ < 0`. Route: by §9.1, `q(t)` satisfies
(A) and its data are the evolved data, so §8.4 recovers `q(t)`. The existence of `q` is
FourierRestrictionSpacesAndKdV §5.2.

**Checks.**

- For `q₀` reflectionless with one zero, the formula gives the sech soliton of §9.3 for all `t`.
- For small `q₀` the reconstruction to first order is the solution of `i∂ₜq + ∂ₓ²q = 0`, by the
  Checks of §8.4 and §9.1.

*Needs:* §§8.3–8.4 and §9.1; FourierRestrictionSpacesAndKdV §5.2.

### 9.3 The sech soliton

Let `ζ₁ = ξ + iη` with `η > 0`, and `C ∈ ℂ \ {0}`. Put `x₀ = (2η)^{−1}log(|C|/(2η))` and
`φ₀ = −arg C − π/2`. Prove the following.
- `q(t, x) = 2η sech(2η(x − x₀ + 4ξt))e^{i(−2ξx + 4(η² − ξ²)t + φ₀)}` is a Schwartz solution of
  `i∂ₜq + ∂ₓ²q = −2|q|²q`. Equivalently, `u = √2 q` is a Schwartz solution of (NLS) with `μ = −1`
  (`isSchwartzNLSSolution_sechSoliton`).
- For every `t`, `q(t)` satisfies (A), with `ρ = 0`, the single zero `ζ₁`, and
  `C₁(t) = Ce^{4iζ₁²t}`. Conversely, every `q₀ ∈ 𝓢(ℝ)` with `ρ = 0` and one simple zero is `q(0)`
  for its own `ζ₁` and `C`.
- For `ξ = 0`, `u(t, x) = Q_ω(x − x₀)e^{i(ωt + φ₀)}` with `ω = 4η²`, where
  `Q_ω(x) = √(2ω) sech(√ω x)` is the bound state of SolitaryWavesAndBlowUp §2.3 for `d = 1`,
  `α = 2`. For general `ξ`, `u` is the Galilean transform of this standing wave by
  NonlinearSchrodingerEquations §2.2 with `v = −4ξ`. SolitaryWavesAndBlowUp §2.1 makes these
  functions `H¹` solutions; the first statement adds that they are Schwartz solutions.
- `∫|q(t, x)|² dx = 4η`.

The one-soliton is Zakharov and Shabat (1972), (6), p. 62, and (21), p. 65, Ablowitz and Segur
(1981), (1.4.17)–(1.4.23), pp. 32–33, in their direction of time, and Faddeev and Takhtajan (1987),
ch. II, (5.9)–(5.13), pp. 127–128. Zakharov and Shabat's (6) is written for
`iu_t + u_xx + κ|u|²u = 0`, and its amplitude must be `√(8/κ)η`; the printed `√(2κ)η` is right only
for `κ = 2`. Route:
- *Solution.* Differentiate. The function is smooth, and it and its derivatives decay like
  `e^{−2η|x|}` locally uniformly in `t`, so it is continuous into `𝓢(ℝ)`.
- *Data.* For `F(x) = −iCe^{iζ₁x}` the reduced equation of §8.3 with `σ = −1` has the solution
  `K₁(x, y) = iC̄e^{−iζ̄₁(x + y)}/(1 + |C|²e^{−4ηx}/(4η²))`, and `−2K₁(x, x)` is `q(0)`. By §8.4 and
  §9.2, `q` is the solution with these data, and by §8.4 every potential with these data is `q(0)`.
- *Standing wave and boost.* Substitute. The phase of NonlinearSchrodingerEquations §2.2 is
  `vx/2 − v²t/4 = −2ξx − 4ξ²t` for `v = −4ξ`, and `x − vt = x + 4ξt`.
- *Mass.* `∫4η²sech²(2ηx) dx = 4η`, or the mass formula of §8.2 with `ρ = 0`.

**Checks.**

- `η = ½`, `ξ = 0`, `C = 1`: `x₀ = 0`, `φ₀ = −π/2`, and `q = −i sech x e^{it}` solves
  `iq_t + q_xx + 2|q|²q = 0`.
- The masses agree: `∫|u|² = 8η`, and SolitaryWavesAndBlowUp §2.3 gives `M(Q_ω) = 4√ω = 8η` for
  `α = 2`.
- The sign of `ξ`: the soliton moves with velocity `−4ξ`, opposite to `Re ζ₁`. In the convention of
  Ablowitz and Segur (1981), (1.2.11), it moves with velocity `+4ξ`.

*Needs:* §§8.2–8.4 and §9.2; FourierRestrictionSpacesAndKdV §5.2; SolitaryWavesAndBlowUp §2.1 and
§2.3; NonlinearSchrodingerEquations §2.2.

### 9.4 N-solitons

Let `ζ_j = ξ_j + iη_j`, `j = 1, …, N`, be distinct points of `ℂ₊`, and `C_j ∈ ℂ \ {0}`. Put
`γ_l(t, x) = C_le^{2iζ_lx + 4iζ_l²t}` and `Γ_{lj} = γ_l/(ζ_l − ζ̄_j)`, let `w(t, x) ∈ ℂ^N` solve
`(I + Γ̄Γ)w = iγ̄`, where `Γ̄` and `γ̄` are the entrywise conjugates, and put `q = −2Σ_m w_m`. Prove
the following.
- `I + Γ̄Γ` is invertible, and `q` is a Schwartz solution of `i∂ₜq + ∂ₓ²q = −2|q|²q`, reflectionless
  for every `t`, with zeros `ζ_j` and norming constants `C_je^{4iζ_j²t}`. Every reflectionless
  `q₀ ∈ 𝓢(ℝ)` satisfying (A) is `q(0)` for its own data. `Suggested.lean` states that `√2 q` is a
  Schwartz solution (`isSchwartzNLSSolution_nSoliton`).
- `∫|q(t, x)|² dx = 4Σ_jη_j`.
- **Separation.** Suppose that `ξ₁ > ξ₂ > ⋯ > ξ_N`. Put `x_m⁰ = (2η_m)^{−1}log(|C_m|/(2η_m))` and
  `L_{mk} = log|(ζ_m − ζ_k)/(ζ_m − ζ̄_k)| < 0`, and `x_m^± = x_m⁰ + η_m^{−1}Σ_{k ∈ I_m^±}L_{mk}`,
  with `I_m⁺ = {k > m}` and `I_m⁻ = {k < m}`. Then
  `sup_x ||q(t, x)| − Σ_m 2η_m sech(2η_m(x + 4ξ_mt − x_m^±))| → 0` as `t → ±∞`. So each soliton
  keeps its velocity `−4ξ_m`, and the collisions shift it by
  `x_m⁺ − x_m⁻ = η_m^{−1}(Σ_{k > m} − Σ_{k < m})L_{mk}`.

These are Zakharov and Shabat (1972), (17′)–(18′) and (22)–(23), p. 65, and (24)–(27b), pp. 65–66,
and Faddeev and Takhtajan (1987), ch. II, (5.34)–(5.38), pp. 131–132, and (5.42)–(5.54),
pp. 133–135. Zakharov and Shabat's formula (23) for `|u|²` needs the factor `2/κ` in place of
`√(2κ)`; in the present variables it reads `|q|² = ∂ₓ² log det(I + Γ̄Γ)`. Their positions (27a) are
the shifts above, in their ordering `ξ₁ > ⋯ > ξ_N`. Route:
- *The system.* For `F(x) = −iΣ_jC_je^{iζ_jx}` the operator `Ω_x*Ω_x` maps the span of the functions
  `e^{−iζ̄_m(y − x)}` into itself, and `I + Γ̄Γ` is the matrix of `I + Ω_x*Ω_x` on this span in that
  basis. So the ansatz `K₁(x, y) = Σ_mw_m(x)e^{−iζ̄_m(y − x)}` turns the reduced equation into
  `(I + Γ̄Γ)w = iγ̄`, the matrix is injective because `I + Ω_x*Ω_x` is (§8.4), and
  `−2K₁(x, x) = −2Σ_mw_m`.
- *Solution.* The data `(0; ζ_j; C_j)` are those of `q(0)`: as in §6.3, the reconstruction of §8.4
  is a potential with these data. By §9.1 and §9.2 the Schwartz solution with initial value `q(0)`
  is the reconstruction from the evolved data, which is `q(t)`.
- *Mass.* The mass formula of §8.2 with `ρ = 0`.
- *Separation.* Near the line `x = −4ξ_mt`, the entries of `γ` with `ξ_k < ξ_m` grow and those with
  `ξ_k > ξ_m` decay as `t → +∞`, and the other way round as `t → −∞`. Eliminating the large
  components, by Cauchy determinants, leaves the one-soliton system for `ζ_m` with `|C_m|`
  multiplied by `Π_{k ∈ I_m^±}|(ζ_m − ζ_k)/(ζ_m − ζ̄_k)|²`.

**Checks.**

- `N = 1` gives §9.3.
- `N = 2`, `ζ = (0.5 + 0.6i, −0.3 + 0.4i)`, `C = (1, 0.7 + 0.2i)`: numerically, the residual of the
  equation at sample points is below `10^{−39}`, the mass is `4 = 4(0.6 + 0.4)` to working
  precision, and the centres of mass of the two solitons at `t = ±15` agree with `x_m^±` to six
  digits.
- Equal real parts `ξ₁ = ξ₂` give bound states that do not separate; with `ξ₁ = ξ₂ = 0`, `|q|` is
  periodic in `t` with frequency `4(η₁² − η₂²)` (Zakharov and Shabat 1972, §5, p. 66).

*Needs:* §6.3, §§8.2–8.4 and §§9.1–9.3.

### Examples

The acceptance examples of this layer are the sech soliton, its Galilean boosts, the two-soliton,
and the bound state of two solitons with equal velocities.

### Dependencies

Layers 1, 6 and 8; FourierRestrictionSpacesAndKdV §5.2; SolitaryWavesAndBlowUp §2.1 and §2.3;
NonlinearSchrodingerEquations §2.2.

## Downstream consumers

- The Riemann–Hilbert theory of the scattering maps of NLS and mKdV in weighted Sobolev spaces, and
  the long-time asymptotics of their solutions by nonlinear steepest descent, use the Jost
  solutions, the scattering data and the reconstruction of Layers 8 and 9.
- The long-time asymptotics of KdV, the resolution of its solutions into solitons and radiation, and
  the stability of its N-solitons by inverse scattering use Layers 2–6.
- Conservation laws at low regularity, built from the transmission coefficient as a perturbation
  determinant, use the expansion of `log T` and the trace formulas of §7.1 and §7.2.
- The periodic and finite-gap theory of KdV uses the Lax pair of §1.1, the zero-curvature form of
  §1.2 and the hierarchy of §7.4.

## Scope and ownership

This roadmap owns:
- the Lax pair of KdV and the zero-curvature form of NLS and mKdV as identities, and the
  isospectrality of `−∂ₓ² + u(t)` along Schwartz solutions of KdV;
- direct and inverse scattering for `−∂ₓ² + q` on the line with real `q ∈ L¹₁`: Jost solutions,
  scattering coefficients, bound states and norming constants, the behaviour at `k = 0`, the
  representation of `T` and the trace formulas, transformation operators, the Marchenko equation and
  the characterization of the scattering data;
- KdV by inverse scattering for Schwartz data, reflectionless potentials, N-solitons and their phase
  shifts;
- the expansion of `log T`, the trace formulas for every order, the conserved quantities `H_n`,
  Gardner's bracket on Schwartz functions, Lenard's recursion and the KdV hierarchy;
- the Zakharov–Shabat system on the line with integrable potentials, its Gelfand–Levitan–Marchenko
  equations, the reconstruction for Schwartz potentials in the reductions of NLS, and NLS by inverse
  scattering for Schwartz data, with its sech solitons and N-solitons.

The neighbouring roadmaps own the following, and nothing of it is restated here.
- **DiracScatteringAndNonlinearFourierTransform** owns linear systems with integrable coefficients
  (Layer 1), the function theory of the upper half-plane with its outer functions (Layer 2), and the
  scattering theory of Dirac systems on a half-line with the non-linear Fourier transform of
  square-integrable potentials (Layers 3–9). Its scope leaves inverse scattering on the line to
  others. The Zakharov–Shabat system with `r = q̄` on a half-line is its system of scattering
  functions, by the dictionary in the Checks of §8.2.
- **SchrodingerOperatorsAndSpectralTypes** owns the self-adjoint operator `−∂ₓ² + q` for bounded
  `q`, its essential spectrum, the min–max principle and spectral types. This roadmap uses §1.6 and
  §4.4 there and adds the scattering theory on the line.
- **FourierRestrictionSpacesAndKdV** owns the Cauchy theory of KdV, mKdV and the cubic Schrödinger
  equation on the line and on circles, their smooth and Schwartz solutions (§4.6, §5.2), the
  conservation laws `∫u²` and `∫(u_x² + 2u³)` (§5.1), and Miura's transformation between Sobolev
  spaces (§5.3). Its scope leaves inverse scattering, Lax pairs and conservation laws in negative
  Sobolev spaces to others.
- **NonlinearSchrodingerEquations** owns the Cauchy theory of the nonlinear Schrödinger equation on
  `ℝ^d` and its symmetries, among them the Galilean transformation (§2.2).
- **SolitaryWavesAndBlowUp** owns standing waves, ground states, their stability and blow-up; its
  §2.1 makes the standing waves and their Galilean boosts `H¹` solutions. Here §9.3 shows that the
  sech solitons are Schwartz solutions and reflectionless, and their stability is not treated.
- **FormalConnectionsOpers** owns the Drinfeld–Sokolov Poisson structure on opers (§7.2), KdV as a
  flow on differential polynomials with the rank-one Hamiltonian operator `P_q = 2q∂ + q′ − ½∂³`
  (§7.3), and Miura's transformation for opers (§7.5). The operator `𝒦` of §7.4 here is `2P_q`;
  Layer 7 here works with integrals of Schwartz functions and uses `𝒦` only in Lenard's recursion.
- **SymplecticGeometry** owns finite-dimensional integrable systems and action–angle coordinates.
- **SpecialFunctionsMathieu**, **SpecialFunctionsLame** and **SpecialFunctionsJacobiElliptic** own
  periodic potentials and the Lamé potentials. **PainleveEquations** owns the Painlevé equations.

Not part of this roadmap:
- scattering for the Zakharov–Shabat system in weighted Sobolev spaces and in `L²`, by
  Riemann–Hilbert problems, the bijectivity of its scattering map, and the characterization of its
  scattering data;
- long-time asymptotics and soliton resolution for general data, and the stability of solitons;
- action–angle variables for KdV and NLS on the line, and the Poisson brackets of the scattering
  data;
- periodic and finite-gap potentials, KdV and NLS on the circle by inverse scattering, and flows in
  low regularity;
- non-vanishing boundary conditions and dark solitons, and NLS with multiple or real zeros of `a`;
- Jacobi operators and the Toda lattice, Sturm–Liouville problems on intervals, and the
  similarity reductions of KdV and mKdV to Painlevé equations.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- The Fredholm alternative, `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`
  (`Mathlib/Analysis/Normed/Operator/Compact/FredholmAlternative.lean`). Used in §4.3.
- The Fourier transform on `L²`, `MeasureTheory.Lp.fourierTransformₗᵢ`
  (`Mathlib/Analysis/Fourier/LpSpace.lean`), and Plancherel's theorem for Schwartz functions,
  `SchwartzMap.integral_norm_sq_fourier`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean`). Used in the Conventions, §4.3 and
  §8.4.
- `SchwartzMap` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean`) and `iteratedDeriv`
  (`Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean`). Used in §1.1 and `Suggested.lean`.
- `Matrix.det_fin_two` (`Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean`). Used in §8.1.
- The Riemann–Lebesgue lemma, `Real.tendsto_integral_exp_smul_cocompact`
  (`Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean`). Used in §2.3 and §8.1.
- Cauchy's integral theorem for rectangles,
  `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`
  (`Mathlib/Analysis/Complex/CauchyIntegral.lean`). Used in §3.3.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`). `Suggested.lean` imports no Tau Ceti module.

- `TauCeti.wronskian_eq_of_hasDerivAt` (`Analysis/ODE/Wronskian.lean`): for real `q`, the Wronskian
  `ψφ′ − φψ′` of two real functions with `φ″ = qφ` and `ψ″ = qψ` everywhere is constant. Used in
  §1.3 and §2.1.
- Jacobi's formula, `Matrix.hasFDerivAt_det` (`Analysis/Calculus/FDeriv/Det.lean`): the derivative
  of the determinant at an invertible matrix. Used in §6.3.

### From TauCetiRoadmap.DiracScatteringAndNonlinearFourierTransform

- §1.2: the linear Carathéodory theorem, existence and uniqueness of solutions of linear systems
  with integrable coefficients. Consumed in §2.1 and §8.1.
- §1.3: the propagator. Consumed in §2.1.
- §1.4: Liouville's formula, so the Wronskian and the determinant of two solutions are constant for
  trace-free coefficients. Consumed in §2.1 and §8.1.
- §1.6: holomorphic dependence of solutions on a parameter. Consumed in §2.1 and §8.1.
- §2.8: outer functions on the upper half-plane normalized at infinity, with given modulus on `ℝ`.
  Consumed in §3.3, §5.2, §7.2 and §8.2.

### From TauCetiRoadmap.SchrodingerOperatorsAndSpectralTypes

- §1.6: the min–max principle, and the comparison of min–max values in the form order. Consumed in
  §1.3.
- §4.4: for bounded real `V` that vanishes at infinity, `−Δ + V` is self-adjoint on `H²(ℝ^d)` with
  essential spectrum `[0, ∞)`. Consumed in §1.3 and §3.1.

### From TauCetiRoadmap.FourierRestrictionSpacesAndKdV

- §5.1: `∫u²` and `∫(u_x² + 2u³)` are conserved by Schwartz solutions of (KdV). Consumed in §7.3.
- §5.2: real Schwartz data have unique Schwartz solutions of (KdV), and complex Schwartz data have
  unique Schwartz solutions of (NLS) (`existsUnique_isSchwartzSolution`,
  `existsUnique_isSchwartzNLSSolution`). Consumed in §1.3, §§6.1–6.3 and §§9.1–9.3.

### From TauCetiRoadmap.NonlinearSchrodingerEquations

- §2.2: the Galilean transformation `u_v(t, x) = e^{i(⟨v, x⟩/2 − |v|²t/4)}u(t, x − vt)` maps
  solutions to solutions. Consumed in §9.3.

### From TauCetiRoadmap.SolitaryWavesAndBlowUp

- §2.1: for a bound state `φ` of frequency `ω`, `e^{iωt}φ` and its Galilean boosts
  `e^{i(⟨v, x⟩/2 − |v|²t/4 + ωt)}φ(x − vt)` are `H¹` solutions. Consumed in §9.3.
- §2.3: in one dimension the bound states of frequency `ω` are `e^{iθ}Q_ω(· − y)`, with
  `Q_ω = √(2ω) sech(√ω x)` for `α = 2`, and their mass. Consumed in §9.3.

## References

Page numbers of the Russian papers are those of the Russian originals; those of Zakharov and Shabat
are those of the English translation.

- M. J. Ablowitz, D. J. Kaup, A. C. Newell, H. Segur, *The inverse scattering transform – Fourier
  analysis for nonlinear problems*, Stud. Appl. Math. 53 (1974), 249–315: (2.2)–(2.10) (pp. 256–259)
  (§1.2); (3.1)–(3.4) (p. 260) and (4.8)–(4.11) (pp. 266–268) (§8.1); (3.5)–(3.8) (p. 261) and
  (3.27) (§9.1); (4.21)–(4.29) (pp. 270–271) and p. 268 (§8.2); (4.38)–(4.43) (p. 273) (§8.3);
  (4.51)–(4.64) (pp. 275–277) (§8.4).
- M. J. Ablowitz, H. Segur, *Solitons and the Inverse Scattering Transform*, SIAM, Philadelphia,
  1981, Chapter 1: (1.2.24a) (p. 14) (§1.1); (1.2.11)–(1.2.12) (p. 12) and (1.6.10)–(1.6.13) (p. 55)
  (§1.2); (1.2.11) (p. 12) (§9.1, §9.3); (1.4.41)–(1.4.44) (p. 41) (§6.4); (1.6.14)–(1.6.16)
  (pp. 55–56) (§7.1); (1.6.22) (p. 57) (§7.2); (1.3.1)–(1.3.12) (pp. 15–18) (§8.1);
  (1.3.13)–(1.3.15) and pp. 19–20, and (1.6.21b) (pp. 56–57) (§8.2); (1.3.17)–(1.3.29b) (pp. 20–24)
  (§8.3); (1.3.30a–d) (pp. 24–25) (§8.4); (1.4.6a) and (1.4.7) (pp. 28–31) (§9.1); §1.4 (pp. 28–31)
  (§9.2); (1.4.17)–(1.4.23) (pp. 32–33) (§9.3).
- P. Deift, E. Trubowitz, *Inverse scattering on the line*, Comm. Pure Appl. Math. 32 (1979),
  121–251: Lemma 2.1 and Remarks 1–3 (pp. 130–131) (§2.2, §3.2); §2.3 and Theorem 2.1 (pp. 143–150)
  (§2.3, §3.1, §3.2); Remark 12 (p. 160) (§3.4); Lemma 2.2 and Remark 4 (pp. 136–137) (§3.1);
  Remark 9 (pp. 152–153) (§3.2); p. 150 and Lemma 2.5 (pp. 153–156) (§3.3); Lemma 2.3 (pp. 137–138)
  (§4.1); Theorem 4.7 (p. 199) (§4.2); pp. 213–215 (§4.3); Remark 5.5 (pp. 215–216) (§3.2, §5.1,
  §5.2); Theorem 5.3 (p. 212) (§5.2); p. 123 (§4.2); Theorem 3.6 and Remark 3.3 (pp. 176–180)
  (§6.3).
- L. D. Faddeev, *Properties of the S-matrix of the one-dimensional Schrödinger equation*, Trudy
  Mat. Inst. Steklov. 73 (1964), 314–336; English translation in Amer. Math. Soc. Transl. (2) 65
  (1967), 139–166: (1.5)–(1.8) (p. 316) (§2.2); (1.12)–(1.27) (pp. 318–320) (§2.3, §3.3); the
  derivative equation on p. 320, Theorem 1.1 (p. 321) and (2.4) (p. 323) (§3.1); Theorem 2.1
  (pp. 322–323) (§3.2); pp. 323–324 (§3.3); (3.10)–(3.13) and Theorem 3.1 (pp. 326–328) and pp. 325
  and 331 (§4.2); Theorems 3.2 and 3.3 and (3.30)–(3.35) (pp. 331–333) (§4.3); Theorem 3.4
  (pp. 335–336) (§5.1, §5.2); Lemma 3.1 (p. 335) (§5.2).
- L. D. Faddeev, L. A. Takhtajan, *Hamiltonian Methods in the Theory of Solitons*, Springer, Berlin,
  1987, Part One: ch. I, (5.21)–(5.25) (p. 42) (§8.1); ch. I, (5.44)–(5.46) (p. 45) and
  (6.19)–(6.23) with condition (A) (pp. 49–50) (§8.2); ch. I, (6.14)–(6.18) (p. 48) and ch. II,
  (4.12)–(4.18) (p. 116) (§8.3); ch. II, the theorem on pp. 118–119 (§8.4); ch. I, (7.10)–(7.11)
  (p. 53) (§9.1); ch. II, §3 (p. 113) (§9.2); ch. II, (5.9)–(5.13) (pp. 127–128) (§9.3); ch. II,
  (5.34)–(5.38) (pp. 131–132) and (5.42)–(5.54) (pp. 133–135) (§9.4).
- C. S. Gardner, *Korteweg–de Vries equation and generalizations. IV. The Korteweg–de Vries
  equation as a Hamiltonian system*, J. Math. Phys. 12 (1971), 1548–1551: (5) and (14)
  (pp. 1548–1549) and (27) (p. 1550) (§7.4).
- C. S. Gardner, J. M. Greene, M. D. Kruskal, R. M. Miura, *Korteweg–de Vries equation and
  generalizations. VI. Methods for exact solution*, Comm. Pure Appl. Math. 27 (1974), 97–133:
  Theorem 2.1 (pp. 104–105) (§1.3); Theorem 2.2 and (2.21)–(2.23) (p. 105) (§6.1); §2.4 and
  (2.24)–(2.26) (p. 106) (§6.2); (3.1) (p. 107), p. 108 and Theorems 3.1–3.3 (pp. 111–112) (§6.3);
  Theorem 3.7 and (3.55) (p. 122) (§6.4); (3.27) (p. 115) (§7.2); (3.20) (p. 114) and §5
  (pp. 130–132) (§7.4).
- P. D. Lax, *Integrals of nonlinear equations of evolution and solitary waves*, Comm. Pure Appl.
  Math. 21 (1968), 467–490: (1.14)–(1.16) (pp. 470–471) (§1.1); Theorem 1.1 (p. 472) (§1.3);
  Theorem 2.1 (p. 485) (§6.4).
- V. A. Marchenko, *Sturm–Liouville Operators and Applications*, Birkhäuser, Basel, 1986:
  (4.1.3)–(4.1.4) (p. 308) (§1.1); Lemma 3.1.3 (pp. 179–181) (§2.2); (3.5.10)–(3.5.12), Lemma 3.5.2
  and §3.5, Problem 1 (pp. 286–289 and 300–302) (§3.1); pp. 293–294 and §3.5, Problem 3
  (pp. 303–304) (§3.2); (3.5.25), (3.5.41) and §3.5, Problems 1 and 2 (pp. 293 and 300–303) (§3.3);
  Lemmas 3.1.1 and 3.1.2 (pp. 174–179), (3.5.3) and the display on p. 284, and Lemma 3.5.3 (p. 291)
  (§4.1); (3.5.15)–(3.5.19′) (pp. 289–290) and (3.2.21) (p. 210) (§4.2); Lemma 3.3.1 (p. 219) and
  Lemma 3.5.3 (pp. 291–292) (§4.3); Theorem 3.5.1 (pp. 294–300) and (3.5.27)–(3.5.39) (pp. 296–300)
  (§5.2); (4.2.10) (p. 325) (§6.1); (4.2.10′)–(4.2.12) (p. 325) and pp. 326–328 (§6.2);
  (4.2.19)–(4.2.20) (pp. 329–330) (§6.3); §4.2, Problem 1 (p. 330) (§7.1).
- R. M. Miura, C. S. Gardner, M. D. Kruskal, *Korteweg–de Vries equation and generalizations. II.
  Existence of conservation laws and constants of motion*, J. Math. Phys. 9 (1968), 1204–1209:
  pp. 1205–1206 (§7.3).
- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, AMS, Providence, 2006: (4.7) (p. 199) (§7.3).
- V. E. Zakharov, L. D. Faddeev, *Korteweg–de Vries equation: a completely integrable Hamiltonian
  system*, Funktsional. Anal. i Prilozhen. 5:4 (1971), 18–27; English translation in Funct. Anal.
  Appl. 5 (1971), 280–287: §3 (pp. 25–26) (§3.3); (5) (p. 19) (§6.1); (27) (p. 26) (§7.1); (25) and
  p. 26 (§7.2); pp. 18 and 26 (§7.3); (6)–(7) (p. 19) (§7.4).
- V. E. Zakharov, A. B. Shabat, *Exact theory of two-dimensional self-focusing and one-dimensional
  self-modulation of waves in nonlinear media*, Sov. Phys. JETP 34 (1972), 62–69: (5) and (8)
  (pp. 62–63) (§1.2); §8 (p. 68) and pp. 63 and 67 (§8.2); (19)–(20) (pp. 64–65) and p. 65 (§8.3);
  (12)–(13) (p. 63) (§9.1); §2 (pp. 64–65) (§9.2); (6) (p. 62) and (21) (p. 65) (§9.3); (17′)–(18′)
  and (22)–(23) (p. 65), (24)–(27b) (pp. 65–66) and §5 (p. 66) (§9.4).
