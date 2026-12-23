# Roadmap: Fractional calculus and Mittag-Leffler functions

**Summary.** This roadmap builds the calculus of the Riemann–Liouville and Caputo operators on
the half-line `[0, ∞)` and the Mittag-Leffler functions that solve the linear fractional
differential equations, up to the complete monotonicity of the relaxation function.

- Riemann–Liouville integrals `I^μ`: absolute convergence, integrability and the `L¹` bound
  `T^μ/Γ(μ + 1)` for integrable data, the semigroup law `I^μ I^ν = I^(μ+ν)` almost everywhere
  and, for continuous data or `μ + ν ≥ 1`, everywhere, continuity with the bound
  `M x^μ / Γ(μ + 1)`, and the Laplace rule `𝓛[I^μ f] = s^(-μ) 𝓛f`.
- The Riemann–Liouville derivative `D^α = D^m I^(m-α)`: the power rule, the integer case, the
  left-inverse law `D^α I^α f = f` and the correction term in `I^α D^α f`.
- The Caputo derivative `D_*^α`: the forms `I^(m-α) f^(m)` and `D^α` minus the Taylor terms, the
  power rule, the left-inverse law, `I^α D_*^α f = f − (Taylor polynomial)`, and the Laplace rule
  with initial values of `f` and its derivatives.
- The two-parameter Mittag-Leffler function `E_{α,β}(z) = ∑ z^k / Γ(αk + β)`: entireness, the
  recurrences in `β`, the derivative of `t^(β-1) E_{α,β}(λ t^α)`, order `1/α` and type `1`, the
  Laplace transform `s^(α-β) / (s^α − λ)` and the Riemann–Liouville integral of
  `t^(β-1) E_{α,β}(λ t^α)`.
- Fractional relaxation: `E_α(λ t^α)` as eigenfunction of `D_*^α`, the Hille–Tamarkin resolvent of
  the Abel–Volterra equation `v = f + λ I^α v`, and the solution formula for
  `D_*^α u = λ u + q` with `0 < α < 1`.
- Complete monotonicity for `0 < α ≤ 1`: `E_α(-x)` is completely monotone and the Laplace
  transform of a probability measure with moments `k! / Γ(αk + 1)` (Pollard), and `E_{α,β}(-x)` is
  completely monotone for `β ≥ α`; for `0 < α < 1`, `E_α(-t^α)` has an explicit spectral
  density.

The roadmap is a synthesis of several sources: Diethelm (*The Analysis of Fractional
Differential Equations*) for the operators, the Caputo calculus and the linear equations;
Gorenflo, Kilbas, Mainardi and Rogosin (*Mittag-Leffler Functions, Related Topics and
Applications*) for the Mittag-Leffler functions, the Hille–Tamarkin theorem, complete
monotonicity and the spectral representation; Mathai and Haubold (*Special Functions for Applied
Scientists*) and the DLMF (§10.46) for the series, recurrences and Laplace transforms;
Evangelista and Lenzi (*Fractional Diffusion Equations and Anomalous Diffusion*) for the Laplace
rules; and Schilling, Song and Vondraček (*Bernstein Functions*) for the theory of completely
monotone functions behind Layer 6. The layers follow proof dependency: the integral is the base,
the two derivatives are built from it, the Mittag-Leffler function is then the explicit solution
of the equations they define, and complete monotonicity comes last because it needs the
Laplace-transform and Bernstein-function theory of Tau Ceti.

The nearest roadmaps and library areas are these. Tau Ceti supplies the Riemann–Liouville
integral itself with its power rule, the Laplace-transform predicate with the transform of a
derivative and the complex Gamma–Laplace integral, which Layers 1, 3 and 4 use, and the
complete-monotonicity and Bernstein–Widder theory that Layer 6 uses; its Weyl fractional integral,
taken from `+∞`, is a different operator.
[AsymptoticExpansions](../AsymptoticExpansions/README.md) §9.3 expands the same integral
`I^μ f(x)` as `x → ∞`; nothing passes between the two roadmaps.
[HardyHilbertAndCarlemanInequalities](../HardyHilbertAndCarlemanInequalities/README.md)
§2.2 proves Hardy's inequality for `x^(−r) I^r f` in `L^p(0, ∞)`; Layer 1 here needs only the
`L¹` bound on `(0, T]`, which it proves itself.
[InfinitelyDivisibleLawsAndTriangularArrays][idl] §7.2 treats stable laws as limit laws; §6.1
here builds the one-sided stable measure from Bernstein–Widder and uses nothing from it.
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) leaves DLMF §10.46 aside; Layer 4
here is its formula 10.46.3, the Mittag-Leffler function.
[SecondKindIntegralEquations](../SecondKindIntegralEquations/README.md) §6.2 solves weakly
singular Volterra equations with continuous data; §5.2 here gives the explicit resolvent of the
constant-coefficient Abel kernel for `L¹` data.
[ArithmeticDirichletSeriesPartII][ads2] §§0.1–0.1a and [AnalyticNumberTheoryPartII][ant2]
§4.5c specify the Laplace-transform predicate, the transform of a derivative and the complex
Gamma–Laplace integral that this roadmap takes from Tau Ceti.

[Suggested.lean](Suggested.lean) states, against the pinned Mathlib and Tau Ceti and each with
`sorry`, the headlines below that carry a Lean name, each with every conclusion this README
attaches to it, together with the definitions their statements need. It is not an exhaustive
acceptance test: the other headlines of this README are targets of the same standing, stated in
prose with their locators or proof routes.

Suggested home: `TauCeti/Analysis/FractionalCalculus/` for Layers 1–3 and 5, and
`TauCeti/Analysis/SpecialFunctions/MittagLeffler/` for Layers 4 and 6.

## How to read the build

Layer 1 is the theory of Tau Ceti's Riemann–Liouville integral: Fubini and the Beta integral give
the semigroup law, and the convolution structure gives the Laplace rule. Layer 2 defines the
Riemann–Liouville derivative from Layer 1 and the Lebesgue differentiation theorem. Layer 3 defines
the Caputo derivative by subtracting a Taylor polynomial and relates it to Layers 1 and 2. Layer 4
is the Mittag-Leffler function as a power series, with termwise Laplace transforms and termwise
fractional integrals from Layer 1. Layer 5 solves the linear equations with Layers 3 and 4. Layer 6
proves complete monotonicity from Layer 4 and Tau Ceti's Bernstein–Widder theory. Each subsection
has bold headlines with a Lean name, a locator with its printed page or a proof route, and a
*Needs:* line; each layer ends with **Checks.** and *Dependencies*.

## Conventions

- **Base point and orders.** All operators have base point `0`. Orders are real. Statements about
  derivatives are made at points `x > 0`, almost everywhere on `(0, T]`, or on `(0, T)`; the value
  at `0` is never used. Data are functions on `ℝ` whose values on `(-∞, 0]` are irrelevant.
- **The Riemann–Liouville integral** is Tau Ceti's `TauCeti.fractionalIntegral`
  (`TauCeti/Analysis/MellinTransform/FractionalIntegral.lean`),
  `I^μ g(x) = Γ(μ)⁻¹ ∫₀^x (x − t)^(μ−1) g(t) dt`, for functions valued in a real normed space.
  Mathlib's `Real.Gamma 0 = 0` and `0⁻¹ = 0` make `I^0 g = 0` the junk value; every theorem about
  `I^μ` assumes `μ > 0`, and the derivatives below never call `I^0`.
- **The Riemann–Liouville derivative** `riemannLiouvilleDeriv α f = D^m I^(m−α) f` uses
  `m = ⌊α⌋₊ + 1` for every `α ≥ 0`; Diethelm, Lemma 2.11, p. 27, shows that any integer `m > α`
  gives the same operator, and this choice keeps `m − α > 0` at integer orders. Derivatives are
  Mathlib's `iteratedDeriv`, two-sided at `x > 0`.
- **The Caputo derivative** `caputoDeriv α f` is the Riemann–Liouville derivative of `f` minus its
  Taylor polynomial of degree `⌈α⌉₊ − 1` at `0` (Diethelm, Definition 3.2, p. 50), with the Taylor
  coefficients `iteratedDerivWithin k f (Ici 0) 0`. Diethelm's Definition 3.1, p. 49,
  `I^(m−α) D^m f`, is the theorem of §3.1, not the definition: it needs `m` derivatives, while
  Definition 3.2 makes sense for every `f` and agrees with it on `C^m`.
- **The Mittag-Leffler function** `mittagLeffler α β z = ∑' k, z^k / Γ(αk + β)` has real `α`,
  complex `β` and complex `z`, with Mathlib's `Complex.Gamma`. At the poles `Complex.Gamma` is `0`
  and `z^k / 0 = 0`, which is the value `0` of `1/Γ`; with this reading every identity of Layer 4
  holds for all complex `β`, as in the sources. `E_α` is `mittagLeffler α 1`. For real arguments
  the value is real and Layer 6 states facts about its real part.
- **Laplace transforms** use Tau Ceti's predicate `TauCeti.HasLaplace`
  (`TauCeti/Analysis/LaplaceTransform/Basic.lean`; the predicate of
  [ArithmeticDirichletSeriesPartII][ads2] §0.1): `HasLaplace f s z` says that `t ↦ exp(−s t) f(t)`
  is integrable on `(0, ∞)` with integral `z`. A Laplace rule is stated as an implication between
  such predicates, with explicit half-planes. Complex powers
  `s^w` are Mathlib's principal `cpow`; for `Re s > 0` it satisfies `s^(a+b) = s^a s^b`.
- **Real and complex parameters.** Diethelm states Theorems 4.3 and 7.2 for real `λ` and
  Theorem 7.1 for real `s`; the statements here take complex `λ`, `β` and `s`, and the cited
  locators are for the real case where the README says so. The routes are termwise and do not
  use reality.
- **Complete monotonicity** is Tau Ceti's `TauCeti.IsCompletelyMonotone` on `[0, ∞)` (smooth on
  `[0, ∞)` with `(−1)^n f^(n) ≥ 0`), and Laplace representation is `TauCeti.RepresentsLaplace` for
  a finite measure on `ℝ≥0`.
