# Roadmap: harmonic analysis for dispersive equations

**Summary.** Build the harmonic analysis that the Cauchy theory of nonlinear dispersive equations
runs on, on top of the Littlewood–Paley, Calderón–Zygmund and Strichartz layers of the PDE
roadmap: fractional differentiation in `Lᵖ`, bilinear Fourier multipliers, the fractional Leibniz
and chain rules, oscillatory integrals and stationary phase in several variables, Fourier
restriction for the sphere and for curved hypersurfaces, local smoothing and maximal estimates
for dispersive groups, and the bilinear refinement of the Strichartz estimate.
Throughout, `E` is a Euclidean space of dimension `d ≥ 1`, `J^s` and `D^s` are the Bessel and
Riesz derivatives of order `s`, and every estimate is an a priori bound for Schwartz functions
whose constant does not depend on the functions; in the oscillatory integrals of Layer 10 the
phase, the amplitude and the hypersurface are fixed, and the constants depend on them.

The headline theorems are these.

- **The Kato–Ponce inequality.** For `1/2 < r < ∞` and `1 < p₁, q₁, p₂, q₂ ≤ ∞` with
  `1/r = 1/p₁ + 1/q₁ = 1/p₂ + 1/q₂`, and `s > max(0, d/r − d)` or `s` a positive even integer,
  `‖J^s(fg)‖_r ≤ C(‖J^s f‖_{p₁}‖g‖_{q₁} + ‖f‖_{p₂}‖J^s g‖_{q₂})`, and the same with `D^s`. It
  rests on the **Coifman–Meyer theorem**: a symbol `m(ξ, η)` smooth away from the origin with
  `|∂^α m| ≤ A(|ξ| + |η|)^{−|α|}` defines a bilinear operator bounded from `Lᵖ × L^q` to `L^r`
  whenever `1 < p, q ≤ ∞`, `1/r = 1/p + 1/q` and `r < ∞`.
- **The Stein–Tomas theorem.** For `d ≥ 2` and `1 ≤ p ≤ 2(d + 1)/(d + 3)`, the Fourier transform
  of `f ∈ Lᵖ` restricts to the unit sphere, and to every compact piece of a hypersurface with
  nonvanishing Gaussian curvature, with `‖f̂‖_{L²(σ)} ≤ C‖f‖_p` for the surface measure `σ` of the
  sphere or of the piece. More generally, a finite measure with `μ(B(x, ρ)) ≤ Aρ^a` and
  `|μ̂(ξ)| ≤ B|ξ|^{−β/2}`, `0 < β ≤ a < d`, admits the same bound for
  `p ≤ (4d − 4a + 2β)/(4d − 4a + β)`.
- **Stationary phase and curved hypersurfaces.** If `x₀` is a nondegenerate critical point of a
  real phase `φ` and the only one on the support of `a`, then
  `∫ e^{itφ}a = e^{itφ(x₀)}(2π/t)^{d/2}|det D²φ(x₀)|^{−1/2}e^{iπ sgn D²φ(x₀)/4}a(x₀) + O(t^{−d/2−1})`
  as `t → ∞`. A smooth measure on a compact piece of a hypersurface with nonvanishing Gaussian
  curvature has `|μ̂(ξ)| ≤ C(1 + |ξ|)^{−(d−1)/2}`, and with at least `k` nonvanishing principal
  curvatures `|μ̂(ξ)| ≤ C(1 + |ξ|)^{−k/2}`.
- **Smoothing and maximal estimates.** The Schrödinger group gains half a derivative locally,
  `∫_ℝ ∫_{B(x₀, R)} |D^{1/2} e^{itΔ} f|² ≤ C R ‖f‖₂²`. The Airy group satisfies Kato's identity
  `∫_ℝ |∂ₓ e^{−t∂ₓ³} f(x)|² dt = ‖f‖₂²/3` at every `x`, and the Kenig–Ponce–Vega maximal
  estimate `‖sup_t |e^{−t∂ₓ³} f|‖_{L⁴(ℝ)} ≤ C‖D^{1/4} f‖₂`.
- **The bilinear refinement of Strichartz.** If `f̂` vanishes outside `|ξ| ≤ M` and `ĝ` inside
  `|ξ| < N`, with `M ≤ N` (and `4M ≤ N` when `d = 1`), then
  `‖e^{itΔ}f · e^{itΔ}g‖_{L²(ℝ × E)} ≤ C(M^{d−1}/N)^{1/2}‖f‖₂‖g‖₂`.

The roadmap rests on **PDE**, whose maximal function, interpolation, Calderón–Zygmund and
Mihlin–Hörmander theory, dyadic blocks, and Schrödinger propagator with its Strichartz estimates
it uses throughout; on **AsymptoticExpansions** and **SpecialFunctionsHigherSpheres**, from which
the Fourier decay of the sphere follows; on Tau Ceti's Morse lemma and non-stationary phase, from
which stationary phase in several variables and the decay of curved hypersurfaces follow; and on
**ClassicalApproximationSpaces** for multipliers of spectrally localized functions. Its Leibniz
rules extend to `Lᵖ` the `L²` estimates on `Hˢ` of **IncompressibleFluids**. It feeds the Cauchy
theory of nonlinear Schrödinger, wave and Korteweg–de Vries equations.

Layer 1 sets up the Riesz and Bessel derivatives and their square functions; Layer 2 proves the
Coifman–Meyer theorem; Layers 3 and 4 the fractional Leibniz and chain rules; Layer 5 the
oscillatory integrals; Layer 6 Fourier restriction; Layer 7 local smoothing; Layer 8 the
estimates of dispersive groups on the line; Layer 9 the bilinear refinement of Strichartz; and
Layer 10 stationary phase in several variables, the Fourier decay of curved hypersurfaces and the
Stein–Tomas theorem for them.

## Conventions

- **Space and functions.** `E` is a finite-dimensional real inner product space of dimension
  `d ≥ 1` with Mathlib's Lebesgue measure `volume`; Layer 8 works on `E = ℝ`. Functions are
  complex valued. Every estimate is stated for complex Schwartz functions `𝓢(E, ℂ)` with a
  constant depending only on the parameters it names (the dimension, the orders, the exponents
  and the symbol constants), quantified before the functions. Where every norm in an estimate is
  an `Lᵖ` or `H^{s,p}` norm with `p < ∞`, in which Schwartz functions are dense, its extension by
  density is part of its API; estimates with an `L^∞` factor, and pointwise identities, stay
  statements about Schwartz functions.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, unitary on `L²`, with
  inverse `𝓕⁻`; `f̂ = 𝓕f`. So `∂_j` has symbol `2πiξ_j` and `Δ` has symbol `−4π²|ξ|²`. The Fourier
  transform of a finite Borel measure is `μ̂(ξ) = ∫ e^{−2πi⟨x, ξ⟩} dμ(x)`.
- **Derivatives.** The Bessel derivative `J^s` is Mathlib's `TemperedDistribution.besselPotential`,
  the Fourier multiplier with symbol `⟨ξ⟩^s = (1 + |ξ|²)^{s/2}`; so `J² = 1 − (2π)^{−2}Δ`, not
  `1 − Δ`. `H^{s,p}` is Mathlib's `TemperedDistribution.MemSobolev s p`, normed by `‖J^s f‖_p`.
  The Riesz derivative `D^s` has symbol `(2π|ξ|)^s`; so `D² = −Δ`, `‖D¹f‖₂ = ‖∇f‖₂`, and in
  `d = 1`, `D¹ = H∂ₓ` with `H` the Hilbert transform. The literature's `|∇|^s` is `D^s`, and its
  `(1 − Δ)^{s/2}` is conjugate to `J^s` by the dilation `x ↦ 2πx`, which changes constants only.
- **Dyadic blocks.** `N` ranges over `2^ℤ`. With the cut-off `χ` of PDE §7.1 (radial, `χ = 1` on
  `|ξ| ≤ 1`, `χ = 0` on `|ξ| ≥ 2`, nonincreasing in `|ξ|`), `P_{≤N}` is the Fourier multiplier
  `χ(ξ/N)` and `P_N = P_{≤N} − P_{≤N/2}` has symbol `χ(ξ/N) − χ(2ξ/N)`, supported in
  `N/2 ≤ |ξ| ≤ 2N`. Then `P_{≤1} + Σ_{N≥2} P_N = 1` on tempered distributions, and
  `Σ_N P_N f = f` for Schwartz `f` with `f̂` vanishing near `0`. The symbol of `P_N` is
  `ψ(2ξ/N)` with PDE §7.1's annular function `ψ(ξ) = χ(ξ/2) − χ(ξ)`, so PDE §7.1's Bernstein and
  square-function estimates apply to these blocks. `P_{≥N} = 1 − P_{≤N/2}`.
- **Exponents.** Exponents lie in `(0, ∞]` with `1/∞ = 0`; for `r < 1`, `‖·‖_r` is Mathlib's
  `eLpNorm`, a quasi-norm. `1/r = 1/p + 1/q` is the Hölder relation.
- **Dispersive groups.** `e^{itΔ}` is the Fourier multiplier `e^{−4π²it|ξ|²}`, PDE §8.1's
  Schrödinger propagator. For a real phase `φ` on `ℝ`, `U_φ(t)` is the Fourier multiplier with
  symbol `e^{itφ(2πξ)}` on `L²(ℝ)`; `φ(ζ) = ζ³` gives the Airy group `e^{−t∂ₓ³}` (symbol
  `e^{it(2πξ)³}`), which solves `∂_t u + ∂ₓ³u = 0`, and `φ(ζ) = −ζ²` gives `e^{it∂ₓ²}`.
- **Surface measure.** `σ` is Mathlib's `MeasureTheory.Measure.toSphere` of Lebesgue measure,
  the surface measure on the unit sphere `S^{d−1}`, of total mass `|S^{d−1}| = d|B₁|`;
  `σ₁ = σ/|S^{d−1}|` is SpecialFunctionsHigherSpheres' normalized `sphereMeasure`.
- **Stationary phase.** For a real phase `φ`, a complex amplitude `a` and `t > 0`, the oscillatory
  integral is `∫ e^{itφ(x)}a(x) dx`. A critical point `x₀` of `φ` (`Dφ(x₀) = 0`) is nondegenerate
  when its Hessian `H = D²φ(x₀)`, Mathlib's `fderiv ℝ (fderiv ℝ φ) x₀`, is invertible (Tau Ceti's
  `TauCeti.IsNondegenerateCriticalPoint`). `det H` is the determinant of the matrix of `H` in an
  orthonormal basis, `ind H` its Morse index (Tau Ceti's `TauCeti.morseIndex`, the number of
  negative eigenvalues) and `sgn H = n − 2 ind H` its signature, `n` the dimension of the space `H`
  acts on; for a self-adjoint invertible map `Q` of `E`, `det Q`, `ind Q` and `sgn Q` are those of
  the form `(x, y) ↦ ⟨Qx, y⟩`.
- **Graph pieces.** A graph piece of a hypersurface is the map `Γ(y) = Ly + g(y)e` on a real
  inner product space `F` of dimension `d − 1`, with `L : F → E` a linear isometry, `e` a unit
  vector orthogonal to its range and `g : F → ℝ` smooth. For `ψ` smooth with compact support on
  `F`, `μ_ψ` is the image of `ψ(y) dy` under `Γ`, so `μ̂_ψ(ξ) = ∫ e^{−2πi⟨Γ(y), ξ⟩}ψ(y) dy`. Read
  through the isometry `(z, s) ↦ Lz + se`, PDE §1.6's graph surface measure carries
  `√(1 + |∇g|²) dy` to the surface measure `σ_S` of `S = Γ(F)`, so `ψ̃ dσ_S = μ_ψ` for
  `ψ = (ψ̃ ∘ Γ)√(1 + |∇g|²)`; by the implicit function theorem and a partition of unity, every
  smooth compactly supported `ψ̃ dσ_S` on a smooth hypersurface is a finite sum of such measures.
  With the unit normal `ν = (e − L∇g)/(1 + |∇g|²)^{1/2}`, the principal curvatures of `S` at
  `Γ(y)` are the eigenvalues of Tau Ceti's shape operator `TauCeti.shapeOperator Γ y ν(y)`, and
  the Gaussian curvature `K(Γ(y))` is its determinant (§10.3).
- **Vocabulary.** In the PDE roadmap and in Tau Ceti, "bilinear Strichartz estimate" names the
  two-time pairing bound of the time-pairing argument. The estimate of Layer 9 for the product of
  two solutions with separated frequencies is called the **bilinear refinement** of the Strichartz
  estimate.
- **Constants.** `A ≲ B` means `A ≤ CB` with `C` as above, and `A ≈ B` means `A ≲ B ≲ A`. In
  §10.2–§10.3 the phase, the amplitude and the graph piece are fixed data, and the constants
  depend on them.

## Layer 1: fractional derivatives on Lᵖ

### 1.1 Riesz and Bessel derivatives

For a complex Schwartz function `f` define the Riesz derivative
`D^s f = 𝓕⁻((2π|ξ|)^s f̂)`, an absolutely convergent inverse Fourier integral for `s > −d`
(`rieszDeriv`), and the Bessel derivative `J^s f`, Mathlib's Bessel potential restricted to
Schwartz functions (`besselDeriv`). On `L²`, `D^s` is the Fourier multiplier `(2π|ξ|)^s` on the
domain `{h ∈ L² : (2π|ξ|)^s ĥ ∈ L²}`; for integrable `h`, `IsRieszDerivOf s h w` says that
`w ∈ L²` is `D^s h`, that is `ŵ = (2π|ξ|)^s ĥ` almost everywhere. Prove:

- `D^s D^t = D^{s+t}` and `J^s J^t = J^{s+t}` wherever both sides are defined, `D⁰ = J⁰ = 1`,
  `D² = −Δ`, and `J² = 1 − (2π)^{−2}Δ`, which is Tau Ceti's
  `TemperedDistribution.besselPotential_two_eq_sub_laplacian`.
- `D^s` and `J^s` commute with translations, rotations and every Fourier multiplier, and
  `D^s(f(λ·)) = λ^s (D^s f)(λ·)` for `λ > 0`.
- Plancherel: `‖D^s f‖₂ = ‖(2π|ξ|)^s f̂‖₂` and `‖J^s f‖₂ = ‖⟨ξ⟩^s f̂‖₂`.
- For integrable `h ∈ H^{s,2}` with `s ≥ 0`, `D^s h` exists in `L²`, and `‖D^s h‖₂ ≤ (2π)^s‖J^s h‖₂`
  for `s ≥ 0`, since `(2π|ξ|)^s ≤ (2π)^s⟨ξ⟩^s`.
- **Decay.** For Schwartz `f` and `s > 0` not an even integer, `D^s f` is smooth with
  `|D^s f(x)| ≤ C_f (1 + |x|)^{−d−s}`, and if `f ≥ 0` and `f ≠ 0` then `|D^s f(x)| ≥ c_f|x|^{−d−s}`
  for `|x|` large (Grafakos–Oh, §3, Lemma 1); for such `f`, `D^s f ∈ L^r` exactly when
  `r > d/(d + s)`. For `s` a positive even integer `D^s = (−Δ)^{s/2}` is a differential operator
  and maps `𝓢` to itself.

**Checks.**

- The Gaussian `f(x) = e^{−πx²}` on `ℝ` has `f̂ = f` and
  `‖D¹f‖₂² = ∫ (2πξ)² e^{−2πξ²} dξ = π/√2 = ‖f′‖₂²`. The symbol `|ξ|` without `2π` would give
  `‖D¹f‖₂² = 1/(4√2 π)`, so the normalization `D¹ = |∇|` is pinned.
- On the plane wave `e(x) = e^{2πi⟨x, ξ₀⟩}`, `J²e = (1 + |ξ₀|²)e`, whereas `(1 − Δ)e = (1 + 4π²|ξ₀|²)e`:
  Mathlib's Bessel derivative is not `(1 − Δ)^{s/2}`.
- In `d = 1`, `s = 1`, `f(x) = e^{−πx²}`: `D¹f = H(f′)`, and expanding `1/(x − y)` gives
  `D¹f(x) = −1/(πx²) + O(|x|^{−4})` from `∫ f′ = 0` and `∫ y f′(y) dy = −∫ f = −1`; so
  `D¹f ∈ L^r` exactly for `r > 1/2 = d/(d + s)`, as the decay item says.
- Scaling: `‖D^s(f(λ·))‖_p = λ^{s−d/p}‖D^s f‖_p`, so the homogeneous norm has no inhomogeneous
  counterpart: `‖J^s(f(λ·))‖_p` is not a power of `λ` times `‖J^s f‖_p`.

*Needs:* Mathlib's Fourier transform on functions, on Schwartz space and on `L²`
(`MeasureTheory.Lp.fourierTransformₗᵢ`), `SchwartzMap.fourierMultiplierCLM`,
`TemperedDistribution.besselPotential`, `TemperedDistribution.MemSobolev`; Tau Ceti
`TemperedDistribution.besselPotential_two_eq_sub_laplacian`; for the decay: integration by parts
against the homogeneous symbol.

### 1.2 Littlewood–Paley characterization

For `s ∈ ℝ`, `1 < p < ∞` and Schwartz `f`, prove
`‖J^s f‖_p ≈ ‖P_{≤1} f‖_p + ‖(Σ_{N≥2} N^{2s}|P_N f|²)^{1/2}‖_p`, with constants depending on
`d, s, p` and `χ`, and conversely that a tempered distribution with finite right-hand side lies
in `H^{s,p}` (Grafakos, *Modern Fourier Analysis*, Theorem 1.3.6, p. 26). For `s > −d`,
`1 < p < ∞` and Schwartz `f` with `D^s f ∈ Lᵖ`, prove
`‖D^s f‖_p ≈ ‖(Σ_{N∈2^ℤ} N^{2s}|P_N f|²)^{1/2}‖_p` (Grafakos, Theorem 1.3.8, p. 30, which states
it for tempered distributions modulo polynomials, with Definition 1.3.7, p. 29). Route: the
square-function theorem of PDE §7.1 applied to `J^s f` or `D^s f`, with the multipliers
`N^{−s}⟨ξ⟩^s ψ̃(ξ/N)` and `N^{−s}(2π|ξ|)^s ψ̃(ξ/N)`, `ψ̃` a fattened annular cut-off, which satisfy
Mihlin's condition uniformly in `N` and enter through the vector-valued Calderón–Zygmund theory
of PDE §2.3; the converse by duality.

