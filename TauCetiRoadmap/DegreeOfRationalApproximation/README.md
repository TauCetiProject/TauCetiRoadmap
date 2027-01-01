# Roadmap: degree of rational approximation: Newman's theorem, |x| and the exponential

**Summary.** Best rational approximation of type (m, n) on an interval exists, is unique and is
characterized by alternation; this roadmap asks how fast its error E_mn(f) decreases for the
model functions where rational functions beat polynomials. For |x| on [−1, 1] the polynomial
error Eₙ(|x|) is of exact order 1/n: it is at least 1/(2π(2n − 1)), by a de la Vallée Poussin
mean that is within 4Eₙ(f) of every continuous f, and the Chebyshev projection has error exactly
2/(π(2⌊n/2⌋ + 1)). Newman's theorem says that the rational error is root-exponentially small: an
explicit rational function of type (n + 1, n) is within 3e^(−√n) of |x|, and no type-(n, n)
rational function comes closer than e^(−π√(n+1)); Braess's knots give E_(n+1,n)(|x|) ≤
6n e^(−π√n + 7) for n ≥ 3, the correct constant π in the exponent. The tools are de la Vallée
Poussin's lower bound for rational functions with the defect, the evenness of best
approximations to even functions, and the substitution x ↦ x², which identifies the
approximation of |x| with that of √x on [0, 1]. For the exponential, Perron's integrals represent
the Padé approximants of e^z with an exact remainder, and Meinardus's asymptotics E_mn(e^x) ∼
m! n!/(2^(m+n) (m + n)! (m + n + 1)!) on [−1, 1] follow. On [0, ∞), where polynomials fail, the
reciprocals of the Taylor sections approximate e^(−x) within 2^(−n), Schönhage's theorem pins
E_0n(e^(−x)) between 3^(−n)/(12√(n + 3/2)) and √2·3^(−n), the (m, 3m) Padé approximants are
within 3^(−3m), and Newman's argument in the form of Blatt and Braess bounds E_nn(e^(−x)) below
by 54^(−n)/2.

The rational functions of type (m, n), their defect, and the existence, uniqueness and
alternation theorem for best rational approximation come from the roadmap
ChebyshevSeriesAndRationalApproximation (its 7.1–7.2), together with its Chebyshev coefficients
and projections (3.1) and its alternation theory in Haar spaces (1.1, 1.4, 1.5), which covers
weighted polynomial approximation. This roadmap passes back to it the rates for the model
functions that its §7 leaves open. The error Eₙ(f) of best polynomial approximation is that of
[PolynomialInterpolationAndBestApproximation][PIBA] (2.1), and the Laguerre polynomials with
their orthogonality relation behind Schönhage's lower bound are those of
[LaguerreJacobi][LJ] (1.1, 1.3, 2.3). The Padé polynomials of e^z and their order condition are
those of [MatrixFunctionsAndMatrixEquations][MF] (4.1); this roadmap adds their integral
representation with the exact remainder. The roadmap is a synthesis of Braess (the degree of
rational approximation, with the proofs of the |x| and exponential bounds), Rivlin (the
polynomial benchmark for |x| through Chebyshev coefficients and de la Vallée Poussin means) and
Trefethen (the place of Newman's and Stahl's theorems, the reduction from |x| to √x and the two
famous problems); it follows none of them section by section.

## How to read the build

Each layer has numbered subsections. Each subsection lists its targets as bold headlines with
their Lean names, a source locator for a headline that restates a source result and a proof route
for a corollary or adaptation, a *Needs:* line, and **Checks**, sanity checks of the key
definitions and theorems with the values computed for them. The Lean forms are in
`Suggested.lean`; every headline with a Lean name is stated there with every conclusion attached
to it here. The other headlines are targets of the same standing, stated in prose.

Layer 1 (polynomial approximation of |x|) is independent of the rest. Layer 2 (tools) uses the
rational alternation theory of ChebyshevSeriesAndRationalApproximation. Layer 3 (Newman's
theorem) uses Layer 2. Layer 4 (the exponential on [−1, 1]) uses §2.1 and the Padé polynomials of
MatrixFunctionsAndMatrixEquations. Layer 5 (e^(−x) on
[0, ∞)) uses §4.1, the Haar-space theory of ChebyshevSeriesAndRationalApproximation and the
Laguerre polynomials. There are no dependencies from an earlier layer on a later one.

## Conventions

- Uniform approximation on [a, b] is posed in `C(Icc a b, ℝ)` with the supremum norm, and the
  error of best approximation from a set A is `Metric.infDist f A`. E_mn(f) on [a, b] is the
  distance from f to `rationalSet a b m n`, the local copy of the rational roadmap's real
  rational functions of type (m, n) without poles on [a, b], and Eₙ(f) is the local copy
  `bestApproxError` of the polynomial roadmap's error.
- Rational functions are elements of `RatFunc ℝ`, evaluated through `RatFunc.num` and
  `RatFunc.denom`, so in lowest terms; the defect `rationalDefect` of an element of type (μ, ν) in
  lowest terms is min(m − μ, n − ν), and n for the zero function.
- On the unbounded interval [0, ∞) no supremum is taken. A bound is pointwise for all x ≥ 0, and
  the error of best approximation of e^(−x) is `expDecayError m n`, the infimum of the admissible
  bounds over the real rational functions of type (m, n) without poles on [0, ∞). The set of
  admissible bounds contains 1 (the zero function) and lies in [0, ∞), so the infimum is neither
  a junk value nor attained by assumption.
- Chebyshev coefficients are those of the rational roadmap, a_k = (c_k/π) ∫₀^π cos(kθ) f(cos θ) dθ
  with c₀ = 1 and c_k = 2; for k ≥ 1 they are Rivlin's A_k.
- Functions of the real variable used on [−1, 1] are functions ℝ → ℝ, continuous on [−1, 1];
  |x| and e^x enter the space of continuous functions on [−1, 1] as restrictions of continuous
  functions on ℝ.

## Layer 1: polynomial approximation of |x|

### 1.1 The de la Vallée Poussin mean

Sources: [R, Exercises 3.4.6, p. 169, and 3.4.7, p. 170].

- **de la Vallée Poussin mean** (`valleePoussinMean`). τ_(2n−1)(f) = (s_n + ⋯ + s_(2n−1))/n,
  the average of the Chebyshev projections s_k of degrees n, …, 2n − 1.
