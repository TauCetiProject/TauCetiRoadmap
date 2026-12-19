# Roadmap: Special Functions of Matrix Argument: Gauss and Confluent Functions of Matrix Argument

**Summary.** For real symmetric and complex Hermitian `m × m` matrices, both fields at once with
`θ = 1/2` or `1` and `r = θ(m − 1)`, this roadmap builds the theory of the Gauss function
`₂F₁(a, b; c; X)` and the confluent functions `₁F₁(a; c; X)` and `Ψ(a; c; X)` of matrix argument
beyond their power series. The Euler integral
`Γ_m(c)/(Γ_m(b) Γ_m(c − b)) ∫_(0<U<I) Δ(U)^(b−h) Δ(I − U)^(c−b−h) Δ(I − U^(1/2) X U^(1/2))^(−a) dU`
converges for `Re b, Re(c − b) > r`, is real-analytic on `X < I`, and agrees with the series on the
spectral ball, so it continues `₂F₁` to `X < I`; on `X < I` it satisfies Pfaff's and Euler's
transformations. The series converges absolutely at `X = I` exactly when `Re(c − a − b) > r` (for
real `a, b, c − b > r`), where its sum is Gauss's `Γ_m(c) Γ_m(c − a − b)/(Γ_m(c − a) Γ_m(c − b))`,
also the limit of the Euler integral at `I`. The transformations of Pfaff, Euler and Kummer hold for
the series for all upper parameters and every admissible lower parameter. As functions of the
eigenvalues, `₂F₁` and `₁F₁` are real-analytic and are the unique symmetric analytic solutions,
normalized at `0`, of their radial systems of second-order partial differential equations. The
second-kind function `Ψ(a; c; X) = Γ_m(a)⁻¹ ∫_(T>0) etr(−X T) Δ(T)^(a−h) Δ(I + T)^(c−a−h) dT`
(`X > 0`, `Re a > r`) is a confluent limit of `₂F₁`, satisfies the radial system of `₁F₁(a; c; ·)`
and the transformation `Ψ(a; c; X) = Δ(X)^(h−c) Ψ(a + h − c; 2h − c; X)`. For real `a, c − a > r`
the tail of `₁F₁` after degree `N` is at most `e^(tr X) (tr X)^(N+1)/(N + 1)!` at `X ≥ 0`, and `₁F₁`
has its two limits along the rays `±tX`; for real `a > r`, `Ψ(a; c; tX)` has the asymptotic
expansion in `1/t` whose coefficients are the formal `₂F₀(a, a + h − c; −X⁻¹)`. Finally the
calibrated Laplace approximation of Butler and Wood to `₁F₁` is defined through the unique root in
`(0, 1)` of its stationary equation, is exact at `0` and satisfies Kummer's relation exactly.

The roadmap is a synthesis of several sources: Muirhead for the real Euler integrals,
transformations, radial systems and the second-kind function, Faraut and Korányi for the Euler
integral, its continuation, the transformations and the Gauss sum on symmetric cones, Herz for
Kummer's transformation through Laplace transforms, and Butler and Wood for the calibrated
approximation. It consumes the series, its convergence, its Laplace and beta recurrences and its
confluence limits from HypergeometricFunctionsOfMatrixArgument, the zonal polynomials, their
binomial series and their beta and Laplace integrals from ZonalPolynomialsOfMatrixArgument, and the
gamma and beta integrals and Laplace transforms of the cone from
GammaBetaAndLaplaceIntegralsOnMatrixCones. The scalar functions at `m = 1` are those of
[SpecialFunctionsHypergeometric](../SpecialFunctionsHypergeometric/README.md) and
[SpecialFunctionsConfluent](../SpecialFunctionsConfluent/README.md).

## How to read the build

Layer 1 defines the Euler integral of `₂F₁`, proves its convergence, analyticity and agreement
with the series, and its Pfaff and Euler transformations on `X < I`. Layer 2 is the Gauss sum at
`I`: absolute convergence and value, divergence below the threshold, and the limit of the Euler
integral. Layer 3 proves the transformations of the series for all parameters: Pfaff and Euler
for `₂F₁` on the ball, Kummer for `₁F₁` everywhere. Layer 4 is the radial systems: analyticity of
the eigenvalue functions, the Gauss system with its uniqueness theorem, and the confluent system
with its uniqueness theorem. Layer 5 is the second-kind function: convergence, the
transformation, the confluence from `₂F₁` and its radial system. Layer 6 proves the truncation
bound, the two rays of `₁F₁` and the expansion of `Ψ`. Layer 7 is the calibrated Laplace
approximation.

The layers are in build order: each layer needs only earlier layers and the suppliers.

## Conventions

- **Field and carrier.** `𝕜` is `ℝ` or `ℂ` through `[RCLike 𝕜]`, `θ = d/2` is `theta 𝕜`. The
  carrier `Herm 𝕜 m`, the identity `idH`, the cone `posCone`, the interval `coneInterval`, the
  determinant `hdet`, the power `detPow`, the pairing `pairing`, the measure `coordVolume`, the
  inverse `hermInv`, the exponent `dimDivRank` (`h = 1 + θ(m − 1)`) and the gamma function
  `coneGamma`, with their dependencies `theta`, `coneDim`, `leadingMinor` and `coneGammaVec`, are
  those of GammaBetaAndLaplaceIntegralsOnMatrixCones (its *Conventions*), copied verbatim into
  `Suggested.lean`. `Δ(X)^a` is `detPow X a`, through the real logarithm of `Δ(X)`; it is used
  only at positive definite matrices. `r = θ(m − 1)` throughout.
- **Zonal polynomials.** `shapes`, `shapesUpTo`, `shiftedFactorial θ a κ = [a]_κ`, `zonalAtOne`,
  `sqrtConj X Y = X^(1/2) Y X^(1/2)` and `zonal 𝕜 κ X = C_κ(X)` (trace normalization, Jack
  parameter `1/θ`), with their dependencies, are those of ZonalPolynomialsOfMatrixArgument (its
  *Conventions*), copied verbatim.
- **Series.** `Admissible θ m B`, `hgWeight`, `SpecBound X ρ` (`−ρ I ≤ X ≤ ρ I`), `pfqTerm`,
  `pfq 𝕜 A B X` and `partialPFQ 𝕜 N A B X` are those of HypergeometricFunctionsOfMatrixArgument
  (its *Conventions*), copied verbatim; parameters are multisets of complex numbers, and
  `₂F₁(a, b; c; X)` is `pfq 𝕜 {a, b} {c} X`, `₁F₁(a; c; X)` is `pfq 𝕜 {a} {c} X`. "The spectral
  ball" is the set of `X` with `SpecBound X ρ` for some `ρ < 1`. Every theorem that evaluates
  `pfq` assumes an admissible lower parameter and an argument in the region of absolute
  convergence (HypergeometricFunctionsOfMatrixArgument §2.1), so that no `tsum` is a junk value.
- **The Euler integral.** `gaussEuler 𝕜 a b c X` is the normalized Euler integral of the summary,
  with exponent `−a` on `Δ(I − U^(1/2) X U^(1/2))` and Euler parameter `b`. It is read for
  `I − X` positive definite and `Re b, Re(c − b) > r`; then `I − U^(1/2) X U^(1/2)` is positive
  definite for every `U` in the interval and `Γ_m(b) Γ_m(c − b) ≠ 0`. "`X < I`" means
  `idH 𝕜 m - X ∈ posCone 𝕜 m`. The Pfaff argument `−X(I − X)⁻¹` is written
  `idH 𝕜 m - hermInv (idH 𝕜 m - X)`.
- **Eigenvalue functions and operators.** `eigFun 𝕜 A B x` is `pfq 𝕜 A B` at
  `TauCeti.selfAdjointDiagonal x`, the diagonal matrix with real entries `x : Fin m → ℝ`.
  `coordDeriv f i x` is the derivative of `t ↦ f (Function.update x i t)` at `xᵢ`.
  `gaussOp θ a b c f x i` and `kummerOp θ a c f x i` are the left sides minus the right sides of
  the `i`-th equations of the two radial systems, displayed in §4.2 and §4.3; their quotients by
  `xᵢ − xⱼ` are evaluated only at injective `x`.
- **Exponential of the trace.** `etr(X)` denotes `exp(tr X)` (Muirhead's notation); it is not the
  `exp(−tr X)` that GammaBetaAndLaplaceIntegralsOnMatrixCones and ZonalPolynomialsOfMatrixArgument
  write `etr X`, and it does not occur in `Suggested.lean`.
- **The second kind.** `psi 𝕜 a c X` is `Γ_m(a)⁻¹` times the cone integral of the summary,
  through `Real.exp (-pairing X T)`; it is read for `X > 0` and `Re a > r` (§5.1).
- **The calibrated approximation.** `saddleRoot a c x = 2a/((c − x) + √((c − x)² + 4ax))`;
  for `0 < a < c` the radicand is `(x + 2a − c)² + 4a(c − a) > 0` and the denominator is
  positive. `laplaceApprox a c x` is Butler and Wood's uncalibrated `L(x)` and
  `butlerWood a c x = L(x)/L(0)`, both functions of a real vector `x : Fin m → ℝ`; the
  approximation is to `₁F₁(a; c; diag(x))` for real symmetric matrices.
- **Junk values.** Bochner integrals over the interval and the cone are evaluated with an
  integrability conjunct or under the hypotheses of §1.1 and §5.1, which prove integrability;
  `x / 0 = 0` is relied on in one place only, the Gauss sum of §2.1, where `Γ_m(c − a) = 0` or
  `Γ_m(c − b) = 0` in Mathlib's convention (`Complex.Gamma_neg_nat_eq_zero`) at exactly the
  parameters where `1/Γ_m` vanishes and the sum is `0`.
- **Coverage.** `Suggested.lean` states the headlines that carry a Lean name, each with every
  conclusion attached to it here; it is not an exhaustive acceptance test, and the corollaries
  and comparisons stated in prose are targets of the same standing. They are the tube
  continuation (§1.1; it needs the tube and the logarithm of
  GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1), the uniqueness of the continuation (§1.1; the
  identity theorem), the bound and the large negative argument (§2.2; the domination of the limit
  route, and Pfaff composed with the limit), the uniform convergence in the parameters (§3.1; a
  lemma of the routes), Tricomi's function and the two values of `Ψ` (§5.1; a comparison at
  `m = 1` and two instances of supplier integrals), and the printed form of the Butler–Wood
  approximation (§7.2; an algebraic identity).

## Layer 1: the Euler integral of `₂F₁`

### 1.1 Convergence, analyticity and agreement with the series

- **Euler integral** (`analyticOnNhd_gaussEuler`): for every `a` and `Re b, Re(c − b) > r`, the
  integrand of `gaussEuler 𝕜 a b c X` is integrable on `0 < U < I` for every `X < I`, the
  function `gaussEuler 𝕜 a b c` is real-analytic on `{X < I}` (adaptation of Faraut–Korányi,
  Proposition XV.3.2, p. 330, who prove convergence at `0 < X < I`), and it equals
  `₂F₁(a, b; c; X)` on the spectral ball. The last conjunct is not owned here: it is the
  instance `A = {a}`, `B = ∅` of HypergeometricFunctionsOfMatrixArgument §4.2 combined with
  ZonalPolynomialsOfMatrixArgument §5.3 (Muirhead, Theorem 7.4.2, (5), p. 264, for `θ = 1/2`),
  restated in Lean as the link between `gaussEuler` and `pfq`.
- **Continuation to the tube** (prose): with the holomorphic logarithm of
  GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1 in place of `detPow`, the Euler integral is
  holomorphic on the tube `{X + iY : X < I}` (Faraut–Korányi, Proposition XV.3.3, p. 330: after
  `U ↦ U⁻¹` the factor `Δ(V − Z)^(−a)` is holomorphic in `Z` for each `V > I`).
- **Uniqueness of the continuation** (prose): `{X < I}` is convex, so a real-analytic function on
  it that agrees with `₂F₁` on the spectral ball is `gaussEuler 𝕜 a b c` there.