- The characterization does not depend on `χ`: two admissible cut-offs give equivalent norms.
- `H^{t,p} ⊆ H^{s,p}` for `s ≤ t` (Tau Ceti `TemperedDistribution.MemSobolev.mono_of_one_lt`), and
  the square-function side of the `J^s` equivalence is monotone in `s` in the same way; the
  homogeneous norms `‖D^s f‖_p` are not monotone in `s`.
- Strichartz's square function: for `0 < s < 1`, `1 < p < ∞` and Schwartz `f`,
  `‖D^s f‖_p ≈ ‖𝒟_s f‖_p` with
  `𝒟_s f(x) = (∫₀^∞ (∫_{|y|<1} |f(x + ry) − f(x)| dy)² r^{−1−2s} dr)^{1/2}` (Visan, *Duke Math. J.* 138
  (2007), Appendix A, displays (A.1)–(A.2), p. 65 of arXiv:math/0508298v2, quoting Strichartz,
  *J. Math. Mech.* 16 (1967)). Route: the averages of differences at scale `r` are controlled by the
  blocks `P_N f`, `N ≲ 1/r`, through the maximal function, and each block by the differences at
  scale `1/N`; the Fefferman–Stein inequality (PDE §2.1) and the characterization above conclude.
- Comparison of the two scales: for `s ≥ 0` and `1 < p < ∞`, `‖J^s f‖_p ≈ ‖f‖_p + ‖D^s f‖_p`.
  Route: the symbols `(2π|ξ|)^s⟨ξ⟩^{−s}` and `⟨ξ⟩^s(1 + (2π|ξ|)^s)^{−1}` are smooth away from the
  origin and satisfy Mihlin's condition, so Tau Ceti's Mihlin–Hörmander theorem
  `TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le` applies to both.

**Checks.**

- `s = 0`, `p = 2`: `‖(Σ_N |P_N f|²)^{1/2}‖₂² = ∫ (Σ_N ψ(2ξ/N)²)|f̂|²`, and at each `ξ ≠ 0` at
  most two consecutive symbols are nonzero and they sum to `1`; so `1/2 ≤ Σ_N ψ(2ξ/N)² ≤ 1` and the
  `L²` constants are `1/√2` and `1`. A partition of unity does not give `Σ_N ψ_N² = 1`, so the
  equivalence is not an equality.
- A frequency of dyadic size: for `|ξ₀| = N₀ ∈ 2^ℤ`, the symbol of `P_N` at `ξ₀` is
  `χ(N₀/N) − χ(2N₀/N)`, which is `1` for `N = N₀` (since `χ(1) = 1`, `χ(2) = 0`) and `0` for
  `N = N₀/2` and `N = 2N₀`; so the plane wave `e^{2πi⟨x, ξ₀⟩}` is carried by the single block
  `P_{N₀}`, and the square function of `D^s` weighs it by `N₀^s`, against the exact factor
  `(2πN₀)^s`: the equivalence constants absorb `(2π)^s`.
- `p = 1` is excluded from the homogeneous characterization: at `s = 0`, for a Schwartz `f` with
  `∫ f ≠ 0`, the block `P_N f` with `N ≈ 1/|x|` is close to `f̂(0)` times the kernel of `P_N`, so the
  square function `(Σ_N |P_N f|²)^{1/2}` is at least `c|x|^{−d}` on a set where `∫ |x|^{−d} dx`
  diverges, and it is not integrable although `f` is.

*Needs:* PDE §7.1 (blocks and the square-function theorem), PDE §2.3 (vector-valued
Calderón–Zygmund operators and the Mihlin–Hörmander theorem, realized by Tau Ceti's
`TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`), PDE §2.1 (the
Fefferman–Stein inequality); §1.1.

### 1.3 Frequency-localized estimates

Prove the fractional Bernstein inequalities: for `N ∈ 2^ℤ`, `s ∈ ℝ` and `1 ≤ p ≤ ∞`, a Schwartz
function `f` with `f̂` supported in `N/2 ≤ |ξ| ≤ 2N` satisfies `‖D^s f‖_p ≈ N^s‖f‖_p` and
`‖J^s f‖_p ≈ ⟨N⟩^s‖f‖_p`; with `f̂` supported in `|ξ| ≤ 2N` and `s ≥ 0`, `‖D^s f‖_p ≲ N^s‖f‖_p`;
and for `p ≤ q`, `‖D^s f‖_q ≲ N^{s + d(1/p − 1/q)}‖f‖_p` in either case. The constants depend on
`d, s` and `χ` only. Route: for the annulus, ClassicalApproximationSpaces CA-B04 with the symbols
`m_N(ξ) = N^{−s}(2π|ξ|)^s ψ̃(ξ/N)` and `N^{s}(2π|ξ|)^{−s} ψ̃(ξ/N)`, `ψ̃` a smooth annular cut-off equal to
`1` on `1/2 ≤ |ξ| ≤ 2`, whose rescalings `m_N(N·)` are fixed smooth functions; for the ball, the
annular bound summed over the blocks `P_M f`, `M ≤ 2N`, a geometric series when `s > 0`; and PDE
§7.1's Bernstein inequality for `p ≤ q`.

- For `f̂` supported in a ball around the origin only the upper bound with `s ≥ 0` holds; it fails
  for `s < 0` (Check below).
- For a sum of frequency-localized pieces, `‖D^s Σ_N f_N‖_p ≲ ‖(Σ_N N^{2s}|f_N|²)^{1/2}‖_p` when
  `f̂_N` is supported in `N/4 ≤ |ξ| ≤ 4N` and `1 < p < ∞`.

**Checks.**

- `f̂ = ψ(2·/N)` (the symbol of `P_N`), `p = 2`: `‖D^s f‖₂² = ∫ (2π|ξ|)^{2s} ψ(2ξ/N)² dξ`, and the
  substitution `ξ = Nη` gives `N^{2s + d}∫ (2π|η|)^{2s} ψ(2η)² dη`, while `‖f‖₂² = N^d∫ψ(2η)²dη`:
  the ratio is exactly `N^{2s}` times a constant independent of `N`.
- Negative control for the one-sided bound with `s < 0`: in `d = 1`, `f̂ = χ` (supported in
  `|ξ| ≤ 2`) has `‖D^{−1/2} f‖₂² = ∫ (2π|ξ|)^{−1} χ(ξ)² dξ = ∞` while `‖f‖₂ < ∞`.

*Needs:* ClassicalApproximationSpaces CA-B04; PDE §7.1 (Bernstein); §1.1.

### Examples

The acceptance examples of this layer are the Gaussian, which pins `D¹ = |∇|` and separates
`J²` from `1 − Δ`; the `−1/(πx²)` tail of `D¹` of the Gaussian, which shows that `D^s f` of a
Schwartz function lies in `L^r` only for `r > d/(d + s)`; and the single-block computations.

### Dependencies

PDE §2.1, §2.3 and §7.1; ClassicalApproximationSpaces CA-B04; Mathlib's Fourier transform and
Bessel potential; Tau Ceti's Mihlin–Hörmander theorem. Layers 2–4 consume this layer.

## Layer 2: bilinear multipliers

### 2.1 Bilinear Calderón–Zygmund operators

A bilinear Calderón–Zygmund operator is a bilinear map `T` from pairs of Schwartz functions to
locally integrable functions, given off the diagonal by a kernel:
`T(f, g)(x) = ∫∫ K(x, y, z) f(y) g(z) dy dz` for `x` outside the support of `f` or of `g`, with
`|K(x, y, z)| ≤ A(|x − y| + |x − z|)^{−2d}` and the Hölder smoothness
`|K(x, y, z) − K(x′, y, z)| ≤ A|x − x′|^δ(|x − y| + |x − z|)^{−2d−δ}` whenever
`|x − x′| ≤ max(|x − y|, |x − z|)/2`, and the same in `y` and in `z`. The transposes `T^{*1}` and
`T^{*2}`, defined by `∫ T(f, g) h = ∫ T^{*1}(h, g) f = ∫ T^{*2}(f, h) g`, are bilinear
Calderón–Zygmund operators with the kernel permuted. Prove:

- **Bilinear Marcinkiewicz interpolation.** If a bilinear operator `T` on simple functions
  satisfies `‖T(1_A, 1_B)‖_{L^{r_j,∞}} ≤ M|A|^{1/p_j}|B|^{1/q_j}` for all sets `A, B` of finite measure
  at three points `(1/p_j, 1/q_j)`, `0 < p_j, q_j ≤ ∞`, `1/r_j = 1/p_j + 1/q_j`, that are not collinear,
  then `‖T(f, g)‖_r ≤ C M‖f‖_p‖g‖_q` at every `(1/p, 1/q)` in the open triangle they span, with
  `1/r = 1/p + 1/q` and `C` depending on the points and on `(p, q)` (Grafakos–Torres,
  *Multilinear Calderón–Zygmund theory*, Theorem A, p. 16, quoting Grafakos–Kalton, *Math. Ann.*
  319 (2001), Theorem 4.6). Here `‖h‖_{r,∞} = sup_{t>0} t |{|h| > t}|^{1/r}` is the weak `L^r`
  quasi-norm.
- **The bilinear Calderón–Zygmund theorem.** If `T`, `T^{*1}` and `T^{*2}` are bounded from
  `L² × L²` to `L¹`, then `T` is bounded from `Lᵖ × L^q` to `L^r` for all `1 < p, q ≤ ∞` with
  `1/r = 1/p + 1/q` and `r < ∞` (so `1/2 < r < ∞`), it maps `L¹ × L^q` and `Lᵖ × L¹` to `L^{r,∞}` for
  `1 < p, q < ∞`, and `L¹ × L¹` to `L^{1/2,∞}`, with constants depending only on `d, p, q, A, δ` and
  the three `L² × L² → L¹` bounds (Grafakos–Torres, Theorem 3 and the remark on p. 19, which start
  from a single restricted weak-type bound and reach `L^∞` inputs by duality; Kenig–Stein,
  Theorem 8, for kernels homogeneous of degree `−2d`).

- Route for the theorem, following Grafakos–Torres (§3 and §4, pp. 13–19): the weak bound
  `L¹ × L¹ → L^{1/2,∞}` for `T` and for each transpose by a simultaneous Calderón–Zygmund
  decomposition of the two inputs (PDE §2.3); the strong bounds `L^∞ × L² → L²` and
  `L² × L^∞ → L²` by duality from the `L² × L² → L¹` bounds of `T^{*1}` and `T^{*2}`; bilinear
  Marcinkiewicz interpolation inside each exponent triangle so obtained; and duality with the
  transposes for the remaining exponents, including `L^∞ × L^q → L^q` from
  `T^{*1} : L^{q′} × L^q → L¹`. The off-diagonal Marcinkiewicz theorem of PDE §2.2 is linear and needs
  `p ≤ q`, so it does not replace the bilinear interpolation step, whose targets go below `1`.

**Checks.**

- The pointwise product `T(f, g) = fg` has kernel `0` off the diagonal and is bounded
  `L² × L² → L¹`; it is an instance, and the theorem returns Hölder's inequality.
- `T(f, g) = (Hf)g` on `ℝ`, with `H` the Hilbert transform, is bounded `Lᵖ × L^q → L^r` for
  `1 < p < ∞` and `r ≥ 1`, but its kernel is the measure `δ(x − z)/(π(x − y))`, carried by the
  plane `x = z` away from the diagonal `x = y = z`; it is not a bilinear Calderón–Zygmund
  operator, so the class is not closed under tensoring a linear Calderón–Zygmund operator with
  the identity.

*Needs:* for the interpolation theorem: Mathlib's `Lp` spaces, simple functions and the
distribution function; for the Calderón–Zygmund theorem: the interpolation theorem above, PDE §2.3
(the Calderón–Zygmund decomposition and the linear theory) and PDE §2.1 (the maximal function).

### 2.2 Bilinear Fourier multipliers and the Coifman–Meyer theorem

For a bounded measurable `m` on `E × E` define the bilinear Fourier multiplier
`T_m(f, g)(x) = ∫∫ m(ξ, η) f̂(ξ) ĝ(η) e^{2πi⟨ξ + η, x⟩} dξ dη` (`bilinearMultiplier`). The
Coifman–Meyer class of order `N` and constant `A` consists of the `m` smooth on `(E × E) ∖ {0}`
with `|D^k m(ζ)| ≤ A|ζ|^{−k}` for `k ≤ N` and `ζ ≠ 0`, where `|ζ|` is the norm of `E × E`
(comparable to `|ξ| + |η|`). Prove **the Coifman–Meyer theorem**: there is `N = N(d)` such that
every `m` of the class of order `N` and constant `A` satisfies
`‖T_m(f, g)‖_r ≤ C A ‖f‖_p ‖g‖_q` for `1 < p, q ≤ ∞` with `1/r = 1/p + 1/q` and `r < ∞`, `C`
depending on `d, p, q` (`exists_eLpNorm_bilinearMultiplier_le`), and the weak-type bound into
`L^{r,∞}` when `p = 1` or `q = 1` and the other exponent lies in `(1, ∞)`. Sources: Coifman–Meyer,
*Au-delà des opérateurs pseudo-différentiels*, Astérisque 57 (1978), Chapter VI, §3, Proposition 2,
p. 154 (`L^∞ × L² → L²`), and *Ann. Inst. Fourier* 28 (1978), Théorème 1, p. 179 (`r ≥ 1` and
`1 < p, q < ∞`, for symbols smooth on all of `E × E`, possibly depending on `x`, with
`|D^k m(ζ)| ≤ C_k(1 + |ζ|)^{−k}`; the class here reduces to these by dilation, since
`m(δζ)(1 − χ(ζ))`, with `χ` smooth, compactly supported and `1` near `0`, satisfies those bounds
uniformly in `δ > 0`); Grafakos–Torres, Proposition 6 (`1 < p, q < ∞` and every `r > 1/2`,
weak type at `p = 1` or `q = 1`); Muscalu–Schlag, Vol. II, Theorem 2.15, p. 67 (`1 < p, q ≤ ∞`,
on the line), and
Muscalu–Pipher–Tao–Thiele, *Bi-parameter paraproducts*, the statement following
display (4) of the introduction (the full range with `L^∞` inputs, in the plane). Route: the
kernel of `T_m` is a bilinear Calderón–Zygmund kernel (derivative bounds of `m` integrated by
parts); the bound `L² × L² → L¹` for `T_m` follows from a decomposition of `m` into paraproduct
pieces bounded by the square function and the maximal function; the transposes of `T_m` are
`T_{m′}` for symbols `m′` of the class (below), so they satisfy the same bound; and §2.1 gives the
rest, including the bounds with an `L^∞` input.

- `T_m` is bilinear, `T_1(f, g) = fg`, and `T_{m₁(ξ)m₂(η)}(f, g) = (T_{m₁}f)(T_{m₂}g)` for bounded
  linear symbols `m₁, m₂`.
- Dilation: `T_m(f(λ·), g(λ·))(x) = T_{m(λ·)}(f, g)(λx)`, and `m(λ·)` lies in the class with the
  same constant, so the constants of the theorem do not depend on scale.
- The class is closed under products, contains every function smooth on `(E × E) ∖ {0}` and
  homogeneous of degree `0`, and is closed under the transposes of §2.1, whose symbols are
  `m(−ξ − η, η)` and `m(ξ, −ξ − η)`.
- The paraproduct `T_f g = Σ_N (P_{≤N/8} f)(P_N g)` and the resonant term
  `Σ_{N/4 ≤ N′ ≤ 4N} (P_N f)(P_{N′} g)` are `T_m` for symbols of the class.

**Checks.**

- `m = 1`: the theorem is Hölder's inequality, so its constant is at least `1`.
- The bilinear Hilbert transform symbol `m(ξ, η) = sign((ξ − η)·e)` (for a unit `e`) is
  homogeneous of degree `0` but discontinuous across the hyperplane `(ξ − η)·e = 0`, not only at
  the origin; it is not in the class, and the theorem says nothing about it.
- `m(ξ, η) = χ(ξ)` with the cut-off of the Conventions is not in the class: `χ` falls from `1` to `0`
  on `1 ≤ |ξ| ≤ 2`, so `∇χ(ξ₀) ≠ 0` at some `ξ₀` there, and the `ξ`-derivative of `m` at `(ξ₀, η)` is
  that fixed nonzero vector for every `η`, while `(|ξ₀| + |η|)^{−1} → 0` as `|η| → ∞`. The
  operator `(P_{≤1}f) g` is nonetheless bounded, so the class is not the set of all bounded
  bilinear multipliers.

*Needs:* §2.1; Layer 1 and PDE §7.1 (blocks, square function); PDE §2.1 (maximal function);
Mathlib's Fourier transform.

### Examples

The acceptance examples of this layer are the pointwise product (the symbol `1`, Hölder's
inequality), the paraproduct and resonant symbols, and the bilinear Hilbert transform symbol as
a non-member.

### Dependencies

Layer 1; PDE §2.1–§2.3 and §7.1. Layers 3 and 4 consume this layer.

## Layer 3: fractional Leibniz rules

### 3.1 The Kato–Ponce inequality

Prove: for `1/2 < r < ∞`, `1 < p₁, q₁, p₂, q₂ ≤ ∞` with `1/r = 1/p₁ + 1/q₁ = 1/p₂ + 1/q₂`, and
`s > max(0, d/r − d)` or `s` a positive even integer,
`‖J^s(fg)‖_r ≤ C(‖J^s f‖_{p₁}‖g‖_{q₁} + ‖f‖_{p₂}‖J^s g‖_{q₂})` and
`‖D^s(fg)‖_r ≤ C(‖D^s f‖_{p₁}‖g‖_{q₁} + ‖f‖_{p₂}‖D^s g‖_{q₂})` for Schwartz `f, g`, `C` depending on
`d, s` and the exponents (`exists_eLpNorm_besselDeriv_mul_le`, `exists_eLpNorm_rieszDeriv_mul_le`;
Grafakos–Oh, Theorem 1). When `r < 1` and one of `p₁, q₁, p₂, q₂` equals `1`, the same bound holds
with `L^{r,∞}` on the left (same theorem). Prove the converse: if `0 < s ≤ d/r − d` and `s` is
not an even integer, then both inequalities fail for every choice of `1 < p₁, q₁, p₂, q₂ < ∞`
(Grafakos–Oh, Theorem 2). For `D^s` the reason is that `D^s(f²)` of a nonnegative Schwartz
`f ≠ 0` decays exactly like `|x|^{−d−s}` (§1.1) and so is not in `L^r`. For `J^s`, where `J^s(f²)` is
again a Schwartz function, the inequality fails as a uniform bound: the dilations `x ↦ λx` turn
`J^s` into the multipliers `(λ^{−2} + |ξ|²)^{s/2}`, whose action on a fixed Schwartz function is
dominated by `C(1 + |x|)^{−d−s}` uniformly in `λ ≥ 1`, and `λ → ∞` with Fatou's lemma reduces to the
`D^s` case (Grafakos–Oh, §4, with their Lemma 2). Route: Bony's decomposition of `fg` into the two
paraproducts and the resonant term; the paraproducts are Coifman–Meyer operators (§2.2) applied
to `(D^s f, g)` and `(f, D^s g)`, and the resonant term carries the restriction `s > d/r − d` when
`r < 1` (Grafakos–Oh, §2).

