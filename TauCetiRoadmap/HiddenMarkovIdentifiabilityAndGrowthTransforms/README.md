# Roadmap: hidden Markov identifiability and growth transforms

**Summary.** This roadmap continues the theory of hidden Markov models with finitely many hidden
states, in the setting and with the definitions of the roadmap HiddenMarkovModels: a model has an
initial law, a transition law for each state and an emission density for each state, and its
likelihood, smoothing laws, expected counts and Baum–Welch update are the ones defined there. It
proves four kinds of results.

- *Growth transforms.* For a polynomial with nonnegative coefficients on a product of simplices,
  the Baum–Eagon transform (multiply each coordinate by the partial derivative in it and
  renormalize each block) maps the product of simplices into itself, does not decrease the
  polynomial, and leaves its value unchanged only at a fixed point. At a point with all
  coordinates positive, the fixed points are exactly the critical points of the polynomial on
  the product of simplices.
- *Baum–Welch as a growth transform.* The likelihood of a model with finite state space, as a
  polynomial in the initial, transition and emission parameters, satisfies the Baum–Eagon
  identity: each parameter times the partial derivative in it is the likelihood times the
  expected count of that parameter. Hence, on a finite alphabet, a model is a Baum–Welch update of
  another exactly when its parameters are the growth transform of the other's wherever the
  block total is not zero, and a model with emission mass functions and no zero parameter is a
  fixed point of Baum–Welch exactly when it is a critical point of the likelihood.
- *Posterior decoding.* When the likelihood is positive, the expected number of wrongly decoded
  states of a decoding, under the conditional law of the hidden path, is the sum over the times
  of one minus its smoothing probability; a decoding minimizes it exactly when it picks at each
  time a state of largest smoothing probability, with no positivity hypothesis.
- *The law of the observations.* On `r` states, every finite submatrix of the Hankel matrix of
  word probabilities has rank at most `r`; two models on `r` and `r'` states whose likelihoods
  agree at all horizons up to `r + r' − 2` agree at all horizons; and if the initial law of a
  model with emission mass functions on a finite alphabet has full support, its transition
  matrix is invertible and its emission rows are linearly independent, then the law of its
  first three observations determines the model, among all models on the same states, up to a
  relabelling of the states.

Layer 1 is about polynomials only. Layer 2 uses Layer 1 and the definitions of
HiddenMarkovModels. Layer 3 uses the smoothing laws of HiddenMarkovModels and not Layers 1–2.
Layer 4 uses the forward variable and likelihood of HiddenMarkovModels and none of Layers 1–3.
The roadmap feeds the identifiability hypothesis of consistency theorems for maximum likelihood
estimation in hidden Markov models.

## Conventions

- **Models.** `S` is a finite type of hidden states and `Y` a measurable space of observations.
  A model is a term `M : HMM S Y` of HiddenMarkovModels 1.1, with fields `init : PMF S`,
  `trans : S → PMF S`, a reference measure and emission densities `dens : S → Y → ℝ≥0`; the
  models `ofPMF init trans emit` have counting reference measure and `dens s v = emit s v`.
  The joint density, forward and backward variables, `likelihood`, `smooth`, `smoothPair`,
  `transCount`, `emitCount` and `IsBaumWelchStep` are copied verbatim from HiddenMarkovModels
  (its 1.1, 2.1, 3.1, 3.2 and 5.2), with their values in `ℝ≥0∞`. A horizon `n` means the times
  `0, …, n`; observation sequences are `y : ℕ → Y`.
- **Arithmetic.** In `ℝ≥0∞`, `0 / 0 = 0`; so where the likelihood is `0`, all smoothing laws
  and expected counts are `0` and every model is a Baum–Welch update. On a finite state space
  the likelihood and the counts are finite, and `toReal` loses nothing.
- **Products of simplices.** A block map `b : σ → ι` on a finite type `σ` of coordinates
  partitions the coordinates; `ProdSimplex b` is the set of `x : σ → ℝ` with `x j ≥ 0` and with
  sum `1` over the block of every coordinate. A polynomial is an `MvPolynomial σ ℝ`; its partial
  derivatives are Mathlib's `MvPolynomial.pderiv`, evaluated with `MvPolynomial.eval`.
- **The growth transform.** `blockTotal P b x j` is `∑ x k * ∂P/∂x_k (x)` over the block of `j`,
  and `growthTransform P b x j` is `x j * ∂P/∂x_j (x) / blockTotal P b x j` when that total is
  not `0`, and `x j` when it is `0`. The quotient alone has no value where the total vanishes;
  keeping `x` there makes the transform a map of the whole product of simplices.
- **Parameters of a model.** `Param S Y = S ⊕ (S × S) ⊕ (S × Y)` has one variable per initial
  probability, transition probability and emission value; `paramBlock` sends them to the
  initial block, the transition row of `s` and the emission row of `s`; `params M` is the
  parameter vector of `M` in `ℝ`. For `M = ofPMF init trans emit` on a finite alphabet,
  `params M` lies in `ProdSimplex paramBlock`.
- **Critical points.** A point `x` of the product of simplices is critical for `P` if
  `∑ j, d j * ∂P/∂x_j (x) = 0` for every `d` whose sum over every block is `0`, that is, the
  derivative of `P` at `x` vanishes along the affine hull of the product of simplices.

