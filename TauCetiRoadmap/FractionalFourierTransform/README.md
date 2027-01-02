# Roadmap: the fractional Fourier transform

**Summary.** The Hermite functions, rescaled to Mathlib's Fourier convention
`𝓕 f(ξ) = ∫ e^{−2πixξ} f(x) dx`, form a Hilbert basis `Φ₀, Φ₁, …` of `L²(ℝ)` with
`𝓕 Φₙ = (−i)ⁿ Φₙ`; both facts are in Tau Ceti. Replacing `(−i)ⁿ = e^{−iπn/2}` by `e^{−iαn}`
defines, for every real angle `α`, the fractional Fourier transform `F_α` on `L²(ℝ)`. This
roadmap develops its basic theory. The headline theorems are these.

- **The fractional Fourier group.** The operators `F_α` form a strongly continuous one-parameter
  group of unitary operators of period `2π`, with `F_{π/2} = 𝓕` and `F_π` the parity
  `f ↦ f(−·)`. Its spectrum is the closure of `{e^{−iαn}}`, the whole unit circle when `α/2π` is
  irrational, and the eigenvectors of `F_α` for `c` are the closed span of the `Φₙ` with
  `e^{−iαn} = c`. For `𝓕` itself this gives four eigenspaces, whose orthogonal projections are
  the polynomials `¼ Σ_{j<4} iᵏʲ 𝓕ʲ`.
- **The kernel.** If `sin α ≠ 0` and `f` is integrable and square integrable, then
  `F_α f(x) = √(1 − i cot α) ∫ exp(iπ((x² + y²) cot α − 2xy/sin α)) f(y) dy`, with the principal
  square root, for every such `α`, not only for `0 < α < π`.
- **Rotation of phase space.** With `Q = x` and `P = −(i/2π) d/dx`, a bounded operator `U` on
  `L²(ℝ)` maps Schwartz space into itself with `Q U = U(Q cos α + P sin α)` and
  `P U = U(P cos α − Q sin α)` there exactly when it is a scalar multiple of `F_α`. As a
  consequence `F_α` moves time-frequency shifts along the rotation by `−α`, up to an explicit
  phase, and the Wigner distribution of `F_α f` is that of `f` rotated: for every `f ∈ L²(ℝ)`,
  `W(F_α f)(x cos α + ξ sin α, ξ cos α − x sin α) = W f(x, ξ)`.

Around them stand the restriction of `F_α` to continuous linear maps of Schwartz space,
continuous in `α`, and its generator, the number operator `π(Q² + P²) − ½`.

The roadmap rests on Tau Ceti's Hermite basis adapted to Mathlib's Fourier convention, with its
Fourier eigenrelation (realising the completed roadmap OrthogonalL2Bases), and on Tau Ceti's
diagonal operators on sequence spaces and their spectra. It is the Fourier-analytic companion of
QuantumHarmonicOscillator: `F_α` is `e^{iα/2}` times that roadmap's oscillator group `e^{−iαH}`
transported by the dilation `x ↦ √(2π) x`, and the kernel theorem and the phase-space rotation are
derived from its Mehler kernel on `(0, π)` and its Heisenberg rotation. The time-frequency shifts
are SpecialFunctionsGroupModels' Schrödinger representation in Mathlib's units.

Layer 1 below is spectral theory on `L²(ℝ)`: the definition, the group, the spectrum and the
eigenspaces of `𝓕`. Layer 2 passes to Schwartz space: invariance, the generator, and the
characterisation by the rotation of `Q` and `P`. Layer 3 gives the integral kernel and the
phase-space consequences of Layer 2: covariance with time-frequency shifts and the rotation of
the Wigner distribution.

## Conventions

- **Fourier transform.** Mathlib's `𝓕 f(ξ) = ∫ e^{−2πixξ} f(x) dx`, on `L²(ℝ)` the unitary
  `MeasureTheory.Lp.fourierTransformₗᵢ`, and as a bounded operator `fourierCLM ℂ L²`. `L²` is
  complex `L²(ℝ)` for Lebesgue measure, inner products are conjugate-linear in the first slot.
- **Hermite basis.** `Φₙ = TauCeti.twoPiHermiteFunction n`,
  `Φₙ(x) = (2π)^{1/4} hₙ(√(2π) x)` with `hₙ = TauCeti.hermiteFunction n`,
  `hₙ(x) = Heₙ(√2 x) e^{−x²/2} / √(n! √π)`; so `Φ₀(x) = 2^{1/4} e^{−πx²}`. The vectors
  `TauCeti.twoPiHermiteFunctionLp ℂ n` form the Hilbert basis `TauCeti.twoPiHermiteHilbertBasis ℂ`,
  and `𝓕 Φₙ = (−i)ⁿ Φₙ` (`TauCeti.fourier_twoPiHermiteFunctionLp`). The coefficients of `f` are
  `cₙ = ⟪Φₙ, f⟫`.
- **The fractional Fourier transform.** `F_α f = Σₙ e^{−iαn} cₙ Φₙ` for real `α`, the basis
  isometry `L² ≃ ℓ²(ℕ)` composed with the diagonal operator `lp.diagonalCLM` of the sequence
  `e^{−iαn}` and back. The sign is pinned by `F_{π/2} = 𝓕`; the opposite multiplier `e^{iαn}`
  gives `F_{π/2} = 𝓕⁻¹`.
- **Position, momentum, number operator.** On `𝓢(ℝ, ℂ)`: `Q ψ = x ψ`, `P ψ = −(i/2π) ψ′`, so
  `PQ − QP = −i/(2π)`; Mathlib's transform turns them into `𝓕 P = Q 𝓕` and `𝓕 Q = −P 𝓕` (from
  `Real.fourier_deriv` and `Real.deriv_fourier`). The ladder operators are `a = √π (Q + iP)` and
  `a† = √π (Q − iP)`, with `a† Φₙ = √(n+1) Φₙ₊₁`
  (`TauCeti.mul_sub_invScale_deriv_twoPiHermiteFunction`), `a Φₙ = √n Φₙ₋₁`, and the number
  operator is `N = a† a = π(Q² + P²) − ½`, `N ψ = −(4π)⁻¹ ψ″ + π x² ψ − ½ ψ`, `N Φₙ = n Φₙ`.
