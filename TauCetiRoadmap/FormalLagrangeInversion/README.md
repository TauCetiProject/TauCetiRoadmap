# Roadmap: formal Lagrange inversion

**Summary.** For a power series `φ` over a commutative ring there is exactly one power series `f`
with `f(0) = 0` and `f = X φ(f)`, whatever `φ` is, and its coefficients are given by the Lagrange
inversion formula: for every power series `H` and every `n ≥ 1`,
`n [Xⁿ] H(f) = [Xⁿ⁻¹] H′ φⁿ`, with the natural multiple `n` on the left so that no division
occurs. This roadmap builds the solution operator `φ ↦ f` with its basic API, proves the formula
over every commutative ring together with its second form `[Xⁿ] H(f)/(1 − X φ′(f)) = [Xⁿ] H φⁿ`,
and extends it to Laurent series `H` and to all integers `n` when `φ(0)` is a unit. In residue
form (Lagrange–Bürmann): if `g(0) = 0` and `[X¹] g` is a unit, the compositional inverse `ḡ` of
`g` satisfies `n [Xⁿ] H(ḡ) = [X⁻¹] H′ g⁻ⁿ` for every Laurent series `H` and every integer `n`.
In finitely many variables the system `fᵢ = xᵢ φᵢ(f)` has exactly one solution with zero
constant terms, for arbitrary `φᵢ`, and if every `φᵢ(0)` is a unit, Good's formula
`[xⁿ] H(f) = [xⁿ] H φⁿ det(δᵢⱼ − (xⱼ/φᵢ) ∂φᵢ/∂xⱼ)` holds.

Around this core the roadmap supplies the formal calculus the formula needs and that its users
need: over a `ℚ`-algebra, the powers `f^a = exp(a log f)` of series with constant coefficient `1`
for every exponent `a` of the ring, with the exponent laws, the binomial coefficients
`a(a − 1)⋯(a − n + 1)/n!` of `(1 + X)^a`, and unique `m`-th roots; formal differential equations,
where `Dy = a y`, `y(0) = c` has the unique solution `c exp(∫ a)`, and `Dy = F(x, y)` has a unique
solution with `y(0) = 0` for every `F ∈ A⟦x, y⟧`; the formal inverse function theorem in several
variables (a substitution has a two-sided compositional inverse if and only if its Jacobian matrix
at `0` is invertible, over any commutative ring); and the formal implicit function theorem
(`a(0, 0) = 0` and `∂_y a(0, 0)` a unit give a unique `f ∈ X R⟦X⟧` with `a(X, f) = 0`).

On the combinatorial side it proves Raney's cycle lemma (a list of integers with sum `1` has
exactly one cyclic shift with all partial sums positive), the expansion of `[Xⁿ] fᵏ` as a sum
over plane forests of `k` trees with `n` vertices of the weights `∏ φ_{deg⁺ v}`, and the weighted
cycle lemma that turns it into `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ`. The applications are the Fuss–Catalan
series `C_s = 1 + X C_sˢ` for every `s ≥ 0`, with `n [Xⁿ] C_s^r = r C(sn + r − 1, n − 1)` for
every exponent `r` of a `ℚ`-algebra that is a binomial ring; the tree function `T = X e^T` with
`n [Xⁿ] Tᵏ = k nⁿ⁻ᵏ/(n − k)!` for `k ≤ n`; the count `n · #forests = k nⁿ⁻ᵏ` of the forests
on `n` labelled vertices rooted at a given set of `k` vertices; and its weighted form. If `V` is a
set of `n` vertices, `R ⊆ V` has `k < n` elements, and each vertex `v` of a forest with root set
`R` carries the factor `x_v` once for each of its children, then the forests with root set `R` have
total weight `(∑_{v ∈ R} x_v)(∑_{v ∈ V} x_v)ⁿ⁻ᵏ⁻¹`. Its coefficients give, for `k ≥ 1` and numbers
`δ_v` with sum `n − k`, the number `C(n − 1, k − 1) (n − k)!/∏ δ_v!` of rooted forests with `k`
roots in which every `v` has `δ_v` children, and the generating functions `Tᵏ` and `e^T` are those
of the rooted forests with `k` roots (up to the factor `k!`) and of all rooted forests.

The roadmap rests on Mathlib's power series, substitution, compositional inverse, exponential and
binomial series, on Tau Ceti's formal logarithm, and on the Laurent substitution and residue
calculus of [FormalLaurentPuiseux], which give the residue form of the formula over a field. It
takes plane trees, their Łukasiewicz codes and the count of forests by type from
[BienaymeGaltonWatsonTrees], for the tree expansions and the weighted cycle lemma; rooted
forests with their determinant formula from [LaplacianSpectraAndSpanningTrees], for the forest
count; and the directed matrix-tree theorem from [DirectedMatrixTreeAndBEST], for its weighted
form. Its solution operator, power formula, tree function and formal powers are used by the
roadmaps BellPolynomialsAndRiordanArrays, FiniteOperatorCalculus and EulerAndNorlundPolynomials
(see *Downstream consumers*).

Layer 1 builds powers and roots; Layer 2 formal differential equations; Layer 3 the Jacobian at
the origin and the inverse and implicit function theorems; Layer 4 the solution operator and
Lagrange inversion in its first, second, Laurent and residue forms; Layer 5 Raney's cycle lemma
and the plane-tree expansions; Layer 6 the multivariate solution and Good's formula; and Layer 7
the Fuss–Catalan series, the tree function, and the enumeration of rooted forests by roots and by
numbers of children.

## Conventions

- **Series.** `R⟦X⟧`, `MvPowerSeries σ R` and `R⸨X⸩` are Mathlib's power series, multivariate
  power series and Laurent series. `[Xⁿ] f` is `coeff n f`, `f(0)` is `constantCoeff f`, and
  `D = d⁄dX` is Mathlib's derivative. `H(f)` is `H.subst f`, Mathlib's substitution, used only for
  series `f` of zero constant coefficient (`PowerSeries.HasSubst`); in several variables `H(f)` is
  `MvPowerSeries.subst`, and `x`, `y` are the variables `0`, `1` of `Fin 2`.
- **Coefficient rings.** `R` is a commutative ring, `A` a commutative `ℚ`-algebra (where `exp`,
  `log` and division by integers occur), `K` a field. Each identity is stated over the most general
  ring its route allows; quotients `1/n` become natural-number multiples `n • _` or `(n : R) * _`,
  so that the identities hold over every commutative ring.
- **Logarithm.** `logOf f = log(1 + X)` evaluated at `f − 1` is Mathlib's `PowerSeries.logOf`;
  Tau Ceti proves that it is an injective homomorphism from series with constant coefficient `1`
  to series with constant coefficient `0`, with inverse `g ↦ exp(g)`.
- **Junk values.** `powOf f a` is defined for every `f`; for `f(0) ≠ 1` its value is unspecified,
  and no theorem uses that case except `powOf_zero`, which holds for every `f`.
  `∫ a` has coefficient `[Xⁿ⁻¹] a / n`, with `0⁻¹ = 0` at `n = 0`. Laurent substitution
  `substOfIsUnit` takes a proof that `f` is a unit of `R⸨X⸩` and is meant for `f(0) = 0`.
  `Ring.inverse` in `lagrangeGoodMatrix` is `0` on non-units, and Good's formula assumes unit
  constant coefficients. `fussCatalan s n` is a natural-number quotient, exact by 7.1.
- **Plane trees.** `PlaneTree`, `PlaneForest`, `PlaneTree.degrees`, `PlaneForest.degrees`,
  `PlaneTree.size`, `PlaneForest.size`, `lukasiewiczPath` and `IsForestCode` are the definitions
  of [BienaymeGaltonWatsonTrees] 1.1 and 2.1, and `rootedForests` that of
  [LaplacianSpectraAndSpanningTrees] 2.1; `Suggested.lean` carries verbatim copies, so the
  theorems of those roadmaps apply here as stated.
- **Rooted forests.** In 7.4–7.6 a rooted forest on a finite type `V` is a parent function
  `p : V → Option V`: `p v = none` says that `v` is a root, `p v = some u` that `u` is the parent
  of `v`, and following parents from any vertex reaches a root. `#children_p(v)` is the number of
  `u` with `p u = some v`; it is not the degree of `v` in the underlying graph. The *type* of `p`
  is the multiset of the numbers of children of all vertices. A vertex set may be empty, and the
  empty type carries exactly one rooted forest, with no roots.
- **Proved API.** Thirteen statements of `Suggested.lean` are short compositions of supplier
  lemmas and are proved there; they are API of the owned definitions and sanity checks of them,
  not targets: `constantCoeff_powOf`, `logOf_powOf`, `powOf_zero`, `powOf_one` (1.1);
  `jacobianAtZero_X` (3.1); `constantCoeff_lagrangeSolution`, `coeff_one_lagrangeSolution`,
  `lagrangeSolution_C` (4.1); `substInvOfIsUnit_ne_zero` (4.2);
  `LaurentSeries.isUnit_coe_of_isUnit_coeff_one`, `isUnit_coe_lagrangeSolution` (4.5);
  `isUnit_coe_substInvOfIsUnit` (4.6); and `MvPowerSeries.constantCoeff_lagrangeSolution` (6.1).
  The other Lean-named statements are the targets.

## Layer 1: powers and roots

### 1.1 Formal powers

*Needs:* Mathlib `PowerSeries.exp`, `PowerSeries.logOf`, `PowerSeries.subst`,
`PowerSeries.subst_comp_subst_apply`, `PowerSeries.derivative_subst`, `PowerSeries.derivative_exp`,
`PowerSeries.derivative_log_mul_one_add_X`; Tau Ceti's logarithm (`PowerSeries.logOf_mul`,
`PowerSeries.logOf_inj`, `PowerSeries.subst_exp_logOf`, `PowerSeries.logOf_subst_exp`).

**Definition** (`powOf`): `powOf f a = exp(a • logOf f)` for `f : A⟦X⟧` and `a : A` (Sambale,
Definition 3.14, p. 16, for `f = 1 + α`; Goulden–Jackson, 1.1.6, pp. 4–6, where `(1 + x)^y` is
defined as the binomial series).

- **Normalization** (`constantCoeff_powOf`, `logOf_powOf`, `eq_powOf_iff`): for `f(0) = 1`,
  `powOf f a` has constant coefficient `1` and logarithm `a • logOf f`, and it is the only series
  with constant coefficient `1` and this logarithm.
- **Exponent laws** (`powOf_zero`, `powOf_one`, `powOf_natCast`, `powOf_add`,
  `powOf_neg_mul_powOf`, `powOf_mul`): for `f(0) = 1`, `f⁰ = 1`, `f¹ = f`, `f^(n : A)` is the
  monoid power `fⁿ`, `f^(a + b) = f^a f^b`, `f^(−a)` is the inverse of `f^a`, and
  `f^(ab) = (f^a)^b` (Sambale, Definition 3.14, p. 16; Goulden–Jackson, 1.1.6, pp. 4–6).
  `powOf_zero` holds for every `f`. `constantCoeff_powOf`, `logOf_powOf`, `powOf_one` and
  `powOf_zero` are each one supplier lemma (see the route) and are proved in `Suggested.lean`;
  they are named as API of the owned `powOf`, used by later statements.
- **Products, derivatives and substitution** (`mul_powOf`, `derivative_powOf`, `subst_powOf`):
  for `f(0) = g(0) = 1`, `(fg)^a = f^a g^a`; `f D(f^a) = a f^a Df`; and if `g(0) = 0`,
  `(f^a)(g) = (f(g))^a`.

*Proof route.* All laws come from the logarithm. Put `u = exp(g)`, `v = exp(h)` for
`g(0) = h(0) = 0`; `logOf (uv) = g + h` by `PowerSeries.logOf_mul` and
`PowerSeries.logOf_subst_exp`, so `exp(g + h) = uv` by `PowerSeries.subst_exp_logOf`. This gives
`powOf_add`; `logOf_powOf` is `PowerSeries.logOf_subst_exp`; `powOf_one` is
`PowerSeries.subst_exp_logOf`; `eq_powOf_iff`, `powOf_mul` and `mul_powOf` follow by
`PowerSeries.logOf_inj` and `PowerSeries.logOf_mul`; `powOf_natCast` by induction from
`powOf_add`. For `derivative_powOf`, differentiate `exp(a logOf f)` by
`PowerSeries.derivative_subst` and `PowerSeries.derivative_exp`, and use `f D(logOf f) = Df`,
which is `PowerSeries.derivative_log_mul_one_add_X` substituted at `f − 1`. For `subst_powOf`,
substitution commutes with `exp`, `log` and scalar multiplication by
`PowerSeries.subst_comp_subst_apply`.

**Checks.**
- `(1 + X)^(1/2)` over `ℚ` has coefficients `1, 1/2, −1/8, 1/16, −5/128, 7/256`.
- The square of `(1 + X)^(1/2)` is `1 + X`.
- `powOf (1 + X) (−1)` has coefficients `1, −1, 1, −1, …`, the inverse of `1 + X`.
- `powOf f 0 = 1` for every `f`, including `f(0) ≠ 1`.
- Negative control: `−(1 + X)^(1/2)` also squares to `1 + X`, with constant coefficient `−1`; the
  normalization `f(0) = 1` is what makes the power unique.

### 1.2 The binomial series

*Needs:* 1.1; Mathlib `PowerSeries.binomialSeries`, `PowerSeries.binomialSeries_coeff`,
`descPochhammer`, `PowerSeries.derivative.ext`.

- **Newton's binomial series** (`coeff_powOf_one_add_X`): over a `ℚ`-algebra,
  `[Xⁿ] (1 + X)^a = a(a − 1)⋯(a − n + 1)/n!`, written with `descPochhammer` (Sambale, Theorem 4.1,
  p. 17; Goulden–Jackson, 1.1.6, p. 5).
