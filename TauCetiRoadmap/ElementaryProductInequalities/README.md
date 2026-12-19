# Roadmap: elementary product inequalities

**Summary.** Finite products `∏ (1 + aᵢ)` and `∏ (1 − aᵢ)` are compared with sums by a small
family of inequalities that go back to Weierstrass. Mathlib states the expansion identities of
these products and the bound `∏ (1 + aᵢ) ≤ exp (∑ aᵢ)` for `aᵢ ≥ 0`, but not the inequalities
themselves. This roadmap asks for them once, in the generality in which they are true, so that
most of the re-proofs found in independent Lean projects become instances of one statement.

The polynomial inequalities are stated over ordered commutative rings or linearly ordered fields.
The exponential bound and the infinite products are over `ℝ`. Products and sums run over a finite
set `s` of indices; hypotheses are asked only on `s`. The headlines are:

- **Weierstrass inequality for factors of one sign.** If every `xᵢ ≥ −1` and any two of the `xᵢ`
  have a nonnegative product, then `1 + ∑ xᵢ ≤ ∏ (1 + xᵢ)`. For `aᵢ ∈ [0, 1]` this gives
  `1 − ∑ aᵢ ≤ ∏ (1 − aᵢ)`.
- **Reciprocal Weierstrass bounds.** For `aᵢ ∈ [0, 1]`, `∏ (1 − aᵢ) ≤ 1/(1 + ∑ aᵢ)`; for
  `aᵢ ≥ 0` with `∑ aᵢ < 1`, `∏ (1 + aᵢ) ≤ 1/(1 − ∑ aᵢ)`.
- **Bonferroni inequalities for a product.** For `bᵢ ∈ [0, 1]`, the truncations of the expansion
  of `∏ (1 − bᵢ)` into elementary symmetric sums are alternately upper and lower bounds.
- **AM–GM in product form** over any linearly ordered field: for `zᵢ ≥ 0`,
  `∏ zᵢ ≤ (∑ zᵢ / n)ⁿ` with `n` the number of indices.
- **Exponential lower bound.** `exp (−∑ aᵢ − ∑ aᵢ²) ≤ ∏ (1 − aᵢ)` for `aᵢ ∈ [0, 1/2]`. The
  upper bound `∏ (1 − aᵢ) ≤ exp (−∑ aᵢ)` for `aᵢ ≤ 1` is two lines from Mathlib and is listed
  under "Already available".
- **Infinite products.** For `aᵢ ≥ 0`, `∏' (1 + aᵢ)` converges exactly when `∑ aᵢ` does. For
  `aᵢ ∈ [0, 1]`, `∏' (1 − aᵢ)` is positive exactly when `∑ aᵢ` converges and no `aᵢ` equals `1`.
  For summable `a` the Weierstrass bounds and the exponential bound pass to `∏'`.

Layer 1 holds the finite inequalities over ordered rings and fields. Layer 2 holds the
exponential lower bound over `ℝ`. Layer 3 passes to unconditional infinite products in `ℝ`, from
Layer 1, the exponential upper bound and Mathlib's convergence results for `∏' (1 ± aᵢ)`. The
roadmap builds on pinned Mathlib and pinned Tau Ceti only. A list of the product facts that the
pinned libraries already contain, under the names a reader would not guess, is the section
"Already available".

## Conventions

- `s : Finset ι` is a finite set of indices, possibly empty; empty sums are `0`, empty products are
  `1`. `#s` is the number of elements of `s`, cast to the ring where it is divided by.
- "Ordered commutative ring" means `[CommRing R] [PartialOrder R] [IsOrderedRing R]`; "linearly
  ordered field" means `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`.
- `x⁻¹` is Mathlib's inverse, with `0⁻¹ = 0`; every statement with an inverse carries a hypothesis
  that makes its argument positive.
- `∏' i, f i` and `∑' i, f i` are Mathlib's unconditional product and sum over the filter of finite
  subsets of `ι`. They take the junk values `1` and `0` when the product or sum does not converge;
  Layer 3 states each result so that these junk values make no statement true by accident.
- The names are those of `Suggested.lean`, in the namespace
  `TauCetiRoadmap.ElementaryProductInequalities`. Placed in Tau Ceti, the Layer 1 statements
  belong in namespace `Finset` and those of Layers 2 and 3 in namespace `Real`.

## Layer 1: finite products in ordered rings and fields

### 1.1 Weierstrass inequality for factors of one sign

`one_add_sum_le_prod_one_add_of_mul_nonneg`. Let `R` be an ordered commutative ring and
`x : ι → R`. If `−1 ≤ xᵢ` for every `i ∈ s` and `0 ≤ xᵢ xⱼ` for all `i ≠ j` in `s`, then

`1 + ∑_{i ∈ s} xᵢ ≤ ∏_{i ∈ s} (1 + xᵢ)`.

In a linearly ordered ring the second hypothesis says that the `xᵢ`, `i ∈ s`, are all
nonnegative or all nonpositive. With all `xᵢ` equal to one `x ≥ −1` this is Bernoulli's
inequality `1 + n x ≤ (1 + x)ⁿ`, which Mathlib states for `x ≥ −2` (see "Already available").
Over a linearly ordered ring the bound `−1 ≤ xᵢ` can likewise be relaxed to `−2 ≤ xᵢ`: if some
`xₖ < −1`, every `xᵢ` is `≤ 0`; two such indices make `1 + ∑ xᵢ < −1`, while the factors lie in
`[−1, 1]` and so the product is at least `−1`; with one such index `k` the other factors lie in
`[0, 1]`, so the product is at least `1 + xₖ ≥ 1 + ∑ xᵢ`. This extension is not a target: it
needs a linear order and a case analysis, and 1.1 is stated over partially ordered rings.

**Checks.**
- `x = (−1/2, 1/2)` satisfies `−1 ≤ xᵢ` but `x₁x₂ = −1/4 < 0`, and the inequality fails:
  `1 + 0 = 1 > 3/4 = (1/2)(3/2)`.
- `x = (−4, −4, −4)` has nonnegative pairwise products but `xᵢ < −1`, and the inequality fails:
  `1 − 12 = −11 > −27 = (−3)³`.
- `x = (−1, −1)`: `1 − 2 = −1 ≤ 0 = 0 · 0`.

*Needs:* Mathlib `Finset.induction_on`, `Finset.prod_insert`, `Finset.sum_insert`,
`Finset.mul_sum`, `Finset.sum_nonneg`, `mul_le_mul_of_nonneg_left`.