- **Angular units and QuantumHarmonicOscillator.** Let `D f(x) = (2π)^{1/4} f(√(2π) x)`, a unitary
  operator of `L²(ℝ)` with `D hₙ = Φₙ`, built in the routes of 2.3 and 3.1 from the image of
  Lebesgue measure under a dilation (`Real.map_volume_mul_left`) and composition in `L²`
  (`MeasureTheory.Lp.compMeasurePreservingₗᵢ`), and on Schwartz space by
  `SchwartzMap.compCLMOfContinuousLinearEquiv`. QuantumHarmonicOscillator characterises `e^{−iαH}`
  as a bounded operator `U` with `U hₙ = e^{−iα(n+½)} hₙ` for every `n`; then
  `F_α = e^{iα/2} D U D⁻¹`, and `D⁻¹ F_α D` is the fractional Fourier transform of angle `α` in the
  angular convention `(2π)^{−1/2} ∫ e^{−ixξ} f(x) dx` used by Bultheel–Martínez and by Toft and
  coauthors. Under `D`, `D⁻¹ Q D = Q₁/√(2π)` and `D⁻¹ P D = P₁/√(2π)` for that roadmap's
  `Q₁ = x`, `P₁ = −i d/dx`.
- **Square roots and junk values.** `√(1 − i cot α)` is Mathlib's principal power
  `(1 − i cot α) ^ (1/2 : ℂ)`; its argument has real part `1`, so it stays off the branch cut. For
  `sin α = 0` Mathlib's `Real.cot α` and `2xy / sin α` are `0` and the kernel is the constant `1`,
  which is junk: the kernel theorem assumes `sin α ≠ 0`.
- **Time-frequency shifts and the Wigner distribution.**
  `(M_ξ T_x f)(t) = e^{2πiξt} f(t − x)` (`timeFrequencyShift`), and
  `W f(x, ξ) = ∫ f(x + t/2) conj(f(x − t/2)) e^{−2πiξt} dt` (`wignerDistribution`). For
  `f ∈ L²(ℝ)` the integrand of `W f(x, ξ)` is integrable in `t` for every `(x, ξ)` (a product of
  two square-integrable functions of `t`), and its integral does not depend on the representative
  of `f`. In SpecialFunctionsGroupModels §2.5, whose Schrödinger action is
  `U(x, y, z) f(u) = e^{i(z + yu)} f(u + x)`, `M_ξ T_x` is `U(−x, 2πξ, 0)`.

## Layer 1: the fractional Fourier group on `L²(ℝ)`

### 1.1 Definition and the unitary group

Define `fractionalFourierMultiplier α`, the bounded sequence `n ↦ e^{−iαn}`, and
`fractionalFourier α`, the operator `F_α` of the Conventions. Prove
`fractionalFourier_unitaryGroup`: `F_0 = 1`; `F_{α+β} = F_α F_β` for all real `α, β`;
`F_{α+2π} = F_α`; every `F_α` is unitary; `α ↦ F_α f` is continuous for every `f ∈ L²(ℝ)`;
`F_{π/2}` is Mathlib's Fourier transform on `L²`; and `F_π f = f(−·)` for every `f`. (The
spectral definition and the group law: Bultheel–Martínez §3.1, (2), p. 204, in the angular
convention; Neyt–Toft (2.2), p. 14, give the transform in Bargmann form as the rotation
`z ↦ e^{−iρπ/2} z`; proved here.)

Route. Write `R` for the basis isometry `(TauCeti.twoPiHermiteHilbertBasis ℂ).repr` and `Δ_α` for
`lp.diagonalCLM` of the multiplier, so `F_α = R⁻¹ Δ_α R`. The group law and `F_0 = 1` are
`lp.diagonalCLM_mul` and `lp.diagonalCLM_one` with `e^{−i(α+β)n} = e^{−iαn} e^{−iβn}`, and
periodicity is `e^{−2πin} = 1`. `Δ_α` is unitary because its multiplier has modulus one (its
adjoint is `Δ_{−α}`, since the coordinates of `ℓ²` pair by `Σ conj(xₙ) yₙ`), and conjugation by the
isometric equivalence `R` keeps unitarity. Strong continuity:
`‖F_α f − F_β f‖² = Σₙ |e^{−iαn} − e^{−iβn}|² |cₙ|²` (Parseval), each term tends to `0` as
`β → α` and is at most `4|cₙ|²`, which is summable; dominated convergence for sums. For
`F_{π/2}`: both operators are bounded and agree on the Hilbert basis, because
`e^{−iπn/2} = (−i)ⁿ` and `𝓕 Φₙ = (−i)ⁿ Φₙ` (`TauCeti.fourier_twoPiHermiteFunctionLp`); bounded
operators agreeing on a Hilbert basis are equal (the span is dense). For `F_π`: parity is a
bounded operator (`Lp.compMeasurePreserving` of `x ↦ −x`, which preserves Lebesgue measure), and
`Φₙ(−x) = (−1)ⁿ Φₙ(x)` by `TauCeti.twoPiHermiteFunction_def` and `TauCeti.hermiteFunction_neg`,
while `e^{−iπn} = (−1)ⁿ`; so the two agree on the basis.

**Checks.**

- `F_{π/2} Φ₁ = −i Φ₁ = 𝓕 Φ₁`, while the multiplier `e^{+iαn}` would give `i Φ₁`, the inverse
  transform: the sign of the multiplier is fixed by the identification with `𝓕`.
- `F_π Φₙ = (−1)ⁿ Φₙ` and `Φₙ(−x) = (−1)ⁿ Φₙ(x)` for `n ≤ 4`, from the explicit
  `Heₙ(2√π x) e^{−πx²}`.
- The map `α ↦ F_α` is continuous in operator norm at no point: for `α ∉ 2πℤ` some `nα` lies in
  `[π/2, 3π/2]` modulo `2π` (the multiples step through the circle by an angle of size at most `π`
  in one of the two directions), so `‖F_α − 1‖ ≥ |e^{−iαn} − 1| ≥ √2`.