## Layer 1: growth transforms of polynomials on products of simplices

### 1.1 The growth inequality

Let `P` have nonnegative coefficients and let `x ∈ ProdSimplex b`. Prove
(`eval_le_eval_growthTransform`) that `growthTransform P b x ∈ ProdSimplex b`, that
`P(x) ≤ P(growthTransform P b x)`, and that `P(growthTransform P b x) = P(x)` implies
`growthTransform P b x = x`.

Route. Write `P = ∑_m c_m x^m` with `c_m ≥ 0` (`MvPolynomial.as_sum`) and `w_j = x_j ∂P/∂x_j (x)`.
By `MvPolynomial.pderiv_monomial`, `w_j = ∑_m c_m m_j x^m` for every `x`, so `w_j ≥ 0`, and
`T = growthTransform P b x` lies in the product of simplices: a block of positive total sums to
`1`, a block of total `0` is that of `x`. If `P(x) = 0`, every term `c_m x^m` is `0`, so every
`w_j` and every block total is `0` and `T = x`; all three claims hold. Let `P(x) > 0` and let
`A` be the set of monomials with `c_m x^m > 0`. For `m ∈ A` and `m_j > 0`, `x_j > 0` and
`w_j ≥ c_m m_j x^m > 0`, so the block of `j` has positive total and `T_j > 0`; hence `T^m > 0`.
With the weights `p_m = c_m x^m / P(x)` on `A`, which sum to `1`, concavity of `log`
(`ConcaveOn.le_map_sum` with `strictConcaveOn_log_Ioi`) gives

    log P(T) − log P(x) ≥ log ∑_{m ∈ A} p_m T^m / x^m ≥ ∑_{m ∈ A} p_m ∑_j m_j (log T_j − log x_j)
                        = (1 / P(x)) ∑_j w_j (log T_j − log x_j),

where `j` ranges over the coordinates with `w_j > 0`, at which `x_j > 0` and `T_j > 0`. Group
the last sum by blocks. On a block of total `W > 0`, `T_j = w_j / W`, and
`∑ w_j log T_j ≥ ∑ w_j log y_j` for every `y` in the simplex of the block with `y_j > 0` where
`w_j > 0` (Gibbs' inequality, which is `ConcaveOn.le_map_sum` for `log` with the weights
`w_j / W` applied to `y_j W / w_j`); taking `y = x` the block contributes a nonnegative amount.
A block of total `0` contributes nothing. So `P(T) ≥ P(x)`. If `P(T) = P(x)`, every block of
positive total contributes `0`, so `x` attains equality in Gibbs' inequality, and by
`StrictConcaveOn.map_sum_eq_iff` the ratios `x_j W / w_j` are all equal on the `j` with
`w_j > 0`; summing, `x_j = w_j / W = T_j` there. For `j` with `w_j = 0` in a block of positive
total, `T_j = 0`, and `x_j = 0` because the `x_k` with `w_k > 0` already sum to `1`. So `T = x`.
(Baum and Sell 1968, Theorem 9, p. 224, for nonnegative coefficients, the transform of `P`
itself and the points `t T + (1 − t) x` with `0 < t ≤ 1`, at the points where the transform is
defined; on p. 217 they attribute the homogeneous case to Baum and Eagon 1967. The argument above is the auxiliary-function
proof of Baum's inequality in HiddenMarkovModels 5.1, carried out for monomials in place of state
paths. Proved here.)

**Checks.**

- `P = x₁ + x₂²` on the simplex `x₁ + x₂ = 1`, which is not homogeneous: from `(3/5, 2/5)` the
  transform is `(15/23, 8/23)` and `P` rises from `19/25` to `409/529`; `(1/2, 1/2)` is a fixed
  point, where `P = 3/4` is the minimum of `P` on the simplex.
- Nonnegative coefficients are needed: `P = −x₁x₂² + x₁²x₂²/2` at `(3/4, 1/4)` has transform
  `(1/6, 5/6)`, inside the simplex, and `P` falls from `−15/512` to `−275/2592`.
- A block of total `0`: for `P = x₁` with blocks `{1, 2}` and `{3, 4}`, the second block has total
  `0` and is kept, whatever `x₃, x₄` are; a definition with the quotient alone would give `0/0`
  there and leave the simplex.
- `P = 0`: every point is fixed and every inequality is an equality.

*Needs:* Mathlib `MvPolynomial.as_sum`, `MvPolynomial.pderiv_monomial`, `MvPolynomial.eval_eq`,
`ConcaveOn.le_map_sum`, `StrictConcaveOn.map_sum_eq_iff`, `strictConcaveOn_log_Ioi`.

### 1.2 Fixed points in the interior are the critical points

Let `P` have nonnegative coefficients and let `x ∈ ProdSimplex b` have all coordinates positive.
Prove (`growthTransform_eq_self_iff`) that `growthTransform P b x = x` if and only if `x` is a
critical point of `P` on the product of simplices.

