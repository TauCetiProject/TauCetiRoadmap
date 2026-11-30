# Roadmap: Gauss quadrature errors, Euler–Maclaurin and extrapolation

**Summary.** This roadmap proves the error theory of the quadrature rules that are built from
orthogonal polynomials and from the trapezoidal rule. It gives:
- the derivative form of the error of the Gauss rule for an arbitrary measure on a bounded
  interval, and the Gauss–Radau and Gauss–Lobatto rules, which fix one or both endpoints as nodes,
  with their degrees of exactness and their error formulas;
- Steklov's theorem that positive rules converge for every continuous function as soon as they
  converge on a dense set, and the near-best bound for the Gauss rule by twice the mass times the
  error of best polynomial approximation;
- the Euler–Maclaurin expansion of the composite trapezoidal rule on a uniform mesh with a mean
  value remainder, and its periodic case;
- Richardson extrapolation for an error expansion in arbitrary increasing powers of a geometric
  step, and the error formula of every entry of the Romberg tableau;
- on [−1, 1], the Clenshaw–Curtis rule with its positive weights and its convergence, and the
  Clenshaw–Curtis and Gauss–Legendre error rates for analytic integrands and for integrands with
  a derivative of bounded variation.

The Gauss rules themselves, their positive Christoffel numbers, the location of the zeros and the
convergence of Gauss quadrature come from
[SpecialFunctionsOrthogonalPolynomialsGeneral][OPG], whose kernel polynomials also give the
Radau and Lobatto measures. The Euler–Maclaurin formula at integer endpoints comes from
[AsymptoticExpansions][AE]. [QuadratureRulesAndPeanoKernels][QRPK] supplies Peano kernels, the
mean value form of the composite trapezoidal error, one Richardson step and the convergence
criterion for rules with signed weights; this roadmap extends its trapezoidal error and single
Richardson step to the full Euler–Maclaurin expansion and the Romberg tableau.
[RungePhenomenonAndLebesgueConstants][RPL] supplies the error of Hermite interpolation, and the
rates on [−1, 1] rest on the decay of Chebyshev coefficients and on aliasing at the Chebyshev
points, which ChebyshevSeriesAndRationalApproximation supplies. The roadmap is a synthesis of
Gautschi's two books, Stoer–Bulirsch, Brass–Petras, Kress, Trefethen's book and his 2008 paper
comparing Gauss and Clenshaw–Curtis quadrature; it follows none of them section by section.

## How to read the build

Each layer has numbered subsections. Each subsection lists its targets as bold headlines with
their Lean names, a source locator for a headline that restates a source result (theorem,
definition or equation number with its printed page; Trefethen's book and paper by chapter or
section, theorem and equation only, see References) and a proof route for a corollary or
adaptation, a *Needs:* line, and **Checks**, sanity checks with the values computed for them.
`Suggested.lean` states the headlines that carry a Lean name, each with every conclusion the
README attaches to it, and the definitions those statements need; it is not an exhaustive
acceptance test, and the other headlines are targets of the same standing, stated in prose.

Layer 1 (errors of the Gauss, Radau and Lobatto rules) uses the orthogonal-polynomial suppliers
and Hermite interpolation. Layer 2 (convergence) uses Layer 1 only through the Gauss rule, and
the near-best bound uses the error of best approximation. Layer 3 (Euler–Maclaurin) uses only
the interior mean value step of 1.1 from Layers 1–2. Layer 4 (extrapolation) is algebra on
sequences, applied to Layer 3. Layer 5 ([−1, 1]) uses Layer 2 for convergence, Gauss–Legendre
from the suppliers, and the Chebyshev coefficient bounds.

## Conventions

- A quadrature rule with m nodes is a pair `w x : Fin m → ℝ` of weights and nodes, applied to f
  as Σᵢ wᵢ f(xᵢ); its error is the integral minus the rule, the sign convention of all sources
  and of QuadratureRulesAndPeanoKernels. Nodes are distinct wherever a rule is built here
  (`radau_lobatto_spec`); the convergence theorems of Layer 2 do not need distinct nodes.
- The measure is `μ : Measure ℝ`. Concentrated on [a, b] means μ-almost every point lies in
  [a, b]; atoms at a or b are allowed. The orthogonality measures, the moment pairing, the monic
  orthogonal polynomials πₙ = `monic μ n`, hₙ = `normSq μ (monic μ) n` = ∫ πₙ² dμ, the zeros
  `zeros μ n` and the Christoffel numbers `christoffelNumber μ n` are verbatim local copies of the
  definitions of [SpecialFunctionsOrthogonalPolynomialsGeneral][OPG]; the n-point Gauss rule is
  the pair (`christoffelNumber μ n`, `zeros μ n`), and n = 0 is the empty rule.
- Derivatives of a function on [a, b] are taken within [a, b] (`iteratedDerivWithin`), and Cᵏ on
  [a, b] is `ContDiffOn`. Global smoothness is not assumed, so a function that is smooth only on
  [a, b] (such as √(x + 1) on [0, 1]) is covered.
- The composite trapezoidal rule with N subintervals is Mathlib's `trapezoidal_integral f N a b`,
  with h = (b − a)/N. Bernoulli numbers are Mathlib's `bernoulli` (B₁ = −1/2, never used here;
  only even indices occur).
- On [−1, 1], Lebesgue measure is `legendreMeasure`, the (n + 1)-point Gauss–Legendre rule is the
  Gauss rule of `legendreMeasure` with n + 1 nodes, and the n + 1 Chebyshev points cos(jπ/n),
  j = 0, …, n, are Mathlib's `Polynomial.Chebyshev.node`. The count n + 1 for both rules is
  Trefethen's, so that the two rules use the same number of function values.
- The error of best uniform approximation Eₙ(f) on [a, b] is the local copy `bestApproxError` of
  [PolynomialInterpolationAndBestApproximation][PIBA] 2.1, applied to the restriction of f to
  [a, b]. The Bernstein ellipse is the local copy `bernsteinEllipse` of
  ChebyshevSeriesAndRationalApproximation 5.1. Variation is `eVariationOn`, an extended real, and
  every bound using it assumes it finite.