- **Namespace.** Implementations live in the TauCeti namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.FractionalCalculusAndMittagLeffler`.

## Layer 1: Riemann–Liouville integrals

### 1.1 Integrability and the semigroup law

Let `μ, ν > 0` and let `f` be integrable on `(0, T]`.

- **Integrability and the `L¹` bound** (`integrableOn_fractionalIntegral`): for almost every
  `x ∈ (0, T]` the integral defining `I^μ f(x)` converges absolutely, `I^μ f` is integrable on
  `(0, T]`, and `∫₀^T |I^μ f| ≤ T^μ/Γ(μ + 1) ∫₀^T |f|` (Diethelm, Theorem 2.1, p. 13, with its
  proof, p. 14).
- **Semigroup law almost everywhere** (`fractionalIntegral_fractionalIntegral_ae`):
  `I^μ I^ν f = I^(μ+ν) f` almost everywhere on `(0, T]` (Diethelm, Theorem 2.2, p. 14;
  Gorenflo–Kilbas–Mainardi–Rogosin, (E.3.5), p. 335).
- **Semigroup law everywhere** (`fractionalIntegral_fractionalIntegral`): the same identity at
  every `x ∈ (0, T]` when `μ + ν ≥ 1` or `f` is continuous on `[0, T]` (Diethelm, Theorem 2.2,
  second statement, p. 14, proof p. 15).
- Target in prose: the commutativity `I^μ I^ν f = I^ν I^μ f` almost everywhere, from the semigroup
  law applied twice (Diethelm, Theorem 2.2, p. 14).

*Proof route.* Swap the integrals by Fubini–Tonelli on the triangle `0 < u < t < x` and evaluate
the inner integral `∫_u^x (x − t)^(μ−1) (t − u)^(ν−1) dt = B(μ, ν) (x − u)^(μ+ν−1)`, then
`B(μ, ν) = Γ(μ) Γ(ν) / Γ(μ + ν)` (`Complex.Gamma_mul_Gamma_eq_betaIntegral`). Tonelli applied to
`|f|` gives the absolute convergence of the first headline, and the same Tonelli step gives
`∫₀^T |I^μ f| ≤ ∫₀^T |f(u)| (T − u)^μ/Γ(μ + 1) du`, hence the `L¹` bound. Everywhere form: at a
fixed `x ∈ (0, T]`, Tonelli gives
`∫₀^x (x − t)^(μ−1) ∫₀^t (t − u)^(ν−1) |f(u)| du dt = B(μ, ν) ∫₀^x (x − u)^(μ+ν−1) |f(u)| du`,
which is at most `B(μ, ν) x^(μ+ν−1) ∫₀^T |f|` when `μ + ν ≥ 1`, and at most
`B(μ, ν) M x^(μ+ν)/(μ + ν)` when `|f| ≤ M` on `[0, T]` (for `f` continuous there); in either case
it is finite, so Fubini applies at that `x` and the identity holds there. No continuity of
`I^μ I^ν f` is used.

*Needs:* Mathlib Fubini–Tonelli and the Beta integral.

### 1.2 Continuity and the elementary bound

- **Continuity and bound** (`continuousOn_fractionalIntegral`): for `μ > 0` and `f` continuous on
  `[0, T]`, `I^μ f` is continuous on `[0, T]`, and `‖f‖ ≤ M` on `[0, T]` implies
  `‖I^μ f(x)‖ ≤ M x^μ / Γ(μ + 1)` on `[0, T]` (Diethelm, proof of Theorem 2.2, p. 15, for the
  continuity; the bound is the proof route below).

- Consumed, not restated: the power rule `I^μ t^β = Γ(β + 1)/Γ(β + μ + 1) x^(β+μ)` for `μ > 0`,
  `β > −1` and `x > 0` (Diethelm, Example 2.1, p. 20) is Tau Ceti's
  `TauCeti.fractionalIntegral_rpow`.

*Proof route.* Substitute `t = x u`: `I^μ f(x) = x^μ Γ(μ)⁻¹ ∫₀¹ (1 − u)^(μ−1) f(x u) du`, which is
continuous in `x` by dominated convergence with the integrable majorant `M (1 − u)^(μ−1)`; the
bound is the same majorant with `∫₀¹ (1 − u)^(μ−1) du = 1/μ` and `μ Γ(μ) = Γ(μ + 1)`.

*Needs:* Mathlib dominated convergence.

### 1.3 The Laplace rule

- **Laplace transform of `I^α f`** (`hasLaplace_fractionalIntegral`): for `α > 0`, `Re s > 0`
  and `HasLaplace f s F`, `HasLaplace (I^α f) s (s^(-α) F)` (Diethelm, Theorem 7.1, p. 134, for
  real `s`; Evangelista–Lenzi, (2.28), p. 63).
- Consumed, not restated: the complex power rule
  `∫₀^∞ t^(w−1) e^(−st) dt = Γ(w) s^(−w)`, absolutely convergent, for `Re w > 0` and `Re s > 0`,
  is Tau Ceti's `Complex.integral_cpow_mul_exp_neg_mul_Ioi_of_re_pos` with
  `Complex.integrableOn_cpow_mul_exp_neg_mul_Ioi` (Mathlib's principal `cpow`); the rule for
  derivatives, `HasLaplace f′ s (s F − f(0))` for `f` continuous at `0` from the right and
  differentiable on `(0, ∞)` with `HasLaplace f s F` and `t ↦ e^(−st) f′(t)` integrable on
  `(0, ∞)`, is Tau Ceti's `TauCeti.hasLaplace_deriv`.

*Proof route.* `I^α f` is the convolution on `(0, ∞)` of `f` with `g(t) = t^(α−1)/Γ(α)`, whose
Laplace transform is `s^(−α)` for `Re s > 0`. Tonelli applied to `e^(−t Re s) |f| * g` gives
the integrability, and Fubini on `0 < u < t` gives the value.

*Needs:* 1.1; Tau Ceti `Complex.integral_cpow_mul_exp_neg_mul_Ioi_of_re_pos`,
`TauCeti.HasLaplace`; Mathlib Fubini–Tonelli.

**Checks.**

- Negative control for the junk value: `fractionalIntegral 0 g = 0` for every `g`, because
  `Real.Gamma 0 = 0`; the identity `I^0 g = g` of the sources fails, which is why the headlines
  assume `μ > 0` and why the derivatives of Layer 2 use `m = ⌊α⌋₊ + 1`.
- `I^1 g(x) = ∫₀^x g`: at `g(t) = e^t cos 3t`, `x = 1.2`, both are `−0.8385001631…`.
- `I^μ 1 = x^μ / Γ(μ + 1)`, the bound of §1.2 with equality: at `μ = 0.3`, `x = 1.2` both are
  `1.1768851872…`; at `μ = 1/2`, `x = 1` the value is `2/√π = 1.1283791670…`.
- The semigroup law at `μ = 0.3`, `ν = 0.5`, `g(t) = e^t cos 3t`, `x = 1.2`: both sides are
  `−1.2237344772…`.
- The power rule `TauCeti.fractionalIntegral_rpow`,
  `I^μ t^β = Γ(β + 1)/Γ(β + μ + 1) x^(β+μ)`, at `μ = 0.3`, `β = −0.4`, `x = 1.2`: both sides are
  `1.3683771322…`.
- The Laplace rule at `α = 0.4`, `f = cos`, `s = 1.5 + 0.8i`: `𝓛[I^α cos](s)`, by quadrature of
  `e^(−st) I^α cos(t)` over `(0, ∞)` with `I^α cos` from the incomplete Gamma function, and
  `s^(−0.4) s/(s² + 1)` are both `0.3492381997… − 0.1684997980…i`.
- `HasLaplace (t ↦ e^(t/2)) s (1/(s − 1/2))` for `Re s > 1/2`: at `s = 1.5 + 0.8i` both are
  `0.6097560976… − 0.4878048780…i`.
- Negative control for the half-plane: for `f(t) = e^(2t)` and `s = 1.5 + 0.8i` the formula
  `1/(s − 2) = −0.5617977528… − 0.8988764045…i` is not a Laplace transform, since
  `|e^(−st) f(t)| = e^(t/2)` is not integrable on `(0, ∞)`; `HasLaplace f s z` is false for every
  `z`.

### Dependencies

Mathlib's Fubini–Tonelli, dominated convergence, the Beta and Gamma integrals; Tau Ceti's
`TauCeti.fractionalIntegral`, `TauCeti.HasLaplace` and the complex Gamma–Laplace integral.

## Layer 2: The Riemann–Liouville derivative

### 2.1 Definition and power rule

**Definition** (`riemannLiouvilleDeriv`): `riemannLiouvilleDeriv α f x = D^m I^(m−α) f(x)` with
`m = ⌊α⌋₊ + 1` (Diethelm, Definition 2.2, p. 27, and Lemma 2.11, p. 27).

- **Integer order** (`riemannLiouvilleDeriv_natCast`): for `f` continuous on `[0, ∞)`,
  `riemannLiouvilleDeriv n f x = iteratedDeriv n f x` for `x > 0`; when `f` is of class `C^n` on
  `(0, ∞)` the right side is the genuine `f^(n)(x)` (Diethelm, Definition 2.2 with `D^0 = I`, and
  Lemma 2.11 with `m = n + 1`, p. 27).
- **Power rule** (`riemannLiouvilleDeriv_rpow`): for `α ≥ 0`, `β > −1` and `x > 0`,
  `D^α t^β = Γ(β + 1)/Γ(β + 1 − α) x^(β−α)`, with `1/Γ = 0` at the poles (Diethelm, Example 2.4,
  p. 28; Gorenflo–Kilbas–Mainardi–Rogosin, (E.3.9), p. 335).

*Proof route.* Integer order: `I^1 f = ∫₀^x f` and the fundamental theorem of calculus give
`deriv (I^1 f) = f` on `(0, ∞)`, so at `x > 0` both sides are the `n`-th iterated derivative of the
same germ (`iteratedDeriv_succ'`); no smoothness of `f` is used. Power rule:
`TauCeti.fractionalIntegral_rpow` for `I^(m−α)` gives `Γ(β + 1)/Γ(β + 1 + m − α) x^(β+m−α)`, and `m`
derivatives multiply by the falling factorial `Γ(β + 1 + m − α)/Γ(β + 1 − α)`, which is `0` exactly
when `β + 1 − α` is a non-positive integer.