- **Binomial rings** (`powOf_one_add_X_eq_binomialSeries`, `powOf_eq_subst_binomialSeries`): if
  `A` is moreover a binomial ring, `(1 + X)^a` is Mathlib's `PowerSeries.binomialSeries`, and
  `f^a` is the binomial series evaluated at `f − 1`.

*Proof route.* Both `(1 + X)^a` and the series `B` with the stated coefficients have constant
coefficient `1` and satisfy `(1 + X) Dy = a y`: the first by `derivative_powOf`, the second by the
recurrence `(n + 1) c_{n+1} + n c_n = a c_n`. The quotient `y = (1 + X)^a B⁻¹` has `Dy = 0` and
`y(0) = 1`, so `y = 1` by `PowerSeries.derivative.ext`. Over a binomial ring the coefficient is
`Ring.choose a n` (`PowerSeries.binomialSeries_coeff`), which equals the descending Pochhammer
quotient; `powOf_eq_subst_binomialSeries` follows by `subst_powOf` with `g = f − 1`.

**Checks.**
- At `a = 1/2`, `n = 3`: `(1/2)(−1/2)(−3/2)/3! = 1/16`, the coefficient of 1.1.
- Negative control: the rising factorial `a(a + 1)(a + 2)/3!` gives `5/16` at `a = 1/2`.
- At `a = 0` the series is `1`; at `a = −1` it is `∑ (−1)ⁿ Xⁿ`.

### 1.3 Roots

*Needs:* 1.1; Tau Ceti `PowerSeries.logOf_mul`, `PowerSeries.logOf_inj`.

- **Unique roots** (`existsUnique_pow_eq`): for `f(0) = 1` and `m ≥ 1` there is exactly one `g`
  with `g(0) = 1` and `gᵐ = f` (Sambale, Definition 3.14, p. 16; Goulden–Jackson, 1.1.9, p. 9,
  over a ring without zero divisors; over every `ℚ`-algebra by the route below).

Corollary in prose: the root is `powOf f (1/m)`, one step from `powOf_mul`, `powOf_natCast` and
`powOf_one`.

*Proof route.* Existence: `powOf f (1/m)` by the corollary. Uniqueness: `gᵐ = f` gives
`m • logOf g = logOf f` by `PowerSeries.logOf_mul`, so `logOf g = (1/m) • logOf f`, and
`PowerSeries.logOf_inj` gives `g = powOf f (1/m)`. Tau Ceti's
`PowerSeries.exists_pow_eq_of_constantCoeff_eq_pow` gives existence over fields with `m ≠ 0`
only.

**Checks.**
- `m = 2`, `f = 1 + X`: the root is `(1 + X)^(1/2)` of 1.1.
- `m = 1`: the root is `f`.
- Negative control: without `g(0) = 1`, `g = −(1 + X)^(1/2)` is a second square root.

### Dependencies

Mathlib's exponential, logarithm, substitution and binomial series; Tau Ceti's logarithm.

## Layer 2: formal differential equations

### 2.1 The antiderivative

*Needs:* Mathlib `PowerSeries.derivative`, `PowerSeries.derivative.ext`; Tau Ceti
`MvPowerSeries.primitive`, `MvPowerSeries.pderiv_primitive`, `MvPowerSeries.coeff_primitive_pderiv`,
`MvPowerSeries.eq_primitive_iff`.

The antiderivative `∫ a` of `a ∈ A⟦X⟧` is Tau Ceti's termwise primitive `MvPowerSeries.primitive`
in the one variable of `A⟦X⟧ = MvPowerSeries Unit A`, just as Mathlib's `PowerSeries.derivative`
is `MvPowerSeries.pderiv` in that variable: `[Xⁿ] ∫ a = [Xⁿ⁻¹] a / n` for `n ≥ 1`, and
`[X⁰] ∫ a = 0`.

Targets in prose, the one-variable forms of Tau Ceti's lemmas, each one step from the lemma
named: `D(∫ a) = a` (`MvPowerSeries.pderiv_primitive`); `∫ (D f) = f − f(0)`
(`MvPowerSeries.coeff_primitive_pderiv`); `g = ∫ a` if and only if `Dg = a` and `g(0) = 0`
(`MvPowerSeries.eq_primitive_iff`); and `Df = 0` if and only if `f` is constant
(`PowerSeries.derivative.ext`).

**Checks.**
- `∫ (1 + X + X² + ⋯) = X + X²/2 + X³/3 + ⋯ = −log(1 − X)`.
- `∫ 1 = X`.
- Negative control: `∫ (D (1 + X)) = X`, not `1 + X`.

### 2.2 The linear equation

*Needs:* 1.1, 2.1; Mathlib `PowerSeries.derivative_subst`, `PowerSeries.derivative_exp`.

- **Linear equation** (`derivative_eq_mul_iff`): `Dy = a y` and `y(0) = c` if and only if
  `y = c exp(∫ a)` (Stanley EC1, Example 1.1.11, p. 9, for `c = 1`; Goulden–Jackson,
  1.1.5(3), p. 4, for the uniqueness from derivative and constant coefficient).

*Proof route.* `c exp(∫ a)` solves the equation by the chain rule
(`PowerSeries.derivative_subst`, `PowerSeries.derivative_exp`). For any solution `z`,
`z exp(−∫ a)` has derivative `0` and constant coefficient `c`, and `exp(g) exp(−g) = 1` by
the exponential law of 1.1.

**Checks.**
- `a = 2`, `c = 3`: `y = 3 e^(2X)`, coefficients `3, 6, 6, 4, 2`.
- `a = 1/(1 − X)`, `c = 1`: `y = 1/(1 − X)`.
- Negative control: `c = 0` gives `y = 0` for every `a`; the solution is not `exp(∫ a)`.

### 2.3 Nonlinear equations

*Needs:* 2.1; Mathlib `MvPowerSeries.subst`, `PowerSeries.coeff_subst_finite'`,
`Polynomial.eval`.

- **Equations `Dy = F(x, y)`** (`existsUnique_derivative_eq_subst`): for every
  `F ∈ A⟦x, y⟧` there is exactly one `y` with `y(0) = 0` and `Dy = F(X, y)`.
- **Polynomial right sides** (`existsUnique_derivative_eq_eval`): if `F` is a polynomial in `y`
  with coefficients in `A⟦X⟧`, then for every `c ∈ A` there is exactly one `y` with `y(0) = c`
  and `Dy = F(y)` (Lando, Theorem 5.10, p. 82).

*Proof route.* The coefficient `[Xⁿ] F(X, y)` depends only on `[X⁰] y, …, [Xⁿ] y`, because
`y(0) = 0` makes every monomial `x^i y^j` with `i + j > n` vanish below degree `n + 1`
(`PowerSeries.coeff_subst_finite'`). The recursion `(n + 1) [Xⁿ⁺¹] y = [Xⁿ] F(X, y)` therefore
defines `y` coefficient by coefficient, and two solutions agree degree by degree, by induction.
For polynomial `F` the same induction works at any initial value, since `F(y)` is a finite sum of
products and `[Xⁿ] yʲ` depends only on `[X⁰] y, …, [Xⁿ] y` for every `y`.

**Checks.**
- Riccati: `Dy = 1 + y²`, `y(0) = 0` gives
  `tan X = X + X³/3 + 2X⁵/15 + 17X⁷/315 + 62X⁹/2835`.
- `Dy = y²`, `y(0) = 1` gives `1/(1 − X)`.
- `Dy = y²`, `y(0) = 0` gives `0`.
- Negative control: the series form needs `y(0) = 0`: for `F = ∑ yʲ` and `y(0) = 1` the
  constant coefficient of `F(X, y)` would be `∑ 1`, which does not converge.

### Dependencies

Layer 1 (2.2); Mathlib's derivative, substitution and polynomial evaluation; Tau Ceti's termwise
primitive.

## Layer 3: several variables

### 3.1 The Jacobian at the origin

*Needs:* Mathlib `MvPowerSeries.subst`, `MvPowerSeries.coeff`, `MvPowerSeries.coeff_subst`.

**Definition** (`jacobianAtZero`): the matrix `(∂gᵢ/∂xⱼ)(0) = [xⱼ] gᵢ` of a family `g`.

- **Chain rule at `0`** (`jacobianAtZero_X`, `jacobianAtZero_subst`): the Jacobian of the
  variables is `1`, and for `h` with zero constant coefficients and finitely many variables,
  `J(g(h))(0) = J(g)(0) J(h)(0)`.

*Proof route.* The linear coefficient of `gᵢ(h)` collects the products of linear coefficients,
since `h` has zero constant coefficients (`MvPowerSeries.coeff_subst` over the finite support of
the linear part).

**Checks.**
- `g = (2x₁ + x₂ + x₁x₂, x₁ − x₂ + x₁²)` has `J(g)(0) = [[2, 1], [1, −1]]`, determinant `−3`.
- With `h = (x₁ + x₂², x₂ − x₁x₂)`, `J(g(h))(0) = J(g)(0) J(h)(0)` up to degree 6.
- Negative control: `(x₁², x₂)` has the singular Jacobian `[[0, 0], [0, 1]]`.

### 3.2 The inverse function theorem

*Needs:* 3.1; Mathlib `MvPowerSeries.subst`, `MvPowerSeries.isUnit_iff_constantCoeff`.

- **Formal inverse function theorem** (`existsUnique_subst_inverse_iff`): over a commutative ring,
  `m` series `g` with zero constant coefficients in `m` variables have a two-sided compositional
  inverse `h` with zero constant coefficients, which is then unique, if and only if `J(g)(0)` is
  invertible (Sambale, Theorem 9.7, p. 60, over a field).

*Proof route.* If `h` is a two-sided inverse, `J(g)(0) J(h)(0) = 1` by 3.1. Conversely, with
`L = J(g)(0)` invertible, define `h` degree by degree from `h = L⁻¹(X − N(h))`, where `N = g − L x`
has no linear part, so that the degree-`d` part of `N(h)` depends only on the parts of `h` of
degree `< d`. This gives `g(h) = X`; the same construction gives `k` with `h(k) = X`, and
`g = g(h(k)) = k` by associativity of substitution, so `h` is two-sided. Uniqueness: two two-sided
inverses `h, h′` satisfy `h = h(g(h′)) = h′`.

**Checks.**
- `g = (2x₁ + x₂ + x₁x₂, x₁ − x₂ + x₁²)` over `ℚ` has a two-sided inverse, verified to degree 6.
- Negative control: over `ℤ`, `det J(g)(0) = −3` is not a unit, and the inverse over `ℚ` has the
  coefficient `1/3` at `x₁` in its first component.
- `(x₁², x₂)` has no inverse: the first component of `(x₁², x₂)(h)` has no linear term.

### 3.3 The implicit function theorem

*Needs:* 3.1; Mathlib `MvPowerSeries.subst`.

- **Formal implicit function theorem** (`existsUnique_subst_eq_zero`): over a commutative ring, if
  `a ∈ R⟦x, y⟧` has `a(0, 0) = 0` and `∂_y a(0, 0)` is a unit, there is exactly one `f` with
  `f(0) = 0` and `a(X, f) = 0` (Kauers–Paule, Theorem 2.9, p. 33, over a field).

*Proof route.* With `u = ∂_y a(0, 0)`, write `a = u y + b x + N(x, y)` with `N` of order `≥ 2`.
The equation is `f = −u⁻¹(b X + N(X, f))`, whose degree-`d` part depends only on the parts of `f`
of degree `< d`; define `f` by this recursion, and uniqueness is the same induction. The
simple-root form of Hensel's lemma over `K⟦X⟧`, for monic polynomials in `y`, is
[FormalLaurentPuiseux] 5.2.

**Checks.**
- `a = y − x − y²`: `f = x + x² + 2x³ + 5x⁴ + 14x⁵ + ⋯`, Catalan numbers `C_{n−1}`.
- Negative control: `a = y² − x` has `∂_y a(0, 0) = 0`, and no `f` with `f(0) = 0` has `f² = X`,
  since `f²` has order at least `2`, so that `[X¹] f² = 0`.
- `a = y − c x` gives `f = c X` for every `c`.

### Dependencies

None inside the roadmap except 3.1; Mathlib's multivariate substitution.

## Layer 4: the equation `f = X φ(f)` and Lagrange inversion

### 4.1 The solution operator

*Needs:* Mathlib `PowerSeries.subst`, `PowerSeries.coeff_subst_finite'`, `PowerSeries.map`,
`PowerSeries.substInvOfIsUnit`, `PowerSeries.eq_substInvOfIsUnit_of_subst_eq_X`.

**Definition** (`lagrangeSolution`): the coefficient of `Xⁿ` in `lagrangeSolution φ` is that of the
`(n + 1)`-st iterate of `f ↦ X φ(f)` from `0`.

- **Existence and uniqueness** (`constantCoeff_lagrangeSolution`, `lagrangeSolution_eq`,
  `eq_lagrangeSolution`): for every `φ`, `f = lagrangeSolution φ` has `f(0) = 0` and
  `f = X φ(f)`, and every `g` with `g(0) = 0` and `g = X φ(g)` equals `f` (Goulden–Jackson,
  Theorem 1.2.4, p. 17, for `φ(0)` invertible over a `ℚ`-algebra; Gessel, Theorem 2.1.1,
  p. 214, over an integral domain containing `ℚ`; for every `φ` over a commutative ring by the
  route below).
- **Basic API** (`coeff_one_lagrangeSolution`, `lagrangeSolution_C`, `map_lagrangeSolution`):
  `[X¹] f = φ(0)`; a constant `φ = c` gives `f = c X`; and the solution commutes with every ring
  homomorphism of coefficients.
- **Reversion** (`lagrangeSolution_eq_substInvOfIsUnit`): if `φ ψ = 1`, then `f` is the
  compositional inverse `PowerSeries.substInvOfIsUnit (X ψ)` of `X/φ`.