(Proved here.) Induction on `s`. For `s = ∅` both sides are `1`. Let `j ∉ t` and assume the
statement for `t`, whose hypotheses are those for `insert j t` restricted to `t`. Put
`P = ∏_{i ∈ t} (1 + xᵢ)` and `S = ∑_{i ∈ t} xᵢ`, so `1 + S ≤ P`. Since `1 + xⱼ ≥ 0`,
`(1 + xⱼ) P ≥ (1 + xⱼ)(1 + S) = 1 + S + xⱼ + ∑_{i ∈ t} xⱼ xᵢ`. Each `xⱼ xᵢ` with `i ∈ t` has
`i ≠ j`, so it is nonnegative, and the right side is at least `1 + (xⱼ + S)`, which is
`1 + ∑_{i ∈ insert j t} xᵢ`.

The nonnegative case is stated in at least 23 independent projects as `one_add_sum_le_prod` or
`one_add_sum_le_prod_one_add`, over `ℝ` and `ℚ`, and also over the semirings `ℕ` and `ℝ≥0∞`,
which 1.1 (it needs a ring) does not cover; the one-sign form appears in RhoCore-Ai/formal-math
(see "Prior formalization").

### 1.2 Weierstrass product inequality

`one_sub_sum_le_prod_one_sub`. Let `R` be an ordered commutative ring and `a : ι → R` with
`0 ≤ aᵢ ≤ 1` for `i ∈ s`. Then

`1 − ∑_{i ∈ s} aᵢ ≤ ∏_{i ∈ s} (1 − aᵢ)`,

equivalently `1 − ∏_{i ∈ s} (1 − aᵢ) ≤ ∑_{i ∈ s} aᵢ` (the union bound for independent events).
It is the instance `xᵢ = −aᵢ` of 1.1, stated on its own because it is the form in use.

**Checks.**
- `a = (1/2, 1/2, 1/2)`: `1 − 3/2 = −1/2 ≤ 1/8`.
- `a = (4, 4, 4)` violates `aᵢ ≤ 1` and the inequality fails: `1 − 12 = −11 > −27`.

*Needs:* 1.1; Mathlib `Finset.sum_neg_distrib`, `mul_nonneg`.

(Proved here.) Apply 1.1 to `xᵢ = −aᵢ`: `−1 ≤ −aᵢ` because `aᵢ ≤ 1`, and
`(−aᵢ)(−aⱼ) = aᵢ aⱼ ≥ 0`. Then `1 + ∑ (−aᵢ) = 1 − ∑ aᵢ` and `1 + (−aᵢ) = 1 − aᵢ`. This is
Bromwich, Art. 38, inequality (2), there for `0 < aᵢ < 1`. It is also the case `m = 1` of 1.5.

Stated in at least 38 independent projects as `one_sub_sum_le_prod_one_sub` or
`one_sub_sum_le_prod`, and in at least 18 as the union-bound form `one_sub_prod_le_sum`, mostly
over `ℝ`.

### 1.3 Weierstrass upper bound for a product of factors in [0, 1]

`prod_one_sub_le_inv_one_add_sum`. Let `K` be a linearly ordered field and `0 ≤ aᵢ ≤ 1` for
`i ∈ s`. Then

`∏_{i ∈ s} (1 − aᵢ) ≤ (1 + ∑_{i ∈ s} aᵢ)⁻¹`.

**Checks.**
- `a = (1/2, 1/2)`: `1/4 ≤ 1/2`.
- `a = (2, 2)` violates `aᵢ ≤ 1` and the inequality fails: `(−1)(−1) = 1 > 1/5`.

*Needs:* 1.1; Mathlib `Finset.prod_mul_distrib`, `Finset.prod_le_one₀`, `Finset.prod_nonneg`,
`mul_le_mul_of_nonneg_left`, `le_div_iff₀`, `one_div`.

(Proved here; Bromwich, Art. 38, inequality (4).) Put `P = ∏ (1 − aᵢ) ≥ 0` and
`Q = ∏ (1 + aᵢ)`. By 1.1 with `xᵢ = aᵢ`, `Q ≥ 1 + ∑ aᵢ ≥ 1 > 0`. Also
`P Q = ∏ (1 − aᵢ²) ≤ 1`, each factor lying in `[0, 1]`. Hence
`P (1 + ∑ aᵢ) ≤ P Q ≤ 1`, and dividing by `1 + ∑ aᵢ > 0` gives the claim.

### 1.4 Weierstrass upper bound for a product of factors at least 1

`prod_one_add_le_inv_one_sub_sum`. Let `K` be a linearly ordered field, `aᵢ ≥ 0` for `i ∈ s`
and `∑_{i ∈ s} aᵢ < 1`. Then

`∏_{i ∈ s} (1 + aᵢ) ≤ (1 − ∑_{i ∈ s} aᵢ)⁻¹`.

**Checks.**
- `a = (1/4, 1/4)`: `25/16 ≤ 2`.
- `a = (1)` has `∑ aᵢ = 1`; the right side is `0⁻¹ = 0` and the inequality fails: `2 > 0`.

*Needs:* 1.2; Mathlib `Finset.single_le_sum`, `Finset.prod_mul_distrib`,
`Finset.prod_le_one₀`, `Finset.prod_nonneg`.

(Proved here; Bromwich, Art. 38, inequality (3).) Each `aᵢ ≤ ∑ aⱼ < 1` because the terms are
nonnegative, so `aᵢ ∈ [0, 1]`. By 1.2, `P = ∏ (1 − aᵢ) ≥ 1 − ∑ aᵢ > 0`. With `Q = ∏ (1 + aᵢ)`,
`P Q = ∏ (1 − aᵢ²) ≤ 1`, so `Q (1 − ∑ aᵢ) ≤ Q P ≤ 1` (using `Q ≥ 0`), and dividing by
`1 − ∑ aᵢ > 0` gives the claim.

### 1.5 Bonferroni inequalities for a product

`neg_one_pow_mul_prod_one_sub_sub_le`. Let `R` be an ordered commutative ring and
`0 ≤ bᵢ ≤ 1` for `i ∈ s`. For `m : ℕ` put

`Tₘ = ∑_{t ⊆ s, #t ≤ m} (−1)^{#t} ∏_{i ∈ t} bᵢ`,

the truncation at degree `m` of the expansion `∏ (1 − bᵢ) = ∑_{t ⊆ s} (−1)^{#t} ∏_{i ∈ t} bᵢ`.
Then for every `m`