*Needs:* Tau Ceti `TauCeti.twoPiHermiteHilbertBasis`, `TauCeti.coe_twoPiHermiteHilbertBasis`,
`TauCeti.fourier_twoPiHermiteFunctionLp`, `TauCeti.twoPiHermiteFunction_def`,
`TauCeti.hermiteFunction_neg`, `lp.diagonalCLM`, `lp.diagonalCLM_apply`, `lp.diagonalCLM_mul`,
`lp.diagonalCLM_one`; Mathlib `HilbertBasis.hasSum_repr`, `Lp.compMeasurePreserving`,
`Measure.measurePreserving_neg`, `fourierCLM`.

### 1.2 Spectrum and eigenvectors

Prove `spectrum_eigenspace_fractionalFourier`: for real `α`, the spectrum of `F_α` is the
closure of `{e^{−iαn} : n ∈ ℕ}`; if `α/(2π)` is irrational it is the unit circle; and for every
`c ∈ ℂ` the eigenspace of `F_α` for `c` is the closed span of the `Φₙ` with `e^{−iαn} = c`, the
zero subspace when there is no such `n`. (Proved here.)

Route. Conjugation by the continuous linear equivalence `R` is an algebra isomorphism of the
operator algebras (`ContinuousLinearEquiv.conjContinuousAlgEquiv`), which preserves spectra
(`AlgEquiv.spectrum_eq`), and the spectrum of `lp.diagonalCLM d` is the closure of the range of
`d` (`lp.spectrum_diagonalCLM`). For irrational `α/(2π)` the integer multiples of `α` are dense in
`ℝ/2πℤ` (`AddCircle.denseRange_zsmul_coe_iff`); the natural multiples are dense too, because by
pigeonhole there are `n ≥ 1` with `nα` arbitrarily close to `0` modulo `2π`, so `−α` and hence
every negative multiple is a limit of positive ones. For the eigenspaces: `F_α f = c f` holds
exactly when `Σ |e^{−iαn} − c|² |cₙ|² = 0`, that is when `cₙ = 0` for every `n` with
`e^{−iαn} ≠ c`; such an `f` is the sum of its expansion over the remaining `n`, hence in their
closed span; conversely each such `Φₙ` is an eigenvector and the eigenspace is closed.

**Checks.**

- `α = π/2`: the spectrum is `{1, −i, −1, i}`; `α = 2π/3`: the cube roots of unity, the eigenspace
  for `1` being spanned by `Φ₀, Φ₃, Φ₆, …`.
- `α = 1` (`1/(2π)` is irrational): the eigenspace for `e^{−i}` is the line through `Φ₁`, since
  `e^{−in} = e^{−i}` forces `n = 1`; the spectrum is the whole circle although every eigenspace
  is at most a line.
- `c = 2`: no `n` qualifies, the eigenspace is `0`, and `2` is not in the spectrum.

*Needs:* 1.1; Tau Ceti `lp.spectrum_diagonalCLM`
(`TauCeti/Analysis/Normed/Lp/Diagonal/Spectrum.lean`); Mathlib
`ContinuousLinearEquiv.conjContinuousAlgEquiv`, `AlgEquiv.spectrum_eq`,
`AddCircle.denseRange_zsmul_coe_iff`, `HilbertBasis.hasSum_repr`.

### 1.3 The four eigenspaces of the Fourier transform

Define `fourierProjection k`, the operator `P_k = ¼ Σ_{j<4} iᵏʲ 𝓕ʲ` on `L²(ℝ)`. Prove
`fourierProjection_spec`: for `k < 4`, `P_k` is an orthogonal projection (self-adjoint and
idempotent), its range is the eigenspace `{f : 𝓕 f = (−i)ᵏ f}` and also the closed span of the
`Φₙ` with `n ≡ k (mod 4)`; `P_k P_l = 0` for `k ≠ l` below `4`; and `P_0 + P_1 + P_2 + P_3 = 1`.
So `L²(ℝ)` is the orthogonal sum of the four eigenspaces of `𝓕` for `1, −i, −1, i`. (The
eigenspace decomposition is stated by Bultheel–Martínez §3.1, p. 203; the projection formula is
proved here.)

Route. By 1.1, `𝓕 = F_{π/2}` multiplies `cₙ` by `(−i)ⁿ`, so `P_k` multiplies `cₙ` by
`¼ Σ_{j<4} (iᵏ (−i)ⁿ)ʲ`, which is `1` if `n ≡ k (mod 4)` and `0` otherwise (a sum of the four
powers of a fourth root of unity). A diagonal operator with real `0/1` multipliers in an
orthonormal basis is an orthogonal projection onto the closed span of the selected vectors, the
products and the sum follow coefficientwise, and the eigenspace is that of 1.2 at `α = π/2`,
`c = (−i)ᵏ`, since `e^{−iπn/2} = (−i)ᵏ` exactly when `n ≡ k (mod 4)`. Plancherel's theorem and
Fourier inversion on `L²` are Mathlib's (`MeasureTheory.Lp.norm_fourier_eq`,
`MeasureTheory.Lp.fourierTransformₗᵢ`), and `𝓕⁴ = 1` is Tau Ceti's
`TauCeti.fourier_fourier_fourier_fourier`; none is restated.

**Checks.**

- `P_k Φₙ = [n ≡ k (mod 4)] Φₙ` for `k < 4`, `n < 8`, from the coefficient sum.
- `e^{−πx²} = 2^{−1/4} Φ₀` lies in the range of `P_0`, and `x e^{−πx²}`, a multiple of `Φ₁`, in that
  of `P_1`.
- The variant `¼ Σ (−i)ᵏʲ 𝓕ʲ` is the projection for the eigenvalue `iᵏ`: it sends `Φ₁` to `0` at
  `k = 1`.

*Needs:* 1.1, 1.2; Mathlib `fourierCLM`, `IsStarProjection`, `Module.End.eigenspace`.

### Examples

- `F_{−π/2} = 𝓕⁻¹` and `F_{3π/2} = 𝓕³`, from the group law.
- The Gaussian `e^{−πx²}` is fixed by every `F_α`, and `F_α Φₙ = e^{−iαn} Φₙ`.

### Dependencies

1.1 → 1.2 → 1.3.

## Layer 2: Schwartz space, the generator and the rotation of phase space