*Proof route.* The iterates agree below degree `n + 1` from the `n`-th on, because `f ↦ X φ(f)`
raises the order of differences by one (`PowerSeries.coeff_subst_finite'`); so `f` agrees with the
`(n + 1)`-st iterate below degree `n + 1`, which gives the equation, and two solutions agree in
every degree by the same contraction. Naturality: `PowerSeries.map` commutes with substitution and
iteration. Reversion: `f ψ(f) = X φ(f) ψ(f) = X`, so `(X ψ)(f) = X`, and
`PowerSeries.eq_substInvOfIsUnit_of_subst_eq_X` identifies `f`.

**Checks.**
- `φ = (1 + X)²`: `f = X + 2X² + 5X³ + 14X⁴ + ⋯ = C(X) − 1`, with `C` Mathlib's
  `PowerSeries.catalanSeries` mapped to `ℤ`.
- `φ = 2 + X` over `ℤ`, where `φ(0)` is not a unit: `f = 2X/(1 − X)`, all coefficients `2`.
- `φ = X + 3X²` (`φ(0) = 0`): `f = 0`; `φ = 5`: `f = 5X`.
- Negative control: `φ = 1 + X` gives `f = X/(1 − X)`, while the reversion of `X φ = X + X²`
  (instead of `X/φ`) is `X − X² + 2X³ − 5X⁴ + ⋯`.

### 4.2 The residue form over a field

*Needs:* Mathlib `PowerSeries.substInvOfIsUnit`, `PowerSeries.constantCoeff_substInvOfIsUnit`,
`PowerSeries.coeff_one_substInvOfIsUnit`, `PowerSeries.subst_substInvOfIsUnit_left`; Tau Ceti
`TauCeti.LaurentSeries.substAlgHom`, `TauCeti.LaurentSeries.substAlgHom_comp_substAlgHom_apply`,
`TauCeti.LaurentSeries.substAlgHom_X`,
`TauCeti.LaurentSeries.coeff_neg_one_substAlgHom_mul_derivative`,
`LaurentSeries.coeff_neg_one_derivative` ([FormalLaurentPuiseux] 1.3, 3.1).

- **Nonvanishing** (`substInvOfIsUnit_ne_zero`): over a nontrivial commutative ring the
  compositional inverse of a series with unit linear coefficient is nonzero, its linear
  coefficient being a unit.
- **Lagrange–Bürmann over a field** (`zsmul_coeff_substAlgHom_substInvOfIsUnit`): for a field `K`,
  `g ∈ K⟦X⟧` with `g(0) = 0` and `[X¹] g ≠ 0`, compositional inverse `ḡ`, every Laurent series `H`
  and every integer `n`, `n [Xⁿ] H(ḡ) = [X⁻¹] H′ g⁻ⁿ`, where `H(ḡ)` is Tau Ceti's Laurent
  substitution `TauCeti.LaurentSeries.substAlgHom` (Stanley EC2, Theorem 5.4.2, (5.53), p. 39, and
  Corollary 5.4.3, (5.64), p. 43, over a field of characteristic `0`; Gessel, (2.1.7) and
  (2.1.9), p. 215, with the residue proof on pp. 238–239, over an integral domain containing
  `ℚ`; over every field by the route below).

*Proof route.* `[Xⁿ] H(ḡ)` is the residue of `X⁻ⁿ⁻¹ H(ḡ)`. Substituting `g`, of order one,
preserves residues after multiplication by `g′`
(`TauCeti.LaurentSeries.coeff_neg_one_substAlgHom_mul_derivative`), and `H(ḡ)(g) = H`, since
substituting `ḡ` and then `g` is substituting `ḡ(g) = X`
(`TauCeti.LaurentSeries.substAlgHom_comp_substAlgHom_apply`, `TauCeti.LaurentSeries.substAlgHom_X`;
`PowerSeries.subst_substInvOfIsUnit_left`), so
`[Xⁿ] H(ḡ) = [X⁻¹] g⁻ⁿ⁻¹ g′ H`. Since `D(g⁻ⁿ) = −n g⁻ⁿ⁻¹ g′` and residues of derivatives vanish
(`LaurentSeries.coeff_neg_one_derivative`), integration by parts gives
`n [X⁻¹] g⁻ⁿ⁻¹ g′ H = [X⁻¹] g⁻ⁿ H′`. The route uses no hypothesis on the characteristic.

**Checks.**
- `g = X − X²`, `ḡ = X C(X)`, `H = X`, `n = 3`: `3 [X³] ḡ = 6 = [X⁻¹] X⁻³(1 − X)⁻³`.
- `g = X − X²` over `ℚ`, `H = X⁻² + 3X⁻¹ + 1 − X + 5X³`: the formula holds for `n ∈ [−4, 6]`.
- `g = 3X + X²` over `ℚ`, the same `H`: the formula holds for `n ∈ [−3, 5]`.
- At `n = 0` both sides are `0` for every `H`.
- Negative control: without the factor `n` on the left, `n = 0` would claim `[X⁰] H(ḡ) = 0`,
  false for `H = 1`.

### 4.3 The Lagrange inversion formula

*Needs:* 4.1, 4.2; Mathlib `PowerSeries.derivative`, `PowerSeries.subst`, `PowerSeries.map`.

- **Lagrange inversion** (`natCast_mul_coeff_subst_lagrangeSolution`): over a commutative ring,
  for every `φ` and `H` and every `n ≥ 1`, `n [Xⁿ] H(f) = [Xⁿ⁻¹] H′ φⁿ` (Stanley EC2, Corollary
  5.4.3, (5.65), p. 43; Gessel, Theorem 2.1.1, (2.1.1), p. 214; Goulden–Jackson, Theorem 1.2.4(1),
  p. 17; these sources divide by `n` over a field of characteristic `0` or a `ℚ`-algebra,
  Goulden–Jackson for `φ(0)` invertible; over a commutative ring by the route below).

Corollaries in prose, each one step from the headline: over a `ℚ`-algebra,
`[Xⁿ] H(f) = (1/n) [Xⁿ⁻¹] H′ φⁿ` (divide by `n`); for `1 ≤ k ≤ n`,
`n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` (the case `H = Xᵏ`; Stanley EC2, Theorem 5.4.2, (5.55), p. 39); and if
`φ ψ = 1`, the same formulas for the compositional inverse of `X ψ` (by the reversion of 4.1).

*Proof route.* By `map_lagrangeSolution` it suffices to treat the universal case: `φ` and `H`
with indeterminate coefficients over `ℤ[a₀, a₁, …; h₀, h₁, …]` with `a₀` inverted, a domain of
characteristic `0`. Since `[Xⁿ] H(f)` involves only finitely many coefficients, pass to the
fraction field `K`, where `φ(0) = a₀ ≠ 0`. There `f` is the compositional inverse of `g = X/φ`
(4.1), and the residue form 4.2 at `n ≥ 1` gives
`n [Xⁿ] H(f) = [X⁻¹] H′ g⁻ⁿ = [Xⁿ⁻¹] H′ φⁿ`. Both sides are polynomials in the coefficients
over `ℤ` with the inverse of `a₀` not occurring (only `φⁿ` appears on the right), and the
specialization `a_i ↦ [Xⁱ] φ`, `h_i ↦ [Xⁱ] H` maps the identity to `R`.

**Checks.**
- `φ = (1 + X)²`, `H = X`: `n [Xⁿ] f = [Xⁿ⁻¹] (1 + X)^(2n) = C(2n, n − 1)`, so `[X³] f = 5`.
- `φ = 2 + X` over `ℤ`: `[Xⁿ⁻¹] (2 + X)ⁿ = 2n`, so `[Xⁿ] f = 2`.
- `φ = X + 3X²` and `φ = 0`: both sides vanish for every `H` and `n ≥ 1`.
- Powers with the Motzkin kernel `φ = 1 + X + X²`: `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` for
  `1 ≤ k ≤ n ≤ 8`; at `k = 0`, `n ≥ 1` both sides are `0`.

### 4.4 The second form

*Needs:* 4.1, 4.3 (its universal case); Mathlib `PowerSeries.invOfUnit`,
`PowerSeries.derivative_subst`; Tau Ceti
`TauCeti.LaurentSeries.coeff_neg_one_substAlgHom_mul_derivative`.

- **Second form** (`coeff_subst_lagrangeSolution_mul_invOfUnit`): over a commutative ring, for every
  `φ`, `H` and `n ≥ 0`, `[Xⁿ] H(f)/(1 − X φ′(f)) = [Xⁿ] H φⁿ`, the inverse being
  `PowerSeries.invOfUnit` of a series with constant coefficient `1` (Gessel, Theorem 2.1.1,
  (2.1.4), p. 214, over an integral domain containing `ℚ`; Goulden–Jackson, Theorem 1.2.4(2),
  p. 17, for `φ(0)` invertible over a `ℚ`-algebra; over a commutative ring by the route below).

*Proof route.* In the universal fraction field of 4.3, where `f` is the compositional inverse of
`g = X/φ`: since `X = f/φ(f)`, `1 − X φ′(f) = K₀(f)` with `K₀ = (φ − X φ′)/φ`, so the left side is
`[Xⁿ] K(f)` with `K = H φ/(φ − X φ′)`. Its coefficient is the residue of `X⁻ⁿ⁻¹ K(f)`, and the
change of variables `TauCeti.LaurentSeries.coeff_neg_one_substAlgHom_mul_derivative` turns it
into the residue of `g⁻ⁿ⁻¹ K g′`. As `g′ = (φ − X φ′)/φ²`, this is the residue of
`X⁻ⁿ⁻¹ H φⁿ`, that is `[Xⁿ] H φⁿ`. Specialization carries the identity to `R` as in 4.3.

**Checks.**
- `φ = (1 + X)²`, `H = 1`, `n = 2`: both sides are `C(4, 2) = 6`.
- `φ = 2 + X` over `ℤ` and `φ = 0`: the identity holds for `n ≤ 5`.
- Negative control: without the factor `1/(1 − X φ′(f))`, `H = 1`, `n = 2` gives `0`, not `6`.

### 4.5 Laurent series and integer exponents

*Needs:* 4.1, 4.2, 4.3 (its universal case); Mathlib `LaurentSeries`, `HahnSeries.order`,
`HahnSeries.map`, `LaurentSeries.powerSeriesPart`, `LaurentSeries.derivative`,
`PowerSeries.map_subst`; Tau Ceti `TauCeti.LaurentSeries.substAlgHom`.

**Definition** (`LaurentSeries.substOfIsUnit`): for `f` a unit of `R⸨X⸩` and `H = X^(ord H) P`,
`H(f) = f^(ord H) P(f)`.

- **API** (`LaurentSeries.isUnit_coe_of_isUnit_coeff_one`, `LaurentSeries.substOfIsUnit_coe`,
  `LaurentSeries.substOfIsUnit_single`, `LaurentSeries.substOfIsUnit_add`,
  `LaurentSeries.substOfIsUnit_mul`, `LaurentSeries.substOfIsUnit_eq_substAlgHom`,
  `LaurentSeries.map_substOfIsUnit`): a series with `f(0) = 0` and `[X¹] f` a unit is a unit of
  `R⸨X⸩`; for `f(0) = 0` the substitution extends `PowerSeries.subst`, sends `c Xᵏ` to `c fᵏ` for
  every `k ∈ ℤ`, is additive and multiplicative, and over a field it is Tau Ceti's
  `TauCeti.LaurentSeries.substAlgHom`; and for `f(0) = 0`, `[X¹] f` a unit and every ring
  homomorphism `ψ : R →+* S`, it commutes with `ψ` applied coefficientwise (`HahnSeries.map` on
  Laurent series, `PowerSeries.map` on `f`).
- **Laurent Lagrange inversion** (`isUnit_coe_lagrangeSolution`,
  `zsmul_coeff_substOfIsUnit_lagrangeSolution`): if `φ` is a unit, `f` is a unit of `R⸨X⸩`, and
  for every Laurent series `H` and every integer `n`, `n [Xⁿ] H(f) = [Xⁿ⁻¹] H′ φⁿ` (Stanley EC2,
  Corollary 5.4.3, (5.65), p. 43, for `H` a Laurent series; Gessel, Theorem 2.1.1, (2.1.1),
  p. 214).

Corollary in prose: for all `k, n ∈ ℤ`, `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` (the case `H = Xᵏ`; Stanley EC2,
Theorem 5.4.2, (5.55), p. 39).

*Proof route.* Writing `f = X u` with `u` a unit of `R⟦X⟧` makes `f` a unit (`X` is a unit of
`R⸨X⸩`). The API is a computation with `H = X^(ord H) P`: for a product, the order may exceed the
sum of the orders when leading coefficients multiply to `0`, and the excess power of `X` is
absorbed by `f^d = Xᵈ(f)`. Naturality: applying `ψ` coefficientwise sends `X^(ord H) P` to
`X^(ord H) P^ψ`, with `P^ψ` the coefficientwise image of `P`; the order may grow when `ψ` kills
leading coefficients, and the excess is absorbed as for products. The two factors of the definition
then commute with `ψ` by Mathlib's `PowerSeries.map_subst` and because ring homomorphisms preserve
units and their powers. For the formula, use the universal case of 4.3 with `φ(0)` inverted: `φ`
with indeterminate coefficients over `ℤ[a₀, a₀⁻¹, a₁, …]`, a domain, and its fraction field. There
`f` is the compositional inverse of `g = X/φ` (4.1), `g⁻ⁿ = X⁻ⁿ φⁿ`, and the residue form 4.2 over
a field gives `n [Xⁿ] H(f) = [X⁻¹] H′ X⁻ⁿ φⁿ = [Xⁿ⁻¹] H′ φⁿ` for every Laurent `H` and every
`n ∈ ℤ`, with `LaurentSeries.substOfIsUnit_eq_substAlgHom` identifying the substitution of 4.2
there with `substOfIsUnit`; for fixed `n` both sides involve finitely many coefficients of `H` and
`φ`. The embedding of the universal domain in its fraction field and the specialization
`a_i ↦ [Xⁱ] φ` to `R` are ring homomorphisms, and they carry the identity by
`LaurentSeries.map_substOfIsUnit`, `map_lagrangeSolution`, and the coefficientwise commutation of
`HahnSeries.map` with `LaurentSeries.derivative`, with products and with taking a coefficient.

