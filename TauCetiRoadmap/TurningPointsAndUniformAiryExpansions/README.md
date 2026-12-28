# Roadmap: Turning points and uniform Airy expansions

**Summary.** This roadmap builds the uniform approximation of solutions of second-order linear
differential equations through a simple turning point by Airy functions, with explicit error
bounds, and the parallel uniform Airy expansion of integrals with two coalescing saddle points.

- Olver's auxiliary functions of the Airy functions on the real line: the crossing point `c` of
  `Ai` and `Bi`, the weight `E`, the modulus functions `M` and `N`, the envelopes
  `env Ai = M/E` and `env Bi = E M`, and the constant `λ = sup π |x|^{1/2} M(x)² = 1.0395…`
  that controls every error bound.
- The Langer variable `ζ` of a function `f(x) = (x − x₀) p(x)` with `p` positive and `C²`,
  defined by `(2/3) ζ^{3/2} = ∫_{x₀}^x f^{1/2}`, its smoothness through the turning point `x₀`,
  and the coefficient `ψ` of the transformed equation `d²W/dζ² = (u² ζ + ψ(ζ)) W`.
- Olver's weighted bounds for Volterra integral equations, and his theorem: for such `f`,
  continuous `g` and `u > 0`, if the error-control function `H` has finite variation `𝒱(H)` at
  the relevant end, the equation `w″ = (u² f(x) + g(x)) w` has solutions
  `(dζ/dx)^{−1/2} (Ai(u^{2/3} ζ) + ε₂)` and `(dζ/dx)^{−1/2} (Bi(u^{2/3} ζ) + ε₁)` with
  `|ε₂| ≤ env Ai(u^{2/3} ζ) λ⁻¹ (exp(λ 𝒱(H)/u) − 1)` and the corresponding bounds for `ε₁` and
  for the derivatives; for real `g`, the location of the zeros of the real solutions when
  `λ⁻¹ (exp(λ 𝒱(H)/u) − 1) < 1/2`; and, for an infinitely differentiable coefficient `ψ`, the
  higher approximations in `Ai` and in `Bi` with coefficients `A_s`, `B_s` and remainders
  bounded by envelopes times `u^{−2n−1}`, under finite variation of `|ζ|^{1/2} B₀` and
  `|ζ|^{1/2} B_n`.
- The Gans–Jeffreys connection formulas across a turning point, for real `f` and `g` with
  `∫ |f|^{1/2}` divergent at both ends and finite variation of `H`, with explicit bounds on the
  amplitude and phase errors (for the first formula, when the error factor is at most `1`); and
  the Bohr–Sommerfeld rule: for a `C³` potential `V` with a single well of two simple turning
  points at every energy of a window `[E₁, E₂]`, bounded below by `E₂ + η` outside a bounded set
  `|x| < R` and with `|V″| (V − E₂)^{−3/2} + V′² (V − E₂)^{−5/2}` integrable on `|x| ≥ R`,
  every energy `E` of the window at which `−ε² y″ + V y = E y` has a nonzero solution decaying
  at both ends satisfies
  `∫ (E − V)₊^{1/2} = π ε (n + 1/2) + O(ε²)` for some integer `n ≥ 0`, uniformly in `E`.
- Integrals `∫ exp(x (t³/3 − ζ t)) φ(t) dt` along the contour of `Ai`: Bleistein's division by
  `t² − ζ`, the exact identity after `n` steps, and the expansion in `Ai(x^{2/3} ζ)` and
  `Ai′(x^{2/3} ζ)` with a compound remainder `O(x^{−n})` uniformly in real `ζ` near `0`, for
  amplitudes holomorphic and polynomially bounded on a disc and the two valleys the contour
  joins; this covers the transition scale `ζ = O(x^{−2/3})` where the two saddles `±√ζ`
  coalesce.

The roadmap is a synthesis of several sources: Olver (*Asymptotics and Special Functions*,
Chapters 6, 11 and 13), the Digital Library of Mathematical Functions (Chapter 2), Wong
(*Asymptotic Approximations of Integrals*, Chapter VII) for the coalescing saddles, and Hall
(*Quantum Theory for Mathematicians*, Chapter 15) for comparison with the quasimode form of the
Bohr–Sommerfeld rule. The layers follow proof dependency: the auxiliary functions and the Langer
variable feed the error bounds of Layer 3, which give the zeros, the higher approximations, the
connection formulas and the quantization rule; the integral theory of Layer 8 uses only the Airy
functions and the contour integral of `Ai`.

The nearest roadmaps and library areas are these. Tau Ceti supplies the Airy functions with their
equation, Wronskian, ray integral and modulus and phase, the Liouville–Green theorem with error
bounds and its recessive and dominant solutions, and the cubic normal form of a phase with two
coalescing critical points. [AsymptoticExpansions](../AsymptoticExpansions/README.md) supplies the
Liouville transformation for complex coefficients and Volterra integral equations, and lists the
uniform expansions in terms of special functions, the turning-point theory of the DLMF and the
Airy-type expansion of coalescing saddles among the material it leaves to other roadmaps; this
roadmap owns exactly that material for a simple turning point and for two coalescing saddles.
[SpecialFunctionsAiry](../SpecialFunctionsAiry/README.md) supplies the asymptotic expansions of `Ai`
and `Bi` with error bounds, the modulus–phase forms and the real zeros, and names the turning-point
theory as a consumer; the modulus `√(Ai² + Bi²)` agrees with Olver's `M` only for `x ≤ c`, and the
weighted functions of Layer 1 are owned here.
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) and
[SpecialFunctionsParabolicCylinder](../SpecialFunctionsParabolicCylinder/README.md) leave their
large-order uniform expansions, which rest on this theory, out of scope; nothing passes from them to
this roadmap.
[SchrodingerOperatorsAndSpectralTypes](../SchrodingerOperatorsAndSpectralTypes/README.md) treats
Schrödinger operators with bounded potentials by operator theory; Layer 7 here works with ordinary
differential equations only and needs no operator.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the other headlines of this README are targets of the same standing, stated in
prose with their locators or proof routes.

Suggested home: `TauCeti/Analysis/ODE/TurningPoint/` for Layers 1–7 and
`TauCeti/Analysis/Asymptotics/CoalescingSaddles/` for Layer 8.

## How to read the build

Layer 1 defines the auxiliary functions of the Airy functions and proves their bounds; it uses only
Tau Ceti's Airy functions and SpecialFunctionsAiry. Layer 2 constructs the Langer variable and the
coefficient `ψ`. Layer 3 proves Olver's error bounds for the first approximation from Layers 1–2 by
a Volterra integral equation, whose weighted bounds it proves first. Layers 4 (zeros), 5 (higher
approximations), 6 (connection formulas) and 7 (Bohr–Sommerfeld) each use Layer 3 and not each
other. Layer 8 is independent of Layers 2–7. Each subsection has bold headlines with a Lean name, a
locator with its printed page or a proof route, and a *Needs:* line; each layer ends with
**Checks.** and *Dependencies*.

## Conventions

- **Airy functions.** `Ai`, `Bi : ℂ → ℂ` and their real restrictions are Tau Ceti's
  `TauCeti.airyAi`, `TauCeti.airyBi`, `Real.airyAi` and `Real.airyBi`
  (`TauCeti/Analysis/SpecialFunctions/Airy/Basic.lean` and `Real.lean`), written through
  `Complex.regularizedHGFun` as in SpecialFunctionsAiry (Conventions, §1.1); the real zeros `a_k`
  of `Ai` and `b_k` of `Bi`, numbered from `0` downwards starting at `k = 1`, are the
  `negativeZero` construction of SpecialFunctionsAiry (Conventions, §5.2), of which
  `Suggested.lean` carries verbatim local copies built on Tau Ceti's real Airy functions.
- **Large parameters.** The parameter of a differential equation is `u > 0`; the parameter of an
  integral is `x > 0`. A uniform statement is an explicit inequality with constants independent
  of the variable, as in AsymptoticExpansions (Conventions).
- **Intervals with infinite endpoints.** An open interval with endpoints `a b : EReal` is the
  set of reals whose image lies in `Set.Ioo a b`; its ends are the filters
  `Filter.comap (↑) (𝓝[>] a)` and `Filter.comap (↑) (𝓝[<] b)`.
- **Differential equations are not predicates.** Solutions are stated with `ContDiffOn` and
  `iteratedDeriv 2 w x = (u ^ 2 * f x + g x) * w x` on the interval.
- **Variations.** The variation of Olver's error-control function `H` over an interval is
  written as the integral of `langerErrorDensity`, `|ψ| |ζ|^{−1/2} dζ/dx`, over that interval,
  with an integrability hypothesis; the variation of `|ζ|^{1/2} B_s` in Layer 5 is the integral of
  the norm of its derivative. The error factor `λ⁻¹ (exp(λ V) − 1)` is written `σ(V)` in prose.
- **Powers.** Powers of positive reals are `Real.rpow`; `√` is the real square root, which is `0`
  on negative arguments, so `semiclassicalAction` integrates only over the allowed region.
- **Namespace.** Implementations live in `TauCeti`; the prototypes in `Suggested.lean` live in
  `TauCetiRoadmap.TurningPointsAndUniformAiryExpansions`.

## Layer 1: auxiliary functions of the Airy functions

### 1.1 The crossing point and the weight function

`airyCrossing` is the supremum `c` of the negative points where `Ai = Bi`, and `airyWeight` is
`E(x) = (Bi(x)/Ai(x))^{1/2}` for `x ≥ c` and `E(x) = 1` for `x < c`.

- **The crossing point** (`airyCrossing_spec`): `−0.36605 < c < −0.36604`, `Ai(c) = Bi(c)`, and
  for `x ≥ c`, `0 < Ai(x) ≤ Bi(x)` with strict inequality for `x > c` (Olver, Ch. 11, §2.2,
  p. 395; DLMF 2.8.19, p. 59).
- **The weight function** (`airyWeight_spec`): `E` is continuous and nondecreasing on `ℝ`, and
  `E ≥ 1` (Olver, Ch. 11, §2.2, (2.03), p. 395).