*Proof route.* Integrability: for `X < I` with `μ = λ_min(I − X) > 0` and `U` in the interval,
`I − U^(1/2) X U^(1/2) = (I − U) + U^(1/2)(I − X)U^(1/2) ≥ (I − U) + μ U ≥ min(1, μ) I`, so the last
factor is bounded, and the weight `Δ(U)^(b−h) Δ(I − U)^(c−b−h)` is integrable by the beta integral
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2, integrability conjunct). Analyticity: on a
neighbourhood of `X₀ < I` the same lower bound is uniform, `X ↦ Δ(I − U^(1/2) X U^(1/2))^(−a)` is
the exponential of `−a` times a logarithm of a polynomial bounded below, hence real-analytic with
derivatives dominated uniformly in `U`; differentiate under the integral
(`hasDerivAt_integral_of_dominated_loc_of_deriv_le`) and bound the Taylor coefficients by Cauchy
estimates on a complex polydisc of the coordinates of `X`. On the ball:
HypergeometricFunctionsOfMatrixArgument §4.2 with `A = {a}`, `B = ∅`, Euler parameters `b` and
`c − b`, gives the beta transform of `₁F₀(a; U^(1/2) X U^(1/2))`, which is
`Δ(I − U^(1/2) X U^(1/2))^(−a)` by ZonalPolynomialsOfMatrixArgument §5.3; the factor
`Γ_m(b) Γ_m(c − b)/Γ_m(c)` cancels the normalization.

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2, §4.1; ZonalPolynomialsOfMatrixArgument
§5.3; HypergeometricFunctionsOfMatrixArgument §4.2; Mathlib
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`, `Convex.isPreconnected`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**
- `m = 2`, `a = 0.7 + 0.3i`, `X = diag(0.3, −0.2)`: real field, `b = 2.5`, `c = 5`, quadrature in
  the coordinates `(U₁₁, U₁₂, U₂₂)` gives `1.0507547744 + 0.0233548101i`, and the zonal series
  through degree 60 gives the same ten digits; complex field, `b = 3`, `c = 6`, quadrature in
  `(U₁₁, |U₁₂|, U₂₂)`: `1.0493572744 + 0.0226351450i` against `1.0493572745 + 0.0226351451i`.
- Beyond the ball, `X = diag(0.4, −1.6)`: the Euler integral is `0.7854107212 − 0.0750515818i`
  (`ℝ`) and `0.7776498506 − 0.0779890923i` (`ℂ`); the Pfaff form
  `Δ(I − X)^(−b) ₂F₁(c − a, b; c; −X(I − X)⁻¹)`, by the series through degree 60 at the Pfaff
  argument `diag(−0.667, 0.615)`, is `0.7854107213 − 0.0750515819i` and
  `0.7776498509 − 0.0779890925i`.
- Negative control: the scalar exponents `b − 1`, `c − b − 1` in place of `b − h`, `c − b − h`
  (real field, same normalization) give `0.186729 + 0.004093i`, not the series value.
- `m = 1`: `gaussEuler` is Euler's integral
  `Γ(c)/(Γ(b)Γ(c − b)) ∫₀¹ u^(b−1)(1 − u)^(c−b−1) (1 − ux)^(−a) du`
  (SpecialFunctionsHypergeometric §1.1).

### 1.2 Pfaff and Euler transformations of the integral

- **Pfaff** (`gaussEuler_pfaff`): for `Re b, Re(c − b) > r` and `X < I`,
  `gaussEuler 𝕜 a b c X = Δ(I − X)^(−a) gaussEuler 𝕜 a (c − b) c (−X(I − X)⁻¹)`
  (Faraut–Korányi, Proposition XV.3.4 (i), pp. 330–331; Muirhead, Theorem 7.4.3, (7), p. 265).
- **Euler** (`gaussEuler_euler`): under the same hypotheses,
  `gaussEuler 𝕜 a b c X = Δ(I − X)^(c−a−b) gaussEuler 𝕜 (c − a) (c − b) c X` (Faraut–Korányi,
  Proposition XV.3.4 (ii), p. 330).

Both sides are read under the same hypotheses: the Euler parameter of the right side is `c − b`,
with `Re(c − (c − b)) = Re b`, and `−X(I − X)⁻¹ < I` because `(I − X)⁻¹ > 0`.

*Proof route.* Pfaff, following Faraut–Korányi on p. 331: for `0 < X < I` write `X = W²` and
substitute `U ↦ I − U`; the identity `I − W(I − U)W = (I − X)^(1/2)(I + V U V)(I − X)^(1/2)` with
`V = W(I − X)^(−1/2)`, together with the determinant interchange
`Δ(I + V U V) = Δ(I + U^(1/2) V² U^(1/2))` (GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2) and
`V² = X(I − X)⁻¹`, gives the identity on `0 < X < I`; both sides are real-analytic on `{X < I}`
(§1.1), which is convex, so the identity theorem extends it.

Euler, first for `Re a, Re(c − a) > r` as well. Exchange of the first two arguments: when both `a`
and `b` are in the Euler range, `gaussEuler 𝕜 a b c = gaussEuler 𝕜 b a c` on the ball by §1.1 (the
series is symmetric in its upper parameters), hence on `{X < I}` by the identity theorem. Apply
Pfaff to get `Δ(I − X)^(−a) gaussEuler 𝕜 a (c − b) c Y` with `Y = −X(I − X)⁻¹`, exchange to
`gaussEuler 𝕜 (c − b) a c Y` (Euler parameters `c − b` and `a`), apply Pfaff again, which gives
`Δ(I − Y)^(b−c) gaussEuler 𝕜 (c − b) (c − a) c X` because `−Y(I − Y)⁻¹ = X` and `I − Y = (I − X)⁻¹`,
and exchange once more to `gaussEuler 𝕜 (c − a) (c − b) c X`. Then every `a`: for fixed `X < I`, `b`
and `c`, both sides are entire in `a`. The integrand of `gaussEuler` is
`exp(−a log Δ(I − U^(1/2) X U^(1/2)))` times the weight, and `log Δ(I − U^(1/2) X U^(1/2))` lies
between `m log min(1, μ)` and `m log(1 + ‖X‖)` uniformly in `U` (§1.1), so differentiation in `a`
under the integral is dominated (`hasDerivAt_integral_of_dominated_loc_of_deriv_le`); on the right
side `a` enters through `Δ(I − X)^(c−a−b)` and the first argument `c − a`. The two sides agree on
the open strip `r < Re a < Re c − r`, which is nonempty because `Re c = Re b + Re(c − b) > 2r`, and
the identity theorem on `ℂ` extends the identity to every `a`.

*Needs:* §1.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2; Mathlib
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- The second Check of §1.1 is the Pfaff identity at `X = diag(0.4, −1.6)`, beyond the ball, in
  the form with `b` and `c − a` exchanged.
- `m = 1`: the scalar Pfaff and Euler transformations (SpecialFunctionsHypergeometric §5.1).
- Negative control: keeping `b` in place of `c − b` on the right side of Pfaff at
  `x = (0.3, −0.2)`, `a = 0.7 + 0.2i`, `b = −0.3`, `c = 0.8`, real field, gives
  `1.188359 + 0.049455i` against `₂F₁ = 0.9610901239 − 0.0188262100i`.

## Layer 2: the Gauss sum at the identity

### 2.1 Convergence and value

- **Gauss sum** (`hasSum_gauss_one`): for every `a`, `b` and admissible `c` with
  `Re(c − a − b) > r`, the series `₂F₁(a, b; c; I)` converges absolutely, with sum
  `Γ_m(c) Γ_m(c − a − b)/(Γ_m(c − a) Γ_m(c − b))` (Faraut–Korányi, Proposition XV.3.5 (i),
  p. 331, for the value as a limit in the Euler range; the series form and the parameter range are
  an adaptation with the route below).
- **Necessity of the excess** (`not_summable_gauss_one`): for `m ≥ 1` and real `a, b, c − b > r`
  with `c − a − b ≤ r`, the series at `I` diverges (adaptation; its terms are positive). At
  `m = 0` the series has one term and the statement would be false.

The threshold is `r`, not `0`: for real parameters the one-row terms `κ = (k, 0, …, 0)` of the
series at `I` are of order `k^(a + b − c − 1 + r)` (route below). The whole degree-`k` part has
this order at the parameters of the Checks below, but not for all parameters: at `a = b = c = 3`,
`m = 2`, it is `(6)_k/k!` in both fields (HypergeometricFunctionsOfMatrixArgument §1.3), of order
`k⁵`.

*Proof route.* Absolute convergence: `C_κ(I)/|κ|!` is a ratio of products of shifted factorials
(`zonalAtOne`, hook products), and `[a]_κ [b]_κ/[c]_κ` is a product over rows of quotients of
shifted factorials; the Gamma-ratio asymptotics `Γ(x + n)/Γ(y + n) ∼ n^(x−y)`
(`Complex.GammaSeq_tendsto_Gamma`, with `Complex.Gamma_add_nat_div_Gamma_eq` for the passage from
shifted factorials to Gamma quotients) bound each term by a constant times a product of powers of
`1 + κᵢ` and `1 + κᵢ − κⱼ`, uniformly for parameters in a compact set; rows where `a − θ i` or
`b − θ i` is a nonpositive integer contribute finitely many nonzero factors and are handled first.
The resulting majorant is summable over partitions exactly when `Re(c − a − b) > r`. Value: first
for real `a, b > r`, `c − b > r`, `c − a − b > r`, where the coefficients are positive; integrate
the binomial series of `Δ(I − U)^(−a)` (ZonalPolynomialsOfMatrixArgument §5.3) term by term against
the beta weight (Tonelli for sums, `MeasureTheory.integral_tsum_of_summable_integral_norm`),
evaluate each term by ZonalPolynomialsOfMatrixArgument §5.5 at `Y = I`, and evaluate the integral
`∫ Δ(U)^(b−h) Δ(I − U)^(c−a−b−h) dU` by the beta integral (GammaBetaAndLaplaceIntegralsOnMatrixCones
§3.2). Both sides are holomorphic in each of `a`, `b`, `c` on the parameter set (the series by the
bound above, locally uniform in the parameters, and `differentiableOn_tsum_of_summable_norm`; the
right side because `1/Γ` is entire and `Γ_m(c)` has its poles exactly at the non-admissible `c`).
Continue one variable at a time, each time from a real interval
(`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`). For real `b`, `c` of the real range, `c`
is admissible because `c > 3r` and the non-admissible points `θ i − n` are at most `r`; continue
in `a` over the half-plane `Re a < c − b − r`. Then, for complex `a` and real `c` large enough,
continue in `b` over the half-plane `Re b < c − Re a − r`. Finally, for complex `a` and `b`,
continue in `c` from the real ray where the identity is known over
`{c : Re(c − a − b) > r}` minus the non-admissible points; these are real and only finitely
many lie in the half-plane, so the domain is path connected: its parts above and below the real
axis are convex, and each remaining real point is joined to both by a short vertical segment. In
Mathlib's convention `Γ(−n) = 0`, so the quotient takes the value `0` exactly where `1/Γ_m(c − a)`
or `1/Γ_m(c − b)` vanishes. Necessity, for `m ≥ 1`: the terms are positive, and the one-row terms
`κ = (k, 0, …, 0)` alone are `(a)_k (b)_k/(c)_k · C_(k)(I)/k!` with `C_(k)(I) = (mθ)_k/(θ)_k`, of
order `k^(a + b − c + r − 1)`, whose sum over `k` diverges when `c − a − b ≤ r`.

*Needs:* ZonalPolynomialsOfMatrixArgument §5.3, §5.5; GammaBetaAndLaplaceIntegralsOnMatrixCones
§3.2; Mathlib `Complex.GammaSeq_tendsto_Gamma`, `Complex.Gamma_add_nat_div_Gamma_eq`,
`Complex.Gamma_neg_nat_eq_zero`, `MeasureTheory.integral_tsum_of_summable_integral_norm`,
`differentiableOn_tsum_of_summable_norm`, `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`.

**Checks.**
- `m = 2`, partial sums of the degree parts through `k = 6000` plus a fitted power tail, against the
  Gamma quotient: real field, `(a, b, c) = (0.3 + 0.2i, −0.4, 3.7)`:
  `0.9234771193 − 0.0517665503i` on both sides; `(1.2, 0.9, 5.6 + 0.5i)`:
  `1.7539828466 − 0.1336766603i`; `(−1.3, −1.6, 0.4)`, outside every Euler range: `−144.2293217980`;
  complex field, `(0.3 + 0.2i, −0.4, 3.9)`: `0.9206935455 − 0.0537637083i`;
  `(1.2, 1.4, 6.1 + 0.5i)`: `2.4291782385 − 0.3073539438i`; `(−1.3, −1.6, 0.5)`: `−21.5531794918`.
- The pole convention: `a = c = 2.5`, `b = −2.2`, both fields: the series sums to `0`
  (it is `₁F₀(−2.2; I) = Δ(0)^(2.2)`), and the quotient is `0` because `Γ_m(0)` has a pole.
- Exponent of the degree parts, fitted between `k = 2000` and `4000`: real field,
  `(0.6, 0.7, 1.6)`: `−0.7997` against `a + b − c − 1 + r = −0.8`, so the series diverges
  although `c − a − b = 0.3 > 0`; at `c − a − b = r` exactly, `−0.9997` against `−1`
  (divergent); complex field, `(0.6, 0.7, 1.6)`: `−0.2999` against `−0.3`.
- Negative control: the scalar threshold `Re(c − a − b) > 0` accepts the first case of the
  previous Check, where the series diverges.
- `m = 1`: Gauss's sum (SpecialFunctionsHypergeometric §4.2).

### 2.2 The limit at the identity

- **Limit of the Euler integral** (`tendsto_gaussEuler_one`): for `Re b, Re(c − b) > r` and
  `Re(c − a − b) > r`, `gaussEuler 𝕜 a b c X` tends to the Gauss sum of §2.1 as `X → I` within
  `{X < I}` (Faraut–Korányi, Proposition XV.3.5 (i), pp. 331–332).
- **Bound** (prose): under the same hypotheses `gaussEuler 𝕜 a b c` is bounded on `0 < X < I`
  (Faraut–Korányi, Proposition XV.3.5 (i), p. 331).
- **Large negative argument** (prose): for `Re b, Re(c − b) > r` and `Re(b − a) > r`,
  `Δ(I + Z)^a gaussEuler 𝕜 a b c (−Z) → Γ_m(c) Γ_m(b − a)/(Γ_m(c − a) Γ_m(b))` as the smallest
  eigenvalue of `Z > 0` tends to `∞` (Faraut–Korányi, Proposition XV.3.5 (ii), pp. 331–332, from
  (i) and Pfaff, corrected: the source states it as `‖Z‖ → ∞` in the cone, which is not enough;
  see the Checks).

*Proof route.* Faraut–Korányi, p. 332: for `0 < X < I` and `U` in the interval,
`Δ(I − U) ≤ Δ(I − U^(1/2) X U^(1/2)) ≤ 1`, so the integrand is dominated by
`Δ(U)^(Re b − h) Δ(I − U)^(δ − h)` with `δ = Re(c − a − b)` if `Re a ≥ 0` and `δ = Re(c − b)` if
`Re a ≤ 0`, integrable by the beta integral; dominated convergence gives the limit
`Γ_m(c)/(Γ_m(b) Γ_m(c − b)) ∫ Δ(U)^(b−h) Δ(I − U)^(c−a−b−h) dU`, the Gauss sum by
GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2. Matrices near `I` are positive definite, so the
limit within `{X < I}` is the limit within `0 < X < I`. Large negative argument: by Pfaff (§1.2)
`Δ(I + Z)^a gaussEuler 𝕜 a b c (−Z) = gaussEuler 𝕜 a (c − b) c (Z(I + Z)⁻¹)`, whose limit at `I` is
the Gauss sum for the parameters `(a, c − b; c)`, with excess `Re(b − a) > r`, and `Z(I + Z)⁻¹ → I`
exactly when the smallest eigenvalue of `Z` tends to `∞`; the limit of the first statement applies.

*Needs:* §1.1, §1.2; GammaBetaAndLaplaceIntegralsOnMatrixCones §3.2; Mathlib
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

**Checks.**
- The cases of §2.1 inside the Euler range (`(1.2, 0.9, 5.6 + 0.5i)` real, `(1.2, 1.4, 6.1 + 0.5i)`
  complex) are values of this limit.
- `m = 1`: the scalar limit `₂F₁(a, b; c; x) → Γ(c)Γ(c − a − b)/(Γ(c − a)Γ(c − b))` as `x → 1⁻`
  (SpecialFunctionsHypergeometric §4.2).
- Large negative argument, `m = 2`, real field, `(a, b, c) = (0.7, 3, 5)`, through the Pfaff
  form: along `Z = tI` the argument is `sI`, `s = t/(1 + t)`,
  and the series is summed in closed form by degree through `k = 8000`, so the values are limits:
  `2.240710, 2.662757, 2.735539` at `t = 10, 100, 1000`, tending to
  `Γ_m(c) Γ_m(b − a)/(Γ_m(c − a) Γ_m(b)) = 2.744840` (`2.744838` at `s = 1` through `k = 8000`).
- Negative control (the source's condition `‖Z‖ → ∞`): along `Z = diag(t, 1)` the argument
  tends to `diag(1, 1/2)`; the degree-90 partial sums at `t = 10, 100, 1000` are
  `1.754619, 1.886177, 1.904643`, and at `diag(1, 1/2)` the partial sums through degree 50, 70, 90
  are `1.905878, 1.906539, 1.906799`, with the fitted tail `C N^(−2.15)` extrapolating to
  `₂F₁(0.7, 2; 5; diag(1, 1/2)) ≈ 1.9072`, not `2.744840`.
- Negative control: without `Re(c − a − b) > r` the limit fails: at real `(0.6, 0.7, 1.6)`,
  `m = 2`, real field, the positive series diverges at `I` (§2.1), and by monotone convergence
  `gaussEuler` tends to `+∞` along `tI`, `t → 1⁻`.

## Layer 3: transformations of the series

### 3.1 Pfaff and Euler

- **Uniform convergence in the parameters** (prose): for `p ≤ q + 1`, a compact set of upper
  parameters, a compact set of admissible lower parameters and `ρ < 1` (any `ρ` when `p ≤ q`), the
  series of the suprema of `‖pfqTerm 𝕜 A B κ X‖` over the parameters and over `SpecBound X ρ`
  converges (adaptation of HypergeometricFunctionsOfMatrixArgument §2.1, whose bounds are for
  fixed parameters).
- **Pfaff** (`pfq_pfaff`): for all `a`, `b`, admissible `c` and `SpecBound X ρ` with `ρ < 1/2`,
  `₂F₁(a, b; c; X) = Δ(I − X)^(−a) ₂F₁(a, c − b; c; −X(I − X)⁻¹)` (Muirhead, Theorem 7.4.3, (7),
  p. 265).
- **Euler** (`pfq_euler`): for all `a`, `b`, admissible `c` and `X` in the spectral ball,
  `₂F₁(a, b; c; X) = Δ(I − X)^(c−a−b) ₂F₁(c − a, c − b; c; X)` (Muirhead, Theorem 7.4.3, (7),
  p. 265).

The bound `ρ < 1/2` puts the Pfaff argument, whose eigenvalues are `−xᵢ/(1 − xᵢ)`, in the ball.

The uniform convergence is a statement about the series of HypergeometricFunctionsOfMatrixArgument
and extends its §2.1 (Layer 2 of that roadmap) from fixed parameters to compact sets of parameters
by the same factor-by-factor comparison; it is stated here because the continuation of identities
in the parameters, in this layer and in §4.2, is where it is used.

*Proof route.* Uniform convergence, for parameters with `|a| ≤ α` for every upper `a` and lower
parameters in a compact set `K` of admissible values, at distance `δ > 0` from the non-admissible
points `θ i − j` and with `|b| ≤ β` on `K`. Put `γ = α + 2r` and `c′ = r + 1`. Upper parameters:
each factor obeys `|a − θ i + j| ≤ γ − θ i + j`, so `|[a]_κ| ≤ [γ]_κ`. Lower parameters, factor by
factor against `c′ − θ i + j ≥ 1 + j`: for `j ≥ J = ⌈β + r⌉ + 1`, `|b − θ i + j| ≥ j − β − r`, so
`(c′ − θ i + j)/|b − θ i + j| ≤ 1 + (c′ + β + r)/(j − β − r)`, and the product over
`J ≤ j < κᵢ` is at most `C (1 + κᵢ)^(c′+β+r)` (compare `Σ 1/(j − β − r)` with `log(1 + κᵢ)`);
each of the at most `m J` factors with `j < J` is at most `(c′ + J)/δ`. Hence
`[c′]_κ ≤ P(|κ|) |[b]_κ|` with `P(k) = C_K (1 + k)^(m(c′+β+r))`, uniformly on `K`. In the same way
`[γ]_κ/[c′]_κ ≤ (e (1 + |κ|))^(m|γ − c′|)`, and `[c′]_κ ≥ ∏ᵢ κᵢ! ≥ |κ|!/m^|κ|`. With
`|C_κ(X)| ≤ C_κ(I) ρ^|κ|` on `SpecBound X ρ` (ZonalPolynomialsOfMatrixArgument §3.3), pair each
upper parameter with a lower one. For `p ≤ q` the degree-`k` suprema sum to at most
`P̃(k) (m^k/k!)^(q−p) (m ρ)^k/k!` (trace normalization `Σ_(|κ|=k) C_κ(I) = m^k`,
ZonalPolynomialsOfMatrixArgument §4.2); for `p = q + 1` the unpaired upper parameter leaves
`[γ]_κ`, and `Σ_(|κ|=k) [γ]_κ C_κ(I)/k! = (m γ)_k/k!` (HypergeometricFunctionsOfMatrixArgument
§1.3) gives at most `P̃(k) (m γ)_k ρ^k/k!`, of order `P̃(k) k^(mγ−1) ρ^k`, summable for `ρ < 1`.
Here `P̃` is a polynomial depending only on the compact sets; a bound `|b − θ i + j| ≥ (j + 1)/4`
alone would give a factor `4^|κ|` instead and the region `ρ < 1/4` only.

The identities. For `Re b, Re(c − b) > r` both identities are §1.2 restricted to the ball by
§1.1. For fixed `X`, both sides of each identity are holomorphic in `b ∈ ℂ` and in `c` on the
admissible set: the series converges locally uniformly in the parameters by the first statement
(`differentiableOn_tsum_of_summable_norm`).
Fix `a` and `c` with `Re c > 2r`; the identity holds on the open strip `r < Re b < Re c − r`,
hence for every `b`. Then fix `a`, `b`; the identity holds for `Re c > 2r`, and the admissible
set is connected (`Set.Countable.isPathConnected_compl_of_one_lt_rank`), hence for every
admissible `c`. The parameter `a` needs no continuation.

*Needs:* §1.1, §1.2; ZonalPolynomialsOfMatrixArgument §3.3, §4.2;
HypergeometricFunctionsOfMatrixArgument §1.3, §2.1; Mathlib
`differentiableOn_tsum_of_summable_norm`, `Set.Countable.isPathConnected_compl_of_one_lt_rank`,
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`.