**Checks.**
- `φ = 1 + X`, `f = X/(1 − X)`, `H = X⁻¹`: `H(f) = X⁻¹ − 1`, and at `n = −1` both sides are `−1`.
- For `φ ∈ {1 + X, (1 + X)², 2 + X}` over `ℚ` and `H = X⁻² + 3X⁻¹ + 1 − X + 5X³`, the formula
  holds for all `n ∈ [−4, 6]`.
- For the same three `φ`, the integer powers `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` hold for `k ∈ [−3, 3]`,
  `n ∈ [−3, 5]`.
- At `n = 0` both sides vanish: `[X⁻¹] H′ = 0`.
- `substOfIsUnit` sends `0` to `0` (order `0`, power series part `0`).
- `substOfIsUnit` sends a power series `P` to `P(f)`.
- `f = X/(1 − X)`: `substOfIsUnit` sends `X⁻²` to `f⁻² = X⁻² − 2X⁻¹ + 1`.
- Negative control for `substOfIsUnit`: dropping the factor `f^(ord H)` would send `X⁻¹` to `1`.
- `map_substOfIsUnit` for `ℤ[a] → ℤ`, `a ↦ 2`, `f = X + aX²`, `H = X⁻¹`: the left side maps
  `X⁻¹ − a + a²X − ⋯` to `X⁻¹ − 2 + 4X − ⋯`, which is `(X + 2X²)⁻¹`.
- `map_substOfIsUnit` for `ℤ → ZMod 2`, `f = X/(1 − X)`, `H = X⁻¹`: `X⁻¹ − 1` maps to `X⁻¹ + 1`,
  which is `X⁻¹` substituted into `X/(1 − X)` over `ZMod 2`.
- Negative control for the order step of the route (`ψ : ℤ → ZMod 2`, `f = X/(1 − X)`,
  `H = 2X⁻¹ + 1`): `H` maps to `1`, of order `0`, not `ord H = −1`, so the order does not commute
  with `ψ`.
- `map_substOfIsUnit` in that case: `H(f) = 2X⁻¹ − 1` maps to `1`, and `1` substituted into
  `X/(1 − X)` over `ZMod 2` is `1`.

### 4.6 The residue form over a commutative ring

*Needs:* 4.2, 4.5 (`LaurentSeries.isUnit_coe_of_isUnit_coeff_one`,
`LaurentSeries.substOfIsUnit_eq_substAlgHom`, `LaurentSeries.map_substOfIsUnit`); Mathlib
`PowerSeries.substInvOfIsUnit`, `PowerSeries.constantCoeff_substInvOfIsUnit`,
`PowerSeries.coeff_one_substInvOfIsUnit`, `PowerSeries.map`; Tau Ceti
`PowerSeries.map_substInvOfIsUnit`.

- **Lagrange–Bürmann** (`isUnit_coe_substInvOfIsUnit`,
  `zsmul_coeff_substOfIsUnit_substInvOfIsUnit`): over a commutative ring, the compositional
  inverse `ḡ` of a series `g` with `[X¹] g` a unit is a unit of `R⸨X⸩`; and if moreover
  `g(0) = 0`, then for every Laurent series `H` and every integer `n`,
  `n [Xⁿ] H(ḡ) = [X⁻¹] H′ g⁻ⁿ` (Stanley EC2, Theorem 5.4.2, (5.53), p. 39, and Corollary 5.4.3,
  (5.64), p. 43, over a field of characteristic `0`; Gessel, (2.1.7) and (2.1.9), p. 215, over
  an integral domain containing `ℚ`; over a commutative ring by the route below).

*Proof route.* `ḡ` has constant coefficient `0` and unit linear coefficient
(`PowerSeries.constantCoeff_substInvOfIsUnit`, `PowerSeries.coeff_one_substInvOfIsUnit`), so it is a
unit by `LaurentSeries.isUnit_coe_of_isUnit_coeff_one`. For the formula, take the universal case
`g = X(b₁ + b₂X + ⋯)` over `ℤ[b₁, b₁⁻¹, b₂, …]` with `H` of indeterminate coefficients; this domain
embeds in its fraction field, where 4.2 holds and `LaurentSeries.substOfIsUnit_eq_substAlgHom`
identifies the two substitutions. For fixed `n` both sides involve finitely many coefficients. The
embedding and the specialization `b_i ↦ [Xⁱ] g` are ring homomorphisms; the compositional inverse
commutes with them by Tau Ceti's `PowerSeries.map_substInvOfIsUnit` (for `g(0) = 0`), the Laurent
substitution by `LaurentSeries.map_substOfIsUnit`, and `g⁻ⁿ` because ring homomorphisms preserve
inverses of units; so the identity carries over to `R`, as in 4.5.

**Checks.**
- The Checks of 4.2, read over `ℚ`.
- `g = 2X` over `ℤ`, where `[X¹] g` is not a unit, is excluded: `ḡ = X/2` has no meaning over `ℤ`.
- `H = X`, `n = 1`: `[X¹] ḡ = [X⁻¹] g⁻¹ = ([X¹] g)⁻¹`, the coefficient of
  `PowerSeries.coeff_one_substInvOfIsUnit`.

### Dependencies

4.2 depends only on Mathlib and Tau Ceti; 4.1, 4.2 → 4.3 → 4.4; 4.1, 4.2, 4.3 → 4.5 → 4.6.

## Layer 5: the cycle lemma and plane trees

### 5.1 Raney's cycle lemma

*Needs:* Mathlib `List.rotate`; [BienaymeGaltonWatsonTrees] 2.4.

- **Cycle lemma** (`List.card_filter_sum_take_rotate_pos`): if a list of integers has sum `1`,
  exactly one index `j < length` makes every nonempty prefix of the rotation by `j` have positive
  sum (Graham–Knuth–Patashnik, §7.5, p. 360, proof p. 361).

Corollary in prose: if every entry is at most `1` and the sum is `k ≥ 1`, exactly `k` indices give
rotations with all partial sums positive (Graham–Knuth–Patashnik, p. 363, and exercise 7.13, p. 373;
Stanley EC2, Lemma 5.3.7, p. 33, and the remark after Example 5.3.8, p. 34). This is
[BienaymeGaltonWatsonTrees] 2.4 for the word `wᵢ = 1 − aᵢ` read backwards: the prefix sums of the
reversed list are positive exactly when the Łukasiewicz path of `w` stays above `−k` before its end,
where it equals `−k`.

*Proof route.* Graham–Knuth–Patashnik, p. 361: extend the list periodically; the partial sums
grow by `1` per period, so there is a last index at which the minimum of the partial sums over a
period is attained, and the rotation starting just after it is the only good one. Entries may be
arbitrary integers, so [BienaymeGaltonWatsonTrees] 2.4 (entries of `w` in `ℕ`, i.e. `aᵢ ≤ 1`)
does not cover it.

**Checks.**
- `⟨3, −5, 2, −2, 3, 0⟩` (Graham–Knuth–Patashnik, p. 360): only the rotation by `4`,
  `⟨3, 0, 3, −5, 2, −2⟩`, with partial sums `3, 3, 6, 1, 3, 1`.
- Random lists of length at most `8` with entries in `[−6, 6]` and sum `1`: exactly one index.
- `[1]`: one index.
- Negative control: `[1, −1]` (sum `0`) has no good rotation.
- Negative control: `[3, −1]` (sum `2`, an entry above `1`) has one good rotation, not two, so the
  corollary needs entries at most `1`.

### 5.2 Expansion over plane trees and forests

*Needs:* 4.1; [BienaymeGaltonWatsonTrees] 1.1, 2.1.

- **Tree expansion** (`coeff_lagrangeSolution_eq_finsum`): `[Xⁿ] f` is the sum over plane trees
  with `n` vertices of `∏_v [X^(deg⁺ v)] φ` (Stanley EC2, §5.4, (5.58)–(5.61), pp. 40–41).
- **Forest expansion** (`coeff_pow_lagrangeSolution_eq_finsum`): for all `k, n ≥ 0`, `[Xⁿ] fᵏ` is
  the sum over plane forests of `k` trees with `n` vertices of the same weights (Stanley EC2,
  §5.4, (5.62), p. 41).

- **Word expansion** (`coeff_pow_lagrangeSolution_eq_finsum_isForestCode`): for all `k, n ≥ 0`,
  `[Xⁿ] fᵏ` is the sum over the words `w` of length `n` with `IsForestCode k w` of
  `∏ᵢ [X^(wᵢ)] φ` (Gessel, §4.5, pp. 243–244).

*Proof route.* Induction on `n`, then on `k`: a forest of `k ≥ 1` trees is a first tree, a root
with a forest of `d` subtrees, followed by a forest of `k − 1` trees, and `f = ∑_d φ_d X fᵈ` with
`fᵏ = f fᵏ⁻¹` gives the same recursion for the coefficients. The sets are finite because
`PlaneForest.degrees` is injective on forests of `k` trees ([BienaymeGaltonWatsonTrees] 2.1) with
values in words of length `n` and entries at most `n`. The word expansion reindexes the forest
expansion along `PlaneForest.degrees`, a bijection from the forests of `k` trees onto the words with
`IsForestCode k` ([BienaymeGaltonWatsonTrees] 2.1) under which the number of vertices is the length.

**Checks.**
- With symbolic `φᵢ`, `n ≤ 7`: `[X¹] f = φ₀`, `[X²] f = φ₀φ₁`, `[X³] f = φ₀φ₁² + φ₀²φ₂`, as in
  Stanley EC2, p. 41.
- `k = 2`, `n = 3`: `[X³] f² = 2φ₀²φ₁`, the two forests (leaf, edge) and (edge, leaf).
- The two words for `k = 2`, `n = 3` are `(0, 1, 0)` and `(1, 0, 0)`; the word `(0, 0, 1)` has the
  same letters and length but is not a code, so the sum is not over all words of sum `n − k`.
- `k = 0`: one empty forest at `n = 0` and none otherwise, matching `f⁰ = 1`.
- All `φ_d = 1`: `1, 1, 2, 5, 14, 42, 132` plane trees for `n = 1, …, 7`.

### 5.3 The weighted cycle lemma

*Needs:* 5.2; [BienaymeGaltonWatsonTrees] 2.1, 2.6.

- **Weighted cycle lemma** (`nsmul_finsum_prod_map_isForestCode`): for weights `w : ℕ → S` in a
  commutative semiring and all `k, n ≥ 0`, `n` times the total weight `∏ᵢ w(vᵢ)` of the words `v`
  of length `n` with `v.sum + k = n` that satisfy `IsForestCode k` is `k` times the total weight
  of all words of length `n` with `v.sum + k = n` (Gessel, §4.5, pp. 243–244: Lemma 4.5.1,
  p. 243, for the codes, and Lemma 4.5.2 with its application to weighted sequences, p. 244).

Corollary in prose (combinatorial Lagrange inversion for powers): with `w = (d ↦ [Xᵈ] φ)`, the
word form of 5.2 and the multinomial expansion of `φⁿ` give `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` for
`1 ≤ k ≤ n` over any commutative ring, the case `H = Xᵏ` of 4.3 by a second route.

*Proof route.* The weight `∏ᵢ w(dᵢ)` depends only on the type `(m_i)` of the word, the number
`m_i` of entries equal to `i`. For each type with `∑ m_i = n` and `∑ i m_i = n − k`, the count by
type of [BienaymeGaltonWatsonTrees] 2.6 gives `n · #(forests of that type) = k · n!/∏ m_i!`, and
by its 2.1 the forests of `k` trees are the words with `IsForestCode k`; there are `n!/∏ m_i!`
words of that type. Multiply by `∏ w(i)^(m_i)` and sum over types. For `k = 0` and `n ≥ 1` both
sides vanish, since `IsForestCode 0 w` would need `0 < W₀ = 0`; for `n = 0` both sides are `0`;
and for `k > n` no word has `v.sum + k = n`, so both sums are empty. The index sets are finite:
the words have length `n` and entries at most `n`.

**Checks.**
- `n = 3`, `k = 1`: the codes among the six words of sum `2` are `(2, 0, 0)` and `(1, 1, 0)`, and
  `3 (w₂w₀² + w₁²w₀) = 1 · (3 w₂w₀² + 3 w₁²w₀)`.
- With symbolic weights, the identity holds for `n ≤ 7` and `0 ≤ k ≤ n + 2`.
- `n = 3`, `k = 3`: the zero word is the only word and it is a code, and `3 w₀³ = 3 w₀³`.
- `n = 3`, `k = 0`: there are ten words of sum `3` and no code, and both sides are `0`.
- `k > n`, for example `n = 2`, `k = 3`: no word satisfies `v.sum + k = n`, and both sides are
  `0`.
- Negative control: with words of sum `n − k` in truncated subtraction in place of
  `v.sum + k = n`, at `n = 2`, `k = 3` the zero word would be counted on the right and is not a
  code of three trees, and the identity would read `0 = 3 w₀²`.

### Dependencies

Layer 4 (4.1); [BienaymeGaltonWatsonTrees] 1.1, 2.1, 2.4, 2.6.

## Layer 6: multivariate Lagrange inversion

### 6.1 The solution of `fᵢ = xᵢ φᵢ(f)`

*Needs:* 3.2; Mathlib `MvPowerSeries.subst`.

**Definition** (`MvPowerSeries.lagrangeSolution`): the coefficient of `xᵉ` in the `i`-th
component is that of the `(|e| + 1)`-st iterate of `f ↦ (xᵢ φᵢ(f))ᵢ` from `0`.