- **Reproduction, boundedness and near-best approximation**
  (`valleePoussinMean_reproduce_and_bound`). For n ≥ 1, τ_(2n−1) fixes every polynomial of
  degree at most n on [−1, 1]; |τ_(2n−1)(f)| ≤ 3M on [−1, 1] whenever |f| ≤ M there; and
  |f − τ_(2n−1)(f)| ≤ 4Eₙ(f) on [−1, 1] [R, Exercises 3.4.6–3.4.7, pp. 169–170]. Route: with the
  Fejér means σ_k = (s₀ + ⋯ + s_k)/(k + 1), τ_(2n−1) = 2σ_(2n−1) − σ_(n−1) [R, hint to Exercise
  3.4.6]; the Fejér mean in θ = arccos x is a convolution with a nonnegative kernel of mean 1, so
  |σ_k(f)| ≤ M [R, (3.31), Exercise 3.4.5, p. 169], whence the factor 3; s_k fixes polynomials of
  degree ≤ k, so τ_(2n−1) fixes those of degree ≤ n; and f − τ(f) = (f − p*) − τ(f − p*) for the
  best approximation p* gives 1 + 3 = 4. The constants are Rivlin's and are not sharp: the
  operator norm of τ_(2n−1) is 1/3 + 2√3/π = 1.435991 for every n ≥ 1 (Checks).

*Needs:* ChebyshevSeriesAndRationalApproximation 3.1 (`chebyshevCoeff`, `chebyshevProj`, local
copies); [PolynomialInterpolationAndBestApproximation][PIBA] 2.1 (`bestApproxError`, local copy);
Mathlib `Polynomial.Chebyshev.T_real_cos`.

**Checks.**

- n = 1: τ₁ = s₁, the Chebyshev projection of degree 1, whose operator norm on [−1, 1] is
  1/3 + 2√3/π = 1.435991, below 3.
- For every n ≥ 1 the kernel V_n = (1/n) Σ_(k=n)^(2n−1) D_k of the mean on the circle (D_k the
  Dirichlet kernel) has L¹ norm (1/2π) ∫|V_n| = 1/3 + 2√3/π = 1.4359911, below the bound 3:
  V_n(θ) = sin(3nθ/2) sin(nθ/2)/(n sin²(θ/2)), the numerator has period 2π/n, and
  Σ_(l<n) csc²(u + πl/n) = n² csc²(nu) reduce the integral to that of |V₁|. Computed to 50
  digits for n = 1, …, 8.
- Negative control: the mean does not fix degree n + 1. It maps T_(n+1) to ((n − 1)/n) T_(n+1),
  since T_(n+1) survives in s_k only for k ≥ n + 1; for n = 2 the factor is 0.5.

### 1.2 A lower bound by one Chebyshev coefficient

- **Rivlin's coefficient bound** (`pi_div_four_mul_abs_chebyshevCoeff_le_bestApproxError`). For
  f continuous on [−1, 1] and every n, (π/4) |a_(n+1)(f)| ≤ Eₙ(f) [R, Theorem 3.6, (3.35),
  p. 171]. Route: a_(n+1)(f) = a_(n+1)(f − p*) by orthogonality, and the integral of |T_(n+1)|
  against the Chebyshev weight is 2.
- **The tail bound (3.36)** (prose). If the Chebyshev series of f converges to f on [−1, 1] and
  n ≥ 1, then at every x ∈ [−1, 1] the quantity |Σ_(k=n+1)^(2n−1) ((k − n)/n) a_k T_k(x) +
  Σ_(j≥2n) a_j T_j(x)| is at most 4Eₙ(f) [R, Theorem 3.6, (3.36), p. 172]. It is prose: the sum
  is f − τ_(2n−1)(f) written as a series, so the bound is §1.1 composed with the expansion.

*Needs:* §1.1; ChebyshevSeriesAndRationalApproximation 3.1; Mathlib
`Polynomial.Chebyshev.T_real_cos`.

**Checks.**

- f = |x|, n = 1: (π/4)|a₂| = (π/4)(4/(3π)) = 1/3 ≤ E₁(|x|) = 1/2.
- f = |x|, n = 5: (π/4)|a₆| = 1/35 = 0.028571 ≤ E₅(|x|) = 0.067621; the single coefficient gives
  only the order n⁻², which is why §1.3 uses the mean instead.
- Negative control: the factor π/4 cannot be replaced by 1. For f = max(−1, min(1, 10x)) and
  n = 0, E₀(f) = 1 (the best constant is 0) and |a₁| = 1.271114, so (π/4)|a₁| = 0.998331 ≤ 1
  while |a₁| > 1.

### 1.3 The order 1/n for |x|

- **The Chebyshev projections of |x|** (`abs_sub_chebyshevProj_abs_le_and_eq`). The error of the
  Chebyshev projection of degree n of |x| is at most 2/(π(2⌊n/2⌋ + 1)) on [−1, 1], with equality
  at x = 0 [R, Exercise 3.4.10, p. 180]. Route: a₀ = 2/π, a_(2j) = (−1)^(j+1) 4/(π(4j² − 1)), odd
  coefficients vanish; at x = 0 the partial sums telescope to 2/(π(2⌊n/2⌋ + 1)); the Chebyshev
  series of the Lipschitz function |x| converges to it, so the error is at most the tail
  Σ_(2j>n) |a_(2j)|, which has the same value.
- **Lower bound** (`le_bestApproxError_abs`). Eₙ(|x|) ≥ 1/(2π(2n − 1)) [R, Exercise 3.4.11,
  p. 180, stated for n > 1]. Route: by §1.1 at x = 0, 4Eₙ(|x|) ≥ |τ_(2n−1)(|x|)(0)|, and
  τ_(2n−1)(0) is the average of the values s_k(0) = 2/(π(2⌊k/2⌋ + 1)) for n ≤ k ≤ 2n − 1, each
  at least 2/(π(2n − 1)). The route covers n = 1; at n = 0 the bound is negative.
- **Exact order** (prose). 1/(4π) ≤ n Eₙ(|x|) ≤ 2/π for n ≥ 1 [R, Exercise 3.4.12, p. 180]:
  the lower bound is the previous headline, since 2n − 1 < 2n, and the upper bound is the first
  headline, since 2⌊n/2⌋ + 1 ≥ n. It is prose, a composition of the two headlines above.