**Checks.**
- Uniform convergence, `m = 2`, lower parameter in the disc `|b − 0.25| ≤ 0.2` (`δ = 0.05`),
  suprema on its boundary: `log([c′]_κ/min |[b]_κ|)/log(1 + |κ|)`
  decreases with `|κ|` (one row: `2.008` at `|κ| = 250` to `1.822` at `4000` (`ℝ`), `2.487` to
  `2.308` (`ℂ`); two equal rows: `3.325` to `3.184`, `4.492` to `4.296`), within the route's
  exponent `m(c′ + β + r)`, so the factor is polynomial.
- Uniform convergence at `ρ = 0.99`, `a₁ = 0.7 + 0.2i`, `a₂ = 1.3`: the degree sums of the suprema
  of the `₂F₁` terms at `I` times `ρ^k` peak between `k = 100` and `800` and fall to `4.4 · 10⁻⁴`
  (`ℝ`) and `1.1 · 10⁻³` (`ℂ`) at `k = 3200`; the partial sums through `k = 2400` and `3200` agree
  to six digits (`9.128888 · 10⁸` and `2.060747 · 10⁹`).
- `m = 2`, `x = (0.3, −0.2)`, series through degree 60:
  `(a, b, c) = (0.7 + 0.2i, −0.3, 0.8)`, outside the Euler range: `₂F₁`, its Pfaff form and its
  Euler form are all `0.9610901239 − 0.0188262100i` (`ℝ`) and `0.9475224712 − 0.0042999756i`
  (`ℂ`); `(1.1, 2.4, 0.35 − 0.5i)`: `2.0927968030 + 1.8642573521i` (`ℝ`) and
  `1.4385197626 + 1.6561975240i` (`ℂ`).