- **Existence and uniqueness** (`MvPowerSeries.constantCoeff_lagrangeSolution`,
  `MvPowerSeries.lagrangeSolution_eq`, `MvPowerSeries.eq_lagrangeSolution`,
  `MvPowerSeries.map_lagrangeSolution`): for finitely many variables and arbitrary `φᵢ`, the
  solution has zero constant coefficients, satisfies `fᵢ = xᵢ φᵢ(f)`, is the only such family,
  and commutes with ring homomorphisms (Goulden–Jackson, Theorem 1.2.9, p. 21, for `φᵢ(0)`
  invertible over a `ℚ`-algebra; for arbitrary `φᵢ` over a commutative ring by the route
  below).

*Proof route.* As in 4.1, with the total degree: the map `f ↦ (xᵢ φᵢ(f))ᵢ` raises the order of
differences by one. When the `φᵢ(0)` are units, `f` is also the compositional inverse of
`(xᵢ/φᵢ)ᵢ` by 3.2, whose Jacobian is diagonal with unit entries.

**Checks.**
- With one variable the solution is the series of 4.1.
- `φ₁ = 1 + x + 2y`, `φ₂ = eˣ(1 + y)²`: `f₁ = x + x² + 2xy + x³ + ⋯`, `f₂ = y + xy + 2y² + ⋯`.
- Negative control: `x φ₁(x, y)` without substitution has `[x³] = 0`, while `[x³] f₁ = 1`.

### 6.2 Good's formula

*Needs:* 6.1, 3.2; Mathlib `MvPowerSeries.pderiv`, `Matrix.det`, `Ring.inverse`.

**Definition** (`MvPowerSeries.lagrangeGoodMatrix`): the matrix
`δᵢⱼ − xⱼ φᵢ⁻¹ ∂φᵢ/∂xⱼ`, with `Ring.inverse` for `φᵢ⁻¹`.

- **Lagrange–Good formula** (`MvPowerSeries.coeff_subst_lagrangeSolution`): over a commutative
  ring, if every `φᵢ(0)` is a unit, then for every `H` and every multi-index `n`,
  `[xⁿ] H(f) = [xⁿ] H φⁿ det(δᵢⱼ − (xⱼ/φᵢ) ∂φᵢ/∂xⱼ)` with `φⁿ = ∏ᵢ φᵢ^(nᵢ)` (Goulden–Jackson,
  Theorem 1.2.9(1), p. 21, over a `ℚ`-algebra; Good, Theorems 9 and 10, pp. 373–374, for
  analytic functions; Sambale, Theorem 9.8, p. 61, in characteristic `0` with `φᵢ(0) = 1`, in
  Jacobian form; over a commutative ring by the route below).

Corollary in prose: in one variable, `[Xⁿ] H(f) = [Xⁿ] H φⁿ (1 − X φ′/φ)`, the case of one
index; it is equivalent to 4.4.

*Proof route* (differs from Goulden–Jackson, who derive 1.2.9 from their multivariate residue
composition theorem 1.2.8, pp. 19–21, over Laurent series and a `ℚ`-algebra; only the reduction
to monomials is shared). With `gᵢ = xᵢ/φᵢ`, `H = F(g)` for `F = H(f)` by 6.1 and 3.2, and by
linearity it suffices to show `[xⁿ] gᵐ φⁿ det(…) = δ_{m,n}`, that is `[xᵖ] φᵖ det(…) = δ_{p,0}`
with `p = n − m`. The rest is this roadmap's own route. Over any commutative ring
`pₖ [xᵖ] φᵖ det(…) = 0`: the matrix is `M` with `Mᵢⱼ = θⱼ log gᵢ` for `θⱼ = xⱼ∂ⱼ`, a matrix of
logarithmic derivatives, so `θₖ Mᵢⱼ = θⱼ Mᵢₖ`; the Piola identity `∑ⱼ θⱼ adj(M)ⱼₖ = 0` and
`∑ⱼ Mᵢⱼ adj(M)ⱼₖ = δᵢₖ det M` give `pₖ φᵖ det M = ∑ⱼ (pⱼ − θⱼ)(φᵖ adj(M)ⱼₖ)`, and `θⱼ − pⱼ`
kills the coefficient of `xᵖ`. The factor `pₖ` is removed in the universal coefficient ring,
which is torsion-free, and specialization gives the general case.

**Checks.**
- `φ₁ = 1 + x + 2y`, `φ₂ = eˣ(1 + y)²`, `H = 1 + 3x − y + xy²`: the formula holds for every
  `n` with `n₁ + n₂ ≤ 4`; at `n = (1, 1)` both sides are `5`.
- Negative control: for the same `φ` and `H`, the formula without the determinant fails at
  `n = (1, 0)`: `[x¹] H(f) = 3`, while `[x¹] H φ₁ = 4`.
- One variable, `φ = 1 + X`: `H = X`, `n = 2` gives `1` on both sides; `H = X²`, `n = 3` gives `2`;
  `H = 1`, `n = 2` gives `0`.
- Negative control: `φ = X` (not a unit) gives `Ring.inverse X = 0`, the identity matrix and
  `f = 0`; with `H = 1`, `n = 1` the left side is `0` and the right side `1`.

### Dependencies

Layer 3 (3.2) and 6.1; Mathlib's partial derivatives and determinants.

## Layer 7: tree series and forest counts

### 7.1 Fuss–Catalan series

*Needs:* 1.1, 1.2, 4.1, 4.3; Mathlib `PowerSeries.catalanSeries`, `catalan`,
`Ring.choose`, `Nat.add_one_mul_choose_eq`; [BienaymeGaltonWatsonTrees] 2.6.

**Definitions** (`fussCatalan`, `PowerSeries.fussCatalanSeries`): `fussCatalan s n` is
`C(sn + 1, n)/(sn + 1)` and `C_s = ∑ fussCatalan s n Xⁿ`, for every `s ≥ 0`.

- **Numbers** (`mul_fussCatalan`, `mul_fussCatalan_eq_choose`, `fussCatalan_two`): the division
  is exact, `((s − 1) n + 1) fussCatalan s n = C(sn, n)` for `s ≥ 1`, and `fussCatalan 2` is
  `catalan` (Graham–Knuth–Patashnik, (5.60), p. 201, at `r = 1`).
- **Functional equation** (`PowerSeries.fussCatalanSeries_eq`, `PowerSeries.eq_fussCatalanSeries`):
  over every commutative ring and for every `s`, `C_s = 1 + X C_sˢ`, and `C_s` is its only
  solution (Graham–Knuth–Patashnik, (5.59), p. 200, in the equivalent form
  `B_t^{1−t} − B_t^{−t} = z`, and (7.69), p. 362).
- **Powers** (`PowerSeries.natCast_mul_coeff_powOf_fussCatalanSeries`): over a commutative
  `ℚ`-algebra that is a binomial ring, for every `r` and `n ≥ 1`,
  `n [Xⁿ] C_s^r = r C(sn + r − 1, n − 1)` with `Ring.choose` (Graham–Knuth–Patashnik, (5.60),
  p. 201; Stanley EC2, (5.55), p. 39, with `G = (1 + x)ˢ`).

Corollaries in prose: over a field of characteristic `0`, when `sn + r ≠ 0` the coefficient is
`r/(sn + r) C(sn + r, n)`, by the absorption identity for `Ring.choose`; and the number of `s`-ary
trees with `n` internal vertices is `fussCatalan s n`, by the count by type of
[BienaymeGaltonWatsonTrees] 2.6 with one tree, `n` vertices of `s` children and `(s − 1)n + 1`
leaves (Graham–Knuth–Patashnik, (7.67), p. 362).

*Proof route.* `C_s − 1 = lagrangeSolution ((1 + X)ˢ)` gives both the functional equation and
uniqueness through 4.1, once the coefficients are known: 4.3 with `H = X` gives
`n [Xⁿ] f = [Xⁿ⁻¹] (1 + X)^(sn) = C(sn, n − 1)`, and `Nat.add_one_mul_choose_eq` gives
`(sn + 1) C(sn, n − 1) = n C(sn + 1, n) = n (sn + 1) fussCatalan s n`. This identifies the
coefficients over `ℤ`, which has no torsion, and `map_lagrangeSolution` carries the identity to
every commutative ring. Powers: `C_s^r = ((1 + X)^r)(f)` by `subst_powOf`, and 4.3 with
`H = (1 + X)^r`, `H′ = r (1 + X)^(r−1)` (`derivative_powOf`) gives
`n [Xⁿ] C_s^r = r [Xⁿ⁻¹] (1 + X)^(sn + r − 1)`, which is `r Ring.choose (sn + r − 1) (n − 1)` by
1.2.

**Checks.**
- `fussCatalan 3 n = 1, 1, 3, 12, 55, 273` for `n = 0, …, 5`.
- `fussCatalan 2 n` is `catalan n` for `n ≤ 12`.
- `fussCatalan 1 n = 1` for every `n`.
- `fussCatalan 0 n = 1, 1, 0, 0, …`, so `C₀ = 1 + X`.
- For `s = 2` over `ℤ` the series is Mathlib's `PowerSeries.catalanSeries` mapped to `ℤ`, by
  `PowerSeries.catalanSeries_sq_mul_X_add_one` and uniqueness.
- Powers: `s = 2`, `r = 2`: `[Xⁿ] C₂² = 2, 5, 14` for `n = 1, 2, 3`.
- Powers: `s ≤ 3`, `r ∈ {1/2, −1, 3, −5/3, −2s}`, `n ≤ 8`.
- Negative control: `C(sn, n)/((s − 1)n + 1)` at `s = 0` gives `1, 0, 0, …`, not `C₀ = 1 + X`.
- Negative control: at `s = 2`, `r = −2`, `n = 1` the form `r/(sn + r)` divides by `0`, while
  `n [Xⁿ] C_s^r = −2`.

### 7.2 The tree function

*Needs:* 4.1, 4.3; Mathlib `PowerSeries.exp`, `PowerSeries.exp_pow_eq_rescale_exp`.

**Definition** (`PowerSeries.treeFunction`): `T = ∑_{n ≥ 1} nⁿ⁻¹ Xⁿ/n!` over a `ℚ`-algebra.

- **Functional equation** (`PowerSeries.treeFunction_eq`): `T = X e^T` (Stanley EC2, Proposition
  5.3.1, p. 24).
- **Powers** (`PowerSeries.natCast_mul_coeff_treeFunction_pow`): for `k ≤ n`,
  `n [Xⁿ] Tᵏ = k nⁿ⁻ᵏ/(n − k)!` (Stanley EC2, Example 5.4.4, (5.66), p. 44).

Corollary in prose: `[Xⁿ] e^(aT) = a (a + n)ⁿ⁻¹/n!` for `n ≥ 1` and every `a` of the ring, from
4.3 with `H = e^(aX)` (Graham–Knuth–Patashnik, (5.60), p. 201, for the series `E_t` at `t = 1`).

*Proof route.* 4.3 with `φ = exp`, `H = Xᵏ`: `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] e^(nX) = k nⁿ⁻ᵏ/(n − k)!`
(`PowerSeries.exp_pow_eq_rescale_exp`). At `k = 1` this shows that `lagrangeSolution (exp A)`
has the coefficients of `T`, so `T = X e^T` by 4.1; the powers are the same computation. The
case `n = 0` forces `k = 0`, where both sides are `0`.

**Checks.**
- `T = X + X² + 3X³/2 + 8X⁴/3 + 125X⁵/24 + ⋯`.
- `X e^T = T` up to `X⁹`.
- `n = 3`, `k = 2`: `3 [X³] T² = 6`, so `[X³] T² = 2`.
- `k = n` gives `n [Xⁿ] Tⁿ = n`.
- Negative control: the series `∑ nⁿ⁻² Xⁿ/n!` of unrooted trees has `[X²] = 1/2`, while
  `X e^T` requires `1`.

### 7.3 Forests with prescribed roots

*Needs:* [LaplacianSpectraAndSpanningTrees] 2.1, 2.2; Mathlib
`Matrix.det_one_add_replicateCol_mul_replicateRow`, `Matrix.det_smul`.

- **Rooted forests** (`mul_card_rootedForests_top`): on the vertex set `Fin n`, the
  forests rooted at a set `R` of `k` vertices satisfy `n · #forests = k nⁿ⁻ᵏ`, for every `R`
  (Stanley EC2, Proposition 5.3.2, p. 26: `kn^(n−k−1)` for `k ≥ 1`).

Corollaries in prose: there are `nⁿ⁻¹` rooted trees on `n ≥ 1` vertices (`R` a single vertex,
summed over the `n` roots), and `C(n − 1, k − 1) nⁿ⁻ᵏ` forests of `k` rooted trees (summed over
the `C(n, k)` root sets) (Stanley EC2, Proposition 5.3.2, p. 26). The case `|R| = 1`,
`n · #forests = nⁿ⁻¹`, is Cayley's formula `nⁿ⁻²` of [SpanningTreesAndShortestPaths] 5.2 in
another form, since the forests rooted at a single vertex are the spanning trees
([LaplacianSpectraAndSpanningTrees] 2.1); 7.3 does not restate it but evaluates the determinant of
[LaplacianSpectraAndSpanningTrees] 2.2 for every root set.

*Proof route.* [LaplacianSpectraAndSpanningTrees] 2.2 with unit weights on the complete graph:
the number of forests rooted at `R` is the determinant of `nI − J` restricted to the `m = n − k`
vertices off `R`. By `Matrix.det_smul` and `Matrix.det_one_add_replicateCol_mul_replicateRow`,
`det(nI_m − J_m) = nᵐ(1 − m/n) = nᵐ⁻¹(n − m)` for `m ≥ 1`, which is `k nⁿ⁻ᵏ⁻¹`; for `m = 0`
the determinant is `1`. Multiplying by `n` removes the exponent `n − k − 1`.