*Proof route.* `Ai > 0` on `[0, ∞)` (`Real.airyAi_pos`) and `Ai` has no zero in `(a₁, 0)`
(SpecialFunctionsAiry §5.2), and `Bi/Ai` has derivative `1/(π Ai²) > 0` by the Wronskian
`Ai Bi′ − Ai′ Bi = 1/π` (`Real.wronskian_airyAi_airyBi`); so `Bi/Ai` is strictly increasing on
`(a₁, ∞)` and crosses `1` once there, at `c`. The numerical bracket is a sign check of `Ai − Bi` at
the two endpoints from the Maclaurin series with a tail bound.

*Needs:* SpecialFunctionsAiry §5.2; Tau Ceti `Real.airyAi_pos`, `Real.wronskian_airyAi_airyBi`.

### 1.2 The modulus functions

`airyEnvModulus` is `M = (E² Ai² + E⁻² Bi²)^{1/2}` and `airyEnvDerivModulus` is
`N = (E² Ai′² + E⁻² Bi′²)^{1/2}`; `envAi = M/E` and `envBi = E M`.

- **Modulus functions** (`airyEnvModulus_spec`): `M` and `N` are continuous and positive, and
  `M = (2 Ai Bi)^{1/2}` on `[c, ∞)` (Olver, Ch. 11, (2.02), (2.04)–(2.05), p. 395, and
  (2.08)–(2.10), pp. 395–396).
- **Asymptotic forms** (`airyEnv_isEquivalent`): as `x → +∞`, `E ∼ 2^{1/2} exp((2/3) x^{3/2})`,
  `M ∼ π^{−1/2} x^{−1/4}` and `N ∼ π^{−1/2} x^{1/4}`; as `x → −∞`, `M ∼ π^{−1/2} |x|^{−1/4}` and
  `N ∼ π^{−1/2} |x|^{1/4}` (Olver, Ch. 11, (2.06)–(2.07), p. 395, and (2.12), p. 396).

Target in prose: the envelope inequalities `|Ai| ≤ env Ai`, `|Bi| ≤ env Bi`, `|Ai′| ≤ N/E` and
`|Bi′| ≤ E N` on `ℝ` (DLMF 2.8.20–2.8.21, p. 59), immediate from the definitions.

*Proof route.* Positivity: `Ai` and `Bi` have no common zero, by the Wronskian. The asymptotic
forms follow from the expansions of SpecialFunctionsAiry §§3.2–3.4 at `±∞`; on `x ≤ c`, `M` and
`N` are Tau Ceti's modulus functions `Real.airyModulus` and `Real.airyDerivModulus`, whose
behaviour at `−∞` is SpecialFunctionsAiry §4.4.

*Needs:* 1.1; SpecialFunctionsAiry §§3.2–3.4, 4.4; Tau Ceti `Real.wronskian_airyAi_airyBi`,
`Real.airyModulus`, `Real.airyDerivModulus`.

### 1.3 The constant `λ`

`airyEnvConstant` is `λ = sup_x π |x|^{1/2} M(x)²`.

- **The constants** (`airyEnvConstant_spec`): the set of values is bounded above,
  `1.0395 < λ < 1.0396`, and for every real `x`, `π E(x) M(x) |x|^{1/2} |Ai(x)| ≤ 1` and
  `π E(x)⁻¹ M(x) |x|^{1/2} |Bi(x)| ≤ 1` (Olver, Ch. 11, §2.4, (2.13)–(2.15), p. 397: the
  constants `λ`, `μ₁ = μ₂ = 1`).

*Proof route.* Boundedness from 1.2. The bracket for `λ` is a computation on a compact interval
with interval arithmetic, the tails being controlled by the asymptotic forms with explicit error
bounds (SpecialFunctionsAiry §3.5); the supremum is attained near `x = 1.322`. Olver gives the
suprema `μ₁ = μ₂ = 1`, approached as `x → −∞`, from a numerical calculation eased by his
Exercise 2.1 (p. 397); the bounds `≤ 1` stated here need no computation. On `(−∞, c]`, `E = 1`
and `π |x|^{1/2} M |Ai| ≤ π |x|^{1/2} M²`, which increases towards `−∞` by 1.4 (the first
function) with limit `1` by 1.2. On `[c, ∞)` both products equal
`π 2^{1/2} Ai Bi |x|^{1/2} = π |x|^{1/2} M²/2^{1/2} ≤ λ/2^{1/2} < 0.74`.

*Needs:* 1.2, 1.4; SpecialFunctionsAiry §3.5.

### 1.4 Monotonicity on the oscillatory side

- **Monotonicity** (`airyEnv_strictMonoOn`): on `(−∞, c]` the functions
  `(|x|^{1/4} M(x))⁻¹`, `N(x)/|x|^{1/4}`, `M`, `M′` and `M N` are strictly increasing (Olver,
  Ch. 11, Lemma 5.1, p. 404).

*Proof route.* On `x ≤ c`, `M² = Ai² + Bi²` satisfies `w‴ − 4x w′ − 2w = 0` and
`M″ = x M + 1/(π² M³)` (SpecialFunctionsAiry §4.3); Olver's proof differentiates these
identities and uses `M → 0`, `M′ → 0` at `−∞`.

*Needs:* 1.2; SpecialFunctionsAiry §§4.3, 4.4; Tau Ceti `Real.airyModulus`,
`Real.hasDerivAt_airyModulus`.

**Checks.**

- `airyCrossing`: `c = −0.36604 63280 8…` and `Ai(c) = Bi(c) = 0.44648 3770…`.
- `airyCrossing` (negative control): `Ai = Bi` also at `x = −2.82332 8716…`, and the negative
  roots are unbounded below. Taking that root instead of `c` fails: `Ai(a₁) = 0` at
  `a₁ = −2.33811` between them, and `Bi/Ai = −1.81306…` at `x = −2`.
- `airyWeight`: `E(c) = 1`, `E(0) = 3^{1/4} = 1.31607 4013…`, `E(1) = 2.987`, `E(2) = 9.718`,
  `E(5) = 2464.0` (Olver, Table 2.1, pp. 396–397).
- `airyWeight` (negative control): the formula `(Bi/Ai)^{1/2}` on `x < c` would give
  `E(−1) = 0.44066…`, below `1`; this is why `E = 1` there.
- `airyEnvModulus`: `M(0) = (2 Ai(0) Bi(0))^{1/2} = 0.66078 1664…`, `M(1) = 0.5716`,
  `M(2) = 0.4800`, `M(5) = 0.3775`.
- `airyEnvModulus` (negative control): the unweighted modulus `√(Ai² + Bi²)`, Tau Ceti's
  `Real.airyModulus`, is `3.29828…` at `x = 2`, not `0.4800`; it agrees with `M` only on
  `x ≤ c`.
- `airyEnvDerivModulus`: `N(0) = 0.48171 7190…`, `N(1) = 0.5687`, `N(2) = 0.6665`,
  `N(5) = 0.8433`.
- `airyEnvDerivModulus` (negative control): the unweighted `√(Ai′² + Bi′²)` is `4.10103…` at
  `x = 2`, not `0.6665`.
- `envAi`: `envAi 1 = 2^{1/2} Ai(1) = 0.19133 2370…`.
- `envAi`: for `x ≥ c`, `envAi x = 2^{1/2} Ai(x)`, since `M = (2 Ai Bi)^{1/2}` there.
- `envAi` (negative control): at the zero `a₁ = −2.33811` of `Ai`,
  `envAi a₁ = M(a₁) = 0.45394 3202…`, not `0`; the envelope never vanishes, which is what makes
  the error bounds of Layer 3 meaningful near zeros.
- `envBi`: `envBi 1 = 2^{1/2} Bi(1) = 1.70755 4824…`.
- `envBi`: for `x ≤ c`, `envBi x = M(x)`, since `E = 1` there.
- `envBi` (negative control): at the zero `b₁ = −1.17371` of `Bi`,
  `envBi b₁ = M(b₁) = |Ai(b₁)| = 0.52879 0955…`, while `|Bi(b₁)| = 0`.
- `airyEnvConstant`: `λ = 1.03952 2543…`, the supremum being approached at `x = 1.32192…`
  (Olver prints `1.04…` and `1.33…`).
- `airyEnvConstant` (negative control): without the factor `|x|^{1/2}`, `sup π M²` is
  `π M(0)² = 1.37172…`, attained at `0`.

### Dependencies

SpecialFunctionsAiry §§3.2–3.5, 4.3–4.4, 5.2; Tau Ceti's real Airy functions, their Wronskian
and modulus functions. No other layer.

## Layer 2: the Langer variable

Throughout, `(a, b)` is an open interval with `a b : EReal`, `x₀ ∈ (a, b)`, and
`f(x) = (x − x₀) p(x)` with `p` positive and `C²` on `(a, b)` (Olver's hypothesis that
`f(x)/(x − x₀)` is positive and twice continuously differentiable).

### 2.1 Definition and the defining equation

`langerZeta f x₀` is `ζ` with `(2/3) ζ^{3/2} = ∫_{x₀}^x f^{1/2}` for `x ≥ x₀` and
`(2/3) (−ζ)^{3/2} = ∫_x^{x₀} (−f)^{1/2}` for `x < x₀`.

- **The Langer variable** (`langerZeta_spec`): `ζ(x₀) = 0`, `ζ` is strictly increasing on
  `(a, b)`, and `dζ/dx > 0` and `ζ (dζ/dx)² = f` there (Olver, Ch. 11, §3.1, (3.02)–(3.03),
  p. 398).

*Needs:* 2.2; Mathlib's fundamental theorem of calculus.

### 2.2 Smoothness through the turning point

- **Lemma 3.1** (`langerZeta_eq_mul`): `ζ(x) = (x − x₀) h(x)` with `h` positive and `C²` on
  `(a, b)`, and `ζ` is `C³` there (Olver, Ch. 11, Lemma 3.1, p. 399).

*Proof route.* For `x > x₀` substitute `t = x₀ + (x − x₀) s` to get
`∫_{x₀}^x f^{1/2} = (x − x₀)^{3/2} ∫₀¹ s^{1/2} p(x₀ + (x − x₀) s)^{1/2} ds`, and likewise for
`x < x₀`; the integral on the right is `C²` in `x` on all of `(a, b)` by differentiation under
the integral, and `h` is the `2/3` power of `3/2` times it.