- Negative control: the Pfaff form with `b` unchanged gives `1.188359 + 0.049455i` (`ℝ`) and
  `1.172330 + 0.066026i` (`ℂ`) in the first case.
- `m = 1`: the scalar transformations (SpecialFunctionsHypergeometric §5.1).

### 3.2 Kummer

- **Kummer** (`pfq_kummer`): for all `a`, admissible `c` and every self-adjoint `X`,
  `₁F₁(a; c; X) = etr(X) ₁F₁(c − a; c; −X)` (Muirhead, Theorem 7.4.3, (6), p. 265; Herz, (2.8),
  p. 488).
- **Euler integral of `₁F₁`** (prose, consumed): for `Re a, Re(c − a) > r` and every `X`,
  `₁F₁(a; c; X) = Γ_m(c)/(Γ_m(a) Γ_m(c − a)) ∫_(0<U<I) etr(U^(1/2) X U^(1/2))`
  `Δ(U)^(a−h) Δ(I − U)^(c−a−h) dU` is HypergeometricFunctionsOfMatrixArgument §4.2 with `A = B = ∅`,
  read with `₀F₀ = etr` (HypergeometricFunctionsOfMatrixArgument §2.2) (Muirhead, Theorem 7.4.2,
  (4), p. 264; Herz, (2.9), p. 488).

*Proof route.* In the range `Re a, Re(c − a) > r`, substitute `U ↦ I − U` in the Euler integral
of `₁F₁`: `etr(X) etr(−(I − U)^(1/2) X (I − U)^(1/2))` has the trace of
`X − (I − U)^(1/2) X (I − U)^(1/2)`, which equals `tr(U X)`, and the weights exchange `a` and
`c − a`. Extend to all `a` and admissible `c` as in §3.1: both sides are entire in `a` and
holomorphic in `c` on the admissible set, the series converging locally uniformly in the
parameters for `p ≤ q` (§3.1, first statement).

*Needs:* §3.1; HypergeometricFunctionsOfMatrixArgument §2.2, §4.2; Mathlib
`differentiableOn_tsum_of_summable_norm`, `Set.Countable.isPathConnected_compl_of_one_lt_rank`.

**Checks.**
- `m = 2`, `X = diag(1.2, −0.7)`, series through degree 60: `(a, c) = (0.6 + 0.3i, 0.3)`:
  both sides `3.6320753899 + 5.3179128032i` (`ℝ`), `2.7917935066 + 2.2219317306i` (`ℂ`);
  `(−1.4, 0.9 + 0.4i)`: `−0.4182006305 + 2.3975651271i` (`ℝ`), `2.2602240194 + 2.7080287060i`
  (`ℂ`).
- Negative control: `etr(X) ₁F₁(a; c; −X)`, with `a` unchanged, gives `1.936214 + 3.069302i`
  (`ℝ`) in the first case.
- `m = 1`: the scalar Kummer transformation, which Tau Ceti proves for Mathlib's regularized
  function.

## Layer 4: the radial systems

### 4.1 Analyticity of the eigenvalue functions

- **Analyticity** (`analyticOnNhd_eigFun`): for admissible `B`, `eigFun 𝕜 A B` is real-analytic
  on `ℝ^m` when `p ≤ q`, and on `{x : |xᵢ| < 1 for all i}` when `p = q + 1` (adaptation).

*Proof route.* The monomial coefficients of `C_κ(diag(x))` are nonnegative
([JackIntegralTransforms](../JackIntegralTransforms/README.md) §1.1a), so
`|C_κ(diag(z))| ≤ C_κ(diag(|z|))` for complex `z` in the polynomial extension; the series of
HypergeometricFunctionsOfMatrixArgument §2.1 at `diag(|z|)` dominates the series at `z`, so the
expansion in monomials converges absolutely on the complex polydisc where `diag(|z|)` is in the
region of convergence, and the sum is analytic there.

*Needs:* JackIntegralTransforms §1.1a; ZonalPolynomialsOfMatrixArgument §4.1;
HypergeometricFunctionsOfMatrixArgument §2.1.

**Checks.**
- `m = 1`: `eigFun 𝕜 {a, b} {c}` is the scalar `₂F₁`, analytic on `(−1, 1)` and not beyond for
  non-terminating parameters (HypergeometricFunctionsOfMatrixArgument §2.3).
- `m = 2`: the exact derivatives of the truncated series satisfy the systems of §§4.2–4.3 to
  `10⁻¹⁵`, which tests the derivatives of `eigFun`.
- Negative control: the real field and the complex field give different functions:
  `₁F₁(0.6 + 0.3i; 0.3; diag(1.2, −0.7))` is `3.6320753899 + 5.3179128032i` for `ℝ` and
  `2.7917935066 + 2.2219317306i` for `ℂ`.

### 4.2 The Gauss system

The `i`-th equation of the Gauss system, at `x` with distinct entries, is
`xᵢ(1 − xᵢ) fᵢᵢ + [c − r − (a + b + 1 − r) xᵢ] fᵢ`
`+ θ Σ_(j≠i) (xᵢ(1 − xᵢ) fᵢ − xⱼ(1 − xⱼ) fⱼ)/(xᵢ − xⱼ) = a b f`,
with `fᵢ = coordDeriv f i`; `gaussOp θ a b c f x i` is its left side minus its right side.

- **The series** (`gauss_system`): for all `a`, `b` and admissible `c`, `eigFun 𝕜 {a, b} {c}`
  satisfies the system at every injective `x` with `|xᵢ| < 1` (Muirhead, Theorem 7.5.5, (28),
  p. 274, for `θ = 1/2`; Faraut–Korányi, Theorem XV.3.13, p. 340, for general `θ`, with the
  misprint noted below).
- **The Euler integral** (`gaussEuler_system`): for `Re b, Re(c − b) > r`,
  `x ↦ gaussEuler 𝕜 a b c (diag(x))` satisfies the system at every injective `x` with `xᵢ < 1`.
- **Uniqueness** (`eq_eigFun_of_gauss_system`): for admissible `c`, a function `f` that is
  real-analytic on a ball `‖x‖ < ε ≤ 1`, symmetric under permutations of the coordinates, with
  `f(0) = 1`, and satisfies the system at the injective points of the ball, equals
  `eigFun 𝕜 {a, b} {c}` on the ball (Muirhead, Theorem 7.5.5, p. 274, proof pp. 274–277, for
  `θ = 1/2`; for general `θ` the route below, which differs from Muirhead's; Faraut–Korányi,
  p. 340, credit the general case to Yan).

Faraut and Korányi (Theorem XV.3.13, p. 340, with their `r` the rank `m` and `d = 2θ`) write the
system with an extra term `−(d/2) Σ_k λ_k ∂F/∂λ_k` and print `α + β − r d/2` where
`α + β + 1 − r d/2` is meant; with the `+1` their system is equivalent to the one stated here,
and without it, at rank one, it is the hypergeometric equation without its `+1`, which the series
does not satisfy (Check below).

*Proof route.* Write the operator as `L₋ − L₀ − a b`, where
`L₋ f = xᵢ fᵢᵢ + (c − r) fᵢ + θ Σ_(j≠i)(xᵢ fᵢ − xⱼ fⱼ)/(xᵢ − xⱼ)` lowers degrees by one and
`L₀ f = xᵢ² fᵢᵢ + (a + b + 1 − r) xᵢ fᵢ + θ Σ_(j≠i)(xᵢ² fᵢ − xⱼ² fⱼ)/(xᵢ − xⱼ)` preserves them.

The series, following Faraut–Korányi, pp. 337–340 (their proof of Theorems XV.3.9 and XV.3.13). The
summed equation alone does not suffice: for `m ≥ 2` the sum of the `L₋⁽ⁱ⁾` has a kernel (see the
uniqueness route), so the individual equations are obtained from a system on the whole carrier.
Notation on `V = Herm 𝕜 m`: `(x|y) = Re tr(x y)`, `e = I`, `d = 2θ`, `P(x) y = x y x`,
`P(u, v) x = (u x v + v x u)/2`, `u ∘ v = (u v + v u)/2`; for a function `F` on `V` and an
orthonormal basis `(e_α)` of `V`, `∂F/∂x = Σ_α ∂_α F e_α` (the gradient),
`P(∂/∂x) x F = Σ_(α,β) ∂_α ∂_β F P(e_α, e_β) x` and `(∂/∂z)² F = Σ_(α,β) ∂_α ∂_β F e_α ∘ e_β`.
1. Bessel system: for `A` invertible and `f(x) = ₀F₁(; c; A x A*)`,
   `P(∂/∂x) x f + c ∂f/∂x = f A* A` (Faraut–Korányi, Theorem XV.2.6, in the form of p. 339). For
   `A = I`: the Laplace transform `ℒf(y) = ∫_(x>0) exp(−(y|x)) f(x) Δ(x)^(c−h) dx` is
   `Γ_m(c) Δ(y)^(−c) exp(tr y⁻¹)` (HypergeometricFunctionsOfMatrixArgument §4.1 with `A = ∅`,
   `B = {c}`, for real `c > r`); integration by parts gives
   `ℒ(P(∂/∂x) x f + c ∂f/∂x)(y) = −(P(y) ∂/∂y + c y) ℒf(y)` (Faraut–Korányi, Proposition XV.2.5
   (ii)), and with `∂Δ(y)^s/∂y = s Δ(y)^s y⁻¹` and `∂ tr(y⁻¹)/∂y = −y⁻²` the right side is
   `ℒf(y) e`; the uniqueness theorem of GammaBetaAndLaplaceIntegralsOnMatrixCones §4.1, applied
   to each real coordinate of `V` (the transforms converge absolutely at every `y > 0`, since `f`
   and its derivatives are bounded by `C exp(C′ (tr x)^(1/2))` on the cone), makes the two sides
   agree almost everywhere on the cone, hence everywhere, both being continuous. General `A`:
   the chain rule gives `∂(f ∘ g)/∂x = g*(∂f/∂x ∘ g)` and the same for `P(∂/∂x) x` with
   `g x = A x A*`, `g* y = A* y A`. Holomorphy in `c` extends the system to every admissible `c`.
2. Double Laplace representation: for `Re a, Re b > r` and `0 < x`, `x < I`,
   `₂F₁(a, b; c; x) = (Γ_m(a) Γ_m(b))⁻¹ ∫∫ exp(−tr(ξ + η)) ₀F₁(; c; P(ξ^(1/2)) P(η^(1/2)) x)`
   `Δ(ξ)^(a−h) Δ(η)^(b−h) dξ dη` (HypergeometricFunctionsOfMatrixArgument §4.1 twice; `₀F₁`
   depends only on the eigenvalues of its argument).
3. Three derivative identities at `z = e`, for `0 < x` (Faraut–Korányi, Lemmas XV.3.10–XV.3.12,
   pp. 337–338, with their rank `r` equal to `m`):
   `∂/∂z F(P(x^(1/2)) z⁻¹)|_(z=e) = −P(x^(1/2)) ∂F/∂x (x)`;
   `(∂/∂z)² F(P(x^(1/2)) z⁻¹)|_(z=e) = (P(x^(1/2)) P(∂/∂x) x + (2 + (m − 2) θ) P(x^(1/2)) ∂/∂x`
   `+ θ (x|∂/∂x) e) F(x)`;
   `(∂/∂x)² Δ(x)^s = Δ(x)^s (s(s − 1 + θ) x⁻² − s θ tr(x⁻¹) x⁻¹)`.