### 2.1 Invariance of Schwartz space

Prove `exists_schwartz_fractionalFourier`: there are continuous linear maps `T α` of `𝓢(ℝ, ℂ)`,
one for each real `α`, with `T α ψ = F_α ψ` in `L²(ℝ)`, such that `α ↦ T α ψ` is continuous into
Schwartz space for every `ψ`. (Neyt–Toft, Proposition 2.1, p. 15, and Proposition 4.1(1), p. 26,
state the homeomorphism property for each order; proved here, with the continuity in `α`.)

Route. (i) Rapid decay of coefficients. `N` maps Schwartz space into itself, is symmetric there
(integration by parts) and has `N Φₙ = n Φₙ`, so `(n + 1)ᵏ cₙ = ⟪Φₙ, (N + 1)ᵏ ψ⟫` and
`|cₙ| ≤ (n + 1)^{−k} ‖(N + 1)ᵏ ψ‖₂`; and `‖g‖₂ ≤ (π/2)^{1/2} sup |(1 + x²) g(x)|` bounds the right
side by finitely many Schwartz seminorms of `ψ`. (ii) Polynomial growth of seminorms. For the
seminorms `p_{k,m}(g) = sup |x|ᵏ |g⁽ᵐ⁾(x)|`, the dilation gives exactly
`p_{k,m}(Φₙ) = (2π)^{1/4 + (m−k)/2} p_{k,m}(hₙ)`, and QuantumHarmonicOscillator 4.0
(`exists_seminorm_hermiteSchwartzMap_le`) gives `p_{k,m}(hₙ) ≤ C (1 + n)^M` with `C`, `M`
depending only on `k, m`; the complex `Φₙ` is Tau Ceti's `TauCeti.twoPiHermiteSchwartzMap n`, whose
seminorms equal those of the real function. (iii) Hence `Σ e^{−iαn} cₙ Φₙ` converges absolutely in
every seminorm, its sum `T α ψ` satisfies `p_{k,m}(T α ψ) ≤ Σ |cₙ| p_{k,m}(Φₙ) ≤ C′ q(ψ)` for a
continuous seminorm `q`, so `T α` is continuous; the partial sums converge in `L²` both to the
class of `T α ψ` (the `L²` norm is dominated by seminorms) and to `F_α ψ`
(`TauCeti.toLp_twoPiHermiteSchwartzMap`, `HilbertBasis.hasSum_repr`). Continuity in `α`: each term
is continuous in `α`, and the tail bounds of (iii) are uniform in `α`.

**Checks.**

- `T α Φₙ = e^{−iαn} Φₙ`; at `α = π/2`, `T α` is Mathlib's `SchwartzMap.fourierTransformCLM ℂ`
  (compare through `SchwartzMap.toLp_fourier_eq`).
- `N Φₙ = n Φₙ` for `n ≤ 5` from the explicit formula; with `(2π)⁻¹` in place of `(4π)⁻¹` the
  identity fails already at `n = 0`, where the left side is `(½ − πx²) Φ₀`.

*Needs:* QuantumHarmonicOscillator 4.0 `exists_seminorm_hermiteSchwartzMap_le`; 1.1; Tau Ceti
`TauCeti.twoPiHermiteSchwartzMap`, `TauCeti.toLp_twoPiHermiteSchwartzMap`,
`TauCeti.twoPiHermiteFunction_def`, `TauCeti.hermiteFunction_oscillator`; Mathlib
`SchwartzMap.seminorm`, `schwartz_withSeminorms`, `SchwartzMap.toLp`.

### 2.2 Position, momentum and the generator

Define `positionOperator` (`Q`), `momentumOperator` (`P`) and `numberOperator` (`N`) as in the
Conventions. Prove `hasDerivAt_fractionalFourier`: for every Schwartz function `ψ` and every real
`α`, the curve `β ↦ F_β ψ` in `L²(ℝ)` has derivative `−i F_α (N ψ)` at `α`. So `F_α` is the
unitary group whose generator on Schwartz space is `N`; after the dilation `D` this generator is
`H − ½` in the notation of QuantumHarmonicOscillator. (Bultheel–Martínez §3.1, p. 204, identify the
generator in the angular convention; proved here.)

Route. By the symmetry in 2.1 (i), the coefficients of `N ψ` are `n cₙ`, so `Σ n² |cₙ|² < ∞`. The
coefficients of `(F_{α+t} ψ − F_α ψ)/t + i F_α (N ψ)` are
`e^{−iαn} ((e^{−itn} − 1)/t + in) cₙ`; each tends to `0` as `t → 0`, and
`|(e^{−itn} − 1)/t + in| ≤ 2n`. Dominated convergence for the sum of squares, with the summable
bound `4 n² |cₙ|²`, gives the derivative.

**Checks.**

- `ψ = Φₙ`: the curve is `e^{−iβn} Φₙ`, with derivative `−in e^{−iαn} Φₙ = −i F_α (N Φₙ)`.
- `N = a† a`: from `PQ − QP = −i/(2π)`, `π(Q − iP)(Q + iP) = π(Q² + P²) − ½`.

*Needs:* 2.1 (step (i)), 1.1; Tau Ceti `TauCeti.hermiteFunction_oscillator`,
`TauCeti.twoPiHermiteFunction_def`; Mathlib `SchwartzMap.smulLeftCLM` (for the multiplier
`x ↦ x`, of temperate growth), `SchwartzMap.derivCLM`, `HasDerivAt`.

### 2.3 The rotation of position and momentum characterises `F_α`

Prove `rotation_iff_eq_smul_fractionalFourier`: for real `α` and a bounded operator `U` on
`L²(ℝ)`, the following are equivalent: (a) for every Schwartz `ψ` there is a Schwartz `φ` with
`U ψ = φ`, `Q φ = U(cos α · Q ψ + sin α · P ψ)` and `P φ = U(cos α · P ψ − sin α · Q ψ)`;
(b) `U = c F_α` for some `c ∈ ℂ`. So `F_α* Q F_α = Q cos α + P sin α` and
`F_α* P F_α = P cos α − Q sin α` on Schwartz space, and these relations determine `F_α` up to a
scalar. (Bultheel–Martínez §5, p. 207, state the relations in the angular convention; proved
here.)