`0 ≤ (−1)^{m+1} (∏_{i ∈ s} (1 − bᵢ) − Tₘ)`.

So `Tₘ` is an upper bound for the product when `m` is even and a lower bound when `m` is odd. For
`m = 0` this is `∏ (1 − bᵢ) ≤ 1`, for `m = 1` it is 1.2, for `m = 2` it is
`∏ (1 − bᵢ) ≤ 1 − ∑ bᵢ + ∑_{i < j} bᵢ bⱼ`, and for `m ≥ #s` both sides vanish.

**Checks.**
- `b = (1/2, 1/2)`: the product is `1/4`; `T₀ = 1`, `T₁ = 0`, `T₂ = 1/4`, and the three
  quantities `(−1)^{m+1}(1/4 − Tₘ)` are `3/4`, `1/4`, `0`.
- `b = (3, 3)` violates `bᵢ ≤ 1`: the product is `(−2)(−2) = 4` and for `m = 0` the quantity is
  `−(4 − 1) = −3 < 0`.
- `b = (−1/2)` violates `bᵢ ≥ 0`: the product is `3/2` and for `m = 0` the quantity is
  `−(3/2 − 1) = −1/2 < 0`.

*Needs:* Mathlib `Finset.induction_on`, `Finset.sum_powerset_insert`, `Finset.sum_filter`,
`Finset.card_insert_of_notMem`, `Finset.prod_insert`, `Finset.prod_nonneg`.

(Proved here.) Write `P(s) = ∏_{i ∈ s} (1 − bᵢ)`, `Tₘ(s)` as above, and
`Eₘ(s) = (−1)^{m+1} (P(s) − Tₘ(s))`. Prove `0 ≤ Eₘ(s)` for all `m` at once, by induction on `s`.
For `s = ∅`, `P = 1` and the only subset is `∅`, so `Tₘ = 1` and `Eₘ = 0`. Let `j ∉ t`. A subset
of `insert j t` either lies in `t` or is `insert j u` with `u ⊆ t`, `#(insert j u) = #u + 1` and
`∏_{insert j u} b = bⱼ ∏_u b`. Hence `T₀(insert j t) = T₀(t) = 1` and, for `m ≥ 1`,
`Tₘ(insert j t) = Tₘ(t) − bⱼ Tₘ₋₁(t)`. With `P(insert j t) = (1 − bⱼ) P(t)`:
- for `m = 0`, `E₀(insert j t) = −((1 − bⱼ) P(t) − 1) = E₀(t) + bⱼ P(t)`, which is `≥ 0` since
  `bⱼ ≥ 0` and `P(t) ≥ 0` (factors `1 − bᵢ ≥ 0`);
- for `m ≥ 1`, `P(insert j t) − Tₘ(insert j t) = (P(t) − Tₘ(t)) − bⱼ (P(t) − Tₘ₋₁(t))`, so
  `Eₘ(insert j t) = Eₘ(t) + bⱼ Eₘ₋₁(t)`, which is `≥ 0` by the induction hypothesis for `m`
  and `m − 1`.

Weakenings of the case `m = 2`, and an absolute-value form of the truncation bounds, are proved
in several separate Lean projects (see "Prior formalization"); the counting analogue with all
`bᵢ = 1`, which bounds sums over subsets, is a different statement and is not restated here.

### 1.6 The AM–GM inequality in product form

`prod_le_sum_div_card_pow`. Let `K` be a linearly ordered field and `zᵢ ≥ 0` for `i ∈ s`. Then

`∏_{i ∈ s} zᵢ ≤ ((∑_{i ∈ s} zᵢ) / #s)^{#s}`.

For `s = ∅` both sides are `1` (the right side is `(0/0)⁰`). Mathlib's AM–GM is stated over `ℝ`
with real powers; this is the polynomial form, over every linearly ordered field (`ℚ` included).

**Checks.**
- `z = (1, 4)`: `4 ≤ (5/2)² = 25/4`; `z = (2, 2, 2)`: equality `8 = 8`.
- `z = (−1, −1, 1)` violates `zᵢ ≥ 0` and the inequality fails: `1 > (−1/3)³ = −1/27`.

*Needs:* Mathlib `one_add_mul_le_pow` (Bernoulli), `Finset.induction_on`, `Finset.prod_insert`,
`Finset.sum_insert`, `Finset.card_insert_of_notMem`, `Finset.prod_nonneg`, `pow_le_pow_left₀`.

(Proved here; the Bernoulli-inequality proof of AM–GM.) Induction on `s`. The empty case is
`1 ≤ 1`. Let `j ∉ t`, `n = #t`, `S = ∑_{i ∈ t} zᵢ` and assume `∏_{i ∈ t} zᵢ ≤ (S/n)ⁿ`. The
claim for `insert j t` is `zⱼ ∏_{i ∈ t} zᵢ ≤ Bⁿ⁺¹` with `B = (S + zⱼ)/(n + 1) ≥ 0`.
- If `n = 0`: `t = ∅` and both sides are `zⱼ`.
- If `n ≥ 1` and `A = S/n = 0`: the hypothesis gives `∏_{i ∈ t} zᵢ ≤ 0`, so the left side is
  `≤ 0 ≤ Bⁿ⁺¹`.
- If `A > 0`: Bernoulli's inequality with `x = B/A − 1 ≥ −1` gives
  `(B/A)ⁿ⁺¹ ≥ 1 + (n + 1)(B/A − 1) = ((n + 1)B − nA)/A = zⱼ/A`, so
  `Bⁿ⁺¹ ≥ zⱼ Aⁿ ≥ zⱼ ∏_{i ∈ t} zᵢ`.

Stated over `ℝ` in at least 16 independent projects as `prod_le_mean_pow`, several times with
a nonemptiness hypothesis that the statement here does not need.

### Examples

- With `aᵢ = 1/n` for `n ≥ 1` indices, 1.2 and 1.3 give `0 ≤ (1 − 1/n)ⁿ ≤ 1/2`, and 1.1 gives
  `2 ≤ (1 + 1/n)ⁿ`; 1.4 does not apply since `∑ aᵢ = 1`.
- With `n = 2` and `b = (1/2, 1/2)`, the three Bonferroni truncations `T₀, T₁, T₂ = 1, 0, 1/4`
  bracket the product `1/4` as in the Checks of 1.5.

### Dependencies

1.2 uses 1.1; 1.3 uses 1.1; 1.4 uses 1.2. 1.5 and 1.6 rest on Mathlib only.