4. The cone system (Faraut–Korányi, Theorem XV.3.9, p. 337): for `0 < x`, `x < I`,
   `F = ₂F₁(a, b; c; ·)` satisfies
   `(I − P(x^(1/2))) P(∂/∂x) x F + (c − (a + b + 1 − θ) P(x^(1/2))) ∂F/∂x − θ (x|∂F/∂x) e`
   `− a b F e = 0`. Route of pp. 339–340: apply 1 under the integral of 2 with
   `A = P(ξ^(1/2)) P(η^(1/2))`, so that `A* A` becomes `P(η^(1/2)) ξ`; the `ξ`-integral of
   `ξ ₀F₁(…) Δ(ξ)^(a−h)` is `−∂/∂z|_(z=e)` of
   `Γ_m(a) Δ(z)^(−a) ₁F₁(a; c; P(x^(1/2)) P(η^(1/2)) z⁻¹)` (HypergeometricFunctionsOfMatrixArgument
   §4.1 at `z`), which the first identity of 3 turns into
   `Γ_m(a) (a e + P(η^(1/2)) ∂/∂η) ₁F₁(a; c; P(x^(1/2)) η)`; an integration by parts in `η` turns
   the `η`-integral of `P(η) ∂/∂η ₁F₁ Δ(η)^(b−h)` into that of `(η² − (b + h) η) ₁F₁ Δ(η)^(b−h)`,
   which is `Γ_m(b) ((∂/∂z)² + (b + h) ∂/∂z)|_(z=e)` of `Δ(z)^(−b) ₂F₁(a, b; c; P(x^(1/2)) z⁻¹)`;
   the product rule and the three identities of 3 give the cone system. Then every `a`, `b`: both
   sides are holomorphic in `a` and `b` (§3.1, first statement, for the series and its first and
   second derivatives).
5. Radial reduction: for `F(x) = φ(λ(x))` with `φ` symmetric and smooth, at `x = diag(λ)` with
   distinct `λⱼ`, the `(j, j)` entries are `(∂F/∂x)_(jj) = φⱼ`, `(P(x^(1/2)) ∂F/∂x)_(jj) = λⱼ φⱼ`,
   `(P(∂/∂x) x F)_(jj) = λⱼ φⱼⱼ + θ Σ_(k≠j) λ_k (φⱼ − φ_k)/(λⱼ − λ_k)` and
   `(x|∂F/∂x) = Σ_k λ_k φ_k` (the second derivative of `F` along `H` is
   `Σ_j φⱼⱼ H_(jj)² + Σ_(j≠k) (φⱼ − φ_k)/(λⱼ − λ_k) |H_(jk)|²`, and each off-diagonal pair carries
   `d = 2θ` real coordinates). The `(j, j)` entry of the cone system is Faraut–Korányi's radial
   equation with the `+1`, and with
   `θ Σ_(k≠j) λ_k (φⱼ − φ_k)/(λⱼ − λ_k) = θ Σ_(k≠j) (λⱼ φⱼ − λ_k φ_k)/(λⱼ − λ_k) − r φⱼ` it is the
   `j`-th equation stated here. It holds at the injective points of `(0, 1)^m`; multiplied by
   `∏_(k≠j)(λⱼ − λ_k)` it is an analytic identity in `λ` (§4.1) on the convex set `|λ_k| < 1`, so
   it holds at every injective `x` with `|xᵢ| < 1`.
The derivatives of the series are the series of derivatives (§4.1). The Euler integral:
the system holds on the injective points of the ball by the first statement and §1.1; multiplied by
`∏_(j≠i)(xᵢ − xⱼ)` it is an analytic identity on the convex set `{xᵢ < 1}`, so it extends.
Uniqueness: write `L₋⁽ⁱ⁾` and `L₀⁽ⁱ⁾` for the two parts of the `i`-th equation, and `f = Σ_k f_k`
with `f_k` homogeneous symmetric of degree `k` (the Taylor expansion at `0`). For symmetric
analytic `f` the quotients `(xᵢ fᵢ − xⱼ fⱼ)/(xᵢ − xⱼ)` and `(xᵢ² fᵢ − xⱼ² fⱼ)/(xᵢ − xⱼ)` extend
analytically across `xᵢ = xⱼ` (the numerators are antisymmetric under the exchange of `xᵢ` and
`xⱼ`), so the equation, known at the injective points, holds on the whole ball, and its Taylor
expansion at `0` gives the parts. The part of degree
`k − 1` of the `i`-th equation reads `L₋⁽ⁱ⁾ f_k = (L₀⁽ⁱ⁾ + a b) f_(k−1)`. For the difference `D` of
two solutions with value `1` at `0`, the lowest nonzero part `D_k`, `k ≥ 1`, is therefore in the
kernel of the stacked map `g ↦ (L₋⁽¹⁾ g, …, L₋⁽ᵐ⁾ g)`, and it suffices that this map is injective
on symmetric homogeneous polynomials of degree `k ≥ 1` when `c − θ(n − 1) ∉ {0, −1, −2, …}` for
`n = 1, …, m` (admissibility). (For `m ≥ 2` the sum of the `L₋⁽ⁱ⁾` is not
injective: it maps degree `k` to degree `k − 1`, a smaller space for even `k` at `m = 2` and for
every `k ≥ 2` at `m ≥ 3`. A single `L₋⁽ⁱ⁾` has, on symmetric polynomials, the
same kernel as the stacked map: for a permutation `σ` of the coordinates,
`L₋⁽σ(i)⁾(g ∘ σ) = (L₋⁽ⁱ⁾ g) ∘ σ`, so for symmetric `g` one equation `L₋⁽ⁱ⁾ g = 0` gives all `m`.
The operators `gaussOp` and `kummerOp` are equivariant in the same way and the ball is invariant,
so for symmetric `f` the hypothesis "for every `i`" of the uniqueness theorems is equivalent to
"for one `i`".) Induction on `m`, using two
identities for symmetric `g`, with `r = θ(m − 1)`:
- restriction: for `i < m`, `(L₋⁽ⁱ⁾ g)(x′, 0) = L′₋⁽ⁱ⁾ (g(x′, 0))`, where `L′₋⁽ⁱ⁾` is the operator
  in the `m − 1` variables `x′` with the same `c`: at `x_m = 0` the term `j = m` of the sum is
  `θ gᵢ`, which turns `c − θ(m − 1)` into `c − θ(m − 2)`;
- descent: with `e = x₁ ⋯ x_m` and `s ≥ 1`,
  `L₋⁽ⁱ⁾(e^s g) = e^s (xᵢ gᵢᵢ + (c − r + 2s) gᵢ + θ Σ_(j≠i) (xᵢ gᵢ − xⱼ gⱼ)/(xᵢ − xⱼ)`
  `+ s(s − 1 + c − r) g/xᵢ)`, because `xⱼ ∂ⱼ e^s = s e^s` for every `j`.

Let `D` be symmetric, homogeneous of degree `k ≥ 1`, with `L₋⁽ⁱ⁾ D = 0` for all `i`. By the
restriction identity, `D(x′, 0)` is in the kernel of the stacked map in `m − 1` variables, for
which `c` is again admissible, so `D(x′, 0) = 0` by induction (for `m = 1` the restriction is a
homogeneous polynomial of degree `k ≥ 1` in no variables, hence `0`). By symmetry `D` is divisible
by every `xⱼ`, so `D = e^s H` with `s ≥ 1` maximal and `H` symmetric and not divisible by `x₁`.
Every term of the descent identity except the last is a polynomial, so `xᵢ` divides
`s(s − 1 + c − r) H`, which forces `c − θ(m − 1) = 1 − s ∈ {0, −1, …}`, contradicting
admissibility.

*Needs:* §1.1, §3.1, §4.1; HypergeometricFunctionsOfMatrixArgument §2.1, §2.2, §4.1;
GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1, §4.1; Mathlib
`AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`, `Convex.isPreconnected`,
`Function.update`.

**Checks.**
- The steps of the existence route at `m = 2`, both fields, by fourth-order finite differences on
  `V` of `φ(λ(x))` with `φ` the zonal series: the Bessel system of 1
  for `c = 1.7`, with `A = I` and a non-normal `A`, residuals at most `3.6 · 10⁻¹⁰`; the identities
  of 3, residuals at most `4.6 · 10⁻⁹`; the cone system of 4 for `(a, b, c) = (0.7, 1.3, 2.1)` at a
  non-diagonal and a diagonal `x`, residuals at most `2.1 · 10⁻⁹`; the entries of 5, and for a
  symmetric test polynomial `φ` (not a solution) the `(j, j)` entries of the cone operator against
  Faraut–Korányi's radial operator with the `+1`, differences at most `8.6 · 10⁻¹¹`, off-diagonal
  entries at most `1.9 · 10⁻¹¹`.
- Negative controls for 4: without the `+1` the cone residual is `0.5220` to `0.7300`, and
  without the term `−θ (x|∂F/∂x) e` it is `0.4098` to `0.9112`.
- `m = 2`, `x = (0.3, −0.2)`, exact derivatives of the series through degree 40:
  `(a, b, c) = (0.7, 1.3, 2.1)` and `(0.7 + 0.2i, −0.3, 0.8)`,
  both fields: residuals at most `1.1 · 10⁻¹⁵`.
- Negative control (the printed coefficient of Faraut–Korányi, `a + b − r` for `a + b + 1 − r`):
  residuals of the first and second equations `0.1846` and `0.0812` for `(0.7, 1.3, 2.1)`,
  `0.1063` and `0.0466` for the second parameter set (`ℝ`); `0.1804`, `0.0838`, `0.1173`,
  `0.0394` (`ℂ`).
- Uniqueness, the two identities of the route: restriction and descent (`s = 1, 2, 3`) hold
  exactly on a test polynomial at `m = 2` and `m = 3`, symbolically in `θ` and `c`.
- Uniqueness, the stacked map `(L₋⁽¹⁾, …, L₋⁽ᵐ⁾)` on symmetric polynomials of degree `k ≤ 6`
  (`m = 2`) and `k ≤ 5` (`m = 3`), both `θ`: kernel `0` for the admissible
  `c = 7/3, −1/3, −3/4, −1/6` and `3/2` (`θ = 1/2`) or `1/2` (`θ = 1`), including
  `c = θ/2 − 1`, where the leading coefficient `κ₁(κ₁ − 1 + c) − θ(k − κ₁)` of a
  lexicographic argument vanishes at `κ = (2, 1)`.
- Uniqueness, negative control: at non-admissible `c` the kernel is nonzero:
  `m = 2`, `θ = 1/2`: `c = 1/2` (degree 2), `c = −1/2` (degree 4); `m = 3`, `θ = 1/2`: `c = 1`
  (degree 3), `c = 0` (degree 1); `m = 3`, `θ = 1`: `c = 2` (degree 3), `c = 1`
  (degree 2). The scalar admissibility test `c ∉ {0, −1, …}` accepts `c = 1/2` at `θ = 1/2`,
  `m = 2`, where uniqueness fails.
- `coordDeriv`: at `m = 1`, `coordDeriv f 0 x` is the derivative of `f` along the line, that is
  `deriv` of `t ↦ f (fun _ => t)` at `x 0`.
- `coordDeriv (fun y => (y 0 : ℂ) * y 1) 0 x = x 1`.
- `coordDeriv`, negative control: the translate form `t ↦ f (x + t • Pi.single i 1)` must be
  differentiated at `t = 0`; differentiated at `t = xᵢ`, the evaluation point of the update form,
  it gives `4` instead of `2` for `f y = (y 0)²` at `x = (1)`.
- `m = 1`: the system is the hypergeometric equation `x(1 − x) f'' + (c − (a + b + 1)x) f' = a b f`.

### 4.3 The confluent system

The `i`-th equation of the confluent system, at `x` with distinct entries, is
`xᵢ fᵢᵢ + (c − r − xᵢ) fᵢ + θ Σ_(j≠i) (xᵢ fᵢ − xⱼ fⱼ)/(xᵢ − xⱼ) = a f`; `kummerOp θ a c f x i` is
its left side minus its right side.

- **The series** (`kummer_system`): for all `a` and admissible `c`, `eigFun 𝕜 {a} {c}` satisfies
  the system at every injective `x : Fin m → ℝ` (Muirhead, Theorem 7.5.6, (35), p. 277, for
  `θ = 1/2`).
