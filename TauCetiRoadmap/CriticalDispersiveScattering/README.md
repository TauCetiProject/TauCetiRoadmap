# Roadmap: Profile decompositions and scattering for critical dispersive equations

**Summary.** Prove the sharp scattering theorems below the ground states for the focusing
energy-critical Schrödinger and wave equations and for the focusing cubic Schrödinger equation on
`ℝ³`, by the concentration-compactness and rigidity method of Kenig and Merle, and prove the
interaction Morawetz estimates on `ℝ³` with the scattering theorems they give for defocusing
equations. The equations are `i∂ₜu + Δu = μ|u|^α u` and, for real `u`,
`∂ₜ²u − Δu + μ|u|^{4/(d−2)}u = 0` on `ℝ^d`, where `μ = 1` is the defocusing sign and `μ = −1` the
focusing one. The energy-critical power is `α = 4/(d − 2)`, in dimensions `d = 3, 4, 5`. The
thresholds come from `W(x) = (1 + |x|²/(d(d − 2)))^{−(d−2)/2}`, which solves
`−ΔW = W^{(d+2)/(d−2)}` and is extremal for Sobolev's inequality, and on `ℝ³` from the positive
radial solution `Q` of `−ΔQ + Q = Q³`. `M(f) = ‖f‖₂²` is the mass and `E` the conserved energy.

The method needs a library of its own: the homogeneous space `Ḣ¹` with its symmetries and
compactness modulo symmetries, refined Sobolev inequalities, linear profile decompositions in
`Ḣ¹`, in `H¹(ℝ³)` and in the energy space `Ḣ¹ × L²` of the wave equation, the Cauchy theory of the
equations in these spaces with long-time perturbation, nonlinear profiles and critical elements,
and rigidity theorems for solutions that are compact modulo symmetries. The headline theorems are:

- **The energy-critical Schrödinger equation**, `μ = −1`. Let `u₀ ∈ Ḣ¹` be radial with
  `E(u₀) < E(W)`. If `‖∇u₀‖₂ < ‖∇W‖₂`, the solution is global, scatters in `Ḣ¹` as `t → ±∞`, and
  has finite `L^{2(d+2)/(d−2)}` norm on `ℝ × ℝ^d`, bounded in terms of `d` and `E(u₀)/E(W)`. If
  `‖∇u₀‖₂ > ‖∇W‖₂` and `u₀ ∈ L²`, the solution blows up in finite time in both directions.
- **The energy-critical wave equation**, `μ = −1`, with no symmetry assumed. Let
  `(u₀, u₁) ∈ Ḣ¹ × L²` be real with `E(u₀, u₁) < E(W)`. If `‖∇u₀‖₂ < ‖∇W‖₂`, the solution is global,
  scatters in `Ḣ¹ × L²` as `t → ±∞`, and has finite `L^{(d+2)/(d−2)}_tL^{2(d+2)/(d−2)}_x` norm,
  bounded in terms of `d` and `E(u₀, u₁)/E(W)`. If `‖∇u₀‖₂ > ‖∇W‖₂`, it blows up in finite time in
  both directions.
- **The cubic equation on `ℝ³`**, `μ = −1`. Let `u₀ ∈ H¹` with `M(u₀)E(u₀) < M(Q)E(Q)`. If
  `‖u₀‖₂‖∇u₀‖₂ < ‖Q‖₂‖∇Q‖₂`, the solution is global, scatters in `H¹` as `t → ±∞`, and has finite
  `L⁵` norm on `ℝ × ℝ³`. If `‖u₀‖₂‖∇u₀‖₂ > ‖Q‖₂‖∇Q‖₂`, and `u₀` is radial or `|x|u₀ ∈ L²`, it
  blows up in finite time in both directions.
- **Sharpness.** `W`, `(W, 0)` and `e^{it}Q` are global solutions on the thresholds that do not
  scatter, and the bounds on the scattering norms tend to infinity as the data approach them.
- **Defocusing equations on `ℝ³`**, `μ = 1`. For `0 < α < 4`, every solution with data in `H¹`
  satisfies the interaction Morawetz estimate
  `∫_I∫|u|⁴ dx dt ≤ C‖u₀‖₂² sup_{t∈I}‖D^{1/2}u(t)‖₂²` on every interval `I`. For `4/3 < α < 4`,
  every solution with data in `H¹` is global and scatters in `H¹`. For the cubic equation and
  `5/7 < s < 1`, every datum in `H^s` has a global solution that scatters in `H^s`. This rests on
  the I-method: the energy of a smoothed solution `Iu` is almost conserved, and Dodson's
  linear–nonlinear decomposition controls its increment over many intervals at once.

**NonlinearSchrodingerEquations** supplies the local theory in `H¹` and `H^s`, the notions of
solution and of scattering, and the symmetries of the Schrödinger equation.
**SemilinearWaveEquations** supplies the energy solutions of the wave equation and their local
theory. **SolitaryWavesAndBlowUp** supplies `Q`, the sharp Gagliardo–Nirenberg inequality and
Strauss's lemma. **PDE** and **DispersiveHarmonicAnalysis** supply the Strichartz estimates,
Littlewood–Paley theory and the fractional calculus. **Yamabe** and Tau Ceti's
bubbles supply the sharp Sobolev inequality for real functions and the identities for `W`.

Layer 1 builds the energy spaces, their symmetries and compactness modulo symmetries. Layer 2
proves the refined and inverse Sobolev inequalities, and Layer 3 the linear profile
decompositions. Layer 4 is the Cauchy theory of the energy-critical Schrödinger equation in `Ḣ¹`,
with long-time perturbation, and Layer 5 the same for the cubic equation and the wave equation,
with finite speed of propagation and Lorentz transformations. Layer 6 proves the variational
estimates near `W` and `Q`. Layer 7 builds nonlinear profiles and critical elements, and Layer 8
proves that solutions below the thresholds that are compact modulo symmetries are zero. Layer 9
proves the threshold theorems and their sharpness. Layer 10 proves the interaction Morawetz
estimates and the theorems for defocusing equations, and Layer 11 lowers the regularity in the
theorem for the cubic equation in `H^s` from `s > 4/5` to `s > 5/7`.

## Conventions

- **Space and functions.** `E` is a finite-dimensional real inner product space of dimension `d`
  with Mathlib's Lebesgue measure `volume`. Functions are complex valued unless they are said to be
  real, `L^r` is `Lᵖ(E, ℂ)`, and `⟪f, g⟫ = ∫ f̄ g`. `|S^{d−1}|` is the area of the unit sphere.
- **Fourier transform.** As in NonlinearSchrodingerEquations: Mathlib's
  `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, so `Δ` has symbol `−4π²|ξ|²`, `D = √(−Δ)` has symbol `2π|ξ|`
  (DispersiveHarmonicAnalysis §1.1), and `‖∇f‖₂² = ∫ (2π|ξ|)²|𝓕f(ξ)|² dξ`.
- **Spaces.** For `d ≥ 3`, `2* = 2d/(d − 2)` (`sobolevExponent`), and `Ḣ¹` is the complex
  homogeneous space of §1.1, a Hilbert space normed by `‖∇f‖₂` and contained in `L^{2*}`.
  `H¹ = Ḣ¹ ∩ L²` has the squared norm `‖f‖₂² + ‖∇f‖₂²`. `H^s` is the Sobolev space of
  NonlinearSchrodingerEquations, with the squared norm `∫ (1 + |ξ|²)^s|𝓕f(ξ)|² dξ`
  (`sobolevNormSq`), which at `s = 1` is equivalent, not equal, to that of `H¹`. The energy space of
  the wave equation is `Ḣ¹ × L²`.
- **The equations.** `(NLS)` is `i∂ₜu + Δu = μ|u|^α u` (`powerNonlinearity`), the equation of
  NonlinearSchrodingerEquations, with `μ = 1` (defocusing) or `μ = −1` (focusing). The powers are:
  - the **energy-critical** power `α = 4/(d − 2)` with `d ∈ {3, 4, 5}` (`energyCriticalPower`), for
    which `α + 2 = 2*`;
  - the **cubic** power `α = 2` with `d = 3`;
  - in Layers 10 and 11, `d = 3` and `0 < α < 4`.

  `(NLW)` is `∂ₜ²u − Δu + μ|u|^{4/(d−2)}u = 0` with `d ∈ {3, 4, 5}`, the equation of
  SemilinearWaveEquations with `m = 0` and the critical power `p* = (d + 2)/(d − 2)`. Kenig and
  Merle write `i∂ₜu + Δu + |u|^{4/(N−2)}u = 0` and `∂ₜ²u − Δu = |u|^{4/(N−2)}u`, and Holmer and
  Roudenko write `i∂ₜu + Δu + |u|²u = 0`: all three are `μ = −1`. Colliander, Keel, Staffilani,
  Takaoka and Tao write `iuₜ + Δu = |u|²u`, which is `μ = 1`. Every source result is restated in
  these signs.
- **Functionals.** `M(f) = ‖f‖₂²` (`mass`), `D(f) = ‖∇f‖₂²` (`kineticEnergy`) and
  `E(f) = ½D(f) + μ/(α + 2)∫|f|^{α+2}` (`energy`). For the wave equation,
  `E(f, g) = ½‖g‖₂² + E(f)` with `α = 4/(d − 2)` (`waveEnergy`).
- **Ground states.** `W(x) = (1 + |x|²/(d(d − 2)))^{−(d−2)/2}` (`groundStateW`) solves
  `−ΔW = W^{(d+2)/(d−2)}` (§6.1). On `ℝ³`, `Q` is the positive radial solution of `−ΔQ + Q = Q³`
  that tends to `0` at infinity (`IsCubicGroundState`): SolitaryWavesAndBlowUp's `Q₁` at `α = 2`.
- **Norms of solutions.** For an interval `I`, the **scattering size** of a solution on `I` is:
  - for the energy-critical (NLS), `‖u‖_{S(I)} = ‖u‖_{L^{2(d+2)/(d−2)}(I × E)}`;
  - for the cubic (NLS), `‖u‖_{L⁵(I × E)}`;
  - for (NLW), `‖u‖_{X(I)} = ‖u‖_{L^{(d+2)/(d−2)}(I; L^{2(d+2)/(d−2)})}`.

  SemilinearWaveEquations measures solutions of (NLW) in `L^{2(d+1)/(d−2)}(I × E)` instead
  (`waveStrichartzExponent`); §5.3 shows that the two norms are finite together for solutions
  whose energy norm is bounded.

  In `Suggested.lean`, `spaceTimeIntegral p I u` is `∫_I∫|u|^p`, and scattering is stated through
  the profile `e^{−itΔ}u(t)` in Fourier variables (`fourierProfile`): `ScattersInH1` and
  `ScattersInSobolev` are scattering in `H¹` and in `H^s` as in NonlinearSchrodingerEquations §1.3.
- **Time.** The solutions of `Suggested.lean` live on intervals that contain `0`, in both time
  directions; those of Layers 4 and 5 may live on any interval. `(NLS)` is invariant under
  `u(t) ↦ conj u(−t)` and `(NLW)` under `u(t) ↦ u(−t)`; these carry the forward statements of the
  suppliers to negative times.
- **Constants.** `A ≲ B` means `A ≤ CB` with `C` depending only on `d` and the quantities named.
- **Citations.** Kenig–Merle 2006 and Kenig–Merle 2008 are their papers on the Schrödinger and on
  the wave equation. In a section on one of the two equations, Kenig–Merle without a year is the
  paper on that equation. Colliander et al. are Colliander, Keel, Staffilani, Takaoka and Tao.

## Layer 1: the energy spaces, symmetries and weak limits

### 1.1 The space `Ḣ¹` and the free groups

Let `d ≥ 3`. Define `Ḣ¹` as the space of `f ∈ L^{2*}` whose real and imaginary parts are images
under `TauCeti.D1p0.sobolevEmbeddingL` of elements of Tau Ceti's real space `TauCeti.D1p0` (with
`p = 2` on all of `E`), normed by `‖∇f‖₂`. Prove:
- `Ḣ¹` is a complex Hilbert space for `⟪f, g⟫_{Ḣ¹} = ∫ ⟪∇f, ∇g⟫`, the Schwartz functions are dense
  in it, and `‖f‖_{2*} ≤ C_d‖∇f‖₂`;
- **the Fourier side**: for `f ∈ Ḣ¹`, `𝓕f` is a locally integrable function and
  `‖∇f‖₂² = ∫ (2π|ξ|)²|𝓕f|²`; conversely, if `f ∈ L^{2*}` and `𝓕f` is a locally integrable function
  with `(2π|ξ|)𝓕f ∈ L²`, then `f ∈ Ḣ¹`. In particular `Ḣ¹ ∩ L² = H¹`, and on `H¹` the squared `Ḣ¹`
  norm is `kineticEnergy`;
- **the groups**: the Schrödinger group `e^{itΔ}` (`TauCeti.schrodingerPropagator`) preserves
  `‖∇f‖₂` on `H¹`, so it extends to a strongly continuous unitary group on `Ḣ¹`, the Fourier
  multiplier `e^{−4π²it|ξ|²}`. The half-wave group `e^{−itD}`, the multiplier `e^{−2πit|ξ|}`, does
  the same. The free wave `(cos tD)f + (D⁻¹sin tD)g` (`TauCeti.waveCosPropagator`,
  `TauCeti.waveSinPropagator`) is a strongly continuous group on `Ḣ¹ × L²`; `D⁻¹` maps `L²` onto
  `Ḣ¹` isometrically; and for real `f, g` the free wave is `Re e^{−itD}(f + iD⁻¹g)`.

Route: the Hilbert structure, density and the Sobolev bound are `TauCeti.D1p0.inner_def`,
`TauCeti.D1p0.denseRange_ofTestFunctionₗ` and `TauCeti.D1p0.norm_sobolevEmbeddingL_le`, applied to
both parts. The Fourier side is Plancherel for Schwartz functions and density. For `D⁻¹g`, the
function `(2π|ξ|)⁻¹𝓕g` is locally integrable because `|ξ|⁻¹` is square integrable near `0` when
`d ≥ 3`, and its inverse transform lies in `L^{2*}` by the Hardy–Littlewood–Sobolev inequality.

**Checks.**

- `W ∈ Ḣ¹` in every `d ≥ 3`, since `|∇W(x)| ≈ |x|^{1−d}` at infinity, but `W ∈ L²` only for `d ≥ 5`,
  since `W(x) ≈ |x|^{2−d}`. So in `d = 3, 4` the threshold solution `W` is not in `H¹`, and the `H¹`
  statements of `Suggested.lean` do not reach it.
- For real `f, g`: `Re e^{−itD}f = (cos tD)f` and `Re(i e^{−itD}D⁻¹g) = (D⁻¹sin tD)g`, because `D`
  maps real functions to real functions.

*Needs:* Tau Ceti's `D1p0`; PDE §8.1 and §8.3 through Tau Ceti; the Hardy–Littlewood–Sobolev
inequality (`TauCeti.exists_eLpNorm_rieszPotential_le`).

### 1.2 Inequalities on `Ḣ¹`

Prove, for `d ≥ 3`:
- **the diamagnetic inequality**: if `f ∈ Ḣ¹`, then `|f|` is in the real space `TauCeti.D1p0` and
  `|∇|f|| ≤ |∇f|` almost everywhere;
- **the radial bound**: if `f ∈ Ḣ¹` is radial, then
  `|x|^{(d−2)/2}|f(x)| ≤ ((d − 2)|S^{d−1}|)^{−1/2}‖∇f‖₂` for almost every `x`;
- **local compactness**: a bounded sequence in `Ḣ¹` has a subsequence that converges in `L²(B)` for
  every ball `B` and almost everywhere;
- **Hardy bounds**:
  - if `f` is absolutely continuous on `[0, a]` with `f(0) = 0`, then
    `∫₀^a f(ρ)²ρ⁻² dρ ≤ 4∫₀^a f′(ρ)² dρ`;
  - if `f ∈ Ḣ¹` and `R > 0`, then `∫_{|x|≥R}|f|²|x|⁻² ≤ (2/(d − 2))²∫_{|x|≥R}|∇f|²`;
  - if `w ∈ H¹₀(B₁)`, where `B₁` is the open unit ball, then
    `∫_{B₁}|w(y)|²(1 − |y|)⁻² dy ≤ C_d∫_{B₁}|∇w|²`.

Route: the diamagnetic inequality from the chain rule `TauCeti.W1p.hasWeakFDerivOn_comp` applied to
`(|f|² + ε²)^{1/2} − ε` on balls, with `ε → 0`. The radial bound for smooth compactly supported `f`
from `f(r) = −∫_r^∞ f′(s) ds` and the Cauchy–Schwarz inequality with the weight `s^{d−1}`, then by
density. Local compactness from Tau Ceti's local Rellich theorem
`TauCeti.W1p.isCompactOperator_valueL_restrictL`, since `f ∈ L²(B)` by Hölder's inequality, and a
diagonal argument over the balls `B(0, n)`. The Hardy bounds are ours, by one integration by parts:
- on `[0, a]`, `∫ f²/ρ² = [−f²/ρ]₀^a + 2∫ ff′/ρ`, where `f(ρ)²/ρ ≤ ∫₀^ρ f′² → 0` as `ρ → 0` and the
  term at `a` is `≤ 0`, then the Cauchy–Schwarz inequality;
- on the exterior, the same computation along rays in `r^{d−3} dr` for smooth compactly supported
  `f`: the boundary term at `r = R` is `−R^{d−2}|f(R)|²/(d − 2) ≤ 0`; then density and Fatou's
  lemma;
- on the ball, the first bound along each ray in `ρ = 1 − |y| ∈ [0, 1/2]`, whose Jacobian
  `(1 − ρ)^{d−1}` lies in `[2^{1−d}, 1]`, `(1 − |y|)⁻² ≤ 4` on `B_{1/2}`, the Sobolev bound of §1.1
  for `‖w‖_{L²(B_{1/2})}`, and density of `C_c^∞(B₁)`.

Kenig and Merle use the ball bound with the weight `(1 − |y|²)⁻²`, which is at most `(1 − |y|)⁻²`,
and cite Brezis–Marcus for it (Kenig–Merle 2008, Lemma 6.1 ii), pp. 46–47). The exterior bound
replaces Hardy's inequality on all of `E` wherever a weight `|x|⁻²` appears outside a ball; on balls
and annuli Hölder's inequality with `L^{2*}` suffices (Layers 7–8).

**Checks.**

- The radial bound at `f = W`, `d = 3`: `|x|^{1/2}W(x) = (r/(1 + r²/3))^{1/2}` has maximum
  `(√3/2)^{1/2} ≈ 0.93` at `r = √3`, and the right side is
  `(4π)^{−1/2}((3√3/4)π²)^{1/2} = (3√3π/16)^{1/2} ≈ 1.01`, by §6.1.
- The constant `4` is sharp: for `f = ρ^β`, `β > 1/2`, the ratio `∫f²ρ⁻²/∫f′²` is `β⁻²`,
  which tends to `4` as `β → 1/2`.
- The exterior bound cannot be replaced by an `L^{2*}` bound: on `|x| ≥ 2` the function
  `f = |x|^{−(d−2)/2}(log|x|)^{−β}` with `1/2* < β ≤ 1/2` has `∫|f|^{2*} ≍ ∫(log r)^{−2*β}dr/r < ∞`
  but `∫|f|²|x|⁻² ≍ ∫(log r)^{−2β}dr/r = ∞`; consistently `∫|∇f|² = ∞`.

*Needs:* Tau Ceti's `W1p` chain rule and local Rellich theorem; §1.1.

### 1.3 Symmetries

For `x₀ ∈ E` and `λ > 0` let `T_{x₀}f = f(· − x₀)` and `D_λf = λ^{−(d−2)/2}f(·/λ)`, and on pairs
`D_λ(f, g) = (λ^{−(d−2)/2}f(·/λ), λ^{−d/2}g(·/λ))`. Write `S(t)` for the free wave group of §1.1 on
`Ḣ¹ × L²`. Prove:
- `T_{x₀}`, `D_λ`, `f ↦ e^{iθ}f` and complex conjugation are isometries of `Ḣ¹` and of `L^{2*}`,
  and `T_{x₀}`, `D_λ` are unitary on `Ḣ¹ × L²`;
- `e^{itΔ}` commutes with `T_{x₀}` and with phases, `e^{itΔ}D_λ = D_λe^{iλ⁻²tΔ}` and
  `conj(e^{itΔ}f) = e^{−itΔ}conj f`; `S(t)` commutes with `T_{x₀}` and with conjugation,
  `S(t)D_λ = D_λS(t/λ)`, and if `S(t)(f, g) = (u(t), ∂ₜu(t))`, then
  `S(t)(f, −g) = (u(−t), −∂ₜu(−t))`;
- **for solutions** (in the senses of §4.1, §5.1 and §5.3):
  - if `u` solves the energy-critical `(NLS)` on `I`, so do `D_λu(λ⁻²t)` on `λ²I`, `T_{x₀}u(t)`,
    `e^{iθ}u(t)`, `u(t + t₀)` on `I − t₀`, and `conj u(−t)` on `−I`, with the same energy and the
    same scattering size;
  - for the cubic `(NLS)` on `ℝ³` the same holds with `λ⁻¹u(λ⁻²t, x/λ)` in place of the first
    one, which multiplies the mass by `λ` and the energy by `λ⁻¹`, and the Galilean transformation
    `u_v` of NonlinearSchrodingerEquations §2.2 preserves every norm `L^q_tL^r_x`, since
    `|u_v(t, x)| = |u(t, x − vt)|`;
  - if `u` solves `(NLW)` on `I`, so do `λ^{−(d−2)/2}u(t/λ, x/λ)` on `λI`, `T_{x₀}u(t)`,
    `u(t + t₀)`, `u(−t)` and `−u`, with the same energy and the same norm `X`.

Route: changes of variables, and the Fourier multipliers of §1.1. NonlinearSchrodingerEquations
§§2.1–2.2 proves the same for its solutions on `[0, T)`.

**Checks.**

- Scale invariance of the norms: `‖λ^{−(d−2)/2}u(λ⁻²t, λ⁻¹x)‖_{L^p_{t,x}}` with
  `p = 2(d + 2)/(d − 2)` has the factor `λ^{−(d−2)/2 + (d+2)/p} = 1`; for the wave and
  `X = L^{(d+2)/(d−2)}_tL^{2(d+2)/(d−2)}_x` the factor is
  `λ^{−(d−2)/2 + (d−2)/(d+2) + d(d−2)/(2(d+2))} = 1`.
- The cubic scaling in `d = 3`: `M(u_λ) = λM(u)`, `‖∇u_λ‖₂² = λ⁻¹‖∇u‖₂²`, `‖u_λ‖₄⁴ = λ⁻¹‖u‖₄⁴`, so
  `M·E` and `‖u‖₂‖∇u‖₂` are invariant, as the threshold of §6.4 requires.

*Needs:* §1.1; NonlinearSchrodingerEquations §§2.1–2.2.

### 1.4 Frames and orthogonality

A **frame** is a sequence `γ_n = (λ_n, t_n, x_n) ∈ (0, ∞) × ℝ × E`. It acts on data and on
space-time functions in three ways:
- **Schrödinger frames**: `G_n = T_{x_n}D_{λ_n}e^{it_nΔ}` on `Ḣ¹`, and
  `(G_nV)(t, x) = λ_n^{−(d−2)/2}V(λ_n⁻²t + t_n, λ_n⁻¹(x − x_n))`, so that
  `e^{itΔ}G_nφ = (G_n e^{i·Δ}φ)(t)`. Two frames are **orthogonal** when
  `λ_n/λ′_n + λ′_n/λ_n + |x_n − x′_n|²/(λ_nλ′_n) + |t_nλ_n² − t′_nλ′_n²|/(λ_nλ′_n) → ∞`;
- **wave frames**: `G_n = T_{x_n}D_{λ_n}S(−t_n/λ_n)` on `Ḣ¹ × L²`, and
  `(G_nV)(t, x) = λ_n^{−(d−2)/2}V(λ_n⁻¹(t − t_n), λ_n⁻¹(x − x_n))`; orthogonal when
  `λ_n/λ′_n + λ′_n/λ_n + (|t_n − t′_n| + |x_n − x′_n|)/λ_n → ∞`;
- **translation frames** (`λ_n = 1`, `d = 3`): `G_n = T_{x_n}e^{−it_nΔ}` on `H¹`, and
  `(G_nV)(t, x) = V(t − t_n, x − x_n)`; orthogonal when `|t_n − t′_n| + |x_n − x′_n| → ∞`.

The same formulas with the weight `λ_n^{−a}` in place of `λ_n^{−(d−2)/2}` define actions `G_n^{(a)}`
on space-time functions; `G_n^{(a)}` is an isometry of `L^q_tL^r_x` when `a = 2/q + d/r` for
Schrödinger frames and `a = 1/q + d/r` for wave frames. Prove, for each of the three kinds:
- **dichotomy**: two frames are orthogonal exactly when `G′_n⁻¹G_n → 0` in the weak operator
  topology; otherwise a subsequence of `G′_n⁻¹G_n` converges in the strong operator topology to an
  operator `T_yD_μe^{isΔ}`, `T_yD_μS(s)` or `T_ye^{−isΔ}` of the same kind;
- **Pythagorean expansion**: if `γ¹, …, γ^J` are pairwise orthogonal and `(G^j_n)⁻¹w_n ⇀ 0` for
  every `j`, then `‖Σ_{j≤J}G^j_nφ^j + w_n‖² = Σ_j‖φ^j‖² + ‖w_n‖² + o(1)` in `Ḣ¹`, `Ḣ¹ × L²` or
  `L²` and `Ḣ¹`, respectively;
- **decoupling of Lebesgue norms**: for pairwise orthogonal Schrödinger frames,
  `‖Σ_{j≤J}G^j_nφ^j‖_{2*}^{2*} − Σ_j‖G^j_nφ^j‖_{2*}^{2*} → 0`, and `‖G_nφ‖_{2*} → 0` when
  `|t_n| → ∞`; the same for wave frames, with the first component, when `|t_n|/λ_n → ∞`, and for
  translation frames in `L⁴(ℝ³)`;
- **products vanish**: if two frames are orthogonal, `q, r, q₁, r₁, q₂, r₂ ∈ [1, ∞)`,
  `1/q = 1/q₁ + 1/q₂`, `1/r = 1/r₁ + 1/r₂`, `V ∈ L^{q₁}_tL^{r₁}_x` and `W ∈ L^{q₂}_tL^{r₂}_x`,
  then `‖(G_nV)(G′_nW)‖_{L^q_tL^r_x} → 0`, each factor carrying the action that is an isometry of
  its own space;
- **decoupling of space-time norms**: for pairwise orthogonal frames and `V^j ∈ L^p_{t,x}`,
  `1 ≤ p < ∞`, `‖Σ_{j≤J}G^j_nV^j‖_{L^p}^p → Σ_j‖V^j‖_{L^p}^p`; for `L^q_tL^r_x` with `q ≠ r`,
  `limsup_n‖Σ_{j≤J}G^j_nV^j‖^m_{L^qL^r} ≤ Σ_j‖V^j‖^m_{L^qL^r}` with `m = min(q, r)`.

Route: ours for the dichotomy: along a subsequence either the scale ratio tends to `0` or `∞`, or it
converges in `(0, ∞)` and then the rescaled time or space shift diverges or converges; test on
compactly supported data and use the dispersive decay `‖e^{itΔ}φ‖_∞ ≲ |t|^{−d/2}‖φ‖₁` of PDE §8.1,
and for the wave its analogue for frequency-localized data (PDE §8.3). The expansions and
decouplings follow from the dichotomy and density of continuous compactly supported functions, with
the elementary inequality `||Σ_{j≤J}a_j|^p − Σ_j|a_j|^p| ≤ C_{J,p}Σ_{j≠k}|a_j||a_k|^{p−1}` (Bulut,
Lemma 3.6, p. 7, for `p ≥ 2`; for `1 ≤ p < 2` it follows from
`||a + b|^p − |a|^p − |b|^p| ≤ |b|^p + p(|a| + |b|)^{p−1}|b|` for `|b| ≤ |a|`, and at `p = 1` the
cross terms are bounded by `∫min(|G^j_nV^j|, |G^k_nV^k|) → 0`) and the products. Sources:
Killip–Visan, (4.13)–(4.15), p. 35, and (4.64)–(4.65), p. 51; Keraani, Definition 1.5, p. 356, and
Lemma 2.7, pp. 372–374; Bahouri–Gérard, (1.18), p. 134, and Lemma 4.1, p. 161; Bulut, (1.4), p. 2,
Lemma 3.7, pp. 7–8, and Lemma 3.11, pp. 20–23; Duyckaerts–Holmer–Roudenko, (2.1), p. 4, and Lemma
2.3, pp. 6–8. Keraani's (2.92) and Bulut's Lemma 3.7 treat frames of equal scales only, and
Keraani's (2.93) inverts the rate: it is `O(λ^{−5/2})` for the ratio of scales `λ → ∞`; the route
above covers both.

**Checks.**

- At equal scales the Schrödinger condition is `|x_n − x′_n|/λ_n + |t_n − t′_n| → ∞`, which is
  `G′_n⁻¹G_n = T_{(x_n−x′_n)/λ_n}e^{i(t_n−t′_n)Δ} ⇀ 0`.
- The weight of a gradient: for a Schrödinger frame, `∇(G_nV) = G_n^{(d/2)}(∇V)`, and
  `d/2 = 2/q + d/r` at `q = r = 2(d + 2)/d`, so `‖∇G_nV‖_{L^{2(d+2)/d}} = ‖∇V‖_{L^{2(d+2)/d}}`; the
  solution weight `(d − 2)/2` is the isometry weight of `L^{2(d+2)/(d−2)}_{t,x}`.
- Time shifts decouple through dispersion: for `λ_n = λ′_n = 1`, `x_n = x′_n` and
  `t′_n − t_n → ∞`, the frames are orthogonal, and the static `L^{2*}` decoupling holds because
  `‖e^{it_nΔ}φ‖_{2*}` or `‖e^{it′_nΔ}ψ‖_{2*}` tends to `0` along a subsequence, not because supports
  separate.

*Needs:* §1.1, §1.3; PDE §8.1 and §8.3.

### 1.5 Compactness modulo symmetries

A curve `u : I → Ḣ¹` is **compact modulo symmetries**, with frequency scale `N : I → (0, ∞)` and
center `x : I → E`, when `{D_{N(t)}T_{−x(t)}u(t) : t ∈ I}` is precompact in `Ḣ¹`, that is
`N(t)^{−(d−2)/2}u(t, x(t) + ·/N(t))` stays in a compact set. For pairs `(u, ∂ₜu)` the same with
the pair action of `D_λ` in `Ḣ¹ × L²`, and for curves in `H¹(ℝ³)` with `N ≡ 1`. Prove:
- **the criterion**: a bounded set `K ⊆ Ḣ¹` is precompact exactly when for every `ε > 0` there is
  `R` with `∫_{|x|≥R}|∇f|² + ∫_{|ξ|≥R}(2π|ξ|)²|𝓕f|² ≤ ε` for all `f ∈ K`; the same in `L²` with
  `f` in place of `∇f`;
- **tails**: if `u` is compact modulo symmetries, then for every `ε > 0` there is `R(ε)` such that
  for all `t ∈ I`,
  `∫_{|x−x(t)|≥R(ε)/N(t)}(|∇u|² + |u|^{2*} + |u|²|x − x(t)|⁻²) ≤ ε` and
  `∫_{|ξ|≥R(ε)N(t)}|ξ|²|𝓕u(t)|² ≤ ε`, with `|∂ₜu|²` added for pairs, and `|u|² + |u|⁴` for curves
  in `H¹(ℝ³)`;
- **parameters from sequences**: if `K ⊆ Ḣ¹` has `inf_{f∈K}‖∇f‖₂ > 0` and every sequence in `K` has
  a subsequence `f_n` with `D_{N_n}T_{−x_n}f_n` convergent for some `N_n > 0` and `x_n ∈ E`, then
  there are `N : K → (0, ∞)` and `x : K → E` with `{D_{N(f)}T_{−x(f)}f : f ∈ K}` precompact. If
  every `f ∈ K` is radial and the `x_n` can be taken `0`, so can `x(f)`. The same holds for pairs,
  with `|∇f|² + |g|²` in place of `|∇f|²`, and for `K ⊆ H¹(ℝ³)` with `N_n = N(f) = 1` and
  `|f|² + |∇f|²`;
- **continuous parameters**: let `u` be a continuous curve on `I` in `Ḣ¹`, in `Ḣ¹ × L²` or in
  `H¹(ℝ³)`, compact modulo symmetries with some `N` and `x` (`N ≡ 1` in `H¹(ℝ³)`), whose norms are
  bounded below by a positive constant. Then `u` is compact modulo symmetries with continuous `N₁`
  and `x₁` such that `N₁/N` is bounded above and below, `inf N₁ ≥ inf N`, `N₁ ≡ 1` in `H¹(ℝ³)`, and
  `x₁ ≡ 0` if `x ≡ 0`.

Route: the criterion from Plancherel, cutoffs in `x` and `ξ`, and total boundedness of a bounded set
of smooth functions supported in a fixed ball with bounded derivatives (Arzelà–Ascoli). The tails
from the criterion applied to `K`, Sobolev's inequality for `|u|^{2*}` and the exterior Hardy bound
of §1.2 for the weight. Parameters, own route: with `c = ½inf_K‖∇f‖₂²`, let `1/N(f)` be the infimum
of the radii `r` with `sup_y∫_{B(y,r)}|∇f|² ≥ c`, which is positive by the absolute continuity of
the integral, and pick `x(f)` with `∫_{B(x(f),2/N(f))}|∇f|² ≥ c/2`; for radial `f` use balls
centered at `0`. If `g_n = D_{N_n}T_{−x_n}f_n → φ`, the functions `r ↦ sup_y∫_{B(y,r)}|∇g_n|²`
converge uniformly, which keeps `N(f_n)/N_n` in a compact subset of `(0, ∞)` and `N_n|x(f_n) − x_n|`
bounded, and `D_{N(f_n)}T_{−x(f_n)}f_n` is `g_n` acted on by operators `D_aT_{−b}` with `a, b` in a
compact set. In `H¹(ℝ³)` the radius is fixed instead: with `c = ½inf_K(‖f‖₂² + ‖∇f‖₂²)`, the
hypothesis gives one `r₀` with `sup_y∫_{B(y,r₀)}(|f|² + |∇f|²) ≥ c` for all `f ∈ K`, and `x(f)` is
chosen as before. Continuous parameters, own route: let `K` be the closure of the renormalized set,
`m > 0` the infimum of the norms on `K`, and `G` the group of the operators `D_aT_b` (translations
alone in `H¹(ℝ³)`), which act by isometries and continuously. If `g_n ∈ G`, `k_n ∈ K`, `‖e_n‖ ≤ m/2`
and `g_n(k_n + e_n) ∈ K`, the parameters of `g_n` stay in a compact set: otherwise `g_nk_n ⇀ 0`
along a subsequence (§1.4), and a limit point of `g_n(k_n + e_n)` in `K` would have norm at most
`m/2`. Pick nodes `s_k` in `I`, finitely many in each compact subinterval, with
`‖u(s) − u(s_k)‖ ≤ m/2` between consecutive nodes; there `D_{N(s_k)}T_{−x(s_k)}u(s)` lies within
`m/2` of `K`. Keep `N` and `x` at the nodes and interpolate `log N` and `x` linearly between them:
the operators relating the new parameters to the old ones lie in a compact subset of `G`, which maps
`K` into a compact set. Kenig–Merle 2006, Remark 5.4 (pp. 17–18), Kenig–Merle 2008, Lemma 4.6
(p. 20) and Remark 5.2 (p. 39), and Kenig's CBMS lectures, Remark 3.1 (p. 31), sketch a variant
with piecewise constant parameters that are then smoothed; Remark 5.2 also keeps a lower bound on
the scale. Duyckaerts–Holmer–Roudenko, Appendix A, Lemmas A.1–A.3 (pp. 17–19), construct
continuous centers in `H¹(ℝ³)`. Their (A.5) quantifies over all lifts and is then false (far
translates of any `φ ≠ 0` have small `H¹(B(0, 1))` norm); it must quantify over the chosen lifts,
as its proof uses it. Kenig and Merle use the tails as (5.10) of their 2006 paper, p. 20, and
(4.10) and (5.3) of their 2008 paper, pp. 28 and 40; Holmer–Roudenko as Lemma 5.6, p. 29, and
Duyckaerts–Holmer–Roudenko as Corollary 3.3, pp. 9–10.

**Checks.**

- Both conditions are needed. For `φ ≠ 0`, `D_nφ` and `D_{1/n}φ` tend to `0` weakly with constant
  norm, so neither sequence is precompact. The first spreads out,
  `∫_{|x|≥R}|∇D_nφ|² → ‖∇φ‖₂²`, while its frequency tails tend to `0`; the second concentrates at
  `0`, `∫_{|ξ|≥R}(2π|ξ|)²|𝓕D_{1/n}φ|² → ‖∇φ‖₂²`, while its spatial tails tend to `0`.
- If `u(t) = T_{x(t)}D_{1/N(t)}φ`, then `D_{N(t)}T_{−x(t)}u(t) = φ`, and the tail
  `∫_{|x−x(t)|≥R/N(t)}|∇u(t)|² = ∫_{|y|≥R}|∇φ|²` does not depend on `t`.

*Needs:* §§1.1–1.4.

### Examples

The acceptance examples of this layer are the radial bound at `W`, the sharpness of the
one-dimensional Hardy constant, the logarithmic counterexample to an `L^{2*}` exterior bound, the
scale invariance of the scattering norms, and the frames at equal scales.

### Dependencies

Tau Ceti's `D1p0`, `W1p` and local Rellich theorem; PDE §8.1 and §8.3 through Tau Ceti;
NonlinearSchrodingerEquations §§2.1–2.2; the Hardy–Littlewood–Sobolev inequality.
## Layer 2: refined Sobolev inequalities and the extraction of profiles

### 2.1 The Besov norm and the refined Sobolev inequality

Let `Ṗ_j`, `j ∈ ℤ`, be the homogeneous Littlewood–Paley blocks of PDE §7.1: the Fourier
multipliers `ψ(2^{−j}ξ)`, where `ψ(ξ) = χ(ξ/2) − χ(ξ)` is supported in `1 ≤ |ξ| ≤ 4`. For
`f ∈ L^{2*}` the block `Ṗ_jf = K_j ∗ f`, with `K = 𝓕⁻¹ψ` and `K_j = 2^{jd}K(2^j·)`, is a bounded
smooth function. For `f ∈ Ḣ¹` put

    ‖f‖_Ḃ = sup_{j∈ℤ} 2^{−j(d−2)/2}‖Ṗ_jf‖_∞,

the norm of `Ḃ^{−(d−2)/2}_{∞,∞}` of PDE §7.2. Prove, for `d ≥ 3` and `f ∈ Ḣ¹`:
- **comparisons**: `‖f‖_Ḃ ≤ C_d‖f‖_{2*}` and `‖f‖_Ḃ ≤ C_d sup_j‖∇Ṗ_jf‖₂`; the norm is invariant
  under translations and phases, and `‖D_{2^k}f‖_Ḃ = ‖f‖_Ḃ` for `k ∈ ℤ`;
- **the refined Sobolev inequality**: `‖f‖_{2*} ≤ C_d‖∇f‖₂^{(d−2)/d}‖f‖_Ḃ^{2/d}`;
- **an inhomogeneous version on `ℝ³`**: if `f ∈ H¹(ℝ³)`, `‖f‖_{H¹} ≤ A` and `‖f‖₄ ≥ ε > 0`, then
  there are `j ∈ ℤ` and `x₀ ∈ ℝ³` with `|j| ≤ C(1 + log(A/ε))` and
  `|Ṗ_jf(x₀)| ≥ cε²A⁻¹(1 + log(A/ε))⁻¹`.

Route: the comparisons are Young's inequality with `‖K_j‖_{(2*)′} = 2^{j(d−2)/2}‖K‖_{(2*)′}`,
Bernstein's inequalities of PDE §7.1 (`‖Ṗ_jf‖_∞ ≲ 2^{jd/2}‖Ṗ_jf‖₂` and
`‖Ṗ_jf‖₂ ≤ (2π2^j)⁻¹‖∇Ṗ_jf‖₂`), and the block shift `Ṗ_kD_{2^j} = D_{2^j}Ṗ_{k+j}`. The refined
inequality is Gérard–Meyer–Oru, Théorème 2 ((4.1), p. IV-6), with `p = 2`, `q = 2*`,
`α = (d − 2)/2` and `s = α(q/p − 1) = 1`. Its proof (p. IV-7) is a pointwise inequality: by
Lemme 4 ((3.3), p. IV-4), `Σ_j a_j2^{jα} ≤ C(α)(Σ_j a_j2^{jαθ})^{1/θ}` for `a_j ∈ [0, 1]`, `α > 0`
and `θ ≥ 1`. Apply it at each point `x` to `a_j = 2^{−j(d−2)}|Ṗ_jf(x)|²/‖f‖_Ḃ²`, with exponent
`d − 2` and `θ = d/(d − 2)`; this gives

    (Σ_j|Ṗ_jf(x)|²)^{d/(d−2)} ≤ C‖f‖_Ḃ^{4/(d−2)} Σ_j 2^{2j}|Ṗ_jf(x)|².

Integrate in `x`, and use the square-function bound `‖f‖_{2*} ≲ ‖(Σ_j|Ṗ_jf|²)^{1/2}‖_{2*}`
(DispersiveHarmonicAnalysis §1.2 at `s = 0`, whose `P_N` is `Ṗ_j` with `N = 2^{j+1}`, and density
in `L^{2*}`) and Plancherel, `Σ_j 2^{2j}‖Ṗ_jf‖₂² ≤ ‖∇f‖₂²`. For the version on `ℝ³`, split `f` into
the blocks with `|j| < j₁` and the rest, with `2^{j₁} = (CA/ε)⁴`:
- the high frequencies: `‖g‖₄ ≤ ‖g‖₂^{1/4}‖g‖₆^{3/4} ≤ C2^{−j₁/4}A`, by Hölder's and Sobolev's
  inequalities and `‖g‖₂ ≤ (2π2^{j₁})⁻¹‖∇g‖₂`;
- the low frequencies: `‖g‖₄ ≤ C2^{−3j₁/4}A`, by Bernstein's inequality from `L²` to `L⁴`;
- the middle part `g` then has `‖g‖₄ ≥ ε/2`, so `‖g‖_∞ ≥ ε²/(4A)` by `‖g‖₄² ≤ ‖g‖₂‖g‖_∞`, and one
  of its `2j₁` blocks has a sup norm at least `ε²/(8Aj₁)`.

Other forms of the refined inequality:
- Gérard–Meyer–Oru, Théorème 1 ((1.2), p. IV-1), is the case `d = 3`.
- Gérard, Proposition 3.1 ((3.2), p. 224), Bahouri–Gérard, Lemma 3.5 (p. 148), and Bulut,
  Lemma 3.1 ((3.2), p. 6, proved in Appendix A, pp. 26–27), prove the weaker form with
  `sup_j‖∇Ṗ_jf‖₂` in place of `‖f‖_Ḃ`; it follows from the one here by the second comparison.
  Bulut's (5.2), p. 27, has `A^{1/2}` where `A^{(d−2)/2}` is meant.
- Killip–Visan, Proposition 4.8 ((4.16), pp. 36–37), is the intermediate form with
  `sup_N‖P_Nf‖_{2*}`; for `d = 3` its proof omits a factor `1 + log₂(N/K)`, which Schur's test still
  absorbs.

Holmer–Roudenko (Lemma 5.2, p. 19) and Duyckaerts–Holmer–Roudenko (Lemma 2.1, pp. 4–6) locate the
profiles of the cubic equation by a frequency cutoff near a maximum point instead of the version
on `ℝ³`; Holmer–Roudenko's cutoff needs `|χ̂| ≤ 1`, which is not stated.

**Checks.**

- The exponents: `s = α(q/p − 1) = ((d − 2)/2)(d/(d − 2) − 1) = 1`, and the degrees
  `(d − 2)/d + 2/d = 1` match; all three norms are invariant under `D_{2^k}`, translations and
  phases.
- The power `2/d` cannot be raised. Let `𝓕φ` be supported in `2 ≤ |ξ| ≤ 4`, so that only `Ṗ_0`
  and `Ṗ_1` see `φ`, and `f_n = n^{−1/2}Σ_{1≤k≤n}D_{2^{−mk}}φ` with `m ≥ 2`. Then
  `‖∇f_n‖₂ = ‖∇φ‖₂` and `‖f_n‖_Ḃ = n^{−1/2}‖φ‖_Ḃ` exactly, while as `m → ∞` the decoupling of
  §1.4 gives `‖f_n‖_{2*} → n^{−1/2 + 1/2*}‖φ‖_{2*} = n^{−1/d}‖φ‖_{2*}`, which is the size the right
  side allows.
- The band on `ℝ³`: for `λ ≤ 1`, `‖D_λφ‖₄ = λ^{1/4}‖φ‖₄` and the frequencies of `D_λφ` are of
  size `λ⁻¹`; so `‖f‖₄ ≥ ε` with `‖f‖_{H¹} ≤ A` confines a bubble to frequencies `≲ (A/ε)⁴`, the
  size of `2^{j₁}`.

*Needs:* §1.1, §1.3, §1.4; PDE §7.1 and §7.2 (the blocks, Bernstein's inequalities and the Besov
norm, whose independence of the cutoff compares the blocks here with those of Gérard, Meyer and
Oru); DispersiveHarmonicAnalysis §1.2.

### 2.2 The inverse Sobolev inequality and Gérard's decomposition

A **static frame** is a Schrödinger frame of §1.4 with `t_n ≡ 0`; it acts by `G_n = T_{x_n}D_{λ_n}`.
Prove, for `d ≥ 3`:
- **the inverse Sobolev inequality**: if `‖∇f‖₂ ≤ A` and `‖f‖_{2*} ≥ ε > 0`, then there are
  `j ∈ ℤ` and `x₀ ∈ E` with `2^{−j(d−2)/2}|Ṗ_jf(x₀)| ≥ c_dA(ε/A)^{d/2}`;
- **extraction of a profile**: if `‖∇f_n‖₂ ≤ A` and `‖f_n‖_{2*} ≥ ε > 0` for all `n`, then after
  passing to a subsequence there are `N_n ∈ 2^ℤ` and `x_n ∈ E` with `D_{N_n}T_{−x_n}f_n ⇀ φ` weakly
  in `Ḣ¹`, where `‖∇φ‖₂ ≥ c_dA(ε/A)^{d/2}` and `‖φ‖_{2*} ≥ c_dA(ε/A)^{d/2}`; if every `f_n` is
  radial, one can take `x_n = 0`, and then `φ` is radial;
- **Gérard's decomposition**: every bounded sequence `(f_n)` in `Ḣ¹` has a subsequence with the
  following structure. There are `J* ∈ {0, 1, 2, …} ∪ {∞}`, nonzero profiles `φ^j ∈ Ḣ¹` and
  pairwise orthogonal static frames `G^j_n = T_{x^j_n}D_{λ^j_n}` (`1 ≤ j ≤ J*`, `j` finite) such
  that for every finite `J ≤ J*`:
  - `f_n = Σ_{j≤J}G^j_nφ^j + r^J_n`, and `(G^j_n)⁻¹r^J_n ⇀ 0` in `Ḣ¹` for every `j ≤ J`;
  - `‖∇f_n‖₂² − Σ_{j≤J}‖∇φ^j‖₂² − ‖∇r^J_n‖₂² → 0`;
  - `lim_{J→J*} limsup_n ‖r^J_n‖_{2*} = 0`, and
    `lim_{J→J*} limsup_n |‖f_n‖_{2*}^{2*} − Σ_{j≤J}‖φ^j‖_{2*}^{2*}| = 0`, where for finite `J*` the
    limit in `J` means the value at `J = J*`.

Route: the inverse inequality is §2.1 solved for `‖f‖_Ḃ`, which is at least
`C_d^{−d/2}ε^{d/2}A^{−(d−2)/2} = C_d^{−d/2}A(ε/A)^{d/2}`; take a block at which the supremum is
almost attained and a point at which the block almost attains its sup norm. For the extraction, put
`N_n = 2^{j_n}` and `g_n = D_{N_n}T_{−x_n}f_n`. Then `Ṗ_0g_n(0) = N_n^{−(d−2)/2}Ṗ_{j_n}f_n(x_n)` is
the pairing of `g_n` with `K(−·)`, which is continuous on `Ḣ¹` (since `∫|ψ(ξ)|²|ξ|⁻² dξ < ∞`) and
on `L^{2*}`. So a weak limit `φ` of `g_n` has `|Ṗ_0φ(0)| ≥ cA(ε/A)^{d/2}`, and this bounds
`‖∇φ‖₂` and `‖φ‖_{2*}` from below. In the radial case:
- the radial bound of §1.2 applied to `Ṗ_jf_n` gives
  `2^{−j(d−2)/2}|Ṗ_jf_n(x)| ≤ C_dA(2^j|x|)^{−(d−2)/2}`, so `N_n|x_n|` stays bounded;
- along a subsequence `N_nx_n → y`, and then `D_{N_n}f_n ⇀ φ` with `|Ṗ_0φ(y)| ≥ cA(ε/A)^{d/2}`.

The decomposition is built by exhaustion: apply the extraction to `r^J_n` while
`ε_J = limsup_n‖r^J_n‖_{2*}` is positive.
- The new frame is orthogonal to the earlier ones. Otherwise, by the dichotomy of §1.4,
  `(G^j_n)⁻¹G^{J+1}_n` would converge strongly along a subsequence to an isometry, and
  `(G^{J+1}_n)⁻¹r^J_n` would converge weakly to `0` instead of to `φ^{J+1} ≠ 0`.
- The expansion of `‖∇·‖₂²` is the Pythagorean expansion of §1.4.
- `Σ_j‖∇φ^j‖₂² ≤ A²` and `‖∇φ^{J+1}‖₂² ≥ cA²(ε_J/A)^d` force `ε_J → 0`.
- The expansion of `‖·‖_{2*}^{2*}` follows from the decoupling of §1.4 and `ε_J → 0`.

Sources: Killip–Visan, Proposition 4.9 ((4.17)–(4.21), pp. 37–38) and Theorem 4.7 ((4.10)–(4.15),
p. 35, proved on p. 39), and Gérard, Theorem 1.1 ((1.5)–(1.6), p. 214), the case `s = 1`. Gérard's
orthogonality ((1.4), p. 214: equal scales, or scales whose ratio tends to `0` or `∞`) agrees with
§1.4 along subsequences. Killip and Visan reach only `‖∇φ‖₂² ≳ A²(ε/A)^{d²/2}` ((4.19)), because
they go through their (4.16). Their proof of Theorem 4.7 derives (4.15) from (4.20), which is the
decrease of the `L^{2*}` norm; (4.18) and (4.14) are meant.

**Checks.**

- The bound on the profile: from `ε ≤ C_dA^{(d−2)/d}‖f‖_Ḃ^{2/d}` one gets
  `‖f‖_Ḃ ≥ C_d^{−d/2}A(ε/A)^{d/2}`, so `‖∇φ‖₂² ≳ A²(ε/A)^d`, which is stronger than Killip–Visan's
  `(ε/A)^{d²/2}` because `ε ≤ C_dA` and `d < d²/2`.
- A single bubble at a moving scale: for `f_n = D_{2^{−n}}φ`, `f_n ⇀ 0` while
  `‖f_n‖_{2*} = ‖φ‖_{2*}`; the profile appears only after rescaling, here with `N_n ≈ 2^n`.
- `J* = 0` exactly when `‖f_n‖_{2*} → 0` along the subsequence.

*Needs:* §1.2 (the radial bound), §1.4, §2.1.

### 2.3 Extraction along the free groups

Consider the three settings:
- `U(t) = e^{itΔ}` on `Ḣ¹`, `d ≥ 3`, with the Schrödinger frames of §1.4, and `‖·‖_{2*}`;
- `U(t) = e^{−itD}` on `Ḣ¹`, `d ≥ 3`, with the wave frames of §1.4 transported by the identification
  `(f, g) ↦ f + iD⁻¹g` of §1.1, that is `G_n = T_{x_n}D_{λ_n}e^{i(t_n/λ_n)D}`, and `‖·‖_{2*}`;
- `U(t) = e^{itΔ}` on `H¹(ℝ³)`, with the translation frames of §1.4, and `‖·‖₄`.

Prove: every sequence `(f_n)` bounded in the space of the setting has a subsequence with the
following structure. There are `J* ∈ {0, 1, 2, …} ∪ {∞}`, nonzero profiles `φ^j` and pairwise
orthogonal frames `G^j_n` of the setting such that for every finite `J ≤ J*`:
- `f_n = Σ_{j≤J}G^j_nφ^j + w^J_n`, and `(G^j_n)⁻¹w^J_n ⇀ 0` for every `j ≤ J`;
- the Pythagorean expansion of §1.4 holds for `f_n`, the profiles and `w^J_n` (on `H¹(ℝ³)` for the
  `L²` and the `Ḣ¹` norms separately);
- `lim_{J→J*} limsup_n sup_{t∈ℝ}‖U(t)w^J_n‖ = 0`, in the norm of the setting;
- the times are normalized: for each `j`, either `t^j_n ≡ 0` or `t^j_n → ∞` or `t^j_n → −∞`, where
  `t^j_n` is the time of the frame in the first and third settings and `t^j_n/λ^j_n` in the
  second;
- in the first setting, if every `f_n` is radial, then `x^j_n ≡ 0` and every `φ^j` and `w^J_n` is
  radial.

Route: exhaustion as in §2.2. If `ε = limsup_n sup_t‖U(t)f_n‖` is positive, pass to a subsequence
and pick `t_n` with `‖U(t_n)f_n‖ ≥ ε/2`. Then apply to `U(t_n)f_n` the extraction of §2.2, or in
the third setting the version of §2.1 on `ℝ³`:
- in the third setting, `T_{−x_n}U(t_n)f_n ⇀ φ` with `|Ṗ_jφ(0)| ≥ cε²A⁻¹(1 + log(A/ε))⁻¹` for one
  `j` (there are finitely many candidates), and `‖K_j‖₂ = 2^{3j/2}‖K‖₂` bounds `‖φ‖₂` from below;
- the operator `U(−t_n)T_{x_n}D_{1/N_n}` (without `D_{1/N_n}` in the third setting) is a frame of
  the setting by §1.3: it equals `T_{x_n}D_{1/N_n}e^{−iN_n²t_nΔ}` for the Schrödinger group and
  `T_{x_n}D_{1/N_n}e^{iN_nt_nD}` for the half-wave group, so its scale is `N_n⁻¹`.

Orthogonality, the expansions and the decay of the remainders follow as in §2.2. A time that
converges along a subsequence, to `τ` say, is set to `0`: replace `φ^j` by `U(τ)φ^j` and move the
difference, which tends to `0` in norm by strong continuity, into `w^J_n`. The radial case follows
from §2.2, since `U(t)` commutes with rotations.

The sources reach these decompositions by other routes, and only for the scattering norms:
- Keraani, Theorem 1.6 (pp. 356–357), for `e^{itΔ/2}` on `ℝ³`, with the remainder small in every
  `Ḣ¹`-admissible norm, including `L^∞L⁶` ((2.18)–(2.20), p. 363);
- Killip–Visan, Theorem 4.27 ((4.61)–(4.65), pp. 50–51), whose proof is an exercise from
  Theorem 4.26 and rests on the bilinear restriction estimate (Theorem 4.20, p. 44);
- Bahouri–Gérard, Main Theorem ((1.23)–(1.25), pp. 135–136), for the wave on `ℝ³` under their
  compactness at infinity (1.6); their Remark III.5 (p. 159) claims the general case without
  proof;
- Bulut, Theorem 1.1 ((1.4)–(1.9), pp. 2–3), for the wave in every `d ≥ 3`;
- Holmer–Roudenko, Lemma 5.2 ((5.1)–(5.3), pp. 17–21), for radial data in `H¹(ℝ³)`, and
  Duyckaerts–Holmer–Roudenko, Lemma 2.1 ((2.1)–(2.3), pp. 4–6), for all data in `H¹(ℝ³)`.

Keraani, Bahouri–Gérard and Bulut split the scales by Gérard's decomposition of `L²` sequences into
oscillating and singular parts (Gérard, Theorem 2.9, p. 222); Holmer–Roudenko and
Duyckaerts–Holmer–Roudenko locate maxima after a frequency cutoff. The route here applies §2.1 at
a single time instead, and needs neither a refined Strichartz estimate nor bilinear restriction.

**Checks.**

- A dispersing profile: for `f_n = e^{−is_nΔ}φ` with `s_n → ∞`, `‖f_n‖_{2*} → 0` by §1.4, so the
  static decomposition of §2.2 has `J* = 0`, while `sup_t‖e^{itΔ}f_n‖_{2*} ≥ ‖φ‖_{2*}`, and the
  extraction here finds a nonzero profile whose frame times tend to `−∞`.
- The frames produced: for the Schrödinger group the scale is `N_n⁻¹` and the time `−N_n²t_n`; for
  the half-wave group the scale is `N_n⁻¹` and the time `t_n`, since
  `e^{iN_nt_nD} = e^{i(t_n/λ_n)D}` at `λ_n = N_n⁻¹`.

*Needs:* §1.1, §1.3, §1.4, §2.1, §2.2.

### Examples

The acceptance examples of this layer are the exponents of Gérard–Meyer–Oru's inequality at
`d = 3, 4, 5`, the family showing that the power `2/d` is optimal, the comparison of the profile
bound with Killip–Visan's, and the dispersing profile that the static decomposition misses.

### Dependencies

Layer 1; PDE §7.1 and §7.2; DispersiveHarmonicAnalysis §1.2.
## Layer 3: linear profile decompositions

The decompositions of §2.3 are restated here with the norms in which the free evolutions of the
remainders become small, and with the expansions of the energies. Layer 7 consumes them in this
form.

### 3.1 The Schrödinger group on `Ḣ¹`

Let `d ∈ {3, 4, 5}`. For `f ∈ Ḣ¹` and for the decomposition of §2.3 in the first setting, prove:
- **the Strichartz bound**: `‖e^{itΔ}f‖_{S(ℝ)} ≤ C_d‖∇f‖₂`;
- **small remainders**: `lim_{J→J*} limsup_n ‖e^{itΔ}w^J_n‖_{S(ℝ)} = 0`;
- **expansion of the energy**: for `μ = ±1` and `α = 4/(d − 2)`,
  `lim_{J→J*} limsup_n |E(f_n) − Σ_{j≤J}E(G^j_nφ^j) − E(w^J_n)| = 0`. Moreover
  `E(G^j_nφ^j) = E(φ^j)` when `t^j_n ≡ 0`, and `E(G^j_nφ^j) → ½D(φ^j)` when `t^j_n → ±∞`.

Route: the Strichartz bound is Sobolev's inequality in `x` and the Strichartz estimate of PDE §8.2
for `∇f` at the admissible pair `(2(d + 2)/(d − 2), 2d(d + 2)/(d² + 4))`. For the remainders, use
Hölder's inequality

    ‖v‖_{S(ℝ)} ≤ ‖v‖_{L^∞L^{2*}}^{1/2} ‖v‖_{L^qL^r}^{1/2},
    q = (d + 2)/(d − 2),  r = 2d(d + 2)/(d − 2)²,

where `‖e^{itΔ}f‖_{L^qL^r} ≤ C‖∇e^{itΔ}f‖_{L^qL^{r̃}} ≤ C‖∇f‖₂`: Sobolev's inequality with
`1/r = 1/r̃ − 1/d`, then the Strichartz estimate at the admissible pair `(q, r̃)`. Here
`r̃ = 2d(d + 2)/(d² − 2d + 8)`, so `(q, r̃)` is `(5, 30/11)`, `(3, 3)` and `(7/3, 70/23)` for
`d = 3, 4, 5`. The first factor tends to `0` by §2.3. For the energy:
- the kinetic part is the Pythagorean expansion;
- for the potential part, use `‖w^J_n‖_{2*} ≤ sup_t‖e^{itΔ}w^J_n‖_{2*}`, the decoupling of §1.4,
  and `||a + b|^{2*} − |a|^{2*}| ≤ C(|a|^{2*−1}|b| + |b|^{2*})` with Hölder's inequality;
- `‖G^j_nφ^j‖_{2*} → 0` when the time diverges (§1.4).

Sources: Kenig–Merle 2006, Lemma 4.3 ((4.4)–(4.7), p. 11), states this with the remainder small
in `S` only, and refers the proof to Keraani, who treats `d = 3` (Remark 4.8, p. 11). Its
`λ_{j,n}` is a length, while the `λ(t)` of its Proposition 4.2 is a frequency. Its Remark 4.23
(p. 17) states the radial case without proof, and Killip–Visan, Theorem 4.27 (pp. 50–51), the
general one. Keraani makes the same Hölder step on `ℝ³` ((2.21)–(2.22), p. 363).

**Checks.**

- `d = 3`: `S(ℝ) = L^{10}_{t,x}`, and `1/10 = ½·(1/6) + ½·(1/30)` in space and `½·0 + ½·(1/5)` in
  time; `(5, 30/11)` is admissible, `2/5 + 3·11/30 = 3/2`, and `11/30 − 1/3 = 1/30`.
- `d = 5`: `S(ℝ) = L^{14/3}_{t,x}`, `r = 70/9`, and `3/14 = ½·(3/10) + ½·(9/70)` in space and
  `½·(3/7)` in time; `(7/3, 70/23)` is admissible, `6/7 + 5·23/70 = 5/2`, and
  `23/70 − 1/5 = 9/70`.
- A profile that leaves to `t = ±∞` keeps only its kinetic energy: in the focusing case
  `E(G_nW) → ½D(W) = (d/2)E(W)`, by §6.1.

*Needs:* §1.4, §2.3; PDE §8.2; Tau Ceti's `D1p0` (Sobolev's inequality).

### 3.2 The Schrödinger group on `H¹(ℝ³)`

For the decomposition of §2.3 in the third setting, with `V = L⁵_{t,x} ∩ L^{20}_tL^{10/3}_x`
normed by the sum of the two norms, prove:
- **small remainders**: `lim_{J→J*} limsup_n ‖e^{itΔ}w^J_n‖_{V(ℝ)} = 0`;
- **expansion of mass and energy**: `M(f_n) − Σ_{j≤J}M(φ^j) − M(w^J_n) → 0`, the same for `D`,
  and `lim_{J→J*} limsup_n |E(f_n) − Σ_{j≤J}E(G^j_nφ^j) − E(w^J_n)| = 0` for the cubic energy with
  `μ = ±1`. Moreover `E(G^j_nφ^j) = E(φ^j)` when `t^j_n ≡ 0`, and `E(G^j_nφ^j) → ½D(φ^j)` when
  `t^j_n → ±∞`.

Route: Hölder's inequality

    ‖v‖_{L⁵} ≤ ‖v‖_{L^∞L⁴}^{1/2} ‖v‖_{L^{5/2}L^{20/3}}^{1/2},
    ‖v‖_{L^{20}L^{10/3}} ≤ ‖v‖_{L^∞L⁴}^{1/2} ‖v‖_{L^{10}L^{20/7}}^{1/2}.

For `v = e^{itΔ}f` the second factors are bounded by `‖f‖_{H¹}`: apply the Strichartz estimates of
PDE §8.2 to `f` and `∇f` at the admissible pairs `(5/2, 30/7)` and `(10, 30/13)`, and then the
embeddings `W^{1,30/7} ⊆ L^{20/3}` and `W^{1,30/13} ⊆ L^{20/7}` of PDE §1.4. The expansions follow
as in §3.1, with the fourth power and the decay of `‖e^{itΔ}φ‖₄` as `|t| → ∞`.

Sources: Holmer–Roudenko, Lemma 5.2 (pp. 17–21), for radial data and time shifts only, and
Duyckaerts–Holmer–Roudenko, Lemma 2.1 (pp. 4–6), state the smallness of the remainder in every
`Ḣ^{1/2}`-admissible norm; only the two norms of `V` are used here (§5.2).
Duyckaerts–Holmer–Roudenko, Lemma 2.3 ((2.8)–(2.15), pp. 6–8), is the expansion of the energy,
with an interpolation (2.12) through `L^∞L³`.

**Checks.**

- The exponents: `1/5 = ½·(2/5)` and `1/20 = ½·(1/10)` in time, `1/5 = ½·(1/4) + ½·(3/20)` and
  `3/10 = ½·(1/4) + ½·(7/20)` in space; `(5/2, 30/7)` and `(10, 30/13)` are admissible,
  `4/5 + 7/10 = 1/5 + 13/10 = 3/2`; `20/3 ≥ 30/7 > 3` (Morrey's case), and
  `30/13 < 20/7 ≤ 10 = 3·(30/13)/(3 − 30/13)` (Sobolev's case).
- Both norms of `V` satisfy `2/q + 3/r = 1`, so they are invariant under the cubic scaling
  `λ⁻¹u(λ⁻²t, λ⁻¹x)`; `L^∞L⁴` has `2/q + 3/r = 3/4` and is not, which is why the bound on `‖f‖₂`
  enters through the second factors.

*Needs:* §1.4, §2.3; PDE §1.4 and §8.2.

### 3.3 The wave group on `Ḣ¹ × L²`

Let `d ∈ {3, 4, 5}`. Prove: every sequence of real pairs `(f_n, g_n)` bounded in `Ḣ¹ × L²` has a
subsequence with the following structure. There are `J*`, nonzero real pairs
`φ^j = (φ^j_0, φ^j_1)` and pairwise orthogonal wave frames
`G^j_n = T_{x^j_n}D_{λ^j_n}S(−t^j_n/λ^j_n)`, with `t^j_n ≡ 0` or `t^j_n/λ^j_n → ±∞`. For every
finite `J ≤ J*`, writing `v^J_n(t)` for the first component of `S(t)(w^J_n, z^J_n)`:
- `(f_n, g_n) = Σ_{j≤J}G^j_nφ^j + (w^J_n, z^J_n)`, and `(G^j_n)⁻¹(w^J_n, z^J_n) ⇀ 0` in
  `Ḣ¹ × L²` for every `j ≤ J`;
- the Pythagorean expansion holds in `Ḣ¹ × L²`;
- `lim_{J→J*} limsup_n (‖v^J_n‖_{L^∞L^{2*}} + ‖v^J_n‖_{X(ℝ)}) = 0`, and
  `‖S(t)(f, g)‖_{X(ℝ)} ≤ C_d(‖∇f‖₂ + ‖g‖₂)` for all `(f, g) ∈ Ḣ¹ × L²`;
- for `μ = ±1`, `lim_{J→J*} limsup_n |E(f_n, g_n) − Σ_{j≤J}E(G^j_nφ^j) − E(w^J_n, z^J_n)| = 0`.
  Moreover `E(G^j_nφ^j) = E(φ^j)` when `t^j_n ≡ 0`, and
  `E(G^j_nφ^j) → ½(‖∇φ^j_0‖₂² + ‖φ^j_1‖₂²)` when `t^j_n/λ^j_n → ±∞`.

Route: apply §2.3 in the second setting to `f_n + iD⁻¹g_n`. On real pairs the identification
`(f, g) ↦ f + iD⁻¹g` is an isometry onto `Ḣ¹`, viewed as a real Hilbert space; it commutes with
`T_{x₀}` and with `D_λ` (on pairs), and carries `S(t)` to `e^{−itD}` (§1.1, §1.3). So a profile
`φ ∈ Ḣ¹` is the image of the real pair `(Re φ, D Im φ)`. The first component of `S(t)(w, z)` is
`Re e^{−itD}(w + iD⁻¹z)`, which is bounded by its modulus. For the norm `X` use Hölder's
inequality

    ‖v‖_{X(ℝ)} ≤ ‖v‖_{L^∞L^{2*}}^θ ‖v‖_{L^{q₁}L^{r₁}}^{1−θ},

with `(θ, q₁, r₁)` equal to `(1/5, 4, 12)`, `(1/4, 9/4, 36/5)` and `(1/14, 13/6, 130/27)` for
`d = 3, 4, 5`. These pairs, and the pair of `X` itself, are wave-admissible with `s(q, r) = 1`, so
PDE §8.3 bounds their norms of `S(t)(f, g)` by `C(‖∇f‖₂ + ‖g‖₂)`. The energy is expanded as in
§3.1.

Sources:
- Kenig–Merle 2008, Lemma 4.3 ((4.1)–(4.4), pp. 19–20), without proof. Its Remark 4.4 (p. 20)
  cites Bahouri–Gérard for `N = 3` in the norm `X` and claims the extension to all `N ≥ 3`;
  nothing is proved for `N = 4, 5`.
- Bahouri–Gérard, Main Theorem (pp. 135–136): `d = 3`, under their compactness at infinity (1.6).
- Bulut, Theorem 1.1 (pp. 2–3): every `d ≥ 3`, complex pairs, the remainder small in
  `L^{2(d+1)/(d−2)}_{t,x}` ((1.7)), and by Corollary 3.10 (pp. 19–20) in every `Ḣ¹`-scaled
  wave-admissible norm with `q, r ∈ (2, ∞)`.
- Kenig's CBMS lectures, Theorem 2.16 and Corollary 2.17 (p. 22), for `N = 3`.

**Checks.**

- The isometry: for real `f, g`, `‖∇(f + iD⁻¹g)‖₂² = ‖∇f‖₂² + ‖g‖₂²`, because
  `‖∇D⁻¹g‖₂ = ‖g‖₂` and the cross term `2 Re(i⟪∇f, ∇D⁻¹g⟫)` vanishes, `⟪∇f, ∇D⁻¹g⟫` being real.
- The pairs, with `s(q, r) = d/2 − d/r − 1/q` and the condition
  `1/q + (d − 1)/(2r) ≤ (d − 1)/4`:
  - `d = 3`: `X = L⁵L^{10}`, `s = 3/2 − 3/10 − 1/5 = 1`; `(4, 12)`: `s = 3/2 − 1/4 − 1/4 = 1`,
    `1/4 + 1/12 = 1/3 ≤ 1/2`;
  - `d = 4`: `X = L³L⁶`, `s = 2 − 2/3 − 1/3 = 1`; `(9/4, 36/5)`: `s = 2 − 5/9 − 4/9 = 1`,
    `4/9 + 5/24 = 47/72 ≤ 3/4`;
  - `d = 5`: `X = L^{7/3}L^{14/3}`, `s = 5/2 − 15/14 − 3/7 = 1`; `(13/6, 130/27)`:
    `s = 5/2 − 27/26 − 6/13 = 1`, `6/13 + 27/65 = 57/65 ≤ 1`.
- The Hölder exponents at `d = 4`: `1/3 = ¾·(4/9)` in time and `1/6 = ¼·(1/4) + ¾·(5/36)` in
  space.

*Needs:* §1.1, §1.3, §1.4, §2.3; PDE §8.3.

### Examples

The acceptance examples of this layer are the exponent computations for `S`, `X` and their
partners in `d = 3, 4, 5`, the isometry of real pairs onto `Ḣ¹`, and the energy of a profile that
leaves to `t = ±∞`.

### Dependencies

Layers 1–2; PDE §1.4, §8.2 and §8.3; Tau Ceti's `D1p0`.
## Layer 4: the energy-critical Schrödinger equation in `Ḣ¹`

Throughout this layer `d ∈ {3, 4, 5}`, `α = 4/(d − 2)`, `μ = ±1` and `F(u) = μ|u|^α u`, so
`α + 1 = (d + 2)/(d − 2)` and `α ∈ {4, 2, 4/3}`. The contraction and difference bounds below use
`α > 1`, which is why the layer stops at `d = 5`. For an interval `I` and functions on `I × E`
(gradients through their pointwise norm), write:
- `‖u‖_{S(I)} = ‖u‖_{L^{2(d+2)/(d−2)}(I × E)}`, the scattering size of the Conventions;
- `‖v‖_{W(I)} = ‖v‖_{L^{2(d+2)/(d−2)}(I; L^{2d(d+2)/(d²+4)})}`, an admissible norm;
- `‖v‖_{S⁰(I)} = ‖v‖_{L^∞(I; L²)} + ‖v‖_{L²(I; L^{2*})}`;
- `‖G‖_{N⁰(I)} = inf{‖G₁‖_{L¹(I; L²)} + ‖G₂‖_{L²(I; L^{2d/(d+2)})} : G = G₁ + G₂}`.

Killip and Visan define `S⁰(I)` as the supremum of all Schrödinger-admissible norms and `N⁰(I)` as
its dual (Definition 3.1 and (3.4), p. 16). Their `S⁰` norm is equivalent to the one here (§4.1),
and the `N⁰` norm here dominates theirs, so a hypothesis stated in it is stronger. Layers 7–9
consume this layer.

### 4.1 Solutions and the local theory

Let `I` be an interval and `t₀ ∈ I`. An **`Ḣ¹` solution** of `(NLS)` on `I` is a continuous
`u : I → Ḣ¹` with `‖∇u‖_{W(K)} < ∞` for every compact interval `K ⊆ I`, such that

    u(t) = e^{i(t−t₀)Δ}u(t₀) − i∫_{t₀}^t e^{i(t−s)Δ}F(u(s)) ds   for t ∈ I.

The integral is the `L²`-valued retarded integral of PDE §8.2, because `F(u) ∈ L²(K; L²)`: by
Sobolev's inequality from `Ẇ^{1,2d/(d+2)}` to `L²` (PDE §1.4),
`‖F(u(s))‖₂ ≤ C‖∇F(u(s))‖_{2d/(d+2)}`, and the nonlinear bound below puts `∇F(u)` in
`L²(K; L^{2d/(d+2)})`. This is Kenig and Merle's Definition 2.10 (p. 5), with the compact
subintervals made explicit. The `Ḣ¹` solutions may live on intervals that do not contain `0`; the
nonlinear profiles of §4.4 do. Prove:
- **base points**: the definition does not depend on `t₀ ∈ I`, and restrictions and time
  translates of solutions are solutions;
- **Strichartz norms**: `‖v‖_{L^q(I; L^r)} ≤ ‖v‖_{S⁰(I)}` for every admissible pair `(q, r)`, and
  for `t₀ ∈ I`, `‖e^{i(t−t₀)Δ}f‖_{S⁰(I)} ≤ C‖f‖₂` and
  `‖∫_{t₀}^t e^{i(t−s)Δ}G(s) ds‖_{S⁰(I)} ≤ C‖G‖_{N⁰(I)}`, the integral being continuous into `L²`;
- **nonlinear bounds**: for `u ∈ Ḣ¹` the chain rule `∇F(u) = ∂_zF(u)∇u + ∂_{z̄}F(u)∇ū`, and on
  any interval `I`
  - `‖u‖_{S(I)} ≤ C‖∇u‖_{W(I)}`;
  - `‖∇F(u)‖_{L²(I; L^{2d/(d+2)})} ≤ (α + 1)‖u‖_{S(I)}^α‖∇u‖_{W(I)}`;
  - `‖∇(F(u) − F(v))‖_{L²(I; L^{2d/(d+2)})}` is at most
    `C(‖u‖_{S(I)} + ‖v‖_{S(I)})^α‖∇(u − v)‖_{W(I)}` plus
    `C(‖u‖_{S(I)} + ‖v‖_{S(I)})^{α−1}‖u − v‖_{S(I)}(‖∇u‖_{W(I)} + ‖∇v‖_{W(I)})`;
- **local existence**: for `A > 0` there is `δ = δ(d, A) > 0` such that if `‖∇u₀‖₂ ≤ A`,
  `t₀ ∈ I` and `‖e^{i(t−t₀)Δ}u₀‖_{S(I)} ≤ δ`, then there is an `Ḣ¹` solution `u` on `I` with
  `u(t₀) = u₀`, `‖u‖_{S(I)} ≤ 2δ` and `‖∇u‖_{W(I)} + ‖∇u‖_{S⁰(I)} ≤ CA`. Every `u₀ ∈ Ḣ¹` meets
  the hypothesis on some interval around `t₀`, and on `I = ℝ` when `‖∇u₀‖₂ ≤ δ₀(d)`;
- **uniqueness and maximal solutions**: two `Ḣ¹` solutions on `I` that agree at one time agree
  on `I`, and the solutions with `u(t₀) = u₀` glue to a **maximal solution** on
  `(t₀ − T₋, t₀ + T₊)` with `T₋, T₊ ∈ (0, ∞]`. For a linear isometry `ρ` of `E`, `u(t)∘ρ` is a
  solution whenever `u(t)` is, so the maximal solution from radial data is radial at every time;
- **the blow-up criterion**: `T₊ < ∞` forces `‖u‖_{S([t₀, t₀+T₊))} = ∞`, and the same backward.
  Moreover, on any interval `J` of the lifespan, `sup_J‖∇u‖₂ ≤ A` and `‖u‖_{S(J)} ≤ L` give
  `‖∇u‖_{W(J)} + ‖∇u‖_{S⁰(J)} ≤ C(d, A, L)`;
- **continuous dependence**: if `u` is the maximal solution from `u₀` at `t₀` and `K ∋ t₀` is a
  compact interval of its lifespan with `‖∇u‖_{W(K)} ≤ B`, there are `ε₀ > 0` and `C` depending
  on `d, B` such that every `v₀` with `‖∇(v₀ − u₀)‖₂ ≤ ε₀` has its maximal solution `v` defined on
  `K`, with `‖∇(v − u)‖_{S⁰(K)} ≤ C‖∇(v₀ − u₀)‖₂`;
- **agreement with NonlinearSchrodingerEquations**: for `u₀ ∈ H¹` and `t₀ = 0`, the maximal `Ḣ¹`
  solution is continuous into `H¹`, its lifespan in each time direction is that of the maximal `H¹`
  solution of NonlinearSchrodingerEquations §5.4, the two coincide, mass is conserved, and
  `IsH1SolutionOn μ (energyCriticalPower E) (−T₋, T₊) u` holds;
- **energy**: `E(u(t)) = E(u(t₀))` on the lifespan.

Route:
- *Strichartz norms.* With `1/q = (1 − θ)/2` and `1/r = θ/2 + (1 − θ)/2*`, Hölder's inequality
  gives `‖v‖_{L^q L^r} ≤ ‖v‖_{L^∞L²}^θ‖v‖_{L²L^{2*}}^{1−θ}`, and every admissible pair has this
  form. The estimates are PDE §8.2 with the energy pair and the endpoint on either side, forward
  in time; backward times follow by the conjugation symmetry.
- *Nonlinear bounds.* The chain rule by approximating `u` in `Ḣ¹` with Schwartz functions (§1.1), as
  in NonlinearSchrodingerEquations §3.1. Hölder's inequality with
  `|∂F(z) − ∂F(w)| ≤ C(|z| + |w|)^{α−1}|z − w|` for `∂ = ∂_z, ∂_{z̄}`, which holds because `α ≥ 1`.
  The Sobolev bound is Kenig–Merle's Lemma 2.2.
- *Local existence.* The contraction of Kenig–Merle's sketch of Theorem 2.5 (p. 3, pp. 3–4) for
  `Φ(v)(t) = e^{i(t−t₀)Δ}u₀ − i∫_{t₀}^t e^{i(t−s)Δ}F(v(s)) ds` on the set
  `{‖v‖_{S(I)} ≤ 2δ, ‖∇v‖_{W(I)} ≤ 2C₀A}` with the metric
  `‖v − w‖_{S(I)} + ‖∇(v − w)‖_{W(I)}`. The bounds give
  `‖Φ(v)‖_{S(I)} ≤ δ + C(2δ)^α·2C₀A` and a Lipschitz constant `C((2δ)^α + (2δ)^{α−1}·2C₀A)`;
  both are small for `δ` small depending on `A` because `α > 1`. Every datum: the full-line bound
  `‖e^{itΔ}u₀‖_{S(ℝ)} ≤ C‖∇u₀‖₂` (Sobolev and PDE §8.2 at the pair of `W`) and dominated
  convergence (Kenig–Merle, Remarks 2.7–2.8, p. 5).
- *Uniqueness.* Split a compact `K` into finitely many intervals on which both solutions have
  small `S` and `W` norms, and apply the contraction estimate to the difference (Kenig–Merle, p. 5,
  after Definition 2.10). `e^{itΔ}` and `F` commute with `f ↦ f∘ρ`, as Kenig–Merle note for radial
  data in the proof of their Corollary 5.14 (p. 23).
- *Blow-up criterion.* Kenig–Merle's proof of Lemma 2.11 (pp. 5–6): split the interval into
  at most `1 + (L/η)^{2(d+2)/(d−2)}` intervals with `S` norm at most `η`, absorb `‖∇u‖_W` on each
  (finite on compact pieces; exhaust a non-compact `J`); then the free evolutions from times
  `t_n → t₀ + T₊` have small `S` norm past `t₀ + T₊`, and local existence continues `u`.
- *Continuous dependence.* Own elementary bootstrap. Split `K` into at most
  `1 + (B/η)^{2(d+2)/(d−2)}` intervals `K_j` with `‖∇u‖_{W(K_j)} ≤ η`. On `K_j`, with `w = v − u`
  and `x = ‖∇w‖_{W(K_j)} + ‖∇w‖_{S⁰(K_j)}`, the difference bound gives
  `x ≤ C₁‖∇w(t_j)‖₂ + C₂(η + x)^α x`. So `x ≤ 2C₁‖∇w(t_j)‖₂` by continuity in the right endpoint
  while `C₂(η + x)^α ≤ ½`, and the blow-up criterion keeps `v` alive on `K_j`; iterate. Kenig and
  Merle derive this from their Theorem 2.14 instead (Remark 2.17, p. 8).
- *Agreement.* For compact `K`, `F(u) ∈ L¹(K; L²)`, so `u(t) − e^{itΔ}u₀` is continuous into `L²`
  and `u` is continuous into `H¹`. Since `strichartzExponent E (energyCriticalPower E) = 2` and
  `α + 2 = 2*`, NonlinearSchrodingerEquations §1.2's Duhamel formula makes `u` a solution in its
  sense, with forcing in the dual of the energy pair. NonlinearSchrodingerEquations §5.4's
  uniqueness among solutions continuous into `H¹` identifies the two on the common interval, and the
  two criteria compare the lifespans:
  - if the `H¹` solution stopped first, at `T`, then `∇u ∈ W([0, T])`, against
    NonlinearSchrodingerEquations §5.4's criterion, since the pair of `W` has
    `2 < 2d(d + 2)/(d² + 4) < d`;
  - if the `Ḣ¹` solution stopped first, at `T₊`, restart the local theory at `T₊` from the value of
    the `H¹` solution there, identify the two near `T₊` by NonlinearSchrodingerEquations §5.4's
    uniqueness run backward (the conjugation symmetry), and get `‖u‖_{S([0,T₊))} < ∞`, against the
    criterion above.
- *Energy.* For `H¹` data it is NonlinearSchrodingerEquations §5.4 through the agreement. In
  general, approximate `u(t₀)` in `Ḣ¹` by Schwartz functions (§1.1) and pass to the limit with
  continuous dependence and the continuity of `E` on `Ḣ¹`:
  `|‖f‖_{2*}^{2*} − ‖g‖_{2*}^{2*}| ≤ 2*(‖f‖_{2*} + ‖g‖_{2*})^{2*−1}‖f − g‖_{2*}`. This is the
  limiting argument that Kenig–Merle's Remark 2.9 (p. 5) leaves implicit.

Sources: Kenig–Merle 2006, Lemma 2.1 and Remark 2.4 (pp. 2–3, Strichartz estimates with two pairs),
Lemma 2.2 and Remark 2.3 (p. 3), Theorem 2.5 (p. 3), Remarks 2.6–2.9 (pp. 4–5), Definition 2.10
(p. 5) and Lemma 2.11 (pp. 5–6). Their equation is `μ = −1`, and their integral equation omits the
factor `i` in front of the Duhamel term, which does not affect the estimates. Killip–Visan,
Theorem 3.4 (p. 17) and Corollary 3.5 (pp. 19–20, proof left as an exercise), assume `u₀ ∈ H¹`;
their Corollary 3.9 (p. 25) obtains the `Ḣ¹` theory from their stability theorem (§4.3).

**Checks.**

- The exponents of the nonlinear bound: `1/2 = (α + 1)(d − 2)/(2(d + 2))` in time and
  `(d + 2)/(2d) = α(d − 2)/(2(d + 2)) + (d² + 4)/(2d(d + 2))` in space. At `d = 3`:
  `1/2 = 5·(1/10)` and `5/6 = 4/10 + 13/30`. At `d = 5`: `1/2 = (7/3)(3/14)` and
  `7/10 = 2/7 + 29/70`.
- The pair of `W` is admissible, `(d − 2)/(d + 2) + (d² + 4)/(2(d + 2)) = d/2`, and Sobolev's
  inequality takes it to `S`, `(d² + 4)/(2d(d + 2)) − 1/d = (d − 2)/(2(d + 2))`. Its space exponent
  is `30/13`, `12/5` and `70/29` for `d = 3, 4, 5`, inside `(2, d)`.
- `F(u(s)) ∈ L²`: `1/2 = (d + 2)/(2d) − 1/d`.
- `α − 1 = 3, 1, 1/3` for `d = 3, 4, 5`. At `d = 6`, `α = 1` and the term `(2δ)^{α−1}·2C₀A = 2C₀A`
  of the Lipschitz constant is not small, so the contraction fails as written.
- `strichartzExponent E α = 4(α + 2)/(dα) = 2` at `α = 4/(d − 2)`, so the integrability condition of
  `IsNLSSolutionOn` is `u ∈ L²(K; L^{2*})`, which `u ∈ C(K; Ḣ¹)` gives on compact `K`.

*Needs:* §1.1, §1.3; PDE §1.4, §8.2; NonlinearSchrodingerEquations §1.2, §3.1, §5.4.

### 4.2 Exotic Strichartz spaces

Following Killip–Visan (3.46) (p. 25), let `q_Z = d(d + 2)/(2(d − 2))`, `s = 4/(d + 2)` and

    ‖u‖_{Z⁰(I)} = ‖u‖_{L^{q_Z}(I; L^{2d²(d+2)/((d+4)(d−2)²)})},
    ‖u‖_{Z(I)} = ‖D^s u‖_{L^{q_Z}(I; L^{2d²(d+2)/(d³−4d+16)})},
    ‖G‖_{Y(I)} = ‖D^s G‖_{L^{d/2}(I; L^{2d²(d+2)/(d³+4d²+4d−16)})}.

These are Killip–Visan's `X⁰`, `X` and `Y`; the letter `X` is kept for the scattering size of
`(NLW)`. `D^s` is the Riesz derivative of DispersiveHarmonicAnalysis §1.1. On `Ḣ¹` it is the bounded
extension from Schwartz functions into `L^{2d(d+2)/(d²+4)}` (Hardy–Littlewood–Sobolev), and on `L²`
the multiplier `(2π|ξ|)^s`; a norm is infinite when `D^s G(t)` is not a function in the stated
space. Prove:
- **the exotic Strichartz estimate** (Killip–Visan, Lemma 3.10, p. 25): for `t₀ ∈ I` and an
  interval `J ⊆ I`, `‖∫_{t₀}^t e^{i(t−s)Δ}G(s) ds‖_{Z(I)} ≤ C‖G‖_{Y(I)}` and
  `‖∫_J e^{i(t−s)Δ}G(s) ds‖_{Z(I)} ≤ C‖G‖_{Y(J)}`;
- **interpolation** (Killip–Visan, Lemma 3.11, pp. 25–26):
  1. `‖u‖_{Z⁰(I)} ≤ C‖u‖_{Z(I)} ≤ C‖∇u‖_{S⁰(I)}`, which is (3.47);
  2. `‖u‖_{Z(I)} ≤ C‖u‖_{S(I)}^{(d−2)/(d+2)}‖∇u‖_{L^{q₁}(I; L^{r₁})}^{4/(d+2)}`, with the admissible
     pairs `(q₁, r₁) = (120/17, 180/73), (6, 12/5), (280/39, 700/311)` for `d = 3, 4, 5`;
  3. `‖u‖_{S(I)} ≤ C‖u‖_{Z(I)}^{c₃}‖∇u‖_{S⁰(I)}^{1−c₃}` with `c₃ = 3/4, 1, 2/3`, which is (3.49);
- **nonlinear estimates** (Killip–Visan, Lemma 3.12, p. 26): `‖F(u)‖_{Y(I)} ≤ C‖u‖_{Z(I)}^{α+1}`,
  which is (3.50), and (3.51):

      ‖F_z(u + v)w‖_{Y(I)} + ‖F_{z̄}(u + v)w̄‖_{Y(I)}
        ≤ C(‖u‖_{Z(I)}^{8/(d²−4)}‖∇u‖_{S⁰(I)}^{4d/(d²−4)}
            + ‖v‖_{Z(I)}^{8/(d²−4)}‖∇v‖_{S⁰(I)}^{4d/(d²−4)})‖w‖_{Z(I)}.

Item 2 implies Killip–Visan's (3.48), `‖u‖_Z ≤ C‖u‖_S^{1/(d+2)}‖∇u‖_{S⁰}^{(d+1)/(d+2)}`, because
`‖u‖_S ≤ C‖∇u‖_{S⁰}`, and it is stronger for `d = 4, 5`. Their proof of (3.48) invokes an
interpolation between `u` in `S` and `D^{4/(d+1)}u` that the notes do not prove.

Route:
- *Lemma 3.10.* The dispersive estimate `‖e^{itΔ}g‖_p ≤ C|t|^{−d(1/2−1/p)}‖g‖_{p′}`
  (`TauCeti.eLpNorm_schrodingerPropagator_le`) at `p = 2d²(d + 2)/(d³ − 4d + 16)`, whose dual
  exponent is that of `Y`, with decay `γ = (d² + 2d − 8)/(d(d + 2)) ∈ (0, 1)`. Then the
  one-dimensional Hardy–Littlewood–Sobolev inequality (`TauCeti.exists_eLpNorm_rieszPotential_le`
  on `ℝ`) from `L^{d/2}` to `L^{q_Z}`, since `1/q_Z = 2/d − (1 − γ)`, and `D^s` commutes with the
  group. Restricting the `s`-integral to `[t₀, t]` or to `J` only shrinks the positive kernel.
- *Item 1.* Sobolev's inequality in `x`: `D^{−s}` takes the space of `Z` to that of `Z⁰`, and
  `D^{−(1−s)}` takes `L^ρ`, `ρ = 2d²(d + 2)/(d³ + 2d² − 8d + 16)`, to the space of `Z`, with
  `(q_Z, ρ)` admissible and `‖Du‖_ρ ≤ C‖∇u‖_ρ` by the Riesz transforms (PDE §2.3).
- *Item 2.* Own route: the fractional Gagliardo–Nirenberg inequality
  `‖D^s f‖_r ≤ C‖f‖_{r₀}^{1−s}‖∇f‖_{r₁}^s` for `0 < s < 1`, `1 < r₀, r₁ < ∞` and
  `1/r = (1 − s)/r₀ + s/r₁`. The blocks of PDE §7.1 satisfy `|Ṗ_jf| ≤ C·Mf` and
  `|Ṗ_jf| ≤ C2^{−j}M|∇f|`, the second because `ψ(2^{−j}ξ)` is `2^{−j}` times a sum of products of
  `ξ_k` with Schwartz symbols. So `Σ_j 2^{2js}|Ṗ_jf|² ≤ C(Mf)^{2(1−s)}(M|∇f|)^{2s}` by splitting the
  geometric sums where `2^j = M|∇f|/Mf`. Conclude with the square-function characterization of
  `‖D^s f‖_r` (DispersiveHarmonicAnalysis §1.2), Hölder's inequality and the maximal theorem (PDE
  §2.1). Apply it at each time with `s = 4/(d + 2)` and `r₀ = 2(d + 2)/(d − 2)`, then use Hölder's
  inequality in time.
- *Item 3.* Killip–Visan's proof (p. 26): Hölder's inequality between `Z⁰` and `L^∞L⁶` (`d = 3`)
  or `L^{10/3}L^{50/9}` (`d = 5`), and `Z⁰ = S` for `d = 4`. Then item 1 and Sobolev's inequality,
  `‖u‖_{L^∞L⁶} ≤ C‖∇u‖_{L^∞L²}` and `‖u‖_{L^{10/3}L^{50/9}} ≤ C‖∇u‖_{L^{10/3}L^{50/19}}`.
- *Lemma 3.12.* Killip–Visan's proof (pp. 26–27): the fractional product rule
  (DispersiveHarmonicAnalysis §3.1, their Lemma A.10), the chain rule for `C¹` functions
  (DispersiveHarmonicAnalysis §4.1 and §4.3, their Lemma A.11), Hölder's inequality and item 1. The
  key bound (3.52) (p. 27) on `D^sF_z(u + v)` applies DispersiveHarmonicAnalysis §4.1 to `F_z`,
  which is `C¹` with `|F_z′(z)| ≤ C|z|^{α−1}` because `α > 1`; then
  `‖u‖_Z^α = ‖u‖_Z^{8/(d²−4)}‖u‖_Z^{4d/(d²−4)}` and item 1. Their Lemma A.12, the chain rule for
  Hölder continuous derivatives, is needed only for `d ≥ 6`. DispersiveHarmonicAnalysis states its
  chain rules for Schwartz functions; extend them by density in the norms involved.

**Checks.**

- Duality: `(d³ − 4d + 16) + (d³ + 4d² + 4d − 16) = 2d²(d + 2)`. Decay:
  `d(1/2 − 1/p) = (d² + 2d − 8)/(d(d + 2))`, and `2/d − 8/(d(d + 2)) = 2(d − 2)/(d(d + 2)) = 1/q_Z`.
- `d = 3`: `q_Z = 15/2`, `Z = D^{−4/5}L^{15/2}L^{90/31}`, `Z⁰ = L^{15/2}L^{90/7}`,
  `Y = D^{−4/5}L^{3/2}L^{90/59}` and `γ = 7/15`. Sobolev: `31/90 − 4/15 = 7/90`, and
  `ρ = 90/37` with `2·(2/15) + 3·(37/90) = 3/2` and `37/90 − 1/15 = 31/90`.
- Scaling: `2/q + d/r = (d − 2)/2` for `Z⁰` and `S`, and `d/2 − (1 − s)` for the norm of `D^s u`
  in `Z`; at `d = 3`, `4/15 + 31/30 = 13/10 = 3/2 − 1/5`.
- Item 2, `d = 3`: `31/90 = (1/5)/10 + (4/5)(73/180)` in space and `2/15 = (1/5)/10 + (4/5)(17/120)`
  in time; `(120/17, 180/73)` is admissible, `17/60 + 73/60 = 3/2`. `d = 4`: `1/3 + 5/3 = 2`.
  `d = 5`: `39/140 + 311/140 = 5/2`. For `d = 3` the power of `‖u‖_S` is `1/5`, as in (3.48).
- Item 3: `d = 3`, `1/10 = ¾·(2/15)` in time and `1/10 = ¾·(7/90) + ¼·(1/6)` in space; `d = 5`,
  `3/14 = ⅔·(6/35) + ⅓·(3/10) = ⅔·(81/350) + ⅓·(9/50)`, and `(10/3, 50/19)` is admissible,
  `3/5 + 19/10 = 5/2`.

*Needs:* §4.1; DispersiveHarmonicAnalysis §1.1, §1.2, §3.1, §4.1, §4.3; PDE §2.1, §2.3, §7.1; Tau
Ceti's dispersive estimate and Hardy–Littlewood–Sobolev inequality.

### 4.3 Long-time perturbation

An **approximate solution** on an interval `I` with **error** `e` is a continuous `ũ : I → Ḣ¹`
with `∇ũ ∈ S⁰(K)` and `e ∈ L¹(K; L²)` for every compact interval `K ⊆ I`, and `∇e ∈ N⁰(I)`,
such that for one, hence every, `t₀ ∈ I`

    ũ(t) = e^{i(t−t₀)Δ}ũ(t₀) − i∫_{t₀}^t e^{i(t−s)Δ}(F(ũ(s)) + e(s)) ds   for t ∈ I,

that is, `i∂ₜũ + Δũ = F(ũ) + e`. By §4.1 an `Ḣ¹` solution is one with `e = 0`. Prove: for
`K, K′, L > 0` there are `ε₁ > 0` and `C`, depending only on `d, K, K′, L`, such that, if `ũ` is
an approximate solution on `I` with error `e`, `t₀ ∈ I`, `u₀ ∈ Ḣ¹` and
- `sup_{t∈I}‖∇ũ(t)‖₂ ≤ K` and `‖ũ‖_{S(I)} ≤ L`;
- `‖∇(u₀ − ũ(t₀))‖₂ ≤ K′`;
- `‖e^{i(t−t₀)Δ}(u₀ − ũ(t₀))‖_{S(I)} ≤ ε` and `‖∇e‖_{N⁰(I)} ≤ ε` for some `0 < ε ≤ ε₁`,

then the maximal `Ḣ¹` solution `u` with `u(t₀) = u₀` lives on all of `I`, and
- `‖u − ũ‖_{S(I)} ≤ Cε^c`, with `c = c(d) ∈ (0, 1]`;
- `‖∇(u − ũ)‖_{S⁰(I)} ≤ CK′` and `‖∇u‖_{S⁰(I)} ≤ C`.

The interval `I` may be unbounded and `t₀` need not be an endpoint.

Route: Killip–Visan's proof of their Theorem 3.8, in the spaces of §4.2.
1. *Short-time perturbation* (their Lemma 3.13, pp. 27–28, proof pp. 28–30): if moreover
   `‖ũ‖_{Z(I)} ≤ δ(d, K)`, `‖e^{i(t−t₀)Δ}(u₀ − ũ(t₀))‖_{Z(I)} ≤ ε` and `‖∇e‖_{N⁰(I)} ≤ ε` with
   `ε ≤ ε₀(d, K, K′)`, then `‖u − ũ‖_{Z(I)} ≤ Cε`, `‖∇(u − ũ)‖_{S⁰(I)} ≤ CK′`,
   `‖∇u‖_{S⁰(I)} ≤ C(K + K′)` and `‖F(u) − F(ũ)‖_{Y(I)} ≤ Cε` ((3.56)–(3.59)). The cross term
   is linear in `‖u − ũ‖_Z` with a small factor ((3.63), p. 29), by Lemmas 3.10–3.12. Killip and
   Visan assume `M(u) < ∞` to have `u` from their Theorem 3.4 and remove it by a limit (p. 28);
   here §4.1 supplies `u` on the interval where the bounds hold, and its blow-up criterion
   extends it.
2. *Long time* (proof pp. 30–31): split `I` into `J₀(L)` intervals with small `S` norm of `ũ` and
   absorb to get `‖∇ũ‖_{S⁰(I)} ≤ C(K, L)` ((3.69)). This absorption needs `‖∇ũ‖_{S⁰}` finite on
   each piece, which is why the definition asks for `∇ũ ∈ S⁰(K)`; Killip and Visan use it
   tacitly. Item 2 of §4.2 gives `‖ũ‖_{Z(I)} ≤ C(K, L)` and
   `‖e^{i(t−t₀)Δ}(u₀ − ũ(t₀))‖_{Z(I)} ≤ Cε^{(d−2)/(d+2)}K′^{4/(d+2)}` (their (3.70)–(3.71) use
   (3.48)). Split `I` into `J₁(K, L)` intervals with `‖ũ‖_{Z(I_j)} ≤ δ` and apply step 1 on each by
   induction ((3.73)); the free evolution of `u(t_j) − ũ(t_j)` is controlled through the second
   estimate of Lemma 3.10. Sum, and get the first conclusion from item 3 of §4.2.
3. *Unbounded `I`*: exhaust it by compact intervals containing `t₀`; the constants do not change.

Sources: Killip–Visan, Theorem 3.8 (p. 24), which they attribute to unpublished joint work with
Xiaoyi Zhang improving Tao–Visan 2005, Theorems 1.3 (p. 6) and 1.4 (p. 8). Tao–Visan assume a
Littlewood–Paley square-function smallness in place of the free `S` bound (Killip–Visan's remark,
p. 24). Kenig–Merle 2006, Theorem 2.14 (pp. 6–7), states a version with `L²L^{2d/(d+2)}` errors, but
its proof bounds the Duhamel term at the end of each subinterval by
`C‖w‖_S^{4/(d−2)}‖∇w‖`, `w = u − ũ`. That drops the term `|ũ|^{4/(d−2)}|∇w|` of
`∇(F(ũ + w) − F(ũ))`, which is of size `η^{4/(d−2)}‖∇w‖_W`: small with `η`, but not with `ε` when
`K′` is not small, so the iteration does not close as written. The gap matters only where `K′` is
not small; Layer 7 uses the theorem above instead.

**Checks.**

- `ũ = 0`, `e = 0`: the hypotheses reduce to `‖e^{i(t−t₀)Δ}u₀‖_{S(I)} ≤ ε`, and the conclusion
  `‖u‖_{S(I)} ≤ Cε^c` is weaker than the `2ε` of §4.1, as it should be.
- The exponent along the route: `c = c₃(d − 2)/(d + 2)`, that is `3/20`, `1/3` and `2/7` for
  `d = 3, 4, 5`, with `c₃` from item 3 of §4.2; with Killip–Visan's (3.48) it would be
  `c₃/(d + 2)`.
- Without `∇ũ ∈ S⁰(K)` the Duhamel formula for `ũ` need not make sense: its integral requires
  `∇F(ũ) ∈ N⁰(K)`, which the bounds of §4.1 give from `‖∇ũ‖_{W(K)} < ∞`.

*Needs:* §4.1, §4.2.

### 4.4 The scattering criterion and nonlinear profiles

Let `u` be the maximal `Ḣ¹` solution from `u₀` at time `0`, with lifespan `(−T₋, T₊)`. Prove:
- **the scattering criterion** (Kenig–Merle, Remark 2.15, p. 7): `‖u‖_{S([0,T₊))} < ∞` exactly
  when `T₊ = ∞` and `u` **scatters forward in `Ḣ¹`**: there is `u₊ ∈ Ḣ¹` with
  `‖∇(u(t) − e^{itΔ}u₊)‖₂ → 0` as `t → ∞`. Then `u₊ = u₀ − i∫_0^∞ e^{−isΔ}F(u(s)) ds`, and the
  same holds backward;
- **nonlinear profiles** (Kenig–Merle, Definition 2.12 and Remark 2.13, p. 6): for `v₀ ∈ Ḣ¹` and
  times `t_n → t* ∈ [−∞, ∞]`, there is a unique maximal `Ḣ¹` solution `U` whose lifespan contains
  `t*`, or a half-line `[a, ∞)` when `t* = ∞` (and `(−∞, a]` when `t* = −∞`), with
  `‖∇(U(t_n) − e^{it_nΔ}v₀)‖₂ → 0`. When `t* = ±∞`, `U` scatters to `v₀` as `t → t*`: these are
  the **wave operators**;
- **`H¹` data**: if `u₀ ∈ H¹` and `‖u‖_{S([0,T₊))} < ∞`, then `u₊ ∈ H¹` and
  `‖u(t) − e^{itΔ}u₊‖_{H¹} → 0`, so `ScattersInH1 atTop u` holds; the same backward.

Route:
- *Criterion.* If `‖u‖_{S([0,T₊))} < ∞`, then `T₊ = ∞` and `‖∇u‖_{W([0,∞))} < ∞` by §4.1, so
  `‖∇F(u)‖_{L²([t,∞); L^{2d/(d+2)})} → 0` as `t → ∞`. Then `e^{−itΔ}u(t)` is Cauchy in `Ḣ¹` by the
  dual Strichartz estimate of PDE §8.2, as in NonlinearSchrodingerEquations §1.3 with `∇`.
  Conversely, for large `t₀`,
  `‖e^{i(t−t₀)Δ}u(t₀)‖_{S([t₀,∞))} ≤ ‖e^{itΔ}u₊‖_{S([t₀,∞))} + C‖∇(u(t₀) − e^{it₀Δ}u₊)‖₂` tends to
  `0`, and local existence with uniqueness gives `‖u‖_{S([t₀,∞))} ≤ 2δ`.
- *Profiles.* For finite `t*`, the maximal solution with `U(t*) = e^{it*Δ}v₀`, by continuity of
  `U` and of the free group. For `t* = ∞`, the contraction of §4.1 for
  `U(t) = e^{itΔ}v₀ + i∫_t^∞ e^{i(t−s)Δ}F(U(s)) ds` on `[a, ∞)` with
  `‖e^{itΔ}v₀‖_{S([a,∞))} ≤ δ`. Uniqueness: two such solutions have finite `S` norm near `∞` by the
  criterion and the same scattering state, so they agree on a half-line by the contraction, hence
  everywhere by §4.1.
- *`H¹` data.* By the agreement of §4.1, `u` is continuous into `L²`, conserves mass and lies in
  `L²(K; L^{2*})` on compact `K`. The Strichartz estimate at the `L²` level,
  `‖u‖_{S⁰(J)} ≤ C‖u(t_j)‖₂ + C‖u‖_{S(J)}^α‖u‖_{W(J)}`, absorbed on the finitely many intervals `J`
  with small `S` norm, gives `F(u) ∈ L²([0, ∞); L^{2d/(d+2)})`. NonlinearSchrodingerEquations §1.3
  then gives scattering in `L²`, and with the gradient bound in `H¹`; the two scattering states are
  the same function.

**Checks.**

- Small data: for `‖∇u₀‖₂ ≤ δ₀`, §4.1 gives `T± = ∞` and `‖u‖_{S(ℝ)} ≤ C‖∇u₀‖₂`, so `u` scatters
  both ways, with `‖∇(u₊ − u₀)‖₂ ≤ C‖∇u₀‖₂^{α+1}`.
- The sign of the final-value problem: `e^{−itΔ}u(t) = u₊ + i∫_t^∞ e^{−isΔ}F(u(s)) ds`, which is the
  formula for `u₊` with `∫_0^∞` split at `t`.
- A profile with `t* = ∞` has `E(U) = ½‖∇v₀‖₂²`, because `‖e^{itΔ}v₀‖_{2*} → 0` (§1.4), matching
  the energy of profiles in §3.1.

*Needs:* §1.4, §4.1; PDE §8.2; NonlinearSchrodingerEquations §1.3.

### Examples

- Small data: global solutions that scatter in both directions (§4.1, §4.4).
- The ground state in the focusing case: `u(t) = W` is an `Ḣ¹` solution on `ℝ`, because
  `−ΔW = W^{(d+2)/(d−2)}` (§6.1), and `‖W‖_{S([0,T))} = T^{(d−2)/(2(d+2))}‖W‖_{2(d+2)/(d−2)}`
  tends to `∞`, so `W` does not scatter. Both norms are finite: `|W(x)| ≈ |x|^{2−d}` and
  `2(d + 2) > d`, and `|∇W(x)| ≈ |x|^{1−d}` with `2d(d + 2)/(d² + 4) > d/(d − 1)`, which is
  `d² + 2d − 8 > 0`.
- Near `W`: §4.3 with `ũ = W` on `[0, T]` and `e = 0` keeps solutions from data near `W` in `Ḣ¹`
  close to `W` on `[0, T]`, with `ε₁` depending on `T` through `L = ‖W‖_{S([0,T])}`.

### Dependencies

Layer 1 (§1.1, §1.3, §1.4); PDE §1.4, §2.1, §2.3, §7.1 and §8.2; NonlinearSchrodingerEquations §1.2,
§1.3, §3.1 and §5.4; DispersiveHarmonicAnalysis §1.1, §1.2, §3.1, §4.1 and §4.3; Tau Ceti's
dispersive estimate and Hardy–Littlewood–Sobolev inequality.
## Layer 5: the cubic equation on `ℝ³` and the energy-critical wave equation

This layer supplies the local theory of the cubic `(NLS)` on `ℝ³` (§§5.1–5.2) and of `(NLW)`
(§§5.3–5.6) that Layers 7–9 use. Neither needs fractional derivatives: the cubic theory runs on
two Kato estimates that follow from the dispersive estimate, and the wave theory on forcing in
`L¹L²`.

### 5.1 The cubic equation: solutions, scattering and wave operators

In §§5.1–5.2, `d = 3`, `μ = ±1` and `F(u) = μ|u|²u`. For an interval `I` let

    ‖u‖_{V(I)} = ‖u‖_{L⁵(I × E)} + ‖u‖_{L^{20}(I; L^{10/3})},
    ‖G‖_{N(I)} = ‖G‖_{L^{10/3}(I; L^{5/4})} + ‖G‖_{L^{20/9}(I; L^{10/7})},

and write `⟨∇⟩u` for the pair `(u, ∇u)`. An **`H¹` solution** of the cubic `(NLS)` on `I` is a
continuous `u : I → H¹` such that, for one, hence every, `t₀ ∈ I`,

    u(t) = e^{i(t−t₀)Δ}u(t₀) − i∫_{t₀}^t e^{i(t−s)Δ}F(u(s)) ds   for t ∈ I.

The integral is an `L²`-valued Bochner integral, because `F` is continuous from `H¹` to `L²`, with
`‖F(f)‖₂ = ‖f‖₆³`. No space-time norm enters the definition, because uniqueness holds among
solutions bounded in `H¹` (NonlinearSchrodingerEquations §5.2). Prove:
- **base points and symmetries**: the definition does not depend on `t₀`, and restrictions, time
  translates and `conj u(−t)` on `−I` are `H¹` solutions;
- **agreement with NonlinearSchrodingerEquations**: if `0 ∈ I`, a continuous `u : I → H¹` is an `H¹`
  solution exactly when `IsH1SolutionOn μ 2 I u` holds. Two `H¹` solutions that agree at one time
  agree on their common interval, and those with `u(t₀) = u₀` glue to a **maximal solution** on
  `(t₀ − T₋, t₀ + T₊)`. For `t₀ = 0` its forward part is the maximal solution of
  NonlinearSchrodingerEquations §5.1. It conserves mass and energy, `T₊ < ∞` forces `‖∇u(t)‖₂ → ∞`
  as `t → t₀ + T₊`, and the continuous dependence of NonlinearSchrodingerEquations §5.3 holds; the
  same backward;
- **Kato estimates**: for `t₀ ∈ I` and an interval `J ⊆ I`,
  `‖∫_{t₀}^t e^{i(t−s)Δ}G(s) ds‖_{V(I)} ≤ C‖G‖_{N(I)}` and
  `‖∫_J e^{i(t−s)Δ}G(s) ds‖_{V(I)} ≤ C‖G‖_{N(J)}`. Each norm of `V` is controlled by one norm of
  `N`: `L⁵` by `L^{10/3}L^{5/4}`, and `L^{20}L^{10/3}` by `L^{20/9}L^{10/7}`;
- **the free bound**: `‖e^{itΔ}f‖_{V(ℝ)} ≤ C‖f‖₂^{1/2}‖∇f‖₂^{1/2}` for `f ∈ H¹`;
- **nonlinear bounds**: for functions on `I × E`,
  - `‖abc‖_{L^{10/3}L^{5/4}} ≤ ‖a‖_{L^{20}L^{10/3}}‖b‖_{L^{20}L^{10/3}}‖c‖_{L⁵}` and
    `‖abc‖_{L^{20/9}L^{10/7}} ≤ ‖a‖_{L⁵}‖b‖_{L⁵}‖c‖_{L^{20}L^{10/3}}`;
  - hence `‖F(u)‖_{N(I)} ≤ 2‖u‖_{V(I)}³` and
    `‖F(u) − F(w)‖_{N(I)} ≤ C(‖u‖_{V(I)} + ‖w‖_{V(I)})²‖u − w‖_{V(I)}`;
  - `‖⟨∇⟩F(u)‖_{L^{10/7}(I × E)} ≤ 3‖u‖_{L⁵(I × E)}²‖⟨∇⟩u‖_{L^{10/3}(I × E)}`, with the chain rule
    of NonlinearSchrodingerEquations §3.1;
- **persistence of regularity**: there is an absolute `η₀ > 0` such that, if `u` is an `H¹`
  solution on `I`, `t₀ ∈ I` and `‖u‖_{L⁵(I × E)} ≤ L`, then
  `sup_I‖u(t)‖_{H¹} + ‖⟨∇⟩u‖_{L^{10/3}(I × E)} ≤ C^{2+(L/η₀)⁵}‖u(t₀)‖_{H¹}`;
- **small data**: there is an absolute `δ₁ > 0` such that, if `t₀ ∈ I` and
  `a = ‖e^{i(t−t₀)Δ}u₀‖_{V(I)} ≤ δ₁`, the maximal solution from `u₀` at `t₀` lives on `I`, with
  `‖u‖_{V(I)} ≤ 2a`. By the free bound this holds on `I = ℝ` when `‖u₀‖₂‖∇u₀‖₂` is small;
- **the scattering criterion**: for the maximal solution from `u₀` at time `0`,
  `‖u‖_{L⁵([0,T₊) × E)} < ∞` exactly when `T₊ = ∞` and `ScattersInH1 atTop u` holds. Then
  `‖u(t) − e^{itΔ}u₊‖_{H¹} → 0` with `u₊ = u₀ − i∫_0^∞ e^{−isΔ}F(u(s)) ds`. In particular
  `T₊ < ∞` forces `‖u‖_{L⁵([0,T₊) × E)} = ∞`. The same holds backward, with `atBot`;
- **nonlinear profiles**: for `v₀ ∈ H¹` and `t_n → t* ∈ [−∞, ∞]` there is a unique maximal `H¹`
  solution `U` whose lifespan contains `t*`, or a half-line `[a, ∞)` when `t* = ∞` (and
  `(−∞, a]` when `t* = −∞`), with `‖U(t_n) − e^{it_nΔ}v₀‖_{H¹} → 0`. When `t* = ±∞`, `U`
  scatters to `v₀` as `t → t*` (the **wave operators**), `M(U) = M(v₀)` and `E(U) = ½D(v₀)`.

Route:
- *Agreement.* Duhamel's formula of NonlinearSchrodingerEquations §1.2, with `F(u) ∈ L^∞_loc L²` and
  the admissible pair `(∞, 2)`, on `I ∩ [0, ∞)`, and through `conj u(−t)` on `I ∩ (−∞, 0]`.
  Continuity into `H¹` is continuity into `L²` together with continuity of `D(u(t))`, by weak
  compactness in `Ḣ¹`. The integrability condition of `IsNLSSolutionOn` holds because
  `strichartzExponent E 2 = 8/3` and `H¹ ⊆ L⁴` (PDE §1.4). Then NonlinearSchrodingerEquations §5.1
  and §5.2 forward, the same through `conj u(−t)` backward, and the gluing of
  NonlinearSchrodingerEquations §1.2.
- *Kato estimates.* The dispersive estimate (`TauCeti.eLpNorm_schrodingerPropagator_le`) gives
  `‖e^{iτΔ}g‖₅ ≤ C|τ|^{−9/10}‖g‖_{5/4}` and `‖e^{iτΔ}g‖_{10/3} ≤ C|τ|^{−3/5}‖g‖_{10/7}`. Then the
  one-dimensional Hardy–Littlewood–Sobolev inequality (`TauCeti.exists_eLpNorm_rieszPotential_le`
  on `ℝ`) from `L^{10/3}` to `L⁵` and from `L^{20/9}` to `L^{20}`. Restricting the `s`-integral to
  `[t₀, t]` or to `J` only shrinks the positive kernel.
- *Free bound.* Hölder's inequality `‖v‖_{L⁵} ≤ ‖v‖_{L^{10/3}}^{1/2}‖v‖_{L^{10}}^{1/2}` and
  `‖v‖_{L^{20}L^{10/3}} ≤ ‖v‖_{L^∞L²}^{1/2}‖v‖_{L^{10}}^{1/2}`, PDE §8.2 at the pairs
  `(10/3, 10/3)` and `(∞, 2)`, and `‖e^{itΔ}f‖_{L^{10}(ℝ × E)} ≤ C‖∇f‖₂` (§3.1).
- *Persistence.* Split `I` at `t₀` and then into at most `2 + (L/η₀)⁵` intervals `I_k` with
  `‖u‖_{L⁵(I_k × E)} ≤ η₀`, ordered outward from `t₀`, and let `t_k` be the endpoint of `I_k`
  nearer to `t₀`. For `y_k = sup_{I_k}‖u(t)‖_{H¹} + ‖⟨∇⟩u‖_{L^{10/3}(I_k × E)}`, PDE §8.2 at the
  pair `(10/3, 10/3)` and its dual, with the last nonlinear bound, gives
  `y_k ≤ C₀‖u(t_k)‖_{H¹} + 3C₀η₀²y_k`, so `y_k ≤ 2C₀‖u(t_k)‖_{H¹}` once `3C₀η₀² ≤ ½`; iterate.
  The absorption needs `y_k < ∞`, which holds on compact `I_k` because
  `|u|²|∇u| ∈ L^∞(I_k; L^{6/5})` and PDE §8.2 includes the endpoint pair `(2, 6)`; exhaust a
  non-compact `I`.
- *Small data.* `x(T) = ‖u‖_{V([t₀,T])}` is finite (`H¹ ⊆ L⁵ ∩ L^{10/3}`), continuous and
  nondecreasing for `T` in the lifespan, `x(t₀) = 0`, and `x(T) ≤ a + 2Cx(T)³` by the Kato
  estimates and the nonlinear bounds. So `x < 2a` while `16Ca² < 1`, and the scattering criterion
  continues `u` across any endpoint of its lifespan inside `I`; the same backward.
- *Criterion.* If `‖u‖_{L⁵([0,T₊) × E)} < ∞`, persistence bounds `‖u(t)‖_{H¹}`, so `T₊ = ∞` by the
  blow-up alternative. Hölder's inequality `‖u‖_{L^{20}L^{10/3}} ≤ ‖u‖_{L^∞L³}^{3/4}‖u‖_{L⁵}^{1/4}`
  and `H¹ ⊆ L³` give `‖u‖_{V([0,∞))} < ∞`, and persistence gives `‖⟨∇⟩u‖_{L^{10/3}([0,∞) × E)} < ∞`.
  So `‖⟨∇⟩F(u)‖_{L^{10/7}([t,∞) × E)} → 0` as `t → ∞`, and NonlinearSchrodingerEquations §1.3 at the
  dual pair `(10/7, 10/7)` gives scattering in `H¹`. Conversely, for large `t₀`,
  `‖e^{i(t−t₀)Δ}u(t₀)‖_{V([t₀,∞))} ≤ ‖e^{itΔ}u₊‖_{V([t₀,∞))} + C‖u(t₀) − e^{it₀Δ}u₊‖_{H¹}` tends to
  `0`, by dominated convergence and the free bound, and small data on `[t₀, ∞)` bounds
  `‖u‖_{L⁵([t₀,∞) × E)}`; on `[0, t₀]` the norm is finite because `H¹ ⊆ L⁵`.
- *Profiles.* For finite `t*`, the maximal solution with `U(t*) = e^{it*Δ}v₀`, by continuity of
  `U` and of the free group in `H¹`. For `t* = ∞`, the contraction for
  `U(t) = e^{itΔ}v₀ + i∫_t^∞ e^{i(t−s)Δ}F(U(s)) ds` on `[a, ∞)`, where
  `‖e^{itΔ}v₀‖_{V([a,∞))} ≤ δ₁`, in the set where `‖U‖_{V([a,∞))} ≤ 2δ₁` and
  `sup_t‖U(t)‖_{H¹} + ‖⟨∇⟩U‖_{L^{10/3}} ≤ 2C₀‖v₀‖_{H¹}`, with the metric of `V`. The set is closed
  for that metric by weak-* compactness, and the Kato estimates hold for `∫_t^∞` by the same proof.
  Uniqueness as in §4.4. For the energy, `‖U(t)‖₄ → 0` because `‖e^{itΔ}v₀‖₄ → 0` (§1.4,
  translation frames) and `H¹ ⊆ L⁴`, while `‖∇U(t)‖₂ → ‖∇v₀‖₂`. The case `t* = −∞` follows by
  conjugation.

Sources: Holmer–Roudenko work in the space `S(Ḣ^{1/2})` of all `Ḣ^{1/2}`-admissible norms, with
Kato's estimate (2.2) (p. 7) and fractional derivatives: Proposition 2.1 (small data, p. 7),
Proposition 2.2 (scattering in `H¹`, p. 8) and Proposition 4.6 (wave operators, pp. 15–16).
Propositions 2.1 and 2.2 put the cubic term in `L^{5/2}_tL^{10/9}_x`, the dual of `(5/3, 10)`,
which is not admissible since `5/3 < 2`; by duality the energy part of that bound would be
`‖e^{itΔ}φ‖_{L^{5/3}L^{10}} ≤ C‖φ‖₂`, which is false. The norm `L^{10/7}_{t,x}` used above repairs
both, and Holmer and Roudenko use it themselves in the proof of Proposition 4.6 (p. 16). That
proof writes the limit of the energy as `½‖ψ⁺‖₂²`, which should be `½‖∇ψ⁺‖₂²`, as in the
statement. Duyckaerts–Holmer–Roudenko rely on Proposition 2.2 (pp. 8 and 16). The two cases of
Kato's estimate above have dual space exponents, so they need neither Kato's nor Foschi's
inhomogeneous estimates.

**Checks.**

- Kato estimates: the decay rates are `3(1/2 − 1/5) = 9/10` and `3(1/2 − 3/10) = 3/5`, and
  Hardy–Littlewood–Sobolev needs `1/5 = 3/10 − (1 − 9/10)` and `1/20 = 9/20 − (1 − 3/5)`.
- Nonlinear bounds: `3/10 = 1/20 + 1/20 + 1/5` and `4/5 = 3/10 + 3/10 + 1/5`;
  `9/20 = 1/5 + 1/5 + 1/20` and `7/10 = 1/5 + 1/5 + 3/10`, which is also the bound in
  `L^{10/7}_{t,x}`. The pair `(10/3, 10/3)` is admissible, `3/5 + 9/10 = 3/2`, and
  `|∇F(u)| ≤ 3|u|²|∇u|`.
- Free bound: `1/5 = ½·(3/10) + ½·(1/10)`; `1/20 = ½·0 + ½·(1/10)` and
  `3/10 = ½·(1/2) + ½·(1/10)`. Both sides are invariant under the cubic scaling of §1.3.
- Criterion: `1/20 = ¾·0 + ¼·(1/5)` and `3/10 = ¾·(1/3) + ¼·(1/5)`.
- `L⁵` alone does not close: the retarded operator `G ↦ ∫_{s<t} e^{i(t−s)Δ}G(s) ds` is not
  bounded from `L^{5/3}_{t,x}` to `L⁵_{t,x}`. Its adjoint, from `L^{5/4}_{t,x}` to `L^{5/2}_{t,x}`,
  maps `1_{[0,1]}(t)h(x)` to `e^{isΔ}H` at times `s < 0`, with `H = ∫₀¹ e^{−itΔ}h dt`. For a
  Gaussian `h`, `‖e^{isΔ}H‖_{5/2}` is bounded below by `c|s|^{−3/10}` for large `|s|`, and
  `(5/2)(3/10) = 3/4 < 1`.

*Needs:* §1.3, §1.4, §3.1; PDE §1.4, §8.2; NonlinearSchrodingerEquations §1.2, §1.3, §3.1,
§§5.1–5.3; Tau Ceti's dispersive estimate and Hardy–Littlewood–Sobolev inequality.

### 5.2 Long-time perturbation for the cubic equation

An **approximate solution** on an interval `I` with **error** `e` is a continuous `ũ : I → H¹`
with `e ∈ L¹(K; L²)` for every compact interval `K ⊆ I` and `‖e‖_{N(I)} < ∞`, such that for one,
hence every, `t₀ ∈ I`

    ũ(t) = e^{i(t−t₀)Δ}ũ(t₀) − i∫_{t₀}^t e^{i(t−s)Δ}(F(ũ(s)) + e(s)) ds   for t ∈ I.

Prove: for `A > 0` there are `ε₁ > 0` and `C`, depending only on `A`, such that, if `ũ` is an
approximate solution on `I` with error `e`, `t₀ ∈ I`, `u₀ ∈ H¹`, `‖ũ‖_{V(I)} ≤ A` and

    ‖e^{i(t−t₀)Δ}(u₀ − ũ(t₀))‖_{V(I)} + ‖e‖_{N(I)} ≤ ε ≤ ε₁,

then the maximal `H¹` solution `u` with `u(t₀) = u₀` lives on `I`, `‖u − ũ‖_{V(I)} ≤ Cε` and
`sup_I‖u(t)‖_{H¹} ≤ C‖u₀‖_{H¹}`. The interval `I` may be unbounded, and `t₀` need not be an
endpoint.

Route: own, in the norms of §5.1. Split `I` at `t₀` and then into at most
`2 + (A/η)⁵ + (A/η)^{20}` intervals `I_j` on which both norms of `ũ` in `V` are at most `η`,
ordered outward from `t₀`, and let `t_j` be the endpoint of `I_j` nearer to `t₀`. Let
`w = u − ũ`, `x_j = ‖w‖_{V(I_j)}` and `a_j = ‖e^{i(t−t_j)Δ}w(t_j)‖_{V(I)}`.
1. On `I_j`, the Duhamel formula from `t_j`, the Kato estimates and
   `|F(ũ + w) − F(ũ)| ≤ C(|ũ|²|w| + |w|³)` give `x_j ≤ a_j + Cε + C(η²x_j + x_j³)`. For
   `Cη² ≤ ¼` and `a_j + Cε` small, continuity in the far endpoint gives `x_j ≤ 2(a_j + Cε)`. The
   norm is finite on compact parts of the lifespan because `u` and `ũ` are continuous into `H¹`.
2. The Duhamel formula from `t₀` and the second Kato estimate give
   `a_{j+1} ≤ ε + C Σ_{k≤j}(η²x_k + x_k³ + ‖e‖_{N(I_k)})`, so `a_j + x_j ≤ C^jε` by induction, and
   `ε₁(A)` small keeps the smallness of step 1 at every `j`.
3. The bound `‖u‖_{L⁵} ≤ A + Cε` on every part of `I` inside the lifespan keeps `u` alive on `I`
   by the scattering criterion of §5.1, and persistence of regularity gives the `H¹` bound.

Sources: Holmer–Roudenko, Proposition 2.3 (pp. 8–10), work forward in time in `S(Ḣ^{1/2})` and
conclude only `‖u‖_{S(Ḣ^{1/2})} ≤ c(A)`, although their Proposition 5.4 uses the bound on
`u − ũ` that the proof gives. The proof:
1. partitions `[t₀, ∞)` into intervals with `‖ũ‖_{S(Ḣ^{1/2}; I_j)} ≤ δ`, which cannot be
   arranged, because the member `L^∞_tL³_x` of the norm does not shrink when an interval is split;
   only the member `L^{20}_tL^{10/3}_x` is used, and that one can be made small;
2. treats only `[t₀, ∞)`, assumes `u` global, and does not supply the finiteness that the
   continuity argument needs on the last, unbounded interval;
3. uses the member `(∞, 3)` of Kato's estimate (2.2) and an estimate from `L^{10/3}_tL^{5/4}_x` to
   `L^{20}_tL^{10/3}_x`, whose space exponents are not dual; both rest on Foschi's inhomogeneous
   estimates and do not follow from the dispersive estimate.

The two norms of `N`, each matched with one norm of `V`, avoid all three.

**Checks.**

- `ũ = 0`, `e = 0`: the hypotheses reduce to `‖e^{i(t−t₀)Δ}u₀‖_{V(I)} ≤ ε`, and the conclusion
  `‖u‖_{V(I)} ≤ Cε` is the small-data statement of §5.1 with a worse constant.
- The constants depend on `A` only, through the number of intervals: not on the length of `I`, on
  `sup_I‖ũ(t)‖_{H¹}` or on `‖u₀ − ũ(t₀)‖_{H¹}`. The error is linear in `ε`, unlike the power
  `c < 1` of §4.3.
- `|F(a) − F(b)| ≤ (|a|² + |a||b| + |b|²)|a − b|`, and with `a = ũ + w`, `b = ũ` this is at most
  `C(|ũ|²|w| + |w|³)`.

*Needs:* §5.1.

### 5.3 The wave equation: solutions and the local theory

In §§5.3–5.6, `d ∈ {3, 4, 5}`, `μ = ±1`, `p* = (d + 2)/(d − 2)`, `F(u) = μ|u|^{4/(d−2)}u` and
`‖u‖_{X(I)} = ‖u‖_{L^{p*}(I; L^{2p*})}`, as in the Conventions. `S(t)` is the free wave group on
`Ḣ¹ × L²`,

    S(t)(f, g) = (cos(tD)f + D⁻¹sin(tD)g, −D sin(tD)f + cos(tD)g),

and `[·]₁` is the first component. A **solution** of `(NLW)` on an interval `I` is a pair of
continuous maps `u : I → Ḣ¹` and `v : I → L²` with `‖u‖_{X(K)} < ∞` for every compact interval
`K ⊆ I`, such that for one, hence every, `t₀ ∈ I`

    (u(t), v(t)) = S(t − t₀)(u(t₀), v(t₀)) − ∫_{t₀}^t S(t − s)(0, F(u(s))) ds   for t ∈ I.

The integral converges in `Ḣ¹ × L²` because `‖F(u)‖_{L¹(K; L²)} = ‖u‖_{X(K)}^{p*}`. This is
Kenig–Merle's Definition 2.13 (p. 10) with `X` in place of their norms with half a derivative, and
with compact subintervals; by their Remark 2.8 (p. 8) and the note after Definition 2.13, their
solutions lie in `X` on compact subintervals. Kenig's Definition 1.3 (CBMS, p. 2) uses the norms
with half a derivative; his Claim 1.20 and Lemma 1.21 (p. 10) show that `L⁵L^{10}` suffices for
`d = 3`. Prove:
- **base points and symmetries**: the definition does not depend on `t₀`; restrictions, time
  translates, `(u(−t), −v(−t))` on `−I`, `(conj u, conj v)` and the scalings of §1.3 are
  solutions, and real data give real solutions;
- **Strichartz estimates**: for `t₀ ∈ I`, an interval `J ⊆ I` and every wave-admissible pair
  `(q, r)` with `s(q, r) = 1`, in particular the pair of `X`:
  - `‖[S(t − t₀)(f, g)]₁‖_{L^q(I; L^r)} ≤ C(‖∇f‖₂ + ‖g‖₂)`;
  - `Φ(t) = ∫_{t₀}^t S(t − s)(0, G(s)) ds` is continuous into `Ḣ¹ × L²`, and
    `sup_I‖Φ(t)‖_{Ḣ¹×L²} + ‖[Φ]₁‖_{L^q(I; L^r)} ≤ C‖G‖_{L¹(I; L²)}`; the same with `∫_J` in place
    of `∫_{t₀}^t` and `‖G‖_{L¹(J; L²)}` on the right;
- **nonlinear bounds**: `‖F(u)‖_{L¹(I; L²)} = ‖u‖_{X(I)}^{p*}` and
  `‖F(u) − F(w)‖_{L¹(I; L²)} ≤ C(‖u‖_{X(I)} + ‖w‖_{X(I)})^{4/(d−2)}‖u − w‖_{X(I)}`;
- **local existence**: there is `δ = δ(d) > 0` such that, if `t₀ ∈ I` and
  `‖[S(t − t₀)(u₀, u₁)]₁‖_{X(I)} ≤ δ`, there is a solution on `I` with
  `(u(t₀), v(t₀)) = (u₀, u₁)` and `‖u‖_{X(I)} ≤ 2δ`. Every datum meets the hypothesis on some
  interval around `t₀`, and on `I = ℝ` when `‖∇u₀‖₂ + ‖u₁‖₂ ≤ δ₀(d)`;
- **uniqueness and maximal solutions**: two solutions on `I` that agree at one time agree on `I`,
  and the solutions with data `(u₀, u₁)` at `t₀` glue to a **maximal solution** on
  `(t₀ − T₋, t₀ + T₊)`;
- **the blow-up criterion**: `T₊ < ∞` forces `‖u‖_{X([t₀,t₀+T₊))} = ∞`, and the same backward;
- **comparison of norms**: on any interval `J`,
  `‖u‖_{L^{2(d+1)/(d−2)}(J × E)} ≤ ‖u‖_{X(J)}^θ‖u‖_{L^∞(J; L^{2*})}^{1−θ}` with
  `θ = (d + 2)/(2(d + 1))`. Conversely, a solution on `J` with
  `sup_J(‖∇u(t)‖₂ + ‖v(t)‖₂) ≤ A` and `‖u‖_{L^{2(d+1)/(d−2)}(J × E)} ≤ L` has
  `‖u‖_{X(J)} ≤ C(d, A, L)`;
- **distributional solutions**: if `u : I → Ḣ¹` and `v : I → L²` are continuous,
  `‖u‖_{X(K)} < ∞` for compact `K ⊆ I`, and `∂ₜu = v` and `∂ₜv = Δu − F(u)` in the sense of
  distributions on the interior of `I` with values in `E`-distributions, then `(u, v)` is a
  solution on `I`;
- **agreement with SemilinearWaveEquations**: for `(u₀, u₁) ∈ H¹ × L²` and `t₀ = 0`, the maximal
  solution has `u` continuous into `H¹` and differentiable into `L²` with derivative `v`. Its
  lifespan in each time direction is that of the maximal solution of SemilinearWaveEquations §2.2,
  the two coincide, and `IsWaveSolutionOn μ (Ioo (−T₋) T₊) u v` holds.

Route:
- *Strichartz estimates.* PDE §8.3 with `s = 1`, through `cos(tD) = ½(e^{itD} + e^{−itD})` and
  `D⁻¹sin(tD)`. The forcing by Minkowski's integral inequality: for each `s`,
  `t ↦ 1_{s<t}S(t − s)(0, G(s))` is a free wave cut off in time, and the cut-off does not increase
  the norm, so no Christ–Kiselev lemma is needed for forcing in `L¹L²`. The energy part is the
  unitarity of `S(t)` (§1.1).
- *Nonlinear bounds.* Hölder's inequality with `|F(z) − F(w)| ≤ C(|z| + |w|)^{4/(d−2)}|z − w|`.
- *Local existence and uniqueness.* The contraction of Kenig–Merle's Theorem 2.7 (p. 6, sketch
  pp. 6–8), run in `X` alone: `Ψ(w)(t) = [S(t − t₀)(u₀, u₁)]₁ − ∫_{t₀}^t [S(t − s)(0, F(w(s)))]₁ ds`
  maps `{‖w‖_{X(I)} ≤ 2δ}` into itself and contracts when `C(4δ)^{4/(d−2)} ≤ ½`. No derivative
  falls on `F`, so `δ` depends only on `d`; Kenig–Merle's `δ(A)` comes from their norm with half a
  derivative. Every datum: dominated convergence, because `‖[S(t)(f, g)]₁‖_{X(ℝ)} < ∞` (§3.3).
  Uniqueness: split a compact `K` into intervals on which both solutions have small `X` norm, and
  absorb the difference.
- *Blow-up criterion.* If `‖u‖_{X([t₀,t₀+T₊))} < ∞`, then `F(u) ∈ L¹L²` there, so
  `S(−t)(u(t), v(t))` converges in `Ḣ¹ × L²` as `t → t₀ + T₊`, and the free evolutions from times
  close to `t₀ + T₊` have `X` norm at most `δ` on an interval reaching past `t₀ + T₊`; local
  existence and uniqueness continue `u`. Kenig–Merle's Lemma 2.15 (p. 11) states the criterion in
  their norm `L^{2(d+1)/(d−2)}_{t,x}`, and Kenig's (1.17) (CBMS, p. 9) in `X` for `d = 3`.
- *Comparison.* The first bound is Hölder's inequality. For the second, Hölder's inequality gives
  `‖F(u)‖_{L¹L²} ≤ ‖u‖_{L^{2(d+1)/(d−2)}_{t,x}}^a‖u‖_{L^{q₂}L^{r₂}}^b` with
  `(a, b, q₂, r₂) = (2, 3, 4, 12)`, `(5/3, 4/3, 2, 8)` and `(2/3, 5/3, 2, 5)` for `d = 3, 4, 5`,
  where `(q₂, r₂)` is wave-admissible with `s = 1`. Split `J` into at most
  `1 + (L/η)^{2(d+1)/(d−2)}` intervals `J_k` with `‖u‖_{L^{2(d+1)/(d−2)}(J_k × E)} ≤ η`. On
  `J_k`, `y_k = ‖u‖_{X(J_k)} + ‖u‖_{L^{q₂}(J_k; L^{r₂})}` is finite when `J_k` is compact and
  satisfies `y_k ≤ CA + Cη^a y_k^b`, so `y_k ≤ 2CA` by continuity in the right endpoint once
  `η = η(d, A)` is small. Sum over `k`, and exhaust a non-compact `J`.
- *Distributional solutions.* The right side of the Duhamel formula from `t₀` is a distributional
  solution of the linear equation with forcing `−F(u) ∈ L¹_loc L²` and the same data at `t₀`, so
  it equals `(u, v)` by the uniqueness of energy-class solutions of the linear equation
  (PDE §8.3). Kenig's Lemma 1.21 (CBMS, pp. 10–12) proves the case `d = 3` with a dual test
  function.
- *Agreement.* For `u₀ ∈ L²`, the first component of the Duhamel formula is continuous into `L²` and
  differentiable there with derivative `v`, because `D⁻¹sin(tD)` is bounded on `L²` with norm at
  most `|t|`; so `u` is continuous into `H¹`. By the comparison of norms, `u` is a solution in the
  sense of SemilinearWaveEquations §1.1 on compact parts of its lifespan, and
  SemilinearWaveEquations §2.2's uniqueness among those solutions identifies the two, backward
  through `(u(−t), −v(−t))`. The lifespans agree:
  - if the solution of SemilinearWaveEquations §2.2 stopped first, at `T`, then `u` would have
    finite norm `L^{2(d+1)/(d−2)}` on `[0, T]`, against SemilinearWaveEquations §2.2's blow-up
    criterion;
  - if the solution here stopped first, at `T₊`, the solution of SemilinearWaveEquations §2.2 would
    be bounded in energy with finite norm `L^{2(d+1)/(d−2)}` on `[0, T₊]`, so `‖u‖_{X([0,T₊))} < ∞`
    by the converse comparison, against the blow-up criterion above.

  `IsWaveSolutionOn` then holds: its weak formulation is the second component of the Duhamel
  formula tested against Schwartz functions.

Sources: Kenig–Merle 2008, Lemma 2.1 (p. 4), Theorem 2.7 (p. 6), Remarks 2.8 (p. 8) and 2.10–2.11
(p. 9), Definition 2.13 (p. 10) and Lemma 2.15 (p. 11); Kenig's CBMS lectures, Theorem 1.4 and
Remarks 1.5–1.10 (pp. 2–4), (1.17) (p. 9), and Claims 1.19–1.20 and Lemma 1.21 (pp. 10–12).
Kenig–Merle's display of the free solution (p. 4) has `(−Δ)^{1/2}sin(t√−Δ)w₁` for
`(−Δ)^{−1/2}sin(t√−Δ)w₁`, and Definition 2.13 writes `S(t)` for `S(t − t₀)`; neither affects the
estimates.

**Checks.**

- Hölder's inequality in the nonlinear bound: `1 = p*·(d − 2)/(d + 2)` in time and
  `1/2 = p*·(d − 2)/(2(d + 2))` in space.
- `θ`: `(d − 2)/(2(d + 1)) = θ(d − 2)/(d + 2)` in time, and after dividing by `(d − 2)/2`,
  `1/(d + 1) = θ/(d + 2) + (1 − θ)/d` in space; `θ = 5/8, 3/5, 7/12` for `d = 3, 4, 5`.
- The converse comparison:
  - `d = 3`: `1 = 2/8 + 3/4` and `1/2 = 2/8 + 3/12`; `(4, 12)` has
    `s = 3/2 − 1/4 − 1/4 = 1` and `1/4 + 1/12 ≤ 1/2`;
  - `d = 4`, where the norm is `L⁵_{t,x}`: `1 = (5/3)/5 + (4/3)/2` and
    `1/2 = (5/3)/5 + (4/3)/8`; `(2, 8)` has `s = 2 − 1/2 − 1/2 = 1` and `1/2 + 3/16 ≤ 3/4`;
  - `d = 5`, where the norm is `L⁴_{t,x}`: `1 = (2/3)/4 + (5/3)/2` and
    `1/2 = (2/3)/4 + (5/3)/5`; `(2, 5)` has `s = 5/2 − 1 − 1/2 = 1` and `1/2 + 2/5 ≤ 1`.

  PDE §8.3 includes the pairs with `q = 2` for `d ≥ 4`.
- Real data: `S(t)` maps real pairs to real pairs and `F` maps real functions to real functions,
  so the contraction preserves the real subspace.

*Needs:* §1.1, §1.3, §3.3; PDE §8.3; SemilinearWaveEquations §1.1, §2.2.

### 5.4 The wave equation: long-time perturbation, scattering and nonlinear profiles

An **approximate solution** on `I` with **error** `e` is a pair `(ũ, ṽ)` of continuous maps into
`Ḣ¹` and `L²` with `‖ũ‖_{X(K)} < ∞` for compact `K ⊆ I` and `e ∈ L¹(I; L²)`, such that for one,
hence every, `t₀ ∈ I`

    (ũ(t), ṽ(t)) = S(t − t₀)(ũ(t₀), ṽ(t₀)) − ∫_{t₀}^t S(t − s)(0, F(ũ(s)) − e(s)) ds,

that is, `∂ₜ²ũ − Δũ + F(ũ) = e`. Prove: for `L > 0` there are `ε₁ > 0` and `C`, depending only on
`d` and `L`, such that, if `(ũ, ṽ)` is an approximate solution on `I` with error `e`, `t₀ ∈ I`,
`(u₀, u₁) ∈ Ḣ¹ × L²`, `‖ũ‖_{X(I)} ≤ L` and

    ‖[S(t − t₀)(u₀ − ũ(t₀), u₁ − ṽ(t₀))]₁‖_{X(I)} + ‖e‖_{L¹(I; L²)} ≤ ε ≤ ε₁,

then the maximal solution `(u, v)` with data `(u₀, u₁)` at `t₀` lives on `I`,
`‖u − ũ‖_{X(I)} ≤ Cε`, and for `t ∈ I`

    ‖(u(t), v(t)) − (ũ(t), ṽ(t)) − S(t − t₀)(u₀ − ũ(t₀), u₁ − ṽ(t₀))‖_{Ḣ¹×L²} ≤ Cε.

Also prove:
- **continuous dependence**: let `(u, v)` be the maximal solution from `(u₀, u₁)` at `t₀` and
  `K ∋ t₀` a compact interval of its lifespan. There are `ε₀ > 0` and `C`, depending on `d` and
  `‖u‖_{X(K)}`, such that every datum `(w₀, w₁)` with
  `ρ = ‖∇(w₀ − u₀)‖₂ + ‖w₁ − u₁‖₂ ≤ ε₀` has its maximal solution `(w, z)` defined on `K`, with
  `sup_K‖(w − u, z − v)(t)‖_{Ḣ¹×L²} + ‖w − u‖_{X(K)} ≤ Cρ`;
- **closure**: if solutions `(u_j, v_j)` on `I` satisfy `‖u_j‖_{L^{2(d+1)/(d−2)}(I × E)} ≤ B` and
  converge to `(u, v)` in `Ḣ¹ × L²` uniformly on `I`, then `(u, v)` is a solution on `I`;
- **the scattering criterion**: for the maximal solution from data at `0`,
  `‖u‖_{X([0,T₊))} < ∞` exactly when `T₊ = ∞` and there is `(u₀⁺, u₁⁺) ∈ Ḣ¹ × L²` with
  `‖(u(t), v(t)) − S(t)(u₀⁺, u₁⁺)‖_{Ḣ¹×L²} → 0`. Then
  `(u₀⁺, u₁⁺) = (u₀, u₁) − ∫_0^∞ S(−s)(0, F(u(s))) ds`, and for `H¹ × L²` data this is
  `ScattersInEnergySpace atTop u v`; the same backward, with `atBot`;
- **nonlinear profiles**: for `(v₀, v₁) ∈ Ḣ¹ × L²` and `t_n → t* ∈ [−∞, ∞]` there is a unique
  maximal solution `(U, V)` whose lifespan contains `t*`, or a half-line `[a, ∞)` when `t* = ∞`
  (and `(−∞, a]` when `t* = −∞`), with `‖(U, V)(t_n) − S(t_n)(v₀, v₁)‖_{Ḣ¹×L²} → 0`. When
  `t* = ±∞` it scatters to `(v₀, v₁)` as `t → t*`, and `E(U, V) = ½(‖∇v₀‖₂² + ‖v₁‖₂²)`.

Route:
- *Stability.* Own, in `X` with errors in `L¹L²`. Split `I` at `t₀` and then into at most
  `2 + (L/η)^{p*}` intervals `I_j` with `‖ũ‖_{X(I_j)} ≤ η`, ordered outward from `t₀`, with
  `t_j` the endpoint of `I_j` nearer to `t₀`. For `w = u − ũ`, `x_j = ‖w‖_{X(I_j)}` and
  `a_j = ‖[S(t − t_j)(w(t_j), v(t_j) − ṽ(t_j))]₁‖_{X(I)}`, §5.3 gives
  `x_j ≤ a_j + Cε + C(η^{4/(d−2)} + x_j^{4/(d−2)})x_j`. The cross term `Cη^{4/(d−2)}x_j` is
  absorbed for `η = η(d)` small, and continuity in the far endpoint gives `x_j ≤ 2(a_j + Cε)`
  while `a_j + ε` is small. The estimate for `∫_J` in §5.3 applied to the Duhamel formula from
  `t₀` gives `a_{j+1} ≤ ε + C Σ_{k≤j}(‖F(ũ + w) − F(ũ)‖_{L¹(I_k; L²)} + ‖e‖_{L¹(I_k; L²)})`, so
  `a_j + x_j ≤ C^jε`. The bound in `Ḣ¹ × L²` is the Duhamel formula for the difference, and `u`
  lives on `I` by the blow-up criterion.
- *Continuous dependence.* Stability with `(ũ, ṽ) = (u, v)` and `e = 0` on `K`, since the free
  evolution of the difference of the data has `X(ℝ)` norm at most `Cρ` (§3.3).
- *Closure.* `‖u_j‖_{X(I)}` is bounded uniformly by the comparison of §5.3, because the energy
  norms are bounded uniformly. For a compact `K ⊆ I` and `t₀ ∈ K`, stability with
  `(ũ, ṽ) = (u_j, v_j)` and the data `(u, v)(t₀)` shows that, for large `j`, the solution from
  `(u, v)(t₀)` lives on `K` and is the uniform limit of `(u_j, v_j)` there, so it is `(u, v)`.
- *Criterion.* As in §4.4 with forcing in `L¹L²`: `S(−t)(u(t), v(t))` is Cauchy in `Ḣ¹ × L²` when
  `F(u) ∈ L¹([0, ∞); L²)`, and conversely the free evolution from a late time has small `X` norm
  on `[t₀, ∞)`. The functions `waveProfile (±1) t (u t) (v t)`, the profiles of
  SemilinearWaveEquations §1.3, are the Fourier transforms of
  `e^{±itD}(Du(t) ± iv(t))`, which converge in `L²` exactly when `S(−t)(u(t), v(t))` converges in
  `Ḣ¹ × L²`.
- *Profiles.* As in §4.4: for finite `t*`, the maximal solution with data `S(t*)(v₀, v₁)` at `t*`;
  for `t* = ∞`, the contraction in `X([a, ∞))` for
  `(U, V)(t) = S(t)(v₀, v₁) + ∫_t^∞ S(t − s)(0, F(U(s))) ds`. For the energy,
  `‖U(t)‖_{2*} → 0` because `‖[S(t)(v₀, v₁)]₁‖_{2*} → 0` (§1.4, wave frames).

Sources: Kenig–Merle 2008, Remark 2.14 (pp. 10–11, closure), Definition 2.18 and Remark 2.19
(p. 12, profiles), Theorem 2.20 (pp. 12–13), Remark 2.21 (pp. 13–14) and Remark 2.22 (p. 14,
scattering); Kenig's CBMS lectures, Theorem 1.12 (p. 5, proof pp. 5–8) and Claim 1.19 (p. 10).
Kenig–Merle's Theorem 2.20 states stability in their norms with the conclusion `C(A′ + ε)`, where
`A′` bounds the difference of the data, and gives no proof ("analogous" to Kenig–Merle 2006,
Theorem 2.14, whose gap is described in §4.3). Kenig proves it for `d = 3` with the bound
`C(A′ + ε^α)`, `0 < α < 1`. In `X` with errors in `L¹L²` no derivative falls on `F`, so the cross
term is small with `η` and the bound is linear in `ε`. Remark 2.21 states the Lipschitz bound of
continuous dependence and derives it from Theorem 2.20 with `A′ = 2Ã`, which bounds the
difference only by `C(A′ + ε)`; the linear bound here gives it.

**Checks.**

- `ũ = 0`, `e = 0`: the conclusion is the local existence of §5.3, with `‖u‖_{X(I)} ≤ Cε`; with
  `ũ` a solution and the same data, it is uniqueness.
- The number of intervals: `‖ũ‖_{X(I)}^{p*} = Σ_j‖ũ‖_{X(I_j)}^{p*}` for intervals with disjoint
  interiors, so on each side of `t₀` at most `(L/η)^{p*}` of them have norm exactly `η`, and `η`
  depends only on `d`.
- The sign of the final-value problem: `S(−t)(U, V)(t) = (v₀, v₁) + ∫_t^∞ S(−s)(0, F(U(s))) ds`
  tends to `(v₀, v₁)`.
- A profile with `t* = ±∞` has the energy of the profiles of §3.3 that leave to `t = ±∞`.

*Needs:* §1.1, §1.4, §3.3, §5.3; SemilinearWaveEquations §1.3.

### 5.5 The wave equation: regularity, conservation laws and finite speed

Prove, for solutions in the sense of §5.3:
- **persistence of regularity**: if `(u(t₀), v(t₀)) ∈ (Ḣ¹ ∩ Ḣ²) × H¹`, then `(u, v)` is
  continuous into `(Ḣ¹ ∩ Ḣ²) × H¹` on its lifespan and `‖∇u‖_{X(K)} < ∞` for compact `K`. Such a
  solution is **strong**: `u` is continuously differentiable into `Ḣ¹` and `v` into `L²`,
  `∂ₜu = v`, `∂ₜv = Δu − F(u)` in `L²`, `u ∈ H²_loc` on `E × I°`, and `(NLW)` holds almost
  everywhere;
- **energy and momentum**: `E(u(t), v(t))` and `P(u(t), v(t)) = Re∫ v̄∇u` are constant on the
  lifespan. For strong solutions the **local energy identity** `∂ₜe = Σ_j ∂_j Re(v̄∂_ju)` holds in
  `L¹_loc`, with `e = ½|v|² + ½|∇u|² + (μ/2*)|u|^{2*}`;
- **finite speed of propagation**: if two solutions on `I` have data at `t₀` that agree on the
  ball `B(x₀, a)`, they agree on `{(x, t) : t ∈ I, |x − x₀| < a − |t − t₀|}`; if the data agree
  outside `B̄(x₀, b)`, they agree on `{(x, t) : t ∈ I, |x − x₀| > b + |t − t₀|}`;
- **exterior smallness**: there is `ε₀(d) > 0` such that, if `∫_{|x|≥M}(|∇u₀|² + |u₁|²) ≤ ε ≤ ε₀`
  for some `M > 0`, the maximal solution from `(u₀, u₁)` at `0` satisfies
  `∫_{|x|≥3M/2+|t|}(|∇u|² + |v|² + |u|^{2*}) ≤ Cε` at every time `t` of its lifespan.

Route:
- *Persistence.* `∇u` solves the linear equation with forcing `−∇F(u)`, and by the chain rule of
  §4.1 and Hölder's inequality
  `‖∇F(u)‖_{L¹(J; L²)} ≤ C‖u‖_{X(J)}^{4/(d−2)}‖∇u‖_{X(J)}`. Run the contraction of §5.3 also for
  `∇u` on intervals `J` where `‖u‖_{X(J)}` is small, and cover a compact `K` by finitely many of
  them. Then `F(u)` is continuous into `L²`, because `Ḣ¹ ∩ Ḣ² ⊆ L^{2p*}`, and the equation holds
  in `L²`.
- *Conservation laws.* For strong solutions, compute `∂ₜe` and the analogous identity for
  `Re(v̄∂_ju)`, and integrate in `x`. For general data, approximate `(u, v)(t₀)` in `Ḣ¹ × L²` by
  data in `(Ḣ¹ ∩ Ḣ²) × H¹` (Schwartz functions, §1.1) and pass to the limit with continuous
  dependence (§5.4) and the continuity of `E` on `Ḣ¹ × L²` (§4.1), as Kenig–Merle's proof of
  Remark 2.16 does. For `H¹ × L²` data, conservation of energy is also SemilinearWaveEquations §3.1.
- *Finite speed.* Kenig–Merle's proof: the Picard iterates of the contraction of §5.3 agree on the
  cone by induction, by the finite speed of propagation for the linear equation. The latter is
  SemilinearWaveEquations §1.2 for `C²` solutions, extended to data in `Ḣ¹ × L²` and forcing in
  `L¹L²` by density and the energy estimate. Iterate over finitely many subintervals of a compact
  interval on which the free evolutions are small.
- *Exterior smallness.* Kenig–Merle's proof: with `Ψ_M` equal to `0` on `|x| ≤ M` and to `1` on
  `|x| ≥ 3M/2`, and `|∇Ψ_M| ≤ C/M`, the data `(Ψ_Mu₀, Ψ_Mu₁)` have norm at most `Cε^{1/2}` by the
  exterior Hardy bound of §1.2. They give a global small solution (§5.3), which agrees with `u`
  on `|x| > 3M/2 + |t|` by finite speed, in both time directions.

Sources: Kenig–Merle 2008, Remark 2.9 (p. 8, persistence, with `µ = 1`), Remark 2.12 (pp. 9–10,
finite speed), Remark 2.16 with (2.2)–(2.3) (p. 11, energy and momentum) and Lemma 2.17 (p. 12,
exterior smallness, forward in time); Kenig's CBMS lectures, Remark 1.15, Lemma 1.16 and
Remark 1.18 (pp. 8–9). Kenig–Merle treat real solutions, for which the momentum density is
`∂ₜu∇u`. Remark 2.12 writes the cones as `∪_{0≤t≤a} B(x₀, a − t) × (a − t)`, where the second
factor should be `{t}`, and its Duhamel term has the sign opposite to the formula of p. 4. Lemma
2.17 assumes a bound on `∫_{|x|≥M}|u₀|²|x|⁻²` as well; the exterior Hardy bound makes it
redundant.

**Checks.**

- The local energy identity: `∂ₜe = Re(v̄∂ₜv) + Re(∇ū·∇v) + μ|u|^{4/(d−2)}Re(ūv)`; with
  `∂ₜv = Δu − F(u)` the last term cancels and the rest is `Σ_j ∂_j Re(v̄∂_ju)`.
- Hölder's inequality in the persistence bound: `1 = (4/(d − 2))·(d − 2)/(d + 2) + (d − 2)/(d + 2)`
  in time and `1/2 = (4/(d − 2))·(d − 2)/(2(d + 2)) + (d − 2)/(2(d + 2))` in space.
- `Ḣ¹ ∩ Ḣ² ⊆ L^{2p*}`: `2p* = 10, 6, 14/3` is the Sobolev exponent of `Ḣ^s` with
  `s = 6/5, 4/3, 10/7 ∈ [1, 2]` for `d = 3, 4, 5`.
- The cut-off error: `‖u₀∇Ψ_M‖₂² ≤ (C/M)²∫_{M≤|x|≤3M/2}|u₀|² ≤ (3C/2)²∫_{|x|≥M}|u₀|²|x|⁻²`.

*Needs:* §1.1, §1.2, §4.1, §5.3, §5.4; SemilinearWaveEquations §1.2, §3.1.

### 5.6 The trace lemma and Lorentz transformations

Fix a unit vector `ω ∈ E` and write `x₁ = ⟪x, ω⟫` and `x′ = x − x₁ω`. For `|l| < 1` let
`γ = (1 − l²)^{−1/2}` and let `Λ_l` be the linear map of `E × ℝ` given by

    Λ_l(x, t) = (x′ + γ(x₁ − lt)ω, γ(t − lx₁)).

It has determinant `1`, preserves `t² − |x|²`, and `Λ_l⁻¹ = Λ_{−l}`. For a function `u` on a set
`Ω ⊆ E × ℝ` let `u_l = u∘Λ_l` on `Λ_l⁻¹(Ω)`; this is Kenig–Merle's (4.5) (p. 23), with `d` for
`l`. Prove:
- **the trace lemma**: let `|l| < 1` and `c_l = ((1 + |l|)/(1 − |l|))^{1/4}`. For data
  `(w₀, w₁) ∈ Ḣ¹ × L²` and `h ∈ L¹(ℝ; L²)`, the solution `w` of `∂ₜ²w − Δw = h` with
  `(w, ∂ₜw)(0) = (w₀, w₁)` satisfies, for every `t ∈ ℝ`,

      ‖(∇w)∘Λ_l(·, t)‖₂ + ‖(∂ₜw)∘Λ_l(·, t)‖₂ ≤ 2c_l(‖∇w₀‖₂ + ‖w₁‖₂ + ‖h‖_{L¹(ℝ; L²)}).

  The traces on the hyperplanes `Λ_l(E × {t})` are defined by density from Schwartz data and
  smooth compactly supported `h`, and they are continuous in `t` into `L²`. For a solution
  `(u, v)` on a compact interval `K` this applies to the `w` with data `(u, v)(t₀)` and
  `h = −F(u)1_K`, which equals `u` on `E × K`;
- **boosts of strong solutions**: if `(u, v)` is a strong solution on `I` (§5.5), then `u_l` lies
  in `H²_loc` on `Λ_l⁻¹(E × I°)`, satisfies `(NLW)` almost everywhere there, and satisfies the
  local energy identity there;
- **boosts of solutions**: if `(u, v)` is a solution on `I`, then `u_l ∈ H¹_loc` on
  `Λ_l⁻¹(E × I°)`, and `u_l` satisfies `(NLW)` and the local energy identity in the sense of
  distributions there;
- **the backward cone**: let `(u, v)` be a solution on `[−1, 0)` with `u(t)` and `v(t)` supported
  in `B̄(0, |t|)` for every `t`, and let `0 < l < 1/4`. Let `z = u_l` on
  `{(x, t) : −1/2 ≤ t < 0, |x| ≤ |t|}` and `z = 0` on the rest of `E × [−1/2, 0)`. Then
  `(z, ∂ₜz)` is a solution on `[−1/2, 0)`, supported in `{|x| ≤ |t|}`, and for `0 < ε₀ ≤ 1/2`

      ‖z‖_{L^{2(d+1)/(d−2)}(E × [−1/2, −ε₀])} ≤ ‖u‖_{L^{2(d+1)/(d−2)}(E × [−1, −(√15/5)ε₀])}.

Route:
- *Trace lemma.* For a half-wave `e^{±isD}f`, the trace at time `t` is, as a function of `x`, the
  inverse Fourier transform in the variables `(η₁, ξ′)`, `η₁ = γ(ξ₁ ∓ l|ξ|)`, of
  `e^{2πitγ(±|ξ| − lξ₁)}𝓕f(ξ)` divided by the Jacobian `∂η₁/∂ξ₁ = γ(1 ∓ lξ₁/|ξ|)`. For each `ξ′` the
  map `ξ₁ ↦ η₁` is an increasing bijection of `ℝ`, and the Jacobian is at least
  `γ(1 − |l|) = c_l^{−2}`, so Plancherel bounds the trace by `c_l‖f‖₂`. The derivatives `∂_jw` and
  `∂ₜw` are sums of two half-waves whose data have total size at most `‖∇w₀‖₂ + ‖w₁‖₂`, through the
  multipliers `ξ_j/|ξ|`, which have norm `1` on `L²`. For the forcing, write the Duhamel term at a
  point with time coordinate `τ` as `∫ 1_{0<s<τ} w_s ds`, where `w_s` is the free wave with data
  `(0, h(s))` at time `s` (and `1_{τ<s<0}` with a sign when `τ < 0`); the indicator does not
  increase the `L²` norm of the trace, and Minkowski's integral inequality gives the bound, with no
  boundary term.
- *Boosts of strong solutions.* `(∂ₜ² − Δ)(u∘Λ_l) = ((∂ₜ² − Δ)u)∘Λ_l` for `u ∈ H²_loc`, because
  `Λ_l` preserves `t² − |x|²`, and `F` acts pointwise; `Λ_l` preserves `H^k_loc` and null sets
  (Mathlib's `MeasureTheory.Measure.addHaar_preimage_linearMap`). The local energy identity follows
  from the equation by the computation of §5.5, which needs `H²_loc`, the equation almost everywhere
  and `u_l ∈ L^{2(d+1)/(d−2)}_loc`; the last holds because `Λ_l` preserves volume and
  `u ∈ L^{2(d+1)/(d−2)}_loc` by the comparison of §5.3, and `∂ₜu_l ∈ L^{2(d+1)/(d−1)}_loc` by
  Sobolev's inequality in `d + 1` variables (PDE §1.4) makes `|u_l|^{2*−1}∂ₜu_l` integrable.
- *Boosts of solutions.* Approximate the data at a time of `I` by data in `(Ḣ¹ ∩ Ḣ²) × H¹`. On
  compact intervals the strong solutions converge in `C(Ḣ¹ × L²)` and in `X` (§5.4), so their
  boosts converge in `H¹_loc` by the trace lemma, and in `L^{2(d+1)/(d−2)}_loc` by the comparison
  of §5.3; both identities pass to the limit.
- *Backward cone.* Kenig–Merle's argument. For `−1/2 ≤ t ≤ −ε₀` and `|x| ≤ |t|`, the time of
  `Λ_l(x, t)` lies in `[γ(1 + l)t, γ(1 − l)t] ⊆ [−1, −(√15/5)ε₀]`, and `Λ_l` maps the cone
  `{|x| ≤ −t}` into itself, so `z` is defined and vanishes on `|x| = |t|`. Approximate `(u, v)(s₀)`,
  `s₀ = −(√15/10)ε₀`, in `Ḣ¹ × L²` by smooth data supported in `B(0, |s₀|)` (dilate, then mollify).
  For large `j` the solutions `u_j` exist on `[−1, s₀]` (§5.4), are strong (§5.5) and are supported
  in `B̄(0, |s|)` by finite speed backward from `s₀`. Their boosts `z_j` are strong solutions on
  `E × [−1/2, −ε₀]`; they lie in `X` there because their slices are bounded in `Ḣ¹ ∩ Ḣ²` (the trace
  lemma applied to `∇u_j`), so they are solutions by §5.3, and
  `‖z_j‖_{L^{2(d+1)/(d−2)}(E × [−1/2, −ε₀])} ≤ ‖u_j‖_{L^{2(d+1)/(d−2)}(E × [−1, −(√15/5)ε₀])}`
  because `Λ_l` preserves volume and maps this region into times in `[−1, −(√15/5)ε₀]`. The trace
  lemma gives `z_j → z` uniformly in `Ḣ¹ × L²` on `[−1/2, −ε₀]`, closure (§5.4) makes `z` a solution
  there, and `ε₀ → 0` finishes.

Sources: Kenig–Merle 2008, Lemma 2.2 (pp. 4–5) for `|l| ≤ 1/4`, which writes out only the free
part, Remark 2.3 (p. 5) for the continuity, and the proof of Proposition 4.10 (pp. 23–24), where
the bound `−(√3/15)ε₀` is weaker than the one above and valid, `|z_d|^{2(N+1)/(N−1)}` should be
`|z_d|^{2(N+1)/(N−2)}`, and the space exponent `2(N+1)/(N−2)` in the norm of `u_j` should be
`2(N+2)/(N−2)`. Kenig's CBMS lectures, Lemma 1.23 (p. 12) and Remark 1.24 (p. 13), give the trace
lemma for `d = 3` and every `|l| < 1`. Lemma 1.25 there (pp. 13–15) boosts global solutions; it is
not needed, since Layer 7 uses only the backward cone and the boosts on open sets.

**Checks.**

- `Λ_l` preserves `t² − |x|²`: `γ²((t − lx₁)² − (x₁ − lt)²) = γ²(1 − l²)(t² − x₁²)`, and the
  determinant is `γ²(1 − l²) = 1`.
- The Jacobian of the trace lemma lies in `[γ(1 − |l|), γ(1 + |l|)] = [c_l^{−2}, c_l²]`; at
  `|l| = 1/4`, `c_l² = √(5/3) ≈ 1.29`, the bound of Kenig–Merle's computation.
- The backward cone: `γ(1 − l) = √((1 − l)/(1 + l)) > √(3/5) = √15/5` and
  `γ(1 + l)/2 < √15/6 < 1` for `0 < l < 1/4`.
- The integrability in the boosted energy identity: `|u_l|^{2*−1} ∈ L^{2(d+1)/(d+2)}_loc` and
  `(d + 2)/(2(d + 1)) + (d − 1)/(2(d + 1)) = (2d + 1)/(2d + 2) ≤ 1`.

*Needs:* §1.1, §§5.3–5.5; PDE §1.4; Mathlib's `MeasureTheory.Measure.addHaar_preimage_linearMap`.

### Examples

- Cubic small data: `‖u₀‖₂‖∇u₀‖₂` small gives global solutions that scatter in both directions
  (§5.1).
- The soliton: for `μ = −1`, `u(t) = e^{it}Q` is an `H¹` solution on `ℝ`, because
  `−ΔQ + Q = Q³`, and `‖u‖_{L⁵([0,T) × E)} = T^{1/5}‖Q‖₅ → ∞`, so it does not scatter.
- The static ground state: for `μ = −1`, `(W, 0)` is a solution on `ℝ` with
  `‖W‖_{X([0,T))} = T^{(d−2)/(d+2)}‖W‖_{2(d+2)/(d−2)} → ∞`.
- Travelling waves: for `μ = −1` and `|l| < 1`, `W_l(x, t) = W(x′ + γ(x₁ − lt)ω)` is a global
  strong solution, the boost of `(W, 0)` (§5.6), which does not scatter. With
  `∫|⟪∇W, ω⟫|² = ‖∇W‖₂²/d`, `‖∇W‖₂² = ∫W^{2*}` and `E(W) = ‖∇W‖₂²/d` (§6.1):
  - `E(W_l, ∂ₜW_l) = γE(W)` and `P(W_l, ∂ₜW_l) = −lγE(W)ω`;
  - `‖∇W_l(t)‖₂² = ‖∇W‖₂²(γ² + d − 1)/(dγ)`, which is below `‖∇W‖₂²` exactly when
    `1 < γ < d − 1`.

  So a bound on the kinetic energy alone does not give scattering: the energy condition of
  Layer 9 cannot be dropped.

### Dependencies

Layer 1 (§§1.1–1.4), §3.1, §3.3 and §4.1; PDE §1.4, §8.2 and §8.3; NonlinearSchrodingerEquations
§1.2, §1.3, §3.1 and §§5.1–5.3; SemilinearWaveEquations §§1.1–1.3, §2.2 and §3.1;
Tau Ceti's dispersive estimate and Hardy–Littlewood–Sobolev
inequality; Mathlib's `MeasureTheory.Measure.addHaar_preimage_linearMap`.
## Layer 6: variational estimates

Throughout this layer `μ = −1`. §§6.1–6.3 concern the energy-critical power and §6.4 the cubic
power on `ℝ³`. The estimates are static: they bound the kinetic energy of a function by its energy
and the threshold, and conservation of energy turns them into statements about solutions.

### 6.1 The sharp Sobolev inequality and the ground state `W`

Let `d ≥ 3`. Prove:
- **the ground state**: `W` is smooth, positive, radial and decreasing in `|x|`, lies in `Ḣ¹`, and
  solves `−ΔW = W^{(d+2)/(d−2)}`;
- **the identities** (`kineticEnergyW_eq`): `‖∇W‖₂² = ∫W^{2*} = (d(d − 2)/4)^{d/2}|S^d|` with
  `|S^d| = 2π^{(d+1)/2}/Γ((d + 1)/2)`, and `E(W) = ‖∇W‖₂²/d`;
- **the sharp inequality** (`integral_rpow_mul_kineticEnergyW_le`, stated for `f ∈ H¹`): every
  `f ∈ Ḣ¹` satisfies `‖f‖_{2*}²‖∇W‖₂² ≤ ‖W‖_{2*}²‖∇f‖₂²`, that is `‖f‖_{2*} ≤ C_d‖∇f‖₂` with
  `C_d = ‖∇W‖₂^{−2/d}`. Equivalently `∫|f|^{2*} ≤ ‖∇f‖₂²(‖∇f‖₂²/‖∇W‖₂²)^{2/(d−2)}`.

Route:
- *`W` is a bubble.* With `λ_d = (d(d − 2))^{1/2}`, `W = (λ_d/2)^{(d−2)/2}U_{λ_d,0}`, where
  `U_{t,b}(x) = (2t/(t² + |x − b|²))^{(d−2)/2}` is Tau Ceti's `TauCeti.Yamabe.bubble`. Tau Ceti's
  `TauCeti.Yamabe.conformalCoefficient_mul_neg_laplacian_bubble` (`a_d(−ΔU) = d(d − 1)U^{2*−1}`
  with `a_d = 4(d − 1)/(d − 2)`),
  `TauCeti.Yamabe.integral_bubble_rpow_criticalExponent_eq_roundSphereVolume` (`∫U^{2*} = |S^d|`),
  `TauCeti.Yamabe.conformalCoefficient_mul_integral_norm_fderiv_bubble_sq_eq_roundSphereVolume`
  (`a_d∫|∇U|² = d(d − 1)|S^d|`), `TauCeti.Yamabe.memLp_bubble` and
  `TauCeti.Yamabe.memLp_fderiv_bubble` give the equation and the identities after multiplying by
  `c = (λ_d/2)^{(d−2)/2}`, because `c^{−4/(d−2)} = 4/λ_d²`. Here `|S^d|` is
  `TauCeti.roundSphereVolume d`, whose value is
  `TauCeti.roundSphereVolume_eq_two_mul_pi_rpow_div_Gamma`.
- *The inequality.* Yamabe Y2.1 (`TauCetiRoadmap.Yamabe.sphereYamabeConstant_mul_le`) gives
  `Y(S^d)‖u‖_{2*}² ≤ a_d‖∇u‖₂²` with `Y(S^d) = d(d − 1)|S^d|^{2/d}` for real test functions. It
  extends to the real space `TauCeti.D1p0` by `TauCeti.D1p0.denseRange_ofTestFunctionₗ` and the
  continuity of `TauCeti.D1p0.sobolevEmbeddingL`, and to complex `f ∈ Ḣ¹` through `|f|` and the
  diamagnetic inequality of §1.2. The constant is
  `a_d/Y(S^d) = (4/(d(d − 2)))|S^d|^{−2/d} = ‖∇W‖₂^{−4/d}` by the identities.

Sources: Kenig–Merle 2006, (3.1)–(3.3) and the identities on p. 8. Their equality cases for (3.3)
omit the constant multiple; Killip–Visan, Theorem 4.4 (p. 33), states them as `cW(λ(x − x₀))`. The
equality cases are not needed here. The computation after Kenig–Merle 2008, (3.3) (p. 15), prints
the exponent `(N − 2)/2` where `(N − 2)/N` is meant: as printed it would give
`∫|∇W|² = C_N^{−4/(4−N)}`, which is undefined for `N = 4`.

**Checks.**

- `d = 3`: `W(x) = (1 + |x|²/3)^{−1/2}`, and the substitution `|x| = √3 s` gives
  `∫W⁶ = 12√3π∫₀^∞ s²(1 + s²)^{−3} ds = 12√3π·π/16` and
  `‖∇W‖₂² = 4√3π∫₀^∞ s⁴(1 + s²)^{−3} ds = 4√3π·3π/16`. Both are `(3√3/4)π² ≈ 12.82`, which is
  `(3/4)^{3/2}·2π²`.
- `d = 3`: `C_3² = ‖∇W‖₂^{−4/3} ≈ 0.1826`, Yamabe's `8/Y(S³)`. The Gaussian `e^{−|x|²}` has
  `‖f‖₆²/‖∇f‖₂² = 2/(3√3π) ≈ 0.1225`, below it.
- `E(W) = (½ − (d − 2)/(2d))‖∇W‖₂² = ‖∇W‖₂²/d`.

*Needs:* §1.1, §1.2; Yamabe §2.1; Tau Ceti's bubble declarations.

### 6.2 Energy trapping for the Schrödinger equation

Let `d ∈ {3, 4, 5}`, `α = 4/(d − 2)` and `0 < δ₀ ≤ 1`, and put `δ₁ = (2δ₀/3)^{1/2}` and
`δ₂ = (2/3)δ₀^{1/2}`. Prove, for `f ∈ Ḣ¹`:
- **below the threshold**: if `‖∇f‖₂ ≤ ‖∇W‖₂`, then `E(f) ≥ ‖∇f‖₂²/d`. If moreover
  `E(f) ≤ (1 − δ₀)E(W)`, then `‖∇f‖₂² ≤ (1 − δ₁)‖∇W‖₂²` and
  `‖∇f‖₂² − ∫|f|^{2*} ≥ (2δ₁/3)‖∇f‖₂²`;
- **above the threshold**: if `‖∇f‖₂ > ‖∇W‖₂` and `E(f) ≤ (1 − δ₀)E(W)`, then
  `‖∇f‖₂² ≥ (1 + δ₂)‖∇W‖₂²` and `‖∇f‖₂² − ∫|f|^{2*} ≤ −(2/(d − 2))(δ₂/(1 + δ₂))‖∇f‖₂²`;
- **the gap**: no `f` with `‖∇f‖₂ = ‖∇W‖₂` has `E(f) < E(W)`;
- **trapping**: let `u` be a maximal `Ḣ¹` solution (§4.1) with `E(u₀) < E(W)`. The sign of
  `‖∇u(t)‖₂ − ‖∇W‖₂` is the same at every time of the lifespan. If `‖∇u₀‖₂ < ‖∇W‖₂`, then
  `E(u₀) ≥ 0`, the bounds below the threshold hold at every time with `δ₀ = 1 − E(u₀)/E(W)`, and
  `(2/d)‖∇u₀‖₂² ≤ ‖∇u(t)‖₂² ≤ (d/2)‖∇u₀‖₂²`. If `‖∇u₀‖₂ > ‖∇W‖₂`, the bounds above the threshold
  hold at every time with `δ₀ = min(1, 1 − E(u₀)/E(W))`.

Route: own, in `y = ‖∇f‖₂²/‖∇W‖₂²`. By §6.1, `∫|f|^{2*} ≤ ‖∇f‖₂²y^β` with `β = 2/(d − 2)`, so
`E(f) ≥ ‖∇W‖₂²g(y)` with `g(y) = y/2 − ((d − 2)/(2d))y^{d/(d−2)}`. The function `g` increases on
`[0, 1]`, decreases on `[1, ∞)`, and `g(1) = 1/d = E(W)/‖∇W‖₂²`.
- For `y ≤ 1`, `g(1) − g(y) = ½∫_y^1(1 − s^β) ds ≤ ¼max(1, β)(1 − y)²`, so `E(f) ≤ (1 − δ₀)E(W)`
  gives `(1 − y)² ≥ 4δ₀/(d·max(1, β)) ≥ 2δ₀/3`. Then
  `‖∇f‖₂² − ∫|f|^{2*} ≥ ‖∇f‖₂²(1 − y^β)` and `1 − y^β ≥ min(1, β)(1 − y) ≥ (2/3)δ₁`.
- For `1 ≤ y ≤ 2`, `g(1) − g(y) ≤ ¼c_β(y − 1)²` with `c_β = 3, 1, 2/3` for `d = 3, 4, 5` (the
  slope of `s^β` on `[1, 2]`), so `(y − 1)² ≥ 4δ₀/(d c_β) ≥ 4δ₀/9`; for `y > 2` the bound is
  immediate. For the second bound write `a = ‖∇f‖₂²` and `b = ∫|f|^{2*}`: `E(f) < E(W)` reads
  `b > (d/(d − 2))a − (2/(d − 2))‖∇W‖₂²`, so `a − b < −(2/(d − 2))(a − ‖∇W‖₂²)`, and
  `a − ‖∇W‖₂² ≥ (δ₂/(1 + δ₂))a`.
- At `y = 1`, `E(f) ≥ ‖∇W‖₂²g(1) = E(W)`.
- For solutions: energy is conserved (§4.1) and `t ↦ ‖∇u(t)‖₂` is continuous, so by the gap the
  sign cannot change. The two-sided bound combines `‖∇u(t)‖₂²/d ≤ E(u₀) ≤ ‖∇u(t)‖₂²/2` at two
  times.

Sources: Kenig–Merle 2006, Lemma 3.4 (pp. 8–9), Corollary 3.8, Theorem 3.9 and Corollary 3.13
(pp. 9–10), and Remark 3.14 (p. 10) above the threshold. Their (3.5) and (3.6) share one `δ̄`;
the proof gives (3.6) with a constant `Cδ̄`, and the route above makes it explicit as
`min(1, 2/(N − 2))δ₁`. Killip–Visan, Corollary 4.5 (p. 33), leave the
trapping as an exercise.

**Checks.**

- `d = 3`: `g(y) = y/2 − y³/6` and `g(1) − g(1 − s) = s²/2 − s³/6 ≤ s²/2`, the bound
  `¼max(1, β)s²` with `β = 2`.
- `d = 5`: for small `δ₁`, `1 − (1 − δ₁)^{2/3} ≈ 2δ₁/3`, so the coercivity constant cannot be
  `δ₁` itself.
- For `f = λW`, `E(λW) = (λ²/2 − λ^{2*}/2*)‖∇W‖₂²`, which is below `E(W)` for every `λ ≠ 1`, with
  `y = λ²` on either side of `1`.

*Needs:* §4.1, §6.1.

### 6.3 Energy trapping for the wave equation

Let `d ∈ {3, 4, 5}`, `0 < δ₀ ≤ 1`, and `δ₁`, `δ₂` as in §6.2. Prove, for `(f, g) ∈ Ḣ¹ × L²`:
- **below the threshold**: if `‖∇f‖₂ < ‖∇W‖₂` and `E(f, g) ≤ (1 − δ₀)E(W)`, then the bounds of
  §6.2 below the threshold hold for `f`,
  `(‖∇f‖₂² + ‖g‖₂²)/d ≤ E(f, g) ≤ (‖∇f‖₂² + ‖g‖₂²)/2`, and for `0 < κ < 1`

      κ‖g‖₂² + (1 − κ)(‖∇f‖₂² − ∫|f|^{2*}) ≥ min(2κ, (4/3)(1 − κ)δ₁)·E(f, g);

- **above the threshold**: if `‖∇f‖₂ > ‖∇W‖₂` and `E(f, g) ≤ (1 − δ₀)E(W)`, then
  `‖∇f‖₂² ≥ (1 + δ₂)‖∇W‖₂²` and

      ‖g‖₂² − ‖∇f‖₂² + ∫|f|^{2*} ≥ (2(d − 1)/(d − 2))‖g‖₂² + (2/(d − 2))(δ₀ + δ₂)‖∇W‖₂²;

- **trapping**: for a maximal solution `(u, v)` of `(NLW)` (§5.3) with `E(u₀, u₁) < E(W)`, the sign
  of `‖∇u(t)‖₂ − ‖∇W‖₂` is the same at every time, and the bounds of the side it starts on hold at
  every time with `δ₀ = min(1, 1 − E(u₀, u₁)/E(W))`.

Route: `E(f) ≤ E(f, g)`, so §6.2 applies to `f`. The lower bound uses `E(f) ≥ ‖∇f‖₂²/d` and
`½ ≥ 1/d`. For the coercivity, the left side is at least
`min(κ, (2/3)(1 − κ)δ₁)(‖g‖₂² + ‖∇f‖₂²)`. Above the threshold, substitute
`∫|f|^{2*} = 2*(½‖g‖₂² + ½‖∇f‖₂² − E(f, g))`: the left side is
`((2d − 2)/(d − 2))‖g‖₂² + (2/(d − 2))‖∇f‖₂² − (2d/(d − 2))E(f, g)`, and the last two terms are at
least `(2/(d − 2))‖∇W‖₂²((1 + δ₂) − (1 − δ₀))`. For solutions, energy conservation (§5.5) and the
continuity of `t ↦ ‖∇u(t)‖₂`.

Sources: Kenig–Merle 2008, Lemma 3.1, Corollaries 3.2 and 3.3 (p. 15), Remark 3.4,
Theorem 3.5 and Corollary 3.6 (p. 16), and the proof of Theorem 3.7 (pp. 17–18) for the bound
above the threshold. The proof of Corollary 3.2 has `(∫|u|²)^{2*/2}` for `(∫|∇u|²)^{2*/2}` and
`(1 − δ̄)^{1/(N−2)}` for `(1 − δ̄)^{2/(N−2)}`; the printed constant `1 − (1 − δ̄)^{1/(N−2)}` is
smaller than the correct `1 − (1 − δ̄)^{2/(N−2)}`, so the statement stands. Kenig's CBMS
lectures, Lemma 2.8, Corollary 2.9, Lemma 2.10 and Corollaries 2.11–2.12 (pp. 19–20); Kenig's
Lemma 2.10, `‖∇v‖₂² ≤ 3E(v, 0)` for `‖∇v‖₂ ≤ ‖∇W‖₂`, is the case `d = 3` of
`‖∇f‖₂² ≤ dE(f)`.

**Checks.**

- `d = 3`: the identity behind the bound above the threshold reads
  `‖g‖₂² − ‖∇f‖₂² + ∫|f|⁶ = 4‖g‖₂² + 2‖∇f‖₂² − 6E(f, g)`, which holds for
  `E(f, g) = ½‖g‖₂² + ½‖∇f‖₂² − ∫|f|⁶/6`.
- `(λW, 0)` with `λ > 1` lies above the threshold with energy below `E(W)`, and with `0 < λ < 1`
  below it.

*Needs:* §5.3, §5.5, §6.2.

### 6.4 The cubic threshold in mass–energy form

Let `d = 3`, `α = 2`. `Q` is the positive radial solution of `−ΔQ + Q = Q³` that tends to `0` at
infinity, SolitaryWavesAndBlowUp's `Q₁`; every `Q` with `IsCubicGroundState Q` is this one by
`TauCetiRoadmap.SolitaryWavesAndBlowUp.existsUnique_isPositiveRadialSolution`, since for positive
`Q` the condition is that roadmap's `IsPositiveRadialSolution 2 1 Q`. Write `D(f) = ‖∇f‖₂²`,
`K(f) = D(f) − ¾∫|f|⁴` (SolitaryWavesAndBlowUp's `K` at `d = 3`, `α = 2`), and

    y(f) = ‖f‖₂‖∇f‖₂/(‖Q‖₂‖∇Q‖₂).

Prove:
- **the ground state**: `‖∇Q‖₂² = 3‖Q‖₂²`, `∫Q⁴ = 4‖Q‖₂²` and `E(Q) = ½‖Q‖₂²`, and every `f ∈ H¹`
  satisfies `∫|f|⁴ ≤ C_GN‖f‖₂‖∇f‖₂³` with `C_GN = 4/(3‖Q‖₂‖∇Q‖₂)`;
- **the mass–energy bound**: `M(f)E(f) ≥ M(Q)E(Q)(3y² − 2y³)` and `K(f) ≥ (1 − y)D(f)`, with
  `y = y(f)`. Hence, if `M(f)E(f) ≤ (1 − δ)M(Q)E(Q)` with `0 < δ ≤ 1`:
  - if `y < 1`, then `y ≤ 1 − δ′`, where `δ′ ∈ (0, 1]` solves `δ′²(3 − 2δ′) = δ`, so
    `δ′ ≥ (δ/3)^{1/2}`; and `K(f) ≥ δ′D(f)` and `D(f)/6 ≤ E(f) ≤ D(f)/2`;
  - if `y > 1`, then `y ≥ 1 + (δ/5)^{1/2}` and `K(f) ≤ −½(1 − y^{−2})D(f)`;
  - `y = 1` is impossible;
- **the restatement**: for `f ∈ H¹ ∖ {0}`, there is `ω > 0` with `S_ω(f) < S_ω(Q_ω)` exactly when
  `M(f)E(f) < M(Q)E(Q)`, and then `K(f) ≥ 0` exactly when `y(f) < 1`. So the region
  `{M(f)E(f) < M(Q)E(Q), y(f) < 1}` is the union over `ω` of the first region of
  SolitaryWavesAndBlowUp §7.1, without `0`, and `{M(f)E(f) < M(Q)E(Q), y(f) > 1}` the union of the
  second;
- **solutions**: let `u` be the maximal `H¹` solution of NonlinearSchrodingerEquations §5.1 with
  `M(u₀)E(u₀) < M(Q)E(Q)`, in both time directions (§5.1). If `y(u₀) < 1`, then `u` is global and
  `y(u(t)) ≤ 1 − δ′` for all `t`, with `δ = min(1, 1 − M(u₀)E(u₀)/(M(Q)E(Q)))`. If `y(u₀) > 1`, then
  `y(u(t)) ≥ 1 + (δ/5)^{1/2}` on the lifespan, and if moreover `|x|u₀ ∈ L²`, the lifespan is
  bounded.

Route:
- *The ground state.* SolitaryWavesAndBlowUp §2.2 gives `D(Q) = (dαω/k)M(Q) = 3M(Q)` and
  `∫Q⁴ = (2(α + 2)ω/k)M(Q) = 4M(Q)` at `ω = 1`, `k = 2`, and §4.5
  (`TauCetiRoadmap.SolitaryWavesAndBlowUp.potentialEnergy_le_gagliardoNirenbergConst_mul`, with
  `gagliardoNirenbergConst`) the inequality with
  `C_α = (2(α + 2)/k)(k/(dα))^{dα/4}‖Q‖₂^{−α} = 4/(3√3‖Q‖₂²)`.
- *The bound.* With `X = ‖f‖₂‖∇f‖₂` and `X₁ = ‖Q‖₂‖∇Q‖₂ = √3M(Q)`, the inequality gives
  `M(f)E(f) ≥ ½X² − (C_GN/4)X³ = X₁²(½y² − ⅓y³)`, and `M(Q)E(Q) = ½M(Q)² = X₁²/6`. Also
  `K(f) ≥ D − ¾C_GN‖f‖₂D^{3/2} = (1 − y)D`. The cubic `3y² − 2y³` equals `1 − s²(3 − 2s)` at
  `y = 1 − s` and `1 − s²(3 + 2s)` at `y = 1 + s`; for `s ≤ 1`, `s²(3 + 2s) ≤ 5s²`. For `y > 1`,
  `K = 3E − D/2` gives `M(f)K(f) < (3/2)M(Q)² − (3/2)y²M(Q)²`, which is
  `−½M(f)D(f)(1 − y^{−2})`. The bound `D/6 ≤ E` is `E = D/6 + K/3`.
- *The restatement.* `S_ω(Q_ω) = (αω/k)M(Q_ω) = ω^{1/2}M(Q)` by §2.2 and the scaling of §4.5, so
  with `s = ω^{1/2}` the condition reads `E(f) + (s²/2)M(f) − sM(Q) < 0`. Some `s > 0` satisfies it
  exactly when `E(f) ≤ 0` or `E(f) < M(Q)²/(2M(f))`, that is, when `M(f)E(f) < M(Q)E(Q)`; the best
  `s` is `M(Q)/M(f)`. Under this condition the bound gives `K > 0` for `y < 1`, and `K < 0` for
  `y > 1`.
- *Solutions.* SolitaryWavesAndBlowUp §7.1 for `[0, T_max)`, and time reversal `conj u(−t)`, which
  keeps `M`, `E` and `y`. The bound on `y(u(t))` is the static bound at each time, since `M` and
  `E` are conserved.

Sources: Holmer–Roudenko, (3.1)–(3.4) (pp. 10–11) and footnote 1 (p. 2), Theorem 4.2
(pp. 11–14), Lemma 4.4 (pp. 14–15) and Lemma 4.5 (p. 15); Duyckaerts–Holmer–Roudenko, Lemma 6.2
(p. 14), which gives the alternative bound `y ≤ (M(f)E(f)/(M(Q)E(Q)))^{1/2}`. Holmer–Roudenko's
(4.8) (p. 14) has `−c₃‖∇Q‖₂‖Q‖₂` for `−c₃‖∇Q‖₂²‖Q‖₂²`, and their constant should be
`c₃ = 4δ₁ + 4δ₂ − ε(1 + δ₂)` rather than `4δ₁ − ε(1 + δ₂)`; the correct constant is larger, so the
argument stands.

**Checks.**

- `Q` itself: `K(Q) = 3M(Q) − ¾·4M(Q) = 0` and `y(Q) = 1`.
- Multiples of `Q` attain the bound: `y(λQ) = λ²` and
  `M(λQ)E(λQ) = λ⁴M(Q)²(3/2 − λ²) = M(Q)E(Q)(3y² − 2y³)` at `y = λ²`, since `Q` is an optimizer of
  the inequality. So `λQ` is below the threshold for every `λ ≠ 1`, on the side of `y < 1` when
  `λ < 1`.
- The scaling of §1.3 leaves `M(f)E(f)` and `y(f)` unchanged, as it must.

*Needs:* §1.3; SolitaryWavesAndBlowUp §2.2, §4.5 and §7.1; NonlinearSchrodingerEquations §5.1.

### Examples

- `λW` and `(λW, 0)`: below both thresholds for `0 < λ < 1`, above the kinetic one with energy
  below `E(W)` for `λ > 1` (§6.2, §6.3).
- `λQ` on `ℝ³`: below the mass–energy threshold for every `λ ≠ 1`, on either side of `y = 1`
  (§6.4).
- The travelling waves `W_l` of the Examples of Layer 5 have `‖∇W_l(t)‖₂ < ‖∇W‖₂` for
  `1 < γ < d − 1`, but `E(W_l, ∂ₜW_l) = γE(W) > E(W)`: they lie outside the trapped region.

### Dependencies

Layer 1 (§§1.1–1.3), §4.1, §5.3 and §5.5; Yamabe §2.1; SolitaryWavesAndBlowUp §2.2, §4.5 and
§7.1; NonlinearSchrodingerEquations §5.1; Tau Ceti's bubble declarations and
`TauCeti.roundSphereVolume`.
## Layer 7: nonlinear profiles and critical elements

This layer turns the linear decompositions of Layer 3 into approximations of solutions (§7.1) and
uses them, with the variational estimates of Layer 6, to build **critical elements**: solutions at
the lowest level at which scattering fails, which are compact modulo symmetries (§§7.2–7.4). From
§7.2 on `μ = −1`. Layer 8 shows that critical elements do not exist.

### 7.1 Nonlinear profile decompositions

For the decompositions of Layer 3 the **nonlinear profiles** are the solutions that match the
profiles at the times of their frames:
- *energy-critical `(NLS)`*, `d ∈ {3, 4, 5}`, `μ = ±1`, a decomposition of §3.1: `U^j` is the
  solution of §4.4 with `‖∇(U^j(t^j_n) − e^{it^j_nΔ}φ^j)‖₂ → 0`, and `U^j_n = G^j_nU^j`;
- *cubic `(NLS)`*, `μ = ±1`, a decomposition of §3.2: `U^j` is the solution of §5.1 with
  `‖U^j(−t^j_n) − e^{−it^j_nΔ}φ^j‖_{H¹} → 0`, and `U^j_n = G^j_nU^j`;
- *`(NLW)`*, `μ = ±1`, a decomposition of §3.3: `(U^j, V^j)` is the solution of §5.4 with
  `‖(U^j, V^j)(−t^j_n/λ^j_n) − S(−t^j_n/λ^j_n)φ^j‖_{Ḣ¹×L²} → 0`, and `U^j_n = G^j_nU^j`.

By §1.3 each `U^j_n` is a solution, and its data at `t = 0` differ from `G^j_nφ^j` by `o(1)` in
the energy space. Let `u_n` be the maximal solution with data `f_n`, or `(f_n, g_n)`, at `t = 0`.
Prove, in each of the three settings: if every `U^j` is global with finite scattering size on `ℝ`,
then for large `n` every `u_n` is global, the scattering sizes of the `u_n` on `ℝ` are bounded, and

    lim_{J→J*} limsup_n ‖u_n − Σ_{j≤J}U^j_n‖ = 0

in the norm `S(ℝ)`, `V(ℝ)` or `X(ℝ)` respectively.

Route, for the energy-critical `(NLS)`: apply §4.3 on `I = ℝ` with `t₀ = 0`, `u₀ = f_n` and the
approximate solution `ũ^J_n = Σ_{j≤J}U^j_n`, whose error is `e^J_n = Σ_{j≤J}F(U^j_n) − F(ũ^J_n)`.
The linear remainder stays in the data: `f_n − ũ^J_n(0) = w^J_n + o(1)` in `Ḣ¹` is not small in
`Ḣ¹`, but its free evolution is small in `S(ℝ)`, which is all that §4.3 asks. The constants of §4.3
must not depend on `J`:
1. *Small profiles.* By the Pythagorean expansion `Σ_j‖∇φ^j‖₂² ≤ limsup_n‖∇f_n‖₂²`, so there is
   `J₀` with `‖∇φ^j‖₂ ≤ δ₀` for `j > J₀`. For those `j` the small-data theory (§4.1, §4.4) gives
   `‖U^j‖_{S(ℝ)} ≤ C‖∇φ^j‖₂` and `sup_t‖∇(U^j(t) − e^{itΔ}φ^j)‖₂ ≤ C‖∇φ^j‖₂^{α+1}`.
2. *Scattering size.* The decoupling of space-time norms (§1.4), with `p = 2(d + 2)/(d − 2) ≥ 2`,
   gives `limsup_n‖ũ^J_n‖_{S(ℝ)}^p ≤ Σ_{j≤J₀}‖U^j‖_{S(ℝ)}^p + C(Σ_j‖∇φ^j‖₂²)^{p/2} = L^p`.
3. *Kinetic energy.* For `j > J₀` split `U^j = e^{itΔ}φ^j + (U^j − e^{itΔ}φ^j)`. The linear parts
   sum to `e^{itΔ}Σ_{J₀<j≤J}G^j_nφ^j`, whose `Ḣ¹` norm does not depend on `t` and is at most
   `(Σ_j‖∇φ^j‖₂²)^{1/2} + o(1)` by the Pythagorean expansion; the other parts sum to at most
   `CΣ_j‖∇φ^j‖₂^{α+1} ≤ Cδ₀^{α−1}Σ_j‖∇φ^j‖₂²`, because `α ≥ 1`. With the finitely many profiles
   `j ≤ J₀` this bounds `sup_t‖∇ũ^J_n(t)‖₂`, for large `n`, by a `K` that does not depend on `J`.
4. *The data.* For large `n`, `‖∇(f_n − ũ^J_n(0))‖₂ ≤ K′ = sup_n‖∇f_n‖₂ + 1`, and
   `‖e^{itΔ}(f_n − ũ^J_n(0))‖_{S(ℝ)} ≤ ‖e^{itΔ}w^J_n‖_{S(ℝ)} + o(1)` by the Strichartz bound of
   §3.1; this tends to `0` as `n → ∞` and then `J → J*`.
5. *The error.* For `α ≥ 1` the gradient of `Σ_jF(a_j) − F(Σ_ja_j)` is pointwise at most
   `C_JΣ_{j≠k}(|a_k|^α + |a_j|^{α−1}|a_k|)|∇a_j|`. Each term is a product of a function of the
   frame `j` and a function of the frame `k`, with the exponents of the bound
   `‖|u|^{α−1}|w||∇v|‖_{L²L^{2d/(d+2)}} ≤ ‖u‖_S^{α−1}‖w‖_S‖∇v‖_W`, so `‖∇e^J_n‖_{N⁰(ℝ)} → 0` as
   `n → ∞` for every `J` (products vanish, §1.4). Also `∇ũ^J_n ∈ S⁰(ℝ)` and
   `e^J_n ∈ L²(ℝ; L²)`, because every `U^j` has finite `S` and `W` norms.

Choose `J` with `limsup_n‖e^{itΔ}w^J_n‖_{S(ℝ)} ≤ ε₁/2` and then `n` large: §4.3 gives `u_n` on
`ℝ` with `‖u_n − ũ^J_n‖_{S(ℝ)} ≤ Cε^c`, which is the claim.

For the cubic equation, §5.2 replaces §4.3 and needs only a bound `‖ũ^J_n‖_{V(ℝ)} ≤ A`. Decouple
the two norms of `V` by §1.4 (with `m = 5` and `m = 10/3`, both at least `2`), bound the small
profiles by `‖U^j‖_{V(ℝ)} ≤ C‖φ^j‖₂^{1/2}‖∇φ^j‖₂^{1/2}` (§5.1), and sum with the Pythagorean
expansions in `L²` and in `Ḣ¹`. The error is pointwise at most `C_JΣ_{j≠k}|U^j_n|²|U^k_n|`, and
both norms of `N` of each term tend to `0`: the factor `|U^j_n|²` lies in `L^{10}L^{5/3}` or in
`L^{5/2}_{t,x}`, the factor `U^k_n` in `L⁵` or in `L^{20}L^{10/3}`, and the two live in orthogonal
translation frames.

For `(NLW)`, §5.4 replaces §4.3 and needs only a bound `‖ũ^J_n‖_{X(ℝ)} ≤ L`: §1.4 with
`m = (d + 2)/(d − 2) ≥ 2` and the small-data bound `‖U^j‖_{X(ℝ)} ≤ C‖φ^j‖_{Ḣ¹×L²}` of §5.3. The
error `F(ũ^J_n) − Σ_jF(U^j_n)` is pointwise at most `C_JΣ_{j≠k}|U^j_n|^{4/(d−2)}|U^k_n|`, which
tends to `0` in `L¹L²` because `‖|a|^{4/(d−2)}b‖_{L¹L²} ≤ ‖a‖_X^{4/(d−2)}‖b‖_X`. No derivative
falls on the error.

Sources:
- Kenig–Merle 2006, Lemma 4.9 (p. 12), case (4.10) of its proof (pp. 15–17), is this argument:
  (4.17) for the small profiles, (4.18) the sum of the nonlinear profiles, (4.19) its scattering
  size, (4.20)–(4.21) the error, through their Remark 2.3 (which needs `α ≥ 1`), and (4.22) the
  data. It then applies their Theorem 2.14 with a difference of data that is not small in `Ḣ¹`,
  where that theorem's gap bites (§4.3), and it does not show that the kinetic energy of the sum
  is bounded uniformly in time and in `J`, which step 3 provides.
- Killip–Visan, Lemmas 5.7–5.9 (pp. 60–61), put the linear remainder into the approximate
  solution; the cross terms then need local smoothing (their Corollary 4.15, p. 42). With the
  remainder in the data, §4.3 needs only its free scattering size.
- Holmer–Roudenko, Proposition 5.4, case 1 (pp. 24–26), for the cubic: (5.10)–(5.12) and the bound
  of the error on p. 26. The elementary inequality on p. 25 is printed with the exponent `5/2`
  where (5.11) needs `5`; (5.12) expands `‖e^{itΔ}u_{n,0}‖⁵_{L⁵}` without the remainder; and the
  bound in `L^∞L³` of the approximate solution, used to reach `L^{20}L^{10/3}`, is not proved.
  Here the bound uses the profiles alone, and §5.2 needs no `L^∞L³` bound.
  Duyckaerts–Holmer–Roudenko, Proposition 3.1 (p. 9), adds translations.
- Kenig's CBMS lectures, proofs of Propositions 2.14–2.15 (pp. 23–29), for the wave in `d = 3`,
  bound the error through the chain rule in `L^{4/3}_{t,x}` (p. 28). Kenig–Merle 2008,
  Propositions 4.1–4.2 (pp. 18–19), refer the proofs to their 2006 paper.

**Checks.**

- One profile with `t¹_n ≡ 0` and `w¹_n → 0` in `Ḣ¹`: the statement is §4.3 with `ũ = U¹_n` and
  `e = 0`, the case (4.11) of Kenig–Merle 2006, Lemma 4.9.
- The exponents of step 5 at `d = 3`: `|a|⁴∇b ∈ L²L^{6/5}` from `a ∈ L^{10}_{t,x}` and
  `∇b ∈ W = L^{10}L^{30/13}`, since `4/10 + 1/10 = 1/2` and `4/10 + 13/30 = 5/6`; for the wave,
  `|a|⁴b ∈ L¹L²` from `a, b ∈ X = L⁵L^{10}`.
- Uniformity in `J` is needed: the `ε₁` of §4.3 depends on `K`, `K′` and `L`, so bounds that grew
  with `J` would make the choice of `J` in the last step circular.

*Needs:* §1.3, §1.4, Layer 3, §4.1, §4.3, §4.4, §§5.1–5.4.

### 7.2 The critical element for the radial energy-critical equation

Let `d ∈ {3, 4, 5}`, `α = 4/(d − 2)` and `μ = −1`. For `0 < e ≤ E(W)` say that `(SC)(e)` holds
when every radial `u₀ ∈ Ḣ¹` with `D(u₀) < D(W)` and `E(u₀) < e` has a maximal solution `u` with
`‖u‖_{S(I)} < ∞` on its lifespan `I`, hence global and scattering in both directions (§4.4). Let
`E_C` be the supremum of the `e` with `(SC)(e)`. Prove:
- **positivity**: `E_C > 0`, and `(SC)(E_C)` holds;
- **existence** (Kenig–Merle's Proposition 4.1): if `E_C < E(W)`, there is a radial maximal
  solution `u_C` with `D(u_C(0)) < D(W)`, `E(u_C) = E_C` and `‖u_C‖_{S(I)} = ∞`; by §6.2,
  `D(u_C(t)) ≤ dE_C < D(W)` for every `t ∈ I`;
- **compactness** (their Proposition 4.2 and Remark 4.23): if `u` is a solution as in the previous
  item with `‖u‖_{S([0,T₊))} = ∞`, then `u` is compact modulo symmetries on `[0, T₊)`, with
  center `0` and a frequency scale `N(t)`; the same backward;
- **uniform bounds**: for `0 < η < E_C`, the scattering sizes `‖u‖_{S(ℝ)}` of the solutions from
  radial data with `D(u₀) < D(W)` and `E(u₀) ≤ E_C − η` are bounded.

Route: Kenig–Merle's argument, with §7.1 in place of their Lemma 4.9.
1. *Positivity.* If `D(f) ≤ D(W)` then `E(f) ≥ D(f)/d` (§6.2), so `E(u₀) < e` gives
   `‖∇u₀‖₂² < de`, and the small-data theory of §4.1 applies for small `e`. Data with
   `E(u₀) < E_C` have `E(u₀) < e` for some `e` with `(SC)(e)`.
2. *The dichotomy.* Let `f_n` be radial with `D(f_n) < D(W)` and `limsup_n E(f_n) ≤ E_C`, and
   decompose by §3.1, with `x^j_n ≡ 0`. As `D(f_n) ≤ dE(f_n)`, every profile has
   `D(φ^j) ≤ dE_C < D(W)`, its nonlinear profile has `D(U^j(t^j_n)) < D(W)` for large `n`, and
   `e_j = E(U^j) = lim_n E(G^j_nφ^j) ≥ D(φ^j)/d > 0`; likewise `E(w^J_n) ≥ D(w^J_n)/d` for large
   `n`. The expansion of the energy (§3.1) gives `Σ_je_j ≤ limsup_n E(f_n)`. Either every
   `e_j < E_C`, and then every `U^j` is global with `‖U^j‖_{S(ℝ)} < ∞` by `(SC)(E_C)` at the time
   `t^j_n`, so §7.1 bounds the scattering sizes of the solutions from `f_n`; or `J* = 1`,
   `e_1 = E_C` and `E(w¹_n) → 0`, hence `‖∇w¹_n‖₂ → 0` and `f_n = G¹_nφ¹ + o(1)` in `Ḣ¹`.
3. *Existence and uniform bounds.* For data `f_n` with `E(f_n) → E_C` whose solutions have
   infinite scattering size, the first alternative is excluded. In the second, `‖U¹‖_S` is
   infinite on the lifespan of `U¹`, since otherwise `U¹` is global (§4.4) and §7.1 applies again;
   `u_C` is `U¹`, translated in time so that its lifespan contains `0`. For data with
   `E(f_n) ≤ E_C − η` only the first alternative can occur.
4. *Compactness.* Let `t_n ∈ [0, T₊)`. If `t_n` has a limit point in `[0, T₊)`, continuity
   suffices; so let `t_n → T₊` and apply step 2 to `f_n = u(t_n)`. The first alternative would
   bound `‖u‖_{S([t_n,T₊))}`, so `u(t_n) = D_{λ_n}e^{iτ_nΔ}φ + o(1)` in `Ḣ¹`, with `τ_n ≡ 0` or
   `τ_n → ±∞`. If `τ_n → ∞`, the free evolution of `u(t_n)` is small in `S([0, ∞))`, and §4.1
   bounds `‖u‖_{S([t_n,T₊))}`; if `τ_n → −∞`, it is small in `S((−∞, 0])`, and §4.1 bounds
   `‖u‖_{S([0,t_n])}` uniformly in `n`, against `‖u‖_{S([0,T₊))} = ∞`. So `τ_n ≡ 0` and
   `D_{λ_n}⁻¹u(t_n) → φ`, and the choice of parameters of §1.5, with balls centered at `0`, gives
   `N(t)`. Backward, apply this to `conj u(−t)`.

Sources: Kenig–Merle 2006, the property `(SC)` and `E_C` (p. 10), Propositions 4.1–4.2
(pp. 10–11), their proofs (pp. 12–14) and Remark 4.23 (p. 17). The uniform bound is their
Corollary 5.14, second part (pp. 22–23), there through Keraani's Corollary 1.14. Their `λ(t)` is a
frequency, the `N(t)` here, while the `λ_{j,n}` of their Lemma 4.3 is a length, like the `λ_n` of
§1.4. The proofs print `λ_{1,n}(x + x_{1,n})` for `λ_{1,n}x + x_{1,n}` and `E(V^l_1(−s_n))` for
`E(V^l_1(s_n))`. Killip–Visan induct on `sup_tD(u(t))` instead of the energy (§5.2, pp. 58–59,
Proposition 5.6, p. 59, and Theorem 5.12, p. 64); the induction on the energy matches the theorem
of §9.1.

**Checks.**

- In the second alternative of step 2 the remainder vanishes in `Ḣ¹`, not only in `S`:
  `D(w¹_n) ≤ dE(w¹_n) → 0`. This is the one place where the energy of the remainder is used.
- `W` is not a candidate: `D(W) < D(W)` fails, and `E(W) = D(W)/d` (§6.1) lies on the boundary of
  the region.
- The frames of radial data differ only in scale and time, and two of them are orthogonal when
  `λ_n/λ′_n + λ′_n/λ_n + |t_nλ_n² − t′_nλ′_n²|/(λ_nλ′_n) → ∞`.

*Needs:* §§1.3–1.5, §3.1, §4.1, §4.4, §6.2, §7.1.

### 7.3 The critical element for the cubic equation

Let `d = 3`, `μ = −1` and `y(f) = ‖f‖₂‖∇f‖₂/(‖Q‖₂‖∇Q‖₂)` (§6.4). For `0 < m ≤ M(Q)E(Q)` say that
`(SC)(m)` holds when the maximal solution from every `u₀ ∈ H¹` with `y(u₀) < 1` and
`M(u₀)E(u₀) < m` has `‖u‖_{L⁵(ℝ × E)} < ∞`; by §6.4 these solutions are global with
`y(u(t)) < 1`. Let `(ME)_c` be the
supremum of the `m` with `(SC)(m)`. With the momentum `P(f) = Im∫ f̄∇f` of
NonlinearSchrodingerEquations §1.1, prove:
- **positivity**: `(ME)_c > 0`, and `(SC)((ME)_c)` holds;
- **existence and compactness**: if `(ME)_c < M(Q)E(Q)`, there is a global `H¹` solution `u_c`
  with `M(u_c) = 1`, `E(u_c) = (ME)_c`, `y(u_c(t)) < 1` for all `t` and
  `‖u_c‖_{L⁵([0,∞) × E)} = ∞`, and a continuous `x : [0, ∞) → E` such that `u_c` is compact
  modulo symmetries on `[0, ∞)` in `H¹`, with `N ≡ 1` and center `x(t)`;
- **zero momentum**: every solution with `y(u₀) < 1`, `M(u₀)E(u₀) = (ME)_c` and infinite
  `L⁵(ℝ × E)` norm has `P(u₀) = 0`.

Route: Holmer–Roudenko's construction, in the non-radial form of Duyckaerts–Holmer–Roudenko, with
§7.1 for the cubic equation.
1. *Positivity.* For `y(u₀) < 1`, §6.4 gives `E(u₀) ≥ D(u₀)/6`, so
   `‖u₀‖₂²‖∇u₀‖₂² ≤ 6M(u₀)E(u₀)`, and the small data of §5.1 applies on `ℝ`.
2. *The dichotomy.* Let `y(f_n) < 1` and `M(f_n)E(f_n) → (ME)_c`, normalized by the scaling of
   §1.3 to `M(f_n) = 1`; then `D(f_n) ≤ 6E(f_n)` is bounded, and `y(f_n) ≤ 1 − δ′` for large `n`
   by §6.4. Decompose by §3.2. By the separate Pythagorean expansions every profile and every
   remainder has `y ≤ 1 − δ′ + o(1)` and mass at most `1 + o(1)`, so
   `e_j = E(U^j) = lim_n E(G^j_nφ^j) ≥ D(φ^j)/6 > 0` and `E(w^J_n) ≥ 0`, and the expansion of the
   energy (§3.2) gives `Σ_je_j ≤ (ME)_c`. Either `M(φ^j)e_j < (ME)_c` for every `j`, and then
   every `U^j` has finite `L⁵(ℝ × E)` norm by `(SC)((ME)_c)` and §7.1 bounds the solutions from
   `f_n`; or `J* = 1`, `M(φ¹) = 1`, `e_1 = (ME)_c` and `‖w¹_n‖_{H¹} → 0`.
3. *Existence.* Take `f_n` whose solutions have infinite `L⁵(ℝ × E)` norm. The second alternative
   gives `u_c = U¹`, global by §6.4, with infinite `L⁵` norm by §7.1; after the time reversal
   `conj u(−t)` if needed, it is infinite on `[0, ∞)`.
4. *Compactness.* For `t_n → ∞`, the second alternative for `f_n = u_c(t_n)` and the argument with
   the times of §7.2, with the small data of §5.1, give `T_{−x_n}u_c(t_n) → φ` in `H¹`; for bounded
   `t_n` continuity gives the same. So §1.5 gives a center, and then a continuous one, because
   `M(u_c(t)) = 1`.
5. *Zero momentum.* Normalize `M(u₀) = 1`. If `P = P(u₀) ≠ 0`, the Galilean transformation of
   NonlinearSchrodingerEquations §2.2 with `v = −2P` gives a solution with the same mass, energy
   `E(u₀) − |P|²/2`, kinetic energy `D(u(t)) − |P|²` and the same `L⁵` norm (§1.3), so `y < 1`,
   `ME < (ME)_c` and infinite `L⁵(ℝ × E)` norm, against `(SC)((ME)_c)`. The momentum is conserved
   (NonlinearSchrodingerEquations §7.1), so the kinetic energy drops by `|P|²` at every time.

Sources: Holmer–Roudenko, Definition 5.1 (p. 16) and `(ME)_c` (p. 17), for radial data and
forward time; Proposition 5.4 (pp. 23–27), whose statement omits that `u_c` is radial, whose case 2
(pp. 26–27) is the one-profile case, which leaves out the case without profiles (excluded at once
by small data), and whose (5.10) uses the weak lower semicontinuity of space-time norms without
saying so; Proposition 5.5 (pp. 27–29) and Lemma 5.6 (p. 29). Duyckaerts–Holmer–Roudenko,
Propositions 3.1–3.2 (p. 9), Corollary 3.3 (pp. 9–10) and Appendix A (pp. 17–19), drop
radiality: when the times of two profiles stay close, their nonlinear profiles decouple through
`|x^j_n − x^k_n| → ∞`, which is the orthogonality of translation frames (§1.4). Their
Proposition 4.1 (p. 10) is step 5, with the transformation `e^{ix·ξ₀}e^{−it|ξ₀|²}u(x − 2ξ₀t, t)`,
which is `u_v` with `v = 2ξ₀`, and `ξ₀ = −P/M`.

**Checks.**

- The Galilean arithmetic with `M = 1` and `v = −2P`: `⟨v, P⟩/2 + |v|²/8 = −|P|²/2` for the
  energy and `⟨v, P⟩ + |v|²/4 = −|P|²` for the kinetic energy, and `|P| ≤ ‖u‖₂‖∇u‖₂`
  (NonlinearSchrodingerEquations §1.1) keeps `D − |P|² ≥ 0`.
- Masses add up: the profiles and the remainder share the mass `1 + o(1)`, so a profile at the
  level `(ME)_c` carries all of it, and the remainder vanishes in `L²` as well as in `Ḣ¹`.
- The constant `6` is attained at the threshold: `E(Q) = ½M(Q) = D(Q)/6` (§6.4).

*Needs:* §§1.3–1.5, §3.2, §5.1, §6.4, §7.1; NonlinearSchrodingerEquations §1.1, §2.2 and §7.1.

### 7.4 The critical element for the wave equation and its momentum

Let `d ∈ {3, 4, 5}` and `μ = −1`; data and solutions are real, and `P(f, g) = ∫ g∇f` is the
momentum of §5.5. For `0 < e ≤ E(W)` say that `(SC)(e)` holds when every `(u₀, u₁) ∈ Ḣ¹ × L²` with
`D(u₀) < D(W)` and `E(u₀, u₁) < e` has a maximal solution with `‖u‖_{X(I)} < ∞`, hence global and
scattering in both directions (§5.4). Let `E_C` be the supremum of the `e` with `(SC)(e)`, and call
a maximal solution `(u, v)` with lifespan `(−T₋, T₊)` **critical** when `D(u(0)) < D(W)`,
`E(u, v) = E_C` and `‖u‖_{X(I)} = ∞`. Prove:
- **positivity, existence, compactness and uniform bounds**: the four statements of §7.2, without
  radial symmetry: compactness modulo symmetries on `[0, T₊)` holds with a frequency scale `N(t)`
  and a center `x(t)`, and the uniform bound is on `‖u‖_{X(ℝ)}`;
- **finite time** (Kenig–Merle's Lemmas 4.7–4.8): if a nonzero solution is compact modulo
  symmetries on `[0, T₊)` and `T₊ < ∞`, then `N(t) ≥ c/(T₊ − t)` with `c > 0`, and there is
  `x̄ ∈ E` such that `u(t)` and `v(t)` vanish outside `B̄(x̄, T₊ − t)` for `t ∈ [0, T₊)`;
- **normalization of the scale**: if a critical solution with `‖u‖_{X([0,∞))} = ∞` is compact
  modulo symmetries on `[0, ∞)` and `inf_{t≥0}N(t) = 0`, there is a critical solution `(w, z)`
  with `‖w‖_{X((−T₋,0])} = ∞`, such that either `T₋ < ∞`, or `T₋ = ∞` and `(w, z)` is compact
  modulo symmetries on `(−∞, 0]` with a scale `N ≥ ½`;
- **zero momentum** (their Propositions 4.10–4.11): a critical solution with
  `‖u‖_{X([0,T₊))} = ∞` that is compact modulo symmetries on `[0, T₊)` has `P(u, v) = 0` if
  `T₊ < ∞`, and also if `T₊ = ∞` and `inf_{t≥0}N(t) > 0`.

Route:
1. *The statements of §7.2.* The same argument, with §3.3, §7.1 for `(NLW)`, §5.3 for the small
   data, and `(D(f) + ‖g‖₂²)/d ≤ E(f, g)` for `D(f) ≤ D(W)` (§6.3): every profile has
   `‖φ^j‖²_{Ḣ¹×L²} ≤ dE_C < D(W)`, so its nonlinear profile has `D(U^j(t)) < D(W)` at the times of
   its frame, and energy `e_j ≥ ‖φ^j‖²_{Ḣ¹×L²}/d > 0`. The parameters come from §1.5 with the
   energy density `|∇f|² + |g|²`.
2. *Finite time.* Rescale to `T₊ = 1` (§1.3). The renormalized data `D_{N(t)}T_{−x(t)}(u, v)(t)` lie
   in a compact set, and continuous dependence (§5.4) with a finite cover gives a `τ₀ > 0` such that
   every solution with data in it lives on `[0, τ₀]`. By scaling, `u` lives on `[t, t + τ₀/N(t)]`,
   so `N(t)(1 − t) ≥ τ₀`. For the support, the tails of §1.5 at times `t_n → 1`, with `N(t_n) → ∞`,
   make the energy of `(u, v)(t_n)` outside `B(x(t_n), R(ε)/N(t_n))` at most `ε`, and the exterior
   smallness of §5.5, run backward from `t_n`, makes it at most `Cε` outside
   `B(x(t_n), 3R(ε)/(2N(t_n)) + t_n − t)` at every `t ∈ [0, t_n]`. At `t = 0` this bounds `x(t_n)`,
   as `(u, v)(0) ≠ 0` and its energy density does not concentrate on far balls of radius `1 + o(1)`.
   A limit point `x̄`, then `ε → 0`, gives the support of `∇u(t)` and `v(t)`, and `u(t) ∈ L^{2*}`
   vanishes where its gradient does, the complement of a ball being connected.
3. *Normalization* (Kenig–Merle, pp. 59–61). Choose `t_n → ∞` with `N(t_n) → 0` and
   `N(t_n) ≤ 2inf_{[0,t_n]}N`, and let `(w_n, z_n)(τ)` be `D_{N(t_n)}T_{−x(t_n)}` applied to
   `(u, v)(t_n + τ/N(t_n))`, a solution in `τ` by §1.3. Along a subsequence the data at `τ = 0`
   converge, by compactness, to the data of a critical solution `(w, z)`.
   - `‖w‖_{X((−T₋,0])} = ∞`: otherwise §5.4 bounds `‖w_n‖_{X([−t_nN(t_n), 0])} = ‖u‖_{X([0,t_n])}`
     uniformly in `n`.
   - If `T₋ = ∞`, then `t_nN(t_n) → ∞`. Otherwise, along a subsequence with `t_nN(t_n) → c`,
     continuous dependence (§5.4) makes `(w, z)(−c)` the strong limit of
     `D_{N(t_n)}T_{−x(t_n)}(u, v)(0)`, whose weak limit is `0` because `N(t_n) → 0`; but
     `E(w, z) = E_C > 0`.
   - For `τ ≤ 0` the relative scales `N(t_n + τ/N(t_n))/N(t_n)` are at least `½`. They, and the
     relative centers, stay bounded, because `(w_n, z_n)(τ) → (w, z)(τ) ≠ 0` and the renormalized
     data lie in the closure of the compact set, which does not contain `0`. Their limit points
     give a scale `N ≥ ½` and a center for `(w, z)` at `τ`.
4. *Zero momentum, finite time* (their Proposition 4.10, pp. 23–28). Rescale and translate to
   `x̄ = 0` and the lifespan `[−1, 0)`, with `u(t)` and `v(t)` supported in `B̄(0, |t|)`. If
   `P ≠ 0`, take `ω = P/|P|` in §5.6, so that `γ = ∫ v∂₁u = |P| > 0`. For small `l > 0` the boost
   `z` of the backward cone (§5.6) is a solution on `[−½, 0)` supported in `{|x| ≤ |t|}`. Its
   energy, computed through `∫_{−1/2}^{−1/4}E(z(t)) dt = ¼E(z(−½))` and the change of variables
   `Λ_l`, is `E_C − γl + o(l)` as `l → 0`; the computation uses the center-of-energy identity
   `∂ₜ∫x₁e = −∫ v∂₁u`, which follows from the local energy identity (§5.6 with `l = 0`). The same
   change of variables gives `D(z(t₀)) < D(W)` for some `t₀ ∈ [−½, −¼]`. Then `(SC)(E_C)` makes `z`
   global, while its support shrinks to the origin as `t → 0⁻`; so `(z, ∂ₜz)(0) = 0` and `z = 0` by
   uniqueness, against `E(z) > 0`.
5. *Zero momentum, infinite time* (their Proposition 4.11, pp. 28–39). First reduce to `T₋ = ∞`: if
   `T₋ < ∞`, then `‖u‖_{X((−T₋,0])} = ∞` by the criterion of §5.4, the backward compactness of step
   1 applies, and step 4 for `u(−t)`, whose momentum is `−P`, gives `P = 0`. With the lifespan `ℝ`,
   `N(t) ≥ A₀ > 0` gives tails that are uniform in `t` (their (4.10)) and a growth bound on the
   centers ((4.11)). Rescale by a large `R` and boost; the local energy of the boost on
   `{1 ≤ t ≤ 2, 3 ≤ |x| ≤ 8}` is small ((4.14)), so a cutoff `θ ≡ 1` on `|x| < 4` at a suitable
   `t₀ ∈ (1, 2)` gives data with `D < D(W)` and energy at most `E_C − γl/4` ((4.15)–(4.24)). The
   solution from these data has `L^{2(d+1)/(d−2)}` norm bounded independently of `R`, by the uniform
   bound of step 1 and the comparison of §5.3, and agrees with the boost on a cone by finite speed
   (§5.5). Undoing the boost bounds the `L^{2(d+1)/(d−2)}` norm of `u` on `[0, R/4] × B(0, R/4)`
   independently of `R`, against `‖u‖_{X([0,∞))} = ∞` and the comparison of §5.3.

Sources: Kenig–Merle 2008, the property `(SC)` and `E_C` (p. 18), Propositions 4.1–4.2
(pp. 18–19) without proofs, Corollary 4.5 (p. 20, the uniform bound), Lemma 4.6 (p. 20),
Lemmas 4.7 (p. 21) and 4.8 (pp. 21–22), Remark 4.9 (p. 22), Propositions 4.10 (pp. 23–28) and 4.11
(pp. 28–39), and the reduction to `λ ≥ A₀` in the proof of Theorem 7.1 (pp. 59–61). Their `λ(t)` is
the frequency scale `N(t)`. The proof of Lemma 4.8 derives "`≤ ε₀`" against an assumption
"`≥ ε₀`" (p. 22), which the argument with `ε₀/2` repairs. Page 24 prints the exponent
`2(N + 1)/(N − 1)` for `2(N + 1)/(N − 2)`, and the space exponent `2(N + 1)/(N − 2)` for
`2(N + 2)/(N − 2)` in the norm `X`. The proof of Proposition 4.11 opens with "we can assume
`T₋ = +∞`" (p. 28) and leaves out the reduction of step 5. Kenig's CBMS lectures give the
constructions for `d = 3`: `E_c` and Propositions 2.14–2.15 (p. 21, proofs pp. 23–29), Lemma 3.2
(pp. 31–33, the scale), Lemmas 3.3–3.4 and Remark 3.5 (pp. 33–35), and Theorem 3.6 (pp. 35–36, a
sketch of the momentum).

**Checks.**

- The rescaling `R^{(d−2)/2}u(Rx, Rt)` maps the lifespan `[0, T₊)` to `[0, T₊/R)` and the scale
  `N(t)` to `RN(Rt)`, so `N(t)(T₊ − t)` is invariant and the bound of the finite-time item does not
  depend on the normalization `T₊ = 1`.
- Signs under time reversal: `t ↦ (u(−t), −v(−t))` maps solutions to solutions (§1.3) and the
  momentum `∫ v∇u` to its negative, so the reduction in step 5 loses nothing.
- The Schrödinger analogue: §7.3 removes the momentum by a Galilean boost, which lowers the energy
  by `|P|²/(2M)`; the Lorentz boost of step 4 lowers it to first order, by `γl`.

*Needs:* §§1.3–1.5, §3.3, §§5.3–5.6, §6.3, §7.1, §7.2.

### Examples

- Small data: with `sup_n‖∇f_n‖₂ ≤ δ₀`, every nonlinear profile is a small-data solution, and §7.1
  holds with no hypothesis on the profiles.
- Two radial bumps at separated scales, `f_n = φ + D_{λ_n}ψ` with `λ_n → ∞` and small `φ, ψ`: two
  profiles with orthogonal frames, and `‖u_n‖_{S(ℝ)}^p → ‖U¹‖_{S(ℝ)}^p + ‖U²‖_{S(ℝ)}^p` by §7.1
  and §1.4.
- On the thresholds: `W`, `e^{it}Q` and `(W, 0)` are global, do not scatter, and lie on the
  boundaries of the regions of §7.2, §7.3 and §7.4; critical elements live strictly inside.

### Dependencies

Layers 1 and 3–6; NonlinearSchrodingerEquations §1.1, §2.2 and §7.1.

## Layer 8: rigidity

A solution below the threshold that is compact modulo symmetries is zero. This layer proves that
statement for the three equations, so that the critical elements of Layer 7 cannot exist. The tool
is the localized virial identity (§8.1), with Hölder's inequality on balls and annuli where the
sources use Hardy's inequality. For the Schrödinger equations the virial identity suffices
(§§8.2–8.3); the center of a cubic solution is controlled through its zero momentum. For the wave
equation the global case is a virial argument with the momentum (§8.4), and finite-time blow-up is
reduced to a self-similar one (§8.4), then to a degenerate elliptic equation (§8.5). That equation
is excluded by an own route (§8.8): Poincaré coordinates turn it into `Δz + 4|z|^{4/(d−2)}z = 0` on
the unit ball with vanishing boundary data, and boundedness (§8.6) and unique continuation (§8.7)
give `z = 0`. Throughout `d ∈ {3, 4, 5}` (`d = 3` for the cubic equation), and `χ ∈ C_c^∞(E)` is a
fixed radial function with values in `[0, 1]`, `χ = 1` on `B(0, 1)` and `χ = 0` outside
`B(0, 2)`.

### 8.1 Localized virial identities

For a solution `u` of `(NLS)` and a real function `a` on `E` write `M_a(t) = ∫ a|u(t)|²` and
`V_a(t) = 2Im∫ ū∇a·∇u`. For a real solution `(u, v)` of `(NLW)` let
`e = ½v² + ½|∇u|² + (μ/2*)|u|^{2*}` be the energy density of §5.5. Prove:
- **Schrödinger**: let `u` be an `Ḣ¹` solution on `I` of the energy-critical `(NLS)` (§4.1) and
  `a ∈ C_c^∞(E)` real, or an `H¹` solution on `I` of the cubic `(NLS)` (§5.1) and `a` smooth,
  real and bounded with bounded derivatives of orders `1` to `4`. Then `M_a` is twice
  continuously differentiable on `I`, `M_a′ = V_a`, and

      V_a′ = 4Re∫ ∂_j∂_ka ∂_jū ∂_ku − ∫ (Δ²a)|u|² + (2μα/(α + 2))∫ (Δa)|u|^{α+2};

- **wave**: let `(u, v)` be a real solution of `(NLW)` on `I` (§5.3), `a ∈ C_c^∞(E)` real and
  `ψ ∈ C_c^∞(E; E)`. Then `∫ a e`, `∫ a u v` and `∫ (ψ·∇u)v` are continuously differentiable on
  `I`, and

      ∂ₜ∫ a e = −∫ v ∇a·∇u,
      ∂ₜ∫ a u v = ∫ a(v² − |∇u|² − μ|u|^{2*}) − ∫ u ∇a·∇u,
      ∂ₜ∫ (ψ·∇u)v = ½∫ (div ψ)(|∇u|² − v²) − ∫ ∂_kψ_j ∂_ju ∂_ku + (μ/2*)∫ (div ψ)|u|^{2*};

- **localization, Schrödinger**: let `φ ∈ C_c^∞(E)` be radial with `φ(x) = |x|²` for `|x| ≤ 1`
  and `φ = 0` for `|x| ≥ 2`, and `a_R = R²φ(·/R)`. For the solutions of the first item, with `C`
  depending only on `φ` and `d`,

      V_{a_R}′ = 8∫_{|x|≤R} |∇u|² + (4dμα/(α + 2))∫_{|x|≤R} |u|^{α+2} + A_R,

  where `|A_R| ≤ C∫_{|x|≥R}(|∇u|² + |u|^{α+2}) + CR^{−2}∫_{R≤|x|≤2R}|u|²` and
  `|V_{a_R}| ≤ CR∫_{|x|≤2R}|u||∇u|`. For `Ḣ¹` solutions,
  `R^{−2}∫_{R≤|x|≤2R}|u|² ≤ C(∫_{|x|≥R}|u|^{2*})^{2/2*}` and `|V_{a_R}| ≤ CR²‖u‖_{2*}‖∇u‖₂`;
- **localization, wave** (Kenig–Merle 2008, Lemma 5.3): let `μ = −1`, `χ_R = χ(·/R)`,
  `ψ_R(x) = xχ(x/R)` and

      r(R) = ∫_{|x|≥R}(|∇u|² + v² + |u|^{2*}) + (∫_{|x|≥R}|u|^{2*})^{2/2*}.

  Then, with `|O(r(R))| ≤ Cr(R)` and `C` depending only on `χ` and `d`,

      ∂ₜ∫ (ψ_R·∇u)v = −(d/2)∫ v² + ((d − 2)/2)∫ (|∇u|² − |u|^{2*}) + O(r(R)),
      ∂ₜ∫ χ_R u v = ∫ (v² − |∇u|² + |u|^{2*}) + O(r(R)),
      ∂ₜ∫ ψ_R e = −∫ v∇u + O(r(R)),

  and `|∫(ψ_R·∇u)v| ≤ 2R‖∇u‖₂‖v‖₂`, `|∫χ_Ruv| ≤ CR‖u‖_{2*}‖v‖₂`.

Route:
- *Schrödinger.* Mollify in space: `u_δ = ρ_δ ∗ u` solves `i∂ₜu_δ + Δu_δ = G_δ` with
  `G_δ = ρ_δ ∗ F(u)`, and `F(u) ∈ L²(K; L²)` on compact intervals `K` (§4.1), or
  `F(u) ∈ C(I; L²)` for the cubic, as `H¹(ℝ³) ⊆ L⁶`. For `u_δ` differentiate under the integral and
  integrate by parts: the identities hold in integrated form with the extra terms
  `2Im∫ a ū_δ G_δ` in `M_a′` and `2Re∫ Ḡ_δ(2∇a·∇u_δ + (Δa)u_δ)` in `V_a′`, and without the last
  term of `V_a′`. Let `δ → 0`. The first extra term tends to `2Im∫ a ū F(u) = 0`, and the second
  to `2Re∫ F̄(u)(2∇a·∇u + (Δa)u)`, which is the last term of `V_a′` because
  `Re(|u|^αū∇u) = ∇|u|^{α+2}/(α + 2)`, after an integration by parts. The right sides are
  continuous in `t`, as `u ∈ C(I; Ḣ¹)` and `Ḣ¹ ⊆ L²_loc` (or `u ∈ C(I; H¹)`).
- *Wave.* For the strong solutions of §5.5 (`∂ₜu = v`, `∂ₜv = Δu − F(u)` in `L²`,
  `u ∈ H²_loc`) differentiate under the integral and integrate by parts; for instance
  `∫(ψ·∇v)v = −½∫(div ψ)v²` and `∫(ψ·∇u)Δu = −∫∂_kψ_j∂_ju∂_ku + ½∫(div ψ)|∇u|²`. For general
  solutions approximate the data in `Ḣ¹ × L²` by data in `(Ḣ¹ ∩ Ḣ²) × H¹` and pass to the limit
  in the integrated identities with continuous dependence (§5.4), as in the route of §5.5: every
  term is continuous on `Ḣ¹ × L²` for compactly supported weights, since `u ∈ L^{2*}`.
- *Localization.* On `|x| ≤ R`, `∂_j∂_ka_R = 2δ_jk`, `Δa_R = 2d` and `Δ²a_R = 0`, and
  `(2μα/(α + 2))·2d = 4dμα/(α + 2)`. The remainders live on `|x| ≥ R`, where `|∂²a_R|` and
  `|Δa_R|` are bounded and `|Δ²a_R| ≤ CR^{−2}`, supported in `R ≤ |x| ≤ 2R`. Hölder's inequality on
  the annulus, of measure at most `CR^d`, bounds `R^{−2}∫_{R≤|x|≤2R}|u|²`, and on `B(0, 2R)` gives
  `∫_{|x|≤2R}|u||∇u| ≤ CR‖u‖_{2*}‖∇u‖₂`. For the wave, `div ψ_R = d` and `∂_kψ_{R,j} = δ_jk` on
  `|x| ≤ R`, `|x||∇χ_R| ≤ C`, and `|∫u∇χ_R·∇u| ≤ C‖u‖_{L^{2*}(|x|≥R)}‖∇u‖_{L²(|x|≥R)} ≤ Cr(R)` by
  Hölder's inequality on the annulus; the third identity is the first one for the components
  `x_kχ_R` of `ψ_R`.

Sources: Kenig–Merle 2006, Lemma 5.6 (pp. 18–19), which refers to Merle and to Glassey for the
proof; Holmer–Roudenko, Lemma 4.1 (p. 11), whose Hessian term `4∫χ″|∇u|²` is the radial form,
valid when `u` is radial as well as the weight; Duyckaerts–Holmer–Roudenko, (6.5)–(6.7) (p. 15),
the non-radial form with the remainder `A_R`; Kenig–Merle 2008, Lemma 5.3 (p. 40), whose `r(R)`
contains `∫_{|x|≥R}|u|²|x|^{−2}` in place of the last term here; Kenig's CBMS lectures,
Lemma 3.10 (p. 36), for `d = 3`. NonlinearSchrodingerEquations §9.1 proves the unlocalized
identity at `a = |x|²` for data of finite variance in the subcritical range; the localized form
needs no finite variance.

**Checks.**

- The power terms: for the focusing energy-critical power, `2α/(α + 2) = 4/d` and
  `(4dμα/(α + 2)) = −8`, so `V′_{a_R} = 8∫_{|x|≤R}(|∇u|² − |u|^{2*}) + A_R`; for the focusing
  cubic, `(4dμα/(α + 2)) = −6`, so the main term is `8D − 6∫|u|⁴ = 8K` (§6.4) up to the tails.
- The forcing term with `G = μ|u|^αu`:
  `2Re∫ Ḡ(2∇a·∇u + (Δa)u) = −(4μ/(α + 2))∫(Δa)|u|^{α+2} + 2μ∫(Δa)|u|^{α+2}`, which is
  `(2μα/(α + 2))∫(Δa)|u|^{α+2}`.
- The combination of Kenig–Merle 2008, Lemma 5.4: `z_R = ∫(ψ_R·∇u)v + (d/2 − κ)∫χ_Ruv` has
  `z_R′ = −κ∫v² − (1 − κ)∫(|∇u|² − |u|^{2*}) + O(r(R))`, since `−d/2 + (d/2 − κ) = −κ` and
  `(d − 2)/2 − (d/2 − κ) = −(1 − κ)`: the left side of the coercivity bound of §6.3.

*Needs:* §4.1, §5.1, §§5.3–5.5.

### 8.2 Rigidity for the energy-critical Schrödinger equation

Let `α = 4/(d − 2)`. Prove:
- **no finite-time blow-up** (either sign): no maximal `Ḣ¹` solution with `T₊ < ∞` is compact
  modulo symmetries on `[0, T₊)`;
- **the global case**: let `μ = −1` and let `u` be a maximal `Ḣ¹` solution with
  `E(u₀) < E(W)` and `D(u₀) < D(W)` that is compact modulo symmetries on `[0, ∞)` with a bounded
  center and `inf_{t≥0}N(t) > 0`. Then `u = 0`;
- **rigidity** (Kenig–Merle's Theorem 5.1): let `μ = −1` and let `u` be a maximal `Ḣ¹` solution
  with `E(u₀) < E(W)` and `D(u₀) < D(W)` that is compact modulo symmetries on `[0, T₊)` with
  center `0`. Then `u = 0`.

Route:
1. *No finite-time blow-up* (Killip–Visan's proof). Compactness bounds `‖∇u(t)‖₂`, since `D_N` and
   `T_x` preserve the `Ḣ¹` norm.
   - *The scale blows up.* The closure `K` of the renormalized data is compact. Every `f ∈ K` has
     a maximal solution on some `[0, τ_f]`, and by continuous dependence (§4.1) so do the data
     near `f`; a finite cover gives `τ₀ > 0` such that every solution with data in `K` lives on
     `[0, τ₀]`. By the scaling of §1.3, `u` lives on `[t, t + τ₀N(t)^{−2}]`, so
     `N(t)²(T₊ − t) ≥ τ₀`.
   - *The local mass vanishes.* For `R, η > 0` split `∫_{|x|≤R}|u(t)|²` at `|x − x(t)| = ηR`: the
     inner part is at most `C(ηR)²‖u(t)‖_{2*}²` by Hölder's inequality, and the outer part at most
     `CR²(∫_{|x−x(t)|≥ηR}|u(t)|^{2*})^{2/2*}`, which tends to `0` as `t → T₊` by the tails of §1.5,
     because `ηRN(t) → ∞`.
   - *The mass.* By §8.1, `|∂ₜM_{χ_R}| ≤ CR^{−1}‖u‖_{L²(R≤|x|≤2R)}‖∇u‖₂ ≤ C‖u‖_{2*}‖∇u‖₂ ≤ C₁`,
     uniformly in `R`. Integrating from `t` to `T₊` and letting `R → ∞` gives `u(t) ∈ L²` with
     `‖u(t)‖₂² ≤ C₁(T₊ − t)`. By the agreement of §4.1 the mass of `u` is conserved, so `u = 0`,
     whose maximal solution is global.
2. *The global case* (Kenig–Merle's Case 2). With `N(t) ≥ A₀` and `|x(t)| ≤ C₀`, the tails of §1.5
   give for every `ε > 0` an `R(ε)` with `∫_{|x|≥R(ε)}(|∇u|² + |u|^{2*}) ≤ ε` for all `t ≥ 0`. By
   §6.2, with `δ₀ = 1 − E(u₀)/E(W)`, `D(u(t)) − ∫|u(t)|^{2*} ≥ (2δ₁/3)D(u(t))` and
   `D(u(t)) ≥ (2/d)D(u₀)`. So the localization of §8.1 gives
   `V′_{a_R} ≥ (16δ₁/(3d))D(u₀)` for `R` large and all `t ≥ 0`, while
   `|V_{a_R}| ≤ CR²‖u‖_{2*}‖∇u‖₂ ≤ C′R²D(W)`. Integrating over `[0, t]` and letting `t → ∞` gives
   `D(u₀) = 0`.
3. *Rigidity* (Kenig–Merle's proof of Theorem 5.1). Let `u₀ ≠ 0`, so `E(u₀) ≥ D(u₀)/d > 0` (§6.2).
   If `T₊ < ∞`, step 1 applies, and if `T₊ = ∞` and `inf N > 0`, step 2. Otherwise
   `inf_{t≥0}N(t) = 0`, and it is approached only along times `t_n → ∞`: along `t_n → t* < ∞`,
   `D_{N(t_n)}u(t_n)` would tend weakly to `0` (§1.4) inside a compact set that misses `0`. Choose
   `t_n → ∞` with `N(t_n) → 0` and `N(t_n) ≤ 2inf_{[0,t_n]}N`, and let
   `w_n(τ) = D_{N(t_n)}u(t_n + τN(t_n)^{−2})`, solutions in `τ` by §1.3. Along a subsequence
   `w_n(0) → w₀` in `Ḣ¹`; let `w` be the maximal solution from `w₀`, with lifespan
   `(−T₋(w), T₊(w))`.
   - `E(w₀) = E(u₀) ∈ (0, E(W))`, and `D(w₀) ≤ (1 − δ₁)D(W)` by §6.2.
   - `liminf_n t_nN(t_n)² ≥ T₋(w)`: if `t_nN(t_n)² → c < T₋(w)` along a subsequence, continuous
     dependence (§4.1) makes `w(−c)` the strong limit of `w_n(−t_nN(t_n)²) = D_{N(t_n)}u₀`, whose
     weak limit is `0` because `N(t_n) → 0`; then `w = 0`, against `E(w₀) > 0`.
   - For `τ ∈ (−T₋(w), 0]` and large `n`, `w_n(τ) → w(τ)` (§4.1), and `D_{N_n(τ)}w_n(τ)` lies in
     `K`, with `N_n(τ) = N(t_n + τN(t_n)^{−2})/N(t_n) ≥ ½`. The `N_n(τ)` are bounded, because
     `w(τ) ≠ 0` and `K` misses `0`, and a limit point `N_w(τ) ≥ ½` puts `D_{N_w(τ)}w(τ)` in `K`.

   So `conj w(−τ)` (§1.3) is compact modulo symmetries on `[0, T₋(w))` with center `0` and scale at
   least `½`, and steps 1–2 give `w = 0`, a contradiction.

Sources: Kenig–Merle 2006, Theorem 5.1 (p. 17), Proposition 5.3 (p. 17), Remark 5.4 (pp. 17–18),
Lemma 5.5 (p. 18), the proof of Proposition 5.3 (Case 1, pp. 19–20; Case 2, pp. 20–21) and the proof
of Theorem 5.1 (pp. 21–22); Killip–Visan, Theorem 6.7 (p. 82, proof pp. 82–83), for either sign,
with `N(t) → ∞` from their Corollary 5.19 (p. 68). Kenig–Merle's (5.8) cites "Lemma 4.6, i)" for
Lemma 5.6 i). Their Case 1 opens by saying that only a bound on `‖∇u(t)‖₂` is needed, but its proof
that `λ(t) → ∞` uses `λ(t) ≥ A₀`; step 1 uses the compactness instead. The closing remark of the
proof of Theorem 5.1, that it applies to non-radial solutions with the extra parameter `x(t_n)`,
leaves out the bound `|x(t)| ≤ C₀` that Case 2 assumes; §8.3 shows what controlling the center
takes. Hardy's inequality in their (5.8), Lemma 5.5 iii)–iv) and Case 2 is replaced here by Hölder's
inequality on balls and annuli.

**Checks.**

- Scaling: `N(t)²(T₊ − t)` is invariant under the scaling of §1.3, so the bound of step 1 does not
  depend on a normalization.
- `W` is stationary, hence compact modulo symmetries, and lies on both thresholds: the rigidity
  fails there, and step 2 uses the strict inequalities through `δ₁ > 0`.
- In step 3, `N_n(τ) ≥ ½` is the choice `N(t_n) ≤ 2inf_{[0,t_n]}N`: for `τ ≤ 0` and large `n` the
  time `t_n + τN(t_n)^{−2}` lies in `[0, t_n]`.

*Needs:* §§1.3–1.5, §4.1, §6.2, §8.1.

### 8.3 Rigidity for the cubic equation

Let `d = 3`, `y(f)` as in §6.4 and `P(f) = Im∫ f̄∇f` the momentum of NonlinearSchrodingerEquations
§1.1. Prove:
- **the center** (Duyckaerts–Holmer–Roudenko's Lemma 5.1): if `u` is a nonzero global `H¹` solution
  of the cubic `(NLS)`, either sign, with `P(u₀) = 0`, compact modulo symmetries on `[0, ∞)` in `H¹`
  with a continuous center `x(t)`, then `x(t)/t → 0` as `t → ∞`;
- **rigidity** (their Theorem 6.1): let `μ = −1` and `u₀ ∈ H¹` with `P(u₀) = 0`,
  `M(u₀)E(u₀) < M(Q)E(Q)` and `y(u₀) < 1`, and suppose that the global solution `u` (§6.4) is
  compact modulo symmetries on `[0, ∞)` in `H¹` with a continuous center. Then `u₀ = 0`.

Route:
1. *The center.* Translate so that `x(0) = 0`, and let `M = M(u₀) > 0`. The tails of §1.5 give
   `R₀(ε)` with `∫_{|x−x(t)|≥R₀(ε)}(|u|² + |∇u|²) ≤ ε` for all `t`. Let `θ ∈ C_c^∞(ℝ)` with
   `θ(s) = s` for `|s| ≤ 1`, `|θ(s)| ≤ |s|`, `‖θ′‖_∞ ≤ 4` and `‖θ‖_∞ ≤ 2/√3`, put
   `Θ(x) = (θ(x₁), θ(x₂), θ(x₃))`, so that `|Θ| ≤ 2`, and let `z_R(t) = ∫ RΘ(x/R)|u(t)|²`.
   - By §8.1, componentwise, `∂ₜz_{R,j} = 2Im∫ θ′(x_j/R)ū∂_ju`. The momentum is conserved
     (NonlinearSchrodingerEquations §7.1) and zero, so `2Im∫ū∂_ju = 0` may be subtracted; the
     difference lives on `|x_j| ≥ R`, and `|z_R′| ≤ 5√3∫_{|x|≥R}(|u|² + |∇u|²)`.
   - If `|x(t_n)| ≥ ε₀t_n` along `t_n → ∞`, with `ε₀ ≤ 1`, let `R_n = |x(t_n)| → ∞`, `t̃_n` the
     first time with `|x(t)| = R_n`, so `t̃_n → ∞` and `R_n ≥ ε₀t̃_n`, and `R̃_n = R_n + R₀(ε)`.
     On `[0, t̃_n]` the set `|x| ≥ R̃_n` lies in `|x − x(t)| ≥ R₀(ε)`, so `|z′_{R̃_n}| ≤ 5√3ε`.
   - Splitting at `|x| = R₀(ε)` and at `|x − x(t̃_n)| = R₀(ε)`, where `RΘ(x/R) = x` inside:
     `|z_{R̃_n}(0)| ≤ R₀(ε)M + 2R̃_nε` and `|z_{R̃_n}(t̃_n)| ≥ R̃_n(M − 3ε) − 2R₀(ε)M`.
   - Hence `5√3εt̃_n ≥ R̃_n(M − 5ε) − 3R₀(ε)M`. With `ε = Mε₀/16`, divide by `t̃_n` and let
     `n → ∞`: `5√3/16 ≥ 1 − 5ε₀/16 ≥ 11/16`, which is false.
2. *Rigidity.* Let `u₀ ≠ 0`. By §6.4, `K(u(t)) ≥ δ′D(u(t))` and `D(u(t)) ≥ 2E(u₀) > 0`, so
   `8D(u(t)) − 6∫|u(t)|⁴ = 8K(u(t)) ≥ 16δ′E(u₀)`. By §8.1, for `R ≥ 1`,
   `V′_{a_R} ≥ 16δ′E(u₀) − C∫_{|x|≥R}(|∇u|² + |u|² + |u|⁴)` and
   `|V_{a_R}| ≤ CR‖u‖₂‖∇u‖₂ ≤ CR‖Q‖₂‖∇Q‖₂`. Take the tails of §1.5 with an `ε` that makes the
   remainder at most `8δ′E(u₀)`, and `η > 0`; step 1 gives `t₀(η)` with `|x(t)| ≤ ηt` for `t ≥ t₀`.
   With `R = R₀(ε) + ηt₁`, `V′_{a_R} ≥ 8δ′E(u₀)` on `[t₀, t₁]`, so
   `8δ′E(u₀)(t₁ − t₀) ≤ 2C(R₀(ε) + ηt₁)‖Q‖₂‖∇Q‖₂`. For `η = 2δ′E(u₀)/(C‖Q‖₂‖∇Q‖₂)`, letting `t₁ → ∞`
   gives `8δ′E(u₀) ≤ 4δ′E(u₀)`, which is false.

Sources: Duyckaerts–Holmer–Roudenko, §5 with (5.1) and Lemma 5.1 (pp. 11–13), and §6 with
Theorem 6.1, Lemma 6.2 and the proof (pp. 14–16); Holmer–Roudenko, Theorem 6.1 (p. 29, proof
pp. 30–31), the radial case, where the center is `0` and step 1 is not needed, with their Lemma 5.6
(p. 29) for the tails. Three slips in the proof of Lemma 5.1, none of which affects the conclusion:
with `‖θ‖_∞ ≤ 2` the field
`(θ(x₁), θ(x₂), θ(x₃))` has norm up to `2√3`, not `2`, so `‖θ‖_∞ ≤ 2/√3` is needed for
`|φ_R| ≤ 2R`; the componentwise bound gives the constant `5√3` in (5.4), not `5`; and (5.7) should
read `R̃_n(M[u] − 3ε) − 2R₀(ε)M[u]`, which puts `3R₀(ε)M[u]` in the next display. With these,
`ε = M[u]ε₀/16` and `ε₀ ≤ 1` give the contradiction. Theorem
6.1 applies Lemma 5.1 and so needs a continuous `x(·)`, which its statement omits; the critical
element of §7.3 has one (§1.5).

**Checks.**

- The contradiction in step 1: `5√3 < 9 < 11`.
- `P = 0` is needed in step 1: the boost `u_v` of `e^{it}Q` (NonlinearSchrodingerEquations §2.2)
  is compact modulo symmetries with center `vt` and momentum `(v/2)M(Q) ≠ 0`.
- The coercivity degenerates on the threshold: `K(Q) = 0` and `y(Q) = 1` (§6.4), and `e^{it}Q` is
  compact modulo symmetries with `P = 0`.

*Needs:* §1.5, §5.1, §6.4, §8.1; NonlinearSchrodingerEquations §1.1, §2.2 and §7.1.

### 8.4 Rigidity for the wave equation: the global case and self-similar blow-up

Let `μ = −1`, and let `(u, v)` be a maximal real solution of `(NLW)` (§5.3) with
`E = E(u₀, u₁) < E(W)`, `D(u₀) < D(W)` and `P(u₀, u₁) = 0`, compact modulo symmetries on
`[0, T₊)` with continuous parameters (§1.5). Prove:
- **the global case** (Kenig–Merle's Theorem 5.1 for `T₊ = ∞`): if `T₊ = ∞` and
  `inf_{t≥0}N(t) > 0`, then `(u, v) = 0`;
- **self-similarity** (their Lemma 5.6 and Proposition 5.7): if `T₊ < ∞` and `(u, v) ≠ 0`, then
  after the scaling and translation of §1.3 that make `T₊ = 1` and `x̄ = 0` in §7.4, `u(t)` and
  `v(t)` vanish outside `B̄(0, 1 − t)`, there are `0 < c ≤ C` with `c ≤ N(t)(1 − t) ≤ C` on
  `[0, 1)`, and `{D_{1/(1−t)}(u, v)(t) : 0 ≤ t < 1}` is precompact in `Ḣ¹ × L²`.

Route:
1. *Bounds.* If `(u, v) ≠ 0`, §6.3 gives, at every time,
   `(D(u) + ‖v‖₂²)/d ≤ E ≤ (D(u) + ‖v‖₂²)/2`, so `E > 0`, and for `0 < κ < 1`
   `κ‖v‖₂² + (1 − κ)(D(u) − ∫|u|^{2*}) ≥ c_κE` with `c_κ = min(2κ, (4/3)(1 − κ)δ₁) > 0`. Fix
   `κ = ½`.
2. *The global case.* Translate so that `x(0) = 0`. With `N(t) ≥ A₀`, the tails of §1.5 give, for
   `ε > 0`, an `R₀(ε)` such that the quantity `r(R)` of §8.1, computed on `|x − x(t)| ≥ R₀(ε)`,
   is at most `ε` for all `t`.
   - *The exit time is at most `CR`* (their Lemma 5.4). For `R > 2R₀(ε)` let `t₀(R)` be the first
     time with `|x(t)| = R − R₀(ε)`. Before it, `|x| ≥ R` implies `|x − x(t)| ≥ R₀(ε)`, so
     `r(R) ≤ ε`, and `z_R = ∫(ψ_R·∇u)v + (d/2 − κ)∫χ_Ruv` has `z_R′ ≤ −c_κE + Cε ≤ −c_κE/2` for
     small `ε` (§8.1 and step 1). As `|z_R| ≤ C₁RE` (§8.1), `t₀(R)` exists and is at most
     `4C₁R/c_κ`.
   - *The exit time is at least `c₀R/ε`* (their Lemma 5.5). The momentum is conserved and zero
     (§5.5), so `y_R = ∫ψ_Re` has `|y_R′| ≤ Cε` on `[0, t₀(R)]` (§8.1). Split at
     `|x − x(t)| = R₀(ε)`, where `ψ_R(x) = x` inside: `|y_R(0)| ≤ C(R₀(ε) + Rε)`, and, as `∫e = E`
     and `|x(t₀)| = R − R₀(ε)`, `|y_R(t₀)| ≥ (R − R₀(ε))(E − Cε) − C(R₀(ε) + Rε)`, at least `RE/4`
     for small `ε` and large `R`. So `RE/4 − C(R₀(ε) + Rε) ≤ Cεt₀(R)`.
   - Together, `c₀R/ε ≤ 4C₁R/c_κ` fails for small `ε` and large `R`. So `(u, v) = 0`.
3. *Self-similarity.* By §7.4, after the normalization, the support lies in `B̄(0, 1 − t)` and
   `N(t)(1 − t) ≥ c`.
   - *The upper bound* (their Lemma 5.6). With a cutoff equal to `1` on `B(0, 1)`, §8.1 applies to
     `z(t) = ∫(x·∇u)v + (d/2 − κ)∫uv` and gives `z′ ≤ −c_κE`, while `|z(t)| ≤ C(1 − t)` by Hölder's
     inequality on `B(0, 1 − t)`. So `z(t) → 0` and `z(t) ≥ c_κE(1 − t)`. If
     `N(t_n)(1 − t_n) → ∞` along `t_n → 1`, then `|x(t_n)| ≤ 2(1 − t_n)` for large `n`: otherwise
     `B(x(t_n), 1 − t_n)` misses the support, and the tails make `‖(u, v)(t_n)‖_{Ḣ¹×L²}` small,
     against step 1. Since `P = 0`, `z(t_n) = ∫((x − x(t_n))·∇u)v + (d/2 − κ)∫uv`. Split at
     `|x − x(t_n)| = η(1 − t_n)`: the inner parts are at most `Cη(1 − t_n)` by Hölder's
     inequality, and the outer parts are `o(1 − t_n)` by the tails, as `η(1 − t_n)N(t_n) → ∞`.
     So `z(t_n) = o(1 − t_n)`, against `z ≥ c_κE(1 − t)`.
   - *Compactness* (their Proposition 5.7). As `c ≤ N(t)(1 − t) ≤ C`, `D_{1/(1−t)}` and `D_{N(t)}`
     differ by dilations `D_a` with `a` in a compact subset of `(0, ∞)`, so
     `{D_{1/(1−t)}T_{−x(t)}(u, v)(t)}` is precompact and misses `0`. Its elements vanish outside
     `B̄(−x(t)/(1 − t), 1)` and, by the tails, carry a fixed amount of energy in a fixed ball, so
     `|x(t)| ≤ C(1 − t)`. Since `D_{1/(1−t)}T_{−x(t)} = T_{−x(t)/(1−t)}D_{1/(1−t)}`, the set
     `{D_{1/(1−t)}(u, v)(t)}` is the image of a precompact set under translations in a bounded set.

Sources: Kenig–Merle 2008, Theorem 5.1 and Remark 5.2 (p. 39), (5.1)–(5.3) (p. 40), Lemma 5.4
(p. 41), Lemma 5.5 (pp. 41–42), the proof of Theorem 5.1 for `T₊ = ∞` (p. 43), (5.4)–(5.5)
(p. 43), Lemma 5.6 (pp. 43–45) and Proposition 5.7 (p. 45); Kenig's CBMS lectures, Theorem 3.9
(p. 36), Lemmas 3.10–3.12 (pp. 36–37), Lemma 3.13 (p. 38) and Proposition 3.14 (p. 39), for
`d = 3`. Remark 5.2 takes continuous parameters from their Lemma 4.6 (p. 20); §1.5 provides them.
Their `x(t)/λ(t)` is the center `x(t)` here, up to sign. The proof of Lemma 5.6 uses Hardy's
inequality for `∫uv`; Hölder's inequality on balls replaces it.

**Checks.**

- `(W, 0)` is global and compact modulo symmetries, with `P = 0`, `E = E(W)` and `D = D(W)`: the
  strict inequalities enter through `c_κ > 0`, that is `δ₁ > 0`.
- The rescaling `R^{(d−2)/2}u(Rx, Rt)` maps `N(t)(T₊ − t)` to itself (§7.4), so the bounds
  `c ≤ N(t)(1 − t) ≤ C` do not depend on the normalization.
- The exit-time argument uses `P = 0` only through `y_R′`, and the boost of `(W, 0)` (§5.6), a
  traveling wave with nonzero momentum, has a center moving at constant speed.

*Needs:* §1.3, §1.5, §5.3, §5.5, §5.6, §6.3, §7.4, §8.1.

### 8.5 Self-similar variables

Let `(u, v)` be as in the self-similarity item of §8.4: `T₊ = 1`, supported in `B̄(0, 1 − t)`,
with `E > 0` and `D_{1/(1−t)}(u, v)(t)` precompact. For `0 < δ < 1` and `0 ≤ t < 1` put
`τ = 1 + δ − t`, `s = −log τ`, `y = x/τ` and

    w_δ(y, s) = τ^{(d−2)/2}u(τy, t),   ρ(y) = (1 − |y|²)^{−1/2},   c_d = d(d − 2)/4,

and let `B₁` be the open unit ball. Prove:
- **the equation**: `w_δ(·, s)` and `∂_sw_δ(·, s)` vanish outside `|y| ≤ 1 − δe^s`, and in the
  sense of distributions on `B₁ × (−log(1 + δ), log(1/δ))`

      ∂_s²w = ρ⁻¹div(ρ∇w − ρ(y·∇w)y) − c_dw + |w|^{4/(d−2)}w − 2y·∇∂_sw − (d − 1)∂_sw;

- **bounds** (Kenig–Merle's Lemma 6.1): for `0 ≤ s < log(1/δ)`, `w_δ(s) ∈ H¹₀(B₁)` and, with `C`
  independent of `δ` and `s`, writing `|q|² = |∇w|² + |∂_sw|² + |w|² + |w|^{2*}`,
  - `∫(|∇w|² + |w|^{2*} + |∂_sw|² + |w|²(1 − |y|²)^{−2}) ≤ C`;
  - `∫|q|²log(1/(1 − |y|²)) ≤ C log(1/δ)` and `∫|q|²ρ ≤ Cδ^{−1/2}`;
- **the Lyapunov functional** (their (6.5) and Proposition 6.2):

      Ẽ(s) = ∫_{B₁} (½(∂_sw)² + ½(|∇w|² − (y·∇w)²) + (c_d/2)w² − |w|^{2*}/2*) ρ dy

  satisfies `Ẽ(s₂) − Ẽ(s₁) = ∫_{s₁}^{s₂}∫(∂_sw)²(1 − |y|²)^{−3/2} dy ds` and `Ẽ(s) → E` as
  `s → log(1/δ)`, so that `−Cδ^{−1/2} ≤ Ẽ(s) ≤ E`; and, with `b = w∂_sw|y|²(1 − |y|²)^{−1}`,

      [½∫(w∂_sw − ((d + 1)/2)w²)ρ]_{s₁}^{s₂}
          = −∫_{s₁}^{s₂}Ẽ + (1/d)∫_{s₁}^{s₂}∫|w|^{2*}ρ + ∫_{s₁}^{s₂}∫((∂_sw)² + ∂_sw y·∇w + b)ρ;

- **decay** (their Lemmas 6.4–6.6 and Corollary 6.7): for small `δ` there is
  `s_δ ∈ [1, (log(1/δ))^{3/4}]` with
  `∫_{s_δ}^{s_δ+(log(1/δ))^{1/8}}∫(∂_sw_δ)²(1 − |y|²)^{−3/2} dy ds ≤ C(log(1/δ))^{−1/8}`;
- **the stationary limit** (their Remark 6.8, Lemma 6.9 and Proposition 6.10): there are
  `δ_j → 0`, `S > 0` and a real `w* ∈ H¹₀(B₁)` with `w* ≠ 0`, such that
  `w_{δ_j}(·, s_{δ_j} + s) → w*` in `H¹₀(B₁)` and `∂_sw_{δ_j}(·, s_{δ_j} + s) → 0` in `L²`,
  uniformly for `s ∈ [0, S]`, `w*` solves

      ρ⁻¹div(ρ∇w* − ρ(y·∇w*)y) − c_dw* + |w*|^{4/(d−2)}w* = 0

  weakly in `B₁`, and `∫|w*|²(1 − |y|²)^{−2} + ∫|w*|^{2*}ρ + ∫(|∇w*|² − (y·∇w*)²)ρ < ∞`.

Route:
- *The equation.* With `k = (d − 2)/2`, `∂ₜu = τ^{−d/2}(kw + y·∇w + ∂_sw)`, and
  `∂ₜ²u − Δu − |u|^{4/(d−2)}u` equals `τ^{−(d+2)/2}` times
  `∂_s²w + 2y·∇∂_sw + (2k + 1)∂_sw + yᵀ∇²w y + (2k + 2)y·∇w + k(k + 1)w − Δw − |w|^{4/(d−2)}w`.
  Also `Δw − yᵀ∇²w y − d y·∇w = ρ⁻¹div(ρ(∇w − (y·∇w)y))`, because `∇ρ = ρy/(1 − |y|²)`. The
  change of variables is a diffeomorphism of `{(x, t) : |x| < 1 + δ − t, 0 ≤ t < 1}` onto its
  image, so the computation holds in the sense of distributions; the support follows from
  `(1 − t)/τ = 1 − δe^s`.
- *Bounds.* Change variables back: `∫|∇w|² = ∫|∇u|²`, `∫|w|^{2*} = ∫|u|^{2*}` and
  `∂_sw = τ^{d/2}v(τy, t) − kw − y·∇w`, with the bounds of §8.4, step 1, and Sobolev's inequality.
  For `∫|w|²(1 − |y|²)^{−2}` use the ball bound of §1.2, as `(1 − |y|²)^{−2} ≤ (1 − |y|)^{−2}`. On
  the support `1 − |y|² ≥ δe^s ≥ δ`, which gives the other two bounds.
- *The Lyapunov functional.* Multiply the equation by `ρ∂_sw`, respectively `ρw`, integrate over
  `B₁` and integrate by parts. The first gives
  `dẼ/ds = ∫(∂_sw)²(d − (d − 1) + |y|²(1 − |y|²)^{−1})ρ`, the stated identity. Justify both for
  strong solutions (§5.5) with data mollified at a scale below `δ`, which stay supported in
  `|y| < 1` by finite speed (§5.5), and pass to the limit with §5.4. As `s → log(1/δ)` the
  support shrinks to `|y| ≤ (1 − t)/τ → 0`, where `ρ → 1`; in the variables `(x, t)` the
  integrand of `Ẽ` tends to the energy density, while the terms with `w²` and `(y·∇w)²` tend to
  `0` by Hölder's inequality on `B(0, 1 − t)`, and energy is conserved (§5.5).
- *Decay.* Their route: Lemma 6.4 bounds `∫_0^1∫(∂_sw)²(1 − |y|²)^{−1}` by `C log(1/δ)`,
  Lemma 6.5 bounds `∫_0^1∫|w|^{2*}ρ` and `−Ẽ(1)` by `C(log(1/δ))^{1/2}` with the second identity,
  and Lemma 6.6 bounds the dissipation on `[1, (log(1/δ))^{3/4}]` by `C(log(1/δ))^{1/2}`; split that
  interval into about `(log(1/δ))^{5/8}` pieces of length `(log(1/δ))^{1/8}`.
- *The stationary limit.* Let `t_δ = 1 + δ − e^{−s_δ}`; then `δe^{s_δ} ≤ δe^{(log(1/δ))^{3/4}}`,
  so `(1 − t_δ)/(1 + δ − t_δ) → 1`. By the precompactness of §8.4, along `δ_j → 0` the data
  `D_{1/(1+δ_j−t_{δ_j})}(u, v)(t_{δ_j})` converge in `Ḣ¹ × L²`; the solutions from them converge
  uniformly on some `[0, T*]` (§5.4) and are, by uniqueness and §1.3, rescaled time translates of
  `u`. In self-similar variables with `δ = 0` and `s = −log(1 − τ)` they are
  `w_{δ_j}(·, s_{δ_j} + s)`, and the limit is a solution `w*` of the equation of the first item on
  `[0, S]`, `S = −log(1 − T*/2)`. By the decay item and Fatou's lemma `∂_sw* = 0`, so `w*` solves
  the stationary equation. If `w* = 0`, the formula for `∂_sw` makes
  `D_{1/(1+δ_j−t_{δ_j})}(u, v)(t_{δ_j})` tend to `0` in `Ḣ¹ × L²`, and so `(u, v)(t_{δ_j})` by
  scaling, against `‖(u, v)(t)‖²_{Ḣ¹×L²} ≥ 2E > 0`. The weighted bounds hold uniformly in `j` on
  `[s_{δ_j}, s_{δ_j} + S]`, by the second identity, the bounds and the decay item with the
  Cauchy–Schwarz inequality, and by `Ẽ ≤ E` for the gradient term; Fatou's lemma passes them to
  `w*`.

Sources: Kenig–Merle 2008, §6: (6.1)–(6.3) (p. 46), Lemma 6.1 (pp. 46–47), (6.5) and Proposition 6.2
(pp. 47–49), Corollary 6.3 (p. 49), Lemmas 6.4 (p. 49), 6.5 (pp. 49–50) and 6.6 (pp. 50–51),
Corollary 6.7 and Remark 6.8 (p. 51), the construction of `w*` (pp. 51–53), Lemma 6.9 (pp. 53–54)
and Proposition 6.10 (pp. 54–55); Kenig's CBMS lectures, Lemma 3.16, Corollary 3.17 and Lemma 3.18
(p. 41), Corollary 3.19 (p. 42) and the proof that `w* ≠ 0` (p. 42), which the last step follows.
Kenig and Merle take the identities from Merle and Zaag's work on subconformal powers; they are
derived here by direct computation. The bound `δe^{s_δ} ≤ δ^{1/4}` in Remark 6.8 needs
`(log(1/δ))^{1/4} ≥ 4/3`, that is `δ ≤ e^{−256/81}`.

**Checks.**

- The coefficients: with `k = (d − 2)/2`, `2k + 1 = d − 1`, `2k + 2 = d` and `k(k + 1) = c_d`.
- The direction of monotonicity: `dẼ/ds ≥ 0`, so `Ẽ` increases to `E`; the lower bound
  `−Cδ^{−1/2}` is the last bound of the second item, as `ρ ≤ (δe^s)^{−1/2} ≤ δ^{−1/2}` on the
  support for `s ≥ 0`.
- The constant `c_d^{(d−2)/4}` solves the stationary equation (`c_dw = w^{(d+2)/(d−2)}`). It is the
  transform with `δ = 0` of the blow-up `c_d^{(d−2)/4}(1 − t)^{−(d−2)/2}` of the ordinary
  differential equation, which has infinite energy, and it does not lie in `H¹₀(B₁)`.

*Needs:* §1.2, §1.3, §§5.3–5.5, §8.4.

### 8.6 Boundedness for the critical elliptic equation

Let `Ω ⊆ E` be open. Prove:
- **integrability** (Trudinger's step, iterated): if `z ∈ H¹_loc(Ω)` is real and solves `−Δz = Vz`
  weakly with `V ∈ L^{d/2}_loc(Ω)`, then `z ∈ L^p_loc(Ω)` for every `p < ∞`;
- **boundedness and regularity**: if `z ∈ H¹_loc(Ω)` is real and solves
  `Δz + 4|z|^{4/(d−2)}z = 0` weakly in `Ω`, then `z ∈ L^∞_loc(Ω) ∩ H²_loc(Ω)`.

Route:
- *Integrability.* Let `z ∈ L^q_loc(Ω)` with `q ≥ 2*`, which holds for `q = 2*`. For
  `η ∈ C_c^∞(Ω)`, `L > 0`, `G(z) = z min(|z|, L)^{q−2}` and `w_L = z min(|z|, L)^{(q−2)/2}`,
  test the equation with `η²G(z)`, an `H¹` function with compact support since `G` is Lipschitz.
  As `G′(z) ≥ min(|z|, L)^{q−2}`, `|∇w_L|² ≤ (q/2)G′(z)|∇z|²` and `zG(z) = w_L²`, this gives
  `∫η²|∇w_L|² ≤ q∫|V|η²w_L² + 2q∫|∇η|²w_L²`. If
  `2qS‖V‖_{L^{d/2}(supp η)} ≤ ½`, with `S` the constant of Sobolev's inequality
  `‖f‖_{2*}² ≤ S‖∇f‖₂²`, the first term is absorbed through
  `∫|V|η²w_L² ≤ ‖V‖_{L^{d/2}(supp η)}‖ηw_L‖_{2*}²`, and `‖ηw_L‖_{2*}² ≤ C∫_{supp η}|z|^q`
  uniformly in `L`. Let `L → ∞`: `|z|^{q/2} ∈ L^{2*}` where `η = 1`, that is
  `z ∈ L^{qd/(d−2)}` there. Balls on which `‖V‖_{L^{d/2}}` is small exist around every point,
  because `|V|^{d/2}` is locally integrable. Iterate along `q_k = 2*(d/(d − 2))^k`.
- *Boundedness and regularity.* `V = 4|z|^{4/(d−2)} ∈ L^{d/2}_loc` because `z ∈ L^{2*}_loc`, so
  `z ∈ L^p_loc` for every `p`, and `f = 4|z|^{4/(d−2)}z ∈ L^r_loc` for every `r < ∞`. The
  inhomogeneous estimate of PDE §5.4 (`−Δz = f`, `f ∈ L^r` with `r > d/2`) gives
  `z ∈ L^∞_loc`. Then `f ∈ L²_loc`, and the interior `H²` regularity of PDE §5.1 for a constant
  principal matrix, `TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL`, gives
  `z ∈ H²_loc`.

Sources: Trudinger 1968, Theorem 3 (printed p. 271) and its proof (pp. 272–273): one step with
test functions after Serrin, on balls where the local `L^{n/2}` norm of the potential is small,
followed by the Lemma of p. 268, the boundedness for linear equations with a potential in `L^r`,
`r > n/2`; here PDE §5.4 replaces the Lemma, and the step is iterated so that the right-hand side
lies in some `L^r` with `r > d/2`. Kenig–Merle 2008 cite "the well-known argument of Trudinger"
for this step (p. 56).

**Checks.**

- The exponents: `q_k → ∞` because `d/(d − 2) > 1`; for `d = 3` one step already gives
  `z ∈ L^{18}_loc` and `f ∈ L^{18/5}_loc` with `18/5 > 3/2`.
- The space `L^{d/2}` is sharp: for `0 < a < (d − 2)/2`, `z = |x|^{−a}` lies in `H¹_loc(E)` and
  solves `−Δz = Vz` with `V = a(d − 2 − a)|x|^{−2}`, which lies in `L^r_loc` for every `r < d/2`
  but not in `L^{d/2}_loc`, and `z ∉ L^p_loc` for `p ≥ d/a`.
- The nonlinearity at `W`: `−ΔW = W^{(d+2)/(d−2)}`, and
  `z(x) = c_d^{(d−2)/4}(1 + |x|²)^{−(d−2)/2} = 2^{−(d−2)/2}D_λW(x)` with `λ = (d(d − 2))^{−1/2}`
  solves `Δz + 4|z|^{4/(d−2)}z = 0` on `E`, with `z ∈ L^∞ ∩ H²_loc`.

*Needs:* §1.2; PDE §1.4 (Sobolev's inequality), §5.1 and §5.4.

### 8.7 Unique continuation

Prove: let `Ω ⊆ E` be a bounded connected open set, `g : ℝ → ℝ` continuous with `|g(s)| ≤ C|s|`,
and
`z ∈ H²(Ω)` real with `−Δz = g(z)` almost everywhere in `Ω`. If `z = 0` on a nonempty open subset
of `Ω`, then `z = 0` on `Ω`.

Route: Le Rousseau and Lebeau's proof for `P = −Δ`.
1. *Weights.* For a bounded open `V` and `ψ` smooth with `|∇ψ| > 0` on `V̄`, `φ = e^{λψ}` satisfies
   Hörmander's sub-ellipticity condition in `V` for large `λ` (their Lemma 3.3).
2. *Carleman estimate* (their Theorem 3.5): for such `φ` there are `C` and `h₁ > 0` with
   `h‖e^{φ/h}f‖₂² + h³‖e^{φ/h}∇f‖₂² ≤ Ch⁴‖e^{φ/h}Δf‖₂²` for `f ∈ C_c^∞(V)` and `0 < h < h₁`, and
   by density for `f ∈ H²₀(V)`. Their §3.1 gives the variant of Fursikov and Imanuvilov, which
   uses only the commutator term.
3. *Local unique continuation* (their Proposition 4.1): if `z` vanishes on `{f ≥ f(x₀)}` near
   `x₀`, with `∇f(x₀) ≠ 0`, take `ψ(x) = f(x) − c|x − x₀|²`, apply step 2 to `χz` for a cutoff
   `χ`, absorb `‖e^{φ/h}χg(z)‖₂ ≤ C‖e^{φ/h}χz‖₂` for small `h`, and let `h → 0`: `z` vanishes near
   `x₀`.
4. *Connectedness* (their Theorem 4.2): the support of `z` is closed in `Ω` and not all of `Ω`;
   step 3 along growing balls `B(x₀, (1 − t)r₁ + tr₂)` shows that it is open, so it is empty.

Sources: Le Rousseau–Lebeau, Assumption 3.1 and Lemma 3.3 (p. 718), Theorem 3.5 (p. 719) with
Remark 3.6 (density, p. 719), the variant of §3.1 (p. 721), the setting of §4 (p. 721),
Proposition 4.1 (p. 722) and Theorem 4.2 (p. 722, proof p. 723). Their §4 allows the operators
`p(x, ∂/i)` with `p` of degree two in `ξ` and `p(x, ξ) ≥ C|ξ|²`; only `P = −Δ` is needed.
Kenig–Merle 2008 use the unique continuation theorem of Aronszajn, Krzywicki and Szarski (p. 56;
on p. 58 the same step cites their reference [1], Antonini–Merle, where p. 56 cites [2]), and
their Remark 6.13 (p. 58) notes that a sharper unique continuation theorem would make
Trudinger's step unnecessary; neither theorem is a source here.

**Checks.**

- On bounded solutions the critical nonlinearity meets the hypothesis: with `M = ‖z‖_∞`,
  `g(s) = 4min(|s|, M)^{4/(d−2)}s` is continuous, `|g(s)| ≤ 4M^{4/(d−2)}|s|`, and
  `g(z) = 4|z|^{4/(d−2)}z`; this is why §8.6 comes first.
- Connectedness is needed: on two disjoint balls a function may vanish on one and not the other.

*Needs:* PDE §1.2 (`W^{2,2}_0` as the closure of `C_c^∞`, and mollification of compactly supported
functions).

### 8.8 Exclusion of the stationary limit and rigidity for the wave equation

Let `B₁` be the open unit ball, `ρ` and `c_d` as in §8.5, `Φ(x) = 2x/(1 + |x|²)` and `r = |x|`.
Prove:
- **Poincaré coordinates**: `Φ` is a diffeomorphism of `B₁` onto itself, with
  `1 − |Φ(x)|² = (1 − r²)²/(1 + r²)²` and Jacobian `2^d(1 − r²)/(1 + r²)^{d+1}`. For real
  `w ∈ C²(B₁)` and `z(x) = (1 + r²)^{−(d−2)/2}w(Φ(x))`,

      (ρ⁻¹div(ρ∇w − ρ(y·∇w)y) − c_dw)(Φ(x)) = ((1 + r²)^{(d+2)/2}/4)Δz(x),

  and `(|w|^{4/(d−2)}w)(Φ(x)) = (1 + r²)^{(d+2)/2}|z|^{4/(d−2)}z(x)`;
- **the elliptic exclusion** (Kenig–Merle's Proposition 6.12, own route): if `w ∈ H¹₀(B₁)` is real,
  `∫(|∇w|² − (y·∇w)²)ρ < ∞`, and `w` solves the stationary equation of §8.5 weakly in `B₁`, then
  `w = 0`;
- **rigidity for the wave equation** (their Theorem 5.1): let `μ = −1` and let `(u, v)` be a maximal
  real solution of `(NLW)` with `E(u₀, u₁) < E(W)`, `D(u₀) < D(W)` and `P(u₀, u₁) = 0` that is
  compact modulo symmetries on `[0, T₊)`. Then `T₊ = ∞`, and if `inf_{t≥0}N(t) > 0`, then
  `(u, v) = 0`.

Route:
1. *Poincaré coordinates.* `|Φ(x)| = 2r/(1 + r²)` increases from `0` to `1` on `[0, 1)`. The
   radial and tangential stretching factors of `Φ` are `2(1 − r²)/(1 + r²)²` and `2/(1 + r²)`. The
   operator identity holds for every `d ≥ 3`, by the conformal covariance of the Laplacian under
   stereographic projection, and is a direct computation: first
   `Δw − yᵀ∇²w y − d y·∇w` in the variable `x` equals
   `((1 + r²)²/4)Δ(w∘Φ) − ((d − 2)(1 + r²)/2)x·∇(w∘Φ)`, then the conjugation by
   `(1 + r²)^{(d−2)/2}` removes the first-order term and the term `c_dw`.
2. *The weak equation for `z`.* As `ρ dy = 2^d(1 + r²)^{−d} dx` and test functions transform as
   `φ(Φ(x)) = (1 + r²)^{(d−2)/2}ζ(x)`, the weak equation for `w`, in the form
   `∫ w (Lφ − c_dφ)ρ = −∫|w|^{4/(d−2)}wφρ` with `L` the operator of §8.5, becomes
   `∫ zΔζ = −4∫|z|^{4/(d−2)}zζ` for `ζ ∈ C_c^∞(B₁)`: the powers of `1 + r²` cancel. So
   `Δz + 4|z|^{4/(d−2)}z = 0` weakly in `B₁`.
3. *Bounds for `z`.* Write `|y| = |Φ(x)|`. The change of variables gives
   `∫|w|²(1 − |y|²)^{−2} dy = 2^d∫|z|²(1 + r²)(1 − r²)^{−3} dx`,
   `∫|∂_{|y|}w|² dy = 2^{d−2}∫(1 + r²)^{3−d}(1 − r²)^{−1}|∂_r(w∘Φ)|² dx`, and, since
   `|∇w|² − (y·∇w)² = |∇_Tw|² + (1 − |y|²)|∂_{|y|}w|²` with `∇_T` the tangential gradient,
   `∫(|∇w|² − (y·∇w)²)ρ dy = 2^{d−2}∫(1 + r²)^{2−d}|∇(w∘Φ)|² dx`. With the ball bound of §1.2,
   `z ∈ H¹(B₁)`, `∫_{B₁}|z|²(1 − r)^{−3} < ∞` and
   `∫_{B₁}|∂_rz|²(1 − r)^{−1} < ∞`.
4. *The zero extension.* Let `z̄` be `z` on `B₁` and `0` outside, and
   `μ_ε(x) = m((1 − r)/ε)` with `m` smooth, `m = 0` on `[0, 1]` and `m = 1` on `[2, ∞)`. For
   `ζ ∈ C_c^∞(E)` the function `ζμ_ε` is a test function on `B₁`, and on the annulus
   `A_ε = {1 − 2ε ≤ r ≤ 1 − ε}`, where `|∇μ_ε| ≤ C/ε` and `∫_{A_ε}(1 − r) ≤ Cε²`,
   `ε^{−1}∫_{A_ε}|z| ≤ Cε(∫_{A_ε}|z|²(1 − r)^{−3})^{1/2}` and
   `ε^{−1}∫_{A_ε}|∂_rz| ≤ C(∫_{A_ε}|∂_rz|²(1 − r)^{−1})^{1/2}` tend to `0`. The first gives
   `z̄ ∈ H¹_loc(E)` with `∇z̄ = 1_{B₁}∇z`; the second passes the weak equation to `ζ`, so
   `Δz̄ + 4|z̄|^{4/(d−2)}z̄ = 0` weakly on `E`.
5. *The exclusion.* By §8.6, `z̄ ∈ L^∞_loc(E) ∩ H²_loc(E)`. On `Ω = B(0, 2)` apply §8.7 with
   `g(s) = 4min(|s|, M)^{4/(d−2)}s`, `M = ‖z̄‖_{L^∞(Ω)}`: `z̄` vanishes on `1 < r < 2`, so
   `z̄ = 0`, and `w = 0`.
6. *Rigidity.* Let `(u, v) ≠ 0`. By §8.4, step 1, `‖(u, v)(t)‖²_{Ḣ¹×L²} ≥ 2E > 0`, so §1.5 makes
   the parameters continuous, keeping `inf N`. If `T₊ = ∞` and `inf N > 0`, §8.4 gives
   `(u, v) = 0`. If `T₊ < ∞`, §8.4 and §8.5 give the stationary limit `w* ≠ 0`, which satisfies
   the hypotheses of the second item, so `w* = 0`: a contradiction.

Sources: Kenig–Merle 2008, Proposition 6.12 (p. 55, proof pp. 55–58) and Remarks 6.13–6.14
(p. 58), with the conclusion of the proof of Theorem 5.1 (p. 58); the cutoff of step 4 is theirs
(p. 58, for the polar form of the equation). Their proof uses Trudinger's argument and the
classical unique continuation theorem in the interior, and near `|y| = 1` the polar coordinates
(6.14)–(6.20) of pp. 56–58, in which the equation becomes uniformly elliptic across the sphere.
Steps 1–4 replace the polar coordinates by one global change of variables, after which §8.6 and
§8.7 apply on `B(0, 2)`; the Poincaré-coordinate identity and the bounds of step 3 are own
computations, not from the sources. Kenig's CBMS lectures, Theorem 3.21
(p. 43), is the case `d = 3`.

**Checks.**

- The constant solution `w = c_d^{(d−2)/4}` of §8.5 maps to `z = c_d^{(d−2)/4}(1 + r²)^{−(d−2)/2}`,
  the multiple of a dilate of `W` of §8.6, which solves `Δz + 4|z|^{4/(d−2)}z = 0` on `E` and does
  not vanish on `∂B₁`: the boundary decay of step 3 is what excludes it.
- The exponents of `1 + r²` in step 2: `(d − 2)/2 + (d + 2)/2 − d = 0` in both terms; at `d = 3`,
  `ρ dy = 8(1 + r²)^{−3} dx`.
- The bounds of step 3 are what step 4 uses: a Dirichlet eigenfunction of `−Δ` on `B₁` lies in
  `H¹₀(B₁)`, but its normal derivative does not vanish on `∂B₁`, so its zero extension solves no
  equation across `∂B₁`, and both weighted integrals of step 3 diverge for it.

*Needs:* §1.2, §1.5, §§8.4–8.7.

### Examples

- `W`, `e^{it}Q` and `(W, 0)` are compact modulo symmetries and lie on the thresholds; the
  coercivity constants of §§8.2–8.4 vanish there, and each rigidity statement fails on its
  threshold.
- A boosted soliton of the cubic equation and a Lorentz boost of `(W, 0)` are compact modulo
  symmetries with nonzero momentum and centers moving at constant speed: compactness alone does
  not control the center, and §8.3 and §8.4 control it through `P = 0`.
- The blow-up `c_d^{(d−2)/4}(1 − t)^{−(d−2)/2}` of the ordinary differential equation is
  self-similar with infinite energy; its transforms in §8.5 and §8.8 are the constant solution and
  a multiple of a dilate of `W`.

### Dependencies

Layers 1 and 4–7; NonlinearSchrodingerEquations §1.1, §2.2 and §7.1; PDE §1.2, §1.4, §5.1 and §5.4,
with the pinned `TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL`.
## Layer 9: the threshold theorems

The scattering halves of the threshold theorems combine Layers 7 and 8: if the critical level
were below the threshold, Layer 7 would give a critical element, and Layer 8 shows that it is
zero. The blow-up halves are virial arguments with the bounds of Layer 6 above the threshold,
localized by Strauss's lemma for radial data and by finite speed of propagation for the wave
equation. §9.4 shows that the thresholds are attained by global solutions that do not scatter, and
that the bounds on the scattering size degenerate there. Throughout `μ = −1`.

### 9.1 The energy-critical Schrödinger equation

Let `d ∈ {3, 4, 5}` and `α = 4/(d − 2)`, and let `u` be the maximal `Ḣ¹` solution from `u₀` at
time `0`. Prove:
- **scattering below the threshold** (Kenig–Merle's Theorem 1.1): if `u₀ ∈ Ḣ¹` is radial,
  `E(u₀) < E(W)` and `‖∇u₀‖₂ < ‖∇W‖₂`, then `u` is global, `‖u‖_{S(ℝ)} < ∞`, and `u` scatters in
  `Ḣ¹` in both directions. If `E(u₀) ≤ (1 − δ₀)E(W)` with `0 < δ₀ < 1`, then
  `‖u‖_{S(ℝ)} ≤ M(δ₀)`, a bound that depends only on `d` and `δ₀`. If moreover `u₀ ∈ L²`, then
  `u` scatters in `H¹` (`exists_isH1SolutionOn_scattersInH1_of_energy_lt`, which states the
  qualitative part, `‖u‖_{S(ℝ)} < ∞`, and not the bound `M(δ₀)`; there `IsRadialL2` is radial
  symmetry, `energyW` and `kineticEnergyW` are `E(W)` and `‖∇W‖₂²`, and
  `spaceTimeIntegral p I u` is `∫_I∫|u|^p`);
- **blow-up above the threshold** (their Remarks 3.14 and 5.15): if `u₀ ∈ Ḣ¹`, `E(u₀) < E(W)`,
  `‖∇u₀‖₂ > ‖∇W‖₂`, and either `|x|u₀ ∈ L²` or `u₀ ∈ L²` is radial, then `T₊ < ∞` and `T₋ < ∞`
  (`exists_le_of_energy_lt_of_lt_kineticEnergy`, for radial `u₀ ∈ H¹`).

Route:
1. *Radial solutions.* By §4.1, the maximal solution from radial data is radial at every time.
2. *Scattering.* By §7.2, `E_C > 0` and `(SC)(E_C)` holds. Suppose that `E_C < E(W)`, and let
   `u_C` be the critical solution of §7.2; replacing it by `conj u_C(−t)` (§1.3) if necessary,
   `‖u_C‖_{S([0,T₊))} = ∞`. By §7.2, `u_C` is compact modulo symmetries on `[0, T₊)` with center
   `0`, `E(u_C) = E_C < E(W)` and `‖∇u_C(0)‖₂ < ‖∇W‖₂`. The rigidity of §8.2 gives `u_C = 0`,
   against `E(u_C) = E_C > 0`. So `E_C = E(W)`: every datum of the statement has
   `‖u‖_{S(I)} < ∞` on its lifespan `I`, so `I = ℝ` (§4.1), and §4.4 gives the scattering, in
   `H¹` when `u₀ ∈ L²`. The bound `M(δ₀)` is the uniform bound of §7.2 with `η = δ₀E(W)`. In
   Lean, `u` is an `H¹` solution on `ℝ` by the agreement of §4.1.
3. *Blow-up with finite variance* (Kenig–Merle's first argument). Here `u₀ ∈ L²`, because
   `u₀ ∈ L^{2*}`, so `u` is an `H¹` solution with constant mass (§4.1). Let `ψ` be smooth and
   concave on `[0, ∞)`, with `ψ(s) = s` on `[0, 1]` and `ψ` constant on `[2, ∞)`, and
   `a_R(x) = R²ψ(|x|²/R²)`, a constant plus a function in `C_c^∞(E)`; as the mass is constant, §8.1
   applies to it. Then
   `a_R ↑ |x|²` as `R ↑ ∞`, `|∇a_R|² ≤ 4a_R`, and the second derivatives of `a_R`, `Δa_R` and
   `R²Δ²a_R` are bounded uniformly in `R`. By §8.1, `|M_{a_R}′| ≤ 4M_{a_R}^{1/2}‖∇u‖₂`, which
   bounds `M_{a_R}(t)` uniformly in `R` on compact intervals. Letting `R → ∞` in the integrated
   identity, by monotone and dominated convergence, the variance `V(t) = ∫|x|²|u(t)|²` is finite
   and

       V(t) = V(0) + 4t Im∫ ū₀ x·∇u₀ + 8∫₀^t (t − s)(‖∇u(s)‖₂² − ∫|u(s)|^{2*}) ds.

   By §6.2 above the threshold, with `δ₀ = min(1, 1 − E(u₀)/E(W))`, the integrand is at most
   `−κ₀‖∇u(s)‖₂² ≤ −c₁`, where `κ₀ = (2/(d − 2))(δ₂/(1 + δ₂))` and `c₁ = (2/(d − 2))δ₂‖∇W‖₂²`.
   So `V(t) ≤ V(0) + 4|t||∫ ū₀ x·∇u₀| − 4c₁t²`, and `V ≥ 0` bounds the lifespan in both
   directions.
4. *Blow-up for radial `L²` data* (own completion of their second argument). Let `ϑ` be smooth and
   radial, with `ϑ(x) = |x|²` for `|x| ≤ 1`, `ϑ` constant for `|x| ≥ 3`, `∂_rϑ ≥ 0` and `∂_r²ϑ ≤ 2`,
   and let `b_R = R²ϑ(·/R)`, again a constant plus a function in `C_c^∞(E)`. By step 1, `u(t)` is
   radial, so the Hessian term of §8.1 is `4∫(∂_r²b_R)|∂_ru|²`, at most `8‖∇u‖₂²`. As `Δb_R = 2d` on
   `|x| ≤ R`, `Δb_R` is bounded and `|Δ²b_R| ≤ CR^{−2}`, §8.1 gives

       V_{b_R}′ ≤ 8(‖∇u‖₂² − ∫|u|^{2*}) + C∫_{|x|≥R}|u|^{2*} + CR^{−2}M(u₀).

   By Strauss's lemma (SolitaryWavesAndBlowUp §1.1),
   `sup_{|x|≥R}|u| ≤ CR^{−(d−1)/2}M(u₀)^{1/4}‖∇u‖₂^{1/2}`, and
   `∫_{|x|≥R}|u|^{2*} ≤ (sup_{|x|≥R}|u|)^{4/(d−2)}M(u₀)`. So the tail is a power `2/(d − 2) ≤ 2` of
   `‖∇u‖₂` times a factor that tends to `0` as `R → ∞`, and Young's inequality bounds it by
   `κ‖∇u‖₂² + C(κ, M(u₀))R^{−2}` once `R ≥ R₀(κ, M(u₀))`. With
   `κ = 4κ₀` and the bound of step 3, `V_{b_R}′ ≤ −4c₁ + CR^{−2} ≤ −2c₁` on the lifespan for `R`
   large. Then `0 ≤ M_{b_R}(t) ≤ M_{b_R}(0) + tV_{b_R}(0) − c₁t²` bounds `T₊`, and `conj u(−t)`
   bounds `T₋`.

Sources: Kenig–Merle 2006, Theorem 1.1 (p. 2), Corollary 5.14 and its proof (pp. 22–23),
Remark 3.14 (p. 10) and Remark 5.15 (p. 23).
Remark 3.14 proves the case of finite variance with Glassey's virial identity and sketches the
case `u₀ ∈ L²` with a localized identity; Remark 5.15 applies it to radial `u₀ ∈ H¹`. Their
introduction (p. 2) announces the blow-up for radial data in `Ḣ¹` without asking `u₀ ∈ L²`; that
case is not claimed here. In step 4 the bound of §6.2 proportional to `‖∇u‖₂²` absorbs the tails
at every time. Holmer–Roudenko's proof of their Theorem 4.2 (pp. 13–14) is the same argument for
the cubic equation (§9.3).

**Checks.**

- The power term: `4dα/(α + 2) = 8` at `α = 4/(d − 2)` (§8.1), so the main term is
  `8(‖∇u‖₂² − ∫|u|^{2*})`; in step 3, `∂_j∂_ka_R → 2δ_jk`, `Δa_R → 2d` and `Δ²a_R → 0`.
- The weights of step 3: for concave `ψ` with `ψ(0) = 0`, `ψ(τ) ≥ τψ′(τ)`, which gives
  `∂_R(R²ψ(|x|²/R²)) ≥ 0`; with `ψ′ ≤ 1` it also gives `|∇a_R|² = 4|x|²ψ′² ≤ 4a_R`.
- The `H¹` form of the radial bound is needed for `d = 3`: the `Ḣ¹` bound of §1.2 gives only
  `∫_{|x|≥R}|u|⁶ ≤ CR^{−2}M(u₀)‖∇u‖₂⁴`, which is not small compared with `‖∇u‖₂²` when `‖∇u‖₂`
  is large, while Strauss's lemma gives `CR^{−4}M(u₀)²‖∇u‖₂²`.
- For `d = 5` and `λ > 1`, `λW` is radial, lies in `H¹`, and has `E(λW) < E(W)` (§6.2) and
  `‖∇(λW)‖₂ > ‖∇W‖₂`, so its solution blows up in both directions; for `d = 3, 4`, `W ∉ L²`.

*Needs:* §1.3, §4.1, §4.4, §6.2, §7.2, §8.1, §8.2; SolitaryWavesAndBlowUp §1.1.

### 9.2 The energy-critical wave equation

Let `d ∈ {3, 4, 5}`; data and solutions are real. Let `(u₀, u₁) ∈ Ḣ¹ × L²` with
`E(u₀, u₁) < E(W)`, and let `(u, v)` be its maximal solution (§5.3). Prove:
- **scattering below the threshold** (Kenig–Merle's Theorem 1.1 i) and Corollary 7.3): if
  `‖∇u₀‖₂ < ‖∇W‖₂`, then `(u, v)` is global, `‖u‖_{X(ℝ)} < ∞`, and `(u, v)` scatters in
  `Ḣ¹ × L²` in both directions. If `E(u₀, u₁) ≤ (1 − δ₀)E(W)` with `0 < δ₀ < 1`, then
  `‖u‖_{X(ℝ)} ≤ M(δ₀)` (`exists_isWaveSolutionOn_scattersInEnergySpace_of_waveEnergy_lt`, for
  `u₀ ∈ L²`, which states the qualitative part, a finite `L^{2(d+1)/(d−2)}_{t,x}` norm, and not
  the bound `M(δ₀)`; `IsRealL2` says that an element of `L²` is real valued);
- **blow-up above the threshold** (their Theorem 1.1 ii)): if `‖∇u₀‖₂ > ‖∇W‖₂`, then `T₊ < ∞`
  and `T₋ < ∞` (`exists_le_of_waveEnergy_lt_of_lt_kineticEnergy`, for `u₀ ∈ L²`).

Route:
1. *Scattering.* By §7.4, `E_C > 0` and `(SC)(E_C)` holds. Suppose that `E_C < E(W)`. A critical
   solution exists (§7.4); after the time reversal `(u(−t), −v(−t))` (§1.3), if necessary, it has
   `‖u‖_{X([0,T₊))} = ∞`, and it is compact modulo symmetries on `[0, T₊)`.
   - If `T₊ < ∞`, its momentum is `0` (§7.4), and §8.8 gives `T₊ = ∞`, a contradiction.
   - If `T₊ = ∞` and `inf_{t≥0}N(t) > 0`, its momentum is `0`, and §8.8 makes it `0`, against
     `E = E_C > 0`.
   - If `T₊ = ∞` and `inf_{t≥0}N(t) = 0`, §7.4 gives a critical solution `(w, z)` with
     `‖w‖_{X((−T₋,0])} = ∞`. Its time reversal is critical and compact modulo symmetries on
     `[0, T₋)` (§7.4). It falls under the first case if `T₋ < ∞`, and under the second, with
     scale at least `½`, if `T₋ = ∞`.

   So `E_C = E(W)`, and §5.4 gives the scattering; `M(δ₀)` is the uniform bound of §7.4. In Lean
   the scattering size is `∫∫|u|^{2(d+1)/(d−2)}`, finite by the comparison of norms in §5.3,
   because `‖∇u(t)‖₂² ≤ dE(u₀, u₁)` at every time (§6.3).
2. *Blow-up* (own route after Kenig–Merle's proof of their Theorem 7.1 ii)). Suppose that
   `T₊ = ∞`. Let `δ₀ = min(1, 1 − E(u₀, u₁)/E(W))` and `c₀ = (2/(d − 2))(δ₀ + δ₂)‖∇W‖₂²`, so that
   `∫(v² − |∇u|² + |u|^{2*}) ≥ (2(d − 1)/(d − 2))‖v‖₂² + c₀` at every time, by §6.3 above the
   threshold.
   - *Tails.* For `0 < ε ≤ ε₀` choose `M` with `∫_{|x|≥M}(|∇u₀|² + u₁²) ≤ ε`, and let
     `M₁ = 3M/2`. By §5.5, `|∇u|² + v² + |u|^{2*}` has integral at most `Cε` on `|x| ≥ M₁ + |t|`,
     so for `R ≥ 2M₁` the quantity `r(R)` of §8.1 is at most `η(ε)` on `[0, R/2]`, where
     `η(ε) → 0` as `ε → 0`.
   - *Convexity.* `u(t) − u₀` is continuously differentiable into `L²` with derivative `v`, by
     the Duhamel formula of §5.3, since `|cos(2πt|ξ|) − 1| ≤ 2π|t||ξ|` and `D⁻¹sin(tD)` is bounded
     on `L²`. So `y(t) = ∫χ_Ru(t)²` has `y′ = 2∫χ_Ruv`, and by §8.1, with
     `q = (d − 1)/(d − 2)` and `ε` small, `y″ ≥ 4q∫χ_Rv² + c₀` on `[0, R/2]`. As
     `y′² ≤ 4y∫χ_Rv²`, `yy″ ≥ qy′²`, so `y^{−1/(d−2)}` is concave where `y > 0`.
   - *Initial values.* Hölder's inequality on `B(0, M₁)` and on `M₁ ≤ |x| ≤ 2R` gives
     `y(0) ≤ C₁ + ηR²` and `|y′(0)| ≤ C₁ + ηR` after enlarging `η = η(ε)`, with `C₁` independent
     of `R`.
   - *The contradiction.* Let `ε` be so small that `η ≤ 1`. At `t₁ = (C₁ + 2η^{1/2}R)/c₀`,
     `y′(t₁) ≥ η^{1/2}R`, and `y(t₁) ≤ y(0) + t₁y′(t₁)` because `y′` increases. The tangent line at
     `t₁` of the positive concave function `y^{−1/(d−2)}` vanishes at `t₁ + (d − 2)y(t₁)/y′(t₁)`,
     which therefore exceeds `R/2`:

         R/2 < (d − 1)t₁ + (d − 2)(C₁ + ηR²)/(η^{1/2}R).

     For `ε` small and then `R` large the right side is below `R/2`, a contradiction.

   Backward, apply this to `(u(−t), −v(−t))`. For `u₀ ∈ L²` one may take `y = ‖u‖₂²` directly,
   which is Kenig–Merle's Theorem 3.7.

Sources: Kenig–Merle 2008, Theorem 1.1 (p. 2), restated as Theorem 7.1 (pp. 58–59) with
Remark 7.2 (p. 59), the proofs of i) (pp. 59–61) and of ii) (pp. 61–63), Theorem 3.7
(pp. 17–18) for `u₀ ∈ L²`, and Corollary 7.3 (p. 63); Kenig's CBMS lectures, Theorem 2.6
(p. 18), for `d = 3`. The concavity of `y^{−1/(d−2)}` is Levine's method (Levine, Theorem I,
pp. 4–5, in an abstract form for negative energy). Kenig–Merle bound the tails with
`∫_{|x|≥M₀+t}|u|²|x|⁻²`, from the proof of their Lemma 2.17; Hölder's inequality on balls and
annuli replaces it here. Their display (1.1) (p. 2) prints `−|u|^{2*}` for `+|u|^{2*}`; the proof
of Theorem 3.7 has the correct sign.

**Checks.**

- The exponent: `(y^{−a})″ = ay^{−a−2}((a + 1)y′² − yy″)` with `a = 1/(d − 2)` and `a + 1 = q`,
  so `yy″ ≥ qy′²` is the concavity, and `4q = 4(d − 1)/(d − 2)` is the coefficient of `‖v‖₂²`
  that §6.3 gives.
- Negative energy: below the threshold `E(u₀, u₁) ≥ (‖∇u₀‖₂² + ‖u₁‖₂²)/d ≥ 0` (§6.3), so data
  with negative energy lie above it, and their solutions blow up in both directions; for data in
  `H¹ × L²` this is Levine's theorem.
- `(λW, 0)` with `λ > 1` has `E(λW, 0) < E(W)` and `‖∇(λW)‖₂ > ‖∇W‖₂` (§6.3), so its solution
  blows up in both directions; for `d = 3, 4`, `W ∉ L²`, and only the general case applies.

*Needs:* §1.3, §§5.3–5.5, §6.3, §7.4, §8.1, §8.8.

### 9.3 The cubic equation

Let `d = 3` and `y(f) = ‖f‖₂‖∇f‖₂/(‖Q‖₂‖∇Q‖₂)` (§6.4). Let `u₀ ∈ H¹` with
`M(u₀)E(u₀) < M(Q)E(Q)`, and let `u` be its maximal `H¹` solution (§5.1). Prove:
- **scattering below the threshold** (Duyckaerts–Holmer–Roudenko's Theorem 1.1, and
  Holmer–Roudenko's Theorem 1.1 (1) for radial `u₀`): if `y(u₀) < 1`, then `u` is global,
  `‖u‖_{L⁵(ℝ × E)} < ∞`, and `u` scatters in `H¹` in both directions
  (`exists_isH1SolutionOn_scattersInH1_of_mass_mul_energy_lt`; there `massQ`, `kineticEnergyQ`
  and `energyQ` are `M(Q)`, `‖∇Q‖₂²` and `E(Q)`, and `y(u₀) < 1` reads
  `M(u₀)‖∇u₀‖₂² < M(Q)‖∇Q‖₂²`);
- **blow-up above the threshold** (Holmer–Roudenko's Theorem 1.1 (2)): if `y(u₀) > 1`, and either
  `|x|u₀ ∈ L²` or `u₀` is radial, then `T₊ < ∞` and `T₋ < ∞`
  (`exists_le_of_mass_mul_energy_lt_of_lt_kineticEnergy`).

Route:
1. *Scattering.* By §7.3, `(ME)_c > 0` and `(SC)((ME)_c)` holds. If `(ME)_c < M(Q)E(Q)`, §7.3
   gives a global `u_c` with `M(u_c) = 1`, `y(u_c(t)) < 1` and infinite norm in
   `L⁵([0, ∞) × E)`, so that `P(u_c) = 0`, compact modulo symmetries on `[0, ∞)` in `H¹` with a
   continuous center. The rigidity of §8.3 gives `u_c = 0`, against `M(u_c) = 1`. So
   `(ME)_c = M(Q)E(Q)`: the solutions of the statement are global with finite norm in
   `L⁵(ℝ × E)` (§6.4), and §5.1 gives the scattering.
2. *Blow-up with finite variance.* This is §6.4, through SolitaryWavesAndBlowUp §7.1, and backward
   through `conj u(−t)`.
3. *Blow-up for radial data* (Holmer–Roudenko's argument). As in §4.1, `u(t)∘ρ` is an `H¹` solution
   for every linear isometry `ρ` of `E`, so by the uniqueness of §5.1 `u` is radial. With `b_R` as
   in §9.1, the Hessian term of §8.1 is at most `8‖∇u‖₂²`, and the power term with `α = 2` is
   `−6∫|u|⁴` on `|x| ≤ R`, so

       V_{b_R}′ ≤ 8K(u) + C∫_{|x|≥R}|u|⁴ + CR^{−2}M(u₀).

   Strauss's lemma gives `∫_{|x|≥R}|u|⁴ ≤ CR^{−2}M(u₀)^{3/2}‖∇u‖₂`, which is at most
   `κ‖∇u‖₂² + C(κ, M(u₀))R^{−4}`. By §6.4, with `δ = min(1, 1 − M(u₀)E(u₀)/(M(Q)E(Q)))`,
   `K(u) ≤ −κ₁‖∇u‖₂²` at every time, where `κ₁ = ½(1 − (1 + (δ/5)^{1/2})^{−2})`, and
   `‖∇u‖₂² ≥ ‖Q‖₂²‖∇Q‖₂²/M(u₀)` because `y > 1`. With `κ = 4κ₁` and `R` large,
   `V_{b_R}′ ≤ −2κ₁‖Q‖₂²‖∇Q‖₂²/M(u₀)`, and the lifespan is bounded as in §9.1.

Sources: Holmer–Roudenko, Theorem 1.1 (p. 3), which the paragraph after the statement extends to
negative times by conjugation, Theorem 4.2 and its proof (pp. 11–14), and the radial bound
(3.5) (p. 11), which they credit to Strauss; Duyckaerts–Holmer–Roudenko, Theorem 1.1 (p. 2).
Dodson and Murphy prove the scattering half without critical elements: for radial data by a
virial–Morawetz estimate with the radial Sobolev embedding and a scattering criterion of Tao
(Dodson–Murphy 2017, Theorem 1.1, p. 2), and in general by an interaction Morawetz inequality
(Dodson–Murphy 2018, Theorem 1.1, p. 2, for `d ≥ 3`). The route here does not use them.

**Checks.**

- `8K = 8‖∇u‖₂² − 6∫|u|⁴` is the virial main term for `α = 2` and `d = 3` (§8.1), and the bound of
  §6.4 above the threshold is proportional to `‖∇u‖₂²`, which absorbs the tail.
- Strauss's lemma at `d = 3`: `|x||u(x)| ≤ (2π)^{−1/2}‖u‖₂^{1/2}‖∇u‖₂^{1/2}`, so
  `sup_{|x|≥R}|u|² ≤ (2πR²)⁻¹M(u₀)^{1/2}‖∇u‖₂`.
- `λQ` with `λ > 1` is radial, has finite variance, `y = λ² > 1` and `M(λQ)E(λQ) < M(Q)E(Q)`
  (§6.4), so its solution blows up in both directions; with `0 < λ < 1` it scatters.
- Negative energy: `y(u₀) < 1` forces `E(u₀) ≥ ‖∇u₀‖₂²/6 ≥ 0` (§6.4), so data with negative
  energy have `y(u₀) > 1`, and radial or finite-variance data among them blow up.

*Needs:* §1.3, §4.1, §5.1, §6.4, §7.3, §8.1, §8.3, §9.1; SolitaryWavesAndBlowUp §1.1 and §7.1.

### 9.4 Sharpness

Prove:
- **on the thresholds**: `u(t) = W` is a global `Ḣ¹` solution of the energy-critical `(NLS)`,
  `(u, v)(t) = (W, 0)` a global solution of `(NLW)`, and `u(t) = e^{it}Q` a global `H¹` solution
  of the cubic `(NLS)`. Their scattering sizes on `[0, T]` are
  `T^{(d−2)/(2(d+2))}‖W‖_{2(d+2)/(d−2)}`, `T^{(d−2)/(d+2)}‖W‖_{2(d+2)/(d−2)}` and `T^{1/5}‖Q‖₅`,
  and the same on `[−T, 0]`, so none of them scatters in either direction. `W` and `(W, 0)` have
  energy `E(W)` and kinetic energy `‖∇W‖₂²`, and `Q` has mass–energy `M(Q)E(Q)` and `y(Q) = 1`
  (`exists_isH1SolutionOn_not_scattersInH1_of_isCubicGroundState` for `e^{it}Q`, and
  `exists_ae_eq_groundStateW_not_scatters` for `W` and `(W, 0)` when `d = 5`, where `W ∈ L²`; the
  latter uses the norm `L^{2(d+1)/(d−2)}_{t,x}` for the wave equation, also constant in time);
- **degenerating bounds**: for `0 < λ < 1`, `λW`, `(λW, 0)` and `λQ` satisfy the hypotheses of
  the scattering statements of §§9.1–9.3, and the scattering sizes of their solutions tend to `∞`
  as `λ ↑ 1`. So `M(δ₀) → ∞` as `δ₀ → 0` in §9.1 and §9.2;
- **the kinetic conditions**: for `λ > 1`, `(λW, 0)` and `λQ` satisfy the hypotheses of the
  blow-up statements of §9.2 and §9.3, and so does `λW` in §9.1 when `d = 5`, where `W ∈ L²`.

Route:
- *Thresholds.* `−ΔW = W^{(d+2)/(d−2)}` (§6.1), so the constant `W` solves both equations: it is
  an `Ḣ¹` solution (the Examples of Layer 4), and `(W, 0)` is a solution by the distributional
  criterion of §5.3, as `‖W‖_{2(d+2)/(d−2)} < ∞`. `e^{it}Q` is the standing wave of
  SolitaryWavesAndBlowUp §2.1 with `ω = 1`, and `Q ∈ L⁵` because `Q` is bounded and in `L²`. The
  norms are constant in time.
- *Degeneration.* `E(λW) = (λ²/2 − λ^{2*}/2*)‖∇W‖₂² < E(W)` for `λ ≠ 1` (§6.2), and
  `M(λQ)E(λQ) = M(Q)E(Q)(3y² − 2y³)` with `y = λ²` (§6.4), which is below `M(Q)E(Q)` for `λ ≠ 1`,
  because `1 − 3y² + 2y³ = (1 − y)²(1 + 2y)`. As `λ → 1` the data tend to `W`, `(W, 0)` and `Q`,
  and continuous dependence on `[0, T]` (§4.1, §5.4, and §5.1 with `H¹ ⊆ L⁵`) gives the
  scattering sizes on `[0, T]` in the limit; then let `T → ∞`. Here
  `δ₀ = 1 − E(λW)/E(W) → 0`.
- *Kinetic conditions.* `‖∇(λW)‖₂ = λ‖∇W‖₂` and `y(λQ) = λ²`. `λQ` is radial with finite
  variance, by the exponential decay of SolitaryWavesAndBlowUp §2.1, and `W ∈ L²(ℝ⁵)` because
  `W(x)² ≈ |x|^{−6}`.

Sources: Kenig–Merle 2006, Remark 5.15 (p. 23), for `W`; Kenig–Merle 2008, p. 2, and Kenig's CBMS
lectures, p. 18, for `(W, 0)`; Holmer–Roudenko, p. 2, and Dodson–Murphy 2017, p. 1, for
`e^{it}Q`. The degeneration of the bounds is own.

**Checks.**

- The time exponents: `L^{2(d+2)/(d−2)}_{t,x}` gives `T^{(d−2)/(2(d+2))}`, and `X` has time
  exponent `(d + 2)/(d − 2)`, which gives `T^{(d−2)/(d+2)}`.
- `M(λQ)E(λQ) = λ⁴M(Q)²(3/2 − λ²)` by `‖∇Q‖₂² = 3M(Q)` and `∫Q⁴ = 4M(Q)` (§6.4); at `λ = 1` it
  is `M(Q)²/2 = M(Q)E(Q)`.
- For `d = 3, 4`, `W ∉ L²`, so the blow-up statement of §9.1 does not reach `λW`, while that of
  §9.2 reaches `(λW, 0)`.

*Needs:* §4.1, §5.1, §§5.3–5.5, §§6.1–6.4, §§9.1–9.3; SolitaryWavesAndBlowUp §2.1.

### Examples

- Negative energy: below the three thresholds the energy is nonnegative (§§6.2–6.4), so the
  blow-up statements contain the blow-up of data with negative energy, for radial or
  finite-variance data in §9.1 and §9.3 and for all data in §9.2.
- Small data lie below all three thresholds and scatter.
- A Galilean boost `f = e^{i⟨v,x⟩/2}Q` has `‖∇f‖₂² = ‖∇Q‖₂² + |v|²M(Q)/4`, so
  `M(f)E(f) = M(Q)E(Q) + |v|²M(Q)²/8`: the travelling solitons of SolitaryWavesAndBlowUp §2.1 lie
  outside both regions of §9.3.

### Dependencies

Layers 1 and 4–8; SolitaryWavesAndBlowUp §1.1, §2.1 and §7.1.
## Layer 10: interaction Morawetz estimates and rough data

Throughout this layer `d = 3`, `μ = 1` and `F(u) = |u|^α u`: the equation is defocusing. As in
§5.1, `⟨∇⟩u` is the pair `(u, ∇u)`, and the norm of a pair is the sum of the norms of its entries.
The interaction Morawetz estimate of Colliander, Keel, Staffilani, Takaoka and Tao bounds `∫∫|u|⁴`
on any time interval by the mass and the `Ḣ^{1/2}` norm, with no symmetry assumption (§10.1). It
gives scattering in `H¹` for `4/3 < α < 4` (§10.2) and, combined with the almost conservation of a
smoothed energy (§10.3), global well-posedness and scattering for the cubic equation in `H^s`,
`s > 4/5` (§10.4). Layer 11 builds on §10.1, §10.3 and §10.4; the other layers do not use this
one.

### 10.1 Interaction Morawetz estimates

Let `0 < α < 4`. An **`H¹` solution** on an interval `I ∋ 0` is a `u` with
`IsH1SolutionOn 1 α I u`. For `ε > 0` let `a_ε(x) = (ε² + |x|²)^{1/2}` and `H_ε = ∇²a_ε`, and for
an `H¹` solution let `p = 2Im(ū∇u)` be its momentum density and

    M_ε(t) = ∫∫ |u(t, y)|² ∇a_ε(x − y)·p(t, x) dx dy.

Prove:
- **solutions**: for `u₀ ∈ H¹` there is a unique `H¹` solution `u` on `ℝ` with `u(0) = u₀`, and
  every `H¹` solution on an interval `I ∋ 0` is the restriction of the one with the same value at
  `0`. It conserves mass and energy, `‖∇u(t)‖₂² ≤ 2E(u₀)`, and `⟨∇⟩u ∈ L^q(K; L^r)` for every
  admissible pair `(q, r)` and compact `K`. For `α = 2` these are the `H¹` solutions of §5.1 with
  `μ = 1`;
- **an interpolation bound**: if a linear map `T` takes `H¹` into itself, with `‖Tf‖₂ ≤ M₀‖f‖₂`
  and `‖∇Tf‖₂ ≤ M₁‖∇f‖₂`, then `‖D^{1/2}Tf‖₂ ≤ (M₀M₁)^{1/2}‖D^{1/2}f‖₂` for `f ∈ H¹`. Here `D^θ`
  has symbol `(2π|ξ|)^θ` (DispersiveHarmonicAnalysis §1.1), and
  `‖D^{1/2}f‖₂² = ∫ 2π|ξ||𝓕f(ξ)|² dξ` (`halfDerivNormSq`);
- **momentum bounds**: for `f ∈ H¹`, `y ∈ E` and `ε > 0`, `|Im∫ f̄(x)∇a_ε(x − y)·∇f(x) dx|` is
  at most `‖f‖₂‖∇f‖₂` and at most `3√3‖D^{1/2}f‖₂²`;
- **the interaction identity**: for an `H¹` solution on a compact interval `[a, b] ∋ 0`,

      M_ε(b) − M_ε(a) = ∫_a^b (P_ε − Q_ε + K_ε + Y_ε) dt,

  where, at each time and with `u(y) = u(t, y)`,
  - `P_ε = 4∫∫ |u(y)|² Re(H_ε(x − y)∇u(x)·∇ū(x)) dx dy`;
  - `Q_ε = ∫∫ H_ε(x − y)p(x)·p(y) dx dy`, and `|Q_ε| ≤ P_ε`;
  - `K_ε = ∫∫ |u(y)|² k_ε(x − y)|u(x)|² dx dy`, with `k_ε = −Δ²a_ε = 15ε⁴(ε² + |x|²)^{−7/2}`;
  - `Y_ε = (2α/(α + 2))∫∫ |u(y)|² Δa_ε(x − y)|u(x)|^{α+2} dx dy`;
- **the interaction Morawetz estimates**: for an `H¹` solution on a compact interval `I ∋ 0`,

      8π∫_I∫|u|⁴ + (4α/(α + 2))∫_I∫∫ |u(t, y)|²|u(t, x)|^{α+2}|x − y|⁻¹ dx dy dt
          ≤ 4M(u₀)^{3/2} sup_{t∈I}‖∇u(t)‖₂,

  so `∫_I∫|u|⁴ ≤ (2π)⁻¹M(u₀)^{3/2} sup_{t∈I}‖∇u(t)‖₂`, and
  `∫_I∫|u|⁴ ≤ (3√3/(2π))M(u₀) sup_{t∈I}‖D^{1/2}u(t)‖₂²` (`lintegral_rpow_four_le_of_defocusing`,
  which asserts some constant).

Route:
- *Solutions.* NonlinearSchrodingerEquations §5.1 with NonlinearSchrodingerEquations §8.1 gives a
  global forward solution with `‖∇u(t)‖₂² ≤ 2E(u₀)`. The forward solution from `conj u₀`, conjugated
  and reflected in time, gives the backward one, and the weak forms on `[0, ∞)` and `(−∞, 0]` make
  up the two-sided form of `IsNLSSolutionOn`. Uniqueness is NonlinearSchrodingerEquations §5.2 in
  both directions, because `IsH1SolutionOn` bounds the kinetic energy on compact intervals, and
  NonlinearSchrodingerEquations §5.1 conserves mass and energy. NonlinearSchrodingerEquations §5.1
  also puts `⟨∇⟩u` in `L^q(K; L^{α+2})` with `q = 4(α + 2)/(3α)`. By the chain rule of
  NonlinearSchrodingerEquations §3.1, `|∇F(u)| ≤ (α + 1)|u|^α|∇u|`, so
  `⟨∇⟩F(u) ∈ L^{q′}(K; L^{(α+2)′})`, and Duhamel's formula (NonlinearSchrodingerEquations §1.2) with
  PDE §8.2 gives every admissible pair. For `α = 2` the agreement statement of §5.1 applies.
- *Interpolation.* For Schwartz `g, h` whose Fourier transforms have compact support in
  `E ∖ {0}`, `Φ(z) = ⟪D^{z̄}h, TD^{−z}g⟫` is holomorphic on `0 < Re z < 1`, and bounded and
  continuous on the closed strip. As `D^{iτ}` is unitary and `‖Dw‖₂ = ‖∇w‖₂`,
  `|Φ| ≤ M₀‖g‖₂‖h‖₂` on `Re z = 0` and `|Φ| ≤ M₁‖g‖₂‖h‖₂` on `Re z = 1`. The three-lines theorem
  (`Complex.HadamardThreeLines.norm_le_interp_of_mem_verticalClosedStrip'`) at `z = ½` bounds
  `D^{1/2}TD^{−1/2}` by `(M₀M₁)^{1/2}` on a dense subspace of `L²`. A general `f ∈ H¹` is a limit
  in `H¹` of functions `D^{−1/2}g`, and `‖D^{1/2}w‖₂² ≤ ‖w‖₂‖∇w‖₂` passes the bound to the limit.
- *Momentum bounds.* The first by the Cauchy–Schwarz inequality, as `|∇a_ε| ≤ 1`. For the second,
  the integral is `Σ_j ⟪ψ_jf, ∂_jf⟫` with the real functions `ψ_j = ∂_ja_ε(· − y)`, and
  `|⟪g, ∂_jf⟫| ≤ ‖D^{1/2}g‖₂‖D^{1/2}f‖₂` by Plancherel, since `|2πξ_j| ≤ 2π|ξ|`. Multiplication by
  `ψ_j` satisfies the interpolation bound with `M₀ = 1` and `M₁ = 3`: `|∇ψ_j(x)| ≤ |x − y|⁻¹`,
  because `H_ε(x)` has norm `(ε² + |x|²)^{−1/2}`, and Hardy's inequality
  `∫|f(x)|²|x − y|⁻² dx ≤ 4‖∇f‖₂²` is the exterior bound of §1.2, translated, with `R → 0`. So
  each of the three terms is at most `√3‖D^{1/2}f‖₂²`.
- *Identity.* Let `v` be smooth in `x` and continuously differentiable into every `H^k`, with
  `i∂ₜv + Δv = G`. Then `∂ₜ|v|² = −div p_v + 2Im(v̄G)` with `p_v = 2Im(v̄∇v)`, and for a smooth
  `a` with bounded derivatives of orders `1` to `4`, `V_a = ∫∇a·p_v` satisfies
  `V_a′ = 4Re∫∂_j∂_ka ∂_jv̄ ∂_kv − ∫(Δ²a)|v|² + 2Re∫Ḡ(2∇a·∇v + (Δa)v)`: the computation of §8.1
  with the forcing kept. Take `v = ρ_δ ∗ u` and `G = ρ_δ ∗ F(u)` for a mollifier `ρ_δ`, and
  `a = a_ε(· − y)`, and differentiate `∫|v(y)|²V_a dy`; after an integration by parts in `y`,
  `−div p_v(y)` gives `−Q_ε`. As `δ → 0`:
  - `v → u` in `C(I; H¹)`, and `⟨∇⟩v → ⟨∇⟩u` in `L^q(I; L^r)` for the pair with `r = α + 2`;
  - `⟨∇⟩G → ⟨∇⟩F(u)` in `L^{q′}(I; L^{r′})`, and `Im(v̄G) → Im(ūF(u)) = 0` in `L¹(I × E)`;
  - `2Re∫ conj F(u)·(2∇a·∇u + (Δa)u) = (2α/(α + 2))∫(Δa)|u|^{α+2}`, by
    `∇|u|^{α+2} = (α + 2)|u|^α Re(ū∇u)` and an integration by parts.

  For the sign, let `|w|_H² = Re(H_ε(x − y)w·w̄)` on `ℂ³`, a seminorm because `H_ε` is positive
  semidefinite. Then `|H_ε(x − y)p(x)·p(y)| ≤ 4|u(x)||u(y)||∇u(x)|_H|∇u(y)|_H`, and the
  inequality between the arithmetic and geometric means with `H_ε(x − y) = H_ε(y − x)` gives
  `|Q_ε| ≤ P_ε`.
- *Estimates.* By the momentum bounds and the conservation of mass,
  `|M_ε(t)| ≤ 2M(u₀)^{3/2}‖∇u(t)‖₂` and `|M_ε(t)| ≤ 6√3M(u₀)‖D^{1/2}u(t)‖₂²`. Drop `P_ε − Q_ε` and
  let `ε → 0`. `k_ε = ε⁻³k₁(·/ε)` has integral `8π`, so `k_ε ∗ |u(t)|² → 8π|u(t)|²` in `L²`, with
  `|K_ε| ≤ 8π‖u(t)‖₄⁴`, and dominated convergence in `t` applies; `Δa_ε ≥ 0` tends to `2|x|⁻¹`,
  and Fatou's lemma bounds the limit of the power term.

Sources: Colliander–Keel–Staffilani–Takaoka–Tao 2004, Proposition 2.1 (p. 5), Corollary 2.1
(p. 6), Lemma 2.1 (p. 7), Proposition 2.2 with its proof (pp. 8–9) and Corollary 2.3 (p. 9);
Tao–Visan–Zhang, Proposition 5.2 (p. 23), Lemma 5.3 (p. 24) and Proposition 5.5 (p. 26), the last
with a forcing term; Killip–Visan, Proposition 7.8 and the Exercise after it (p. 97); Tao,
*Nonlinear Dispersive Equations*, (3.42) (p. 158). The functionals differ by constant factors; the
one here is Tao–Visan–Zhang's with the weight `a_ε`. All four argue for smooth solutions or
formally: Colliander et al. assume a smooth nonlinearity and smooth solutions, Tao–Visan–Zhang keep
the computation formal (p. 24), Killip–Visan name no class of solutions, and Tao leaves out the
regularization (p. 156, footnote 33). The weight `a_ε`, the mollified identity and the constant
`3√3` are own. Colliander et al.'s Lemma 2.1 obtains the `Ḣ^{1/2}` bound for the multiplier
`x/|x|` by the same interpolation. Their display (2.18) states it with the constant `1`, while the
proof gives `(1 + 2√2)^{1/2}`. The proof also writes `‖∂ᵣu‖_{Ḣ^{−1/2}} ≤ ‖u‖_{Ḣ^{−1/2}}`, which
fails under scaling, for `‖∂ᵣu‖_{Ḣ^{−1/2}} ≲ ‖u‖_{Ḣ^{1/2}}`, and interpolates with `H¹` where `Ḣ¹`
is meant. Their identities assume a positive coefficient of `Δ`, and p. 8 refers to
"Proposition 2.23" for Proposition 2.2. Killip–Visan's Exercise refers to "Lemma 7.8" for
Proposition 7.8.

**Checks.**

- The weight: `∂_ja_ε = x_j/a_ε` and `∂_j∂_ka_ε = δ_jk/a_ε − x_jx_k/a_ε³`, with eigenvalues `1/a_ε`
  (twice) and `ε²/a_ε³`; `Δa_ε = (3ε² + 2|x|²)/a_ε³ → 2/|x|`; `−Δ²a_ε = 15ε⁴/a_ε⁷`, and
  `∫k_ε = 60π∫₀^∞ s²(1 + s²)^{−7/2} ds = 60π·(2/15) = 8π`.
- The power term: `2Re∫|u|^α ū(2∇a·∇u + (Δa)u) = (2 − 4/(α + 2))∫(Δa)|u|^{α+2}` and
  `2 − 4/(α + 2) = 2α/(α + 2)`. With `Δa_ε → 2/|x|` the coefficient becomes `4α/(α + 2)`, as in
  Tao–Visan–Zhang's Proposition 5.2 for `n = 3`.
- Scaling: under `u ↦ λ^{2/α}u(λ²t, λx)` both sides of each estimate scale like `λ^{8/α−5}`.
- Dimension three: for `d ≥ 4`, `−Δ²|x| = (d − 1)(d − 3)|x|^{−3}` instead of `8πδ`, and the same
  argument bounds `∫∫∫|u(t, x)|²|u(t, y)|²|x − y|^{−3}` instead of `∫∫|u|⁴` (Tao–Visan–Zhang,
  Proposition 5.1, p. 23), which is not part of this roadmap.

*Needs:* §1.2, §5.1, §8.1; NonlinearSchrodingerEquations §1.2, §3.1, §5.1, §5.2, §8.1; PDE §8.2;
DispersiveHarmonicAnalysis §1.1; Mathlib's three-lines theorem.

### 10.2 Scattering in `H¹` for `4/3 < α < 4`

Let `4/3 < α < 4`. For an interval `I` let

    X(I) = Σ_{(q,r)} ‖⟨∇⟩u‖_{L^q(I; L^r)},   (q, r) ∈ {(∞, 2), (10/3, 10/3), (10, 30/13)}.

Prove, for `u₀ ∈ H¹` and the global `H¹` solution `u` of §10.1:
- **spacetime bounds**: `∫_ℝ∫|u|⁴ ≤ (2π)⁻¹M(u₀)^{3/2}(2E(u₀))^{1/2}` and
  `X(ℝ) ≤ C(α, M(u₀), E(u₀))`;
- **scattering**: `‖u(t) − e^{itΔ}u_±‖_{H¹} → 0` as `t → ±∞`, with
  `u_± = u₀ − i∫_0^{±∞} e^{−isΔ}F(u(s)) ds` (`exists_isH1SolutionOn_scattersInH1_of_defocusing`);
- **wave operators**: for every `u₊ ∈ H¹` there is a unique `H¹` solution `u` on `ℝ` with
  `‖u(t) − e^{itΔ}u₊‖_{H¹} → 0` as `t → ∞`; it has `M(u) = M(u₊)` and `E(u) = ½‖∇u₊‖₂²`, and the
  same holds as `t → −∞`. With the scattering statement, the maps `u₊ ↦ u(0)` and `u₋ ↦ u(0)` are
  bijections of `H¹`.

Route:
1. *`L⁴` bound.* §10.1 on `[−T, T]` with `‖∇u(t)‖₂ ≤ (2E(u₀))^{1/2}`, and `T → ∞`.
2. *Intervals.* With `L` the fourth root of the bound of step 1 and `η > 0`, split `[0, ∞)` into at
   most `1 + (L/η)⁴` intervals `I_j = [t_j, t_{j+1}]`, the last one unbounded, with
   `‖u‖_{L⁴(I_j × E)} ≤ η`.
3. *Bootstrap.* PDE §8.2 at the pairs above and the dual pair `(10/7, 10/7)` gives
   `X(I_j) ≤ C₀‖u(t_j)‖_{H¹} + C₀‖⟨∇⟩F(u)‖_{L^{10/7}(I_j × E)}`. The chain rule of
   NonlinearSchrodingerEquations §3.1 and Hölder's inequality give
   `‖⟨∇⟩F(u)‖_{L^{10/7}} ≤ (α + 1)‖u‖_{L^{5α/2}}^α‖⟨∇⟩u‖_{L^{10/3}}`, all norms on `I_j × E`. As
   `10/3 < 5α/2 < 10`, interpolation gives `‖u‖_{L^{5α/2}} ≤ ‖u‖_{L⁴}^θ‖u‖_Y^{1−θ}` with
   - `Y = L^{10}` and `θ = 2(4 − α)/(3α)` for `8/5 ≤ α < 4`;
   - `Y = L^{10/3}` and `θ = 2(3α − 4)/α` for `4/3 < α ≤ 8/5`.

   In both cases `0 < θ ≤ 1`, and `‖u‖_Y ≤ CX(I_j)` by Sobolev's inequality from `Ẇ^{1,30/13}` to
   `L^{10}` (PDE §1.4). So `X(I_j) ≤ C₀A + C₁η^{αθ}X(I_j)^{1+α(1−θ)}` with
   `A = (M(u₀) + 2E(u₀))^{1/2}` and `C₀ ≥ 1`. The function `t ↦ X([t_j, t])` is finite (§10.1),
   nondecreasing and continuous, and at most `2A` near `t_j`. Choose `η = η(α, M(u₀), E(u₀))` with
   `C₁η^{αθ}(4C₀A)^{1+α(1−θ)} ≤ C₀A`; then `X ≤ 4C₀A` forces `X ≤ 2C₀A`, so `X(I_j) ≤ 2C₀A`. For
   the unbounded interval, work on `[t_j, T]` and let `T → ∞`.
4. *Sum.* `X([0, ∞)) ≤ Σ_j X(I_j)`; backward through `conj u(−t)`.
5. *Scattering.* By step 3 and interpolation between `L^{10/3}` and `L^{10}`,
   `‖⟨∇⟩F(u)‖_{L^{10/7}([0,∞) × E)} ≤ CX([0, ∞))^{α+1}`, and NonlinearSchrodingerEquations §1.3 at
   the pair `(10/7, 10/7)` gives the scattering in `H¹`; backward through `conj u(−t)`.
6. *Wave operators.* For `u₊ ∈ H¹`, solve `U(t) = e^{itΔ}u₊ + i∫_t^∞ e^{i(t−s)Δ}F(U(s)) ds` on
   `[T, ∞)` by a contraction in the set where `X([T, ∞)) ≤ 2C₀‖u₊‖_{H¹}` and
   `‖U‖_{L^{5α/2}([T,∞) × E)} ≤ 2δ`, with the metric of `L^∞L² ∩ L^{10/3}` and
   `|F(U) − F(W)| ≤ (α + 1)(|U|^α + |W|^α)|U − W|`. Here `δ` is small in terms of `‖u₊‖_{H¹}`,
   and `T` is so large that `‖e^{itΔ}u₊‖_{L^{5α/2}([T,∞) × E)} ≤ δ`, which the finiteness of
   `X(ℝ)` for the free solution allows. The set is closed in that metric by weak-* compactness, and
   §10.1 extends `U` to `ℝ`. A solution that scatters to `u₊` satisfies the final-state equation,
   has `sup_{t≥T}‖u(t)‖_{H¹} → ‖u₊‖_{H¹}` and, by steps 3–5, Strichartz norms on `[T, ∞)` that
   tend to `0`; so it lies in the set for large `T` and equals `U`. Finally `‖U(t)‖₂ → ‖u₊‖₂`,
   `‖∇U(t)‖₂ → ‖∇u₊‖₂` and `‖U(t)‖_{α+2} → 0`, because `‖e^{itΔ}u₊‖_{α+2} → 0` by the
   dispersive estimate (`TauCeti.eLpNorm_schrodingerPropagator_le`) and density; with the
   conservation laws this gives `M(U) = M(u₊)` and `E(U) = ½‖∇u₊‖₂²`.

Sources: Tao–Visan–Zhang, §5.3 (pp. 31–32), which closes the same bootstrap with the dual endpoint
pair and their Lemma 2.7 (p. 11), and §5.8 (pp. 47–48) for the scattering; Tao, *Nonlinear
Dispersive Equations*, Propositions 3.30 and 3.31 (pp. 165–167) and the remark after them
(pp. 167–168), for the cubic equation, with Proposition 3.28 (pp. 164–165) for its wave operators;
Colliander–Keel–Staffilani–Takaoka–Tao 2004, p. 3, who note that their estimate gives a new proof
of scattering for the cubic equation. Killip–Visan (p. 98) credit the first proof in this range to
Ginibre and Velo, with the classical Morawetz estimate. The route above uses only non-endpoint
admissible pairs. Tao–Visan–Zhang (p. 47) leave the wave operators to standard arguments; step 6
follows Tao's Proposition 3.28.

**Checks.**

- The pairs are admissible in `d = 3`: `2/q + 3/r = 3/2` for `(∞, 2)`, `(10/3, 10/3)` and
  `(10, 30/13)`, and `13/30 − 1/3 = 1/10` is the Sobolev exponent from `Ẇ^{1,30/13}` to `L^{10}`.
- Hölder: `7/10 = 2/5 + 3/10`, and `|u|^α ∈ L^{5/2}` exactly when `u ∈ L^{5α/2}`; `5α/2` lies in
  `(10/3, 10)` exactly when `4/3 < α < 4`.
- Interpolation: `2/(5α) = θ/4 + (1 − θ)/10` gives `θ = 2(4 − α)/(3α)`, and
  `2/(5α) = θ/4 + 3(1 − θ)/10` gives `θ = 2(3α − 4)/α`. Both equal `1` at `α = 8/5` and tend to
  `0` at `α = 4` and `α = 4/3`, the energy-critical and mass-critical powers, where the small
  factor `η^{αθ}` disappears and the bootstrap does not close.
- `α = 2`: `θ = 2/3` and `‖u‖_{L⁵} ≤ ‖u‖_{L⁴}^{2/3}‖u‖_{L^{10}}^{1/3}`, since
  `1/5 = (2/3)/4 + (1/3)/10`.

*Needs:* §10.1; NonlinearSchrodingerEquations §1.3, §3.1; PDE §1.4, §8.2; Tau Ceti's dispersive
estimate.

### 10.3 The operator `I` and the modified energy

Let `½ < s < 1`, and let `ϑ : [0, ∞) → (0, 1]` be smooth and nonincreasing, with `ϑ = 1` on
`[0, 1]` and `ϑ(r) = r^{s−1}` for `r ≥ 2`. For `N ≥ 1`, `I = I_N` is the Fourier multiplier with
symbol `m_N(ξ) = ϑ(|ξ|/N)`: the identity below frequency `N`, and smoothing of order `1 − s` above
`2N`. For a solution `φ` of the cubic equation (`α = 2`) and an interval `J` let

    E(Iφ) = ½‖∇Iφ‖₂² + ¼‖Iφ‖₄⁴,   Z_I(J) = sup_{(q,r)} ‖∇Iφ‖_{L^q(J; L^r)},

the supremum over the admissible pairs. Prove:
- **the operator**: `I` is bounded on `L^p` for `1 < p < ∞`, uniformly in `N`;
  `‖∇If‖₂ ≤ CN^{1−s}‖D^sf‖₂` and `‖f‖_{H^s}² ≤ C(‖f‖₂² + ‖∇If‖₂²)`, uniformly in `N ≥ 1`; and for
  `β > 1 − s` and `0 < r ≤ ρ`, `ϑ(r)r^β ≤ 2^{1−s}ϑ(ρ)ρ^β`;
- **a Leibniz rule**: let `a > 0` be smooth on `E ∖ {0}`, with `|∂^βa(ξ)| ≤ A_βa(ξ)|ξ|^{−|β|}` for
  all `β`, and `a(ξ) ≤ A(|ξ|/|η|)^c a(η)` for `0 < |ξ| ≤ |η|`, where `c > 0`. For
  `1 < r, p₁, q₁, p₂, q₂ < ∞` with `1/r = 1/p₁ + 1/q₁ = 1/p₂ + 1/q₂` and Schwartz `f, g`,
  `‖a(D)(fg)‖_r ≤ C(‖a(D)f‖_{p₁}‖g‖_{q₁} + ‖f‖_{p₂}‖a(D)g‖_{q₂})`, with `C` depending on the `A_β`,
  `A`, `c` and the exponents. For `½ ≤ θ ≤ 1`, `a = (2π|ξ|)^θm_N` satisfies these bounds uniformly
  in `N`, with `c = θ + s − 1`;
- **a dyadic multilinear bound**: let `k ≥ 2` and `K_1, …, K_k > 0`, and for each `j` let `U_j` be
  the annulus `K_j/4 < |ξ| < 4K_j` or the ball `|ξ| < 4K_j`. Let `σ` be smooth on
  `U_1 × ⋯ × U_k` with `|∂_{ξ_1}^{β_1}⋯∂_{ξ_k}^{β_k}σ| ≤ A∏_jK_j^{−|β_j|}` for `|β_j| ≤ 4`, and let
  `𝓕f_j` be supported in `K_j/2 ≤ |ξ| ≤ 2K_j`, or in `|ξ| ≤ 2K_j` for a ball. Then

      |∫ σ(ξ_1, …, ξ_k)𝓕f_1(ξ_1)⋯𝓕f_k(ξ_k)| ≤ CA∏_j‖f_j‖_{p_j},

  the integral over `ξ_1, …, ξ_{k−1}` with `ξ_k = −ξ_1 − ⋯ − ξ_{k−1}`, for `1 ≤ p_j ≤ ∞` with
  `Σ_j1/p_j = 1` and `C = C(k)`; and the same for functions of `(t, x)`, with the time integral
  over an interval `J` and the norms `L^{q_j}(J; L^{p_j})`, `Σ_j1/q_j = 1`;
- **the modified energy identity**: for an `H¹` solution `φ` of the cubic equation (§10.1 with
  `α = 2`) on a compact interval `J` and `t₀, t ∈ J`, `E(Iφ(t)) − E(Iφ(t₀)) = ∫_{t₀}^t Λ(τ) dτ`,
  where, with `w = Iφ` and `G = I(|φ|²φ)`,

      Λ = Im∫ ∇conj(|w|²w − G)·∇w + Im∫ |w|²w̄G,

  both integrands in `L¹(J × E)`;
- **the increment**: for `δ > 0` there is `C(s, δ)` such that, in this situation,
  `|E(Iφ(t)) − E(Iφ(t₀))| ≤ C(s, δ)N^{−1+δ}(Z_I(J)⁴ + Z_I(J)⁶)`;
- **the modified local theory**: there are `ε₀, N₀, C₀ > 0` depending only on `s` such that, if
  `N ≥ N₀`, `t₀ ∈ J`, `‖φ‖_{L⁴(J × E)} ≤ ε₀` and `E(Iφ(t₀)) ≤ 1`, then `Z_I(J) ≤ C₀`.

Route:
- *The operator.* `m_N(ξ) = m_1(ξ/N)`, and `m_1` satisfies the Mihlin–Hörmander condition, which
  is invariant under dilations (PDE §2.3). The two norm bounds compare symbols on `|ξ| ≤ 2N` and on
  `|ξ| ≥ 2N`. For the third, `ϑ(r)r^β = r^{β+s−1}` increases on `[2, ∞)`, and `ϑ ≥ 2^{s−1}` on
  `[0, 2]`.
- *Leibniz rule.* Bony's decomposition `fg = T_fg + T_gf + R(f, g)` (PDE §7.3). The derivative
  bounds make `a(ξ + η)/a(ξ)`, cut off to `|η| ≤ |ξ|/4`, a symbol of the Coifman–Meyer class, so
  the paraproduct with `f` at high frequency is a Coifman–Meyer operator applied to `(a(D)f, g)`
  (DispersiveHarmonicAnalysis §2.2), and symmetrically. In the resonant term, the output at
  frequency `2^j` comes from pairs of blocks at frequencies `2^k ≥ 2^{j−3}`, and the growth bound
  gives the factor `A2^{−c(k−j)}`. For each value of `k − j`, the Littlewood–Paley square function
  of `a(D)f` (DispersiveHarmonicAnalysis §1.2) and the maximal function of `g` (PDE §2.1, with the
  Fefferman–Stein inequality) bound the sum, and the factors `2^{−c(k−j)}` sum. This is the proof
  of DispersiveHarmonicAnalysis §3.1 with `D^θ` replaced by `a(D)`. For `a = (2π|ξ|)^θm_N` the
  growth exponent is `θ` below `N` and `θ + s − 1` above `2N`.
- *Dyadic bound.* Multiply `σ` by `∏_jχ_j(ξ_j)`, with `χ_j(ξ) = χ(ξ/K_j)` equal to `1` on the
  support of `𝓕f_j` and supported in `U_j`, and expand the product in a Fourier series on the
  boxes `[−8K_j, 8K_j]³`. Four integrations by parts in each variable give coefficients
  `|c_n| ≤ CA∏_j(1 + |n_j|)^{−4}`, `n ∈ (ℤ³)^k`, so `Σ_n|c_n| ≤ CA`. The exponential
  `e^{2πi n_j·ξ_j/(16K_j)}` translates `f_j` by `n_j/(16K_j)`, so the form is
  `Σ_n c_n∫∏_jf_j(x + n_j/(16K_j)) dx`, which Hölder's inequality bounds; the time version is the
  same with `∫_J∫`.
- *Identity.* Let `P_{≤R}` be a smooth frequency cut-off; it commutes with `I`, and
  `w_R = P_{≤R}w` is smooth in `x`, continuously differentiable into every `H^k`, and satisfies
  `i∂ₜw_R + Δw_R = P_{≤R}G`. The energy computation gives
  `E(w_R(t))′ = Im⟪Δw_R − P_{≤R}G, |w_R|²w_R − P_{≤R}G⟫`, which equals `Λ` with `w_R` and
  `P_{≤R}G` in place of `w` and `G`. Let `R → ∞`: `⟨∇⟩φ ∈ L^q(J; L^r)` at the pairs `(∞, 2)`,
  `(4, 3)` and `(10/3, 10/3)`, `H¹ ⊆ L⁶`, and `∇G = I∇(|φ|²φ) ∈ L^{10/7}(J × E)`, because `I` is
  bounded on `L^{10/7}` and `|∇(|φ|²φ)| ≤ 3|φ|²|∇φ|`, put the integrands in `L¹` and give the
  convergence.
- *Increment.* `Λ = Im⟪ΔIφ − I(|φ|²φ), |Iφ|²Iφ − I(|φ|²φ)⟫`. In Fourier variables both terms are
  integrals over `ξ_1 + ⋯ + ξ_4 = 0` with the symbol
  `1 − m_N(ξ_2 + ξ_3 + ξ_4)/(m_N(ξ_2)m_N(ξ_3)m_N(ξ_4))`, applied to `conj ΔIφ` or
  `conj I(|φ|²φ)` and to `Iφ`, `conj Iφ`, `Iφ`. Split each factor into Littlewood–Paley pieces at
  frequencies `N_j` (PDE §7.1) with `N_2 ≥ N_3 ≥ N_4`; the two largest frequencies are comparable.
  In the quartic term:
  - for `N_2 ≪ N` the symbol vanishes;
  - for `N_2 ≳ N ≫ N_3` the symbol divided by `N_3/N_2` satisfies the bounds of the dyadic lemma,
    and Hölder's inequality with `ΔIφ_1`, `Iφ_2` and `∇Iφ_3` in `L^{10/3}` and `Iφ_4` in `L^{10}`
    gives `CN_2^{−1}Z_I(J)⁴`;
  - for `N_3 ≳ N` each part of the symbol is a product of functions of one variable, at most
    `m_N(N_1)/(m_N(N_2)m_N(N_3)m_N(N_4))`, and the third bound on `I` with `β = ½ − δ/2`, which
    exceeds `1 − s` when `δ < 2s − 1`, gives `CN^{−1+δ}Z_I(J)⁴`; larger `δ` follow.

  In each case a factor `N_j^{−κ}`, `κ = κ(s, δ) > 0`, is left over, which sums over the pieces.
  `L^{10}` norms come from the pair `(10, 30/13)` and Sobolev's inequality from `Ẇ^{1,30/13}` to
  `L^{10}`. In the sextic term, `‖P_MI(|φ|²φ)‖_{L^{10/3}} ≤ CMZ_I(J)³` for the pieces at frequency
  `M`, by the Leibniz rule with `θ = ½` and Sobolev's inequalities (Colliander et al.'s Lemma 3.2),
  reduces it to the same cases. No bound depends on the length of `J`.
- *Modified local theory.* PDE §8.2 at the dual pair `(10/7, 10/7)`, the Leibniz rule with `θ = 1`
  twice, and the boundedness of the Riesz transforms (PDE §2.3) give
  `Z_I(J) ≤ C‖∇Iφ(t₀)‖₂ + C‖∇Iφ‖_{L^{10/3}}‖φ‖_{L⁵}²`, norms on `J × E`, with
  `‖∇Iφ(t₀)‖₂ ≤ (2E(Iφ(t₀)))^{1/2} ≤ √2`. Below frequency `N`, `φ = Iφ`, and
  `‖·‖_{L⁵} ≤ ‖·‖_{L⁴}^{2/3}‖·‖_{L^{10}}^{1/3}` gives `Cε₀^{2/3}Z_I(J)^{1/3}`; the pieces at
  frequencies `N_j ≥ N` have `‖φ_j‖_{L⁵} ≤ CN^{s−1}N_j^{½−s}Z_I(J)`, which sum to
  `CN^{−1/2}Z_I(J)`. So `Z_I ≤ C + CZ_I(ε₀^{2/3}Z_I^{1/3} + N^{−1/2}Z_I)²`. The norms at the pairs
  `(∞, 2)` and `(2, 6)` bound all the others by interpolation and are continuous in the endpoints
  of `J`, so a continuity argument closes for `ε₀` small and `N₀` large.

Sources: Colliander–Keel–Staffilani–Takaoka–Tao 2004, (3.1)–(3.6) (p. 10), (3.7) and Lemma 3.1
with its proof (pp. 11–12) and footnote 11 (p. 11), (3.17)–(3.23) (pp. 12–13), the cases of the
proof of Proposition 3.1 ((3.24)–(3.31), pp. 13–16) with footnote 12 (p. 14), and Lemma 3.2 with
its proof (pp. 16–17). Their Lemma 3.1 bounds `Z_I` by a constant depending on `‖φ₀‖_{H^s}` for all
large `N`, but `Z_I ≥ ‖∇Iφ₀‖₂`, which is of order `N^{1−s}` for data of norm `1` at frequencies
above `N`. Its proof uses `‖∇Iφ₀‖₂ ≲ 1` at (3.11), which follows from `E(Iφ₀) ≤ 1`, the hypothesis
of their Proposition 3.1; the statement here includes it. Footnote 11 asserts the Leibniz rule for
`∇^θI` with references to the literature, and footnote 12 leaves the derivative bounds of the
divided symbols to the reader. Those bounds are of the product form of the dyadic lemma, which is
own and replaces their use of the trilinear Coifman–Meyer theorem (their Theorem 3.1, p. 13);
DispersiveHarmonicAnalysis §2.2 supplies only the bilinear one. They assume compactly supported
smooth data; the identity here is proved for `H¹` solutions.

**Checks.**

- `2π|ξ|m_N(ξ) ≤ 2π(2N)^{1−s}|ξ|^s` on both sides of `|ξ| = 2N`, and for `|ξ| ≥ 1` and `N ≥ 1`,
  `2π|ξ|m_N(ξ) ≥ 2^s π|ξ|^s`.
- The growth exponent `θ + s − 1` is positive because `θ ≥ ½ > 1 − s`; at `m_N = 1` the Leibniz
  rule is the Kato–Ponce inequality for `D^θ` (DispersiveHarmonicAnalysis §3.1).
- With `m_N = 1` (formally `N = ∞`), `G = |w|²w` and `Λ = 0`: the identity is the conservation of
  energy.
- Hölder exponents: `3·(3/10) + 1/10 = 1` in the quartic term; `7/10 = 3/10 + 2/5`,
  `1/5 = (2/3)/4 + (1/3)/10` and `1/5 = ½·(3/10) + ½·(1/10)` in the local theory, where
  `Σ_{N_j≥N}N_j^{½−s} ≤ CN^{½−s}` because `s > ½`.
- The pair `(4, 3)` is admissible, and `1/6 + 1/6 + 1/3 + 1/3 = 1` puts `|w|²|∇w|²` in `L¹`.

*Needs:* §10.1; PDE §1.4, §2.1, §2.3, §7.1, §7.3, §8.2; DispersiveHarmonicAnalysis §1.1, §1.2,
§2.2.

### 10.4 The cubic equation in `H^s`, `s > 4/5`

Let `4/5 < s < 1` and `α = 2`. For `u₀ ∈ H^s`, NonlinearSchrodingerEquations §6.1 gives the maximal
forward solution, and the forward solution from `conj u₀`, conjugated and reflected in time, the
backward one; together they form the **maximal `H^s` solution** on `(−T₋, T₊)`. Prove:
- **an a priori bound**: for `A > 0` there is `C(s, A)` such that every `H¹` solution `φ` on `ℝ`
  (§10.1) with `‖φ(0)‖_{H^s} ≤ A` has `∫_ℝ∫|φ|⁴ ≤ C(s, A)` and `sup_t‖φ(t)‖_{H^s} ≤ C(s, A)`;
- **global well-posedness**: for `u₀ ∈ H^s` the maximal `H^s` solution `φ` is global and satisfies
  the same bounds, and for `u₀ ∈ H¹` it is the `H¹` solution of §10.1. It satisfies
  `IsNLSSolutionOn 1 2 univ φ` and `sobolevNormSq s (φ t) ≠ ⊤`, and `t ↦ ‖φ(t)‖_{H^s}²` is
  continuous;
- **scattering**: `sup_{(q,r)}‖J^sφ‖_{L^q(ℝ; L^r)} < ∞`, the supremum over the admissible pairs and
  `J^s` the Bessel derivative of DispersiveHarmonicAnalysis §1.1, and `φ` scatters in `H^s` in both
  directions: `‖e^{−itΔ}φ(t) − u_±‖_{H^s} → 0` as `t → ±∞`
  (`exists_isNLSSolutionOn_scattersInSobolev`);
- **wave operators**: for every `u₊ ∈ H^s` there is a unique global `H^s` solution that scatters to
  `u₊` as `t → ∞`, and the same as `t → −∞`; the maps `u_± ↦ φ(0)` are bijections of `H^s`.

Route:
1. *Scaling.* For `λ ≥ 1`, `φ^λ(t, x) = λ⁻¹φ(t/λ², x/λ)` is again an `H¹` solution, with
   `M(φ^λ) = λM(φ)`, `∫∫|φ^λ|⁴ = λ∫∫|φ|⁴`, `‖D^σφ^λ(0)‖₂ = λ^{½−σ}‖D^σφ(0)‖₂` and
   `I_N(f^λ) = (I_{λN}f)^λ`, where `f^λ = λ⁻¹f(·/λ)`. By §10.3 and `Ḣ^{3/4} ⊆ L⁴`,
   `E(I_Nφ^λ(0)) ≤ C(N^{2−2s}λ^{1−2s}A² + λ⁻¹A⁴)`. Choose `λ = c(s, A)N^{(1−s)/(s−½)}` so that
   `E(I_Nφ^λ(0)) ≤ ¼` for `N` large.
2. *Bootstrap* (Colliander et al.'s Proposition 4.1, for `H¹` solutions). Let `S` be the set of
   `T ≥ 0` with `‖φ^λ‖_{L⁴([0,T] × E)} ≤ C₁λ^{3/8}`, where `C₁ = C₁(A)` is fixed below; `0 ∈ S`,
   and `S` is closed. For `T ∈ S`, split `[0, T]` into `L ≤ 1 + C₁⁴λ^{3/2}/ε₀⁴` intervals `J_i`
   with `‖φ^λ‖_{L⁴(J_i × E)} ≤ ε₀`. By induction on `i`, §10.3 gives `Z_I(J_i) ≤ C₀` and
   `E(Iφ^λ(t)) ≤ ¼ + iC₂N^{−1+δ}` on `J_1 ∪ ⋯ ∪ J_i`, with `C₂ = C(s, δ)(C₀⁴ + C₀⁶)`, as long as
   the right side stays at most `½`. It does for all `i ≤ L` once `LC₂N^{−1+δ} ≤ ¼`: since
   `λ^{3/2}N^{−1+δ} = c^{3/2}N^{(3/2)(1−s)/(s−½)−1+δ}` and `(3/2)(1 − s)/(s − ½) < 1` for
   `s > 4/5`, this holds for a small `δ = δ(s)` and `N` large. Then `‖∇Iφ^λ(t)‖₂ ≤ 1` on `[0, T]`.
   Split at frequency `N`: `‖D^{1/2}P_{≤N}f‖₂² ≤ ‖f‖₂‖∇If‖₂` and
   `‖D^{1/2}P_{>N}f‖₂² ≤ CN⁻¹‖∇If‖₂²`. The interaction Morawetz estimate of §10.1 on `[0, T]` gives
   `‖φ^λ‖_{L⁴([0,T] × E)}⁴ ≤ CλM(φ)((λM(φ))^{1/2} + C) ≤ C₃(A)λ^{3/2}`, and with `C₁ = 2C₃^{1/4}`
   the bound improves to `½C₁λ^{3/8}`; so `S` is open in `[0, ∞)`, and `S = [0, ∞)`.
3. *Unscaling.* `∫_0^∞∫|φ|⁴ = λ⁻¹∫_0^∞∫|φ^λ|⁴ ≤ C₁⁴λ^{1/2}`, and
   `‖∇I_{λN}φ(t)‖₂ = λ^{1/2}‖∇I_Nφ^λ(λ²t)‖₂ ≤ λ^{1/2}`, so `‖φ(t)‖_{H^s}² ≤ C(M(φ) + λ)` by §10.3.
   Here `λ` and `N` depend only on `s` and `A`. Backward through `conj φ(−t)`.
4. *`H^s` data.* Take `u₀ₙ ∈ H¹` with `u₀ₙ → u₀` in `H^s` and `‖u₀ₙ‖_{H^s} ≤ 2‖u₀‖_{H^s}`. The `H¹`
   solutions lie in `L^γ(K; B^s_{ρ,2})` for NonlinearSchrodingerEquations §6.1's admissible pair
   `(γ, ρ) = (8/(3 − 2s), 12/(3 + 2s))`, because `W^{1,ρ} ⊆ B^s_{ρ,2}` (PDE §7.2), so they are the
   solutions of NonlinearSchrodingerEquations §6.1. By NonlinearSchrodingerEquations §6.3, which
   applies because `2 ≤ 4/(3 − 2s)`, they converge to `φ` in `C([0, T]; H^s)` for `T < T₊`. So
   `‖φ(t)‖_{H^s} ≤ C(s, 2‖u₀‖_{H^s})`, the blow-up alternative of NonlinearSchrodingerEquations §6.1
   gives `T₊ = ∞`, and the `L⁴` bound passes to the limit because `H^s ⊆ L⁴`; the same backward. The
   weak form of `IsNLSSolutionOn` comes from NonlinearSchrodingerEquations §6.1 and the conjugation,
   and its integrability condition is `φ ∈ L^{8/3}(K; L⁴)`, which `H^s ⊆ L⁴` gives.
5. *Scattering.* Let `Z(I) = sup_{(q,r)}‖J^sφ‖_{L^q(I; L^r)}`, and split `ℝ` into at most
   `2 + C(s, A)/ε⁴` intervals `I_k` with `‖φ‖_{L⁴(I_k × E)} ≤ ε`. On each, PDE §8.2 at the dual pair
   `(10/7, 10/7)` and the Kato–Ponce inequality (DispersiveHarmonicAnalysis §3.1, twice) give
   `Z(I_k) ≤ C‖φ(t_k)‖_{H^s} + C‖φ‖_{L⁵}²Z(I_k)`. With `‖φ‖_{L⁵} ≤ ‖φ‖_{L⁴}^{2/5}‖φ‖_{L⁶}^{3/5}` and
   `‖φ‖_{L⁶} ≤ C‖J^{2/3}φ‖_{L⁶(I_k; L^{18/7})} ≤ CZ(I_k)`, this is
   `Z(I_k) ≤ C + Cε^{4/5}Z(I_k)^{11/5}`. The Strichartz spaces at regularity `s` of
   NonlinearSchrodingerEquations §6.1 make `Z` finite and continuous on compact intervals, so a
   small `ε` closes the bootstrap. Then `‖J^s(|φ|²φ)‖_{L^{10/7}(ℝ × E)} < ∞`, and the dual
   Strichartz estimate makes `e^{−itΔ}φ(t)` Cauchy in `H^s`, with limit
   `u₊ = u₀ − i∫_0^∞ e^{−iτΔ}(|φ|²φ)(τ) dτ`; the same backward.
6. *Wave operators.* With `V(I)` and `N(I)` as in §5.1, `‖e^{itΔ}f‖_{V(ℝ)} ≤ C‖D^{1/2}f‖₂`, by PDE
   §8.2 at the pairs `(5, 30/11)` and `(20, 15/7)` and the Hardy–Littlewood–Sobolev inequality from
   `Ẇ^{1/2,30/11}` to `L⁵` and from `Ẇ^{1/2,15/7}` to `L^{10/3}`. For `u₊ ∈ H^s`, solve
   `φ(t) = e^{itΔ}u₊ + i∫_t^∞ e^{i(t−τ)Δ}(|φ|²φ)(τ) dτ` on `[T, ∞)` by a contraction in the set
   where `‖φ‖_{V([T,∞))} ≤ 2δ₁` and `‖J^sφ‖_{L^∞L²} + ‖J^sφ‖_{L^{10/3}} ≤ 2C‖u₊‖_{H^s}`, with the
   metric of `V`. It uses the Kato estimates and the difference bound of §5.1, which involve no
   derivatives, and the Kato–Ponce bound of step 5 with two factors in `L⁵`; step 4 extends the
   solution to `ℝ`. Two global `H^s` solutions that agree at one time and lie in `V(K)` for compact
   `K` agree, by the same derivative-free estimates, and NonlinearSchrodingerEquations §6.1's
   solutions lie in `V(K)`, since its Strichartz spaces at regularity `s ≥ ½` embed in `V(K)` as
   above. A solution that scatters to `u₊` has finite `V(ℝ)` norm by step 5 and satisfies the
   final-state equation, so it is the fixed point for large `T`.

Sources: Colliander–Keel–Staffilani–Takaoka–Tao 2004, Theorem 1.1 (p. 2), the remark after
Proposition 3.1 (p. 10) for the threshold `(3 + a)/(3 + 2a)`, Proposition 4.1 with its proof
(pp. 17–19, (4.1)–(4.16)), the scattering (pp. 19–20, (4.17)–(4.22)) and the wave operators (p. 21,
(4.23)–(4.32)). Their (4.15) (p. 19) has `sup_t‖∇Iφ^λ(t)‖₂` on the left, where their Proposition 3.1
gives `sup_t E(Iφ^λ(t))`; as printed it fails at `t = 0` whenever `‖∇Iφ₀^λ‖₂ > E(Iφ₀^λ)`, which
holds when the modified energy is small and mostly kinetic. The corrected form gives their (4.13).
They apply Proposition 3.1 on the intervals `J_i` to data `φ^λ(t_i)` that are smooth but not
compactly supported, and leave implicit the induction that keeps `E(Iφ^λ(t_i)) ≤ 1`; the route
here works with `H¹` solutions and carries the induction. The passage to `H^s` data, through
density, continuous dependence and the persistence of smoothness, is only sketched in the remark
after Proposition 4.1 (p. 17). Their Theorem 1.1 takes the uniqueness class from the local theory
they cite, and its display (1.7) writes `ℝⁿ` for `ℝ³`. The wave operators are a sketch in the
norms `L^{8/3}W^{s,4} ∩ L^8W^{s,12/5}`, which extends the solution to all times by the global
theory without identifying the two solutions. The identification
through `V` is own.

**Checks.**

- The threshold: `(3/2)(1 − s)/(s − ½) < 1` is `3 − 3s < 2s − 1`, that is `s > 4/5`. With an
  increment `N^{−a}` in place of `N^{−1+δ}` the condition is `s > (3 + a)/(3 + 2a)`, which is
  `4/5` at `a = 1` and tends to `½` as `a → ∞`.
- Scaling: `M(φ^λ) = λ⁻²λ³M(φ)`, `∫∫|φ^λ|⁴ = λ⁻⁴λ²λ³∫∫|φ|⁴`, and `𝓕(f^λ)(ξ) = λ²𝓕f(λξ)` gives
  `I_N(f^λ) = (I_{λN}f)^λ`. The bootstrap level: `(λM)^{1/2}·λM = (λM)^{3/2}`, so
  `‖φ^λ‖_{L⁴} ≲ λ^{3/8}`, and `λ⁻¹·λ^{3/2} = λ^{1/2}` after unscaling.
- The high-frequency bound: `|ξ|m_N(ξ)² ≥ 2^{2s−2}N` for `|ξ| ≥ N`, because
  `N^{2−2s}|ξ|^{2s−1} ≥ N^{2−2s}(2N)^{2s−1} ≥ N` for `|ξ| ≥ 2N`.
- The pairs `(8/(3 − 2s), 12/(3 + 2s))`, `(6, 18/7)`, `(5, 30/11)` and `(20, 15/7)` are admissible,
  and `7/18 − 2/9 = 1/6`, `11/30 − 1/6 = 1/5` and `7/15 − 1/6 = 3/10`; also
  `1/5 = (2/5)/4 + (3/5)/6`.
- `H^s ⊆ L⁴` needs `s ≥ 3/4`, and `Z` controls `‖J^{2/3}φ‖_{L⁶(L^{18/7})}` because `s ≥ 2/3`.
- At `s = 1` the multiplier is `1`, `E(Iφ)` is the conserved energy, and the argument reduces to
  §10.2 at `α = 2`.

*Needs:* §5.1, §10.1, §10.3; NonlinearSchrodingerEquations §6.1, §6.3; PDE §1.4, §7.2, §8.2;
DispersiveHarmonicAnalysis §1.1, §3.1; Tau Ceti's Hardy–Littlewood–Sobolev inequality.

### Examples

- The Gaussian `u₀(x) = e^{−π|x|²}`: `|e^{itΔ}u₀(x)|² = (1 + 16π²t²)^{−3/2}e^{−2π|x|²/(1+16π²t²)}`,
  so `∫_ℝ∫|e^{itΔ}u₀|⁴ = 1/(16π)`. The proof of §10.1 without the power term bounds this by
  `(2π)⁻¹M(u₀)^{3/2}‖∇u₀‖₂ = (3π)^{1/2}/(16π)` and by
  `(3√3/(2π))M(u₀)‖D^{1/2}u₀‖₂² = 3√3/(2^{5/2}π)`, where `M(u₀) = 2^{−3/2}`,
  `‖∇u₀‖₂² = 3π·2^{−3/2}` and `‖D^{1/2}u₀‖₂² = 1`.
- `f` with `𝓕f(ξ) = (1 + |ξ|²)^{−5/4}` lies in `H^s` for every `s < 1` but not in `H¹`. §10.4 makes
  its solution of the defocusing cubic equation global and scattering in `H^s` for `4/5 < s < 1`,
  which §10.2 does not reach.
- For `μ = −1` none of this applies: `e^{it}Q` (§9.4) is global and does not scatter, while for
  `μ = 1` §10.2 makes every `H¹` solution of the cubic equation scatter.

### Dependencies

Layers 1, 5 and 8; NonlinearSchrodingerEquations §1.2, §1.3, §3.1, §5.1, §5.2, §6.1, §6.3 and §8.1;
PDE §1.4, §2.1, §2.3, §§7.1–7.3, §8.2; DispersiveHarmonicAnalysis §1.1, §1.2, §2.2, §3.1; Mathlib's
three-lines theorem; Tau Ceti's dispersive estimate and Hardy–Littlewood–Sobolev inequality.
## Layer 11: the linear–nonlinear decomposition and rough data below `4/5`

Throughout this layer `d = 3`, `μ = 1`, `α = 2` and `½ < s < 1`. The operator `I = I_N`, the
modified energy `E(Iφ)`, the norm `Z_I(J)` and the constants `ε₀, N₀, C₀` are those of §10.3, and
`φ` is an `H¹` solution of the cubic equation on `ℝ` (§10.1). For `K > 0`, `P_{≤K}` and `P_K` are
the Fourier multipliers with symbols `χ(ξ/K)` and `ψ(ξ/K)`, where `χ` and `ψ` are those of PDE
§7.1, so `P_K` has its symbol supported in `K ≤ |ξ| ≤ 4K`; `P_{>K} = 1 − P_{≤K}`, and in sums `K`
runs over the powers of `2`. Let `ω(ξ) = 2π|ξ|m_N(ξ)`, the symbol of the Leibniz rule of §10.3 with
`θ = 1`; the symbol of `∇I` is `2πiξm_N(ξ)`, of modulus `ω(ξ)`. For `c > 0` and an interval `J` let

    Y_c(J) = (Σ_{K≥cN} ‖P_K∇Iφ‖²_{L²(J; L⁶)})^{1/2}.

Dodson's linear–nonlinear decomposition bounds the increment of the modified energy on an interval
by `Y_c(J)²` (§11.1) and shows that the Duhamel term contributes little to `Y_c` (§11.2). Together
they control the increment on unions of many intervals at once (§11.3), which lowers the
threshold `4/5` of §10.4 to `5/7` (§11.4). The other layers do not use this one.

### 11.1 The refined increment

Prove: there is `c ∈ (0, 1)`, depending only on `χ`, and for `δ > 0` a constant `C(s, δ)`, such
that, if `N ≥ N₀`, `J = [a, b]` is compact, `‖φ‖_{L⁴(J × E)} ≤ ε₀` and `E(Iφ(t₀)) ≤ 1` for some
`t₀ ∈ J`, then for `t, t′ ∈ J`

    |E(Iφ(t)) − E(Iφ(t′))| ≤ C(s, δ)(N^{−1+δ}Y_c(J)² + N^{−2+δ}).

Route:
- By §10.3, `Z_I(J) ≤ C₀`, and `E(Iφ(t)) − E(Iφ(t′))` is the integral over `[t′, t]` of the
  quartic and the sextic term of `Λ`. Split each factor into the blocks `P_K` as in §10.3. The
  symbol vanishes unless the largest frequency is at least `cN`, and then the two largest
  frequencies are comparable.
- *Quartic term.* When every frequency is at least `N^{−2}`, put the pieces at the two largest
  frequencies into `L²(J; L⁶)`, each bounded by a neighbouring block of `∇Iφ`, and the other two
  into `L^∞(J; L²)` and `L^∞(J; L⁶)`, the latter by Sobolev's inequality (PDE §1.4). The symbol
  bounds of §10.3 leave a factor `CN^{−1}`, and the sums over the lower frequencies cost
  `C(log N)²`. The Cauchy–Schwarz inequality over pairs of comparable frequencies gives
  `CN^{−1}(log N)²Y_c(J)²`. When the lowest frequency `K` is below `N^{−2}`, Bernstein's inequality
  (PDE §7.1) gives `‖P_Kφ‖_{L⁴(J; L^∞)} ≤ CK^{3/4}ε₀`. With the other three factors in
  `L⁴(J; L³)`, these pieces give `CN^{−5/2}(log N)²`.
- *Sextic term.* Split `φ` at frequency `N`. By the third bound on `I` in §10.3 and Bernstein's
  inequality on the blocks, `‖P_{>N}φ‖_{L^∞(J; L²)} ≤ CN^{−1}Z_I(J)`,
  `‖P_{>N}φ‖_{L^∞(J; L³)} ≤ CN^{−1/2}Z_I(J)` and `‖P_{≤N}φ‖_{L^∞(J × E)} ≤ CN^{1/2}Z_I(J)`. In
  `|φ|²φ`, the terms with at most one factor `P_{>N}φ` have `∇I` of them at most `CZ_I(J)³` in
  `L²(J × E)`. The Leibniz rule of §10.3 is stated for `ω(D)`, and the Riesz transforms (PDE
  §2.3) pass between `ω(D)` and `∇I`. Without a factor `P_{>N}φ`, the rule
  puts the factor under `∇I` in `L²(J; L⁶)` and the other two in `L^∞(J; L⁶)`, by Sobolev's
  inequality. With one, apply the rule to the high factor and the product of the low ones at the
  pairs `(6, 3)` and `(3, 6)`: `∇I` of the high factor in `L²(J; L⁶)` meets the low product in
  `L^∞(J; L³)`, and the high factor in `L^∞(J; L³)` meets `∇I` of the low product, at most
  `CN^{1/2}Z_I(J)²` in `L²(J; L⁶)` by the boundedness of `I` on `L⁶` (the Mihlin–Hörmander
  theorem) and the product rule. Bernstein's inequality on `P_M` gives the factor `M^{−1}`. The
  terms with two or three such factors have `∇I` of them at most `CN^{−1}Z_I(J)³` in
  `L²(J; L^{6/5})`: apply the rule first with the low factor, if there is one, against the
  product of the high ones, with those in `L^∞(J; L²)` or `L^∞(J; L³)` and the low one in
  `L^∞(J; L⁶)`. Sobolev's inequality from `Ẇ^{1,6/5}` to `L²` (PDE §1.4) passes to `L²(J × E)`.
  So `‖P_MI(|φ|²φ)‖_{L²(J × E)} ≤ C(M^{−1} + N^{−1})Z_I(J)³` for every `M`. The case analysis of
  the quartic term, with this factor in place of `ΔIφ`, gives at most `C(s, δ)N^{−2+δ}`.

Sources: Dodson, Theorem 4.1 and the Remark after it (p. 8), and its proof: the quartic term,
(4.7) with Cases 1–4 (pp. 9–12), Lemma 4.2 with its proof ((4.10)–(4.14), pp. 12–13), and the
sextic term, (4.15) and the cases after it (pp. 13–17). Dodson states the bound with
`‖P_{>cN}∇Iu‖²_{L²L⁶}` in place of `Y_c(J)²`. To pass from the sum over pairs of blocks to that
norm, the proof (p. 10) cites the "`l²` summation rule" (2.5) (p. 4),
`‖u‖²_{L^p} ∼ Σ_j‖u_{2^j}‖²_{L^p}` for `1 < p < ∞`. This equivalence holds only for `p = 2`, and
the direction used fails for `p = 6` (see the Checks). The square sum `Y_c(J)²` is what the cases
give. It is additive over intervals, and §11.3 bounds it. Dodson's (4.12) puts both low factors
in `L^∞L⁶`, which covers `∇I` on the high factor only; with `∇I` on a low factor, the high one
would be needed in `L⁶`. The `L^∞` bound on `P_{≤N}φ` against the `L³` bound on `P_{>N}φ` is own.

**Checks.**

- Hölder exponents: `1/6 + 1/6 + 1/2 + 1/6 = 1` in space and `1/2 + 1/2 = 1` in time for the main
  pieces; `1/3 + 1/3 + 1/3 = 1` and `4·(1/4) = 1` for the lowest ones. Bernstein's inequality from
  `L⁴` to `L^∞` costs `K^{3/4}`, and `Σ_{K<N^{−2}}K^{3/4} ≤ CN^{−3/2}`.
- The square sum cannot be replaced by `‖P_{>cN}∇Iφ‖²_{L²(J; L⁶)}` through a bound
  `Σ_K‖P_Kf‖₆² ≤ C‖f‖₆²`, which fails. Let `η` be a Schwartz function with `𝓕η` supported in
  `2 ≤ |ξ| ≤ 3`, and `f = Σ_{k=1}^n 2^{3k/2}η(2^{3k}·)`. Each term has `L⁶` norm `‖η‖₆`, meets
  three blocks, and is their sum, and no block meets two terms. So
  `Σ_K‖P_Kf‖₆² ≥ n‖η‖₆²/3`. Meanwhile `|f(x)| ≤ C|x|^{−1/2}` for `2^{−3n} ≤ |x| ≤ 1`,
  `|f| ≤ C2^{3n/2}` nearer `0`, and `f` decays rapidly beyond `1`, so `‖f‖₆⁶ ≤ Cn`.
- `Y_c(J)² = Σ_m Y_c(J_m)²` when `J` is the union of intervals `J_m` with disjoint interiors,
  because the `L²` norms in time add up in square.
- Bernstein from `L²` to `L^∞` costs `K^{3/2}`, and `‖∇P_Kφ‖₂ ≤ CZ_I(J)` for `K < 2N`, so
  `Σ_{K<2N}K^{1/2} ≤ CN^{1/2}` bounds `P_{≤N}φ` in `L^∞(J × E)`. Against the `L³` bound on
  `P_{>N}φ`, `N^{1/2}N^{−1/2} = 1`, with `1/3 + 0 + 1/6 = 1/2` in space and `1/2` in time. The
  blocks of `P_{>N}φ` are summable in `L^p` only for `p < 6/(3 − 2s)`, below `6`.

*Needs:* §10.3; PDE §1.4, §2.3, §7.1.

### 11.2 Smoothing of the Duhamel term

Prove:
- **a bilinear estimate with forcing**: let `J` be an interval, `t₀ ∈ J` and `0 < M ≤ K`. Let
  `u ∈ C(J; L²)` satisfy `u(t) = e^{i(t−t₀)Δ}u(t₀) − i∫_{t₀}^t e^{i(t−τ)Δ}F(τ) dτ` with
  `F ∈ L¹(J; L²)`, and `v` the same with `G`. If the Fourier transforms of `u(t₀)` and `F(τ)`
  vanish outside `|ξ| ≤ M` and those of `v(t₀)` and `G(τ)` inside `|ξ| < K`, for almost every
  `τ`, then

      ‖uv‖_{L²(J × E)} ≤ C(M/K^{1/2})(‖u(t₀)‖₂ + ‖F‖_{L¹(J; L²)})(‖v(t₀)‖₂ + ‖G‖_{L¹(J; L²)});

- **low frequencies of the nonlinearity**: under the hypotheses of §11.1,
  `‖φ‖_{L⁴(J; L⁶)} ≤ C(s)`, and `‖P_K(|φ|²φ)‖_{L¹(J; L²)} ≤ C(s)K^{−1}` for `4K ≤ N`;
- **smoothing**: under the hypotheses of §11.1, let
  `φ^{nl}(t) = −i∫_a^t e^{i(t−τ)Δ}(|φ|²φ)(τ) dτ`, so that `φ(t) = e^{i(t−a)Δ}φ(a) + φ^{nl}(t)` on
  `J` by Duhamel's formula (NonlinearSchrodingerEquations §1.2). For `c ∈ (0, 1]` and `δ > 0`
  there is `C(s, c, δ)` such that, for every admissible pair `(q, r)` and every `t ∈ J`,

      (Σ_{K≥cN} ‖P_K∇Iφ^{nl}‖²_{L^q(J; L^r)})^{1/2} ≤ C(s, c, δ)N^{−1/2+δ},
      (Σ_{K≥cN} ‖P_K∇Iφ^{nl}(t)‖₂²)^{1/2} ≤ C(s, c, δ)N^{−1+δ}.

Route:
- *Bilinear estimate.* For `t ≥ t₀`, `u(t) = e^{itΔ}f₀ − i∫_{[t₀,t]} e^{itΔ}f_τ dτ`, where
  `f₀ = e^{−it₀Δ}u(t₀)` and `f_τ = e^{−iτΔ}F(τ)` have the Fourier supports and the `L²` norms of
  `u(t₀)` and `F(τ)`. The same holds for `v` and for `t ≤ t₀`. Expand `uv` and apply Minkowski's
  inequality in the time variables of the two integrals. The restrictions to `[t₀, t]` only shrink
  the domain of each product of free solutions, and DispersiveHarmonicAnalysis §9.1 bounds each
  product with the constant `C(M^{d−1}/K)^{1/2} = CM/K^{1/2}`.
- *Low frequencies.* For `K < N`, Bernstein's inequalities and the admissible pair `(4, 3)` give
  `‖P_Kφ‖_{L⁴(J; L⁶)} ≤ CK^{1/2}‖P_Kφ‖_{L⁴(J; L³)} ≤ CK^{−1/2}Z_I(J)`. For `K ≥ N` the bound is
  `CK^{½−s}N^{s−1}Z_I(J)`, because `1/m_N ≤ C(K/N)^{1−s}` on the support of `P_K`. Both
  sums converge, as `s > ½`, and `‖P_{≤1}φ‖_{L⁴(J; L⁶)} ≤ C‖φ‖_{L⁴(J × E)}`. For the second bound,
  `‖P_Kg‖₂ ≤ CK^{−1}‖∇P_Kg‖₂` (PDE §7.1), and `P_K∇ = P_K∇I` when `4K ≤ N`. The Leibniz rule of
  §10.3 with `θ = 1`, used twice, and the Riesz transforms (PDE §2.3) give
  `‖∇I(|φ|²φ)‖_{L¹(J; L²)} ≤ C‖∇Iφ‖_{L²(J; L⁶)}‖φ‖²_{L⁴(J; L⁶)}`.
- *Smoothing.* Let `φ_l = P_{≤cN/16}φ` and `φ_h = φ − φ_l`. The Fourier transform of
  `|φ_l|²φ_l` vanishes outside `|ξ| ≤ 3cN/8`. In each term of `|φ|²φ` with exactly one factor
  `φ_h` or `conj φ_h`, replacing that factor by `P_{>cN/4}φ_h` changes the term only in
  `|ξ| < cN`. So for `K ≥ cN`, `P_K(|φ|²φ) = P_K(T₁ + T₂)`. Here `T₁` collects the terms with one
  high factor `P_{>cN/4}φ_h`, whose Fourier transform vanishes inside `|ξ| < cN/4`, and `T₂` those
  with two or three factors `φ_h`. Apply PDE §8.2 to each block, with no data since
  `φ^{nl}(a) = 0`. For the dual exponents, which are at most `2`, Minkowski's inequality and the
  square function (PDE §7.1) give `Σ_K‖P_Kg‖²_{L^{q̃′}(J; L^{r̃′})} ≤ C‖g‖²_{L^{q̃′}(J; L^{r̃′})}`.
  - *Two or three high factors.* `‖φ_h‖_{L^∞(J; L²)} ≤ CN^{−1}Z_I(J)`, by the third bound on `I`
    in §10.3 with `β = 1`, and Bernstein's inequalities on the blocks, as above, give
    `‖φ_h‖_{L^∞(J; L³)} ≤ CN^{−1/2}Z_I(J)`. With the Leibniz rule of §10.3 and `Ḣ¹ ⊆ L⁶` (PDE
    §1.4), these bound `∇IT₂` by `CN^{−1}` in `L²(J; L^{6/5})`. Apply the rule first with the low
    factor, if there is one, against the product of the two high factors, and then to that
    product. A derivative on a high factor leaves the other high factor in `L^∞(J; L²)` and the
    low one in `L^∞(J; L⁶)`. A derivative on the low factor, or any derivative when all three
    factors are high, leaves two high factors in `L^∞(J; L³)`. With a high factor outside, the
    rule would need `φ_h` in `L^∞(J; L⁶)`, which `Z_I(J)` does not control.
  - *One high factor.* Let `ξ = ξ₁ + ξ₂ + ξ₃`, where `ξ₃` is the variable of the high factor.
    Take an output block `P_K`, `K ≥ cN`, and a block `P_{K₃}` of the high factor,
    `K₃ ≥ cN/16`. The symbol `ψ(ξ/K)(2πiξ)m_N(ξ)/ω(ξ₃)` satisfies the bounds of the
    dyadic lemma of §10.3, with balls of radius `cN/4` for the two low variables. There
    `|ξ₁ + ξ₂| < cN/2 ≤ |ξ|/2`, so `|ξ|` and `|ξ₃|` are comparable, and only boundedly many `K₃`
    occur for each `K`. Its Fourier series, as in the proof of that lemma, writes `P_K∇I` of the
    term as an absolutely summable combination of products of translates of `φ_l`, `conj φ_l`
    and `H_{K₃} = ω(D)P_{K₃}P_{>cN/4}φ_h` or its conjugate. As `ω`, `χ`, `ψ` are real and even and
    `|f conj g| = |fg|`, conjugation changes none of the bounds below, and translations preserve
    all the norms and the bilinear estimate. Hölder's inequality at the dual pair `(4/3, 3/2)`
    leaves `‖φ_l‖_{L⁴(J; L⁶)}` and `‖H_{K₃}φ_l‖_{L²(J × E)}`. Let `d_{K₃}` be the sum of the norms
    of the data `ω(D)P_{K₃}P_{>cN/4}φ(a)` of `H_{K₃}` in `L²` and of its forcing
    `ω(D)P_{K₃}P_{>cN/4}(|φ|²φ)` in `L¹(J; L²)`. Then `Σ_{K₃}d²_{K₃} ≤ C`, by the orthogonality of
    the blocks, Minkowski's inequality in time and the bound on `‖∇I(|φ|²φ)‖_{L¹(J; L²)}` above.
    Let `K₀` be the power of `2` with `N^{−2} ≤ K₀ < 2N^{−2}`. The symbols telescope, and `φ_l`
    has Fourier support in `|ξ| ≤ cN/8`, so `φ_l = P_{≤K₀}φ_l + Σ_{K₀≤K₁<cN/8}P_{K₁}φ_l`. The
    first piece is at most `CN^{−1/2}ε₀` in `L⁴(J; L⁶)` by Bernstein's inequality, and PDE §8.2
    bounds `H_{K₃}` by `Cd_{K₃}` in `L⁴(J; L³)`; the bound `‖∇Iφ‖_{L⁴(J; L³)} ≤ Z_I(J)` would not
    do, as its blocks need not be square summable. For each block `P_{K₁}φ_l`, the bilinear
    estimate with `M = min(4K₁, cN/8)` and `max(K₃, cN/4) ≥ M` in place of `K` (the Fourier
    transforms of `H_{K₃}` and of its forcing vanish inside `|ξ| < max(K₃, cN/4)`), the data at
    `a` and the forcing bounded by the low-frequency bound of the statement (`4K₁ < N`) gives
    `C(K₁/K₃^{1/2})K₁^{−1}d_{K₃}`. There are at most `C log N` low blocks, and the square sum over
    `K₃` gives `CN^{−1/2}log N`.
  - *The `L²` bound.* It suffices to bound `‖P_{>cN}∇Iφ^{nl}(t)‖₂` for every `c`. The terms `T₂`
    contribute `CN^{−1}` by the dual Strichartz estimate. For `T₁`, fix `t` and pair with
    `h ∈ L²` whose Fourier transform vanishes inside `|ξ| < cN`. The pairing becomes
    `∫_a^t⟨P_{>cN}∇IT₁(τ), w(τ)⟩ dτ` with the free solution `w(τ) = e^{i(τ−t)Δ}h`. After the same
    Fourier series, the Cauchy–Schwarz inequality bounds it by `‖H_{K₃}φ_l‖_{L²}‖wφ_l‖_{L²}`, up
    to translations. The bilinear estimate bounds both factors by `CN^{−1/2}log N`, the second
    times `‖h‖₂`.

Sources: Dodson, Lemma 2.1 ((2.20)–(2.22), p. 6), which refers to the literature for its proof;
Lemma 5.1 with its proof ((5.1)–(5.2), pp. 17–18); Theorem 5.2 with its proof ((5.3)–(5.11),
pp. 18–20). The derivation of the bilinear estimate from DispersiveHarmonicAnalysis §9.1 is own.
Dodson moves `∇I` onto the high factor because "`|ξ|m(|ξ|)` is increasing" (p. 18); the Fourier
series argument here is own. Dodson's Theorem 5.2 bounds `P_{>N}`, while (6.9) uses `P_{>cN}`;
the same proof gives the latter with the low part cut at a multiple of `cN`, as here. The
statement here is square-summed over blocks, as §11.1 needs. Dodson's duality argument for the
`L²` bound pairs with `f ∈ L¹L²`. Its (5.11) (p. 20) states the equation of
`v(τ) = ∫_τ^T e^{i(τ−t)Δ}f(t) dt` as `iv_τ − Δv = −f`, while `∂_τv = −f + iΔv` gives
`i∂_τv + Δv = −if`. The pairing with a free solution at a fixed time is own. Dodson's Duhamel
formulas (2.20)–(2.21), (5.4) and (6.17) omit the factor `−i`. Lemma 2.1 says "for any `δ > 0`",
and no `δ` appears in (2.22).

**Checks.**

- Scaling of the bilinear estimate in `d = 3`: under `f ↦ f(λ·)` the left side squared scales like
  `λ^{−5}`, and `M²K^{−1}‖f‖₂²‖g‖₂²` like `λ²λ^{−1}λ^{−6} = λ^{−5}`.
- Bernstein: `3(1/3 − 1/6) = ½` from `L³` to `L⁶`, and `3(1/4 − 1/6) = ¼` from `L⁴` to `L⁶`, so
  `‖P_{≤K₀}f‖₆ ≤ CK₀^{1/4}‖f‖₄ ≤ C(2N^{−2})^{1/4}‖f‖₄ ≤ CN^{−1/2}‖f‖₄`.
- The split of `φ_l`: `P_{≤K₀} + Σ_{K₀≤K₁≤K′}P_{K₁} = P_{≤2K′}` for powers of `2`, since
  `ψ(ξ/K₁) = χ(ξ/(2K₁)) − χ(ξ/K₁)`; for the largest power `K′` of `2` below `cN/8`,
  `2K′ ≥ cN/8`, so `P_{≤2K′}φ_l = φ_l`. A cut at `N^{−2}` itself would be exact only for
  `N^{−2}` a power of `2`.
- Supports: `φ_l` has Fourier support in `|ξ| ≤ cN/8`, so `|φ_l|²φ_l` has it in `|ξ| ≤ 3cN/8`.
  `P_{≤cN/4}φ_h` has it in `|ξ| ≤ cN/2`, and `cN/2 + 2·cN/8 < cN`.
- Bernstein from `L²` to `L³` costs `K^{1/2}`, so the blocks of `φ_h`, which vanish unless
  `K > cN/64`, give `Σ_{cN/64<K≤N}K^{−1/2} + Σ_{K>N}K^{½−s}N^{s−1} ≤ C(s, c)N^{−1/2}` in
  `L^∞(J; L³)`, as `s > ½`; the same sums over `K > N/4` give the bound on `P_{>N}φ` in §11.1.
- The exponents: `(4, 3)` and `(2, 6)` are admissible; `1/2 + 1/4 + 1/4 = 1` and
  `1/6 + 1/6 + 1/6 = 1/2` in the `L¹(J; L²)` bound; `1/6 + 1/2 + 1/6 = 5/6` and
  `1/6 + 1/3 + 1/3 = 5/6` in `L²(J; L^{6/5})`.
- The count: the low blocks `K₀ ≤ K₁ < cN/8` number `3log₂N + O(1)`, each contributes
  `C(K₁/K₃^{1/2})K₁^{−1} = CK₃^{−1/2}`, and `Σ_{K₃≥cN/16}K₃^{−1}d²_{K₃} ≤ CN^{−1}`.

*Needs:* §10.3, §11.1; NonlinearSchrodingerEquations §1.2; PDE §1.4, §2.3, §7.1, §8.2;
DispersiveHarmonicAnalysis §9.1.

### 11.3 Big intervals

Let `c` be the constant of §11.1 and `0 < δ < ½`. Prove: there is `C(s, δ)` such that, if
`N ≥ N₀` and `J = [a, b]` is the union of consecutive compact intervals `J_1, …, J_L` with
`L ≤ N^{1−2δ}`, `‖φ‖_{L⁴(J_m × E)} ≤ ε₀` for each `m`, and `E(Iφ(t)) ≤ 1` for `t ∈ J`, then
`Y_c(J) ≤ C(s, δ)` and `|E(Iφ(t)) − E(Iφ(a))| ≤ C(s, δ)N^{−1+δ}` for `t ∈ J`.

Route:
- Write `J_m = [a_m, a_{m+1}]` with `a_1 = a`, and let `φ^{nl}_m` be the Duhamel term of §11.2 on
  `J_m`, from `a_m`. By induction on `m`, on `J_m`

      φ(t) = e^{i(t−a)Δ}φ(a) + Σ_{j<m} e^{i(t−a_{j+1})Δ}φ^{nl}_j(a_{j+1}) + φ^{nl}_m(t).

- *`Y_c(J)`.* PDE §8.2 at the endpoint pair `(2, 6)` and the orthogonality of the blocks (PDE
  §7.1) bound the first term by `C‖∇Iφ(a)‖₂ ≤ C√2`. The same estimate for each `j` and the `L²`
  bound of §11.2 bound the second by `CL·N^{−1+δ} ≤ CN^{−δ}`. For the third, the square sum over
  the blocks of `‖P_K∇Iφ^{nl}_m‖²_{L²(J_m; L⁶)}`, summed over `m`, is at most `L·CN^{−1+2δ} ≤ C`
  by the first bound of §11.2.
- *Increment.* Apply §11.1 on each `J_m` and sum: the `Y_c(J_m)²` add up to `Y_c(J)²`, and
  `L·N^{−2+δ} ≤ N^{−1−δ}`.

Sources: Dodson, the proof of Theorem 6.1, (6.7)–(6.10) (pp. 22–23), where the intervals `J` are
the big intervals and the `J_m` the little intervals, a scheme the paper credits to Colliander and
Roy. Dodson's (6.9) evaluates `u^{nl}_m` at the left end `a_m`, where it vanishes; the term needed
is at the right end, as in (6.7). The proof bounds `E(Iu) ≤ 1` on a big interval "crudely, by
(4.2)", whose hypothesis is that bound. The statement here assumes it, and §11.4 provides it by
continuity.

**Checks.**

- `L·N^{−1+δ} ≤ N^{−δ}`, `L·N^{−1+2δ} ≤ 1` and `L·N^{−2+δ} ≤ N^{−1−δ}` for `L ≤ N^{1−2δ}`.
- The induction: `φ(a_{m+1}) = e^{i(a_{m+1}−a_m)Δ}φ(a_m) + φ^{nl}_m(a_{m+1})`, by Duhamel's formula
  from `a_m` (NonlinearSchrodingerEquations §1.2).
- For `L = 1` the statement is §11.1 with §11.2.

*Needs:* §11.1, §11.2; NonlinearSchrodingerEquations §1.2; PDE §7.1, §8.2.

### 11.4 The cubic equation in `H^s`, `s > 5/7`

Let `5/7 < s < 1`, and let the maximal `H^s` solution be as in §10.4. Prove the conclusions of
§10.4 for these `s`:
- **an a priori bound**: for `A > 0` there is `C(s, A)` such that every `H¹` solution `φ` on `ℝ`
  with `‖φ(0)‖_{H^s} ≤ A` has `∫_ℝ∫|φ|⁴ ≤ C(s, A)` and `sup_t‖φ(t)‖_{H^s} ≤ C(s, A)`;
- **global well-posedness**: for `u₀ ∈ H^s` the maximal `H^s` solution `φ` is global, satisfies
  the same bounds, and is the `H¹` solution of §10.1 when `u₀ ∈ H¹`. It satisfies
  `IsNLSSolutionOn 1 2 univ φ` and `sobolevNormSq s (φ t) ≠ ⊤`, and `t ↦ ‖φ(t)‖_{H^s}²` is
  continuous;
- **scattering**: `sup_{(q,r)}‖J^sφ‖_{L^q(ℝ; L^r)} < ∞`, and `φ` scatters in `H^s` in both
  directions (`exists_isNLSSolutionOn_scattersInSobolev_of_five_div_seven_lt`);
- **wave operators**: for every `u₊ ∈ H^s` there is a unique global `H^s` solution that scatters
  to `u₊` as `t → ∞`, and the same as `t → −∞`; the maps `u_± ↦ φ(0)` are bijections of `H^s`.

Route: steps 3, 5 and 6 of §10.4 apply as they stand, since they use only `s ≥ 2/3`. Steps 1, 2
and 4 change as follows.
- *Step 1, scaling.* As in §10.4, with `λ = κN^{(1−s)/(s−½)}`, where `κ = κ(s, A)` is the constant
  `c(s, A)` of §10.4, renamed because `c` is the frequency constant of this layer. The kinetic
  part of `E(I_Nφ^λ(0))` is at most `Cκ^{1−2s}A²`, which is small for large `κ`. The potential
  part is at most `Cλ^{−1}A⁴` for `s ≥ 3/4`, as in §10.4. For `s < 3/4`,
  `‖D^{3/4}I_Nf‖₂ ≤ CN^{3/4−s}‖D^sf‖₂` and `Ḣ^{3/4} ⊆ L⁴` (Tau Ceti's Hardy–Littlewood–Sobolev
  inequality) give `‖I_Nφ^λ(0)‖₄⁴ ≤ C(N^{3/4−s}λ^{½−s}A)⁴ = Cκ^{2−4s}N^{−1}A⁴`. So
  `E(I_Nφ^λ(0)) ≤ ¼` for `N ≥ N₁(s, A)`.
- *Step 2, bootstrap.* Let `S` be the set of `T ≥ 0` with `E(Iφ^λ(t)) ≤ ½` for `t ∈ [0, T]`.
  Then `0 ∈ S`, and `S` is closed because `t ↦ E(Iφ^λ(t))` is continuous. Let `T ∈ S`. By
  continuity, `E(Iφ^λ) ≤ 1` on some `[0, T′]` with `T′ > T`, so `‖∇Iφ^λ(t)‖₂ ≤ √2` there. The
  interaction Morawetz estimate, with the frequency split of §10.4, gives
  `‖φ^λ‖⁴_{L⁴([0,T′] × E)} ≤ C₃(A)λ^{3/2}`. Split `[0, T′]` into `L ≤ 1 + C₃λ^{3/2}/ε₀⁴`
  intervals on which `‖φ^λ‖_{L⁴} ≤ ε₀`. Group them, in order, into `B ≤ 1 + 2L/N^{1−2δ}` big
  intervals of at most `N^{1−2δ}` each. By §11.3, with `C₄` its constant `C(s, δ)`,
  `E(Iφ^λ(t)) ≤ ¼ + BC₄N^{−1+δ}` on `[0, T′]`, and
  `BN^{−1+δ} ≤ C(N^{−1+δ} + N^{−2+3δ} + κ^{3/2}N^{3(1−s)/(2s−1)−2+3δ})`. As
  `3(1 − s)/(2s − 1) < 2` for `s > 5/7`, this is at most `1/(4C₄)` for a small `δ = δ(s)` and
  large `N`. Then `T′ ∈ S`, so `S` is open in `[0, ∞)`, and `S = [0, ∞)`. The interaction
  Morawetz estimate on `[0, ∞)` then gives the bound `‖φ^λ‖⁴_{L⁴([0,∞) × E)} ≤ C₃λ^{3/2}` that
  step 3 unscales.
- *Step 4, `H^s` data.* As in §10.4, with NonlinearSchrodingerEquations §6.3 and PDE §7.2, except
  for `s < 3/4`, where `H^s ⊄ L⁴`. There the `L⁴` bound passes to the limit by Fatou's lemma,
  along a subsequence of the approximating solutions that converges almost everywhere on
  `[0, T] × E`; the convergence in `C([0, T]; L²)` provides one. The integrability condition of
  `IsNLSSolutionOn`, `φ ∈ L^{8/3}(K; L⁴)` for compact `K ⊆ ℝ`, comes from the Strichartz spaces at
  regularity `s` of NonlinearSchrodingerEquations §6.1 at the admissible pair `(8/3, 4)`.

Sources: Dodson, Theorem 1.2 (pp. 2–3) and Theorem 6.1 with its proof (pp. 21–24): the scaling and
the bound on the potential part ((6.1)–(6.2) and the display after them, p. 21), the bootstrap set
(Dodson's `W`, (6.3), p. 21), the count ((6.6) and (6.11), pp. 22–23) and the scattering
((6.12)–(6.21), pp. 23–24), which follows Colliander et al. Dodson works on `[0, ∞)`; the passage
to `H^s` data, the uniqueness class, the backward direction and the wave operators are those of
§10.4. Step 4 for `s < 3/4` is own.

**Checks.**

- The threshold: `3(1 − s)/(2s − 1) < 2` is `3 − 3s < 4s − 2`, that is `s > 5/7`, and at
  `s = 5/7` the exponent is `(6/7)/(3/7) = 2`. In §10.4 the same exponent had to be below `1`,
  which is `s > 4/5`: a big interval of `N^{1−2δ}` small intervals costs the increment
  `N^{−1+δ}`, as one small interval did there.
- The count: `λ^{3/2} = κ^{3/2}N^{(3/2)(1−s)/(s−½)} = κ^{3/2}N^{3(1−s)/(2s−1)}`, and
  `(λ^{3/2}/N^{1−2δ})·N^{−1+δ} = κ^{3/2}N^{3(1−s)/(2s−1)−2+3δ}`.
- The potential part for `s < 3/4`: `(2π|ξ|)^{3/4}m_N(ξ) ≤ (4πN)^{3/4−s}(2π|ξ|)^s` for
  `|ξ| ≤ 2N`, and `(2π|ξ|)^{3/4}(|ξ|/N)^{s−1} ≤ (2π)^{3/4−s}2^{−1/4}N^{3/4−s}(2π|ξ|)^s` for
  `|ξ| ≥ 2N`. With `λ^{½−s} = κ^{½−s}N^{s−1}`, `N^{3/4−s}λ^{½−s} = κ^{½−s}N^{−1/4}`.
- `s = 3/4`: `λ^{3/2} = κ^{3/2}N^{3/2}`, so §10.4's count `N^{3/2}N^{−1+δ}` diverges, while the
  count here, `N^{3/2}N^{−2+3δ}`, tends to `0`.
- `5/7 > 2/3`, so steps 5 and 6 of §10.4 apply: `Z` controls `‖J^{2/3}φ‖_{L⁶(L^{18/7})}`.

*Needs:* §10.1, §10.4, §11.3; NonlinearSchrodingerEquations §6.1, §6.3; PDE §7.2; Tau Ceti's
Hardy–Littlewood–Sobolev inequality.

### Examples

- `f` with `𝓕f(ξ) = (1 + |ξ|²)^{−9/8}` lies in `H^s` exactly for `s < 3/4`, since
  `∫(1 + |ξ|²)^{s−9/4} dξ < ∞` exactly when `2s − 9/2 < −3`. §11.4 makes its solution of the
  defocusing cubic equation global and scattering in `H^s` for `5/7 < s < 3/4`. §10.4 does not
  apply, as `f ∉ H^{4/5}`.
- For `s = 18/25`, `3(1 − s)/(2s − 1) = 21/11`, between `1` and `2`: §11.4 applies and §10.4
  does not.

### Dependencies

Layer 10; NonlinearSchrodingerEquations §1.2, §6.1 and §6.3; PDE §1.4, §2.3, §§7.1–7.2, §8.2;
DispersiveHarmonicAnalysis §9.1; Tau Ceti's Hardy–Littlewood–Sobolev inequality.
## Downstream consumers

- The theory of the mass-critical equations, through profile decompositions in `L²`, uses the
  symmetries and frames of §§1.3–1.4, the nonlinear profiles of §7.1 and the scheme of Layer 7.
- The theory of the non-radial energy-critical Schrödinger equation uses Layers 4, 6 and 7 and the
  interaction identity of §10.1.
- The dynamics at the threshold energy and soliton resolution start from the compactness modulo
  symmetries of §1.5, the variational estimates of Layer 6, the rigidity theorems of Layer 8 and
  the threshold solutions of §9.4.
- The theory of other focusing equations below the ground state, such as equations with combined
  powers and the Klein–Gordon equation, follows Layers 7–9 with the profile decompositions of
  Layer 3.
- The I-method for other defocusing equations uses the operator `I` and the Leibniz rule of §10.3,
  and the linear–nonlinear decomposition of Layer 11.

## Scope and ownership

This roadmap owns:
- the complex homogeneous space `Ḣ¹` for `d ≥ 3`, its symmetries, orthogonal frames, weak limits
  and compactness modulo symmetries;
- the refined and inverse Sobolev inequalities and the linear profile decompositions: in `Ḣ¹` for
  the Schrödinger group, in `H¹(ℝ³)` modulo translations, and in `Ḣ¹ × L²` for the wave group;
- the Cauchy theory of the energy-critical `(NLS)` with data in `Ḣ¹` and of `(NLW)` with data in
  `Ḣ¹ × L²`, in both time directions: solutions, local theory, the exotic Strichartz spaces of
  §4.2, blow-up and scattering criteria, wave operators and long-time perturbation; and the
  long-time perturbation theory of the cubic `(NLS)` on `ℝ³`;
- finite speed of propagation for energy solutions with data in `Ḣ¹ × L²`, the trace lemma, and
  Lorentz transformations of energy solutions of `(NLW)`;
- the variational estimates near `W` and `Q`: the sharp Sobolev inequality for complex functions,
  the identities for `W`, energy trapping, and the mass–energy form of the cubic threshold;
- nonlinear profiles, critical elements, localized virial identities at the critical powers,
  self-similar variables, boundedness and unique continuation for the critical elliptic equation,
  rigidity, and the threshold theorems of Kenig–Merle (radial energy-critical `(NLS)`, and
  `(NLW)`), Holmer–Roudenko and Duyckaerts–Holmer–Roudenko;
- the interaction Morawetz estimate and its consequences in `d = 3`: scattering in `H¹` for the
  defocusing powers `4/3 < α < 4`; the operator `I`, its Leibniz rule and the almost conservation
  of the modified energy; the refined increment, the bilinear estimate with forcing in
  `L¹(J; L²)` and the smoothing of the Duhamel term of the linear–nonlinear decomposition; and
  global well-posedness with scattering for the defocusing cubic equation in `H^s`, `5/7 < s < 1`.

The neighbouring roadmaps own the following.
- **NonlinearSchrodingerEquations** owns the solutions on `[0, T)` and Duhamel's formula (§1.2),
  the scattering notions (§1.3), the symmetries (Layer 2), the `H¹` theory including the
  energy-critical power with data in `H¹` (§5.4), the `H^s` theory (Layer 6), the momentum (§7.1),
  the virial identity and Glassey's theorem (§§9.1–9.2), small-data scattering (§10.1) and
  scattering in `Σ` (§10.3). The `Ḣ¹` theory of Layer 4 here agrees with its §5.4 on `H¹`, and
  §10.2 here is scattering in `H¹`.
- **SemilinearWaveEquations** owns the energy solutions (§1.1), finite speed of propagation for
  `C²` solutions and for energy solutions with data in `H¹ × L²` (§1.2, §3.2), the symmetries and
  the scattering profiles (§1.3), the critical local theory with data in `H¹ × L²` (§2.2),
  conservation of energy (§3.1), small data (§3.4), the Morawetz estimate (§4.1) and the
  defocusing energy-critical theory, including scattering in `d = 3` (Layer 5). The profile
  decomposition of §3.3 here is not used to prove its Layer 5 again.
- **SolitaryWavesAndBlowUp** owns Strauss's lemma (§1.1), the Brezis–Lieb lemma (§1.2),
  concentration compactness in `H¹` (§§1.3–1.4), standing waves (§2.1), the Pohozaev identities
  (§2.2), the sharp Gagliardo–Nirenberg inequality, the ground state `Q` and its linearization
  (Layers 3–5), and the invariant regions below the action of the ground state (§7.1). For the
  cubic equation its §7.1 already gives the boundedness half and the blow-up half (with finite
  variance) of the Holmer–Roudenko dichotomy; §6.4 here restates them in mass–energy form. Its
  §3.2, compactness of optimizing sequences modulo translations, is a different statement from
  §1.5 here.
- **DispersiveHarmonicAnalysis** owns the Riesz and Bessel derivatives and the Littlewood–Paley
  characterizations (Layer 1), the Coifman–Meyer theorem (§2.2), the Kato–Ponce inequality
  (Layer 3), the fractional chain rules (Layer 4) and the bilinear refinement of the Strichartz
  estimate (Layer 9). §11.2 here derives from its §9.1 the form with frequency-localized data and
  forcing in `L¹(J; L²)`; its §9.2 bounds forcing in `L^{2(d+2)/(d+4)}` instead. The profile
  decompositions here need neither a refined Strichartz estimate nor bilinear restriction theory.
- **PDE** owns the Sobolev spaces and embeddings (§§1.2–1.4), the maximal function (§2.1), the
  Riesz transforms and the Mihlin–Hörmander theorem (§2.3), interior regularity and the De
  Giorgi–Nash–Moser theory (§5.1, §5.4), the Littlewood–Paley blocks, Besov spaces and paraproducts
  (§§7.1–7.3), and the dispersive and Strichartz estimates (§§8.1–8.3).
- **Yamabe** owns the sharp Sobolev inequality for real functions and its equality cases
  (§§2.1–2.2); §6.1 here adds only complex functions and the normalization of `W`.
- **YangMillsConnectionsAndCaloricGauge** §8.1 builds `Ḣ¹(ℝ⁴; V)` from `TauCeti.D1p0` for a
  finite-dimensional real space `V`. The space `Ḣ¹` of §1.1 here is complex and defined for every
  `d ≥ 3`; for `d = 4` and `V = ℂ` the two spaces agree, and none of the results of that section
  is used here.
- **FourierRestrictionSpacesAndKdV** owns the Fourier restriction spaces and the one-dimensional
  I-method for KdV (Layers 6 and 7). The operator `I` of §10.3 here acts on `ℝ³` and is used in
  Strichartz spaces only.
- The words "wave operator" and "virial identity" have their nonlinear meanings
  (NonlinearSchrodingerEquations §1.3 and §9.1), not the spectral ones of
  SchrodingerOperatorsAndSpectralTypes and RelativisticQuantumFieldTheory.

Not part of this roadmap:
- the profile decompositions in `L²` and the mass-critical scattering theorems that rest on them;
- the defocusing energy-critical Schrödinger equation, and the non-radial focusing one;
- dynamics at and above the threshold energy, soliton resolution, type II blow-up, and the
  nondegeneracy of `W`;
- the cubic equation with data in `Ḣ^{1/2}` outside `H¹`, the focusing cubic equation below `H¹`,
  and the defocusing cubic equation in `H^s` for `s ≤ 5/7`;
- interaction Morawetz estimates in `d ≥ 4`;
- the energy-critical equations in `d ≥ 6`, and on curved spaces or domains.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `SchwartzMap` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean`) with `SchwartzMap.toLp`,
  `MeasureTheory.Lp` (`Mathlib/MeasureTheory/Function/LpSpace/Basic.lean`), and the Fourier
  transform on `L²`, `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean`)
  with the instance `MeasureTheory.Lp.instFourierTransform`. Used in the Conventions and in
  `Suggested.lean`.
- The Laplacian: the class `Laplacian` (`Mathlib/Analysis/Distribution/DerivNotation.lean`),
  with `SchwartzMap.instLaplacian` (`Mathlib/Analysis/Distribution/SchwartzSpace/Deriv.lean`)
  and `InnerProductSpace.instLaplacian` (`Mathlib/Analysis/InnerProductSpace/Laplacian.lean`).
  Used in `Suggested.lean`.
- `Function.IsRadial` (`Mathlib/Analysis/Normed/Group/RadialFunction.lean`), `fderiv`
  (`Mathlib/Analysis/Calculus/FDeriv/Defs.lean`), `ContDiff`
  (`Mathlib/Analysis/Calculus/ContDiff/Defs.lean`), `HasDerivWithinAt`
  (`Mathlib/Analysis/Calculus/Deriv/Basic.lean`), `Module.finrank`
  (`Mathlib/LinearAlgebra/Dimension/Finrank.lean`), `Filter.cocompact`
  (`Mathlib/Topology/Defs/Filter.lean`), `MeasureTheory.lintegral`
  (`Mathlib/MeasureTheory/Integral/Lebesgue/Basic.lean`) and `intervalIntegral`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean`). Used in `Suggested.lean`.
- `Real.Gamma` (`Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`), in the volume of the
  sphere. Used in `Suggested.lean` (`kineticEnergyW_eq`).
- Hadamard's three-lines theorem,
  `Complex.HadamardThreeLines.norm_le_interp_of_mem_verticalClosedStrip'`
  (`Mathlib/Analysis/Complex/Hadamard.lean`). Used in §10.1.
- `MeasureTheory.Measure.addHaar_preimage_linearMap`
  (`Mathlib/MeasureTheory/Measure/Lebesgue/EqHaar.lean`): the measure of the preimage under a
  linear map. Used in §5.6.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`). `Suggested.lean` imports no Tau Ceti module.

- `TauCeti.D1p0` (`Analysis/Sobolev/D1p0/Basic.lean`), the completion of real test functions in
  the gradient norm, with the dense map of test functions `TauCeti.D1p0.denseRange_ofTestFunctionₗ`,
  the inner product `TauCeti.D1p0.inner_def`, and the Sobolev embedding
  `TauCeti.D1p0.sobolevEmbeddingL` with its bound `TauCeti.D1p0.norm_sobolevEmbeddingL_le`. Used in
  §1.1, §1.2, §3.1 and §6.1.
- The chain rule for weak derivatives, `TauCeti.W1p.hasWeakFDerivOn_comp`
  (`Analysis/Sobolev/W1p/ChainRule.lean`), for a `C¹` function with bounded derivative, and the
  local Rellich theorem `TauCeti.W1p.isCompactOperator_valueL_restrictL`
  (`Analysis/Sobolev/W1p/LocalCompactness.lean`). Used in §1.2.
- The bubbles: `TauCeti.Yamabe.bubble` (`Analysis/PDE/Yamabe/Bubble/Basic.lean`) with
  `TauCeti.Yamabe.conformalCoefficient_mul_neg_laplacian_bubble`;
  `TauCeti.Yamabe.integral_bubble_rpow_criticalExponent_eq_roundSphereVolume`
  (`Analysis/PDE/Yamabe/Bubble/SobolevQuotient.lean`) and
  `TauCeti.Yamabe.conformalCoefficient_mul_integral_norm_fderiv_bubble_sq_eq_roundSphereVolume`;
  `TauCeti.Yamabe.memLp_bubble` (`Analysis/PDE/Yamabe/Bubble/Energy.lean`) and
  `TauCeti.Yamabe.memLp_fderiv_bubble`. Used in §6.1.
- `TauCeti.roundSphereVolume` (`Geometry/Euclidean/Volume/Sphere.lean`) with
  `TauCeti.roundSphereVolume_eq_two_mul_pi_rpow_div_Gamma`. Used in §6.1.
- Interior `H²` regularity for a constant principal matrix,
  `TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL`
  (`Analysis/PDE/Regularity/Interior.lean`). Used in §8.6.

At the revision `2fd255d`, Tau Ceti has no Schrödinger or wave group, no dispersive estimate and no
Hardy–Littlewood–Sobolev inequality. Tau Ceti `main` at revision `34bc930` has them, by the
declarations below, which the layers above cite at `34bc930`:

- the Schrödinger group `TauCeti.schrodingerPropagator` (`Analysis/PDE/Schrodinger/Basic.lean`).
  Used in §1.1;
- the dispersive estimate `TauCeti.eLpNorm_schrodingerPropagator_le`
  (`Analysis/PDE/Schrodinger/Dispersive.lean`). Used in §4.2, §5.1 and §10.2;
- the free wave, `TauCeti.waveCosPropagator` (`Analysis/PDE/Wave/Propagator.lean`) and
  `TauCeti.waveSinPropagator`. Used in §1.1;
- the Hardy–Littlewood–Sobolev inequality `TauCeti.exists_eLpNorm_rieszPotential_le`
  (`MeasureTheory/Integral/RieszPotential/Basic.lean`). Used in §1.1, §4.2, §5.1, §10.4 and §11.4.

### From TauCetiRoadmap.NonlinearSchrodingerEquations

- §1.1: the nonlinearity, the mass, the energy and the momentum, with `|P(f)| ≤ ‖f‖₂‖∇f‖₂`,
  consumed in §7.3 and §8.3.
- §1.2: the solutions on `[0, T)`, Duhamel's formula and the gluing of solutions, consumed in §4.1,
  §5.1, §10.1, §11.2 and §11.3.
- §1.3: scattering, with the criterion by the dual Strichartz estimate, consumed in §4.4, §5.1 and
  §10.2.
- §2.1: scaling, translations, phases and time reversal, consumed in §1.3.
- §2.2: the Galilean transformation, consumed in §1.3, §7.3 and §8.3.
- §3.1: the chain rule for the power nonlinearity, consumed in §4.1, §5.1, §10.1 and §10.2.
- §5.1: the maximal `H¹` solution for subcritical powers, with conservation of mass and energy and
  the blow-up alternative, consumed in §5.1, §6.4 and §10.1.
- §5.2: uniqueness among solutions bounded in `H¹`, consumed in §5.1 and §10.1.
- §5.3: continuous dependence in `H¹`, consumed in §5.1.
- §5.4: the energy-critical power with data in `H¹`: the maximal solution, its uniqueness among
  solutions continuous into `H¹`, its blow-up criterion and conservation of energy, consumed in
  §4.1.
- §6.1: the maximal `H^s` solution for subcritical powers, its Strichartz spaces at regularity `s`
  and its blow-up alternative, consumed in §10.4 and §11.4.
- §6.3: continuous dependence in `H^s`, consumed in §10.4 and §11.4.
- §7.1: conservation of momentum, consumed in §7.3 and §8.3.
- §8.1: the energy bound `‖∇u(t)‖₂² ≤ 2E(u₀)` for the defocusing equation, consumed in §10.1.
- §9.1: the virial identity, compared with §8.1.

### From TauCetiRoadmap.SemilinearWaveEquations

- §1.1: energy-class solutions, consumed in §5.3.
- §1.2: the local energy identity and finite speed of propagation for `C²` solutions, consumed in
  §5.5.
- §1.3: the scattering profiles (`waveProfile`) and scattering in `Ḣ¹ × L²`, consumed in §5.4.
- §2.2: the local theory at the energy-critical power with data in `H¹ × L²`, with uniqueness among
  energy-class solutions and the blow-up criterion in `L^{2(d+1)/(d−2)}`, consumed in §5.3.
- §3.1: conservation of energy, consumed in §5.5.

### From TauCetiRoadmap.SolitaryWavesAndBlowUp

- §1.1: Strauss's lemma, consumed in §9.1 and §9.3.
- §2.1: standing waves, their boosts and the exponential decay of bound states, consumed in §9.4.
- §2.2: the Pohozaev identities, consumed in §6.4.
- §4.5: the ground state, unique among positive radial solutions that tend to `0`
  (`TauCetiRoadmap.SolitaryWavesAndBlowUp.existsUnique_isPositiveRadialSolution`), and the sharp
  Gagliardo–Nirenberg inequality
  (`TauCetiRoadmap.SolitaryWavesAndBlowUp.potentialEnergy_le_gagliardoNirenbergConst_mul`),
  consumed in §6.4.
- §7.1: the two invariant regions below the action of the ground state, consumed in §6.4 and §9.3.

### From TauCetiRoadmap.DispersiveHarmonicAnalysis

- §1.1: the Riesz derivatives `D^s` and the Bessel derivatives `J^s`, consumed in the Conventions,
  §4.2, §10.1, §10.3 and §10.4.
- §1.2: the Littlewood–Paley characterizations, consumed in §2.1, §4.2 and §10.3.
- §2.2: the Coifman–Meyer theorem, consumed in §10.3.
- §3.1: the Kato–Ponce inequality, consumed in §4.2 and §10.4; §10.3 follows its proof.
- §4.1: the fractional chain rule for `C¹` functions, consumed in §4.2.
- §4.3: the fractional chain rule for power nonlinearities, consumed in §4.2.
- §9.1: the bilinear estimate for free solutions with separated frequencies, consumed in §11.2.

### From TauCetiRoadmap.PDE

- §1.2 (A2): `W^{2,2}_0` as the closure of `C_c^∞`, and mollification, consumed in §8.7.
- §1.4 (A4): the Sobolev embeddings, consumed in §3.2, §4.1, §5.1, §5.6, §8.6, §10.2, §10.3,
  §10.4, §11.1 and §11.2.
- §2.1 (B8): the maximal theorem, consumed in §4.2 and §10.3.
- §2.3 (B10): the Riesz transforms and the Mihlin–Hörmander theorem, consumed in §4.2, §10.3,
  §11.1 and §11.2.
- §5.1 (E20): interior `H²` regularity, consumed in §8.6.
- §5.4 (E23): the inhomogeneous local estimate for `−div(a∇u) = f` with `f ∈ L^q`, `q > n/2`,
  consumed in §8.6.
- §7.1 (X0.1): the Littlewood–Paley blocks, Bernstein's inequalities and the square function,
  consumed in §2.1, §4.2, §10.3, §11.1, §11.2 and §11.3.
- §7.2 (X0.2): Besov spaces, consumed in §2.1, §10.4 and §11.4.
- §7.3 (X0.3): Bony's paraproduct decomposition, consumed in §10.3.
- §8.1 (X1.1): the Schrödinger group and its dispersive estimate, through Tau Ceti, consumed in §1.1
  and §1.4.
- §8.2 (X1.2): the Schrödinger Strichartz estimates, consumed in §3.1, §3.2, §4.1, §4.4, §5.1,
  §10.1, §10.2, §10.3, §10.4, §11.2 and §11.3.
- §8.3 (X1.3): the wave Strichartz estimates, consumed in §1.1, §1.4, §3.3 and §5.3.

### From TauCetiRoadmap.Yamabe

- §2.1 (Y2.1): the sharp Sobolev inequality for real functions
  (`TauCetiRoadmap.Yamabe.sphereYamabeConstant_mul_le`), consumed in §6.1.

## References

Page numbers of arXiv versions are those of the version named.

- H. Bahouri, P. Gérard, *High frequency approximation of solutions to critical nonlinear wave
  equations*, Amer. J. Math. 121 (1999), 131–175: (1.18) (p. 134) and Lemma 4.1 (p. 161) (§1.4);
  Lemma 3.5 (p. 148) (§2.1); Main Theorem ((1.23)–(1.25), pp. 135–136), (1.6) and Remark III.5
  (p. 159) (§2.3, §3.3).
- A. Bulut, *Maximizers for the Strichartz inequalities for the wave equation*, Differential
  Integral Equations 23 (2010), 1035–1072, numbering and pages of arXiv:0905.1678v2: (1.4) (p. 2),
  Lemma 3.6 (p. 7), Lemma 3.7 (pp. 7–8) and Lemma 3.11 (pp. 20–23) (§1.4); Lemma 3.1 ((3.2), p. 6)
  and Appendix A (pp. 26–27), with (5.2) (p. 27) (§2.1); Theorem 1.1 ((1.4)–(1.9), pp. 2–3)
  (§2.3, §3.3); Corollary 3.10 (pp. 19–20) (§3.3).
- J. Colliander, M. Keel, G. Staffilani, H. Takaoka, T. Tao, *Global existence and scattering for
  rough solutions of a nonlinear Schrödinger equation on ℝ³*, Comm. Pure Appl. Math. 57 (2004),
  987–1014, numbering and pages of arXiv:math/0301260v2: Proposition 2.1 (p. 5), Corollary 2.1
  (p. 6), Lemma 2.1 (p. 7), Proposition 2.2 with its proof (pp. 8–9) and Corollary 2.3 (p. 9)
  (§10.1); p. 3 (§10.2); (3.1)–(3.6) (p. 10), (3.7) and Lemma 3.1 with its proof (pp. 11–12) and
  footnote 11 (p. 11), (3.17)–(3.23) (pp. 12–13), (3.24)–(3.31) (pp. 13–16) with footnote 12
  (p. 14), and Lemma 3.2 with its proof (pp. 16–17) (§10.3); Theorem 1.1 (p. 2), the remark after
  Proposition 3.1 (p. 10), Proposition 4.1 with its proof ((4.1)–(4.16), pp. 17–19),
  (4.17)–(4.22) (pp. 19–20) and (4.23)–(4.32) (p. 21) (§10.4).
- B. Dodson, *Global well-posedness and scattering for the defocusing, cubic nonlinear
  Schrödinger equation when n = 3 via a linear-nonlinear decomposition*, Discrete Contin. Dyn.
  Syst. 33 (2013), 1905–1926, numbering and pages of arXiv:0910.2260v2: (2.5) (p. 4), Theorem 4.1
  and the Remark after it (p. 8), (4.7) with Cases 1–4 (pp. 9–12), Lemma 4.2 with (4.10)–(4.14)
  (pp. 12–13) and (4.15) with the cases after it (pp. 13–17) (§11.1); Lemma 2.1 ((2.20)–(2.22),
  p. 6), Lemma 5.1 ((5.1)–(5.2), pp. 17–18), Theorem 5.2 with its proof ((5.3)–(5.11),
  pp. 18–20), (6.9) (p. 22) and (6.17) (p. 24) (§11.2); (4.2) (p. 8) and the proof of Theorem 6.1,
  (6.7)–(6.10) (pp. 22–23) (§11.3); Theorem 1.2 (pp. 2–3) and Theorem 6.1 with its proof
  ((6.1)–(6.21), pp. 21–24) (§11.4).
- B. Dodson, J. Murphy, *A new proof of scattering below the ground state for the 3D radial
  focusing cubic NLS*, Proc. Amer. Math. Soc. 145 (2017), 4859–4867, numbering and pages of
  arXiv:1611.04195v1: Theorem 1.1 (p. 2) (§9.3); p. 1 (§9.4).
- B. Dodson, J. Murphy, *A new proof of scattering below the ground state for the non-radial
  focusing NLS*, Math. Res. Lett. 25 (2018), 1805–1825, numbering and pages of arXiv:1712.09962v1:
  Theorem 1.1 (p. 2) (§9.3).
- T. Duyckaerts, J. Holmer, S. Roudenko, *Scattering for the non-radial 3D cubic nonlinear
  Schrödinger equation*, Math. Res. Lett. 15 (2008), 1233–1250, numbering and pages of
  arXiv:0710.3630v2: (2.1) (p. 4) and Lemma 2.3 (pp. 6–8) (§1.4, §3.2); Appendix A, Lemmas A.1–A.3
  (pp. 17–19) (§1.5, §7.3); Corollary 3.3 (pp. 9–10) (§1.5, §7.3); Lemma 2.1 ((2.1)–(2.3),
  pp. 4–6) (§2.1, §2.3, §3.2); Proposition 2.2 (pp. 8 and 16) (§5.1); Lemma 6.2 (p. 14) (§6.4);
  Proposition 3.1 (p. 9) (§7.1); Propositions 3.1–3.2 (p. 9) (§7.3); (6.5)–(6.7) (p. 15) (§8.1);
  §5 with (5.1) and Lemma 5.1 (pp. 11–13), and §6 with Theorem 6.1, Lemma 6.2 and the proof
  (pp. 14–16) (§8.3); Theorem 1.1 (p. 2) (§9.3).
- P. Gérard, *Description du défaut de compacité de l'injection de Sobolev*, ESAIM Control Optim.
  Calc. Var. 3 (1998), 213–233: Proposition 3.1 ((3.2), p. 224) (§2.1); Theorem 1.1 ((1.4)–(1.6),
  p. 214) (§2.2); Theorem 2.9 (p. 222) (§2.3).
- P. Gérard, Y. Meyer, F. Oru, *Inégalités de Sobolev précisées*, Séminaire Équations aux dérivées
  partielles 1996–1997, exposé IV: Théorème 1 ((1.2), p. IV-1) and Théorème 2 ((4.1), p. IV-6, proof
  p. IV-7) (§2.1).
- J. Holmer, S. Roudenko, *A sharp condition for scattering of the radial 3D cubic nonlinear
  Schrödinger equation*, Comm. Math. Phys. 282 (2008), 435–467, numbering and pages of
  arXiv:math/0703235v2: Lemma 5.6 (p. 29) (§1.5, §8.3); Lemma 5.2 ((5.1)–(5.3), pp. 17–21)
  (§2.1, §2.3, §3.2); (2.2) (p. 7) and Proposition 4.6 (p. 16) (§5.1); Proposition 2.3
  (pp. 8–10) (§5.2); (3.1)–(3.4) (pp. 10–11), footnote 1 (p. 2), Theorem 4.2 (pp. 11–14),
  Lemma 4.4 (pp. 14–15) and Lemma 4.5 (p. 15) (§6.4); Proposition 5.4, case 1 (pp. 24–26) (§7.1);
  Definition 5.1 (p. 16) and `(ME)_c` (p. 17) (§7.3); Lemma 4.1 (p. 11) (§8.1); Theorem 6.1
  (p. 29, proof pp. 30–31) (§8.3); Theorem 4.2 (pp. 13–14) (§9.1); Theorem 1.1 (p. 3), Theorem 4.2
  (pp. 11–14) and (3.5) (p. 11) (§9.3); p. 2 (§9.4).
- C. E. Kenig, *Lectures on the energy critical nonlinear wave equation*, CBMS Regional Conference
  Series in Mathematics 122, Amer. Math. Soc., 2015: Remark 3.1 (p. 31) (§1.5); Theorem 2.16 and
  Corollary 2.17 (p. 22) (§3.3); Theorem 1.4 and Remarks 1.5–1.10 (pp. 2–4), (1.17) (p. 9),
  Claims 1.19–1.20 and Lemma 1.21 (pp. 10–12) (§5.3); Theorem 1.12 (p. 5, proof pp. 5–8) and
  Claim 1.19 (p. 10) (§5.4); Remark 1.15, Lemma 1.16 and Remark 1.18 (pp. 8–9) (§5.5); Lemma 1.23
  (p. 12) and Remark 1.24 (p. 13) (§5.6); Lemma 2.8, Corollary 2.9, Lemma 2.10 and Corollaries
  2.11–2.12 (pp. 19–20) (§6.3); proofs of Propositions 2.14–2.15 (pp. 23–29) (§7.1); the
  constructions for `d = 3` (§7.4); Lemma 3.10 (p. 36) (§8.1); Theorem 3.9 (p. 36), Lemmas
  3.10–3.12 (pp. 36–37), Lemma 3.13 (p. 38) and Proposition 3.14 (p. 39) (§8.4); Lemma 3.16,
  Corollary 3.17 and Lemma 3.18 (p. 41) and Corollary 3.19 (p. 42) (§8.5); Theorem 3.21 (p. 43)
  (§8.8); Theorem 2.6 (p. 18) (§9.2); p. 18 (§9.4).
- C. E. Kenig, F. Merle, *Global well-posedness, scattering and blow-up for the energy-critical,
  focusing, non-linear Schrödinger equation in the radial case*, Invent. Math. 166 (2006),
  645–675, numbering and pages of arXiv:math/0610266v1: Remark 5.4 (pp. 17–18) and (5.10) (p. 20)
  (§1.5); Lemma 4.3 ((4.4)–(4.7), p. 11) and Remark 4.8 (p. 11) (§3.1); Lemma 2.1 and Remark 2.4
  (pp. 2–3), Lemma 2.2 and Remark 2.3 (p. 3), Theorem 2.5 (pp. 3–4), Remarks 2.6–2.9 (pp. 4–5),
  Definition 2.10 (p. 5), Lemma 2.11 (pp. 5–6), Remark 2.17 (p. 8) and the proof of
  Corollary 5.14 (p. 23) (§4.1); Theorem 2.14 (pp. 6–7) (§4.3, §5.4); Definition 2.12 and
  Remark 2.13 (p. 6) and Remark 2.15 (p. 7) (§4.4); (3.1)–(3.3) and p. 8 (§6.1); Lemma 3.4
  (pp. 8–9), Corollary 3.8, Theorem 3.9 and Corollary 3.13 (pp. 9–10) and Remark 3.14 (p. 10)
  (§6.2); Lemma 4.9 (p. 12) with the cases (4.10) and (4.11) of its proof (pp. 15–17) (§7.1);
  `(SC)` and `E_C` (p. 10), Propositions 4.1–4.2 (pp. 10–11), their proofs (pp. 12–14),
  Remark 4.23 (p. 17) and Corollary 5.14 (pp. 22–23) (§7.2); Lemma 5.6 (pp. 18–19) (§8.1);
  Theorem 5.1, Proposition 5.3 and Remark 5.4 (pp. 17–18), Lemma 5.5 (p. 18) and the proof of
  Proposition 5.3 (pp. 19–20) (§8.2); Theorem 1.1 (p. 2), Corollary 5.14 and its proof
  (pp. 22–23), Remark 3.14 (p. 10) and Remark 5.15 (p. 23) (§9.1); Remark 5.15 (p. 23) (§9.4).
- C. E. Kenig, F. Merle, *Global well-posedness, scattering and blow-up for the energy-critical
  focusing non-linear wave equation*, Acta Math. 201 (2008), 147–212, numbering and pages of
  arXiv:math/0610801v1: Lemma 6.1 ii) (pp. 46–47) (§1.2); Lemma 4.6 (p. 20), Remark 5.2 (p. 39),
  (4.10) (p. 28) and (5.3) (p. 40) (§1.5); Lemma 4.3 ((4.1)–(4.4), pp. 19–20) and Remark 4.4
  (p. 20) (§3.3); Lemma 2.1 (p. 4), Theorem 2.7 (pp. 6–8), Remarks 2.8 (p. 8) and 2.10–2.11
  (p. 9), Definition 2.13 (p. 10) and Lemma 2.15 (p. 11) (§5.3); Remark 2.14 (pp. 10–11),
  Definition 2.18 and Remark 2.19 (p. 12), Theorem 2.20 (pp. 12–13), Remarks 2.21 (pp. 13–14) and
  2.22 (p. 14) (§5.4); Remark 2.9 (p. 8), Remark 2.12 (pp. 9–10), Remark 2.16 with (2.2)–(2.3)
  (p. 11) and Lemma 2.17 (p. 12) (§5.5); Lemma 2.2 (pp. 4–5), Remark 2.3 (p. 5), (4.5) (p. 23)
  and the proof of Proposition 4.10 (pp. 23–24) (§5.6); (3.3) (p. 15) (§6.1); Lemma 3.1 and
  Corollaries 3.2 and 3.3 (p. 15), Remark 3.4, Theorem 3.5 and Corollary 3.6 (p. 16), and the
  proof of Theorem 3.7 (pp. 17–18) (§6.3); Propositions 4.1–4.2 (pp. 18–19) (§7.1); `(SC)` and
  `E_C` (p. 18), Propositions 4.1–4.2 (pp. 18–19), Corollary 4.5 (p. 20), Lemma 4.6 (p. 20),
  Lemmas 4.7 (p. 21) and 4.8 (pp. 21–22), Remark 4.9 (p. 22), Propositions 4.10 (pp. 23–28) and
  4.11 (pp. 28–39), and pp. 59–61 (§7.4); Lemma 5.3 (p. 40) and Lemma 5.4 (p. 41) (§8.1);
  Theorem 5.1 and Remark 5.2 (p. 39), (5.1)–(5.3) (p. 40), Lemma 5.4 (p. 41), Lemma 5.5
  (pp. 41–42), pp. 43 and (5.4)–(5.5) (p. 43), Lemma 5.6 (pp. 43–45) and Proposition 5.7 (p. 45)
  (§8.4); §6 and Lemma 6.1 (§8.5); p. 56 (§8.6); pp. 56 and 58 and Remark 6.13 (p. 58) (§8.7);
  Proposition 6.12 (p. 55, proof pp. 55–58), Remarks 6.13–6.14 (p. 58), (6.14)–(6.20)
  (pp. 56–58) and the end of the proof of Theorem 5.1 (p. 58) (§8.8); Theorem 1.1 (p. 2),
  Theorem 7.1 (pp. 58–59), Remark 7.2 (p. 59), the proofs of i) (pp. 59–61) and ii) (pp. 61–63),
  Theorem 3.7 (pp. 17–18), Lemma 2.17 and Corollary 7.3 (p. 63) (§9.2); p. 2 (§9.4).
- S. Keraani, *On the defect of compactness for the Strichartz estimates of the Schrödinger
  equations*, J. Differential Equations 175 (2001), 353–392: Definition 1.5 (p. 356), Lemma 2.7
  (pp. 372–374), (2.92) and (2.93) (§1.4); Theorem 1.6 (pp. 356–357) and (2.18)–(2.20) (p. 363)
  (§2.3); (2.21)–(2.22) (p. 363) (§3.1); Corollary 1.14 (§7.2).
- R. Killip, M. Visan, *Nonlinear Schrödinger equations at critical regularity*, in *Evolution
  equations*, Clay Math. Proc. 17 (2013), 325–437, numbering and pages of the authors' copy,
  numbered 1–113: (4.13)–(4.15) (p. 35) and (4.64)–(4.65) (p. 51) (§1.4); Proposition 4.8
  ((4.16), pp. 36–37) (§2.1); Proposition 4.9 ((4.17)–(4.21), pp. 37–38) and Theorem 4.7
  ((4.10)–(4.15), p. 35, proved on p. 39) (§2.2); Theorem 4.27 ((4.61)–(4.65), pp. 50–51) and
  Theorem 4.20 (p. 44) (§2.3, §3.1); Definition 3.1 and (3.4) (p. 16) (§3.3); Theorem 3.4
  (p. 17), Corollary 3.5 (pp. 19–20) and Corollary 3.9 (p. 25) (§4.1); (3.46) (p. 25),
  Lemma 3.10 (p. 25), Lemma 3.11 (pp. 25–26), Lemma 3.12 (pp. 26–27), (3.48) and (3.52) (p. 27)
  (§4.2); Theorem 3.8 (p. 24) and p. 28 (§4.3); Theorem 4.4 (p. 33) (§6.1); Corollary 4.5 (p. 33)
  (§6.2); Lemmas 5.7–5.9 (pp. 60–61) and Corollary 4.15 (p. 42) (§7.1); §5.2 (pp. 58–59),
  Proposition 5.6 (p. 59) and Theorem 5.12 (p. 64) (§7.2); Theorem 6.7 (p. 82, proof pp. 82–83)
  and Corollary 5.19 (p. 68) (§8.2); Proposition 7.8 and the Exercise after it (p. 97) (§10.1);
  p. 98 (§10.2).
- J. Le Rousseau, G. Lebeau, *On Carleman estimates for elliptic and parabolic operators.
  Applications to unique continuation and control of parabolic equations*, ESAIM Control Optim.
  Calc. Var. 18 (2012), 712–747: Assumption 3.1 and Lemma 3.3 (p. 718), Theorem 3.5 and Remark 3.6
  (p. 719), §3.1 (p. 721), §4 (p. 721), Proposition 4.1 (p. 722) and Theorem 4.2 (pp. 722–723)
  (§8.7).
- H. A. Levine, *Instability and nonexistence of global solutions to nonlinear wave equations of the
  form Pu_tt = −Au + F(u)*, Trans. Amer. Math. Soc. 192 (1974), 1–21: Theorem I (pp. 4–5) (§9.2).
- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, Amer. Math. Soc., 2006: (3.42) (p. 158) and footnote 33 (p. 156)
  (§10.1); Propositions 3.28, 3.30 and 3.31 (pp. 164–167) and the remark after them (pp. 167–168)
  (§10.2).
- T. Tao, M. Visan, *Stability of energy-critical nonlinear Schrödinger equations in high
  dimensions*, Electron. J. Differential Equations 2005, no. 118, numbering and pages of
  arXiv:math/0507005v2: Theorems 1.3 (p. 6) and 1.4 (p. 8) (§4.3).
- T. Tao, M. Visan, X. Zhang, *The nonlinear Schrödinger equation with combined power-type
  nonlinearities*, Comm. Partial Differential Equations 32 (2007), 1281–1343, numbering and pages
  of arXiv:math/0511070v1: Propositions 5.1 and 5.2 (p. 23), Lemma 5.3 (p. 24) and Proposition 5.5
  (p. 26) (§10.1); §5.3 (pp. 31–32), Lemma 2.7 (p. 11) and §5.8 (pp. 47–48) (§10.2).
- N. S. Trudinger, *Remarks concerning the conformal deformation of Riemannian structures on
  compact manifolds*, Ann. Scuola Norm. Sup. Pisa (3) 22 (1968), 265–274: Theorem 3 (p. 271), its
  proof (pp. 272–273) and the Lemma of p. 268 (§8.6).
