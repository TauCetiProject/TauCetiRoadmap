# Roadmap: exponential Riesz bases and Kadec's theorem

**Summary.** This roadmap develops the basic theory of non-harmonic Fourier series: expansions in
exponentials `exp(iλₙt)` on the interval `(−π, π)` whose frequencies `λₙ` are real numbers near the
integers. The space is `L²(−π, π)` with Lebesgue measure; the integer exponentials are orthogonal
there with squared norm `2π`. A family in a Hilbert space is a Riesz basis when it is the image of
a Hilbert basis indexed by the same set under a bounded operator with a bounded inverse.

The headline theorems are these.

- *Riesz bases.* In a Hilbert space a family is a Riesz basis exactly when its span is dense and
  `A ∑ |cᵢ|² ≤ ‖∑ cᵢ fᵢ‖² ≤ B ∑ |cᵢ|²` for all finite sums, with some `A > 0` and some `B`.
- *Paley–Wiener stability.* In a Banach space, if `x` has dense span, `0 ≤ r < 1` and
  `‖∑ cᵢ (xᵢ − yᵢ)‖ ≤ r ‖∑ cᵢ xᵢ‖` for all finite sums, then an invertible bounded operator `T`
  with `‖T‖ ≤ 1 + r` and `‖T⁻¹‖ ≤ 1/(1 − r)` sends every `xᵢ` to `yᵢ`.
- *Ingham's inequality.* For finitely many real frequencies at mutual distance at least `γ > 0`,
  `∫_{−T}^{T} |∑ aₖ exp(iμₖt)|² dt` is at most `(4T + 4π/γ) ∑ |aₖ|²` for every `T ≥ 0` and at
  least `(π³/(4γ)) (1 − π²/(γT)²) ∑ |aₖ|²` for every `T > π/γ`.
- *Kadec's 1/4 theorem.* If `|λₙ − n| ≤ L < 1/4` for every integer `n`, the exponentials
  `exp(iλₙt)` form a Riesz basis of `L²(−π, π)` with bounds `2π (cos πL − sin πL)²` and
  `2π (2 − cos πL + sin πL)²`. This fails at `L = 1/4`: for `λₙ = n + sign(n)/4` the lower
  bound fails and the exponentials are not a Riesz basis.
- *Sampling on Kadec sequences.* Under the same hypothesis, every function band-limited to
  `[−1/2, 1/2]` (the inverse Fourier transform, in ordinary frequency, of a square-integrable
  function vanishing outside that interval) satisfies
  `(cos πL − sin πL)² ∫ |f|² ≤ ∑ |f(λₙ)|² ≤ (2 − cos πL + sin πL)² ∫ |f|²`, and every
  square-summable sequence is the sequence `(f(λₙ))` of exactly one such `f`.

The last two items extend the energy identity and the interpolation theorem of
SamplingAndDiscreteFourierAnalysis (Layer 6) from the integers to perturbed sampling points; for
`λₙ = n` they are those theorems with band limit `1/2`. Band-limited functions are the
restrictions to the real line of the Paley–Wiener functions of
DiracScatteringAndNonlinearFourierTransform §2.7. The general basis theory of Layer 1 sits beside
the Schauder basis theory of Mathlib, Tau Ceti and BanachSpaceTheory.

Layer 1 treats Riesz bases and the Paley–Wiener stability theorem. Layer 2, Ingham's inequality, is
independent of Layer 1. Layer 3 proves Kadec's estimate and theorem from Layer 1, and the failure at
`1/4` from Layer 1's characterisation. Layer 4 transfers Layer 3 to sampling and interpolation of
band-limited functions.

## Conventions

- **Scalars and inner products.** Inner products are conjugate-linear in the first argument, as in
  Mathlib. `𝕜` is `ℝ` or `ℂ` (`RCLike`) in Layer 1's Hilbert-space statements; the Paley–Wiener
  theorem 1.2 holds over any nontrivially normed field.
- **Finite sums.** Bounds on "all finite sums" quantify over a finite set `s` of indices and an
  arbitrary coefficient function `c`, and concern `∑_{i ∈ s} cᵢ fᵢ` and `∑_{i ∈ s} |cᵢ|²`.
- **Riesz bases.** `IsRieszBasis 𝕜 f` for `f : ι → E` says: there are a Hilbert basis `b` of `E`
  indexed by `ι` and a continuous linear equivalence `T : E ≃ E` with `T(bᵢ) = fᵢ` for every `i`.
  This is Heil's definition (a basis equivalent to an orthonormal basis) for an arbitrary index
  set.
- **The space `L²(−π, π)`.** It is Mathlib's `Lp ℂ 2` of Lebesgue measure restricted to
  `(−π, π]`, with `⟨u, v⟩ = ∫_{−π}^{π} conj(u) v`. For real `r`, `e_r` (Lean `expL2 r`) is the class
  of `t ↦ exp(irt)`; for integers `m ≠ n`, `⟨e_m, e_n⟩ = 0`, and `‖e_r‖² = 2π` for every real `r`.
  For real `a ≠ b`, `⟨e_a, e_b⟩ = 2 sin(π(b − a))/(b − a)` (`MeasureTheory.L2.inner_def` and
  `integral_exp_mul_complex`).
- **Kadec sequences.** A hypothesis `|λₙ − n| ≤ L` is for every `n ∈ ℤ`, including `n = 0`; it
  forces `L ≥ 0`.