*Needs:* §1.1; ChebyshevSeriesAndRationalApproximation 3.1, 3.2.

**Checks.**

- Chebyshev coefficients of |x|: a₀ = 0.636620, a₂ = 0.424413, a₄ = −0.084883, a₆ = 0.036378.
- Projection errors 2/(π(2⌊n/2⌋ + 1)) = 0.636620, 0.212207, 0.127324, 0.070736 for n = 1, 2, 4,
  8, equal to the suprema computed on a grid.
- Best errors (Remez, 50 digits): E₂ = 0.125, E₄ = 0.0676208992777843, E₈ = 0.0346897280843816,
  E₁₆ = 0.0174680523496567; n Eₙ = 0.25, 0.2705, 0.2775, 0.2795 lies in [1/(4π), 2/π] =
  [0.0796, 0.6366], and the lower bounds 1/(2π(2n − 1)) are 0.053052, 0.022736, 0.010610,
  0.005134.
- At x = 0 the mean gives |τ_(2n−1)(0)|/4 = 0.159155, 0.053052, 0.038905, 0.027284 for n = 1, 2,
  3, 4, at least the lower bound and at most Eₙ(|x|).
- Negative control: the projection error is not attained at the endpoints; at x = 1 and n = 2,
  |1 − s₂(1)| = |1 − 2/π − 4/(3π)| = 0.06103 < 0.212207.

## Layer 2: tools for rational approximation

### 2.1 de la Vallée Poussin's lower bound for rational functions

- **Lower bound from an alternant** (`le_infDist_rationalSet_of_alternating`). Let r be a
  pole-free rational function of type (m, n) on [a, b] with defect d and g its restriction. If
  f − g alternates strictly in sign at m + n + 2 − d increasing points of [a, b], then every
  common lower bound c of the values |f − g| at these points satisfies c ≤ E_mn(f) [B, Ch. III,
  Theorem 3.8, p. 69, with Ch. V, Lemma 2.1, p. 113, which gives R_mn Property Z of degree
  m + n + 1 − d]. Route: if ‖f − h‖ < c for h = P/Q in R_mn, then g − h = (P₀Q − PQ₀)/(Q₀Q)
  alternates in sign at the m + n + 2 − d points, and P₀Q − PQ₀ has degree at most m + n − d and
  so vanishes identically.

This is the lower-bound half behind the sufficiency part of the alternation theorem of
ChebyshevSeriesAndRationalApproximation 7.2; it is stated here in the quantitative form with
unequal values at the alternation points, which that roadmap does not state and which §§3.3 and
4.2 use.

*Needs:* ChebyshevSeriesAndRationalApproximation 7.1 (`rationalDefect`, `IsRationalOn`,
`rationalSet`, local copies); Mathlib `RatFunc.num_div_denom`.

**Checks.**

- f = x² on [−1, 1], (m, n) = (1, 1), r = 1/2 (defect 1): f − r = 1/2, −1/2, 1/2 at −1, 0, 1, so
  1/2 ≤ E₁₁(x²), and E₁₁(x²) = 1/2.
- f = x² − 1/2 + x/10 on [−1, 1], (m, n) = (0, 0), r = 0: the values 0.4, −0.5 at −1, 0
  alternate, so 0.4 ≤ E₀₀(f) = (0.6 + 0.5025)/2 = 0.55125.
- Negative control: the count m + n + 2 − d cannot be lowered. For f = x on [−1, 1],
  (m, n) = (1, 1) and r = 0 (defect 1, three points needed), the two points ±1 carry the
  alternating values ∓1, but E₁₁(x) = 0 since x ∈ R₁₁.

### 2.2 Even functions and the substitution x ↦ x²

- **Best approximations of even functions are even** (`even_of_norm_sub_eq_infDist_rationalSet`).
  If f is even on [−a, a], so is its best rational approximation of type (m, n) [B, Ch. I,
  Invariance Principle 1.1, p. 4]. Route: x ↦ −x maps R_mn onto itself and preserves the
  supremum norm, and the best approximation is unique (ChebyshevSeriesAndRationalApproximation
  7.2). It carries a Lean name for the reflection lemma it needs: reflecting an element of
  `rationalSet` through `RatFunc` keeps it in `rationalSet` with the same defect.
- **The substitution** (`infDist_rationalSet_comp_sq`). For a ≥ 0 and continuous g, the error of
  best type-(m, n) approximation of g(x²) on [−a, a] equals the error of best
  type-(⌊m/2⌋, ⌊n/2⌋) approximation of g on [0, a²] [T, Chapter 25, the equivalence of |x| on
  [−1, 1] with √x on [0, 1]; B, Ch. V, §5E, p. 152]. Route: by the previous headline the best
  approximation r is even; in lowest terms an even real rational function has even numerator and
  denominator (if both were odd, x would divide both), so r(x) = s(x²) with s of type
  (⌊m/2⌋, ⌊n/2⌋); coprimality survives the substitution, so s is pole-free on [0, a²] exactly
  when r is pole-free on [−a, a], and the two suprema agree. The hypothesis a ≥ 0 is needed: for
  a < 0 the left interval is empty and the left side is 0.

With g = √· and a = 1 this gives E_(2m,2n)(|x|) = E_mn(√x, [0, 1]), and with odd degrees
E_(2m+1,2n+1)(|x|) = E_(2m,2n)(|x|).

*Needs:* ChebyshevSeriesAndRationalApproximation 7.1, 7.2 (existence and uniqueness of the best
approximation); Mathlib `RatFunc.num_div_denom`.

**Checks.**

- E₀₀(|x|) = 1/2 = E₀₀(√x, [0, 1]), the best constants being 1/2 on both sides.
- E₁₁(|x|) = E₀₀(√x, [0, 1]) = 1/2: the only even elements of R₁₁ are constants.
- E₂₂(|x|) = E₁₁(√x, [0, 1]) = 0.043689012692076; the best (1, 1) approximation of √x
  equioscillates at 0, 0.0366676, 0.4196434 and 1.
- Negative control: a = −1, (m, n) = (0, 0) and g = √· (zero on the negative axis): the left
  interval [1, −1] is empty and the left side is 0, while the right side is
  E₀₀(√x, [0, 1]) = 1/2; the hypothesis a ≥ 0 is not removable.

## Layer 3: Newman's theorem for |x|

### 3.1 Newman's rational function