Route, (b) ⇒ (a). By 2.1, `c F_α` maps Schwartz space into itself. Put
`U₀ = e^{−iα/2} D⁻¹ F_α D`; it is bounded with `U₀ hₙ = e^{−iα(n+½)} hₙ` (because `D hₙ = Φₙ`), so
QuantumHarmonicOscillator 4.2 (`heisenberg_rotation`) gives the relations for `U₀` with
`Q₁ = x`, `P₁ = −i d/dx`. `D` preserves Schwartz space and `D⁻¹ Q D = Q₁/√(2π)`,
`D⁻¹ P D = P₁/√(2π)` (Conventions), so conjugating by `D` and dividing by `√(2π)` gives (a) for
`F_α`, and multiplying by `c` for `c F_α`.

Route, (a) ⇒ (b). The representative `φ` of `U ψ` is unique (continuous functions equal almost
everywhere are equal), so write `Uψ` for it. With `a = √π(Q + iP)` and `a† = √π(Q − iP)`, the
relations give `a (U ψ) = e^{−iα} U(a ψ)` and `a† (U ψ) = e^{iα} U(a† ψ)`, using
`cos α − i sin α = e^{−iα}`. Since `a Φ₀ = 0`, `a(U Φ₀) = 0`; a Schwartz `φ` with `a φ = 0`
satisfies `φ′ = −2πx φ`, so `(e^{πx²} φ)′ = 0` and `φ` is a multiple of `e^{−πx²}`, that is
`U Φ₀ = c Φ₀`. Inductively, `U Φₙ₊₁ = (n + 1)^{−1/2} U(a† Φₙ)`, which is
`e^{−iα} (n + 1)^{−1/2} a† (U Φₙ) = c e^{−iα(n+1)} Φₙ₊₁`. So `U` and `c F_α` are bounded and
agree on the Hilbert basis.

Relation to the metaplectic representation. MetaplecticAutomorphicForms §1.3 states that for each
symplectic `g` the unitary operators `A` with `A ρ(h) A⁻¹ = ρ(g · h)` for the Weyl operators
`ρ(h)` form a coset of the scalar circle. 2.3 is the corresponding uniqueness for rotations, for
bounded `U` and the unbounded `Q`, `P` on Schwartz space; reaching it from §1.3 would need the
passage from Weyl covariance to `Q`, `P` on smooth vectors (§0.18 there) and the converse, so it is
proved directly by the ladder argument.

**Checks.**

- `ψ = Φ_k`, `k ≤ 2`: `Q(e^{−iαk} Φ_k) = F_α(cos α · Q Φ_k + sin α · P Φ_k)` and the momentum
  relation hold identically in `α`, from the ladder expansions of `Q Φ_k` and `P Φ_k`; with
  `− sin α · P` in the first relation, that relation fails at `k = 0` for every `α` with
  `sin α ≠ 0` (its right side is `e^{−2iα}` times its left side).
- `α = π/2`: (a) reads `Q 𝓕 = 𝓕 P` and `P 𝓕 = −𝓕 Q`, Mathlib's derivative and multiplication
  rules for `𝓕`.
- The scalar cannot be dropped from (b): `2 F_α` and `0` satisfy (a). At `α = π/2` the identity
  does not satisfy (a), since `Q ψ ≠ P ψ` for `ψ = Φ₀`.

*Needs:* QuantumHarmonicOscillator 4.2 `heisenberg_rotation`; 2.1, 1.1; Tau Ceti
`TauCeti.mul_sub_invScale_deriv_twoPiHermiteFunction`, `TauCeti.twoPiHermiteFunction_zero`,
`TauCeti.twoPiHermiteFunction_def`, `TauCeti.coe_twoPiHermiteHilbertBasis`; Mathlib
`SchwartzMap.smulLeftCLM`, `SchwartzMap.derivCLM`, `SchwartzMap.toLp`, and for the dilation `D`
`Real.map_volume_mul_left`, `MeasureTheory.Lp.compMeasurePreservingₗᵢ`,
`SchwartzMap.compCLMOfContinuousLinearEquiv`.

### Examples

- For a unit Schwartz vector `ψ`, the expectations `q(α) = ⟪F_α ψ, Q F_α ψ⟫` and
  `p(α) = ⟪F_α ψ, P F_α ψ⟫` move on the circle `q(α) = q(0) cos α + p(0) sin α`,
  `p(α) = p(0) cos α − q(0) sin α`.
- `α = π`: `F_π* Q F_π = −Q` and `F_π* P F_π = −P`, as parity does.

### Dependencies

2.1 → 2.2; 2.1 → 2.3; Layer 1 throughout.

## Layer 3: the kernel, time-frequency shifts and the Wigner distribution

### 3.1 The kernel

Define `fractionalFourierKernel α x y`,
`K_α(x, y) = √(1 − i cot α) exp(iπ((x² + y²) cot α − 2xy/sin α))`. Prove
`fractionalFourier_eq_integral_kernel`: if `sin α ≠ 0` and `f ∈ L²(ℝ)` is integrable, then
`y ↦ K_α(x, y) f(y)` is integrable for every `x`, `x ↦ ∫ K_α(x, y) f(y) dy` is square integrable,
and its class is `F_α f`. (Bultheel–Martínez, Theorem 3.1, pp. 205–206, in the angular convention
for `0 < |α| < π`; Toft–Bhimani–Manna (0.4)–(0.5), pp. 2–3, and Neyt–Toft (1.11)–(1.14), p. 5,
with the angle `πρ/2`; derived here from QuantumHarmonicOscillator 4.1 for every `α` with
`sin α ≠ 0`.)

