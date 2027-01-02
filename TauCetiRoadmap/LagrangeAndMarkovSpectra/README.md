# Roadmap: Lagrange and Markov spectra

**Summary.** The Lagrange value of an irrational number `ξ` is `L(ξ) = limsup_{q → ∞} 1/(q‖qξ‖)`,
where `‖·‖` is the distance to the nearest integer; the Lagrange spectrum `𝓛` is the set of finite
Lagrange values. The Markov value of a real indefinite binary quadratic form `f = ax² + bxy + cy²`
with no zero at a nonzero integer point is `√(b² − 4ac) / inf |f(x, y)|`, the infimum over nonzero
integer points; the Markov spectrum `𝓜` is the set of finite Markov values. Hurwitz's theorem,
in pinned Mathlib, says `L(ξ) ≥ √5`. This roadmap builds the two spectra on continued fractions and
turns the positive Markoff triples of pinned Tau Ceti into the approximation theorem they were
invented for.

Headline theorems:

- **Perron's formula.** For irrational `ξ = [a₀; a₁, a₂, …]` with convergent denominators `qₙ`,
  `L(ξ) = limsup_n ([a_{n+1}; a_{n+2}, …] + qₙ₋₁/qₙ)`. Consequently `L(ξ) < ∞` exactly when `ξ`
  is badly approximable, `L` is invariant under `ξ ↦ (aξ + b)/(cξ + d)` with `ad − bc = ±1`, and
  for an eventually periodic expansion `L(ξ)` is a maximum over the period.
- **Bi-infinite sequences.** Both spectra are read off bi-infinite sequences `b` of positive
  integers through the Perron values `ℓₙ(b) = [bₙ; bₙ₊₁, …] + [0; bₙ₋₁, bₙ₋₂, …]`: `𝓛` is the set of
  finite values `limsup_{n → +∞} ℓₙ(b)` and `𝓜` the set of finite values `sup_n ℓₙ(b)`. Hence
  `𝓛 ⊆ 𝓜`.
- **Closedness.** `𝓛` and `𝓜` are closed, and `𝓛` is the closure of the Lagrange values of
  quadratic irrationals.
- **Markov's theorem.** `𝓛 ∩ (−∞, 3) = 𝓜 ∩ (−∞, 3) = {√(9m² − 4)/m : m a Markov number}`, the
  Markov numbers being the coordinates of the positive solutions of `x² + y² + z² = 3xyz`. So both
  spectra begin `√5, √8, √221/5, …`, have no other accumulation point below `3`, and contain `3`;
  an irrational number with `L(ξ) < 3` is a quadratic irrational.

Layer 1 sets up values of infinite continued fractions and Lagrange's theorem on periodic
expansions. Layer 2 treats the Lagrange value, Layer 3 the Markov value and the inclusion
`𝓛 ⊆ 𝓜`, Layer 4 closedness and Layer 5 Markov's theorem. Layers 4 and 5 rest on Layers 1–3;
they are independent of each other except that 5.3 uses 4.1.

## Conventions

- **Continued fractions.** `cfValue a` is the value `[a₀; a₁, a₂, …]` of the infinite regular
  continued fraction with entries `a : ℕ → ℕ`, defined as the limit of Mathlib's convergents
  `GenContFract.convs` of the continued fraction with head `a 0` and pairs `(1, a (k + 1))`. It is
  meaningful when `a (k + 1) ≥ 1` for all `k`; otherwise it is a junk value of `limUnder`.
  `[0; a₁, a₂, …]` is `1 / cfValue (a₁, a₂, …)`. Sequences `ℕ → ℕ` carry the product topology.
- **Partial quotients and convergents.** These are Tau Ceti's declarations in
  `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.lean`, written
  without the namespace `Real` below. `Real.partQuot ξ k` is the partial quotient `a_{k+1}` of `ξ`,
  as a natural number (`0` once the expansion of a rational `ξ` has terminated).
  `Real.convDen ξ n` and `Real.convErr ξ n` are the denominator `qₙ` and the signed error
  `qₙξ − pₙ` of the `n`-th convergent `Real.convergent ξ n = pₙ/qₙ` in lowest terms, with the
  numerator `Real.convNum ξ n = pₙ`. `q₀ = 1`.
- **Values in `ℝ≥0∞`.** Lagrange and Markov values are taken in `ℝ≥0∞`, where `0⁻¹ = ⊤` and
  `x / 0 = ⊤` for `x ≠ 0`. A spectrum is the set of FINITE values, as a subset of `ℝ` (the sources
  also admit `∞`).
- **Rationals.** `lagrangeValue r = ⊤` for rational `r`, because `‖qr‖ = 0` for every multiple
  `q` of the denominator; this is a junk value, and the Lagrange spectrum takes only irrational
  `ξ`. Gyoda (Definition 3.1.1) leaves `L` undefined at rationals; his Proposition 3.1.2 shows
  that no `L > 0` has infinitely many good approximations to a rational.
- **Forms.** A form is a `TauCeti.BinaryQuadraticForm ℝ` (coefficients `a, b, c`), with values
  `f.eval x y = ax² + bxy + cy²` and discriminant `f.discrim = b² − 4ac`. It is admissible when
  `b² − 4ac > 0` and it has no zero at a nonzero integer point. Only admissible forms enter the
  Markov spectrum. For a non-admissible indefinite form `markovValue` is `⊤` (the infimum is `0`);
  for `b² − 4ac ≤ 0` the square root is `0` and `markovValue` is `0`: junk values outside the
  spectrum. Gyoda (Definition 4.1.1) leaves `M(f)` undefined for forms with a nonzero integer zero
  and sets it to `∞` when the infimum is `0` without a zero.
- **Equivalence.** `ξ` and `(aξ + b)/(cξ + d)` with `a, b, c, d ∈ ℤ` and `ad − bc = ±1` are
  equivalent. For forms, `SL(2, ℤ)` acts through Tau Ceti's action of `SL(2, ℝ)`
  (`γ • f = f ∘ γ⁻¹`), applied to `Matrix.SpecialLinearGroup.map (Int.castRingHom ℝ) γ`; together
  with the reflection `⟨a, b, c⟩ ↦ ⟨a, −b, c⟩`, that is `(x, y) ↦ (x, −y)`, this gives `GL(2, ℤ)`.
- **Bi-infinite sequences.** `b : ℤ → ℕ` with `b n ≥ 1` for all `n`. The Perron value at `n` is
  `perronValue b n = [bₙ; bₙ₊₁, …] + [0; bₙ₋₁, bₙ₋₂, …]`; `markovSupValue b = sup_n` and
  `lagrangeLimsupValue b = limsup_{n → +∞}` of the Perron values, in `ℝ≥0∞`.
- **Markov numbers.** `markovNumbers` is the set of natural numbers `m` that occur as a coordinate
  of a triple in Tau Ceti's `TauCeti.positiveMarkoffTriples` (positive integer solutions of
  `x₀² + x₁² + x₂² = 3x₀x₁x₂`); these are Gyoda's Markov numbers (Definition 5.1.1 at
  `k₁ = k₂ = k₃ = 0`). `markovNumberValue m = √(9m² − 4)/m`.
- **Sources.** Gyoda's monograph is the main source (its numbering is cited as "Gyoda, Theorem
  3.1.3" and so on); Matheus supplies the definitions in the dynamical form and Perron's
  proposition; Zhang supplies closedness.

## Layer 1: continued fractions

### 1.1 Values of infinite continued fractions