*Needs:* 1.1; Tau Ceti `TauCeti.fractionalIntegral_rpow`; Mathlib `iteratedDeriv_succ'`.

### 2.2 Inverse laws

- **Left inverse** (`riemannLiouvilleDeriv_fractionalIntegral`): for `α > 0` and `f` integrable
  on `(0, T]`, `D^α I^α f = f` almost everywhere on `(0, T]` (Diethelm, Theorem 2.14, p. 30;
  Gorenflo–Kilbas–Mainardi–Rogosin, (E.3.6), p. 335).
- **The correction term** (`fractionalIntegral_riemannLiouvilleDeriv`): for `0 < α < 1`, `f`
  real-valued and integrable on `(0, T]`, and `I^(1−α) f` equal on `(0, T]` to a function `g`
  absolutely continuous on `[0, T]`,
  `I^α D^α f = f − g(0) x^(α−1) / Γ(α)` almost everywhere on `(0, T]` (Diethelm, Theorem 2.23,
  p. 39).
- Target in prose: `I^α D^α f = f` almost everywhere when `f = I^α φ` for an integrable `φ`
  (Diethelm, Theorem 2.22, p. 39), the case `g(0) = 0` of the previous headline for `α < 1`.
- Target in prose: the composition `D^μ D^ν f = D^(μ+ν) f` for `μ, ν ≥ 0` and `f = I^(μ+ν) φ`
  with `φ` integrable (Diethelm, Theorem 2.13, p. 29).

*Proof route.* Left inverse: `I^(m−α) I^α f = I^m f` at every `x ∈ (0, T]` by the everywhere
semigroup law of §1.1 (`fractionalIntegral_fractionalIntegral`, with `(m − α) + α = m ≥ 1`);
`m` applications of the Lebesgue differentiation theorem
(`IntervalIntegrable.ae_hasDerivAt_integral`) give `D^m I^m f = f` almost everywhere.
Correction term: `g` is absolutely continuous with `g' = D^α f` almost everywhere, so
`g = g(0) + I^1 D^α f` (`AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`). Apply `I^α`
and use §1.1: `I^1 f = I^α I^(1−α) f = g(0) x^α / Γ(α + 1) + I^1 I^α D^α f` on `(0, T]`;
differentiating almost everywhere gives `f = g(0) x^(α−1) / Γ(α) + I^α D^α f`.

*Needs:* 1.1, 2.1; Mathlib's Lebesgue differentiation theorem and absolutely continuous
functions.

**Checks.**

- `riemannLiouvilleDeriv 0 f = f` on `(0, ∞)` for continuous `f`: at `f(t) = e^t cos 3t`,
  `x = 1.2` both are `−2.9773427936…`.
- `D^(1/2) 1 = x^(−1/2)/Γ(1/2)`: at `x = 1` the value `1/√π = 0.5641895835…`; at `x = 1.2` the
  value `0.5150322693…`.
- Negative control for the reciprocal Gamma at poles: `D^(1/2) t^(−1/2) = 0`, because
  `I^(1/2) t^(−1/2) = Γ(1/2)` is constant; the power rule gives `Γ(1/2) / Γ(0)`, which is `0` only
  with `1/Γ(0) = 0`. Reading `Γ(0)⁻¹` as a large number would give a nonzero value.
- `D^(3/2) t^(5/2) = Γ(7/2)/Γ(2) x = 3.3233509704… x`; at `x = 1.2` both are `3.9880211645…`.
- The left inverse at `α = 0.4`, `f(t) = e^t cos 3t`, `x = 1.2`: `D^α I^α f(x) = −2.9773427936…`.
- Negative control for the order of composition: `D^α` is not a semigroup. For `f(t) = t^(−1/2)`,
  `D^(1/2) D^(1/2) f = 0`, while `D^1 f = −(1/2) t^(−3/2)` (Diethelm, Example 2.6, p. 30); the
  hypothesis `f = I^(μ+ν) φ` of Theorem 2.13 fails for this `f`.

### Dependencies

Layer 1; Mathlib's `iteratedDeriv`, Lebesgue differentiation and absolutely continuous
functions.

## Layer 3: The Caputo derivative

### 3.1 Definition and the standard forms

**Definition** (`caputoDeriv`): `caputoDeriv α f = D^α [f − ∑_{k < ⌈α⌉₊} f^(k)(0) t^k / k!]`,
with one-sided derivatives within `[0, ∞)` at `0` (Diethelm, Definition 3.2, p. 50).

Let `m` be a natural number and `f` of class `C^m` on `[0, ∞)`.

- **Caputo's form** (`caputoDeriv_eq_fractionalIntegral`): for `m − 1 < α < m`,
  `D_*^α f(x) = I^(m−α) f^(m)(x)` at every `x > 0` (Diethelm, Theorem 3.1, p. 50, with
  Definition 3.1, p. 49; Gorenflo–Kilbas–Mainardi–Rogosin, (E.4.1), p. 336; Evangelista–Lenzi,
  (2.25), p. 61).
- **Relation to the Riemann–Liouville derivative** (`caputoDeriv_eq_riemannLiouvilleDeriv_sub`):
  for `α ≥ 0` and `m − 1 < α ≤ m`,
  `D_*^α f(x) = D^α f(x) − ∑_{k<m} f^(k)(0) x^(k−α) / Γ(k − α + 1)` at every `x > 0`
  (Diethelm, Lemma 3.4, p. 53; Gorenflo–Kilbas–Mainardi–Rogosin, (E.4.4), p. 336).
- **Power rule** (`caputoDeriv_rpow`): for `α > 0` and `β > ⌈α⌉₊ − 1`,
  `D_*^α t^β = Γ(β + 1)/Γ(β + 1 − α) x^(β−α)` at every `x > 0` (Diethelm, Example 3.1, p. 49).

*Proof route.* Caputo's form: Taylor's formula with integral remainder writes
`f − T_{m−1} f = I^m f^(m)` on `[0, ∞)`, so `D_*^α f = D^m I^(m−α) I^m f^(m)`; by §1.1 (everywhere
form, `f^(m)` continuous) this is `D^m I^m I^(m−α) f^(m) = I^(m−α) f^(m)`, since `I^(m−α) f^(m)` is
continuous by §1.2. Relation: linearity of `D^α` and the power rule of §2.1 on the monomials
`t^k`. Power rule: for `β > ⌈α⌉₊ − 1` the derivatives `(t^β)^(k)(0)` vanish for `k < ⌈α⌉₊`, so
the Taylor polynomial is `0` and §2.1 applies.

*Needs:* 1.1, 1.2, 2.1; Mathlib's Taylor formula with integral remainder
(`taylor_integral_remainder`).

### 3.2 Inverse laws

- **Left inverse** (`caputoDeriv_fractionalIntegral`): for `α > 0` and `f` continuous on `[0, ∞)`,
  `D_*^α I^α f(x) = f(x)` at every `x > 0` (Diethelm, Theorem 3.7, p. 53).
- **Right inverse up to the Taylor polynomial** (`fractionalIntegral_caputoDeriv`): for `α > 0`,
  `m − 1 < α ≤ m` and `f` of class `C^m` on `[0, ∞)`,
  `I^α D_*^α f(x) = f(x) − ∑_{k<m} f^(k)(0) x^k / k!` at every `x > 0` (Diethelm, Theorem 3.8,
  p. 54; Gorenflo–Kilbas–Mainardi–Rogosin, (E.4.12), p. 338).

*Proof route.* Left inverse: by §1.2, `I^α f = O(x^α)`, so `(I^α f)^(k)(0) = 0` for `k < ⌈α⌉₊`
(writing `I^α f = I^k I^(α−k) f`), the Taylor polynomial vanishes, and §2.2 gives `D^α I^α f = f`
at every `x > 0` because both sides are continuous. Right inverse: by §3.1,
`I^α D_*^α f = I^α I^(m−α) f^(m) = I^m f^(m) = f − T_{m−1} f` for `α < m`; the case `α = m` is
Taylor's formula.

*Needs:* 1.1, 1.2, 2.2, 3.1.

### 3.3 The Laplace rule

- **Laplace transform of the Caputo derivative** (`hasLaplace_caputoDeriv`): for `α > 0`,
  `m − 1 < α ≤ m`, `f` of class `C^m` on `[0, ∞)` with `e^(−σ t) f^(k)` integrable on `(0, ∞)`
  for `k ≤ m`, `Re s > max(0, σ)` and `HasLaplace f s F`,
  `𝓛[D_*^α f](s) = s^α F − ∑_{k<m} s^(α−1−k) f^(k)(0)` (Diethelm, Theorem 7.1, p. 134, for real
  `s`; Gorenflo–Kilbas–Mainardi–Rogosin, (E.4.13), p. 338; Evangelista–Lenzi, (2.37), p. 65).
- Target in prose: the Laplace rule for the Riemann–Liouville derivative of order `α ∈ (0, 1)`. Let
  `f` be real and integrable on each `(0, T]`, with `g = I^(1−α) f` absolutely continuous on each
  `[0, T]` and `|g′(t)| ≤ C e^(σt)` almost everywhere. Then for `Re s > max(0, σ)` the transform
  `𝓛f(s)` converges and `𝓛[D^α f](s) = s^α 𝓛f(s) − g(0+)` (Gorenflo–Kilbas–Mainardi–Rogosin,
  (E.4.11), p. 338, case `m = 1`). Route: by §2.2, `f = I^α g′ + g(0+) t^(α−1)/Γ(α)` almost
  everywhere, so §1.3 and the complex power rule give the convergence of `𝓛f(s)` and
  `𝓛g(s) = s^(α−1) 𝓛f(s)`. Then `TauCeti.hasLaplace_deriv_of_primitive` applied to
  `g = g(0+) + ∫₀^t g′` gives `𝓛[g′](s) = s 𝓛g(s) − g(0+)`, and `D^α f = g′` almost everywhere.

