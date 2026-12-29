# Roadmap: the Sherrington–Kirkpatrick model and the Parisi formula

**Summary.** This roadmap studies the Sherrington–Kirkpatrick model, the mean-field Ising model on
`N` spins `σ_i = ±1` in which every pair of spins interacts with its own random strength, and the
mixed `p`-spin models that contain it. The energies `H(σ)` of the `2^N` configurations form a
centred Gaussian field of covariance `E H(σ) H(σ') = N ξ(R(σ, σ'))`, where
`R(σ, σ') = (1/N) Σ_i σ_i σ'_i` is the overlap and `ξ(x) = Σ_{p ≥ 1} β_p² x^p`. A configuration has
probability proportional to `exp(H(σ) + Σ_i h_i σ_i)`, with independent external fields `h_i` of law
`κ`. The Sherrington–Kirkpatrick model at inverse temperature `β` is the case `ξ(x) = β² x²/2`, in
which the critical temperature without a field is `β = 1`. The free energy is
`F_N = (1/N) E log Σ_σ exp(H(σ) + Σ_i h_i σ_i)`. Configurations drawn independently from the same
random Gibbs law are called replicas, and the model is described by the law of their overlaps.

The headline theorems are these.

- *High temperature.* For `0 ≤ β < 1/2` and every `κ` with `E|h| < ∞`, let `q` be the solution of
  `q = E tanh²(β z √q + h)`, `z` standard Gaussian. Then the overlap of two replicas satisfies
  `E⟨exp(t N (R − q)²)⟩ ≤ (1 − 2t − 4β²)^(−1/2)` for every `N` and every `0 ≤ t < 1/2 − 2β²`, and
  `F_N` differs from the replica-symmetric value
  `log 2 + E log cosh(β z √q + h) + β² (1 − q)²/4` by at most `K/N`.
- *Guerra's bound.* For every `ξ`, every `κ` with `E|h| < ∞` and every distribution function `ζ`
  on `[0, 1]` with finitely many jumps, `limsup_N F_N ≤ 𝒫(ζ)`, where `𝒫` is the Parisi functional.
- *Panchenko's ultrametricity theorem.* If a random probability measure on the unit ball of a
  separable Hilbert space satisfies the Ghirlanda–Guerra identities, then the scalar products of
  three points sampled from it satisfy `R_{1,2} ≥ min(R_{1,3}, R_{2,3})` almost surely, and the law
  of `R_{1,2}` determines the law of the whole array of scalar products.
- *The Parisi formula.* For every `ξ` with `Σ_p 2^p β_p² < ∞` and every `κ` with `E|h| < ∞`,
  `F_N → inf_ζ 𝒫(ζ)`.
- *Generic models.* If the powers `x^p` with `β_p ≠ 0`, together with the constants, span a dense
  subspace of `C([−1, 1])`, then the law of the array of overlaps converges as `N → ∞`, and its
  limit is ultrametric and satisfies the Ghirlanda–Guerra identities.

The roadmap rests on five roadmaps. SimulatedAnnealing supplies Gibbs laws on a finite set and
QuantumOptimization the spins; SpatialPointProcessFoundations supplies Poisson random measures with
their mapping and marking theorems; ExchangeablePartitions supplies the Chinese restaurant process;
RandomMatrices supplies the Gaussian logarithmic Sobolev inequality. Tau Ceti has the Gaussian
interpolation formula and the Aldous–Hoover representation of exchangeable arrays. Layer 1 defines
the model and proves the facts that hold at every temperature. Layer 2 treats the
Sherrington–Kirkpatrick model at high temperature, with the cavity method, and proves that the
high-temperature picture fails beyond the Almeida–Thouless line. Layers 3, 4 and 5 are about random
measures on a Hilbert space: Layer 3 represents exchangeable Gram arrays, Layer 4 constructs the
Ruelle probability cascades, and Layer 5 proves ultrametricity. Their theorems hold for all random
measures; the model enters only in 3.1 and 3.4, which identify its overlap array as a Gram array and
define its asymptotic Gibbs measures, and Layer 4 uses the Gaussian integration by parts of 1.2.
Layer 6 defines the Parisi functional and proves Guerra's bound from Layers 1, 4 and 5. Layer 7
proves the matching lower bound, which needs all of Layers 1 and 3–6. Layer 8 derives from the
Parisi formula the convergence of the overlaps in generic models, and shows that the free energy
does not depend on the law of the couplings.

## Conventions

- **Configurations.** `x : Fin N → Bool`; the spin `spin x i` is `−1` when `x i` is true and `1`
  otherwise (QuantumOptimization §1.1). `overlap x y = (1/N) Σ_i spin x i · spin y i`, which is `0`
  when `N = 0`. `σ` stands for a configuration with its spins `σ_i`.
- **Size.** Statements about configurations of `N` spins assume `N ≥ 1` unless they say otherwise.
- **Mixtures.** A mixture is a sequence `(β_p)_{p ≥ 0}` with `β_0 = 0` and `Σ_p 2^p β_p² < ∞`. It
  defines `ξ(x) = Σ_p β_p² x^p`, `ξ'(x) = Σ_p p β_p² x^(p−1)` and
  `θ(x) = x ξ'(x) − ξ(x) = Σ_p (p − 1) β_p² x^p`, all smooth on a neighbourhood of `[−1, 1]`.
- **Signs and normalisation.** A configuration has weight `exp(H(σ) + Σ_i h_i σ_i)`, with a plus
  sign. The inverse temperature is part of `ξ`. `skMixture β` has the single nonzero coefficient
  `β_2 = β/√2`, so `ξ(x) = β² x²/2`, `ξ'(x) = β² x` and `θ(x) = β² x²/2`.
- **Only the covariance of `H` matters.** `H` is the centred Gaussian vector indexed by the
  configurations with covariance `N ξ(R)`; every target depends on its law only, and 1.1 gives its
  expressions by independent couplings.
- **The external field.** `h_1, …, h_N` are independent of law `κ` and independent of `H`; a
  constant field `h` is `κ = δ_h`. Each target states the moment of `κ` it needs.
- **Averages.** `⟨f⟩` is the average of a function of `n` replicas under the `n`-fold product of the
  Gibbs law, `E` is the expectation over the disorder `(H, h)`, and `ν(f) = E⟨f⟩`. `R_{l,l'}` is the
  overlap of the replicas `l` and `l'`. Replicas are numbered from `1` in this file and from `0` in
  `Suggested.lean`.
- **`z`** is a standard Gaussian variable independent of everything else.
- **Translation of the sources.** `P` is Panchenko's book and `T` the first volume of Talagrand's,
  both listed under References and cited by their numbered statements. `T` writes `H_N` with a minus
  sign and couples pairs `i < j`; its `β`, `h`, `q`, `p_N` and `ν` are our `β`, `h`, `q`, `F_N` and
  `ν` (1.1). The Sherrington–Kirkpatrick model of `P` has coupling `b/√N` for all ordered pairs, so
  `ξ(x) = b² x²` and `b = β/√2`. `P` has no external field other than the term `p = 1` of the
  mixture, a Gaussian field; the statements for a general `κ` are proved here by the same arguments,
  applied conditionally on the `h_i`.
- **Levels.** A distribution function with finitely many jumps is given by
  `0 ≤ ζ_0 ≤ ⋯ ≤ ζ_{r−1} ≤ ζ_r = 1` and `0 = q_0 ≤ q_1 ≤ ⋯ ≤ q_r = 1`, and is the distribution
  function of `Σ_p (ζ_p − ζ_{p−1}) δ_{q_p}`, with `ζ_{−1} = 0`. The cascades of Layer 4 need the
  strict inequalities `0 < ζ_0 < ⋯ < ζ_{r−1} < 1`.

## Layer 1: the model and its free energy

### 1.1 The Gibbs law, the overlap and the covariance

Define `Mixture`, with `xi`, `dxi` and `theta`; `skMixture β`; `overlap`; the matrix
`energyCovariance ξ N = (N ξ(R(x, y)))_{x,y}`; the law `disorderLaw ξ κ N` of the disorder, the
product of the Gaussian law of that covariance with `κ^N`; `partitionFunction`, `gibbsLaw`,
`freeEnergy`; `replicaMean`, the average `ν(f)`; and `overlapArrayLaw ξ κ N`, the law of the array
`(R_{l,l'})_{l,l' ≥ 1}` of infinitely many replicas.

- `energyCovariance ξ N` is positive semidefinite, so `H` exists. `N R = Σ_i σ_i σ'_i` is a Gram
  matrix, entrywise powers of a positive semidefinite matrix are positive semidefinite, and the
  series `Σ_p β_p² R^p` converges because `|R| ≤ 1`.
- Couplings (P, (3.2)–(3.3)): for independent standard Gaussian `g_{i_1 … i_p}`,
  `N^(−(p−1)/2) Σ_{i_1, …, i_p} g_{i_1 … i_p} σ_{i_1} ⋯ σ_{i_p}` has covariance `N R^p`. If
  `β_p = 0` for `p` outside a finite set, the sum of `β_p` times these fields, independent over
  `p`, has the law of `H`.
- Pairs: for independent standard Gaussian `g_{ij}`, `i < j`, the field
  `(β/√N) Σ_{i<j} g_{ij} σ_i σ_j` has covariance `(β²/2)(N R² − 1)`. Adding an independent centred
  Gaussian constant of variance `β²/2` gives the covariance of `skMixture β`. A random constant
  changes neither the Gibbs law nor `E log Z_N`.
- Symmetry: the law of `H` is invariant under permutations of the sites and under `σ ↦ (ε_i σ_i)_i`
  for signs `ε`. So `ν(f)` is invariant under permutations of the sites, and of the replicas.
- `overlapArrayLaw ξ κ N` is jointly exchangeable, and almost surely symmetric and positive
  semidefinite with diagonal `1` for `N ≥ 1`.

*Needs:* QuantumOptimization §1.1; SimulatedAnnealing §3.1; Tau Ceti `TauCeti.spin`,
`TauCeti.gibbs`, `TauCeti.isProbabilityMeasure_gibbs`,
`TauCeti.Probability.JointlyExchangeable`; Mathlib `ProbabilityTheory.multivariateGaussian`,
`ProbabilityTheory.covariance_eval_multivariateGaussian`, `Matrix.PosSemidef.hadamard`,
`MeasureTheory.Measure.infinitePi`.

**Checks.** Where these Checks give `F_N`, they assume `E|h| < ∞`.

- `N = 1`: `R = ±1`, and for `ξ(x) = β² x²/2` the two energies are equal, `H(σ) = (β/√2) g`. So
  `F_1 = log 2 + E log cosh h` for every `β`.
- `N = 2`, `h = 0`: the overlap is `±1` or `0`, so `H` takes two independent values of variance
  `β²`, each on two configurations, and `F_2 = log 2 + ½ E log cosh(β z/√2)`. At `β = 1` this is
  `0.79790`, below the bound `log 2 + β²/4 = 0.94315` of 1.5.
- `ξ = 0`: the Gibbs law is the product of spins of mean `tanh h_i` and
  `F_N = log 2 + E log cosh h` for `N ≥ 1`.
- `β_p = 0` for `p ≠ 1`: `H(σ) = β_1 Σ_i g_i σ_i`, so `F_N = log 2 + E log cosh(h + β_1 z)` for
  `N ≥ 1`.
- Without the factor `1/N` in the overlap the field would have covariance of order `N³` for the
  Sherrington–Kirkpatrick model, and `F_N` would be unbounded.

### 1.2 Gaussian integration by parts for replicas

Let `S` be a countable set, `w` a nonzero summable weight on `S`, and `(x, y)` jointly centred
Gaussian fields on `S` with bounded variances. Let `⟨·⟩` be the average under products of the law
proportional to `w_s e^{y(s)}`, and `C(s, s') = E x(s) y(s')`. For a bounded function `Φ` of `n`
replicas, prove

`E⟨Φ · x(s¹)⟩ = E⟨Φ · (Σ_{l ≤ n} C(s¹, s^l) − n C(s¹, s^{n+1}))⟩`

(P, Lemma 1.1, (1.29) and Lemma 1.2); for `n = 1` and `Φ = 1` this is
`E⟨x⟩ = E⟨C(s¹, s¹) − C(s¹, s²)⟩` (P, (1.28)).

Route: for finite `S`, `⟨Φ x(s¹)⟩` is a smooth function of the Gaussian vector `(x, y)` whose
derivatives grow at most exponentially; differentiate the ratio and apply the multivariate
integration by parts formula. For countable `S` restrict the weight to finite sets and pass to the
limit with the bounds `E e^{y(s)} ≤ e^{c/2}` and `E (Σ_s w_s e^{y(s)})^(−k) < ∞`, the second by
Jensen's inequality for the law proportional to `w`.

*Needs:* Tau Ceti
`TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`; Mathlib
`ProbabilityTheory.multivariateGaussian`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- `S` a single point: `⟨x⟩ = x(s)` has mean `0`, and `C(s, s) − C(s, s) = 0`.
- `S = {1, 2}`, `w = 1`, `y = x` with `x(1) = g` and `x(2) = 0`: the left side is
  `E g e^g/(e^g + 1)`. The right side is `E[p − p²]` with `p = e^g/(e^g + 1)`, the derivative of
  `p`, in agreement with `E g f(g) = E f'(g)`.

### 1.3 Interpolation and comparison

With `S` and `w` as in 1.2, let `u` and `v` be independent centred Gaussian fields on `S` with
bounded covariances `U` and `V`, `D = U − V`, `u_t = √t u + √(1 − t) v`, and let `ν_t` be the
average over replicas with weights `w_s e^{u_t(s)}`.

- `φ(t) = E log Σ_s w_s e^{u_t(s)}` is continuous on `[0, 1]`, with
  `φ'(t) = ½ ν_t(D(s¹, s¹) − D(s¹, s²))` for `0 < t < 1` (T, (1.60)).
- For bounded `f` of `n` replicas (T, Lemma 1.4.2, (1.90), where the factor `½` is in the definition
  of `U`), `(d/dt) ν_t(f) = ½ [Σ_{l,l' ≤ n} ν_t(D(s^l, s^{l'}) f)`
  `− 2n Σ_{l ≤ n} ν_t(D(s^l, s^{n+1}) f) − n ν_t(D(s^{n+1}, s^{n+1}) f)`
  `+ n(n + 1) ν_t(D(s^{n+1}, s^{n+2}) f)]`.
- Comparison: if `|U − V| ≤ δ` on `S × S`, then
  `|E log Σ_s w_s e^{u(s)} − E log Σ_s w_s e^{v(s)}| ≤ δ`. (Proved here.)

Route: differentiate under the integral at `t ∈ (0, 1)`, where
`∂_t u_t = u/(2√t) − v/(2√(1 − t))`, and apply 1.2 with `x = ∂_t u_t` and `y = u_t`: their
covariance is `D/2`. For `n` replicas the derivative of the density of `ν_t` is
`Σ_{l ≤ n} ∂_t u_t(s^l) − n ∂_t u_t(s^{n+1})`. The comparison integrates the first formula.

*Needs:* §1.2; Tau Ceti `TauCeti.Probability.hasDerivAt_integral_multivariateGaussian_interpolate`;
Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**

- `U = V + δ` for a constant `δ ≥ 0`, as in the pairs of 1.1: `D` is constant, so `φ' = 0` and
  `ν_t(f)` is constant: the coefficients add up to `½ δ (n² − 2n² − n + n(n + 1)) = 0`.
- `S = {1, 2}`, `w = 1`, `U` the identity matrix, `V = 0`: `φ(1) − φ(0)` is
  `E log cosh(z/√2) ≤ ¼`, and the formula gives `φ' ≤ ½ · ½`.

### 1.4 Concentration of the free energy