- **Newman's polynomial and function** (`newmanPoly`, `newmanFun`). With ξ = e^(−1/√n),
  p(x) = ∏_(k<n) (x + ξ^k) and N_n(x) = x (p(x) − p(−x))/(p(x) + p(−x)).
- **Upper bound** (`newmanFun_mem_rationalSet_and_abs_sub_le`). N_n is a pole-free rational
  function of type (n + 1, n) on [−1, 1], and | |x| − N_n(x) | ≤ 3e^(−√n) there. This adapts
  Newman's theorem as stated in [T, Chapter 25, (25.3)] (type (n, n), constant 3) and [B, Ch. V,
  §5E, p. 153] (type (n + 1, n), constant 1). Route, n ≥ 2: for 0 ≤ x ≤ 1 each factor has
  |ξ^k − x| ≤ ξ^k + x, so p(x) > |p(−x)| for x > 0, the denominator is positive on [−1, 1], N_n is
  even and |x| − N_n(x) = 2x p(−x)/(p(x) + p(−x)) for x ≥ 0. For x ≤ ξⁿ = e^(−√n) every factor of
  p(−x) is positive and the error lies in [0, x]. For ξ^(j+1) ≤ x ≤ ξ^j, 0 ≤ j < n, with
  φ(t) = (1 − t)/(1 + t) ≤ e^(−2t), the factors k ≤ j are at most φ(ξ^(j+1−k)) and the factors
  k > j at most φ(ξ^(k−j)), so R = |p(−x)/p(x)| ≤ e^(−2(S_(j+1) + S_(n−1−j))) ≤ e^(−2S_n), where
  S_k = ξ + ⋯ + ξ^k and S_a + S_b ≥ S_(a+b) because (1 − ξ^a)(1 − ξ^b) ≥ 0. Further,
  2S_n = 2(1 − e^(−√n))/(e^(1/√n) − 1) ≥ √n for n ≥ 2: with u = 1/√n ≤ 1/√2 the left side
  2(1 − e^(−1/u)) decreases and (e^u − 1)/u increases in u, and at u = 1/√2 they are 1.5138 and
  1.4540. Hence the error is at most 2R/(1 − R) ≤ 2e^(−√n)/(1 − e^(−√2)) ≤ 3e^(−√n). For n = 1,
  N₁(x) = x² and the error is at most 1/4; for n = 0, N₀ = 0 and the error is at most 1.
- **Newman's upper rate** (prose). E_(n+1,n)(|x|) ≤ 3e^(−√n), and E_nn(|x|) ≤ 3e^(−√(n−1)) for
  n ≥ 1, since R_(n,n−1) ⊆ R_nn. It is prose: the membership and the bound above.

*Needs:* ChebyshevSeriesAndRationalApproximation 7.1 (local copies).

**Checks.**

- n = 1: p = x + 1 and N₁(x) = x²; at x = 0.3, N₁ = 0.09, and the error has maximum 1/4 at
  x = 1/2.
- n = 2: with c = e^(−1/√2) = 0.493069, N₂(x) = (1 + c)x²/(x² + c), and N₂(1/2) = 0.502332.
- Sup errors of N_n on [−1, 1] (50 digits, refined grid): 0.25, 0.088143, 0.027823, 0.0014713,
  0.000012433 for n = 1, 2, 4, 16, 64, against 3e^(−√n) = 1.1036, 0.72935, 0.40601, 0.054947,
  0.0010064.
- The ratio bound R ≤ e^(−2S_n) on [ξⁿ, 1]: sup R = 0.20672, 0.031114, 0.0032347 for n = 2, 5,
  10, against e^(−2S_n) = 0.22938, 0.042113, 0.0058020.
- Negative control: the scale of ξ matters. With ξ = e^(−1/n) instead of e^(−1/√n) the error at
  n = 64 is 0.0025519, above the bound 3e^(−8) = 0.0010064.

### 3.2 Braess's lemma on the quotient p(−x)/p(x)

- **A large value of x p(−x)/p(x)** (`exists_exp_neg_pi_sqrt_lt_abs`). For n ≥ 1 and a nonzero
  real polynomial p of degree at most n, some x ∈ [e^(−π√n), 1] with p(x) ≠ 0 has
  |x p(−x)/p(x)| > e^(−π√n) [B, Ch. V, Lemma 5.6, p. 153, proof pp. 153–154]. The source states
  the lemma for every p ∈ Πₙ; at n = 0 it fails, since the interval is {1} and the quotient is
  1 = e⁰, so the hypothesis n ≥ 1 is added. Route: for every complex ξ and 0 ≤ a < b,
  ∫_a^b log|(t + ξ)/(t − ξ)| dt/t > −π²/2 [B, (5.56)], since |(t + ξ)/(t − ξ)| ≥
  |(t − u)/(t + u)| for u = |Re ξ| and ∫₀^∞ log|(t − 1)/(t + 1)| dt/t = −π²/2. Summing over the
  at most n zeros of p and adding ∫_δ^1 log t dt/t = −π²n/2 for δ = e^(−π√n) gives
  ∫_δ^1 log|t p(−t)/p(t)| dt/t > −π²n, while a bound |t p(−t)/p(t)| ≤ δ almost everywhere on
  [δ, 1] would give at most log δ · log(1/δ) = −π²n.

*Needs:* Mathlib `Polynomial.roots`, interval integrals of the logarithm.

**Checks.**

- p = 1, n = 1: |x p(−x)/p(x)| = x, and x = 1 > e^(−π) = 0.043214.
- p = x + 1, n = 1: the maximum of x(1 − x)/(1 + x) on [e^(−π), 1] is 3 − 2√2 = 0.171573, at
  x = √2 − 1, 3.97 times the threshold e^(−π).
- Negative control: n = 0, p = 1: the only point is 1, where the value is 1, not above e⁰ = 1.

### 3.3 The lower bound