*Proof route.* By §3.1, `D_*^α f = I^(m−α) f^(m)`, so §1.3 gives `s^(α−m) 𝓛[f^(m)]`, and the
rule for derivatives `TauCeti.hasLaplace_deriv`, applied to `f^(k)` for `k < m`,
gives `s^m F − ∑ s^(m−1−k) f^(k)(0)`. Its hypotheses hold at each step with `E = ℂ`: `f^(k)` is
continuous on `[0, ∞)` and has derivative `f^(k+1)` on `(0, ∞)`, and for `Re s > σ` the bound
`|e^(−st) f^(j)(t)| ≤ e^(−σt) |f^(j)(t)|` makes `e^(−st) f^(j)` integrable for every `j ≤ m`.
For `α = m`, `D_*^m f = f^(m)` on `(0, ∞)` and the second step alone suffices.

*Needs:* 1.3, 3.1; 2.2 (for the prose target); Tau Ceti `TauCeti.hasLaplace_deriv`,
`TauCeti.hasLaplace_deriv_of_primitive` (for the prose target).

**Checks.**

- Negative control for the Taylor subtraction: `caputoDeriv (1/2) 1 = 0`, while
  `riemannLiouvilleDeriv (1/2) 1 = x^(−1/2)/Γ(1/2)`, `0.5150322693…` at `x = 1.2`; a definition
  without the subtraction would give the Riemann–Liouville value.
- `D_*^(1/2) t^(0.7) = Γ(1.7)/Γ(1.2) x^(0.2)`; at `x = 1` the value is `0.9896206338…`.
- Negative control for the condition `β > ⌈α⌉₊ − 1`: for `α = 3/2` and `β = 0`, `D_*^α 1 = 0`,
  while the power rule would give `Γ(1)/Γ(−1/2) x^(−3/2) = −x^(−3/2)/(2√π) ≠ 0`.
- Caputo's form against Definition 3.2 for `g(t) = cos t + t²` at `x = 1.2`, `α = 0.6`: both are
  `1.2117325417…` (quadrature to `10⁻⁶`).
- The same at `α = 1.4`: both are `1.6445940255…`.
- The relation of §3.1 at `α = 0.6` and `x = 1.2` gives the same value `1.2117325417…`.
- At integer order `caputoDeriv 1 f = f'` on `(0, ∞)` for `f ∈ C¹[0, ∞)`: `D^1 [f − f(0)] = f'`.
- The Laplace rule at `α = 1.6`, `f = cos`, `s = 1.5 + 0.8i`:
  `s^1.6 · s/(s² + 1) − s^0.6` and the quadrature of `e^(−st) D_*^1.6 cos(t)`, where
  `D_*^1.6 cos = −I^0.4 cos`, are both `−0.3492381997… + 0.1684997980…i`.

### Dependencies

Layers 1 and 2; Tau Ceti's `TauCeti.hasLaplace_deriv` and
`TauCeti.hasLaplace_deriv_of_primitive` (§3.3); Mathlib's Taylor formula and
`iteratedDerivWithin`.

## Layer 4: The Mittag-Leffler function

### 4.1 Definition, entireness and recurrences

**Definition** (`mittagLeffler`): `E_{α,β}(z) = ∑_{k≥0} z^k / Γ(αk + β)` (Gorenflo–Kilbas–
Mainardi–Rogosin, (4.1.1), p. 56; DLMF 10.46.3; Mathai–Haubold, (2.1.2), p. 80; Diethelm,
Definition 4.2, p. 67).

Let `α > 0`.

- **Entireness** (`differentiable_mittagLeffler`): for every complex `β` the series converges at
  every `z` with sum `E_{α,β}(z)`, and `E_{α,β}` is entire (Diethelm, Theorem 4.1, p. 68;
  Gorenflo–Kilbas–Mainardi–Rogosin, §4.1, p. 56).
- **First recurrence** (`mittagLeffler_eq_inv_gamma_add_mul`):
  `E_{α,β}(z) = 1/Γ(β) + z E_{α,α+β}(z)` (Gorenflo–Kilbas–Mainardi–Rogosin, (4.2.3), p. 57;
  Mathai–Haubold, (2.2.1), p. 82).
- **Second recurrence** (`mittagLeffler_eq_mul_add_mul_deriv`):
  `E_{α,β}(z) = β E_{α,β+1}(z) + α z E'_{α,β+1}(z)` (Gorenflo–Kilbas–Mainardi–Rogosin, (4.2.4),
  p. 57; Mathai–Haubold, (2.2.2), p. 82).
- **Derivative of the scaled function** (`hasDerivAt_rpow_mul_mittagLeffler`): for `t > 0`,
  `d/dt [t^(β−1) E_{α,β}(λ t^α)] = t^(β−2) E_{α,β−1}(λ t^α)` (Gorenflo–Kilbas–Mainardi–Rogosin,
  (4.3.1), p. 58, case `m = 1`; Mathai–Haubold, (2.2.3), p. 82).
- Target in prose: the sum over roots of unity
  `∑_{h<m} E_{α,β}(z e^(2πih/m)) = m E_{mα,β}(z^m)` for `m ≥ 1`, from
  `∑_h e^(2πihk/m) = m [m ∣ k]` (Gorenflo–Kilbas–Mainardi–Rogosin, (4.4.1), p. 60, where the
  index is misprinted as `α/m`; the printed (4.4.2) and (4.4.3), obtained from it by
  substitution, carry the reciprocal misprint, `E_{mα,β}` and `E_{(2m+1)α,β}` where `E_{α/m,β}`
  and `E_{α/(2m+1),β}` are meant).

*Proof route.* Entireness: `|Γ(w + n)| = |Γ(w)| ∏_{j<n} |w + j|` and Stirling's formula show
that `|1/Γ(αk + β)|^(1/k) → 0`, so the series has infinite radius of convergence, and a power
series with infinite radius is entire. Recurrences: reindex `k ↦ k + 1`, and use
`Γ(w + 1) = w Γ(w)` termwise (at a pole both sides of the term vanish). Derivative: differentiate
termwise `λ^k t^(αk+β−1)/Γ(αk + β)` and use `(αk + β − 1)/Γ(αk + β) = 1/Γ(αk + β − 1)`.

*Needs:* Mathlib's `Complex.Gamma`, `Complex.Gamma_neg_nat_eq_zero`, Stirling's formula and
termwise differentiation of power series.

### 4.2 Order and type

- **Upper bound** (`norm_mittagLeffler_le`): for `α > 0`, every `β` and `ε > 0` there is `C` with
  `‖E_{α,β}(z)‖ ≤ C exp((1 + ε) ‖z‖^(1/α))` for all `z` (Gorenflo–Kilbas–Mainardi–Rogosin,
  Proposition 3.1, p. 19, for `β = 1`, and §4.1, p. 56; Mathai–Haubold, §2.0, p. 79).
- **Lower bound** (`exists_norm_mittagLeffler_ge`): for every `ε > 0` and all large `r` some `z`
  with `‖z‖ = r` has `‖E_{α,β}(z)‖ ≥ exp((1 − ε) r^(1/α))` (same locators).

Together the two bounds say that `E_{α,β}` is an entire function of order `1/α` and type `1`.

*Proof route.* Both bounds come from the coefficients `a_k = 1/Γ(αk + β)` and Stirling's
formula, `log |a_k| = −αk log k + αk (1 − log α) + O(log k)`. Upper bound: estimate the maximum
term `‖a_k‖ r^k` by `exp((1 + ε/2) r^(1/α))` and sum a geometric tail. Lower bound: the Cauchy
estimate `M(r) ≥ |a_k| r^k`, with `k` the integer nearest `r^(1/α)/α`. No notion of the order of
an entire function exists in Mathlib, so the two bounds are stated directly.

*Needs:* 4.1; Mathlib's Stirling formula, `Real.convexOn_log_Gamma` and Cauchy's estimate.

### 4.3 Laplace transform and fractional integral

- **Laplace transform** (`hasLaplace_rpow_mul_mittagLeffler`): for `α > 0`, `Re β > 0` and
  `Re s > |λ|^(1/α)`, the Laplace transform of `t^(β−1) E_{α,β}(λ t^α)` is
  `s^(α−β) / (s^α − λ)` (Gorenflo–Kilbas–Mainardi–Rogosin, (4.10.1), p. 84, and (3.7.7), p. 41;
  Mathai–Haubold, (2.2.23), p. 86; Diethelm, Theorem 4.5, p. 72, for `β = 1`). The printed
  conditions of (4.10.1), `Re s > 0` and `|λ s^(−α)| < 1`, do not make the integral converge;
  `Re s > |λ|^(1/α)` does (see the Checks).
- **Riemann–Liouville integral** (`fractionalIntegral_rpow_mul_mittagLeffler`): for `μ, α > 0`,
  `Re β > 0` and `x > 0`,
  `I^μ[t^(β−1) E_{α,β}(λ t^α)](x) = x^(β+μ−1) E_{α,β+μ}(λ x^α)` (Gorenflo–Kilbas–Mainardi–Rogosin,
  (4.4.5), p. 61, and (4.10.8), p. 86).
- Target in prose: the Volterra identity `E_α(λ t^α) = 1 + λ I^α[E_α(λ s^α)](t)`
  (Gorenflo–Kilbas–Mainardi–Rogosin, Lemma 3.24, p. 49, and (3.7.44), p. 50), the case `β = 1`,
  `μ = α` of the previous headline combined with the first recurrence of §4.1.

*Proof route.* Termwise: the complex power rule
`Complex.integral_cpow_mul_exp_neg_mul_Ioi_of_re_pos`,
`∫₀^∞ e^(−st) t^(w−1) dt = Γ(w) s^(−w)` for `Re w > 0`, `Re s > 0`, summed against
`λ^k / Γ(αk + β)`, gives `∑ λ^k s^(−αk−β) = s^(α−β)/(s^α − λ)`, because `|λ| < |s|^α`. Summability
uses the same product bound for `|Γ(αk + β)|`. The fractional integral is termwise the
complex power rule `I^μ t^(w−1) = Γ(w)/Γ(w + μ) x^(w+μ−1)`, the Beta integral at complex `w`.