## Layer 2: an exponential lower bound for real products

The matching upper bound `∏ (1 − aᵢ) ≤ exp (−∑ aᵢ)` for `aᵢ ≤ 1` is two lines from Mathlib and is
not a target; its derivation is under "Already available".

### 2.1 Product of factors 1 − aᵢ above the exponential

`exp_neg_sum_sub_sum_sq_le_prod_one_sub`. For `a : ι → ℝ` with `0 ≤ aᵢ ≤ 1/2` for `i ∈ s`,

`exp (−∑_{i ∈ s} aᵢ − ∑_{i ∈ s} aᵢ²) ≤ ∏_{i ∈ s} (1 − aᵢ)`.

**Checks.**
- `a = (1/2)`: `e^{−3/4} ≈ 0.4724 ≤ 0.5`.
- `a = (9/10)` violates `aᵢ ≤ 1/2` and the inequality fails: `e^{−1.71} ≈ 0.181 > 0.1`.

*Needs:* Tau Ceti `Real.neg_log_one_sub_sub_le`; Mathlib `Real.exp_log`, `Real.exp_le_exp`,
`Real.exp_sum`, `Finset.prod_le_prod₀`, `Finset.sum_sub_distrib`.

(Proved here.) Let `x = aᵢ ∈ [0, 1/2]`. Tau Ceti's `Real.neg_log_one_sub_sub_le` gives
`−log (1 − x) − x ≤ x² / (2(1 − x))`, and `2(1 − x) ≥ 1`, so `log (1 − x) ≥ −x − x²`. As
`1 − x > 0`, `exp (−x − x²) ≤ exp (log (1 − x)) = 1 − x`. Multiplying over `s` (all factors
positive), `exp (∑ (−aᵢ − aᵢ²)) ≤ ∏ (1 − aᵢ)`, and `∑ (−aᵢ − aᵢ²) = −∑ aᵢ − ∑ aᵢ²`.

### Examples

- For `aᵢ = 1/n` on `n ≥ 2` indices, 2.1 and the upper bound of "Already available" give
  `e^{−1−1/n} ≤ (1 − 1/n)ⁿ ≤ e^{−1}`.

### Dependencies

Layer 2 rests on pinned Mathlib and pinned Tau Ceti only.

## Layer 3: infinite products of real factors

### 3.1 Convergence of a product of factors at least 1

`multipliable_one_add_iff_summable`. For `a : ι → ℝ` with `aᵢ ≥ 0` for every `i`,

`∏' (1 + aᵢ)` converges (`Multipliable`) if and only if `a` is summable.

**Checks.**
- `aₙ = 1/(n + 1)²` is summable and the product converges; `aₙ = 1/(n + 1)` is not, and the
  partial products `∏_{i < n} (1 + 1/(i + 1)) = n + 1` are unbounded.
- `a = (−1, 1, 1, 1, …)` on `ℕ` violates `a₀ ≥ 0`: every finite product containing the index `0`
  is `0`, so the product converges (to `0`), but `a` is not summable.

*Needs:* 1.1; Mathlib `Real.multipliable_one_add_of_summable`, `Multipliable.hasProd`,
`le_of_tendsto'`, `summable_of_sum_le`.

(Proved here; Bromwich, Art. 39, for sequences in `(0, 1)`.) If `a` is summable, Mathlib's
`Real.multipliable_one_add_of_summable` applies. Conversely let `∏' (1 + aᵢ)` converge to `p`. For
finite `u ⊇ t`, `∏_{u} (1 + aᵢ) = ∏_t (1 + aᵢ) ∏_{u \ t} (1 + aᵢ) ≥ ∏_t (1 + aᵢ)`, since the
factors are at least `1`; letting `u` grow, `∏_t (1 + aᵢ) ≤ p` for every finite `t`. By 1.1,
`∑_{i ∈ t} aᵢ ≤ ∏_t (1 + aᵢ) − 1 ≤ p − 1`. Nonnegative terms with bounded finite sums are
summable (`summable_of_sum_le`).

### 3.2 Positivity of a product of factors in [0, 1]

`tprod_one_sub_pos_iff`. For `a : ι → ℝ` with `0 ≤ aᵢ ≤ 1` for every `i`,

`0 < ∏' (1 − aᵢ)` if and only if `a` is summable and `aᵢ < 1` for every `i`.

The product always converges here (see the route), so its value is never the junk value `1`.

**Checks.**
- `aₙ = 1/(n + 2)²` gives a positive product (it equals `1/2`, by telescoping
  `∏_{i<n} (1 − 1/(i+2)²) = (n + 2)/(2(n + 1))`); `aₙ = 1/(n + 2)` gives partial products
  `1/(n + 1) → 0`.
- `a = (1, 0, 0, …)` is summable but the product is `0`.
- `a = (2, 2, 0, 0, …)` violates `aᵢ ≤ 1`: the product is `(−1)(−1) = 1 > 0` and `a` is
  summable, but `a₀ < 1` fails.

*Needs:* the exponential upper bound of "Already available"; Mathlib `tendsto_atTop_ciInf`,
`Finset.prod_sdiff`, `Finset.prod_le_one₀`, `Finset.prod_nonneg`, `Summable.abs`,
`tprod_one_add_ne_zero_of_summable`, `summable_of_sum_le`, `Real.log_exp`, `Real.log_le_log`,
`Real.exp_le_exp`.

(Proved here; Bromwich, Art. 39, for sequences in `(0, 1)`.) *Convergence.* For finite
`t ⊆ u`, `∏_u (1 − aᵢ) = ∏_t (1 − aᵢ) ∏_{u \ t} (1 − aᵢ) ≤ ∏_t (1 − aᵢ)`, the second factor
lying in `[0, 1]`. So `t ↦ ∏_t (1 − aᵢ)` is antitone on finite sets and bounded below by `0`, and
it tends to `c = ⨅_t ∏_t (1 − aᵢ)` along finite sets (`tendsto_atTop_ciInf`). Hence
`∏' (1 − aᵢ) = c` and `c ≤ ∏_t (1 − aᵢ)` for every finite `t`.

*If.* For summable `a` with all `aᵢ < 1`, apply Mathlib's `tprod_one_add_ne_zero_of_summable`
in `ℝ` to `fᵢ = −aᵢ`: `∑ |fᵢ| = ∑ aᵢ` converges and `1 + fᵢ = 1 − aᵢ ≠ 0`, so `c ≠ 0`; and
`c ≥ 0` as a limit of nonnegative products. So `c > 0`.