*Needs:* Mathlib's parametric differentiation of integrals.

### 2.3 The coefficient `ψ`

`langerPsi f g x₀` is `5/(16 ζ²) + (4 f f″ − 5 f′²) ζ/(16 f³) + ζ g/f`, the coefficient of the
transformed equation as a function of `x` (Olver, Ch. 11, (3.06), p. 398); its value at `x₀` is
a junk value. `langerErrorDensity f g x₀` is `|ψ| |ζ|^{−1/2} dζ/dx`, the density of the
variation of Olver's error-control function `H` (Olver, Ch. 11, (3.07)–(3.08), p. 399).

- **Continuity and the second formula** (`langerPsi_spec`): for continuous `g`, `ψ` extends
  continuously across `x₀`, and for `x ≠ x₀` it equals
  `−f̂^{−3/4} d²(f̂^{−1/4})/dx² + g/f̂` with `f̂ = (dζ/dx)²` (Olver, Ch. 11, (3.04)–(3.06),
  p. 398, and Lemma 3.1, p. 399).

*Proof route.* By 2.2, `f̂ = (h + (x − x₀) h′)²` is positive and `C²`, so the second formula
is continuous on `(a, b)`; the two formulas agree off `x₀` by `ζ f̂ = f` and direct
differentiation.

*Needs:* 2.1–2.2.

### 2.4 The transformed equation

Target in prose: if `w` solves `w″ = (u² f + g) w` on `(a, b)`, then `W = (dζ/dx)^{1/2} w`, as a
function of `ζ`, solves `d²W/dζ² = (u² ζ + ψ(ζ)) W` (Olver, Ch. 11, (3.01)–(3.04), pp. 397–398;
DLMF 2.8.14, p. 59). This is AsymptoticExpansions §11.3 applied with the inverse of `ζ`, which
is `C³` with positive derivative by 2.1–2.2, as the change of variable, in the normalization
`ż² f = ζ` of Case II (DLMF 2.8.6, p. 58).

*Needs:* 2.2–2.3; AsymptoticExpansions §11.3; Mathlib `HasStrictDerivAt.to_localInverse`.

**Checks.**

- `langerZeta`: for `f(x) = x` and `x₀ = 0`, `ζ(x) = x` for every `x`.
- `langerZeta`: for `f(x) = 2x`, `ζ(x) = 2^{1/3} x`, and `ζ (dζ/dx)² = 2^{1/3} x · 2^{2/3} = 2x`.
- `langerZeta` (negative control): the variable `ζ = ∫_{x₀}^x f^{1/2}` of the Liouville–Green
  theory is `(2/3) x^{3/2}` for `f = x`, not real for `x < 0`, and has `dζ/dx = 0` at the turning
  point; the power `2/3` is what makes `ζ` smooth there.
- `langerZeta`: for `f(x) = x + x²`, `dζ/dx = 1` and `d²ζ/dx² = 0.4` at `x = 0`.
- `langerPsi`: for `f(x) = x` and `g = 0`, `ψ(x) = 0` for every `x ≠ 0`, the term
  `5/(16 ζ²)` cancelling `−5/(16 ζ²)`.
- `langerPsi`: for `f(x) = x` and constant `g = κ`, `ψ = κ`.
- `langerPsi`: for `f(x) = x + x²` and `g = 0`, the continuous extension has value
  `−0.257…` at `x = 0`.
- `langerPsi` (negative control): dropping the term `5/(16 ζ²)` gives `−3.1 · 10⁵` at
  `x = 10⁻³` for `f(x) = x + x²`, so the extension of 2.3 fails.
- `langerErrorDensity`: for `f(x) = x` and `g = 0` it vanishes off `0`.
- `langerErrorDensity`: for `f(x) = x` and `g(x) = e^{−x²}` it is `e^{−x²} |x|^{−1/2}`,
  integrable on `ℝ`.
- `langerErrorDensity` (negative control): for `f(x) = x` and constant `g = 1` it is
  `|x|^{−1/2}`, not integrable on `(0, ∞)`, so Layer 3 gives no bound with `b = ∞`.

### Dependencies

AsymptoticExpansions §11.3 (2.4 only); Mathlib's calculus and
`HasStrictDerivAt.to_localInverse`. No other layer.

## Layer 3: the first approximation

### 3.1 Weighted Volterra equations

On an open interval `(a, b)` with `a b : EReal`, consider
`h(ξ) = ∫_a^ξ K(ξ, v) (φ(v) J(v) + ψ₀(v) h(v)) dv`, where `K` and `∂K/∂ξ` are continuous,
`K(ξ, ξ) = 0`, `|K(ξ, v)| ≤ P₀(ξ) Q(v)` and `|∂K/∂ξ(ξ, v)| ≤ P₁(ξ) Q(v)` for `v ≤ ξ` with `P₀`,
`P₁` positive and continuous, `J` is continuous, `φ` and `ψ₀` are integrable on each `(a, ξ)`
(they need not be continuous or bounded), and `Q |J| ≤ κ` and `P₀ Q ≤ κ₀` on `(a, b)`. Put
`Φ(ξ) = ∫_a^ξ |φ|` and `Ψ₀(ξ) = ∫_a^ξ |ψ₀|`.

- **Existence and bound** (`exists_weightedVolterra_solution`): there is a `C¹` solution `h` with
  `|h(ξ)| ≤ P₀(ξ) κ Φ(ξ) exp(κ₀ Ψ₀(ξ))` and `|h′(ξ)| ≤ P₁(ξ) κ Φ(ξ) exp(κ₀ Ψ₀(ξ))` (Olver, Ch. 6,
  §10.2 and Theorem 10.1, (10.01)–(10.03), pp. 218–219, in the case `ψ₁ = 0`).
- **Sharpened bound** (`exists_weightedVolterra_solution_of_eq`): if `φ = ψ₀` and `κ₀ > 0`, there is
  a `C¹` solution with `|h(ξ)| ≤ P₀(ξ) (κ/κ₀) (exp(κ₀ Ψ₀(ξ)) − 1)` and the same bound with `P₁` for
  `|h′(ξ)|` (Olver, Ch. 6, Theorem 10.2, (10.07), p. 220).

Equations integrated from the right end `b`, as in the recessive case of 3.2, are the reflection
`ξ ↦ −ξ` of these. Olver lets `φ`, `ψ₀` have finitely many discontinuities and infinities, which
the integrability hypothesis covers and which the uses in 3.2 and 5.2 need: there
`ψ₀(v) = |v|^{−1/2} ψ(v)` is unbounded at the turning point `v = 0` unless `ψ(0) = 0`. Olver also
allows a term `ψ₁ h′` and paths in the complex plane, which the uses here do not need.

*Proof route.* Olver, Ch. 6, §10.3, pp. 219–220: the Liouville–Neumann series
`h = ∑ (h_{s+1} − h_s)` with `h₀ = 0` satisfies `|h_{s+1} − h_s| ≤ P₀ κ Φ (κ₀ Ψ₀)^s/s!` and the
same with `P₁` for the derivatives, by induction using `K(ξ, ξ) = 0`; the series converges
locally uniformly with its derivative. Each `h_s` is `C¹` with
`h_s′(ξ) = ∫_a^ξ ∂K/∂ξ(ξ, v) (…) dv`, by `K(ξ, ξ) = 0` and dominated convergence with the
dominating function `P₁ Q (|φ J| + |ψ₀ h_{s−1}|)`, which is integrable because `φ`, `ψ₀` are and
`Q |J|`, `Q |h_{s−1}| ≤ κ₀ κ Φ e^{κ₀ Ψ₀}` are bounded on `(a, ξ)`; no continuity of `φ`, `ψ₀`
is used. When `φ = ψ₀`, the same induction gives
`P₀ κ Ψ₀^{s+1} κ₀^s/(s + 1)!`, whose sum is
`(κ/κ₀)(exp(κ₀ Ψ₀) − 1)`. This is the scheme of AsymptoticExpansions §10.1 with the weights
`P₀`, `P₁`, `Q` and integrable rather than continuous coefficients, which §10.1 does not
provide: it assumes `J`, `ψ` continuous, and its sharp bound covers only constant `P` and
`J = ψ`. Tau Ceti proves §10.1 on a half-line, `b = ∞`, with the same restrictions
(`TauCeti.exists_volterra_solution`); the names here differ from it.

*Needs:* AsymptoticExpansions §10.1; Mathlib's differentiation of parametric integrals.

### 3.2 Olver's theorem

With the hypotheses of Layer 2, `g` continuous and complex valued, and `u > 0`:

- **Recessive solution** (`exists_airyAi_approx`): if the variation of `H` over `(x, b)` is
  finite for every `x ∈ (a, b)`, there is a `C²` solution `w` of `w″ = (u² f + g) w` with
  `w = (dζ/dx)^{−1/2} (Ai(u^{2/3} ζ) + ε₂)`, where
  `|ε₂(x)| ≤ env Ai(u^{2/3} ζ) σ(𝒱_{x,b}(H)/u)` and
  `|ε₂′(x)| ≤ u^{2/3} (dζ/dx) (N/E)(u^{2/3} ζ) σ(𝒱_{x,b}(H)/u)` (Olver, Ch. 11, Theorem 3.1,
  (3.09)–(3.11), pp. 399–400; envelopes as in DLMF 2.8.20–2.8.21, p. 59).
- **Dominant solution** (`exists_airyBi_approx`): if the variation over `(a, x)` is finite for
  every `x`, there is a solution `(dζ/dx)^{−1/2} (Bi(u^{2/3} ζ) + ε₁)` with
  `|ε₁(x)| ≤ env Bi(u^{2/3} ζ) σ(𝒱_{a,x}(H)/u)` and
  `|ε₁′(x)| ≤ u^{2/3} (dζ/dx) (E N)(u^{2/3} ζ) σ(𝒱_{a,x}(H)/u)` (same locators).

*Proof route.* By 2.4 it suffices to treat `d²W/dζ² = (u² ζ + ψ) W`. For the dominant solution
the error `ε₁` satisfies, by variation of parameters and the Wronskian
`TauCeti.wronskian_airyAi_airyBi`, the Volterra equation
`ε₁(ζ) = π u^{−2/3} ∫_α^ζ K(ζ, v) ψ(v) (Bi(u^{2/3} v) + ε₁(v)) dv`, `α` the image of `a`, with