*Needs:* 1.1, 4.1; Tau Ceti `Complex.integral_cpow_mul_exp_neg_mul_Ioi_of_re_pos`; Mathlib's Beta
integral `Complex.Gamma_mul_Gamma_eq_betaIntegral`.

**Checks.**

- `E_{1,1}(z) = e^z`: at `z = 0.7 − 1.3i` both are `0.5386764903… − 1.9403679046…i`.
- `E_{1,2}(z) = (e^z − 1)/z`: at `z = 0.7 − 1.3i` both are `1.0089687244… − 0.8981550898…i`.
- `E_{2,1}(z²) = cosh z`: at `z = 0.7 − 1.3i` both are `0.3357562387… − 0.7309395352…i`.
- `E_{2,1}(−z²) = cos z`: at `z = 0.7 − 1.3i` both are `1.5074383508… + 1.0941280057…i`.
- `E_{2,2}(z²) = sinh z / z`: at `z = 0.7 − 1.3i` both are `0.7863766314… − 0.2673410694…i`.
- `E_{1/2}(x) = e^(x²) erfc(−x)` for real `x` (Gorenflo–Kilbas–Mainardi–Rogosin, (4.2.7), p. 58),
  against the real complementary error function: at `x = 0.8` both are `3.3038611693…`, and
  at `x = −1` both are `0.4275835761…`.
- Negative control for the reciprocal Gamma at poles: `E_{1,0}(z) = z e^z`, because the `k = 0`
  term is `z^0 / Γ(0) = 0`; reading `1/Γ(0)` as undefined or as `1` would add a constant.
- The recurrences at `α = 0.7`, `β = 1.3 + 0.4i`, `z = 0.7 − 1.3i` and the derivative formula
  at `λ = −0.8 + 0.5i`, `t = 0.9` agree to `10⁻¹⁰`.
- Negative control for the sum over roots of unity: at `α = 0.7`, `β = 1.3 + 0.4i`,
  `z = 0.7 − 1.3i`, `m = 3` the sum is `1.1428430814… + 1.4452224064…i`, equal to
  `3 E_{2.1,β}(z³)` (modulus `1.8424869370…`), while the printed `3 E_{0.2333…,β}(z³)` is
  `0.8294312171… + 0.1744132068…i` (modulus `0.8475707113…`).
- The Laplace transform at `α = 0.6`, `β = 0.8 + 0.3i`, `λ = −1.5 + 0.7i`, `s = 3 + i` (here
  `|λ|^(1/α) = 2.316… < 3`) agrees with quadrature to `10⁻⁸`; at `λ = 0` it is `s^(−β)`.
- Negative control for the half-plane: at `α = β = 1`, `λ = 1`, `s = 0.1 + 2i`, GKMR's printed
  conditions hold (`Re s > 0`, `|λ s^(−1)| = 0.4993761694… < 1`), but `e^(−st) e^t` has modulus
  `e^(0.9 t)` and is not integrable; the hypothesis `Re s > |λ|^(1/α) = 1` fails, as it must.
- Order and type at `(α, β) = (1/2, 1)`: `log |E_{α,β}(x)| / x^(1/α)` at `x = 10, 100, 1000` is
  `1.0069314…, 1.0000693…, 1.0000006…`, tending to `1` (`E_{1/2}(x) ≈ 2 e^(x²)`).
- Order and type at `(α, β) = (2, 1)`: the same ratio at `x = 10, 100, 1000` is
  `0.7813737…, 0.9306852…, 0.9780807…`, tending to `1` (`E_2(x) = cosh √x`).

### Dependencies

Layer 1; Tau Ceti's complex Gamma–Laplace integral; Mathlib's complex Gamma function, Stirling's
formula and power series.

## Layer 5: Fractional relaxation and the Abel–Volterra equation

### 5.1 The eigenfunction

- **Eigenfunction of the Caputo derivative** (`caputoDeriv_mittagLeffler`): for every `α > 0`
  and complex `λ`, `D_*^α [E_α(λ t^α)](x) = λ E_α(λ x^α)` at every `x > 0` (Diethelm,
  Theorem 4.3, p. 70, for real `λ`).

*Proof route.* The Taylor polynomial of `E_α(λ t^α)` of degree `⌈α⌉₊ − 1` is the constant `1`,
since every other term `t^(αk)` has `αk ≥ α > ⌈α⌉₊ − 1`. Apply the power rule of §2.1 termwise
to `∑_{k≥1} λ^k t^(αk)/Γ(αk + 1)`, which gives `∑_{k≥1} λ^k x^(αk−α)/Γ(αk − α + 1)`; the
exchange of `D^α` with the sum is justified by §4.3 (`I^(m−α)` of the series is again a series of
the same type, differentiable termwise).

*Needs:* 2.1, 3.1, 4.1, 4.3.

### 5.2 The Abel–Volterra equation

- **Hille–Tamarkin** (`abelVolterra_iff`): for `α > 0`, complex `λ` and `f` integrable on
  `(0, T]`, the function `u(t) = f(t) + λ ∫₀^t (t − τ)^(α−1) E_{α,α}(λ (t − τ)^α) f(τ) dτ` is
  integrable on `(0, T]`, and an integrable `v` satisfies `v = f + λ I^α v` almost everywhere on
  `(0, T]` exactly when `v = u` almost everywhere there (Gorenflo–Kilbas–Mainardi–Rogosin,
  Theorem 4.2, p. 63).

*Proof route.* The resolvent kernel is the Neumann series
`∑_{k≥1} λ^(k−1) (t − τ)^(αk−1)/Γ(αk) = (t − τ)^(α−1) E_{α,α}(λ (t − τ)^α)`, which converges in
`L¹(0, T)` by the `L¹` bound of §1.1. Existence: `u = ∑ λ^k I^(αk) f` by §1.1. Uniqueness: the
difference `w` of two integrable solutions satisfies `w = λ I^α w`, so
`w = λ^n I^(αn) w` for all `n`, and `‖I^(αn) w‖_{L¹} ≤ T^(αn)/Γ(αn + 1) ‖w‖_{L¹} → 0` by the
`L¹` bound of §1.1 with `μ = αn`.

*Needs:* 1.1, 4.1.

### 5.3 The relaxation equation

- **Solution formula** (`caputo_relaxation_iff`): for `0 < α < 1`, complex `λ` and `q` continuous
  on `[0, T]`, a function `u` is continuous on `[0, T]`, has `I^(1−α)(u − u(0))` differentiable on
  `(0, T)` and solves `D_*^α u = λ u + q` on `(0, T)` exactly when
  `u(x) = u(0) E_α(λ x^α) + ∫₀^x (x − t)^(α−1) E_{α,α}(λ (x − t)^α) q(t) dt` on `[0, T]`
  (Diethelm, Theorem 7.2, p. 135, for real `λ`, and the display preceding (7.4), p. 136, which
  is (7.4) by `E_{α,α} = α E'_α`, Gorenflo–Kilbas–Mainardi–Rogosin, Lemma 4.25, p. 86;
  Gorenflo–Kilbas–Mainardi–Rogosin, §8.1.1, pp. 202–204).

With `q = 0` and `λ = −1/τ`, `τ > 0`, the solution is the fractional relaxation
`u(x) = u(0) E_α(−x^α/τ)`.

- Target in prose: for `m − 1 < α < m` the initial value problem `D_*^α u = λ u + q` with
  `u^(k)(0) = c_k`, `k < m`, and `q` continuous on `[0, T]` has the unique solution
  `u(x) = ∑_{k<m} c_k x^k E_{α,k+1}(λ x^α) + ∫₀^x (x − t)^(α−1) E_{α,α}(λ (x − t)^α) q(t) dt`
  of class `C^(m−1)` on `[0, T]`
  (Diethelm, Theorem 7.2, p. 135, for real `λ`, with uniqueness from Theorem 6.5, p. 93).

*Proof route.* Forward: `g = I^(1−α)(u − u(0))` is continuous on `[0, T]` with `g(0) = 0` (§1.2)
and has the continuous derivative `λ u + q` on `(0, T)`, so `g = I^1(λ u + q)`; apply `I^α` and
differentiate to get `u − u(0) = I^α(λ u + q)` (Diethelm, Lemma 6.2, p. 86), and solve this
Volterra equation by §5.2 with the identity `E_α(λ x^α) = 1 + λ I^α[E_α(λ s^α)]` of §4.3.
Backward: the formula gives `u − u(0) = I^α(λ u + q)`, so `g = I^1(λ u + q)` is differentiable
with derivative `λ u + q`, which is `D_*^α u` for `0 < α < 1`.

*Needs:* 1.1, 1.2, 3.1, 4.3, 5.2.

**Checks.**

- `α = 1`: §5.1 is `(e^(λx))' = λ e^(λx)`, and the formula of §5.3 at the limit `α → 1` is the
  variation-of-constants formula `u(0) e^(λx) + ∫₀^x e^(λ(x−t)) q(t) dt` (Diethelm, p. 136).
- §5.1 at `α = 0.6` and `α = 1.5`, `λ = −0.7 + 0.3i`, `x = 1.2`: Definition 3.2 applied
  numerically to `E_α(λ t^α)` agrees with `λ E_α(λ x^α)` to `10⁻⁵`.
- The resolvent of §5.2 at `α = 0.35`, `λ = 1.3 + 0.2i`, `f = cos 2t`, `x = 1.2`: `u` satisfies
  `u = f + λ I^α u` to `10⁻⁶`.
- Negative control for the kernel: at `α = 1/2`, `λ = 1`, `f = 1` the solution of §5.2 is
  `E_{1/2}(t^(1/2)) = e^t erfc(−√t)`, `1.9523604891…` at `t = 1/4`, and the resolvent with
  `E_{α,α}` reproduces it; the same formula with `E_{α,1}` in place of `E_{α,α}` gives
  `2.3972319270…`.
- The identity `E_α(λ t^α) = 1 + λ I^α[E_α(λ s^α)]` at `α = 0.6`, `λ = −0.7 + 0.3i`, `x = 1.2`
  holds to `10⁻¹⁰`.

### Dependencies

Layers 1–4.

## Layer 6: Complete monotonicity

### 6.1 Pollard's theorem