*Only if.* Let `c > 0`. If `aᵢ = 1` then `c ≤ ∏_{\{i\}} (1 − aᵢ) = 0`, a contradiction; so every
`aᵢ < 1`. For finite `t`, the exponential upper bound gives `c ≤ ∏_t (1 − aᵢ) ≤ exp (−∑_t aᵢ)`, so
`∑_{i ∈ t} aᵢ ≤ −log c`. Nonnegative terms with bounded finite sums are summable.

### 3.3 Weierstrass lower bounds for infinite products

`one_sub_tsum_le_tprod_one_sub`: for `0 ≤ aᵢ ≤ 1` and `a` summable,
`1 − ∑' aᵢ ≤ ∏' (1 − aᵢ)`.

`one_add_tsum_le_tprod_one_add`: for `aᵢ ≥ 0` and `a` summable, `1 + ∑' aᵢ ≤ ∏' (1 + aᵢ)`.

Summability is needed in the first: for non-summable `a` the junk value `∑' aᵢ = 0` would make
it read `1 ≤ ∏' (1 − aᵢ)`, false for `aₙ = 1/(n + 2)`, where the product converges (route of 3.2)
and is not positive (3.2), so it is `0`. In the second, a non-summable `a` makes the product
diverge (3.1), and both sides would take junk values, `1 + 0 ≤ 1`: the statement would be true
only by accident, so summability is assumed there too.

**Checks.**
- `aₙ = 1/(n + 2)²`: `∑' aₙ = π²/6 − 1 ≈ 0.645` and `1 − 0.645 = 0.355 ≤ 1/2 = ∏' (1 − aₙ)`.
- `aₙ = 2⁻ⁿ⁻¹`: `1 + ∑' aₙ = 2 ≤ ∏' (1 + 2⁻ⁿ⁻¹) ≈ 2.384`.

*Needs:* 1.1, 1.2; Mathlib `multipliable_one_sub_of_summable`,
`Real.multipliable_one_add_of_summable`, `Summable.abs`, `HasSum`, `Multipliable.hasProd`,
`le_of_tendsto_of_tendsto'`.

(Proved here.) In each case the product converges: `multipliable_one_sub_of_summable` (from
`∑ |aᵢ| < ∞`) and `Real.multipliable_one_add_of_summable`. Along finite sets `t`, `∑_t aᵢ → ∑' aᵢ`
and `∏_t (1 ∓ aᵢ) → ∏' (1 ∓ aᵢ)`, and for every `t`, 1.2 gives `1 − ∑_t aᵢ ≤ ∏_t (1 − aᵢ)` and
1.1 gives `1 + ∑_t aᵢ ≤ ∏_t (1 + aᵢ)`. Inequalities between convergent nets pass to the limits.

### 3.4 Exponential upper bound for an infinite product of factors in [0, 1]

`tprod_one_sub_le_exp_neg_tsum`. For `0 ≤ aᵢ ≤ 1` and `a` summable,

`∏' (1 − aᵢ) ≤ exp (−∑' aᵢ)`.

For non-summable `a` the right side would be the junk value `e⁰ = 1`, so the statement assumes
summability (the genuine limit statement for divergent `∑ aᵢ` is `∏' (1 − aᵢ) = 0`, from 3.2 and
the convergence shown in its route).

**Checks.**
- `aₙ = 1/(n + 2)²`: `1/2 ≤ e^{−0.645} ≈ 0.525`.
- `a = (2, 2, 0, 0, …)` violates `aᵢ ≤ 1`: the product is `(−1)(−1) = 1 > e^{−4}`.

*Needs:* the exponential upper bound of "Already available"; Mathlib
`multipliable_one_sub_of_summable`, `Summable.abs`, `Multipliable.hasProd`,
`Summable.sum_le_tsum`, `le_of_tendsto'`, `Real.exp_le_exp`.

(Proved here.) The product converges (`multipliable_one_sub_of_summable`, from `∑ |aᵢ| < ∞`). For
every finite `t`, the exponential upper bound and `∑_t aᵢ ≤ ∑' aᵢ` give
`∏_t (1 − aᵢ) ≤ exp (−∑_t aᵢ) ≤ exp (−∑' aᵢ)`; the bound passes to the limit.

### Examples

- `∏_{n ≥ 0} (1 − 1/(n + 2)²) = 1/2`: 3.2 predicts a positive value, 3.3 and 3.4 bracket it in
  `[0.355, 0.525]`.

### Dependencies

3.1 uses 1.1; 3.2 and 3.4 use the exponential upper bound of "Already available"; 3.3 uses 1.1
and 1.2.

## Already available

The following product facts are in the pinned libraries, often under names that a search for the
inequality does not find. They are not targets here.

- `Real.prod_one_add_le_exp_sum` (Mathlib): `∏_{i ∈ s} (1 + fᵢ) ≤ exp (∑_{i ∈ s} fᵢ)` for
  `fᵢ ≥ 0` at every index.
- `Finset.norm_prod_one_add_sub_one_le` (Mathlib): in a normed commutative ring with `‖1‖ = 1`,
  `‖∏ (1 + fᵢ) − 1‖ ≤ exp (∑ ‖fᵢ‖) − 1`.
- `TauCeti.norm_prod_sub_prod_le_sum_norm_sub`, `TauCeti.abs_prod_sub_prod_le_sum_abs_sub`
  (Tau Ceti): `‖∏ aᵢ − ∏ bᵢ‖ ≤ ∑ ‖aᵢ − bᵢ‖` for `‖aᵢ‖, ‖bᵢ‖ ≤ 1`, in a seminormed commutative ring
  with `‖1‖ = 1`; `TauCeti.norm_prod_le_prod_norm` and `TauCeti.norm_prod_le_one` go with them.
  `TauCeti.norm_prod_sub_prod_le` is the bound `ε M^{#s − 1}` in an ultrametric ring.
- `Finset.prod_one_add` (Mathlib): `∏ (1 + fᵢ) = ∑_{t ⊆ s} ∏_{i ∈ t} fᵢ`; also
  `Finset.prod_one_sub_ordered`, `Finset.prod_one_add_ordered` and their infinite versions
  `tprod_one_sub_ordered`, `tprod_one_add_ordered`.
- `one_add_mul_le_pow` (Mathlib): Bernoulli's inequality `1 + n a ≤ (1 + a)ⁿ` for `a ≥ −2` in a
  linearly ordered ring; `one_add_mul_self_le_rpow_one_add` for real exponents `p ≥ 1`.