- **Uniqueness** (`eq_eigFun_of_kummer_system`): for admissible `c`, a symmetric function,
  real-analytic on a ball about `0`, with value `1` at `0` and satisfying the system at the
  injective points of the ball, equals `eigFun 𝕜 {a} {c}` there (Muirhead, Theorem 7.5.6, p. 277,
  for `θ = 1/2`).

*Proof route.* Rescale the Gauss system: `x ↦ ₂F₁(a, t; c; x/t)` satisfies the Gauss system with
`x` replaced by `x/t`; multiply the `i`-th equation by `1/t` and let `t → ∞` through the reals.
The functions converge locally uniformly with their first and second derivatives: the upper
confluence of HypergeometricFunctionsOfMatrixArgument §4.4 gives locally uniform convergence on
real `x`, the domination of §4.1 gives it on complex polydiscs, and Cauchy estimates
(`TendstoLocallyUniformlyOn.deriv`, one coordinate at a time) give the derivatives. Uniqueness is
the argument of §4.2: the degree-lowering parts `L₋⁽ⁱ⁾` are the same operators, and the stacked
map is injective for admissible `c`.

*Needs:* §4.1, §4.2; HypergeometricFunctionsOfMatrixArgument §4.4; Mathlib
`TendstoLocallyUniformlyOn.deriv`.

**Checks.**
- `m = 2`, `x = (1.2, −0.7)`, exact derivatives of the series through degree 40:
  `(a, c) = (0.6, 1.7)` and `(0.6 + 0.3i, 0.3)`, both fields: residuals at most `8.5 · 10⁻¹⁵`.
- Uniqueness: the Checks of the stacked map in §4.2 apply verbatim, `L₋⁽ⁱ⁾` being common to
  both systems.
- `m = 1`: the system is Kummer's equation `x f'' + (c − x) f' = a f`.

## Layer 5: the function of the second kind

### 5.1 Convergence

- **Convergence** (`integrableOn_psi`): for `X > 0`, `Re a > r` and every `c`, the integrand of
  `psi 𝕜 a c X` is integrable on the cone (Muirhead, (13), p. 472, for `θ = 1/2`).
- **Tricomi's function** (prose): at `m = 1`, `psi 𝕜 a c (x)` is Tricomi's `U(a, c, x)` for
  `x > 0` and `Re a > 0` (SpecialFunctionsConfluent §2.1, the Laplace integral of `U`).
- **Two values** (prose): `Ψ(a; a + h; X) = Δ(X)^(−a)` for `Re a > r`, by
  GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3; and if also `Re(h − c) > r`, the integral at
  `X = 0` converges and `Ψ(a; c; 0) = Γ_m(h − c)/Γ_m(a + h − c)`, by the beta integral of the
  second kind (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.3).

*Proof route.* Near the boundary of the cone, `|Δ(T)^(a−h)| = Δ(T)^(Re a − h)` is locally
integrable exactly when `Re a > r` (GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1). On the cone,
`Δ(I + T)^(Re(c − a) − h)` is at most `(1 + tr T)^(m |Re(c − a) − h|)` when the exponent is
nonnegative and at most `1` otherwise; with `⟨X, T⟩ ≥ λ_min(X) tr T` the factor
`exp(−⟨X, T⟩/2)` absorbs the polynomial, and the rest is the gamma integral at `X/2`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1).

*Needs:* GammaBetaAndLaplaceIntegralsOnMatrixCones §3.1, §3.3, §4.3; SpecialFunctionsConfluent
§2.1.

**Checks.**
- `m = 1`: the integral and mpmath's `U` agree to twelve digits: `(a, c, x) = (0.7, 1.9, 1.3)`:
  `0.897649596344`; `(1.4, −0.6, 0.4)`: `0.283716947097`; `(2.2 + 0.3i, 0.5, 2.0)`:
  `0.0418182184305 − 0.0240507574492i`.
- `m = 2`, `X = s I`, `a = 1.7`, `s = 1.3`, by reduction to eigenvalues:
  `Ψ(a; a + h; sI) = 0.409819484 = s^(−2a)` in both fields.
- Value at `0`, `m = 2`, `a = 1.7`, `c = 0.2`: `0.3930001906` (`ℝ`) and `0.2454454227` (`ℂ`), equal
  to `Γ_m(h − c)/Γ_m(a + h − c)`. Negative control: `Γ_m(h − c)/Γ_m(a)` is `1.25241` (`ℝ`) and
  `0.919354` (`ℂ`).

### 5.2 The transformation

- **Transformation** (`psi_transform`): for `X > 0`, `Re a > r` and `Re(a + h − c) > r`,
  `Ψ(a; c; X) = Δ(X)^(h−c) Ψ(a + h − c; 2h − c; X)` (adaptation; at `m = 1` it is Kummer's
  transformation of `U`, SpecialFunctionsConfluent §3.3).

*Proof route.* Write `Δ(I + T)^(c−a−h) = Γ_m(a + h − c)⁻¹ ∫_(S>0) etr(−(I + T)S) Δ(S)^(a+h−c) d_*S`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3, valid since `Re(a + h − c) > r`), insert it in `Ψ`,
exchange the integrals by Tonelli on the absolute values, integrate out `T` by the gamma integral at
`X + S` (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3:
`∫ etr(−(X + S)T) Δ(T)^(a−h) dT = Γ_m(a) Δ(X + S)^(−a)`), and substitute `S = X^(1/2) W X^(1/2)`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2); the result is
`Δ(X)^(h−c) Γ_m(a + h − c)⁻¹ ∫ etr(−X W) Δ(W)^(a−c) Δ(I + W)^(−a) dW`, which is
`Δ(X)^(h−c) Ψ(a + h − c; 2h − c; X)`.

*Needs:* §5.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2, §4.3.

**Checks.**
- `m = 2`, `X = 1.3 I`, `a = 2.1`, `c = 1.4`: both sides are `0.01517126975` (`ℝ`) and
  `0.009847498271` (`ℂ`).
- Negative control: the scalar form `Δ(X)^(1−c) Ψ(a + 1 − c; 2 − c; X)` gives `0.01747446134`
  (`ℝ`) and `0.0127791885` (`ℂ`).

### 5.3 Confluence from `₂F₁` and the radial system

- **Confluence** (`tendsto_gaussEuler_psi`): for `X > 0`, every `a` and `Re b > r`,
  `gaussEuler 𝕜 a b c (I − c X⁻¹) → Δ(X)^b Ψ(b; b − a + h; X)` as `c → ∞` through the reals
  (Muirhead, Lemma 10.6.4, (14), p. 472, for `θ = 1/2`).
- **The radial system** (`psi_system`): for `Re a > r` and every `c`,
  `x ↦ Ψ(a; c; diag(x))` satisfies the confluent system of §4.3 at every injective `x` with
  positive entries (Muirhead, Theorem 10.6.5, p. 473, for `θ = 1/2`).

*Proof route.* Confluence, following Muirhead on p. 472: in the Euler integral substitute
`S = U^(1/2)(I − U)^(−1)U^(1/2)` and then `Z = c S`; the integrand becomes
`Δ(Z)^(b−h) Δ(I + Z/c)^(a−c) Δ(I + Z^(1/2) X⁻¹ Z^(1/2))^(−a)` up to `c^(−mb)` and the gamma factors,
and `Γ_m(c)/(Γ_m(c − b) c^(mb)) → 1`; dominated convergence gives, with the eigenvalue bounds
`(1 + z/c)^(−c) ≤ (1 + z/c₀)^(−c₀)` for `c ≥ c₀` (`(1 + z/c)^c` increases with `c`) and
`|(1 + z/c)^a| ≤ (1 + z)^|Re a|` for `c ≥ 1`, the limit
`Γ_m(b)⁻¹ ∫ etr(−Z) Δ(Z)^(b−h) Δ(I + Z^(1/2) X⁻¹ Z^(1/2))^(−a) dZ`. Substitute
`Z = X^(1/2) U X^(1/2)` (GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2, with
`Δ(Z)^(b−h) dZ = Δ(X)^b Δ(U)^(b−h) dU`); then `etr(−Z) = exp(−⟨X, U⟩)` and
`Δ(I + Z^(1/2) X⁻¹ Z^(1/2)) = Δ(I + X^(−1/2) Z X^(−1/2)) = Δ(I + U)` by the determinant interchange
(GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2), which gives `Δ(X)^b Ψ(b; b − a + h; X)`.

The system, as Muirhead on p. 473, with `θ` in place of `1/2`. Let `F(x) = Δ(x)^(−b) G(y)`
with `yᵢ = 1 − c/xᵢ` and `G(y) = gaussEuler 𝕜 a b c (diag(y))`; the points `yᵢ` lie in `{yᵢ < 1}`,
where `G` satisfies the Gauss system (`gaussEuler_system`). Since
`yᵢ(1 − yᵢ) ∂/∂yᵢ = (xᵢ − c) ∂/∂xᵢ`, the `i`-th Gauss equation in `y`, multiplied by `c/xᵢ` and
divided by `Δ(x)^b`, becomes the `i`-th equation of the transformed system (Muirhead, (16),
p. 473, for `θ = 1/2`)
`(xᵢ − c) xᵢ Fᵢᵢ + [(xᵢ − c)(b − a + 1 + r) + (c − r) xᵢ] Fᵢ`
`+ θ Σ_(j≠i) xⱼ ((xᵢ − c) Fᵢ − (xⱼ − c) Fⱼ)/(xᵢ − xⱼ) + b(c − a) F = 0`.
Divided by `−c`, it tends as `c → ∞` to (Muirhead, (17))
`xᵢ Fᵢᵢ + (b − a + 1 + r − xᵢ) Fᵢ + θ Σ_(j≠i) xⱼ (Fᵢ − Fⱼ)/(xᵢ − xⱼ) = b F`,
which is the confluent system of §4.3 with parameters `b` and `b − a + h`, because
`θ Σ_(j≠i) xⱼ (Fᵢ − Fⱼ)/(xᵢ − xⱼ) = θ Σ_(j≠i) (xᵢ Fᵢ − xⱼ Fⱼ)/(xᵢ − xⱼ) − r Fᵢ` and `h − r = 1`.
The functions `F` converge to `Ψ(b; b − a + h; ·)` (the first statement) with first and second
derivatives locally uniformly (dominated convergence for the derivatives of the integrand), so
the limit satisfies the limit system. Renaming `b ↦ a`, `b − a + h ↦ c` covers every `c`.

*Needs:* §1.1, §4.2, §5.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2, §2.2; Mathlib
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`,
`hasDerivAt_integral_of_dominated_loc_of_deriv_le`.

**Checks.**
- `m = 1`, `a = 0.6`, `b = 1.3`, `x = 1.7`: `₂F₁(a, b; c; 1 − c/x)` is `0.7734327838`,
  `0.7529115953`, `0.7510647465`, `0.7508819340` at `c = 10, 100, 1000, 10000`, against
  `x^b U(b, b − a + 1, x) = 0.7508616424`.
- `m = 2`, `X = 1.7 I`, same `a`, `b`, by reduction to eigenvalues: `0.59433253`, `0.58333898`,
  `0.58075030` at `c = 20, 80, 320` against `Δ(X)^b Ψ(b; b − a + h; X) = 0.57990082` (`ℝ`), and
  `0.61047661`, `0.60046846`, `0.59811434` against `0.59734201` (`ℂ`); the differences fall like
  `1/c`.
- The transformed system and its limit: the operator identity (Gauss equation in `y`, times
  `c/xᵢ`, divided by `Δ(x)^b`, equals the transformed operator on `F`) and the limit of the
  transformed operator divided by `−c` hold exactly on a test polynomial at `m = 2, 3`, every `i`.
- The system at `m = 2`, `X = diag(0.7, 1.9)`, generic `c`: the cone integral and its
  `x`-derivatives by tensor Gauss–Laguerre and Gauss–Jacobi quadrature (120 and 40 nodes), for
  `(a, c) = (2.3, 0.4)` and `(1.6, −0.7)`: relative residuals of both equations at most
  `7.0 · 10⁻¹²` (`ℝ`) and `1.2 · 10⁻¹¹` (`ℂ`), against `1.7 · 10⁻⁸` to `2.0 · 10⁻⁷` with 60 nodes.