- **E_nn(|x|) ≥ e^(−π√(n+1))** (`exp_neg_pi_sqrt_succ_le_infDist_abs`) [B, Ch. V, (5.51), p. 153,
  the lower bound of Bulanov, adapting Exercise 5.13, p. 157, which takes v ∈ R_(n,n−1)]. Route:
  the best approximation v is even (§2.2), so v = P/Q in lowest terms with P and Q even of degree
  ≤ n; with p = P + xQ, of degree ≤ n + 1, v(x) = x (p(x) + p(−x))/(p(x) − p(−x)) and
  |x| − v(x) = −2x p(−x)/(p(x) − p(−x)) for x > 0. Let λ = E_nn(|x|) and suppose
  λ < e^(−π√(n+1)). For λ < x ≤ 1, |p(−x)| > |p(x)| would make the error exceed x, so
  |p(−x)| ≤ |p(x)|, p(x) ≠ 0 (else P(x) = xQ(x) = 0 against coprimality), and
  |x p(−x)/p(x)| ≤ λ; §3.2 with degree n + 1 gives a point of [e^(−π√(n+1)), 1] where it exceeds
  e^(−π√(n+1)) > λ.
- **Newman's theorem** (prose). e^(−π√(n+1)) ≤ E_nn(|x|) ≤ 3e^(−√(n−1)) for n ≥ 1, so
  E_nn(|x|) lies between two root-exponentials, while Eₙ(|x|) is of order 1/n (§1.3). It is
  prose: the headline above with §3.1.

*Needs:* §§2.2, 3.2; ChebyshevSeriesAndRationalApproximation 7.2.

**Checks.**

- n = 0: e^(−π) = 0.043214 ≤ E₀₀(|x|) = 1/2.
- n = 2: e^(−π√3) = 0.0043334 ≤ E₂₂(|x|) = 0.043689 (§2.2) ≤ 3e^(−1) = 1.1036.
- Negative control: the shift n + 1 is needed. With e^(−π√n) the bound at n = 0 would read
  1 ≤ E₀₀(|x|) = 1/2.
- Rational against polynomial: E₁₆(|x|) = 0.017468 (§1.3) is 11.9 times the error 0.0014713 of
  Newman's N₁₆ (§3.1).

### 3.4 The correct exponent

- **E_(n+1,n)(|x|) ≤ 6n e^(−π√n + 7) for n ≥ 3** (`infDist_abs_rationalSet_le`) [B, Ch. V,
  (5.52), p. 153, proof pp. 154–157]. Route (Braess): the knots ξ_k = e^(−a z_k) with
  z_k = 2n − 2√(n(n − k)), a = π/(2√n), give P(x) = ∏_(k<n) (x + ξ_k)(x + 1/ξ_k) with
  |x P(−x)/P(x)| ≤ n e^(−π√n + 4.2) on [0, 1] [B, (5.68)]; the substitution z = 2x/(1 + x²) and
  the knots ζ_k = max(z₀, 2ξ_k/(1 + ξ_k²)), z₀ = 3n e^(−π√n + 5), give a polynomial p of degree
  n whose quotient x (p(x) − p(−x))/(p(x) + p(−x)), the form of §3.1 [B, (5.53), p. 153], has
  the stated error; that error is 2x p(−x)/(p(x) + p(−x)) for x > 0 [B, (5.54), p. 153].
- **Two-sided form** (prose). e^(−π√(n+2)) ≤ E_(n+1,n)(|x|) ≤ 6n e^(−π√n + 7) for n ≥ 3, the
  lower bound from §3.3 at n + 1, since R_(n+1,n) ⊆ R_(n+1,n+1).

*Needs:* §3.1 (the quotient x (p(x) − p(−x))/(p(x) + p(−x)) and its error);
ChebyshevSeriesAndRationalApproximation 7.1.

**Checks.**

- Braess's function for n = 10, 30, 60, 100 has sup error 0.0081321, 1.3361·10⁻⁵, 1.8614·10⁻⁸,
  2.3651·10⁻¹¹ on [−1, 1], against 6n e^(−π√n + 7) = 3.1892, 0.0066426, 1.0665·10⁻⁵,
  1.4943·10⁻⁸.
- n = 3: the bound 85.54 exceeds E₄,₃(|x|) ≤ E₀₀(|x|) = 1/2; the bound drops below 1/2 from
  n = 16 (0.36714) and below Newman's 3e^(−√n) from n = 27.
- Against Newman's function at n = 100: 2.3651·10⁻¹¹ for Braess's knots and 1.3291·10⁻⁶ for N₁₀₀,
  the gain of the exponent π over 1.

## Layer 4: the exponential on [−1, 1]

### 4.1 Perron's integrals for the Padé approximants

- **Integrals and remainder** (`pade_integral_and_remainder`). Let p and q be the numerator and
  denominator `padeNum m n` and `padeDen m n` of the (m, n) Padé approximant of e^z of
  MatrixFunctionsAndMatrixEquations 4.1, scaled by (m + n)!, so
  p(z) = Σ_(k≤m) C(m, k)(m + n − k)! z^k and q(z) = Σ_(k≤n) C(n, k)(m + n − k)! (−z)^k. For
  complex z, p(z) = ∫₀^∞ tⁿ (t + z)^m e^(−t) dt, q(z) = ∫₀^∞ (t − z)ⁿ t^m e^(−t) dt, and
  e^z q(z) − p(z) = (−1)ⁿ z^(m+n+1) ∫₀¹ uⁿ (1 − u)^m e^(uz) du [B, Ch. V, (5.1)–(5.2), p. 137].
  The source prints the integrand as u^m (1 − u)ⁿ; that is a misprint, as (m, n) = (1, 0) shows
  (Checks). Route: binomial expansion and ∫₀^∞ t^j e^(−t) dt = j!; for the remainder shift t by z
  and substitute t = −zu. The order condition of MatrixFunctionsAndMatrixEquations 4.1 follows
  again, here with the exact remainder that §§5.2–5.3 use on the negative axis.

*Needs:* [MatrixFunctionsAndMatrixEquations][MF] 4.1 (`padeNum`, `padeDen`, local copies);
Mathlib `Real.Gamma_nat_eq_factorial`, `Real.Gamma_eq_integral`.

**Checks.**

- (m, n) = (1, 1): p = 2 + z, q = 2 − z, the approximant (2 + z)/(2 − z) of
  ChebyshevSeriesAndRationalApproximation 8.1; (2, 2): p = 2z² + 12z + 24, q = 2z² − 12z + 24.
- (0, n): p = n! and q = n! Σ_(k≤n) (−z)^k/k!, so p(−x)/q(−x) is the reciprocal of the Taylor
  section used in §5.2.
- For the eight pairs (m, n) with m + n ≤ 4 tested, e^z q − p has order exactly m + n + 1 and the
  corrected remainder agrees at z = 1/3 to 30 digits.