Define `cfValue a` as in Conventions. Prove `cfValue_spec`: if `a (k + 1) ≥ 1` for all `k`, the
convergents tend to `cfValue a`, `cfValue a = a 0 + 1 / cfValue (a ∘ succ)`,
`a 0 < cfValue a < a 0 + 1`, `cfValue a` is irrational, and the digits of `cfValue a` are `a`:
`⌊cfValue a⌋₊ = a 0` and `partQuot (cfValue a) k = a (k + 1)` for every `k` (Gyoda, Theorem 2.3.2
for convergence and irrationality, Lemma 2.3.5 for the bounds, Proposition 2.4.5 for the
recursion, Theorem 2.3.4 for the digits); and `cfValue` is continuous on the set of such sequences.

*Needs:* Mathlib `GenContFract.convs`, `GenContFract.determinant`, `GenContFract.of`; Tau Ceti
`Real.partQuot`.

Route. Convergence is the alternating nested-interval argument of Gyoda, Theorem 2.3.2, with
Mathlib's determinant formula `GenContFract.determinant` (`|pₙqₙ₋₁ − pₙ₋₁qₙ| = 1`) and the growth
`qₙ ≥ n`: the even convergents increase strictly, the odd ones decrease strictly, and the value lies
strictly between any two consecutive convergents. The bounds follow (Gyoda, Lemma 2.3.5): the value
lies strictly between the convergents `a₀` and `a₀ + 1/a₁ ≤ a₀ + 1`. Irrationality (Gyoda, proof of
Theorem 2.3.2): from `0 < q₂ₖ · cfValue a − p₂ₖ < 1/q₂ₖ₊₁`, a value `c/d` with `d > 0` would give
integers `0 < c q₂ₖ − d p₂ₖ < d/q₂ₖ₊₁`, impossible once `q₂ₖ₊₁ > d`. The recursion passes to the
limit in `[a₀; a₁, …, aₙ] = a₀ + 1/[a₁; …, aₙ]`, using `cfValue (a ∘ succ) > a 1 ≥ 1`. The digits,
by induction on `k` with the bounds and the recursion applied to the shifted sequences: the
fractional part of `cfValue a` is `1 / cfValue (a ∘ succ)`, whose inverse has floor `a 1`, so
Mathlib's `GenContFract.of` computes the entries `a (k + 1)` one by one and never terminates.
Continuity: two admissible sequences that agree on the indices `0, …, n` have values in the same
interval between consecutive convergents, of length `1/(qₙ qₙ₊₁) ≤ 1/n²` by the determinant formula;
a neighbourhood of `a` in the product topology fixes finitely many entries.

**Checks.**
- `cfValue (fun _ => 1) = φ = (1 + √5)/2` and `cfValue (fun _ => 2) = 1 + √2`, as fixed points of
  `x = 1 + 1/x` and `x = 2 + 1/x` with `x > 1`.
- The hypothesis is needed: with `a = (0, 0, 0, …)` the partial denominators vanish, the
  convergents involve divisions by `0`, and `cfValue` is a junk value.

### 1.2 Complete quotients

Prove `complete_quotients`: for irrational `ξ`, `ξ = ⌊ξ⌋ + 1 / cfValue (partQuot ξ)` (Gyoda,
Theorem 2.3.3 and Theorem 2.3.4). That every `partQuot ξ k` is at least `1` is Tau Ceti's
`Real.one_le_partQuot` with `Irrational.not_of_terminatedAt` (the expansion of an irrational
number does not terminate), so `cfValue (partQuot ξ)` is meaningful. With 1.1 this gives
the complete quotients `ξ_{n+1} = cfValue (fun k => partQuot ξ (n + k)) = [a_{n+1}; a_{n+2}, …]`
and their recursion `ξ_{n+1} = a_{n+1} + 1/ξ_{n+2}`.

*Needs:* 1.1; Mathlib `GenContFract.of`, `GenContFract.of_convergence`,
`GenContFract.exists_int_eq_of_partDen`; Tau Ceti `Real.partQuot`, `Real.one_le_partQuot`,
`Irrational.not_of_terminatedAt`.

Route. Mathlib's `GenContFract.exists_int_eq_of_partDen` makes the partial denominators integers,
defined at every index (`Irrational.not_of_terminatedAt`), so they are the casts of `partQuot ξ k`.
By 1.1 the value `cfValue (partQuot ξ)` is the limit of the convergents of `ξ` with the head
removed, and Mathlib's `GenContFract.of_convergence` identifies the limit of the convergents of `ξ`
with `ξ`.