```text
K(ζ, v) = Bi(u^{2/3} ζ) Ai(u^{2/3} v) − Ai(u^{2/3} ζ) Bi(u^{2/3} v)
```

and `|K(ζ, v)| ≤ (E M)(u^{2/3} ζ) (E⁻¹ M)(u^{2/3} v)`,
`|∂K/∂ζ(ζ, v)| ≤ u^{2/3} (E N)(u^{2/3} ζ) (E⁻¹ M)(u^{2/3} v)` for `v ≤ ζ` (Olver, Ch. 11, §3.3,
(3.12)–(3.15), p. 400). This is the equation of 3.1 with the continuous kernel
`π u^{−2/3} |v|^{1/2} K(ζ, v)`, `J = Bi(u^{2/3} v)` and `φ = ψ₀ = |v|^{−1/2} ψ(v)`, which is
integrable on each `(α, ζ)` by the finiteness of the variation of `H` but unbounded at `v = 0`
when `ψ(0) ≠ 0`. The weighted kernel is bounded by `P₀(ζ) Q(v)` with `P₀ = E M` at `u^{2/3} ζ`,
`P₁ = u^{2/3} E N` at `u^{2/3} ζ` and `Q(v) = π u^{−2/3} |v|^{1/2} E⁻¹ M` at `u^{2/3} v`; then
`κ = 1/u` by the bound `μ₂ ≤ 1` of 1.3 and `κ₀ = λ/u`, and the sharpened bound of 3.1 gives
`σ(𝒱(H)/u)`. The recessive solution is the reflected case. The variable change back to `x`
multiplies the derivative bound by `dζ/dx`.

*Needs:* 1.1–1.3, 2.1–2.4, 3.1; Tau Ceti `TauCeti.airyAi_ode`, `TauCeti.airyBi_ode`,
`TauCeti.wronskian_airyAi_airyBi`.

### 3.3 Uniformity

Target in prose: if the variation of `H` over `(a, b)` is finite, then
`w = (dζ/dx)^{−1/2} (Ai(u^{2/3} ζ) + env Ai(u^{2/3} ζ) O(u⁻¹))` uniformly for `x ∈ (a, b)` as
`u → ∞`, and likewise with `Bi` (Olver, Ch. 11, §4.2, p. 401). This is 3.2 with
`σ(V/u) ≤ V e^{λ V}/u` for `u ≥ 1`.

*Needs:* 3.2.

**Checks.**

- For `f(x) = x`, `g = 0` on `ℝ`, `ψ = 0`, the variation vanishes, and the solutions are
  `Ai(u^{2/3} x)` and `Bi(u^{2/3} x)` exactly, with `ε₁ = ε₂ = 0`.
- For `f(x) = x`, `g(x) = e^{−x²}` and the solution recessive at `+∞`, numerical integration
  gives `|ε₂|` at most `0.31` and `|ε₂′|` at most `0.48` of the bounds at `u = 6`, and at most
  `0.20` and `0.54` at `u = 2`.
- 3.1: for `K(ξ, v) = ξ − v` on `(0, 1)`, `P₀ = P₁ = Q = J = 1` and `φ = ψ₀ = 1`, so that
  `κ = κ₀ = 1`, the solution is `h = cosh ξ − 1`, within the sharpened bound `e^ξ − 1`.
- 3.1: in the same example `h′ = sinh ξ ≤ e^ξ − 1`.
- Negative control: the bound `|ε₂| ≤ |Ai(u^{2/3} ζ)| σ` with `|Ai|` in place of `env Ai` fails
  at every zero of `Ai(u^{2/3} ζ)` where `ε₂ ≠ 0`.

### Dependencies

Layers 1–2; AsymptoticExpansions §10.1; Tau Ceti's Airy equation and Wronskian.

## Layer 4: zeros

Throughout, `f`, `g` are real, the hypotheses of Layer 2 hold, the variation of `H` over `(a, b)`
is finite, and `σ(𝒱_{a,b}(H)/u) < 1/2` (Olver, Ch. 11, (6.01), p. 405).

### 4.1 Zeros of the recessive solution

- **Zeros of `w₂`** (`zeros_of_airyAi_approx`): let `w = (dζ/dx)^{−1/2} (Ai(u^{2/3} ζ) + ε)` be
  a real solution with the bounds of 3.2. Every zero of `w` has `b_{n+1} < u^{2/3} ζ < b_n` for
  some `n ≥ 1`; such a zero satisfies
  `|u^{2/3} ζ − a_n| ≤ (π²/2) M(b_n)² σ(𝒱_{x,b}(H)/u)`; and when the range of `u^{2/3} ζ` reaches
  `b_{n+1}`, the interval `b_{n+1} < u^{2/3} ζ < b_n` contains exactly one zero (Olver, Ch. 11,
  §6.3, p. 407).