- Negative control: the printed integrand u^m (1 − u)ⁿ gives, for (m, n) = (1, 0) at z = 1/3, a
  remainder off by −0.0073126.

### 4.2 Meinardus's asymptotics

- **E_mn(e^x) ∼ m! n!/(2^(m+n) (m + n)! (m + n + 1)!)** (`tendsto_infDist_exp_rationalSet_div`)
  on [−1, 1], as m + n → ∞ [B, Ch. V, Theorem 5.1, p. 138, proof pp. 138–140, with Lemma 5.2,
  p. 139]. Route (Braess): Newman's observation that for |z| = 1/2, x = 2 Re z, the product
  u(x) = (p/q)(z)·(p/q)(z̄) is a real rational function of x of type (m, n), with
  e^x − u = 2 Re(e^z̄ (e^z − (p/q)(z))) − |e^z − (p/q)(z)|²; the Padé approximant of §4.1 at the
  shifted point z₀ = β/(4(m + n + 1)), β = 1 + 2n/(m + n), makes the error nearly circular on
  |z| = 1/2; the upper bound is u itself and the lower bound comes from §2.1, the winding number
  m + n + 1 of the error on the circle giving an alternant of length m + n + 2.

*Needs:* §§2.1, 4.1; [MatrixFunctionsAndMatrixEquations][MF] 4.1; Mathlib `Complex.exp`.

**Checks.**

- Ratios E_mn(e^x)/formula (Remez, 50 digits): 1.1752 at (0, 0), 1.1152 at (1, 0), 1.0496 at
  (4, 0), 1.0278 at (8, 0); 1.00654 at (1, 1), 1.00109 at (2, 2), 1.00037 at (3, 3), 1.00017 at
  (4, 4).
- E₁₁(e^x) = 0.0209696192750287 against 1/48 = 0.0208333.
- Negative control: without the factor 2^(−m−n) (the error of the Padé approximant in the unit
  disk) the formula at (4, 4) would be 256 times too large.

## Layer 5: e^(−x) on [0, ∞)

### 5.1 The error on the half-line

- **Error of best approximation** (`expDecayError`). E_mn(e^(−x)) = inf{ε ≥ 0 : some real
  rational r of type (m, n), pole-free on [0, ∞), has |e^(−x) − r(x)| ≤ ε for all x ≥ 0}.

*Needs:* Mathlib `RatFunc.num_div_denom`.

**Checks.**

- E₀₀(e^(−x)) = 1/2: the constant 1/2 has error 1/2, and a constant c has error at least
  max(|1 − c|, c) ≥ 1/2.
- E₀₁(e^(−x)) = 0.0935703347840396, attained by 1.0935703/(1 + 2.2396787x), alternating at 0,
  0.4122030, 3.4232718.
- Negative control: polynomials do not help. E_m0(e^(−x)) = 1/2 for every m, since a nonconstant
  polynomial is unbounded on [0, ∞).

### 5.2 Reciprocals of polynomials

- **Taylor sections** (`abs_exp_neg_sub_inv_sum_le`). For x ≥ 0,
  |e^(−x) − 1/Σ_(k≤n) x^k/k!| ≤ 2^(−n) [B, Ch. V, (5.10), p. 140]. Route: the error is
  −∫₀^x tⁿ e^(−t) dt / ∫₀^∞ (t + x)ⁿ e^(−t) dt (§4.1 with m = 0 at z = −x), and
  tⁿ ≤ 2^(−n)(t + x)ⁿ for 0 ≤ t ≤ x.
- **Schönhage's theorem** (`schoenhage_bounds`). 1/(12√(n + 3/2)) ≤ 3ⁿ E_0n(e^(−x)) ≤ √2
  [B, Ch. V, Theorem 5.3, (5.11), p. 140, proof pp. 140–143]. Route (Braess): rescaling x ↦ 4x,
  approximate e^(−x/4) by 1/p. The Laguerre coefficients of e^(t/4) are (−1)^k 4/3^(k+1), so the
  least ∫₀^∞ e^(−t)(e^(t/4) − p(t))² dt over p of degree ≤ n is 2/3^(2n+2) [B, (5.12)–(5.13),
  p. 141, where e^(−t/4) is a misprint for e^(t/4)]; a uniform error λ < e^(−a/4)/2,
  a = (4n + 6) log 3, gives through the weighted alternation on [0, a] and Rolle's theorem a
  polynomial too close in that integral, which proves the lower bound; the best weighted
  approximation on [0, b], b = 4n log 3 + log 4, gives the upper bound.
- **Root asymptotics** (prose). E_0n(e^(−x))^(1/n) → 1/3 [B, Theorem 5.3]: the limit of the
  bounds of Schönhage's theorem.