Route. Integrability: `|K_α(x, y)| = |1 − i cot α|^{1/2}` does not depend on `y`. By periodicity
(1.1) and the `2π`-periodicity of `cot` and `sin`, assume `0 < α < 2π`, `α ≠ π`.
(i) `0 < α < π`: `U₀ = e^{−iα/2} D⁻¹ F_α D` is bounded with `U₀ hₙ = e^{−iα(n+½)} hₙ`, and
`D⁻¹ f` is integrable and square integrable, so QuantumHarmonicOscillator 4.1
(`propagator_eq_mehlerPropagatorKernel`) gives `U₀(D⁻¹ f)` as the integral against its kernel
`e^{−iπ/4} (2π sin α)^{−1/2} exp(i((x² + y²) cos α − 2xy)/(2 sin α))`. Then
`F_α f = e^{iα/2} D U₀ D⁻¹ f`, and the substitution `y = √(2π) v` turns
`e^{iα/2} √(2π)` times that kernel at `(√(2π) x, √(2π) v)` into `K_α(x, v)`: the exponents agree,
and `e^{i(α/2 − π/4)} (sin α)^{−1/2}` is the principal root of
`1 − i cot α = e^{i(α − π/2)}/sin α`, whose argument `α − π/2` lies in `(−π/2, π/2)`.
(ii) `π < α < 2π`: `F_α f = F_{α−π}(f(−·))` by 1.1, so by (i)
`F_α f(x) = ∫ K_{α−π}(x, −y) f(y) dy`, and `K_{α−π}(x, −y) = K_α(x, y)` because
`cot(α − π) = cot α` and `sin(α − π) = −sin α`.

**Checks.**

- Exact Gaussian integrals: `∫ K_α(x, y) Φₙ(y) dy = e^{−iαn} Φₙ(x)` for `n ∈ {0, 1}` and
  `α ∈ {π/3, 4π/3, −2π/3}`, one angle in each of `(0, π)`, `(π, 2π)` and the negative reals; the
  other square root gives `−e^{−iαn} Φₙ(x)` in every case.
- The principal root equals `e^{i(α/2 − (π/4) sgn sin α)} / √|sin α|` for `α` reduced to
  `(−π, π)`, which is the constant of Bultheel–Martínez p. 206 times `√(2π)` (their transform
  carries the factor `(2π)^{−1/2}`).
- `sin α ≠ 0` is needed: at `α = 0` the definition gives the kernel `1`, and `∫ f ≠ f`.
- Integrability is needed for the pointwise integral: for `f(y) = (1 + |y|)⁻¹`, square integrable
  but not integrable, `y ↦ K_α(x, y) f(y)` is integrable at no `x`.
- The kernel factorises as a chirp, a dilated Fourier transform and a chirp:
  `F_α f(x) = √(1 − i cot α) e^{iπx² cot α} 𝓕(e^{iπy² cot α} f)(x/sin α)`.

*Needs:* QuantumHarmonicOscillator 4.1 `propagator_eq_mehlerPropagatorKernel`; 1.1; Tau Ceti
`TauCeti.twoPiHermiteFunction_def`; Mathlib `Real.cot`, `Complex.cpow`,
`MeasureTheory.Measure.integral_comp_mul_left`, and for the dilation `D` `Real.map_volume_mul_left`
and `MeasureTheory.Lp.compMeasurePreservingₗᵢ`.

### 3.2 Covariance with time-frequency shifts

Define `timeFrequencyShift x ξ f`, the function `t ↦ e^{2πiξt} f(t − x)`. Prove
`fractionalFourier_timeFrequencyShift`: for `f ∈ L²(ℝ)` and real `α, x, ξ`, with
`x′ = x cos α + ξ sin α` and `ξ′ = ξ cos α − x sin α`, both `M_ξ T_x f` and `M_{ξ′} T_{x′}(F_α f)`
are square integrable and `F_α(M_ξ T_x f) = e^{iπ(xξ − x′ξ′)} M_{ξ′} T_{x′}(F_α f)`. (Proved here.)

Route. `T(x, ξ) = M_ξ T_x` is unitary on `L²(ℝ)`, maps Schwartz space onto itself, and on
Schwartz space `Q T(x, ξ) = T(x, ξ)(Q + x)` and `P T(x, ξ) = T(x, ξ)(P + ξ)`. Hence
`V = T(x′, ξ′)⁻¹ F_α T(x, ξ)` satisfies the relations (a) of 2.3 (the constants cancel exactly
because `x′`, `ξ′` are the rotated point), and `V = c F_α`. To find `c`, let
`g = T(x, ξ) Φ₀ = 2^{1/4} e^{2πiξt} e^{−π(t−x)²}`. A direct computation gives `a g = β g` with
`β = √π(x + iξ)`, so its coefficients `dₙ = ⟪Φₙ, g⟫` satisfy `√(n+1) dₙ₊₁ = β dₙ` (pair with
`a† Φₙ`), that is `dₙ = d₀ βⁿ/√n!`, with the Gaussian integral `d₀ = e^{iπxξ} e^{−π(x²+ξ²)/2}`.
Then `F_α g` has coefficients `d₀ (e^{−iα} β)ⁿ/√n!`, and `e^{−iα} β = √π(x′ + iξ′)`, so
`F_α g = e^{iπ(xξ − x′ξ′)} T(x′, ξ′) Φ₀`. Comparing with `V Φ₀ = c F_α Φ₀ = c Φ₀` gives
`c = e^{iπ(xξ − x′ξ′)}`.

**Checks.**

- `α = π/2`: `x′ = ξ`, `ξ′ = −x`, and the statement reads
  `𝓕(M_ξ T_x f)(η) = e^{2πixξ} e^{−2πixη} 𝓕 f(η − ξ)`, which is SpecialFunctionsGroupModels
  §2.5's Fourier dictionary `fourier_schrodinger` at `g = (−x, 2πξ, 0)`.
- `α = π`: `x′ = −x`, `ξ′ = −ξ`, the phase is `1`, and parity sends `M_ξ T_x f` to
  `M_{−ξ} T_{−x} (f(−·))`.
- The coherent state: `a g = √π(x + iξ) g` and `d₀ = e^{iπxξ − π(x²+ξ²)/2}`, both exactly.
- The phase cannot be dropped: at `α = π/2`, `x = ξ = 1/2`, the two sides without it differ by
  the factor `e^{iπ/2} = i`.

*Needs:* 2.3, 1.1; Tau Ceti `TauCeti.mul_sub_invScale_deriv_twoPiHermiteFunction`,
`TauCeti.twoPiHermiteFunction_zero`; Mathlib `Lp.compMeasurePreserving` (translations preserve
Lebesgue measure), `integral_gaussian_complex`.