Route. Write `g_j = ∂P/∂x_j (x) ≥ 0` (nonnegative coefficients and `x ≥ 0`). The point is
critical if and only if `g` is constant on each block: take `d = e_j − e_k` for `j`, `k` in one
block, and conversely `∑ d_j g_j = ∑_blocks c ∑_block d_j = 0`. If `g = c` on the block of `j`,
the block total is `c ∑ x_k = c`; for `c > 0`, `T_j = x_j c / c = x_j`, and for `c = 0` the
block is kept. Conversely let `T = x`. On a block of total `W > 0`, `x_j g_j / W = x_j` with
`x_j > 0` gives `g_j = W` for all `j` in the block. On a block of total `0`, `∑ x_k g_k = 0` with
`x_k > 0` and `g_k ≥ 0` gives `g_k = 0`. In both cases `g` is constant on the block. (Baum and
Sell 1968, p. 219, the remark after the Corollary there, for homogeneous polynomials with
positive coefficients. Proved here.)

**Checks.**

- Positive coordinates are needed: `P = x₁ + 2x₂` at `(1, 0)` has block total `1` and transform
  `(1, 0)`, but the derivative along `(−1, 1)` is `1`; the maximum of `P` on the simplex is at
  `(0, 1)`.
- Nonnegative coefficients are needed: `P = x₁ − x₂` at `(1/2, 1/2)` has block total `0`, so the
  point is fixed, while the derivative along `(−1, 1)` is `−2`.
- The block sums `1` are needed: for `P = x₁ + x₂` at `(1, 1)` (block sum `2`) the gradient
  `(1, 1)` is constant, while the transform is `(1/2, 1/2)`.

*Needs:* 1.1 (the definitions); Mathlib `MvPolynomial.pderiv`.

### Examples

The polynomial `x₁ + x₂²` on a segment; a product of two simplices with a polynomial that does not
involve one of the blocks; and the likelihood polynomials of Layer 2.

### Dependencies

Layer 1 uses Mathlib's multivariate polynomials, their partial derivatives and Jensen's
inequality for `log` with its equality case.

## Layer 2: the likelihood as a polynomial and the Baum–Welch update

Throughout this layer `S` is finite; `[DecidableEq Y]` is assumed for the emission counts, and
`Y` is finite where `IsBaumWelchStep` appears.

### 2.1 The Baum–Eagon identity

Define `likelihoodPoly y n : MvPolynomial (Param S Y) ℝ` as the sum over the state records
`x : Fin (n + 1) → S` of the monomials

    X(init, x 0) · X(emit, x 0, y 0) · ∏ t < n, X(trans, x t, x (t+1)) · X(emit, x (t+1), y (t+1)),

and `expectedCount M y n` as `smooth M y n 0 s` at the initial variable of `s`,
`transCount M y n s s'` at the transition variable `(s, s')` and `emitCount M y n s v` at the
emission variable `(s, v)`. Prove (`params_mul_pderiv_likelihoodPoly`) that for every model `M`:

- `eval (params M) (likelihoodPoly y n) = (likelihood M y n).toReal`;
- for every variable `j`, `params M j * ∂(likelihoodPoly y n)/∂j (params M)` equals
  `(likelihood M y n).toReal * (expectedCount M y n j).toReal`.

The emission densities need not sum to `1`, and zero parameters are allowed.