*Needs:* §§4.1, 5.1; [MatrixFunctionsAndMatrixEquations][MF] 4.1 (at m = 0);
ChebyshevSeriesAndRationalApproximation 1.1, 1.4, 1.5 (alternation and
existence in the Haar space e^(−x/2)Πₙ on an interval); [LaguerreJacobi][LJ] 1.1, 1.3, 2.3 (at
α = 0: the Laguerre polynomials, Rodrigues's formula and orthonormality).

**Checks.**

- Sup errors of the reciprocal Taylor sections: 0.20363, 0.068997, 0.011483, 0.00049303 for
  n = 1, 2, 4, 8, against 2^(−n) = 0.5, 0.25, 0.0625, 0.0039063.
- n = 0: 1/(12√(3/2)) = 0.068041 ≤ 1/2 ≤ √2; n = 1: 0.052705 ≤ 3E₀₁ = 0.280711 ≤ 1.414214.
- The minimum (5.13) at n = 0: the best constant 4/3 leaves 2 − 16/9 = 2/9 = 2/3².
- Negative control: the Taylor reciprocals are not optimal; for n = 1 the error 0.20363 is more
  than twice E₀₁ = 0.093570, and 2^(−n) decays more slowly than √2·3^(−n) from n = 1 on.

### 5.3 The (m, 3m) Padé approximants

- **Error 3^(−3m)** (`norm_exp_neg_sub_pade_le`). For x ≥ 0 the denominator `padeDen m (3 * m)` of
  the (m, 3m) approximant is real and positive at −x and |e^(−x) − p(−x)/q(−x)| ≤ 3^(−3m) [B, Ch. V,
  (5.19), p. 143, proof p. 144, where "(5.18) is immediate" refers to (5.19)]. Route: scale the
  normalized Padé polynomials by `(4m)!`, since the degrees are `m` and `3m`. For the scaled
  polynomials p and q, §4.1 at z = −x gives
  `e^(−x) q(−x) − p(−x) = (−1)^(m+1) ∫₀^x [t³(x − t)]^m e^(−t) dt` and
  `q(−x) = ∫₀^∞ [t(t + x)³]^m e^(−t) dt`. On `[0, x]`, the identity
  `t(x + t)³ = 27t³(x − t) + t(x + 7t)(x − 2t)²` bounds the numerator integral by
  `27^(−m)` times the denominator integral.
- **Geometric rate** (prose). E_nn(e^(−x)) ≤ 3^(−n) whenever 3 divides n, from R_(m,3m) ⊆ R_nn
  for n = 3m. It is prose: the headline above.

*Needs:* §4.1; [MatrixFunctionsAndMatrixEquations][MF] 4.1.

**Checks.**

- m = 1, for 4! times the Padé polynomials (§4.1): p(−x) = 24 − 6x, q(−x) = x³ + 6x² + 18x + 24, sup
  error 0.023921 ≤ 1/27 = 0.037037. At x = 1, the denominator integral is
  `4! + 3 · 3! + 3 · 2! + 1! = 49 = 4! · (padeDen 1 3).eval (−1)`. Scaling the normalized value by `5!` instead would give `245`.
- m = 2, 3: sup errors 0.00084062 and 3.0534·10⁻⁵ against 3⁻⁶ = 0.0013717 and 3⁻⁹ = 5.0805·10⁻⁵.
- The identity t(x + t)³ = 27t³(x − t) + t(x + 7t)(x − 2t)² holds as polynomials (sympy).
- Negative control: the ratio n = 3m matters; the (1, 1) approximant (2 − x)/(2 + x) has error
  e^(−x) + (x − 2)/(x + 2), which increases to its supremum 1 on [0, ∞) (0.875 at x = 30, 0.99601
  at x = 1000), far above 1/3.

### 5.4 Geometric lower bounds

- **Degree reduction** (`expDecayError_le_pred_and_le_two_mul`). For n ≥ 1,
  E_nn(e^(−x)) ≤ E_(n−1,n)(e^(−x)) ≤ 2E_nn(e^(−x)) [B, Ch. V, (5.21), p. 144]. Route: if p/q of
  type (n, n) has error ε on [0, ∞), its limit α at ∞ has |α| ≤ ε, and (p − αq)/q has type
  (n − 1, n) and error at most 2ε.
- **Newman's lower bound** (`half_mul_inv_pow_le_expDecayError`). E_nn(e^(−x)) ≥ 54^(−n)/2
  [B, Ch. V, (5.20), p. 144, proof pp. 144–145, the variant of Blatt and Braess of Newman's
  bound 1280^(−n)/2]. Route (Braess): after x ↦ x log 4, take p/q of type (n − 1, n) with
  |4^(−x) − p/q| ≤ λ on [0, 2n], normalize max_(0≤ν≤2n) 2^(−ν)|q(ν)| = 1, bound
  (E − 4I)ⁿ q at the integers through r = q − 4^x p, invert (E − 4I)ⁿ with forward differences
  Δ, and get |q(ν)| < λ 54ⁿ 2^ν, so λ > 54^(−n); then the degree reduction. At n = 0 the bound
  is E₀₀ = 1/2.

*Needs:* §5.1.

**Checks.**

- n = 1: 1/108 = 0.0092593 ≤ E₁₁(e^(−x)), and E₁₁ ≥ E₀₁/2 = 0.046785 by the degree reduction.
- n = 0: 1/2 ≤ E₀₀ = 1/2, with equality.
- Negative control: lowering the denominator degree instead fails. At n = 1,
  E₁₀(e^(−x)) = 1/2 (§5.1) exceeds 2E₁₁(e^(−x)) ≤ 2E₀₁ = 0.187141.

## Downstream consumers

- Rational approximation of the sign function and of the matrix square root, and rational
  methods for the matrix exponential and stiff differential equations, use the |x| bounds of
  Layer 3 through the substitution of §2.2 and the e^(−x) bounds of Layer 5.
- Sharper potential-theoretic results (Stahl's asymptotics for |x|, the Gonchar–Rakhmanov
  constant for e^(−x)) need the elementary bounds here as their starting point and as checks.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Inputs:
- ChebyshevSeriesAndRationalApproximation: rational functions of type
  (m, n), the defect and pole-free rational functions (7.1); existence, uniqueness and alternation
  for best rational approximation (7.2); Chebyshev coefficients and projections (3.1) and the
  convergence of the Chebyshev series of Lipschitz functions (3.2); Haar spaces,
  their alternation theorem and Haar's theorem (1.1, 1.4, 1.5).
- [PolynomialInterpolationAndBestApproximation][PIBA]: the error of best polynomial approximation
  (2.1).
- [LaguerreJacobi][LJ]: the Laguerre polynomials, Rodrigues's formula and their orthogonality
  relation (1.1, 1.3, 2.3).
- [MatrixFunctionsAndMatrixEquations][MF]: the Padé polynomials of e^z (4.1).
- Mathlib: Chebyshev polynomials, `RatFunc`, the Gamma integral, complex exponentials.

Owned here:
- the de la Vallée Poussin mean of the Chebyshev projections with its constants 3 and 4, Rivlin's
  coefficient lower bound, the projections of |x| and the lower bound Eₙ(|x|) ≥ 1/(2π(2n − 1));
- de la Vallée Poussin's quantitative lower bound for rational functions with the defect; the
  evenness of best rational approximations to even functions and the substitution x ↦ x²;
- Newman's function and bound, Braess's lemma, the lower bound e^(−π√(n+1)) and the upper bound
  6n e^(−π√n + 7) for |x|;
- Perron's integral representation of the Padé approximants of e^z with the exact remainder, and
  Meinardus's asymptotics;
- the error of best approximation of e^(−x) on [0, ∞), reciprocal Taylor sections, Schönhage's
  theorem, the (m, 3m) Padé bound, degree reduction and Newman's geometric lower bound.

Not owned:
- existence, uniqueness and the alternation characterization of best rational approximation, the
  Padé table and Baker approximants (ChebyshevSeriesAndRationalApproximation; its §7.2 is the
  equality form of alternation, §2.1 here the inequality with unequal values for rational
  functions; at n = 0 §2.1 is de la Vallée-Poussin's polynomial bound of
  [PolynomialInterpolationAndBestApproximation][PIBA] 2.2 and the polynomial case of the Haar-space
  bound of ChebyshevSeriesAndRationalApproximation 1.4);
- the Padé polynomials of e^z, their order condition and normalized uniqueness
  ([MatrixFunctionsAndMatrixEquations][MF] 4.1), and their exact degrees and leading error constant
  (StiffStabilityDAEsAndGeometricIntegration 1.1); owned here is only Perron's integral
  representation with the exact remainder and its consequences on [−1, 1] and [0, ∞);
- the de la Vallée Poussin operators of [ClassicalApproximationSpaces][CAS] CA-C02, which exist
  on the torus with an unspecified constant; §1.1 here is the explicit algebraic mean with the
  constants 3 and 4 that the lower bound for |x| needs;
- polynomial best approximation, Lebesgue constants and Jackson's theorem for continuous functions
  (PolynomialInterpolationAndBestApproximation); its Jackson bound Eₙ(f) ≤ 6ω(f, 1/n) gives the
  weaker Eₙ(|x|) ≤ 6/n;
- Laguerre polynomials and orthogonality ([LaguerreJacobi][LJ]); Padé approximants of Stieltjes
  series and de Montessus de Ballore (ChebyshevSeriesAndRationalApproximation);
- potential theory, equilibrium measures and the Bernstein–Walsh inequality, which belong to the
  potential theory of orthogonal polynomials and are not used here.

Boundary in one sentence: the rational roadmap owns what best rational approximations are; this
roadmap owns how small they are for |x|, √x through x², e^x and e^(−x), by elementary
constructions and lower bounds, and leaves the potential-theoretic sharp constants beyond.

## Exact supplier contracts

### From ChebyshevSeriesAndRationalApproximation

- 1.1, 1.4, 1.5: a finite-dimensional space in which no nonzero element has as many zeros as its
  dimension is a Haar space; alternation characterizes best approximation in a Haar space on an
  interval; a Haar space has unique best approximations (§5.2, for e^(−x/2)Πₙ).
- 3.1: the definitions `chebyshevCoeff` and `chebyshevProj`, copied verbatim (Layer 1).
- 3.2: the Chebyshev series of a Lipschitz function on [−1, 1] converges to it, with absolutely
  summable coefficients (§1.3).
- 7.1: the definitions `rationalDefect`, `IsRationalOn` and `rationalSet`, copied verbatim
  (Layers 2–4).
- 7.2: every continuous function on [a, b] has exactly one best approximation in
  `rationalSet a b m n` (§2.2, §3.3), and alternation with the defect characterizes it.

### From [PolynomialInterpolationAndBestApproximation][PIBA]

- 2.1: the definitions `polyDegLE` and `bestApproxError`, copied verbatim (Layer 1).

### From [MatrixFunctionsAndMatrixEquations][MF]

- 4.1: the definitions `padeNum` and `padeDen`, copied verbatim (§§4.1, 5.3), and the order
  condition: q e^z − p vanishes to order at least m + n + 1 at 0 (§4.2).

### From [LaguerreJacobi][LJ]

- 1.1, 1.3: the Laguerre polynomials Lₙ^(0) and the Rodrigues formula Lₙ(x) = (eˣ/n!)(e^(−x)xⁿ)^(n)
  (§5.2).
- 2.3: ∫₀^∞ L_m L_n e^(−x) dx = δ_mn at α = 0 (§5.2).

### From Mathlib

- `Polynomial.Chebyshev.T_real_cos`, `RatFunc.num_div_denom`, `Polynomial.roots`,
  `Real.Gamma_nat_eq_factorial`, `Real.Gamma_eq_integral`, `Metric.infDist`, `Complex.exp`.

## Beyond this roadmap

These topics are not targets here; each is material for a further roadmap built on this one.

- Stahl's asymptotics E_nn(|x|) ∼ 8e^(−π√n) and its extension to x^α on [0, 1] (Stahl's papers
  *Best uniform rational approximation of |x| on [−1, 1]* and *Best uniform rational
  approximation of x^α on [0, 1]*; stated without proof in [T, Theorem 25.1]); Bernstein's
  constant lim n Eₙ(|x|) = 0.28016949… of Varga and Carpenter [T, (25.1)–(25.2)].