*Proof route.* Olver, Ch. 11, §§6.1–6.2, pp. 405–407: write `Ai = M sin θ`, `Bi = M cos θ` on
`x ≤ c` (SpecialFunctionsAiry §4.2, with Tau Ceti's `Real.airyModulus` and `Real.airyPhase`) and
use `θ(a_n) = nπ`, `θ(b_n) = (n − 1/2)π`
(SpecialFunctionsAiry §5.2), `|θ′| = 1/(π M²)` and Lemma 5.1 (1.4); on `x ≥ c`,
`|ε| ≤ 2^{1/2} Ai σ < Ai`. Uniqueness compares derivatives by the second bound of 3.2. Olver
states the location bound with `σ` at `u^{−2/3} b_{n+1}`; the bound at the zero itself is
smaller and comes out of the same argument.

### 4.2 Zeros of the dominant solution

- **Zeros of `w₁`** (`zeros_of_airyBi_approx`): with `Bi`, `ε₁` and the bounds of 3.2 in place of
  `Ai`, `ε₂`, and with `a₀ = c`: no zero has `u^{2/3} ζ ≥ c`, every zero has
  `a_n < u^{2/3} ζ < a_{n−1}` for some `n ≥ 1`, it satisfies
  `|u^{2/3} ζ − b_n| ≤ (π²/2) M(a_{n−1})² σ(𝒱_{a,x}(H)/u)`, and when the range reaches `a_n` the
  interval contains exactly one zero (Olver, Ch. 11, §§6.1–6.3, pp. 405–407).

*Needs (4.1–4.2):* 1.1–1.4, 3.2; SpecialFunctionsAiry §§4.2, 5.2; Tau Ceti `Real.airyModulus`,
`Real.airyPhase`, `TauCeti.airy_modulus_phase_deriv`.

### 4.3 Asymptotics of the zeros

Target in prose: if the variation of `H` over `(a, b)` is bounded independently of `u`, the
`n`th zero of `w₂` to the left of `x₀` is `X(u^{−2/3} a_n + M(b_n)² O(u^{−5/3}))` and that of `w₁`
is `X(u^{−2/3} b_n + M(a_{n−1})² O(u^{−5/3}))`, with `X` the inverse of `ζ` (Olver, Ch. 11, §6.4,
p. 407). This follows from 4.1–4.2 and `σ(V/u) = O(u⁻¹)`.

*Needs:* 4.1–4.2.

**Checks.**

- For `f(x) = x`, `g = 0`, `w = Ai(u^{2/3} x)` has its zeros at `u^{−2/3} a_n` exactly, inside
  `(u^{−2/3} b_{n+1}, u^{−2/3} b_n)` by the interlacing of SpecialFunctionsAiry §5.2.
- Interlacing: `b₂ = −3.27109 3303… < a₁ = −2.33810 7410… < b₁ = −1.17371 3223…`, so the first
  interval of 4.1 is `(b₂, b₁)`.
- Negative control (indexing): the zero `a₁` of `Ai` lies in `(b₂, b₁)`, not in `(b₁, 0)`,
  which contains no zero of `Ai`; pairing `a_n` with `(b_n, b_{n−1})` would be off by one.

### Dependencies

Layers 1, 3; SpecialFunctionsAiry §§4.2, 5.2; Tau Ceti's modulus and phase functions.

## Layer 5: higher approximations

### 5.1 The averaging operator

`turningPointAverage h` is `I(ζ) = ζ^{−1/2} ∫₀^ζ h(v) v^{−1/2} dv` for `ζ > 0`, `2 h(0)` at `0`,
and `(−ζ)^{−1/2} ∫_ζ^0 h(v) (−v)^{−1/2} dv` for `ζ < 0`.

- **Lemma 7.1** (`contDiffOn_turningPointAverage`): on an interval `(α, β)` containing `0`, if
  `h` is `Cⁿ` then so is `I` (Olver, Ch. 11, Lemma 7.1, p. 410).

*Proof route.* `I(ζ) = ∫₀¹ h(ζ s) s^{−1/2} ds` on both sides of `0`; differentiate under the
integral.

*Needs:* Mathlib's parametric differentiation of integrals.

### 5.2 Olver's expansion

On `(α, β) ∋ 0` let `ψ` be `C^∞`, `A₀ = 1`, `B_s = (1/2) I(ψ A_s − A_s″)` and
`A_{s+1}′ = −(1/2) B_s″ + (1/2) ψ B_s` (Olver, Ch. 11, (7.08), p. 409, and (7.09), p. 410; DLMF
2.8.17–2.8.18, p. 59), the constants of integration being arbitrary.

- **Expansion of the recessive solution** (`exists_airyAi_expansion`): if `|ζ|^{1/2} B₀` and
  `|ζ|^{1/2} B_n` have finite variation on `(ζ, β)` for every `ζ`, then
  `d²W/dζ² = (u² ζ + ψ) W` has a solution
  `W = Ai(u^{2/3} ζ) ∑_{s ≤ n} A_s u^{−2s} + Ai′(u^{2/3} ζ) u^{−4/3} ∑_{s < n} B_s u^{−2s} + ε`
  with
  `|ε| ≤ 2 env Ai(u^{2/3} ζ) exp(2λ 𝒱_{ζ,β}(|ζ|^{1/2} B₀)/u) 𝒱_{ζ,β}(|ζ|^{1/2} B_n)/u^{2n+1}`
  and the same bound for `|ε′|` with `u^{2/3} (N/E)(u^{2/3} ζ)` in place of
  `env Ai(u^{2/3} ζ)` (Olver, Ch. 11, Theorem 7.1, (7.11) and (7.13), p. 410).
- **Expansion of the dominant solution** (`exists_airyBi_expansion`): if `|ζ|^{1/2} B₀` and
  `|ζ|^{1/2} B_n` have finite variation on `(α, ζ)` for every `ζ`, there is a solution
  `W = Bi(u^{2/3} ζ) ∑_{s ≤ n} A_s u^{−2s} + Bi′(u^{2/3} ζ) u^{−4/3} ∑_{s < n} B_s u^{−2s} + ε`
  with
  `|ε| ≤ 2 env Bi(u^{2/3} ζ) exp(2λ 𝒱_{α,ζ}(|ζ|^{1/2} B₀)/u) 𝒱_{α,ζ}(|ζ|^{1/2} B_n)/u^{2n+1}`
  and the same bound for `|ε′|` with `u^{2/3} (E N)(u^{2/3} ζ)` in place of `env Bi(u^{2/3} ζ)`
  (Olver, Ch. 11, Theorem 7.1, (7.10) and (7.12), p. 410).

*Proof route.* Olver, Ch. 11, §7.3, p. 411. For the dominant solution the remainder satisfies
`ε(ζ) = π u^{−2/3} ∫_α^ζ K(ζ, v) (ψ(v) ε(v) − R(v) Bi(u^{2/3} v)) dv` with the kernel `K` of 3.2
and `R(ζ) = ∓2 |ζ|^{1/2} u^{−2n} d(|ζ|^{1/2} B_n)/dζ` for `ζ ≷ 0`, by the recurrences (Olver's
(7.14)–(7.15)). This is the equation of 3.1 with the weighted kernel of 3.2,
`J = Bi(u^{2/3} v)`, `ψ₀ = |v|^{−1/2} ψ(v)` and `φ = −|v|^{−1/2} R(v)`; both are integrable on each
`(α, ζ)` and unbounded at `0` in general, with `∫ |ψ₀| = 2 𝒱(|ζ|^{1/2} B₀)` by (7.08) for
`s = 0` and `∫ |φ| = 2 u^{−2n} 𝒱(|ζ|^{1/2} B_n)`. The first bound of 3.1, with `κ = 1/u`,
`κ₀ = λ/u`, `P₀ = E M` and `P₁ = u^{2/3} E N`, gives the stated bounds. The recessive solution is
the reflected case.

*Needs:* 1.1–1.3, 3.1–3.2, 5.1; Tau Ceti `TauCeti.wronskian_airyAi_airyBi`.

### 5.3 The envelope form

Target in prose: if `ψ` is `C^∞` on `(α, β)` and the variations of `|ζ|^{1/2} B₀` and
`|ζ|^{1/2} B_{n−1}` over the whole interval `(α, β)` are finite, then as `u → ∞`

```text
W = Ai(u^{2/3} ζ) ∑_{s<n} A_s u^{−2s} + Ai′(u^{2/3} ζ) ∑_{s<n−1} B_s u^{−2s−4/3}
      + env Ai(u^{2/3} ζ) O(u^{1−2n})
```

uniformly for `ζ ∈ (α, β)`, and likewise with `Bi` (DLMF 2.8.15–2.8.16, p. 59, and
2.8.22–2.8.23, p. 60; Olver, Ch. 11, §7.4, p. 411). This is the first headline of 5.2 with
`n − 1` in place of `n`, the variations over `(ζ, β)` being at most those over `(α, β)`, and the
`Bi` form is the second headline of 5.2 in the same way, with the variations over `(α, ζ)`.

*Needs:* 5.2.

**Checks.**

- `turningPointAverage`: the average of the constant `1` is `2` for every `ζ`.
- `turningPointAverage`: the average of `h(v) = v` is `(2/3) ζ` on both sides of `0`, for example
  `4/3` at `ζ = 2` and `−4/3` at `ζ = −2`.
- `turningPointAverage` (negative control): without the normalizing factor,
  `∫₀^ζ v^{−1/2} dv = 2 ζ^{1/2}` is not differentiable at `0`, so Lemma 7.1 fails for it.
- For constant `ψ = κ`: `B₀ = κ`.
- For constant `ψ = κ`: `A₁ = κ² ζ/2 + c₁`; the exact solution `Ai(u^{2/3} ζ + κ u^{−4/3})`
  has `c₁ = 0`.
- For constant `ψ = κ` and `c₁ = 0`: `B₁ = κ³ ζ/6`.
- For constant `ψ = κ`: `A₂ = κ⁴ ζ²/24 + c₂`, and the Taylor expansion of
  `Ai(u^{2/3} ζ + κ u^{−4/3})` in `u⁻¹` has `c₂ = κ³/6`.

### Dependencies

Layers 1, 3; Tau Ceti's Airy Wronskian.

## Layer 6: connection formulas

Throughout, `f`, `g` are real and the hypotheses of Layer 2 hold; `∫_x^{x₀} (−f)^{1/2} → ∞` at the
left end and `∫_{x₀}^x f^{1/2} → ∞` at the right end, and the variation of `H` (with `u = 1`)
over `(a, b)` is finite (Olver, Ch. 13, §7.1, conditions (i)–(iii), (7.06)–(7.07), pp. 491–492).

### 6.1 The first Gans–Jeffreys formula

- **Recessive to oscillatory** (`gansJeffreys_recessive`): if `σ(𝒱_{a,b}(H)) ≤ 1` and
  `w ∼ f^{−1/4} exp(−∫_{x₀}^x f^{1/2})` at the right end, then there are real `α`, `δ` with
  `|α| ≤ σ(𝒱_{a,b}(H))` and `2|δ|/π ≤ σ(𝒱_{a,b}(H))` such that
  `w = 2 (1 + α) |f|^{−1/4} sin(∫_x^{x₀} |f|^{1/2} + π/4 + δ) + o(|f|^{−1/4})` at the left end
  (Olver, Ch. 13, §7.2, (7.11)–(7.12), pp. 492–493).

### 6.2 The second Gans–Jeffreys formula

- **Oscillatory to dominant** (`gansJeffreys_oscillatory`): the solution with
  `v = |f|^{−1/4} sin(∫_x^{x₀} |f|^{1/2} − π/4) + o(|f|^{−1/4})` at the left end satisfies
  `v = −(1 + η) f^{−1/4} exp(∫_{x₀}^x f^{1/2}) (1 + o(1))` at the right end with
  `|η| ≤ 2^{1/2} σ(𝒱_{a,b}(H))` (Olver, Ch. 13, §7.3, (7.15)–(7.16), p. 493).

*Proof route (6.1–6.2).* Apply 3.2 with `u = 1`. The two ends are treated differently, because
`f > 0` only on `(x₀, b)`.

At the right end, on `(x₀, b)`, Tau Ceti's Liouville–Green theory applies. For 6.1, the solution
`2 π^{1/2} (dζ/dx)^{−1/2} (Ai(ζ) + ε₂)` of 3.2 is `∼ f^{−1/4} exp(−∫_{x₀}^x f^{1/2})` there, by the
form of `Ai` at `+∞` (SpecialFunctionsAiry §3.2), `ζ (dζ/dx)² = f` and `𝒱_{x,b}(H) → 0`; so it is
`w` on `(x₀, b)` by `TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop`, and on `(a, b)` by
uniqueness for the linear equation (`TauCeti.exists_liouvilleGreen_isEquivalent_atTop` shows that
the hypothesis on `w` is met by some solution). For 6.2, `TauCeti.tendsto_div_liouvilleGreen_atTop`
gives that `v/(f^{−1/4} exp(∫_{x₀}^x f^{1/2}))` has a limit at the right end, which defines `η`.

At the left end, where `f < 0`, the Wronskian coefficients replace the Liouville–Green theorem. In
the variable `ζ`, for a solution `W` of `d²W/dζ² = (ζ + ψ) W` put `p = π 𝒲{W, Bi}` and
`q = π 𝒲{Ai, W}`; by `𝒲{Ai, Bi} = 1/π` (`Real.wronskian_airyAi_airyBi`), `W = p Ai + q Bi`,
`W′ = p Ai′ + q Bi′`, `p′ = −π ψ W Bi` and `q′ = π ψ W Ai`, and `𝒲{W₁, W₂} = (p₁ q₂ − q₁ p₂)/π`, so
that a solution is determined by the limits of `p`, `q`. For `W = Ai + ε₂` from 3.2, on `ζ ≤ c`,
where `E = 1`, `|W| ≤ (1 + σ) M` and `|Ai|, |Bi| ≤ M`, so 1.3 gives
`|p′|, |q′| ≤ (1 + σ) λ |ψ| |ζ|^{−1/2}`, which is integrable at the left end because `𝒱(H)` is
finite. Hence `p → p_∞`, `q → q_∞`, `W = p_∞ Ai + q_∞ Bi + o(M)`, and the oscillatory forms of `Ai`,
`Bi` at `−∞` (SpecialFunctionsAiry §3.4) give 6.1 with `1 + α = (p_∞² + q_∞²)^{1/2}` and
`tan δ = q_∞/p_∞`. Since `ε₂ = (p − 1) Ai + q Bi` and `|ε₂| ≤ σ M`, `(p_∞ − 1)² + q_∞² ≤ σ²`, whence
`|α| ≤ σ`, `|sin δ| ≤ σ` and, for `σ ≤ 1`, `2|δ|/π ≤ σ`. For 6.2, the solution `Bi + ε₁` of 3.2 has
`ε₁ = o(M)` at the left end, since `𝒱_{a,x}(H) → 0`, so the limits of its coefficients, which exist
by the same bound, are `(0, 1)`, and `v` is `−π^{1/2} (dζ/dx)^{−1/2} (Bi(ζ) + ε₁)`; at the right end
`env Bi = 2^{1/2} Bi`, and the bound on `ε₁` there gives `|η| ≤ 2^{1/2} σ` (Olver, Ch. 13,
§§7.2–7.3, pp. 492–494). The direction matters: 6.1 says nothing about a solution specified at the
left end (Olver, Ch. 13, §7.4, p. 494).

### 6.3 The large-parameter form

Target in prose: for `w″ = (u² f + g) w` with the same hypotheses, the recessive solution
`f^{−1/4} exp(−u ∫_{x₀}^x f^{1/2})` connects to
`2 (1 + α) |f|^{−1/4} sin(u ∫_x^{x₀} |f|^{1/2} + π/4 + δ)` with `α, δ = O(u⁻¹)`, and likewise for
6.2 with `η = O(u⁻¹)` (compare Olver, Ch. 13, Exercise 7.2, p. 494). This is 6.1–6.2
applied to `u² f` in place of `f`, whose error-control variation is `𝒱(H)/u`.

*Needs (6.1–6.3):* 1.3, 3.2; SpecialFunctionsAiry §§3.2–3.4; Tau Ceti
`Real.wronskian_airyAi_airyBi`, and on `(x₀, b)` only
`TauCeti.exists_liouvilleGreen_isEquivalent_atTop`,
`TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop`, `TauCeti.tendsto_div_liouvilleGreen_atTop`.

**Checks.**

- For `f(x) = x`, `g = 0` on `ℝ`: `w = 2 π^{1/2} Ai(x)` is the recessive solution of 6.1, and
  `Ai(−x) ∼ π^{−1/2} x^{−1/4} sin((2/3) x^{3/2} + π/4)` gives `α = δ = 0`.
- For the same equation, `v = −π^{1/2} Bi(x)` is the solution of 6.2, since
  `Bi(−x) ∼ π^{−1/2} x^{−1/4} cos((2/3) x^{3/2} + π/4)`, and
  `Bi(x) ∼ π^{−1/2} x^{−1/4} e^{(2/3) x^{3/2}}` gives `η = 0`.
- Negative control: the phase `−π/4` in place of `+π/4` in 6.1 contradicts the first check at
  `α = δ = 0`.

### Dependencies

Layers 1, 3; SpecialFunctionsAiry §§3.2–3.4; Tau Ceti's real Airy Wronskian and, to the right of
the turning point, its recessive and dominant Liouville–Green solutions.

## Layer 7: the Bohr–Sommerfeld rule

Throughout, `V` is real and `C³`, `E₁ < E₂`, and for every `E ∈ [E₁, E₂]` there are `a < b`
with `{V ≤ E} = [a, b]`, `{V < E} = (a, b)` and `V′(a) ≠ 0 ≠ V′(b)`; moreover
`V ≥ E₂ + η` for `|x| ≥ R` with `η > 0`, and `|V″| (V − E₂)^{−3/2} + V′² (V − E₂)^{−5/2}` is
integrable on `|x| ≥ R`. `semiclassicalAction V E` is `S(E) = ∫ (E − V)₊^{1/2}`. A bound state is
a nonzero `C²` solution of `−ε² y″ + V y = E y` tending to `0` at `±∞`.

### 7.1 Quantization

- **Bound states obey the rule** (`bohrSommerfeld_of_boundState`): there are `C` and `ε₀ > 0`
  such that for `0 < ε < ε₀`, every `E ∈ [E₁, E₂]` at which a bound state exists satisfies
  `|S(E) − π ε (n + 1/2)| ≤ C ε²` for some integer `n ≥ 0` (Olver, Ch. 13, §8.2, pp. 495–496,
  and §9.1, p. 497, with `u = 1/ε`).

*Proof route.* Olver, Ch. 13, §8.2, pp. 495–496, made uniform in `E` as in §9.1, p. 497. With
`u = 1/ε`, `f = V − E` and `g = 0`, conditions (i)–(iii) of Olver's §8.1 (p. 495) hold: `f`
divided by `(x − a)(x − b)` is positive and `C²`, since near `b` it is
`∫₀¹ V′(b + s(x − b)) ds/(x − a)`, which is `C²` because `V` is `C³`, likewise near `a`, and
`V′(a) ≠ 0 ≠ V′(b)` makes it positive at the turning points (Olver assumes `V` three times
continuously differentiable in his §9.2, p. 497);
`∫ |f|^{1/2}` diverges at `±∞` by the confinement, and the tail hypothesis makes the
Liouville–Green error-control variation finite at `±∞`, the same for every `E ≤ E₂`. Fix an
interior point `x₁` of `(a, b)` depending continuously on `E`. By 3.2 applied on `[x₁, ∞)` with
the turning point `b`, and on `(−∞, x₁]` after `x ↦ −x` with the turning point `a`, the
equation has solutions recessive at `+∞` and at `−∞` of the Airy form with error bounds; a
bound state, decaying at both ends, is a multiple of each, since the dominant solutions of 3.2
grow. At `x₁` the argument `u^{2/3} ζ` is large and negative, and the oscillatory forms of
`Ai`, `Ai′` with error bounds (SpecialFunctionsAiry §§3.4–3.5) give the values and derivatives
of both solutions up to `O(u⁻¹)` relative errors. The vanishing of their Wronskian
(`TauCeti.wronskian_eq_of_hasDerivAt`) is the condition `sin(u S(E) − π/2) = O(u⁻¹)` displayed
before Olver's (8.09) on p. 496, whence `u S(E) = (n + 1/2) π + O(u⁻¹)`. The `O`-constants
depend on the quantities listed in Olver's §9.1, which are continuous in `E` on the compact
window, so `C` is uniform; `n ≥ 0` because `S` is bounded below by a positive number on the
window. The rule identifies the level, not the index: that `n` is the number of zeros of the
bound state, and that every level in the window is attained, need oscillation theory and are
in *Beyond this roadmap*. Hall proves a quasimode form of the rule, within `C ħ^{9/8}` of each
level (Hall, Theorem 15.8, §15.6, pp. 320–321).

*Needs:* 3.2; SpecialFunctionsAiry §§3.4–3.5; Tau Ceti `TauCeti.wronskian_eq_of_hasDerivAt`.

**Checks.**

- `semiclassicalAction`: for `V(x) = x²`, `S(E) = π E/2` for `E ≥ 0`.
- `semiclassicalAction`: for `V(x) = |x|`, `S(E) = (4/3) E^{3/2}`, for example `3.77124…` at
  `E = 2`.
- `semiclassicalAction`: `S(E) = 0` when `E ≤ inf V`, since `√` vanishes on negative arguments.
- `semiclassicalAction` (negative control): the full-period action `∮ = 2 S` gives `π E` for
  `V(x) = x²`, so with it the harmonic-oscillator levels below would satisfy
  `∮ = 2 π ε (n + 1/2)`, not `π ε (n + 1/2)`.
- For `V(x) = x²` the eigenvalues of `−ε² y″ + x² y = E y` are `E_n = ε (2n + 1)`, and
  `S(E_n) = π ε (n + 1/2)` exactly.
- For `V(x) = x⁴` and the window `[1, 2]`, finite-difference eigenvalues give
  `max |S(E) − π ε (n + 1/2)|/ε²` between `0.12` and `0.15` for `ε = 0.1, 0.05, 0.025`.
- Negative control: the rule without the `1/2`, `S(E) = π ε n`, has error about `1.57 ε` on the
  same window, so the bound `C ε²` fails for it.

### Dependencies

Layer 3; SpecialFunctionsAiry §§3.4–3.5; Tau Ceti `TauCeti.wronskian_eq_of_hasDerivAt`.

## Layer 8: coalescing saddle points

`airyRayIntegral x ζ φ` is `∫ exp(x (t³/3 − ζ t)) φ(t) dt` along the contour of `Ai` in
`TauCeti.airyAi_eq_ray_integral` (SpecialFunctionsAiry §2.1), from `∞ e^{−πi/3}` through `0` to
`∞ e^{πi/3}`, written as two rays. `airyValleyDomain R θ` is the disc `|t| < R` together with the
open sectors of half-angle `θ` about the rays `arg t = ±π/3`. Wong's integrals carry the factor
`exp(−x (u³/3 − ζ u))`; the convention here is that of `TauCeti.airyAi_eq_ray_integral`, with
`t = −u`, which changes the sign of the recursion below.

### 8.1 Bleistein's division

- **Division by `t² − ζ`** (`exists_unique_bleistein_division`): if `φ` is holomorphic on an
  open set `U` containing both square roots of `ζ`, then `φ(t) = a + b t + (t² − ζ) ψ(t)` with
  `ψ` holomorphic on `U`, and `a`, `b`, `ψ` are unique (Wong, Ch. VII, §4, (4.15) and
  (4.19)–(4.20), pp. 368–369).

*Proof route.* `a + b t` interpolates `φ` at `±√ζ` (Hermite interpolation `a = φ(0)`,
`b = φ′(0)` when `ζ = 0`), and the quotient has removable singularities
(`Complex.differentiableOn_update_limUnder_of_bddAbove`).

*Needs:* Mathlib `Complex.differentiableOn_update_limUnder_of_bddAbove`.

### 8.2 The exact identity

- **Bleistein's identity** (`airyRayIntegral_eq_bleistein`): if `φ_m = a_m + b_m t + (t² − ζ) ψ_m`
  and `φ_{m+1} = −ψ_m′` on an open set containing the two rays, with `φ_m` and `ψ_m` polynomially
  bounded on the rays, then for `x > 0` and every `n`, with `J = airyRayIntegral x ζ` and the
  Airy functions taken at `x^{2/3} ζ` (Wong, Ch. VII, (4.21)–(4.31), pp. 369–370),

```text
J(φ₀) = 2πi (x^{−1/3} Ai ∑_{m<n} a_m x^{−m} − x^{−2/3} Ai′ ∑_{m<n} b_m x^{−m}) + x^{−n} J(φ_n).
```

*Proof route.* `J(1) = 2πi x^{−1/3} Ai(x^{2/3} ζ)` by scaling `t = x^{−1/3} s` in
`TauCeti.airyAi_eq_ray_integral`, `J(t) = −2πi x^{−2/3} Ai′(x^{2/3} ζ)` by differentiating in `ζ`,
and one integration by parts on each ray turns `J((t² − ζ) ψ)` into `−x⁻¹ J(ψ′)`, the boundary terms
cancelling at `0` and vanishing at `∞`.

*Needs:* 8.1; Tau Ceti `TauCeti.airyAi_eq_ray_integral`.

### 8.3 The uniform expansion

- **Compound uniform expansion** (`airyRayIntegral_uniform_expansion`): let the amplitudes
  `φ₀(ζ, ·)` for real `ζ ∈ [−ζ₁, ζ₁]` be holomorphic on `airyValleyDomain R θ` and bounded there
  by `C₀ (1 + |t|)^k` uniformly in `ζ`, with the divisions and recursion of 8.2 on that domain.
  Then there is `ζ₀ > 0` such that for every `n` there is `C` for which
  the following holds for all `x ≥ 1` and `ζ ∈ [−ζ₀, ζ₀]`, the Airy functions taken at
  `x^{2/3} ζ` (Wong, Ch. VII, (4.31)–(4.34), pp. 370–372, for the `Ai′` term and the
  expansion; DLMF §2.4(v), 2.4.17–2.4.20, p. 48, gives the normal form and the approximation
  with constant amplitude, the `a₀` term, which the substitution 2.4.21 reduces to `Ai`):

```text
|J(φ₀) − 2πi (x^{−1/3} Ai ∑_{m<n} a_m x^{−m} − x^{−2/3} Ai′ ∑_{m<n} b_m x^{−m})|
    ≤ C x^{−n} (x^{−1/3} |Ai| + x^{−2/3} |Ai′|).
```

*Proof route.* Wong, Ch. VII, pp. 371–372: by 8.2 with `n + 1` terms it suffices to bound
`|J(φ_{n+1})|` by `C x (x^{−1/3} |Ai| + x^{−2/3} |Ai′|)`, Wong's (4.34). For
`|x^{2/3} ζ|` bounded, scale `t = x^{−1/3} s` and use that `Ai` and `Ai′` have no common zero;
otherwise use the saddle-point bound at `±√ζ` (`ζ > 0`) or `±i√|ζ|` (`ζ < 0`) together with the
asymptotic forms of SpecialFunctionsAiry §§3.2–3.4. Cauchy estimates
(`Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`) bound the `φ_m`, `a_m`, `b_m` uniformly
in `ζ` from the bound on `φ₀`.

*Needs:* 8.1–8.2; SpecialFunctionsAiry §§3.2–3.4; Tau Ceti `TauCeti.airyAi_eq_ray_integral`;
Mathlib `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`.

### 8.4 Integrals with two coalescing saddles

Target in prose: let `I(α, x) = ∫_C e^{−x p(α, t)} q(α, t) dt` along a contour `C`, with `p`, `q`
holomorphic in `t` and `p` having two saddles that coalesce at `α = α̂` as in AsymptoticExpansions
§7.3; Tau Ceti's `TauCeti.exists_cubic_normal_form` gives the cubic normal form
`p = w³/3 − ζ(α) w + η(α)` with `w(α, t)` holomorphic near `(α̂, t̂)` only. Let `A` be a set of
parameters near `α̂` with `ζ(α)` real, and assume, with `R`, `θ`, `C₀`, `k` independent of `α ∈ A`:

- the map `t ↦ s = −w(α, t)` extends to a biholomorphism of a neighbourhood of `C` onto an open
  set containing `airyValleyDomain R θ`, carrying `C` onto the two rays of `airyRayIntegral`;
- `φ₀(α, s) = ± q(α, t) dt/ds`, the sign fixed by the orientation of the image of `C`, is
  holomorphic on `airyValleyDomain R θ` with `|φ₀(α, s)| ≤ C₀ (1 + |s|)^k` there.

Then `I(α, x) = e^{−x η(α)} J(φ₀(α, ·))` with `J = airyRayIntegral x ζ(α)`, by the change of
variable, and 8.3, with the divisions of 8.1, gives for every `n` the compound expansion of
`e^{x η(α)} I(α, x)` in `Ai` and `Ai′` at `x^{2/3} ζ(α)` with the remainder bound of 8.3,
uniformly for `x ≥ 1` and `α ∈ A` with `|ζ(α)| ≤ ζ₀`. DLMF §2.4(v), 2.4.17–2.4.20, p. 48,
gives the normal form and the approximation with constant amplitude, the `a₀` term, which the
substitution 2.4.21 reduces to `Ai`; the `Ai′` term and the expansion are Wong's (4.31)–(4.34).
The two saddles are `±√ζ(α)` and the transition region is `ζ = O(x^{−2/3})` (Wong, Ch. VII,
§4, pp. 366–372, who assumes the extension of the change of variable to a domain containing the
path, p. 368; Olver, Ch. 9, §11, pp. 351–352). The local
normal form alone does not give the identity: the hypotheses on the extension and on `φ₀` are
part of the target. It has no Lean name because the contour `C` is general; given the
hypotheses it is 8.3 after one change of variable.

*Needs:* 8.3; Tau Ceti `TauCeti.exists_cubic_normal_form`.

**Checks.**

- `airyRayIntegral`: `J(1) = 2πi x^{−1/3} Ai(x^{2/3} ζ)`.
- `airyRayIntegral`: `J(t) = −2πi x^{−2/3} Ai′(x^{2/3} ζ)`.
- `airyRayIntegral`: `J(t²) = ζ J(1)`, since `t² − ζ` is the derivative of the phase divided by
  `x`.
- `airyRayIntegral` (negative control): with `exp(−x (t³/3 − ζ t))` the integrand grows like
  `e^{x r³/3}` on both rays and the Bochner integral is the junk value `0`.
- `airyRayIntegral`: for `φ(t) = 1/(t + 3)`, numerically, the remainder after `n = 1, 2, 3`
  terms divided by `x^{−n} (x^{−1/3} |Ai| + x^{−2/3} |Ai′|)` stays between `0.001` and `0.06` for
  `ζ ∈ {−1, 0, 1/2}` and `x` up to `40`.
- `airyValleyDomain`: it contains `0` and every point `r e^{±πi/3}`, `r ≥ 0`, for all `R, θ > 0`.
- `airyValleyDomain` (negative control): for `θ ≤ π/3` it contains no real `t ≥ R`, where
  `exp(x t³/3)` grows; a bound on `φ₀` there is neither needed nor assumed.
- `exists_unique_bleistein_division`: for `φ = 1` the division is `a = 1`, `b = 0`, `ψ = 0`.
- `exists_unique_bleistein_division`: for `φ = t²` the division is `a = ζ`, `b = 0`, `ψ = 1`.

### Dependencies

SpecialFunctionsAiry §§3.2–3.4; Tau Ceti's ray integral of `Ai` and cubic normal form (8.4 only).
No other layer.

## Downstream consumers

- The large-order uniform expansions of Bessel functions (DLMF §10.20) and of parabolic cylinder
  functions (DLMF §12.10), which SpecialFunctionsBessel and SpecialFunctionsParabolicCylinder leave
  out of scope, use Layers 2–3 and 5.
- Semiclassical spectral asymptotics for one-dimensional Schrödinger operators use Layer 7.
- Other Liouville–Green-type error analyses with weighted kernels can use the Volterra bounds of
  §3.1.
- Uniform asymptotics of integrals with coalescing saddles, such as the Laguerre polynomials in
  the transition region (Wong, Ch. VII, §5), use Layer 8.

## Scope and ownership

The roadmap is complete when every target above is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the auxiliary functions `airyCrossing`, `airyWeight`, `airyEnvModulus`, `airyEnvDerivModulus`,
  `envAi`, `envBi` and the constant `airyEnvConstant`, with the theorems of Layer 1;
- the Langer variable `langerZeta`, the coefficient `langerPsi`, the density
  `langerErrorDensity` and the transformed equation (Layer 2);
- Olver's weighted Volterra bounds, his first approximation with error bounds and its uniform
  form (Layer 3), the zeros of the
  approximations (Layer 4), and the higher approximations with `turningPointAverage` (Layer 5);
- the Gans–Jeffreys connection formulas (Layer 6) and the Bohr–Sommerfeld rule for the energies
  of bound states with `semiclassicalAction` (Layer 7);
- `airyRayIntegral`, `airyValleyDomain`, Bleistein's division and identity and the uniform Airy
  expansion of integrals with two coalescing saddles (Layer 8).

**Not owned here.**

- Formalized in Tau Ceti and consumed, not restated (*From Tau Ceti* below): the Airy functions
  `Ai`, `Bi` and their real restrictions, Airy's equation, the Wronskian `1/π`, the ray integral of
  `Ai`, the unweighted modulus and phase functions, the Liouville–Green theorem on an interval with
  its recessive and dominant solutions, the cubic normal form, Volterra integral equations on a
  half-line and the constancy of the Wronskian. Tau Ceti's Bleistein method for real integrals
  with a coalescing endpoint (`TauCeti/Analysis/Asymptotics/Bleistein/`) is a different problem
  from the two saddles of Layer 8.
- [AsymptoticExpansions](../AsymptoticExpansions/README.md) owns the Liouville–Green theorem and
  the Liouville transformation (§§11.1–11.4), Volterra integral equations (§10.1), the cubic
  normal form (§7.3) and Bleistein's method for a coalescing endpoint (§§7.1–7.2); the routes
  consume the Liouville transformation for complex coefficients (§11.3) from it and take the
  rest from Tau Ceti. The weighted bounds of §3.1 here extend §10.1 and do not restate it.
- [SpecialFunctionsAiry](../SpecialFunctionsAiry/README.md) owns the asymptotic expansions of
  `Ai`, `Bi` with error bounds, the modulus–phase forms and the behaviour of the modulus at the
  ends, and the real zeros with the `negativeZero` construction; `Suggested.lean` carries verbatim
  local copies of `negativeZero`, `airyAiZero` and `airyBiZero`.
- [SchrodingerOperatorsAndSpectralTypes](../SchrodingerOperatorsAndSpectralTypes/README.md) owns
  spectral theory of Schrödinger operators; Layer 7 is a statement about ordinary differential
  equations and does not restate any of it.
  [GeometricQuantization](../GeometricQuantization/README.md) uses Bohr–Sommerfeld for Lagrangian
  fibres of a prequantum line bundle, a different notion.

## Exact supplier contracts

### From Mathlib

- `Complex.regularizedHGFun` (`Mathlib/Analysis/SpecialFunctions/RegularizedHypergeometric.lean`):
  the regularized `₀F₁` through which Tau Ceti writes `Ai`, `Bi`.
- `HasStrictDerivAt.to_localInverse`
  (`Mathlib/Analysis/Calculus/InverseFunctionTheorem/Deriv.lean`): the inverse of the Langer
  variable. Used in §2.4.
- `Complex.differentiableOn_update_limUnder_of_bddAbove`
  (`Mathlib/Analysis/Complex/RemovableSingularity.lean`): removable singularities. Used in §8.1.
- `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`
  (`Mathlib/Analysis/Complex/Liouville.lean`): Cauchy's estimate. Used in §8.3.

### From Tau Ceti

- `TauCeti.airyAi`, `TauCeti.airyBi` (`TauCeti/Analysis/SpecialFunctions/Airy/Basic.lean`) and
  `Real.airyAi`, `Real.airyBi`, `Real.airyAi_pos`, `Real.wronskian_airyAi_airyBi`
  (`TauCeti/Analysis/SpecialFunctions/Airy/Real.lean`, imported by `Suggested.lean`, and
  `Recessive.lean`): the Airy functions DLMF 9.4.1, 9.4.3 written through the regularized `₀F₁`,
  their real restrictions `x ↦ (Ai x).re`, `Ai > 0` on `[0, ∞)` and `Ai Bi′ − Ai′ Bi = 1/π` on `ℝ`.
  Used throughout; the last two in §1.1, the Wronskian also in Layer 6.
- `TauCeti.airyAi_ode`, `TauCeti.airyBi_ode`, `TauCeti.wronskian_airyAi_airyBi`
  (`TauCeti/Analysis/SpecialFunctions/Airy/Equation.lean`): Airy's equation `w″ = z w` and
  `𝒲{Ai, Bi} = 1/π` on `ℂ`. Used in §§3.2, 5.2.
- `TauCeti.airyAi_eq_ray_integral` (`TauCeti/Analysis/SpecialFunctions/Airy/RayIntegral.lean`):
  `Ai(z) = (2πi)⁻¹ (∫₀^∞ e^{πi/3} f_z(r e^{πi/3}) dr − ∫₀^∞ e^{−πi/3} f_z(r e^{−πi/3}) dr)` with
  `f_z(t) = exp(t³/3 − z t)` (DLMF 9.5.4). Used in Layer 8.
- `Real.airyModulus`, `Real.airyDerivModulus`, `Real.hasDerivAt_airyModulus`, `Real.airyPhase`
  and `TauCeti.airy_modulus_phase_deriv`
  (`TauCeti/Analysis/SpecialFunctions/Airy/ModulusPhase.lean`): `M = (Ai² + Bi²)^{1/2}`,
  `N = (Ai′² + Bi′²)^{1/2}`, the derivative of `M`, the phase `θ` and `θ′ = −1/(π M²)`. Used in
  §§1.2, 1.4, 4.1–4.2.
- `TauCeti.exists_liouvilleGreen_isEquivalent_atTop`,
  `TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop` and
  `TauCeti.tendsto_div_liouvilleGreen_atTop` (`TauCeti/Analysis/ODE/Liouville/Recessive.lean`):
  for `f` positive and `C²` and `g` continuous on an open interval `(a₁, a₂)`, with the
  error-control function integrable at `a₂`, a solution `w₂ ∼ f^{−1/4} e^{−ξ}` at `a₂`
  (DLMF 2.7.26); its uniqueness when `ξ → ∞` at `a₂` and the coefficient of the equation is
  continuous; and, for such `w₂` and every solution `w`, the limit of `w/(f^{−1/4} e^{ξ})` at `a₂`,
  half the Wronskian of `w₂` and `w`. All three carry the hypothesis `f > 0`; they are used in
  Layer 6 on the interval `(x₀, b)` to the right of the turning point only, and the left end is
  handled by the Wronskian coefficients of the route of 6.1–6.2.
- `TauCeti.exists_cubic_normal_form` (`TauCeti/Analysis/Complex/CubicNormalForm.lean`): for `p`
  holomorphic near `(α₀, t₀)` with `∂p/∂t = ∂²p/∂t² = 0 ≠ ∂³p/∂t³` there, holomorphic `ζ`, `η`,
  `w` with `p = w³/3 − ζ w + η` near `(α₀, t₀)` and `∂w/∂t (α₀, t₀) ≠ 0` (DLMF 2.4.18). Used in
  §8.4.
- `TauCeti.exists_volterra_solution` (`TauCeti/Analysis/Asymptotics/Volterra.lean`): Volterra
  equations with continuous data and separable kernel bounds on a half-line (Olver, Ch. 6,
  Theorem 10.1, `b = ∞`). Named in §3.1, which extends it.
- `TauCeti.wronskian_eq_of_hasDerivAt` (`TauCeti/Analysis/ODE/Wronskian.lean`): for real `φ`, `ψ`
  with `φ″ = q φ` and `ψ″ = q ψ` on `ℝ`, the Wronskian `ψ φ′ − φ ψ′` is constant. Used in §7.1.

### From other roadmaps

- [AsymptoticExpansions](../AsymptoticExpansions/README.md): §10.1 (Volterra integral equations
  by successive approximation), whose scheme §3.1 extends; §11.3 (Liouville transformation for a
  `C³` change of variable with positive derivative and complex coefficients), consumed in §2.4.
  The cubic normal form (§7.3) and the Liouville–Green theorem with its recessive solutions
  (§§11.1–11.2) are taken from Tau Ceti; their hypotheses are carried: `f` positive and `C²` and
  `g` continuous on the Liouville–Green interval, which in Layer 6 is the interval `(x₀, b)` to
  the right of the turning point, where `f > 0`.
- [SpecialFunctionsAiry](../SpecialFunctionsAiry/README.md): Conventions and §5.2 (`negativeZero`,
  local copies; real zeros, their phases and interlacing), §§3.2–3.5 (asymptotic expansions and
  error bounds on the real line, consumed in Layers 1, 6, 7 and 8), §4.2 (the modulus–phase forms
  on `x ≤ c`), §§4.3–4.4 (identities of the modulus and its behaviour at the ends). Its §§1.1–1.3,
  2.1 and 4.1 are taken from Tau Ceti.

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0,
  commit f2c08ab; design ideas and provenance): its synopsis file SYNOPSIS50.md lists the
  turning-point material as entries 50.37 (simple turning points), 50.38 (turning-point
  connection) and 50.39 (Bohr–Sommerfeld rule), and the Airy expansion of entry 50.18 (coalescing
  saddles); none of them is formalized there. Coverage here: 50.37 (Layers 2–3, 5), 50.38
  (Layer 6), 50.39 (Layer 7, the energy form; the index form is in *Beyond this roadmap*), the
  Airy expansion of 50.18 (Layer 8).

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- **Complex turning points**: Olver's theory in complex domains with progressive paths and the
  auxiliary functions of complex argument (Olver, Ch. 11, §§8–9), with the Bessel functions of
  large order as the main application (Ch. 11, §10; DLMF §10.20).