**Checks.**
- `partQuot φ k = 1` for all `k` (Tau Ceti's `TauCeti.partDens_of_goldenRatio`), and
  `partQuot √2 k = 2`.
- For `ξ = 1/2` the expansion terminates: `partQuot (1/2) 0 = 2` and `partQuot (1/2) k = 0` for
  `k ≥ 1`; the irrationality hypothesis is what excludes this.

### 1.3 Lagrange's theorem on periodic expansions

Prove `exists_quadratic_iff_eventually_periodic`: an irrational `ξ` is a root of a quadratic
`aX² + bX + c` with integer coefficients and `a ≠ 0` exactly when its partial quotients are
eventually periodic (Gyoda, Theorem 2.5.3 (1), Lagrange's theorem; the "if" direction is Euler's).

*Needs:* 1.1, 1.2.

Route. (Gyoda, Section 2.5.) If `partQuot ξ (n + k) = partQuot ξ n` for `n ≥ N`, the complete
quotient `y = ξ_{N+1}` satisfies `y = [a_{N+1}; …, a_{N+k}, y]`, so by Gyoda, Proposition 2.4.5 it
is a fixed point of an integer Möbius map of determinant `±1`, hence a root of an integer quadratic
with nonzero leading coefficient (`y` is irrational, so the quadratic is not degenerate); `ξ` is an
integer Möbius image of `y` of determinant `±1` (Proposition 2.4.5 again), and such images of
quadratic irrationals are quadratic (Gyoda, Theorem 2.5.4). Conversely (Lagrange), every complete
quotient of a quadratic irrational of discriminant `D` is a root of an integer quadratic of the same
discriminant whose leading coefficient is bounded in terms of `ξ` and `D`, because the convergents
approximate `ξ`; finitely many quadratics have finitely many roots, so two complete quotients
coincide, and 1.2 then makes the expansion eventually periodic.

**Checks.**
- `√2 = [1; 2, 2, …]` (root of `X² − 2`) and `1 + √3 = [2; 1, 2, 1, …]` (root of `X² − 2X − 2`).
- `e = [2; 1, 2, 1, 1, 4, 1, 1, 6, …]` has unbounded partial quotients, so it is not eventually
  periodic, and it is not a quadratic irrational.

### Examples

`[1; 1, 1, …] = φ`, `[1; 2, 2, …] = √2` and `[2; 1, 2, 1, …] = 1 + √3`. The convergent
denominators of `φ` are the Fibonacci numbers `1, 1, 2, 3, 5, …`.

### Dependencies

Mathlib `GenContFract`; Tau Ceti `Real.partQuot`, `Real.one_le_partQuot`,
`Irrational.not_of_terminatedAt`, `TauCeti.partDens_of_goldenRatio` (in a Check).

## Layer 2: the Lagrange value

### 2.1 The Lagrange value and the Lagrange spectrum

Define `lagrangeValue ξ = limsup_{q → ∞} (q |qξ − round(qξ)|)⁻¹` in `ℝ≥0∞` and
`lagrangeSpectrum`, the set of `(lagrangeValue ξ).toReal` over irrational `ξ` with
`lagrangeValue ξ ≠ ⊤` (Matheus, Definitions 4 and 6).

*Needs:* Mathlib `Filter.limsup`, `round`, `Irrational`.

**Checks.**
- At `q = 0` the term is `0⁻¹ = ⊤`; a single term does not change a `limsup`.
- `L(e) = ⊤`: the partial quotients `1, 2, 1, 1, 4, 1, 1, 6, …` of `e` are unbounded, and by 2.4
  the Perron values exceed `a_{n+2}`. Numerically the Perron values of `e` reach `19.03` at the
  partial quotient `18`.

### 2.2 The approximation reading

Prove `lagrangeValue_eq_iSup`: for irrational `ξ`, `L(ξ)` is the supremum of the `L > 0` for which
infinitely many rationals `r` satisfy `|ξ − r| < 1/(L q²)`, `q` the reduced denominator of `r`
(Gyoda, Definition 3.1.1, and Matheus, Definition 4, agree).

*Needs:* 2.1; Mathlib `Rat.den`, `Set.Infinite`.

Route. (Proved here.) In `ℝ≥0∞`, the `limsup` of `u_q` is the supremum of the `L` for which
`u_q > L` for infinitely many `q`. If `r = p/q` is reduced and `|ξ − r| < 1/(Lq²)` then
`q‖qξ‖ ≤ q|qξ − p| < 1/L`; distinct reduced fractions with bounded denominators near `ξ` are
finitely many, so infinitely many `r` give infinitely many `q`. Conversely let infinitely many `q`
satisfy `q|qξ − p| < 1/L` with `p = round(qξ)`, and write `p/q = p'/q'` reduced, `q = kq'`, `p = kp'`.
Then `q'|q'ξ − p'| = q|qξ − p|/k² < 1/L`. For a fixed reduced `p'/q' ≠ ξ` the quantity
`q|qξ − p| = k² q'|q'ξ − p'|` exceeds `1/L` once `k` is large, so infinitely many `q` give
infinitely many reduced fractions.

**Checks.**
- Non-reduced fractions do not change the value: `2/2` approximates `φ` with `2|2φ − 2| =
  2.47`, four times the error `0.618` of `1/1`.
- At `L = 1` the set of the reading is infinite for every irrational `ξ` (Dirichlet), so the
  supremum is over a nonempty family.
- With Mathlib's `Real.infinite_rat_abs_sub_lt_one_div_sqrt_five_mul_den_sq_of_irrational` the
  reading gives `L(ξ) ≥ √5`, and with Tau Ceti's
  `TauCeti.finite_setOf_abs_goldenRatio_sub_lt_of_sqrt_five_lt` it gives `L(φ) = √5`.

### 2.3 Perron's identity at the convergents

Prove `convDen_mul_abs_convErr`: for irrational `ξ` and every `n`,
`q_{n+1} |q_{n+1} ξ − p_{n+1}| = 1 / ([a_{n+2}; a_{n+3}, …] + qₙ/q_{n+1})` (Matheus,
Proposition 21; Gyoda, proof of Theorem 3.1.3, with Lemma 3.1.4 for
`q_{n+1}/qₙ = [a_{n+1}; aₙ, …, a₁]`).

*Needs:* 1.2; Mathlib `GenContFract.determinant`; Tau Ceti `Real.den_convergent`,
`Real.num_convergent`, `Real.convDen`, `Real.convErr`, `Real.partQuot`.

Route. By 1.2, `ξ = (ξ_{n+2} p_{n+1} + pₙ)/(ξ_{n+2} q_{n+1} + qₙ)` (Gyoda, Proposition 2.4.5, with
the complete quotient `ξ_{n+2}`), so `q_{n+1} ξ − p_{n+1} = ±1/(ξ_{n+2} q_{n+1} + qₙ)` by the
determinant formula; multiply by `q_{n+1}`. Tau Ceti's `Real.den_convergent` and
`Real.num_convergent` identify `convDen` and the numerators in `convErr` with the continuants.

**Checks.**
- For `ξ = √3 + 1/7 = [1; 1, 6, 1, 168, …]` both sides agree to 12 digits for `n = 0, …, 5`; at
  `n = 2` they are `0.00589117273…`. Shifting the tail by one index (`[a_{n+1}; …]` in place of
  `[a_{n+2}; …]`) is off by `0.86` at `n = 3`.
- For `φ` and `n = 0`: `|φ − 2| = 0.381966…` and `1/(φ + 1/1) = 0.381966…`.

### 2.4 Perron's formula

Prove `lagrangeValue_eq_limsup`: for irrational `ξ`,
`L(ξ) = limsup_n ([a_{n+2}; a_{n+3}, …] + qₙ/q_{n+1})` (Gyoda, Theorem 3.1.3; Matheus, (1.4)–(1.5)
after Proposition 21).

*Needs:* 2.1, 2.3; Mathlib `Real.exists_rat_eq_convergent`; Tau Ceti
`Real.tendsto_den_convergent`, `Real.monotone_den_convergent`.

Route. (Gyoda, proof of Theorem 3.1.3.) By 2.3 the terms at the convergent denominators are the
Perron values `λ_{n+1}`. For every `q` with `q‖qξ‖ < 1/2`, the fraction `round(qξ)/q` in lowest
terms is a convergent (Legendre: Mathlib's `Real.exists_rat_eq_convergent`), and its reduced
denominator gives a smaller value of `q‖qξ‖` (as in 2.2); and `λₙ ≥ 2` infinitely often (if `aⱼ ≥ 2`
infinitely often then `λ_{j−1} > 2`; otherwise `λₙ → √5`), so the `limsup` over all `q` equals the
`limsup` over convergent denominators. The convergent denominators are strictly increasing from `n =
1` on for irrational `ξ` and tend to `∞` (Tau Ceti's `Real.tendsto_den_convergent`).

**Checks.**
- For `√2` and `(11 + √221)/10` the maximum of the terms over `30 ≤ n < 55` and the maximum of
  `1/(q‖qξ‖)` over `2000 ≤ q < 60000` agree to 8 digits: `√8 = 2.8284271…` and
  `√221/5 = 2.9732137…`.
- `√2 = [1; 2, 2, …]` gives terms tending to `[2; 2, …] + [0; 2, 2, …] = (1 + √2) + (√2 − 1)`, so
  `L(√2) = √8`.
- For `φ` the convergent denominators are `1, 1, 2, …`: the index shift by one in the statement
  avoids the repeated `q₀ = q₁ = 1`.

### 2.5 Finite Lagrange values

Prove `lagrangeValue_lt_top_iff`: for every real `ξ`, `L(ξ) < ⊤` if and only if `ξ` is badly
approximable (Tau Ceti's `TauCeti.BadlyApproximable`). In particular `L(r) = ⊤` for rational `r`.

*Needs:* 2.1; Tau Ceti `TauCeti.BadlyApproximable`, `TauCeti.badlyApproximable_iff`.

Route. (Proved here.) A `limsup` in `ℝ≥0∞` is finite exactly when the sequence is eventually
bounded; finitely many `q ≥ 1` with `q‖qξ‖ > 0` change nothing, which is Tau Ceti's
`TauCeti.badlyApproximable_iff`. A rational `r` is not badly approximable (`q‖qr‖ = 0` at the
denominator), and every multiple of the denominator contributes `0⁻¹ = ⊤`.

**Checks.**
- `√2` is badly approximable (Tau Ceti's `TauCeti.badlyApproximable_sqrt_two`) and `L(√2) = √8`.
- `e` is not badly approximable and `L(e) = ⊤`.
- With ProbabilisticAndMetricNumberTheory 4.10 (`bounded_partial_denominators_iff_badlyApproximable`)
  this says that, for irrational `ξ` in `(0, 1)`, `L(ξ) < ⊤` exactly when the partial quotients
  are bounded
  (Gyoda, Proposition 3.2.1, proves this directly from `a_{n+2} < λ_{n+1} < a_{n+2} + 2`).

### 2.6 Invariance under equivalence

Prove `lagrangeValue_moebius`: for irrational `ξ` and integers with `ad − bc = ±1`,
`L((aξ + b)/(cξ + d)) = L(ξ)` (Gyoda, Proposition 3.3.1).

*Needs:* 2.2; Mathlib `Irrational`.

Route. (Proved here, on the approximation reading 2.2.) Put `η = (aξ + b)/(cξ + d)`; `cξ + d ≠ 0`
because `ξ` is irrational and `(c, d) ≠ (0, 0)`. The unimodular map `p/q ↦ (ap + bq)/(cp + dq)`
is a bijection of `ℚ ∪ {∞}` that maps reduced fractions to reduced fractions up to sign and
satisfies `η − p'/q' = ±(ξ − p/q)/((cξ + d)(c p/q + d))` with `q' = cp + dq`. Hence
`q'² |η − p'/q'| = q² |ξ − p/q| · (q'/q)² / |(cξ + d)(cp/q + d)|`, and the last factor tends to
`1` as `p/q → ξ`, since `q'/q = c p/q + d → cξ + d ≠ 0`. Good approximations of `ξ` with `q → ∞`
tend to `ξ`, the finitely many with `cp + dq = 0` do not matter, and the map has an inverse of the
same kind, so the two `limsup`s agree. Gyoda's route through Serret's theorem (equal tails of the
expansions, Gyoda, Theorem 2.4.6) is an alternative.

**Checks.**
- For `ξ = √3 + 1/7 = (1 + √147)/7`, the exact expansions of `ξ`, `(2ξ + 1)/(ξ + 1)` and
  `(ξ + 2)/(ξ + 1)` (determinant `−1`) have the same period of length `30` up to a shift, and the
  maximum of the Perron values over the period is `169.740979141…` for all three.
- The determinant condition is needed: `2φ = 1 + √5 = [3; 4, 4, …]` has
  `L(2φ) = (2 + √5) + (√5 − 2) = 2√5 ≠ √5`.

### 2.7 Bi-infinite sequences and the Lagrange spectrum

Define `perronValue`, `markovSupValue` and `lagrangeLimsupValue` as in Conventions. Prove
`lagrangeSpectrum_eq`: the Lagrange spectrum is the set of finite values
`limsup_{n → +∞} ℓₙ(b)` over bi-infinite sequences `b` of positive integers (Gyoda, Corollary 3.1.6,
Perron's identity).

*Needs:* 1.1, 2.4.

Route. (Gyoda, proof of Corollary 3.1.6.) Given `b`, put `α = [0; b₁, b₂, …]`, whose partial
quotients are `b₁, b₂, …` by the digits clause of 1.1; by 2.4 `L(α)` is the
`limsup` of `[bₙ; bₙ₊₁, …] + [0; bₙ₋₁, …, b₁]`, and `ℓₙ(b)` differs from this by at most
`1/(n(n − 1))` (Gyoda, Lemma 3.1.7, comparing a finite continued fraction with its extension by a
tail `> 1`). Conversely given `α`, extend its partial quotients by `1` to the left; the integer part
`a₀` does not enter 2.4.

**Checks.**
- The constant sequence `1` has `ℓₙ = [1; 1, …] + [0; 1, 1, …] = φ + 1/φ = √5` for every `n`.

### 2.8 Eventually periodic expansions

Prove `lagrangeValue_of_periodic`: if the partial quotients of an irrational `ξ` satisfy
`partQuot ξ (n + k) = partQuot ξ n` for `n ≥ N`, with `k ≥ 1`, then `L(ξ) = S(b)` for the periodic
bi-infinite sequence `b` repeating `partQuot ξ N, …, partQuot ξ (N + k − 1)` (Gyoda, Corollary
3.3.4 with Theorem 3.3.3).

*Needs:* 1.1, 2.4, 2.7.

Route. (Gyoda, proof of Theorem 3.3.3.) Along each residue class of `n` modulo `k`, the complete
quotient `ξ_{n+2}` is eventually constant and the reversed finite continued fraction `qₙ/q_{n+1}`
converges to the backward tail of `b` (continuity, 1.1); so the terms of 2.4 converge along each
class, the `limsup` is the largest of the `k` limits, and these are the Perron values of `b` over
one period. Invariance 2.6 is not needed: the head `a₀, …, a_N` only shifts indices.

**Checks.**
- For `ξ = [0; 3, 1, 2, 2, 1, 1, 2, 2, 1, 1, …]` (period `(2, 2, 1, 1)` from `N = 2`) the terms of
  2.4 over `60 ≤ n < 100` have maximum `2.973213749…`, equal to 10 digits to `√221/5`, the maximum
  of the four Perron values of `b`; Gyoda's trace formula (Theorem 3.3.5) gives `√(tr(F)² − 4)/min F₂₁ = √(15² − 4)/5`
  for `F = (2 1; 1 0)²(1 1; 1 0)²`, whose trace is `15`.
- The period need not be the least one: `(1, 1)` and `(1)` give the same value `√5`.

### Examples

`L(φ) = √5`, `L(√2) = √8`, `L(1 + √3) = √12` (Gyoda, Example 3.3.7), `L(e) = ⊤`, `L(r) = ⊤` for
rational `r`. The quadratic irrational `[0; 2, 2, 1, 1, 2, 2, 1, 1, …]` has `L = √221/5`.

### Dependencies

§1.1, §1.2; Mathlib `Real.exists_rat_eq_convergent`, `GenContFract.determinant`; Tau Ceti
`TauCeti.BadlyApproximable`, `TauCeti.badlyApproximable_iff`, `Real.den_convergent`,
`Real.num_convergent`, `Real.tendsto_den_convergent`, `Real.partQuot`, `Real.convDen`,
`Real.convErr`; ProbabilisticAndMetricNumberTheory §4.10
(`bounded_partial_denominators_iff_badlyApproximable`, in a Check of 2.5).

## Layer 3: the Markov value

### 3.1 The Markov value and the Markov spectrum

Define `formMin f` (the infimum of `|f|` over nonzero integer points), `markovValue f =
√(b² − 4ac) / formMin f` in `ℝ≥0∞`, `IsAdmissibleForm` and `markovSpectrum`, for
`f : TauCeti.BinaryQuadraticForm ℝ` (Gyoda, Definition 4.1.1; Matheus, Definition 8).

*Needs:* Tau Ceti `TauCeti.BinaryQuadraticForm`, `TauCeti.BinaryQuadraticForm.eval`,
`TauCeti.BinaryQuadraticForm.discrim`; Mathlib `iInf`, `Real.sqrt`.

**Checks.**
- `x² − xy − y²` has discriminant `5` and minimum `1` (attained at `(1, 0)`): Markov value `√5`.
  `x² − 2xy − y²`: `√8`. `5x² + 11xy − 5y²`: discriminant `221`, minimum `5`, Markov value
  `√221/5`.
- `xy` has the zero `(1, 0)` and is not admissible; its `markovValue` is `⊤`.

### 3.2 Admissible forms

Prove `isAdmissibleForm_iff`: an indefinite form is admissible exactly when `a ≠ 0` and
`ax² + bx + c` has no rational root (Gyoda, Corollary 4.1.4, with Propositions 4.1.2 and 4.1.3).

*Needs:* 3.1.

Route. (Gyoda.) A zero `(x, y)` with `y = 0` forces `a = 0`; with `y ≠ 0` it gives the rational
root `x/y`; a rational root `p/q` gives the zero `(p, q)`; `a = 0` gives the zero `(1, 0)`.

**Checks.**
- `x² − 2y²` is admissible (`√2` is irrational); `x² − y²` is not (zero at `(1, 1)`).

### 3.3 Invariance under `GL₂(ℤ)`

Prove `markovValue_smul`: admissibility and the Markov value are unchanged under the action of
every `γ ∈ SL(2, ℤ)` (through `SL(2, ℝ)`) and under the reflection `⟨a, b, c⟩ ↦ ⟨a, −b, c⟩`
(Gyoda, Theorem 4.2.1 and Corollary 4.3.1). The discriminant is Tau Ceti's
`TauCeti.BinaryQuadraticForm.discrim_smul` and is not restated.

*Needs:* 3.1; Tau Ceti `TauCeti.BinaryQuadraticForm.eval_smul`,
`TauCeti.BinaryQuadraticForm.discrim_smul`; Mathlib `Matrix.SpecialLinearGroup.map`.

Route. (Gyoda.) By Tau Ceti's `TauCeti.BinaryQuadraticForm.eval_smul`, `(γ • f)(x, y) = f(γ⁻¹(x, y))`,
and `γ⁻¹` has integer entries and permutes the nonzero integer points; so the zeros and the
infimum are unchanged, and so is the discriminant. The reflection permutes the nonzero integer
points as well and does not change `b²`.

**Checks.**
- `x² − xy − y²` under `T = (1 1; 0 1)` becomes `⟨1, −3, 1⟩`, that is `x² − 3xy + y²`
  (Tau Ceti's `TauCeti.BinaryQuadraticForm.T_smul`: `⟨a, b − 2a, a − b + c⟩`), again of
  discriminant `5` and minimum `1`.

### 3.4 The bi-infinite formula

Define `cfDigit θ` (`⌊θ⌋₊` followed by `partQuot θ`) and `biDigits θ η`, the bi-infinite sequence
with `θ = [b₀; b₁, …]` and `η = [b₋₁; b₋₂, …]`. Prove `markovValue_eq_markovSupValue`: for
irrational `θ, η > 1`, the form `(x − θy)(x + y/η) = ⟨1, 1/η − θ, −θ/η⟩` is admissible and its
Markov value is `S(b)` (Gyoda, Theorem 4.3.3). Prove `markovSpectrum_eq`: the Markov spectrum is
the set of finite `S(b)` over bi-infinite sequences of positive integers (Gyoda, Corollary 4.3.4).

*Needs:* 1.1, 1.2, 2.7, 3.2, 3.3.

Route. (Gyoda, Section 4.3.) Admissibility is 3.2: the roots `θ` and `−1/η` are irrational. Every
admissible form is equivalent to a canonical reduced one, whose roots are `θ > 1` and
`−1/η ∈ (−1, 0)` (Gyoda, Theorem 4.2.5); by 3.3 the value is unchanged by the equivalence, and the
reduced form is a nonzero multiple `c · (x − θy)(x + y/η)`, possibly with `c < 0` (for example
`−(x² − xy − y²)`): multiplying a form by `c` multiplies both `√D` and `inf |f|` by `|c|`, so the
Markov value is unchanged. The right and left neighbours `f ∘ F_ε` with `F_ε = (ε 1; 1 0)` and
`ε = ⌊θ⌋`, `⌊η⌋` shift the bi-infinite sequence (Lemma 4.3.5, Proposition 4.3.6, Corollary 4.3.8);
the identity `ℓᵢ(b) = √D / |fᵢ(1, 0)|` holds along the chain (Proposition 4.3.9); and the infimum
of `|f|` over nonzero integer points is the infimum of `|fᵢ(1, 0)|` along the chain (Proposition
4.3.10). Conversely every `b` arises from `θ = [b₀; b₁, …]` and `η = [b₋₁; b₋₂, …]`:
`biDigits θ η = b` by the digits clause of 1.1.

**Checks.**
- The discriminant of `(x − θy)(x + y/η)` is `(θ + 1/η)²`, and `θ + 1/η = ℓ₀(b)`.
- For the period `(2, 2, 1, 1)` the form `(x − θy)(x + y/η)` built from the periodic sequence has
  minimum over `|y| ≤ 3000` (with the integers next to `θy` and `−y/η`) giving
  `√D / min = 2.97321374946… = √221/5`, the supremum of the Perron values.

### 3.5 The Lagrange spectrum lies in the Markov spectrum

Prove `lagrangeSpectrum_subset_markovSpectrum` (Gyoda, Theorem 3.2.5 with Corollary 4.3.4; Zhang,
Theorem 43 and Corollary 47).

*Needs:* 2.4, 2.7, 3.4.

Route. (Gyoda, Section 3.2.) For irrational `α` with bounded partial quotients, take an
accumulation point `r` of the Perron values realising `L(α)` and a pair `(θ, η)` of limits of the
forward and backward parts along a subsequence; `θ` and `η` are irrational with partial quotients
bounded by those of `α` (Proposition 3.2.3). Every shift of the resulting bi-infinite sequence `b`
gives another accumulation point (Theorem 3.2.4), so `S(b) = r = L(α)`; then 3.4.

**Checks.**
- On the periodic examples of 2.8 the Lagrange value and `S(b)` coincide, as they must.

### Examples

`𝓜` contains `√5`, `√8`, `√221/5` from the three forms of 3.1. `𝓜 \ 𝓛` is nonempty (Freiman;
Gyoda, Theorem 1.1.14), so the inclusion 3.5 is strict; that is not a target.

### Dependencies

§1.1, §1.2, §2.4, §2.7; Tau Ceti `TauCeti.BinaryQuadraticForm` and its `SL(2, R)` action; Mathlib
`iInf`, `Real.sqrt`.

## Layer 4: closedness

### 4.1 Both spectra are closed

Prove `isClosed_spectra` (Zhang, Theorems 45 and 46 with Corollary 47).

*Needs:* 1.1, 2.7, 3.4, 4.2.

Route. (Zhang, Section 4.) For `𝓜`, by 3.4 take bi-infinite sequences `b⁽ʲ⁾` with
`S(b⁽ʲ⁾) → y` finite. Every entry is below its Perron value, so all entries lie in
`{1, …, ⌊y⌋ + 1}` for large `j`. Shift each `b⁽ʲ⁾` so that `ℓ₀(b⁽ʲ⁾) > S(b⁽ʲ⁾) − 1/j`, which the
definition of the supremum allows (Zhang, Lemma 44, even replaces `b⁽ʲ⁾` by a sequence with the
same supremum attained at `0`). The sequences now lie in the compact
product `{1, …, ⌊y⌋ + 1}^ℤ`; take a convergent subsequence with limit `c` (Zhang, Lemma 41, builds
this bidirectional accumulation sequence; entries `∞`, which Zhang allows, do not occur because
the entries are bounded). By continuity of `cfValue` (1.1), `ℓₙ(c) = lim ℓₙ(b⁽ʲ⁾) ≤ y` for every `n`
and `ℓ₀(c) = y`, so `S(c) = y` (Zhang, Theorem 45). For `𝓛`, 4.2 exhibits it as a closure.

**Checks.**
- The values `√(9m² − 4)/m` of 5.1 lie in both spectra and tend to `3`; `3` lies in both (5.3), as
  closedness requires.

### 4.2 Quadratic irrationals are dense in the Lagrange spectrum

Prove `lagrangeSpectrum_eq_closure`: `𝓛` is the closure of the set of Lagrange values of quadratic
irrationals (Zhang, Theorem 46, which follows Cusick–Flahive, Chapter 3, Theorem 2: the `limsup`
spectrum is the closure of the values of periodic sequences).

*Needs:* 1.1, 1.3, 2.7, 2.8.

Route. (Zhang, proof of Theorem 46.) By 2.7, `𝓛` is the set of finite values `limsup ℓₙ(b)`. For
such `b` and `ε > 0` Zhang builds a periodic `p` (repeating a long block of `b` between two
returns close to an accumulation pattern) whose value is within `ε`; a periodic `p` has
`limsup ℓₙ(p) = S(p) = L` of the purely periodic irrational with that period (2.8; its partial
quotients are the periodic entries by the digits clause of 1.1), which is quadratic by 1.3.
Conversely, given periodic sequences `p⁽ʲ⁾` whose values tend to `y`, Zhang concatenates longer
and longer blocks of them into one sequence `a` with `limsup ℓₙ(a) = y`. Every quadratic
irrational has an eventually periodic expansion (1.3), so its value is that of a periodic
sequence (2.8), and in particular finite.

**Checks.**
- `√5, √8, √221/5` are values of quadratic irrationals, and `3 ∈ 𝓛` is the limit of the values
  `√(9m² − 4)/m` of quadratic irrationals.

### Examples

`𝓛 ∩ [√5, 3]` is closed and countable. Every element of `𝓛` is a limit of values
`√(tr(F)² ∓ 4)/F₂₁` of 2.8 (Gyoda, Theorem 3.3.5).

### Dependencies

§1.1, §1.3, §2.7, §2.8, §3.4.

## Layer 5: Markov's theorem

### 5.1 Markov numbers and their values

Define `markovNumbers` and `markovNumberValue`. Prove `markovNumberValue_mem`: for every Markov
number `m`, `√(9m² − 4)/m` lies in both spectra (Gyoda, Theorems 8.1.1 and 8.1.2 at
`(k₁, k₂, k₃) = (0, 0, 0)`).

*Needs:* 2.8, 3.4; Tau Ceti `TauCeti.positiveMarkoffTriples`,
`TauCeti.mem_positiveMarkoffTriples_iff_exists_foldr`, `TauCeti.markoffVieta`.

Route. (Gyoda.) Every positive solution of `x² + y² + z² = 3xyz` occurs in the Markov tree
(Gyoda, Theorem 5.1.3), and the Farey-tree labelling (Gyoda, Definition 5.3.6) attaches to each
occurrence a fraction `t` and a number `m_t`; so every Markov number is some `m_t`. For each `t`,
Gyoda's strongly admissible sequence `S(t)` gives the quadratic irrational `[S(t)]` with
`L = √(9m_t² − 4)/m_t` (Theorem 8.1.1, from the trace formula Theorem 3.3.5, the Cohn matrix of
Theorem 7.4.9 with trace `3m_t` and lower-left entry `m_t` by Theorem 7.2.1, and the minimality of
that entry among the cyclic shifts, proved with Theorems 6.2.7 and 6.2.15). The form
`(x − αy)(x − α'y)` gives the same Markov value (Theorem 8.1.2, from Theorem 4.4.2). The positive
Markoff triples are Tau Ceti's `TauCeti.positiveMarkoffTriples`, and the tree is Tau Ceti's
`TauCeti.mem_positiveMarkoffTriples_iff_exists_foldr` (every triple is reached from `(1, 1, 1)` by
Vieta moves `TauCeti.markoffVieta`).

**Checks.**
- `m = 1, 2, 5, 13, 29, 34, 194`: the periods `(1, 1)`, `(2, 2)`, `(2, 2, 1, 1)`,
  `(2, 2, 1⁴)`, `(2⁴, 1, 1)`, `(2, 2, 1⁶)`, `(2, 2, 1, 1, 2, 2, 1⁴)` give suprema of the Perron
  values equal to `√(9m² − 4)/m` to 13 digits; `√(9 − 4) = √5`, `√32/2 = √8`, `√221/5`.
- `m = 0` and `m = 3` are not Markov numbers: `markovNumberValue 0 = 0` is a junk value.

### 5.2 Markov's theorem

Prove `markov_theorem`: `𝓛 ∩ (−∞, 3)` and `𝓜 ∩ (−∞, 3)` both equal the set of
`√(9m² − 4)/m` over Markov numbers `m` (Gyoda, Theorem 8.3.1, stated with `(0, 3)`; both spectra
lie above `√5`).

*Needs:* 2.8, 3.4, 3.5, 5.1.

Route. (Gyoda, Section 8.3.) One inclusion is 5.1. For the other, by 3.5 it suffices to treat `𝓜`,
and by 3.4 a bi-infinite sequence `b` with `S(b) < 3`.
1. `S(b) ≤ 3` forces every `bᵢ ∈ {1, 2}` (Proposition 8.3.2), excludes the blocks `121` and
   `212`, and imposes a comparison at each block `1122` (Proposition 8.3.4).
2. Such `b` is degenerate, constant, or a concatenation of runs of `1`s and of `2`s, each of even
   length (Theorem 8.3.6); the degenerate sequences have `S = 3` (Proposition 8.3.7), so they are
   excluded when `S(b) < 3`.
3. Written in the letters `X = 11`, `Y = 22`, the condition `S ≤ 3` is a lexicographic condition
   on characteristic sequences (Propositions 8.3.8, 8.3.9, 8.3.11), preserved by the substitutions
   `λ`, `ρ` and their inverses (Lemma 8.3.12), which act on mechanical words (Lemma 8.3.13).
4. An infinite descent without reaching a constant word forces `S = 3` (Lemma 8.3.14); hence
   `S(b) < 3` makes `b` a shift of a mechanical word of rational slope, which is periodic with
   period `S(t)` (Proposition 8.3.15 and Proposition 8.2.8).
5. By 2.8 and Gyoda, Theorem 8.1.1, `S(b) = √(9m_t² − 4)/m_t`.

**Checks.**
- The degenerate sequence `(…, 1, 1, 2, 2, 1, 1, …)` with a single block `22` has `S = 3`
  (Gyoda, Proposition 8.3.7), so `3 ∈ 𝓜` and the strict inequality in the statement is needed.
- `(…, 2, 1, 2, …)`, the period `(1, 2)`, has `S = [2; 1, 2, 1, …] + [0; 1, 2, …] = √12 > 3`.

### 5.3 The bottom of the spectra

Prove `spectra_below_three`: `√5` is the least element of `𝓛` and of `𝓜`; for every `t < 3` the
parts of `𝓛` and `𝓜` in `(−∞, t]` are finite; `3 ∈ 𝓛`, `3 ∈ 𝓜`, and `3` is a limit of elements of
`𝓛` below `3`.

*Needs:* 3.5, 4.1, 5.2; Tau Ceti `TauCeti.markoffVieta`,
`TauCeti.markoffVieta_mem_positiveMarkoffTriples_iff`.

Route. (Proved here, from 5.2.) `m ↦ √(9 − 4/m²)` is increasing with value `√5` at `m = 1` and
limit `3`, and only finitely many `m` satisfy `√(9 − 4/m²) ≤ t < 3`; with 5.2 this gives the least
element, as every element `≥ 3` exceeds `√5`, and finiteness. Markov numbers are unbounded: if
`x ∈ TauCeti.positiveMarkoffTriples` has coordinates `x₀ ≤ x₁ ≤ x₂`, the Vieta move at the
smallest coordinate gives `3x₁x₂ − x₀ > x₂` (Tau Ceti's `TauCeti.markoffVieta`,
`TauCeti.markoffVieta_mem_positiveMarkoffTriples_iff`); so the values approach `3` from below and
`3 ∈ 𝓛` by 4.1; then `3 ∈ 𝓜` by 3.5.

**Checks.**
- The values for `m = 1, 2, 5, 13, 29` are `2.2360…`, `2.8284…`, `2.9732…`, `2.9960…`,
  `2.9992…`; at most `t = 2.99` only the first three lie.

### 5.4 Lagrange values below `3`

Prove `exists_quadratic_of_lagrangeValue_lt_three`: an irrational `ξ` with `L(ξ) < 3` is a root of
a quadratic polynomial with integer coefficients (Gyoda, Theorem 8.3.16: `ξ` is equivalent to
`[S(t)]`).

*Needs:* 1.3, 2.4, 5.2.

Route. (Gyoda, proof of Theorem 8.3.16.) `L(ξ) < 3` and `λ_{n+1} > a_{n+2}` (2.4) put all late
partial quotients in `{1, 2}`; the classification of 5.2, steps 2–4, applied to the limits of
shifted tails, makes the expansion eventually periodic; 1.3 gives a quadratic irrational.

**Checks.**
- `L(√3) = √12 > 3`: `√3` is quadratic, so the converse fails.
- The bound `3` cannot be raised to `√12`: by 5.3, `3 ∈ 𝓛`, and below `3` the theorem says more,
  namely that the value is one of the `√(9m² − 4)/m`.

### Examples

`𝓛 ∩ (−∞, 3) = {√5, √8, √221/5, √1517/13, √7565/29, …}`. The golden ratio and `√2` give the first
two values.

### Dependencies

§1.3, §2.4, §2.8, §3.4, §3.5, §4.1; Tau Ceti `TauCeti.positiveMarkoffTriples`,
`TauCeti.markoffVieta`, `TauCeti.mem_positiveMarkoffTriples_iff_exists_foldr`,
`TauCeti.markoffVieta_mem_positiveMarkoffTriples_iff`.

## Scope and ownership

**Owned here.** Values of infinite continued fractions `cfValue` and Lagrange's theorem on
periodic expansions (Layer 1); the Lagrange value and spectrum, the approximation reading,
Perron's identity and formula, finiteness, invariance and the periodic case (Layer 2); bi-infinite
Perron values, `S(b)` and the `limsup` value (2.7); the Markov value and spectrum of real binary
quadratic forms, admissibility, invariance, the bi-infinite formula and `𝓛 ⊆ 𝓜` (Layer 3);
closedness (Layer 4); Markov numbers as the coordinates of the positive Markoff triples, Markov's
theorem and the bottom of the spectra (Layer 5).

**Used from Tau Ceti and other roadmaps.** The partial quotients and the convergent data
(`Real.partQuot`, `Real.convNum`, `Real.convDen`, `Real.convErr`), the sharpness of Hurwitz's
constant at the golden ratio (`TauCeti.finite_setOf_abs_goldenRatio_sub_lt_of_sqrt_five_lt`) and the
expansion of `φ` (`TauCeti.partDens_of_goldenRatio`), used in Checks of 2.2 and 1.2, are Tau Ceti's.
ProbabilisticAndMetricNumberTheory 4.10 owns the equivalence between bounded partial quotients and
badly approximable numbers; 2.5 is stated through `TauCeti.BadlyApproximable` only and does not
restate it. ClassicalArithmeticCompletion owns the Markoff surface, the positive Markoff triples,
the Vieta moves and the Markoff tree (its 4.3, 4.22, 4.23, 4.92, 4.100, 4.101), which pinned Tau
Ceti provides; Layer 5 uses the pinned names. Binary quadratic forms are Tau Ceti's
`TauCeti.BinaryQuadraticForm`, as in GeometryOfNumbersAndQuadraticArithmetic.

**Left out.** Hall's lemma `F(4) + F(4) = [√2 − 1, 4(√2 − 1)]` and Hall's ray `[6, ∞) ⊆ 𝓛`:
both are proved in Lean in K-Yamada-2002/hall-ray (see Prior work), for the Lagrange spectrum in
its bi-infinite presentation, which 2.7 identifies with `𝓛`. Freiman's constant and the exact start
of Hall's ray; Moreira's continuity of the Hausdorff dimension of the spectra; the uniqueness
conjecture of Frobenius for Markov numbers; the generalized Markov numbers and spectra of Gyoda's
Chapters 5–8 beyond `(0, 0, 0)`; the Lagrange spectra of other lattices and groups. No consumer is
named.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/ContinuedFractions/Basic.lean`: `GenContFract`, `GenContFract.Pair`,
  `GenContFract.convs`.
- `Mathlib/Algebra/ContinuedFractions/Determinant.lean`: `GenContFract.determinant`.
- `Mathlib/Algebra/ContinuedFractions/Computation/ApproximationCorollaries.lean`:
  `GenContFract.of_convergence` (the convergents of `GenContFract.of v` tend to `v`).
- `Mathlib/Algebra/ContinuedFractions/Computation/Approximations.lean`:
  `GenContFract.exists_int_eq_of_partDen`.
- `Mathlib/NumberTheory/DiophantineApproximation/Basic.lean`: `Real.convergent`,
  `Real.exists_rat_eq_convergent` (Legendre: `|ξ − q| < 1/(2 den(q)²)` makes `q` a convergent).
- `Mathlib/NumberTheory/DiophantineApproximation/Hurwitz.lean`:
  `Real.infinite_rat_abs_sub_lt_one_div_sqrt_five_mul_den_sq_of_irrational` (in a Check of 2.2).
- `Mathlib/LinearAlgebra/Matrix/SpecialLinearGroup.lean`: `Matrix.SpecialLinearGroup.map`.

### From Tau Ceti

- `TauCeti/NumberTheory/DiophantineApproximation/BadlyApproximable.lean`:
  `TauCeti.BadlyApproximable` (irrational with `q|qξ − round(qξ)| ≥ c > 0` for `q ≥ 1`),
  `TauCeti.badlyApproximable_iff`, `TauCeti.badlyApproximable_sqrt_two`.
- `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Basic.lean`:
  `Irrational.not_of_terminatedAt`, `Real.den_convergent`, `Real.num_convergent`,
  `Real.monotone_den_convergent`, `Real.tendsto_den_convergent`.
- `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/Convergents.lean`:
  `Real.partQuot` (`⌊((GenContFract.of ξ).partDens.get? k).getD 0⌋₊`), `Real.one_le_partQuot`
  (`1 ≤ ξ.partQuot k` when `GenContFract.of ξ` has not terminated at `k`), `Real.convNum`,
  `Real.convDen` (`(ξ.convergent n).num` and `(ξ.convergent n).den`), `Real.convErr`
  (`ξ.convDen n * ξ − ξ.convNum n`).
- `TauCeti/NumberTheory/DiophantineApproximation/ContinuedFractions/GoldenRatio.lean`:
  `TauCeti.partDens_of_goldenRatio` (every partial denominator of `GenContFract.of φ` is `1`).
- `TauCeti/NumberTheory/DiophantineApproximation/Hurwitz.lean`:
  `TauCeti.finite_setOf_abs_goldenRatio_sub_lt_of_sqrt_five_lt` (for `c > √5` only finitely many
  rationals `r` satisfy `|φ − r| < 1/(c den(r)²)`).
- `TauCeti/NumberTheory/BinaryQuadraticForm/Basic.lean`: `TauCeti.BinaryQuadraticForm`,
  `TauCeti.BinaryQuadraticForm.eval`, `TauCeti.BinaryQuadraticForm.discrim`, the
  `MulAction SL(2, R) (TauCeti.BinaryQuadraticForm R)` instance, `TauCeti.BinaryQuadraticForm.eval_smul`,
  `TauCeti.BinaryQuadraticForm.discrim_smul`, `TauCeti.BinaryQuadraticForm.T_smul`.
- `TauCeti/NumberTheory/Markoff/Basic.lean`: `TauCeti.positiveMarkoffTriples`
  (`{x | x ∈ markoffSet ℤ ∧ ∀ i, 0 < x i}`), `TauCeti.markoffVieta` (replace `xᵢ` by
  `3xᵢ₊₁xᵢ₊₂ − xᵢ`), `TauCeti.markoffVieta_mem_positiveMarkoffTriples_iff`.
- `TauCeti/NumberTheory/Markoff/Descent.lean`:
  `TauCeti.mem_positiveMarkoffTriples_iff_exists_foldr` (every positive triple is
  `l.foldr markoffVieta 1`).

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheory

- 4.10: `bounded_partial_denominators_iff_badlyApproximable` (for irrational `0 < x < 1`), cited in
  a Check of 2.5.

## Prior work

No Lean development found proves Markov's theorem on the spectra, the bi-infinite formula for the
Markov value, `𝓛 ⊆ 𝓜` or closedness. These outside developments prove statements that are
stated here in another shape; none is a dependency of Tau Ceti, so the results the routes need are
stated here.

- facebookresearch/atlas-lean (commit `9b10bd3211582fce6968f2bf4ee04567c77764b4`),
  `MathlibExt/NumberTheory/NLagrangeSpectrum.lean`:
  `MetaMathlibExt.convergent_quality_and_lagrange_limsup` proves Perron's identity and formula (our
  2.3 and 2.4) for the Lagrange approximability defined as an extended-real `limsup` over rationals
  tending to `ξ`; `MetaMathlibExt.nLagrangeApproximability`, `MetaMathlibExt.nMarkoffApproximability`
  and, in `NLagrangeSpectrumDivisibility.lean`, `MetaMathlibExt.nLagrangeSpectrum` and
  `MetaMathlibExt.nMarkoffSpectrum` define the (scaled) spectra.
- google-deepmind/formal-papers, PaperLib (commit `91adefe6461210c45db016e24d90cbff62062886`),
  `PaperLib/NumberTheory/DiophantineApproximation/BadlyApproximable.lean`: `TauCeti.markovConstant`
  (`liminf (m + 1)‖(m + 1)ξ‖`, the reciprocal of our `L`), `TauCeti.markovConstant_le_one_div_sqrt_five`,
  `TauCeti.markovConstant_goldenRatio`, `TauCeti.badlyApproximable_iff_markovConstant_pos` (the
  reciprocal form of 2.5) and `TauCeti.badlyApproximable_iff_hasBoundedPartialQuotients`;
  `PaperLib/Algebra/ContinuedFractions/QuadraticPeriodic.lean`:
  `Real.IsQuadraticIrrational.exists_eventuallyPeriodic_cfDigit` (Lagrange's direction of 1.3).
- WolframInstitute/Rule30PrizeKit (commit `7523eff8b196afe2895f45ec5182b4565d6db7f0`),
  `equivalents/Rule30Equivalents/Lagrange.lean`: `Rule30Equivalents.Lagrange.digit_periodic_iff`
  (both directions of 1.3, for its own digit function) and a continued-fraction value built from
  continuants, with `Rule30Equivalents.Lagrange.tendsto_conv`, `Rule30Equivalents.Lagrange.cfValue_eq`
  and `Rule30Equivalents.Lagrange.irrational_cfValue` (parts of 1.1).
- K-Yamada-2002/hall-ray (commit `a584e5620124d23c709e3bbdc66db8b8b0586310`):
  `HallRay.Cantor.hall_C4` (Hall's lemma) in `HallRay/Cantor/Hall.lean` and `HallRay.hall_ray`
  (`Set.Ici (6 : ℝ) ⊆ spectrum`, the Lagrange spectrum defined through bi-infinite sequences) in
  `HallRay/Theorems/HallRay.lean`, without `sorry`; these are why Hall's ray is left out.
- K-Yamada-2002/verify-freiman-constant (commit `0ae85a748fc6a95d4352d943bac4145953e15acb`):
  `Berstein.markovSpectrum` (the Markov spectrum through bi-infinite sequences, as in 3.4) and
  `Freiman.ray_subset_markov_of_check` (`[c_F, ∞) ⊆ 𝓜`, conditional on its certificate checker
  accepting).

## References

- Yasuaki Gyoda, *An Introduction to the Lagrange and Markov Spectra through the Lens of
  Generalized Markov Numbers*, arXiv:2609.28097v1, 2026, https://arxiv.org/abs/2609.28097v1:
  Chapter 2 (Theorems 2.3.2–2.3.4, Lemma 2.3.5, Proposition 2.4.5, Theorem 2.4.6, Theorems 2.5.3
  and 2.5.4); Chapter 3 (Definition 3.1.1, Proposition 3.1.2, Theorem 3.1.3, Lemmas 3.1.4 and
  3.1.7, Corollary 3.1.6, Propositions 3.2.1–3.2.3, Theorems 3.2.4 and 3.2.5, Proposition 3.3.1,
  Theorems 3.3.3 and 3.3.5, Corollary 3.3.4, Example 3.3.7); Chapter 4 (Definition 4.1.1,
  Propositions 4.1.2 and 4.1.3, Corollary 4.1.4, Theorems 4.2.1, 4.2.5 and 4.4.2, Corollary 4.3.1,
  Theorem 4.3.3, Corollary 4.3.4, Lemma 4.3.5, Propositions 4.3.6, 4.3.9, 4.3.10, Corollary
  4.3.8); Definition 5.1.1, Theorem 5.1.3 and Definition 5.3.6; Theorems 6.2.7 and 6.2.15;
  Theorems 7.2.1 and 7.4.9; Theorems 8.1.1 and 8.1.2; Section 8.3 (Theorem 8.3.1, Propositions
  8.3.2–8.3.15, Theorem 8.3.16); Proposition 8.2.8.
- Ruichong Zhang, *On General 2-dimensional Lattice Spectra: Closedness, Hall's Ray, and
  Examples*, arXiv:2407.08753v1, 2024, https://arxiv.org/abs/2407.08753v1: Section 4 (Definition 13,
  Definition 14, Lemmas 41 and 44, Theorems 43, 45, 46, Corollary 47).
- Carlos Matheus, *The Lagrange and Markov spectra from the dynamical point of view*,
  arXiv:1703.01748v1, 2017, https://arxiv.org/abs/1703.01748v1: Definitions 4, 6, 8, Proposition 21
  with (1.4)–(1.5).