- The relative rational approximation of √x on a positive interval: Zolotarev's theory, the
  arithmetic–geometric mean step and Theorem 5.5 of [B, Ch. V, §5D, pp. 145–152]. They rest on the
  alternation theorem for weighted rational approximation, which is not a target here.
- The Gonchar–Rakhmanov theorem E_nn(e^(−x))^(1/n) → 1/9.28903… (Halphen's constant) and
  Aptekarev's strong asymptotics [T, Theorem 25.2]; Schönhage's sharper lower bound 13.92^(−n)
  [B, p. 145]; the bounds of Opitz and Scherer [B, p. 144].
- Trefethen's trapezoidal-rule approximants of |x| and e^x on (−∞, 0] with rates e^(−(π/2)√n)
  and e^(−πn/3) [T, Chapter 25, (25.6)–(25.16)], argued there without a theorem.
- Rational approximation of functions of finite smoothness (Popov's theorems), presented in
  Petrushev and Popov, *Rational Approximation of Real Functions*.

## References

- [B] D. Braess, *Nonlinear Approximation Theory*, Springer Series in Computational Mathematics 7,
  Springer, 1986, Ch. I, §1C; Ch. III, §3; Ch. V, §§2, 5.
- [R] T. J. Rivlin, *Chebyshev Polynomials*, 2nd ed., Wiley, 1990, §3.4.
- [T] L. N. Trefethen, *Approximation Theory and Approximation Practice*, SIAM (1st ed. 2013,
  extended ed. 2019), Chapter 25. The author's manuscript was read; it is cited by chapter,
  theorem and equation number only, since its page numbers are not those of the printed book.

[PIBA]: ../PolynomialInterpolationAndBestApproximation/README.md
[LJ]: ../LaguerreJacobi/README.md
[CAS]: ../ClassicalApproximationSpaces/README.md
[MF]: ../MatrixFunctionsAndMatrixEquations/README.md