- **Other transition points**: a simple pole (Bessel-type approximations), two coalescing
  turning points (parabolic cylinder approximations) and a turning point coalescing with a pole
  (DLMF §2.8(iv)–(vi)); inhomogeneous equations (Olver, Ch. 11, §12).
- **Index and existence in the Bohr–Sommerfeld rule**: that the bound state at a level with
  `S(E) ≈ π ε (n + 1/2)` has exactly `n` zeros, and that every such level in the window carries a
  bound state, so that the `n`th eigenvalue satisfies the rule. This needs the oscillation
  theorem for `−ε² y″ + V y = E y` on the line and the continuity in `E` of the solutions
  recessive at `±∞`; the pinned Mathlib and Tau Ceti have neither, and SpecialFunctionsMathieu
  §3.1 and SpecialFunctionsLegendre §6.1 treat compact intervals only.
- **Barrier penetration and multiple wells**: transmission coefficients through a barrier,
  tunnelling splittings, and the Bohr–Sommerfeld rule with complex turning points.
- **More saddles and endpoints**: three coalescing saddles (Pearcey integrals), a saddle
  coalescing with an endpoint (Scorer- and Fresnel-type uniform expansions).

## References

- N. Bleistein, Uniform asymptotic expansions of integrals with many nearby stationary points and
  algebraic singularities, *J. Math. Mech.* 17 (1967), 533–559. Cited through Wong, Ch. VII, §4,
  p. 368.
