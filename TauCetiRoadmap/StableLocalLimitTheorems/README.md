# Roadmap: local limit theorems in stable domains of attraction

**Summary.** Let `X₀, X₁, …` be independent and identically distributed real random variables,
`Sₙ = X₀ + ⋯ + X(n−1)`, and suppose that `(Sₙ − bₙ)/aₙ` converges in distribution to a
nondegenerate law `ν` for some constants `aₙ > 0` and `bₙ`: the law of `X₀` lies in the domain of
attraction of `ν`. Then `ν` is a stable law of some index `α ∈ (0, 2]`, it has a bounded
continuous density `g`, and `aₙ = n^(1/α) L(n)` with `L` slowly varying. A local limit theorem
says more than this convergence: the probability that `Sₙ` takes a given value, or falls in a
given interval of fixed length, is close to what `g` predicts at the scale `aₙ`, uniformly over
the whole line. LocalLimitTheorems proves the statement on lattice values when the variance is
finite, with `aₙ = √n` and a Gaussian `g`. This roadmap proves it in every stable domain of
attraction, with whatever norming, centering and lattice span the summands have, and proves the
statement on intervals of fixed length (Stone's theorem) for nonlattice summands in every stable
domain, the finite-variance case included. No rate of convergence is claimed.

The headline theorems are these.

- *Gnedenko's local limit theorem in a stable domain.* If the summands are integer valued and
  their law is carried by a coset `c + dℤ`, with `d` maximal, then, uniformly over the integers
  `k ∈ nc + dℤ`, `(aₙ/d) P(Sₙ = k) − g((k − bₙ)/aₙ) → 0`.
- *Stone's local limit theorem in a stable domain.* If the law of the summands is carried by no
  coset `x₀ + hℤ` of the real line, then for every `h > 0`, uniformly in the real `x`,
  `aₙ P(x ≤ Sₙ ≤ x + h) − h g((x − bₙ)/aₙ) → 0`.
- *The uniform bound.* For every `h > 0` there is `C` with `P(x ≤ Sₙ ≤ x + h) ≤ C/aₙ` for all
  `n` and `x`, lattice or not.
- *First passage of left-continuous walks.* If the summands are integers at least `−1`, then the
  probability `P(τₖ = n)` that the walk started at `k ≥ 0` first reaches `0` at time `n`
  satisfies `(aₙ/d) n P(τₖ = n) = k g((−k − bₙ)/aₙ) + o(k)`, uniformly in the admissible `k`.
  For the size `|T|` of a critical Bienaymé–Galton–Watson (BGW) tree whose offspring law lies in
  a stable domain of index `α ∈ (1, 2]`, and a norming for which `Sₙ/aₙ` converges to `ν`
  without centering, this gives `n aₙ P(|T| = n) → d g(0)` along the sizes `n ≡ 1 (mod d)`.

Behind them stand four results on the setting: the limit law is a stable law of positive scale
in Nolan's `S₀` parametrization; every norming sequence is regularly varying with index `1/α`;
Potter's bounds for regularly varying functions; and a bound `|φ(t/aₙ)|ⁿ ≤ exp(−c|t|^(α/2))` on
the characteristic function `φ` of a summand, which replaces the Gaussian Taylor bound of the
finite-variance proofs.

The roadmap continues LocalLimitTheorems, whose integer laws of maximal span one, inversion on
the integers and characteristic-function bound it reuses. It consumes from
InfinitelyDivisibleLawsAndTriangularArrays the classification of the limits as stable laws, the
general limit theorem for triangular arrays and regular variation; from StandardDistributions,
Layer 15, the stable laws of Tau Ceti with their densities and positivity; from
MathematicalStatisticsHigherOrderAndResampling the lattice laws on the line and the Pólya
density; and from BranchingProcessesAndRandomGraphs the hitting-time theorem.
BienaymeGaltonWatsonTrees supplies the tree-to-walk identity and the span used in the example on
tree sizes, the stable analogue of its finite-variance size asymptotic. The theorems serve the
scaling limits of BGW trees with offspring in a stable domain.

Layer 1 sets up the lattice condition, identifies the limit law, and proves the facts on the
norming and on the characteristic function that the theorems use. Layer 2 proves Gnedenko's
lattice theorem, and Layer 3 Stone's nonlattice theorem; they are independent of each other.
Layer 4 deduces the uniform bound and the first-passage estimate.

## Conventions

- **Summands.** `(Ω, P)` is a probability space and `X : ℕ → Ω → ℤ` or `X : ℕ → Ω → ℝ` a sequence
  of random variables that are mutually independent (Mathlib's `iIndepFun`) and identically
  distributed with `X 0` (Mathlib's `IdentDistrib`), as in LocalLimitTheorems. The partial sums are
  `Sₙ = ∑ i ∈ Finset.range n, X i`, so `S₀ = 0`. Probabilities are real numbers, `P.real`.
  `IdentDistrib` makes each `X i` almost everywhere measurable; a route that applies a supplier
  stated for measurable variables first passes to measurable modifications, which change no law.
- **Domain of attraction.** The standing hypothesis (DA) is: sequences `a b : ℕ → ℝ` with
  `a n > 0` for every `n`, a probability measure `ν` on `ℝ` that is not a point mass
  (`¬ IsDegenerate ν`, InfinitelyDivisibleLawsAndTriangularArrays 1.3), and convergence in
  distribution of `(Sₙ − bₙ)/aₙ` to `ν`, written with Mathlib's `TendstoInDistribution` with
  limit `id` on `(ℝ, ν)`. For integer summands, `Sₙ` is cast to `ℝ`. This is
  `IsInDomainOfAttraction (P.map (X 0)) ν` of InfinitelyDivisibleLawsAndTriangularArrays 7.3,
  stated on the sample space with the norming and centering named, as that roadmap states its
  weak laws (7.1).
- **Normings.** No statement depends on a particular norming: each is parametrized by a pair
  `(aₙ, bₙ)` for which (DA) holds, and its constants are read off `ν`. In Checks and examples a
  norming given by a formula, such as `√n`, `n`, `n²` or `(n log n)^(1/2)`, is replaced by `1`
  where the formula is not positive (`n = 0`, and `n = 1` for `n log n`), so that `a n > 0` for
  every `n`; finitely many terms do not affect (DA).
- **The limit density.** `g` is Tau Ceti's `Measure.charFunDensity ν`,
  `x ↦ (2π)⁻¹ Re ∫ exp(−i t x) charFun ν t dt`. By 1.2 it is the density
  `TauCeti.Probability.stablePDFReal α β s m` of a stable law of positive scale. For a law whose
  characteristic function is not integrable, such as a point mass, `charFunDensity` is the zero
  function; this is why (DA) excludes point masses.
- **Lattice laws.** A law on `ℤ` has maximal span `d`, carried by `c + dℤ`, when 1.1's
  `HasMaximalSpan μ c d` holds. An integer `k` is *admissible at time `n`* when `d ∣ k − n c`;
  then `Sₙ` can take the value `k` only if `k` is admissible. A law on `ℝ` is *nonlattice* when
  it is carried by no coset `x₀ + hℤ`, `h > 0`, that is, when it is not `IsLatticeLaw` in the sense
  of MathematicalStatisticsHigherOrderAndResampling 3.1; `Suggested.lean` writes this condition
  out. Point masses are lattice in that sense.
- **Regular variation** is that of InfinitelyDivisibleLawsAndTriangularArrays 6.1:
  `IsRegularlyVarying ρ U` (eventually positive, `U(tx)/U(t) → x^ρ` as `t → ∞`) and
  `IsSlowlyVarying L` (index `0`), for functions `ℝ → ℝ`.
- **Uniform convergence** of `uₙ(k)` to `v(k)` over a set of `k` is written as
  `∀ ε > 0, ∀ᶠ n in atTop, ∀ k, |uₙ(k) − v(k)| ≤ ε`, as in LocalLimitTheorems.
- **Stable laws** are Tau Ceti's `stableMeasure α β s m` (shape `α`, skewness `β`, scale `s`,
  location `m`, Nolan's `S₀` convention), as in StandardDistributions 15.1.

## Layer 1: the setting

### 1.1 Integer laws of maximal span `d`

Define `HasMaximalSpan μ c d` for a measure `μ` on `ℤ`, `c : ℤ` and `d : ℕ`: `d ≥ 1`, the
complement of `c + dℤ` is `μ`-null, and for every `b : ℤ` and every natural `h > d`, `μ` gives
positive mass to the complement of `b + hℤ`. For a probability measure this says that the law is
lattice with span `d` in Durrett's sense, carried by `c + dℤ` (Durrett, the definition before
Example 3.5.1, p. 161).

- For a probability measure, `d` is determined by `μ` and `c` is determined modulo `d`; `d` is
  the greatest common divisor of the differences of points of the support.
- *Reduction to span one.* If `X` has a law with `HasMaximalSpan c d`, then `Y = (X − c)/d` is
  integer valued almost surely and its law has LocalLimitTheorems' `HasMaximalSpanOne`; a
  carrier `b + hℤ` of `Y` with `h ≥ 2` would give the carrier `c + db + dhℤ` of `X`.
- `hasMaximalSpan_one_iff` (proved in `Suggested.lean`; a check, not a target):
  `HasMaximalSpan μ c 1` is `HasMaximalSpanOne μ`, for every `c`.

**Checks.**
- The Rademacher law on `{−1, 1}` has `HasMaximalSpan μ 1 2` (and `HasMaximalSpan μ (−1) 2`). It
  does not have `HasMaximalSpan μ c 1` for any `c`: the coset `1 + 2ℤ` with `h = 2 > 1` carries
  it. This is the step law `ξ − 1` of the offspring law `½ δ₀ + ½ δ₂`.
- The uniform law on `{0, 2, 3}` has `HasMaximalSpan μ 0 1`.
- The first time `τ` at which the simple random walk reaches `1` takes the values `1, 3, 5, …`,
  with `P(τ = 1) = ½` and `P(τ = 3) = ⅛`: its law has `HasMaximalSpan μ 1 2`.
- A point mass `δ_b` has `HasMaximalSpan δ_b c d` for no `c` and `d`: it is carried by
  `b + (d + 1)ℤ`.

*Needs:* LocalLimitTheorems 1.1 (`HasMaximalSpanOne`); Mathlib `MeasureTheory.Measure`.

### 1.2 The limit law and its density

Prove `exists_eq_stableMeasure`: under (DA), for real summands, `ν` is stable with an index
`α ∈ (0, 2]` (InfinitelyDivisibleLawsAndTriangularArrays' `IsStableLawWithIndex α ν`), and
`ν = stableMeasure α β s m` for some `|β| ≤ 1`, `s > 0` and real `m`. The classification is not
owned here: that limits of normalized sums of independent identically distributed variables are
stable, with an index in `(0, 2]`, is InfinitelyDivisibleLawsAndTriangularArrays 7.3 and 7.2
(Durrett, Theorem 3.8.8, p. 191). This item owns the link from (DA), with its named sequences, to
that classification, and to the concrete law `stableMeasure` of positive scale and its density.

Consequences, by Tau Ceti at the pin, and not separate targets: `g = charFunDensity ν` equals
`stablePDFReal α β s m` (`stablePDFReal_def`); the characteristic function of `ν` has modulus
`exp(−|s t|^α)` and is integrable (`norm_charFun_stableMeasure`,
`integrable_charFun_stableMeasure`); `g` is a density of `ν` (`stableMeasure_eq_withDensity`),
continuous, nonnegative and bounded by `Γ(1/α)/(π α s)` (`continuous_stablePDFReal`,
`stablePDFReal_nonneg`, `stablePDFReal_le`); and `g(x) → 0` as `|x| → ∞` by the Riemann–Lebesgue
lemma, so `g` is uniformly continuous. By StandardDistributions 15.4, `g` is positive exactly on
the interior of the support of `ν`, which is `ℝ` except when `α < 1` and `|β| = 1`, where it is a
half-line ending at the `S₁` location.

Route: rewrite (DA) on the product space (Mathlib `iIndepFun_iff_map_fun_eq_pi_map`) as
`IsInDomainOfAttraction (P.map (X 0)) ν`; InfinitelyDivisibleLawsAndTriangularArrays 7.3
(`isStableLaw_iff_exists_isInDomainOfAttraction`) makes `ν` stable, and its 7.2
(`IsStableLaw.exists_index`, and the stable characteristic functions
`exp(i b t − c|t|^α (1 + i β' sgn t ω(t, α)))` of its target in prose, `ω(t, α) = tan(πα/2)`
for `α ≠ 1` and `(2/π) log|t|` for `α = 1`) gives the index and the parameters. Convert them to
StandardDistributions 15.1 by comparing with Nolan's `S₁` exponent
`i m₁ t − |st|^α (1 − i β sgn t tan(πα/2))` for `α ≠ 1` and `i m₁ t − |st| − i (2/π) β s t log|t|`
for `α = 1` (Tau Ceti `stableCharacteristicExponent_add_location_eq_s1_of_ne_one`,
`stableCharacteristicExponent_add_location_eq_s1_one`): `s = c^(1/α)`, `m₁ = b`, and
`β = −β'` for `α ≠ 1` (immaterial at `α = 2`, where `tan π = 0`) but `β = β'` for `α = 1`, where
the sign of the logarithmic term is already Nolan's. Then `m` is the `S₀` location whose `S₁`
location `stableS1Location α β s m` is `b`. The scale is positive because `stableMeasure α β 0 m`
is the point mass at `m` (`stableMeasure_zero_scale`).

**Checks.**
- Finite variance `σ² > 0` and mean `m₀`: with `aₙ = √n` and `bₙ = n m₀`, `ν = N(0, σ²)`, which
  is `stableMeasure 2 0 (σ/√2) 0` (`stableMeasure_two`: `S₀(2, β, s, m) = N(m, 2s²)`), and
  `g = gaussianPDFReal 0 σ²`.
- Standard Cauchy summands: `Sₙ/n` is standard Cauchy, `ν = stableMeasure 1 0 1 0`
  (`stableMeasure_one_zero`), and `g(0) = 1/π`.
- The passage time `Tₙ` of the simple random walk to level `n` is, by the strong Markov property
  at the passage times to `1, …, n − 1` (the walk climbs by steps of `1`), a sum of `n`
  independent copies of the passage time `τ` to `1` (1.1). Such a sum, divided by `n²`,
  converges to the stable law of index `1/2` totally skewed to the right (Durrett,
  Example 3.8.5, p. 190, where `Tₙ` is defined as that sum): the Lévy law with density
  `g(y) = (2π y³)^(−1/2) exp(−1/(2y))` for `y > 0` and `0` for `y ≤ 0` (Durrett, (3.8.12),
  p. 189), whose scale the local computation in the Checks of 2.1 confirms. This is
  `stableMeasure (1/2) 1 1 1 = levyMeasure 0 1` (`stableMeasure_one_half_one`). The support is
  `[0, ∞)`, its endpoint is the `S₁` location `1 − tan(π/4) = 0`, and `g` is positive exactly on
  `(0, ∞)`.
- The sign of the skewness: 7.2's form with `α = 1/2`, `c = 1`, `β' = 1`, `b = 0` is
  `exp(−|t|^(1/2)(1 + i sgn t))`, the conjugate of the characteristic function of
  `stableMeasure (1/2) 1 1 1`, so it is `stableMeasure (1/2) (−1) 1 (−1)`, carried by `(−∞, 0]`
  (`stableMeasure_map_neg`), with `S₁` location `−1 + tan(π/4) = 0 = b`. Negative control: no
  `stableMeasure (1/2) 1 1 m` is this law, since a location only adds the linear phase `i m t`.
- Negative control for nondegeneracy: for the simple random walk, `Sₙ/n → 0` in probability, so
  (DA) would hold with `aₙ = n`, `bₙ = 0` and `ν = δ₀` but for the point-mass exclusion. Then
  `charFunDensity δ₀ = 0`, and 2.1 at `k = 0` would give `(n/2) P(Sₙ = 0) → 0` along even `n`,
  but `r P(S₂ᵣ = 0) = r binom(2r, r)/4^r ∼ (r/π)^(1/2) → ∞` (`3.979` at `r = 50`).

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays 1.3, 7.2, 7.3; StandardDistributions 15.1,
15.3, 15.4; Tau Ceti `stableMeasure`, `stablePDFReal` and the declarations above; Mathlib
`TendstoInDistribution`, `iIndepFun_iff_map_fun_eq_pi_map`.

### 1.3 The norming sequence

Prove `exists_isSlowlyVarying_norming`: under (DA), for real summands and with `ν` stable of
index `α`, `aₙ → ∞`, and there is a measurable slowly varying `L` with `aₙ = n^(1/α) L(n)` for
every `n ≥ 1`. In particular `a(mₙ)/aₙ → t^(1/α)` whenever `mₙ/n → t > 0` (a step of the route).
Every norming sequence is covered, not only a monotone one, such as Durrett's
`aₙ = inf{x : P(|X 0| > x) ≤ 1/n}` for `α < 2` (Theorem 3.8.2, p. 186). For every norming and
centering the representation is Ibragimov–Linnik, (2.2.18), p. 46, in that book's convention
for a function of an integer argument (Appendix 1, p. 397): `h(kn)/h(n) → 1` for each integer
`k ≥ 1`, the existence of a slowly varying extension to the real half-line being a further
property. The proof on p. 46 gives `a(kn)/a(n) → k^(1/α)`, and (2.1.4), p. 38, gives `aₙ → ∞`
and `a(n + 1)/a(n) → 1`. The statement here is stronger: `L` is a measurable slowly varying
function of a real variable, which step (b) of the route below supplies along arbitrary real
ratios. For monotone normings and `α ∈ (1, 2]` it is Kortchemski (2013), Theorem 1 (iii),
p. 544, and Kortchemski (2012), Theorem 1.10 (ii), p. 3134, both from those integer ratios and a
theorem of de Haan for monotone sequences (Bingham–Goldie–Teugels, Theorem 1.10.7, p. 56); for
`aₙ = A⁻¹(n)` and `α ∈ (0, 1) ∪ (1, 2)` it is Caravenna–Doney, (1.3), p. 2.

Route. (a) `aₙ → ∞`: otherwise, along a subsequence, `aₙ → a ∈ [0, ∞)`. If `a > 0`,
`|φ(t/aₙ)|ⁿ` tends to `|charFun ν t| = exp(−|st|^α) > 0` (1.2), so `|φ(t/a)| = 1` for every `t`
and `X 0` is a point mass (Durrett, Theorem 3.5.2 (iii), p. 162), hence so is `ν`. If `a = 0`,
the characteristic functions of `(Sₙ − bₙ)/aₙ` converge locally uniformly
(InfinitelyDivisibleLawsAndTriangularArrays 1.2), so `|φ(u)|ⁿ` (their modulus at `u aₙ → 0`)
tends to `1` and `|φ(u)| = 1` for every `u`, the same contradiction. (b) *If `nⱼ → ∞` and
`mⱼ/nⱼ → t > 0`, then `a(mⱼ)/a(nⱼ) → t^(1/α)`*, whatever the centering. Independent differences
remove it: with `X'` an independent copy of the sequence and `S'` its partial sums, the
characteristic function of `(S(m) − S'(m))/a(n)` is `|φ(u/a(n))|^(2m)`. By (DA) and 1.2,
`|φ(u/aₙ)|^(2n) → |charFun ν u|² = exp(−2|su|^α) > 0`, so
`|φ(u/a(nⱼ))|^(2mⱼ) = (|φ(u/a(nⱼ))|^(2nⱼ))^(mⱼ/nⱼ) → exp(−2t|su|^α)`, and by Lévy's continuity
theorem `(S(mⱼ) − S'(mⱼ))/a(nⱼ)` converges to `t^(1/α)(Z − Z')`, `Z` and `Z'` independent with law
`ν`. Also `(S(mⱼ) − S'(mⱼ))/a(mⱼ) → Z − Z'`, which is not a point mass. Convergence of types
(InfinitelyDivisibleLawsAndTriangularArrays 1.3) gives `a(mⱼ)/a(nⱼ) → a₀ > 0` with
`exp(−2|s a₀ u|^α) = exp(−2t|su|^α)`, so `a₀ = t^(1/α)`. (c) Put `L(x) = x^(−1/α) a(⌈x⌉)` for
`x ≥ 1` and `L(x) = a₁` for `x < 1`; `L` is measurable (a function of `⌈x⌉` times a continuous
function), and `L(tx)/L(x) → 1` by (b) along every real `xⱼ → ∞`, with `nⱼ = ⌈xⱼ⌉` and
`mⱼ = ⌈t xⱼ⌉`.

*Explicit normings.* Every constant of 2.1–4.3 uses the limit actually attained by the chosen
norming; the explicit normings displayed in Kortchemski (2012), Theorem 1.10, p. 3134, are not
used.

**Checks.**
- Finite variance with `ν = N(0, 1)`: `aₙ = σ√n`, `α = 2`, `L ≡ σ`.
- The passage times `Tₙ` of 1.2: `aₙ = n²`, `α = 1/2`, `L ≡ 1`.
- The symmetric law with `P(|X| > x) = x⁻²` for `x ≥ 1` lies in the domain of `N(0, 1)` with
  `aₙ = (n log n)^(1/2)` for `n ≥ 2` (InfinitelyDivisibleLawsAndTriangularArrays, Examples of
  Layer 7) and `a₁ = 1` (Conventions), so `α = 2`, `L(n) = (log n)^(1/2) → ∞` for `n ≥ 2` and
  `L(1) = 1`, not `(log 1)^(1/2) = 0`: the slowly varying factor is not a constant. Negative
  control: the pure power `n^(1/2)` is not a norming, since `Sₙ/n^(1/2) = (log n)^(1/2) · Sₙ/aₙ`
  for `n ≥ 2` is not tight.
- The representation is stated for `n ≥ 1`: at `n = 0` it would read `a₀ = 0^(1/α) L(0) = 0`,
  against `a₀ > 0`.

*Needs:* 1.2; InfinitelyDivisibleLawsAndTriangularArrays 1.2, 1.3, 6.1; Mathlib `charFun`,
`MeasureTheory.continuous_charFun`, `MeasureTheory.charFun_neg`,
`ProbabilityTheory.iIndepFun.charFun_map_fun_finsetSum_eq_prod`,
`MeasureTheory.ProbabilityMeasure.tendsto_iff_tendsto_charFun`, `Nat.ceil`.

### 1.4 Potter's bounds

Prove `potter_bound`: if `U : ℝ → ℝ` is measurable and regularly varying with index `ρ`, then for
every `ε > 0` there are `C` and `x₀ > 0` with `U > 0` on `[x₀, ∞)` and
`U(y)/U(x) ≤ C max((y/x)^(ρ+ε), (y/x)^(ρ−ε))` for all `x, y ≥ x₀` (Bingham–Goldie–Teugels,
Theorem 1.5.6 (iii), p. 25, in this form, with any prescribed `C > 1`; Caravenna–Doney, (2.2),
p. 10, for a regularly varying `A` and `y ≤ x`, from part (i) of that theorem; Kortchemski (2013),
Proposition 3, p. 543, and Kortchemski (2012), Proposition 1.7 (ii), p. 3134, for slowly varying
`L`, `y = n x`, `n` an integer and `x ≥ 1`; Durrett, Lemma 3.8.3, p. 187, for the tail
`P(|X| > x)` and `y ≤ x`).

Route: `U(x) = x^ρ L(x)` with `L` slowly varying and measurable. By the representation theorem
of InfinitelyDivisibleLawsAndTriangularArrays 6.1, `L(x) = c(x) exp ∫_1^x ε(t)/t dt` with
`c(x) → c > 0` and `ε(t) → 0`. Take `x₀` with `c/2 ≤ c(x) ≤ 2c` and `|ε(t)| ≤ ε` on `[x₀, ∞)`:
then `L(y)/L(x) ≤ 4 exp(ε |log(y/x)|)`, which is the claim with `C = 4`. A consequence used
below: `x^(−ε) ≤ L(x) ≤ x^ε` for large `x` (Kortchemski (2012), Proposition 1.7 (i), p. 3134).

**Checks.**
- `U(x) = x^ρ`: `C = 1` works for every `ε > 0`, since one of `(y/x)^(±ε)` is at least `1`.
- `L = log`, `ε = 1/10`: `L(x²)/L(x) = 2 ≤ C x^(1/10)` for `x ≥ x₀`. Negative control: with
  `ε = 0` the bound would say `log y/log x ≤ C` for all `x, y ≥ x₀`, false as `y → ∞`.

*Needs:* InfinitelyDivisibleLawsAndTriangularArrays 6.1.

### 1.5 The characteristic function at the scale `aₙ`

Prove `exists_norm_charFun_pow_le_exp`: under (DA), for real summands and with `ν` stable of
index `α`, there are `δ > 0` and `c > 0` such that for all large `n`,
`|φ(t/aₙ)|ⁿ ≤ exp(−c |t|^(α/2))` whenever `1 ≤ |t| ≤ δ aₙ`, where `φ` is the characteristic
function of `X 0`. For finite variance the bound `|φ(t/√n)|ⁿ ≤ exp(−σ² t²/4)` for `|t| ≤ δ√n` is
Durrett, (∗) in the proof of Theorem 3.5.3, p. 164. In a stable domain it is (4.2.7) in the proof
of Ibragimov–Linnik, Theorem 4.2.1, p. 123, with any exponent below `α` in place of `α/2` and used
there for `A ≤ |t| ≤ ε aₙ`; that proof derives it from the form of `|φ|` near `0` and Karamata's
representation, while the route below goes through the truncated second moment.

Route. Let `X'` be an independent copy of `X 0` and `L₀` the truncated second moment of the law of
`X 0 − X'` (InfinitelyDivisibleLawsAndTriangularArrays 6.3, `truncSecondMoment`). By Mathlib's
`charFun_neg` and `charFun_conv`, `|φ(u)|²` is the characteristic function of `X 0 − X'`, so
`1 − |φ(u)|² = E(1 − cos(u(X 0 − X')))`, and `1 − cos y ≥ (1 − cos 1) y²` for `|y| ≤ 1` gives
`1 − |φ(u)|² ≥ (1 − cos 1) u² L₀(1/|u|)`. The symmetrized sums `(Sₙ − S'ₙ)/aₙ` converge to the
law `ν_s` of `Z − Z'` (as in 1.3 (b)), with characteristic function `exp(−2|st|^α)`; so `ν_s` is
stable with index `α` (the defining scaling of InfinitelyDivisibleLawsAndTriangularArrays 7.2),
infinitely divisible (7.2) and has a triplet `T` (3.2). The array of the `(X i − X' i)/aₙ`,
`i < n`, is infinitesimal since `aₙ → ∞` (1.3), so the Doeblin–Gnedenko criterion (5.3) gives
`n L₀(aₙ)/aₙ² → κ = T.truncVar`; the truncated means vanish by symmetry. By 7.2
(`isStableLaw_iff_levyTriplet`) the Lévy measure of `T` is zero, and then `ν_s` is a Gaussian law
that is not a point mass, so `T.gaussVar > 0`; or it has a power-law density
`c₊ x^(−α−1)`, `c₋ |x|^(−α−1)` with `c₊ + c₋ > 0`, which charges `(−1, 1)`. Either way `κ > 0`,
and the Lévy measure does not charge `{|x| = 1}`, as 5.3 requires. (Nondegeneracy alone would not
give `κ > 0` for a general triplet: zero Gaussian variance and a Lévy measure carried by
`{|x| > 1}` give `truncVar = 0`.)
By 7.4, `L₀` is regularly varying with index `2 − α`; it is nondecreasing, hence measurable. For
`1 ≤ |t| ≤ aₙ/x₀`, Potter's bound
1.4 with `ε = α/2` gives `L₀(aₙ/|t|)/L₀(aₙ) ≥ C⁻¹ |t|^(−(2−α)−α/2)`, so for large `n`
`n (1 − |φ(t/aₙ)|²) ≥ (1 − cos 1) t² (n L₀(aₙ)/aₙ²) C⁻¹ |t|^(α/2 − 2) ≥ 2c |t|^(α/2)`, and
`|φ(t/aₙ)|ⁿ ≤ exp(−(n/2)(1 − |φ(t/aₙ)|²))`.

**Checks.**
- Standard Cauchy summands, `aₙ = n`: `|φ(t/n)|ⁿ = exp(−|t|) ≤ exp(−|t|^(1/2))` for `|t| ≥ 1`,
  with `c = 1` and any `δ`.
- Negative control for the upper limit `δ aₙ`: for integer summands `|φ(2π)| = 1`, so at
  `t = 2π aₙ` the left side is `1` while the right side tends to `0`; `δ < 2π` is forced.

*Needs:* 1.3, 1.4; InfinitelyDivisibleLawsAndTriangularArrays 3.2, 5.3, 6.3, 7.2, 7.4; Mathlib
`MeasureTheory.charFun_neg`, `MeasureTheory.charFun_conv`, `MeasureTheory.norm_charFun_le_one`.

### Examples

The Gaussian domain with finite and with infinite variance, Cauchy summands, and the passage
times of the simple random walk, with their limit laws, norming sequences and slowly varying
factors.

### Dependencies

LocalLimitTheorems 1.1; InfinitelyDivisibleLawsAndTriangularArrays 1.2, 1.3, 3.2, 5.3, 6.1, 6.3,
7.2, 7.3, 7.4; StandardDistributions 15.1, 15.3, 15.4 with Tau Ceti's stable laws; Mathlib
characteristic functions. Within the layer, 1.3 uses 1.2, and 1.5 uses 1.3 and 1.4.

## Layer 2: Gnedenko's local limit theorem in a stable domain

### 2.1 The lattice theorem

Prove `localLimit_stable_lattice`: let `X : ℕ → Ω → ℤ` be independent and identically
distributed, let the law of `X 0` have `HasMaximalSpan c d`, and assume (DA) with limit `ν` and
density `g = charFunDensity ν`. Then, uniformly over the integers `k` admissible at time `n`
(`d ∣ k − n c`),

    (aₙ/d) P(Sₙ = k) − g((k − bₙ)/aₙ) → 0.

Off the admissible integers `P(Sₙ = k) = 0`, since `Sₙ ∈ n c + dℤ` almost surely; this is
immediate and not part of the target. Locators for the general case: Ibragimov–Linnik,
Theorem 4.2.1, p. 121 (proof pp. 121–124), for summands carried by a coset `a + hℤ` of the line
and every `α ∈ (0, 2]`, stated as an equivalence (the local limit holds for some constants if and
only if the law is in the domain of attraction and `h` is maximal), whose proof of sufficiency
takes any constants for which (DA) holds; and Bingham–Goldie–Teugels,
Theorem 8.4.1, p. 351, the same statement with the centering written `Sₙ/aₙ − bₙ`, for every
stable law (indices `(0, 2]`, Theorem 8.3.2, p. 347) and, by the remark on p. 353, for any
constants for which `Sₙ/aₙ − bₙ` converges. Stone (1967), Theorem 1, p. 218, states it also in
`ℝ^d` for summands normalized to span one (proof omitted, p. 220), attributing that case to
Rvačeva. The theorem is Gnedenko's: Gnedenko–Kolmogorov, §50,
theorem on p. 236, for integer summands of maximal span one (condition (ω) of §48, p. 232) and a
non-normal stable limit; that page calls the non-normal attraction to the normal law an
unfinished study. Special cases: Kortchemski (2013), Theorem 1 (ii), p. 544, for `d = 1`,
`α ∈ (1, 2]`, mean zero, steps at least `−1`, `bₙ = 0` and a norming with `Sₙ/aₙ → X₁`;
Kortchemski (2012), Theorem 1.10 (iii), p. 3134, for `d = 1`, `α ∈ (1, 2]` with infinite variance
allowed at `α = 2`, steps at least `−1` and `bₙ = n E X`, valid for normings that give its limit
`X₁`; Caravenna–Doney, (2.6), p. 10, for real lattice laws in
the domains of attraction of strictly stable laws, `α ∈ (0, 1) ∪ (1, 2)`, with a positive right
tail, no centering, and the window `(x − v, x]` of the span `v`, citing Bingham–Goldie–Teugels,
Theorem 8.4.1; Durrett, Theorem 3.5.3, p. 162, for finite variance. The route below is
Ibragimov–Linnik's proof, the same split into four integrals, written as Durrett's proof of
Theorem 3.5.3 (pp. 163–164) with 1.5 in place of the Taylor bound.

Route. (a) *Span one.* By the reduction of 1.1, `Y = (X − c)/d` has `HasMaximalSpanOne`, and
(DA) holds for `Y` with `aₙ/d` and `(bₙ − n c)/d` and the same `ν`. With `Rₙ` the partial sums of
`Y` and `k = nc + dj`, `(aₙ/d) P(Sₙ = k) = (aₙ/d) P(Rₙ = j)` and
`(k − bₙ)/aₙ = (j − (bₙ − nc)/d)/(aₙ/d)`. So take `d = 1` and `c = 0`. (b) *Inversion.* Let
`x = (k − bₙ)/aₙ` and `ψₙ(t) = exp(−i t bₙ/aₙ) φ(t/aₙ)ⁿ`, the characteristic function of
`(Sₙ − bₙ)/aₙ`. Inversion on the integers (LocalLimitTheorems 1.3) and the product formula give
`aₙ P(Sₙ = k) = (2π)⁻¹ ∫ exp(−i t x) ψₙ(t) dt`, the integral over `|t| ≤ π aₙ`, while
`g(x) = (2π)⁻¹ Re ∫ exp(−i t x) charFun ν t dt` over the line. (c) *Four pieces.* Independently of
`x`, `2π |aₙ P(Sₙ = k) − g(x)|` is at most the sum of: the integral of `|ψₙ − charFun ν|` over
`|t| ≤ A`; that of `|φ(t/aₙ)|ⁿ` over `A ≤ |t| ≤ δ aₙ`; that of `|φ(t/aₙ)|ⁿ` over
`δ aₙ ≤ |t| ≤ π aₙ`; and that of `|charFun ν|` over `|t| > A`. The first tends to `0` for every
`A` by Lévy's continuity theorem and bounded convergence. The second is at most the integral of
`exp(−c|t|^(α/2))` over `|t| ≥ A`, by 1.5 (for `A ≥ 1`), small for large `A`. For the third, the
maximum `η` of `|φ(u)|` over `δ ≤ |u| ≤ π` is less than `1` (LocalLimitTheorems 1.2 and
continuity), so the third is at most `2π aₙ ηⁿ`, which tends to `0` because `aₙ ≤ n^(1/α + 1)` for
large `n` (1.3 and 1.4). The fourth is the tail of the integrable `charFun ν` (1.2).

*The real-lattice form*, a corollary used in 4.1 and not a separate target: if `X : ℕ → Ω → ℝ`
satisfies (DA) and the law of `X 0` is carried by `x₀ + vℤ`, `v > 0`, and by no `x' + v'ℤ` with
`v' > v`, then uniformly over the `y ∈ n x₀ + vℤ`,
`(aₙ/v) P(Sₙ = y) − g((y − bₙ)/aₙ) → 0`; this is the form in which Ibragimov–Linnik,
Theorem 4.2.1, p. 121, and Bingham–Goldie–Teugels, Theorem 8.4.1, p. 351, state the theorem.
Route: as in that of LocalLimitTheorems 1.5,
`Y = (X − x₀)/v` is almost surely equal to an integer-valued variable whose law has
`HasMaximalSpan 0 1`; (DA) holds for `Y` with `aₙ/v`, `(bₙ − n x₀)/v` and the same `ν`, and 2.1
for `Y` at `j = (y − n x₀)/v` is the claim.

**Checks.**
- Finite variance, `aₙ = √n`, `bₙ = n m₀`, `ν = N(0, σ²)`: the statement is LocalLimitTheorems 1.5
  for integer summands, with `b = c` and `h = d`, and for `d = 1` it is LocalLimitTheorems 1.4.
- The passage times `Tₙ` of 1.2 (`α = 1/2`, `c = 1`, `d = 2`, `aₙ = n²`, `bₙ = 0`): the
  hitting-time theorem (BranchingProcessesAndRandomGraphs 1.1, applied to the walk `n − S`) gives
  `P(Tₙ = m) = (n/m) P(S_m = n)` for the simple random walk `S`, so at `n = 10` and `m = 100` the
  left side is `(100/2) · (10/100) · P(S₁₀₀ = 10) = 5 · 0.048474 = 0.2424`, against
  `g(1) = (2π)^(−1/2) e^(−1/2) = 0.2420`. For `m ≡ n (mod 2)` (the admissible `m`) and `m/n²`
  in a compact subset of `(0, ∞)`, the local de Moivre–Laplace theorem (LocalLimitTheorems 2.1)
  turns the left side into
  `n³ m^(−3/2) (2π)^(−1/2) exp(−n²/(2m)) (1 + o(1)) = g(m/n²)(1 + o(1))`: the two local
  theorems agree.
- The span is needed. With `d = 1` in place of `2` for the same `Tₙ`, the left side would be
  `n² P(Tₙ = m)`, which is `0.4847 ≈ 2 g(1)` at `m = 100` and `0` at `m = 101`.

*Needs:* 1.1, 1.2, 1.3, 1.4, 1.5; LocalLimitTheorems 1.1, 1.2, 1.3 (the steps of the proof of
its 1.4) and the affine reduction of its 1.5; Tau Ceti `Measure.charFunDensity`; Mathlib
`iIndepFun.charFun_map_fun_finsetSum_eq_prod`, `charFun_map_add_const`, `charFun_map_mul`,
`ProbabilityMeasure.tendsto_iff_tendsto_charFun`, `MeasureTheory.continuous_charFun`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

### Examples

The passage times of the simple random walk to high levels, whose local probabilities are
explicit binomial probabilities; integer laws with tails `P(X > x) ∼ x^(−α)`, `α ∈ (0, 2)`, of
any span.

### Dependencies

Layer 1; LocalLimitTheorems 1.1–1.3 and the affine reduction of 1.5; Tau Ceti's
`Measure.charFunDensity`; Mathlib characteristic functions and dominated convergence.

## Layer 3: Stone's local limit theorem in a stable domain

### 3.1 The nonlattice theorem

Prove `localLimit_stable_nonlattice`: let `X : ℕ → Ω → ℝ` be independent and identically
distributed, let the law of `X 0` be nonlattice, and assume (DA) with limit `ν` and density
`g = charFunDensity ν`. Then for every `h > 0`, uniformly in the real `x`,

    aₙ P(Sₙ ∈ [x, x + h]) − h g((x − bₙ)/aₙ) → 0.

The theorem is stated for every `α ∈ (0, 2]` and every centering, including `α = 1`, where the
centering can matter (it does not for the standard Cauchy summands of the Checks, with `bₙ = 0`)
and its phase is kept in `ψₙ` below, and `α = 2` with infinite
variance, where 1.5 rests on the truncated second moment. Locator for the general case:
Bingham–Goldie–Teugels, Theorem 8.4.2, p. 351, for every stable law (indices `(0, 2]`,
Theorem 8.3.2, p. 347), stated as an equivalence with the domain of attraction, with the window
`[x − h/2, x + h/2]`, the value `g(x/aₙ − bₙ)` and uniformity also over `h` in compact subsets of
`(0, ∞)`, and, by the remark on p. 353, for any constants for which `Sₙ/aₙ − bₙ` converges; the
shift `x ↦ x + h/2` turns it into the statement above, since `g` is uniformly continuous (1.2) and
`aₙ → ∞` (1.3). That book proves the necessity and refers the sufficiency to Stone (1967),
Theorem 1, p. 218, which states it in `ℝ^d`, with the closed window centered at `x`, uniformly in
`x` and in `h` in bounded sets; it omits the proof (p. 220) and attributes the nonlattice case to
Stone (1965) (its reference [12], p. 224). Stone (1965), Theorem, p. 546, display (5), proves the
nonlattice case for every stable limit with density, any norming and centering and any dimension,
with half-open boxes `[x, x + h)` and an error `o(1)(h^d + aₙ^(−d))` uniform in `x` and `h`
(proof in §2, pp. 547–551); the closed window above differs by at most the mass of a point,
which is `o(1/aₙ)` by the case `h ↓ 0` of the same estimate.
Special cases: Durrett, Theorem 3.5.4, p. 164, proved on pp. 164–166, for finite
variance, mean `0` and open intervals `(xₙ + a, xₙ + b)` with `xₙ/√n → x`; Caravenna–Doney,
(2.6), p. 10, for the domains of attraction of strictly stable laws with `α ∈ (0, 1) ∪ (1, 2)`, a
positive right tail and no centering, with the half-open window `(x − h, x]`, citing
Bingham–Goldie–Teugels, Theorem 8.4.2. The route below is Durrett's, with 1.5 in place of the
Taylor bound.

Route. (a) *Sequences.* If uniformity fails for some `ε`, choose `xₙ` with error at least `ε` and
a subsequence with `yₙ = (xₙ − bₙ)/aₙ → y ∈ [−∞, ∞]`; since `g` is continuous and vanishes at
`±∞` (1.2), it suffices to prove `aₙ P(Sₙ − xₙ ∈ [0, h]) → h g(y)`, with `g(±∞) = 0`.
(b) *Smoothing* (Durrett, (a) in the proof of Theorem 3.5.4, p. 165). The Pólya law with
parameter `δ'` (MathematicalStatisticsHigherOrderAndResampling 2.1, `polya_density_charFun_tail`)
has characteristic function `(1 − |u|/δ')⁺`, which vanishes off `[−δ', δ']`. Its density must
be taken continuous: the supplier's formula `(1 − cos δ'x)/(π δ' x²)` has Lean's value `0/0 = 0`
at `x = 0`, and a nonlattice summand can have atoms, so that value would change
`E h₀(Sₙ − xₙ)`. Let `h₀` be the `charFunDensity` of the Pólya law, which is continuous, equals
the formula off `0`, has `h₀(0) = δ'/(2π)`, and is by definition the inverse Fourier transform of
`ĥ₀(u) = (1 − |u|/δ')⁺` at every point. Let `hθ(x) = exp(iθx) h₀(x)`, a complex function, with
Fourier transform `ĥθ(u) = ∫ exp(iux) hθ(x) dx = ĥ₀(u + θ)`. By Fubini,
`aₙ E hθ(Sₙ − xₙ) = (aₙ/2π) ∫ φ(−u)ⁿ exp(i u xₙ) ĥθ(u) du` over a bounded interval `[−M, M]`. On
`δ ≤ |u| ≤ M`, `|φ| ≤ η < 1` by the nonlattice bound
(MathematicalStatisticsHigherOrderAndResampling 3.1), and that part is at most `aₙ M ηⁿ/π → 0`
(1.3, 1.4). On `|u| ≤ δ`, substitute `u = t/aₙ`: the integrand is `Fₙ(t) exp(i t yₙ)`, with
amplitude `Fₙ(t) = ψₙ(−t) ĥθ(t/aₙ)` on `|t| ≤ δ aₙ` and `0` elsewhere, `ψₙ` as in 2.1. `Fₙ`
converges pointwise to `F(t) = charFun ν (−t) ĥθ(0)` and is dominated by `1` on `|t| ≤ 1` and by
`exp(−c|t|^(α/2))` elsewhere (1.5), so `Fₙ → F` in `L¹`. The amplitude limit is taken first:
`|∫ Fₙ(t) e^(ityₙ) dt − ∫ F(t) e^(ityₙ) dt| ≤ ‖Fₙ − F‖₁ → 0`. Then, for this fixed `F`,
`(2π)⁻¹ ∫ F(t) e^(ityₙ) dt` tends to `g(y) ĥθ(0)` for finite `y`, by dominated convergence, and
to `0` for `y = ±∞`, by the Riemann–Lebesgue lemma. (c) *From smoothed to intervals* (Durrett,
pp. 165–166). Choose `δ' < 2π/h`, so that `h₀ > 0` on `[0, h]`. If `g(y) > 0`, the measures
`h₀(z) aₙ P(Sₙ − xₙ ∈ dz)`, normalized, converge weakly to the Pólya law `h₀(z) dz` by Lévy's
continuity theorem (`θ = 0` gives the normalization `aₙ E h₀(Sₙ − xₙ) → g(y)`). Take continuous
`v₋ ≤ 1_[0, h] ≤ v₊` with compact support inside `{h₀ > 0}` and `∫ (v₊ − v₋) dz ≤ ε`. Testing the
weak convergence with the bounded continuous `v±/h₀`, extended by `0`, gives
`aₙ E v±(Sₙ − xₙ) → g(y) ∫ v± dz`, and the squeeze gives the claim, atoms of `Sₙ − xₙ` at `0`
or `h` included. If `g(y) = 0`, `aₙ P(Sₙ − xₙ ∈ [0, h])` is at most `aₙ E h₀(Sₙ − xₙ)` divided
by the minimum of `h₀` on `[0, h]`, and tends to `0`.

**Checks.**
- Standard Cauchy summands, `aₙ = n`, `bₙ = 0`, `x = n`, `h = 1`: the left side is
  `(n/π)(arctan(1 + 1/n) − arctan 1)`, which is `0.1515` at `n = 10` and `0.1584` at `n = 100`,
  against `h g(1) = 1/(2π) = 0.1592`.
- The nonlattice hypothesis is needed: for the passage times `Tₙ` of 1.2 (`aₙ = n²`, `bₙ = 0`),
  `x = n² + 1/4` and `h = 1/2`, `P(Tₙ ∈ [x, x + h]) = 0` for every `n`, while
  `h g(x/aₙ) = ½ g(1 + 1/(4n²))` is `0.12068` at `n = 10` and tends to `½ g(1) = 0.12099`.

*Needs:* 1.2, 1.3, 1.4, 1.5; MathematicalStatisticsHigherOrderAndResampling 2.1, 3.1; Tau Ceti
`Measure.charFunDensity`, `Measure.continuous_charFunDensity`; Mathlib
`tendsto_integral_exp_inner_smul_cocompact`, `MeasureTheory.integral_prod`,
`ProbabilityMeasure.tendsto_iff_tendsto_charFun`,
`ProbabilityMeasure.tendsto_iff_forall_integral_tendsto`,
`MeasureTheory.tendsto_integral_of_dominated_convergence`.

### Examples

Cauchy summands, and stable summands of every index, for which `Sₙ` has a stable law and both
sides can be compared through the scaling of the density; summands with a density in a stable
domain, such as Pareto tails.

### Dependencies

Layer 1; MathematicalStatisticsHigherOrderAndResampling 2.1 and 3.1; Tau Ceti's
`Measure.charFunDensity`; Mathlib Fourier analysis and weak convergence. No statement of Layer 2 is
used.

## Layer 4: uniform bounds and first passage of left-continuous walks

### 4.1 The uniform bound at the scale `aₙ`

Prove `exists_mul_measureReal_Icc_le`: under (DA), for real summands, lattice or not, and every
`h > 0`, there is `C` with `aₙ P(Sₙ ∈ [x, x + h]) ≤ C` for every `n` and every real `x`
(Caravenna–Doney, (2.7), p. 10, in the setting of (2.6), for the windows `(x − w, x]`).

Route. The law of `X 0` is not a point mass, since `ν` is not. If it is nonlattice, 3.1 gives
`aₙ P(Sₙ ∈ [x, x + h]) ≤ h sup g + 1` for `n ≥ N`. If it is lattice
(MathematicalStatisticsHigherOrderAndResampling 3.1), with maximal span `v` and carrier
`x₀ + vℤ`, then `[x, x + h]` contains at most `⌊h/v⌋ + 1` points of `n x₀ + vℤ`, and the
real-lattice form of 2.1 gives `aₙ P(Sₙ ∈ [x, x + h]) ≤ (⌊h/v⌋ + 1) v (sup g + 1)` for `n ≥ N`.
For `n < N`, `aₙ P ≤ aₙ`. `sup g` is finite by 1.2.

**Checks.**
- The passage times `Tₙ` of 1.2, `h = 1`: an interval `[x, x + 1]` contains at most one value of
  `Tₙ`, and by 2.1 the maximum over `m` of `n² P(Tₙ = m)` tends to
  `2 max g = 2 g(1/3) = 2 · 0.4625 = 0.925`.
- Simple random walk, `aₙ = √n`: `√100 · P(S₁₀₀ = 0) = 0.796`, against `2/√(2π) = 0.798`.

*Needs:* 1.2, 2.1 (with its real-lattice form), 3.1; MathematicalStatisticsHigherOrderAndResampling
3.1.

### 4.2 First passage of left-continuous walks

Prove `localLimit_firstHit`: let `Y : ℕ → Ω → ℤ` be independent and identically distributed with
`Y 0 ≥ −1` almost surely, let the law of `Y 0` have `HasMaximalSpan c d`, and assume (DA) with
limit `ν` and density `g`. For `k ∈ ℕ` let `τₖ` be the first time `t` at which
`k + Y 0 + ⋯ + Y (t − 1) = 0`. Then for every `ε > 0`, for all large `n` and every `k ∈ ℕ` with
`d ∣ k + n c`,

    |(aₙ/d) n P(τₖ = n) − k g((−k − bₙ)/aₙ)| ≤ ε k.

Consequences, recorded and not separate targets, both keeping admissibility: for every `A`,
uniformly over `1 ≤ k ≤ A aₙ`, `n P(τₖ = n) − 1{d ∣ k + n c} d (k/aₙ) g((−k − bₙ)/aₙ) → 0`
(off the admissible `k` both terms vanish, since `n P(τₖ = n) = k P(Sₙ = −k)`); and for fixed
`k ≥ 1`, `bₙ = 0` and `g(0) > 0`, `n aₙ P(τₖ = n) → d k g(0)` along the `n` with `d ∣ k + n c`.
With `bₙ = 0` the first is Kortchemski (2013), Lemma 3 (i), p. 550 (for span `d = 1`, where every
`k` is admissible, and `α ∈ (1, 2]`, proved in §3.3, p. 555, from his Theorem 1 (ii) and
Proposition 2, p. 542); there `x g(−x)` is written `q₁(x)`, the density at time `1` of the first passage of the
stable process below `−x`.

Route. The hitting-time theorem (BranchingProcessesAndRandomGraphs 1.1,
`natCast_mul_measure_firstHit_eq`, whose hypothesis `Y i ≥ −1` for every `i` follows from
`Y 0 ≥ −1` and `IdentDistrib`) gives `n P(τₖ = n) = k P(Sₙ = −k)` in `ℝ≥0∞`, hence in `ℝ`. The
integer `−k` is admissible at time `n` exactly when `d ∣ k + n c`, and 2.1 at `−k`, multiplied by
`k`, is the claim.

**Checks.**
- Simple random walk (`c = 1`, `d = 2`, `aₙ = √n`, `bₙ = 0`, `ν = N(0, 1)`), `n = 100`, `k = 10`:
  `(10/2) · 100 · P(τ₁₀ = 100) = 50 · P(S₁₀₀ = −10) = 2.4237`, against `10 · g(−1) = 2.4197`;
  the error is `0.0004 k`.
- `k = 0`: for `n ≥ 1` the event is empty (the walk starts at `0`), and both sides vanish.
- The admissibility condition is needed: for the simple random walk and `k = 1`, `P(τ₁ = n) = 0`
  for every even `n`, while `k g(−k/√n) = g(−1/√n) → g(0) = 1/√(2π) = 0.3989`; without
  admissibility the estimate would fail for every `ε < 0.3989`.

*Needs:* 2.1; BranchingProcessesAndRandomGraphs 1.1.

### 4.3 Example: the size of a BGW tree

A consequence of 4.2 at `k = 1`, recorded here and not a separate target. Let `p` be a critical
offspring law with `p ≠ δ₁`, of span `d` (BienaymeGaltonWatsonTrees 4.2, `offspringSpan`), whose
step law `ξ − 1` lies in the domain of attraction of a stable law of index `α ∈ (1, 2]`, and let
`aₙ > 0` be a norming for which `Sₙ/aₙ` itself, without centering (`bₙ = 0`), converges in
distribution to a law `ν` that is not a point mass. Such `aₙ` exist because the steps have mean
`0` and `α > 1` (Bingham–Goldie–Teugels, §8.9.3, p. 383, for zero-mean walks with steps at
least `−1`, of any span, by the remark on the centering after Theorem 8.3.1, p. 347; scaling
`aₙ` there makes the Laplace exponent `s^α`). Then, as `n → ∞` along
`n ≡ 1 (mod d)`,

    n aₙ P(|T| = n) → d g(0),     that is,     P(|T| = n) ∼ d g(0) / (n^(1 + 1/α) L(n)),

with `aₙ = n^(1/α) L(n)` as in 1.3; `g(0) > 0` because the support of `ν` is `ℝ` for `α ≥ 1`
(StandardDistributions 15.4). The constant depends on the norming through `ν`: if
`E exp(−λZ) = exp(λ^α)` for `Z` of law `ν`, inversion gives `g(0) = 1/(α Γ(1 − 1/α))`
(`1/(2√π)` at `α = 2`); when the steps have finite positive variance `σ²`, the norming `σ√n`
gives instead `ν = N(0, 1)` and `g(0) = 1/√(2π)`.
Derivation: by BienaymeGaltonWatsonTrees 3.5 (`natCast_mul_bgwLaw_vertexCount`),
`n P(|T| = n) = P(Sₙ = −1)` for the walk with steps
`ξᵢ − 1`; the step law has `HasMaximalSpan (−1) d`, as in the route of BienaymeGaltonWatsonTrees
4.5; and 2.1 at `k = −1`, admissible exactly when `d ∣ n − 1`, with `g(−1/aₙ) → g(0)`. For
`d = 1` and a norming with `Sₙ/aₙ → X₁`, where `g(0) = p₁(0)`, this is Kortchemski (2013),
Lemma 1 (i), p. 544, and Kortchemski (2012), Lemma 1.11, p. 3135. The congruence `n ≡ 1 (mod d)`
is necessary for `P(|T| = n) > 0` at every size, and sufficient only for large sizes
(BienaymeGaltonWatsonTrees 4.2, `bgwLaw_vertexCount_ne_zero`; Kortchemski (2012), Remark 1.12,
p. 3135). The finite-variance case is BienaymeGaltonWatsonTrees 4.5.

**Checks.**
- `p = ½ δ₀ + ½ δ₂` (`α = 2`, `σ² = 1`, `d = 2`, `aₙ = √n`): `d g(0) = 2/√(2π) = 0.798`, the
  constant of BienaymeGaltonWatsonTrees 4.5. Negative control for the centering: (DA) also holds
  with `bₙ = aₙ` and `ν = N(−1, 1)`, whose `d g(0) = 2 e^(−1/2)/√(2π) = 0.484` is not the limit;
  2.1 then gives `d g(−1) = 0.798`.
- `p{0} = 19/24`, `p{4} = 1/8`, `p{6} = 1/12` is critical with span `2`, yet `P(|T| = 3) = 0`
  although `3 ≡ 1 (mod 2)`: three elements of `{0, 4, 6}` never add up to `2`.
- An offspring law with `p{k} ∼ C k⁻³` lies in the Gaussian domain with infinite variance:
  `α = 2` and `L(n) → ∞` (1.3), so `n^(3/2) P(|T| = n) → 0`, while
  `n^(3/2) L(n) P(|T| = n) → d g(0)`.

*Needs:* 1.3, 2.1; BienaymeGaltonWatsonTrees 3.5, 4.2; StandardDistributions 15.4.

### Examples

The simple random walk and its first passages; the total progeny of BGW processes.

### Dependencies

For 4.1: 1.2, 2.1 with its real-lattice form, 3.1, MathematicalStatisticsHigherOrderAndResampling
3.1. For 4.2: 2.1 and BranchingProcessesAndRandomGraphs 1.1. The example 4.3 uses 1.3, 2.1,
BienaymeGaltonWatsonTrees 3.5 and 4.2 and StandardDistributions 15.4, and compares with
BienaymeGaltonWatsonTrees 4.5.

## Downstream consumers

- Scaling limits of BGW trees conditioned on their size, with offspring in a stable domain of
  index `α ∈ (1, 2]` (Duquesne's theorem through the route of Kortchemski (2013)): they use 2.1,
  4.1, 4.2 at `k ≍ aₙ`, the norming of 1.3 and Potter's bounds 1.4.

## Scope and ownership

**Owned here.** `HasMaximalSpan` (1.1); the link from (DA) to the classification of the limit and
to the concrete stable law and density (1.2); the norming sequence (1.3); Potter's bounds (1.4);
the characteristic-function bound (1.5); Gnedenko's lattice theorem (2.1) and Stone's nonlattice
theorem (3.1) in stable domains; the uniform bound (4.1); the first-passage estimate (4.2).
Recorded consequences, not targets: the vanishing of `P(Sₙ = k)` off the admissible integers, the
real-lattice form of 2.1, the forms of 4.2 for `k ≤ A aₙ` and for fixed `k`, and example 4.3.

**Used here, owned elsewhere** (items in the contracts below).
- LocalLimitTheorems: its 1.4 and the integer case of its 1.5 are the case of 2.1 with a Gaussian
  limit and `aₙ = √n`, and remain its targets; its statements for an infinite second moment at
  the scale `√n` are not cases of 2.1, and its local theorem for densities (3.2) has no
  counterpart here.
- InfinitelyDivisibleLawsAndTriangularArrays: the classification of the limits of normalized
  sums as stable laws with an index (7.2, 7.3) is owned there, not here. Potter's bounds (1.4)
  follow from its representation theorem but are not stated there, and are owned here; so are the
  facts on arbitrary norming sequences (1.3), beyond the particular normings of its 7.4.
- StandardDistributions, Layer 15, and Tau Ceti own the stable laws, their densities, support and
  positivity; 1.2 identifies the limit law with one of them.
- MathematicalStatisticsHigherOrderAndResampling: a law with `HasMaximalSpan c d`, cast to `ℝ`, is
  a lattice law there (3.1) with maximal span `d`.
- BienaymeGaltonWatsonTrees: its 3.5 and 4.2 supply example 4.3, whose finite-variance case is its
  4.5. This roadmap states no tree theorem.

**Boundaries.** MarkovChainsAndRenewal defines lattice laws on the half-line by their support in
`aℕ`, for the renewal theorem; nothing passes between it and this roadmap. RandomWalkFluctuationTheory
treats the simple random walk and excludes local limit theorems; the simple random walk appears
here only in Checks.

**Not treated here.** The multidimensional local limit theorem; local limit theorems for
densities in stable domains; large and moderate deviations, local or not; the one-big-jump local
estimates of Doney and of Armendáriz–Loulakis and the local large deviations of
Caravenna–Doney; renewal theorems, including the strong renewal theorem; local limit theorems for
Markov chains and for non-identically distributed summands; rates of convergence; the converse
direction, from the local theorem to the integral one.

## Exact supplier contracts

### From Mathlib

- `Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`:
  `MeasureTheory.TendstoInDistribution`. `Mathlib/Probability/IdentDistrib.lean`:
  `ProbabilityTheory.IdentDistrib`. `Mathlib/Probability/Independence/Basic.lean`:
  `ProbabilityTheory.iIndepFun`, `ProbabilityTheory.iIndepFun_iff_map_fun_eq_pi_map` (the joint
  law of independent variables is the product law).
- `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean`: `MeasureTheory.charFun`,
  `MeasureTheory.norm_charFun_le_one`, `MeasureTheory.charFun_neg` (conjugation),
  `MeasureTheory.charFun_conv` (convolution), `MeasureTheory.charFun_map_mul`,
  `MeasureTheory.charFun_map_add_const`;
  `Mathlib/MeasureTheory/Measure/CharacteristicFunction/TaylorExpansion.lean`:
  `MeasureTheory.continuous_charFun`.
- `Mathlib/Probability/Independence/CharacteristicFunction.lean`:
  `ProbabilityTheory.iIndepFun.charFun_map_fun_finsetSum_eq_prod` (independent sums).
- `Mathlib/MeasureTheory/Measure/LevyConvergence.lean`:
  `MeasureTheory.ProbabilityMeasure.tendsto_iff_tendsto_charFun` (Lévy's continuity theorem);
  `Mathlib/MeasureTheory/Measure/ProbabilityMeasure.lean`:
  `MeasureTheory.ProbabilityMeasure.tendsto_iff_forall_integral_tendsto` (bounded continuous tests).
- `Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean`: `tendsto_integral_exp_inner_smul_cocompact`
  (Riemann–Lebesgue); `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`:
  `MeasureTheory.tendsto_integral_of_dominated_convergence`;
  `Mathlib/MeasureTheory/Integral/Prod.lean`: `MeasureTheory.integral_prod` (Fubini).

### From Tau Ceti

- `TauCeti/Analysis/Bochner/CharFun/Inversion.lean`, namespace `MeasureTheory.Measure`:
  `charFunDensity` (the convention above), `charFunDensity_of_not_integrable` (zero when the
  characteristic function is not integrable), `continuous_charFunDensity`,
  `eq_withDensity_charFunDensity`.
- `TauCeti/Probability/Distributions/Stable/Basic.lean`, namespace `TauCeti.Probability`:
  `stableMeasure` (the `S₀` stable law), `stableMeasure_zero_scale`, `stableMeasure_two`.
- `TauCeti/Probability/Distributions/Stable/Exponent.lean`: `stableS1Location`,
  `stableCharacteristicExponent_add_location_eq_s1_of_ne_one`,
  `stableCharacteristicExponent_add_location_eq_s1_one` (the `S₁` exponent), used in 1.2.
- `TauCeti/Probability/Distributions/Stable/PDF.lean`: `stablePDFReal`, `stablePDFReal_def` (it
  is `charFunDensity` of the stable law), `norm_charFun_stableMeasure`,
  `integrable_charFun_stableMeasure`, `stableMeasure_eq_withDensity`, `continuous_stablePDFReal`,
  `stablePDFReal_nonneg`, `stablePDFReal_le` (the bound `Γ(1/α)/(π α s)`).
- Used in the Checks: `TauCeti/Probability/Distributions/Stable/Operations.lean`:
  `stableMeasure_one_zero`, `stableMeasure_map_neg`;
  `TauCeti/Probability/Distributions/Stable/Levy.lean`: `stableMeasure_one_half_one`.

### From LocalLimitTheorems

- 1.1 `HasMaximalSpanOne` (imported by `Suggested.lean`); 1.2, the characterization of maximal span
  one by `|charFun| < 1` off `2πℤ`, and 1.3, inversion on the integers, both steps of the proof of
  its 1.4, used in the route of 2.1; the affine reduction in the route of its 1.5, used in the
  real-lattice form of 2.1.

### From InfinitelyDivisibleLawsAndTriangularArrays

- 1.2 `tendstoLocallyUniformly_charFun`; 1.3 `IsDegenerate` (imported), `convergence_of_types`.
- 3.2 `IsInfinitelyDivisible.exists_hasLevyTriplet`.
- 5.3 `tendstoInDistribution_iff_levyTriplet` (the Doeblin–Gnedenko criterion, with the truncated
  variance `LevyTriplet.truncVar`).
- 6.1 `IsRegularlyVarying`, `IsSlowlyVarying` (imported), and the representation theorem (its
  target in prose); 6.3 `truncSecondMoment`.
- 7.2 `IsStableLawWithIndex` (imported), `IsStableLaw.exists_index`,
  `IsStableLaw.isInfinitelyDivisible`, `isStableLaw_iff_levyTriplet`, and the stable
  characteristic functions (its target in prose); 7.3 `IsInDomainOfAttraction`,
  `isStableLaw_iff_exists_isInDomainOfAttraction`; 7.4 `isInDomainOfAttraction_gaussianReal_iff`,
  `exists_isInDomainOfAttraction_iff`, and the normings of its target in prose.

### From StandardDistributions

- 15.1 the `S₀` and `S₁` parametrizations; 15.3 the named specializations (Gaussian, Cauchy,
  Lévy); 15.4 the support and the strict positivity of the stable density on the interior of the
  support (targets in prose there), used in 1.2 and 4.3.

### From MathematicalStatisticsHigherOrderAndResampling

- 2.1 `polya_density_charFun_tail` (the Pólya density and its characteristic function `(1 − |t|/L)⁺`),
  used in 3.1.
- 3.1 `IsLatticeLaw`, `exists_lt_one_norm_charFun_le_of_not_isLatticeLaw` (the nonlattice bound),
  and the maximal span of a nondegenerate lattice law, used in 3.1 and 4.1.

### From BranchingProcessesAndRandomGraphs

- 1.1 `natCast_mul_measure_firstHit_eq` (the hitting-time theorem: for independent identically
  distributed integer steps at least `−1` and the walk `k + Y 0 + ⋯`,
  `t · P(first hit of 0 at t) = k · P(walk at 0 at time t)` in `ℝ≥0∞`), used in 4.2.

### From BienaymeGaltonWatsonTrees

- 3.5 `natCast_mul_bgwLaw_vertexCount` (for `n ≥ 1`, `n P(|T| = n)` is the probability that `n`
  offspring numbers add up to `n − 1`) and 4.2 `offspringSpan`, `bgwLaw_vertexCount_ne_zero` (the
  sizes of positive probability), used in the example 4.3.

## Prior work (provenance only)

The Lean library random-trees-lean (tag `v1.0.1`, commit
`3fe0ebb65a83f140bcdc288df6a00d659476cba3`, github.com/igor-kortchemski/random-trees-lean,
Apache-2.0), by the author of this roadmap, proves several of these statements for critical
offspring laws whose step law lies in the domain of attraction of the spectrally positive stable
law with Laplace exponent `λ^α`, `α ∈ (1, 2]`, with a monotone norming. It is a cited source,
not the specification: this roadmap asks for all `α ∈ (0, 2]`, any norming and centering, and the
nonlattice theorem. `Suggested.lean` shares no declaration name with it and neither imports nor
calls it.

| Item | Library declaration (module) |
| --- | --- |
| 1.3 | `BGW.StableTrees.Scalar.regularlyVaryingSeq`, `BGW.StableTrees.Scalar.tendsto_atTop` (`BGW.StableTrees.Scalar.Normalization`), for its monotone norming, as a regularly varying sequence |
| 1.4 | `BGW.Analysis.RegularVariation.RegularlyVaryingSeq.potter` (`BGW.Analysis.RegularVariation.Potter`), for monotone regularly varying sequences |
| 1.5 | `BGW.StableTrees.Scalar.exists_norm_stepCF_pow_le_exp` (`BGW.StableTrees.Scalar.CFBounds`), with an unspecified exponent `γ > 0`, proved by comparing the norming at two times instead of through the truncated second moment |
| 2.1 | `BGW.StableTrees.Scalar.localLimit`, `BGW.StableTrees.Scalar.localLimit_of_support`, `BGW.StableTrees.Scalar.walkProb_eq_zero_of_not_dvd` (`BGW.StableTrees.Scalar.LocalLimit`) |
| 4.3 | `BGW.StableTrees.Attraction.nat_mul_sizeProb`, `BGW.StableTrees.Attraction.sizeProb_lattice_asymp`, `BGW.StableTrees.Attraction.sizeProb_pos_iff` (`BGW.StableTrees.Attraction.SizeProbability`) |

These modules are reached from `import BGW`; of the declarations above only `sizeProb_pos_iff` is
listed in the library's `docs/RESULT_INDEX.md`. A forest form of 4.2, uniform in the time and the
number of trees, is `BGW.StableTrees.forestLocalLimit_uniform` (`BGW.StableTrees.ForestLocalLimitLocal`).

## References

- Rick Durrett, *Probability: Theory and Examples*, fifth edition, version of 11 January 2019,
  author's page at Duke University (https://services.math.duke.edu/~rtd/PTE/PTE5_011119.pdf):
  §3.5, the definitions on p. 161, Theorems 3.5.2 and 3.5.3 (p. 162; proof pp. 163–164) and
  Theorem 3.5.4 (p. 164; proof pp. 164–166); §3.8, Theorem 3.8.2 (p. 186), Lemma 3.8.3 (p. 187),
  (3.8.12) (p. 189), Example 3.8.5 (p. 190) and Theorem 3.8.8 (p. 191).
- Francesco Caravenna and Ron Doney, *Local large deviations and the strong renewal theorem*,
  arXiv:1612.07635, version dated 3 July 2019 (https://arxiv.org/abs/1612.07635): (1.2)–(1.3),
  pp. 1–2; §2.2, (2.2), and §2.3, (2.5)–(2.7), p. 10.
- Kortchemski (2013): Igor Kortchemski, *A simple proof of Duquesne's theorem on contour
  processes of conditioned Galton–Watson trees*, in C. Donati-Martin et al. (eds.), *Séminaire de
  Probabilités XLV*, Lecture Notes in Mathematics 2078, Springer, 2013, pp. 537–558
  (arXiv:1109.4138): Proposition 2 (p. 542), Proposition 3 (p. 543), Theorem 1 and Lemma 1
  (p. 544), Lemma 3 (p. 550) and its proof in §3.3 (pp. 555–557).
- Kortchemski (2012): Igor Kortchemski, *Invariance principles for Galton–Watson trees
  conditioned on the number of leaves*, Stochastic Processes and their Applications 122 (2012),
  3126–3172 (arXiv:1110.2163): Proposition 1.7 and Theorem 1.10 (p. 3134),
  Lemma 1.11 and Remark 1.12 (p. 3135).
- I. A. Ibragimov and Yu. V. Linnik, *Independent and Stationary Sequences of Random Variables*,
  ed. J. F. C. Kingman, Wolters-Noordhoff, Groningen, 1971: (2.1.4), p. 38; (2.2.18) and its
  proof, p. 46; Theorem 4.2.1 (p. 121; proof pp. 121–124, with (4.2.7) on p. 123); Appendix 1,
  p. 397.
- N. H. Bingham, C. M. Goldie and J. L. Teugels, *Regular Variation*, Encyclopedia of Mathematics
  and its Applications 27, Cambridge University Press, first paperback edition (with additions),
  1989 (first published 1987): Theorem 1.5.6 (p. 25), Theorem 1.10.7 (p. 56), the remark after
  Theorem 8.3.1 and Theorem 8.3.2 (p. 347), §8.4.1 with Theorems 8.4.1 and 8.4.2 (p. 351) and the
  remark on p. 353, §8.9.3 (p. 383).
- B. V. Gnedenko and A. N. Kolmogorov, *Limit Distributions for Sums of Independent Random
  Variables*, translated and revised by K. L. Chung, revised edition, Addison-Wesley, Reading,
  Mass., 1968: §48, condition (ω) (p. 232); §50 (pp. 235–239), the theorem on p. 236.
- Stone (1967): Charles Stone, *On local and ratio limit theorems*, in J. Neyman (ed.),
  *Proceedings of the Fifth Berkeley Symposium on Mathematical Statistics and Probability*,
  vol. II, part 2, University of California Press, Berkeley, 1967, pp. 217–224: Theorem 1 and its
  attributions (p. 218), the omission of its proof (p. 220), reference [12] (p. 224).
- Stone (1965): Charles Stone, *A local limit theorem for nonlattice multi-dimensional
  distribution functions*, Ann. Math. Statist. 36 (1965), 546–551: the Theorem, display (5)
  (p. 546), Corollaries 1–4 (p. 547), the proof in §2 (pp. 547–551).