### 3.3 The Wigner distribution rotates

Define `wignerDistribution f x ξ`, the function `W f(x, ξ)` of the Conventions. Prove
`wignerDistribution_fractionalFourier`: for `f ∈ L²(ℝ)` and real `α, x, ξ`,
`W(F_α f)(x cos α + ξ sin α, ξ cos α − x sin α) = W f(x, ξ)`. (Bultheel–Martínez, Theorem 5.1,
p. 208, in the angular convention, where the proof is referred to Almeida; proved here.)

Route. The substitution `s = x − t/2` gives the Grossmann–Royer form
`W f(x, ξ) = 2 ⟪f, Π(x, ξ) f⟫` with `Π(x, ξ) f(s) = e^{4πiξ(s − x)} f(2x − s)`, and
`Π(x, ξ) = T(x, ξ) R T(x, ξ)⁻¹` for the parity `R`. By 3.2,
`F_α T(x, ξ) F_α⁻¹ = c T(x′, ξ′)` with `|c| = 1`, and `F_α R = R F_α` because `R = F_π` (1.1);
so `F_α Π(x, ξ) F_α⁻¹ = Π(x′, ξ′)`, the scalars cancelling. Unitarity of `F_α` gives
`W(F_α f)(x′, ξ′) = 2 ⟪F_α f, F_α Π(x, ξ) f⟫ = W f(x, ξ)`.

**Checks.**

- `W Φ₀ = 2 e^{−2π(x²+ξ²)}` and `W Φ₁ = 2(4π(x² + ξ²) − 1) e^{−2π(x²+ξ²)}` are radial, as they
  must be since `F_α Φₙ` is a multiple of `Φₙ`.
- `f = Φ₀ + Φ₁`: `W f = 8(πx² + √π x + πξ²) e^{−2π(x²+ξ²)}` is not radial, and the rotation
  identity holds exactly at `α = π/3` and `α = 5π/4` with `F_α f = Φ₀ + e^{−iα} Φ₁`; the opposite
  rotation `(x cos α − ξ sin α, ξ cos α + x sin α)` fails at `(x, ξ) = (1/2, 1/3)`.
- Normalisation: `∫ W Φ₀(x, ξ) dξ = √2 e^{−2πx²} = |Φ₀(x)|²`, and `W Φ₀` integrates to `1`
  over the plane.

*Needs:* 3.2, 1.1; Mathlib `MeasureTheory.Measure.integral_comp_mul_left`,
`MeasureTheory.integral_sub_left_eq_self`, `MeasureTheory.Lp.inner_fourier_eq` (for the
unitarity pattern), `starRingEnd`.

### Examples

- The Wigner distribution of `M_ξ T_x Φ₀` is `2 e^{−2π((t − x)² + (τ − ξ)²)}` at `(t, τ)`, and `F_α`
  moves its centre from `(x, ξ)` to `(x′, ξ′)`.

### Dependencies

3.1 needs Layer 1 and QuantumHarmonicOscillator 4.1; 3.2 needs 2.3; 3.3 needs 3.2.

## Scope and ownership

Owned here: the fractional Fourier transform `F_α` on `L²(ℝ)` in Mathlib's Fourier convention
with its group, spectrum and eigenspaces and the four spectral projections of `𝓕` (Layer 1); its
restriction to Schwartz space, its generator, and the characterisation by the rotation of `Q` and
`P` (Layer 2); the kernel for every `α` with `sin α ≠ 0`, the covariance with time-frequency shifts
and the rotation of the Wigner distribution (Layer 3). No roadmap on main and no pinned library
states these.

Already in the library and cited, not restated: the Hermite basis adapted to Mathlib's
convention, the eigenrelation `𝓕 Φₙ = (−i)ⁿ Φₙ`, the diagonalisation of `𝓕` on `L²` and
`𝓕⁴ = 1` (Tau Ceti, from the completed roadmap OrthogonalL2Bases); diagonal operators on `ℓ^p`
and their spectra (Tau Ceti); Plancherel's theorem and Fourier inversion on `L²` and the Fourier
transform of Schwartz space (Mathlib).

Stated by QuantumHarmonicOscillator and used here: the polynomial growth of the Schwartz
seminorms of the Hermite functions (4.0), Mehler's kernel for `e^{−itH}` on `0 < t < π` (4.1) and
the Heisenberg rotation for `e^{−itH}` (4.2). `F_α` is that roadmap's `e^{−iαH}` up to the phase
`e^{iα/2}` and the dilation `D` (Conventions); 2.3 adds the converse (uniqueness up to a scalar),
3.1 extends the kernel to every angle with `sin α ≠ 0`, and the statements here are in Mathlib's
Fourier convention.

Related roadmaps on main: SpecialFunctionsGroupModels §2.5 owns the Schrödinger representation
of the Heisenberg group, of which `timeFrequencyShift` is the formula at `(−x, 2πξ, 0)`, and its
Fourier dictionary, which is 3.2 at `α = π/2`; MetaplecticAutomorphicForms §§1.3–1.4 owns the
metaplectic operators and their uniqueness up to scalars in the Weyl form, related to 2.3 above.
SpecialFunctionsAffineHeisenbergGroups §3.4 has the Bargmann transform `B` with
`B hₙ = fockMonomial n` (its normalised monomials); so `B D⁻¹ F_α D B⁻¹` multiplies the `n`-th
monomial by `e^{−iαn}`, that is `F(ζ) ↦ F(e^{−iα} ζ)`, which is the rotation `R(−α)` of the route of
its 4.1 (there `R(α) F(ζ) = F(e^{iα} ζ)`). These three roadmaps are cited for these relations only; no route here rests on them.