- **Complete monotonicity of `E_α(−x)`** (`isCompletelyMonotone_mittagLeffler_neg`): for
  `0 < α ≤ 1`, `x ↦ E_α(−x)` is completely monotone on `[0, ∞)`, and it is the Laplace transform
  of a probability measure on `[0, ∞)` whose `k`-th moment is `k!/Γ(αk + 1)`
  (Gorenflo–Kilbas–Mainardi–Rogosin, Proposition 3.23, p. 47, and (3.7.31)–(3.7.36),
  pp. 47–48; Schilling–Song–Vondraček, Theorem 1.4, p. 3, and Theorem 3.6, p. 19, for the
  Bernstein–Widder background).
- Target in prose: for `0 < α ≤ 1` and `λ > 0`, `t ↦ E_α(−λ t^α)` is continuous and completely
  monotone on `(0, ∞)` (`TauCeti.IsContinuousCompletelyMonotoneOnIoi`), with value `1` at `0`;
  in particular `0 < E_α(−x) ≤ 1` for `x ≥ 0`. Route: by the headline and
  `TauCeti.RepresentsLaplace.isContinuousCompletelyMonotoneOnIoi`, `x ↦ E_α(−x)` is continuous
  completely monotone on `(0, ∞)`; compose with the Bernstein function `t ↦ λ t^α`
  (`TauCeti.isBernsteinFunction_rpow` scaled by `λ`) by
  `TauCeti.IsContinuousCompletelyMonotoneOnIoi.comp_isBernsteinFunction`. Positivity: a Laplace
  transform of a nonzero measure is positive.
- Target in prose (the mixture tool of complete monotonicity on `[0, ∞)`): if
  `f(x) = ∫ g_u(x) dρ(u)` for a finite measure `ρ` and each `g_u` is completely monotone on
  `[0, ∞)`, with every derivative `g_u^(n)` dominated on `[0, ∞)` by an integrable function of
  `u`, then `f` is completely monotone on `[0, ∞)`, by differentiation under the integral sign.
  The two other tools the routes use are Tau Ceti's: the negative derivative within `[0, ∞)` of a
  `TauCeti.IsCompletelyMonotone` function is `TauCeti.IsCompletelyMonotone`
  (`TauCeti.IsCompletelyMonotone.neg_derivWithin`), and the Laplace transform
  `x ↦ ∫ e^(−xp) dν(p)` of a measure `ν` on `ℝ≥0` whose moments `∫ p^n dν` are all finite is
  `TauCeti.IsCompletelyMonotone`, smooth up to `0`
  (`TauCeti.isCompletelyMonotone_laplaceTransform_of_moments`).

*Proof route.* Pollard's argument. For `0 < α < 1`, `t ↦ exp(−t^α)` is continuous and completely
monotone on `(0, ∞)` (`TauCeti.isContinuousCompletelyMonotoneOnIoi_exp_neg_mul_rpow`), so by
Bernstein–Widder (`TauCeti.hausdorff_bernstein_widder_existsUnique`) it is the Laplace transform
of a probability measure `σ_α`, the one-sided stable law. From
`s^(−q) = Γ(q)⁻¹ ∫₀^∞ u^(q−1) e^(−us) du` and Tonelli, `∫ s^(−q) dσ_α = Γ(q/α + 1)/Γ(q + 1)`;
at `q = αk` this is `k!/Γ(αk + 1)`. Let `ν` be the image of `σ_α` under `s ↦ s^(−α)`. Its moments
are `k!/Γ(αk + 1)`, so `∫ e^(xp) dν(p) = E_α(x) < ∞` for `x ≥ 0` by monotone convergence, and
dominated convergence gives `∫ e^(−xp) dν(p) = ∑ (−x)^k/Γ(αk + 1) = E_α(−x)`.
`TauCeti.isCompletelyMonotone_laplaceTransform_of_moments` gives complete monotonicity on
`[0, ∞)`. For `α = 1`, `ν = δ₁`. The moments `k!/Γ(αk + 1)` come from
this route; Gorenflo–Kilbas–Mainardi–Rogosin state the complete monotonicity and the density,
not the moments.

*Needs:* 4.1; Tau Ceti's `TauCeti.isCompletelyMonotone_laplaceTransform_of_moments`, Bernstein
functions, composition theorem and Bernstein–Widder; Mathlib's dominated and monotone
convergence.

### 6.2 Two parameters

- **Complete monotonicity of `E_{α,β}(−x)`** (`isCompletelyMonotone_mittagLeffler_neg_of_le`): for
  `0 < α ≤ 1` and `β ≥ α`, `x ↦ E_{α,β}(−x)` is completely monotone on `[0, ∞)`
  (Gorenflo–Kilbas–Mainardi–Rogosin, §4.10.2, pp. 85–86, and Lemma 4.26, p. 86).

*Proof route.* For `β = α`: `E_{α,α}(−x) = −α d/dx E_α(−x)` by the second recurrence of §4.1, and
the negative derivative of a completely monotone function is completely monotone
(`TauCeti.IsCompletelyMonotone.neg_derivWithin`; on `(0, ∞)` the derivative within `[0, ∞)` is
the derivative). For `β > α`:
`E_{α,β}(−x) = Γ(β − α)⁻¹ ∫₀¹ (1 − u)^(β−α−1) u^(α−1) E_{α,α}(−x u^α) du`
(Gorenflo–Kilbas–Mainardi–Rogosin, Lemma 4.26, p. 86, which is §4.3 at `λ = −x`, `t = 1`), a
mixture with nonnegative weights of completely monotone functions of `x` (the mixture tool of
§6.1). The
domination: `E_{α,α}(−y) = α ∫ p e^(−yp) dν(p)` with `ν` from §6.1, so for `u ∈ (0, 1]` and
`x ≥ 0`, `|d^n/dx^n E_{α,α}(−x u^α)| ≤ α ∫ p^(n+1) dν = α (n + 1)!/Γ(α(n + 1) + 1)`.

*Needs:* 4.1, 4.3, 6.1 (headline and the mixture tool); Tau Ceti's
`TauCeti.IsCompletelyMonotone.neg_derivWithin`.

### 6.3 The spectral density

- **Spectral representation** (`mittagLeffler_neg_rpow_eq_integral`): for `0 < α < 1` and `t > 0`,
  `E_α(−t^α) = ∫₀^∞ e^(−rt) K_α(r) dr` with the density
  `K_α(r) = r^(α−1) sin(απ) / (π (r^(2α) + 2 r^α cos(απ) + 1))`
  (Gorenflo–Kilbas–Mainardi–Rogosin, (8.1.23)–(8.1.24), p. 206, case `k = 0`, and (8.1.21),
  p. 205).