- Prove `measureReal_le_abs_log_sum_exp_sub_integral_le`: for a finite set `S`, positive weights
  `w`, a centred Gaussian vector `g` on `S` with variances at most `a > 0` and `t ≥ 0`, the variable
  `X = log Σ_s w_s e^{g_s}` satisfies `P(|X − E X| ≥ t) ≤ 2 exp(−t²/(2a))`, and `Var X ≤ a`
  (P, Theorem 1.2, has `4a` in place of `2a`).
- If `E h² < ∞`, then `Var(log Z_N) ≤ N (ξ(1) + Var κ)`. If `E|h| < ∞`, then
  `E|(1/N) log Z_N − F_N| → 0`. (Proved here.)

Route: write `g = A z` with `z` standard Gaussian on `ℝ^S` and `A Aᵀ` the covariance. The gradient
of `X` in `g` is the probability vector `p_s ∝ w_s e^{g_s}`, and
`|Aᵀ p|² = Σ p_s p_{s'} E g_s g_{s'} ≤ a`. So `X` is a `√a`-Lipschitz function of `z`, and the
Gaussian Poincaré and logarithmic Sobolev inequalities with constant `1` give the two bounds. For
`Z_N`, apply this conditionally on the fields, with `a = N ξ(1)`; the conditional mean is
`1`-Lipschitz in each `h_i`, so the Efron–Stein inequality bounds its variance by `N Var κ`. For
`E|h| < ∞`, truncate: replacing `h_i` by `h_i 1_{|h_i| ≤ K}` changes `(1/N) log Z_N` by at most
`(1/N) Σ_i |h_i| 1_{|h_i| > K}`.

*Needs:* §1.1; RandomMatrices §§2.1–2.2; Tau Ceti
`TauCeti.Probability.poincareInequality_stdGaussian`,
`MeasureTheory.Measure.PoincareInequality.variance_le_of_lipschitzWith`,
`MeasureTheory.Measure.LogSobolevInequality.measureReal_abs_sub_integral_ge_le_of_lipschitzWith`,
`TauCeti.Probability.efronStein`; Mathlib `ProbabilityTheory.stdGaussian`.

**Checks.**

- `S` a single point: `X − E X = g`, whose variance is `a` and whose tail exponent is `t²/(2a)`, so
  neither constant can be lowered.
- `ξ = 0`: `log Z_N = Σ_i log(2 cosh h_i)`, a sum of independent variables of variance at most
  `Var κ`.

### 1.5 The free energy: bounds, convexity and superadditivity

For `N ≥ 1` and `E|h| < ∞`:

- `log 2 + E log cosh h ≤ F_N ≤ log 2 + E log cosh h + ξ(1)/2`.
- `F_N` is a convex function of each `β_p`, and `∂F_N/∂β_p = β_p (1 − ν(R_{1,2}^p))` (T, Lemma
  1.3.11, (1.84), for the Sherrington–Kirkpatrick model; P, (3.97)–(3.98)).
- `|F_N(κ) − F_N(κ')| ≤ W_1(κ, κ')`, the Kantorovich distance. (Proved here.)
- Prove `freeEnergy_superadditive`: if `ξ` is convex on `[−1, 1]`, then
  `M F_M + N F_N ≤ (M + N) F_{M+N}`; so `F_N` converges to `sup_N F_N` (P, Theorem 1.1, for even
  `p` and `p = 1`; T, Theorem 1.3.9, for the Sherrington–Kirkpatrick model).
- If `F_N → F`, then `(1/N) log Z_N → F` in `L¹`.

Route: the bounds are Jensen's inequality, for `E_H log` from above and for the convex function
`H ↦ log Σ e^{H + …}` from below. The derivative is 1.2 applied to the term `p` of `H`. For
superadditivity, split the `M + N` sites and interpolate between the covariance `(M + N) ξ(R)` and
`M ξ(R') + N ξ(R'')`, where `R'` and `R''` are the overlaps of the two parts. `R` is their average
with weights `M/(M + N)` and `N/(M + N)`, so by convexity `D ≤ 0` off the diagonal and `D = 0` on
it, and `φ' ≥ 0` by 1.3. The limit is Fekete's lemma, with the upper bound.

*Needs:* §§1.2–1.4; Mathlib `Subadditive.tendsto_lim`, `ConvexOn.map_integral_le`.

**Checks.**

- The first two Checks of 1.1 with `κ = δ_0`: `F_1 = log 2 ≤ F_2 = log 2 + ½ E log cosh(β z/√2)`.
- `β_p = 0` for `p ≠ 1`: `∂F_N/∂β_1 = E z tanh(h + β_1 z) = β_1 E(1 − tanh²(h + β_1 z))`, and
  `ν(R_{1,2}) = E tanh²(h + β_1 z)`.
- Convexity cannot be dropped from the route: for `ξ(x) = x³` and `M = N`, `R' = −R''` gives
  `D = 0`, but `R' = 0`, `R'' = −1` gives `D = 2N(−1/8) + N > 0`.

### Examples

- The bounds of 1.5 pinch at small `β`: at `h = 0` they give
  `log 2 ≤ F_N ≤ log 2 + β²/4` for the Sherrington–Kirkpatrick model.

### Dependencies

1.1 uses QuantumOptimization §1.1 and SimulatedAnnealing §3.1; 1.2 and 1.3 use Tau Ceti's Gaussian
calculus; 1.4 uses 1.1 and RandomMatrices §§2.1–2.2; 1.5 uses 1.2–1.4.

## Layer 2: the Sherrington–Kirkpatrick model at high temperature

In this layer `ξ(x) = β² x²/2` with `β ≥ 0`, unless another mixture is named.

### 2.1 The replica-symmetric equation

Define `rsFunctional β κ q = log 2 + E log cosh(β z √q + h) + β² (1 − q)²/4` (T, (1.73)),
`rsOverlap β κ`, the largest solution in `[0, 1]` of `q = E tanh²(β z √q + h)` (T, (1.74)), and
`rsFourthMoment β κ = E tanh⁴(β z √q + h)` at that solution.

- Prove `existsUnique_rsOverlap`: if `β ≤ 1` or `κ ≠ δ_0`, the equation has exactly one solution in
  `[0, 1]` (T, Proposition 1.3.8 and Proposition A.14.1, due to Latała and to Guerra, for a
  constant field). If `κ = δ_0` and `β > 1`, it has exactly two, `0` and one in `(0, 1)`.
- `(d/dq) rsFunctional β κ q = (β²/2)(q − E tanh²(β z √q + h))` on `(0, 1)` for `E|h| < ∞`; for
  `β > 0`, `rsOverlap β κ` is the only minimiser of `rsFunctional β κ` on `[0, 1]`. (Proved here.)

Route: for fixed `h` and `β > 0` the function `Ψ_h(x) = E tanh²(z √x + h)/x` is strictly decreasing
on `(0, ∞)`; this is the lemma of Latała and Guerra. Hence so is its average over `h`, and
`q = E tanh²(β z √q + h)` with `q > 0` reads `1 = β² E Ψ_h(β² q)`. At `q = 1` the right side is
below `1`. As `q → 0` it tends to `∞` if `κ ≠ δ_0` and to `β²` if `κ = δ_0`. The derivative of
`rsFunctional` is Gaussian integration by parts, and its sign changes from minus to plus at the
positive solution.

*Needs:* Mathlib `ProbabilityTheory.gaussianReal`, `Real.hasDerivAt_tanh`,
`IsCompact.exists_isMinOn`; Tau Ceti
`TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`.

**Checks.**

- `β = 0`: `q = E tanh² h` and `rsFunctional = log 2 + E log cosh h`.
- `κ = δ_0`, `β = 2`: the solutions are `0` and `0.5304`, with values `log 2 + 1 = 1.69315` and
  `1.58479` of `rsFunctional`; the minimiser is the larger solution.
- `κ = δ_{0.5}`, `β = 0.4`: `q = 0.22409` and `rsFunctional = 0.85135`.

### 2.2 Guerra's replica-symmetric bound

Prove, for every mixture `ξ` convex on `[−1, 1]`, every `κ` with `E|h| < ∞`, every `q ∈ [0, 1]` and
every `N ≥ 1`,

`F_N ≤ log 2 + E log cosh(z √ξ'(q) + h) + ½ (ξ(1) − ξ(q) − (1 − q) ξ'(q))`.

For `ξ(x) = β² x²/2` the right side is `rsFunctional β κ q`, and the proof gives the identity
`F_N = rsFunctional β κ q − (β²/4) ∫_0^1 ν_t((R_{1,2} − q)²) dt`, where `ν_t` is the average for the
covariance `t N ξ(R) + (1 − t) N β² q R` (`freeEnergy_le_rsFunctional`; T, Theorem 1.3.7). (The
statement for a general `ξ` is proved here.)

Route: interpolate by 1.3 between `H` and the field `√ξ'(q) Σ_i z_i σ_i`, whose covariance is
`N ξ'(q) R` and whose free energy is explicit. Then
`(1/N) φ'(t) = ½(ξ(1) − ξ'(q)) − ½ ν_t(ξ(R_{1,2}) − ξ'(q) R_{1,2})`, and convexity gives
`ξ(R) − ξ'(q) R ≥ ξ(q) − q ξ'(q)`.

*Needs:* §1.1, §1.3, §2.1.

**Checks.**

- `N = 1`, `ξ(x) = β² x²/2`, `h = 0`: `F_1 = log 2`, and `rsFunctional β δ_0 q ≥ log 2` for every
  `q`: at `q = 1` because `cosh ≥ 1`, and at `q = 0` by `β²/4`.
- The bound is not the limit at large `β`: at `h = 0` and `q = 0` it is `log 2 + β²/4`, while the
  bound `E max_σ H(σ) ≤ β N √(log 2)` gives `F_N ≤ log 2 + β √(log 2)`, which is smaller for
  `β > 4 √(log 2) = 3.33`.

### 2.3 Exponential moments of the overlap and the free energy

Let `0 ≤ β < 1/2`, `E|h| < ∞` and `q = rsOverlap β κ`.

- Prove `replicaMean_exp_overlap_sub_sq_le`: for `t ≥ 0` with `2t + 4β² < 1` and every `N`,
  `ν(exp(t N (R_{1,2} − q)²)) ≤ (1 − 2t − 4β²)^(−1/2)` (T, Theorem 1.4.1, due to Latała). So
  `ν((R_{1,2} − q)^(2k)) ≤ K/N^k` with `K` depending on `k` and `β` only.
- Prove `exists_abs_freeEnergy_sub_rsFunctional_le`: for `β₀ < 1/2` there is `K` such that
  `|F_N − rsFunctional β κ q| ≤ K/N` for all `0 ≤ β ≤ β₀`, all `κ` and all `N ≥ 1` (T, Theorem
  1.4.10).

Route: along the interpolation of 2.2, `D(σ, σ') = (Nβ²/2)((R − q)² − q²)`. By 1.3, for `λ > 0`,
`(d/dt) ν_t(exp(λN(R_{1,2} − q)²)) ≤ 2Nβ² ν_t((R_{1,2} − q)² exp(λN(R_{1,2} − q)²))`: drop the
negative terms, and bound the last one by Hölder's inequality and the symmetry of the replicas (T,
Lemma 1.4.5). Hence `t ↦ ν_t(exp((λ − 2tβ²) N (R_{1,2} − q)²))` is nonincreasing on
`t ≤ λ/(2β²)` (T, Corollary 1.4.7). At `t = 0` the variables `σ_i¹ σ_i²` are independent of mean
`q`, so `ν_0(exp(N u (R_{1,2} − q))) ≤ e^{N u²/2}`, and averaging over a Gaussian `u` of variance
`2λ/N` gives `ν_0(exp(λN(R_{1,2} − q)²)) ≤ (1 − 2λ)^(−1/2)` for `λ < 1/2` (T, Proposition 1.4.8).
Take `λ = s + 2tβ²` at time `t`. For the free energy, insert the second moment into the identity of
2.2.