- **Band-limited functions.** `IsBandLimited B f` is copied verbatim from
  SamplingAndDiscreteFourierAnalysis §6.1: `f = 𝓕⁻G` for a square-integrable `G` with `G(ξ) = 0`
  when `|ξ| > B`, where `𝓕⁻G(x) = ∫ exp(2πixξ) G(ξ) dξ` (Mathlib's convention, ordinary frequency).
  Band limit `1/2` corresponds to the interval `(−π, π)` through `t = 2πξ`.
- **Harmonic numbers.** `H_N = ∑_{k=1}^{N} 1/k` (Mathlib's `harmonic N`).

## Layer 1: Riesz bases and their stability

### 1.1 Characterisation of Riesz bases

Define `IsRieszBasis` (Conventions). Prove `isRieszBasis_iff`: in a Hilbert space `E` over `𝕜`, a
family `f : ι → E` is a Riesz basis if and only if the closure of its span is `E` and there are
`A > 0` and `B` with `A ∑_{i ∈ s} |cᵢ|² ≤ ‖∑_{i ∈ s} cᵢ fᵢ‖² ≤ B ∑_{i ∈ s} |cᵢ|²` for every finite
`s` and every `c`. Heil states this for sequences ([H, Theorem 11.9, (a) ⇔ (d), pp. 75–76]); the
statement here allows any index type, with the same route. PaperLib proves this equivalence for
its definition of Riesz bases by the two bounds and a dense span (Prior formalization).

Route. (⇒) Let `f = T ∘ b`. For finite `s`, `∑ cᵢ fᵢ = T(∑ cᵢ bᵢ)` and `‖∑ cᵢ bᵢ‖² = ∑ |cᵢ|²` by
orthonormality (`HilbertBasis.orthonormal`), so `‖T⁻¹‖⁻² ∑ |cᵢ|² ≤ ‖∑ cᵢ fᵢ‖² ≤ ‖T‖² ∑ |cᵢ|²`;
take `B = ‖T‖²` and `A = ‖T⁻¹‖⁻²` when `E ≠ 0`, and `A = 1` when `E = 0` (then `ι` is empty, an
orthonormal family in the zero space being empty, and all sums vanish). The span of `b` is dense
(`HilbertBasis.dense_span`) and the homeomorphism `T` maps it onto the span of `f`.
(⇐) On finitely supported elements of `ℓ²(ι, 𝕜)`, a dense subspace (`lp.single`,
`lp.hasSum_single`), the map `c ↦ ∑ cᵢ fᵢ` has norm at most `√B`; extend it
(`ContinuousLinearMap.extend`) to `U : ℓ²(ι, 𝕜) → E`, which satisfies `√A ‖c‖ ≤ ‖Uc‖` by
continuity. So `U` is injective with closed range, and its range contains the span of `f`, which is
dense: `U` is bijective, a continuous linear equivalence (`ContinuousLinearEquiv.ofBijective`). The
operator `U*U` is positive with `U*U ≥ A`; let `P` be its square root (`CFC.sqrt`), positive and
invertible. Then `V = U P⁻¹` satisfies `⟨Vc, Vd⟩ = ⟨P⁻¹U*UP⁻¹c, d⟩ = ⟨c, d⟩` and is bijective,
so it is a linear isometric equivalence `ℓ²(ι, 𝕜) ≃ E`, and `b = HilbertBasis.ofRepr V⁻¹` is a
Hilbert basis with `bᵢ = V(single i 1)`. The equivalence `T = U V⁻¹` of `E` has
`T(bᵢ) = U(single i 1) = fᵢ`.

**Checks.**
- In `ℂ²` with the standard basis `(e₁, e₂)`, the family `(e₁, e₁ + e₂)` has Gram matrix
  `[[1, 1], [1, 2]]` with eigenvalues `(3 ± √5)/2`; it is a Riesz basis with best constants
  `A = (3 − √5)/2`, `B = (3 + √5)/2`.
- The lower bound is needed: in `ℓ²(ℕ)` the family `fₙ = eₙ/(n + 1)` has dense span and
  `‖∑ cₙ fₙ‖² = ∑ |cₙ|²/(n + 1)²`, so the upper bound holds with `B = 1`, but `c = single n 1`
  gives ratio `(n + 1)⁻²`, so no `A > 0` exists, and `f` is not a Riesz basis.
- Density is needed: `(e₂, e₄, e₆, …)` in `ℓ²(ℕ)` satisfies both bounds with `A = B = 1` and is not
  a Riesz basis of `ℓ²(ℕ)`, since a continuous linear equivalence maps a Hilbert basis to a family
  with dense span.

*Needs:* Mathlib `HilbertBasis`, `HilbertBasis.orthonormal`, `HilbertBasis.dense_span`,
`HilbertBasis.ofRepr`, `lp.single`, `lp.hasSum_single`, `ContinuousLinearMap.extend`,
`ContinuousLinearEquiv.ofBijective`, `ContinuousLinearMap.adjoint`, `CFC.sqrt`.

### 1.2 The Paley–Wiener stability theorem

Prove `paleyWiener_stability`: let `X` be a Banach space over a nontrivially normed field, let
`x, y : β → X` with the span of `x` dense, and let `0 ≤ r < 1` with
`‖∑_{i ∈ s} cᵢ (xᵢ − yᵢ)‖ ≤ r ‖∑_{i ∈ s} cᵢ xᵢ‖` for every finite `s` and every `c`. Then there is a
continuous linear equivalence `T` of `X` with `T(xᵢ) = yᵢ` for every `i`, `‖T‖ ≤ 1 + r` and
`‖T⁻¹‖ ≤ (1 − r)⁻¹` ([AA, Theorem A.1, p. 8], which assumes that `x` is a basis and concludes that
`y` is one, and for Riesz constants `A`, `B` of `x` gives `(1 − r)² A` and `(1 + r)² B` for `y`;
Paley and Wiener's theorem). The hypothesis here is only that the span of `x` is dense.
(Proved here.) PaperLib proves the Riesz-basis consequence in a Hilbert space, starting from a
Riesz basis `x` (Prior formalization).

Route. Let `D` be the span of `x`. Define `S₀ : D → X` by `S₀(∑ cᵢ xᵢ) = ∑ cᵢ (xᵢ − yᵢ)`. It is
well defined: if two finite combinations of the `xᵢ` are equal, their difference, a finite
combination with coefficients `c − c′` over the union of the two index sets, is `0`, and the
hypothesis bounds `‖∑ (cᵢ − c′ᵢ)(xᵢ − yᵢ)‖` by `r · 0`. It is linear with `‖S₀ v‖ ≤ r ‖v‖`. Extend
it along the dense inclusion of `D` (`ContinuousLinearMap.extend`) to `S : X → X` with `‖S‖ ≤ r`.
As `‖S‖ < 1`, `T = 1 − S` is a unit (`IsUnit.one_sub_of_norm_lt_one`), a continuous linear
equivalence (`ContinuousLinearEquiv.ofUnit`), with `T⁻¹ = ∑_k S^k`, so `‖T⁻¹‖ ≤ ∑ r^k = (1 − r)⁻¹`,
and `‖T‖ ≤ 1 + r`. Finally `T(xᵢ) = xᵢ − (xᵢ − yᵢ) = yᵢ`. If `X = 0` every operator has norm `0`
and the bounds hold because `r ≥ 0`.

Consequences used later: `y` has dense span; if `x` is a Riesz basis, `x = R ∘ b`, then
`y = (T R) ∘ b` is a Riesz basis; and for every finite sum,
`(1 − r) ‖∑ cᵢ xᵢ‖ ≤ ‖∑ cᵢ yᵢ‖ ≤ (1 + r) ‖∑ cᵢ xᵢ‖` by the triangle inequality. If `x` is a
generalized Schauder basis, `y` is its image under `T` and hence a basis (Tau Ceti
`GeneralSchauderBasis.map`).

**Checks.**
- `r < 1` is needed: in `X = ℂ` with `x = 1`, `y = 0`, `r = 1`, the hypothesis
  `‖c · 1‖ ≤ 1 · ‖c‖` holds, and no equivalence sends `1` to `0`.
- Both norm bounds are attained: `y = (1 + r) x` satisfies the hypothesis with equality and forces
  `T = (1 + r)·1` on the span, so `‖T‖ = 1 + r` when `X ≠ 0`; `y = (1 − r) x` gives
  `‖T⁻¹‖ = (1 − r)⁻¹`.
- The hypothesis is weaker than the summable one of the small perturbation theorem
  (BanachSpaceTheory §3.1, Tau Ceti `GeneralSchauderBasis.smallPerturbationEquiv`): in `ℓ²(ℕ)`
  with the unit vectors `xₙ = eₙ` and `yₙ = eₙ + ε e_{n+1}`, `0 < ε < 1`, one has
  `‖∑ cₙ (xₙ − yₙ)‖ = ε ‖∑ cₙ eₙ‖`, so 1.2 applies with `r = ε`, while
  `∑ ‖eₙ*‖ ‖xₙ − yₙ‖ = ∑ ε` diverges. Conversely, Heil's estimate (7.4) [H, pp. 54–55] shows that
  `θ = ∑ ‖xₙ*‖ ‖xₙ − yₙ‖ < 1` for a basis `x` gives the hypothesis of 1.2 with `r = θ`.

*Needs:* Mathlib `ContinuousLinearMap.extend`, `IsUnit.one_sub_of_norm_lt_one`,
`ContinuousLinearEquiv.ofUnit`.

### Examples

- The integer exponentials `e_n`, `n ∈ ℤ`, in `L²(−π, π)` are a Riesz basis with `A = B = 2π`:
  `(2π)^{−1/2} e_n` is a Hilbert basis (3.2, route step 1) and `T = (2π)^{1/2}·1`.
- For a constant shift `λₙ = n + a`, `e_{λₙ} = e^{iat} e_n`, and multiplication by `e^{iat}` is a
  unitary operator of `L²(−π, π)`; so `(e_{λₙ})` is a Riesz basis with `A = B = 2π` for every
  real `a`, although `|λₙ − n| = |a|` may exceed `1/4`.

### Dependencies

Mathlib only.

## Layer 2: Ingham's inequality

Both inequalities concern a finite set `s` of indices, real frequencies `μₖ` with
`|μ_j − μ_k| ≥ γ > 0` for distinct `j, k ∈ s`, complex coefficients `aₖ` and
`P(t) = ∑_{k ∈ s} aₖ exp(iμₖt)`. The source [JS, §2.1] uses `exp(2πiνₖu)`, gap `1` and the interval
`[−S/2, S/2]`; with `νₖ = μₖ/γ`, `u = γt/(2π)` and `S = γT/π`,
`∫_{−T}^{T} |P(t)|² dt = (2π/γ) ∫_{−S/2}^{S/2} |∑ aₖ exp(2πiνₖu)|² du`, and the `νₖ` are at mutual
distance at least `1`. Both routes use the function `h(x) = cos(πx)` for `|x| ≤ 1/2` and
`h(x) = 0` otherwise, with `ĥ(ξ) = ∫ h(x) exp(−2πixξ) dx = (2/π) cos(πξ)/(1 − 4ξ²)` (value `1/2`
at `ξ = ±1/2`), and the identity `∫ Ĝ(u) |∑ aₖ exp(2πiνₖu)|² du = ∑_{j,k} conj(a_j) aₖ G(ν_j − νₖ)`
for an even, continuous, integrable `G` with integrable transform `Ĝ`: expand `|Q|²` and use
`∫ Ĝ(u) exp(2πi(νₖ − ν_j)u) du = G(νₖ − ν_j)` (Fourier inversion,
`Continuous.fourierInv_fourier_eq`) and evenness. Transforms of convolutions of integrable
functions are products (`Real.fourier_mul_convolution_eq`), and `(h′)^(ξ) = 2πiξ ĥ(ξ)` by
integration by parts, as `h(±1/2) = 0`.

Ingham-type inequalities with other constants are proved in PaperLib, hgt and
countably-infinite-dimension-meyer-spaces (Prior formalization); the constants of 2.1 and 2.2 are
new here.

### 2.1 Ingham's upper inequality

Prove `ingham_upper`: for every `T ≥ 0`,
`∫_{−T}^{T} |P(t)|² dt ≤ (4T + 4π/γ) ∑_{k ∈ s} |aₖ|²` ([JS, Proposition 2.1, p. 5], in the
normalisation above: `(1/S) ∫_{−S/2}^{S/2} |∑ aₖ exp(2πiνₖu)|² du ≤ (2(S + 1)/S) ∑ |aₖ|²`).

Route (the source's proof). Let `g = h ∗ h`: it is even, continuous, nonnegative, vanishes outside
`(−1, 1)`, `g(0) = ∫ h² = 1/2`, and `ĝ = ĥ² ≥ 0`. On `[0, 1/2]`,
`ĥ(ξ) = 2 ∫_0^{1/2} cos(πx) cos(2πxξ) dx` is nonincreasing, as `2πxξ ∈ [0, π/2]`, so
`ĥ ≥ ĥ(1/2) = 1/2` and `ĝ ≥ 1/4` on `[−1/2, 1/2]`. Hence
`∫_{−1/2}^{1/2} |Q|² ≤ 4 ∫ ĝ |Q|² = 4 ∑_{j,k} conj(a_j) aₖ g(ν_j − νₖ) = 4 g(0) ∑ |aₖ|² = 2 ∑ |aₖ|²`
for `Q(u) = ∑ aₖ exp(2πiνₖu)`, since `g(ν_j − νₖ) = 0` for `j ≠ k`. Replacing `aₖ` by
`aₖ exp(2πiνₖc)` gives the same bound on every interval of length `1`. Cover `[−S/2, S/2]` by
`⌈S⌉ ≤ S + 1` such intervals: `∫_{−S/2}^{S/2} |Q|² ≤ 2(S + 1) ∑ |aₖ|²`. Multiplying by `2π/γ`
gives `(4π/γ)(γT/π + 1) = 4T + 4π/γ`.

**Checks.**
- Integer frequencies, `γ = 1`, `T = π`: by orthogonality the integral is `2π ∑ |aₖ|²`, below the
  bound `8π ∑ |aₖ|²`.
- One frequency: the integral is `2T |a|² ≤ (4T + 4π/γ) |a|²`.

*Needs:* Mathlib `Continuous.fourierInv_fourier_eq`, `Real.fourierInv_eq`,
`Real.fourier_mul_convolution_eq`. (Proved here, following [JS].)

### 2.2 Ingham's lower inequality

Prove `ingham_lower`: for every `T > π/γ`,
`(π³/(4γ)) (1 − π²/(γT)²) ∑_{k ∈ s} |aₖ|² ≤ ∫_{−T}^{T} |P(t)|² dt`.

Route ([JS, proof of Proposition 2.2, first step, inequality (2.3), pp. 6–7], which is written for
`1 < S ≤ 2` and uses only `S > 1`). With `S = γT/π > 1`, let
`G = π²S² (h ∗ h) + h′ ∗ h′`, where `h′(x) = −π sin(πx)` on `[−1/2, 1/2]` and `0` outside is the
almost-everywhere derivative of the Lipschitz function `h`. `G` is continuous, even, real and
vanishes outside `(−1, 1)`; `Ĝ(ξ) = π²(S² − 4ξ²) ĥ(ξ)²`, which is `O(ξ⁻²)`, hence integrable, is
nonnegative on `[−S/2, S/2]` and nonpositive outside; and
`G(0) = π²S² ∫ h² − ∫ h′² = (π²/2)(S² − 1)`. On `[−S/2, S/2]`,
`Ĝ ≤ π²S² ĥ(0)² = 4S²`. Hence
`4S² ∫_{−S/2}^{S/2} |Q|² ≥ ∫_{−S/2}^{S/2} Ĝ |Q|² ≥ ∫ Ĝ |Q|²` and
`∫ Ĝ |Q|² = ∑_{j,k} conj(a_j) aₖ G(νₖ − ν_j) = (π²/2)(S² − 1) ∑ |aₖ|²`, that is
`∫_{−S/2}^{S/2} |Q|² ≥ (π²/8)(1 − 1/S²) ∑ |aₖ|²`. Multiplying
by `2π/γ` gives `(π³/(4γ))(1 − π²/(γT)²)`. (Proved here, following [JS].)

**Checks.**
- Two frequencies `0` and `1` (`γ = 1`), `a = (1, −1)`: the integral is `4T − 4 sin T`; at
  `T = 3π/2` it is `6π + 4 ≈ 22.85`, between the lower bound `2 · (π³/4)(1 − 4/9) = 5π³/18 ≈ 8.61`
  and the upper bound of 2.1, `2 · (6π + 4π) = 20π ≈ 62.83`.
- As `T` decreases to `π/γ` the lower bound tends to `0`.
- Separation is needed: two equal frequencies with `a = (1, −1)` give `P = 0`, while the bound is
  positive for `T > π/γ`.

*Needs:* Mathlib `Continuous.fourierInv_fourier_eq`, `Real.fourierInv_eq`,
`Real.fourier_mul_convolution_eq`.

### Examples

For the Kadec sequences of Layer 3, `|λₙ − n| ≤ L < 1/4` gives mutual distances at least
`γ = 1 − 2L > 1/2`, so 2.2 gives a lower bound on every interval `(−T, T)` with
`T > π/(1 − 2L)`, longer than `(−π, π)`; Layer 3 is needed for `(−π, π)` itself.

### Dependencies

Mathlib only.

## Layer 3: Kadec's 1/4 theorem

Define `expL2 r` (Conventions). Write `δₙ = λₙ − n`.

### 3.1 Kadec's estimate

Prove `kadec_estimate`: if `|λₙ − n| ≤ L ≤ 1/4` for every `n ∈ ℤ`, then for every finite `s ⊆ ℤ`
and every `c`, `‖∑_{n ∈ s} cₙ (e_n − e_{λₙ})‖ ≤ (1 − cos πL + sin πL) ‖∑_{n ∈ s} cₙ e_n‖`
([AA, Appendix A, proof of Theorem 1.2, pp. 8–10], which carries out Kadec's argument on intervals
of length `2k`; the interval `(−π, π)` is the same computation with `2k = 1` after `t = 2πx`). The
source states the estimate for `L < 1/4`; the route below covers `L = 1/4`, where the constant is
`1`. For `L < 1/4` the estimate is proved in PaperLib (Prior formalization).

Route. For real `δ` with `|δ| < 1/2` and `t ∈ [−π, π]`:

- `cos(δt) = s(δ) + ∑_{l ≥ 1} βₗ(δ) cos(lt)` with `s(δ) = sin(πδ)/(πδ)` (`s(0) = 1`) and
  `βₗ(δ) = (−1)^l 2δ sin(πδ)/(π(δ² − l²))`;
- `sin(δt) = ∑_{l ≥ 1} γₗ(δ) sin((l − 1/2)t)` with
  `γₗ(δ) = (−1)^{l+1} 2δ cos(πδ)/(π((l − 1/2)² − δ²))`.

Both series converge absolutely and uniformly, the coefficients being `O(l⁻²)`. Proof of the
expansions: for a continuous `u : ℝ → ℂ` with `u(−π) = u(π)`, the function
`ũ = AddCircle.liftIoc (2π) (−π) u` is continuous on `AddCircle (2π)`
(`AddCircle.liftIoc_continuous`), agrees with `u` at every `t ∈ (−π, π]`
(`AddCircle.liftIoc_coe_apply`), and has Fourier coefficients
`aₘ = (1/2π) ∫_{−π}^{π} e^{−imt} u(t) dt` (`fourierCoeff_liftIoc_eq`, `fourierCoeffOn_eq_integral`);
if these are summable, `ũ` is the uniform sum of its Fourier series
(`hasSum_fourier_series_of_summable`, a `HasSum` in `C(AddCircle (2π), ℂ)`), so evaluation at
`t ∈ [−π, π]` gives `u(t) = ∑_m aₘ e^{imt}`. For `u(t) = cos(δt)` the coefficients are
`a₀ = s(δ)` and `a_{±l} = βₗ(δ)/2`, computed by integrating
`cos(δt) e^{−imt} = (e^{i(δ−m)t} + e^{−i(δ+m)t})/2` (`integral_exp_mul_complex` when `δ ± m ≠ 0`,
which for `|δ| < 1/2` fails only at `δ = m = 0`, where the integrand is `1`), and pairing `l`
with `−l` gives the cosine series. For the second,
`w(t) = e^{it/2} sin(δt)` has `w(π) = w(−π) = i sin(πδ)`; its coefficients
`ŵ(m) = (−i/2π) ∫_{−π}^{π} sin(δt) sin((m − 1/2)t) dt` are computed in the same way, satisfy
`ŵ(1 − m) = −ŵ(m)` and are `O(m⁻²)`; summing the Fourier series of `w`, multiplying by `e^{−it/2}`
and pairing `m ≥ 1` with `1 − m` gives the sine series, with
`(1/π) ∫_{−π}^{π} sin(δt) sin((l − 1/2)t) dt = γₗ(δ)`.

Then `e_n − e_{λₙ} = e_n ((1 − cos δₙt) − i sin δₙt)`, and for finite `s`
`∑ cₙ (e_n − e_{λₙ})` equals `∑ cₙ (1 − s(δₙ)) e_n − ∑_l cos(lt) ∑ cₙ βₗ(δₙ) e_n` minus
`i ∑_l sin((l − 1/2)t) ∑ cₙ γₗ(δₙ) e_n`, the `l`-series converging uniformly on `[−π, π]`. Cut
the `l`-series at `l ≤ Λ`: the remainder `R_Λ` is bounded pointwise by
`ρ_Λ = ∑_{n ∈ s} |cₙ| ∑_{l > Λ} (|βₗ(δₙ)| + |γₗ(δₙ)|)`, so `‖R_Λ‖ ≤ (2π)^{1/2} ρ_Λ → 0`
(`MeasureTheory.Lp.norm_le_of_ae_bound`), and it suffices to bound the finite part. By the
triangle inequality, multiplication by a function bounded by `1` not increasing the `L²` norm, and
`‖∑ dₙ e_n‖² = 2π ∑ |dₙ|²` for finite sums (the inner products of the Conventions), and then
letting `Λ → ∞`,
`‖∑ cₙ (e_n − e_{λₙ})‖ ≤ (sup |1 − s(δₙ)| + ∑_l sup |βₗ(δₙ)| + ∑_l sup |γₗ(δₙ)|) ‖∑ cₙ e_n‖`,
suprema over `n ∈ s`. On `[0, 1/4]` the functions `1 − s(δ)`, `|βₗ(δ)|` and `|γₗ(δ)|`, all even in
`δ`, are nondecreasing in `|δ|`: `s` decreases on `[0, 1]`; the numerators `δ sin(πδ)` and
`δ cos(πδ)` increase (the derivative of the latter is `cos πδ − πδ sin πδ ≥ (1 − π/4) cos(π/4) > 0`)
and the denominators `l² − δ²`, `(l − 1/2)² − δ²` are positive and nonincreasing. So each supremum
is at most the value at `δ = L`. For `0 < L ≤ 1/4`, the cotangent expansion
`π cot(πx) = 1/x + ∑_{n ≥ 1} (1/(x − n) + 1/(x + n))` (`cot_series_rep`, `x ∉ ℤ`) gives
`∑_l 2L/(l² − L²) = 1/L − π cot(πL)` at `x = L`, and at `x = 1/2 − L`, after regrouping the
partial sums (they differ by a term tending to `0`),
`∑_l 2L/((l − 1/2)² − L²) = π cot(π(1/2 − L)) = π tan(πL)`. Hence
`∑ |βₗ(L)| = sin(πL)/(πL) − cos(πL)` and `∑ |γₗ(L)| = sin(πL)`, and the total is
`1 − sin(πL)/(πL) + sin(πL)/(πL) − cos(πL) + sin(πL) = 1 − cos πL + sin πL`. For `L = 0` every
`δₙ = 0` and both sides are `0`. (Proved here, following [AA].)

**Checks.**
- `L = 1/4` gives the constant `1 − √2/2 + √2/2 = 1`, and `L = 0` gives `0`.
- One term, `s = {0}`, `λ₀ = 1/4`: `‖e_0 − e_{1/4}‖² = 4π − 8√2` and `‖e_0‖² = 2π`, so the ratio of
  squared norms is `2 − 4√2/π ≈ 0.199`, below `1`.

*Needs:* Mathlib `AddCircle.liftIoc`, `AddCircle.liftIoc_continuous`,
`AddCircle.liftIoc_coe_apply`, `fourierCoeff_liftIoc_eq`, `fourierCoeffOn_eq_integral`,
`hasSum_fourier_series_of_summable`, `integral_exp_mul_complex`, `MeasureTheory.L2.inner_def`,
`MeasureTheory.Lp.norm_le_of_ae_bound`, `cot_series_rep`.

### 3.2 Kadec's 1/4 theorem

Prove `kadec_one_quarter`: if `|λₙ − n| ≤ L < 1/4` for every `n ∈ ℤ`, then `(e_{λₙ})_{n ∈ ℤ}` is a
Riesz basis of `L²(−π, π)` and, for every finite `s` and every `c`,
`2π (cos πL − sin πL)² ∑ |cₙ|² ≤ ‖∑ cₙ e_{λₙ}‖² ≤ 2π (2 − cos πL + sin πL)² ∑ |cₙ|²`
([AA, Theorem 1.1, p. 1], on `L²(0, 1)` with `exp(2πiλₙx)` and bounds `(cos πL − sin πL)²` and
`(2 − cos πL + sin πL)²`; the substitution `t = 2πx − π` multiplies each coefficient by a
unimodular factor and squared norms by `2π`, and turns them into the bounds here;
[B, Theorem 6.2 with d = 1, p. 16], for the normalised exponentials `(2π)^{−1/2} e_{λₙ}`).
PaperLib proves this theorem with the same bounds, and lean-CKMA proves the Riesz basis property
without explicit bounds (Prior formalization).

Route. (1) `(2π)^{−1/2} e_n`, `n ∈ ℤ`, is a Hilbert basis of `L²(−π, π)`: transport Mathlib's
`fourierBasis` on `AddCircle (2π)` along the measure-preserving map of `(−π, π]` onto the circle
(`AddCircle.measurePreserving_mk` with `t = −π`); the measure of `fourierBasis` is the Haar
probability measure, and `volume = 2π · haarAddCircle` (`AddCircle.volume_eq_smul_haarAddCircle`),
so squared norms are multiplied by `2π`, and `fourier n` corresponds to `e_n`. (2) Put
`r = 1 − cos πL + sin πL`; `0 ≤ L < 1/4` gives `0 ≤ r < 1`, as `sin πL < cos πL`. (3) 3.1 is the
hypothesis of 1.2 with `x_n = e_n`, `y_n = e_{λₙ}`; the span of the `e_n` is dense by (1). 1.2 gives
`T` with `T(e_n) = e_{λₙ}`, so `e_{λₙ} = (T ∘ (2π)^{1/2}·1)(b_n)` with `b` the Hilbert basis of (1):
a Riesz basis. (4) By the consequences listed in 1.2,
`(1 − r) ‖∑ cₙ e_n‖ ≤ ‖∑ cₙ e_{λₙ}‖ ≤ (1 + r) ‖∑ cₙ e_n‖`, with `‖∑ cₙ e_n‖² = 2π ∑ |cₙ|²`,
`1 − r = cos πL − sin πL ≥ 0` and `1 + r = 2 − cos πL + sin πL`.

**Checks.**
- `L = 0` gives `A = B = 2π`, Parseval's identity for the integer exponentials.
- The bounds are consistent with the constant shifts of the Layer 1 Examples: for `λₙ = n + a`,
  `|a| ≤ L`, the value `2π ∑ |cₙ|²` lies between them, as `(cos πL − sin πL)² ≤ 1` and
  `(2 − cos πL + sin πL)² ≥ 1` for `0 ≤ L < 1/4`.

*Needs:* 1.2, 3.1; Mathlib `fourierBasis`, `AddCircle.measurePreserving_mk`,
`AddCircle.volume_eq_smul_haarAddCircle`.

### 3.3 The constant 1/4 is sharp

Prove `not_isRieszBasis_quarter`: for `λₙ = n + sign(n)/4` (so `λ₀ = 0` and `|λₙ − n| = 1/4` for
`n ≠ 0`), for every `ε > 0` there are a finite `s` and `c` with `∑_{n ∈ s} |cₙ|² = 1` and
`‖∑ cₙ e_{λₙ}‖² < ε`; hence `(e_{λₙ})` is not a Riesz basis of `L²(−π, π)` ([AA, Remark after the
proof of Theorem 1.3, pp. 7–8], on `L²(−1/2, 1/2)` with `exp(2πiλₙx)`; at the start of that
proof, p. 5, the source says that its counterexample for unions of intervals is motivated by the
classical one, citing Levinson and Redheffer–Young). lean-CKMA proves the failure for every
constant above `1/4` (Prior formalization); the family here has constant exactly `1/4`.

Route. For `N ≥ 1` let `cₙ = sign(n) (−1)^n / (2|n| H_N)^{1/2}` for `1 ≤ |n| ≤ N` and `cₙ = 0`
otherwise; `∑ |cₙ|² = 2 ∑_{n ≤ N} 1/(2n H_N) = 1`. Then
`∑ cₙ e_{λₙ} = 2i ∑_{n=1}^{N} (−1)^n sin((n + 1/4)t)/(2n H_N)^{1/2}`, and with
`∫_{−π}^{π} cos((n − m)t) dt = 2π [n = m]` and
`∫_{−π}^{π} cos((n + m + 1/2)t) dt = 2 (−1)^{n+m}/(n + m + 1/2)`,
`‖∑ cₙ e_{λₙ}‖² = 2π − 2 S_N / H_N`, `S_N = ∑_{n,m=1}^{N} 1/((nm)^{1/2} (n + m + 1/2))`.
Lower bound for `S_N` ([AA, Lemmas 2.2 and 2.3, pp. 3–4]): with `S⁰_N` the same sum with
`n + m` in place of `n + m + 1/2`, the summand of `S⁰_N` is decreasing in each variable, so
`S⁰_N ≥ ∫_1^{N+1} ∫_1^{N+1} dx dy /((xy)^{1/2}(x + y)) ≥ π log(N + 1) − 8`; and
`0 ≤ S⁰_N − S_N ≤ (1/2) ∑_{n,m} (nm)^{−1/2} (n + m)^{−2} ≤ (1/8) (∑_n n^{−3/2})² = K`, a finite
constant, using `(n + m)² ≥ 4nm`. With `H_N ≤ 1 + log N` (`harmonic_le_one_add_log`),
`‖∑ cₙ e_{λₙ}‖² ≤ 2π − 2 (π log(N + 1) − 8 − K)/(1 + log N)` once the numerator is positive,
and the right side tends to `0`. For the
negation of the Riesz basis property, a Riesz basis satisfies the lower bound of 1.1 with some
`A > 0`; take `ε = A`.

**Checks.**
- `N = 1`: `c_{±1} = ∓2^{−1/2}`, `∑ cₙ e_{λₙ} = −2^{1/2} i sin(5t/4)` and its squared norm is
  `2π − 4/5`, which is `2π − 2 S_1/H_1` with `S_1 = 2/5`, `H_1 = 1`.
- The identity `‖∑ cₙ e_{λₙ}‖² = 2π − 2 S_N/H_N` holds exactly for `N = 2, 3, 5` when the norm is
  expanded with `⟨e_a, e_b⟩ = 2 sin(π(b − a))/(b − a)`.
- The family is at the boundary of 3.2: `|λₙ − n| ≤ L` holds for `L = 1/4` and for no smaller `L`.

*Needs:* 1.1; Mathlib `harmonic`, `harmonic_le_one_add_log`, `MeasureTheory.L2.inner_def`,
`integral_exp_mul_complex`.

### Examples

- `λₙ = n + (1/8) sign(n)`: 3.2 with `L = 1/8` gives the bounds `2π (cos(π/8) − sin(π/8))²`, which
  is `2π (1 − sin(π/4)) = 2π (1 − √2/2)`, and `2π (2 − cos(π/8) + sin(π/8))²`.
- For `L = 1/4` the estimate 3.1 holds with constant `1`, which is not enough for 1.2; by 3.3 no
  argument can give the Riesz basis property for every sequence with `|λₙ − n| ≤ 1/4`.

### Dependencies

Layer 1.

## Layer 4: Sampling and interpolation on Kadec sequences

### 4.1 Stable sampling

Copy `IsBandLimited` from SamplingAndDiscreteFourierAnalysis §6.1. Prove `kadec_sampling`: if
`|λₙ − n| ≤ L < 1/4` for every `n ∈ ℤ` and `f` is band-limited to `[−1/2, 1/2]`, then
`n ↦ |f(λₙ)|²` is summable and
`(cos πL − sin πL)² ∫ |f|² ≤ ∑_n |f(λₙ)|² ≤ (2 − cos πL + sin πL)² ∫ |f|²`. (Proved here.)

Route. Let `G` witness `IsBandLimited (1/2) f` and let `g ∈ L²(−π, π)` be the class of
`t ↦ G(t/(2π))`; `‖g‖² = 2π ∫ |G|²`. `G` vanishes outside `[−1/2, 1/2]` and is square-integrable,
hence integrable, and `Real.fourierInv_eq` gives
`f(λ) = ∫_{−1/2}^{1/2} G(ξ) exp(2πiλξ) dξ = (1/2π) ⟨e_{−λ}, g⟩` for every real `λ`.
(a) Plancherel: by the Hilbert basis of 3.2 step (1), `∑_m |⟨e_m, g⟩|² = 2π ‖g‖²`, and
`⟨e_m, g⟩ = 2π f(−m)`, so `∑_m |f(m)|² = ∫ |G|²`; SamplingAndDiscreteFourierAnalysis 6.2
(`memLp_and_hasSum_norm_sq` with `B = 1/2`) gives `∑_m |f(m)|² = ∫ |f|²`. So `∫ |f|² = ∫ |G|²`.
(b) Frame bounds: `μₙ = −λ_{−n}` satisfies `|μₙ − n| ≤ L`, so by 3.2 `yₙ = e_{μₙ}` is a Riesz basis
with the bounds `A = 2π (cos πL − sin πL)²`, `B = 2π (2 − cos πL + sin πL)²`. As in 1.1, synthesis
extends to a bijective `U : ℓ²(ℤ) → L²(−π, π)` with `A^{1/2} ‖a‖ ≤ ‖Ua‖ ≤ B^{1/2} ‖a‖`; its
adjoint is `U*x = (⟨yₙ, x⟩)ₙ`, `‖U*‖ = ‖U‖ ≤ B^{1/2}` and `(U*)⁻¹ = (U⁻¹)*` has norm at most
`A^{−1/2}`, so `A ‖x‖² ≤ ∑ |⟨yₙ, x⟩|² ≤ B ‖x‖²`, the sum converging. (c) With `x = g`,
`⟨yₙ, g⟩ = ⟨e_{−λ_{−n}}, g⟩ = 2π f(λ_{−n})`; reindexing `n ↦ −n`,
`A · 2π ∫ |f|² ≤ 4π² ∑ |f(λₙ)|² ≤ B · 2π ∫ |f|²`, which is the claim.

**Checks.**
- `λₙ = n`, `L = 0`: both constants are `1`, and the statement is the energy identity
  `∑ |f(n)|² = ∫ |f|²` of SamplingAndDiscreteFourierAnalysis 6.2 with `B = 1/2`.
- For a constant shift `λₙ = n + a`, `x ↦ f(x + a)` is band-limited to `[−1/2, 1/2]` with the same
  `∫ |f|²` (spectrum `G(ξ) exp(2πiaξ)`), so 6.2 gives `∑ |f(n + a)|² = ∫ |f|²` exactly; for
  `f(t) = sin(πt)/(πt)` (spectrum the indicator of `[−1/2, 1/2]`, `∫ |f|² = 1`) this is
  `∑_n sin²(πa)/(π²(n + a)²) = 1`, inside the bounds of 4.1 for `|a| ≤ L < 1/4`.

*Needs:* 3.2; SamplingAndDiscreteFourierAnalysis 6.1 (`IsBandLimited`), 6.2
(`memLp_and_hasSum_norm_sq`); Mathlib `Real.fourierInv_eq`, `HilbertBasis.hasSum_repr`,
`ContinuousLinearMap.adjoint`, `ContinuousLinearMap.extend`.

### 4.2 Interpolation

Prove `kadec_interpolation`: if `|λₙ − n| ≤ L < 1/4` for every `n ∈ ℤ`, then for every
`c : ℤ → ℂ` with `∑ |cₙ|²` finite there is exactly one `f` band-limited to `[−1/2, 1/2]` with
`f(λₙ) = cₙ` for every `n`. (Proved here.)

Route. Existence: with `U` and `yₙ = e_{−λ_{−n}}` as in 4.1, `U*` is bijective onto `ℓ²(ℤ)`; let
`x = (U*)⁻¹ a` with `aₙ = 2π c_{−n}`, so `⟨yₙ, x⟩ = 2π c_{−n}`. Let `G(ξ)` be a representative
of `x` at `2πξ` for `|ξ| ≤ 1/2` and `0` otherwise; `G` is square-integrable and vanishes outside
`[−1/2, 1/2]`, so `f = 𝓕⁻G` is band-limited to `[−1/2, 1/2]`, and as in 4.1
`f(λ_m) = (1/2π) ⟨y_{−m}, x⟩ = c_m`. Uniqueness: if `f₁`, `f₂` both qualify with spectra `G₁`, `G₂`,
then `f = f₁ − f₂ = 𝓕⁻(G₁ − G₂)` (the spectra are integrable) is band-limited with `f(λₙ) = 0`
for every `n`; 4.1 gives `(cos πL − sin πL)² ∫ |f|² ≤ 0` with `cos πL − sin πL > 0`, so
`∫ |G₁ − G₂|² = ∫ |f|² = 0` by step (a) of 4.1, `G₁ = G₂` almost everywhere, and
`f = 𝓕⁻(G₁ − G₂) = 0` at every point.

**Checks.**
- `λₙ = n`: the statement is SamplingAndDiscreteFourierAnalysis 6.4 with `B = 1/2`.
- Square-summability is needed: by 4.1 the values `f(λₙ)` of a band-limited `f` are
  square-summable, so the constant sequence `1` is not of this form.

*Needs:* 4.1; SamplingAndDiscreteFourierAnalysis 6.1; Mathlib `Real.fourierInv_eq`,
`ContinuousLinearMap.adjoint`.

### Examples

- `λₙ = n + (−1)^n/8` (`L = 1/8`): every `f` band-limited to `[−1/2, 1/2]` satisfies
  `(1 − √2/2) ∫ |f|² ≤ ∑ |f(λₙ)|² ≤ (2 − cos(π/8) + sin(π/8))² ∫ |f|²`, and is determined by its
  values at the points `λₙ`.

### Dependencies

Layer 3; SamplingAndDiscreteFourierAnalysis Layer 6.

## Scope and ownership

Owned here: the definitions `IsRieszBasis` and `expL2`; the nine theorems above.

Stated by other roadmaps on main, and cited rather than restated:

- SamplingAndDiscreteFourierAnalysis Layer 6: band-limited functions (`IsBandLimited`, copied
  verbatim), the energy identity (6.2, used in 4.1), the Whittaker–Shannon theorem (6.3) and
  interpolation at the integers (6.4). 4.1 and 4.2 are their extensions to Kadec sequences at band
  limit `1/2`.
- DiracScatteringAndNonlinearFourierTransform §2.7: Paley–Wiener spaces, the Paley–Wiener theorem,
  their Plancherel identity and reproducing kernel. A function band-limited to `[−1/2, 1/2]` is the
  restriction to `ℝ` of a function of `PW_π` (SamplingAndDiscreteFourierAnalysis 6.1).
- ClassicalApproximationSpaces CA-D02: Bernstein's inequality for band-limited functions with a
  constant `C σ`. The sharp form with constant `σ` is not treated here.
- BanachSpaceTheory §3.1: equivalence of bases by two-sided inequalities and the small
  perturbation theorem in summable form (Tau Ceti `GeneralSchauderBasis.smallPerturbationEquiv`);
  1.2 is the Paley–Wiener form, compared with it in the Checks of 1.2.

In the libraries and not restated: Mathlib's Schauder bases (`SchauderBasis`,
`GeneralSchauderBasis`), Hilbert bases and `fourierBasis`; Tau Ceti's finite frames
(`TauCeti/Analysis/InnerProductSpace/Frame.lean`: analysis, synthesis, frame and Gram operators of
finite families) and the transport of Schauder bases (`GeneralSchauderBasis.map`).

Not treated: Landau's necessary density conditions for sampling and interpolation, Avdonin's
"1/4 in the mean" theorem, the characterisation of exponential Riesz bases by Pavlov, complex
frequencies, the Plancherel–Pólya inequality, the sharp Bernstein inequality for functions of
exponential type, Levinson's completeness theorem and other completeness results for
non-harmonic exponentials, frames of exponentials and oversampling, and the necessity of
`T > π/γ` in 2.2 (Ingham's example, [JS, Proposition 2.4]).

**Prior formalization.** Six public Lean developments contain definitions or statements of this
roadmap. PaperLib proves 1.1, Kadec's estimate for `L < 1/4` (3.1) and Kadec's theorem with the
bounds of 3.2, and a Hilbert-space form of 1.2; lean-CKMA proves Kadec's theorem without explicit
bounds and its failure for every constant above `1/4`; three prove Ingham-type inequalities with
other constants. New here are the Paley–Wiener theorem in the Banach-space form of 1.2, Ingham's
inequalities with the constants of Layer 2, Kadec's estimate at `L = 1/4`, the failure at
`L = 1/4` itself (3.3), and the sampling and interpolation theorems of Layer 4.

- PaperLib (`google-deepmind/formal-papers`, Apache-2.0, no `sorry`).
  `PaperLib/Analysis/SeipSamplingInterpolation/HilbertFrame.lean` defines `IsRieszBasis 𝕜 v A B`
  by the two-sided finite-sum bounds and density of the span, and
  `PaperLib/Analysis/InnerProductSpace/ExactSystem.lean` proves, as
  `exists_isRieszBasis_iff_exists_hilbertBasis_equiv`, that such bounds exist exactly when `v` is
  the image of a Hilbert basis under a continuous linear equivalence: this is 1.1.
  `PaperLib/Analysis/InnerProductSpace/MinimalFrame.lean` proves, as
  IsRieszBasis.of_perturbation_synthesis_bound, that a perturbation `w` of an `(A, B)`-Riesz basis
  `v` of a Hilbert space with `‖∑ cᵢ (vᵢ − wᵢ)‖ ≤ λ ‖∑ cᵢ vᵢ‖ + μ (∑ |cᵢ|²)^{1/2}` and
  `λ + μ/√A < 1` is a Riesz basis with explicit bounds; with `μ = 0` this is the Riesz-basis
  consequence of 1.2, where 1.2 assumes only a dense span in a Banach space and produces the
  operator `T`. `PaperLib/Analysis/Fourier/KadecQuarter.lean` works with the exponentials in
  `L²` of Lebesgue measure on `[−π, π]` (the same space as here, the endpoints being null) and
  proves `kadec_synthesis_perturbation_bound`, which for the integer frequencies is 3.1 for
  `0 ≤ L < 1/4`, and isRieszBasis_kadec_quarter, which is 3.2 with the same bounds.
  `PaperLib/Analysis/Fourier/Ingham/Basic.lean` proves, on `[0, 2T]`, Ingham's theorem with lower
  constant `(4T/π)(1 − π²/(γT)²)` (`exists_isRieszSequence_expIccZeroLp_explicit`) and the upper
  bound `(4√2/π)(4T + 4π/γ)` (`norm_sum_expIccZeroLp_sq_le_of_sep`); translating `[0, 2T]` to
  `(−T, T)` multiplies each coefficient by a unimodular factor, and the exponentials there are
  `exp(−iξt)`, so with `ξ = −μₖ` these are 2.2 and 2.1 with other constants (the upper one larger than that of 2.1 by the factor `4√2/π`).
- formal-papers-2024 (`google-deepmind/formal-papers-2024`, Apache-2.0).
  `arxiv/2406.14260/Papers/arxiv_2406_14260/UnitInterval.lean` transfers PaperLib's Kadec theorem
  to `L²(0, 1)` with the bounds of [AA, Theorem 1.1] (isRieszBasis_expUnitLp_kadec_quarter).
- lean-CKMA by Bastiaan Braams (`bjbraams/lean-CKMA`, Apache-2.0).
  `CKMA/Analysis/InnerProductSpace/L2FunctionFamilies.lean` defines Riesz sequences and Riesz bases
  of function families in `L²(μ)` by the two-sided bounds and completeness (`IsL2RieszSequence`,
  `IsL2RieszBasis`), the right-hand side of 1.1 taken as a definition, and proves that a Riesz
  basis is a frame (`IsL2RieszBasis.isL2FrameFamily`), the step (b) of 4.1;
  `CKMA/Analysis/InnerProductSpace/Frame.lean` proves the basic theory of Bessel sequences, frames
  and canonical duals. `CKMA/Analysis/Fourier/NonuniformSampling/Kadec.lean` proves Kadec's theorem
  for the normalised exponentials on `[−B, B]` (`kadec_oneQuarter`: a Riesz basis, with bounds
  not made explicit), and `CKMA/Analysis/Fourier/NonuniformSampling.lean` proves that for every
  `c > 1/4` some frequencies with `|λₖ − k| < c` give no Riesz basis (`kadec_oneQuarter_sharp`);
  3.3 shows the failure at `L = 1/4` itself. Landau's density bounds are stated there with
  `sorry`.
- atlas-lean (`facebookresearch/atlas-lean`, under its own licence).
  `MathlibExt/Analysis/InnerProductSpace/RieszBasis.lean` defines `IsRieszBasis b f` as the image
  of a given Hilbert basis `b` under a continuous linear equivalence and proves linear
  independence, density of the span and the existence of a biorthogonal dual with reconstruction;
  `MathlibExt/Analysis/InnerProductSpace/RieszBasisStability.lean` proves, as
  isRieszBasis_of_tsum_norm_sq_lt_one, `∑ ‖fᵢ − bᵢ‖² < 1` for a Hilbert basis `b` makes `f` a
  Riesz basis, a consequence of 1.2 with `x = b` and `r = (∑ ‖fᵢ − bᵢ‖²)^{1/2}`.
- countably-infinite-dimension-meyer-spaces by Jamie Martin and Li Shen
  (`balancedscorpion/countably-infinite-dimension-meyer-spaces`, MIT;
  no `sorry` outside its intentional `Challenge.lean` placeholder), a formalization about
  crystalline measures. `MeyerGeneralProblem/Sampling/CosineIngham.lean` proves, as
  `finite_cosineIngham`, for finitely many real frequencies at mutual distance at least `d` and
  `2ad > 1`, the lower bound `(4a/π)(1 − (2ad)⁻²) ∑ |cᵢ|² ≤ ∫_{[−a, a]} |∑ cᵢ exp(2πixᵢη)|² dη`;
  with `t = 2πη` this is a lower inequality of the form of 2.2 on `(−T, T)`, `T = 2πa`, with
  constant `(4T/π)(1 − π²/(γT)²)` in place of the constant of 2.2 (neither constant dominates the
  other for all `γT > π`). `MeyerGeneralProblem/Sampling/UpperLargeSieve.lean` proves an upper
  bound on the interval `[−1/2, 1/2]` for frequencies at mutual distance `d > 1`
  (`integral_norm_sq_le_unitIntervalLargeSieveConstant`), a special case of the form of 2.1 with
  another constant, and `MeyerGeneralProblem/Atomic/RieszSynthesis.lean` defines `IsRieszBasis v`
  as the image of the unit vectors of `ℓ²(ι, ℂ)` under a continuous linear equivalence.
- hgt (`michael-haufschild-gib/hgt`, no licence file).
  `formal/GaloisForLFunctions/SquareRootThreshold/InghamInequalityForSeparatedSpectra.lean` proves,
  as `ingham_inequality`, the lower inequality of 2.2 on `(−T, T)` for `γT > π` with the constant
  `(4T/π)(1 − ∑_{n ≥ 1} 2/(b²n² − 1))`, `b = 2γT/π`, in place of the constant of 2.2.

The definitions here are stated independently of all of these: `IsRieszBasis` quantifies over a
Hilbert basis of the space itself, and the exponentials are elements of `L²(−π, π)`.

## Exact supplier contracts

### From Mathlib

- `HilbertBasis` (`Mathlib/Analysis/InnerProductSpace/l2Space.lean`): `HilbertBasis ι 𝕜 E`, with
  `HilbertBasis.orthonormal`, `HilbertBasis.dense_span`, `HilbertBasis.ofRepr`,
  `HilbertBasis.hasSum_repr`; `lp.single`, `lp.hasSum_single`
  (`Mathlib/Analysis/Normed/Lp/lpSpace.lean`).
- `ContinuousLinearMap.extend` (extension of a bounded operator from a dense subspace into a
  complete space), `ContinuousLinearEquiv.ofBijective` (bijective bounded operator between Banach
  spaces), `ContinuousLinearMap.adjoint` (`[CompleteSpace]` on both sides), `CFC.sqrt`.
- `IsUnit.one_sub_of_norm_lt_one` (`[NormedRing R] [HasSummableGeomSeries R]`, `‖x‖ < 1`) and
  `ContinuousLinearEquiv.ofUnit`.
- `Continuous.fourierInv_fourier_eq` (`Mathlib/Analysis/Fourier/Inversion.lean`: `f` continuous
  and integrable with `𝓕 f` integrable gives `𝓕⁻ (𝓕 f) = f`), `Real.fourierInv_eq`.
- `fourierBasis` (`Mathlib/Analysis/Fourier/AddCircle.lean`: Hilbert basis of
  `Lp ℂ 2 haarAddCircle` on `AddCircle T`, `T > 0`), `hasSum_fourier_series_of_summable`
  (continuous `f : C(AddCircle T, ℂ)` with summable `fourierCoeff f`), `fourierCoeff`,
  `fourierCoeff_liftIoc_eq`, `fourierCoeffOn_eq_integral`, `AddCircle.liftIoc`,
  `AddCircle.liftIoc_continuous` (continuous on `[a, a + T]` with equal endpoint values),
  `AddCircle.liftIoc_coe_apply`, `AddCircle.volume_eq_smul_haarAddCircle`,
  `AddCircle.measurePreserving_mk`
  (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Periodic.lean`).
- `Real.fourier_mul_convolution_eq` (`Mathlib/Analysis/Fourier/Convolution.lean`: the transform of
  a convolution of integrable functions is the product of the transforms);
  `integral_exp_mul_complex`; `MeasureTheory.L2.inner_def`; `MeasureTheory.Lp.norm_le_of_ae_bound`
  (an `Lp` norm on a finite measure bounded through an almost-everywhere bound).
- `cot_series_rep` (`Mathlib/Analysis/SpecialFunctions/Trigonometric/Cotangent.lean`:
  `π cot(πx) = 1/x + ∑' n : ℕ+, (1/(x − n) + 1/(x + n))` for `x ∈ ℂ` not an integer).
- `harmonic`, `harmonic_le_one_add_log` (`Mathlib/NumberTheory/Harmonic/Bounds.lean`:
  `harmonic n ≤ 1 + log n`).

### From Tau Ceti

- `GeneralSchauderBasis.map` (`TauCeti/Analysis/Normed/Module/Bases/Map.lean`: a continuous linear
  equivalence transports a generalized Schauder basis), named in 1.2.
- `GeneralSchauderBasis.smallPerturbationEquiv`
  (`TauCeti/Analysis/Normed/Module/Bases/Perturbation.lean`: summable weighted error `< 1` in a
  Banach space), compared with 1.2.

### From TauCetiRoadmap.SamplingAndDiscreteFourierAnalysis

- `IsBandLimited` (§6.1), copied verbatim.
- `memLp_and_hasSum_norm_sq` (§6.2): `IsBandLimited B f` gives `MemLp f 2` and
  `HasSum (fun n : ℤ => ‖f (n / (2 * B))‖ ^ 2) (2 * B * ∫ t, ‖f t‖ ^ 2)`.

## References

- [AA] T. Alemany and O. Asipchuk, *Sharpness of the Kadec'-type theorem for the union of
  intervals*, arXiv:2611.33606v1 (2026). Theorem 1.1 (p. 1), Lemmas 2.2–2.3 (pp. 3–4), the Remark
  after the proof of Theorem 1.3 (pp. 7–8), Appendix A with Theorem A.1 (pp. 8–10).
- [B] B. Bailey, *Sampling and recovery of multidimensional bandlimited functions via frames*,
  arXiv:1009.2043v1 (2010). Theorem 6.2 (p. 16).
- [H] C. Heil, *A basis theory primer*, original edition (1997), author's page
  (heil.math.gatech.edu/papers/bases.pdf). Theorem 7.6 with (7.4) (pp. 54–55), Definition 11.1
  (p. 73), Theorem 11.9 (pp. 75–77).
- [JS] P. Jaming and C. Saba, *From Ingham to Nazarov's inequality: a survey on some trigonometric
  inequalities*, arXiv:2311.17714v1 (2023). Propositions 2.1, 2.2 and 2.4, Theorem 2.3 (pp. 5–8).