- `Real.geom_mean_le_arith_mean_weighted`, `Real.geom_mean_le_arith_mean` (Mathlib): AM–GM over
  `ℝ` with real powers; for unit weights the second reads
  `(∏ zᵢ)^{1/#s} ≤ ∑ zᵢ / #s` when `s` is nonempty.
- `Real.multipliable_one_add_of_summable`, `Complex.multipliable_one_add_of_summable`,
  `multipliable_one_add_of_summable`, `multipliable_one_sub_of_summable` (Mathlib): products
  `∏' (1 ± fᵢ)` converge when `∑ ‖fᵢ‖` does; `tprod_one_add_ne_zero_of_summable`: the limit is
  nonzero when no factor is.
- `TauCeti.norm_tprod_one_add_le_exp_tsum`, `TauCeti.norm_tprod_one_add_sub_one_le` (Tau Ceti):
  `‖∏' (1 + fᵢ)‖ ≤ exp (∑' ‖fᵢ‖)` and `‖∏' (1 + fᵢ) − 1‖ ≤ exp (∑' ‖fᵢ‖) − 1`. For real
  `fᵢ ≥ 0` the first gives `∏' (1 + fᵢ) ≤ exp (∑' fᵢ)` through `le_abs_self`.
- `Real.add_one_le_exp`, `Real.one_sub_le_exp_neg` (Mathlib): the one-variable bounds behind
  the exponential bounds.
- The exponential upper bound `∏_{i ∈ s} (1 − aᵢ) ≤ exp (−∑_{i ∈ s} aᵢ)` for `aᵢ ≤ 1` on `s`,
  with no sign condition, is two lines from Mathlib:
  `rw [← Finset.sum_neg_distrib, Real.exp_sum]` and then
  `Finset.prod_le_prod₀ (fun i hi ↦ sub_nonneg.2 (ha i hi)) fun i _ ↦ Real.one_sub_le_exp_neg _`.
  Applied to `aᵢ = −fᵢ` it gives `∏ (1 + fᵢ) ≤ exp (∑ fᵢ)` for `fᵢ ≥ −1` on `s`, which contains
  `Real.prod_one_add_le_exp_sum`. It is nevertheless re-proved in at least 16 independent projects
  as `prod_one_sub_le_exp_neg_sum` (see "Prior formalization").

## Scope and ownership

**Owned here.** The finite Weierstrass, Bonferroni and AM–GM inequalities of Layer 1, the
exponential lower bound of Layer 2 and the infinite-product statements of Layer 3, in the
carriers stated.

**Not owned here.**
- Single-variable bounds for `exp` and `log` (`(1 + x)ⁿ ≤ e^{n x}`, Lipschitz bounds,
  `−log (1 − x) ≤ x + x²`) are not stated; the routes use the pinned ones named in the supplier
  contracts.
- The sharp normed-ring majorant `‖∏ (1 + uᵢ) − 1‖ ≤ ∏ (1 + ‖uᵢ‖) − 1` is a target of the roadmap
  GlobalHolomorphicFunctions, Layer 1.4 (`norm_prod_one_add_sub_one_le_prod_one_add_norm_sub_one`),
  with locally uniform products and analytic orders in its Layer 1.5; complex infinite products
  are left there.
- Power means, majorization and the integral forms of mean inequalities belong to the roadmap
  MeansMajorizationAndDiscreteInequalities; 1.6 is only the polynomial product form. The
  Maclaurin inequalities for nonnegative reals, whose extreme case is AM–GM over `ℝ` with real
  roots, are targets of the roadmap ComplexHessianEquations, §2.1.
- The nonnegative case of 1.1 over ordered semirings (`ℕ`, `ℝ≥0∞`) is a different statement,
  since 1.1 needs a ring, and is not stated here.
- The Bonferroni inequalities for arbitrary events (not products) are not treated.

**Prior formalization.** Each count of independent projects above is a lower bound, taken over
public Lean repositories and the names quoted: statements under those names that are a different
inequality are excluded, identical statements are grouped, and a group is counted only when it
adds a GitHub owner not already counted, so that forks and copies count once. None of these
repositories is a dependency of Tau Ceti, and every statement here is written in its own shape.
Proofs without `sorry` of the statements, or of special cases, are in:

- 1.1: RhoCore-Ai/formal-math at `6bb031d7ecd6`, `lattices/proof/QL/Comb/Sums.lean`,
  `Finset.one_add_sum_le_prod` (one-sign form); google-deepmind/formal-papers at `91adefe64612`,
  `PaperLib/Analysis/InnerProductSpace/ExteriorPower/Derivatives.lean`,
  `PaperLib.ProbabilityTheory.one_add_sum_le_prod_one_add`; AxiomMath/erh-totally-real at
  `c578e9b1b80b`, `lean/New/Appendix/DiscreteSeries/Localization.lean`,
  `New.DiscreteSeries.one_add_sum_le_prod_one_add`; math-yiluo/Langlands-lib at `03ccf4040bd9`,
  `Langlands/Analysis/FiniteNatLatticeSummabilityProof.lean`,
  `Langlands.one_add_sum_le_prod_one_add`; timaeus-research/laplace at `7b7fb68fc435`,
  `Laplace/Multi/LogSectorGeneralAux.lean`, `Laplace.Multi.one_add_sum_le_prod_one_add`;
  NLA-lib/NLAlib at `99fe439f9386`, `NLAlib/Matrix/Functions/LogDet.lean`,
  `NLAlib.one_add_sum_le_prod`.
- 1.2: openai/math at `231fff3d8465`, `lean/OAI/RingTheory/DirectFiniteness/SlabAvoidance.lean`,
  `OAI.FourRow.one_sub_sum_le_prod`; Nero-17/goldbach-below-two at `42aa1e5976dc`,
  `lean/GoldbachBelowTwo/Analytic/AllEvenC2.lean`,
  `GoldbachBelowTwo.one_sub_sum_le_prod_one_sub`; plby/lean-proofs at `8822f7ddef30`,
  `src/latest/ErdosProblems/Erdos622/AlonSparseSubgraph.lean`,
  `Finset.one_sub_sum_le_prod_one_sub`; EvolvingPrograms/DiagonalRamsey at `959f46b06efe`,
  `Support/Ramsey/Analysis/Binomial.lean`, `RamseyBasics.one_sub_sum_le_prod_one_sub`;
  meelgroup/arlib at `8d08f89a6d05`, `Arlib/Approximation/UnionBound.lean`,
  `Arlib.Approximation.one_sub_sum_le_prod_one_sub`; djalilchafai/ginibre-poincare at
  `a1b2ba84e7da`, `GinibrePoincare/Analysis/CorrespondenceCollisionProduct.lean`,
  `GinibrePoincare.one_sub_prod_le_sum`; ssenge/LAIF at `4de67c73c234`,
  `laif/closest-determinant-state-copies/lean/DetState/Basic.lean`, `DetState.one_sub_prod_le_sum`.