- At `r = 2`, `p₁ = q₂ = 2`, `q₁ = p₂ = ∞` the inequality is the tame product estimate on `Hˢ`
  (Tao, *Nonlinear Dispersive Equations*, Lemma A.8, p. 338), which is IncompressibleFluids §3.3
  (N10); see Scope and ownership.
- `H^{s,p} ∩ L^∞` is an algebra for `s > 0` and `1 < p < ∞`, with
  `‖fg‖_{H^{s,p}} ≲ ‖f‖_{H^{s,p}}‖g‖_∞ + ‖f‖_∞‖g‖_{H^{s,p}}` (Kato–Ponce, Appendix, Lemma X4,
  p. 906).

**Checks.**

- `s = 2`: Leibniz's rule `Δ(fg) = (Δf)g + 2∇f·∇g + fΔg` gives
  `J²(fg) = (J²f)g + f(J²g) − fg − 2(2π)^{−2}∇f·∇g`. With `1 − Δ` in place of `J²` the cross term
  would carry `−2` instead of `−2(2π)^{−2}`, so this identity pins the normalization of `J`.
- Failure at small `r`: `d = 1`, `s = 1/2`, `r = 3/5`. Then `d/r − d = 2/3 ≥ s`; for the Gaussian
  `f = g = e^{−πx²}`, `D^{1/2}(fg)` behaves like `c|x|^{−3/2}` with `c ≠ 0`, and
  `(3/2)(3/5) = 9/10 < 1` puts it outside `L^{3/5}`, while every factor on the right is finite (for
  instance `D^{1/2}f ∈ L^{p₁}` because `(3/2)p₁ > 1`).
- `r = 1/2` is excluded by `p₁, q₁ > 1`: then `1/r = 2` would force `p₁ = q₁ = 1`.

*Needs:* §2.2 (the Coifman–Meyer theorem), §1.2 (square functions), PDE §7.3 (Bony's
decomposition); for the failure: §1.1 (decay of `D^s`), and for `J^s` the uniform domination of the
rescaled multipliers, which is part of this target.

### 3.2 The Kato–Ponce commutator estimate

Prove: for `s > 0` and `1 < p < ∞`,
`‖J^s(fg) − f J^s g‖_p ≤ C(‖∇f‖_∞‖J^{s−1}g‖_p + ‖J^s f‖_p‖g‖_∞)` for Schwartz `f, g`
(`exists_eLpNorm_besselDeriv_mul_sub_le`; Kato–Ponce, *Comm. Pure Appl. Math.* 41 (1988),
Appendix, Lemma X1, p. 902), in the sharper form with `‖J^{s−1}∇f‖_p` in place of `‖J^s f‖_p`, and for
`0 < s ≤ 1` the one-term bound `‖J^s(fg) − fJ^s g‖_p ≲ ‖J^{s−1}∇f‖_p‖g‖_∞` (D. Li, *On Kato–Ponce
and fractional Leibniz*, Theorem 1.1). The homogeneous analogue: for `0 < s ≤ 1` and
`1 < p < ∞`, `‖D^s(fg) − f D^s g‖_p ≲ ‖D^s f‖_p ‖g‖_∞` (Li, display (1.8)). Route: the commutator
is a sum of Coifman–Meyer operators (§2.2) applied to `(∇f, J^{s−1}g)` and `(J^s f, g)`, the
symbol `⟨ξ + η⟩^s − ⟨η⟩^s` being expanded by the mean value theorem on the region `|ξ| ≪ |η|`.

- At `p = 2` the first inequality is the Kato–Ponce commutator estimate of IncompressibleFluids
  §3.3 (N10).
- The commutator gains one derivative on `g`: no term with `J^s g` appears.

**Checks.**

- `s = 2`: by the identity of §3.1, `J²(fg) − fJ²g = (J²f)g − fg − 2(2π)^{−2}∇f·∇g`, which is
  bounded by `‖J²f‖_p‖g‖_∞ + ‖f‖_p‖g‖_∞ + 2(2π)^{−2}‖∇f‖_∞‖∇g‖_p`, and `‖∇g‖_p ≲ ‖J¹g‖_p`: the
  three terms are of the two shapes on the right.
- Scaling of the homogeneous analogue: replacing `f, g` by `f(λ·), g(λ·)` multiplies
  `‖D^s(fg) − fD^s g‖_p` and `‖D^s f‖_p‖g‖_∞` by the same factor `λ^{s−d/p}`, whereas
  `‖f‖_p‖D^s g‖_∞` would scale by `λ^{s−d/p}` too but fails for `g` constant on a large ball
  where `D^s g` is small and the commutator is not: the derivative must fall on `f`.

*Needs:* §2.2; §1.2–§1.3; for the homogeneous analogue also §1.1.

### 3.3 The Kenig–Ponce–Vega Leibniz rule

Prove: for `0 < s < 1`, `s₁, s₂ ≥ 0` with `s₁ + s₂ = s`, and `1 < p, p₁, p₂ < ∞` with
`1/p = 1/p₁ + 1/p₂`,
`‖D^s(fg) − f D^s g − g D^s f‖_p ≤ C‖D^{s₁}f‖_{p₁}‖D^{s₂}g‖_{p₂}` for Schwartz `f, g`
(`exists_eLpNorm_rieszDeriv_mul_sub_sub_le`; Li, Theorem 1.2 and Remark 1.3; Kenig–Ponce–Vega,
*Comm. Pure Appl. Math.* 46 (1993), Theorem A.8, p. 610, on the line and in mixed norms), and the
endpoint `‖D^s(fg) − f D^s g − g D^s f‖_p ≲ ‖D^s f‖_p ‖g‖_{BMO}` for `0 < s < 1` and `1 < p < ∞`
(Li, Theorem 1.2(2) with `s₂ = 0`; on the line with `‖g‖_∞`, Kenig–Ponce–Vega, Theorem A.12,
p. 614), where
`‖g‖_{BMO} ≤ 2‖g‖_∞` (PDE §2.4). Route: the bilinear symbol
`(2π)^s(|ξ + η|^s − |ξ|^s − |η|^s)` vanishes on `{ξ = 0} ∪ {η = 0}` and, divided by
`(2π|ξ|)^{s₁}(2π|η|)^{s₂}`, splits into Coifman–Meyer symbols on the three frequency regions
`|ξ| ≪ |η|`, `|ξ| ≈ |η|`, `|ξ| ≫ |η|`.

**Checks.**

- The symbol at `(ξ, η) = (1, 1)` in `d = 1` is `(2π)^s(2^s − 2)`, negative for `0 < s < 1`: the
  cancellation that the estimate expresses is not a pointwise identity, only a vanishing on the
  coordinate hyperplanes.
- Dilation forces `s₁ + s₂ = s`: replacing `f, g` by `f(λ·), g(λ·)` multiplies the left side by
  `λ^{s−d/p}` and the right side by `λ^{s₁−d/p₁}λ^{s₂−d/p₂} = λ^{s₁+s₂−d/p}`, so a version with
  `s₁ + s₂ ≠ s` fails as `λ → 0` or `λ → ∞`.

*Needs:* §2.2; §1.1–§1.3; PDE §2.4 (BMO) for the endpoint.

### Examples

The acceptance examples of this layer are the `s = 2` identity with its `(2π)^{−2}` cross term,
the failure of the Kato–Ponce inequality at `d = 1`, `s = 1/2`, `r = 3/5`, and the `r = 2`
instance, which is the `Hˢ` product estimate of IncompressibleFluids.

### Dependencies

Layers 1–2; PDE §2.4 for the BMO endpoint. Layer 4 and the downstream Cauchy theory consume this
layer.

## Layer 4: fractional chain rules

### 4.1 The chain rule for C¹ functions

Prove: for `0 < s ≤ 1` and `1 < p, p₁, p₂ < ∞` with `1/p = 1/p₁ + 1/p₂`, every `F : ℂ → ℂ` that
is continuously differentiable as a map of the real plane with `F(0) = 0`, every `G : ℂ → ℝ` that
bounds the derivative of `F` along segments,
`|F′(τv + (1 − τ)w)| ≤ G(v) + G(w)` for all `v, w ∈ ℂ` and `τ ∈ [0, 1]`,
and every Schwartz `u`, the derivative `D^s F(u)` exists in `L²` and
`‖D^s F(u)‖_p ≤ C‖G(u)‖_{p₁}‖D^s u‖_{p₂}`, where `|F′(z)|` is the operator norm of the real
derivative of `F` at `z` and `C` depends on `d`, `s` and the exponents only
(`exists_isRieszDerivOf_comp_and_eLpNorm_le`). A constant `L` with
`|F′(τv + (1 − τ)w)| ≤ L(|F′(v)| + |F′(w)|)` gives `G = L|F′|` and the form
`‖D^s F(u)‖_p ≤ CL‖F′(u)‖_{p₁}‖D^s u‖_{p₂}`; a nonlinearity of power type, `|F′(z)| ≤ K|z|^α`
with `α ≥ 0`, gives `G(z) = K|z|^α`. Killip–Visan, *Nonlinear Schrödinger equations at critical
regularity*, Lemma A.11, p. 107, and Christ–Weinstein, *J. Funct. Anal.* 100 (1991),
Proposition 3.1, p. 91, for `0 < s < 1` on the line, state the estimate with `G = |F′|` for every
`C¹` function and no bound along segments. That form fails for some `C¹` functions (Checks), so
the bound along segments is added here. Tao, *Nonlinear Dispersive Equations*, Exercise A.13,
pp. 343–344, treats nonlinearities of power type. Route: for `s < 1`, write the dyadic blocks of
`F(u)` as averages of the differences `F(u(x − y)) − F(u(x))` against the kernels of the blocks,
bound the differences by `(G(u(x − y)) + G(u(x)))|u(x − y) − u(x)|` (the mean value theorem along
the segment), and conclude with the Littlewood–Paley characterization (§1.2) and the
Fefferman–Stein inequality (PDE §2.1); for `s = 1`, `∇F(u) = F′(u)∇u` and `‖D¹h‖_p ≈ ‖∇h‖_p` by
the Riesz transforms (PDE §2.3).

- The product rule `‖D^s(fg)‖_r ≲ ‖f‖_{p₁}‖D^s g‖_{q₁} + ‖D^s f‖_{p₂}‖g‖_{q₂}` for `0 < s ≤ 1` and
  `1 < r, p_i, q_i < ∞` (Killip–Visan, Lemma A.10, p. 106) is contained in §3.1.
- The hypothesis `F(0) = 0` makes `F(u)` integrable and square integrable; `D^s` annihilates
  constants, so for general `C¹` `F` the estimate applies to `F − F(0)`.

**Checks.**

- `F(z) = z²`: `F′(u)` is multiplication by `2u`, `G(z) = 2|z|` bounds it along segments, and the
  estimate becomes `‖D^s(u²)‖_p ≲ ‖u‖_{p₁}‖D^s u‖_{p₂}`, the symmetric case of §3.1 with
  `f = g = u`.
- `s = 1` is attained: `|∇(F(u))| ≤ |F′(u)||∇u| ≤ 2G(u)|∇u|` pointwise (the bound with `v = w`),
  and Hölder's inequality gives the estimate with `‖∇u‖_{p₂} ≈ ‖D¹u‖_{p₂}`.
- The bound along segments cannot be dropped. In `d = 1` take `s = 1/8`, `p = 2`, `p₁ = p₂ = 4`,
  `F(z) = h(Re z)` with `h` smooth, `h = 0` on `(−∞, 1/3]` and `h = 1` on `[2/3, ∞)`, and `u_ε`
  the indicator of `[−ε/2, 1 + ε/2]` convolved with a nonnegative bump of integral `1` supported
  in `[−ε/2, ε/2]`: a real Schwartz function, `1` on `[0, 1]` and `0` outside `[−ε, 1 + ε]`. Then
  `‖F′(u_ε)‖₄ ≤ ‖h′‖_∞(2ε)^{1/4} → 0`, while `‖D^{1/8}u_ε‖₄ ≤ (1 + ε)^{1/8}‖D^{1/8}1_{[0,1]}‖₄`
  stays bounded (finite because `s p₂ = 1/2 < 1`); and `F(u_ε) → 1_{[0,1]}` in `L²`, so
  `liminf ‖D^{1/8}F(u_ε)‖₂ ≥ ‖D^{1/8}1_{[0,1]}‖₂ > 0` by Fatou's lemma on the Fourier side. So the
  estimate with `G = |F′|` fails. A `G` that bounds `F′` along the segment from `0` to `1` has
  `G(0) + G(1) ≥ sup|h′| > 0`, so `‖G(u_ε)‖₄` does not tend to `0`, and §4.1 is not contradicted.

*Needs:* §1.1–§1.3; PDE §2.1 (Fefferman–Stein), PDE §2.3 (Riesz transforms); Mathlib's
`fderiv` and `ContDiff`.

### 4.2 The chain rule for Hölder continuous functions

Prove: let `F : ℂ → ℂ` be Hölder continuous of order `0 < α < 1` with constant `K` and
`F(0) = 0`, let `0 < σ < α` and `σ/α < s < 1`, and let `1 < p < ∞` and `1 < (σ/s)p₂ < ∞` with
`1/p = 1/p₁ + 1/p₂` and `(1 − σ/(αs))p₁ > 1`. Then for Schwartz `u`, `D^σ F(u)` exists in `L²` and
`‖D^σ F(u)‖_p ≤ C K ‖|u|^{α − σ/s}‖_{p₁} ‖D^s u‖_{(σ/s)p₂}^{σ/s}`
(`exists_isRieszDerivOf_comp_and_eLpNorm_le_of_holderWith`; Visan, *Duke Math. J.* 138 (2007),
Proposition A.1, p. 65 of arXiv:math/0508298v2; Killip–Visan, Lemma A.12, p. 107, with the
letters `s` and `σ` interchanged). The condition `1 < (σ/s)p₂` is the range of Strichartz's
characterization at the exponent `(σ/s)p₂`, which the proof uses. Route (Visan, Appendix A,
display (A.4)): the pointwise bound `𝒟_σ(F(u)) ≲ K M(|u|^α)^{1−σ/(αs)} 𝒟_s(u)^{σ/s}`, with `𝒟` the
square function of §1.2 and `M` the maximal function, obtained by splitting the `r`-integral of
`𝒟_σ` at the radius `A(x) = M(|u|^α)(x)^{1/(sα)} 𝒟_s(u)(x)^{−1/s}`; then Hölder's inequality, the
maximal theorem in `L^{(1−σ/(αs))p₁}` applied to `|u|^α`, and Strichartz's characterization (§1.2)
at the exponents `p` and `(σ/s)p₂`.

**Checks.**

- Homogeneity in `u`: replacing `u` by `λu` multiplies the left side by `λ^α` when
  `F(z) = |z|^α` (Hölder of order `α` with constant `1`), and the right side by
  `λ^{α−σ/s}λ^{σ/s} = λ^α`.
- Scaling: replacing `u` by `u(μ·)` multiplies the left side by `μ^{σ−d/p}`, and the right side by
  `μ^{−d/p₁}(μ^{s−d/((σ/s)p₂)})^{σ/s} = μ^{σ−d/p₁−d/p₂}`, the same power; a version with
  `‖D^s u‖_{p₂}^{σ/s}` (exponent `p₂` instead of `(σ/s)p₂`) would scale by `μ^{σ−dσ/(sp₂)−d/p₁}`
  and is refuted by dilation.
- `α = 1/2`, `s = 3/4`, `σ = 1/4`: `σ/α = 1/2 < s`, and `1 − σ/(αs) = 1/3`, so the theorem needs
  `p₁ > 3`; and `(σ/s)p₂ = p₂/3 > 1` needs `p₂ > 3`. The choice `p = 3/2`, `p₁ = 4`, `p₂ = 12/5`
  meets every other hypothesis but has `(σ/s)p₂ = 4/5`, outside the range of Strichartz's
  characterization, and is excluded.