Route. The value of a monomial at `params M` is the joint density of its path
(HiddenMarkovModels 1.1), so the first item is `forward_eq_tsum` of HiddenMarkovModels 2.1
summed over the last state. For the second, `θ_j ∂(θ^m)/∂θ_j = m_j θ^m`, where `m_j` is the
number of occurrences of the variable `j` in the monomial of the path `x`: the indicator that
`x 0 = s`, the number of `t < n` with `(x t, x (t + 1)) = (s, s')`, or the number of `t ≤ n`
with `x t = s` and `y t = v`. So the left side is the sum of the joint densities times these
numbers. On the other side, for `t ≤ n`, the sum of the joint densities of the paths with
`x t = s` is `forward M y t s * backward M y t (n − t) s`: the paths split at time `t` into a
part up to time `t`, whose sum is `forward M y t s` by `forward_eq_tsum`, and a part after `t`,
whose sum is `backward M y t (n − t) s` by induction on `n − t` from the recursion defining
`backward`; likewise the sum over the paths with `(x t, x (t + 1)) = (s, s')`, `t < n`, is the
numerator of `smoothPair`. If the likelihood is positive, dividing by it gives the counts; if it
is `0`, every joint density is `0` and both sides vanish. (The identity is the multiplicative
form of Fisher's identity for the complete-data likelihood. Proved here.)

**Checks.**

- The example model `E` of HiddenMarkovModels (two states, `init = (1/2, 1/2)`,
  `trans 0 = (3/4, 1/4)`, `trans 1 = (1/4, 3/4)`, emission laws `(3/4, 1/4)` and `(1/4, 3/4)`)
  along `y = (a, a, b)` with `n = 2`: the likelihood polynomial at `params E` is `15/128`, its
  partial derivatives are `(3/16, 3/64)` in the initial variables, `(21/128, 15/64; 3/64, 7/128)`
  in the transition variables and `(31/128, 3/16; 27/128, 3/32)` in the emission variables. So
  `trans 0 0 · ∂ = 3/4 · 21/128 = 63/512 = 15/128 · 21/20`, the likelihood times the transition
  count of HiddenMarkovModels 5.2, and `emit 0 a · ∂ = 93/512 = 15/128 · 31/20`.
- At `n = 0` no transition variable occurs: all transition partials are `0`, and so are the
  transition counts.
- Likelihood `0`: with `init = pure 0`, emission laws `pure a` and `pure b`, `y 0 = b` and
  `n = 0`, the partial derivative in the initial variable of state `1` is `1`, while the
  parameter is `0`, so the product is `0 = 0 · smooth`.
- The identity multiplies by the parameter: the partial derivative itself is not the count
  (`21/128 ≠ 15/128 · 21/20`).

*Needs:* HiddenMarkovModels 1.1, 2.1 (`forward_eq_tsum`), 3.1 (the recursion of `backward`),
3.2 and 5.2 (the definitions); Mathlib `MvPolynomial.pderiv_monomial`, `MvPolynomial.eval_eq`,
`ENNReal.toReal_sum`.

### 2.2 Baum–Welch updates are growth transforms

Let `Y` be finite. Prove (`isBaumWelchStep_iff_growthTransform`) that for all models `M`, `M'`
on `S` and `Y`, `IsBaumWelchStep M M' y n` holds if and only if
`params M' j = growthTransform (likelihoodPoly y n) paramBlock (params M) j` for every variable
`j` whose block total `blockTotal (likelihoodPoly y n) paramBlock (params M) j` is not `0`.

Route. By 2.1 the block totals are the likelihood times the row totals of the counts in
`IsBaumWelchStep`: `∑ smooth M y n 0 s₀`, `∑ transCount M y n s s''` and
`∑ emitCount M y n s v'`. If a block total is `0`, either the likelihood or the row of counts is
`0`, and the equation of `IsBaumWelchStep` for that row reads `0 = 0`. If it is positive, the
equation `params M' j · (row total) = (count j)` is, after multiplying by the likelihood and
using 2.1, `params M' j · blockTotal = params M j · ∂_j`, that is, `params M' j` is the growth
transform. All quantities are finite, so the equations in `ℝ≥0∞` and in `ℝ` agree. (Baum and
Sell 1968, §3, for the transform. Proved here.)

**Checks.**

- In `E` along `(a, a, b)` the growth transform is `init' = (4/5, 1/5)`,
  `trans' 0 = (21/31, 10/31)`, `trans' 1 = (2/9, 7/9)`, emission laws `(31/39, 8/39)` and
  `(3/7, 4/7)`: the unique update listed in HiddenMarkovModels 5.2. The initial block total is
  `15/128`, the likelihood.
- At `n = 0` every transition block has total `0`, so every transition law is allowed in an
  update, as HiddenMarkovModels says for `transCount` at `n = 0`.
- If the likelihood of `M` is `0`, every block total is `0` and every model is an update.

*Needs:* 1.1 (the definitions), 2.1; HiddenMarkovModels 5.2 (`IsBaumWelchStep`).

### 2.3 Fixed points of Baum–Welch are the critical points of the likelihood

Let `Y` be finite with the discrete measurable structure and `M = ofPMF init trans emit` with
`init s ≠ 0`, `trans s s' ≠ 0` and `emit s v ≠ 0` for all `s`, `s'`, `v`. Prove
(`isBaumWelchStep_self_iff_critical`) that `IsBaumWelchStep M M y n` holds if and only if
`params M` is a critical point of `likelihoodPoly y n` on `ProdSimplex paramBlock`.

Route. `params M` lies in the product of simplices (the laws sum to `1`) and has all coordinates
positive. By 2.2 with `M' = M`, `M` is an update of itself if and only if `params M` agrees with
its growth transform on the blocks of positive total, which is `growthTransform = params M`
since the transform keeps the other blocks; 1.2 identifies this with criticality. (Baum and Sell
1968, p. 219, for the growth transform of a homogeneous polynomial. Proved here.)

**Checks.**

- The uniform model `U` (all probabilities `1/2`) along `(a, b)` with `n = 1` is its own
  update: the partial derivatives are `1/4` in both initial variables, `1/8` in all transition
  variables and `1/4` in all emission variables, constant on each block.
- `U` along `(a, a)` is not its own update (the update has emission laws `pure a`), and the
  emission partials `(1/2, 0)` are not constant on the emission blocks.
- The hypothesis of no zero parameter is needed: the one-state model with emission law `pure a`, observed at
  `y 0 = a` with `n = 0`, is its own update, while its emission partials are `(1, 0)`; the
  likelihood increases along the direction that moves mass to `a`, which leaves the simplex.

*Needs:* 1.2, 2.2.

### Examples

The model `E` along `(a, a, b)` and its update; the uniform model as a fixed point along `(a, b)`
and as a moving point along `(a, a)`; models with zero transition probabilities, whose zero
parameters every growth transform keeps at zero.

### Dependencies

Layer 2 uses Layer 1, the definitions and `forward_eq_tsum` of HiddenMarkovModels, and Mathlib's
partial derivatives of multivariate polynomials.

## Layer 3: posterior decoding

Throughout this layer `S` is finite with decidable equality.

### 3.1 The expected Hamming loss

Define `expectedHamming M y n d`, for a decoding `d : ℕ → S`, as the sum over the state records
`x : Fin (n + 1) → S` of `jointDensity M x y n` times the number of `t ≤ n` with `x t ≠ d t`,
divided by `likelihood M y n`: the conditional expectation, given the observations, of the number
of times at which `d` differs from the hidden path (`0` when the likelihood is `0`). Prove (`expectedHamming_eq`) that if
`likelihood M y n ≠ 0` then

    expectedHamming M y n d = ∑ t ≤ n, (1 − smooth M y n t (d t)).

Route. Exchange the sums: the count is `∑_t [x t ≠ d t]`, and for fixed `t` the sum of
`jointDensity` over the paths with `x t ≠ d t`, divided by the likelihood, is
`1 − smooth M y n t (d t)`,
because the sum over the paths with `x t = s` is `smooth M y n t s` (the splitting of 2.1) and
the sum over all paths is `1` when the likelihood is positive and finite (`forward_eq_tsum`).
(Rabiner 1989, Section III-B, the sentence before (26): choosing the individually most likely
states maximizes the expected number of correct states. Proved here.)

**Checks.**

- The hypothesis is needed: with the likelihood-`0` model of 2.1 at `n = 0`, the left side is
  `0` and the right side is `1`.
- On three states with one symbol, `init = (3/7, 4/7, 0)`, `trans 0 = pure 0`,
  `trans 1 = (0, 1/2, 1/2)`, `trans 2 = pure 2` and `n = 1`, the smoothing laws are
  `(3/7, 4/7, 0)` and `(3/7, 2/7, 2/7)`; the decoding `(1, 0)` has expected loss
  `2 − 4/7 − 3/7 = 1` and the decoding `(0, 0)` has `8/7`.

*Needs:* HiddenMarkovModels 1.1, 2.1 (`forward_eq_tsum`), 3.1, 3.2 (the definitions); the
splitting of the paths in the route of 2.1.

### 3.2 Posterior decoding minimizes the expected Hamming loss

Prove (`isLeast_expectedHamming_iff`) that `expectedHamming M y n d` is the least value of
`expectedHamming M y n` over all decodings if and only if `smooth M y n t s ≤ smooth M y n t (d t)`
for every `t ≤ n` and every `s`. No hypothesis on the likelihood is needed.

Route. If the likelihood is `0`, every `expectedHamming` value is `0` and every smoothing law is
`0`, so both sides hold. Otherwise, by 3.1 the loss is a sum of terms each depending on `d t`
alone, and `1 − a` is antitone on `[0, 1]`, where the smoothing probabilities lie. (Rabiner 1989,
Section III-B, (26)–(29). Proved here.)

**Checks.**

- In the three-state example of 3.1 the posterior decoding is `(1, 0)`, of loss `1`, the least
  of the nine values; its joint density is `0`, since `trans 1 0 = 0`. The only Viterbi path is
  `(0, 0)`, of joint density `3/7` and loss `8/7` (Rabiner 1989, Section III-B, the first
  paragraph after (29), on decodings of probability zero).
- Ties: in the uniform model every decoding minimizes the loss.

*Needs:* 3.1.

### Examples

The three-state model of 3.1; the example model `E` along `(a, a, b)`, whose smoothing laws
`(4/5, 1/5)`, `(3/4, 1/4)`, `(2/5, 3/5)` give the posterior decoding `(0, 0, 1)`.

### Dependencies

Layer 3 uses the smoothing laws of HiddenMarkovModels and `forward_eq_tsum`.

## Layer 4: the law of the observations

### 4.1 The Hankel rank

Define `wordProb M w` for a list `w` of observations as `1` for the empty list and as
`likelihood M y (w.length − 1)` for a nonempty list, `y` being the sequence that lists `w` (padded
with its first letter after its end). For a model with emission mass functions this is the
probability that the first observations spell `w`. Prove (`rank_hankel_le`) that for finite
families `u : I → List Y` and `v : J → List Y` the real matrix
`(i, j) ↦ (wordProb M (u i ++ v j)).toReal` has rank at most the number of states.

Route. For a word `u`, let `γ_u s` be the density of `u` jointly with the state `s` at the
time after `u`: `γ_[] = init`, and `γ_(u ++ [a]) s' = ∑_s γ_u s · dens s a · trans s s'`. For a
word `v`, let `δ_v s` be the density of `v` starting in state `s`: `δ_[] = 1`, and
`δ_(a :: v) s = dens s a · ∑_s' trans s s' · δ_v s'`. By induction on `u`, using the recursion of
`forward`, `wordProb M (u ++ v) = ∑_s γ_u s · δ_v s` (the transition rows sum to `1`, which gives
`δ_[] = 1`). So the matrix is a product of an `I × S` and an `S × J` matrix, of rank at most
`card S` by `Matrix.rank_mul_le_left` and `Matrix.rank_le_card_width`. (Faigle and Schönhuth
2011, Section 2, (10)–(12), for the row and column spaces of the Hankel matrix and the dimension
of a process. Proved here.)

**Checks.**

- In `E`, the submatrix on the words `[]`, `[a]` is `(1, 1/2; 1/2, 9/32)`, of determinant
  `1/32 ≠ 0` and rank `2`.
- A one-state model has Hankel rank `1`: `wordProb (u ++ v) = wordProb u · wordProb v`.

*Needs:* HiddenMarkovModels 2.1 (the definitions); Mathlib `Matrix.rank_mul_le_left`,
`Matrix.rank_le_card_width`.

### 4.2 Equivalence is decided by short words

Let `M` and `M'` be models on finite state spaces with `r` and `r'` states and the same
observation space. Prove (`likelihood_eq_of_forall_le`) that if
`likelihood M y n = likelihood M' y n` for all `y` and all `n ≤ r + r' − 2`, then it holds for
all `y` and all `n`.

Route. Work in `V = ℝ^(S ⊕ S')` with the vectors `Γ_u = (γ_u, γ'_u)` of 4.1 and the linear form
`φ(a, a') = ∑ a − ∑ a'`, so that `φ(Γ_u) = wordProb M u − wordProb M' u` (`δ_[] = 1`). For every
letter `a` the map `Γ_u ↦ Γ_(u ++ [a])` is linear (`T_a`). Let `U_k` be the span of the `Γ_u` with
`length u ≤ k`; then `U_(k+1) = U_0 + ∑_a T_a(U_k)`. By hypothesis `φ` vanishes on `Γ_u` for
`1 ≤ length u ≤ r + r' − 1`, and on `Γ_[] = (init, init')` since both laws sum to `1`; so
`U_0 ⊆ U_1 ⊆ … ⊆ U_(r+r'−1) ⊆ ker φ`, of dimension `r + r' − 1`. `U_0` has dimension `1`, so two
consecutive spaces `U_k = U_(k+1)` with `k < r + r' − 1` are equal, and then `U_j = U_k` for all
`j ≥ k` by the recursion. Hence every `Γ_u` lies in `ker φ`. (Zubia and Jansen 2026, Section 4,
first paragraph, attributing the bound `n + n′ − 1` on word lengths to Paz 1971; Allman, Matias
and Rhodes 2009, Section 6.1, cite Paz, Chapter 1, Corollary 3.4, for `2r − 1` consecutive
observations when both models have `r` states. Proved here.)

**Checks.**

- The bound cannot be lowered for `r = 1`, `r' = 2`: the one-state model emitting `a` and `b`
  with probability `1/2` and the frozen model on two states (`trans s = pure s`) with emission
  laws `pure a`, `pure b` and `init = (1/2, 1/2)` agree at horizon `0` and differ at horizon `1`
  (`P(a a) = 1/4` against `1/2`).
- Models with different numbers of states can agree at all horizons: splitting a state of a
  two-state model into two copies with the same emission law and the same outgoing row, and
  dividing its incoming probabilities between them, gives an equivalent three-state model.

*Needs:* HiddenMarkovModels 2.1 (the definitions), the vectors of the route of 4.1; Mathlib
`Submodule.finrank_mono`, `Submodule.eq_of_le_of_finrank_eq`,
`Module.finrank_fintype_fun_eq_card`.

### 4.3 Identifiability from three observations

Let `S` and `Y` be finite, `Y` with the discrete measurable structure, and let
`M = ofPMF init trans emit` with `init s ≠ 0` for every `s`, the real transition matrix
`(trans s s')` of nonzero determinant, and the emission rows `s ↦ (v ↦ emit s v)` linearly
independent in `Y → ℝ`. Prove (`exists_perm_of_likelihood_two_eq`) that if
`M' = ofPMF init' trans' emit'` satisfies `likelihood M y 2 = likelihood M' y 2` for every `y`,
then there is a permutation `σ` of `S` with `init' s = init (σ s)`,
`trans' s s' = trans (σ s) (σ s')` and `emit' s v = emit (σ s) v`. No hypothesis is put on `M'`.

Route. Write `π`, `A`, `B` for the initial vector, transition matrix and emission matrix
(`S × Y`) of `M`, and `F = Bᵀ diag(π) A` (`Y × S`, the joint law of the first observation and
the second state), `G = A B` (`S × Y`). The joint law of the first three observations is
`N_a = F diag(B_{·a}) G` in its slice at a middle observation `a`; for `c : Y → ℝ`,
`N_c = ∑ c_a N_a = F diag(B c) G`, and `N = ∑_a N_a = F G`. The hypotheses make `F` and `G` of
rank `r = card S`. The same formulas hold for `M'`, and `N = F' G'` has rank `r`, so `F'` and `G'`
have rank `r`, with the same column space as `F` and the same row space as `G`: `F' = F P` and
`G' = Q G` with `P Q = 1`, because `F` is injective and `G` surjective. Then
`diag(B c) = P diag(B' c) P⁻¹` for every `c`. Because `B` has rank `r`, `c ↦ B c` is onto
`ℝ^S`; take `c` with `B c` injective. Each column of `P` is then an eigenvector of `diag(B c)`
with distinct eigenvalues, so `P = Π Λ` for a permutation matrix `Π` of some `σ` and an
invertible diagonal `Λ`, and conjugating back gives `B' c = (B c) ∘ σ` for every `c`, that is
`emit' s = emit (σ s)`. The rows of `G` and `G'` sum to `1`, which forces `Λ = 1`, so
`A' B' = (A B)` relabelled by `σ`, and the independence of the rows of `B'` gives
`trans' s s' = trans (σ s) (σ s')`. Finally `F' = F Π` gives
`∑_t (π'(t) − π(σ t)) B(σ t, u) A(σ t, σ s) = 0` for all `u`, `s`; by the independence of the
rows of `B`, `(π'(t) − π(σ t)) A(σ t, ·) = 0`, and a row of `A` is not `0`. (Anandkumar, Hsu and
Kakade 2012, Condition 3.1 and Section 4.2, Proposition 4.2, where the three observations form a
three-view mixture whose parameters their Algorithm B recovers; Allman, Matias and Rhodes 2009,
Section 6.1, Theorem 6, for a stationary chain and generic parameters, from `2k + 1` consecutive
observations when `C(k + κ − 1, κ − 1) ≥ r` (so `k = 1` when there are at least `r` symbols), by
Kruskal's theorem. The uniqueness statement under the hypotheses above is proved here.)

**Checks.**

- `E` satisfies the hypotheses: the transition and emission matrices have determinant `1/2`.
- The invertible transition matrix is needed: two states with `trans s = (1/2, 1/2)`,
  `init = (1/2, 1/2)`, and emission laws `pure a`, `pure b` in one model and `(3/4, 1/4)`,
  `(1/4, 3/4)` in the other give i.i.d. uniform observations in both, at every horizon.
- Linearly independent emission rows are needed: `E` with both emission laws replaced by
  `(1/2, 1/2)` and the uniform model give the same i.i.d. uniform observations.
- Full support of `init` is needed: with `init = pure 0`, emission laws `pure a`, `pure b`, and
  `trans 0 = pure 0`, the observations are `a, a, a, …` whether `trans 1` is `pure 1` or
  `(1/2, 1/2)`; both transition matrices are invertible, and no relabelling maps one model to
  the other.
- Relabelling cannot be avoided: swapping the two states of `E` (and of its emission laws) gives
  the same law.

*Needs:* HiddenMarkovModels 2.1 (`forward_eq_tsum`, for the law of three observations as a sum
over paths); Mathlib `Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`,
`Matrix.rank_eq_finrank_span_row`, `Matrix.exists_mulVec_eq_zero_iff`, `Matrix.det_mul`.

### Examples

The model `E` and its relabelling; the three non-identifiable pairs of the Checks of 4.3; the
one-state and frozen models of 4.2; a two-state model and its three-state splitting.

### Dependencies

Layer 4 uses the forward variable and likelihood of HiddenMarkovModels and Mathlib's matrix
rank and finite-dimensional subspaces.

## Scope and ownership

This roadmap owns the growth transform of a polynomial with nonnegative coefficients on a product
of simplices, its growth inequality and its fixed points (Layer 1); the likelihood polynomial of
a finite-state model, the Baum–Eagon identity, the identification of Baum–Welch updates with
growth transforms, and fixed points of Baum–Welch in the interior as critical points (Layer 2);
the expected Hamming loss and posterior decoding (Layer 3); the Hankel rank bound, the
equivalence of two models from short words, and identifiability from three observations under
the hypotheses of 4.3 (Layer 4).

HiddenMarkovModels on main owns the model, its path law, the forward, backward and Viterbi
variables, filtering, prediction and smoothing as conditional laws, Viterbi paths as maximizers of
the joint density (and of the conditional path probability, the 0–1 loss), Baum's auxiliary
function and inequality, the expected counts, the Baum–Welch update and its monotonicity with the
equality case, and the forgetting of the initial law under a mixing condition. None of these is
restated; the definitions this roadmap uses are copied verbatim. The monotonicity of 5.3 there
also follows from 2.2 and the argument of 1.1 here (an update may differ from the growth
transform on blocks of total `0`), and that route is not stated as a theorem.

MathematicalStatisticsSemiparametric on main (its Layer 7) owns the EM algorithm for a general
missing-data model with strictly positive complete-data densities, its monotonicity, Fisher's
identity under differentiability and domination, and the vanishing of the gradient at an interior
maximizer of the EM criterion. Layer 2 here is the finite, polynomial case, with zero parameters
allowed, and adds the converse in 2.3. Consistency of the maximum likelihood estimator, model
order selection, and identifiability for generic parameters through Kruskal's theorem are not
treated.

**Related formal work.** The Lean library `facebookresearch/atlas-lean` contains, in
`CSLibExt/MachineLearning/Sequence/`, a semiring-valued hidden Markov model with the forward
algorithm and Viterbi (`HiddenMarkov.lean`), backward variables and smoothing
(`ForwardBackward.lean`), the expected counts from forward and backward variables
(`BaumWelchForwardBackward.lean`), Baum–Welch as an instance of its generic EM with strictly
positive parameters and monotone log-likelihood (`BaumWelch.lean`), filtering and one-step
prediction as Mathlib posterior kernels (`HiddenMarkovFilter.lean`), the normalization of the
observation likelihood (`HiddenMarkovLaw.lean`) and the joint law as a `PMF`
(`HiddenMarkovMeasure.lean`). Its `PosteriorDecoding.lean` proves, with weights in an ordered
semifield on the states `Fin n`, that the posterior expected number of correctly decoded states
of a path is the sum over the times of its smoothing probabilities
(`expectedCorrect_eq_sum_smoothed`, the identity of 3.1 in complementary form) and that the
state-by-state maximizer of the smoothing probabilities attains the largest value
(`expectedCorrect_le_posteriorPath`, the "if" direction of 3.2); the converse of 3.2 and the
case of likelihood `0` are not there. Its `WantedExt` files state, without proof, Kruskal's
uniqueness theorem with the latent class model of Allman, Matias and Rhodes
(`KruskalIdentifiabilityWanted.lean`, which leaves out their hidden Markov result) and the
consistency of maximum likelihood for finite hidden Markov models with identifiability as a
hypothesis (`HiddenMarkovMLEConsistencyWanted.lean`). The repository `math-proof/lemma` defines a
discrete hidden Markov structure by conditional independence
(`Class/Probability/Process/DiscreteHMM.lean`), and `lean-dojo/TorchLean` has executable forward
and Baum–Welch code (`TorchLean/NN/Models/HMM.lean`). Tau Ceti's main branch, after the pinned
version, has the model and its joint density of HiddenMarkovModels 1.1
(`TauCeti/Probability/HiddenMarkovModel/Basic.lean`). None of these states a growth transform,
the Baum–Eagon identity, a Hankel rank bound, equivalence from short words or an identifiability
theorem for hidden Markov models; this roadmap's definitions are those of HiddenMarkovModels and
its own, designed on Mathlib's multivariate polynomials and matrices, with the expected Hamming
loss in `ℝ≥0∞` as one sum divided by the likelihood. The Isabelle entry of Wimmer cited by
HiddenMarkovModels treats the forward and Viterbi algorithms.

## Exact supplier contracts

### From Mathlib

- `MvPolynomial.as_sum` (a polynomial is the sum of its monomials) and `MvPolynomial.eval_eq`
  (`Mathlib/Algebra/MvPolynomial/Basic.lean`); `MvPolynomial.pderiv` and
  `MvPolynomial.pderiv_monomial` (`Mathlib/Algebra/MvPolynomial/PDeriv.lean`): the partial
  derivative of `monomial s a` in `i` is `monomial (s - single i 1) (a * s i)` (1.1, 2.1).
- `ConcaveOn.le_map_sum` and `StrictConcaveOn.map_sum_eq_iff` (`Mathlib/Analysis/Convex/Jensen.lean`):
  Jensen's inequality for weights summing to `1` and its equality case for strictly concave
  functions and positive weights; `strictConcaveOn_log_Ioi`
  (`Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean`) (1.1).
- `ENNReal.toReal_sum` (`Mathlib/Data/ENNReal/BigOperators.lean`): `toReal` of a finite sum of
  finite terms (2.1, 2.2).
- `Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`, `Matrix.rank_le_card_width` and
  `Matrix.rank_eq_finrank_span_row` (`Mathlib/LinearAlgebra/Matrix/Rank.lean`) (4.1, 4.3);
  `Matrix.exists_mulVec_eq_zero_iff` (a square matrix over a field has determinant `0` if and
  only if it has a nonzero kernel vector) and `Matrix.det_mul` (4.3).
- `Submodule.finrank_mono`, `Submodule.eq_of_le_of_finrank_eq` and
  `Module.finrank_fintype_fun_eq_card` (4.2).

### From TauCetiRoadmap.HiddenMarkovModels

- The definitions `HMM`, `HMM.ofPMF`, `HMM.jointDensity`, `HMM.forward`, `HMM.likelihood`,
  `HMM.backward`, `HMM.smooth`, `HMM.smoothPair`, `HMM.transCount`, `HMM.emitCount` and
  `HMM.IsBaumWelchStep` (its 1.1, 2.1, 3.1, 3.2 and 5.2), copied verbatim.
- `HMM.forward_eq_tsum` (its 2.1): for every model, `forward M y t s` is the sum of
  `jointDensity M (fun i ↦ x (Fin.clamp i t)) y t` over the records `x : Fin (t + 1) → S` with
  `x (Fin.last t) = s` (2.1, 3.1, 4.3).

## References

- E. S. Allman, C. Matias and J. A. Rhodes, *Identifiability of parameters in latent structure
  models with many observed variables*, Ann. Statist. **37** (2009), 3099–3132.
- A. Anandkumar, D. Hsu and S. M. Kakade, *A method of moments for mixture models and hidden
  Markov models*, COLT 2012; arXiv:1203.0683v3.
- L. E. Baum and J. A. Eagon, *An inequality with applications to statistical estimation for
  probabilistic functions of Markov processes and to a model for ecology*, Bull. Amer. Math.
  Soc. **73** (1967), 360–363.
- L. E. Baum and G. R. Sell, *Growth transformations for functions on manifolds*, Pacific J.
  Math. **27** (1968), 211–227.
- U. Faigle and A. Schönhuth, *Efficient tests for equivalence of hidden Markov processes and
  quantum random walks*, IEEE Trans. Inform. Theory **57** (2011), 1746–1753; arXiv:0808.2833.
- A. Paz, *Introduction to probabilistic automata*, Academic Press, 1971.
- L. R. Rabiner, *A tutorial on hidden Markov models and selected applications in speech
  recognition*, Proc. IEEE **77** (1989), 257–286.
- M. Zubia and N. Jansen, *On the computational complexity of hidden Markov model
  identification*, arXiv:2610.09104 (2026).