- Negative control: with the sign of the `θ` sum flipped the relative residuals are `0.1487` and
  `0.1587` (`ℝ`), `0.3189` and `0.3300` (`ℂ`).

## Layer 6: bounds and asymptotics

### 6.1 The truncation bound

- **Truncation bound** (`kummer_tail`): for real `a, c − a > r`, `X ≥ 0` and every `N`, the tail
  `₁F₁(a; c; X) − Σ_(|κ|≤N)` of the series is real and lies in
  `[0, e^(tr X) (tr X)^(N+1)/(N + 1)!]` (adaptation).

*Proof route.* By the Euler integral of `₁F₁` (§3.2) and HypergeometricFunctionsOfMatrixArgument
§2.2, the series grouped by degree is the beta average of `Σ_k (tr(U^(1/2) X U^(1/2)))^k/k!`:
the degree-`k` part of `₁F₁(a; c; X)` is the average of `(tr U X)^k/k!`, by the trace
normalization `Σ_(|κ|=k) C_κ = (tr ·)^k` (ZonalPolynomialsOfMatrixArgument §4.2) and
ZonalPolynomialsOfMatrixArgument §5.5 at `Y = X`. The tail is therefore the average, against the
beta probability measure `Γ_m(c)/(Γ_m(a) Γ_m(c − a)) Δ(U)^(a−h) Δ(I − U)^(c−a−h) dU`, of the
Taylor remainder of `exp` at `s = tr(U X) ∈ [0, tr X]` (`0 ≤ U ≤ I` and `X ≥ 0`), which lies in
`[0, e^s s^(N+1)/(N + 1)!]` (`taylor_mean_remainder_lagrange`); the bound is monotone in `s`.

*Needs:* §3.2; ZonalPolynomialsOfMatrixArgument §4.2, §5.5; HypergeometricFunctionsOfMatrixArgument
§2.2; Mathlib `taylor_mean_remainder_lagrange`.

**Checks.**
- `m = 2`, `X = diag(1.5, 0.5)`, `(a, c) = (1.3, 3.1)`, series through degree 40:
  tails after `N = 0, 1, 2, 4, 6` are
  `1.473189, 0.634479, 0.217092, 0.015268, 0.000640` (`ℝ`) and
  `1.440698, 0.601988, 0.197245, 0.012494, 0.000468` (`ℂ`), against the bounds
  `14.778112, 14.778112, 9.852075, 1.970415, 0.187659`.
- Negative control (`X ≥ 0` dropped), `(a, c) = (1.3, 3.1)`: at `X = −diag(1.5, 0.5)` the tails
  after `N = 0, 1, 2, 3` alternate in sign: `−0.53936, 0.29935, −0.11803, 0.03702` (`ℝ`).
- Negative control (`a > r` dropped), `X = diag(1.5, 0.5)`: real field (`r = 1/2`), `a = 0.2`,
  `c = 1.4`: the tails after `N = 5, 6` are `−6.24309 · 10⁻⁵` and `−3.55114 · 10⁻⁵`, negative;
  complex field (`r = 1`), `a = 0.2`, `c = 1.9`: the tails after `N = 2, 3, 4` are
  `−0.00177881, −0.00289566, −0.00110627`, negative.

### 6.2 The two rays

- **Rays** (`tendsto_kummer_atTop`): for `X > 0` and real `a, c − a > r`, as `t → ∞`,
  `Δ(tX)^a ₁F₁(a; c; −tX) → Γ_m(c)/Γ_m(c − a)` and
  `etr(−tX) Δ(tX)^(c−a) ₁F₁(a; c; tX) → Γ_m(c)/Γ_m(a)` (adaptation; at `m = 1` these are the
  limits of SpecialFunctionsConfluent §5.2).

*Proof route.* Negative ray: by the Euler integral of `₁F₁` (§3.2), substitute `U = W/t` restricted
to `W < tI`; split the interval at `U < I/2`. On the complement `tr(U X)` is at least `λ_min(X)/2`,
so that part is `O(e^(−λ t/2))`. On `U < I/2` the weight `Δ(I − W/t)^(c−a−h)` tends to `1` and is
bounded, and dominated convergence against `etr(−X^(1/2) W X^(1/2)) Δ(W)^(a−h)` gives
`t^(−ma) Γ_m(a) Δ(X)^(−a)` (GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3) times
`Γ_m(c)/(Γ_m(a) Γ_m(c − a))`. Positive ray: apply Kummer (§3.2) and the negative ray with `c − a` in
place of `a`.

*Needs:* §3.2; GammaBetaAndLaplaceIntegralsOnMatrixCones §4.3; Mathlib
`MeasureTheory.tendsto_integral_filter_of_dominated_convergence`.

**Checks.**
- `m = 2`, `X = I`, `(a, c) = (1.6, 3.9)`, by the series with exact `C_κ(I)` at 90 digits:
  `Δ(tX)^a ₁F₁(a; c; −tX)` is `10.846986, 12.687946, 13.6109` at
  `t = 10, 20, 40` against `Γ_m(c)/Γ_m(c − a) = 14.538537` (`ℝ`), and
  `8.1964004, 8.7737965, 9.019308` against `9.2482589` (`ℂ`); `etr(−tX) Δ(tX)^(c−a) ₁F₁(a; c; tX)`
  is `17.440765, 18.115905, 18.36216` against `Γ_m(c)/Γ_m(a) = 18.585331` (`ℝ`), and
  `9.4760548, 8.092178, 7.643383` against `7.277649` (`ℂ`); the approach is of order `1/t`.
- Negative control: the scalar exponent `t^a` in place of `Δ(tX)^a = t^(ma)` gives `0.0372041`
  (`ℝ`) and `0.0246534` (`ℂ`) at `t = 40`, tending to `0`.
- `m = 1`, `(a, c) = (0.7, 2.3)`: `x^a ₁F₁(a; c; −x)` is `1.24872988, 1.30025169, 1.30520614` at
  `x = 10, 100, 1000`, against `Γ(c)/Γ(c − a) = 1.30575474`.

### 6.3 The expansion of `Ψ`

- **Expansion** (`isBigO_psi_remainder`): for `X > 0`, real `a > r`, real `c` and every `N`,
  `Δ(tX)^a Ψ(a; c; tX) = Σ_(k≤N) (−1)^k/(t^k k!) Σ_(|κ|=k) [a]_κ [a + h − c]_κ C_κ(X⁻¹)`
  `+ O(t^(−N−1))` as `t → ∞` (adaptation; at `m = 1` it is the expansion of `U` in
  SpecialFunctionsConfluent §5.1).

The coefficients are those of the formal series `₂F₀(a, a + h − c; −X⁻¹/t)`, which in general has
radius of convergence `0`; no convergent expansion is claimed.

*Proof route.* In `Ψ(a; c; tX)` substitute `T = (tX)^(−1/2) W (tX)^(−1/2)`
(GammaBetaAndLaplaceIntegralsOnMatrixCones §2.2):
`Δ(tX)^a Ψ(a; c; tX) = Γ_m(a)⁻¹ ∫ etr(−W) Δ(W)^(a−h) g(W/t) dW` with
`g(V) = Δ(I + X^(−1/2) V X^(−1/2))^(c−a−h)`. Taylor's formula for `s ↦ g(sW)` on `[0, 1/t]` with
remainder of order `N + 1` has its coefficients from the binomial series of
ZonalPolynomialsOfMatrixArgument §5.3, `Δ(I + Y)^(−β) = Σ (−1)^|κ| [β]_κ C_κ(Y)/|κ|!` with
`β = a + h − c`, and its remainder bounded by `C (tr W)^(N+1) (1 + tr W)^q t^(−N−1)`; integrate term
by term with ZonalPolynomialsOfMatrixArgument §5.4
(`∫ etr(−W) Δ(W)^(a−h) C_κ(W^(1/2) Y W^(1/2)) dW = [a]_κ Γ_m(a) C_κ(Y)`, here `Y = X⁻¹`; the
Taylor coefficients involve `C_κ(X^(−1/2) W X^(−1/2))`, which is `C_κ(W^(1/2) X⁻¹ W^(1/2))` by
GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2, the form of ZonalPolynomialsOfMatrixArgument
§5.4), and bound the remainder by a gamma integral.

*Needs:* §5.1; GammaBetaAndLaplaceIntegralsOnMatrixCones §1.2, §2.2, §3.1;
ZonalPolynomialsOfMatrixArgument §5.3, §5.4; Mathlib `taylor_mean_remainder_lagrange`.

**Checks.**
- `m = 2`, `X = I`, `(a, c) = (1.8, 0.9)`: `t^(N+1)` times the remainder after `N = 1` is
  `45.68, 52.54, 56.84` at `t = 20, 40, 80`, tending to the next coefficient `61.9488` (`ℝ`), and
  `62.92, 73.82, 80.87` against `89.4708` (`ℂ`); after `N = 2`: `−325.37, −376.42, −408.90`
  against `−448.0036` (`ℝ`) and `−530.94, −626.00, −688.30` against `−765.3522` (`ℂ`).
- Negative control: the degree-1 coefficient with the scalar `a − c + 1` in place of
  `a + h − c` is `−6.84`, against `−8.64` (`ℝ`) and `−10.44` (`ℂ`).
- `m = 1`, `(a, c) = (0.8, 1.9)`: after `N = 1`, `−0.0597, −0.0621, −0.0634` at
  `t = 20, 40, 80` against the next coefficient `(a)₂(a − c + 1)₂/2 = −0.0648`.

## Layer 7: the calibrated Laplace approximation

### 7.1 The stationary root

- **Root** (`saddleRoot_spec`): for `0 < a < c` and real `x`, `saddleRoot a c x` lies in
  `(0, 1)`, solves `x u² + (c − x) u − a = 0`, and is its only root in `(0, 1)` (Butler–Wood
  2002, §4.1, (7)–(8), p. 1162, where the lower parameter is called `b`).

The hypothesis `0 < a < c` is implied by `a, c − a > r`, the range of the Euler integral.

*Proof route.* `P(u) = x u² + (c − x) u − a` has `P(0) = −a < 0` and `P(1) = c − a > 0`; the
displayed root is the root `(−(c − x) + √D)/(2x)` for `x ≠ 0`, rationalized, and `a/c` at
`x = 0`. A second root `v` in `(0, 1)` would give `P(0) P(1) ≥ 0` by the factorization
`P(t) = (t − u)(x(t + u) + c − x)`, a contradiction.

*Needs:* Mathlib `Real.sqrt`.

**Checks.**
- `(a, c) = (1.3, 3.1)`: the root is `0.142857142857` at `x = −7`, `0.419354838710 = a/c` at
  `x = 0`, `0.611026675300` at `x = 2.5` and `0.942636996188` at `x = 30`, each with residual at
  most `1.4 · 10⁻¹⁴`.
- Symmetry: `saddleRoot a c x + saddleRoot (c − a) c (−x) = 1` (to `10⁻¹⁵` at `x = 2.5`).
- Negative control: the other root of the quadratic at `x = 2.5` is `−0.851027`, outside `(0, 1)`.

### 7.2 The calibrated approximation