**Checks.**
- `n = 3`, `R = {0}`: `3` trees.
- `n = 3`, `R = {0, 1}`: `2` forests.
- `n = 3`, `R` all of `Fin 3`: `1` forest.
- `R = ∅` and `n ≥ 1`: no forest, and `0 = 0`.
- `n = 0`: one empty forest, and `0 = 0`.
- Brute force on `K_n`: the identity holds for `R = {0, …, k − 1}`, `0 ≤ k ≤ n ≤ 5`.
- Brute force on `K_n`, `n ≤ 5`: the totals over root sets of size `k` are `C(n − 1, k − 1) nⁿ⁻ᵏ`.
- Brute force on `K_n`, `1 ≤ n ≤ 5`: there are `nⁿ⁻²` forests rooted at each single vertex.
- Negative control: `k nⁿ⁻ᵏ⁻¹` with natural subtraction at `k = n = 3` gives `3`, not `1`.

### 7.4 Rooted forests by parent functions

*Needs:* [DirectedMatrixTreeAndBEST] 1.2; [LaplacianSpectraAndSpanningTrees] 2.1; Tau Ceti
`TauCeti.IsArborescence`, `SimpleGraph.spanningTrees`; Mathlib `Relation.ReflTransGen`,
`SimpleGraph.fromEdgeSet`, `SimpleGraph.IsTree`.

**Definitions.** For `p : V → Option V` on a finite type `V`: `IsRootedForest p`, when the extension
`o ↦ o.bind p` of `p` to `Option V` is an arborescence converging to `none` in the sense of
[DirectedMatrixTreeAndBEST] 1.2, that is, when iterating `p` from any vertex reaches `none`;
`rootSet p = {v | p v = none}`; `numChildren p v = #{u | p u = some v}`; the edge set
`forestEdges p` of the pairs `{v, u}` with `p v = some u`; and the edge set `treeEdges p` of the pairs
`{v, p v}` in `Option V`, for all `v`. So `none` is one vertex adjoined above all the roots.

- **Roots and children** (`sum_numChildren_add_card_rootSet`,
  `IsRootedForest.existsUnique_root`). For every function `p : V → Option V`, acyclic or not,
  `∑_v numChildren p v + #rootSet p = #V`. If `p` is a rooted forest, every vertex descends from
  exactly one root.
- **Edge sets** (`bijOn_forestEdges`). For every `R ⊆ V`, `forestEdges` is a bijection from the
  rooted forests with root set `R` onto `rootedForests R` of the complete graph on `V`, the forests
  counted in 7.3. The parent of `v ∉ R` is the next vertex on the unique path from `v` to `R`.
- **One vertex above the roots** (`bijOn_treeEdges`). For every `R ⊆ V`, `treeEdges` is a bijection
  from the rooted forests with root set `R` onto the trees on `Option V` in which the neighbours of
  `none` are exactly the vertices of `R`. Hence, over all `R`, the rooted forests on `V` correspond
  to the trees on `Option V`.

Corollaries in prose: an equivalence `V ≃ W` carries rooted forests to rooted forests, with their
root sets and numbers of children; and a rooted forest on a nonempty `V` has a root, since some
iterate of `p` is the first to reach `none`.

*Proof route.* The first identity sorts the vertices by the value of `p`. `IsRootedForest` gives
termination, and determinism of `p` uniqueness of the root. The edge set of an arborescence is a
tree: it is connected, and has one edge for each vertex of `V`. Conversely a tree on `Option V` is
oriented towards `none`, the parent of `v` being the next vertex on the path from `v` to `none`.
Deleting `none` and its edges turns the trees with neighbour set `R` into the edge sets in which
every vertex is joined to exactly one vertex of `R`.

*Source:* Stanley EC2, §5.3, where a rooted forest is a *planted forest*, with Proposition 5.3.2
(2nd ed., p. 26); Drmota, pp. 311–312 <!-- UNVERIFIED -->.

**Checks.**
- `#V = 2`: three rooted forests, both vertices roots or one the parent of the other.
- `#V = 3`: `16` rooted forests, `9` with one root, `6` with two and `1` with three; and `16` trees
  on four vertices.
- `V = {1, 2, 3}`, `R = {1, 3}`: the edge sets are `{12}` and `{23}`.
- `V` empty: the only function is a rooted forest without roots, and the tree on `Option V` is the
  single vertex `none`.
- Negative control: `p 1 = some 2`, `p 2 = some 1` is not a rooted forest, although
  `∑ numChildren + #rootSet = 2 + 0 = #V`.
- Negative control: in the path `3 → 2 → 1` rooted at `1`, vertex `2` has one child and graph degree
  `2`.

### 7.5 The forest polynomial and numbers of children

*Needs:* 7.4; [DirectedMatrixTreeAndBEST] 2.1; Tau Ceti `TauCeti.arborescenceSum`,
`TauCeti.det_submatrix_outLaplacian`; Mathlib `Matrix.det_smul`,
`Matrix.det_one_add_replicateCol_mul_replicateRow`, `Nat.multinomial`,
`Finset.sum_pow_eq_sum_piAntidiag`, `MvPolynomial`.

Let `V` have `n` elements, let `x : V → S` be weights in a commutative semiring, and give a rooted
forest `p` the weight `∏_v x_v^(numChildren p v)`: each vertex that is not a root contributes the
variable of its parent.

- **The forest polynomial** (`sum_prod_pow_numChildren_of_rootSet_eq`,
  `sum_prod_pow_numChildren_of_rootSet_eq_univ`). For `R ⊆ V` with `k = #R < n`, the rooted forests
  with root set `R` have total weight `(∑_{v ∈ R} x_v)(∑_{v ∈ V} x_v)ⁿ⁻ᵏ⁻¹`. For `R = V` the total
  weight is `1`, that of the forest without edges.
- **Given number of roots** (`sum_prod_pow_numChildren_of_card_rootSet_eq`). For `1 ≤ k ≤ n`, the
  rooted forests with `k` roots have total weight `C(n − 1, k − 1)(∑_v x_v)ⁿ⁻ᵏ`.
- **All rooted forests** (`sum_pow_card_rootSet_mul_prod_pow_numChildren`, `card_isRootedForest`).
  For `n ≥ 1` and `u ∈ S`, with a further factor `u` for each root, all rooted forests on `V` have
  total weight `u (u + ∑_v x_v)ⁿ⁻¹`. For every `n ≥ 0` there are `(n + 1)ⁿ⁻¹` of them, with `1`
  at `n = 0`.
- **Ordered degree sequences** (`card_rootSet_numChildren_eq_mul`, `card_numChildren_eq`). Let
  `δ : V → ℕ`. If `∑_v δ_v + #R = n` and `R ≠ V`, the number `N` of rooted forests with root set
  `R` and `numChildren p = δ` satisfies `N ∏_v δ_v! = (∑_{v ∈ R} δ_v) (n − #R − 1)!`. If `k ≥ 1` and
  `∑_v δ_v + k = n`, the rooted forests with `k` roots and `numChildren p = δ` number
  `C(n − 1, k − 1)` times the multinomial coefficient `(n − k)!/∏_v δ_v!`.
- **Types** (`card_numChildren_multiset_eq_mul`). For `k ≥ 1` and a multiset `m` of `n` natural
  numbers with sum `n − k`, the number `N` of rooted forests of type `m` satisfies
  `N · ∏_{i ∈ m} i! · ∏_i (multiplicity of i in m)! = C(n − 1, k − 1)(n − k)! n!`.

Corollary in prose (7.3 again): at `x = 1` the forests with root set `R` number `k nⁿ⁻ᵏ⁻¹` for
`1 ≤ k < n` and `1` for `k = n`. For `n > 0` this gives `n · #forests = k nⁿ⁻ᵏ` through
`bijOn_forestEdges`, where for `k = 0` both sides vanish because a rooted forest on a nonempty set
has a root. For `n = 0` the only forest is the empty one, and both sides are `0`.

Corollary in prose: for `k ≥ 1`, a rooted forest with `k` roots and `numChildren p = δ` exists if
and only if `∑_v δ_v + k = n`, by the first identity of 7.4 and the positivity of the count.

*Proof route.* Over a commutative ring, give the arcs of `Option V` the weights
`w(v, none) = 1`, `w(v, u) = 0` for `v ∈ R`, and `w(v, none) = 0`, `w(v, u) = x_u` for `v ∉ R`. The
arborescences converging to `none` with nonzero weight are then the rooted forests with root set
`R`, each with the weight above. By [DirectedMatrixTreeAndBEST] 2.1 their sum is the minor of the
out-degree Laplacian that deletes `none`. Its rows at `R` are unit vectors, so it equals the
determinant of `σI − (x_u)_{v,u}` on the `m = n − k` vertices off `R`, with `σ = ∑_{v ∈ V} x_v`. For
`m ≥ 1` this rank-one perturbation has determinant
`σᵐ⁻¹(σ − ∑_{u ∉ R} x_u) = (∑_{u ∈ R} x_u) σᵐ⁻¹`, evaluated over `ℤ[x_v]` in its division-free form.
Both sides have natural-number coefficients, so the identity holds in `ℕ[x_v]` and in every
commutative semiring. For the number of roots, each `v` lies in `C(n − 1, k − 1)` sets `R` of size
`k`; summing over `k` with `uᵏ` is the binomial theorem. The degree sequences are the coefficients
of `∏ x_v^(δ_v)`, by the multinomial theorem: in the product for `R`, the summand `x_v` with
`v ∈ R` contributes `(n − k − 1)! δ_v/∏ δ!`. A type `m` is the type of
`n!/∏_i (multiplicity of i)!` functions `δ`.

*Source:* Stanley EC2, Theorem 5.3.4 (2nd ed., p. 30), with (5.46), (5.47) and Corollary 5.3.5 in the
numbering of the 1999 edition; Pitman, p. 208, the forest volume formula <!-- UNVERIFIED -->;
Drmota, pp. 311–312 <!-- UNVERIFIED -->. Axiom
`EnumerativeCombinatorics/Tree/PlantedForestDegree.lean`, `DegreeSequence.lean`.

**Checks.**
- `V = {1, 2, 3}`, `R = {1}`: the star and the two paths give
  `x₁² + x₁x₂ + x₁x₃ = x₁(x₁ + x₂ + x₃)`.
- `R = ∅` and `n ≥ 1`: there is no rooted forest, and the factor `∑_{v ∈ ∅} x_v` is `0`.
- `R = V`: the general formula with `n − k − 1` truncated to `0` would give `∑_v x_v`, not `1`.
- `n = 3`, `k = 1`, `δ = (1, 1, 0)`: two forests, the paths `3 → 2 → 1` and `3 → 1 → 2`. No tree on
  three vertices has the graph degrees `(1, 1, 0)`.
- `n = 3`, `k = 1`, by type: `3` stars of type `{2, 0, 0}`, with `3 · 2! · 2! = 12`, and `6` paths of
  type `{1, 1, 0}`, with `6 · 1 · 2! = 12`; and `C(2, 0) · 2! · 3! = 12`.
- `x = 1`: the rooted forests weighted by `u` to the number of roots have total
  `u(u + n)ⁿ⁻¹` for `n ≥ 1`; at `u = 1` the numbers for `n = 0, …, 5` are `1, 1, 3, 16, 125, 1296`.
- Colouring the components of each forest with two colours of weights `u` and `v` gives Abel's
  identity `∑_j C(n, j) a_j(u) a_{n−j}(v) = a_n(u + v)`, where `a_0 = 1` and
  `a_j(u) = u(u + j)ʲ⁻¹` for `j ≥ 1` (Comtet, pp. 128–130 <!-- UNVERIFIED -->). With `a_0 = 0` it
  fails at `n = 1`.
- By enumeration, for all `n ≤ 5`: the polynomial for every `R`, the sums over the root sets of
  each size, and the counts by `δ` and by type.

### 7.6 Generating functions of rooted forests

*Needs:* 7.2, 7.5; Mathlib `PowerSeries.exp`, `PowerSeries.subst`.

**Definitions** (`forestCount`, `allForestCount`): `p_k(n)` is the number of rooted forests on
`Fin n` with `k` roots, and `p(n)` the number of all rooted forests on `Fin n`.

Over a commutative `ℚ`-algebra, with `T` the tree function of 7.2:

- **Powers** (`treeFunction_pow_eq`): `Tᵏ = k! ∑_n p_k(n) Xⁿ/n!` for every `k ≥ 0`. For `k = 1`, `T`
  is the exponential generating function of the rooted trees.
- **Exponential** (`exp_subst_treeFunction`): `e^T = ∑_n p(n) Xⁿ/n!`.

With the second statement, the equation `T = X e^T` of 7.2 reads: a rooted tree on `n ≥ 1` vertices
is a root with a rooted forest on the other `n − 1`, so that `p_1(n) = n p(n − 1)`. It is not a
separate target here.

*Proof route.* By 7.5 at `x = 1`, `p_k(n) = C(n − 1, k − 1) nⁿ⁻ᵏ` for `1 ≤ k ≤ n`, and
`k! p_k(n)/n! = k nⁿ⁻ᵏ/(n (n − k)!)`, which is `[Xⁿ] Tᵏ` by 7.2; for `k > n` both sides are `0`, and
for `k = 0` both are `1` at `n = 0` and `0` otherwise. Divide by `k!` and sum over `k` for the
exponential. A forest with `k` roots being a set of `k` rooted trees, the two statements are also
the `k`-block form of the exponential formula and the formula itself, which belong to
ExponentialFormulaAndLabelledStructures.

*Source:* Stanley EC2, Proposition 5.3.1 (2nd ed., p. 24), and (5.40) in the numbering of the 1999
edition; Pitman, (1.56), p. 29. Axiom
`EnumerativeCombinatorics/Tree/RootedTreeEGF.lean`.