- Quantities that would need a junk value are avoided: Romberg entries are used only for k ≤ i,
  Richardson columns only along j + k, the Clenshaw–Curtis rule only for n ≥ 1 (the Chebyshev
  points degenerate at n = 0), and the bounded-variation rates only in their stated ranges.

## Layer 1: the errors of the Gauss, Radau and Lobatto rules

### 1.1 The Gauss error formula

- **Gauss error** (`exists_gauss_remainder`). Let μ be an orthogonality measure concentrated on
  [a, b] and f of class C²ⁿ on [a, b]. Then for some ξ ∈ (a, b), the error of the n-point Gauss
  rule is f⁽²ⁿ⁾(ξ)/(2n)! · hₙ [Gautschi OP, Corollary to Theorem 1.48, (1.4.14), p. 24]. For
  n = 0 this is the first mean value theorem for integrals.

Route, for n ≥ 1 (n = 0 is the last step with g = f). The Hermite interpolant H of f at the zeros
with multiplicity 2, of degree below 2n, exists by ArithmeticInterpolationDeterminants 1.1 (its
ordinary-derivative form over ℝ). The Gauss rule integrates H exactly (OP General 5.3) and agrees
with the rule for f, so the error is ∫ (f − H) dμ. Put F = f⁽²ⁿ⁾/(2n)!, continuous on [a, b].
The zeros lie in (a, b) (OP General 5.1). For t ∈ (a, b), RungePhenomenonAndLebesgueConstants
1.2 on the closed interval spanned by t and the zeros, which lies in (a, b), gives
f(t) − H(t) = F(ηₜ) πₙ(t)² with ηₜ in that interval. The quotient g = (f − H)/πₙ² extends
continuously to [a, b] (at a zero it is a divided difference of f), and g(t) ∈ F((a, b)) for
every t ∈ (a, b): off the zeros by the formula, and at a zero as a limit of values F(ηₛ) with
ηₛ in a fixed closed subinterval of (a, b), on which F is continuous. The error is ∫ g πₙ² dμ,
and c = ∫ g πₙ² dμ / hₙ lies between the infimum and the supremum of g on [a, b]. Since g is
continuous and πₙ² > 0 off the zeros, if c equals the infimum or the supremum then g = c at every
point of the support of μ other than a zero, and some of these lie in (a, b) (the support is
infinite and contained in [a, b]); otherwise c lies strictly between two values of g on (a, b), by
continuity, and is a value of g there by the intermediate value theorem. Either way c = g(t₀) = F(η)
with t₀, η ∈ (a, b), and ξ = η. The interior step is what endpoint atoms require; Mathlib's
`exists_eq_const_mul_setIntegral_of_nonneg` gives only a point of [a, b].

*Needs:* OP General 2.1–2.3, 5.1, 5.3; ArithmeticInterpolationDeterminants 1.1;
RungePhenomenonAndLebesgueConstants 1.2.

**Checks.**

- Lebesgue measure on [−1, 1]: h₁ = 2/3, h₂ = 8/45, h₃ = 8/175; the error on t²ⁿ equals hₙ
  for n = 0, …, 3 (f⁽²ⁿ⁾ = (2n)!). For f = eᵗ and n = 2 the error is 1.0403504 · h₂/4!, so
  ξ = 0.0395576.
- Lebesgue measure on [0, 1] plus unit atoms at 0 and 1: n = 1 has the node 1/2 with weight 3 and
  h₁ = 7/12; for eᵗ the quotient f''(ξ) = 1.6813709 lies in (1, e), so ξ ∈ (0, 1) despite the
  atoms.
- Negative control: concentration on [a, b] is needed. Lebesgue measure on [−1, 1] is not
  concentrated on [0, 1]; for f = t³ and n = 1 the error is 0, which forces f''(ξ) = 6ξ = 0 and
  ξ = 0 ∉ (0, 1).
- The weight eᵗ on [0, 1], n = 1: the single node is 0.5819767, while the mean value point for
  f = t³ is 0.5495990; ξ need not lie in the convex hull of the nodes.
- The interior form of the mean value theorem needs positive weight in (a, b): for the Dirac
  measure at 0 on [0, 1] and g = t, ∫ g = 0 = g(ξ) only at ξ = 0.

### 1.2 The Radau and Lobatto rules

- **Interpolatory weights** (`interpWeight`). For nodes x, wᵢ = ∫ ℓᵢ dμ with ℓᵢ the Lagrange
  basis polynomials of the nodes (`Lagrange.basis`).
- **Radau and Lobatto measures** (`radauMeasure`, `lobattoMeasure`). |t − a| dμ(t) and
  |t − a| |t − b| dμ(t); on [a, b] these are (t − a) dμ and (t − a)(b − t) dμ
  [Gautschi OP, (1.4.21)–(1.4.22), pp. 25–26].
- **Radau and Lobatto nodes** (`radauNode`, `lobattoNode`). The n + 1 Radau nodes are a followed
  by the zeros of πₙ of the Radau measure; the n + 2 Lobatto nodes are a, the zeros of πₙ of
  the Lobatto measure, and b [Gautschi OP, (1.4.21)–(1.4.22), pp. 25–26].
- **Well-posedness** (`radau_lobatto_spec`). For an orthogonality measure concentrated on [a, b],
  both measures are orthogonality measures, both node families are injective, and the interior
  nodes lie in (a, b). Route: OP General 6.1 with y = a, and again with y = b for the Radau
  measure; OP General 5.1 for the location; a < b because the support is infinite.

*Needs:* OP General 2.1, 5.1, 6.1.

**Checks.**