- **Calibration and Kummer's relation** (`butlerWood_kummer`): for `0 < a < c`,
  `butlerWood a c 0 = 1`, and for every `x`,
  `butlerWood a c x = e^(Σ xᵢ) butlerWood (c − a) c (−x)` (Butler–Wood 2002, §4.2, (17)–(18),
  p. 1163, who note that the approximation inherits Kummer's relation).
- **Agreement with the printed form** (prose): `L(x)/L(0)` equals Butler and Wood's
  `b^(bp − p(p+1)/4) R^(−1/2) ∏ (ŷᵢ/a)^a ((1 − ŷᵢ)/(b − a))^(b−a) e^(xᵢ ŷᵢ)`, their (17)–(18) with
  `b = c`, `p = m`, `ŷᵢ = saddleRoot a c xᵢ`.

No error bound is claimed: the approximation is a definition with these exact properties.

*Proof route.* Calibration: `L(0) > 0`. Kummer: the root map satisfies
`saddleRoot (c − a) c (−x) = 1 − saddleRoot a c x` (§7.1, uniqueness); under `u ↦ 1 − u` and
`a ↦ c − a` the factors `u^a (1 − u)^(c−a)` and the products
`a(1 − uᵢ)(1 − uⱼ) + (c − a) uᵢ uⱼ` are invariant, and `e^(xᵢ uᵢ) = e^(xᵢ) e^(−xᵢ(1 − uᵢ))`; the
values at `0` are exchanged in the same way. Printed form: substitute `L(0)` with `uᵢ = a/c`.

*Needs:* §7.1.

**Checks.**
- `(a, c) = (1.3, 3.1)`: `x = (2.5)`: `3.405944253665` on both sides of Kummer's relation and by
  Butler–Wood's (17); `x = (1.2, −0.7)`: `1.312997519078`; `x = (3, 0.5, −2)`: `2.881472573487`.
- Accuracy, not claimed: `m = 1`, `x = −5, 2.5, 10`: `0.226881, 3.405944, 817.644258` against
  `₁F₁ = 0.227264, 3.448959, 802.451924`; `m = 2`, real field, `x = (1.2, −0.7)`, `(2.5, 2)`,
  `(−3, −1)`: `1.312998, 8.308477, 0.236849` against `1.319306, 8.490416, 0.238331`.
- Negative control: the uncalibrated `L(0)` is `0.139788` (`m = 1`) and `0.022491` (`m = 2`),
  not `1`.
- `laplaceApprox` at `m = 1` is Butler–Wood's raw approximation (9)–(10) divided by its constant
  `(2π)^(1/2) B(a, c − a)⁻¹`: at `x = 2.5` and `x = −5` both are `0.476108647892` and
  `0.031715152133`.
- `laplaceApprox` at `m = 2` is their raw (15)–(16) divided by
  `2^(m/2) π^(m(m+1)/4) B_m(a, c − a)⁻¹`: at `x = (1.2, −0.7)` both are `0.029530710271`.
- `laplaceApprox` at `0`: `((a/c)^a ((c − a)/c)^(c−a))^m (a(c − a)/c)^(−m(m+1)/4)`, which gives
  the values `0.139788` and `0.022491` of the previous control.
- `laplaceApprox`, negative control: the product over `i < j` only, without the diagonal factors
  `a(1 − uᵢ)² + (c − a) uᵢ²`, gives `L(x)/L(0) = 1.345496` at `x = (1.2, −0.7)`, against
  `1.312998`.

## Downstream consumers

- BesselFunctionsOfMatrixArgumentAndHankelTransforms copies `coordDeriv` (Conventions) and uses
  Kummer's transformation (§3.2), the analyticity of the eigenvalue functions (§4.1) and the
  confluent system (§4.3), from which it derives the Bessel system of `₀F₁` by the upper confluence
  (`₁F₁(a; c; X/a) → ₀F₁(; c; X)` as `a → ∞`, HypergeometricFunctionsOfMatrixArgument §4.4).
- MatrixVariateDistributionsAndLatentRoots uses Kummer's transformation (§3.2) for the distribution
  of the largest root, and the truncation bound (§6.1) for its computation.

## Scope and ownership

This roadmap owns:
- the Euler integral `gaussEuler` with its integrability and analyticity on `X < I`, tube
  continuation and Pfaff and Euler transformations (Layer 1); its agreement with the series on
  the ball is the consumed instance of HypergeometricFunctionsOfMatrixArgument §4.2;
- the Gauss sum at `I`, its threshold and the limit at `I` (Layer 2);
- the uniform convergence of the series in the parameters and the Pfaff, Euler and Kummer
  transformations of the series for all parameters (Layer 3);
- the eigenvalue functions `eigFun`, the operators `coordDeriv`, `gaussOp`, `kummerOp`, the two
  radial systems and their uniqueness theorems (Layer 4);
- the second-kind function `psi` with its convergence, values, transformation, confluence and
  system (Layer 5);
- the truncation bound, the rays of `₁F₁` and the expansion of `Ψ` (Layer 6);
- `saddleRoot`, `laplaceApprox` and `butlerWood` with their exact properties (Layer 7).

It does not own:
- the series `pfq`, its convergence, its grouping by degree, its Laplace and beta recurrences, its
  confluence limits and the terminating Gauss sum `₂F₁(−N, b; c; I)`, which are
  HypergeometricFunctionsOfMatrixArgument; the Euler integral of `₁F₁` and the Laplace pair
  `∫ etr(−S X) Δ(X)^(b−h) ₁F₁(a; c; X^(1/2) Y X^(1/2)) dX`
  `= Γ_m(b) Δ(S)^(−b) ₂F₁(a, b; c; S^(−1/2) Y S^(−1/2))` are instances of its §4.2 and §4.1;
- zonal polynomials and their integrals (ZonalPolynomialsOfMatrixArgument) and the gamma and beta
  integrals and Laplace transforms of the cone (GammaBetaAndLaplaceIntegralsOnMatrixCones);
- the scalar functions at `m = 1` (SpecialFunctionsHypergeometric, SpecialFunctionsConfluent);
- Bessel functions of matrix argument and Hankel transforms
  (BesselFunctionsOfMatrixArgumentAndHankelTransforms), and matrix-variate distributions and
  latent roots (MatrixVariateDistributionsAndLatentRoots).

## Exact supplier contracts

### From Mathlib

- `Function.update`, `Pi.single`, `deriv`: the coordinate derivative `coordDeriv` (Conventions,
  §4.2).
- `Real.sqrt`: `saddleRoot` and `laplaceApprox` (7.1, 7.2).
- `hasDerivAt_integral_of_dominated_loc_of_deriv_le`: differentiation under the integral (1.1,
  1.2, 5.3).
- `AnalyticOnNhd.eqOn_of_preconnected_of_eventuallyEq`,
  `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`, `Convex.isPreconnected`,
  `Set.Countable.isPathConnected_compl_of_one_lt_rank`: the identity theorem and the connectedness
  of the domains (1.1, 1.2, 2.1, 3.1, 3.2, 4.2).
- `Complex.GammaSeq_tendsto_Gamma`, `Complex.Gamma_add_nat_div_Gamma_eq`,
  `Complex.Gamma_neg_nat_eq_zero`: Gamma asymptotics and the pole convention (2.1).
- `MeasureTheory.integral_tsum_of_summable_integral_norm`: term-by-term integration (2.1).
- `differentiableOn_tsum_of_summable_norm`: holomorphy of the series in the parameters (2.1, 3.1,
  3.2).
- `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`: limits of integrals along
  countably generated filters (2.2, 5.3, 6.2).
- `TendstoLocallyUniformlyOn.deriv`: derivatives of limits (4.3).
- `taylor_mean_remainder_lagrange`: Taylor remainders (6.1, 6.3).

### From Tau Ceti

- `TauCeti.selfAdjointDiagonal`: the diagonal matrix of a real vector (Conventions, Layer 4).
- `TauCeti.haarProb`, `Matrix.UnitaryGroup.selfAdjointConj`: the compact group and its action,
  through the copied definitions of ZonalPolynomialsOfMatrixArgument.

### From [GammaBetaAndLaplaceIntegralsOnMatrixCones][GammaBeta]

The definitions of its *Conventions* listed above; §1.2 (the characteristic polynomial of
`X^(1/2) Y X^(1/2)` is symmetric in `X` and `Y`, hence the determinant interchange); §2.2
(congruence and inversion of the cone, invariance of `d_*X`); §3.1 (the gamma integral and its
integrability range); §3.2 (the beta integral with its integrability conjunct); §3.3 (the beta
integral of the second kind); §4.1 (the holomorphic logarithm of `Δ` on the tube, and the
uniqueness of the Laplace transform: absolutely convergent transforms that agree at every real
`S > 0` come from functions equal almost everywhere on the cone); §4.3 (the Laplace transform of
`Δ(X)^a`).

### From ZonalPolynomialsOfMatrixArgument

The definitions of its *Conventions* listed above; §3.3 (the bound `|C_κ(X)| ≤ C_κ(I) ρ^|κ|` on
`SpecBound X ρ`); §4.1 (identification with Jack polynomials); §4.2 (the trace normalization
`Σ_(|κ|=k) C_κ = (tr ·)^k` and positivity on `X ≥ 0`); §5.3 (the binomial series
`Δ(I − Y)^(−a) = Σ [a]_κ C_κ(Y)/|κ|!` on the spectral ball); §5.4 (the Laplace integral of `C_κ`);
§5.5 (the beta integral of `C_κ`).

### From HypergeometricFunctionsOfMatrixArgument

The definitions of its *Conventions* listed above; §1.3 (the scalar degree sums
`Σ_(|κ|=k) [γ]_κ C_κ(I)/k! = (m γ)_k/k!`); §2.1 (absolute and locally uniform convergence for
fixed parameters; the parameter-uniform bound has its own route in §3.1); §2.2 (the grouping by
degree and `₀F₀ = etr`, `₁F₀(a; X) = Δ(I − X)^(−a)`); §2.3 (rank one); §4.1 (the Laplace
recurrence); §4.2 (the beta recurrence); §4.4 (the upper confluence limit).

### From [JackIntegralTransforms](../JackIntegralTransforms/README.md)

§1.1a (nonnegativity of the monomial coefficients of Jack polynomials).

### From [SpecialFunctionsConfluent](../SpecialFunctionsConfluent/README.md)

§2.1 (the Laplace integral of Tricomi's function `U`), for the identification of `Ψ` at `m = 1`
in §5.1. The `m = 1` Checks cite further sections of SpecialFunctionsConfluent and
SpecialFunctionsHypergeometric for comparison only.

## Beyond this roadmap

- The continuation of `₂F₁` to `X < I` for parameters outside the Euler range, and to complex
  symmetric arguments beyond the tube of §1.1.
- The quaternionic matrices (`θ = 2`) and the abstract symmetric cones of Faraut and Korányi.
- The Mellin transform of `Ψ` and the contiguity relations of Faraut–Korányi, Proposition XV.3.1.
- Error bounds for the calibrated Laplace approximation, and its analogues for `₂F₁` and for the
  complex field.

## Prior formalization

The Lean project [lean-SFMAT](https://github.com/bjbraams/lean-SFMAT) (Apache 2.0), commit
`5b4696c`, states the targets of this roadmap for real symmetric matrices with admitted proofs.
It proves without `sorry`, in `SFMAT/Computation/SaddlePoint.lean`, existsUnique_saddle_root:
for `0 < a < c` the stationary quadratic has exactly one root in `(0, 1)` (§7.1, without the
closed form).

The project [lean-DLMF](https://github.com/bjbraams/lean-DLMF) (Apache 2.0), commit `a598bd8b`,
proves in `DLMF/MatrixArgument/Confluent.lean`, for real symmetric matrices and without `sorry`,
integrableOn_matrixKummerPsi (§5.1, with Tau Ceti's symmetric Lebesgue measure) and
hasIntegralOn_matrixKummerPsi_mellin (the Mellin transform of `Ψ`, beyond this roadmap); the
same file states the Euler integral and Kummer transformation of `₁F₁` with `sorry`. The
statements on `₂F₁` are in `DLMF/MatrixArgument/Gaussian.lean`, all with `sorry`:
hasIntegralOn_matrixHypergeometric2F1 (Euler integral), matrixHypergeometric2F1_pfaff,
matrixHypergeometric2F1_euler, matrixHypergeometric2F1_one (Gauss sum),
matrixHypergeometric2F1_gaussPDE and eq_matrixHypergeometric2F1_of_gaussPDE (the system and its
uniqueness). Neither project proves anything about the complex Hermitian case.

## References

- R. W. Butler and A. T. A. Wood, Laplace approximations for hypergeometric functions with matrix
  argument, *The Annals of Statistics* **30** (2002), 1155–1177.
- J. Faraut and A. Korányi, *Analysis on Symmetric Cones*, Oxford Mathematical Monographs, Oxford
  University Press, 1994.
- C. S. Herz, Bessel functions of matrix argument, *Annals of Mathematics* **61** (1955),
  474–523.
- R. J. Muirhead, *Aspects of Multivariate Statistical Theory*, Wiley, 1982.

[GammaBeta]: ../GammaBetaAndLaplaceIntegralsOnMatrixCones/README.md