- Target in prose: the Laplace transform `s^(α−1)/(s^α + 1)` of `E_α(−t^α)` on the whole
  half-plane `Re s > 0` for `0 < α ≤ 1` (Diethelm, Theorem 4.5, p. 72, for the formula; the
  half-plane is this route's). Route: `E_α(−t^α)` lies in
  `(0, 1]` by §6.1, so both sides are analytic on `Re s > 0`, and they agree on `Re s > 1` by §4.3.
- Target in prose: the Stieltjes form of the density, `∫₀^∞ K_α(r)/(s + r) dr = s^(α−1)/(s^α + 1)`
  for `0 < α < 1` and `s > 0`. Route: `G(z) = z^(α−1)/(z^α + 1)` is
  holomorphic on the slit plane `ℂ \ (−∞, 0]`, which is star-convex about `1`, is `O(|z|^(−1))`
  at `∞` and `O(|z|^(α−1))` at `0`; apply the residue theorem to `G(z)/(z − s)`, whose only pole
  in the slit plane is `s`, with residue `G(s)`, on the contour formed by two circles of radii
  `ε < s < R` and two rays at angles `±(π − δ)`, which is null-homologous in the slit plane and
  winds once around `s`; let `δ → 0`, `ε → 0`, `R → ∞`, and the two rays give
  `∫₀^∞ (−π⁻¹ Im G(r e^(iπ)))/(s + r) dr` with `−π⁻¹ Im G(r e^(iπ)) = K_α(r)`.

*Proof route.* By §4.3 the Laplace transform of `E_α(−t^α)` is `s^(α−1)/(s^α + 1)`. Deform the
Bromwich inversion contour to the Hankel path around the negative real axis: the integrand has
no poles off the axis for `0 < α < 1` (the zeros of `s^α + 1` lie at `|arg s| = π/α > π`), and the
jump across the cut gives `K_α(r) = −π⁻¹ Im [s^(α−1)/(s^α + 1)]_{s = r e^(iπ)}`. Alternatively,
verify the Laplace transform of the right-hand side, `∫₀^∞ K_α(r)/(s + r) dr = s^(α−1)/(s^α + 1)`
for `s > 0` (the Stieltjes form above, by Tonelli), and use uniqueness of the Laplace transform:
the finite measures `e^(−2t) E_α(−t^α) dt` and `e^(−2t) (∫₀^∞ e^(−rt) K_α(r) dr) dt` on `ℝ≥0` have
the same Laplace transform at every `n ∈ ℕ` (both are the value at `s = n + 2` of the formula of
§4.3), so they are equal (`TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq`), and the
two continuous densities agree at every `t > 0`.

*Needs:* 4.3, 6.1 (for the prose target); Tau Ceti's
`TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq`,
`TauCeti.Contour.classicalResidueTheorem_nullHomologous` and
`AbsolutelyContinuousOnInterval.isNullHomologous_of_starConvex`; Mathlib's Tonelli theorem.

**Checks.**

- `α = 1`: `E_1(−x) = e^(−x)`, completely monotone, with measure `δ₁` and moments `1 = k!/Γ(k+1)`.
- `α = 1/2`: `E_{1/2}(−x) = e^(x²) erfc(x)`, `0.4275835761…` at `x = 1`.
- `α = 1/2`: the measure `ν` has moments `1, 2/√π = 1.1283791670…, 2, 4.5135166683…` for
  `k = 0, 1, 2, 3`, equal to `k!/Γ(k/2 + 1)`.
- `α = 1/2`: Pollard's representation through the stable law of index `1/2` and the series both
  give `E_{1/2}(−1.3) = 0.3576426690…`.
- Signs of `(−1)^n d^n/dx^n E_α(−x)`, `n ≤ 8`, are positive for `α = 0.3, 0.7, 1` at
  `x = 0, 0.5, 3`.
- At `x = 10` and `α = 0.3` (`27791` series terms at `1300` digits), `(−1)^n d^n/dx^n E_α(−x)` for
  `n = 0, 1, 2` is `0.0726497…, 0.0068392…, 0.0012855…`, and positive up to `n = 6`.
- Signs of `(−1)^n d^n/dx^n E_{α,β}(−x)`, `n ≤ 8`, are positive for
  `(α, β) = (0.6, 0.6), (0.6, 0.9), (0.6, 2), (1, 1.5)`.
- Negative control for `α ≤ 1`: `E_2(−π²) = cos π = −1 < 0`, so `E_2(−x)` is not completely
  monotone.
- Negative control for `β ≥ α`: `E_{1,1/2}(−2) = −0.1579596269…` is negative.
- Negative control for `β ≥ α`: `E_{0.6,0.3}(−1) = −0.0255459815…` is negative.
- The spectral density is positive: `sin(απ) > 0` for `0 < α < 1`, and the denominator is
  `|r^α e^(iπα) + 1|² > 0`.
- The spectral density is normalised: `∫₀^∞ K_α = 1` at `α = 0.3, 0.4, 0.5, 0.8`, matching
  `E_α(0) = 1`.
- §6.3 at `α = 0.3`, `t = 1`: both sides are `0.4565944083…`.
- The Stieltjes form of §6.3: at `α = 0.5`, `s = 2` both sides are `0.2928932188…`
  (`= 1 − 1/√2`); at `α = 0.8`, `s = 1.5` both are `0.3869262613…`; at `α = 0.3`, `s = 0.7` both
  are `0.6761069621…`.
- §6.3 at `α = 0.5`, `t = 1`: both sides are `E_{1/2}(−1) = 0.4275835761…`.
- The Laplace transform of `E_{1/2}(−t^(1/2)) = e^t erfc(√t)` at `s = 1` is
  `∫₀^∞ erfc(√t) dt = 1/2 = s^(−1/2)/(s^(1/2) + 1)`, a point covered by the prose target of §6.3
  and not by §4.3 (which needs `Re s > 1`).

### Dependencies

Layer 4 (and, through §4.3, §1.1); Tau Ceti's completely monotone functions, Bernstein functions,
Bernstein–Widder theorem and residue theorem.

## Downstream consumers

- Anomalous diffusion and continuous-time random walks (Evangelista–Lenzi, §3.2 and Chapter 4)
  use the Caputo Laplace rule of §3.3 and the Mittag-Leffler relaxation of §5.3.
- Renewal theory with heavy-tailed waiting times uses `E_α(−λ t^α)` as the survival function of
  the Mittag-Leffler distribution; its complete monotonicity (§6.1) makes it a mixture of
  exponentials.
- Abel's integral equation and the weakly singular Volterra equations of
  [SecondKindIntegralEquations](../SecondKindIntegralEquations/README.md) §6.2 have the resolvent
  of §5.2 as their constant-coefficient case.
- FractionalIntegralsAndAbelIntegralEquations extends Layers 1–2 to complex orders and arbitrary
  base points under its own names, and cites §§1.1, 1.2, 2.1 and 2.2 here for the case of real
  order and base point `0`.

## Scope and ownership

The roadmap is complete when every target above is a theorem of the TauCeti namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement
in `Suggested.lean` is proved.

Owned here:

- the Riemann–Liouville derivative `riemannLiouvilleDeriv`, the Caputo derivative `caputoDeriv`
  and the Mittag-Leffler function `mittagLeffler`;
- the integrability, semigroup, continuity and Laplace theorems for the Riemann–Liouville
  integral (Layer 1);
- the calculus of the two derivatives (Layers 2 and 3), the function theory of `E_{α,β}`
  (Layer 4), the linear equations (Layer 5) and complete monotonicity (Layer 6).

**Not owned here.**

- Formalized in Tau Ceti and consumed: the Riemann–Liouville integral `TauCeti.fractionalIntegral`
  with its power rule, the Laplace-transform predicate `TauCeti.HasLaplace` with the transform of
  a derivative, the complex Gamma–Laplace integral, completely monotone functions with their
  closure under negative derivatives, the complete monotonicity of Laplace transforms of measures
  with finite moments and the uniqueness of Laplace transforms of finite measures, Bernstein
  functions, the Bernstein–Widder theorem, and the residue theorem (see *Exact supplier
  contracts*). This roadmap owns only the Laplace rules of `I^α` (§1.3), of the Caputo derivative
  (§3.3) and of `t^(β−1) E_{α,β}(λ t^α)` (§4.3).
- Tau Ceti's Weyl fractional integral `TauCeti.weylFractionalIntegral`,
  `W^a g(c) = Γ(a)⁻¹ ∫_c^∞ (w − c)^(a−1) g(w) dw`, is taken from `+∞`, with its semigroup law and
  inversion for continuous data vanishing to the right of a point; it is a different operator from
  `I^μ`, whose base point is `0`, and none of its results is restated here.
- [ArithmeticDirichletSeriesPartII][ads2] §§0.1–0.1a and [AnalyticNumberTheoryPartII][ant2] §4.5c
  specify the Laplace-transform predicate, the transform of a derivative and the complex
  Gamma–Laplace integral; this roadmap takes them from Tau Ceti.
- [AsymptoticExpansions](../AsymptoticExpansions/README.md) §9.3 owns the asymptotic expansions of
  `I^μ f(x)` as `x → ∞` (DLMF 2.6.33–2.6.47).
- [HardyHilbertAndCarlemanInequalities](../HardyHilbertAndCarlemanInequalities/README.md) §2.2
  owns Hardy's inequality for `x^(−r) I^r f` in `L^p(0, ∞)` with its best constant.
- [SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) defers DLMF §10.46 with no planned
  owner. This roadmap owns only the Mittag-Leffler function 10.46.3 of that section; the
  generalized and incomplete Bessel functions there stay unowned.
- [DispersiveHarmonicAnalysis](../DispersiveHarmonicAnalysis/README.md) Layer 1 owns the Fourier
  multipliers `|∇|^s` on `ℝ^n`, a different fractional derivative.
- [InfinitelyDivisibleLawsAndTriangularArrays][idl] §7.2 owns stable laws as limit
  distributions; §6.1 here uses only the one-sided stable measure obtained from
  Bernstein–Widder.
- [SpecialFunctionsEiLiErfIncompleteGamma](../SpecialFunctionsEiLiErfIncompleteGamma/README.md)
  owns the complex `erfc` and the Faddeeva function; `E_{1/2}(z) = e^(z²) erfc(−z)` for complex
  `z` is not a target of either roadmap.
- [SecondKindIntegralEquations](../SecondKindIntegralEquations/README.md) §6.2 owns the general
  theory of weakly singular Volterra equations with continuous data. §5.2 here owns only the
  explicit resolvent of the constant-coefficient kernel `λ (t − τ)^(α−1)/Γ(α)` with `L¹` data;
  unique solvability for continuous data, which both give in the overlap, is stated there in
  general and here only as a consequence of the resolvent.

## Exact supplier contracts

### From Mathlib

- `Complex.Gamma_mul_Gamma_eq_betaIntegral` (`Mathlib/Analysis/SpecialFunctions/Gamma/Beta.lean`):
  `Γ(s) Γ(t) = Γ(s + t) B(s, t)` for `Re s, Re t > 0`. Used in §§1.1, 1.2, 4.3.
- `Complex.Gamma_neg_nat_eq_zero` (`Mathlib/Analysis/SpecialFunctions/Gamma/Basic.lean`): the value
  `0` at the poles. Used in §§2.1, 4.1.
- `Real.convexOn_log_Gamma` (`Mathlib/Analysis/SpecialFunctions/Gamma/BohrMollerup.lean`) and
  `Stirling.factorial_isEquivalent_stirling` (`Mathlib/Analysis/SpecialFunctions/Stirling.lean`):
  growth of `Γ`. Used in §§4.1, 4.2.
- `IntervalIntegrable.ae_hasDerivAt_integral`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/LebesgueDifferentiationThm.lean`): Lebesgue
  differentiation. Used in §2.2.
- `AbsolutelyContinuousOnInterval.integral_deriv_eq_sub`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/AbsolutelyContinuousFun.lean`): the
  fundamental theorem of calculus for absolutely continuous functions. Used in §2.2.
- `iteratedDeriv_succ'` (`Mathlib/Analysis/Calculus/IteratedDeriv/Defs.lean`):
  `iteratedDeriv (n + 1) f = iteratedDeriv n (deriv f)`. Used in §2.1.
- `taylor_integral_remainder` (`Mathlib/Analysis/Calculus/Taylor.lean`): Taylor's formula with
  integral remainder. Used in §3.1.

### From Tau Ceti

- `TauCeti.fractionalIntegral` and `TauCeti.fractionalIntegral_rpow`
  (`TauCeti/Analysis/MellinTransform/FractionalIntegral.lean`, imported by `Suggested.lean`): the
  Riemann–Liouville integral `I^μ g(x) = Γ(μ)⁻¹ ∫₀^x (x − t)^(μ−1) g(t) dt` and its power rule
  `I^μ t^β = Γ(β + 1)/Γ(β + μ + 1) x^(β+μ)` for `μ > 0`, `β > −1`, `x > 0`. Used throughout; the
  power rule in §2.1.
- `TauCeti.HasLaplace` and `TauCeti.hasLaplace_deriv`
  (`TauCeti/Analysis/LaplaceTransform/Basic.lean`, imported): for `f : ℝ → E` with
  `NormedSpace ℝ E` and `SMul ℂ E`, `s : ℂ`, `z : E` and a measure `μ` with default
  `volume.restrict (Ioi 0)`, `HasLaplace f s z μ` is the conjunction of the integrability of
  `t ↦ exp(−s t) • f t` with respect to `μ` and `∫ exp(−s t) • f t ∂μ = z`; and, for a complex
  Banach space `E` and every complex `s`, if `f` is continuous at `0` from the right, has
  derivative `f′(t)` at every `t > 0`, `HasLaplace f s z` holds and `t ↦ e^(−st) • f′(t)` is
  integrable on `(0, ∞)`, then `HasLaplace f′ s (s • z − f(0))`. Used in §§1.3, 3.3, 4.3; the
  derivative rule in §3.3 with `E = ℂ`.
