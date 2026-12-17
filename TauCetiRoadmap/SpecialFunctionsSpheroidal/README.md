# Roadmap: Spheroidal wave functions

**Summary.** This roadmap builds the theory of the spheroidal wave equation

```text
((1 − x²) w′)′ + (λ + γ²(1 − x²) − μ²/(1 − x²)) w = 0
```

as a library, for integer order `μ = m ≥ 0` and real `γ²` of either sign (prolate for `γ² > 0`,
oblate for `γ² < 0`). Its organization follows the structure of the subject rather than any one
text. The prolate and oblate spheroidal coordinates and the separation of the Helmholtz equation
`Δu + κ²u = 0` in them come first, because that is where the equation comes from. The local
theory of the equation follows: its singular points, the factor equation for
`g = (1 − x²)^{−m/2} w` and its explicit power series. The eigenvalue problem on `(−1, 1)` is
treated as a singular Sturm–Liouville problem whose eigenfunctions are exactly the solutions with
an entire factor `g`: the eigenvalues `λ^m_n(γ²)` are simple, strictly ordered, real analytic and
strictly decreasing in `γ²`, with explicit Taylor coefficients at `γ² = 0` and an asymptotic law
in `n`. The angular functions `𝖯s^m_n(x, γ²)` are built from the power series and normalized; their
zeros, orthogonality, completeness, expansions in Ferrers functions with the three-term recurrence
of the coefficients, and the integral equations with the kernel `e^{iγxt}` follow. The radial
functions `S^{m(j)}_n(z, γ)` are series of spherical Bessel functions, with their connection to the
angular functions, Wronskian, behaviour at infinity and integral representation. The roadmap
closes with order zero, where the angular functions are the eigenfunctions of the time–band
limiting operator of Slepian and Pollak. The content is drawn from Osipov, Rokhlin and Xiao
(*Prolate Spheroidal Wave Functions of Order Zero*, Chs. 2, 3, 7), Falloon, Abbott and Wang
(*Theory and computation of spheroidal wavefunctions*, §2 and Appendices B–C), Kristensson
(*Second Order Differential Equations*, §8.6), Lebedev (*Special Functions and Their
Applications*, §8.6), Temme (*Special Functions*, §10.2), Courant–Hilbert (Vol. I, Ch. IV §8) and
the NIST *Digital Library of Mathematical Functions* (DLMF), and each headline cites its sources;
see [References](#references).

Neither Mathlib nor Tau Ceti has any of this theory. Mathlib has the Laplacian
`Laplacian.laplacian`, interval integrals, `HilbertBasis` and the regularized `₀F₁`
`Complex.regularizedHGFun`. Tau Ceti has the spectral theorem for compact self-adjoint operators
(ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector), the compactness of
Hilbert–Schmidt operators, the analytic implicit root theorem
(AnalyticAt.exists_analyticAt_eventually_eq_zero_iff), Abel's identity for equations in
Sturm–Liouville form (`TauCeti/Analysis/ODE/Wronskian.lean`), Euler's integral
`Complex.eulerIntegral` under the Ferrers functions, and the spherical Bessel functions
`Complex.sphericalBesselJ` and `Complex.sphericalBesselY` from which the radial functions are
built.

The roadmap covers:
- prolate and oblate spheroidal coordinates and the separation of the Helmholtz equation
  (Layer 1);
- the spheroidal equation: its singular points, the factor equation and its power series, its
  other forms, and the special cases (Legendre, Mathieu, spherical Bessel, confluent Heun)
  (Layer 2);
- the eigenvalues `λ^m_n(γ²)`: existence, simplicity and ordering, the values at `γ² = 0`, real
  analyticity and the derivative in `γ²` with its bounds, the Taylor coefficients at `γ² = 0`, and
  the behaviour for large `n` (Layer 3);
- the angular functions `𝖯s^m_n(x, γ²)`: normalization, signs and parity, zeros, orthogonality
  and completeness, the Ferrers expansion with its three-term recurrence and normalization, and
  the nonvanishing of `A^{−m}_n(γ²)` (Layer 4);
- the integral equations with the kernel `e^{iγxt}(1 − t²)^m` (Layer 5);
- the radial functions `S^{m(j)}_n(z, γ)`: series of spherical Bessel functions, the connection
  with `𝖯s^m_n`, the Wronskian, the behaviour at infinity and the integral representation
  (Layer 6);
- order zero: the time–band limiting operator, the concentrations `μ_n(c)`, their sums and their
  derivative in the band limit, and double orthogonality on `ℝ` (Layer 7).

The roadmap rests on Mathlib, Tau Ceti and six roadmaps on main:
[SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md) for the Ferrers functions, their
equation, recurrences, orthogonality, zeros and the spherical harmonics,
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) for the spherical Bessel functions,
[AsymptoticExpansions](../AsymptoticExpansions/README.md) for linear equations in the complex
domain, [SpecialFunctionsHeun](../SpecialFunctionsHeun/README.md) for the confluent Heun form, and
[SpecialFunctionsMathieu](../SpecialFunctionsMathieu/README.md) for Mathieu's equation, and
[SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md) for
band-limited functions.

Suggested home: `TauCeti/Analysis/SpecialFunctions/Spheroidal/`.

## How to read the build

Layer 1 derives the spheroidal equation from the Helmholtz equation: it is the equation of both
the angular factor (on `−1 < η < 1`) and the radial factor (on `ξ > 1`, prolate, or on `iξ`,
oblate). Layer 2 is local theory. The substitution `w = (1 − x²)^{m/2} g` removes the exponent
`m/2` at `±1` and turns the equation into the factor equation, whose power series at `0` has an
explicit four-term recurrence; every later definition is built from this series, so that no
definition depends on a choice. Layer 3 is the spectral theory. The spectrum is the set of `λ` for
which the factor equation has a nonzero entire solution, and `λ^m_n(γ²)` is its `(n − m)`-th
element; existence of infinitely many eigenvalues comes from a compact self-adjoint operator in
the Ferrers basis, simplicity from a Wronskian argument at `±1`, and the dependence on `γ²` from
the analytic implicit root theorem and the Hellmann–Feynman formula. Layer 4 normalizes the
eigenfunctions and expands them in Ferrers functions; Layer 5 shows they are eigenfunctions of
finite Fourier transforms; Layer 6 builds the radial functions from the Ferrers coefficients, and
its connection formula 6.2 is what proves the eigenvalue of Layer 5 nonzero. Layer 7 specializes
Layers 4–6 to `m = 0`, where the finite Fourier transform and the sinc kernel are the
time–frequency operators of signal analysis.

The harder material is in 3.1 (the identification of the spectrum with the eigenvalues of the
Ferrers-basis operator), 3.5 (the large-`n` law), 6.4 (the behaviour at infinity) and 7.1–7.2.

## Conventions

- **Names.** Everything lives in the namespace TauCeti. Functions take their parameters first
  and their variable last:

```text
prolateMap c p, oblateMap c p         : ℝ → ℝ × ℝ × ℝ → EuclideanSpace ℝ (Fin 3)
factorCoeff m λ γ² j k                : ℕ → ℂ → ℂ → ℕ → ℕ → ℂ        g_k (parity j)
factorSeries m λ γ² j z               : ℕ → ℂ → ℂ → ℕ → ℂ → ℂ        ∑ g_k z^k
spheroidalSpectrum m γ²               : ℕ → ℝ → Set ℝ
spheroidalEigenvalue m n γ²           : ℕ → ℕ → ℝ → ℝ                λ^m_n(γ²)
angularFactor m n γ² z                : ℕ → ℕ → ℝ → ℂ → ℂ            g, 𝖯s^m_n = (1 − x²)^{m/2} g
spheroidalPs m n γ² x                 : ℕ → ℕ → ℝ → ℝ → ℝ            𝖯s^m_n(x, γ²)
ferrersCoeff m n γ² k                 : ℕ → ℕ → ℝ → ℤ → ℝ            a^m_{n,k}(γ²)
ferrersCoeffNeg m n γ² k              : ℕ → ℕ → ℝ → ℤ → ℝ            a^{−m}_{n,k}(γ²)
ferrersRecA, ferrersRecB, ferrersRecC : ℕ → ℕ → ℝ → ℤ → ℝ            A_k, B_k, C_k
spheroidalAminus m n γ²               : ℕ → ℕ → ℝ → ℝ                A^{−m}_n(γ²)
integralEigenvalue m n γ              : ℕ → ℕ → ℝ → ℂ                κ^m_n(γ)
sphericalPsi j k z                    : ℕ → ℕ → ℂ → ℂ                ψ^{(j)}_k(z)
radialS j m n γ z                     : ℕ → ℕ → ℕ → ℝ → ℂ → ℂ        S^{m(j)}_n(z, γ)
connectionK m n γ                     : ℕ → ℕ → ℝ → ℝ                K^m_n(γ)
concentration n c                     : ℕ → ℝ → ℝ                    μ_n(c)
```

  Derivatives are Mathlib's `deriv`; no derivative functions are introduced. `nthLeast` is
  SpecialFunctionsMathieu's (its Conventions): the `k`-th smallest element of a set of reals.
- **The parameters.** `m, n : ℕ` with `m ≤ n` in every headline; for `n < m` the definitions
  return junk (`λ^m_n = λ^m_m`, since `n − m` truncates to `0`). The eigenvalue problem is posed
  for real `γ²` of either sign; the angular functions are real functions of real `x`. The radial
  functions and the integral equations use `γ > 0` (prolate); the oblate radial factor is the
  angular function continued to `iξ` (1.2). The variable name `c2` in `Suggested.lean` is `γ²`.
- **The factor equation.** `w = (1 − x²)^{m/2} g` solves the spheroidal equation with `μ = m` on
  `(−1, 1)` exactly when `g` solves

```text
(1 − z²) g″ − 2(m + 1) z g′ + (λ − m(m + 1) + γ²(1 − z²)) g = 0
```

  (Kristensson (8.19), p. 160). Its power series `∑ g_k z^k` has
  `(k + 1)(k + 2) g_{k+2} = ((m + k)(m + k + 1) − γ² − λ) g_k + γ² g_{k−2}` with `g_{−2} = 0`
  (DLMF 30.4.5 with 30.3.6), and `factorSeries m λ γ² j` is the solution with
  `(g₀, g₁) = (1, 0)` for `j = 0` and `(0, 1)` for `j = 1`.
- **The eigenvalues.** `spheroidalSpectrum m γ²` is the set of real `λ` for which the factor
  equation has a nonzero entire solution, and `λ^m_n(γ²)` is
  `nthLeast (spheroidalSpectrum m γ²) (n − m)`. By 3.1 this is DLMF's `λ^m_n(γ²)` (§30.3(i)), the
  eigenvalue whose eigenfunction has `n − m` zeros in `(−1, 1)`.
- **Normalization and sign of `𝖯s^m_n`.** DLMF's (Meixner–Schäfke) convention is used:
  `∫₋₁¹ 𝖯s^m_n(x, γ²)² dx = 2(n + m)!/((2n + 1)(n − m)!)` (DLMF 30.4.1; Falloon–Abbott–Wang (6),
  p. 5479), the sign of `𝖯s^m_n(0, γ²)` is `(−1)^{(n+m)/2}` for `n − m` even, and the sign of
  `𝖯s^m_n′(0, γ²)` is `(−1)^{(n+m−1)/2}` for `n − m` odd (the sign rule of DLMF §30.4(i), p. 699).
  `angularFactor m n γ²` is `factorSeries m λ^m_n(γ²) γ² ((n − m) % 2)` times the real constant that
  gives this norm and sign, and `spheroidalPs m n γ² x = (1 − x²)^{m/2} Re g(x)` with
  `(1 − x²)^{m/2}` written `√(1 − x²)^m`, so that `𝖯s^m_n(±1, γ²) = 0` for `m ≥ 1`. Outside
  `[−1, 1]` the value of `spheroidalPs` is junk (`0` for `m ≥ 1`); continuations off `[−1, 1]` are
  stated through `angularFactor`, which is entire.
- **Other normalizations.** Falloon–Abbott–Wang fix the sign by continuity from `𝖯^m_n` at
  `γ = 0` (p. 5480), which gives the same functions (4.1). Flammer's functions (Falloon–Abbott–Wang
  Appendix B, (B.1)–(B.5), p. 5490; DLMF 30.1.1–30.1.2) are
  `S^{(1)}_{mn}(γ, x) = d_{mn}(γ) 𝖯s^m_n(x, γ²)` with the normalization
  `S^{(1)}_{mn}(γ, 0) = (−1)^m 𝖯^m_n(0)` (`n − m` even) or the same for the derivative (`n − m`
  odd), and his eigenvalue `λ_{mn}` is `λ^m_n(γ²) + γ²`. Osipov–Rokhlin–Xiao write
  `ψ_n(x) = √((2n + 1)/2) 𝖯s^0_n(x, c²)`, of norm `1` on `[−1, 1]` and with `ψ_n(1) > 0` (their
  Remark 15, p. 51; the sign agrees with the sign rule of DLMF §30.4(i) by 4.1 and 4.5), and
  `χ_n(c) = λ^0_n(c²) + c²` (their Theorem 2.5 and (2.20), p. 9).
- **Ferrers functions.** `𝖯^m_n` is SpecialFunctionsLegendre's `ferrersP n m` (its 1.1), which at
  integer order includes the factor `(−1)^m` (DLMF 14.6.1): `𝖯^1_1(x) = −(1 − x²)^{1/2}`.
- **Ferrers coefficients.** `a^m_{n,k}(γ²)` is defined by DLMF 30.8.2 for `k ≥ −R`,
  `R = ⌊(n − m)/2⌋`, and is `0` for `k < −R`; `a^{−m}_{n,k}` by DLMF 30.8.6, and
  `A^{−m}_n = ∑ (−1)^k a^{−m}_{n,k}` (DLMF 30.11.4). The coefficients `a^m_{n,k}` for
  `−N ≤ k < −R` of DLMF §30.8(ii) and `A^{+m}_n` are not used.