*Needs:* §1.1–§1.2 (Strichartz's characterization); PDE §2.1 (maximal function); Mathlib's
`HolderWith`.

### 4.3 Power nonlinearities

For `α > 0`, the map `F(z) = |z|^α z` is continuously differentiable with
`|F′(z)| = (1 + α)|z|^α`, and `G(z) = (1 + α)|z|^α` bounds `F′` along segments, since
`|τv + (1 − τ)w|^α ≤ max(|v|, |w|)^α ≤ |v|^α + |w|^α`. So §4.1 gives, for `0 < s ≤ 1` and
`1 < p, p₁, p₂ < ∞` with `1/p = 1/p₁ + 1/p₂`,
`‖D^s(|u|^α u)‖_p ≤ C(1 + α)‖u‖^α_{αp₁}‖D^s u‖_{p₂}`, with `C` the constant of §4.1. Prove it, with
the identity `‖|u|^α‖_{p₁} = ‖u‖^α_{αp₁}`.

**Checks.**

- `α = 2` (the cubic nonlinearity `|z|²z = z²z̄`): `∂_z F = 2|z|²`, `∂_{z̄} F = z²`, and the operator
  norm of the real derivative is `|∂_z F| + |∂_{z̄} F| = 3|z|² = (1 + α)|z|^α`.

*Needs:* §4.1, §3.1.

### Examples

The acceptance examples of this layer are the square `F(z) = z²`, which ties the chain rule to
the Leibniz rule; the cubic nonlinearity with its constant `3`; and the dilation test that pins
the exponent `(σ/s)p₂` of the Hölder chain rule.

### Dependencies

Layers 1 and 3; PDE §2.1 and §2.3. The downstream Cauchy theory consumes this layer.

## Layer 5: oscillatory integrals

### 5.1 Van der Corput's lemma

Prove: for each integer `k ≥ 1` there is `c_k` such that for every interval `[a, b]`, every
`λ > 0` and every real `φ ∈ C^k([a, b])` with `|φ^{(k)}| ≥ 1` on `[a, b]`, and `φ′` monotone when
`k = 1`, `|∫_a^b e^{iλφ(x)} dx| ≤ c_k λ^{−1/k}`; and for `ψ ∈ C¹([a, b])`,
`|∫_a^b e^{iλφ}ψ| ≤ c_k λ^{−1/k}(|ψ(b)| + ∫_a^b |ψ′|)` (Stein, *Harmonic Analysis*, Chapter VIII,
§1.2, Proposition 2, p. 332, whose proof gives `c_k = 5·2^{k−1} − 2`, and its Corollary, p. 334).
For `k = 2` and `φ″ > 1` the constant `10` works:
`|∫_a^b e^{itφ}ψ| ≤ 10|t|^{−1/2}(|ψ(b)| + ∫_a^b |ψ′|)` for real `t ≠ 0` (Kenig–Ponce–Vega, *Indiana
Univ. Math. J.* 40 (1991), Lemma 2.8, p. 43).

- The bounds do not depend on `a, b` or on `φ` beyond the lower bound on `φ^{(k)}`; by rescaling,
  `|φ^{(k)}| ≥ μ > 0` gives `c_k(λμ)^{−1/k}`.

**Checks.**

- `k = 2`, `φ(x) = x²`: `∫_ℝ e^{iλx²} dx = √(π/λ) e^{iπ/4}`, of modulus `√π λ^{−1/2} ≈ 1.772 λ^{−1/2}`;
  the exponent `1/2` is attained.
- `k = 3`, `φ(x) = x³`: `∫_ℝ e^{iλx³} dx = (Γ(1/3)/√3) λ^{−1/3} ≈ 1.547 λ^{−1/3}`, from
  `∫₀^∞ e^{iλx³} dx = (Γ(1/3)/3) e^{iπ/6} λ^{−1/3}`; the exponent `1/3` cannot be improved.

*Needs:* Mathlib's interval integral, integration by parts and the mean value theorem.

### 5.2 Fourier decay of the sphere

Prove: for `d ≥ 2`,
`σ̂₁(ξ) = c_d ∫_{−1}^{1} e^{−2πi|ξ|t} (1 − t²)^{(d−3)/2} dt`, `c_d = Γ(d/2)/(√π Γ((d − 1)/2))`
(SpecialFunctionsHigherSpheres §1.2, `integral_inner_sphereMeasure`, applied to
`t ↦ e^{−2πi|ξ|t}`); the decay `|σ̂(ξ)| ≤ C_d(1 + |ξ|)^{−(d−1)/2}` (Stein, Chapter VIII, §3,
display (26), p. 348; Muscalu–Schlag, Vol. I, Corollary 4.17, p. 89, without the factor `2π` in the
exponent); the leading term
`σ̂₁(ξ) = c_d 2^{(d−1)/2} Γ((d − 1)/2) (2π|ξ|)^{−(d−1)/2} cos(2π|ξ| − (d − 1)π/4) + O(|ξ|^{−(d+1)/2})` as
`|ξ| → ∞`; and the ball growth `σ(B(x, ρ)) ≤ C_d ρ^{d−1}` for all `x ∈ E` and `ρ > 0`. Route for the
decay: split `[−1, 1]` by a smooth partition of unity; after `t = ±(1 − τ)` the endpoint pieces
are `e^{∓2πi|ξ|}∫₀^∞ e^{±2πi|ξ|τ} q(τ) dτ` with `q(τ) = (τ(2 − τ))^{(d−3)/2}η(τ)`, `η` a cut-off
near `0`, and `q(τ) ∼ 2^{(d−3)/2} τ^{(d−1)/2 − 1}`, to which the Fourier analogue of Watson's lemma
applies (AsymptoticExpansions §6.1, `hasAsymptoticExpansion_fourier`); the interior piece decays
faster than any power by integration by parts. Route for the ball growth: the cap
`{y ∈ S^{d−1} : ⟨η, y⟩ > 1 − h}` has `σ₁`-measure `c_d ∫_{1−h}^{1}(1 − t²)^{(d−3)/2} dt ≤ C h^{(d−1)/2}`
(the polar-angle density applied to continuous functions of `⟨η, y⟩` increasing to the indicator
of the open cap, with monotone convergence),
and when `B(x, ρ)` meets the sphere at `y₀`, `B(x, ρ) ∩ S^{d−1}` lies in the cap about `η = y₀`
with `h = 2ρ²`, since `⟨y₀, y⟩ = 1 − |y − y₀|²/2` on the sphere.

- The decay of the Fourier transform of a general smooth compact hypersurface with nonvanishing
  Gaussian curvature (Stein, Chapter VIII, §3.1, Theorem 1, p. 348) is §10.3, by stationary phase;
  the sphere's decay is proved here from its polar-angle formula, which also gives its leading
  term and its ball growth.

**Checks.**

- `d = 3`: `c₃ = 1/2` and `σ̂₁(ξ) = sin(2π|ξ|)/(2π|ξ|)` exactly; the leading term is
  `(1/2)·2·Γ(1)(2π|ξ|)^{−1} cos(2π|ξ| − π/2)`, the same function, and at `|ξ| = k + 1/4` its modulus
  is `1/(2π(k + 1/4))`: the decay rate `|ξ|^{−1} = |ξ|^{−(d−1)/2}` is attained.
- `d = 2`: `c₂ = 1/π`, `σ̂₁(ξ) = J₀(2π|ξ|)`, and the leading term is
  `√(2/π)(2π|ξ|)^{−1/2} cos(2π|ξ| − π/4)`, Bessel's asymptotic for `J₀`.
- A flat piece has no decay: the normalized measure on the disk `{x_d = 0, |x′| ≤ 1}` has Fourier
  transform `1` at every `(0, …, 0, ξ_d)`. Curvature is what the sphere has and a flat surface
  lacks.

*Needs:* SpecialFunctionsHigherSpheres §1.2; AsymptoticExpansions §6.1; Mathlib's
`MeasureTheory.Measure.toSphere`.

### 5.3 Oscillatory integrals with one-dimensional dispersive phases

A phase `φ` is *admissible* (Kenig–Ponce–Vega, p. 38) when `φ ∈ C³(Ω)` is real on a finite union
`Ω ⊆ ℝ` of open intervals, `φ″` vanishes or blows up at only finitely many points of
`Ω̄ ∪ {±∞}`, near each such point `ζ₀` one has `|φ″(ζ)| ≈ |ζ − ζ₀|^{a−2}` (and `|ζ|^{a−2}` near
`±∞`) for some real `a ≠ 0`, and `φ″` changes monotonicity finitely often. Prove: for admissible
`φ` there is `c_φ` with
`|∫_Ω e^{i(tφ(ζ) − xζ)} |φ″(ζ)|^{1/2 + iβ} dζ| ≤ c_φ (1 + |β|) |t|^{−1/2}` for all real `x`, `β` and
`t ≠ 0` (Kenig–Ponce–Vega, Lemma 2.7, p. 42). Route: split `Ω` into finitely many intervals on
which `φ″` is monotone and of one sign, and apply §5.1 with `k = 2` to each, the weight
`|φ″|^{1/2}` compensating the lower bound of `φ″`.

- Polynomials of degree at least `2` are admissible, and so are `ζ ↦ |ζ|^a ζ` for `a > 0`.
- Inversion: on each interval where an admissible `φ` is strictly monotone, its inverse `ψ` is
  admissible, with `ψ″(φ(ζ)) = −φ″(ζ)/φ′(ζ)³` (Kenig–Ponce–Vega, p. 42, in the proof of Theorem 2.5).
  This is the input of §8.4.
- The kernel of the multiplier `|φ″(2πξ)|^{1/2} e^{itφ(2πξ)}`, in the normalization of the
  Conventions, is `(2π)^{−1}∫ e^{i(tφ(ζ) + xζ)} |φ″(ζ)|^{1/2} dζ`, so the lemma is the dispersive
  bound of §8.2 at `θ = 1`.

**Checks.**

- Airy, `φ(ζ) = ζ³`: the substitution `ζ = t^{−1/3}w` turns `∫ e^{i(tζ³ + xζ)} |ζ|^{1/2} dζ` into
  `t^{−1/2}∫ e^{i(w³ + xt^{−1/3}w)} |w|^{1/2} dw`; the factor `t^{−1/3−1/6} = t^{−1/2}` is the one the
  lemma gives.
- `φ(ζ) = ζ` is not admissible (`φ″ = 0` everywhere), and `∫ e^{i(t − x)ζ} dζ = 2πδ(t − x)` does not
  decay in `t`.

*Needs:* §5.1.

### Examples

The acceptance examples of this layer are the Fresnel and cubic integrals, which attain the
exponents of van der Corput's lemma; `σ̂₁` in dimensions `2` and `3` (`J₀` and `sin(2πr)/(2πr)`);
the flat disk as the surface without decay; and the scaling of the Airy kernel.

### Dependencies

AsymptoticExpansions §6.1; SpecialFunctionsHigherSpheres §1.2; Mathlib's interval integrals and
surface measure. Layers 6–8 consume this layer.

## Layer 6: Fourier restriction

### 6.1 Restriction, extension and the trace lemma

For a finite Borel measure `μ` on `E`, the restriction operator `R_μ f = f̂` (from Schwartz
functions to `L²(μ)`) and the extension operator `E_μ g(x) = ∫ e^{2πi⟨x, ξ⟩} g(ξ) dμ(ξ)` (from
`L²(μ)` to bounded continuous functions) are adjoint: `∫ R_μ f · ḡ dμ = ∫ f · conj(E_μ g) dx`.
Prove the `TT*` equivalence: for `1 ≤ p ≤ 2` and `C ≥ 0`, the bound `‖R_μ f‖_{L²(μ)} ≤ C‖f‖_p` for
all Schwartz `f`, the bound `‖E_μ g‖_{p′} ≤ C‖g‖_{L²(μ)}` for all `g ∈ L²(μ)`, and the bound
`‖f ∗ μ^∨‖_{p′} ≤ C²‖f‖_p` for all Schwartz `f`, where `μ^∨ = E_μ 1`, are equivalent
(Muscalu–Schlag, Vol. I, Lemma 11.2, p. 289, and Corollary 11.4, p. 290, for the sphere). Prove the
trace lemma: if `μ(B(x, ρ)) ≤ h(ρ)` for all `x` and `ρ > 0`, then
`∫_{B(x₀, R)} |E_μ g|² ≤ C R^d h(C/R) ‖g‖²_{L²(μ)}` with `C = C(d)` (Mitsis, *Publ. Math. Debrecen*
60 (2002), Theorem 3.1, p. 95), which for the sphere reads
`∫_{B(x₀, R)} |E_σ g|² ≤ C R ‖g‖²_{L²(σ)}` (Agmon–Hörmander, *J. Analyse Math.* 30 (1976),
Theorem 2.1, p. 2).

**Checks.**

- `d = 3`, `g = 1`: `E_σ 1(x) = 2 sin(2π|x|)/|x|`, so
  `∫_{B(0, R)} |E_σ 1|² = 16π∫₀^R sin²(2πr) dr = 8πR − 2 sin(4πR)`, against `‖1‖²_{L²(σ)} = 4π`:
  the ratio grows linearly in `R`, and the factor `R` of the trace lemma cannot be improved.
- Lebesgue measure on the unit ball (`h(ρ) = |B₁|ρ^d`): the bound is uniform in `R`, as Plancherel
  gives directly.

*Needs:* Mathlib's Fourier transform and Fubini; Hölder's inequality.

### 6.2 Restriction for measures with ball growth and Fourier decay

Prove: let `μ` be a finite Borel measure on `E` with `μ(B(x, ρ)) ≤ Aρ^a` for all `x` and
`0 < ρ ≤ 1`, and `|μ̂(ξ)| ≤ B|ξ|^{−β/2}` for `|ξ| ≥ 1`, where `0 < β ≤ a < d`. Then
`‖R_μ f‖_{L²(μ)} ≤ C‖f‖_p` for `1 ≤ p ≤ p_{a,β} = (4d − 4a + 2β)/(4d − 4a + β)`, with `C` depending
only on `d, a, β, A, B, p` and an upper bound `K` for `μ(E)`, uniformly over all such `μ`
(`exists_lintegral_norm_fourier_sq_le`). For `p < p_{a,β}` this is
Mitsis, Theorem 1.2, p. 90 (in extension form, for compactly supported `μ` with the ball bound at
every scale); the endpoint `p = p_{a,β}` is Bak–Seeger, *Math. Res. Lett.* 18 (2011), Theorem 1.1,
p. 768, who prove the stronger Lorentz bound `‖f̂‖_{L²(μ)} ≲ ‖f‖_{L^{p,2}}` with the decay written as
`|ξ|^{−b}`, `b = β/2 ≤ a/2`. Route: by §6.1 it suffices to bound `f ↦ f ∗ μ^∨` from `Lᵖ` to `L^{p′}`;
split `μ^∨` dyadically in `|x|`; the piece at `|x| ≈ 2^j` maps `L¹` to `L^∞` with norm `≲ 2^{−jβ/2}`
by the decay and `L²` to `L²` with norm `≲ 2^{j(d−a)}` by the ball growth; Riesz–Thorin (Tau Ceti
`TauCeti.eLpNorm_le_rpow_mul_rpow_mul_eLpNorm`) and the geometric series give `p < p_{a,β}`, and
Bak–Seeger's interpolation argument gives the endpoint.

- The Lorentz refinement at the endpoint is outside this roadmap (Mathlib has no Lorentz spaces);
  since `p_{a,β} < 2`, the `L^{p,2}` bound implies the stated `Lᵖ` bound.

**Checks.**

- The sphere: `a = β = d − 1` gives `p_{a,β} = (4 + 2(d − 1))/(4 + (d − 1)) = 2(d + 1)/(d + 3)`, the
  Stein–Tomas exponent of §6.3.
- `β → 0` gives `p_{a,β} → 1`: without decay only the trivial bound `‖f̂‖_∞ ≤ ‖f‖₁` survives. At the
  excluded value `a = d` the formula gives `p = 2`, the Plancherel case.

*Needs:* §6.1; Tau Ceti's Riesz–Thorin theorem; Mathlib's Fourier transform of Schwartz
functions.

### 6.3 The Stein–Tomas theorem and the Knapp example

Prove: for `d ≥ 2` and `1 ≤ p ≤ 2(d + 1)/(d + 3)`, `‖f̂‖_{L²(σ)} ≤ C‖f‖_p` for Schwartz `f`,
equivalently `‖E_σ g‖_q ≤ C‖g‖_{L²(σ)}` for `q ≥ 2(d + 1)/(d − 1)`
(`exists_lintegral_sphere_norm_fourier_sq_le`). Route: §5.2 supplies the ball growth and the decay
with `a = β = d − 1`, and §6.2 applies. Sources: Tomas, *Bull. Amer. Math. Soc.* 81 (1975),
p. 477 (the sphere, `p < 2(d + 1)/(d + 3)`); Stein, *Harmonic Analysis*, Chapter IX, §2.1, the
proposition on p. 386 (for compact pieces of hypersurfaces with nonvanishing Gaussian curvature,
the case §10.4 proves, stated as an `Lᵖ → L^q(σ)` bound with `q = ((d − 1)/(d + 1))p′`, which
is `q = 2` at the endpoint); Muscalu–Schlag, Vol. I, Theorem 11.1, p. 288, with the extension form
in Corollary 11.4, p. 290. Prove the converse by the Knapp example: if `‖E_σ g‖_q ≤ C‖g‖_{L²(σ)}`
for all `g`, then `q ≥ 2(d + 1)/(d − 1)` (Muscalu–Schlag, Vol. I, Lemma 11.5, p. 291; Stein, Chapter
IX, §2.1.1, Remark 1, pp. 387–388, in the restriction form for the circle): for the indicator `g` of
a cap of radius `δ`, `‖g‖_{L²(σ)} ≈ δ^{(d−1)/2}`, while `|E_σ g| ≳ δ^{d−1}` on a box of sides
`δ^{−1}` in the `d − 1` tangential directions and `δ^{−2}` in the normal one, of volume
`δ^{−(d+1)}`.

**Checks.**

- The Knapp ratio `‖E_σ g‖_q/‖g‖_{L²(σ)} ≳ δ^{(d−1)/2 − (d+1)/q}` stays bounded as `δ → 0` exactly
  when `q ≥ 2(d + 1)/(d − 1)`; in `d = 3` the threshold is `q = 4` (`p = 4/3`), in `d = 2` it is
  `q = 6` (`p = 6/5`).

*Needs:* §5.2, §6.2.

### 6.4 The paraboloid and the Strichartz estimate

For `f ∈ L²(E)`, `e^{itΔ}f(x) = E_P f̂(x, t)`, where
`E_P g(x, t) = ∫_E g(ξ) e^{2πi(⟨x, ξ⟩ − 2πt|ξ|²)} dξ` is the extension operator of the paraboloid
`{(ξ, −2π|ξ|²)} ⊆ E × ℝ` with the measure lifted from `dξ`. Prove that the restriction estimate
`‖F̂(ξ, −2π|ξ|²)‖_{L²(dξ)} ≤ C‖F‖_{L^{2(d+2)/(d+4)}(E × ℝ)}` for Schwartz `F`, the extension estimate
`‖E_P g‖_{L^{2(d+2)/d}(E × ℝ)} ≤ C‖g‖₂`, and the Strichartz estimate
`‖e^{itΔ}f‖_{L^{2(d+2)/d}(ℝ × E)} ≤ C‖f‖₂` are equivalent with the same constant, and take the last
from PDE §8.2 at the admissible pair `q = r = 2(d + 2)/d` (Strichartz, *Duke Math. J.* 44 (1977),
Theorem 1, Case I, p. 710, in dimension `n = d + 1`, and Corollary 1, p. 711; Muscalu–Schlag,
Vol. I, Theorem 11.6, p. 303). Prove that the exponent is forced: if
`‖E_P g‖_{L^q(E × ℝ)} ≤ C‖g‖₂` for all `g` supported in the unit ball, then `q ≥ 2(d + 2)/d`, and if
it holds for all `g ∈ L²`, then `q = 2(d + 2)/d` (Strichartz's dilation argument, p. 711).

**Checks.**

- Knapp for the paraboloid: for `g` the indicator of a ball of radius `δ`, `‖g‖₂ ≈ δ^{d/2}` and
  `|E_P g| ≳ δ^d` on a box of sides `δ^{−1}` in space and `δ^{−2}` in time, so the ratio is
  `≳ δ^{d/2 − (d+2)/q}`, bounded exactly when `q ≥ 2(d + 2)/d`.
- Scaling: `g(·/λ)` has `‖g(·/λ)‖₂ = λ^{d/2}‖g‖₂` and `E_P(g(·/λ))(x, t) = λ^d E_P g(λx, λ²t)`, of
  `L^q` norm `λ^{d − (d+2)/q}‖E_P g‖_q`; equality of the powers forces `q = 2(d + 2)/d`. In `d = 1`
  this is `‖e^{it∂ₓ²}f‖_{L⁶} ≲ ‖f‖₂`, in `d = 2` the `L⁴` estimate.

*Needs:* §6.1; PDE §8.2; Mathlib's Fourier transform on `E × ℝ`.

### Examples

The acceptance examples of this layer are the trace computation for the sphere in `d = 3`, the
exponent bookkeeping that turns the measure theorem into the Stein–Tomas exponent, and the two
Knapp examples, for the sphere and for the paraboloid.

### Dependencies

Layer 5; PDE §8.2; Tau Ceti's Riesz–Thorin theorem. Layer 7 consumes §6.1, and §10.4 consumes
§6.2.

## Layer 7: local smoothing

### 7.1 Local smoothing for dispersive groups in E

Fix orthonormal coordinates on `E`. Let `φ` be real and `C¹` on an open set `Ω ⊆ E` with
`∇φ ≠ 0` on `Ω`, and let `N` bound the number of solutions of `φ(ζ) = c` on every line parallel
to a coordinate axis, for every `c`. For Schwartz `f` with `f̂` supported in `Ω/2π`, put
`W_φ(t)f(x) = ∫ e^{2πi⟨x, ξ⟩} e^{itφ(2πξ)} f̂(ξ) dξ`. Prove: for `d ≥ 2`,
`∫_{B(x₀, R)} ∫_ℝ |W_φ(t)f(x)|² dt dx ≤ C N R ∫ |f̂(ξ)|² |∇φ(2πξ)|^{−1} dξ` for every ball, `C`
depending on `d` only; and for `d = 1`,
`sup_x ∫_ℝ |W_φ(t)f(x)|² dt ≤ C N ∫ |f̂(ξ)|² |φ′(2πξ)|^{−1} dξ` (Kenig–Ponce–Vega, *Indiana Univ.
Math. J.* 40 (1991), Theorem 4.1, pp. 54–55). The Schrödinger case `φ(ζ) = −|ζ|²`, `N = 2`,
`|∇φ(2πξ)| = 4π|ξ|`, applied to `D^{1/2}f`, is
`∫_ℝ ∫_{B(x₀, R)} |D^{1/2} e^{itΔ} f|² dx dt ≤ C R ‖f‖₂²`
(`exists_lintegral_lintegral_ball_rieszSchrodinger_le`, where `D^σ e^{itΔ} f` is the inverse Fourier
integral `rieszSchrodinger σ t f`). Route: Plancherel in `t` after the change
of variables `c = φ(ζ)` along coordinate lines, and for `φ = −|ζ|²` the trace lemma of §6.1 on the
spheres `|ζ| = ρ` in polar coordinates.

- The dual estimate: for `F` supported in `ℝ × B(x₀, R)`,
  `‖∫_ℝ D^{1/2} e^{−isΔ} F(s) ds‖₂ ≤ C R^{1/2} ‖F‖_{L²(ℝ × B(x₀, R))}`, by duality.
- For a real, locally bounded symbol `p`, continuously differentiable for large `|ξ|`, with
  `|∂_j p(ξ)| ≥ c(1 + |ξ|)^{m−1}|ξ_j|/|ξ|` for every `j` and large `|ξ|`, where `m > 1`, the group
  `S_p(t)` with symbol `e^{itp(2πξ)}` gains `(m − 1)/2` derivatives locally in space and time:
  `∫_{−T}^{T} ∫_{|x| ≤ R} |(1 − Δ)^{(m−1+2s)/4} S_p(t)u₀|² dx dt ≤ C(s, T, R)‖u₀‖²_{H^{s,2}}` for
  `s ≥ −(m − 1)/2` (Constantin–Saut, *J. Amer. Math. Soc.* 1 (1988), Theorem 2.1, p. 422, under
  their hypotheses (0.4) and (0.6), p. 414, for the cut-offs `χ₀(t)χ₁(x₁)⋯χ_d(x_d)` with
  `χ_j ∈ C_c^∞(ℝ)`, which dominate the indicator when each `χ_j` is `1` on `[−T, T]` or
  `[−R, R]`). Here
  `(1 − Δ)^{1/2}` is the multiplier `(1 + 4π²|ξ|²)^{1/2}`, as Constantin–Saut write it, not `J`: the
  norm on the left is local, so the two are not interchangeable there.

**Checks.**

- `d = 1`, `f̂` supported in `ξ > 0`: `φ(ζ) = −ζ²` is injective there, and the change of variables
  `c = 4π²ξ²` with Plancherel in `t` gives exactly
  `∫_ℝ |D^{1/2} e^{it∂ₓ²} f(x)|² dt = ∫ (2π|ξ|)|f̂(ξ)|² (4π|ξ|)^{−1} dξ = ‖f‖₂²/2` at every `x`; for
  general `f` the two half-lines give `sup_x ∫ |D^{1/2} e^{it∂ₓ²} f(x)|² dt ≤ ‖f‖₂²`.
- Scaling ties the gain to the power of `R`: for a bound
  `∫_ℝ ∫_{B(0, R)} |D^a e^{itΔ} f|² ≤ C R^b ‖f‖₂²`, the identity
  `D^a e^{itΔ} f_λ (x) = λ^a (D^a e^{iλ²tΔ} f)(λx)` for `f_λ = f(λ·)` turns the bound for `f` on
  `B(0, λR)` into one for `f_λ` on `B(0, R)` with the extra factor `λ^{2a+b−2}`, so dilation
  forces `2a + b = 2` and allows `a = 0`, `b = 2` as well. The half-line identity above, which with
  `D^a` reads `(1/2)∫ (2π|ξ|)^{2a−1}|f̂|²`, is comparable to `‖f‖₂²` only for `a = 1/2`; together they
  pin `a = 1/2` and `b = 1`.

*Needs:* §6.1 (trace lemma); Mathlib's Fourier transform and polar coordinates; for the
Constantin–Saut form, Layer 1's `J^s`.

### Examples

The acceptance examples of this layer are the half-line identity `‖f‖₂²/2` on the line, and the
scaling relation `2a + b = 2`, which with that identity fixes the half derivative and the factor
`R`.

### Dependencies

§6.1; Layer 1. The downstream Cauchy theory consumes this layer.

## Layer 8: dispersive groups on the line

### 8.1 The groups

For a real measurable `φ` on `ℝ`, `U_φ(t)` (symbol `e^{itφ(2πξ)}`) is a strongly continuous
unitary group on `L²(ℝ)`. For `φ(ζ) = ζ³` it is the Airy group `W(t) = e^{−t∂ₓ³}`; on Schwartz
functions `W(t)f` is the inverse Fourier integral `rieszAiry 0 t f`, and more generally
`D^σ W(t)f` is `rieszAiry σ t f`. Prove: `W(t)` maps `𝓢(ℝ)` to itself, `u(t) = W(t)f` solves
`∂_t u + ∂ₓ³u = 0` with `u(0) = f`, `W(t)` commutes with `D^σ` and with translations, and
`W(t)(f(λ·)) = (W(λ³t)f)(λ·)` for `λ > 0`.

**Checks.**

- The kernel: for `t > 0`, `W(t)f = K_t ∗ f` with `K_t(x) = (3t)^{−1/3} Ai(x(3t)^{−1/3})`, since
  `K_t(x) = (2π)^{−1}∫ e^{i(tζ³ + xζ)} dζ` and the substitution `ζ = (3t)^{−1/3}w` gives Airy's
  integral `(2π)^{−1}∫ e^{i(w³/3 + yw)} dw = Ai(y)`; the decay `|K_t| ≤ C t^{−1/3}` is the cubic case of
  §5.1, and with the symbol `e^{−it(2πξ)³}` the kernel would be `K_t(−x)`.

*Needs:* Mathlib's Fourier transform on Schwartz space and `SchwartzMap.fourierMultiplierCLM`
(the symbol `e^{itφ(2πξ)}` has temperate growth for polynomial `φ`).

### 8.2 Dispersive and Strichartz estimates

Let `Φ_γ` be the Fourier multiplier with symbol `|φ″(2πξ)|^{γ/2}`. Prove, for an admissible phase
`φ` (§5.3) and `0 ≤ θ ≤ 1`, the dispersive estimate
`‖Φ_θ U_φ(t) f‖_{2/(1−θ)} ≤ C|t|^{−θ/2}‖f‖_{2/(1+θ)}` (Kenig–Ponce–Vega, Theorem 2.2, p. 39) and the
Strichartz estimate `‖Φ_{θ/2} U_φ(t) f‖_{L^{4/θ}_t L^{2/(1−θ)}_x} ≤ C‖f‖₂` (Theorem 2.1, pp. 38–39),
together with its inhomogeneous form
`‖∫_ℝ Φ_θ U_φ(t − s) F(s) ds‖_{L^{4/θ}_t L^{2/(1−θ)}_x} ≤ C‖F‖_{L^{(4/θ)′}_t L^{(2/(1−θ))′}_x}` (the same theorem,
displays (2.4)–(2.5)). For the Airy
group these are `‖D^{θ/4} W(t)f‖_{L^{4/θ}_t L^{2/(1−θ)}_x} ≤ C‖f‖₂` and, combining the case
`θ = 2/3` with Sobolev's inequality of order `1/24` in `x` and in `t`,
`‖W(t)f‖_{L⁸(ℝ²)} ≤ C‖f‖₂` (Theorem 2.4, p. 40, and its proof); the case `θ = 1/2` with Sobolev's
inequality of order `1/8` in `x` alone (`1/4 − 1/8 = 1/8`) gives it as well. Route: the `θ = 1`
dispersive bound is §5.3; Stein's analytic interpolation in the exponent of the weight
(PseudodifferentialOperators §5.3) gives `0 < θ < 1`; the time-pairing argument of PDE §8.1, with
its fractional integration in time (the one-dimensional Hardy–Littlewood–Sobolev inequality),
gives the Strichartz bound.

**Checks.**

- Scaling at `θ = 1` for Airy: for `f_λ = f(λ·)`, `D^{1/4}W(t)f_λ(x) = λ^{1/4}(D^{1/4}W(λ³t)f)(λx)`,
  so `‖D^{1/4}W(t)f_λ‖_{L⁴_t L^∞_x} = λ^{1/4−3/4}‖D^{1/4}W(t)f‖_{L⁴_t L^∞_x} = λ^{−1/2}‖·‖`, the same
  power as `‖f_λ‖₂ = λ^{−1/2}‖f‖₂`. The `L⁸` estimate balances the same way:
  `‖W(t)f_λ‖_{L⁸(ℝ²)} = λ^{−(1+3)/8}‖W(t)f‖_{L⁸}`.

*Needs:* §5.1, §5.3; PDE §8.1 (time-pairing engine, with the one-dimensional
Hardy–Littlewood–Sobolev inequality); PseudodifferentialOperators §5.3 (Stein's analytic-family
interpolation).

### 8.3 The sharp Kato smoothing identity

Prove: for `φ ∈ C¹(ℝ)` strictly monotone with `φ′ ≠ 0` almost everywhere,
`∫_ℝ |U_φ(t)f(x)|² dt = ∫ |f̂(ξ)|² |φ′(2πξ)|^{−1} dξ` at every `x ∈ ℝ` (Kenig–Ponce–Vega, Theorem 4.1
and identity (4.4), pp. 54–55, and Remark (b), p. 55, which treats `φ(ζ) = |ζ|^a ζ`); for an
admissible `φ` with `m` intervals of monotonicity,
`sup_x ∫_ℝ |U_φ(t)f(x)|² dt ≤ m ∫ |f̂(ξ)|² |φ′(2πξ)|^{−1} dξ`. For the Airy group, applied to `∂ₓf`:
`∫_ℝ |∂ₓ e^{−t∂ₓ³} f(x)|² dt = ‖f‖₂²/3` for every `x` (`lintegral_norm_deriv_rieszAiry_sq`). This is
the sharp global form of Kato's local smoothing for the Korteweg–de Vries equation (Kato, *On the
Cauchy problem for the (generalized) Korteweg–de Vries equation*, §6). Route: substitute
`c = φ(2πξ)` and apply Plancherel in `t`; the Jacobian `2π|φ′(2πξ)|` cancels the `2π` of Plancherel
for `∫ e^{itc}(·) dc`.

**Checks.**

- Airy: `∂ₓf` has `(∂ₓf)^ = 2πiξ f̂` and `φ′(2πξ) = 3(2πξ)²`, so the right side is
  `∫ 4π²ξ²|f̂|²/(3 · 4π²ξ²) dξ = ‖f̂‖₂²/3 = ‖f‖₂²/3`. The constant is `1/3` for the symbol `e^{it(2πξ)³}`
  and for every normalization of the Fourier transform, since both sides are defined without it.
- Schrödinger on the line (`φ(ζ) = −ζ²`, `m = 2`): applied to `D^{1/2}f` the bound is `‖f‖₂²`, with
  equality `‖f‖₂²/2` when `f̂` is supported in a half-line (Layer 7's Check).

*Needs:* Mathlib's Fourier transform on `L²(ℝ)`, change of variables and Plancherel.

### 8.4 Maximal function estimates

Prove: for an admissible `φ`,
`(∫_ℝ sup_t |U_φ(t)f(x)|⁴ dx)^{1/4} ≤ C (∫ |f̂(ξ)|² |φ′(2πξ)/φ″(2πξ)|^{1/2} dξ)^{1/2}` (Kenig–Ponce–Vega,
Theorem 2.5, p. 41). For the Airy group `φ′/φ″ = ζ/2`, so
`‖sup_t |e^{−t∂ₓ³} f|‖_{L⁴(ℝ)} ≤ C‖D^{1/4} f‖₂` (`exists_lintegral_iSup_rieszAiry_le`); for `e^{it∂ₓ²}`,
`φ′/φ″ = ζ` and the same bound holds (Remark (f), p. 56). Route (Kenig–Ponce–Vega, p. 42): on each
interval where `φ` is strictly monotone, the substitution `c = φ(ζ)` exchanges the roles of `x` and
`t`, `U_φ(t)f(x) = U_ψ(x)g(t)` with `ψ = φ^{−1}`, admissible by §5.3, and `ĝ` explicit; the
supremum over `t` and the `L⁴` norm in `x` are then the `L⁴_x L^∞_t` Strichartz norm of the group
`U_ψ` at `θ = 1` (§8.2), and `ψ″(φ(ζ)) = −φ″(ζ)/φ′(ζ)³` turns its weight `|ψ″|^{1/4}` into the weight
`|φ′/φ″|^{1/4}` on `f̂`.

**Checks.**

- Scaling: `sup_t |W(t)f_λ|(x) = sup_t |W(t)f|(λx)`, so the left side is multiplied by `λ^{−1/4}`, and
  `‖D^{1/4}f_λ‖₂ = λ^{1/4−1/2}‖D^{1/4}f‖₂`: the exponent `1/4` is forced.
- Interpolation: for `e^{it∂ₓ²}`, the smoothing bound `sup_x ‖·‖_{L²_t} ≲ ‖D^{−1/2}f‖₂` of §8.3 and the
  maximal bound `‖·‖_{L⁴_x L^∞_t} ≲ ‖D^{1/4}f‖₂` interpolate at `θ = 2/3` to `L⁶_{x,t}` with
  regularity `(1/3)(−1/2) + (2/3)(1/4) = 0`, which is the Strichartz estimate `‖e^{it∂ₓ²}f‖_{L⁶} ≲ ‖f‖₂`
  of §6.4.

*Needs:* §5.3 (admissibility of the inverse phase), §8.2 (the `θ = 1` Strichartz estimate);
Mathlib's change of variables on intervals.

### Examples

The acceptance examples of this layer are the Airy kernel `(3t)^{−1/3}Ai(x(3t)^{−1/3})`, Kato's
constant `1/3`, the scaling of the `L⁸` and maximal estimates, and the interpolation of smoothing
and maximal bounds into the `L⁶` Strichartz estimate.

### Dependencies

Layer 5; PDE §8.1, with its one-dimensional Hardy–Littlewood–Sobolev inequality;
PseudodifferentialOperators §5.3. The Korteweg–de Vries theory downstream consumes this layer.

## Layer 9: the bilinear refinement of the Strichartz estimate

### 9.1 Free solutions with separated frequencies

Prove: if `f̂` vanishes outside `|ξ| ≤ M` and `ĝ` vanishes inside `|ξ| < N`, with `0 < M ≤ N`, and
`4M ≤ N` when `d = 1`, then
`‖e^{itΔ}f · e^{itΔ}g‖_{L²(ℝ × E)} ≤ C (M^{d−1}/N)^{1/2} ‖f‖₂ ‖g‖₂`, `C = C(d)`
(`exists_lintegral_lintegral_mul_rieszSchrodinger_le`). For dyadic blocks `P_M f`, `P_N g` this is
Killip–Visan, Theorem 4.18, p. 43, who credit Bourgain, *Int. Math. Res. Not.* 1998, Lemma 111,
p. 270, for `d = 2`, and Colliander–Keel–Staffilani–Takaoka–Tao, *Ann. of Math.* 167 (2008),
Lemma 3.4, for general `d`; the stated form follows by summing the dyadic pieces (a geometric
series in the frequencies of `f` when `d ≥ 2`; in `d = 1` the separation `|ξ₁ − ξ₂| ≥ 3N/4`
enters directly). Route
(the proof of Killip–Visan's Theorem 4.18): when `N ≥ 4M`, split the support of `ĝ` into finitely
many sectors, rotate each so that `|ξ₁ − η₁| ≳ N` for `ξ` in the support of `f̂` and `η` in the
sector, and in the Plancherel identity for the square of the left side change variables by
`(ξ, η) ↦ (ξ + η, |ξ|² + |η|², ξ₂, …, ξ_d)`, whose Jacobian is `2|ξ₁ − η₁| ≳ N`, the variables
`ξ₂, …, ξ_d` ranging over a set of measure `≲ M^{d−1}`; when `d ≥ 2` and `M ≤ N < 4M`, Hölder's
inequality with the Strichartz estimate at the admissible pair `(4, 2d/(d − 1))` for `e^{itΔ}g` and
Bernstein's inequality from `L^{2d/(d−1)}` to `L^{2d}` for `e^{itΔ}f` give the factor
`M^{(d−2)/2} ≲ (M^{d−1}/N)^{1/2}`. Prove also the form without frequency supports: for `d ≥ 2`,
`δ > 0`, a time interval `I`, `t₀ ∈ I` and `u, v ∈ C(I; L²(E))` for which the right side is finite,
`‖uv‖_{L²(I × E)} ≤ C(δ)(‖u(t₀)‖_{Ḣ^{−1/2+δ}} + ‖(i∂_t + Δ)u‖_{L¹_t Ḣ^{−1/2+δ}})(‖v(t₀)‖_{Ḣ^{(d−1)/2−δ}} + ‖(i∂_t + Δ)v‖_{L¹_t Ḣ^{(d−1)/2−δ}})`,
with `‖h‖_{Ḣ^a} = ‖D^a h‖₂` and `(i∂_t + Δ)u` taken in the sense of distributions
(Colliander–Keel–Staffilani–Takaoka–Tao, §3.2, Lemma 3.4); route: Duhamel's formula (PDE §8.2),
Minkowski's inequality in time, and the free estimate in dyadic pieces summed with the room `δ`.

**Checks.**

- `d = 1`: Plancherel gives exactly
  `‖e^{itΔ}f · e^{itΔ}g‖₂² = (4π)^{−1} ∫∫ |f̂(ξ₁)|² |ĝ(ξ₂)|² |ξ₁ − ξ₂|^{−1} dξ₁ dξ₂` when
  `(ξ₁, ξ₂) ↦ (ξ₁ + ξ₂, ξ₁² + ξ₂²)` is injective on the product of the supports, as it is when
  `|ξ₁| ≤ M < N ≤ |ξ₂|`; with `4M ≤ N`, `|ξ₁ − ξ₂| ≥ 3N/4` and the constant is at most `(3πN)^{−1}`.
  For `f = g` with `f̂ = 1_{[0,1]}` the double integral diverges on the diagonal: comparable
  frequencies give no bound in `d = 1`.
- `d = 2`, `M = N`: the bound is `C‖f‖₂‖g‖₂`, the `L⁴_{t,x}` Strichartz estimate of PDE §8.2
  (`q = r = 4` is admissible in `d = 2`) combined with Hölder's inequality.
- Scaling: replacing `f, g` by `f(λ·), g(λ·)` multiplies the frequencies by `λ`, the left side
  squared by `λ^{−d−2}`, and `M^{d−1}N^{−1}‖f‖₂²‖g‖₂²` by `λ^{d−2}λ^{−2d} = λ^{−d−2}`.
- The room `δ > 0` in the form without supports is needed: at `δ = 0` the estimate holds for
  dyadically localized data but fails for general data (Colliander–Keel–Staffilani–Takaoka–Tao,
  Remark 3.5).

*Needs:* Layer 1 (blocks); PDE §7.1 (Bernstein's inequality) and PDE §8.2 (the Strichartz estimate
at `(4, 2d/(d − 1))`, and Duhamel's formula for the form without supports); Mathlib's Fourier
transform in `(t, x)`, Plancherel and the change-of-variables formula for injective
differentiable maps.

### 9.2 Solutions with forcing

Prove: for a time interval `I`, `t₀ ∈ I`, and `u, v ∈ C(I; L²(E))` whose spatial Fourier transforms
vanish, at every time, inside `|ξ| < N` for `u` and outside `|ξ| ≤ M` for `v`, with `M` and `N` as in
§9.1 and `(i∂_t + Δ)u`, `(i∂_t + Δ)v` taken in the sense of distributions,
`‖uv‖_{L²(I × E)} ≲ (M^{d−1}/N)^{1/2}(‖u(t₀)‖₂ + ‖(i∂_t + Δ)u‖_{L^{2(d+2)/(d+4)}(I × E)})(‖v(t₀)‖₂ + ‖(i∂_t + Δ)v‖_{L^{2(d+2)/(d+4)}(I × E)})`
(Killip–Visan, Corollary 4.19, p. 44, stated with the projections `P_{≥N}` and `P_{≤M}`). Route:
Duhamel's formula (PDE §8.2) writes `u` and `v` as free solutions plus forcing terms in the dual
Strichartz space; the free parts are §9.1, and the forcing terms are handled as in the proof that
Killip–Visan cite for the corollary (Visan, *Duke Math. J.* 138 (2007), Lemma 2.5, written for
`d ≥ 2`; on the line the same argument runs on the separated frequencies of §9.1 with `4M ≤ N`).

*Needs:* §9.1; PDE §8.2 (Duhamel solutions and the inhomogeneous Strichartz estimate with dual
forcing).

### Examples

The acceptance examples of this layer are the exact one-dimensional formula with its constant
`(3πN)^{−1}`, its divergence at comparable frequencies, the reduction to the `L⁴` Strichartz
estimate in `d = 2`, and the scaling balance.

### Dependencies

Layer 1; PDE §8.2. Critical and scattering theory downstream consumes this layer.

## Layer 10: stationary phase and curved hypersurfaces

### 10.1 Quadratic phases

In §10.1–§10.2, `E` may have any dimension `d ≥ 0`, since §10.3 applies them on `F` and its
subspaces. Let `Q` be a self-adjoint invertible linear map of `E`. Prove: for Schwartz `a` and
`t > 0`,
`∫ e^{it⟨Qx, x⟩/2}a(x) dx = (2π/t)^{d/2}|det Q|^{−1/2}e^{iπ sgn Q/4} ∫ e^{−2π²i⟨Q^{−1}ξ, ξ⟩/t}â(ξ) dξ`,
and, for every `N ≥ 0`,
`∫ e^{it⟨Qx, x⟩/2}a(x) dx = (2π/t)^{d/2}|det Q|^{−1/2}e^{iπ sgn Q/4}(Σ_{j<N} (j!)^{−1}(i/(2t))^j(Δ_Q^j a)(0) + R_N(t))`,
where `Δ_Q = Σ_{k,l} q_{kl}∂_k∂_l` with `(q_{kl})` the matrix of `Q^{−1}` in orthonormal
coordinates, and `|R_N(t)| ≤ (N!)^{−1}(2π²‖Q^{−1}‖/t)^N ∫ |ξ|^{2N}|â(ξ)| dξ`. Route: in an
orthonormal eigenbasis of `Q` (Mathlib's `LinearMap.IsSymmetric.eigenvectorBasis`, eigenvalues
`μ_k`) the Gaussian factor splits into one-dimensional factors; damp each by `e^{−πεx_k²}`, take the
Fourier transform of `e^{−πbx²}` with `b = ε − itμ_k/(2π)`, `Re b > 0`, from Mathlib's
`fourierIntegral_gaussian`, pair with `a` by Parseval (`SchwartzMap.integral_fourier_smul_eq`), and
let `ε → 0` by dominated convergence, the transforms being bounded by `|b|^{−1/2}`; the principal
square roots of the `b` give `|det Q|^{−1/2}e^{iπ sgn Q/4}`. The expansion follows from
`|e^{iu} − Σ_{j<N}(iu)^j/j!| ≤ |u|^N/N!` for real `u` and `∫ ξ^α â(ξ) dξ = (2πi)^{−|α|}∂^α a(0)`.
Sources: Muscalu–Schlag, Vol. I, Lemma 12.12 with (12.18)–(12.20), pp. 326–327 (`Q` a multiple of
the identity, by the same Fourier route); Stein, Chapter VIII, §5.1 (a)–(b), p. 355 (the expansion
for the phases `|x|²` and `⟨Ax, x⟩`).

**Checks.**

- `d = 1`, `Q = q > 0`, `a(x) = e^{−πx²}` (so `â = a`): both sides equal `(1 − itq/(2π))^{−1/2}`
  (principal branch), and the bracket is `(1 + 2πi/(tq))^{−1/2} = 1 − iπ/(tq) + O(t^{−2})`, whose
  first-order term is the term `j = 1`, `(i/(2tq))a″(0) = −iπ/(tq)`.
- Stein's §5.1 prints other constants (Stein's `n` is `d`): (a) gives
  `a_j = (iπ)^{n/2}(i^j/j!)(Δ^jψ)(0)` for the phase `λ|x|²`, where the formula above (with `Q = 2I`,
  `t = λ`) gives `(iπ)^{n/2}((i/4)^j/j!)(Δ^jψ)(0)`; the exact value
  `∫ e^{iλx²}e^{−x²} dx = (π/(1 − iλ))^{1/2}` has `a₁/a₀ = −i/2`, which confirms `(i/4)^j`. (b)
  gives `a_j = (iπ/det A)^{n/2}(i^j/j!)(Δ_A^jψ)(0)` for the phase `λ⟨Ax, x⟩`, where the formula
  (with `Q = 2A`, so `Δ_Q = Δ_A/2`) gives
  `π^{n/2}|det A|^{−1/2}e^{iπ sgn A/4}((i/4)^j/j!)(Δ_A^jψ)(0)`; for `A = 2I` in `n = 2` the
  substitution `x ↦ x/√2` confirms `|det A|^{−1/2}`, and `A = I` reduces (b) to (a).
  Muscalu–Schlag's (12.19) agrees with the formula above.
- `Q = −I`: the factor `e^{−iπd/4}` is the complex conjugate of that for `Q = I`, as conjugating
  the integral of a real `a` requires.

*Needs:* Mathlib's `fourierIntegral_gaussian`, `SchwartzMap.integral_fourier_smul_eq` and
`LinearMap.IsSymmetric.eigenvectorBasis`.

### 10.2 Stationary phase

Let `φ` be real and smooth on `E`, `a` smooth with compact support, and `x₀` a nondegenerate
critical point of `φ` and the only critical point of `φ` in the support of `a`; put `H = D²φ(x₀)`.
Prove: for `t ≥ 1`,
`|∫ e^{itφ}a − e^{itφ(x₀)}(2π/t)^{d/2}|det H|^{−1/2}e^{iπ sgn H/4}a(x₀)| ≤ Ct^{−d/2−1}`, with `C`
depending on `φ` and `a` (`exists_norm_integral_cexp_mul_sub_le`); and, for every `N`,
`∫ e^{itφ}a = e^{itφ(x₀)}t^{−d/2}(Σ_{j<N} c_j t^{−j} + O(t^{−N}))`, with
`c₀ = (2π)^{d/2}|det H|^{−1/2}e^{iπ sgn H/4}a(x₀)` and each `c_j` determined by finitely many
derivatives of `φ` and `a` at `x₀`. Sources: Stein, Chapter VIII, §2.3, Proposition 6 with (21) and
the Note after it, p. 344 (for `a` supported near `x₀`); Muscalu–Schlag, Vol. I, Lemma 4.15 with
(4.18)–(4.19), p. 87 (the bound `O(t^{−d/2})`, without the leading coefficient). Route: a cut-off
`χ` equal to `1` near `x₀` splits `a`. Without a critical point in the support of `a`, the integral
is `O(t^{−N})` for every `N` by Tau Ceti's non-stationary phase
(`TauCeti.exists_one_add_norm_pow_mul_norm_integral_fourierChar_le`, with `Φ = φ` and the covector
`s ↦ −ts/(2π)`; Stein, Chapter VIII, §2.1, Proposition 4, p. 341; Muscalu–Schlag, Vol. I, Lemma
4.14, p. 86), and this applies to `(1 − χ)a`. Near `x₀`, Tau Ceti's local Morse lemma
(`TauCeti.IsNondegenerateCriticalPoint.exists_morse_chart_of_contDiffOn`) gives a smooth chart `ψ`
with `ψ(x₀) = 0` and `φ = φ(x₀) + ½H(ψ, ψ)` on its source, which contains the support of `χ`;
differentiating twice at `x₀` gives `H(Dψ(x₀)v, Dψ(x₀)w) = H(v, w)`, so `|det Dψ(x₀)| = 1`.
Mathlib's change of variables (`MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`) turns
`∫ e^{itφ}χa` into `e^{itφ(x₀)}` times the integral of §10.1 with `Q` the self-adjoint map of `H`
and the amplitude `b = ((χa) ∘ ψ^{−1})|det Dψ^{−1}|`, smooth with compact support and
`b(0) = a(x₀)`; §10.1 with `N = 1` bounds the rest by a multiple of `t^{−d/2−1}∫ |ξ|²|b̂(ξ)| dξ`,
and with general `N` gives the expansion. The Morse index of `H` is `TauCeti.morseIndex φ x₀`.

- *Uniform version.* Let `φ(p, x)` be real and smooth and `a(p, x)` smooth on `P × E`, `P` a
  finite-dimensional real normed space, and let `x₀` be a nondegenerate critical point of
  `φ(p₀, ·)`. There are a connected neighborhood `U` of `p₀`, a neighborhood `V` of `x₀` and a
  smooth `x : U → V` such that `x(p)` is the only critical point of `φ(p, ·)` in `V`, nondegenerate,
  with Morse index constant on `U`; if the supports of the `a(p, ·)` lie in a fixed compact subset
  of `V`, the bound above holds with `x(p)` in place of `x₀`, uniformly for `p` in compact subsets
  of `U`. Route: Mathlib's implicit function theorem (`ContDiffAt.contDiffAt_implicitFunction`)
  applied to `∇ₓφ(p, x) = 0` gives `x(p)`; Tau Ceti's parametric Morse lemma
  (`TauCeti.exists_parametric_morse_chart`), applied to `(p, v) ↦ φ(p, x(p) + v)` after a cut-off in
  `p`, gives a chart depending smoothly on `p`; Tau Ceti's critical-point continuation
  (`TauCeti.IsNondegenerateCriticalPoint.exists_contDiffAt_criticalPoint_continuation`) gives the
  uniqueness and the constant index; and §10.1's remainder depends on finitely many derivatives of
  the amplitude, continuously in `p`. Where `φ(p, ·)` has no critical point on the support of
  `a(p, ·)`, the integral is `O(t^{−N})` uniformly in `p` by Tau Ceti's parametric non-stationary
  phase (`TauCeti.exists_forall_abs_pow_mul_norm_integral_le`). This is the form §10.3 uses.

**Checks.**

- `φ(x) = ⟨Qx, x⟩/2` is the phase of §10.1: `H = Q`, and the leading term is §10.1's term `j = 0`.
- `d = 1`, `φ(x) = x²`, `a = 1` near `0`: the leading term `(2π/t)^{1/2}2^{−1/2}e^{iπ/4}` is
  `(π/t)^{1/2}e^{iπ/4}`, the Fresnel value of `∫_ℝ e^{itx²} dx` in the Checks of §5.1.
- Nondegeneracy is needed: `φ(x) = x³` has a degenerate critical point at `0`, and its integrals
  decay only like `t^{−1/3}` (§5.1), slower than `t^{−1/2}`.
- `φ(x) = −|x|²/2`: Morse index `d`, signature `−d`, and the factor `e^{−iπd/4}`.
- `d = 0`: `E = {0}`, the integral is `e^{itφ(0)}a(0)`, and the leading term is the same, with
  `det H = 1` (the empty determinant); the remainder is `0`.

*Needs:* §10.1; Tau Ceti's local and parametric Morse lemmas, critical-point continuation and
non-stationary phase; Mathlib's change of variables and implicit function theorem.

### 10.3 Fourier decay of curved hypersurfaces

Let `Γ(y) = Ly + g(y)e` be a graph piece and `ψ` smooth with compact support on `F`, with
`μ_ψ`, `ν` and the shape operator `S_ν` as in the Conventions. Prove the curvature identities
`det S_ν(y) = det D²g(y)/(1 + |∇g(y)|²)^{(d+1)/2}` and `rank S_ν(y) = rank D²g(y)`, from
`B(v, w) = D²g(y)(v, w)(e − L∇g(y))/(1 + |∇g(y)|²)` for Tau Ceti's second fundamental form `B`
(`TauCeti.secondFundamentalForm`) and the induced metric `⟨v, w⟩ + ⟨∇g(y), v⟩⟨∇g(y), w⟩` of
determinant `1 + |∇g(y)|²`; so `D²g(y)` is invertible exactly where the Gaussian curvature is
nonzero, and its rank is the number of nonzero principal curvatures (Stein, Chapter VIII, §3.1,
p. 348, for a graph with horizontal tangent plane). Prove:

- (a) if `D²g(y)` is invertible for every `y` in the support of `ψ`, then
  `|μ̂_ψ(ξ)| ≤ C(1 + |ξ|)^{−(d−1)/2}` for all `ξ` (`exists_norm_integral_graph_le`; Stein, Chapter
  VIII, §3.1, Theorem 1 with (27), p. 348, and its proof, pp. 349–350; Muscalu–Schlag, Vol. I,
  Corollary 4.16, p. 88);
- (b) if `D²g(y)` has rank at least `k` for every `y` in the support of `ψ`, then
  `|μ̂_ψ(ξ)| ≤ C(1 + |ξ|)^{−k/2}` (`exists_norm_integral_graph_le_of_le_finrank_range`; Stein,
  Chapter VIII, §5.8, p. 361, which credits Littman);
- (c) under (a), with `μ_ψ = ψ̃ dσ_S`: for each unit vector `ω`, the points `x₁, …, x_m` of
  `Γ(supp ψ)` at which `ω` is normal to `S` are finitely many, and
  `μ̂_ψ(rω) = r^{−(d−1)/2}Σ_j e^{−2πir⟨x_j, ω⟩}|K(x_j)|^{−1/2}e^{iπs_j/4}ψ̃(x_j) + O(r^{−(d+1)/2})`
  as `r → ∞`, where `s_j` is the signature of the form `(v, w) ↦ −⟨ω, B(v, w)⟩` at `x_j` (Stein,
  Chapter VIII, §5.7, p. 360, for a support small enough to hold one such point, with `s_j` equal to
  minus the excess of positive over negative principal curvatures in the direction of `ω`).

On every closed cone of directions `ξ` normal to `S` at no point of `Γ(supp ψ)`,
`μ̂_ψ(ξ) = O(|ξ|^{−N})` for every `N`, by Tau Ceti's non-stationary phase with `Φ = Γ` and the
covector `⟨·, ξ⟩` (Muscalu–Schlag, Vol. I, Corollary 4.16, p. 88). For `d = 1`, `F = {0}`, the piece
is a point, and (a) and (b) are the trivial bound. Route for (a) and (b): write `ξ = Lη + τe` with
`η = L*ξ` and `τ = ⟨ξ, e⟩`, so that `⟨Γ(y), ξ⟩ = ⟨y, η⟩ + τg(y)`, of gradient `η + τ∇g(y)`, and let
`M ≥ 1` bound `|∇g|` on the support of `ψ`. Where `|η| ≥ 2M|τ|` the gradient is at least
`|η|/2 ≥ |ξ|/3`, and Tau Ceti's non-stationary phase gives `O(|ξ|^{−N})`. Where `|η| ≤ 2M|τ|`,
`|τ| ≥ |ξ|/(2M + 1)` and `μ̂_ψ(ξ) = ∫ e^{−2πiτθ(p, y)}ψ(y) dy` with `θ(p, y) = ⟨y, p⟩ + g(y)` and
`p = η/τ` in the compact ball `|p| ≤ 2M`; `D²_yθ = D²g` is invertible on the support of `ψ`, so by
compactness finitely many applications of the uniform version of §10.2 at the critical points (with
`t = 2π|τ|` and the phase `−θ` for `τ > 0`, `θ` for `τ < 0`), and of Tau Ceti's parametric
non-stationary phase elsewhere, give `O(|τ|^{−(d−1)/2})`. For (b), near a point `y₀` split
`F = F₁ ⊕ F₂` with `D²g(y₀)` nondegenerate on `F₁`, `dim F₁ = k`, apply the uniform version of §10.2
in `y₁ ∈ F₁` with `(p, y₂)` as parameters, and integrate the bound `O(|τ|^{−k/2})` over `y₂`. (c) is
§10.2 with `t = 2πr` at the critical points `y_j` of `y ↦ −⟨Γ(y), ω⟩`, whose Hessian is
`−⟨ω, e⟩D²g(y_j)`, with the curvature identity turning `ψ(y_j)|det(⟨ω, e⟩D²g(y_j))|^{−1/2}` into
`ψ̃(x_j)|K(x_j)|^{−1/2}`.

**Checks.**

- The sphere: over `|y| < 1` the upper half of `S^{d−1}` is the graph of `(1 − |y|²)^{1/2}`, and `g`
  is this function on a neighborhood of `supp ψ ⊆ {|y| < 1}`, changed outside it to be smooth on
  `F`; `|K| = 1` everywhere, so (a) recovers the decay of §5.2 on pieces. Summed over pieces, (c) at
  the two points `±ω`, with signatures `±(d − 1)`, gives
  `σ̂(rω) = 2r^{−(d−1)/2}cos(2πr − π(d − 1)/4) + O(r^{−(d+1)/2})`, which is `|S^{d−1}|` times the
  leading term of §5.2, since `|S^{d−1}|c_d2^{(d−1)/2}Γ((d − 1)/2)(2π)^{−(d−1)/2} = 2`.
- The cone `{x_d = |x′|}` near a point with `x′ ≠ 0`: `g(y) = |y|` near `y₀ ≠ 0`, changed near `0`
  to be smooth, has `D²g(y) = (I − ŷŷᵀ)/|y|`, `ŷ = y/|y|`, of rank `d − 2`, so (a) does not apply
  and (b) gives `|ξ|^{−(d−2)/2}`. Along a normal `ξ` the phase is constant on the ray of the cone it
  is normal to, so for `ψ ≥ 0` positive on that ray this rate is attained.
- A flat piece (`g = 0`, rank `0`): (b) with `k = 0` is the trivial bound, and the flat disk of
  §5.2 has no decay.
- Curvature vanishing at a point: the curve `g(y) = y⁴` in `d = 2` has `D²g(0) = 0`, and for
  `ψ(0) ≠ 0`, `μ̂_ψ(0, τ) = ∫ e^{−2πiτy⁴}ψ(y) dy` decays exactly like `|τ|^{−1/4}`
  (`∫_ℝ e^{iλy⁴} dy = 2Γ(5/4)e^{iπ/8}λ^{−1/4}`), slower than the `|τ|^{−1/2}` of (a).

*Needs:* §10.2; PDE §1.6 (graph surface measure); Tau Ceti's second fundamental form, shape
operator and non-stationary phase.

### 10.4 Restriction to curved hypersurfaces

Prove: for `d ≥ 2`, a graph piece `Γ`, a compact `W ⊆ F` on which `D²g` is invertible, and
`1 ≤ p ≤ 2(d + 1)/(d + 3)`, `(∫_W |f̂(Γ(y))|² dy)^{1/2} ≤ C‖f‖_p` for Schwartz `f`
(`exists_lintegral_graph_norm_fourier_sq_le`); equivalently, by the Conventions,
`‖f̂‖_{L²(ψ̃ dσ_S)} ≤ C‖f‖_p` for every smooth `ψ̃ ≥ 0` with compact support on a smooth
hypersurface `S` with nonvanishing Gaussian curvature on that support (Stein, Chapter IX, §2.1, the
proposition, p. 386, whose `q` is `2` at the endpoint and larger below it, so that Hölder's
inequality on the compact support gives `L²`). Route: choose `ψ` smooth with `0 ≤ ψ ≤ 1`, `ψ = 1` on
`W`, and compact support in the open set where `D²g` is invertible. Since
`|Γ(y) − Γ(y′)| ≥ |y − y′|`, the `y` with `Γ(y) ∈ B(x, ρ)` lie in a ball of radius `2ρ` of `F`, so
`μ_ψ(B(x, ρ)) ≤ |B₁^{d−1}|(2ρ)^{d−1}`, `|B₁^{d−1}|` the volume of the unit ball of `F`; §10.3(a)
gives `|μ̂_ψ(ξ)| ≤ C|ξ|^{−(d−1)/2}` for `|ξ| ≥ 1`; §6.2 with `a = β = d − 1` gives the bound in
`L²(μ_ψ)`, and `∫_W |f̂ ∘ Γ|² ≤ ∫ |f̂ ∘ Γ|²ψ`.

**Checks.**

- The paraboloid `{(ξ, −2π|ξ|²)}` in `E × ℝ`, of dimension `d + 1`, is the graph of
  `g(y) = −2π|y|²` with `D²g = −4πI`; §10.4 in dimension `d + 1` gives `p ≤ 2(d + 2)/(d + 4)` on
  compact pieces, the exponent of the restriction estimate of §6.4, which §6.4 obtains for the
  whole paraboloid from the Strichartz estimate.
- Knapp's example of §6.3 applies to every piece of a `C²` hypersurface, since a cap of radius `δ`
  lies within `Cδ²` of its tangent plane: the exponent `2(d + 1)/(d + 3)` cannot be raised on any
  piece.
- The sphere: the graph piece of the Checks of §10.3 and its rotations cover `S^{d−1}`, and
  summing them gives the exponent of §6.3, with another constant.

*Needs:* §6.2, §10.3; PDE §1.6 (graph surface measure).

### Examples

The acceptance examples of this layer are the one-dimensional Gaussian test of §10.1 with Stein's
constants corrected; the Fresnel integral and the cubic phase, which show the leading term and the
need for nondegeneracy; the sphere, for which §10.3(c) recovers the leading term of §5.2; the cone
and the quartic curve, where curvature vanishes and the decay drops to `|ξ|^{−(d−2)/2}` and
`|ξ|^{−1/4}`; and the paraboloid, whose exponent agrees with §6.4.

### Dependencies

§6.2; PDE §1.6; Tau Ceti's Morse lemmas, critical-point continuation, non-stationary phase, second
fundamental form and shape operator; Mathlib's Gaussian Fourier transforms, Parseval identity,
eigenvector bases, change of variables and implicit function theorem. Dispersive estimates for
groups with non-homogeneous symbols and restriction estimates for curved hypersurfaces downstream
consume this layer.

## Downstream consumers

The roadmap is the harmonic-analysis supplier of the nonlinear dispersive theory.

- Local well-posedness of nonlinear Schrödinger equations in `H^{s,2}` at fractional `s` combines
  the Strichartz estimates of PDE §8.2 with Layers 3 and 4: the Kato–Ponce and Kenig–Ponce–Vega
  Leibniz rules, the chain rules, and the power-nonlinearity bounds of §4.3.
- Semilinear wave equations at low regularity use Layers 3 and 4 with the wave Strichartz
  estimates of PDE §8.3.
- The Korteweg–de Vries and generalized Korteweg–de Vries equations use the smoothing, maximal
  and Strichartz estimates of Layer 8 with the Leibniz rules of Layer 3; Fourier restriction norm
  methods start from the restriction form of the Strichartz estimate in §6.4.
- The critical and scattering theory uses the bilinear refinement of Layer 9, the local smoothing
  of Layer 7 and the Hölder chain rule of §4.2.
- Dispersive estimates for groups whose symbols are not homogeneous, and restriction estimates for
  curved hypersurfaces other than the sphere, use the stationary phase of §10.2 and the decay and
  restriction theorems of §10.3–§10.4.

## Scope and ownership

This roadmap owns: the Riesz derivative `D^s` on Schwartz functions and on its `L²` domain; the
Littlewood–Paley characterizations of `‖J^s f‖_p` and `‖D^s f‖_p`, Strichartz's square-function
characterization and the comparison of the two scales; the fractional Bernstein inequalities; the
decay of `D^s` of Schwartz functions; bilinear Marcinkiewicz interpolation and bilinear
Calderón–Zygmund operators; bilinear Fourier multipliers and the Coifman–Meyer theorem; the
Kato–Ponce inequality in the full range of exponents, with its failure for small `s`; the
Kato–Ponce commutator estimate in `Lᵖ`; the Kenig–Ponce–Vega Leibniz rule; the fractional chain
rules for `C¹` functions with a bound on the derivative along segments and for Hölder continuous
functions, and their power-nonlinearity corollaries; van
der Corput's lemma; the Fourier decay and ball growth of the surface measure of the sphere; the
oscillatory bounds for admissible one-dimensional phases; restriction and extension for finite
measures with the trace lemma; restriction for measures with ball growth and Fourier decay; the
Stein–Tomas theorem for the sphere with the Knapp example; the restriction form of the Strichartz
estimate for the paraboloid; local smoothing; the dispersive, Strichartz, smoothing and maximal
estimates of dispersive groups on the line; the bilinear refinement of the Strichartz estimate;
Fresnel integrals with quadratic phases in several variables; stationary phase at nondegenerate
critical points, with its expansion and its uniform version; the Fourier decay of compact pieces
of hypersurfaces with nonvanishing Gaussian curvature or at least `k` nonvanishing principal
curvatures, with its asymptotics; and the Stein–Tomas theorem for such pieces.

- **PDE** owns the Hardy–Littlewood maximal function and the Fefferman–Stein inequality (§2.1),
  Riesz–Thorin and Marcinkiewicz interpolation (§2.2), Calderón–Zygmund operators, the
  vector-valued theory, the Riesz transforms and the Mihlin–Hörmander theorem (§2.3), BMO (§2.4),
  the dyadic partition, Bernstein's inequality and the Littlewood–Paley square function (§7.1),
  Besov spaces (§7.2), Bony's paraproducts and their Hölder–Zygmund estimates (§7.3), the
  Schrödinger and wave propagators with their dispersive estimates and the time-pairing engine
  (§8.1), the Schrödinger and wave Strichartz estimates (§8.2–§8.3), and the surface measure of
  Lipschitz graphs (§1.6). Nothing of these is restated here. §6.4 takes the Strichartz estimate
  from §8.2 and adds only its equivalence with the restriction and extension estimates of the
  paraboloid and the Knapp example.
- **IncompressibleFluids** states, in §3.3 (N10), the tame product estimate and the Kato–Ponce
  commutator estimate on `Hˢ`, that is in `L²`, for its Euler theory, with the Sobolev embedding of
  `Hˢ` into bounded continuous functions and the algebra property of `Hˢ` for `s > d/2`, which this
  roadmap does not state. The `r = p = 2` instances of §3.1 and §3.2 coincide with N10's estimates;
  Layer 3 proves its general exponents by a different route (Coifman–Meyer), and neither roadmap
  consumes the other.
- **YangMillsConnectionsAndCaloricGauge** owns, in §8.1, the homogeneous spaces `Ẇ^{σ,p}(ℝ⁴)` with
  their frequency envelopes and the bilinear bounds `Ḣ¹ × Ḣ^{σ+1} → Ḣ^σ` on `ℝ⁴`. Layer 1 builds no
  homogeneous space modulo polynomials (its Riesz derivative acts on Schwartz functions and on its
  `L²` domain), and Layer 3's estimates are `Lᵖ` bounds for Schwartz functions; neither roadmap
  consumes the other.
- **ClassicalApproximationSpaces** owns Besov spaces in the full range (CA-B05), Peetre's maximal
  function (CA-B03), the vector-valued maximal inequality for `1 < r ≤ ∞` (CA-B01) and the
  multiplier bounds on spectrally localized sequences (CA-B04), which §1.3 consumes.
  Triebel–Lizorkin spaces `F^s_{p,q}` with `q ≠ 2` are not part of this roadmap.
- **PseudodifferentialOperators** owns complex interpolation of the Bessel-potential spaces,
  Stein's analytic-family interpolation and the bounds for imaginary Bessel powers (§5.3), and the
  Bessel-potential spaces on bundles; §8.2 consumes Stein's analytic-family interpolation.
- **AsymptoticExpansions** owns the one-dimensional Fourier analogue of Watson's lemma and
  stationary phase at an endpoint (§6.1–§6.2); §5.2 consumes §6.1. The stationary phase of
  Layer 10, in several variables at interior nondegenerate critical points, uses no statement of
  it.
- **PositivityOfDirichletSeriesWithKernels** owns Laplace's method in several variables (its
  Layer 7) and stationary phase for holomorphic phases on `ℂ^n` and over non-archimedean rings (its
  Layer 8). Layer 10 treats real phases on `E` through the real Morse lemma; neither roadmap
  consumes the other.
- **RiemannianGeometry** owns, in R5a, the second fundamental form, the shape operator and the
  Gauss equation of hypersurfaces in Riemannian manifolds. §10.3 needs only Tau Ceti's second
  fundamental form and shape operator of a graph map into `E`, with the determinant identity
  that §10.3 proves.
- **SemilinearWaveEquations** proves, in §8.1, the kernel bound of the Klein–Gordon group, an
  oscillatory integral in `d` variables, by its own route; neither roadmap consumes the other.
- **SpecialFunctionsHigherSpheres** owns the normalized sphere measure and its polar-angle density
  (§1.2), the Funk–Hecke formula and Bochner's theorem (§4.3, §4.6); §5.2 consumes §1.2.
  **SpecialFunctionsBessel** lists the Fourier transform of radial functions outside its scope;
  nothing here needs it.
- **SpecialFunctionsAiry** owns the Airy functions. Layer 8 names the Airy kernel only in a Check;
  its dispersive bounds come from §5.1 and §5.3.
- **DiracScatteringAndNonlinearFourierTransform** owns the nonlinear Fourier transform; restriction
  here is always that of the linear Fourier transform to a measure.
- **SchrodingerOperatorsAndSpectralTypes** treats the spectral theory of Schrödinger operators
  `−Δ + V`; every group in this roadmap is a Fourier multiplier, and dispersive, smoothing and
  restriction estimates for operators with potentials are not part of it.
- **ProjectionsSlicesAndKakeya** treats Kakeya sets in the plane; restriction beyond the
  Stein–Tomas range (bilinear restriction, decoupling, the restriction conjecture) is not part of
  this roadmap.
- Not part of this roadmap: Fourier restriction norm spaces and their bilinear estimates,
  decoupling and Strichartz estimates on tori, mixed-norm `L^p_x L^q_t` versions of the Leibniz and
  chain rules, local-in-time maximal estimates in `L²_x L^∞_T`, profile decompositions, Morawetz and
  virial identities, the vector-field method, the Lorentz-space form of the restriction
  endpoint, Fourier decay at degenerate points beyond the rank bound of §10.3 (surfaces of finite
  type, Stein, Chapter VIII, §3.2, Theorem 2, p. 351), and restriction theorems for hypersurfaces
  with vanishing Gaussian curvature, such as the cone.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `TemperedDistribution.besselPotential` (`Mathlib/Analysis/Distribution/Sobolev.lean:73`): the
  Fourier multiplier with symbol `(1 + ‖ξ‖²)^{s/2}` on `𝓢′(E, F)`, the Bessel derivative `J^s`;
  `TemperedDistribution.MemSobolev` (`:153`), the spaces `H^{s,p}`; `SchwartzMap.memSobolev`
  (`:205`), Schwartz functions lie in every `H^{s,p}`.
- `SchwartzMap.fourierMultiplierCLM` (`Mathlib/Analysis/Distribution/FourierMultiplier.lean:50`)
  and `TemperedDistribution.fourierMultiplierCLM` (`:143`). Both multiply by the symbol through
  `SchwartzMap.smulLeftCLM`, which is zero for a symbol without temperate growth; the symbols `⟨ξ⟩^s`,
  `e^{−4π²it|ξ|²}` and `e^{it(2πξ)³}` have temperate growth, and the Riesz derivative, whose symbol
  is not smooth at the origin, is taken as an inverse Fourier integral instead.
- `SchwartzMap.pairing` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean:825`): with
  `ContinuousLinearMap.mul ℂ ℂ`, the pointwise product of Schwartz functions.
- The Fourier transform `𝓕` and its inverse `𝓕⁻` on functions
  (`Mathlib/Analysis/Fourier/FourierTransform.lean:428,431`, with `Real.fourier_eq` at `:434` giving
  `𝓕f(w) = ∫ e^{−2πi⟨v, w⟩} f(v) dv`), on Schwartz space
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean:88,106`), and on `L²`,
  `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean:51`) with
  Plancherel `MeasureTheory.Lp.norm_fourier_eq` (`:90`).