*Needs:* §1.3, §§2.1–2.2; Mathlib `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

**Checks.**

- `N = 1`, `h = 0`: `R = ±1` and `q = 0`, so the first bound reads `e^t ≤ (1 − 2t − 4β²)^(−1/2)`,
  which follows from `e^{2t} ≤ 1/(1 − 2t)`.
- `β = 0` and `N ≥ 1`: `ν((R_{1,2} − q)²) = (1 − q²)/N` exactly, with `q = E tanh² h`, and
  `F_N = rsFunctional 0 κ q`.

### 2.4 The cavity method

Let `E|h| < ∞`, `q ∈ [0, 1]` and `N ≥ 2`; write `ε_l = σ_N^l` for the last spin of the replica `l`
and `R⁻_{l,l'} = (1/N) Σ_{i<N} σ_i^l σ_i^{l'}`. Use the couplings `g_{ij}`, `i < j`, of 1.1, with
`g_i = g_{iN}`.

- Removing a spin (T, Proposition 1.6.1, (1.145)): the Gibbs average for `N` spins is
  `⟨f⟩ = ⟨Av f e^{σ_N Y}⟩₋/⟨cosh Y⟩₋`, where `Y = (β/√N) Σ_{i<N} g_i σ_i + h_N`, `Av` is the mean
  over `σ_N = ±1` and `⟨·⟩₋` is the Gibbs average of `N − 1` spins at `β₋ = β √(1 − 1/N)`.
- Let `ν_t`, `0 ≤ t ≤ 1`, be the average with `Y` replaced by
  `√t (β/√N) Σ_{i<N} g_i σ_i + √(1 − t) β z √q + h_N`. Then `ν_1 = ν`; at `t = 0` the last spins are
  independent of the others with `ν_0(f⁻ Π_{l∈I} ε_l) = ν_0(f⁻) E tanh^{|I|}(β z √q + h)` (T, Lemma
  1.6.2, (1.150)); and `(d/dt) ν_t(f) = β² [Σ_{l<l'≤n} ν_t(f ε_l ε_{l'} (R⁻_{l,l'} − q))`
  `− n Σ_{l≤n} ν_t(f ε_l ε_{n+1} (R⁻_{l,n+1} − q))`
  `+ (n(n + 1)/2) ν_t(f ε_{n+1} ε_{n+2} (R⁻_{n+1,n+2} − q))]` (T,
  Lemma 1.6.3, (1.151)).
- For `f ≥ 0` of `n` replicas `ν_t(f) ≤ exp(4n²β²) ν(f)` (T, Lemma 1.6.4), and for `1/τ₁ + 1/τ₂ = 1`
  `|ν(f) − ν_0(f)| ≤ 2n²β² exp(4n²β²) ν(|f|^τ₁)^(1/τ₁) ν(|R_{1,2} − q|^τ₂)^(1/τ₂)` (T, Proposition
  1.6.5, (1.156)).
- Increments of the free energy (T, Proposition 1.6.8, (1.170)): for every `β`, `κ` and
  `q ∈ [0, 1]` there is `K` with
  `|(N + 1)F_{N+1} − N F_N − rsFunctional β κ q| ≤ K (1/N + ν(|R_{1,2} − q|))`.

Route: the first two items are computations with the weight of a configuration. The derivative is
1.3 with `D(σ, σ') = β² ε ε' (R⁻ − q)`, and the two bounds integrate it. For the increment, compare
`N` spins at `β` with `N + 1` spins at `β₊ = β √(1 + 1/N)`, for which the coupling of two spins is
the same, and then `β₊` with `β` (T, (1.176)):
`(N + 1)F_{N+1} − N F_N = log 2 + E log⟨cosh((β/√N) Σ_{i≤N} g_i σ_i + h)⟩`
`− E log⟨exp((β/√(N(N + 1))) Σ_{i<j≤N+1} g'_{ij} σ_i σ_j)⟩'`, with the first average for `N` spins
and the second for `N + 1` spins, both at inverse temperature `β`; interpolate each term to its
value at overlap `q`.

*Needs:* §1.1, §1.3, §2.1.

**Checks.**

- `β = 0`: `ν_t` does not depend on `t`, and `(N + 1)F_{N+1} − N F_N = log 2 + E log cosh h`.
- In the increment, the two terms at overlap `q` are `β²(1 − q)/2 + E log cosh(β z √q + h)` and
  `β²(1 − q²)/4`; their difference is `β²(1 − q)²/4 + E log cosh(β z √q + h)`.

### 2.5 Decorrelation of the spins

- Prove `exists_integral_sq_integral_prod_spin_sub_le`: for every `n` there is `K(n)` such that, for
  every mixture, every `κ`, every `q ∈ [0, 1]` and distinct sites `i_1, …, i_n`,
  `E(⟨σ_{i_1} ⋯ σ_{i_n}⟩ − ⟨σ_{i_1}⟩ ⋯ ⟨σ_{i_n}⟩)² ≤ K(n) ν((R_{1,2} − q)²)` (T, Proposition
  1.4.14).
- Let `G_{N,n}` be the law of `(σ_1, …, σ_n)` under the Gibbs law and `μ_n` the product law with the
  same means. Then `E(Σ_η |G_{N,n}{η} − μ_n{η}|)² ≤ K(n) ν((R_{1,2} − q)²)` for every `q ∈ [0, 1]`.
  For the Sherrington–Kirkpatrick model with `β < 1/2`, every `κ` and `q = rsOverlap β κ`, the right
  side is at most `K/N`, with `K` depending on `n` and `β` only (T, Theorem 1.4.15).

Route: by induction on `n` it is enough to bound `E⟨σ_1 ⋯ σ_{n−1} σ̇_n⟩²`, where `σ̇ = σ − ⟨σ⟩`.
With two replicas this is `ν(Π_{i<n} σ_i¹ σ_i² · σ̇_n¹ σ̇_n²)`. Sum over all choices of `n` distinct
sites, which are equivalent by symmetry. The same expectation is the mean of a square, so it is
nonnegative for every choice of sites, and the sum can be extended to all `n`-tuples. This gives the
bound `N^n/(N(N − 1) ⋯ (N − n + 1)) · ν(R_{1,2}^{n−1} (σ̇¹ · σ̇²)/N)`. Since `⟨σ̇⟩ = 0`, replace
`R_{1,2}^{n−1}` by `R_{1,2}^{n−1} − q^{n−1}`, which is at most `(n − 1)|R_{1,2} − q|` in absolute
value, and bound the second moment of `(σ̇¹ · σ̇²)/N` by a multiple of `ν((R_{1,2} − q)²)` with
Jensen's inequality. The second item expands the two densities on `{−1, 1}^n` in products of spins.
For the rate, if `E|h| < ∞` this is 2.3. For a general `κ`, apply 2.3 to the truncated fields
`h_i 1{|h_i| ≤ M}`, for which its constant does not depend on the law of the field, and let `M → ∞`
at fixed `N`: the Gibbs averages converge by bounded convergence, and `rsOverlap` converges because
every limit point solves the equation for `κ`, whose solution is unique by 2.1.

*Needs:* §1.1, §2.1, §2.3.

**Checks.**

- `n = 1`: both sides of the first bound vanish at `K = 0`.
- `ξ = 0`: the Gibbs law is a product, and the left sides vanish.
- `h = 0`, `n = 2`: `⟨σ_i⟩ = 0`, and symmetry gives
  `E⟨σ_1 σ_2⟩² = (N ν(R_{1,2}²) − 1)/(N − 1)` exactly for `N ≥ 2`.

### 2.6 Local fields and the Thouless–Anderson–Palmer equations

Let `0 ≤ β < 1/2`, let `h` be a constant field, `q = rsOverlap β δ_h`, and let `g_{ij} = g_{ji}` be
the couplings of 1.1. Constants `K` depend on `β`, `h`, the integers named, on `δ` in the
second item and on `U` in the third, but not on `N`.

- For each `n` there is, for `N ≥ n`, a coupling of the disorder with independent standard Gaussian
  variables `z_1, …, z_n` such that `E Σ_{i ≤ n} (⟨σ_i⟩ − tanh(β z_i √q + h))² ≤ K/N` (T, Theorem
  1.7.1).
- For every `k ≥ 1` (T, Theorem 1.7.7, (1.193)),
  `E(⟨σ_N⟩ − tanh((β/√N) Σ_{i<N} g_{iN} ⟨σ_i⟩ + h − β²(1 − q) ⟨σ_N⟩))^(2k) ≤ K/N^k`, and for every
  `δ > 0` the expectation of the maximum over the sites of the same difference is at most
  `K/N^(1/2−δ)` (T, Corollary 1.7.8).
- Let `y_1, …, y_N` be standard Gaussian, independent of each other and of the disorder, and let `U`
  be smooth with `E|U^(l)(s z)|^k < ∞` for all `l`, `k` and `s`. Then
  `E(⟨U(N^(−1/2) Σ_i y_i (σ_i − ⟨σ_i⟩))⟩ − E_z U(z √(1 − q)))^(2k) ≤ K/N^k` (T, Theorem 1.7.11).

Route: prove the third item first, by interpolating between `N^(−1/2) Σ_i y_i (σ_i − ⟨σ_i⟩)` and
independent Gaussian variables in each replica; the errors contain the overlaps of `σ − ⟨σ⟩`, whose
moments are bounded in 2.3. Apply it with exponential `U` in the first formula of 2.4, conditionally
on the first `N − 1` spins: `⟨σ_N⟩` is close to `tanh((β/√N) Σ_{i<N} g_{iN} ⟨σ_i⟩₋ + h)`. The
correction `β²(1 − q)⟨σ_N⟩` is the effect of replacing `⟨σ_i⟩₋` by `⟨σ_i⟩`. For the first item, the
argument is conditionally Gaussian with variance `(β²/N) Σ_i ⟨σ_i⟩₋²`, which is `β² q` up to
`O(N^(−1/2))` in `L²`; normalise it, and use induction on `n`.

*Needs:* §§2.1–2.5.

**Checks.**

- `h = 0`: `q = 0`, `⟨σ_i⟩ = 0` and the first two items hold with `K = 0`.
- `K` must depend on `U` in the third item: for `β = h = 0`, `N = k = 1` and `U(t) = M t²`, the two
  averages are `M y_1²` and `M`, and the left side is `2M²`.
- `β = 0`: `⟨σ_i⟩ = tanh h`, again with `K = 0`.
- The term `β²(1 − q)⟨σ_N⟩` is of order one, so the equation without it fails for `h ≠ 0` and
  `β > 0`.

### 2.7 Second moments of the overlap

Let `0 ≤ β < 1/2`, `E|h| < ∞`, `q = rsOverlap β κ` and `r = rsFourthMoment β κ`. Define

- `A² = (1 − 2q + r)/(N (1 − β²(1 − 2q + r)))` (T, (1.248)),
- `B² = (q − r)/(N (1 − β²(1 − 2q + r))(1 − β²(1 − 4q + 3r)))` (T, (1.256)),
- `C²` by `(1 − β²(1 − 4q + 3r)) C² = (r − q²)/N + β²(r − q²) A² + 2β²(2q + q² − 3r) B²`
  (T, (1.262)).

Prove (`exists_abs_replicaMean_overlap_sub_sq_sub_le` for the first; T, Theorem 1.8.12), with errors
at most `K/N^(3/2)`,

- `ν((R_{1,2} − q)²) = A² + 2B² + C²`,
- `ν((R_{1,2} − q)(R_{1,3} − q)) = B² + C²`,
- `ν((R_{1,2} − q)(R_{3,4} − q)) = C²`,

and `E(⟨σ_1 σ_2⟩ − ⟨σ_1⟩⟨σ_2⟩)² = β²(1 − 2q + r)² /(N(1 − β²(1 − 2q + r)))` with the same error (T,
Corollary 1.8.6).

Route: write `R_{1,2} − q = T_{1,2} + T_1 + T_2 + T`, where `T_{1,2}` is the overlap of
`σ¹ − ⟨σ⟩` with `σ² − ⟨σ⟩`, `T_1` that of `σ¹ − ⟨σ⟩` with `⟨σ⟩`, and
`T = (1/N) Σ_i ⟨σ_i⟩² − q`. The four terms are orthogonal under `ν`. By symmetry among the sites the
second moment of each is an average `ν((ε ε' − q) f)`. Expand it to second order with 2.4, the
remainder being bounded by the third moments of 2.3. This gives one linear equation for each of
`ν(T_{1,2}²)`, `ν(T_1²)` and `ν(T²)`, solved in this order.

*Needs:* §§2.1–2.4.

**Checks.**

- `β = 0`: `A² + 2B² + C² = ((1 − 2q + r) + 2(q − r) + (r − q²))/N = (1 − q²)/N`, the exact variance
  of 2.3.
- `h = 0`: `q = r = 0`, so `B = C = 0` and `N ν(R_{1,2}²) → 1/(1 − β²)`. At `β = 0.4` this is
  `1.190`. With the sum over the configurations exact and the average over the couplings by
  simulation, it is `1.139` at `N = 6` and `1.157` at `N = 10`.
- The denominators are positive for `β < 1/2`, since `0 ≤ 1 − 2q + r ≤ 1`.

### 2.8 Beyond the Almeida–Thouless line

Let `β > 0`, `E|h| < ∞`, `κ ≠ δ_0`, `q = rsOverlap β κ` and `r = rsFourthMoment β κ`.

- `β²(1 − 4q + 3r) < 1` (T, Lemma 1.9.3).
- Prove `exists_le_replicaMean_abs_overlap_sub_pow_three`: if
  `β²(1 − 2q + r) = β² E cosh^(−4)(β z √q + h) > 1` (T, (1.266)), there is `δ > 0` such that for all
  large `N`, `ν(|R_{1,2} − q|³) ≥ δ ν((R_{1,2} − q)²)` and `ν((R_{1,2} − q)²) ≥ δ/N` (T, Proposition
  1.9.2).
- Under the same condition there is `δ' > 0` such that for all large `N` and all `x ≥ 0`,
  `ν(1{|R_{1,2} − x| ≥ δ'}) ≥ δ'/N` (T, Proposition 1.9.5).

Route: the first item is `x (d/dx)(E tanh²(β z √x + h)/x) < 0` at `x = q`, from 2.1. The expansions
of 2.7 hold at every `β` with an error bounded by `K(N^(−3/2) + ν(|R_{1,2} − q|³))`. Beyond the line
the solved value `(1 − 2q + r)/(1 − β²(1 − 2q + r))` of `N ν(T_{1,2}²)` is negative while the second
moment is nonnegative, so the error cannot be small. For the third item, apply 2.4 to
`ν(ε_1 ε_2) = ν(R_{1,2})` with `x ∈ [0, 1]` in place of `q`: `x` differs from `E tanh²(β z √x + h)`
by at most `K(ν(|R_{1,2} − x|) + 1/N)`. By the first item `q` is a nondegenerate solution, and it is
the only one, so `|x − q| ≤ K' (ν(|R_{1,2} − x|) + 1/N)`. If `R_{1,2}` were close to `x` outside an
event of probability `o(1/N)`, then `x` would be close to `q`, against the second item.

*Needs:* §2.1, §2.4, §2.7.

**Checks.**

- The condition is compatible with the first item: `1 − 4q + 3r ≤ 1 − 2q + r` because `r ≤ q`.
- `β = 2` with the field tending to `0`: `q → 0.5304` and `β²(1 − 2q + r) → 1.3627 > 1`. At
  `β = 0.4`, `h = 0.5` the quantity is `0.0989 < 1`.
- For `β < 1/2` the conclusion fails, since 2.3 gives `ν(|R_{1,2} − q|³) ≤ K/N^(3/2)` and 2.7 gives
  `ν((R_{1,2} − q)²) ≥ c/N`. The hypothesis fails as well: `β²(1 − 2q + r) ≤ β²`.

### Examples

- At `h = 0` and `β < 1/2`: `q = 0`, `F_N → log 2 + β²/4`, the spins are nearly independent of mean
  `0` under the Gibbs law, and `√N R_{1,2}` has variance close to `1/(1 − β²)`. The variance
  diverges at `β = 1`, the critical value.

### Dependencies

2.1 uses Mathlib and Tau Ceti only; 2.2 uses 1.1, 1.3, 2.1; 2.3 uses 1.3, 2.1, 2.2; 2.4 uses 1.1,
1.3, 2.1; 2.5 uses 1.1, 2.1, 2.3; 2.6 uses 2.1–2.5; 2.7 uses 2.1–2.4; 2.8 uses 2.1, 2.4, 2.7.

## Layer 3: exchangeable Gram arrays and the Ghirlanda–Guerra identities

In Layers 3 to 5, `H` is a separable real Hilbert space and `G` a random probability measure on `H`,
that is, a Markov kernel from a probability space `(Ω, P)` to `H`. Given `G`, `σ¹, σ², …` are
independent of law `G`, and `R_{l,l'} = σ^l · σ^{l'}`. `E⟨·⟩` is the average over both.

### 3.1 Gram arrays of random measures

Define `gramLaw P G`, the law of `(R_{l,l'})_{l,l' ≥ 1}` on `ℝ^(ℕ×ℕ)`.

- It is a probability measure, jointly exchangeable, and carried by the symmetric positive
  semidefinite arrays. Its image under a linear isometry of `H` into another Hilbert space is the
  same law.
- If `G` is almost surely carried by the unit ball, the entries lie in `[−1, 1]` almost surely.
- `overlapArrayLaw ξ κ N` is the law of the Gram array of the random measure on `ℝ^N` that the Gibbs
  law of 1.1 induces on the points `N^(−1/2) σ` of the unit sphere.

*Needs:* §1.1; Tau Ceti `TauCeti.Probability.JointlyExchangeable`; Mathlib
`ProbabilityTheory.Kernel`, `MeasureTheory.Measure.infinitePi`, `Matrix.PosSemidef`.

**Checks.**

- `G = δ_v`: every entry is `|v|²`, off the diagonal as on it.
- `G = Σ_i a_i δ_{e_i}` for an orthonormal sequence `e_i` and weights `a_i`: `R_{l,l'}` is the
  indicator that the samples `l` and `l'` fall on the same index.

### 3.2 The Dovbysh–Sudakov representation

Prove `exists_isMarkovKernel_eq_bind_map_gram`: if `ρ` is a jointly exchangeable law on `ℝ^(ℕ×ℕ)`
whose arrays are almost surely positive semidefinite, there is a random probability measure `η` on
`ℓ² × [0, ∞)` such that `ρ` is the law of `(x_l · x_{l'} + a_l 1{l = l'})_{l,l'}` for `(x_l, a_l)`
independent of law `η` (P, Theorem 1.7). So the entries off the diagonal form the Gram array of a
random measure on `ℓ²`.

Route: given `R`, let `(g_{l,i})_{l ≥ 1}`, `i = 1, 2, …`, be independent centred Gaussian sequences
of covariance `R`. The array `(g_{l,i})` is separately exchangeable, so by the Aldous–Hoover theorem
it has the law of `s(w, u_l, v_i, x_{l,i})` with independent uniform variables. By the law of large
numbers `(1/n) Σ_{i ≤ n} g_{l,i} g_{l',i} → R_{l,l'}`, and the same limit for the representation is
the integral over `v` and `x`. With `s₁(w, u, v) = ∫ s dx` and `s₂(w, u, v) = ∫ s² dx`, the array
has the law of `∫ s₁(w, u_l, v) s₁(w, u_{l'}, v) dv` off the diagonal and `∫ s₂(w, u_l, v) dv` on
it. Take `x_l = s₁(w, u_l, ·)` in `L²([0, 1])`, identified with `ℓ²`, and
`a_l = ∫ (s₂ − s₁²) dv ≥ 0`; given `w` they are independent with the same law.

*Needs:* §3.1; Tau Ceti `TauCeti.Probability.SeparatelyExchangeable.exists_map_separateArray_eq`;
Mathlib `ProbabilityTheory.multivariateGaussian`, `MeasureTheory.Lp`, `Matrix.PosSemidef`.

**Checks.**

- The identity array is exchangeable and positive semidefinite: it is `x_l = 0`, `a_l = 1`. Without
  the diagonal term it is not a Gram array of a random measure, since `x_l · x_{l'} = 0` almost
  surely for `l ≠ l'` forces `x_l = 0`.
- An infinite array is needed: the `3 × 3` matrix with `1` on the diagonal and `−1/2` off it is
  exchangeable and positive semidefinite, but the theorem would give
  `E(x_1 · x_2) = E|∫ x dη|² ≥ 0`.

### 3.3 Recovering the random measure from its array

Prove: there is a measurable map `Γ` from arrays to the probability measures on `ℓ²` such that, for
every random measure `G` on a separable Hilbert space `H`, almost surely `Γ(R)` is the image of `G`
under a linear isometry of the closed span of the support of `G` into `ℓ²`. In particular, if
`gramLaw P G = gramLaw P' G'`, every functional of the random measure that is invariant under
linear isometries has the same law for `G` and `G'` (P, Lemma 1.7, for the measure `η` of 3.2).

Route: choose `x_l ∈ ℓ²` with the Gram matrix `R`, with `x_l` in the span of the first `l` basis
vectors, by the Gram–Schmidt formulas; this is measurable in `R`. The map `σ^l ↦ x_l` extends to a
linear isometry. By the law of large numbers the empirical measures `(1/n) Σ_{l ≤ n} δ_{x_l}`
converge weakly, and `Γ(R)` is their limit.

The source states Lemma 1.7 with an orthogonal operator of `ℓ²`. A measure carried by a proper
closed subspace and its image on the whole of `ℓ²` have the same Gram array, and no orthogonal
operator maps one to the other; an isometry of the closed span does. The same statement, with the
same gap, is Lemma 4 of Panchenko's article "On the Dovbysh–Sudakov representation result"
(arXiv:0905.1524).

*Needs:* §3.1; Mathlib `MeasureTheory.ProbabilityMeasure`, `InnerProductSpace.gramSchmidt`;
Tau Ceti `TauCeti.Probability.deFinetti_empiricalMeasure`.

**Checks.**

- `G` carried by two opposite points `±v` with weights `a` and `1 − a`: `R_{1,2} = ±|v|²`, and the
  array determines `|v|` and the pair `{a, 1 − a}`, not which point has weight `a`; an isometry
  exchanges them.

### 3.4 Compactness and asymptotic Gibbs measures

- If `ρ_N` are jointly exchangeable laws of positive semidefinite arrays with entries in `[−1, 1]`,
  every subsequence has a further subsequence along which the laws of all finite blocks converge
  weakly, and the limit `ρ` is again such a law. There is a random measure `G` on the unit ball of
  `ℓ²` whose Gram array has, off the diagonal, the law `ρ` (P, Section 2.4, (2.105), and Section
  3.6, (3.80)–(3.82)).
- For `ρ_N = overlapArrayLaw ξ κ N`, a random measure obtained in this way is called an asymptotic
  Gibbs measure of the model.

Route: the product space `[−1, 1]^(ℕ×ℕ)` is compact, so its probability measures are compact for
weak convergence. Exchangeability, symmetry and positivity are closed conditions. Apply 3.2; the
bound `|x_l| ≤ 1` follows from `a_l ≥ 0` and `R_{l,l} ≤ 1`.

*Needs:* §1.1, §§3.1–3.2; Mathlib `MeasureTheory.ProbabilityMeasure`, `isCompact_univ_pi`,
`Matrix.PosSemidef`.

**Checks.**

- `ξ = 0`, `h = 0`: `R_{l,l'} → 0` for `l ≠ l'` in probability, so `G = δ_0`, although every Gibbs
  measure of 3.1 is carried by the unit sphere. The squared norm lost is the variable `a_l` of 3.2.

### 3.5 The Ghirlanda–Guerra identities

Define `GhirlandaGuerra ρ` for a law `ρ` on arrays: for every `n ≥ 1`, every bounded measurable `f`
of the entries `R_{l,l'}` with `l ≠ l' ≤ n` and every bounded measurable `ψ`,

`E f ψ(R_{1,n+1}) = (1/n) E f · E ψ(R_{1,2}) + (1/n) Σ_{l=2}^n E f ψ(R_{1,l})`

(P, (2.106)). A random measure satisfies the identities when the law of its Gram array does.

- For a jointly exchangeable law, `1` can be replaced by any `k ≤ n`, the sum being over `l ≠ k`.
- For arrays with entries in `[−1, 1]` it is enough to test monomials `f` and powers `ψ(x) = x^p`,
  `p ≥ 1`.
- The identities pass to limits of laws of finite blocks, for arrays with entries in `[−1, 1]`.

Route: the first item permutes the indices. The second is the density of polynomials in the
continuous functions on a cube and a monotone class argument. The third tests monomials.

*Needs:* §3.1; Mathlib `polynomialFunctions_closure_eq_top`,
`ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`,
`MeasureTheory.ext_of_generate_finite`.

**Checks.**

- The array constant off the diagonal, `R_{l,l'} = c`, satisfies them: both sides are `ψ(c) E f`.
- A mixture of two constants `c ≠ c'` does not: with `n = 2` and `f = ψ(R_{1,2})`, the identity
  reads `E ψ² = ½ (E ψ)² + ½ E ψ²`, so `ψ(R_{1,2})` has variance `0`.
- `n = 1`: `f` is a constant and the identity holds by exchangeability.

### 3.6 Continuity of the free-energy functional

Let `C_z` and `C_y` be continuous on `[−1, 1]`, positive definite on the unit sphere of `ℓ²` as
functions of the scalar product. For a probability measure `Γ` carried by countably many points of
the unit sphere, let `z(ρ)` and `y(ρ)` be independent centred Gaussian fields on these points of
covariances `C_z(ρ · ρ')` and `C_y(ρ · ρ')`, and let

`Φ(Γ) = E log ⟨2 cosh(z(ρ) + h)⟩_Γ − E log ⟨exp y(ρ)⟩_Γ`,

with `h` of law `κ`, `E|h| < ∞`, independent of the fields. Prove: for every `ε > 0` there are `m`
and a continuous function `F` on `[−1, 1]^(m×m)` with
`|Φ(Γ) − ⟨F((ρ^l · ρ^{l'})_{l,l' ≤ m})⟩_Γ| ≤ ε` for every such `Γ` (P, Theorem 1.3, without `h`).

Route: truncate the logarithm and the hyperbolic cosine at `a`. Uniformly in `Γ`, the error tends to
`0` as `a → ∞`, because `⟨exp y⟩` and its inverse have moments bounded through `C_y(1)`, and
`log(2 cosh(z + h)) ≤ log 2 + |z| + |h|`. Approximate the truncated logarithm by a polynomial on a
compact interval. A power of `⟨·⟩_Γ` is an average over replicas, and the expectation over `z`, `y`
and `h` of a product of bounded continuous functions of `z(ρ^l) + h` is a continuous function of the
covariance matrix `(C_z(ρ^l · ρ^{l'}))`.

*Needs:* §3.1; Mathlib `ProbabilityTheory.multivariateGaussian`,
`polynomialFunctions_closure_eq_top`.

**Checks.**

- `Γ = δ_ρ`: `Φ(Γ) = log 2 + E log cosh(√(C_z(1)) z + h)`, since `E y(ρ) = 0`.
- `C_z = C_y = 0`: `Φ(Γ) = log 2 + E log cosh h` for every `Γ`.

### Examples

- For the Sherrington–Kirkpatrick model with `β < 1/2`, 2.3 gives `R_{l,l'} → q` in probability for
  `l ≠ l'`; so the asymptotic Gibbs measure is `δ_v` with `|v|² = q`, and it satisfies the
  identities of 3.5 by the first Check there.

### Dependencies

3.1 uses 1.1; 3.2 uses 3.1 and Tau Ceti's Aldous–Hoover theorem; 3.3 uses 3.1; 3.4 uses 1.1, 3.1,
3.2; 3.5 and 3.6 use 3.1.

## Layer 4: Poisson–Dirichlet laws and Ruelle probability cascades

### 4.1 The Poisson process with intensity `ζ x^(−1−ζ) dx`

Fix `0 < ζ < 1`. Define `zetaIntensity ζ`, the measure `ζ x^(−1−ζ) dx` on `(0, ∞)`; `rankedPoints`,
the points of a counting measure in decreasing order; `zetaPointsLaw ζ`, the law of the ranked
points `u_1 > u_2 > ⋯` of a Poisson random measure of intensity `zetaIntensity ζ`; and
`poissonDirichletLaw ζ`, the law `PD(ζ)` of `(u_n/Σ_m u_m)_n` (P, Section 2.2, (2.12)–(2.16)).

- Almost surely there are infinitely many points, finitely many in `[t, ∞)` for each `t > 0`, all
  distinct, and `Σ_n u_n < ∞`. Ranking is measurable (`measurable_rankedPoints`), and the counting
  measure is `Σ_n δ_{u_n}`.
- `P(u_1 ≤ t) = exp(−t^(−ζ))` for `t > 0`.
- `E(Σ_n u_n)^a < ∞` for `0 < a < ζ` (P, Lemma 2.1), and `E|log Σ_n u_n| < ∞`.

Route: the intensity of `[t, ∞)` is `t^(−ζ)`, finite for `t > 0` and unbounded as `t → 0`. The mean
of the sum of the points below `1` is `∫_0^1 ζ x^(−ζ) dx = ζ/(1 − ζ)`. The points above `1` are
finitely many, and `E(Σ_{u_n ≥ 1} u_n)^a ≤ E Σ_{u_n ≥ 1} u_n^a = ζ/(ζ − a)`, as `a < 1`. For the
logarithm from below, `Σ_n u_n ≥ u_1`.

*Needs:* SpatialPointProcessFoundations §§5.1–5.2, §5.4; Tau Ceti
`MeasureTheory.Measure.poissonLaw`, `MeasureTheory.Measure.isPoissonRandomMeasure_poissonLaw`;
Mathlib `ProbabilityTheory.poissonMeasure`, `MeasureTheory.lintegral_withDensity_eq_lintegral_mul`.

**Checks.**

- `E(Σ_n u_n)^ζ = ∞`, since already `E u_1^ζ = ∫_0^∞ (1 − exp(−1/s)) ds = ∞`; the range of `a` is
  sharp.
- `ζ = 1`: the mean of the sum of the points below `1` is infinite, and the points are not summable.

### 4.2 Marking a Poisson process and the Bolthausen–Sznitman invariance

Let `(X, Y)` be a random pair with `X > 0`, `Y` in a standard Borel space and
`c = (E X^ζ)^(1/ζ) < ∞`, and let `(X_n, Y_n)` be independent copies, independent of `(u_n)`.

- The random sets `{(u_n X_n, Y_n)}` and `{(c u_n, Y'_n)}` have the same law, where the `Y'_n` are
  independent of each other and of `(u_n)`, with law `E[X^ζ; Y ∈ ·]/E X^ζ` (P, Theorem 2.6).
- `E log Σ_n u_n X_n = E log Σ_n u_n + (1/ζ) log E X^ζ` (P, Lemma 2.2).
- For independent centred Gaussian `g_n` of variance `v` and `t ∈ ℝ`, the sets
  `{(u_n e^{t(g_n − tζv/2)}, g_n − tζv)}` and `{(u_n, g_n)}` have the same law. So there is a random
  bijection `π` of `ℕ` for which the weights proportional to `v_n e^{t g_n}`, taken along `π` with
  the variables `g − tζv`, have the law of `(v_n, g_n)_n` (P, (2.23)–(2.26), the
  Bolthausen–Sznitman invariance of `PD(ζ)`).

Route: by the marking and mapping theorems both sets are Poisson, and the intensity of the first is
the image of `zetaIntensity ζ ⊗ law(X, Y)` under `(u, x, y) ↦ (u x, y)`. It is
`c^ζ zetaIntensity ζ ⊗ law(Y')` because the image of `zetaIntensity ζ` under `u ↦ u x` is
`x^ζ zetaIntensity ζ`. In the Gaussian case `X = e^{t(g − tζv/2)}` has `E X^ζ = 1`, and the density
`X^ζ` shifts the mean of `g` by `tζv`.

*Needs:* §4.1; SpatialPointProcessFoundations §§6.1–6.2; Tau Ceti
`TauCeti.Probability.IsPoissonRandomMeasure.exists_isMarkovKernel_marking_prod`,
`TauCeti.Probability.IsPoissonRandomMeasure.map`; Mathlib `ProbabilityTheory.gaussianReal`.

**Checks.**

- `X = x` constant: `c = x`, and the second item is the homogeneity of the logarithm.
- `X = e^{g}` with `g` of variance `v`: `(1/ζ) log E X^ζ = ζv/2`, below `log E X = v/2`, as it must
  be by Jensen's inequality for `E_g`.

### 4.3 Ruelle probability cascades

Fix `r ≥ 1` and `0 < ζ_0 < ⋯ < ζ_{r−1} < 1`. The vertices of the tree are the words of length at
most `r` in `ℕ`; the leaves are the words of length `r`. For each vertex `v` of depth `p < r` take
independent ranked points `(u_{v n})_n` of law `zetaPointsLaw ζ_p`. Define `cascadeLaw ζ`, the joint
law of these points; `cascadeWeight`, the weight `w_α = Π_{p=1}^{r} u_{α_1 … α_p}` of a leaf;
`commonDepth α β = α ∧ β`, the number of common vertices of the paths to `α` and `β`, without the
root; and `cascadeLeafLaw`, the random law `v_α = w_α/Σ_β w_β` on the leaves (P, Section 2.3,
(2.42)–(2.46)).

- Almost surely `0 < Σ_α w_α < ∞` (P, Lemma 2.4), and `E|log Σ_α w_α| < ∞`.
- Let `ω_1, …, ω_r` be independent uniform variables and `X_r = X_r(ω_1, …, ω_r)` with
  `E exp(ζ_{r−1} X_r) < ∞`; put `X_l = (1/ζ_l) log E_l exp(ζ_l X_{l+1})` for `l < r`, where `E_l`
  is the expectation in `ω_{l+1}`. For independent uniform variables
  `ω_v` at the vertices `v` other than the root,
  `E log Σ_α v_α exp X_r(ω_{α_1}, …, ω_{α_1 … α_r}) = X_0` (P, Theorem 2.9, (2.52)).
- If `X_r` is a sum of `N` copies of one function, of independent variables, then so is each `X_l`,
  and `X_0` is multiplied by `N` (P, (2.59)–(2.60)).

Route: induct on `r`, from the leaves. Given the points of depth less than `r`, the sums
`U_v = Σ_n u_{v n}` at the vertices of depth `r − 1` are independent copies of a variable with a
finite moment of order `ζ_{r−2} < ζ_{r−1}` (4.1), so 4.2 at the previous level turns the sum over
the leaves into a constant times the sum over the vertices of depth `r − 1`. The same step with
`X = U_v e^{X_{r−1}}`, after 4.2 has replaced `exp X_r` by `exp X_{r−1}` at the last level, proves
the recursion.

*Needs:* §§4.1–4.2; Mathlib `MeasureTheory.Measure.infinitePi`.

**Checks.**

- `r = 1`: the leaf law is `PD(ζ_0)`, and the second item is the second item of 4.2 minus its value
  at `X = 1`.
- `X_r` constant: every `X_l` is the same constant.
- The order `ζ_{p−1} < ζ_p` is needed: for `r = 2` and `ζ_0 ≥ ζ_1` the sum `U_v` has
  `E U_v^{ζ_0} = ∞`, and `Σ_n u_n U_n = ∞` almost surely.

### 4.4 The overlap of two leaves and the invariance of cascades

With the cascade of 4.3 and real numbers `q_0, …, q_r`, define `cascadeOverlapLaw ζ q`, the law of
the array `q_{α^l ∧ α^{l'}}` for leaves `α^l` sampled independently from `cascadeLeafLaw`. The first
two items below take `0 ≤ q_0 ≤ q_1 ≤ ⋯ ≤ q_r ≤ 1`.

- It is `gramLaw` of a random measure: for an orthonormal family `e_v` indexed by the vertices, the
  points `h_α = √q_0 e_∅ + Σ_{p=1}^r √(q_p − q_{p−1}) e_{α_1 … α_p}` satisfy
  `h_α · h_β = q_{α ∧ β}` (P, (2.61)–(2.64)).
- Let `g'(α)` be the centred Gaussian field on the leaves of covariance `q_{α ∧ β} − q_0`,
  independent of the cascade, and `b = Σ_{p=1}^{r} (q_p − q_{p−1}) ζ_{p−1}`. For `t ∈ ℝ`, for the
  weights proportional to `v_α e^{t g'(α)}`, there is a random bijection `π` of the leaves that
  preserves `∧`, such that the new weights along `π`, with the field `g' − t b` along `π`, have the
  law of `(v_α, g'(α))_α` (P, Theorem 2.11 and Lemma 2.5, for `q_0 = 0`).
- `P(α¹ ∧ α² = p) = ζ_p − ζ_{p−1}` for `0 ≤ p ≤ r`, with `ζ_{−1} = 0` and `ζ_r = 1` (P, (2.82)).

Route: write `g'(α) = Σ_p √(q_p − q_{p−1}) g_{α_1 … α_p}` with independent standard Gaussian
variables at the vertices, and apply the last item of 4.2 level by level, from the leaves to the
root: at each level the factor that is left, a power of the sum over the subtree, is a mark on the
points of the level above. For the law of the depth, the invariance says that the mean of `g'(α¹)`
for the new weights is `t b`, and by the integration by parts of 1.2 it is
`t (q_r − E q_{α¹ ∧ α²})`. So `E q_{α¹ ∧ α²} = q_r − b = Σ_p q_p (ζ_p − ζ_{p−1})` for all choices of
`q`.

*Needs:* §1.2, §3.1, §§4.2–4.3.

**Checks.**

- `r = 1`, `q_0 = 0`, `q_1 = 1`: `P(α¹ = α²) = E Σ_n v_n² = 1 − ζ_0`, the known second moment of
  `PD(ζ_0)`.
- All `q_p` equal: the array is constant and `g' = 0`.

### 4.5 The identities for cascades

Prove `ghirlandaGuerra_cascadeOverlapLaw`: for all real numbers `q_0, …, q_r`,
`cascadeOverlapLaw ζ q` satisfies the Ghirlanda–Guerra identities of 3.5 (P, Theorem 2.10, for
`0 ≤ q_0 ≤ ⋯ ≤ q_r ≤ 1`; Theorem 2.7 for `r = 1`).

Route: first let `0 ≤ q_0 < q_1 < ⋯ < q_r ≤ 1`. By the invariance of 4.4,
`E⟨f (g'(α¹) − t b)⟩_t = E⟨f g'(α¹)⟩ = 0` for `f` bounded depending on the overlaps of `n` leaves,
where `⟨·⟩_t` is the average for the new weights. Integrate the left side by parts with 1.2, for the
field `g_s` of covariance `q_{α∧β}^s` with `s ≥ 1` in place of `g'`: the result is the identity for
`ψ(x) = x^s`. By 3.5 powers are enough. For arbitrary `q`, choose such a strictly increasing `q'`;
then `q_{α ∧ β} = φ(q'_{α ∧ β})` for a function `φ` on the finite set `{q'_0, …, q'_r}`, and the
identities for `q'` with the test functions composed with `φ`, entry by entry, are the identities
for `q`.

*Needs:* §1.2, §3.5, §4.4.

**Checks.**

- `r = 1`, `q_0 = 0`, `q_1 = 1`, `n = 2`, `f = ψ(R_{1,2}) = R_{1,2}`: the identity reads
  `E Σ_n v_n³ = ½ (1 − ζ)² + ½ (1 − ζ) = (1 − ζ)(2 − ζ)/2`, the third moment of `PD(ζ)`.

### 4.6 The Poisson–Dirichlet law and the Chinese restaurant

Prove: `poissonDirichletLaw ζ` is the law `PD(ζ, 0)` of ExchangeablePartitions §3.3. Moreover, if a
random probability measure on an orthonormal sequence satisfies the Ghirlanda–Guerra identities and
`E⟨R_{1,2}⟩ = 1 − ζ` with `0 < ζ < 1`, its weights in decreasing order have the law `PD(ζ)` (P,
Theorem 2.8). (The identification with the Chinese restaurant is proved here.)

Route: let `l ∼ l'` when the samples `l` and `l'` fall on the same atom, that is `R_{l,l'} = 1`.
This is an exchangeable partition of `ℕ` without dust. The identities for `f` the indicator of a
partition of the first `n` labels and `ψ(x) = x` say that label `n + 1` joins the block of label
`1`, of size `m`, with conditional probability `((1 − ζ) + (m − 1))/n = (m − ζ)/n`. This is the
seating rule of the Chinese restaurant process with parameters `(ζ, 0)`, which determines the law of
the partition, and the ranked frequencies of the blocks are the ranked weights.

*Needs:* §3.5, §§4.1–4.2, §4.5; ExchangeablePartitions §3.1, §3.3.

**Checks.**

- The probability that the first two labels are together is `1 − ζ` in both descriptions, and the
  probability that the first three are is `(1 − ζ)(2 − ζ)/2`, as in 4.5.

### Examples

- For `r = 2` and `0 = q_0 < q_1 < q_2 = 1`, the leaves are grouped in clusters of overlap `q_1`.
  The clusters have weights `PD(ζ_0)`, two samples are in the same cluster with probability
  `1 − ζ_0`, and they coincide with probability `1 − ζ_1`.

### Dependencies

4.1 uses SpatialPointProcessFoundations §§5.1, 5.2, 5.4; 4.2 uses 4.1 and
SpatialPointProcessFoundations §§6.1, 6.2; 4.3 uses 4.1, 4.2; 4.4 uses 1.2, 3.1, 4.2, 4.3; 4.5 uses
1.2, 3.5, 4.4; 4.6 uses 3.5, 4.1, 4.2, 4.5 and ExchangeablePartitions §§3.1, 3.3.

## Layer 5: consequences of the Ghirlanda–Guerra identities

In this layer `G` is a random probability measure on the unit ball of a separable Hilbert space
whose Gram array satisfies the identities of 3.5, and `μ` is the law of `R_{1,2}`.

### 5.1 Positivity and the self-overlap

- For measurable `A ⊆ ℝ` with `μ(A) > 0`: almost surely, `G{σ : σ · σ¹ ∈ A} > 0` for `G`-almost
  every `σ¹` (P, Lemma 2.7).
- Prove `GhirlandaGuerra.ae_nonneg`: `R_{1,2} ≥ 0` almost surely (P, Theorem 2.16, Talagrand's
  positivity principle).
- Prove `GhirlandaGuerra.ae_norm_sq_eq`: with `q*` the largest point of the support of `μ`, almost
  surely `G` is carried by the sphere `|σ|² = q*` (P, Theorem 2.15).

Route: for the first item, the identities with `f = Π_{l=2}^{n} 1{R_{1,l} ∉ A}` give
`P(R_{1,l} ∉ A for 2 ≤ l ≤ n + 1) = (1 − μ(A)/n) P(R_{1,l} ∉ A for 2 ≤ l ≤ n)`, and the product of
the factors `1 − μ(A)/n` tends to `0`. For positivity let `A_n` be the event that `R_{l,l'} ∈ A` for
all `l ≠ l' ≤ n`. By the identities `P(A_n, R_{l,n+1} ∉ A) = (1/n)(1 − μ(A)) P(A_n)` for each
`l ≤ n`, so `P(A_{n+1}) ≥ μ(A) P(A_n)`. Hence `P(A_n) > 0` for every `n` when `μ(A) > 0`. With
`A = (−∞, −ε]` this contradicts `0 ≤ |Σ_{l ≤ n} σ^l|² ≤ n − n(n − 1)ε` for `n > 1 + 1/ε`. For the
self-overlap, `σ · σ' ≤ q*` for all `σ` and `σ'` in the support of `G`, because `μ((q*, ∞)) = 0`; so
`|σ|² ≤ q*`. By the first item with `A = (q* − ε, q*]` there are, for almost every `σ¹`, points `σ`
of the support with `σ · σ¹ > q* − ε`, and the Cauchy–Schwarz inequality gives `|σ¹|² ≥ q*`.

*Needs:* §3.1, §3.5; Mathlib `essSup`, `MeasureTheory.Measure.support`.

**Checks.**

- `n = 2` in the bound for `P(A_n)`: from `P(A_2) = μ(A)` and the identities,
  `P(A_3) ≥ P(A_2) − Σ_{l ≤ 2} P(A_2, R_{l,3} ∉ A) = μ(A)(1 − (1 − μ(A))) = μ(A)²`, because
  `P(A_2, R_{1,3} ∉ A) = ½ μ(A)(1 − μ(A))`.
- `G = δ_v`: `μ = δ_{|v|²}` and `q* = |v|²`.
- Without the identities positivity fails: `G = ½(δ_v + δ_{−v})`.

### 5.2 Invariance of the measure

Let `f_1, …, f_n` be bounded measurable functions, `F(σ) = Σ_{l ≤ n} f_l(σ · σ^l)` and
`F_l(σ) = F(σ) − f_l(σ · σ^l) + E f_l(R_{1,2})`. Let `B_1, …, B_k` be a partition of the ball, given
by conditions on the scalar products with `σ¹, …, σ^n`, with weights `W_j = G(B_j)`, and let
`T(W)_j = ⟨1_{B_j} e^F⟩/⟨e^F⟩`. Prove, for bounded measurable `φ`,

`E⟨φ(R^n, W)⟩ = E⟨φ(R^n, T(W)) exp(Σ_{l ≤ n} F_l(σ^l))/⟨exp F⟩^n⟩`,

where `R^n = (R_{l,l'})_{l,l' ≤ n}` and the inner averages are over `σ` (P, Theorems 2.18 and 2.19).

Route: first let `φ` depend on `R^n` only. Replace `f_l` by `t f_l` and let `φ̂(t)` be the right
side. Its derivative of order `k` is an average over `n + k` replicas of `φ` times `k` factors, each
a combination of the `f_l(R)`, with the same density. At `t = 0` the density is `1`, and the
identities of 3.5 with each index `l ≤ n`, applied to the last factor, show that the derivative
vanishes for every `k ≥ 1`. The derivative of order `k` is at most `C (n + k − 1)! (2Ln)^k/(n − 1)!`
on a bounded interval, where `L` bounds the `f_l`; by Taylor's formula `φ̂` is constant on
`[0, 1/(2Ln))`, and, repeating the argument from a point of this interval, on `[0, ∞)`. For `W`, use
`m > n` replicas with `f_l = 0` for `l > n`, and test the events that given numbers of the extra
replicas fall in each `B_j`: this produces all monomials in `W`, for any continuous function of
`R^n`.

*Needs:* §3.5; Mathlib `taylor_mean_remainder_lagrange`.

**Checks.**

- `f_l = 0` for all `l`: `T(W) = W` and both sides agree.
- `φ = φ(R^n)`, `f_1 = tψ` and `f_l = 0` for `l ≥ 2`: the derivative of the right side at `t = 0` is
  `E⟨φ (Σ_{l=2}^n ψ(R_{1,l}) + E ψ(R_{1,2}) − n ψ(R_{1,n+1}))⟩`, which is `0` by 3.5.

### 5.3 Duplication of a point of the support

Let `A = (a_{l,l'})_{l,l' ≤ n}` be in the support of the law of `R^n`, `n ≥ 2`, and
`a* = max_{l<n} a_{l,n} < q*`. Prove: for every `ε > 0` the event that `|R_{l,l'} − a_{l,l'}| < ε`
for `l, l' ≤ n`, `|R_{l,n+1} − a_{l,n}| < ε` for `l < n` and `R_{n,n+1} < a* + ε` has positive
probability. So the support of the law of `R^(n+1)` contains an array that extends `A`, in which the
point `n + 1` has the same scalar products as the point `n` with the points `1, …, n − 1` and scalar
product at most `a*` with the point `n` (P, Theorem 2.20 and Remark 2.2).

Route: suppose the probability is `0` for some `ε` with `a* + ε < q*`. Let
`B = {σ : σ · σ^n ≥ a* + ε}` and `W = G(B)`; on the event `R^n ≈ A`, `0 < W < 1` almost surely, so
for some `0 < p < p' < 1` the event `{R^n ≈ A, W ∈ (p, p')}` has probability `δ > 0`. Apply 5.2 with
the partition `{B, Bᶜ}`, `f_n = t 1{x ≥ a* + ε}` and the other `f_l` zero:
`δ ≤ e^{tγ} P(R^n ≈ A, T_t(W) ∈ (p, p'))` with `γ = P(R_{1,2} ≥ a* + ε) < 1` and
`T_t(W) = W e^t/(W e^t + 1 − W)`. Since `T_t(W) < p'` gives `W ≤ e^{−t}/(1 − p')`, and since by
assumption any two points of the support that satisfy the conditions on `σ^n` lie in each other's
set `B`, the average over `σ^n` is at most `e^{−t}/(1 − p')`. So `δ ≤ e^{−t(1−γ)}/(1 − p')` for all
`t ≥ 0`, a contradiction.

*Needs:* §§5.1–5.2; Mathlib `MeasureTheory.Measure.support`.

**Checks.**

- The array of a cascade: if `α¹ ∧ αⁿ` is the largest of the `α^l ∧ αⁿ`, a leaf `α^{n+1}` that
  leaves the path of `αⁿ` at the same vertex as `α¹`, by another child, has the properties claimed.
- `PD(ζ)` on an orthonormal sequence, `n = 2` and `A` the identity matrix: `q* = 1`, `a* = 0`, and
  the claim is that three samples fall on three different atoms with positive probability.
- `n = 2`, `G = δ_v`: `a* = q*`, so the hypothesis fails, and no pair of points of the support has
  scalar product below `q*`.

### 5.4 Ultrametricity

Prove `GhirlandaGuerra.ae_min_le`: `R_{1,2} ≥ min(R_{1,3}, R_{2,3})` almost surely (P, Theorem
2.14).

Route: otherwise the support of the law of `R³` contains an array with diagonal `q*` and entries
`a = a_{1,2} < b = a_{1,3} ≤ c = a_{2,3}`, where `c < q*`, since `c = q*` would mean `σ² = σ³` and
`a = b`. Apply 5.3 repeatedly, duplicating each of the three points: for every `m` the support
contains an array of `3m` points in three groups of `m`, with entries at most `c` off the diagonal
and equal to `a`, `b` and `c` between points of different groups. Realise it by vectors of length
`√q*` and let `σ̄_j` be the mean of the group `j`. Then `|σ̄_j|² ≤ c + (q* − c)/m` and
`σ̄_2 · σ̄_3 = c`, so `|σ̄_2 − σ̄_3|² ≤ 2(q* − c)/m`, while
`b − a = σ̄_1 · (σ̄_3 − σ̄_2) ≤ √q* (2(q* − c)/m)^(1/2)`, which tends to `0`.

*Needs:* §5.1, §5.3; Mathlib `Matrix.PosSemidef`.

**Checks.**

- For `q_0 ≤ ⋯ ≤ q_r` the array of 4.4 is ultrametric by construction: two of the three numbers
  `α ∧ β`, `α ∧ γ`, `β ∧ γ` are equal and the third is not smaller. For other levels it need not be:
  with `r = 1`, `q = (1, 0)` and the leaves `0`, `0`, `1`, the three entries are `0`, `1` and `1`.
  That array is not a Gram array, so 5.4 does not apply to it.
- The identities are used: for `G` uniform on three points of the circle at angles `0`, `π/6` and
  `π/3`, `R_{1,3} = ½ < cos(π/6) = min(R_{1,2}, R_{2,3})` with positive probability.

### 5.5 The law of one overlap determines the array

Prove `GhirlandaGuerra.gramLaw_eq`: if two random measures on unit balls satisfy the identities and
their laws of `R_{1,2}` agree, the laws of their Gram arrays agree (P, Theorem 2.13).

Route: the diagonal is the constant `q*`, determined by `μ` (5.1). Off the diagonal it is enough to
compute `P(R_{l,l'} ≥ t_{l,l'} for l < l' ≤ n)` for all thresholds `t`, by induction on `n`. Permute
the replicas so that `t_{1,n+1}` is the largest threshold for `n + 1` replicas. On the event
`R_{1,n+1} ≥ t_{1,n+1}`, ultrametricity makes `R_{l,n+1} ≥ t_{l,n+1}` equivalent to
`R_{1,l} ≥ t_{l,n+1}` for `2 ≤ l ≤ n`. So the event is the intersection of an event for `n` replicas
with `{R_{1,n+1} ≥ t_{1,n+1}}`, and the identities of 3.5 express its probability by probabilities
for `n` replicas and `μ`.

The source computes the probabilities of exact values of a discrete array, and reduces the general
case to a discrete one by 3.2. In (P, (2.116)) the conditions `R_{l,n+1} = q_{l,n+1}` are replaced
by `R_{1,l} = q_{1,l}`; when `q_{1,l} = q_{1,n+1}` this is not an equivalence, because `R_{l,n+1}`
can then be larger than both. With lower bounds the equivalence holds, and no discretisation is
needed.

*Needs:* §3.5, §5.1, §5.4; Mathlib `MeasureTheory.ext_of_generate_finite`.

**Checks.**

- `n + 1 = 3` with equal thresholds `t` and `a = μ([t, ∞))`: the event is
  `{R_{1,2} ≥ t, R_{1,3} ≥ t}`, of probability `½ a² + ½ a`. For `PD(ζ)` on an orthonormal sequence
  and `t = 1`, `a = 1 − ζ` and this is the third moment of 4.5.

### 5.6 Existence and continuity

For every probability measure `μ` on `[0, 1]` there is a random measure on the unit ball of `ℓ²`
that satisfies the identities and has `μ` as the law of `R_{1,2}`; the law of its array off the
diagonal is a continuous function of `μ` for weak convergence (P, Theorem 2.17). So `μ ↦` (law of
the array off the diagonal) is a homeomorphism from the probability measures on `[0, 1]` onto the
laws of off-diagonal arrays that satisfy the identities.

Route: for `μ` with finitely many atoms and an atom at `0`, take the cascade of 4.4 with the values
of the distribution function as `ζ_p`; if the last value `q_r` is below `1`, the array is still that
of a random measure on the ball. Such `μ` are dense. Let `μ_k → μ`; by 3.4 the laws of the arrays
have limit points, which satisfy the identities by 3.5, are carried by the unit ball, and have `μ`
as the law of one overlap. By 5.5 there is only one limit point off the diagonal.

*Needs:* §§3.4–3.5, §§4.4–4.5, §5.5.

**Checks.**

- `μ = δ_c`: the array is constant off the diagonal, and the measure is `δ_v` with `|v|² = c`.
- The diagonal is not continuous: `μ_k = (1 − 1/k) δ_0 + (1/k) δ_1 → δ_0`, but `R_{1,1} = 1` for
  every `k` and `R_{1,1} = 0` in the limit.

### Examples

- `μ = (1 − m) δ_1 + m δ_0` with `0 < m < 1` is `PD(m)` on an orthonormal sequence. `μ = δ_0` and
  `μ = δ_1` are point masses at `0` and at a unit vector.

### Dependencies

5.1 uses 3.1, 3.5; 5.2 uses 3.5; 5.3 uses 5.1, 5.2; 5.4 uses 5.1, 5.3; 5.5 uses 3.5, 5.1, 5.4;
5.6 uses 3.4, 3.5, 4.4, 4.5, 5.5.

## Layer 6: the Parisi functional and Guerra's bound

From here on `ξ` is an arbitrary mixture.

### 6.1 The Parisi functional and its representation by cascades

Define `OrderParameter`, the levels `(ζ_p)`, `(q_p)` of the Conventions, and
`OrderParameter.measure`. Put `f_r(x) = log(2 cosh x)` and, for `p = r − 1, …, 0`,
`f_p(x) = (1/ζ_p) log E exp(ζ_p f_{p+1}(x + z √(ξ'(q_{p+1}) − ξ'(q_p))))`, read as
`E f_{p+1}(x + z √(ξ'(q_{p+1}) − ξ'(q_p)))` when `ζ_p = 0`. Define (`parisiFunctional`; P,
(3.9)–(3.11), without `h`)

`𝒫(ζ) = E f_0(h + z √ξ'(0)) − ½ Σ_{p=0}^{r−1} ζ_p (θ(q_{p+1}) − θ(q_p))`.

- `𝒫(ζ)` is finite for `E|h| < ∞`, and each `f_p` is even, convex, smooth and `1`-Lipschitz.
- If `0 < ζ_0 < ⋯ < ζ_{r−1} < 1`, let `(v_α)` be the weights of the cascade of 4.3, and `z(α)` and
  `y(α)` independent centred Gaussian fields on the leaves of covariances `ξ'(q_{α ∧ β})` and
  `θ(q_{α ∧ β})`. Then
  `𝒫(ζ) = E log Σ_α v_α 2 cosh(z(α) + h) − E log Σ_α v_α exp y(α)` (P, Lemma 3.1).

Route: apply the recursion of 4.3 to each term. For the second, every step is the Gaussian
integral `(1/ζ) log E e^{ζ √v z} = ζ v/2`.

*Needs:* §1.1, §§4.3–4.4; Mathlib `ProbabilityTheory.gaussianReal`.

**Checks.**

- `r = 2`, `ζ = (0, 1, 1)`, `q = (0, q, 1)`, the point mass at `q`:
  `f_1(x) = log(2 cosh x) + ½(ξ'(1) − ξ'(q))`, and `𝒫(ζ)` is the bound of 2.2,
  `log 2 + E log cosh(h + z √ξ'(q)) + ½(ξ(1) − ξ(q) − (1 − q)ξ'(q))`.
- `β_p = 0` for `p ≠ 1`: `θ = 0` and `ξ'` is constant, so `𝒫(ζ) = log 2 + E log cosh(h + β_1 z)` for
  every `ζ`, which is `F_N` for `N ≥ 1` by 1.1.
- `β = 2`, `h = 0`, `ξ(x) = β² x²/2`: the smallest value at a point mass is `1.58479`, at
  `q = 0.5304`; with `ζ = (0.2, 1, 1)` and `q = (0, 0.6, 1)`, that is `μ = 0.2 δ_0 + 0.8 δ_{0.6}`,
  the value is `1.5826108…`, at most `1.582611`, so the infimum is not attained at a point mass.

### 6.2 Continuity of the Parisi functional

Prove `abs_parisiFunctional_sub_le`: if `F` and `F'` are the distribution functions of `ζ` and `ζ'`,
`|𝒫(ζ) − 𝒫(ζ')| ≤ (ξ''(1)/2) ∫_0^1 |F(t) − F'(t)| dt` for `E|h| < ∞`. So `𝒫(ζ)` depends only on the
measure `Σ_p (ζ_p − ζ_{p−1}) δ_{q_p}`, and `𝒫` extends uniquely to a continuous function on the
probability measures on `[0, 1]` with weak convergence; the extension attains its minimum, which is
`inf_ζ 𝒫(ζ)`. (Proved here; P, Lemma 3.4, proves the extension along sequences from 3.6.)

Route: a level with `q_{p+1} = q_p`, or with `ζ_p = ζ_{p−1}`, can be inserted or removed without
changing `𝒫`, by the semigroup property of Gaussian convolutions; so take the same `q_p` for both.
For a function `f` with `|f'| ≤ 1` and `Y = f(x + z √v)`, the derivative in `m` of
`(1/m) log E e^{mY}` is `m^(−2) Ent(e^{mY})/E e^{mY}`, which lies in `[0, v/2]` by the Gaussian
logarithmic Sobolev inequality for `e^{mY/2}`. The operators of the other levels are monotone and
commute with adding constants, hence are contractions for the supremum norm. So the first term of
`𝒫` moves, in the direction of `ζ_p`, by a factor in `[0, ½(ξ'(q_{p+1}) − ξ'(q_p))]`, and the second
by `½(θ(q_{p+1}) − θ(q_p)) = ½ ∫ t ξ''(t) dt`, in the same interval. The difference is at most
`½ ∫_{q_p}^{q_{p+1}} ξ''(t) dt`.

*Needs:* §6.1; RandomMatrices §2.2; Mathlib `MeasureTheory.ProbabilityMeasure`,
`Dense.extend`.

**Checks.**

- `ξ(x) = β² x²/2` and point masses at `0` and at `q`: the bound is `β² q/2`. At `h = 0`,
  `𝒫(δ_0) − 𝒫(δ_q) = β²(2q − q²)/4 − E log cosh(β z √q)`, which is at most `β² q/2` and at least
  `β²(2q − q²)/4 − β² q/2 = −β² q²/4`.
- For `ξ(x) = β_1² x`, `ξ'' = 0` and `𝒫` is constant, as in 6.1.

### 6.3 The perturbation

For `x = (x_p)_{p ≥ 1} ∈ [0, 3]^ℕ`, let `g_p` be independent centred Gaussian fields on the
configurations of covariance `R^p`, independent of the disorder, and `g = Σ_{p ≥ 1} 2^(−p) x_p g_p`
(P, (3.17)–(3.19)). Let `H` be a real function on the configurations, either fixed or random; a
random `H` is measurable, independent of the fields `g_p`, and has `E|log Σ_σ e^{H(σ)}| < ∞`.
Consider the Gibbs law of weight `exp(H + s g)`, with `s ≥ 0`.

- The variance of `g` is at most `3`, and
  `0 ≤ E log Σ_σ e^{H + s g} − E log Σ_σ e^H ≤ 3s²/2` (P, (3.21)).
- For fixed `H`, `φ = log Σ_σ e^{H + s g}` satisfies `Var φ ≤ 3s²`. For
  `H(σ) + Σ_i h_i σ_i` as in 1.1 with `E h² < ∞`, `Var φ ≤ N(ξ(1) + Var κ) + 3s²`.
- The Gibbs average of `g_p` satisfies, for bounded `f` of the overlaps of `n` replicas,
  `E⟨f g_p(σ¹)⟩ = s 2^(−p) x_p E⟨f (Σ_{l ≤ n} R_{1,l}^p − n R_{1,n+1}^p)⟩`.

Route: the first item is Jensen's inequality, the second is 1.4, the third is 1.2.

*Needs:* §1.1, §1.2, §1.4.

**Checks.**

- `E g² = Σ_p 4^(−p) x_p² ≤ 9 Σ_p 4^(−p) = 3`.
- `s = 0`: no perturbation, and both bounds are equalities.

### 6.4 The identities on average over the perturbation

With `φ` as in 6.3 let `v(s)` be the supremum of `E|φ − E φ|` over `x ∈ [0, 3]^ℕ`. For bounded `f`
of the overlaps of `n ≥ 2` replicas with `|f| ≤ 1` and `p ≥ 1` put

`Δ(f, n, p) = |E⟨f R_{1,n+1}^p⟩ − (1/n) E⟨f⟩ E⟨R_{1,2}^p⟩ − (1/n) Σ_{l=2}^n E⟨f R_{1,l}^p⟩|`,

and let `E_x` be the average over independent `x_p` uniform on `[1, 2]`. Prove: if `s > 0`
and `v(s) ≤ 4^(−p) s²`, then

- `E_x E⟨|g_p − E⟨g_p⟩|⟩ ≤ 2 + 48 √v(s)` (P, Theorem 3.3),
- `E_x Δ(f, n, p) ≤ (2^p/n)(2/s + 48 √v(s)/s)` (P, (3.38)).

Consequently `E_x Δ → 0` in two cases: for fixed `H`, uniformly in `N` and `H`, as `s → ∞`; and for
the model of 1.1 with `E h² < ∞` and `s_N = N^γ`, `1/4 < γ < 1/2`, as `N → ∞`. In the second case
the perturbation does not change the limit of `F_N`.

Route: for fixed `x_p` with the other parameters, `φ` and `E φ` are convex in `x_p`. Two convex
differentiable functions satisfy `|φ'(x) − ϕ'(x)| ≤ ϕ'(x + y) − ϕ'(x − y) + δ/y`, with `δ` the sum
of `|φ − ϕ|` at `x` and `x ± y` (P, Lemma 3.2); integrate over `[1, 2]` and choose `y`. This bounds
`E|⟨g_p⟩ − E⟨g_p⟩|`. The second derivative of `E φ` bounds `E⟨(g_p − ⟨g_p⟩)²⟩`. Then
`|E⟨f g_p(σ¹)⟩ − E⟨f⟩ E⟨g_p⟩| ≤ E⟨|g_p − E⟨g_p⟩|⟩`, and the last item of 6.3 turns the left side
into `s 2^(−p) x_p n Δ`.

*Needs:* §6.3; Mathlib `ConvexOn.slope_mono`, `intervalIntegral.integral_eq_sub_of_hasDerivAt`.

**Checks.**

- For the model, `v(s_N) ≤ C √N`, so `v(s_N)/s_N² ≤ C N^(1/2 − 2γ) → 0` requires `γ > 1/4`, and
  `s_N²/N → 0` requires `γ < 1/2`.
- For fixed `H`, `v(s) ≤ √3 s`, and the bound is of order `s^(−1/2)`.

### 6.5 Positivity at finite `N`

For every `ε > 0`, as `s → ∞` the supremum over `N ≥ 1` and over all functions `H` on the
configurations of `N` spins of `E_x E⟨1{R_{1,2} ≤ −ε}⟩`, for the weight `exp(H + s g)` of 6.3, tends
to `0` (P, Theorem 3.4).

Route: by contradiction and compactness. Otherwise there are `δ > 0`, `s_k → ∞`, `N_k` and `H_k`
with `E_x E⟨1{R_{1,2} ≤ −ε}⟩ ≥ δ`. Let `Δ(x) = Σ_j 2^(−j) Δ(f_j, n_j, p_j)`, with `Δ` of 6.4 and
`(f_j, n_j, p_j)` an enumeration of all monomials in the overlaps of `n_j ≥ 2` replicas and all
powers. For fixed `H`, `v(s) ≤ √3 s`, so by 6.4 each `E_x Δ(f_j, n_j, p_j)` tends to `0` uniformly
in `N` and `H`, and so does `E_x Δ(x)`, the terms being bounded by `3`. The set of `x` with
`E⟨1{R_{1,2} ≤ −ε}⟩ ≥ δ/2` has probability at least `δ/2`; by Markov's inequality it contains `x^k`
with `Δ(x^k) → 0`. By 3.4, along a subsequence the laws of the overlap arrays converge to a law `ρ`
that is, off the diagonal, the law of the Gram array of a random measure on the unit ball. Every
`Δ(f_j, n_j, p_j)` vanishes in the limit, so by 3.5 `ρ` satisfies the Ghirlanda–Guerra identities.
The event `{R_{1,2} ≤ −ε}` is closed, so its probability under `ρ` is at least `δ/2`, against 5.1.

*Needs:* §§3.4–3.5, §5.1, §6.4; Mathlib
`MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto`.

**Checks.**

- Without the perturbation the statement fails: for `H = 0`, `P(R_{1,2} ≤ −ε) > 0` at each fixed
  `N ≤ 1/ε`, and for `H` large on two opposite configurations only, `P(R_{1,2} = −1)` is near `½`
  for every `N`.

### 6.6 Guerra's bound

Prove `limsup_freeEnergy_le_parisiFunctional`: for every mixture `ξ`, every `κ` with `E|h| < ∞` and
every order parameter `ζ`, `limsup_N F_N ≤ 𝒫(ζ)` (P, Theorem 3.5, without `h`). If `ξ` is convex on
`[−1, 1]`, then `F_N ≤ 𝒫(ζ)` for every `N ≥ 1`.

Route: by 6.2 assume `0 < ζ_0 < ⋯ < ζ_{r−1} < 1`. On pairs `(σ, α)` of a configuration and a leaf,
with weights `v_α exp(Σ_i h_i σ_i)`, interpolate by 1.3 between `H(σ) + Σ_{i ≤ N} y_i(α)` at `t = 1`
and `Σ_{i ≤ N} z_i(α) σ_i` at `t = 0`, where `z_i` and `y_i` are independent copies of the fields of
6.1. By the last item of 4.3 the values at `t = 0` and `t = 1` are
`N E log Σ_α v_α 2cosh(z(α) + h)` and `N F_N + N E log Σ_α v_α e^{y(α)}`. With `a = R_{1,2}` and
`b = q_{α¹ ∧ α²}`, the derivative of `1/N` times the logarithm is
`−½ E⟨ξ(a) − ξ(b) − ξ'(b)(a − b)⟩_t`, the diagonal terms cancelling because `R_{1,1} = q_r = 1`.

If `ξ` is convex on `[−1, 1]`, the derivative is nonpositive, and `F_N ≤ 𝒫(ζ)` for every `N ≥ 1`.
In general `ξ` is convex on `[0, 1]`, so the integrand is at least `−Lε` when `a ≥ −ε`. Add the
perturbation `s_N g(σ)` of 6.3, with `s_N = N^γ` and `0 < γ < 1/2`, to the energy all along the
path, and average over `x` as in 6.5. Then 6.5, applied to the marginal on the configurations with
everything else fixed, makes the event `a < −ε` negligible. By the first item of 6.3, whose proof
by Jensen's inequality applies to these weighted sums, the perturbation changes the logarithm at
each end point by at most `3s_N²/2`, which is `o(N)`. So `limsup_N F_N ≤ 𝒫(ζ) + Lε` for every
`ε > 0`.

*Needs:* §§1.2–1.3, §§4.3–4.4, §§6.1–6.5.

**Checks.**

- `ζ` a point mass at `q` and `ξ` convex: this is 2.2.
- `N = 1`, `ξ(x) = β² x²/2`, `h = 0`: `F_1 = log 2`, and `𝒫(ζ) ≥ log 2` for every `ζ`.
- The integrand is `(β²/2)(a − b)²` for the Sherrington–Kirkpatrick model, and `(a − b)²(a + 2b)`
  for `ξ(x) = x³`, which is negative for `a < −2b`: positivity is needed.

### Examples

- For the Sherrington–Kirkpatrick model at `β = 2`, `h = 0`: every `N` satisfies
  `F_N ≤ 1.582611`, below the replica-symmetric value `1.58479`. So the conclusion of 2.3 for the
  free energy fails at `β = 2`.

### Dependencies

6.1 uses 1.1, 4.3, 4.4; 6.2 uses 6.1 and RandomMatrices §2.2; 6.3 uses 1.1, 1.2, 1.4; 6.4 uses 6.3;
6.5 uses 3.4, 3.5, 5.1, 6.4; 6.6 uses 1.2, 1.3, 4.3, 4.4, 6.1–6.5.

## Layer 7: the Parisi formula

### 7.1 The Aizenman–Sims–Starr representation

Let `E|h| < ∞`, let `x ∈ [1, 2]^ℕ` and `s_N = N^γ` with `1/4 < γ < 1/2`. Let `H'_N` be the centred
Gaussian field of covariance `N Σ_p β_p² (N/(N + 1))^(p−1) R^p`, and `⟨·⟩'` the average for the
weight `exp(H'_N + s_N g + Σ_i h_i σ_i)` on `N` spins, with `g` as in 6.3. Let `z_N(σ)` and `y_N(σ)`
be centred Gaussian fields of covariances `ξ'(R)` and `θ(R)`, independent of each other and of the
rest, and `h` of law `κ`, independent of everything. Put

`A_N(x) = E log⟨2 cosh(z_N(σ) + h)⟩' − E log⟨exp y_N(σ)⟩'`.

Prove, uniformly in `x ∈ [1, 2]^ℕ`, that the increment `E log Z_{N+1} − E log Z_N` of the perturbed
partition functions is `A_N(x) + o(1)`, and deduce `liminf_N F_N ≥ liminf_N E_x A_N(x)` (P, Theorem
3.6 and (3.73), without `h`).

Route: by the comparison of 1.3 it is enough to compare covariances up to `o(1)`. For `N` spins,
`N(1 − (N/(N + 1))^(p−1)) = p − 1 + O(p²/N)`, so `H_N` and `H'_N + y_N` have covariances that differ
by at most `C/N`. For `N + 1` spins `(σ, ε)` and `(σ', ε')` the overlap is `(N R + ε ε')/(N + 1)`,
and `(N + 1) ξ` of it is the covariance of `H'_N(σ) + ε z_N(σ)` up to `C/N`. The perturbations
differ by `s_{N+1}² − s_N² + O(s_N²/N) = O(N^(2γ−1))`. Finally `N F_N` is the sum of its increments,
and the perturbation changes `F_N` by `O(s_N²/N)`.

*Needs:* §1.1, §1.3, §1.5, §6.3.

**Checks.**

- `β_p = 0` for `p ≠ 1`: `y_N = 0`, `z_N = β_1 g`, and
  `A_N = log 2 + E log cosh(β_1 z + h) = F_{N+1}`.
- `ξ(x) = β² x²/2` and `R_{1,2}` close to `q`: the two terms are those of the increment in 2.4.
- `p = 2`: `N(1 − N/(N + 1)) = N/(N + 1)`, and `θ(x) = β_2² x²`.

### 7.2 A choice of the perturbation and the limit of the overlaps

Let `κ` have bounded support, and let `Δ_N(x) = Σ_j 2^(−j) Δ(f_j, n_j, p_j)`, with `Δ` of 6.4 for
the average `⟨·⟩'` of 7.1 and `(f_j, n_j, p_j)` an enumeration of all monomials in the overlaps of
`n_j ≥ 2` replicas and all powers. Prove:

- `E_x Δ_N(x) → 0`, and there are `x^N ∈ [1, 2]^ℕ` with `Δ_N(x^N) → 0` and
  `liminf_N A_N(x^N) ≤ liminf_N E_x A_N(x)` (P, Lemma 3.3).
- Along a subsequence that realises `liminf_N A_N(x^N)` and on which the overlap arrays of `⟨·⟩'`
  converge, the asymptotic Gibbs measure of 3.4 satisfies the Ghirlanda–Guerra identities.

Route: 6.4 applies to the field `H'_N`, whose variance is at most `N ξ(1)`. Since `|A_N(x)| ≤ c`
with `c` depending on `ξ` and `κ`, the event `{A_N(x) ≤ E_x A_N + ε}` has probability at least
`ε/(3c)`, and Markov's inequality for `Δ_N` with `ε = 2(c E_x Δ_N)^(1/2)` gives a point in both
events. In the limit every `Δ(f_j, n_j, p_j)` vanishes; apply 3.5.

*Needs:* §§3.4–3.5, §6.4, §7.1.

**Checks.**

- The choice depends on `N`, and the limit of the arrays may depend on the subsequence: only the
  inequality for `liminf` is claimed.

### 7.3 The Parisi formula

Prove `tendsto_freeEnergy`: for every mixture `ξ` and every `κ` with `E|h| < ∞`,
`lim_N F_N = inf_ζ 𝒫(ζ)`, the infimum over the order parameters of 6.1 (P, Theorem 3.1, without
`h`). It follows that:

- the limit exists for every `ξ`, and is the minimum over the probability measures on `[0, 1]` of
  the extension of 6.2;
- `(1/N) log Z_N → inf_ζ 𝒫(ζ)` in `L¹`, and almost surely when `κ` has bounded support, whatever the
  joint law of the systems of different sizes;
- for `ξ(x) = β² x²/2` with `0 ≤ β < 1/2` the limit is `rsFunctional β κ (rsOverlap β κ)`;
- writing `𝒫_b` for the functional of the mixture `(b β_p)_p` without external field,
  `lim_N (1/N) E max_σ H(σ) = lim_{b → ∞} (1/b) inf_ζ 𝒫_b(ζ)` (P, Section 1.1, for the relation
  between the maximum and the free energy).

Route: 6.6 is the upper bound. For the lower bound first let `κ` have bounded support, and take the
subsequence of 7.2, with limit array `R` and `μ` the law of `R_{1,2}`, a measure on `[0, 1]` by 5.1.
By 3.6 with `C_z = ξ'` and `C_y = θ`, `A_N(x^N)` is within `ε` of the mean of a continuous function
of finitely many overlaps, whose diagonal is `1`. Let `μ_k → μ` have finitely many atoms, including
`0` and `1`; by 5.6 the arrays of the cascades of 4.4 for `μ_k`, whose diagonal is `1`, converge to
`R`. By 6.1 the functional of 3.6 for the cascade is `𝒫(μ_k)`. So
`lim A_N(x^N) = lim_k 𝒫(μ_k) ≥ inf_ζ 𝒫(ζ)`, and 7.1 concludes. For general `κ`, truncate: `F_N` and
`𝒫(ζ)` are `1`-Lipschitz in `κ` for the Kantorovich distance, by 1.5 and because `f_0` is
`1`-Lipschitz. The corollaries use 1.4, 2.3, and
`max_σ H ≤ (1/b) log Σ_σ e^{b H} ≤ max_σ H + (N log 2)/b`.

*Needs:* §§1.4–1.5, §2.3, §3.6, §§4.4–4.5, §5.1, §5.6, §§6.1–6.2, §6.6, §§7.1–7.2; Mathlib
`MeasureTheory.measure_limsup_atTop_eq_zero`.

**Checks.**

- `β_p = 0` for `p ≠ 1`: both sides are `log 2 + E log cosh(h + β_1 z)`.
- `ξ(x) = β² x²/2`, `h = 0`: for `β < 1/2` the limit is `log 2 + β²/4 = 𝒫(δ_0)`; at `β = 2` the
  limit is at most `1.582611` and `𝒫(δ_0) = 1.69315`.
- The lower bound `inf_ζ 𝒫(ζ) ≥ log 2 + E log cosh h` follows from 1.5.

### Examples

- For `ξ` even, 1.5 proves that the limit exists without this layer; the formula identifies it. For
  `ξ(x) = x² + x³` the superadditivity of 1.5 is not available, since `ξ''(x) = 2 + 6x` is negative
  for `x < −1/3`, and the existence of the limit is part of the theorem.

### Dependencies

7.1 uses 1.1, 1.3, 1.5, 6.3; 7.2 uses 3.4, 3.5, 6.4, 7.1; 7.3 uses 1.4, 1.5, 2.3, 3.6, 4.4, 4.5,
5.1, 5.6, 6.1, 6.2, 6.6, 7.1, 7.2.

## Layer 8: generic models and universality

Write `𝒫(ξ) = inf_ζ 𝒫(ζ)` for the limit of 7.3, with `κ` fixed and `E|h| < ∞`.

### 8.1 Differentiability of the Parisi formula

Prove `exists_hasDerivAt_iInf_parisiFunctional`: for every `p ≥ 1`, `𝒫(ξ)` is differentiable in
`β_p`, and `β_p(1 − ν(R_{1,2}^p))`, for `N` spins, converges to the derivative (P, Theorem 3.7,
without `h`). So if `β_p ≠ 0` the moment `ν(R_{1,2}^p)` converges.

Route: `F_N` is convex in `β_p` (1.5), so the limit `𝒫(ξ)` is, and it has one-sided derivatives. For
a fixed `ζ` the second derivative of `𝒫(ζ)` in `β_p` is at most `d_p + c_p β_p²` with constants that
do not depend on `ζ` (P, Lemma 3.5). A convex function that is an infimum of functions with locally
bounded second derivatives is differentiable: at each point it lies below a parabola that touches it
up to an arbitrarily small error. The derivatives of convex functions converge where the limit is
differentiable, and `∂F_N/∂β_p` is in 1.5.

*Needs:* §1.5, §6.1, §7.3; Mathlib `ConvexOn.slope_mono`, `ConvexOn.monotoneOn_rightDeriv`.

**Checks.**

- `β_p = 0`: the derivative is `0`, as `𝒫(ξ)` depends on `β_p²`, and nothing is claimed about
  `ν(R_{1,2}^p)`.
- `ξ(x) = β² x²/2`, `h = 0`, `β < 1/2`: the derivative of `log 2 + β_2²/2` in `β_2` is `β_2`, so
  `ν(R_{1,2}²) → 0`, in agreement with 2.3.

### 8.2 The identities without perturbation

Let `H_{N,p}` be the term of `H` with covariance `N R^p`. Prove, for every `p ≥ 1`,
`(1/N) E⟨|H_{N,p} − E⟨H_{N,p}⟩|⟩ → 0` (P, Theorem 3.8), and hence, if `β_p ≠ 0`,
`Δ(f, n, p) → 0` for the Gibbs law of 1.1 and every bounded measurable `f` of `n` overlaps (P,
Corollary 3.2).

Route: fluctuation of `H_{N,p}` under the Gibbs law: for `β' > β_p`, the integral over `[β_p, β']`
of `(1/N) E⟨(H_{N,p} − ⟨H_{N,p}⟩)²⟩` is the increment of `∂F_N/∂β_p`, whose limit is small by 8.1.
Transfer the bound from the average over the interval to `β_p` with the derivative in `β` of
`⟨|H(σ¹) − H(σ²)|⟩`. Fluctuation of `⟨H_{N,p}⟩` over the disorder: compare the convex functions
`(1/N) log Z_N` and `F_N` of `β_p` by the inequality for convex functions in 6.4; they are close in
`L¹` by 1.4. The identities follow by 1.2 as in 6.4, divided by `N β_p`.

*Needs:* §1.2, §§1.4–1.5, §6.4, §8.1.

**Checks.**

- `β_l = 0` for `l ≠ 1` and `β_1 ≠ 0`: `R_{l,l'} → E tanh²(h + β_1 z)` in probability for
  `l ≠ l'`, and the identities hold in the limit for the array that is constant off the diagonal.
- `β_p ≠ 0` is needed: for `ξ(x) = β² x²/2`, `h = 0` and odd `p`, the symmetry `σ ↦ −σ` gives
  `ν(R_{1,2}^p) = 0`; at large `β`, where `ν(R_{1,2}²)` has a positive limit by 8.1 and 7.3, the
  identity for `p = 1`, `n = 2` and `f = R_{1,2}` would read `0 = ½ ν(R_{1,2}²)` in the limit, since
  `ν(R_{1,2} R_{1,3}) = 0`.

### 8.3 Convergence of the overlaps in generic models

Define `Mixture.IsGeneric`: the constants and the powers `x^p` with `β_p ≠ 0` span a dense subspace
of `C([−1, 1])` (P, Section 3.7, condition (G)). For a generic mixture prove:

- `Mixture.IsGeneric.exists_tendsto_overlapArrayLaw`: the laws of all finite blocks of the overlap
  array converge weakly as `N → ∞`, and the limit satisfies the Ghirlanda–Guerra identities and is
  ultrametric (P, Corollaries 3.1 and 3.3, with 5.4).
- Let `μ` be the limit of the law of `R_{1,2}`, a probability measure on `[0, 1]`. The limit of the
  arrays off the diagonal is the law attached to `μ` in 5.6, and `lim_N F_N = 𝒫(μ)`, with `𝒫`
  extended as in 6.2 (P, Corollary 3.4). So `μ` minimises `𝒫`.

Route: by 8.1 every limit point of the laws of `R_{1,2}` has the same moments of order `p` with
`β_p ≠ 0`, so genericity gives convergence. By 8.2 and density every limit point of the arrays
satisfies the identities, and 5.5 shows there is only one. For the second item, the first argument
applies also to the average `⟨·⟩'` of 7.1 with `s_N = 0`: its free energy differs from `F_N` by
`O(1/N)`, so its derivatives in `β_p` have the same limits, and by 1.2 its overlaps have the same
limit `μ`. The representation of 7.1 without perturbation, 3.6 and 6.1 then give
`E log Z_{N+1} − E log Z_N → 𝒫(μ)`, as in 7.3.

*Needs:* §§3.4–3.6, §§5.4–5.6, §§6.1–6.2, §7.1, §7.3, §§8.1–8.2.

**Checks.**

- `β_p ≠ 0` for every `p ≥ 1` is generic, by Weierstrass's theorem. By the Müntz–Szász theorem on
  `[−1, 1]`, genericity means that the sums of `1/p` over the even and over the odd `p` with
  `β_p ≠ 0` both diverge.
- The Sherrington–Kirkpatrick model is not generic: every combination of `1` and `x²` is even. At
  `h = 0` the law of `R_{1,2}` is symmetric for every `N`, so a limit other than `δ_0` violates
  positivity (5.1), and the identities fail.

### 8.4 Universality in the couplings

Let `x_{ij}`, `1 ≤ i, j ≤ N`, be independent of law `m` with mean `0`, variance `1` and
`E|x|³ < ∞`, let `b ≥ 0` and `E|h| < ∞`, and let `F_N(m)` be the free energy of the weight
`exp((b/√N) Σ_{i,j} x_{ij} σ_i σ_j + Σ_i h_i σ_i)`. Prove
`abs_integral_log_sum_exp_sub_freeEnergy_le`:
`|F_N(m) − F_N| ≤ 3 b³ E|x|³/√N`, where `F_N` is the free energy of the mixture `ξ(x) = b² x²` (P,
Theorem 3.9, due to Carmona and Hu, without `h`). So `F_N(m)` has the limit of 7.3.

Route: interpolate `√t x_{ij} + √(1 − t) g_{ij}` with `g_{ij}` standard Gaussian. For a variable of
mean `0` with a third moment and `F` with bounded second derivative,
`|E x F(x) − E x² E F'(x)| ≤ (3/2) ‖F''‖_∞ E|x|³` (P, Lemma 3.7), and for a Gaussian variable the
left side is `0`. Apply it to `F` the derivative of `log Z` in one coupling, whose second derivative
is bounded by a multiple of `(b/√N)³`, and sum over the `N²` couplings.

*Needs:* §1.1, §7.3; Mathlib `hasDerivAt_integral_of_dominated_loc_of_deriv_le`,
`taylor_mean_remainder_lagrange`.

**Checks.**

- `m` standard Gaussian: the left side is `0`.
- `N = 1`, `h = 0`: both free energies are `log 2`, because `x_{11} σ_1² = x_{11}` has mean `0`.
- `ξ(x) = b² x²` is `skMixture (√2 b)`.

### Examples

- Signs `x_{ij} = ±1` with probability `½` have `E|x|³ = 1`: the free energy of the model with
  random signs differs from that of the Gaussian model by at most `3 b³/√N`.

### Dependencies

8.1 uses 1.5, 6.1, 7.3; 8.2 uses 1.2, 1.4, 1.5, 6.4, 8.1; 8.3 uses 3.4–3.6, 5.4–5.6, 6.1, 6.2, 7.1,
7.3, 8.1, 8.2; 8.4 uses 1.1, 7.3.

## Scope and ownership

This roadmap owns the Sherrington–Kirkpatrick and mixed `p`-spin models with Ising spins, their
overlaps and free energy, with the interpolation for averages over replicas; the replica-symmetric
solution, Guerra's bounds and the cavity method; the Almeida–Thouless condition; the representation
of exchangeable Gram arrays by random measures on a Hilbert space; the Ghirlanda–Guerra identities
and their consequences; the Poisson–Dirichlet law as normalised Poisson points and the Ruelle
probability cascades; the Parisi functional and the Parisi formula.

Left to other roadmaps and to the libraries:

- spins are QuantumOptimization (§1.1), and Gibbs laws of an energy on a finite set are
  SimulatedAnnealing (§3.1); their definitions are used through Tau Ceti;
- the Gaussian interpolation formula for a test function is GaussianComparisonInequalities (§1.1);
  it is in Tau Ceti, and 1.3 extends it to averages over replicas;
- Poincaré and logarithmic Sobolev inequalities and Herbst's argument are RandomMatrices (§2.2);
- Poisson random measures with their mapping and marking theorems are
  SpatialPointProcessFoundations (§§5.1–6.2);
- exchangeable partitions, the Chinese restaurant process and the two-parameter family `PD(α, θ)`
  are ExchangeablePartitions (§§3.1, 3.3); 4.6 identifies `PD(ζ)` with `PD(ζ, 0)`;
- the Aldous–Hoover theorem is in Tau Ceti;
- the model with a constant coupling is CurieWeissModel, and the Hopfield model is
  HopfieldModelThermodynamics.

Not treated here: the fluctuations of the overlap and of the free energy (central limit theorems);
the high-temperature region up to the Almeida–Thouless line, and the failure of the
replica-symmetric formula everywhere beyond it; the uniqueness of the minimiser of the Parisi
functional and its formulation by a partial differential equation or by stochastic control; chaos in
temperature and in disorder; the Thouless–Anderson–Palmer equations at low temperature; the
structure of the Gibbs measure in pure states; spherical and vector spins; diluted models,
perceptrons and the assignment problem; dynamics and algorithms. The replica method of the physics
literature is not used.

### Related formal work

The public repository
[anhhuyalex/LML](https://github.com/anhhuyalex/LML/tree/95beb8e2dcc1974ec076c3b26cc8583b7da2293a)
(Apache-2.0; revision `95beb8e2dc`, Lean 4 with Mathlib) contains proofs of a large part of every
layer, under `LeanMachineLearning/SpinGlasses` and `LeanMachineLearning/ForMathlib/Probability`. It
can serve as a guide to proofs and as a source of code. Its definitions differ from those above, and
some of its hypotheses and constants differ from those of the sources: its form of 6.4, for example,
has the bound `15(1 + √v)/b_p` under the hypothesis `1 + √v ≤ b_p`.

- `SpinGlasses/Panchenko/Foundations` and `ForMathlib/Probability/Distributions/Gaussian` cover
  Layer 1, for mixtures without a general law of the field.
- `SpinGlasses/Talagrand/GuerraReplicaSymmetric`, `OverlapConcentration`, `CavityMethod`,
  `SpinDecorrelation`, `GaussianFluctuation`, `OverlapSecondMoments` and `BeyondATLine` cover
  2.1–2.2, 2.3, 2.4, 2.5, 2.6, 2.7 and 2.8.
- `ForMathlib/Probability/Exchangeable` covers 3.1–3.5 and 5.1–5.5, with ultrametricity in
  `GhirlandaGuerra/Ultrametricity.lean` and 5.5, by the route given above, in
  `GhirlandaGuerra/OverlapLawUniqueness.lean`. `DovbyshSudakov/DovbyshSudakovReconstruction.lean`
  contains a proof that an orthogonal operator does not suffice in 3.3.
- `ForMathlib/Probability/PointProcess/PoissonDirichlet`, `SpinGlasses/Panchenko/PoissonDirichlet`
  and `SpinGlasses/Panchenko/RuelleCascade` cover 4.1–4.5, the second statement of 4.6, and 5.6.
- `ForMathlib/Probability/Distributions/Gaussian/GramApproximation` covers 3.6.
- In `SpinGlasses/Panchenko/ParisiFormula`: `ParisiFunctional.lean` covers 6.1;
  `OverlapLawFunctional.lean` the continuous extension of 6.2, without the Lipschitz bound;
  `PerturbedFreeEnergy.lean`, `PerturbationFamily.lean` and `GaussianPerturbation.lean` cover 6.3
  and 6.4; `PositivityPrinciple.lean` covers 6.5, and `GuerraBound.lean` 6.6.
  `PerturbedIncrement.lean`, with `SpinGlasses/Panchenko/AizenmanSimsStarr`, covers 7.1;
  `PerturbedGibbsMeasures.lean` 7.2; `ParisiFormula.lean` 7.3. `ParisiDifferentiability.lean`,
  `ConcentrationAtDifferentiability.lean`, `GenericModels.lean` and `DisorderUniversality.lean`
  cover 8.1, 8.2, 8.3 and 8.4.

In Layers 6 to 8 that revision has no external field other than the term `p = 1` of the mixture.
Its universality theorem for 8.4 has the bound `|β|³ M/√N`, where `M` bounds the third absolute
moments of the couplings.

The public repository
[or4nge19/SpinGlass](https://github.com/or4nge19/SpinGlass/blob/dc1d3820af6e443c09bd1177ec3e409cf0640d5c/SpinGlass/Parisi/GuerraParisi.lean#L780-L787)
(Apache-2.0), a Lean formalization of Talagrand's books, proves in
`SpinGlass/Parisi/GuerraParisi.lean` the finite-`N` bound of 6.6 for a convex `ξ` with `ξ'(0) = 0`
and a constant field (`mixedPSpinFreeEnergy_le_parisiFunctional_of_convexOn`, and
`skFreeEnergy_le_parisiFunctional` for the Sherrington–Kirkpatrick model).

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.multivariateGaussian` (`multivariateGaussian μ S` on `EuclideanSpace ℝ ι`) and
  `ProbabilityTheory.covariance_eval_multivariateGaussian`
  (`Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`); `ProbabilityTheory.stdGaussian`;
  `ProbabilityTheory.gaussianReal`.
- `Matrix.PosSemidef` and `Matrix.PosSemidef.hadamard` (the entrywise product of positive
  semidefinite matrices is positive semidefinite).
- `MeasureTheory.Measure.infinitePi`; `ProbabilityTheory.Kernel`; `MeasureTheory.ProbabilityMeasure`
  with its topology of weak convergence, compact over a compact metrisable space
  (`Mathlib/MeasureTheory/Measure/Prokhorov.lean`).
- `Subadditive.tendsto_lim` (Fekete's lemma); `polynomialFunctions_closure_eq_top` (Weierstrass's
  theorem on an interval);
  `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints` (Stone–Weierstrass).
- `MeasureTheory.measure_limsup_atTop_eq_zero` (the first Borel–Cantelli lemma);
  `MeasureTheory.tendsto_integral_of_dominated_convergence`;
  `hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

### From Tau Ceti

- `TauCeti.spin` (`TauCeti/Combinatorics/Optimization/QuadraticBinary/Basic.lean`): `−1` on `true`,
  `1` on `false`.
- `TauCeti.gibbs`, `TauCeti.isProbabilityMeasure_gibbs`, `TauCeti.gibbs_real_singleton`
  (`TauCeti/Probability/Distributions/Gibbs/Basic.lean`): `gibbs U β` has mass proportional to
  `exp(−β U x)`; the Gibbs law of 1.1 is `gibbs (−(H + Σ_i h_i σ_i)) 1`.
- `TauCeti.Probability.integral_sub_smul_eq_sum_smul_integral_fderiv_multivariateGaussian`, Gaussian
  integration by parts; `TauCeti.Probability.hasDerivAt_integral_multivariateGaussian_interpolate`,
  the interpolation formula.
- `TauCeti.Probability.poincareInequality_stdGaussian` (constant `1`),
  `MeasureTheory.Measure.PoincareInequality.variance_le_of_lipschitzWith` and
  `MeasureTheory.Measure.LogSobolevInequality.measureReal_abs_sub_integral_ge_le_of_lipschitzWith`
  (a `K`-Lipschitz function deviates from its mean by `t` with probability at most
  `2 exp(−t²/(2CK²))`) (`TauCeti/Probability/Concentration/Poincare/`);
  `TauCeti.Probability.efronStein`.
- `TauCeti.Probability.JointlyExchangeable`
  (`TauCeti/Probability/Exchangeability/Arrays/Basic.lean`) and
  `TauCeti.Probability.SeparatelyExchangeable.exists_map_separateArray_eq`, the Aldous–Hoover
  representation of a separately exchangeable array with standard Borel values;
  `TauCeti.Probability.deFinetti_empiricalMeasure`.
- `MeasureTheory.Measure.poissonLaw`, `MeasureTheory.Measure.isPoissonRandomMeasure_poissonLaw`,
  `TauCeti.Probability.IsPoissonRandomMeasure.map` and
  `TauCeti.Probability.IsPoissonRandomMeasure.exists_isMarkovKernel_marking_prod`
  (`TauCeti/Probability/PointProcess/Poisson/`).

### From TauCetiRoadmap.SimulatedAnnealing and TauCetiRoadmap.QuantumOptimization

- SimulatedAnnealing §3.1, the Gibbs law of an energy on a finite set; QuantumOptimization §1.1,
  spins.

### From TauCetiRoadmap.RandomMatrices

- §2.1, the Efron–Stein inequality.
- §2.2, the logarithmic Sobolev inequality `Ent(f²) ≤ 2 ∫ |∇f|²` for the standard Gaussian measure
  and its consequence for Lipschitz functions.

### From TauCetiRoadmap.SpatialPointProcessFoundations

- §§5.1–5.2, existence, uniqueness and Laplace functional of the Poisson random measure with a given
  σ-finite intensity; §5.4, simplicity for a diffuse intensity.
- §§6.1–6.2, the mapping and marking theorems.

### From TauCetiRoadmap.ExchangeablePartitions

- §3.1, the seating rule `FollowsSeating` with parameters `(α, θ)` and the uniqueness of the law
  that follows it (`existsUnique_restaurant`).
- §3.3, `PD(α, θ)` and `restaurant_paintbox`: it is the law of the ranked block frequencies.

## References

- D. Panchenko, *The Sherrington–Kirkpatrick Model*, Springer Monographs in Mathematics, Springer,
  2013, doi:10.1007/978-1-4614-6289-7. Used: Chapter 1, Lemmas 1.1, 1.2 and 1.7, Theorems 1.1, 1.2,
  1.3 and 1.7; Chapter 2, Lemmas 2.1, 2.2, 2.4, 2.5 and 2.7, Theorems 2.6–2.11 and 2.13–2.20;
  Chapter 3, Lemmas 3.1–3.5 and 3.7, Theorems 3.1–3.9, Corollaries 3.1–3.4.
- D. Panchenko, On the Dovbysh–Sudakov representation result, *Electronic Communications in
  Probability* 15 (2010), 330–338, arXiv:0905.1524. Used: Lemma 4, in 3.3.
- M. Talagrand, *Mean Field Models for Spin Glasses. Volume I: Basic Examples*, Ergebnisse der
  Mathematik und ihrer Grenzgebiete 54, Springer, 2011, doi:10.1007/978-3-642-15202-3. Used: Chapter
  1, Theorems 1.3.7 and 1.3.9, Lemma 1.3.11, Section 1.4 up to Theorem 1.4.10 and Theorem 1.4.15,
  Section 1.6, Theorems 1.7.1, 1.7.7 and 1.7.11, Section 1.8, Lemma 1.9.3 and Propositions 1.9.2 and
  1.9.5; Proposition A.14.1.