- Lebesgue measure on [−1, 1], n = 1: Radau nodes −1, 1/3 with weights 1/2, 3/2; Lobatto nodes
  −1, 0, 1 with weights 1/3, 4/3, 1/3 (Simpson's rule).
- n = 0: the Radau rule is μ(ℝ) times f(a); the Lobatto nodes a, b with Lebesgue measure on
  [−1, 1] give the trapezoidal rule, weights 1, 1.
- Negative control: the endpoint matters. With the fixed node 0 inside (−1, 1) in place of a,
  the two-point rule with nodes 0 and the zero 0 of π₁ for |t| dt is not even defined (the nodes
  coincide); the construction needs the fixed node on one side of the support, as in OP
  General 6.1.

### 1.3 The Radau rule

- **Exactness and positivity** (`radau_exact`). The (n + 1)-point Radau rule is exact for every
  polynomial of degree at most 2n [Gautschi OP, (1.4.21) and p. 26], and its weights are positive.
  Route for positivity: the interior weights are the Christoffel numbers of the Radau measure
  divided by xᵢ − a > 0, and the weight at a is ∫ πₙ(·; μₐ)² dμ / πₙ(a; μₐ)² > 0, by
  exactness applied to πₙ(·; μₐ)², a polynomial of degree 2n vanishing at the interior nodes.
- **Radau error** (`exists_radau_remainder`). For f of class C²ⁿ⁺¹ on [a, b], the error is
  γ f⁽²ⁿ⁺¹⁾(ξ)/(2n+1)! for some ξ ∈ [a, b], with γ = ∫ πₙ(·; μₐ)² dμₐ > 0
  [Gautschi OP, (1.4.23), p. 26]. Route: as in 1.1, with the node a simple and the interior nodes
  double; the weight (t − a) πₙ(t; μₐ)² is nonnegative on [a, b].

*Needs:* 1.1, 1.2; OP General 5.3.

**Checks.**

- Lebesgue measure on [−1, 1]: γ = 4/9, 8/75, 0.0261224 for n = 1, 2, 3, equal to the error on
  t²ⁿ⁺¹; n = 2 has nodes −1, (1 ∓ √6)/5 and weights 2/9, (16 + √6)/18, (16 − √6)/18.
- Lebesgue measure on [0, 1] plus unit atoms at 0 and 1, n = 1: nodes 0, 8/9, weights 21/16,
  27/16, γ = 0.0648148; the weight eᵗ on [0, 1]: all weights positive for n ≤ 3, and the quotient
  for f = eᵗ lies in [1, e].
- Negative control: the degree 2n is sharp; the error on t²ⁿ⁺¹ is γ ≠ 0, so a claim of degree
  2n + 1 (the Lobatto degree) fails.

### 1.4 The Lobatto rule

- **Exactness and positivity** (`lobatto_exact`). The (n + 2)-point Lobatto rule is exact for
  every polynomial of degree at most 2n + 1 [Gautschi OP, (1.4.22) and p. 26], and its weights
  are positive. Route for positivity: the interior weights are the Christoffel numbers of the
  Lobatto measure divided by (xᵢ − a)(b − xᵢ) > 0, and exactness on (b − t) `π_n(t; μ_{a,b})²`,
  of degree 2n + 1, gives the weight at a, and symmetrically at b.
- **Lobatto error** (`exists_lobatto_remainder`). For f of class C²ⁿ⁺² on [a, b], the error is
  −γ f⁽²ⁿ⁺²⁾(ξ)/(2n+2)! for some ξ ∈ [a, b], with γ = `∫ π_n(·; μ_{a,b})² dμ_{a,b}` > 0
  [Gautschi OP, (1.4.24), p. 26]. Route: as for Radau, with the weight
  (t − a)(b − t) `π_n(t; μ_{a,b})²` ≥ 0 and the sign of (t − a)(t − b).

*Needs:* 1.1, 1.2.

**Checks.**

- Lebesgue measure on [−1, 1]: γ = 4/3, 4/15, 32/525, 0.0145125 for n = 0, …, 3, and the error on
  t²ⁿ⁺² is −γ; n = 2 has the nodes ±1/√5 and weights 1/6, 5/6.
- Lebesgue measure on [0, 1] plus unit atoms at 0 and 1, n = 1: nodes 0, 1/2, 1 with weights
  7/6, 2/3, 7/6, γ = 1/120. The quotient −error · (2n+2)!/γ for f = eᵗ and n ≤ 3 lies in the
  range of eᵗ on the interval: 1.1036, 1.0486, 1.0338, 1.0263 on [−1, 1] (range [e⁻¹, e]), and
  between 1.659 and 1.719 for the two test measures on [0, 1] (range [1, e]).
- Negative control: the sign; n = 0 with Lebesgue measure on [−1, 1] is the trapezoidal rule,
  whose error on t² is 2/3 − 2 = −4/3 = −γ, so the formula with +γ fails.

## Layer 2: convergence of positive rules

### 2.1 Steklov's theorem

- **Steklov** (`tendsto_sum_iff_of_nonneg`). Let μ be a finite measure concentrated on [a, b] and
  let rules with nonnegative weights and nodes in [a, b] have weight sums converging to μ(ℝ).
  They converge for every continuous function on [a, b] iff they converge on a dense subset of
  C([a, b]) [Kress, Corollary 12.5, p. 222]. The functions of C([a, b]) enter through
  `Set.IccExtend`.
- **Polynomial form** (`tendsto_sum_of_nonneg_of_exact`). Positive rules that are eventually exact
  on every polynomial converge for every continuous function. Route: the polynomials are dense
  (Weierstrass), and exactness on 1 gives the weight sums.

The convergence of Gauss quadrature is OP General 5.5 and is consumed, not restated; it is also
the case of the polynomial form with the Gauss rules. The criterion for rules with signed
weights and distinct nodes (convergence on the polynomials and bounded Σ|wᵢ|; Kress,
Theorem 12.4, p. 222, attributes the dense-set form to Szegő) is QuadratureRulesAndPeanoKernels
4.1.

*Needs:* Mathlib's Weierstrass theorem.

**Checks.**

- The composite trapezoidal rule for √x on [0, 1] (positive weights, not exact on any polynomial
  of degree 2): 0.5, 0.6035534, 0.6432830, 0.6581302, 0.6635812 for N = 1, 2, 4, 8, 16, tending to
  2/3.
- The Radau rules of 1.3 satisfy the polynomial form, since they are exact to degree 2n.
- Negative control: the nonnegative weights are needed. The 9-point Newton–Cotes rule on [0, 1]
  has the weights 989, 5888, −928, 10496, −4540, 10496, −928, 5888, 989 divided by 28350, and
  the Newton–Cotes rules are exact to degree n with weight sum 1, yet they diverge for some
  continuous function [Brass–Petras, consequence of Theorem 5.2.1, p. 107].

### 2.2 The Gauss rule is near-best

- **Near-best bound** (`abs_integral_sub_gauss_le`). For an orthogonality measure concentrated on
  [a, b], n ≥ 1 and f continuous on [a, b], the error of the n-point Gauss rule is at most
  2 μ(ℝ) E₂ₙ₋₁(f) [Gautschi NA, §3.2.3(c), pp. 175–176]. Route: subtract the best
  approximation of degree 2n − 1, which the rule integrates exactly; the rule and the integral
  are each bounded by μ(ℝ) times the sup norm, since the weights are positive with sum μ(ℝ).

*Needs:* OP General 5.3; PolynomialInterpolationAndBestApproximation 2.1.

**Checks.**

- f = |x|, Lebesgue measure on [−1, 1]: n = 1 has error 1 against the bound 2 · 2 · E₁ = 2
  (E₁ = 1/2); n = 2 has error 1 − 2/√3 = −0.1547005, of absolute value 0.1547005, against
  2 · 2 · E₃ = 1/2 (E₃ = E₂ = 1/8).
- A polynomial of degree at most 2n − 1 has E₂ₙ₋₁ = 0 and the bound gives exactness.
- Negative control: n ≥ 1 is needed. For n = 0 the rule is empty, 2n − 1 truncates to 0 in ℕ,
  and f = 1 has error μ(ℝ) while E₀(1) = 0.

## Layer 3: the Euler–Maclaurin expansion of the trapezoidal rule

### 3.1 The expansion on a uniform mesh

- **Euler–Maclaurin with mean value remainder** (`exists_compositeTrapezoid_eulerMaclaurin`). For
  a < b, N ≥ 1, h = (b − a)/N and f of class C²ᵐ⁺² on [a, b],
  T(h) = ∫ f + Σₗ₌₁ᵐ B₂ₗ/(2l)! h²ˡ (f⁽²ˡ⁻¹⁾(b) − f⁽²ˡ⁻¹⁾(a))
  + B₂ₘ₊₂/(2m+2)! h²ᵐ⁺² (b − a) f⁽²ᵐ⁺²⁾(ξ) for some ξ ∈ (a, b) [Stoer–Bulirsch, (3.3.4),
  p. 157; Brass–Petras, Theorem 7.1.1, p. 212]. Route: AsymptoticExpansions 13.1 with m + 1 terms
  on each mesh cell after the affine change x = a + h s; the kernel B₂ₘ₊₂ − B₂ₘ₊₂({s}) has
  constant sign and vanishes only at the mesh points [Stoer–Bulirsch, pp. 158–159], which gives
  the mean value form with ξ ∈ (a, b) by the interior step of the route of 1.1 (Lebesgue measure
  in place of μ). For m = 0 the formula with ξ ∈ [a, b] is QuadratureRulesAndPeanoKernels 2.1,
  the mean value form of Mathlib's bound `trapezoidal_error_le_of_c2`; the headline sharpens it to
  ξ ∈ (a, b).

*Needs:* AsymptoticExpansions 13.1; 1.1 (the interior step).

**Checks.**

- f = x⁴ on [0, 1], N = 1: T − I = 3/10 = (1/12) · 12ξ² with ξ = √0.3 = 0.5477226 (m = 0); for
  m = 1 the remainder is 3/10 − 1/3 = −1/30 = B₄/4! · 24 exactly.
- f = eˣ on [0, 1], N = 1, m = 0: T − I = 0.1408591 = f''(ξ)/12 with ξ = 0.524911; for m ≤ 2 and
  N ≤ 4 the quotient f⁽²ᵐ⁺²⁾(ξ) lies in (1, e).
- Negative control: the powers of h. For x⁴, N = 2 and m = 1 the remainder is −1/480 =
  B₄/4! · (1/2)⁴ · 24, while the same formula with (b − a) in place of h gives −1/30.

### 3.2 The periodic case

- **Periodic integrands** (`trapezoidal_sub_integral_of_periodic`). If f is (b − a)-periodic and
  of class C²ᵐ⁺² on ℝ, the boundary sum vanishes: the error T(h) − ∫ f is
  B₂ₘ₊₂/(2m+2)! h²ᵐ⁺² (b − a) f⁽²ᵐ⁺²⁾(ξ) for some ξ ∈ (a, b). Route: 3.1 and periodicity of
  the odd derivatives.

Hence the error is at most |B₂ₘ₊₂| (b − a) M h²ᵐ⁺²/(2m+2)! when |f⁽²ᵐ⁺²⁾| ≤ M, by inserting the
bound at ξ; this remark carries no Lean name. It also follows from QuadratureRulesAndPeanoKernels
5.1, whose hypothesis on the odd derivatives periodicity supplies.

*Needs:* 3.1.

**Checks.**

- f = 1/(2 − cos 2πx) on [0, 1], ∫ f = 1/√3: T = 2/3, 7/12, 0.5773810 for N = 2, 4, 8, errors
  0.0893164, 0.0059831, 0.0000307, each within the bound for m = 0, 1, 2.
- cos 2πx on [0, 1]: N = 2 gives T = 0 = ∫ f exactly; N = 1 gives T = 1, error 1, within the
  m = 0 bound (1/6)(2π)²/2 = 3.2899.
- Negative control: periodicity is needed. eˣ on [0, 1] has T − I = (e − 1)h²/12 + O(h⁴), so the
  error is not O(h⁴) and the m = 1 form without boundary terms fails.

## Layer 4: Richardson extrapolation and Romberg integration

### 4.1 Richardson extrapolation

- **Richardson tableau** (`richardsonTableau`). For values Aⱼ = A(hⱼ) on hⱼ = qʲ h₀ and
  exponents p₀ < p₁ < ⋯, `T_{j,0} = A_j` and
  `T_{j,k+1} = T_{j,k} + (T_{j,k} − T_{j−1,k})/(q^{−p_k} − 1)` [Gautschi NA, (3.84) and (3.87),
  p. 191]. It is used only at `T_{j+k,k}`.
- **Convergence orders** (`richardsonTableau_sub_isBigO`). If 0 < q < 1, 0 < p₀ < p₁ < ⋯ and
  Aⱼ has the expansion `a₀ + Σ_{i<k} c_i h_j^{p_i} + O(h_j^{p_k})` for every k ≤ K, then column
  k ≤ K converges to a₀ with order `h^{p_k}` [Gautschi NA, Theorem 3.2.2, p. 191].

*Needs:* nothing beyond Mathlib asymptotics.

**Checks.**

- Aⱼ = 3 + 5 hⱼ + 7 hⱼ² with q = 1/2 and p = (1, 2): `T_{j,1} = 2A_j − A_{j−1} = 3 − 14 h_j²`
  (−7/32 at j = 3) and `T_{j,2} = 3` exactly.
- Exponents 1, 2.5, 4, 6: the observed orders of columns 0–3 are 1.00001, 2.49999, 4.0, 6.0.
- Negative control: the denominator. With `q^{p_k} − 1` in place of `q^{−p_k} − 1`, the first
  example gives `T_{3,1} − 3 = 169/64` instead of −7/32; and with p₀ = 0 the denominator vanishes.

### 4.2 Romberg integration

- **Romberg tableau** (`romberg`). The Richardson tableau of the trapezoidal sums with 2ʲ
  subintervals, q = 1/2 and the exponents 2k + 2 [Stoer–Bulirsch, (3.4.3), p. 161].
- **Romberg error** (`exists_romberg_sub_integral_eq`). For k ≤ i, f of class C²ᵏ⁺² on
  [a, b] and hⱼ = (b − a)/2ʲ, `T_{i,k}` − ∫ f = (b − a) hᵢ₋ₖ² ⋯ hᵢ² (−1)ᵏ B₂ₖ₊₂/(2k+2)!
  f⁽²ᵏ⁺²⁾(ξ) for some ξ ∈ [a, b] [Stoer–Bulirsch, (3.4.7), p. 165; Brass–Petras,
  Theorem 7.6.5, p. 251]. Brass–Petras prove it through the Peano kernel of `T_{i,k}`, which has
  constant sign, with ξ ∈ [a, b], the form of QuadratureRulesAndPeanoKernels 1.2 used here;
  Stoer–Bulirsch state it with ξ ∈ (a, b) and cite Bauer, Rutishauser and Stiefel.

*Needs:* 3.1, 4.1; QuadratureRulesAndPeanoKernels 1.1–1.2 (Peano kernel and its sign form).

**Checks.**

- f = x⁴ on [0, 1]: T₀₀ = 1/2, T₁₀ = 9/32, T₁₁ = 5/24 (Simpson's rule), and T₁₁ − 1/5 = 1/120 =
  1 · (1 · 1/4) · (1/30)/4! · 24 exactly.
- f = x⁶: T₂₂ = 55/384 (Boole's rule) and T₂₂ − 1/7 = 1/2688 = (1/64)(1/42)/6! · 720 exactly; for
  x¹⁰ and eˣ, k ≤ 3 and k ≤ i ≤ k + 2, the quotient f⁽²ᵏ⁺²⁾(ξ) lies in the range of
  f⁽²ᵏ⁺²⁾ on [0, 1].
- Negative control: k ≤ i is needed. T₀₁ falls back on T₀₀ = 1/2 (no entry `T_{−1,0}`), with error
  3/10 for x⁴, while the formula gives 1/30.

## Layer 5: Clenshaw–Curtis and Gauss–Legendre quadrature on [−1, 1]

### 5.1 Integrals of Chebyshev polynomials

- **Legendre measure** (`legendreMeasure`). Lebesgue measure restricted to [−1, 1].
- **Integrals of Tₖ** (`integral_chebyshevT`). ∫₋₁^1 Tₖ = 2/(1 − k²) for even k and 0 for odd
  k [Trefethen, (19.6)].

**Checks.**

- k = 0, 2, 4: 2, −2/3, −2/15; k = 1, 3: 0.
- The formula holds for k ≤ 11 numerically.
- Negative control: the parity. For k = 3 the even formula gives −1/4, not 0.

### 5.2 The Clenshaw–Curtis rule

- **Nodes and weights** (`ccNode`, `ccWeight`). The n + 1 Chebyshev points and the interpolatory
  weights of them for Lebesgue measure on [−1, 1] [Brass–Petras, Definition 5.3.1, p. 110;
  Trefethen, Chapter 19].
- **Positivity, symmetry and exactness** (`ccWeight_pos_and_exact`). For n ≥ 1 the weights are
  positive [Brass–Petras, Theorem 5.4.1 (Imhof), p. 115] and symmetric, and the rule is exact for
  every polynomial of degree at most n, and at most n + 1 when n is even (symmetry and odd parity
  of Tₙ₊₁).
- **Convergence** (`tendsto_clenshawCurtis`). The rules converge for every continuous function on
  [−1, 1]. Route: positivity, exactness and 2.1.

*Needs:* 2.1, 5.1; Mathlib `Lagrange.basis`, `Polynomial.Chebyshev.node`.

**Checks.**

- Weights: n = 1: 1, 1; n = 2: 1/3, 4/3, 1/3 (Simpson); n = 3: 1/9, 8/9, 8/9, 1/9;
  n = 4: 1/15, 8/15, 4/5, 8/15, 1/15. For n ≤ 20 they are positive, symmetric, sum to 2, and the
  exact degree is n for odd n and n + 1 for even n.
- n = 3 is not exact for x⁴: the rule gives 1/3 against 2/5.
- Negative control: n ≥ 1 is needed. At n = 0 the single point is cos 0 = 1 with weight 2, and the
  even-n clause would claim exactness for x, which has integral 0 against the rule's 2.

### 5.3 Analytic integrands

- **Geometric rates** (`norm_integral_sub_quadrature_le_of_analyticOnEllipse`). If f is analytic on
  the Bernstein ellipse E_ρ, ρ > 1, and |f| ≤ M there, the (n + 1)-point Clenshaw–Curtis error is
  at most (64/15) M ρ¹⁻ⁿ/(ρ² − 1) for n ≥ 2, and the (n + 1)-point Gauss–Legendre error at most
  (64/15) M ρ⁻²ⁿ/(ρ² − 1) for n ≥ 0 [Trefethen, Theorem 19.3, (19.7)–(19.8), with n ≥ 1 for
  Gauss]; [Trefethen 2008, Theorem 4.5, (4.14), for Gauss at every n ≥ 0, with (ρ − 1)ρ in
  place of ρ² − 1]. Route:
  the Chebyshev series of f converges absolutely and uniformly on [−1, 1]
  (ChebyshevSeriesAndRationalApproximation 3.2), so the error is Σ aₖ E(Tₖ); the odd k
  contribute nothing, the coefficient bound |aₖ| ≤ 2Mρ⁻ᵏ is its 5.2, the terms with
  k ≤ 2n + 1 vanish for Gauss (exactness, OP General 5.3) and those with k ≤ n for
  Clenshaw–Curtis (aliasing, its 3.3, and exactness on Tₘ, m ≤ n), and |E(Tₖ)| ≤ 32/15 for even
  k ≥ 4 by 5.1 and the positive weights summing to 2; for Gauss at n = 0 the term k = 2 also
  enters, with |E(T₂)| = |−2/3 + 2| = 4/3.

*Needs:* 5.1, 5.2; OP General 5.3; ChebyshevSeriesAndRationalApproximation 3.2, 3.3, 5.1–5.2.

**Checks.**

- f = 1/(x − 2), ρ = 3, M = 3 (the semi-axis (ρ + ρ⁻¹)/2 = 5/3 leaves distance 1/3 to the
  pole): Gauss errors 0.09861, 7.703e−3, 5.731e−4, 3.047e−6 for n = 0, 1, 2, 4 against the
  bounds 1.6, 0.1778, 0.01975, 2.439e−4; Clenshaw–Curtis errors 0.0125, 1.996e−4, 1.061e−7
  for n = 2, 4, 8 against 0.5333, 0.05926, 7.316e−4.
- f = 1: both rules are exact (weights sum to 2), error 0.
- Negative control: the Clenshaw–Curtis range n ≥ 2. At n = 1 the rule is the trapezoidal rule
  and the error for f = z² is 4/3, while the bound (64/15) M/(ρ² − 1) with M = ((ρ + ρ⁻¹)/2)² is
  1.0991 at ρ = 10.

### 5.4 Integrands with a derivative of bounded variation

- **Algebraic rates** (`abs_integral_sub_quadrature_le_of_boundedVariation`). Let ν ≥ 1, let
  f, …, `f^{(ν−1)}` be absolutely continuous on [−1, 1] (`AbsolutelyContinuousOnInterval`) and let
  `f^{(ν)}` agree almost everywhere with a function of finite variation V. The (n + 1)-point
  Clenshaw–Curtis error is at most (32/15) V/(πν(n − ν)^ν) for n > ν [Trefethen, Theorem 19.4,
  (19.9)], and the (n + 1)-point Gauss–Legendre error at most (32/15) V/(πν(2n + 1 − ν)^ν) for
  2n ≥ ν. The Gauss bound is that of [Trefethen 2008, Theorem 4.5, (4.13)] with half its
  constant: there the constant is 64/15 and V is the Chebyshev-weighted norm `‖f^{(ν)}‖_T` of its
  (4.5), which is at least the total variation, so the statement here is stronger on both
  counts; the route below gains the factor 1/2 by bounding each even term by the mean of its
  coefficient bound and the preceding one. It replaces (19.10) as printed in the author's
  manuscript of 2018 of [Trefethen], the copy read for this roadmap, which states
  (32/15) `V/(πν(n − 2ν − 1)^{2ν+1})` for n > 2ν + 1, a bound that is false (Checks); the
  published editions were not compared. Route: the Chebyshev series of f converges absolutely
  and uniformly (ChebyshevSeriesAndRationalApproximation 3.2, f being Lipschitz), so the error is
  Σ aₖ E(Tₖ), with E(Tₖ) = 0 for odd k (both rules are symmetric) and |E(Tₖ)| ≤ 2 + 2/15
  for even k ≥ 4 (5.1, positive weights summing to 2). ChebyshevSeriesAndRationalApproximation
  3.4 gives |aₖ| ≤ bₖ = 2V/(πk(k − 1)⋯(k − ν)) for k ≥ ν + 1, and bₖ is decreasing, so each
  even term is at most the mean of bₖ and bₖ₋₁, and `Σ_{k ≥ m} 1/(k(k − 1)⋯(k − ν))` =
  1/(ν(m − 1)⋯(m − ν)) for m ≥ ν + 1. For Gauss the terms with k ≤ 2n + 1 vanish (exactness,
  OP General 5.3) and the sum starts at m = 2n + 1; for Clenshaw–Curtis the terms with k ≤ n vanish
  by aliasing (its 3.3) and exactness on Tₘ, m ≤ n, and the sum starts at m = n.

*Needs:* 5.1, 5.2; OP General 5.3; ChebyshevSeriesAndRationalApproximation 3.2–3.4.

**Checks.**

- f = |x| (ν = 1, V = 2): Gauss–Legendre errors 0.0551496, 0.0183102, 0.0053784 for n = 4, 8, 16
  against the bounds 0.169765, 0.0848826, 0.0424413.
- Negative control, the form `(n − 2ν − 1)^{2ν+1}` of (19.10): for |x| it gives 0.010865 and
  6.18e−4 at n = 8, 16, below the true errors 0.0183102 and 0.0053784; for
  f = sgn(x − 0.3)|x − 0.3|²/2 (ν = 2, V = 2) it gives 8.942e−7 at n = 20 against the error
  2.771e−5, while the bound of the headline is 4.465e−4.
- f = sgn(x − c)|x − c|^ν/ν! for ν = 1, 2, 3 and c = 0, 0.3, 0.95: both bounds hold for
  n = 4, …, 48, and the Clenshaw–Curtis errors also lie below the Gauss bound of the headline.

## Downstream consumers

- Spectral collocation and spectral Galerkin methods: Gauss–Lobatto exactness (1.4) for the
  discrete inner products, and the rates of Layer 5 for the quadrature errors.
- Numerical integration in practice: the Romberg error (4.2) and the periodic trapezoidal error
  (3.2) as the error models of extrapolation codes.

## Scope and ownership

The roadmap is complete when Tau Ceti proves every statement of `Suggested.lean` and the prose
targets of the layers above.

Inputs:
- [SpecialFunctionsOrthogonalPolynomialsGeneral][OPG]: orthogonality measures and the monic
  orthogonal polynomials (2.1–2.3), zeros (5.1), Gauss quadrature and the
  Christoffel numbers (5.3), convergence of Gauss quadrature (5.5), kernel polynomials (6.1).
- [AsymptoticExpansions][AE]: Euler–Maclaurin at integer endpoints (13.1).
- [ArithmeticInterpolationDeterminants][AID]: existence of the Hermite interpolant (1.1).
- [PolynomialInterpolationAndBestApproximation][PIBA]: the error of best approximation (2.1).
- [RungePhenomenonAndLebesgueConstants][RPL]: the error of Hermite interpolation (1.2).
- [QuadratureRulesAndPeanoKernels][QRPK]: Peano kernels (1.1–1.2), the trapezoidal error and
  one Richardson step (2.1, 2.4), the convergence criterion for signed weights (4.1), the
  periodic bound (5.1).
- ChebyshevSeriesAndRationalApproximation: absolute convergence of Chebyshev series (3.2),
  aliasing (3.3), the bounded-variation coefficient bound (3.4), the Bernstein ellipse (5.1) and
  the analytic coefficient bound (5.2).

Owned here:
- the Gauss error formula for an arbitrary measure on a bounded interval, with the interior
  mean value theorem for measures with endpoint atoms;
- the Gauss–Radau and Gauss–Lobatto rules: measures, nodes, exactness, positivity, error
  formulas;
- Steklov's theorem and the near-best bound for the Gauss rule;
- the Euler–Maclaurin expansion of the composite trapezoidal rule on a uniform mesh with a mean
  value remainder, and its periodic case;
- the Richardson tableau with general exponents and the Romberg error formula;
- the Clenshaw–Curtis rule and the analytic and bounded-variation rates of Clenshaw–Curtis and
  Gauss–Legendre quadrature.

Not owned:
- Gauss quadrature, Christoffel numbers, zeros and the convergence of Gauss quadrature
  (SpecialFunctionsOrthogonalPolynomialsGeneral);
- Peano kernels, Newton–Cotes rules, the composite trapezoidal, midpoint and Simpson errors, one
  Richardson step, the convergence criterion for signed weights and the strip bound for periodic
  integrands (QuadratureRulesAndPeanoKernels);
- Hermite interpolation and its error (ArithmeticInterpolationDeterminants,
  RungePhenomenonAndLebesgueConstants);
- Chebyshev series and their coefficient bounds (ChebyshevSeriesAndRationalApproximation);
- Euler–Maclaurin at integer endpoints (AsymptoticExpansions).

Boundary in one sentence: this roadmap owns the error formulas and rates of the Gauss-type,
trapezoidal, Romberg and Clenshaw–Curtis rules; the construction of the Gauss rule, the Peano
kernel calculus and the Chebyshev coefficient bounds stay with their owners.

## Exact supplier contracts

### From [SpecialFunctionsOrthogonalPolynomialsGeneral][OPG]

- 2.1–2.3, 5.1, 5.3: the definitions `IsOrthogonalityMeasure`, `pairing`, `monic`, `normSq`,
  `zeros` and `christoffelNumber`, copied verbatim.
- 5.1: zeros real, simple, increasing, and in (a, b) for μ concentrated on [a, b] (1.1, 1.2).
- 5.3: positive Christoffel numbers with sum μ(ℝ), exactness for degree at most 2n − 1, nodes in
  [a, b] (1.1, 1.3, 2.2, 5.3, 5.4).
- 5.5: convergence of Gauss quadrature for continuous f (Layer 2, consumed).
- 6.1: |y − x| dμ(x) is an orthogonality measure for y on one side of the support (1.2).

### From [AsymptoticExpansions][AE]

- 13.1: for integers a < n, m ≥ 1 and f of class C²ᵐ on [a, n], the Euler–Maclaurin formula
  with the integral remainder against B₂ₘ − B₂ₘ({x}) (3.1).

### From [ArithmeticInterpolationDeterminants][AID]

- 1.1: the Hermite jet map is bijective for distinct nodes; the Hermite interpolant exists and is
  unique, in its ordinary-derivative form over ℝ (1.1, 1.3, 1.4).

### From [PolynomialInterpolationAndBestApproximation][PIBA]

- 2.1: the definitions `polyDegLE` and `bestApproxError`, copied verbatim (2.2).

### From [RungePhenomenonAndLebesgueConstants][RPL]

- 1.2: for distinct nodes in [a, b] with multiplicities summing to N, f of class Cᴺ on [a, b] and
  p of degree below N matching the derivatives, f(x) − p(x) = f⁽ᴺ⁾(ξ)/N! · `Π (x − x_i)^{m_i}`
  with ξ ∈ [a, b], applied on subintervals of [a, b] (1.1, 1.3, 1.4).

### From [QuadratureRulesAndPeanoKernels][QRPK]

- 1.1–1.2: the Peano kernel representation of the error and its mean value form for a kernel of
  constant sign, ξ ∈ [a, b] (4.2).
- 2.1: the mean value form of the composite trapezoidal error, ξ ∈ [a, b] (the case m = 0 of 3.1,
  compared); 2.4: one Richardson step, T₂ₙ = (Tₙ + Mₙ)/2 and (4T₂ₙ − Tₙ)/3 = Sₙ (the
  column k = 1 of 4.2, compared).
- 4.1: convergence for rules with signed weights and distinct nodes (Layer 2, cited).
- 5.1: the bound |B₂ₘ|/(2m)! h²ᵐ ∫ |f⁽²ᵐ⁾| under vanishing odd-derivative differences
  (3.2, compared).

### From ChebyshevSeriesAndRationalApproximation

- 3.2: a Lipschitz f on [−1, 1] has Σ|aₖ| < ∞ and its Chebyshev series converges to it
  uniformly (5.3, 5.4).
- 3.3: aliasing of Tₖ on the Chebyshev points (5.3, 5.4).
- 3.4: |aₖ| ≤ 2V/(πk(k − 1)⋯(k − ν)) under the hypotheses of 5.4.
- 5.1: the definition `bernsteinEllipse`, copied verbatim (5.3).
- 5.2: |a₀| ≤ M and |aₖ| ≤ 2Mρ⁻ᵏ on E_ρ (5.3).

### From Mathlib

- `trapezoidal_integral`, `trapezoidal_error_le_of_c2`, `bernoulli`,
  `exists_eq_const_mul_setIntegral_of_nonneg`, `Lagrange.basis`, `Polynomial.Chebyshev.T`,
  `Polynomial.Chebyshev.node`, `Polynomial.Chebyshev.integral_eq_sumZeroes`,
  `AbsolutelyContinuousOnInterval`, `eVariationOn`, `Set.IccExtend`.

## Beyond this roadmap (a roadmap for a roadmap; do not implement)

No Tau Ceti roadmap owns these topics; each is material for a further roadmap built on this one.

- Clenshaw–Curtis at the Gauss rate for all n beyond a threshold depending on ν [Trefethen 2008,
  Theorem 5.1, (5.1), with its proof in §5]; [Trefethen, Theorem 19.5], which quotes it without
  proof and, in the manuscript of 2018, in terms of the false form of (19.10) discussed in 5.4.
- Gauss–Kronrod and Gauss–Turán rules, Stieltjes polynomials and their positivity.
- Euler–Maclaurin and Romberg for endpoint singularities (Navot, Lyness), and the
  double-exponential and tanh–sinh transformations.
- Sharp constants: 144/35 in place of 64/15 in 5.3 [Trefethen, remark after Theorem 19.3], and
  the Peano-kernel constants of the Gauss rule (Brass–Petras, Chapter 6).

## Prior formalization

[lean-NASC](https://github.com/bjbraams/lean-NASC) at commit 609a366 (Apache-2.0), by the author
of this roadmap, proves without `sorry` in `NASC/Quadrature.lean`:

- §1.1 for n ≥ 1, as NASC.exists_gauss_remainder: the error of an n-point Gauss rule of a measure
  with finite moments and infinite support concentrated on [a, b] is f⁽²ⁿ⁾(ξ)/(2n)! · ∫ πₙ² dμ
  with ξ ∈ (a, b), for f of class C²ⁿ on [a, b] (the Gauss rule and the monic orthogonal
  polynomials enter as hypotheses, not as the definitions of OP General);
- §3.1, as NASC.exists_compositeTrapezoid_eulerMaclaurin, with the trapezoidal sum written out.

The names of 1.1 and 3.1 follow these.

## References

- [Gautschi OP] W. Gautschi, *Orthogonal Polynomials: Computation and Approximation*, Oxford
  University Press, 2004, §1.4.
- [Gautschi NA] W. Gautschi, *Numerical Analysis*, 2nd ed., Birkhäuser, 2012, §§3.2.2–3.2.3,
  3.2.7.
- [Stoer–Bulirsch] J. Stoer, R. Bulirsch, *Introduction to Numerical Analysis*, 3rd ed., Texts in
  Applied Mathematics 12, Springer, 2002, §§3.3–3.4.
- [Brass–Petras] H. Brass, K. Petras, *Quadrature Theory*, Mathematical Surveys and Monographs
  178, American Mathematical Society, 2011, Chapters 5 and 7.
- [Kress] R. Kress, *Linear Integral Equations*, 3rd ed., Applied Mathematical Sciences 82,
  Springer, 2014, §12.1.
- [Trefethen] L. N. Trefethen, *Approximation Theory and Approximation Practice*, SIAM (1st ed.
  2013, extended ed. 2019), Chapter 19. Cited by chapter, theorem and equation number, which the
  editions share; their paginations differ, so no page numbers are given. The statement of
  (19.10) discussed in 5.4 is that of the author's manuscript of 2018.
- [Trefethen 2008] L. N. Trefethen, *Is Gauss quadrature better than Clenshaw–Curtis?*, SIAM
  Review 50 (2008), 67–87, §§4–5. Cited by theorem and equation number from the author's version
  in the Oxford University Research Archive, whose pagination differs from the journal's.

[OPG]: ../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md
[AE]: ../AsymptoticExpansions/README.md
[AID]: ../ArithmeticInterpolationDeterminants/README.md
[PIBA]: ../PolynomialInterpolationAndBestApproximation/README.md
[QRPK]: ../QuadratureRulesAndPeanoKernels/README.md
[RPL]: ../RungePhenomenonAndLebesgueConstants/README.md