- `TauCeti.hasLaplace_deriv_of_primitive` (same file): if `f(t) = f(0) + ∫₀^t g` for every
  `t ≥ 0`, `HasLaplace f s z` holds and `t ↦ e^(−st) • g(t)` is integrable on `(0, ∞)`, then
  `HasLaplace g s (s • z − f(0))`, with no condition on `Re s`. Used in the prose target of §3.3.
- `Complex.integral_cpow_mul_exp_neg_mul_Ioi_of_re_pos` and
  `Complex.integrableOn_cpow_mul_exp_neg_mul_Ioi`
  (`TauCeti/Analysis/SpecialFunctions/Gamma/IntegralComplexRate.lean`): for `Re w > 0` and
  `Re s > 0`, `t ↦ t^(w−1) e^(−st)` is integrable on `(0, ∞)` with integral `Γ(w) s^(−w)`. Used
  in §1.3 for the kernel `t^(α−1)/Γ(α)` and termwise in §4.3.
- `TauCeti.IsCompletelyMonotone`, `TauCeti.IsCompletelyMonotoneOnIoi`,
  `TauCeti.IsContinuousCompletelyMonotoneOnIoi`
  (`TauCeti/Analysis/CompletelyMonotone/Basic.lean`, imported by `Suggested.lean`): complete
  monotonicity on `[0, ∞)` and on `(0, ∞)`. Used in Layer 6.
- `TauCeti.RepresentsLaplace` and `TauCeti.hausdorff_bernstein_widder_existsUnique`
  (`TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean`, imported, and
  `TauCeti/Analysis/CompletelyMonotone/Bernstein/HausdorffBernsteinWidder.lean`): a
  function continuous on `[0, ∞)` is completely monotone on `(0, ∞)` if and only if it is the
  Laplace transform of a finite measure on `ℝ≥0`, which is then unique. Used in §6.1.
- `TauCeti.isCompletelyMonotone_laplaceTransform_of_moments` and
  `TauCeti.Measure.ext_of_forall_laplaceTransform_natCast_eq`
  (`TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean`, imported): the Laplace
  transform of a measure on `ℝ≥0` with all moments finite is `TauCeti.IsCompletelyMonotone`, and
  two finite measures on `ℝ≥0` whose Laplace transforms agree at every natural number are equal.
  Used in §§6.1 and 6.3.
- `TauCeti.IsCompletelyMonotone.neg_derivWithin`
  (`TauCeti/Analysis/CompletelyMonotone/Closure.lean`): the negative derivative within
  `[0, ∞)` of a completely monotone function is completely monotone. Used in §6.2.
- `TauCeti.Contour.classicalResidueTheorem_nullHomologous`
  (`TauCeti/Analysis/Contour/Residue/Cycle.lean`) and
  `AbsolutelyContinuousOnInterval.isNullHomologous_of_starConvex`
  (`TauCeti/Analysis/Contour/Winding/AbsolutelyContinuous/StarConvex.lean`): the residue theorem
  for a closed absolutely continuous curve null-homologous in an open set, and null-homology of
  closed absolutely continuous curves in star-convex sets. Used in §6.3.
- `TauCeti.isBernsteinFunction_rpow`, `TauCeti.IsCompletelyMonotoneOnIoi.comp_isBernsteinFunction`
  and `TauCeti.isContinuousCompletelyMonotoneOnIoi_exp_neg_mul_rpow`
  (`TauCeti/Analysis/CompletelyMonotone/Bernstein/Power.lean` and `Composition.lean`):
  `t^s` is a Bernstein function for `0 ≤ s ≤ 1`, a completely monotone function of a positive
  Bernstein function is completely monotone, and `exp(−x t^s)` is continuous completely monotone
  on `(0, ∞)`. Used in §6.1.
- `TauCeti.RepresentsLaplace.isContinuousCompletelyMonotoneOnIoi` and
  `TauCeti.IsContinuousCompletelyMonotoneOnIoi.comp_isBernsteinFunction`
  (`TauCeti/Analysis/CompletelyMonotone/Laplace/Representation.lean`, imported, and
  `Composition.lean`): a Laplace transform of a finite measure is continuous completely monotone on
  `(0, ∞)`, and composition with a Bernstein function preserves this. Used in §6.1.

The other roadmaps named in *Scope and ownership* bound this one; nothing is consumed from them.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

- **Asymptotics of `E_{α,β}`**: the expansions in sectors as `|z| → ∞`
  (Gorenflo–Kilbas–Mainardi–Rogosin, Theorem 4.3, p. 64, and §4.4), the distribution of zeros, and
  the Stokes phenomenon at `α = 2`.
- **Nonlinear and multi-term fractional equations**: existence, uniqueness, stability and
  smoothness for `D_*^α y = f(x, y)` and for multi-term equations (Diethelm, Chapters 5–8).
- **Mittag-Leffler functions with three parameters** (Prabhakar's `E^γ_{α,β}`) and multi-index
  Mittag-Leffler functions (Gorenflo–Kilbas–Mainardi–Rogosin, Chapters 5 and 6).
- **Fractional diffusion equations** in space and time and their fundamental solutions
  (Evangelista–Lenzi, Chapters 4 and 5).

## Prior formalization

- **[lean-CKMA](https://github.com/bjbraams/lean-CKMA)** (the author's project, Apache 2.0,
  commit f2c08ab; design ideas and provenance):
  `CKMA/Analysis/IntegralEquation/FractionalIntegral.lean` proves the semigroup law almost
  everywhere for real integrable densities and the range and inversion of Abel's operator;
  `CKMA/Analysis/SpecialFunctions/BesselAiryMittagLeffler.lean` defines the Mittag-Leffler
  function with the same series and proves its summability, entireness and `E_{1,1} = exp`. They
  are the starting point for §§1.1 and 4.1. Coverage of the entries 49.74–49.78 of its synopsis
  (fractional calculus and Mittag-Leffler functions): 49.74 (Layer 1), 49.75 (Layers 2 and 3),
  49.76 (Layer 4 and §5.1), 49.77 (§§5.2–5.3), 49.78 (Layer 6).

## References

- K. Diethelm, *The Analysis of Fractional Differential Equations*, Lecture Notes in Mathematics
  2004, Springer, Berlin, 2010. Used: Theorem 2.1, p. 13, proof p. 14; Theorem 2.2, p. 14, proof
  p. 15; Definition 2.2 and Lemma 2.11, p. 27; Example 2.4, p. 28; Theorem 2.13,
  p. 29; Theorem 2.14 and Example 2.6, p. 30; Theorems 2.22 and 2.23, p. 39; Definition 3.1 and
  Example 3.1, p. 49; Definition 3.2 and Theorem 3.1, p. 50; Lemma 3.4 and Theorem 3.7, p. 53;
  Theorem 3.8, p. 54; Definition 4.2, p. 67; Theorem 4.1, p. 68; Theorem 4.3, p. 70; Theorem 4.5,
  p. 72; Lemma 6.2, p. 86; Theorem 6.5, p. 93; Theorem 7.1, p. 134; Theorem 7.2 and Remark 7.1,
  p. 135; the display preceding (7.4), p. 136.
- R. Gorenflo, A. A. Kilbas, F. Mainardi and S. V. Rogosin, *Mittag-Leffler Functions, Related
  Topics and Applications*, Springer Monographs in Mathematics, Springer, Berlin, 2014. Used:
  Proposition 3.1, p. 19; (3.7.7), p. 41; §3.7.2, p. 47; Proposition 3.23 and
  (3.7.31)–(3.7.36), pp. 47–48; Lemma 3.24, p. 49; (3.7.44), p. 50; (4.1.1), p. 56; (4.2.3) and
  (4.2.4), p. 57; (4.2.7) and (4.3.1), p. 58; (4.4.1)–(4.4.3), p. 60; (4.4.5), p. 61; Theorem 4.2,
  p. 63; Theorem 4.3, p. 64; (4.10.1), p. 84; §4.10.2, pp. 85–86; Lemmas 4.25 and 4.26 and
  (4.10.8), p. 86; §8.1.1, pp. 202–204; (8.1.21), p. 205; (8.1.23)–(8.1.24), p. 206; (E.3.5),
  (E.3.6) and (E.3.9), p. 335; (E.4.1) and (E.4.4), p. 336; (E.4.11)–(E.4.13), p. 338.
- A. M. Mathai and H. J. Haubold, *Special Functions for Applied Scientists*, Springer, New York,
  2008. Used: §2.0, p. 79; (2.1.2), p. 80; (2.2.1)–(2.2.3), p. 82; (2.2.23), p. 86.
- E. K. Lenzi and L. R. Evangelista, *Fractional Diffusion Equations and Anomalous Diffusion*,
  Cambridge University Press, 2018. Used: (2.25), p. 61; (2.28), p. 63; (2.37), p. 65.
- F. W. J. Olver et al. (eds.), *NIST Handbook of Mathematical Functions*, Cambridge University
  Press, 2010. Used: 10.46.3, p. 261.
- R. L. Schilling, R. Song and Z. Vondraček, *Bernstein Functions: Theory and Applications*,
  2nd ed., de Gruyter Studies in Mathematics 37, de Gruyter, Berlin, 2012. Used: Theorem 1.4,
  p. 3; Theorem 3.6, p. 19.
- H. Pollard, The completely monotonic character of the Mittag-Leffler function `E_a(−x)`,
  *Bull. Amer. Math. Soc.* 54 (1948), 1115–1116. Cited through Gorenflo–Kilbas–Mainardi–Rogosin,
  §3.7.2, p. 47.

[idl]: ../InfinitelyDivisibleLawsAndTriangularArrays/README.md
[ads2]: ../ArithmeticDirichletSeriesPartII/README.md#01-the-one-sided-laplace-transform
[ant2]: ../AnalyticNumberTheoryPartII/README.md