- `MeasureTheory.Measure.toSphere` (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:52`),
  the surface measure, with total mass `MeasureTheory.Measure.toSphere_apply_univ` (`:88`).
- `fourierIntegral_gaussian` (`Mathlib/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`):
  `∫ e^{itx}e^{−bx²} dx = (π/b)^{1/2}e^{−t²/(4b)}` on `ℝ` for `Re b > 0` and complex `t`, with the
  principal power; `SchwartzMap.integral_fourier_smul_eq`
  (`Mathlib/Analysis/Distribution/SchwartzSpace/Fourier.lean`), `∫ 𝓕f · g = ∫ f · 𝓕g` for Schwartz
  `f` and `g`; and `LinearMap.IsSymmetric.eigenvectorBasis`
  (`Mathlib/Analysis/InnerProductSpace/Spectrum.lean`), an orthonormal eigenbasis of a symmetric
  map. Used in §10.1.
- `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul`
  (`Mathlib/MeasureTheory/Function/Jacobian.lean`), the change of variables for injective
  differentiable maps, and `ContDiffAt.contDiffAt_implicitFunction`
  (`Mathlib/Analysis/Calculus/ImplicitContDiff.lean`), the smoothness of the implicit function.
  Used in the Conventions and §10.2.
- `stdOrthonormalBasis` (`Mathlib/Analysis/InnerProductSpace/PiL2.lean`), `Matrix.det`,
  `ContinuousLinearMap.IsInvertible`, `LinearMap.range` and `LinearIsometry`: the carriers of
  `hessianDet` and of the statements of Layer 10 in `Suggested.lean`.
- `MeasureTheory.eLpNorm`, `HolderWith`, `fderiv`, `iteratedFDeriv`, `ContDiffOn`, and the Bochner
  and lower Lebesgue integrals.
- Mathlib has no Riesz derivative, no bilinear multiplier theory, no van der Corput lemma, no
  restriction theorem, no Lorentz spaces, no Morse lemma and no stationary phase.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`; `Suggested.lean` imports `TauCeti.Analysis.Calculus.Morse.Index` only, for
`TauCeti.morseIndex`):