Not treated here: Hardy's uncertainty theorem and other uncertainty principles for `F_α`;
`L^p` bounds and Hausdorff–Young inequalities for `F_α`; the linear canonical transforms and the
full metaplectic representation; fractional transforms in several variables and of complex order;
discrete fractional Fourier transforms; tempered distributions and Gelfand–Shilov spaces.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Lp.fourierTransformₗᵢ`, `MeasureTheory.Lp.norm_fourier_eq`,
  `MeasureTheory.Lp.inner_fourier_eq`, `SchwartzMap.toLp_fourier_eq`
  (`Mathlib/Analysis/Fourier/LpSpace.lean`); `fourierCLM`
  (`Mathlib/Analysis/Fourier/Notation.lean`);
  `SchwartzMap.fourierTransformCLM`; `Real.fourier_deriv`, `Real.deriv_fourier`
  (`Mathlib/Analysis/Fourier/FourierTransformDeriv.lean`).
- `HilbertBasis.repr`, `HilbertBasis.hasSum_repr`, `Lp.compMeasurePreserving`,
  `Measure.measurePreserving_neg`, `MeasureTheory.Measure.integral_comp_mul_left`,
  `MeasureTheory.integral_sub_left_eq_self`, `integral_gaussian_complex`.
- `ContinuousLinearEquiv.conjContinuousAlgEquiv`, `AlgEquiv.spectrum_eq`,
  `AddCircle.denseRange_zsmul_coe_iff` (dense multiples iff `a/p` irrational), `IsStarProjection`,
  `Module.End.eigenspace`, `memℓp_infty`.
- `SchwartzMap.smulLeftCLM` (the zero map for a multiplier without temperate growth, so used only
  for `x ↦ x`), `SchwartzMap.derivCLM`, `SchwartzMap.toLp`, `SchwartzMap.seminorm`,
  `schwartz_withSeminorms`; `Real.cot`, `Complex.cpow`, `Complex.norm_exp_ofReal_mul_I`.

### From Tau Ceti

- `TauCeti.twoPiHermiteFunction`, `TauCeti.twoPiHermiteFunction_def`,
  `TauCeti.twoPiHermiteFunction_zero`, `TauCeti.mul_sub_invScale_deriv_twoPiHermiteFunction`
  (`s x Φₙ − s⁻¹ Φₙ′ = √(2(n+1)) Φₙ₊₁`, `s = √(2π)`)
  (`TauCeti/Analysis/SpecialFunctions/Hermite/Function/Fourier/Basic.lean`).
- `TauCeti.twoPiHermiteFunctionLp`, `TauCeti.twoPiHermiteHilbertBasis`,
  `TauCeti.coe_twoPiHermiteHilbertBasis`, `TauCeti.twoPiHermiteSchwartzMap`,
  `TauCeti.toLp_twoPiHermiteSchwartzMap`, `TauCeti.fourier_twoPiHermiteFunctionLp`,
  `TauCeti.hasSum_fourier_twoPiHermiteFunctionLp`, `TauCeti.fourier_fourier_fourier_fourier`
  (`.../Hermite/Function/Fourier/HilbertBasis.lean`).
- `TauCeti.hermiteFunction`, `TauCeti.hermiteFunction_neg` (`.../Hermite/Function/Basic.lean`),
  `TauCeti.hermiteFunction_oscillator` (`.../Hermite/Function/Oscillator.lean`).
- `lp.diagonalCLM`, `lp.diagonalCLM_apply`, `lp.diagonalCLM_mul`, `lp.diagonalCLM_one`
  (`TauCeti/Analysis/Normed/Lp/Diagonal/Basic.lean`); `lp.spectrum_diagonalCLM`: the spectrum of
  `lp.diagonalCLM d` is `closure (Set.range d)` (`.../Diagonal/Spectrum.lean`).

### From TauCetiRoadmap.QuantumHarmonicOscillator

- 4.0 `exists_seminorm_hermiteSchwartzMap_le`: for each `k, m` there are `C ≥ 0` and `N` with
  `SchwartzMap.seminorm ℝ k m (TauCeti.hermiteSchwartzMap n) ≤ C (1 + n)^N` for all `n`; used in
  2.1 (ii).
- 4.1 `propagator_eq_mehlerPropagatorKernel`: for `0 < t < π`, a bounded `U` on `L²(ℝ)` with
  `U hₙ = e^{−it(n+½)} hₙ` for every `n`, and integrable `f ∈ L²(ℝ)`, `U f` is the integral against
  `mehlerPropagatorKernel t`, absolutely convergent at every point; used in 3.1 (i).
- 4.2 `heisenberg_rotation`: for real `t` and such a `U`, `U` maps each Schwartz `ψ` to a Schwartz
  `φ` with `Q₁ φ = U(cos t · Q₁ ψ + sin t · P₁ ψ)` and `P₁ φ = U(cos t · P₁ ψ − sin t · Q₁ ψ)`;
  used in 2.3, (b) ⇒ (a).

## References

- A. Bultheel, H. Martínez, *An introduction to the fractional Fourier transform and friends*,
  Cubo 7 (2005), no. 2, 201–221 (journal's open archive): §3.1, (2), pp. 203–204; Theorem 3.1,
  pp. 205–206; §5 and Theorem 5.1, pp. 207–208.
- J. Toft, D. G. Bhimani, R. Manna, *Fractional Fourier transforms, harmonic oscillator
  propagators and Strichartz estimates on Pilipović and modulation spaces*, arXiv:2111.09575v5
  (2023): (0.3)–(0.5), pp. 2–3; §1.7, pp. 15–16.
- L. Neyt, J. Toft, *Fractional symplectic Fourier transforms and their actions on function and
  distribution spaces*, arXiv:2610.15744v1 (2026): (1.11)–(1.14), p. 5; (2.2), p. 14;
  Proposition 2.1, p. 15; Proposition 4.1, p. 26.
- Earlier literature, cited for attribution only (no statement or locator here rests on it):
  E. U. Condon, *Immersion of the Fourier transform in a continuous group of functional
  transformations*, Proc. Natl. Acad. Sci. USA 23 (1937), no. 3, 158–164, doi:10.1073/pnas.23.3.158;
  V. Namias, *The fractional order Fourier transform and its application to quantum mechanics*,
  J. Inst. Math. Appl. 25 (1980), no. 3, 241–265, doi:10.1093/imamat/25.3.241; L. B. Almeida,
  *The fractional Fourier transform and time-frequency representations*, IEEE Trans. Signal
  Process. 42 (1994), no. 11, 3084–3091, doi:10.1109/78.330368 (to which Bultheel–Martínez refer the
  proof of their Theorem 5.1).