- C. Chester, B. Friedman and F. Ursell, An extension of the method of steepest descents, *Proc.
  Cambridge Philos. Soc.* 53 (1957), 599–611. Cited through Wong, Ch. VII, §4, p. 367.
- B. C. Hall, *Quantum Theory for Mathematicians*, Graduate Texts in Mathematics 267, Springer,
  New York, 2013. Used: Theorem 15.8, §15.6, pp. 320–321.
- NIST *Digital Library of Mathematical Functions*, Chapter 2 (F. W. J. Olver and R. Wong),
  <https://dlmf.nist.gov/2>; printed in *NIST Handbook of Mathematical Functions*, Cambridge
  University Press, 2010. Used: 2.4.17–2.4.21, §2.4(v), p. 48; 2.8.14–2.8.23, §2.8(iii),
  pp. 59–60.
- F. W. J. Olver, *Asymptotics and Special Functions*, A K Peters, Wellesley, 1997 (reprint of
  the 1974 edition). Used: Chapter 6, §10, pp. 217–220 (Theorems 10.1 and 10.2); Chapter 9, §11,
  pp. 351–352; Chapter 11, §2, pp. 394–397 (with
  Table 2.1, pp. 396–397), §3, pp. 397–400 (Lemma 3.1, p. 399; Theorem 3.1, pp. 399–400), §4.2,
  p. 401, Lemma 5.1, p. 404, §6, pp. 405–407, §7, pp. 408–411 (Lemma 7.1 and Theorem 7.1,
  p. 410); Chapter 13, §7, pp. 491–494 (Exercise 7.2, p. 494), §8, pp. 494–496, §9.1, p. 497.
- R. Wong, *Asymptotic Approximations of Integrals*, Academic Press, Boston, 1989 (SIAM Classics
  reprint 2001). Used: Chapter VII, §4, pp. 366–372, (4.13)–(4.34).