- **Radial functions.** `ψ^{(j)}_k` is `𝗃_k`, `𝗒_k`, `𝗁⁽¹⁾_k`, `𝗁⁽²⁾_k` for `j = 1, 2, 3, 4`
  (SpecialFunctionsBessel's spherical functions, its Conventions and 3.1; `𝗃_k` and `𝗒_k` are
  Tau Ceti's `Complex.sphericalBesselJ` and `Complex.sphericalBesselY`, with the same bodies), and
  `S^{m(j)}_n(z, γ) = (1 − z⁻²)^{m/2} A^{−m}_n(γ²)⁻¹ ∑_k a^{−m}_{n,k}(γ²) ψ^{(j)}_{n+2k}(γz)`
  (DLMF 30.11.3) with the principal power, holomorphic off `[−1, 1]`.
- **Order zero.** For `c > 0`, `κ⁰_n(c)` is Osipov–Rokhlin–Xiao's `λ_n(c)`, the eigenvalue of
  `F_c[φ](x) = ∫₋₁¹ e^{icxt} φ(t) dt` (their (2.7)–(2.8), p. 7), and
  `μ_n(c) = c |κ⁰_n(c)|²/(2π)` is the eigenvalue of the sinc operator `Q_c` (their (2.14), p. 8);
  DLMF's `Λ_n` (30.15.2) is `μ_n(c)` at `τ = 1`, `σ = c`. Osipov–Rokhlin–Xiao index the
  eigenvalues by decreasing modulus; here they are indexed by `n`, the number of zeros of the
  eigenfunction, and the two indexings agree exactly when the ordering across parities (see
  [Beyond this roadmap](#beyond-this-roadmap)) holds.

## Layer 1: spheroidal coordinates and the separation of the Helmholtz equation

### 1.1 Prolate and oblate spheroidal coordinates

- **Prolate coordinates** (DLMF 30.13.1–30.13.5; Lebedev (8.6.1)–(8.6.2), p. 213, with
  `ξ = cosh α`, `η = cos β`; Kristensson §8.6.2, p. 160, with `ξ₁ = cosh u`, `ξ₂ = cos w`;
  Courant–Hilbert Vol. I, Ch. IV §8.3, (72)–(76), pp. 229–230, as a degenerate case of
  ellipsoidal coordinates): `prolateMap c` maps `(1, ∞) × (−1, 1) × [0, 2π)` bijectively onto
  space without the `z`-axis (`prolateMap_bijOn`). The inverse is `ξ = (r₊ + r₋)/(2c)`,
  `η = (r₋ − r₊)/(2c)` with `r_± = |x − (0, 0, ±c)|`, and `φ` the polar angle of `(x, y)`; the
  coordinate surfaces are the confocal prolate spheroids `ξ = const` and the two-sheeted
  hyperboloids `η = const`, with foci `(0, 0, ±c)`. The metric coefficients are 30.13.3–30.13.5.
- **Oblate coordinates** (DLMF 30.14.1–30.14.5; Lebedev (8.6.8)–(8.6.9), pp. 214–215; Temme
  §10.2.5, p. 266, with `ξ`, `η` as here): `oblateMap c` maps `(0, ∞) × (−1, 1) × [0, 2π)`
  bijectively onto space without the `z`-axis and the focal disk `z = 0`, `x² + y² ≤ c²`
  (`oblateMap_bijOn`); the coordinate surfaces are oblate spheroids and one-sheeted
  hyperboloids, and the metric coefficients are 30.14.3–30.14.5.

**Checks.**
- `prolateMap 2 (1.5, 0.5, 0) = (√3.75, 0, 1.5) = (1.93649…, 0, 1.5)`.
- The inverse at that point: the focal distances are `r₊ = 2`, `r₋ = 4`, so
  `(r₊ + r₋)/4 = 1.5 = ξ` and `(r₋ − r₊)/4 = 0.5 = η`.
- At `ξ = 1` the prolate map sends `(1, η, φ)` to `(0, 0, cη)`, a point of the focal segment;
  this is why `ξ = 1` is excluded from the domain.
- Domain: `oblateMap 2 (0, 0.6, 0) = (1.6, 0, 0)` lies in the focal disk (`ρ = 1.6 ≤ 2`),
  which is why `ξ = 0` is excluded from the oblate domain.
- `prolateMap c (ξ, η, φ + 2π) = prolateMap c (ξ, η, φ)`: injectivity needs `φ ∈ [0, 2π)`.
- `oblateMap 2 (1, 0.6, 0) = (2√1.28, 0, 1.2) = (2.26274…, 0, 1.2)`, which lies on the spheroid
  `ρ²/(c²(ξ² + 1)) + z²/(c²ξ²) = 5.12/8 + 1.44/4 = 1` and on the hyperboloid
  `ρ²/(c²(1 − η²)) − z²/(c²η²) = 5.12/2.56 − 1.44/1.44 = 1`.
- Negative control for the oblate formula: with `ξ² − 1` in place of `ξ² + 1` (the prolate
  radicand), the point `(1, 0.6, 0)` would map to the focal segment `ρ = 0`.

*Needs:* Mathlib's `EuclideanSpace` only; no supplier section.

### 1.2 Separation of the Helmholtz equation

- **Prolate separation** (DLMF 30.13.6–30.13.11; Lebedev (8.6.3)–(8.6.7), pp. 213–214, for
  `κ = 0`; Kristensson §8.6.2, p. 160): if `w₁` solves the radial equation 30.13.9 on `(1, ∞)` and
  `w₂` the angular equation 30.13.10 on `(−1, 1)`, both with `μ = m` and `γ = κc`, then
  `u = w₁(ξ) w₂(η) cos mφ` solves `Δu + κ²u = 0` off the `z`-axis (`helmholtz_prolate_separated`).
  Route: in the coordinates, `c²(ξ² − η²)(Δ + κ²)u / (w₁ w₂ cos mφ)` is the sum of the two
  separated equations divided by `w₁`, `w₂`, by 30.13.6, the identity
  `1/(ξ² − 1) + 1/(1 − η²) = (ξ² − η²)/((ξ² − 1)(1 − η²))` and
  `κ²c²(ξ² − η²) = γ²((ξ² − 1) + (1 − η²))`; 30.13.6 is the Laplacian in orthogonal coordinates
  with the metric coefficients of 1.1, by the chain rule.
- **Oblate separation** (DLMF 30.14.6–30.14.7; Lebedev (8.6.10)–(8.6.13), p. 215, for `κ = 0`):
  the same with the radial equation 30.14.7 on `(0, ∞)` and `γ² = −κ²c²`
  (`helmholtz_oblate_separated`). The radial equation 30.14.7 is 30.2.1 in `z = iξ`.
- **The bounded product solutions** (DLMF 30.13.12–30.13.14, 30.14.8): `w₂` bounded on `(−1, 1)`
  forces `λ = λ^m_n(γ²)` and `w₂ = a 𝖯s^m_n(η, γ²)` (by 3.1); the product with the regular radial
  factor, `S^{m(1)}_n(ξ, γ) = (−1)^m K^m_n(γ) (ξ² − 1)^{m/2} g(ξ)` (by 6.2), is
  `(−1)^m K^m_n(γ) (ρ/c)^m cos(mφ) g(ξ) g(η)` with `ρ² = x² + y² = c²(ξ² − 1)(1 − η²)`, and extends
  to a solution of `Δu + κ²u = 0` that is real analytic on all of `ℝ³`. Route: `g(ξ) g(η)` is
  symmetric in `(ξ, η)` and invariant under `(ξ, η) ↦ (−ξ, −η)`, hence an entire function of
  `ξη = z/c` and `ξ² + η² = 1 + (x² + y² + z²)/c²`, and `ρ^m cos mφ = Re (x + iy)^m`. In the oblate
  case the regular radial factor is `(ξ² + 1)^{m/2} g(iξ)` (real for `n − m` even, `i` times real
  for `n − m` odd), and the product is real analytic on `ℝ³` by the same argument with the
  invariants `iξ · η = iz/c` and `η² − ξ² = 1 − (x² + y² + z²)/c²`.

**Checks.**
- At `(c, κ, m, n) = (2, 0.8, 1, 2)` (so `γ² = 2.56`),
  `u = S^{1(1)}_2(ξ, 1.6) 𝖯s^1_2(η, 2.56) cos φ` satisfies `(Δ + κ²)u = 0` at
  `(x, y, z) = (0.7, 0.4, 1.1)` to `4 · 10⁻³²` by finite differences, with `u = −0.09044 20262 14`.
- Negative control: with `cos 2φ` in place of `cos φ` the residual is `0.24408 29272 5`.
- Oblate, `(c, κ, m, n) = (2, 0.8, 1, 3)`, `γ² = −2.56`:
  `u = (1 + ξ²)^{1/2} Re g(iξ) 𝖯s^1_3(η, −2.56) cos φ` satisfies `(Δ + κ²)u = 0` at
  `(0.9, −0.5, 0.6)` to `8 · 10⁻³¹` (with `u = −4.44908 57456`).
- Negative control: with `γ² = +2.56` (the prolate sign) in the oblate coordinates the residual
  is `−5.88460 23729`.

*Needs:* Mathlib's `Laplacian.laplacian`; 3.1 and 6.2 for the bounded product solutions.

### Examples

- At `κ = 0` (`γ = 0`), `λ = n(n + 1)`, `w₁ = 𝖯^m_n(ξ)`-type and `w₂ = 𝖯^m_n(η)`: these are
  Lebedev's harmonics in spheroidal coordinates (8.6.5)–(8.6.7), p. 214.

### Dependencies

SpecialFunctionsLegendre 1.1 (at `γ = 0`); Mathlib's `Laplacian.laplacian` and the chain rule.
The bounded product solutions of 1.2 use 3.1 and 6.2; Layers 3 and 6 do not use Layer 1, so there
is no cycle.

## Layer 2: the spheroidal equation

### 2.1 Singular points

- **Classification** (DLMF 30.2.1 and the paragraph after it; Kristensson §8.6.2, p. 160, for the
  exponents of the factor equation): the equation has regular singular points at `±1` with
  exponents `±m/2`, and for `γ ≠ 0` an irregular singularity of rank one at `∞`, with formal
  solutions `e^{±iγz} z^{−1} (1 + O(z⁻¹))`; for `γ = 0` the point `∞` is regular (Legendre's
  equation), with solutions behaving like `z^ν` and `z^{−ν−1}` when `λ = ν(ν + 1)`. The factor
  equation has exponents `0` and `−m` at `±1`. For `m ≥ 1` the second solution at `1` behaves like
  `(1 − z)^{−m}`, and for `m = 0` like `log(1 − z)` (AsymptoticExpansions §10.3, with the root
  difference `m ∈ ℕ`). Hence a solution of the spheroidal equation is bounded on `(−1, 1)` exactly
  when it is `(1 − x²)^{m/2} g` with `g` analytic at `±1`, and then `g` is entire, because a
  solution analytic at `±1` continues along every path in `ℂ` without monodromy (DLMF §30.3(i), "or
  equivalently").
- **Values at the endpoints:** a solution `g` of the factor equation analytic at `1` with
  `g(1) = 0` vanishes identically: at `z = 1` the equation reads
  `−2(m + 1) g′(1) + (λ − m(m + 1)) g(1) = 0`, and the solution with exponent `0` is determined by
  `g(1)` (AsymptoticExpansions §10.3). Likewise at `−1`.

**Checks.**
- `m = 0`, `γ = 0`, `λ = 0`: the factor equation is Legendre's with solutions `1` and
  `artanh z = ½ log((1 + z)/(1 − z))`, unbounded at `±1`, as the exponent pair `{0, 0}` predicts.
- `m = 1`, `γ = 0`, `λ = 2`: `g = 1` (so `w = (1 − x²)^{1/2} = −𝖯^1_1`), and a second solution is
  `g(z) = z/(2(1 − z²)) + ½ artanh z` (from `g′ = (1 − z²)⁻²`), which is `∼ 1/(4(1 − z))` at `1`,
  as the exponent `−m = −1` predicts.
- Negative control: at `γ ≠ 0` the formal solutions at `∞` are `e^{±iγz}/z`, not `z^{n}` and
  `z^{−n−1}`; the transition is not uniform in `γ` (6.4 at `γ → 0`).

*Needs:* AsymptoticExpansions §10.3.

### 2.2 The factor equation and its power series

- **The factor equation** (Kristensson (8.19), p. 160; DLMF 30.4.4–30.4.5): see
  [Conventions](#conventions). Route: substitute `w = (1 − x²)^{m/2} g` and divide by
  `(1 − x²)^{m/2}`.
- **The power series** (DLMF 30.4.5 with 30.3.6): `factorSeries m λ γ² j` converges on the unit
  disc, is holomorphic there jointly in `(λ, γ², z)`, solves the factor equation, and has the
  initial values of its parity (`factorSeries_spec`). Route: AsymptoticExpansions §10.2 on the
  disc `|z| < 1` (the coefficients `2(m + 1)z/(1 − z²)` and `(λ − m(m + 1))/(1 − z²) + γ²` are
  holomorphic there) gives the solution with these initial values; its Taylor coefficients satisfy
  the recurrence by comparing coefficients. Joint holomorphy: the partial sums are polynomials in
  `(λ, γ², z)`, and the majorant series of the ordinary-point theorem is locally uniform in
  `(λ, γ²)`.
- **Parity:** the recurrence links `g_k` only with `g_{k±2}`, so `factorSeries m λ γ² 0` is even
  and `factorSeries m λ γ² 1` is odd.

**Checks.**
- `6 g₃ = ((m + 1)(m + 2) − γ² − λ) g₁` and `2 g₂ = (m(m + 1) − γ² − λ) g₀`: the recurrence at
  `k = 1` and `k = 0`.
- At `(m, λ, γ²) = (2, 0.7, 1.3)`, the even series has `g₂ = 2`, and `g₄ = 3.108333…`, from
  `12 g₄ = ((2 + 2)(2 + 3) − 1.3 − 0.7) g₂ + 1.3 g₀ = 18 · 2 + 1.3 = 37.3`.
- At `(m, λ, γ²) = (0, 6, 0)` the even series terminates: `g₂ = −3`, `g₄ = 0`, so
  `factorSeries 0 6 0 0 = 1 − 3z² = −2 P₂(z)`, the Legendre polynomial up to the factor `−2`.
- Negative control: at `(m, λ, γ²) = (0, 2, 0)` the odd series is `z` (`g₃ = 0`, the Legendre
  polynomial `P₁`) but the even series has `g₂ = −1` and does not terminate; it is the second
  solution `1 − z artanh z`, unbounded at `±1`, so `λ = 2` lies in the spectrum through the odd
  series only.

*Needs:* AsymptoticExpansions §10.2.

### 2.3 Other forms and special cases

- **Liouville and `ζ = γz` forms** (DLMF 30.2.2–30.2.4): the substitutions `z = cos t`,
  `w = (1 − z²)^{−1/4} u` and `ζ = γz` turn 30.2.1 into 30.2.2–30.2.3 and 30.2.4, by direct
  computation.
- **Legendre's equation** (DLMF §30.2(iii), first case; Falloon–Abbott–Wang (2), p. 5479): at
  `γ = 0`, 30.2.1 is the associated Legendre equation of SpecialFunctionsLegendre 1.3.
- **Mathieu's equation** (DLMF §30.2(iii), second case; Kristensson §8.6.3, p. 161, with
  `µ = −1/2` in (8.19)): for `μ² = 1/4`, `x = cos θ` and `w = (sin θ)^{−1/2} u`, 30.2.1 becomes
  `u″ + (a − 2q cos 2θ) u = 0` with `a = λ + 1/4 + γ²/2` and `q = γ²/4`, Mathieu's equation of
  SpecialFunctionsMathieu 1.2. This is a statement about the two equations; `μ = 1/2` is not an
  integer order, and no function of this roadmap is identified with a Mathieu function.
- **Spherical Bessel equation** (Falloon–Abbott–Wang (18), p. 5481; DLMF §30.2(iii), third
  case, which says only that 30.2.4 is then satisfied by spherical Bessel functions): with
  `ζ = γz` and `w = (1 − z⁻²)^{m/2} f(ζ)`, the limit `γ → 0` with `ζ` and `m` fixed gives
  `ζ² f″ + 2ζ f′ + (ζ² − λ) f = 0`, the spherical Bessel equation of order `n` when
  `λ = n(n + 1)`; this is the form in which the radial functions of Layer 6 reduce to
  `ψ^{(j)}_n(ζ)` at infinity.
- **Confluent Heun form**: owned by SpecialFunctionsHeun (its Layer 7, Examples), with
  Kristensson §8.6.2, pp. 160–161; consumed, not restated.

**Checks.**
- The Mathieu reduction, by symbolic computation: `((sin θ)^{1/2})·` (30.2.1 at `μ² = 1/4`
  applied to `u/(sin θ)^{1/2}`) minus `u″ + (λ + 1/4 + γ²/2 − (γ²/2) cos 2θ) u` is
  `0`.
- At `γ² = 0` the Mathieu parameters are `q = 0`, `a = λ + 1/4`; with `λ = ν(ν + 1)`,
  `a = (ν + 1/2)²`, the characteristic values of `cos((ν + ½)θ)`.
- Negative control: without the factor `(sin θ)^{−1/2}`, the substitution `x = cos θ` alone
  leaves a first-derivative term `cot θ · u′`.

*Needs:* SpecialFunctionsLegendre 1.3; SpecialFunctionsMathieu 1.2; SpecialFunctionsHeun Layer 7
(Examples).

### 2.4 Dependence on the parameters

- **The solution regular at `1`** (derived; the Frobenius construction of AsymptoticExpansions
  §10.3 carried out with parameters): for all `(λ, γ²) ∈ ℂ²` the factor equation has a unique
  solution `h(z; λ, γ²)` analytic at `z = 1` with `h(1) = 1`; it is holomorphic on `|z − 1| < 2`,
  and jointly holomorphic in `(z, λ, γ²)` on `{|z − 1| < 2} × ℂ²`. Route: in `t = z − 1` the factor
  equation reads `t(1 + t/2) h″ + (m + 1)(1 + t) h′ − ½(λ − m(m + 1) − γ² t(t + 2)) h = 0`, with
  exponents `0`, `−m` at `t = 0`. The coefficients of `h = ∑ h_k t^k` satisfy
  `k(k + m) h_k = (terms in h_{k−1}, h_{k−2}, h_{k−3})` with coefficients polynomial in
  `(k, λ, γ²)`, and `k(k + m) ≠ 0` for `k ≥ 1`, so each `h_k` is a polynomial in `(λ, γ²)`. The
  majorant argument of the ordinary-point theorem (as in 2.2), with the nearest other singular
  point at `t = −2`, bounds `|h_k| ≤ C ρ^{−k}` for every `ρ < 2`, with `C` locally uniform in
  `(λ, γ²)`; so the series converges locally uniformly and the limit is jointly holomorphic.
  Uniqueness: the other Frobenius solution is unbounded at `1` (2.1).
- **The eigenvalue functions** (derived): `F_j(λ, γ²)`, the value at `z = 0` of
  `(1 − z²)^{m+1} 𝒲{factorSeries m λ γ² j, h}`, is entire in `(λ, γ²)` (by 2.2 and the first
  bullet; `z = 0` lies in both discs), and vanishes exactly when `factorSeries m λ γ² j` is
  entire: by Abel's identity (Tau Ceti's, in `TauCeti/Analysis/ODE/Wronskian.lean`, with
  `p = (1 − z²)^{m+1}`) the expression is constant in `z`, and it vanishes iff the series
  is a multiple of `h`, that is (2.1) analytic at `1`, hence (parity) at `−1`, hence entire.

**Checks.**
- `(m, λ, γ²) = (0, 2, 0)`: `h(z) = z`, the Legendre polynomial `P₁`.
- `(m, λ, γ²) = (1, 2, 0)`: `h(z) = 1`, since `λ = m(m + 1)` makes the constant a solution.
- The first coefficient, from the equation at `t = 0`: `h′(1) = (λ − m(m + 1))/(2(m + 1))`,
  independent of `γ²`; at `(0, 2, γ²)` it is `1`, as for `h = z` at `γ² = 0`.
- Negative control: at `(0, 2, 0)` the even series `1 − z artanh z` is not `h`: it is unbounded
  at `1`, and `F_0(2, 0) ≠ 0` while `F_1(2, 0) = 0`.

*Needs:* AsymptoticExpansions §10.3 (applied, with the parameters carried along); Tau Ceti
`TauCeti/Analysis/ODE/Wronskian.lean` (Abel's identity,
TauCeti.mul_wronskian_eq_of_sturmLiouville).

### Dependencies

AsymptoticExpansions §§10.2–10.3; SpecialFunctionsLegendre 1.3; SpecialFunctionsMathieu 1.2;
SpecialFunctionsHeun Layer 7.

## Layer 3: the eigenvalues

### 3.1 Existence, simplicity and ordering

- **The spectrum** (DLMF §30.3(i) and 30.3.1; Osipov–Rokhlin–Xiao Theorem 2.5, p. 9, for
  `m = 0`, `γ² > 0`; Falloon–Abbott–Wang §2.1, p. 5479): `spheroidalSpectrum m γ²` is infinite,
  discrete and bounded below; `λ^m_n(γ²)`, `n ≥ m`, strictly increase and exhaust it; at
  `λ^m_n(γ²)` the power series of parity `n − m` is entire, and every entire solution of the
  factor equation is a multiple of it (`spheroidalEigenvalue_spec`).
- **Reality** is built into the definition (the spectrum is a set of reals); the route also shows
  that no nonreal `λ` admits an entire solution, by Green's identity
  `(λ − λ̄) ∫₋₁¹ (1 − x²)^m |g|² dx = 0`, the boundary terms `(1 − x²)^{m+1}(g ḡ′ − g′ ḡ)`
  vanishing at `±1`.

Route. (a) *Simplicity.* For two entire solutions `g₁`, `g₂` at the same `λ`,
`(1 − z²)^{m+1} 𝒲{g₁, g₂}` is constant (Abel's identity for the factor equation, which is in
Sturm–Liouville form with `p = (1 − z²)^{m+1}` after multiplication by `(1 − z²)^m`: Tau Ceti's,
in `TauCeti/Analysis/ODE/Wronskian.lean`, on `ℂ`) and vanishes at
`z = 1`, so `g₁`, `g₂` are dependent. (b) *Parity.* `g(−z)` is again a solution, so by (a) every
entire solution is even or odd, hence a multiple of `factorSeries m λ γ² j` for the matching `j`.
(c) *Existence and discreteness.* Let `𝖯̂^m_N = ((N + ½)(N − m)!/(N + m)!)^{1/2} 𝖯^m_N`,
`N ≥ m`, which form a Hilbert basis of `L²(−1, 1)` (4.3, first step). In this basis the operator
`g ↦ −((1 − x²) w′)′ + (m²/(1 − x²) − γ²(1 − x²)) w` (on `w = (1 − x²)^{m/2} g`) is `T = D − γ²M`,
`D = diag(N(N + 1))`, with `M` the bounded symmetric tridiagonal matrix of multiplication by
`1 − x²` (from the recurrences of SpecialFunctionsLegendre 1.4 for `x 𝖯^m_N`). For
`c > |γ²| ‖M‖ + 1`, `(T + c)⁻¹ = (D + c)⁻¹ (I − γ² M (D + c)⁻¹)⁻¹` is compact (the diagonal
`(D + c)⁻¹` is Hilbert–Schmidt, since `∑ (N(N + 1) + c)⁻² < ∞`; Tau Ceti's
ContinuousLinearMap.isCompactOperator_of_hilbertSchmidtEnergy_ne_top), self-adjoint and
injective, so Tau Ceti's ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector gives a
Hilbert basis of eigenvectors of `(T + c)⁻¹`; its eigenvalues `ρ_i` over this orthonormal family
tend to `0` (compactness), are nonzero (injectivity) and are infinitely many (`L²(−1, 1)` is
infinite-dimensional and the eigenspaces are one-dimensional by (a)), so the eigenvalues
`λ_i = ρ_i⁻¹ − c` of `T` are infinitely many and accumulate only at `+∞`. (d) *Eigenvectors
are entire solutions and conversely.* An eigenvector `a` of `T` has `∑ N² |a_N|² < ∞`, so
`w = ∑ a_N 𝖯̂^m_N` is a weak solution of 30.2.1 on `(−1, 1)`, hence a classical one, and lies in
the form domain near `±1`, which excludes the second Frobenius solution of 2.1; so `w` is bounded
and `g` is entire by 2.1. Conversely, for an entire solution the Ferrers coefficients of `w` (4.4)
satisfy the recurrence 30.8.4, by Green's identity against `𝖯^m_N` and the recurrences of
SpecialFunctionsLegendre 1.4, so they form an eigenvector of `T`. (e) *Identification with DLMF* (a
remark, proved after 4.2): the zero count of 4.2 is `n − m` at `λ^m_n`, which identifies the
`(n − m)`-th element of the spectrum with DLMF's `λ^m_n`, the eigenvalue with `n − m` zeros.
(f) *Continuity in `γ²`* (the next bullet). (g) *Parity of the `k`-th eigenvalue.* Write
`λ_k(s)` for the `k`-th element of the spectrum at `γ² = s` and `p_k(s)` for the parity of its
entire solution, well defined by (a)–(b). Fix `s₀` and `j = p_k(s₀)`. The function
`F_{1−j}(λ, s)` of 2.4 is continuous (indeed entire) in `(λ, s)` and vanishes exactly when the
series of parity `1 − j` is entire; it does not vanish at `(λ_k(s₀), s₀)` by (a), so by (f) it does
not vanish at `(λ_k(s), s)` for `s` near `s₀`, and `p_k(s) = j` there. So `p_k` is locally constant,
hence constant on `ℝ`, and at `s = 0` it is `k mod 2`: by 3.2 the `k`-th element is
`(m + k)(m + k + 1)`, with entire solution `(1 − z²)^{−m/2} 𝖯^m_{m+k}`, a polynomial of parity `k`
(SpecialFunctionsLegendre 2.1). 3.2 uses only (a)–(d), so there is no circularity, and 4.1–4.2 use
the parity proved here.
- **Lipschitz dependence on `γ²`** (derived): `|λ^m_n(s) − λ^m_n(s′)| ≤ |s − s′|`
  (`spheroidalEigenvalue_lipschitz`). Route: in the Ferrers basis of (c), `T(s) = D − sM` with
  `0 ≤ M ≤ 1`, since `M` is multiplication by `1 − x² ∈ [0, 1]`. The min–max principle
  `λ_k(s) = min_V max_{v ∈ V, ‖v‖ = 1} ⟨T(s) v, v⟩`, over the `(k + 1)`-dimensional subspaces `V`
  of the operator domain `{v : ∑ N² |v_N|² < ∞}`, is proved here from the eigenbasis of (c) by the
  dimension count of the finite-dimensional Courant–Fischer theorem: `V` spanned by the first
  `k + 1` eigenvectors gives `≤`, and every such `V` meets the closed span of the eigenvectors of
  index `≥ k`, which has codimension `k`, giving `≥`. Since
  `|⟨T(s) v, v⟩ − ⟨T(s′) v, v⟩| ≤ |s − s′| ‖v‖²`, the bound follows.

**Checks.**
- `λ^2_4(10) = 13.97907 34498 47178 99…`, against DLMF's `13.97907345` (Example in §30.16(i),
  30.16.5).
- At `(m, γ²) = (1, 4)`, `λ^1_1, …, λ^1_5` are `−1.26588 89744`, `3.65314 95620`,
  `9.88149 34166`, `17.94014 37190`, `27.96273 89119`, strictly increasing; at `(1, −4)` they are
  `5.11855 33907`, `8.22274 73334`, `14.16324 50572`, `22.09765 52302`, `32.06570 67754`.
- Lipschitz bound: `λ^1_1(−4) − λ^1_1(4) = 6.38444 23651 ≤ 8` and
  `λ^1_2(−4) − λ^1_2(4) = 4.56959 77714 ≤ 8`, from the values above.
- At `(m, n, γ²) = (0, 2, 3)` and `λ = λ^0_2(3)`, the even series has `|g_{100}| ≈ 4.1 · 10⁻⁵³`
  (entire); at `λ + 0.01` (negative control) `|g_{100}| ≈ 4.5 · 10⁻⁵`, the polynomial decay of a
  series with radius `1`.

*Needs:* SpecialFunctionsLegendre 1.4, 2.1, 2.4; SpecialFunctionsMathieu Conventions (`nthLeast`);
AsymptoticExpansions §10.3; 3.2 (for step (g)); Tau Ceti's
ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector,
ContinuousLinearMap.isCompactOperator_of_hilbertSchmidtEnergy_ne_top and
`TauCeti/Analysis/ODE/Wronskian.lean` (Abel's identity,
TauCeti.mul_wronskian_eq_of_sturmLiouville).

### 3.2 The values at `γ² = 0`

- **Legendre values** (DLMF 30.3.3): `λ^m_n(0) = n(n + 1)` (`spheroidalEigenvalue_zero`). Route:
  at `γ = 0` the factor equation has the entire solutions `(1 − x²)^{−m/2} 𝖯^m_n`, `n ≥ m`,
  polynomials of degree `n − m` (SpecialFunctionsLegendre 1.5, 14.6.1), so `n(n + 1)` is in the
  spectrum for `n ≥ m`; conversely the Ferrers coefficients of an eigenfunction at `γ = 0` satisfy
  `(N(N + 1) − λ) a_N = 0`, so `λ = N(N + 1)` with `N ≥ m`.

**Checks.**
- `λ^m_n(0) − n(n + 1) = 0` to working precision from the Ferrers-basis matrix for
  `(m, n) = (0, 0), (0, 1), (1, 1), (1, 2), (2, 4), (0, 5)`.
- Negative control: at `γ = 0`, `m = 1`, `λ = 0 = 0 · 1` is not an eigenvalue, since `N = 0 < m`
  and `𝖯^1_0 = 0`; `λ^1_1(0) = 2`.
- `λ^0_0(0) = 0` with eigenfunction `𝖯s^0_0(x, 0) = 1`.

*Needs:* SpecialFunctionsLegendre 1.5.

### 3.3 Dependence on `γ²`

- **Analyticity and the derivative** (DLMF §30.3(ii) and 30.3.4; Osipov–Rokhlin–Xiao Theorem
  7.12, p. 240, and Corollary 7.3, pp. 241–242, for `m = 0`): `λ^m_n` is real analytic in `γ²`, with
  `dλ^m_n/dγ² = −∫₋₁¹ (1 − x²) 𝖯s² dx / ∫₋₁¹ 𝖯s² dx ∈ (−1, 0)`
  (`hasDerivAt_spheroidalEigenvalue`). Route: the function `F_j(λ, γ²)` of 2.4 is entire in
  `(λ, γ²)` and vanishes exactly on the eigenvalues of parity `j`; `∂F_j/∂λ ≠ 0` there by the Green
  identity for `∂g/∂λ` (with `∂h/∂λ` from 2.4), so Tau Ceti's
  AnalyticAt.exists_analyticAt_eventually_eq_zero_iff gives an analytic branch through each
  eigenvalue, and near that eigenvalue the zero set of `F_j` is the graph of the branch; since
  `λ^m_n` is continuous (3.1, Lipschitz) and lies in that zero set (parity, 3.1), it coincides with
  the branch near each point, so it is real analytic. The derivative is the Hellmann–Feynman formula
  (the differentiation in `γ²` up to `x = ±1` is justified by the next bullet): differentiate the
  equation in `γ²`, multiply by `w` and integrate; the boundary terms vanish at `±1`. The ratio lies
  in `(−1, 0)` since `0 < 1 − x² < 1` on `(−1, 1)` and `𝖯s ≢ 0`.
- **Analytic dependence of the eigenfunction** (derived): the unnormalized eigenfunction
  `s(z; γ²) = factorSeries m λ^m_n(γ²) γ² ((n − m) % 2)` and the normalized
  `g = angularFactor m n γ²` are real analytic in `(x, γ²)` on a neighbourhood of `[−1, 1] × ℝ`.
  Route: on `|z| < 1`, `s` is analytic in `(z, γ²)` by 2.2 and the analyticity of `λ^m_n` just
  proved. Near `z = 1`, `s = c(γ²) h(z; λ^m_n(γ²), γ²)` with `c(γ²) = s(½; γ²)/h(½; λ^m_n(γ²), γ²)`,
  analytic wherever `h(½) ≠ 0` (otherwise use another base point in `(0, 1)`, where `h` has only
  isolated zeros), and `h` is analytic there by 2.4; near `z = −1` use the parity of `s`. The
  normalizing integral `∫₋₁¹ (1 − x²)^m s²` is then analytic and positive, and the sign factor is
  locally constant, because `s(0)` (resp. `s′(0)`) is `1`.
- **Bounds** (from 30.3.3–30.3.4 by the mean value theorem): for `γ² > 0`,
  `n(n + 1) − γ² < λ^m_n(γ²) < n(n + 1)`, and for `γ² < 0` the reverse,
  `n(n + 1) < λ^m_n(γ²) < n(n + 1) − γ²`; a one-step corollary of the derivative bound and 3.2,
  stated in prose.
- **Continuation to complex `γ²`**: each `λ^m_n` extends holomorphically to an open set
  `U^m_n ⊆ ℂ` containing `ℝ`, the union of the discs about the real points on which the implicit
  root theorem gives the branch (the local branches agree on overlaps by uniqueness and on `ℝ`);
  `U^m_n` depends on `m`, `n` and is not specified further. For the power series 30.3.8 see 3.4.

**Checks.**
- At `(m, n, γ²) = (0, 0, 2)`: the central difference of `λ^0_0` and the Hellmann–Feynman ratio
  both give `−0.72002 69964 91237 02304`, and `λ^0_0(2) = −1.38868 56690 3…`, inside `(−2, 0)`.
- At `(1, 3, 5)`: `−0.52746 43981 87018 31587` both ways, and
  `λ − 12 = −2.64596 50452 9 ∈ (−5, 0)`.
- Oblate, `(2, 2, −3)`: `−0.84444 23170 95340 10206` both ways, and
  `λ − 6 = 2.55291 37276 2 ∈ (0, 3)`; `(0, 1, −6)`: `−0.32593 78584 48183 55416`, and
  `λ − 2 = 2.16894 94074 5 ∈ (0, 6)`.
- Negative control: the weight `x²` in place of `1 − x²` (from the form `γ²x²` of the
  potential, which shifts `λ` by `γ²`) gives
  `−∫ x² 𝖯s²/∫ 𝖯s² = −1 + 0.72002 69964 9 = −0.27997 30035 1` at `(0, 0, 2)`, against the
  derivative `−0.72002 69964 9`.
- The sign of the derivative is not that of `γ²`; in both the prolate and the
  oblate case `λ^m_n` decreases, so the bounds reverse with the sign of `γ²`.

*Needs:* AsymptoticExpansions §10.3; Tau Ceti's
AnalyticAt.exists_analyticAt_eventually_eq_zero_iff; Mathlib's
`intervalIntegral.integral_mul_deriv_eq_deriv_mul`.

### 3.4 The Taylor coefficients at `γ² = 0`

- **Second-order expansion** (DLMF 30.3.8–30.3.9):
  `λ^m_n(γ²) = n(n + 1) + ℓ₂ γ² + ℓ₄ γ⁴ + O(γ⁶)` with
  `2ℓ₂ = −1 − (2m − 1)(2m + 1)/((2n − 1)(2n + 3))` and

```text
2ℓ₄ = (n − m − 1)(n − m)(n + m − 1)(n + m) / ((2n − 3)(2n − 1)³(2n + 1))
      − (n − m + 1)(n − m + 2)(n + m + 1)(n + m + 2) / ((2n + 1)(2n + 3)³(2n + 5))
```

  (`spheroidalEigenvalue_taylor`). All denominators are odd, hence nonzero, and the first term of
  `ℓ₄` vanishes for `n ≤ m + 1`. Route: Rayleigh–Schrödinger perturbation theory in the Ferrers
  basis of 3.1, where `M` is tridiagonal with explicit entries: `ℓ₂ = −M_{nn}` and
  `ℓ₄ = ∑_{N = n ± 2} M_{nN}²/(n(n + 1) − N(N + 1))`. Justification: the normalized Ferrers
  coefficient vector `a(γ²)` of the eigenfunction (30.8.2) is real analytic in `γ²` with values in
  the operator domain, by the analytic dependence of the eigenfunction (3.3); expanding
  `(D − γ²M) a = λ a` in powers of `γ²` and comparing coefficients, componentwise, gives `ℓ₂` and
  `ℓ₄`.

**Checks.**
- `(m, n) = (0, 0)`: `ℓ₂ = −2/3 = −∫₋₁¹ (1 − x²) dx/2`, `ℓ₄ = −2/135 = −0.01481 48148…`, and the
  numerical second differences of `λ^0_0` at `γ² = ±10⁻⁶` agree to 12 digits.
- `(1, 1)`: `ℓ₂ = −4/5`, `ℓ₄ = −4/875 = −0.00457 14285 7…`; `(0, 2)`: `ℓ₂ = −10/21`,
  `ℓ₄ = 0.01015 00917 8…`; `(2, 4)`: `ℓ₂ = −46/77`, `ℓ₄ = −0.00021 39873 96…`; all agree with the
  numerical derivatives.
- Negative control: the form `ℓ₂ = −½(1 − (4m² − 1)/((2n − 1)(2n + 3)))` (a dropped sign) gives
  `−1/3` at `m = n = 0`, against the derivative `−2/3`.

*Needs:* SpecialFunctionsLegendre 1.4 (the entries of `M`).

### 3.5 Large `n`

- **The law** (DLMF 30.3.2): `λ^m_n(γ²) = n(n + 1) − γ²/2 + O(n⁻²)` as `n → ∞`, for fixed `m` and
  `γ²` (`spheroidalEigenvalue_isBigO_atTop`). Route: the bounds of 3.3 confine `λ^m_n` near
  `n(n + 1)`. In the Ferrers basis, `M_{NN} = ½ + O(N⁻²)` (from `∫(1 − x²)(𝖯̂^m_N)²`, an explicit
  rational function of `N`), and the off-diagonal entries `M_{N,N±2} = O(1)` couple to diagonal
  entries `N(N + 1)` at distance `≥ 4N + 2`; a Feshbach reduction to the `3 × 3` block
  `{n − 2, n, n + 2}` with a geometric bound on the complement gives the error `O(n⁻²)`, the
  first-order contributions of `N = n ± 2` cancelling to that order.

**Checks.**
- At `(m, γ²) = (0, 3)`: `n² (λ^0_n(3) − n(n + 1) + 3/2) = 0.60438, 0.62709, 0.64079` at
  `n = 10, 20, 40`: bounded, as the law says.
- At `(0, −3)`: `−0.08221, −0.08848, −0.09125`.
- Negative control: without the correction `−γ²/2`, `n² (λ^0_n(3) − n(n + 1))` is
  `−149.39562` at `n = 10` and grows like `−3n²/2`: the correction is of order `n⁰`.

*Needs:* SpecialFunctionsLegendre 1.4 (the entries of `M`).

### Dependencies

Layer 2; the first step of 4.3 and the recurrence of 4.4 (the Ferrers basis), which do not use
Layer 3; SpecialFunctionsLegendre 1.4, 1.5, 2.1, 2.4, 3.3; SpecialFunctionsMathieu Conventions;
AsymptoticExpansions §10.3; Tau Ceti's spectral theorem, Hilbert–Schmidt compactness and analytic
implicit root theorem.

## Layer 4: the angular functions

### 4.1 Normalization, signs and parity

- **The angular functions** (DLMF §30.4(i), 30.4.1, 30.4.3; Falloon–Abbott–Wang (6), p. 5479, and
  the sign rule on p. 5480): `𝖯s^m_n(·, γ²)` solves 30.2.1 with `μ = m` and `λ = λ^m_n(γ²)` on
  `(−1, 1)`, has the norm 30.4.1 and the signs of the sign rule of §30.4(i), p. 699, and
  `𝖯s^m_n(−x, γ²) = (−1)^{n−m} 𝖯s^m_n(x, γ²)` (`spheroidalPs_spec`). Route: 3.1 and 2.2; the
  integral in the normalization is positive because the series is not identically zero on `(−1, 1)`.
- **`γ² = 0`** (DLMF 30.4.2; Falloon–Abbott–Wang, p. 5480):
  `𝖯s^m_n(x, 0) = 𝖯^m_n(x)` (`spheroidalPs_zero_param`). Route: 3.2 and simplicity; the norm is
  SpecialFunctionsLegendre 2.4 (14.17.6), and the sign of `𝖯^m_n(0)` (resp. its derivative) is
  `(−1)^{(n+m)/2}` (resp. `(−1)^{(n+m−1)/2}`), by SpecialFunctionsLegendre 4.1 (14.5.1–14.5.2).
- **Continuity in `γ²`:** `γ² ↦ 𝖯s^m_n(x, γ²)` is real analytic (3.3, analytic dependence of the
  eigenfunction), and the sign rule of
  Falloon–Abbott–Wang (continuity from `𝖯^m_n` at `γ = 0`) gives the same function as the sign rule
  of §30.4(i), because `𝖯s^m_n(0, γ²)` (resp. its derivative) never vanishes (2.2: an even solution
  with `g(0) = 0` is `0`).

**Checks.**
- `𝖯s^1_2(0.37, 3) = −1.09437 29061 70457 74`, by the power series of `Suggested.lean` and by the
  Ferrers sum 30.8.1 alike; `𝖯s^0_0(0.37, 3) = 1.07783 64153 85323 67`;
  `𝖯s^2_3(0.37, 1) = 4.84199 22155 02238 96`.
- Parity: `𝖯s^m_n(−0.37, γ²) − (−1)^{n−m} 𝖯s^m_n(0.37, γ²) = 0` at `(m, n, γ²) = (0, 0, 3)`,
  `(0, 1, 3)`, `(1, 2, 3)`, `(1, 3, −2)`, `(2, 4, 10)`, `(2, 3, 1)`, and the sign conditions hold.
- `𝖯s^m_n(0.6, 0) − 𝖯^m_n(0.6) = 0` (to `10⁻⁵⁰`) at `(m, n) = (0, 2), (1, 2), (2, 3)`.
- Negative control: `𝖯s^1_1(0, 0) = 𝖯^1_1(0) = −1`; Flammer's sign rule `(−1)^m 𝖯^m_n(0)` of
  DLMF 30.1.2 would give `+1`, so the two conventions differ by `(−1)^m` and
  `S^{(1)}_{11}(γ, x) = d_{11}(γ) 𝖯s^1_1(x, γ²)` with `d_{11}(0) = −1`.

*Needs:* SpecialFunctionsLegendre 2.4, 4.1.

### 4.2 Zeros

- **Zero count** (DLMF §30.4(ii); Osipov–Rokhlin–Xiao Theorem 2.3, p. 8, for `m = 0`):
  `𝖯s^m_n(·, γ²)` has exactly `n − m` zeros in `(−1, 1)`, all simple, and its entire factor does
  not vanish at `±1` (`spheroidalPs_zeros`). Route: `g(±1) ≠ 0` by 2.1; zeros in `(−1, 1)` are
  simple (an ordinary point), so by the analytic dependence of `g` and `g′` on `γ²`, uniformly on
  `[−1, 1]` (3.3), the number of zeros in `(−1, 1)` is locally constant in `γ²`, and at `γ² = 0` it
  is `n − m` by SpecialFunctionsLegendre 6.2 (`𝖯^{−m}_n`, a multiple of `𝖯^m_n` by its 1.5, has
  `⌈n − m⌉ = n − m` zeros).

**Checks.**
- The entire factor has `3, 3, 4, 5` sign changes on `(−1, 1)` at
  `(m, n, γ²) = (0, 3, 10), (1, 4, −10), (2, 6, 30), (0, 5, 50)`: `n − m` each time.
- `g(1) = 0.96477 77367` at `(0, 3, 10)`, `−11.17221 366` at `(1, 4, −10)`,
  `141.74790 43` at `(2, 6, 30)`, nonzero, with `g(−1) = (−1)^{n−m} g(1)`.
- Negative control: the zero count `n` (not `n − m`) fails at `(1, 4, −10)`: three zeros.

*Needs:* SpecialFunctionsLegendre 1.5, 6.2.

### 4.3 Orthogonality and completeness

- **Orthogonality** (DLMF 30.4.6): for `k ≠ n`, `∫₋₁¹ 𝖯s^m_k 𝖯s^m_n = 0`
  (`integral_spheroidalPs_mul`). Route: Green's identity, the boundary terms vanishing at `±1`, and
  `λ^m_k ≠ λ^m_n` (3.1).
- **Completeness of the Ferrers functions of one order** (first step): for fixed `m`, the
  normalized `𝖯̂^m_N`, `N ≥ m`, form a Hilbert basis of `L²(−1, 1)`. Route: if `f ∈ L²(−1, 1)` is
  orthogonal to all of them, `F(θ, φ) = f(cos θ) e^{imφ}` is orthogonal to every `Y_{l,m′}`
  (for `m′ ≠ m` by the `φ`-integral, for `m′ = m` by hypothesis), so `F = 0` by
  SpecialFunctionsLegendre 3.3, and `f = 0`.
- **Completeness** (DLMF 30.4.7–30.4.9; Osipov–Rokhlin–Xiao Theorem 2.3, p. 8, for `m = 0`): the
  normalized `𝖯s^m_{m+i}`, `i ≥ 0`, form a Hilbert basis of `L²(−1, 1)`
  (`spheroidalPs_hilbertBasis`). Route: they are the eigenvectors of `T` in 3.1, transported by
  the first step; 3.1 shows every eigenvector of `T` is one of them.

**Checks.**
- `∫₋₁¹ 𝖯s^1_1 𝖯s^1_3 = 9 · 10⁻⁵²` at `γ² = 4`, `∫ 𝖯s^1_2 𝖯s^1_4 = −3 · 10⁻⁵⁰` at `γ² = −4`, and
  `∫ 𝖯s^0_0 𝖯s^0_2 = 5 · 10⁻⁵⁰` at `γ² = 7`.
- Negative control: different orders are not orthogonal: `∫₋₁¹ 𝖯s^0_2 𝖯s^2_2 = −0.54902 73301…`
  at `γ² = 4`; 30.4.6 needs equal `m`.
- The normalizing constant of `𝖯s^1_2` in the basis is `√(5 · 1!/(2 · 3!)) = √(5/12)`, from the
  norm `2 · 3!/(5 · 1!) = 12/5`.

*Needs:* SpecialFunctionsLegendre 3.3; Mathlib's `HilbertBasis.mkOfOrthogonalEqBot`.

### 4.4 Expansion in Ferrers functions

- **The expansion and the recurrence** (DLMF 30.8.1–30.8.5; Falloon–Abbott–Wang (3)–(4), p. 5479,
  and (7), p. 5479, for the normalization): the series
  `𝖯s^m_n(x, γ²) = ∑_{k ≥ −R} (−1)^k a^m_{n,k}(γ²) 𝖯^m_{n+2k}(x)` converges at every
  `x ∈ [−1, 1]`; the coefficients solve 30.8.4 with `A_k`, `B_k`, `C_k` of
  30.8.3 (and `A_{−R} = 0`); they satisfy the normalization 30.8.5; and at `γ² = 0`,
  `a^m_{n,k}(0) = δ_{k0}` (`ferrersCoeff_spec`; its Lean form takes `x ∈ (−1, 1]`, because the
  supplier's `ferrersP` is defined on the cut plane and its value at `−1` is junk for `m = 0`; the
  point `x = −1` follows by parity). Route: the coefficients are those of 30.8.2 in the
  Hilbert basis of 4.3, so the series converges in `L²`; 30.8.4 is the eigenvector equation of
  `T` (3.1); the superexponential decay below gives uniform convergence on `[−1, 1]`
  (`|𝖯^m_N| ≤ (N + m)!/(N − m)!`-type bounds); 30.8.5 is 30.4.1 by Parseval with
  SpecialFunctionsLegendre 2.4 (14.17.6) and 30.8.6. Parity of `𝖯s^m_n` kills the terms of
  degree `n + 2k + 1`.
- **Ratio asymptotics** (DLMF 30.8.7, and 30.8.8 for `γ² ≠ 0`; Falloon–Abbott–Wang, p. 5479, for
  the minimality of the coefficient solution): for `γ² ≠ 0` the coefficients are eventually
  nonzero, `k² a_k/a_{k−1} = γ²/16 + O(1/k)`, and
  `(λ − B_k)/A_k · a_k/a_{k−1} = 1 + O(k⁻⁴)` (`ferrersCoeff_ratio`). Route: the recurrence with
  `A_k → −γ²/4`, `C_k → −γ²/4`, `B_k ∼ 4k²` has a dominant and a minimal solution
  (Poincaré–Perron, by the explicit ratio bounds of the recurrence); `a_k` is minimal, being in
  `ℓ²`, and substituting `a_k/a_{k−1} = γ²/(16k²) (1 + r_k)` into 30.8.4 gives `r_k = O(1/k)`; the
  second statement is 30.8.4 divided by `A_k a_{k−1}`, with `C_k a_{k+1}/(A_k a_{k−1}) = O(k⁻⁴)`.
- **Junk at `γ² = 0`:** at `γ² = 0`, `a_k = 0` for `k ≠ 0` and `A_k = 0`, so the ratios of 30.8.7
  (`k² a_k/a_{k−1}`, `k ≥ 2`) and of 30.8.8 are `0/0`; both are stated for `γ² ≠ 0`.

**Checks.**
- At `(m, n, γ²) = (1, 3, 4)`: `a_{−1} = −0.12321 78731 14`, `a₀ = 0.99563 19112 48`,
  `a₁ = 0.04203 72262 745`, by the integral 30.8.2 and by the eigenvector of the Ferrers-basis
  matrix alike; the residuals of 30.8.4 at `k = −1, 0, 1` are below `10⁻⁴⁹`.
- 30.8.5 at `(1, 3, 4)`: `∑ a_k a^{−1}_k/(7 + 4k) − 1/7 = −1.6 · 10⁻²⁹` with `k ≤ 6` (the
  truncation error).
- 30.8.7 at `(m, n, γ²) = (1, 1, 4)`: `k² a_k/a_{k−1} − 1/4 = −0.02339` at `k = 20` and
  `−0.01208` at `k = 40` (halving with `k`, as `O(1/k)` says); 30.8.8:
  `k⁴((λ − B_k)/A_k · a_k/a_{k−1} − 1) = 0.04911`, `0.05528` (bounded).
- Negative control: at `γ² = 0`, `a^1_{1,1}(0) = 0` and `A_1 = 0`: the printed 30.8.8 is
  undefined there.
- `A_{−R} = 0`: at `(m, n) = (1, 2)`, `A_0 = 0` and `A_1 = −0.51428 57142 9…` at `γ² = 3`
  (`ferrersRecA_neg`).
- At `γ² = 0`, `B_k = (n + 2k)(n + 2k + 1)`.
- At `γ² = 0`, `A_k = C_k = 0`.
- `A_k`, `C_k → −γ²/4` as `k → ∞`: at `(m, n, γ²) = (0, 2, 3)` and `k = 99` they are
  `−0.75377 36` and `−0.74629 17`.
- Negative control for `A_k`: with `n + m` in place of `n − m` in the numerator of `A_k`,
  `A_0 = −6` at `(m, n, γ²) = (1, 2, 3)`, and `A_{−R} = 0` fails.
- Negative control for `C_k`: with `n − m` in place of `n + m` in the numerator of `C_k`, the
  matrix gives `λ^1_2(4) = 3.69590 73582` instead of `3.65314 95620`.
- Negative control for `B_k`: Falloon–Abbott–Wang (5), p. 5479, print the denominator of the
  `γ²`-term of `B` as `(2ν + 4k + 3)(2ν + 4k + 5)` instead of `(2n + 4k − 1)(2n + 4k + 3)`; with
  it the matrix gives `λ^2_4(10) = 16.76326` (against `13.97907`) and `dλ^0_0/dγ²(0) = +0.1333`,
  violating 3.3.
- `a^{−m}_{n,k}` (30.8.6) at `(m, n, γ²) = (1, 3, 4)`: the factor
  `(n − m)! (n + m + 2k)!/((n + m)! (n − m + 2k)!)` is `1/6`, `1`, `5/2` at `k = −1, 0, 1`, so
  `a^{−1}_{3,k}(4) = −0.02053 63121 9`, `0.99563 19112 5`, `0.10509 30656 9`.
- At `γ² = 0`, `a^{−m}_{n,k}(0) = δ_{k0}`.
- Negative control for `a^{−m}_{n,k}`: the reciprocal factor, which would convert in the other
  direction, gives `a^{−1}_{3,1} = 0.01681 5` instead of `0.10509 30656 9`.

*Needs:* SpecialFunctionsLegendre 1.4, 2.4.

### 4.5 The nonvanishing of `A^{−m}_n`

- **Value at the endpoint** (derived; DLMF 30.11.4 asserts `A^{−m}_n ≠ 0` without proof):
  `A^{−m}_n(γ²) = (−1)^m 2^m m! (n − m)!/(n + m)! · g(1)`, where `g` is the entire factor, and
  `A^{−m}_n(γ²) > 0` (`spheroidalAminus_eq`). Route: divide 30.8.1, with `a^m` rewritten through
  30.8.6, by `(1 − x²)^{m/2}` and let `x → 1⁻`, using
  `𝖯^m_N(x)/(1 − x²)^{m/2} → (−1)^m (N + m)!/(2^m m! (N − m)!)` (SpecialFunctionsLegendre 4.5) and
  the uniform convergence of 4.4; `g(1) ≠ 0` by 2.1, and the sign of `(−1)^m g(1)` is constant in
  `γ²` (it never vanishes, 3.3) and positive at `γ² = 0`, where `A^{−m}_n(0) = 1`.

**Checks.**
- `A^{−m}_n(γ²)` by the sum and by the endpoint formula agree to 18 digits:
  `0.70812 73946 90837 246` at `(m, n, γ²) = (0, 0, 3)`, `0.80902 96801 17579 692` at `(1, 2, 5)`,
  `1.11379 58910 22858 91` at `(2, 5, −7)`, `0.39041 89823 18603 433` at `(3, 3, 20)`; all
  positive.
- At `γ² = 0`, `(m, n) = (2, 4)`: `A^{−2}_4(0) = 1 = 2² · 2! · 2!/6! · g(1)` with
  `g(1) = 𝖯^2_4(x)/(1 − x²)|_{x=1} = 45`, and `16 · 45/720 = 1`.
- Negative control: without the factor `(−1)^m`, the formula gives `A^{−1}_2 < 0` at
  `(m, n, γ²) = (1, 2, 5)`, against the positive sum.

*Needs:* SpecialFunctionsLegendre 4.5; 2.1, 3.3 and 4.4.

### Dependencies

Layers 2–3; SpecialFunctionsLegendre 1.4, 1.5, 2.4, 3.3, 4.1, 4.5, 6.2.

## Layer 5: integral equations

### 5.1 Finite Fourier transforms of Ferrers functions

- **The transform** (derived from DLMF 10.54.2, p. 266, by integration by parts; the case
  `m = 0` is DLMF 10.54.2 itself, owned by SpecialFunctionsBessel 5.4 and consumed here): for
  `1 ≤ m ≤ n` and `z ≠ 0`,
  `∫₋₁¹ e^{izt} (1 − t²)^{m/2} 𝖯^m_n(t) dt = 2 i^{n+m} ((n + m)!/(n − m)!) z^{−m} 𝗃_n(z)`
  (`integral_exp_mul_ferrersP`). Route: `𝖯^m_n = (−1)^m ((n + m)!/(n − m)!) 𝖯^{−m}_n`
  (SpecialFunctionsLegendre 1.5, 14.9.3), and
  `(1 − t²)^{m/2} 𝖯^{−m}_n(t)` is the `m`-fold integral of `P_n` from `t` to `1` (14.6.6, its 1.5);
  `m` integrations by parts against `e^{izt}` have no boundary terms (the iterated integrals vanish
  at `1`, and at `−1` because `P_n` is orthogonal to polynomials of degree `< n`), and each
  contributes `(iz)⁻¹`.

**Checks.**
- `(m, n, z) = (1, 1, 2)`, `(1, 2, 1.5 + 0.5i)`, `(2, 3, 3)`, and the supplier's case
  `(0, 3, 2)`: both sides agree to 15 digits (for instance `−0.87079 55499 59983` at `(1, 1, 2)` and
  `4.05471 09874 8809 i` at `(2, 3, 3)`).
- At `(1, 1, 2)` the value is `2 i² · 2 · 2⁻¹ 𝗃₁(2) = −2 𝗃₁(2) = −0.87079 55499 59983`.
- Negative control: the factor `i^n` of the case `m = 0` in place of `i^{n+m}` gives the wrong
  sign of `i` at `m = 1`.

*Needs:* SpecialFunctionsLegendre 1.5; SpecialFunctionsBessel 5.4.

### 5.2 The integral equation of the angular functions

- **Eigenfunctions of the finite Fourier transform** (Osipov–Rokhlin–Xiao (2.7)–(2.8), p. 7, and
  Theorem 2.3, p. 8, for `m = 0`; DLMF §30.10, p. 703, points to Arscott, Erdélyi et al., Flammer
  Ch. 5 and Meixner for general `m`): for `γ > 0` and every complex `z`,
  `∫₋₁¹ e^{iγzt} (1 − t²)^m g(t) dt = κ^m_n(γ) g(z)`, with `κ^m_n(γ) = ∫(1 − t²)^m g / g(0)`
  (`n − m` even) or `iγ ∫ t (1 − t²)^m g / g′(0)` (`n − m` odd), and `κ^m_n(γ)` is `i^{n−m}` times a
  positive number (`integral_exp_mul_angularFactor`). Route: the operator
  `(F f)(z) = ∫₋₁¹ e^{iγzt} (1 − t²)^m f(t) dt` commutes with the factor operator of 2.2 on
  functions entire in `z` (integrate by parts twice; the boundary terms carry the factor
  `(1 − t²)^{m+1}` and vanish), as in Osipov–Rokhlin–Xiao Theorems 2.8–2.11, pp. 10–12, for `m = 0`;
  `F g` is entire, so by simplicity (3.1) `F g = κ g`, and `κ` is read off at `z = 0` (or from the
  derivative at `0`). *Sign.* (i) `κ / i^{n−m}` is real, because `g` is real on `ℝ` with the parity
of `n − m`. (ii) `κ ≠ 0`: otherwise `F g ≡ 0`, so all Taylor coefficients
`(iγ)^j/j! ∫₋₁¹ t^j (1 − t²)^m g(t) dt` vanish; by the Weierstrass theorem (Mathlib's
`polynomialFunctions_closure_eq_top`) then `∫₋₁¹ (1 − t²)^m g² = 0`, against `g ≢ 0`. (iii) `κ` is
continuous in `γ > 0`, by the formula above, the analytic dependence of `g` on `(x, γ²)` up to
`x = ±1` (3.3) and `g(0) ≠ 0`, resp. `g′(0) ≠ 0` (4.1). (iv) Comparing the coefficients of
`z^{n−m}` on both sides, `κ = (iγ)^{n−m} ∫₋₁¹ t^{n−m} (1 − t²)^m g(t) dt / g^{(n−m)}(0)` whenever
`g^{(n−m)}(0) ≠ 0`. As `γ → 0⁺`, `g` tends to `g₀ = (1 − x²)^{−m/2} 𝖯^m_n` (4.1 and 3.3, uniformly
on `[−1, 1]` with all `x`-derivatives at `0`), a polynomial of degree `n − m` with leading
coefficient `L ≠ 0`, and `(1 − t²)^m g₀` is orthogonal to the polynomials of degree `< n − m`
(SpecialFunctionsLegendre 2.4), so the ratio after `(iγ)^{n−m}` tends to
`∫₋₁¹ (1 − t²)^m g₀² / ((n − m)! L²) > 0`. Hence `κ / i^{n−m} > 0` for small `γ`, and by (i)–(iii)
for all `γ > 0`. This uses neither Layer 6 nor 6.6.
- At `γ = 0` the equation holds with `κ = 0` for `n > m` (the integrals vanish by orthogonality),
  which is why the headline assumes `γ > 0`.

**Checks.**
- `F g(x)/g(x)` is the same at `x = 0.2` and `x = 0.7` and equals the intrinsic `κ^m_n(γ)`:
  `1.66323 79814 6797` at `(m, n, γ²) = (0, 0, 4)`, `−0.19525 86710 04484 i` at `(0, 3, 9)`,
  `0.47401 35059 88341 i` at `(1, 2, 4)`, `0.21940 25479 58063 i` at `(2, 3, 2.25)`; divided by
  `i^{n−m}` each is positive (`0.19525 86710…` at `(0, 3, 9)`, where `i³ = −i`).
- Negative control: with the weight `(1 − t²)^{m/2}` in place of `(1 − t²)^m` the ratio
  `F g(x)/g(x)` is not constant: `0.68297 98873 i` at `x = 0.2` and `0.66826 02556 i` at
  `x = 0.7`, at `(1, 2, 4)`.

*Needs:* SpecialFunctionsLegendre 2.1, 2.4; Mathlib's `polynomialFunctions_closure_eq_top`.

### Dependencies

Layers 3–4; SpecialFunctionsLegendre 1.5, 2.1, 2.4; SpecialFunctionsBessel 5.4; Mathlib's
Weierstrass approximation theorem.

## Layer 6: the radial functions

### 6.1 Definition and convergence

- **The series** (DLMF 30.11.1–30.11.3; Falloon–Abbott–Wang §2.3, p. 5481): the series of
  `S^{m(1)}_n(z, γ)` converges for `z ≠ 0`, and those of `S^{m(j)}_n`, `j = 2, 3, 4`, for `|z| > 1`;
  off `[−1, 1]` (for `j = 1`) and for `|z| > 1` (every `j`) they solve 30.2.1 with `μ = m` and
  `λ = λ^m_n(γ²)` (`radialS_spec`). Route: `a^{−m}_{n,k}` decays like `(γ²/16)^k/(k!)²` up to
  powers of `k` (4.4 with 30.8.6), `ψ^{(1)}_N(γz) = O((γ|z|/2)^N/N!)·e^{|Im γz|}` and
  `ψ^{(j)}_N(γz) = O((2N)!/(2^N N! (γ|z|)^{N+1}))`-type for `j = 2, 3, 4`
  (SpecialFunctionsBessel 3.2, 10.49 finite sums), which gives the regions; the equation follows
  termwise from the recurrence 30.8.4 and the recurrences and derivative formulas of the spherical
  Bessel functions (SpecialFunctionsBessel 3.2, 10.51), as in the derivation of 30.8.4 from the
  Ferrers recurrences.
- **Connection formulas** (DLMF 30.11.5): `S^{m(3)} = S^{m(1)} + i S^{m(2)}` and
  `S^{m(4)} = S^{m(1)} − i S^{m(2)}`, termwise from 10.47.10.

**Checks.**
- `ψ^{(1)}_0(z) = sin z/z`, `ψ^{(2)}_0(z) = −cos z/z`, `ψ^{(3)}_0(z) = −i e^{iz}/z`
  (SpecialFunctionsBessel 3.2, 10.49.3–10.49.6).
- Negative control: the sign of `ψ^{(2)}_0` is `−cos z/z`, not `+cos z/z`; with the wrong sign
  the Wronskian 6.3 changes sign.
- The domain: in the series of `S^{m(2)}_n` the ratio of consecutive terms tends to `z⁻²`
  (`a^{−m}_{n,k}/a^{−m}_{n,k−1} ∼ γ²/(16k²)` against `𝗒_{N+2}(w)/𝗒_N(w) ∼ 4N²/w²` with `N ∼ 2k`),
  so it converges for `|z| > 1` and diverges for `|z| < 1`.

*Needs:* Tau Ceti `Complex.sphericalBesselJ`, `Complex.sphericalBesselY`;
SpecialFunctionsBessel 3.1, 3.2.

### 6.2 The connection with the angular functions

- **DLMF 30.11.8 and 30.11.10–30.11.11** (Falloon–Abbott–Wang §2.4, pp. 5481–5482): off `[−1, 1]`,
  `S^{m(1)}_n(z, γ) = (−1)^m K^m_n(γ) (1 − z⁻²)^{m/2} z^m g(z)`, with `K^m_n(γ)` of
  30.11.10–30.11.11, and `K^m_n(γ) ≠ 0` (`radialS_one_eq`). For real `z > 1`,
  `(1 − z⁻²)^{m/2} z^m = (z² − 1)^{m/2}`, and `(−1)^m (z² − 1)^{m/2} g(z)` is DLMF's function
  `Ps^m_n(z, γ²)` of complex argument (DLMF 30.6.1–30.6.2, p. 700: it reduces to the associated
  Legendre function `P^m_n(z)`, without the factor `(−1)^m` of `𝖯^m_n`, and 30.6.4 relates the two
  on the cut), so this is 30.11.8 as printed. Route: both sides solve 30.2.1 and
  are of the form `(z² − 1)^{m/2}` times a function analytic at `1` (for the left side, by the
  series at `z → 1` and 2.1), so they are proportional by 2.1; the constant is read off at `z = 0`
  of the entire functions `S^{m(1)}/((1 − z⁻²)^{m/2} z^m)` and `g`, where only the term
  `k = −R` of the Bessel series contributes to the lowest power of `z`. `K ≠ 0` because
  `S^{m(1)}_n ≢ 0` (by the Wronskian 6.3).

**Checks.**
- Both sides agree to 15 digits, with `g` evaluated by the Ferrers sum of 4.4:
  `−0.12441 73016 99843` at `(m, n, γ², z) = (0, 0, 4, 2)`, `0.30316 87269 92688` at `(1, 2, 4, 2)`,
  `0.71631 38937 08103 − 0.20149 32712 91976 i` at `(1, 2, 4, 2 + i)`, `0.12508 02031 54115` at
  `(2, 3, 2.25, 2)`, `−1.89216 26266 8974 − 0.23576 30176 93827 i` at `(1, 1, 9, 2 + i)`.
- Negative control: without the factor `(−1)^m` (that is, continuing `𝖯s^m_n` rather than DLMF's
  `Ps^m_n`) the two sides differ in sign for odd `m`: the right side is `−0.30316 87269 92688`
  at `(1, 2, 4, 2)` and `0.13211 97126 53438` at `(1, 1, 9, 2)`, against `S = 0.30316…`,
  `−0.13211…`.

*Needs:* SpecialFunctionsBessel 3.2; AsymptoticExpansions §10.3; 2.1, 4.4 and 6.3.

### 6.3 The Wronskian

- **DLMF 30.11.7**: for `|z| > 1`, `𝒲{S^{m(1)}_n, S^{m(2)}_n} = 1/(γ(z² − 1))`
  (`wronskian_radialS`). Route: `(z² − 1) 𝒲` is constant on `|z| > 1` (Abel's identity for
  30.2.1, Tau Ceti's, in `TauCeti/Analysis/ODE/Wronskian.lean`, with `p = 1 − z²`); its value
  at `∞` from 6.4, with the asymptotics of the derivatives from Cauchy's estimate on discs of
  radius `1` in a smaller sector, and `𝒲{𝗃_n, 𝗒_n} = z⁻²` (SpecialFunctionsBessel 3.2, 10.50.1) is
  `1/γ`.

**Checks.**
- `γ(z² − 1) 𝒲{S^{(1)}, S^{(2)}} = 1` at `(m, n, γ², z) = (0, 0, 4, 2)`, `(1, 2, 4, 3 + i)`,
  `(2, 3, 2.25, 1.5)`: the values are `1` to 15 digits or better.
- Negative control: at `(1, 2, 4, 3 + i)`, `γ z² 𝒲` (the Bessel normalization without the
  factor `1 − z⁻²`) differs from `1` by `z⁻²`.

*Needs:* SpecialFunctionsBessel 3.2; Tau Ceti `TauCeti/Analysis/ODE/Wronskian.lean` (Abel's
identity, TauCeti.mul_wronskian_eq_of_sturmLiouville); 6.1 and 6.4.

### 6.4 Behaviour at infinity

- **DLMF 30.11.6, corrected**: in the sector `|ph z| ≤ π − δ`, for `j = 1, 2`,
  `S^{m(j)}_n(z, γ) = ψ^{(j)}_n(γz) + O(z⁻² e^{|Im γz|})`, and for `j = 3, 4`,
  `S^{m(j)}_n(z, γ) = ψ^{(j)}_n(γz)(1 + O(z⁻¹))` (`radialS_isBigO`). Route: for `j = 3, 4` each
  term is `𝗁^{(1,2)}_N(w) = (∓i)^{N+1} e^{±iw} w⁻¹ p^±_N(w⁻¹)` with `p^±_N` a polynomial,
  `p^±_N(0) = 1` (SpecialFunctionsBessel 3.2, 10.49.6), and `(∓i)^{N+1} = (∓i)^{n+1} (−1)^k` for
  `N = n + 2k`. So `S^{m(3,4)}_n(z, γ)/ψ^{(3,4)}_n(γz) = (1 − z⁻²)^{m/2} G^±(u)/(A^{−m}_n p^±_n(u))`
  with `u = 1/(γz)` and `G^±(u) = ∑_k (−1)^k a^{−m}_{n,k} p^±_{n+2k}(u)`. By 6.1 this series
  converges locally uniformly for `0 < |u| < 1/γ`, so, its terms being polynomials, uniformly on
  `|u| ≤ r < 1/γ` by the maximum principle; `G^±` is holomorphic on `|u| < 1/γ` with
  `G^±(0) = ∑ (−1)^k a^{−m}_{n,k} = A^{−m}_n ≠ 0` (4.5). Hence the quotient is
  `1 + O(u) = 1 + O(z⁻¹)`.
  For `j = 1, 2`, `S^{m(1)} = ½(S^{m(3)} + S^{m(4)})` and `S^{m(2)} = (S^{m(3)} − S^{m(4)})/(2i)`
  (6.1), so the error is `O(z⁻¹ (|ψ^{(3)}_n(γz)| + |ψ^{(4)}_n(γz)|)) = O(z⁻² e^{|Im γz|})`.
- **The printed error term.** DLMF 30.11.6 prints the error term `O(z⁻² e^{|ℑ z|})` for
  `j = 1, 2`, which is false for `γ > 1`: the remainder grows like `z⁻² e^{|Im γz|}` (Check below).
  The headline states the corrected term.

**Checks.**
- At `(m, n, γ) = (0, 0, 3)` and `z = x(1 + 0.5i)`, the quantity
  `|S^{0(1)}_0 − ψ^{(1)}_0(3z)| |z|² e^{−|Im 3z|}` is `0.19335`, `0.19189`, `0.19125` at
  `x = 10, 20, 40`: bounded, as the corrected term says.
- Negative control (the printed term): `|S − ψ| |z|² e^{−|Im z|}` is `4.3 · 10³`, `9.3 · 10⁷`,
  `4.5 · 10¹⁶` at the same points.

*Needs:* SpecialFunctionsBessel 3.2; 4.5 and 6.1.

### 6.5 Integral representation

- **DLMF 30.11.12**: for `z ∉ (−∞, 1]` (`radialS_one_integral`),

```text
A^{−m}_n(γ²) S^{m(1)}_n(z, γ) = ½ i^{m+n} γ^m ((n − m)!/(n + m)!) z^m (1 − z⁻²)^{m/2}
                                 · ∫₋₁¹ e^{−iγzt} (1 − t²)^{m/2} 𝖯s^m_n(t, γ²) dt.
```

  Route: insert the
  Ferrers expansion 4.4 and integrate termwise with 5.1 at `−γz`, using
  `𝗃_N(−w) = (−1)^N 𝗃_N(w)` and 30.8.6.

**Checks.**
- Both sides agree to 15 digits: `−0.07835 92689 55076` at `(m, n, γ², z) = (0, 0, 4, 2)`,
  `−0.00473 90632 20625` at `(1, 2, 4, 3)`, `0.11304 87319 34817 + 0.19476 54590 18596 i` at
  `(2, 3, 2.25, 2 + i)`.

*Needs:* SpecialFunctionsBessel 3.1, 5.4 (the case `m = 0` of 5.1).

### 6.6 The eigenvalue of the integral equation

- **The eigenvalue in terms of the radial data** (derived from 30.11.8 and 30.11.12; for `m = 0`
  it is DLMF 30.15.2 with Osipov–Rokhlin–Xiao (2.14)):
  `κ^m_n(γ) = 2 i^{n−m} γ^{−m} ((n + m)!/(n − m)!) A^{−m}_n(γ²) K^m_n(γ)`
  (`integralEigenvalue_eq`). Route: 6.5 at real
  `z = x ∈ (1, ∞)` and 6.2 give `∫₋₁¹ e^{−iγxt} (1 − t²)^m g(t) dt` as a multiple of `g(x)`, and
  both sides are entire in `x`, so the identity extends to all `x` and is compared with 5.2 at
  `z = −x`, using the parity of `g`.

- **The connection constant is positive**: `K^m_n(γ) > 0` for `γ > 0`, by the formula above,
  `κ^m_n(γ)/i^{n−m} > 0` (5.2) and `A^{−m}_n(γ²) > 0` (4.5).

**Checks.**
- `κ^m_n(γ)` from 5.2 and from the formula agree to 15 digits: `1.66323 79814 6797` at
  `(m, n, γ²) = (0, 0, 4)`, `0.47401 35059 88341 i` at `(1, 2, 4)`, `0.21940 25479 58063 i` at
  `(2, 3, 2.25)`, `1.15551 74578 4211` at `(1, 1, 9)`.
- The connection constants there are `K^0_0(2) = 1.32042 82307 5`, `K^1_2(2) = 0.09348 90498 92`,
  `K^2_3(1.5) = 0.00223 68780 598`, `K^1_1(3) = 1.74981 14177 0`, all nonzero.
- Negative control: at `γ = 0` the formula has `γ^{−m}`, junk for `m ≥ 1`, while `κ^m_n(0) = 0`
  for `n > m`; the headline assumes `γ > 0`.

*Needs:* AsymptoticExpansions §10.3; 5.2, 6.2 and 6.5.

### Dependencies

Layers 3–5; SpecialFunctionsBessel 3.1, 3.2, 5.4; AsymptoticExpansions §10.3.

## Layer 7: prolate functions of order zero and time–band limiting

### 7.1 The time–band limiting operator

- **The sinc equation** (DLMF 30.15.1–30.15.3; Osipov–Rokhlin–Xiao (2.10)–(2.16), pp. 8–9, and
  Theorem 2.3, p. 8): for `c > 0`,
  `∫₋₁¹ sin(c(x − t))/(π(x − t)) 𝖯s^0_n(t, c²) dt = μ_n(c) 𝖯s^0_n(x, c²)` on `[−1, 1]`, with
  `0 < μ_n(c) < 1`, and `μ_{n+2}(c) < μ_n(c)` (`integral_sinc_mul_spheroidalPs`). Route:
  `Q_c = (c/2π) F_c* F_c` (Osipov–Rokhlin–Xiao (2.13)), which is the identity
  `∫₋₁¹ e^{ic(x−t)s} ds = 2 sin(c(x − t))/(c(x − t))`, and 5.2 at `m = 0`; `μ_n < 1` because `Q_c`
  is a time limiting of the band-limiting projection (their (2.11), (2.15)), strictly since a
  function band-limited and supported in `[−1, 1]` is `0`; `μ_n > 0` by 5.2. Same-parity ordering,
  with `ψ_n = ((2n + 1)/2)^{1/2} 𝖯s^0_n(·, c²)` and `κ_n = κ⁰_n(c)`. *Step 1* (Osipov–Rokhlin–Xiao
  (7.74), Theorem 7.3, p. 234, whose proof they omit; proved here): for `n ≡ k (mod 2)`,
  `(κ_k + κ_n) ∫₋₁¹ x ψ_n′ ψ_k dx = κ_k (2ψ_k(1)ψ_n(1) − δ_{nk})`, stated without dividing by
`κ_k + κ_n`, which vanishes exactly in the case Step 3 must exclude. Route: differentiate
  `κ_n ψ_n(x) = ∫₋₁¹ e^{icxt} ψ_n(t) dt` (5.2) in `x`, multiply by `x ψ_k(x)` and integrate; write
  `icx e^{icxt} = ∂_t e^{icxt}` and integrate by parts in `t`; the boundary terms give
  `κ_k (ψ_n(1)ψ_k(1) + ψ_n(−1)ψ_k(−1)) = 2κ_k ψ_n(1)ψ_k(1)` by 5.2 at `x = ±1` and parity, and the
  rest gives `−κ_k (δ_{nk} + ∫ x ψ_n′ ψ_k)`. *Step 2* (their (7.115)–(7.118), proof of Theorem
  7.11, pp. 239–240, again without their division): differentiating 5.2 in `c` (analytic by 3.3,
  analytic dependence of the eigenfunction), pairing with `ψ_k`, `k ≠ n`, and writing
  `ixt e^{icxt} = c⁻¹ x ∂_x e^{icxt}` gives
  `(κ_n − κ_k) ∫₋₁¹ ψ_k ∂_c ψ_n = (κ_n/c) ∫₋₁¹ x ψ_n′ ψ_k`; multiplying by `κ_n + κ_k` and
  substituting Step 1, for `n ≡ k`, `n ≠ k`,
  `(κ_n² − κ_k²) ∫₋₁¹ ψ_k ∂_c ψ_n = (2/c) κ_n κ_k ψ_k(1) ψ_n(1)`. *Step 3:* since
  `κ_n² = (−1)^n |κ_n|²`, a value of `c` with `μ_n(c) = μ_k(c)` would make the left side `0` and the
  right side nonzero (`κ ≠ 0` by 5.2, `ψ(1) ≠ 0` by 4.2), so same-parity concentrations never meet.
  By the sign step (iv) of 5.2, `κ_n(c)/iⁿ ∼ C_n cⁿ` with `C_n > 0` as `c → 0⁺`, so
  `μ_n(c) ≍ c^{2n+1}` orders them for small `c`, and the order persists by continuity. For opposite
  parities `∫ ψ_k ∂_c ψ_n = 0` by parity and the identity says nothing.
- **The derivative in the band limit** (Osipov–Rokhlin–Xiao (2.9), p. 8, (3.51)–(3.52), p. 42, and
  Theorem 7.9, p. 238): `∂κ⁰_n/∂c = κ⁰_n (2ψ_n(1)² − 1)/(2c)` with
  `ψ_n(1)² = ((2n + 1)/2) 𝖯s^0_n(1, c²)²` (`hasDerivAt_integralEigenvalue`). Route: differentiate
  the integral equation in `c` and pair with `ψ_n`, as in the proof of Theorem 7.9.

**Checks.**
- At `c = 3`, `n = 2`, `x = 0.45`, the sinc integral divided by `𝖯s^0_2(0.45, 9)` is
  `0.20513 86786 62572 = μ_2(3)`, and `μ_0(3), …, μ_3(3)` are `0.97582 86348`, `0.70996 32385`,
  `0.20513 86787`, `0.01820 37995`.
- `μ_n(3) = (2c/π)(K^0_n(3) A^0_n(9))²` (DLMF 30.15.2) to 15 digits for `n = 0, 1, 2`.
- At `c = 2`, the central difference of `κ⁰_n(c)` and Osipov–Rokhlin–Xiao (2.9) agree to 12 digits:
  `−0.25087 42020 39` (`n = 0`), `0.29234 93355 85 i` (`n = 1`), `−0.30615 25437 1` (`n = 2`).
- `κ⁰_n(3) / iⁿ` is real and positive for `n = 0, …, 5`: `1.42960 50900 5792`, `1.21940 29398 3875`,
  `0.65547 03989 52006`, `0.19525 86710 04484`, `0.03851 15543 01209`, `0.00588 76859 05852`.
- Negative control: `μ_n(c) = c|κ⁰_n|²/(2π)` uses the modulus; `c (κ⁰_1)²/(2π)` is negative,
  since `κ⁰_1` is purely imaginary.

*Needs:* 3.3, 4.2 and 5.2; no supplier section; Mathlib's Fourier transform.

### 7.2 Trace and Hilbert–Schmidt norm

- **The sums** (Osipov–Rokhlin–Xiao (3.54)–(3.55), p. 42, proved at (7.39)–(7.40), Sect. 7.3):
  `∑ μ_n(c) = 2c/π` and `∑ |κ⁰_n(c)|² = 4` (`hasSum_concentration`). Route: for fixed
  real `x`, Parseval's identity in the orthonormal basis `ψ_n = ((2n + 1)/2)^{1/2} 𝖯s^0_n` of 4.3,
  applied to `t ↦ e^{−icxt}` on `[−1, 1]`, gives `∑_n |κ⁰_n|² |ψ_n(x)|² = ∫₋₁¹ 1 dt = 2`, since
  `∫₋₁¹ e^{icxt} ψ_n(t) dt = κ⁰_n ψ_n(x)` by 5.2 and `ψ_n` is real; integrating over `x ∈ [−1, 1]`
  (monotone convergence) gives `∑ |κ⁰_n|² = 4`, and `μ_n = (c/2π)|κ⁰_n|²` gives
  `∑ μ_n = (c/2π) · 4 = 2c/π`, the integral of the sinc kernel on the diagonal.
- **`μ_n(c) → 0`** as `n → ∞` (their (3.50)), from the sum.

**Checks.**
- At `c = 3`, `∑_{n<14} μ_n(3) = 1.90985 93171 0274 = 6/π` and `∑_{n<14} |κ⁰_n(3)|² = 4` to the
  displayed digits (the tail is below `10⁻¹⁵`).
- Negative control: `∑ μ_n` is the trace `∫₋₁¹ (c/π) dx = 2c/π`, not the area `c/π` of a single
  band `[0, c]`.

*Needs:* 4.3 and 5.2; no supplier section; Mathlib's `HilbertBasis.hasSum_inner_mul_inner`
(Parseval).

### 7.3 Double orthogonality and the band-limited extension

- **Double orthogonality** (DLMF 30.15.7–30.15.8; Osipov–Rokhlin–Xiao Theorem 7.6, p. 236): the
  entire factors `g_n = 𝖯s^0_n(·, c²)` (continued to `ℝ` by 5.2) are square integrable on `ℝ`,
  orthogonal there, and `∫_ℝ g_n² = ∫₋₁¹ g_n² / μ_n(c) = 2/((2n + 1) μ_n(c))`
  (`integral_angularFactor_mul_real`). Route: by 5.2, `g_n(x) = κ⁻¹ ∫₋₁¹ e^{icxt} g_n(t) dt` for
  real `x`, a Fourier transform of an `L²` function supported in `[−1, 1]`; Plancherel (Mathlib)
  gives `∫_ℝ g_k g_n = (2π/c) |κ|⁻² ∫₋₁¹ g_k g_n`.
- **Fourier transform on `ℝ`** (DLMF 30.15.4–30.15.6; Osipov–Rokhlin–Xiao Theorem 7.8, p. 237):
  with `ĝ(ω) = ∫_ℝ e^{−iωx} g(x) dx`, `ĝ_n(ω) = (2π/(cκ⁰_n)) g_n(ω/c)` for `|ω| ≤ c` and `0` for
  `|ω| > c` (this is DLMF 30.15.4 with 30.15.6 at `τ = 1`, `σ = c`, where `φ_n` is a constant
  multiple of `g_n` and `(−i)ⁿ (2π/(cΛ_n))^{1/2} = 2π/(cκ⁰_n)`). Route: by 5.2,
  `g_n(x) = (cκ⁰_n)⁻¹ ∫_{−c}^{c} e^{ixs} g_n(s/c) ds` for real `x`, and Fourier inversion in `L²`
  (Plancherel) identifies `ĝ_n`.
- **Completeness in the band-limited space** (DLMF §30.15(iv), last sentence): the `g_n`,
  normalized in `L²(ℝ)`, form a Hilbert basis of the closed subspace of `L²(ℝ)` formed by the
  functions band-limited to `[−c/(2π), c/(2π)]` in the sense of SamplingAndDiscreteFourierAnalysis
  §6.1. Route: by the identification stated there, such a function is `x ↦ ∫₋₁¹ e^{icxt} h(t) dt`
  with `h ∈ L²(−1, 1)`; expand `h` in the basis of 4.3 and apply 5.2 termwise, the map
  `h ↦ ∫₋₁¹ e^{icxt} h(t) dt` being `(2π/c)^{1/2}` times an isometry by Plancherel.

**Checks.**
- At `c = 3`, with `g_n` continued to `ℝ` by its spherical Bessel series and the tail beyond
  `x = 4000` added from `g_n(x) ∼ C_n sin(cx − nπ/2)/(cx)`: `∫_ℝ g_0² = 2.04954 0188`,
  `∫_ℝ g_1² = 0.93901 5747`, `∫_ℝ g_2² = 1.94990 0420`, against `2/((2n + 1) μ_n(3))` =
  `2.04954 0184`, `0.93901 5755`, `1.94990 0441`; `|∫_ℝ g_0 g_2|`, `|∫_ℝ g_1 g_3| < 2 · 10⁻⁸`.
- Negative control: `∫_ℝ g_1² = 1/μ_1(3) · ∫₋₁¹ g_1²`, not `∫₋₁¹ g_1²`: the factor
  `1/μ_1(3) = 1.40852 36329 > 1` measures the energy outside `[−1, 1]`.

*Needs:* SamplingAndDiscreteFourierAnalysis 6.1; Mathlib's `MeasureTheory.Lp.norm_fourier_eq`
(Plancherel).

### Dependencies

Layers 3–6; SamplingAndDiscreteFourierAnalysis 6.1; Mathlib's Fourier transform and Plancherel's
theorem, and Parseval's identity in a Hilbert basis.

## Downstream consumers

- Roadmaps on time–frequency analysis and signal processing (Landau–Pollak–Slepian theory, the
  eigenvalue distribution of time–band limiting, prolate-based quadrature), which consume
  Layer 7.
- Boundary-value problems for the Helmholtz equation in spheroidal geometry (scattering by
  spheroids, the interior Dirichlet problem DLMF §§30.13(v), 30.14(v)), which consume Layers 1, 4
  and 6.
- Generalized and Coulomb spheroidal functions (DLMF §30.12), which would extend Layers 2–4.

## Scope and ownership

The roadmap is complete when Tau Ceti proves all of the following.

1. **Spheroidal coordinates and the separation of the Helmholtz equation** (1.1–1.2).
2. **The spheroidal equation** (2.1–2.4).
3. **The eigenvalues** (3.1–3.5).
4. **The angular functions** (4.1–4.5).
5. **Integral equations** (5.1–5.2).
6. **The radial functions** (6.1–6.6).
7. **Prolate functions of order zero and time–band limiting** (7.1–7.3).

The numbers are those of the layers above, and `k.n` names subsection `n` of Layer `k`.
`Suggested.lean` states the targets that carry a Lean name, each with every conclusion the
README attaches to it; it is not an exhaustive acceptance test, and the other targets have the
same standing, stated in prose. The `**Checks.**` and `### Examples` of each layer are
statements to prove; they test the conventions on explicit values.

**Inputs.** Cases of the targets that Mathlib or Tau Ceti already proves are inputs, not targets:
- the Hilbert basis of eigenvectors of a compact self-adjoint operator: Tau Ceti's
  ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector, consumed in 3.1 and 4.3;
- compactness of Hilbert–Schmidt operators: Tau Ceti's
  ContinuousLinearMap.isCompactOperator_of_hilbertSchmidtEnergy_ne_top, consumed in 3.1;
- the analytic implicit root theorem: Tau Ceti's
  AnalyticAt.exists_analyticAt_eventually_eq_zero_iff, consumed in 3.3;
- Abel's identity for an equation in Sturm–Liouville form `p f″ + p′ f′ + q f = 0`: Tau Ceti's
  TauCeti.mul_wronskian_eq_of_sturmLiouville (constancy of `p (f g′ − f′ g)` on an open
  preconnected set), in `TauCeti/Analysis/ODE/Wronskian.lean`, consumed in 2.4, 3.1 and 6.3;
- the construction of a Hilbert basis from a complete orthonormal family: Mathlib's
  `HilbertBasis.mkOfOrthogonalEqBot`, consumed in 4.3;
- integration by parts on an interval: Mathlib's
  `intervalIntegral.integral_mul_deriv_eq_deriv_mul`, consumed in 3.1, 3.3, 4.3 and 5.1;
- the Weierstrass approximation theorem: Mathlib's `polynomialFunctions_closure_eq_top`,
  consumed in 5.2;
- Plancherel's theorem on `L²(ℝ)`: Mathlib's `MeasureTheory.Lp.norm_fourier_eq`, consumed in
  7.3;
- Parseval's identity in a Hilbert basis: Mathlib's `HilbertBasis.hasSum_inner_mul_inner`,
  consumed in 7.2;
- the Laplacian `Laplacian.laplacian` and the regularized `₀F₁` `Complex.regularizedHGFun`,
  through the definitions;
- the spherical Bessel functions `Complex.sphericalBesselJ`, `Complex.sphericalBesselY` and
  Euler's integral `Complex.eulerIntegral`: Tau Ceti's, through the definitions.

**What it owns:**
- the spheroidal coordinates as maps and the separated product solutions (Layer 1);
- the factor equation, its power series, the spectrum, the eigenvalues `λ^m_n(γ²)`, the angular
  functions `𝖯s^m_n`, the Ferrers coefficients, `A^{−m}_n`, `κ^m_n`, the radial functions
  `S^{m(j)}_n`, `K^m_n` and the concentrations `μ_n(c)`, with the results of Layers 2–7;
- the completeness of the Ferrers functions of one order in `L²(−1, 1)` (4.3, first step), which
  SpecialFunctionsLegendre states only on the sphere;
- the finite Fourier transform of `(1 − t²)^{m/2} 𝖯^m_n` for `m ≥ 1` (5.1); the case `m = 0`,
  `∫₋₁¹ e^{izt} P_n(t) dt = 2iⁿ 𝗃_n(z)`, is SpecialFunctionsBessel's (DLMF 10.54.2, its 5.4).

**What it does not own:**
- *Ferrers functions.* `𝖯^μ_ν`, its equation, recurrences, integer-order formulas, orthogonality,
  values at `0` and `±1`, zero counts and the spherical harmonics are SpecialFunctionsLegendre's
  (its Layers 1–4 and 6); its Scope lists this roadmap as a consumer of Layers 1–4, and the zero
  count of its 6.2 is consumed as well.
- *Spherical Bessel functions.* `𝗃_n`, `𝗒_n`, `𝗁⁽¹⁾_n`, `𝗁⁽²⁾_n`, their finite sums,
  recurrences, Wronskians and the integral 10.54.2 are SpecialFunctionsBessel's (its 3.1, 3.2,
  5.4); the definitions of `𝗃_n` and `𝗒_n` are Tau Ceti's.
- *The local theory of linear equations.* Ordinary points and regular singularities are
  AsymptoticExpansions §§10.2–10.3.
- *The confluent Heun form* of the spheroidal equation is SpecialFunctionsHeun's (its Layer 7,
  Examples).
- *Band-limited functions and sampling.* SamplingAndDiscreteFourierAnalysis owns the class of
  band-limited functions and the sampling theorems (its Layer 6), and
  DiracScatteringAndNonlinearFourierTransform the Paley–Wiener spaces (its 2.7); 7.3 uses the
  class only to state completeness.
- *Mathieu functions.* SpecialFunctionsMathieu owns Mathieu's equation and functions; 2.3 states
  only the change of variables between the two equations.
- *Self-adjoint realizations of singular Sturm–Liouville operators.* The
  [UnboundedOperators](../OperatorTheory/UnboundedOperators/README.md) sub-roadmap of
  OperatorTheory (its §4.8) owns the general theory with endpoint classification; this roadmap
  proves what the spheroidal equation needs by the explicit Ferrers-basis operator and the
  Frobenius theory at `±1`, and consumes nothing from there.

**The boundary in one sentence:** this roadmap owns the spheroidal equation of integer order, its
eigenvalues, angular and radial functions and the order-zero time–band limiting theory, as listed
in the layers; it consumes the Ferrers functions and spherical harmonics of
SpecialFunctionsLegendre, the spherical Bessel functions of SpecialFunctionsBessel, the local
theory of linear equations of AsymptoticExpansions, the confluent Heun and Mathieu equations of
SpecialFunctionsHeun and SpecialFunctionsMathieu, and the band-limited functions of
SamplingAndDiscreteFourierAnalysis.

## Exact supplier contracts

### From Tau Ceti

- ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector
  (`TauCeti/Analysis/InnerProductSpace/Spectrum.lean`), used in 3.1 and 4.3.
- ContinuousLinearMap.isCompactOperator_of_hilbertSchmidtEnergy_ne_top
  (`TauCeti/Analysis/InnerProductSpace/HilbertSchmidt/Columns.lean`), used in 3.1.
- AnalyticAt.exists_analyticAt_eventually_eq_zero_iff (`TauCeti/Analysis/Analytic/Inverse.lean`),
  used in 3.3.
- Abel's identity for `p f″ + p′ f′ + q f = 0` on an open preconnected set,
  TauCeti.mul_wronskian_eq_of_sturmLiouville (`TauCeti/Analysis/ODE/Wronskian.lean`), used in
  2.4, 3.1 and 6.3.
- `Complex.sphericalBesselJ`, `Complex.sphericalBesselY`
  (`TauCeti/Analysis/SpecialFunctions/Bessel/Spherical.lean`), in the definition of the radial
  functions (6.1) and in 5.1.
- `Complex.eulerIntegral`
  (`TauCeti/Analysis/SpecialFunctions/Hypergeometric/EulerIntegral/Basic.lean`), under the local
  copy of `ferrersP`.

### From [SpecialFunctionsLegendre](../SpecialFunctionsLegendre/README.md)

- `ferrersP ν μ z` with the definition of its 1.1 (local copy in `Suggested.lean`, with
  `IsEulerContinuation` and `regularizedGaussHypergeometric`; its local Euler integral is Tau
  Ceti's `Complex.eulerIntegral`, which has the same body).
- The associated Legendre equation (its 1.3), used in 2.3 and 3.2.
- The recurrences in the degree and the order and the derivative formulas (its 1.4, DLMF
  14.10.1–14.10.5), used in 3.1 (the tridiagonal matrix `M`) and 4.4.
- Integer order (its 1.5): 14.3.4, 14.6.1 (the polynomial form at integer degree), 14.9.3 and
  the iterated integrals 14.6.6, used in 3.2, 4.2 and 5.1.
- Agreement of `𝖯_n` with the Legendre polynomial, vanishing for `m > n` and parity (its 2.1,
  14.7.1, 14.7.16–14.7.17), used in 3.1 and 5.2.
- Orthogonality (its 2.4, 14.17.6), used in 3.1, 4.1, 4.4 and 5.2.
- Completeness of the spherical harmonics (its 3.3), used in
  4.3.
- Values at the origin (its 4.1, 14.5.1–14.5.2) and the behaviour at `±1` (its 4.5), used in 4.1
  and 4.5.
- The zero count of `𝖯^μ_ν` on `(−1, 1)` for `ν ≥ −½`, `μ ≤ 0` (its 6.2),
  used in 4.2 at `ν = n`, `μ = −m`.

### From [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md)

- `𝗃_n`, `𝗒_n`, `𝗁⁽¹⁾_n`, `𝗁⁽²⁾_n` with the definitions of its Conventions (`𝗃_n` and `𝗒_n`
  are Tau Ceti's `Complex.sphericalBesselJ` and `Complex.sphericalBesselY`, with the same bodies;
  `𝗁⁽¹⁾_n`, `𝗁⁽²⁾_n` are local copies in `Suggested.lean`), their equations and relations
  (its 3.1).
- The finite sums 10.49.2–10.49.13, the recurrences 10.51 and the Wronskian 10.50.1 (its 3.2),
  used in 6.1–6.4.
- `∫₋₁¹ e^{izt} P_n(t) dt = 2iⁿ 𝗃_n(z)`, which is DLMF 10.54.2 with `t = cos θ` (its 5.4),
  used in 5.1 (its case `m = 0`) and 6.5.

### From [AsymptoticExpansions](../AsymptoticExpansions/README.md)

- **Ordinary points** ([§10.2](../AsymptoticExpansions/README.md#102-ordinary-points)): for
  coefficients holomorphic on a disc, the initial-value problem has a unique solution holomorphic
  on the disc, with Taylor coefficients given by the recursion. 2.2 applies it on `|z| < 1`.
- **Regular singularities**
  ([§10.3](../AsymptoticExpansions/README.md#103-regular-singularities)): the Frobenius
  solutions at a regular singular point, including the case of exponents differing by an integer
  `N`, with the logarithmic solution 2.7.6, and their nonvanishing Wronskian. 2.1, 3.1, 3.3, 6.2 and
  6.6 apply it at `z = ±1` to the factor equation (exponents `0`, `−m`), and 2.4 carries out its
  construction with the parameters `(λ, γ²)` (applied here; the parameter dependence is owned by
  2.4, not stated by the supplier).

### From [SpecialFunctionsHeun](../SpecialFunctionsHeun/README.md)

- The confluent Heun form of the spheroidal equation (its Layer 7, Examples), cited in 2.3.

### From [SamplingAndDiscreteFourierAnalysis](../SamplingAndDiscreteFourierAnalysis/README.md)

- The band-limited functions (its 6.1): `f = 𝓕⁻G` with `G` square-integrable and vanishing
  outside `[−B, B]`, with its identification of these functions, for `B ≥ 0`, with the restrictions
  to `ℝ` of the Paley–Wiener functions `∫_{−2πB}^{2πB} φ(s) e^{isz} ds`. Used in 7.3 with
  `B = c/(2π)`.

### From [SpecialFunctionsMathieu](../SpecialFunctionsMathieu/README.md)

- `nthLeast` (its Conventions; local copy in `Suggested.lean`), used in the definition of
  `λ^m_n`.
- Mathieu's equation (its 1.2), the target of the change of variables in 2.3.

## Beyond this roadmap

The following material lies outside this roadmap. It is recorded only to fix the boundary.
Contributors should not attempt it under this roadmap.

- **The ordering across parities** `1 > μ_0(c) > μ_1(c) > μ_2(c) > ⋯ > 0`, equivalently
  `|κ⁰_0(c)| > |κ⁰_1(c)| > ⋯` (Osipov–Rokhlin–Xiao Theorem 2.3, p. 8, and (3.45), (3.49),
  pp. 41–42). The sources read state it with references to the literature (Slepian–Pollak) and
  give no proof; the same-parity ordering is 7.1. Numerically `μ_0, …, μ_7` strictly decrease at
  `c = 0.5, 2, 6` (at `c = 2`: `0.88055 99223`, `0.35564 06255`, `0.03586 76877`,
  `0.00115 22328`, `1.888 · 10⁻⁵`, …). It also fixes the extremal problem DLMF 30.15.9–30.15.13,
  whose answer is in terms of `Λ₀ = μ_0(c)`.
- **Reality of all zeros of `g`** for `m = 0`, `γ² > 0` (Osipov–Rokhlin–Xiao Remark 2, p. 9, and
  Theorem 3.29, p. 51, both stated without proof in the text).
- **Large `γ²`**: the expansions DLMF 30.9.1–30.9.6 (prolate, `λ ∼ −γ² + γq + β₀ + ⋯`; oblate,
  `λ ∼ 2q|γ| + c₀ + ⋯`), Osipov–Rokhlin–Xiao Theorem 2.6 (`χ_n(c) = (2n + 1)c + O(1)`) and §3.1.2,
  the limit `μ_n(c) → 1` (their (3.53)), and the uniform approximations of Dunster cited in
  DLMF §30.9. Their proofs need turning-point theory with a large parameter.
- **The distribution of the concentrations** (Landau–Widom; Osipov–Rokhlin–Xiao Theorem 2.4,
  p. 9, and §3.2) and the bounds of their Chapters 3–6.
- **Angular functions of the second kind** `𝖰s^m_n` and `𝑄s^m_n` (DLMF §30.5, 30.8.9–30.8.11,
  30.11.9; Falloon–Abbott–Wang §2.2), whose normalization uses the recessive solution of the
  recurrence for `k < −N` and which do not exist in a degenerate case (DLMF, end of §30.8(ii)).
- **The continued-fraction equation** for `λ^m_n` (DLMF 30.3.5–30.3.6) and the radius of
  convergence of 30.3.8 (DLMF cites Meixner et al. for `r^m_n`).
- **Equiconvergence** of the expansion in `𝖯s^m_n` with the Ferrers expansion (DLMF 30.4.9, last
  sentence).
- **Noninteger `μ` and complex `γ`**: the functions of Falloon–Abbott–Wang for arbitrary
  `μ`, `ν` and their symmetry relations (their Appendix C), and the eigenvalue branches in the
  complex `γ²`-plane.
- **Generalized and Coulomb spheroidal functions** (DLMF §30.12).
- **Addition theorems, product formulas and expansions in products of spherical Bessel
  functions** (DLMF §30.10).
- **Applications and computation**: the interior Dirichlet problems DLMF §§30.13(v), 30.14(v),
  signal-analysis extremal problems beyond 7.3, the computation of eigenvalues and functions
  (DLMF §§30.16–30.17), graphics and tables.

## References

- R. Courant and D. Hilbert, *Methods of Mathematical Physics*, Vol. I, Interscience, 1953,
  Ch. IV §8.3, (72)–(76), pp. 229–230 (spheroidal coordinates as degenerate ellipsoidal
  coordinates).
- P. E. Falloon, P. C. Abbott and J. B. Wang, *Theory and computation of spheroidal
  wavefunctions*, J. Phys. A: Math. Gen. **36** (2003), 5477–5495, §§2.1–2.4 (pp. 5479–5482),
  Appendices B–C (pp. 5490–5491). Equation numbers and pages are those of the journal version;
  the arXiv preprint math-ph/0212051 numbers its equations differently.
- G. Kristensson, *Second Order Differential Equations: Special Functions and Their
  Classification*, Springer, 2010, §§8.6.2–8.6.3, pp. 160–161.
- N. N. Lebedev, *Special Functions and Their Applications*, revised English edition, translated
  and edited by R. A. Silverman, Prentice-Hall, 1965, §8.6, pp. 213–215.
- A. Osipov, V. Rokhlin and H. Xiao, *Prolate Spheroidal Wave Functions of Order Zero*, Applied
  Mathematical Sciences 187, Springer, 2013, §§2.4–2.6 (pp. 7–13), §3.2.1 (pp. 41–42), §3.4
  (pp. 50–51), §§7.2–7.3 (pp. 229–242).
- N. M. Temme, *Special Functions: An Introduction to the Classical Functions of Mathematical
  Physics*, Wiley, 1996, §10.2.5, p. 266 (oblate spheroidal coordinates).
- NIST *Digital Library of Mathematical Functions*, Release 1.2.8 (2026-09-15), Chapter 30
  (H. Volkmer), <https://dlmf.nist.gov/30>, printed in F. W. J. Olver, D. W. Lozier, R. F.
  Boisvert and C. W. Clark (eds.), *NIST Handbook of Mathematical Functions*, Cambridge
  University Press, 2010, pp. 697–707; and from Chapter 10 the equations 10.47–10.51 and 10.54.2.
  Equation numbers refer to this release.