- 1.3: google-deepmind/formal-papers at `91adefe64612`,
  `PaperLib/Analysis/UnconditionalBasisRigidity/TsirelsonConvexity.lean`,
  `Tsirelson.prod_one_sub_le_inv_one_add_sum`; google-deepmind/formal-papers-2020 at
  `65ec228fe262`, `arxiv/2011.10014/Papers/arxiv_2011_10014/MaximalMatchingRand.lean`,
  `Papers.arxiv_2011_10014.prod_one_sub_le_inv_one_add_sum`; google-deepmind/formal-papers-2018
  at `dae95069226c`, `arxiv/1805.02703/Papers/arxiv_1805_02703/PartitionRefinement.lean`,
  `Papers.arxiv_1805_02703.prod_one_sub_le_inv_one_add_sum`.
- 1.4: elinalise-dragonroad/open-math-agents at `960a6f045a25`, over `ℚ`,
  `proofs/Erdos1052.erdos_1052.R1.H2.R1.H2.R1.H1.R1.H3.R1.H1.R1.H2.R1.H3.R1.H1.lean`,
  `Erdos1052H3R1H1.prod_one_add_le_inv_one_sub_sum`; google-deepmind/formal-papers at
  `91adefe64612`, `PaperLib/Geometry/Metric/UniformHyperbolic/IshikawaBound.lean`,
  `PaperLib.UniformHyperbolic.one_add_sum_le_prod_inv_one_sub` (the companion
  `1 + ∑ aᵢ ≤ ∏ (1 − aᵢ)⁻¹`).
- 1.5 (an absolute-value form, or weakenings of the case `m = 2`):
  google-deepmind/formal-papers-2022 at `8ef8ddd10bca`,
  `arxiv/2203.06268/Papers/arxiv_2203_06268/BucketSizes.lean`,
  `Papers.arxiv_2203_06268.bonferroni_prod_one_sub`; google-deepmind/formal-papers-2026 at
  `b24c226702fa`, `arxiv/2607.14048/Papers/arxiv_2607_14048/SISModel.lean` and
  `arxiv/2604.13402/Papers/arxiv_2604_13402/EvenCase.lean`, `prod_one_sub_le_bonferroni`;
  openai/math at `231fff3d8465`, `lean/OAI/Combinatorics/Progressions/FixedDensity/Energy.lean`,
  `OAI.Erdos3.FixedDensity.prod_one_sub_le_orderedPair_bonferroni`.
- 1.6: RhoCore-Ai/formal-math at `6bb031d7ecd6`, `lattices/proof/QL/Num/Real/Root.lean`,
  `Real.prod_le_mean_pow`; AxiomMath/DedekindZetaZeroFree at `15f9d0d31f23`,
  `DedekindZetaZeroFree/Adeles/Lattices/MinkowskiShortRowsAndIwasawaHeight.lean`,
  `DedekindZetaZeroFree.CuspShortRows.prod_le_mean_pow`; cmlsharp/gordiehowe at `3ad527c133d2`,
  `formal/GordieHowe/Foundations/ToMathlib/Matrix.lean`, `Real.prod_le_mean_pow`;
  michael-haufschild-gib/hgt at `f55134867a5a`,
  `formal/GaloisForLFunctions/ArithmeticHarmonicAnalysis/FiniteGroup/HowSmallCanThePrimeMoebiusFrequenciesBe.lean`,
  `GaloisForLFunctions.ArithmeticHarmonicAnalysis.prod_le_mean_pow`; google-deepmind/formal-papers
  at `91adefe64612`, `PaperLib/Analysis/Approximation/WeakGreedy/Basic.lean`,
  `YoungDiagram.prod_le_mean_pow`.
- The exponential upper bound of "Already available": linglib-community/linglib at `b872a082f237`,
  `Linglib/Core/Analysis/SpecialFunctions/Log/Summable.lean`, `Real.prod_one_sub_le_exp_neg_sum`;
  thomasahle/matrix-multiplication at `d3fece88a24d`,
  `AlgebraicComplexity/MatrixMultiplication/AsymmetricGlobalBudget.lean`,
  `AlgebraicComplexity.AsymmetricGlobal.prod_one_sub_le_exp_neg_sum`; michael-haufschild-gib/hgt
  at `f55134867a5a`, `formal/GaloisForLFunctions/RHTower/SpurRescale.lean`,
  `RHTower.prod_one_sub_le_exp_neg_sum`; gotrevor/normal-numbers at `1bf270b88139`,
  `src/NormalNumbers/G4LocalContraction.lean`, `NormalNumbers.G4.prod_one_sub_le_exp_neg_sum`;
  wcook04/plectis-erdos at `a501de956765`,
  `lean/ErdosProblems/Erdos257/PaperCompleteR21/ArithmeticCounterexampleChebyshev.lean`,
  `ErdosProblems.Erdos257.PaperCompleteR21.prod_one_sub_le_exp_neg_sum`;
  google-deepmind/formal-papers-2022 at `8ef8ddd10bca`,
  `arxiv/2203.09079/Papers/arxiv_2203_09079/Recurrence.lean`, `prod_one_sub_le_exp_neg_sum`.
- 2.1 (a weaker variant): google-deepmind/formal-papers-2019 at `b0c5fd48a9f7`,
  `arxiv/1912.13357/Papers/arxiv_1912_13357/Convergence.lean`,
  `Papers.arxiv_1912_13357.exp_neg_four_tsum_le_prod_one_sub_sq`.
- 3.1 (for `1 + ‖uᵢ‖`): janbernloehr/diss-lean at `29a6a8132338`,
  `NLS/ComplexAnalysis/AbsoluteProductConvergence.lean`,
  `NLS.ComplexAnalysis.multipliable_one_add_norm_iff`.