- `TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`
  (`Analysis/Fourier/MihlinHormander.lean:300`): the Mihlin–Hörmander theorem for `L²` Fourier
  multipliers with symbols smooth away from the origin satisfying Mihlin's condition of an order
  `N` with `2N > d`, bounded on `Lᵖ`, `1 < p < ∞`, with constant `C A`; and
  `TauCeti.exists_fourierMultiplierCLM_eq_and_norm_le_of_norm_iteratedFDeriv_le` (`:358`), the same
  for symbols of temperate growth acting on `Lᵖ` through tempered distributions. Used in §1.2.
- `MeasureTheory.Lp.fourierMultiplierCLM` (`Analysis/Fourier/L2Multiplier.lean:88`): `L²` Fourier
  multipliers with bounded symbols.
- `TemperedDistribution.besselPotential_two_eq_sub_laplacian` (`Analysis/Distribution/Sobolev.lean:82`)
  and `TemperedDistribution.MemSobolev.mono_of_one_lt` (`:220`). Used in §1.1–§1.2.
- `TauCeti.eLpNorm_le_rpow_mul_rpow_mul_eLpNorm` (`MeasureTheory/Integral/RieszThorin.lean:537`):
  the Riesz–Thorin theorem with the constant `M₀^{1−θ}M₁^θ`. Used in §6.2.