**Checks.**
- `p_1(n) = 1, 2, 9, 64` for `n = 1, …, 4`.
- `p_2(3) = 6`, and `[X³] T² = 2 = 2! · 6/3!`, the value of 7.2.
- `e^T = 1 + X + 3X²/2! + 16X³/3! + 125X⁴/4! + ⋯`.
- `k = 0`: `T⁰ = 1`, and the empty forest is the only rooted forest without roots.
- Negative control: `T² = ∑_n p_2(n) Xⁿ/n!`, without the factor `2!`, fails at `X²`, where the left
  side is `1` and the right side `1/2`: the two rooted trees of a forest are not ordered.

### Dependencies

Layers 1 and 4; [BienaymeGaltonWatsonTrees] 2.6 and [LaplacianSpectraAndSpanningTrees] 2.1–2.2
for corollaries and 7.3. 7.4 uses [DirectedMatrixTreeAndBEST] 1.2 and
[LaplacianSpectraAndSpanningTrees] 2.1; 7.5 uses 7.4 and [DirectedMatrixTreeAndBEST] 2.1; 7.6 uses
7.2 and 7.5.

## Downstream consumers

- BellPolynomialsAndRiordanArrays cites 4.1 (the solution operator with its uniqueness, for the
  `A`-sequence `h = t A(h)` of a Riordan array) and the power corollary of 4.3 (the entries of
  Lagrange arrays) in a remark of its 3.1, and the tree function of 7.2 with its powers in its 5.4.
- FiniteOperatorCalculus cites 4.1 (the solution operator with its reversion) and the power
  corollary of 4.3 for the transfer formulas of its 5.3, and the tree function of 7.2 with the
  series `e^(aT)` in a prose corollary of its 5.4, on the Abel polynomials.
- EulerAndNorlundPolynomials cites 1.1: `powOf`, of which it carries a verbatim copy, with the
  exponent, product, derivative and substitution laws, in its 5.1–5.3 and 6.1–6.2.
- PlaneTreesAndDissections specializes the expansions of 5.2, in particular the word expansion, to
  plane trees whose numbers of children lie in a given set.
- ExponentialStructuresAndPartitionLattice leaves the labelled rooted forests to 7.4–7.6.

## Scope and ownership

The roadmap is complete when every target is a theorem of the `TauCeti` namespace with the
hypotheses stated here, every owned definition has the API its Checks name, and every statement in
`Suggested.lean` is proved (thirteen are proved there, see *Conventions*).

Owned here: `powOf` and its API, the binomial series as `exp(a log(1 + X))`, and roots (Layer 1);
formal differential equations (Layer 2); `jacobianAtZero`, the inverse and implicit
function theorems (Layer 3); `lagrangeSolution`, Lagrange inversion in its first, second, Laurent
and residue forms, and `LaurentSeries.substOfIsUnit` (Layer 4); Raney's cycle lemma for integers
with sum `1`, the plane-tree and forest expansions of `fᵏ`, and the weighted cycle lemma (Layer 5);
the multivariate solution and Good's formula with `lagrangeGoodMatrix` (Layer 6); `fussCatalan`,
`fussCatalanSeries` and its powers, `treeFunction`, the count of forests with prescribed roots,
rooted forests as parent functions with their bridges to edge sets and to trees, the forest
polynomial with the counts by numbers of children, and the generating functions of rooted forests
(Layer 7).

**Not owned here.**
- The cycle lemma for words of natural numbers (entries at most `1` in the form of 5.1), the plane
  tree and forest counts, and the count by type are [BienaymeGaltonWatsonTrees] 2.4 and 2.6; the
  Łukasiewicz coding of forests is its 2.1. The weighted cycle lemma of 5.3 is the weighted sum
  over types of its count by type (2.6), with weights in a commutative semiring. Its 4.1 states
  the case of one tree with weights in `ℝ≥0∞`, `n Z_n(w) = ∑_{∑ x + 1 = n} ∏ w(xᵢ)`, the
  nonnegative case of 5.3 at `k = 1`; its forms of §§3–4 are probabilistic, with nonnegative
  weights, and do not give the ring-valued 5.3.
- The hitting-time theorem for i.i.d. integer steps at least `−1`
  ([BranchingProcessesAndRandomGraphs] 1.1) and Kemperman's formula for tree sizes
  ([BienaymeGaltonWatsonTrees] 3.5) are probabilistic consequences of the cycle lemma; 5.1 is the
  combinatorial lemma for arbitrary integer entries.
- Cayley's formula `nⁿ⁻²`, the Prüfer correspondence and the count with prescribed degrees are
  [SpanningTreesAndShortestPaths] 5.1–5.2. The rooted-forest determinant is
  [LaplacianSpectraAndSpanningTrees] 2.2, which 7.3 evaluates on the complete graph. The prescribed
  degrees there are graph degrees of unrooted trees; 7.5 prescribes numbers of children.
- Arborescences and the directed matrix-tree theorem are [DirectedMatrixTreeAndBEST] 1.2 and 2.1,
  which 7.5 evaluates for weights that depend only on the parent. The exponential formula belongs to
  ExponentialFormulaAndLabelledStructures, and Abel polynomials to FiniteOperatorCalculus.
- Circular decoding of plane forests, and plane trees with numbers of children in a given set, are
  PlaneTreesAndDissections.
- Complex powers of series and the reversion of asymptotic expansions are
  [AsymptoticExpansions] 1.4 and 2.3, which are analytic statements (1.4 over a normed field, its
  formal power over `ℂ`); this roadmap does not restate them, and their formal parts agree with
  definitions here.
  - The formal power formalCpow of their 1.4, the power `P^r` with constant term `exp(rℓ)` for
    `P(0) = exp ℓ` and `r ∈ ℂ`, is at `ℓ = 0` (so `P(0) = 1`) the binomial series of `r`
    evaluated at `P − 1`, which is `powOf P r` over `ℂ` by `powOf_eq_subst_binomialSeries` (`ℂ`
    is a binomial ring).
  - Their 2.3 defines the reversion coefficients `F_s` (reversionCoeff) of `f` with
    `f(x) − x ∼ f₀ + f₁x⁻¹ + ⋯` by `F₀ = f₀` and `s F_s = [X^{s+1}] φˢ` for `s ≥ 1`, where
    `φ = 1 + f₀X + f₁X² + ⋯`; their 1.4 inverts asymptotic power series through
    `PowerSeries.substInvOfIsUnit`, for `P(0) = 0` and `[X¹] P ≠ 0`. With `t = x⁻¹` and
    `u = y⁻¹` the equation `y = f(x)` reads `u = t/φ(t)`, so `t = lagrangeSolution φ` at `u`
    (4.1, the compositional inverse of `X/φ`), and `y − x(y) = u⁻¹ − (lagrangeSolution φ)⁻¹(u)`,
    the inverse taken in `ℂ⸨X⸩` (4.5); thus `F_s = −[Xˢ] (lagrangeSolution φ)⁻¹` for every
    `s ≥ 0`. For `s ≥ 1` their defining formula is thus the case `k = −1`, `n = s` of the
    integer-power corollary of 4.5 over `ℂ`, where `φ(0) = 1` is a unit.
- Analytic tree functions, with their square-root singularity and coefficient asymptotics, are
  §5.2 of the roadmap AnalyticCombinatoricsSingularityAnalysis; Layer 7 is formal.
- [ReducibilityIdealsAndUltrafilterPatching] 4.8 states, as its part (4), a graded formal
  implicit function theorem for charts `A → E⟦tᵢ⟧` of a graded local algebra, with `E` a field of
  characteristic `0` and several equations; 3.3 here is ungraded, has one equation and works over
  a commutative ring.
- [SpecialFunctionsStruve] 6.2–6.3 use Lagrange–Bürmann analytically, as a route step, without
  stating it.
- Nearby results owned elsewhere: [ColemanPowerSeries] 2.16, the derivative law
  `Y D(B_n) = n B_n` for the binomial series `B_n` with integer exponent over a commutative ring,
  next to `derivative_powOf`; [RungeKuttaOrderTheoryAndBSeries] 2.4, the labelled rooted-tree count
  `∑ n!/σ(t) = nⁿ⁻¹`, next to the corollaries of 7.3; and
  [DiophantineApproximationAndTranscendence] 5.1 (D-finite series and minimal equations) and 5.3
  (differential systems and Galochkin denominators), next to Layer 2.
- Mathlib owns substitution, the compositional inverse for unit linear coefficient
  (`PowerSeries.substInvOfIsUnit`), `exp`, `log(1 + X)`, `PowerSeries.logOf`, the binomial series
  over binomial rings and the Catalan series; Tau Ceti owns the logarithm laws and the termwise
  primitive. Laurent substitution over a field, the derivative of Laurent series and the residue
  calculus, with the change of variables `Res(f(φ) φ′) = Res(f)` for `φ` of order one, are
  [FormalLaurentPuiseux] 1.3, 2.1 and 3.1, consumed through their Tau Ceti declarations; 4.5
  extends the substitution to units of `R⸨X⸩` over a commutative ring. Hensel factor lifting over
  `K⟦X⟧` is its 5.2, next to the implicit function theorem 3.3, which takes an arbitrary
  `a ∈ R⟦x, y⟧`.
- Sheffer sequences and delta operators are [SpecialFunctionsOrthogonalPolynomialsGeneral] 10.3:
  over a `ℚ`-algebra, for `u(0) = 0`, `u′(0) = 1` and `v` the compositional inverse
  `PowerSeries.substInvOfIsUnit` of `u`, the characterization of Sheffer sequences by
  `v(D) p_{n+1} = (n + 1) p_n` and the statement that `v(D)` is a delta operator. This roadmap
  states nothing about operators on polynomials; its 4.1 and 4.6 describe the same `v`: if
  `u = X/φ` with `φ(0) = 1`, then `v = lagrangeSolution φ` (`lagrangeSolution_eq_substInvOfIsUnit`),
  and 4.6 gives the coefficients of `v` and of its integer powers.

## Exact supplier contracts

### From Mathlib

- `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`,
  `PowerSeries.coeff_subst_finite'`, `PowerSeries.subst_comp_subst_apply`: substitution, its
  finiteness and associativity (Layers 1–7).
- `PowerSeries.substInvOfIsUnit`, `PowerSeries.eq_substInvOfIsUnit_of_subst_eq_X`,
  `PowerSeries.constantCoeff_substInvOfIsUnit`, `PowerSeries.coeff_one_substInvOfIsUnit`: the
  compositional inverse (4.1, 4.6).
- `PowerSeries.exp`, `PowerSeries.derivative_exp`, `PowerSeries.exp_pow_eq_rescale_exp`,
  `PowerSeries.logOf`, `PowerSeries.derivative_log_mul_one_add_X`: exponential and logarithm
  (1.1, 2.2, 7.2).
- `PowerSeries.binomialSeries`, `PowerSeries.binomialSeries_coeff`, `descPochhammer`,
  `Ring.choose`: the binomial series (1.2, 7.1).
- `PowerSeries.derivative`, `PowerSeries.derivative_subst`, `PowerSeries.derivative.ext`: the
  derivative and uniqueness from derivative and constant coefficient (Layers 1–2).
- `PowerSeries.invOfUnit`, `PowerSeries.map`, `PowerSeries.map_subst`: inverses, changes of
  coefficients and their commutation with substitution (4.1, 4.4, 4.5).
- `LaurentSeries.powerSeriesPart`, `HahnSeries.order`, `HahnSeries.map`,
  `LaurentSeries.derivative`: Laurent series and coefficientwise maps (4.5, 4.6).
- `MvPowerSeries.subst`, `MvPowerSeries.coeff`, `MvPowerSeries.coeff_subst`, `MvPowerSeries.pderiv`,
  `MvPowerSeries.isUnit_iff_constantCoeff`, `Matrix.det`, `Ring.inverse`: several variables
  (Layers 3, 6).
- `PowerSeries.catalanSeries`, `PowerSeries.catalanSeries_sq_mul_X_add_one`, `catalan`,
  `Nat.add_one_mul_choose_eq`: Catalan series and binomial coefficients (7.1).
- `Matrix.det_smul`, `Matrix.det_one_add_replicateCol_mul_replicateRow`: determinants (7.3, 7.5).
- `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag`, `MvPolynomial`: the multinomial theorem and
  its coefficients (7.5); `Relation.ReflTransGen`, `SimpleGraph.fromEdgeSet`, `SimpleGraph.IsTree`:
  ancestors and trees (7.4).
- `List.rotate`: rotations (5.1).
- `Polynomial.eval`: polynomial right sides (2.3).

### From Tau Ceti

- `PowerSeries.logOf_mul`, `PowerSeries.logOf_inj`, `PowerSeries.subst_exp_logOf`,
  `PowerSeries.logOf_subst_exp` (`TauCeti/RingTheory/PowerSeries/Log/Basic.lean`): over a commutative
  `ℚ`-algebra, `logOf` is multiplicative-to-additive and injective on series with constant
  coefficient `1`, with inverse `exp` (1.1, 1.3).
- `PowerSeries.exists_pow_eq_of_constantCoeff_eq_pow`
  (`TauCeti/RingTheory/PowerSeries/Hensel.lean`): roots over fields (1.3, comparison only).
- `MvPowerSeries.primitive`, `MvPowerSeries.pderiv_primitive`,
  `MvPowerSeries.coeff_primitive_pderiv`, `MvPowerSeries.eq_primitive_iff`
  (`TauCeti/RingTheory/MvPowerSeries/Primitive/Basic.lean`): over a `ℚ`-algebra, the termwise
  primitive, a right inverse of the partial derivative, with `∫ (∂f) = f` minus its terms free of
  the variable (2.1, 2.2).