- 3.2: google-deepmind/formal-papers at `91adefe64612`,
  `PaperLib/Probability/Combinatorics/InfiniteUrn/OrderStatistics.lean`,
  `PaperLib.ProbabilityTheory.summable_one_sub_iff_tprod_pos` (factors in `(0, 1)`);
  google-deepmind/formal-papers-2026 at `b24c226702fa`,
  `arxiv/2604.27160/Papers/arxiv_2604_27160/ParticularWeights.lean`,
  `Papers.arxiv_2604_27160.tprod_one_sub_pos_iff_general`; google-deepmind/formal-papers-2021 at
  `1f8df356faad`, `arxiv/2106.14061/Papers/arxiv_2106_14061/Defs.lean`,
  `tprod_pos_of_summable_one_sub`; google-deepmind/formal-papers-2025 at `e6720d19c303`,
  `arxiv/2504.13533/Papers/arxiv_2504_13533/SmallN.lean`, `tprod_one_sub_pos`.
- 3.3: google-deepmind/formal-papers-2024 at `cd973309d7d5`,
  `arxiv/2406.06249/Papers/arxiv_2406_06249/InfiniteProducts.lean`,
  `Papers.arxiv_2406_06249.one_add_tsum_le_tprod_one_add` (over `ℝ≥0∞`, where no summability
  hypothesis is needed). The upper companion `∏' (1 + aᵢ) ≤ exp (∑' aᵢ)`, which pinned Tau Ceti
  already gives (see "Already available"), is restated in AxiomMath/PrimeGapsLib at `1faa7b14e82d`,
  `PrimeGapsTheory/ForMathlib/Analysis/SpecialFunctions/Log/Summable.lean`,
  `Real.tprod_one_add_le_rexp_tsum`, and google-deepmind/formal-papers at `91adefe64612`,
  `PaperLib/NumericalAnalysis/QuasiMonteCarlo/DyadicTrigBounds.lean`,
  `QMC.tprod_one_add_le_exp_tsum`.

## Exact supplier contracts

### From Mathlib

- `Real.prod_one_add_le_exp_sum`, `Finset.norm_prod_one_add_sub_one_le`, `Finset.prod_one_add`,
  `Finset.prod_one_sub_ordered`, `Finset.prod_one_add_ordered`, `tprod_one_sub_ordered`,
  `tprod_one_add_ordered`, `one_add_mul_self_le_rpow_one_add`,
  `Real.geom_mean_le_arith_mean_weighted`, `Real.geom_mean_le_arith_mean`,
  `Complex.multipliable_one_add_of_summable`, `multipliable_one_add_of_summable`,
  `Real.add_one_le_exp`: cited in "Already available".
- `one_add_mul_le_pow`: Bernoulli, `−2 ≤ a → 1 + n a ≤ (1 + a)ⁿ` in a linearly ordered ring (1.6).
- `Real.one_sub_le_exp_neg`, `Real.exp_sum`, `Real.exp_log`, `Real.exp_le_exp`, `Real.log_exp`,
  `Real.log_le_log` (the exponential bounds, 3.2, 3.4).
- `Real.multipliable_one_add_of_summable`: `Summable f → Multipliable (1 + f ·)` over `ℝ`
  (3.1, 3.3).
- `multipliable_one_sub_of_summable`: `Summable (‖f ·‖) → Multipliable (1 - f ·)` in a complete
  normed commutative ring with `‖1‖ = 1` (3.3, 3.4).
- `tprod_one_add_ne_zero_of_summable`: no factor `1 + fᵢ` is `0` and `∑ ‖fᵢ‖ < ∞` give
  `∏' (1 + fᵢ) ≠ 0`, with `[CompleteSpace R] [NormMulClass R]` (3.2).
- `tendsto_atTop_ciInf`: an antitone function bounded below tends to its infimum (3.2).
- `summable_of_sum_le`: `0 ≤ f` and `∀ u, ∑ x ∈ u, f x ≤ c` give `Summable f` over `ℝ` (3.1, 3.2).
- `Multipliable.hasProd`, `le_of_tendsto'`, `le_of_tendsto_of_tendsto'`, `Summable.abs`,
  `Summable.sum_le_tsum` (Layer 3).
- Finset algebra: `Finset.induction_on`, `Finset.prod_insert`, `Finset.sum_insert`,
  `Finset.sum_powerset_insert`, `Finset.sum_filter`, `Finset.card_insert_of_notMem`,
  `Finset.prod_sdiff`, `Finset.prod_mul_distrib`, `Finset.prod_le_prod₀`, `Finset.prod_le_one₀`,
  `Finset.prod_nonneg`, `Finset.single_le_sum`, `Finset.sum_neg_distrib`, `Finset.sum_sub_distrib`,
  `Finset.mul_sum`, `Finset.sum_nonneg`; order lemmas `mul_le_mul_of_nonneg_left`, `mul_nonneg`,
  `pow_le_pow_left₀`, `le_div_iff₀`, `one_div`.

### From Tau Ceti

- `Real.neg_log_one_sub_sub_le` (`TauCeti/Analysis/SpecialFunctions/Log/NegLogOneSub.lean`):
  `0 ≤ x → x < 1 → −log (1 − x) − x ≤ x² / (2 (1 − x))` (2.1).
- Cited in "Already available" only: `TauCeti.norm_prod_sub_prod_le_sum_norm_sub`,
  `TauCeti.abs_prod_sub_prod_le_sum_abs_sub`, `TauCeti.norm_prod_le_prod_norm`,
  `TauCeti.norm_prod_le_one` (`TauCeti/Algebra/Order/BigOperators/ProdSubProd.lean`),
  `TauCeti.norm_prod_sub_prod_le` (`TauCeti/Analysis/Normed/Ring/Ultra.lean`),
  `TauCeti.norm_tprod_one_add_le_exp_tsum`, `TauCeti.norm_tprod_one_add_sub_one_le`
  (`TauCeti/Analysis/Normed/Ring/InfiniteProd.lean`).

## References

- T. J. I'A. Bromwich, *An Introduction to the Theory of Infinite Series*, Macmillan, London, 1908,
  Chapter VI, Art. 38 (Weierstrass's inequalities (1)–(6), pp. 95–96) and Art. 39 (convergence of
  `∏ (1 + aₙ)` and `∏ (1 − aₙ)` for `aₙ ∈ (0, 1)`, pp. 96–97). Scan:
  <https://archive.org/details/introductiontoth00bromuoft>.
- H. Wiśniewska, *Weierstrass functions and a generalization of the additive-multiplicative
  Weierstrass inequality*, arXiv:2512.04650v1, §1, inequality (2) (the classical statement, with
  references to Mitrinović, *Analytic Inequalities*, p. 210).