- `TauCeti.maximalFunction` (`MeasureTheory/Integral/MaximalFunction.lean:125`) and
  `TauCeti.eLpNorm_maximalFunction_le` (`:475`): the maximal function and its strong-type bound.
  Used in Layers 2 and 4 through PDE §2.1.
- `TauCeti.IsNondegenerateCriticalPoint` (`Analysis/Calculus/Morse/Basic.lean`): `φ` is `C²` at
  `x₀`, `Dφ(x₀) = 0`, and `D²φ(x₀)` is invertible as a map into the dual; and `TauCeti.morseIndex`
  (`Analysis/Calculus/Morse/Index.lean`), the negative index of inertia of the Hessian form. Used
  in the Conventions, §10.2 and `Suggested.lean`.
- `TauCeti.IsNondegenerateCriticalPoint.exists_morse_chart_of_contDiffOn`
  (`Analysis/Calculus/Morse/LocalNormalForm.lean`): for `φ` of class `C^{n+2}` on a neighborhood
  of a nondegenerate critical point `x₀`, `1 ≤ n ≤ ∞`, a chart `ψ`, `C^n` in both directions, with
  `ψ(x₀) = 0` and `φ = φ(x₀) + ½D²φ(x₀)(ψ, ψ)` on its source. Used in §10.2.