- `TauCeti.LaurentSeries.substAlgHom`, `TauCeti.LaurentSeries.substAlgHom_comp_substAlgHom_apply`,
  `TauCeti.LaurentSeries.substAlgHom_X`,
  `TauCeti.LaurentSeries.coeff_neg_one_substAlgHom_mul_derivative`
  (`TauCeti/RingTheory/LaurentSeries/Substitution/Basic.lean`): Laurent substitution over a field,
  its composition law and the residue change of variables for series of order one (4.2, 4.4–4.6).
- `LaurentSeries.coeff_neg_one_derivative` (`TauCeti/RingTheory/LaurentSeries/Derivative.lean`):
  residues of derivatives vanish (4.2, 4.6).
- `PowerSeries.map_substInvOfIsUnit` (`TauCeti/RingTheory/PowerSeries/Subst/Inv.lean`): for
  `P(0) = 0` and `[X¹] P` a unit, the compositional inverse commutes with every ring homomorphism
  of coefficients (4.6).
- `TauCeti.IsArborescence`, `TauCeti.arborescenceSum`
  (`TauCeti/Combinatorics/Digraph/Arborescence.lean`): parent functions converging to a root, and
  their weighted sum (7.4, 7.5).
- `TauCeti.det_submatrix_outLaplacian` (`TauCeti/Combinatorics/WeightedDigraph/MatrixTree.lean`): the
  principal minor at `r` of the out-degree Laplacian is the arborescence sum at `r` (7.5).
- `SimpleGraph.spanningTrees`, `SimpleGraph.rootedForests`
  (`TauCeti/Combinatorics/SimpleGraph/RootedForest.lean`): trees and rooted forests as edge sets; the
  second is [LaplacianSpectraAndSpanningTrees] 2.1 as implemented (7.4).

### From [FormalLaurentPuiseux]

- 1.3, 2.1, 3.1: Laurent substitution over a field, the derivative of Laurent series, residues of
  derivatives and the residue change of variables, consumed through the Tau Ceti declarations
  above (4.2, 4.4, 4.5, 4.6).
- 5.2: Hensel factor lifting over `K⟦X⟧`, named in 3.3 and in *Scope and ownership*; not used by a
  route.

### From [BienaymeGaltonWatsonTrees]

- 1.1: `PlaneTree`, `PlaneForest`, `PlaneTree.size`, `PlaneForest.size` (verbatim copies).
- 2.1: `PlaneTree.degrees`, `PlaneForest.degrees`, `lukasiewiczPath`, `IsForestCode` (verbatim
  copies), and the bijection between forests of `r` trees and words with `IsForestCode r` (5.2).
- 2.4: the cycle lemma, for a word `w` of natural numbers of length `n` with `w.sum + r = n` and
  `r ≥ 1`, exactly `r` rotation indices give codes (5.1).
- 2.6: the count by type of plane forests, `(r/n) n!/∏ n_i!` forests of `r` trees with `n_i`
  vertices of `i` children when `∑ n_i = n` and `∑ i n_i = n − r` (5.3, 7.1).
- 3.5: Kemperman's formula, named in *Scope and ownership*; not used by a route.

### From [BranchingProcessesAndRandomGraphs]

- 1.1: the hitting-time theorem, named in *Scope and ownership*; not used by a route.

### From [LaplacianSpectraAndSpanningTrees]

- 2.1: `rootedForests` (verbatim copy) (7.3, 7.4).
- 2.2: the rooted-forest theorem, the minor of the weighted Laplacian off `R` is the total weight
  of the forests rooted at `R`, for every `R` (7.3).

### From [DirectedMatrixTreeAndBEST]

- 1.2: arborescences converging to a root, as parent functions, and the arborescence sum (7.4).
- 2.1: the directed matrix-tree theorem for principal minors, over every commutative ring, consumed
  through `TauCeti.det_submatrix_outLaplacian` (7.5).

### From [SpanningTreesAndShortestPaths]

- 5.2: Cayley's formula, a Check of 7.3.

## Beyond this roadmap

- **Noncommutative and q-analogues of Lagrange inversion**, such as Garsia's q-Lagrange
  inversion, which change the coefficient ring or the substitution and are not consumed here.
- **Combinatorial multivariate inversion**: Gessel's bijective proof of Good's formula through
  arborescences (I. M. Gessel, *A combinatorial proof of the multivariable Lagrange inversion
  formula*, cited by title).
- **Hensel-type theorems for formal differential equations with singular points**, such as
  `X Dy = F(x, y)`, where the recursion divides by `n − λ`.

## Prior formalization

- [lean-COMB](https://github.com/bjbraams/lean-COMB) (Apache-2.0), by the author of this
  roadmap, at commit 8341dcc, proves without `sorry` most of this roadmap in other forms, written
  to its own statements and cited here as a source, not as the specification:
  - COMB/FormalSeries/Powers.lean: powOf with constantCoeff_powOf, logOf_powOf, eq_powOf_iff,
    powOf_zero, powOf_add, powOf_powOf, powOf_natCast, powOf_one, existsUnique_pow_eq,
    coeff_powOf_one_add_X and powOf_one_add_X_eq_binomialSeries, with the definition of 1.1.
  - COMB/FormalSeries/DifferentialEquation.lean: integral, derivative_eq_mul_iff,
    existsUnique_derivative_eq_mul and existsUnique_derivative_eq_subst; the polynomial form of
    2.3 with arbitrary initial value is not there.
  - COMB/FormalSeries/InverseFunction.lean and ImplicitFunction.lean: jacobianAtZero,
    jacobianAtZero_subst, exists_subst_inverse_iff (the equivalence for existence of a two-sided
    inverse, without the uniqueness clause of 3.2) and existsUnique_subst_eq_zero.
  - COMB/LagrangeInversion/Existence.lean: lagrangeSolution through an auxiliary lagrangeIterate,
    with lagrangeSolution_eq, eq_lagrangeSolution and map_lagrangeSolution.
  - COMB/LagrangeInversion/General.lean: natCast_mul_coeff_subst_of_eq_X_mul_subst and
    coeff_subst_mul_of_eq_X_mul_subst over a commutative ring, for any `f` with `f(0) = 0` and
    `f = X φ(f)` rather than for the solution operator, by the universal-case route of 4.3.
  - COMB/LagrangeInversion/Laurent.lean, LaurentAlgebra.lean and Basic.lean: over a field with
    `φ(0) ≠ 0`, zsmul_coeff_substAlgHom_of_eq_X_mul_subst gives the Laurent form for every
    Laurent `H` and every `n ∈ ℤ` through Tau Ceti's Laurent substitution, and lagrange_burmann
    is the field form of 4.2; over a `ℚ`-algebra, coeff_zpow_of_eq_X_mul_subst gives the integer
    powers `fᵏ` for `n ≥ 1`, and substOfIsUnit with coeff_substOfIsUnit_of_eq_X_mul_subst the
    Laurent form for `n ≥ 1`; lagrange_inversion is over a field. 4.5 and 4.6 have a commutative
    ring and all `n ∈ ℤ`.
  - COMB/LagrangeInversion/CycleLemma.lean and CycleLemmaWeighted.lean:
    card_filter_partialSumsPos_rotate_eq_one, card_filter_partialSumsPos_rotate_eq and
    nsmul_sum_filter_partialSumsPos_eq, with step lists `1 − dᵢ` and positive partial sums in
    place of the Łukasiewicz convention of [BienaymeGaltonWatsonTrees].
  - COMB/LagrangeInversion/MultivariateExistence.lean, Multivariate.lean and GoodMatrix.lean: the
    multivariate lagrangeSolution, existsUnique_eq_X_mul_subst, lagrangeGoodMatrix (through
    invOfUnit rather than Ring.inverse) and coeff_subst_eq_coeff_mul_det, by the Piola route
    of 6.2.
  - COMB/Catalan/FussCatalan.lean: fussCatalan, fussCatalanSeries, fussCatalanSeries_eq and
    eq_fussCatalanSeries for `s ≥ 1` only, and coeff_fussCatalanSeries_rpow for the binomial
    series evaluated at `C_s − 1` rather than powOf.
  - COMB/Catalan/PlaneTree.lean: its own plane trees, coeff_eq_sum_weight (the tree expansion
    of 5.2 for `k = 1`) and natCast_mul_card_filter_outDegrees_eq.
  - COMB/Catalan/LabelledTree.lean: treeFunction, treeFunction_eq, and
    mul_natCard_isRootedForest_roots for the root set `{0, …, k − 1}` with `1 ≤ k ≤ n`, counted
    as simple graphs rather than edge sets.
- [AxiomMath/EnumerativeCombinatorics](https://github.com/AxiomMath/EnumerativeCombinatorics)
  (Apache-2.0), commit 21382f1, a formalization of Stanley's two volumes (volume 2 in the 1999
  edition), is prior work for 7.4–7.6 and not their specification: EnumerativeCombinatorics/Tree,
  files PlantedForest.lean, PlantedForestGraph.lean, LabeledTree.lean and PlantedForestCount.lean for
  7.4, PlantedForestDegree.lean and DegreeSequence.lean for 7.5, and RootedTreeEGF.lean and
  PlantedForestRecursion.lean for 7.6. It represents a rooted forest by a structure of its own.

## References

- L. Comtet, *Advanced Combinatorics*, Reidel, 1974. Used: Abel's identity, pp. 128–130.
- M. Drmota, Trees, in M. Bóna (ed.), *Handbook of Enumerative Combinatorics*, CRC Press, 2015.
  Used: degree sequences of trees, pp. 311–312.
- I. M. Gessel, Lagrange inversion, *J. Combin. Theory Ser. A* 144 (2016), 212–249. Numbers and
  pages are those of the journal version. Used: Theorem 2.1.1, (2.1.1)–(2.1.5), p. 214;
  (2.1.7)–(2.1.9), p. 215; the residue proof, pp. 238–239; §4.5, pp. 243–244, with Lemma 4.5.1,
  p. 243, and Lemma 4.5.2 and its application, p. 244.
- I. J. Good, Generalizations to several variables of Lagrange's expansion, with applications to
  stochastic processes, *Proc. Cambridge Philos. Soc.* 56 (1960), 367–380. Used: Theorems 9 and 10,
  pp. 373–374.
- I. P. Goulden and D. M. Jackson, *Combinatorial Enumeration*, Wiley, 1983; reprinted Dover,
  2004. Used: 1.1.5(3), p. 4; 1.1.6, pp. 4–6; 1.1.9, p. 9; Theorem 1.2.4, p. 17;
  Theorem 1.2.8, p. 19; Theorem 1.2.9, p. 21.
- R. L. Graham, D. E. Knuth and O. Patashnik, *Concrete Mathematics*, 2nd ed., Addison-Wesley,
  1994. Used: (5.58)–(5.60), pp. 200–201; §7.5, pp. 360–363, with (7.67)–(7.69), p. 362;
  exercise 7.13, p. 373.
- M. Kauers and P. Paule, *The Concrete Tetrahedron*, Springer, 2011. Used: Theorem 2.9, p. 33.
- S. K. Lando, *Lectures on Generating Functions*, AMS, 2003. Used: Theorem 5.10, p. 82.
- J. Pitman, *Combinatorial Stochastic Processes*, Lecture Notes in Mathematics 1875, Springer, 2006.
  Used: (1.56), p. 29; the forest volume formula, p. 208.
- B. Sambale, An invitation to formal power series, *Jahresber. Dtsch. Math.-Ver.* 125 (2023),
  3–69. Numbers and pages are those of the journal version. Used: Definition 3.14, p. 16;
  Theorem 4.1, p. 17; Theorem 9.7, p. 60; Theorem 9.8, p. 61.
- R. P. Stanley, *Enumerative Combinatorics*, Vol. 1, 2nd ed., Cambridge University Press, 2012.
  Pages are those of the printed second edition. Used: Example 1.1.11, p. 9.
- R. P. Stanley, *Enumerative Combinatorics*, Vol. 2, 2nd ed., Cambridge University Press, 2023.
  Pages are those of the printed second edition. Used: Proposition 5.3.1, p. 24;
  Proposition 5.3.2, p. 26; Theorem 5.3.4, p. 30; Lemma 5.3.7, p. 33; Theorem 5.4.2, (5.53)–(5.55), p. 39; §5.4,
  (5.58)–(5.62), pp. 40–41; Corollary 5.4.3, (5.64)–(5.65), p. 43; Example 5.4.4, (5.66), p. 44.
- R. P. Stanley, *Enumerative Combinatorics*, Vol. 2, Cambridge University Press, 1999, the first
  edition. Used where 7.5 and 7.6 say so: (5.40), (5.46), (5.47) and Corollary 5.3.5.

[AsymptoticExpansions]: ../AsymptoticExpansions/README.md
[BienaymeGaltonWatsonTrees]: ../BienaymeGaltonWatsonTrees/README.md
[BranchingProcessesAndRandomGraphs]: ../BranchingProcessesAndRandomGraphs/README.md
[ColemanPowerSeries]: ../ColemanPowerSeries/README.md
[DiophantineApproximationAndTranscendence]: ../DiophantineApproximationAndTranscendence/README.md
[DirectedMatrixTreeAndBEST]: ../DirectedMatrixTreeAndBEST/README.md
[FormalLaurentPuiseux]: ../FormalLaurentPuiseux/README.md
[LaplacianSpectraAndSpanningTrees]: ../LaplacianSpectraAndSpanningTrees/README.md
[ReducibilityIdealsAndUltrafilterPatching]:
  ../RiemannHypothesisForDirichletLFunctions/ReducibilityIdealsAndUltrafilterPatching/README.md
[RungeKuttaOrderTheoryAndBSeries]: ../RungeKuttaOrderTheoryAndBSeries/README.md
[SpanningTreesAndShortestPaths]: ../SpanningTreesAndShortestPaths/README.md
[SpecialFunctionsOrthogonalPolynomialsGeneral]:
  ../SpecialFunctionsOrthogonalPolynomialsGeneral/README.md
[SpecialFunctionsStruve]: ../SpecialFunctionsStruve/README.md