- `TauCeti.exists_parametric_morse_chart` (`Analysis/Calculus/Morse/Parametric.lean`): for
  `f(p, v)` of class `C^{n+2}` with `D_vf(p, 0) = 0` for `p` near `p₀` and `D²_vf(p₀, 0)`
  invertible, a chart on a product neighborhood of `(p₀, 0)` that preserves `p` and fixes the
  zero section, with `f(z) = f(z₁, 0) + ½D²_vf(z₁, 0)(ψ(z)₂, ψ(z)₂)`; and
  `TauCeti.IsNondegenerateCriticalPoint.exists_contDiffAt_criticalPoint_continuation`
  (`Analysis/Calculus/Morse/CriticalPointContinuation.lean`): a nondegenerate critical point of a
  `C³` family continues to a `C²` branch of nondegenerate critical points, the only critical
  points near it, of locally constant Morse index. Used in the uniform version of §10.2.
- `TauCeti.secondFundamentalForm` (`Analysis/InnerProductSpace/SecondFundamentalForm.lean`), the
  normal component of `D²Γ(y)`, and `TauCeti.shapeOperator`
  (`Analysis/InnerProductSpace/ShapeOperator.lean`), the endomorphism `S_ν` with
  `⟨DΓ(y)S_νv, DΓ(y)w⟩ = ⟨ν, B(v, w)⟩`. Used in the Conventions and §10.3.

At Tau Ceti main `34bc930`:

- `TauCeti.exists_one_add_norm_pow_mul_norm_integral_fourierChar_le`
  (`Analysis/Fourier/NonstationaryPhase/Basic.lean`): for smooth `a` with compact support and smooth
  `Φ` from `E` to a finite-dimensional space, `(1 + ‖Λ‖)^N|∫ e^{−2πiΛ(Φ(x))}a(x) dx| ≤ C_N` over the
  covectors `Λ` with `c‖Λ‖ ≤ ‖Λ ∘ DΦ(x)‖` on the support of `a`; and
  `TauCeti.exists_forall_abs_pow_mul_norm_integral_le`
  (`Analysis/Fourier/NonstationaryPhase/Parametric.lean`),
  `|t|^N|∫ a(p, x)e^{2πitθ(p, x)} dx| ≤ C_N` for `p` in a compact set over which `θ(p, ·)` has no
  critical point on the support of `a(p, ·)`. Used in §10.2 and §10.3.

The Schrödinger propagator, the time-pairing argument with its one-dimensional
Hardy–Littlewood–Sobolev inequality, and the Strichartz estimates come from PDE Layer 8, and the
layers above cite its sections for them (below).

### From TauCetiRoadmap.PDE

- §1.6 (A6): the Lipschitz-graph surface measure, the restriction of `μHE[n]` to the graph of `γ`
  being the image of `√(1 + ‖∇γ‖²) dx` under `x ↦ (x, γ(x))`, consumed in the Conventions for graph
  pieces and in §10.3–§10.4.
- §2.1 (B8): the maximal function and the Fefferman–Stein inequality for `ℓ²`-valued functions,
  consumed in §1.2, §2.1, §2.2 and Layer 4.
- §2.2 (B9): the Riesz–Thorin theorem, consumed in §6.2 through its Tau Ceti realization. The
  off-diagonal Marcinkiewicz theorem of §2.2 is not used: §2.1 proves the bilinear interpolation
  it needs.
- §2.3 (B10): the Calderón–Zygmund decomposition, Calderón–Zygmund operators with their
  vector-valued theory, the Riesz transforms and the Mihlin–Hörmander theorem, consumed in §1.2,
  §2.1 and §4.1.
- §2.4 (B11): BMO with `‖g‖_{BMO} ≤ 2‖g‖_∞`, consumed in §3.3.
- §7.1 (X0.1): the cut-off `χ` and the annular function `ψ`, Bernstein's inequality and the
  square-function theorem, consumed in the Conventions, §1.2, §1.3, §2.2 and §9.1, for the blocks
  `P_N`, which are dilates of `ψ`.
- §7.3 (X0.3): Bony's decomposition of a product into two paraproducts and a resonant term,
  consumed as a splitting in §3.1; its Hölder–Zygmund estimates are not used.
- §8.1 (X1.1): the Schrödinger propagator with symbol `e^{−4π²it|ξ|²}` and its dispersive
  estimate, and the time-pairing engine for families whose pairings decay like `|s − t|^{−σ}`, with
  its fractional integration in time (the one-dimensional Hardy–Littlewood–Sobolev inequality),
  consumed in the Conventions and §8.2.
- §8.2 (X1.2): the Schrödinger Strichartz estimates, including the pairs `q = r = 2(d + 2)/d` and
  `(4, 2d/(d − 1))`, and the Duhamel solution with forcing in dual Strichartz spaces, consumed in
  §6.4, §9.1 and §9.2.

### From TauCetiRoadmap.ClassicalApproximationSpaces

- CA-B04: multipliers `m_j` with `sup_j ‖m_j(2^j·)‖_{C^N(B(0,2))} < ∞` are bounded on functions with
  Fourier support in the ball of radius `2^{j+1}`, uniformly in `j`, in `L_p` for `0 < p ≤ ∞`;
  consumed in its single-function case in §1.3.

### From TauCetiRoadmap.AsymptoticExpansions

- §6.1: the Fourier analogue of Watson's lemma, `∫₀^∞ e^{ixt} q(t) dt ∼ Σ_s e^{iπα_s/2} Γ(α_s) c_s x^{−α_s}`
  for `q` with an expansion `Σ_s c_s t^{α_s − 1}` at `0`, consumed in §5.2.

### From TauCetiRoadmap.SpecialFunctionsHigherSpheres

- §1.2: the normalized sphere measure (Mathlib's surface measure divided by its total mass) and
  its polar-angle density, `∫ f(⟨η, x⟩) dσ₁(x) = c_d ∫_{−1}^{1} f(t)(1 − t²)^{(d−3)/2} dt` for `d ≥ 2`, a
  unit vector `η` and continuous `f`, with `c_d = Γ(d/2)/(√π Γ((d − 1)/2))`; consumed in §5.2, which
  extends it to indicators of open caps by monotone convergence.

### From TauCetiRoadmap.PseudodifferentialOperators

- §5.3: Stein's interpolation theorem for analytic families of operators, consumed in §8.2.

## References

- S. Agmon, L. Hörmander, *Asymptotic properties of solutions of differential equations with simple
  characteristics*, J. Analyse Math. 30 (1976), 1–38: Theorem 2.1, p. 2 (§6.1).
- J.-G. Bak, A. Seeger, *Extensions of the Stein–Tomas theorem*, Math. Res. Lett. 18 (2011),
  767–781: Theorem 1.1, p. 768 (§6.2).
- J. Bourgain, *Refinements of Strichartz' inequality and applications to 2D-NLS with critical
  nonlinearity*, Int. Math. Res. Not. 1998, no. 5, 253–283: Lemma 111, p. 270 (§9.1).
- M. Christ, M. I. Weinstein, *Dispersion of small amplitude solutions of the generalized
  Korteweg–de Vries equation*, J. Funct. Anal. 100 (1991), 87–109: Proposition 3.1, p. 91 (§4.1).
- R. R. Coifman, Y. Meyer, *Au-delà des opérateurs pseudo-différentiels*, Astérisque 57, Société
  Mathématique de France, 1978: Chapter VI, §3, Proposition 2, p. 154 (§2.2).
- R. R. Coifman, Y. Meyer, *Commutateurs d'intégrales singulières et opérateurs multilinéaires*,
  Ann. Inst. Fourier (Grenoble) 28 (1978), no. 3, 177–202: Théorème 1, p. 179 (§2.2).
- J. Colliander, M. Keel, G. Staffilani, H. Takaoka, T. Tao, *Global well-posedness and scattering
  for the energy-critical nonlinear Schrödinger equation in ℝ³*, Ann. of Math. 167 (2008),
  767–865, arXiv:math/0402129: §3.2, Lemma 3.4 and Remark 3.5 (§9.1).
- P. Constantin, J.-C. Saut, *Local smoothing properties of dispersive equations*, J. Amer. Math.
  Soc. 1 (1988), 413–439: hypotheses (0.4) and (0.6) (p. 414), Theorem 2.1 (p. 422) (§7.1).
- L. Grafakos, *Modern Fourier Analysis*, 3rd ed., Graduate Texts in Mathematics 250, Springer,
  2014: Theorem 1.3.6 (p. 26), Definition 1.3.7 (p. 29), Theorem 1.3.8 (p. 30) (§1.2).
- L. Grafakos, S. Oh, *The Kato–Ponce inequality*, Comm. Partial Differential Equations 39 (2014),
  1128–1157, arXiv:1303.5144: Theorem 1, Theorem 2, and Lemma 1 of §3 (§1.1, §3.1).
- L. Grafakos, N. Kalton, *Some remarks on multilinear maps and interpolation*, Math. Ann. 319
  (2001), 151–180: Theorem 4.6 (§2.1).
- L. Grafakos, R. H. Torres, *Multilinear Calderón–Zygmund theory*, Adv. Math. 165 (2002),
  124–164, page numbers of the authors' preprint: Theorem 3 (§4, pp. 13–14) and its proof
  (pp. 16–18), Theorem A (p. 16), the remark on p. 19, Proposition 6 (§2.1–§2.2).
- T. Kato, *On the Cauchy problem for the (generalized) Korteweg–de Vries equation*, Studies in
  Applied Mathematics, Adv. Math. Suppl. Stud. 8, Academic Press, 1983, 93–128: §6 (§8.3).
- T. Kato, G. Ponce, *Commutator estimates and the Euler and Navier–Stokes equations*, Comm. Pure
  Appl. Math. 41 (1988), 891–907: Appendix, Lemma X1 (p. 902) and Lemma X4 (p. 906)
  (§3.1–§3.2).
- C. E. Kenig, G. Ponce, L. Vega, *Oscillatory integrals and regularity of dispersive equations*,
  Indiana Univ. Math. J. 40 (1991), 33–69: the class of admissible phases (p. 38), Theorems 2.1,
  2.2, 2.4 and 2.5 (pp. 38–41), Lemmas 2.7 and 2.8 (pp. 42–43), Theorem 4.1 with identity (4.4)
  (pp. 54–55), Remarks (b) and (f) (pp. 55–56) (§5.1, §5.3, §7.1, Layer 8).
- C. E. Kenig, G. Ponce, L. Vega, *Well-posedness and scattering results for the generalized
  Korteweg–de Vries equation via the contraction principle*, Comm. Pure Appl. Math. 46 (1993),
  527–620: Theorem A.8 (p. 610) and Theorem A.12 (p. 614) (§3.3).
- C. E. Kenig, E. M. Stein, *Multilinear estimates and fractional integration*, Math. Res. Lett. 6
  (1999), 1–15: Theorem 8, p. 11 (§2.1).
- R. Killip, M. Visan, *Nonlinear Schrödinger equations at critical regularity*, in Evolution
  Equations, Clay Math. Proc. 17 (2013), 325–437, page numbers of the authors' copy: Theorem 4.18
  (p. 43), Corollary 4.19 (p. 44), Lemmas A.10–A.12 (pp. 106–107) (§4.1–§4.2, Layer 9).
- D. Li, *On Kato–Ponce and fractional Leibniz*, Rev. Mat. Iberoam. 35 (2019), arXiv:1609.01780,
  numbering of the arXiv version: Theorem 1.1, Theorem 1.2 with Remark 1.3, display (1.8)
  (§3.2–§3.3).
- T. Mitsis, *A Stein–Tomas restriction theorem for general measures*, Publ. Math. Debrecen 60
  (2002), 89–99: Theorem 1.2 (p. 90), Theorem 3.1 (p. 95) (§6.1–§6.2).
- C. Muscalu, J. Pipher, T. Tao, C. Thiele, *Bi-parameter paraproducts*, Acta Math. 193 (2004),
  269–296, arXiv:math/0310367: the statement after display (4) of the introduction (§2.2).
- C. Muscalu, W. Schlag, *Classical and Multilinear Harmonic Analysis*, Vols. I–II, Cambridge
  Studies in Advanced Mathematics 137–138, Cambridge University Press, 2013: Vol. I, Corollary 4.17
  (p. 89), Theorem 11.1 (p. 288), Lemma 11.2 (p. 289), Corollary 11.4 (p. 290), Lemma 11.5 (p. 291)
  and Theorem 11.6 (p. 303) (§5.2, §6.1, §6.3–§6.4); Vol. I, Lemma 4.14 (p. 86), Lemma 4.15 with
  (4.18)–(4.19) (p. 87), Corollary 4.16 (p. 88) and Lemma 12.12 with (12.18)–(12.20)
  (pp. 326–327) (Layer 10); Vol. II, Theorem 2.15 (p. 67) (§2.2).
- E. M. Stein, *Harmonic Analysis: Real-Variable Methods, Orthogonality, and Oscillatory
  Integrals*, Princeton University Press, 1993: Chapter VIII, §1.2, Proposition 2 (p. 332) and its
  Corollary (p. 334) (§5.1); Chapter VIII, §3, display (26), and §3.1, Theorem 1 (p. 348) (§5.2);
  Chapter VIII, §2.1, Proposition 4 (p. 341), §2.3, Proposition 6 with (21) and the Note after it
  (p. 344), §3.1, Theorem 1 with (27) and its proof (pp. 348–350), §5.1 (a)–(b) (p. 355), §5.7
  (p. 360) and §5.8 (p. 361) (Layer 10); §3.2, Theorem 2 (p. 351) (Scope and ownership); Chapter
  IX, §2.1, the proposition (p. 386) (§6.3, §10.4), and §2.1.1, Remark 1 (pp. 387–388) (§6.3).
- R. S. Strichartz, *Multipliers on fractional Sobolev spaces*, J. Math. Mech. 16 (1967),
  1031–1060: the square-function characterization of `‖D^s f‖_p`, as stated in Visan's Appendix A,
  displays (A.1)–(A.2) (§1.2).
- R. S. Strichartz, *Restrictions of Fourier transforms to quadratic surfaces and decay of
  solutions of wave equations*, Duke Math. J. 44 (1977), 705–714: Theorem 1, Case I (p. 710), and
  Corollary 1 (p. 711) (§6.4).
- T. Tao, *Nonlinear Dispersive Equations: Local and Global Analysis*, CBMS Regional Conference
  Series in Mathematics 106, American Mathematical Society, 2006: Appendix A, Lemma A.8 (p. 338)
  and Exercise A.13 (pp. 343–344) (§3.1, §4.1).
- P. A. Tomas, *A restriction theorem for the Fourier transform*, Bull. Amer. Math. Soc. 81 (1975),
  477–478 (§6.3).
- M. Visan, *The defocusing energy-critical nonlinear Schrödinger equation in higher dimensions*,
  Duke Math. J. 138 (2007), 281–374, arXiv:math/0508298 (version 2): Appendix A, displays
  (A.1)–(A.2) and (A.4) and Proposition A.1, p. 65 of the arXiv version, and Lemma 2.5 (§1.2, §4.2,
  §9.2).
